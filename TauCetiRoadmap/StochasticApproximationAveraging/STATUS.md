<!--tauceti-status:v1 {"roadmap":"StochasticApproximationAveraging","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c","ts":"2026-12-28T10:20:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"only the README's Rademacher-noise scalar example","state":"done"},{"id":"Layer 3","remaining":"worked examples only: the rotation-dominated limit covariance 1/17 and the scalar (t + 1)^(−α) variance","state":"done"},{"id":"Layer 4","remaining":"the worked example Γ = A⁻¹ for [[1, 4], [−4, 1]]","state":"done"}],"readme_sha":"e2af2d110d1ebd06036f4bd69eda5daf8fe6bce6488890fe3c3fc57139b7d822","roadmap":"StochasticApproximationAveraging","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c"}-->
# Status: StochasticApproximationAveraging

This file documents the status of the StochasticApproximationAveraging roadmap up until `aa5dd2c` (2026-12-28T10:20:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All four headline theorems are proved: the gain lemma, asymptotic linearity, the Polyak–Ruppert central limit theorem and the optimality of the averaged covariance. What remains is a few of the README's worked examples, chiefly the two-dimensional rotation-dominated limit covariance.

### Named results

- **The Polyak–Ruppert central limit theorem** — for a positively stable `A`, admissible steps, measurable `R` satisfying the linearization hypothesis and i.i.d. centred square-integrable noise with covariance `S`, the scaled averaged error `√t (x̄ t − x⋆)` converges in law to `N(0, A⁻¹ S A⁻ᵀ)`. The start need only be almost everywhere measurable, not deterministic as in the README ([`TauCeti.tendstoInDistribution_sqrt_smul_averagedIterate_sub`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticApproximation/CentralLimit.html#TauCeti.tendstoInDistribution_sqrt_smul_averagedIterate_sub)).
- **Asymptotic linearity of the averaged iterate** (Polyak–Juditsky) — for martingale-difference noise with bounded second moments and a measurable start, `√t (x̄ t − x⋆) + A⁻¹ t^(−1/2) Σ_{i < t} ξ i → 0` in probability. ([`TauCeti.tendstoInMeasure_sqrt_smul_averagedIterate_sub_add`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticApproximation/AsymptoticLinearity.html#TauCeti.tendstoInMeasure_sqrt_smul_averagedIterate_sub_add)).
- **The gain lemma of Polyak and Juditsky** — for an admissible schedule, constant or slowly decaying, the gain matrices and initial gains are uniformly bounded, and the gain errors `‖Bᵗᵢ − A⁻¹‖` tend to `0` in Cesàro mean ([`Matrix.IsAdmissibleStepSize.gainMatrix_bounded_and_cesaro_tendsto`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticApproximation/Gain/Cesaro.html#Matrix.IsAdmissibleStepSize.gainMatrix_bounded_and_cesaro_tendsto)).
- **The gain comparison** — if `Γ A − ½` is positively stable and `V` solves the Lyapunov equation with right side `Γ S Γᵀ`, then `V − A⁻¹ S A⁻ᵀ` is positive semidefinite, so no matrix gain beats averaging. For positive definite `S`, [equality holds exactly at `Γ = A⁻¹`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticApproximation/CovarianceOptimality.html#Matrix.PosDef.eq_inv_mul_mul_transpose_inv_iff_of_lyapunov) ([`Matrix.PosSemidef.posSemidef_sub_of_lyapunov`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticApproximation/CovarianceOptimality.html#Matrix.PosSemidef.posSemidef_sub_of_lyapunov)).
- **Scalar gains against averaging** — for the scalar iteration with steps `c/(t + 1)` and `2ca > 1`, `t` times the variance of the iterate tends to `c²σ²/(2ca − 1)`. This is at least the averaged variance `σ²/a²`, with equality only at `c = 1/a`, and the scaled variance diverges when `2ca ≤ 1`. ([`TauCeti.StochasticApproximation.tendsto_natCast_mul_variance`](https://taucetiproject.org/docs/TauCeti/Examples/Probability/StochasticApproximation/ScalarGain.html#TauCeti.StochasticApproximation.tendsto_natCast_mul_variance)).

### Notable definitions and infrastructure

- **Positive stability and admissible step sizes** ([`Matrix.IsPositivelyStable`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/PositivelyStable.html#Matrix.IsPositivelyStable), [`Matrix.IsAdmissibleStepSize`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticApproximation/StepSize.html#Matrix.IsAdmissibleStepSize)) are the hypotheses that every theorem carries. They are read off the complex spectrum.
- **The gain matrices** ([`Matrix.gainMatrix`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticApproximation/Gain/Basic.html#Matrix.gainMatrix)) and the [error identity for the recursion](https://taucetiproject.org/docs/TauCeti/Probability/StochasticApproximation/AsymptoticLinearity.html#TauCeti.sum_range_sub_eq_of_stochasticApproximation_recursion) express the summed error as the initial gain applied to the start minus the gains applied to the noise and the linearization residual.
- **Linear images in the multivariate central limit theorem** ([`Matrix.tendstoInDistribution_inv_sqrt_smul_toEuclideanLin_sum`](https://taucetiproject.org/docs/TauCeti/Probability/CentralLimitTheorem/LinearImage.html#Matrix.tendstoInDistribution_inv_sqrt_smul_toEuclideanLin_sum)) give `t^(−1/2) M Σ ξ i → N(0, M S Mᵀ)`. With `M = −A⁻¹` this supplies the limit law that asymptotic linearity transfers to the averaged iterate.

### Roadmap coverage

**Layers 1 to 4 are done.** Every milestone theorem is proved: 1.1 and 1.2 with both step regimes, 2.1, 3.1 and 4.1 with its equality case. The linear case 3.2 is, as the README says, a direct instance of 3.1 rather than a separate target, and no separate corollary was found in the tree. Most worked examples are in place, from step-size checks for the rotation-dominated matrix and `diag(1, 10)` to the counterexamples for 2.1 and the [doubling of the variance](https://taucetiproject.org/docs/TauCeti/Examples/Probability/StochasticApproximation/HarmonicStep.html#TauCeti.Examples.StochasticApproximation.tendsto_integral_norm_sq_sqrt_smul_averagedIterate_sub) when harmonic-step iterates are averaged. A search of the tree found none of the following: the limit covariance `1/17` for the rotation-dominated matrix with Rademacher noise, a Rademacher-noise scalar example, the scalar `(t + 1)^(−α)` variance limit, and the gain `Γ = A⁻¹` for the rotation-dominated matrix.

## The frontier

- **The rotation-dominated central limit example** — apply the central limit theorem to `A = [[1, 4], [−4, 1]]` with Rademacher noise and decreasing steps, and identify the limit covariance as `(Aᵀ A)⁻¹ = 1/17` times the identity.
- **The scalar slowly decaying example** — for `d = 1` and steps `(t + 1)^(−α)`, record that the limit law has variance `σ²/a²`.
- **The optimal gain for the rotation-dominated matrix** — the Layer 4 example `Γ = A⁻¹` for `[[1, 4], [−4, 1]]`. It is a direct instance of the proved equality case.
- **The linear case as a named corollary** — optional, since the README does not count 3.2 as a separate target: state `√t (x̄ t − θ⋆) → N(0, A⁻¹ S A⁻ᵀ)` for `R θ = A (θ − θ⋆)` with no hypothesis on the iterates.
- **Martingale-difference noise** — the central limit theorem for general martingale-difference noise is outside the roadmap's scope. It would need a martingale central limit theorem that, by the README's account, no library or roadmap on main provides.
