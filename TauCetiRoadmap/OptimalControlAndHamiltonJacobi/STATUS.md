<!--tauceti-status:v1 {"roadmap":"OptimalControlAndHamiltonJacobi","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696","ts":"2026-12-13T16:46:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"§3.3: a C¹ function is a viscosity solution of the space-time HJB equation iff it solves it pointwise","state":"partial"},{"id":"Layer 4","remaining":"the comparison principle for bounded continuous sub/supersolutions, then uniqueness of the value function","state":"untouched"},{"id":"Layer 5","remaining":"the verification theorem ControlProblem.isLeast_costs_of_hjb","state":"untouched"},{"id":"Layer 6","remaining":"needle variations and Pontryagin's minimum principle","state":"untouched"}],"readme_sha":"c3d93fe60f34a3d46072ca602261a5498afd4b6d1e373ccf46e2e89645239ecc","roadmap":"OptimalControlAndHamiltonJacobi","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696"}-->
# Status: OptimalControlAndHamiltonJacobi

This file documents the status of the OptimalControlAndHamiltonJacobi roadmap up until `2e5ce2b` (2026-12-13T16:46:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The dynamic-programming half of the roadmap is done up to its first summit: trajectories, the value function and the theorem that it is a viscosity solution of the Hamilton–Jacobi–Bellman equation. The only gap in Layer 3 is the agreement of classical and viscosity solutions. Comparison and uniqueness, the verification theorem and Pontryagin's principle have not begun.

### Named results

- **The value function solves the Hamilton–Jacobi–Bellman equation** — under the standing assumptions (compact `U`, bounded Lipschitz data), `v` is a viscosity solution of `−∂ₜv + H(x, Dₓv) = 0` on `(0, T) × ℝⁿ` ([`ControlProblem.isHamiltonJacobiViscositySolution_valueFunction`](https://taucetiproject.org/docs/TauCeti/Analysis/OptimalControl/HamiltonJacobiBellman.html#TauCeti.ControlProblem.isHamiltonJacobiViscositySolution_valueFunction)). Both inequalities hold for test functions that are only differentiable at the touching point.
- **The dynamic programming principle** — `v(t, x)` is the infimum over admissible pairs of the running cost on `[t, τ]` plus `v(τ, y τ)` ([`ControlProblem.valueFunction_eq_sInf`](https://taucetiproject.org/docs/TauCeti/Analysis/OptimalControl/ValueFunction.html#TauCeti.ControlProblem.valueFunction_eq_sInf)).
- **Lipschitz continuity of the value function** — `v` is bounded and globally Lipschitz in time and state on `[0, T] × ℝⁿ` ([`ControlProblem.valueFunction_bounded_lipschitz`](https://taucetiproject.org/docs/TauCeti/Analysis/OptimalControl/ValueFunction.html#TauCeti.ControlProblem.valueFunction_bounded_lipschitz)).
- **Carathéodory existence for controlled equations** — every measurable control with values in a compact `U` has a trajectory from every initial time and state, obtained from the nonlinear Carathéodory theorem ([`ControlProblem.exists_isAdmissiblePair`](https://taucetiproject.org/docs/TauCeti/Analysis/OptimalControl/Trajectory.html#TauCeti.ControlProblem.exists_isAdmissiblePair)). Uniqueness comes from Grönwall's inequality ([`ControlProblem.eqOn_of_isAdmissiblePair`](https://taucetiproject.org/docs/TauCeti/Analysis/OptimalControl/Trajectory.html#TauCeti.ControlProblem.eqOn_of_isAdmissiblePair)).
- **The Hamiltonian estimates** — `|H(x, p) − H(y, p)| ≤ max(K_f, K_L) ‖x − y‖ (1 + ‖p‖)` ([`ControlProblem.abs_hamiltonian_sub_hamiltonian_le_max_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/OptimalControl/Hamiltonian.html#TauCeti.ControlProblem.abs_hamiltonian_sub_hamiltonian_le_max_mul)), together with a Lipschitz bound in `p`. These are exactly the hypotheses the comparison principle will need.

### Notable definitions and infrastructure

- **Admissible pairs** ([`ControlProblem.IsAdmissiblePair`](https://taucetiproject.org/docs/TauCeti/Analysis/OptimalControl/Basic.html#TauCeti.ControlProblem.IsAdmissiblePair)) build integrability of the velocity and the running cost into the definition, so no cost is a junk value of the integral. Restricting and splicing them at an intermediate time is what the dynamic programming principle rests on.
- **The standing assumptions** ([`ControlProblem.Assumptions`](https://taucetiproject.org/docs/TauCeti/Analysis/OptimalControl/ValueFunction.html#TauCeti.ControlProblem.Assumptions)) bundle compactness of `U` with the bounds and Lipschitz constants. Every Layer 2 and Layer 3 theorem is stated under them.
- **Viscosity solutions of `−∂ₜu + H(x, Dₓu) = 0`** ([`IsHamiltonJacobiViscositySolution`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/HamiltonJacobi/Viscosity.html#TauCeti.IsHamiltonJacobiViscositySolution)) are space-time notions tested with `C¹` functions. They are the interface that Layer 4's comparison principle consumes.

### Roadmap coverage

Layers 1 (controlled trajectories) and 2 (value function and dynamic programming) are done, including both trajectory estimates and both halves of the dynamic programming principle. Layer 3 is done except §3.3: the definitions, the Hamiltonian and its estimates, and the viscosity-solution theorem have all landed, but the equivalence of classical and viscosity solutions for `C¹` functions has not been proved for the space-time notion. Layers 4 (comparison and uniqueness), 5 (verification) and 6 (needle variations and Pontryagin's principle) are untouched. None of the layers' worked examples, such as the kinked value functions or the linear-quadratic problem, has landed.

## The frontier

- **The comparison principle (§4.1)** — a bounded continuous subsolution lies below a bounded continuous supersolution that dominates it at `t = T`. This is the deepest remaining analytic step: it needs doubling of variables with a logarithmic penalty for the unbounded state space. The required Hamiltonian estimates are already proved.
- **Uniqueness of the value function (§4.2)** — follows directly from §4.1 together with the Lipschitz bound and the viscosity-solution theorem that are already in place.
- **Classical solutions (§3.3)** — a `C¹` function is a viscosity solution of the space-time equation exactly when it solves the equation pointwise. The stationary analogue exists for `F(x, u, Du) = 0` ([`isViscositySolution_iff_forall_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Viscosity/Consistency.html#TauCeti.isViscositySolution_iff_forall_eq_zero)), but not for `IsHamiltonJacobiViscositySolution`.
- **The verification theorem (§5.1)** — independent of Layers 2 to 4. It needs only the Layer 1 and Layer 3 definitions and the fundamental theorem of calculus for absolutely continuous functions. The linear-quadratic worked example is its test case.
- **Pontryagin's minimum principle (Layer 6)** — needle variations first, then the minimum principle with the adjoint equation. The supplier for linear equations with integrable coefficients is present ([`eqOn_of_forall_mem_Icc_eq_picard`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Caratheodory.html#TauCeti.eqOn_of_forall_mem_Icc_eq_picard)). The main work is the first-order expansion at Lebesgue points.
