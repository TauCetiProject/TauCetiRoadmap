<!--tauceti-status:v1 {"roadmap":"IharaZetaFunction","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760","ts":"2026-12-14T02:32:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"the Ramanujan property and Riemann hypothesis definitions and their equivalence for q at least 2 (5.3)","state":"partial"}],"readme_sha":"50c6d9b72ee4323cb03efb62b06dec2082b32b4aadc04691fbde5ff0db9ec841","roadmap":"IharaZetaFunction","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760"}-->
# Status: IharaZetaFunction

This file documents the status of the IharaZetaFunction roadmap up until `2255146` (2026-12-14T02:32:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1–4 are done for every finite simple graph. They cover the trace formula, the determinant formula, Bass's formula, Horton's singular values and the irreducibility criterion for `B`. Layer 5 has the spectrum of `B` and the functional equation for regular graphs. Its last milestone, the equivalence between the Ramanujan property and the Riemann hypothesis, has not begun.

### Named results

- **The determinant formula**: the Ihara zeta function times `det(1 − uB)` is `1` in `ℚ⟦u⟧`, so ζ is the reciprocal of an integer polynomial with constant term `1` and [has integer coefficients](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Ihara/Zeta.html#SimpleGraph.iharaZeta_eq_map_invOfUnit) ([`iharaZeta_mul_charpolyRev`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Ihara/Zeta.html#SimpleGraph.iharaZeta_mul_charpolyRev)).
- **Bass's three-term formula**: `(1 − X²)ⁿ det(1 − XB) = (1 − X²)ᵉ det(1 − XA + X²(D − 1))` for every graph, with the cancelled forms for `e ≥ n` and `e ≤ n`. It is stated for any matrix `M` with `M + J = TᵀS` ([`bass_determinant_formula_of_add_dartSymmMatrix_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Ihara/Bass.html#SimpleGraph.bass_determinant_formula_of_add_dartSymmMatrix_eq)).
- **The irreducibility criterion for the Hashimoto matrix**: for a graph with at least one vertex and no isolated vertex, `B` is irreducible exactly when the graph is connected, has minimum degree 2 and has more edges than vertices, that is, when it is not a cycle ([`isIrreducible_hashimotoMatrix_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Ihara/Irreducible.html#SimpleGraph.isIrreducible_hashimotoMatrix_iff)).
- **Horton's formula for the singular values**: `(X − 1)ⁿ charpoly(BᵀB) = ∏_v (X − (deg v − 1)²)(X − 1)^(deg v)` ([`charpoly_transpose_mul_hashimotoMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Ihara/SingularValues.html#SimpleGraph.charpoly_transpose_mul_hashimotoMatrix)).
- **The spectrum of the Hashimoto matrix of a regular graph**: for a `(q + 1)`-regular graph with `q ≥ 1`, `charpoly(B) = (X² − 1)^(e − n) ∏ (X² − λX + q)` over the adjacency eigenvalues ([`charpoly_hashimotoMatrix_of_isRegularOfDegree`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Ihara/Regular.html#SimpleGraph.charpoly_hashimotoMatrix_of_isRegularOfDegree)). The [functional equation](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Ihara/FunctionalEquation.html#SimpleGraph.det_one_sub_smul_hashimotoMatrix_functional_equation_of_isRegularOfDegree) relating `u` and `1/(qu)` follows from it, proved without connectivity.

### Notable definitions and infrastructure

- **The Hashimoto matrix** on darts. Its powers count non-backtracking dart sequences, which gives the trace formula. Its positive entries are exactly the non-backtracking steps, which links it to irreducibility ([`hashimotoMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Hashimoto.html#SimpleGraph.hashimotoMatrix)).
- **The Ihara zeta function**, the exponential of the walk-count series. It equals `1` [exactly for forests](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Ihara/Forest.html#SimpleGraph.iharaZeta_eq_one_iff_isAcyclic), as does `det(1 − uB)`. A forest is also the case where `B` is nilpotent ([`iharaZeta`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Ihara/Zeta.html#SimpleGraph.iharaZeta)).
- **The reversal matrix of the darts** and the start and end incidence matrices. Their product identities and `det(1 − tJ) = (1 − t²)ᵉ` make Bass's proof through Sylvester's identity possible ([`dartSymmMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Dart/Matrix.html#SimpleGraph.dartSymmMatrix)).

### Roadmap coverage

Layers 1–4 are done:
- Layer 1: the Hashimoto matrix and the [trace formula](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Hashimoto.html#SimpleGraph.trace_hashimotoMatrix_pow).
- Layer 2: the zeta function and the determinant formula.
- Layer 3: Bass's formula.
- Layer 4: Horton's formula (4.1) and the full irreducibility equivalence (4.2), with both directions proved.

Layer 5 is partial. The characteristic polynomial (5.1) and the functional equation (5.2) are proved. Nothing of 5.3 exists: neither definition (the Ramanujan property, the Riemann hypothesis for `det(1 − q^(−s) B)`) nor the equivalence.

## The frontier

- **Ramanujan graphs and the Riemann hypothesis (5.3)**: still missing are the two definitions, `IsRamanujan q G` (exempting both `±(q + 1)`) and `SatisfiesRiemannHypothesis q G`, and their equivalence for `(q + 1)`-regular graphs with `q ≥ 2`. The prerequisites are in place: the regular-graph characteristic polynomial and Tau Ceti's Perron–Frobenius bound [`Matrix.norm_le_of_mulVec_le_smul`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/PerronFrobenius/CollatzWielandt.html#Matrix.norm_le_of_mulVec_le_smul), which gives `|λ| ≤ q + 1`. The remaining work is the change of variables `u = q^(−s)` and the three-case analysis of the roots of `1 − λu + qu²`.
