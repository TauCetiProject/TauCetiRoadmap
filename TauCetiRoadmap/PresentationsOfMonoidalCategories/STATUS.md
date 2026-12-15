<!--tauceti-status:v1 {"roadmap":"PresentationsOfMonoidalCategories","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760","ts":"2026-12-14T02:32:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"the model's pentagon and MonoidalCategory instance (1.2), standard bases, base change and Grothendieck ring (1.3), the model-level generator reductions (1.4)","state":"partial"},{"id":"Layer 2","remaining":"monoidal reconstruction and the round trip (2.3), and the model's fusion coefficients equal to N (2.4)","state":"partial"},{"id":"Layer 3","remaining":"relabeling-gauge group, Model P ≌ Model (g • P) and extraction compatibility (3.1); classification, autoequivalences and Vec^ω_G (3.2–3.4)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"6bc19cc2eafb2ba1697544f779286b6e334bf35d365f9f559e2bb02dd40da1e3","roadmap":"PresentationsOfMonoidalCategories","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760"}-->
# Status: PresentationsOfMonoidalCategories

This file documents the status of the PresentationsOfMonoidalCategories roadmap up until `2255146` (2026-12-14T02:32:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0, the algebraic data, is done. The model category has its linear structure and every part of its monoidal structure except the pentagon, so it is not yet a monoidal category. Extraction is done, reconstruction is linear but not yet monoidal, and the gauge action on F-symbols has begun Layer 3. Braidings, rigidity and pivotal structures (Layers 4 to 6) have not begun.

### Named results

- **Extraction of F-symbols**: given a split simple family in a monoidal linear category and a normalized fusion basis, exactly one system of F-symbols expresses the associator in those bases. Over a nontrivial commutative ring, the multiplicities are the ranks of the fusion spaces ([`FusionBasis.existsUnique_fSymbols`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Extraction.html#TauCeti.FusionBasis.existsUnique_fSymbols)).
- **Linear reconstruction**: any category with a split simple family is `R`-linearly equivalent to the model, by an equivalence that sends each model simple to the corresponding `S_a`. The equivalence does not yet carry a monoidal structure ([`Reconstruction.equivalence`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Reconstruction.html#TauCeti.FSymbols.Reconstruction.equivalence)).
- **Gauge invariance of coherence**: a normalized change of fusion basis preserves the inverse laws, the triangle and each pentagon equation separately, so the gauge group acts on F-symbols ([`gaugeGroup.pentagonAt_changePreFSymbols`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Gauge.html#TauCeti.FusionRules.gaugeGroup.pentagonAt_changePreFSymbols)).
- **The model is abelian over a field**: by Jannsen's criterion: it is additive, idempotents split, and endomorphism rings are semisimple. The model is also finite semisimple ([`Model.instAbelian`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Abelian.html#TauCeti.FSymbols.Model.instAbelian)).
- **The associahedron lemma**: for a tensor bifunctor with a natural associator, any one of the six pentagon faces of the five-object associahedron follows from the other five ([`pentagonAt_tensor_outer_iff`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Associahedron.html#CategoryTheory.Functor.pentagonAt_tensor_outer_iff)).

### Notable definitions and infrastructure

- **The model's monoidal structure** ([`Model.instMonoidalCategoryStruct`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Tensor.html#TauCeti.FSymbols.Model.instMonoidalCategoryStruct)): the tensor product, associator and unitors, built for pre-F-symbols, with functoriality, naturality and the [triangle](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Tensor.html#TauCeti.FSymbols.Model.triangle). It does not use the pentagon, which is what 1.4 needs.
- **The gauge group** ([`FusionRules.gaugeGroup`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Gauge.html#TauCeti.FusionRules.gaugeGroup)): changes of fusion basis that are the identity whenever one factor is the unit, acting on pre-F-symbols and on F-symbols.
- **Reachable labels** ([`FusionRules.reach`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Reach.html#TauCeti.FusionRules.reach)): the README's `S(G)`, characterized as the labels occurring in left-associated words of generators. It is closed under fusion because invertible F-matrices make fusion support associative.

### Roadmap coverage

- **Layer 0 is done:** the data, relabeling and base change, and the consequences of invertibility. The index has no pre-R-symbols with pointwise hexagon predicates; the README uses them in 4.4.
- **Layer 1 is partial.** The model as a linear category with biproducts (1.1) is done. For 1.2, everything except the pentagon is in place: the `MonoidalCategory` instance and its preadditive and linear compatibilities are missing. Nothing from 1.3 is in the index: no standard bases, no base-change functor and no Grothendieck ring of the model. For 1.4, the abstract associahedron lemma and the reachable sets are in place. Still missing are its specialization to the model, the fourth-slot and first-slot reductions, and the constructors from generators.
- **Layer 2 is partial.** Split simple families (2.1) and extraction (2.2) are done. Reconstruction (2.3) is linear only, with no round trip. The abelian comparison (2.4) is done except for identifying the model's fusion coefficients with `N`.
- **Layer 3 is partial.** Of 3.1, only the gauge group and its action on F-symbols exist. Classification (3.2), autoequivalences (3.3) and the comparison with `Vec^ω_G` (3.4) are absent.
- **Layers 4 to 6 are untouched.**

## The frontier

- **The pentagon of the model (1.2)**: derive the model's pentagon from the pentagon of the F-matrices, and give the `MonoidalCategory` instance with `MonoidalPreadditive` and `MonoidalLinear`. Every remaining layer except 1.4 depends on this.
- **Generator reductions of the pentagon (1.4)**: show that the pentagon on model simples is equivalent to the pentagon predicate on the F-matrices, prove additivity in each argument, prove the fourth-slot and first-slot reductions over the reachable sets, and build the constructors from generators. All the inputs are now in place.
- **Monoidal reconstruction and the round trip (2.3)**: upgrade the linear equivalence to a monoidal one, and show that extraction from a model with its standard bases returns the original F-symbols. Fusion coefficients equal to `N` (2.4) belong here too. This needs the pentagon and the standard bases of 1.3.
- **Gauge equivalence of models (3.1)**: combine gauges with relabelings into one group, build the monoidal equivalence `Model P ≌ Model (g • P)`, and show that changing the fusion basis changes the extracted data by `g`. This needs the monoidal model.
- **Braidings from R-symbols (4.1)**: build the braiding on the model, and the pre-R-symbols needed for the hexagon reductions of 4.4. This needs the monoidal model.
