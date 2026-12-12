# Parked volumes II–VI — planning only

User explicitly approved parking future volumes after their internal organization is documented. No manuscript, typesetting, research campaigns, or translation work for them while Volume I remains active. The following division plans are provisional; do not treat them as release commitments. Reopen only after explicit user approval. Titles are modern English working glosses.

## V02 — The Language of Nix

Status: PARKED. Four candidate books:

- Book I — Values and Expressions — literals, types, operators, string interpolation and paths.

- Book II — Bindings and Functions — lexical scope, let, arguments, application, pattern matching.

- Book III — Sets and Lists — attribute selection, inheritance, merging, transformations and recursive sets.

- Book IV — Evaluation and Recursion — laziness, thunks, strictness, recursion, errors and evaluation boundaries.

## V03 — The Art of Construction

Status: PARKED. Four candidate books:

- Book I — Builders and Instruments — derivation builders, inputs, outputs and build phases.

- Book II — The Construction of Packages — stdenv, packaging patterns, fetchers and source preparation.

- Book III — Dependencies and Environments — native/build/host roles, setup hooks, propagation and development shells.

- Book IV — Foreign Architectures and Failed Works — platform distinctions, cross-compilation, logs, debugging and build checks.

## V04 — The Ordering of Systems

Status: PARKED. Four candidate books:

- Book I — The Constitution of a System — configuration as description, activation and system closure.

- Book II — Modules and Their Ordinances — options, types, defaults, priorities and merging.

- Book III — Services and Administration — systemd units, users, files, secrets boundaries and stateful services.

- Book IV — Generations and Restoration — boot entries, rollback, activation limits and data migration boundaries.

## V05 — The Concordance of Works

Status: PARKED. Four candidate books:

- Book I — Sources and Their Fixity — source identities, input graphs, locks and update policy.

- Book II — Flakes and Their Composition — inputs, outputs, follows and interfaces.

- Book III — Overlays and Package Collections — fixed points, package-set extension, overrides and composition.

- Book IV — Concordance Between Systems — multi-system outputs, reproducible environments and validation across machines.

## V06 — The Commonwealth of Builders

Status: PARKED. Four candidate books:

- Book I — The Distribution of Labour — remote builders, scheduling, platform capabilities and distributed realization.

- Book II — Archives and Substitution — cache deployment, transport, availability and cache maintenance.

- Book III — Trust and Attestation — signing, trusted keys, verification and policy boundaries.

- Book IV — Preservation and Purgation — GC roots, reachability, retention, store optimization and recovery.

## Boundary rules

Volume I introduces concepts sufficiently for a foundation; later volumes expand rather than duplicate. V02 language semantics precede V03 package mechanics; V04 owns module and system semantics; V05 owns composition and versioned source workflows; V06 owns operational cache and store management. Cross-references may point to parked volumes as planned subjects, never as existing published text. Do not extend the active release matrix beyond V01 × eight approved languages.
