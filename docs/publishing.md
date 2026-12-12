# Publishing pipeline — P04

Current target is **interior proof only**, four sample leaves, no cover or title page. The data source is volumes/v01/proofs/en/drafts.json. The Typst entrypoint reads the JSON at compile time; layout lives in typesetting/style.typ. Four English vector plates are stored under typesetting/plates/en. Their geometry is original and their labels currently embedded in SVG; later locale-aware generation is a future requirement, not implemented. Plates are prototypes; P004 includes a dotted store membership relation, P012 a diamond of prerequisites, P021 source identity in two time columns, P026 availability routes. P026 is a simplified conceptual diagram, not an exhaustive failure/fallback flowchart; it needs visual/semantic inspection before approval.

## Commands

- `nix flake lock` — bootstrap missing lock; review and commit the generated lock, never fabricate narHash.
- `nix build .#v01-en-proof` — four-leaf PDF, PNGs and metadata in result.
- `nix flake check` — exact four-page count, expected IDs on each page, four PNGs, nonempty PDF and structured draft sanity check.
- `nix develop` — Typst/Poppler/jq shell.

Pinned nixpkgs commit b6018f87da91d19d0ab4cf979885689b469cdd41 (nixos-25.11 branch GitHub API returned June 30, 2026 committer date). The input is fixed by revision but lock and actual evaluation are not yet verified. Typst bundled fonts only; --ignore-system-fonts, Libertinus Serif. Timestamp zero is an editorial build setting. Byte reproducibility across multiple builds/architectures remains untested. CI x86_64 Linux only; aarch64 target declared, not exercised. Actions pinned to fetched commit SHAs; read-only checkout, no repository write, no secrets.

CI emits the generated lock to logs, then checks and builds. When successful, inspect artifact pages at reading scale for overflow, text/figure alignment, glyphs, line direction, source resemblance and typographic quality. Automated page count and text extraction are not a substitute for visual QA. No user QA request until successful build and internal inspection. If CI workflow creation or execution fails, record exact error and recover. Original cover and reference binary transfer are separate outstanding work.

## CI recovery 01
Run 49008857323 generated the lock successfully, then failed evaluation because poppler_utils was renamed to poppler-utils. Genuine generated lock recovered from job 150742854208 logs and committed. CI now requires the committed lock. Actual PDF compilation remains pending.

## Successful build and review
Run 49009143740 passed all stages, artifact 16630704817 downloaded and SHA-256 verified. Typst 0.14.2, four pages and four PNGs. See design/reviews/visual-01.md for visual findings and unverified second iteration. CI still checks page count and ID placement. No full release or cover.

## Recovery run 05
Run 49014959654, commit ca6f365dd28536ea91231ad9c8fd99ecaadfb728, passed lock verification, build/check and artifact upload. Artifact 16634147127 (GitHub digest sha256:0d174e90370f74c01104adc538977a0142dc43cf9b5e04fe23acfdae014b204f) downloaded via connector. Revised pages not yet visually inspected. Book I text expansion is independent of the four-leaf proof target.

## Continuous Book I interior target
`nix build .#v01-en-book-i` produces an eight-leaf draft PDF, PNGs and metadata. It uses canonical book-i.json; the four-leaf sample resolves P004 from that same source. Both targets use shared page-count, sequence, per-page ID and PNG checks. CI uploads separate artifacts. New target not yet tested; existing four-leaf layout unchanged. This is not the 60–100-page final Volume I. Seven new SVGs are authored, not visually approved; locale-specific label generation remains pending.

Run 49016921043 passed both build targets. Book I artifact 16634614510 SHA-256 independently verified; eight pages confirmed and contact sheet inspected. See design/reviews/book-i-01.md. Full-size visual QA pending.

Historical B target: `nix build .#v01-en-incunable-proof` (separate workflow and artifact). Uses pinned TeX Live Missaali dependency, XML validation, font inventory and embedding checks, source trace and title extraction. No fixed page count; check prose/figure completeness and actual page parity visually. First build pending.

`nix build .#v01-en-incunable-book-i` is B2 full Book I. Separate historical artifact; exact page count not imposed. Adds strict normalized extraction checks for all 8 titles, claims and paragraphs, using a small Python build-only verifier. B1 and A remain available. First CI run pending.

B2 run 49021128856 passed, artifact 16636772887 digest verified; 3 pages with all 8 titles, claims and paragraphs passing extraction check. See design/reviews/incunable-02.md.

`nix build .#v01-en-incunable-books-i-ii` produces the compact B3 combined proof, separate artifact, strict 16-proposition text checks and P012 comparator equality. First build pending.

B3 run 49022888051 passed, artifact 16636933822 digest verified; four pages and 16 propositions. See visual review incunable-03.md.

`nix build .#v01-en-incunable-books-i-iii` extends approved B3 with Book III; strict extraction for 24 propositions and equality of P012/P021; CI pending.

`nix build .#v01-en-incunable-volume-i` produces the complete English interior proof with 32 propositions and concluding synoptic leaf, strict extraction and comparator equality. Cover and release review pending.

Full English interior run 49025824284 succeeded; artifact 16639081627 digest verified, ten pages, all 32 propositions extracted, visual review in design/reviews/volume-i-interior-01.md. Cover not included.
