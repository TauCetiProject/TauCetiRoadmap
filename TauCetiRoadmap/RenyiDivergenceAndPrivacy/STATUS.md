<!--tauceti-status:v1 {"roadmap":"RenyiDivergenceAndPrivacy","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"monotonicity in the order (renyiDiv_le_renyiDiv_of_le), including D_α ≤ KL for α \u003c 1","state":"partial"},{"id":"Layer 3","remaining":"the chain bound for composition-products with different kernels (renyiDiv_compProd_le, 3.3)","state":"partial"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"50ae256ee8e66b47f7e5aba44b7e932608e22982ebe59ba8471193a69ec4e473","roadmap":"RenyiDivergenceAndPrivacy","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: RenyiDivergenceAndPrivacy

This file documents the status of the RenyiDivergenceAndPrivacy roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done. Layer 2 has both limits at order 1 and lacks only monotonicity in the order. Layer 3 has data processing and additivity over products but not the chain bound for composition-products. Layer 4, Rényi differential privacy, has not begun.

### Named results

- **The data processing inequality** — a Markov kernel does not increase the Rényi divergence of probability measures: D_α(κ ∘ P ‖ κ ∘ Q) ≤ D_α(P ‖ Q) (van Erven–Harremoës, Theorem 1). The same holds for measurable maps, and for finite measures at nonnegative orders. [`renyiDiv_comp_right_le`](https://taucetiproject.org/docs/TauCeti/InformationTheory/RenyiDivergence/DataProcessing.html#TauCeti.renyiDiv_comp_right_le).
- **Additivity over products** — for probability measures at every real order, the divergence of a finite product is the sum of the divergences of its factors (van Erven–Harremoës, Theorem 28). [`renyiDiv_pi`](https://taucetiproject.org/docs/TauCeti/InformationTheory/RenyiDivergence/Prod.html#TauCeti.renyiDiv_pi).
- **The Kullback–Leibler limits at order 1** — as α increases to 1, D_α(P ‖ Q) tends to KL(P ‖ Q), finite or not, with no hypothesis. As α decreases to 1 it does so under the roadmap's hypothesis: KL is infinite, or some higher order is finite (van Erven–Harremoës, Theorem 5). [`tendsto_renyiDiv_nhdsLT_one`](https://taucetiproject.org/docs/TauCeti/InformationTheory/RenyiDivergence/Limit.html#TauCeti.tendsto_renyiDiv_nhdsLT_one), [`tendsto_renyiDiv_nhdsGT_one`](https://taucetiproject.org/docs/TauCeti/InformationTheory/RenyiDivergence/LogLikelihoodRatio.html#TauCeti.tendsto_renyiDiv_nhdsGT_one).
- **The Gaussian formula** — for Gaussian laws with a common nonzero variance v, D_α(N(m₀, v) ‖ N(m₁, v)) = α(m₀ − m₁)²/(2v) at every order α ≠ 1. [`renyiDiv_gaussianReal`](https://taucetiproject.org/docs/TauCeti/InformationTheory/RenyiDivergence/Gaussian.html#TauCeti.renyiDiv_gaussianReal).
- **Positivity** — for probability measures and an order α, D_α(P ‖ Q) = 0 exactly when P = Q (van Erven–Harremoës, Theorem 8). [`renyiDiv_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/InformationTheory/RenyiDivergence/Basic.html#TauCeti.renyiDiv_eq_zero_iff).

### Notable definitions and infrastructure

- **The Hellinger integral** [`hellingerIntegral`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Hellinger/Integral.html#TauCeti.hellingerIntegral) — ∫ p^α q^(1−α) against P + Q, with powers taken in ℝ≥0∞. Every Rényi statement so far is proved through it. It [does not depend on the dominating measure](https://taucetiproject.org/docs/TauCeti/InformationTheory/Hellinger/Integral.html#TauCeti.hellingerIntegral_eq_lintegral), is [multiplicative over products](https://taucetiproject.org/docs/TauCeti/InformationTheory/Hellinger/Prod.html#TauCeti.hellingerIntegral_prod), and is monotone under maps in the direction the order dictates.
- **The Rényi divergence** [`renyiDiv`](https://taucetiproject.org/docs/TauCeti/InformationTheory/RenyiDivergence/Basic.html#TauCeti.renyiDiv) — the logarithm of the Hellinger integral divided by α − 1, set to ∞ when the integral is 0 or ∞. For probability measures [nothing is lost to truncation](https://taucetiproject.org/docs/TauCeti/InformationTheory/RenyiDivergence/Basic.html#TauCeti.toReal_renyiDiv).
- **Jensen for image densities, integrated** [`ConvexOn.integral_comp_rnDeriv_map_le`](https://taucetiproject.org/docs/TauCeti/InformationTheory/KullbackLeibler/DataProcessing.html#ConvexOn.integral_comp_rnDeriv_map_le) — for a convex f, ∫ f of the density of the image laws is at most ∫ f(dμ/dν). It is the f-divergence form of data processing, from which the Hellinger and Rényi inequalities follow.

### Roadmap coverage

**Layer 1 is done.** It has the Hellinger integral with its full API, the divergence with its conditional-law example and skew symmetry, positivity, the singularity criterion below order 1 and the Gaussian formula.

**Layer 2 is partial.** 2.1 is complete, with both limits. 2.2 has only [KL ≤ D_β for β > 1](https://taucetiproject.org/docs/TauCeti/InformationTheory/RenyiDivergence/LogLikelihoodRatio.html#TauCeti.klDiv_le_renyiDiv). The tree index holds neither monotonicity in the order nor D_α ≤ KL for α < 1.

**Layer 3 is partial.** 3.1 and 3.2 are done, including the finite product form. For 3.3, the index has only the case of a common kernel: [the joint laws have the divergence of the marginals](https://taucetiproject.org/docs/TauCeti/InformationTheory/RenyiDivergence/DataProcessing.html#TauCeti.renyiDiv_compProd_left). The chain bound D_α(μ ⊗ κ ‖ ν ⊗ η) ≤ D_α(μ ‖ ν) + c for different kernels is not there.

**Layer 4 is untouched.** The index has no Rényi differential privacy, no probability-preservation or (ε, δ) conversion bound, and no Gaussian mechanism.

## The frontier

- **Monotonicity in the order (2.2)** — α ↦ D_α is nondecreasing, by Jensen's inequality on each side of 1. Both limits at 1 and KL ≤ D_β are proved, so the only remaining crossing piece is D_α ≤ KL for α < 1, which follows from the limit from below once the same-side monotonicity is in place.
- **The conversion to (ε, δ) bounds (4.1)** — probability preservation by Hölder's inequality, then Mironov's two-case bound. It needs only Layer 1, so it is reachable now.
- **Rényi differential privacy and the Gaussian mechanism (4.2, 4.4)** — the definition and post-processing follow from data processing. The Gaussian mechanism's curve α Δ²/(2v) follows from the finite product formula and the Gaussian formula, both now proved. Monotonicity of privacy in the order waits on 2.2.
- **The chain bound (3.3)** — the joint Hellinger integral is written with Mathlib's jointly measurable kernel density, which is where the hypothesis that the base space is countable or the target countably generated enters. The same-kernel case is already proved.
- **Adaptive composition (4.3)** — follows directly from the chain bound and the privacy definition.
