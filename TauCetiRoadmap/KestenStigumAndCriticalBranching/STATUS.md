<!--tauceti-status:v1 {"roadmap":"KestenStigumAndCriticalBranching","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e","ts":"2026-12-22T14:26:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the Kesten–Stigum theorem; also the piLE-generates-product-σ-algebra lemma and E[L log L] \u003c ∞ iff E log(L̂ − 1) \u003c ∞","state":"untouched"},{"id":"Layer 4","remaining":"Yaglom's limit law (4.2): complex second-order expansion of f at 1, telescoping, Lévy continuity; E[w^Z_n] = f^[n](w) is done","state":"partial"}],"readme_sha":"d8ccf52491b125851d00734ea95dd0be3ae47d8c042e3002e5f22ce44423960a","roadmap":"KestenStigumAndCriticalBranching","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e"}-->
# Status: KestenStigumAndCriticalBranching

This file documents the status of the KestenStigumAndCriticalBranching roadmap up until `205ff03` (2026-12-22T14:26:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 are done: both dichotomies, Seneta's theorem and the size-biased path-law identity are proved. Kolmogorov's estimate is proved for critical processes. The Kesten–Stigum theorem (Layer 3) and Yaglom's limit law have not begun. The first step of Yaglom's law, the complex generating function of `Z_n`, is in place.

### Named results

- **Seneta's theorem** — for a Galton–Watson process with immigration and offspring mean `1 < m < ∞`, `Z_n / m^n` converges almost surely when `E log⁺ Y < ∞`. When `E log⁺ Y = ∞`, `Z_n / c^n` is almost surely unbounded for every `c > 0` at once. Lean: [`IsGaltonWatsonImmigration.seneta`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Seneta.html#MeasureTheory.Measure.IsGaltonWatsonImmigration.seneta).
- **The size-biased Galton–Watson process** — one plus the process with immigration `ν̂ − 1` has, on the first `n + 1` coordinates, the Galton–Watson law reweighted by `x_n / m^n` (Lyons–Peres (12.1)–(12.2), read on generation sizes). Lean: [`markovChainLaw_immigrationKernel_map_add_one_apply`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/SizeBias.html#MeasureTheory.Measure.markovChainLaw_immigrationKernel_map_add_one_apply).
- **Kolmogorov's estimate** — for a critical process, `n P(Z_n > 0) → 2/σ²` in `[0, ∞]`, with no moment assumed beyond the mean. Lean: [`IsGaltonWatson.tendsto_mul_measure_pos`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Survival/Basic.html#MeasureTheory.Measure.IsGaltonWatson.tendsto_mul_measure_pos).
- **The density-process dichotomy** — along a generating filtration, `μ ≪ ν` exactly when `limsup X_n < ∞` `μ`-almost everywhere, and `μ ⟂ ν` exactly when it is infinite there (Lyons–Peres, Lemma 12.2). This is the change-of-measure step of Kesten–Stigum. Lean: [`absolutelyContinuous_iff_ae_limsup_lt_top`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/DensityProcess.html#TauCeti.MeasureTheory.absolutelyContinuous_iff_ae_limsup_lt_top), [`mutuallySingular_iff_ae_limsup_eq_top`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/DensityProcess.html#TauCeti.MeasureTheory.mutuallySingular_iff_ae_limsup_eq_top).
- **The growth dichotomy for i.i.d. variables** — `X_n / n → 0` almost surely if and only if `X_0` is integrable (Lyons–Peres, Lemma 12.1). The `log⁺` forms are what Seneta's theorem uses. Lean: [`iIndepFun.ae_tendsto_div_natCast_iff_integrable`](https://taucetiproject.org/docs/TauCeti/Probability/Independence/Growth.html#ProbabilityTheory.iIndepFun.ae_tendsto_div_natCast_iff_integrable).

### Notable definitions and infrastructure

- **The Galton–Watson recursion** — [`gwRecursion`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Recursion.html#TauCeti.Probability.gwRecursion) builds the generation sizes from an array of offspring counts and a sequence of immigration counts. Driven by independent counts, it [has the path law of the chain](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Recursion.html#ProbabilityTheory.iIndepFun.hasLaw_gwRecursion), with or without immigration. Almost-sure statements therefore transfer between the abstract process and a concrete product space.
- **Complex generating functions of the process** — on the closed unit disc of `ℝ` or `ℂ`, [`E[w^(Z_n)] = f^[n](w)`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Process.html#MeasureTheory.Measure.IsGaltonWatson.integral_pow_eq_iterate). The iterates also satisfy [`‖1 − f^[n](w)‖ ≤ m^n ‖1 − w‖`](https://taucetiproject.org/docs/TauCeti/Probability/GeneratingFunction/Complex.html#MeasureTheory.Measure.eNorm_one_sub_iterate_integral_pow_le), and on the unit circle the generating function is a [characteristic function](https://taucetiproject.org/docs/TauCeti/Probability/GeneratingFunction/Complex.html#MeasureTheory.Measure.charFun_map_natCast). This is the first step of the README's route to Yaglom's law, together with the `|t|/n` bound that route needs.
- **The critical reciprocal defect** — for a mean-one law, `1/(1 − f(s)) − 1/(1 − s) → σ²/2` as `s ↑ 1` ([`tendsto_ofReal_inv_one_sub_pgf_sub_inv_one_sub_of_offspringMean_eq_one`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/CriticalPGF.html#TauCeti.Probability.tendsto_ofReal_inv_one_sub_pgf_sub_inv_one_sub_of_offspringMean_eq_one)). This real-variable statement is the model for the complex expansion that Yaglom's law still needs.

### Roadmap coverage

Layer 1 is done: 1.1 with its `log⁺` forms, and 1.2 with the Lebesgue decomposition behind it. Layer 2 is done: 2.1, Seneta's theorem (2.2, both halves) and the size-biased path-law identity (2.3). Layer 3 is untouched. Layer 4 is partial: Kolmogorov's estimate (4.1) is proved, and of Yaglom's limit law (4.2) only the complex generating-function identity exists.

## The frontier

- **The Kesten–Stigum theorem (3.1)** — every roadmap prerequisite (1.2, 2.2, 2.3) is now proved. Two pieces named in the route are still missing from the library. The first is the fact that the prefix filtration `Filtration.piLE` generates the product σ-algebra on `ℕ → ℕ`. The second is the equivalence of `E[L log⁺ L] < ∞` with `E log⁺ (L̂ − 1) < ∞`. Searches for both found nothing. After them come the measurable version `W` and the fixed-point argument for `P(W = 0) = q`.
- **Yaglom's limit law (4.2)** — what remains is the complex expansion `f(w) = w + (σ²/2)(1 − w)² + o(|1 − w|²)` on the disc under a finite second moment. Then comes the telescoping that gives `n (1 − f^[n](e^(it/n))) → (i/t + σ²/2)^(−1)`. Lévy's continuity theorem then finishes against `charFun_expMeasure`. The generating-function identity, the `|t|/n` bound and Kolmogorov's estimate are all in place.
