# Edition contract

Use a shared proposition ID independent of printed folio/page numbering. For each language maintain a source dossier (dated place-specific texts, dictionaries, orthography and grammar), controlled vocabulary mapped to canon concept IDs, actual edition text, diagram labels and edition metadata. Distinguish attested words from editorial coinages. Keep glosses in modern English outside the facsimile. No mechanical modern translation passed off as historical language. The pilot English proof is deliberately readable and unverified. Each edition should build independently using common layout components; locale changes must not force another edition to rebuild when practical.

## Volume-aware editions

Use canon/volumes.toml for stable volume IDs; initial production is v01 only. Proposal IDs follow V01-B01-P004; do not use page numbers as semantic keys. Future target naming: v01-en, v01-de, etc. No requirement for unreleased volumes to compile. See canon/series.md for release boundaries and language approval.
