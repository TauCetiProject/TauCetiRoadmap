<!--tauceti-status:v1 {"roadmap":"OneStepMethodsForODEs","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696","ts":"2026-12-13T16:46:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"C^(n+1) regularity of solutions (3.2); implicit Euler, implicit midpoint and trapezoid as library tableaux with defect and error bounds (3.3)","state":"partial"},{"id":"Layer 4","remaining":"sufficiency (4.2) and necessity (4.3) of the order conditions through order four, and rk4 with order exactly four (4.4)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"implicit midpoint contractivity for μ \u003e 0 (6.1), Cooper's theorem on quadratic invariants (6.2), symplecticity (6.3)","state":"partial"}],"readme_sha":"8cd7a94515d7bd9db9cd664f69f82abfdea11d6b2387e79bc88e1a92bac0d875","roadmap":"OneStepMethodsForODEs","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696"}-->
# Status: OneStepMethodsForODEs

This file documents the status of the OneStepMethodsForODEs roadmap up until `2e5ce2b` (2026-12-13T16:46:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 are done: the general convergence theory of one-step methods, and Runge–Kutta methods, explicit or implicit, with solvable stages and explicit Lipschitz constants. Layer 3 has its explicit methods but not its implicit ones. Layers 4 and 6 are partial, through definitions and stability results written alongside the roadmap. Layer 5, linear stability, has not begun.

### Named results

- **The convergence theorem** — if a curve's one-step defect is at most `C s^(p+1)` and the increment is `L`-Lipschitz, the error at every node of a variable mesh is bounded by the Grönwall bound with forcing term `C hmax^p` ([`norm_sub_oneStepSeq_le`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/OneStep/Convergence.html#TauCeti.norm_sub_oneStepSeq_le)).
- **Consistency implies convergence** — a jointly continuous, consistent increment that is Lipschitz for small steps converges uniformly along every solution ([`exists_forall_norm_sub_oneStepSeq_le_of_consistent`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/OneStep/Consistency.html#TauCeti.exists_forall_norm_sub_oneStepSeq_le_of_consistent)).
- **Convergence of Runge–Kutta methods** — on a complete space, if the absolute row sums of `A` are at most `α` and `hmax L α < 1`, the stage equations are uniquely solvable and the method converges. Explicit tableaux have a sharper constant ([`norm_sub_oneStepSeq_increment_le`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Solvability.html#TauCeti.ButcherTableau.norm_sub_oneStepSeq_increment_le), [`norm_sub_oneStepSeq_increment_le_of_isExplicit`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Lipschitz.html#TauCeti.ButcherTableau.norm_sub_oneStepSeq_increment_le_of_isExplicit)).
- **Error bounds for the Euler, Heun and explicit midpoint methods** — explicit Euler has global error `O(hmax)`, and the two second-order methods have third-order defects and global errors `O(hmax²)`, all with explicit constants ([`explicitEuler_error_le`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/ExplicitEuler.html#TauCeti.explicitEuler_error_le), [`heun_error_le`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/SecondOrder.html#TauCeti.ButcherTableau.heun_error_le)).
- **Contractivity under algebraic stability** — an algebraically stable tableau gives a nonexpansive step of any nonnegative size on dissipative fields ([`norm_sub_le_of_isAlgebraicallyStable`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/NonlinearStability.html#TauCeti.ButcherTableau.norm_sub_le_of_isAlgebraicallyStable)). The implicit Euler method also has a B-convergence error bound under a one-sided Lipschitz condition ([`implicitEuler_error_le_of_oneSidedLipschitz`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/ImplicitEuler.html#TauCeti.implicitEuler_error_le_of_oneSidedLipschitz)).

### Notable definitions and infrastructure

- **Butcher tableaux** — [`ButcherTableau`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Basic.html#TauCeti.ButcherTableau) with its [`increment`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Basic.html#TauCeti.ButcherTableau.increment) makes every tableau a one-step method, so Layer 1 applies to Runge–Kutta methods.
- **The explicit Lipschitz constant** — [`explicitLipschitzConst`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Lipschitz.html#TauCeti.ButcherTableau.explicitLipschitzConst), a polynomial in `h L`. Every explicit-method error bound goes through it.
- **Tree conditions and order** — [`TreeConditions`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/TreeConditions.html#TauCeti.ButcherTableau.TreeConditions) asks that `Φ(t) = 1/γ(t)` for every rooted tree with at most `p` vertices. [`HasLocalOrder`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Order.html#TauCeti.ButcherTableau.HasLocalOrder) is order for smooth fields on `ℝ^d`. Together they set up the Layer 4 theorems.

### Roadmap coverage

Layers 1 and 2 are done, including 2.2 and 2.3.

Layer 3 is partial:
- 3.1 is done except the lemma that `y'` is `(K + L B)`-Lipschitz, which was not found as stated. A related Euler bound from regularity of the field exists ([`explicitEuler_error_le_of_norm_sub_le`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/EulerFlowError.html#TauCeti.explicitEuler_error_le_of_norm_sub_le)).
- 3.2 is done except `C^(n+1)` regularity of solutions.
- 3.3 has not started. Its three implicit tableaux exist only as examples, with no defect bounds.

Layer 4 is partial:
- 4.1 is realised in the general form of the tree conditions, with `bᵀ A^k 𝟙 = 1/(k+1)!` proved. The conditions are written out only through order two.
- Order is defined, but sufficiency (4.2), necessity (4.3) and `rk4` (4.4) are absent.

Layer 5 is untouched. The nearby AN-stability theory is a different notion.

Layer 6 is partial:
- For 6.1, the implicit Euler one-step estimate is in place ([`one_sub_mul_mul_norm_sub_le_of_eq_add_smul`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/ImplicitEuler.html#TauCeti.one_sub_mul_mul_norm_sub_le_of_eq_add_smul)). Implicit midpoint is covered only for dissipative fields, through algebraic stability.
- Cooper's theorem (6.2) and symplecticity (6.3) are absent.

## The frontier

- **Regularity of solutions (3.2)** — a solution of `y' = f(t, y)` with `f` of class `C^n` is `C^(n+1)` on `[a, b]`. It closes 3.2 and is needed for 4.2.
- **The implicit methods of 3.3** — make `implicitEuler`, `implicitMidpoint` and `trapezoid` library tableaux. Prove their defect and global error bounds, and trapezoidal solvability for `|h| L < 2`. 2.3 and the residuals are in place.
- **Order conditions (4.2–4.4)** — prove that through order four the tree conditions are equivalent to `HasLocalOrder`, and that `rk4` has order exactly four. Sufficiency needs the regularity result. The README's `OrderConditions` and `HasOrder` would need to be reconciled with the tree-based definitions.
- **The stability function (5.1)** — define `R z = 1 + z bᵀ (1 − z A)⁻¹ 𝟙` and prove the test-equation identity. The AN-stability function `K(Z)` at `Z = z·1` is `R z`, which may help. Regions, A- and L-stability and the order barrier follow.
- **Structure preservation (6.1–6.3)** — implicit midpoint contractivity for `μ > 0`, Cooper's theorem on quadratic invariants, and symplecticity under Cooper's condition.
