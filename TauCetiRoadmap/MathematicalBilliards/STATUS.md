<!--tauceti-status:v1 {"roadmap":"MathematicalBilliards","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8","ts":"2026-12-29T08:54:21Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the curvature criterion (§1.2)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"Birkhoff's graph theorem (§5.3) and its billiard corollaries; Birkhoff–Fathi (§5.2) is proved","state":"partial"},{"id":"Layer 6","remaining":"the second, minimax periodic orbit (§6.4)","state":"partial"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","remaining":"invariance of μ_P under the flow (§8.3) and continuity of the flow on ℝ × X_P (§8.2)","state":"partial"},{"id":"Layer 9","remaining":"invariant directions and non-ergodicity of rational tables (§9.3)","state":"partial"},{"id":"Layer 10","remaining":"directional flows (§10.4), the classification part of §10.5, and §§10.6–10.13","state":"partial"},{"id":"Layer 11","remaining":"the translation structure on S_P (§11.2), Euler characteristic and genus (§11.3), the unfolding conjugacy (§11.4)","state":"partial"},{"id":"Layer 12","remaining":"§12.6 for rational tables and π/n tables; the flat-torus case is proved","state":"partial"}],"readme_sha":"4d6d27387620a5b100b77aeb6b3f9dabe261ffcd29d13d5523ed568253b38988","roadmap":"MathematicalBilliards","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8"}-->
# Status: MathematicalBilliards

This file documents the status of the MathematicalBilliards roadmap up until `6eb5ff9` (2026-12-29T08:54:21Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The convex billiard has reached its first summits for every `C¹` table: the invariant measure `sin δ dδ ds`, the twist property, non-wandering, and Birkhoff's periodic orbit of every type `(p, q)`. Birkhoff's graph theorem now has all of its main inputs, including the Birkhoff–Fathi theorem, but the graph theorem itself is not yet proved. The polygonal billiard flow exists, without its invariant measure. Layers 2, 3, 4 and 7 are done and every other layer is partial.

### Named results

- **The invariant measure of the billiard ball map**: for every convex table of class `C¹`, the billiard map preserves `sin δ dδ ds` ([`measurePreserving_billiardMap`](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/ConvexTable/InvariantMeasure.html#TauCeti.ConvexTable.measurePreserving_billiardMap)).
- **Birkhoff's periodic orbits**: for `0 < p < q`, every convex table has a periodic orbit of type `(p, q)`, given by an inscribed configuration of maximal perimeter ([`exists_isPeriodicConfiguration_isMaxOn`](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/ConvexTable/MaximalOrbit.html#TauCeti.ConvexTable.exists_isPeriodicConfiguration_isMaxOn)).
- **The Birkhoff–Fathi theorem on invariant regions**: let a homeomorphism of a half-open annulus have a lift that deviates the verticals, and let an invariant open region of non-wandering points be homeomorphic to `S¹ × [0, 1)`. Then the frontier of that region is the graph of a continuous function ([`exists_continuousMap_frontier_eq_graph`](https://taucetiproject.org/docs/TauCeti/Dynamics/Annulus/InvariantRegion/BirkhoffFathi.html#TauCeti.exists_continuousMap_frontier_eq_graph)).
- **The angle criterion for rational tables**: the reflection group of a table with holes is finite exactly when any two side directions differ by a rational multiple of `π` ([`finite_reflectionGroup_iff`](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/PolygonalTable/ReflectionGroup.html#TauCeti.PolygonalTable.finite_reflectionGroup_iff)). For a simple polygon, finiteness means every interior angle is a rational multiple of `π`. The group is then dihedral of [order `2N`, with `N` the lcm of the angle denominators](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/PolygonalTable/ReflectionGroup/InteriorAngle.html#TauCeti.PolygonalTable.natCard_reflectionGroup_ofSimplePolygon_of_interiorAngle).
- **The eigenfunction criterion for weak mixing**: a measure-preserving flow is weakly mixing exactly when every eigenfunction is almost everywhere constant ([`isWeaklyMixing_iff_forall_eigenfunction`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/Action/WeakMixing/Diagonal.html#MeasureTheory.Measure.isWeaklyMixing_iff_forall_eigenfunction)). It shows that [linear flows on flat tori are not weakly mixing](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/FlatTorusFlow.html#TauCeti.FlatTorusFlow.not_isWeaklyMixing).

### Notable definitions and infrastructure

- **The billiard ball map and oriented lines** ([`billiardHomeomorph`](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/ConvexTable/BilliardMap.html#TauCeti.ConvexTable.billiardHomeomorph)): the map on `(s, δ)` is built from the oriented-line homeomorphism, which [carries the phase measure to `dθ ⊗ dc`](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/ConvexTable/OrientedLine/Measure.html#TauCeti.ConvexTable.measurePreserving_orientedLineHomeomorph).
- **The polygonal billiard flow** ([`instAddActionRealPhaseSpace`](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/PolygonalTable/Flow.html#TauCeti.PolygonalTable.instAddActionRealPhaseSpace)): an action of `ℝ` on `Z_P`. It is jointly measurable, fixes the Borel, Liouville-null [singular set](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/PolygonalTable/SingularSet.html#TauCeti.PolygonalTable.liouville_singularSet_eq_zero), and is [reversible](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/PolygonalTable/Flow.html#TauCeti.PolygonalTable.PhaseSpace.flip_vadd).
- **Translation surfaces and flat area** ([`TranslationSurface`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Translation/Surface.html#TauCeti.TranslationSurface)): a compact surface with cone points and a translation atlas, carrying a [unique flat area](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Translation/Area.html#TauCeti.TranslationSurface.existsUnique_area).

### Roadmap coverage

Layers 2, 3, 4 and 7 are done; the other eight are partial:

- Layer 1 lacks only the curvature criterion (§1.2).
- Layer 5 has §5.1, the Birkhoff–Fathi theorem (§5.2), rotation numbers and the circular table. It lacks Birkhoff's graph theorem (§5.3) and its billiard corollaries. The Lipschitz refinement is proved only for curves already known to be graphs.
- Layer 6 lacks only the second orbit (§6.4).
- Layer 8 has the singular set and the flow as a measurable, reversible action. It lacks the invariance of `μ_P` (§8.3) and the continuity of the flow on `ℝ × X_P` (§8.2).
- Layer 9 has §§9.1–9.2, with the roadmap's checks, and lacks non-ergodicity (§9.3).
- Layer 10 has §§10.1–10.3 and, from §10.5, the flat torus and its area. Directional flows (§10.4) and §§10.6–10.13 have not been started.
- Layer 11 has `S_P` as a connected Hausdorff space and the cell count behind the genus formula. It lacks §§11.2–11.4.
- Layer 12 has §§12.1–12.5 and the torus case of §12.6.

## The frontier

- **Birkhoff's graph theorem (§5.3)**: Birkhoff–Fathi, the [half-open annulus theorem](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Conformal/Jordan/Annulus.html#TauCeti.IsJordanCurve.exists_homeomorph_sphere_prod_Ico), the fact that the lower side of an invariant curve is a half-open annulus, and the [Lipschitz bound for invariant graphs](https://taucetiproject.org/docs/TauCeti/Dynamics/TwistMap/OpenStrip/InvariantGraph.html#TauCeti.IsOpenStripInvariantGraph.lipschitzWith_of_forall_le) are all in place. Still to do is the assembly: apply Birkhoff–Fathi to the lower boundary circle together with the lower side, identify the frontier with the curve, and then derive the `C¹` and `C²` billiard corollaries.
- **Liouville invariance of the polygonal flow (§8.3)**: show that `μ_P` is invariant under every time-`t` map. Also prove continuity of the flow on the regular states (§8.2).
- **Non-ergodicity of rational tables (§9.3)**: the invariant function `Re((conj d · v)^N)` and the invariant sets `M_θ` remain. Blocked by §8.3; the rational half of §12.6 waits on it.
- **The Katok–Zemlyakov surface as a translation surface (§§11.2–11.4)**: the charts across the sides, the cone angles, the genus and the unfolding conjugacy remain; the conjugacy also needs §10.4.
- **The second Birkhoff orbit (§6.4)**: the minimax critical point of the perimeter on a configuration space known to be homotopy equivalent to a circle. It needs the cup-length bound of SymplecticGeometry/IntegrableSystems §5.4.
