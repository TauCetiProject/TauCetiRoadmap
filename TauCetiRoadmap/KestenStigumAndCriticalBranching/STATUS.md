<!--tauceti-status:v1 {"roadmap":"KestenStigumAndCriticalBranching","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Seneta's theorem (2.2) and the size-biased path-law identity of 2.3; 2.1 and the one-step size-bias identity are done","state":"partial"},{"id":"Layer 3","remaining":"the Kesten–Stigum theorem; needs 2.2 and 2.3","state":"untouched"},{"id":"Layer 4","remaining":"Yaglom's limit law (4.2); Kolmogorov's estimate is proved","state":"partial"}],"readme_sha":"d8ccf52491b125851d00734ea95dd0be3ae47d8c042e3002e5f22ce44423960a","roadmap":"KestenStigumAndCriticalBranching","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: KestenStigumAndCriticalBranching

This file documents the status of the KestenStigumAndCriticalBranching roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Both dichotomies of Layer 1 are proved, as is Kolmogorov's estimate for critical processes. Layer 2 is partial: processes with immigration are in place, and the size-biased process has only its one-step identity. Seneta's theorem, the Kesten–Stigum theorem and Yaglom's limit law have not begun.

### Named results

- **Kolmogorov's estimate** — for a critical Galton–Watson process, `n P(Z_n > 0) → 2/σ²` in `[0, ∞]`, with no moment assumed beyond the mean, so the limit is `0` when the variance is infinite. Lean: [`IsGaltonWatson.tendsto_mul_measure_pos`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Survival/Basic.html#MeasureTheory.Measure.IsGaltonWatson.tendsto_mul_measure_pos).
- **The density-process dichotomy** — if a filtration generates the σ-algebra and `X_n` is a density of `μ` with respect to `ν` on its `n`-th stage, then `μ ≪ ν` exactly when `limsup X_n < ∞` `μ`-almost everywhere, and `μ ⟂ ν` exactly when it is infinite there (Lyons–Peres, Lemma 12.2). The integral forms are also proved. Lean: [`absolutelyContinuous_iff_ae_limsup_lt_top`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/DensityProcess.html#TauCeti.MeasureTheory.absolutelyContinuous_iff_ae_limsup_lt_top), [`mutuallySingular_iff_ae_limsup_eq_top`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/DensityProcess.html#TauCeti.MeasureTheory.mutuallySingular_iff_ae_limsup_eq_top).
- **Lebesgue decomposition along a density process** — with `X = limsup X_n`, `μ = X · ν + μ|_{X = ∞}`, so `X` is a version of the Radon–Nikodym derivative whether or not `μ ≪ ν`. Lean: [`eq_withDensity_limsup_add_restrict`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/DensityProcess.html#TauCeti.MeasureTheory.eq_withDensity_limsup_add_restrict).
- **The growth dichotomy for i.i.d. variables** — `X_n / n → 0` almost surely if and only if `X_0` is integrable (Lyons–Peres, Lemma 12.1). It is stated for real variables. Lean: [`iIndepFun.ae_tendsto_div_natCast_iff_integrable`](https://taucetiproject.org/docs/TauCeti/Probability/Independence/Growth.html#ProbabilityTheory.iIndepFun.ae_tendsto_div_natCast_iff_integrable).
- **Super-geometric growth under an infinite `log⁺` mean** — if `E log⁺ |X_0| = ∞`, then almost surely `|X_n| > C c^n` infinitely often, for all `C` and `c` at once. This is the divergent case of Seneta's theorem waiting to be applied. Lean: [`iIndepFun.ae_frequently_mul_pow_lt_abs_of_not_integrable_posLog`](https://taucetiproject.org/docs/TauCeti/Probability/Independence/Growth.html#ProbabilityTheory.iIndepFun.ae_frequently_mul_pow_lt_abs_of_not_integrable_posLog).

### Notable definitions and infrastructure

- **Galton–Watson processes with immigration** — the predicate [`IsGaltonWatsonImmigration`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Immigration.html#MeasureTheory.Measure.IsGaltonWatsonImmigration) says a process has the path law of the chain with kernel [`immigrationKernel`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Immigration.html#MeasureTheory.Measure.immigrationKernel), started at `0`. This is the object of Seneta's theorem, and through the size-biased process it is also the object of Kesten–Stigum. Its mean formula and the reduction to the Galton–Watson kernel without immigration are proved.
- **The size-biased offspring sum** — [`gwKernel_conv_weighted_apply_singleton`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/SizeBias.html#MeasureTheory.Measure.gwKernel_conv_weighted_apply_singleton) is Lyons–Peres, Exercise 12.12 (c): `k ν^(*j)(k) / (jm) = (ν^(*(j−1)) ∗ ν̂)(k)`. This is the factor that telescopes in the path-law identity of 2.3.
- **The critical reciprocal defect** — for a mean-one law, `1/(1 − f(s)) − 1/(1 − s) → σ²/2` as `s ↑ 1`, in `[0, ∞]` ([`tendsto_ofReal_inv_one_sub_pgf_sub_inv_one_sub_of_offspringMean_eq_one`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/CriticalPGF.html#TauCeti.Probability.tendsto_ofReal_inv_one_sub_pgf_sub_inv_one_sub_of_offspringMean_eq_one)). It drives Kolmogorov's estimate, and its real-variable form is the model for the complex expansion that Yaglom's law needs.

### Roadmap coverage

Layer 1 is done: 1.1 includes the `log⁺` forms, and 1.2 includes the Lebesgue decomposition behind it. Layer 2 is partial. 2.1 is done. Of 2.3, only the one-step size-bias identity exists, not the path-law identity `Q(s) = ∫_s x_n / m^n dP`. Seneta's theorem (2.2) has not begun. Layer 3 is untouched. Layer 4 is partial: Kolmogorov's estimate (4.1) is proved, and Yaglom's limit law (4.2) is not.

## The frontier

- **The size-biased path law (2.3)** — telescope the landed one-step identity over path prefixes with the product formula [`markovChainLaw_map_prefix_apply_singleton`](https://taucetiproject.org/docs/TauCeti/Probability/Process/MarkovChain.html#TauCeti.Probability.markovChainLaw_map_prefix_apply_singleton), comparing the Galton–Watson law with one plus the process with immigration `ν̂ − 1`. Every ingredient named in the README is now present.
- **Seneta's theorem (2.2)** — the divergent case should follow at once from `Z_n ≥ Y_n` and the super-geometric growth result. The convergent case needs the product-space realization of the process and the conditional submartingale argument, using PopulationDynamics 1.1 and 1.3.
- **Yaglom's limit law (4.2)** — the first step is still to be done: `E[w^(Z_n)] = f^[n](w)` on the closed complex disc. After it come the complex second-order expansion of `f` at `1` and Lévy's continuity theorem. Kolmogorov's estimate, which it uses, is in place.
- **The Kesten–Stigum theorem (3.1)** — waits on 2.2 and 2.3. It also needs the fact that the prefix filtration generates the product σ-algebra on path space, and the equivalence of `E[L log⁺ L] < ∞` with `E log⁺ (L̂ − 1) < ∞`. Neither appears in the library yet.
