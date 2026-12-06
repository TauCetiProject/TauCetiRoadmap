<!--tauceti-status:v1 {"roadmap":"MalliavinSteinAndFourthMoment","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the C¹ Stein classes with the total-variation and Kolmogorov bounds (§1.2), and the comparison of two centred Gaussian laws (§1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"the Breuer–Major theorem, the quadratic total-variation rate with Young's inequality on ℤ, and the Hermite-variation limit theorem","state":"partial"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"1347605a4ab3c84c6025a93a9c2ee93a03c93e81744bc9245f8e379165aac0fd","roadmap":"MalliavinSteinAndFourthMoment","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: MalliavinSteinAndFourthMoment

This file documents the status of the MalliavinSteinAndFourthMoment roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work has started at both ends of the roadmap. In Layer 1 the bounds on Stein solutions (§1.1) are done. In Layer 6 the Hermite rank and the covariance of fractional Gaussian noise are done. No headline theorem has landed yet: not the total-variation or Kolmogorov Stein bounds, the Malliavin–Stein bounds, the fourth moment theorem, or Breuer–Major. Layers 2–5 and 7 have not begun.

### Named results

- **The Stein equation in integrated form**: for any h integrable against the standard normal law, f_h(y) − f_h(x) is the integral from x to y of w f_h(w) + h(w) − E h(N). It needs no continuity of h, so f_h is locally absolutely continuous ([`steinSolution_sub_eq_integral`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Stein/Solution.html#TauCeti.Probability.steinSolution_sub_eq_integral)).
- **Stein bounds for indicator-type and half-line test functions**: for measurable h with values in [0, 1], |f_h| ≤ √(π/2) and f_h is 2-Lipschitz. For the indicator of (−∞, z], |f_h| ≤ √(2π)/4 and f_h is 1-Lipschitz ([`abs_steinSolution_le_of_mem_Icc`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Stein/Bounds.html#TauCeti.Probability.abs_steinSolution_le_of_mem_Icc), [`steinSolution_indicator_Iic`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Stein/Bounds.html#TauCeti.Probability.steinSolution_indicator_Iic)).
- **Mills' inequality**: |w|(1 − Φ(|w|))/φ(w) ≤ 1 bounds the standard Gaussian tail ratio, and it is the estimate behind the Stein bounds ([`abs_mul_one_sub_cdf_abs_div_gaussianPDFReal_le`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Cdf.html#TauCeti.Probability.abs_mul_one_sub_cdf_abs_div_gaussianPDFReal_le)).
- **Positivity of fractional Gaussian noise**: for 0 ≤ H ≤ 1, ρ_H is a positive semidefinite function on ℤ. It is proved through the conditional negative semidefiniteness of ‖x − y‖^α for 0 ≤ α ≤ 2 ([`fgnCov_posSemidef`](https://taucetiproject.org/docs/TauCeti/Probability/BreuerMajor/FractionalGaussianNoise.html#TauCeti.fgnCov_posSemidef), [`Matrix.condNegSemidef_norm_sub_rpow`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Kernel/NormRpow.html#Matrix.condNegSemidef_norm_sub_rpow)).
- **Summability of powers of ρ_H**: for H ≤ 1 and q ≥ 1, ∑_v |ρ_H(v)|^q < ∞ exactly when H < 1 − 1/(2q) or H = 1/2. These are the hypotheses of the Hermite-variation limit theorem ([`summable_abs_fgnCov_pow_iff`](https://taucetiproject.org/docs/TauCeti/Probability/BreuerMajor/FractionalGaussianNoise.html#TauCeti.summable_abs_fgnCov_pow_iff)).

### Notable definitions and infrastructure

- **Hermite coefficients and rank**: a_q = (1/q!) ∫ f He_q dγ, and the least q ≥ 1 with a_q ≠ 0. The sanity checks are proved: He_q has rank q and |x| − √(2/π) has rank 2. This gives Breuer–Major its hypothesis ([`hermiteRank`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Hermite/Rank.html#TauCeti.hermiteRank), [`hermiteRank_abs_sub`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Hermite/Rank.html#TauCeti.hermiteRank_abs_sub)).
- **The covariance of fractional Gaussian noise**: ρ_H(v) = (|v + 1|^(2H) + |v − 1|^(2H) − 2|v|^(2H))/2. It reduces to white noise at H = 1/2, and its asymptotics come from a mean value theorem for second differences ([`fgnCov`](https://taucetiproject.org/docs/TauCeti/Probability/BreuerMajor/FractionalGaussianNoise.html#TauCeti.fgnCov)).
- **The almost-everywhere Stein equation**: for every integrable h, f_h′(w) = w f_h(w) + h(w) − E h(N) at almost every w. With the Lipschitz criterion built on it, this is what the averaging argument for the Kolmogorov class will use ([`ae_hasDerivAt_steinSolution`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Stein/Solution.html#TauCeti.Probability.ae_hasDerivAt_steinSolution)).

### Roadmap coverage

Layer 1 is partial: §1.1 is done, but the C¹ Stein classes and the bounds through them (§1.2) and the comparison of two centred Gaussian laws (§1.3) are open. Layer 6 is partial. The Hermite coefficients and rank with their sanity checks are done, as are the four fractional-Gaussian-noise facts of §6.3 (covariance, white noise, positivity, summability), the last two on slightly wider ranges of H than stated. Still open are the Breuer–Major theorem, the quadratic total-variation rate of §6.2 with its Young inequality on ℤ, and the Hermite-variation limit theorem. Nothing has landed for Layers 2, 3, 4, 5 or 7. All of them depend on the Malliavin calculus of WienerChaosAndMalliavinCalculus, and Layer 7 also needs the Malliavin–Stein bounds of §2.2.

## The frontier

- **Stein classes and the bounds without densities (§1.2)**: define the total-variation and Kolmogorov C¹ classes, then prove that `tvDist` to N(0, v) and the pointwise cdf error are bounded by suprema over them. §1.1 supplies every ingredient on the Stein side.
- **Total variation between centred Gaussian laws (§1.3)**: the bound 4|v₁ − v₂|/max(v₁, v₂). It follows from §1.2 together with the one-dimensional Stein identity of MathematicalStatisticsFoundations §4.4.
- **Young's inequality on ℤ with exponents (4/3, 4/3; 2)**: an elementary Hölder-and-Tonelli argument with no Malliavin prerequisites, and the only missing ingredient of §6.2 outside Layers 2 and 4.
- **The Breuer–Major theorem and Hermite variations (§§6.1, 6.3)**: the definitions and summability hypotheses are in place. The limit theorems still wait on the chaotic central limit theorem of §5.3, and so on Layers 2, 4 and 5.
- **The Malliavin–Stein bounds (Layer 2)**: these gate Layers 4–7. They are blocked on the derivative, divergence and pseudo-inverse of WienerChaosAndMalliavinCalculus, which this roadmap consumes.
