<!--tauceti-status:v1 {"roadmap":"CFSGBasicProperties","to_sha":"8e79718bb615237855c8662226bfb51ab981f149","ts":"2026-12-14T18:33:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Milestone graph","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"split Tits systems on the Steinberg fixed points for the ordinary and graph-twisted types other than A (§2.5)","state":"partial"},{"id":"Layer 3","remaining":"transfer of ambient Chevalley and orthogonal simplicity to d.Group for B (rank ≥ 3), D, 2D, 3D4, G2, F4, E6, 2E6, E7, E8","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"Bruhat cells and simplicity for 2G2 and 2F4; the bridge from the simple 1600-point Tits model; the Lie-type endpoint","state":"partial"},{"id":"Layer 6","remaining":"upper bounds for M22, M23, M24, J2, HS, McL, Co3, He, Co2, Fi22; model simplicity for Fi22","state":"partial"},{"id":"Layer 7","remaining":"upper bounds, orders and simplicity for all nine names; surjections onto models for ONan, Fi23, Fi24Prime, HN and Ly; Th lacks [D:U] ≤ 17472 and [P:H]","state":"partial"},{"id":"Layer 8","remaining":"recognition of the Co1 presentation and simplicity of Co1 (§8.3)","state":"partial"},{"id":"Layer 9","remaining":"the G₀ and N representations on the Griess algebra, Co1-equivariance of Q_x/Z ≃ Λ/2Λ, and §§9.2–9.5","state":"partial"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"}],"readme_sha":"88dbdac675ccdb2f2b16548c4c69b97386a7f2c8af4b5188b6106ee86149f8a0","roadmap":"CFSGBasicProperties","to_sha":"8e79718bb615237855c8662226bfb51ab981f149"}-->
# Status: CFSGBasicProperties

This file documents the status of the CFSGBasicProperties roadmap up until `8e79718` (2026-12-14T18:33:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The cyclic and alternating entries are finite and simple, every Lie-type entry is finite, and Layers 1 and 4 are done. On the list's own carriers, Lie-type simplicity covers `A_r`, `B₂`, `C_r`, `²A_r` and the Suzuki groups. Chevalley and orthogonal simplicity are proved for the ambient groups but have not reached the carriers. Of the sporadic names, `M₁₁`, `M₁₂`, `J₁` and `Suz` are finished. `Co₁` has its order and its `Co₂` stabilizer but is not yet simple. The Monster has only abstract groundwork; Layers 10–12 have not begun.

### Named results

- **Finiteness of every Lie-type group on the list**: for every valid index, the Tits group included, the derived central quotient of the Steinberg fixed points is finite ([`ValidLieTypeIndex.finite`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/BasicProperties/LieTypeFinite.html#TauCeti.ValidLieTypeIndex.finite)).
- **Simplicity of the linear, symplectic, unitary and Suzuki families**: every valid index, small fields included, gives a simple group ([`isSimpleGroup_A`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/BasicProperties/TypeA/Basic.html#TauCeti.ValidLieTypeIndex.isSimpleGroup_A), [`isSimpleGroup_C`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/BasicProperties/TypeC.html#TauCeti.ValidLieTypeIndex.isSimpleGroup_C), [`isSimpleGroup_twistedA`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/BasicProperties/TwistedA/Simple.html#TauCeti.ValidLieTypeIndex.isSimpleGroup_twistedA), [`isSimpleGroup_suzuki`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/BasicProperties/Suzuki.html#TauCeti.ValidLieTypeIndex.isSimpleGroup_suzuki)).
- **Simplicity of the Chevalley and orthogonal groups**: at every valid index's type and field, the [derived central quotient of the Chevalley group is simple](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/BasicProperties/Chevalley.html#TauCeti.ValidLieTypeIndex.isSimpleGroup_derivedCentralQuotient_extendedElementarySubgroup). Over a finite field in dimension above four, the [elementary orthogonal group modulo its centre is simple](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Transvection/Simple.html#QuadraticMap.isSimpleGroup_quotient_center_elementaryOrthogonalGroup_of_finite). Neither result is yet stated for the list's carriers.
- **`M₁₁`, `M₁₂`, `J₁` and `Suz` are finite, simple and of ATLAS order**: each presented group is bounded by checked coset enumeration ([simple `M₁₁`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/BasicProperties/Sporadic/Mathieu/Eleven.html#TauCeti.SporadicName.isSimpleGroup_group_M11), [simple `Suz`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/BasicProperties/Sporadic/Suzuki/Simple.html#TauCeti.SporadicName.isSimpleGroup_group_Suz)).
- **The Conway groups and the `Co₂` stabilizer**: `Co₀` [has 8315553613086720000 elements](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Sporadic/Conway/Order.html#TauCeti.Sporadic.card_Co0), and the stabilizer in `Co₁` of any type-2 class of `Λ/2Λ` is [isomorphic to the simple 2300-point model of `Co₂`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Sporadic/Conway/Two/Stabilizer.html#TauCeti.Sporadic.Co1.nonempty_stabilizer_mulEquiv_Co2).

### Notable definitions and infrastructure

- **Split Tits systems**: a [split Tits system](https://taucetiproject.org/docs/TauCeti/GroupTheory/TitsSystem/Split.html#TauCeti.SplitTitsSystem) yields simplicity of the derived central quotient once one exists on the fixed points.
- **Certificates for presented groups**: checked coset-enumeration replays [bound subgroup indices](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coset/SubgroupEnumeration.html#TauCeti.GroupPresentation.index_le_of_subgroupEnumeration_run).
- **`Q_x` and the Leech lattice modulo two**: the Parker loop yields Conway's extraspecial group `Q_x` of order `2²⁵`, and [`Q_x` modulo its centre is `Λ/2Λ`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Rank24/Leech/ParkerLoop.html#TauCeti.BinaryGolay.centerQuotientEquivLeechModTwo), with squares and commutators read off the quadratic form. No `Co₁` action on `Q_x` exists yet.

### Roadmap coverage

**Done:** the milestone-graph sections, Layer 1 and Layer 4.

**Partial:**
- **Layer 2** has the type `A` fixed-point Tits system and fixed Weyl representatives for field and [graph–Frobenius](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Chevalley/Weyl/GraphAutomorphism.html#TauCeti.DynkinType.exists_chevalleyGraphAut_frobenius_eq_and_weylProjection_eq_iff) endomorphisms. It has fixed-point Bruhat decompositions, including the graph-twisted case, and twisted root groups, including the `A₂`-type classes of `²A_{2n}`. Split Tits systems on the fixed points beyond type `A` are missing.
- **Layer 3** has four of the thirteen constructors; the ambient simplicity results have not reached `d.Group`.
- **Layer 5** has the Suzuki groups, partial local structure for `²G₂` and `²F₄`, and a simple 1600-point Tits model. Bruhat cells and simplicity for the Ree groups are missing, and so is the Tits model's bridge to the carrier.
- **Layer 6** is finished for `M₁₁`, `M₁₂`, `J₁` and `Suz`; the other ten names lack upper bounds, and `Fi₂₂`'s model is not yet simple.
- **Layer 7** has surjections onto models for `J₃`, `J₄`, `Ru` and `Th`, a simple `J₃` model, and matrix models for `HN` and `Ly`. No name has an upper bound yet.
- **Layer 8** has `M₂₄` as the Golay code's automorphism group, the orders of `Co₀` and `Co₁`, the faithful irreducible action on `Λ/2Λ` and the `Co₂` stabilizer. Recognition and simplicity of `Co₁` (§8.3) remain.
- **Layer 9** has only the abstract `Q_x` and `Q_x/Z ≃ Λ/2Λ`; the Griess-algebra representations are missing.

**Untouched:** Layers 10–12.

## The frontier

- **Simplicity of `Co₁`**: `Co₀` is [perfect](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Sporadic/Conway/NormalClosure.html#TauCeti.Sporadic.Co0.instIsPerfect). An element of prime-power order coprime to the 8292375 norm-8 classes [normally generates `Co₁`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Sporadic/Conway/NormalClosure.html#TauCeti.Sporadic.Co1.normalClosure_singleton_eq_top_of_orderOf_eq_prime_pow). Elements of order a power of 3, 5, 7 or 13 still need another argument.
- **Sporadic upper bounds**: `M₂₂`, `M₂₃`, `M₂₄`, `J₂`, `HS`, `McL`, `Co₃`, `He` and `Co₂` have simple models and need only a subgroup-index replay. `Fi₂₂` also needs its model proved simple.
- **Transfer of Chevalley and orthogonal simplicity to the list**: reach `d.Group` for `B_r` (rank at least three), `D_r`, `G₂`, `F₄` and `E₆`–`E₈` through the [Frobenius-fixed identification](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/CFSG/Canonical/Frobenius/FixedPoints.html#TauCeti.ValidLieTypeIndex.chevalleyGroupMulEquivFixedSubgroupCanonicalFrobenius).
- **Split Tits systems on twisted fixed points**: with fixed Weyl representatives, Bruhat decompositions and `A₂`-type twisted root groups in place, `²D`, `³D₄` and `²E₆` need the split Tits system of §2.5 to reach simplicity.
- **The Thompson upper bound**: `|⟨a, …, e⟩| ≤ 12096` and the index bound 3 for adjoining `t` are proved. The bound 17472 for adjoining `s` and the global index bound 143127000 remain.
