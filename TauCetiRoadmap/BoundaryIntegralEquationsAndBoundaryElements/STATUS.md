<!--tauceti-status:v1 {"roadmap":"BoundaryIntegralEquationsAndBoundaryElements","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the dual norm, HHalf and its dual, the range of the trace, the a.e. normal, the conormal derivative and Green's formula","state":"partial"},{"id":"Layer 2","remaining":"jump relations, Gauss's integral, compactness and adjointness of K and K′, Green's representation, uniform jumps, Hölder theory, Calderón's identity","state":"partial"},{"id":"Layer 3","remaining":"interior and exterior Neumann uniqueness, bijectivity of 1/2 − K and 1/2 − K′, nullspaces at −1/2, the interior Dirichlet and Neumann problems","state":"partial"},{"id":"Layer 4","remaining":"finite-energy single and double layers on Lipschitz boundaries, the mapping properties between boundary spaces","state":"untouched"},{"id":"Layer 5","remaining":"ellipticity of the single-layer and hypersingular forms, the single-layer isomorphism and its Galerkin method","state":"partial"}],"readme_sha":"9d46f76a4db4612486850295547a4e70035c256e772c33da837671d9127dfb7c","roadmap":"BoundaryIntegralEquationsAndBoundaryElements","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: BoundaryIntegralEquationsAndBoundaryElements

This file documents the status of the BoundaryIntegralEquationsAndBoundaryElements roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The classical theory of Layer 2 is in place through 2.3. On a C² boundary the layer potentials are harmonic off the boundary, the single layer is continuous, the normal satisfies Kress's estimates, and weakly singular operators are compact. The surface estimate of 2.5 also holds. The jump relations, Green's representation and the Hölder theory are not begun. Layer 3 has its Dirichlet uniqueness theorems and nothing more. Layers 1 and 5 are partial, and Layer 4 has not begun.

### Named results

- **Layer potentials on a C² boundary** — for a continuous density on the compact boundary of a C² domain in the plane or in space, the single- and double-layer potentials are harmonic off the boundary, and the single layer is continuous everywhere ([`harmonicOnNhd_layerPotentials`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/BoundaryElement/C2Boundary.html#TauCeti.harmonicOnNhd_layerPotentials); Kress, Theorem 6.15).
- **Kress's normal estimates** — on a C² domain with bounded frontier, |⟨ν(x), x − y⟩| ≤ L|x − y|² and |ν(x) − ν(y)| ≤ L|x − y| for boundary points x and y ([`exists_abs_inner_outerUnitNormal_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/LipschitzDomain/C2Domain/NormalEstimate.html#Set.IsC2Domain.exists_abs_inner_outerUnitNormal_le); Kress, Lemma 6.16).
- **Compactness of weakly singular surface operators** — a kernel continuous off the diagonal and bounded by M|x − y|^(α − d) defines a compact operator on the continuous functions of a C² boundary ([`exists_isKernelOperator_isCompactOperator_of_weaklySingular`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/BoundaryElement/WeaklySingular.html#TauCeti.exists_isKernelOperator_isCompactOperator_of_weaklySingular); Kress, Theorem 2.30). It holds [on any compact Lipschitz boundary](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/BoundaryElement/WeaklySingular.html#Set.IsLipschitzDomainWith.exists_isKernelOperator_isCompactOperator_of_weaklySingular).
- **Uniqueness for the exterior Dirichlet problem** — two functions harmonic outside the closure of an open set and equal on its boundary agree if their difference tends to 0 at infinity, or, in the plane, if it is bounded. No regularity of the boundary is needed ([`eqOn_compl_of_harmonicOnNhd_of_eqOn_frontier_of_tendsto`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Harmonic/Exterior/Uniqueness.html#TauCeti.eqOn_compl_of_harmonicOnNhd_of_eqOn_frontier_of_tendsto); Kress, Theorem 6.12).
- **Galerkin methods under a Gårding inequality** — for a coercive operator plus an injective compact perturbation, the Galerkin method on approximating trial spaces is eventually quasi-optimal ([`eventually_galerkin_quasiOptimal_of_garding`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Galerkin/Garding.html#ContinuousLinearMap.eventually_galerkin_quasiOptimal_of_garding)). This is the roadmap's 5.3.

### Notable definitions and infrastructure

- **C² domains and their normal.** A [C² domain](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/LipschitzDomain/C2Domain/Basic.html#Set.IsC2Domain) is given by C² graph charts and has at every boundary point a [unique, continuous outer unit normal](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/LipschitzDomain/C2Domain/Basic.html#Set.IsC2Domain.isOuterUnitNormalAt), which the double layer uses.
- **Potentials, boundary operators and the surface measure.** The [single-layer](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/BoundaryElement/LayerPotential.html#TauCeti.singleLayerPotential) and [double-layer](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/BoundaryElement/LayerPotential.html#TauCeti.doubleLayerPotential) potentials and the [adjoint double-layer operator](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/BoundaryElement/LayerPotential.html#TauCeti.adjointDoubleLayer) K′ are defined against the [surface measure on the boundary subtype](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Fractional/Boundary.html#TauCeti.surfaceMeasure). The [surface estimate](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/BoundaryElement/WeaklySingular.html#TauCeti.lintegral_rpow_le_of_isC2Domain), ∫_{|x−y|<r} |x − y|^(α−d) dσ(y) ≤ C r^α for every ambient point x, feeds the jump relations and the Hölder bounds.
- **Fractional energies on the boundary.** The [boundary energy](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Fractional/Boundary.html#TauCeti.boundaryEnergy) against the surface measure and the space [W^{s,p}(∂Ω)](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Fractional/Boundary.html#TauCeti.boundarySobolevSet) of classes of finite energy are defined; at p = 2 they are the objects of 1.1.

### Roadmap coverage

- **Layer 2** is partial. Sections 2.1, 2.2 and 2.3 are done, and so is the surface estimate of 2.5. Missing are 2.4 (the jump relations, Gauss's integral, compactness and adjointness of K and K′), Green's representation and the uniform jumps of 2.5, and all of 2.6.
- **Layer 3** is partial. Dirichlet uniqueness of 3.1 holds inside and outside; Neumann uniqueness, 3.2 and 3.3 are missing.
- **Layer 1** is partial. Only the energy and space of 1.1 exist; the dual norm and 1.2–1.4 do not.
- **Layer 5** is partial. Section 5.3 is done, but the ellipticity of 5.1 and the single-layer Galerkin method of 5.2 are not.
- **Layer 4** is untouched.

## The frontier

- **Jump relations, Gauss's integral and K, K′ (2.4)** — the operators and the inputs from 2.1 and 2.3 now exist. Compactness of K and K′ should follow from the compactness theorem once the normal estimates show their kernels are weakly singular. This is the gate to 3.2.
- **Neumann uniqueness (3.1)** — interior and exterior, with the normal derivative as a uniform limit along the normal. With Dirichlet uniqueness they give the bijectivity of 1/2 − K in 3.2.
- **Green's representation and uniform jumps (2.5)** — these need 2.4 and the divergence theorem of GeometricMeasureTheory §6.2 on the parallel surfaces x − hν(x).
- **The trace space of order one half (1.2–1.3)** — `HHalf`, its dual, and the trace's range as the p = 2 boundary Sobolev space. Independent of Layers 2–3; Layers 4 and 5.1–5.2 wait on it.
- **The normal almost everywhere on a Lipschitz domain (1.4)** — the normal is identified in a C¹ chart; what remains is the pointwise version where a Lipschitz graph is merely differentiable, a set of full measure by Rademacher's theorem.
