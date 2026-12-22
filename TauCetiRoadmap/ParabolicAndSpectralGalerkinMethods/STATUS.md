<!--tauceti-status:v1 {"roadmap":"ParabolicAndSpectralGalerkinMethods","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the Crank–Nicolson error bound crankNicolson_error_le of 1.3","state":"partial"},{"id":"Layer 2","remaining":"2.2: the semidiscrete, backward Euler and Crank–Nicolson rates for the heat equation","state":"partial"},{"id":"Layer 3","remaining":"3.2: the solution operator in the Dirichlet eigenbasis and the h²/t nonsmooth-data estimate","state":"partial"},{"id":"Layer 4","remaining":"the dG error estimate between the nodes (Thomée's Theorem 12.2)","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"6.2 the weighted L² projection error and 6.3 the H¹₀ projection error","state":"partial"},{"id":"Layer 7","remaining":"the Legendre–Gauss–Lobatto interpolation error and the H¹ error of the Legendre–Galerkin method","state":"partial"}],"readme_sha":"88d72d0d60747f7f713f8e477e16861f6865aad594e991b9eb298c004b9f84e9","roadmap":"ParabolicAndSpectralGalerkinMethods","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: ParabolicAndSpectralGalerkinMethods

This file documents the status of the ParabolicAndSpectralGalerkinMethods roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Fourier approximation (Layer 5) is complete. Discontinuous Galerkin time stepping (Layer 4) lacks only the estimate between the nodes, and the abstract parabolic theory (Layer 1) lacks only the Crank–Nicolson bound. Every other layer has started but stops short of its error estimates: the heat-equation rates, nonsmooth data, and the Jacobi projection and Legendre–Gauss–Lobatto error bounds.

### Named results

- **The semidiscrete error bound** — [`semidiscrete_error_le`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Parabolic/SemidiscreteError.html#TauCeti.semidiscrete_error_le). This is Thomée's Theorem 1.2 in abstract form. It bounds the spatially semidiscrete error by the initial error, the Ritz defect at time `t`, and the time integral of the Ritz defect of `u'`.
- **Nodal superconvergence of dG time stepping** — [`exists_dg_nodal_superconvergence`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Parabolic/TimeGalerkinError.html#TauCeti.exists_dg_nodal_superconvergence). This is Thomée's Theorem 12.3 for `u' + Au = f` with degree bound `q ≥ 2` and uniform steps. It sits beside the [global nodal error estimate](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Parabolic/TimeGalerkinError.html#TauCeti.exists_dg_error_sq_le) of Theorem 12.1 and the [scalar `z^{2q}` bound](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Parabolic/ScalarDGError.html#TauCeti.exists_dgHeatStep_error_le_pow).
- **The backward Euler error bound** — [`backwardEuler_error_le`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Parabolic/BackwardEuler.html#TauCeti.backwardEuler_error_le). This is Thomée's Theorem 1.5 in abstract form, proved by the same Ritz splitting as the semidiscrete bound.
- **The Ritz projection error** — [`exists_ritz_error_le`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Parabolic/RitzError.html#TauCeti.exists_ritz_error_le). It gives `‖Rw - w‖ + h‖∇(Rw - w)‖ ≤ C' h^s |w|_{H^s}` for `1 ≤ s ≤ r`, under `H²` regularity and approximation order `r ≥ 2`. It is proved from Céa's lemma and an Aubin–Nitsche duality argument.
- **The trigonometric interpolation error** — [`exists_trigInterpolant_error_le`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Spectral/TrigInterpolation/Error.html#TauCeti.exists_trigInterpolant_error_le). For real `m > 1/2`, interpolation on `2N` nodes has squared `L²` error at most `C N^{-2m} |u|_m²`. Together with [the maximum-norm truncation error](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Truncation.html#ContinuousMap.norm_sub_truncation_sq_le), which uses the corrected constant, this completes the Fourier layer.

### Notable definitions and infrastructure

- The [right Radau projection](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/RadauProjection.html#TauCeti.rightRadauProjection) matches a function's right endpoint value and its low moments on the unit interval. Its defect is invisible to the upwind form. It turns dG stability into dG error estimates.
- [Approximation order](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Parabolic/RitzError.html#TauCeti.HasApproximationOrder) of a family of trial spaces in `H¹₀(Ω)` is the single hypothesis through which concrete finite element spaces will enter the heat-equation rates.
- The [Legendre–Gauss–Lobatto nodes](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Spectral/LegendreGalerkin.html#TauCeti.lglNodes) are built from the zeros of a monic Jacobi polynomial and are [identified with the endpoints and critical points of the Legendre polynomial](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Spectral/LegendreGalerkin.html#TauCeti.mem_range_lglNodes_iff). They carry the interpolant on which the [Legendre–Galerkin method](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Spectral/LegendreGalerkin.html#TauCeti.IsLegendreGalerkinSolution) is defined.

### Roadmap coverage

- **Layer 5 is done.** Bernstein's inequality and both error estimates are proved.
- **Layers 1 and 4 are done except for one item each.**
  - Layer 1 is missing the Crank–Nicolson error bound of 1.3. The θ-scheme, its stability for `θ ≥ 1/2` and the backward Euler bound are proved.
  - Layer 4 is missing the estimate between the nodes (Thomée's Theorem 12.2).
- **Layer 2 is partial.** 2.1 (the Dirichlet form, approximation order and the Ritz error) is done. None of the 2.2 rates is in the tree.
- **Layer 3 is partial.** The smoothing estimate of 3.1 is done, and 3.2 is untouched.
- **Layer 6 is partial.** The earlier report called this layer untouched. In fact the tree has 6.1's [derivative relation](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/Jacobi.html#TauCeti.OrthogonalPolynomials.derivative_monic_jacobiMeasure) and [derivative norms](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/Jacobi.html#TauCeti.OrthogonalPolynomials.pairing_derivative_monic_jacobiMeasure) for the monic Jacobi polynomials. The weighted `L²` projection (6.2) and the `H¹₀` projection (6.3) are not in the tree.
- **Layer 7 is partial.** It has the nodes, the interpolant, the Legendre–Galerkin problem and its unique solvability. It is missing the interpolation error and the `H¹` error of the method.

## The frontier

- **The Crank–Nicolson error bound** (Layer 1.3, `crankNicolson_error_le`). Stability for `θ ≥ 1/2` and the backward Euler argument are in place. What remains is the second-order consistency analysis with the README's Peano-kernel constants `k²/8` and `k²/4`.
- **The heat-equation rates** (Layer 2.2). The rates `h^r`, `h^r + k` and `h^r + k²` should follow by combining the Ritz error with the semidiscrete, backward Euler and (once it lands) Crank–Nicolson bounds. Showing that the Lagrange spaces have approximation order `r` comes from GalerkinMethodsAndLagrangeFiniteElements.
- **The dG estimate between the nodes** (Layer 4.3, Thomée's Theorem 12.2). This bounds the error on each step by the two nodal errors plus `C k^q sup ‖u^{(q)}‖`.
- **The Jacobi projection errors** (Layers 6.2–6.3). Neither the weighted `L²` projection nor the `H¹₀` projection is defined yet. They are prerequisites for the Legendre–Gauss–Lobatto interpolation error and the `H¹` error of the Legendre–Galerkin method in Layer 7.
- **Nonsmooth initial data** (Layer 3.2). The `h²/t` estimate needs the heat solution operator expanded in the Dirichlet eigenbasis, with its smoothing bounds. None of this is in the tree.
