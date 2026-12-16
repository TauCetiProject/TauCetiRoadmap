<!--tauceti-status:v1 {"roadmap":"QuadraticMajoranaHamiltonians","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93","ts":"2026-12-14T05:33:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"congruence Pf(BABᵀ) = det B·Pf A, Cayley's identity det = Pf², and bipartiteSkew with its Pfaffian","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"H_A and its commutators, the parity element, the orthogonal change of generators, and the pairing Hamiltonian","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"a91d810fca17279720a57d6f1aa65197dcbd840068dd77275ca2b7898ca30919","roadmap":"QuadraticMajoranaHamiltonians","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93"}-->
# Status: QuadraticMajoranaHamiltonians

This file documents the status of the QuadraticMajoranaHamiltonians roadmap up until `b38e00e` (2026-12-14T05:33:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the Pfaffian, is mostly built: the definition, row expansion, permutation rule and both block forms are proved, while congruence, Cayley's identity and the sublattice matrix `bipartiteSkew` are not. Layer 3 has begun with the fermion operators and their anticommutation relations, but not the quadratic Hamiltonian itself. Layers 2, 4 and 5 (the real normal form, the Jordan–Wigner spectrum and the Kitaev chain) have not begun.

### Named results

- **Row expansion of the Pfaffian** — on `Fin (n + 2)`, the Pfaffian is the alternating sum over the partner `j` of `0` of `A 0 j` times the Pfaffian with rows and columns `0` and `j` removed ([`Matrix.pfaffian_succ_row`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Pfaffian/Basic.html#Matrix.pfaffian_succ_row)), with the same expansion along the least index of any finite linear order ([`Matrix.pfaffian_eq_sum_mul_pfaffian_submatrix`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Pfaffian/Basic.html#Matrix.pfaffian_eq_sum_mul_pfaffian_submatrix)).
- **The permutation rule** — relabelling rows and columns by a permutation `σ` multiplies the Pfaffian by `sign σ`, for matrices skew off the diagonal ([`Matrix.pfaffian_submatrix_perm`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Pfaffian/Basic.html#Matrix.pfaffian_submatrix_perm)).
- **The block forms of the Pfaffian** — in lexicographic block order, the Pfaffian of `[[0, M], [−Mᵀ, 0]]` is `(−1)^(n(n−1)/2) det M` ([`Matrix.pfaffian_fromBlocks_offDiagonal`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Pfaffian/Block.html#Matrix.pfaffian_fromBlocks_offDiagonal)), and a block matrix with vanishing upper-right block has Pfaffian the product of the Pfaffians of its diagonal blocks ([`Matrix.pfaffian_fromBlocks_zero₁₂`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Pfaffian/Block.html#Matrix.pfaffian_fromBlocks_zero₁₂)), which contains the diagonal block form.
- **The canonical anticommutation relations** — the fermion operators built from the Majorana generators satisfy `a_j a_k† + a_k† a_j = δ_jk` ([`TauCeti.TemperleyLieb.annihilation_mul_creation_add_swap`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/EvenClifford/Fermion.html#TauCeti.TemperleyLieb.annihilation_mul_creation_add_swap)) and `a_j a_k + a_k a_j = 0` ([`TauCeti.TemperleyLieb.annihilation_mul_annihilation_add_swap`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/EvenClifford/Fermion.html#TauCeti.TemperleyLieb.annihilation_mul_annihilation_add_swap)).
- **The 4 × 4 Pfaffian** — `A₀₁A₂₃ − A₀₂A₁₃ + A₀₃A₁₂`, the check that the crossing sign agrees with Kitaev's example ([`Matrix.pfaffian_fin_four`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Pfaffian/Basic.html#Matrix.pfaffian_fin_four)).

### Notable definitions and infrastructure

- **The Pfaffian as a matching sum** — defined over any commutative ring for matrices on a finite linear order, reading only entries above the diagonal, so that ring maps, scalars, odd sizes and block matrices are handled without a skewness hypothesis ([`Matrix.pfaffian`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Pfaffian/Basic.html#Matrix.pfaffian)).
- **Crossing number of a matching** — the count of pairs `x < y < D x < D y`, whose parity under removing an arc and comparison with inversions drive the row expansion and the permutation rule ([`Equiv.Perm.matchingCrossings`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/PerfectMatching/Crossings.html#Equiv.Perm.matchingCrossings)).
- **Annihilation and creation operators** — `a_j = (c_{2j} + i c_{2j+1})/2` in the complex Clifford algebra, with its adjoint `a_j†` and the inverse formulas for the generators; this is the language in which the pairing Hamiltonian of §3.4 and the Kitaev chain are written ([`TauCeti.TemperleyLieb.annihilation`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/EvenClifford/Fermion.html#TauCeti.TemperleyLieb.annihilation), [`TauCeti.TemperleyLieb.creation`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/EvenClifford/Fermion.html#TauCeti.TemperleyLieb.creation)).

### Roadmap coverage

Layer 1 is partial: §1.1 is done; of §1.2 only the permutation rule is proved, not congruence `Pf(BABᵀ) = det B · Pf A` or Cayley's identity `det A = (Pf A)²`; of §1.3 both block forms are proved, but `bipartiteSkew` and its Pfaffian are not. Layer 3 is partial: of §3.4 the fermion operators and the anticommutation relations are proved, but not the pairing Hamiltonian or its identification with `H_A`, and nothing of §3.1–3.3 (`H_A`, its commutators, the parity element, the orthogonal change of generators) is in the tree. Layers 2, 4 and 5 are untouched.

## The frontier

- **`pfaffian_bipartiteSkew`** — define `bipartiteSkew M` and prove its Pfaffian is `det M`; the off-diagonal block form and the permutation rule are in place, and what remains is the sign of the permutation sorting indices by sublattice.
- **The quadratic Hamiltonian** — `H_A`, `c(v)`, the commutator `[H_A, c(v)] = i c(A v)` and the Lie homomorphism of §3.1; none of it needs the Pfaffian, and the Majorana anticommutator it reduces to is now available.
- **The pairing Hamiltonian** — `pairingHamiltonian h D` and its equality with `H_{bipartiteSkew(h − D)}`, finishing §3.4 now that the creation and annihilation operators exist; it also needs `bipartiteSkew` and §3.1.
- **Congruence and Cayley's identity** — `Pf(BABᵀ) = det B · Pf A` and `det A = (Pf A)²` for alternating `A`, owned by RandomMatrices §8.5; the roadmap's suggested route via the generic alternating matrix and `pfaffian_map` has its specialisation step available.
- **The real skew normal form** — `exists_isNormalForm` and `IsNormalForm.pfaffian_eq`; the operator statement it starts from, [`TauCeti.exists_orthonormal_apply_eq_smul_of_skew`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/SkewSymmetric/NormalForm.html#TauCeti.exists_orthonormal_apply_eq_smul_of_skew), is in the tree, while the Pfaffian identity also waits on congruence.
