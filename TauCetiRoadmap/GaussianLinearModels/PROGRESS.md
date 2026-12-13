# Progress log: GaussianLinearModels

An append-only record of what landed on the GaussianLinearModels roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"e06d04debf997901b0d7e9a9dcc477e7a496c9e6","prs":[48434,52891],"roadmap":"GaussianLinearModels","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
## GaussianLinearModels: 2026-11-29 to 2026-12-04 (`e06d04d` to `cf3aa02`)

A quiet window for this roadmap, with one new result from the hat-operator part of the least-squares layer. [`Submodule.sum_norm_sq_starProjection`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Projection/Trace.html#Submodule.sum_norm_sq_starProjection) says that if you project each vector of a finite orthonormal basis onto a subspace `U`, the squared lengths add up to `dim U` (TauCeti#52891). With `U` the mean space `L`, this is the roadmap's statement that the leverages of a design sum to its rank `p`. The same pull request reworked two existing results that are special cases of the same trace identity: [the diagonal of an orthogonal projector sums to its rank](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Projection/Diagonal.html#Submodule.sum_projectorDiagonal), and [the Laplacian of `‖P_K y‖²` is `2 dim K`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Laplacian/Projection.html#Submodule.laplacian_norm_starProjection_sq).

The window's other pull request added no new declarations. Nothing in this window touched the second-order or Gaussian layers, so Gauss–Markov, Cochran's theorem and the `t` and `F` laws do not appear here.
