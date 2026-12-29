<!--tauceti-status:v1 {"roadmap":"ModularForms","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189","ts":"2026-12-28T18:21:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","remaining":"§8.0: field base change, Tate-coefficient descent and finite dimensionality of M_k^arith, S_k^arith; Hecke operators on arithmetic forms","state":"partial"},{"id":"Layer 9","state":"done"},{"id":"Layer 10","state":"done"},{"id":"Layer 11","state":"done"}],"readme_sha":"3867ab8ca275b682a5565c35c33f338a90437768b4e3f399d38f0e635d65faba","roadmap":"ModularForms","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189"}-->
# Status: ModularForms

This file documents the status of the ModularForms roadmap up until `1473730` (2026-12-28T18:21:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer except Layer 8 is done. In Layer 8, §8.1 and §8.2 are in place. §8.0 now has arithmetic modular forms, the all-cusp Tate criterion and the analytic comparison over `ℂ`. Still missing are the field base change of the holomorphic and cusp spaces, their finite dimensionality, and Hecke operators on the arithmetic side.

### Named results

- **The dimension formulas in every weight**: for a finite-index `H ≤ SL₂(ℤ)` and even `k ≥ 4`, [`dim S_k = (k−1)(g−1) + ⌊k/4⌋ε₂ + ⌊k/3⌋ε₃ + (k/2−1)ε∞`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/ModularForms/CongruenceSubgroups/Dimension.html#Subgroup.finrank_cuspForm_map_mapGL). In weight one, [`dim M₁ − dim S₁ = c_reg/2`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/ModularForms/CongruenceSubgroups/OddWeight.html#Subgroup.finrank_modularForm_map_mapGL_one_sub_finrank_cuspForm) (Diamond–Shurman, Theorems 3.5.1 and 3.6.1).
- **Strong multiplicity one across levels**: two newforms of the same weight whose `a_p` agree at all but finitely many good primes [have the same level, nebentypus and underlying function](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Newforms/StrongMultiplicityOne/CrossLevel.html#HeckeRing.GL2.Newform.exists_level_eq_and_χ_eq_and_coe_eq_of_forall_notMem_prime_qExpansion_coeff_eq). No hypothesis on the characters is needed (Miyake, Theorem 4.6.19).
- **The Eichler–Selberg trace formula at level one**: for even `k ≥ 4`, the trace of `Tₙ` on `S_k(SL₂(ℤ))` is [a Hurwitz class number sum minus half a divisor sum](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/LevelOne/TraceFormula/EichlerSelberg.html#TauCeti.trace_heckeTCuspLevelOne_eq_neg_hurwitzClassNumber_sub_min).
- **The complex uniformisation of `Y_μ(N)`**: for `N ≥ 4`, `z ↦ (E_z, α_z)` gives [a biholomorphism `Γ₁(N)\ℍ ≅ Y_μ(N)(ℂ)`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Elliptic/Gamma1/YMu/Biholomorph.html#TauCeti.gamma1QuotientBiholomorphYMuPoints) that commutes with the diamond operators. Together with the algebraicity of `X₁(N)`, this completes §10D.
- **The analytic comparison for arithmetic forms**: for every `N ≥ 1`, evaluation at `(E_z, α_z)` is [an isomorphism from weak arithmetic forms over `ℂ` onto weak forms for `Γ₁(N)`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Elliptic/Gamma1/ArithmeticForm/WeakForm.html#TauCeti.analyticAvatarEquiv). It identifies the `q`-expansion with the canonical Tate expansion, and a form is arithmetic [exactly when its avatar is a holomorphic modular form](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Elliptic/Gamma1/ArithmeticForm/Cusps.html#TauCeti.IsWeakArithmeticForm.isArithmeticForm_iff_exists_modularForm). Cusp forms satisfy the same criterion.

### Notable definitions and infrastructure

- [Arithmetic modular forms](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/MultiplicativeLevel/ArithmeticForm.html#TauCeti.IsArithmeticForm). These are rules on `μ_N`-marked Weierstrass curves that scale by `u⁻ᵏ` and commute with base change, with no negative powers in any Tate expansion. Such rules are the same as `ω^{⊗k}`-valued rules on all elliptic curves. For `N ≥ 4` they are [the sections of `ω^{⊗k}` over `Y_μ(N)`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/MultiplicativeLevel/FormComparison.html#TauCeti.weakArithmeticFormsEquivYMu). This lets questions about Katz-style forms be settled on the fine curve.
- [The finite integral Hecke algebra](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Integral/Hecke/Algebra.html#TauCeti.instFiniteHeckeTDiamondCuspIntegralAlgebra). It is finite over ℤ in every weight, weight one included, because it preserves the Deligne–Serre lattice. As a result, [a normalized eigenform's eigenvalues generate an order](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Integral/Hecke/Algebra.html#HeckeRing.GL2.Eigenform.finite_range_eigenvalueHom).
- [The Galois conjugate of a newform](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Newforms/Embedding/Realization.html#HeckeRing.GL2.Newform.galoisConjugate). For each embedding of the coefficient field it gives the newform with the conjugated eigensystem, and it carries the §8.2 orbit API.

### Roadmap coverage

- **Done:** Layers 0–7, 9, 10 and 11. Layer 10 includes Riemann–Roch for every holomorphic line bundle, the `Y₁(N)` and `Y_μ(N)` biholomorphisms, the `W_N` formula and the function-field equality for `X₁(N)`. It also includes vanishing of `H¹(V ⊗ 𝒪(nD))` for large `n`, where `H¹` is Čech cohomology.
- **Layer 8 (partial):** §8.1 and §8.2 are done. §8.0 has the following:
  - the definitions and the all-cusp criterion, which over a field containing `ζ_N` reduces to the expansions at `ζ^d q^(c/N)`;
  - the fine-moduli identification for `N ≥ 4`;
  - the analytic comparison and diamond equivariance;
  - descent from auxiliary level `NM`.

  Flat base change and descent of coefficients are proved for the weak spaces only.

## The frontier

- **Field base change and finite dimensionality of `M_k^arith` and `S_k^arith`.** `K′ ⊗ S_k^arith(N,K) ≅ S_k^arith(N,K′)` and finite dimensionality are still to come, along with descent by canonical Tate coefficients. The weak versions exist: [flat base change](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/MultiplicativeLevel/ScalarExtension.html#TauCeti.weakArithmeticForms.baseChangeEquiv) and faithfully flat descent. What remains is to show that the Tate conditions survive them.
- **Hecke operators in the arithmetic normalisation.** The avatar [commutes with the diamonds](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Elliptic/Gamma1/Diamond.html#TauCeti.slash_analyticAvatar_eq_analyticAvatar_weakArithmeticDiamond). The index has no good `Tₚ` on arithmetic forms, and no compatibility with the analytic Hecke operators.
- **The comparison as linear isomorphisms.** The criteria above characterise the image. Packaging them as isomorphisms `M_k^arith(N,ℂ) ≅ M_k(Γ₁(N))` and `S_k^arith(N,ℂ) ≅ S_k(Γ₁(N))` is a short step that has not been taken.
