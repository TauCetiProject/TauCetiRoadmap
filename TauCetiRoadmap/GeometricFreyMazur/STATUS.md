<!--tauceti-status:v1 {"roadmap":"GeometricFreyMazur","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"projective frames on X(p), the quotient surface Z(p), CM and singular-bicusp strata, branch locus, cyclic Hecke loci","state":"untouched"},{"id":"Layer 1","remaining":"geometric half of §1.1 (torsion-freeness, X(p) component), compact traces of the witnesses, cusp separation, metric comparison, injectivity radius, cusp coordinates","state":"partial"},{"id":"Layer 2","remaining":"small-height lifts of elliptic and cusp displacements, close-lift counts, lens decomposition, cusp-ball overlap count","state":"partial"},{"id":"Layer 3","remaining":"Hecke-locus interpretation of the lift, centralizer rank bound, Heegner and three-bicusp repulsion, conjugate Hecke loci","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"full SL2 torsion monodromy via the 7D/800 gonality bound, and the no-self-twist lemma","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"7e0251cc6acbe2af1951be4b365ab405c4833ac934b1bae8a42c0f28562a7f58","roadmap":"GeometricFreyMazur","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: GeometricFreyMazur

This file documents the status of the GeometricFreyMazur roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete. The only finished milestone is the subgroup-index bound of Layer 8 (§8.2). The rest is hyperbolic and arithmetic groundwork in Layers 1–3, now including the group theory of cusp filling. The quotient surface Z(p), the multiplicity and gonality-pencil layers, and every headline theorem have not begun.

### Named results

- **The cusped systole of Γ(N)** — every element of Γ(N) has trace congruent to 2 modulo N², so a hyperbolic element moves every point at least 4 log(N/2) ([`CongruenceSubgroup.four_mul_log_div_two_le_dist_smul_of_mem_Gamma`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/Systole.html#CongruenceSubgroup.four_mul_log_div_two_le_dist_smul_of_mem_Gamma)). The element U(N)L(−N) moves i at most 4 log N + log 2 ([`CongruenceSubgroup.exists_mem_Gamma_dist_smul_I_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/Systole.html#CongruenceSubgroup.exists_mem_Gamma_dist_smul_I_le)), but cusp filling kills it.
- **Cusp filling at prime level** — filling the cusp sends the modular group onto Δ(3, 2, p). It kills exactly the normal closure of Tᵖ, which lies in Γ(p), and the quotient by the filled principal subgroup is PSL(2, F_p) ([`TauCeti.ModularGroup.quotientCuspFillingEquivPSL`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/LevelOne/Triangle/Filling.html#TauCeti.ModularGroup.quotientCuspFillingEquivPSL)).
- **Proper subgroups of SL and PSL have index at least p** — this holds over any field of characteristic p ([`Subgroup.le_index_specialLinearGroup`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SpecialLinearGroup/Index.html#Subgroup.le_index_specialLinearGroup)). It is the group-theoretic half of full monodromy.
- **Small primitive lifts of unique projective solutions** — a unique invertible projective solution modulo p of small integral linear equations lifts to a small primitive integral matrix ([`Matrix.exists_primitive_mulVec_vec_eq_zero_of_unique_det_ne_zero`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/ReductionKernel.html#Matrix.exists_primitive_mulVec_vec_eq_zero_of_unique_det_ne_zero)).
- **The height of the cusp vertex** — for p ≥ 6, the fixed point of U(π/p) lies at height p/π + O(1/p) ([`TauCeti.TriangleDeformation.abs_cuspHeight_pi_div_sub_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/LevelOne/Triangle/Deformation.html#TauCeti.TriangleDeformation.abs_cuspHeight_pi_div_sub_le)).

### Notable definitions and infrastructure

- **The filling witnesses** — integral words in S and T that lie in Γ(N) and have trace 2N² + 2, one for N ≡ 1 mod 3 and one for N ≡ 2 mod 3. Each moves i at most 4 log N + 3 log 2 ([`CongruenceSubgroup.fillingWitnessOne`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/Systole.html#CongruenceSubgroup.fillingWitnessOne), [`CongruenceSubgroup.fillingWitnessTwo`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/Systole.html#CongruenceSubgroup.fillingWitnessTwo)). They are built to survive cusp filling, but that is not yet proved.
- **The cusp-filling homomorphism and its universal property** — a representation of the modular group descends through filling exactly when it kills Tᴺ ([`TauCeti.ModularGroup.cuspFilling`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/LevelOne/Triangle/Filling.html#TauCeti.ModularGroup.cuspFilling)). A cofinite realization in PSL(2, ℝ) comes with it, so deck groups can be computed on integral words.
- **The deformed triangle representation** — for p ≥ 6, this is a homomorphism Δ(3, 2, p) → PSL(2, ℝ) through S U(π/p), S and U(π/p)⁻¹. Its images have orders exactly 3, 2 and p, and its matrices converge to the parabolic translations ([`TauCeti.TriangleDeformation.pslRep`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/LevelOne/Triangle/Deformation.html#TauCeti.TriangleDeformation.pslRep)).

### Roadmap coverage

**Layer 8 is partial.** §8.2 is done. Full SL₂ monodromy (§8.3) and the no-self-twist lemma (§8.4) are not.

**Layer 1 is partial.**
- Done: the group-theoretic half of §1.1 (filling, its kernel, the PSL(2, F_p) deck quotient and hyperbolicity for p > 6); the matrices, orders, fixed points and limits of §1.2; and the cusped estimates behind §§1.3–1.4.
- Not yet done: the geometric half of §1.1 (torsion-freeness of the filled principal subgroup and identification of its quotient with a component of X(p)); the compact traces of the witnesses (§1.3), and with them the filling condition of §1.4; and §§1.5–1.8 (cusp separation, metric comparison, compact injectivity radius and cusp coordinates).

**Layers 2 and 3 are partial.** Layer 2 has only the height conventions of §2.1. Layer 3 has only the linear-algebra core of §3.1.

**Layers 0, 4, 5, 6, 7, 9 and 10 are untouched.**

## The frontier

- **Compact hyperbolicity of the filling witnesses (§1.3)** — the goal is to show that the two witness words, under the deformed representation, have absolute trace (27/(4π²))p² + O(p). That makes them nontrivial in the filled group. Both the deformed representation and cusp filling are now in place. What remains before the trace computation applies is matching that representation with the cofinite realization of filling.
- **The geometric half of compact uniformization (§1.1)** — two things remain. The first is to show that the filled principal subgroup acts without torsion. The second is to identify its quotient with a selected component of X(p). This rests on FuchsianOrbifolds and ModularCurvesPartII.
- **The no-self-twist lemma (§8.4)** — show that a surjection onto SL₂(F_p) has no nontrivial scalar character with an invertible intertwiner. This is pure group theory, with no prerequisite outside it.
- **Small-height lifts of short displacements (§2.2)** — the converse of the displacement bound. It needs the metric comparison (§1.6) and the compact injectivity radius (§1.7) first.
- **Full linear monodromy (§8.3) and the quotient surface (Layer 0)** — §8.3 needs the 7D/800 modular gonality bound from CanonicalModelsAndGonality. Layer 0 needs the projective level curve X(p) and its cyclic Hecke correspondences from ModularCurvesPartII.
