<!--tauceti-status:v1 {"roadmap":"MathematicalBilliards","to_sha":"c3634970602cfda496efbee292a0eebe0784534c","ts":"2026-12-15T19:26:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the curvature criterion (1.2)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"non-wandering for C1 tables; proved for C2, and the C1 invariant measure it needs has landed","state":"partial"},{"id":"Layer 5","remaining":"Birkhoff-Fathi (5.2), the graph theorem (5.3), strictness at equal rational rotation numbers","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"interior angles and the angle-sum formula of 7.1","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"the angle criterion (9.2) and non-ergodicity of rational tables (9.3)","state":"partial"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","remaining":"S_P as a compact translation surface, its Euler characteristic, and the unfolding conjugacy","state":"partial"},{"id":"Layer 12","remaining":"12.6 for rational tables and pi/n tables; the flat-torus case is proved","state":"partial"}],"readme_sha":"ea4e1b370ac462bd4cc4d200d67b45781a3c8c2acf786c60fd86f55d8bbf7970","roadmap":"MathematicalBilliards","to_sha":"c3634970602cfda496efbee292a0eebe0784534c"}-->
# Status: MathematicalBilliards

This file documents the status of the MathematicalBilliards roadmap up until `c363497` (2026-12-15T19:26:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The convex billiard map and its invariant measure are complete: `sin δ dδ ds` is preserved for every `C¹` table, so Layers 2 and 3 are done. For weak mixing, only the applications to rational tables remain. Birkhoff's graph theorem, Birkhoff periodic orbits, the polygonal billiard flow and translation surfaces have not begun.

### Named results

- **The invariant measure of the billiard ball map**: for every convex table of class `C¹`, the billiard map preserves `sin δ dδ ds` ([`measurePreserving_billiardMap`](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/ConvexTable/InvariantMeasure.html#TauCeti.ConvexTable.measurePreserving_billiardMap)). The proof is derivative-free and goes through oriented lines, so it covers tables whose billiard map is not `C¹`. A second proof for `C²` tables comes from the [Jacobian `sin δ / sin δ₁`](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/ConvexTable/Jacobian.html#TauCeti.ConvexTable.det_fderiv_billiardLift).
- **The billiard map is a twist map**: for every convex table, the billiard lift extends to a positive twist lift of the closed strip ([`isTwistLift_closedBilliardLift`](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/ConvexTable/TwistLift.html#TauCeti.ConvexTable.isTwistLift_closedBilliardLift)). For `C²` tables every point of the closed cylinder is also [non-wandering](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/ConvexTable/NonwanderingSet.html#TauCeti.ConvexTable.nonwanderingSet_closedBilliardHomeomorph). Together these are the hypotheses of Birkhoff's graph theorem.
- **The eigenfunction criterion for weak mixing**: a measure-preserving flow is weakly mixing exactly when every eigenfunction is almost everywhere constant ([`isWeaklyMixing_iff_forall_eigenfunction`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/Action/WeakMixing/Koopman.html#MeasureTheory.Measure.isWeaklyMixing_iff_forall_eigenfunction)).
- **The multiplier property of weak mixing**: the product of a weakly mixing flow with an ergodic flow is ergodic ([`ergodicVAdd_prod`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/Action/WeakMixing/Product.html#MeasureTheory.Measure.IsWeaklyMixing.ergodicVAdd_prod)).
- **Linear flows on flat tori are not weakly mixing**: for a discrete subgroup `Λ` of `ℂ` and a nonzero velocity, a dual-lattice mode is a non-constant eigenfunction of the flow `z ↦ z + tθ` on `ℂ/Λ` ([`FlatTorusFlow.not_isWeaklyMixing`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/FlatTorusFlow.html#TauCeti.FlatTorusFlow.not_isWeaklyMixing)).

### Notable definitions and infrastructure

- **The billiard ball map and oriented lines** ([`billiardHomeomorph`](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/ConvexTable/BilliardMap.html#TauCeti.ConvexTable.billiardHomeomorph)): the map on `(s, δ)` is built from the [oriented-line homeomorphism](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/ConvexTable/OrientedLine/Basic.html#TauCeti.ConvexTable.orientedLineHomeomorph), which [carries the phase measure to `dθ ⊗ dc`](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/ConvexTable/OrientedLine/Measure.html#TauCeti.ConvexTable.measurePreserving_orientedLineHomeomorph). This is the mechanism of the `C¹` invariance proof.
- **Polygonal phase space and trajectories**: the phase space is [`PolygonalTable.PhaseSpace`](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/PhaseSpace.html#TauCeti.PolygonalTable.PhaseSpace), with its Liouville measure. Trajectories that avoid vertices [make finitely many reflections in bounded time](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/PolygonalTable/FiniteReflections.html#TauCeti.PolygonalTable.PointsInward.tendsto_collisionTime_atTop), which is the input the billiard flow of Layer 8 needs.
- **Mirror structures and their unfolding** ([`MirrorStructure.Unfolding`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupAction/MirrorStructure.html#TauCeti.MirrorStructure.Unfolding)): copies of a region indexed by a group and glued along mirrors. They come with the [cell count behind the genus formula](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/UnfoldingCount.html#TauCeti.MirrorStructure.sum_card_fiber_polygon_of_angles), the combinatorial skeleton of the Katok–Zemlyakov surface.

### Roadmap coverage

Layers 2 and 3 are done. Layers 1, 4, 5, 7, 9, 11 and 12 are partial:

- Layer 1 lacks only the curvature criterion (§1.2).
- Layer 4 proves non-wandering only for `C²` tables. The `C¹` case is now unblocked.
- Layer 5 has rotation numbers for invariant graphs and the circular table, but not Birkhoff–Fathi (§5.2) or the graph theorem (§5.3).
- Layer 7 has trajectories with finitely many reflections in bounded time. The interior angles and the angle-sum formula of §7.1 do not appear in the index.
- Layer 9 has §9.1, including the [dihedral classification](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/ReflectionGroup.html#TauCeti.Billiard.exists_mulEquiv_dihedralGroup_reflectionGroup), but not the angle criterion (§9.2) or non-ergodicity (§9.3).
- Layer 11 has only the abstract unfolding and its cell count.
- Layer 12 has §§12.1–12.5 and the torus case of §12.6.

Layers 6, 8 and 10 are untouched.

## The frontier

- **Non-wandering for every `C¹` table (§4.4)**: drop the `C²` hypothesis from [`nonwanderingSet_closedBilliardHomeomorph`](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/ConvexTable/NonwanderingSet.html#TauCeti.ConvexTable.nonwanderingSet_closedBilliardHomeomorph). The `C¹` invariant measure, the [full support of the phase measure](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/ConvexTable/PhaseMeasure.html#TauCeti.phaseMeasure_pos_of_isOpen) and the [recurrence lemma](https://taucetiproject.org/docs/TauCeti/Dynamics/NonwanderingSet.html#MeasureTheory.MeasurePreserving.nonwanderingSet_eq_univ) are all in place.
- **The polygonal billiard flow (Layer 8)**: the singular set `Σ`, Borel and `μ_P`-null, then the flow with its group law, joint measurability and invariant Liouville measure. §9.3, the Katok–Zemlyakov conjugacy and the rest of §12.6 all depend on it.
- **Birkhoff's graph theorem**: its hypotheses hold for the billiard map. Still missing are the Birkhoff–Fathi theorem on invariant regions (§5.2) and the annulus theorem from GeometricTopology §2.3.
- **Rational tables are not weakly mixing (rest of §12.6)**: the billiard-flow statements need §9.3. The `π/n` case also needs the Katok–Zemlyakov surface as a flat torus (§§10.5, 11.3–11.4).
- **Angles of polygonal tables**: interior angles, the angle sum (§7.1) and the angle criterion for finite reflection groups (§9.2). The unfolding's genus count currently takes the angles as a hypothesis.
