<!--tauceti-status:v1 {"roadmap":"LinearMultistepMethods","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac","ts":"2026-12-26T16:54:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the closed formula for the BDF ρ and the BDF root condition for 1 ≤ k ≤ 6","state":"partial"},{"id":"Layer 5","remaining":"the first barrier, no consistent explicit method is A-stable, the second barrier, and decay of solutions for μ in the stability region","state":"partial"}],"readme_sha":"75a8fe972b0c82a9e1060b8d3d436255d7ab486d7c16432551fe6613e8bb435f","roadmap":"LinearMultistepMethods","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac"}-->
# Status: LinearMultistepMethods

This file documents the status of the LinearMultistepMethods roadmap up until `7e5df54` (2026-12-26T16:54:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 through 3 are done: methods and order, zero-stability with the discrete stability estimate, and convergence. The convergence layer includes Dahlquist's equivalence theorem and the rate. Layer 4 is done for the Adams families, but the backward differentiation formulas still lack their closed form of `ρ` and their root condition. Layer 5 has its definitions and the A-stability of the two-step BDF, but neither barrier has begun.

### Named results

- **Dahlquist's equivalence theorem** — [`isConvergent_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LinearMultistep/Dahlquist.html#TauCeti.LinearMultistepMethod.isConvergent_iff): on a nontrivial real normed space, a method with `α_k ≠ 0` converges uniformly on bounded intervals, for every continuous field Lipschitz in the state, exactly when it is consistent and satisfies the root condition. A separate result shows that convergence itself forces `α_k ≠ 0`.
- **The rate of convergence** — [`exists_norm_sub_le_of_orderConditions`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LinearMultistep/Convergence.html#TauCeti.LinearMultistepMethod.exists_norm_sub_le_of_orderConditions): suppose a method satisfies the root condition and the order conditions up to `p`, and the solution is `C^(p+1)`. Then its global error is `O(h^p)` plus a multiple of the starting error. A [version with explicit constants](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LinearMultistep/Convergence.html#TauCeti.LinearMultistepMethod.norm_sub_le_of_orderConditions) is also proved.
- **The zero-stability theorem** — [`rootCondition_iff_isZeroStable`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LinearMultistep/RootCondition.html#TauCeti.LinearMultistepMethod.rootCondition_iff_isZeroStable): the solutions of `∑ α_j y_(n+j) = 0` are bounded by a fixed multiple of their starting values exactly when the roots of `ρ` lie in the closed unit disc and those on the circle are simple. No hypothesis on `α_k` is needed.
- **The order theorem** — [`hasOrder_iff_orderConditions`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LinearMultistep/Order.html#TauCeti.LinearMultistepMethod.hasOrder_iff_orderConditions): the defect along every smooth curve is `O(h^(p+1))` exactly when `∑ α_j j^q = q ∑ β_j j^(q−1)` for all `q ≤ p`.
- **Convergence of the Adams methods** — [`adamsBashforth_isConvergent`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LinearMultistep/Adams.html#TauCeti.adamsBashforth_isConvergent) and [`adamsMoulton_isConvergent`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LinearMultistep/Adams.html#TauCeti.adamsMoulton_isConvergent): for `k ≥ 1`, both families converge on every real normed space. Their orders are exactly `k` and `k + 1`, and their zero-stability constant is `1`.

### Notable definitions and infrastructure

- **The discrete stability estimate** — [`norm_sub_le_of_isZeroStable`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LinearMultistep/Stability.html#TauCeti.LinearMultistepMethod.norm_sub_le_of_isZeroStable): for a zero-stable method and a Lipschitz field, it bounds the difference of two sequences by their starting error and the difference of their residuals, with an exponential factor. Both convergence theorems go through it.
- **Methods and the sequences they generate** — a [linear multistep method](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LinearMultistep/Basic.html#TauCeti.LinearMultistepMethod) stores unnormalised coefficients. An explicit method with `α_k ≠ 0` [generates exactly one sequence](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LinearMultistep/Generated.html#TauCeti.LinearMultistepMethod.existsUnique_residual_eq_zero) from any starting values.
- **Absolute stability** — the [region of absolute stability](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LinearMultistep/AStability.html#TauCeti.LinearMultistepMethod.stabilityRegion) and [A-stability](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LinearMultistep/AStability.html#TauCeti.LinearMultistepMethod.IsAStable) are defined as in 5.2. A G-stability module proves that [G-stability implies A-stability](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LinearMultistep/GStability.html#TauCeti.LinearMultistepMethod.isAStable_of_isGStableWith). These are the objects the second barrier will be stated in.

### Roadmap coverage

Layers 1, 2 and 3 are done. That covers 2.2, the discrete stability bound, and both 3.1 and 3.2. Layer 4 is partial. The Adams methods are complete, including order, root condition, consistency and convergence, and the BDF has its definition and exact order. Still missing are the closed formula `ρ = ∑ (1/j) X^(k−j)(X − 1)^j` and the root condition `bdf_rootCondition_of_le_six`. Layer 5 is partial. The stability region and A-stability are defined. The [two-step BDF is A-stable](https://taucetiproject.org/docs/TauCeti/Examples/Analysis/ODE/LinearMultistep/GStability.html#TauCeti.Examples.LinearMultistepMethod.bdf_two_isAStable), which is target 5.3; it is proved in an examples module through G-stability rather than by the roadmap's direct inequality. Not in the tree are the first barrier, the theorem that no consistent explicit method is A-stable, the second barrier, and the 5.2 lemma that solutions decay for `μ` in the region.

## The frontier

- **Root condition for the BDF with `k ≤ 6`** — the closed form of `ρ` comes first. Then the route needs the positivity of `Re(g_k Q_k)` on the unit circle and the maximum modulus step. With consistency, `isConvergent_iff` would then give convergence of these formulas.
- **No consistent explicit method is A-stable** — `not_isAStable_of_isExplicit` of 5.2. The definitions are in place. The Vieta argument on the roots of `ρ − μ σ` as `μ → −∞` is the remaining work, together with the region's decay lemma.
- **The second barrier** — `not_orderConditions_three_of_isAStable`. It needs the open mapping step and the Phragmén–Lindelöf argument on the right half-plane.
- **The first barrier** — `not_orderConditions_of_rootCondition` of 5.1. It needs the Cayley-transform reformulation and the sign of the coefficients of `z / log((1 + z)/(1 − z))` via Kaluza's lemma. Neither is in the tree.
