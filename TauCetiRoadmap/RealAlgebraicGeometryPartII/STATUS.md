<!--tauceti-status:v1 {"roadmap":"RealAlgebraicGeometryPartII","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8","ts":"2026-12-29T08:54:21Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"§2.1 mcCallum_cell: the McCallum cell of a point as an analytic submanifold with every member order- and sign-invariant","state":"partial"}],"readme_sha":"35a835de762edcdef274af3427563361469af8178c8afbc09a2165415948c3cd","roadmap":"RealAlgebraicGeometryPartII","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8"}-->
# Status: RealAlgebraicGeometryPartII

This file documents the status of the RealAlgebraicGeometryPartII roadmap up until `6eb5ff9` (2026-12-29T08:54:21Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: indexed roots, cell descriptions, signs, the cell of a point, Collins cells, and the comparison of indexed roots across the base. Layer 2 is done for Lazard, up to the delineation-free `lazard_cell`. The McCallum cell (§2.1) is the one milestone not yet begun.

### Named results

- **Collins cells**: over a preconnected base on which the Collins projection is sign-invariant, the set of points sharing a given point's root data is connected and sign-invariant for every member, and semialgebraic when the base is. No delineation appears in the statement ([`collins_cell`](https://taucetiproject.org/docs/TauCeti/Geometry/RealAlgebraic/CAD/Cell.html#TauCeti.collins_cell)).
- **Lazard cells**: over a preconnected analytic submanifold on which the Lazard projection of a squarefree basis is valuation-invariant, every member is sign-invariant on the set where each Lazard evaluation has the root data it has at a given point. This is Lazard's lifting in the form of McCallum–Parusiński–Paunescu, for a squarefree rather than an irreducible basis ([`lazard_cell`](https://taucetiproject.org/docs/TauCeti/Geometry/RealAlgebraic/CAD/Lazard/Cell.html#TauCeti.lazard_cell)).
- **The cell of a point**: the set of points with the same root data as `(x, t)` is a section or sector of the stack, so it is determined by the fibre over `x` alone ([`exists_rootDataSet_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/RealAlgebraic/Stack/Root/Point.html#TauCeti.Delineation.exists_rootDataSet_eq)). It is given explicitly as one member's ranked root, or as the open region between neighbouring indexed roots.
- **Comparison patterns lift along the base**: any way a height compares with the indexed roots over one base point is realised over every other ([`exists_forall_compare_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/RealAlgebraic/Stack/Root/Compare.html#TauCeti.Delineation.exists_forall_compare_eq)). Order and equality of indexed roots are therefore constant, and coverings and disjointness of a fibre lift to the cylinder.
- **Indexed roots are stack roots**: the `b`-th distinct real root of a member is the stack root at the member's `b`-th root position, at every base point and with no nonvanishing hypothesis ([`orderEmbOfFin_roots_toFinset`](https://taucetiproject.org/docs/TauCeti/Geometry/RealAlgebraic/Stack/Root/Index.html#TauCeti.Delineation.orderEmbOfFin_roots_toFinset)).

### Notable definitions and infrastructure

- **Root positions** ([`rootIndices`](https://taucetiproject.org/docs/TauCeti/Geometry/RealAlgebraic/Stack/Root/Index.html#TauCeti.Delineation.rootIndices), [`rootOrderEmb`](https://taucetiproject.org/docs/TauCeti/Geometry/RealAlgebraic/Stack/Root/Index.html#TauCeti.Delineation.rootOrderEmb)) record, independently of the base point, which sections carry a member's roots. Every later statement is phrased through them.
- **The root data set of a point** ([`rootDataSet`](https://taucetiproject.org/docs/TauCeti/Geometry/RealAlgebraic/Stack/Root/Point.html#TauCeti.rootDataSet)) is the set where every member has the same root membership and root count below the height as at a given point. It is how both cell theorems state their conclusions without a delineation.
- **The Lazard fibre** ([`lazardFiber`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Lazard/Lift.html#MvPolynomial.lazardFiber)) is the univariate polynomial left after Lazard evaluation of the base variables. Its degree may vary along the base, and it replaces the ordinary fibre throughout the Lazard half of Layer 2.

### Roadmap coverage

Layer 1 is done. §1.1 and §1.2 cover root positions, sections and sectors by root counts and by indexed roots, and their ambient forms. They also cover the sign formula, with signs on sectors and on sections, [including sections that are not the member's roots](https://taucetiproject.org/docs/TauCeti/Geometry/RealAlgebraic/Stack/Root/Cells.html#TauCeti.Delineation.sign_eval_of_mem_sectionSet); the previous report missed this clause. §1.3 covers the cell of a point and `collins_cell`, including continuity of indexed roots under Collins invariance. §1.4 covers comparison across the base, all interval variants as unions of cells, and lifting of coverings and disjointness. Layer 2 is partial. §2.2 is done: the Lazard versions of §§1.1–1.4, sign-invariance on the cell of a point (also in ambient form after `finRotate`), and `lazard_cell`. §2.1, `mcCallum_cell`, has nothing in the index: no McCallum cell of a point and no analytic-submanifold statement for a root data set.

## The frontier

- **McCallum cells (`mcCallum_cell`, §2.1)**: what remains is to show that the cell of a point, labelled by members of the squarefree basis, is an analytic submanifold in ambient form. Its dimension should be `d` on a section and `d + 1` on a sector, with every member of `F` order- and sign-invariant on it. The suppliers are present: [McCallum lifting over an order-invariant base](https://taucetiproject.org/docs/TauCeti/Geometry/RealAlgebraic/Projection/McCallum/Lifting.html#Finset.IsSquarefreeBasis.exists_delineation_orderAt_eq_of_mcCallumProjection), [analytic sections](https://taucetiproject.org/docs/TauCeti/Geometry/RealAlgebraic/Stack/Analytic.html#TauCeti.Delineation.isAnalyticSubmanifold_sectionSet) and [analytic sectors](https://taucetiproject.org/docs/TauCeti/Geometry/RealAlgebraic/Stack/Sectors.html#TauCeti.isAnalyticSubmanifold_image_cylinder_sectorSet). Combined with the Layer 1 cell-of-a-point results, these should make this a short assembly.
