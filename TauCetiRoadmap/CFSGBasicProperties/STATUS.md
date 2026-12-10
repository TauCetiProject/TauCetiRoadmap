<!--tauceti-status:v1 {"roadmap":"CFSGBasicProperties","to_sha":"6aee8e6b5fa1e9e5eb743d6010cc6623ef6370a8","ts":"2026-12-10T06:51:49Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Milestone graph","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"fixed Weyl representatives, twisted root groups for non-commuting classes, and fixed-point split Tits systems for the twisted types","state":"partial"},{"id":"Layer 3","remaining":"transfer of ambient Chevalley and orthogonal simplicity to d.Group for B, D, 2D, 3D4, G2, F4, E6, 2E6, E7, E8, with fields of order 2 and 3","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"Ree groups 2G2 and 2F4, the Tits group bridge from its primitive ATLAS model to the derived central quotient, and the Lie-type endpoint","state":"partial"},{"id":"Layer 6","remaining":"upper bounds and recognition for M22, M23, M24, J2, HS, McL, Co3, Co2, Suz, Fi22 and He; model simplicity for Co2, Suz, Fi22 and He","state":"partial"},{"id":"Layer 7","remaining":"upper bounds, model orders and simplicity for all nine names; models for ONan, Fi23, Fi24Prime, HN and Ly","state":"partial"},{"id":"Layer 8","remaining":"the frame-class orbit length giving the order of Co0, Co1 recognition and simplicity, and the Co2 stabilizer","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"}],"readme_sha":"9ffe121d14b424b79c147c0bd6eff6f833ca56b6fb3a46501644c006e19d9a1a","roadmap":"CFSGBasicProperties","to_sha":"6aee8e6b5fa1e9e5eb743d6010cc6623ef6370a8"}-->
# Status: CFSGBasicProperties

This file documents the status of the CFSGBasicProperties roadmap up until `6aee8e6` (2026-12-10T06:51:49Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The cyclic and alternating entries are finite and simple, every Lie-type entry is finite, and Layers 1 and 4 are done. Lie-type simplicity on the list covers `A_r`, `B₂`, `C_r`, `²A_r` and the Suzuki groups; all split Chevalley groups are simple over fields with at least four elements, but only on the ambient datum. Of the sporadic names only `M₁₁`, `M₁₂` and `J₁` are finished, and the Monster layers and final assembly have not begun.

### Named results

- **Finiteness of every Lie-type group on the list** — for every valid index, including the Tits group, the derived central quotient of the Steinberg fixed points is finite ([`ValidLieTypeIndex.finite`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/BasicProperties/LieTypeFinite.html#TauCeti.ValidLieTypeIndex.finite)).
- **Simplicity of the linear, symplectic, unitary and Suzuki families** — every valid index, small fields included, gives a simple group ([`isSimpleGroup_A`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/BasicProperties/TypeA.html#TauCeti.ValidLieTypeIndex.isSimpleGroup_A), [`isSimpleGroup_C`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/BasicProperties/TypeC.html#TauCeti.ValidLieTypeIndex.isSimpleGroup_C), [`isSimpleGroup_twistedA`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/BasicProperties/TwistedA/Simple.html#TauCeti.ValidLieTypeIndex.isSimpleGroup_twistedA), [`isSimpleGroup_suzuki`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/BasicProperties/Suzuki.html#TauCeti.ValidLieTypeIndex.isSimpleGroup_suzuki)).
- **Simplicity of the Chevalley groups** — for every valid Dynkin type and every field with at least four elements, finite or infinite, the elementary Chevalley group is simple modulo its centre ([`isSimpleGroup_elementarySubgroup_quotient_center_of_four_le_enatCard`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Chevalley/Simplicity.html#TauCeti.DynkinType.ChevalleyDatum.isSimpleGroup_elementarySubgroup_quotient_center_of_four_le_enatCard)). This is stated on the ambient datum, not yet on the list's candidates.
- **`M₁₁`, `M₁₂` and `J₁` are finite, simple and of ATLAS order** — each presented group is bounded by a checked coset enumeration and recognised as its permutation model ([simple `M₁₁`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/BasicProperties/Sporadic/Mathieu/Eleven.html#TauCeti.SporadicName.isSimpleGroup_group_M11), [simple `J₁`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/BasicProperties/Sporadic/Janko/One/Recognition.html#TauCeti.SporadicName.isSimpleGroup_group_J1)).
- **The order of `Co₀` is at most its ATLAS order** — the monomial group `2¹²:M₂₄` is the stabilizer of the frame class in `Λ/2Λ`, and at most 8292375 classes contain vectors of norm 8 ([`Co0.natCard_le`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Sporadic/Conway/Order.html#TauCeti.Sporadic.Co0.natCard_le)).

### Notable definitions and infrastructure

- **Split Tits systems** — a [split Tits system](https://taucetiproject.org/docs/TauCeti/GroupTheory/TitsSystem/Split.html#TauCeti.SplitTitsSystem) gives simplicity of the derived central quotient. Every Chevalley datum over a field [now carries one](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Chevalley/TitsSystem/Split.html#TauCeti.DynkinType.ChevalleyDatum.splitTitsSystem), which yields the Chevalley simplicity theorem.
- **Root calculus on fixed points** — there is a [Bruhat decomposition of the fixed points](https://taucetiproject.org/docs/TauCeti/GroupTheory/TitsSystem/FixedPoints.html#TauCeti.TitsSystem.exists_mem_doubleCoset_of_mem_fixedSubgroup) of a Tits system, given fixed cell representatives. Twisted root groups exist for graph–Frobenius maps on commuting orbits. `G_sc(𝔽_q)` is [identified with the Frobenius-fixed points](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/Canonical/Frobenius/FixedPoints.html#TauCeti.ValidLieTypeIndex.chevalleyGroupMulEquivFixedSubgroupCanonicalFrobenius) of the canonical ambient group. That identification links the ambient theorems to the list.
- **Certificates for presented groups** — checked coset-enumeration replays [bound subgroup indices](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coset/SubgroupEnumeration.html#TauCeti.GroupPresentation.index_le_of_subgroupEnumeration_run). A [ranked coset enumeration](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coset/RankedEnumeration.html#TauCeti.RankedCosetEnumeration) bounds relative indices along a tower of subgroups.

### Roadmap coverage

**Done:** the milestone-graph sections, Layer 1 and Layer 4.

**Partial:**
- **Layer 2** has the type `A` fixed-point Tits system, the fixed-point Bruhat decomposition, and twisted root groups for commuting orbits only; fixed Weyl representatives and twisted-type split Tits systems are missing.
- **Layer 3** has four of the thirteen constructors on the list. Simplicity is proved on the ambient datum for every split type over fields with at least four elements. The elementary orthogonal group is [simple modulo its centre](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Transvection/Iwasawa.html#QuadraticMap.isSimpleGroup_quotient_center_elementaryOrthogonalGroup) in Witt index at least two. None of this has yet been transferred to `d.Group`.
- **Layer 5** has the Suzuki groups, a `²G₂` torus, and a primitive Tits-group model.
- **Layer 6** has the order table and is finished for `M₁₁`, `M₁₂` and `J₁`. Seven more have simple models but no recognition. The `Suz` and `He` models reach their ATLAS orders from below.
- **Layer 7** has surjections onto models for `J₃`, `J₄`, `Ru` and now Thompson's 248-dimensional `𝔽₂` model.
- **Layer 8** has the Golay code, the minimal and norm-8 Leech vectors, `Co₁` acting faithfully modulo two, and the upper bound for `Co₀`.

**Untouched:** Layers 9–12.

## The frontier

- **Transfer of Chevalley simplicity to the list** — use the Frobenius-fixed identification to reach `d.Group` for `B_r` (rank at least three), `D_r`, `G₂`, `F₄` and `E₆`–`E₈`. Fields of order 2 and 3, including `G₂(3)` and `F₄(2)`, need separate arguments.
- **The order of `Co₀`** — by the [orbit formula](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Sporadic/Conway/Frame.html#TauCeti.Sporadic.Co0.natCard_eq_mul_ncard_orbit_leechFrameClass), it suffices to show that the frame-class orbit has all 8292375 classes. `Co₁` recognition and the `Co₂` stabilizer come after that.
- **Upper bounds for the sporadic names with models** — the seven names with simple models but no recognition each need a subgroup-index replay, after which simplicity transfers. For `Suz`, the tower reaches [`⟨a, …, f⟩` of order at most `|G₂(4)|`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/BasicProperties/Sporadic/Suzuki/Tower/Card.html#TauCeti.Sporadic.natCard_closure_suzGen_abcdef_le). The final step, of index 1782, to the whole group is not yet in place.
- **The twisted families `²D`, `³D₄` and `²E₆`** — these need fixed Weyl representatives, twisted root groups beyond commuting orbits, and split Tits systems on the fixed points.
- **Ree groups and the Tits group** — `²G₂` has only its torus, and `²F₄` has not begun. The primitive Tits model still needs the §5.2 presentation bridge.
