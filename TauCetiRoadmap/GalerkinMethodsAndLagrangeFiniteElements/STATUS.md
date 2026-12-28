<!--tauceti-status:v1 {"roadmap":"GalerkinMethodsAndLagrangeFiniteElements","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac","ts":"2026-12-26T16:54:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"the h^s energy-norm rate, Aubin-Nitsche with the factor h, and the L2 rate","state":"partial"}],"readme_sha":"31ad6194d547067bd44b122f18f973a0fd112318bdef7c371aa07d89be099358","roadmap":"GalerkinMethodsAndLagrangeFiniteElements","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac"}-->
# Status: GalerkinMethodsAndLagrangeFiniteElements

This file documents the status of the GalerkinMethodsAndLagrangeFiniteElements roadmap up until `7e5df54` (2026-12-26T16:54:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 to 5 are done. That covers the abstract Galerkin theory, cells and meshes, Ciarlet and Lagrange elements, the Lagrange spaces with their conformity, and interpolation, including the Scott–Zhang operator with its estimates. The Lagrange method for the Dirichlet problem is proved to converge, but no convergence rate has been stated, in either the energy norm or `L²`.

### Named results

- **Convergence of the Lagrange finite element method** — for a uniformly elliptic operator in pure divergence form, conforming Galerkin solutions of positive degree on shape-regular meshes converge to the weak Dirichlet solution in the gradient `L²` norm as the mesh size tends to zero. ([`tendsto_galerkin`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/Lagrange/DirichletConvergence.html#TauCeti.tendsto_galerkin))
- **Scott–Zhang interpolation** — on shape-regular meshes with connected stars, a bounded projection of `W^{1,p}` onto the Lagrange space preserves `W^{1,p}_0`. For every `s ≤ k` it satisfies the summed estimates `∑_K ‖u − Iu‖^p ≲ ∑_K (h_K^{s+1}|u|_{s+1,p,K})^p` and `∑_K ‖∇(u − Iu)‖^p ≲ ∑_K (h_K^s|u|_{s+1,p,K})^p` without any continuity of `u`. ([`exists_scottZhang`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/Lagrange/ScottZhang/Approximation.html#TauCeti.SimplicialMesh.exists_scottZhang))
- **The Banach–Nečas–Babuška theorem** — a bounded form from a Banach space to the dual of a reflexive space is bijective exactly when it satisfies the inf-sup condition and separates test functions. ([`bijective_iff_infSup`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Galerkin/WellPosedness.html#ContinuousLinearMap.bijective_iff_infSup))
- **Céa's lemma for the Dirichlet problem** — in the gradient seminorm, the Galerkin error is at most `Λ/λ` times the error of any element of the trial space. ([`norm_gradient_sub_le_div_mul_norm_gradient_sub`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Galerkin/DirichletProblem.html#TauCeti.norm_gradient_sub_le_div_mul_norm_gradient_sub))
- **Lagrange interpolation error** — on shape-regular cells, the nodal interpolation error in a `W^{m,p}` seminorm is bounded by `h_K^{r−m}` times the `W^{r,p}` seminorm, with one constant across a mesh. ([`exists_lagrangeInterpolation_error_le`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/Lagrange/Interpolation.html#TauCeti.exists_lagrangeInterpolation_error_le))

### Notable definitions and infrastructure

- **From cell sums to powers of the mesh size** — sums of `h_K`-weighted cell seminorms are bounded by the global seminorm times a power of the mesh size, and summed local bounds become global `Lᵖ` estimates. Together with the Scott–Zhang estimates, this is the step that turns cellwise bounds into the `h^s` rates of Layer 6. ([`sum_cellDiam_pow_mul_seminorm_rpow_le`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/SobolevSeminorm.html#TauCeti.SimplicialMesh.sum_cellDiam_pow_mul_seminorm_rpow_le), [`norm_le_mul_meshSize_pow_of_sum_le`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/SobolevSeminorm.html#TauCeti.SimplicialMesh.norm_le_mul_meshSize_pow_of_sum_le))
- **Green's formula on a simplicial mesh** — it integrates a cellwise `C¹` vector field against a `W^{1,p}_0` function and produces normal jumps across facets. With the absence of jumps of Sobolev traces across interior facets, it is the tool that nonconforming and mixed methods will need. ([`sum_setIntegral_trace_fderiv_mul_eq_sub`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/Green.html#TauCeti.SimplicialMesh.sum_setIntegral_trace_fderiv_mul_eq_sub))
- **Boundary facets and zero boundary values** — the frontier of a mesh region is the union of the facets that belong to only one cell. With the facet trace, this characterises the zero-boundary Lagrange functions as those vanishing on the frontier. ([`coe_lagrangeEquivW1p_mem_w1p0Submodule_iff`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/Lagrange/BoundaryValues.html#TauCeti.SimplicialMesh.coe_lagrangeEquivW1p_mem_w1p0Submodule_iff))

### Roadmap coverage

- **Layers 1 to 5 are done.** Layer 1 has well-posedness, discrete inf-sup, Fortin and its converse, Céa, Babuška, Xu–Zikatanov, both Strang lemmas and abstract Aubin–Nitsche. Layers 2 to 4 have meshes with shape regularity and bounded overlap, Ciarlet elements, Lagrange unisolvence, and the Lagrange spaces with conformity and the `W^{1,p}_0` characterisation. Layer 5 has nodal interpolation, the inverse and discrete trace estimates, and now all of 5.2. That includes the summed Scott–Zhang estimates, [cellwise patch stability](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/Lagrange/ScottZhang/Stability.html#TauCeti.SimplicialMesh.exists_norm_value_add_mul_norm_gradient_le_of_hasConnectedStars) and the [`W^{1,∞}` bounds](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/Lagrange/ScottZhang/Infinity.html#TauCeti.SimplicialMesh.exists_scottZhang_top). Patch stability is stated in scaled form, with `‖u‖_{W^{1,p}(S_K)}` written as a sum over the cells meeting `K`.
- **Layer 6 is partial.** The discrete problem, Céa (6.1) and convergence without a rate (6.2) are done. The `h^s` energy rate, Aubin–Nitsche with an explicit factor `h`, and the `L²` rate are not. What exists for 6.3 is the [subspace form of Aubin–Nitsche](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Galerkin/DirichletProblem.html#TauCeti.IsGalerkinSolution.norm_value_sub_le_of_hasAdjointH2Regularity) under adjoint `H²` regularity.

## The frontier

- **The energy-norm rate (6.2)**: prove `‖∇(u − u_h)‖ ≤ C h^s |w|_{s+1,2}`. Céa, the Scott–Zhang estimates at `p = 2` and the conversion from cell sums to mesh-size powers are all in place, so what remains is assembling them.
- **Aubin–Nitsche with the factor `h` (6.3)**: put the Scott–Zhang estimate for the dual solution into the existing subspace Aubin–Nitsche bound to get `‖u − u_h‖_{L²} ≤ C h ‖∇(u − u_h)‖`. Adjoint `H²` regularity stays a hypothesis, as the roadmap intends.
- **The `L²` rate (6.3)**: `‖u − u_h‖_{L²} ≤ C h^{s+1} |w|_{s+1,2}` follows from the two items above.
