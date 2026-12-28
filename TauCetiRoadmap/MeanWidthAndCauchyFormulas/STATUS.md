<!--tauceti-status:v1 {"roadmap":"MeanWidthAndCauchyFormulas","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5","ts":"2026-12-26T00:27:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"2.2: the Rogers–Shephard inequality vol(K − K) ≤ C(2n, n) vol(K) for compact convex K","state":"partial"},{"id":"Layer 3","remaining":"3.3: meanWidth K = (1/π) ∫₀^{2π} h_K(e^{iθ}) dθ for compact K ⊆ ℂ","state":"partial"},{"id":"Layer 4","remaining":"Crofton's formula for curves, the closed-curve bound, Cauchy's perimeter formula and Barbier's theorem","state":"untouched"},{"id":"Layer 5","state":"done"}],"readme_sha":"51a7a9c58a764294ff76344f6021ee878da6208da20ff6c977da5ce21d168e27","roadmap":"MeanWidthAndCauchyFormulas","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5"}-->
# Status: MeanWidthAndCauchyFormulas

This file documents the status of the MeanWidthAndCauchyFormulas roadmap up until `f5dcd9f` (2026-12-26T00:27:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The support and width calculus (Layer 1) and the cube bound for decompositions of the identity (Layer 5) are done. Layers 2 and 3 each lack one item, Rogers–Shephard and the plane formula for mean width. Layer 4 (Crofton's formula, Cauchy's perimeter formula and Barbier's theorem) has not begun.

### Named results

- **The cube bound** — [`Set.meanWidth_le_of_isotropic`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/IsotropicMeanWidth.html#Set.meanWidth_le_of_isotropic): suppose unit vectors with nonnegative weights decompose the identity, and `|⟪vᵢ, x⟫| ≤ 1` on `S`. Then `S` has mean width at most `2 d m_d`, the mean width of the cube `[−1, 1]^d`. [The equality case](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/IsotropicMeanWidth.html#Set.meanWidth_eq_iff_of_isotropic) is proved for nonempty closed convex `S`. For symmetric bodies in John's position this is the Schechtman–Schmuckenschläger inequality with Barthe's equality case.
- **The mean width of a zonotope** — [`Set.meanWidth_sum_segment_neg`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Zonotope.html#Set.meanWidth_sum_segment_neg): `∑ᵢ [−wᵢ, wᵢ]` has mean width `2 m_d ∑ᵢ ‖wᵢ‖`. This rests on [the spherical absolute moment](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Uniform/Sphere/AbsInner.html#TauCeti.Probability.integral_abs_inner_uniformSphereMeasure): the average of `|⟪v, u⟫|` over the sphere is `m_d ‖v‖`.
- **Mean width as an average support function** — [`Set.meanWidth_eq_two_mul_integral_realSupportFunction`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/MeanWidth.html#Set.meanWidth_eq_two_mul_integral_realSupportFunction): the mean width of a bounded set is twice the spherical average of its support function. It is also [invariant under rigid motions](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/MeanWidth.html#Set.meanWidth_image_affineIsometryEquiv), additive, homogeneous and monotone.
- **The diameter is the greatest width** — [`IsCompact.isGreatest_widthFunction_sphere`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Width.html#IsCompact.isGreatest_widthFunction_sphere): in a nontrivial space, the diameter of a compact set is the largest value its width takes on the unit sphere.
- **The parallelepiped criterion for the halved difference body** — [`exists_half_smul_sub_eq_vadd_parallelepiped_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/DifferenceBody.html#TauCeti.exists_half_smul_sub_eq_vadd_parallelepiped_iff): for convex `K` and linearly independent `v`, `½(K − K)` is a translate of the parallelepiped of `v` exactly when `K` is.

### Notable definitions and infrastructure

- **Mean width** [`Set.meanWidth`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/MeanWidth.html#Set.meanWidth) averages the width `h_K(u) + h_K(−u)` against Tau Ceti's uniform law on the sphere. Its API is stated for bounded sets, so closures and convex hulls can be taken freely.
- **The spherical constant** [`sphereAbsMean`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Uniform/Sphere/AbsInner.html#TauCeti.Probability.sphereAbsMean), `m_n = Γ(n/2) / (√π Γ((n+1)/2))`, is the normalisation in the cube bound and in Crofton's formula still to come.
- **Open positivity of the uniform spherical law** ([`isOpenPosMeasure_uniformSphereMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Uniform/Sphere/Basic.html#TauCeti.Probability.isOpenPosMeasure_uniformSphereMeasure)) turns "a continuous nonnegative function has integral zero" into "it vanishes on the sphere". That step is what equality cases of averaged inequalities need.

### Roadmap coverage

Layer 1 is done: the support-function calculus (1.1), and the width function with `w_K = h_{K−K}` and the diameter as the greatest width (1.2). Layer 5 is done. Its single item 5.1, the cube bound with its equality case, is proved under slightly weaker hypotheses than the README's: nonnegative rather than positive weights, and closed rather than compact `S`. Layer 2 is partial. The parallelepiped criterion (2.1) is proved, but a search for the Rogers–Shephard inequality `vol(K − K) ≤ C(2n, n) vol K` (2.2) found nothing. Layer 3 is partial. Mean width (3.1) and the spherical constant with zonotopes (3.2) are done, but the plane formula `meanWidth K = (1/π) ∫₀^{2π} h_K(e^{iθ}) dθ` (3.3) was not found. Layer 4 is untouched. Searches for Crofton's formula, the closed-curve bound, Cauchy's perimeter formula and Barbier's theorem found nothing.

## The frontier

- **Mean width in the plane (3.3).** What remains is `meanWidth K = (1/π) ∫₀^{2π} h_K(e^{iθ}) dθ` for compact `K ⊆ ℂ`. The circle-law identification it needs, [`map_homeomorphCircle'_haarAddCircle`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Uniform/Sphere/Circle.html#TauCeti.Probability.map_homeomorphCircle'_haarAddCircle), is already present.
- **Crofton's formula for curves (4.1).** This is `m_d · V(γ) = ∫ V(⟪u, γ⟫) dσ` for curves continuous on `[a, b]`, via dyadic partitions and monotone convergence. The spherical moment it rests on is done, and it unlocks the rest of Layer 4.
- **The closed-curve bound (4.2).** This is `2 · meanWidth(conv γ) ≤ m_d · V(γ)` for closed curves, and it needs 4.1.
- **Cauchy's perimeter formula and Barbier's theorem (4.3, 4.4).** These need 4.1. Tau Ceti's [`ContinuousOn.eVariationOn_eq_euclideanHausdorffMeasure_image`](https://taucetiproject.org/docs/TauCeti/Topology/EMetricSpace/CurveLength.html#ContinuousOn.eVariationOn_eq_euclideanHausdorffMeasure_image) already converts the boundary parametrisation's variation into Hausdorff length.
- **Rogers–Shephard (2.2).** This is `vol(K − K) ≤ C(2n, n) vol K` for compact convex `K`. It is independent of the rest of the roadmap, and the gauge lemma it uses, [`setOfPred_gauge_le_eq_closure_smul_of_pos`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Gauge/Basic.html#TauCeti.setOfPred_gauge_le_eq_closure_smul_of_pos), is present.
