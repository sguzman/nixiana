"""Assemble a reading PDF from already validated, independent printed leaves.
No renumbering of the printed block; binding faces are not printed folios.
"""
import hashlib
import json
import re
import subprocess
import sys
import tempfile
from pathlib import Path

def run(*args):
    return subprocess.check_output([str(x) for x in args])

def count(pdf):
    return int(re.search(rb"^Pages:\s+(\d+)", run("pdfinfo", pdf), re.M).group(1))

def raster_hashes(pdf, prefix):
    run("pdftoppm", "-r", "72", pdf, prefix)
    files = sorted(prefix.parent.glob(prefix.name + "-*.ppm"),
                   key=lambda p: int(p.stem.rsplit("-", 1)[1]))
    return [hashlib.sha256(p.read_bytes()).hexdigest() for p in files]

def main():
    boards, binding, block, binding_json, block_json, output, manifest = map(Path, sys.argv[1:])
    br = json.loads(binding_json.read_text())["faces"]
    pr = json.loads(block_json.read_text())["pages"]
    assert count(boards) == 2 and count(binding) == len(br) == 6
    assert [p["id"] for p in br] == [
        "front-pastedown", "front-flyleaf-recto", "front-flyleaf-verso",
        "rear-flyleaf-recto", "rear-flyleaf-verso", "rear-pastedown"]
    n = count(block)
    assert n == len(pr) and n % 2 == 0
    assert [p["page"] for p in pr] == list(range(1, n + 1))
    assert pr[0]["role"] == "protective-recto"
    assert pr[-1]["role"] == "intentional-blank-verso"
    assert pr[6]["role"] == "main-text" and pr[6]["side"] == "recto"
    assert not output.exists(), f"Refusing to overwrite {output}"
    with tempfile.TemporaryDirectory() as temp:
        td = Path(temp)
        run("pdfseparate", boards, td / "board-%d.pdf")
        run("pdfseparate", binding, td / "binding-%d.pdf")
        run("pdfunite", td / "board-1.pdf",
            *(td / f"binding-{i}.pdf" for i in range(1, 4)),
            block, *(td / f"binding-{i}.pdf" for i in range(4, 7)),
            td / "board-2.pdf", output)
        assert count(output) == n + 8
        bh = raster_hashes(boards, td / "boards")
        eh = raster_hashes(binding, td / "ends")
        ph = raster_hashes(block, td / "printed")
        rh = raster_hashes(output, td / "reading")
        assert len(bh) == 2 and len(eh) == 6 and len(ph) == n
        assert rh == bh[:1] + eh[:3] + ph + eh[3:] + bh[1:], "Raster parity regression"
    roles = ([{"role": "front-board"}] +
             [{"role": p["id"]} for p in br[:3]] +
             [{"role": p["role"], "printed_page": p["page"], "side": p["side"]} for p in pr] +
             [{"role": p["id"]} for p in br[3:]] +
             [{"role": "rear-board"}])
    manifest.write_text(json.dumps({
        "status": "reading-proof; not print imposition",
        "render_comparison_dpi": 72, "raster_parity": True,
        "pages": [dict(p, reading_page=i) for i, p in enumerate(roles, 1)]
    }, indent=2) + "\n")
    print(f"Verified {n+8} reading faces; all source page rasters identical at 72 dpi")

if __name__ == "__main__":
    main()
