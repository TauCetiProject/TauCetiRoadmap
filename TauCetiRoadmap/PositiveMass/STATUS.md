<!--tauceti-status:v1 {"roadmap":"PositiveMass","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"invariance under O₂(|x|^(1−t+ε)) coordinate changes, continuity of the mass, sphere area densities and normals, cutoffs and weighted partitions of unity","state":"partial"},{"id":"Layer 1","remaining":"radial Green operators and mode estimates, weighted spaces on manifolds, duality, Poincaré, the spin spectrum (1.3), Fredholm theory and the end-value problem","state":"partial"},{"id":"Layer 2","remaining":"harmonically flat approximation (2.1), the zero-mass deformation (2.2), the Ric ≥ 0 rigidity half of 2.3","state":"partial"},{"id":"Layer 3","remaining":"general aΔ⁺+V theory of 3.0, the torus obstruction, Gauss–Bonnet with boundary, the rest of 3.2, and 3.3","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"01e19d0bf2d85137b2af6d3250ea9ad071f1f3fb50442fba8406ed7928e92264","roadmap":"PositiveMass","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: PositiveMass

This file documents the status of the PositiveMass roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of Layer 0 (ends and the mass functional) is done. The mass exists under the roadmap's hypotheses and is invariant under rotations and translations of the coordinates, and chart-change rigidity and the conformal change of mass are proved. Full chart independence and continuity of the mass are not. Layers 1–3 have their first pieces, now including the scalar indicial roots. The spinor route (Layers 4–7) and the theorems themselves (Layer 8) have not begun.

### Named results

- **Existence of the mass** — on an asymptotically Euclidean end of order t > (n−2)/2 whose scalar curvature is integrable on its image, the normalized ADM flux converges as the radius tends to infinity ([`IsAsymptoticallyEuclideanEnd.exists_tendsto_normalizedCoordinateFlux`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/AsymptoticallyEuclidean/Mass.html#TauCeti.IsAsymptoticallyEuclideanEnd.exists_tendsto_normalizedCoordinateFlux)).
- **Invariance of the mass under rigid motions** — rotating or translating the coordinates of such an end gives an end with the same mass ([`IsAsymptoticallyEuclideanEnd.tendsto_normalizedCoordinateFlux_comp_linearIsometryEquiv_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/AsymptoticallyEuclidean/Rotation.html#TauCeti.IsAsymptoticallyEuclideanEnd.tendsto_normalizedCoordinateFlux_comp_linearIsometryEquiv_iff), [`IsAsymptoticallyEuclideanEnd.tendsto_normalizedCoordinateFlux_comp_add_right_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/AsymptoticallyEuclidean/Translation.html#TauCeti.IsAsymptoticallyEuclideanEnd.tendsto_normalizedCoordinateFlux_comp_add_right_iff)).
- **Changes of asymptotically Euclidean coordinates are rigid motions at infinity** — Lee–Parker's Theorem 9.5: such a change is a linear isometry plus a translation, up to an error of order 1−t+ε with two derivatives ([`exists_isSymbolAtInfinity_sub_of_pullback`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/AsymptoticallyEuclidean/ChartChange.html#TauCeti.exists_isSymbolAtInfinity_sub_of_pullback)).
- **The mass under a conformal change** — if an end has mass m and u = 1 + c r^(2−n) to first order, then `u^(4/(n−2)) g` has mass m + 2c ([`IsAsymptoticallyEuclideanEnd.tendsto_normalizedCoordinateFlux_rpow_mul`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/AsymptoticallyEuclidean/Conformal.html#TauCeti.IsAsymptoticallyEuclideanEnd.tendsto_normalizedCoordinateFlux_rpow_mul)).
- **The indicial roots of a spherical harmonic** — for a degree-j spherical harmonic Y_j, r^δ Y_j is harmonic off the origin exactly when δ = j or δ = 2−n−j ([`harmonicOnNhd_norm_rpow_mul_sphereExtend_harmonicSphereRestriction_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Sphere/Indicial.html#TauCeti.harmonicOnNhd_norm_rpow_mul_sphereExtend_harmonicSphereRestriction_iff)).

### Notable definitions and infrastructure

- [`IsAsymptoticallyEuclideanEnd`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/AsymptoticallyEuclidean/Basic.html#TauCeti.IsAsymptoticallyEuclideanEnd) and [`normalizedCoordinateFlux`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/AsymptoticallyEuclidean/Flux.html#TauCeti.normalizedCoordinateFlux): an end is defined by the decay condition alone, and its mass is the radius limit of the flux.
- [`MemWeightedLp`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Weighted.html#TauCeti.MemWeightedLp): Bartnik's weighted spaces on Euclidean exteriors. Decay of order t gives membership exactly when δ > −t, and the [weighted Hölder inequality](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Weighted/Holder.html#TauCeti.MemWeightedLp.bilin) adds the weights.
- [`laplacianExceptionalWeights`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Sphere/Indicial.html#TauCeti.laplacianExceptionalWeights): the scalar exceptional set `{j} ∪ {2−n−j}`. It is [disjoint from (2−n, 0)](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Sphere/Indicial.html#TauCeti.disjoint_laplacianExceptionalWeights_Ioo), the weight interval on which the scalar Fredholm theory and end-value problem are to be set.

### Roadmap coverage

- **Layer 0** is partial.
  - 0.1 has the definitions, distance asymptotics, the decay of the inverse metric and volume density, the compact exhaustion and chart-change rigidity. The area densities and unit normals of coordinate spheres were not found in the index.
  - 0.2 has existence of the mass, scaling, invariance under isometries, rotations and translations, and covering lifts. Invariance under `O₂(|x|^(1−t+ε))` changes of coordinates is missing, and so is continuity of the mass.
  - 0.3 lacks cutoffs and weighted partitions of unity.
  - 0.4 has the conformal change of mass and, from the Yamabe development, the [conformal scalar-curvature law](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Yamabe/ConformalLaplacian.html#TauCeti.Yamabe.scalarCurvature_rescale_eq_rpow_mul_conformalLaplacian).
- **Layer 1** is partial.
  - 1.1: the weighted norms, with Hölder, exist only on Euclidean exteriors. Spaces on manifolds and bundles, duality, compact embedding and the weighted Poincaré inequality were not found.
  - 1.2 has the [polar Laplacian](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Sphere/Laplacian.html#TauCeti.laplacian_comp_norm_mul_sphereExtend), the indicial factor and the exceptional set. The cylindrical weighted norm, the radial Green operators and the mode estimates are missing.
  - 1.3 (round spin spectrum) is untouched.
  - 1.4 has only Euclidean [Kelvin removability](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Harmonic/Kelvin.html#TauCeti.harmonicOnNhd_update_kelvinTransform). Fredholm theory and the end-value problem are missing.
- **Layer 2** is partial: only the volume-ratio half of 2.3 is in; 2.1, 2.2 and the Ric ≥ 0 rigidity half of 2.3 are missing.
- **Layer 3** is partial.
  - 3.0's conformal case is available from the Yamabe development, but the general `aΔ⁺ + V` theory was not found.
  - Gauss–Bonnet holds for closed surfaces and Euclidean disks, not for domains with piecewise smooth boundary, and the torus obstruction is missing.
  - 3.2 has only concave truncation and Kelvin capping, and 3.3 is missing.
- **Layers 4–8** are untouched.

## The frontier

- **Full chart independence of the mass (0.2)** — rigid motions are done. What remains is invariance under `O₂(|x|^(1−t+ε))` perturbations of the coordinates. With the rigidity theorem, that settles independence of the parametrization.
- **Continuity of the mass (0.2)** — the mass as a continuous affine function of the metric, which 2.1 and 2.2 both need.
- **The scalar indicial inverse (1.2)** — with the exceptional set in hand, build the radial Green operators and the Hilbert mode estimates away from it.
- **Weighted spaces on manifolds (1.1)** — transplant the Euclidean-exterior norms to finite-ended manifolds and bundles via the smooth radius function, with duality and the weighted Poincaré inequality.
- **Maximal-volume rigidity (2.3)** — the Ric ≥ 0 half, which waits on RiemannianGeometry R4.1's relative-volume monotonicity and its equality case.
