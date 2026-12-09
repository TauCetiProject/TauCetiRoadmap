<!--tauceti-status:v1 {"roadmap":"GeneralAlgebraicKTheory","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","remaining":"Q of the opposite category, the universal property of Q, small models, pi_1 BQ = K_0 and the higher K-groups","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"the exact category of conflations, additivity, resolution, devissage and Serre localization","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","remaining":"Frobenius pairs; octahedral axiom, uniqueness and extension property for Karoubi T; negative localization from 11.5 on","state":"partial"},{"id":"Layer 12","state":"untouched"},{"id":"Layer 13","state":"untouched"}],"readme_sha":"aa9f8626eed421b0c129851d15e56565fe7b5bb735e1bc866b3d2a661ada5825","roadmap":"GeneralAlgebraicKTheory","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: GeneralAlgebraicKTheory

This file documents the status of the GeneralAlgebraicKTheory roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Thomason's classification of dense triangulated subcategories by subgroups of K₀ is done; it is the second of the roadmap's four headline theorems. The foundations are partial: the Q-construction exists as a category, the 3×3 lemma for exact categories is proved, and the idempotent completion is pretriangulated. Nothing homotopical has begun: no classifying spaces of Q, no higher K-groups, no plus or S-construction comparison, no Fundamental Theorem, no negative K-theory spectra.

### Named results

- **Thomason's classification** — for an essentially small triangulated category, subgroups of K₀ correspond exactly to dense, strictly full triangulated subcategories, and the correspondence is [an order isomorphism](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GrothendieckGroup/Triangulated/Dense.html#TauCeti.TriangulatedK0.classSubcategoryOrderIso) ([`DenseClasses.classification`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GrothendieckGroup/Triangulated/Dense.html#TauCeti.DenseClasses.classification)).
- **Thomason's membership criterion and injectivity** — an object lies in a dense subcategory A exactly when its class lies in the image of K₀(A), and K₀(A) → K₀(T) is injective ([`DenseClasses.membership_iff`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GrothendieckGroup/Triangulated/Dense.html#TauCeti.DenseClasses.membership_iff), [`DenseClasses.map_injective`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GrothendieckGroup/Triangulated/Dense.html#TauCeti.DenseClasses.map_injective)).
- **Thomason's stable-class lemma** — modulo a dense subcategory, objects up to adding summands from A form an abelian group, which is [isomorphic to K₀(T) modulo the image of K₀(A)](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GrothendieckGroup/Triangulated/Dense.html#TauCeti.StableClasses.equivQuotientK0); an object's class vanishes [exactly when it lies in A](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Triangulated/Dense.html#TauCeti.StableClasses.mk_eq_zero_iff).
- **The 3×3 lemma for exact categories** — in a 3×3 diagram whose columns and middle row are conflations, [the top row is a conflation exactly when the bottom row is](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Exact/ThreeByThree.html#TauCeti.ExactStructure.conflation_X₁_iff_conflation_X₃). When the columns and both outer rows are conflations, [the middle row is one too](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Exact/ThreeByThree.html#TauCeti.ExactStructure.conflation_X₂_of_conflation_X₁_of_conflation_X₃).

### Notable definitions and infrastructure

- **[Quillen's Q-construction](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Exact/QConstruction.html#TauCeti.ExactStructure.QConstruction)** — morphisms are deflation–inflation spans, composed by pullback. Each has a [reversed-deflation–inflation normal form](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Exact/QConstruction.html#TauCeti.ExactStructure.QConstruction.ofDeflation_comp_ofInflation), [isomorphisms come from the original category](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Exact/QConstruction.html#TauCeti.ExactStructure.QConstruction.isIso_iff_exists_iso), and [maps out of zero are admissible subobjects](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Exact/QConstruction.html#TauCeti.ExactStructure.QConstruction.homFromZeroEquiv). This is the object every higher K-group in the roadmap is built from.
- **[The pretriangulated idempotent completion](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Triangulated/Karoubi.html#CategoryTheory.Idempotents.Karoubi.instPretriangulated)** — Karoubi T carries the induced shift, with retracts of image triangles as its distinguished triangles, and the embedding is a triangle functor. Negative localization needs this.
- **Splitting in pretriangulated categories** — [a retract is a direct summand](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Triangulated/Biproduct.html#CategoryTheory.Retract.exists_iso_biprod), and [every element of triangulated K₀ is the class of one object](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GrothendieckGroup/Triangulated/Basic.html#TauCeti.TriangulatedK0.of_surjective). These are the tools behind Thomason's argument.

### Roadmap coverage

- **Layer 11 is partial.** The stable-class quotient (§11.3) and the K₀ criterion (§11.4) are done. Triangulated idempotent completion (§11.4a) has its pretriangulation and the triangle-functor embedding. It still lacks the octahedral axiom, uniqueness, the extension and restriction equivalence, and the two cofinality comparisons. Frobenius pairs (§11.1–11.2) and §11.5 onward are untouched.
- **Layer 2 is partial.** §2.1 is done apart from identifying Q of the opposite category. The universal property, small models, π₁ = K₀ and the K-groups (§2.2–2.6) are untouched.
- **Layer 4 is partial.** The 3×3 lemma (§4.1) is done. The exact category of conflations, additivity, resolution, dévissage and localization are untouched.
- **Layers 1, 3, 5–10, 12 and 13 are untouched.** Nothing toward them has landed under this roadmap.

The record of what landed is partial, since not every declaration was listed. Some smaller pieces may already exist without being reflected here.

## The frontier

- **Triangulated idempotent completion (§11.4a)** — prove the octahedral axiom for Karoubi T when T is triangulated, uniqueness of the pretriangulation, and the extension property for idempotent-complete targets. After that, the two cofinality comparisons used by negative localization.
- **The universal property of Q (§2.2) and Q of the opposite (§2.1)** — extend object, inflation and deflation data to functors out of Q, then induce Q-functors from exact functors. This sits directly on the new span calculus.
- **The exact category of conflations (§4.2)** — give conflations the componentwise exact structure, using the 3×3 lemma, as the input to the Additivity theorem.
- **π₁ of BQ is K₀ (§2.4)** — this needs the Layer 1 realization and homotopy tools, which have not been started here and are partly expected from StableHomotopyKTheory.
- **Frobenius pairs (§11.1–11.2)** — define the pair and its derived Verdier quotient, plus the factorization lemma. These open the rest of Layer 11 now that the stable-class lemma is in place.
