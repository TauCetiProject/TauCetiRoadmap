<!--tauceti-status:v1 {"roadmap":"GeometricFreyMazur","to_sha":"c564c6809e20ce0e993ffd41f1f2b6197a11b1ac","ts":"2026-12-27T03:40:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"projective frames on X(p), the quotient surface Z(p), CM and singular-bicusp strata, branch locus, cyclic Hecke loci","state":"untouched"},{"id":"Layer 1","remaining":"geometric half of §1.1, compact geodesic lengths of the witnesses, the assembled §1.4 systole, cusp separation, metric comparison, injectivity radius, cusp coordinates","state":"partial"},{"id":"Layer 2","remaining":"small-height lifts of elliptic and cusp displacements, close-lift counts, lens decomposition, cusp-ball overlap count","state":"partial"},{"id":"Layer 3","remaining":"Hecke-locus interpretation of the lift, centralizer rank bound, Heegner and three-bicusp repulsion, conjugate Hecke loci","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"full SL2 torsion monodromy (§8.3) via the 7D/800 modular gonality bound","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"7e0251cc6acbe2af1951be4b365ab405c4833ac934b1bae8a42c0f28562a7f58","roadmap":"GeometricFreyMazur","to_sha":"c564c6809e20ce0e993ffd41f1f2b6197a11b1ac"}-->
# Status: GeometricFreyMazur

This file documents the status of the GeometricFreyMazur roadmap up until `c564c68` (2026-12-27T03:40:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete. Layer 8 is the closest: it has the subgroup-index bound (§8.2) and the no-self-twist lemma (§8.4), and lacks only full SL₂ monodromy (§8.3). Layer 1 has the group theory of cusp filling and the proof that the filling witnesses survive it, but not the geometry of the compact curve. Layers 2 and 3 have only their first conventions and linear algebra. The quotient surface Z(p), the multiplicity and gonality-pencil layers, and every headline theorem have not begun.

### Named results

- **The cusped systole of Γ(N)** — every element of Γ(N) has trace congruent to 2 modulo N², so a hyperbolic element moves every point at least 4 log(N/2) ([`CongruenceSubgroup.four_mul_log_div_two_le_dist_smul_of_mem_Gamma`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/Systole.html#CongruenceSubgroup.four_mul_log_div_two_le_dist_smul_of_mem_Gamma)).
- **Cusp filling at prime level** — filling the cusp maps the modular group onto Δ(3, 2, p) and kills exactly the normal closure of Tᵖ, which lies in Γ(p). The quotient by the filled principal subgroup is PSL(2, F_p) ([`TauCeti.ModularGroup.quotientCuspFillingEquivPSL`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/LevelOne/Triangle/Filling.html#TauCeti.ModularGroup.quotientCuspFillingEquivPSL)).
- **The filling witnesses survive cusp filling** — the integral words of trace 2N² + 2 in Γ(N), at levels N ≡ 1, 2 mod 3, have deformed compact trace (27/(4π²))N² + O(N), so for large N their images in Δ(3, 2, N) are hyperbolic and nontrivial ([`TauCeti.ModularGroup.eventually_cuspFilling_fillingWitnessOne_ne_one`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/LevelOne/Triangle/Witness.html#TauCeti.ModularGroup.eventually_cuspFilling_fillingWitnessOne_ne_one)).
- **Proper subgroups of SL and PSL have index at least p** — over any field of characteristic p, the group-theoretic half of full monodromy ([`Subgroup.le_index_specialLinearGroup`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SpecialLinearGroup/Index.html#Subgroup.le_index_specialLinearGroup)).
- **No scalar self-twist of a full-image representation** — if a representation maps onto SL(ι, F) and a nonzero matrix intertwines it with its twist by a scalar character, the character is trivial. It holds in every rank and over every field ([`Matrix.SpecialLinearGroup.eq_one_of_mul_eq_smul_mul`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SpecialLinearGroup/SelfTwist.html#Matrix.SpecialLinearGroup.eq_one_of_mul_eq_smul_mul)).

### Notable definitions and infrastructure

- **The deformed triangle representation** — for p ≥ 6 it is a homomorphism Δ(3, 2, p) → PSL(2, ℝ) through S U(π/p), S and U(π/p)⁻¹. Its images have orders exactly 3, 2 and p, and its matrices converge to the parabolic translations. It lets an integral word be shown to survive filling by one real trace ([`TauCeti.TriangleDeformation.pslRep`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/LevelOne/Triangle/Deformation.html#TauCeti.TriangleDeformation.pslRep)).
- **The cusp-filling homomorphism and its universal property** — a representation of the modular group descends through filling exactly when it kills Tᴺ. Filling comes with a cofinite realization in PSL(2, ℝ) ([`TauCeti.ModularGroup.cuspFilling`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/LevelOne/Triangle/Filling.html#TauCeti.ModularGroup.cuspFilling)).
- **Small primitive lifts of unique projective solutions** — a unique invertible projective solution modulo p of small integral linear equations lifts to a small primitive integral matrix. This is the linear-algebra core of Hecke reconstruction in Layer 3 ([`Matrix.exists_primitive_mulVec_vec_eq_zero_of_unique_det_ne_zero`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/ReductionKernel.html#Matrix.exists_primitive_mulVec_vec_eq_zero_of_unique_det_ne_zero)).

### Roadmap coverage

**Layer 8 is partial.** §8.2 and §8.4 are done, and full SL₂ monodromy (§8.3) is not. **Layer 1 is partial.** Done so far:
- the group-theoretic half of §1.1;
- the matrices, orders, fixed points and limits of §1.2;
- in §1.3, the compact traces of the witnesses and their nontriviality after filling;
- the cusped estimates that §1.4 needs.

Still open in Layer 1:
- the geometric half of §1.1, namely torsion-freeness and the identification with a component of X(p);
- the compact geodesic lengths of the witnesses;
- the assembled systole with the filling condition (§1.4);
- §§1.5–1.8.

**Layers 2 and 3 are partial.** Layer 2 has only the height conventions of §2.1, and Layer 3 only the linear-algebra core of §3.1. **Layers 0, 4, 5, 6, 7, 9 and 10 are untouched.**

## The frontier

- **The cusped systole with the filling condition (§1.4)** — every ingredient is in place: the lower bound 4 log(N/2), the witnesses' displacement bound 4 log N + 3 log 2, and their survival under filling. What remains is to state ρ_Y = 2 log p + O(1) for loops that stay nontrivial in the filled group, and to convert the compact trace into the compact length 4 log p + O(1) via 2 arcosh(|tr|/2). To phrase it for loops on X(p) itself, the geometric half of §1.1 is needed first.
- **The geometric half of compact uniformization (§1.1)** — show that the filled principal subgroup acts without torsion, and identify its quotient with a selected component of X(p). It rests on FuchsianOrbifolds and ModularCurvesPartII.
- **Small-height lifts of short displacements (§2.2)** — the converse of the displacement bound; it needs §1.6 and §1.7 first.
- **Full linear monodromy (§8.3)** — with §8.2 and §8.4 done, this is all that remains of Layer 8. It needs the 7D/800 modular gonality bound from CanonicalModelsAndGonality.
- **The quotient surface (Layer 0)** — needs X(p) and its cyclic Hecke correspondences from ModularCurvesPartII.
