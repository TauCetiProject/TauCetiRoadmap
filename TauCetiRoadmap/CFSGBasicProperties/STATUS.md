<!--tauceti-status:v1 {"roadmap":"CFSGBasicProperties","to_sha":"e615ac61a44bf1f2784c9f056ba69b98363710c5","ts":"2026-12-15T10:12:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Milestone graph","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"split Tits systems on the Steinberg fixed points for the ordinary and graph-twisted types other than A (§2.5)","state":"partial"},{"id":"Layer 3","remaining":"Chevalley simplicity from the Frobenius-fixed points to d.Group for B (rank ≥ 3), D, G2, F4, E6–E8; simplicity for 2D, 3D4, 2E6","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"Bruhat cells and simplicity for 2G2 and 2F4; the bridge from the simple 1600-point Tits model; the Lie-type endpoint","state":"partial"},{"id":"Layer 6","remaining":"upper bounds for M22, M23, M24, J2, HS, McL, Co3, He, Co2, Fi22","state":"partial"},{"id":"Layer 7","remaining":"upper bounds, orders and simplicity for all nine names; surjections onto models for ONan, Fi23, Fi24Prime, HN and Ly; Th lacks the 17472 bound","state":"partial"},{"id":"Layer 8","remaining":"the upper bound for the Co1 presentation via a Co2 subgroup cover, and simplicity of Co1 (§8.3)","state":"partial"},{"id":"Layer 9","remaining":"the G₀ and N representations on the Griess algebra, the rest of Lemma 2.1, and §§9.2–9.5","state":"partial"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"}],"readme_sha":"88dbdac675ccdb2f2b16548c4c69b97386a7f2c8af4b5188b6106ee86149f8a0","roadmap":"CFSGBasicProperties","to_sha":"e615ac61a44bf1f2784c9f056ba69b98363710c5"}-->
# Status: CFSGBasicProperties

This file documents the status of the CFSGBasicProperties roadmap up until `e615ac6` (2026-12-15T10:12:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The cyclic and alternating entries are finite and simple, every Lie-type entry is finite, and Layers 1 and 4 are done. On the list's own carriers, Lie-type simplicity covers `A_r`, `B₂`, `C_r`, `²A_r` and the Suzuki groups. Chevalley simplicity now reaches the Frobenius-fixed points over the algebraic closure, but not yet the carriers. Of the sporadic names, `M₁₁`, `M₁₂`, `J₁` and `Suz` are finished. `Co₁` has its order and its `Co₂` stabilizer but is not yet simple. Monster groundwork is local only; Layers 10–12 have not begun.

### Named results

- **Finiteness of every Lie-type group on the list**: for every valid index, the Tits group included, the derived central quotient of the Steinberg fixed points is finite ([`ValidLieTypeIndex.finite`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/BasicProperties/LieTypeFinite.html#TauCeti.ValidLieTypeIndex.finite)).
- **Simplicity of the linear, symplectic, unitary and Suzuki families**: every valid index, small fields included, gives a simple group ([`isSimpleGroup_A`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/BasicProperties/TypeA/Basic.html#TauCeti.ValidLieTypeIndex.isSimpleGroup_A), [`isSimpleGroup_C`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/BasicProperties/TypeC.html#TauCeti.ValidLieTypeIndex.isSimpleGroup_C), [`isSimpleGroup_twistedA`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/BasicProperties/TwistedA/Simple.html#TauCeti.ValidLieTypeIndex.isSimpleGroup_twistedA), [`isSimpleGroup_suzuki`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/BasicProperties/Suzuki.html#TauCeti.ValidLieTypeIndex.isSimpleGroup_suzuki)).
- **Simplicity of the finite Chevalley groups**: for every valid index, the derived central quotient of the Frobenius-fixed points of the Chevalley group over the algebraic closure of `𝔽_p` is simple ([`isSimpleGroup_derivedCentralQuotient_extendedElementarySubgroup_inf_fixedSubgroup_frobenius`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/BasicProperties/Chevalley.html#TauCeti.ValidLieTypeIndex.isSimpleGroup_derivedCentralQuotient_extendedElementarySubgroup_inf_fixedSubgroup_frobenius)). It is not yet stated for the list's carriers.
- **`M₁₁`, `M₁₂`, `J₁` and `Suz` are finite, simple and of ATLAS order**: each presented group is bounded by checked coset enumeration ([simple `M₁₁`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/BasicProperties/Sporadic/Mathieu/Eleven.html#TauCeti.SporadicName.isSimpleGroup_group_M11), [simple `Suz`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/BasicProperties/Sporadic/Suzuki/Simple.html#TauCeti.SporadicName.isSimpleGroup_group_Suz)).
- **The Conway groups**: `Co₀` [has 8315553613086720000 elements](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Sporadic/Conway/Order.html#TauCeti.Sporadic.card_Co0). The stabilizer in `Co₁` of a type-2 class of `Λ/2Λ` is [isomorphic to `Co₂`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Sporadic/Conway/Two/Stabilizer.html#TauCeti.Sporadic.Co1.nonempty_stabilizer_mulEquiv_Co2), and the [presented group of `Co₁` maps onto the lattice model](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Sporadic/Conway/Presentation.html#TauCeti.Sporadic.exists_surjective_Co1).

### Notable definitions and infrastructure

- **Split Tits systems**: a [split Tits system](https://taucetiproject.org/docs/TauCeti/GroupTheory/TitsSystem/Split.html#TauCeti.SplitTitsSystem) yields simplicity of the derived central quotient once one exists on the fixed points.
- **Certificates for presented groups**: checked coset-enumeration replays [bound subgroup indices](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coset/SubgroupEnumeration.html#TauCeti.GroupPresentation.index_le_of_subgroupEnumeration_run).
- **`Q_x` as an extension of `Λ/2Λ`**: Conway's extraspecial group [is an extension of the Leech lattice modulo two](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Rank24/Leech/ParkerLoop.html#TauCeti.BinaryGolay.leechModTwoExtension) by a group of order two. Since its squaring form determines it, [every element of `Co₁` lifts to an automorphism of `Q_x`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Sporadic/Conway/ParkerLoop.html#TauCeti.Sporadic.Co1.exists_mulAut_leechModTwoHom_eq).

### Roadmap coverage

**Done:** the milestone-graph sections, Layer 1 and Layer 4.

**Partial:**
- **Layer 2** has the type `A` fixed-point Tits system, fixed Weyl representatives, fixed-point Bruhat decompositions, and unitary twisted root groups of order `q³`. Split Tits systems on the fixed points beyond type `A` are missing.
- **Layer 3** has four of the thirteen constructors. Chevalley simplicity on the Frobenius-fixed points has not reached `d.Group`, and the twisted `²D`, `³D₄` and `²E₆` have no simplicity at all.
- **Layer 5** has the Suzuki groups, a simple 1600-point Tits model, and local structure for `²G₂` and `²F₄`. Bruhat cells and simplicity for the Ree groups are missing, as is the Tits model's bridge to the carrier.
- **Layer 6** is finished for `M₁₁`, `M₁₂`, `J₁` and `Suz`. The other ten names all have simple models, [`Fi₂₂`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Sporadic/Fischer/TwentyTwo/Simple.html#TauCeti.Sporadic.isSimpleGroup_Fi22) now included, but they lack upper bounds.
- **Layer 7** has surjections onto models for `J₃`, `J₄`, `Ru` and `Th`, a simple `J₃` model, and models for `HN`, `Ly` and `Fi₂₃`. No name has an upper bound yet.
- **Layer 8** has `M₂₄` as the Golay code's automorphism group, the orders of `Co₀` and `Co₁`, the `Co₂` stabilizer, and the surjection from the `Co₁` presentation. The upper bound for that presentation and the simplicity of `Co₁` remain.
- **Layer 9** has `Q_x` over `Λ/2Λ` with `Co₁` lifting to its automorphisms, its irreducible monomial representation, and the irreducible 275-dimensional piece of Lemma 2.1. Nothing yet acts on the Griess algebra.

**Untouched:** Layers 10–12.

## The frontier

- **Simplicity of `Co₁`**: `Co₀` is perfect, and [normal subgroups of `Co₁` meet `2¹²:M₂₄`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Sporadic/Conway/SignChangeCentralizer.html#TauCeti.Sporadic.Co1.eq_bot_of_disjoint_map_monomialSubgroup). The step from that intersection to the whole group, or the prime-order route for orders a power of 3, 5, 7 or 13, remains.
- **Recognition of the `Co₁` presentation**: the surjection is in place. Still needed is a word-defined subgroup mapping onto `Co₂` and a checked coset cover of index at most 98280.
- **Sporadic upper bounds**: `M₂₂`, `M₂₃`, `M₂₄`, `J₂`, `HS`, `McL`, `Co₃`, `He`, `Co₂` and `Fi₂₂` have simple models and surjections from their presentations; each needs only a subgroup-index replay.
- **Transfer of Chevalley simplicity to the list**: simplicity on the Frobenius-fixed points must reach `d.Group` for `B_r` (rank at least three), `D_r`, `G₂`, `F₄` and `E₆`–`E₈`.
- **Split Tits systems on twisted fixed points**: `²D`, `³D₄` and `²E₆` need the split Tits system of §2.5 to reach simplicity.
