<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsLame","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf","ts":"2026-12-22T12:04:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the complex singular points (1.1), a solution-level trigonometric form (1.2), and the Weierstrass form (1.3)","state":"partial"},{"id":"Layer 2","remaining":"the eigenvalue families a^m, b^m with reality, simplicity and growth (2.1); Hill's eigenvalues and the interlacing (2.2)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"identification with a^j_n, b^j_n and the 2n+1 total (4.1), type-u matrix (4.2), zeros on K to K+iK' (4.3), second solution and DLMF-indexed duality (4.4)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"556a66ee9a55696259b34f242adb73ff460eee9929020f201411a28172733f38","roadmap":"SpecialFunctionsLame","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
# Status: SpecialFunctionsLame

This file documents the status of the SpecialFunctionsLame roadmap up until `4439b07` (2026-12-22T12:04:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 4 is the most advanced, and partial: eigenvalues are counted per type, the real zeros are fully described and the duality `k ↔ k′` holds for polynomials, but nothing yet ties them to the Layer 2 eigenvalues `a^m_n`, `b^m_n`, which have not been enumerated. Layer 1 lacks only its complex-analytic parts. Lamé functions (Layer 3), Hermite's solution (Layer 5) and ellipsoidal harmonics (Layer 6) have not begun.

### Named results

- **The eigenvalues of each type** — for `k ≠ 0`, `k² < 1` and order `n = 2m + s + c + d`, exactly `m + 1` distinct real values `h` admit a Lamé polynomial of type `(s, c, d)`. Each one admits a single polynomial up to a factor, and it is of one type only ([`exists_strictMono_range_eq_setOf_isLamePolynomial`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Lame/Polynomial.html#TauCeti.exists_strictMono_range_eq_setOf_isLamePolynomial), [`IsLamePolynomial.type_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Lame/Polynomial.html#TauCeti.IsLamePolynomial.type_eq)).
- **Stieltjes' theorem on the zeros of Lamé polynomials** — for `0 < k < 1`, the polynomial part `P` has `deg P` simple real zeros in `(0, 1) ∪ (1, k⁻²)`. As many of them lie in `(0, 1)` as the Lamé polynomial has zeros in `(0, K)`, and they satisfy Stieltjes' equations (DLMF 29.12.13) ([`lamePolynomial_zeros`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Lame/Zeros.html#TauCeti.lamePolynomial_zeros)).
- **Stieltjes' electrostatic interpretation** — on the region of DLMF 29.12.12, the product `g` of 29.12.11 attains its maximum at the zeros of `P` and nowhere else ([`lamePolynomial_zeros_maximize`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Lame/Electrostatic.html#TauCeti.lamePolynomial_zeros_maximize)).
- **The duality of Lamé polynomials** — substituting `ξ ↦ (1 − k′²ξ)/k²` swaps the type factors `sn` and `dn` and sends eigenvalue `h` to `n(n + 1) − h` ([`IsLamePolynomial.comp_complementary`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Lame/Duality.html#TauCeti.IsLamePolynomial.comp_complementary)). Hence the `i`-th smallest eigenvalue of a type and the `i`-th largest of the dual type sum to `n(n + 1)` ([`lame_eigenvalue_add_eigenvalue_rev`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Lame/Duality.html#TauCeti.lame_eigenvalue_add_eigenvalue_rev)).
- **The four boundary problems** — for `k² < 1`, each of `w_I′(K; h)`, `w_II′(K; h)`, `w_I(K; h)`, `w_II(K; h)` vanishes exactly when Lamé's equation has a nonzero solution of the matching parity and period or antiperiod `2K`, for example [an even solution of period `2K`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Lame/BoundaryProblems.html#TauCeti.deriv_hillWI_lamePotential_eq_zero_iff).

### Notable definitions and infrastructure

- **The Lamé polynomial operator** ([`lamePolynomialOperator`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Lame/Polynomial.html#TauCeti.lamePolynomialOperator)) makes `P` an eigenvector exactly when `sn^s cn^c dn^d P(sn²)` is a Lamé polynomial.
- **Three-term operators and their Jacobi matrices**. For an operator acting on coefficients by a three-term rule, the roots of the truncated matrix's characteristic polynomial are exactly its polynomial eigenvalues ([`eval_charpoly_jacobiMatrix_eq_zero_iff_exists_polynomial`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/ThreeTermRecurrence/Operator.html#TauCeti.eval_charpoly_jacobiMatrix_eq_zero_iff_exists_polynomial)). It drives the exact count.
- **The Hill normalization**. Rescaling by `2K/π` turns Lamé's equation into Hill's equation for a continuous, `π`-periodic potential, with eigenvalue `(2K/π)² h` ([`isHillSolution_lameHillPotential_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Lame/Basic.html#TauCeti.isHillSolution_lameHillPotential_iff)).

### Roadmap coverage

**Layer 1 is partial.** Periodicity, the Hill normalization, the Heun form and Dassios's form are done; missing are the regular singular points in the complex plane (1.1), a solution-level trigonometric form (only the pointwise identity exists), and the Weierstrass form (1.3).

**Layer 2 is partial.** Only the four boundary characterizations are there; missing are the eigenvalues `a^m_ν`, `b^m_ν` with their reality, simplicity and growth, Hill's eigenvalues and the interlacing.

**Layer 4 is partial.**
- In 4.1, the count per type, uniqueness and disjointness across types are done. Missing are the `2n + 1` total as a theorem, the identification with `a^j_n`, `b^j_n` via Table 29.12.1, and the doubly periodic extension.
- 4.2 lacks the type-`u` matrix of DLMF 29.15.2 and its Fourier series.
- 4.3 is done except the matching of zeros in `(1, k⁻²)` with the segment from `K` to `K + iK′`.
- In 4.4, the duality is proved for polynomials, type by type. Missing are the second solution, the imaginary transformation in `z`, and the duality in DLMF's `a^m_n`, `b^m_n` indexing.

**Layers 3, 5 and 6 are untouched.**

## The frontier

- **The four eigenvalue families (2.1)**: enumerate the roots of `w_I′(K; ·)` and its siblings as `a^{2m}`, `a^{2m+1}`, `b^{2m+1}`, `b^{2m+2}`, and prove they are real and simple and tend to infinity. This needs the separated Sturm–Liouville problems of SpecialFunctionsMathieu 3.1. It blocks Layers 3 and 4.
- **The identification in 4.1 and the duality in DLMF form (4.4)**: match each type's eigenvalues with `a^j_n`, `b^j_n` by parity and zero count (Table 29.12.1); the type-by-type duality then becomes DLMF 29.3.7–29.3.8.
- **The type-`u` matrix (4.2)**: specialise the Jacobi-matrix theorem to DLMF 29.15.2 and its roots `H_m = 2a^{2m}_{2n} − ν(ν + 1)k²`.
- **The zeros on `K` to `K + iK′` (4.3)** and **the second solution (4.4)**: both need Lamé polynomials as functions of complex `z`.
- **The Weierstrass form (1.3)**: the constants `e₁ > e₂ > e₃` and the translation `Λ(u) = w(2Ku + iK′)`. This needs SpecialFunctionsJacobiElliptic 2.1, 3.4 and 7.1.
