<!--tauceti-status:v1 {"roadmap":"OneStepMethodsForODEs","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the (K + L B)-Lipschitz bound on y' (3.1); C^(n+1) regularity of solutions of time-dependent equations on [a, b] (3.2)","state":"partial"},{"id":"Layer 4","remaining":"sufficiency (4.2) and necessity (4.3) of the order conditions through order four, and rk4 with order exactly four (4.4)","state":"partial"},{"id":"Layer 5","remaining":"stability regions, A- and L-stability (5.2), boundedness for explicit methods (5.3), the explicit order barrier (5.4)","state":"partial"},{"id":"Layer 6","remaining":"implicit midpoint contractivity for μ \u003e 0 (6.1), Cooper's theorem on quadratic invariants (6.2), symplecticity (6.3)","state":"partial"}],"readme_sha":"8cd7a94515d7bd9db9cd664f69f82abfdea11d6b2387e79bc88e1a92bac0d875","roadmap":"OneStepMethodsForODEs","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: OneStepMethodsForODEs

This file documents the status of the OneStepMethodsForODEs roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 are done: the convergence theory of one-step methods, and Runge–Kutta methods with solvable stages and explicit Lipschitz constants. Layer 3 now has all six named methods with error bounds and lacks only two regularity lemmas. Layers 4, 5 and 6 are partial. Layer 5 has its stability function but no stability regions.

### Named results

- **The convergence theorem** — if a curve's one-step defect is at most `C s^(p+1)` and the increment is `L`-Lipschitz, the error at every node of a variable mesh is bounded by the Grönwall bound with forcing term `C hmax^p` ([`norm_sub_oneStepSeq_le`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/OneStep/Convergence.html#TauCeti.norm_sub_oneStepSeq_le)). Consistency plus Lipschitz continuity for small steps implies convergence ([`exists_forall_norm_sub_oneStepSeq_le_of_consistent`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/OneStep/Consistency.html#TauCeti.exists_forall_norm_sub_oneStepSeq_le_of_consistent)).
- **Convergence of Runge–Kutta methods** — on a complete space, if the absolute row sums of `A` are at most `α` and `hmax L α < 1`, the stage equations are uniquely solvable and the method converges ([`norm_sub_oneStepSeq_increment_le`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Solvability.html#TauCeti.ButcherTableau.norm_sub_oneStepSeq_increment_le)).
- **Error bounds for the six classical methods** — explicit and implicit Euler have global error `O(hmax)`. Heun, explicit midpoint, implicit midpoint and the trapezoidal rule have third-order defects and global error `O(hmax²)`, all with explicit constants ([`heun_error_le`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/SecondOrder.html#TauCeti.ButcherTableau.heun_error_le), [`trapezoid_error_le`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Implicit/Trapezoid.html#TauCeti.trapezoid_error_le)).
- **Contractivity under algebraic stability** — an algebraically stable tableau gives a nonexpansive step of any nonnegative size on dissipative fields ([`norm_sub_le_of_isAlgebraicallyStable`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/NonlinearStability.html#TauCeti.ButcherTableau.norm_sub_le_of_isAlgebraicallyStable)). Implicit Euler also has a B-convergence bound under a one-sided Lipschitz condition ([`implicitEuler_error_le_of_oneSidedLipschitz`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Implicit/Euler.html#TauCeti.implicitEuler_error_le_of_oneSidedLipschitz)).
- **The test-equation identity** — wherever `det (1 − h λ A) ≠ 0`, one step on `y' = λ y` multiplies the initial value by `R (h λ)`, in every complex normed space ([`add_smul_sum_eq_stabilityFunction_smul`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/StabilityFunction.html#TauCeti.ButcherTableau.add_smul_sum_eq_stabilityFunction_smul)).

### Notable definitions and infrastructure

- **Butcher tableaux** — [`ButcherTableau`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Basic.html#TauCeti.ButcherTableau) and its [`increment`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Basic.html#TauCeti.ButcherTableau.increment) make every tableau a one-step method, so the Layer 1 theory applies to Runge–Kutta methods.
- **Tree conditions and order** — [`TreeConditions`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/TreeConditions.html#TauCeti.ButcherTableau.TreeConditions) asks that `Φ(t) = 1/γ(t)` for every rooted tree with at most `p` vertices. [`HasLocalOrder`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Order/Basic.html#TauCeti.ButcherTableau.HasLocalOrder) defines order for smooth fields on `ℝ^d`. Together they set up Layer 4.
- **The stability function** — [`stabilityFunction`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/StabilityFunction.html#TauCeti.ButcherTableau.stabilityFunction), `R z = 1 + z bᵀ (1 − z A)⁻¹ 𝟙`. It is what 5.2–5.4 study.

### Roadmap coverage

Layers 1 and 2 are done. Layer 3 is partial:
- 3.3 is now done, with defects, global errors, trapezoidal solvability for `|h| L < 2` and its Lipschitz constant.
- In 3.1, the lemma that `y'` is `(K + L B)`-Lipschitz was not found.
- In 3.2, regularity of solutions exists for autonomous equations on any set with unique derivatives ([`contDiffOn_succ_of_hasDerivWithinAt_comp`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Regularity.html#TauCeti.contDiffOn_succ_of_hasDerivWithinAt_comp)). It also exists for time-dependent equations on the whole line ([`contDiff_succ_of_hasDerivAt`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Regularity.html#TauCeti.contDiff_succ_of_hasDerivAt)). The time-dependent form on `[a, b]` was not found.

Layer 4 is partial:
- The tree conditions are in general form, with `bᵀ A^k 𝟙 = 1/(k+1)!` and the bound `p ≤ 2s`.
- Order is defined, but sufficiency (4.2), necessity (4.3) and `rk4` (4.4) were not found.

Layer 5 is partial:
- 5.1 is done, in a general form stated through the tree conditions for any `s`. Its checks for implicit midpoint, the trapezoidal rule and `rk4` are missing.
- 5.2–5.4 were not found.

Layer 6 is partial:
- 6.1 is done for implicit Euler. Implicit midpoint is covered only for dissipative fields.
- 6.2 and 6.3 were not found.

## The frontier

- **Stability regions (5.2)** — define the stability region, A- and L-stability, and compute the regions of explicit Euler, implicit Euler, implicit midpoint and the trapezoidal rule. The last two first need their `R`.
- **Explicit methods and the order barrier (5.3, 5.4)** — show that the stability region of a consistent explicit method is bounded, and that an explicit method with `s` stages has order at most `s`. 5.1 supplies the polynomial form of `R`. The barrier also needs `HasOrder` from 4.2.
- **Order conditions (4.2–4.4)** — prove that the tree conditions through order four are equivalent to `HasLocalOrder`, and that `rk4` has order exactly four. The README's `OrderConditions` and `HasOrder` would need to be reconciled with the tree-based definitions.
- **Regularity on `[a, b]` (3.1, 3.2)** — state the time-dependent regularity theorem on `[a, b]`, and the `(K + L B)` Lipschitz bound for `y'`. The autonomous theorem on a set should give the first by passing to `t ↦ (t, y t)`.
- **Structure preservation (6.1–6.3)** — prove implicit midpoint contractivity for `μ > 0`, Cooper's theorem on quadratic invariants, and symplecticity under Cooper's condition.
