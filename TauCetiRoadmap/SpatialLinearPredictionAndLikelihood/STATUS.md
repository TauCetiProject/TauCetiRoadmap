<!--tauceti-status:v1 {"roadmap":"SpatialLinearPredictionAndLikelihood","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772","ts":"2026-12-13T22:06:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.3: conditional-mean decomposition of the MSE, and simple kriging as E(Z(x₀) | 𝐙) for Gaussian fields","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"Matheron unbiasedness and bias under a trend; §6.2 generalized linear geostatistical models","state":"partial"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"d044e9d14b1b4fa659f6b3a143866503e179f22966dff2455cacab42ad3451d7","roadmap":"SpatialLinearPredictionAndLikelihood","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772"}-->
# Status: SpatialLinearPredictionAndLikelihood

This file documents the status of the SpatialLinearPredictionAndLikelihood roadmap up until `ef762a2` (2026-12-13T22:06:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Prediction with a known covariance is mostly done. Layer 2 (universal and ordinary kriging) is complete. Layer 1 lacks only its Gaussian-conditioning section (§1.3). Layer 6 has Matheron's estimator as a Gaussian quadratic form but not its unbiasedness or the generalized linear models. Layers 3, 4, 5 and 7 have not started: variograms and dual kriging, cokriging, the likelihoods, and the Mardia–Marshall theorem.

### Named results

- **The kriging system** — a weight vector gives a best linear unbiased predictor under an unknown linear trend exactly when the bordered system `𝐊w + 𝐅μ = 𝐤`, `𝐅ᵀw = f(x₀)` has a solution. That system is [solvable](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/Universal.html#TauCeti.exists_krigingSystem) whenever an unbiased predictor exists, whatever the ranks of 𝐊 and 𝐅 ([`isBLUP_iff`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/Universal.html#TauCeti.isBLUP_iff)).
- **Universal kriging in closed form** — for nonsingular 𝐊 and 𝐅 of full column rank, the weights `𝐊⁻¹𝐤 + 𝐊⁻¹𝐅(𝐅ᵀ𝐊⁻¹𝐅)⁻¹g` are best, and ordinary kriging is the constant-mean case ([`isBLUP_universalKriging`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/ClosedForm.html#TauCeti.isBLUP_universalKriging), [`isBLUP_ordinaryKriging`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/ClosedForm.html#TauCeti.isBLUP_ordinaryKriging)).
- **The simple kriging theorem** — for nonsingular 𝐊, the best affine predictor is `m(x₀) + 𝐤ᵀ𝐊⁻¹(𝐙 − 𝐦)`, with kriging variance `k₀ − 𝐤ᵀ𝐊⁻¹𝐤`. Best predictors exist and agree almost surely for every 𝐊 ([`isBestAffinePredictor_simpleKriging`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/Simple.html#TauCeti.isBestAffinePredictor_simpleKriging)).
- **Kriging as an orthogonal projection** — the centred best affine predictor is the `L²` projection of the centred predictand onto the span of the centred observations ([`starProjection_span_eq_of_isBestAffinePredictor`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/Projection.html#TauCeti.starProjection_span_eq_of_isBestAffinePredictor)).
- **The Gaussian law of Matheron's estimator** — under `N(μ𝟏, S)`, the estimator `γ̂(h)` is distributed as a weighted sum of independent `χ²₁` variables, with mean `tr(A(h)S)` and variance `2 tr((A(h)S)²)` ([`map_matheronEstimator_multivariateGaussian`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Variogram/Matheron.html#TauCeti.map_matheronEstimator_multivariateGaussian)).

### Notable definitions and infrastructure

- **Contrasts** — the error of a best linear unbiased predictor is a contrast, and best predictors depend only on contrast variances ([`isBLUP_iff_of_contrastVariance_eq`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/Contrast.html#TauCeti.isBLUP_iff_of_contrastVariance_eq)). This is the input that kriging with a variogram (§3.1) needs.
- **Nonsingularity of the bordered matrix** — for positive semidefinite 𝐊, `[[𝐊, 𝐅], [𝐅ᵀ, 0]]` is nonsingular exactly when 𝐅 has full column rank and `ker 𝐊 ∩ ker 𝐅ᵀ = 0` ([`Matrix.PosSemidef.det_borderedMatrix_ne_zero_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/PosSemidef/EqualityConstrained.html#Matrix.PosSemidef.det_borderedMatrix_ne_zero_iff)). Dual kriging (§3.3) will rest on it.
- **Laws of Gaussian quadratic forms** — a centred quadratic form of a Gaussian vector is distributed as an eigenvalue-weighted sum of independent `χ²₁` variables, with mean `tr(ΘS)` and variance `2 tr((ΘS)²)` ([`map_inner_toEuclideanLin_sub_multivariateGaussian`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/QuadraticForm/Law.html#TauCeti.Probability.map_inner_toEuclideanLin_sub_multivariateGaussian)). These are the exact finite-sample facts behind the central limit theorem for quadratic forms in Layer 7.

### Roadmap coverage

Layer 2 is done: unbiasedness, the system with its solvability and uniqueness, the bordered-matrix criterion, the closed form through [generalized least squares](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/ClosedForm.html#TauCeti.glsMatrix), contrasts and ordinary kriging. Layer 1 is partial. §§1.1–1.2 are complete, and §1.3 is missing: neither the conditional-mean decomposition of the mean squared error nor simple kriging as `E(Z(x₀) | 𝐙)` for Gaussian fields is in the tree. Layer 6 is partial. §6.1 has the estimator, its quadratic form, and its Gaussian law and moments. Its unbiasedness for intrinsically stationary fields and its bias under a trend are missing, and §6.2 (generalized linear geostatistical models) has nothing. Layers 3, 4, 5 and 7 are untouched; searches for their headlines found nothing.

## The frontier

- **Kriging with a variogram (§3.1)**: what remains is the variogram mean squared error, its minimization and closed form, and agreement with ordinary kriging. Contrasts and the semivariogram of intrinsically stationary fields are already available.
- **Kriging as the conditional mean (§1.3)**: what remains is `E(X − t)² = E Var(X | m) + E(E(X | m) − t)²` and simple kriging as `E(Z(x₀) | 𝐙)` for Gaussian fields with nonsingular 𝐊. The roadmap says Tau Ceti's Gaussian conditioning supplies the conditional law.
- **Matheron's estimator, remainder of §6.1 and §6.2**: what remains is unbiasedness under intrinsic stationarity, the bias under a deterministic trend, and the variogram of a generalized linear geostatistical model with its nugget.
- **Invariances and dual kriging (§§3.2–3.3)**: what remains is scaling, translation, exact interpolation, dual kriging and its cubic-spline and RKHS readings. Each builds on the completed Layer 2 system.
- **The likelihoods (Layer 5)**: what remains is the profile likelihood and the restricted likelihood of contrasts for `N(𝐗β, σ²R)`. Layer 5 needs §2.4, which is now in place.
