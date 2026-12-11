<!--tauceti-status:v1 {"roadmap":"CircleMethodThreePrimes","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"identify ramanujanSum q n with the Kloosterman sum S(n, 0; q) of AutomorphicSpectralTheory §1.16","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"define primeExpSum; Vinogradov's minor-arc bound via Vaughan's identity; Parseval and trivial bounds","state":"untouched"},{"id":"Layer 3","remaining":"SiegelWalfiszBound, the residue-class reduction of 3.1, and the major-arc form primeExpSum_majorArc","state":"untouched"},{"id":"Layer 4","remaining":"r(N), R(N) and the integral representation; minor- and major-arc bounds 4.3, 4.6; asymptotic formula and Vinogradov's theorem 4.7-4.9","state":"partial"}],"readme_sha":"42ca43f7bbe71d4b38b2c3bf9c1ee47e0b656d5b68c8dea8b051c8db158016f8","roadmap":"CircleMethodThreePrimes","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: CircleMethodThreePrimes

This file documents the status of the CircleMethodThreePrimes roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The pieces of the circle method that use no primes are largely done: the additive toolkit, both bilinear estimates, the arcs, the singular series and the singular integral. Everything that involves the exponential sum over primes has not begun. That covers Vinogradov's minor-arc bound, Parseval, the Siegel–Walfisz proposition, the major-arc approximation, the asymptotic formula and the three-primes theorem itself.

### Named results

- **The Euler product of the singular series** — [𝔖(N) = ∏_{p∣N} (1 − (p − 1)⁻²) ∏_{p∤N} (1 + (p − 1)⁻³)](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/SingularSeries.html#TauCeti.singularSeries_hasProd) as a product over the primes. It gives the parity statements of §4.4: 𝔖 [vanishes at even N](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/SingularSeries.html#TauCeti.singularSeries_eq_zero_of_even) and is [bounded below by a positive constant on odd N](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/SingularSeries.html#TauCeti.singularSeries_lower_bound_of_odd).
- **The singular integral** — [∫₀¹ T(β)³ e(−Nβ) dβ = (N − 1)(N − 2)/2](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/SingularIntegral.html#TauCeti.integral_sum_expTwoPiI_pow_three_mul) for N ≥ 1. [Restricting to |β| ≤ Q/N](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/SingularIntegral.html#TauCeti.norm_integral_sum_expTwoPiI_pow_three_mul_sub_le) changes it by at most N²/(8Q²), the explicit form of the §4.5 tail bound.
- **The type I bound** — [∑_{m≤M} min(X/m, 1/‖mα‖) ≤ 16 (X/q + M + q) log(2Mq)](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/TypeISum.html#TauCeti.sum_min_inv_distInt_le) whenever α is within q⁻² of a reduced fraction a/q, with an explicit constant.
- **The type II bound** — [the bilinear estimate for additive twists](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/BilinearSum.html#TauCeti.norm_typeII_le) of §1.2, which Vaughan's identity will feed in Layer 2.
- **The minor-arc approximation** — [every point of the minor arcs has a reduced approximation |α − a/q| ≤ q⁻² with Q < q ≤ N/Q](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/Arcs.html#TauCeti.exists_abs_sub_div_le_of_mem_minorArcs) once 2Q² ≤ N. This is the hypothesis of Vinogradov's bound in the form §4.3 needs.

### Notable definitions and infrastructure

- **The additive character and the distance to the nearest integer.** [e(α) = exp(2πiα)](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/AdditiveCharacter.html#TauCeti.expTwoPiI) and [‖α‖](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/AdditiveCharacter.html#TauCeti.distInt) are identified with Mathlib's Fourier character and the norm on ℝ/ℤ. They come with [orthogonality on [0, 1]](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/AdditiveCharacter.html#TauCeti.integral_expTwoPiI_intCast) and [the geometric-sum bound](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/AdditiveCharacter.html#TauCeti.norm_sum_expTwoPiI_le) min(N, 1/(2‖β‖)), using the `if` convention at the integers.
- **Ramanujan sums.** [c_q(n)](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/RamanujanSum.html#TauCeti.ramanujanSum) has [the divisor formula](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/RamanujanSum.html#TauCeti.ramanujanSum_eq_sum_divisors), [multiplicativity in q](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/RamanujanSum.html#TauCeti.ramanujanSum_mul) and the bound by gcd(n, q). The singular series is built from these.
- **The arcs.** [Major arcs](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/Arcs.html#TauCeti.majorArcs) and [minor arcs](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/Arcs.html#TauCeti.minorArcs) partition [Q/N, 1 + Q/N]. The major arcs are [pairwise disjoint](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/Arcs.html#TauCeti.pairwiseDisjoint_majorArc) when 2Q³ < N, so the circle integral can now be split.

### Roadmap coverage

Layer 0 is done except for one item in §0.2: Ramanujan sums have not been identified with the Kloosterman sum S(n, 0; q) of AutomorphicSpectralTheory. Layer 1 is done: the type I and type II bounds both landed. Layers 2 and 3 are untouched. Neither the exponential sum over primes, nor Parseval for it, nor the Siegel–Walfisz proposition has a declaration. Layer 4 is partial. The arcs (§4.2), the singular series (§4.4) and the singular integral (§4.5) are proved. §4.1 has only the [orthogonality for cubes of exponential sums](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/AdditiveCharacter.html#TauCeti.integral_sum_mul_expTwoPiI_pow_three_mul), and r(N) and R(N) are not yet defined. §§4.3 and 4.6–4.9 are open.

## The frontier

- **Vinogradov's minor-arc bound (§2.1)** — define S(α) = ∑ Λ(n) e(nα) and bound it by C (N q^(−1/2) + N^(4/5) + (Nq)^(1/2)) (log N)⁴. Layer 1 is now in hand. The remaining prerequisite is Vaughan's identity, with the incomplete logarithm and its coefficient energies, from SieveMethodsAndPrimePatterns §2.4.
- **The integral representation (§4.1)** — define r(N) and R(N) and prove r(N) = ∫₀¹ S(α)³ e(−Nα) dα. Once S is defined, this should be a direct specialisation of the three-summand orthogonality already proved.
- **Parseval and trivial bounds for S (§2.2)** — ∫₀¹ |S(α)|² dα = ∑ Λ(n)² ≤ (log 4 + 4) N log N. These are elementary once S exists, and together with §2.1 they give the minor-arc integral of §4.3.
- **The Siegel–Walfisz proposition and the major-arc form (Layer 3)** — state `SiegelWalfiszBound`, prove the reduction of ∑ Λ(n) e(an/q) to residue classes, and then prove the major-arc approximation of S under the proposition. This needs no supplier, because the bound is taken as a hypothesis.
- **Ramanujan sums as Kloosterman sums (§0.2)** — this waits on AutomorphicSpectralTheory, whose §1.16 Kloosterman sum the roadmap says has no declared Lean name. No other step of the circle method uses it.
