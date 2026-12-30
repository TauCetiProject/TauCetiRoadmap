<!--tauceti-status:v1 {"roadmap":"CoarseGeometryOfGroupsDictionary","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"named quasi-geodesic segments, rays and lines with their checks (1.3); closure of coarse embeddings and equivalences under closeness (1.6)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the 4.2 checks; identifying the free-group boundary with the ends of the Cayley tree (4.3)","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"the coned-off Cayley graph check that fineness cannot be dropped (6.2)","state":"partial"},{"id":"Layer 7","remaining":"multiplication operators have propagation zero","state":"partial"}],"readme_sha":"1de298ef4c54f35e9b4f13406d4ea87a8f6c244daf49b9b645c3cb9403d74861","roadmap":"CoarseGeometryOfGroupsDictionary","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: CoarseGeometryOfGroupsDictionary

This file documents the status of the CoarseGeometryOfGroupsDictionary roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Geometric actions (Layer 2), hyperbolic spaces and their boundaries (Layer 3) and convergence actions (Layer 5) are done. So are ends, the free-group boundary and relatively hyperbolic groups in all three forms. Four layers are partial, each for a few named gaps: named quasi-geodesics and closeness for coarse embeddings, the quasiconvexity checks, one fineness check, and multiplication operators. Nothing is untouched.

### Named results

- **The characterisation of geometric actions** — on a nonempty proper pseudometric space, an isometric action is metrically proper and cobounded exactly when it is properly discontinuous and cocompact ([`isGeometricAction_iff`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/GroupAction/Geometric.html#TauCeti.isGeometricAction_iff)). A subgroup then acts geometrically [exactly when it has finite index](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/GroupAction/Geometric.html#TauCeti.IsGeometricAction.subgroup_iff_finiteIndex).
- **Gromov and Rips hyperbolicity agree** — Gromov's inequality with constant δ gives [3δ-slim geodesic triangles](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/Hyperbolic/Slim.html#Metric.IsHyperbolicWith.isRipsHyperbolicWith_three_mul) in any space. In a geodesic space, δ-slim triangles [give Gromov's inequality with constant 3δ](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/Hyperbolic/Slim.html#Metric.IsRipsHyperbolicWith.isHyperbolicWith_three_mul).
- **The Gromov boundary of a free group is the space of infinite reduced words** — for any free basis, finite or infinite, the identification is an equivariant homeomorphism under which basic neighbourhoods are cylinder sets ([`homeomorphGromovBoundary`](https://taucetiproject.org/docs/TauCeti/Geometry/Group/Hyperbolic/Boundary/FreeGroup.html#Group.Generators.homeomorphGromovBoundary)). In rank one this gives a two-point ∂ℤ.
- **Free products are relatively hyperbolic** — a free product of finitely many groups is hyperbolic relative to its infinite factors ([`isHyperbolicRelativeToFamily_coprod_coprodI_freeGroup`](https://taucetiproject.org/docs/TauCeti/Geometry/Group/RelativelyHyperbolic/FreeProduct.html#Group.isHyperbolicRelativeToFamily_coprod_coprodI_freeGroup)).
- **Cocompact cellular actions** — a cellular action on a Hausdorff CW complex is cocompact exactly when it has finitely many orbits of cells ([`isCocompactAction_iff`](https://taucetiproject.org/docs/TauCeti/Topology/CWComplex/Classical/CellAction/Cocompact.html#TauCeti.IsCellularAction.isCocompactAction_iff)). For the trivial group, this says a CW complex is [compact exactly when it has finitely many cells](https://taucetiproject.org/docs/TauCeti/Topology/CWComplex/Classical/Finite.html#Topology.CWComplex.isCompact_iff_finite).

### Notable definitions and infrastructure

- **The Gromov bordification and the visual boundary.** [`Metric.GromovBordification`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/Hyperbolic/Boundary/Bordification.html#Metric.GromovBordification) carries the extended Gromov product and the Gromov topology. The [visual boundary](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/VisualBoundary/Basic.html#Metric.VisualBoundary) is geodesic rays up to asymptoty. In a hyperbolic space it [maps injectively](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/VisualBoundary/GromovBoundary.html#Metric.VisualBoundary.toGromovBoundary_injective) into the Gromov boundary.
- **Relative hyperbolicity in three forms.** There is a graph form, [`Group.IsHyperbolicRelativeTo`](https://taucetiproject.org/docs/TauCeti/Geometry/Group/RelativelyHyperbolic/Basic.html#Group.IsHyperbolicRelativeTo), and a family form. The dynamical form, [`Group.IsDynamicallyHyperbolicRelativeTo`](https://taucetiproject.org/docs/TauCeti/Geometry/Group/RelativelyHyperbolic/Dynamical.html#Group.IsDynamicallyHyperbolicRelativeTo), comes from a geometrically finite convergence action. Conjugation invariance is proved for all of them. Two elementary pairs are settled: hyperbolic groups are hyperbolic relative to ∅, and an infinite group is hyperbolic relative to itself in the graph form but never in the dynamical one.
- **The number of ends** [`Group.Generators.numberOfEnds`](https://taucetiproject.org/docs/TauCeti/Geometry/Group/Ends/Basic.html#Group.Generators.numberOfEnds) can be computed by [counting infinite complementary components](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Ends/Basic.html#SimpleGraph.card_end_eq_iSup). With it, ℤ has two ends, ℤ² one, and free groups of rank at least two infinitely many.

### Roadmap coverage

**Layers 2, 3 and 5 are done.** Layer 2 now includes cellular actions. Layer 3 now includes the visual boundary with its ℝ and Poincaré-disc checks.

**Layer 1 is partial.** Ends (1.5) are done. Quasi-geodesics (1.3) have integer sampling and the floor extension, stated for quasi-isometric embeddings of ℤ and ℝ, and the x + sin x constants. There is still no named notion of a quasi-geodesic segment, ray or line, and no rescaled-segment check. The 1.6 statement that a map close to a coarse embedding or coarse equivalence is one was not found.

**Layer 4 is partial.** Hyperbolic groups (4.1) and the quasiconvexity API (4.2) are done. The boundary of a hyperbolic group (4.3) is done except that the free-group boundary is not identified with the ends of the Cayley tree. The 4.2 checks were not found: cyclic and normal subgroups of the free group, the diagonal of ℤ², and 2ℤ in ℤ.

**Layer 6 is partial** only for the coned-off check that fineness cannot be dropped.

**Layer 7 is partial**: multiplication operators having propagation zero was not found.

## The frontier

- **The quasiconvexity checks (4.2)**: show that ⟨a⟩ is 0-quasiconvex in the free group and that the normal closure of a is not quasiconvex. Show that the diagonal of ℤ² depends on the generators, and that 2ℤ ≤ ℤ is 1- but not 0-quasiconvex.
- **Multiplication operators (7.1)**: show that multiplication by a bounded function has propagation zero.
- **Quasi-geodesics (1.3)**: name quasi-geodesic segments, rays and lines, restrict them to subintervals, and prove the rescaled-segment and ℤ²-axis checks. Integer sampling and the floor extension are already there.
- **Closeness for coarse maps (1.6)**: a map close to a bornologous map, a coarse embedding or a coarse equivalence is one of the same kind.
- **The coned-off check (6.2)**: show that the coned-off Cayley graph of ℤ² relative to ℤ × 0 is not fine, although it satisfies the other conditions of the graph form. The graph itself already exists.
