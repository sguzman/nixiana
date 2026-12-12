# English proof batch v0.1

Original composed pilot prose, not period quotations. The historical register is provisional and unverified at sentence level; normalized punctuation is deliberate. Technical statements reviewed against the selected Nix 2.31.6 documentation, not executed against Nix. The four leaves do not form a continuous reading edition. Original cover and printed numbering remain unresolved. No title page. See ../../technical/proof-audit.md for source rationale. `drafts.json` is the structured authoring input; rendering is not yet connected.

## 4. Of the Descripcion and the Store

*A descripcion of a werke is not the werke that cometh therof.*

In the descripcion ben declared the thynges requysyte, the maker, and the fruytes that ought to be made. Let the copye and the other thynges requysyte be had; then may the maker do the makyng according to the descripcion. The fruyt, whan it is received into the Store, is a werke distinct from the descripcion.

Behold the figure folowyng. The descripcion may be had before the fruyt be made. Also a fruyt already made may be had from another Store, as shall be shewed in the fourth book.

Yet of one descripcion it foloweth not of necessite that alle makynges shall be of one accorde.

**Modern editorial gloss:** A derivation specifies an executable, system, declared inputs and expected outputs. A stored derivation and its output objects are distinct. Realization can use existing objects or substitution rather than execute the builder. A specification alone does not imply deterministic output.

**Figure:** Local build branch only; caption states alternate availability routes. Store also holds derivation itself; show this using a dotted membership link, not a production arrow.

Sources: N01, N02, N03.

## 12. Of Alle Thynges Requysyte

*A thyng requysyte unto a thyng requysyte may also be requysyte unto the first werke.*

Let A be a werke for whose makyng B and C ben requysyte; and let D be requysyte unto the makyng of B and also of C. Then D is among the thynges requysyte for the makyng of A, though A name it not immediately.

In the figure folowyng, begynne at A and folowe every line unto the thyng whiche it betokeneth. So shall B, C and D be founde. D is not reckened twyes for that two wayes lede unto it.

This is said of the thynges requysyte for makyng. The tokens that abide in the werkes made have their owne order; and these two orders ben not of necessite the same.

**Modern editorial gloss:** For the simplified declared build-dependency graph A→B, A→C, B→D, C→D, the strict reachable set from A is {B,C,D}. Counting unique vertices avoids double counting D. A full reflexive reachable set also includes A; we deliberately show proper antecedents. The graph of realized output references differs from the graph of declared build inputs. Not all antecedents need to be built when outputs are available.

**Figure:** Arrow from dependent to requirement; not chronological construction arrows. Label strict reachable set B,C,D; show D once. Abstract works stand for build steps and declared input relationships, not realized output reference graph.

Sources: N01, N02, N04, N05.

## 21. Of the Course and the Fixyng of the Copye

*A name that abideth may signifie a copye that varyeth.*

Let there be a course by which copyes of a werke ben brought at diverse tymes. The name of the course may abide one, though the copye had by it at the first tyme differ from that had afterward.

But if the copye be fixed by a certeyn marke of its identite, then is not every newe copye of that course received in its stede. The marke appointeth whiche copye shall be had, if it may be founde and examined.

Yet by the fixyng of the copye alone is not the accorde of alle fruytes assured. The other thynges requysyte and the maner of makyng must also be considered.

**Modern editorial gloss:** Channel updates can select new expression snapshots while the channel's name stays unchanged; updating is an explicit operation, not continuous mutation of the local snapshot. Pinning a source identity selects a particular source, subject to availability and integrity checks. Flake lock files pin inputs; they do not guarantee deterministic output. A revision identifier and content hash are distinct, deferred to P022.

**Figure:** Two time columns and two rows; update between channel snapshots explicitly marked; lower row same A glyph both times. No output-equality implication.

Sources: N06, N07, N02.

## 26. Of Werkes Made and Takynge in Stede

*A werke that is already made and may lawfully be had nedeth not to be made of newe.*

Let the fruyt appointed in a descripcion be sought in the Store. If it be there and be duly received, there is no nede of newe makyng.

And if it be not there, but may be had from another Store whiche is admitted, let it be brought thens with the werkes requysyte by its tokens. It must be received according to the rules of testimony and examination.

If no such werke may be had, the maker may do the makyng according to the descripcion, if the thynges requysyte and the instruments be had. But neither way is assured in all cases. In the figure folowyng these wayes lede unto the Store, and the failure of either is possible.

**Modern editorial gloss:** Reuse a valid available output. When permitted and enabled, obtain the needed object and its reference closure from a configured substituter subject to acceptance policy. When no substitute can be obtained, building is a possible route if a suitable derivation, inputs, builder and configuration are available; failures can prevent realization. A request for an unknown path with no substitute and no derivation cannot generally be built. Do not suggest every failed download automatically falls back; trust exceptions and fallback policy belong to later discussion.

**Figure:** Conceptual alternatives, not exhaustive scheduler flowchart. Failed copying/building can also fail; annotate that fact rather than imply all failures route to build.

Sources: N02, N03, N05, N08.
