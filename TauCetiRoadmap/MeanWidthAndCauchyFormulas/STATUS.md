<!--tauceti-status:v1 {"roadmap":"MeanWidthAndCauchyFormulas","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696","ts":"2026-12-13T16:46:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"2.2: the Rogers–Shephard inequality vol(K − K) ≤ C(2n, n) vol(K) for compact convex K","state":"partial"},{"id":"Layer 3","remaining":"3.3: meanWidth K = (1/π) ∫₀^{2π} h_K(e^{iθ}) dθ for compact K ⊆ ℂ","state":"partial"},{"id":"Layer 4","remaining":"Crofton's formula for curves, the closed-curve bound, Cauchy's perimeter formula and Barbier's theorem","state":"untouched"},{"id":"Layer 5","remaining":"the cube bound meanWidth S ≤ 2 d m_d under a decomposition of the identity, with its equality case","state":"untouched"}],"readme_sha":"51a7a9c58a764294ff76344f6021ee878da6208da20ff6c977da5ce21d168e27","roadmap":"MeanWidthAndCauchyFormulas","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696"}-->
# Status: MeanWidthAndCauchyFormulas

This file documents the status of the MeanWidthAndCauchyFormulas roadmap up until `2e5ce2b` (2026-12-13T16:46:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The support and width calculus of Layer 1 is done, and mean width exists with its basic properties, its spherical constant and the zonotope formula. Layers 2 and 3 are each missing one item: Rogers–Shephard and the plane formula. Crofton's and Cauchy's formulas, Barbier's theorem and the cube bound of Layer 5 have not begun.

### Named results

- **The diameter is the greatest width.** [`IsCompact.isGreatest_widthFunction_sphere`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Width.html#IsCompact.isGreatest_widthFunction_sphere): in a nontrivial inner product space, the diameter of a compact set is the largest value of its width on the unit sphere.
- **Mean width as an average support function.** [`Set.meanWidth_eq_two_mul_integral_realSupportFunction`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/MeanWidth.html#Set.meanWidth_eq_two_mul_integral_realSupportFunction): the mean width of a bounded set is twice the spherical average of its support function. Together with [invariance under rigid motions](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/MeanWidth.html#Set.meanWidth_image_affineIsometryEquiv), additivity, homogeneity and monotonicity, this is the whole of Layer 3.1.
- **The spherical absolute moment.** [`integral_abs_inner_uniformSphereMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Uniform/Sphere/AbsInner.html#TauCeti.Probability.integral_abs_inner_uniformSphereMeasure): the average of `|⟪v, u⟫|` over the unit sphere is `m_d ‖v‖`, with `m₂ = 2/π` and `m₃ = 1/2` evaluated.
- **The mean width of a zonotope.** [`Set.meanWidth_sum_segment_neg`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Zonotope.html#Set.meanWidth_sum_segment_neg): `∑ᵢ [−wᵢ, wᵢ]` has mean width `2 m_d ∑ᵢ ‖wᵢ‖`. In particular the cube `[−1, 1]^d` has mean width `2 d m_d`, the value Layer 5 bounds by.
- **The parallelepiped criterion for the halved difference body.** [`exists_half_smul_sub_eq_vadd_parallelepiped_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/DifferenceBody.html#TauCeti.exists_half_smul_sub_eq_vadd_parallelepiped_iff): for convex `K` and linearly independent `v`, `½(K − K)` is a translate of the parallelepiped of `v` exactly when `K` is.

### Notable definitions and infrastructure

- **The width function** [`Set.widthFunction`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Width.html#Set.widthFunction), `h_K(u) + h_K(−u)`, is identified with [the support function of `K − K`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Width.html#Set.widthFunction_eq_realSupportFunction_sub) and shown continuous in the direction. Continuity is what makes it integrable on the sphere.
- **Mean width** [`Set.meanWidth`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/MeanWidth.html#Set.meanWidth) is the width averaged against Tau Ceti's uniform law on the sphere. Its API is stated for bounded sets, not only compact ones, so closures and convex hulls can be taken freely.
- **The spherical constant** [`sphereAbsMean`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Uniform/Sphere/AbsInner.html#TauCeti.Probability.sphereAbsMean), `m_n = Γ(n/2) / (√π Γ((n+1)/2))`, is the normalisation in Crofton's formula and in the cube bound.

### Roadmap coverage

Layer 1 is done: the support-function calculus of 1.1, and for 1.2 the width function with `w_K = h_{K−K}`, nonnegativity and the diameter as the greatest width. Layer 2 is partial. The parallelepiped criterion (2.1) is proved, but no Rogers–Shephard inequality `vol(K − K) ≤ C(2n, n) vol K` (2.2) appears in the tree. Layer 3 is partial. Mean width (3.1) and the spherical constant with zonotopes (3.2) are done, while the planar formula `meanWidth K = (1/π) ∫₀^{2π} h_K(e^{iθ}) dθ` (3.3) is not found. Layers 4 and 5 are untouched: a search for Crofton's formula, the closed-curve bound, Cauchy's perimeter formula, Barbier's theorem and the cube bound found nothing.

## The frontier

- **The cube bound (5.1).** Everything its route uses is now in place: the support-function calculus, mean width and the zonotope formula. What remains is the inequality `meanWidth S ≤ 2 d m_d` under a decomposition of the identity, plus the equality case forcing `S` to be the cube of an orthonormal basis.
- **Mean width in the plane (3.3).** This means expressing `meanWidth` on `ℂ` as `(1/π) ∫₀^{2π} h_K(e^{iθ}) dθ`. The needed identification of the circle law, [`map_homeomorphCircle'_haarAddCircle`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Uniform/Sphere/Circle.html#TauCeti.Probability.map_homeomorphCircle'_haarAddCircle), is already in Tau Ceti.
- **Crofton's formula for curves (4.1) and the closed-curve bound (4.2).** These are `m_d · V(γ) = ∫ V(⟪u, γ⟫) dσ` via dyadic partitions and monotone convergence, then `2 · meanWidth(conv γ) ≤ m_d · V(γ)` for closed curves. The spherical moment they rest on is done.
- **Cauchy's perimeter formula and Barbier's theorem (4.3, 4.4).** These need 4.1. Tau Ceti's [`ContinuousOn.eVariationOn_eq_euclideanHausdorffMeasure_image`](https://taucetiproject.org/docs/TauCeti/Topology/EMetricSpace/CurveLength.html#ContinuousOn.eVariationOn_eq_euclideanHausdorffMeasure_image) already turns the boundary parametrisation's variation into Hausdorff length.
- **Rogers–Shephard (2.2).** This is `vol(K − K) ≤ C(2n, n) vol K`. It is independent of the rest of the roadmap and uses the gauge lemma [`setOfPred_gauge_le_eq_closure_smul_of_pos`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Gauge/Basic.html#TauCeti.setOfPred_gauge_le_eq_closure_smul_of_pos), which is present.
