<!--tauceti-status:v1 {"roadmap":"RealZerosOfRandomPolynomials","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"zeroIntensity and the Edelman–Kostlan formulas 1.1 and 1.2; blocked on the exact Gaussian Kac–Rice formula of GaussianFieldsSupremaAndExcursions §5.4","state":"partial"},{"id":"Layer 2","remaining":"Kac's formula (2.1) and the limit of E Nₙ − (2/π) log n (2.2); needs 1.1","state":"untouched"},{"id":"Layer 3","remaining":"Kostlan's √n (3.1) and the Shub–Smale theorem (3.2)","state":"untouched"},{"id":"Layer 4","remaining":"constant zero density of random trigonometric sums (4.1); needs 1.1","state":"untouched"},{"id":"Layer 5","remaining":"the zero densities of 5.3 (standard normal coefficients) and 5.4 (variances 1/k!); need the Gaussian Kac–Rice formula","state":"partial"}],"readme_sha":"a29b6aff46bbab59c316a2f214189bfba5c396b261b120caf20caf0d45a4a0e3","roadmap":"RealZerosOfRandomPolynomials","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: RealZerosOfRandomPolynomials

This file documents the status of the RealZerosOfRandomPolynomials roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The foundations of Layer 5 are done: §5.1 shows that almost sure limits of Gaussian processes are Gaussian, and §5.2 shows that Gaussian random power series converge and are Gaussian. Layer 1 has its Gram expression but none of its zero-count formulas. The zero densities in Layers 1–5 still wait on an exact Gaussian Kac–Rice formula, so Layers 2–4 have not begun.

### Named results

- **Gaussian random power series** — if independent `a k` have laws `N(0, c k)` and `∑ c k r^{2k} < ∞` for every `r < R`, then almost surely `∑ a k tᵏ` converges for every `|t| < R` at once, its sum is a Gaussian process there, and its covariance is `∑ c k (s t)ᵏ` ([`randomPowerSeries_isGaussianProcess`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Series.html#TauCeti.Probability.randomPowerSeries_isGaussianProcess)).
- **Almost sure limits of Gaussian processes are Gaussian** — if Gaussian processes converge almost surely at every index, the limit is a Gaussian process, with no centring or nondegeneracy required ([`isGaussianProcess_of_ae_tendsto`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Limit.html#ProbabilityTheory.isGaussianProcess_of_ae_tendsto)).
- **Gaussian series are Gaussian** — if a series of jointly Gaussian variables with index-dependent coefficients converges almost surely at every index, the sums form a Gaussian process ([`IsGaussianProcess.tsum_mul`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Series.html#ProbabilityTheory.IsGaussianProcess.tsum_mul)). For independent terms, the covariance of two such sums is computed term by term ([`hasSum_covariance_tsum_mul`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Series.html#TauCeti.Probability.hasSum_covariance_tsum_mul)).
- **Limits of real Gaussian laws are Gaussian** — if the characteristic functions of `N(mₙ, vₙ)` converge pointwise to that of a measure `μ`, then the means and variances converge and `μ` is the limiting Gaussian ([`exists_tendsto_and_eq_gaussianReal_of_tendsto_charFun`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Limit.html#ProbabilityTheory.exists_tendsto_and_eq_gaussianReal_of_tendsto_charFun)).

### Notable definitions and infrastructure

- **The Edelman–Kostlan Gram expression.** [`zeroGram`](https://taucetiproject.org/docs/TauCeti/Probability/RandomPolynomial/ZeroGram.html#Matrix.zeroGram) is `q(v, v) q(w, w) − q(v, w)²`, where `v` and `w` are the values and derivatives of the functions. It is nonnegative when the covariance is positive semidefinite. The 2×2 covariance of value and derivative is [positive definite exactly when it is positive](https://taucetiproject.org/docs/TauCeti/Probability/RandomPolynomial/ZeroGram.html#Matrix.PosSemidef.posDef_transpose_mul_mul_valueDerivMatrix_iff), which is the nondegeneracy hypothesis that §1.1's route must check.
- **Almost sure convergence of random power series from second moments.** [`ae_summable_mul_pow`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/InfiniteSum.html#MeasureTheory.ae_summable_mul_pow) gives convergence at every radius below `R` at once. §§5.3–5.4 need this kind of convergence before they can treat the series as an analytic random field.

### Roadmap coverage

Layer 5 is partial. §§5.1 and 5.2 are done. §5.3 (intensity `1/(π(1 − t²))` for standard normal coefficients) and §5.4 (constant intensity `1/π` for variances `1/k!`) are open. Layer 1 is partial. The Gram expression of §1.1 and its positivity facts are in place. `zeroIntensity`, the one-variable formula `lintegral_encard_zeros_eq`, and all of §1.2 (`fubiniStudyPullback`, `lintegral_encard_commonZeros_eq`) are absent from the tree index. Layers 2–4 are untouched. I searched the index for Kac's intensity and constant, Kostlan polynomials, the Shub–Smale count and random trigonometric sums and found none of them. The supplier side has a [Kac–Rice upper bound](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/Excursion/KacRice/UpperBound.html#TauCeti.lintegral_encard_levelSet_le), but not the equality `lintegral_encard_levelSet_gaussian` that every route here uses. The Wishart determinant moments that §§1.2 and 3.2 need are present ([`integral_rpow_det_nonsingularWishartMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Wishart/Determinant.html#TauCeti.Probability.integral_rpow_det_nonsingularWishartMeasure)).

## The frontier

- **The Edelman–Kostlan formula in one variable (§1.1).** What remains is `zeroIntensity` and the mean zero count on Borel sets. The Gram expression and the nondegeneracy criterion are ready. The blocker is the exact Gaussian Kac–Rice formula of GaussianFieldsSupremaAndExcursions §5.4, of which only an upper bound is in the tree.
- **Zero densities of Gaussian power series (§§5.3–5.4).** §5.2 now supplies convergence, Gaussianity and the kernels `1/(1 − s t)` and `e^{s t}`. What remains is the passage to measurable versions of the coefficients, the joint Gaussianity of the series and its derivative, and the same Kac–Rice formula.
- **Random trigonometric sums and Kostlan's `√n` (§§4.1, 3.1).** Once §1.1 holds, each is a short covariance computation.
- **Kac's formula and its logarithmic asymptotics (§§2.1–2.2).** These need §1.1, then a dominated-convergence argument for `Eₙ − (2/π) log n → kacConstant`.
- **The Edelman–Kostlan formula for systems and the Shub–Smale theorem (§§1.2, 3.2).** These need the supplier formula and its coordinate-derivative conventions (§6.3 there). The Wishart moments are already in place.
