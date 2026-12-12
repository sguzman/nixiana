"""Verify the prose of a continuous proof without a modern page footer."""
import json
import re
import sys
import unicodedata
from pathlib import Path

def normalized(s):
    # Ignore layout whitespace and Unicode presentation ligatures only.
    return re.sub(r"\s+", "", unicodedata.normalize("NFKC", s)).casefold()

trace = json.loads(Path(sys.argv[1]).read_text())
actual = normalized(Path(sys.argv[2]).read_text())
missing = []
for p in trace:
    for field in ("title", "claim"):
        if normalized(p[field]) not in actual:
            missing.append((p["id"], field, p[field]))
    for i, paragraph in enumerate(p["body"].split("\n\n"), 1):
        if normalized(paragraph) not in actual:
            missing.append((p["id"], f"paragraph {i}", paragraph))
for row in missing:
    print("Missing or noncontiguous extracted text:", *row, file=sys.stderr)
if missing:
    sys.exit(1)
print(f"Verified titles, claims and all body paragraphs for {len(trace)} propositions.")
