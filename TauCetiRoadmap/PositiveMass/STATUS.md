<!--tauceti-status:v1 {"roadmap":"PositiveMass","to_sha":"c123f34acee74ef35ea17a0c943b9a69912689fe","ts":"2026-12-15T21:04:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"chart independence beyond rotations, continuity of the mass, sphere area densities and normals, cutoffs and weighted partitions of unity","state":"partial"},{"id":"Layer 1","remaining":"weighted spaces on manifolds and bundles, duality, weighted Poincaré, indicial and Fredholm theory, the end-value problem","state":"partial"},{"id":"Layer 2","remaining":"harmonically flat approximation (2.1), the zero-mass deformation (2.2), the Ric ≥ 0 rigidity half of 2.3","state":"partial"},{"id":"Layer 3","remaining":"general aΔ⁺+V theory of 3.0, the torus obstruction, Gauss–Bonnet with boundary, the rest of 3.2, and 3.3","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"aa8bbad3e1a2dcd49b537898eac871bd3c5490aa2103891956f693d995832738","roadmap":"PositiveMass","to_sha":"c123f34acee74ef35ea17a0c943b9a69912689fe"}-->
# Status: PositiveMass

This file documents the status of the PositiveMass roadmap up until `c123f34` (2026-12-15T21:04:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of Layer 0 (ends and the mass functional) is done. The mass exists under the roadmap's hypotheses and is invariant under rotations of the coordinates. Chart-change rigidity, the conformal change of mass and the conformal scalar-curvature law are all proved. Full chart independence and continuity of the mass are not. Layers 1–3 have their first pieces. The spinor route (Layers 4–7) and the theorems themselves (Layer 8) have not begun.

### Named results

- **Existence of the mass** — on an asymptotically Euclidean end of order t > (n−2)/2 whose scalar curvature is integrable on its image, the normalized ADM flux converges as the radius tends to infinity ([`IsAsymptoticallyEuclideanEnd.exists_tendsto_normalizedCoordinateFlux`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/AsymptoticallyEuclidean/Mass.html#TauCeti.IsAsymptoticallyEuclideanEnd.exists_tendsto_normalizedCoordinateFlux)).
- **Rotation invariance of the mass** — precomposing an end with a linear isometry of ℝⁿ leaves the flux unchanged at every radius, so the rotated end has mass m exactly when the original does ([`IsAsymptoticallyEuclideanEnd.tendsto_normalizedCoordinateFlux_comp_linearIsometryEquiv_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/AsymptoticallyEuclidean/Rotation.html#TauCeti.IsAsymptoticallyEuclideanEnd.tendsto_normalizedCoordinateFlux_comp_linearIsometryEquiv_iff)).
- **Changes of asymptotically Euclidean coordinates are rigid motions at infinity** — Lee–Parker's Theorem 9.5: a change of coordinates between two metrics of order t is a linear isometry plus a translation, up to an error of order 1−t+ε with two derivatives ([`exists_isSymbolAtInfinity_sub_of_pullback`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/AsymptoticallyEuclidean/ChartChange.html#TauCeti.exists_isSymbolAtInfinity_sub_of_pullback)).
- **The mass under a conformal change** — if an end has mass m and u = 1 + c r^(2−n) to first order, then `u^(4/(n−2)) g` has mass m + 2c ([`IsAsymptoticallyEuclideanEnd.tendsto_normalizedCoordinateFlux_rpow_mul`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/AsymptoticallyEuclidean/Conformal.html#TauCeti.IsAsymptoticallyEuclideanEnd.tendsto_normalizedCoordinateFlux_rpow_mul)).
- **Closing off a harmonic end** — if f is harmonic outside a ball and |x|^(n−2) f → a, then its Kelvin transform, given the value a at the origin, is harmonic across the origin, and it is positive when f and a are ([`harmonicOnNhd_update_kelvinTransform`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Harmonic/Kelvin.html#TauCeti.harmonicOnNhd_update_kelvinTransform)).

### Notable definitions and infrastructure

- [`IsAsymptoticallyEuclideanEnd`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/AsymptoticallyEuclidean/Basic.html#TauCeti.IsAsymptoticallyEuclideanEnd) and [`normalizedCoordinateFlux`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/AsymptoticallyEuclidean/Flux.html#TauCeti.normalizedCoordinateFlux): an end is the decay condition alone, and its mass is the radius limit of the flux.
- [`coordinateScalarCurvature`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/AsymptoticallyEuclidean/ScalarCurvature.html#TauCeti.coordinateScalarCurvature) and [`linearizedScalarCurvature`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/AsymptoticallyEuclidean/Divergence.html#TauCeti.linearizedScalarCurvature): the scalar curvature in end coordinates and its linearization. Their difference is quadratic, so integrable scalar curvature controls the flux.
- [`MemWeightedLp`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Weighted.html#TauCeti.MemWeightedLp): Bartnik's weighted spaces on Euclidean exteriors. Decay of order t gives membership exactly when δ > −t, and the [weighted Hölder inequality](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Weighted/Holder.html#TauCeti.MemWeightedLp.bilin) adds the weights.

### Roadmap coverage

- **Layer 0** is partial.
  - 0.1 has the definitions, distance asymptotics, the decay of the inverse metric and volume density, the compact exhaustion and chart-change rigidity. The area densities and unit normals of coordinate spheres are missing.
  - 0.2 has existence of the mass, scaling, isometry and rotation invariance, and covering lifts. Full chart independence (translations and `O₂(|x|^(1−t+ε))` errors) and continuity of the mass are missing.
  - 0.3 lacks cutoffs and weighted partitions of unity.
  - 0.4 has the conformal mass change. Its scalar-curvature law `Scal_ĝ = u^(−(n+2)/(n−2))(a_n Δ⁺u + Scal u)` was proved in Tau Ceti's Yamabe development as [`Yamabe.scalarCurvature_rescale_eq_rpow_mul_conformalLaplacian`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Yamabe/ConformalLaplacian.html#TauCeti.Yamabe.scalarCurvature_rescale_eq_rpow_mul_conformalLaplacian).
- **Layer 1** is partial.
  - The weighted norms, with Hölder, exist only on Euclidean exteriors.
  - Euclidean Kelvin removability, assigned to 1.4, is proved.
  - Spaces on manifolds and bundles, duality, the weighted Poincaré inequality, spherical-harmonic indicial theory, Fredholm theory and the end-value problem are not in the index.
- **Layer 2** is partial: it has only the volume-ratio half of 2.3. 2.1, 2.2 and the Ric ≥ 0 rigidity half of 2.3 are missing.
- **Layer 3** is partial.
  - 3.0's conformal case is available from the Yamabe development. On closed manifolds of dimension above 2 there is a [positive first eigenfunction](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Yamabe/FirstEigenvalue.html#TauCeti.Yamabe.exists_pos_conformalLaplacian_eq_firstEigenvalue_mul) of the conformal Laplacian, and a conformal metric whose scalar curvature has the sign of λ₁. The general `aΔ⁺ + V` theory in every dimension k ≥ 1 was not found.
  - Gauss–Bonnet holds for closed surfaces but not for domains with piecewise smooth boundary.
  - The torus obstruction is missing.
  - 3.2 has only concave truncation and Euclidean Kelvin capping.
  - 3.3 is missing.
- **Layers 4–8** are untouched.

## The frontier

- **Chart independence of the mass (0.2)** — rotations are done. What remains is invariance under translations and under `O₂(|x|^(1−t+ε))` perturbations of the coordinates. With the rigidity theorem, this gives independence for any two parametrizations of an end.
- **Continuity of the mass (0.2)** — show that the mass is continuous and affine in the metric; both 2.1 and 2.2 need it.
- **Weighted spaces on manifolds (1.1)** — transplant the Euclidean-exterior norms to finite-ended manifolds and bundles via the smooth radius function, with density, duality and the weighted Poincaré inequality.
- **Maximal-volume rigidity (2.3)** — the Ric ≥ 0 half, which waits on RiemannianGeometry R4.1's relative-volume monotonicity and its equality case.
