<!--tauceti-status:v1 {"roadmap":"OneStepMethodsForODEs","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2","ts":"2026-12-27T11:34:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the implication HasOrder p → OrderConditions p for explicit tableaux (4.3); necessity is proved only for local and autonomous order","state":"partial"},{"id":"Layer 5","remaining":"the order barrier for explicit methods (5.4); the rk4 stability-function check of 5.1","state":"partial"},{"id":"Layer 6","state":"done"}],"readme_sha":"8cd7a94515d7bd9db9cd664f69f82abfdea11d6b2387e79bc88e1a92bac0d875","roadmap":"OneStepMethodsForODEs","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2"}-->
# Status: OneStepMethodsForODEs

This file documents the status of the OneStepMethodsForODEs roadmap up until `28c6021` (2026-12-27T11:34:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1, 2, 3 and 6 are done: convergence of one-step methods, Runge–Kutta methods, the six classical methods with explicit constants, and contractivity, invariants and symplecticity. Layer 4 is done except for one direction of 4.3 stated for uniform order. Layer 5 is done except for the order barrier for explicit methods.

### Named results

- **The convergence theorem** — a one-step defect of size `C s^(p+1)` and an `L`-Lipschitz increment give a Grönwall error bound with forcing term `C hmax^p` at every node of a variable mesh ([`norm_sub_oneStepSeq_le`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/OneStep/Convergence.html#TauCeti.norm_sub_oneStepSeq_le)).
- **The order conditions through order four** — under `c = A 𝟙`, a tableau has local order `p ≤ 4` exactly when it satisfies the eight classical conditions up to that order ([`hasLocalOrder_iff_orderConditions`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Order/Sufficiency.html#TauCeti.ButcherTableau.hasLocalOrder_iff_orderConditions)). Necessity is proved for all orders, as the tree conditions ([`HasAutonomousOrder.treeConditions`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Order/Necessity.html#TauCeti.ButcherTableau.HasAutonomousOrder.treeConditions)).
- **The classical Runge–Kutta method** — it has order four and no higher ([`rk4_hasOrder_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/ClassicalRK4.html#TauCeti.ButcherTableau.rk4_hasOrder_iff)). By [`exists_norm_sub_oneStepSeq_le_of_orderConditions`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Order/Defect.html#TauCeti.ButcherTableau.exists_norm_sub_oneStepSeq_le_of_orderConditions), its global error is therefore `O(hmax⁴)`.
- **Cooper's theorem** — if `b i A i j + b j A j i = b i b j`, every Runge–Kutta step preserves every quadratic invariant of the field ([`bilin_add_smul_sum_eq_of_isStage`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Invariants.html#TauCeti.ButcherTableau.bilin_add_smul_sum_eq_of_isStage)).
- **Symplectic Runge–Kutta methods** — under the same condition, the step map of a Hamiltonian field preserves the symplectic form. This is the theorem of Lasagni, Sanz-Serna and Suris ([`symplecticForm_fderiv_step_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Symplectic.html#TauCeti.ButcherTableau.symplecticForm_fderiv_step_eq)).

### Notable definitions and infrastructure

- **Butcher tableaux** — [`ButcherTableau`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Basic.html#TauCeti.ButcherTableau) makes every tableau a one-step method, so the Layer 1 theory applies to all of them.
- **Order** — [`HasOrder`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Order/Defect.html#TauCeti.ButcherTableau.HasOrder) asks for a uniform `C h^(p+1)` defect bound on every smooth equation on `ℝ^d`. Local and autonomous variants sit beside it. For explicit tableaux, [local order passes to uniform order](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Order/Defect.html#TauCeti.ButcherTableau.HasLocalOrder.hasOrder).
- **Stability regions** — [`stabilityRegion`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/LinearStability.html#TauCeti.ButcherTableau.stabilityRegion) consists of the points where `1 − z A` is invertible and `‖R z‖ ≤ 1`. A- and L-stability are defined from it.

### Roadmap coverage

Layers 1 and 2 are done. Layer 3 is done:
- The two lemmas the previous report could not find are in the index.
- The `(K + L B)`-Lipschitz bound on `y'` is [`lipschitzOnWith_velocity`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Regularity.html#IsIntegralCurveOn.lipschitzOnWith_velocity).
- Regularity for time-dependent equations on a time set is [`contDiffOn_succ`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Regularity.html#IsIntegralCurveOn.contDiffOn_succ).

Layer 4 has 4.1, 4.2 and 4.4. In 4.3, necessity is proved for local and autonomous order, but the direct implication from `HasOrder p` to the order conditions was not found.

Layer 5 has 5.1–5.3:
- The regions of explicit and implicit Euler, implicit midpoint and the trapezoidal rule are computed, together with their A- and L-stability.
- Consistent explicit methods have bounded regions.
- No order barrier (5.4) was found, and neither was the `rk4` stability-function check.

Layer 6 is done: 6.1 for both implicit methods, linear invariants and Cooper's theorem for 6.2, and symplecticity for 6.3.

## The frontier

- **The order barrier for explicit methods (5.4)** — still to prove: `HasOrder p` forces `bᵀ A^(k−1) 𝟙 = 1/k!` for `k ≤ p`, and no explicit `s`-stage tableau has order `s + 1`. The polynomial form of `R` and the nilpotency `A^s = 0` are already there.
- **Necessity for uniform order (4.3)** — still to prove: `HasOrder p` implies the order conditions for explicit tableaux with `c = A 𝟙`. This would complete the roadmap's `HasOrder ↔ OrderConditions`. The likely route goes from uniform order to local order and then uses the existing local equivalence. It is also the input the barrier needs.
- **`rk4` checks** — still to compute: the stability function `1 + z + z²/2 + z³/6 + z⁴/24` of `rk4` and the real stability-interval checks of 5.2. The README's explicit `rk4` Lipschitz factor `L(1 + x/2 + x²/6 + x³/24)` was also not found as a separate bound.
