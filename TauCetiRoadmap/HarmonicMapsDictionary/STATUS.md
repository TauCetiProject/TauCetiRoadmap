<!--tauceti-status:v1 {"roadmap":"HarmonicMapsDictionary","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20","ts":"2026-12-29T21:58:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"energy density and energy of maps, Korevaar–Schoen energies and their normalisation, equivariant energy","state":"untouched"},{"id":"Layer 2","remaining":"tension field and first variation (2.1–2.2), harmonic maps into Hadamard spaces and ℝ-trees (2.3); 2.4 is done","state":"partial"},{"id":"Layer 3","remaining":"Hopf differential, area identity J f = √(e² − 4|φ|²), area-minimizing and minimal maps","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"e66851672b9c9ae440e095e4167f5f1a37de79ba996929cc64353d6786a272be","roadmap":"HarmonicMapsDictionary","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
# Status: HarmonicMapsDictionary

This file documents the status of the HarmonicMapsDictionary roadmap up until `e2c8ac2` (2026-12-29T21:58:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** One target is proved: the four-point theorem of §2.4, which says that geodesic four-point spaces are CAT(0). That leaves Layer 2 partial. The roadmap's own vocabulary has not begun: the energies of Layer 1, the tension field and harmonic maps, the Hopf differential and area, second variation, free boundary, heat flow, and two-valued forms. None of the headline definitions in the acceptance file appears in the library yet, including the energy density, the Korevaar–Schoen approximate density, the tension field, the Hopf differential and regular points.

### Named results

- **Four-point spaces are CAT(0)**: a geodesic pseudometric space in which every four points satisfy Gromov's four-point condition is CAT(0) ([`FourPointCondition.isCATZeroSpace`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CATZero/FourPoint.html#TauCeti.FourPointCondition.isCATZeroSpace)). This is the README's §2.4 target. §2.3 needs it to treat complete ℝ-trees as Hadamard spaces.

### Notable definitions and infrastructure

- **Segment geometry under the four-point condition.** In a four-point space, the distances from a point to the two ends of a tree segment determine its distance to every point of the segment ([`FourPointCondition.dist_eq_max_of_mem_treeSegment`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/RealTree/Basic.html#TauCeti.FourPointCondition.dist_eq_max_of_mem_treeSegment)). Together with the existing fact that [preconnected four-point spaces are geodesic](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/RealTree/FourPoint.html#TauCeti.FourPointCondition.isGeodesicSpace), this gives the CAT(0) property for every connected four-point space with no separate geodesic hypothesis.
- **Suppliers in place.** Tau Ceti already has several of the inputs the roadmap names. One is the Dirichlet energy of maps from Euclidean domains ([`mapDirichletEnergyOn`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/ParametricArea/Basic.html#TauCeti.mapDirichletEnergyOn)). Another is its equality with parametric area for conformal maps ([`parametricAreaOn_eq_mapDirichletEnergyOn_of_ae`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/ParametricArea/Basic.html#TauCeti.parametricAreaOn_eq_mapDirichletEnergyOn_of_ae)). The four-point condition for Λ-trees is the third. These are supplier contracts, not roadmap milestones.

### Roadmap coverage

Layer 2 is partial: §2.4 is done, but §§2.1–2.3 (the tension field, first variation, weakly harmonic maps, and harmonic maps into Hadamard spaces and ℝ-trees) have nothing yet. Layers 1 and 3–7 are untouched. A search of the library found no declarations for the energy of maps between Riemannian manifolds, Korevaar–Schoen energies, equivariant energy, the Hopf differential, area-minimizing or minimal maps, the energy index, free-boundary maps, the spectral index, the harmonic map heat flow, ℤ/2 harmonic 1-forms or regular points of maps into ℝ-trees.

## The frontier

- **ℝ-trees are Hadamard spaces.** The two halves are in place: four-point spaces are geodesic once preconnected, and geodesic four-point spaces are CAT(0). What remains is a declaration that puts them together for Λ-trees at Λ = ℝ, plus the tripod check of §2.4.
- **Energy of maps (§1.1).** `energyDensity` and `energyOn` for C¹ and W^(1,2)_loc maps between Riemannian manifolds, with the checks against `TauCeti.Manifold.dirichletEnergy` and the identity of the round S². Sobolev classes come from SobolevMapsBetweenManifolds.
- **Korevaar–Schoen energy (§1.2).** `ksConstant`, `ksApproxDensity` and `ksEnergyOn`, and then the normalisation theorem `tendsto_lintegral_ksApproxDensity`, which says the density of a C¹ map is |du|². This needs the Riemannian exponential map and its domain, which the README names as available.
- **Tension field and criticality (§§2.1–2.2).** `tensionField` and the first-variation theorem `forall_hasDerivAt_energyOn_iff_tensionField_eq_zero`, together with the formula Δ_g u + |du|² u for maps into the sphere. Both depend on §1.1.
- **Hopf differential and area (§§3.1–3.2).** `hopfDifferential` and the identity J f = √(e² − 4|φ|²) on the existing Gram-determinant Jacobian, leading to `ae_hopfDifferential_eq_zero_of_parametricAreaOn_eq`.
