# Book III — Purity and Concordance: opening propositions

First-pass prose. Technical glosses distinguish evaluation, sandboxing, determinism and comparison. Source review is limited to the existing register and newly retrieved manual search excerpts; no runtime experiments. P021 remains the separate proof.

## Proposition 17 — Of Thynges Declared and Thynges Without

*Not every thyng that hath power upon a makyng is for that cause named in the descripcion.*

Let the maker be charged with a descripcion naming A and B as thynges requysyte. Yet suppose he take also a measure C from without, of which the descripcion maketh no mention.

If C vary, the fruyt may vary, though A and B abide the same. It sufficeth not to shewe the accorde of the thynges named if other thynges have power upon the makyng.

Wherefore let the thynges of which the fruyt dependeth be declared, and let heed be taken of the thynges without.

**Modern gloss:** Declared inputs and actual causal influences differ. A build may depend on undeclared host state if accessible. Nix pure evaluation concerns evaluation inputs; build isolation is a separate control. This is a conceptual counterexample, not a claim that every Nix build can access arbitrary host files.

**Figure plan:** A/B declared paths into maker enclosure; C outside with conditional dashed influence; no implication that sandbox always admits it.

Sources: N01, N08.

## Proposition 18 — Of the Enclosure of the Maker

*By enclosing the maker may certain thynges without be forbidden unto his labour.*

Let a place be appointed wherein the maker shall labour, and let the thynges named in his descripcion be delivered unto him. Let other thynges be withheld save those which the ordinance of the place permitteth.

Thus may the maker be kept from taking a measure from every place at his pleasure. Yet the ordinance of the enclosure may differ, and the enclosure itself doth not appoint every act of the maker.

Wherefore the enclosure is an instrument for restraynyng certain influences, and not a surety that every fruyt shall accorde.

**Modern gloss:** Nix sandboxing restricts access to the normal filesystem and other resources under configured rules. Linux and macOS differ; sandbox modes, explicitly allowed paths, and fixed-output derivation network exceptions matter. Sandboxing and pure evaluation are distinct. Isolation does not ensure deterministic output.

**Figure plan:** Maker in boundary, admitted A/B, excluded C, conditional permitted exception D; key states that permissions vary.

Sources: N08.

## Proposition 19 — Of Instruments That Vary

*Though the descripcion and the thynges named abide, two fruytes may yet differ.*

Let two makers labour according to one descripcion and with like thynges requysyte. Suppose the first set within his fruyt the houre of his labour, and the seconde do likewise at another houre.

If those houres differ and their tokens be retained in the fruytes, then shall the fruytes differ in those tokens. The like may come of a choice made by lotte, if the diverse choices be suffered to alter the fruyt.

This sheweth that the constancy of a descripcion is not alone the constancy of its fruyt.

**Modern gloss:** A timestamp or random choice that affects output bytes can make builds nondeterministic even with the same declared inputs. These are conditional examples: clocks may be fixed or inaccessible and randomness may be seeded. A differing timestamp or random choice must actually affect output for a difference. Nix supports repeat-build comparison; no experiment run here.

**Figure plan:** Same A/B and prescription, two differing hour symbols, outputs with different marks; explicitly conditional.

Sources: N08, N13.

## Proposition 20 — Of the Accorde of Two Fruytes

*Two fruytes may be called accordant according to a measure declared before their comparison.*

Let two fruytes A and B be brought unto examination. Appoint first what shall be compared, whether their whole substance after one maner of reckenyng, or only some office that they both performe.

If the whole substance so reckened agree, then may they be called accordant after that measure. If only their office agree, it foloweth not that their whole substance agree also.

Let the measure be the same in either examination. And let the accorde of these two fruytes not be taken for an accorde of alle fruytes that ever may be made.

**Modern gloss:** Specify the comparison: exact serialized filesystem-object equality (including relevant metadata), versus functional equivalence under limited tests. They are not interchangeable. Matching repeated builds provides evidence under the tested conditions, not universal proof. Avoid equating path equality, hash equality and byte equality unconditionally.

**Figure plan:** Two works compared with a declared common measure, equality or inequality result; not a universal theorem.

Sources: N03, N13.
