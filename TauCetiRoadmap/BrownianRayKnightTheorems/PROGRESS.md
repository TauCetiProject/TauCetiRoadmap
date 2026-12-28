# Progress log: BrownianRayKnightTheorems

An append-only record of what landed on the BrownianRayKnightTheorems roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"9b64fcb78fba620443287d784843f5105a273563","prs":["forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#22311"],"roadmap":"BrownianRayKnightTheorems","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052"}-->
## BrownianRayKnightTheorems: 2026-12-27 to 2026-12-28 (`9b64fcb` to `889d196`)

The roadmap's first step has landed. The squared Bessel law [`IsBESQLaw`](https://taucetiproject.org/docs/TauCeti/Probability/SquaredBessel/Basic.html#TauCeti.Probability.IsBESQLaw) is now defined. It describes a nonnegative, almost surely continuous process up to a horizon `T ∈ [0, ∞]` through its conditional Laplace transitions `(1 + 2λk)^{−δ/2} exp(−λZ/(1 + 2λk))`, without any stochastic differential equation. Its uniqueness theorem [`IsBESQLaw.map_eq`](https://taucetiproject.org/docs/TauCeti/Probability/SquaredBessel/Basic.html#TauCeti.Probability.IsBESQLaw.map_eq) is also proved: two processes with the same dimension, start and horizon, possibly on different probability spaces, have the same finite-dimensional laws, for every starting point. The proof computes the joint Laplace transforms by induction on the number of levels. It then applies a new form of Laplace determinacy for nonnegative real random vectors, [checked at nonnegative integer exponents](https://taucetiproject.org/docs/TauCeti/Probability/Moments/LaplaceDeterminacy/Multivariate.html#TauCeti.Probability.identDistrib_iff_forall_lintegral_exp_neg_sum_eq_of_nonneg) (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/22311).

The same work proves the one-level Laplace transform, restriction to smaller horizons and invariance under indistinguishability. It also proves the README's sanity checks: the zero process is squared Bessel of dimension `0` from `0`, and of no positive dimension. The rest of Layer 1 has not landed: the martingale-problem characterization, the link with the equation, squared norms of Brownian motion and additivity. Nothing has landed in Layers 2 and 3.
