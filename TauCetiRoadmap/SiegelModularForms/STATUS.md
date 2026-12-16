<!--tauceti-status:v1 {"roadmap":"SiegelModularForms","to_sha":"844a816956a453f61f7275f80c1c70fd396a822f","ts":"2026-12-14T00:41:32Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"generation of Γ_g, proper discontinuity, |Sp₂g(𝔽_p)| and [Γ_g:Γ₀(p)], O_g(m), connectedness of H_g, g = 1 comparisons, paramodular groups","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"129e1d8087b4654c1a164b3ac39b8db9ea663d6cb58e34c65a9634f7caa03294","roadmap":"SiegelModularForms","to_sha":"844a816956a453f61f7275f80c1c70fd396a822f"}-->
# Status: SiegelModularForms

This file documents the status of the SiegelModularForms roadmap up until `844a816` (2026-12-14T00:41:32Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is mostly done. Siegel space is a complex manifold with a holomorphic, transitive action whose base-point stabiliser is U(g). The multiplier is in place, and the arithmetic and congruence subgroups are defined, with their translation lattices computed. Generation of Γ_g, the index formulas, proper discontinuity and the paramodular groups remain. Layers 1–11, from weights and slash operators to the LMFDB invariants, have not begun.

### Named results

- **Transitivity, with stabiliser U(g)**: Sp₂g(ℝ) [carries i·1 to every point of Siegel space](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SiegelUpperHalfSpace/Homogeneous.html#TauCeti.SiegelUpperHalfSpace.exists_smul_basePoint_eq), and [the stabiliser of i·1 is isomorphic to the unitary group](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SiegelUpperHalfSpace/Homogeneous.html#TauCeti.SiegelUpperHalfSpace.stabilizerBasePointEquiv) via the automorphy factor.
- **Holomorphy of the action**: every positive real similitude [acts holomorphically](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SiegelUpperHalfSpace/Manifold.html#TauCeti.SiegelUpperHalfSpace.contMDiff_siegelAction) on the complex manifold H_g.
- **Congruence subgroups are arithmetic**: every subgroup between Γ(f) and Γ_g, for a reduction f of ℤ onto a finite ring, is [commensurable with Γ_g](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Siegel/ArithmeticSubgroup.html#TauCeti.GLSymplectic.isArithmetic_of_map_Gamma_le). The translation lattice of Γ_g(N) is [N·Sym_g(ℤ)](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Siegel/ArithmeticSubgroup.html#TauCeti.GLSymplectic.mem_strictPeriods_map_Gamma_zmod_iff).
- **The determinant of a similitude**: det M = μ(M)^g in every genus ([`det_eq_multiplier_pow`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/Similitude/Basic.html#TauCeti.GSp.det_eq_multiplier_pow)), and [the kernel of the multiplier is Sp](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/Similitude/Basic.html#TauCeti.GSp.ker_multiplier).
- **Free action at level N ≥ 3**: an element of Γ_g(N) with a fixed point [is the identity](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SiegelUpperHalfSpace/Stabilizer.html#TauCeti.SiegelUpperHalfSpace.eq_one_of_mem_Gamma_of_smul_eq_self), while −1 ∈ Γ_g(2) fixes everything. Stabilisers in Sp₂g(ℤ) are [finite](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SiegelUpperHalfSpace/Stabilizer.html#TauCeti.SiegelUpperHalfSpace.finite_stabilizer).

### Notable definitions and infrastructure

- [**The upper-triangular chart**](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SiegelUpperHalfSpace/Manifold.html#TauCeti.SiegelUpperHalfSpace.isOpenEmbedding_upperEntries) Ω ↦ (Ω_ij)_{i≤j} is an open embedding into ℂ^{g(g+1)/2}. It makes H_g [a complex manifold](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SiegelUpperHalfSpace/Manifold.html#TauCeti.SiegelUpperHalfSpace.instIsManifoldComplexCoordinatesModelWithCornersSelfTopWithTopENatElemMatrixFin), which is the setting the holomorphy condition on Siegel modular forms will need.
- [**The automorphy factor**](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SiegelUpperHalfSpace.html#TauCeti.siegelFactor) CΩ + D is invertible on Siegel space and [analytic in Ω](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SiegelUpperHalfSpace/Topology.html#TauCeti.analyticAt_siegelFactor). It satisfies [the cocycle relation](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SiegelUpperHalfSpace.html#TauCeti.SiegelUpperHalfSpace.siegelFactor_mul_smul) on GSp⁺₂g(ℝ). Together these are the input Layer 1's slash operators need.
- [**Arithmetic subgroups**](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Siegel/ArithmeticSubgroup.html#TauCeti.GLSymplectic.IsArithmetic) are the subgroups of Sp₂g(ℝ) commensurable with Γ_g. The [translation group](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Siegel/ArithmeticSubgroup.html#TauCeti.GLSymplectic.strictPeriods) L_Γ of each one indexes its Fourier expansions.

### Roadmap coverage

Layer 0 is partial; here is where each milestone stands.

- **0.4 and 0.5** are done apart from three things: proper discontinuity of Γ_g, the genus-one comparison with Mathlib's Möbius action, and the identity det Im(γ·Ω) = |det j|⁻² det Im Ω.
- **0.2** is done apart from three things: the sets O_g(m), the anti-involution M^∨ and the degree-two comparison with §6.4. The multiplier is a surjective homomorphism, scalars have μ = c², and diag(1, c) has multiplier c.
- **0.6** is done apart from |Sp₂g(𝔽_p)|, [Γ_g : Γ₀(p)] = ∏(1 + p^i) and the genus-one comparison with Mathlib's Γ, Γ₀, Γ₁.
- **0.1** is open in two places: generation of Γ_g by J and n(S), and the genus-one isomorphism with SL₂.
- **0.3** has its chart, its manifold structure, the base point and [the identification of genus one with the upper half-plane](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SiegelUpperHalfSpace.html#TauCeti.siegelUpperHalfSpaceOneEquiv). Connectedness, the block-diagonal embedding and the comparison with `SiegelSpace` are missing. The carrier is Tau Ceti's `SiegelUpperHalfSpace`, a set of matrices, not the README's subtype of `Sym g`.
- **0.7** (paramodular groups) is untouched.

Layers 1–11 are untouched. A genus-two Fourier-index monoid and a Hodge–Tate weight list exist under the `SiegelModularForm` namespace, but neither proves a milestone of Layer 2 or Layer 11.

## The frontier

- **Proper discontinuity of Γ_g (0.4)**: the ingredients are in place: compact real stabilisers and finite integral stabilisers. The statement itself remains.
- **Generation of Γ_g (0.1)**: the integral Euclidean argument on the last row remains. Only the Gaussian decomposition over a field exists.
- **Indices of congruence subgroups (0.6)**: |Sp₂g(𝔽_p)| and [Γ_g : Γ₀(p)] remain. [Γ₀(pᵐ)/Γ(pᵐ) has been identified with the Siegel parabolic mod pᵐ](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/Similitude/CongruenceLevel.html#TauCeti.GSp.Gamma0.quotientGammaEquivZModPow), which reduces the index to counting Lagrangians.
- **Paramodular groups (0.7)**: K(N), its arithmeticity, its translation lattice and the Fricke involution. Nothing has landed.
- **Holomorphic weights and slash operators (Layer 1)**: 1.1's weights and ρ_{k,j}, then the slash action and the bundled forms. The analytic automorphy factor and the cocycle law are ready. Settling the carrier of ℍ[g] would come first.
