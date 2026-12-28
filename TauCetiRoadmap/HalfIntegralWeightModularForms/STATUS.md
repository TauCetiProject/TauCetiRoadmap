<!--tauceti-status:v1 {"roadmap":"HalfIntegralWeightModularForms","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e","ts":"2026-12-22T14:26:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"j^{2k+1} formula (0.1), expansions at other cusps (0.3), Petersson product and Eisenstein complement (0.5), cusp-form dimensions at level 4 (0.6)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"6c0b50f3f3e2467380c3d7a1e79d3871c7e7af2a687b7d40cff4f68447a06374","roadmap":"HalfIntegralWeightModularForms","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e"}-->
# Status: HalfIntegralWeightModularForms

This file documents the status of the HalfIntegralWeightModularForms roadmap up until `205ff03` (2026-12-22T14:26:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is mostly built: the carrier, the q-expansion at ∞, the nebentypus decomposition, cusp forms with Hecke's bound, a half-integral Sturm bound, the Fricke involution W₄ and Cohen's dimension formula at level 4 are all in place. Several pieces of Layer 0 are still missing: the expansions at the other cusps, the Petersson product with its Eisenstein complement, and the cusp-form dimensions at level 4. Nothing from Layers 1–7 has landed.

### Named results

- **Cohen's dimension formula** — the forms of weight k + 1/2 on Γ₀(4) make up a space of dimension ⌊k/2⌋ + 1, with basis θ^{2(k−2j)+1} F^j, where F = ∑_{n odd} σ(n) qⁿ ([`HalfIntegralForm.finrank_four`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/HalfIntegral/LevelFour.html#TauCeti.HalfIntegralForm.finrank_four)).
- **The Sturm bound in half-integral weight** — on a finite-index Γ ≤ Γ₀(4) containing T, a form of weight k + 1/2 whose coefficients vanish up to (2k + 1)[SL(2, ℤ) : Γ]/24 is zero. This bound gave the spanning half of Cohen's theorem ([`HalfIntegralForm.eq_zero_of_coeff_eq_zero`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/HalfIntegral/SturmBound.html#TauCeti.HalfIntegralForm.eq_zero_of_coeff_eq_zero)).
- **The character decomposition** — for 4 ∣ N, the forms of weight k + 1/2 on Γ₁(N) are the internal direct sum of the nebentypus spaces M_{k+1/2}(N, χ), and the space is zero for odd χ ([`HalfIntegralForm.isInternal_charSpace`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/HalfIntegral/DiamondOperators.html#TauCeti.HalfIntegralForm.isInternal_charSpace)).
- **Hecke's trivial bound for cusp forms** — on a finite-index group containing T, a cusp form of weight k + 1/2 has coefficients a(n) = O(n^{k/2+1/4}), which follows from the decay |f(z)| ≤ C Im(z)^{−(2k+1)/4} ([`HalfIntegralForm.IsCuspForm.coeff_isBigO`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/HalfIntegral/CuspForm.html#TauCeti.HalfIntegralForm.IsCuspForm.coeff_isBigO)).
- **Finite-dimensionality** — for a finite-index Γ, multiplication by θ embeds the forms of weight k + 1/2 into integral-weight forms, so they make up a finite-dimensional space ([`HalfIntegralForm.finiteDimensional`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/HalfIntegral/Product.html#TauCeti.HalfIntegralForm.finiteDimensional)).

### Notable definitions and infrastructure

- [`HalfIntegralForm`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/HalfIntegral/Basic.html#TauCeti.HalfIntegralForm) is the roadmap's single carrier. Its law has θ^{2k+1} multiplied out and its cusp condition is branch-free.
- [`HalfIntegralForm.charSpace`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/HalfIntegral/DiamondOperators.html#TauCeti.HalfIntegralForm.charSpace) makes the LMFDB's M_{k+1/2}(N, χ) a submodule cut out by the diamond operators. These spaces are where the Hecke operators of Layer 1 are meant to be stated.
- [The Fricke involution W₄](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/HalfIntegral/Fricke.html#TauCeti.HalfIntegralForm.frickeOperator) acts on forms on subgroups of Γ₀(4) normalized by the Fricke matrix. It fixes θ^{2k+1} and preserves cusp forms, and it rests on [the W₄-law of θ](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/HalfIntegral/Fricke.html#TauCeti.jacobiTheta_two_mul_frickeGL_smul). Layers 5 and 7 and the Eisenstein count of 0.6 need it.

### Roadmap coverage

**Layer 0 is partial.** 0.2 and 0.4 are done.

- **0.1** is done except for the closed formula j(γ, z)^{2k+1} = χ₋₄(d)^k (cz + d)^k j(γ, z). The W₄-law is now in place, but the index shows nothing for that formula.
- **0.3** is done except for the expansions at cusps other than ∞ and their equivalence with Shimura's no-negative-exponent condition.
- **0.5** has cusp forms, their stability, the decay bound and the trivial coefficient bound. The Petersson product, the Eisenstein complement and the identification with GeometryOfNumbersAndQuadraticArithmetic's `HalfIntegralCuspForm` are missing; none of them appears in the index.
- **0.6** has Cohen's basis and `finrank_four`. The second acceptance statement, `HalfIntegralForm.finrank_cuspSpace_four`, is not in the index.

**Layers 1 through 7 are untouched.** A search of the index found none of this roadmap's Hecke operators T(p²), Shimura lift, odd-rank theta modularity, real-weight multiplier systems, unary theta series, plus space or Jacobi forms.

## The frontier

- **Cusp-form dimensions at level 4 (0.6).** What remains is dim S_{k+1/2}(Γ₀(4)) = ⌊k/2⌋ − 1 for k ≥ 2. The README's route is to show that f ↦ (f(∞), (W₄f)(∞)) is onto with kernel the cusp forms. W₄ and Cohen's basis are now available for this, but it still needs W₄F and the fact that the irregular cusp 1/2 carries no constant term.
- **Hecke operators T(p²) (1.1).** The nebentypus spaces they act on are in place. Shimura's operators still have to be defined on M_{k+1/2}(N, χ) and shown to preserve S_{k+1/2}(N, χ).
- **The Petersson product and Eisenstein complement (0.5).** The decay bound gives convergence. What remains is the integral over Γ₀(N)\ℍ, positive-definiteness, and the splitting M = S ⊕ E with dim E at most the number of cusps.
- **Expansions at the other cusps (0.3).** This means writing f(Az)(cz + d)^{−(2k+1)/2} as a series with its cusp width and multiplier phase, and proving that boundedness is equivalent to the absence of negative exponents.
- **The power formula for the multiplier (0.1).** The one fact still missing here is j(γ, z)^{2k+1} = χ₋₄(d)^k (cz + d)^k j(γ, z).
