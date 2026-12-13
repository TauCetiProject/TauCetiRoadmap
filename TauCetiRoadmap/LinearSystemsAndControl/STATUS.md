<!--tauceti-status:v1 {"roadmap":"LinearSystemsAndControl","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83","ts":"2026-12-09T12:27:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the pole-shifting theorem (3.3) for several inputs, via Heymann's reduction to one input","state":"partial"},{"id":"Layer 4","remaining":"the controllability Gramian and continuous-time steering","state":"untouched"},{"id":"Layer 5","remaining":"Hurwitz and Schur stability, the Lyapunov and Stein equations, stabilizability","state":"untouched"}],"readme_sha":"8bdc8597ba52fade21ccdc670c73cc3c4ee9ba7859fc605b9965e5584df6809b","roadmap":"LinearSystemsAndControl","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83"}-->
# Status: LinearSystemsAndControl

This file documents the status of the LinearSystemsAndControl roadmap up until `e84b508` (2026-12-09T12:27:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebraic theory over an arbitrary field is nearly finished. Controllability (Layer 1) and observability (Layer 2) are done, and Layer 3 has Ackermann's formula and single-input pole placement but not yet the multi-input pole-shifting theorem. The analytic half, covering the continuous-time system (Layer 4) and stability with the Lyapunov and Stein equations (Layer 5), has not begun.

### Named results

- **The Kalman rank condition** — a pair `(A, B)` is controllable if and only if its controllability matrix `[B, AB, …, A^(n−1)B]` has rank `n` ([`Matrix.isControllable_iff_rank_ctrbMatrix`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/Reachable.html#Matrix.isControllable_iff_rank_ctrbMatrix)).
- **The Hautus test** — `(A, B)` is controllable if and only if `[μI − A, B]` has full row rank for every `μ` in an algebraically closed extension ([`Matrix.isControllable_iff_forall_rank_fromCols`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/Hautus.html#Matrix.isControllable_iff_forall_rank_fromCols)). The dual test for observability is proved too ([`Matrix.isObservable_iff_forall_rank_fromRows`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/Hautus.html#Matrix.isObservable_iff_forall_rank_fromRows)).
- **The Kalman controllability decomposition** — a change of state coordinates puts any pair in block upper-triangular form, with a controllable leading block whose size is the dimension of the reachable subspace and with `B` supported on that block ([`Matrix.exists_kalmanDecomposition`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/KalmanDecomposition.html#Matrix.exists_kalmanDecomposition)).
- **Single-input pole placement** — for a controllable pair `(A, b)`, every monic polynomial of degree `n` is the characteristic polynomial of `A + b f` for exactly one row `f` ([`Matrix.existsUnique_charpoly_add_vecMulVec`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/PolePlacement.html#Matrix.existsUnique_charpoly_add_vecMulVec)).
- **Ackermann's formula** — if `q` pairs to zero with `b, …, A^(n−2)b` and to one with `A^(n−1)b`, then the feedback `−q χ(A)` assigns the characteristic polynomial `χ`. It is stated without inverses ([`Matrix.charpoly_add_vecMulVec_neg_vecMul_aeval`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/PolePlacement.html#Matrix.charpoly_add_vecMulVec_neg_vecMul_aeval)).

### Notable definitions and infrastructure

- **The reachable subspace and controllability** — [`Matrix.reachableSubspace`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/Reachable.html#Matrix.reachableSubspace) is the smallest `A`-invariant subspace containing the columns of `B`, and it already equals the span of the powers below `n`. Every later layer states its hypotheses through [`Matrix.IsControllable`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/Reachable.html#Matrix.IsControllable).
- **The unobservable subspace** — [`Matrix.unobservableSubspace`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/Observability.html#Matrix.unobservableSubspace) is the largest `A`-invariant subspace inside the kernel of `C`. It is the observability input that the Lyapunov theorem with an observable output (5.3) will need.
- **The dual row of a controllable single-input pair** — [`Matrix.IsControllable.exists_dotProduct_pow_mulVec_eq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/PolePlacement.html#Matrix.IsControllable.exists_dotProduct_pow_mulVec_eq) produces the row `q` that Ackermann's formula needs, as the last vector of the basis dual to `b, Ab, …, A^(n−1)b`. This is what makes the formula apply to every controllable pair.

### Roadmap coverage

Layers 1 and 2 are done. All of 1.1 to 1.6 are proved, including the Kalman rank condition, discrete-time steering ([`Matrix.isControllable_iff_forall_exists_discreteState`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/DiscreteTime.html#Matrix.isControllable_iff_forall_exists_discreteState)), feedback invariance, the Hautus test and the Kalman decomposition. So is the duality of observability with controllability of the transposed pair ([`Matrix.isObservable_iff_isControllable_transpose`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Control/Observability.html#Matrix.isObservable_iff_isControllable_transpose)). Layer 3 is partial: 3.1 (Ackermann's formula) and 3.2 (single-input pole placement) are proved, and 3.3 (the pole-shifting theorem for several inputs) is not. Layers 4 and 5 are untouched. Nothing on the matrix exponential, the controllability Gramian, Hurwitz or Schur stability, the Lyapunov or Stein equations, or stabilizability has landed.

## The frontier

- **The pole-shifting theorem (3.3)** — controllability is equivalent to every monic polynomial of degree `n` being the characteristic polynomial of some `A + BF`. The decomposition (1.6) gives the uncontrollable direction, and 3.2 handles one input. What remains is Heymann's lemma, a feedback that makes `(A + BF₁, Bv)` controllable with a single input.
- **Hurwitz matrices and the Lyapunov equation (5.1, 5.2)** — these depend on no other layer. 5.1 needs the Jordan–Chevalley route to the decay of `exp (t • A)`, and 5.2 builds on it. With observability already in place, 5.3 follows once 5.2 is in.
- **The Stein equation (5.4)** — the discrete-time counterpart for Schur stable matrices, with the series solution `∑ (Aᵀ)^k Q A^k`. It needs the Schur half of 5.1.
- **The controllability Gramian and steering (Layer 4)** — positive definiteness of the Gramian for `T > 0` and continuous-time steering. Layer 1 supplies all the algebra, so what remains is the matrix exponential and interval integrals.
- **Stabilizability (5.5)** — a feedback making `A + BF` Hurwitz exists exactly when the Hautus rank condition holds on the closed right half-plane. With 1.6 now proved, it is blocked only on 3.3 and 5.1.
