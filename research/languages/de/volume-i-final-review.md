# German Volume I — completed working edition and parking review

2026-12-13. User-directed stopping point: complete German Volume I and park Nixiana. No subsequent language or volume authorized.

## Verified deliverable
- Build commit 86a570db24f82236b72928dac149904b10272503; German CI 49154169398 and English regressions 49154169444 / 49154169434 succeeded.
- Artifact 16692374954; independently verified ZIP SHA-256 618a47e41e27249ac671cfe7055af81a78f8a381e7238eadfd60b8de3b2590b7.
- Four books, 32 ordered propositions, 32 SVG plates; canonical gloss/ID checks, pilot consistency, strict text extraction and font checks passed in CI.
- PDF: 14 pages, 170 × 235 mm, Typst 0.14.2; embedded subset Unicode-mapped yswab and Libertinus Serif.
- Actual 14-page contact sheet inspected: Books I–IV begin on pages 1, 4, 7, 10; proposition XXXII on page 13; full-page five-panel synthesis on page 14. Exterior margins alternate correctly on pages 1–12. All 31 marginal cuts and final synthesis visible; no obvious clipping or collisions at contact-sheet scale. Natural lower-page whitespace retained. Full-page synthesis deliberately separated from concluding prose.

## Reproduction
nix build .#v01-de-incunable-volume-i
PDF in result/nixiana-v01-de-incunable-volume-i.pdf; CI artifact also contains raster leaves and trace. GitHub artifact retention is finite; source and pinned build remain durable.

## Limitations and parked work
Working historical edition, not certified authentic 1495 German or publication-ready print edition. Specialist linguistic review, primary arithmetic source comparison, historical morphology/lexicon authentication, full-size print QA, and P004 store-membership illustration refinement remain open. Semantic checks are author review and canonical modern gloss parity, not independent translation certification. English reference unchanged. Italian, Dutch, French, Spanish, Danish, Latin, 1847 family and Volumes II–VI remain parked. No additional campaign is initiated.
