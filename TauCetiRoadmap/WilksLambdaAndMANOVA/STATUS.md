<!--tauceti-status:v1 {"roadmap":"WilksLambdaAndMANOVA","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e","ts":"2026-12-16T01:44:11Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2 the multivariate one-way decomposition (withinSSCP, betweenSSCP) and 1.3 the likelihood ratio Λ^(N/2)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"ab6bc38d0bfaf5c4461bd2f39b6e4f9738ff3f2699d111e9c60243084bd27132","roadmap":"WilksLambdaAndMANOVA","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e"}-->
# Status: WilksLambdaAndMANOVA

This file documents the status of the WilksLambdaAndMANOVA roadmap up until `ec0b239` (2026-12-16T01:44:11Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The deterministic algebra of Layer 1.1 is done: Wilks' ratio, the matrices of projected columns, their orthogonal additivity and the invariance of the ratio. The rest of Layer 1 (the multivariate one-way decomposition and the likelihood ratio) has not begun, and neither have Wilks' law (Layer 2) or the Gaussian theory (Layer 3).

### Named results

- **Error plus hypothesis is the smaller model's error** — for `L₀ ≤ L`, the error matrix and the hypothesis matrix add up to the error matrix of the model whose means lie in `L₀`. This is the identity the likelihood ratio and the one-way decomposition both reduce to ([`projectedSSCP_orthogonal_add_projectedSSCP_inf`](https://taucetiproject.org/docs/TauCeti/Statistics/LinearModel/WilksLambda.html#TauCeti.projectedSSCP_orthogonal_add_projectedSSCP_inf)).
- **Invariance of Wilks' ratio** — transforming every row by an invertible matrix and shifting it by means lying in the null subspace leaves Wilks' ratio of the error and hypothesis matrices unchanged. This lets Wilks' theorem be reduced to identity scale and zero mean ([`wilksLambda_projectedSSCP_toEuclideanLin_add`](https://taucetiproject.org/docs/TauCeti/Statistics/LinearModel/WilksLambda.html#TauCeti.wilksLambda_projectedSSCP_toEuclideanLin_add); the matrix form is [`wilksLambda_mul_mul_transpose`](https://taucetiproject.org/docs/TauCeti/Statistics/LinearModel/WilksLambda.html#TauCeti.wilksLambda_mul_mul_transpose)).

### Notable definitions and infrastructure

- **Wilks' ratio** [`Matrix.wilksLambda`](https://taucetiproject.org/docs/TauCeti/Statistics/LinearModel/WilksLambda.html#Matrix.wilksLambda), `det E / det (E + H)`, defined for all matrices; it is `0` when `E + H` is singular, by Lean's convention `x / 0 = 0`.
- **The matrix of projected columns** [`Submodule.projectedSSCP`](https://taucetiproject.org/docs/TauCeti/Statistics/LinearModel/WilksLambda.html#Submodule.projectedSSCP), the Gram matrix of the data columns projected onto a subspace. It is [additive over orthogonal subspaces](https://taucetiproject.org/docs/TauCeti/Statistics/LinearModel/WilksLambda.html#Submodule.IsOrtho.projectedSSCP_sup), which makes it the common form of the error, hypothesis, within-groups and between-groups matrices.

### Roadmap coverage

Layer 1 is partial: 1.1 is complete as the README states it (TauCeti#60437). Nothing in the tree index realises 1.2, which needs `withinSSCP`, `betweenSSCP` and the group and constant spaces. The univariate one-way decomposition of GaussianLinearModels, [`sum_sq_sub_mean_eq_betweenSS_add_withinSS`](https://taucetiproject.org/docs/TauCeti/Statistics/LinearModel/OneWay.html#TauCeti.sum_sq_sub_mean_eq_betweenSS_add_withinSS), is present but covers only `p = 1`. Nothing realises 1.3 either. The Gaussian maximum-likelihood estimate with a common mean, [`gaussianNegLogLikelihood_finiteMean_le`](https://taucetiproject.org/docs/TauCeti/Statistics/LinearModel/GaussianLikelihood.html#TauCeti.gaussianNegLogLikelihood_finiteMean_le), exists, but nothing maximises over a mean subspace or gives the ratio `Λ^(N/2)`. Layers 2 and 3 are untouched. Searches for Wilks' law, its Mellin transform, symmetry, exact `F` cases, the matrix Cochran theorem and the Wilks theorem found nothing.

## The frontier

- **The one-way decomposition (1.2)** — define the within-groups and between-groups matrices and identify them with the projected matrices onto the orthogonal complement of the group space and onto the group space minus the constants. Their sum is the scatter matrix. It needs only 1.1 and Tau Ceti's finite means.
- **The likelihood ratio (1.3)** — prove that the Gaussian likelihood is maximised over each mean subspace and that the ratio of maxima is `Λ^(N/2)`. The orthogonal-sum identity above supplies the key step under `L₀`.
- **The Mellin transform of Wilks' law (2.1)** — define `wilksMeasure` as the image of a product of beta laws and compute its real moments. This is independent of Layer 1 and unlocks the symmetry (2.2) and the exact `F` laws (2.3, 2.4).
- **Cochran's theorem for matrices (3.1)** — show that projected matrices onto orthogonal subspaces are independent Wishart. The required Tau Ceti Wishart and Gaussian-projection suppliers, such as [`ae_posDef_wishartGramMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Wishart/Agreement.html#TauCeti.Probability.ae_posDef_wishartGramMeasure), are in the tree.
- **Wilks' theorem (3.2)** — the summit. It needs 3.1, the invariance proved above and Layer 2's definition of Wilks' law.
