<!--tauceti-status:v1 {"roadmap":"Foams","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db","ts":"2026-12-30T07:02:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"boundary restriction (0.2); gluing and PreFoam (0.3); nilvalent associativity, presentation, orientation forgetting (0.4); labelled and decorated prefoams (0.5, 0.6)","state":"partial"},{"id":"Layer 1","remaining":"Robert–Wagner and unit-normalized gl(N) evaluations (1.1, 1.2); oriented Bar-Natan evaluation, descent and shift formulas (1.3); KH1 (1.4)","state":"partial"},{"id":"Layer 2","remaining":"everything on foam state spaces; the general circle dual basis (2.11) and the crossing-free comparison for planarity (2.4)","state":"partial"},{"id":"Layer 3","remaining":"bundled tensor pseudofunctor, presentation dictionary and local enrichment (3.1); coefficient instances (3.2); formal shifts (3.3)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"d37bb94d650929857f0873006250a6ec654e4e602910ce9bfab27801a2741fda","roadmap":"Foams","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db"}-->
# Status: Foams

This file documents the status of the Foams roadmap up until `454fb9b` (2026-12-30T07:02:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of the algebra under the foam theory is in place, including all three Suggested.lean acceptance tests. The unoriented nilvalent theory can glue and evaluate surfaces, and its composition now has unit laws, but not yet associativity. Prefoams with boundary have isomorphisms and disjoint union but no gluing, so there is no gl(N) evaluation, no foam state space and no foam 2-category. Layers 4–7 are untouched.

### Named results

- **Frobenius reconstruction**: a perfect trace on a finite projective commutative algebra determines exactly one Frobenius coalgebra with that counit ([`existsUnique_frobeniusCoalgebra`](https://taucetiproject.org/docs/TauCeti/Algebra/Algebra/Frobenius/Coalgebra/Basic.html#TauCeti.existsUnique_frobeniusCoalgebra)). This is the Section 0.8 acceptance test.
- **The rectangular Schur basis of the circle algebra**: over Λ_N and any commutative base ring, the dual Jacobi–Trudi classes of the diagrams in the a × (N−a) rectangle form a basis of A_(a,N) ([`CircleAlgebra.schurBasis`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/CircleAlgebra/Basis.html#TauCeti.CircleAlgebra.schurBasis)).
- **The Bar-Natan evaluation of nilvalent prefoams**: a decorated closed surface with n handles evaluates to ε(hⁿa), multiplicatively over components and invariantly under isomorphism ([`NilPreFoam.barNatanEval`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/NilPreFoam/Evaluation.html#TauCeti.NilPreFoam.barNatanEval)).
- **The surface type of a glued nilvalent prefoam**: in a composite, a component's handles are those of its pieces plus the first Betti number of the gluing graph ([`NilPreFoam.handles_surface_comp`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/NilPreFoam/Composition.html#TauCeti.NilPreFoam.handles_surface_comp)). Gluing the [cylinder](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/NilPreFoam/Cylinder.html#TauCeti.NilPreFoam.cylinder) on either side changes nothing up to isomorphism, which gives the left and right unit laws.
- **The small-face lemma**: every compatibly planar web with labels in {1,2} and at least one vertex has a genuine digon or square face ([`LabeledClosedWeb.exists_simple_face_of_one_or_two`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/ClosedWeb/SmallFaces.html#TauCeti.LabeledClosedWeb.exists_simple_face_of_one_or_two)).

### Notable definitions and infrastructure

- **Prefoams with boundary** ([`FoamWithBoundary`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/FoamWithBoundary/Basic.html#TauCeti.FoamWithBoundary)) record facets and three-sheeted seams over a fixed boundary web, with tetrahedral links at interior vertices. Isomorphisms transport links, and the [disjoint union](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/FoamWithBoundary/Sum.html#TauCeti.FoamWithBoundary.sum) is again a prefoam.
- **The universal construction** ([`UniversalConstruction.State`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Linear/UniversalConstruction/Basic.html#TauCeti.UniversalConstruction.State)) defines state spaces as fillings modulo the outgoing-test radical. Under finite identity resolutions, morphisms out of a resolved object are linear maps of states ([`CyclicTrace.reconstructionEquiv`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Linear/UniversalConstruction/Reconstruction.html#TauCeti.CyclicTrace.reconstructionEquiv)).
- **Gray monoids** ([`SemistrictMonoidal`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Bicategory/SemistrictMonoidal/Basic.html#TauCeti.SemistrictMonoidal)) carry their tensor as a [two-variable functor](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Bicategory/SemistrictMonoidal/Tensor/Basic.html#TauCeti.SemistrictMonoidal.tensorPrelaxFunctor) whose comparisons, built from the tensorator, respect the unitors and now [the associator](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Bicategory/SemistrictMonoidal/Tensor/Associator.html#TauCeti.SemistrictMonoidal.tensorPrelaxFunctor_map₂_associator).

### Roadmap coverage

**Layer 0** is partial.
- Sections 0.1 and 0.8 are done, and 0.10 largely so. Section 0.9 has web expressions and stacking of webs with boundary.
- Labelling data and labelled webs exist (0.5, 0.7), as does zero-label erasure of webs with smoothing. Labelled prefoams and erasure on foams do not.
- Section 0.2 has its record, examples, isomorphisms and disjoint union. It lacks boundary restriction and the Robert–Wagner local-link comparison.
- Section 0.4 has records, isomorphisms, disjoint union, composition with its surface classification, cylinders and both unit laws. It lacks associativity, the finite presentation and orientation forgetting.
- Sections 0.3 and 0.6 have not begun.

**Layer 1** is partial. Section 1.3 has the unoriented nilvalent evaluation and its checks, but not the oriented version, descent through gluing and the presentation, or the shift formulas. Nothing has landed for 1.1, 1.2 or 1.4.

**Layer 2** is partial, only in its foam-independent parts: the machinery of 2.1 and 2.10, the planarity test of 2.4, the 2.8 lemma and half of 2.11.

**Layer 3** is partial. In 3.1, the semistrict structure, maps, 2-cell duals and their double-dual identification exist, and the two-variable tensor satisfies the associativity equation. It is not yet packaged as a tensor pseudofunctor. There is no presentation dictionary and no local enrichment, although tensor products of enriched categories are now functorial. Sections 3.2 and 3.3 have not begun.

**Layers 4–7** are untouched.

## The frontier

- **Associativity and presentation for nilvalent prefoams (0.4, 1.3)**: prove that composition is associative up to isomorphism, then give the finite presentation and orientation forgetting. Descent of the Bar-Natan evaluation and the oriented evaluation follow.
- **The tensor pseudofunctor and the presentation dictionary (3.1)**: assemble the two-variable tensor, with its unit and associator equations, into the cubical tensor pseudofunctor. Then build the dictionary between the two presentations.
- **Local enrichment (3.1, 3.2)**: give the hom-categories of a Gray monoid V-enriched hom-objects with enriched composition and tensoring, then the ModuleCat and graded-module instances.
- **Boundary restriction and gluing of prefoams (0.2, 0.3)**: add boundary restriction and the Robert–Wagner local-model comparison. Then build gluing along whole boundary webs and the category PreFoam, on which labelled prefoams and Robert–Wagner evaluation (1.1) wait.
- **The circle Frobenius structure (2.11)**: prove that the ε_σ-dual of s_λ is the signed [difference-Schur class](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/CircleAlgebra/DifferenceSchur.html#TauCeti.CircleAlgebra.differenceSchur) of the complementary diagram. It is proved only for one-labelled circles and N = 2.
