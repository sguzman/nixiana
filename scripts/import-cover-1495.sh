#!/usr/bin/env bash
set -euo pipefail
if [ "$#" -ne 1 ]; then
  echo "Usage: bash scripts/import-cover-1495.sh /path/to/illuminated_nixos_codex_cover.png" >&2
  exit 2
fi
root="$(git -C "$(dirname "${BASH_SOURCE[0]}")" rev-parse --show-toplevel)"
src="$1"
dst="$root/typesetting/covers/1495/en/front-approved.png"
expected="84bed062e412279d61e704e5d1468ec0c2425798dc286f5a31e37824d1242e52"
actual="$(sha256sum -- "$src" | cut -d ' ' -f 1)"
if [ "$actual" != "$expected" ]; then
  echo "Cover checksum mismatch; expected $expected, got $actual. No changes made." >&2
  exit 1
fi
mkdir -p "$(dirname "$dst")"
if [ -e "$dst" ] && ! cmp -s -- "$src" "$dst"; then
  echo "Refusing to overwrite a different cover at $dst" >&2
  exit 1
fi
if [ ! -e "$dst" ]; then
  cp -- "$src" "$dst"
fi
printf '%s  %s\n' "$expected" "$dst" | sha256sum -c -
git -C "$root" add -- "typesetting/covers/1495/en/front-approved.png"
echo "Exact approved cover imported and staged. Review git diff --cached --stat, then commit and push."
