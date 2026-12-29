<!--tauceti-status:v1 {"roadmap":"KernelsAndSpectralMethods","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189","ts":"2026-12-28T18:21:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"5.1 eigenvector realization and uniqueness up to orthogonal matrices; 5.3 graph approximation of geodesics","state":"partial"},{"id":"Layer 6","remaining":"6.2 Procrustes distances and generalized Procrustes analysis; 6.3 the planar full Procrustes mean","state":"partial"},{"id":"Layer 7","remaining":"7.3: empirical mean embedding bounds (C/n mean-square bound and sub-Gaussian tail)","state":"partial"},{"id":"Layer 8","remaining":"IsCharacteristic and the Fourier criterion of 8.1; the scale-mixture theorem of 8.2 (Laplace and IMQ kernels)","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","remaining":"E mmdU = MMD² and the centred kernel (10.1); limit laws 10.2; dCov and HSIC separation and null law (10.4); permutation tests 10.5","state":"partial"},{"id":"Layer 11","remaining":"covariance identity of 11.3, Stein discrepancies 11.1-11.2, random Fourier features 11.4","state":"partial"}],"readme_sha":"651967131135bdbc694170aaebf7bf4b1af5c10e2146913023ed09dcb28df96d","roadmap":"KernelsAndSpectralMethods","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189"}-->
# Status: KernelsAndSpectralMethods

This file documents the status of the KernelsAndSpectralMethods roadmap up until `1473730` (2026-12-28T18:21:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The spectral strand is complete through the Cheeger inequality and the diffusion distances: Layers 1–4 are done. Layers 5, 6, 7, 8, 10 and 11 are partial. The kernel side still lacks a characteristic-kernel predicate and any limit law for a kernel test. Layer 9, which compares MMD with other distances, has not begun.

### Named results

- **The Cheeger inequality** — for a weighted graph, the spectral gap λ₁ and the Cheeger constant h satisfy λ₁ ≤ 2h, h²/2 ≤ λ₁ and 1 − √(1 − h²) ≤ λ₁, in their non-strict forms ([`cheeger_inequality`](https://taucetiproject.org/docs/TauCeti/Combinatorics/WeightedGraph/Cheeger.html#TauCeti.WeightedGraph.cheeger_inequality)).
- **The spectral form of diffusion distances** — with positive degrees, the random walk has eigenfunctions orthonormal in L²(π). In any such family the squared diffusion distance at time t is ∑ⱼ λⱼ^{2t} (ψⱼ(x) − ψⱼ(y))², so the diffusion map is an isometry onto its image ([`diffusionDistSq_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/WeightedGraph/DiffusionDistance.html#TauCeti.WeightedGraph.diffusionDistSq_eq)).
- **Classical scaling** — Schoenberg's criterion with the dimension: a symmetric nonnegative matrix with zero diagonal is the distance matrix of points of ℝᵖ exactly when its doubly centred matrix is positive semidefinite of rank at most p ([`exists_euclidean_realization_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/ClassicalScaling.html#Matrix.exists_euclidean_realization_iff)).
- **Ordinary Procrustes analysis** — the best superposition of two configurations by a rotation has cosine ∑σᵢ or ∑σᵢ − 2σ_min, depending on the sign of det(Z₂ᵀZ₁) ([`procrustesCos_eq`](https://taucetiproject.org/docs/TauCeti/Statistics/Shape/Procrustes.html#Matrix.procrustesCos_eq)).
- **The energy distance separates laws** — on a second-countable real inner product space, two probability measures with finite first moments have energy distance zero only when they are equal ([`energyDist_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Kernel/EnergyDistance/Separation.html#TauCeti.energyDist_eq_zero_iff)).

### Notable definitions and infrastructure

- **Weighted graphs and their random walks** — symmetric nonnegative matrices ([`IsWeightedGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/WeightedGraph/Laplacian/Basic.html#TauCeti.IsWeightedGraph)) carry the three Laplacians, the [Cheeger constant](https://taucetiproject.org/docs/TauCeti/Combinatorics/WeightedGraph/Cheeger.html#TauCeti.WeightedGraph.cheegerConstant) and now the reversible [transition matrix](https://taucetiproject.org/docs/TauCeti/Combinatorics/WeightedGraph/RandomWalk.html#TauCeti.WeightedGraph.transitionMatrix). Graph spectra therefore feed directly into Markov-chain statements.
- **The trace over rotations** — the [largest trace of AR over SO(n)](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Trace/SpecialOrthogonal.html#Matrix.isGreatest_trace_mul_specialOrthogonalGroup) is ∑σᵢ, or ∑σᵢ − 2σ_min when det A < 0. This is the optimisation that Procrustes distances and generalized Procrustes analysis reduce to.
- **The test statistics** — the biased and unbiased MMD statistics [`mmdV`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Kernel/MMDStatistic.html#TauCeti.mmdV) and [`mmdU`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Kernel/MMDStatistic.html#TauCeti.mmdU), and the [Hilbert–Schmidt independence criterion](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Kernel/HSIC.html#Matrix.PosSemidef.hsic) with its Gram-matrix formula. The Gaussian kernel's mean embedding is [injective on finite Borel measures](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Kernel/Gaussian.html#TauCeti.kernelMeanEmbedding_exp_neg_mul_sq_norm_inj).

### Roadmap coverage

- **Layers 1–4** are done.
- **Layer 5** is partial. The criterion of 5.1 is done, and so are 5.2 and 5.4. Still missing from 5.1 are the explicit eigenvector realization and uniqueness up to orthogonal matrices. Graph approximation of geodesics (5.3) is untouched; there is no `sampleGraphEDist`.
- **Layer 6** is partial: 6.1 and 6.4 are done. There are no Procrustes distances, no generalized Procrustes analysis (6.2) and no planar full Procrustes mean (6.3).
- **Layer 7** is partial: 7.1 and 7.2 are done, and the empirical bounds of 7.3 remain.
- **Layer 8** is partial. 8.3 is done, the Laplace and inverse multiquadric kernels are defined, and the Gaussian has an injective mean embedding. There is no `IsCharacteristic`, no Fourier criterion (8.1) and no scale-mixture theorem (8.2).
- **Layer 10** is partial. 10.3 is done. 10.1 has both statistics and the identity relating them, but neither E mmdU = MMD² nor the centred kernel. 10.4 has HSIC, but not distance covariance or the independence theorem. The limit laws (10.2) and permutation tests (10.5) are untouched.
- **Layer 11** is partial: only the kernel-ridge half of 11.3 is done.
- **Layer 9** is untouched.

## The frontier

- **Procrustes distances and GPA (6.2)** — define the full and partial Procrustes distances and prove d_F = √(1 − cos²ρ) and d_P = √(2 − 2cos ρ) for pre-shapes with m ≥ 2. Then prove the characterization of generalized Procrustes analysis. Both rest on the Procrustes cosine, which is now in place.
- **The planar full Procrustes mean (6.3)** — prove d_F²(z, w) = 1 − |⟪z, w⟫|² for unit complex configurations, and that the mean is a top eigenvector of ∑ᵢ zᵢzᵢ*.
- **HSIC detects independence (10.4)** — prove HSIC = 0 exactly at independence for Gaussian kernels, from the Gaussian injectivity above. Then define distance covariance and derive its separation from the energy-distance theorem.
- **The unbiased MMD statistic (10.1)** — prove E mmdU = MMD(P, Q)² for n ≥ 2 and define the centred kernel, which the null limit laws of 10.2 need.
- **Characteristic kernels (8.1–8.2)** — define `IsCharacteristic`, prove the Fourier criterion, and extend it to the Laplace and inverse multiquadric kernels by scale mixtures.
