# Editorial decision ledger

This ledger is a public project deliverable, not merely build documentation. Record each substantive historical, linguistic, artistic, technical or scope decision here with stable ID, date, status, authority, rationale, evidence and consequences. User-approved decisions differ from delegated editorial choices. Never promote a candidate to historical fact by repetition. Retain superseded entries and link replacements; update affected edition dossiers and manuscripts when a decision changes.

| ID | Date | Decision | Status / authority | Rationale / evidence |
|---|---|---|---|---|
| D001 | 2026-12-12 | Multilingual historical language registers (en/de/it/nl/fr/es/da/la) | User approved | User expressly endorsed eight registers; see editions/registry.toml |
| D002 | 2026-12-12 | Loose origin c.1490, Upper German scholarly world | Superseded by D006 | Initial working hypothesis |
| D003 | 2026-12-12 | Byrne-inspired primary-color geometry and admired original cover; no separate title page | User approved | Recovered visual examples; references/README.md, design/art-direction.md |
| D004 | 2026-12-12 | Volume structure with bounded scopes | User approved | canon/series.md |
| D005 | 2026-12-12 | Only V01 active; V02–V06 planned and parked | User approved | volumes/parked.md; initial release eight languages |
| D006 | 2026-12-12 | Fictional Nuremberg 1495 anchor; linguistic witness window 1475–1500 | Delegated working decision | canon/world.md; H01–H08, historically plausible multilingual print context; may change if original cover contradicts |
| D007 | 2026-12-12 | Latin scholarly exemplar and localized vernacular witnesses | Delegated working fiction | canon/world.md; not a claim of historical existence |
| D008 | 2026-12-12 | Typst with Nix and nixpkgs 25.11 | Delegated provisional implementation | flake.nix; lock/build pending |
| D009 | 2026-12-12 | English register: learned late-fifteenth-century Westminster print prose | Delegated pilot policy | E01–E08, especially Caxton's 1490 translation preface and 1481 science book; see English dossier |
| D010 | 2026-12-12 | Moderately conservative editorial spelling; readable expansion of abbreviations; no random archaizing | Delegated pilot policy | English dossier; exact historical features remain subject to corpus audit |
| D011 | 2026-12-12 | Historical terms separated from new technical senses, coined phrases and deliberate modern tokens | Editorial policy | User requested vocabulary decisions as repository content; lexicon evidence contract |
| D012 | 2026-12-12 | Original cover title/scope remains unresolved; no substitution with working title | User constraint | references/README.md; original image not recovered |
| D013 | 2026-12-12 | 32 propositions, four books, 60–100 pages candidate | Delegated plan | volumes/v01/outline.md; not a final quota |

## Change procedure

Add a new row or detailed decision record, not silent revisions. For language decisions, cite attestation IDs, affected concept IDs and edition(s); list rejected alternatives. Mark claims as verified-source, provisional, fictional or deliberate anachronism. A policy may be adopted for a pilot without claiming the historical reconstruction is validated. Keep public editorial exposition separate from internal handoff; no invented quotations or bibliographic details.

## Audit 02 decisions

| ID | Date | Decision | Status / authority | Rationale |
|---|---|---|---|---|
| D014 | 2026-12-12 | descripcion replaces declaracion in English pilot | Delegated, provisional | E11 direct Caxton form, constructed technical extension |
| D015 | 2026-12-12 | accorde replaces concordaunce in English pilot | Delegated, provisional | E13 direct Caxton agreement sense |
| D016 | 2026-12-12 | makyng denotes local construction, not all realization | Delegated, technical clarification | E12; realization can include substitution |
| D017 | 2026-12-12 | Figure-reference, contrastive definitions and multilingual glosses as rhetorical model | Delegated, provisional | E17–E20; independent 1486 technical prose, not Westminster dialect authority |
| D018 | 2026-12-12 | Preserve diplomatic source forms separately from house spelling | Delegated, provisional | State Library Victoria spelling discussion; no arbitrary final e |

See research/languages/en/source-audit-02.md for alternatives, source URLs and remaining gaps.

## Proof audit decisions

| ID | Date | Decision | Status / authority | Rationale |
|---|---|---|---|---|
| D019 | 2026-12-12 | Distinguish makyng (build) from havynge of the werke (realization) | Delegated pilot; phrase unverified | N02; E12 attests only makyng |
| D020 | 2026-12-12 | Strict reachability for proper antecedents; separate store-reference closure | Delegated technical policy | N01/N03/N04; P012 example excludes root by definition |
| D021 | 2026-12-12 | Labeled geometry and edge direction, no Q.E.D. on contingent engineering claims | Delegated pilot design | design/diagram-grammar.md and four-proof audit; visual QA pending |

Technical references in volumes/v01/technical/proof-audit.md. Candidate English phrases and titles remain subject to linguistic review.

| D022 | 2026-12-12 | Exact nixpkgs revision and volume-aware four-leaf target; read-only CI | Delegated implementation, runtime unverified | docs/publishing.md; existing en-proof alias retained |
| D023 | 2026-12-12 | Reusable Typst layout reads structured manuscript; English SVG plates as first proof | Delegated pilot, visual QA pending | typesetting/style.typ and plates; embedded labels to be localized later |

| D024 | 2026-12-12 | Enlarge body and hierarchy, framed initials, double rules, Roman proposition headings; preserve semantic diagram colors | Delegated visual pilot, re-render pending | design/reviews/visual-01.md; no final visual approval |

| D025 | 2026-12-12 | Initial four-page visual direction approved, final book still subject to review | User approved initial direction | design/reviews/visual-02.md; second render not approved |
| D026 | 2026-12-12 | Moderate typography and make CI structural checks diagnostic after failed refinement | Delegated recovery | design/reviews/visual-02.md; next build pending |

| D027 | 2026-12-12 | Preserve separate four-leaf proof while completing Book I manuscript; unify source before release | Delegated implementation | volumes/v01/manuscript/en/README.md; duplicate P004 currently synchronized |

| D028 | 2026-12-12 | Book I JSON canonical; four-leaf proof refers to P004 rather than duplicating text; separate eight-leaf target | Delegated implementation, CI pending | editions/en/book-i.typ and proof.typ; shared flake build checks |

## Historical layout refoundation

| ID | Date | Decision | Status / authority | Rationale |
|---|---|---|---|---|
| D029 | 2026-12-12 | Supersede modern Prototype A as release direction; preserve exact reproducible source | User requested and approved | User identified contemporary composition; design/prototypes.md |
| D030 | 2026-12-12 | Ratdolt technical layout, Nuremberg regional composition, independent locale type research | Delegated candidate, evidence-backed | L01–L08; exact measured leaves/fonts pending |
| D031 | 2026-12-12 | Continuous text, mirrored figure lane, restrained rubrication; Byrne colors primarily in figures | Delegated grammar candidate | LG01–LG12; B render and approval pending |

| D032 | 2026-12-12 | Test 170×235 mm sheet with 100mm text measure and 40mm exterior lane; catalog benchmarks not scan measurements | Delegated B pilot | design/layout-metrics.md |
| D033 | 2026-12-12 | Missaali 2.0 textura as temporary historically sourced proxy, not final English bâtarde | Delegated comparator | design/typefaces.md; CI and actual glyph review pending |

| D034 | 2026-12-12 | Adopt Prototype B visual direction and preserve Missaali as approved baseline | User approved | First B render; further period/locale research and final design review remain open |

| D035 | 2026-12-12 | Preserve B1 baseline; test B2 mirrored page margin with anchored opening and independently flowing remainder; original opening H | Delegated implementation, unrendered | design/incunable-flow.md |

| D036 | 2026-12-12 | Test bounded 32mm figures and conditional paragraph packing in B3; preserve verified B2 | Delegated experiment; visual check pending | design/incunable-compact.md |

| D037 | 2026-12-12 | Adopt compact B3 Books I–II visual direction as working baseline | User approved combined proof | design/reviews/incunable-03.md; release QA still pending |

| D038 | 2026-12-12 | Reserve standalone concluding synoptic leaf for P032; retain ordinary B3 compact cuts | Delegated candidate, render pending | design/synoptic-plate.md |

| D039 | 2026-12-12 | P032 separated conceptual panels, repeated object identities, symmetric physical page | Delegated correction, render pending | design/reviews/volume-i-interior-01.md |

| D040 | 2026-12-12 | Classify historical base-form evidence separately from fictional technical sense; retain compasse metaphor provisionally | Editorial, review pending | research/languages/en/source-audit-03.md |

| D041 | 2026-12-12 | Use full 1481 Myrrour keyed witness for measured orthographic comparison, retaining other period sources | Editorial evidence, normalization pending | research/languages/en/source-audit-04.md |

| D042 | 2026-12-12 | Apply selected Caxton orthography to English text and quoted keys, retain normalized u/v and i/j | Delegated editorial choice; render pending | research/languages/en/house-orthography.md |

| D043 | 2026-12-12 | Contextual grammar review with attested reader-directed explanation, conditional/temporal/connective and necessity constructions; retain mathematical stipulations provisionally | Delegated editorial choice | research/languages/en/grammar-register.md |

| D044 | 2026-12-12 | Full book-object completion including original cover and separate short-title leaf, frontispiece, preface, table of rubrics, explicit/colophon, binding leaves and rear board | User approved; supersedes earlier no-title-page constraint | design/book-anatomy.md; original cover still mandatory unless user approves substitute |
| D045 | 2026-12-12 | Separate binding surfaces from printed block, facing frontispiece/title, track physical recto/verso; restrained plain linings and colophon-first imprint | Delegated editorial plan, not rendered | BA01–05; design/book-anatomy.json |

| D046 | 2026-12-13 | Separate short-title leaf and facing frontispiece retained alongside the mandatory original exterior cover | User-approved clarification; supersedes D003's no-title-page wording and stale README/art-direction statements | D044/D045; short-title leaf is not a cover substitute, and exact title remains unresolved until original cover recovered |

| D047 | 2026-12-13 | Original cover and exact title recovered; source attributed to @cafkafk; London 1847 imprint transcribed | User-supplied evidence; setting reconciliation pending | references/ATTRIBUTION.md; no rights inference or silent revision of D006/D009 |

| D048 | 2026-12-13 | Keep 1495 as independent active era; new generated cover R-COVER-02 approved by user | User approved; supersedes D012/D047 cover-setting conflict for 1495 | references/cover-1495.md |
| D049 | 2026-12-13 | Park independent 1847 V01 edition family in same eight languages, with era-specific linguistic and visual research | User requested future campaign; no execution | campaigns/1847/README.md |

| D050 | 2026-12-13 | English design approved subject to fewer empty pages; compact reading PDF omits four redundant flyleaf faces, retains pastedowns and printed-leaf parity | User feedback; delegated implementation | design/reviews/user-qa-01.md |

| D051 | 2026-12-13 | English compact design reference d3063bc; German pilot anchored to 1493 Nuremberg vernacular with Schwabacher research target | Delegated editorial choice, not specialist authentication or font lock | volumes/v01/editorial/english-reference.json; research/languages/de/README.md |
