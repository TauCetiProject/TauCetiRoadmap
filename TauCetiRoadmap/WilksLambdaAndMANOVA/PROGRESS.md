# Progress log: WilksLambdaAndMANOVA

An append-only record of what landed on the WilksLambdaAndMANOVA roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"7f71281cf84526f7f54a86e86922e141f2e8e254","prs":[60437],"roadmap":"WilksLambdaAndMANOVA","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e"}-->
## WilksLambdaAndMANOVA: 2026-12-15 to 2026-12-16 (`7f71281` to `ec0b239`)

The roadmap's first contribution lays down the deterministic core of Layer 1.1 (TauCeti#60437). It defines [Wilks' ratio](https://taucetiproject.org/docs/TauCeti/Statistics/LinearModel/WilksLambda.html#Matrix.wilksLambda) `det E / det (E + H)` and the [matrix of projected columns](https://taucetiproject.org/docs/TauCeti/Statistics/LinearModel/WilksLambda.html#Submodule.projectedSSCP), the Gram matrix of the data columns projected onto a subspace of the observation space. Projected matrices are [additive over orthogonal subspaces](https://taucetiproject.org/docs/TauCeti/Statistics/LinearModel/WilksLambda.html#Submodule.IsOrtho.projectedSSCP_sup), and from this follows the identity that [the error matrix plus the hypothesis matrix is the error matrix of the smaller model](https://taucetiproject.org/docs/TauCeti/Statistics/LinearModel/WilksLambda.html#TauCeti.projectedSSCP_orthogonal_add_projectedSSCP_inf). The invariance the later distribution theory relies on is also proved: [Wilks' ratio is unchanged](https://taucetiproject.org/docs/TauCeti/Statistics/LinearModel/WilksLambda.html#TauCeti.wilksLambda_projectedSSCP_toEuclideanLin_add) when every row is transformed by an invertible matrix and shifted by means lying in the null subspace. No hypothesis is placed on `E + H`, so the degenerate case `det (E + H) = 0` is included.

The rest of the roadmap is still to come: the multivariate one-way decomposition, the likelihood ratio, all of Wilks' law (Layer 2) and the Gaussian theory (Layer 3).
