# Nixiana

A fictional historical facsimile of the Nix tradition: declarative construction, immutable stores, and reproducibility in a richly illustrated European scholarly book. A serious alternate-history publishing project and affectionate satire, not an authentic historical artifact.

The exact original meme book title and cover are to be recovered and retained. Nixiana is the repository name, not a replacement book title.

## Editorial direction

- Cover first; no separate title page. Preserve the admired cover and exact title where reuse rights permit; otherwise reconstruct its design.
- Saturated pigments, bold geometrical diagrams, decorative initials, elegant typography, and a coherent visual grammar.
- One shared conceptual canon, multiple historically situated vernacular editions.
- Nix-managed tools, fonts and independent builds. No network at compile time.
- Explain fictional provenance in repository/editorial notes, not with intrusive disclaimers on each page.

See [roadmap](ROADMAP.md), [state](STATE.md), [historical canon](canon/world.md), [edition registry](editions/registry.toml), [visual direction](design/art-direction.md) and [references](references/README.md).

## Prototype

`nix build .#en-proof` builds an English interior proof (not a complete book or a finished cover). `nix flake check` checks the current prototype. The initial flake still needs a committed lock and actual build verification; see STATE.md.

## Series

Volume I is the initial release, in eight historical language editions. See [series architecture](canon/series.md) and [volume registry](canon/volumes.toml). Later volumes are candidates only; the original cover controls Volume I's final title and scope.

## Editorial research as a deliverable

Browse the [decision ledger](canon/decisions.md), [historical setting](canon/world.md), [language research](research/languages/README.md), [English dossier](research/languages/en/README.md), [attestations](research/languages/en/attestations.tsv) and [versioned English lexicon](research/languages/en/lexicon.json). These document the choices and evidence behind the fiction; candidate language is not certified historical usage.
