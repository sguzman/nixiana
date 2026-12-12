import json, subprocess, sys, re, unicodedata
pdf, roles, titles = sys.argv[1:]
d = json.load(open(roles))
ts = json.load(open(titles))
def norm(s):
    return re.sub(r"\s+", "", unicodedata.normalize("NFKC", s).replace("\u00ad", "")).casefold()
def page(n):
    return norm(subprocess.check_output(["pdftotext","-f",str(n),"-l",str(n),"-raw",pdf,"-"],text=True))
assert len(d["roles"]) == 6 and [t["seq"] for t in ts] == list(range(1,33))
assert not page(1) and not page(2), "unexpected text on blank or image leaf"
assert norm(d["title"]) in page(3)
for s in [d["preface_heading"], *d["preface"]]:
    assert norm(s) in page(4), f"missing preface: {s}"
for t in ts:
    assert norm(t["title"]) in page(5 if t["seq"] <= 16 else 6), f"missing rubric {t['seq']}"
print("Opening proof: 6 planned pages, title/preface/32 rubrics verified")
