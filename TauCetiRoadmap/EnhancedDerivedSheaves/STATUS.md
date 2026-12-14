<!--tauceti-status:v1 {"roadmap":"EnhancedDerivedSheaves","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer E0","remaining":"finality composition and colimit test, stable fibre calculus, coherent representables, coherent-nerve and shift-cone comparisons, coCartesian limit comparison, presentability","state":"partial"},{"id":"Layer 0","remaining":"the enhanced module-sheaf category, coherent tensor-Hom in the enhancement, derived limits, completion comparison, functor coherence","state":"partial"},{"id":"Layer E1","remaining":"packaged enhancedDerived with stability and presentability, operations, Koszul realization, Dqc, perfect pushforward, almost etale step and Tor bound of E1.6","state":"partial"},{"id":"Layer E3","state":"untouched"},{"id":"Layer E2","remaining":"coherent derived tower limits and Rlim, stable pro-isomorphisms and the Amitsur check, the multiplicative lim1 and filtration targets","state":"partial"},{"id":"Layer E5","state":"untouched"},{"id":"Layer E4","remaining":"derived complete sheaves, the completion reflector, Koszul towers and regular ideals, completed tensor, coefficient reconstruction","state":"partial"}],"readme_sha":"0c7b634a0dccbdaa54e95edb39d39fc84ee97794c3a92cc106d3ef8a26a57037","roadmap":"EnhancedDerivedSheaves","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: EnhancedDerivedSheaves

This file documents the status of the EnhancedDerivedSheaves roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete. E0 has the dg nerve as a quasicategory with known homotopy category and mapping spaces, plus colimits across pushouts of shapes. Layer 0 and E1 have the injective model structure, a K-injective model of the derived category and Kunz's theorem. E2:towers now has stably pro-zero diagrams. The enhanced derived category has not been packaged with stability or presentability, and E3 and E5:abstract have not begun.

### Named results

- **Kunz's theorem**: a Noetherian ring of characteristic p is regular exactly when its Frobenius is flat ([`isRegularRing_iff_flat_frobenius`](https://taucetiproject.org/docs/TauCeti/RingTheory/RegularLocalRing/Kunz.html#TauCeti.isRegularRing_iff_flat_frobenius)).
- **The injective model structure**: for a Grothendieck abelian category, unbounded cochain complexes form a model category whose fibrant objects are the K-injective complexes of injectives ([`modelCategoryInjective.instModelCategory`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModelCategory/KInjective/ModelStructure.html#CochainComplex.modelCategoryInjective.instModelCategory)).
- **K-injective complexes model the derived category**: the homotopy category of the dg nerve of K-injective complexes is the derived category ([`KInjectiveDGCategory.dgNerveHomotopyCategoryEquiv`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DG/CochainComplex/KInjective.html#TauCeti.KInjectiveDGCategory.dgNerveHomotopyCategoryEquiv)). The higher homotopy groups of its mapping spaces are derived maps into negative shifts.
- **The dg nerve is a quasicategory**: every inner horn has a filler ([`dgNerve.quasicategory`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGNerve/Quasicategory.html#TauCeti.dgNerve.quasicategory)), and its homotopy category is H⁰(C).
- **Colimits across a pushout of shapes** (HTT 4.4.2.2): colimits over `B ⨿_A D` are glued from colimits over the pieces ([`ComparisonSpan.exists_isColimit_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/Limit/ShapePushout.html#SSet.coslice.ComparisonSpan.exists_isColimit_iff)).

### Notable definitions and infrastructure

- [**The simplicial enrichment of a dg category**](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DG/Simplicial.html#TauCeti.DGSimplicialCategory) is built from the lax monoidal Dold–Kan functor and is locally Kan. It is the input to the coherent-nerve comparison.
- [**Stable quasicategories**](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/Stable.html#SSet.IsStable) are defined, together with pullback and pushout squares, and each span or cospan is shown to complete to a square that is both. Every stability target (the shift–cone comparison, fibre calculus, derived tower limits) is stated against this predicate.
- [**Stably pro-zero diagrams**](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/ProZero.html#SSet.IsStableProZero) are defined through [null edges](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/NullEdge.html#SSet.Edge.IsNull), meaning edges that factor through a zero vertex. On nerves they [recover ordinary pro-zero diagrams](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/ProZero.html#CategoryTheory.nerve.isStableProZero_nerveMap_iff). Supporting this, [terminal vertices are characterized by contractible mapping spaces](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/MappingSpace/TerminalVertex.html#SSet.isTerminalVertex_iff_forall_isWeaklyContractible_rightMappingSpace) (HTT 1.2.12.4).

### Roadmap coverage

- **E0 is partial.** Done:
  - the dg nerve, its mapping spaces, enrichment and full subcategories;
  - final maps, with their nerve comparison and cancellation along trivial fibrations;
  - coCartesian sections, κ-filtered colimits, and Spaces inside Cat∞;
  - the join associator and colimits across pushouts of shapes;
  - the stability predicate.

  Missing:
  - composition of final maps and their colimit characterization;
  - fibres, cofibres and the suspension–loop equivalence;
  - coherent representables;
  - the coherent-nerve and shift–cone comparisons;
  - the limit comparison for coCartesian sections;
  - presentability.
- **Layer 0 is partial.** The replacements exist. A [derived tensor–internal Hom adjunction](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DerivedCategory/InternalHom/Adjunction.html#TauCeti.derivedTensorInternalHomAdj) holds in the ordinary derived category of a closed monoidal abelian category with a suitable separating family. Missing: the enhanced module-sheaf category, the coherent tensor–Hom in the enhancement, derived limits, the completion comparison and functor coherence.
- **E1 is partial.** Done: E1.7, and for the K-injective model, quasi-isomorphism detection, the mapping-space formula and shift compatibility. E1.6 lacks only the almost étale step and the intrinsic Tor bound. Not started: the packaged enhancement, the operations, Koszul realization, Dqc and perfect pushforward.
- **E2:towers is partial.** Done:
  - ordinary pro-zero theory;
  - `1 − s` for preadditive towers;
  - stably pro-zero diagrams with two of their three checks.

  Missing: the coherent derived tower limit, stable pro-isomorphisms and the multiplicative targets.
- **E4 is partial.** It has only point-site derived completeness and completion.
- **E3 and E5:abstract are untouched.** The symmetric monoidal quasicategories and ∞-operads that E5:abstract takes as given exist, but none of its own targets do, from O-monoidal categories onwards.

## The frontier

- **Stable pro-isomorphisms** (*IsStableProZero*, second half). Stably pro-zero diagrams exist. What remains is the morphism version through the fibre tower, A-linear null-homotopies for Amitsur towers, and the `ℚ[t]` non-example. This needs fibres in stable quasicategories, which do not exist yet.
- **Stability and the shift–cone comparison** (`dgNerve_shift_cone_comparison`). The stability predicate, the zero object, the shift and the candidate [cone squares](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGNerve/ConeSquare/KInjective.html#TauCeti.KInjectiveDGCategory.mappingConeSquare) all exist. It remains to prove that the squares are pushouts and pullbacks, and to match the triangles with Mathlib's signs.
- **Coherent derived tower limits** (*derivedTowerLimit*). `Rlim = fib(1 − s)` in a stable quasicategory has not been constructed. Only the ordinary preadditive `1 − s` exists.
- **The enhanced derived category** (`enhancedDerived`). The map from complexes, its essential surjectivity and quasi-isomorphism detection exist. What remains is the equivalence with the supplied enhancement for module sheaves, and stability.
- **Finality** (`isFinal_comp`, `isFinal_iff_colimit`). Composition in general and the colimit characterization through Theorem A are still open.
