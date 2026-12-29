<!--tauceti-status:v1 {"roadmap":"GaussianLinearModels","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"H = X(X†X)⁻¹X† and leverages in [0,1] (1.2); the coefficient of determination and constrained least squares (1.4)","state":"partial"},{"id":"Layer 2","remaining":"generalized least squares in 2.4: the projection along S(Lᗮ) and the best unbiased estimator (X†S⁻¹X)⁻¹X†S⁻¹Y","state":"partial"},{"id":"Layer 3","remaining":"chi-squared quadratic forms (3.3), fitted/residual independence and law of β̂ (3.4), prediction, linear hypotheses, the likelihood (3.7)","state":"partial"},{"id":"Layer 4","remaining":"the one-way F law and projection identification (4.1); two-sample t (4.2), simple regression (4.3), two-way layout (4.4)","state":"partial"}],"readme_sha":"bfc6c661ddd700812a030400afed7f06ddb2b49be1124c264f5113bdb03aa75b","roadmap":"GaussianLinearModels","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: GaussianLinearModels

This file documents the status of the GaussianLinearModels roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All three headline theorems of the roadmap are proved: Gauss–Markov and Aitken, both forms of Cochran's theorem, and the noncentral `t` and `F` laws in a linear model. Every layer still has gaps. Least squares lacks the hat formula, the coefficient of determination and constrained least squares. The second-order theory lacks generalized least squares. The Gaussian layer lacks the chi-squared characterisation, the likelihood and parts of 3.4. The classical layouts have only the one-way sums of squares.

### Named results

- **The Gauss–Markov theorem**: for white noise of variance `σ²` and `⟪b, Y⟫` unbiased for `⟪a, μ⟫` on `L`, `Var ⟪b, Y⟫ = Var ⟪P_L a, Y⟫ + σ² ‖b − P_L a‖²`. Also proved: its equality case, an operator form and a design form ([`TauCeti.IsCenteredWithCovariance.variance_inner_eq_variance_inner_starProjection_add`](https://taucetiproject.org/docs/TauCeti/Statistics/LinearModel/GaussMarkov.html#TauCeti.IsCenteredWithCovariance.variance_inner_eq_variance_inner_starProjection_add)).
- **Aitken's theorem**: for any covariance operator `S`, possibly singular, some unbiased `⟪b₀, Y⟫` with `S b₀ ∈ L` has variance below every other unbiased estimator's by `⟪b − b₀, S (b − b₀)⟫`. Least squares is best exactly when `S` maps `L` into `L` ([`TauCeti.IsCenteredWithCovariance.exists_forall_variance_inner_eq_add`](https://taucetiproject.org/docs/TauCeti/Statistics/LinearModel/Aitken.html#TauCeti.IsCenteredWithCovariance.exists_forall_variance_inner_eq_add)).
- **Cochran's theorem with a mean**: for pairwise orthogonal subspaces, not assumed to span, the squared lengths `‖P_{Kᵢ}(v + Z)‖²` are independent noncentral chi-squared variables. The algebraic form for endomorphisms summing to the identity is also proved ([`TauCeti.Probability.map_norm_sq_starProjection_add_stdGaussian_pi`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/NoncentralChiSquared/Projection.html#TauCeti.Probability.map_norm_sq_starProjection_add_stdGaussian_pi)).
- **The noncentral `t` law of the studentized functional**: it has noncentrality `(⟪a, μ⟫ − t₀)/(|σ| ‖a‖)`, and it is also read for the studentized least-squares estimator, with an exact-coverage `t` interval ([`ProbabilityTheory.HasLaw.noncentralT_studentized`](https://taucetiproject.org/docs/TauCeti/Statistics/LinearModel/Studentized.html#ProbabilityTheory.HasLaw.noncentralT_studentized)).
- **The `F`-test of a submodel**: for nested mean spaces, `((RSS₀ − RSS)/(p − p₀))/(RSS/(n − p))` has the noncentral `F` law, central under the hypothesis ([`ProbabilityTheory.HasLaw.noncentralF_nested`](https://taucetiproject.org/docs/TauCeti/Statistics/LinearModel/VarianceRatio.html#ProbabilityTheory.HasLaw.noncentralF_nested)).

### Notable definitions and infrastructure

- **Errors with a covariance operator**: [`TauCeti.IsCenteredWithCovariance`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/SecondOrder.html#TauCeti.IsCenteredWithCovariance) is the second-order hypothesis that Gauss–Markov and Aitken take. It agrees with Mathlib's covariance form and is closed under linear maps.
- **Estimability**: `c` lies in the range of `X†` exactly when `⟪c, b⟫` is constant over the least-squares solutions ([`LinearMap.mem_range_adjoint_iff_forall_isLeastSquares_inner_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LeastSquares/Estimable.html#LinearMap.mem_range_adjoint_iff_forall_isLeastSquares_inner_eq)). It lets the design forms be stated for any rank.
- **One-way sums of squares**: [`TauCeti.groupMean`](https://taucetiproject.org/docs/TauCeti/Statistics/LinearModel/OneWay.html#TauCeti.groupMean), `withinSS` and `betweenSS`, with empty groups allowed. Also proved is [the analysis-of-variance decomposition](https://taucetiproject.org/docs/TauCeti/Statistics/LinearModel/OneWay.html#TauCeti.sum_sq_sub_mean_eq_betweenSS_add_withinSS).

### Roadmap coverage

- **Layer 1 is partial.** 1.1 and 1.3 are done, and so is the nested-model decomposition of 1.4. From 1.2 the trace and the leverage sum are done. Leverages in `[0, 1]` appear only in coordinates, and `H = X (X† X)⁻¹ X†` was not found. The coefficient of determination and the three forms of constrained least squares were not found.
- **Layer 2 is partial.** 2.1, 2.2 and 2.3 are done in full, and 2.4 is done except generalized least squares. The projection along `S(Lᗮ)` and the estimator `(X† S⁻¹ X)⁻¹ X† S⁻¹ Y` were not found in this form. A matrix generalized-least-squares estimator, [`TauCeti.glsMatrix`](https://taucetiproject.org/docs/TauCeti/Statistics/Spatial/Kriging/ClosedForm.html#TauCeti.glsMatrix), exists elsewhere without the optimality statement.
- **Layer 3 is partial.** 3.1, 3.2, 3.5 and 3.6 are done in their main statements. 3.2's operator form, 3.5's prediction interval and 3.6's reading for a constraint `C β = d` were not found. 3.3 and 3.7 were not found. 3.4 has only the law of `RSS/σ²`.
- **Layer 4 is partial.** 4.1 has its sums of squares and decomposition. It lacks the identification of the group means as the projection onto group-constant vectors, and the `F` law. Nothing was found for 4.2, 4.3 or 4.4.

## The frontier

- **The one-way `F` law (4.1)**: identify the group-constant vectors as a subspace of dimension `k`, with projection given by the group means. Then read the nested `F`-test. Everything it needs is in place.
- **The two-sample `t` statistic and simple regression (4.2, 4.3)**: both are readings of 3.5 and 4.1. The variances of simple regression now follow from the design form of Gauss–Markov.
- **Generalized least squares (2.4)**: for invertible `S`, the projection `Q` along `S(Lᗮ)`, `b₀ = Q† a`, and the estimator `(X† S⁻¹ X)⁻¹ X† S⁻¹ Y` as the best unbiased one.
- **The fitted value and the residual (3.4)**: their independence, and the Gaussian law of `β̂` for an injective design, stated in the linear model.
- **Constrained least squares, linear hypotheses and the likelihood (1.4, 3.6, 3.7)**: the multiplier, explicit and subspace forms, then the `F`-test of `C β = d`. After that come the Gaussian likelihood of this model, its maximiser `(P_L y, RSS/n)`, and the likelihood ratio as a function of `F`.
