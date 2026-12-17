<!--tauceti-status:v1 {"roadmap":"GalerkinMethodsAndLagrangeFiniteElements","to_sha":"8e79718bb615237855c8662226bfb51ab981f149","ts":"2026-12-14T18:33:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the W1p0 converse: a Lagrange function whose Sobolev version lies in W1p0 vanishes on the frontier","state":"partial"},{"id":"Layer 5","remaining":"the Scott-Zhang approximation estimates summed over cells and its patch stability bound","state":"partial"},{"id":"Layer 6","remaining":"the h^s energy-norm rate, Aubin-Nitsche with the factor h, and the L2 rate","state":"partial"}],"readme_sha":"31ad6194d547067bd44b122f18f973a0fd112318bdef7c371aa07d89be099358","roadmap":"GalerkinMethodsAndLagrangeFiniteElements","to_sha":"8e79718bb615237855c8662226bfb51ab981f149"}-->
# Status: GalerkinMethodsAndLagrangeFiniteElements

This file documents the status of the GalerkinMethodsAndLagrangeFiniteElements roadmap up until `8e79718` (2026-12-14T18:33:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The abstract Galerkin theory, the geometry of cells and meshes, and Ciarlet and Lagrange elements are done, and the Lagrange method for the Dirichlet problem is proved to converge. The open work is quantitative. The Scott–Zhang projection exists, but its error estimates do not, so the energy-norm rate, the `h`-factor in Aubin–Nitsche and the `L²` rate have not begun.

### Named results

- **Convergence of the Lagrange finite element method** — for a uniformly elliptic operator in pure divergence form, conforming Galerkin solutions of positive degree on shape-regular meshes converge to the weak Dirichlet solution in the gradient `L²` norm as the mesh size tends to zero. ([`tendsto_galerkin`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/Lagrange/DirichletConvergence.html#TauCeti.tendsto_galerkin))
- **Céa's lemma for the Dirichlet problem** — in the gradient seminorm, the Galerkin error is at most `Λ/λ` times the error of any element of the trial space. Existence and uniqueness of the Galerkin solution in a finite-dimensional subspace of `H¹₀` comes with it. ([`norm_gradient_sub_le_div_mul_norm_gradient_sub`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Galerkin/DirichletProblem.html#TauCeti.norm_gradient_sub_le_div_mul_norm_gradient_sub), [`existsUnique_isGalerkinSolution`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Galerkin/DirichletProblem.html#TauCeti.existsUnique_isGalerkinSolution))
- **The Banach–Nečas–Babuška theorem** — a bounded form from a Banach space to the dual of a reflexive space is bijective exactly when it satisfies the inf-sup condition and separates test functions. It anchors the discrete inf-sup theory, Fortin's criterion and its converse. ([`bijective_iff_infSup`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Galerkin/WellPosedness.html#ContinuousLinearMap.bijective_iff_infSup))
- **The Xu–Zikatanov bound** — on an inner product trial space, the quasi-optimality constant improves from Babuška's `1 + ‖A‖/α` to `‖A‖/α`. ([`norm_sub_le_of_infSup_of_hilbert`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Galerkin/XuZikatanov.html#ContinuousLinearMap.norm_sub_le_of_infSup_of_hilbert))
- **Lagrange interpolation error** — on shape-regular cells, the interpolation error in a `W^{m,p}` seminorm is bounded by `h_K^{r−m}` times the `W^{r,p}` seminorm, with one constant across a mesh. ([`exists_lagrangeInterpolation_error_le`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/Lagrange/Interpolation.html#TauCeti.exists_lagrangeInterpolation_error_le))

### Notable definitions and infrastructure

- **The Scott–Zhang projection** — a continuous linear projection from `W^{1,p}` of the mesh domain onto the conforming Lagrange subspace, at positive degree and finite exponent. It is built from nodal moment functionals that are local to the cells around each node. Its estimates would feed every rate in Layer 6. ([`exists_scottZhangProjection`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/Lagrange/ScottZhang.html#TauCeti.SimplicialMesh.exists_scottZhangProjection))
- **The facet trace** — the interior of a full-dimensional simplex is a Lipschitz domain, so Sobolev functions on a cell have traces on each closed facet. These traces vanish on boundary facets for `W^{1,p}_0` functions and obey a scaled bound on shape-regular cells. ([`facetTrace`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/LipschitzDomain/Trace/Simplex.html#Affine.Simplex.facetTrace), [`exists_norm_facetTrace_le`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/TraceEstimate.html#TauCeti.exists_norm_facetTrace_le))
- **The Sobolev Lagrange submodules** — the `W^{1,p}` and `W^{1,p}_0` functions whose value is a Lagrange function. They are the trial spaces of every Galerkin statement in Layer 6. ([`lagrangeSubmoduleW1p0`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/Lagrange/Conformity.html#TauCeti.SimplicialMesh.lagrangeSubmoduleW1p0))

### Roadmap coverage

- **Layers 1, 2 and 3 are done.** Layer 1 covers well-posedness, the discrete inf-sup condition, Fortin's criterion and its converse, Céa, Babuška and Xu–Zikatanov, both Strang lemmas with the energy form, and the abstract Aubin–Nitsche lemma. Layer 2 now includes [bijectivity of the cell map](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/Cell.html#Affine.Simplex.cellMap_bijective), and Layer 3 the [Ciarlet counting criterion](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/CiarletElement.html#TauCeti.CiarletElement.isUnisolvent_iff) with duality and projection.
- **Layer 4 is partial.** Finite dimension, global unisolvence, conformity and [additivity over cells](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/Mesh.html#TauCeti.SimplicialMesh.lintegral_domain_eq_sum) are proved. Only the converse is missing: that a Lagrange function in `W^{1,p}_0` vanishes on the frontier is not stated.
- **Layer 5 is partial.** 5.1 and 5.3 are done. For 5.2, the projection exists, but the summed approximation estimates and the patch stability bound are not in the index.
- **Layer 6 is partial.** 6.1 and convergence in 6.2 are done. The `h^s` energy rate, Aubin–Nitsche with an explicit factor `h`, and the `L²` rate are not. Only the [subspace form of Aubin–Nitsche](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Galerkin/DirichletProblem.html#TauCeti.IsGalerkinSolution.norm_value_sub_le_of_hasAdjointH2Regularity) exists.

## The frontier

- **Scott–Zhang estimates (5.2)**: prove `‖u − Iu‖` and `‖∇(u − Iu)‖` bounds summed over cells with powers of `h_K`, and the patch stability bound. Bounded overlap, comparable neighbouring diameters, Bramble–Hilbert on cells and the projection itself are in place.
- **The energy-norm rate (6.2)**: `‖∇(u − u_h)‖ ≤ C h^s |w|_{s+1,2}` is Céa, which is proved, combined with the Scott–Zhang estimate at `p = 2`. It waits only on the previous item.
- **Aubin–Nitsche with the factor `h` and the `L²` rate (6.3)**: feed the Scott–Zhang estimate for the dual solution into the existing subspace Aubin–Nitsche bound, then apply the 6.2 rate.
- **The `W^{1,p}_0` converse (4.2)**: the ingredients are present. The facet trace vanishes on boundary facets, the frontier is covered by boundary facets, and Lagrange functions are determined on the frontier by their frontier nodes. The statement itself remains to be assembled.
