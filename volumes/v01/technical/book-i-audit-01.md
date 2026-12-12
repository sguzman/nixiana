# Book I opening technical audit — 2026-12-12

Directly reopened Nix 2.31.6 documentation on store objects, store paths and derivations:
- N01 https://nix.dev/manual/nix/2.31/store/derivation/
- N03 https://nix.dev/manual/nix/2.31/store/store-object
- N09 https://nix.dev/manual/nix/2.31/store/store-path
- N02 carried forward from proof-audit.md (realization; not independently reopened here).

P001: distinction between stored specification and execution/output, not automatic build success. P002: filesystem object plus recorded references; closure within a valid store, self-references possible; graph of references distinct from build graph. P003: digest and readable name in a store path, digest calculation varies by type, store directory matters. Input-addressed vs content-addressed introductory contrast retains prior P004 caveat; exact digest formula and experimental CA derivation details deferred. No fabricated path examples or digest calculation. Historical metaphors may not fully capture reference semantics and need reader testing. All three remain draft status.
