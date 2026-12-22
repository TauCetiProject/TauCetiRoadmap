<!--tauceti-status:v1 {"roadmap":"KernelsAndSpectralMethods","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"5.1 eigenvector realization and uniqueness up to orthogonal matrices; 5.3 graph geodesics; 5.4 support estimation","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"7.3: empirical mean embedding bounds (C/n mean-square bound and sub-Gaussian tail)","state":"partial"},{"id":"Layer 8","remaining":"IsCharacteristic and the Fourier criterion of 8.1; the scale-mixture theorem of 8.2","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","remaining":"E mmdU = MMD² and the centred kernel (10.1), energy-distance separation (10.3), limit laws 10.2, HSIC/dCov 10.4, permutation tests 10.5","state":"partial"},{"id":"Layer 11","remaining":"covariance identity of 11.3, Stein discrepancies 11.1-11.2, random Fourier features 11.4","state":"partial"}],"readme_sha":"78412d06b875704eb1b51e27511a5a408fbac12fb04fbcd23db996460f5c5e5c","roadmap":"KernelsAndSpectralMethods","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: KernelsAndSpectralMethods

This file documents the status of the KernelsAndSpectralMethods roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The spectral strand is done through the Cheeger inequality: Layers 1, 2 and 3 are complete. Layer 5 has classical scaling and its low-rank optimality. On the kernel side, Layers 7, 8, 10 and 11 are partial, and no positive characteristic-kernel theorem has landed. Layers 4, 6 and 9 have not begun.

### Named results

- **The Cheeger inequality** — for a weighted graph, the spectral gap λ₁ and the Cheeger constant h satisfy λ₁ ≤ 2h, h²/2 ≤ λ₁ and 1 − √(1 − h²) ≤ λ₁, in their non-strict forms ([`cheeger_inequality`](https://taucetiproject.org/docs/TauCeti/Combinatorics/WeightedGraph/Cheeger.html#TauCeti.WeightedGraph.cheeger_inequality)).
- **Laplacian eigenmaps** — with positive degrees, the least energy ∑ₐ Yₐᵀ L Yₐ over k functions orthonormal for the degree-weighted inner product is the sum of the k smallest eigenvalues of the normalized Laplacian ([`isLeast_laplacianEigenmap`](https://taucetiproject.org/docs/TauCeti/Combinatorics/WeightedGraph/Eigenmap.html#TauCeti.WeightedGraph.isLeast_laplacianEigenmap)).
- **Classical scaling** — Schoenberg's criterion with the dimension: a symmetric nonnegative matrix with zero diagonal is the distance matrix of points of ℝᵖ exactly when its doubly centred matrix is positive semidefinite of rank at most p ([`exists_euclidean_realization_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/ClassicalScaling.html#Matrix.exists_euclidean_realization_iff)).
- **The best low-rank positive semidefinite approximation** — the Frobenius-nearest positive semidefinite matrix of rank at most k to a Hermitian B is at squared distance ∑_{j<k} min(λⱼ, 0)² + ∑_{j≥k} λⱼ², which makes classical scaling optimal among k-dimensional configurations ([`isLeast_posSemidef_rank_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/PosSemidef/LowRankApprox.html#Matrix.IsHermitian.isLeast_posSemidef_rank_le)).
- **The MMD is an integral probability metric** — the distance between two kernel mean embeddings is the supremum of ∫f dμ − ∫f dν over the unit ball of the feature space ([`mmd_eq_iSup`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Kernel/MaximumMeanDiscrepancy.html#Matrix.PosSemidef.mmd_eq_iSup)).

### Notable definitions and infrastructure

- **Weighted graphs, their Laplacians, cuts and conductance** — symmetric nonnegative matrices ([`IsWeightedGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/WeightedGraph/Laplacian/Basic.html#TauCeti.IsWeightedGraph)) carry the three Laplacians, volumes, normalized cuts and the [Cheeger constant](https://taucetiproject.org/docs/TauCeti/Combinatorics/WeightedGraph/Cheeger.html#TauCeti.WeightedGraph.cheegerConstant).
- **The MMD statistics** — the biased statistic [`mmdV`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Kernel/MMDStatistic.html#TauCeti.mmdV) is the squared MMD of the empirical laws. The unbiased statistic [`mmdU`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Kernel/MMDStatistic.html#TauCeti.mmdU) is a U-statistic that differs from it by the diagonal terms.
- **The Gaussian kernel energy in Fourier form** — the double integral of exp(−c‖x − y‖²) against a difference of finite measures is written through their characteristic functions against a Gaussian ([`integral_norm_charFun_sub_sq_stdGaussian`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Kernel/GaussianEnergy.html#TauCeti.integral_norm_charFun_sub_sq_stdGaussian)). This is the Gaussian instance of the Fourier formula in 8.1.

### Roadmap coverage

- **Layers 1, 2 and 3** are done.
- **Layer 5** is partial. The criterion of 5.1 and all of 5.2 are done. The explicit eigenvector realization of 5.1 and its uniqueness up to orthogonal matrices are not stated, although the general fact that [equal Gram matrices differ by a unitary](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GramFactorization/Uniqueness.html#TauCeti.conjTranspose_mul_self_eq_iff_exists_unitary_mul) is in the tree. Graph geodesics (5.3) and support estimation (5.4) are untouched.
- **Layer 7** is partial: 7.1 and 7.2 are done, and the empirical bounds of 7.3 remain.
- **Layer 8** is partial. The kernels of 8.2 are defined and the Gaussian is positive semidefinite. 8.3 is done, including that the [quadratic kernel is not characteristic](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Kernel/Polynomial.html#TauCeti.not_injOn_kernelMeanEmbedding_polynomialKernel_two). There is no `IsCharacteristic` predicate yet, and both the Fourier criterion (8.1) and the scale-mixture theorem (8.2) remain.
- **Layer 10** is partial. In 10.1 the statistics and the biased identity are done, but the centred kernel and E mmdU = MMD² are not. In 10.3, the energy distance is shown to be [twice a squared MMD](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Kernel/EnergyDistance.html#TauCeti.energyDist_eq_two_mul_mmd_sq), but not that it separates laws. 10.2, 10.4 and 10.5 are untouched.
- **Layer 11** is partial: only the kernel-ridge half of 11.3 is done.
- **Layers 4, 6 and 9** are untouched.

## The frontier

- **The unbiased MMD statistic (10.1)** — prove E mmdU = MMD(P, Q)² for n ≥ 2 and define the centred kernel. Both are needed for the null limit laws of 10.2.
- **The Fourier criterion (8.1)** — define characteristic kernels, prove MMD² = ∫ |φ_μ − φ_ν|² dΛ for translation-invariant kernels, and prove the full-support criterion. The Gaussian energy formula above already covers one case. It unlocks the scale mixtures of 8.2.
- **Energy distance separates laws (10.3)** — show that energyDist μ ν = 0 forces μ = ν. At present it only forces the mean embeddings to agree.
- **The random-walk spectral expansion (4.1)** — expand the transition matrix in eigenfunctions orthonormal in L²(π). Its prerequisite, the [0, 2] spectrum of 1.4, is proved. It opens the diffusion distances of 4.2.
- **Classical scaling realization and uniqueness (5.1)** — show that the top p eigenpairs give a centred realization, and that any two centred realizations differ by an orthogonal matrix.
