<!--tauceti-status:v1 {"roadmap":"GalerkinMethodsAndLagrangeFiniteElements","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"the Scott-Zhang approximation estimates summed over cells and its patch stability bound","state":"partial"},{"id":"Layer 6","remaining":"the h^s energy-norm rate, Aubin-Nitsche with the factor h, and the L2 rate","state":"partial"}],"readme_sha":"31ad6194d547067bd44b122f18f973a0fd112318bdef7c371aa07d89be099358","roadmap":"GalerkinMethodsAndLagrangeFiniteElements","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: GalerkinMethodsAndLagrangeFiniteElements

This file documents the status of the GalerkinMethodsAndLagrangeFiniteElements roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The abstract Galerkin theory, the geometry of cells and meshes, Ciarlet and Lagrange elements, and the Lagrange spaces with their conformity are done. The Lagrange method for the Dirichlet problem is proved to converge. What remains is quantitative. The Scott–Zhang operator and the stability of its degrees of freedom exist, but its approximation estimates do not, so no convergence rate has been proved in either the energy norm or `L²`.

### Named results

- **Convergence of the Lagrange finite element method** — for a uniformly elliptic operator in pure divergence form, conforming Galerkin solutions of positive degree on shape-regular meshes converge to the weak Dirichlet solution in the gradient `L²` norm as the mesh size tends to zero. ([`tendsto_galerkin`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/Lagrange/DirichletConvergence.html#TauCeti.tendsto_galerkin))
- **The Banach–Nečas–Babuška theorem** — a bounded form from a Banach space to the dual of a reflexive space is bijective exactly when it satisfies the inf-sup condition and separates test functions. It anchors the discrete inf-sup theory, Fortin's criterion and its converse. ([`bijective_iff_infSup`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Galerkin/WellPosedness.html#ContinuousLinearMap.bijective_iff_infSup))
- **Céa's lemma for the Dirichlet problem** — in the gradient seminorm, the Galerkin error is at most `Λ/λ` times the error of any element of the trial space, and the Galerkin solution exists and is unique in every finite-dimensional subspace of `H¹₀`. ([`norm_gradient_sub_le_div_mul_norm_gradient_sub`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Galerkin/DirichletProblem.html#TauCeti.norm_gradient_sub_le_div_mul_norm_gradient_sub))
- **The Xu–Zikatanov bound** — on an inner product trial space, the quasi-optimality constant improves from Babuška's `1 + ‖A‖/α` to `‖A‖/α`. ([`norm_sub_le_of_infSup_of_hilbert`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Galerkin/XuZikatanov.html#ContinuousLinearMap.norm_sub_le_of_infSup_of_hilbert))
- **Lagrange interpolation error** — on shape-regular cells, the interpolation error in a `W^{m,p}` seminorm is bounded by `h_K^{r−m}` times the `W^{r,p}` seminorm, with one constant across a mesh. ([`exists_lagrangeInterpolation_error_le`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/Lagrange/Interpolation.html#TauCeti.exists_lagrangeInterpolation_error_le))

### Notable definitions and infrastructure

- **The Scott–Zhang projection** — a continuous linear projection from `W^{1,p}` of the mesh domain onto the conforming Lagrange subspace, at positive degree and finite exponent. It is assembled from nodal moment functionals, whose values are now bounded by scaled norms on shape-regular cells ([stability of the degrees of freedom](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/Lagrange/WeightBound.html#TauCeti.SimplicialMesh.exists_abs_le_of_isScottZhangNodeFunctional)). Its estimates would feed every rate in Layer 6. ([`exists_scottZhangProjection`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/Lagrange/ScottZhang.html#TauCeti.SimplicialMesh.exists_scottZhangProjection))
- **Boundary facets and zero boundary values** — the frontier of a mesh region is the union of the facets that belong to only one cell. With the facet trace, this characterises the zero-boundary Lagrange functions as those vanishing on the frontier. ([`frontier_domain_eq_iUnion`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/BoundaryFacet.html#TauCeti.SimplicialMesh.frontier_domain_eq_iUnion), [`coe_lagrangeEquivW1p_mem_w1p0Submodule_iff`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/Lagrange/BoundaryValues.html#TauCeti.SimplicialMesh.coe_lagrangeEquivW1p_mem_w1p0Submodule_iff))
- **The Sobolev Lagrange submodules** — the `W^{1,p}` and `W^{1,p}_0` functions whose value is a Lagrange function. They are the trial spaces of every Galerkin statement in Layer 6. ([`lagrangeSubmoduleW1p0`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/Lagrange/Conformity.html#TauCeti.SimplicialMesh.lagrangeSubmoduleW1p0))

### Roadmap coverage

- **Layers 1 to 4 are done.** Layer 1 has well-posedness, discrete inf-sup, Fortin and its converse, Céa, Babuška, Xu–Zikatanov, both Strang lemmas and abstract Aubin–Nitsche. Layer 2 has cells, meshes, shape regularity, bounded overlap and comparable neighbours. Layer 3 has Ciarlet elements and Lagrange unisolvence. Layer 4 now includes the [`W^{1,p}_0` converse](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/Lagrange/BoundaryValues.html#TauCeti.SimplicialMesh.eqOn_zero_frontier_of_mem_w1p0Submodule), alongside finite dimension, global unisolvence, conformity and additivity over cells.
- **Layer 5 is partial.** Nodal interpolation (5.1) and the inverse and discrete trace estimates (5.3) are done. For 5.2, the projection and the stability of its nodal functionals exist. The summed `h_K`-weighted approximation estimates and the patch stability bound `‖Iu‖_{W^{1,p}(K)} ≤ C‖u‖_{W^{1,p}(S_K)}` do not.
- **Layer 6 is partial.** The discrete problem, Céa (6.1) and convergence without a rate (6.2) are done. The `h^s` energy rate, Aubin–Nitsche with an explicit factor `h`, and the `L²` rate are not. Only the [subspace form of Aubin–Nitsche](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Galerkin/DirichletProblem.html#TauCeti.IsGalerkinSolution.norm_value_sub_le_of_hasAdjointH2Regularity) under adjoint `H²` regularity exists.

## The frontier

- **Scott–Zhang approximation estimates (5.2)**: prove the `‖u − Iu‖` and `‖∇(u − Iu)‖` bounds summed over cells with powers of `h_K`. The nodal-functional stability, bounded overlap, comparable neighbouring diameters and Bramble–Hilbert on cells are in place, so what is missing is the local patch estimate and its summation.
- **Scott–Zhang patch stability (5.2)**: the bound of `Iu` on a cell by `u` on its patch. The README notes that it needs a restriction to a union of cells, which is not an open cell.
- **The energy-norm rate (6.2)**: `‖∇(u − u_h)‖ ≤ C h^s |w|_{s+1,2}` is Céa, which is proved, combined with the Scott–Zhang estimate at `p = 2`. It waits only on the first item.
- **Aubin–Nitsche with the factor `h` and the `L²` rate (6.3)**: apply the Scott–Zhang estimate to the dual solution in the existing subspace Aubin–Nitsche bound, then use the 6.2 rate.
