<!--tauceti-status:v1 {"roadmap":"GeneralAlgebraicKTheory","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2","ts":"2026-12-23T00:09:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"finite-poset contractibility criterion, filtered-colimit comparison on homotopy groups, plus construction, §§1.2–1.8","state":"partial"},{"id":"Layer 2","remaining":"commutativity of K_n for n ≥ 1, small-model cocycle law and BQ homotopy equivalence, products and filtered colimits (§2.6)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"the Additivity theorem, resolution, dévissage, Serre localization, §4.16, naturality of §4.17","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","remaining":"Frobenius pairs; Verdier-quotient comparison and restriction equivalence in §11.4a; negative localization from §11.5 on","state":"partial"},{"id":"Layer 12","state":"untouched"},{"id":"Layer 13","state":"untouched"}],"readme_sha":"709637f7db931e076ce4d95018d616b0853a2c3cf6acde815355a7b9dd4943f7","roadmap":"GeneralAlgebraicKTheory","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2"}-->
# Status: GeneralAlgebraicKTheory

This file documents the status of the GeneralAlgebraicKTheory roadmap up until `5bfb6b7` (2026-12-23T00:09:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Thomason's classification, one of the roadmap's four headline theorems, is done. Quillen's K-theory of exact categories now runs from Q(E) to the K-groups K_n(E) = π_{n+1}BQ(E), including the identification of π₁BQ(E) with the Grothendieck group. Still open in Layer 2 are commutativity in positive degrees and model independence. Additivity, the plus and S-construction comparisons, the Fundamental Theorem and the negative K-theory spectra have not begun.

### Named results

- **Thomason's classification** — in an essentially small triangulated category, subgroups of K₀ correspond exactly to dense, strictly full triangulated subcategories, by [an order isomorphism](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GrothendieckGroup/Triangulated/Dense.html#TauCeti.TriangulatedK0.classSubcategoryOrderIso).
- **π₁ of the Q-construction is K₀** — sending an object to its loop class gives [an isomorphism](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Exact/QConstruction/KZero.html#TauCeti.ExactStructure.exactK0MulEquivKGroup) from the exact Grothendieck group to K₀(E) = π₁(BQ(E), 0). This makes K₀(E) [commutative](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Exact/QConstruction/KZero.html#TauCeti.ExactStructure.isMulCommutative_kGroup_zero), and the isomorphism is natural in exact functors.
- **The Balmer–Schlichting theorem** — the idempotent completion of a triangulated category is [triangulated](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Triangulated/Karoubi/Triangulated.html#CategoryTheory.Idempotents.Karoubi.instIsTriangulated), and its pretriangulation is [unique](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Triangulated/Karoubi/Triangulated.html#CategoryTheory.Idempotents.Karoubi.eq_instPretriangulated). [Cofinality](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Triangulated/Karoubi/Basic.html#CategoryTheory.Idempotents.Karoubi.instIsTriangulatedKaroubiEquivalenceOfIsTriangulated) also holds: a fully faithful, summand-dense triangle functor induces a triangle equivalence of completions.
- **Exactness at additive K₁ without fullness** — for a summand-dense additive functor T : C → D, the kernel of the boundary K₁ᴮ(D) → K₀(T) is [the image of K₁ᴮ(C)](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GrothendieckGroup/Relative/KernelBoundary.html#TauCeti.RelativeK0.exact_bassK1Map_boundary). It also holds for a ring map R → S.
- **The universal property of the Q-construction** — compatible values on objects, inflations and deflations [extend to a functor out of Q(E)](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Exact/QConstruction/Functor.html#TauCeti.ExactStructure.QConstruction.lift), and they determine that functor uniquely.

### Notable definitions and infrastructure

- **[Quillen's K-theory space](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Exact/QConstruction/KGroup.html#TauCeti.ExactStructure.KTheorySpace) and [the K-groups](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Exact/QConstruction/KGroup.html#TauCeti.ExactStructure.KGroup)** — K(E) = ΩBQ(E) and K_n(E) = π_{n+1}(BQ(E), 0), functorial in exact functors, with base-point change along zero objects. Every later comparison theorem is stated in these terms.
- **[The loop class of an object](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Exact/QConstruction/FundamentalGroup.html#TauCeti.ExactStructure.loopClass)** — the loop out along 0 ↣ X and back along X ↠ 0, multiplicative on conflations. It is how degree-zero classes enter the topology, and later degree-zero comparisons will be stated through it.
- **[Small exact models](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Exact/SmallModel.html#TauCeti.SmallExactModel)** — an essentially small exact category has one. An exact equivalence induces [an equivalence of Q-constructions](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Exact/QConstruction/Equivalence.html#TauCeti.ExactEquiv.qEquivalence), independent of the chosen models.

### Roadmap coverage

- **Layer 1 is partial.** Classifying spaces have homotopies from natural transformations, homotopy equivalences from equivalences and adjunctions, and opposites. Products are covered when one factor is locally compact, and functors to a group extend over the fundamental groupoid. Filtered colimits are compared only on homology. Not found in the index: the finite-poset contractibility criterion, the filtered-colimit comparison on homotopy groups, the plus construction, and §§1.2–1.8 generally.
- **Layer 2 is partial.** §2.1, §2.2 and §2.4 are done. §2.5 lacks a stated commutativity of K_n for n ≥ 1 and the check K₀ = ℤ for vector spaces. §2.3 lacks the three-model cocycle law and a homotopy equivalence of BQ. Of §2.6, only Q of the opposite category exists.
- **Layer 4 is partial.** The 3×3 lemma (§4.1), the exact category of conflations with its degree-zero additivity (§4.2), and exactness at additive K₁ (§4.17) are done. §4.17 still lacks naturality in squares and the comparison with §4.16. Additivity, resolution, dévissage, Serre localization and §4.16 are untouched.
- **Layer 11 is partial.** §11.3, §11.4 and most of §11.4a are done. §11.4a lacks the restriction equivalence on triangle functors and the Verdier-quotient comparison B/A → B^♮/A^♮. §11.1–11.2 and §11.5 onward are untouched.
- **Layers 3, 5–10, 12 and 13 are untouched.** Layer 8 has none of its homotopy-fibre targets, although the low-degree relative sequence it builds on now exists.

## The frontier

- **Commutativity and model independence (§2.5, §2.3, §2.6)** — degree zero is settled. Still needed: commutativity of K_n for n ≥ 1, the K₀ = ℤ check for vector spaces via the new isomorphism, change of small model, and invariance under finite products and filtered colimits.
- **The Additivity theorem (§4.3)** — its algebraic input is complete. What remains is the homotopy equivalence BQ(conflations) ≃ BQ(E) × BQ(E). It needs Quillen's Theorem A (§1.4), which is not in the index.
- **Finishing §11.4a** — the Verdier-quotient comparison B/A → B^♮/A^♮ with the restriction equivalence on triangle functors. Negative localization depends on it.
- **Frobenius pairs (§11.1–11.2)** — the pair, its derived Verdier quotient and the factorization lemma, which open the rest of Layer 11.
- **Additive K₁ and Q-theory (§4.16, rest of §4.17)** — identify K₁ᴮ(C) with K₁ of the split exact structure and make the §4.17 sequence natural. This waits on the group-completion comparison of §3.12 in the untouched Layer 3.
