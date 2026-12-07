<!--tauceti-status:v1 {"roadmap":"IharaZetaFunction","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the irreducibility criterion for B (4.2): connected, minimum degree 2 and not a cycle","state":"partial"},{"id":"Layer 5","remaining":"the Ramanujan property and Riemann hypothesis definitions and their equivalence for q at least 2 (5.3)","state":"partial"}],"readme_sha":"50c6d9b72ee4323cb03efb62b06dec2082b32b4aadc04691fbde5ff0db9ec841","roadmap":"IharaZetaFunction","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: IharaZetaFunction

This file documents the status of the IharaZetaFunction roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The trace formula, the determinant formula and Bass's formula are proved for every finite simple graph, so Layers 1–3 are done. Horton's computation of `BᵀB`, the spectrum of `B` for a regular graph and the functional equation are also in. The irreducibility criterion for `B` and the equivalence between the Ramanujan property and the Riemann hypothesis have not begun.

### Named results

- **The determinant formula** — the Ihara zeta function times `det(1 − uB)` is `1` in `ℚ⟦u⟧`, so ζ is the reciprocal of an integer polynomial with constant term `1` and [has integer coefficients](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Ihara/Zeta.html#SimpleGraph.iharaZeta_eq_map_invOfUnit) ([`iharaZeta_mul_charpolyRev`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Ihara/Zeta.html#SimpleGraph.iharaZeta_mul_charpolyRev)).
- **Bass's three-term formula** — `(1 − X²)ⁿ det(1 − XB) = (1 − X²)ᵉ det(1 − XA + X²(D − 1))` in the multiplied form valid for every graph, with the cancelled forms for `e ≥ n` and `e ≤ n`. It is stated for any matrix `M` with `M + J = TᵀS`, which the Hashimoto matrix satisfies ([`bass_determinant_formula_of_add_dartSymmMatrix_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Ihara/Bass.html#SimpleGraph.bass_determinant_formula_of_add_dartSymmMatrix_eq)).
- **Horton's formula for the singular values** — `(X − 1)ⁿ charpoly(BᵀB) = ∏_v (X − (deg v − 1)²)(X − 1)^(deg v)`, so the squared singular values of `B` are `(deg v − 1)²` at each non-isolated vertex, and `1` for the rest ([`charpoly_transpose_mul_hashimotoMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Ihara/SingularValues.html#SimpleGraph.charpoly_transpose_mul_hashimotoMatrix)).
- **The spectrum of the Hashimoto matrix of a regular graph** — for a `(q + 1)`-regular graph with `q ≥ 1`, `charpoly(B) = (X² − 1)^(e − n) ∏ (X² − λX + q)` over the adjacency eigenvalues `λ` ([`charpoly_hashimotoMatrix_of_isRegularOfDegree`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Ihara/Regular.html#SimpleGraph.charpoly_hashimotoMatrix_of_isRegularOfDegree)).
- **The functional equation for regular graphs** — the completed determinant is symmetric under `u ↦ 1/(qu)`, proved over any field in which `q` is nonzero and without connectivity ([`det_one_sub_smul_hashimotoMatrix_functional_equation_of_isRegularOfDegree`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Ihara/FunctionalEquation.html#SimpleGraph.det_one_sub_smul_hashimotoMatrix_functional_equation_of_isRegularOfDegree)).

### Notable definitions and infrastructure

- **The Hashimoto matrix** on darts, the non-backtracking step relation that every later result works with. Its powers count non-backtracking dart sequences, which yields the trace formula ([`hashimotoMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Hashimoto.html#SimpleGraph.hashimotoMatrix)).
- **The Ihara zeta function**, defined as the exponential of the walk-count series, with its logarithm recovered as that series ([`iharaZeta`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Ihara/Zeta.html#SimpleGraph.iharaZeta)).
- **The reversal matrix of the darts** and the start and end incidence matrices. Their product identities and `det(1 − tJ) = (1 − t²)ᵉ` make Bass's proof through Sylvester's identity possible ([`dartSymmMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Dart/Matrix.html#SimpleGraph.dartSymmMatrix)).

### Roadmap coverage

Layers 1–3 are done. Layer 1 has the Hashimoto matrix with its row and column sums and incidence identities, non-backtracking cycles without tail, and the [trace formula](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Hashimoto.html#SimpleGraph.trace_hashimotoMatrix_pow). Layer 2 has the zeta function and the determinant formula, and Layer 3 has Bass's formula. Layer 4 is partial: Horton's formula (4.1) is proved, but nothing of the irreducibility criterion (4.2) has landed. Layer 5 is partial: the characteristic polynomial (5.1) and the functional equation (5.2) are proved, but 5.3, the Ramanujan property and the Riemann hypothesis, has not begun.

## The frontier

- **Irreducibility of the Hashimoto matrix (4.2)** — the full equivalence remains: for a graph with at least one vertex and no isolated vertex, `B` is irreducible exactly when the graph is connected, has minimum degree 2 and is not a cycle. Sufficiency needs a non-backtracking walk between any two darts, built from a spanning tree as in Terras's Lemma 2. Necessity, proved in the roadmap rather than the source, still needs formalising.
- **Ramanujan graphs and the Riemann hypothesis (5.3)** — the definitions of the Ramanujan property (exempting both `±(q + 1)`) and of the Riemann hypothesis for `det(1 − q^(−s) B)` do not exist yet, and neither does the equivalence for `q ≥ 2`. Its prerequisite, the regular-graph characteristic polynomial, is in place. The remaining work is Tau Ceti's Perron–Frobenius bound `|λ| ≤ q + 1` and a three-case analysis of the roots of `1 − λu + qu²`.
