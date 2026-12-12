# Book II — source review, 2026-12-12

Directly retrieved Nix 2.31.6 manual pages:
- N01 https://nix.dev/manual/nix/2.31/store/derivation/ (inputs, deriving paths, output specification)
- N02 https://nix.dev/manual/nix/2.31/command-ref/nix-store/realise (description and failure routes)
- N03 https://nix.dev/manual/nix/2.31/store/store-object (references, reachability, immutability, closure property)
- N12 https://nix.dev/manual/nix/2.31/command-ref/new-cli/nix3-path-info (closure-size definition and query without realization; experimental CLI).

P009–P012: declared deriving paths and proper build antecedents distinguished from realized object references. P013: stipulated build-only tool versus recorded output reference example, not measured. P014: reflexive closure including root, self-reference permitted, longer cycles excluded by store model. P015: valid local reuse, substitution or building; failure remains possible; not a scheduler claim. P016: set union of closures, not empirical disk savings or determinism. P012 source text retained verbatim. N04/N05/N09 carried forward in earlier propositions, not freshly reopened here. No runtime tests. Historical vocabulary candidate "compasse" for closure needs dictionary/attestation and consistency review; don't mark as attested Nix sense.

Next: structured figure contracts, seven new B-style plates and Book II rendering. Preserve approved B1 comparator; canonical P012 integration pending.
