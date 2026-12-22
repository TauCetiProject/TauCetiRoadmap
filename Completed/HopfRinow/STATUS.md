<!--tauceti-status:v1 {"roadmap":"HopfRinow","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"8e6b010eab9c03760610b1d366e816d1e1aabbee9a8c045d599e352ec581c6d1","roadmap":"HopfRinow","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: HopfRinow

This file documents the status of the HopfRinow roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All five layers and both worked examples are complete, from the reconciled Riemannian distance through the Hopf–Rinow equivalence to its corollaries, and the nondegenerate Levi-Civita theory is complete too. The Myers–Steenrod smoothness theorem, which the README set outside its requirements, is also in the tree now. The one open question we know of is the first variation of length at curves whose velocity vanishes.

### Named results

- **The Hopf–Rinow theorem** — on a connected finite-dimensional smooth boundaryless Riemannian manifold with its Riemannian distance, the following are equivalent: the exponential map at one point is defined everywhere, the manifold is proper, it is metrically complete, it is geodesically complete, and it satisfies do Carmo's compact-exhaustion condition ([`TauCeti.Manifold.tfae_expDomain_eq_univ`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Geodesic/HopfRinow.html#TauCeti.Manifold.tfae_expDomain_eq_univ)).
- **The Myers–Steenrod smoothness theorem** — every metric equivalence between smooth boundaryless Riemannian manifolds is smooth, so it is a smooth Riemannian isometry ([`IsometryEquiv.contMDiff`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Isometry/Smooth.html#IsometryEquiv.contMDiff)). There is also a version for distance-preserving maps that need not be surjective, under further hypotheses ([`Isometry.contMDiff`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Isometry/Smooth.html#Isometry.contMDiff)).
- **The Gauss lemma** — on its natural domain, the differential of the exponential map preserves inner products with the radial direction ([`TauCeti.Manifold.inner_mfderiv_riemannianExp_radial`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Geodesic/Gauss/Basic.html#TauCeti.Manifold.inner_mfderiv_riemannianExp_radial)).
- **The variational characterization of geodesics** — for 2 ≤ n ≤ ∞, a Cⁿ curve is critical for energy among fixed-endpoint Cⁿ variations exactly when it is a geodesic on the open interval ([`TauCeti.Manifold.isEnergyCritical_iff_isGeodesicCurveOn`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Geodesic/FirstVariation.html#TauCeti.Manifold.isEnergyCritical_iff_isGeodesicCurveOn)).
- **The first variation of the Levi-Civita connection** — take a smooth family of nondegenerate metrics, restricted along a parameter curve that is C² at the parameter, and let h = ∂ₜg. Then 2g((∂ₜ∇)ₓY,Z) = (∇ₓh)(Y,Z) + (∇ᵧh)(X,Z) − (∇𝓏h)(X,Y) ([`TauCeti.Manifold.ContMDiffNondegenerateMetricFamily.two_mul_apply_deriv_eq_derivBilinearTensor_of_isLeviCivitaConnection`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/LeviCivita/Nondegenerate/Variation.html#TauCeti.Manifold.ContMDiffNondegenerateMetricFamily.two_mul_apply_deriv_eq_derivBilinearTensor_of_isLeviCivitaConnection)).

### Notable definitions and infrastructure

- The **exponential map** is built from maximal geodesics of the smooth spray. Its domain is open and star-shaped at the zero vector, and its local inverse gives normal coordinates, on which the Gauss lemma and minimization arguments rest ([`TauCeti.Manifold.riemannianExp`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Geodesic/Exponential.html#TauCeti.Manifold.riemannianExp)).
- The **nondegenerate Levi-Civita connection** covers indefinite signatures. The Koszul construction is torsion-free, metric compatible, unique and smooth, and it is natural and restricts to open submanifolds ([`TauCeti.Manifold.ContMDiffNondegenerateMetric.leviCivitaConnection`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/LeviCivita/Nondegenerate/Existence.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.leviCivitaConnection)).
- **Promoting metric equivalences to smooth Riemannian isometries** turns the Myers–Steenrod theorem into an interface. A metric equivalence becomes a smooth Riemannian isometry, so geodesic and exponential-map transport applies to bare metric isometries, and the smooth isometry group is identified with the metric one ([`IsometryEquiv.toRiemannianIsometry`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Isometry/Smooth.html#IsometryEquiv.toRiemannianIsometry)).

### Roadmap coverage

**Layers 0–4 are done, and both worked examples are established.** Layer 0 reconciles the piecewise-C¹ and C¹ distances, with corner smoothing, smooth concatenation and endpoint flattening of paths, open-submanifold restriction, arc-length reparametrization and lower semicontinuity of length. Layer 1 supplies the spray, the smooth flow with a uniform existence time, maximal intervals and the exponential map, together with the full nondegenerate connection theory and its parameter-family variation formula. Layer 2 supplies normal neighbourhoods, the Gauss lemma, the rigidity of minimizers and energy criticality. Layer 3 proves the full equivalence and the existence of minimizing segments. Layer 4 supplies the compactness corollary without connectedness, the metric length-space and geodesic-space interfaces, geodesic rays on complete noncompact manifolds, and transport by Riemannian isometries. With Myers–Steenrod, that transport now reaches metric isometries as well.

## The frontier

- **First variation of length at singular curves** — the length formula is proved for C² families whose central curve has constant speed or nonzero velocity throughout ([`TauCeti.Manifold.hasDerivAt_toReal_pathELength`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/FirstVariation/Length/Basic.html#TauCeti.Manifold.hasDerivAt_toReal_pathELength)). Curves with stationary points are not covered. This lies beyond the roadmap's requirements.
