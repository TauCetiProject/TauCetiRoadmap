<!--tauceti-status:v1 {"roadmap":"EffectiveClassNumbers","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the reduced-form decomposition of zeta_K(s)/zeta(2s) (0.6) and the nonaxial asymptotic N_q(t) ~ pi t/sqrt d (0.7)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"c48e72325d15ec7a9c8cb4f0c5a4aceb6c6e26f3abd3246d1c508a2193b1b4aa","roadmap":"EffectiveClassNumbers","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: EffectiveClassNumbers

This file documents the status of the EffectiveClassNumbers roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of Layer 0, the arithmetic of imaginary quadratic fields, is now in place. That covers genus divisibility, the odd-class-number discriminants, the weight θ, the split-prime bound, the Liouville agreement and the integrated lattice-point estimate. Its zeta decomposition is still missing. Nothing has landed yet for Goldfeld's analytic principle, the rank-three curves, Oesterlé's bounds, effective finiteness or class number three (Layers 1–5).

### Named results

- **Genus divisibility** — for an imaginary quadratic field whose discriminant has t distinct prime factors, 2^(t−1) divides the class number ([`two_pow_card_primeFactors_discr_sub_one_dvd_classNumber`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/Quadratic/GenusDivisibility.html#TauCeti.Multiquadratic.two_pow_card_primeFactors_discr_sub_one_dvd_classNumber)).
- **Discriminants of odd class number** — an imaginary quadratic field of odd class number has discriminant −4, −8, or −p for a prime p ≡ 3 mod 4 ([`discr_eq_neg_four_or_eq_neg_eight_or_exists_prime_of_odd_classNumber`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/Quadratic/GenusDivisibility.html#TauCeti.Multiquadratic.discr_eq_neg_four_or_eq_neg_eight_or_exists_prime_of_odd_classNumber)). This is the first step of the class-number-three reduction.
- **The split-prime bound** — a prime p that splits in K satisfies d ≤ 4p^h, so small primes must be inert when h is small ([`natAbs_discr_le_four_mul_pow_classNumber_of_absNorm_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/Quadratic/SplitPrimeBound.html#TauCeti.Multiquadratic.natAbs_discr_le_four_mul_pow_classNumber_of_absNorm_eq)).
- **Agreement of the quadratic character with Liouville's function** — χ_D(n) = λ(n) whenever n is prime to d and 4n^h < d ([`fundamentalDiscriminantChar_discr_eq_liouville`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/Quadratic/SplitPrimeBound.html#TauCeti.Multiquadratic.fundamentalDiscriminantChar_discr_eq_liouville)). This is the input that lets the Layer 3 L-functions be compared with Liouville products.
- **Oesterlé's integrated nonaxial lattice-point estimate** — for a reduced form of discriminant −d, ∫₀^A N_q(t) dt is at most ∫₀^A (πt/√d)·1_{[√d/2,∞)}(t) dt ([`integral_nonaxialCount_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuadraticForm/NonaxialCount.html#TauCeti.BinaryQuadraticForm.integral_nonaxialCount_le)). This is the hypothesis that the Layer 1 positive Mellin comparison consumes.

### Notable definitions and infrastructure

- **Oesterlé's ramified-prime weight θ(d)** ([`Nat.ramifiedWeight`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/Quadratic/RamifiedWeight.html#Nat.ramifiedWeight)) is the factor that multiplies log d in the bounds 7000 and 55. Its full API is in place: it lies in (0, 1], every factor is at least 1/4, it ignores multiplicities, and it is [trivial for odd class number](https://taucetiproject.org/docs/TauCeti/NumberTheory/Multiquadratic/Quadratic/RamifiedWeight.html#TauCeti.Multiquadratic.ramifiedWeight_natAbs_discr_eq_one_of_odd_classNumber). So Layer 5 can apply the bound 55 with θ = 1.
- **The nonaxial count N_q(t)** ([`nonaxialCount`](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuadraticForm/NonaxialCount.html#TauCeti.BinaryQuadraticForm.nonaxialCount)) is shown to be monotone and integrable on bounded intervals, and to vanish below √d/2. That last fact uses the last-coefficient bound for reduced forms, [c ≥ √d/2](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuadraticForm/Reduced.html#TauCeti.IsReducedForm.sqrt_div_two_le_c), together with the [strict version for primitive forms](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuadraticForm/PrimitiveReduced.html#TauCeti.IsReducedForm.neg_discrim_lt_four_mul_c_sq).
- **Ramified primes as prime factors of the discriminant** ([`ramifiedPrimes_eq_primeFactors_discr`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/RamifiedPrimes.html#NumberField.ramifiedPrimes_eq_primeFactors_discr)) is the bridge that lets the genus-theory count of ramified primes be read as t, the number of primes dividing d.

### Roadmap coverage

Layer 0 is partial. The following are proved: §0.1 (genus divisibility and the one-prime classification), §0.2 (the last-coefficient bound), §0.3 (θ with its API), §0.4 (the split-prime bound), §0.5 (the Liouville agreement) and the main estimate of §0.7. Still missing are the reduced-form decomposition of ζ_K(s)/ζ(2s) in §0.6 with its partial-zeta/Epstein comparison, and the asymptotic N_q(t) ∼ πt/√d in §0.7. The §0.1 sign adapter is not among this window's declarations, so this report does not establish it, although the published documentation contains a degree-two sign equivalence, `NumberField.isTotallyComplex_iff_discr_lt_zero_of_finrank_eq_two`. Layers 1–5 are untouched.

## The frontier

- **The reduced-form decomposition (§0.6)** — express ζ_K(s)/ζ(2s) as a sum over the h reduced forms of axial and primitive nonaxial terms, and bound Σ_(n ≤ √d/2) ν_n ≤ h for d > 4. It needs the partial-zeta/Epstein comparison and ImaginaryQuadraticClassNumber H1.3 and H2.2. This is the last substantial piece of Layer 0.
- **The nonaxial asymptotic (§0.7)** — prove N_q(t) ∼ πt/√d as t → ∞, which completes §0.7.
- **Class number three forces a prime discriminant (§5.1)** — this is now close. The odd-class-number classification already gives −4, −8 or −p. What remains is to show that the fields of discriminant −4 and −8 have class number 1, and that p ≡ 7 mod 8 forces p ≤ 32 through the split-prime bound.
- **Goldfeld's completion and Oesterlé's conditions (§§1.1–1.2)** — this opens Layer 1. The degree-four completion d^(s−1)M^sΓ(s)²Ψ(s)G(s) has no dependency on Layer 0, and the integrated lattice estimate is already available for §1.4's positive Mellin comparison.
- **The rank-three curves (Layer 2)** — this depends on EllipticCurveModularity and EffectiveDiophantineMethods, and on Gross–Zagier constructions that the README says are not yet in the libraries. It is the longest-lead item on the roadmap.
