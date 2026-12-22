<!--tauceti-status:v1 {"roadmap":"FastAndNonequispacedFourierTransforms","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70","ts":"2026-12-16T08:48:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"trigonometric interpolation (§5.2) and the periodic Sobolev truncation and interpolation errors (§5.3)","state":"partial"},{"id":"Layer 6","remaining":"the centred B-spline (§6.1), the B-spline window's coefficients, error bound and locality (§6.3), and the adjoint bound (§6.4)","state":"partial"},{"id":"Layer 7","state":"done"}],"readme_sha":"83e862462707a0796725c82a52120f8610d5df33f31c0eeb36b2ea3e6ebbc935","roadmap":"FastAndNonequispacedFourierTransforms","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70"}-->
# Status: FastAndNonequispacedFourierTransforms

This file documents the status of the FastAndNonequispacedFourierTransforms roadmap up until `b1f6289` (2026-12-16T08:48:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebraic side is done apart from operation counts. That covers the Fourier matrix, every index-map reduction, the radix-2 factorizations, and Prony's method with its Hankel and pencil theory. The analytic side is partial: aliasing and the general-window error of the nonequispaced transform are in, but interpolation, the Sobolev error, the B-spline window and the adjoint are not. Nothing has landed for the cost model of Layer 4.

### Named results

- **The radix-2 factorizations** — the Fourier matrix of length 2ᵗ is R T₁ B₁ ⋯ Tₜ Bₜ (Sande–Tukey), and also its transpose Bₜ Tₜ ⋯ B₁ T₁ R (Cooley–Tukey). Here R is the bit-reversal permutation, Bₙ the butterflies and Tₙ the twiddle diagonals ([`dftMatrix_eq_prod_sandeTukeyFactors_and_cooleyTukeyFactors`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/ZMod/RadixTwo.html#TauCeti.dftMatrix_eq_prod_sandeTukeyFactors_and_cooleyTukeyFactors)).
- **The index-map reductions** — four reductions are proved:
  - the Cooley–Tukey splitting of a composite length with twiddle factors ([`dftMatrix_submatrix_cooleyTukey`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/ZMod/CooleyTukey.html#TauCeti.dftMatrix_submatrix_cooleyTukey));
  - the Good–Thomas splitting F(N₁N₂) = F(N₁) ⊗ F(N₂) for coprime factors, without twiddle factors ([`dftMatrix_submatrix_goodThomas`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/ZMod/GoodThomas.html#TauCeti.dftMatrix_submatrix_goodThomas));
  - Rader's reduction of a prime length to a cyclic convolution ([`Units.dft_rader`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/ZMod/Rader.html#Units.dft_rader));
  - Bluestein's reduction of any length N to a convolution of any length M with 2N ≤ M + 2 ([`dft_eq_chirp_mul_addRingConvolution`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/ZMod/Bluestein.html#TauCeti.dft_eq_chirp_mul_addRingConvolution)).
- **The aliasing formula** — take f continuous with absolutely summable coefficients. The trapezoidal value of its k-th coefficient is the sum of the aliases c(k + lN), and its error is bounded by the other aliases ([`hasSum_sampleDFT_and_norm_sub_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Aliasing.html#TauCeti.hasSum_sampleDFT_and_norm_sub_le)).
- **The error of the window method** — take a periodic window with summable coefficients that do not vanish on the band, and n' ≥ 1 grid points. The window approximation of a trigonometric polynomial then errs by at most Σₖ |f̂ₖ| Σ_{r≠0} |c(w, k + rn')| / |cₖ(w)| ([`norm_sub_nfftApprox_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/WindowMethod.html#TauCeti.norm_sub_nfftApprox_le)).
- **Prony's method** — for distinct nodes and nonzero weights, the Hankel matrix of the samples is invertible and yields the Prony polynomial ∏(X − zⱼ) ([`prony`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Prony.html#TauCeti.prony)). With as many columns as nodes, the eigenvalues of the sample pencil are exactly the nodes ([`exists_pronyHankel_eigenvector_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Prony/Pencil.html#TauCeti.exists_pronyHankel_eigenvector_iff)).

### Notable definitions and infrastructure

- **The radix-2 factor lists** — the Sande–Tukey and Cooley–Tukey algorithms are explicit lists of sparse matrices ([`sandeTukeyFactors`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/ZMod/RadixTwo.html#TauCeti.sandeTukeyFactors)). A cost function on factor lists can therefore be evaluated on them directly, as Layer 4 requires.
- **The window approximation** — the grid coefficients and the sum of grid translates of the window ([`nfftApprox`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/WindowMethod.html#TauCeti.nfftApprox)), on the frequency band −n ≤ k < n ([`band`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BandTrigPoly.html#TauCeti.band)). The B-spline estimates of §6.3 and the band of §5.2 will use these.
- **Fourier series on an interval** — a continuous function with absolutely summable coefficients equals its Fourier series at every point ([`hasSum_fourier_smul_fourierCoeffOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/FourierCoeffOn.html#TauCeti.hasSum_fourier_smul_fourierCoeffOn)). It now also has a form for periodic functions on all of ℝ. Both aliasing results rest on it.

### Roadmap coverage

- **Done:** Layers 1, 2, 3 and 7.
  - Layer 2 has all four reductions.
  - Layer 3 has bit reversal (§3.1) and both radix-2 factorizations (§3.2). The bit-reversal matrix is the permutation matrix of `bitReversalPerm` rather than a separate `bitReversalMatrix`.
- **Partial:**
  - Layer 5 has aliasing and the band-limited case (§5.1), but neither trigonometric interpolation (§5.2) nor the Sobolev error (§5.3).
  - Layer 6 has the general-window error (§6.2), but not the centred B-spline (§6.1), the B-spline window (§6.3) or the adjoint (§6.4). The B-splines on general knots already in Tau Ceti are the different object the README excludes.
- **Untouched:** Layer 4.

## The frontier

- **The cost of the radix-2 FFT (Layer 4)** — define the cost model (`constMulCost`, `mulVecCost`, `factorizationCost`) and prove the exact counts (3/2)Nt − 5N + 8 multiplications and (7/2)Nt − 5N + 8 additions for t ≥ 2. The factor lists it counts are now in place.
- **Trigonometric interpolation (§5.2)** — existence and uniqueness of the interpolant on the band −N ≤ k < N at the 2N nodes πj/N. The band and its trigonometric polynomials already exist.
- **The centred B-spline and its window (§§6.1, 6.3)** — this needs:
  - the B-spline Mₙ₊₁ as an iterated convolution, with Fourier transform sinc(ω/2)ⁿ⁺¹; this in turn needs the Fourier integral of a convolution on ℝ;
  - the coefficients of the periodized window;
  - the bound 4(n/(n' − n))²ᵐ ‖f̂‖₁ from §6.2;
  - locality, with at most 2m + 1 nonzero terms.
- **Truncation and interpolation error (§5.3)** — the periodic Sobolev norms, their comparison with `TauCeti.CircleSobolev`, and the rate Nˡ⁻ᵐ. This follows §5.2.
- **The adjoint transform (§6.4)** — the same error bound for the transposed sums. It follows the B-spline estimate.
