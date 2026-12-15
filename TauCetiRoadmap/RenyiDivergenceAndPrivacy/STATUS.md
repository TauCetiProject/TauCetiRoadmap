<!--tauceti-status:v1 {"roadmap":"RenyiDivergenceAndPrivacy","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772","ts":"2026-12-13T22:06:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the limit at order 1 from below (tendsto_renyiDiv_nhdsLT_one) and monotonicity in the order (renyiDiv_le_renyiDiv_of_le), including D_α ≤ KL for α \u003c 1","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"50ae256ee8e66b47f7e5aba44b7e932608e22982ebe59ba8471193a69ec4e473","roadmap":"RenyiDivergenceAndPrivacy","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772"}-->
# Status: RenyiDivergenceAndPrivacy

This file documents the status of the RenyiDivergenceAndPrivacy roadmap up until `ef762a2` (2026-12-13T22:06:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: the Hellinger integral and the Rényi divergence are in place with positivity, the infinite-value criteria and the Gaussian formula. Layer 2 is partial, with the limit at order 1 from above and the bound of relative entropy by every higher order, but not yet the limit from below or monotonicity in the order. Layers 3 and 4 (data processing, products, the chain bound and Rényi differential privacy) have not begun.

### Named results

- **The Gaussian formula** — for Gaussian laws with a common nonzero variance v, D_α(N(m₀, v) ‖ N(m₁, v)) = α(m₀ − m₁)²/(2v), proved for every order α ≠ 1 (van Erven–Harremoës (10); Mironov, Proposition 7); [`renyiDiv_gaussianReal`](https://taucetiproject.org/docs/TauCeti/InformationTheory/RenyiDivergence/Gaussian.html#TauCeti.renyiDiv_gaussianReal).
- **Positivity** — for probability measures and an order α, D_α(P ‖ Q) = 0 exactly when P = Q (van Erven–Harremoës, Theorem 8); [`renyiDiv_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/InformationTheory/RenyiDivergence/Basic.html#TauCeti.renyiDiv_eq_zero_iff).
- **The limit at order 1 from above** — D_α(P ‖ Q) tends to the Kullback–Leibler divergence as α decreases to 1, provided the latter is infinite or some higher order has finite divergence, the roadmap's exact hypothesis; [`tendsto_renyiDiv_nhdsGT_one`](https://taucetiproject.org/docs/TauCeti/InformationTheory/RenyiDivergence/LogLikelihoodRatio.html#TauCeti.tendsto_renyiDiv_nhdsGT_one).
- **Relative entropy below the higher orders** — KL(P ‖ Q) ≤ D_β(P ‖ Q) for every β > 1, even when the left side is infinite: the upper half of the comparison D_α ≤ KL ≤ D_β of 2.2; [`klDiv_le_renyiDiv`](https://taucetiproject.org/docs/TauCeti/InformationTheory/RenyiDivergence/LogLikelihoodRatio.html#TauCeti.klDiv_le_renyiDiv).
- **The singularity criterion below order 1** — for 0 < α < 1, D_α(P ‖ Q) = ∞ exactly when P and Q are mutually singular (van Erven–Harremoës, Theorem 24); [`renyiDiv_eq_top_iff_mutuallySingular`](https://taucetiproject.org/docs/TauCeti/InformationTheory/RenyiDivergence/Basic.html#TauCeti.renyiDiv_eq_top_iff_mutuallySingular).

### Notable definitions and infrastructure

- **The Hellinger integral** [`hellingerIntegral`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Hellinger/Integral.html#TauCeti.hellingerIntegral) — ∫ p^α q^(1−α) against P + Q with ℝ≥0∞-valued powers, so the conventions at 0 and ∞ come for free. It [does not depend on the dominating measure](https://taucetiproject.org/docs/TauCeti/InformationTheory/Hellinger/Integral.html#TauCeti.hellingerIntegral_eq_lintegral), which is what the product and chain-bound computations of Layer 3 will need.
- **The Rényi divergence** [`renyiDiv`](https://taucetiproject.org/docs/TauCeti/InformationTheory/RenyiDivergence/Basic.html#TauCeti.renyiDiv) — the logarithm of the Hellinger integral over α − 1, set to ∞ when the integral is 0 or ∞; for probability measures [its real value is exactly log H/(α − 1)](https://taucetiproject.org/docs/TauCeti/InformationTheory/RenyiDivergence/Basic.html#TauCeti.toReal_renyiDiv), with no truncation.
- **The log-likelihood-ratio form** — the Hellinger integral is the exponential moment of the log-likelihood ratio under P, so [the divergence is its cumulant-generating function divided by α − 1](https://taucetiproject.org/docs/TauCeti/InformationTheory/RenyiDivergence/LogLikelihoodRatio.html#TauCeti.renyiDiv_eq_ofReal_cgf_div). This is the bridge to Mathlib's Kullback–Leibler divergence.

### Roadmap coverage

Layer 1 is done. 1.1 has the full API, including the vanishing criterion and skew symmetry. 1.2 has the definition, the absence of truncation, [the conditional-law example](https://taucetiproject.org/docs/TauCeti/InformationTheory/RenyiDivergence/Basic.html#TauCeti.renyiDiv_cond), skew symmetry and [the infinite value above order 1 without absolute continuity](https://taucetiproject.org/docs/TauCeti/InformationTheory/RenyiDivergence/Basic.html#TauCeti.renyiDiv_eq_top_of_not_absolutelyContinuous). Both comparisons of the remark are there: the integral [is the Hellinger affinity at order 1/2](https://taucetiproject.org/docs/TauCeti/InformationTheory/Hellinger/Integral.html#TauCeti.hellingerIntegral_one_half), and [1 + χ² at order 2](https://taucetiproject.org/docs/TauCeti/InformationTheory/ChiSquaredDivergence/Basic.html#TauCeti.one_add_chiSqDiv_eq_hellingerIntegral). 1.3 and 1.4 are proved. Layer 2 is partial: 2.1 has the limit from above but not the limit from below, and 2.2 has only KL ≤ D_β for β > 1, not monotonicity in the order or D_α ≤ KL for α < 1. Layers 3 and 4 are untouched: the tree index holds no data-processing, product or chain-bound statement for the Rényi divergence, and no Rényi differential privacy.

## The frontier

- **The limit from below (2.1)** — D_α → KL as α increases to 1, with no hypothesis. The Hellinger integral is dominated by p + q below order 1, so dominated convergence gives its limit P(q > 0).
- **Monotonicity in the order (2.2)** — α ↦ D_α nondecreasing, by Jensen's inequality on each side of 1; crossing 1 needs the limit from below, since KL ≤ D_β for β > 1 is already proved.
- **Products and data processing (3.2, 3.1)** — these need only Layer 1. Multiplicativity of the Hellinger integral over products follows from the independence of the dominating measure, and with the Gaussian formula it gives the divergence behind the Gaussian mechanism (4.4). Data processing needs Jensen for conditional expectations.
- **The conversion to (ε, δ) bounds (4.1)** — needs only Layer 1 and Hölder's inequality, so it is reachable now.
- **The chain bound and Rényi differential privacy (3.3, 4.2–4.4)** — the chain bound uses Mathlib's jointly measurable kernel densities, hence the countability hypothesis; the privacy definition, post-processing, adaptive composition and the Gaussian mechanism follow from 3.1–3.3.
