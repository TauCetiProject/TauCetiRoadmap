<!--tauceti-status:v1 {"roadmap":"AnalyticNumberTheoryPartI","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4","ts":"2026-12-06T04:36:03Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"assemble §0.34, then §§0.1, 0.6, 0.9, 0.18, 0.24, 0.28, 0.32; the explicit Rosser–Schoenfeld-type bounds","state":"partial"},{"id":"Layer 1","remaining":"every section; nearest are the half-interval explicit formula and the Hilbert inequality","state":"partial"},{"id":"Layer 2","remaining":"the Bessel ODE, Eisenstein series, Hecke and Artin continuation, Zaman's bound, Brauer-Siegel","state":"partial"},{"id":"Layer 3","remaining":"the zeta moments, Shiu and Halász bounds, Dickman's asymptotic, the Beurling PNT, Landau–Ramanujan","state":"partial"}],"readme_sha":"459048064e44fb179a7e9b77f363baa2a8b0fe324f3005f261ba9f48723c58bf","roadmap":"AnalyticNumberTheoryPartI","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4"}-->
# Status: AnalyticNumberTheoryPartI

This file documents the status of the AnalyticNumberTheoryPartI roadmap up until `c84fe6f` (2026-12-06T04:36:03Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Both ingredients of the central theorem are now proved, but the exclusion of Landau–Siegel zeros that combines them is not yet stated, and none of its consequences have begun. Layer 0's analytic foundation is done. Layer 3's elementary and definitional sections are largely done, but not its mean-value theorems or moments. Layers 1 and 2 have only isolated ingredients.

### Named results

- **Green's inert-prime bound** — for a primitive nonprincipal quadratic character of conductor `q` and `X = q^C` with `3 ∣ C`, the primes with `χ(p) = −1` carry at most `(1 + 1/C)(2/3 + 1/(2C)) log X + O_C(1)` of the Mertens mass, under three quarters for large `C` (determinant method; [`inert_prime_sum_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/Quadratic/InertPrimeSum/Basic.html#TauCeti.inert_prime_sum_le)).
- **Landau's deduction** — a real zero `β` of `L(s, χ)` leaves at most `A(log N + (1 − β)(log X)²)` of the weight `Σ log p/p` to the primes with `χ(p) = 1` ([`exists_sum_primesLE_filter_eq_one_log_div_le_of_LFunction_eq_zero`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/LFunction/PrimeBias.html#DirichletCharacter.exists_sum_primesLE_filter_eq_one_log_div_le_of_LFunction_eq_zero)).
- **Hadamard's factorization theorem** — a nonzero entire function of order at most `ρ` is `z^m e^(P(z))` times the genus-`⌊ρ⌋` canonical product over its zeros ([`finite_order_hadamard`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Hadamard/FiniteOrder.html#TauCeti.finite_order_hadamard)).
- **The zero-free strip of `ζ`** — `ζ` has no zeros on `Re s ≥ 1 − β/log(|Im s| + 2)` apart from the pole, and there `ζ′/ζ + 1/(s − 1) = O(log(|Im s| + 2))` ([`riemannZeta_deriv_logDeriv_bound`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/RiemannZeta/LogDeriv/RightOfCurve.html#TauCeti.riemannZeta_deriv_logDeriv_bound)).
- **Mertens's third theorem** — `∏_{p≤x} (1 − 1/p)^(−1) = e^γ log x + O(1)` ([`isBigO_prod_primesLE_one_sub_inv_inv_sub_exp_mul_log`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Mertens/Basic.html#TauCeti.isBigO_prod_primesLE_one_sub_inv_inv_sub_exp_mul_log)).

### Notable definitions and infrastructure

- **The Dickman function** [`dickman`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Dickman.html#TauCeti.dickman) is the unique solution of `u ρ′(u) = −ρ(u − 1)`. With `Ψ(x, y)` and Rankin's bound, it prepares the asymptotic `Ψ(x, x^(1/u)) ~ ρ(u) x`.
- **The Halász coefficient class** [`HalaszCoefficientClass`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/HalaszClass/Basic.html#TauCeti.HalaszCoefficientClass) holds the multiplicative `f` with `−L′/L` coefficients bounded by `κΛ`, including `1`, `μ` and `λ`. It is the hypothesis class of the Shiu and Halász bounds.
- **The pretentious distance** [`pretentiousDist`](https://taucetiproject.org/docs/TauCeti/NumberTheory/PretentiousDistance.html#TauCeti.pretentiousDist) comes with its triangle inequalities, the language of Halász's theorem.

### Roadmap coverage

**Layer 0 is partial.** Done:
- §0.4
- §§0.10–0.12 with §§0.11a–0.11d
- §§0.14, 0.15, 0.17 (as the Landau–Page two-real-zero inequality) and 0.21–0.23
- §0.25, under its finite-range hypothesis
- §§0.26, 0.29, 0.33 and 0.33a
- §§0.34a–0.34c

Partial:
- §0.30a has the window form and safe heights for `ζ`, and a level-uniform local expansion for `L(s, χ)`.
- §0.31b has the separation from `L(1, χ)`, built on the near-one derivative bound of §0.31a, but its uniform gap waits on §0.34.

Open: §0.34 itself, everything downstream of it (§§0.1, 0.6, 0.9, 0.18, 0.24, 0.28, 0.32), and the Rosser–Schoenfeld-type bounds.

**Layer 1 is partial, by ingredients only.** It has a half-interval truncated Perron formula, the mean square of a Dirichlet polynomial expanded into Hilbert forms, and an additive large sieve. No section is complete.

**Layer 2 is partial.** It has the quadratic class-number values at one, §2.1a except the Bessel equation, and the lower Artin conductor with its tame formula. Hecke and Artin continuation, Zaman's bound and Brauer–Siegel are open.

**Layer 3 is partial.** Done, among others, are §§3.4, 3.5, 3.7, 3.8, 3.10, 3.11, 3.18–3.22, 3.25, 3.27–3.29, 3.35, 3.38–3.40 and 3.43. Open: the moments of `ζ`, Shiu and Halász, Dickman's asymptotic, the Beurling prime number theorem, Landau–Ramanujan and the coprime Möbius sums.

## The frontier

- **The exclusion theorem (§0.34)** — combine the split-prime and inert-prime bounds at `X = q^C`, and below the threshold use the gap `1 − β ≥ log φ/(512 N)` ([`div_level_le_one_sub_of_LFunction_eq_zero`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/Quadratic/RealZero.html#DirichletCharacter.div_level_le_one_sub_of_LFunction_eq_zero)). Every ingredient appears to be present.
- **Effective Siegel and its relatives (§§0.1, 0.6, 0.9, 0.24)** — these follow from §0.34 and the conductor-uniform zero-free region of ZerosOfLFunctions 6.3–6.4, through §0.30.
- **The half-interval explicit formula (§1.4)** — the Perron pieces and local expansions are in. The contour shift through the functional equation and the zero-weight sum of §1.4d remain.
- **The weighted Hilbert inequality (§1.5a)** — the reduction to the cosecant form is proved. The cosecant bound itself remains, and it completes §1.5.
- **Dickman's asymptotic and the Halász mean bound (§§3.34, 3.33)** — the definitions are in place. The analytic estimates remain.
