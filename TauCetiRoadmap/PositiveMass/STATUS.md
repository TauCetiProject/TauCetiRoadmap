<!--tauceti-status:v1 {"roadmap":"PositiveMass","to_sha":"a95df791fb4503b05fe4d06415952ec2dc2634cf","ts":"2026-12-25T13:38:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"assembling rigidity and invariance into parametrization independence, continuity of the mass, sphere area densities and normals, cutoffs and weighted partitions of unity","state":"partial"},{"id":"Layer 1","remaining":"radial Green operators and mode estimates, weighted spaces on manifolds, duality, Poincaré, the spin spectrum (1.3), Fredholm theory and the end-value problem","state":"partial"},{"id":"Layer 2","remaining":"harmonically flat approximation (2.1), the zero-mass deformation (2.2), the Ric ≥ 0 rigidity half of 2.3","state":"partial"},{"id":"Layer 3","remaining":"general aΔ⁺+V theory of 3.0, the torus obstruction, Gauss–Bonnet with piecewise smooth boundary, the rest of 3.2, and 3.3","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"01e19d0bf2d85137b2af6d3250ea9ad071f1f3fb50442fba8406ed7928e92264","roadmap":"PositiveMass","to_sha":"a95df791fb4503b05fe4d06415952ec2dc2634cf"}-->
# Status: PositiveMass

This file documents the status of the PositiveMass roadmap up until `a95df79` (2026-12-25T13:38:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of Layer 0 (ends and the mass functional) is done: the mass exists, coordinate changes are rigid at infinity, and the mass is invariant under rigid motions and near-identity changes. These are not yet combined into parametrization independence, and continuity of the mass is missing. Layers 1–3 have their first pieces. The spinor route (Layers 4–7) and the theorems themselves (Layer 8) have not begun.

### Named results

- **Existence of the mass** — on an asymptotically Euclidean end of order t > (n−2)/2 whose scalar curvature is integrable on its image, the normalized ADM flux converges as the radius tends to infinity ([`IsAsymptoticallyEuclideanEnd.exists_tendsto_normalizedCoordinateFlux`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/AsymptoticallyEuclidean/Mass.html#TauCeti.IsAsymptoticallyEuclideanEnd.exists_tendsto_normalizedCoordinateFlux)).
- **Changes of asymptotically Euclidean coordinates are rigid motions at infinity** — Lee–Parker's Theorem 9.5 for two parametrizations φ₁, φ₂ of an end: φ₂⁻¹ ∘ φ₁ is a linear isometry plus a translation, up to an `O₂(|x|^(1−t+ε))` error ([`IsAsymptoticallyEuclideanEnd.exists_isSymbolAtInfinity_sub_toPartialDiffeomorph_symm_comp`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/AsymptoticallyEuclidean/ChartChange/Manifold.html#TauCeti.IsAsymptoticallyEuclideanEnd.exists_isSymbolAtInfinity_sub_toPartialDiffeomorph_symm_comp)).
- **Invariance of the mass under changes of coordinates** — rotating or translating an end's coordinates does not change its mass, and neither does a change ψ with ψ − id = `O₂(|x|^σ)`, n + σ < t + 3 and n + 2σ < 4, a range that admits σ = 1 − t + ε ([rotations](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/AsymptoticallyEuclidean/Rotation.html#TauCeti.IsAsymptoticallyEuclideanEnd.tendsto_normalizedCoordinateFlux_comp_linearIsometryEquiv_iff), [translations](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/AsymptoticallyEuclidean/Translation.html#TauCeti.IsAsymptoticallyEuclideanEnd.tendsto_normalizedCoordinateFlux_comp_add_right_iff), [`IsAsymptoticallyEuclideanEnd.tendsto_normalizedCoordinateFlux_comp_iff_of_isSymbolAtInfinity_sub`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/AsymptoticallyEuclidean/Perturbation.html#TauCeti.IsAsymptoticallyEuclideanEnd.tendsto_normalizedCoordinateFlux_comp_iff_of_isSymbolAtInfinity_sub)).
- **The mass under a conformal change** — if an end has mass m and u = 1 + c r^(2−n) to first order, then `u^(4/(n−2)) g` has mass m + 2c ([`IsAsymptoticallyEuclideanEnd.tendsto_normalizedCoordinateFlux_rpow_mul`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/AsymptoticallyEuclidean/Conformal.html#TauCeti.IsAsymptoticallyEuclideanEnd.tendsto_normalizedCoordinateFlux_rpow_mul)).
- **The indicial roots of a spherical harmonic** — for a degree-j spherical harmonic Y_j, r^δ Y_j is harmonic off the origin exactly when δ = j or δ = 2−n−j ([`harmonicOnNhd_norm_rpow_mul_sphereExtend_harmonicSphereRestriction_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Sphere/Indicial.html#TauCeti.harmonicOnNhd_norm_rpow_mul_sphereExtend_harmonicSphereRestriction_iff)).

### Notable definitions and infrastructure

- [`IsAsymptoticallyEuclideanEnd`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/AsymptoticallyEuclidean/Basic.html#TauCeti.IsAsymptoticallyEuclideanEnd) and [`normalizedCoordinateFlux`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/AsymptoticallyEuclidean/Flux.html#TauCeti.normalizedCoordinateFlux): an end is defined by the decay condition alone, and its mass is the radius limit of the flux.
- [`coordinatePullback`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Pullback/Coordinate.html#TauCeti.coordinatePullback): metric coefficients pulled back along a map of Euclidean spaces, `Jᵀ g(ψx) J`. It agrees with reparametrizing an end, so coordinate changes can be studied on coefficients.
- [`MemWeightedLp`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Weighted.html#TauCeti.MemWeightedLp): Bartnik's weighted spaces on Euclidean exteriors. Decay of order t gives membership exactly when δ > −t, and under the [weighted Hölder inequality](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Weighted/Holder.html#TauCeti.MemWeightedLp.bilin) the weights add.

### Roadmap coverage

- **Layer 0** is partial.
  - 0.1 has the definitions, distance asymptotics, the decay of the inverse metric and volume density, the compact exhaustion, and chart-change rigidity on manifold ends. The area densities and unit normals of coordinate spheres were not found in the index.
  - 0.2 has existence of the mass, scaling, and invariance under isometries, rotations, translations and near-identity changes. It also has covering lifts and all three normalization checks, the non-conformal one included. What is missing is the theorem that combines these into independence of the parametrization, and continuity of the mass.
  - 0.3 lacks cutoffs and weighted partitions of unity.
  - 0.4 has the conformal change of mass and, from the Yamabe development, the conformal scalar-curvature law.
- **Layer 1** is partial.
  - 1.1 has weighted norms, with Hölder, only on Euclidean exteriors.
  - 1.2 has the polar Laplacian, the indicial factor and the [exceptional weights](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Sphere/Indicial.html#TauCeti.laplacianExceptionalWeights), but no radial Green operators or mode estimates.
  - 1.3 is untouched.
  - 1.4 has only Euclidean Kelvin removability.
- **Layer 2** is partial: only the volume-ratio half of 2.3 is in.
- **Layer 3** is partial.
  - 3.0's conformal case is available from the Yamabe development.
  - Gauss–Bonnet holds for closed surfaces, Euclidean disks and coordinate triangles, but not for domains with piecewise smooth boundary in general.
  - 3.2 has only concave truncation and Kelvin capping.
  - The torus obstruction and 3.3 were not found.
- **Layers 4–8** are untouched.

## The frontier

- **Parametrization independence of the mass (0.2)** — compose the manifold rigidity theorem with the rotation, translation and near-identity invariance results to show that two parametrizations of one end have the same mass. All inputs are proved.
- **Continuity of the mass (0.2)** — the mass as a continuous affine function of the metric, which 2.1 and 2.2 both need.
- **The scalar indicial inverse (1.2)** — with the exceptional set in hand, build the radial Green operators and the Hilbert mode estimates away from it.
- **Weighted spaces on manifolds (1.1)** — transplant the Euclidean-exterior norms to finite-ended manifolds and bundles via the smooth radius function, with duality and the weighted Poincaré inequality.
- **Maximal-volume rigidity (2.3)** — the Ric ≥ 0 half, which waits on RiemannianGeometry R4.1's relative-volume monotonicity and its equality case.
