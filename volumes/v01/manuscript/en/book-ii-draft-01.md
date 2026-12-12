# Book II — Relations and Dependencies (opening draft)

Provisional prose; desk-reviewed against previously registered Nix documentation, no fresh external source retrieval or runtime checks this iteration. P012 remains in the separate proof manifest until Book II consolidation.

## Proposition 9 — Of Thynges Requysyte

*Unto one makyng may be appointed diverse thynges requysyte.*

Let A be appointed to be made with the werkes B and C. In the descripcion of A let B and C be named as thynges requysyte for its makyng.

The lines of the figure go from A unto B and C, for they shewe what A requireth, and not the order in which the maker performeth his labour.

If B and C ben already had, it is not needful to make them of newe merely because A requireth them.

**Modern gloss:** A derivation declares input store objects and/or outputs of other derivations. Requires arrows point from dependent to prerequisite. Already available inputs need not be rebuilt. This abstract graph is not the graph of references of realized outputs.

**Figure plan:** A requires B and C; labeled arrows from A to B and C.

Sources: N01, N02.

## Proposition 10 — Of the Order of Makyng

*Where one makyng requireth the fruyt of another, the fruyt must be had before it may serve.*

Let A require B and C, and let neither B nor C require the other. If none of their fruytes be had, B may be made before C, or C before B, or both in one tyme if the instruments suffice.

But A may not be made with their fruytes until those fruytes be had. The order of the thynges requysyte constraineth the order of their makyng, yet appointeth not always one order alone.

When a fruyt is already had, the maker needeth not repeat its former makyng.

**Modern gloss:** For the example finite DAG of build prerequisites, any topological order respecting prerequisites is valid at the abstract level. Parallel execution is possible when resources/configuration permit. Availability, substitution, and dynamic evaluation are not modeled by the graph.

**Figure plan:** Two independent prerequisite nodes with two valid serial orders and an optional parallel arrangement; dependent after availability.

Sources: N01, N02.

## Proposition 11 — Of Comyn Thynges Requysyte

*One werke may serve unto diverse makynges.*

Let A require D, and let B also require D. If the very same werke D be had in the Store and be sufficient unto both descripcions, it may serve unto both.

It is not therefore necessary to appoint two several makynges of D merely because two descripcions name it. Behold how the two lines meet at one and the same marke.

But two werkes of like name ben not for that cause alone one werke. Their identite must be considered.

**Modern gloss:** Two build specifications can share the same required object/output identity. Reuse requires the same relevant identity and validity, not merely equal display names. No assertion that different objects with equal content or repeated builds always deduplicate.

**Figure plan:** A and B require the same D; D shown once; contrast equal display name versus identity.

Sources: N01, N02, N03, N09.
