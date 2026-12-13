<!--tauceti-status:v1 {"roadmap":"GalerkinMethodsAndLagrangeFiniteElements","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","remaining":"bijectivity of the cell map is not in the record","state":"partial"},{"id":"Layer 3","remaining":"the Ciarlet-element lemmas of 3.1 (counting criterion, duality, projection) are not in the record","state":"partial"},{"id":"Layer 4","remaining":"the W1p0 converse via traces (PDE §1.6) and additivity of integrals over cells","state":"partial"},{"id":"Layer 5","remaining":"the Scott-Zhang operator of 5.2 with its approximation and stability estimates","state":"partial"},{"id":"Layer 6","remaining":"existence and Cea in 6.1, energy convergence and rates of 6.2, the h-rate Aubin-Nitsche bound and the L2 rate","state":"partial"}],"readme_sha":"31ad6194d547067bd44b122f18f973a0fd112318bdef7c371aa07d89be099358","roadmap":"GalerkinMethodsAndLagrangeFiniteElements","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: GalerkinMethodsAndLagrangeFiniteElements

This file documents the status of the GalerkinMethodsAndLagrangeFiniteElements roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The discrete side is built. That covers the Lagrange element and the global Lagrange space with unisolvence, and its conformity in `W^{1,p}`. Most of Layer 5 now stands: nodal interpolation error, the inverse estimates and the discrete trace inequality. The Scott–Zhang operator has not begun, and neither have the energy-norm rates of Layer 6 that depend on it. The record still does not show the abstract Galerkin theory of Layer 1.

### Named results

- **Lagrange interpolation error**: on shape-regular cells, the interpolation error is bounded in a `W^{m,p}` seminorm by `h_K^{r−m}` times the `W^{r,p}` seminorm. The global form holds cell by cell with one constant for the whole mesh. ([`exists_lagrangeInterpolation_error_le`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/Lagrange/Interpolation.html#TauCeti.exists_lagrangeInterpolation_error_le), [`exists_globalInterpolation_error_le`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/Lagrange/Interpolation.html#TauCeti.exists_globalInterpolation_error_le))
- **The global inverse estimate**: on shape-regular, quasi-uniform families, `‖∇u‖_{Lᵖ} ≤ C h⁻¹ ‖u‖_{Lᵖ}` for every Sobolev Lagrange function. It rests on [the local inverse estimate for polynomials](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/InverseEstimate.html#TauCeti.exists_inverse_estimate). ([`exists_global_inverse_estimate`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/Lagrange/InverseEstimate.html#TauCeti.exists_global_inverse_estimate))
- **Conformity of the Lagrange space**: every continuous piecewise polynomial on a mesh is a `W^{1,p}` function on the open mesh domain whose weak gradient is its classical gradient. For `p < ∞`, one that vanishes on the frontier lies in `W^{1,p}_0`. ([`exists_W1p_of_mem_lagrangeSpace`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/Lagrange/Conformity.html#TauCeti.SimplicialMesh.exists_W1p_of_mem_lagrangeSpace), [`exists_W1p0_of_mem_lagrangeSpace`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/Lagrange/Conformity.html#TauCeti.SimplicialMesh.exists_W1p0_of_mem_lagrangeSpace))
- **Global unisolvence**: at positive degree, evaluation at the global nodes is a bijection on the Lagrange space, so its dimension is the number of distinct global nodes. It rests on [unisolvence of the Lagrange element](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/Lagrange/Element.html#Affine.Simplex.isUnisolvent_lagrangeElement) of every degree. ([`isUnisolvent_lagrangeGlobalElement`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/Lagrange/Space.html#TauCeti.SimplicialMesh.isUnisolvent_lagrangeGlobalElement))
- **The Aubin–Nitsche estimate for the Dirichlet problem**: under `H²` regularity of the adjoint problem, it bounds the `L²` error of a Galerkin solution in a general subspace. The factor `h` has not yet been extracted. ([`norm_value_sub_le_of_hasAdjointH2Regularity`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Galerkin/DirichletProblem.html#TauCeti.IsGalerkinSolution.norm_value_sub_le_of_hasAdjointH2Regularity))

### Notable definitions and infrastructure

- **The Sobolev Lagrange submodule** holds the `W^{1,p}` functions whose value is almost everywhere a Lagrange function. It is [linearly equivalent](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/Lagrange/Conformity.html#TauCeti.SimplicialMesh.lagrangeEquivW1p) to the Lagrange space. It is the trial space for the global inverse estimate, the Scott–Zhang range and the Galerkin problems of Layer 6. ([`lagrangeSubmoduleW1p`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/Lagrange/Conformity.html#TauCeti.SimplicialMesh.lagrangeSubmoduleW1p))
- **Polynomial moments on a simplex**: point evaluation on `P_k` is integration against a polynomial for Hausdorff measure in the simplex's dimension, and it extends to a bounded functional on `Lᵖ`. This is the kind of dual-basis tool that face averages are built from. ([`exists_polynomial_moment_functional`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/Lagrange/Moments.html#Affine.Simplex.exists_polynomial_moment_functional))
- **Adjoint `H²` regularity** is a named hypothesis with an explicit constant. It isolates the elliptic regularity that no roadmap yet proves for polyhedral domains. ([`HasAdjointH2Regularity`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Galerkin/DirichletProblem.html#TauCeti.HasAdjointH2Regularity))

### Roadmap coverage

- **Layer 2 is partial.** Diameters, the interior of the closed cell, bounded overlap and neighbouring cells are proved. So are the open cell and the inscribed ball with [star-convexity](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/Cell.html#Affine.Simplex.ball_subset_and_starConvex). Bijectivity of the cell map is not in the record.
- **Layer 3 is partial.** 3.2 is complete. The Ciarlet counting, duality and projection lemmas of 3.1 are not in the record.
- **Layer 4 is partial.** Finite dimension, global unisolvence, the `W^{1,p}` and `W^{1,p}_0` submodules and conformity of the Lagrange space are done. The `W^{1,p}_0` converse via traces and additivity of integrals over cells are missing.
- **Layer 5 is partial.** 5.1 and the named results of 5.3 are done; the [discrete trace inequality](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/InverseEstimate.html#TauCeti.exists_discrete_trace) is among them. Section 5.2, the Scott–Zhang operator, is untouched.
- **Layer 6 is partial.** It has only Aubin–Nitsche in an abstract subspace. Existence and Céa (6.1) are not in the record, and the rates of 6.2 and 6.3 are untouched.
- **Layer 1 is unassessed.**

## The frontier

- **The Scott–Zhang operator (5.2)**: construct the quasi-interpolant from face averages and prove its patch estimates and summed estimates. Bounded overlap, comparable neighbouring diameters, Bramble–Hilbert on cells and polynomial moments against Hausdorff measure are all in place.
- **Existence and Céa for the Dirichlet problem (6.1)**: existence is a finite-dimensional injectivity argument and Céa holds in the gradient seminorm. Neither is in the record, and every Layer 6 rate goes through them.
- **Energy-norm convergence (6.2)**: with nodal interpolation error now available, convergence needs only Céa and density of test functions. The `h^s` rate additionally needs Scott–Zhang.
- **The `L²` rate (6.3)**: feeding Scott–Zhang into the existing Aubin–Nitsche estimate gives `‖u − u_h‖ ≤ C h ‖∇(u − u_h)‖`, and the rate `h^{s+1}` follows from 6.2.
- **Remaining loose ends**: the `W^{1,p}_0` converse needs the trace of PDE §1.6, and additivity over cells and bijectivity of the cell map are still open. Layer 1 (Banach–Nečas–Babuška, Fortin, the Strang lemmas) needs auditing against earlier work.
