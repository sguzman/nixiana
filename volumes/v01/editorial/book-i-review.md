# Book I documentary technical review

Directly reopened exact 2.31.6 manual on 2026-12-12:
- N01 https://nix.dev/manual/nix/2.31/store/derivation/ (specification, inputs, outputs, deriving paths).
- N02 https://nix.dev/manual/nix/2.31/command-ref/nix-store/realise (description, failure codes, check).
- N03/N05 https://nix.dev/manual/nix/2.31/store/store-object (reference graph, immutability, closure property).
- N09 https://nix.dev/manual/nix/2.31/store/store-path (digest, name, directory, opaque identity).
- N09a https://nix.dev/manual/nix/2.31/protocols/store-path (fingerprint and inner fingerprint; input-addressed ATerm modulo fixed-output derivations).
- N10 https://nix.dev/manual/nix/2.31/language/derivations (attribute set and store derivation as side effect; named outputs).
- N11 https://nix.dev/manual/nix/2.31/language/import-from-derivation (evaluation pauses for realization, configurable).

| Proposition | Documentary conclusion | Remaining follow-up |
|---|---|---|
| P001 | Specification is distinct from successful output realization. (N01 §§Store Derivation; N02 Description) | No change; preserve conditional wording. |
| P002 | Data plus recorded references; valid store must contain referenced objects. (N03 References; Closure property) | Keep store abstract, not merely directory. |
| P003 | Input-addressed derivation outputs and content-addressed paths use distinct inner fingerprints; name and directory also enter digest. (N09 Store Path; N09a Complete Store Path Calculation) | Gloss must retain opaque identity caveat; not all paths identify the same bytes across stores. |
| P004 | Stored derivation and output distinct; realization can fetch or build, nondeterminism possible. (N01 Store Derivation; N02 Description/check; N03 Immutability) | P004 comparator text retained; caption must explicitly identify local branch. |
| P005 | Multiple named outputs; a common origin alone does not require retention together. (N10 outputs; N01 Deriving path; N03 References) | Retain indirect-reference caveat in gloss. |
| P006 | Valid object immutable; removal distinct from mutation; nondeterministic input-addressed rebuild can conflict. (N03 Immutability; N02 check; N09a inner fingerprint) | Do not promise changed bytes always imply a different path. |
| P007 | Distinct valid paths can coexist; selection is separate. (N09 Store Path; N03 References; N09a Fingerprint) | No claim of universal runtime coexistence or permanent retention. |
| P008 | Evaluation may create stored derivation; IFD interleaves realization and evaluation; use distinct. (N10 introductory section; N11 IFD; N02 Description) | Retain explicit nonchronological caveat. Gloss should say attribute set returned by derivation builtin, not imply all evaluated values are stored derivations. |

All eight facsimile prose claims pass this documentary check. Modern gloss P008 clarified in canonical JSON and Markdown; no alteration to historical claim/body or frozen P004. Full-size illustration and linguistic checks are separate; no runtime experiment conducted. No inference that a Nix build of this book constitutes experimental verification of the technical propositions. Next extend matrix P009–016.
