<!--tauceti-status:v1 {"roadmap":"Foams","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"boundary restriction (0.2); gluing and PreFoam (0.3); nilvalent category laws, presentation, orientation forgetting (0.4); labelled and decorated prefoams (0.5, 0.6)","state":"partial"},{"id":"Layer 1","remaining":"Robert–Wagner and unit-normalized gl(N) evaluations (1.1, 1.2); oriented Bar-Natan evaluation, descent and shift formulas (1.3); KH1 (1.4)","state":"partial"},{"id":"Layer 2","remaining":"everything on foam state spaces; the general circle dual basis (2.11) and the crossing-free comparison for planarity (2.4)","state":"partial"},{"id":"Layer 3","remaining":"tensor pseudofunctor and presentation dictionary, local enrichment (3.1); coefficient instances (3.2); formal shifts (3.3)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"d37bb94d650929857f0873006250a6ec654e4e602910ce9bfab27801a2741fda","roadmap":"Foams","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: Foams

This file documents the status of the Foams roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of the algebra under the foam theory is in place, including the content of all three Suggested.lean acceptance tests. The unoriented nilvalent theory can now glue and evaluate surfaces. Prefoams with boundary have isomorphisms and disjoint union but no gluing, so there is no gl(N) evaluation, no foam state space and no foam 2-category. Layers 4–7 are untouched.

### Named results

- **Frobenius reconstruction**: a perfect trace on a finite projective commutative algebra determines exactly one Frobenius coalgebra with that counit ([`existsUnique_frobeniusCoalgebra`](https://taucetiproject.org/docs/TauCeti/Algebra/Algebra/Frobenius/Coalgebra/Basic.html#TauCeti.existsUnique_frobeniusCoalgebra)). This is the Section 0.8 acceptance test, with projectivity in place of freeness.
- **The rectangular Schur basis of the circle algebra**: over Λ_N and any commutative base ring, the dual Jacobi–Trudi classes of the diagrams in the a × (N−a) rectangle form a basis of A_(a,N), with binomial(N,a) members ([`CircleAlgebra.schurBasis`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/CircleAlgebra/Basis.html#TauCeti.CircleAlgebra.schurBasis)).
- **The Bar-Natan evaluation of nilvalent prefoams**: a decorated closed surface with n handles evaluates to ε(hⁿa). The evaluation is multiplicative over components, invariant under isomorphism and zero away from the expected degree ([`NilPreFoam.barNatanEval`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/NilPreFoam/Evaluation.html#TauCeti.NilPreFoam.barNatanEval)). On the dual numbers it gives the roadmap's values, including [2 for the Klein bottle](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/NilPreFoam/Evaluation.html#TauCeti.NilPreFoam.barNatanEval_kleinBottle_dualNumber).
- **The surface type of a glued nilvalent prefoam**: in a composite, a component's handles are those of its pieces plus the first Betti number of the gluing graph ([`NilPreFoam.handles_surface_comp`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/NilPreFoam/Composition.html#TauCeti.NilPreFoam.handles_surface_comp)). So [closing an annulus by an annulus](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/NilPreFoam/Composition.html#TauCeti.NilPreFoam.surface_comp_annulus) gives the torus or the Klein bottle, according to the attachment parities.
- **The small-face lemma**: every compatibly planar web with labels in {1,2} and at least one vertex has a genuine digon or square face ([`LabeledClosedWeb.exists_simple_face_of_one_or_two`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/ClosedWeb/SmallFaces.html#TauCeti.LabeledClosedWeb.exists_simple_face_of_one_or_two)).

### Notable definitions and infrastructure

- **Prefoams with boundary** ([`FoamWithBoundary`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/FoamWithBoundary/Basic.html#TauCeti.FoamWithBoundary)) record facets with genus and boundary words, and seams with three sheets, over a fixed boundary web, with tetrahedral links at interior vertices. Their [isomorphisms](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/FoamWithBoundary/Iso.html#TauCeti.FoamIncidence.Iso) transport links, and their [disjoint union](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/FoamWithBoundary/Sum.html#TauCeti.FoamWithBoundary.sum) is again a prefoam.
- **The universal construction** ([`UniversalConstruction.State`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Linear/UniversalConstruction/Basic.html#TauCeti.UniversalConstruction.State)) defines state spaces as fillings modulo the outgoing-test radical. Under finite identity resolutions, morphisms out of a resolved object are exactly linear maps of states ([`CyclicTrace.reconstructionEquiv`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Linear/UniversalConstruction/Reconstruction.html#TauCeti.CyclicTrace.reconstructionEquiv)).
- **Gray monoids** ([`SemistrictMonoidal`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Bicategory/SemistrictMonoidal/Basic.html#TauCeti.SemistrictMonoidal)) carry their tensor as a [two-variable functor](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Bicategory/SemistrictMonoidal/Tensor.html#TauCeti.SemistrictMonoidal.tensorPrelaxFunctor), with comparisons built from the tensorator.

### Roadmap coverage

**Layer 0** is partial.
- Sections 0.1 and 0.8 are done, and 0.10 largely so. Its formal-shift closure now has a [central coefficient action](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Linear/ShiftClosure/Coefficients.html#TauCeti.GradedShiftClosure.coefficientAction).
- Section 0.9 has web expressions and stacking of webs with boundary.
- Labelling data and labelled webs exist (0.5, 0.7), as does zero-label erasure of webs with smoothing. Labelled prefoams and erasure on foams do not.
- Section 0.2 has its record, examples, isomorphisms and disjoint union. It lacks boundary restriction and the Robert–Wagner local-link comparison.
- Section 0.4 has records, isomorphisms, disjoint union and composition with its surface classification. It lacks the category laws, the finite presentation and orientation forgetting.
- Sections 0.3 and 0.6 have not begun.

**Layer 1** is partial. Section 1.3 has the unoriented nilvalent evaluation and its checks. It lacks the oriented version, descent through gluing and the presentation, and the shift formulas. Nothing has landed for 1.1, 1.2 or 1.4.

**Layer 2** is partial, in its foam-independent parts: the abstract machinery of 2.1 and 2.10, the planarity test of 2.4, the 2.8 lemma and the algebraic half of 2.11.

**Layer 3** is partial. In 3.1, the semistrict structure, maps, 2-cell duals and product-bicategory groundwork exist. There is no tensor pseudofunctor, presentation dictionary or local enrichment. Sections 3.2 and 3.3 have not begun.

**Layers 4–7** are untouched.

## The frontier

- **Category laws and presentation for nilvalent prefoams (0.4, 1.3)**: prove associativity and the cylinder unit laws of composition up to isomorphism, then the finite presentation and orientation forgetting. The descent of the Bar-Natan evaluation and the oriented evaluation follow.
- **Boundary restriction and gluing of prefoams (0.2, 0.3)**: add boundary restriction and the Robert–Wagner local-model comparison. Then build cylinders, gluing along whole boundary webs and the category PreFoam. Labelled prefoams and Robert–Wagner evaluation (1.1) wait on this.
- **The tensor pseudofunctor and the presentation dictionary (3.1)**: prove associativity coherence for the two-variable tensor, then the presentation dictionary and the local enrichment that 3.2 and 3.3 need.
- **The circle Frobenius structure (2.11)**: prove that the ε_σ-dual of s_λ is the signed [difference-Schur class](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/CircleAlgebra/DifferenceSchur.html#TauCeti.CircleAlgebra.differenceSchur) of the complementary diagram. The duality is proved only for one-labelled circles and for N = 2.
- **Planar reduction (2.4, 2.7)**: prove that compatible planarity is equivalent to having a crossing-free web presentation, and that it is preserved by zero-label erasure.
