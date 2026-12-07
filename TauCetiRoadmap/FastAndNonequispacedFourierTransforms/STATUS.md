<!--tauceti-status:v1 {"roadmap":"FastAndNonequispacedFourierTransforms","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.3: circulants as polynomials in the shift and the characters as eigenvectors of circulants","state":"partial"},{"id":"Layer 2","remaining":"Cooley–Tukey (§2.1), Good–Thomas (§2.2) and Rader (§2.3) reductions","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"trigonometric interpolation (§5.2) and the periodic Sobolev truncation and interpolation errors (§5.3)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"§7.2: Hankel ranks, the companion relation and the matrix pencil","state":"partial"}],"readme_sha":"83e862462707a0796725c82a52120f8610d5df33f31c0eeb36b2ea3e6ebbc935","roadmap":"FastAndNonequispacedFourierTransforms","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: FastAndNonequispacedFourierTransforms

This file documents the status of the FastAndNonequispacedFourierTransforms roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Four layers have begun and none is finished. The Fourier matrix has its unitarity, product formula and shift relation. Bluestein's reduction is the only fast factorization so far. Aliasing is proved on the analytic side, and Prony's method with parameter uniqueness at the exponential-sum end. Nothing has landed for the radix-2 algorithms, their cost, or the nonequispaced window method.

### Named results

- **Prony's method** — for distinct nodes and nonzero weights in an integral domain, the Hankel matrix of the samples factors as V diag(c) Vᵀ and is invertible, its linear system has exactly one solution, every solution gives the Prony polynomial ∏(X − zⱼ), and the weights solve the Vandermonde system ([`prony`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Prony.html#TauCeti.prony)).
- **Uniqueness of exponential sums** — a sum of M exponentials with distinct exponents in the strip of imaginary part [−π, π) and nonzero coefficients is determined up to relabelling by its values at 0, 1, …, 2M − 1 ([`exists_perm_eq_of_expSum_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Prony.html#TauCeti.exists_perm_eq_of_expSum_eq)). A version for nodes in any integral domain is also proved ([`exists_perm_eq_of_sum_mul_pow_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Prony.html#TauCeti.exists_perm_eq_of_sum_mul_pow_eq)).
- **The aliasing formula** — for f continuous on [0, 2π] with absolutely summable coefficients, the trapezoidal value of the k-th coefficient is the sum of the aliases c(k + lN), and its error is at most the sum of the other aliases, for every k ([`hasSum_sampleDFT_and_norm_sub_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Aliasing.html#TauCeti.hasSum_sampleDFT_and_norm_sub_le)). The band-limited corollary is also proved ([`sampleDFT_eq_of_band`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Aliasing.html#TauCeti.sampleDFT_eq_of_band)).
- **Bluestein's reduction** — the length-N transform is the chirp times a cyclic convolution of any length M with 2N ≤ M + 2, so any length reduces to a convenient one ([`dft_eq_chirp_mul_addRingConvolution`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/ZMod/Bluestein.html#TauCeti.dft_eq_chirp_mul_addRingConvolution)). It goes through the chirp identity ([`dft_eq_chirp_mul_sum`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/ZMod/Bluestein.html#TauCeti.dft_eq_chirp_mul_sum)).
- **Unitarity of the Fourier matrix** — F is symmetric, FᴴF = FFᴴ = N·1, F⁻¹ = N⁻¹Fᴴ, and F/√N is unitary ([`dftMatrix_unitary`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/ZMod/Matrix.html#TauCeti.dftMatrix_unitary)).

### Notable definitions and infrastructure

- **Fourier series on an interval** — a function that is continuous on [a, b], takes values in a complete space and has absolutely summable coefficients equals its Fourier series at every point, endpoints included ([`hasSum_fourier_smul_fourierCoeffOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/FourierCoeffOn.html#TauCeti.hasSum_fourier_smul_fourierCoeffOn)). Aliasing needs this, and so will the window-method error of §6.2.
- **The trapezoidal value** — the sampled coefficient N⁻¹ Σ f(2πj/N) wʲᵏ, written through `ZMod.dft` ([`sampleDFT`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Aliasing.html#TauCeti.sampleDFT)). It is the object that the interpolation and Sobolev-error results of Layer 5 will reuse.
- **Circulants as convolutions** — over a finite additive group, multiplying by a circulant matrix is convolution with its first column ([`Matrix.circulant_mulVec_eq_addRingConvolution`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/InfiniteSum/DiscreteConvolution.html#Matrix.circulant_mulVec_eq_addRingConvolution)). This connects the matrix view and the convolution view, and §1.3 needs both.

### Roadmap coverage

Layer 1 has §§1.1–1.2 done (unitarity, product formula, shift relation). §1.3 is still open: circulants as polynomials in the shift and the characters as eigenvectors. In Layer 2, §2.4 (Bluestein) is done, and the Cooley–Tukey, Good–Thomas and Rader reductions are not. Layer 5 has §5.1 (aliasing and band-limited data) done, while trigonometric interpolation (§5.2) and the Sobolev error estimates (§5.3) remain. Layer 7 has §7.1 (Prony and uniqueness) done, and the Hankel ranks and matrix pencil of §7.2 remain. Layers 3, 4 and 6 (radix 2, the cost model, and the nonequispaced window method) are untouched.

## The frontier

- **Circulant eigenvectors (§1.3)** — `circulant_eq_sum_smul_shift_pow` and `hasEigenvector_circulant` remain. Unitarity, the shift relation and the circulant–convolution bridge are all in place, so this is the closest target.
- **Cooley–Tukey splitting (§2.1)** — the reindexed Kronecker factorization of F(N₁N₂) with twiddle factors is not yet proved. It gates the whole radix-2 chain of Layers 3 and 4. Good–Thomas (§2.2) and Rader (§2.3) are independent targets in the same layer.
- **Trigonometric interpolation (§5.2)** — existence and uniqueness of the interpolant on the band −N ≤ k < N. Inversion of the Fourier matrix from §1.1 is now available as the route. After it comes the truncation and interpolation error of §5.3, which also uses the aliasing formula.
- **Hankel ranks and the matrix pencil (§7.2)** — the rank of the trajectory Hankel matrices, the companion relation, and the square-pencil determinant remain. The Vandermonde factorization inside Prony's method is the natural starting point.
- **The B-spline window (Layers 6.1–6.3)** — nothing has landed. The general-window error of §6.2 needs only the aliasing machinery that is now in place, while §6.1 needs the Fourier integral of a convolution on ℝ.
