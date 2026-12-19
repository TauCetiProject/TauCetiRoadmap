<!--tauceti-status:v1 {"roadmap":"ProbabilisticAndMetricNumberTheory","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f","ts":"2026-12-13T02:42:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.10 convergence in distribution, §0.11 exponential bounds for Ω − ω, Kolmogorov–Rogozin in §0.12, and the Kubilius model of §0.13","state":"partial"},{"id":"Layer 1","remaining":"§§1.2–1.6: paired supports and collisions, Gaussian moment comparison, cutoff removal, normal order and the Gaussian law","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"gaussDigit and its continued-fraction bridge, §4.5 words, §4.6 exactness, the §4.7 digit laws and Lévy's theorem, and §4.8 onward","state":"partial"},{"id":"Layer 5","remaining":"everything beyond the finite-label entropy of 5.1a: short intervals, harmonic two-point averages, random multiplicative models","state":"partial"}],"readme_sha":"60b7849320487ec7738118475ddabe87de4083539800e91f78b6711d6e752ead","roadmap":"ProbabilisticAndMetricNumberTheory","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f"}-->
# Status: ProbabilisticAndMetricNumberTheory

This file documents the status of the ProbabilisticAndMetricNumberTheory roadmap up until `7b8485a` (2026-12-13T02:42:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Birkhoff's pointwise ergodic theorem is proved, and the Gauss map has its invariant measure and the logarithmic integral behind Lévy's constant. Layer 0's finite laws are done through §0.9, and Layer 1 has its finite prime model. The limit-law sections of Layer 0, everything in Layer 1 from §1.2 on, the Gauss digits and ergodicity, and all of Layers 2 and 3 have not started.

### Named results

- **Birkhoff's pointwise ergodic theorem** — for a measure-preserving map of a finite measure space and an integrable Banach-valued observable, Birkhoff averages converge almost everywhere to the conditional expectation on the invariant σ-algebra. ([`ae_tendsto_birkhoffAverage_condExp`](https://taucetiproject.org/docs/TauCeti/Probability/Ergodic/PointwiseErgodic.html#MeasureTheory.MeasurePreserving.ae_tendsto_birkhoffAverage_condExp))
- **Invariance of the Gauss measure** — the Gauss map x ↦ fract(1/x) preserves the probability measure with density 1/((1 + x) log 2) on (0, 1]. ([`measurePreserving_gaussMap`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/GaussMap.html#TauCeti.measurePreserving_gaussMap))
- **The Gauss logarithmic integral** — the integral of −log x against the Gauss measure is π²/(12 log 2), the constant in Lévy's theorem on continued-fraction denominators. ([`integral_neg_log_gaussMeasure`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/GaussMap/NegLog.html#TauCeti.integral_neg_log_gaussMeasure))
- **Finite moment comparison for weighted prime sums** — for every k, the k-th moment of a weighted prime divisibility sum on {1, …, N} about its model centre is within (3/2)^k L^k/N of the independent Bernoulli(1/p) model moment, and equals it over a complete period. ([`abs_integral_primeDivisibilitySum_sub_pow_empiricalMeasure_add_one_sub_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticProbability/Moments.html#ArithmeticFunction.abs_integral_primeDivisibilitySum_sub_pow_empiricalMeasure_add_one_sub_le))
- **The ω-to-Ω distribution sandwich** — on {1, …, N}, with a common centre b and scale s, the distribution function of (Ω − b)/s lies below that of (ω − b)/s and above its δ-shift minus (1 − 1/N)/(sδ). ([`empiricalMeasure_add_one_real_cardDistinctFactors_sub_div_le_sub_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticProbability/RepeatedFactors.html#TauCeti.Probability.empiricalMeasure_add_one_real_cardDistinctFactors_sub_div_le_sub_le))

### Notable definitions and infrastructure

- **The Gauss map and Gauss measure** ([`gaussMap`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/GaussMap.html#TauCeti.gaussMap), [`gaussMeasure`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/GaussMap.html#TauCeti.gaussMeasure)) — the measure has the same null sets as Lebesgue measure on the unit interval; with Birkhoff proved, this is the system the continued-fraction digit laws will run on.
- **Khinchin's constant** ([`khinchinConstant`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/ContinuedFractions/KhinchinConstant.html#TauCeti.khinchinConstant)) — defined as the exponential of its logarithmic digit series, which is shown to converge, and shown to exceed 1. It is the target value for Khinchin's geometric-mean law.
- **The concentration function of a real law** ([`concentration`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/ProbabilityMeasure/LevyConcentration.html#MeasureTheory.ProbabilityMeasure.concentration)) — the largest mass of an open interval of radius δ; it is the quantity the Kolmogorov–Rogozin inequality controls.

### Roadmap coverage

Layer 0 is partial. §§0.1–0.9 are done: from additive functions and divisibility moments through joint residues and the repeated-factor excess Ω − ω. In §0.12 the concentration function and its API are done but the Kolmogorov–Rogozin inequality is not. §0.10 (arithmetic laws and convergence in distribution), §0.11 (exponential bounds for repeated factors) and §0.13 (the Kubilius growing-prime model) are untouched. Layer 1 is partial: §1.1, the centred Bernoulli moment bounds and the multinomial expansion of the model moment, is done, and §§1.2–1.6 are not. Layer 4 is partial. The pointwise, L¹ and Lᵖ ergodic theorems are proved, by a maximal-function route rather than §4.2's colouring argument. §4.4 is done apart from the digit observable `gaussDigit` and its bridge to native continued fractions. In §4.7, Khinchin's constant and the Gauss logarithmic integral are done, but the digit and word frequencies, Khinchin's geometric-mean law and Lévy's theorem are not. §§4.5, 4.6 and 4.8 onward are untouched. Layer 5 is partial: only the finite-label entropy of §5.1a has landed. Layers 2 and 3 are untouched.

## The frontier

- **Gauss digits (end of §4.4, then §4.5)** — define the digit observable on iterates of the Gauss map, prove the shift identity, and match it with Mathlib's continued-fraction partial denominators on irrationals. Every remaining digit law in Layer 4 depends on this.
- **Exactness and the metric digit laws (§§4.6–4.7)** — ergodicity of the Gauss system through cylinder filtrations, then, via Birkhoff, the almost-everywhere digit frequency, Khinchin's geometric-mean law and Lévy's theorem. Their constants are in place; integrability of the logarithm of the first digit is not.
- **Paired supports and collision control (§1.2)** — the paired-prime contribution ((2r)!/2^r)H_r to the multinomial model moment, and the collision bound for the other supports. It builds directly on §1.1.
- **Transfer from ω to Ω in the limit (§§0.10–0.11)** — arithmetic CDFs and characteristic functions, the vanishing normalised excess mean, and the exponential and fixed-moment bounds for Ω − ω. The finite sandwich these need is done.
- **Erdős–Kac (§§1.3–1.5)** — removing the prime cutoff and reaching the Gaussian law. It needs Mertens' estimates from AnalyticNumberTheoryPartI and the step from convergence of moments to weak convergence from RandomMatrices.
