<!--tauceti-status:v1 {"roadmap":"SiegelModularForms","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"generation of Γ_g, multiplier homomorphism and det = μ^g, holomorphy/transitivity of the action, arithmetic and paramodular subgroups","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"129e1d8087b4654c1a164b3ac39b8db9ea663d6cb58e34c65a9634f7caa03294","roadmap":"SiegelModularForms","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: SiegelModularForms

This file documents the status of the SiegelModularForms roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is partly done. Positive symplectic similitudes act on the Siegel upper half-space, and the automorphy factor satisfies its cocycle law. The arithmetic and paramodular subgroups, and every layer from weights and slash operators through the LMFDB invariants, have not begun.

### Named results

- **The action of GSp⁺₂g(ℝ) on Siegel space**: γ·Ω = (AΩ + B)(CΩ + D)⁻¹ is a group action of the positive similitudes on the Siegel upper half-space ([instance](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SiegelUpperHalfSpace.html#TauCeti.SiegelUpperHalfSpace.instMulActionSubtypeGeneralLinearGroupSumFinRealMemSubgroupGSpPosElemMatrixComplex)). It rests on [Siegel space being preserved](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SiegelUpperHalfSpace.html#TauCeti.siegelAction_mem), with imaginary part μ·Q⁻ᴴ(Im Ω)Q⁻¹ for Q = CΩ + D.
- **The cocycle relation**: the automorphy factor satisfies j(γδ, Ω) = j(γ, δ·Ω) j(δ, Ω) on all of GSp⁺₂g(ℝ) ([`siegelFactor_mul_smul`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SiegelUpperHalfSpace.html#TauCeti.SiegelUpperHalfSpace.siegelFactor_mul_smul)), and CΩ + D is [always invertible](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SiegelUpperHalfSpace.html#TauCeti.SiegelUpperHalfSpace.isUnit_det_siegelFactor).
- **The generator laws**: J sends Ω to −Ω⁻¹ ([`coe_symJ_smul`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SiegelUpperHalfSpace.html#TauCeti.SiegelUpperHalfSpace.coe_symJ_smul)), [translations add B](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SiegelUpperHalfSpace.html#TauCeti.SiegelUpperHalfSpace.coe_smul_of_coe_eq_translation), and [Levi elements act by Ω ↦ UΩUᵀ](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SiegelUpperHalfSpace.html#TauCeti.SiegelUpperHalfSpace.coe_leviHom_smul). Every later transformation argument uses these three laws.
- **The block relations of a similitude**: MᵀJM = c·J exactly when AᵀC and BᵀD are symmetric and AᵀD − CᵀB = c·1 ([`transpose_mul_J_mul_eq_smul_iff_toBlocks`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SymplecticMultiplier.html#Matrix.transpose_mul_J_mul_eq_smul_iff_toBlocks)). At c = 1 this is the transposed half of 0.1's block criterion.
- **GSp⁺ in genus one is GL⁺₂**: every invertible 2 × 2 matrix is a similitude with multiplier its determinant ([`GSpPos.eq_GLPos`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/Similitude/Positive.html#TauCeti.GSpPos.eq_GLPos)). This is the g = 1 acceptance check of 0.2.

### Notable definitions and infrastructure

- [**GSp⁺₂g(R)**](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/Similitude/Positive.html#TauCeti.GSpPos) is the positive similitude group. It sits inside the existing [similitude group GSp](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/Similitude/Basic.html#TauCeti.GSp), contains the symplectic group, and is characterised by [positivity of the multiplier](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/Similitude/Positive.html#TauCeti.GSpPos.mem_iff_multiplier_pos). It is the group the Hecke theory of Layer 7 is built on.
- [**The automorphy factor**](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SiegelUpperHalfSpace.html#TauCeti.siegelFactor) CΩ + D is the input that Layer 1's slash operators need. Its holomorphy in Ω is not yet proved.

### Roadmap coverage

Layer 0 is partial:

- **0.4 (the action) and 0.5 (the automorphy factor)** are largely in place: invariance of Siegel space, the imaginary-part formula, the action laws, trivial action of nonzero scalars (−1 included), the three generator laws, and the invertibility and cocycle law of j.
- **0.1 and 0.2** are partly in place: the block relations in transposed form, GSp⁺ and its genus-one comparison. The generation of Γ_g by J and the translations, the multiplier as a homomorphism with kernel Sp, det M = μ^g, and the sets O_g(m) are not in the supplied material.
- **0.3** is unclear. The action lives on Tau Ceti's `SiegelUpperHalfSpace`, but none of 0.3's listed properties is in evidence, and whether that type is the roadmap's ℍ[g] ⊆ `Sym g` is not established. The listed properties are openness, connectedness, ℍ[1] ≃ ℍ and the comparison with `SiegelSpace`.
- **0.6 (arithmetic subgroups) and 0.7 (paramodular groups)** are untouched.

Layers 1–11 are untouched.

## The frontier

- **Finish the action (0.4)**: what remains is continuity and holomorphy of Ω ↦ γ·Ω, transitivity of Sp₂g(ℝ) with stabiliser U(g) at i·1, proper discontinuity of Γ_g, and the g = 1 comparison with Mathlib's Möbius action.
- **The multiplier (0.2)**: prove that μ is a homomorphism GSp⁺ → ℝ_{>0} with kernel Sp, and that det M = μ^g for every g. The squared determinant only gives det M² = μ^{2g}; fixing the sign takes the Pfaffian or a reduction to block-diagonal form. The sets O_g(m) also remain.
- **Generation of Γ_g (0.1)**: show that J and the integral translations n(S) generate Sp₂g(ℤ), by a Euclidean algorithm on the last row and induction on g.
- **Arithmetic and paramodular subgroups (0.6–0.7)**: Γ_g(N), Γ₀(N), Γ₁(N) with their indices and translation lattices, then K(N) and its Fricke involution. Nothing has landed here yet.
- **Weights and slash operators (Layer 1)**: holomorphic weights, ρ_{k,j} in degree two, and the slash action. The cocycle law is ready; holomorphy of the automorphy factor and a settled carrier for ℍ[g] are prerequisites.
