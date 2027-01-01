<!--tauceti-status:v1 {"roadmap":"FastAndNonequispacedFourierTransforms","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"bundled Suggested.lean forms of §6.1 and §6.3 exist only as separate lemmas under other names","state":"done"},{"id":"Layer 7","state":"done"}],"readme_sha":"83e862462707a0796725c82a52120f8610d5df33f31c0eeb36b2ea3e6ebbc935","roadmap":"FastAndNonequispacedFourierTransforms","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: FastAndNonequispacedFourierTransforms

This file documents the status of the FastAndNonequispacedFourierTransforms roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer's mathematics is now proved. The algebraic side has been done for some time: the Fourier matrix, the four index-map reductions, the radix-2 factorizations with their exact cost, and Prony's method. The analytic side now has all its targets too, with the Sobolev error of truncation and interpolation (§5.3) and the adjoint nonequispaced transform (§6.4). What remains is bookkeeping: three bundled `Suggested.lean` statements of Layer 6 exist only as separate lemmas under other names.

### Named results

- **The radix-2 factorizations and their cost** — the Fourier matrix of length 2ᵗ is R T₁ B₁ ⋯ Tₜ Bₜ (Sande–Tukey) and also its transpose (Cooley–Tukey) ([`dftMatrix_eq_prod_sandeTukeyFactors_and_cooleyTukeyFactors`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/ZMod/RadixTwo.html#TauCeti.dftMatrix_eq_prod_sandeTukeyFactors_and_cooleyTukeyFactors)). For t ≥ 2 both use exactly (3/2)Nt − 5N + 8 real multiplications and (7/2)Nt − 5N + 8 real additions ([`factorizationCost_sandeTukey_and_cooleyTukey`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/ZMod/Cost.html#TauCeti.factorizationCost_sandeTukey_and_cooleyTukey)).
- **The truncation and interpolation error** — for 1 ≤ m, l ≤ m and continuous u, ‖u − P(N)u‖ₗ + ‖u − I(N)u‖ₗ ≤ C Nˡ⁻ᵐ |u|ₘ in the periodic Sobolev norms ([`fourierSobolevNorm_trunc_add_interp_le`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Spectral/TrigInterpolation/SobolevError.html#TauCeti.fourierSobolevNorm_trunc_add_interp_le)).
- **The error bound of the B-spline window** — the nonequispaced approximation with the window M₂ₘ(n'x/2π) misses a trigonometric polynomial on the band by at most 4(n/(n' − n))²ᵐ ‖f̂‖₁, assuming only n < n' ([`norm_sub_nfftApprox_bsplineWindow_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/WindowMethod/BSpline.html#TauCeti.norm_sub_nfftApprox_bsplineWindow_le)). The adjoint sums h(k) = Σⱼ fⱼ exp(ikxⱼ) obey the same bound with Σⱼ |fⱼ| for |k| ≤ n ([`norm_sub_nfftAdjointApprox_bsplineWindow_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/WindowMethod/BSpline.html#TauCeti.norm_sub_nfftAdjointApprox_bsplineWindow_le)).
- **The index-map reductions** — the Cooley–Tukey splitting with twiddle factors ([`dftMatrix_submatrix_cooleyTukey`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/ZMod/CooleyTukey.html#TauCeti.dftMatrix_submatrix_cooleyTukey)) is proved. So are the Good–Thomas splitting for coprime factors, Rader's reduction of a prime length and Bluestein's reduction of any length to a convolution.
- **Prony's method** — for distinct nodes and nonzero weights, the Hankel matrix of the samples is invertible and yields the Prony polynomial ∏(X − zⱼ) ([`prony`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Prony.html#TauCeti.prony)). The eigenvalues of the square pencil are exactly the nodes.

### Notable definitions and infrastructure

- **The arithmetic cost model** — the cost of a factor list is the sum of the costs of its sparse matrix-vector products ([`factorizationCost`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/CostModel.html#List.factorizationCost)). Any factorization stated as a factor list can be counted with it.
- **Periodization** — the sum of the translates f(x + rT) ([`periodize`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Periodization.html#TauCeti.periodize)). Its Fourier coefficients are T⁻¹ 𝓕f(k/T), which turns estimates for windows on the line into estimates on the circle.
- **The adjoint window method** — the approximation of the transposed nonequispaced sums ([`nfftAdjointApprox`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/WindowMethod/Adjoint.html#TauCeti.nfftAdjointApprox)). It is proved to be [the transpose of the forward window method](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/WindowMethod/Adjoint.html#TauCeti.sum_mul_nfftApprox_eq_sum_mul_nfftAdjointApprox), and it has its own aliasing bound for a general window.

### Roadmap coverage

All seven layers are done in content.
- Layers 1–4 and 7 were already complete. The one divergence is that the bit-reversal matrix appears as the permutation matrix of `bitReversalPerm` rather than as a separate `bitReversalMatrix`.
- Layer 5 is now complete: aliasing, interpolation on the band, the Sobolev norms and their comparison with `TauCeti.CircleSobolev`, and the truncation and interpolation error.
- Layer 6 is complete with the adjoint.
  - The B-spline bounds for both the transform and its adjoint hold under n < n', which is weaker than the roadmap's 2n ≤ n'.
  - The roadmap's bundled §6.1 and §6.3 statements are proved only as separate lemmas, for example [nonnegativity](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/Centered.html#TauCeti.centeredBSpline_nonneg) and the [Fourier transform](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/Centered.html#TauCeti.fourier_centeredBSpline) of the B-spline, and [locality](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/WindowMethod/BSpline.html#TauCeti.card_filter_periodize_bsplineWindow_ne_zero_le).

## The frontier

- **The bundled `Suggested.lean` forms for Layer 6** — `centredBSpline_nonneg_support_fourier`, `periodicCoeff_periodize_bsplineWindow` and `card_bsplineWindow_ne_zero_le` are not in the tree under those names, though each conjunct is proved. What remains is to assemble them, which is bookkeeping and not mathematics.
- **`bitReversalMatrix` as a named definition** — the radix-2 factorizations use the permutation matrix of `bitReversalPerm`. If the roadmap's exact statement matters, the remaining step is a definitional alias.
- **Beyond the roadmap** — the README's own limits point further: the ESPRIT reduction for the rectangular pencil, where L + M < N, and the operation count O(n' log n' + mJ) of the nonequispaced transform, which the roadmap keeps in prose.
