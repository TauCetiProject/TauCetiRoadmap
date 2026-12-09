<!--tauceti-status:v1 {"roadmap":"BoundaryIntegralEquationsAndBoundaryElements","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871","ts":"2026-12-06T19:17:05Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Slobodeckij energies, the trace space HHalf and its dual, the trace onto the order-1/2 space, the normal and Green's formula","state":"untouched"},{"id":"Layer 2","remaining":"C2 domains and the normal, adjoint double layer, single-layer continuity, weakly singular compactness, jump relations, Gauss's integral","state":"partial"},{"id":"Layer 3","remaining":"uniqueness, bijectivity of 1/2 − K and 1/2 − K′, nullspaces at −1/2, the interior Dirichlet and Neumann problems","state":"untouched"},{"id":"Layer 4","remaining":"finite-energy single and double layers on Lipschitz boundaries, the mapping properties between boundary spaces","state":"untouched"},{"id":"Layer 5","remaining":"ellipticity of the single-layer and hypersingular forms, the single-layer Galerkin method, the Gårding case","state":"untouched"}],"readme_sha":"235f38b0875c89df64c03e5919d6c5ba3a60d0fb000fa44850a5d8ecde6a12e3","roadmap":"BoundaryIntegralEquationsAndBoundaryElements","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871"}-->
# Status: BoundaryIntegralEquationsAndBoundaryElements

This file documents the status of the BoundaryIntegralEquationsAndBoundaryElements roadmap up until `c1b405a` (2026-12-06T19:17:05Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the opening of Layer 2 exists so far. The fundamental solution and the single- and double-layer potentials are defined, and each is proved harmonic off the boundary. Twice continuously differentiable domains, the jump relations, the integral equations of Layer 3, the boundary spaces of Layer 1 and the variational theory of Layers 4–5 have not begun.

### Named results

- **Harmonicity of the fundamental solution** — [the fundamental solution](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/FundamentalSolution/InnerProductSpace/Basic.html#TauCeti.harmonicOnNhd_laplaceFundamentalSolution), −(2π)⁻¹ log |z| in the plane and (4π|z|)⁻¹ in space, is harmonic on the punctured space (Kress, Theorem 6.2). It is also identified with the library's [planar](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/FundamentalSolution/InnerProductSpace/Basic.html#TauCeti.laplaceFundamentalSolution_eq_planarNewtonianKernel) and [spatial](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/FundamentalSolution/InnerProductSpace/Basic.html#TauCeti.laplaceFundamentalSolution_eq_newtonianKernel_three) Newtonian kernels.
- **Layer potentials are harmonic off the boundary** — for a measure carried by a compact set and an integrable density, the [single-layer potential](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/BoundaryElement/LayerPotential.html#TauCeti.harmonicOnNhd_singleLayerPotential) is harmonic off the carrier in the plane and in space. The [double-layer potential](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/BoundaryElement/LayerPotential.html#TauCeti.harmonicOnNhd_doubleLayerPotential) is harmonic off the carrier in every dimension. This is the harmonicity half of the roadmap's `harmonicOnNhd_layerPotentials` (Kress, remark after Definition 6.14).
- **The double-layer kernel as a normal derivative** — [the double-layer kernel](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/BoundaryElement/LayerPotential.html#TauCeti.doubleLayerKernel_eq_fderiv) is the derivative of the fundamental solution at the source point in the direction ν(y). It also has [the explicit form](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/BoundaryElement/LayerPotential.html#TauCeti.doubleLayerKernel_eq_inner_div) ⟨ν(y), x − y⟩/(ω|x − y|^m), where ω is 2π in the plane and 4π in space.

### Notable definitions and infrastructure

- **The fundamental solution** — [`laplaceFundamentalSolution`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/FundamentalSolution/InnerProductSpace/Basic.html#TauCeti.laplaceFundamentalSolution) plays the role the README gives to `laplaceKernel`. It is defined on any real inner product space and is radial and symmetric, with its derivative computed off the origin.
- **The single and double layers** — [`singleLayerPotential`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/BoundaryElement/LayerPotential.html#TauCeti.singleLayerPotential) and [`doubleLayerPotential`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/BoundaryElement/LayerPotential.html#TauCeti.doubleLayerPotential) take an arbitrary measure σ and vector field ν. Once the surface measure and outer normal exist, they can be specialised without being redefined.
- **Potentials of harmonic kernels** — [a general lemma](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Laplacian/ParametricIntegral.html#TauCeti.harmonicOnNhd_integral_comp_sub_mul) says that integrating a kernel harmonic off the origin against a measure carried by a compact set gives a function harmonic off that set. Both harmonicity results above come from it, and any later kernel can reuse it.

### Roadmap coverage

Layer 2 is partial. In 2.2, harmonicity of the fundamental solution, the two potential definitions and their harmonicity off the boundary have landed. Still missing in 2.2 are the adjoint double-layer operator and the continuity of the single layer on the whole space. Sections 2.1 (twice continuously differentiable domains, the outer unit normal, Kress's normal estimates), 2.3 (compactness of weakly singular kernels) and 2.4 (jump relations, Gauss's integral, K and K′) are untouched. Layers 1, 3, 4 and 5 are untouched.

## The frontier

- **Finish 2.2** — define `adjointDoubleLayer`, with the normal taken at the target point, and prove that the single-layer potential of a continuous density is continuous on the whole space (Kress, Theorem 6.15).
- **Twice continuously differentiable domains (2.1)** — define `IsC2Domain` and the pointwise `outerUnitNormal`, and prove existence, uniqueness and continuity of the normal together with Kress's estimates. The potentials can then be specialised to the surface measure and the outer normal.
- **Weakly singular kernels (2.3)** — compactness of integral operators whose kernel is bounded by M|x − y|^(α − d) on the boundary. This needs the surface-measure estimate from the charts and the cut-off argument of SecondKindIntegralEquations §1.3.
- **Jump relations and Gauss's integral (2.4)** — these need 2.1–2.3. They are the gate to the integral equations of Layer 3.
- **The trace space of order one half (Layer 1)** — independent of Layers 2–3. It can start now from the library's trace and its kernel, by defining `HHalf`, its dual and the Slobodeckij energies.
