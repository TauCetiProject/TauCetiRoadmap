<!--tauceti-status:v1 {"roadmap":"EnhancedDerivedSheaves","to_sha":"a1cd4412025a85f6b77e5ab9b98e126f199a10c2","ts":"2026-12-14T21:30:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer E0","remaining":"finality composition and colimit test, stable fibre calculus, coherent representables, coherent-nerve and shift-cone comparisons, coCartesian limits, presentability","state":"partial"},{"id":"Layer 0","remaining":"the enhanced module-sheaf category, coherent tensor-Hom in the enhancement, derived limits of sheaves, completion comparison, functor coherence","state":"partial"},{"id":"Layer E1","remaining":"packaged enhancedDerived with stability, operations, Koszul realization, Dqc, perfect pushforward, almost etale step and Tor bound of E1.6","state":"partial"},{"id":"Layer E3","state":"untouched"},{"id":"Layer E2","remaining":"coherent derived tower limits, stable pro-isomorphisms and the Amitsur check, the multiplicative lim1 and filtration targets","state":"partial"},{"id":"Layer E5","state":"untouched"},{"id":"Layer E4","remaining":"derived complete sheaves, the completion reflector, Koszul towers and regular ideals, completed tensor, coefficient reconstruction","state":"partial"}],"readme_sha":"9d987810d29e830ce8e8ee9b94884876fee3f73f9de5018e84b20f251b6ec3d2","roadmap":"EnhancedDerivedSheaves","to_sha":"a1cd4412025a85f6b77e5ab9b98e126f199a10c2"}-->
# Status: EnhancedDerivedSheaves

This file documents the status of the EnhancedDerivedSheaves roadmap up until `a1cd441` (2026-12-14T21:30:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete. E0 has the dg nerve as a quasicategory with known homotopy category and mapping spaces, colimits across pushouts of shapes, and conservative functors that reflect colimits. Layer 0 and E1 have the injective model structure, a K-injective model of the derived category and Kunz's theorem, and E2:towers has stably pro-zero diagrams. The enhanced derived category has not been packaged with stability or presentability, and E3 and E5:abstract have not begun.

### Named results

- **Kunz's theorem**: a Noetherian ring of characteristic p is regular exactly when its Frobenius is flat ([`isRegularRing_iff_flat_frobenius`](https://taucetiproject.org/docs/TauCeti/RingTheory/RegularLocalRing/Kunz.html#TauCeti.isRegularRing_iff_flat_frobenius)).
- **The injective model structure**: for a Grothendieck abelian category, unbounded cochain complexes form a model category whose fibrant objects are the K-injective complexes of injectives ([`modelCategoryInjective.instModelCategory`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModelCategory/KInjective/ModelStructure.html#CochainComplex.modelCategoryInjective.instModelCategory)).
- **K-injective complexes model the derived category**: the homotopy category of the dg nerve of K-injective complexes is the derived category, and the higher homotopy groups of its mapping spaces are derived maps into negative shifts ([`KInjectiveDGCategory.dgNerveHomotopyCategoryEquiv`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DG/CochainComplex/KInjective.html#TauCeti.KInjectiveDGCategory.dgNerveHomotopyCategoryEquiv)).
- **The dg nerve is a quasicategory**: every inner horn has a filler, and its homotopy category is H⁰(C) ([`dgNerve.quasicategory`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGNerve/Quasicategory.html#TauCeti.dgNerve.quasicategory)).
- **Colimits across a pushout of shapes** (HTT 4.4.2.2): colimits over `B ⨿_A D` are glued from colimits over the pieces ([`ComparisonSpan.exists_isColimit_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/Limit/ShapePushout.html#SSet.coslice.ComparisonSpan.exists_isColimit_iff)).

### Notable definitions and infrastructure

- [**Stable quasicategories**](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/Stable.html#SSet.IsStable) are defined, together with pullback and pushout squares, and every span or cospan completes to a square that is both. Every stability target (the shift–cone comparison, fibre calculus, derived tower limits) is stated against this predicate.
- [**Stably pro-zero diagrams**](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/ProZero.html#SSet.IsStableProZero) are defined through null edges, which factor through a zero vertex, and on nerves they [recover ordinary pro-zero diagrams](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/ProZero.html#CategoryTheory.nerve.isStableProZero_nerveMap_iff).
- **Conservative functors** of quasicategories are characterized by [reflecting equivalences of edges](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/Conservative.html#SSet.reflectsIsomorphisms_mapHomotopyCategory_iff), and they [reflect colimits](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/Limit/Conservative.html#SSet.coslice.IsColimit.of_map). Conservativity is the hypothesis that the monadicity and bar-resolution targets of E5:abstract rely on.

### Roadmap coverage

- **E0 is partial.** It has the dg nerve with its mapping spaces, enrichment and full subcategories. It also has final maps (with the nerve comparison and cancellation along trivial fibrations), coCartesian sections, κ-filtered colimits, Spaces inside Cat∞, the join associator, colimits across pushouts of shapes, conservativity and the stability predicate. Missing: composition of final maps and their colimit characterization, fibres, cofibres and the suspension–loop equivalence, coherent representables, the coherent-nerve and shift–cone comparisons, the limit comparison for coCartesian sections, and presentability.
- **Layer 0 is partial.** The replacements exist, and a [derived tensor–internal Hom adjunction](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DerivedCategory/InternalHom/Adjunction.html#TauCeti.derivedTensorInternalHomAdj) holds in the ordinary derived category. Missing: the enhanced module-sheaf category, the coherent tensor–Hom in the enhancement, derived limits of sheaves (only `Rlim` for towers of modules exists), the completion comparison and functor coherence.
- **E1 is partial.** E1.7 is done. For the K-injective model, quasi-isomorphism detection, the mapping-space formula and shift compatibility are done. E1.6 lacks only the almost étale step and the intrinsic Tor bound. The packaged enhancement, the operations, Koszul realization, Dqc and perfect pushforward have not started.
- **E2:towers is partial.** It has ordinary pro-zero theory, `1 − s` for preadditive towers, and stably pro-zero diagrams with two of their three checks. Missing: the coherent derived tower limit, stable pro-isomorphisms and the multiplicative targets.
- **E4 is partial.** Only point-site derived completeness and completion exist.
- **E3 and E5:abstract are untouched.** Symmetric monoidal quasicategories and ∞-operads exist, but neither layer has any of its own targets yet.

## The frontier

- **Stability and the shift–cone comparison** (`dgNerve_shift_cone_comparison`). The stability predicate, the zero object, the shift and the candidate [cone squares](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGNerve/ConeSquare/KInjective.html#TauCeti.KInjectiveDGCategory.mappingConeSquare) exist. It remains to prove that these squares are pushouts and pullbacks, and to match the triangles with Mathlib's signs.
- **Stable pro-isomorphisms** (*IsStableProZero*, second half). What remains is the morphism version through the fibre tower, A-linear null-homotopies for Amitsur towers, and the `ℚ[t]` non-example. This needs fibres in stable quasicategories, which do not exist yet.
- **Coherent derived tower limits** (*derivedTowerLimit*). `Rlim = fib(1 − s)` in a stable quasicategory has not been constructed. Only the ordinary module-level derived limit and the preadditive `1 − s` exist.
- **The enhanced derived category** (`enhancedDerived`). The map from complexes, its essential surjectivity and quasi-isomorphism detection exist. What remains is the equivalence with the supplied enhancement for module sheaves, and stability.
- **Finality** (`isFinal_comp`, `isFinal_iff_colimit`). Only cancellation along trivial fibrations is done. General composition and the colimit characterization through Theorem A are still open.
