<!--tauceti-status:v1 {"roadmap":"MathematicalStatisticsAsymptotic","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e","ts":"2026-12-22T14:26:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Prohorov for arbitrary maps and the BL1 characterization (2.2); equicontinuity, the convergence theorem, UC(T, rho) and Gaussian limits (2.3)","state":"partial"},{"id":"Layer 3","remaining":"IsGlivenkoCantelli (3.1); bracketing and covering numbers (3.2); symmetrization, chaining, bracketing inequality (3.3); 3.4-3.6","state":"partial"},{"id":"Layer 4","remaining":"the argmax theorem (4.3); the outer-probability remainder form of the functional delta method","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"the Hoeffding decomposition and degenerate U-statistics (6.3); L-statistics and the trimmed mean (6.4)","state":"partial"},{"id":"Layer 7","remaining":"Le Cam's lemmas, DQM and LAN (7.1-7.3), representation (7.4), the convolution theorem (7.5), local asymptotic minimax (7.6), superefficiency (7.7)","state":"partial"},{"id":"Layer 8","remaining":"classical tests (8.1), power envelope (8.2), local power, Pitman efficiency and efficacies (8.3), estimated-parameter Pearson and GMM (8.4)","state":"partial"},{"id":"Layer 9","remaining":"Huber's minimax property (9.5), Hadamard functionals (9.2), the median (9.3), regression breakdown points (9.4), regression M-estimators (9.6)","state":"partial"}],"readme_sha":"b75a5631ce09caba8f5869eb5249b3acfe74fa77571f777a4d58510cf9dfb06b","roadmap":"MathematicalStatisticsAsymptotic","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e"}-->
# Status: MathematicalStatisticsAsymptotic

This file documents the status of the MathematicalStatisticsAsymptotic roadmap up until `205ff03` (2026-12-22T14:26:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done. Layer 4 now lacks only the argmax theorem, and Layer 6 has its first two milestones. Weak convergence of arbitrary maps and empirical processes are partial: Donsker classes and Brownian bridge laws exist, but no class has been proved Donsker. Layer 5, M- and Z-estimators, has not begun.

### Named results

- **The functional delta method** — if rₙ(Tₙ − θ) converges weakly to a law on a separable part of the tangent set and φ is Hadamard differentiable at θ, then rₙ(φ(Tₙ) − φ(θ)) converges weakly to the image law under the derivative ([`tendstoInOuterDistribution_functional_delta_method`](https://taucetiproject.org/docs/TauCeti/Statistics/Asymptotic/FunctionalDeltaMethod.html#TauCeti.tendstoInOuterDistribution_functional_delta_method)).
- **Asymptotic normality of U-statistics** — for a symmetric square-integrable kernel of order m, √n(Uₙ − θ) → N(0, m²ζ₁) (van der Vaart, Thm 12.3; [`tendstoInDistribution_uStatistic`](https://taucetiproject.org/docs/TauCeti/Statistics/Asymptotic/UStatistics/Normality.html#MeasureTheory.Measure.tendstoInDistribution_uStatistic)).
- **The limit of a Donsker class is its Brownian bridge** — every weak limit of the empirical process of a square-integrable Donsker class is the P-Brownian bridge law ([`IsDonsker.isBrownianBridgeLaw`](https://taucetiproject.org/docs/TauCeti/Statistics/Asymptotic/EmpiricalProcess/Donsker.html#TauCeti.IsDonsker.isBrownianBridgeLaw)).
- **The Hodges–Lehmann bound** — every probability density with finite variance σ² and square-integrable has 12σ²(∫f²)² ≥ 108/125, with equality for the parabolic density ([`le_twelve_mul_variance_mul_sq_integral_sq`](https://taucetiproject.org/docs/TauCeti/Statistics/Asymptotic/HodgesLehmannBound.html#TauCeti.le_twelve_mul_variance_mul_sq_integral_sq)).
- **Pearson's theorem** — for multinomial counts with all cell probabilities positive, Pearson's statistic converges in law to χ² with k − 1 degrees of freedom ([`tendstoInDistribution_pearson`](https://taucetiproject.org/docs/TauCeti/Statistics/Asymptotic/Tests/Pearson.html#TauCeti.tendstoInDistribution_pearson)).

### Notable definitions and infrastructure

- **Hoffmann-Jørgensen weak convergence.** [`TendstoInOuterDistribution`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/OuterIntegral/WeakConvergence.html#TauCeti.TendstoInOuterDistribution) handles non-measurable maps through outer integrals. It has the full portmanteau theorem, continuous mapping and the extended continuous mapping theorem on varying domains, Slutsky's lemma, and agreement with Mathlib for measurable maps.
- **Brownian bridge laws on ℓ^∞(T).** [`IsBrownianBridgeLaw`](https://taucetiproject.org/docs/TauCeti/Statistics/Asymptotic/EmpiricalProcess/BrownianBridge.html#TauCeti.IsBrownianBridgeLaw) is a tight law with the centred Gaussian marginals of the class. It is unique because [tight laws are determined by their finite marginals](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/BoundedFn.html#TauCeti.BoundedFn.ext_of_marginal).
- **Hadamard differentiability.** [`HasHadamardDerivWithinAt`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/HadamardDeriv.html#TauCeti.HasHadamardDerivWithinAt) is defined within a domain and tangentially to a set. It has a chain rule, and the [quantile functional](https://taucetiproject.org/docs/TauCeti/Statistics/Asymptotic/QuantileFunctional.html#TauCeti.hasHadamardDerivWithinAt_quantileFunctional) is an instance.

### Roadmap coverage

- **Layer 1** is done.
- **Layer 2** is partial.
  - 2.1 and 2.4 are done. Existence of bridge laws is left to Layer 3, as the README intends.
  - 2.2 is done except Prohorov's theorem for arbitrary maps and the uniform bounded-Lipschitz characterization.
  - 2.3 has only the Borel structure, the marginals and uniqueness. Equicontinuity, the convergence theorem, concentration on UC(T, ρ) and Gaussian limits are missing.
- **Layer 3** is partial.
  - 3.1 is done except the definition of Glivenko–Cantelli classes in the outer almost-sure sense.
  - 3.3 has only the finite sub-Gaussian maximum.
  - 3.2 and 3.4–3.6 are untouched.
- **Layer 4** has 4.1 and 4.2. The argmax theorem (4.3) is missing, and so is the outer-probability form of the delta method's remainder.
- **Layer 5** is untouched. Sample quantiles are defined.
- **Layer 6** has 6.1 and 6.2. The Hoeffding decomposition, degenerate U-statistics and L-statistics (6.3–6.4) are missing.
- **Layer 7** has Anderson's lemma from 7.5, and contiguity with a uniform-integrability criterion. Le Cam's lemmas, DQM and LAN, the representation, convolution and minimax theorems, and superefficiency are missing.
- **Layer 8** has Pearson's theorem from 8.4 and the Hodges–Lehmann bound from 8.3. Classical tests (8.1), the power envelope (8.2), local power and Pitman efficiencies, and GMM are missing.
- **Layer 9** has:
  - 9.1, except asymptotic normality of M-functionals.
  - [Hampel's optimality of the Huber score](https://taucetiproject.org/docs/TauCeti/Statistics/Asymptotic/Robust/HampelOptimality.html#TauCeti.integral_sq_huberScore_le_of_abs_le), from 9.5.
  - The breakdown points of the mean and median, from 9.4.

  Huber's minimax property, 9.2, 9.3, the regression breakdown points and 9.6 are missing.

## The frontier

- **Sample quantiles (5.8)**: apply the functional delta method to the quantile functional to get √n(Fₙ⁻¹(p) − ξ) → N(0, p(1 − p)/f²). Both ingredients are in place. The F-Brownian bridge limit of the empirical distribution function (3.4) is not.
- **The convergence theorem in ℓ^∞(T) (2.3)**: weak convergence from converging marginals plus asymptotic uniform equicontinuity. Without it no class is provably Donsker.
- **Prohorov's theorem for arbitrary maps (2.2)**: an asymptotically tight, asymptotically measurable sequence has a weakly convergent subsequence.
- **Pitman efficiency and the one-sample tests (8.3)**: the local power expansion, the efficiency theorem, and the efficacies of the sign, Wilcoxon and t tests. U-statistic normality and the Hodges–Lehmann bound are now available.
- **Le Cam's lemmas and LAN (7.1–7.3)**: Le Cam's first lemma as an equivalence, the third lemma, and LAN of smooth models. These, with Anderson's lemma, open the convolution theorem.
