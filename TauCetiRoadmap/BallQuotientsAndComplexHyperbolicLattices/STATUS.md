<!--tauceti-status:v1 {"roadmap":"BallQuotientsAndComplexHyperbolicLattices","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189","ts":"2026-12-28T18:21:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Ad vs the supplier's Ad on sl(n+1) (1.2); comparison of P = N⋊(M×A) with the supplier's minimal parabolic datum (1.5)","state":"partial"},{"id":"Layer 2","remaining":"uniqueness of invariant Kähler forms up to a constant (2.3); n = 1 comparison with the half-plane metric (2.2)","state":"partial"},{"id":"Layer 3","remaining":"totally geodesic complex submanifolds through a point and their classification (3.2, 3.3)","state":"partial"},{"id":"Layer 4","remaining":"horoball displacement estimates (4.2), parabolic vs loxodromic in discrete groups (4.3), Margulis lemma (4.4), discrete groups fixing a boundary point (4.5)","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"cusp structure theorem (6.1), finite presentation (6.2), neat lattices in PU(1,n) (6.4)","state":"partial"},{"id":"Layer 7","remaining":"the analytic space of the quotient, torsion-free quotients as Kähler manifolds, finite quotients, n = 1; only freeness of torsion-free actions is proved","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"}],"readme_sha":"507bf8a896cced0061e5253a1317c21f1e4919da09e277571499c34b3f03443b","roadmap":"BallQuotientsAndComplexHyperbolicLattices","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189"}-->
# Status: BallQuotientsAndComplexHyperbolicLattices

This file documents the status of the BallQuotientsAndComplexHyperbolicLattices roadmap up until `1473730` (2026-12-28T18:21:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 5, lattices in PU(1, n) and the volume of their quotients, is done. Layer 2 is now done apart from two small items, and Layers 1, 3 and 4 are partial but largely in place: the group and its boundary, sub-balls, and the classification of isometries. Of Layer 6 only Selberg's lemma is proved, Layer 7 has a single ingredient, and Layers 8–12 have not begun.

### Named results

- **PU(1, n) is the automorphism group of the ball**: a map is a biholomorphism of the ball exactly when it is the fractional linear map of an element of U(1, n), unique in PU(1, n) ([`biholomorphic_ball_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IndefiniteUnitaryGroup/Biholomorphism.html#TauCeti.Matrix.indefiniteUnitaryGroup.biholomorphic_ball_iff)). These maps are also exactly the holomorphic isometries of the complex hyperbolic metric ([`exists_unitaryToIsom_eq_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/Ball/Isometry.html#TauCeti.ComplexUnitBall.exists_unitaryToIsom_eq_iff)).
- **The curvature of the ball**: the holomorphic sectional curvature is −2, the sectional curvatures lie in [−2, −1/2], and the curvature tensor is −1/2 times the Fubini–Study tensor ([`curvatureFourTensor_eq_smul_fubiniStudy`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/Ball/Curvature.html#TauCeti.ComplexUnitBall.curvatureFourTensor_eq_smul_fubiniStudy)). The metric is Kähler–Einstein, with Ricci tensor −(n + 1)g ([`ricciTensor_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/Ball/Curvature.html#TauCeti.ComplexUnitBall.ricciTensor_eq)).
- **The classification of isometries**: every nontrivial element is exactly one of elliptic, parabolic or loxodromic ([`isElliptic_or_isParabolic_or_isLoxodromic`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IndefiniteUnitaryGroup/Classification/Basic.html#TauCeti.Matrix.ProjectiveIndefiniteUnitaryGroup.isElliptic_or_isParabolic_or_isLoxodromic)). The loxodromic elements are exactly those of positive translation length.
- **Lattices are the discrete groups whose quotients have finite volume**: for the Haar measure normalised by the invariant volume, the covolume is the volume of the quotient of the ball ([`isLattice_iff_discreteTopology_and_covolume_ball_lt_top`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IndefiniteUnitaryGroup/Covolume.html#TauCeti.Matrix.ProjectiveIndefiniteUnitaryGroup.isLattice_iff_discreteTopology_and_covolume_ball_lt_top)).
- **Selberg's lemma in eigenvalue form**: over any field, a finitely generated linear group has a normal subgroup of finite index in which the eigenvalues of each element generate a group with no nontrivial root of unity ([`selberg_lemma`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Neat/Selberg.html#TauCeti.selberg_lemma)). In characteristic zero that subgroup is torsion-free.

### Notable definitions and infrastructure

- **The ball as a Kähler manifold** ([`kahlerForm`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/Ball/KahlerForm.html#TauCeti.ComplexUnitBall.kahlerForm)): ω = −i∂∂̄ log(1 − ‖x‖²) is a closed, invariant Kähler form. Its volume is [2ⁿ(1 − ‖x‖²)^−(n+1) times Lebesgue measure](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/Ball/Volume.html#TauCeti.ComplexUnitBall.riemannianVolume_eq_withDensity), and the covolume theorems are stated in it.
- **The ball as a complete Riemannian manifold**: the Riemannian distance [is the closed-form `ballDist`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/Ball/Distance.html#TauCeti.ComplexUnitBall.riemannianEDist_eq_ofReal_ballDist), closed balls are compact, and [any two points are joined by a unique geodesic](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/Ball/Geodesic.html#TauCeti.ComplexUnitBall.existsUnique_isGeodesicCurve), a U(1, n)-translate of a radial line.
- **Sub-balls** ([`IsSubBall`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IndefiniteUnitaryGroup/SubBall/Basic.html#TauCeti.IsSubBall)): these are the nonempty affine sections of the ball, and PU(1, n) acts transitively on those of each dimension. The stabiliser of a sub-ball [maps onto PU(1, m) with compact kernel](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IndefiniteUnitaryGroup/SubBall/Restriction.html#TauCeti.IsSubBall.exists_continuous_surjective_isCompact_ker). The fixed set of an element with an interior fixed point is a proper sub-ball.

### Roadmap coverage

- **Layer 5 is done.**
- **Layer 2 is done except for two items.**
  - §2.3 lacks the uniqueness of invariant Kähler forms up to a constant.
  - §2.2 lacks the n = 1 comparison with the half-plane metric (dx² + dy²)/(2y²).
  - §§2.1, 2.4 and 2.5 are done.
- **Layer 1 is done except for two comparisons with the supplier**: Ad against the adjoint representation on 𝔰𝔩ₙ₊₁ (§1.2), and P = N ⋊ (M × A) against the minimal parabolic datum (§1.5).
- **Layer 3 is partial.** §§3.1 and 3.4 are done. The totally geodesic statements (§§3.2–3.3) have not started.
- **Layer 4 is partial.**
  - §4.1 is done.
  - §4.2 has displacement bounds but not the horoball estimate.
  - §§4.3–4.5 have not started.
- **Layer 6 is partial.** §6.3 is done. §§6.1, 6.2 and 6.4 (cusps, finite presentation, neat lattices) have not started.
- **Layer 7 is partial**: only the freeness of torsion-free discrete actions is proved.
- **Layers 8–12 are untouched.**

## The frontier

- **Invariant Kähler forms (§2.3)**: show that every G-invariant Kähler form is cω with c > 0. That closes Layer 2, apart from the n = 1 comparison.
- **Horoball displacement estimates (§4.2)**: show that the points a parabolic element fixing ∞ moves by less than ε lie in a horoball. Also show that a vertical translation displaces by √2 arcsinh(|t|/(2ρ)).
- **Parabolic against loxodromic (§4.3)**: show that in a discrete group these share no fixed point, so cusp stabilisers lie in M·N.
- **The Margulis lemma (§4.4)**: this needs the Zassenhaus neighbourhood and the covering argument. A Zassenhaus commutator bound, the properness of the orbit map and a Margulis lemma for Fuchsian groups are already in the tree.
- **Totally geodesic subvarieties (§§3.2–3.3)**: prove that a sub-ball is determined by a point and its tangent space there, then prove the classification. Geodesic completeness and unique geodesics are now available. The second fundamental form comes from RiemannianGeometry.
