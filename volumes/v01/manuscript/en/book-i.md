# Book I — Fundamental Principles (complete first-pass draft)

Version 0.2.0. Eight propositions, original pilot prose; neither historical-language authentication nor final illustrated book. P004 reproduced from the four-leaf proof as of this version; check synchronization on subsequent edits. Previous opening draft retained as historical snapshot, not current manuscript. Source review of P005–P008 is desk review against existing source register and newly identified official manual sections, not direct runtime testing or fresh independent confirmation of N10/N11. See technical/book-i-audit-02.md for remaining work. Figure plans are not final assets.

## Proposition 1 — Of Werkes and Their Descripcions

*The descripcion of a werke and the makyng therof ben diverse thynges.*

Let a maker have a descripcion in whiche the thynges requysyte and the maner of makyng ben declared. Though this descripcion be written and kept, the fruyt therof is not therfore made.

Behold A, whiche betokeneth the descripcion, and B, the werke made. The former appointeth a makyng; the latter is that whiche may be had whan the makyng is done. Yet by the havynge of A alone is it not sure that B shal be had.

**Modern gloss:** A build specification can exist without successful execution or available outputs. The diagram illustrates the distinction, not a guarantee that a particular build succeeds.

**Figure plan:** Separate prescription and output, with a conditional intervening process.

Technical sources: N01, N02.

## Proposition 2 — Of the Store and the Werkes Therin

*The Store holdeth werkes, and the tokens by whiche they referre unto other werkes.*

Every werke hath his owne substaunce and his tokens. Let A be a werke in whiche is a token of B. Thenne must B also be had in the same Store, according to the ordynaunce therof.

By the Store understonde ye not only the place wherein the thynges lie, but the werkes that ben therein with their tokens. Two Stores may differ in the multitude of their werkes.

**Modern gloss:** A store object combines filesystem data with recorded references. A valid store is closed under these references; storage may be implemented differently from an ordinary local directory. Store membership can change. A reference need not be a build dependency.

**Figure plan:** A framed store enclosing A and B; arrow from A to B labeled token; separate data and reference marks.

Technical sources: N03.

## Proposition 3 — Of the Marke of a Werke

*The marke by whiche a werke is knowen is not in every case taken from the substaunce of the werke alone.*

Unto a werke is assigned a marke, together with a name. By that marke and name may the werke be sought in its Store.

In one maner the marke is reckened according to the descripcion of the makyng; in another maner the substaunce of the werke entereth into the reckenyng. Yet it behoueth to have regard unto the other condicions of the Store.

Wherfore let no man take every marke for a reckenyng of the substaunce alone.

**Modern gloss:** Store paths are opaque identifiers with a digest and readable name; addressing rules differ. Ordinary input-addressed derivation output paths derive from build specification rather than output bytes, while content-addressed methods incorporate content information; store directory and other metadata can matter. This introductory contrast is not a formula for computing digests.

**Figure plan:** Two contrasted addressing routes; no claim that a content hash alone is the complete store path.

Technical sources: N01, N03, N09.

## Proposition 4 — Of the Descripcion and the Store

*A descripcion of a werke is not the werke that cometh therof.*

In the descripcion ben declared the thynges requysyte, the maker, and the fruytes that ought to be made. Let the copye and the other thynges requysyte be had; thenne may the maker do the makyng according to the descripcion. The fruyt, whan it is received into the Store, is a werke distinct from the descripcion.

As ye may see by the figure folowyng, the descripcion may be had before the fruyt be made. Also a fruyt already made may be had from another Store, as shal be shewed in the fourth book.

Yet of one descripcion it foloweth not of necessite that alle makynges shal be of one accorde.

**Modern gloss:** A derivation specifies an executable, system, declared inputs and expected outputs. A stored derivation and its output objects are distinct. Realization can use existing objects or substitution rather than execute the builder. A specification alone does not imply deterministic output.

**Figure plan:** Local build branch only; caption states alternate availability routes. Store also holds derivation itself; show this using a dotted membership link, not a production arrow.

Technical sources: N01, N02, N03.

## Proposition 5 — Of the Several Fruytes of One Makyng

*One descripcion may appoint more fruytes than one, and every fruyt may have its owne marke.*

Let the maker be charged by one descripcion to make two fruytes, A and B. These ben named severally in the descripcion, so that the one may be sought without confounding its name with the other.

Yf A hath a token of B, thenne B must also be had in the Store with A. But yf A hath no such token, it foloweth not merely of their comyn makyng that B must abide with A.

Thus the several fruytes of one makyng may have diverse tokens and diverse uses, though they come of one descripcion.

**Modern gloss:** A derivation can declare several named outputs. Output names identify outputs within the derivation; realized output objects have store paths. Their store-reference closures are determined by recorded references, not simply common origin. A build may produce multiple outputs even when only one is requested. Do not imply every output is separately built or that absence of a direct reference excludes an indirect reference.

**Figure plan:** One specification branches via a single builder to A and B; optional reference A→B shown separately; distinguish production and reference lines.

Technical sources: N01, N03, N02.

## Proposition 6 — Of the Constancy of Werkes in the Store

*A werke duly received into the Store ought not to be altered under its olde marke.*

Let A be a werke received into the Store. Yf another substaunce be desired, let another werke be provided according to the rules of the Store, rather than change that whiche is already received under the marke of A.

This ordynaunce is not a promise that the werke shal abide for ever. A werke may be taken away whan it is no longer kept by the ordynaunce of preservation; but taking away is not the same thing as altering its substaunce while it abideth.

Wherfore it is one thyng that a werke be not altered, and another that it abide longe.

**Modern gloss:** Registered valid store objects are treated as immutable. Modification in place violates the store model; a changed build normally yields a different object/path under applicable addressing rules, but an input-addressed nondeterministic rebuild may conflict with the same expected path. Immutability is not indefinite retention. Garbage collection can remove unreachable objects; repair/re-registration details are outside this proposition.

**Figure plan:** Fixed A enclosed in store, a separate new work B, and a distinct removal symbol; no mutation arrow within A.

Technical sources: N03, N09, N02.

## Proposition 7 — Of Diverse Werkes Abiding Togeder

*Two werkes having diverse markes may abide in one Store without the one putting the other away.*

Let A and B be two werkes of like name, but of diverse markes. For that the whole marke of A differeth from the whole marke of B, each may have its owne place in the Store.

And let C bear a token of A, and D a token of B. Thenne may C and D be served by their several werkes, so that the receiving of B need not undo the service of A.

Yet it is one thyng to have both werkes in the Store, and another to appoint whiche of them shal be used in a certain office.

**Modern gloss:** Distinct valid store paths can coexist, including versions with the same readable name and different digest. Different dependents can refer to their intended versions. Coexistence does not automatically select one for the user's PATH, activation, or other runtime resolution; retention depends on roots and references. No guarantee of collision-free hashes or universal side-by-side compatibility.

**Figure plan:** One store frame enclosing A/B, C→A and D→B; same readable name, visibly distinct identifiers; no overwrite arrow.

Technical sources: N03, N09, N05.

## Proposition 8 — Of the Descripcion, the Fruyt, and the Use

*To knowe the descripcion, to have the fruyt, and to use the fruyt ben three diverse actes.*

First may the descripcion be gathered by the reckenyng and exposition of the writing of Nix. Thenne may the fruyt appointed therein be sought, whether it be already had, brought from another Store, or made by the maker.

Afterward may the werke so had be used for the office unto whiche it is appointed. A descripcion may be knowen and yet its fruyt not had; and a fruyt may be had and yet not used.

These actes ben here distinguished that ye may the better understonde the art; they ben not an ordynaunce that every cours of werkes must be departed in thre partes wholly severed.

**Modern gloss:** The Nix derivation builtin returns an attribute set and creates a stored derivation as a side effect of evaluation; realization makes requested outputs available if possible; use is a separate operation. Not every expression yields a derivation. Evaluation can itself cause realization (import-from-derivation) and other store effects in permitted contexts, so this is a conceptual distinction rather than an absolute chronological separation. Details deferred to Volume II.

**Figure plan:** Three labeled conceptual stages with distinct artifacts; dashed note allowing interaction between evaluation and realization; no unconditional temporal separation.

Technical sources: N01, N02, N10, N11.
