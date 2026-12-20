<!--tauceti-status:v1 {"roadmap":"CyclotomicPolynomialsAndMahlerMeasure","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"at most two odd prime factors (3.2) with the radical rule, the bound for n \u003c 105 (3.3), and the coefficients of Φ₁₀₅ (3.4)","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"changes of variables (6.4), coefficient bounds, Mahler's comparison and Landau's inequality (6.5), and M(P) ≥ 1 for integer P (6.6)","state":"partial"}],"readme_sha":"1d9623e89b4d2190d69ec380d72232110eed36f86fc7674ff6c357cc7f1d858f","roadmap":"CyclotomicPolynomialsAndMahlerMeasure","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: CyclotomicPolynomialsAndMahlerMeasure

This file documents the status of the CyclotomicPolynomialsAndMahlerMeasure roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Four of the six layers are done: the change of index, the discriminants and resultants, the theorems of Schur and Suzuki, and the consequences of Kronecker's theorem. Layer 3 has Migotti's theorem but nothing beyond it. Layer 6 has the several-variable Mahler measure with convergence, multiplicativity and the integrated Jensen formula. It still lacks changes of variables, the coefficient bounds and the integer bound.

### Named results

- **Suzuki's theorem** — every integer is a coefficient of some cyclotomic polynomial `Φₙ`, `n ≥ 1`, at an index within its degree; in particular the coefficients are unbounded ([`Polynomial.exists_coeff_cyclotomic_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Suzuki.html#Polynomial.exists_coeff_cyclotomic_eq)). It rests on [Schur's theorem](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Schur.html#Polynomial.coeff_cyclotomic_prod_of_isGreatest) for the negative values.
- **The discriminant of `Φₙ`** — for every `n`, `Disc(Φₙ) = (−1)^{φ(n)/2} n^{φ(n)} / ∏_{p ∣ n} p^{φ(n)/(p−1)}`, which is the discriminant of the `n`-th cyclotomic field ([`Polynomial.discr_cyclotomic`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Discriminant.html#Polynomial.discr_cyclotomic), [`Polynomial.discr_cyclotomic_eq_numberField_discr`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Discriminant.html#Polynomial.discr_cyclotomic_eq_numberField_discr)).
- **Migotti's theorem** — for primes `p` and `q`, every coefficient of `Φ_{pq}` lies in `{−1, 0, 1}` ([`Polynomial.coeff_cyclotomic_mul_mem`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Migotti.html#Polynomial.coeff_cyclotomic_mul_mem)).
- **Integer polynomials of Mahler measure one** — `f ∈ ℤ[X]` has Mahler measure `1` exactly when `f = ± xᵏ ∏ Φₙ` ([`Polynomial.mahlerMeasure_eq_one_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MahlerMeasure.html#Polynomial.mahlerMeasure_eq_one_iff)).
- **The numbers `2 cos(rπ)`** — a complex number is `2 cos(rπ)` with `r` rational exactly when it is an algebraic integer whose conjugates are all real and lie in `[−2, 2]` ([`TauCeti.exists_eq_two_mul_cos_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/TwoMulCos.html#TauCeti.exists_eq_two_mul_cos_iff)).

### Notable definitions and infrastructure

- **The Mahler measure in several variables** — `log |P|` integrated over the unit torus ([`MvPolynomial.logMahlerMeasure`](https://taucetiproject.org/docs/TauCeti/Analysis/MvPolynomial/MahlerMeasure.html#MvPolynomial.logMahlerMeasure)). The integral [converges for every `P`](https://taucetiproject.org/docs/TauCeti/Analysis/MvPolynomial/MahlerMeasure.html#MvPolynomial.integrableOn_log_norm_eval_torusPoint), because the zeros of `P ≠ 0` on the torus form a null set. This is what every later statement of Layer 6 integrates against.
- **Jensen's formula, integrated** — `m(P)` is the integral over the remaining variables of the one-variable measure of the slice in one variable ([`MvPolynomial.logMahlerMeasure_eq_integral_logMahlerMeasure`](https://taucetiproject.org/docs/TauCeti/Analysis/MvPolynomial/MahlerMeasure/Jensen.html#MvPolynomial.logMahlerMeasure_eq_integral_logMahlerMeasure)). It gives the [leading-coefficient bound](https://taucetiproject.org/docs/TauCeti/Analysis/MvPolynomial/MahlerMeasure/Jensen.html#MvPolynomial.logMahlerMeasure_leadingCoeff_le), the inductive step for both the coefficient bounds and `M(P) ≥ 1`.
- **Kronecker's theorem for the closed disc** — a monic integer polynomial with nonzero constant term and all roots in the closed unit disc is a product of cyclotomic polynomials ([`Polynomial.Monic.exists_eq_prod_cyclotomic_of_norm_le_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MahlerMeasure.html#Polynomial.Monic.exists_eq_prod_cyclotomic_of_norm_le_one)). It is the step from the consumed circle form to the Mahler-measure-one classification.

### Roadmap coverage

The following layers are done:
- **Layer 1:** the rule `Φ₂ₙ(x) = Φₙ(−x)` for odd `n > 1`.
- **Layer 2:** the discriminant in its field, explicit and cleared forms, and the nonnegativity of `Res(Φₙ, g)` for `n ≥ 3`.
- **Layer 4:** the primes lemma, truncation, Schur's and Suzuki's theorems, and the unbounded coefficients.
- **Layer 5:** 5.1 to 5.4.

**Layer 3** is partial. Its first item (3.1), the product formula and Migotti's theorem, is proved. A search of the tree finds none of the rest:
- at most two odd prime factors (3.2), or the radical rule its route uses;
- the bound for `n < 105` (3.3);
- the coefficients of `Φ₁₀₅` (3.4).

**Layer 6** is partial. Its first three items (6.1 to 6.3) are proved, as is the integrated Jensen formula with its bound (6.2). The tree has nothing for:
- renaming or `xᵢ ↦ xᵢ^{aᵢ}` (6.4);
- the coefficient bound, Mahler's comparison with the length, or Landau's inequality in several variables (6.5);
- `M(P) ≥ 1` for integer `P` (6.6).

## The frontier

- **At most two odd prime factors (3.2)** — if `n` has at most two odd prime factors, every coefficient of `Φₙ` lies in `{−1, 0, 1}`. Both inputs, Layer 1 and Migotti's theorem, are now in place. What remains is the radical rule `Φₙ(x) = Φ_r(x^{n/r})` and the reduction. The bound for `n < 105` (3.3) then follows at once.
- **The coefficients of `Φ₁₀₅` (3.4)** — the coefficient `−2` at `x⁷` and `x⁴¹`. This is a kernel computation on the existing [`TauCeti.cyclotomicCoeffs`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Computable.html#TauCeti.cyclotomicCoeffs), independent of everything else.
- **Changes of variables (6.4)** — invariance of `m` under injective renaming and under `xᵢ ↦ xᵢ^{aᵢ}`. This is the prerequisite for 6.5 and 6.6, whose inductions rename a finite type of variables to the form `Option τ`.
- **Integer polynomials (6.6)** — `M(P) ≥ 1` for nonzero `P` with integer coefficients. The leading-coefficient bound is in place, so only the renaming of 6.4 is missing.
- **Coefficient bounds (6.5)** — the binomial bound for `|a_ν|`, the comparison `M ≤ L ≤ 2^{∑dᵢ} M`, and Landau's inequality. These need 6.4, plus Parseval's identity on the torus for Landau's inequality.
