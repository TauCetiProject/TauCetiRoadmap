<!--tauceti-status:v1 {"roadmap":"FoliationCStarAlgebras","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer Fo1","remaining":"existence, uniqueness and homotopy invariance of holonomy germs; good covers; the holonomy pseudogroup and holonomy groups","state":"partial"},{"id":"Layer Fo2","remaining":"the holonomy groupoid, its Lie groupoid structure, and Winkelnkemper's criterion; only pseudogroup quasi-analyticity facts exist","state":"partial"},{"id":"Layer Fo3","state":"untouched"},{"id":"Layer Fo4","state":"untouched"},{"id":"Layer Fo5","state":"untouched"},{"id":"Layer Fo6","state":"untouched"},{"id":"Layer Fo7","state":"untouched"}],"readme_sha":"7ae6f9e137ae17f7ae029f500bb169dfc6bc2229a760ad6a7ef51bfa74f0fccb","roadmap":"FoliationCStarAlgebras","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: FoliationCStarAlgebras

This file documents the status of the FoliationCStarAlgebras roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer Fo1 is partial. Foliation charts, plaques and transversals exist, and slidings of leafwise paths are defined, but holonomy germs have not been constructed yet. For Fo2, only the pseudogroup half of the Hausdorffness criterion has landed. Neither the holonomy groupoid nor anything from Fo3–Fo7 has been started.

### Named results

- **Existence of foliation charts** — every point of a foliated manifold modelled on a finite-dimensional space without boundary lies in a foliation chart, with values in any product of the right dimensions ([`exists_isFoliationChart`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Foliation/Chart.html#TauCeti.Foliation.exists_isFoliationChart)).
- **The plaque argument** — a curve tangent to the foliation that stays in the domain of a foliation chart stays in the plaque where it starts ([`IsFoliationChart.mapsTo_plaque_of_tangent`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Foliation/Chart.html#TauCeti.Foliation.IsFoliationChart.mapsTo_plaque_of_tangent)).
- **Holonomy of the lines of slope θ** — in ℝ², the leaf segment from the vertical axis to the line `{1} × ℝ` slides through parallel segments with endpoint map `v ↦ v + θ` ([`isSliding_slope`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Foliation/Sliding.html#TauCeti.Foliation.isSliding_slope)).
- **Analytic pseudogroups are quasi-analytic** — a pseudogroup of maps analytic on their sources is quasi-analytic at every point; this is the analytic case of Winkelnkemper's criterion ([`isQuasiAnalyticAt_of_analyticOnNhd`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/StructureGroupoid/QuasiAnalytic.html#TauCeti.isQuasiAnalyticAt_of_analyticOnNhd)).
- **The smooth pseudogroup of the line is not quasi-analytic** — for every finite or infinite smoothness order, a translate of the flat shift shows that the pseudogroup fails to be quasi-analytic at every point ([`not_isQuasiAnalyticAt_contDiffGroupoid`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/StructureGroupoid/QuasiAnalytic.html#TauCeti.not_isQuasiAnalyticAt_contDiffGroupoid)).

### Notable definitions and infrastructure

- **Transversals** — a [transversal](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Foliation/Transversal.html#TauCeti.Foliation.IsTransversal) is an embedding whose differential is complementary to the leaves, and a [complete transversal](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Foliation/Transversal.html#TauCeti.Foliation.IsCompleteTransversal) meets every leaf. Its dimension is the codimension of the foliation, and transversality reduces to a disjointness condition in the complementary dimension. These are the objects that holonomy germs, holonomy pseudogroups and the étale reductions of Fo3 and Fo5 are defined on.
- **Slidings** — a [sliding](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Foliation/Sliding.html#TauCeti.Foliation.IsSliding) of a [leafwise path](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Foliation/Leaf.html#TauCeti.Foliation.IsLeafwisePath) is a continuous family of leafwise paths between two transversals. Its endpoint map moves points along the leaves and is continuous, and its germ is meant to become the holonomy germ.
- **The flat shift** — the [flat shift](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/FlatShift.html#TauCeti.flatShift) is a smooth diffeomorphism of ℝ. It is the identity near each negative point but not near `0`, and it is not analytic at `0`. It is the one-sided holonomy that the non-Hausdorff example of Fo6.4 will suspend.

### Roadmap coverage

**Layer Fo1 is partial.**

- Fo1.1 has foliation charts, plaques lying in leaves, the plaque argument and (complete) transversals. It lacks the good countable atlas, the Hilsum–Skandalis family of disjoint transversals, and charts adapted to a given transversal.
- Fo1.2 has the sliding notion and its computed check. It lacks existence of slidings, uniqueness and homotopy invariance of the germ, functoriality and change of transversal.
- Fo1.3 is untouched.

**Layer Fo2 is partial only nominally.** Two of the Fo2.3 deductions hold at the level of pseudogroups: analytic implies quasi-analytic, and the flat shift breaks quasi-analyticity. Fo2.1, Fo2.2 and the criterion itself are untouched.

**Layers Fo3–Fo7 are untouched.**

## The frontier

- **Existence of slidings (Fo1.2).** Every leafwise path should have a sliding with a smooth endpoint map. The plaque argument and the chart existence now supply the ingredients: cover the path by a chain of foliation charts and slide plaque by plaque.
- **Uniqueness and homotopy invariance of holonomy germs (Fo1.2).** Two slidings should have endpoint maps with the same germ, and leafwise homotopic paths should have the same germ. Functoriality under concatenation, which needs the reparametrization convention of the README, comes next.
- **Good covers and complete transversal families (Fo1.1).** The remaining work is to shrink foliation charts transversally into a countable locally finite atlas whose plaques meet at most once. The second countability of Fo2.2 depends on this.
- **The holonomy pseudogroup and holonomy groups (Fo1.3).** The pseudogroup as a `StructureGroupoid` needs only Fo1.2. The roadmap's `Suggested.lean` records that holonomy groups on `π₁` of a leaf need the manifold structure on leaves from DifferentialGeometry 4.4, which `TauCeti.Foliation.leaf`, a subset of `M`, does not carry.
- **The holonomy groupoid (Fo2.1–Fo2.2).** `Suggested.lean` records that no topological or Lie groupoid carrier from LieGroupoidsPoisson §G0.0/§G0.2 is available. Fo2–Fo4 cannot be stated as written until there is one.
