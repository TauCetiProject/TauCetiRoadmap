<!--tauceti-status:v1 {"roadmap":"EffectiveClassNumbers","to_sha":"51781f97055ac92adb859626970950eefba37125","ts":"2026-12-13T05:56:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the partial-zeta/Epstein comparison and reduced-form decomposition of zeta_K(s)/zeta(2s) (0.6), and the asymptotic N_q(t) ~ pi t/sqrt d (0.7)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"everything after 5.1: Hardy functions, Montgomery-Weinberger zeros and exclusion, least inert primes, the cutoff 907 and the sixteen discriminants","state":"partial"}],"readme_sha":"c7bcc301eee6f7f6a26041974f04c97a2cf5d50594fd4cd74638f120e4b93164","roadmap":"EffectiveClassNumbers","to_sha":"51781f97055ac92adb859626970950eefba37125"}-->
# Status: EffectiveClassNumbers

This file documents the status of the EffectiveClassNumbers roadmap up until `51781f9` (2026-12-13T05:56:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of Layer 0, the arithmetic of imaginary quadratic fields, is in place. Only the reduced-form decomposition of ζ_K(s)/ζ(2s) and the nonaxial asymptotic are missing. Layer 5 has its first step, the reduction of class number three to prime discriminants. Goldfeld's analytic principle, the rank-three curves, Oesterlé's bounds and effective finiteness (Layers 1–4) have not begun.

### Named results

- **Class number three forces a prime discriminant**: an imaginary quadratic field with h = 3 has discriminant −p for a prime p with p ≡ 3 mod 8, p = 23 or p = 31 ([`exists_prime_discr_eq_neg_of_classNumber_eq_three`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/Quadratic/OddClassNumber.html#TauCeti.Multiquadratic.exists_prime_discr_eq_neg_of_classNumber_eq_three)). This is §5.1, and it is the entry point for every later exclusion in Layer 5.
- **Genus divisibility**: if the discriminant of an imaginary quadratic field has t distinct prime factors, then 2^(t−1) divides the class number ([`two_pow_card_primeFactors_discr_sub_one_dvd_classNumber`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/Quadratic/GenusDivisibility.html#TauCeti.Multiquadratic.two_pow_card_primeFactors_discr_sub_one_dvd_classNumber)). So odd class number gives discriminant −4, −8 or −p with p ≡ 3 mod 4, and [class number odd and not one](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/Quadratic/OddClassNumber.html#TauCeti.Multiquadratic.exists_prime_discr_eq_neg_of_odd_classNumber_of_ne_one) leaves only −p.
- **The split-prime bound**: a prime p that splits in K satisfies d ≤ 4p^h, so small primes must be inert when h is small ([`natAbs_discr_le_four_mul_pow_classNumber_of_absNorm_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/Quadratic/SplitPrimeBound.html#TauCeti.Multiquadratic.natAbs_discr_le_four_mul_pow_classNumber_of_absNorm_eq)).
- **Agreement of the quadratic character with Liouville's function**: χ_D(n) = λ(n) whenever n is prime to d and 4n^h < d ([`fundamentalDiscriminantChar_discr_eq_liouville`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/Quadratic/SplitPrimeBound.html#TauCeti.Multiquadratic.fundamentalDiscriminantChar_discr_eq_liouville)). This lets the Layer 3 L-functions be compared with Liouville products.
- **Oesterlé's integrated nonaxial lattice-point estimate**: for a reduced form of discriminant −d, ∫₀^A N_q(t) dt is at most ∫₀^A (πt/√d)·1_{[√d/2,∞)}(t) dt ([`integral_nonaxialCount_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuadraticForm/NonaxialCount.html#TauCeti.BinaryQuadraticForm.integral_nonaxialCount_le)). This is the hypothesis that the Layer 1 positive Mellin comparison consumes.

### Notable definitions and infrastructure

- **Oesterlé's ramified-prime weight θ(d)** ([`Nat.ramifiedWeight`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/Quadratic/RamifiedWeight.html#Nat.ramifiedWeight)) is the factor that multiplies log d in the bounds 7000 and 55. Its full API is in place, including that it is [1 for odd class number](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/Quadratic/RamifiedWeight.html#TauCeti.Multiquadratic.ramifiedWeight_natAbs_discr_eq_one_of_odd_classNumber). So Layer 5 can apply the bound 55 with θ = 1.
- **The nonaxial count N_q(t)** ([`nonaxialCount`](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuadraticForm/NonaxialCount.html#TauCeti.BinaryQuadraticForm.nonaxialCount)) is monotone, integrable on bounded intervals and zero below √d/2. The last fact rests on the reduced-form bound [c ≥ √d/2](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuadraticForm/Reduced.html#TauCeti.IsReducedForm.sqrt_div_two_le_c).
- **The degree-two sign transport** ([`isTotallyComplex_iff_discr_lt_zero_of_finrank_eq_two`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/InfinitePlace/Basic.html#NumberField.isTotallyComplex_iff_discr_lt_zero_of_finrank_eq_two)) says that a quadratic field is totally complex exactly when its discriminant is negative. It is the §0.1 adapter, so supplier results stated for totally complex fields apply here.

### Roadmap coverage

Layer 0 is partial. Proved: §0.1 (sign transport, genus divisibility, the one-prime classification), §0.2 (the last-coefficient bound), §0.3 (θ with its API), §0.4 (the split-prime bound), §0.5 (the Liouville agreement) and the main estimate of §0.7. Missing: the partial-zeta/Epstein comparison and reduced-form decomposition of §0.6, and the asymptotic N_q(t) ∼ πt/√d of §0.7. The library does have general partial zeta functions of ideal classes, but nothing that ties them to reduced binary forms. Layer 5 is partial: §5.1 is done, and §§5.2–5.8 have not begun. Layers 1–4 are untouched. The tree has a Goldfeld-style residue lower bound for pairs of Dirichlet characters, but not Oesterlé's degree-four completion or conditions C1–C4.

## The frontier

- **The reduced-form decomposition (§0.6)**: prove the partial-zeta/Epstein comparison for the ideal I_q = aℤ + ((b + √D)/2)ℤ. Then decompose ζ_K(s)/ζ(2s) over the h reduced forms and prove Σ_(n ≤ √d/2) ν_n ≤ h for d > 4. This is the last substantial piece of Layer 0.
- **The nonaxial asymptotic (§0.7)**: prove N_q(t) ∼ πt/√d as t → ∞, which completes §0.7.
- **Least inert primes (§5.5)**: define the x-inert condition and prove that the least 43-, 67- and 163-inert primes are 1333963, 51599563 and 1432817816347. With §5.1 and the split-prime bound, this gives the small-range exclusion 907 < d < 10¹² of §5.6. It needs no analytic input.
- **Goldfeld's completion and Oesterlé's conditions (§§1.1–1.2)**: this opens Layer 1. It does not depend on the remaining Layer 0 work, and the integrated lattice estimate is already available for §1.4.
- **The rank-three curves (Layer 2)**: this depends on EllipticCurveModularity and EffectiveDiophantineMethods. It also needs Gross–Zagier constructions that the README says are not yet in the libraries. It has the longest lead time on the roadmap, and the cutoff d ≤ 907 of §5.7 waits on it through Layer 3.
