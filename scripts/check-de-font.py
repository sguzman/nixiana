import json, sys, unicodedata, re
from fontTools.ttLib import TTFont
from pathlib import Path
font, specimen, extracted, report = map(Path, sys.argv[1:])
f = TTFont(font)
d = json.loads(specimen.read_text())
cmap = f.getBestCmap()
required = set("".join(d["lines"])) - {" "}
missing = sorted(c for c in required if ord(c) not in cmap)
assert not missing, f"Missing Unicode glyphs: {missing}"
def norm(s):
    return re.sub(r"\s+", "", unicodedata.normalize("NFKC", s)).casefold()
text = norm(extracted.read_text())
for s in d["lines"]:
    assert norm(s) in text, f"Text extraction mismatch: {s}"
out = {"family": f["name"].getDebugName(1), "typographic_family": f["name"].getDebugName(16), "postscript_name": f["name"].getDebugName(6), "required_codepoints": sorted(f"U+{ord(c):04X}" for c in required), "missing": missing, "gsub_features": sorted({r.FeatureTag for r in f["GSUB"].table.FeatureList.FeatureRecord}) if "GSUB" in f else [], "text_roundtrip": True}
report.write_text(json.dumps(out, ensure_ascii=False, indent=2)+"\n")
print(json.dumps(out, ensure_ascii=False))
