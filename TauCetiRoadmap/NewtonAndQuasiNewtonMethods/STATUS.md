<!--tauceti-status:v1 {"roadmap":"NewtonAndQuasiNewtonMethods","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"newtonMap and newtonSeq, the quadratic remainder estimate, local quadratic convergence and uniqueness of the zero","state":"unassessed"},{"id":"Layer 2","remaining":"the Kantorovich radius, the Newton–Kantorovich theorem and its quadratic rate","state":"unassessed"},{"id":"Layer 3","remaining":"BFGS positive definiteness (3.2), the inverses of the updates (3.3), the least-change characterization (3.4)","state":"partial"},{"id":"Layer 4","remaining":"the Dennis–Moré characterization of superlinear convergence","state":"unassessed"},{"id":"Layer 5","remaining":"quadraticSeq_terminates: termination in at most n steps with H_n = A⁻¹","state":"partial"}],"readme_sha":"ae8eaa1d087b435007b3601e5b9934152c8337d8046928d0b7a6ab6e9d9e302e","roadmap":"NewtonAndQuasiNewtonMethods","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: NewtonAndQuasiNewtonMethods

This file documents the status of the NewtonAndQuasiNewtonMethods roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The matrix side has started. Layer 3 has its four updates, their secant equations and positive definiteness for DFP, and Layer 5 has its definitions but not quadratic termination. This is the roadmap's first report, and none of the material behind it shows any of the Newton-method layers (1, 2 and 4) having started. Whether something landed before this report's window has not been established here.

### Named results

- **Hereditary positive definiteness of the DFP update** — if `B` is positive definite and `sᵀy ≠ 0`, the DFP update is positive definite exactly when `sᵀy > 0`, which is Dennis–Moré's Theorem 7.7 ([`Matrix.dfpUpdate_posDef_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/QuasiNewton/PosDef.html#Matrix.dfpUpdate_posDef_iff)).
- **The secant equations** — the direct updates send the step `s` to the gradient change `y`, and the inverse updates send `y` back to `s`. For DFP this holds for every square `B` once `sᵀy ≠ 0`, and BFGS also needs `sᵀBs ≠ 0` ([`Matrix.dfpUpdate_mulVec`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/QuasiNewton/Basic.html#Matrix.dfpUpdate_mulVec), [`Matrix.bfgsUpdate_mulVec`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/QuasiNewton/Basic.html#Matrix.bfgsUpdate_mulVec)).
- **BFGS–DFP duality** — the inverse BFGS update is the DFP update with `s` and `y` swapped, and the reverse holds too ([`Matrix.bfgsInvUpdate_eq_dfpUpdate`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/QuasiNewton/Basic.html#Matrix.bfgsInvUpdate_eq_dfpUpdate), [`Matrix.dfpInvUpdate_eq_bfgsUpdate`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/QuasiNewton/Basic.html#Matrix.dfpInvUpdate_eq_bfgsUpdate)).
- **The inverse secant equation for Broyden's class** — when `sᵀy ≠ 0` and `yᵀHy ≠ 0`, every member of the class sends `y` to `s` ([`Matrix.broydenInvUpdate_mulVec`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/QuasiNewton/Broyden.html#Matrix.broydenInvUpdate_mulVec)).

### Notable definitions and infrastructure

- **The DFP update as a congruence plus a rank-one term** — writing it as `QᵀBQ + ρ yyᵀ` turns positive definiteness into two nonnegative quadratic forms. This is how the DFP result above is proved ([`Matrix.dfpUpdate_eq_transpose_mul_mul_add`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/QuasiNewton/Basic.html#Matrix.dfpUpdate_eq_transpose_mul_mul_add)).
- **Broyden's class** — the affine combination of the inverse DFP update (`φ = 0`) and the inverse BFGS update (`φ = 1`), which is the object of quadratic termination ([`Matrix.broydenInvUpdate`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/QuasiNewton/Broyden.html#Matrix.broydenInvUpdate)).
- **The iteration with exact line searches on a quadratic** — pairs `(x_k, H_k)` advanced by an exact step and a Broyden update, which stay constant once they start at the minimizer. It is the sequence the termination theorem is stated about ([`Matrix.quadraticSeq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/QuasiNewton/Broyden.html#Matrix.quadraticSeq)).

### Roadmap coverage

Layer 3 is partial. Section 3.1 is done: the four updates, the secant equations, the duality and the preservation of symmetry. Section 3.2 has the DFP half, and the BFGS equivalence is missing. Sections 3.3 (the inverses of the updates) and 3.4 (the least-change characterization) have nothing yet. Layer 5 is partial: the definitions of 5.1 are in place, but the theorem of 5.2 is not. For Layers 1, 2 and 4 (the Newton map and local convergence, Newton–Kantorovich, Dennis–Moré), the material behind this report shows no declarations. This is the first report, so whether earlier work exists is unassessed rather than known to be absent.

## The frontier

- **Positive definiteness of the BFGS update** (3.2) — the BFGS counterpart of the DFP equivalence. The roadmap's route is the Cauchy–Schwarz inequality for the inner product `(u, v) ↦ uᵀBv`.
- **The inverses of the updates** (3.3) — that the inverse of the BFGS update is the inverse BFGS formula, and the same for DFP, under `sᵀBs ≠ 0` and `yᵀB⁻¹y ≠ 0` respectively. Woodbury or Tau Ceti's Sherman–Morrison formula should do it.
- **Quadratic termination for Broyden's class** (5.2) — the definitions are in place. What remains is the induction giving positive definiteness, `A`-conjugate steps and the inherited secant relations, and that needs 3.2 and 3.3 first.
- **The Newton map and local quadratic convergence** (Layer 1) — the definition, the quadratic remainder estimate and the radius `2/(3K)`. It depends on no other layer and unblocks Newton–Kantorovich.
- **The least-change characterization of DFP** (3.4) and **the Dennis–Moré characterization** (Layer 4) — both are independent of everything above and open.
