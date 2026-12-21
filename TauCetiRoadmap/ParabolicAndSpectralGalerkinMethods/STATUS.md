<!--tauceti-status:v1 {"roadmap":"ParabolicAndSpectralGalerkinMethods","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the backward Euler and Crank–Nicolson error bounds of 1.3","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"3.2: the solution operator in the Dirichlet eigenbasis and the h²/t nonsmooth-data estimate","state":"partial"},{"id":"Layer 4","remaining":"nodal superconvergence for the operator (order k^{4q-2}) and the error estimate between the nodes","state":"partial"},{"id":"Layer 5","remaining":"the trigonometric interpolation error bound exists_trigInterpolant_error_le","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"88d72d0d60747f7f713f8e477e16861f6865aad594e991b9eb298c004b9f84e9","roadmap":"ParabolicAndSpectralGalerkinMethods","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: ParabolicAndSpectralGalerkinMethods

This file documents the status of the ParabolicAndSpectralGalerkinMethods roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Discontinuous Galerkin time stepping (Layer 4) is the most advanced layer: the scalar step, the operator step and the global error estimate are all proved. Only operator-level nodal superconvergence and the estimate between the nodes remain. The abstract parabolic theory (Layer 1) is done except for the θ-scheme error bounds. The Fourier layer (5) lacks only the interpolation error. Nonsmooth data (Layer 3) has its smoothing lemma. The heat-equation rates (Layer 2) and the Jacobi and Legendre layers (6–7) have not begun.

### Named results

- **The semidiscrete error bound** — [`semidiscrete_error_le`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Parabolic/SemidiscreteError.html#TauCeti.semidiscrete_error_le). This is Thomée's Theorem 1.2 in abstract form. It bounds the error of the spatially semidiscrete solution by the initial error, the Ritz defect at time `t`, and the time integral of the Ritz defect of `u'`.
- **Scalar nodal superconvergence of the dG step** — [`exists_dgHeatStep_error_le_pow`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Parabolic/ScalarDGError.html#TauCeti.exists_dgHeatStep_error_le_pow). The end value of the degree-`q` step for `u' + zu = 0` satisfies `|U(1) - e^{-z}| ≤ C z^{2q}` for every `z ≥ 0`, with `C` depending only on `q`. The roadmap asked only for `0 ≤ z ≤ 1`.
- **The global error of dG time stepping** — [`exists_dg_error_sq_le`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Parabolic/TimeGalerkinError.html#TauCeti.exists_dg_error_sq_le). This is Thomée's Theorem 12.1 for `u' + Au = f`, with `A` symmetric positive semidefinite and uniform steps. It bounds the squared nodal error by `C k^{2q}`, proved one eigenmode at a time.
- **The Fourier truncation error in the maximum norm** — [`norm_sub_truncation_sq_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Truncation.html#ContinuousMap.norm_sub_truncation_sq_le). For `m > 1/2`, `|u(x) - P_N u(x)|² ≤ 2/(2m - 1) N^{1-2m} ∑ |k|^{2m} |û_k|²`. This uses the README's corrected constant, not Shen–Tang–Wang's printed one.

### Notable definitions and infrastructure

- The [right Radau projection](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/RadauProjection.html#TauCeti.rightRadauProjection) is the polynomial of degree `≤ m` that matches a function's right endpoint value and its first `m` moments on the unit interval. Its defect has zero upwind pairing with polynomials and is bounded by the `(m+1)`st derivative, which turns dG stability into dG error estimates.
- The operator-valued [dG step](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Parabolic/DGStep.html#TauCeti.IsDGStep) and [dG solution](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Parabolic/DGStep.html#TauCeti.IsDGSolution) are stated on any finite-dimensional real inner product space. They [reduce to the scalar step on eigenvectors](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Parabolic/DGStep.html#TauCeti.isDGStep_of_isDGHeatStep), which is how the scalar bounds transfer.
- The [θ-scheme](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Parabolic/ThetaScheme.html#TauCeti.IsThetaSchemeSolution) is [uniquely solvable](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Parabolic/ThetaScheme.html#TauCeti.existsUnique_isThetaSchemeSolution) for `θ, k ≥ 0`, and backward Euler and Crank–Nicolson are identified as its cases `θ = 1` and `θ = 1/2`.

### Roadmap coverage

- **Layer 1 is partial.** The projections (1.1) and the semidiscrete problem (1.2) are done. In 1.3 the θ-scheme, its solvability and its two named cases are done, but the backward Euler and Crank–Nicolson error bounds are not.
- **Layer 3 is partial.** The [smoothing estimate for the error equation](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Parabolic/ErrorEquation.html#TauCeti.norm_sq_le_of_errorEquation) (3.1) is done, while 3.2 (the heat equation with `L²` data) is untouched.
- **Layer 4 is partial.** 4.1 and 4.2 are done. In 4.3 the global error estimate is done, but nodal superconvergence for the operator and the estimate between the nodes are not.
- **Layer 5 is partial.** 5.1 and 5.2 are done. In 5.3 the interpolant and its [node property](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Spectral/TrigInterpolation.html#TauCeti.trigInterpolant_trigNode) are done, but the interpolation error is not.
- **Layers 2, 6 and 7 are untouched.** None of their target declarations is in the tree.

## The frontier

- **Backward Euler and Crank–Nicolson error bounds** (Layer 1.3). The scheme and its solvability are in place. What remains is the two bounds with the README's explicit Peano-kernel constants `k`, `k²/8` and `k²/4`, reusing the Ritz splitting of 1.2. They complete Layer 1 and feed the rates of 2.2.
- **Operator nodal superconvergence** (Layer 4.3, `exists_dg_nodal_superconvergence`). The goal is `‖U^N - u(Nk)‖² ≤ C k^{4q-2} ∫ ⟪A^{2q-1} u^{(q)}, u^{(q)}⟫`. The scalar `z^{2q}` bound and the eigenmode reduction both exist, so this is a matter of summing over eigenmodes and accumulating over steps. The bound between the nodes (Thomée's Theorem 12.2) also remains.
- **The trigonometric interpolation error** (Layer 5.3, `exists_trigInterpolant_error_le`). The interpolant, its node property and its Fourier coefficients are proved. What remains is the aliasing argument; the `p`-series tail bounds from 5.2 should serve it.
- **The Ritz projection error for the heat equation** (Layer 2.1). This needs the Dirichlet form, `HasApproximationOrder`, and Céa and Aubin–Nitsche from GalerkinMethodsAndLagrangeFiniteElements. It would unlock the `h^r` rates of 2.2 and the nonsmooth-data estimate of 3.2.
- **The Jacobi derivative relation** (Layer 6.1). This is the entry point of the Jacobi and Legendre half. The tree has the Jacobi measure as an orthogonality measure, but not the monic derivative relation or the derivative norms.
