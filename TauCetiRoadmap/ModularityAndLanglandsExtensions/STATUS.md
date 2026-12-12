<!--tauceti-status:v1 {"roadmap":"ModularityAndLanglandsExtensions","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"unassessed"},{"id":"Layer 1","remaining":"weight one and Artin targets, low-rank transfers, symmetric power lifts and SP_n for n at most 5 (sections 1.1-1.6, 1.8-1.15)","state":"partial"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","remaining":"everything beyond the determinant sign kernel (3.6): Arthur parameters and sign groups (3.8), GSp4 packets, Howe duality","state":"partial"},{"id":"Layer 4","remaining":"the symmetric-power L-function hypothesis for Sato-Tate (4.34) and its checks, general 4.14 and 4.25, purity and Ramanujan targets","state":"partial"},{"id":"Layer 5","state":"unassessed"}],"readme_sha":"982ab4b894f5736cb49c3896c171a23af0fe43069111b0fcc90515939b32cfa0","roadmap":"ModularityAndLanglandsExtensions","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: ModularityAndLanglandsExtensions

This file documents the status of the ModularityAndLanglandsExtensions roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** None of the four headline theorems is proved unconditionally. The elliptic Sato–Tate theorem (§4.34) is now proved given one analytic hypothesis, the holomorphy and nonvanishing of the symmetric-power L-functions on Re s ≥ 1. Layers 1 and 3 each have one target done: §1.7 in Layer 1 and §3.6 in Layer 3. Nothing has been reported for Layers 0, 2 and 5.

### Named results

- **Sato–Tate from the symmetric-power L-functions** — if, for every m ≥ 1, the good-prime Euler product of Sym^m E in the unitary normalization is holomorphic and nonvanishing on Re s ≥ 1, then the Frobenius angles of E are equidistributed for (2/π) sin²θ dθ ([`WeierstrassCurve.tendsto_frobeniusAngle_average_of_hasProd_symPowerEulerFactor`](https://taucetiproject.org/docs/TauCeti/NumberTheory/SatoTate/SymPowerLFunction.html#WeierstrassCurve.tendsto_frobeniusAngle_average_of_hasProd_symPowerEulerFactor)).
- **Prime sums from an Euler product (Kedlaya's Theorem 24.2 over ℚ)** — if an Euler product in parameters of modulus at most 1 is (s − 1)^{−c} times a function holomorphic and nonvanishing on Re s ≥ 1, then its prime sums are c·x/log x + o(x/log x) ([`TauCeti.tendsto_sum_primesLE_mul_log_div_of_hasProd_inv_prod_one_sub`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EulerProduct/PrimeSum.html#TauCeti.tendsto_sum_primesLE_mul_log_div_of_hasProd_inv_prod_one_sub)).
- **The Weyl criterion for Frobenius angles** — the Frobenius angles of an elliptic curve over ℚ are Sato–Tate distributed exactly when every positive-degree symmetric-power character averages to zero over the good primes ([`WeierstrassCurve.tendsto_frobeniusAngle_average_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/SatoTate/WeylCriterion.html#WeierstrassCurve.tendsto_frobeniusAngle_average_iff)).
- **The Weyl integration formula in angle form** — integrating a continuous function of the conjugacy angle against Haar probability on SU(2) is the same as integrating it against (2/π) sin²θ on [0, π] ([`TauCeti.SU2.integral_comp_conjugacyAngle`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/Weyl/Angle.html#TauCeti.SU2.integral_comp_conjugacyAngle)).
- **Symmetric-power characters are Chebyshev polynomials** — on an element of SU(2) with conjugacy angle θ, the character of Sym^d is U_d(cos θ) ([`TauCeti.SU2.character_symPower_eq_chebyshevU_eval_cos_conjugacyAngle`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/Completeness.html#TauCeti.SU2.character_symPower_eq_chebyshevU_eval_cos_conjugacyAngle)).

### Notable definitions and infrastructure

- **Frobenius angles and good primes** — the [Frobenius angle](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/FrobeniusAngle.html#WeierstrassCurve.frobeniusAngle) and the [good primes up to x](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/MinimalModel/GoodPrimes.html#WeierstrassCurve.goodReductionPrimes) are read off the minimal model over ℚ_p, so they are invariants of the curve. The good primes now satisfy [the prime number theorem](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/MinimalModel/GoodPrimes/Counting.html#WeierstrassCurve.tendsto_card_goodReductionPrimes_mul_log_div), which is what lets the prime-sum asymptotics become averages.
- **The determinant sign kernel** — [the subgroup of (ℤ/2)^I cut out by Σ d_i s_i = 0](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/ArthurParameter/DeterminantSignKernel.html#TauCeti.determinantSignKernel) is the determinant-one restriction on component signs, taken before the central quotient, that the sign group S_ψ of §3.8 needs.
- **The projective image sandwich condition** — the [residual image hypothesis of Newton–Thorne's Theorem 2.1](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/ProjectiveImageSandwich/Basic.html#TauCeti.IsProjectiveImageSandwich), stated for any projective image in PGL₂(K) together with its strict bound on the field size.

### Roadmap coverage

**Layer 1** is partial. §1.7 is done, and the weight-one, Artin, low-rank transfer and symmetric-power targets (§§1.1–1.6, 1.8–1.15) have no reported work. **Layer 3** is partial. §3.6 is done, with its membership equation, the all-even and singleton-odd comparisons, and index and cardinality counts, and nothing else in the layer has been reported. **Layer 4** is partial. §4.34 is proved conditionally on the symmetric-power L-function hypothesis, but its numerical checks for y² = x³ − x + 1 are absent. §4.14 has its analytic half only for sequences indexed by the rational primes and its group half only for SU(2). The purity, Ramanujan and CM-field Sato–Tate targets have not begun. **Layers 0, 2 and 5** are unassessed, because no report so far records work on them.

## The frontier

- **Unconditional Sato–Tate over ℚ (§4.34)** — what remains is the hypothesis: for each m ≥ 1, L^S(Sym^m E, s + m/2) is holomorphic and nonvanishing on Re s ≥ 1 for non-CM E. The roadmap obtains it from potential automorphy of the symmetric powers (§2.39), Brauer induction, soluble descent and the AL.2–AL.3 properties of cuspidal L-functions. §2.39 rests on the Layer 2 apparatus, none of which has been reported.
- **The §4.34 checks** — the point counts and angles of y² = x³ − x + 1 at 5 and 7, and the check that the non-minimal model E′ has the same angle at 5. These are near and self-contained.
- **Equidistribution from L-functions in general (§4.14, then §4.25)** — the existing proof covers only the rational-prime case. The general target needs sequences in an arbitrary compact group with integer norms, with norm multiplicities bounded, and Serre's criterion over number fields builds on that.
- **The sign group of a discrete Arthur parameter (§3.8)** — §3.6 supplies the determinant restriction. The parameter data, the central quotient and the character ε_ψ remain.
- **Symmetric power lifts and SP_n for n ≤ 5 (§§1.10–1.15)** — the rest of Layer 1's low-rank programme. It depends on the imported Gelbart–Jacquet, Kim–Shahidi and Kim transfers.
