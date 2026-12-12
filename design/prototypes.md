# Layout prototypes

A: modernized proof, verified source commit 5862d126a98911e70c828d78c23dab32edfe1411, state at 50ce49ae3f58d8dfc795c03b51069b35d7d11db1. CI run 49016921043 / artifact 16634614510. User later identified modern layout as unacceptable for final direction. Existing targets `v01-en-proof` and `v01-en-book-i` frozen as A comparison at this commit (future builds may use updated manuscript; reproduce exact A with git checkout of above commit). Artifact expires; source and lock durable. Do not delete A.

B: controlled incunable grammar candidate, evidence ledger L01–L08. Separate typesetting implementation not yet authored. Sample P001–P004 + P012; paired spread and full-size QA before migration. New manuscript work may continue after B design gate; no visual extension using A.

B implementation now separate `v01-en-incunable-proof` target: P001–P004 and P012, compact diagrams, Missaali proxy and continuous proposition blocks. CI and visual evaluation pending; no A changes.

B first render verified at 70be87a; CI 49019127544, artifact 16635916454. Two pages; see reviews/incunable-01.md. Await directional user feedback before rollout.

2026-12-12: user approved B direction, explicitly praised typography. B is now the active visual baseline; A remains archival. Final layout, figures, exact regional type choice and release remain open.

B2: separate full Book I target v01-en-incunable-book-i; B1 remains the approved five-proposition comparator. See incunable-flow.md. First build pending.

B2 full Book I successful at ee92af1, run 49021128856/artifact 16636772887; 3 pages. Review incunable-02.md records remaining anchor-spacing issue and unobserved cross-page split.

B3: combined Books I–II compact layout, separate target; B1/B2 unchanged. All 16 cuts authored; compilation and comparison pending.

B3 verified, 4 pages, 16 propositions, artifact 16636933822; review incunable-03.md. Current working baseline.

User approved B3 four-page proof; same baseline used for I–III combined target, eight new cuts, first build pending.

I–III corrective CI 49025111885 passed. Complete English interior uses B3 and separate concluding P032 synoptic leaf; first full build pending, not a release.

Full English interior first build passed at bc8664d, run 49025824284/artifact 16639081627, ten pages. Review volume-i-interior-01.md records physical centering and synoptic semantic refinements. B3 ordinary layout retained.
