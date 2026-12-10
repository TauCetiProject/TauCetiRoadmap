<!--tauceti-status:v1 {"roadmap":"FiniteSamplingDiscrepancy","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"98ce257af9cd91e11ea828dc6828b7f523ef57a4845d9a9eea70139ed662f2b1","roadmap":"FiniteSamplingDiscrepancy","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: FiniteSamplingDiscrepancy

This file documents the status of the FiniteSamplingDiscrepancy roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer's milestones are now proved. These include the exact collision bound and its sharpening of finite de Finetti, the one-pair formula, the repeated-value bound with its characterization of distinct values, and the de Finetti bound with ties. What remains is downstream use, plus one difference of form, described under the frontier.

### Named results

- **Finite de Finetti with exact collision error** — This is Diaconis and Freedman's Theorem 13. For a process exchangeable at `n` and `m ≤ n`, the `m`-prefix law is within `1 - (n)_m/n^m` of the with-replacement sample of the `n`-prefix on every event, and within twice that in total variation ([`ExchangeableAt.finiteDeFinetti_exact_collision`](https://taucetiproject.org/docs/TauCeti/Probability/Exchangeability/FiniteDeFinetti.html#TauCeti.Probability.ExchangeableAt.finiteDeFinetti_exact_collision)). A uniformly random ordering of distinct values attains it.
- **The one-pair formula** — Take the population that sends `b` to `a` and fixes every other index, with `m ≤ n`. Its excess of sampling without replacement over sampling with replacement is exactly `1 - p - t·min(p, 1-p)`, where `t = m(m-1)/(n(n-1))` ([`iSup_sampleWithoutReplacement_sub_sampleWithReplacement_dirac_update_id_eq`](https://taucetiproject.org/docs/TauCeti/Probability/PopulationSampling/OnePair.html#TauCeti.Probability.iSup_sampleWithoutReplacement_sub_sampleWithReplacement_dirac_update_id_eq)).
- **The repeated-value bound** — Every population with a repeated value has error at most `1 - p - t·min(p, 1-p)`, for all `m` and `n`, eventwise in both directions and in total variation ([`iSup_sampleWithoutReplacement_sub_sampleWithReplacement_dirac_le_of_not_injective`](https://taucetiproject.org/docs/TauCeti/Probability/PopulationSampling/RepeatedValues.html#TauCeti.Probability.iSup_sampleWithoutReplacement_sub_sampleWithReplacement_dirac_le_of_not_injective)).
- **Distinct values are the only extremisers** — For `2 ≤ m ≤ n`, the repeated-value error lies strictly below `1 - p`. A population therefore attains the collision bound exactly when its values are distinct ([`iSup_sampleWithoutReplacement_sub_sampleWithReplacement_dirac_eq_iff_injective`](https://taucetiproject.org/docs/TauCeti/Probability/PopulationSampling/RepeatedValues.html#TauCeti.Probability.iSup_sampleWithoutReplacement_sub_sampleWithReplacement_dirac_eq_iff_injective)). If the value space has measurable singletons, the all-distinct event need not be assumed measurable.
- **Finite de Finetti with ties** — For an exchangeable process, the de Finetti error drops to `1 - p - t·min(p, 1-p)·ρ(S)`, where `ρ(S)` is the probability that the `n`-prefix lies in a measurable set `S` of populations with a repeated value ([`ExchangeableAt.finiteDeFinetti_ties`](https://taucetiproject.org/docs/TauCeti/Probability/Exchangeability/FiniteDeFinetti.html#TauCeti.Probability.ExchangeableAt.finiteDeFinetti_ties)). A uniformly random ordering of `(0, 0, 2)` attains the resulting `2/9`.

### Notable definitions and infrastructure

- **Excess on a finite type** — For two measures on a finite type, the largest event excess is the sum of the positive parts of the singleton differences, attained where the first measure is larger ([`iSup_measure_sub_eq_sum_singleton`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/TotalVariation/Countable.html#MeasureTheory.iSup_measure_sub_eq_sum_singleton)). This turns the one-pair excess into a finite computation.
- **Singleton masses of the sampling laws** — Each law gives a word mass equal to the number of embeddings, or of index maps, that produce it, divided by `(n)_m` or by `n^m` ([`sampleWithoutReplacement_dirac_apply_singleton`](https://taucetiproject.org/docs/TauCeti/Probability/PopulationSampling/Finite.html#TauCeti.Probability.sampleWithoutReplacement_dirac_apply_singleton)). Together with the fibre counts of the one-pair population, this gives the likelihood ratios behind the one-pair formula.
- **Reduction to the one-pair population** — Pushforward never increases excess, and observation commutes with sampling. So a population with `x a = x b` is no further from its with-replacement law than the one-pair population is ([`iSup_sampleWithReplacement_sub_sampleWithoutReplacement_dirac_le_update_id`](https://taucetiproject.org/docs/TauCeti/Probability/PopulationSampling/Map.html#TauCeti.Probability.iSup_sampleWithReplacement_sub_sampleWithoutReplacement_dirac_le_update_id)).

### Roadmap coverage

All five layers are done. Layer 0 gained the finite-type excess (0.4), its last missing piece. Layer 1 gained the total-variation form of the collision bound for random populations (1.2). Layer 2 gained the singleton masses (2.1) and the one-pair formula (2.4). Layer 3 is complete: the bound (3.1), strictness (3.2), the characterization (3.3), and equality of the two laws for samples of size at most one. Layer 4 gained the mixture bound (4.1) and finite de Finetti with ties (4.2), with the README's attained examples. One caveat applies to every layer. The norm forms are stated for Mathlib's `etvDist` and `tvDist`, not for the signed-measure total variation that the README's conventions name. The supplied material does not establish the latter form.

## The frontier

- **Norm forms in the README's carrier** — The README states each norm bound for `(μ.toSignedMeasure - ν.toSignedMeasure).totalVariation`. The library states them for `etvDist`. If the literal form is wanted, each follows through Section 0.5's Jordan-decomposition lemmas. It is unclear from the supplied material whether that bridge is stated.
- **Downstream use of the exact error** — Developments that use the Exchangeability roadmap's `choose m 2 / n` de Finetti bound can now switch to the exact error, or to the error with ties. The README lists this as a consumer, not as one of its own targets.
- **Out of scope** — Approximating a sampling law by an arbitrary i.i.d. mixture, and optimality among such mixtures, are excluded by the README.
