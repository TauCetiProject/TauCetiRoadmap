<!--tauceti-status:v1 {"roadmap":"PotentialAutomorphyDworkMotivesPartII","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.1 inverses and pseudo-reflection base change; GU_n (§0.5); §0.8; normal subgroups (§0.9); §§0.10–0.11; §§0.6–0.7 in the roadmap's matrix form","state":"partial"},{"id":"Layer 1","remaining":"§1.2 the pencil, §1.3 symmetry groups and characters (and the §1.4 parts needing them), §1.6 the quotient family","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"cf743c5ea00e9efec86197ccfc4f1b82fe7d1c751136ba5fd802e476255b1ed8","roadmap":"PotentialAutomorphyDworkMotivesPartII","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: PotentialAutomorphyDworkMotivesPartII

This file documents the status of the PotentialAutomorphyDworkMotivesPartII roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 has its linear-algebra core: Levelt's rigidity and irreducibility theorems, the companion-matrix computation and almost all of the pseudo-reflection API. It now also has the Goursat-type product lemma. The finite unitary and transvection-group theory of §§0.5–0.11 is not yet stated in the roadmap's form, although the wider library already supplies some of its inputs. Layer 1 has all of its arithmetic and combinatorics but none of its geometry. Layers 2–9 are untouched.

### Named results

- **Levelt's rigidity theorem.** Consider pairs `(h₀, h∞)` of invertible matrices for which `h₀⁻¹h∞⁻¹ − 1` has rank at most one. Two such pairs are simultaneously conjugate when they share the characteristic polynomials of `h∞` and `h₀⁻¹` and those polynomials are coprime ([`Matrix.GeneralLinearGroup.exists_conj_eq_of_isCoprime_charpoly_of_rank_sub_one_le_one`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/Levelt.html#Matrix.GeneralLinearGroup.exists_conj_eq_of_isCoprime_charpoly_of_rank_sub_one_le_one)). Each pair is also conjugate to a companion pair (§0.3).
- **Levelt's irreducibility theorem for hypergeometric groups.** Under the same hypotheses, `h₀` and `h∞` generate an absolutely irreducible subgroup of `GL_n(K)` ([`Matrix.GeneralLinearGroup.isAbsolutelyIrreducible_ofGL_closure_of_isCoprime_charpoly_of_rank_sub_one_le_one`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Irreducible/Absolute/Hypergeometric.html#Matrix.GeneralLinearGroup.isAbsolutelyIrreducible_ofGL_closure_of_isCoprime_charpoly_of_rank_sub_one_le_one)). This is §0.4.
- **The Goursat-type product lemma.** Let a subgroup of a product of two finite groups surject onto both factors. It is the whole product if some composition factor occurs in every nontrivial quotient of one factor and not in the other ([`Subgroup.eq_top_of_mem_compositionFactors_quotient_left`](https://taucetiproject.org/docs/TauCeti/GroupTheory/CompositionSeries/Goursat.html#Subgroup.eq_top_of_mem_compositionFactors_quotient_left), with a mirror version). This is §0.12, used in §5.10.
- **Auxiliary moduli with prescribed order of `l`.** For `l ≥ 2`, `s, m ≠ 0` and any bound, there is an odd `N` above the bound and prime to `l·m` such that `s` divides the order of `l` modulo `N` and no power of `l` is `−1` modulo `N` ([`TauCeti.exists_odd_coprime_dvd_orderOf_natCast_and_pow_ne_neg_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/PrimitivePrimeDivisors/PrescribedOrder.html#TauCeti.exists_odd_coprime_dvd_orderOf_natCast_and_pow_ne_neg_one)). This is §1.1.
- **Stabilisers of the Dwork index sets.** For odd `N > 3n + 30` and `n > 2`, only `α = 1` multiplies Qian's index set into itself ([`TauCeti.Dwork.eq_one_of_forall_mul_mem_qianIndexSet`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Dwork/IndexSetStabilizer.html#TauCeti.Dwork.eq_one_of_forall_mul_mem_qianIndexSet)). Only `±1` multiplies the self-dual index set into itself ([`TauCeti.Dwork.eq_one_or_eq_neg_one_of_forall_mul_mem_selfDualIndexSet`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Dwork/IndexSetStabilizer.html#TauCeti.Dwork.eq_one_or_eq_neg_one_of_forall_mul_mem_selfDualIndexSet)). This is §1.5.

### Notable definitions and infrastructure

- **Zero-shaped exponent data and the two families.** A zero-shaped datum ([`TauCeti.Dwork.ZeroShapedDatum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Dwork/ExponentDatum.html#TauCeti.Dwork.ZeroShapedDatum)) has an index set of size `n` whose elements sum to zero. Qian's family and the self-dual family both have their index sets computed ([`TauCeti.Dwork.qianIndexSet`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Dwork/ExponentDatum.html#TauCeti.Dwork.qianIndexSet)).
- **Pseudo-reflections and transvections.** A pseudo-reflection has characteristic polynomial `(X − 1)^{n−1}(X − det g)` ([`LinearEquiv.charpoly_of_mem_dilatransvections`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Transvection.html#LinearEquiv.charpoly_of_mem_dilatransvections)), and it is a transvection exactly when its determinant is one.
- **Hermitian spaces over finite fields.** From outside the roadmap: every hermitian space over a finite field with a nontrivial involution has an orthonormal basis ([`TauCeti.SignedHermitianSpace.exists_basis_form_eq_ite_of_finite`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SesquilinearForm/SignedHermitianSpace/FiniteField.html#TauCeti.SignedHermitianSpace.exists_basis_form_eq_ite_of_finite)), and any such space is isometric to the standard one. This is the core of §0.7.

### Roadmap coverage

**Layer 0** is partial. §§0.2–0.4 and §0.12 are done. §0.1 is done except for inverses of pseudo-reflections and transvections, and extension of scalars for general pseudo-reflections. §0.7 is available in substance through the signed-hermitian-space classification above. Several pieces needed for §0.9 already exist: the finite special unitary groups are perfect, and projective special unitary groups are simple ([`Matrix.isSimpleGroup_quotient_center_specialIsometryGroup`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SpecialLinearGroup/Isometry/Simple.html#Matrix.isSimpleGroup_quotient_center_specialIsometryGroup)). Three groups of results have not been found anywhere in the index:
- `GU_n` with its multiplier (§0.5), and the similitude multipliers of §0.6;
- the unitarity of conjugate self-dual representations (§0.8) and the normal-subgroup statements of §0.9;
- the cross-characteristic comparison (§0.10) and the transvection classification (§0.11).

**Layer 1** is partial. §§1.1 and 1.5 are done. §1.4 is done except for the character `χ_a` and the equivalence of data up to permutation and shift. §§1.2, 1.3 and 1.6 have not started. **Layers 2–9** are untouched.

## The frontier

- **The rest of §0.1.** Inverses of pseudo-reflections and transvections remain, along with extension of scalars for pseudo-reflections. Short, with no prerequisites.
- **The pencil and its symmetry groups (§§1.2–1.3).** This means the hypersurface family over `T₀`, the groups `H₀ ⊂ H`, the characters `χ_a` and the projectors `e_χ`. The rest of §1.4, §1.6 and every later layer wait on it.
- **Finite unitary groups (§§0.5–0.8).** What remains is the matrix group `GU_n(ℓ)` with its multiplier and the translation of the existing hermitian-space classification into §0.7's form. Then §0.8.
- **Normal subgroups and cross-characteristic comparison (§§0.9–0.10).** The perfectness and simplicity inputs exist; the "every proper normal subgroup is central" statements and Artin's order comparison do not. With §0.12 they complete the group theory of §5.10.
- **Transvection-generated groups (§0.11), then §5.1.** §0.11 is the heaviest item in Layer 0: it needs Kantor's reduction in rank at least three and Dickson's classification in rank two. §5.1 also needs §§0.4, 1.1 and 1.5, which are done, and §0.9.
