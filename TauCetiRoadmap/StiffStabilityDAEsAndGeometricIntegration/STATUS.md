<!--tauceti-status:v1 {"roadmap":"StiffStabilityDAEsAndGeometricIntegration","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","remaining":"invariance of the nilpotent block's size and index (4.1); derivative arrays and differentiation index = nilpotency index (4.3)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"aa5d859d61a0ed8b6c43ec8143e24c9ef6a24b38633128107cd1cdc30f572e2d","roadmap":"StiffStabilityDAEsAndGeometricIntegration","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: StiffStabilityDAEsAndGeometricIntegration

This file documents the status of the StiffStabilityDAEsAndGeometricIntegration roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 4, on linear constant-coefficient differential-algebraic equations, is partly done: the Weierstrass form of a regular pencil exists and the algebraic part has its solution formula. The stiff-stability layers, the index-one convergence theory, the parabolic exponential Euler method and the geometric-integration layers have no reported work.

### Named results

- **Existence of the Weierstrass form** — a regular pencil `λ B + A` is equivalent, by invertible `P` and `Q`, to `diag (1, N)` and `diag (C, 1)` with `N` nilpotent, the block form behind every result on linear DAEs ([`nonempty_weierstrassForm`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/WeierstrassForm.html#TauCeti.nonempty_weierstrassForm)).
- **The solution formula for the algebraic part** — if `N^ν = 0`, a differentiable curve solves `N w' + w = δ` exactly when `w = ∑_{i<ν} (−N)^i δ^(i)`, so the nilpotent block is determined by the right-hand side and its derivatives ([`forall_mulVec_deriv_add_eq_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/DAE/NilpotentBlock.html#TauCeti.forall_mulVec_deriv_add_eq_iff), with an operator form [`forall_clm_apply_deriv_add_eq_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/DAE/NilpotentBlock.html#TauCeti.forall_clm_apply_deriv_add_eq_iff)).
- **The Fitting decomposition in matrix form** — every endomorphism of a finite-dimensional vector space has, in a suitable basis, a block-diagonal matrix with one invertible and one nilpotent block; this is the step the Weierstrass form is built on ([`Module.End.exists_basis_toMatrix_eq_fromBlocks`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/Fitting/Matrix.html#Module.End.exists_basis_toMatrix_eq_fromBlocks), with the similarity version [`Matrix.exists_mul_mul_eq_reindex_fromBlocks`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/Fitting/Matrix.html#Matrix.exists_mul_mul_eq_reindex_fromBlocks)).

### Notable definitions and infrastructure

- [`WeierstrassForm`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/WeierstrassForm.html#TauCeti.WeierstrassForm) bundles the transformations, the index splitting and the two blocks. The invariance of the nilpotency index and the differentiation-index comparison are both to be stated about this structure.

### Roadmap coverage

Layer 4 is partial: 4.1 has the definition and existence but not the invariance of the nilpotent block's size and nilpotency index, 4.2 is done, and 4.3, the derivative arrays and differentiation index, is not started. No modules appear in the suggested homes for Layers 1, 2 and 5–9, and no work has been reported for them, so they are counted as untouched. Layer 3 is left unassessed: it builds on Runge–Kutta nonlinear-stability modules from a sibling roadmap, and the supplied material does not show whether any of its own targets, such as B-stability implying AN-stability, are already there.

## The frontier

- **Invariance of the Weierstrass form** (`WeierstrassForm.q_eq_and_nilpotencyClass_eq`) — show that the size of the nilpotent block and its nilpotency index do not depend on the chosen form. The README's route reduces this to the similarity of the two nilpotent blocks (two forms differ by block-diagonal transformations).
- **Differentiation index equals nilpotency index** (`diffIndex_eq_nilpotencyClass`) — define the derivative-array matrices, 1-fullness and the differentiation index, then reduce to the Weierstrass form, where one Jordan block of size `m` fixes `w'` at level `m`. Needs the invariance above.
- **The Padé table of the exponential** (Layer 1) — exact degrees, the error constant and normalized uniqueness of the `(k, j)` approximants, leading to the order-star bound and the Ehle conjecture. It depends only on the Padé polynomials, which the README says can be carried as local copies.
- **Index-one Runge–Kutta convergence** (`exists_norm_daeRK_error_le`) — orders in `y` and `z` according to `R(∞)`. Needs the tree order theory of RungeKuttaOrderTheoryAndBSeries and the implicit function theorem for the stage equations.
- **Symplectic Runge–Kutta methods** (Layer 7) — the Gauss methods satisfy the symplecticity condition, and no consistent method conserves the determinant in dimension three or more. Uses the trees of the sibling order-theory roadmap and the symplectic criterion of OneStepMethodsForODEs.
