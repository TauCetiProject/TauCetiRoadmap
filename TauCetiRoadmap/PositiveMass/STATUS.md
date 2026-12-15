<!--tauceti-status:v1 {"roadmap":"PositiveMass","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"chart independence and continuity of the mass, the conformal scalar-curvature law, sphere area densities, cutoffs and weighted partitions of unity","state":"partial"},{"id":"Layer 1","remaining":"weighted spaces on manifolds and bundles, duality, weighted Poincaré, indicial and Fredholm theory, the end-value problem","state":"partial"},{"id":"Layer 2","remaining":"harmonically flat approximation (2.1), the zero-mass deformation (2.2), the Ric ≥ 0 rigidity half of 2.3","state":"partial"},{"id":"Layer 3","remaining":"3.0, the torus obstruction, Gauss-Bonnet with boundary, and the rest of 3.2 beyond concave truncation and Euclidean Kelvin capping","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"38cc948b219344f93b36aec6e42e76afa242a9c9cd3d18e733e508b0ba6b9a1b","roadmap":"PositiveMass","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: PositiveMass

This file documents the status of the PositiveMass roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of Layer 0 (ends and the mass functional) is now in place. The mass exists under the roadmap's hypotheses, and ends, the compact exhaustion, chart-change rigidity and the conformal change of mass are proved. Chart independence and continuity of the mass and the conformal scalar-curvature law are not. Layers 1–3 hold first pieces. The spinor route (Layers 4–7) and the theorems themselves (Layer 8) have not begun.

### Named results

- **Existence of the mass** — on an asymptotically Euclidean end of order t > (n−2)/2 whose scalar curvature is integrable on its image, the normalized ADM flux converges as the radius tends to infinity ([`IsAsymptoticallyEuclideanEnd.exists_tendsto_normalizedCoordinateFlux`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/AsymptoticallyEuclidean/Mass.html#TauCeti.IsAsymptoticallyEuclideanEnd.exists_tendsto_normalizedCoordinateFlux)). The proof goes through the [flux identity](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/AsymptoticallyEuclidean/Divergence.html#TauCeti.normalizedCoordinateFlux_sub_eq_setIntegral_linearizedScalarCurvature) for the linearized scalar curvature.
- **The mass under a conformal change** — if an end has mass m and u = 1 + c r^(2−n) to first order, then `u^(4/(n−2)) g` has mass m + 2c ([`IsAsymptoticallyEuclideanEnd.tendsto_normalizedCoordinateFlux_rpow_mul`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/AsymptoticallyEuclidean/Conformal.html#TauCeti.IsAsymptoticallyEuclideanEnd.tendsto_normalizedCoordinateFlux_rpow_mul)). This is the step that lowers a negative mass in the compactification argument.
- **Changes of asymptotically Euclidean coordinates are rigid motions at infinity** — Lee–Parker's Theorem 9.5: a change of coordinates between two metrics of order t is a linear isometry plus a translation, up to an error of order 1−t+ε with two derivatives ([`exists_isSymbolAtInfinity_sub_of_pullback`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/AsymptoticallyEuclidean/ChartChange.html#TauCeti.exists_isSymbolAtInfinity_sub_of_pullback)).
- **Closing off a harmonic end** — if f is harmonic outside a ball and |x|^(n−2) f → a, then its Kelvin transform, given the value a at the origin, is harmonic across the origin, and positive when f and a are ([`harmonicOnNhd_update_kelvinTransform`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Harmonic/Kelvin.html#TauCeti.harmonicOnNhd_update_kelvinTransform)). This is the Euclidean core of capping ends in 3.2.
- **The large-ball volume ratio** — on a manifold with an end of positive order, Vol(B_r(p))/(ω_n rⁿ) has liminf at least 1 ([`IsAsymptoticallyEuclideanEnd.one_le_liminf_riemannianVolume_ball_div_volume_ball`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/AsymptoticallyEuclidean/Volume.html#TauCeti.IsAsymptoticallyEuclideanEnd.one_le_liminf_riemannianVolume_ball_div_volume_ball)). This is the first half of maximal-volume rigidity.

### Notable definitions and infrastructure

- [`IsAsymptoticallyEuclideanEnd`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/AsymptoticallyEuclidean/Basic.html#TauCeti.IsAsymptoticallyEuclideanEnd) and [`normalizedCoordinateFlux`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/AsymptoticallyEuclidean/Flux.html#TauCeti.normalizedCoordinateFlux): the end is the decay condition alone, as the README asks, and the mass is the radius limit of the flux. Every later layer states its hypotheses through these.
- [`coordinateScalarCurvature`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/AsymptoticallyEuclidean/ScalarCurvature.html#TauCeti.coordinateScalarCurvature) and [`linearizedScalarCurvature`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/AsymptoticallyEuclidean/Divergence.html#TauCeti.linearizedScalarCurvature): scalar curvature in end coordinates and its linearization. Their difference is quadratic, which turns integrable scalar curvature into control of the flux.
- [`MemWeightedLp`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Weighted.html#TauCeti.MemWeightedLp): Bartnik's weighted spaces on Euclidean exteriors. Decay gives membership exactly for δ > −t, and the [weighted Hölder inequality](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Weighted/Holder.html#TauCeti.MemWeightedLp.bilin) adds the weights.

### Roadmap coverage

- **Layer 0** is partial.
  - 0.1 has the definitions, the distance asymptotics and the decay of the inverse metric and volume density. It now also has the compact exhaustion by a [smooth proper radius function](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/AsymptoticallyEuclidean/Exhaustion.html#TauCeti.IsFiniteEndedAsymptoticallyEuclidean.exists_contMDiff_isProperMap_radius), assuming closed bounded sets are compact, and chart-change rigidity. The area densities and unit normals of coordinate spheres are missing.
  - 0.2 has the flux, its scaling, isometry invariance, covering lifts and now existence of the limit. It lacks chart independence and continuity.
  - 0.3 has the decay classes on Euclidean exteriors but not cutoffs or weighted partitions of unity.
  - 0.4 has the conformal mass change but not the scalar-curvature law for `φ^(4/(n−2)) g`.
- **Layer 1** is partial.
  - The weighted norms, with Hölder, exist only on Euclidean exteriors.
  - Kelvin removability, assigned to 1.4, is proved in its Euclidean form.
  - Manifold and bundle spaces, duality, the weighted Poincaré inequality, the indicial and Fredholm theory and the end-value problem are untouched.
- **Layer 2** is partial: only the volume-ratio half of 2.3.
- **Layer 3** is partial: only Lohkamp's concave truncation in 3.2.
- **Layers 4–8** are untouched.

## The frontier

- **Chart independence of the mass (0.2)** — show that the flux limit is unchanged under a rigid motion plus an `O_2(|x|^(1−t+ε))` error, and pass from the coordinate rigidity statement to two parametrizations of one end.
- **The conformal scalar-curvature law (0.4)** — prove `Scal = φ^(−(n+2)/(n−2))(a_n Δ⁺φ + Scal φ)` by substitution in the `e^(2u) g` law from RiemannianGeometry R1. 3.2 uses it to turn `Δ_g U = 0` into a Euclidean harmonic function on which the Kelvin capping now proved can act.
- **Continuity of the mass (0.2)** — show that the mass is continuous and affine in the metric, with the quadratic-remainder estimate now available. Both 2.1 and 2.2 need this.
- **Weighted spaces on manifolds (1.1)** — transplant the Euclidean-exterior norms to finite-ended manifolds and bundles using the smooth radius function now available, with density, duality and the weighted Poincaré inequality.
- **Maximal-volume rigidity (2.3)** — the Ric ≥ 0 half, which waits on RiemannianGeometry R4.1's relative-volume monotonicity and equality case.
