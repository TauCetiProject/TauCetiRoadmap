<!--tauceti-status:v1 {"roadmap":"ProbabilisticAndMetricNumberTheory","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§§0.9–0.13: repeated prime factors, arithmetic laws and convergence in distribution, exponential bounds, concentration, growing-prime model","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"the Gauss digit observable and native continued-fraction bridge, then §4.5 onward: exactness, digit laws, Gauss–Kuzmin, lattice quotients","state":"partial"},{"id":"Layer 5","remaining":"everything beyond the finite-label entropy of 5.1a: short intervals, harmonic two-point averages, random multiplicative models","state":"partial"}],"readme_sha":"3945a8884386f8adc567a9d5cce144180a7a69a5e811d55e88ff497d13230d63","roadmap":"ProbabilisticAndMetricNumberTheory","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: ProbabilisticAndMetricNumberTheory

This file documents the status of the ProbabilisticAndMetricNumberTheory roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Birkhoff's pointwise ergodic theorem is proved, and the Gauss map now has its invariant measure. Layer 0's finite laws are done through §0.8, covering divisibility, mixed and higher moments, and residues through CRT. The repeated-prime-factor and limit-law sections of Layer 0 have not started, and neither have Layers 1, 2 and 3.

### Named results

- **Birkhoff's pointwise ergodic theorem** — for a measure-preserving map of a finite measure space and an integrable Banach-valued observable, Birkhoff averages converge almost everywhere to the conditional expectation on the invariant σ-algebra. The Lᵖ mean ergodic theorem and orbit visiting frequencies are proved alongside it. ([`ae_tendsto_birkhoffAverage_condExp`](https://taucetiproject.org/docs/TauCeti/Probability/Ergodic/PointwiseErgodic.html#MeasureTheory.MeasurePreserving.ae_tendsto_birkhoffAverage_condExp))
- **Invariance of the Gauss measure** — the Gauss map x ↦ fract(1/x) preserves the probability measure with density 1/((1 + x) log 2) on (0, 1]. ([`measurePreserving_gaussMap`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/GaussMap.html#TauCeti.measurePreserving_gaussMap))
- **Finite moment comparison for weighted prime sums** — for every k, the k-th moment of a weighted prime divisibility sum on {1, …, N} about its model centre is within (3/2)^k L^k/N of the independent Bernoulli(1/p) model moment, and equals it over a complete period. This is a finite comparison, not a Gaussian limit. ([`abs_integral_primeDivisibilitySum_sub_pow_empiricalMeasure_add_one_sub_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticProbability/Moments.html#ArithmeticFunction.abs_integral_primeDivisibilitySum_sub_pow_empiricalMeasure_add_one_sub_le))
- **Joint residue laws through CRT** — for pairwise coprime moduli with product Q, a bounded statistic of the residue tuple of n ≤ N deviates from its uniform average by at most (U − L)R(Q − R)/(NQ), with R = N mod Q. Over a complete period the residues are independent and uniform. ([`abs_integral_empiricalMeasure_add_one_pi_natCast_sub_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticProbability/JointResidues.html#TauCeti.Probability.abs_integral_empiricalMeasure_add_one_pi_natCast_sub_le))
- **Inclusion–exclusion for divisibility patterns** — the probability that n ≤ N is divisible by every prime of S and by none of T is an explicit alternating sum of floor quotients. Over a complete period it equals the Bernoulli product, and otherwise the total error is at most 3^|P|/N. ([`sum_abs_empiricalMeasure_add_one_real_forall_dvd_and_forall_not_dvd_sub_prod_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticProbability/Patterns.html#TauCeti.Probability.sum_abs_empiricalMeasure_add_one_real_forall_dvd_and_forall_not_dvd_sub_prod_le))

### Notable definitions and infrastructure

- **The Gauss map and Gauss measure** ([`gaussMap`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/GaussMap.html#TauCeti.gaussMap), [`gaussMeasure`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/GaussMap.html#TauCeti.gaussMeasure)) — the map is total, with 0 sent to 0, and the measure has the same null sets as Lebesgue measure on the unit interval. With Birkhoff already proved, this is the measure-preserving system the continued-fraction digit laws will run on.
- **The weighted prime divisibility sum** ([`primeDivisibilitySum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticFunction/PrimeDivisibilitySum.html#ArithmeticFunction.primeDivisibilitySum)) — the finite truncation S(P, a) of ω. Layer 1 centres it and compares it with Gaussian moments.
- **Additive arithmetic functions** ([`IsAdditive`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticFunction/Additive.html#ArithmeticFunction.IsAdditive)) — together with the completely additive and strongly additive variants, these give ω and Ω a common footing for the limit laws.

### Roadmap coverage

Layer 0 is partial. §§0.1–0.8 are done: additive functions, weighted prime sums, divisibility probabilities, first and second moments, Boolean patterns, mixed and higher finite moments, single residues with a shifted remainder, and joint residue laws through CRT. §§0.9–0.13 are untouched: repeated prime factors and the excess Ω − ω, arithmetic laws and convergence in distribution, exponential bounds, concentration, and the growing-prime valuation model. Layer 4 is partial. The pointwise, L¹ and Lᵖ ergodic theorems are proved, by a maximal-function route rather than the colouring argument of §4.2. In §4.4 the Gauss map, the Gauss measure with its interval masses and equivalence to Lebesgue measure, the inverse branches, and invariance are done, but the digit observable `gaussDigit` and its bridge to native continued fractions are not. §4.5 onward is untouched. Layer 5 is partial: only the finite-label entropy of §5.1a, with its chain rule, has landed. Layers 1, 2 and 3 are untouched.

## The frontier

- **Gauss digits (end of §4.4 and §4.5)** — define the digit observable on iterates of the Gauss map, prove the shift identity, and match it with Mathlib's continued-fraction partial denominators on irrationals. After that come the cylinder words and convergents of §4.5.
- **Ergodicity and the metric digit law (§§4.6–4.7)** — exactness of the Gauss system and, through the Birkhoff theorem already proved, the almost-everywhere digit frequency log((a+1)²/(a(a+2)))/log 2. What remains is the cylinder filtration and the exactness argument.
- **The finite centred prime model (§1.1)** — the model moment bounds and the multinomial expansion. These depend only on §0.6, which is now done, so the opening of Layer 1 is unblocked.
- **Repeated prime factors (§§0.9–0.11)** — the excess Ω − ω, its mean bound, and tail and exponential bounds. This is what carries the ω limit laws over to Ω.
- **Erdős–Kac (Layer 1, §§1.3–1.5)** — comparison with Gaussian moments and removal of the prime cutoff. It needs Mertens' estimates from AnalyticNumberTheoryPartI and the step from convergence of moments to weak convergence from RandomMatrices.
