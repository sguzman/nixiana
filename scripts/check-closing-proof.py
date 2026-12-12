import json, subprocess, sys, re, unicodedata
pdf, manifest = sys.argv[1:]
d = json.load(open(manifest))
def norm(s):
    return re.sub(r"\s+", "", unicodedata.normalize("NFKC", s).replace("\u00ad", "")).casefold()
s = norm(subprocess.check_output(["pdftotext","-raw",pdf,"-"],text=True))
assert d["imprint"] is None
for p in [d["explicit"], *d["colophon"], d["final_line"]]:
    assert norm(p) in s, f"missing colophon: {p}"
print("Closing proof text verified; device appearance requires visual QA")
