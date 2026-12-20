<!--tauceti-status:v1 {"roadmap":"SiegelModularForms","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a","ts":"2026-12-17T03:03:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"generation of Γ_g, proper discontinuity, |Sp₂g(𝔽_p)| and [Γ_g:Γ₀(p)], O_g(m), connectedness of H_g, Sp₂ ≅ SL₂, paramodular groups","state":"partial"},{"id":"Layer 1","remaining":"bundled forms and parity lemma (1.3); tensor, dual and highest-weight classification of weights; slash preserving holomorphy","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"bffcb137f441c19a798c10e30aae79bda89ba2bd94cc7732499acf7aaa40a0b4","roadmap":"SiegelModularForms","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a"}-->
# Status: SiegelModularForms

This file documents the status of the SiegelModularForms roadmap up until `c30a3a6` (2026-12-17T03:03:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is mostly done. Siegel space is a complex manifold with a holomorphic, transitive action whose base-point stabiliser is U(g), and the congruence subgroups are arithmetic with known translation lattices. Generation of Γ_g, the index formulas, proper discontinuity and the paramodular groups are still open. Layer 1 has begun: holomorphic weights and the slash operators exist, but the bundled forms do not. Layers 2–11 have not begun.

### Named results

- **Transitivity, with stabiliser U(g)**: Sp₂g(ℝ) [carries i·1 to every point of Siegel space](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SiegelUpperHalfSpace/Homogeneous.html#TauCeti.SiegelUpperHalfSpace.exists_smul_basePoint_eq), and [the stabiliser of i·1 is isomorphic to the unitary group](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SiegelUpperHalfSpace/Homogeneous.html#TauCeti.SiegelUpperHalfSpace.stabilizerBasePointEquiv) via the automorphy factor.
- **The genus-one slash is Mathlib's slash**: for γ ∈ GSp⁺₂(ℝ), the twisted scalar slash with exponent k − 1 is [Mathlib's weight-k slash](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Siegel/Slash.html#TauCeti.SiegelModularForm.multiplierSlash_detPowerRep_comp_symm). It rests on [the genus-one action being the Möbius action](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SiegelUpperHalfSpace/GenusOne.html#TauCeti.siegelUpperHalfSpaceOneEquiv_symm_smul).
- **Congruence subgroups are arithmetic**: every subgroup between Γ(f) and Γ_g, for a reduction f of ℤ onto a finite ring, is [commensurable with Γ_g](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Siegel/ArithmeticSubgroup.html#TauCeti.GLSymplectic.isArithmetic_of_map_Gamma_le). The translation lattice of Γ_g(N) is [N·Sym_g(ℤ)](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Siegel/ArithmeticSubgroup.html#TauCeti.GLSymplectic.mem_strictPeriods_map_Gamma_zmod_iff).
- **Free action at level N ≥ 3**: an element of Γ_g(N) with a fixed point [is the identity](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SiegelUpperHalfSpace/Stabilizer.html#TauCeti.SiegelUpperHalfSpace.eq_one_of_mem_Gamma_of_smul_eq_self), while −1 ∈ Γ_g(2) fixes every point. Stabilisers in Sp₂g(ℤ) are [finite](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SiegelUpperHalfSpace/Stabilizer.html#TauCeti.SiegelUpperHalfSpace.finite_stabilizer).
- **The determinant of a similitude**: det M = μ(M)^g in every genus ([`det_eq_multiplier_pow`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/Similitude/Basic.html#TauCeti.GSp.det_eq_multiplier_pow)).

### Notable definitions and infrastructure

- [**The upper-triangular chart**](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SiegelUpperHalfSpace/Manifold.html#TauCeti.SiegelUpperHalfSpace.isOpenEmbedding_upperEntries) makes H_g a complex manifold on which [GSp⁺₂g(ℝ) acts holomorphically](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SiegelUpperHalfSpace/Manifold.html#TauCeti.SiegelUpperHalfSpace.contMDiff_siegelAction). This is the setting the holomorphy condition on forms will use.
- [**The slash action**](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Siegel/Slash.html#TauCeti.SiegelModularForm.instSlashActionRepresentationComplexGeneralLinearGroupFinSubtypeSumRealMemSubgroupGSpPosForallElemMatrixSiegelUpperHalfSpace) of GSp⁺₂g(ℝ) in any weight ρ is built from the [automorphy factor](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SiegelUpperHalfSpace.html#TauCeti.SiegelUpperHalfSpace.autFactor) in GL_g(ℂ). Together with its [twist by μ^e](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Siegel/Slash.html#TauCeti.SiegelModularForm.multiplierSlash), it is what the invariance condition of 1.3 and the Hecke operators of Layer 7 are written in.
- [**The degree-two weights ρ_{k,j}**](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Siegel/Weight.html#TauCeti.SiegelModularForm.rho) act on coefficient vectors of binary forms of degree j. They come with a highest-weight vector of weight (k + j, k), the value ρ_{k,j}(−1) = (−1)^j, and [an equivariant product](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Siegel/Weight.html#TauCeti.SiegelModularForm.rho_rep_rhoMul) that the vector-valued ring structure will need.

### Roadmap coverage

**Layer 0** is partial.

- **0.3, 0.4 and 0.5** are essentially done, including the genus-one comparison with the Möbius action. Three things remain: proper discontinuity of Γ_g, connectedness of H_g, and the block-diagonal embedding.
- **0.2** lacks the sets O_g(m), the anti-involution M^∨ and the degree-two comparison.
- **0.6** lacks |Sp₂g(𝔽_p)| and [Γ_g : Γ₀(p)].
- **0.1** lacks the generation of Γ_g and the isomorphism Sp₂ ≅ SL₂.
- **0.7** (paramodular groups) is untouched.

**Layer 1** is partial.

- **1.2** is done apart from preservation of holomorphy.
- **1.1** has det^k, direct sums and ρ_{k,j}. Tensor products, duals and the highest-weight classification are missing.
- **1.3** is untouched.

**Layers 2–11** are untouched. A genus-two Fourier-index monoid exists, but no milestone of Layer 2 rests on it yet.

## The frontier

- **Bundled Siegel modular forms (1.3)**: the structure `SiegelModularForm Γ ρ`, the parity lemma and the degree-one comparison with Mathlib's `ModularForm`. A prerequisite is proving that the slash preserves holomorphy. The forms also have to be defined on Tau Ceti's `SiegelUpperHalfSpace`, not on the README's subtype of `Sym g`.
- **The rest of the weights (1.1)**: tensor products, duals, and the statement that an irreducible holomorphic weight is determined by its highest weight. The central character and ρ(−1) are proved only for ρ_{k,j}.
- **Proper discontinuity of Γ_g (0.4)**: the ingredients are in place, namely compact real stabilisers and finite integral stabilisers. The statement itself remains.
- **Generation and indices (0.1, 0.6)**: the integral Euclidean argument for generation by J and n(S) remains. [The order of GSp₂ₙ(𝔽_q)](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/Similitude/Card.html#TauCeti.GSp.card_field) is proved, and it is (q − 1)·|Sp₂ₙ(𝔽_q)|. So |Sp₂g(𝔽_p)| is one division away, but it is not stated. [Γ_g : Γ₀(p)] remains.
- **Paramodular groups (0.7)**: K(N), its arithmeticity, its translation lattice and the Fricke involution. Nothing has landed.
