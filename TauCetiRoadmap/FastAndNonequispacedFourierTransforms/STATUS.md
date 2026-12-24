<!--tauceti-status:v1 {"roadmap":"FastAndNonequispacedFourierTransforms","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"the truncation and interpolation error ‖u − P(N)u‖ₗ + ‖u − I(N)u‖ₗ ≤ C Nˡ⁻ᵐ |u|ₘ in the periodic Sobolev norms (§5.3)","state":"partial"},{"id":"Layer 6","remaining":"the adjoint transform nfftAdjointApprox and its B-spline error bound (§6.4)","state":"partial"},{"id":"Layer 7","state":"done"}],"readme_sha":"83e862462707a0796725c82a52120f8610d5df33f31c0eeb36b2ea3e6ebbc935","roadmap":"FastAndNonequispacedFourierTransforms","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: FastAndNonequispacedFourierTransforms

This file documents the status of the FastAndNonequispacedFourierTransforms roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebraic side is done. That covers the Fourier matrix, all four index-map reductions, the radix-2 factorizations with their exact operation count, and Prony's method with its Hankel and pencil theory. The analytic side is done except for two targets. These are the truncation and interpolation error in the periodic Sobolev norms (§5.3) and the adjoint nonequispaced transform (§6.4).

### Named results

- **The radix-2 factorizations** — the Fourier matrix of length 2ᵗ is R T₁ B₁ ⋯ Tₜ Bₜ (Sande–Tukey), and also its transpose Bₜ Tₜ ⋯ B₁ T₁ R (Cooley–Tukey). Here R is the bit-reversal permutation, Bₙ the butterflies and Tₙ the twiddle diagonals ([`dftMatrix_eq_prod_sandeTukeyFactors_and_cooleyTukeyFactors`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/ZMod/RadixTwo.html#TauCeti.dftMatrix_eq_prod_sandeTukeyFactors_and_cooleyTukeyFactors)).
- **The cost of the radix-2 FFT** — for N = 2ᵗ with t ≥ 2, both factorizations use exactly (3/2)Nt − 5N + 8 real multiplications and (7/2)Nt − 5N + 8 real additions ([`factorizationCost_sandeTukey_and_cooleyTukey`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/ZMod/Cost.html#TauCeti.factorizationCost_sandeTukey_and_cooleyTukey)).
- **The index-map reductions** — the Cooley–Tukey splitting with twiddle factors ([`dftMatrix_submatrix_cooleyTukey`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/ZMod/CooleyTukey.html#TauCeti.dftMatrix_submatrix_cooleyTukey)) is proved, and so are the Good–Thomas splitting for coprime factors, Rader's reduction of a prime length, and Bluestein's reduction of any length to a convolution.
- **The error bound of the B-spline window** — the nonequispaced approximation with the window M₂ₘ(n'x/2π) misses a trigonometric polynomial on the band −n ≤ k < n by at most 4(n/(n' − n))²ᵐ ‖f̂‖₁ at every point. The bound assumes only n < n', which is weaker than the roadmap's 2n ≤ n' ([`norm_sub_nfftApprox_bsplineWindow_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/WindowMethod/BSpline.html#TauCeti.norm_sub_nfftApprox_bsplineWindow_le)).
- **Prony's method** — for distinct nodes and nonzero weights, the Hankel matrix of the samples is invertible and yields the Prony polynomial ∏(X − zⱼ) ([`prony`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Prony.html#TauCeti.prony)). The eigenvalues of the square pencil are exactly the nodes.

### Notable definitions and infrastructure

- **The arithmetic cost model** — the cost of a factor list is the sum, over its factors, of the cost of each sparse matrix-vector product ([`factorizationCost`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/CostModel.html#List.factorizationCost)). In that product, multiplying by ±1 or ±i is free and a primitive eighth root of unity costs (2, 2). Any other factorization stated as a factor list can be counted the same way.
- **The centred cardinal B-spline** — defined as an iterated convolution of the indicator of [−1/2, 1/2) ([`centeredBSpline`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/Centered.html#TauCeti.centeredBSpline)). It has compact support, and its Fourier transform is sinc(πw)ⁿ⁺¹.
- **Periodization** — the sum of the translates f(x + rT) ([`periodize`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Periodization.html#TauCeti.periodize)). It satisfies the unfolding identity, and its Fourier coefficients are T⁻¹ 𝓕f(k/T), which turns window estimates into estimates on the line.

### Roadmap coverage

- **Done:** Layers 1, 2, 3, 4 and 7.
  - Layer 4 has the cost model (§4.1) and the radix-2 count (§4.2).
  - In Layer 3 the bit-reversal matrix is the permutation matrix of `bitReversalPerm` rather than a separate `bitReversalMatrix`.
- **Partial:**
  - Layer 5 has aliasing (§5.1) and trigonometric interpolation on the band (§5.2) ([`trigInterp_interpolates_and_unique`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Spectral/TrigInterpolation/Band.html#TauCeti.trigInterp_interpolates_and_unique)). From §5.3 it has the Sobolev seminorm and norm, the seminorm's physical-side form and the comparison with `TauCeti.CircleSobolev`, but not the truncation and interpolation error.
  - Layer 6 has the general window (§6.2), the centred B-spline (§6.1), and the B-spline window's coefficients, error bound and locality (§6.3). The adjoint (§6.4) is missing.
  - The roadmap's bundled §6.1 and §6.3 statements exist as separate lemmas under other names.

## The frontier

- **Truncation and interpolation error (§5.3)** — the bound ‖u − P(N)u‖ₗ + ‖u − I(N)u‖ₗ ≤ C Nˡ⁻ᵐ |u|ₘ, which also needs the truncation `fourierTrunc`; neither is in the tree. Two ingredients are in place: the [aliasing of the interpolation coefficients](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Spectral/TrigInterpolation/Band.html#TauCeti.hasSum_trigInterpCoeff) and the Sobolev norms. A separate L² error bound exists for a differently normalized symmetric interpolant ([`exists_trigInterpolant_error_le`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Spectral/TrigInterpolation/Error.html#TauCeti.exists_trigInterpolant_error_le)). It may help, but it is not this target.
- **The adjoint transform (§6.4)** — define `nfftAdjointApprox` and prove the B-spline error bound for the transposed sums. Neither is in the tree. The [bound on the aliasing ratios of the window](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/WindowMethod/BSpline.html#TauCeti.tsum_norm_fourierCoeffOn_periodize_bsplineWindow_div_le) that it needs is already proved.
- **The `Suggested.lean` forms for Layer 6** — `centredBSpline_nonneg_support_fourier`, `periodicCoeff_periodize_bsplineWindow` and `card_bsplineWindow_ne_zero_le` are each proved in content, but only as separate lemmas under other names. What remains is bookkeeping.
