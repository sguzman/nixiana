# Four-proof technical audit — 2026-12-12

Reference baseline Nix 2.31.6, selected for consistent semantics, not asserted latest or identical to the eventual build tool version. Pages inspected directly except nix.dev flakes (unversioned). No runtime examples executed. This audit covers four propositions only; remaining 28 remain pending.

| ID | Reference | Section |
|---|---|---|
| N01 | https://nix.dev/manual/nix/2.31/store/derivation/ | Store derivation, deriving paths, inputs, system |
| N02 | https://nix.dev/manual/nix/2.31/command-ref/nix-store/realise | Description, special exit codes, check |
| N03 | https://nix.dev/manual/nix/2.31/store/store-object | Object, references, immutability |
| N04 | https://nix.dev/manual/nix/2.31/command-ref/new-cli/nix3-why-depends | Description; distinction --derivation |
| N05 | https://nix.dev/manual/nix/2.31/store/store-object | References and closure property |
| N06 | https://nix.dev/manual/nix/2.31/command-ref/nix-channel | Channel state external to expressions; explicit update and generations |
| N07 | https://nix.dev/concepts/flakes.html | Inputs and lock files; experimental status |
| N08 | https://nix.dev/manual/nix/2.31/command-ref/conf-file | use-substitutes, substituters, trusted-public-keys |

## P004
Derivation is a specification, stored independently of output. Inputs include source objects and outputs of other derivations; output identities may not be known before realization for content-addressed derivations. Do not equate derivation with evaluation's returned attribute set, or input-addressed store-path hash with content hash. Figure shows local build only and must identify that scope. N02 check mode demonstrates nondeterminism is possible.

## P012
Define strict reachability on declared input graph in a toy example, not a statement that runtime closure equals inputs. A diamond has three unique proper antecedents. Store reference graph is separate and may contain self-references, but non-self cycles prohibited under N03. Reserve inclusive store closure definitions for P014; distinguish the two edge directions: requires vs production. No claim that a substitute requires building all antecedents.

## P021
Channel name is not an immutable input identity; updating downloads snapshot and makes generation. Old snapshot does not silently change merely because upstream advances. Pinning one source does not fix all inputs or remove nondeterminism. Locks are one mechanism, not exclusive method; flake mechanics deferred V05. Figure compares source identity only.

## P026
Existing valid path may be reused, configured permitted substitutes can supply needed objects including reference closure, and eligible build may produce outputs. Acceptance policy includes signature/configuration/content-addressing conditions; no assertion every object must be signed or cache inherently trustworthy. A bare unknown path with no substitute and no derivation can fail. Config and transfer failure behavior means routes not unconditional. Avoid describing all failure as automatic fallback.

## Reproducibility check plan (unexecuted)
When Nix environment available, use a disposable pure derivation, inspect its declared input derivation and output references separately, run a controlled local build and compare repeat outputs, and use a temporary store/cache fixture to test substitution success/failure. Do not touch personal system channels or system-wide trust configuration. P04 validates build pipeline, separate from these experiments.

## Editorial implications
No Q.E.D. on contingent engineering explanations. Use a scholium or example instead. Pure graph deduction in P012 may have a demonstration. Figures have localized labels and independent semantic node IDs. All other propositions are still unaudited. No change to series scope.
