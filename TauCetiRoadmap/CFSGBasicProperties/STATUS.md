<!--tauceti-status:v1 {"roadmap":"CFSGBasicProperties","to_sha":"c564c6809e20ce0e993ffd41f1f2b6197a11b1ac","ts":"2026-12-27T03:40:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Milestone graph","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"split Tits systems on the graph-twisted fixed points of types 2D, 3D4 and 2E6 (§2.5)","state":"partial"},{"id":"Layer 3","remaining":"Chevalley simplicity transferred to d.Group for B (rank ≥ 3), D, G2, F4, E6–E8; simplicity for 2D, 3D4, 2E6","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"Bruhat cells, split Tits system and simplicity for 2F4; the Tits model's bridge to its carrier; the Lie-type endpoint","state":"partial"},{"id":"Layer 6","remaining":"upper bounds for M22, M23, M24, J2, HS, McL, Co3, He, Co2, Fi22","state":"partial"},{"id":"Layer 7","remaining":"upper bounds, orders and simplicity of all nine presented groups; surjections onto models for ONan, Fi23, Fi24Prime, HN and Ly","state":"partial"},{"id":"Layer 8","remaining":"the upper bound for the Co1 presentation via a Co2 subgroup cover, and simplicity of the presented Co1 (§8.3)","state":"partial"},{"id":"Layer 9","remaining":"the 98304_x summand, G0 and N acting on the Griess algebra with the triality, and §§9.2–9.5","state":"partial"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"}],"readme_sha":"ac755d8c03018204619a3ba2c13e5c88abe3c637cfe2a01eaa2333d63fbd2763","roadmap":"CFSGBasicProperties","to_sha":"c564c6809e20ce0e993ffd41f1f2b6197a11b1ac"}-->
# Status: CFSGBasicProperties

This file documents the status of the CFSGBasicProperties roadmap up until `c564c68` (2026-12-27T03:40:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The cyclic and alternating entries are settled, and [every Lie-type entry is finite](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/BasicProperties/LieTypeFinite.html#TauCeti.ValidLieTypeIndex.finite). Layers 1 and 4 are done. On the list's carriers, Lie-type simplicity covers `A_r`, `B₂`, `C_r`, `²A_r`, the Suzuki groups and the small Ree groups. Of the sporadic names, `M₁₁`, `M₁₂`, `J₁` and `Suz` are finished. `Co₁` is simple as a lattice group but not yet recognised from its presentation. For the Monster, `G_{x0}` is built, but only `Q_x` acts on the Griess algebra. Layers 10–12 have not begun.

### Named results

- **Simplicity of the linear, symplectic, unitary, Suzuki and small Ree families** — every valid index gives a simple group ([`isSimpleGroup_A`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/BasicProperties/TypeA/Basic.html#TauCeti.ValidLieTypeIndex.isSimpleGroup_A), [`isSimpleGroup_twistedA`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/BasicProperties/TwistedA/Simple.html#TauCeti.ValidLieTypeIndex.isSimpleGroup_twistedA), [`isSimpleGroup_suzuki`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/BasicProperties/Suzuki.html#TauCeti.ValidLieTypeIndex.isSimpleGroup_suzuki), [`isSimpleGroup_reeG2`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/BasicProperties/ReeG2.html#TauCeti.ValidLieTypeIndex.isSimpleGroup_reeG2)).
- **Simplicity of the finite Chevalley groups** — for every valid index, the derived central quotient of the Frobenius-fixed Chevalley group over the algebraic closure of `𝔽_p` is simple ([`isSimpleGroup_derivedCentralQuotient_extendedElementarySubgroup_inf_fixedSubgroup_frobenius`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/BasicProperties/Chevalley.html#TauCeti.ValidLieTypeIndex.isSimpleGroup_derivedCentralQuotient_extendedElementarySubgroup_inf_fixedSubgroup_frobenius)).
- **`M₁₁`, `M₁₂`, `J₁` and `Suz` are finite, simple and of ATLAS order** — bounded by coset enumeration ([simple `M₁₁`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/BasicProperties/Sporadic/Mathieu/Eleven.html#TauCeti.SporadicName.isSimpleGroup_group_M11), [simple `Suz`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/BasicProperties/Sporadic/Suzuki/Simple.html#TauCeti.SporadicName.isSimpleGroup_group_Suz)).
- **Simplicity of the first Conway group** — `Co₁ = Co₀/{±1}` is [simple](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Sporadic/Conway/Simple.html#TauCeti.Sporadic.isSimpleGroup_Co1). The `Co₂` model is [a minimal-vector stabilizer](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Sporadic/Conway/Two/Stabilizer.html#TauCeti.Sporadic.Co2.mem_range_leechIsometryHom_iff).
- **The normal subgroups of `G_{x0} = 2^{1+24}.Co₁`** — they are [exactly `1`, `⟨z⟩`, `Q_x` and `G_{x0}`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Sporadic/Monster/Gx0/Basic.html#Subgroup.eq_bot_or_eq_zpowers_or_eq_range_ofDiagonalExtension_or_eq_top_of_normal), the starting point of §9.3.

### Notable definitions and infrastructure

- **Split Tits systems on fixed points**: a [split Tits system](https://taucetiproject.org/docs/TauCeti/GroupTheory/TitsSystem/Split.html#TauCeti.SplitTitsSystem) on the fixed points yields simplicity of the derived central quotient. A general [fixed-point construction](https://taucetiproject.org/docs/TauCeti/GroupTheory/TitsSystem/FixedPoints/Split.html#TauCeti.SplitTitsSystem.fixedPoints) now gives one on [the fixed points of any field endomorphism of a Chevalley group](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Chevalley/TitsSystem/FixedPoints.html#TauCeti.DynkinType.ChevalleyDatum.fixedPointsSplitTitsSystem), which covers every ordinary type. Of the twisted groups, only [`²G₂`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/ReeG2/TitsSystem.html#TauCeti.ReeG2LieIndex.splitTitsSystem) has one.
- **Certificates for presented groups**: checked coset-enumeration replays [bound subgroup indices](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coset/SubgroupEnumeration.html#TauCeti.GroupPresentation.index_le_of_subgroupEnumeration_run).
- **`G_{x0}` and the even part of the Griess algebra**: [`G_{x0}`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Sporadic/Monster/Gx0/Basic.html#TauCeti.BinaryGolay.Gx0) has order `2²⁵·|Co₁|` and kernel `Q_x` over `Co₁`. `Q_x` acts by automorphisms on the [even part `300_x ⊕ 98280_x`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Sporadic/Monster/Griess/Even.html#TauCeti.BinaryGolay.GriessEven), where each axis has eigenvalues 16, 0, 4 and 1/2. The restriction of `300_x` to `Co₂` splits as `1 + 1 + 23 + 275` with irreducible pieces, as in Höhn–Seysen's Lemma 2.1.

### Roadmap coverage

**Done:** the milestone-graph sections, Layer 1 and Layer 4.

**Partial:**
- **Layer 2** has split Tits systems on the fixed points for every ordinary type and for `²G₂`. The types `²D`, `³D₄` and `²E₆` have Bruhat decompositions but no split Tits system.
- **Layer 3**: Chevalley simplicity holds on the Frobenius-fixed points but has not been transferred to `d.Group` for `B_r` (rank at least three), `D_r`, `G₂`, `F₄` or `E₆`–`E₈`. For `²D`, `³D₄` and `²E₆`, part of §3.1 is in (a perfect derived subgroup for `q ≥ 4`, and a normal core meeting `U^F` trivially), but there is no simplicity theorem.
- **Layer 5** has the Suzuki and small Ree groups and a simple Tits model not yet bridged to its carrier. `²F₄` lacks Bruhat cells and simplicity, and the endpoint is not stated.
- **Layers 6 and 7**: ten Layer 6 names have simple models but no upper bounds. None of the nine Layer 7 groups has an upper bound, and five have no surjection onto a model.
- **Layer 8** lacks only the upper bound for the `Co₁` presentation, and with it simplicity of the presented group.
- **Layer 9** has `Q_x` over `Λ/2Λ`, `G_{x0}` with its normal subgroups, the even part of the Griess algebra under `Q_x`, Conway's `N`, and Lemma 2.1's restriction to `Co₂`. It lacks `98304_x` and the actions of `G₀` and `N`.

**Untouched:** Layers 10–12.

## The frontier

- **`G₀` and `N` on the Griess algebra**: `Q_x` already acts on `300_x ⊕ 98280_x`. Next come `98304_x`, then `G_{x0}` and `N` with the triality `τ` acting on the full algebra, before §9.2.
- **Recognition of `Co₁`**: the lattice group is simple and the presentation maps onto it. What remains is an index bound of 98280 over a word-defined `Co₂` subgroup.
- **Split Tits systems for the twisted types**: for `²D`, `³D₄` and `²E₆`, the Bruhat decomposition, the perfect derived subgroup and the normal-core facts are in place. A split Tits system on the fixed points remains, and perfectness for `q < 4`.
- **Sporadic upper bounds**: the ten unfinished Layer 6 names each need a subgroup-index replay; for `Ly`, the index bound 3906 of `⟨a, b, c⟩` in `⟨a, b, c, d⟩` is next.
- **Transfer of Chevalley simplicity to the list**: simplicity on the Frobenius-fixed points must reach `d.Group` for `B_r` (rank at least three), `D_r`, `G₂`, `F₄` and `E₆`–`E₈`.
