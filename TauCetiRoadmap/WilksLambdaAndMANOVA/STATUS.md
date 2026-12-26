<!--tauceti-status:v1 {"roadmap":"WilksLambdaAndMANOVA","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2 the multivariate one-way decomposition (withinSSCP, betweenSSCP) and 1.3 the likelihood ratio Λ^(N/2)","state":"partial"},{"id":"Layer 2","remaining":"the q = 1 identity of 2.3 for general p, and the square-root F laws of 2.4","state":"partial"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"ab6bc38d0bfaf5c4461bd2f39b6e4f9738ff3f2699d111e9c60243084bd27132","roadmap":"WilksLambdaAndMANOVA","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: WilksLambdaAndMANOVA

This file documents the status of the WilksLambdaAndMANOVA roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1.1, the deterministic algebra of Wilks' ratio and projected matrices, is done. Layer 2 is well advanced: Wilks' law, its Mellin transform and its symmetry are proved, and of the exact `F` laws only the dimension-one case is. The rest of Layer 1 (the one-way decomposition and the likelihood ratio) has not begun, and neither has the Gaussian theory of Layer 3.

### Named results

- **The Mellin transform of Wilks' law** — for `q ≥ 1` and `s > −(ν − p + 1)/2`, the moment `∫ x^s dΛ(p, ν, q)` is a product over the beta factors of Gamma quotients. This is the tool every later identity of Layer 2 is built from ([`integral_rpow_wilksMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Wilks/Basic.html#TauCeti.Probability.integral_rpow_wilksMeasure)).
- **The symmetry of Wilks' law** — for `p, q ≥ 1`, `Λ(p, ν, q) = Λ(q, ν + q − p, p)`, exchanging the dimension and the hypothesis degrees of freedom ([`wilksMeasure_symm`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Wilks/Symmetry.html#TauCeti.Probability.wilksMeasure_symm)).
- **The `F` law in dimension one** — the image of `Λ(1, ν, q)` under `x ↦ (ν/q)(1 − x)/x` is Snedecor's `F(q, ν)` ([`map_wilksMeasure_one_left_eq_fisherSnedecorMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Wilks/FisherSnedecor.html#TauCeti.Probability.map_wilksMeasure_one_left_eq_fisherSnedecorMeasure)).
- **Error plus hypothesis is the smaller model's error** — for `L₀ ≤ L`, the error and hypothesis matrices add up to the error matrix of the model with means in `L₀`, the identity that the likelihood ratio and the one-way decomposition both reduce to ([`projectedSSCP_orthogonal_add_projectedSSCP_inf`](https://taucetiproject.org/docs/TauCeti/Statistics/LinearModel/WilksLambda.html#TauCeti.projectedSSCP_orthogonal_add_projectedSSCP_inf)).
- **Invariance of Wilks' ratio** — transforming every row by an invertible matrix and shifting it by means in the null subspace leaves Wilks' ratio unchanged, which reduces Wilks' theorem to identity scale and zero mean ([`wilksLambda_projectedSSCP_toEuclideanLin_add`](https://taucetiproject.org/docs/TauCeti/Statistics/LinearModel/WilksLambda.html#TauCeti.wilksLambda_projectedSSCP_toEuclideanLin_add)).

### Notable definitions and infrastructure

- **Wilks' law** [`wilksMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Wilks/Basic.html#TauCeti.Probability.wilksMeasure), the law of a product of `p` independent beta variables. It is defined for all parameters, [a probability measure exactly when](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Wilks/Basic.html#TauCeti.Probability.isProbabilityMeasure_wilksMeasure_iff) `p = 0` or `p ≤ ν` and `q ≥ 1`, and zero otherwise. It is the target law of Wilks' theorem.
- **Real moments of the beta law** [`integral_rpow_betaMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Beta/Basic.html#TauCeti.Probability.integral_rpow_betaMeasure), together with an exact criterion for when a real power is integrable. Together they make the moment computations of Layer 2 work factor by factor.
- **Wilks' ratio and the matrix of projected columns**, [`Matrix.wilksLambda`](https://taucetiproject.org/docs/TauCeti/Statistics/LinearModel/WilksLambda.html#Matrix.wilksLambda) and [`Submodule.projectedSSCP`](https://taucetiproject.org/docs/TauCeti/Statistics/LinearModel/WilksLambda.html#Submodule.projectedSSCP). The latter is additive over orthogonal subspaces, which makes it the common form of the error, hypothesis, within-groups and between-groups matrices.

### Roadmap coverage

Layer 1 is partial. 1.1 is done. The tree index has nothing for 1.2: no `withinSSCP`, `betweenSSCP`, group space or constant space. The univariate one-way decomposition [`sum_sq_sub_mean_eq_betweenSS_add_withinSS`](https://taucetiproject.org/docs/TauCeti/Statistics/LinearModel/OneWay.html#TauCeti.sum_sq_sub_mean_eq_betweenSS_add_withinSS) exists, but it covers only `p = 1`. Nothing realises 1.3 (no sample likelihood or Gaussian model over a mean subspace). Layer 2 is partial. 2.1 and 2.2 are done. Of 2.3 only the `p = 1` identity is stated; the `q = 1` identity for every `p` is not. Nothing realises 2.4. Layer 3 is untouched: searches for a matrix Cochran theorem on `projectedSSCP` and for the law of `wilksLambda` under Wishart matrices found nothing.

## The frontier

- **The `q = 1` exact `F` law (rest of 2.3)** — show that `((ν − p + 1)/p)(1 − Λ)/Λ` has law `F(p, ν − p + 1)` for `Λ ~ Λ(p, ν, 1)` and `p ≥ 1`. The symmetry turns `Λ(p, ν, 1)` into `Λ(1, ν + 1 − p, p)`, and the dimension-one `F` law then concludes. This is nearly immediate.
- **The square-root `F` laws (2.4)** — prove `√Λ ~ Beta(ν − 1, q)` in dimension two from the Mellin transform and Legendre's duplication formula, then transport by the symmetry to `q = 2`. All the ingredients are now in place.
- **The one-way decomposition (1.2)** — define the within-groups and between-groups matrices and identify them with projected matrices onto the complement of the group space and onto the group space minus the constants. It needs only 1.1 and Tau Ceti's finite means.
- **The likelihood ratio (1.3)** — maximise the Gaussian likelihood over each mean subspace and show that the ratio of maxima is `Λ^(N/2)`. The orthogonal-sum identity of 1.1 supplies the step under `L₀`.
- **Cochran's theorem for matrices and Wilks' theorem (3.1, 3.2)** — show that projected matrices onto orthogonal subspaces are independent Wishart, then that `det W / det (W + B)` has law `Λ(p, ν, q)`. Wilks' law, its Mellin transform and the invariance of the ratio are now available, and so are the Tau Ceti Wishart suppliers such as [`ae_posDef_wishartGramMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Wishart/Agreement.html#TauCeti.Probability.ae_posDef_wishartGramMeasure). 3.1 is the next prerequisite.
