<!--tauceti-status:v1 {"roadmap":"FastAndNonequispacedFourierTransforms","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1","ts":"2026-12-10T22:04:01Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the Good–Thomas prime-factor splitting (§2.2)","state":"partial"},{"id":"Layer 3","remaining":"the bit-reversal, butterfly and twiddle matrices and the Sande–Tukey and Cooley–Tukey radix-2 factorizations (§3.2)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"trigonometric interpolation (§5.2) and the periodic Sobolev truncation and interpolation errors (§5.3)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"done"}],"readme_sha":"83e862462707a0796725c82a52120f8610d5df33f31c0eeb36b2ea3e6ebbc935","roadmap":"FastAndNonequispacedFourierTransforms","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1"}-->
# Status: FastAndNonequispacedFourierTransforms

This file documents the status of the FastAndNonequispacedFourierTransforms roadmap up until `fd6b18a` (2026-12-10T22:04:01Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two layers are done: Layer 1 on the Fourier matrix and Layer 7 on exponential sums. Layer 2's index maps lack only the prime-factor splitting. Layer 3 has bit reversal but not the radix-2 factorizations, and Layer 5 has aliasing but not interpolation. Nothing has landed for the cost model or the nonequispaced window method.

### Named results

- **The Cooley–Tukey splitting** — with rows and columns reindexed by the output map N₂k₁ + k₂ and the input map j₁ + N₁j₂, the Fourier matrix of length N₁N₂ is (Id ⊗ F(N₁)) D (F(N₂) ⊗ Id), where D is the diagonal of twiddle factors ([`dftMatrix_submatrix_cooleyTukey`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/ZMod/CooleyTukey.html#TauCeti.dftMatrix_submatrix_cooleyTukey)).
- **Reductions to cyclic convolution** — Rader's reduction turns a transform of prime length p at the frequencies gᵛ into a convolution of length p − 1, for g a generator of the units ([`Units.dft_rader`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/ZMod/Rader.html#Units.dft_rader)). Bluestein's reduction handles any length N with a convolution of any length M, provided 2N ≤ M + 2 ([`dft_eq_chirp_mul_addRingConvolution`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/ZMod/Bluestein.html#TauCeti.dft_eq_chirp_mul_addRingConvolution)).
- **Prony's method** — take distinct nodes and nonzero weights in an integral domain. The Hankel matrix of the samples then factors as V diag(c) Vᵀ and is invertible, and its linear system has a unique solution, which gives the Prony polynomial ∏(X − zⱼ) ([`prony`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Prony.html#TauCeti.prony)). Exponential sums are therefore determined up to relabelling by their first 2M samples ([`exists_perm_eq_of_expSum_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Prony.html#TauCeti.exists_perm_eq_of_expSum_eq)).
- **The Hankel rank and the matrix pencil** — a rectangular Hankel matrix of samples on M distinct nodes has rank M once both dimensions are at least M and the shifted weights are nonzero ([`rank_trajectoryHankel`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Hankel.html#TauCeti.rank_trajectoryHankel)). With as many columns as nodes, the eigenvalues of the sample pencil are exactly the nodes ([`exists_pronyHankel_eigenvector_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Prony/Pencil.html#TauCeti.exists_pronyHankel_eigenvector_iff)).
- **The aliasing formula** — for f continuous with absolutely summable coefficients, the trapezoidal value of the k-th coefficient is the sum of the aliases c(k + lN), and its error is bounded by the other aliases, for every k ([`hasSum_sampleDFT_and_norm_sub_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Aliasing.html#TauCeti.hasSum_sampleDFT_and_norm_sub_le)).

### Notable definitions and infrastructure

- **Bit reversal** — the reversal of t binary digits, as a self-inverse permutation of the indices of a transform of length 2ᵗ ([`bitReversalPerm`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/ZMod/BitReversal.html#TauCeti.bitReversalPerm)). Its permutation matrix splits as a Kronecker product of two shorter reversals across a block boundary ([`bitReversalPerm_permMatrix_submatrix`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/ZMod/BitReversal.html#TauCeti.bitReversalPerm_permMatrix_submatrix)), so it can be fed through an induction on t with the Cooley–Tukey splitting.
- **Characters as circulant eigenvectors** — the k-th column of Fᴴ is an eigenvector of every circulant, and its eigenvalue is the k-th coefficient of the transform of the first column ([`hasEigenvector_circulant`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/ZMod/Matrix.html#TauCeti.hasEigenvector_circulant)). With unitarity ([`dftMatrix_unitary`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/ZMod/Matrix.html#TauCeti.dftMatrix_unitary)), it completes the matrix algebra of Layer 1.
- **Fourier series on an interval** — a continuous function on [a, b] with absolutely summable coefficients equals its Fourier series at every point, endpoints included ([`hasSum_fourier_smul_fourierCoeffOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/FourierCoeffOn.html#TauCeti.hasSum_fourier_smul_fourierCoeffOn)). Aliasing rests on it, and so will the window-method error of §6.2.

### Roadmap coverage

Layers 1 and 7 are done. Layer 1 has unitarity, the product formula, the shift relation and the circulant results. Layer 7 has Prony, uniqueness, the Hankel ranks, the companion relation and the square pencil, the pencil results stated for a shifted sample matrix rather than under the README's names. Layer 2 has the Cooley–Tukey, Rader and Bluestein reductions; Good–Thomas (§2.2) is missing. Layer 3 has the content of §3.1 under the names `Nat.bitReverse_lt` and `Nat.bitReverse_bitReverse`, but none of the §3.2 factor matrices or factorizations. Layer 5 has §5.1 only. Layers 4 and 6 are untouched.

## The frontier

- **The radix-2 factorizations (§3.2)** — define the bit-reversal, butterfly and twiddle matrices and prove the Sande–Tukey and Cooley–Tukey products. The splitting of §2.1 at N₂ = 2 and the Kronecker splitting of bit reversal are both in place for the induction on t.
- **Good–Thomas (§2.2)** — the prime-factor splitting for coprime N₁, N₂ without twiddle factors, with the Chinese remainder theorem on the output.
- **Trigonometric interpolation (§5.2)** — existence and uniqueness of the interpolant on the band −N ≤ k < N. After it come the truncation and interpolation errors in the Sobolev norms (§5.3), which also use aliasing.
- **The cost of the radix-2 FFT (Layer 4)** — the cost model and the exact counts (3/2)Nt − 5N + 8 and (7/2)Nt − 5N + 8. This waits on the explicit factor lists of §3.2.
- **The window method (Layer 6)** — nothing has landed. The general-window error of §6.2 needs only the aliasing machinery, while the B-spline of §6.1 needs the Fourier integral of a convolution on ℝ.
