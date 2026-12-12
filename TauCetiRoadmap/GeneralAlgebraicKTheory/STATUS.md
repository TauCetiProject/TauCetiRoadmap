<!--tauceti-status:v1 {"roadmap":"GeneralAlgebraicKTheory","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","remaining":"small models, pi_1 BQ = K_0, the K-groups and their elementary properties (§2.3–2.6)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"the Additivity theorem, resolution, devissage, Serre localization and §4.16–4.17","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","remaining":"Frobenius pairs; octahedral axiom, uniqueness and extension property for Karoubi T; negative localization from 11.5 on","state":"partial"},{"id":"Layer 12","state":"untouched"},{"id":"Layer 13","state":"untouched"}],"readme_sha":"591edfd5cc44d6c544fbe5939c224c80c4e4c8af23ae20db9aa322b106905930","roadmap":"GeneralAlgebraicKTheory","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: GeneralAlgebraicKTheory

This file documents the status of the GeneralAlgebraicKTheory roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Thomason's classification of dense triangulated subcategories, one of the roadmap's four headline theorems, is done. The algebraic foundations of Quillen K-theory are now solid: Q(E) has its universal property and is functorial, the exact category of conflations exists, and its K₀ splits. Nothing homotopical has begun. There are no classifying spaces of Q, no higher K-groups, no comparison with the plus construction or the S-construction, no Fundamental Theorem and no negative K-theory spectra.

### Named results

- **Thomason's classification** — in an essentially small triangulated category, subgroups of K₀ correspond exactly to dense, strictly full triangulated subcategories, by [an order isomorphism](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GrothendieckGroup/Triangulated/Dense.html#TauCeti.TriangulatedK0.classSubcategoryOrderIso) ([`DenseClasses.classification`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GrothendieckGroup/Triangulated/Dense.html#TauCeti.DenseClasses.classification)).
- **Thomason's membership criterion and injectivity** — an object lies in a dense subcategory A exactly when its class lies in the image of K₀(A), and K₀(A) → K₀(T) is injective ([`DenseClasses.membership_iff`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GrothendieckGroup/Triangulated/Dense.html#TauCeti.DenseClasses.membership_iff), [`DenseClasses.map_injective`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GrothendieckGroup/Triangulated/Dense.html#TauCeti.DenseClasses.map_injective)).
- **The universal property of the Q-construction** — values on objects, inflations (covariantly) and deflations (contravariantly) that agree around bicartesian squares [extend to a functor out of Q(E)](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Exact/QConstruction/Functor.html#TauCeti.ExactStructure.QConstruction.lift), and they [determine that functor uniquely](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Exact/QConstruction/Functor.html#TauCeti.ExactStructure.QConstruction.functor_ext).
- **The 3×3 lemma for exact categories** — in a 3×3 diagram whose columns and middle row are conflations, [the top row is a conflation exactly when the bottom row is](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Exact/ThreeByThree.html#TauCeti.ExactStructure.conflation_X₁_iff_conflation_X₃). When the columns and both outer rows are conflations, [so is the middle row](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Exact/ThreeByThree.html#TauCeti.ExactStructure.conflation_X₂_of_conflation_X₁_of_conflation_X₃).
- **K₀ of conflations splits** — the subobject and quotient functors identify [K₀ of the conflation category with K₀(E) × K₀(E)](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GrothendieckGroup/Conflation.html#TauCeti.ExactK0.conflationCategoryEquiv), and the inverse is given by split sequences (Weibel II.9.3.1). This is the degree-zero case of Additivity.

### Notable definitions and infrastructure

- **[Quillen's Q-construction](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Exact/QConstruction.html#TauCeti.ExactStructure.QConstruction)** — its morphisms are deflation–inflation spans, composed by pullback. Exact functors [induce Q-functors](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Exact/QConstruction/Functor.html#TauCeti.ExactStructure.QConstruction.map), and Q of the opposite exact category is [isomorphic to Q(E)](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Exact/QConstruction/Opposite.html#TauCeti.ExactStructure.QConstruction.opIsoCat). Every higher K-group in the roadmap will be read off from this category.
- **[The exact category of conflations](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Exact/Conflation/ExactStructure.html#TauCeti.ExactStructure.conflationCategory)** — it has the componentwise exact structure, with exact subobject, total and quotient functors and an exact [split-sequence functor](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Exact/Conflation/ExactStructure.html#TauCeti.ExactStructure.ConflationCategory.biprodShortComplexFunctor). The Additivity theorem is stated in terms of this category.
- **[The pretriangulated idempotent completion](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Triangulated/Karoubi.html#CategoryTheory.Idempotents.Karoubi.instPretriangulated)** — Karoubi T carries the induced shift, and the embedding of T into it is a triangle functor. Negative localization needs this.

### Roadmap coverage

- **Layer 2 is partial.** §2.1 and §2.2 are done: the Q-category, its normal form, its opposite, its universal property and its functoriality. Small models, π₁BQ = K₀, the K-groups and their elementary properties (§2.3–2.6) are untouched.
- **Layer 4 is partial.** §4.1 (the 3×3 lemma) and §4.2 (the exact category of conflations) are done. Essential smallness is proved for short complexes, and the conflation category sits inside them as a full subcategory. Additivity, resolution, dévissage, Serre localization and §4.16–4.17 are untouched.
- **Layer 11 is partial.** The stable-class quotient (§11.3) and the K₀ criterion (§11.4) are done. §11.4a has its pretriangulation but lacks the octahedral axiom, uniqueness, the extension property and the cofinality comparisons. Frobenius pairs (§11.1–11.2) and §11.5 onward are untouched.
- **Layers 1, 3, 5–10, 12 and 13 are untouched.**

Earlier windows were not fully itemized, so smaller pieces may exist that are not reflected here.

## The frontier

- **Triangulated idempotent completion (§11.4a)** — the octahedral axiom for Karoubi T when T is triangulated, uniqueness of the pretriangulation, and the extension property for idempotent-complete targets. After those come the two cofinality comparisons that negative localization uses.
- **Small exact models (§2.3)** — the algebraic part comes first: transport an essentially small exact category to a small model, and show that the induced Q-functors are independent of the model. This now sits directly on the functoriality of Q.
- **Frobenius pairs (§11.1–11.2)** — the pair, its derived Verdier quotient and the factorization lemma. These open the rest of Layer 11.
- **π₁BQ = K₀ and the K-groups (§2.4–2.5)** — these need the Layer 1 realization and homotopy tools, which have not started here and are expected in part from StableHomotopyKTheory.
- **The Additivity theorem (§4.3)** — its algebraic input (§4.2) is complete. What remains is the homotopy equivalence BQ of the conflation category ≃ BQ(E) × BQ(E), which is blocked on §2.5 and Layer 1.
