import json, re, subprocess, sys, unicodedata
pdf, opening_path, closing_path, trace_path, output = sys.argv[1:]
opening = json.load(open(opening_path))
closing = json.load(open(closing_path))
trace = json.load(open(trace_path))
def norm(s):
    return re.sub(r"\s+", "", unicodedata.normalize("NFKC", s).replace("\u00ad", "")).casefold()
info = subprocess.check_output(["pdfinfo",pdf], text=True)
n = int(re.search(r"^Pages:\s+(\d+)",info,re.M).group(1))
pages = [norm(subprocess.check_output(["pdftotext","-f",str(i),"-l",str(i),"-raw",pdf,"-"],text=True)) for i in range(1,n+1)]
assert n >= 9
assert not pages[0] and not pages[1]
assert norm(opening["title"]) in pages[2]
assert norm(opening["preface_heading"]) in pages[3]
for p in trace:
    assert norm(p["title"]) in pages[4 if p["seq"] <= 16 else 5]
assert norm(trace[0]["claim"]) in pages[6], "main text must begin on printed recto 7"
assert [p["seq"] for p in trace] == list(range(1,33))
assert norm("The figure of the whole art.") in pages[-2]
assert norm(closing["explicit"]) in pages[-1]
for p in closing["colophon"]:
    assert norm(p) in pages[-1]
roles = [{"page":i+1,"side":"recto" if i%2==0 else "verso","role":opening["roles"][i] if i<6 else "explicit-and-colophon" if i==n-1 else "synoptic-plate" if i==n-2 else "main-text"} for i in range(n)]
json.dump({"status":"printed-block-prototype; excludes binding; title provisional","pages":roles,"last_leaf_needs_blank_verso":bool(n%2)},open(output,"w"),indent=2)
print(f"Integrated printed proof: {n} content faces; opening parity and closing order verified")
