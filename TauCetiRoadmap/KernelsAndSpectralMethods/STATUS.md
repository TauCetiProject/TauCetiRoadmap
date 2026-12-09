<!--tauceti-status:v1 {"roadmap":"KernelsAndSpectralMethods","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.4: eigenvalues of the normalized Laplacian lie in [0, 2], and 2 occurs exactly for a bipartite component (loop-free)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"7.1 integrability of the feature map for bounded continuous kernels; 7.3 empirical mean embedding bounds","state":"partial"},{"id":"Layer 8","remaining":"characteristic kernels: the Fourier criterion 8.1, the scale-mixture theorem of 8.2, and the polynomial-kernel MMD of 8.3","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","remaining":"covariance_condExp_eq of 11.3, Stein discrepancies 11.1-11.2, random Fourier features 11.4","state":"partial"}],"readme_sha":"066d9010f39fe8ef60ffd12f0b57c2dd56fbca0067e6c87eebe7558af20fdf17","roadmap":"KernelsAndSpectralMethods","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: KernelsAndSpectralMethods

This file documents the status of the KernelsAndSpectralMethods roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Nothing in the roadmap is finished, but both strands have started. Layer 1 (weighted-graph Laplacians) is done apart from the spectrum of the normalized Laplacian. Of the kernel strand, the MMD and its witness (7.2), positive semidefiniteness of the Gaussian kernel and the kernel-ridge form of the conditional mean embedding estimator have landed. Layers 2–6 (Cheeger, diffusion distances, distance geometry, shape), Layer 9 (comparison of distances) and Layer 10 (kernel tests) have not begun.

### Named results

- **Laplacian kernels count components** — the kernel of the Laplacian of a weighted graph consists of the functions that are constant along paths of positive weight, so its dimension is the number of connected components ([`finrank_ker_laplacian`](https://taucetiproject.org/docs/TauCeti/Combinatorics/WeightedGraph/Laplacian/Kernel.html#TauCeti.WeightedGraph.finrank_ker_laplacian)). The same count holds for the normalized and random-walk Laplacians ([`finrank_ker_normalizedLaplacian`](https://taucetiproject.org/docs/TauCeti/Combinatorics/WeightedGraph/Laplacian/Kernel.html#TauCeti.WeightedGraph.finrank_ker_normalizedLaplacian)).
- **The Laplacian quadratic form** — fᵀLf = ½ ∑ᵢⱼ Wᵢⱼ (fᵢ − fⱼ)², so both L and D^{-1/2} L D^{-1/2} are positive semidefinite ([`laplacian_quadForm`](https://taucetiproject.org/docs/TauCeti/Combinatorics/WeightedGraph/Laplacian/Kernel.html#TauCeti.WeightedGraph.laplacian_quadForm)).
- **The MMD is an integral probability metric** — the distance between two kernel mean embeddings equals the supremum of ∫f dμ − ∫f dν over the unit ball of the feature space, and the normalized witness function attains it ([`mmd_eq_iSup`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Kernel/MaximumMeanDiscrepancy.html#Matrix.PosSemidef.mmd_eq_iSup)).
- **The Gaussian kernel is positive semidefinite** — Wendland's Theorem 6.10, for every positive bandwidth on ℝᵈ ([`posSemidef_gaussianKernel`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Kernel/Gaussian.html#TauCeti.posSemidef_gaussianKernel)).
- **The conditional mean embedding estimator is kernel ridge regression** — for λ > 0, the element ∑ᵢ ((K + nλI)⁻¹ v)ᵢ Φ(xᵢ) evaluates through the CME weights and minimizes the ridge objective over the whole feature space ([`inner_eq_cmeWeights_dotProduct_and_isMinOn`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Kernel/ConditionalMeanEmbedding.html#Matrix.PosSemidef.inner_eq_cmeWeights_dotProduct_and_isMinOn)).

### Notable definitions and infrastructure

- **Weighted graphs and their three Laplacians** — symmetric nonnegative matrices ([`IsWeightedGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/WeightedGraph/Laplacian/Basic.html#TauCeti.IsWeightedGraph)) with the combinatorial, [normalized](https://taucetiproject.org/docs/TauCeti/Combinatorics/WeightedGraph/Laplacian/Basic.html#TauCeti.WeightedGraph.normalizedLaplacian) and random-walk Laplacians. Loops are allowed and isolated vertices get zero rows, matching the roadmap's conventions. The combinatorial Laplacian agrees with Mathlib's simple-graph Laplacian on adjacency matrices.
- **The maximum mean discrepancy** — [`mmd`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Kernel/MaximumMeanDiscrepancy.html#Matrix.PosSemidef.mmd) is a real-valued pseudometric on measures with a triangle inequality and an explicit value on Dirac masses. It is the quantity that Layers 8–11 compare, bound and test.
- **A ridge-regression first-order condition** — a vector solving λf = c ∑ (vᵢ − ⟪f, φᵢ⟫) φᵢ minimizes the penalized least-squares objective in any real inner product space ([`isMinOn_mul_sum_sub_inner_sq_add_mul_norm_sq`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/PenalizedLeastSquares.html#Finset.isMinOn_mul_sum_sub_inner_sq_add_mul_norm_sq)).

### Roadmap coverage

- **Layer 1** is partial: 1.1–1.3 are done, and 1.4 (eigenvalues of 𝓛 in [0, 2], with 2 occurring exactly for a bipartite component) remains.
- **Layer 7** is partial. 7.2 is done. These supplied materials do not establish 7.1 (integrability of the feature map for bounded continuous kernels) or 7.3 (concentration of empirical mean embeddings).
- **Layer 8** is partial. The Gaussian, Laplace and inverse multiquadric kernels are defined and the Gaussian is positive semidefinite. Every characteristic-kernel result (8.1, the scale-mixture theorem of 8.2, 8.3) remains.
- **Layer 11** is partial. The kernel-ridge half of 11.3 is done. Its covariance identity, the Stein discrepancies (11.1–11.2) and random Fourier features (11.4) remain.
- **Layers 2–6, 9 and 10** are untouched.

## The frontier

- **The normalized spectrum (1.4)** — the claim that every eigenvalue of 𝓛 lies in [0, 2], and that without loops 2 occurs exactly when a component is bipartite. Its inputs, the quadratic form and the kernel computation, are in place. It closes Layer 1 and is the input to the random-walk expansion of 4.1.
- **The Fiedler value and the normalized cut (Layer 2)** — the spectral gap as a Rayleigh infimum, with connectivity, the n/(n − 1) bound and the cut relaxation. This needs 1.4's setting plus Tau Ceti's Courant–Fischer, and it opens the Cheeger inequality of Layer 3.
- **Integrability of the feature map (7.1)** — every MMD statement currently carries an integrability hypothesis. Discharging it for bounded continuous kernels on second-countable spaces has a short proof route in the roadmap and unblocks the empirical bounds of 7.3 and the metrization results of Layer 9.
- **The Fourier criterion for characteristic kernels (8.1–8.2)** — MMD² as a spectral integral of characteristic-function differences, and characteristicness exactly when the spectral measure has full support. It needs Tau Ceti's Bochner theorem and Mathlib's characteristic functions and Schwartz functions. It would then make the three kernels already defined characteristic.
- **The covariance identity for conditional embeddings (11.3)** — C_{XX} f = C_{XY} g when f represents the conditional expectation of g. This needs only Layer 7 and Mathlib's conditional-kernel disintegration.
