<!--tauceti-status:v1 {"roadmap":"MathematicalStatisticsAsymptotic","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c","ts":"2026-12-28T10:20:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Prohorov's theorem for arbitrary maps and the uniform BL1 characterization (2.2)","state":"partial"},{"id":"Layer 3","remaining":"IsGlivenkoCantelli (3.1); bracketing and covering numbers (3.2); symmetrization, chaining, bracketing inequality (3.3); 3.4-3.6","state":"partial"},{"id":"Layer 4","remaining":"the outer-probability remainder clause of the functional delta method (4.2)","state":"partial"},{"id":"Layer 5","remaining":"5.1-5.5 and 5.7; the sqrt(n) corollary and modal interval of 5.6","state":"partial"},{"id":"Layer 6","remaining":"the Hoeffding decomposition and degenerate U-statistics (6.3); L-statistics and the trimmed mean (6.4)","state":"partial"},{"id":"Layer 7","remaining":"Le Cam's lemmas, DQM and LAN (7.1-7.3), representation (7.4), the convolution theorem (7.5), local asymptotic minimax (7.6), superefficiency (7.7)","state":"partial"},{"id":"Layer 8","remaining":"classical tests (8.1), power envelope (8.2), local power, Pitman efficiency and efficacies (8.3), estimated-parameter Pearson and GMM (8.4)","state":"partial"},{"id":"Layer 9","remaining":"influence function of the median (9.3), Huber's minimax property (9.5), Hadamard functionals (9.2), regression breakdown points (9.4), regression M-estimators (9.6)","state":"partial"}],"readme_sha":"0a31c74807141b6623b2a43eecc4b6919b735e8ef727f15dfcf83e534060fdbf","roadmap":"MathematicalStatisticsAsymptotic","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c"}-->
# Status: MathematicalStatisticsAsymptotic

This file documents the status of the MathematicalStatisticsAsymptotic roadmap up until `aa5dd2c` (2026-12-28T10:20:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done. Layer 4 is done except the remainder form of the functional delta method. In Layer 2, only Prohorov's theorem for arbitrary maps and the bounded-Lipschitz characterization are missing. Layer 5 has its rate theorem and the full sample-quantile milestone. Empirical processes (Layer 3) are still thin: no concrete class has been proved Glivenko–Cantelli or Donsker. Layers 6–9 have isolated milestones each.

### Named results

- **Asymptotic normality of sample quantiles and the Bahadur representation** — if F(ξ) = p and F has derivative f > 0 at ξ, then √n(Fₙ⁻¹(p) − ξ) → N(0, p(1 − p)/f²), and the error is (p − Fₙ(ξ))/f up to o_P(n^{-1/2}) ([`tendstoInDistribution_sampleQuantile`](https://taucetiproject.org/docs/TauCeti/Statistics/Asymptotic/SampleQuantile.html#TauCeti.tendstoInDistribution_sampleQuantile), [`tendstoInProbability_bahadur_remainder`](https://taucetiproject.org/docs/TauCeti/Statistics/Asymptotic/SampleQuantile.html#TauCeti.tendstoInProbability_bahadur_remainder)).
- **Weak convergence in ℓ^∞(T) from marginals and equicontinuity** — converging finite marginals plus asymptotic uniform equicontinuity for a totally bounded semimetric give a tight weak limit (van der Vaart, Thm 18.14). The converse also holds ([`tendstoInOuterDistribution_of_marginal_of_equicontinuous`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/BoundedFn/WeakConvergence.html#TauCeti.tendstoInOuterDistribution_of_marginal_of_equicontinuous)).
- **The functional delta method** — if rₙ(Tₙ − θ) converges weakly to a law on a separable part of the tangent set and φ is Hadamard differentiable at θ, then rₙ(φ(Tₙ) − φ(θ)) converges weakly to the image law under the derivative ([`tendstoInOuterDistribution_functional_delta_method`](https://taucetiproject.org/docs/TauCeti/Statistics/Asymptotic/FunctionalDeltaMethod.html#TauCeti.tendstoInOuterDistribution_functional_delta_method)).
- **The argmax continuous mapping theorem** — suppose criteria converge weakly in ℓ^∞(K) on every compact K to a limit with upper semicontinuous paths and a unique tight maximizer. Then uniformly tight near-maximizers converge to that maximizer ([`tendstoInOuterDistribution_argmax`](https://taucetiproject.org/docs/TauCeti/Statistics/Asymptotic/Argmax.html#TauCeti.tendstoInOuterDistribution_argmax)).
- **Asymptotic normality of U-statistics** — for a symmetric square-integrable kernel of order m, √n(Uₙ − θ) → N(0, m²ζ₁) (van der Vaart, Thm 12.3; [`tendstoInDistribution_uStatistic`](https://taucetiproject.org/docs/TauCeti/Statistics/Asymptotic/UStatistics/Normality.html#MeasureTheory.Measure.tendstoInDistribution_uStatistic)).

### Notable definitions and infrastructure

- **Hoffmann-Jørgensen weak convergence.** [`TendstoInOuterDistribution`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/OuterIntegral/WeakConvergence.html#TauCeti.TendstoInOuterDistribution) handles non-measurable maps through outer integrals. It comes with the portmanteau theorem, continuous mapping on varying domains, Slutsky's lemma and agreement with Mathlib for measurable maps.
- **Donsker classes and Brownian bridge laws.** Two definitions fix the target of Layer 3: [`IsDonsker`](https://taucetiproject.org/docs/TauCeti/Statistics/Asymptotic/EmpiricalProcess/Donsker.html#TauCeti.IsDonsker) and [`IsBrownianBridgeLaw`](https://taucetiproject.org/docs/TauCeti/Statistics/Asymptotic/EmpiricalProcess/BrownianBridge.html#TauCeti.IsBrownianBridgeLaw). A Donsker limit is the bridge, and the bridge is unique. Tight Gaussian laws on ℓ^∞(T) are [concentrated on UC(T, ρ)](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/BoundedFn/Gaussian.html#TauCeti.BoundedFn.measure_uniformContinuousSubmodule_compl_eq_zero_of_isTightMeasureSet_of_gaussian) for their standard-deviation semimetric.
- **Hadamard differentiability.** [`HasHadamardDerivWithinAt`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/HadamardDeriv.html#TauCeti.HasHadamardDerivWithinAt) is taken within a domain and tangentially to a set. It has a chain rule, and the [quantile functional](https://taucetiproject.org/docs/TauCeti/Statistics/Asymptotic/QuantileFunctional.html#TauCeti.hasHadamardDerivWithinAt_quantileFunctional) is an instance.

### Roadmap coverage

- **Layer 1** is done.
- **Layer 2** is done except Prohorov's theorem for arbitrary maps and the uniform BL₁ characterization, both in 2.2.
- **Layer 3** is partial:
  - 3.1 lacks only the Glivenko–Cantelli definition.
  - 3.2 has only pointwise separability.
  - 3.3 has only the finite sub-Gaussian maximum.
  - 3.4–3.6 are untouched.
- **Layer 4** is done apart from the remainder clause of 4.2, that the linearization error tends to zero in outer probability.
- **Layer 5** has the rate theorem of 5.6, without its √n corollary or the modal interval, and all of 5.8. Consistency, Wald, Z- and M-estimators, one-step estimators and misspecification (5.1–5.5, 5.7) are untouched.
- **Layer 6** has 6.1–6.2. The Hoeffding decomposition, degenerate U-statistics and L-statistics (6.3–6.4) are missing.
- **Layer 7** has contiguity with a uniform-integrability criterion and Anderson's lemma. Everything else is missing.
- **Layer 8** has Pearson's theorem and the Hodges–Lehmann bound. Classical tests, the power envelope, Pitman efficiency and GMM are missing.
- **Layer 9** has:
  - 9.1, except normality of M-functionals.
  - The median contamination bound from 9.3.
  - The mean and median breakdown points from 9.4.
  - Hampel's optimality from 9.5.

  Missing: the median's influence function, Huber's minimax property, 9.2, the regression breakdown points and 9.6.

## The frontier

- **Random indices on a Donsker class (3.6)**: show 𝔾ₙf_{τₙ} − 𝔾ₙf_{t₀} → 0 when ‖f_{τₙ} − f_{t₀}‖_{L²} → 0. The two inputs it needs, the Gaussian clause and the converse of the convergence theorem in 2.3, are both now in place.
- **The classical Glivenko–Cantelli and Donsker theorems (3.4)**: the convergence theorem in ℓ^∞(T) now supplies the conclusion. Still missing are bracketing numbers (3.2), the bracketing maximal inequality (3.3) and the `IsGlivenkoCantelli` definition.
- **Prohorov's theorem for arbitrary maps (2.2)**: an asymptotically tight, asymptotically measurable sequence has a weakly convergent subsequence. Asymptotic tightness is already defined.
- **Consistency and Z-estimators (5.1, 5.3)**: consistency of approximate maximizers needs only Layer 1. Z-estimator normality then needs 3.6 for its remainder.
- **Le Cam's lemmas and LAN (7.1–7.3)**: Le Cam's first lemma as an equivalence, the third lemma, and LAN of models differentiable in quadratic mean. Together with Anderson's lemma, these open the convolution theorem.
