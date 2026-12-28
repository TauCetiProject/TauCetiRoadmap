<!--tauceti-status:v1 {"roadmap":"StochasticApproximationAveraging","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the asymptotic linearity theorem 2.1 itself, combining the unrolling identity, the gain lemma and the three proved vanishing lemmas","state":"partial"},{"id":"Layer 3","remaining":"the Polyak–Ruppert central limit theorem 3.1 (and its linear case 3.2); waits on 2.1","state":"partial"},{"id":"Layer 4","state":"done"}],"readme_sha":"875d03bd2a29749a695fdd4d3c69fe88a3caefa9507af1a3135d81d60b5a79e3","roadmap":"StochasticApproximationAveraging","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: StochasticApproximationAveraging

This file documents the status of the StochasticApproximationAveraging roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, including the gain lemma, and Layer 4, the optimality of the averaged covariance, are done. Layer 2 has every ingredient of its route but not the asymptotic linearity theorem itself. Layer 3 has its probabilistic inputs but not the Polyak–Ruppert central limit theorem.

### Named results

- **The gain lemma of Polyak and Juditsky** — for a positively stable `A` and an admissible schedule, in either the constant or the slowly decaying regime, the gain matrices `Bᵗᵢ` and the initial gains `Bₜ` are uniformly bounded, and `t⁻¹ Σ_{i < t} ‖Bᵗᵢ − A⁻¹‖ → 0` ([`Matrix.IsAdmissibleStepSize.gainMatrix_bounded_and_cesaro_tendsto`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticApproximation/Gain/Cesaro.html#Matrix.IsAdmissibleStepSize.gainMatrix_bounded_and_cesaro_tendsto)).
- **The gain comparison** — if `S` is positive semidefinite, `B = Γ A − ½` is positively stable and `V` solves `B V + V Bᵀ = Γ S Γᵀ`, then `V − A⁻¹ S A⁻ᵀ` is positive semidefinite, so no matrix gain beats averaging ([`Matrix.PosSemidef.posSemidef_sub_of_lyapunov`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticApproximation/CovarianceOptimality.html#Matrix.PosSemidef.posSemidef_sub_of_lyapunov)).
- **Uniqueness of the optimal gain** — for positive definite `S`, `V = A⁻¹ S A⁻ᵀ` exactly when `Γ = A⁻¹`. This version needs neither stability of `B` nor invertibility of `A` ([`Matrix.PosDef.eq_inv_mul_mul_transpose_inv_iff_of_lyapunov`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticApproximation/CovarianceOptimality.html#Matrix.PosDef.eq_inv_mul_mul_transpose_inv_iff_of_lyapunov)).
- **Averaged martingale noise is negligible** — for square-integrable martingale differences with bounded second moments and uniformly bounded matrices `M t i` with `t⁻¹ Σ_{i < t} ‖M t i‖ → 0`, the sum `t^(−1/2) Σ_{i < t} M t i ξ i` tends to `0` in probability. With `M t i = Bᵗᵢ − A⁻¹` this is the middle term of the route to asymptotic linearity ([`TauCeti.tendstoInMeasure_inv_sqrt_smul_sum_range_toEuclideanLin`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticApproximation/AveragedNoise.html#TauCeti.tendstoInMeasure_inv_sqrt_smul_sum_range_toEuclideanLin)).
- **Linear images in the multivariate central limit theorem** — for i.i.d. square-integrable vectors with covariance `S` and a matrix `M` that kills the mean, `t^(−1/2) M Σ_{i < t} ξ i` converges in law to `N(0, M S Mᵀ)`. With `M = −A⁻¹` this is the limit law Layer 3 needs ([`Matrix.tendstoInDistribution_inv_sqrt_smul_toEuclideanLin_sum`](https://taucetiproject.org/docs/TauCeti/Probability/CentralLimitTheorem/LinearImage.html#Matrix.tendstoInDistribution_inv_sqrt_smul_toEuclideanLin_sum)).

### Notable definitions and infrastructure

- **Positive stability and admissible step sizes** ([`Matrix.IsPositivelyStable`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/PositivelyStable.html#Matrix.IsPositivelyStable), [`Matrix.IsAdmissibleStepSize`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticApproximation/StepSize.html#Matrix.IsAdmissibleStepSize)) are the hypotheses that every theorem of the roadmap carries. Positive stability is read off the complex spectrum. Admissibility covers both the constant and the slowly decaying regimes.
- **The gain matrices** ([`Matrix.gainMatrix`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticApproximation/Gain/Basic.html#Matrix.gainMatrix)) come with step products, initial gains and the [unrolling identity](https://taucetiproject.org/docs/TauCeti/Probability/StochasticApproximation/Gain/Basic.html#Matrix.sum_succ_eq_initialGain_sub_sum_gainMatrix), which expresses the summed error as the initial gain applied to the start minus the gains applied to the forcing. This identity turns asymptotic linearity into three estimates.
- **The averaged iterate** ([`TauCeti.averagedIterate`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticApproximation/IterateAverage.html#TauCeti.averagedIterate)) has its running-average update, its measurability, and the rescaling `√t (x̄ t − c) = t^(−1/2) Σ (x (i + 1) − c)`.

### Roadmap coverage

**Layer 1 is done.** Item 1.1 has its definitions and API, and the comparison check with Hurwitz matrices now holds as [`Matrix.isHurwitz_neg_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/PositivelyStable.html#Matrix.isHurwitz_neg_iff). The gain lemma of 1.2 is proved for both regimes.

**Layer 4 is done.** Both the inequality and its equality case are proved.

**Layer 2 is partial.** The averaged iterate is defined. The initial-error, noise and linearization terms are each shown to tend to `0` in probability, by [boundedness](https://taucetiproject.org/docs/TauCeti/Probability/StochasticApproximation/IterateAverage.html#TauCeti.tendstoInMeasure_inv_sqrt_smul_toEuclideanLin), by orthogonality and by [domination](https://taucetiproject.org/docs/TauCeti/Probability/StochasticApproximation/IterateAverage.html#TauCeti.tendstoInMeasure_inv_sqrt_smul_sum_range_toEuclideanLin_of_norm_le) respectively. The theorem 2.1 combining them has not been stated.

**Layer 3 is partial.** Independent centred noise is a [martingale difference sequence for its strict past](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/Difference/Independent.html#ProbabilityTheory.iIndepFun.exists_filtration_condExp_eq_zero). The multivariate central limit theorem is in covariance-matrix form, and so are its linear images. The theorem 3.1 itself, and with it the linear case 3.2, has not landed.

The README's worked examples, the scalar recursion and the rotation-dominated `[[1, 4], [−4, 1]]`, were not found in the tree.

## The frontier

- **Asymptotic linearity (2.1)** — combine the unrolling identity, the gain lemma and the three vanishing lemmas to state `√t (x̄ t − x⋆) + A⁻¹ t^(−1/2) Σ_{i < t} ξ i → 0` in probability. No new mathematics is required, and nothing blocks it.
- **The Polyak–Ruppert central limit theorem (3.1)** — once 2.1 is in place, apply it with the strict-past filtration, take `M = −A⁻¹` in the linear-image central limit theorem, and transfer the limit by Slutsky's lemma. The linear case 3.2 then follows directly.
- **Worked examples** — the scalar recursion with steps `(t + 1)^(−α)` against `c/(t + 1)`, and the rotation-dominated matrix with constant and decreasing steps.
