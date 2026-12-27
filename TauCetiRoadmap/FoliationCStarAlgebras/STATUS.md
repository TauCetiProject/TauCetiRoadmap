<!--tauceti-status:v1 {"roadmap":"FoliationCStarAlgebras","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer Fo1","remaining":"existence of slidings for arbitrary paths, homotopy invariance and functoriality of germs; Hilsum–Skandalis transversals; holonomy pseudogroup and groups","state":"partial"},{"id":"Layer Fo2","remaining":"the holonomy groupoid, its Lie groupoid structure and Winkelnkemper's criterion; only the pseudogroup quasi-analyticity facts exist","state":"partial"},{"id":"Layer Fo3","state":"untouched"},{"id":"Layer Fo4","state":"untouched"},{"id":"Layer Fo5","state":"untouched"},{"id":"Layer Fo6","state":"untouched"},{"id":"Layer Fo7","state":"untouched"}],"readme_sha":"f728f11fe97ad126fbd8d9ad0b25b5d8df37ed2d5620e16b47ff78607bf2c650","roadmap":"FoliationCStarAlgebras","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: FoliationCStarAlgebras

This file documents the status of the FoliationCStarAlgebras roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer Fo1 is partial. Its local chart theory is nearly complete: foliation charts, adapted charts, good covers and transversals exist, holonomy germs are unique, and slidings are computed by plaque chains. Slidings have not yet been shown to exist for an arbitrary leafwise path, and the holonomy pseudogroup is not defined. Fo2 has only the pseudogroup half of Winkelnkemper's criterion. Fo3–Fo7 have not begun.

### Named results

- **Uniqueness of holonomy germs**: two slidings of the same leafwise path to a transversal have endpoint maps with the same germ at the starting point, so the holonomy germ is well defined once a sliding is given ([`IsSliding.germ_eq_of_isSliding`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Foliation/Holonomy.html#TauCeti.Foliation.IsSliding.germ_eq_of_isSliding)).
- **Adapted foliation charts**: every interior point of a transversal lies in a foliation chart that the transversal crosses along `φ⁻¹(0 × Q)`, meeting each plaque once. This assumes the transversal's source is modelled on a complete space ([`IsTransversal.exists_isAdaptedChart`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Foliation/AdaptedChart.html#TauCeti.Foliation.IsTransversal.exists_isAdaptedChart)).
- **Existence of good covers**: a Hausdorff σ-compact foliated manifold with boundaryless finite-dimensional model has a countable cover by ball charts in which each plaque of one chart meets at most one plaque of another ([`exists_isGoodFoliationCover`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Foliation/GoodCover.html#TauCeti.Foliation.exists_isGoodFoliationCover)).
- **Slidings are plaque chains**: near its base point, the endpoint map of any sliding is computed in transverse coordinates by a single chain of transitions of a good cover ([`exists_transitionChain_of_isSliding`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Foliation/PlaqueChain.html#TauCeti.Foliation.IsGoodFoliationCover.exists_transitionChain_of_isSliding)). Conversely, a chain yields a sliding.
- **Analytic pseudogroups are quasi-analytic**: a pseudogroup of maps analytic on their sources is quasi-analytic at every point. This is the analytic case of Winkelnkemper's criterion. The smooth pseudogroup of the line fails it everywhere ([`isQuasiAnalyticAt_of_analyticOnNhd`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/StructureGroupoid/QuasiAnalytic.html#TauCeti.isQuasiAnalyticAt_of_analyticOnNhd)).

### Notable definitions and infrastructure

- **Transverse transitions**: the [transition](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Foliation/GoodCover.html#TauCeti.Foliation.IsGoodFoliationCover.transition) between two charts of a good cover sends a plaque to the one it meets, and these transitions satisfy the cocycle identity as germs. Their composites, the [transition chains](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Foliation/PlaqueChain.html#TauCeti.Foliation.IsGoodFoliationCover.transitionChain), have orbits equal to the leaf relation. They are the `f_ij` that Fo1.3 says generate the holonomy pseudogroup.
- **Slidings**: a [sliding](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Foliation/Sliding.html#TauCeti.Foliation.IsSliding) is a continuous family of leafwise paths between two transversals. Slidings [compose](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Foliation/Sliding.html#TauCeti.Foliation.IsSliding.trans), and their germs are the holonomy germs.
- **Smooth concatenation of leafwise paths**: [concatenation](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/ContMDiff/Curve.html#TauCeti.curveConcatIcc) after reparametrization by the smooth transition, as the README's conventions specify. With it, [one leafwise path joins any two points of a leaf](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Foliation/LeafwisePath.html#TauCeti.Foliation.sameLeaf_iff_joinedByTangentCurve).

### Roadmap coverage

- **Fo1 is partial.**
  - **Fo1.1** has foliation charts, the plaque argument, transversals, adapted charts and countable good covers. The docstrings do not show whether the good cover includes the README's local finiteness and extension-to-closure clauses. The Hilsum–Skandalis family of disjoint transversals is missing.
  - **Fo1.2** has the sliding notion, uniqueness of the germ, composition of slidings, slidings from plaque chains and computed examples. It lacks existence for an arbitrary path with smooth endpoint map, homotopy invariance, the germ form of functoriality, and change of transversal.
  - **Fo1.3** has the transitions and chains but not the pseudogroup or holonomy groups.
- **Fo2 is partial only nominally.** The two pseudogroup deductions of Fo2.3 hold, but Fo2.1, Fo2.2 and the criterion itself are untouched.
- **Fo3–Fo7 are untouched.**

## The frontier

- **Existence of slidings (Fo1.2).** Every leafwise path should have a sliding with a smooth endpoint map. The pieces are now in place: a good cover, slidings from transition chains, and composition of slidings. What remains is to cover the path by a chain of its charts and check that the endpoint map is smooth.
- **Homotopy invariance and functoriality of germs (Fo1.2).** Leafwise homotopic paths should have the same germ. Germs should compose under concatenation, invert under reversal, and change by plaque projections when the transversal changes. Sliding composition and uniqueness give the first of these almost directly.
- **The holonomy pseudogroup (Fo1.3).** The pseudogroup `Γ_T` has to be defined as a `StructureGroupoid` and shown to be generated by the transitions `f_ij`. The leaf relation already holds for transition chains. Closure needs the rest of Fo1.2.
- **Holonomy groups (Fo1.3).** These need leaves as manifolds. The previously recorded blocker looks lifted: the tree now packages each leaf as a [connected, Hausdorff, second-countable integral manifold](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Foliation/IntegralManifold.html#TauCeti.Foliation.leafIntegralManifold).
- **Complete transversal families and the holonomy groupoid (Fo1.1, Fo2).** The Hilsum–Skandalis family is still missing. A Lie groupoid carrier, [`IsLieGroupoid`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Groupoid/Basic.html#TauCeti.IsLieGroupoid), exists, but it is not established here whether it admits the non-Hausdorff arrow manifolds that `Hol(M,F)` needs.
