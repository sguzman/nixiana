# Documentary technical review: Books II–IV

Date 2026-12-12; exact manual version Nix 2.31.6. Directly retrieved this iteration:
- N01 https://nix.dev/manual/nix/2.31/store/derivation/
- N02 https://nix.dev/manual/nix/2.31/command-ref/nix-store/realise
- N03 https://nix.dev/manual/nix/2.31/store/store-object
- N06 https://nix.dev/manual/nix/2.31/command-ref/nix-channel
- N08 https://nix.dev/manual/nix/2.31/command-ref/conf-file (pure-eval, sandbox, require-sigs, substitute, substituters, trusted-public-keys, trusted-substituters; prior retention-setting audit)
- N12 https://nix.dev/manual/nix/2.31/command-ref/new-cli/nix3-path-info
- N13 https://nix.dev/manual/nix/2.31/advanced-topics/diff-hook
- N14 https://nix.dev/manual/nix/2.31/command-ref/new-cli/nix3-flake
- N15a https://nix.dev/manual/nix/2.31/command-ref/nix-store/gc
- N15b https://nix.dev/manual/nix/2.31/package-management/garbage-collector-roots
- N16 https://nix.dev/manual/nix/2.31/package-management/profiles
- N17 https://nix.dev/manual/nix/2.31/store/file-system-object

| Proposition | Documentary conclusion | Qualification or follow-up |
|---|---|---|
| P009 | Declared deriving paths are distinct from realized reference edges; valid inputs can be reused. (N01 inputs specification; N02 Description) | Distinguish abstract A/B/C from .drv identity and realized outputs. |
| P010 | Prerequisites must be available for a dependent build; independent prerequisites admit different schedules. (N01 deriving paths; N02 Description; N08 max-jobs) | Assume local construction is needed and eligible; the two orders are examples, not scheduler guarantees. |
| P011 | Same valid required object can serve multiple specifications. (N01 inputs; N02 Description; N03 References) | Do not infer identity from readable name. |
| P012 | The stipulated diamond has three proper reachable antecedents; build and reference graphs differ. (N01 inputs; N03 References; N02 Description) | Retain frozen P012; D is not necessarily rebuilt. |
| P013 | Build inputs and recorded output references differ; example is stipulated. (N01 inputs; N03 References) | Figure uses identical arrow geometry in both panels despite prose saying different kinds of line; fix or explicitly distinguish panel keys. No inference from recorded reference to actual runtime execution. |
| P014 | Root-inclusive reference closure; self-reference allowed, longer cycles excluded. (N03 References/Closure property; N12 closure-size) | Keep distinction from proper build antecedents. Nix reference graph not a dynamic runtime trace. |
| P015 | Availability, substitution and actual construction are separate. (N02 Description; N08 substitute/substituters) | A valid substitute can avoid building build-only prerequisites; no unconditional fallback. |
| P016 | Set union counts each unique store path once; reuse can save work. (N03 References; N12 closure-size) | No quantitative disk or performance guarantee; two roots A/B and shared C/D are illustrative. |
| P017 | Declared influences and all causal influences need not coincide. (N08 pure-eval/sandbox; N01 input specification) | Pure evaluation and builder isolation are separate. |
| P018 | Sandboxing limits access subject to policy; not determinism. (N08 sandbox/sandbox-paths/sandbox-fallback) | Linux network isolation exception for fixed-output derivations; relaxed mode exceptions; no claim of universal isolation. |
| P019 | A varying timestamp or random choice can affect output despite same prescription. (N13 Spot-Checking Build Determinism; N02 check) | Examples conditional, not measurements. No probability claim. |
| P020 | Comparison measure matters: Nix filesystem objects differ from functional equivalence. (N17 File System Object; N13 Spot-Checking) | Nix model retains file contents/executable bit, names and symlink string; not arbitrary host metadata. |
| P021 | Channel name can stay fixed while downloaded content changes explicitly; pinning constrains source. (N06 Description/update; N14 lock files) | Keep P021 frozen comparator; not automatic local mutation or determinism. |
| P022 | Revision identity and expected serialized source-tree digest differ. (N14 lock fields; N17 filesystem model) | Different fetchers may lack rev. Expected digest must come from trusted specification. |
| P023 | Pinned sources alone do not ensure output agreement. (N14 lock graph; N08 pure-eval/sandbox; N13) | Root flake and other build context still matter; no universal claim. |
| P024 | Repeat-build check provides finite evidence; mismatch differs from failure. (N13 spot-check/diff-hook; N02 check and failure codes) | Diff hook is invoked after discrepancy, not the equality detector. No experiment run. |
| P025 | Valid local object, potentially obtainable object, and absence of known route are distinct. (N02 Description) | Bare path without derivation/substitute may fail. |
| P026 | Reuse, configured substitution and eligible build are conditional alternatives. (N02 Description; N08 substitute/substituters/trusted-public-keys) | Keep P026 frozen. Do not imply failed transfer always falls back. |
| P027 | Permission to use substituter differs from acceptance of object; multiple policy-dependent acceptance routes. (N08 require-sigs/trusted-public-keys/trusted-substituters) | Signature/content check not safety, determinism or author endorsement. Do not recommend disabling checks. |
| P028 | External roots preserve reachable reference closure. (N15a Description; N15b roots; N03 closure) | Additional retention rules matter; temporary root implementation not directly reviewed here. |
| P029 | Unreachable eligible objects may be collected; no mutation of retained objects. (N15a Description/--max-freed; N08 keep-outputs/keep-derivations) | No guarantee of immediate collection. Temporary root mechanics not directly reviewed. |
| P030 | Retained profile generations and selected state are distinct; older retained roots can keep closures. (N16 Profiles; N15b roots) | Do not generalize to all history or arbitrary state. |
| P031 | Earlier retained generation can be selected without rebuilding; missing recovery conditional. (N16 Profiles; N02 Description) | Rollback of selection is not restoration of unrelated mutable data. |
| P032 | Specification, availability, references, preservation and selection are different conditional concepts. (N01/N02/N03/N08/N15a/N16 synthesis) | Synoptic panels must not imply unconditional chronology or changing object identity. |

All 24 historical prose claims accepted for this documentary stage; combined matrix covers 32/32. No historical prose changes in this tranche. P013 figure/prose line-style discrepancy is open; P020 gloss clarified filesystem object metadata scope, P024 gloss specifies diff-hook timing, P027 gloss records the actual acceptance alternatives. Frozen comparator P012/P021/P026 unchanged. Temporary root internals not established by explicit root documentation; retain as follow-up. Runtime validation not performed, source review does not certify linguistic or visual accuracy. CI 49027265306 and 49027264038 passed at source 68ac10e98b9c648e6bd3a393499333c93a1b5ff1; latest removal-mark correction compiled, but actual latest plate image has not yet been inspected. Next language evidence audit, figure QA and bounded disposable runtime tests.
