<!--tauceti-status:v1 {"roadmap":"RamanujanGraphs","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20","ts":"2026-12-29T21:58:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"67674ea3dd1ecdefde39a13e61faad54e787941976f3b697b99dee166ed2129d","roadmap":"RamanujanGraphs","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
# Status: RamanujanGraphs

This file documents the status of the RamanujanGraphs roadmap up until `e2c8ac2` (2026-12-29T21:58:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap is complete. Its summit has landed: the Marcus–Spielman–Srivastava theorem that connected bipartite Ramanujan graphs exist in every degree d ≥ 3. So have the independent Layers 4 and 5: the Ihara error term, the Kesten–McKay law, McKay's theorem and Serre's theorem. Every milestone the README names is now in the tree, and no layer is partial.

### Named results

- **Bipartite Ramanujan graphs of every degree** — for every d ≥ 3 and k ≥ 0 there is a connected, bipartite, d-regular Ramanujan graph on 2d·2^k vertices, and its Ihara zeta function satisfies the Riemann hypothesis (MSS, Theorem 5.5; [`SimpleGraph.exists_connected_isBipartite_isRamanujan`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Ramanujan/Existence.html#SimpleGraph.exists_connected_isBipartite_isRamanujan), TauCeti#70083).
- **A signing below the matching polynomial** — every finite graph has a signing whose signed adjacency matrix has every eigenvalue at most some root of the matching polynomial. It is obtained by running the interlacing families theorem along the signing tree (MSS, Theorems 5.2–5.3; [`SimpleGraph.exists_signedAdjMatrix_isRoot_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/GoodSigning.html#SimpleGraph.exists_signedAdjMatrix_isRoot_le)).
- **McKay's theorem** — if, for each k, the proportion of vertices on k-cycles tends to zero, then the empirical spectral measures of d-regular graphs, d ≥ 2, converge weakly to the Kesten–McKay law. A corollary covers girth tending to infinity ([`TauCeti.tendsto_spectralMeasure_kestenMcKay`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/McKay.html#TauCeti.tendsto_spectralMeasure_kestenMcKay)).
- **Serre's theorem** — for every d and ε > 0 there is c > 0 such that every d-regular graph on n vertices has at least cn eigenvalues above 2√(d − 1) − ε. The proof goes through Cioabă's moment bound ([`SimpleGraph.exists_pos_mul_le_card_lt_adjEigenvalues`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Serre.html#SimpleGraph.exists_pos_mul_le_card_lt_adjEigenvalues)).
- **The Ramanujan property as a square-root error term** — a (q + 1)-regular graph is Ramanujan exactly when its counts of closed non-backtracking walks equal an explicit main term up to O(√q^m). For a Ramanujan graph the constant can be taken to be 2(n − κ − β) ([`SimpleGraph.isRamanujan_iff_exists_abs_closedNonBacktrackingCount_sub_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Ihara/ErrorTerm.html#SimpleGraph.isRamanujan_iff_exists_abs_closedNonBacktrackingCount_sub_le)).

### Notable definitions and infrastructure

- **The 2-lift** ([`SimpleGraph.twoLift`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/TwoLift.html#SimpleGraph.twoLift)) of a signed graph lives on `V × Bool`. Its spectrum is that of `G` [together with that of the signed adjacency matrix](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Spectrum/TwoLift.html#SimpleGraph.adjSpectrum_twoLift) (Bilu–Linial). With criteria for when a lift is [Ramanujan](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Spectrum/TwoLift.html#SimpleGraph.isRamanujan_twoLift_iff) and when it is [connected](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Spectrum/TwoLift.html#SimpleGraph.IsRegularOfDegree.connected_twoLift_iff), the existence theorem reduces to a single good signing at each step.
- **The Kesten–McKay law** ([`TauCeti.Probability.kestenMcKay`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/KestenMcKay.html#TauCeti.Probability.kestenMcKay)) is defined by its explicit density. It is a probability measure for d ≥ 2, supported exactly on [−2√(d − 1), 2√(d − 1)], and [its moments are the tree's closed-walk numbers](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/KestenMcKay.html#TauCeti.Probability.integral_pow_kestenMcKay). The moments are computed by relating the law to the semicircle law rather than by the README's Chebyshev route.
- **Tree walk counts** ([`TauCeti.treeWalkCount`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/TreeWalkCount.html#TauCeti.treeWalkCount)) count walks from the root of the d-regular tree without building the infinite tree. Every vertex of a d-regular graph has at least that many closed walks, with equality when the ball around it is acyclic. This feeds both McKay's theorem and Serre's theorem.

### Roadmap coverage

All five layers are done. Layer 1 has the interlacing families theorem and the two-polynomial criterion in [both directions](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/Interlacing/Pair.html#TauCeti.commonlyInterlaced_pair_iff). Layer 2 has the three closure properties of real stability and the real-rootedness of expected rank-one updates. Layer 3 has the 2-lift spectrum (3.1), weighted real-rootedness and the good signing (3.2), and the existence theorem with connectivity and the Riemann hypothesis (3.3). Layer 4 has both directions of 4.1. Layer 5 has the closed-walk comparison (5.1), the Kesten–McKay moments (5.2), McKay's theorem (5.3) and Serre's theorem (5.4). As the README intends, the existence theorem reaches only the sizes 2d·2^k.

## The frontier

- **Nothing remains within the roadmap.** Every target in the README is realised in the tree.
- **Expander families from the existence theorem.** The tree has [Ramanujan families are expander families](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Isoperimetric/Ramanujan.html#SimpleGraph.isExpanderFamily_of_isRamanujan) from another development. No statement combining it with the existence theorem, to give an expander family in every degree d ≥ 3, turned up in the tree. The README places expansion outside this roadmap.
- **Beyond the stated scope.** The README excludes several natural successors. They are bipartite Ramanujan graphs of every size (MSS, *Interlacing families IV*), non-bipartite Ramanujan graphs of every degree, explicit constructions (Lubotzky–Phillips–Sarnak, Margulis, Morgenstern) and r-lifts. Any of them would need a new roadmap.
