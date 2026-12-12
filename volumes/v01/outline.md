# Volume I — proposition plan

Status: active editorial outline; not historically edited or technically source-verified. The original cover title and scope are unresolved and control final acceptance. Working English headings are modern glosses with tentative historical flavor. All proposition numbers below are stable editorial IDs, not promises about the final printed numbering. The recovered examples' printed Book I Prop. IV/V/VI are preserved in the reference register; this plan does not silently treat the example page numbering as authoritative. P06 must reconcile them before manuscript freeze.

Target: 32 substantive propositions in four books; approximately 60–100 interior pages, subject to visual proof, source scope and readability. Cover first, no separate title page. Provisional page budget: 4–8 opening definitions/contents, 48–72 proposition pages, 4–12 synoptic plates, index/colophon or companion editorial apparatus. Do not pad to meet a page quota.

## Book I — Fundamental Principles

Establish the ontology and distinguish a description, realization, store object and path.

| ID | Working proposition | Technical objective | Figure | Prerequisites (volume sequence) |
|---|---|---|---|---|
| V01-B01-P001 | Of Works and Their Descriptions | Distinguish specification from execution; introduce the vocabulary. | Side-by-side work and prescription | — |
| V01-B01-P002 | Of the Store and Its Objects | Describe the store as a collection of objects and references, not merely a directory. | Store compartments and referenced objects | 001 |
| V01-B01-P003 | Of the Identity of Store Paths | Distinguish path identity from content identity; introduce input- and content-addressed cases. | Two path schemes contrasted | 002 |
| V01-B01-P004 | Of Derivations and the Store | Explain the builder specification and realization into store outputs; distinguish derivation from result. | Source → derivation → realization → store | 001,002,003 |
| V01-B01-P005 | Of the Several Fruits of a Work | Introduce multiple named outputs and their independent references. | One derivation branching to outputs | 004 |
| V01-B01-P006 | Of Immutable Works | Explain immutability of registered store objects; distinguish deletion from mutation. | Fixed objects and newly realized alternatives | 002,003 |
| V01-B01-P007 | Of Works Existing Together | Explain coexistence of different store paths and why this differs from overwriting. | Two versions side by side | 003,006 |
| V01-B01-P008 | Of the Passage from Description to Reality | Distinguish evaluation, realization, and use; defer Nix language mechanics to V02. | Three-phase diagram | 004,005 |

## Book II — Relations and Dependencies

Develop the graph vocabulary without confusing build inputs with runtime references.

| ID | Working proposition | Technical objective | Figure | Prerequisites (volume sequence) |
|---|---|---|---|---|
| V01-B02-P009 | Of Antecedents | Introduce direct input dependencies. | Two predecessors and one work | 004 |
| V01-B02-P010 | Of the Order of Construction | Show a topological construction order for an acyclic dependency graph. | DAG with valid build orders | 009 |
| V01-B02-P011 | Of Common Antecedents | Show shared inputs and avoid the implication that shared inputs are necessarily rebuilt. | Diamond DAG | 009,010 |
| V01-B02-P012 | Of the Totality of Antecedents | Define transitive reachability in a graph. | Highlighted transitive closure | 009,011 |
| V01-B02-P013 | Of the References of Realized Works | Distinguish output references from derivation inputs. | Two overlaid but distinct graphs | 004,009 |
| V01-B02-P014 | Of the Closure of a Work | Define runtime/store closure using references. | Reachable subgraph from output | 013 |
| V01-B02-P015 | Of Missing and Available Antecedents | Distinguish absent objects from available inputs; introduce realization planning. | Availability states on graph | 010,014 |
| V01-B02-P016 | Of the Economy of Common Works | Explain reuse of shared objects without equating deduplication and determinism. | Shared closure vs duplicated conceptual tree | 011,014,015 |

## Book III — Purity and Concordance

Separate source identity, isolation, input specification and output reproducibility.

| ID | Working proposition | Technical objective | Figure | Prerequisites (volume sequence) |
|---|---|---|---|---|
| V01-B03-P017 | Of Declared and Extrinsic Influence | Distinguish declared inputs from untracked influences. | Boundary with declared and extrinsic arrows | 004,009 |
| V01-B03-P018 | Of the Enclosure of the Builder | Explain sandboxing as a constraint, not an absolute reproducibility guarantee; qualify platform differences. | Builder enclosure and permitted inputs | 017 |
| V01-B03-P019 | Of Uncertain Instruments | Show clocks, randomness and other nondeterminism as counterexamples. | Identical input, unequal outputs | 017,018 |
| V01-B03-P020 | Of the Concordance of Two Works | Define agreement of outputs under stated comparison assumptions. | Two builders and comparison | 019 |
| V01-B03-P021 | Of Channels, Pinning, and Drift | Adapt the recovered Prop. V as a source-identity lesson; do not equate channel and derivation. | Pinned and moving source identities across time | 003,017 |
| V01-B03-P022 | Of Seals and the Identity of Sources | Explain fixed revisions and content hashes; distinguish revision identifiers from hashes. | Revision vs content identity | 021 |
| V01-B03-P023 | Of the Constancy of a Prescription | Explain why pinning inputs alone is insufficient; relate declared sources, environment and builders. | Multiple conditions for reproducibility | 019,020,022 |
| V01-B03-P024 | Of the Examination of Fruits | Describe rebuild comparison as evidence rather than proof of universal determinism. | Independent outputs with match/mismatch | 020,023 |

## Book IV — Preservation and Substitution

Explain basic reuse, substitution and lifecycle; defer operational administration to V06.

| ID | Working proposition | Technical objective | Figure | Prerequisites (volume sequence) |
|---|---|---|---|---|
| V01-B04-P025 | Of the Availability of Works | Distinguish already-present output, buildable output and absent output. | Three availability states | 015 |
| V01-B04-P026 | Of Binary Caches and Substitution | Adapt recovered Prop. VI; contrast local realization and obtaining a store object from a configured substituter. | Local and substitute routes | 004,025 |
| V01-B04-P027 | Of the Testimony of Distant Archives | Introduce trust policy and verification; defer signing mechanics and administration. | Trusted/untrusted source boundary | 026 |
| V01-B04-P028 | Of the Preservation of Necessary Works | Explain reachability from GC roots; distinguish roots and closure. | Root and reachable objects | 014 |
| V01-B04-P029 | Of the Purgation of Unclaimed Works | Explain collection of unreachable objects; no destructive commands in facsimile proof. | Before/after graph | 028 |
| V01-B04-P030 | Of Former Generations | Explain retained roots/generations as a means of preserving earlier states; defer NixOS specifics to V04. | Earlier/current roots sharing objects | 007,028 |
| V01-B04-P031 | Of the Return to a Former Work | Explain reuse of preserved earlier outputs and limits when objects have been removed. | Return path through retained output | 025,030 |
| V01-B04-P032 | Of the Whole Art in Brief | Synthesize specification, dependency, realization, preservation and reuse with conditions clearly stated. | Full-page synoptic plate | 008,014,023,026,029 |

## First illustrated proof batch

- P004: derivation and store (reference Prop. IV).
- P012: dependency closure plate (new geometry proof; keep build graph distinct from runtime closure).
- P021: channels, pinning, drift (reference Prop. V).
- P026: caches and substitution (reference Prop. VI).

Four leaves are a design sample, not a finished volume. Pair with the recovered/reconstructed cover when available. Review historical voice, readability, rich palette, geometry, typography, page balance, fidelity to reference, conceptual precision. If cover is still unavailable, mark cover QA incomplete; do not invent the exact original title. A final numbering reconciliation will maintain a source-to-production mapping. No title page.

## Editorial gate per proposition

Each record needs primary Nix manual/source citations and version context, a testable modern statement, any assumptions/counterexamples, historical language dossier links, diagram semantics and a localizable label list. Distinguish mathematical demonstrations from engineering descriptions or empirical evidence. Later editions translate the meaning, not the English syntax. Maintain localized folio maps and modern English editorial glosses separately. P06 must verify every objective against sources and correct any inaccuracies before writing the full text.
