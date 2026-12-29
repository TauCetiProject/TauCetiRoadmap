<!--tauceti-status:v1 {"roadmap":"ExplicitMultiplicativeFunctions","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Euler-product derivatives (0.6), the computational propositions (0.7), the sigma-star equality case and ratio bound, the Laurent comparison for gamma_1","state":"partial"},{"id":"Layer 1","remaining":"El Marraki's and Balazard's k = 2 identities, the parametric Lemmas 5.1-7.2 of 1.5, every explicit bound for M (1.2-1.10), Ramare's coprime theorems","state":"partial"},{"id":"Layer 2","remaining":"Ramare's mollified bound, Balazard's conversion theorem, thresholded and decaying bounds, numerical coprime rows, tail of sum mu(d)/d^2","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"the midpoint form of 7.1a, all bounds on R(x), the numerical rows of 7.2-7.9","state":"partial"},{"id":"Layer 8","remaining":"mertens_product_explicit, its Riemann-hypothesis form and Axler's refinement, 8.1a-8.3","state":"partial"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"4af4049aac53b02ce459f4e0b713e0afec06e0ce1f063162e6e3576a4d976646","roadmap":"ExplicitMultiplicativeFunctions","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: ExplicitMultiplicativeFunctions

This file documents the status of the ExplicitMultiplicativeFunctions roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The identity-level foundations are largely in place. They comprise the three Möbius carriers and their semigroup restrictions with the excluded weight, MacLeod's and Balazard's identities, Selberg's `R₂*(D) = o(D)` with both Chebyshev bounds for `R₂*`, and Ramaré's weight passage for `M_k`. No numerically explicit bound for `M`, `m` or the Mertens product exists yet, because every computational proposition of 0.7 is still missing. Nothing has begun for `m̌`, character twists, the convolution method, nonnegative multiplicative functions or pointwise bounds.

### Named results

- **Tao's theorem and Gram's bounds**: for every set `S` of primes, the sum of `μ(n)/n` over the `S`-factored `n ≤ x` has absolute value at most `1` ([`abs_moebiusDivSumIn_le_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Explicit/MultiplicativeFunctions/Moebius/GramTao.html#TauCeti.abs_moebiusDivSumIn_le_one)). Gram's lower bound `−1 + 2/N ≤ m(N)` is also proved.
- **Balazard's identity**: `m(x)` is `M(x)/x` plus explicit polynomial terms plus `(1/x) ∫_1^x M(x/t) ε₁'(t) dt`, with `0 ≤ ε₁' ≤ 1/t²` ([`moebiusDivSum_eq_add_integral_balazardEpsilonDeriv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Explicit/MultiplicativeFunctions/Moebius/MacLeod.html#TauCeti.moebiusDivSum_eq_add_integral_balazardEpsilonDeriv)). It is derived from MacLeod's identity `Σ μ(n) φ_k(x/n) = k(1 − 1/x)^{k−1}` ([`sum_moebius_mul_macLeodFun_div`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Explicit/MultiplicativeFunctions/Moebius/MacLeod.html#TauCeti.sum_moebius_mul_macLeodFun_div)).
- **Selberg's asymptotic formula**: `R₂*(D) = o(D)`, that is `Σ_{d ≤ D} (Λ⋆Λ − Λ log)(d) = −2γD + o(D)` ([`selbergRemainder_isLittleO`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Explicit/MultiplicativeFunctions/Moebius/SelbergRemainder.html#TauCeti.selbergRemainder_isLittleO)). It comes with the Ramaré–Zuniga Alterman Chebyshev bound for `R₂*` ([`abs_selbergRemainder_le_chebyshev_sub`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Explicit/MultiplicativeFunctions/Moebius/SelbergRemainder.html#TauCeti.abs_selbergRemainder_le_chebyshev_sub)).
- **The Möbius form of the prime number theorem**: `M(x) = o(x)` and `m(x) → 0` ([`moebiusSum_isLittleO`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Explicit/MultiplicativeFunctions/PrimeNumberTheorem.html#TauCeti.moebiusSum_isLittleO)). Both are deduced from `ψ(y) = y + o(y)`, not obtained as limits of explicit bounds.
- **The Akhilesh–Ramaré harmonic bound**: `Σ_{n ≤ X} 1/n = log X + γ + O*(6/(11X))` for real `X ≥ 1` ([`abs_harmonicRemainder_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Harmonic/Remainder.html#TauCeti.abs_harmonicRemainder_le)).

### Notable definitions and infrastructure

- **The Möbius carriers and their restrictions** ([`moebiusSum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Explicit/MultiplicativeFunctions/Moebius/Basic.html#TauCeti.moebiusSum), [`moebiusDivSum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Explicit/MultiplicativeFunctions/Moebius/Basic.html#TauCeti.moebiusDivSum)). A restricted sum decomposes as a convolution over `⟨Sᶜ⟩` through `μ · 1_{⟨S⟩} = 1_{⟨Sᶜ⟩} ⋆ μ` ([`coe_moebius_pmul_factoredIndicator`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticFunction/FactoredIndicator.html#ArithmeticFunction.coe_moebius_pmul_factoredIndicator)). The excluded weight ([`excludedWeight`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Explicit/MultiplicativeFunctions/Moebius/Restricted.html#TauCeti.excludedWeight)) then controls the loss, and is `q/φ(q)` in the coprime case. These are the inputs of the coprime variants 1.6 and 2.4.
- **The weighted sum `M_k(f, x)`** ([`logPowSum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Explicit/MultiplicativeFunctions/LogPowSum.html#TauCeti.logPowSum)) comes with Ramaré's weight passage. It also has the absorption step ([`abs_logPowSum_zero_le_of_abs_logPowSum_two_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Explicit/MultiplicativeFunctions/LogPowSum.html#TauCeti.abs_logPowSum_zero_le_of_abs_logPowSum_two_le)), the last step of Ramaré's route from `Σ μ(d) log² d` to `M`.
- **The Selberg remainder** `R₂*` ([`selbergRemainder`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Explicit/MultiplicativeFunctions/Moebius/SelbergRemainder.html#TauCeti.selbergRemainder)) has its hyperbola decomposition and its Chebyshev decomposition. Explicit prime estimates now enter 1.5 through this quantity.

### Roadmap coverage

- **Layer 0 is partial.**
  - Done: 0.1, 0.2, 0.3 and 0.4.
  - Done in 0.5: `Q`, `R`, `γ₁` and `σ*` with its multiplicativity and product formula.
  - Missing from 0.5: the equality case of `σ* ≤ σ`, the bound `σ*(n)/n ≤ ∏(1 + 1/p)` and the Laurent comparison for `γ₁`.
  - Missing entirely: 0.6, and every computational proposition of 0.7.
- **Layers 1, 2, 7 and 8 are partial.**
  - Layer 1 has Meissel's, MacLeod's and Balazard's identities, but not El Marraki's identities or Balazard's `k = 2` identity. It has the identities of 1.5 with `R₂*(D) = o(D)`, both Chebyshev bounds and the Lemma 8.1 absorption. It also has 1.6a, and the decomposition `|M_S(x)| ≤ Σ |M(x/a)|` of 1.6. No explicit bound for `M` exists.
  - Layer 2 has 2.1 except Ramaré's mollified form, and the `w_S` transfer of 2.4. It lacks 2.2, 2.3, 2.5 and the numerical rows of 2.4.
  - Layer 7 has 7.1a except its midpoint form, and Dirichlet's fractional-part form of 7.4. It has no bound on `R`, and none of the numerical rows of 7.2–7.9.
  - Layer 8 has the error-to-product transfer of 8.1 and the identification of the Meissel–Mertens constant, but no numerical instance.
- **Layers 3, 4, 5, 6 and 9 are untouched.**

## The frontier

- **The parametric estimates of 1.5**: still to do are Lemma 5.1 and the schemes of Lemmas 5.2, 6.1 and 7.2. The identities and the absorption step they feed are proved. The instance `abs_moebiusSum_le_ramare` also needs `RamareTransferComputations` (0.7), the `x/4345` bound of 1.3 and ExplicitPrimeCounting's prime estimates.
- **Balazard's conversion theorem (2.2)**: Balazard's identity and `ε₁' ≤ 1/t²` are proved; the conversion of bounds on `M` into bounds on `m` remains.
- **The rest of 1.1**: El Marraki's identities `∫_1^D ⌊D/t⌋ M(t) dt/t = log D` and the resulting formula for `m(D)`, and Balazard's `k = 2` identity for `x m(x) − M(x)`. These are elementary.
- **The computational propositions (0.7)**: none is declared yet. Every explicit bound in 1.2–1.5, 2.3, 7.1 and 8.1 takes one of them as a hypothesis.
- **The explicit Mertens product (8.1)**: the instance `mertens_product_explicit` is still missing. It needs ExplicitPrimeCounting §4.3 and *MertensProductInitialRangeVerified*. Also missing are its form under the Riemann hypothesis and Axler's refinement.
