<!--tauceti-status:v1 {"roadmap":"IharaZetaFunction","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"50c6d9b72ee4323cb03efb62b06dec2082b32b4aadc04691fbde5ff0db9ec841","roadmap":"IharaZetaFunction","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: IharaZetaFunction

This file documents the status of the IharaZetaFunction roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer is done for every finite simple graph. The roadmap covers the trace and determinant formulas, Bass's formula, Horton's singular values, the irreducibility criterion for the Hashimoto matrix `B`, and, for regular graphs, the spectrum of `B`, the functional equation and Ihara's equivalence between the Ramanujan property and the Riemann hypothesis. No milestone remains open.

### Named results

- **Ihara's theorem** — a `(q + 1)`-regular graph with `q ≠ 1` is Ramanujan exactly when every zero of `det(1 − q^(−s) B)` in the strip `0 < Re s < 1` has `Re s = 1/2`. Connectivity is not assumed, and the case `q = 0` is admitted alongside the roadmap's `q ≥ 2` ([`isRamanujan_iff_satisfiesRiemannHypothesis`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Ihara/Ramanujan.html#SimpleGraph.isRamanujan_iff_satisfiesRiemannHypothesis)).
- **The determinant formula** — the Ihara zeta function times `det(1 − uB)` is `1` in `ℚ⟦u⟧`, so ζ is the reciprocal of an integer polynomial with constant term `1` ([`iharaZeta_mul_charpolyRev`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Ihara/Zeta.html#SimpleGraph.iharaZeta_mul_charpolyRev)).
- **Bass's three-term formula** — `(1 − X²)ⁿ det(1 − XB) = (1 − X²)ᵉ det(1 − XA + X²(D − 1))` for every graph, with the cancelled forms for `e ≥ n` and `e ≤ n` ([`bass_determinant_formula_of_add_dartSymmMatrix_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Ihara/Bass.html#SimpleGraph.bass_determinant_formula_of_add_dartSymmMatrix_eq)).
- **The irreducibility criterion for the Hashimoto matrix** — for a graph with at least one vertex and no isolated vertex, `B` is irreducible exactly when the graph is connected, has minimum degree 2 and is not a cycle ([`isIrreducible_hashimotoMatrix_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Ihara/Irreducible.html#SimpleGraph.isIrreducible_hashimotoMatrix_iff)).
- **The spectrum of the Hashimoto matrix of a regular graph** — for a `(q + 1)`-regular graph with `q ≥ 1`, `charpoly(B) = (X² − 1)^(e − n) ∏ (X² − λX + q)` over the adjacency eigenvalues. The [functional equation](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Ihara/FunctionalEquation.html#SimpleGraph.det_one_sub_smul_hashimotoMatrix_functional_equation_of_isRegularOfDegree) relating `u` and `1/(qu)` follows from it ([`charpoly_hashimotoMatrix_of_isRegularOfDegree`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Ihara/Regular.html#SimpleGraph.charpoly_hashimotoMatrix_of_isRegularOfDegree)).

### Notable definitions and infrastructure

- **The Hashimoto matrix** on darts. Its powers count non-backtracking dart sequences, which gives the trace formula `tr Bᵐ = N_m`. Its positive entries are exactly the non-backtracking steps, which ties it to irreducibility ([`hashimotoMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Hashimoto.html#SimpleGraph.hashimotoMatrix)).
- **The Ihara zeta function**, the exponential of the walk-count series. It equals `1` [exactly for forests](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Ihara/Forest.html#SimpleGraph.iharaZeta_eq_one_iff_isAcyclic). Beyond the roadmap's scope, the tree also holds its [Euler product](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Ihara/EulerProduct.html#SimpleGraph.hasProd_iharaZeta) over primitive cyclically reduced sequences ([`iharaZeta`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Ihara/Zeta.html#SimpleGraph.iharaZeta)).
- **The Ramanujan property and the Riemann hypothesis**, defined with both `±(q + 1)` exempt and with `q^(−s)` as a complex power. Each is rewritten as the condition that every zero of `det(1 − uB)` in the annulus `1/q < |u| < 1` has modulus `q^(−1/2)`, which turns Ihara's theorem into a statement about the roots of `1 − λu + qu²` ([`IsRamanujan`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Eigenvalues.html#SimpleGraph.IsRamanujan), [`SatisfiesRiemannHypothesis`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Ihara/Ramanujan.html#SimpleGraph.SatisfiesRiemannHypothesis)).

### Roadmap coverage

All five layers are done. Layer 1 has the Hashimoto matrix and the [trace formula](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Hashimoto.html#SimpleGraph.trace_hashimotoMatrix_pow). Layer 2 has the zeta function and the determinant formula, and Layer 3 has Bass's formula. Layer 4 has Horton's formula (4.1) and both directions of the irreducibility equivalence (4.2). Layer 5 has the characteristic polynomial (5.1), the functional equation (5.2) and Ihara's theorem with both of its definitions (5.3).

## The frontier

- **Nothing remains within this roadmap.** Every milestone in the README is proved, mostly in more generality than the source: without connectivity, and for Ihara's theorem with `q = 0` admitted.
- **Neighbouring work lies elsewhere.** The README places adjacency eigenvalue bounds such as Alon–Boppana in SpectralGraphBounds and the period of an irreducible matrix in PeriodicNonnegativeMatrices. Nothing here depends on either.
