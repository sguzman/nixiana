# Book I completion desk audit — 2026-12-12

P005–P008 drafted using N01 (derivations), N02 (realise), N03/N05 (store objects and references), N09 (store paths), all previously registered. Additional official-manual leads:
- N10 https://nix.dev/manual/nix/2.31/language/derivations
- N11 https://nix.dev/manual/nix/2.31/language/import-from-derivation

N10/N11 are identified leads, not verified in a fresh page retrieval during this iteration; confirm exact URL/content before marking source audit final. No runtime experiments executed.

P005: output names vs object paths; references are not inferred from common origin. Check whether the closure implication should explicitly say indirect references in final prose. P006: immutability vs retention; ordinary input-addressed nondeterminism can conflict at a path; no absolute promise of changed content always yielding new path. P007: coexistence of distinct paths vs selection; no claim about all programs' runtime compatibility. P008: evaluation/realization/use conceptual distinction; evaluation is not always entirely free of build/store effects, notably IFD. Review against exact N10/N11 wording.

Next: consolidate source records and terms, add figures for seven undrawn propositions, ensure P004 remains synchronized, and prepare Book I interior draft render separate from the stable four-leaf proof. Final cover and numbering reconciliation remain open. No claim of complete Book I publication.
