<!--tauceti-status:v1 {"roadmap":"AnalyticNumberTheoryPartI","to_sha":"faebe01bee4552a699d4676eca129a782bc73317","ts":"2026-12-07T10:52:47Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the corollaries of §0.34: §§0.1, 0.24, 0.31b, then effective Siegel §0.9, §§0.6, 0.18, 0.28 and Siegel–Walfisz §0.32; Rosser–Schoenfeld bounds","state":"partial"},{"id":"Layer 1","remaining":"every section; nearest are the half-interval explicit formula and the Hilbert inequality","state":"partial"},{"id":"Layer 2","remaining":"the Bessel ODE, Eisenstein series, Hecke and Artin continuation, Zaman's bound, Brauer-Siegel","state":"partial"},{"id":"Layer 3","remaining":"the zeta moments, Shiu and Halász bounds, Dickman's asymptotic, the Beurling PNT, Landau–Ramanujan","state":"partial"}],"readme_sha":"0d099093ddd091ef1e976e7bcdc775364249bd1a6a9c83977ba83d18be4643b1","roadmap":"AnalyticNumberTheoryPartI","to_sha":"faebe01bee4552a699d4676eca129a782bc73317"}-->
# Status: AnalyticNumberTheoryPartI

This file documents the status of the AnalyticNumberTheoryPartI roadmap up until `faebe01` (2026-12-07T10:52:47Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The central theorem is proved: the uniform exclusion of Landau–Siegel zeros now stands on top of Layer 0's analytic foundation. None of the consequences it is meant to unlock have begun, among them effective Siegel, the exception-free Landau–Page theorem and Siegel–Walfisz. Layer 3's elementary and definitional sections are largely done, but its mean-value theorems and moments are not. Layers 1 and 2 have only isolated ingredients.

### Named results

- **The uniform exclusion of Landau–Siegel zeros** — there is an absolute `c > 0` with `(1 − β) log q ≥ c` for every real zero `β` of `L(s, χ)` and every primitive nonprincipal quadratic character `χ` of conductor `q`, with no conductors set aside. An imprimitive companion has the level in place of the conductor. The constant is existential in Lean, so its effectivity is not expressed ([`landau_siegel_exclusion`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/Quadratic/LandauSiegel.html#TauCeti.landau_siegel_exclusion)).
- **Green's inert-prime bound** — for `X = q^C` with `3 ∣ C`, the primes with `χ(p) = −1` carry at most `(1 + 1/C)(2/3 + 1/(2C)) log X + O_C(1)` of the Mertens mass. Proved by the determinant method, it is the deep half of the exclusion theorem ([`inert_prime_sum_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/Quadratic/InertPrimeSum/Basic.html#TauCeti.inert_prime_sum_le)).
- **Hadamard's factorization theorem** — a nonzero entire function of order at most `ρ` is `z^m e^(P(z))` times the genus-`⌊ρ⌋` canonical product over its zeros ([`finite_order_hadamard`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Hadamard/FiniteOrder.html#TauCeti.finite_order_hadamard)).
- **The zero-free strip of `ζ`** — `ζ` has no zeros on `Re s ≥ 1 − β/log(|Im s| + 2)` apart from the pole, and there `ζ′/ζ + 1/(s − 1) = O(log(|Im s| + 2))` ([`riemannZeta_deriv_logDeriv_bound`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/RiemannZeta/LogDeriv/RightOfCurve.html#TauCeti.riemannZeta_deriv_logDeriv_bound)).
- **Mertens's third theorem** — `∏_{p≤x} (1 − 1/p)^(−1) = e^γ log x + O(1)` ([`isBigO_prod_primesLE_one_sub_inv_inv_sub_exp_mul_log`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Mertens/Basic.html#TauCeti.isBigO_prod_primesLE_one_sub_inv_inv_sub_exp_mul_log)).

### Notable definitions and infrastructure

- **The Dickman function** [`dickman`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Dickman.html#TauCeti.dickman) is the unique solution of `u ρ′(u) = −ρ(u − 1)`. With `Ψ(x, y)` and Rankin's bound, it sets up the asymptotic `Ψ(x, x^(1/u)) ~ ρ(u) x`.
- **The Halász coefficient class** [`HalaszCoefficientClass`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/HalaszClass/Basic.html#TauCeti.HalaszCoefficientClass) consists of the multiplicative `f` whose `−L′/L` coefficients are bounded by `κΛ`, including `1`, `μ` and `λ`. It is the hypothesis class of the Shiu and Halász bounds.
- **The pretentious distance** [`pretentiousDist`](https://taucetiproject.org/docs/TauCeti/NumberTheory/PretentiousDistance.html#TauCeti.pretentiousDist), with its triangle inequalities, gives the language of Halász's theorem.

### Roadmap coverage

**Layer 0 is partial.** Done: §0.4; §§0.10–0.12 with §§0.11a–0.11d; §§0.14, 0.15, 0.17 (as the Landau–Page two-real-zero inequality) and 0.21–0.23; §0.25 under its finite-range hypothesis; §§0.26, 0.29, 0.33 and 0.33a; and now §0.34 with §§0.34a–0.34c. Partial: §0.30a has the window form and safe heights for `ζ` and a level-uniform local expansion for `L(s, χ)`; §0.31b has the separation from `L(1, χ)` but not yet its uniform gap, which §0.34 now unblocks. Open: everything downstream of §0.34 (§§0.1, 0.6, 0.9, 0.18, 0.24, 0.28, 0.32) and the Rosser–Schoenfeld-type bounds. **Layer 1 is partial, by ingredients only**: a half-interval truncated Perron formula, the mean square of a Dirichlet polynomial expanded into Hilbert forms, and an additive large sieve, with no section complete. **Layer 2 is partial**: the quadratic class-number values at one, §2.1a except the Bessel equation, and the lower Artin conductor with its tame formula; Hecke and Artin continuation, Zaman's bound and Brauer–Siegel are open. **Layer 3 is partial**: §§3.4, 3.5, 3.7, 3.8, 3.10, 3.11, 3.18–3.22, 3.25, 3.27–3.29, 3.35, 3.38–3.40 and 3.43 are done, among others; the moments of `ζ`, Shiu and Halász, Dickman's asymptotic, the Beurling prime number theorem, Landau–Ramanujan and the coprime Möbius sums are open.

## The frontier

- **The exceptional predicate and its emptiness (§§0.1, 0.24, 0.31b)** — with §0.34 in place, the `c`-exceptional predicate is empty at every width up to the exclusion constant, so §0.24 holds vacuously. §0.31b's uniform gap `1 − β ≥ c/log q` is the exclusion theorem read off directly. All three are short corollaries now.
- **Effective Siegel (§0.9)** — `L(1, χ) ≥ c/log q`, hence `L(1, χ) ≥ c_ε q^(−ε)`. It still needs the conductor-uniform zero-free region of ZerosOfLFunctions 6.3–6.4 through §0.30, and the local expansion of §0.30a, which is only partly in.
- **The exception-free prime estimates (§§0.6, 0.18, 0.28, 0.32)** — the Landau–Page theorem, the character prime-number estimate and Siegel–Walfisz. They need the same conductor-uniform region; Siegel–Walfisz comes through §0.18.
- **The half-interval explicit formula and Hilbert inequality (§§1.4, 1.5a)** — the Perron pieces and the reduction to the cosecant form are in. The contour shift with the zero-weight sum of §1.4d, and the cosecant bound itself, remain.
- **Dickman's asymptotic and the Halász mean bound (§§3.34, 3.33)** — the definitions are in place; the analytic estimates remain.
