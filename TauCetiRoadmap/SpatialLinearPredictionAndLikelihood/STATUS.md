<!--tauceti-status:v1 {"roadmap":"SpatialLinearPredictionAndLikelihood","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db","ts":"2026-12-30T07:02:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"§3.1 agreement of variogram kriging with ordinary kriging; §3.3 the cubic-spline reading of dual kriging","state":"partial"},{"id":"Layer 4","remaining":"§4.2 Bayesian kriging (condDistrib_bayesKriging) and its flat-prior limit (tendsto_bayesKriging)","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"Matheron unbiasedness and bias under a trend; §6.2 generalized linear geostatistical models","state":"partial"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"491016573cc931b589e72f440b36a6df97d6c3e42970f2345606ccf10ebd0538","roadmap":"SpatialLinearPredictionAndLikelihood","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db"}-->
# Status: SpatialLinearPredictionAndLikelihood

This file documents the status of the SpatialLinearPredictionAndLikelihood roadmap up until `454fb9b` (2026-12-30T07:02:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Prediction with known second-order structure and Gaussian likelihood are done: Layers 1, 2 and 5 are complete. Layer 3 lacks the agreement of variogram kriging with ordinary kriging and the cubic-spline reading of dual kriging. Layer 4 has simple cokriging but not the Bayesian reading. Layer 6 has the law of Matheron's estimator but not its unbiasedness or §6.2. Layer 7 has not begun.

### Named results

- **The kriging system** — under an unknown linear trend, weights give a best linear unbiased predictor exactly when the bordered system `𝐊w + 𝐅μ = 𝐤`, `𝐅ᵀw = f(x₀)` has a solution, and it has one whenever an unbiased predictor exists, whatever the ranks of 𝐊 and 𝐅 ([`isBLUP_iff`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/Universal.html#TauCeti.isBLUP_iff)).
- **Simple kriging is Gaussian conditioning** — for a Gaussian field with nonsingular 𝐊, `E(Z(x₀) | 𝐙)` is the simple kriging predictor and the conditional variance is the constant kriging variance, so kriging is the best of all square-integrable predictors ([`condExp_eq_simpleKriging`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/Conditional.html#TauCeti.condExp_eq_simpleKriging), [`affineMSE_le_integral_sq_sub`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/Conditional.html#TauCeti.IsBestAffinePredictor.affineMSE_le_integral_sq_sub)).
- **The variogram kriging system** — for a conditionally negative definite semivariogram, minimizers of the variogram mean squared error over weights summing to one exist and are characterized by a Lagrange system ([`isMinOn_variogramMSE_iff`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/Variogram.html#TauCeti.isMinOn_variogramMSE_iff)). Cressie's closed form holds under `𝟏ᵀΓ⁻¹𝟏 ≠ 0`, a hypothesis he omits ([`variogramMSE_closedForm`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/Variogram.html#TauCeti.variogramMSE_closedForm)).
- **The profile likelihood** — for `y ∼ N(𝐗β, σ²R)` with y outside the column space of 𝐗, the likelihood is maximized only at the generalized least-squares estimate and `σ̂² = n⁻¹(y − 𝐗β̂)ᵀR⁻¹(y − 𝐗β̂)` ([`isMaxOn_gaussianLikelihood_profile`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Likelihood/Profile.html#TauCeti.isMaxOn_gaussianLikelihood_profile)).
- **The restricted likelihood of contrasts** — for any `n − q` independent contrasts, the log-density of `Aᵀy` is `remlLogLik S 𝐗 y` plus a constant independent of S, so restricted maximum likelihood does not depend on the choice of contrasts ([`log_pdf_contrast_eq_remlLogLik`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Likelihood/Restricted.html#TauCeti.log_pdf_contrast_eq_remlLogLik)).

### Notable definitions and infrastructure

- **Contrasts** — best linear unbiased predictors depend only on the variances of contrasts ([`isBLUP_iff_of_contrastVariance_eq`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/Contrast.html#TauCeti.isBLUP_iff_of_contrastVariance_eq)). Variogram kriging and restricted likelihood rest on this.
- **The generalized least-squares decomposition** — the `R⁻¹`-weighted residual sum of squares at β is the residual at β̂ plus a quadratic form in β̂ − β ([`dotProduct_inv_mulVec_sub_mulVec_eq_add`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/ClosedForm.html#TauCeti.dotProduct_inv_mulVec_sub_mulVec_eq_add)). The profile likelihood is built on it.
- **Laws of Gaussian quadratic forms** — a quadratic form in a Gaussian vector is an eigenvalue-weighted sum of independent `χ²₁` variables. This gives [Matheron's estimator](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Variogram/Matheron.html#TauCeti.map_matheronEstimator_multivariateGaussian) its exact Gaussian law and moments.

### Roadmap coverage

Layers 1, 2 and 5 are done. Layer 3 is partial:
- §3.2 (scaling, translation, exact interpolation) is complete.
- §3.1 has the variogram mean squared error, the system, the closed form and the `γ + c` invariance, but not the agreement with ordinary kriging.
- §3.3 has dual kriging and its reproducing-kernel reading, but not the cubic-spline reading.

Layer 4 is partial. §4.1 is done: [simple cokriging](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/Cokriging.html#TauCeti.isBestAffinePredictor_cokriging_iff) as the block system for several fields, and [more observations predict better](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/Simple.html#TauCeti.IsBestAffinePredictor.affineMSE_le_comp), so cokriging is at least as good as kriging from one component. §4.2, the Bayesian reading, is absent. Layer 6 is partial: §6.1 has the estimator, its quadratic form, its Gaussian law and its moments, but not its unbiasedness under intrinsic stationarity or its bias under a trend. §6.2 is absent. Layer 7 is untouched. Searches of the tree for each missing target named here found nothing.

## The frontier

- **Variogram kriging agrees with ordinary kriging (§3.1)**: show that, for a second-order stationary field, the minimizers of `variogramMSE` over weights summing to one are exactly the ordinary kriging weights (`isMinOn_variogramMSE_iff_isBLUP`).
- **Matheron's estimator is unbiased (§6.1)**: prove its unbiasedness under intrinsic stationarity and the explicit bias under a deterministic trend.
- **Bayesian kriging and its flat-prior limit (§4.2)**: identify the Gaussian predictive law under a Gaussian prior `β ∼ N(μ, a²V)`, then show that as `a → ∞` its mean and variance tend to the universal kriging predictor and its mean squared error, for 𝐅 of full column rank. The route is Gaussian conditioning and the Woodbury identity.
- **The cubic-spline reading of dual kriging (§3.3)**: show that the bordered matrix for the kernel `|s − t|³` with drift `(1, t)` is nonsingular, and identify the interpolant as the natural cubic spline. A cubic-spline API with existence and uniqueness ([`existsUnique_cubicSpline`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/Cubic/Existence.html#TauCeti.existsUnique_cubicSpline)) already exists elsewhere in the tree.
- **Generalized linear geostatistical models (§6.2), then Layer 7**: compute the variogram of such a model, with its nugget. After that, the Mardia–Marshall theorem is the remaining summit. It needs a central limit theorem for Gaussian quadratic forms, which is not in the tree.
