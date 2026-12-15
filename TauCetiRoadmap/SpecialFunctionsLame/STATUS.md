<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsLame","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772","ts":"2026-12-13T22:06:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the complex singular points (1.1), a solution-level trigonometric form (1.2), and the Weierstrass form (1.3)","state":"partial"},{"id":"Layer 2","remaining":"the eigenvalue families a^m, b^m with reality, simplicity and growth (2.1); Hill's eigenvalues and the interlacing (2.2)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"exact count and 2n+1 eigenvalues (4.1), tridiagonal matrices (4.2), zeros on K to K+iK' and electrostatics (4.3), duality (4.4)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"556a66ee9a55696259b34f242adb73ff460eee9929020f201411a28172733f38","roadmap":"SpecialFunctionsLame","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772"}-->
# Status: SpecialFunctionsLame

This file documents the status of the SpecialFunctionsLame roadmap up until `ef762a2` (2026-12-13T22:06:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is partial but nearly complete: only the complex singular points and the Weierstrass form are missing. Layers 2 and 4 are partial: the four boundary problems are characterized, but the eigenvalues have not been enumerated, and the Lamé polynomials have their definition, a count bound and Stieltjes' zero theorem. Lamé functions (Layer 3), Hermite's solution (Layer 5) and ellipsoidal harmonics (Layer 6) have not begun.

### Named results

- **Stieltjes' theorem on the zeros of Lamé polynomials** — for `0 < k < 1`, the polynomial part `P` of a Lamé polynomial has `deg P` simple real zeros in `(0, 1) ∪ (1, k⁻²)`. As many of them lie in `(0, 1)` as the Lamé polynomial has zeros in `(0, K)`, and they satisfy Stieltjes' equations (DLMF 29.12.13) ([`lamePolynomial_zeros`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Lame/Zeros.html#TauCeti.lamePolynomial_zeros)).
- **Lamé polynomials as eigenvectors** — `sn^s cn^c dn^d P(sn²)` is a Lamé polynomial of order `n` exactly when `2 deg P + s + c + d = n` and `P` is an eigenvector of an explicit operator on `ℝ[X]` ([`isLamePolynomial_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Lame/Polynomial.html#TauCeti.isLamePolynomial_iff)). Hence each type has at most `(n − s − c − d)/2 + 1` eigenvalues ([`ncard_setOf_isLamePolynomial_le`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Lame/Polynomial.html#TauCeti.ncard_setOf_isLamePolynomial_le)).
- **The four boundary problems for Lamé's equation** — for `k² < 1`, each of `w_I′(K; h)`, `w_II′(K; h)`, `w_I(K; h)`, `w_II(K; h)` vanishes exactly when the equation has a nonzero solution of the matching parity and period or antiperiod `2K`, for example [an even solution of period `2K`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Lame/BoundaryProblems.html#TauCeti.deriv_hillWI_lamePotential_eq_zero_iff).
- **The Hill normalization** — rescaling the argument by `2K/π` turns Lamé's equation into Hill's equation for a continuous, `π`-periodic potential, with eigenvalue `(2K/π)² h` ([`isHillSolution_lameHillPotential_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Lame/Basic.html#TauCeti.isHillSolution_lameHillPotential_iff)).
- **Dassios's form of Lamé's equation** — a `C²` solution `E` of Dassios's (2.63) gives the solution `E(h₃ sn(z, k))` of Lamé's equation with `k = h₃/h₂` and `h = B/h₂²`. This is the bridge from ellipsoidal coordinates ([`lame_dassios_form`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Lame/Basic.html#TauCeti.lame_dassios_form)).

### Notable definitions and infrastructure

- **The Lamé potential** `−ν(ν + 1) k² sn²` ([`lamePotential`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Lame/Basic.html#TauCeti.lamePotential)) is continuous, even, symmetric about `K` and [`2K`-periodic](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Lame/Basic.html#TauCeti.lamePotential_periodic_two_mul_legendreK).
- **The Lamé polynomial operator** ([`lamePolynomialOperator`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Lame/Polynomial.html#TauCeti.lamePolynomialOperator)) and [`IsLamePolynomial`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Lame/Polynomial.html#TauCeti.IsLamePolynomial) turn all of Layer 4 into finite-dimensional linear algebra.
- **The reflection principle for Hill's equation**. For an even, `2c`-periodic potential, every even solution is a multiple of `w_I` and every odd solution a multiple of `w_II`. The vanishing of `w_I′(c)` and its three siblings then [detects solutions with the corresponding symmetry](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Hill/Reflection.html#TauCeti.deriv_hillWI_eq_zero_iff). This is the general form behind the Lamé boundary problems.

### Roadmap coverage

**Layer 1 is partial.** In 1.1, periodicity and the Hill normalization are done, but the regular singular points in the complex plane are not. In 1.2, the algebraic (Heun) form ([`lame_algebraic_form_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Lame/AlgebraicForm.html#TauCeti.lame_algebraic_form_iff)) and Dassios's form are done, and the trigonometric form is done pointwise only. The Weierstrass form (1.3) is untouched.

**Layer 2 is partial.** The four boundary conditions are characterized by solutions with the right parity and period, but nothing else in 2.1 or 2.2 has landed: no eigenvalues `a^m_ν`, `b^m_ν` with their enumeration, reality, simplicity or growth, no Hill eigenvalue identification and no interlacing.

**Layer 3 is untouched.**

**Layer 4 is partial.** In 4.1 there are the definition, the eigenvector criterion, the upper bound per type and the order-one examples. The main bullet of 4.3 is done. The tridiagonal matrices (4.2) and the duality `k ↔ k′` (4.4) are untouched.

**Layers 5 and 6 are untouched.**

## The frontier

- **The `2n + 1` eigenvalues (4.1)**: the exact count `(n − s − c − d)/2 + 1` per type (only `≤` is proved), distinctness across the eight types, and the identification with `a^j_n`, `b^j_n`. The identification needs the Layer 2 eigenvalues.
- **The four eigenvalue families (2.1)**: enumerate the roots of `w_I′(K; ·)` and the others as `a^{2m}`, `a^{2m+1}`, `b^{2m+1}`, `b^{2m+2}`, and prove they are real, simple and tend to infinity. The boundary characterizations and the Hill normalization are in place. This needs the separated Sturm–Liouville problems of SpecialFunctionsMathieu 3.1.
- **The rest of Stieltjes' theorem (4.3)**: match the zeros of `P` in `(1, k⁻²)` with the zeros on the segment from `K` to `K + iK′`, and prove the electrostatic maximum characterization (DLMF 29.12.10–29.12.12).
- **The Weierstrass form (1.3)**: the constants `e₁ > e₂ > e₃` and the translation `Λ(u) = w(2Ku + iK′)`. This needs SpecialFunctionsJacobiElliptic 2.1, 3.4 and 7.1.
- **Lamé functions `Ec`, `Es` (3.1)**: normalization, symmetries, zero counts and orthogonality. These follow once 2.1 is in place.
