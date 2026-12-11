<!--tauceti-status:v1 {"roadmap":"StableHomotopyKTheory","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30","ts":"2026-12-09T14:54:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"realisation geometry 1.2-1.6, products 1.8-1.9, filtered colimits 1.14-1.17, pi0/pi1 and coverings 1.18-1.22, local coefficients, group-nerve comparisons","state":"partial"},{"id":"Layer 2","remaining":"quasifibrations, Dold-Lashof criteria, realisation of simplicial spaces, Quillen's Theorems A and B","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"rest of 4.3 (inclusion s-\u003e(s,1), S^-1 F, K(S), swap, checks); pi0 of B(Core S); H-structure 4.2; 4.5 onward; telescope check of 4.4","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"1059eb235330a3ec3ee88c0def2f1868dcf4448f342273a066856084203646f6","roadmap":"StableHomotopyKTheory","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30"}-->
# Status: StableHomotopyKTheory

This file documents the status of the StableHomotopyKTheory roadmap up until `03c4c88` (2026-12-09T14:54:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 has the basic theory of classifying spaces, their homotopy invariance under natural transformations and adjunctions, and category homology up to the comparison with derived colimits. Its realisation geometry, fundamental groups and local coefficients are still open. Layer 2 has fibres and homotopy pullbacks but not Quillen's Theorems A and B. Layer 4 has the symmetric core, the action categories ⟨S, X⟩ and S⁻¹X, and a symmetric monoidal structure on S⁻¹S, but no group-completion theorem yet. Layers 3, 5, 6 and 7 have not begun.

### Named results

- **Adjunctions induce homotopy equivalences** — for L ⊣ R, the homotopies that natural transformations induce on classifying spaces make BL and BR mutually inverse, and equivalences of categories are a special case ([`Adjunction.classifyingSpaceHomotopyEquiv`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ClassifyingSpace/Category/Homotopy.html#CategoryTheory.Adjunction.classifyingSpaceHomotopyEquiv)).
- **Categories with a terminal or initial object are contractible** — the arrows to the terminal object contract BC ([`IsTerminal.contractibleSpace_classifyingSpace`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ClassifyingSpace/Category/Homotopy.html#CategoryTheory.Limits.IsTerminal.contractibleSpace_classifyingSpace)). The unit is initial in ⟨S, S⟩ when S is a groupoid ([`isInitialUnit`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Action/ActionCategory/Basic.html#TauCeti.MonoidalActionCategory.isInitialUnit)), so B⟨S, S⟩ is contractible.
- **Category homology is the derived functor of colim** — Hₙ(C, −) is naturally isomorphic to Lₙ colim, for abelian coefficients with exact coproducts, whenever the diagram category has projective resolutions ([`categoryHomologyNatIsoLeftDerivedColim`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialSet/Nerve/Homology/DerivedColimit.html#TauCeti.categoryHomologyNatIsoLeftDerivedColim)).
- **The homology of a group's category is group homology** — for a representation A of G, the category homology of the one-object category of G is the group homology of A, by an explicit isomorphism with inhomogeneous chains ([`categoryHomologyIsoGroupHomology`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialSet/Nerve/Homology/GroupHomology.html#TauCeti.categoryHomologyIsoGroupHomology)).
- **Pullbacks of Serre fibrations are homotopy-cartesian** — a strict pullback square along a Serre fibration is weakly equivalent to the homotopy pullback built from path spaces ([`IsPullback.isHomotopyCartesian_of_right`](https://taucetiproject.org/docs/TauCeti/Topology/Homotopy/HomotopyPullback/Cartesian.html#CategoryTheory.IsPullback.isHomotopyCartesian_of_right)).

### Notable definitions and infrastructure

- **The classifying space of a small category** ([`classifyingSpace`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ClassifyingSpace/Category.html#TauCeti.CategoryTheory.classifyingSpace)) is the geometric realisation of the nerve. It comes with edge paths and a canonical homeomorphism B(Cᵒᵖ) ≅ BC, and every later layer realises its categories through it.
- **The action category of a monoidal action** ([`MonoidalActionCategory`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Action/ActionCategory/Basic.html#TauCeti.MonoidalActionCategory)) has as its morphisms the translation arrows s ⊙ x → y, taken modulo isomorphisms of s. Its diagonal case is Quillen's S⁻¹X ([`Loc`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Action/ActionCategory/Basic.html#TauCeti.MonoidalActionCategory.Loc)), whose projection to ⟨S, S⟩ will carry the group-completion fibration of §4.12.
- **The symmetric monoidal structure on S⁻¹S** ([`instSymmetricCategoryLoc`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Action/ActionCategory/Monoidal.html#TauCeti.MonoidalActionCategory.instSymmetricCategoryLoc)) has a componentwise tensor, and its symmetry is the image of the swap on S × S. The inclusion S × S → S⁻¹S is strict symmetric monoidal. The group completion of §§4.5–4.6 is built on this structure.

### Roadmap coverage

Layer 1 is partial. Done: §1.1 with all its checks, §§1.7, 1.10–1.13, 1.24, 1.25 and 1.33. In §1.32, the bar-complex and group-homology comparisons are proved but the comparison with the homology of BC is not. Still open: realisation geometry (§§1.2–1.6), products (§§1.8–1.9), filtered colimits (§§1.14–1.17), components, coverings and π₁ (§§1.18–1.22), and local coefficients and group nerves (§§1.23, 1.26–1.31, 1.34). Layer 2 is partial: §§2.1, 2.3 and 2.8 are done, while quasifibrations, the Dold–Lashof criteria, realisation of simplicial spaces and Theorems A and B are not. Layer 4 is partial. §4.1 is done except for the identification of π₀B(Core S), and §4.4 is done except for its mapping-telescope check. §4.3 has the pair category, its componentwise tensor and its symmetry. It lacks the inclusion s ↦ (s, 1), the induced functors S⁻¹F, K(S), the swap functor and the checks. §4.2 and §4.5 onward are open. Layers 3, 5, 6 and 7 are untouched.

## The frontier

- **Finish Quillen's S⁻¹S (§4.3)** — the braided monoidal inclusion s ↦ (s, 1), the functor S⁻¹F induced by a braided strong monoidal F, the definition K(S) = B(S⁻¹S), the swap functor, and the checks, including the absence of a natural transformation from the unit to id ⊗ swap for GLₙ(ℤ).
- **π₀ of S⁻¹S is the Grothendieck group (§4.5)** — this needs the rest of §4.3 and the components of BC from §1.18.
- **The cofibred projection S⁻¹X → ⟨S, S⟩ (§4.7)** — the remaining step is the cofibration structure under faithful translations. It feeds the fibration S⁻¹S → S⁻¹X → ⟨S, X⟩ of §4.12.
- **Quillen's Theorem A (§2.31)** — this needs the comparison of comma categories with homotopy fibres (§2.11) and the realisation and homotopy-colimit machinery of §§2.17–2.29.
- **Realisation geometry and π₁ of BC (§§1.2–1.6, 1.18–1.22)** — these depend on the CW-structure results of AlgebraicTopology 4.7. Components and π₁ need §§1.3 and 1.6.
