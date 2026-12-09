<!--tauceti-status:v1 {"roadmap":"DeterminantalPointProcesses","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"IsDeterminantal itself and all theorems of 2.1–2.4: product densities, simplicity, intensity, change of measure, Poisson domination, uniqueness","state":"partial"},{"id":"Layer 3","remaining":"integral operators (3.1), the canonical version and operator statements of 3.2, and continuous kernels via Mercer (3.3)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"799a6716b4565eec4ef6818119902fa363f78a358b2ebe46639ab53874c51c8d","roadmap":"DeterminantalPointProcesses","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: DeterminantalPointProcesses

This file documents the status of the DeterminantalPointProcesses roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the linear algebra of kernel matrices, is done. Layer 3 has its spectral forms, but not yet its integral operators or continuous kernels. Layer 2 has only the two hypotheses on kernels; a determinantal process has not been defined yet. Nothing has landed for projection processes, existence, Palm distributions or the stationary models.

### Named results

- **Hadamard's inequality** — the determinant of a positive-semidefinite matrix is at most the product of its diagonal entries ([`Matrix.PosSemidef.det_le_prod_diag`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Gram/Hadamard.html#Matrix.PosSemidef.det_le_prod_diag)). It will bound the factorial moments of a determinantal process by Poisson moments.
- **The Schur complement formula for kernel determinants** — if K(u, u) ≠ 0, the determinant at (u, x₁, …, xₙ) is K(u, u) times the determinant of the reduced kernel at (x₁, …, xₙ) ([`det_submatrix_cons_eq_mul_det_reducedKernel`](https://taucetiproject.org/docs/TauCeti/Probability/Determinantal/KernelMatrix.html#TauCeti.det_submatrix_cons_eq_mul_det_reducedKernel)).
- **Cauchy–Binet for finite-rank kernels** — n! det[K(xᵢ, xⱼ)] is a sum, over maps into the eigenfunction indices, of eigenvalue products times squared eigenfunction minors (HKPV (4.5.2); [`factorial_mul_det_submatrix_finiteRank`](https://taucetiproject.org/docs/TauCeti/Probability/Determinantal/KernelMatrix.html#TauCeti.factorial_mul_det_submatrix_finiteRank)).
- **The pair correlation of a positive-semidefinite kernel** — the two-point determinant is K(x, x) K(y, y) g(x, y), with 0 ≤ g ≤ 1 (LMR (2.3); [`Matrix.PosSemidef.det_submatrix_pair_eq_mul_pairCorrelation`](https://taucetiproject.org/docs/TauCeti/Probability/Determinantal/KernelMatrix.html#Matrix.PosSemidef.det_submatrix_pair_eq_mul_pairCorrelation), [`Matrix.PosSemidef.pairCorrelation_le_one`](https://taucetiproject.org/docs/TauCeti/Probability/Determinantal/KernelMatrix.html#Matrix.PosSemidef.pairCorrelation_le_one)). This is second-order repulsion at the level of kernels.
- **Spectral kernels satisfy the hypotheses of Layer 2** — their kernel matrices are positive semidefinite at almost every tuple, and their diagonal is locally integrable ([`IsSpectralKernel.isAEPSDKernel`](https://taucetiproject.org/docs/TauCeti/Probability/Determinantal/SpectralForm.html#TauCeti.IsSpectralKernel.isAEPSDKernel), [`IsSpectralKernel.isLocallyIntegrableDiagonal`](https://taucetiproject.org/docs/TauCeti/Probability/Determinantal/SpectralForm.html#TauCeti.IsSpectralKernel.isLocallyIntegrableDiagonal)).

### Notable definitions and infrastructure

- **Spectral forms** ([`SpectralForm`](https://taucetiproject.org/docs/TauCeti/Probability/Determinantal/SpectralForm.html#TauCeti.SpectralForm)) — on a bounded window, these give summable eigenvalues and eigenfunctions that are orthonormal where the eigenvalue is nonzero. On a full-measure carrier the kernel is its eigen-expansion pointwise, diagonal included. The [trace identity](https://taucetiproject.org/docs/TauCeti/Probability/Determinantal/SpectralForm.html#TauCeti.SpectralForm.lintegral_re_apply_self) is already proved. Spectral forms are where existence (Layer 5) will turn.
- **The two kernel hypotheses of Layer 2** ([`IsAEPSDKernel`](https://taucetiproject.org/docs/TauCeti/Probability/Determinantal/Kernel.html#TauCeti.IsAEPSDKernel), [`IsLocallyIntegrableDiagonal`](https://taucetiproject.org/docs/TauCeti/Probability/Determinantal/Kernel.html#TauCeti.IsLocallyIntegrableDiagonal)) — these are the standing assumptions for simplicity, domination, exponential tails and uniqueness.
- **The reduced kernel** ([`reducedKernel`](https://taucetiproject.org/docs/TauCeti/Probability/Determinantal/KernelMatrix.html#TauCeti.reducedKernel)) — the Schur complement at a point. It is [positive semidefinite](https://taucetiproject.org/docs/TauCeti/Probability/Determinantal/KernelMatrix.html#Matrix.PosSemidef.reducedKernel) when K is, and it is the kernel the reduced Palm distributions of Layer 6 will need.

### Roadmap coverage

Layer 1 is done: Hadamard's inequality, positive semidefiniteness through tuple submatrices and the vanishing at repeated points (1.1), gauge, weights and the pair correlation (1.2), the Schur complement (1.3) and Cauchy–Binet (1.4). These are stated for submatrices of K, not through a named `kernelMatrix`. Layer 2 is partial in name only: `IsAEPSDKernel` and `IsLocallyIntegrableDiagonal` exist, but `IsDeterminantal` and every theorem of 2.1–2.4 are absent. Layer 3 is partial. Section 3.2 has its definitions, the trace identity and the passage to Layer 2's hypotheses. Still missing are integral operators (3.1), the canonical version of a trace-class kernel, the operator statements of 3.2 (positivity, nuclear gauge, spectrum in [0, 1]), and continuous kernels (3.3). Layers 4–7 are untouched.

## The frontier

- **The definition of a determinantal process (2.1)** — `IsDeterminantal` through factorial count moments on disjoint bounded windows, and its agreement with product densities. It needs `factorialCountMoment` and product densities from SpatialPointProcessFoundations §§4.1–4.2.
- **Domination, exponential tails and uniqueness (2.4)** — Hadamard's inequality is in place, so domination by Poisson moments is Hadamard under the integral once 2.1 exists. Exponential tails and uniqueness of the law follow from it.
- **Simplicity and intensity (2.2)** — the vanishing at repeated points and the Hadamard bound are ready. What remains is the approximation of the diagonal by finer partitions, which needs 2.1.
- **Integral operators and the operator side of spectral forms (3.1–3.2)** — `HasIntegralKernel`, existence and uniqueness for square-integrable kernels, then positivity, nuclear gauge ∑ λₖ and the spectral criterion λₖ ≤ 1. These need OperatorIdeals OI-B29, OI-B30 and OI-B32.
- **Projection processes (4.1)** — the Cauchy–Binet expansion that the README's proof route uses is now available. What remains is the density (1/n!) |det[φ_{jₗ}(xᵢ)]|² as a law on point measures, which depends on Layer 2's definition.
