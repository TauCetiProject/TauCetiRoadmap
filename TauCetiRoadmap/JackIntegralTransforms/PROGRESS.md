# Progress log: JackIntegralTransforms

An append-only record of what landed on the JackIntegralTransforms roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"c8fd3a97384697f2c21af2ba87218e9cbfb0c585","prs":[59835],"roadmap":"JackIntegralTransforms","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175"}-->
## JackIntegralTransforms: 2026-12-15 to 2026-12-15 (`c8fd3a9` to `414a5ac`)

The roadmap's first piece is the type-A Dunkl operator on functions rather than polynomials. [`dunklFun`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Dunkl.html#TauCeti.dunklFun) is the partial derivative ∂_i plus k times a sum of reflection quotients (f − s_ij f)/(x_i − x_j). Each quotient is the [divided difference for the transposition (i j)](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Dunkl.html#TauCeti.swapDividedDiff), extended across the hyperplane x_i = x_j by the difference of partial derivatives, and shown to be the [unique continuous extension](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Dunkl.html#TauCeti.swapDividedDiff_eq_of_eventuallyEq) there (TauCeti#59835). The operator [takes Cᵐ⁺¹ functions to Cᵐ functions](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Dunkl.html#ContDiffOn.dunklFun) on open sets that the transpositions preserve, and it [preserves analyticity](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Dunkl.html#AnalyticOnNhd.dunklFun) in the same setting. It is linear, it reduces to ∂_i at multiplicity zero and on functions invariant under the transpositions, and it satisfies the [product rule for an invariant factor](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Dunkl.html#TauCeti.dunklFun_mul_of_invariant). Smaller supporting results include a product rule for derivatives on topological vector spaces that carry no norm, and identities for swapping two coordinates.

Still missing from §1.1 are the operators' pairwise commutation, their permutation equivariance, and the polynomial version with the algebra map p ↦ p(D). The Jack-polynomial inputs, the Dunkl kernel and all of Layer 2 have not started.
