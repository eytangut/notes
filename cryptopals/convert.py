def hex2b64(inp):
    return "".join(["<base64dict>"[int((bin(int(inp, base=16)).removeprefix("0b") + "0" * ((- len(inp)) % 3))[6*i:(i+1)*6],base=2)] for i in range(math.ceil(len(inp) * 2 / 3 ))]) + "=" * ((- len(inp)) % 3)
    
