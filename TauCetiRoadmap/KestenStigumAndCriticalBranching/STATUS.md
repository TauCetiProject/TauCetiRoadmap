<!--tauceti-status:v1 {"roadmap":"KestenStigumAndCriticalBranching","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2: the absolute-continuity/singularity dichotomy read off from the limsup of a density process","state":"partial"},{"id":"Layer 2","remaining":"processes with immigration, Seneta's theorem, and the size-biased path law","state":"untouched"},{"id":"Layer 3","remaining":"the Kesten–Stigum theorem; needs 1.2, 2.2 and 2.3","state":"untouched"},{"id":"Layer 4","remaining":"Kolmogorov's estimate and Yaglom's limit law; independent of Layers 1–3","state":"untouched"}],"readme_sha":"d8ccf52491b125851d00734ea95dd0be3ae47d8c042e3002e5f22ce44423960a","roadmap":"KestenStigumAndCriticalBranching","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: KestenStigumAndCriticalBranching

This file documents the status of the KestenStigumAndCriticalBranching roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the first general dichotomy of Layer 1 is proved: the growth of an independent identically distributed sequence according to whether its mean (or its `log⁺` mean) is finite. The density-process dichotomy, the processes with immigration, and all four headline theorems (Kesten–Stigum, Seneta, Kolmogorov, Yaglom) have not begun.

### Named results

- **The growth dichotomy for i.i.d. variables** — for independent identically distributed real variables, `X_n / n → 0` almost surely if and only if `X_0` is integrable (Lyons–Peres, Lemma 12.1). Lean: [`iIndepFun.ae_tendsto_div_natCast_iff_integrable`](https://taucetiproject.org/docs/TauCeti/Probability/Independence/Growth.html#ProbabilityTheory.iIndepFun.ae_tendsto_div_natCast_iff_integrable).
- **Unbounded growth under infinite mean** — if the variables are nonnegative and not integrable, then almost surely `X_n / n > C` infinitely often, simultaneously for every real `C`. This is the second half of item 1.1 as the roadmap states it. Lean: [`iIndepFun.ae_frequently_lt_div_of_not_integrable`](https://taucetiproject.org/docs/TauCeti/Probability/Independence/Growth.html#ProbabilityTheory.iIndepFun.ae_frequently_lt_div_of_not_integrable).
- **Geometric growth under a finite `log⁺` mean** — if `E log⁺ |X_0| < ∞`, then almost surely `∑ X_n / a^n` converges for every `a > 1`. This is the input to the finite case of Seneta's theorem. Lean: [`ae_summable_div_pow_of_integrable_posLog`](https://taucetiproject.org/docs/TauCeti/Probability/Independence/Growth.html#TauCeti.Probability.ae_summable_div_pow_of_integrable_posLog).
- **Super-geometric growth under an infinite `log⁺` mean** — if `E log⁺ |X_0| = ∞`, then almost surely `|X_n| > C c^n` infinitely often, for all `C` and `c` at once. This is the input to the divergent case of Seneta's theorem. Lean: [`iIndepFun.ae_frequently_mul_pow_lt_abs_of_not_integrable_posLog`](https://taucetiproject.org/docs/TauCeti/Probability/Independence/Growth.html#ProbabilityTheory.iIndepFun.ae_frequently_mul_pow_lt_abs_of_not_integrable_posLog).

### Roadmap coverage

Layer 1 is partial. Item 1.1 is done, including the `log⁺` form the roadmap asks for Layer 2, and the integrable direction holds for real variables, not only nonnegative ones. Item 1.2 has not started: this is the dichotomy saying that a measure is absolutely continuous or singular with respect to another according to the limsup of their density process. Layers 2 (immigration, Seneta's theorem, the size-biased path law), 3 (Kesten–Stigum) and 4 (Kolmogorov's estimate and Yaglom's law) are untouched.

## The frontier

- **The density-process dichotomy (1.2)** — absolute continuity versus mutual singularity, read off from `limsup X_n` of a density process along a generating filtration. It needs only Mathlib's martingale convergence and Lévy's upward theorem, and it is the last piece of Layer 1.
- **Processes with immigration (2.1)** — the kernel `immigrationKernel ν ρ` and the predicate `IsGaltonWatsonImmigration` still have to be defined. Everything else in Layer 2 depends on them.
- **Seneta's theorem (2.2)** — its divergent case should follow directly from the landed super-geometric growth result, since `Z_n ≥ Y_n`. Its convergent case needs the product-space realization of the process and a conditional submartingale argument. It also depends on PopulationDynamics 1.1 and 1.3.
- **Kolmogorov's estimate (4.1)** — Layer 4 uses none of Layers 1–3 and could start in parallel. It rests only on the generating-function iteration and extinction results of PopulationDynamics 1.1, 1.2 and 1.4.
- **The size-biased path law (2.3)** — `Q(s) = ∫_s x_n / m^n dP` on the first `n + 1` coordinates. Together with 1.2 and 2.2, it is the prerequisite for the Kesten–Stigum theorem.
