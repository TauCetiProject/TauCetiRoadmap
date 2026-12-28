<!--tauceti-status:v1 {"roadmap":"SiegelModularForms","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6","ts":"2026-12-25T02:19:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"[Γ_g:Γ₀(p)]; generation by J and n(S) as stated; O_g(m), M^∨; connectedness of H_g; block-diagonal embedding; paramodular arithmeticity, lattice, Fricke","state":"partial"},{"id":"Layer 1","remaining":"bundled forms and parity lemma (1.3); tensor, dual and highest-weight classification of weights; slash preserving holomorphy","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"bffcb137f441c19a798c10e30aae79bda89ba2bd94cc7732499acf7aaa40a0b4","roadmap":"SiegelModularForms","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6"}-->
# Status: SiegelModularForms

This file documents the status of the SiegelModularForms roadmap up until `5d07c80` (2026-12-25T02:19:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of Layer 0 is done. Siegel space is a complex manifold, and the real symplectic group acts on it holomorphically, transitively and properly, with base-point stabiliser U(g). Γ_g acts properly discontinuously, and the congruence subgroups are arithmetic with known translation lattices. Layer 1 is partial: the weights and slash operators exist, but the bundled forms do not. Layers 2–11 have not begun.

### Named results

- **Proper discontinuity of the Siegel modular group**: Sp₂g(ℝ) [acts properly on H_g](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SiegelUpperHalfSpace/ProperAction.html#TauCeti.SiegelUpperHalfSpace.instProperSMulSubtypeGeneralLinearGroupSumFinRealMemSubgroupGLSymplecticElemMatrixComplex), so [every discrete subgroup acts properly discontinuously](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SiegelUpperHalfSpace/ProperAction.html#TauCeti.SiegelUpperHalfSpace.instProperlyDiscontinuousSMulSubtypeGeneralLinearGroupSumFinRealMemSubgroupGLSymplecticElemMatrixComplexOfDiscreteTopology). This covers Γ_g and [every arithmetic subgroup](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Siegel/ProperlyDiscontinuous.html#TauCeti.GLSymplectic.IsArithmetic.discreteTopology), since both are discrete.
- **Transitivity, with stabiliser U(g)**: Sp₂g(ℝ) [carries i·1 to every point of Siegel space](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SiegelUpperHalfSpace/Homogeneous.html#TauCeti.SiegelUpperHalfSpace.exists_smul_basePoint_eq). [The stabiliser of i·1 is the unitary group](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SiegelUpperHalfSpace/Homogeneous.html#TauCeti.SiegelUpperHalfSpace.stabilizerBasePointEquiv), identified through the automorphy factor.
- **The genus-one slash is Mathlib's slash**: for γ ∈ GSp⁺₂(ℝ), the twisted scalar slash with exponent k − 1 [is Mathlib's weight-k slash](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Siegel/Slash.html#TauCeti.SiegelModularForm.multiplierSlash_detPowerRep_comp_symm).
- **Congruence subgroups are arithmetic**: every subgroup between Γ(f) and Γ_g, for a reduction f of ℤ onto a finite ring, [is commensurable with Γ_g](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Siegel/ArithmeticSubgroup.html#TauCeti.GLSymplectic.isArithmetic_of_map_Gamma_le). The translation lattice of Γ_g(N) is [N·Sym_g(ℤ)](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Siegel/ArithmeticSubgroup.html#TauCeti.GLSymplectic.mem_strictPeriods_map_Gamma_zmod_iff).
- **Free action at level N ≥ 3**: an element of Γ_g(N) that has a fixed point [is the identity](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SiegelUpperHalfSpace/Stabilizer.html#TauCeti.SiegelUpperHalfSpace.eq_one_of_mem_Gamma_of_smul_eq_self), and stabilisers in Sp₂g(ℤ) [are finite](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SiegelUpperHalfSpace/Stabilizer.html#TauCeti.SiegelUpperHalfSpace.finite_stabilizer).

### Notable definitions and infrastructure

- [**The upper-triangular chart**](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SiegelUpperHalfSpace/Manifold.html#TauCeti.SiegelUpperHalfSpace.isOpenEmbedding_upperEntries) makes H_g a complex manifold on which [GSp⁺₂g(ℝ) acts holomorphically](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SiegelUpperHalfSpace/Manifold.html#TauCeti.SiegelUpperHalfSpace.contMDiff_siegelAction). The holomorphy condition on forms will be stated in this setting.
- [**The slash action**](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Siegel/Slash.html#TauCeti.SiegelModularForm.instSlashActionRepresentationComplexGeneralLinearGroupFinSubtypeSumRealMemSubgroupGSpPosForallElemMatrixSiegelUpperHalfSpace) of GSp⁺₂g(ℝ) in any weight ρ, together with [its twist by μ^e](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Siegel/Slash.html#TauCeti.SiegelModularForm.multiplierSlash). The invariance condition of 1.3 and the Hecke operators of Layer 7 are written in terms of it.
- [**The degree-two weights ρ_{k,j}**](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Siegel/Weight.html#TauCeti.SiegelModularForm.rho) act on binary forms of degree j. They come with [an equivariant product](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Siegel/Weight.html#TauCeti.SiegelModularForm.rho_rep_rhoMul), which the vector-valued ring structure will need.

### Roadmap coverage

**Layer 0** is partial.

- **0.4 and 0.5** are done, now that proper discontinuity is proved.
- **0.3** lacks connectedness of H_g and the block-diagonal embedding.
- **0.1** has the block form and [the comparison of rank-one Sp with SL(2, R)](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/RankOne.html#TauCeti.GLSymplecticFin.mulEquivSpecialLinearGroup), stated in `Fin 2` coordinates. Integral generation is proved in the form [Sp₂g(ℤ) is generated by parameter-one transvections](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/IntegralGeneration.html#TauCeti.GLSymplecticFin.eq_top_of_coordinate_and_adjacent_sum_transvection_one_mem). The README's statement, generation by J and the n(S), is not stated.
- **0.2** lacks O_g(m), the anti-involution M^∨ and the degree-two comparison with `positiveSimilitude`.
- **0.6** lacks only [Γ_g : Γ₀(p)]. The order of a finite symplectic group, [|Sp₂ₙ(𝔽_q)|](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SymplecticGroup/Card.html#Matrix.card_symplecticGroup_field), is in the tree, stated for Mathlib's `symplecticGroup`.
- **0.7** has [the paramodular group K(t)](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/Similitude/ParamodularLevel.html#TauCeti.GSp.paramodularLevel). It is defined as a lattice stabiliser among similitudes, with its entrywise description, and it is integral exactly at unit level. Its arithmeticity, index, translation lattice, Fricke involution and the general-degree Γ^para(d) were not found.

**Layer 1** is partial.

- **1.2** is done apart from preservation of holomorphy.
- **1.1** has det^k, direct sums and ρ_{k,j}, but not tensor products, duals or the highest-weight classification.
- **1.3** is untouched.

**Layers 2–11** are untouched. A genus-two Fourier-index monoid exists, but no milestone rests on it yet.

## The frontier

- **Bundled Siegel modular forms (1.3)**: this needs the structure `SiegelModularForm Γ ρ`, the parity lemma and the degree-one comparison with Mathlib's `ModularForm`. It depends on first proving that slashing preserves holomorphy.
- **The rest of the weights (1.1)**: tensor products, duals, and the classification of irreducible holomorphic weights by highest weight.
- **Generation and the Γ₀(p) index (0.1, 0.6)**: generation by J and the n(S) should be a short step from the existing transvection generation, since those transvections are n(S) and their J-conjugates. The index ∏(1 + pⁱ), which counts Lagrangian subspaces of 𝔽_p^{2g}, has no counterpart in the tree.
- **Paramodular groups (0.7)**: K(N) as an arithmetic subgroup of Sp₄(ℝ), its translation lattice, [Γ₂ : K(p) ∩ Γ₂] and the Fricke involution μ_N, all built on the existing `paramodularLevel`.
- **The rest of Layer 0's geometry and similitudes**: connectedness of H_g, the block-diagonal embedding, O_g(m) and its semigroup law, and M^∨.
