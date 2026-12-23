<!--tauceti-status:v1 {"roadmap":"Isoperimetry","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf","ts":"2026-12-22T12:04:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"section reduced boundaries (4.1), localized Steiner comparison (4.2), stated ball equality cases for frontier form (4.4), regular open sets (4.5), Lipschitz domains (4.6)","state":"partial"},{"id":"Layer 5","remaining":"state the BV Sobolev extremizers as multiples of ball indicators, by composing the existing equality theorem with isoperimetric rigidity","state":"partial"},{"id":"Layer 6","remaining":"the 6.4 compatibility statement; its ingredients, including rigidity and the disc-to-circle lemma, are in","state":"partial"}],"readme_sha":"2b64610a5888dd388ae434f993a53cc4886052c97e3e19c4fe95aa2fa388115f","roadmap":"Isoperimetry","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
# Status: Isoperimetry

This file documents the status of the Isoperimetry roadmap up until `4439b07` (2026-12-22T12:04:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** These are all in: the sharp isoperimetric inequality with unconditional ball rigidity, the planar Jordan-curve theorem with its circle equality case, and the sharp BV Sobolev inequality. Layers 1–3 are complete. What remains is mostly corollaries of rigidity that have not been stated: the ball classification of Sobolev extremizers, the frontier, regular-open and Lipschitz-domain equality cases, and the planar compatibility statement. Two parts of Layer 4 are also missing: the slicing theorem's description of section boundaries, and the localized Steiner comparison.

### Named results

- **Isoperimetric rigidity**: a measurable set of finite positive volume attains `P(s)ⁿ = nⁿ ω_n |s|ⁿ⁻¹` exactly when it agrees a.e. with an open ball of positive radius, with no boundedness or regularity assumed ([`MeasureTheory.NullMeasurableSet.perimeter_pow_eq_iff_exists_ae_eq_ball`](https://taucetiproject.org/docs/TauCeti/Analysis/BoundedVariation/Isoperimetric/Rigidity.html#MeasureTheory.NullMeasurableSet.perimeter_pow_eq_iff_exists_ae_eq_ball)).
- **The sharp isoperimetric inequality**: every Lebesgue-measurable set of finite volume satisfies `P(E)ⁿ ≥ nⁿ ω_n |E|ⁿ⁻¹` ([`MeasureTheory.NullMeasurableSet.finrank_pow_mul_volume_ball_mul_volume_pow_le_perimeter_pow`](https://taucetiproject.org/docs/TauCeti/Analysis/BoundedVariation/Isoperimetric/Basic.html#MeasureTheory.NullMeasurableSet.finrank_pow_mul_volume_ball_mul_volume_pow_le_perimeter_pow)). A [topological-frontier form](https://taucetiproject.org/docs/TauCeti/Analysis/BoundedVariation/Isoperimetric/Frontier.html#TauCeti.finrank_pow_mul_volume_ball_mul_volume_pow_le_euclideanHausdorffMeasure_frontier_pow) holds for arbitrary sets.
- **The isoperimetric theorem for rectifiable Jordan curves**: the inside of a Jordan curve of length `L` has area `A` with `4πA ≤ L²`, and equality holds exactly for circles ([`TauCeti.IsJordanCurve.four_pi_mul_volume_real_filledHull_sdiff_eq_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/PlaneSeparation/Isoperimetric.html#TauCeti.IsJordanCurve.four_pi_mul_volume_real_filledHull_sdiff_eq_iff)).
- **Equality in the sharp BV Sobolev inequality**: `‖u‖_{n/(n−1)} = (n ω_n^{1/n})⁻¹ |Du|(E)` holds exactly for constant multiples of indicators of isoperimetric extremal sets ([`TauCeti.eLpNorm_eq_inv_mul_totalVariationOn_iff_exists_ae_eq_smul_indicator`](https://taucetiproject.org/docs/TauCeti/Analysis/BoundedVariation/Sobolev/Sharp.html#TauCeti.eLpNorm_eq_inv_mul_totalVariationOn_iff_exists_ae_eq_smul_indicator)). With rigidity those sets are balls, but that form is not yet stated.
- **The Pólya–Szegő inequality in `W¹,¹`**: the Schwarz rearrangement of `u⁺` stays in `W¹,¹`, and its gradient has no larger `L¹` norm ([`TauCeti.W1p.norm_gradient_schwarzRearrangement_le_posPart`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/W1p/PolyaSzego.html#TauCeti.W1p.norm_gradient_schwarzRearrangement_le_posPart)).

### Notable definitions and infrastructure

- **Steiner equality forces interval sections.** If symmetrizing does not lower the perimeter, then [almost every line section is an interval](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Lebesgue/Steiner/Inequality.html#TauCeti.ae_lineSection_ordConnected_of_perimeter_le_perimeter_steinerSymmetrization). Essential convexity and convex rigidity then give rigidity. This is also what GaussianIsoperimetryAndClusters needs from §4.2.
- **Slicing the reduced boundary.** The [area formula for projecting `∂*s` onto a hyperplane](https://taucetiproject.org/docs/TauCeti/Analysis/BoundedVariation/Slicing/ReducedBoundary.html#TauCeti.setLIntegral_abs_inner_outerNormal_mul_eq_lintegral_tsum) gives a.e. transversality and the reciprocal-cosine integrals over line crossings.
- **Perimeter as surface area.** A [Lipschitz domain's perimeter is the Hausdorff measure of its frontier](https://taucetiproject.org/docs/TauCeti/Analysis/BoundedVariation/LipschitzDomain/Perimeter.html#Set.IsLipschitzDomain.perimeter_eq_euclideanHausdorffMeasure_frontier). The [inside of a rectifiable Jordan curve has perimeter equal to its length](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/PlaneSeparation/Perimeter.html#TauCeti.IsJordanCurve.perimeter_filledHull_sdiff). These are what §4.6 and §6.4 consume.

### Roadmap coverage

Layers 1–3 are done. Layer 2 now proves [Steiner perimeter nonincrease](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Lebesgue/Steiner/Inequality.html#TauCeti.perimeter_steinerSymmetrization_le) directly, and monotonicity of every monotone radial moment.

Layer 4 is partial:
- §4.3 is done.
- §4.2 is done except for the localized cylinder comparison `P(S_e s; G × ℝ) ≤ P(s; G × ℝ)`.
- §4.1 has transversality and the projection area formula, but each section's reduced boundary is not identified.
- §4.4 has its inequality, and equality there is reduced to perimeter equality. The resulting ball conclusion is not stated.
- §4.5 has only the lemma that [regular open sets are determined by their a.e. class](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/OpenPos.html#TauCeti.eq_of_ae_eq_of_interior_closure_eq).
- §4.6 is not stated.

Layer 5 is done except for the ball form of the equality case. Layer 6 is done through the geometric theorem. For §6.4 every ingredient is in, including the result that an inside [a.e. equal to a disc is bounded by the circle](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/PlaneSeparation/Rigidity.html#TauCeti.IsJordanCurve.filledHull_sdiff_ae_eq_ball_iff_eq_sphere), but the compatibility statement itself is not recorded.

## The frontier

- **Ball extremizers for BV Sobolev (§5.5)**: compose the existing equality theorem with isoperimetric rigidity to get `u =ᵐ c · 1_{ball a r}`. Nothing else is needed.
- **Frontier-form and regular-open rigidity (§4.4–§4.5)**: equality for `Hⁿ⁻¹(∂s)` already forces perimeter equality, so rigidity gives an a.e. ball. The regular-open lemma then upgrades that to a literal ball. Both statements remain to be written.
- **Lipschitz domains (§4.6)**: the inequality follows from the frontier form and the perimeter identity. The equality clause needs §4.5 and the fact that Lipschitz domains are regular open, [which is in](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/LipschitzDomain/Basic.html#Set.IsLipschitzDomain.interior_closure).
- **Planar finite-perimeter compatibility (§6.4)**: `P(inside) = H¹(C)`, rigidity and the disc-to-circle lemma are all in. What remains is to state the finite-perimeter route, and the curve-energy route, as the same theorem.
- **The slicing theorem and localized Steiner comparison (§4.1, §4.2)**: rigidity was reached without them. They remain targets because GaussianIsoperimetryAndClusters consumes §4.1. Still missing are the identification `∂*(s_y) = {t : y + t • e ∈ ∂*s}` for a.e. `y` and the cylinder-localized comparison.
