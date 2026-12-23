<!--tauceti-status:v1 {"roadmap":"SpatialLinearPredictionAndLikelihood","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf","ts":"2026-12-22T12:04:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"§3.1 agreement of variogram kriging with ordinary kriging; §3.3 the cubic-spline reading of dual kriging","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"§5.1 the profile likelihood for N(𝐗β, σ²R)","state":"partial"},{"id":"Layer 6","remaining":"Matheron unbiasedness and bias under a trend; §6.2 generalized linear geostatistical models","state":"partial"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"d044e9d14b1b4fa659f6b3a143866503e179f22966dff2455cacab42ad3451d7","roadmap":"SpatialLinearPredictionAndLikelihood","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
# Status: SpatialLinearPredictionAndLikelihood

This file documents the status of the SpatialLinearPredictionAndLikelihood roadmap up until `4439b07` (2026-12-22T12:04:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Prediction with a known second-order structure is done. Layer 1 (simple kriging, its projection reading and Gaussian conditioning) and Layer 2 (universal and ordinary kriging) are both complete. Layers 3 and 5 are mostly in place: Layer 3 lacks the agreement of variogram kriging with ordinary kriging and the cubic-spline reading of dual kriging, and Layer 5 lacks the profile likelihood. Layer 6 is partial. Layers 4 and 7 have not begun.

### Named results

- **The kriging system** — under an unknown linear trend, weights give a best linear unbiased predictor exactly when the bordered system `𝐊w + 𝐅μ = 𝐤`, `𝐅ᵀw = f(x₀)` has a solution, and it has one whenever an unbiased predictor exists, whatever the ranks of 𝐊 and 𝐅 ([`isBLUP_iff`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/Universal.html#TauCeti.isBLUP_iff)).
- **Simple kriging is Gaussian conditioning** — for a Gaussian field with nonsingular 𝐊, `E(Z(x₀) | 𝐙)` is the simple kriging predictor `m(x₀) + 𝐤ᵀ𝐊⁻¹(𝐙 − 𝐦)`, and the conditional variance is the constant `k₀ − 𝐤ᵀ𝐊⁻¹𝐤`. Kriging is then the best of all square-integrable predictors ([`condExp_eq_simpleKriging`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/Conditional.html#TauCeti.condExp_eq_simpleKriging), [`affineMSE_le_integral_sq_sub`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/Conditional.html#TauCeti.IsBestAffinePredictor.affineMSE_le_integral_sq_sub)).
- **The variogram kriging system** — for a conditionally negative definite semivariogram, a minimizer of the variogram mean squared error over weights summing to one exists, and it is characterized by a Lagrange system ([`isMinOn_variogramMSE_iff`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/Variogram.html#TauCeti.isMinOn_variogramMSE_iff)). Cressie's closed form holds under `𝟏ᵀΓ⁻¹𝟏 ≠ 0`, a hypothesis he omits ([`variogramMSE_closedForm`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/Variogram.html#TauCeti.variogramMSE_closedForm)).
- **Kriging as minimum-norm interpolation** — in a reproducing kernel Hilbert space with nonsingular kernel matrix, `∑ (𝐊⁻¹z)ᵢ k_{xᵢ}` is the unique interpolant of least norm, given by the dual kriging form ([`dualKriging_isMinOn_norm`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/Dual.html#TauCeti.dualKriging_isMinOn_norm)).
- **The restricted likelihood of contrasts** — for any `n − q` independent contrasts, the log-density of `Aᵀy` is `remlLogLik S 𝐗 y` plus a constant that does not depend on `S`, so restricted maximum likelihood does not depend on the choice of contrasts ([`log_pdf_contrast_eq_remlLogLik`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Likelihood/Restricted.html#TauCeti.log_pdf_contrast_eq_remlLogLik)).

### Notable definitions and infrastructure

- **Contrasts** — best linear unbiased predictors depend only on the variances of contrasts ([`isBLUP_iff_of_contrastVariance_eq`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/Contrast.html#TauCeti.isBLUP_iff_of_contrastVariance_eq)). Kriging with a variogram and restricted likelihood both rest on this.
- **The variogram mean squared error** — [`variogramMSE`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/Variogram.html#TauCeti.variogramMSE) is shown to be the true mean squared error of an intrinsically stationary field for weights summing to one. It lets Layer 3 handle fields without a covariance.
- **Laws of Gaussian quadratic forms** — a quadratic form in a Gaussian vector is an eigenvalue-weighted sum of independent `χ²₁` variables. Through this, [Matheron's estimator](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Variogram/Matheron.html#TauCeti.map_matheronEstimator_multivariateGaussian) has its exact Gaussian law and moments. Layer 7 will need these finite-sample facts.

### Roadmap coverage

Layers 1 and 2 are done, §1.3 included. Layer 3 is partial:
- §3.2 (scaling, translation, exact interpolation) is complete.
- §3.1 has the variogram mean squared error, the system, the closed form and the `γ + c` invariance. It lacks the agreement with ordinary kriging.
- §3.3 has dual kriging and the reproducing-kernel reading. The cubic-spline reading (`|s − t|³` with linear drift as the natural cubic spline) is not in the tree.

Layer 5 is partial: §5.2 (restricted likelihood) is complete, and §5.1 (the profile likelihood) is not in the tree. Layer 6 is partial: §6.1 has the estimator, its quadratic form, its Gaussian law and its moments. Its unbiasedness under intrinsic stationarity and its bias under a trend are missing, as is all of §6.2. Layers 4 and 7 are untouched: searches for cokriging, Bayesian kriging and the Mardia–Marshall central limit theorem found nothing.

## The frontier

- **Variogram kriging agrees with ordinary kriging (§3.1)**: what remains is to show that, for a second-order stationary field, the minimizers of `variogramMSE` are the ordinary kriging weights.
- **The profile likelihood (§5.1)**: what remains is maximizing the density of `N(𝐗β, σ²R)` over `β` and `σ²` at the generalized least-squares estimate, together with the profile log-likelihood formula. The roadmap's route is whitening by `R^{−1/2}` and the maximum-likelihood theorem of GaussianLinearModels §3.7.
- **The cubic-spline reading of dual kriging (§3.3)**: what remains is the nonsingularity of the bordered matrix for the kernel `|s − t|³` with drift `(1, t)`, and the identification of the interpolant as the natural cubic spline. A cubic-spline API ([`IsCubicSpline`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/Cubic/Basic.html#TauCeti.IsCubicSpline)) exists elsewhere.
- **Matheron's estimator and generalized linear models (§§6.1–6.2)**: what remains is unbiasedness under intrinsic stationarity, the bias under a deterministic trend, and the variogram of a generalized linear geostatistical model with its nugget.
- **Cokriging and Bayesian kriging (Layer 4)**: what remains is "more observations predict better", simple cokriging as block simple kriging, and the flat-prior limit of Gaussian predictive laws.
