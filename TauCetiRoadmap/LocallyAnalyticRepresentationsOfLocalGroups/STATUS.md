<!--tauceti-status:v1 {"roadmap":"LocallyAnalyticRepresentationsOfLocalGroups","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31","ts":"2026-12-23T15:06:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"untouched"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"4.1 descent, (ii) and (iii) beyond k-rational central eigenvalues; O_alg, O^p, O^p_alg and abelian structure (4.2); 4.3-4.6","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"8.1 permutation action and genericity; pi_alg(phi, h), principal series constituents and all Ext groups (8.2-8.15)","state":"partial"},{"id":"Layer 9","remaining":"only the Hom_(P,g') dimension count and combinatorics exist; parabolic induction, pi_(F_P), zeta_(F_P) and the amalgamation (9.1-9.7) remain","state":"partial"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"0826f4a6dc968f607417dc18e1d3d81668376bee33cb5d0c31c83b38bf3c6c89","roadmap":"LocallyAnalyticRepresentationsOfLocalGroups","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31"}-->
# Status: LocallyAnalyticRepresentationsOfLocalGroups

This file documents the status of the LocallyAnalyticRepresentationsOfLocalGroups roadmap up until `ab545a0` (2026-12-23T15:06:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 4, on category O, is the furthest along. 4.1's highest-weight theory for reductive algebras is mostly in place, including the Harish-Chandra isomorphism. O contains the reductive Verma modules, and every object of O has finite length. O_alg, the parabolic subcategories and everything from 4.3 on have not begun. Layer 8 has its opening weight bookkeeping and Layer 9 has a dimension count and some combinatorics. Nothing exists for the locally analytic layers (0–3, 5–7 and 10), so none of the four headline theorems has begun.

### Named results

- **The classification of irreducible highest-weight modules of a reductive Lie algebra** — two such modules, with the centre acting by scalars, are isomorphic exactly when their central weights and highest weights agree ([`nonempty_lieModuleEquiv_iff_eq_and_eq_of_isHighestWeightVector_of_lie_center_eq_smul`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/HighestWeight/Verma/Reductive.html#TauCeti.nonempty_lieModuleEquiv_iff_eq_and_eq_of_isHighestWeightVector_of_lie_center_eq_smul)).
- **The Harish-Chandra isomorphism for a reductive Lie algebra** — Z(U(L)) ≅ Sym(z(L)) ⊗ S(H)^(W·). Through it, two central characters agree exactly when their central weights agree and their weights lie in the same dot orbit, which is 4.1 (iv) ([`reductiveHarishChandraIso`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/HighestWeight/CentralCharacter/Reductive/Basic.html#TauCeti.reductiveHarishChandraIso), [`reductiveCentralCharacter_eq_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/HighestWeight/CentralCharacter/Reductive/Basic.html#TauCeti.reductiveCentralCharacter_eq_iff)).
- **Objects of category O have finite length** — every module of O is Noetherian and Artinian, so it has finite length over U(L). The Artinian half uses Harish-Chandra's theorem ([`IsCategoryO.isFiniteLength`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CategoryO/FiniteLength.html#TauCeti.IsCategoryO.isFiniteLength)).
- **Reductive Verma modules lie in O** — M(ζ, λ), L(ζ, λ) and every highest-weight module on which the centre acts by scalars are objects of O, relative to z(L) ⊕ H and z(L) ⊕ 𝔟 ([`isCategoryO_of_isHighestWeightVector_of_lie_center_eq_smul`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CategoryO/Reductive.html#TauCeti.isCategoryO_of_isHighestWeightVector_of_lie_center_eq_smul)).
- **Ding's twist identity ηz^λ = z^h(ε⁻¹ ∘ θ)** — this identity of characters of the diagonal torus of GL_n(L), required by 8.1, holds when the coefficient field receives every embedding of L ([`principalSeriesTwist_mul_algebraicCharacter_shiftedWeight`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/LocallyAnalyticRepresentations/Weights.html#TauCeti.principalSeriesTwist_mul_algebraicCharacter_shiftedWeight)).

### Notable definitions and infrastructure

- **The BGG category O.** O is a predicate on Lie modules: finitely generated, the sum of the 𝔥-weight spaces, and locally finite for 𝔟. It is closed under submodules, quotients and finite direct sums ([`IsCategoryO`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CategoryO/Basic.html#TauCeti.IsCategoryO)).
- **Modules with a central weight.** A module over the derived ideal becomes a module over the reductive algebra, with the centre acting through ζ. Submodules, weight spaces and membership in O transfer, so the semisimple theory is reused ([`WithCentralWeight`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Reductive/WithCentralWeight.html#TauCeti.WithCentralWeight)).
- **Ding's weights for GL_n.** The shift θ, its block version θ^P and λ = h − θ fix the conventions that 8.3, 9.1 and 10.1 will use. λ is [dominant exactly when h is strictly dominant](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/LocallyAnalyticRepresentations/Weights.html#TauCeti.antitone_shiftedWeight_iff) ([`shiftedWeight`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/LocallyAnalyticRepresentations/Weights.html#TauCeti.shiftedWeight)).

### Roadmap coverage

Layer 4 is partial.

- **4.1:** (i) is done except for descent from an algebraic closure and the absolute irreducibility of the infinite-dimensional L(ζ, λ). The tree does have [absolute irreducibility for finite-dimensional highest-weight modules over a split field](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/HighestWeight/AbsoluteIrreducibility.html#TauCeti.IsHighestWeightVector.isIrreducible_baseChange). (iii) is available only when the centre acts with eigenvalues in k ([`complementedLattice_lieSubmodule_of_isSemisimple_center`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Reductive/CompleteReducibility.html#TauCeti.complementedLattice_lieSubmodule_of_isSemisimple_center)). (iv) holds through the Harish-Chandra isomorphism. No identification with the split-field modules of ReductiveGroups §9A, which is (ii), was found.
- **4.2:** O is defined, has its closure properties, contains the reductive highest-weight modules, and its objects have finite length. Still missing: an abelian-category packaging, O_alg, O^p and O^p_alg, and the comparison (iii) with algebraic Levi actions.
- **4.3–4.6:** untouched.

Layer 8 is partial. Its 8.1 weights and twists are in place, and the dimension of Hom_(g′)(T(L), E) appears to be the one-block case of the Layer 9 count below. The permutation action w(φ) and genericity were not found, and nothing exists from 8.2 onwards. Layer 9 is narrowly partial: the tree holds [a dimension count for characters smooth up to block-constant tuples](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/LocallyAnalyticRepresentations/CharacterSpace.html#TauCeti.finrank_pi_ker_addLogDeriv_sup_range_funLeft), apparently the space Hom_(P,g′) of 9.1, together with Ding's refinement and kernel-multiplicity combinatorics, but no representation. Layers 0–3, 5–7 and 10 are untouched.

## The frontier

- **The rest of 4.2.** This needs O_alg (weights in the lattice X of 𝐆), O^p and O^p_alg, and finite length inside O^p_alg. Part (iii) needs ReductiveGroups §§9C and 10A.
- **The rest of 4.1.** Base change to an algebraic closure with absolute irreducibility of L(ζ, λ), the identification of dominant L(λ) with ReductiveGroups §9A, and complete reducibility when the central eigenvalues lie outside k, all remain.
- **The rest of 8.1, then π_alg(φ, h).** What remains is the permutation action w(φ), genericity, and then π_alg(φ, h) = π_sm(φ) ⊗ L(λ). The last of these needs Layer 1.6.
- **Generalised Verma modules and BGG duality (4.3–4.5).** M_P(W), the simple objects of O^p_alg, restricted duality and the low-length multiplicities are open, and wait on 4.2.
- **Layer 0 foundations.** D(G, E)-modules for non-compact groups have not begun. They depend on the L-analytic structure of ReductiveGroupsPartII RG2.0.2.
