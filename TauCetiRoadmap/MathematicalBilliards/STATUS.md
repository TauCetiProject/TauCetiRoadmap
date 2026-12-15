<!--tauceti-status:v1 {"roadmap":"MathematicalBilliards","to_sha":"b8a530d2d3fb062f4c05a3e895534b31f477cb63","ts":"2026-12-12T23:08:36Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the curvature criterion (1.2)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"measure preservation for every C1 table via oriented lines; proved for C2 tables","state":"partial"},{"id":"Layer 4","remaining":"non-wandering for C1 tables, which waits on the C1 invariant measure; proved for C2","state":"partial"},{"id":"Layer 5","remaining":"Birkhoff-Fathi (5.2), the graph theorem (5.3), strictness at equal rational rotation numbers","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"interior angles and the angle-sum formula of 7.1","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"the angle criterion (9.2) and non-ergodicity of rational tables (9.3)","state":"partial"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","remaining":"S_P as a compact translation surface, its Euler characteristic, and the unfolding conjugacy","state":"partial"},{"id":"Layer 12","remaining":"12.6 for rational tables and pi/n tables; the flat-torus case is proved","state":"partial"}],"readme_sha":"4662d4ca5dd4a090599764b826a66686d9e8e53beefb2ef66752884ea42081a1","roadmap":"MathematicalBilliards","to_sha":"b8a530d2d3fb062f4c05a3e895534b31f477cb63"}-->
# Status: MathematicalBilliards

This file documents the status of the MathematicalBilliards roadmap up until `b8a530d` (2026-12-12T23:08:36Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The convex billiard map is complete in the roadmap's `(s, δ)` coordinates. The first main theorem, invariance of `sin δ dδ ds`, holds for `C²` tables but not yet for every `C¹` table. Weak mixing now lacks only its rational-table applications. Polygonal tables have trajectories with finitely many reflections in bounded time, but no flow yet. Birkhoff's graph theorem, Birkhoff periodic orbits, the polygonal flow and translation surfaces have not begun.

### Named results

- **The invariant measure of the billiard ball map**: for a convex table of class `C²`, the billiard map preserves `sin δ dδ ds` ([`measurePreserving_billiardMap`](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/ConvexTable/InvariantMeasure.html#TauCeti.ConvexTable.measurePreserving_billiardMap)). The proof uses the Jacobian `sin δ / sin δ₁`, so the README's derivative-free version for `C¹` tables is still open.
- **The billiard map is a twist map**: for every convex table, the billiard lift extends to a positive twist lift of the closed strip ([`isTwistLift_closedBilliardLift`](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/ConvexTable/TwistLift.html#TauCeti.ConvexTable.isTwistLift_closedBilliardLift)). For `C²` tables every point of the closed cylinder is also [non-wandering](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/ConvexTable/NonwanderingSet.html#TauCeti.ConvexTable.nonwanderingSet_closedBilliardHomeomorph). Together these are the hypotheses of Birkhoff's graph theorem.
- **The eigenfunction criterion for weak mixing**: a measure-preserving flow is weakly mixing exactly when every eigenfunction is almost everywhere constant ([`isWeaklyMixing_iff_forall_eigenfunction`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/Action/WeakMixing/Koopman.html#MeasureTheory.Measure.isWeaklyMixing_iff_forall_eigenfunction)).
- **The multiplier property of weak mixing**: the product of a weakly mixing flow with an ergodic flow is ergodic ([`ergodicVAdd_prod`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/Action/WeakMixing/Product.html#MeasureTheory.Measure.IsWeaklyMixing.ergodicVAdd_prod)).
- **Linear flows on flat tori are not weakly mixing**: for a discrete subgroup `Λ` of `ℂ` and a nonzero velocity, the flow `z ↦ z + tθ` on `ℂ/Λ` is not weakly mixing for any nonzero finite invariant measure, because a dual-lattice mode is a non-constant eigenfunction ([`FlatTorusFlow.not_isWeaklyMixing`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/FlatTorusFlow.html#TauCeti.FlatTorusFlow.not_isWeaklyMixing)).

### Notable definitions and infrastructure

- **The billiard ball map in `(s, δ)`** ([`billiardHomeomorph`](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/ConvexTable/BilliardMap.html#TauCeti.ConvexTable.billiardHomeomorph)): it is built from the [oriented lines](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/ConvexTable/OrientedLine.html#TauCeti.ConvexTable.orientedLineHomeomorph) through the table, with orientation reversal and time reversal. This is the setting for the derivative-free proof of invariance.
- **Polygonal phase space and trajectories**: the phase space is [`PolygonalTable.PhaseSpace`](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/PhaseSpace.html#TauCeti.PolygonalTable.PhaseSpace), with its [Liouville probability measure](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/PhaseSpace.html#TauCeti.PolygonalTable.liouville). Trajectories that avoid vertices [make finitely many reflections in bounded time](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/PolygonalTable/FiniteReflections.html#TauCeti.PolygonalTable.PointsInward.tendsto_collisionTime_atTop). This is the input the billiard flow of Layer 8 needs.
- **Mirror structures and their unfolding** ([`MirrorStructure.Unfolding`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupAction/MirrorStructure.html#TauCeti.MirrorStructure.Unfolding)): copies of a region indexed by a group and glued along mirrors. It comes with the [cell count behind the genus formula](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/UnfoldingCount.html#TauCeti.MirrorStructure.sum_card_fiber_polygon_of_angles), the combinatorial skeleton of the Katok–Zemlyakov surface.

### Roadmap coverage

Layer 2 is done. Layers 1, 3, 4, 5, 7, 9, 11 and 12 are partial:

- Layer 1 lacks only the curvature criterion (§1.2).
- Layer 3 proves measure preservation only for `C²` tables.
- Layer 4 lacks non-wandering for `C¹` tables, which waits on Layer 3.
- Layer 5 has rotation numbers for invariant graphs and the circular table, but not Birkhoff–Fathi (§5.2) or the graph theorem (§5.3).
- Layer 7 now has finitely many reflections on bounded intervals and the half-disc structure near sides. The interior angles `α_v` and the angle-sum formula of §7.1 do not appear in the index.
- Layer 9 has §9.1, including the [dihedral classification](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/ReflectionGroup.html#TauCeti.Billiard.exists_mulEquiv_dihedralGroup_reflectionGroup), but not the angle criterion (§9.2) or non-ergodicity (§9.3).
- Layer 11 has only the abstract unfolding and its cell count.
- Layer 12 has §§12.1–12.5 and the torus statement of §12.6; the rational-table statements remain.

Layers 6, 8 and 10 are untouched.

## The frontier

- **The polygonal billiard flow (Layer 8)**: finite reflections are now proved. Next is the singular set `Σ`, Borel and `μ_P`-null, then the flow with its group law, joint measurability and invariant Liouville measure. §9.3, the Katok–Zemlyakov conjugacy and the rest of §12.6 all depend on it.
- **Invariant measure for every `C¹` table**: prove [`measurePreserving_billiardMap`](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/ConvexTable/InvariantMeasure.html#TauCeti.ConvexTable.measurePreserving_billiardMap) without the `C²` hypothesis, by the oriented-line route of §3.3. This would also give non-wandering for every table.
- **Birkhoff's graph theorem**: its hypotheses hold for the billiard map. The Birkhoff–Fathi theorem on invariant regions (§5.2) and the annulus theorem from GeometricTopology §2.3 remain.
- **Rational tables are not weakly mixing (rest of §12.6)**: the torus case is done. The billiard-flow statements need §9.3. The `π/n` case also needs the Katok–Zemlyakov surface as a flat torus (§§10.5, 11.3–11.4).
- **Angles of polygonal tables**: interior angles, the angle sum `(n − 2 + 2h)π` (§7.1) and the angle criterion for finite reflection groups (§9.2). The unfolding's genus count currently takes the angles as a hypothesis.
