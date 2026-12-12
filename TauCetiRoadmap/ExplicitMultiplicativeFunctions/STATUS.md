<!--tauceti-status:v1 {"roadmap":"ExplicitMultiplicativeFunctions","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1","ts":"2026-12-10T22:04:01Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Euler-product derivatives (0.6), the computational propositions (0.7), multiplicativity of sigma-star, the coprime decomposition and weight w_S","state":"partial"},{"id":"Layer 1","remaining":"MacLeod and Balazard identities, R2*(D) = o(D) and its Chebyshev decomposition, every explicit bound for M (1.2-1.10), coprime variants","state":"partial"},{"id":"Layer 2","remaining":"Ramare's mollified bound, Balazard's conversion theorem, thresholded and decaying bounds, coprime variants, tail of sum mu(d)/d^2","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"the midpoint form of 7.1a, all bounds on R(x), and 7.2-7.9","state":"partial"},{"id":"Layer 8","remaining":"identification of B with mertensConstant Q, mertens_product_explicit and its refinements, 8.1a-8.3","state":"partial"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"aeb072aeacb75f27d4d7dcdc5cccf87914aeff7752f8d7756458ad0b53ca9a3a","roadmap":"ExplicitMultiplicativeFunctions","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1"}-->
# Status: ExplicitMultiplicativeFunctions

This file documents the status of the ExplicitMultiplicativeFunctions roadmap up until `fd6b18a` (2026-12-10T22:04:01Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The foundations are mostly in place. The carriers `M`, `m` and `m̌`, the harmonic and squarefree remainders, γ₁ and the Selberg remainder `R₂*` are all defined, and the qualitative and identity-level results at the bottom of Layers 1, 2 and 7 are proved. Still, no numerically explicit bound for `M` exists. Layer 8 holds only the transfer step of the Mertens product. Nothing has begun for `m̌`, character twists, the convolution method, nonnegative multiplicative functions or pointwise bounds.

### Named results

- **Tao's theorem and Gram's bounds**: for every set `S` of primes, the sum of `μ(n)/n` over the `S`-factored `n ≤ x` has absolute value at most `1` ([`abs_moebiusDivSumIn_le_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Explicit/MultiplicativeFunctions/Moebius/GramTao.html#TauCeti.abs_moebiusDivSumIn_le_one)). Taking all primes gives `|m(x)| ≤ 1`, and Gram's lower bound `−1 + 2/N ≤ m(N)` is proved too ([`neg_one_add_two_div_le_moebiusDivSum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Explicit/MultiplicativeFunctions/Moebius/GramTao.html#TauCeti.neg_one_add_two_div_le_moebiusDivSum)).
- **The Möbius form of the prime number theorem**: `M(x) = o(x)` ([`moebiusSum_isLittleO`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Explicit/MultiplicativeFunctions/PrimeNumberTheorem.html#TauCeti.moebiusSum_isLittleO)) and `m(x) → 0`. Both are deduced from `ψ(y) = y + o(y)`, not as limits of explicit bounds.
- **Selberg's identity**: `μ · log² = μ ⋆ (Λ ⋆ Λ − Λ · log)` ([`coe_moebius_pmul_log_ppow_two`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticFunction/VonMangoldt/Selberg.html#ArithmeticFunction.coe_moebius_pmul_log_ppow_two)). Its summed form leads to a hyperbola decomposition of `Σ μ(d) log² d` through `R₂*` and `M` ([`sum_moebius_mul_log_sq_eq_sum_selbergRemainder_add_sum_moebiusSum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Explicit/MultiplicativeFunctions/Moebius/SelbergRemainder.html#TauCeti.sum_moebius_mul_log_sq_eq_sum_selbergRemainder_add_sum_moebiusSum)), the identity Ramaré's transfer starts from.
- **The transfer between the Möbius and Liouville sums**: a bound `|M(y)| ≤ εy` for large `y` gives `|L_λ(x)| ≤ (π²/6)εx + 2x^{3/4}`, and conversely. Hence `L_λ(x) = o(x)` exactly when `M(x) = o(x)` ([`abs_liouvilleSum_le_of_abs_moebiusSum_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Explicit/MultiplicativeFunctions/Liouville.html#TauCeti.abs_liouvilleSum_le_of_abs_moebiusSum_le)).
- **The Akhilesh–Ramaré harmonic bound**: `Σ_{n ≤ X} 1/n = log X + γ + O*(6/(11X))` for real `X ≥ 1` ([`abs_harmonicRemainder_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Harmonic/Remainder.html#TauCeti.abs_harmonicRemainder_le)).

### Notable definitions and infrastructure

- **The three Möbius carriers** at real arguments ([`moebiusSum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Explicit/MultiplicativeFunctions/Moebius/Basic.html#TauCeti.moebiusSum), [`moebiusDivSum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Explicit/MultiplicativeFunctions/Moebius/Basic.html#TauCeti.moebiusDivSum), [`moebiusLogSum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Explicit/MultiplicativeFunctions/Moebius/Basic.html#TauCeti.moebiusLogSum)) are linked by Abel summation, and they have restrictions to `S`-factored integers. Balazard's and Ramaré's identities are meant to start from these.
- **The Selberg remainder** `R₂*` ([`selbergRemainder`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Explicit/MultiplicativeFunctions/Moebius/SelbergRemainder.html#TauCeti.selbergRemainder)) is the quantity whose explicit bounds Layer 1.5 converts into bounds for `M`. Because it exists, the computational proposition `RamareTransferComputations` of 0.7 can now be stated.
- **Dilation by squares** ([`dilateSq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticFunction/DilateSq.html#ArithmeticFunction.dilateSq)) is behind both the Liouville identities and the squarefree identity `Q(x) = Σ_{k ≤ x} M(√(x/k))`.

### Roadmap coverage

- **Layer 0 is partial.** Done:
  - 0.1, except the weighted `M_k(f, x)`;
  - 0.3 and 0.4;
  - the definitions of 0.2;
  - in 0.5, `Q`, `R` and `γ₁`, together with `σ*`, its prime-power values and `σ* ≤ σ`.

  Missing: the multiplicativity and product formula for `σ*`, the coprime decomposition and the weight `w_S`, the Laurent comparison for γ₁, 0.6, and all of 0.7.
- **Layers 1, 2, 7 and 8 are partial.**
  - Layer 1 has Meissel's identity, the identities of 1.6a and the identities of 1.5. It has no explicit bound for `M`.
  - Layer 2 has 2.1, without Ramaré's mollified form.
  - Layer 7 has 7.1a except its midpoint form, including `∫_0^x M(√(x/u)) du = 6x/π²` ([`integral_moebiusSum_sqrt_div`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Explicit/MultiplicativeFunctions/Squarefree.html#TauCeti.integral_moebiusSum_sqrt_div)), and the floor-sum route of 7.1. It has no bound on `R`.
  - Layer 8 has only the error-to-product transfer of 8.1 ([`mertens_normalized_product_mem_Ioo`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Mertens/Basic.html#TauCeti.mertens_normalized_product_mem_Ioo)).
- **Layers 3, 4, 5, 6 and 9 are untouched.**

## The frontier

- **The rest of 1.5**: what remains is `R₂*(D) = o(D)`, the Chebyshev decomposition of `R₂*` (Lemma 6.2), and the explicit transfer to `M`. That transfer needs 0.7's `RamareTransferComputations`, the `x/4345` bound of 1.3, and prime estimates in the shape ExplicitPrimeCounting proves.
- **The computational propositions (0.7)**: none is declared yet. Every explicit bound in 1.2–1.5, 2.3, 7.1 and 8.1 takes one of them as a hypothesis.
- **The explicit Mertens product (8.1)**: the transfer is in place. Still missing are the identification of the Meissel–Mertens constant with `mertensConstant ℚ`, the product identity for `B`, and the instance `mertens_product_explicit`. That instance needs ExplicitPrimeCounting §4.3 and *MertensProductInitialRangeVerified*.
- **The squarefree remainder (7.1, 7.1a)**: what remains is the midpoint form of `R` and `|R(x)| ≤ √x`. The bound needs the tail of `Σ μ(d)/d²` (2.5).
- **MacLeod's and Balazard's identities (1.1)**: these gate Balazard's conversion theorem (2.2) and Ramaré's identity for `m̌` (3.1).
