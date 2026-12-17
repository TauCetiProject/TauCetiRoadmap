<!--tauceti-status:v1 {"roadmap":"EnhancedDerivedSheaves","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70","ts":"2026-12-16T08:48:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer E0","remaining":"finality composition and colimit test, stable fibre calculus, coherent representables, coherent-nerve and shift-cone comparisons, coCartesian limits, presentability","state":"partial"},{"id":"Layer 0","remaining":"etale derived tensor and invertible-object checks, enhanced module-sheaf category, coherent tensor-Hom, derived limits of sheaves, completion comparison, functor coherence","state":"partial"},{"id":"Layer E1","remaining":"packaged enhancedDerived with stability, operations, Koszul realization, Dqc, perfect pushforward, almost etale step and Tor bound of E1.6","state":"partial"},{"id":"Layer E3","state":"untouched"},{"id":"Layer E2","remaining":"coherent derived tower limits, stable pro-isomorphisms and the Amitsur check, the multiplicative lim1 and filtration targets","state":"partial"},{"id":"Layer E5","state":"untouched"},{"id":"Layer E4","remaining":"derived complete sheaves, the completion reflector, Koszul towers and regular ideals, completed tensor, coefficient reconstruction","state":"partial"}],"readme_sha":"26b0022dcc824ed23432e443634d6d5daa828319a1c2582052f807cb6fd5d7a1","roadmap":"EnhancedDerivedSheaves","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70"}-->
# Status: EnhancedDerivedSheaves

This file documents the status of the EnhancedDerivedSheaves roadmap up until `b1f6289` (2026-12-16T08:48:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete. E0 has the dg nerve as a quasicategory with known homotopy category and mapping spaces, colimits across pushouts of shapes, final maps and conservative functors. Layer 0 and E1 have the injective model structure, a K-injective model of the derived category, Kunz's theorem and the theory of invertible objects. E2:towers has stably pro-zero diagrams. The enhanced derived category has not yet been packaged with stability or presentability, and E3 and E5:abstract have not begun.

### Named results

- **Kunz's theorem**: a Noetherian ring of characteristic p is regular exactly when its Frobenius is flat ([`isRegularRing_iff_flat_frobenius`](https://taucetiproject.org/docs/TauCeti/RingTheory/RegularLocalRing/Kunz.html#TauCeti.isRegularRing_iff_flat_frobenius)).
- **The injective model structure**: for a Grothendieck abelian category, unbounded cochain complexes form a model category whose fibrant objects are the K-injective complexes of injectives ([`modelCategoryInjective.instModelCategory`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModelCategory/KInjective/ModelStructure.html#CochainComplex.modelCategoryInjective.instModelCategory)).
- **K-injective complexes model the derived category**: the homotopy category of the dg nerve of K-injective complexes is the derived category, and the higher homotopy groups of its mapping spaces are derived maps into negative shifts ([`KInjectiveDGCategory.dgNerveHomotopyCategoryEquiv`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DG/CochainComplex/KInjective.html#TauCeti.KInjectiveDGCategory.dgNerveHomotopyCategoryEquiv)).
- **The dg nerve is a quasicategory**: every inner horn has a filler, and its homotopy category is H⁰(C) ([`dgNerve.quasicategory`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGNerve/Quasicategory.html#TauCeti.dgNerve.quasicategory)).
- **Colimits across a pushout of shapes** (HTT 4.4.2.2): colimits over `B ⨿_A D` are glued from colimits over the pieces ([`ComparisonSpan.exists_isColimit_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/Limit/ShapePushout.html#SSet.coslice.ComparisonSpan.exists_isColimit_iff)).

### Notable definitions and infrastructure

- [**Stable quasicategories**](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/Stable.html#SSet.IsStable) are defined, together with pullback and pushout squares, and every span or cospan completes to a square that is both. Every stability target is stated against this predicate.
- [**Invertible objects**](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/InvertibleObject.html#CategoryTheory.MonoidalCategory.IsInvertible) of a monoidal category are characterized as [units of the skeleton monoid](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/InvertibleObject.html#CategoryTheory.MonoidalCategory.isInvertible_iff_isUnit_toSkeleton). They are dualizable and, in the symmetric case, carry a self-braiding sign.
- [**Stably pro-zero diagrams**](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/ProZero.html#SSet.IsStableProZero) are defined through null edges, and on nerves they [recover ordinary pro-zero diagrams](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/ProZero.html#CategoryTheory.nerve.isStableProZero_nerveMap_iff).

### Roadmap coverage

- **E0 is partial.** It has the following:
  - the dg nerve with its mapping spaces, enrichment and full subcategories;
  - final maps, with the [comma-category criterion on nerves](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/Final/Nerve.html#CategoryTheory.Functor.isFinal_nerveMap_iff), the comparison with ordinary finality, cancellation along trivial fibrations and [finality of right adjoints](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/Final/Nerve.html#CategoryTheory.Functor.isFinal_nerveMap_of_isRightAdjoint);
  - coCartesian sections, κ-filtered colimits and Spaces inside Cat∞;
  - colimits across pushouts of shapes, conservativity and the stability predicate.

  Missing:
  - composition of final maps and their colimit characterization;
  - fibres, cofibres and the suspension–loop equivalence;
  - coherent representables;
  - the coherent-nerve and shift–cone comparisons;
  - the limit comparison for coCartesian sections;
  - presentability.
- **Layer 0 is partial.** The replacements exist, and a [derived tensor–internal Hom adjunction](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DerivedCategory/InternalHom/Adjunction.html#TauCeti.derivedTensorInternalHomAdj) holds in the ordinary derived category. The invertible-objects target is done except for its étale checks, which need the étale derived tensor product. Missing: that tensor product, the enhanced module-sheaf category, the coherent tensor–Hom in the enhancement, derived limits of sheaves, the completion comparison and functor coherence.
- **E1 is partial.** E1.7 is done. For the K-injective model, quasi-isomorphism detection, the mapping-space formula and shift compatibility are done. E1.6 lacks only the almost étale step and the intrinsic Tor bound. The packaged enhancement, operations, Koszul realization, Dqc and perfect pushforward have not started.
- **E2:towers and E4 are partial.** E2:towers has ordinary pro-zero theory, `1 − s` for preadditive towers, and stably pro-zero diagrams with two of their three checks. E4 has only point-site derived completeness and completion.
- **E3 and E5:abstract are untouched.** Neither layer has any of its own targets, though pointwise Kan-extension cones and symmetric monoidal quasicategories exist.

## The frontier

- **Stability and the shift–cone comparison** (`dgNerve_shift_cone_comparison`). The stability predicate, the zero object, the shift and the candidate [cone squares](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGNerve/ConeSquare/KInjective.html#TauCeti.KInjectiveDGCategory.mappingConeSquare) exist. What remains is to prove that these squares are pushouts and pullbacks, and to match the triangles with Mathlib's signs.
- **Finality** (`isFinal_comp`, `isFinal_iff_colimit`). The nerve comparison and finality of right adjoints are done. General composition and the colimit characterization through Theorem A are still open. The latter would also make split simplicial objects colimit diagrams, as E5:abstract's bar resolution requires.
- **Stable pro-isomorphisms** (*IsStableProZero*, second half). Three things remain: the morphism version through the fibre tower, A-linear null-homotopies for Amitsur towers, and the `ℚ[t]` non-example. All need fibres in stable quasicategories, which do not exist yet.
- **Coherent derived tower limits** (*derivedTowerLimit*). `Rlim = fib(1 − s)` in a stable quasicategory has not been constructed. Only the module-level derived limit and the preadditive `1 − s` exist.
- **The enhanced derived category** (`enhancedDerived`). The map from complexes, its essential surjectivity and quasi-isomorphism detection exist. What remains is the equivalence with the supplied enhancement for module sheaves, and stability.
