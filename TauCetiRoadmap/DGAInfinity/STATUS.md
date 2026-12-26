<!--tauceti-status:v1 {"roadmap":"DGAInfinity","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6","ts":"2026-12-25T02:19:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"left modules and bimodules over DG categories, restriction and extension along DG functors, the DGEnd module correspondence","state":"partial"},{"id":"Layer 2","remaining":"tensor of two A-infinity algebras, matrix algebras, transformations of A-infinity functors, modules over categories, Yoneda, bimodule composition","state":"partial"},{"id":"Layer 3","remaining":"tree formulas for transfer, uniqueness of minimal categories and modules, bimodule minimal models, homotopy inverses","state":"partial"},{"id":"Layer 4","remaining":"unit C to BΩC as a quasi-isomorphism, U for categories and modules, complete-filtration twisting","state":"partial"},{"id":"Layer 5","remaining":"D(A) as semi-free modules, D(C) for DG categories, D-infinity(A) versus D(U(A)), Perf and compact objects","state":"partial"},{"id":"Layer 6","remaining":"invariance of derived and perfect categories, the A-infinity case, Morita equivalences, compact generators, the Morita bicategory","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"full Hochschild complex and homology, normalized inclusion, invariance theorems, May and matric Massey products","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","remaining":"A! → Ext(S, S) beyond degree two, Koszulity of A!, the many-object dual C!, linear complexes, the 1→2→3 check, derived Koszul dual, double duality","state":"partial"}],"readme_sha":"35903e4afc0500f762124b233ee995c5969788e9b99947148d43f2b69abaee5e","roadmap":"DGAInfinity","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6"}-->
# Status: DGAInfinity

This file documents the status of the DGAInfinity roadmap up until `5d07c80` (2026-12-25T02:19:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done now that the brace relation is proved. Over a field, Kadeishvili's theorem holds for `A∞` algebras, categories and right modules, and formality does not depend on the direction of the quasi-isomorphism. Layers 1–6, 8 and 11 are partial, and Layers 7, 9 and 10 are untouched.

### Named results

- **Kadeishvili's theorem**: over a field, the cohomology of an `A∞` algebra carries a [minimal `A∞` structure](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/AInfinity/Algebra/Transfer/Cohomology.html#TauCeti.AInfinityAlgebra.minimalModel) quasi-isomorphic to the algebra. The same holds for [`A∞` categories](https://taucetiproject.org/docs/TauCeti/CategoryTheory/AInfinity/Transfer/Cohomology.html#TauCeti.AInfinityCategory.minimalModel). With a cohomological unit, the model [can be chosen strictly unital](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/AInfinity/Algebra/Strictification/Basic.html#TauCeti.AInfinityAlgebra.CohomologicalUnit.exists_strictUnit_minimalModel).
- **The brace relation of Getzler and Jones**: an [iterated multi-brace](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/TensorCoalgebra/MultiBrace/Relation.html#TauCeti.ReducedTensorWords.multiBrace_multiBrace) `(F{g₁, …, gᵣ}){h₁, …, hₛ}` is a signed sum of single multi-braces that interleave the `hⱼ` with inner braces.
- **Direction-independent formality**: over a field, every `A∞` quasi-isomorphism has a [quasi-inverse](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/AInfinity/Algebra/Transfer/Cohomology.html#TauCeti.AInfinityHom.IsQuasiIso.quasiInverse). Hence an algebra is formal [exactly when its cohomology maps quasi-isomorphically to it](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/AInfinity/Algebra/Formal.html#TauCeti.AInfinityAlgebra.isFormal_iff_exists_isQuasiIso_from_cohomology).
- **The bar–cobar resolution**: for an augmented `A∞` algebra over any commutative ring, the canonical map `A → U(A, ε)` [is a quasi-isomorphism](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/AInfinity/Algebra/Cobar/Enveloping.html#TauCeti.AInfinityAlgebra.Augmentation.isQuasiIso_toEnveloping).
- **Koszul algebras are quadratic**: for a nonnegatively graded right Koszul algebra, the canonical map from its quadratic cover [is bijective](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/Koszul/Quadraticity.html#TauCeti.InternalGrading.IsRightKoszul.quadraticCoverEval_bijective).

### Notable definitions and infrastructure

- **Homological transfer** ([`transfer`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/AInfinity/Algebra/Transfer/Basic.html#TauCeti.AInfinityAlgebra.transfer)) moves an `A∞` structure along a special contraction. It has module and [bimodule](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/AInfinity/Bimodule/Transfer.html#TauCeti.AInfinityBimodule.transfer) versions, and every minimal-model result above depends on it.
- **Quadratic covers and many-object duals.** The quadratic cover of a graded algebra [is an isomorphism onto it exactly when the algebra is quadratic](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/QuadraticCover/Criterion.html#TauCeti.InternalGrading.quadraticCoverEval_bijective_iff). For many objects in degree two, the pairing, the [double-orthogonal formula](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Graded/Quadratic/Orthogonal.html#TauCeti.Quadratic.Square.orthogonal_orthogonal) and the [truncation to a full subquiver](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Graded/Quadratic/Truncation.html#TauCeti.Quadratic.Square.truncationEquivOfLE) are in place.
- **Diagonal Ext of the augmentation module.** The length-two part of `A!` [is the diagonal `Ext²`](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/Koszul/Yoneda/Comparison.html#TauCeti.InternalGrading.rightQuadraticDualTwoEquivExt). Suppose the Koszul algebra has a semisimple degree-zero part. Then a diagonal class in any degree [is uniquely a map out of a canonical syzygy](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/Koszul/Yoneda/Tower.html#TauCeti.InternalGrading.RightInduced.diagonalEquiv).

### Roadmap coverage

- **Layer 0** is done. Recent additions are the brace relation, plus the comparison of internal gradings with Mathlib's graded objects for shifts, tensor products and direct sums.
- **Layer 1** has DG algebras, together with their [nonunital tensor product](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DG/Algebra/NonUnitalTensorProduct.html#TauCeti.IsNonUnitalDGAlgebra.braidedTensorProduct) and opposite. It also has DG categories and the [equivalence](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DG/Module/Right/SingleObj/Equivalence.html#TauCeti.DGRightModuleCat.instIsEquivalenceDGFunctorOppositeDGSingleObjCochainComplexModuleCatIntSingleObjFunctor) between right DG modules and modules over the one-object category. Still missing:
  - left modules and bimodules over DG categories, and restriction and extension along DG functors;
  - the `DGEnd` correspondence.
- **Layer 2** lacks tensor products of two `A∞` algebras, transformations between `A∞` functors of categories, and modules over categories. Transformations between algebra morphisms can now be built from Taylor components.
- **Layer 3** lacks the tree formulas for transfer, bimodule minimal models and homotopy inverses.
- **Layer 4** has bar–cobar and its adjunction, but not the unit `C → BΩC` as a quasi-isomorphism.
- **Layer 5** has `D(A)` and semi-free resolutions, but not `D(C)` or `Perf`.
- **Layer 6** has only envelope invariance and the Karoubi quasi-equivalence.
- **Layer 8** has Kadeishvili's [intrinsic formality criterion](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/AInfinity/Algebra/IntrinsicFormality/Criterion.html#TauCeti.AInfinityAlgebra.isIntrinsicallyFormal_of_forall_hochschildVanishesAt). It lacks the full Hochschild complex and its invariance.
- **Layer 11** has quadratic approximation and the symmetric–exterior check, along with `Ext` through degree two and the many-object dual in degree two. Linear complexes, the derived Koszul dual and double duality have not begun.
- **Layers 7, 9 and 10** are untouched.

## The frontier

- **`Ext(S, S) ≅ A!`.** This needs the algebra map `A! → Ext(S, S)` in all degrees, its bijectivity for Koszul `A`, and the check on the quiver `1 → 2 → 3`. The canonical syzygy tower already computes Yoneda products.
- **Homotopy inverses.** The quasi-inverse is only known to fix minimal models. What remains is to show that `g ∘ f` and `f ∘ g` are homotopic to the identities. The new [construction of homotopies from Taylor components](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/AInfinity/Algebra/Hom/Transformation/Taylor.html#TauCeti.AInfinityHom.Homotopy.ofTaylor) is the natural tool.
- **The many-object dual `C!`.** The degree-two pairing, relations and truncation are done. The next steps are the dual category itself and its comparison with the one-object `A!` when there are finitely many objects.
- **Koszulity of the quadratic dual.** Nothing yet shows that `A!` is Koszul when `A` is.
- **The bar–cobar unit.** Over a field, `C → BΩC` still has to be shown to be a quasi-isomorphism. The adjunction is in place.
