<!--tauceti-status:v1 {"roadmap":"GeneralAlgebraicKTheory","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"finite-poset contractibility criterion; roadmap-level forms of §§1.2–1.3 and §§1.5–1.8","state":"partial"},{"id":"Layer 2","remaining":"continuity of K_n in filtered colimits of exact categories (§2.6)","state":"partial"},{"id":"Layer 3","remaining":"filtered continuity and opposite-ring duality in §3.2; the plus comparison §§3.3–3.15","state":"partial"},{"id":"Layer 4","remaining":"Resolution theorem (§§4.5–4.6), dévissage, Serre localization, §4.16, naturality of §4.17","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","remaining":"Frobenius pairs; Verdier-quotient comparison and restriction equivalence in §11.4a; negative localization from §11.5 on","state":"partial"},{"id":"Layer 12","remaining":"Karoubi filtrations §§12.1–12.4; quotient lifting, cone–Frobenius comparison and agreement §§12.8–12.11","state":"partial"},{"id":"Layer 13","state":"untouched"}],"readme_sha":"709637f7db931e076ce4d95018d616b0853a2c3cf6acde815355a7b9dd4943f7","roadmap":"GeneralAlgebraicKTheory","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: GeneralAlgebraicKTheory

This file documents the status of the GeneralAlgebraicKTheory roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of the roadmap's four headline theorems are done: Thomason's classification and Ranicki's finiteness theorem. Quillen's K-theory of exact categories runs through Layer 2 to the Additivity theorem, and only filtered colimits are missing from Layer 2. Rings have functorial K-groups. The plus and S-construction comparisons, the Fundamental Theorem, negative K-theory and the triangulated-invariance counterexample have not begun.

### Named results

- **Quillen's Additivity theorem**: sending a conflation to its subobject and quotient gives [a homotopy equivalence](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Exact/QConstruction/Additivity.html#TauCeti.ExactStructure.QConstruction.outerFunctorHomotopyEquiv) from BQ of the conflation category to BQ(E) × BQ(E). As a consequence, [K_n(F₂) = K_n(F₁)·K_n(F₃)](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Exact/QConstruction/KGroup/Additivity.html#TauCeti.ExactStructure.KGroup.map_X₂_eq_mul) for a pointwise conflation of exact functors, and the same holds along finite filtrations.
- **Ranicki's finiteness theorem**: a finitely dominated bounded complex [is homotopy equivalent to a finite complex](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/FiniteDomination.html#TauCeti.FiniteDomination.rectification) over the idempotent completion. Such a complex [returns to A](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GrothendieckGroup/BoundedHomotopy/EulerCriterion.html#TauCeti.restrictedCompletion_eulerCriterion) exactly when its Euler characteristic lies in the image of K₀(A).
- **Thomason's classification**: in an essentially small triangulated category, subgroups of K₀ correspond to dense, strictly full triangulated subcategories, by [an order isomorphism](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GrothendieckGroup/Triangulated/Dense.html#TauCeti.TriangulatedK0.classSubcategoryOrderIso).
- **π₁ of the Q-construction is K₀**: loop classes give [an isomorphism](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Exact/QConstruction/KZero.html#TauCeti.ExactStructure.exactK0MulEquivKGroup) from the exact Grothendieck group to π₁(BQ(E), 0). All K-groups are [commutative](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Exact/QConstruction/KGroup/DirectSum.html#TauCeti.ExactStructure.isMulCommutative_kGroup), and their multiplication is the one induced by direct sum.
- **The Balmer–Schlichting theorem**: the idempotent completion of a triangulated category [is triangulated](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Triangulated/Karoubi/Triangulated.html#CategoryTheory.Idempotents.Karoubi.instIsTriangulated), and its pretriangulation is unique.

### Notable definitions and infrastructure

- **[The K-groups of an essentially small exact category](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Exact/QConstruction/KGroup/SmallModel.html#TauCeti.ExactStructure.SmallKGroup)**: K_n(E) = π_{n+1}BQ(E), computed on a small model. Changing the model gives [homotopy-equivalent classifying spaces](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Exact/QConstruction/KGroup/Equivalence.html#TauCeti.ExactEquiv.classifyingSpaceQCompare) that satisfy the cocycle law. Every comparison theorem is stated for this definition.
- **[The K-groups of a ring](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FiniteProjective/KGroup/Basic.html#TauCeti.AlgebraicKGroup)**: K_n(R) is π_{n+1}BQ(P(R)), functorial in ring maps through extension of scalars and [compatible with finite products](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FiniteProjective/KGroup/Prod.html#TauCeti.AlgebraicKGroup.piEquiv). This is the object the plus comparison and the Fundamental Theorem will speak about.
- **[The restricted completion](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GrothendieckGroup/BoundedHomotopy/RestrictedCompletion.html#CategoryTheory.Functor.restrictedCompletion)**: the objects of the idempotent completion whose classes come from U. Finitely dominated complexes have finite models over it, which is the input the quotient fibre of Layer 12 needs.

### Roadmap coverage

- **Layer 1 is partial.** Quillen's [Theorem A](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ClassifyingSpace/Category/TheoremA.html#CategoryTheory.Functor.classifyingSpaceHomotopyEquivOfCostructuredArrow) and Theorem B are in the index. So are the [filtered-colimit comparison on homotopy groups](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ClassifyingSpace/Category/FilteredColimit.html#TauCeti.CategoryTheory.isColimitHomotopyGroupClassifyingSpace) and a weak equivalence B(C × D) → BC × BD for all categories. The finite-poset contractibility criterion was not found. The roadmap-level forms of §§1.2–1.3 and §§1.5–1.8 are not established here.
- **Layer 2 is partial.** §§2.1–2.5 are done. In §2.6, products, opposites and the direct-sum description of the group law are done; continuity in filtered colimits is missing.
- **Layer 3 is partial.** In §§3.1–3.2, the ring K-groups, their functoriality, finite products and degree-zero naturality are done. Filtered continuity and the duality K_n(Rᵒᵖ) ≅ K_n(R) were not found. §§3.3–3.15, the plus comparison, are untouched.
- **Layer 4 is partial.** §§4.1–4.4 are done, and so is §4.17 apart from naturality in squares. §§4.5–4.14 (resolution, dévissage and Serre localization in higher degrees) and §4.16 are untouched.
- **Layer 11 is partial.** §11.3, §11.4 and most of §11.4a are done. The Verdier-quotient comparison and Frobenius pairs are missing.
- **Layer 12 is partial.** §§12.5–12.7 are done; §§12.1–12.4 and §§12.8–12.11 are untouched.
- **Layers 5–10 and 13 are untouched.**

## The frontier

- **Filtered colimits (§2.6, §3.2)**: what remains is giving a filtered colimit of exact categories its descended conflations and proving continuity of K_n. This includes the idempotent-matrix descent for rings. The homotopy-group comparison for classifying spaces it relies on already exists.
- **The Resolution theorem (§§4.5–4.6)**: the length-one comparison is done. Still needed are the bounded-resolution subcategories H_n, with their closure properties, and their filtered union, which waits on §2.6 continuity. For rings this also gives the identification of K-theory with G-theory.
- **Dévissage and Serre localization (§§4.7–4.14)**: only the degree-zero dévissage supplier exists. The higher statements need the comma-category models of §§4.9–4.13, which go through Theorem A.
- **The plus comparison (§§3.3–3.14)**: none of it has started. §4.16, the identification of additive K₁ with split-exact Q-theory, waits on §3.12.
- **Finishing §11.4a and Frobenius pairs (§§11.1–11.2)**: the Verdier-quotient comparison B/A → B^♮/A^♮ and the derived Verdier quotient of a Frobenius pair. Negative localization depends on both.
