<!--tauceti-status:v1 {"roadmap":"QuasirandomGraphs","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"DISC′ ⇒ DISC with tolerance 2ε, and DISC ⇒ COUNT via the counting lemma","state":"untouched"},{"id":"Layer 3","remaining":"C4 ⇒ CODEG with tolerance √(5δ) and CODEG ⇒ DISC; the codegree identities are already proved","state":"untouched"},{"id":"Layer 4","remaining":"the cycle trace formula, C4 ⇒ EIG and EIG ⇒ C4","state":"untouched"},{"id":"Layer 5","remaining":"C₄ forcing the constant graphon, and almost-sure DISC for G(n, p)","state":"untouched"}],"readme_sha":"733ca28ba621d1ef948c50c7dcd6b074fecba5007edb7aac33ea12379671837b","roadmap":"QuasirandomGraphs","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: QuasirandomGraphs

This file documents the status of the QuasirandomGraphs roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: DISC, DISC′, CODEG and EIG are now predicates on a single finite graph, each with an explicit density and tolerance. The implications between them (Layers 2–4) and the graphon and random-graph results (Layer 5) have not begun. None of the roadmap's headline theorems are proved yet.

### Notable definitions and infrastructure

- **Discrepancy, DISC and DISC′**: [`IsDisc`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Quasirandom/Basic.html#SimpleGraph.IsDisc) bounds `|e(X, Y) − p|X||Y||` by `εn²` over all pairs of vertex sets, counting ordered pairs as the roadmap prescribes, and [`IsDiscSelf`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Quasirandom/Basic.html#SimpleGraph.IsDiscSelf) is the one-set form. DISC already implies DISC′ and fixes the edge density to within `ε` ([`abs_homDensityFin_top_sub_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Quasirandom/Basic.html#SimpleGraph.IsDisc.abs_homDensityFin_top_sub_le)). This is the vocabulary Layer 2 and the random-graph theorem of Layer 5 are stated in.
- **Codegrees, CODEG**: [`IsCodeg`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Quasirandom/Basic.html#SimpleGraph.IsCodeg) bounds the total deviation of the codegrees from `p²n` over all ordered pairs, diagonal included. Both exact sums that Layer 3 relies on are proved. The codegrees add up to the sum of the squared degrees ([`sum_sum_card_inter_neighborFinset`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Codegree.html#SimpleGraph.sum_sum_card_inter_neighborFinset)), and the number of homomorphisms from the 4-cycle is the sum of the squared codegrees ([`card_hom_cycleGraph_four_eq_sum_sum_sq_card_inter_neighborFinset`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Codegree.html#SimpleGraph.card_hom_cycleGraph_four_eq_sum_sum_sq_card_inter_neighborFinset)).
- **The spectral condition, EIG**: [`IsEig`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Quasirandom/Basic.html#SimpleGraph.IsEig) places the largest adjacency eigenvalue within `εn` of `pn` and bounds every other eigenvalue in absolute value by `εn`, with no regularity assumption. An equivalent form in terms of the largest eigenvalue and the nontrivial spectral radius is also proved ([`isEig_iff_largestEigenvalue`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Quasirandom/Basic.html#SimpleGraph.isEig_iff_largestEigenvalue)).

All four properties are calibrated exactly on the complete graph at `p = 1`. `Kₙ` satisfies DISC, DISC′ and EIG exactly when `ε ≥ 1/n`, and CODEG exactly when `ε ≥ (2n − 1)/n²`. This matches the roadmap's `K₄` checks. Its other checks (`K₄` at `p = 3/4`, the star `K_(1,3)` and the one-vertex graph) do not appear among the landed declarations, and it is not established here whether they exist as examples.

### Roadmap coverage

Layer 1 (the quasirandom properties) is done: all four definitions, the codegree identities of 1.2, and complete-graph calibrations for each property. Layers 2 (DISC′ ⇒ DISC, DISC ⇒ COUNT), 3 (C4 ⇒ CODEG ⇒ DISC), 4 (the cycle trace formula and C4 ⇔ EIG) and 5 (the 4-cycle forcing the constant graphon, and almost-sure DISC for `G(n, p)`) are untouched.

## The frontier

- **DISC′ implies DISC (2.1)**: this needs only Layer 1. What remains is the polarization identity for `e(X, Y)` over `X \ Y`, `X ∩ Y` and `Y \ X`, giving tolerance `2ε`.
- **C4 implies CODEG (3.1)**: both codegree identities are proved. What remains is the Cauchy–Schwarz argument with the case split on `p ≤ δ`, giving tolerance `√(5δ)`.
- **CODEG implies DISC (3.2)**: centre the degrees using the edge-density hypothesis, then apply Cauchy–Schwarz row by row to get tolerance `√(δ + 2√(3δ))`. Together with 3.1, this is what the random-graph theorem in 5.2 consumes.
- **DISC implies COUNT (2.2)**: transport the graph to `Fin n`, identify DISC with a cut-norm bound against the constant graphon on the uniform carrier, and apply the DenseGraphLimits counting lemma.
- **The trace formula and C4 ⇔ EIG (Layer 4)**: identify the trace of `Aᵏ` with homomorphisms from the `k`-cycle, then prove both spectral implications. The roadmap requires SpectralGraphBounds' bound `2|E| ≤ n λ₁` (its 1.2), and the supplied material does not establish whether it is available.
