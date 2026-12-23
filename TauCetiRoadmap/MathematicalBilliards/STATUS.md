<!--tauceti-status:v1 {"roadmap":"MathematicalBilliards","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the curvature criterion (§1.2)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"wandering open sets and wandering domains (§4.5); non-wandering is proved for every C¹ table","state":"partial"},{"id":"Layer 5","remaining":"Birkhoff-Fathi (§5.2) and Birkhoff's graph theorem (§5.3)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"interior angles and the angle-sum formula of §7.1","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"the angle criterion (§9.2) and non-ergodicity of rational tables (§9.3)","state":"partial"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","remaining":"S_P as a compact translation surface, its Euler characteristic, and the unfolding conjugacy","state":"partial"},{"id":"Layer 12","remaining":"§12.6 for rational tables and π/n tables; the flat-torus case is proved","state":"partial"}],"readme_sha":"4d6d27387620a5b100b77aeb6b3f9dabe261ffcd29d13d5523ed568253b38988","roadmap":"MathematicalBilliards","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: MathematicalBilliards

This file documents the status of the MathematicalBilliards roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** For every `C¹` convex table, the convex billiard map, its invariant measure `sin δ dδ ds`, the twist property and non-wandering are all complete. So Layers 2 and 3 are done, and Layer 4 lacks only the section on wandering open sets. For weak mixing, only the applications to rational tables remain. Birkhoff's graph theorem, Birkhoff periodic orbits, the polygonal billiard flow and translation surfaces have not been started.

### Named results

- **The invariant measure of the billiard ball map**: for every convex table of class `C¹`, the billiard map preserves `sin δ dδ ds` ([`measurePreserving_billiardMap`](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/ConvexTable/InvariantMeasure.html#TauCeti.ConvexTable.measurePreserving_billiardMap)). The proof is derivative-free and goes through oriented lines, so it covers tables whose billiard map is not `C¹`.
- **The billiard map satisfies the hypotheses of Birkhoff's graph theorem**: for every convex table, the billiard lift extends to a positive twist lift of the closed strip ([`isTwistLift_closedBilliardLift`](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/ConvexTable/TwistLift.html#TauCeti.ConvexTable.isTwistLift_closedBilliardLift)). For every `C¹` table, every point of the closed cylinder is also non-wandering ([`nonwanderingSet_closedBilliardHomeomorph`](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/ConvexTable/NonwanderingSet.html#TauCeti.ConvexTable.nonwanderingSet_closedBilliardHomeomorph)).
- **The eigenfunction criterion for weak mixing**: a measure-preserving flow is weakly mixing exactly when every eigenfunction is almost everywhere constant ([`isWeaklyMixing_iff_forall_eigenfunction`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/Action/WeakMixing/Koopman.html#MeasureTheory.Measure.isWeaklyMixing_iff_forall_eigenfunction)).
- **The multiplier property of weak mixing**: the product of a weakly mixing flow with an ergodic flow is ergodic ([`ergodicVAdd_prod`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/Action/WeakMixing/Product.html#MeasureTheory.Measure.IsWeaklyMixing.ergodicVAdd_prod)).
- **Linear flows on flat tori are not weakly mixing**: for a discrete subgroup `Λ` of `ℂ` and a nonzero velocity, a dual-lattice mode is a non-constant eigenfunction of the flow `z ↦ z + tθ` on `ℂ/Λ` ([`FlatTorusFlow.not_isWeaklyMixing`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/FlatTorusFlow.html#TauCeti.FlatTorusFlow.not_isWeaklyMixing)).

### Notable definitions and infrastructure

- **The billiard ball map and oriented lines** ([`billiardHomeomorph`](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/ConvexTable/BilliardMap.html#TauCeti.ConvexTable.billiardHomeomorph)): the map on `(s, δ)` is built from the oriented-line homeomorphism, which [carries the phase measure to `dθ ⊗ dc`](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/ConvexTable/OrientedLine/Measure.html#TauCeti.ConvexTable.measurePreserving_orientedLineHomeomorph). The phase measure is finite and [has full support](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/ConvexTable/PhaseMeasure.html#TauCeti.instIsOpenPosMeasurePhaseMeasureOn), which turns invariance into recurrence.
- **Polygonal phase space and trajectories**: the phase space is [`PolygonalTable.PhaseSpace`](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/PhaseSpace.html#TauCeti.PolygonalTable.PhaseSpace), with its Liouville measure. Trajectories that avoid vertices [make finitely many reflections in bounded time](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/PolygonalTable/FiniteReflections.html#TauCeti.PolygonalTable.PointsInward.tendsto_collisionTime_atTop), which is the input the billiard flow of Layer 8 needs.
- **Mirror structures and their unfolding** ([`MirrorStructure.Unfolding`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupAction/MirrorStructure.html#TauCeti.MirrorStructure.Unfolding)): copies of a region indexed by a group and glued along mirrors. They come with the [cell count behind the genus formula](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/UnfoldingCount.html#TauCeti.MirrorStructure.sum_card_fiber_polygon_of_angles), which is the combinatorial skeleton of the Katok–Zemlyakov surface.

### Roadmap coverage

Layers 2 and 3 are done. Layers 1, 4, 5, 7, 9, 11 and 12 are partial:

- Layer 1 lacks only the curvature criterion (§1.2).
- Layer 4 has §§4.1–4.4, with non-wandering for every `C¹` table. Nothing in the index realises §4.5, on wandering open sets and wandering domains.
- Layer 5 has rotation numbers for invariant graphs and the circular table. It does not have Birkhoff–Fathi (§5.2) or the graph theorem (§5.3).
- Layer 7 lacks the interior angles and the angle-sum formula of §7.1.
- Layer 9 has §9.1, including the [dihedral classification](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/ReflectionGroup.html#TauCeti.Billiard.exists_mulEquiv_dihedralGroup_reflectionGroup). It does not have the angle criterion (§9.2) or non-ergodicity (§9.3).
- Layer 11 has only the abstract unfolding and its cell count.
- Layer 12 has §§12.1–12.5 and the torus case of §12.6.

Layers 6, 8 and 10 are untouched.

## The frontier

- **Wandering open sets (§4.5)**: the definition of wandering open sets and wandering domains is still missing. So are the characterisation by pairwise disjoint images for homeomorphisms, and the fact that the non-wandering set is the complement of their union. All of it is elementary, on top of the existing [`nonwanderingSet`](https://taucetiproject.org/docs/TauCeti/Dynamics/NonwanderingSet.html#TauCeti.nonwanderingSet).
- **The polygonal billiard flow (Layer 8)**: this needs the singular set `Σ`, Borel and `μ_P`-null, and then the flow with its group law, joint measurability and invariant Liouville measure. §9.3, the Katok–Zemlyakov conjugacy and the rest of §12.6 all depend on it.
- **Birkhoff's graph theorem**: its hypotheses now hold for the billiard map of every `C¹` table. Still missing are the Birkhoff–Fathi theorem on invariant regions (§5.2) and the annulus theorem from GeometricTopology §2.3.
- **Rational tables are not weakly mixing (rest of §12.6)**: the billiard-flow statements need §9.3. The `π/n` case also needs the Katok–Zemlyakov surface as a flat torus (§§10.5, 11.3–11.4).
- **Angles of polygonal tables**: this covers the interior angles, the angle sum (§7.1) and the angle criterion for finite reflection groups (§9.2). The unfolding's genus count currently takes the angles as a hypothesis.
