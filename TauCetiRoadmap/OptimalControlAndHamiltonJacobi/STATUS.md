<!--tauceti-status:v1 {"roadmap":"OptimalControlAndHamiltonJacobi","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the comparison principle for bounded continuous sub/supersolutions with x-dependent H, then uniqueness of the value function","state":"untouched"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"needle variations and Pontryagin's minimum principle with the adjoint equation","state":"untouched"}],"readme_sha":"c3d93fe60f34a3d46072ca602261a5498afd4b6d1e373ccf46e2e89645239ecc","roadmap":"OptimalControlAndHamiltonJacobi","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: OptimalControlAndHamiltonJacobi

This file documents the status of the OptimalControlAndHamiltonJacobi roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Four of the six layers are done: trajectories, the value function and dynamic programming, viscosity solutions of the Hamilton–Jacobi–Bellman equation, and the verification theorem. The comparison principle and uniqueness (Layer 4) and Pontryagin's principle (Layer 6) have not begun.

### Named results

- **The value function solves the Hamilton–Jacobi–Bellman equation** — under the standing assumptions, `v` is a viscosity solution of `−∂ₜv + H(x, Dₓv) = 0` on `(0, T) × ℝⁿ`. Both inequalities are proved for test functions that only need to be differentiable at the touching point ([`ControlProblem.isHamiltonJacobiViscositySolution_valueFunction`](https://taucetiproject.org/docs/TauCeti/Analysis/OptimalControl/HamiltonJacobiBellman.html#TauCeti.ControlProblem.isHamiltonJacobiViscositySolution_valueFunction)).
- **The verification theorem** — a `C¹` function that equals the final cost at `T` and satisfies the HJB inequality for every state and control is a lower bound for every cost. When some admissible pair attains equality almost everywhere, it is the least cost and that pair is optimal ([`ControlProblem.isLeast_costs_of_hjb`](https://taucetiproject.org/docs/TauCeti/Analysis/OptimalControl/Verification.html#TauCeti.ControlProblem.isLeast_costs_of_hjb)).
- **The dynamic programming principle** — `v(t, x)` is the infimum over admissible pairs of the running cost on `[t, τ]` plus `v(τ, y τ)` ([`ControlProblem.valueFunction_eq_sInf`](https://taucetiproject.org/docs/TauCeti/Analysis/OptimalControl/ValueFunction.html#TauCeti.ControlProblem.valueFunction_eq_sInf)). Together with it, the value function is bounded and Lipschitz on `[0, T] × ℝⁿ` ([`ControlProblem.valueFunction_bounded_lipschitz`](https://taucetiproject.org/docs/TauCeti/Analysis/OptimalControl/ValueFunction.html#TauCeti.ControlProblem.valueFunction_bounded_lipschitz)).
- **Classical and viscosity solutions agree for `C¹` functions** — on an open set, a `C¹` function is a viscosity solution of the space-time equation exactly when it solves it pointwise ([`isHamiltonJacobiViscositySolution_iff_of_contDiff`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/HamiltonJacobi/Viscosity.html#TauCeti.isHamiltonJacobiViscositySolution_iff_of_contDiff)).
- **Carathéodory existence for controlled equations** — every measurable control with values in a compact `U` has a trajectory from every initial time and state ([`ControlProblem.exists_isAdmissiblePair`](https://taucetiproject.org/docs/TauCeti/Analysis/OptimalControl/Trajectory.html#TauCeti.ControlProblem.exists_isAdmissiblePair)). The trajectory is unique by Grönwall's inequality.

### Notable definitions and infrastructure

- **Admissible pairs** ([`ControlProblem.IsAdmissiblePair`](https://taucetiproject.org/docs/TauCeti/Analysis/OptimalControl/Basic.html#TauCeti.ControlProblem.IsAdmissiblePair)) build the integrability of the velocity and the running cost into the definition, so no cost is a junk value of an integral. Their trajectories are absolutely continuous, and that is what lets the verification theorem integrate a chain rule along them.
- **Viscosity solutions of `−∂ₜu + H(x, Dₓu) = 0`** ([`IsHamiltonJacobiViscositySolution`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/HamiltonJacobi/Viscosity.html#TauCeti.IsHamiltonJacobiViscositySolution)) are space-time notions tested with `C¹` functions. Bridges from the general first-order notion `F(z, u, Du) = 0` let the library's stationary viscosity tools be applied to them.
- **The Hamiltonian estimates** ([`ControlProblem.abs_hamiltonian_sub_hamiltonian_le_max_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/OptimalControl/Hamiltonian.html#TauCeti.ControlProblem.abs_hamiltonian_sub_hamiltonian_le_max_mul)) give `|H(x, p) − H(y, p)| ≤ max(K_f, K_L) ‖x − y‖ (1 + ‖p‖)` and a Lipschitz bound in `p`. These are exactly the hypotheses of the comparison principle.

### Roadmap coverage

Layers 1 (controlled trajectories), 2 (value function and dynamic programming), 3 (viscosity solutions) and 5 (verification) are done. Layer 3's one-dimensional checks for `H(x, p) = |p|` have also landed, including the Lipschitz almost-everywhere solution that fails to be a supersolution. Layer 4 (comparison and uniqueness) and Layer 6 (needle variations and Pontryagin's principle) are untouched. Several worked examples are still missing: the linear-quadratic problem, the kinked value functions of 2.1 with their touching test-function slopes, and the examples of Layers 4 and 6.

## The frontier

- **The comparison principle (§4.1)** — a bounded continuous subsolution lies below a bounded continuous supersolution that dominates it at `t = T`, for an `x`-dependent Hamiltonian with the estimates above and no uniform continuity assumed. The library already has a nearby result, [comparison for `∂ₜu + H(∇u) = 0`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/HamiltonJacobi/Comparison/Autonomous.html#TauCeti.IsViscositySubsolution.le_of_isViscositySupersolution_evolutionEquation_of_uniformContinuousOn). That one has a Hamiltonian of the gradient alone, uniformly continuous solutions and initial data, so it does not cover §4.1. A [doubling-of-variables lemma](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Viscosity/Doubling.html#TauCeti.IsViscositySubsolution.le_zero_and_zero_le_of_isLocalMax) is also available. The remaining work is the logarithmic penalty for the unbounded state space.
- **Uniqueness of the value function (§4.2)** — follows from §4.1 together with the Lipschitz bound and the viscosity-solution theorem, both already proved.
- **The linear-quadratic example** — the roadmap's test case for the verification theorem. It needs a smooth cutoff of `x² / (2 (1 + T − t))` near `t = 1 + T`, because `U` and the costs are unbounded there. This is the regime that verification, unlike Layers 2 to 4, is meant to cover.
- **Needle variations (§6.1)** — the first-order expansion of the varied trajectory and cost at Lebesgue points. The linear-equation supplier for the variational equation is present ([`eqOn_of_forall_mem_Icc_eq_picard`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Caratheodory.html#TauCeti.eqOn_of_forall_mem_Icc_eq_picard)).
- **Pontryagin's minimum principle (§6.2)** — after §6.1: the costate from the adjoint equation, and the pointwise minimum condition outside a single null set of times.
