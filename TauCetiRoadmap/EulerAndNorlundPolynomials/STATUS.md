<!--tauceti-status:v1 {"roadmap":"EulerAndNorlundPolynomials","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.5: the Sheffer property and non-orthogonality, waiting on IsSheffer from SpecialFunctionsOrthogonalPolynomialsGeneral","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"bernoulli_eval_inv_four (3.2) and eulerNumber_two_mul_eq_sum_bernoulli (3.3)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"7.2: the shifted Stirling formula through Nörlund polynomials, after 5.3","state":"partial"}],"readme_sha":"4b04c544e165973f2e4fb6b5a3095e8b4a54404168df69631f0c77f7ae7de33d","roadmap":"EulerAndNorlundPolynomials","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: EulerAndNorlundPolynomials

This file documents the status of the EulerAndNorlundPolynomials roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The basic theory of the Euler polynomials and the Euler numbers is in place. That covers Layer 1 apart from the Sheffer property and all of Layer 2. Layers 3 and 7 are partial: each has its main formulas but lacks a few corollaries. The analytic layer (Fourier series, Dirichlet beta values, growth) and both families of order `a` have not begun.

### Named results

- **The difference equation and its uniqueness** — `Eₙ(x + 1) + Eₙ(x) = 2xⁿ`, and it has only one solution in `ℚ[X]`. This is the engine behind the reflection `Eₙ(1 − x) = (−1)ⁿ Eₙ(x)` and the multiplication theorems ([`Polynomial.euler_comp_X_add_one_add`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EulerPolynomials/Difference.html#Polynomial.euler_comp_X_add_one_add), [`Polynomial.eq_euler_of_comp_X_add_one_add`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EulerPolynomials/Difference.html#Polynomial.eq_euler_of_comp_X_add_one_add)).
- **The multiplication theorems** — for odd `m`, `Eₙ(mx) = mⁿ ∑_{k<m} (−1)^k Eₙ(x + k/m)`. For even `m`, `Eₙ(mx)` is instead an alternating sum of `B_{n+1}(x + k/m)` (DLMF 24.4.19–20) ([`Polynomial.euler_comp_mul_of_odd`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EulerPolynomials/Multiplication.html#Polynomial.euler_comp_mul_of_odd), [`Polynomial.euler_comp_mul_of_even`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EulerPolynomials/Bernoulli.html#Polynomial.euler_comp_mul_of_even)).
- **Euler polynomials through Bernoulli polynomials** — `Eₙ(x) = 2^{n+1}/(n+1) (B_{n+1}((x+1)/2) − B_{n+1}(x/2))`, which gives the value `Eₙ(0) = −2(2^{n+1} − 1) B_{n+1}/(n+1)` ([`Polynomial.euler_eq_bernoulli`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EulerPolynomials/Bernoulli.html#Polynomial.euler_eq_bernoulli), [`Polynomial.euler_eval_zero`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EulerPolynomials/Bernoulli.html#Polynomial.euler_eval_zero)).
- **The Euler numbers at the midpoint** — `𝐄ₙ = 2ⁿ Eₙ(1/2)`. This identifies the signed Euler numbers with the values of the polynomials and leads to the expansion at `1/2` and the sums of products of Euler numbers ([`TauCeti.eulerNumber_eq_two_pow_mul_euler_eval`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EulerPolynomials/EulerNumbers.html#TauCeti.eulerNumber_eq_two_pow_mul_euler_eval)).
- **Bernoulli numbers through Stirling numbers** — `Bₙ = ∑_k (−1)^k k!/(k+1) S(n, k)`, and the first-kind identity `∑_k [n+1, k+1] B_k = n!/(n+1)` ([`TauCeti.bernoulli_eq_sum_stirlingSecond`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Bernoulli/Stirling.html#TauCeti.bernoulli_eq_sum_stirlingSecond), [`TauCeti.sum_stirlingFirst_mul_bernoulli`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Bernoulli/Stirling.html#TauCeti.sum_stirlingFirst_mul_bernoulli)).

### Notable definitions and infrastructure

- **The Euler polynomials** `Eₙ ∈ ℚ[X]`, with the generating function in product form over every commutative `ℚ`-algebra. Every later layer starts from this definition ([`Polynomial.euler`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EulerPolynomials/Basic.html#Polynomial.euler), [`Polynomial.euler_generating_function`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EulerPolynomials/Basic.html#Polynomial.euler_generating_function)).
- **The signed Euler numbers**, defined from the zigzag numbers, with their `sech` generating function `(∑ 𝐄ₙ Xⁿ/n!)(e^X + e^{−X}) = 2`. These are the supplier that the earlier report found missing. They make Layer 2 and the Euler-number parts of Layers 3–4 possible ([`TauCeti.eulerNumber`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Zigzag.html#TauCeti.eulerNumber), [`TauCeti.egf_eulerNumber_mul_exp_add_rescale_neg_one_exp`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Zigzag.html#TauCeti.egf_eulerNumber_mul_exp_add_rescale_neg_one_exp)).
- **Rescaled uniqueness**: a polynomial solving `q(X + 1/c) + q(X) = 2(cX)ⁿ` is `Eₙ(cX)`. This is the tool used for the multiplication theorems ([`Polynomial.eq_euler_comp_C_mul_X_of_comp_X_add_C_inv_add`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EulerPolynomials/Difference.html#Polynomial.eq_euler_comp_C_mul_X_of_comp_X_add_C_inv_add)).

### Roadmap coverage

- **Done.**
  - Layer 2. The `sech` identity is stated for `eulerNumber` directly; there is no separately named `eulerPowerSeries`.
- **Partial.**
  - Layer 1: 1.1–1.4 are done; 1.5 is missing. The tree index has no `IsSheffer` and no non-orthogonality theorem.
  - Layer 3: 3.1 is done, and 3.2 has the value at `0`. Missing are `bernoulli_eval_inv_four` (3.2) and `eulerNumber_two_mul_eq_sum_bernoulli` (3.3).
  - Layer 7: 7.1 and 7.3 are done; the shifted formula of 7.2 is missing.
- **Untouched.**
  - Layers 4, 5 and 6. The index has no Fourier-series or Dirichlet-beta theorem for the Euler polynomials, and no `higherOrderBernoulli`, `norlundPolynomial`, `eulerZeroPowerSeries` or `higherOrderEuler`.

## The frontier

- **The value `Bₙ(1/4)` and `E_{2n}` through Bernoulli numbers (3.2–3.3).** Everything these need is present: `euler_eq_bernoulli`, the midpoint formula, the expansion at `0`, and Tau Ceti's `bernoulli_eval_inv_two` and `bernoulliFun_ratCast`. What remains is to combine them with Raabe's formula at `m = 2`.
- **Fourier series and Dirichlet beta values (Layer 4).** Layer 3.1 is done, so the Fourier series of `E_{2n}` and `E_{2n−1}` on `[0, 1]` can now be proved from Mathlib's Bernoulli Fourier series. The beta values and the growth of `E_{2n}` follow, using the midpoint formula.
- **Bernoulli polynomials of order `a` (5.1–5.2).** These depend only on Tau Ceti's binomial powers, so the second half of the roadmap can start independently of the remaining first-half work.
- **The shifted Stirling formula (7.2).** This waits on the Nörlund polynomials of 5.3.
- **The Sheffer property and non-orthogonality (1.5).** This is still blocked on the Sheffer and orthogonality vocabulary of SpecialFunctionsOrthogonalPolynomialsGeneral; a search of the tree index for `IsSheffer` found nothing.
