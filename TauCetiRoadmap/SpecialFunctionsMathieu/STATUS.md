<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsMathieu","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"convergent Mathieu series and entire w_I, w_II in (z, a, q) (1.2); Mathieu symmetries (1.3); elliptic coordinates and algebraic forms (1.4)","state":"partial"},{"id":"Layer 2","remaining":"Mathieu Floquet solutions (2.2), Hill's formula (2.3), Ince's theorem (2.4), stability (2.5)","state":"partial"},{"id":"Layer 3","remaining":"growth bound and variation formula for Δ (3.2); Sturm–Liouville problems, interlacing, a_n, b_n, band functions","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"dd6bd8ffa8ec2d5612fb1b6470b52f707998e7741eae62b4fdfbd89f5b2b7236","roadmap":"SpecialFunctionsMathieu","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: SpecialFunctionsMathieu

This file documents the status of the SpecialFunctionsMathieu roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Hill's equation on the real line is in place, from its basic solutions through the whole of Floquet theory (sections 1.1 and 2.1). Mathieu's equation in the complex domain has only its formal Taylor coefficients, and Hill's determinant only its convergence theorem. Nothing has landed yet from the spectral theory, the eigenfunctions or later layers.

### Named results

- **Floquet's theorem for Hill's equation**: for a continuous `π`-periodic potential, a nontrivial solution with `w(x + π) = e^{iπν} w(x)` exists exactly when `2 cos πν = Δ(λ)` ([`exists_hillFloquet_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Hill/Floquet.html#TauCeti.exists_hillFloquet_iff)). For `ν ∉ ℤ` the solutions for `ν` and `−ν` form a fundamental pair ([`exists_hillFloquet_pair`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Hill/Floquet.html#TauCeti.exists_hillFloquet_pair)).
- **Liouville's theorem for the monodromy matrix**: `det M(λ) = 1`, so the Floquet multipliers are the roots of `μ² − Δ(λ) μ + 1` ([`det_hillMonodromy`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Hill/Floquet.html#TauCeti.det_hillMonodromy)).
- **The coexistence criterion** (DLMF 28.29.12): at the exceptional exponents `ν = 0, 1`, every solution is periodic or antiperiodic exactly when the monodromy matrix is `±I` ([`eq_zero_iff_hillMonodromy_eq_smul`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Hill/Floquet.html#TauCeti.eq_zero_iff_hillMonodromy_eq_smul)). Otherwise a second solution picks up a multiple of the periodic one under translation ([`exists_hillSolution_add_pi_eq_mul_add_of_discriminant_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Hill/Floquet.html#TauCeti.exists_hillSolution_add_pi_eq_mul_add_of_discriminant_eq)).
- **Existence and uniqueness for Hill's equation**: for a continuous potential, every complex `λ` and any Cauchy data at any point, there is a unique global `C²` solution ([`exists_isHillSolution`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Hill.html#TauCeti.exists_isHillSolution), [`eq_of_eq_of_deriv_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Hill.html#TauCeti.IsHillSolution.eq_of_eq_of_deriv_eq)).
- **Infinite determinants**: if a matrix `B` on `ℤ × ℤ` has absolutely summable entries, the determinants of `1 + B` on `[−N, N]²` converge to the sum of its principal minors ([`tendsto_det_one_add_of_summable`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/InfiniteDeterminant.html#TauCeti.tendsto_det_one_add_of_summable)).

### Notable definitions and infrastructure

- **The basic solutions** [`hillWI`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Hill.html#TauCeti.hillWI) and [`hillWII`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Hill.html#TauCeti.hillWII) have unit Wronskian, are entire in `λ` and real for real `λ`, and grow at most like `e^{|x| |Im √λ|}` uniformly for `|λ| ≥ 1` ([`norm_hillWI_le`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Hill.html#TauCeti.norm_hillWI_le)). That bound is the input the discriminant estimates of 3.2 need.
- **The monodromy matrix and discriminant**, [`hillMonodromy`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Hill/Floquet.html#TauCeti.hillMonodromy) and [`hillDiscriminant`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Hill/Floquet.html#TauCeti.hillDiscriminant). The discriminant is already shown to be entire ([`differentiable_hillDiscriminant`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Hill/Floquet.html#TauCeti.differentiable_hillDiscriminant)), which is where Layer 3 begins.
- **The Mathieu Taylor coefficients** [`mathieuTaylorCoeff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Mathieu/Series.html#TauCeti.mathieuTaylorCoeff) give the formal power-series solution with prescribed initial data. Its recurrence and uniqueness are proved, and it is one of the two routes 1.2 allows for defining `mathieuWI`.

### Roadmap coverage

Layer 1 is partial. Section 1.1 (Hill's equation: basic solutions, Wronskian, period shifts, entire dependence on `λ`, growth bound, reality) is done. Section 1.2 has only the formal Taylor coefficients, with no convergence, no entire solutions and no `mathieuWI`, `mathieuWII`. Sections 1.3 (Mathieu symmetries) and 1.4 (elliptic coordinates and algebraic forms) are untouched, although the half-period identities are proved for even Hill potentials. Layer 2 is partial. Section 2.1 is done in full, and in 2.3 only the auxiliary infinite-determinant theorem is proved, with neither holomorphic dependence on parameters nor Hill's formula. Sections 2.2 (Mathieu Floquet solutions and their Fourier series), 2.4 (Ince's theorem) and 2.5 (stability) are untouched. Layers 3 to 8 are untouched, apart from the entirety of `Δ`, the first clause of 3.2.

## The frontier

- **Entire solutions of Mathieu's equation (1.2)**: show that the Taylor series converges by a majorant on polydiscs, define `mathieuWI`, `mathieuWII` and prove them entire in `(z, a, q)`, even or odd, with unit Wronskian. Sections 1.3, 2.2 and 2.3's formula all wait on this.
- **Growth and variation of the discriminant (3.2)**: prove the bound `|Δ(λ) − 2 cos π√λ| ≤ C e^{π|Im √λ|}/|√λ|`, the order `½` and the variation formula for `Δ′`. The growth bounds on `w_I`, `w_II` are in place, and the order argument uses Tau Ceti's Rouché theorem.
- **Stability for Hill's equation (2.5, first clause)**: show that `|Δ(λ)| < 2` gives bounded solutions and `|Δ(λ)| > 2` unbounded ones, for real `λ`. The Floquet pair and the multiplier equation it reads from are now available. The Mathieu clauses need 2.2.
- **Hill's formula (2.3)**: still needed are holomorphic dependence of the infinite determinant on parameters, and the identity `w_I(π; a, q) = 1 − D(a, q)(1 − cos π√a)`. This needs 1.2 and the Fourier-series side of 2.2.
- **Elliptic coordinates (1.4)**: the conformal Laplacian, the separation of the Helmholtz equation and the algebraic forms. This depends only on 1.2 and Mathlib's Laplacian.
