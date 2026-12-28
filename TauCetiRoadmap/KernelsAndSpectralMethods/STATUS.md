<!--tauceti-status:v1 {"roadmap":"KernelsAndSpectralMethods","to_sha":"a95df791fb4503b05fe4d06415952ec2dc2634cf","ts":"2026-12-25T13:38:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"5.1 eigenvector realization and uniqueness up to orthogonal matrices; 5.3 graph approximation of geodesics","state":"partial"},{"id":"Layer 6","remaining":"6.1-6.3: Procrustes analysis, Procrustes distances and GPA, the planar full Procrustes mean","state":"partial"},{"id":"Layer 7","remaining":"7.3: empirical mean embedding bounds (C/n mean-square bound and sub-Gaussian tail)","state":"partial"},{"id":"Layer 8","remaining":"IsCharacteristic and the Fourier criterion of 8.1; the scale-mixture theorem of 8.2 (Laplace and IMQ kernels)","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","remaining":"E mmdU = MMD² and the centred kernel (10.1); limit laws 10.2; dCov and HSIC separation and null law (10.4); permutation tests 10.5","state":"partial"},{"id":"Layer 11","remaining":"covariance identity of 11.3, Stein discrepancies 11.1-11.2, random Fourier features 11.4","state":"partial"}],"readme_sha":"78412d06b875704eb1b51e27511a5a408fbac12fb04fbcd23db996460f5c5e5c","roadmap":"KernelsAndSpectralMethods","to_sha":"a95df791fb4503b05fe4d06415952ec2dc2634cf"}-->
# Status: KernelsAndSpectralMethods

This file documents the status of the KernelsAndSpectralMethods roadmap up until `a95df79` (2026-12-25T13:38:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The spectral strand is done through the Cheeger inequality: Layers 1, 2 and 3 are complete. Layers 5, 6, 7, 8, 10 and 11 are partial. Energy-distance separation and extrinsic means are now proved, but there is still no characteristic-kernel predicate and no limit law for any kernel test. Layers 4 and 9 have not begun.

### Named results

- **The Cheeger inequality** — for a weighted graph, the spectral gap λ₁ and the Cheeger constant h satisfy λ₁ ≤ 2h, h²/2 ≤ λ₁ and 1 − √(1 − h²) ≤ λ₁, in their non-strict forms ([`cheeger_inequality`](https://taucetiproject.org/docs/TauCeti/Combinatorics/WeightedGraph/Cheeger.html#TauCeti.WeightedGraph.cheeger_inequality)).
- **Laplacian eigenmaps** — with positive degrees, the least energy ∑ₐ Yₐᵀ L Yₐ over k functions orthonormal for the degree-weighted inner product is the sum of the k smallest eigenvalues of the normalized Laplacian ([`isLeast_laplacianEigenmap`](https://taucetiproject.org/docs/TauCeti/Combinatorics/WeightedGraph/Eigenmap.html#TauCeti.WeightedGraph.isLeast_laplacianEigenmap)).
- **Classical scaling** — Schoenberg's criterion with the dimension: a symmetric nonnegative matrix with zero diagonal is the distance matrix of points of ℝᵖ exactly when its doubly centred matrix is positive semidefinite of rank at most p ([`exists_euclidean_realization_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/ClassicalScaling.html#Matrix.exists_euclidean_realization_iff)).
- **The energy distance separates laws** — on a second-countable real inner product space, two probability measures with finite first moments have energy distance zero only when they are equal ([`energyDist_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Kernel/EnergyDistance/Separation.html#TauCeti.energyDist_eq_zero_iff)).
- **The central limit theorem for extrinsic sample means** — extrinsic means are the nearest points of S to the Euclidean mean ([`extrinsicMean_iff`](https://taucetiproject.org/docs/TauCeti/Statistics/Shape/ExtrinsicMean.html#MeasureTheory.MemLp.extrinsicMean_iff)), and the sample versions are asymptotically normal after √n scaling ([`tendstoInDistribution_extrinsicSampleMean`](https://taucetiproject.org/docs/TauCeti/Statistics/Shape/ExtrinsicMean.html#MeasureTheory.MemLp.tendstoInDistribution_extrinsicSampleMean)).

### Notable definitions and infrastructure

- **Weighted graphs, their Laplacians, cuts and conductance** — symmetric nonnegative matrices ([`IsWeightedGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/WeightedGraph/Laplacian/Basic.html#TauCeti.IsWeightedGraph)) carry the three Laplacians, volumes, normalized cuts and the [Cheeger constant](https://taucetiproject.org/docs/TauCeti/Combinatorics/WeightedGraph/Cheeger.html#TauCeti.WeightedGraph.cheegerConstant).
- **The test statistics** — the biased and unbiased MMD statistics [`mmdV`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Kernel/MMDStatistic.html#TauCeti.mmdV) and [`mmdU`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Kernel/MMDStatistic.html#TauCeti.mmdU), and the [Hilbert–Schmidt independence criterion](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Kernel/HSIC.html#Matrix.PosSemidef.hsic). The empirical HSIC is the [Gram-matrix statistic](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Kernel/HSIC.html#Matrix.PosSemidef.hsic_empirical_eq_trace) n⁻² tr(KHLH).
- **The Gaussian kernel is injective on measures** — its mean embedding is [injective on finite Borel measures](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Kernel/Gaussian.html#TauCeti.kernelMeanEmbedding_exp_neg_mul_sq_norm_inj). This makes the Gaussian characteristic in substance, which an HSIC independence theorem needs.

### Roadmap coverage

- **Layers 1, 2 and 3** are done.
- **Layer 5** is partial. 5.2 and 5.4 are done, and so is the criterion of 5.1. The explicit eigenvector realization of 5.1 and its uniqueness up to orthogonal matrices are not stated. Graph approximation of geodesics (5.3) is untouched.
- **Layer 6** is partial: 6.4 is done, but Procrustes analysis, Procrustes distances and the planar mean (6.1–6.3) are untouched.
- **Layer 7** is partial: 7.1 and 7.2 are done, and the empirical bounds of 7.3 remain.
- **Layer 8** is partial. 8.3 is done, the kernels of 8.2 are defined, and the Gaussian has an injective mean embedding. There is no `IsCharacteristic` predicate, no Fourier criterion (8.1) and no scale-mixture theorem, so the Laplace and inverse multiquadric kernels are not yet characteristic.
- **Layer 10** is partial. 10.3 is done. 10.1 has both statistics and the identity relating them, but not E mmdU = MMD² or the centred kernel. 10.4 has HSIC and its empirical formula, but not distance covariance, separation or the null limit law. 10.2 and 10.5 are untouched.
- **Layer 11** is partial: only the kernel-ridge half of 11.3 is done.
- **Layers 4 and 9** are untouched.

## The frontier

- **HSIC detects independence (10.4)** — prove HSIC = 0 exactly at independence for Gaussian kernels. The Gaussian injectivity above applies once the product of two Gaussian kernels is identified with a Gaussian kernel on the product space. Then define distance covariance, prove dCov² = 4 HSIC, and derive its separation from the energy-distance theorem.
- **The unbiased MMD statistic (10.1)** — prove E mmdU = MMD(P, Q)² for n ≥ 2 and define the centred kernel. Both are needed for the null limit laws of 10.2.
- **Characteristic kernels (8.1–8.2)** — define `IsCharacteristic` and prove the Fourier criterion MMD² = ∫ |φ_μ − φ_ν|² dΛ with its full-support converse. The Gaussian case is in hand, and this criterion would extend it to the Laplace and inverse multiquadric kernels by scale mixtures.
- **The random-walk spectral expansion (4.1)** — expand the transition matrix in eigenfunctions orthonormal in L²(π). Its prerequisite, the [0, 2] spectrum of 1.4, is proved.
- **Classical scaling realization and uniqueness (5.1)** — show that the top p eigenpairs give a centred realization, and that any two centred realizations differ by an orthogonal matrix.
