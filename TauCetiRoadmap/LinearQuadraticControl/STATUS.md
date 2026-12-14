<!--tauceti-status:v1 {"roadmap":"LinearQuadraticControl","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"IsSchurStabilizable/IsSchurDetectable, the discrete-time Hautus test, asymptotic controllability, detectability via free motions","state":"untouched"},{"id":"Layer 3","remaining":"monotone convergence of Riccati iterates from zero to the least DARE solution, and the infinite-horizon regulator","state":"untouched"},{"id":"Layer 4","remaining":"PSD DARE solutions are stabilizing, existence and uniqueness, convergence of iterates from every PSD start","state":"untouched"},{"id":"Layer 5","remaining":"convergence and stability of the steady-state Kalman filter by duality","state":"untouched"}],"readme_sha":"e69de170fc507f9bf4d51f907496963ccfd97fdedc812abea4341c5761d14771","roadmap":"LinearQuadraticControl","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: LinearQuadraticControl

This file documents the status of the LinearQuadraticControl roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the finite-horizon regulator, is done: there are definitions for the time-varying system, its quadratic cost, the cost-to-go matrices and the regulator gain, and the least-cost theorem and the characterization of optimal inputs are proved. Nothing has landed yet for stabilizability and detectability, value iteration and the algebraic Riccati equation, the stabilizing solution, or the steady-state Kalman filter.

### Named results

- **The finite-horizon regulator: the least cost** — for time-varying coefficients, symmetric state and terminal weights, and every `R(k) + B(k)ᵀ P(k+1) B(k)` positive definite, the least cost over all input sequences from `x₀` is `x₀ᵀ P(0) x₀`. No further sign condition is placed on the weights ([`TauCeti.isLeast_lqCost`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/Regulator.html#TauCeti.isLeast_lqCost)).
- **Optimality is exactly regulator feedback** — under the same hypotheses, an input attains the least cost if and only if `u(k) = K(k) x(k)` at every step before the horizon, where `K(k)` is the regulator gain of `P(k+1)` ([`TauCeti.lqrCost_eq_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/Regulator.html#TauCeti.lqrCost_eq_iff)).
- **The cost as a sum of squares** — when every `R(k) + B(k)ᵀ P(k+1) B(k)` is merely invertible, the cost of any input is `x₀ᵀ P(0) x₀` plus the deviations from the feedback, each weighted by that matrix. Both results above follow from this identity ([`TauCeti.lqrCost_eq_add_sum`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/Regulator.html#TauCeti.lqrCost_eq_add_sum)).
- **The completion of the square** — for one step, the stage cost plus the cost-to-go after the step equals the cost-to-go of the control Riccati map plus a quadratic in the deviation from the feedback. Layers 3 and 4 plan to reuse this identity with a stationary solution of the Riccati equation ([`Matrix.dotProduct_mulVec_add_eq_riccatiMap_add`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/Regulator.html#Matrix.dotProduct_mulVec_add_eq_riccatiMap_add)).

### Notable definitions and infrastructure

- **The cost-to-go matrices** ([`TauCeti.valueMatrix`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/Regulator.html#TauCeti.valueMatrix)) are the backward Riccati recursion from the terminal weight. They come with symmetry and positive semidefiniteness, and with the fact that semidefinite weights and a definite `R` make every `R(k) + B(k)ᵀ P(k+1) B(k)` positive definite, which is the usual way the main theorem's hypothesis is met. For constant coefficients they are iterates of the control Riccati map, the hook for value iteration in Layer 3.
- **The regulator gain** ([`Matrix.lqrGain`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/Regulator.html#Matrix.lqrGain)) is shown to equal the transposed Kalman gain of the dual problem followed by `A`. This is the duality that Layer 5 will use to transfer results to the filter.
- **The time-varying state** ([`TauCeti.ltvState`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/DiscreteTime.html#TauCeti.ltvState)) reduces to the time-invariant system for constant coefficients. A [realization lemma](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/DiscreteTime.html#TauCeti.exists_forall_eq_mulVec_ltvState) turns any sequence of feedback gains into an actual input sequence.

### Roadmap coverage

Layer 1 is done: both bullets of 1.1 and both theorems of 1.2 are proved, though the finite-horizon cost is named `lqrCost` rather than the README's `lqCost`. The declaration list does not show whether the scalar worked examples in Layer 1's checks were formalized. Layers 2, 3, 4 and 5 are untouched: discrete-time stabilizability and detectability, value iteration and the algebraic Riccati equation, the stabilizing solution, and the steady-state Kalman filter.

## The frontier

- **Stabilizability and detectability (2.1)** — define `IsSchurStabilizable` and `IsSchurDetectable`, and prove that controllable pairs and pairs with a Schur stable `A` are stabilizable. This uses LinearSystemsAndControl's Schur stability and its pole-shifting theorem.
- **The discrete-time Hautus test and asymptotic controllability (2.2–2.4)** — the rank test over `|μ| ≥ 1` and the trajectory characterizations. They rest on LinearSystemsAndControl's Kalman decomposition and on IterativeMethodsForLinearSystems' convergence of powers of a matrix whose spectral radius is less than one. 2.3 already has the state `ltvState` it needs.
- **Value iteration from zero (3.1)** — monotonicity of the iterates needs only KalmanFiltering's Loewner monotonicity of the Riccati map, now that the constant-coefficient cost-to-go matrices are known to be its iterates. Convergence also needs 2.1 and the Stein equation.
- **The infinite-horizon regulator (3.2)** — the telescoping argument can reuse the one-step completion of the square already proved. It waits on 3.1 for the limit `P`.
- **The stabilizing solution and the steady-state filter (Layers 4–5)** — uniqueness, closed-loop stability and convergence from every start, then the filter statement by duality. These need everything above.
