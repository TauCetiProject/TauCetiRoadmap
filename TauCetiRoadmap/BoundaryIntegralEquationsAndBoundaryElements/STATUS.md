<!--tauceti-status:v1 {"roadmap":"BoundaryIntegralEquationsAndBoundaryElements","to_sha":"c3634970602cfda496efbee292a0eebe0784534c","ts":"2026-12-15T19:26:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the dual norm, HHalf and its dual, the trace onto the order-1/2 space, the a.e. normal, the conormal derivative and Green's formula","state":"partial"},{"id":"Layer 2","remaining":"Kress's normal estimates, weakly singular surface compactness, jump relations, Gauss's integral, Green's representation, Hölder theory, Calderón","state":"partial"},{"id":"Layer 3","remaining":"exterior and Neumann uniqueness, bijectivity of 1/2 − K and 1/2 − K′, nullspaces at −1/2, the interior Dirichlet and Neumann problems","state":"untouched"},{"id":"Layer 4","remaining":"finite-energy single and double layers on Lipschitz boundaries, the mapping properties between boundary spaces","state":"untouched"},{"id":"Layer 5","remaining":"ellipticity of the single-layer and hypersingular forms, the single-layer isomorphism and its Galerkin method","state":"partial"}],"readme_sha":"9d46f76a4db4612486850295547a4e70035c256e772c33da837671d9127dfb7c","roadmap":"BoundaryIntegralEquationsAndBoundaryElements","to_sha":"c3634970602cfda496efbee292a0eebe0784534c"}-->
# Status: BoundaryIntegralEquationsAndBoundaryElements

This file documents the status of the BoundaryIntegralEquationsAndBoundaryElements roadmap up until `c363497` (2026-12-15T19:26:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The classical layer-potential setup of Layer 2 is in place up to the end of 2.2. On a C² boundary the potentials are harmonic off the boundary and the single layer is continuous everywhere, and C² domains carry a continuous outer unit normal. The analysis that follows from it has not started: weakly singular compactness on surfaces, the jump relations, Green's representation and the integral equations of Layer 3. Layers 1 and 5 have partial support already in the library. Layer 4 has not begun.

### Named results

- **Layer potentials on a C² boundary** — for a continuous density on the compact boundary of a twice continuously differentiable domain in the plane or in space, the single- and double-layer potentials are harmonic off the boundary and the single layer is continuous on the whole space. This is the roadmap's 2.2 headline in the form it states ([`harmonicOnNhd_layerPotentials`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/BoundaryElement/C2Boundary.html#TauCeti.harmonicOnNhd_layerPotentials); Kress, Theorem 6.15).
- **The outer unit normal of a C² domain** — at every boundary point an outer unit normal exists and is unique, and it varies continuously along the boundary ([`IsC2Domain.isOuterUnitNormalAt`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/LipschitzDomain/C2Domain.html#Set.IsC2Domain.isOuterUnitNormalAt); Kress, §2.5).
- **Growth of the surface measure of a Lipschitz boundary** — when the frontier is compact, small balls centred on it carry surface measure at most (L + 1)ᵐ ω rᵐ. This turns the general continuity theorem for the single layer into the boundary statement ([`exists_euclideanHausdorffMeasure_frontier_inter_closedBall_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/LipschitzDomain/SurfaceMeasure/Growth.html#Set.IsLipschitzDomainWith.exists_euclideanHausdorffMeasure_frontier_inter_closedBall_le)).
- **Galerkin methods under a Gårding inequality** — for a coercive operator plus a compact perturbation that is injective, the Galerkin method on approximating trial spaces is eventually quasi-optimal ([`eventually_galerkin_quasiOptimal_of_garding`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Galerkin/Garding.html#ContinuousLinearMap.eventually_galerkin_quasiOptimal_of_garding)). It carries the roadmap's own name for 5.3.

### Notable definitions and infrastructure

- **Potentials and boundary operators** — [`singleLayerPotential`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/BoundaryElement/LayerPotential.html#TauCeti.singleLayerPotential) and [`doubleLayerPotential`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/BoundaryElement/LayerPotential.html#TauCeti.doubleLayerPotential) are defined over any measure and vector field, and now [`adjointDoubleLayer`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/BoundaryElement/LayerPotential.html#TauCeti.adjointDoubleLayer) K′ takes the normal at the target point. [`extendBoundary`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/BoundaryElement/BoundaryDensity.html#TauCeti.extendBoundary) lets continuous densities on the boundary subtype feed into them. Together these are everything 2.4 needs to state the jump relations.
- **Fractional energies on the boundary** — the [boundary energy](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Fractional/Boundary.html#TauCeti.boundaryEnergy) ∫∫ ‖g x − g y‖ᵖ/‖x − y‖^(d−1+sp) against the [surface measure](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Fractional/Boundary.html#TauCeti.boundaryMeasure), and the space [W^{s,p}(∂Ω)](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Fractional/Boundary.html#TauCeti.boundarySobolevSet) of classes of finite energy. At p = 2 they are the Slobodeckij energy and boundary space of 1.1.
- **C² domains** — [`IsC2Domain`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/LipschitzDomain/C2Domain.html#Set.IsC2Domain), given by C² graph charts, is a Lipschitz domain with every positive constant. That is how the Lipschitz surface-growth bound reaches the classical layers.

### Roadmap coverage

- **Layer 2** is partial. Sections 2.1 and 2.2 are done, except Kress's normal estimates (Lemma 6.16). The library's compactness theorem for weakly singular kernels is the Lebesgue-measure version ([`exists_isCompactOperator_of_weaklySingular`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Kernel/WeaklySingular.html#TauCeti.exists_isCompactOperator_of_weaklySingular), Kress 2.29), not the surface version 2.3 asks for. Sections 2.4–2.6 are untouched: the jump relations, Gauss's integral, Green's representation, Hölder continuity, the hypersingular operator and Calderón's identity.
- **Layer 1** is partial. Only the energy and the space of finite energy from 1.1 exist. The dual norm, the trace space `HHalf` and its dual, the surjectivity of the trace, the a.e. normal, the conormal derivative and Green's formula do not.
- **Layer 5** is partial. Section 5.3 is done, but the ellipticity of 5.1 and the single-layer Galerkin method of 5.2 are not.
- **Layers 3 and 4** are untouched. The interior Dirichlet uniqueness that 3.1 takes from the library is there, but exterior uniqueness exists only for the unit sphere.

## The frontier

- **Kress's normal estimates (2.1)** — |⟨ν(x), x − y⟩| ≤ L|x − y|² and |ν(x) − ν(y)| ≤ L|x − y| on a bounded C² boundary. These follow from the chart formula for the normal, which already exists.
- **Weakly singular surface kernels (2.3)** — compactness on continuous boundary functions for kernels bounded by M|x − y|^(α − d). The route is to adapt the Lebesgue version to the surface measure using the new ball-growth bound.
- **The surface estimate (2.5)** — integrate the ball-growth bound into ∫_{|x−y|<r} |x − y|^(α−d) dσ(y) ≤ C r^α, including for x off the boundary. Both 2.3 and 2.4 consume this.
- **Jump relations, Gauss's integral and K, K′ (2.4)** — every operator is now defined. These need 2.1 and 2.3, and they are the gate to Layer 3.
- **The trace space of order one half (1.2–1.3)** — `HHalf` as the orthogonal complement of the trace kernel, its dual, and the identification of the trace's range with the p = 2 boundary Sobolev space that already exists. This work does not depend on Layers 2–3.
