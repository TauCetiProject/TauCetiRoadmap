<!--tauceti-status:v1 {"roadmap":"DGAInfinity","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the brace relation expressing iterated multi-braces as signed sums","state":"partial"},{"id":"Layer 1","remaining":"nonunital graded tensor, modules over DG categories, singleObjFunctor essential surjectivity and the DGEnd module correspondence","state":"partial"},{"id":"Layer 2","remaining":"tensor of two A-infinity algebras, matrix algebras, A-infinity transformations, modules over categories, Yoneda, bimodule composition","state":"partial"},{"id":"Layer 3","remaining":"tree formulas for transfer, uniqueness of minimal categories and modules, bimodule minimal models, A-infinity homotopy inverses","state":"partial"},{"id":"Layer 4","remaining":"unit C to BΩC as a quasi-isomorphism, U for categories and modules, complete-filtration twisting","state":"partial"},{"id":"Layer 5","remaining":"D(A) as semi-free modules, D(C) for DG categories, D-infinity(A) versus D(U(A)), Perf and compact objects","state":"partial"},{"id":"Layer 6","remaining":"invariance of derived and perfect categories, the A-infinity case, Morita equivalences, compact generators, the Morita bicategory","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"full Hochschild complex and homology, normalized inclusion, invariance theorems, May and matric Massey products","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","remaining":"A! → Ext(S, S) beyond degree two, Koszulity of A!, the many-object dual C!, linear complexes, the 1→2→3 check, derived Koszul dual, double duality","state":"partial"}],"readme_sha":"35903e4afc0500f762124b233ee995c5969788e9b99947148d43f2b69abaee5e","roadmap":"DGAInfinity","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: DGAInfinity

This file documents the status of the DGAInfinity roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Over a field, Kadeishvili's theorem holds for `A∞` algebras, categories and right modules. The enveloping DG algebra `U(A)` and the derived category of a DG algebra are in place. Koszul algebras are quadratic, the single-object quadratic approximation is complete, and `Ext` of the augmentation module agrees with `A!` through degree two. Layers 0–6, 8 and 11 are partial. Layers 7, 9 and 10 are untouched.

### Named results

- **Kadeishvili's theorem**: over a field, the cohomology of an `A∞` algebra carries a [minimal `A∞` structure](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/AInfinity/Algebra/Transfer/Cohomology.html#TauCeti.AInfinityAlgebra.minimalModel) quasi-isomorphic to the algebra. The same holds for [`A∞` categories](https://taucetiproject.org/docs/TauCeti/CategoryTheory/AInfinity/Transfer/Cohomology.html#TauCeti.AInfinityCategory.minimalModel), and with a cohomological unit the model [can be chosen strictly unital](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/AInfinity/Algebra/Strictification/Basic.html#TauCeti.AInfinityAlgebra.CohomologicalUnit.exists_strictUnit_minimalModel).
- **The bar–cobar resolution**: for an augmented `A∞` algebra over any commutative ring, the canonical map `A → U(A, ε)` [is a quasi-isomorphism](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/AInfinity/Algebra/Cobar/Enveloping.html#TauCeti.AInfinityAlgebra.Augmentation.isQuasiIso_toEnveloping).
- **Koszul algebras are quadratic**: for a nonnegatively graded right Koszul algebra, the canonical map from its quadratic cover [is bijective](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/Koszul/Quadraticity.html#TauCeti.InternalGrading.IsRightKoszul.quadraticCoverEval_bijective).
- **The symmetric algebra as a Koszul algebra**: the symmetric algebra of a finite free module [is right Koszul](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/Koszul/SymmetricAlgebra.html#TauCeti.SymmetricAlgebra.isRightKoszul). For a finite projective module over any commutative ring, its right quadratic dual [is the exterior algebra on the linear dual](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SymmetricAlgebra/QuadraticDual/Basic.html#TauCeti.RelativeQuadraticAlgebra.symmetricQuadraticDualEquiv).
- **Kadeishvili's intrinsic formality criterion**: over a field, a graded algebra `H` with `HH^{n,2-n}(H,H) = 0` for all `n ≥ 3` [is intrinsically formal](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/AInfinity/Algebra/IntrinsicFormality/Criterion.html#TauCeti.AInfinityAlgebra.isIntrinsicallyFormal_of_forall_hochschildVanishesAt).

### Notable definitions and infrastructure

- **Homological transfer** ([`transfer`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/AInfinity/Algebra/Transfer/Basic.html#TauCeti.AInfinityAlgebra.transfer)) moves an `A∞` structure along a special contraction. Its module and [bimodule](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/AInfinity/Bimodule/Transfer.html#TauCeti.AInfinityBimodule.transfer) versions drive every minimal-model result above.
- **Quadratic covers and relative duals.** The quadratic cover of a graded algebra [is an isomorphism onto it exactly when the algebra is quadratic](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/QuadraticCover/Criterion.html#TauCeti.InternalGrading.quadraticCoverEval_bijective_iff). Over a noncommutative base, relative quadratic duals agree with the quiver quadratic dual, and over a semisimple base the double orthogonal recovers the relations. For many objects, the degree-two pairing and [double-orthogonal formula](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Graded/Quadratic/Orthogonal.html#TauCeti.Quadratic.Square.orthogonal_orthogonal) are in place.
- **Diagonal Ext of the augmentation module.** In degree two, the length-two part of `A!` [is the diagonal `Ext²`](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/Koszul/Yoneda/Comparison.html#TauCeti.InternalGrading.rightQuadraticDualTwoEquivExt), multiplication order included. Take a Koszul algebra with semisimple degree-zero part. A diagonal class in any degree is [uniquely a map out of a canonical syzygy](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/Koszul/Yoneda/Tower.html#TauCeti.InternalGrading.RightInduced.diagonalEquiv), and Yoneda products are computed by lifting along the tower.

### Roadmap coverage

- **Layer 0** has the Stasheff criterion for the bar coderivation, the brace as a pre-Lie product, the multi-brace and a degreewise Koszul symmetry. The brace relation for iterated multi-braces is still missing.
- **Layer 1** now has the [nonunital graded opposite](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DG/Algebra/Opposite.html#TauCeti.IsNonUnitalDGAlgebra.gradedOpposite). It lacks:
  - the nonunital graded tensor product;
  - modules over DG categories;
  - essential surjectivity of `singleObjFunctor` and the `DGEnd` module correspondence.
- **Layer 2** lacks tensor products of two `A∞` algebras, `A∞` transformations and modules over categories.
- **Layer 3** lacks the tree formulas, homotopy inverses and bimodule minimal models.
- **Layer 4** has bar–cobar, its adjunction and its [twisting-cochain form](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/AInfinity/Algebra/Cobar/BarTwistingCochain.html#TauCeti.IsNonCounitalDGCoalgebra.cobarHomEquivBarHom). It does not have the unit `C → BΩC` as a quasi-isomorphism.
- **Layer 5** has `D(A)` and semi-free resolutions, but not `D(C)` or `Perf`.
- **Layer 6** has only envelope invariance and the Karoubi quasi-equivalence.
- **Layer 8** lacks the full Hochschild complex and its invariance.
- **Layer 11** has:
  - §11.1 apart from the quiver example;
  - the single-object part of §11.1a, and the many-object part in degree two only;
  - from §11.2, quadraticity, the symmetric–exterior check over a scalar base, and `Ext` through degree two.

  Linear complexes, the derived Koszul dual and double duality have not begun.
- **Layers 7, 9 and 10** are untouched: no DG quotients, smoothness, Serre or Calabi–Yau structures, or `K₀` of perfect categories.

## The frontier

- **`Ext(S, S) ≅ A!`.** Every diagonal class has a canonical syzygy representative. What remains:
  - the algebra map `A! → Ext(S, S)` in all degrees;
  - its bijectivity for Koszul `A`;
  - the check on the quiver `1 → 2 → 3`.

  In the full path algebra, arrow classes along consecutive arrows already [have vanishing Yoneda products](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/PathAlgebra/Yoneda/Basic.html#TauCeti.PathAlgebra.gradedArrowExtClass_comp_mapExactFunctor_eq_zero).
- **Koszulity of the quadratic dual.** Nothing yet shows `A!` Koszul when `A` is.
- **The many-object dual `C!`.** The degree-two pairing and relations are done. Next: the dual category, its comparison with the one-object `A!` for finitely many objects, and the extension to semisimple vertex rings.
- **The brace relation.** Iterated multi-braces as signed sums. The [multi-brace](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/TensorCoalgebra/MultiBrace.html#TauCeti.ReducedTensorWords.multiBrace) has only linearity and its empty and one-argument cases.
- **The bar–cobar unit.** Prove that `C → BΩC` is a quasi-isomorphism over a field; the adjunction is in place.
