<!--tauceti-status:v1 {"roadmap":"CyclotomicPolynomialsAndMahlerMeasure","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6","ts":"2026-12-25T02:19:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"}],"readme_sha":"1d9623e89b4d2190d69ec380d72232110eed36f86fc7674ff6c357cc7f1d858f","roadmap":"CyclotomicPolynomialsAndMahlerMeasure","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6"}-->
# Status: CyclotomicPolynomialsAndMahlerMeasure

This file documents the status of the CyclotomicPolynomialsAndMahlerMeasure roadmap up until `5d07c80` (2026-12-25T02:19:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All six layers are done. The last two closed in this window: the small cyclotomic polynomials up to `Φ₁₀₅`, and the inequalities for the Mahler measure in several variables (coefficient bounds, Mahler's comparison, Landau's inequality, and `M(P) ≥ 1` for integer `P`). Every named target of the README is in the tree. One name differs from the README's: the substitution `xᵢ ↦ xᵢ^{aᵢ}` is stated with `aeval` rather than `bind₁`.

### Named results

- **Suzuki's theorem** — every integer is a coefficient of some cyclotomic polynomial `Φₙ`, so the coefficients are unbounded ([`Polynomial.exists_coeff_cyclotomic_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Suzuki.html#Polynomial.exists_coeff_cyclotomic_eq)). It rests on [Schur's theorem](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Schur.html#Polynomial.coeff_cyclotomic_prod_of_isGreatest).
- **The small cyclotomic polynomials** — if `n` has at most two odd prime factors, every coefficient of `Φₙ` lies in `{−1, 0, 1}` ([`Polynomial.coeff_cyclotomic_mem_of_card_odd_primeFactors_le_two`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/SmallCoefficients.html#Polynomial.coeff_cyclotomic_mem_of_card_odd_primeFactors_le_two)). This extends Migotti's theorem for `Φ_{pq}`. In particular the bound holds for `n < 105`, while [`Φ₁₀₅`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/SmallCoefficients.html#Polynomial.coeff_cyclotomic_105) has the coefficient `−2` at `x⁷` and `x⁴¹`.
- **The discriminant of `Φₙ`** — for every `n`, `Disc(Φₙ) = (−1)^{φ(n)/2} n^{φ(n)} / ∏_{p ∣ n} p^{φ(n)/(p−1)}`, which is the discriminant of the `n`-th cyclotomic field ([`Polynomial.discr_cyclotomic`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Discriminant.html#Polynomial.discr_cyclotomic)).
- **Integer polynomials of Mahler measure one** — `f ∈ ℤ[X]` has Mahler measure `1` exactly when `f = ± xᵏ ∏ Φₙ` ([`Polynomial.mahlerMeasure_eq_one_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MahlerMeasure.html#Polynomial.mahlerMeasure_eq_one_iff)). With it comes the characterization of the numbers [`2 cos(rπ)`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/TwoMulCos.html#TauCeti.exists_eq_two_mul_cos_iff) as the algebraic integers whose conjugates are all real and lie in `[−2, 2]`.
- **Mahler's comparison with the length** — in any number of variables, `M(P) ≤ L(P) ≤ 2^{d₁+⋯+d_k} M(P)`, with `L(P)` the sum of the absolute values of the coefficients ([`MvPolynomial.mahlerMeasure_le_sum_norm_coeff_le`](https://taucetiproject.org/docs/TauCeti/Analysis/MvPolynomial/MahlerMeasure/CoeffBound.html#MvPolynomial.mahlerMeasure_le_sum_norm_coeff_le)). Its companions are [Landau's inequality](https://taucetiproject.org/docs/TauCeti/Analysis/MvPolynomial/MahlerMeasure/Landau.html#MvPolynomial.mahlerMeasure_le_sqrt_sum_sq_norm_coeff) `M(P) ≤ ‖P‖₂` and the [bound `M(P) ≥ 1`](https://taucetiproject.org/docs/TauCeti/Analysis/MvPolynomial/MahlerMeasure/Integer.html#MvPolynomial.one_le_mahlerMeasure_map_int) for nonzero integer `P`.

### Notable definitions and infrastructure

- **The Mahler measure in several variables** — the integral of `log |P|` over the unit torus ([`MvPolynomial.logMahlerMeasure`](https://taucetiproject.org/docs/TauCeti/Analysis/MvPolynomial/MahlerMeasure.html#MvPolynomial.logMahlerMeasure)). The integral [converges for every `P`](https://taucetiproject.org/docs/TauCeti/Analysis/MvPolynomial/MahlerMeasure.html#MvPolynomial.integrableOn_log_norm_eval_torusPoint), and the measure is multiplicative and agrees with Mathlib's in one variable.
- **Jensen's formula, integrated** — `m(P)` is the average of the one-variable measures of the slices in one variable ([`MvPolynomial.logMahlerMeasure_eq_integral_logMahlerMeasure`](https://taucetiproject.org/docs/TauCeti/Analysis/MvPolynomial/MahlerMeasure/Jensen.html#MvPolynomial.logMahlerMeasure_eq_integral_logMahlerMeasure)). It drives every induction on the number of variables: the leading-coefficient bound, the coefficient bound and `M(P) ≥ 1`.
- **Changes of variables** — `m` is invariant under [injective renaming](https://taucetiproject.org/docs/TauCeti/Analysis/MvPolynomial/MahlerMeasure/ChangeOfVariables.html#MvPolynomial.logMahlerMeasure_rename), which lets those inductions bring any finite set of variables to the form `Option τ`. It is also invariant under [`xᵢ ↦ xᵢ^{aᵢ}`](https://taucetiproject.org/docs/TauCeti/Analysis/MvPolynomial/MahlerMeasure/ChangeOfVariables.html#MvPolynomial.logMahlerMeasure_aeval_X_pow) with every `aᵢ ≥ 1`, proved through the Haar measure of the torus `(ℝ/ℤ)^σ`.

### Roadmap coverage

All layers are done:
- **Layer 1:** the rule `Φ₂ₙ(x) = Φₙ(−x)` for odd `n > 1`.
- **Layer 2:** the discriminants and the resultant signs.
- **Layer 3:** Migotti's theorem, two odd prime factors, `n < 105`, and `Φ₁₀₅`.
- **Layer 4:** Schur and Suzuki.
- **Layer 5:** the consequences of Kronecker's theorem.
- **Layer 6:** items 6.1 to 6.6.

The radical rule `Φₙ(x) = Φ_r(x^{n/r})` is a step of the route of 3.2 rather than a target, and the tree has no documented declaration for it.

## The frontier

- **Matching the README's names** — the power substitution of 6.4 is [`MvPolynomial.logMahlerMeasure_aeval_X_pow`](https://taucetiproject.org/docs/TauCeti/Analysis/MvPolynomial/MahlerMeasure/ChangeOfVariables.html#MvPolynomial.logMahlerMeasure_aeval_X_pow), not the README's `logMahlerMeasure_bind₁_X_pow`. Kronecker's theorem for `2 cos(rπ)` sits under `IsIntegral.` rather than `Polynomial.`. Aliases, or an update to the README, would bring the two into line.
- **The height bound** — the README's prose corollary `M(P) ≤ L(P) ≤ (∏ (dᵢ + 1)) H(P)` is not a target. A search of the tree finds no declaration for it, so it would be a short addition on top of Mahler's comparison.
- **Downstream work** — Lehmer's problem, Salem and Pisot numbers, Dobrowolski's bound and Smyth's theorem are owned by ClassicalArithmeticCompletion, not by this roadmap. They can now build on the Mahler-measure-one classification and the several-variable measure.
