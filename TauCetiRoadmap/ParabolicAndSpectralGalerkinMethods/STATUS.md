<!--tauceti-status:v1 {"roadmap":"ParabolicAndSpectralGalerkinMethods","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2","ts":"2026-12-27T11:34:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"showing that Lagrange spaces of degree r - 1 satisfy HasApproximationOrder, so the three rates apply to them","state":"partial"},{"id":"Layer 3","remaining":"the smooth-data estimate C h² |v|_{H²} (Thomée Theorem 3.1) and the higher-order rate C h^r t^{-r/2} ‖v‖","state":"partial"},{"id":"Layer 4","remaining":"the dG error estimate between the nodes (Thomée's Theorem 12.2)","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"6.2 the weighted L² projection error and 6.3 the H¹₀ projection error","state":"partial"},{"id":"Layer 7","remaining":"the Legendre–Gauss–Lobatto interpolation error and the H¹ error of the Legendre–Galerkin method","state":"partial"}],"readme_sha":"88d72d0d60747f7f713f8e477e16861f6865aad594e991b9eb298c004b9f84e9","roadmap":"ParabolicAndSpectralGalerkinMethods","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2"}-->
# Status: ParabolicAndSpectralGalerkinMethods

This file documents the status of the ParabolicAndSpectralGalerkinMethods roadmap up until `28c6021` (2026-12-27T11:34:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The abstract parabolic theory (Layer 1) and Fourier approximation (Layer 5) are complete, and the heat equation (Layer 2) has all three of its rates. Each of the other layers is missing one or two pieces. For nonsmooth data (Layer 3), the `h²/(t + h²)` estimate is proved but the smooth-data and higher-order estimates are not. Discontinuous Galerkin time stepping (Layer 4) lacks the estimate between the nodes. The Jacobi and Legendre layers (6 and 7) have their definitions but no error estimates.

### Named results

- **The heat-equation rates** — [`exists_crankNicolson_error_le`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Parabolic/CrankNicolson/HeatEquation.html#TauCeti.exists_crankNicolson_error_le). Under `H²` regularity and approximation order `r ≥ 2`, Crank–Nicolson converges like `h^r + k²`. Its companions are the [semidiscrete rate](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Parabolic/HeatEquation.html#TauCeti.exists_semidiscrete_error_le) `h^r` and the [backward Euler rate](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Parabolic/HeatEquation.html#TauCeti.exists_backwardEuler_error_le) `h^r + k`. These are Thomée's Theorems 1.2, 1.5 and 1.6.
- **The nonsmooth-data estimate** — [`exists_nonsmooth_error_le`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Parabolic/Semidiscrete/NonsmoothError.html#TauCeti.exists_nonsmooth_error_le). For initial data only in `L²`, the semidiscrete solution started at the `L²` projection has error at most `C' h²/(t + h²) ‖v‖`. This is Thomée's Theorem 3.2 with `r = 2`.
- **The Ritz projection error** — [`exists_ritz_error_le`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Parabolic/RitzError.html#TauCeti.exists_ritz_error_le). It gives `‖Rw - w‖ + h‖∇(Rw - w)‖ ≤ C' h^s |w|_{H^s}` for `1 ≤ s ≤ r`, by Céa's lemma and an Aubin–Nitsche duality argument.
- **Nodal superconvergence of dG time stepping** — [`exists_dg_nodal_superconvergence`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Parabolic/TimeGalerkinError.html#TauCeti.exists_dg_nodal_superconvergence). This is Thomée's Theorem 12.3, of order `k^{4q-2}`, for `u' + Au = f` with `q ≥ 2` and uniform steps. It sits beside the [global nodal estimate](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Parabolic/TimeGalerkinError.html#TauCeti.exists_dg_error_sq_le) of Theorem 12.1.
- **The trigonometric interpolation error** — [`exists_trigInterpolant_error_le`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Spectral/TrigInterpolation/Error.html#TauCeti.exists_trigInterpolant_error_le). For real `m > 1/2`, interpolation on `2N` nodes has squared `L²` error at most `C N^{-2m} |u|_m²`.

### Notable definitions and infrastructure

- **Parabolic problems as inverse evolutions.** The exact and semidiscrete problems are rewritten as `T x' + x = 0`, where `T` is a compact solution operator. For such `T`, the coefficients of a solution [evolve by a multiplication semigroup in an eigenbasis](https://taucetiproject.org/docs/TauCeti/Analysis/Semigroups/CauchyProblem/CompactInverse/Basic.html#ContinuousLinearMap.exists_hilbertBasis_repr_eq_ofLpMultiplication). This stands in for the Dirichlet eigenfunction expansion and is what made the nonsmooth-data estimate possible.
- [Approximation order](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Parabolic/RitzError.html#TauCeti.HasApproximationOrder) of a family of trial spaces in `H¹₀(Ω)` is the single hypothesis through which concrete finite element spaces enter every heat-equation rate.
- The [right Radau projection](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/RadauProjection.html#TauCeti.rightRadauProjection) matches a function's right endpoint value and its low moments. Its defect is invisible to the upwind form, and this is what turns dG stability into dG error estimates.

### Roadmap coverage

- **Layers 1 and 5 are done.** Layer 1 has the projections, the semidiscrete bound, and the θ-scheme with its backward Euler and Crank–Nicolson bounds. Layer 5 has Bernstein's inequality and both Fourier error estimates.
- **Layer 2 is done except for the Lagrange elements.** 2.1 and the three 2.2 rates are proved. The tree has no result showing that Lagrange spaces satisfy `HasApproximationOrder`.
- **Layer 3 is partial.**
  - Done: 3.1 and the nonsmooth-data estimate of 3.2. The exact solution operator is handled abstractly, for a compact inverse, and not as the Dirichlet eigenfunction series with `|·|_q` smoothing bounds.
  - Missing: the smooth-data estimate `h² |v|_{H²}` and the higher-order rate `h^r t^{-r/2}`.
- **Layer 4 is done except for the estimate between the nodes** (Theorem 12.2).
- **Layer 6 is partial.** 6.1's derivative relation and derivative norms for monic Jacobi polynomials are proved. 6.2 and 6.3 are not in the tree.
- **Layer 7 is partial.** The nodes, the interpolant and unique solvability of the Legendre–Galerkin method are proved, but neither method has an error estimate.

## The frontier

- **The dG estimate between the nodes** (Layer 4.3, Thomée's Theorem 12.2). This bounds `‖U - u‖` on each step by the two nodal errors plus `C k^q sup ‖u^{(q)}‖`.
- **The rest of nonsmooth data** (Layer 3.2). Two estimates remain: the smooth-data bound `C h² |v|_{H²}` (Thomée's Theorem 3.1), and the higher-order rate `C h^r t^{-r/2} ‖v‖`, which assumes elliptic regularity of order `r`.
- **Lagrange elements in the heat-equation rates** (Layer 2.2). This needs a proof that Lagrange spaces of degree `r - 1` have approximation order `r`. That proof comes from GalerkinMethodsAndLagrangeFiniteElements §5.2. The tree has Lagrange approximation lemmas, but nothing yet stated as `HasApproximationOrder`.
- **The Jacobi projection errors** (Layers 6.2–6.3). Neither the weighted `L²` projection nor the `H¹₀` projection is defined. Both are prerequisites for Layer 7's error estimates.
- **The Legendre–Gauss–Lobatto interpolation error and the `H¹` error of the Legendre–Galerkin method** (Layer 7). Both wait on 6.2–6.3.
