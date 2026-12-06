import datetime as dt
import requests
MINYEAR = 2016
BASE_URL = "https://wikimedia.org/api/rest_v1/metrics"
HEADER = {"User-Agent": "wiki-deaths-script/1.0 (eytangut@gmail.com)"}
def sum_items(items):
    tot = 0
    for item in items:
        tot += item["views"]
    return tot
def get_total_wiki_views(year, lang="en"):
    resp = requests.get(f"{BASE_URL}/pageviews/aggregate/{lang}.wikipedia.org/all-access/user/monthly/{year}010100/{year}120100", headers=HEADER)
    resp.raise_for_status()
    return sum_items(resp.json()["items"])
def get_deaths_page_views(year, lang="en", page_title="Deaths_in_"):
    resp = requests.get(f"{BASE_URL}/pageviews/per-article/{lang}.wikipedia.org/all-access/user/{page_title}{year}/monthly/{year}010100/{year }120100", headers=HEADER)
    resp.raise_for_status()
    return sum_items(resp.json()["items"])
    
vals = []
for year in range(MINYEAR, dt.datetime.now().year + 1):
    total_views = get_total_wiki_views(year)
    print(total_views)
    death_views = get_deaths_page_views(year)
    print(death_views)
    prop = (death_views / total_views)
    print(prop)
    print("=========================")
