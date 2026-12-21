<!--tauceti-status:v1 {"roadmap":"MathematicalStatisticsAsymptotic","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175","ts":"2026-12-15T13:40:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Prohorov, full portmanteau and outer Slutsky (2.2); equicontinuity and the convergence theorem in l-infinity(T) (2.3); IsBrownianBridgeLaw (2.4)","state":"partial"},{"id":"Layer 3","remaining":"symmetrization, chaining and bracketing inequalities (3.3); GC and Donsker classes (3.1); entropy numbers (3.2); 3.4-3.6","state":"partial"},{"id":"Layer 4","remaining":"the functional delta method (4.2) and the argmax theorem (4.3)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"nondegenerate U-statistics (6.2), the Hoeffding decomposition (6.3), L-statistics and the trimmed mean (6.4)","state":"partial"},{"id":"Layer 7","remaining":"Le Cam's first and third lemmas, DQM and LAN (7.1-7.3), representation (7.4), the convolution theorem (7.5), local asymptotic minimax (7.6)","state":"partial"},{"id":"Layer 8","remaining":"likelihood ratio, Wald and score tests (8.1), power envelope (8.2), Pitman efficiency (8.3), Pearson with estimated parameters and GMM (8.4)","state":"partial"},{"id":"Layer 9","remaining":"Huber's minimax and saddle point (9.5), Hadamard functionals (9.2), the median (9.3), regression breakdown points (9.4), regression (9.6)","state":"partial"}],"readme_sha":"b75a5631ce09caba8f5869eb5249b3acfe74fa77571f777a4d58510cf9dfb06b","roadmap":"MathematicalStatisticsAsymptotic","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175"}-->
# Status: MathematicalStatisticsAsymptotic

This file documents the status of the MathematicalStatisticsAsymptotic roadmap up until `414a5ac` (2026-12-15T13:40:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the limit theorems in Euclidean space, is done now that Slutsky's lemma holds on varying spaces. Layers 2, 3, 4 and 6–9 are partial: Layer 4 has its Hadamard derivatives but not the functional delta method, and empirical processes have only their first maximal inequality. Layer 5, on M- and Z-estimators, has not begun.

### Named results

- **Slutsky's lemma on varying spaces**: if Xᵢ → Z in law and dist(Yᵢ, Xᵢ) → 0 in probability, then Yᵢ → Z in law ([`TendstoInDistribution.of_tendstoInProbability_dist`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/ConvergenceInMeasure/Slutsky.html#MeasureTheory.TendstoInDistribution.of_tendstoInProbability_dist)). There is also a [joint form](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/ConvergenceInMeasure/Slutsky.html#MeasureTheory.TendstoInDistribution.prodMk_of_tendstoInProbability).
- **Hadamard differentiability of the quantile functional**: at a distribution function with F(ξ) = p and F′(ξ) = f > 0, the quantile functional is Hadamard differentiable with derivative h ↦ −h(ξ)/f, within the monotone functions and tangentially to those continuous at ξ ([`hasHadamardDerivWithinAt_quantileFunctional`](https://taucetiproject.org/docs/TauCeti/Statistics/Asymptotic/QuantileFunctional.html#TauCeti.hasHadamardDerivWithinAt_quantileFunctional)).
- **Pearson's theorem**: for multinomial counts with all cell probabilities positive, Pearson's statistic converges in law to χ² with k − 1 degrees of freedom ([`tendstoInDistribution_pearson`](https://taucetiproject.org/docs/TauCeti/Statistics/Asymptotic/Tests/Pearson.html#TauCeti.tendstoInDistribution_pearson)).
- **Hampel's optimality of the Huber score**: at the standard normal law, among scores with ∫ x φ(x) dΦ(x) = 1 and |φ| ≤ k/(2Φ(k) − 1), the normalized Huber score minimizes ∫ φ² dΦ, uniquely up to null sets ([`integral_sq_huberScore_le_of_abs_le`](https://taucetiproject.org/docs/TauCeti/Statistics/Asymptotic/Robust/HampelOptimality.html#TauCeti.integral_sq_huberScore_le_of_abs_le)).

### Notable definitions and infrastructure

- **Hoffmann-Jørgensen weak convergence.** [`TendstoInOuterDistribution`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/OuterIntegral/WeakConvergence.html#TauCeti.TendstoInOuterDistribution) is built on the [outer integral](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/OuterIntegral/Basic.html#TauCeti.outerIntegral). It comes with the continuous mapping theorem, asymptotic tightness and measurability, the [closed-set half of the portmanteau theorem](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/OuterIntegral/WeakConvergence.html#TauCeti.TendstoInOuterDistribution.limsup_measure_preimage_le), and agreement with Mathlib for measurable maps. Earlier reports missed it.
- **Laws on ℓ^∞(T).** The space has its Borel σ-algebra and continuous linear [marginal maps](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/BoundedFn.html#TauCeti.BoundedFn.marginal). [Tight laws are determined by their finite marginals](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/BoundedFn.html#TauCeti.BoundedFn.ext_of_marginal).
- **The finite sub-Gaussian maximum.** If each of N variables is sub-Gaussian with parameter c, [the expected maximum is at most √(2c log N)](https://taucetiproject.org/docs/TauCeti/Probability/Moments/SubGaussian/Maximum.html#TauCeti.integral_sup'_le_of_hasSubgaussianMGF), with no independence assumed.

### Roadmap coverage

- **Layer 1** is done: the central limit theorems (1.2), Gaussian quadratic forms (1.3), the second-order delta method (1.4) and now all of 1.1, including the o_P/O_P algebra and the transfer of convergence in probability to [contiguous laws](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Contiguity.html#TauCeti.IsContiguous.tendstoInProbability).
- **Layer 2** is partial.
  - 2.1 is done.
  - 2.2 is missing the full portmanteau equivalence with the bounded Lipschitz metric, Prohorov's theorem for arbitrary maps, the extended continuous mapping theorem and Slutsky's lemma for outer convergence.
  - 2.3 has only the Borel structure, the marginals and uniqueness.
  - 2.4 lacks `IsBrownianBridgeLaw`, although the [standard Brownian bridge law](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/Bridge/Standard.html#TauCeti.standardBrownianBridgeMeasure) on continuous paths exists.
- **Layer 3** has only the finite sub-Gaussian maximum of 3.3. The [VC dimension of a set family](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/VCDimSet.html#Set.vcDimSet) and a Sauer–Shelah lemma for finite families are in the tree, ready for 3.5.
- **Layer 4** has 4.1 done. Neither the functional delta method (4.2) nor the argmax theorem (4.3) has landed.
- **Layer 5** is untouched. Sample quantiles are defined, but no milestone is proved.
- **Layers 6–8** each have one milestone:
  - 6.1, the Hájek projection and the projection theorem. U-statistics are defined and shown unbiased, but 6.2–6.4 are open.
  - In 7.5, Anderson's lemma. Contiguity on varying spaces has a sufficient condition from uniformly integrable likelihood ratios.
  - 8.4, Pearson's theorem with known cell probabilities.
- **Layer 9** has:
  - 9.1, except the asymptotic normality of M-functionals.
  - Hampel's half of 9.5.
  - The mean and median of 9.4.

  Huber's minimax property, 9.2, 9.3, the regression breakdown points and 9.6 are missing.

## The frontier

- **The functional delta method (4.2)**: if rₙ(Xₙ − θ) converges in the Hoffmann-Jørgensen sense and φ is Hadamard differentiable tangentially to the limit's support, then rₙ(φ(Xₙ) − φ(θ)) converges. Both the derivative and the convergence notion are in place. Applied to the quantile functional, it feeds 5.8, 9.2 and 9.3.
- **The rest of Hoffmann-Jørgensen convergence (2.2)**: the full portmanteau equivalence, Prohorov's theorem for arbitrary maps and Slutsky's lemma for outer convergence. They gate the 2.3 convergence theorem.
- **Symmetrization and chaining (3.3)**: the Rademacher symmetrization bound for outer expectations and the packing-entropy chaining bound. The bracketing inequality also needs bracketing numbers (3.2).
- **Le Cam's lemmas and local asymptotic normality (7.1–7.3)**: contiguity on varying spaces and Slutsky are now available. What remains is Le Cam's first lemma as an equivalence, the third lemma, and LAN of smooth models. Together with Anderson's lemma, these open the convolution theorem (7.5).
- **Huber's minimax property (9.5)**: the least favourable contaminated law and the saddle-point bound. The Huber score and 9.1 are in place.
