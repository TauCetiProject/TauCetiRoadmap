<!--tauceti-status:v1 {"roadmap":"ModelCategoryTheory","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"adjoint functor theorems (§7.1.2), complete-implies-cocomplete half of §7.1.3, functor categories (§7.1.4)","state":"partial"}],"readme_sha":"7658f5b0bb1e0dfc6c8adadbc026e19c01bc2ece57cdb810237d0a8b478e5b77","roadmap":"ModelCategoryTheory/AccessibleLimits","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"6660a1d39bd2b08eef6a2f3b0facb45e6008afc7e7038226c41b11577468b175","roadmap":"ModelCategoryTheory/WeakFactorizationSystems","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: ModelCategoryTheory

This file documents the status of the ModelCategoryTheory roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** This umbrella has two members, AccessibleLimits and WeakFactorizationSystems, and the only work so far sits in the last layer of AccessibleLimits. Completeness of locally presentable categories (§7.1.1) is proved. So is the cocomplete-implies-complete half of §7.1.3. The adjoint functor theorems, the rest of AccessibleLimits and all of WeakFactorizationSystems have not begun.

### Named results

- **Completeness of locally presentable categories** — every locally presentable category has all small limits ([`hasLimitsOfSize_of_isLocallyPresentable`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Presentable/LocallyPresentable.html#CategoryTheory.hasLimitsOfSize_of_isLocallyPresentable)). This is AR Cor. 1.28 and target §7.1.1. Finite limits are a separate instance, [`hasFiniteLimits_of_isLocallyPresentable`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Presentable/LocallyPresentable.html#CategoryTheory.hasFiniteLimits_of_isLocallyPresentable).
- **Cocomplete accessible categories are complete** — a κ-accessible category with all small colimits has all small limits ([`IsCardinalAccessibleCategory.hasLimitsOfSize`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Presentable/LocallyPresentable.html#CategoryTheory.IsCardinalAccessibleCategory.hasLimitsOfSize)). This is one direction of AR Cor. 2.47 (§7.1.3).
- **Completeness from a small dense functor** — a locally small cocomplete category that receives a dense functor from a small category is complete ([`IsDense.hasLimitsOfSize`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Functor/KanExtension/Dense.html#CategoryTheory.Functor.IsDense.hasLimitsOfSize)). Both results above are derived from it.

### Notable definitions and infrastructure

- **Dense functors give reflective embeddings into presheaves** — for a dense functor from a small category into a locally small cocomplete category, restricted Yoneda is fully faithful, and the left Kan extension along Yoneda is its left adjoint ([`IsDense.reflectiveRestrictedShrinkYoneda`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Functor/KanExtension/Dense.html#CategoryTheory.Functor.IsDense.reflectiveRestrictedShrinkYoneda)). This is the reflective-subcategory step that the roadmap's proof routes for §7.1.1 and §7.1.3 rely on.

### Roadmap coverage

- **AccessibleLimits.** Layer 7 is partial. §7.1.1 is done and §7.1.3 is half done. Still open: the adjoint functor theorems (§7.1.2), the complete-implies-cocomplete direction of §7.1.3, and local presentability of functor categories (§7.1.4). Layers 1–6 (equifiers, inserters, pseudopullbacks and isofibrations, diagram categories, algebras and coalgebras, and the cardinal-free forms) are untouched.
- **WeakFactorizationSystems.** All five layers are untouched: lifting classes, the small object argument, accessible weak factorization systems, lifting along adjunctions, and algebraic weak factorization systems.

## The frontier

- **Functor categories into locally presentable categories (AccessibleLimits §7.1.4)** — show that `C ⥤ K` is locally presentable for small `C` and locally presentable `K`. Its stated prerequisite, §7.1.1, is now available.
- **The adjoint functor theorems (AccessibleLimits §7.1.2)** — a colimit-preserving functor from a locally presentable category to a locally small one is a left adjoint, and an accessible limit-preserving functor between locally presentable categories is a right adjoint. The roadmap routes both through the general adjoint functor theorem, using §7.1.1, which has landed. Parts WeakFactorizationSystems and CylinderModelStructures consume this.
- **Complete accessible categories are cocomplete (AccessibleLimits §7.1.3, converse)** — use the solution-set condition to give restricted Yoneda into presheaves a left adjoint, then conclude cocompleteness from reflectivity.
- **The small object argument in a locally presentable category (WeakFactorizationSystems §2.1.1–§2.1.2)** — every small set of maps admits the small object argument and generates a weak factorization system. The layer depends only on Mathlib.
- **Equifiers and lifting classes (AccessibleLimits Layer 1, WeakFactorizationSystems Layer 1)** — these are the foundational layers of each member, and both depend only on Mathlib, so they can start now.
