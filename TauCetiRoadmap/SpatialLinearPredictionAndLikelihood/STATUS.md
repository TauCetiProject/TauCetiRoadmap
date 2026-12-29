<!--tauceti-status:v1 {"roadmap":"SpatialLinearPredictionAndLikelihood","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c","ts":"2026-12-28T10:20:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"§3.1 agreement of variogram kriging with ordinary kriging; §3.3 the cubic-spline reading of dual kriging","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"Matheron unbiasedness and bias under a trend; §6.2 generalized linear geostatistical models","state":"partial"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"41ec2d1451832f8b7d5ae74d0641064b17621f911d0a02f4e6f87b59abf339f0","roadmap":"SpatialLinearPredictionAndLikelihood","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c"}-->
# Status: SpatialLinearPredictionAndLikelihood

This file documents the status of the SpatialLinearPredictionAndLikelihood roadmap up until `aa5dd2c` (2026-12-28T10:20:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Prediction with known second-order structure and Gaussian likelihood are done: Layers 1, 2 and 5 are complete. Layer 3 lacks the agreement of variogram kriging with ordinary kriging and the cubic-spline reading of dual kriging. Layer 6 has the law of Matheron's estimator but not its unbiasedness or §6.2. Layers 4 and 7 have not begun.

### Named results

- **The kriging system** — under an unknown linear trend, weights give a best linear unbiased predictor exactly when the bordered system `𝐊w + 𝐅μ = 𝐤`, `𝐅ᵀw = f(x₀)` has a solution, and it has one whenever an unbiased predictor exists, whatever the ranks of 𝐊 and 𝐅 ([`isBLUP_iff`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/Universal.html#TauCeti.isBLUP_iff)).
- **Simple kriging is Gaussian conditioning** — for a Gaussian field with nonsingular 𝐊, `E(Z(x₀) | 𝐙)` is the simple kriging predictor and the conditional variance is the constant kriging variance, so kriging is the best of all square-integrable predictors ([`condExp_eq_simpleKriging`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/Conditional.html#TauCeti.condExp_eq_simpleKriging), [`affineMSE_le_integral_sq_sub`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/Conditional.html#TauCeti.IsBestAffinePredictor.affineMSE_le_integral_sq_sub)).
- **The variogram kriging system** — for a conditionally negative definite semivariogram, minimizers of the variogram mean squared error over weights summing to one exist and are characterized by a Lagrange system ([`isMinOn_variogramMSE_iff`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/Variogram.html#TauCeti.isMinOn_variogramMSE_iff)). Cressie's closed form holds under `𝟏ᵀΓ⁻¹𝟏 ≠ 0`, a hypothesis he omits ([`variogramMSE_closedForm`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/Variogram.html#TauCeti.variogramMSE_closedForm)).
- **The profile likelihood** — for `y ∼ N(𝐗β, σ²R)` with y outside the column space of 𝐗, the likelihood is maximized only at the generalized least-squares estimate and `σ̂² = n⁻¹(y − 𝐗β̂)ᵀR⁻¹(y − 𝐗β̂)`, with maximized log-likelihood `−½{n log 2π + n log σ̂² + log det R + n}` ([`isMaxOn_gaussianLikelihood_profile`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Likelihood/Profile.html#TauCeti.isMaxOn_gaussianLikelihood_profile)).
- **The restricted likelihood of contrasts** — for any `n − q` independent contrasts, the log-density of `Aᵀy` is `remlLogLik S 𝐗 y` plus a constant independent of S, so restricted maximum likelihood does not depend on the choice of contrasts ([`log_pdf_contrast_eq_remlLogLik`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Likelihood/Restricted.html#TauCeti.log_pdf_contrast_eq_remlLogLik)).

### Notable definitions and infrastructure

- **Contrasts** — best linear unbiased predictors depend only on the variances of contrasts ([`isBLUP_iff_of_contrastVariance_eq`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/Contrast.html#TauCeti.isBLUP_iff_of_contrastVariance_eq)). Kriging with a variogram and restricted likelihood both rest on this.
- **The generalized least-squares decomposition** — the `R⁻¹`-weighted residual sum of squares at β is the residual at β̂ plus a quadratic form in β̂ − β ([`dotProduct_inv_mulVec_sub_mulVec_eq_add`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/ClosedForm.html#TauCeti.dotProduct_inv_mulVec_sub_mulVec_eq_add)). The profile likelihood is built on it.
- **Laws of Gaussian quadratic forms** — a quadratic form in a Gaussian vector is an eigenvalue-weighted sum of independent `χ²₁` variables. This gives [Matheron's estimator](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Variogram/Matheron.html#TauCeti.map_matheronEstimator_multivariateGaussian) its exact Gaussian law and moments, and it supplies the finite-sample facts Layer 7 will need.

### Roadmap coverage

Layers 1, 2 and 5 are done. Layer 5 covers both the profile likelihood (§5.1) and restricted maximum likelihood (§5.2), including the independent case. Layer 3 is partial:
- §3.2 (scaling, translation, exact interpolation) is complete.
- §3.1 has the variogram mean squared error, the system, the closed form and the `γ + c` invariance, but not the agreement with ordinary kriging.
- §3.3 has dual kriging and its reproducing-kernel reading, but not the cubic-spline reading.

Layer 6 is partial: §6.1 has the estimator, its quadratic form, its Gaussian law and its moments, but not its unbiasedness under intrinsic stationarity or its bias under a trend. §6.2 is absent. Layers 4 and 7 are untouched. Searches of the tree for cokriging, monotonicity in the observations, the Bayesian kriging limit, the central limit theorem for Gaussian quadratic forms and the Mardia–Marshall theorem found nothing.

## The frontier

- **Variogram kriging agrees with ordinary kriging (§3.1)**: show that, for a second-order stationary field, the minimizers of `variogramMSE` over weights summing to one are exactly the ordinary kriging weights (`isMinOn_variogramMSE_iff_isBLUP`).
- **Matheron's estimator is unbiased (§6.1)**: prove its unbiasedness under intrinsic stationarity and the explicit bias under a deterministic trend. These are expectation computations on the existing quadratic form.
- **The cubic-spline reading of dual kriging (§3.3)**: show that the bordered matrix for the kernel `|s − t|³` with drift `(1, t)` is nonsingular, and identify the interpolant as the natural cubic spline. A cubic-spline API with existence and uniqueness ([`existsUnique_cubicSpline`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/Cubic/Existence.html#TauCeti.existsUnique_cubicSpline)) already exists elsewhere in the tree.
- **Cokriging and Bayesian kriging (Layer 4)**: prove that more observations predict better, simple cokriging as block simple kriging, and the flat-prior limit of Gaussian predictive laws.
- **Generalized linear geostatistical models (§6.2)**: compute the variogram of such a model, with its nugget. After that, Layer 7 (the Mardia–Marshall theorem) is the remaining summit. It needs a central limit theorem for Gaussian quadratic forms, which is not in the tree.
