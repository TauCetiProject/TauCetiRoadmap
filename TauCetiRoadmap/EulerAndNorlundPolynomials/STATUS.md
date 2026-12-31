<!--tauceti-status:v1 {"roadmap":"EulerAndNorlundPolynomials","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8","ts":"2026-12-29T08:54:21Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.5: isSheffer_euler and not_isOrthogonal_euler, waiting on IsSheffer from SpecialFunctionsOrthogonalPolynomialsGeneral","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"}],"readme_sha":"4b04c544e165973f2e4fb6b5a3095e8b4a54404168df69631f0c77f7ae7de33d","roadmap":"EulerAndNorlundPolynomials","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8"}-->
# Status: EulerAndNorlundPolynomials

This file documents the status of the EulerAndNorlundPolynomials roadmap up until `6eb5ff9` (2026-12-29T08:54:21Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Six of the seven layers are done: the Euler numbers, the link with the Bernoulli polynomials, the Fourier series and Dirichlet beta values, both families of polynomials of order `a` with the Nörlund polynomials, and the Stirling expressions for the Bernoulli numbers. The one open item is in Layer 1: the Sheffer property and the failure of orthogonality (1.5), which still wait on a vocabulary the tree index does not yet hold.

### Named results

- **Fourier series of the Euler polynomials** — for `n ≥ 1` and `0 ≤ x ≤ 1`, `E_{2n}(x)` and `E_{2n−1}(x)` are explicit multiples of `∑ sin((2k+1)πx)/(2k+1)^{2n+1}` and `∑ cos((2k+1)πx)/(2k+1)^{2n}` (DLMF 24.8.4–5) ([`TauCeti.hasSum_sin_div_odd_pow_eq_euler`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EulerPolynomials/Fourier.html#TauCeti.hasSum_sin_div_odd_pow_eq_euler), [`TauCeti.hasSum_cos_div_odd_pow_eq_euler`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EulerPolynomials/Fourier.html#TauCeti.hasSum_cos_div_odd_pow_eq_euler)).
- **Dirichlet beta values at odd integers** — `∑_{k≥0} (−1)^k/(2k+1)^{2n+1} = (−1)ⁿ 𝐄_{2n} π^{2n+1}/(4^{n+1} (2n)!)`. This is a `HasSum` for `n ≥ 1`, and the partial sums converge for every `n ≥ 0`, including Leibniz's conditionally convergent `π/4` ([`TauCeti.hasSum_neg_one_pow_div_odd_pow_eq_eulerNumber`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EulerPolynomials/Fourier.html#TauCeti.hasSum_neg_one_pow_div_odd_pow_eq_eulerNumber)).
- **Growth of the Euler numbers** — `(−1)ⁿ 𝐄_{2n} ∼ 2^{2n+2} (2n)!/π^{2n+1}` (DLMF 24.11.3). It follows from the beta values tending to `1` ([`TauCeti.isEquivalent_eulerNumber_two_mul`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EulerPolynomials/Fourier.html#TauCeti.isEquivalent_eulerNumber_two_mul)).
- **Euler polynomials through Bernoulli polynomials** — `Eₙ(x) = 2^{n+1}/(n+1) (B_{n+1}((x+1)/2) − B_{n+1}(x/2))`. This bridge carries the values at `0` and `1/4`, the even multiplication theorem and the Fourier series ([`Polynomial.euler_eq_bernoulli`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EulerPolynomials/Bernoulli.html#Polynomial.euler_eq_bernoulli)).
- **Bernoulli numbers through Stirling numbers, shifted form** — `Bₙ = ∑_k (−1)^k (n+1 choose k+1) S(n+k, k)/(n+k choose k)` (DLMF 24.15.7). It is obtained by interpolating the Nörlund polynomial at negative integer orders ([`Nat.bernoulli_eq_sum_stirlingSecond_div_choose`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Bernoulli/Norlund.html#Nat.bernoulli_eq_sum_stirlingSecond_div_choose)).

### Notable definitions and infrastructure

- **Appell polynomials of a power series** `f(D) Xⁿ`. The derivative, addition formula, translation and reflection are proved once here for every series, so both families of order `a` inherit them ([`PowerSeries.appellPolynomial`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/AppellPolynomial.html#PowerSeries.appellPolynomial)).
- **Bernoulli and Euler polynomials of order `a`** are the Appell polynomials of the formal binomial powers `(t/(eᵗ − 1))^a` and `(2/(eᵗ + 1))^a`, for `a` in any commutative `ℚ`-algebra. Negative and non-integral orders are therefore covered ([`TauCeti.higherOrderBernoulli`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Bernoulli/HigherOrder.html#TauCeti.higherOrderBernoulli), [`TauCeti.higherOrderEuler`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EulerPolynomials/HigherOrder.html#TauCeti.higherOrderEuler)).
- **The Nörlund polynomial** `B_n^{(x)}`, the value at `0` as a polynomial in the order, of degree `n` with leading coefficient `(−1/2)ⁿ`. Its values give Stirling numbers of both kinds and the harmonic numbers ([`Nat.norlundPolynomial`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Bernoulli/Norlund.html#Nat.norlundPolynomial)).

### Roadmap coverage

Layers 2–7 are done. Every named target of those layers is in the tree index, along with the prose corollaries that carry names: the vanishing of `E_{2n}(0)`, the odd-index value `Bₙ(1/4)`, the sums `∑ 1/(2k+1)^{2n}` and the Euler numbers of order `a` through `(sech t)^a`. Layer 2's `sech` identity is stated for `eulerNumber` directly rather than through a named `eulerPowerSeries`. Layer 1 is done except for 1.5. A search of the tree index for `IsSheffer`, `isSheffer_euler` and `not_isOrthogonal_euler` finds nothing. The Genocchi and tangent numbers of 3.2 are prose corollaries without Lean names, and no declarations for them were found.

## The frontier

- **The Sheffer property and non-orthogonality (1.5).** This is the last item before the roadmap is complete. It is blocked on the Sheffer and orthogonality vocabulary of SpecialFunctionsOrthogonalPolynomialsGeneral, which the tree index does not hold. Once `IsSheffer` exists, the Sheffer property reduces to the generating function of 1.1.
- **Genocchi and tangent numbers (3.2).** These optional prose corollaries of the value `Eₙ(0)` remain unstated. They are not among the statements of `Suggested.lean`.
