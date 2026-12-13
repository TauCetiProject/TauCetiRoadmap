<!--tauceti-status:v1 {"roadmap":"SpatialLinearPredictionAndLikelihood","to_sha":"faebe01bee4552a699d4676eca129a782bc73317","ts":"2026-12-07T10:52:47Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2 orthogonality and L² projection; §1.3 conditional-mean optimality and simple kriging as E(Z(x₀) | 𝐙) for Gaussian fields","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"d044e9d14b1b4fa659f6b3a143866503e179f22966dff2455cacab42ad3451d7","roadmap":"SpatialLinearPredictionAndLikelihood","to_sha":"faebe01bee4552a699d4676eca129a782bc73317"}-->
# Status: SpatialLinearPredictionAndLikelihood

This file documents the status of the SpatialLinearPredictionAndLikelihood roadmap up until `faebe01` (2026-12-07T10:52:47Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Simple kriging (§1.1) is done, with every headline the roadmap names for it, so Layer 1 is partial: its projection section (§1.2) and its Gaussian-conditioning section (§1.3) have not started. Layers 2–7 have not started. That covers universal and ordinary kriging, variograms and dual kriging, cokriging, the likelihoods, and the Mardia–Marshall theorem.

### Named results

- **The simple kriging theorem**: for a nonsingular observation covariance 𝐊, the best affine predictor of `Z(x₀)` is `m(x₀) + 𝐤ᵀ𝐊⁻¹(𝐙 − 𝐦)`, and its mean squared error is the kriging variance `k₀ − 𝐤ᵀ𝐊⁻¹𝐤 ≤ Var Z(x₀)` ([`isBestAffinePredictor_simpleKriging`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/Simple.html#TauCeti.isBestAffinePredictor_simpleKriging)).
- **The characterization of best affine predictors**: `c + wᵀ𝐙` is best exactly when `𝐊w = 𝐤` and `c = m(x₀) − wᵀ𝐦`, with no assumption on the rank of 𝐊 ([`isBestAffinePredictor_iff`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/Simple.html#TauCeti.isBestAffinePredictor_iff)). A version for arbitrary square-integrable observations and predictand also holds ([`isBestAffinePredictor_iff_of_memLp`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/Simple.html#TauCeti.isBestAffinePredictor_iff_of_memLp)).
- **The column-space theorem**: the cross-covariance vector 𝐤 always lies in the column space of 𝐊, which is why the kriging equations are solvable even for singular 𝐊 ([`exists_obsCov_mulVec_eq_crossCov`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/Simple.html#TauCeti.exists_obsCov_mulVec_eq_crossCov)).
- **Existence and almost-sure uniqueness of the best predictor**: a best affine predictor exists for every second-order field, and any two agree almost surely even when their weights differ ([`exists_isBestAffinePredictor`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/Simple.html#TauCeti.exists_isBestAffinePredictor), [`IsBestAffinePredictor.ae_eq`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/Simple.html#TauCeti.IsBestAffinePredictor.ae_eq)).
- **The expansion of the mean squared error**: `E(Z(x₀) − c − wᵀ𝐙)² = (m(x₀) − c − wᵀ𝐦)² + k₀ − 2wᵀ𝐤 + wᵀ𝐊w`, the quadratic from which the other results follow ([`affineMSE_eq`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/Simple.html#TauCeti.affineMSE_eq)).

### Notable definitions and infrastructure

- **The best-affine-predictor predicate and its mean squared error** ([`IsBestAffinePredictor`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/Simple.html#TauCeti.IsBestAffinePredictor), [`affineMSE`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/Simple.html#TauCeti.affineMSE)) apply to arbitrary observations `Y` and predictand `ψ`, not only to values of one field. This is the setting that cokriging and the projection results will need.
- **The chosen predictor and its error** ([`bestAffineWeights`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/Simple.html#TauCeti.bestAffineWeights), [`predictionError`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/Simple.html#TauCeti.predictionError)) are proved best, with an error of mean zero. They give later layers a canonical predictor to refer to, determined up to null sets.
- **The kriging matrices** ([`obsCov`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/Simple.html#TauCeti.obsCov), [`crossCov`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/Simple.html#TauCeti.crossCov)) are in place. 𝐊 is proved positive semidefinite, and its quadratic form is identified with the variance of a linear combination. These are the inputs to the bordered systems of Layer 2.

### Roadmap coverage

Layer 1 is partial: §1.1 is complete, while §1.2 (orthogonality, Pythagoras, linearity in the predictand, the `L²` projection) and §1.3 (conditional mean as best predictor, and simple kriging as the conditional mean for Gaussian fields) have nothing yet. Layers 2 through 7 are untouched.

## The frontier

- **Orthogonality and the `L²` projection (§1.2)**: what remains is the orthogonality characterization, Pythagoras, linearity in the predictand, and the identification of the centred predictor with `Submodule.starProjection` onto the span of the centred observations. The covariance computation `Cov(Z(xᵢ), error) = (𝐤 − 𝐊w)ᵢ` follows directly from the §1.1 expansion.
- **Kriging as the conditional mean (§1.3)**: what remains is the decomposition `E(X − t)² = E Var(X | m) + E(E(X | m) − t)²`, and the theorem that for Gaussian fields with nonsingular 𝐊 the simple kriging predictor is `E(Z(x₀) | 𝐙)`. The roadmap says Tau Ceti's Gaussian conditioning supplies the conditional law.
- **Universal and ordinary kriging (Layer 2)**: unbiasedness under a linear trend, the bordered kriging system with its solvability and nonsingularity criterion, and the closed form through generalized least squares. This needs generalized least squares from GaussianLinearModels.
- **The likelihoods (Layer 5)**: the profile likelihood and restricted likelihood for `N(𝐗β, σ²R)`. This waits on §2.4 and on the Gaussian likelihood of GaussianLinearModels.
- **Matheron's estimator (Layer 6)**: this layer uses only the supplier roadmaps, so it can proceed in parallel with Layers 2–5.
