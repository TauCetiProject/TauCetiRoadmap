<!--tauceti-status:v1 {"roadmap":"MathematicalBilliards","to_sha":"4cd3b42a25e85719b5cd4cc31e3d3e82a40dfc91","ts":"2026-12-23T19:49:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the curvature criterion (§1.2)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"the Birkhoff–Fathi theorem (§5.2) and Birkhoff's graph theorem (§5.3)","state":"partial"},{"id":"Layer 6","remaining":"the second, minimax periodic orbit (§6.4)","state":"partial"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","remaining":"the billiard flow as an action of ℝ (§8.2) and invariance of μ_P with reversibility (§8.3)","state":"partial"},{"id":"Layer 9","remaining":"invariant directions and non-ergodicity of rational tables (§9.3)","state":"partial"},{"id":"Layer 10","remaining":"directional flows (§10.4), the classification part of §10.5, and §§10.6–10.13","state":"partial"},{"id":"Layer 11","remaining":"the translation structure on S_P (§11.2), Euler characteristic and genus (§11.3), the unfolding conjugacy (§11.4)","state":"partial"},{"id":"Layer 12","remaining":"§12.6 for rational tables and π/n tables; the flat-torus case is proved","state":"partial"}],"readme_sha":"4d6d27387620a5b100b77aeb6b3f9dabe261ffcd29d13d5523ed568253b38988","roadmap":"MathematicalBilliards","to_sha":"4cd3b42a25e85719b5cd4cc31e3d3e82a40dfc91"}-->
# Status: MathematicalBilliards

This file documents the status of the MathematicalBilliards roadmap up until `4cd3b42` (2026-12-23T19:49:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The convex billiard is complete through its first summits for every `C¹` table: the invariant measure `sin δ dδ ds`, the twist property, non-wandering, and Birkhoff's periodic orbit of every type `(p, q)`. Layers 2, 3, 4 and 7 are done. Every other layer is partial. The main open items are Birkhoff's graph theorem, the polygonal billiard flow and the Katok–Zemlyakov surface as a translation surface.

### Named results

- **The invariant measure of the billiard ball map**: for every convex table of class `C¹`, the billiard map preserves `sin δ dδ ds` ([`measurePreserving_billiardMap`](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/ConvexTable/InvariantMeasure.html#TauCeti.ConvexTable.measurePreserving_billiardMap)). The proof is derivative-free.
- **The billiard map meets the hypotheses of Birkhoff's graph theorem**: for every convex table, the billiard lift extends to a positive twist lift of the closed strip ([`isTwistLift_closedBilliardLift`](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/ConvexTable/TwistLift.html#TauCeti.ConvexTable.isTwistLift_closedBilliardLift)). For every `C¹` table, every point of the closed cylinder is non-wandering ([`nonwanderingSet_closedBilliardHomeomorph`](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/ConvexTable/NonwanderingSet.html#TauCeti.ConvexTable.nonwanderingSet_closedBilliardHomeomorph)).
- **Birkhoff's periodic orbits**: for `0 < p < q`, every convex table has a periodic orbit of type `(p, q)`, given by an inscribed configuration of maximal perimeter ([`exists_isPeriodicConfiguration_isMaxOn`](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/ConvexTable/MaximalOrbit.html#TauCeti.ConvexTable.exists_isPeriodicConfiguration_isMaxOn)). For coprime `p` and `q`, its least period is `q` ([`minimalPeriod_billiardMap`](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/ConvexTable/PeriodicConfiguration.html#TauCeti.ConvexTable.IsPeriodicConfiguration.minimalPeriod_billiardMap)).
- **The angle criterion for rational tables**: the reflection group of a polygonal table, with or without holes, is finite exactly when any two side directions differ by a rational multiple of `π` ([`finite_reflectionGroup_iff`](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/PolygonalTable/ReflectionGroup.html#TauCeti.PolygonalTable.finite_reflectionGroup_iff)). For simple polygons its order is also computed.
- **The eigenfunction criterion for weak mixing**: a measure-preserving flow is weakly mixing exactly when every eigenfunction is almost everywhere constant ([`isWeaklyMixing_iff_forall_eigenfunction`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/Action/WeakMixing/Koopman.html#MeasureTheory.Measure.isWeaklyMixing_iff_forall_eigenfunction)). Applied to dual-lattice modes, it shows that [linear flows on flat tori are not weakly mixing](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/FlatTorusFlow.html#TauCeti.FlatTorusFlow.not_isWeaklyMixing).

### Notable definitions and infrastructure

- **The billiard ball map and oriented lines** ([`billiardHomeomorph`](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/ConvexTable/BilliardMap.html#TauCeti.ConvexTable.billiardHomeomorph)): the map on `(s, δ)` is built from the oriented-line homeomorphism, which [carries the phase measure to `dθ ⊗ dc`](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/ConvexTable/OrientedLine/Measure.html#TauCeti.ConvexTable.measurePreserving_orientedLineHomeomorph).
- **The polygonal singular set**: the states whose trajectory meets a vertex or runs along a side form a [Borel](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/PolygonalTable/SingularSet.html#TauCeti.PolygonalTable.measurableSet_singularSet), [Liouville-null](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/PolygonalTable/SingularSet.html#TauCeti.PolygonalTable.liouville_singularSet_eq_zero) set. Trajectories are [jointly Borel](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/PolygonalTable/Measurable.html#TauCeti.PolygonalTable.measurable_trajectory), and regular ones satisfy [the group law in forward time](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/PolygonalTable/ForwardRegular.html#TauCeti.PolygonalTable.IsForwardRegular.trajectory_add).
- **Translation surfaces and flat area** ([`TranslationSurface`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Translation/Surface.html#TauCeti.TranslationSurface)): a compact surface with finitely many cone points and a translation atlas off them. It is a Riemann surface and carries a [unique flat area](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Translation/Area.html#TauCeti.TranslationSurface.existsUnique_area).

### Roadmap coverage

Layers 2, 3, 4 and 7 are done. The other eight layers are partial:

- Layer 1 lacks only the curvature criterion (§1.2).
- Layer 5 has §5.1 (including the two sides of an invariant curve), rotation numbers and the circular table. It lacks Birkhoff–Fathi (§5.2) and the graph theorem (§5.3).
- Layer 6 has §§6.1–6.3 and lacks the second orbit (§6.4).
- Layer 8 has the singular set (§8.1). It lacks the flow (§8.2) and the invariance of `μ_P` (§8.3).
- Layer 9 has §§9.1–9.2 and lacks non-ergodicity (§9.3).
- Layer 10 has §§10.1–10.3. Of §10.5 it has only the flat torus and its area. Directional flows (§10.4) and §§10.6–10.13 are not there.
- Layer 11 has `S_P` as a connected Hausdorff space, compact when `G` is finite, and the cell count behind the genus formula. It lacks the translation structure (§11.2), the Euler characteristic (§11.3) and the unfolding conjugacy (§11.4).
- Layer 12 has §§12.1–12.5 and the torus case of §12.6.

## The frontier

- **The polygonal billiard flow (§§8.2–8.3)**: the singular set, forward trajectories and their measurability are in place. Still missing are the action of `ℝ` on `Z_P` that is the identity on `Σ`, its joint measurability, the invariance of `μ_P` and reversibility. §9.3, §11.4 and the rest of §12.6 all depend on it.
- **Non-ergodicity of rational tables (§9.3)**: the invariant function `Re((conj d · v)^N)` and the invariant sets `M_θ` remain. The blocker is §8.3.
- **The Katok–Zemlyakov surface as a translation surface (§§11.2–11.4)**: both `S_P` and the translation-surface structure now exist. What remains is the charts across the sides, the cone angles, the genus, and the unfolding conjugacy, which also needs the directional flows of §10.4.
- **The second Birkhoff orbit (§6.4)**: this is the minimax critical point of the perimeter on `D_{p,q}/Γ`. That space is already known to be homotopy equivalent to a circle. The proof needs the cup-length bound of SymplecticGeometry/IntegrableSystems §5.4.
- **Birkhoff's graph theorem (§§5.2–5.3)**: its hypotheses hold for every `C¹` table, and the two sides of an invariant curve are in place. Still missing are the Birkhoff–Fathi theorem on invariant regions and the annulus theorem from GeometricTopology §2.3.
