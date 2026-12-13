<!--tauceti-status:v1 {"roadmap":"KernelsAndSpectralMethods","to_sha":"51781f97055ac92adb859626970950eefba37125","ts":"2026-12-13T05:56:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"2.3: the weighted-graph Laplacian eigenmap via Ky Fan","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"5.1 realization and uniqueness up to orthogonal matrices; 5.2 low-rank PSD approximation; 5.3 graph geodesics; 5.4 support estimation","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"7.3: empirical mean embedding bounds (C/n mean-square bound and sub-Gaussian tail)","state":"partial"},{"id":"Layer 8","remaining":"characteristic kernels: the Fourier criterion 8.1, the scale-mixture theorem of 8.2, and the polynomial-kernel MMD of 8.3","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","remaining":"E mmdU = MMD² and the centred kernel (10.1), energy-distance separation (10.3), limit laws 10.2, HSIC/dCov 10.4, permutation tests 10.5","state":"partial"},{"id":"Layer 11","remaining":"covariance identity of 11.3, Stein discrepancies 11.1-11.2, random Fourier features 11.4","state":"partial"}],"readme_sha":"78412d06b875704eb1b51e27511a5a408fbac12fb04fbcd23db996460f5c5e5c","roadmap":"KernelsAndSpectralMethods","to_sha":"51781f97055ac92adb859626970950eefba37125"}-->
# Status: KernelsAndSpectralMethods

This file documents the status of the KernelsAndSpectralMethods roadmap up until `51781f9` (2026-12-13T05:56:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The spectral strand is done through the Cheeger inequality: Layers 1 and 3 are complete, and Layer 2 lacks only Laplacian eigenmaps. Classical scaling has opened Layer 5. On the kernel side, Layers 7, 8, 10 and 11 are partial. Layers 4, 6 and 9 have not begun.

### Named results

- **The Cheeger inequality** — for a weighted graph, the spectral gap λ₁ and the Cheeger constant h satisfy λ₁ ≤ 2h, h²/2 ≤ λ₁ and 1 − √(1 − h²) ≤ λ₁, in their non-strict forms ([`cheeger_inequality`](https://taucetiproject.org/docs/TauCeti/Combinatorics/WeightedGraph/Cheeger.html#TauCeti.WeightedGraph.cheeger_inequality)).
- **The spectral gap theorem** — with positive degrees on at least two vertices, the spectral gap is the second smallest eigenvalue of the normalized Laplacian. It is positive exactly when the graph is connected, and it is bounded by the normalized cut of every nonempty proper set ([`fiedlerValue_spec`](https://taucetiproject.org/docs/TauCeti/Combinatorics/WeightedGraph/SpectralGap.html#TauCeti.WeightedGraph.fiedlerValue_spec)).
- **Classical scaling** — Schoenberg's criterion with the dimension: a symmetric nonnegative matrix with zero diagonal is the distance matrix of points of ℝᵖ exactly when its doubly centred matrix is positive semidefinite of rank at most p ([`exists_euclidean_realization_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/ClassicalScaling.html#Matrix.exists_euclidean_realization_iff)).
- **The MMD is an integral probability metric** — the distance between two kernel mean embeddings is the supremum of ∫f dμ − ∫f dν over the unit ball of the feature space ([`mmd_eq_iSup`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Kernel/MaximumMeanDiscrepancy.html#Matrix.PosSemidef.mmd_eq_iSup)).
- **Energy distance is an MMD** — for laws with finite first moments, the energy distance is twice the squared MMD of the distance-induced kernel ([`energyDist_eq_two_mul_mmd_sq`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Kernel/EnergyDistance.html#TauCeti.energyDist_eq_two_mul_mmd_sq)).

### Notable definitions and infrastructure

- **Weighted graphs, their Laplacians, cuts and conductance** — symmetric nonnegative matrices ([`IsWeightedGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/WeightedGraph/Laplacian/Basic.html#TauCeti.IsWeightedGraph)) carry the three Laplacians, volumes, normalized cuts and the [Cheeger constant](https://taucetiproject.org/docs/TauCeti/Combinatorics/WeightedGraph/Cheeger.html#TauCeti.WeightedGraph.cheegerConstant). They are the inputs to the random-walk layer.
- **The maximum mean discrepancy** — [`mmd`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Kernel/MaximumMeanDiscrepancy.html#Matrix.PosSemidef.mmd) is the quantity that Layers 8–11 compare, bound and test. An [integrability criterion](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Kernel/MeanEmbedding.html#Matrix.PosSemidef.integrable_kolmogorovFeature_of_le) for the feature map discharges the hypothesis that every embedding statement carries.
- **The MMD statistics** — the biased statistic [`mmdV`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Kernel/MMDStatistic.html#TauCeti.mmdV) is the squared MMD of the empirical laws. The unbiased statistic [`mmdU`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Kernel/MMDStatistic.html#TauCeti.mmdU) is a U-statistic, and it differs from the biased one by the diagonal terms. Together they are the objects of the limit laws in 10.2.

### Roadmap coverage

- **Layers 1 and 3** are done.
- **Layer 2** is partial: 2.1, 2.2 and locally linear embedding are done. The weighted-graph Laplacian eigenmap of 2.3 remains; only a simple-graph [energy-minimization analogue](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LapMatrix/EnergyMinimization.html#SimpleGraph.isLeast_sum_quadForm_lapMatrix) exists.
- **Layer 5** is partial. The criterion of 5.1 is done, but its explicit eigenvector realization and uniqueness up to orthogonal matrices are not stated. Rank-constrained approximation (5.2), graph geodesics (5.3) and support estimation (5.4) remain.
- **Layer 7** is partial: 7.1 and 7.2 are done, and the empirical bounds of 7.3 remain.
- **Layer 8** is partial: the Gaussian, Laplace and inverse multiquadric kernels are defined and the Gaussian is positive definite. No characteristic-kernel result has landed.
- **Layer 10** is partial. In 10.1 the statistics and the biased identity are done, but the centred kernel and E mmdU = MMD² are not. In 10.3 the kernel and the MMD identity are done, but separation of laws is not. 10.2, 10.4 and 10.5 are untouched.
- **Layer 11** is partial: only the kernel-ridge half of 11.3 is done.
- **Layers 4, 6 and 9** are untouched.

## The frontier

- **Laplacian eigenmaps (2.3)** — the least weighted-orthonormal trace objective is the sum of the k smallest eigenvalues of 𝓛. It follows from Tau Ceti's [Ky Fan principle](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/KyFan.html#LinearMap.IsSymmetric.sum_re_inner_apply_self_le_sum_eigenvalues) after the substitution Y = D^{-1/2}U, and it closes Layer 2.
- **The unbiased MMD statistic (10.1)** — prove E mmdU = MMD(P, Q)² for n ≥ 2 and define the centred kernel. Both are prerequisites for the null limit laws of 10.2.
- **Energy distance separates laws (10.3)** — show that energyDist μ ν = 0 forces μ = ν, through the Fourier formula and Mathlib's characteristic functions. Right now, vanishing only gives equality of mean embeddings.
- **The random-walk spectral expansion (4.1)** — expand the transition matrix in eigenfunctions orthonormal in L²(π). Its only prerequisite, the [0, 2] spectrum of 1.4, is proved. It opens the diffusion distances of 4.2.
- **Best low-rank positive semidefinite approximation (5.2)** — its proof route goes through Tau Ceti's [Hoffman–Wielandt inequality](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/HoffmanWielandt.html#Matrix.IsHermitian.sum_sq_eigenvalues₀_sub_le_frobenius_norm_sub_sq), which is in the tree. With it, classical scaling becomes optimal among k-dimensional configurations.
