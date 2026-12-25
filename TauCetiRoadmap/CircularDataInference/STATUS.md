<!--tauceti-status:v1 {"roadmap":"CircularDataInference","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.3 existence and uniqueness of the maximiser exactly when 0 \u003c ‖S‖ \u003c n; 1.4 the Gaussian origin via vmfDirectionKernel","state":"partial"},{"id":"Layer 2","remaining":"the Rayleigh limit (d/n)‖S‖² → χ²(d)","state":"untouched"},{"id":"Layer 3","remaining":"Kuiper's statistic (3.3, its half of 3.4), circle origin invariance 3.1, Watson–Cramér–von Mises relation 3.2, Fourier form 3.5","state":"partial"},{"id":"Layer 4","remaining":"Watson's limit theorem and law, Kuiper's limit theorem","state":"untouched"}],"readme_sha":"f4967c49429c5f2de9d089b32f07781a913102baad31204e9a5942b976f051e3","roadmap":"CircularDataInference","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: CircularDataInference

This file documents the status of the CircularDataInference roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of Layer 1 is proved: the monotonicity and range of the mean resultant length, maximum entropy, and the form of the maximum-likelihood estimate. Its existence-and-uniqueness criterion and the Gaussian origin are still open. Layer 3 has Watson's statistic with distribution-freeness, but nothing on Kuiper's statistic. The Rayleigh test (Layer 2) and the limit laws (Layer 4) have not begun.

### Named results

- **Maximum entropy of the von Mises–Fisher law** — among laws on the sphere with mean vector `A_d(κ) m`, the von Mises–Fisher law has the least relative entropy from the uniform law, and it is the only law that attains it: [`klDiv_vonMisesFisherMeasure_le`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/VonMisesFisher/MaximumEntropy.html#TauCeti.Probability.klDiv_vonMisesFisherMeasure_le).
- **The maximum-likelihood equations** — for a sample with nonzero resultant `S`, a pair `(m, κ)` with `κ ≥ 0` maximises the log-likelihood exactly when `m = S / ‖S‖` and `A_d(κ) = ‖S‖ / n`: [`isMaxOn_vmfLogLikelihood_iff`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/VonMisesFisher/MaximumLikelihood.html#TauCeti.Probability.isMaxOn_vmfLogLikelihood_iff). It is also stated as moment matching, where the fitted mean equals the sample mean: [`isMaxOn_vmfLogLikelihood_iff_integral_eq`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/VonMisesFisher/MaximumLikelihood.html#TauCeti.Probability.isMaxOn_vmfLogLikelihood_iff_integral_eq).
- **Monotonicity and range of the mean resultant length** — for `d ≥ 2`, `A_d` is strictly increasing on `[0, ∞)` and maps it onto `[0, 1)`: [`strictMonoOn_vmfMeanResultantLength`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/VonMisesFisher/MeanResultantLength.html#TauCeti.Probability.strictMonoOn_vmfMeanResultantLength), [`image_vmfMeanResultantLength_Ici`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/VonMisesFisher/MeanResultantLength.html#TauCeti.Probability.image_vmfMeanResultantLength_Ici).
- **Distribution-freeness of Watson's statistic** — for a law with continuous distribution function, the law of `U²` under i.i.d. sampling is the same as for uniform samples on `[0, 1]`: [`map_watsonU2_pi`](https://taucetiproject.org/docs/TauCeti/Statistics/Nonparametric/Watson.html#MeasureTheory.Measure.map_watsonU2_pi).

### Notable definitions and infrastructure

- **The mean resultant length as a cumulant derivative.** `A_d(κ)` is the [derivative of the cumulant generating function](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/VonMisesFisher/MeanResultantLength.html#TauCeti.Probability.deriv_cgf_inner_uniformSphereMeasure) of `⟪m, ·⟫` under the uniform law. Monotonicity and the likelihood analysis both rest on this. The law's mean and covariance are written in terms of [`vmfMeanResultantLength`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/VonMisesFisher/Moments.html#TauCeti.Probability.vmfMeanResultantLength).
- **The von Mises–Fisher law as an exponential family** with the inclusion of the sphere as its statistic, [`vonMisesFisherNaturalMeasure_eq_exponentialFamilyMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/VonMisesFisher/Basic.html#TauCeti.Probability.vonMisesFisherNaturalMeasure_eq_exponentialFamilyMeasure). This is what makes the moment-matching form of the likelihood theorem available.
- **Watson's statistic** `U² = n ∫ (G - ∫ G dP)² dP` with `G = F̂ₙ - F`, [`watsonU2`](https://taucetiproject.org/docs/TauCeti/Statistics/Nonparametric/Watson.html#MeasureTheory.Measure.watsonU2). It is measurable, it is [`n` times a variance](https://taucetiproject.org/docs/TauCeti/Statistics/Nonparametric/Watson.html#MeasureTheory.Measure.watsonU2_eq_card_mul_variance), and for continuous `F` it is invariant under the probability integral transform.

### Roadmap coverage

**Layer 1** is partial.
- Done: 1.1 and 1.2.
- 1.3: the characterisation of the maximisers is proved. The criterion that a unique maximiser exists exactly when `0 < ‖S‖ < n` is not stated as a theorem; a search found no `existsUnique_isMax_vmfLogLikelihood_iff`.
- 1.4 is absent: the tree index has no `vmfDirectionKernel` and no `map_norm_sphereDirection_gaussian`. The supplier fact that a standard Gaussian's direction is uniform and independent of its norm is present.

**Layer 2** is untouched: there is no Rayleigh limit.

**Layer 3** is partial.
- Done: the Watson half of 3.4.
- Missing: Kuiper's statistic (no `kuiperStatistic`), the circle statistics and charts (3.1), the Cramér–von Mises relation 3.2, Kuiper's formula 3.3 and the Fourier form 3.5.

**Layer 4** is untouched: there is no `watsonSeries`, `watsonLimitLaw` or limit theorem.

## The frontier

- **Existence and uniqueness of the maximum-likelihood estimate (1.3).** The characterisation and the range of `A_d` are both in place. What remains is the case analysis: no maximiser when `‖S‖ = n`, and non-uniqueness when `S = 0`.
- **Kuiper's statistic (3.3, 3.4).** Define `kuiperStatistic`, prove the order-statistic formula, then reuse the probability-integral-transform argument already used for `U²` to get distribution-freeness.
- **Watson's statistic and the Cramér–von Mises statistic (3.2), and the Fourier form (3.5).** `U²` and the Cramér–von Mises statistic are both in the tree. 3.2 needs only `∫ F dP = 1/2` for continuous `F`. 3.5 needs Parseval on `AddCircle 1`, and it unlocks Watson's limit theorem 4.1.
- **Independence of the origin on the circle (3.1).** This needs the chart `circleChart` and the circle statistics defined first. It needs nothing beyond the definitions.
- **The Rayleigh limit (2.1) and the Gaussian origin (1.4).** Both depend only on suppliers: the multivariate central limit theorem for 2.1, and the Gaussian direction–norm independence already in the tree for 1.4.
