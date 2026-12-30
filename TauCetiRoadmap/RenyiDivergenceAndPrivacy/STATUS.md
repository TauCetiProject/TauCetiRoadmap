<!--tauceti-status:v1 {"roadmap":"RenyiDivergenceAndPrivacy","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the revised definition of 1.2: order 1 as klDiv, order 0 as −log Q(p \u003e 0), normalization and scaling, and the order-1 lemmas restated","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"Rényi differential privacy, the (ε, δ) conversion, adaptive composition and the Gaussian mechanism","state":"untouched"}],"readme_sha":"b8fc7ed0ccee9af3a92e6d8b1a959042256deebed36fa9eaeca1e4d1baef82e2","roadmap":"RenyiDivergenceAndPrivacy","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: RenyiDivergenceAndPrivacy

This file documents the status of the RenyiDivergenceAndPrivacy roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 2 and 3 are done: both limits at order 1, monotonicity in the order, data processing, additivity over products and the chain bound are all proved. Layer 1's theorems are proved, but the definition is partial because it does not yet treat orders 0 and 1 the way the revised README defines them. Layer 4, Rényi differential privacy, has not begun.

### Named results

- **The chain bound for composition-products** — if D_α(κ x ‖ η x) ≤ c for μ-almost every x, then D_α(μ ⊗ κ ‖ ν ⊗ η) ≤ D_α(μ ‖ ν) + c, at every positive order (Mironov, proof of Proposition 1). It needs no countability hypothesis on the spaces. [`renyiDiv_compProd_le`](https://taucetiproject.org/docs/TauCeti/InformationTheory/RenyiDivergence/CompProd.html#TauCeti.renyiDiv_compProd_le).
- **Monotonicity in the order** — for a probability measure P, a finite measure Q and orders 0 ≤ α ≤ β with β ≠ 1, D_α(P ‖ Q) ≤ D_β(P ‖ Q), including when the orders lie on opposite sides of 1 (van Erven–Harremoës, Theorem 3). [`renyiDiv_le_renyiDiv_of_le`](https://taucetiproject.org/docs/TauCeti/InformationTheory/RenyiDivergence/Monotone.html#TauCeti.renyiDiv_le_renyiDiv_of_le).
- **The Kullback–Leibler limits at order 1** — as α increases to 1, D_α tends to KL(P ‖ Q), finite or not. As α decreases to 1 it does so when KL is infinite or some higher order is finite (Theorem 5). [`tendsto_renyiDiv_nhdsLT_one`](https://taucetiproject.org/docs/TauCeti/InformationTheory/RenyiDivergence/Limit.html#TauCeti.tendsto_renyiDiv_nhdsLT_one), [`tendsto_renyiDiv_nhdsGT_one`](https://taucetiproject.org/docs/TauCeti/InformationTheory/RenyiDivergence/LogLikelihoodRatio.html#TauCeti.tendsto_renyiDiv_nhdsGT_one).
- **The data processing inequality** — a Markov kernel does not increase the divergence of probability measures (Theorem 1), and neither does a measurable map. [`renyiDiv_comp_right_le`](https://taucetiproject.org/docs/TauCeti/InformationTheory/RenyiDivergence/DataProcessing.html#TauCeti.renyiDiv_comp_right_le).
- **Additivity and the Gaussian formula** — the divergence of a finite product of probability measures is [the sum over the factors](https://taucetiproject.org/docs/TauCeti/InformationTheory/RenyiDivergence/Prod.html#TauCeti.renyiDiv_pi) (Theorem 28). For Gaussian laws with a common nonzero variance v, [D_α(N(m₀, v) ‖ N(m₁, v)) = α(m₀ − m₁)²/(2v)](https://taucetiproject.org/docs/TauCeti/InformationTheory/RenyiDivergence/Gaussian.html#TauCeti.renyiDiv_gaussianReal) for α ≠ 1.

### Notable definitions and infrastructure

- **The Hellinger integral** [`hellingerIntegral`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Hellinger/Integral.html#TauCeti.hellingerIntegral) — ∫ p^α q^(1−α) against P + Q, with powers in ℝ≥0∞. Every Rényi statement is proved through it. Its [log-convexity in the order](https://taucetiproject.org/docs/TauCeti/InformationTheory/Hellinger/Integral.html#TauCeti.hellingerIntegral_le_rpow_mul_rpow) drives monotonicity.
- **Disintegration of the Hellinger integral** [`hellingerIntegral_compProd`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Hellinger/CompProd.html#TauCeti.hellingerIntegral_compProd) — for joint laws μ ⊗ κ and ν ⊗ η it is ∫ m^α n^(1−α) H_α(κ x, η x), under the countability hypothesis. A [reduction to kernels into the Cantor space](https://taucetiproject.org/docs/TauCeti/InformationTheory/Hellinger/CompProd.html#MeasureTheory.Measure.exists_measurable_hellingerIntegral_compProd_map_eq) removes that hypothesis from the chain bound.
- **The Rényi divergence** [`renyiDiv`](https://taucetiproject.org/docs/TauCeti/InformationTheory/RenyiDivergence/Basic.html#TauCeti.renyiDiv) — log H/(α − 1), set to ∞ when H is 0 or ∞. At order 1 it is still the bare formula, which [gives 0](https://taucetiproject.org/docs/TauCeti/InformationTheory/RenyiDivergence/Basic.html#TauCeti.renyiDiv_one) rather than the Kullback–Leibler divergence.

### Roadmap coverage

**Layer 1 is partial.** The Hellinger integral (1.1), [positivity](https://taucetiproject.org/docs/TauCeti/InformationTheory/RenyiDivergence/Basic.html#TauCeti.renyiDiv_eq_zero_iff) for 0 < α ≠ 1, the singularity criterion below order 1, the conditional-law example, skew symmetry and the Gaussian formula are all proved. Under the revised 1.2, order 1 is the Kullback–Leibler divergence, order 0 is −log Q(p > 0), and finite measures are compared through their normalizations. None of this, nor scaling invariance, is in the index. **Layers 2 and 3 are done** for the divergence as currently defined. That includes the comparisons D_α ≤ KL ≤ D_β across order 1, and the KL case of the chain bound is Tau Ceti's [chain rule for relative entropy](https://taucetiproject.org/docs/TauCeti/InformationTheory/KullbackLeibler/ChainRule.html#TauCeti.klDiv_compProd_eq_add_lintegral). The order-0 cases of the revised definition still have to be restated. **Layer 4 is untouched.** The index has no Rényi differential privacy, no probability-preservation or (ε, δ) conversion bound, and no Gaussian mechanism. The (ε, δ)-privacy in the index belongs to StatisticalLearningTheory.

## The frontier

- **The revised definition (1.2)** — redefine the divergence so that order 1 is `klDiv` and order 0 is −log Q(p > 0), with finite measures compared through their normalizations. Then restate the order-1 lemmas, drop the hypothesis α ≠ 1 where the README lists it, and extend 2.2 and 3.1–3.3 to order 0. The README names a Statlib definition that may be copied.
- **The conversion to (ε, δ) bounds (4.1)** — probability preservation by Hölder's inequality, then Mironov's two-case bound; it needs only Layer 1.
- **Rényi differential privacy and the Gaussian mechanism (4.2, 4.4)** — post-processing and monotonicity in the order follow from data processing and 2.2. The curve α Δ²/(2v) follows from the finite product formula and the Gaussian formula, all of which are proved.
- **Adaptive composition (4.3)** — the chain bound it rests on is now proved. Since that bound has no countability hypothesis, the composition theorem can be stated without the README's countability condition on the output spaces.
