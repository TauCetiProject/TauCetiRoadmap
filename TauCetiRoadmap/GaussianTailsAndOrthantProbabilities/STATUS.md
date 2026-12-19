<!--tauceti-status:v1 {"roadmap":"GaussianTailsAndOrthantProbabilities","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760","ts":"2026-12-14T02:32:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"millsRatio and gaussianHazard, the comparison lemma, strict decrease and convexity of R (1.1), hazard derivative bounds and strict log-concavity (1.2)","state":"untouched"},{"id":"Layer 2","remaining":"bivariateNormalCdf/PDF and the Fubini formula; Owen's formula (2.1), Plackett (2.2), Fréchet endpoints (2.3), trivariate (2.5) and equicorrelated (2.6) orthants","state":"partial"}],"readme_sha":"c209510e3c16ecb4fb1bb4f043186e2df22b81efc94e30f10d3731b0f0f7c69e","roadmap":"GaussianTailsAndOrthantProbabilities","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760"}-->
# Status: GaussianTailsAndOrthantProbabilities

This file documents the status of the GaussianTailsAndOrthantProbabilities roadmap up until `2255146` (2026-12-14T02:32:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2 has begun: Sheppard's quadrant formula is proved for every correlation `|ρ| ≤ 1`, along with the correlation matrix and the representation of the bivariate normal law. The rest of Layer 2 is open: the bivariate distribution function, Owen's formula, Plackett's identity, the Fréchet endpoints and the trivariate and equicorrelated orthant formulas. Layer 1, on the Mills ratio and the hazard rate, has not begun.

### Named results

- **Sheppard's quadrant formula**: a centred normal pair with unit variances and correlation `ρ`, `|ρ| ≤ 1`, has both coordinates positive with probability `1/4 + arcsin ρ/(2π)`. This is roadmap target 2.4, under the README's own name, [`measureReal_quadrant_multivariateGaussian`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Bivariate.html#TauCeti.Probability.measureReal_quadrant_multivariateGaussian).
- **The mixed quadrant**: under the same law, `P(X₀ < 0 < X₁) = 1/4 − arcsin ρ/(2π)`. This is the opposite-signs probability that the counting argument for the trivariate formula uses ([`measureReal_neg_pos_quadrant_multivariateGaussian`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Bivariate.html#TauCeti.Probability.measureReal_neg_pos_quadrant_multivariateGaussian)).

### Notable definitions and infrastructure

- **The bivariate correlation matrix** `!![1, ρ; ρ, 1]` ([`corrMatrix2`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Bivariate.html#TauCeti.Probability.corrMatrix2)). It is [positive semidefinite exactly when `|ρ| ≤ 1`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Bivariate.html#TauCeti.Probability.posSemidef_corrMatrix2_iff). That is the hypothesis every Layer 2 statement needs to avoid Mathlib's point-mass convention.
- **The Cholesky representation**: the law `multivariateGaussian 0 (corrMatrix2 ρ)` is the image of the planar standard Gaussian under `(x, z) ↦ (x, ρx + √(1 − ρ²) z)` ([`map_stdGaussian_eq_multivariateGaussian_corrMatrix2`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Bivariate.html#TauCeti.Probability.map_stdGaussian_eq_multivariateGaussian_corrMatrix2)). It is the starting point for the Fubini formula `Φ₂(h, k; ρ) = ∫_(−∞)^h φ(x) Φ((k − ρx)/s) dx` that the routes of 2.1 and 2.2 use. That integral formula has not been proved.

### Roadmap coverage

Layer 1 is untouched. The tree index has no normal-law `millsRatio` or `gaussianHazard`, and nothing on the strict decrease or strict convexity of the Mills ratio or the strict log-concavity of `Φ` and `1 − Φ`. The library's existing non-strict and half-line Mills bounds, which the README lists as supplied, do not count towards it. Layer 2 is partial. Of §2.0, `corrMatrix2` and the representation are done, but `bivariateNormalCdf` and `bivariateNormalPDF` are not defined. §2.4 is done. §§2.1, 2.2, 2.3, 2.5 and 2.6 have no matching declarations in the index.

## The frontier

- **The bivariate distribution function and density (§2.0)**: define `bivariateNormalCdf` and `bivariateNormalPDF`, then prove the Fubini formula from the existing Cholesky representation. Every remaining bivariate target except 2.4 is stated in terms of these.
- **The trivariate orthant formula (§2.5)**: `1/8 + (arcsin C₀₁ + arcsin C₀₂ + arcsin C₁₂)/(4π)` for a positive semidefinite unit-diagonal `C`. Its only roadmap prerequisite, 2.4, is in place, along with the mixed-quadrant result. What remains is restricting to coordinate pairs, negation symmetry and the sign-counting argument.
- **The equicorrelated orthant (§2.6)**: probability `1/(n + 1)` at all correlations `1/2`. It depends on no other target, only on affine images of the standard Gaussian and permutation invariance.
- **Owen's formula on `k = 0` and Plackett's identity (§§2.1, 2.2)**: both wait on the §2.0 integral representation. 2.1 then follows from the library's skew-normal integral, and 2.2 needs differentiation under the integral sign. The Fréchet endpoints and strict monotonicity in `ρ` (§2.3) come after 2.2.
- **The Mills ratio and hazard rate (Layer 1)**: define `millsRatio` and `gaussianHazard`, prove the comparison lemma with the strict bounds (b) and (c) on the whole line, then 1.1 and 1.2. This layer does not depend on Layer 2.
