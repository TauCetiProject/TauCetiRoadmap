<!--tauceti-status:v1 {"roadmap":"StochasticApproximationAveraging","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the gain lemma of 1.2: step products, gain matrices, uniform bounds and Cesàro convergence to A⁻¹ in both step regimes","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"875d03bd2a29749a695fdd4d3c69fe88a3caefa9507af1a3135d81d60b5a79e3","roadmap":"StochasticApproximationAveraging","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: StochasticApproximationAveraging

This file documents the status of the StochasticApproximationAveraging roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Item 1.1, positive stability and admissible step sizes, is done together with the API the README asks for. The gain lemma of 1.2 has not begun, so Layer 1 is partial. Nothing has landed for asymptotic linearity, the Polyak–Ruppert central limit theorem or the optimality of the averaged covariance (Layers 2 to 4).

### Named results

- **Which power schedules qualify** — the schedule `c (t + 1)^(−α)` with `c > 0` is slowly decaying exactly when `0 < α < 1`. This is the precise sense in which averaging needs steps that decrease more slowly than `1/t` ([`TauCeti.isSlowlyDecayingStepSize_mul_rpow_iff`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticApproximation/StepSize.html#TauCeti.isSlowlyDecayingStepSize_mul_rpow_iff)).
- **Positive stability through constant steps** — a real matrix is positively stable exactly when some positive step `η` puts every `1 − η μ` in the open unit disc, where `μ` runs over its complex eigenvalues. Every small enough constant step is then admissible ([`Matrix.isPositivelyStable_iff_exists_norm_one_sub_mul_lt_one`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/PositivelyStable.html#Matrix.isPositivelyStable_iff_exists_norm_one_sub_mul_lt_one)).
- **The symmetric-part criterion** — a real matrix whose symmetric part `A + Aᵀ` is positive definite is positively stable. This covers the hypothesis used in Duchi and Ruan's form of the gain lemma ([`Matrix.isPositivelyStable_of_posDef_add_transpose`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/PositivelyStable.html#Matrix.isPositivelyStable_of_posDef_add_transpose)).
- **Slowly decaying steps are not summable** — the steps sum to infinity, and `t γ t → ∞`. These are the facts the decreasing regime of the gain lemma will use ([`TauCeti.IsSlowlyDecayingStepSize.not_summable`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticApproximation/StepSize.html#TauCeti.IsSlowlyDecayingStepSize.not_summable), [`TauCeti.IsSlowlyDecayingStepSize.tendsto_natCast_mul_atTop`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticApproximation/StepSize.html#TauCeti.IsSlowlyDecayingStepSize.tendsto_natCast_mul_atTop)).

### Notable definitions and infrastructure

- **Positive stability** ([`Matrix.IsPositivelyStable`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/PositivelyStable.html#Matrix.IsPositivelyStable)) is defined through the complex spectrum, so the rotation generator, which has no real eigenvalues, is correctly counted as unstable. Such a matrix is shown to be invertible, so every later use of `A⁻¹` is meaningful.
- **Admissible step sizes** ([`Matrix.IsAdmissibleStepSize`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticApproximation/StepSize.html#Matrix.IsAdmissibleStepSize)) combine the two regimes. One is a constant step with `1 − η A` Schur stable. The other is a [slowly decaying](https://taucetiproject.org/docs/TauCeti/Probability/StochasticApproximation/StepSize.html#TauCeti.IsSlowlyDecayingStepSize) schedule, which is admissible for every matrix. This is the single hypothesis on steps that every later theorem of the roadmap carries.

### Roadmap coverage

Layer 1 is partial. Item 1.1 is done: both definitions are in place, along with the decreasing-regime facts (`γ (t + 1)/γ t → 1`, `t γ t → ∞`, divergence of `Σ γ t`) and the characterization of power schedules. The comparison of `IsPositivelyStable A` with LinearSystemsAndControl's `IsHurwitz (−A)` has not been stated. The README treats it as a check, not a target. Item 1.2, the gain lemma, has not been started. Layers 2, 3 and 4 are untouched.

## The frontier

- **The gain lemma, constant regime** — define the step products, the gain matrices `B^t_i` and the initial gains `B_t`. Prove the unrolling identity, then the bound and the Cesàro limit `A⁻¹` when the step is constant. This needs only the Gelfand formula applied to `1 − η A` and is the nearest target.
- **The gain lemma, decreasing regime** — uniform bounds and the Cesàro limit for slowly decaying steps. The route needs a positive definite Lyapunov certificate for `A`, which comes from LinearSystemsAndControl 5.2. The README describes that roadmap as open and not on main, so this half is blocked on it.
- **The gain comparison (Layer 4)** — `V − A⁻¹ S A⁻ᵀ` is positive semidefinite whenever `B = Γ A − ½` is positively stable and `V` solves the Lyapunov equation. It uses only 1.1, which is now available, together with LinearSystemsAndControl's `lyapunov_eq_iff`, so it shares the blocker above but does not wait on 1.2.
- **Asymptotic linearity (Layer 2)** — the averaged iterate and `√t (x̄ t − x⋆) + A⁻¹ t^(−1/2) Σ ξ i → 0` in probability. It waits on the full gain lemma.
- **The Polyak–Ruppert central limit theorem (Layer 3)** — waits on Layer 2 and on the multivariate central limit theorem of MathematicalStatisticsAsymptotic 1.2.
