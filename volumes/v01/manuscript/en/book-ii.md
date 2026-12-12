# Book II — Relations and Dependencies

Complete first-pass draft v0.2.0. P012 copied from the pilot; consolidate the proof manifest references when composing Book II, and preserve B1 comparator at its approved commit. Historical register and new technical terms are candidates; no final linguistic approval. This is manuscript text, not a rendered book.

## Proposition 9 — Of Thynges Requysyte

*Unto one makyng may be appointed diverse thynges requysyte.*

Let A be appointed to be made with the werkes B and C. In the descripcion of A let B and C be named as thynges requysyte for its makyng.

The lines of the figure go from A unto B and C, for they shewe what A requireth, and not the order in whiche the maker performeth his labour.

Yf B and C ben already had, it nedeth not to make them of newe for this cause alone, that A requireth them.

**Modern gloss:** A derivation declares input store objects and/or outputs of other derivations. Requires arrows point from dependent to prerequisite. Already available inputs need not be rebuilt. This abstract graph is not the graph of references of realized outputs.

**Figure plan:** A requires B and C; labeled arrows from A to B and C.

Sources: N01, N02.

## Proposition 10 — Of the Order of Makyng

*Where one makyng requireth the fruyt of another, the fruyt must be had before it may serve.*

Let A require B and C, and let neither B nor C require the other. Yf none of their fruytes be had, B may be made before C, or C before B, or both in one tyme yf the instruments suffice.

But A may not be made with their fruytes until those fruytes be had. The order of the thynges requysyte constraineth the order of their makyng, yet appointeth not alway one order alone.

Whan a fruyt is already had, it nedeth not the maker to make it of newe.

**Modern gloss:** For the example finite DAG of build prerequisites, any topological order respecting prerequisites is valid at the abstract level. Parallel execution is possible when resources/configuration permit. Availability, substitution, and dynamic evaluation are not modeled by the graph.

**Figure plan:** Two independent prerequisite nodes with two valid serial orders and an optional parallel arrangement; dependent after availability.

Sources: N01, N02.

## Proposition 11 — Of Comyn Thynges Requysyte

*One werke may serve unto diverse makynges.*

Let A require D, and let B also require D. Yf the very same werke D be had in the Store and be sufficient unto both descripcions, it may serve unto both.

It is not therfore necessary to appoint two several makynges of D merely because two descripcions name it. As ye may see by the figure, the two lines meet at one and the same marke.

But two werkes of like name ben not for that cause alone one werke. Their identite must be considered.

**Modern gloss:** Two build specifications can share the same required object/output identity. Reuse requires the same relevant identity and validity, not merely equal display names. No assertion that different objects with equal content or repeated builds always deduplicate.

**Figure plan:** A and B require the same D; D shown once; contrast equal display name versus identity.

Sources: N01, N02, N03, N09.

## Proposition 12 — Of Alle Thynges Requysyte

*A thyng requysyte unto a thyng requysyte may also be requysyte unto the first werke.*

Let A be a werke for whose makyng B and C ben requysyte; and let D be requysyte unto the makyng of B and also of C. Thenne D is among the thynges requysyte for the makyng of A, though it be not named in the descripcion of A.

In the figure folowyng, begynne at A and folowe every line unto the thyng whiche it betokeneth. So shal B, C and D be founde. D is not reckened twyes for that two wayes lede unto it.

This is said of the thynges requysyte for makyng. The tokens that abide in the werkes made have their owne order; and these two orders ben not of necessite the same.

**Modern gloss:** For the simplified declared build-dependency graph A→B, A→C, B→D, C→D, the strict reachable set from A is {B,C,D}. Counting unique vertices avoids double counting D. A full reflexive reachable set also includes A; we deliberately show proper antecedents. The graph of realized output references differs from the graph of declared build inputs. Not all antecedents need to be built when outputs are available.

**Figure plan:** Arrow from dependent to requirement; not chronological construction arrows. Label strict reachable set B,C,D; show D once. Abstract works stand for build steps and declared input relationships, not realized output reference graph.

Sources: N01, N02, N04, N05.

## Proposition 13 — Of the Tokens That Abide in Werkes

*The thynges requysyte for makyng and the tokens that abide in the werke made ben not alway of one order.*

Let A be a werke made by the instrument B, and let the fruyt of C also be requysyte unto that makyng. Whan A is made, suppose that therein abideth a token of C, but none of B.

Thenne is C among the werkes unto whiche A hath a token, though B served also in the makyng. In the figure let the one maner of line betoken the thynges requysyte, and the other the tokens that abide.

Wherfore the account of the makyng is not of necessite the account of the tokens of the fruyt.

**Modern gloss:** The input relationships of a derivation and the recorded references of an output store object are distinct graphs. A build-only tool may not appear in the resulting output's reference set. The absence of a direct reference does not rule out an indirect reference; an output reference is not proof that the referenced item is executed at runtime. The example is stipulated, not a measured build.

**Figure plan:** Two small diagrams sharing A, B, C; first graph A requires B and C, second A references C only; label graphs in prose; distinguish specification from output.

Sources: N01, N03.

## Proposition 14 — Of the Compasse of a Werke

*In the compasse of a werke be reckened itself and alle the werkes that may be founde by its tokens.*

Let A have a token of B, and B a token of C. Begynne with A, and folowe the tokens of every werke so founde, until no other werke be founde thereby. Thenne in this ensample be A, B, and C within the compasse.

Yf another way lede unto C, or yf a werke have a token of itself, reckon it not a seconde tyme. Reckon the diverse werkes, and not the diverse wayes that lede unto them.

This compasse is here reckened by tokens of werkes in the Store, and not by alle thynges that served in their makyng.

**Modern gloss:** Define the reflexive reference closure for a valid store as the root object plus every object reachable by recorded references. Deduplicate vertices; self-references do not enlarge the set. Nix allows self-references but not longer reference cycles. Closure in this proposition is store-reference closure, not a guarantee that all dependencies outside the store or actual runtime needs are captured. P012 instead defined strict build antecedents.

**Figure plan:** A→B→C, optional A→C and C self-loop, boundary around all three; D outside. Root explicitly included.

Sources: N03, N12.

## Proposition 15 — Of Thynges Had and Thynges Wantynge

*It is one thyng to declare what is requysyte, and another to knowe what is yet to be had.*

Let A be sought, and let B and C be requysyte unto its makyng. Yf B be already had in the Store and C be wantynge, there is no nede for this cause alone to make B of newe.

Yf A itself may be had with its compasse from another Store, the makyng of A may be spared. But where A must be made, let the thynges requysyte be had according to its descripcion.

Yf that whiche is wantynge can neither be had nor duly made, the enterprise may faile. By the figure ye may see how the Store standeth at that tyme.

**Modern gloss:** Availability is separate from the declared dependency graph. Realization may reuse valid objects, substitute an output together with required references, or build missing outputs with needed inputs. A successful substitute can avoid realizing build-only inputs. Missing objects can cause failure; cache trust, availability and permissions matter. No claim about universal scheduler order.

**Figure plan:** A and prerequisites B/C; B solid, C outline; separate possible route bringing A and its closure from another store; mark states with shapes and letters, not color alone.

Sources: N01, N02, N03.

## Proposition 16 — Of the Sparyng of Labour by Comyn Werkes

*Where diverse werkes require the same werke, the havynge therof may spare labour in both.*

Let A and B have tokens of the same werke C. Let C and the werkes within its compasse be duly had. In reckenyng the multitude of werkes had for A and B togeder, reckon C and each of its comyn werkes but once.

Yf the same werke serve also unto a makyng, it nedeth not for that service alone to make the werke of newe. Thus may comyn werkes spare both labour and room in the Store.

Yet it foloweth not that every two werkes of like substaunce have one marke, nor that every makyng of one descripcion giveth an accordant fruyt. These ben other questions.

**Modern gloss:** For a single valid store, the union of reference closures counts each store path once. Shared identity can save repeated realization work, but counting unique paths is not an exact physical-disk saving estimate (filesystem deduplication and compression differ). Distinct paths may have equal bytes; sharing is not proof of deterministic builds. The formal example concerns unique objects, not empirical speed or size.

**Figure plan:** Two overlapping closure sets, A and B roots with shared C→D; count unique paths once, separate from measured storage or build time.

Sources: N01, N02, N03, N12.
