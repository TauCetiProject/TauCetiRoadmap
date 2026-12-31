<!--tauceti-status:v1 {"roadmap":"ScoreBasedDiffusion","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"}],"readme_sha":"e96ecb7dd771ae02690b9b714293fd3e53ccd8ae40eee3dbf172c8ef8361bad5","roadmap":"ScoreBasedDiffusion","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: ScoreBasedDiffusion

This file documents the status of the ScoreBasedDiffusion roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All three layers are done, and so are all three headline theorems, each for an arbitrary data law: the Fokker–Planck equation along a noising path, the pointwise Tweedie formulas with score bounds for bounded data, and the time-reversal identity for the reverse-time generator. Time-integrated score matching, the last open target, and the reversed discrete chain of the Layer 3 examples have now landed too.

### Named results

- **The generator of the reversed path**: hold a second level fixed and move the first time. Then `E[f(X_r) g(X₂)]` changes at rate `−E[(A f)(X_r) g(X₂)]`, where `A` is the generator of Anderson's reverse-time equation with drift `−a x + G ∇ log p_r`. [`hasDerivAt_integral_twoTimeLaw`](https://taucetiproject.org/docs/TauCeti/Probability/ScoreBasedDiffusion/TimeReversal.html#TauCeti.Probability.hasDerivAt_integral_twoTimeLaw)
- **The Fokker–Planck equation along a noising path**: wherever `c ≠ 0` and `s > 0`, the smoothed density of any finite measure satisfies `∂ₜp = −a ∇·(y p) + (G/2) Δp` at every point, with no moment condition. The [variance-preserving case](https://taucetiproject.org/docs/TauCeti/Probability/ScoreBasedDiffusion/FokkerPlanck.html#TauCeti.Probability.hasDerivAt_smoothedDensity_vp) is `∂ₜp = (β/2)(∇·(y p) + Δp)`. [`hasDerivAt_smoothedDensity_path`](https://taucetiproject.org/docs/TauCeti/Probability/ScoreBasedDiffusion/FokkerPlanck.html#TauCeti.Probability.hasDerivAt_smoothedDensity_path)
- **Tweedie's formula, at every point**: the score is `(c m(y) − y)/s²`, where `m` is the posterior mean. Its [second-order companion](https://taucetiproject.org/docs/TauCeti/Probability/ScoreBasedDiffusion/Denoiser/Basic.html#TauCeti.Probability.hasFDerivAt_noisyScore) gives the derivative of the score through the posterior covariance. [`noisyScore_eq_denoiser`](https://taucetiproject.org/docs/TauCeti/Probability/ScoreBasedDiffusion/Denoiser/Basic.html#TauCeti.Probability.noisyScore_eq_denoiser)
- **Score bounds for data in a ball**: if the data lie in the ball of radius `R`, the score has norm at most `(‖y‖ + |c| R)/s²`, its derivative is bounded above as a quadratic form, and the score is globally Lipschitz. [`norm_noisyScore_le_of_ae_norm_le`](https://taucetiproject.org/docs/TauCeti/Probability/ScoreBasedDiffusion/Denoiser/Basic.html#TauCeti.Probability.norm_noisyScore_le_of_ae_norm_le)
- **Time-integrated denoising score matching**: integrated over time with a weight, the denoising objective equals the explicit score-matching objective plus a constant that is independent of the learned field and may be infinite. [`weighted_dsm_eq_weighted_esm_add`](https://taucetiproject.org/docs/TauCeti/Probability/ScoreBasedDiffusion/ScoreMatching.html#ProbabilityTheory.HasLaw.weighted_dsm_eq_weighted_esm_add)

### Notable definitions and infrastructure

- **Two-time laws and backward kernels.** The [two-time law](https://taucetiproject.org/docs/TauCeti/Probability/ScoreBasedDiffusion/TwoTimeLaw.html#TauCeti.Probability.twoTimeLaw) is the joint law of the path at two levels. Its [backward kernel](https://taucetiproject.org/docs/TauCeti/Probability/ScoreBasedDiffusion/TwoTimeLaw.html#TauCeti.Probability.backwardKernel) is given by Bayes' formula and has [mean](https://taucetiproject.org/docs/TauCeti/Probability/ScoreBasedDiffusion/TwoTimeLaw.html#TauCeti.Probability.integral_id_backwardKernel) `m⁻¹(y + v ∇ log p₂(y))`. This turns time reversal into statements about explicit kernels, and it is the reverse update step of a sampler.
- **The posterior moments.** The [denoiser](https://taucetiproject.org/docs/TauCeti/Probability/ScoreBasedDiffusion/Denoiser/Basic.html#TauCeti.Probability.denoiser) and the [posterior covariance](https://taucetiproject.org/docs/TauCeti/Probability/ScoreBasedDiffusion/Denoiser/Basic.html#TauCeti.Probability.posteriorCov) are explicit integrals against the data law. The score bounds and the backward-kernel moments are both proved through them.
- **The variance-preserving grid schedule.** The [grid schedule](https://taucetiproject.org/docs/TauCeti/Probability/ScoreBasedDiffusion/ReversedChain.html#TauCeti.Probability.vpGridSchedule) reads the continuous path on a time grid as a discrete noise schedule. With it, [the reversed chain on a grid](https://taucetiproject.org/docs/TauCeti/Probability/ScoreBasedDiffusion/ReversedChain.html#TauCeti.Probability.isReverseKernel_backwardKernel_vpSignal) identifies the continuous-time backward kernels with the reverse kernels of the discrete denoising chain.

### Roadmap coverage

**All three layers are done.**

- **Layer 1:** the kernel calculus of 1.1 ([composition](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Conditional/BayesUpdate.html#TauCeti.Probability.gaussianKernel_comp), transition kernels, Chapman–Kolmogorov and the variance-preserving semigroup), the Fokker–Planck equations of 1.2 with their three named cases, and the [Wasserstein bound](https://taucetiproject.org/docs/TauCeti/Probability/ScoreBasedDiffusion/Wasserstein.html#TauCeti.Probability.wassersteinEDist_bind_gaussianKernel_le) of 1.3.
- **Layer 2:** the pointwise Tweedie formulas of 2.1, the score bounds of 2.2, and now the time-integrated score matching of 2.3. Its measurability input is the [joint measurability of the score](https://taucetiproject.org/docs/TauCeti/Probability/ScoreBasedDiffusion/Denoiser/Basic.html#Measurable.noisyScore) in level and observation. The two-point example is worked out too: [its score has the expected `tanh` form](https://taucetiproject.org/docs/TauCeti/Probability/ScoreBasedDiffusion/Denoiser/Basic.html#TauCeti.Probability.noisyScore_smul_dirac_add_dirac_neg).
- **Layer 3:** two-time laws, Bayes' formula and both backward-kernel moments (3.1), the two-time generator identity with its one-time and classical forms (3.2), and the reversed discrete chain of the examples.

## The frontier

- **The stationary Ornstein–Uhlenbeck example (Layer 3 examples)**: show that for `μ₀ = N(0, 1)` and `β = 2` the two-time law is symmetric and the reversed generator equals the forward one. A search of the tree index found no such statement. This is a worked check, not a milestone.
- **Kernels versus the stochastic equation**: neither this roadmap nor StochasticCalculus identifies the Gaussian kernels of 1.1 with the transition law of `dX = −(β/2) X dt + √β dB` on `ℝ^d` with time-dependent `β`. The README names this as unclaimed.
- **Beyond the roadmap**: process-level time reversal and continuous-time sampling-error bounds are declared out of scope. They wait on a martingale-problem equivalence for singular, unbounded drifts on `ℝ^d` and on Girsanov's theorem in that setting, from the StochasticCalculus roadmap.
