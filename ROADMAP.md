# Campaigns

| ID | Deliverable | Status |
|---|---|---|
| P00 | Repository scaffold, state, canonical constraints, initial Typst proof | In progress: source authored; build unverified |
| P01 | Recover original title and cover, archive three generated pages, source provenance and rights | Pending; three library images located |
| P02 | Research and settle year, region, material culture, chronology, language family and permitted visual anachronisms | Working anchor and source map committed; material/typographic evidence pending |
| P03 | English register/orthography guide, source corpus and versioned conceptual lexicon | In progress: pilot house style, 17 observed forms/features, 1 later bibliographic quotation, 21 candidate terms v0.3; independent technical witness inspected, dictionary/general prose validation pending |
| P04 | Reproducible Nix publishing pipeline, lock, checks, fonts, PDF and page rendering | First x86_64 CI build passed; lock and artifact verified; repeat-build/other architecture pending |
| P05 | Cover recovery and complete book-object design; historic title leaf and paratext now required | Prototype A superseded by user critique; freeze as comparison; P05B active |
| P05B | Historical layout grammar, witness measurements, licensed type proxies, 2–4 page B proof, user comparison gate | B1 approved; B3 four-page proof user-approved; Books I–III source and plates authored; Complete English interior CI passed; synoptic revision verified except small M-mark correction pending; documentary technical audit 32/32 complete; linguistic and full-size figure QA pending |
| P06 | Volume I English manuscript outline, technical fact check, proposition sequence and diagram grammar | 32 outlined; 32/32 first-pass drafted and illustrated; comprehensive source and linguistic review pending |
| P07 | Volume I English complete draft and editorial review | Book I eight-leaf CI passed and contact sheet inspected; Book II 8/8 first-pass draft; Books III/IV 8/8 drafted; editorial and final layout pending |
| P08 | German, Italian, Dutch, French, Spanish, Danish and Latin pilot leaves with independent research dossiers | Pending |
| P09 | Complete Volume I in reviewed editions; common proposition IDs, locale-specific typography and diagrams | Pending |
| P10 | Cross-edition visual QA, print and digital outputs, provenance and release | Pending |

Do not translate the whole manuscript before the English proof and common concept/diagram schema are settled. Historical decisions are provisional until P02. The user reviews a coherent visual batch, not every small iteration. Scope ends at the initial reviewed multilingual Volume I release in the eight approved languages. See canon/series.md and canon/volumes.toml for future-volume boundaries. Later volumes are candidates only. Original cover scope/title must be reconciled at P01/P06 before manuscript freeze. Series planning is complete at scaffold level; actual builds remain unverified.
 
Series internal planning completed. V02–V06 explicitly parked in volumes/parked.md; no work beyond planning. V01 outline and machine-readable index live in volumes/v01/. Next actionable work: historical anchor research P02 and reproducible build verification P04; keep P01 cover/binary transfer open. First proof batch P004/P012/P021/P026; reconcile source numbering before freeze.

P02 working anchor selected: Nuremberg 1495, evidence horizon 1475–1500. See canon/world.md, research/history/sources.md, research/languages/README.md. Continue P02 leaf-level material evidence and P03 English attestation ledger; P04 remains unverified. No later-volume work.

English lexical evidence v0.5.0: 29/29 entries classified, limited dictionary and 1481 technical excerpt evidence, full linguistic review pending.

Full 1481 keyed scientific witness recovered; lexical v0.6 and paired orthographic concordance committed. Targeted normalization and grammar review pending.

English house orthography pass 01A/B committed, 134 manuscript substitutions, lexicon v0.7.0; grammar and render checks pending.

Orthography CI passed; Book I first-pass grammatical review 8/32, new CI pending.

## P05C — Complete book-object campaign (user-approved)
- P05C0 anatomy and physical/digital output contract: committed.
- P05C1 finish interior semantic figure/spacing refinements and render regression.
- P05C2 original cover reconciliation; frontispiece, short-title, preface, table prototype. Cover still unresolved; use provisional title only in clearly marked proofs.
- P05C3 closing explicit/colophon, original printer device and binding surfaces (front/rear pastedowns, flyleaves, rear board; spine separate).
- P05C4 integrated English complete book proof, leaf parity and completeness checks, user visual QA. No release until original cover resolved or user approves replacement. P08 follows settled English reference. See design/book-anatomy.json.

## P11-1847 — parked future edition family
See [campaign roadmap](campaigns/1847/README.md) and machine-readable roadmap.json. Nine stages V47-00–08; all eight languages, V01 only. Do not execute without explicit reopening. P05C now uses approved original 1495 cover R-COVER-02, not original 1847 image; finish active 1495 before opening this future campaign.

P08 activated: English compact design reference frozen at d3063bc (CI verified; latest independent raster inspection pending). P08-DE01 source dossier complete, DE02–05 pending. See research/languages/de/README.md. Seven locale pilots are authorized, not wholesale translations yet. P11 parked.
