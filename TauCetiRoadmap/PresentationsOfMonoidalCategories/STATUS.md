<!--tauceti-status:v1 {"roadmap":"PresentationsOfMonoidalCategories","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052","ts":"2026-12-28T05:27:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"the derived unit triangles F^{ubc}_d = F^{abu}_d = 1 (1.3) and F-symbols determined by a generating third slot (1.5)","state":"partial"},{"id":"Layer 2","remaining":"fusionCoeff = N for the model (2.4), splitting bases (2.5), path bases (2.6)","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"braided gauge equivalence and classification (4.3); reversed braiding, generator determination, braid-reversing equivalences, comparison (4.5-4.8)","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"536d870d47f700b1885204ce46cc14ec173b86ff7699e0a4b78628087bc79ba7","roadmap":"PresentationsOfMonoidalCategories","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052"}-->
# Status: PresentationsOfMonoidalCategories

This file documents the status of the PresentationsOfMonoidalCategories roadmap up until `889d196` (2026-12-28T05:27:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0, 3, 5 and 6 are done. Over a commutative ring, monoidal categories with a split simple family are classified by their F-symbols, along with their autoequivalences, duals, pivotal and spherical structures. Layers 1, 2 and 4 are partial: the README's newer sections (1.5, 2.5, 2.6 and 4.5–4.8) have not begun, and neither has braided classification. Twists and the S-matrix (Layer 7) are untouched.

### Named results

- **The classification of models**: over a nontrivial commutative ring, two models are `R`-linearly monoidally equivalent exactly when their F-symbols differ by a relabeling followed by a normalized gauge ([`Model.exists_linear_monoidal_equivalence_iff`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Classification.html#TauCeti.FSymbols.Model.exists_linear_monoidal_equivalence_iff)). Linearity matters here: the Galois-conjugate Fibonacci and Yang–Lee data over `ℚ(√5)` have [inequivalent models](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Fibonacci.html#TauCeti.FSymbols.not_exists_linear_monoidal_equivalence_yangLeeSqrtFive).
- **Autoequivalences of a model**: relabelings and gauges that fix `P` [map onto](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Model/Autoequivalence.html#TauCeti.FSymbols.Model.autoequivalenceHom_surjective) the linear monoidal autoequivalences up to monoidal isomorphism, with [kernel the coboundaries](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Model/Autoequivalence.html#TauCeti.FSymbols.Model.ker_autoequivalenceHom) `∂η`.
- **Reconstruction, monoidal and braided**: a category with a split simple family and a normalized fusion basis is [monoidally equivalent](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Reconstruction/Monoidal.html#TauCeti.FSymbols.Reconstruction.extractedEquivalenceMonoidal) to the model of its extracted F-symbols. When the category is braided, the reconstruction functor is [braided](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Reconstruction/Braided.html#TauCeti.FSymbols.Reconstruction.extractedBraided) for the extracted R-symbols.
- **Pivotal and spherical structures in F-symbols**: pivotal structures [correspond to](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Pivotal.html#TauCeti.FSymbols.IsDuality.pivotalEquiv) units `t_a` with `t_a t_b • D^{ab}_c = t_c • 1`, and such a structure is [spherical](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Spherical.html#TauCeti.FSymbols.IsDuality.sphericalCategory_iff) exactly when `t_a² = s_a / s_ā`.
- **Rigidity in F-symbols**: a category with a fusion basis is rigid exactly when its labels carry an involution `a ↦ ā` such that the unit occurs once in `ā ⊗ a` and every zigzag scalar is a unit ([`FusionBasis.nonempty_rigidCategory_iff`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Rigidity.html#TauCeti.FusionBasis.nonempty_rigidCategory_iff)).

### Notable definitions and infrastructure

- **The model category** ([`Model.instMonoidalCategory`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Model/Pentagon.html#TauCeti.FSymbols.Model.instMonoidalCategory)): graded bases with grade-wise matrices. Every classification statement concerns this category. Base change along a ring homomorphism is now [monoidal](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Model/BaseChange.html#TauCeti.FSymbols.Model.baseChangeMonoidal).
- **The group of relabelings and gauges** ([`FusionRules.RelabelingGaugeGroup`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Gauge/Relabeling.html#TauCeti.FusionRules.RelabelingGaugeGroup)): its orbits are the equivalence classes of models, and its stabilizers give the autoequivalences. It also [acts on pairs](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Gauge/RSymbols.html#TauCeti.FusionRules.gaugeGroup.instMulActionSigmaRSymbols) of F- and R-symbols, which is where braided classification will start.
- **The double-dual matrix** ([`IsDuality.doubleDual`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/DoubleDual.html#TauCeti.FSymbols.IsDuality.doubleDual)): `D^{ab}_c` gives the double mate of each fusion basis vector, and it is the matrix in the pivotal condition.

### Roadmap coverage

- **Layers 0, 3, 5 and 6 are done.** This window completed Layer 3 with the autoequivalences (3.3) and all of Layer 6 (6.1–6.3).
- **Layer 1 is partial.** 1.1, 1.2 and 1.4 are done. In 1.3, monoidal base change is now in place, but the index has no derived unit triangles `F^{ubc}_d = F^{abu}_d = 1`. Nothing has landed for 1.5, the statement that F-symbols are determined by a generating third slot.
- **Layer 2 is partial.** Extraction and the round trip (2.2, 2.3) are done. 2.4 lacks the identification `fusionCoeff k = N` for the model. Splitting bases (2.5) and path bases (2.6) have not begun.
- **Layer 4 is partial.** 4.1, 4.2 (braided reconstruction included) and 4.4 are done. 4.3 has the gauge action on pairs but no braided equivalence `Model P ≌ Model (g • P)` and no braided classification. Nothing has landed for 4.5–4.8: the reversed braiding, determination on generators, braid-reversing equivalences and comparison on generators.
- **Layer 7 is untouched.**

## The frontier

- **Braided gauge equivalence and classification (4.3)**: show that `Model P ≌ Model (g • P)` is braided, then carry the classification and the autoequivalence theorem over to pairs `(P, R)`. Both prerequisites, 3.3 and 4.1, are done.
- **The reversed braiding and splitting bases (4.5, 2.5)**: define `X.reverse` and the contragredient F-symbols, then identify the braiding matrices in splitting bases. 4.5 also needs 4.2, which is done, and the twist formulas of Layer 7 depend on it.
- **Twists and the S-matrix (Layer 7)**: Layer 6 supplies the spherical structure and dimensions. What remains is the trace formula for the twist, the ribbon property and the S-matrix formulas. This waits on 4.5.
- **Unit triangles and the generating third slot (1.3, 1.5)**: derive `F^{ubc}_d = F^{abu}_d = 1` from the triangle and pentagon, and then prove the extensionality lemma of 1.5. 4.6 and 4.8 reuse that lemma.
- **Fusion coefficients of the model (2.4)**: over a field, identify `fusionCoeff k` of the model with `N`. The model is already abelian and finite semisimple, with its simple classes indexed by the labels.
