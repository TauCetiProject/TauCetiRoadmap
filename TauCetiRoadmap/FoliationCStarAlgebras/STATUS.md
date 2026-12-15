<!--tauceti-status:v1 {"roadmap":"FoliationCStarAlgebras","to_sha":"51781f97055ac92adb859626970950eefba37125","ts":"2026-12-13T05:56:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer Fo1","remaining":"existence of slidings, homotopy invariance and functoriality of germs; foliation good covers; the holonomy pseudogroup and holonomy groups","state":"partial"},{"id":"Layer Fo2","remaining":"the holonomy groupoid, its Lie groupoid structure and Winkelnkemper's criterion; only the pseudogroup quasi-analyticity facts exist","state":"partial"},{"id":"Layer Fo3","state":"untouched"},{"id":"Layer Fo4","state":"untouched"},{"id":"Layer Fo5","state":"untouched"},{"id":"Layer Fo6","state":"untouched"},{"id":"Layer Fo7","state":"untouched"}],"readme_sha":"f728f11fe97ad126fbd8d9ad0b25b5d8df37ed2d5620e16b47ff78607bf2c650","roadmap":"FoliationCStarAlgebras","to_sha":"51781f97055ac92adb859626970950eefba37125"}-->
# Status: FoliationCStarAlgebras

This file documents the status of the FoliationCStarAlgebras roadmap up until `51781f9` (2026-12-13T05:56:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer Fo1 is partial. Foliation charts, plaques, transversals and slidings exist, and the holonomy germ of a sliding is now unique, but slidings have not been shown to exist. Fo2 has only the pseudogroup half of Winkelnkemper's criterion. The holonomy groupoid and everything in Fo3–Fo7 have not begun.

### Named results

- **Uniqueness of holonomy germs**: two slidings of the same leafwise path to a transversal have endpoint maps with the same germ at the starting point. This makes the holonomy germ well defined once a sliding exists ([`IsSliding.germ_eq_of_isSliding`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Foliation/Holonomy.html#TauCeti.Foliation.IsSliding.germ_eq_of_isSliding)).
- **Existence of foliation charts**: every point of a foliated manifold modelled on a finite-dimensional space without boundary lies in a foliation chart ([`exists_isFoliationChart`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Foliation/Chart.html#TauCeti.Foliation.exists_isFoliationChart)).
- **The plaque argument**: a curve tangent to the foliation that stays in a chart stays in the plaque where it starts ([`IsFoliationChart.mapsTo_plaque_of_tangent`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Foliation/Chart.html#TauCeti.Foliation.IsFoliationChart.mapsTo_plaque_of_tangent)).
- **Analytic pseudogroups are quasi-analytic**: a pseudogroup of maps that are analytic on their sources is quasi-analytic at every point. This is the analytic case of Winkelnkemper's criterion ([`isQuasiAnalyticAt_of_analyticOnNhd`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/StructureGroupoid/QuasiAnalytic.html#TauCeti.isQuasiAnalyticAt_of_analyticOnNhd)).
- **The smooth pseudogroup of the line is not quasi-analytic**: a translate of the flat shift shows that it fails to be quasi-analytic at every point ([`not_isQuasiAnalyticAt_contDiffGroupoid`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/StructureGroupoid/QuasiAnalytic.html#TauCeti.not_isQuasiAnalyticAt_contDiffGroupoid)).

### Notable definitions and infrastructure

- **Transversals**: a [transversal](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Foliation/Transversal.html#TauCeti.Foliation.IsTransversal) is an embedding whose differential is complementary to the leaves, and its dimension is the codimension. Near any of its points, the transverse coordinate of a chart is [injective on it](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Foliation/Transversal.html#TauCeti.Foliation.IsFoliationChart.exists_mem_nhds_injOn_snd_comp). That injectivity is what pins down the endpoint of a sliding.
- **Slidings**: a [sliding](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Foliation/Sliding.html#TauCeti.Foliation.IsSliding) is a continuous family of leafwise paths between two transversals. Its endpoint map is continuous, and nearby slid paths share the base path's transverse coordinate chart by chart. Its germ is the holonomy germ.
- **The flat shift**: the [flat shift](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/FlatShift.html#TauCeti.flatShift) is a smooth diffeomorphism of ℝ that is the identity on the negative reals but not near `0`. It is the one-sided holonomy that Fo6.4 is to suspend.

### Roadmap coverage

**Fo1 is partial.**

- **Fo1.1** has foliation charts, plaques lying in leaves, the plaque argument, compatibility of transverse coordinates on chart overlaps, and (complete) transversals. It lacks the foliation good cover, the Hilsum–Skandalis family of disjoint transversals and charts adapted to a given transversal. The tree's `SmoothGoodCover` is a cover by contractible sets, not this.
- **Fo1.2** has the sliding notion, uniqueness of the germ, and computed slidings: the constant path slides with the identity, and parallel affine transversals of a linear foliation give translations, the lines of slope θ among them. It lacks existence of slidings, homotopy invariance, functoriality and change of transversal.
- **Fo1.3** is untouched.

**Fo2 is partial only nominally.** The two pseudogroup deductions of Fo2.3 hold, but Fo2.1, Fo2.2 and the criterion itself are untouched.

**Fo3–Fo7 are untouched.**

## The frontier

- **Existence of slidings (Fo1.2).** Every leafwise path should have a sliding with a smooth endpoint map. Chart existence, the plaque argument and the new fact that horizontal segments in flat coordinates pull back to leafwise paths are the ingredients: slide plaque by plaque along a chain of charts.
- **Homotopy invariance and functoriality of holonomy (Fo1.2).** Leafwise homotopic paths should have the same germ. Germs should compose under concatenation with the README's reparametrization, invert under reversal, and change by plaque projections when the transversal changes.
- **Good covers and complete transversal families (Fo1.1).** Foliation charts still have to be shrunk transversally into a countable locally finite atlas whose plaques meet at most once. The second countability of Fo2.2 depends on this.
- **The holonomy pseudogroup and holonomy groups (Fo1.3).** The pseudogroup as a `StructureGroupoid` needs only the rest of Fo1.2. Holonomy groups on `π₁` of a leaf need the manifold structure on leaves, which `Suggested.lean` records as missing.
- **The holonomy groupoid (Fo2.1–Fo2.2).** `Suggested.lean` says there is no Lie groupoid carrier, but the tree index now has [`IsLieGroupoid`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Groupoid/Basic.html#TauCeti.IsLieGroupoid) and a topological counterpart, so that blocker looks lifted. It is not established here whether that carrier admits the non-Hausdorff arrow manifolds that `Hol(M,F)` needs.
