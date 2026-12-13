import json, re, subprocess, sys
pdf, manifest = sys.argv[1:]
d = json.load(open(manifest))
info = subprocess.check_output(["pdfinfo", pdf], text=True)
assert int(re.search(r"^Pages:\s+(\d+)", info, re.M).group(1)) == len(d["faces"]) == 6
assert not subprocess.check_output(["pdftotext", pdf, "-"], text=True).strip()
assert [x["id"] for x in d["faces"]] == ["front-pastedown","front-flyleaf-recto","front-flyleaf-verso","rear-flyleaf-recto","rear-flyleaf-verso","rear-pastedown"]
print("Six intentional blank binding faces; no printed text. Visual tone and physical stock unverified.")
