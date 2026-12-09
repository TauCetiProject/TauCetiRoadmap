<!--tauceti-status:v1 {"roadmap":"StableHomotopyKTheory","to_sha":"faebe01bee4552a699d4676eca129a782bc73317","ts":"2026-12-07T10:52:47Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"realisation geometry 1.2-1.6, products 1.8-1.9, filtered colimits 1.14-1.17, pi0/pi1 and coverings 1.18-1.22, local coefficients, group-nerve comparisons","state":"partial"},{"id":"Layer 2","remaining":"quasifibrations, Dold-Lashof criteria, realisation of simplicial spaces, Quillen's Theorems A and B","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"pi0 of B(Core S); the H-structure 4.2; S^-1 S and its pi0 (4.3, 4.5); the telescope check of 4.4; 4.6 onward","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"51f5229fa9fba8ebde7935ea3906b7510520ad545868b10fff2756b7a46f76d2","roadmap":"StableHomotopyKTheory","to_sha":"faebe01bee4552a699d4676eca129a782bc73317"}-->
# Status: StableHomotopyKTheory

This file documents the status of the StableHomotopyKTheory roadmap up until `faebe01` (2026-12-07T10:52:47Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 has its classifying-space basics, homotopy invariance under natural transformations and adjunctions, and category homology through the derived-colimit comparison. Its realisation geometry, fundamental groups and local coefficients are still open. Layer 2 has the foundations for fibres and homotopy pullbacks, but not Quillen's Theorems A and B. Layer 4 has the symmetric core and the action categories ⟨S, X⟩ and S⁻¹X, but not yet the fraction category S⁻¹S or any group-completion theorem. Layers 3, 5, 6 and 7 have not begun.

### Named results

- **Adjunctions induce homotopy equivalences** — for L ⊣ R, the realised unit and counit make BL and BR mutually inverse homotopy equivalences; equivalences of categories are a special case ([`Adjunction.classifyingSpaceHomotopyEquiv`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ClassifyingSpace/Category/Homotopy.html#CategoryTheory.Adjunction.classifyingSpaceHomotopyEquiv)).
- **Categories with a terminal or initial object are contractible** — the arrows to the terminal object contract BC through a natural transformation ([`IsTerminal.contractibleSpace_classifyingSpace`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ClassifyingSpace/Category/Homotopy.html#CategoryTheory.Limits.IsTerminal.contractibleSpace_classifyingSpace)). Combined with the fact that the unit is initial in ⟨S, S⟩ when S is a groupoid ([`isInitialUnit`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Action/ActionCategory/Basic.html#TauCeti.MonoidalActionCategory.isInitialUnit)), it makes B⟨S, S⟩ contractible.
- **Category homology is the derived functor of colim** — Hₙ(C, −) is naturally isomorphic to Lₙ colim, for abelian coefficients with exact coproducts whenever the diagram category has projective resolutions ([`categoryHomologyNatIsoLeftDerivedColim`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialSet/Nerve/Homology/DerivedColimit.html#TauCeti.categoryHomologyNatIsoLeftDerivedColim)).
- **Homology of a group's category is group homology** — for a representation A of G, the category homology of the one-object category of G is the group homology of A, through an explicit isomorphism with inhomogeneous chains ([`categoryHomologyIsoGroupHomology`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialSet/Nerve/Homology/GroupHomology.html#TauCeti.categoryHomologyIsoGroupHomology)).
- **Pullbacks of Serre fibrations are homotopy-cartesian** — a strict pullback square along a Serre fibration compares weakly equivalently to the path-space homotopy pullback ([`IsPullback.isHomotopyCartesian_of_right`](https://taucetiproject.org/docs/TauCeti/Topology/Homotopy/HomotopyPullback/Cartesian.html#CategoryTheory.IsPullback.isHomotopyCartesian_of_right)).

### Notable definitions and infrastructure

- **The classifying space of a small category** ([`classifyingSpace`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ClassifyingSpace/Category.html#TauCeti.CategoryTheory.classifyingSpace)) is the realised nerve. It comes with edge paths and a canonical homeomorphism B(Cᵒᵖ) ≅ BC. Every later layer realises its categories through this space.
- **The homotopy induced by a natural transformation** ([`classifyingSpaceHomotopy`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ClassifyingSpace/Category/Homotopy.html#CategoryTheory.NatTrans.classifyingSpaceHomotopy)) is obtained by realising a simplicial homotopy of nerves. Theorem A and the group-completion arguments use it to produce homotopies.
- **The action category of a monoidal action** ([`MonoidalActionCategory`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Action/ActionCategory/Basic.html#TauCeti.MonoidalActionCategory)) has translation arrows s ⊙ x → y, taken modulo isomorphisms of s, as its morphisms. Its diagonal case is Quillen's S⁻¹X ([`Loc`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Action/ActionCategory/Basic.html#TauCeti.MonoidalActionCategory.Loc)), the category whose projection to ⟨S, S⟩ carries the group-completion fibration of §§4.7 and 4.12.

### Roadmap coverage

Layer 1 is partial. Done: §1.1 with all its checks, §1.7, §§1.10–1.12, §1.13, §1.24, §1.25 and §1.33. In §1.32, the chain isomorphism with the bar complex and the group-homology check are proved, but the comparison with the homology of the classifying space is not. Still open: the realisation geometry of §§1.2–1.6, products (§§1.8–1.9), the filtered-colimit consequences (§§1.14–1.17), components, coverings and π₁ (§§1.18–1.22), and the local-coefficient and group-nerve sections (§§1.23, 1.26–1.31, 1.34). Layer 2 is partial: §§2.1, 2.3 and 2.8 are done. Quasifibrations, the Dold–Lashof criteria, realisation of simplicial spaces and Theorems A and B are not. Layer 4 is partial. §4.1 is done except for identifying π₀ of the classifying space of the core with the monoid of isomorphism classes. §4.4 is done except for its mapping-telescope check. §§4.2, 4.3 and 4.5 onward are open. Layers 3, 5, 6 and 7 are untouched.

## The frontier

- **Quillen's S⁻¹S and its π₀ (§§4.3, 4.5)** — build the fraction category of a symmetric monoidal groupoid, with its tensor, swap and inclusion s ↦ (s, 1), and identify π₀ of its classifying space with the Grothendieck group. §4.5 also needs the components of BC from §1.18.
- **The cofibred projection S⁻¹X → ⟨S, S⟩ (§4.7)** — the action categories and the projection are now in place. What remains is the cofibration structure under faithful translations, which feeds the fibration S⁻¹S → S⁻¹X → ⟨S, X⟩ of §4.12.
- **Quillen's Theorem A (§2.31)** — homotopies from natural transformations are in place. What remains is the comparison of comma categories with homotopy fibres (§2.11) and the realisation and homotopy-colimit machinery of §§2.17–2.29.
- **Realisation geometry and π₁ of BC (§§1.2–1.6, 1.18–1.22)** — the disk comparison, the CW structure, local contractibility, closed embeddings and compact containment come from AlgebraicTopology 4.7. Components and π₁ depend on §§1.3 and 1.6.
- **Acyclic maps and the plus construction (Layer 3)** — not begun. The first targets are acyclic spaces and acyclic maps (§§3.1–3.4).
