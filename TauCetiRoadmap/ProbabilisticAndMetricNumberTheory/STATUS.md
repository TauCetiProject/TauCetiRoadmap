<!--tauceti-status:v1 {"roadmap":"ProbabilisticAndMetricNumberTheory","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"sections 0.6-0.13: mixed and higher moments, residue and CRT laws, repeated prime factors, convergence in distribution, concentration","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"the Gauss map, digit laws, Gauss-Kuzmin rate and lattice quotients (sections 4.4 onward)","state":"partial"},{"id":"Layer 5","remaining":"everything beyond the finite-label entropy of 5.1a: short intervals, harmonic two-point averages, random multiplicative models","state":"partial"}],"readme_sha":"24c3267d76393c467c954ebae3eb86a8062ca8f5bdab49880eae3a8ed83e9c70","roadmap":"ProbabilisticAndMetricNumberTheory","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: ProbabilisticAndMetricNumberTheory

This file documents the status of the ProbabilisticAndMetricNumberTheory roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Birkhoff's pointwise ergodic theorem, the entry point of Layer 4, is proved, and the elementary opening of Layer 0 (§§0.1–0.5) and the finite-entropy section of Layer 5 are in place. Layers 1, 2 and 3 have not begun: nothing yet towards Erdős–Kac, Weyl equidistribution, Duffin–Schaeffer or the Gauss map.

### Named results

- **Birkhoff's pointwise ergodic theorem** — for a measure-preserving map of a finite measure space and an integrable Banach-valued observable, Birkhoff averages converge almost everywhere to the conditional expectation on the invariant σ-algebra; for ergodic maps the limit is ∫ f, and orbit visiting frequencies of a set converge to its measure. ([`ae_tendsto_birkhoffAverage_condExp`](https://taucetiproject.org/docs/TauCeti/Probability/Ergodic/PointwiseErgodic.html#MeasureTheory.MeasurePreserving.ae_tendsto_birkhoffAverage_condExp), TauCeti#43145)
- **The Lᵖ mean ergodic theorem** — for 1 ≤ p < ∞ the same averages converge in Lᵖ to the same conditional expectation. ([`tendsto_eLpNorm_birkhoffAverage_sub_condExp`](https://taucetiproject.org/docs/TauCeti/Probability/Ergodic/PointwiseErgodic.html#MeasureTheory.MeasurePreserving.tendsto_eLpNorm_birkhoffAverage_sub_condExp))
- **Inclusion–exclusion for divisibility patterns** — the probability that n ≤ N is divisible by every prime of S and by none of T is an explicit alternating sum of floor quotients; it equals the Bernoulli product over a complete period, and the 2^|P| atoms of a prime set differ from it by at most 3^|P|/N in total. ([`empiricalMeasure_add_one_real_forall_dvd_and_forall_not_dvd`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticProbability/Patterns.html#TauCeti.Probability.empiricalMeasure_add_one_real_forall_dvd_and_forall_not_dvd), [`sum_abs_empiricalMeasure_add_one_real_forall_dvd_and_forall_not_dvd_sub_prod_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticProbability/Patterns.html#TauCeti.Probability.sum_abs_empiricalMeasure_add_one_real_forall_dvd_and_forall_not_dvd_sub_prod_le))
- **Second-moment comparison for weighted prime sums** — the second moment of a weighted prime divisibility sum about its model centre is within 2L²/N of the model variance, and equals it over a complete period; this is a finite comparison, not the Turán–Kubilius inequality. ([`abs_integral_primeDivisibilitySum_sub_sq_empiricalMeasure_add_one_sub_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticProbability/Moments.html#ArithmeticFunction.abs_integral_primeDivisibilitySum_sub_sq_empiricalMeasure_add_one_sub_le))
- **The chain rule for entropy** — the entropy of a joint finite label is H(Y) + H(X | Y); alongside it, 0 ≤ H ≤ log |A| and additivity under independence. ([`labelEntropy_pair_eq_add`](https://taucetiproject.org/docs/TauCeti/InformationTheory/LabelEntropy.html#TauCeti.labelEntropy_pair_eq_add))

### Notable definitions and infrastructure

- **Additive and completely additive arithmetic functions** ([`IsAdditive`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticFunction/Additive.html#ArithmeticFunction.IsAdditive), [`IsCompletelyAdditive`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticFunction/CompletelyAdditive.html#ArithmeticFunction.IsCompletelyAdditive)), with a strongly additive variant, prime-power and distinct-prime representations, and powers k^f(n) that are (completely) multiplicative. They give ω and Ω a common footing for the limit laws.
- **The weighted prime divisibility sum** ([`primeDivisibilitySum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticFunction/PrimeDivisibilitySum.html#ArithmeticFunction.primeDivisibilitySum)), the finite truncation S(P, a) of ω that Layer 1 will centre and compare with Gaussian moments; it is strongly additive and counts ω at unit weights.
- **Finite-label entropy** ([`labelEntropy`](https://taucetiproject.org/docs/TauCeti/InformationTheory/LabelEntropy.html#TauCeti.labelEntropy)), Shannon entropy in natural units for a label into a finite type, with its conditional version.

### Roadmap coverage

Layer 0 is partial: §§0.1–0.5 (additive functions, weighted prime sums, divisibility probabilities, first and second moments, Boolean patterns) are done, while §§0.6–0.13 (mixed and higher moments, residue and CRT laws, repeated prime factors, arithmetic laws and convergence in distribution, concentration, the growing-prime valuation model) are untouched. Layer 4 is partial: the pointwise, L¹ and Lᵖ ergodic theorems that §§4.1–4.3 aim at are proved, by a maximal-function route, so the colouring lemmas and the canonical orbit limit the README describes do not exist; the Gauss map, its digit laws, Gauss–Kuzmin and the lattice-quotient sections (§4.4 onward) are untouched. Layer 5 is partial: only the finite-label entropy of §5.1a has landed. Layers 1, 2 and 3 are untouched.

## The frontier

- **Mixed and higher finite moments (§0.6)** — exact centred prime-product averages and the weighted k-th moment comparison; these extend the landed pair and pattern formulas directly and are what Layer 1's moment method consumes.
- **Residue laws (§§0.7–0.8)** — residue probabilities with a shifted remainder, the summed error 2R(d − R)/(Nd), and joint laws through CRT; they need only the empirical measure and are independent of the rest.
- **Repeated prime factors (§§0.9–0.11)** — the excess Ω − ω, its mean bound 1 − 1/N, tail and exponential bounds; this is what transfers the ω limit laws to Ω.
- **The Gauss map and its digit frequencies (§§4.4–4.7)** — the Gauss measure, its invariance, exactness and the metric digit law; with ergodic visiting frequencies already proved, the remaining work is the Gauss system itself and its ergodicity.
- **Erdős–Kac (Layer 1)** — comparison with Gaussian moments and removal of the prime cutoff; it needs §0.6 here, Mertens' estimates from AnalyticNumberTheoryPartI, and the moments-to-weak-convergence step from RandomMatrices.
