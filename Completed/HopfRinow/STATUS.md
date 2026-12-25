<!--tauceti-status:v1 {"roadmap":"HopfRinow","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6","ts":"2026-12-25T02:19:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"8e6b010eab9c03760610b1d366e816d1e1aabbee9a8c045d599e352ec581c6d1","roadmap":"HopfRinow","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6"}-->
# Status: HopfRinow

This file documents the status of the HopfRinow roadmap up until `5d07c80` (2026-12-25T02:19:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All five layers and both worked examples are complete, from the reconciled Riemannian distance through the Hopf–Rinow equivalence to its corollaries, and so is the nondegenerate Levi-Civita theory. The Myers–Steenrod smoothness theorem, which the README places outside its requirements, is also in the tree. The one open question we know of lies beyond the roadmap's scope: the first variation of length at curves whose velocity vanishes somewhere.

### Named results

- **The Hopf–Rinow theorem** — on a connected finite-dimensional smooth boundaryless Riemannian manifold with its Riemannian distance, five conditions are equivalent: the exponential map at one point is defined everywhere, the manifold is proper, it is metrically complete, it is geodesically complete, and it satisfies do Carmo's compact-exhaustion condition ([`TauCeti.Manifold.tfae_expDomain_eq_univ`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Geodesic/HopfRinow.html#TauCeti.Manifold.tfae_expDomain_eq_univ)).
- **The Myers–Steenrod smoothness theorem** — every metric equivalence between smooth boundaryless Riemannian manifolds is smooth, so it is a smooth Riemannian isometry ([`IsometryEquiv.contMDiff`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Isometry/Smooth.html#IsometryEquiv.contMDiff)).
- **The Gauss lemma** — on its natural domain, the differential of the exponential map preserves inner products with the radial direction ([`TauCeti.Manifold.inner_mfderiv_riemannianExp_radial`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Geodesic/Gauss/Basic.html#TauCeti.Manifold.inner_mfderiv_riemannianExp_radial)).
- **The variational characterization of geodesics** — for 2 ≤ n ≤ ∞, a Cⁿ curve is critical for energy among fixed-endpoint Cⁿ variations exactly when it is a geodesic on the open interval ([`TauCeti.Manifold.isEnergyCritical_iff_isGeodesicCurveOn`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Geodesic/FirstVariation.html#TauCeti.Manifold.isEnergyCritical_iff_isGeodesicCurveOn)).
- **Finite regularity of geodesics** — for a `C^k` metric on a `C^m` manifold with `n + 1 ≤ k` and `n + 2 ≤ m`, every geodesic is `C^(n + 2)` on its parameter set ([`TauCeti.Manifold.IsGeodesicCurveOn.contMDiffOn_of_le`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Geodesic/Smoothness.html#TauCeti.Manifold.IsGeodesicCurveOn.contMDiffOn_of_le)).

### Notable definitions and infrastructure

- The **exponential map** is built from maximal geodesics of the smooth spray. Its domain is open and star-shaped at the zero vector, and its local inverse gives the normal coordinates on which the Gauss lemma and the minimization arguments rest ([`TauCeti.Manifold.riemannianExp`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Geodesic/Exponential.html#TauCeti.Manifold.riemannianExp)).
- The **maximal integral curve** underlies the flow ([`maximalIntegralCurve`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/IntegralCurve/Maximal.html#maximalIntegralCurve)). It satisfies the flow law, and a uniform positive existence time makes a vector field complete ([`TauCeti.isCompleteVectorField_of_exists_isMIntegralCurveOn`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Flow/Complete.html#TauCeti.isCompleteVectorField_of_exists_isMIntegralCurveOn)). Its uniqueness and rest-point results ask for `C¹` regularity of the field only along the curve in question, not everywhere.
- The **nondegenerate Levi-Civita connection** covers indefinite signatures. The Koszul construction is torsion-free, metric compatible, unique and smooth, natural, and it restricts to open submanifolds. Its first variation over a parameter family of metrics is in the tree ([`TauCeti.Manifold.ContMDiffNondegenerateMetric.leviCivitaConnection`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/LeviCivita/Nondegenerate/Existence.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.leviCivitaConnection)).

### Roadmap coverage

**Layers 0–4 are done, and both worked examples, flat space and the open unit ball, are established.** Layer 0 reconciles the piecewise-C¹ and C¹ distances through corner smoothing, path surgery, restriction to open submanifolds, arc-length reparametrization and lower semicontinuity of length. Layer 1 supplies the spray, the smooth flow with a uniform existence time, maximal intervals with their flow law, the regularity of geodesics, the exponential map and the nondegenerate connection theory. Layer 2 supplies normal neighbourhoods, the Gauss lemma, the rigidity of minimizers and energy criticality. Layer 3 proves the full equivalence and the existence of minimizing segments. Layer 4 supplies the compactness corollary without connectedness, the length-space and geodesic-space interfaces, geodesic rays on complete noncompact manifolds, and transport by Riemannian isometries, which Myers–Steenrod extends to metric isometries.

## The frontier

- **First variation of length at singular curves** — the length formula is proved for C² families whose central curve has constant speed or nonzero velocity throughout ([`TauCeti.Manifold.hasDerivAt_toReal_pathELength`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/FirstVariation/Length/Basic.html#TauCeti.Manifold.hasDerivAt_toReal_pathELength)). Curves with stationary points are not covered. The second variation of length is proved for constant-speed curves and geodesics ([`TauCeti.Manifold.hasDerivAt_deriv_toReal_pathELength`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/SecondVariation/Length.html#TauCeti.Manifold.hasDerivAt_deriv_toReal_pathELength)), and it also needs a regular central curve. All of this lies beyond the roadmap's requirements.
