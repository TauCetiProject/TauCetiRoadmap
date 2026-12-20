<!--tauceti-status:v1 {"roadmap":"EulerAndNorlundPolynomials","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175","ts":"2026-12-15T13:40:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2–1.5: derivative, translation, difference equation, uniqueness, reflection, alternating sums, multiplication, product formula, Sheffer","state":"partial"},{"id":"Layer 2","remaining":"sech generating function and midpoint value; needs eulerNumber from ClassicalArithmeticCompletion","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"4b04c544e165973f2e4fb6b5a3095e8b4a54404168df69631f0c77f7ae7de33d","roadmap":"EulerAndNorlundPolynomials","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175"}-->
# Status: EulerAndNorlundPolynomials

This file documents the status of the EulerAndNorlundPolynomials roadmap up until `414a5ac` (2026-12-15T13:40:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has just begun. The definition of the Euler polynomials and their generating function are in place, which completes subsection 1.1. The rest of Layer 1 and all of Layers 2–7 have not started: the Euler numbers, the link to Bernoulli polynomials, the Fourier and Dirichlet beta results, the polynomials of order `a`, the Nörlund polynomials and the Stirling formulas.

### Named results

- **The generating function of the Euler polynomials.** Over every commutative `ℚ`-algebra `A` and for `t ∈ A`, `(∑ Eₙ(t) Xⁿ/n!)(e^X + 1) = 2e^{tX}` in `A⟦X⟧`. This is the product form of `2e^{xt}/(eᵗ + 1) = ∑ Eₙ(x) tⁿ/n!` (DLMF 24.2.8), and it is what every later Appell-sequence argument multiplies against ([`Polynomial.euler_generating_function`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EulerPolynomials/Basic.html#Polynomial.euler_generating_function)).
- **The defining recurrence.** `∑_{k≤n} (n choose k) E_k + Eₙ = 2Xⁿ` for all `n`, including `n = 0` (DLMF 24.5.2) ([`Polynomial.sum_range_choose_smul_euler_add`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EulerPolynomials/Basic.html#Polynomial.sum_range_choose_smul_euler_add)).

### Notable definitions and infrastructure

- **The Euler polynomials** `Eₙ ∈ ℚ[X]`, defined by strong recursion and shown to be monic of degree `n`. Every later layer is built on this definition ([`Polynomial.euler`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EulerPolynomials/Basic.html#Polynomial.euler), [`Polynomial.monic_euler`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EulerPolynomials/Basic.html#Polynomial.monic_euler)). The README calls the monicity result `Polynomial.euler_monic`; it landed as `monic_euler`.

### Roadmap coverage

Layer 1 is partial: 1.1 is done, and 1.2–1.5 are not. The tree index has no derivative, translation, difference equation, uniqueness, reflection, alternating-sum, multiplication, product-formula or Sheffer declarations for `euler`. Layers 2–7 are untouched. The index has nothing for `eulerPowerSeries` as the `sech` series, `euler_eq_bernoulli`, the Fourier and Dirichlet beta theorems, `higherOrderBernoulli`, `norlundPolynomial`, `eulerZeroPowerSeries`, `higherOrderEuler` or the Stirling expressions for `Bₙ`. Several Tau Ceti suppliers these layers need are already present: the formal binomial power `PowerSeries.binomialPow` with its exponent laws, the midpoint value `TauCeti.bernoulli_eval_inv_two` and the transfer lemma `TauCeti.bernoulliFun_ratCast`.

## The frontier

- **The Appell property and the difference equation (1.2–1.3).** Prove the derivative `Eₙ′ = n E_{n−1}` and the translation formula from the generating function. Then prove `Eₙ(x + 1) + Eₙ(x) = 2xⁿ`, uniqueness of its solution over `ℚ[X]`, and the reflection `Eₙ(1 − x) = (−1)ⁿ Eₙ(x)`. This needs only Mathlib, and everything later in the roadmap depends on it.
- **Euler polynomials through Bernoulli polynomials (3.1–3.2).** Prove `Eₙ(x) = 2^{n+1}/(n+1)(B_{n+1}((x+1)/2) − B_{n+1}(x/2))` and the value `Eₙ(0)`. Once 1.3 is done, this needs only Mathlib and Tau Ceti suppliers that already exist.
- **The Euler numbers (Layer 2).** Not begun. It is blocked on ClassicalArithmeticCompletion's signed Euler numbers and zigzag numbers: a search of the tree index for `eulerNumber` found nothing.
- **Bernoulli polynomials of order `a` (5.1–5.2).** Start by proving `F^{−1} = (eᵗ − 1)/t` and the reflection of `F^a`, for `F = t/(eᵗ − 1)`. These depend only on Tau Ceti's `binomialPow`, which already exists, so this layer can proceed alongside Layers 1–4.
- **The Sheffer property and non-orthogonality (1.5).** Waits on the Sheffer and orthogonality vocabulary of SpecialFunctionsOrthogonalPolynomialsGeneral; a search of the tree index for `IsSheffer` found nothing.
