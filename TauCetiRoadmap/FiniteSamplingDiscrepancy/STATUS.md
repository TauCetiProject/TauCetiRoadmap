<!--tauceti-status:v1 {"roadmap":"FiniteSamplingDiscrepancy","to_sha":"8e79718bb615237855c8662226bfb51ab981f149","ts":"2026-12-14T18:33:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"98ce257af9cd91e11ea828dc6828b7f523ef57a4845d9a9eea70139ed662f2b1","roadmap":"FiniteSamplingDiscrepancy","to_sha":"8e79718bb615237855c8662226bfb51ab981f149"}-->
# Status: FiniteSamplingDiscrepancy

This file documents the status of the FiniteSamplingDiscrepancy roadmap up until `8e79718` (2026-12-14T18:33:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer's milestones are proved: the exact collision bound and its sharpening of finite de Finetti, the one-pair formula, the repeated-value bound with its characterization of distinct values, and the de Finetti bound with ties. The library's total variation distance is now proved equal to the signed-measure norm the README uses, which settles the one question of form the previous snapshot left open. What remains is downstream use.

### Named results

- **Finite de Finetti with exact collision error** — This is Diaconis and Freedman's Theorem 13. For a process exchangeable at `n` and `m ≤ n`, the `m`-prefix law is within `1 - (n)_m/n^m` of the with-replacement sample of the `n`-prefix on every event, and within twice that in total variation. A uniformly random ordering of distinct values attains it ([`ExchangeableAt.finiteDeFinetti_exact_collision`](https://taucetiproject.org/docs/TauCeti/Probability/Exchangeability/FiniteDeFinetti.html#TauCeti.Probability.ExchangeableAt.finiteDeFinetti_exact_collision)).
- **The one-pair formula** — Take the population that sends `b` to `a` and fixes every other index, with `m ≤ n`. Its excess of sampling without replacement over sampling with replacement is exactly `1 - p - t·min(p, 1-p)`, where `t = m(m-1)/(n(n-1))` ([`iSup_sampleWithoutReplacement_sub_sampleWithReplacement_dirac_update_id_eq`](https://taucetiproject.org/docs/TauCeti/Probability/PopulationSampling/OnePair.html#TauCeti.Probability.iSup_sampleWithoutReplacement_sub_sampleWithReplacement_dirac_update_id_eq)).
- **The repeated-value bound** — Every population with a repeated value has error at most `1 - p - t·min(p, 1-p)`, for all `m` and `n`, eventwise in both directions and in total variation ([`iSup_sampleWithoutReplacement_sub_sampleWithReplacement_dirac_le_of_not_injective`](https://taucetiproject.org/docs/TauCeti/Probability/PopulationSampling/RepeatedValues.html#TauCeti.Probability.iSup_sampleWithoutReplacement_sub_sampleWithReplacement_dirac_le_of_not_injective)).
- **Distinct values are the only extremisers** — For `2 ≤ m ≤ n` the repeated-value error lies strictly below `1 - p`, so a population attains the collision bound exactly when its values are distinct ([`iSup_sampleWithoutReplacement_sub_sampleWithReplacement_dirac_eq_iff_injective`](https://taucetiproject.org/docs/TauCeti/Probability/PopulationSampling/RepeatedValues.html#TauCeti.Probability.iSup_sampleWithoutReplacement_sub_sampleWithReplacement_dirac_eq_iff_injective)).
- **Finite de Finetti with ties** — For an exchangeable process, the de Finetti error drops to `1 - p - t·min(p, 1-p)·ρ(S)`, where `ρ(S)` is the probability that the `n`-prefix lies in a measurable set `S` of populations with a repeated value. A uniformly random ordering of `(0, 0, 2)` attains the resulting `2/9` ([`ExchangeableAt.finiteDeFinetti_ties`](https://taucetiproject.org/docs/TauCeti/Probability/Exchangeability/FiniteDeFinetti.html#TauCeti.Probability.ExchangeableAt.finiteDeFinetti_ties)).

### Notable definitions and infrastructure

- **Excess on a finite type** — For two measures on a finite type, the largest event excess is the sum of the positive parts of the singleton differences. This turns the one-pair excess into a finite computation ([`iSup_measure_sub_eq_sum_singleton`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/TotalVariation/Countable.html#MeasureTheory.iSup_measure_sub_eq_sum_singleton)).
- **Reduction to the one-pair population** — Pushforward never increases excess, and observation commutes with sampling. So a population with `x a = x b` is no further from its with-replacement law than the one-pair population is ([`iSup_sampleWithReplacement_sub_sampleWithoutReplacement_dirac_le_update_id`](https://taucetiproject.org/docs/TauCeti/Probability/PopulationSampling/Map.html#TauCeti.Probability.iSup_sampleWithReplacement_sub_sampleWithoutReplacement_dirac_le_update_id)).
- **Total variation distance as the signed-measure norm** — For finite measures, `etvDist μ ν` is the total variation of `μ - ν` on the whole space ([`etvDist_eq_totalVariation_toSignedMeasure_sub_univ`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/TotalVariation/Basic.html#MeasureTheory.etvDist_eq_totalVariation_toSignedMeasure_sub_univ)). With equal total mass this norm is twice the excess, Section 0.5 in the README's own carrier ([`totalVariation_toSignedMeasure_sub_univ_eq_two_mul_iSup`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/VectorMeasure/Decomposition/Jordan.html#MeasureTheory.Measure.totalVariation_toSignedMeasure_sub_univ_eq_two_mul_iSup)). Every norm bound in the roadmap therefore transfers by one rewrite.

### Roadmap coverage

All five layers are done. Layer 0 has the deterministic-population and observation lemmas, contraction of excess under maps, the finite-type excess, and now Section 0.5 stated for the signed-measure norm. Layer 1 has the collision masses, the exact collision bound for random populations, Diaconis–Freedman Theorem 13, and its attainment by distinct values and by random orderings. Layer 2 has the singleton masses, the fibre counts, the two-hit mass and the one-pair formula. Layer 3 has the repeated-value bound, its strictness and the characterization of distinct values. Layer 4 has the mixture bound and finite de Finetti with ties. One difference of form remains. The sampling and de Finetti norm bounds are stated for `etvDist` and `tvDist`, and none is restated for the signed-measure norm. The bridge above makes each such restatement a corollary.

## The frontier

- **Sampling bounds restated in the signed-measure norm** — Only needed if the README's literal norm statements are wanted. Each one follows from the existing `etvDist` bound by rewriting with the bridge, and none currently appears in that form.
- **Downstream use of the exact error** — Developments that use the Exchangeability roadmap's `choose m 2 / n` de Finetti bound can switch to the exact error, or to the error with ties. The README lists this as a consumer, not as one of its own targets.
- **Out of scope** — The README excludes approximating a sampling law by an arbitrary i.i.d. mixture, and optimality among such mixtures.
