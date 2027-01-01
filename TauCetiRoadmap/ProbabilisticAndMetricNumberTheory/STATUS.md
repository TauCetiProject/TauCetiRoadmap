<!--tauceti-status:v1 {"roadmap":"ProbabilisticAndMetricNumberTheory","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac","ts":"2026-12-26T16:54:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the Kolmogorov–Rogozin inequality of §0.12 and the Kubilius growing-prime model of §0.13","state":"partial"},{"id":"Layer 1","remaining":"§§1.3–1.6: Gaussian moment comparison, cutoff removal, normal order and the Gaussian law, the squarefree family","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"everything beyond §3.3's Chung–Erdős and Kochen–Stone bounds: approximation sets, overlap estimates, Duffin–Schaeffer, GCD graphs, mass transference","state":"partial"},{"id":"Layer 4","remaining":"native convergents in §4.5, the cylinder filtration, exactness and ergodicity of §4.6, the §4.7 digit laws, and §4.8 onward","state":"partial"},{"id":"Layer 5","remaining":"everything beyond the finite-label entropy of §5.1a: short intervals, harmonic two-point averages, random multiplicative models","state":"partial"}],"readme_sha":"60b7849320487ec7738118475ddabe87de4083539800e91f78b6711d6e752ead","roadmap":"ProbabilisticAndMetricNumberTheory","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac"}-->
# Status: ProbabilisticAndMetricNumberTheory

This file documents the status of the ProbabilisticAndMetricNumberTheory roadmap up until `7e5df54` (2026-12-26T16:54:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Birkhoff's pointwise ergodic theorem is proved, and so is invariance of the Gauss measure. The Gauss system now also has cylinders, word matrices and constant-four cylinder distortion. Layer 0 is done through §0.11, and Layer 1 through §1.2. Still missing are Gauss ergodicity and the metric digit laws, the Erdős–Kac route from §1.3 onward, nearly all of Layer 3, and all of Layer 2.

### Named results

- **Birkhoff's pointwise ergodic theorem**: take a measure-preserving map of a finite measure space and an integrable Banach-valued observable. The Birkhoff averages converge almost everywhere to the conditional expectation on the invariant σ-algebra ([`ae_tendsto_birkhoffAverage_condExp`](https://taucetiproject.org/docs/TauCeti/Probability/Ergodic/PointwiseErgodic.html#MeasureTheory.MeasurePreserving.ae_tendsto_birkhoffAverage_condExp)).
- **Invariance of the Gauss measure**: the Gauss map x ↦ fract(1/x) preserves the probability measure with density 1/((1 + x) log 2) ([`measurePreserving_gaussMap`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/GaussMap/Basic.html#TauCeti.measurePreserving_gaussMap)).
- **Cylinder distortion for the Gauss map**: take a digit word w of length n and a Borel set B. The points of the cylinder C_w that the n-th iterate sends into B have Lebesgue measure between m(C_w) m(B)/4 and 4 m(C_w) m(B) ([`volume_restrict_gaussCylinder_mul_le`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/GaussMap/Distortion.html#TauCeti.volume_restrict_gaussCylinder_mul_le), [`volume_restrict_gaussCylinder_inter_preimage_le`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/GaussMap/Distortion.html#TauCeti.volume_restrict_gaussCylinder_inter_preimage_le)). This is the input the tail zero–one law of §4.6 needs.
- **The Gauss logarithmic integral**: the integral of −log x against the Gauss measure is π²/(12 log 2), the constant in Lévy's theorem ([`integral_neg_log_gaussMeasure`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/GaussMap/NegLog.html#TauCeti.integral_neg_log_gaussMeasure)).
- **Transfer of limit laws from ω to Ω**: suppose the centres are common and the scale tends to infinity. Then normalised ω on {1, …, N} converges in distribution to a law ν if and only if normalised Ω does, atoms allowed ([`tendstoInDistribution_cardDistinctFactors_sub_div_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticProbability/Laws.html#TauCeti.Probability.tendstoInDistribution_cardDistinctFactors_sub_div_iff)).

### Notable definitions and infrastructure

- **Gauss cylinders and inverse words** ([`gaussCylinder`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/GaussMap/Cylinder.html#TauCeti.gaussCylinder), [`gaussInverseWord`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/GaussMap/Word.html#TauCeti.gaussInverseWord)): the inverse word maps the irrational unit interval bijectively onto the cylinder, as the fractional linear map of a 2×2 word matrix. Cylinders of length n have diameter at most 1/fib(n + 1)². This is the geometry that the cylinder filtration and its tail argument build on.
- **Finite moment comparison for weighted prime sums** ([`abs_integral_primeDivisibilitySum_sub_pow_empiricalMeasure_add_one_sub_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticProbability/Moments.html#ArithmeticFunction.abs_integral_primeDivisibilitySum_sub_pow_empiricalMeasure_add_one_sub_le)): on {1, …, N}, the k-th central moment is within (3/2)^k L^k/N of the independent Bernoulli(1/p) model. The paired-prime evaluation of that model's even moments has since landed ([`sum_filter_piAntidiag_multinomial_mul_prod_eq_factorial_div_mul_sum_powersetCard`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticProbability/PairedSupports.html#TauCeti.Probability.sum_filter_piAntidiag_multinomial_mul_prod_eq_factorial_div_mul_sum_powersetCard)).
- **The Kochen–Stone bound** ([`inv_le_measure_limsup_of_tail_second_moment`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/SecondMoment.html#MeasureTheory.Measure.inv_le_measure_limsup_of_tail_second_moment)): if the events have divergent total mass and their tail overlaps are at most C times the squared tail mass, then their limsup has measure at least 1/C. This is the measure-theoretic half of the Duffin–Schaeffer argument.

### Roadmap coverage

**Layer 0** is partial. §§0.1–0.11 are done. §0.12 has the [concentration function](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/ProbabilityMeasure/LevyConcentration.html#MeasureTheory.ProbabilityMeasure.concentration) but not the Kolmogorov–Rogozin inequality, and §0.13, the Kubilius model, is untouched.

**Layer 1** is partial. §§1.1–1.2 are done, including the paired-prime contribution, the collision bound and both support bounds. The Gaussian moment comparison, cutoff removal, normal order and the squarefree family (§§1.3–1.6) are not.

**Layer 3** is partial. It has only §3.3's general Chung–Erdős and Kochen–Stone inequalities.

**Layer 4** is partial.
- §§4.1–4.4 are done.
- §4.5 is done except for matching word matrices with Mathlib's convergents and the orbit-product and log-denominator estimates.
- §4.6 has only the constant-four cylinder comparison.
- §4.7 has Khinchin's constant and the logarithmic integral, but not the digit laws themselves.
- §4.8 onward is untouched.

**Layer 5** is partial. Only §5.1a's finite-label entropy is in, now extended by mutual information.

**Layer 2** is untouched.

## The frontier

- **Word matrices as native convergents (§4.5)**: identify the word matrix of a cylinder point with Mathlib's convergent numerators and denominators. Then prove the orbit-product identity and the bounded error between log-denominators and orbit logarithms. The latter is what Lévy's theorem consumes.
- **Gauss exactness and ergodicity (§4.6)**: define the cylinder filtration and show it generates the Borel sets on the irrationals. Then use the cylinder distortion that has landed to prove the tail zero–one law, and from it mixing and ergodicity.
- **Metric digit laws (§4.7)**: once ergodicity is in, Birkhoff's theorem should give the digit frequencies, Khinchin's geometric-mean law and Lévy's theorem. Their constants are already proved.
- **Gaussian moments, then Erdős–Kac (§§1.3–1.5)**: compare the model moments with Gaussian moments, now that the paired and smaller supports are controlled. Removing the cutoff also needs Mertens' estimates from AnalyticNumberTheoryPartI. The ω-to-Ω transfer for the last step is done.
- **Approximation sets and overlaps for Duffin–Schaeffer (§§3.1, 3.3)**: §3.1's approximation sets are not yet defined. The arithmetic overlap estimate also remains, on top of the second-moment bounds that are in.
