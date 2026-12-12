# Book III — Purity and Concordance

Complete first-pass draft. P021 retained verbatim from the comparison proof. See technical/book-iii-audit-02.md. Historical language remains provisional.

## Proposition 17 — Of Thynges Declared and Thynges Without

*Not every thyng that hath power upon a makyng is for that cause named in the descripcion.*

Let the maker be charged with a descripcion naming A and B as thynges requysyte. Yet suppose he take also a measure C from without, of whiche the descripcion maketh no mention.

Yf C vary, the fruyt may vary, though A and B abide the same. It sufficeth not to shewe the accorde of the thynges named yf other thynges have power upon the makyng.

Wherfore let the thynges of whiche the fruyt dependeth be declared, and let heed be taken of the thynges without.

**Modern gloss:** Declared inputs and actual causal influences differ. A build may depend on undeclared host state if accessible. Nix pure evaluation concerns evaluation inputs; build isolation is a separate control. This is a conceptual counterexample, not a claim that every Nix build can access arbitrary host files.

**Figure plan:** A/B declared paths into maker enclosure; C outside with conditional dashed influence; no implication that sandbox always admits it.

Sources: N01, N08.

## Proposition 18 — Of the Enclosure of the Maker

*By enclosing the maker may certain thynges without be forbidden unto his labour.*

Let a place be appointed wherein the maker shal labour, and let the thynges named in his descripcion be delivered unto him. Let other thynges be withheld save those whiche the ordynaunce of the place permitteth.

Thus may the maker be kept from taking a measure from every place at his pleasure. Yet the ordynaunce of the enclosure may differ, and the enclosure itself doth not appoint every act of the maker.

Wherfore by the enclosure may certaine thynges be withheld that else might have power upon the makyng; yet is it not sure therby that every fruyt shal accorde.

**Modern gloss:** Nix sandboxing restricts access to the normal filesystem and other resources under configured rules. Linux and macOS differ; sandbox modes, explicitly allowed paths, and fixed-output derivation network exceptions matter. Sandboxing and pure evaluation are distinct. Isolation does not ensure deterministic output.

**Figure plan:** Maker in boundary, admitted A/B, excluded C, conditional permitted exception D; key states that permissions vary.

Sources: N08.

## Proposition 19 — Of Instruments That Vary

*Though the descripcion and the thynges named abide, two fruytes may yet differ.*

Let two makers labour according to one descripcion and with like thynges requysyte. Suppose the first set within his fruyt the houre of his labour, and the seconde do likewise at another houre.

Yf those houres differ and their tokens be retained in the fruytes, thenne shal the fruytes differ in those tokens. The like may come of a choice made by lotte, yf the diverse choices be suffered to alter the fruyt.

Thus may ye see that though the descripcion abide the same, the fruyt may yet varye.

**Modern gloss:** A timestamp or random choice that affects output bytes can make builds nondeterministic even with the same declared inputs. These are conditional examples: clocks may be fixed or inaccessible and randomness may be seeded. A differing timestamp or random choice must actually affect output for a difference. Nix supports repeat-build comparison; no experiment run here.

**Figure plan:** Same A/B and prescription, two differing hour symbols, outputs with different marks; explicitly conditional.

Sources: N08, N13.

## Proposition 20 — Of the Accorde of Two Fruytes

*Two fruytes may be called accordant according to a measure declared before their comparison.*

Let two fruytes A and B be brought unto examination. First appoint what shal be compared, whether their whole substaunce after one maner of reckenyng, or only some office that they both performe.

Yf the whole substaunce so reckened agree, thenne may they be called accordant after that measure. Yf only their office agree, it foloweth not that their whole substaunce agree also.

Let the measure be the same in either examination. And let the accorde of these two fruytes not be taken for an accorde of alle fruytes that ever may be made.

**Modern gloss:** Specify the comparison: exact serialized filesystem-object equality (including the modeled executable bit, directory names and symlink target strings, not arbitrary host metadata), versus functional equivalence under limited tests. They are not interchangeable. Matching repeated builds provides evidence under the tested conditions, not universal proof. Avoid equating path equality, hash equality and byte equality unconditionally.

**Figure plan:** Two works compared with a declared common measure, equality or inequality result; not a universal theorem.

Sources: N03, N13.

## Proposition 21 — Of the Cours and the Fixyng of the Copye

*A name that abideth may signifie a copye that varyeth.*

Let there be a cours by whiche copyes of a werke ben brought at diverse tymes. The name of the cours may abide one, though the copye that is had therby at the first tyme differ from that whiche is had afterward.

But yf the copye be fixed by a certeyn marke of its identite, thenne is not every newe copye of that cours received in its stede. The marke appointeth whiche copye shal be had, yf it may be founde and examined.

Yet by the fixyng of the copye alone is not the accorde of alle fruytes assured. The other thynges requysyte and the maner of makyng must also be considered.

**Modern gloss:** Channel updates can select new expression snapshots while the channel's name stays unchanged; updating is an explicit operation, not continuous mutation of the local snapshot. Pinning a source identity selects a particular source, subject to availability and integrity checks. Flake lock files pin inputs; they do not guarantee deterministic output. A revision identifier and content hash are distinct, deferred to P022.

**Figure plan:** Two time columns and two rows; update between channel snapshots explicitly marked; lower row same A glyph both times. No output-equality implication.

Sources: N06, N07, N02.

## Proposition 22 — Of Two Maners of Markes of a Copye

*The marke of a revision and the marke reckened of the copye ben to be distinguished.*

Let a copye A be appointed by a certeyn revision in the register of its makyng. By that marke may the revision be sought. And let another marke be reckened of the substaunce of the copye after an appointed maner.

The first marke nameth the revision in its register; the seconde serveth to examine the copye so received. The reckenyng of the one is not of necessite the reckenyng of the other.

Yf the copye received agree not with the marke appointed for its substaunce, let it not be taken for the copye thus appointed. Yet is it not sure by the marke alone that the copye may be had.

**Modern gloss:** For a Git flake input, rev identifies a repository commit; narHash is SHA-256 over NAR serialization of the fetched source tree. These are different hash domains; a Git commit hash is not itself a NAR hash. Other fetcher types may lack a revision. The lock identifies and checks expected content, subject to availability and the integrity of the expected digest. Not all source pinning mechanisms are flakes.

**Figure plan:** One source tree with two labeled marks: R from revision record, S from NAR content; distinct paths of reckoning.

Sources: N14.

## Proposition 23 — Of the Constancy of a Descripcion

*By the fixyng of one copye is not the constancy of alle the fruytes assured.*

Let A be a copye fixed by its marke, and let the maker also require B and C. Yf B or C be received under a variable name, B or C may yet varye though A be fixed.

And though alle these copyes abide, consider also the instruments, the maner of makyng, and the thynges without that may yet have power upon the fruyt. The fixyng of a copye is one provision among diverse provisions.

Wherfore let not the accorde of the named copyes be taken for an accorde of fruytes before the fruytes have been examined, or some sufficient reason therof shewed.

**Modern gloss:** Locking direct and transitive flake inputs constrains source identity, not all parameters: root source, platform, selected derivation, toolchain, accessible external state and nondeterministic processes can matter. A complete lock is not proof of reproducibility, and matching outputs require a specified comparison. Distinguish source availability from source identity.

**Figure plan:** Fixed A, variable B/C and maker; two possible outputs distinguished by marks; conditional branches.

Sources: N08, N14, N13.

## Proposition 24 — Of the Examination of Fruytes

*By makyng a fruyt of newe may its accorde with a former fruyt be examined.*

Let A be a fruyt duly had of a certeyn descripcion. Let another makyng be attempted according to that descripcion, and let its fruyt B be examined against A by one appointed measure.

Yf A and B differ after that measure, thenne have we founde a difference in these two makynges. Yf they agree, we have founde their accorde in this examination, but not thereby the accorde of every makyng that may be done afterward.

And yf the seconde makyng faile, let that failure be declared apart from an accorde or a difference of two fruytes. These thynges it behoueth to distinguish in the examination.

**Modern gloss:** Nix 2.31.6 documents spot-checking an already built derivation with --check, and an optional diff-hook invoked after a difference is detected. The check requires existing valid outputs. Match, mismatch and failure to complete are distinct outcomes; a finite set of successful checks cannot establish universal determinism. No runtime experiment performed for this proposition.

**Figure plan:** Two independently produced outputs compared under a declared measure; agreement, difference or absent second output distinguished.

Sources: N13.
