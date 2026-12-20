#!/usr/bin/env python3
"""
Checks watched Panopto folders for new sessions using yt-dlp + session cookies,
downloads audio for unseen items, transcribes them with Gemini Transcribe 1
(gemini-transcribe-1) using custom vocabulary, rate-limit pacing, and retries,
and writes Markdown transcripts and state.json with optional Git checkpoints.
"""

import argparse
import json
import os
import re
import subprocess
import sys
import tempfile
import time
from datetime import datetime, timezone
from pathlib import Path

from google import genai

FOLDERS_FILE = Path(os.environ.get("FOLDERS_FILE", "folders.txt"))
COOKIES_FILE = Path(os.environ.get("COOKIES_FILE", "cookies.txt"))
VOCAB_FILE = Path(os.environ.get("VOCAB_FILE", "vocab.txt"))
STATE_FILE = Path(os.environ.get("STATE_FILE", "state.json"))
TRANSCRIPTS_DIR = Path(os.environ.get("TRANSCRIPTS_DIR", "transcripts"))

MAX_ITEMS_PER_RUN = int(os.environ.get("MAX_ITEMS_PER_RUN", "5"))
REQUEST_DELAY_SECONDS = float(os.environ.get("REQUEST_DELAY_SECONDS", "10"))
TRANSCRIPTION_MODE = os.environ.get("TRANSCRIPTION_MODE", "smart").strip().lower()
LANGUAGE_CODES = [
    code.strip()
    for code in os.environ.get("LANGUAGE_CODES", "").split(",")
    if code.strip()
]


def slugify(text: str, max_len: int = 80) -> str:
    cleaned = re.sub(r"[^\w.-]+", "_", text, flags=re.UNICODE).strip("._-")
    return (cleaned or "untitled")[:max_len]


def load_lines(path: Path) -> list[str]:
    if not path.exists():
        return []
    lines = []
    for line in path.read_text(encoding="utf-8").splitlines():
        line = line.strip()
        if line and not line.startswith("#"):
            lines.append(line)
    return lines


def load_state() -> dict:
    if not STATE_FILE.exists():
        return {"processed": {}}
    try:
        data = json.loads(STATE_FILE.read_text(encoding="utf-8"))
        if "processed" not in data or not isinstance(data["processed"], dict):
            return {"processed": {}}
        return data
    except json.JSONDecodeError:
        return {"processed": {}}


def save_state(state: dict) -> None:
    STATE_FILE.write_text(json.dumps(state, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")


def checkpoint_to_git(transcript_file: Path) -> None:
    paths = [str(transcript_file), str(STATE_FILE)]
    subprocess.run(["git", "--literal-pathspecs", "add", "--", *paths], check=True)
    subprocess.run(
        ["git", "--literal-pathspecs", "commit", "--only", "-m", "Save Panopto transcript", "--", *paths],
        check=True,
    )
    subprocess.run(["git", "push"], check=True)


def list_folder_items(folder_url: str) -> list[dict]:
    cmd = [
        "yt-dlp",
        "--cookies", str(COOKIES_FILE),
        "--flat-playlist",
        "--dump-json",
        "--no-warnings",
        folder_url,
    ]
    res = subprocess.run(cmd, capture_output=True, text=True)
    if res.returncode != 0:
        err = res.stderr.strip()
        if "login" in err.lower() or "401" in err or "403" in err or "unauthorized" in err.lower():
            raise PermissionError(f"Panopto authentication failed or cookie expired: {err}")
        raise RuntimeError(f"yt-dlp failed for {folder_url}: {err}")

    items = []
    for line in res.stdout.splitlines():
        line = line.strip()
        if not line:
            continue
        try:
            items.append(json.loads(line))
        except json.JSONDecodeError:
            continue
    return items


def download_audio(video_url: str, session_id: str, work_dir: Path) -> Path:
    out_template = str(work_dir / f"{session_id}.%(ext)s")
    cmd = [
        "yt-dlp",
        "--cookies", str(COOKIES_FILE),
        "-f", "bestaudio/best",
        "-x",
        "--audio-format", "mp3",
        "--audio-quality", "64K",
        "--no-playlist",
        "--no-warnings",
        "-o", out_template,
        video_url,
    ]
    subprocess.run(cmd, check=True)
    mp3_path = work_dir / f"{session_id}.mp3"
    if mp3_path.exists():
        return mp3_path
    matches = list(work_dir.glob(f"{session_id}.*"))
    if not matches:
        raise FileNotFoundError(f"Downloaded audio not found for {session_id}")
    return matches[0]


def build_transcription_config(custom_vocab: list[str]) -> dict:
    cfg: dict = {}
    if LANGUAGE_CODES:
        cfg["language_codes"] = LANGUAGE_CODES

    if custom_vocab:
        cfg["custom_vocabulary"] = custom_vocab[:1000]

    if TRANSCRIPTION_MODE == "verbatim":
        cfg["mode"] = {"type": "verbatim"}
    else:
        cfg["mode"] = "smart"

    return {"transcription_config": cfg}


def transcribe_with_retries(
    client: genai.Client,
    audio_path: Path,
    custom_vocab: list[str],
    max_retries: int = 5,
) -> str:
    uploaded = None
    try:
        uploaded = client.files.upload(file=str(audio_path))

        while getattr(uploaded, "state", None) and str(uploaded.state).endswith("PROCESSING"):
            time.sleep(3)
            uploaded = client.files.get(name=uploaded.name)

        gen_config = build_transcription_config(custom_vocab)
        delay = 15.0

        for attempt in range(1, max_retries + 1):
            try:
                response = client.interactions.create(
                    model="gemini-transcribe-1",
                    input=[
                        {
                            "type": "audio",
                            "uri": uploaded.uri,
                            "mime_type": uploaded.mime_type or "audio/mp3",
                        }
                    ],
                    generation_config=gen_config,
                )
                return (response.output_text or "").strip()
            except Exception as exc:
                msg = str(exc)
                is_rate_or_transient = any(
                    token in msg for token in ("429", "RESOURCE_EXHAUSTED", "503", "500", "UNAVAILABLE")
                )
                if not is_rate_or_transient or attempt == max_retries:
                    raise
                print(f"Rate limit/transient error (attempt {attempt}/{max_retries}); sleeping {delay:.0f}s...")
                time.sleep(delay)
                delay = min(delay * 2, 180.0)

        raise RuntimeError("Exceeded max retries for Gemini Transcribe 1")
    finally:
        if uploaded is not None:
            try:
                client.files.delete(name=uploaded.name)
            except Exception:
                pass


def main(*, git_checkpoints: bool = False) -> None:
    if not os.environ.get("GEMINI_API_KEY"):
        print("Error: GEMINI_API_KEY environment variable is not set.", file=sys.stderr)
        sys.exit(1)

    if not COOKIES_FILE.exists():
        print(f"Error: Cookies file not found at {COOKIES_FILE}. Run login_and_sync.py first.", file=sys.stderr)
        sys.exit(1)

    folders = load_lines(FOLDERS_FILE)
    if not folders:
        print("No folder URLs configured in folders.txt. Exiting.")
        return

    custom_vocab = load_lines(VOCAB_FILE)
    if custom_vocab:
        print(f"Loaded {min(len(custom_vocab), 1000)} custom vocabulary terms from {VOCAB_FILE}.")

    state = load_state()
    processed = state["processed"]

    pending_jobs = []
    for folder_url in folders:
        print(f"Checking folder: {folder_url}")
        items = list_folder_items(folder_url)
        print(f"  Found {len(items)} items.")
        for entry in items:
            session_id = str(entry.get("id") or "")
            if not session_id or session_id in processed:
                continue
            video_url = entry.get("webpage_url") or entry.get("url")
            if not video_url:
                continue
            pending_jobs.append(
                {
                    "id": session_id,
                    "title": entry.get("title") or session_id,
                    "url": video_url,
                    "folder_title": entry.get("playlist_title") or "panopto",
                    "folder_url": folder_url,
                }
            )

    if not pending_jobs:
        print("No new items to transcribe.")
        return

    batch = pending_jobs[:MAX_ITEMS_PER_RUN]
    print(f"Found {len(pending_jobs)} new items; processing {len(batch)} in this run.")

    client = genai.Client(http_options={"api_version": "v1beta"})
    TRANSCRIPTS_DIR.mkdir(parents=True, exist_ok=True)

    with tempfile.TemporaryDirectory() as tmp:
        work_dir = Path(tmp)
        for idx, job in enumerate(batch):
            sid = job["id"]
            title = job["title"]
            print(f"[{idx + 1}/{len(batch)}] Downloading audio: {title} ({sid})")
            audio_path = download_audio(job["url"], sid, work_dir)

            try:
                print(f"[{idx + 1}/{len(batch)}] Transcribing with gemini-transcribe-1...")
                transcript_text = transcribe_with_retries(client, audio_path, custom_vocab)
            finally:
                if audio_path.exists():
                    audio_path.unlink()

            folder_dir = TRANSCRIPTS_DIR / slugify(job["folder_title"])
            folder_dir.mkdir(parents=True, exist_ok=True)
            out_file = folder_dir / f"{slugify(title)}_{sid}.md"

            now_iso = datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")
            content = (
                f"# {title}\n\n"
                f"- **Session ID:** `{sid}`\n"
                f"- **Source:** {job['url']}\n"
                f"- **Transcribed:** {now_iso}\n\n"
                f"---\n\n"
                f"{transcript_text}\n"
            )
            out_file.write_text(content, encoding="utf-8")

            processed[sid] = {
                "title": title,
                "url": job["url"],
                "folder_url": job["folder_url"],
                "transcript_path": str(out_file),
                "transcribed_at": now_iso,
            }
            save_state(state)
            print(f"  Saved: {out_file}")

            if git_checkpoints:
                checkpoint_to_git(out_file)

            if idx < len(batch) - 1 and REQUEST_DELAY_SECONDS > 0:
                time.sleep(REQUEST_DELAY_SECONDS)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--git-checkpoints",
        action="store_true",
        help="Commit and push the transcript and resume state after each successful lecture.",
    )
    main(git_checkpoints=parser.parse_args().git_checkpoints)
