<!--tauceti-status:v1 {"roadmap":"GaussianTailsAndOrthantProbabilities","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8","ts":"2026-12-29T08:54:21Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"}],"readme_sha":"c209510e3c16ecb4fb1bb4f043186e2df22b81efc94e30f10d3731b0f0f7c69e","roadmap":"GaussianTailsAndOrthantProbabilities","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8"}-->
# Status: GaussianTailsAndOrthantProbabilities

This file documents the status of the GaussianTailsAndOrthantProbabilities roadmap up until `6eb5ff9` (2026-12-29T08:54:21Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap is complete. Every definition and all eight target theorems of both layers are in the tree. Layer 1 covers the whole-line shape of the Mills ratio and the hazard rate. Layer 2 covers the bivariate distribution function, with Owen's formula, Plackett's identity and the concordance ordering, together with Sheppard's quadrant formula and the trivariate and equicorrelated orthant formulas.

### Named results

- **Shape of the Mills ratio and the hazard rate**: `R = (1 − Φ)/φ` is strictly decreasing ([`strictAnti_millsRatio`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/MillsRatio.html#TauCeti.Probability.strictAnti_millsRatio)) and strictly convex on all of `ℝ`. The hazard rate `λ = 1/R` has derivative `λ(λ − x)`, which lies strictly between `0` and `1` ([`gaussianHazard_mul_sub_lt_one`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/MillsRatio.html#TauCeti.Probability.gaussianHazard_mul_sub_lt_one)), so both `Φ` and `1 − Φ` are strictly log-concave.
- **Plackett's identity**: for `|ρ| < 1`, the derivative of `Φ₂(h, k; ρ)` in `ρ` is the bivariate normal density at `(h, k)` ([`hasDerivAt_bivariateNormalCdf`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Bivariate/Plackett.html#TauCeti.Probability.hasDerivAt_bivariateNormalCdf)).
- **Concordance ordering and the Fréchet endpoints**: at every pair of thresholds, `ρ ↦ Φ₂(h, k; ρ)` increases strictly on `[−1, 1]`, from `max(Φ(h) + Φ(k) − 1, 0)` at `ρ = −1` to `Φ(min(h, k))` at `ρ = 1` ([`strictMonoOn_bivariateNormalCdf_and_endpoints`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Bivariate/Concordance.html#TauCeti.Probability.strictMonoOn_bivariateNormalCdf_and_endpoints)).
- **Sheppard's quadrant formula**: a centred normal pair with unit variances and correlation `ρ`, `|ρ| ≤ 1`, has both coordinates positive with probability `1/4 + arcsin ρ/(2π)` ([`measureReal_quadrant_multivariateGaussian`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Bivariate/Basic.html#TauCeti.Probability.measureReal_quadrant_multivariateGaussian)).
- **The trivariate orthant formula**: for any positive semidefinite `3 × 3` correlation matrix `C`, singular or not, the positive orthant has probability `1/8 + (arcsin C₀₁ + arcsin C₀₂ + arcsin C₁₂)/(4π)` ([`measureReal_orthant_multivariateGaussian_fin_three`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Trivariate.html#TauCeti.Probability.measureReal_orthant_multivariateGaussian_fin_three)). With all correlations `1/2`, the `n`-dimensional orthant has probability `1/(n + 1)` ([`measureReal_orthant_multivariateGaussian_equicorr_half`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Orthant.html#TauCeti.Probability.measureReal_orthant_multivariateGaussian_equicorr_half)).

### Notable definitions and infrastructure

- **The bivariate distribution function** `Φ₂(h, k; ρ)` ([`bivariateNormalCdf`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Bivariate/Basic.html#TauCeti.Probability.bivariateNormalCdf)) is defined on Mathlib's multivariate Gaussian. For `|ρ| < 1` it equals the one-dimensional integral `∫_(−∞)^h φ(x) Φ((k − ρx)/√(1 − ρ²)) dx` ([`bivariateNormalCdf_eq_integral`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Bivariate/Basic.html#TauCeti.Probability.bivariateNormalCdf_eq_integral)). Owen's formula on `k = 0` and Plackett's identity both start from this representation.
- **Continuity in the correlation**: `ρ ↦ Φ₂(h, k; ρ)` is continuous on the closed interval `[−1, 1]`, including at the two singular laws ([`continuousOn_bivariateNormalCdf`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Bivariate/Concordance.html#TauCeti.Probability.continuousOn_bivariateNormalCdf)). This is what carries strict monotonicity from the open interval out to the Fréchet endpoints.
- **The Mills-ratio comparison lemma**: a strict subsolution of `R′ = xR − 1` that is bounded above lies below `R` ([`lt_millsRatio_of_hasDerivAt`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/MillsRatio.html#TauCeti.Probability.lt_millsRatio_of_hasDerivAt)). It gives the strict whole-line bounds `R(x) > x/(1 + x²)` and `R(x) > (√(x² + 4) − x)/2`.

### Roadmap coverage

Both layers are done. Layer 1 has §1.0 through §1.2, with each two-part target split into separate theorems. Layer 2 has §2.0 (the correlation matrix, `Φ₂`, the density and the integral representation), [Owen's formula on `k = 0`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Bivariate/Basic.html#TauCeti.Probability.bivariateNormalCdf_zero_right_eq_owensT) (§2.1), Plackett's identity for `Φ₂` itself (§2.2), the concordance ordering with the Fréchet endpoints (§2.3), and §§2.4–2.6. The README's checks for §2.2 are formalised as examples. The derivative of Sheppard's value at the origin agrees with Plackett's identity, and `Φ₂(0, 0; ·)` is not differentiable at `ρ = 1`.

## The frontier

- **Nothing remains within scope.** All targets of the README are proved. The README itself lists the natural extensions as out of scope: Slepian's inequality in general dimension, strict convexity of the hazard rate, Owen's general formula for `Φ₂(h, k; ρ)`, the tetrachoric series, orthant probabilities in dimension four and higher with general correlations, and multivariate Mills ratios.
