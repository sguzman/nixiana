# Controlled layout grammar — v1.0 candidate (P05B)

User approved refounding layout on circa-1495 early-print architecture after identifying Prototype A as too modern. This supersedes A as the release direction without invalidating manuscript or pipeline work. The historical target is a fictional incunable, not a fake historical object. Ratdolt 1482 is the primary technical composition model; Nuremberg 1493 regional model; Byrne 1847 deliberate color exception. See layout-witnesses.md and machine-readable layout-grammar.json. Neither measured ratios nor period-specific fonts are settled.

## Composition language

`volume := cover book+ colophon`; `book := incipit proposition+`; `proposition := marker initial? claim prose+ figure*`; `leaf := running-head? text-measure exterior-figure-lane folio-mark?`. A proposition may cross a page boundary; a leaf may contain several propositions. The semantic IDs, modern glosses and source ledger are editorial data, not visible period furniture. Text/figure anchor relationships persist across pagination and languages. A separate short-title leaf is required by D044/D046; keep it spare and period-informed, and do not treat it as a replacement exterior cover.

Ordinary leaves have a compact reading measure beside an exterior lane reserved for small technical figures; mirror on recto/verso. Use larger integrated cuts only when necessary. Figure labels should be short and integrated with prose, preferably lettered geometry and a textual explanation, not modern card captions. Use rubric/initial sparingly, larger ornament at opening. Avoid modern page-sized boxes, repeated large headings and symmetric whitespace. Historic type family is not settled for English: compare late Caxton witnesses, Rotunda and other Gothic candidates; do not use indiscriminate fantasy blackletter. Maintain readable selectable type, historic glyph policy and license provenance.

Rules, severity, evidence and test geometry in layout-grammar.json. Test dimensions are proposed values for the same A/B sheet size, not extracted from manuscripts. Final page density and size remain negotiable; no padding or invented historical features to force page count.

## Prototype B acceptance

Compose P001–P004 in continuous sequence and P012 as a complex-figure stress test. Aim for 2–4 natural proof pages, not fixed one-page-per-proposition. Keep A targets and fonts unchanged, use separate B target. Compare matched content and actual spreads, inspect full-scale figures and type. Verify text preservation using a trace manifest and extracted text, not exact per-page ID positions. Require no overlaps, legible labels, figure-to-text correspondence, period-looking composition and documented font evidence. Only after user approves B, migrate the rest. Manuscript expansion remains independent but pause visual expansion under A.

## Book-object architecture (D044/D045, superseding earlier title-page constraint)
See design/book-anatomy.md and design/book-anatomy.json. Original cover remains binding requirement; a separate short-title leaf, facing frontispiece and opening/closing/binding matter are now mandatory. Where earlier text says no additional title page, this decision supersedes it. Preserve restrained period layout and separate exterior/binding surfaces from printed text block.
