<!--tauceti-status:v1 {"roadmap":"CyclotomicPolynomialsAndMahlerMeasure","to_sha":"51781f97055ac92adb859626970950eefba37125","ts":"2026-12-13T05:56:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the rule Φ₂ₙ(x) = Φₙ(−x) for odd n \u003e 1","state":"untouched"},{"id":"Layer 2","remaining":"the discriminant of Φₙ (2.1) and the nonnegativity of Res(Φₙ, g) for n ≥ 3 (2.2)","state":"untouched"},{"id":"Layer 3","remaining":"Migotti's theorem, at most two odd prime factors, n \u003c 105, and the coefficients of Φ₁₀₅","state":"untouched"},{"id":"Layer 4","remaining":"Suzuki's theorem (4.4) and the unbounded-coefficients corollary","state":"partial"},{"id":"Layer 5","remaining":"the conjugates of 2 cos(rπ) are real and lie in [−2, 2] (5.4)","state":"partial"},{"id":"Layer 6","remaining":"torus point, several-variable Mahler measure and convergence (6.1), then 6.2 onward","state":"untouched"}],"readme_sha":"1d9623e89b4d2190d69ec380d72232110eed36f86fc7674ff6c357cc7f1d858f","roadmap":"CyclotomicPolynomialsAndMahlerMeasure","to_sha":"51781f97055ac92adb859626970950eefba37125"}-->
# Status: CyclotomicPolynomialsAndMahlerMeasure

This file documents the status of the CyclotomicPolynomialsAndMahlerMeasure roadmap up until `51781f9` (2026-12-13T05:56:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Schur's theorem and the main consequences of Kronecker's theorem are proved: the integer polynomials of Mahler measure one are characterized, and so are the algebraic integers that are `2 cos(rπ)`. Layers 4 and 5 each lack one theorem: Suzuki's theorem, and the converse statement about the conjugates of `2 cos(rπ)`. Nothing has landed for the change of index, the discriminants and resultants, Migotti's theorem, or the Mahler measure in several variables.

### Named results

- **Schur's theorem** — for an odd number `t` of primes in which any two sum to more than the largest, `M`, the coefficients of `Φ_{p₁⋯p_t}` at `x^M` and `x^{M−2}` are `1 − t` and `2 − t`, over every ring ([`Polynomial.coeff_cyclotomic_prod_of_isGreatest`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Schur.html#Polynomial.coeff_cyclotomic_prod_of_isGreatest)).
- **Kronecker's theorem for the closed disc** — a monic `f ∈ ℤ[X]` with `f(0) ≠ 0` and all complex roots in the closed unit disc is a product of cyclotomic polynomials `Φₙ`, `n ≥ 1` ([`Polynomial.Monic.exists_eq_prod_cyclotomic_of_norm_le_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MahlerMeasure.html#Polynomial.Monic.exists_eq_prod_cyclotomic_of_norm_le_one)).
- **Integer polynomials of Mahler measure one** — `f ∈ ℤ[X]` has Mahler measure `1` exactly when `f = ± xᵏ ∏ Φₙ` ([`Polynomial.mahlerMeasure_eq_one_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MahlerMeasure.html#Polynomial.mahlerMeasure_eq_one_iff)).
- **Kronecker's theorem for `2 cos(rπ)`** — an algebraic integer whose conjugates are all real and lie in `[−2, 2]` is `2 cos(rπ)` for a rational `r` ([`IsIntegral.exists_eq_two_mul_cos_of_forall_aroots`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/TwoMulCos.html#IsIntegral.exists_eq_two_mul_cos_of_forall_aroots)). It lives under `IsIntegral`, not under the README's `Polynomial.exists_eq_two_mul_cos_of_forall_aroots`.

### Notable definitions and infrastructure

- **The truncation of `Φ_{p₁⋯p_t}`** — through degree `M`, `Φ_{∏ s}(1 − x)` agrees with `1 − ∑_{p ∈ s} x^p` ([`Polynomial.coeff_cyclotomic_prod_mul_one_sub_X`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Schur.html#Polynomial.coeff_cyclotomic_prod_mul_one_sub_X)). The [existence of such prime sets](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Schur.html#Polynomial.exists_primes_schur) of every size makes Schur's theorem usable for every `t`, which is what Suzuki's theorem needs.
- **The Weil lift** — `h ↦ x^g h(x + q/x)` with the powers of `x` cleared ([`TauCeti.weilLift`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Lift.html#TauCeti.weilLift)). It [turns a monic polynomial with real roots in `[−2√q, 2√q]` into a Weil `q`-polynomial](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/RealWeil.html#TauCeti.isWeilPolynomial_weilLift), and at `q = 1` that is the reduction used for `2 cos(rπ)`.
- **From the disc to the circle** — a monic integer polynomial with nonzero constant term and all roots in the closed disc has all its roots on the unit circle ([`Polynomial.norm_eq_one_of_mem_aroots_of_norm_le_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MahlerMeasure.html#Polynomial.norm_eq_one_of_mem_aroots_of_norm_le_one)). This lets the circle form of Kronecker's theorem, which this roadmap consumes, apply to the disc.

### Roadmap coverage

Layer 4 is done except for Suzuki's theorem (4.4) and its corollary on unbounded coefficients. Its primes lemma, truncation and Schur's theorem (4.1–4.3) are proved. Layer 5 is done except for 5.4, the conjugates of `2 cos(rπ)`. A search of the tree finds no `Polynomial.forall_aroots_minpoly_two_mul_cos` or equivalent, so the two-way characterization of the numbers `2 cos(rπ)` is not yet complete. Layers 1, 2, 3 and 6 are untouched. A search of the tree finds no rule `Φ₂ₙ(x) = Φₙ(−x)`, no discriminant of `Φₙ`, no sign of resultants with `Φₙ`, nothing on Migotti, at most two odd prime factors or `Φ₁₀₅`, and no several-variable `MvPolynomial` Mahler measure or torus point.

## The frontier

- **Suzuki's theorem (4.4)** — every integer is a coefficient of some `Φₙ`, with the unbounded-coefficients corollary. Schur's theorem gives every integer `≤ −1`. The positive values need the rule `Φ₂ₙ(x) = Φₙ(−x)` of Layer 1, which is not yet in the tree.
- **The rule `Φ₂ₙ(x) = Φₙ(−x)` (1.1)** — for odd `n > 1`. It needs only Mathlib and unblocks both 3.2 and 4.4.
- **The conjugates of `2 cos(rπ)` (5.4)** — for rational `r`, every complex root of the minimal polynomial of `2 cos(rπ)` is real and lies in `[−2, 2]`. This would close Layer 5 and give the full characterization.
- **Migotti's theorem and `Φ₁₀₅` (3.1, 3.4)** — the product formula for `Φ_{pq}` and coefficients in `{−1, 0, 1}`. `Φ₁₀₅` is a kernel computation on the existing [`TauCeti.cyclotomicCoeffs`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Computable.html#TauCeti.cyclotomicCoeffs). Both are independent of the rest of the roadmap.
- **The Mahler measure in several variables (6.1)** — the torus point, the definition, and the null set of zeros and convergence of the Mahler integral. The rest of Layer 6 builds on these. The supplier [`MvPolynomial.measure_pi_setOfPred_eval_eq_zero`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/MvPolynomialZeroLocus.html#MvPolynomial.measure_pi_setOfPred_eval_eq_zero) is in place.
