<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsLame","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8","ts":"2026-12-29T08:54:21Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the complex singular points (1.1), a solution-level trigonometric form (1.2), the constants e_i and the translation of the Weierstrass form (1.3)","state":"partial"},{"id":"Layer 2","remaining":"the eigenvalue families a^m, b^m with reality, simplicity and growth (2.1); Hill's eigenvalues and the interlacing (2.2)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"indexing by a^j_n, b^j_n and doubly periodic extension (4.1), Fourier series 29.15.1 (4.2), zeros on K to K+iK' (4.3), second solution and indexed duality (4.4)","state":"partial"},{"id":"Layer 5","remaining":"degree and leading coefficient of R, the criterion R(B) = 0 and Hermite–Halphen solutions (5.1); roots of R (5.2), coexistence (5.3), stability (5.4)","state":"partial"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"556a66ee9a55696259b34f242adb73ff460eee9929020f201411a28172733f38","roadmap":"SpecialFunctionsLame","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8"}-->
# Status: SpecialFunctionsLame

This file documents the status of the SpecialFunctionsLame roadmap up until `6eb5ff9` (2026-12-29T08:54:21Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 4 is the most advanced, and partial: the Lamé polynomials have their `2n + 1` eigenvalues, zeros, type-`u` matrix and duality, but nothing ties them to the indexed eigenvalues `a^m_n`, `b^m_n`, which Layer 2 has not enumerated. Layer 5 has begun with Hermite's product, and Layers 1 and 2 are partial. Lamé functions (Layer 3) and ellipsoidal harmonics (Layer 6) have not begun.

### Named results

- **The `2n + 1` Lamé eigenvalues** — for `k ≠ 0` and `k² < 1`, [exactly `2n + 1` values `h`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Lame/Polynomial.html#TauCeti.ncard_setOf_exists_isLamePolynomial) admit a Lamé polynomial of order `n`. Type `(s, c, d)` contributes [exactly `m + 1` of them](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Lame/Polynomial.html#TauCeti.exists_strictMono_range_eq_setOf_isLamePolynomial) when `n = 2m + s + c + d`, and each value belongs to [one type only](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Lame/Polynomial.html#TauCeti.IsLamePolynomial.type_eq), with a single polynomial up to a factor.
- **Stieltjes' theorem on the zeros** — for `0 < k < 1`, the polynomial part `P` has `deg P` simple real zeros in `(0, 1) ∪ (1, k⁻²)` and they satisfy Stieltjes' equations ([`lamePolynomial_zeros`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Lame/Zeros.html#TauCeti.lamePolynomial_zeros)).
- **Stieltjes' electrostatic interpretation** — on the region of DLMF 29.12.12, the product `g` of 29.12.11 attains its maximum at the zeros of `P` and nowhere else ([`lamePolynomial_zeros_maximize`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Lame/Electrostatic.html#TauCeti.lamePolynomial_zeros_maximize)).
- **The duality of Lamé polynomials** — substituting `ξ ↦ (1 − k′²ξ)/k²` swaps the type factors `sn` and `dn` and sends `h` to `n(n + 1) − h` ([`IsLamePolynomial.comp_complementary`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Lame/Duality.html#TauCeti.IsLamePolynomial.comp_complementary)).
- **Hermite's product** — for any period pair and every `B`, [exactly one monic `F` of degree `n`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Lame/Hermite.html#PeriodPair.existsUnique_monic_lameProductOperator_eq_zero) makes `F(℘)` solve the product equation, and the invariant `X′² − 2XX″ + 4(n(n + 1)℘ + B)X²` is [constant](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Lame/Hermite.html#PeriodPair.lameInvariant_lameHermitePoly) for it.

### Notable definitions and infrastructure

- **The Lamé polynomial operator** ([`lamePolynomialOperator`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Lame/Polynomial.html#TauCeti.lamePolynomialOperator)) makes `P` an eigenvector exactly when `sn^s cn^c dn^d P(sn²)` is a Lamé polynomial.
- **Three-term operators and their Jacobi matrices**. For an operator acting on coefficients by a three-term rule, the roots of the truncated matrix's characteristic polynomial are [exactly its polynomial eigenvalues](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/ThreeTermRecurrence/Operator.html#TauCeti.eval_charpoly_jacobiMatrix_eq_zero_iff_exists_polynomial). This drives the exact count.
- **The type-`u` matrix** [`lameUMatrix`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Lame/Matrix.html#TauCeti.lameUMatrix) of DLMF 29.15.2. Its [characteristic polynomial](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Lame/Matrix.html#TauCeti.exists_strictMono_charpoly_lameUMatrix_eq_prod) is `∏(X − H_m)`, with `H_m = 2e_m − 2n(2n + 1)k²` over the type-`u` eigenvalues of order `2n`. (DLMF 29.15.3, 29.15.7), not yet as `a^{2m}_{2n}`.

### Roadmap coverage

**Layer 1 is partial.** Periodicity, the Hill normalization, the Heun form and Dassios's form are done. Missing are the complex singular points (1.1), a solution-level trigonometric form (1.2), and in 1.3 everything beyond the definition of [the Weierstrass-form equation](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Lame/WeierstrassForm.html#PeriodPair.IsLameWeierstrassSolution). **Layer 2 is partial.** It has only the [four boundary characterizations](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Lame/BoundaryProblems.html#TauCeti.deriv_hillWI_lamePotential_eq_zero_iff), not the families `a^m_ν`, `b^m_ν`, Hill's eigenvalues or the interlacing. **Layer 4 is partial.**
- 4.1 is done except the identification with `a^j_n`, `b^j_n` (each eigenvalue is already a root of its type's boundary function) and the doubly periodic extension.
- 4.2 has the type-`u` matrix and its eigenvectors. It lacks the Fourier series 29.15.1; the other seven types are covered only by the general Jacobi-matrix theorem.
- 4.3 is done except the zeros on the segment from `K` to `K + iK′`.
- 4.4 has the polynomial duality, not the second solution, the imaginary transformation or DLMF's indexing.

**Layer 5 is partial.** 5.1 has Hermite's product, the constant invariant, products of solutions and the squared Wronskian. It lacks the degree and leading coefficient of `R`, the criterion for `R(B) = 0` and the Hermite–Halphen solutions. Sections 5.2–5.4 are untouched. **Layers 3 and 6 are untouched.**

## The frontier

- **Hermite's invariant in general (5.1)**: prove that `R` has degree `2n + 1` with leading coefficient `4/((2n − 1)!!)⁴`, and that `R(B) = 0` exactly when a solution has `Λ² = F(℘)`. The `σ`-form of the Hermite–Halphen solutions needs the lattice sigma function of ModularCurvesPartII §1.4a.
- **The Weierstrass form (1.3)**: the constants `e₁ > e₂ > e₃` and the translation `Λ(u) = w(2Ku + iK′)`. Needs SpecialFunctionsJacobiElliptic 2.1, 3.4, 7.1; 5.2 depends on it.
- **The four eigenvalue families (2.1)**: enumerate the roots of `w_I′(K; ·)` and its siblings as `a^{2m}`, `a^{2m+1}`, `b^{2m+1}`, `b^{2m+2}`, real and simple and tending to infinity. This needs SpecialFunctionsMathieu 3.1, and it blocks Layer 3.
- **The indexing in 4.1, 4.2 and 4.4**: once 2.1 exists, use the zero counts to match each type's eigenvalues with `a^j_n`, `b^j_n`. This turns the duality into DLMF 29.3.7–29.3.8.
- **Lamé polynomials in complex `z` (4.3, 4.4)**: the zeros on `K` to `K + iK′` and the second solution both need them.
