<!--tauceti-status:v1 {"roadmap":"PotentialAutomorphyDworkMotivesPartII","to_sha":"de90b9f049eeed48e9df3e674da3180b10db207b","ts":"2026-12-10T01:28:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.1 inverses and pseudo-reflection base change; §§0.5–0.12: unitary groups, Hermitian forms, normal subgroups, transvection-group classification","state":"partial"},{"id":"Layer 1","remaining":"§1.1 auxiliary moduli, §1.2 the pencil, §1.3 symmetry groups and characters, §1.6 the quotient family","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"6cf9126d6c8f36cf8f0523b1c21593691809ef3d5f2423e21ea6bd04a93fa403","roadmap":"PotentialAutomorphyDworkMotivesPartII","to_sha":"de90b9f049eeed48e9df3e674da3180b10db207b"}-->
# Status: PotentialAutomorphyDworkMotivesPartII

This file documents the status of the PotentialAutomorphyDworkMotivesPartII roadmap up until `de90b9f` (2026-12-10T01:28:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done from §0.2 through §0.4: Levelt's rigidity and irreducibility theorems now hold in this roadmap's ordering of the triple. §0.1 is nearly done. The finite-group inputs in §§0.5–0.12 have not started. Layer 1 is partial. Its combinatorics are in: exponent data, index sets and their stabilisers. Its geometry is not: the pencil, its symmetry groups and the quotient family. Layers 2–9 are untouched.

### Named results

- **Levelt's rigidity theorem.** Take pairs `(h₀, h∞)` of invertible matrices in which `h₀⁻¹h∞⁻¹ − 1` has rank at most one. If two such pairs share the characteristic polynomials of `h∞` and of `h₀⁻¹`, and those polynomials are coprime, the pairs are simultaneously conjugate ([`Matrix.GeneralLinearGroup.exists_conj_eq_of_isCoprime_charpoly_of_rank_sub_one_le_one`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/Levelt.html#Matrix.GeneralLinearGroup.exists_conj_eq_of_isCoprime_charpoly_of_rank_sub_one_le_one)). Every such pair is conjugate to a pair of companion matrices ([`Matrix.GeneralLinearGroup.exists_conj_eq_companion_of_isCoprime_of_rank_sub_one_le_one`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/Levelt.html#Matrix.GeneralLinearGroup.exists_conj_eq_companion_of_isCoprime_of_rank_sub_one_le_one)). This is §0.3.
- **Levelt's irreducibility theorem for hypergeometric groups.** Under the same hypotheses, `h₀` and `h∞` generate an absolutely irreducible subgroup of `GL_n(K)` ([`Matrix.GeneralLinearGroup.isAbsolutelyIrreducible_ofGL_closure_of_isCoprime_charpoly_of_rank_sub_one_le_one`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Irreducible/Absolute/Hypergeometric.html#Matrix.GeneralLinearGroup.isAbsolutelyIrreducible_ofGL_closure_of_isCoprime_charpoly_of_rank_sub_one_le_one)). This is §0.4, and it is the irreducibility input to §5.1 (TauCeti#54560).
- **Stabilisers of the Dwork index sets.** For odd `N > 3n + 30` and `n > 2`, only `α = 1` multiplies Qian's index set into itself ([`TauCeti.Dwork.eq_one_of_forall_mul_mem_qianIndexSet`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Dwork/IndexSetStabilizer.html#TauCeti.Dwork.eq_one_of_forall_mul_mem_qianIndexSet)), and no reflection preserves it. A unit stabilising the self-dual index set is `±1` ([`TauCeti.Dwork.eq_one_or_eq_neg_one_of_forall_mul_mem_selfDualIndexSet`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Dwork/IndexSetStabilizer.html#TauCeti.Dwork.eq_one_or_eq_neg_one_of_forall_mul_mem_selfDualIndexSet)). This is §1.5, with a weaker bound on `N` than the README's `N > 100n + 100`.
- **Companion matrices differ by a rank-one map.** Let `p` and `q` be distinct monic polynomials of equal degree over a domain, with `p(0)` a unit. Then `C(q)C(p)⁻¹ − 1` has rank exactly one ([`Polynomial.rank_reindex_companion_mul_inv_companion_sub_one_eq_one`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Charpoly/Companion.html#Polynomial.rank_reindex_companion_mul_inv_companion_sub_one_eq_one)). This is §0.2.
- **Characteristic polynomial of a pseudo-reflection.** A pseudo-reflection `g` has characteristic polynomial `(X − 1)^{n−1}(X − det g)` ([`LinearEquiv.charpoly_of_mem_dilatransvections`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Transvection.html#LinearEquiv.charpoly_of_mem_dilatransvections)). Among pseudo-reflections, the transvections are exactly those of determinant one ([`LinearEquiv.mem_transvections_iff_det_eq_one`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Transvection.html#LinearEquiv.mem_transvections_iff_det_eq_one)).

### Notable definitions and infrastructure

- **Zero-shaped exponent data and their index sets.** A zero-shaped datum is a vector in `(ℤ/Nℤ)^N` with sum zero in which `0` occurs `n + 1` times and every other residue at most once ([`TauCeti.Dwork.ZeroShapedDatum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Dwork/ExponentDatum.html#TauCeti.Dwork.ZeroShapedDatum)). Its index set `B(a)` ([`TauCeti.Dwork.indexSet`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Dwork/ExponentDatum.html#TauCeti.Dwork.indexSet)) has `n` elements and sums to zero for odd `N`. Layer 3 (§3.1) and the `SL_n` argument of §5.1 both use the vanishing of this sum.
- **Qian's and the self-dual data.** Both families are explicit exponent vectors, and each is proved to have the expected index set ([`TauCeti.Dwork.qianIndexSet`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Dwork/ExponentDatum.html#TauCeti.Dwork.qianIndexSet), [`TauCeti.Dwork.selfDualIndexSet`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Dwork/ExponentDatum.html#TauCeti.Dwork.selfDualIndexSet)). These are the two families every later layer specialises to.
- **Displacement of a transvection.** For `g = transvection f v`, the map `g − 1` satisfies `(g − 1)² = f(v)(g − 1)` ([`LinearMap.transvection.sub_one_sq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Transvection.html#LinearMap.transvection.sub_one_sq)). Most of §0.1 reduces to this identity.

### Roadmap coverage

**Layer 0** is partial. §§0.2–0.4 are done. §0.1 is done except for two clauses: inverses of pseudo-reflections and transvections, and extension of scalars for general pseudo-reflections. §§0.5–0.12 have not started: finite unitary groups, Hermitian forms, conjugate self-dual representations, normal subgroups, cross-characteristic comparison, the transvection classification and the Goursat-type lemma.

**Layer 1** is partial. §1.5 is done. §1.4 is done except for the parts that need §1.3: the character `χ_a`, and the equivalence of data up to permutation and constant shift. §§1.1–1.3 and §1.6 have not started.

**Layers 2–9** are untouched.

## The frontier

- **The rest of §0.1.** Inverses of pseudo-reflections and transvections are again pseudo-reflections and transvections, and pseudo-reflections stay pseudo-reflections after extension of scalars. This is short and has no prerequisites.
- **Auxiliary moduli (§1.1).** This is the existence of an odd `N` with prescribed divisibility of the order of `l` and with `−1` not a power of `l`. It is pure elementary number theory and can start now.
- **The pencil and its symmetry groups (§§1.2–1.3).** This means the hypersurface family over `T₀`, the groups `H₀ ⊂ H`, the characters `χ_a` and the projectors `e_χ`. The projector's idempotence comes from ModularityAndLanglandsExtensions §2.9.
- **Finite unitary groups and Hermitian forms (§§0.5–0.8).** This covers `GU_n` with its multiplier, uniqueness of Hermitian forms over finite fields, and the argument that conjugate self-dual representations are unitary.
- **Transvection-generated groups (§0.11), then §5.1.** §5.1 shows that Qian's residual hypergeometric group is `SL_n`. It also needs §§0.4 and 1.5, which are now done, so §0.11 and §0.9 are what remain before it. §0.11 is the heaviest item in Layer 0: it needs the Kantor-style reduction in rank at least three and Dickson's classification in rank two.
