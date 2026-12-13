# Series architecture — editorial decision, 2026-12-12

The user enthusiastically approved all eight proposed historical language registers and delegated the series scope and planning. The series format is adopted. The original meme cover identifies Volume I and has a stated scope; its exact title and wording remain unrecovered. Use that cover as primary evidence. Do not canonize the working subtitles below as titles or replace the cover. Reconcile Volume I with the original scope before manuscript freeze; if the scope must change, record why. A separate short-title leaf is now required as part of the user-approved complete book-object architecture.

## Proposed volumes

| ID | Working English subtitle | Owns | Excludes / hands off |
|---|---|---|---|
| V01 | The Foundations of Nix | Store objects and paths, derivations, dependencies, purity and reproducibility distinctions, pinning, substitution introduction | Language depth V02; packaging implementation V03; system configuration V04; composition V05; cache operations V06 |
| V02 | The Language of Nix | Values, expressions, bindings, functions, sets, lists, scope, lazy evaluation, recursion | Build/package tooling V03; module semantics V04 |
| V03 | The Art of Construction | Builders, package construction, stdenv, dependency classes, build/host/target distinction, cross-compilation, build debugging | Distributed operation V06 |
| V04 | The Ordering of Systems | NixOS module system, options, configuration composition, services, system generations, rollback | Generic language V02; flake/overlay mechanics V05 |
| V05 | The Concordance of Works | Flakes, locked inputs, overlays, composable package sets, reproducibility practice | Introductory pinning V01; distributed infrastructure V06 |
| V06 | The Commonwealth of Builders | Distributed builds, substituters, cache trust, roots, garbage collection, store maintenance | Foundational definitions V01 |

Volumes II–VI are candidate future works, not authorized production scope. Treat each as a coherent self-contained treatise with prerequisites and cross-references; add or split volumes only when pedagogically justified. The initial release scope remains Volume I in the eight approved languages. No automatic expansion into forty-eight publications. Do not delay Volume I for later volumes.

## Form and length

Each volume has one decorated cover, books or divisions, numbered propositions, diagrams, definitions, examples, demonstrations where justified, corollaries and occasional scholia. Avoid inventing mathematical proofs for empirical engineering claims. Candidate Volume I size: 24–40 substantive propositions, approximately 60–100 interior pages; these are planning ranges, not quotas. Let the original cover and readable page designs control the final scope and length. Start with three to five visually polished proof leaves before the full manuscript. Keep the original cover visually dominant, with a historically restrained interior short-title leaf. Editorial provenance and modern technical notes can live in an appendix or companion edition.

Use one conceptual outline, stable proposition IDs such as V01-B01-P004, and distinct locale-specific texts. Folio/page numbers, pagination, line breaks and chapter titles are not cross-edition identifiers. References use stable IDs resolved to the relevant edition. Art carries technical meaning through consistent shape/color grammar; labels must be localized independently of geometry.

## Editorial production matrix

Eight historical witnesses of one shared intellectual tradition: en, de, it, nl, fr, es, da, la. For each maintain a dated regional source dossier, linguistic decisions and attested/constructed lexicon, proposition text and glosses, figure labels, font/orthography support and editorial/visual checks. English is the first full reference edition; Latin is a planned scholarly witness, not a claim about the recovered meme. Do not describe unreviewed historical reconstructions as authentically attested language.

Implement future package targets as volume + edition, e.g. nix build .#v01-en, nix build .#v01-de; current en-proof target remains unchanged. Isolate locale inputs and volume content in Nix derivations when practical. A series-wide schema and shared components should not require unfinished books to build. Version each release with historical canon and conceptual schema revisions, independently of other volumes.

## Approved scope refinement

User explicitly approved detailed internal planning for all volumes and parking II–VI. See ../volumes/parked.md for internal divisions and ../volumes/v01/outline.md for the active 32-proposition plan. Only V01 may advance. A later volume requires explicit reopening after Volume I. The original cover remains the source of truth for final scope/title; recovered generated page numbering must be reconciled with production numbering.

## Book-object completion refinement
See design/book-anatomy.md and design/book-anatomy.json. All eight V01 editions must include the agreed book anatomy; exterior cover, binding leaves, frontispiece, title, preface, table, interior, explicit/colophon and rear surfaces. Locale-specific design, no later-volume production.


## Two historical edition families — user decision
The active 1495 family retains its existing eight languages and historical interior, with newly generated and user-approved R-COVER-02. The original 1847 meme cover R-COVER-01 remains attributed and is the reference for the separately parked P11-1847 campaign ([plan](campaigns/1847/README.md)). No 1847 production or V02–V06 production now. This supersedes earlier requirements to use the exact 1847 exterior in the 1495 family. Cover binary integration, title reconciliation and exterior QA remain pending.
