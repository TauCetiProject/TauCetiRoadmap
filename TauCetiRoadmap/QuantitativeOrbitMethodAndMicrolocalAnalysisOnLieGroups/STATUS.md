<!--tauceti-status:v1 {"roadmap":"QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups","to_sha":"c7483bbfab1e53caab482e0efec3939a7ed90ee5","ts":"2026-12-26T12:17:55Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.1 exponential density j; §0.2 Nelson operator and Sobolev completions; §0.3 Ψ^m; §0.6 operator algebra","state":"partial"},{"id":"Layer 1","remaining":"continuity of ⋆ (§1.1); BCH coefficients C_j (§1.2); §1.3 and §§1.5–1.12","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"ggpBlock, Zariski-closed matrix sets, orthogonal Lemma 14.8 and the §5.2 stability theorem (needs Hilbert–Mumford); §5.1, §§5.3–5.11","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"846dbee35646fa104a73e886f605fb3dbdaaf72d31ff0d00025b9a414eb6f82a","roadmap":"QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups","to_sha":"c7483bbfab1e53caab482e0efec3939a7ed90ee5"}-->
# Status: QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups

This file documents the status of the QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups roadmap up until `c7483bb` (2026-12-26T12:17:55Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 has the quantization map, the symbol classes and the imaginary-dual Fourier transform, but not the exponential density, the Sobolev scales or the operator classes. Layer 1 has the cutoff star product with its composition law (§1.1, all but continuity) and the complete Planck localization (§1.4). Layer 5 has the matrix lemmas behind the stability criterion. Layers 2–4 and 6–9 have not begun.

### Named results

- **The composition law for quantizations**: for cutoffs supported in a fixed neighbourhood of 0 and Schwartz symbols a, b, Op(a, χ)Op(b, χ) is the quantization of the star product a ⋆ b (NV Lemma 2.1). See [`TauCeti.exists_mem_nhds_quantize_quantize_eq_quantize_starProduct`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/Integrated/Lie/Quantization/StarProduct.html#TauCeti.exists_mem_nhds_quantize_quantize_eq_quantize_starProduct). The [rescaled form](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/Integrated/Lie/Quantization/StarProduct.html#TauCeti.exists_mem_nhds_quantize_quantize_eq_quantize_rescaledStarProduct) also holds, for Op_h and ⋆_h.
- **The Planck decomposition**: a semiclassical symbol of order m splits as a locally finite sum Σ_p ⟨ω_p⟩^m a_p with pieces uniformly bounded in S^0_δ (NV Lemmas 7.10–7.12). Each rescaled piece has kernel e(−⟨ω_p/h, x⟩) Aⁿ 𝓕φ_p(Ax), whose moments are of order A^(−r). See [`TauCeti.hasSum_planckPiece`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/ContDiff/SymbolClass/PlanckLocalization/Basic.html#TauCeti.hasSum_planckPiece) and [`TauCeti.fourier_planckPiece_comp_smul`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/ContDiff/SymbolClass/PlanckLocalization/Kernel.html#TauCeti.fourier_planckPiece_comp_smul).
- **The L¹ bound for quantization**: on a unitary representation, ‖Op(b, χ) v‖ is at most the L¹ norm of χ times the Fourier transform of b, times ‖v‖ (NV Lemma 8.8). See [`ContRepresentation.norm_quantize_le`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/Integrated/Lie/Quantization/Basic.html#ContRepresentation.norm_quantize_le).
- **Common eigenvalues for orthogonal GGP pairs**: a skew-symmetric matrix and its leading block have spectral polynomials with a common root exactly when the matrix has an isotropic eigenvector vanishing on the last coordinate (NV Lemma 14.4). See [`Matrix.isRoot_ggpSpectralPolynomial_and_isRoot_ggpSpectralPolynomial_toBlocks₁₁_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Charpoly/Bordered/Orthogonal.html#Matrix.isRoot_ggpSpectralPolynomial_and_isRoot_ggpSpectralPolynomial_toBlocks₁₁_iff).
- **The cyclicity criterion, unitary case**: a bordered matrix and its leading block have coprime characteristic polynomials exactly when the bordered system is observable and controllable (NV Lemma 14.8). See [`Matrix.isCoprime_charpoly_toBlocks₁₁_iff_isObservable_and_isControllable`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Charpoly/Bordered/Basic.html#Matrix.isCoprime_charpoly_toBlocks₁₁_iff_isObservable_and_isControllable).

### Notable definitions and infrastructure

- **The quantization map** [`ContRepresentation.quantize`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/Integrated/Lie/Quantization/Basic.html#ContRepresentation.quantize) integrates (χ · 𝓕 b)(x) π(exp x) over the Lie algebra. Every later layer estimates this object.
- **The local group law and the cutoff star product.** The local group law [`TauCeti.mulInvariantLocalMul`](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/Exponential/BCH/ModelSpace.html#TauCeti.mulInvariantLocalMul) is x ∗ y = log(exp x · exp y) in exponential coordinates. The cutoff star product [`TauCeti.starProduct`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/Integrated/Lie/Quantization/StarProduct.html#TauCeti.starProduct) is the Fourier integral built on it. Together they are the input to the BCH expansion of §1.2 and the remainder estimates of §§1.3–1.5.
- **The imaginary dual and its Fourier transform**: [`TauCeti.ImaginaryDual.fourierCLE`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Archimedean/ImaginaryDual.html#TauCeti.ImaginaryDual.fourierCLE) fixes the roadmap's positive-sign Fourier normalization on Schwartz functions.

### Roadmap coverage

**Layer 0 is partial.** §0.4 and §0.5 are complete. §0.1 is complete except for the exponential density j(x) = |det((1 − e^(−ad x))/ad x)| and its evenness, for which the index has no declaration. §0.2, §0.3 and §0.6 have not started, and the symbol classes are not yet connected to `quantize`.

**Layer 1 is partial.** §1.4 is complete, including the kernel formula, the moment bounds and the polynomial count of centres. §1.1 has the star product and the rescaled star product, both composition laws, the zero checks and the abelian case. It lacks continuity of ⋆ as a bilinear map on Schwartz symbols. §1.2, §1.3 and §§1.5–1.12 have not landed.

**Layer 5 is partial.** It has the GGP spectral polynomial, Lemma 14.4 in both cases and Lemma 14.8 in the unitary case. The index has no `ggpBlock`, no Zariski-closed matrix sets, no stability theorem, and nothing for §5.1 or §§5.3–5.11.

**Layers 2–4 and 6–9 are untouched.**

## The frontier

- **The BCH coefficients (§1.2)**: the bidifferential operators C_j, with C_0(a, b) = ab, C_1 equal to half the Lie–Poisson bracket, and the symbol-class mapping bounds. The local BCH germ [`TauCeti.lieLocalBCH`](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/Exponential/BCH/Basic.html#TauCeti.lieLocalBCH) and the new local group law are available. Continuity of ⋆, the remaining item of §1.1, belongs with this work.
- **The exponential density (§0.1)**: j as a function near 0, with j(0) = 1 and evenness for unimodular groups. It needs only the derivative of exp from LieGroups Layer 1.
- **Localized star-product remainders (§§1.3, 1.5)**: §1.4 now supplies everything §1.5 needs from the Planck side. General nonstationary-phase estimates [exist in the tree](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/NonstationaryPhase/Basic.html#TauCeti.exists_one_add_norm_pow_mul_norm_integral_fourierChar_le), but it is unclear whether they meet the hypotheses of §1.3(i). The BCH Taylor remainder (ii) and the subalgebra estimate (iii) are absent, and both depend on §1.2.
- **Representation Sobolev scales and commutator classes (§§0.2–0.3)**: the [Sobolev seminorms](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/LieSmoothVector/Seminorm.html#ContRepresentation.sobolevSeminorm) exist, but the Nelson operator, the completions π^s, the negative spaces and Ψ^m do not. They need NoncompactQuantumSymmetry M0 and the powers of Δ from UnboundedOperators UO-A01.
- **The disjoint-spectrum stability theorem (§5.2)**: this still needs `ggpBlock`, Zariski-closed matrix sets and the orthogonal cyclicity criterion. It is blocked on the linear Hilbert–Mumford criterion (§5.11).
