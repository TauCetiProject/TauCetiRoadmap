<!--tauceti-status:v1 {"roadmap":"EntropyMethodAndProductConcentration","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the Paley–Zygmund inequality (1.4), in its multiplied and variance forms","state":"partial"},{"id":"Layer 2","remaining":"the transportation lemma (2.4); entropy nonnegativity (2.1) is not recorded in the evidence","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"1fa357d9197448534d646315a902ac8d0c0e8c0c234f786fd11c73281038ac14","roadmap":"EntropyMethodAndProductConcentration","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: EntropyMethodAndProductConcentration

This file documents the status of the EntropyMethodAndProductConcentration roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The sub-gamma calculus and the classical inequalities for independent sums (Layer 1) are done except for Paley–Zygmund. The entropy functional on a single space (Layer 2) is done except for the transportation lemma. Nothing on product spaces has been proved, so Layers 3 to 7, including the entropy method, the transport method, empirical processes and the martingale and Banach-space inequalities, have not begun.

### Named results

- **Bennett's inequality** — for independent square-integrable summands bounded above by `b` with second moments summing to at most `v`, the centred sum has `P(S ≥ ε) ≤ exp(-(v/b²) h(bε/v))` ([`iIndepFun.measureReal_sum_sub_ge_le_bennett`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Bennett.html#ProbabilityTheory.iIndepFun.measureReal_sum_sub_ge_le_bennett)). The moment-generating-function form is [`iIndepFun.mgf_sum_sub_le_bennett`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Bennett.html#ProbabilityTheory.iIndepFun.mgf_sum_sub_le_bennett).
- **Bernstein's inequality under moment conditions** — if the summed second moments and the summed `q`-th positive-part moments are bounded by `v` and `q! v c^{q-2}/2`, the centred sum is sub-gamma with parameters `(v, c)` ([`iIndepFun.hasSubgammaMGF_sum_sub_of_moment_le`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Bernstein/Moment.html#ProbabilityTheory.iIndepFun.hasSubgammaMGF_sum_sub_of_moment_le)).
- **Herbst's argument** — an entropy bound `Ent(e^{tZ}) ≤ (t²v/2) E e^{tZ}` for all `t > 0` makes `Z - E Z` sub-gamma with parameters `(v, 0)`, which is the bridge every later entropy-method bound crosses ([`hasSubgammaMGF_zero_of_entropy_le`](https://taucetiproject.org/docs/TauCeti/Probability/Concentration/EntropyMethod/Herbst.html#TauCeti.hasSubgammaMGF_zero_of_entropy_le)).
- **The duality formula for entropy** — `Ent_μ(g)` is the least upper bound of `∫ U g dμ` over `U` with `∫ e^U dμ = 1`; this is the tool Layer 3 needs for subadditivity ([`Measure.isLUB_entropy`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Entropy/Duality.html#MeasureTheory.Measure.isLUB_entropy)).
- **The expected maximum of sub-gamma variables** — `N` sub-gamma variables with common parameters `(v, c)`, not assumed independent, have `E max ≤ √(2v log N) + c log N` (Boucheron–Lugosi–Massart, Corollary 2.6) ([`HasSubgammaMGF.integral_sup'_le`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/SubGamma.html#TauCeti.HasSubgammaMGF.integral_sup'_le)).

### Notable definitions and infrastructure

- **Sub-gamma variables** ([`HasSubgammaMGF`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/SubGamma.html#TauCeti.HasSubgammaMGF)) are the common target of every tail bound in the roadmap. The integrability conjunct is part of the definition, and this is what makes the negative control for gamma laws with too small a scale provable. Sub-Gaussian and bounded centred variables (scale `b/3`) feed into it.
- **Bennett's function** ([`Real.bennettH`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Log/Bennett.html#Real.bennettH)) is shown to be the Legendre transform of `eᵗ - t - 1` and to dominate the Bernstein rate `u²/(2(1 + u/3))`. Bousquet's inequality in Layer 6 will reuse it.
- **The comparison lemma** ([`le_mul_integral_of_differential_ineq`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/ScalarComparison.html#TauCeti.le_mul_integral_of_differential_ineq)) bounds `G ≤ f ∫ g` from `fG' - f'G ≤ f²g` under weaker smoothness than the source requires. The self-bounding and exponential Efron–Stein arguments of Layer 4 will reuse it with other choices of `f`.

### Roadmap coverage

Layer 1: 1.1 (tails, independent sums, expected maximum, gamma laws with the negative control), 1.2 (Bennett) and 1.3 (Bernstein under moment conditions) are proved. 1.4, the Paley–Zygmund inequality in both forms, is absent. Layer 2: 2.1 has the equality case and the relative-entropy identity, 2.2 (duality and variational formulas) and 2.3 (comparison lemma and Herbst) are proved, and 2.4, the transportation lemma, is absent. The nonnegativity statement of 2.1 is not among the declarations recorded here. Layers 3 to 7 are untouched.

## The frontier

- **Subadditivity of entropy** (3.1) — the tensorization `Ent(g) ≤ ∑ᵢ E Entᵢ(g)` on `Measure.pi`. Its prerequisites, the duality formula and the entropy API, are in place. Everything from Layer 4 onward waits on it, and Han's inequality (3.2) follows from it with the relative-entropy identity.
- **The transportation lemma** (2.4) — the equivalence between sub-Gaussian behaviour of `Z - E Z` and `E_ν Z - E_μ Z ≤ √(2v D(ν‖μ))`. It needs Tau Ceti's Donsker–Varadhan bound and Mathlib's tilted measures, and it opens the transport method of Layer 5.
- **The Paley–Zygmund inequality** (1.4) — both the multiplied form and the variance form remain. It is self-contained and needs only Cauchy–Schwarz and Mathlib's variance.
- **The modified logarithmic Sobolev inequality** (4.1) — the variational formula it combines with is already proved, so only subadditivity stands in the way.
- **Self-contained later targets** — Bousquet's elementary inequality (6.1), Lévy's inequalities (7.2) and the one-variable inequality of Talagrand's argument (5.3) do not depend on Layers 2 to 4 and could be taken up in parallel.
