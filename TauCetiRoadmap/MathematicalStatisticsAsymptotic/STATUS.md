<!--tauceti-status:v1 {"roadmap":"MathematicalStatisticsAsymptotic","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30","ts":"2026-12-09T14:54:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Slutsky's lemma in both forms, IsBoundedInProbabilityAlong and the o_P/O_P algebra on varying spaces (1.1)","state":"partial"},{"id":"Layer 2","remaining":"Hoffmann-Jorgensen convergence (2.2); equicontinuity and the convergence theorem in l-infinity(T) (2.3); Brownian bridge laws (2.4)","state":"partial"},{"id":"Layer 3","remaining":"symmetrization, chaining and bracketing inequalities (3.3); GC and Donsker classes (3.1); entropy numbers (3.2); 3.4-3.6","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"nondegenerate U-statistics (6.2), the Hoeffding decomposition (6.3), L-statistics and the trimmed mean (6.4)","state":"partial"},{"id":"Layer 7","remaining":"Le Cam's lemmas, DQM and LAN (7.1-7.3), the convolution theorem and Gaussian-shift minimax (7.5), local asymptotic minimax (7.6)","state":"partial"},{"id":"Layer 8","remaining":"likelihood ratio, Wald and score tests (8.1), power envelope (8.2), Pitman efficiency (8.3), Pearson with estimated parameters and GMM (8.4)","state":"partial"},{"id":"Layer 9","remaining":"Huber's minimax property and saddle point (9.5), Hadamard functionals (9.2), the median (9.3), breakdown points (9.4), regression (9.6)","state":"partial"}],"readme_sha":"b75a5631ce09caba8f5869eb5249b3acfe74fa77571f777a4d58510cf9dfb06b","roadmap":"MathematicalStatisticsAsymptotic","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30"}-->
# Status: MathematicalStatisticsAsymptotic

This file documents the status of the MathematicalStatisticsAsymptotic roadmap up until `03c4c88` (2026-12-09T14:54:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is finished. Layer 1 lacks only Slutsky's lemma and the rest of the convergence-in-probability algebra on varying spaces. Layer 2 has outer integrals and the measurable structure of ℓ^∞(T), but nothing yet on weak convergence of arbitrary maps. Empirical processes (Layer 3) have their first maximal inequality, and each of the statistical Layers 6–9 has at least one milestone. The functional delta method and M- and Z-estimators (Layers 4 and 5) have not begun.

### Named results

- **The second-order delta method** — if √n(Tₙ − θ) → Z in law and g has derivative zero and second derivative D₂ at θ, then n(g(Tₙ) − g(θ)) → ½D₂(Z, Z) in law. ([`tendstoInDistribution_second_order_delta_method`](https://taucetiproject.org/docs/TauCeti/Statistics/Asymptotic/Euclidean/SecondOrderDeltaMethod.html#TauCeti.tendstoInDistribution_second_order_delta_method)).
- **Hampel's optimality of the Huber score** — at the standard normal law, among scores with ∫ x φ(x) dΦ(x) = 1 and |φ| ≤ k/(2Φ(k) − 1), the normalized Huber score minimizes ∫ φ² dΦ, uniquely up to null sets ([`integral_sq_huberScore_le_of_abs_le`](https://taucetiproject.org/docs/TauCeti/Statistics/Asymptotic/Robust/HampelOptimality.html#TauCeti.integral_sq_huberScore_le_of_abs_le)).
- **Pearson's theorem** — for multinomial counts with all cell probabilities positive, Pearson's statistic converges in law to χ² with k − 1 degrees of freedom ([`tendstoInDistribution_pearson`](https://taucetiproject.org/docs/TauCeti/Statistics/Asymptotic/Tests/Pearson.html#TauCeti.tendstoInDistribution_pearson)).
- **Anderson's lemma** — a bowl-shaped loss has risk under N(0, S) no larger than under N(0, S) convolved with any probability measure ([`lintegral_multivariateGaussian_le_conv`](https://taucetiproject.org/docs/TauCeti/Statistics/Asymptotic/LimitsOfExperiments/Anderson.html#TauCeti.lintegral_multivariateGaussian_le_conv)).
- **The multivariate Lindeberg–Feller theorem** — row sums of independent centred random vectors converge to N(0, S) when the covariances converge and the Lindeberg condition holds ([`tendstoInDistribution_sum_of_lindeberg`](https://taucetiproject.org/docs/TauCeti/Probability/CentralLimitTheorem/Multivariate.html#TauCeti.tendstoInDistribution_sum_of_lindeberg)).

### Notable definitions and infrastructure

- **Outer integrals.** The real [`outerIntegral`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/OuterIntegral/Basic.html#TauCeti.outerIntegral) and the extended-valued [`outerLIntegral`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/OuterIntegral/LIntegral.html#TauCeti.outerLIntegral) come with measurable covers, Markov's inequality, monotone convergence and Fatou's lemma. Hoffmann-Jørgensen convergence and Layer 3 rest on them.
- **Laws on ℓ^∞(T).** The space has its Borel σ-algebra and continuous linear [marginal maps](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/BoundedFn.html#TauCeti.BoundedFn.marginal). [Tight laws are determined by their finite marginals](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/BoundedFn.html#TauCeti.BoundedFn.ext_of_marginal) (van der Vaart–Wellner, Lemma 1.5.3), the uniqueness half of the 2.3 convergence theorem.
- **The finite sub-Gaussian maximum.** If each of N variables has a sub-Gaussian moment generating function with parameter c, then [the expected maximum is at most √(2c log N)](https://taucetiproject.org/docs/TauCeti/Probability/Moments/SubGaussian/Maximum.html#TauCeti.integral_sup'_le_of_hasSubgaussianMGF), with no independence assumed. There is also [a version for absolute values](https://taucetiproject.org/docs/TauCeti/Probability/Moments/SubGaussian/Maximum.html#TauCeti.integral_sup'_abs_le_of_hasSubgaussianMGF).

### Roadmap coverage

Layers 1, 2, 3, 6, 7, 8 and 9 are partial; Layers 4 and 5 are untouched.

- **Layer 1.** 1.2 (Lindeberg–Feller and the multivariate central limit theorem), 1.3 (Gaussian quadratic forms) and 1.4 (the second-order delta method) are in place. 1.1 has convergence in probability on varying spaces and the fact that convergence in law implies boundedness in probability. Not established here: `IsBoundedInProbabilityAlong`, most of the o_P/O_P algebra, and Slutsky's lemma in either form.
- **Layer 2.** 2.1 is done. 2.3 has the Borel structure, the marginals and uniqueness from marginals, but lacks asymptotic equicontinuity, the convergence theorem, concentration on UC(T, ρ) and Gaussian limits. 2.2 and 2.4 have not started.
- **Layer 3.** Only the finite sub-Gaussian maximum of 3.3 has landed. Symmetrization, chaining and the bracketing maximal inequality (3.3) have not, and neither have the definitions of Glivenko–Cantelli and Donsker classes (3.1) or anything from 3.2 and 3.4–3.6.
- **Layers 6–8.** Each has a single milestone: the Hájek projection and projection theorem (6.1), Anderson's lemma (7.5), and Pearson's theorem with known cell probabilities (8.4).
- **Layer 9.** 9.1 is done apart from the asymptotic normality of M-functionals, which waits on 5.3. Hampel's half of 9.5 is done. Huber's minimax property and the saddle point (9.5), Hadamard differentiable functionals (9.2), the median (9.3), breakdown points (9.4) and regression M-estimators (9.6) are not.

## The frontier

- **Slutsky on varying spaces (1.1)**: both forms of Slutsky's lemma, `IsBoundedInProbabilityAlong` and the remaining o_P/O_P algebra. Layers 5–8 depend on it.
- **Symmetrization and chaining (3.3)**: the Rademacher symmetrization bound for outer expectations and the packing-entropy chaining bound. The finite sub-Gaussian maximum and outer integrals are both in place. The bracketing inequality also needs bracketing numbers (3.2).
- **Hoffmann-Jørgensen convergence (2.2)**: `TendstoInOuterDistribution` with its portmanteau theorem, asymptotic tightness and Prohorov's theorem for arbitrary maps. It gates the 2.3 convergence theorem and the Donsker theorems.
- **Huber's minimax property (9.5)**: construct the least favourable law G₀ and show V(ψₖ, G) ≤ V(ψₖ, G₀) = 1/I(G₀) over symmetric contaminations, then prove the saddle-point bound. The Huber score and 9.1 are in place.
- **Le Cam's lemmas and local asymptotic normality (7.1–7.3)**: these need only Layers 1–2 and the contiguity supplied by MathematicalStatisticsFoundations; with Anderson's lemma, they open the convolution theorem (7.5).
