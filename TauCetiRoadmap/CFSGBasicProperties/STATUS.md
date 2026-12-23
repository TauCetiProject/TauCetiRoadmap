<!--tauceti-status:v1 {"roadmap":"CFSGBasicProperties","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Milestone graph","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"split Tits systems on the Steinberg fixed points for the ordinary and graph-twisted types other than A (§2.5)","state":"partial"},{"id":"Layer 3","remaining":"Chevalley simplicity from the Frobenius-fixed points to d.Group for B (rank ≥ 3), D, G2, F4, E6–E8; simplicity for 2D, 3D4, 2E6","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"Bruhat cells, split Tits system and simplicity for 2F4; the Tits model's bridge to its carrier; the Lie-type endpoint","state":"partial"},{"id":"Layer 6","remaining":"upper bounds for M22, M23, M24, J2, HS, McL, Co3, He, Co2, Fi22","state":"partial"},{"id":"Layer 7","remaining":"upper bounds, orders and simplicity of all nine presented groups; surjections onto models for ONan, Fi23, Fi24Prime, HN and Ly","state":"partial"},{"id":"Layer 8","remaining":"the upper bound for the Co1 presentation via a Co2 subgroup cover, and simplicity of the presented Co1 (§8.3)","state":"partial"},{"id":"Layer 9","remaining":"the 98304_x summand, G0 and N acting on the Griess algebra with the triality, the rest of Lemma 2.1, and §§9.2–9.5","state":"partial"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"}],"readme_sha":"ac755d8c03018204619a3ba2c13e5c88abe3c637cfe2a01eaa2333d63fbd2763","roadmap":"CFSGBasicProperties","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: CFSGBasicProperties

This file documents the status of the CFSGBasicProperties roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The cyclic and alternating entries are settled, every Lie-type entry is finite, and Layers 1 and 4 are done. On the list's own carriers, Lie-type simplicity covers `A_r`, `B₂`, `C_r`, `²A_r`, the Suzuki groups and the small Ree groups `²G₂`. Chevalley simplicity has not yet reached the carriers. Of the sporadic names, `M₁₁`, `M₁₂`, `J₁` and `Suz` are finished. `Co₁` is simple as a lattice group but not yet recognised from its presentation. The Monster's local group `2^{1+24}.Co₁` exists, nothing yet acts on the Griess algebra, and Layers 10–12 have not begun.

### Named results

- **Finiteness of every Lie-type group on the list**: for every valid index, the Tits group included, the derived central quotient of the Steinberg fixed points is finite ([`ValidLieTypeIndex.finite`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/BasicProperties/LieTypeFinite.html#TauCeti.ValidLieTypeIndex.finite)).
- **Simplicity of the linear, symplectic, unitary, Suzuki and small Ree families**: every valid index of these types gives a simple group, small fields included ([`isSimpleGroup_A`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/BasicProperties/TypeA/Basic.html#TauCeti.ValidLieTypeIndex.isSimpleGroup_A), [`isSimpleGroup_twistedA`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/BasicProperties/TwistedA/Simple.html#TauCeti.ValidLieTypeIndex.isSimpleGroup_twistedA), [`isSimpleGroup_suzuki`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/BasicProperties/Suzuki.html#TauCeti.ValidLieTypeIndex.isSimpleGroup_suzuki), [`isSimpleGroup_reeG2`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/BasicProperties/ReeG2.html#TauCeti.ValidLieTypeIndex.isSimpleGroup_reeG2)).
- **Simplicity of the finite Chevalley groups**: for every valid index, the derived central quotient of the Frobenius-fixed points of the Chevalley group over the algebraic closure of `𝔽_p` is simple ([`isSimpleGroup_derivedCentralQuotient_extendedElementarySubgroup_inf_fixedSubgroup_frobenius`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/BasicProperties/Chevalley.html#TauCeti.ValidLieTypeIndex.isSimpleGroup_derivedCentralQuotient_extendedElementarySubgroup_inf_fixedSubgroup_frobenius)). It is not yet stated for the list's carriers.
- **`M₁₁`, `M₁₂`, `J₁` and `Suz` are finite, simple and of ATLAS order**: each presented group is bounded by checked coset enumeration ([simple `M₁₁`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/BasicProperties/Sporadic/Mathieu/Eleven.html#TauCeti.SporadicName.isSimpleGroup_group_M11), [simple `Suz`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/BasicProperties/Sporadic/Suzuki/Simple.html#TauCeti.SporadicName.isSimpleGroup_group_Suz)).
- **The Conway groups**: `Co₀` [has 8315553613086720000 elements](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Sporadic/Conway/Order.html#TauCeti.Sporadic.card_Co0), `Co₁ = Co₀/{±1}` [is simple](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Sporadic/Conway/Simple.html#TauCeti.Sporadic.isSimpleGroup_Co1), and the stabilizer of a type-2 class of `Λ/2Λ` is [isomorphic to `Co₂`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Sporadic/Conway/Two/Stabilizer.html#TauCeti.Sporadic.Co1.nonempty_stabilizer_mulEquiv_Co2).

### Notable definitions and infrastructure

- **Split Tits systems**: a [split Tits system](https://taucetiproject.org/docs/TauCeti/GroupTheory/TitsSystem/Split.html#TauCeti.SplitTitsSystem) on the fixed points yields simplicity of the derived central quotient. So far one exists for type `A` and for [`²G₂`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/ReeG2/TitsSystem.html#TauCeti.ReeG2LieIndex.splitTitsSystem).
- **Certificates for presented groups**: checked coset-enumeration replays [bound subgroup indices](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coset/SubgroupEnumeration.html#TauCeti.GroupPresentation.index_le_of_subgroupEnumeration_run).
- **The local group `G₀ = 2^{1+24}.Co₁`**: the isometries of `4096_x` normalizing Conway's extraspecial group `Q_x` form a [group of order `2²⁵·|Co₁|`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Sporadic/Monster/Conway/Normalizer.html#TauCeti.BinaryGolay.natCard_conwayNormalizer) over `Co₁` with kernel `Q_x`. The [even part `300_x ⊕ 98280_x` of the Griess algebra](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Sporadic/Monster/Griess/Even.html#TauCeti.BinaryGolay.GriessEven) has its product, invariant form and axes.

### Roadmap coverage

**Done:** the milestone-graph sections, Layer 1 and Layer 4.

**Partial:**
- **Layers 2 and 3**: type `A` and `²G₂` have fixed-point split Tits systems, and the other types lack them. For graph–Frobenius maps with non-adjacent node cycles, the fixed points are [generated by twisted root groups and the fixed torus](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Chevalley/Frobenius/Graph/Generation.html#TauCeti.DynkinType.extendedElementarySubgroup_inf_fixedSubgroup_chevalleyGraphAut_comp_frobenius_eq_iSup_sup). Chevalley simplicity has not reached the remaining ordinary carriers, and `²D`, `³D₄`, `²E₆` have no simplicity theorem.
- **Layer 5** has the Suzuki and small Ree groups and a simple 1600-point Tits model, not bridged to its carrier. `²F₄` lacks Bruhat cells and simplicity, and the Lie-type endpoint is not stated.
- **Layers 6 and 7**: `M₁₁`, `M₁₂`, `J₁` and `Suz` are finished. The other ten Layer 6 names have simple models, `Fi₂₂`'s now of ATLAS order, but no upper bounds. In Layer 7 the `J₃` and `Ru` models are simple and the `Fi₂₃` model is perfect. `Th`, `O'N`, `HN` have partial coset towers. None of the nine has an upper bound, and `O'N`, `Fi₂₃`, `Fi₂₄′`, `HN` and `Ly` lack surjections onto models.
- **Layer 8** has the orders of `Co₀` and `Co₁`, simplicity of the lattice `Co₁`, the `Co₂` stabilizer and the surjection from the presentation. Its upper bound remains.
- **Layer 9** has `Q_x` over `Λ/2Λ`, `G₀` on `4096_x`, the even part of the Griess algebra, Conway's group `N` of order `2³⁸·3·|M₂₄|`, and the 275-dimensional piece of Lemma 2.1. It lacks the summand `98304_x` and any action on the Griess algebra.

**Untouched:** Layers 10–12.

## The frontier

- **Recognition of `Co₁`**: the lattice group is simple and the presentation maps onto it. What remains is the index bound 98280 over a word-defined `Co₂` subgroup.
- **Sporadic upper bounds**: `M₂₂`, `M₂₃`, `M₂₄`, `J₂`, `HS`, `McL`, `Co₃`, `He`, `Co₂` and `Fi₂₂` have simple models and surjections from their presentations. Each needs a subgroup-index replay.
- **`G₀` and `N` on the Griess algebra**: both groups exist, `G₀` on `4096_x` and `N` on triples. Both must act, with the triality `τ`, on the full `300_x ⊕ 98280_x ⊕ 98304_x` before §9.2 can start.
- **Transfer of Chevalley simplicity to the list**: simplicity on the Frobenius-fixed points must reach `d.Group` for `B_r` (rank at least three), `D_r`, `G₂`, `F₄` and `E₆`–`E₈`.
- **Simplicity of `²F₄(q)`**: the torus, the dihedral Weyl group and the derived-subgroup containments are in place. Bruhat cells and a split Tits system on the fixed points remain.
