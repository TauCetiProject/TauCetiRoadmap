<!--tauceti-status:v1 {"roadmap":"IterativeMethodsForLinearSystems","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"2.3 Kahan's bound: the spectral radius of the SOR matrix is at least |ω − 1| for nonzero diagonal and size at least one","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"8098f1cfd9a3574c995256fe0c3214b8a172bfe67db71bf939df267fe45988e4","roadmap":"IterativeMethodsForLinearSystems","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: IterativeMethodsForLinearSystems

This file documents the status of the IterativeMethodsForLinearSystems roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap's headline theorems on stationary methods are proved, apart from Kahan's bound: the spectral radius criterion and the theorem of Ostrowski and Reich are both in. Layer 1 is done, and Layer 2 is done except for that bound. The Chebyshev, conjugate gradient and minimal residual layers have not begun.

### Named results

- **The theorem of Ostrowski and Reich** — for a positive definite matrix of size at least one and real `ω`, the SOR iterates converge to `A⁻¹ b` for every `b` and every starting vector if and only if `0 < ω < 2` ([`Matrix.forall_tendsto_sorIterate_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/JacobiSOR/OstrowskiReich.html#Matrix.forall_tendsto_sorIterate_iff)). It is proved for Hermitian matrices over `ℝ` or `ℂ` directly, not only in the real symmetric case of the source.
- **The spectral radius criterion** — the powers of a complex square matrix tend to zero exactly when its spectral radius is below one ([`Matrix.isTopologicallyNilpotent_iff_spectralRadius_lt_one`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralPower.html#Matrix.isTopologicallyNilpotent_iff_spectralRadius_lt_one)). For a real matrix, the spectral radius of its complexification is used ([`Matrix.isTopologicallyNilpotent_iff_spectralRadius_map_lt_one`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralPower.html#Matrix.isTopologicallyNilpotent_iff_spectralRadius_map_lt_one)).
- **The convergence criterion for stationary iterations** — the iterates of `x ↦ G x + c` converge for every `c` and every `x₀` if and only if `G^k → 0`, and then they tend to `(I − G)⁻¹ c` ([`Matrix.forall_exists_tendsto_stationaryIterate_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/StationaryIteration.html#Matrix.forall_exists_tendsto_stationaryIterate_iff), [`Matrix.tendsto_stationaryIterate`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/StationaryIteration.html#Matrix.tendsto_stationaryIterate)).
- **Convergence of Jacobi and Gauss–Seidel under strict diagonal dominance** — for a matrix that is strictly diagonally dominant by rows, both iterations converge to the solution from every starting vector, because each iteration matrix contracts the maximum norm ([`Matrix.tendsto_jacobiIterate_of_sum_row_lt_diag`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/JacobiSOR/DiagonalDominance.html#Matrix.tendsto_jacobiIterate_of_sum_row_lt_diag), [`Matrix.tendsto_sorIterate_one_of_sum_row_lt_diag`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/JacobiSOR/DiagonalDominance.html#Matrix.tendsto_sorIterate_one_of_sum_row_lt_diag)).

### Notable definitions and infrastructure

- **The SOR iteration matrix** ([`Matrix.sorMatrix`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/JacobiSOR.html#Matrix.sorMatrix)), built on the strict lower and upper parts of a matrix and with Gauss–Seidel as `ω = 1`. Its determinant `(1 − ω)^n` ([`Matrix.det_sorMatrix`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/JacobiSOR.html#Matrix.det_sorMatrix)) gives the converse half of Ostrowski–Reich, and it is the input that Kahan's bound still needs.
- **A discrete Lyapunov criterion** — if `A` is positive semidefinite and `A − Gᴴ A G` is positive definite, then `G^k → 0` ([`Matrix.isTopologicallyNilpotent_of_posDef_sub_conjTranspose_mul_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/DiscreteLyapunov.html#Matrix.isTopologicallyNilpotent_of_posDef_sub_conjTranspose_mul_mul)). It turns an energy decrease into convergence without using eigenvalues.
- **The spectral radius criterion in a complex Banach algebra** ([`TauCeti.isTopologicallyNilpotent_iff_spectralRadius_lt_one`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Algebra/GelfandRadius.html#TauCeti.isTopologicallyNilpotent_iff_spectralRadius_lt_one)), proved through the Gelfand radius. The matrix statements specialise it, and it is not tied to any choice of matrix norm.

### Roadmap coverage

Layer 1 is done: 1.1 stationary iterates, 1.2 the spectral radius criterion for complex and real matrices, and 1.3 the convergence criterion. The roadmap's `tendsto_pow_…` names appear as `isTopologicallyNilpotent_…`. Layer 2 is partial: 2.1 splittings and iteration matrices, 2.2 strict diagonal dominance and 2.4 Ostrowski–Reich are proved, but 2.3, Kahan's bound, is not. Layers 3, 4 and 5 are untouched: the supplied material contains no Chebyshev residual polynomial, energy norm, Krylov space, conjugate gradient iterate or minimal residual iterate.

## The frontier

- **Kahan's bound (2.3)** — prove `ρ(sorMatrix A ω) ≥ |ω − 1|` for complex `A` of size at least one with nonzero diagonal. The determinant formula is in place. What remains is the step from the determinant, as the product of the eigenvalues, to the spectral radius. That would complete Layer 2.
- **The Chebyshev residual polynomial and its min–max property (3.1–3.3)** — Layer 3 depends on no other layer and can start now. It needs the residual polynomial of an interval, the lower bound `1/T_k(μ)` for every normalised polynomial, and the closed form `2((√κ − 1)/(√κ + 1))^k`.
- **The energy norm and Chebyshev iteration (3.4)** — define the energy norm and bound the Chebyshev iterate's error through the Hermitian spectral theorem. Layers 4 and 5 both reuse this norm bound.
- **Krylov spaces and conjugate gradient iterates (4.1–4.4)** — define Krylov spaces, the grade, and conjugate gradient iterates as energy-norm minimisers. Then prove existence and uniqueness, orthogonality and finite termination. 4.1 needs nothing new and could start alongside Layer 3.
- **The conjugate gradient bound and minimal residuals (4.5, Layer 5)** — 4.5 needs 3.3, 3.4 and 4.4. The normal-matrix residual bound in 5.2 also relies on Tau Ceti's spectral theorem for normal matrices.
