# Progress log: LaxEquivalenceAndFiniteDifferenceSchemes

An append-only record of what landed on the LaxEquivalenceAndFiniteDifferenceSchemes roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"f39e3741d7840f5f6d58d90390807cd56ac22d58","prs":[52903,"forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#10523"],"roadmap":"LaxEquivalenceAndFiniteDifferenceSchemes","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
## LaxEquivalenceAndFiniteDifferenceSchemes: 2026-12-03 to 2026-12-05 (`f39e374` to `68e6e89`)

The first quantitative results of the Lax–Richtmyer layer have landed: the [global error bound for a stable scheme](https://taucetiproject.org/docs/TauCeti/Analysis/Semigroups/SchemeBounds.html#TauCeti.Semigroups.norm_pow_apply_sub_le), which says that if the powers of a scheme are bounded by `K` and its one-step error along the exact orbit is at most `c τ^(p+1)`, then after `n` steps with `nτ ≤ T` the error is at most `K c T τ^p`, and [stability under perturbations of size O(τ)](https://taucetiproject.org/docs/TauCeti/Analysis/Semigroups/SchemeBounds.html#TauCeti.Semigroups.norm_add_pow_le), with an explicit constant (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/10523). An earlier [fixed-step version of the error bound](https://taucetiproject.org/docs/TauCeti/Analysis/Semigroups/LaxEquivalence.html#TauCeti.norm_pow_apply_sub_le), for a single step size `τ` rather than all steps up to `τ₀`, landed separately.

Both rest on general operator and ring lemmas that are useful well beyond schemes: the [telescoping identity](https://taucetiproject.org/docs/TauCeti/Algebra/Ring/GeomSum.html#TauCeti.sum_range_pow_mul_sub_mul_pow) for `xⁿ − yⁿ` in a noncommutative ring, the [accumulation of one-step errors](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/PowerError.html#ContinuousLinearMap.norm_pow_apply_sub_pow_apply_le) for operator powers, and the bound [`‖(c + b)ⁿ‖ ≤ K (1 + K L)ⁿ`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/PowerPerturbation.html#TauCeti.norm_add_pow_le_mul_one_add_mul_pow) for perturbations of power-bounded elements of a seminormed ring.

Still missing are the stability, consistency and convergence predicates themselves, the direction "convergence implies stability", and the Lax equivalence theorem. Nothing has landed yet for the von Neumann analysis on periodic grids.
