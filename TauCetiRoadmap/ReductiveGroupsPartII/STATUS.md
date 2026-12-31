<!--tauceti-status:v1 {"roadmap":"ReductiveGroupsPartII","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer RG2.0","state":"done"},{"id":"Layer RG2.0a","remaining":"integral Weil restriction, descent of reductivity, other character lattices, dimension comparison, unitary group schemes of Hermitian modules","state":"partial"},{"id":"Layer RG2.1","remaining":"Steinberg for reductive groups, ker ν = T, affine N-action on the apartment, valued root data beyond Chevalley groups, Kottwitz beyond GL_n","state":"partial"},{"id":"Layer RG2.2","remaining":"PGL₂ inversion non-example, Ihara's amalgam theorem; the general building, its axioms, metric and fixed point theorem","state":"partial"},{"id":"Layer RG2.3","remaining":"big-cell criteria, Néron models of tori, Bruhat–Tits and parahoric group schemes, Moy–Prasad, Lang for non-commutative groups","state":"partial"},{"id":"Layer RG2.4","remaining":"general Iwahori–Weyl group and Iwahori–Bruhat beyond GL_n, Iwasawa cells for parahoric K, unimodularity of reductive G(E), Iwasawa integration","state":"partial"},{"id":"Layer RG2.5","remaining":"absolute root datum of a general reductive group, the Langlands dual group over ℤ, the canonical G_m-extension behind the C-group","state":"partial"}],"readme_sha":"776f1fe1b0dad9e535abeb1a101fcc63dbdfef12a81b60a7a03f5761fa61868a","roadmap":"ReductiveGroupsPartII","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: ReductiveGroupsPartII

This file documents the status of the ReductiveGroupsPartII roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** RG2.0 is complete, as are the `SL₂` tree and the extension principle; the modular character of a smooth group over a local field is computed. Decompositions exist in the abstract, Chevalley and split `GL_n` settings. Every later layer is partial: Weil restriction, valued root data, the general building, parahoric models and the dual group over `ℤ` are all unfinished.

### Named results

- **The Iwasawa decomposition** — for a valued root datum at a special point, any `K` containing the nonnegative-value root elements gives [`G = U⁺ T K`](https://taucetiproject.org/docs/TauCeti/GroupTheory/BruhatTits/Iwasawa.html#TauCeti.BruhatTits.Apartment.IsSpecial.positiveSubgroup_mul_T_mul_eq_univ). Chevalley groups inherit it.
- **The Iwahori–Bruhat decomposition for `GL_n`** — over a field with a normalized discrete valuation, [Iwahori double cosets correspond](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/UpperTriangular/Iwahori/WeylGroup.html#Valuation.iwahoriBruhat) to the Iwahori–Weyl group `ℤⁿ ⋊ Sₙ`.
- **The Bruhat–Tits extension principle** — for smooth models over a discrete valuation ring, a homomorphism of generic fibres [extends uniquely](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/IntegralModel/Extension.html#TauCeti.IntegralModel.SmoothModel.existsUnique_extend_iff_strictHenselization) exactly when it preserves points over the strict henselization.
- **The modular character as `|det Ad|`** — for a smooth affine group over a local field, a left Haar measure is [right invariant exactly when `|det Ad|` is trivial](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/AdjointModulus/ModularCharacter.html#TauCeti.LocalIntegration.isMulRightInvariant_iff_adjointModulus_eq_one).
- **The Bruhat–Tits tree of `SL₂`** — homothety classes of lattices in a plane form a [tree](https://taucetiproject.org/docs/TauCeti/GroupTheory/BruhatTits/LatticeClass/Tree.html#TauCeti.LatticeClass.graph_isTree), which is `(q + 1)`-regular.

### Notable definitions and infrastructure

- **The absolute root datum** — [`AbsoluteRootData`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Reductive/AbsoluteRootData/Basic.html#TauCeti.AbsoluteRootData) packages a maximal torus, a based root datum and its Galois action. It is canonical up to conjugation, but so far exists only for tori and split groups.
- **Pinned isomorphisms and the C-group** — [pinned isomorphisms](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Pinning/RootModel/Isomorphism.html#TauCeti.SplitMaximalTorus.RootModel.IsPinnedIso) are unique in characteristic zero, so L-groups are independent of the pinning. The [C-group](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/LGroup/CGroup.html#TauCeti.Langlands.CGroup) `((G × 𝔾ₘ)/μ₂)(K) ⋊ W` contains the L-group as the kernel of `d`.
- **Faithful representations of integral models** — every smooth affine model over a Dedekind domain is [a closed subgroup of some `GL_{n,O}`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/IntegralModel/ClosedImmersion.html#TauCeti.IntegralModel.SmoothModel.exists_closedImmersion_generalLinear), so hyperspecial subgroups are lattice stabilizers.

### Roadmap coverage

**RG2.0 is done.** **RG2.0a is partial.** The Deligne torus, splitting and smoothness of Weil restrictions, and the character lattice of `Res 𝔾ₘ` are done. Integral Weil restriction, descent of reductivity, the other character lattices, the dimension comparison and unitary group schemes are not.

**RG2.1 is partial.** It has valuations, apartments, a surjective Weyl homomorphism killing `T`, the action of `N` on valuations, Steinberg for tori, the valued root datum of a Chevalley group, and `π₁`. Still missing are Steinberg for reductive groups, `ker ν = T`, the affine action of `N` on the apartment, valued root data in general, the group-level affine Weyl group, and Kottwitz beyond `GL_n`.

**RG2.2 is partial.** It has the `SL₂` tree and, for `GL_n`, apartments of lattice classes, adjacency by elementary divisors, links whose cliques are chains, splittable norms and graded lattice chains. The `PGL₂` non-example, Ihara's theorem and the general building with its metric are missing.

**RG2.3 is partial.** Everything through the extension principle is done, along with faithful representations and Iwahori factorizations. Big-cell criteria, Néron models of tori, parahoric group schemes, Moy–Prasad filtrations and non-commutative Lang are not.

**RG2.4 is partial.** It has Iwasawa and, for `GL_n`, Iwahori–Bruhat, Cartan double cosets and the Borel modulus. Still to come are the general Iwahori–Weyl group and Iwahori–Bruhat, parahoric Iwasawa cells, unimodularity of reductive `G(E)` and Iwasawa integration.

**RG2.5 is partial.** It has absolute root data for tori and split groups, L-groups with change of pinning, the centre of the dual group, L-homomorphisms and a C-group for any central `μ₂`. The general absolute root datum, `Ĝ` over `ℤ`, and the canonical extension feeding the C-group are not.

## The frontier

- **Unimodularity of reductive `G(E)`** — the [criterion `|det Ad| = 1`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/AdjointModulus/ModularCharacter.html#TauCeti.LocalIntegration.isMulRightInvariant_iff_adjointModulus_eq_one) and the vanishing of [`det Ad` for reductive groups](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Reductive/AdjointDeterminant.html#TauCeti.reductiveCommHopfAlgProperty.det_adjointRepresentation_eq_one) are both proved. Only their combination remains, then the parabolic modulus and the Iwasawa integration formula.
- **Ihara's theorem** — the lattice classes form a [`G`-tree](https://taucetiproject.org/docs/TauCeti/GroupTheory/BruhatTits/LatticeClass/Standard.html#TauCeti.LatticeClass.gTree), [Serre's amalgam theorem](https://taucetiproject.org/docs/TauCeti/GroupTheory/GTree/Amalgam.html#TauCeti.GTree.amalgamEquiv) is proved, and `SL₂(O)` is transitive on the neighbours of the standard vertex. Transitivity at the adjacent vertex and the assembly remain.
- **`N/T ≃ W(Φ)` and the apartment action** — still needed are `ker ν = T` and the action of `N` by affine maps of the apartment.
- **Absolute root data in general, then `Ĝ` over `ℤ`** — existence for every reductive group comes first, then the Chevalley–Demazure dual group with pinned Galois action and the canonical `𝔾ₘ`-extension that the README's C-group needs.
- **Steinberg's theorem for reductive groups** — `H¹` vanishing is proved for tori only. The general statement, and with it quasi-splitness over `Ĕ`, remains.
