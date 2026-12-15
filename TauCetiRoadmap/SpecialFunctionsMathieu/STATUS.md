<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsMathieu","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1","ts":"2026-12-10T22:04:01Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the conformal-Laplacian formula and the classification of the singular points of DLMF 28.2.2 (1.4)","state":"partial"},{"id":"Layer 2","remaining":"Mathieu Floquet solutions (2.2), Hill's formula (2.3), Ince's theorem (2.4), Mathieu clauses of stability (2.5)","state":"partial"},{"id":"Layer 3","remaining":"order, variation formula and band monotonicity of Δ (3.2); Sturm–Liouville problems (3.1); eigenvalues, a_n, b_n, band functions (3.3–3.5)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"dd6bd8ffa8ec2d5612fb1b6470b52f707998e7741eae62b4fdfbd89f5b2b7236","roadmap":"SpecialFunctionsMathieu","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1"}-->
# Status: SpecialFunctionsMathieu

This file documents the status of the SpecialFunctionsMathieu roadmap up until `fd6b18a` (2026-12-10T22:04:01Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done apart from two items in 1.4. Mathieu's equation now has entire solutions in `(z, a, q)` with their symmetries, and the elliptic-coordinate separation is in. For Hill's equation, Floquet theory and the stability dichotomy are complete. Mathieu's own Floquet theory, Hill's formula and Ince's theorem have not started. Of the spectral theory, only the growth bound for the discriminant exists, and Layers 4 to 8 are untouched.

### Named results

- **Stability of Hill's equation**: for a continuous `π`-periodic potential, every solution is bounded on `ℝ` exactly when `Δ(λ)` is real with `|Δ(λ)| < 2`, or the monodromy matrix is `±I` ([`forall_hillSolution_isBounded_range_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Hill/Stability.html#TauCeti.forall_hillSolution_isBounded_range_iff)). Outside `[−2, 2]` every nontrivial solution is unbounded.
- **Floquet's theorem for Hill's equation**: a nontrivial solution with `w(x + π) = e^{iπν} w(x)` exists exactly when `2 cos πν = Δ(λ)` ([`exists_hillFloquet_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Hill/Floquet.html#TauCeti.exists_hillFloquet_iff)). The monodromy matrix has determinant one ([`det_hillMonodromy`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Hill/Floquet.html#TauCeti.det_hillMonodromy)).
- **Existence and uniqueness for Mathieu's equation**: for all complex `a, q` and Cauchy data at any point there is a unique entire solution ([`existsUnique_isMathieuSolution`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Mathieu/BasicSolutions.html#TauCeti.existsUnique_isMathieuSolution)), and it is entire jointly in `(z, a, q)` ([`exists_analyticOnNhd_isMathieuSolution`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Mathieu/BasicSolutions.html#TauCeti.exists_analyticOnNhd_isMathieuSolution)).
- **Separation of the Helmholtz equation in elliptic coordinates**: if `X` solves the modified equation and `Θ` solves Mathieu's, then `F(ξ + iη) = X(ξ)Θ(η)` satisfies `ΔF + 4q |sinh(ξ + iη)|² F = 0` ([`laplacian_mul_mathieu`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Mathieu/EllipticCoordinates.html#TauCeti.laplacian_mul_mathieu)). The Helmholtz equation follows ([`laplacian_add_sq_mul_of_mathieu`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Mathieu/EllipticCoordinates.html#TauCeti.laplacian_add_sq_mul_of_mathieu)).
- **Growth of the Hill discriminant**: `Δ` is entire and `|Δ(λ) − 2 cos π√λ| ≤ C e^{π|Im √λ|}/|√λ|` for `|λ| ≥ 1` ([`hillDiscriminant_growth`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Hill/Discriminant.html#TauCeti.hillDiscriminant_growth)). This is the estimate that the eigenvalue counting of 3.3 rests on.

### Notable definitions and infrastructure

- **The Mathieu basic solutions** [`mathieuWI`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Mathieu/BasicSolutions.html#TauCeti.mathieuWI) and [`mathieuWII`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Mathieu/BasicSolutions.html#TauCeti.mathieuWII) are even and odd with unit Wronskian. They satisfy the translation and half-period identities DLMF 28.2.7–28.2.13, and `w_I(π; a, q)` is an entire function of `(a, q²)` ([`exists_analyticOnNhd_mathieuWI_pi_eq_comp_sq`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Mathieu/Translations.html#TauCeti.exists_analyticOnNhd_mathieuWI_pi_eq_comp_sq)). Mathieu's Floquet theory and Hill's formula both read off `w_I(π)`.
- **The Hill monodromy matrix and discriminant**, [`hillMonodromy`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Hill/Floquet.html#TauCeti.hillMonodromy) and [`hillDiscriminant`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Hill/Floquet.html#TauCeti.hillDiscriminant), carry Floquet theory, stability and the coming spectral theory of Layer 3.
- **Infinite determinants**: if a matrix on `ℤ × ℤ` has absolutely summable entries, the truncated determinants of `1 + B` converge to the sum of its principal minors ([`tendsto_det_one_add_of_summable`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/InfiniteDeterminant.html#TauCeti.tendsto_det_one_add_of_summable)). This is the convergence half of Hill's determinant.

### Roadmap coverage

**Layer 1** is partial but nearly done. Sections 1.1–1.3 are complete. Section 1.4 has the separation, the Helmholtz equation, the correspondence `w(z) ↔ w(iz)` with the modified equation, and the three algebraic forms. Still missing are the general conformal-Laplacian formula and the classification of the singular points of DLMF 28.2.2.

**Layer 2** is partial. Section 2.1 is done, and 2.5 is done for Hill's equation, but its Mathieu clauses are still open. Section 2.3 has only the auxiliary infinite-determinant theorem, and 2.2 and 2.4 are untouched.

**Layer 3** is partial. It has only the growth clause of 3.2. The order `½`, the variation formula and band monotonicity are still open, and sections 3.1, 3.3, 3.4 and 3.5 are untouched.

**Layers 4–8** are untouched.

## The frontier

- **Floquet solutions of Mathieu's equation (2.2)**: prove that `w(z + π) = e^{iπν} w(z)` has a nontrivial solution iff `cos πν = w_I(π; a, q)`, the structure of the roots `ν`, and the convergent Fourier series with the three-term recurrence. Everything it needs from 1.2, 1.3 and 2.1 is now in place. The Mathieu clauses of 2.5, Ince's theorem (2.4) and Hill's formula all wait on it.
- **Order and variation of the discriminant (3.2)**: prove the order `½`, the formula for `Δ′` and the band monotonicity. The growth bound is now available. The counting of periodic and antiperiodic eigenvalues in 3.3 then needs Tau Ceti's Rouché theorem.
- **Hill's formula (2.3)**: needs holomorphic dependence of the infinite determinant on parameters and the identity `w_I(π; a, q) = 1 − D(a, q)(1 − cos π√a)`. It depends on 2.2.
- **Separated Sturm–Liouville problems (3.1)**: real, simple eigenvalues with Sturm's zero count via the Prüfer angle. The README makes this depend on SpecialFunctionsBessel's Sturm comparison theorem.
- **The rest of 1.4**: the conformal Laplacian `Δ(f ∘ φ) = |φ′|² (Δf) ∘ φ` and the singular points of DLMF 28.2.2. The singular-point classification needs AsymptoticExpansions §10.3.
