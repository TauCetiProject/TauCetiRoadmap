<!--tauceti-status:v1 {"roadmap":"ElementarySubgroupsOfChevalleyGroups","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e","ts":"2026-12-22T14:26:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"centre ⊆ C(R, I); type-A Eₙ(R, I), Cₙ(R, I), LDU and signed permutations; the isotropic E_P(R) of 0.6","state":"partial"},{"id":"Layer 1","remaining":"G(A, I) ⊆ Ω(A) for I ⊆ Jac(A), radical lifting (1.2) and descent of generation (1.3)","state":"partial"},{"id":"Layer 2","remaining":"G(R) = E(R)T(R) for semilocal R, Gauss decomposition, general isogeny cokernels, [G(R), G(R)] = E(R), SLₙ named forms","state":"partial"},{"id":"Layer 3","remaining":"Cohn's matrix, generation over polynomial rings, and the SLₙ named form of Euclidean generation","state":"partial"},{"id":"Layer 4","remaining":"4.1 power-series and jet generation, and the jet form of the PGL₂ criterion","state":"partial"},{"id":"Layer 5","remaining":"the Iwahori subgroup for general G, the affine Weyl element w_λ (5.2) and the generation theorems of 5.3","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"4c7701a141e24f81e7548c8ece1c5c7f478240068486eecd84fdcb6ffb50226e","roadmap":"ElementarySubgroupsOfChevalleyGroups","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e"}-->
# Status: ElementarySubgroupsOfChevalleyGroups

This file documents the status of the ElementarySubgroupsOfChevalleyGroups roadmap up until `205ff03` (2026-12-22T14:26:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0's calculus for Chevalley data is close to complete, and the type-A matrix layer has its named elementary subgroup. Layers 1, 2, 4 and 5 are partial: the big-cell half of Jacobson-radical descent, the PGLₙ cokernel, the power-series PGL₂ criterion and the SL₂ Iwahori subgroup are done. Normality, the sandwich classification and the jet-group layer have not begun.

### Named results

- **The congruence points of the big cell** — over every commutative ring, Ω(A) ∩ G(A, I) = U⁻(I) T(A, I) U⁺(I) for every Chevalley datum. This is the first half of Abe–Suzuki's Proposition 2.3 ([`range_bigCellMul_inter_congruenceSubgroup`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Chevalley/BigCell/Congruence.html#TauCeti.DynkinType.ChevalleyDatum.range_bigCellMul_inter_congruenceSubgroup)).
- **The relative torus is elementary** — for a full weight lattice, as for G_sc, T(A, I) ⊆ E(A, I). Combined with the previous result this gives G(A, I) = E(A, I) whenever G(A, I) lies in the big cell ([`range_torusPoints_inf_congruenceSubgroup_le_relativeElementarySubgroup`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Chevalley/Congruence.html#TauCeti.DynkinType.ChevalleyDatum.range_torusPoints_inf_congruenceSubgroup_le_relativeElementarySubgroup), [`congruenceSubgroup_eq_relativeElementarySubgroup_of_subset_range_bigCellMul`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Chevalley/BigCell/Congruence.html#TauCeti.DynkinType.ChevalleyDatum.congruenceSubgroup_eq_relativeElementarySubgroup_of_subset_range_bigCellMul)).
- **The Iwahori factorization for SL₂** — over every ring R, each element of the Iwahori subgroup of SL₂(R⟦u⟧) is uniquely x₁₀(c) h(a) x₀₁(b) with u ∣ c. The subgroup is [generated](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SpecialLinearGroup/Iwahori.html#TauCeti.SL2Iwahori_eq_closure) by T(R), x₀₁(R⟦u⟧) and x₁₀(uR⟦u⟧) ([`SL2Iwahori.existsUnique_transvection_mul_diag2nUnit_mul_transvection_eq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SpecialLinearGroup/Iwahori.html#TauCeti.SL2Iwahori.existsUnique_transvection_mul_diag2nUnit_mul_transvection_eq)).
- **Root subgroups and PGL₂ over power series** — over a field k, projective transvections generate PGL₂(k⟦u⟧) exactly when every unit of k is a square and the characteristic is not two ([`closure_toPGL_transvection_powerSeries_eq_top_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/ProjGenLinGroup/PowerSeries.html#Matrix.ProjGenLinGroup.closure_toPGL_transvection_powerSeries_eq_top_iff)).
- **Perfectness of elementary Chevalley groups** — in rank at least two, E(R) is perfect over every commutative ring, with a condition for B₂ and G₂ ([`isPerfect_elementarySubgroup_of_two_le_rank`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Chevalley/Commutator/Perfect.html#TauCeti.DynkinType.ChevalleyDatum.isPerfect_elementarySubgroup_of_two_le_rank)).

### Notable definitions and infrastructure

- The [relative elementary subgroup](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Chevalley/Congruence.html#TauCeti.DynkinType.ChevalleyDatum.relativeElementarySubgroup) E(A, I) sits between the [principal](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Chevalley/Congruence.html#TauCeti.DynkinType.ChevalleyDatum.congruenceSubgroup) and [full](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Chevalley/Congruence.html#TauCeti.DynkinType.ChevalleyDatum.fullCongruenceSubgroup) congruence subgroups. It is generated by E(A)-conjugates of the simple root elements. These are the two ends of every later sandwich statement.
- The named [Eₙ(R) ⊆ SLₙ(R)](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SpecialLinearGroup/Elementary.html#Matrix.SpecialLinearGroup.elementary) comes with the criterion [Eₙ(R) = SLₙ(R) iff the GLₙ elementary subgroup is the determinant kernel](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SpecialLinearGroup/Elementary.html#Matrix.SpecialLinearGroup.elementary_eq_top_iff). This turns the GLₙ-form theorems of AlgebraicKTheory into the roadmap's SLₙ statements.
- The [SL → PGL cokernel](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/ProjGenLinGroup/Determinant.html#Matrix.ProjGenLinGroup.quotientRangeToPGLEquiv) is identified with Rˣ/(Rˣ)ⁿ through the determinant, over every R. This is 2.3's PGLₙ criterion.

### Roadmap coverage

- **Layer 0 is partial.** For Chevalley data, everything in 0.1 except the inclusion of the centre in C(R, I) is in place, including T(R, I) ⊆ E(R, I). In type A, 0.2 is essentially done and 0.3 is partly done (Weyl words, two-coordinate torus elements, the SL₂ big cell). Still missing are the relative Eₙ(R, I), the GLₙ full congruence subgroup Cₙ(R, I), the n × n LDU factorization, signed permutation matrices and the isotropic E_P(R) of 0.6.
- **Layer 1 is partial.** The big-cell intersection is done. G(A, I) ⊆ Ω(A) for I ⊆ Jac(A), radical lifting (1.2) and descent (1.3) are not.
- **Layer 2 is partial.** It has perfectness, the PGLₙ cokernel and GLₙ-form semilocal generation. G(R) = E(R)T(R), the Gauss decomposition, the general isogeny cokernels and [G(R), G(R)] = E(R) are missing.
- **Layer 3 is partial.** It has only Euclidean generation in GLₙ form; Cohn's matrix and polynomial rings are absent.
- **Layer 4 is partial.** The PGL₂(k⟦u⟧) criterion is in place; 4.1 is not.
- **Layer 5 is partial.** Only the SL₂ instance of 5.1 exists.
- **Layers 6 and 7 are untouched.**

## The frontier

- **Jacobson-radical descent.** Prove G(A, I) ⊆ Ω(A) when I ⊆ Jac(A), the unit-minor description of the big cell being available. The conditional theorem then gives G_sc(A, I) = E(A, I) at once, and 1.2–1.3 follow.
- **Type-A relative and congruence groups.** Define Eₙ(R, I) and Cₙ(R, I), prove the LDU factorization, and state the local, semilocal and Euclidean results Eₙ(R) = SLₙ(R) by transfer from their GLₙ forms.
- **Semilocal generation for Chevalley groups.** G(R) = E(R)T(R), the Gauss decomposition and the isogeny cokernels all wait on descent; so does [G(R), G(R)] = E(R).
- **Affine Weyl element and jets.** The element w_λ normalizing the SL₂ Iwahori subgroup (5.2), the generation statements of 5.3, the jet form of 4.2 over k[u]/(uᴺ), and the Iwahori factorization beyond SL₂ are all open.
- **Normality (Layer 6).** Suslin's lemma and the normality of E(R) and E(R, I) in G(R) have not started.
