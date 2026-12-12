<!--tauceti-status:v1 {"roadmap":"RenyiDivergenceAndPrivacy","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"positivity (D_α = 0 iff P = Q), the Gaussian formula 1.4, the conditional-law example and an explicit α \u003e 1 infinite-value lemma","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"50ae256ee8e66b47f7e5aba44b7e932608e22982ebe59ba8471193a69ec4e473","roadmap":"RenyiDivergenceAndPrivacy","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: RenyiDivergenceAndPrivacy

This file documents the status of the RenyiDivergenceAndPrivacy roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is partly done. The Hellinger integral of general order is in place with essentially all of the 1.1 API, and the Rényi divergence is defined with its skew symmetry and its infinite-value criterion below order 1. Positivity, the conditional-law example and the Gaussian formula are still open, and Layers 2–4 (the limits at order 1, data processing, products, the chain bound and Rényi differential privacy) have not begun.

### Named results

- **The singularity criterion below order 1** — for finite measures and 0 < α < 1, D_α(P ‖ Q) = ∞ exactly when P and Q are mutually singular (van Erven–Harremoës, Theorem 24); [`renyiDiv_eq_top_iff_mutuallySingular`](https://taucetiproject.org/docs/TauCeti/InformationTheory/RenyiDivergence/Basic.html#TauCeti.renyiDiv_eq_top_iff_mutuallySingular).
- **Skew symmetry of the Rényi divergence** — for 0 < α < 1, (1 − α)·D_α(P ‖ Q) = α·D_{1−α}(Q ‖ P), proved for arbitrary measures (van Erven–Harremoës, Proposition 2); [`ofReal_one_sub_mul_renyiDiv_eq_ofReal_mul_renyiDiv_one_sub`](https://taucetiproject.org/docs/TauCeti/InformationTheory/RenyiDivergence/Basic.html#TauCeti.ofReal_one_sub_mul_renyiDiv_eq_ofReal_mul_renyiDiv_one_sub).
- **Independence of the dominating measure** — the Hellinger integral can be computed against any σ-finite measure dominating both laws, not only P + Q; [`hellingerIntegral_eq_lintegral`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Hellinger/Integral.html#TauCeti.hellingerIntegral_eq_lintegral).
- **The range of the Hellinger integral** — for probability measures it is at most 1 at orders in [0, 1] and at least 1 at orders from 1 up, which is what keeps the divergence nonnegative without truncation; [`hellingerIntegral_le_one`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Hellinger/Integral.html#TauCeti.hellingerIntegral_le_one), [`one_le_hellingerIntegral`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Hellinger/Integral.html#TauCeti.one_le_hellingerIntegral).
- **The vanishing criterion** — for 0 < α < 1 the Hellinger integral of σ-finite measures is 0 exactly on mutually singular pairs, the converse direction the roadmap singled out as the real target of 1.1; [`hellingerIntegral_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Hellinger/Integral.html#TauCeti.hellingerIntegral_eq_zero_iff).

### Notable definitions and infrastructure

- **The Hellinger integral** [`hellingerIntegral`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Hellinger/Integral.html#TauCeti.hellingerIntegral) — ∫ p^α q^(1−α) against P + Q with ℝ≥0∞-valued powers, so the van Erven–Harremoës conventions at 0 and ∞ come for free; it also [reduces to the Hellinger affinity at order 1/2](https://taucetiproject.org/docs/TauCeti/InformationTheory/Hellinger/Integral.html#TauCeti.hellingerIntegral_one_half), linking this roadmap to MathematicalStatisticsNonparametric.
- **The Rényi divergence** [`renyiDiv`](https://taucetiproject.org/docs/TauCeti/InformationTheory/RenyiDivergence/Basic.html#TauCeti.renyiDiv) — the logarithm of the Hellinger integral over α − 1, set to ∞ when the integral is 0 or ∞, with lemmas unfolding exactly that case split.
- **Density criteria for absolute continuity and singularity** — for measures dominated by a common ξ, [mutual singularity means one of the two densities vanishes ξ-almost everywhere](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Decomposition/Lebesgue.html#MeasureTheory.Measure.mutuallySingular_iff_ae_rnDeriv_eq_zero_or), with a matching criterion for μ ≪ ν. These are the density-level facts that singularity and absolute-continuity statements about divergences need.

### Roadmap coverage

Layer 1 is partial. Section 1.1 is done: definition, independence of the dominating measure, integration against Q, the range on both sides of 1 including the vanishing criterion, and skew symmetry. Section 1.2 has the definition and skew symmetry. The infinite value for α > 1 without absolute continuity follows in one step from two existing lemmas but is not stated, and the conditional-law example and the order-2 comparison with the chi-squared divergence are absent. Section 1.3 has the singularity criterion but not positivity, and 1.4 (Gaussian laws) is untouched. Layers 2, 3 and 4 are untouched.

## The frontier

- **Positivity (1.3)** — `renyiDiv_eq_zero_iff`: D_α(P ‖ Q) = 0 exactly when P = Q, via the equality case of Jensen's inequality; the last structural statement of Layer 1.
- **The Gaussian formula (1.4)** — D_α(N(m₀, v) ‖ N(m₁, v)) = α(m₀ − m₁)²/(2v) by completing the square; needed later for the Gaussian mechanism in 4.4.
- **The remaining 1.2 statements** — the conditional-law example D_α(Q(· | A) ‖ Q) = −log Q(A), and an explicit renyiDiv lemma for the α > 1 non-absolutely-continuous case.
- **Data processing and products (3.1, 3.2)** — these need only Layer 1, not Layer 2, and with the independence of the dominating measure already proved, the multiplicativity of the Hellinger integral over products is the natural next step; Layer 4's post-processing and Gaussian mechanism wait on them.
- **The limits at order 1 and monotonicity (Layer 2)** — dominated and monotone convergence on the Hellinger integral as a function of α, then Jensen on each side of 1; nothing here has started.
