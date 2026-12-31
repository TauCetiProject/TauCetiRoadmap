<!--tauceti-status:v1 {"roadmap":"StableHomotopyKTheory","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.4, compactly generated product §1.9, coverings §§1.19–1.20, tree presentation §1.22, twisted chains §§1.26–1.27, group nerves §§1.28–1.31, §1.34","state":"partial"},{"id":"Layer 2","remaining":"π₁-action §2.6, excisive triads §2.13, simplicial spaces and homotopy colimits §§2.17–2.30 except §2.22, prefibred Theorem B §2.35, group extensions §2.36","state":"partial"},{"id":"Layer 3","remaining":"Poincaré-sphere example §3.1, H₂ vanishing §3.2, perfect radical §3.8, plus construction by cells §§3.10–3.13, §3.16 onward","state":"partial"},{"id":"Layer 4","remaining":"H-structure §4.2 and group completion §4.6 onward; checks of §§4.3–4.5; Aut injectivity","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"74ee48bab4177b50f4bd95f1b9f73ff55510881b48efa4248a3ba0236197879e","roadmap":"StableHomotopyKTheory","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: StableHomotopyKTheory

This file documents the status of the StableHomotopyKTheory roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Quillen's Theorems A and B, the summit of Layer 2, are proved, along with quasifibrations and the Dold–Thom criteria. Layers 1, 2, 3 and 4 are all partial. Layer 1 lacks coverings and the local-coefficient homology of BC. Layer 2 lacks simplicial spaces and homotopy colimits. Layer 3 has acyclic maps but no plus construction. Layer 4 has S⁻¹S and K₀ but no group completion. Layers 5, 6 and 7 have not begun.

### Named results

- **Quillen's Theorem A.** If every comma category F↓d has a contractible classifying space, then BF is a homotopy equivalence. The dual, prefibred and precofibred forms are also proved ([`classifyingSpaceHomotopyEquivOfCostructuredArrow`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ClassifyingSpace/Category/TheoremA.html#CategoryTheory.Functor.classifyingSpaceHomotopyEquivOfCostructuredArrow)).
- **Quillen's Theorem B.** Suppose base change between comma categories induces weak equivalences of classifying spaces. Then B(F↓d) → hofib(BF, d) is a weak equivalence. This holds in both comma forms, and also as homotopy-cartesian squares ([`isWeakHomotopyEquivalence_costructuredArrowToHomotopyFiber`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ClassifyingSpace/Category/TheoremB.html#CategoryTheory.Functor.isWeakHomotopyEquivalence_costructuredArrowToHomotopyFiber)).
- **Acyclic maps are the local-coefficient homology isomorphisms.** A map to a path-connected space is acyclic exactly when it induces isomorphisms on homology with every local system ([`isAcyclicMap_iff_isIso_twistedHomologyMap`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Singular/Acyclic/LocalCoefficients.html#ContinuousMap.isAcyclicMap_iff_isIso_twistedHomologyMap)).
- **The fundamental groupoid of BC is C[C⁻¹].** The edge functor identifies the localisation of C at all arrows with Π₁(BC). So π₁(BC, c) is the automorphism group of c there ([`freeGroupoidEquivalence`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ClassifyingSpace/Category/Localization.html#TauCeti.CategoryTheory.classifyingSpace.freeGroupoidEquivalence)).
- **π₀ of S⁻¹S is the Grothendieck group.** For a braided monoidal groupoid S, the components of K(S) = B(S⁻¹S) correspond to the Grothendieck group of the monoid of isomorphism classes ([`locComponentsEquiv`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Action/ActionCategory/GrothendieckGroup.html#TauCeti.MonoidalActionCategory.locComponentsEquiv)).

### Notable definitions and infrastructure

- **Quasifibrations** ([`IsQuasifibration`](https://taucetiproject.org/docs/TauCeti/Topology/Homotopy/Quasifibration/Basic.html#ContinuousMap.IsQuasifibration)) are maps whose strict fibres are weakly equivalent to their homotopy fibres. They come with the strict-fibre exact sequence and the Dold–Thom criteria for open covers ([`isQuasifibration_of_iUnion_eq_univ`](https://taucetiproject.org/docs/TauCeti/Topology/Homotopy/Quasifibration/OpenCover.html#ContinuousMap.isQuasifibration_of_iUnion_eq_univ)), exhaustions and deformations.
- **Plus constructions as a recognition predicate.** An acyclic map whose kernel on π₁ is a given subgroup P ([`IsPlusConstruction`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Singular/Acyclic/PlusConstruction.html#ContinuousMap.IsPlusConstruction)). It forces P to be perfect and normal. Any geometric plus construction will be checked against it.
- **The K-theory space** K(S) = B(S⁻¹S) ([`kTheorySpace`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Action/ActionCategory/KGroup.html#TauCeti.MonoidalActionCategory.kTheorySpace)), on which group completion is to be built.

### Roadmap coverage

**Layer 1 is partial.** §§1.1–1.3, 1.5–1.8, 1.10–1.18, 1.21, 1.23–1.25 and 1.33 are done. For §1.22 only the parallel-pair check (π₁ = ℤ) exists, not the maximal-tree presentation. Still open: §1.4, the compactly generated product of §1.9, coverings of BC (§§1.19–1.20), twisted chains and the local-coefficient homology of BC (§§1.26–1.27), translation categories and the group-nerve comparisons (§§1.28–1.31), and §1.34.

**Layer 2 is partial.** §§2.1–2.5, 2.7–2.12, 2.14–2.16, 2.22 (Strøm's product theorem, [`prod_univ_union_univ_prod`](https://taucetiproject.org/docs/TauCeti/Topology/Homotopy/Extension/Prod.html#TauCeti.HasHomotopyExtensionProperty.prod_univ_union_univ_prod)) and 2.31–2.34 are done. Searches find nothing for the π₁-action of §2.6, a standalone excisive-triad statement (§2.13), simplicial spaces, homotopy colimits, Thomason's theorem and the spectral sequence (§§2.17–2.21, 2.23–2.30), prefibred Theorem B (§2.35) or group extensions (§2.36). Theorems A and B were proved without §§2.17–2.29, which remain on the roadmap but no longer block them.

**Layer 3 is partial.** §§3.3, 3.4, 3.7, 3.14 and 3.15 are done, as is §3.9 apart from its Poincaré-sphere checks. §3.6 is done only over simply connected bases, and §3.5 only as a criterion on maps through tensor coinvariants. Open are the acyclic space with nontrivial π₁ (§3.1), H₂ vanishing (§3.2), the perfect radical (§3.8), the cell construction (§§3.10–3.13) and everything from §3.16 on.

**Layer 4 is partial.** §4.1 is done, and so is §4.4 apart from its telescope check. §4.3 lacks the injectivity of Aut(s) → Aut(s ⊗ t) and its checks, and §4.5 lacks its two checks. §4.2 and §4.6 onward are open.

**Layers 5, 6 and 7 are untouched.**

## The frontier

- **The plus construction by cells (§§3.10–3.12):** build X⁺ by attaching 2- and 3-cells for a perfect normal subgroup P. Then show it satisfies `IsPlusConstruction`, with π₁ the quotient and integral homology unchanged.
- **Theorem B for prefibred functors and group extensions (§§2.35–2.36):** deduce that BF⁻¹(d) → BC → BD is a fibre sequence from Theorem B and the prefibred comma adjunction. Then apply this to BN → BG → BQ.
- **The perfect radical and superperfectness (§§3.2, 3.8):** construct the largest perfect subgroup with its normality and functoriality. Prove H₂(π₁F; ℤ) = 0 for acyclic F.
- **The H-structure on BS (§4.2):** the multiplication induced by the tensor, with its coherence homotopies. Group completion (§4.6 onward) is built on it.
- **Coverings and local-coefficient homology of BC (§§1.19–1.20, 1.26–1.27):** local systems on BC are identified with arrow-inverting functors, but coverings of BC and the comparison of twisted homology of BC with category homology are not yet stated.
