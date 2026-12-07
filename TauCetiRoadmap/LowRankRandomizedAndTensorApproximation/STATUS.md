<!--tauceti-status:v1 {"roadmap":"LowRankRandomizedAndTensorApproximation","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Mirsky: the truncated SVD is optimal in every unitarily invariant norm (via SpectralSteepestDescent §2.1)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"acf0b3b980cc15c67a524efeddef6cc33389335d75fc212f4440358f82df35aa","roadmap":"LowRankRandomizedAndTensorApproximation","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: LowRankRandomizedAndTensorApproximation

This file documents the status of the LowRankRandomizedAndTensorApproximation roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, best low-rank approximation of matrices, is done apart from Mirsky's extension to all unitarily invariant norms: both Eckart–Young theorems are proved, with the truncated singular value expansion as minimizer. Nothing has begun on the randomized range finder, Gaussian widths and embeddings, tensor formats or separable kernel approximation.

### Named results

- **The Eckart–Young theorem in the spectral norm** — the singular value σ_k (indexed from zero) is the least value of ‖A − B‖ over matrices `B` of rank at most `k`, attained by the truncated expansion ([`Matrix.isLeast_rankApproximation_l2`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/EckartYoung.html#Matrix.isLeast_rankApproximation_l2)).
- **The Eckart–Young–Mirsky theorem in the Frobenius norm** — the squared tail ∑_{i ≥ k} σᵢ² is the least squared Frobenius distance from `A` to a matrix of rank at most `k`, attained by the same truncation ([`Matrix.isLeast_rankApproximation_frobenius_sq`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/EckartYoung.html#Matrix.isLeast_rankApproximation_frobenius_sq)).
- **The errors of the truncated expansion** — truncating after `k` terms leaves spectral error exactly σ_k ([`Matrix.l2_opNorm_sub_truncSVD`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/EckartYoung.html#Matrix.l2_opNorm_sub_truncSVD)) and squared Frobenius error exactly the tail ([`Matrix.frobenius_norm_sub_truncSVD_sq`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/EckartYoung.html#Matrix.frobenius_norm_sub_truncSVD_sq)); with [`Matrix.rank_truncSVD_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/EckartYoung.html#Matrix.rank_truncSVD_le) these are the three conclusions of the roadmap's `truncSVD_spec`, proved as separate lemmas.

### Notable definitions and infrastructure

- **The truncated singular value expansion** ([`Matrix.truncSVD`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/EckartYoung.html#Matrix.truncSVD)) — ∑_{i < k} σᵢ uᵢ vᵢᴴ, identified as `A` composed with the orthogonal projection onto the first `k` right singular vectors ([`Matrix.toEuclideanLin_truncSVD`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/EckartYoung.html#Matrix.toEuclideanLin_truncSVD)). This is the `A_k` that every error bound of Layers 2, 5 and 6 is measured against.
- **The squared singular-value tail** ([`Matrix.tailSq`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/EckartYoung.html#Matrix.tailSq)) — the quantity on the right of the Frobenius range-finder, HOSVD and TT-SVD bounds, with its vanishing beyond the number of columns already in place.
- **Vanishing singular values beyond the rank** ([`Matrix.singularValues_toEuclideanLin_eq_zero_of_rank_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SingularValues.html#Matrix.singularValues_toEuclideanLin_eq_zero_of_rank_le)) — a matrix of rank at most `k` has σᵢ = 0 for `i ≥ k`, which is what lets a rank constraint enter the Frobenius lower bound.

### Roadmap coverage

Layer 1 is partial: its three named headlines (1.1–1.3) are proved, and what remains is Mirsky's statement that the same truncation is optimal in every unitarily invariant norm, stated in prose and routed through SpectralSteepestDescent. Layers 2 through 7 — the range finder, Gaussian widths and embeddings, tensor rank and border rank, Tucker and HOSVD, tensor trains, and separable kernels — are untouched.

## The frontier

- **The deterministic range-finder bound (2.1)** — `rangeProj` and the bound ‖A − P A‖² ≤ ‖A − A_k‖² + ‖(A − A_k) Ω R‖², spectral and Frobenius; it needs only the truncated expansion now in place and Mathlib's orthogonal projections.
- **Mirsky's theorem for unitarily invariant norms** — the last item of Layer 1; it waits on the singular-value comparison of SpectralSteepestDescent §2.1.
- **Chevet's inequality (2.2)** — E‖S G T‖ ≤ ‖S‖‖T‖_F + ‖S‖_F‖T‖ for a Gaussian matrix, via the Sudakov–Fernique comparison supplied by GaussianComparisonInequalities §2.2.
- **Moments of Gaussian pseudoinverses (2.3)** — E‖Γ†‖_F² = k/(l − k − 1) for `k + 2 ≤ l`, from Tau Ceti's inverse Wishart mean; together with 2.1 and 2.2 this completes the Gaussian range finder of 2.4.
- **Gaussian widths (3.1)** — Layer 3 is independent of Layers 1–2 and can start now with the width of a subspace sphere, the chi-mean bounds and the √(2 log #K) bound for finite sets.
