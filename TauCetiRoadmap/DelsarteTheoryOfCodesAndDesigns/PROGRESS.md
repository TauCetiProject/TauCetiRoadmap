# Progress log: DelsarteTheoryOfCodesAndDesigns

An append-only record of what landed on the DelsarteTheoryOfCodesAndDesigns roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"794a7e4ff141afd66d50de8cf803565b73967de4","prs":["forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#13875"],"roadmap":"DelsarteTheoryOfCodesAndDesigns","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83"}-->
## DelsarteTheoryOfCodesAndDesigns: 2026-12-09 to 2026-12-09 (`794a7e4` to `e84b508`)

The Hamming scheme `H(n, q)` now exists: for an alphabet of at least two letters, [`isAssocScheme_hammingRel`](https://taucetiproject.org/docs/TauCeti/Combinatorics/AssociationScheme/Hamming.html#TauCeti.isAssocScheme_hammingRel) proves that sorting pairs of words by their Hamming distance gives a symmetric association scheme with `n` classes, which is part (a) of the roadmap's first Hamming milestone (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/13875). The proof goes through [two-point homogeneity](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/DistanceRegular/Hamming.html#TauCeti.exists_equiv_hammingDist_eq): any two pairs of words at the same distance are carried to each other by a distance-preserving bijection, so the intersection counts depend only on the class of the pair. The same work computes the [valency of class `i`](https://taucetiproject.org/docs/TauCeti/Combinatorics/AssociationScheme/Hamming.html#TauCeti.valency_hammingRel) as `C(n, i)(q − 1)^i` and shows that the [scheme property holds exactly](https://taucetiproject.org/docs/TauCeti/Combinatorics/AssociationScheme/Hamming.html#TauCeti.isAssocScheme_hammingRel_iff) when `q ≥ 2` or the words are empty. It also adds a general lemma that reads off valencies from constant neighbour counts, without assuming a scheme.

The rest of that milestone has not landed. Nothing yet identifies the eigenmatrices with Krawtchouk values, and nothing describes the eigenspaces through functions of few coordinates. Those are what the later Hamming results need: `ϑ′` of the Hamming graphs, orthogonal arrays as designs, and the cometric property.
