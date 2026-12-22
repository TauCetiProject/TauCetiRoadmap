<!--tauceti-status:v1 {"roadmap":"ExplicitPrimeCounting","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"weighted large sieve, Büthe's O*(58/√u) for S(u), MVDiagonalFiniteRange and the assembled Brun–Titchmarsh; Ramaré's closed form of C(q, a); Büthe's √x transfer","state":"partial"},{"id":"Layer 1","remaining":"the remaining finite-range and zero-sum propositions, gap bounds and tables, progression tabulations, enclosures of γ and B","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"the general scheme of §3.1 and its Rosser–Schoenfeld and Dusart instances","state":"untouched"},{"id":"Layer 4","remaining":"one-sided Rosser–Schoenfeld sums, Ramaré's bounds, Vanlalngaia's zero-free-region corollaries, explicit sums of primes, RH forms","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"d2eb4c5636d6de06b5e65784dac6526e0b5c849148b45c3dd47d2ac228372661","roadmap":"ExplicitPrimeCounting","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: ExplicitPrimeCounting

This file documents the status of the ExplicitPrimeCounting roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0's carriers, exact identities and Mertens' theorem in progressions are in place. Its headline, the Brun–Titchmarsh inequality with constant 2, is proved for k < y ≤ 25k and reduced, for longer intervals, to the weighted large sieve and an explicit diagonal bound. Vanlalngaia's explicit Mertens theorem is proved, but it is conditional on its θ-input and its finite range. None of the numerically explicit ψ- and θ-bounds of Layers 2 and 3 has begun.

### Named results

- **Vanlalngaia's explicit second theorem of Mertens**: [|∑_{p ≤ x} 1/p − log log x − B| ≤ 4/log³ x for x ≥ 2](https://taucetiproject.org/docs/TauCeti/NumberTheory/Mertens/ThetaTransfer.html#TauCeti.VanlalngaiaRange.abs_sum_primesLE_inv_sub_log_log_sub_le). It assumes |θ(t) − t| ≤ t/log³ t beyond 89 967 803 and the finite-range proposition [`VanlalngaiaRange`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Mertens/ThetaTransfer.html#TauCeti.VanlalngaiaRange) below that point.
- **Mertens' theorem in an arithmetic progression**: for a unit a modulo q, [∑_{n ≤ x, n ≡ a} Λ(n)/n − log x/φ(q) tends to a constant C(q, a)](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebyshev/Mertens/Progression.html#Chebyshev.tendsto_logPsiAP_sub_log_div_totient). The proof is unconditional and goes through the [prime number theorem in a fixed progression](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebyshev/PrimeNumberTheorem.html#Chebyshev.tendsto_psiAP_div_atTop).
- **The Brun–Titchmarsh inequality for k < y ≤ 25k**: an interval (x, x + y] holds [at most 2y/(φ(k) log(y/k)) primes p ≡ l (mod k)](https://taucetiproject.org/docs/TauCeti/NumberTheory/PrimeCounting/BrunTitchmarsh/SmallRange.html#TauCeti.card_Ioc_filter_prime_modEq_le_two_mul_div_totient_mul_log). On this range no coprimality is needed.
- **Chebyshev's explicit bounds**: [0.92129 x − 5 log x + 5 ≤ ψ(x)](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebyshev/WeightMethod.html#Chebyshev.mul_sub_le_psi) for x ≥ 30, and [ψ(x) ≤ 1.11 x](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebyshev/WeightMethod.html#Chebyshev.WeightRange.psi_le_mul) under a finite range up to 11 723.
- **The size of the n-th prime**: [p_n ∼ n log n](https://taucetiproject.org/docs/TauCeti/NumberTheory/NthPrime.html#Nat.isEquivalent_nth_prime).

### Notable definitions and infrastructure

- [`weightedSieveDiagonal`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticFunction/SquarefreeTotientSum/Weighted.html#TauCeti.weightedSieveDiagonal), Montgomery–Vaughan's weighted diagonal sum L(Q, N). Abel summation against S(u) = ∑_{q ≤ u} μ²(q)/φ(q) reduces the choice of sieve cutoff to a [statement about t alone](https://taucetiproject.org/docs/TauCeti/NumberTheory/BrunTitchmarsh/WeightedCutoff.html#TauCeti.exists_weightedSieveDiagonal_cutoff), which holds for all t ≥ 25 given `BrunTitchmarshFiniteRange` and S(u) ≥ log u + 1.07.
- The [exact form of S(u)](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticFunction/SquarefreeTotientSum/Kernel.html#TauCeti.sum_Icc_moebius_sq_div_totient_eq), log u + γ + ∑_p log p/(p(p − 1)) plus two explicit remainders.
- The half-weight functions ψ₀, θ₀, π₀ and π*₀, for example [`psiHalf`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebyshev/HalfWeight.html#TauCeti.psiHalf), together with the unoffset [`li`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/LogIntegral/Unoffset.html#TauCeti.Real.li). The θ-to-π transfers are stated in li's normalisation too.

### Roadmap coverage

Layer 0 is partial.

- **Done:** §0.3, §0.3a and §0.3b. §0.5, §0.7 and §0.8 are also done, as is the existence of C(q, a) in §0.2, with C(1, 0) = −γ and C(2, 1) = −γ − log 2.
- **§0.4:** done apart from Büthe's √x-normalised transfer and the partitioned-integral lemma. His positivity transfer has landed.
- **§0.6:** the half-weight functions and the level-one and sieve agreements exist. The ray-class agreement does not, and nothing named `rayClassPsi` is in the index.
- **§0.1:** in place are Montgomery's inequality, the coprime reduction, the cutoff reduction, the closing inequality and the case t ≤ 25. Missing are the weighted large sieve, Büthe's explicit bound for S(u), `MVDiagonalFiniteRange` and the assembled theorem.
- **§0.2:** Ramaré's closed form of C(q, a) is missing.

Layer 1 is partial. It has `VanlalngaiaRange`, the first prime before a gap, and the bounded-height propositions it takes from ExplicitZetaBounds. The other finite-range, zero-sum, gap and tabulation propositions are not in place, nor are the enclosures of γ and B. Layer 4 is partial. It has the exact forms of ∑ Λ(n)/n and ∑ 1/p, the elementary Mertens bounds and Vanlalngaia's theorem. It lacks the one-sided Rosser–Schoenfeld sums, Ramaré's bounds, the sums of primes and the Riemann-hypothesis forms. Layers 2, 3, 5, 6 and 7 are untouched.

## The frontier

- **The Brun–Titchmarsh inequality with constant 2 (§0.1)**: four things remain. The first is the weighted large sieve with c = 3/2 (ExplicitZetaBounds §6.5). The second is Büthe's O*(58/√u) error for S(u) from u = 10⁹, to be derived from the exact form already proved. The third is `MVDiagonalFiniteRange` below 10⁹. The last is the assembled theorem. `BrunTitchmarshFiniteRange` is stated but assumed, not checked.
- **Ramaré's closed form for C(q, a) (§0.2)**: the expression through γ, ∑_{p ∣ q} log p/(p − 1) and (L′/L)(1, χ). Ramaré's transfer in §6.4 needs it.
- **Büthe's √x-normalised transfer (§0.4) and the ray-class agreement (§0.6)**: the latter needs the `rayClassPsi` of ZerosOfLFunctions §8.7, which the index does not hold.
- **The rest of Layer 1**: the finite-range, zero-sum, prime-gap and tabulation propositions, and the decimal enclosures of γ and B.
- **The general unconditional scheme (§3.1)**: the roadmap's central result, not begun. It needs the zero-free regions and zero counts of ExplicitZetaBounds and the explicit formula of ZerosOfLFunctions. Until it lands, Vanlalngaia's θ-input remains an assumption.
