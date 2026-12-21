<!--tauceti-status:v1 {"roadmap":"CircularDataInference","to_sha":"5eceea9073037a033fd61c84f586d182422eb7f2","ts":"2026-12-16T20:11:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.1 monotonicity and range of A_d, 1.3 maximum likelihood, 1.4 Gaussian origin; only 1.2 maximum entropy is proved","state":"partial"},{"id":"Layer 2","remaining":"the Rayleigh limit (d/n)‖S‖² → χ²(d)","state":"untouched"},{"id":"Layer 3","remaining":"Kuiper's and Watson's statistics and their finite-sample theory 3.1–3.5","state":"untouched"},{"id":"Layer 4","remaining":"Watson's limit theorem and law, Kuiper's limit theorem","state":"untouched"}],"readme_sha":"f4967c49429c5f2de9d089b32f07781a913102baad31204e9a5942b976f051e3","roadmap":"CircularDataInference","to_sha":"5eceea9073037a033fd61c84f586d182422eb7f2"}-->
# Status: CircularDataInference

This file documents the status of the CircularDataInference roadmap up until `5eceea9` (2026-12-16T20:11:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The maximum-entropy theorem (1.2) is proved, and the mean resultant length is defined. Nothing else in the roadmap has started: the rest of Layer 1 (monotonicity of `A_d`, maximum likelihood, the Gaussian origin) is missing, and so are the Rayleigh test, Kuiper's and Watson's statistics and their limit laws.

### Named results

- **Maximum entropy of the von Mises–Fisher law.** For `κ ≥ 0`, every probability law on the unit sphere with mean vector `A_d(κ) m` has relative entropy from the uniform law at least that of the von Mises–Fisher law, with equality only at that law: [`klDiv_vonMisesFisherMeasure_le`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/VonMisesFisher/MaximumEntropy.html#TauCeti.Probability.klDiv_vonMisesFisherMeasure_le), with the equality case also stated separately as [`klDiv_eq_klDiv_vonMisesFisherMeasure_iff`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/VonMisesFisher/MaximumEntropy.html#TauCeti.Probability.klDiv_eq_klDiv_vonMisesFisherMeasure_iff).
- **The Pythagorean identity for relative entropy.** For such a law `P`, the divergence of `P` from the uniform law splits as its divergence from the von Mises–Fisher law plus that of the von Mises–Fisher law from the uniform law. This is the engine of the maximum-entropy proof: [`klDiv_uniformSphereMeasure_eq_klDiv_vonMisesFisherMeasure_add`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/VonMisesFisher/MaximumEntropy.html#TauCeti.Probability.klDiv_uniformSphereMeasure_eq_klDiv_vonMisesFisherMeasure_add).

### Notable definitions and infrastructure

- **The mean resultant length** `A_d(κ) = I_{d/2}(κ) / I_{d/2-1}(κ)`, [`vmfMeanResultantLength`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/VonMisesFisher/Moments.html#TauCeti.Probability.vmfMeanResultantLength). Its zero value is pinned down at `κ = 0`, and the mean formula [`integral_coe_vonMisesFisherMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/VonMisesFisher/Moments.html#TauCeti.Probability.integral_coe_vonMisesFisherMeasure) is stated in terms of it. This is the quantity in which both the maximum-entropy constraint and the likelihood equation `A_d(κ̂) = ‖S‖ / n` are written.
- **The von Mises–Fisher law as a tilt**, [`vonMisesFisherMeasure_eq_tilted`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/VonMisesFisher/MaximumEntropy.html#TauCeti.Probability.vonMisesFisherMeasure_eq_tilted): it is the uniform law tilted by `-κ (1 - ⟪m, x⟫)`. This connects the law to the Gibbs-measure relative-entropy identity, and the cumulant-generating-function route of 1.1 and 1.3 can use it too.

### Roadmap coverage

Layer 1 is partial. Of its milestones, 1.2 (maximum entropy) is done. 1.1 (the strict monotonicity of `A_d` and its range `[0, 1)`) is not in the tree, and neither is 1.3 (existence, uniqueness and form of the maximum likelihood estimate) or 1.4 (the Gaussian origin through a direction kernel). Searches found no `strictMonoOn_vmfMeanResultantLength`, `vmfLogLikelihood` or `vmfDirectionKernel`. Layers 2, 3 and 4 are untouched: the tree index has no Rayleigh limit, no Kuiper or Watson statistic (`kuiperStatistic`, `watsonU2`, `circleKuiper`) and no Watson limit law. Some supplier material is present, notably the Cramér–von Mises statistic and the probability-integral-transform machinery around it.

## The frontier

- **Monotonicity and range of the mean resultant length (1.1).** Prove that `A_d` is strictly increasing on `[0, ∞)` with image `[0, 1)`. The route runs through the derivatives of the cumulant generating function of `⟪m, ·⟫` under the uniform law. Both the mean formula and the tilt description are now in place for it.
- **Maximum likelihood (1.3).** Define the log-likelihood, then prove that a unique maximizer exists exactly when `0 < ‖S‖ < n` and that it is `m̂ = S / ‖S‖` with `A_d(κ̂) = ‖S‖ / n`. This is blocked on 1.1.
- **The Rayleigh limit (2.1).** Show that `(d / n) ‖X₁ + ⋯ + Xₙ‖²` converges in law to `χ²(d)` for uniform points. This is independent of Layer 1, but it needs MathematicalStatisticsAsymptotic's multivariate central limit theorem.
- **Kuiper's and Watson's statistics (3.1–3.5).** Define the statistics, then prove that they do not depend on the origin, the Cramér–von Mises relation, Kuiper's formula and the Fourier form of Watson's statistic. These need only the definitions and existing suppliers, so this layer can start at once.
- **The Gaussian origin (1.4).** Show that, conditionally on its norm, the direction of a Gaussian vector follows a von Mises–Fisher law. This needs nothing beyond the suppliers.
