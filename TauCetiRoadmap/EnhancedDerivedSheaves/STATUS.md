<!--tauceti-status:v1 {"roadmap":"EnhancedDerivedSheaves","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer E0","remaining":"finality composition and colimit test, stable fibre calculus, coherent representables, coherent-nerve and shift-cone comparisons, coCartesian limit comparison, presentability","state":"partial"},{"id":"Layer 0","remaining":"the enhanced module-sheaf category, derived tensor-Hom, derived limits, completion comparison, functor coherence","state":"partial"},{"id":"Layer E1","remaining":"packaged enhancedDerived with stability and presentability, operations, Koszul realization, Dqc, perfect pushforward, almost etale step and Tor bound of E1.6","state":"partial"},{"id":"Layer E3","state":"untouched"},{"id":"Layer E2","remaining":"coherent derived towers and Rlim, stable pro-zero towers, the multiplicative lim1 part","state":"partial"},{"id":"Layer E5","state":"untouched"},{"id":"Layer E4","remaining":"derived complete sheaves, the completion reflector, Koszul towers and regular ideals, completed tensor, coefficient reconstruction","state":"partial"}],"readme_sha":"a80f48c8be2fb21ddf4f473625dccd39e421997ba96aca18335415d982c8bd53","roadmap":"EnhancedDerivedSheaves","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: EnhancedDerivedSheaves

This file documents the status of the EnhancedDerivedSheaves roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete. In E0, the dg nerve is a quasicategory with known homotopy category and mapping spaces, and quasicategories now have colimits across pushouts of shapes. Layer 0 and E1 have the injective model structure, functorial K-injective replacement and a K-injective model of the derived category, and Kunz's theorem is proved in both directions. The enhanced derived category has not been packaged with its stability or presentability. E3 and E5:abstract are untouched.

### Named results

- **Kunz's theorem** — a Noetherian ring of characteristic p is regular exactly when its Frobenius is flat ([`isRegularRing_iff_flat_frobenius`](https://taucetiproject.org/docs/TauCeti/RingTheory/RegularLocalRing/Kunz.html#TauCeti.isRegularRing_iff_flat_frobenius)). The converse follows Bhatt–Scholze through perfection, completion and a Cohen presentation.
- **The injective model structure** — for a Grothendieck abelian category, unbounded cochain complexes form a cofibrantly generated model category. Its weak equivalences are the quasi-isomorphisms and its fibrant objects are the K-injective complexes of injectives ([`modelCategoryInjective.instModelCategory`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModelCategory/KInjective/ModelStructure.html#CochainComplex.modelCategoryInjective.instModelCategory)). It gives [functorial K-injective replacement](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModelCategory/KInjective/Resolution.html#TauCeti.injectiveReplacement) without any boundedness assumption.
- **K-injective complexes model the derived category** — the homotopy category of the dg nerve of K-injective complexes is the derived category ([`KInjectiveDGCategory.dgNerveHomotopyCategoryEquiv`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DG/CochainComplex/KInjective.html#TauCeti.KInjectiveDGCategory.dgNerveHomotopyCategoryEquiv)). The map from complexes [sends exactly the quasi-isomorphisms to equivalences](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DG/CochainComplex/Localization.html#TauCeti.KInjectiveDGCategory.isEquivalence_edgeMk_map_fromNerve_iff), and higher homotopy groups of its mapping spaces are [derived maps into negative shifts](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DG/CochainComplex/KInjective.html#TauCeti.KInjectiveDGCategory.rightMappingSpacePiAddEquiv).
- **The dg nerve is a quasicategory** — every inner horn in the differential graded nerve has a filler ([`dgNerve.quasicategory`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGNerve/Quasicategory.html#TauCeti.dgNerve.quasicategory)), and its homotopy category is H⁰(C) ([`dgNerve.homotopyCategoryEquiv`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGNerve/HomotopyCategory.html#TauCeti.dgNerve.homotopyCategoryEquiv)).
- **Colimits across a pushout of shapes** — for a diagram in a quasicategory indexed by `B ⨿_A D`, colimits are glued from colimits over the pieces (HTT Proposition 4.4.2.2, [`ComparisonSpan.exists_isColimit_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/Limit/ShapePushout.html#SSet.coslice.ComparisonSpan.exists_isColimit_iff)). The library also has the dual for limits and the case of attaching a simplex.

### Notable definitions and infrastructure

- [**The simplicial enrichment of a dg category**](https://taucetiproject.org/docs/TauCeti/CategoryTheory/DG/Simplicial.html#TauCeti.DGSimplicialCategory) is built from the lax monoidal Dold–Kan functor and is locally Kan. It is the input to the homotopy-coherent nerve comparison.
- **Dold–Kan descriptions of both mapping spaces of the dg nerve**: the [right](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGNerve/RightMappingSpace.html#TauCeti.dgNerve.rightMappingSpaceIsoCochainToSSet) and, through the opposite dg category, the [left](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGNerve/LeftMappingSpace.html#TauCeti.dgNerve.leftMappingSpaceIsoCochainToSSet). Each is the Dold–Kan construction on the good truncation of the Hom complex.
- [**The quasicategory of spaces**](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/Spaces/Basic.html#SSet.spaces.quasicategory) comes with [a fully faithful inclusion into Cat∞](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/Spaces/CatInfty.html#SSet.isFullyFaithful_spacesToCatInfty). Coherent representables will take values here.

### Roadmap coverage

- **E0 is partial.** In place: the dg nerve with its homotopy category, its mapping spaces, its enrichment and full subcategories; final maps with nerve comparison and invariance under trivial fibrations; coCartesian sections; κ-filtered colimits; Spaces inside Cat∞. Also in place: the [join associator](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialSet/Join/Associator.html#SSet.join.associator), iterated slices, and colimits and limits across pushouts of shapes. Missing:
  - the colimit characterization and composition of final maps;
  - stable fibre calculus and coherent representables;
  - the coherent-nerve and shift–cone comparisons;
  - the limit comparison for coCartesian sections;
  - presentability.
- **Layer 0 is partial.** Replacements exist. The enhanced sheaf category, derived tensor–Hom, derived limits, the completion comparison and functor coherence do not.
- **E1 is partial.** For the K-injective model, quasi-isomorphism detection, the mapping-space formula and shift compatibility hold. E1.7 is done, and E1.6 is done except for the almost étale step and the intrinsic Tor bound. Not started: the packaged enhancement with stability and presentability, the operations, Koszul realization, Dqc and perfect pushforward.
- **E2:towers is partial.** It has only ordinary pro-zero theory and `1 − s`. The README's separate repleteness layer has countable products of epimorphisms and exactness of countable products in replete abelian categories.
- **E4 is partial.** It has only its point-site [derived-completeness predicate](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/DerivedComplete/Module.html#TauCeti.IsDerivedComplete).
- **E3 and E5:abstract are untouched.**

## The frontier

- **Stability and the shift–cone comparison** (`dgNerve_shift_cone_comparison`). The zero object, the shift on homotopy categories and the candidate [cone squares](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGNerve/ConeSquare/KInjective.html#TauCeti.KInjectiveDGCategory.mappingConeSquare) exist. It remains to prove that these squares are pushouts and pullbacks, and to match the induced triangles with Mathlib's signs.
- **The enhanced derived category** (`enhancedDerived`). The map from complexes, its essential surjectivity and quasi-isomorphism detection exist. What remains is the equivalence with the supplied enhancement for module sheaves, together with stability.
- **Finality** (`isFinal_comp`, `isFinal_iff_colimit`). Final maps, their nerve comparison and cancellation along trivial fibrations exist. Composition in general and the colimit characterization through Theorem A do not.
- **The homotopy-coherent nerve comparison** (`dgNerve_coherentNerveEquivalence`). Both sides exist. What remains is the map θ and the proof that it is a categorical equivalence.
- **The intrinsic Tor bound for perfect rings** (`perfect_torDimension_le_two_mul_dim`). This needs the almost étale normalization and diagonal retraction, which depend on PerfectoidSpaces' almost-algebra layers.
