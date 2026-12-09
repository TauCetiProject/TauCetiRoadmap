<!--tauceti-status:v1 {"roadmap":"ExplicitMultiplicativeFunctions","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Euler-product derivatives (0.6), the computational propositions (0.7), sigma-star, the coprime decomposition and weight w_S","state":"partial"},{"id":"Layer 1","remaining":"MacLeod and Balazard identities, every explicit bound for M (1.2-1.10), coprime variants, explicit Liouville instances","state":"partial"},{"id":"Layer 2","remaining":"Ramare's mollified bound, Balazard's conversion theorem, thresholded and decaying bounds, coprime variants, tail of sum mu(d)/d^2","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"the integral identity and midpoint form of 7.1a, all bounds on R(x), and 7.2-7.9","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"aeb072aeacb75f27d4d7dcdc5cccf87914aeff7752f8d7756458ad0b53ca9a3a","roadmap":"ExplicitMultiplicativeFunctions","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: ExplicitMultiplicativeFunctions

This file documents the status of the ExplicitMultiplicativeFunctions roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The foundations are mostly in place. The carriers `M`, `m` and `m̌` are defined, along with the harmonic remainder, γ₁ and the squarefree count, and the qualitative statements at the bottom of Layers 1 and 2 are proved: Gram's and Tao's bounds, the Liouville transfer and `M(x) = o(x)`. No numerically explicit bound for `M` exists yet. Nothing has begun for the convolution method, the Euler products or the pointwise bounds.

### Named results

- **Tao's theorem**: for every set `S` of primes and every real `x`, the sum of `μ(n)/n` over the `n ≤ x` whose prime factors all lie in `S` has absolute value at most `1` ([`abs_moebiusDivSumIn_le_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Explicit/MultiplicativeFunctions/Moebius/GramTao.html#TauCeti.abs_moebiusDivSumIn_le_one)).
- **Gram's bounds**: `|m(x)| ≤ 1` for every real `x`, and `−1 + 2/N ≤ m(N)` at every natural `N` ([`abs_moebiusDivSum_le_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Explicit/MultiplicativeFunctions/Moebius/GramTao.html#TauCeti.abs_moebiusDivSum_le_one), [`neg_one_add_two_div_le_moebiusDivSum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Explicit/MultiplicativeFunctions/Moebius/GramTao.html#TauCeti.neg_one_add_two_div_le_moebiusDivSum)).
- **The Möbius form of the prime number theorem**: `M(x) = o(x)` ([`moebiusSum_isLittleO`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Explicit/MultiplicativeFunctions/PrimeNumberTheorem.html#TauCeti.moebiusSum_isLittleO)) and `m(x) → 0` ([`tendsto_moebiusDivSum_atTop_zero`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Explicit/MultiplicativeFunctions/PrimeNumberTheorem.html#TauCeti.tendsto_moebiusDivSum_atTop_zero)). Both are deduced directly from `ψ(y) = y + o(y)`, not as limits of the explicit bounds of Layers 1.4 and 2.3.
- **The transfer between the Möbius and Liouville sums**: if `|M(y)| ≤ εy` for `y ≥ Y`, then `|L_λ(x)| ≤ (π²/6)εx + 2x^{3/4}` for `x ≥ Y²`, and the same holds in the other direction ([`abs_liouvilleSum_le_of_abs_moebiusSum_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Explicit/MultiplicativeFunctions/Liouville.html#TauCeti.abs_liouvilleSum_le_of_abs_moebiusSum_le)). Hence `L_λ(x) = o(x)` exactly when `M(x) = o(x)`.
- **The Akhilesh–Ramaré harmonic bound**: `Σ_{n ≤ X} 1/n = log X + γ + O*(6/(11X))` for real `X ≥ 1` ([`abs_harmonicRemainder_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Harmonic/Remainder.html#TauCeti.abs_harmonicRemainder_le)), alongside the `γ/X` form and Ramaré's `0.9105 t^{−1/3}` form ([`abs_harmonicRemainder_le_rpow`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Harmonic/Remainder.html#TauCeti.abs_harmonicRemainder_le_rpow)).

### Notable definitions and infrastructure

- **The three Möbius carriers** at real arguments ([`moebiusSum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Explicit/MultiplicativeFunctions/Moebius/Basic.html#TauCeti.moebiusSum), [`moebiusDivSum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Explicit/MultiplicativeFunctions/Moebius/Basic.html#TauCeti.moebiusDivSum), [`moebiusLogSum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Explicit/MultiplicativeFunctions/Moebius/Basic.html#TauCeti.moebiusLogSum)) and their restrictions to `S`-factored integers. The Abel-summation identities between them are proved, and `m̌` is shown to be the primitive of `m(t)/t`, which is the form that Balazard's and Ramaré's identities will start from.
- **Dilation by squares** ([`dilateSq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticFunction/DilateSq.html#ArithmeticFunction.dilateSq)) is multiplicative for the Dirichlet product, and its summatory function is a sum over `d ≤ √x`. It carries both the Liouville identities and the squarefree identity `Q(x) = Σ_{k ≤ x} M(√(x/k))`.
- **The first Stieltjes constant** ([`stieltjesGammaOne`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Harmonic/StieltjesGammaOne.html#TauCeti.stieltjesGammaOne)) is defined as a limit. It comes with the explicit expansion `Σ_{n ≤ x} (log n)/n = ½ log² x + γ₁ + O*((log x)/x)` for `x ≥ 3`, which the divisor model of Layer 5.2 needs.

### Roadmap coverage

- **Layer 0 is partial.** Done: 0.1 (except the weighted `M_k(f, x)`), 0.3, 0.4, and the definitions in 0.2. In 0.5, `Q`, `R` and `γ₁` are done. Missing: the coprime convolution decomposition and the weight `w_S`, the unitary divisor sum `σ*`, the Laurent-expansion comparison for γ₁, the Euler-product derivatives of 0.6, and every computational proposition of 0.7.
- **Layers 1, 2 and 7 are partial.**
  - Layer 1: Meissel's identity, Gram's consequence, and the identities and qualitative consequences of 1.6a. `L_λ = o(x)` is obtained through `M = o(x)`, not through the Davenport route, and the quantitative `(log x)^{−A}` bound is absent.
  - Layer 2: Tao's and Gram's bounds of 2.1, without Ramaré's mollified form.
  - Layer 7: only the first identity of 7.1a and the floor-sum route of 7.1.
- **Layers 3, 4, 5, 6, 8 and 9 are untouched.**

## The frontier

- **MacLeod's and Balazard's identities (1.1)**: the Bernoulli and MacLeod functions, Balazard's `ε₁` and identity for `m`, El Marraki's identities and Ramaré's weight passage. These gate the conversion theorem of 2.2 and Ramaré's identity of 3.1.
- **The computational propositions (0.7)**: none is declared yet. Every explicit bound in 1.2–1.5, 2.3 and 7.1 takes one of them as a hypothesis, so declaring them comes before any numerical instance.
- **Ramaré's transfer to explicit bounds for `M` (1.5)**: this is the central theorem. It needs 0.7, the `x/4345` bound of 1.3, and prime estimates stated as hypotheses in the shape ExplicitPrimeCounting proves.
- **The squarefree remainder (7.1, 7.1a)**: what remains is `∫_0^x M(√(x/u)) du = 6x/π²`, the resulting formula and midpoint form for `R`, and `|R(x)| ≤ √x`. The last needs the tail bound for `Σ μ(d)/d²` (2.5).
- **The convolution method (0.6, Layer 5)**: γ₁ is ready. Still missing are the Euler-product derivatives at zero, the comparison theorem 5.1, and the divisor model 5.2 under the `|Δ(x)| ≤ 0.961√x` hypothesis.
