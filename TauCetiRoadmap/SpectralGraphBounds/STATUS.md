<!--tauceti-status:v1 {"roadmap":"SpectralGraphBounds","to_sha":"70bbc0d8454159067760de92e60a35c90023abea","ts":"2026-12-26T06:26:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"b4e160f0ed15b8ef1791311584f6a20f20567dac08db38407fbfc4bbdfc6cf9a","roadmap":"SpectralGraphBounds","to_sha":"70bbc0d8454159067760de92e60a35c90023abea"}-->
# Status: SpectralGraphBounds

This file documents the status of the SpectralGraphBounds roadmap up until `70bbc0d` (2026-12-26T06:26:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All five layers are done. The roadmap has the sorted adjacency spectrum and its degree bounds, Wilf's and Hoffman's chromatic bounds, the inertia and ratio bounds on the independence number, the expander mixing lemma, and now Quenell's bound and the Alon–Boppana bound. None of the README's stated targets is open.

### Named results

- **The Alon–Boppana bound** — for each fixed degree `d` and every `ε > 0`, every sufficiently large `d`-regular graph has `λ₂ ≥ 2√(d − 1) − ε` ([`SimpleGraph.alon_boppana`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/AlonBoppana.html#SimpleGraph.alon_boppana)). A finite form bounds `λ₂` once the vertex count exceeds the Moore bound ([`SimpleGraph.IsRegularOfDegree.le_secondAdjEigenvalue_of_mooreBound_lt_card`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/AlonBoppana.html#SimpleGraph.IsRegularOfDegree.le_secondAdjEigenvalue_of_mooreBound_lt_card)).
- **Quenell's bound** — if every vertex has degree at least `k`, the diameter is `D` and `1 ≤ i` with `4i ≤ D`, the eigenvalue at index `i` exceeds `2√(k − 1) cos(π/(⌊D/(2i)⌋ + 1))` ([`SimpleGraph.lt_adjEigenvalues_of_le_diam`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Quenell.html#SimpleGraph.lt_adjEigenvalues_of_le_diam)).
- **The expander mixing lemma** — in a `d`-regular graph whose eigenvalues after the first all have absolute value at most `β`, `|e(S, T) − dst/n| ≤ β√(st(1 − s/n)(1 − t/n))` ([`SimpleGraph.abs_card_interedges_sub_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/ExpanderMixing.html#SimpleGraph.abs_card_interedges_sub_le); Alon–Chung).
- **Hoffman's chromatic bound** — if `G` is `k`-colourable with `k ≤ n`, then `λ₁` plus the `k − 1` smallest eigenvalues is at most `0` ([`SimpleGraph.largestEigenvalue_add_sum_nonpos`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/HoffmanColoring.html#SimpleGraph.largestEigenvalue_add_sum_nonpos)). Beside it sits Wilf's bound, that `⌊λ₁⌋ + 1` colours suffice ([`SimpleGraph.colorable_floor_largestEigenvalue_add_one`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Coloring/Spectral.html#SimpleGraph.colorable_floor_largestEigenvalue_add_one)).
- **Hoffman's ratio bound** — a `d`-regular graph on `n` vertices satisfies `α(d − λₙ) ≤ n(−λₙ)` ([`SimpleGraph.indepNum_mul_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/IndepNum.html#SimpleGraph.indepNum_mul_le)). The Petersen graph [attains it](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Spectrum/Petersen.html#TauCeti.indepNum_mul_sub_smallestEigenvalue_petersenGraph) with `α = 4`.

### Notable definitions and infrastructure

- **The sorted adjacency spectrum.** [`SimpleGraph.adjEigenvalues`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Eigenvalues.html#SimpleGraph.adjEigenvalues) lists the eigenvalues in nonincreasing order, so every bound can refer to `λᵢ` by position. Its Rayleigh bounds and interlacing for induced subgraphs drive Wilf's induction, both of Hoffman's bounds and Cvetković's bound.
- **The eigenvalue bound for balls.** If every vertex of a ball of radius `r ≥ 2` has degree at least `k ≥ 1`, the induced graph has largest eigenvalue above `2√(k − 1) cos(π/(r + 1))` ([`SimpleGraph.lt_largestEigenvalue_induce_ball`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Quenell.html#SimpleGraph.lt_largestEigenvalue_induce_ball)). This needs less than the README's `k ≥ 3`. It is combined with the separated-sets bound and ball packing along a diameter to give Quenell's bound.
- **Test vectors for `λ₁`.** A nonnegative nonzero vector `x` with `μx ≤ Ax` entrywise forces `λ₁ ≥ μ` ([`SimpleGraph.le_largestEigenvalue_of_smul_le_mulVec`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Eigenvalues.html#SimpleGraph.le_largestEigenvalue_of_smul_le_mulVec)). It lets an explicit test function on a ball be turned into a lower bound on the ball's largest eigenvalue, the route the README gives for Quenell's ball step.

### Roadmap coverage

All five layers are done. Layer 1 has the sorted spectrum, trace identities, Rayleigh bounds, interlacing, the degree bounds on `λ₁`, the Perron–Frobenius bounds and the multiplicity of the degree. Layer 2 has Wilf's bound and both forms of Hoffman's bound. Layer 3 has Hoffman's ratio bound with its equality clause, and Cvetković's inertia bound now also under the README's names ([nonnegative](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/IndepNum.html#SimpleGraph.indepNum_le_card_nonneg), [nonpositive](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/IndepNum.html#SimpleGraph.indepNum_le_card_nonpos)). Layer 4 has the expander mixing lemma. Layer 5 has Quenell's bound and the Alon–Boppana bound.

## The frontier

- **No stated target remains.** Every theorem the README names is in the tree under its own name.
- **The `d ≤ 2` case of Alon–Boppana.** The README explicitly leaves this case unstated. The docstring of [`SimpleGraph.alon_boppana`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/AlonBoppana.html#SimpleGraph.alon_boppana) does not say whether it assumes `d ≥ 3`, so whether that case is covered is not established here.
- **The README's worked checks.** Petersen is done in full: its [spectrum](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Spectrum/Petersen.html#TauCeti.adjEigenvalues_petersenGraph), its independence number and the equality case of the ratio bound. This report has not established whether the other checks are formalised, namely the Kneser graph on 3-subsets of a 7-set for the ratio bound and the 4-cube and the prism over the 10-cycle for Quenell.
