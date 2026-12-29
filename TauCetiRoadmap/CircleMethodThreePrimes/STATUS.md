<!--tauceti-status:v1 {"roadmap":"CircleMethodThreePrimes","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e","ts":"2026-12-22T14:26:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"identify ramanujanSum q n with the Kloosterman sum S(n, 0; q) (§0.2)","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"primeExpSum_majorArc (§3.2), by Abel summation in β from the twisted Siegel–Walfisz bound","state":"partial"},{"id":"Layer 4","remaining":"r(N), R(N) and the integral representation (4.1); major arcs 4.6; asymptotic formula and Vinogradov's theorem 4.7-4.9","state":"partial"}],"readme_sha":"42ca43f7bbe71d4b38b2c3bf9c1ee47e0b656d5b68c8dea8b051c8db158016f8","roadmap":"CircleMethodThreePrimes","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e"}-->
# Status: CircleMethodThreePrimes

This file documents the status of the CircleMethodThreePrimes roadmap up until `205ff03` (2026-12-22T14:26:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Both bilinear layers and the whole of Layer 2 are done, including Vinogradov's minor-arc bound, so every minor-arc input to the circle method is in place. Still missing are the major-arc approximation of S, the weighted count r(N) and its integral representation, and everything from the major-arc integral through the three-primes theorem. The proposition `SiegelWalfiszBound` is also not yet discharged.

### Named results

- **Vinogradov's minor-arc bound.** When α lies within q⁻² of a reduced a/q, [|S(α)| ≤ C (N/√q + N^(4/5) + √(Nq)) (log N)⁴](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/MinorArc.html#TauCeti.norm_primeExpSum_le). It also holds [with C = 896](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/MinorArc.html#TauCeti.norm_primeExpSum_le_mul). It comes from [Vaughan's bound for general cutoffs](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/VaughanBound.html#TauCeti.norm_sum_vonMangoldt_smul_expTwoPiI_le) by choosing the cutoffs.
- **The minor-arc cubic moment.** On the minor arcs, S [saves √Q over N (log N)⁴](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/CubicMoment.html#TauCeti.norm_primeExpSum_le_div_sqrt_of_mem_minorArcs). Combined with Parseval this bounds [∫_𝔪 |S(α)|³ dα](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/CubicMoment.html#TauCeti.setIntegral_norm_primeExpSum_pow_three_minorArcs_le), which is the whole minor-arc contribution to r(N).
- **Siegel–Walfisz twisted by e(an/q).** Under the proposition, [∑_{n≤x} Λ(n) e(an/q) = (μ(q)/φ(q)) x + O(x (log x)^(−A))](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/SiegelWalfisz.html#TauCeti.SiegelWalfiszBound.exists_norm_sum_vonMangoldt_mul_expTwoPiI_sub_le), uniformly for q ≤ (log x)^B. This is the β = 0 core of the major-arc approximation.
- **The Euler product of the singular series.** [𝔖(N) = ∏_{p∣N} (1 − (p − 1)⁻²) ∏_{p∤N} (1 + (p − 1)⁻³)](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/SingularSeries.html#TauCeti.singularSeries_hasProd). Hence 𝔖 [vanishes at even N](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/SingularSeries.html#TauCeti.singularSeries_eq_zero_of_even) and is [bounded below on odd N](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/SingularSeries.html#TauCeti.singularSeries_lower_bound_of_odd).
- **The singular integral.** [∫₀¹ T(β)³ e(−Nβ) dβ = (N − 1)(N − 2)/2](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/SingularIntegral.html#TauCeti.integral_sum_expTwoPiI_pow_three_mul), and [cutting it to |β| ≤ Q/N](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/SingularIntegral.html#TauCeti.norm_integral_sum_expTwoPiI_pow_three_mul_sub_le) costs at most N²/(8Q²).

### Notable definitions and infrastructure

- **The exponential sum over primes.** [S(α) = ∑_{n≤N} Λ(n) e(nα)](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/PrimeExpSum.html#TauCeti.primeExpSum) is the object every remaining step integrates. It comes with [Parseval](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/PrimeExpSum.html#TauCeti.integral_norm_sq_primeExpSum) and the trivial bound by ψ(N).
- **The Siegel–Walfisz proposition.** [`SiegelWalfiszBound`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebyshev/SiegelWalfisz.html#TauCeti.SiegelWalfiszBound) fixes the constant before x, q and a. This lets §3.2 and §§4.6–4.8 be proved without the supplier.
- **Summation by parts for S.** [The prefix-sum transfer](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/PrimeExpSum.html#TauCeti.norm_primeExpSum_add_sub_le_of_prefix) passes a bound on the partial sums at a point to S at a shifted point. It is the Abel-summation step that §3.2 needs.

### Roadmap coverage

- **Layers 1 and 2** are done.
- **Layer 0** is done except the §0.2 identification of Ramanujan sums with the Kloosterman sum S(n, 0; q). Ramanujan sums are [written over the units mod q](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/RamanujanSum.html#TauCeti.ramanujanSum_eq_sum_isUnit), and Tau Ceti has a general [Kloosterman sum over finite rings](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/Basic.html#TauCeti.kloostermanSum), but no theorem connects the two.
- **Layer 3** is partial. §3.1 is done, but `primeExpSum_majorArc` (§3.2) is not in the tree.
- **Layer 4** is partial. Done: the arcs (§4.2), the minor arcs (§4.3), the singular series (§4.4) and the singular integral (§4.5). r(N) and R(N) are not defined, so §4.1 has only [three-summand orthogonality](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/AdditiveCharacter.html#TauCeti.integral_sum_mul_expTwoPiI_pow_three_mul). §§4.6–4.9 are open.

## The frontier

- **The integral representation (§4.1).** Define r(N) and R(N), then prove r(N) = ∫₀¹ S(α)³ e(−Nα) dα. This should specialise the existing three-summand orthogonality directly.
- **The major-arc form (§3.2).** Combine the twisted Siegel–Walfisz estimate with the summation-by-parts transfer to get S(a/q + β) ≈ (μ(q)/φ(q)) T(β) with error C (1 + |β|N) N (log N)^(−A). Below √N, use the trivial bound.
- **The major-arc integral (§4.6).** Once §3.2 lands, substitute it into ∫_𝔐 S³ e(−Nα). Collect c_q(N) from the sum over a, then apply the truncated singular integral.
- **The asymptotic formula and Vinogradov's theorem (§§4.7–4.8).** Assemble §4.1, the minor-arc moment, the major-arc integral and the singular-series truncation. Then remove the prime powers to pass from r(N) to R(N).
- **Discharging the proposition (§4.9).** The tree has the prime number theorem in a [fixed residue class](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebyshev/PrimeNumberTheorem.html#Chebyshev.exists_abs_psiAP_sub_div_totient_le_div_log_pow). That result is per modulus, and Convention 7 says such a result does not give `SiegelWalfiszBound`. No uniform Siegel–Walfisz theorem turned up.
