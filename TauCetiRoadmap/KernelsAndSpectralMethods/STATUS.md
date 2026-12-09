<!--tauceti-status:v1 {"roadmap":"KernelsAndSpectralMethods","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"2.3: Laplacian eigenmaps and locally linear embedding via Ky Fan","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"7.3: empirical mean embedding bounds (C/n mean-square bound and sub-Gaussian tail)","state":"partial"},{"id":"Layer 8","remaining":"characteristic kernels: the Fourier criterion 8.1, the scale-mixture theorem of 8.2, and the polynomial-kernel MMD of 8.3","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","remaining":"covariance identity of 11.3, Stein discrepancies 11.1-11.2, random Fourier features 11.4","state":"partial"}],"readme_sha":"693ed7c8c1d291bba8771a9195f2330da226b90138ebe368645d21aa538dd546","roadmap":"KernelsAndSpectralMethods","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: KernelsAndSpectralMethods

This file documents the status of the KernelsAndSpectralMethods roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (weighted-graph Laplacians) is done. Layer 2 is done except for Laplacian eigenmaps and locally linear embedding, and Layer 7 (kernel mean embeddings) is done except for the empirical bounds of 7.3. Layers 8 and 11 have only their first pieces. Layers 3–6 (Cheeger, diffusion distances, distance geometry, shape), 9 and 10 have not begun.

### Named results

- **The spectral gap theorem** — for a weighted graph with positive degrees on at least two vertices, the spectral gap is the second smallest eigenvalue of the normalized Laplacian. It is positive exactly when the graph is connected, it is at most n/(n − 1), and it is bounded by the normalized cut of every nonempty proper set ([`fiedlerValue_spec`](https://taucetiproject.org/docs/TauCeti/Combinatorics/WeightedGraph/SpectralGap.html#TauCeti.WeightedGraph.fiedlerValue_spec)).
- **The spectrum of the normalized Laplacian** — every eigenvalue lies in [0, 2], and without loops 2 occurs exactly when some connected component is bipartite ([`spectrum_normalizedLaplacian`](https://taucetiproject.org/docs/TauCeti/Combinatorics/WeightedGraph/Laplacian/Spectrum.html#TauCeti.WeightedGraph.spectrum_normalizedLaplacian)).
- **Laplacian kernels count components** — the kernel of a weighted graph's Laplacian has dimension equal to the number of connected components, and the same holds for the normalized and random-walk Laplacians ([`finrank_ker_laplacian`](https://taucetiproject.org/docs/TauCeti/Combinatorics/WeightedGraph/Laplacian/Kernel.html#TauCeti.WeightedGraph.finrank_ker_laplacian)).
- **The MMD is an integral probability metric** — the distance between two kernel mean embeddings is the supremum of ∫f dμ − ∫f dν over the unit ball of the feature space, and the normalized witness function attains it ([`mmd_eq_iSup`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Kernel/MaximumMeanDiscrepancy.html#Matrix.PosSemidef.mmd_eq_iSup)).
- **The conditional mean embedding estimator is kernel ridge regression** — for λ > 0, the regularized estimator is given by the CME weights and minimizes the ridge objective over the whole feature space ([`inner_eq_cmeWeights_dotProduct_and_isMinOn`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Kernel/ConditionalMeanEmbedding.html#Matrix.PosSemidef.inner_eq_cmeWeights_dotProduct_and_isMinOn)).

### Notable definitions and infrastructure

- **Weighted graphs, their three Laplacians and their cuts** — symmetric nonnegative matrices ([`IsWeightedGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/WeightedGraph/Laplacian/Basic.html#TauCeti.IsWeightedGraph)) with the combinatorial, normalized and random-walk Laplacians under Chung's conventions for loops and isolated vertices. They also carry volumes and the [normalized cut](https://taucetiproject.org/docs/TauCeti/Combinatorics/WeightedGraph/SpectralGap.html#TauCeti.WeightedGraph.normalizedCut), the inputs that conductance and the Cheeger constant of Layer 3 will reuse.
- **The maximum mean discrepancy** — [`mmd`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Kernel/MaximumMeanDiscrepancy.html#Matrix.PosSemidef.mmd) is a real-valued pseudometric on measures. It is the quantity that Layers 8–11 compare, bound and test.
- **Integrability of the feature map** — for a jointly continuous kernel with bounded diagonal on a second-countable space, the feature map is integrable for every finite measure ([`integrable_kolmogorovFeature_of_le`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Kernel/MeanEmbedding.html#Matrix.PosSemidef.integrable_kolmogorovFeature_of_le)). This discharges the integrability hypothesis that every embedding statement carries. A [norm criterion](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Kernel/MeanEmbedding.html#Matrix.PosSemidef.integrable_kolmogorovFeature_iff) covers unbounded kernels under moment hypotheses.

### Roadmap coverage

- **Layer 1** is done (1.1–1.4).
- **Layer 2** is partial: the spectral gap (2.1) and the normalized-cut relaxation (2.2) are done, and Laplacian eigenmaps and locally linear embedding (2.3) remain.
- **Layer 7** is partial: 7.1 and 7.2 are done, and the empirical mean embedding bounds of 7.3 remain.
- **Layer 8** is partial: the Gaussian, Laplace and inverse multiquadric kernels are defined, and the Gaussian is positive semidefinite. Every characteristic-kernel result (8.1, the scale-mixture theorem of 8.2, and 8.3) remains.
- **Layer 11** is partial: the kernel-ridge half of 11.3 is done. The covariance identity of 11.3, the Stein discrepancies (11.1–11.2) and random Fourier features (11.4) remain.
- **Layers 3–6, 9 and 10** are untouched.

## The frontier

- **The Cheeger inequality (Layer 3)** — define conductance and the Cheeger constant, then prove λ₁ ≤ 2h, h²/2 ≤ λ₁ and 1 − √(1 − h²) ≤ λ₁. The upper bound follows from the normalized-cut relaxation now in place. The lower bounds need a weighted-median shift and the discrete co-area formula.
- **The random-walk spectral expansion (4.1)** — expand the transition matrix in eigenfunctions orthonormal in L²(π), with eigenvalues in [−1, 1]. Its only listed prerequisite, the [0, 2] spectrum of 1.4, is now proved. It opens the diffusion distances of 4.2.
- **Laplacian eigenmaps and locally linear embedding (2.3)** — the least trace objectives are sums of the smallest eigenvalues of 𝓛 or of (I − R)ᵀ(I − R). Both go through Tau Ceti's Ky Fan principle, and they close Layer 2.
- **Empirical mean embeddings (7.3)** — prove the C/n bound on E‖m(Pₙ) − m(P)‖² and its sub-Gaussian tail. Now that 7.1 is in place, this needs only Tau Ceti's McDiarmid inequality and Foundations 8.5. It would close Layer 7.
- **Characteristic kernels (Layer 8)** — the Fourier criterion of 8.1–8.2 needs Tau Ceti's Bochner theorem and Mathlib's characteristic functions. The polynomial-kernel result of 8.3 needs only 7.1–7.2 and is the nearer target.
