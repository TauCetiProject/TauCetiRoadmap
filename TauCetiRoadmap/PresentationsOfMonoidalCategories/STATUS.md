<!--tauceti-status:v1 {"roadmap":"PresentationsOfMonoidalCategories","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"derived unit triangles, base-change functor and Grothendieck ring of the model (1.3); model-level pentagon reductions and generator constructors (1.4)","state":"partial"},{"id":"Layer 2","remaining":"the round trip from the model's standard bases (2.3), and the model's fusion coefficients equal to N (2.4)","state":"partial"},{"id":"Layer 3","remaining":"relabeling-gauge group, Model P ≌ Model (g • P), extraction compatibility (3.1); classification, autoequivalences, Vec^ω_G (3.2–3.4)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"6bc19cc2eafb2ba1697544f779286b6e334bf35d365f9f559e2bb02dd40da1e3","roadmap":"PresentationsOfMonoidalCategories","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: PresentationsOfMonoidalCategories

This file documents the status of the PresentationsOfMonoidalCategories roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done. The model is now a monoidal category, and the main constructions of Layers 1 and 2 are in place: the monoidal model, extraction, and monoidal reconstruction. Still open there are the round trip, the generator reductions and the model's Grothendieck ring. Layer 3 has only the gauge action on F-symbols and invariance results for extraction. Braidings, rigidity and pivotal structures (Layers 4 to 6) have not begun.

### Named results

- **The model is monoidal**: for F-symbols satisfying the pentagon, the category of graded bases and grade-wise matrices is a monoidal category, with tensoring additive and `R`-linear in each variable ([`Model.instMonoidalCategory`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Model/Pentagon.html#TauCeti.FSymbols.Model.instMonoidalCategory)).
- **Monoidal reconstruction**: a category with a split simple family and a normalized fusion basis is `R`-linearly monoidally equivalent to the model of its extracted F-symbols, by an equivalence sending each model simple to the corresponding `S_a` ([`Reconstruction.extractedEquivalenceMonoidal`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Reconstruction/Monoidal.html#TauCeti.FSymbols.Reconstruction.extractedEquivalenceMonoidal)).
- **Extraction of F-symbols**: in such a category, exactly one system of F-symbols expresses the associator in the chosen bases, and the multiplicities are the ranks of the fusion spaces ([`FusionBasis.existsUnique_fSymbols`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Extraction.html#TauCeti.FusionBasis.existsUnique_fSymbols)).
- **Extraction is invariant under monoidal embeddings**: transporting a normalized fusion basis along a linear monoidal embedding leaves the extracted F-symbols unchanged, and so does changing the simple objects to isomorphic ones ([`FusionBasis.map_fSymbols`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/FusionBasisFunctor/Extraction.html#TauCeti.FusionBasis.map_fSymbols)).
- **Gauge invariance of coherence**: a normalized change of fusion basis preserves the inverse laws, the triangle and each pentagon equation separately ([`gaugeGroup.pentagonAt_changePreFSymbols`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Gauge.html#TauCeti.FusionRules.gaugeGroup.pentagonAt_changePreFSymbols)).

### Notable definitions and infrastructure

- **The model's canonical fusion-channel basis** ([`Model.simpleTensorBasis`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Tensor.html#TauCeti.FSymbols.Model.simpleTensorBasis)): bases of the morphisms from a tensor product of two simples to a simple, normalized by the unitors.
- **The gauge group** ([`FusionRules.gaugeGroup`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Gauge.html#TauCeti.FusionRules.gaugeGroup)): changes of fusion basis that are the identity whenever one factor is the unit, acting on pre-F-symbols and on F-symbols.
- **The associahedron lemma** ([`pentagonAt_tensor_outer_iff`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Associahedron.html#CategoryTheory.Functor.pentagonAt_tensor_outer_iff)): any one of the six pentagon faces of the five-object associahedron follows from the other five. Together with the [reachable label sets](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Reach.html#TauCeti.FusionRules.reach), this supplies the abstract inputs to the generator reductions.

### Roadmap coverage

- **Layer 0 is done**: the data, relabeling and base change, and the consequences of invertibility. The index has no pre-R-symbols with pointwise hexagon predicates, which the README uses in 4.4.
- **Layer 1 is partial.** The model (1.1) and its monoidal structure (1.2) are done. For 1.3, the canonical fusion-channel bases exist. The index has no derived unit triangles `F^{ubc}_d = F^{abu}_d = 1`, no base-change functor between models and no identification of the model's split Grothendieck ring. For 1.4, the associahedron lemma and the reachable sets are in place. Still missing are the model-level equivalence of the pentagon on simples with `PentagonAt`, the fourth-slot and first-slot reductions, and the constructors from generators.
- **Layer 2 is partial.** Split simple families (2.1), extraction (2.2) and monoidal reconstruction (2.3) are done. The round trip is missing. The abelian comparison (2.4) is done except for identifying the model's fusion coefficients with `N`.
- **Layer 3 is partial.** Of 3.1, only the gauge group and its action on F-symbols exist. Extraction is invariant under monoidal embeddings and changes of representatives. Gauge equivalence of models, the classification (3.2), autoequivalences (3.3) and the comparison with `Vec^ω_G` (3.4) are absent.
- **Layers 4 to 6 are untouched.**

## The frontier

- **The round trip (2.3) and fusion coefficients (2.4)**: package the model's canonical fusion-channel basis as a fusion basis of the model, and show that extraction returns the original F-symbols. The identification of the model's fusion coefficients with `N` belongs here too. The basis and its unit normalization are already proved.
- **Gauge equivalence of models (3.1)**: combine gauges with relabelings into one group, build the monoidal equivalence `Model P ≌ Model (g • P)`, and show that changing the fusion basis by `g` changes the extracted data by `g`. Its prerequisite, the monoidal model, is now in place.
- **Classification (3.2)**: two models are linearly monoidally equivalent iff their F-symbols differ by a relabeling followed by a gauge. Invariance of extraction under monoidal embeddings handles part of the "only if" direction. The rest needs 3.1 and the round trip.
- **Generator reductions of the pentagon (1.4)**: show that the pentagon on model simples is equivalent to the pentagon predicate on the F-matrices, prove the fourth-slot and first-slot reductions, and build the constructors from generators.
- **Braidings from R-symbols (4.1)**: build the braiding on the now-monoidal model, together with the pre-R-symbols needed for the hexagon reductions of 4.4.
