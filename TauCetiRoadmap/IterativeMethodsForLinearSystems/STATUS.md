<!--tauceti-status:v1 {"roadmap":"IterativeMethodsForLinearSystems","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760","ts":"2026-12-14T02:32:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"3.4: the energy norm, the Chebyshev iterate x₀ + q(A) r₀, and its error bound 1/T_k(μ) in the energy and Euclidean norms","state":"partial"},{"id":"Layer 4","remaining":"4.2–4.5: conjugate gradient iterates as energy-norm minimisers, orthogonality and conjugacy, finite termination, the convergence bound","state":"partial"},{"id":"Layer 5","remaining":"minimal residual iterates, their polynomial optimality, the normal-matrix residual bound and finite termination","state":"untouched"}],"readme_sha":"8098f1cfd9a3574c995256fe0c3214b8a172bfe67db71bf939df267fe45988e4","roadmap":"IterativeMethodsForLinearSystems","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760"}-->
# Status: IterativeMethodsForLinearSystems

This file documents the status of the IterativeMethodsForLinearSystems roadmap up until `2255146` (2026-12-14T02:32:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The stationary half of the roadmap is complete. Layers 1 and 2 are done, now that Kahan's bound is in alongside the spectral radius criterion and the theorem of Ostrowski and Reich. Layer 3 has its polynomial core but not Chebyshev iteration. Layer 4 has Krylov spaces but no conjugate gradient iterates. Minimal residuals have not begun.

### Named results

- **The theorem of Ostrowski and Reich** — for a positive definite matrix of size at least one and real `ω`, the SOR iterates converge to `A⁻¹ b` for every `b` and every starting vector exactly when `0 < ω < 2`. It is proved for Hermitian matrices over `ℝ` or `ℂ` ([`Matrix.forall_tendsto_sorIterate_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/JacobiSOR/OstrowskiReich.html#Matrix.forall_tendsto_sorIterate_iff)).
- **Kahan's bound** — for a complex matrix of size at least one with nonzero diagonal, the SOR matrix has spectral radius at least `|ω − 1|` for every real `ω`. It comes from a version over any normed field in which the characteristic polynomial splits ([`Matrix.ofReal_abs_sub_one_le_spectralRadius_sorMatrix`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/JacobiSOR/Kahan.html#Matrix.ofReal_abs_sub_one_le_spectralRadius_sorMatrix)).
- **The spectral radius criterion** — the powers of a complex square matrix tend to zero exactly when its spectral radius is below one. A real matrix uses the spectral radius of its complexification ([`Matrix.isTopologicallyNilpotent_iff_spectralRadius_lt_one`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralPower.html#Matrix.isTopologicallyNilpotent_iff_spectralRadius_lt_one), [`Matrix.isTopologicallyNilpotent_iff_spectralRadius_map_lt_one`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralPower.html#Matrix.isTopologicallyNilpotent_iff_spectralRadius_map_lt_one)). With [the convergence criterion for stationary iterations](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/StationaryIteration.html#Matrix.forall_exists_tendsto_stationaryIterate_iff), this is the first headline.
- **The Chebyshev min–max property on an interval** — for `0 ≤ α < β`, every real polynomial of degree at most `k` with value `1` at the origin reaches `1/T_k((β + α)/(β − α))` somewhere on `[α, β]`. The Chebyshev residual polynomial attains that value ([`TauCeti.exists_inv_eval_T_le_abs_eval`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Chebyshev/ShiftedResidual.html#TauCeti.exists_inv_eval_T_le_abs_eval)).
- **The closed-form Chebyshev bound** — for `0 < α < β` and `κ = β/α`, `1/T_k(μ) ≤ 2((√κ − 1)/(√κ + 1))^k`, which is the rate in the conjugate gradient estimate ([`TauCeti.inv_eval_T_le_two_mul_pow`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Chebyshev/ShiftedResidual.html#TauCeti.inv_eval_T_le_two_mul_pow)).

### Notable definitions and infrastructure

- **The Chebyshev residual polynomial** ([`TauCeti.chebyshevResidual`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Chebyshev/ShiftedResidual.html#TauCeti.chebyshevResidual)), the polynomial `T_k` moved onto `[α, β]` and normalised at the origin. Chebyshev iteration and the conjugate gradient bound both apply it to a matrix.
- **Krylov spaces** ([`Matrix.krylov`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Krylov.html#Matrix.krylov)), with their description as `{q(A) r : deg q < k}`, their stabilisation from the grade on, and the [dimension formula `min(k, g)`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Krylov.html#Matrix.finrank_krylov). They also come with the [membership of `A⁻¹ r` once `k` reaches the grade](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Krylov.html#Matrix.inv_mulVec_mem_krylov), which is the key to finite termination.
- **Spectral bounds for polynomials in a Hermitian matrix** — elsewhere in the tree, `‖p(A) b‖` is bounded by `max |p|` over the relevant eigenvalues, both in the Euclidean norm ([`Matrix.IsHermitian.norm_aeval_mulVec_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralMeasure/Moments.html#Matrix.IsHermitian.norm_aeval_mulVec_le)) and in the energy seminorm of a positive semidefinite matrix ([`Matrix.PosSemidef.sqrt_re_star_dotProduct_mulVec_aeval_mulVec_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralMeasure/Moments.html#Matrix.PosSemidef.sqrt_re_star_dotProduct_mulVec_aeval_mulVec_le)). These are the estimates the route to 3.4 and 4.5 calls for.

### Roadmap coverage

Layers 1 and 2 are done, through Kahan's bound and Ostrowski–Reich. The roadmap's `tendsto_pow_…` names appear as `isTopologicallyNilpotent_…`.

Layer 3 is partial. 3.1–3.3 are proved, and the residual polynomial and min–max property allow `α = 0`. 3.4 is not: the tree has no `energyNorm`, no Chebyshev iterate and no error bound for it.

Layer 4 is partial. 4.1 is done, which the previous report did not register. 4.2–4.5 are not: the tree has no conjugate gradient iterate, orthogonality, termination or convergence bound.

Layer 5 is untouched: the tree has no minimal residual iterate.

## The frontier

- **The energy norm and Chebyshev iteration (3.4)** — define `energyNorm` and the Chebyshev iterate `x₀ + q(A) r₀`, and bound its error by `1/T_k(μ)` in both norms. The spectral bounds it needs are already in the tree. It would complete Layer 3.
- **Conjugate gradient iterates (4.2–4.3)** — define `IsCGIterate` as the minimiser of the energy-norm error over `x₀ + K_k`. Then prove existence, uniqueness and the residual-orthogonality characterisation, followed by orthogonality of residuals and conjugacy of steps. This needs the energy norm from 3.4 and the Krylov spaces already in place.
- **Polynomial optimality and finite termination (4.4)** — show the error is `p(A) e₀` for an optimal normalised `p`, and that the iterate equals `A⁻¹ b` from the grade on. The Krylov membership of `A⁻¹ r` is already proved.
- **The conjugate gradient bound (4.5)** — combine 4.4 with the residual polynomial and the closed form, both proved, to get the `2((√κ − 1)/(√κ + 1))^k` estimate.
- **Minimal residuals (Layer 5)** — define GMRES iterates, prove that they exist for every square matrix and that they are polynomially optimal. Then prove the normal-matrix bound through Tau Ceti's spectral theorem for normal matrices, and finite termination for invertible `A`.
