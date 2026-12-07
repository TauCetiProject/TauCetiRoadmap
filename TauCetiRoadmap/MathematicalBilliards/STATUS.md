<!--tauceti-status:v1 {"roadmap":"MathematicalBilliards","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4","ts":"2026-12-06T04:36:03Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the curvature criterion (1.2)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"measure preservation for every C1 table via oriented lines; proved for C2 tables","state":"partial"},{"id":"Layer 4","remaining":"non-wandering for C1 tables, which waits on the C1 invariant measure; proved for C2","state":"partial"},{"id":"Layer 5","remaining":"Birkhoff-Fathi (5.2), the graph theorem (5.3), strictness at equal rational rotation numbers","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"finitely many reflections on bounded time intervals for general polygon trajectories","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"the angle criterion (9.2) and non-ergodicity of rational tables (9.3)","state":"partial"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","remaining":"S_P as a compact translation surface, its Euler characteristic, and the unfolding conjugacy","state":"partial"},{"id":"Layer 12","remaining":"12.6: tori and rational tables are not weakly mixing","state":"partial"}],"readme_sha":"4130cb5f2f6bffa63fc9dc25e295038f6a1c961598117a0d61fdc7c5c8f55e87","roadmap":"MathematicalBilliards","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4"}-->
# Status: MathematicalBilliards

This file documents the status of the MathematicalBilliards roadmap up until `c84fe6f` (2026-12-06T04:36:03Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The convex billiard map is complete in the roadmap's `(s, δ)` coordinates. The first main theorem, invariance of `sin δ dδ ds`, is proved for tables of class `C²` but not yet for every `C¹` table. Weak mixing lacks only its applications. Polygonal and rational tables are partial: there is a phase space, trajectories, dihedral reflection groups and an abstract unfolding, but no flow. Birkhoff's graph theorem, Birkhoff periodic orbits and translation surfaces have not begun.

### Named results

- **The invariant measure of the billiard ball map** — for a convex table of class `C²`, the billiard map of the phase cylinder preserves `sin δ dδ ds` ([`measurePreserving_billiardMap`](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/ConvexTable/InvariantMeasure.html#TauCeti.ConvexTable.measurePreserving_billiardMap)). The proof uses the Jacobian `sin δ / sin δ₁`, so the README's derivative-free version for `C¹` tables is still open.
- **The billiard map is a twist map** — for every convex table, the billiard lift extends to a positive twist lift of the closed strip `ℝ × [0, π]` ([`isTwistLift_closedBilliardLift`](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/ConvexTable/TwistLift.html#TauCeti.ConvexTable.isTwistLift_closedBilliardLift)). For `C²` tables, every point of the closed cylinder is also [non-wandering](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/ConvexTable/NonwanderingSet.html#TauCeti.ConvexTable.nonwanderingSet_closedBilliardHomeomorph). These are the hypotheses of Birkhoff's graph theorem.
- **The eigenfunction criterion for weak mixing** — a measure-preserving flow is weakly mixing exactly when every eigenfunction is almost everywhere constant ([`isWeaklyMixing_iff_forall_eigenfunction`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/Action/WeakMixing/Koopman.html#MeasureTheory.Measure.isWeaklyMixing_iff_forall_eigenfunction)).
- **The multiplier property of weak mixing** — the product of a weakly mixing flow with an ergodic flow is ergodic ([`ergodicVAdd_prod`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/Action/WeakMixing/Product.html#MeasureTheory.Measure.IsWeaklyMixing.ergodicVAdd_prod)).
- **Finite reflection groups are dihedral** — if the side reflections of a family of directions, two of them non-parallel, generate a finite group, it is dihedral of order `2N` with `N ≥ 2` ([`exists_mulEquiv_dihedralGroup_reflectionGroup`](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/ReflectionGroup.html#TauCeti.Billiard.exists_mulEquiv_dihedralGroup_reflectionGroup)).

### Notable definitions and infrastructure

- **The billiard ball map in `(s, δ)`** ([`billiardHomeomorph`](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/ConvexTable/BilliardMap.html#TauCeti.ConvexTable.billiardHomeomorph)) — built from the [oriented lines](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/ConvexTable/OrientedLine.html#TauCeti.ConvexTable.orientedLineHomeomorph) through the table, with orientation reversal and time reversal. This is the setting for the derivative-free proof of invariance.
- **The polygonal phase space** ([`PolygonalTable.PhaseSpace`](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/PhaseSpace.html#TauCeti.PolygonalTable.PhaseSpace)) — states modulo reflection at sides, with the [Liouville probability measure](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/PhaseSpace.html#TauCeti.PolygonalTable.liouville). The billiard flow of Layer 8 will act on this space.
- **Mirror structures and their unfolding** ([`MirrorStructure.Unfolding`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupAction/MirrorStructure.html#TauCeti.MirrorStructure.Unfolding)) — copies of a region indexed by a group and glued along mirrors. It comes with isotropy groups, fibre counts and the [cell count behind the genus formula](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/UnfoldingCount.html#TauCeti.MirrorStructure.sum_card_fiber_polygon_of_angles). It is the combinatorial skeleton of the Katok–Zemlyakov surface.

### Roadmap coverage

Layer 2 is done, including the comparison with the `cos δ` coordinates. Layers 1, 3, 4, 5, 7, 9, 11 and 12 are partial:

- Layer 1 lacks only the curvature criterion (§1.2).
- Layer 3 has the chord length, exactness, the Jacobian and `phaseMeasure`, but proves measure preservation only for `C²` tables.
- Layer 4 has everything except non-wandering for `C¹` tables, which waits on Layer 3.
- Layer 5 has rotation numbers for invariant graphs and the circular table, but not the Birkhoff–Fathi theorem (§5.2), the graph theorem (§5.3) or strictness at equal rational rotation numbers.
- Layer 7 has the carrier, `Z_P`, `μ_P` and trajectories up to vertex accumulation. Finiteness of reflections on bounded time intervals is not yet stated.
- Layer 9 has §9.1, but not the angle criterion (§9.2) or non-ergodicity (§9.3).
- Layer 11 has only the abstract unfolding and its cell count.
- Layer 12 lacks only §12.6.

Layers 6, 8 and 10 are untouched.

## The frontier

- **Invariant measure for every `C¹` table** — prove [`measurePreserving_billiardMap`](https://taucetiproject.org/docs/TauCeti/Dynamics/Billiard/ConvexTable/InvariantMeasure.html#TauCeti.ConvexTable.measurePreserving_billiardMap) without the `C²` hypothesis by the oriented-line route of §3.3. The oriented-line homeomorphism, the fact that `I ∘ T` reverses lines, and measurability for `C¹` tables are in place. This would also give non-wandering for every table.
- **Tori and rational tables are not weakly mixing (§12.6)** — the criteria are proved, and an example already shows that torus modes are non-constant eigenfunctions. The torus statement needs to be stated and proved. The rational-table statements wait on §9.3, and so on the flow.
- **Birkhoff's graph theorem** — the twist lift and the non-wandering hypotheses now hold. What remains is the Birkhoff–Fathi theorem on invariant regions (§5.2) and the annulus theorem from GeometricTopology §2.3.
- **The polygonal billiard flow** — next are finitely many reflections on bounded time intervals, combining vertex accumulation with the corner bound, then the null singular set and the flow with its invariant Liouville measure (Layer 8). §9.3, the Katok–Zemlyakov conjugacy and §12.6 depend on it.
- **Birkhoff periodic orbits** — Layer 6 is untouched. The second orbit (§6.4) waits on the cup-length bound of SymplecticGeometry/IntegrableSystems I5.4.
