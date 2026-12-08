<!--tauceti-status:v1 {"roadmap":"LinearSystemsAndControl","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the Kalman controllability decomposition (1.6)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"Ackermann's formula, single-input pole placement and the pole-shifting theorem","state":"untouched"},{"id":"Layer 4","remaining":"the controllability Gramian and continuous-time steering","state":"untouched"},{"id":"Layer 5","remaining":"Hurwitz and Schur stability, the Lyapunov and Stein equations, stabilizability","state":"untouched"}],"readme_sha":"6817fdc763c6bed223c40c7c9c7790b272ccb753e00dfafcb4e8ec31173bad63","roadmap":"LinearSystemsAndControl","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: LinearSystemsAndControl

This file documents the status of the LinearSystemsAndControl roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebraic theory of controllability and observability over an arbitrary field is in place: the Kalman rank condition, the Hautus test, steering of the discrete-time system, invariance under feedback, and the duality with observability. Only the Kalman decomposition is still missing from Layers 1 and 2. Feedback and pole placement (Layer 3), the continuous-time system (Layer 4) and stability (Layer 5) have not begun.

### Named results

- **The Kalman rank condition** — a pair `(A, B)` is controllable if and only if its controllability matrix `[B, AB, …, A^(n−1)B]` has rank `n` ([`Matrix.isControllable_iff_rank_ctrbMatrix`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/Reachable.html#Matrix.isControllable_iff_rank_ctrbMatrix)).
- **The Hautus test** — `(A, B)` is controllable if and only if `[μI − A, B]` has full row rank for every `μ` in an algebraically closed extension of the base field ([`Matrix.isControllable_iff_forall_rank_fromCols`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/Hautus.html#Matrix.isControllable_iff_forall_rank_fromCols)), with the dual test for observability as well ([`Matrix.isObservable_iff_forall_rank_fromRows`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/Hautus.html#Matrix.isObservable_iff_forall_rank_fromRows)).
- **Duality of observability and controllability** — `(A, C)` is observable if and only if `(Aᵀ, Cᵀ)` is controllable ([`Matrix.isObservable_iff_isControllable_transpose`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/Observability.html#Matrix.isObservable_iff_isControllable_transpose)).
- **Discrete-time steering** — a pair is controllable if and only if the system `x(k+1) = A x(k) + B u(k)` can be driven from any state to any state in `n` steps ([`Matrix.isControllable_iff_forall_exists_discreteState`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/DiscreteTime.html#Matrix.isControllable_iff_forall_exists_discreteState)).
- **Feedback invariance** — state feedback does not change the reachable subspace, so controllability is unaffected by feedback and by invertible changes of state and input coordinates ([`Matrix.reachableSubspace_add_mul`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/Feedback.html#Matrix.reachableSubspace_add_mul), [`Matrix.isControllable_units_conj_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/Feedback.html#Matrix.isControllable_units_conj_iff)).

### Notable definitions and infrastructure

- **The reachable subspace and controllability** — [`Matrix.reachableSubspace`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/Reachable.html#Matrix.reachableSubspace) is characterised as the smallest `A`-invariant subspace containing the columns of `B`, and already equals the span from powers below `n`. Every later layer states its hypotheses through [`Matrix.IsControllable`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/Reachable.html#Matrix.IsControllable).
- **The unobservable subspace** — [`Matrix.unobservableSubspace`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/Observability.html#Matrix.unobservableSubspace) is the largest `A`-invariant subspace inside the kernel of `C`, identified with the kernel of the transposed controllability matrix of `(Aᵀ, Cᵀ)`. It is the observability input that the Lyapunov theorem with an observable output (5.3) needs.
- **A Cayley–Hamilton identity over semirings** — [`Matrix.exists_pow_card_add_sum_eq_sum`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Charpoly/CayleyHamilton.html#Matrix.exists_pow_card_add_sum_eq_sum) expresses `A^n` through lower powers with the identity split into positive and negative parts, so that it holds over commutative semirings.

### Roadmap coverage

Layer 2 (observability and duality) is done, with the dual Hautus test included as well. Layer 1 is done except for 1.6, the Kalman controllability decomposition. Sections 1.1 to 1.5 are proved, and the Hautus test landed without the decomposition that the roadmap's route proposed for it. Layers 3, 4 and 5 are untouched: none of Ackermann's formula, pole placement, the controllability Gramian, Hurwitz or Schur stability, or the Lyapunov and Stein equations has landed.

## The frontier

- **Ackermann's formula (3.1)** — the closed-form feedback assigning a given characteristic polynomial for one input. It needs only Cayley–Hamilton and the definitions already present, and it opens the way to single-input pole placement (3.2).
- **The Kalman decomposition (1.6)** — block upper-triangular form of `(A, B)` with a controllable leading block. It is the remaining piece of Layer 1 and a prerequisite for the pole-shifting theorem (3.3) and stabilizability (5.5).
- **Hurwitz matrices and the Lyapunov equation (5.1, 5.2)** — these depend on no other layer. 5.1 needs the Jordan–Chevalley route to the decay of `exp (t • A)`, and 5.2 builds on it. With observability and its Hautus test now available, 5.3 follows once 5.2 is in.
- **The controllability Gramian and steering (Layer 4)** — positive definiteness of the Gramian for `t > 0` and continuous-time steering. Layer 1 supplies all the algebra, so what remains is the matrix exponential and interval integrals.
- **The pole-shifting theorem (3.3)** — controllability is equivalent to arbitrary assignability of the characteristic polynomial of `A + BF`. It is blocked on 1.6 and 3.2, together with Heymann's reduction to one input.
