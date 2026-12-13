# Nixiana

A fictional historical facsimile of the Nix tradition: declarative construction, immutable stores, and reproducibility in a richly illustrated European scholarly book. A serious alternate-history publishing project and affectionate satire, not an authentic historical artifact.

The exact original meme book title and cover are to be recovered and retained. Nixiana is the repository name, not a replacement book title.

## Editorial direction

- Preserve the admired original exterior cover and exact title pending source recovery and rights. A separate short-title leaf and facing frontispiece were subsequently approved under D044/D046; the short-title leaf does not replace the cover.
- Saturated pigments, bold geometrical diagrams, decorative initials, elegant typography, and a coherent visual grammar.
- One shared conceptual canon, multiple historically situated vernacular editions.
- Nix-managed tools, fonts and independent builds. No network at compile time.
- Explain fictional provenance in repository/editorial notes, not with intrusive disclaimers on each page.

See [roadmap](ROADMAP.md), [state](STATE.md), [historical canon](canon/world.md), [edition registry](editions/registry.toml), [visual direction](design/art-direction.md) and [references](references/README.md).

## Prototype

`nix build .#v01-en-proof` (alias `.#en-proof`) is the four-leaf English interior proof target (not a complete book or finished cover). It is designed to produce a PDF and four rendered page images; `nix flake check` validates structural invariants. Build and lock remain unverified; see [publishing pipeline](docs/publishing.md) and STATE.md.

## Series

Volume I is the initial release, in eight historical language editions. See [series architecture](canon/series.md) and [volume registry](canon/volumes.toml). Later volumes are candidates only; the original cover controls Volume I's final title and scope.

## Editorial research as a deliverable

Browse the [decision ledger](canon/decisions.md), [historical setting](canon/world.md), [language research](research/languages/README.md), [English dossier](research/languages/en/README.md), [attestations](research/languages/en/attestations.tsv) and [versioned English lexicon](research/languages/en/lexicon.json). These document the choices and evidence behind the fiction; candidate language is not certified historical usage.

`nix build .#v01-en-book-i` is the new continuous eight-proposition Book I draft target. Its first CI validation is pending; neither proof is a complete Volume I.


## Two historical edition families — user decision
The active 1495 family retains its existing eight languages and historical interior, with newly generated and user-approved R-COVER-02. The original 1847 meme cover R-COVER-01 remains attributed and is the reference for the separately parked P11-1847 campaign ([plan](campaigns/1847/README.md)). No 1847 production or V02–V06 production now. This supersedes earlier requirements to use the exact 1847 exterior in the 1495 family. Cover binary integration, title reconciliation and exterior QA remain pending.
