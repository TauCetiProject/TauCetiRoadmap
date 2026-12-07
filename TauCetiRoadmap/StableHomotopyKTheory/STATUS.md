<!--tauceti-status:v1 {"roadmap":"StableHomotopyKTheory","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871","ts":"2026-12-06T19:17:05Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"realisation geometry 1.2-1.6, products 1.8-1.9, filtered colimits 1.14-1.17, pi0/pi1 and coverings 1.18-1.22, local coefficients, group-nerve comparisons","state":"partial"},{"id":"Layer 2","remaining":"quasifibrations, Dold-Lashof criteria, realisation of simplicial spaces, Quillen's Theorems A and B","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"pi0 of B(Core S) as the iso-class monoid; S^-1 S and everything after 4.1","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"bcebee3830977b1efd4e721c5d11a6c84002716ea518cfc9c2e467cf1857ab76","roadmap":"StableHomotopyKTheory","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871"}-->
# Status: StableHomotopyKTheory

This file documents the status of the StableHomotopyKTheory roadmap up until `c1b405a` (2026-12-06T19:17:05Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 has its classifying-space basics, homotopy invariance under natural transformations and adjunctions, and category homology through the derived-colimit comparison. Its realisation geometry, fundamental groups and local coefficients are still open. Layer 2 has its fibre and homotopy-pullback foundations but not Quillen's Theorems A and B. Layer 4 has only its first section, and Layers 3, 5, 6 and 7 have not begun.

### Named results

- **Adjunctions induce homotopy equivalences** — for L ⊣ R, the realised unit and counit make BL and BR mutually inverse homotopy equivalences; equivalences of categories are a special case ([`Adjunction.classifyingSpaceHomotopyEquiv`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ClassifyingSpace/Category/Homotopy.html#CategoryTheory.Adjunction.classifyingSpaceHomotopyEquiv)).
- **Categories with a terminal or initial object are contractible** — the arrows to the terminal object contract BC through a natural transformation ([`IsTerminal.contractibleSpace_classifyingSpace`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ClassifyingSpace/Category/Homotopy.html#CategoryTheory.Limits.IsTerminal.contractibleSpace_classifyingSpace)).
- **Category homology is the derived functor of colim** — Hₙ(C, −) is naturally isomorphic to Lₙ colim, for abelian coefficients with exact coproducts whenever the diagram category has projective resolutions ([`categoryHomologyNatIsoLeftDerivedColim`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialSet/Nerve/Homology/DerivedColimit.html#TauCeti.categoryHomologyNatIsoLeftDerivedColim)).
- **Homology of a group's category is group homology** — for a representation A of G, the category homology of the one-object category of G is the group homology of A, through an explicit isomorphism with inhomogeneous chains ([`categoryHomologyIsoGroupHomology`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialSet/Nerve/Homology/GroupHomology.html#TauCeti.categoryHomologyIsoGroupHomology)).
- **Pullbacks of Serre fibrations are homotopy-cartesian** — a strict pullback square along a Serre fibration compares weakly equivalently to the path-space homotopy pullback ([`IsPullback.isHomotopyCartesian_of_right`](https://taucetiproject.org/docs/TauCeti/Topology/Homotopy/HomotopyPullback/Cartesian.html#CategoryTheory.IsPullback.isHomotopyCartesian_of_right)).

### Notable definitions and infrastructure

- **The classifying space of a small category** ([`classifyingSpace`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ClassifyingSpace/Category.html#TauCeti.CategoryTheory.classifyingSpace)), the realised nerve, together with its edge paths and a canonical homeomorphism B(Cᵒᵖ) ≅ BC that reverses arrow strings ([`opHomeomorph`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ClassifyingSpace/Category/Op.html#TauCeti.CategoryTheory.classifyingSpace.opHomeomorph)). Every later layer realises its categories through this space.
- **The homotopy induced by a natural transformation** ([`classifyingSpaceHomotopy`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ClassifyingSpace/Category/Homotopy.html#CategoryTheory.NatTrans.classifyingSpaceHomotopy)), obtained by realising a simplicial homotopy of nerves and extended to zigzags. Theorem A and the group-completion arguments use it to produce homotopies.
- **Homotopy pullbacks and homotopy-cartesian squares** ([`HomotopyPullback`](https://taucetiproject.org/docs/TauCeti/Topology/Homotopy/HomotopyPullback/Basic.html#TauCeti.HomotopyPullback)), the language in which Theorem B and the group-completion fibrations are stated.

### Roadmap coverage

Layer 1 is partial. Done: §1.1 with all its checks (including that B is faithful but not full), §1.7, §§1.10–1.12, §1.13, §1.24, §1.25 and §1.33. In §1.32, the chain isomorphism with the bar complex and the group-homology check are proved, but the comparison with the homology of the classifying space is not. §1.11's corollary about skeleta is not established in the supplied evidence. Still open: the realisation geometry of §§1.2–1.6 (Milnor's open-cell bijection for realisations is now available), products of classifying spaces (§§1.8–1.9), the filtered-colimit consequences (§§1.14–1.17), components, coverings and π₁ (§§1.18–1.22), and the local-coefficient and group-nerve sections (§§1.23, 1.26–1.31, 1.34). Layer 2 is partial: §§2.1, 2.3 and 2.8 are done, while quasifibrations, the Dold–Lashof criteria, realisation of simplicial spaces and Theorems A and B are not. Layer 4 is partial: §4.1 is done except for identifying π₀ of the classifying space of the core with the monoid of isomorphism classes. Layers 3, 5, 6 and 7 are untouched.

## The frontier

- **Quillen's Theorem A (§2.31)** — homotopies from natural transformations are now in place. What remains is the comparison of comma categories with homotopy fibres (§2.11) and the realisation and homotopy-colimit machinery of §§2.17–2.29.
- **Realisation geometry (§§1.2–1.6)** — the disk comparison, the CW structure with one cell per nondegenerate simplex, local contractibility, closed embeddings and compact containment, all to be derived from AlgebraicTopology 4.7.
- **Components and π₁ of BC (§§1.18–1.22)** — these need §§1.3 and 1.6 from the realisation geometry; local coefficients (§1.23, §1.27) and the remaining homology comparison in §1.32 come after them.
- **Group completion (§§4.1–4.5)** — finish §4.1's π₀ identification, then build Quillen's S⁻¹S and compute its π₀.
- **Acyclic maps and the plus construction (Layer 3)** — not begun; the first targets are acyclic spaces and acyclic maps (§§3.1–3.4).
