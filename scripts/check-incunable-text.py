"""Verify the prose of a continuous proof without a modern page footer."""
import json
import re
import sys
import unicodedata
from pathlib import Path

def normalized(s):
    # Ignore layout whitespace, presentation ligatures and discretionary U+00AD only.
    return re.sub(r"\s+", "", unicodedata.normalize("NFKC", s).replace("\u00ad", "")).casefold()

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
    from difflib import SequenceMatcher
    expected = normalized(row[2])
    match = SequenceMatcher(None, expected, actual, autojunk=False).find_longest_match(0, len(expected), 0, len(actual))
    start = max(0, match.b - match.a - 60)
    end = min(len(actual), match.b - match.a + len(expected) + 60)
    print("Closest extracted context:", actual[start:end], file=sys.stderr)
    print("Expected normalized:", expected, file=sys.stderr)
if missing:
    sys.exit(1)
print(f"Verified titles, claims and all body paragraphs for {len(trace)} propositions.")
