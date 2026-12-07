# Progress log: MeanWidthAndCauchyFormulas

An append-only record of what landed on the MeanWidthAndCauchyFormulas roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"2298ea054cbd1e3c14d052c5b8ae8986ee44450f","prs":[53132],"roadmap":"MeanWidthAndCauchyFormulas","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
## MeanWidthAndCauchyFormulas: 2026-12-04 to 2026-12-05 (`2298ea0` to `68e6e89`)

The roadmap's first piece of mathematics is in: the real-valued support function [`Set.realSupportFunction`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/SupportFunction.html#Set.realSupportFunction), `h_K(u) = sup over x in K of ⟪x, u⟫`, taken as the real part of the extended-real support function, together with the calculus Layer 1.1 asks for (TauCeti#53132). On a nonempty compact set the supremum is [attained](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/SupportFunction.html#IsCompact.isGreatest_realSupportFunction); the support function is [additive under Minkowski sums](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/SupportFunction.html#Set.realSupportFunction_add_of_bddAbove), positively homogeneous, turns negation of the set into negation of the direction, and is [`R`-Lipschitz](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/SupportFunction.html#Set.abs_realSupportFunction_sub_le_of_subset_closedBall) in the direction when the set lies in the ball of radius `R`. The same work records that closures and convex hulls do not change it, along with monotonicity and the values on points and the empty set.

These come as separate lemmas, not bundled into the single `realSupportFunction_spec` the README names. The width function, its link to the diameter, and everything about mean width are still to come.
