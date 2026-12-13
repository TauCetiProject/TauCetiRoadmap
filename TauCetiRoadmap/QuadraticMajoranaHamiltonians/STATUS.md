<!--tauceti-status:v1 {"roadmap":"QuadraticMajoranaHamiltonians","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"congruence Pf(BABᵀ) = det B·Pf A, Cayley's identity det = Pf², the diagonal block form, and bipartiteSkew with its Pfaffian","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"a91d810fca17279720a57d6f1aa65197dcbd840068dd77275ca2b7898ca30919","roadmap":"QuadraticMajoranaHamiltonians","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: QuadraticMajoranaHamiltonians

This file documents the status of the QuadraticMajoranaHamiltonians roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the Pfaffian, is partly built: the definition, its basic values, the row expansion, the permutation rule and the off-diagonal block form are proved, while congruence, Cayley's identity, the diagonal block form and the sublattice formula are not. Nothing has landed for Layers 2–5, the real normal form, the quadratic Clifford elements, the Jordan–Wigner spectrum and the Kitaev chain.

### Named results

- **Row expansion of the Pfaffian** — on `Fin (n + 2)`, the Pfaffian is the alternating sum over the partner `j` of `0` of `A 0 j` times the Pfaffian with rows and columns `0` and `j` removed ([`Matrix.pfaffian_succ_row`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Pfaffian/Basic.html#Matrix.pfaffian_succ_row)); the same expansion holds along the least index of any finite linear order ([`Matrix.pfaffian_eq_sum_mul_pfaffian_submatrix`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Pfaffian/Basic.html#Matrix.pfaffian_eq_sum_mul_pfaffian_submatrix)).
- **The permutation rule** — relabelling rows and columns by a permutation `σ` multiplies the Pfaffian by `sign σ`, for matrices skew off the diagonal ([`Matrix.pfaffian_submatrix_perm`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Pfaffian/Basic.html#Matrix.pfaffian_submatrix_perm)).
- **The off-diagonal block formula** — the Pfaffian of `[[0, M], [−Mᵀ, 0]]`, blocks in lexicographic order, is `(−1)^(n(n−1)/2) det M` (Haber (16); [`Matrix.pfaffian_fromBlocks_offDiagonal`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Pfaffian/Block.html#Matrix.pfaffian_fromBlocks_offDiagonal)).
- **The 4 × 4 Pfaffian** — `A₀₁A₂₃ − A₀₂A₁₃ + A₀₃A₁₂`, the check that the crossing sign agrees with Kitaev's example ([`Matrix.pfaffian_fin_four`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Pfaffian/Basic.html#Matrix.pfaffian_fin_four)).

### Notable definitions and infrastructure

- **The Pfaffian as a matching sum** — defined over any commutative ring for matrices on a finite linear order, reading only entries above the diagonal, so that ring maps, scalars and odd sizes are handled directly ([`Matrix.pfaffian`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Pfaffian/Basic.html#Matrix.pfaffian)).
- **Crossing number of a matching** — the count of pairs `x < y < D x < D y`, with its parity under removal of the arc at the least point and its comparison with inversions of arc labels; this is what drives both the row expansion and the permutation rule ([`Equiv.Perm.matchingCrossings`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/PerfectMatching/Crossings.html#Equiv.Perm.matchingCrossings), [`TauCeti.PerfectMatching.even_matchingCrossings_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/PerfectMatching/Crossings.html#TauCeti.PerfectMatching.even_matchingCrossings_iff)).

### Roadmap coverage

Layer 1 is partial: §1.1 (definition, small values, ring maps, scalars, row expansion) is done; of §1.2 only the permutation rule is proved, not congruence `Pf(BABᵀ) = det B · Pf A` or Cayley's identity; of §1.3 the off-diagonal block form is proved, but not the diagonal block form, `bipartiteSkew` or its Pfaffian. Layers 2, 3, 4 and 5 are untouched.

## The frontier

- **`pfaffian_bipartiteSkew`** — define `bipartiteSkew M` and prove its Pfaffian is `det M`; both ingredients the roadmap names, the off-diagonal block form and the permutation rule, are now in place, and what remains is the sign of the sublattice-sorting permutation.
- **The diagonal block form** — `Pf(diag(A₁, A₂)) = Pf A₁ · Pf A₂` in lexicographic order, completing §1.3.
- **Congruence and Cayley's identity** — `Pf(BABᵀ) = det B · Pf A` and `det A = (Pf A)²` for alternating `A`; the roadmap places their ownership with RandomMatrices §8.5 and suggests proving Cayley's identity for the generic alternating matrix over `ℤ[x_ij]` and specialising with `pfaffian_map`, which is now available.
- **Quadratic Hamiltonians in the Clifford algebra** — Layer 3 does not depend on the Pfaffian; `H_A`, its commutator `[H_A, c(v)] = i c(Av)`, the Lie homomorphism and the parity element can start now from Tau Ceti's `majorana` and `cliffordAdjoint`.
- **The real skew normal form** — `exists_isNormalForm` and `IsNormalForm.pfaffian_eq`, which the roadmap expects to draw from CalibratedGeometry §4.2; the Pfaffian identity also needs congruence from Layer 1.
