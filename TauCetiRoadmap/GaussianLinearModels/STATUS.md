<!--tauceti-status:v1 {"roadmap":"GaussianLinearModels","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"H = X(X†X)⁻¹X† and leverages in [0,1] (1.2); the coefficient of determination and constrained least squares (1.4)","state":"partial"},{"id":"Layer 2","remaining":"Gauss–Markov (2.3) and Aitken with generalized least squares (2.4)","state":"partial"},{"id":"Layer 3","remaining":"chi-squared quadratic forms (3.3), fitted/residual independence and law of β̂ (3.4), prediction, linear hypotheses, the likelihood (3.7)","state":"partial"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"bfc6c661ddd700812a030400afed7f06ddb2b49be1124c264f5113bdb03aa75b","roadmap":"GaussianLinearModels","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: GaussianLinearModels

This file documents the status of the GaussianLinearModels roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The core of the exact Gaussian theory is proved. That covers both forms of Cochran's theorem and the noncentral `t` and `F` laws, read in a linear model, under the hypothesis and under every alternative. Least squares and the first half of the second-order theory are in place. Gauss–Markov, Aitken, the characterisation of chi-squared quadratic forms, the likelihood, and all of the classical layouts have not begun.

### Named results

- **Cochran's theorem, algebraic form**: in characteristic zero, endomorphisms summing to the identity are all idempotent exactly when their pairwise products vanish, exactly when their ranks add up to the dimension ([`Module.End.tfae_isIdempotentElem_of_sum_eq_one`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/Cochran.html#Module.End.tfae_isIdempotentElem_of_sum_eq_one)).
- **Cochran's theorem with a mean**: for pairwise orthogonal subspaces, not assumed to span, the squared lengths `‖P_{Kᵢ}(v + Z)‖²` are independent noncentral chi-squared variables with `dim Kᵢ` degrees of freedom and noncentrality `‖P_{Kᵢ} v‖²` ([`TauCeti.Probability.map_norm_sq_starProjection_add_stdGaussian_pi`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/NoncentralChiSquared/Projection.html#TauCeti.Probability.map_norm_sq_starProjection_add_stdGaussian_pi)).
- **The noncentral `t` law of the studentized functional**: with `μ` and `a` orthogonal to `M`, `(⟪a, Y⟫ − t₀)/(‖a‖ √(‖P_M Y‖²/ν))` has the law `t(ν; (⟪a, μ⟫ − t₀)/(|σ| ‖a‖))`. It is also given for the studentized least-squares estimator, together with the exact-coverage `t` interval ([`ProbabilityTheory.HasLaw.noncentralT_studentized`](https://taucetiproject.org/docs/TauCeti/Statistics/LinearModel/Studentized.html#ProbabilityTheory.HasLaw.noncentralT_studentized)).
- **The `F`-test of a submodel**: for nested mean spaces, `((RSS₀ − RSS)/(p − p₀))/(RSS/(n − p))` has the noncentral `F` law, central under the hypothesis. It rests on the noncentral law of the variance ratio ([`ProbabilityTheory.HasLaw.noncentralF_nested`](https://taucetiproject.org/docs/TauCeti/Statistics/LinearModel/VarianceRatio.html#ProbabilityTheory.HasLaw.noncentralF_nested)).
- **The normal equations for a design of any rank**: `b` is a least-squares solution exactly when `X†(X b) = X† y` ([`LinearMap.isLeastSquares_iff_adjoint_apply`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LeastSquares/Basic.html#LinearMap.isLeastSquares_iff_adjoint_apply)).

### Notable definitions and infrastructure

- **Errors with a covariance operator**: [`TauCeti.IsCenteredWithCovariance`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/SecondOrder.html#TauCeti.IsCenteredWithCovariance) is the second-order hypothesis of the roadmap. It agrees with Mathlib's covariance form, is closed under linear maps, and is the hypothesis Gauss–Markov and Aitken will take.
- **The mean of a quadratic form**: `∫ ⟪μ + ε, A(μ + ε)⟫ = tr (A S) + ⟪μ, A μ⟫` ([`TauCeti.IsCenteredWithCovariance.integral_inner_apply_add`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/SecondOrder.html#TauCeti.IsCenteredWithCovariance.integral_inner_apply_add)). It gives `RSS/(n − p)` as an unbiased estimator of `σ²` for any white noise.
- **Estimability**: `c` lies in the range of `X†` exactly when `⟪c, b⟫` is constant over the least-squares solutions ([`LinearMap.mem_range_adjoint_iff_forall_isLeastSquares_inner_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LeastSquares/Estimable.html#LinearMap.mem_range_adjoint_iff_forall_isLeastSquares_inner_eq)).

### Roadmap coverage

**Layer 1 (least squares) is partial.**
- 1.1 is done: the normal equations, the fitted value as `P_L y`, the solutions as `b + ker X`, and the unique least-norm solution.
- 1.3's characterisation of estimable functionals is done.
- From 1.2, the trace and the leverage sum are done. Leverages in `[0, 1]` appear only in coordinates, as bounds on the projector diagonal. The formula `H = X(X†X)⁻¹X†` was not found.
- From 1.4, the nested-model decomposition is done. The coefficient of determination and the three forms of constrained least squares were not found.

**Layer 2 (second-order theory) is partial.** 2.1 and 2.2 are done; 2.3 (Gauss–Markov) and 2.4 (Aitken) were not found.

**Layer 3 (exact Gaussian theory) is partial.**
- 3.1, 3.2, 3.5 and 3.6 are done in their main statements.
- 3.2's operator form, 3.5's prediction interval and 3.6's reading for a constraint `C β = d` were not found.
- 3.3 (which quadratic forms are chi-squared) and 3.7 (the likelihood of this model) were not found.
- 3.4 is only partly stated. The scaled projection law gives the law of `RSS/σ²`, but the independence of the fitted value and the residual, and the law of `β̂`, are not stated as such.

**Layer 4 (classical layouts) is untouched.** No group means or layout sums of squares were found.

## The frontier

- **Gauss–Markov (2.3)**: `Var ⟪b, Y⟫ = Var ⟪P_L a, Y⟫ + σ² ‖b − P_L a‖²` for unbiased `b`. Its hypothesis, `IsCenteredWithCovariance`, and the variance identities it needs are now available.
- **One-way analysis of variance (4.1)**: the noncentral `F` law of the between/within ratio. It is a reading of the nested `F`-test with `L` the group-constant vectors, so everything it uses is in place.
- **The fitted value and the residual (3.4)**: their independence, and the Gaussian law of `β̂` for an injective design, stated in the linear model.
- **Aitken's theorem (2.4)**: the best unbiased estimator for a possibly singular covariance operator, after Gauss–Markov.
- **Constrained least squares and the likelihood (1.4, 3.7)**: the multiplier, explicit and subspace forms, which give the `F`-test of a linear hypothesis `C β = d`. Then the Gaussian likelihood, its maximiser `(P_L y, RSS/n)`, and the likelihood ratio as a function of `F`.
