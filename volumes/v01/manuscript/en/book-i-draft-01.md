# Book I — Opening propositions (draft 0.1)

Original pilot composition; provisional English register, spelling and term choices. This is manuscript expansion, not part of the four-page visual proof target. Technical desk audit uses Nix 2.31.6 store object, store path and derivation reference sections; no runtime examples. Titles and linguistic forms subject to revision. No additional volume work.

## Proposition 1 — Of Werkes and Their Descripcions

*The descripcion of a werke and the makyng therof ben diverse thynges.*

Let a maker have a descripcion in which the thynges requysyte and the maner of makyng ben declared. Though this descripcion be written and kept, the fruyt thereof is not therfore made.

Behold A, which betokeneth the descripcion, and B, the werke made. The former appointeth a makyng; the latter is that which may be had when the makyng is done. Nor is the mere presence of A a surety that B shall be had.

**Modern gloss:** A build specification can exist without successful execution or available outputs. The diagram illustrates the distinction, not a guarantee that a particular build succeeds.

**Planned figure:** Separate prescription and output, with a conditional intervening process.

Technical sources: N01, N02.

## Proposition 2 — Of the Store and the Werkes Therin

*The Store holdeth werkes, and the tokens by which they referre unto other werkes.*

Each werke hath its own substance and its tokens. Let A be a werke in which is a token of B. Then must B also be had in the same Store, according to the ordinance thereof.

A Store is not only the place wherein things lie, but the collection of the werkes with their tokens. Two Stores may differ in the multitude of their werkes.

**Modern gloss:** A store object combines filesystem data with recorded references. A valid store is closed under these references; storage may be implemented differently from an ordinary local directory. Store membership can change. A reference need not be a build dependency.

**Planned figure:** A framed store enclosing A and B; arrow from A to B labeled token; separate data and reference marks.

Technical sources: N03.

## Proposition 3 — Of the Marke of a Werke

*The marke by which a werke is knowen is not in every case taken from the substance of the werke alone.*

Unto a werke is assigned a marke, together with a name. By that marke and name may the werke be sought in its Store.

In one maner the marke is reckened according to the descripcion of the makyng; in another maner the substance of the werke entereth into the reckenyng. Yet the other conditions of the Store must be regarded.

Wherefore let no man take every marke for a reckenyng of the substance alone.

**Modern gloss:** Store paths are opaque identifiers with a digest and readable name; addressing rules differ. Ordinary input-addressed derivation output paths derive from build specification rather than output bytes, while content-addressed methods incorporate content information; store directory and other metadata can matter. This introductory contrast is not a formula for computing digests.

**Planned figure:** Two contrasted addressing routes; no claim that a content hash alone is the complete store path.

Technical sources: N01, N03, N09.
