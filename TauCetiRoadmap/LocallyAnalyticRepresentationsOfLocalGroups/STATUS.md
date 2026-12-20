<!--tauceti-status:v1 {"roadmap":"LocallyAnalyticRepresentationsOfLocalGroups","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93","ts":"2026-12-14T05:33:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"untouched"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"4.1 descent, (ii) and non-split (iii); O abelian of finite length with O_alg, O^p, O^p_alg (4.2); 4.3-4.6","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"8.1 permutation action and genericity; pi_alg(phi, h), principal series constituents and all Ext groups (8.2-8.14)","state":"partial"},{"id":"Layer 9","remaining":"only the Hom_(P,g') dimension count and combinatorics exist; parabolic induction, pi_(F_P), zeta_(F_P) and the amalgamation (9.1-9.7) remain","state":"partial"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"7369d4a261a5e7028d12fe4d96da045f30508ac6903fb286c3515353b02e2f56","roadmap":"LocallyAnalyticRepresentationsOfLocalGroups","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93"}-->
# Status: LocallyAnalyticRepresentationsOfLocalGroups

This file documents the status of the LocallyAnalyticRepresentationsOfLocalGroups roadmap up until `b38e00e` (2026-12-14T05:33:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 4, the purely Lie-algebraic category O layer, is the furthest along. Most of 4.1's highest-weight theory for reductive algebras is in place, including the Harish-Chandra isomorphism, and O now contains the reductive Verma modules. O is not yet an abelian category, and its parabolic subcategories have not begun. Layer 8 has its opening weight bookkeeping, and Layer 9 has one dimension count. Nothing has been built for the locally analytic layers (0–3, 5–7 and 10), so none of the four headline theorems has begun.

### Named results

- **The classification of irreducible highest-weight modules of a reductive Lie algebra.** Two such modules, with the centre acting by scalars, are isomorphic exactly when their central weights and highest weights agree ([`nonempty_lieModuleEquiv_iff_eq_and_eq_of_isHighestWeightVector_of_lie_center_eq_smul`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/HighestWeight/Verma/Reductive.html#TauCeti.nonempty_lieModuleEquiv_iff_eq_and_eq_of_isHighestWeightVector_of_lie_center_eq_smul)).
- **The Harish-Chandra isomorphism for a reductive Lie algebra.** The centre of the enveloping algebra is Z(U(L)) ≅ Sym(z(L)) ⊗ S(H)^(W·). Through it, two central characters agree exactly when their central weights agree and their weights lie in the same dot orbit, which is 4.1 (iv) ([`reductiveHarishChandraIso`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/HighestWeight/CentralCharacter/Reductive/Basic.html#TauCeti.reductiveHarishChandraIso), [`reductiveCentralCharacter_eq_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/HighestWeight/CentralCharacter/Reductive/Basic.html#TauCeti.reductiveCentralCharacter_eq_iff)).
- **L(ζ, λ) is the unique irreducible quotient of M(ζ, λ).** Every surjection from the reductive Verma module onto an irreducible module identifies the target with L(ζ, λ) ([`reductiveIrreducibleQuotientEquivOfSurjective`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/HighestWeight/Verma/Reductive.html#TauCeti.reductiveIrreducibleQuotientEquivOfSurjective)).
- **Reductive Verma modules lie in O.** M(ζ, λ), L(ζ, λ), and every highest-weight module on which the centre acts by scalars are objects of O, relative to z(L) ⊕ H and z(L) ⊕ 𝔟 ([`isCategoryO_of_isHighestWeightVector_of_lie_center_eq_smul`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CategoryO/Reductive.html#TauCeti.isCategoryO_of_isHighestWeightVector_of_lie_center_eq_smul)).
- **Ding's twist identity ηz^λ = z^h(ε⁻¹ ∘ θ).** This identity of characters of the diagonal torus of GL_n(L), required by 8.1, holds for Hodge–Tate–Sen weights h and λ = h − θ when the coefficient field receives every embedding of L ([`principalSeriesTwist_mul_algebraicCharacter_shiftedWeight`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/LocallyAnalyticRepresentations/Weights.html#TauCeti.principalSeriesTwist_mul_algebraicCharacter_shiftedWeight)).

### Notable definitions and infrastructure

- **The BGG category O.** O is a predicate on Lie modules: finitely generated, the sum of the 𝔥-weight spaces, and locally finite for 𝔟. It is closed under submodules, quotients and finite direct sums; the parabolic categories of 4.2 will be cut out of it ([`IsCategoryO`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CategoryO/Basic.html#TauCeti.IsCategoryO)).
- **Modules with a central weight.** A module over the derived ideal becomes a module over the reductive algebra, with the centre acting through ζ. Submodules, irreducibility, weight spaces, local finiteness and membership in O all transfer exactly, so the semisimple theory is reused rather than rebuilt ([`WithCentralWeight`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Reductive/WithCentralWeight.html#TauCeti.WithCentralWeight)).
- **Ding's weights for GL_n.** The shift θ, its block version θ^P, and λ = h − θ, [dominant exactly when h is strictly dominant](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/LocallyAnalyticRepresentations/Weights.html#TauCeti.antitone_shiftedWeight_iff), fix the conventions that 8.3, 9.1 and 10.1 will use ([`shiftedWeight`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/LocallyAnalyticRepresentations/Weights.html#TauCeti.shiftedWeight)).

### Roadmap coverage

Layer 4 is partial.

- **4.1:** (i) is done except for descent from an algebraic closure and the absolute irreducibility of L(ζ, λ). (iii) is available only when the centre acts with eigenvalues in k ([`complementedLattice_lieSubmodule_of_isSemisimple_center`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Reductive/CompleteReducibility.html#TauCeti.complementedLattice_lieSubmodule_of_isSemisimple_center)). (iv) holds through the Harish-Chandra isomorphism. (ii), the identification with the split-field modules of ReductiveGroups §9A, was not found.
- **4.2:** O is defined, has its closure properties and contains the reductive highest-weight modules. It is not yet abelian of finite length, and O_alg, O^p and O^p_alg are missing.
- **4.3–4.6:** untouched.

Layer 8 is partial. Its 8.1 weights and twists are in place, but the permutation action and genericity are missing, and nothing exists from 8.2 onwards. Layer 9 is partial only narrowly: the tree holds [a dimension count for characters smooth up to block-constant tuples](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/LocallyAnalyticRepresentations/CharacterSpace.html#TauCeti.finrank_pi_ker_addLogDeriv_sup_range_funLeft), apparently the space Hom_(P,g′) of 9.1, and some of Ding's combinatorics, but no representation. Layers 0–3, 5–7 and 10 are untouched.

## The frontier

- **O as an abelian, finite-length category (4.2).** Needed: the abelian structure, finite Jordan–Hölder series, and O_alg, O^p and O^p_alg. Part (iii) needs ReductiveGroups §§9C and 10A.
- **The rest of 4.1.** Three pieces remain: base change to an algebraic closure with absolute irreducibility of L(ζ, λ), the identification of dominant L(λ) with the modules of ReductiveGroups §9A, and complete reducibility when the central eigenvalues do not lie in k.
- **The rest of 8.1, then π_alg(φ, h).** The left permutation action w(φ), genericity, and π_alg(φ, h) = π_sm(φ) ⊗ L(λ) remain. The last of these needs Layer 1.6 and gap:generic-principal-series-finite-coefficients.
- **Generalised Verma modules and BGG duality (4.3–4.5).** M_P(W), the simple objects of O^p_alg, restricted duality and the low-length multiplicities are all open. Kostant homology (4.6) waits on gap:kostant-split-reductive.
- **Layer 0 foundations.** D(G, E)-modules for non-compact groups have not begun; they depend on ReductiveGroupsPartII RG2.0.2 and on gap:barrelled-banach-steinhaus.
