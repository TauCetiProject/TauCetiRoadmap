<!--tauceti-status:v1 {"roadmap":"QuasirandomGraphs","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70","ts":"2026-12-16T08:48:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"C4 ⇒ EIG with tolerance (5δ)^(1/4); the trace formula and EIG ⇒ C4 are proved","state":"partial"},{"id":"Layer 5","remaining":"C₄ forcing the constant graphon, and almost-sure DISC for G(n, p)","state":"untouched"}],"readme_sha":"733ca28ba621d1ef948c50c7dcd6b074fecba5007edb7aac33ea12379671837b","roadmap":"QuasirandomGraphs","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70"}-->
# Status: QuasirandomGraphs

This file documents the status of the QuasirandomGraphs roadmap up until `b1f6289` (2026-12-16T08:48:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1–3 are done. The four quasirandom properties are defined for a single graph, and DISC′, DISC, COUNT, C4 and CODEG are linked by explicit implications in a closed cycle. Layer 4 is done except for C4 ⇒ EIG, so EIG implies the others but is not yet implied by them. Layer 5 (graphons and random graphs) has not begun.

### Named results

- **DISC implies COUNT** — on a nonempty vertex type, DISC with tolerance `δ` puts the homomorphism density of every finite graph `F` within `e(F)δ` of `p^e(F)`. The proof goes through the DenseGraphLimits counting lemma ([`IsDisc.abs_homDensityFin_sub_pow_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Quasirandom/Counting.html#SimpleGraph.IsDisc.abs_homDensityFin_sub_pow_le)). Its 4-cycle case, `t(C₄, G) ≤ p⁴ + 4δ`, is [`IsDisc.homDensityFin_cycleGraph_four_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Quasirandom/Counting.html#SimpleGraph.IsDisc.homDensityFin_cycleGraph_four_le).
- **C4 implies CODEG** — if `p − δ ≤ t(K₂, G)` and `t(C₄, G) ≤ p⁴ + δ`, then the codegrees deviate from `p²n` by at most `√(5δ) n³` in total ([`isCodeg_of_cycleGraph_four`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Quasirandom/Codegree.html#SimpleGraph.isCodeg_of_cycleGraph_four)).
- **CODEG implies DISC** — under the same edge-density hypothesis, CODEG with tolerance `δ` gives DISC with tolerance `√(δ + 2√(3δ))` ([`isDisc_of_isCodeg`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Quasirandom/Codegree.html#SimpleGraph.isDisc_of_isCodeg)). Together with DISC′ ⇒ DISC with tolerance `2ε` ([`IsDiscSelf.isDisc`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Quasirandom/Basic.html#SimpleGraph.IsDiscSelf.isDisc)), this closes the combinatorial half of the Chung–Graham–Wilson cycle.
- **The cycle trace formula** — for `k ≥ 2`, the number of homomorphisms from the `k`-cycle to `G` is the sum of the `k`-th powers of the adjacency eigenvalues ([`card_hom_cycleGraph_eq_sum_pow`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/CycleHom.html#SimpleGraph.card_hom_cycleGraph_eq_sum_pow)).
- **EIG implies C4** — EIG with tolerance `δ` gives `t(C₄, G) ≤ (p + δ)⁴ + δ²`, with no regularity assumption ([`homDensityFin_cycleGraph_four_le_of_isEig`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Quasirandom/Eigenvalue.html#SimpleGraph.homDensityFin_cycleGraph_four_le_of_isEig)).

### Notable definitions and infrastructure

- **The four properties**: [`IsDisc`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Quasirandom/Basic.html#SimpleGraph.IsDisc), [`IsDiscSelf`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Quasirandom/Basic.html#SimpleGraph.IsDiscSelf), [`IsCodeg`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Quasirandom/Basic.html#SimpleGraph.IsCodeg) and [`IsEig`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Quasirandom/Basic.html#SimpleGraph.IsEig) are predicates on one finite graph with an explicit density and tolerance. Each is monotone in the tolerance and calibrated exactly on the complete graph at `p = 1`. Every implication above is stated in these terms.
- **Codegree identities**: the codegrees sum to the sum of the squared degrees, and the 4-cycle homomorphism count is the sum of the squared codegrees ([`card_hom_cycleGraph_four_eq_sum_sum_sq_card_inter_neighborFinset`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Codegree.html#SimpleGraph.card_hom_cycleGraph_four_eq_sum_sum_sq_card_inter_neighborFinset)). Together with a Cauchy–Schwarz bound on edge-count deviations ([`sq_card_interedges_sub_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Density.html#SimpleGraph.sq_card_interedges_sub_le)), these drive Layer 3.
- **Closed walks and the trace**: the number of closed walks of length `n + 1` is the trace of `A^(n+1)` ([`card_closedWalk_eq_trace_adjMatrix_pow`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/WalkFrom.html#SimpleGraph.card_closedWalk_eq_trace_adjMatrix_pow)). This is the bridge from homomorphism densities to the spectrum.

### Roadmap coverage

Layer 1 (the definitions, the codegree identities and the complete-graph calibrations) is done. Layer 2 (DISC′ ⇒ DISC and DISC ⇒ COUNT) and Layer 3 (C4 ⇒ CODEG ⇒ DISC) are done. Layer 4 is partial: the trace formula (4.1) and EIG ⇒ C4 (4.3) are proved, and C4 ⇒ EIG (4.2) is not. Layer 5 is untouched. The tree holds no statement that a 4-cycle density of `t(K₂, W)⁴` forces a constant graphon, and none on almost-sure DISC for `G(n, p)`.

## The frontier

- **C4 implies EIG (4.2)**: the remaining implication of the cycle, with tolerance `(5δ)^(1/4)`. Its inputs are all present: the trace formula, and the bound `2|E| ≤ n λ₁` that the roadmap takes from SpectralGraphBounds ([`two_mul_card_edgeFinset_le_card_mul_largestEigenvalue`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Eigenvalues.html#SimpleGraph.two_mul_card_edgeFinset_le_card_mul_largestEigenvalue)). What remains is the fourth-power estimate on `λ₁` and on the other eigenvalues.
- **Random graphs are quasirandom (5.2)**: almost surely, `G(n, p)` satisfies DISC with every tolerance for all large `n`. Layer 3, which this consumes, is done. What remains is the concentration of `t(K₂)` and `t(C₄)` for sampled constant graphons, transferred along `HasLaw`, then Borel–Cantelli.
- **The 4-cycle forces the constant graphon (5.1)**: `t(C₄, W) = t(K₂, W)⁴` holds exactly when `W` is almost everywhere constant. The equality case of the Cauchy–Schwarz argument behind [`sidorenko_cycleGraph_four`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DenseGraphLimits/Applications.html#TauCeti.DenseGraphLimits.sidorenko_cycleGraph_four) remains, followed by a π-system argument to pass from rectangles to `U = 0` almost everywhere.
