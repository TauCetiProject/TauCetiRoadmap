<!--tauceti-status:v1 {"roadmap":"RenyiDivergenceAndPrivacy","to_sha":"017645e1e702a05c75900a92601120c608b8fde3","ts":"2026-12-26T21:52:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the revised definition of 1.2: order 1 as klDiv, order 0 as −log Q(p \u003e 0), normalization and scaling, and the order-1 lemmas restated","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the chain bound for composition-products with different kernels (renyiDiv_compProd_le, 3.3)","state":"partial"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"04d54dbe08f72ad793232e7fcd69953db3b007834cd00371df3f3fb1617f181d","roadmap":"RenyiDivergenceAndPrivacy","to_sha":"017645e1e702a05c75900a92601120c608b8fde3"}-->
# Status: RenyiDivergenceAndPrivacy

This file documents the status of the RenyiDivergenceAndPrivacy roadmap up until `017645e` (2026-12-26T21:52:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2 is done: it has both limits at order 1 and monotonicity in the order. Layer 1's theorems are all proved, but the revised README defines the divergence differently at orders 0 and 1, so the definition itself is now partial. Layer 3 lacks only the chain bound, and Layer 4, Rényi differential privacy, has not begun.

### Named results

- **Monotonicity in the order** — for a probability measure P, a finite measure Q and orders 0 ≤ α ≤ β with β ≠ 1, D_α(P ‖ Q) ≤ D_β(P ‖ Q), across order 1 as well (van Erven–Harremoës, Theorem 3). [`renyiDiv_le_renyiDiv_of_le`](https://taucetiproject.org/docs/TauCeti/InformationTheory/RenyiDivergence/Monotone.html#TauCeti.renyiDiv_le_renyiDiv_of_le).
- **The Kullback–Leibler limits at order 1** — as α increases to 1, D_α(P ‖ Q) tends to KL(P ‖ Q), finite or not. As α decreases to 1 it does so when KL is infinite or some higher order is finite (Theorem 5). [`tendsto_renyiDiv_nhdsLT_one`](https://taucetiproject.org/docs/TauCeti/InformationTheory/RenyiDivergence/Limit.html#TauCeti.tendsto_renyiDiv_nhdsLT_one), [`tendsto_renyiDiv_nhdsGT_one`](https://taucetiproject.org/docs/TauCeti/InformationTheory/RenyiDivergence/LogLikelihoodRatio.html#TauCeti.tendsto_renyiDiv_nhdsGT_one).
- **The data processing inequality** — a Markov kernel does not increase the divergence of probability measures (Theorem 1), and neither does a measurable map. [`renyiDiv_comp_right_le`](https://taucetiproject.org/docs/TauCeti/InformationTheory/RenyiDivergence/DataProcessing.html#TauCeti.renyiDiv_comp_right_le).
- **Additivity over products** — the divergence of a finite product of probability measures is the sum of the divergences of its factors, at every real order (Theorem 28). [`renyiDiv_pi`](https://taucetiproject.org/docs/TauCeti/InformationTheory/RenyiDivergence/Prod.html#TauCeti.renyiDiv_pi).
- **The Gaussian formula** — for Gaussian laws with a common nonzero variance v, D_α(N(m₀, v) ‖ N(m₁, v)) = α(m₀ − m₁)²/(2v) at every order α ≠ 1. [`renyiDiv_gaussianReal`](https://taucetiproject.org/docs/TauCeti/InformationTheory/RenyiDivergence/Gaussian.html#TauCeti.renyiDiv_gaussianReal).

### Notable definitions and infrastructure

- **The Hellinger integral** [`hellingerIntegral`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Hellinger/Integral.html#TauCeti.hellingerIntegral) — ∫ p^α q^(1−α) against P + Q, with powers in ℝ≥0∞. Every Rényi statement is proved through it. It is multiplicative over products and monotone under maps.
- **Log-convexity in the order** [`hellingerIntegral_le_rpow_mul_rpow`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Hellinger/Integral.html#TauCeti.hellingerIntegral_le_rpow_mul_rpow) — H_{(1−t)a+tb} ≤ H_a^{1−t} H_b^t when a, b ≤ 1 or P ≪ Q. It is the engine of monotonicity.
- **The Rényi divergence** [`renyiDiv`](https://taucetiproject.org/docs/TauCeti/InformationTheory/RenyiDivergence/Basic.html#TauCeti.renyiDiv) — log H/(α − 1), set to ∞ when H is 0 or ∞. For probability measures [nothing is lost to truncation](https://taucetiproject.org/docs/TauCeti/InformationTheory/RenyiDivergence/Basic.html#TauCeti.toReal_renyiDiv). At order 1 it is still the bare formula, which [gives 0](https://taucetiproject.org/docs/TauCeti/InformationTheory/RenyiDivergence/Basic.html#TauCeti.renyiDiv_one), not the Kullback–Leibler divergence.

### Roadmap coverage

**Layer 1 is partial.** The Hellinger integral (1.1) is complete. So are the conditional-law example, skew symmetry, [positivity](https://taucetiproject.org/docs/TauCeti/InformationTheory/RenyiDivergence/Basic.html#TauCeti.renyiDiv_eq_zero_iff) for 0 < α ≠ 1, the singularity criterion below order 1 and the Gaussian formula. The revised 1.2 makes order 1 the Kullback–Leibler divergence and order 0 equal to −log Q(p > 0), and normalizes finite measures. The index has no order-0 value, no scaling invariance and no order-1 value equal to KL, so the definition and the lemmas that exclude α = 1 still have to be restated.

**Layer 2 is done.** Both limits at order 1 are proved, along with monotonicity and the comparisons [D_α ≤ KL](https://taucetiproject.org/docs/TauCeti/InformationTheory/RenyiDivergence/Monotone.html#TauCeti.renyiDiv_le_klDiv) for α ≤ 1 and [KL ≤ D_β](https://taucetiproject.org/docs/TauCeti/InformationTheory/RenyiDivergence/LogLikelihoodRatio.html#TauCeti.klDiv_le_renyiDiv) for β > 1. The step from the revised order 0 is not proved.

**Layer 3 is partial.** Data processing (3.1) and additivity (3.2) are done. Of 3.3, only the common-kernel case is there: [the joint laws have the divergence of the marginals](https://taucetiproject.org/docs/TauCeti/InformationTheory/RenyiDivergence/DataProcessing.html#TauCeti.renyiDiv_compProd_left).

**Layer 4 is untouched.** The index has no Rényi differential privacy, no probability-preservation or (ε, δ) conversion bound and no Gaussian mechanism. The (ε, δ)-privacy in the index belongs to StatisticalLearningTheory.

## The frontier

- **The revised definition (1.2)** — redefine the divergence so that order 1 is `klDiv` and order 0 is −log Q(p > 0), with finite measures compared through their normalizations. Then restate the order-1 lemmas and drop the hypothesis α ≠ 1 where the README lists it. The README names a Statlib definition that may be copied.
- **The conversion to (ε, δ) bounds (4.1)** — probability preservation by Hölder's inequality, then Mironov's two-case bound. It needs only Layer 1, so it is reachable now.
- **Rényi differential privacy and the Gaussian mechanism (4.2, 4.4)** — post-processing follows from data processing, and monotonicity in the order now follows from 2.2. The curve α Δ²/(2v) follows from the finite product formula and the Gaussian formula, both proved.
- **The chain bound (3.3)** — D_α(μ ⊗ κ ‖ ν ⊗ η) ≤ D_α(μ ‖ ν) + c for different kernels, via Mathlib's jointly measurable kernel density. That density brings in the countability hypothesis.
- **Adaptive composition (4.3)** — immediate from the chain bound and the privacy definition, so it waits on 3.3.
