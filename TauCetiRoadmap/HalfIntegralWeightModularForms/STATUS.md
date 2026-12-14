<!--tauceti-status:v1 {"roadmap":"HalfIntegralWeightModularForms","to_sha":"73bedd1e65d124ebe1d7c604c8c39b36bbcce7d1","ts":"2026-12-12T21:15:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"cusp expansions at other cusps, Petersson product and Eisenstein complement, Cohen's level-4 basis, the j^{2k+1} formula and W4-law of 0.1","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"6c0b50f3f3e2467380c3d7a1e79d3871c7e7af2a687b7d40cff4f68447a06374","roadmap":"HalfIntegralWeightModularForms","to_sha":"73bedd1e65d124ebe1d7c604c8c39b36bbcce7d1"}-->
# Status: HalfIntegralWeightModularForms

This file documents the status of the HalfIntegralWeightModularForms roadmap up until `73bedd1` (2026-12-12T21:15:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is mostly built. The carrier, its linear and product structure, finite-dimensionality, the q-expansion at ∞, the diamond operators with the nebentypus decomposition, and cusp forms with Hecke's decay bound are all in place. Still missing from Layer 0 are the expansions at other cusps, the Petersson product with its Eisenstein complement, and Cohen's level-4 basis. Nothing from Layers 1–7 has landed.

### Named results

- **The character decomposition** — for 4 ∣ N, the forms of weight k + 1/2 on Γ₁(N) are the internal direct sum of the nebentypus spaces M_{k+1/2}(N, χ), taken over the Dirichlet characters modulo N; the space for odd χ is zero ([`HalfIntegralForm.isInternal_charSpace`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/HalfIntegral/DiamondOperators.html#TauCeti.HalfIntegralForm.isInternal_charSpace)).
- **The nebentypus law** — a form lies in M_{k+1/2}(N, χ) exactly when f(γz) = χ(d) j(γ, z)^{2k+1} f(z) for every γ ∈ Γ₀(N), so the eigenspace definition agrees with the classical one ([`HalfIntegralForm.mem_charSpace_iff_nebentypus`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/HalfIntegral/DiamondOperators.html#TauCeti.HalfIntegralForm.mem_charSpace_iff_nebentypus)).
- **Hecke's trivial bound for cusp forms** — on a finite-index group containing T, the coefficients of a cusp form of weight k + 1/2 satisfy a(n) = O(n^{k/2+1/4}). This follows from the decay bound |f(z)| ≤ C Im(z)^{−(2k+1)/4} ([`HalfIntegralForm.IsCuspForm.coeff_isBigO`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/HalfIntegral/CuspForm.html#TauCeti.HalfIntegralForm.IsCuspForm.coeff_isBigO)).
- **Finite-dimensionality** — for a finite-index Γ, the forms of weight k + 1/2 make up a finite-dimensional space, because multiplication by θ embeds them into integral-weight forms ([`HalfIntegralForm.finiteDimensional`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/HalfIntegral/Product.html#TauCeti.HalfIntegralForm.finiteDimensional)).
- **The nebentypus of a product** — multiplying f ∈ M_{k+1/2}(N, χ) by an integral-weight form g ∈ M_l(Γ₁(N), ξ) gives a form in M_{k+l+1/2}(N, χξχ₋₄^l). The same twist applies to cusp forms ([`HalfIntegralForm.mulModularForm_mem_charSpace`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/HalfIntegral/MulModularForm.html#TauCeti.HalfIntegralForm.mulModularForm_mem_charSpace)).

### Notable definitions and infrastructure

- [`HalfIntegralForm`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/HalfIntegral/Basic.html#TauCeti.HalfIntegralForm) is the roadmap's single carrier. Its transformation law has θ^{2k+1} multiplied out and its cusp condition is branch-free, and every later layer works with this type.
- [`HalfIntegralForm.charSpace`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/HalfIntegral/DiamondOperators.html#TauCeti.HalfIntegralForm.charSpace) makes the LMFDB's M_{k+1/2}(N, χ) a submodule: it is the joint eigenspace of the [diamond operators](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/HalfIntegral/DiamondOperators.html#TauCeti.HalfIntegralForm.diamondOp), not a second bundled type. The Hecke operators of Layer 1 are meant to be stated on these spaces.
- [`HalfIntegralForm.cuspCharSpace`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/HalfIntegral/Nebentypus.html#TauCeti.HalfIntegralForm.cuspCharSpace) is S_{k+1/2}(N, χ). Multiplication by θ maps it into Tau Ceti's integral-weight cusp forms with character χχ₋₄^{k+1}, which is the bridge for the dimension count of 0.6.

### Roadmap coverage

**Layer 0 is partial.** 0.2 and 0.4 are done.

- **0.1 is mostly done.** The multiplier file has [the cocycle law](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/JacobiTheta/Multiplier.html#TauCeti.thetaAutomorphy_mul), j(T, z) = 1, [j(−γ, z) = j(γ, z)](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/JacobiTheta/Multiplier.html#TauCeti.thetaAutomorphy_neg) (hence j(−I, z) = 1) and [the square law](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/JacobiTheta/Multiplier.html#TauCeti.thetaAutomorphy_sq_of_mem_Gamma0). A search of the index found neither the closed formula for j^{2k+1} nor the W₄-law θ(−1/(4z)) = (−2iz)^{1/2} θ(z).
- **0.3 is done except for** the expansions at cusps other than ∞ and their equivalence with Shimura's no-negative-exponent condition.
- **In 0.5,** cusp forms are in place: their submodules, stability under diamond operators and products, vanishing constant term, the fact that θ^{2k+1} is not one, the decay bound and the trivial coefficient bound. Missing are the Petersson product, the Eisenstein complement, and the identification with GeometryOfNumbersAndQuadraticArithmetic's `HalfIntegralCuspForm`, which does not appear in the index.
- **0.6 is untouched.**

**Layers 1 through 7 are untouched.** The index has no Hecke operators T(p²), Shimura lift, odd-rank theta modularity, real-weight multiplier systems, unary theta series, plus space or Jacobi forms of this roadmap.

## The frontier

- **Hecke operators T(p²) (1.1).** Their prerequisite, the nebentypus spaces of 0.4, is now available, so Shimura's operators can be defined on M_{k+1/2}(N, χ) and shown to preserve S_{k+1/2}(N, χ).
- **The Petersson product and Eisenstein complement (0.5).** The decay bound gives convergence. What remains is the integral over Γ₀(N)\ℍ, its positive-definiteness, and the splitting M = S ⊕ E with dim E at most the number of cusps.
- **Cohen's basis at level 4 (0.6).** This means dim M_{k+1/2}(Γ₀(4)) = ⌊k/2⌋ + 1 and the cusp-form dimensions. It needs the dimension of M_{k+1}(Γ₀(4), χ₋₄^{k+1}) (or the valence formula) and the order of θ at the cusp 1/2, which in turn needs the W₄-law of 0.1.
- **Expansions at the other cusps (0.3).** Write f(Az)(cz + d)^{−(2k+1)/2} as a series with its cusp width and multiplier phase, and prove that boundedness is equivalent to the absence of negative exponents. This also gives the Fourier criterion for cusp forms in 0.5.
- **The remaining multiplier facts (0.1).** These are the formula j(γ, z)^{2k+1} = χ₋₄(d)^k (cz + d)^k j(γ, z) and the W₄-law in θ-form.
