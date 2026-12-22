<!--tauceti-status:v1 {"roadmap":"Varifolds","to_sha":"1bdd5e16ef6a897e8ad9b7de873fcd610f6d9515","ts":"2026-12-22T04:43:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the comparison with GeometricCurrents G6's Grassmann bundle (1.2)","state":"partial"},{"id":"Layer 2","remaining":"the rectifiability criterion and its converse, rectifiable and integral varifolds with the v(Γ, θ) laws, and the varifold of a C¹ submanifold","state":"partial"},{"id":"Layer 3","remaining":"push-forward with the Jacobian, the immersion varifold, normal-coordinate blow-ups on M and tangent spaces with multiplicity","state":"partial"},{"id":"Layer 4","remaining":"derivative of mass along flows, locally bounded first variation and 4.4 on M, isometry and dilation laws and checks of 4.4, and 4.5","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"the sharp-ball identity and stationary density formula, Riemannian monotonicity, density semicontinuity and lower bound, volume growth, Gaussian area, constancy, convex hull","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"regular and singular sets, isometry invariance, the rest of the G6 comparison (first variation, densities, tangent cones) and the acceptance statements","state":"partial"}],"readme_sha":"32eb616a9571e094c23a5d8ddd1cb780c50ca57d097883758ac637005f48764b","roadmap":"Varifolds","to_sha":"1bdd5e16ef6a897e8ad9b7de873fcd610f6d9515"}-->
# Status: Varifolds

This file documents the status of the Varifolds roadmap up until `1bdd5e1` (2026-12-22T04:43:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Varifolds and convergence exist in Euclidean space and on the Grassmann bundle of a Riemannian manifold, which also has a first variation. In Euclidean space the theory reaches the Riesz decomposition, the monotonicity inequality and the existence of densities. Rectifiable varifolds, push-forward, the Riemannian decomposition and monotonicity, and everything from Allard's rectifiability theorem onward have not been built.

### Named results

- **The Euclidean monotonicity formula** — if ‖δV‖(B_t(x)) ≤ Λ‖V‖(B_t(x)) on balls inside W, then ρ ↦ e^{Λρ}ρ^{−k}‖V‖(B_ρ(x)) is non-decreasing. For stationary V the plain ratio is monotone (Simon 40.2; [`Euclidean.monotoneOn_exp_mul_densityRatio`](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/Varifold/Density.html#Euclidean.monotoneOn_exp_mul_densityRatio)).
- **Existence of the density** — under the same ratio bound, Θᵏ(‖V‖, x) exists and is finite., so a stationary varifold has a finite density at every point (Simon 40.5; [`Euclidean.hasDensity_upperDensity`](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/Varifold/Density.html#Euclidean.hasDensity_upperDensity)).
- **The Riesz decomposition of the first variation** — in Euclidean space, a varifold of locally bounded first variation satisfies δV(X) = −∫ ⟨H_V, X⟩ d‖V‖ + ∫ ⟨η, X⟩ dσ_V. The parts are unique, and V is stationary exactly when both vanish (Simon 39.4; [`Euclidean.firstVariation_eq_neg_integral_add_integral`](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/Varifold/FirstVariation/MeanCurvature.html#Euclidean.firstVariation_eq_neg_integral_add_integral)).
- **Lower semicontinuity of the total first variation** — if V_j → V, then ‖δV‖(U) ≤ lim inf ‖δV_j‖(U), so limits of stationary varifolds are stationary (Simon 40.7(1); [`Euclidean.firstVariationMass_le_liminf`](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/Varifold/Stationary.html#Euclidean.firstVariationMass_le_liminf)).
- **The Riesz representation theorem for sections of a Riemannian vector bundle** — a locally bounded functional on compactly supported continuous sections is integration of ⟨η, X⟩ against a unique Radon measure, with η a unit section (item 4.2 on a manifold; [`TauCeti.exists_apply_eq_integral_inner_section`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/RieszMarkovKakutani/Section.html#TauCeti.exists_apply_eq_integral_inner_section)).

### Notable definitions and infrastructure

- **The generalised mean curvature and boundary measure** H_V and σ_V. They are the parts of ‖δV‖ absolutely continuous and singular to ‖V‖, and stationarity is stated through them ([`Euclidean.generalizedMeanCurvature`](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/Varifold/FirstVariation/MeanCurvature.html#Euclidean.generalizedMeanCurvature), [`Euclidean.generalizedBoundaryMeasure`](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/Varifold/FirstVariation/MeanCurvature.html#Euclidean.generalizedBoundaryMeasure)).
- **The weighted monotonicity identity** — the derivative in ρ of ρ^{−k} ∫ φ(|y − x|/ρ) h d‖V‖, written through the normal part of y − x and the first variation of a radial cut-off field (Simon 40.4). The monotonicity inequality is drawn from it ([`Euclidean.hasDerivAt_zpow_neg_mul_integral_comp_norm_sub_div_mul`](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/Varifold/Monotonicity.html#Euclidean.hasDerivAt_zpow_neg_mul_integral_comp_norm_sub_div_mul)).
- **The Riemannian first variation** δV(X) = ∫ div_S X dV on the Grassmann bundle, using the Levi-Civita tangential divergence. Riemannian 4.4 starts from it ([`TauCeti.grassmannBundle.firstVariation`](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/Varifold/Bundle/FirstVariation.html#TauCeti.grassmannBundle.firstVariation)).

### Roadmap coverage

**Layer 1** is done except the comparison with GeometricCurrents G6's Grassmann bundle (1.2).

**Layer 2** has approximate tangent spaces with uniqueness. In E, a countably rectifiable set gives the varifold of a plane field with [weight Hᵏ⌞Γ and approximate tangent planes](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/Varifold/Rectifiable.html#TauCeti.CountablyRectifiable.exists_weight_graphPlan_eq). Still missing are the rectifiability criterion, rectifiable and integral varifolds, and the varifold of a submanifold.

**Layer 3** has Euclidean dilations only.

**Layer 4** is partial:
- In E, 4.1–4.3 are done except the derivative of mass along flows, and Euclidean 4.4 has existence, uniqueness and both criteria.
- On a manifold there are the first variation, 4.2 for sections, and stationarity.
- Still missing are locally bounded first variation on M, Riemannian 4.4, the dilation and isometry laws with 4.4's checks, and 4.5.

**Layer 6** is partial and Euclidean:
- 6.1 has the weighted identity and the monotonicity of the e^{Λρ}-weighted ratio.
- 6.3 has existence and finiteness of the density under the ratio bound, and [Borel measurability of the upper density](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/Density.html#MeasureTheory.Measure.measurable_upperDensity).
- 6.2, 6.3a, 6.3b, 6.4 and 6.5 are untouched.

**Layer 9** has locality, dilation invariance of stationarity, and, in E, the [unoriented varifold of an integer-rectifiable current](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/Varifold/Current/Basic.html#Distribution.IsIntegerRectifiable.toVarifold) (part of 9.3).

**Layers 5, 7 and 8** are untouched.

## The frontier

- **The sharp monotonicity identity and stationary density formula (6.1)** — the inequality is proved but the identity with its |P_{S^⊥}(y − x)|² term is not. Also missing is ω_k Θᵏ = ρ^{−k}‖V‖(B_ρ) − ∫ r^{−k−2}|P_{S^⊥}|² dV for stationary V.
- **The rest of the Euclidean density theory (6.3, 6.5)** — upper semicontinuity in x and under convergence, the lower bound Θ ≥ 1 on the support, and the convex hull property. These need nothing beyond what is in place.
- **Riemannian first variation measure and decomposition (4.3–4.4 on M)** — define locally bounded first variation and ‖δV‖ on M. The Riesz representation for sections then gives 4.4 on M. The Riemannian monotonicity inequality (6.2) waits on this.
- **Rectifiable and integral varifolds (2.1–2.2)** — the rectifiability criterion, its converse, and the predicates with the laws for v(Γ, θ). These wait on GeometricMeasureTheory G2's approximate tangent planes and area formula.
- **Push-forward and tangent spaces (3.1, 3.2a, 3.3)** — f_#V with the Jacobian, the varifold of an immersion, normal-coordinate blow-ups on M, and tangent spaces with multiplicity as limits of the existing dilations.
