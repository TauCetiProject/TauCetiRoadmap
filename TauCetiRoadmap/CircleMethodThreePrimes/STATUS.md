<!--tauceti-status:v1 {"roadmap":"CircleMethodThreePrimes","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"identify ramanujanSum q n with the Kloosterman sum S(n, 0; q) (§0.2)","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"norm_primeExpSum_le: specialise Vaughan's bound at U = V = N^(2/5) to the stated (log N)^4 form","state":"partial"},{"id":"Layer 3","remaining":"the major-arc form primeExpSum_majorArc (§3.2), by Abel summation in β from the twisted Siegel–Walfisz bound","state":"partial"},{"id":"Layer 4","remaining":"r(N), R(N) and the integral representation; minor- and major-arc bounds 4.3, 4.6; asymptotic formula and Vinogradov's theorem 4.7-4.9","state":"partial"}],"readme_sha":"42ca43f7bbe71d4b38b2c3bf9c1ee47e0b656d5b68c8dea8b051c8db158016f8","roadmap":"CircleMethodThreePrimes","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: CircleMethodThreePrimes

This file documents the status of the CircleMethodThreePrimes roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The prime-free parts of the circle method are done: the additive toolkit, both bilinear estimates, the arcs, the singular series and the singular integral. The exponential sum over primes now exists, with Parseval, Vaughan's bound for general cutoffs, and the twisted Siegel–Walfisz estimate under the proposition. Still missing are the final form of Vinogradov's minor-arc bound, the major-arc approximation in β, and every step of Layer 4 that involves the weighted count r(N), from the integral representation through the three-primes theorem.

### Named results

- **Vaughan's bound for exponential sums over primes.** [|∑_{n≤N} Λ(n) e(nα)| is bounded explicitly](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/VaughanBound.html#TauCeti.norm_sum_vonMangoldt_smul_expTwoPiI_le) for any cutoffs U, V ≥ 1 whenever α lies within q⁻² of a reduced a/q. The bound is ψ(V), plus two type I terms, plus a dyadic type II term. It is the whole analytic content of §2.1, short of choosing U = V = N^(2/5).
- **Siegel–Walfisz twisted by e(an/q).** If the Siegel–Walfisz proposition holds, then [∑_{n≤x} Λ(n) e(an/q) = (μ(q)/φ(q)) x + O(x (log x)^(−A))](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/SiegelWalfisz.html#TauCeti.SiegelWalfiszBound.exists_norm_sum_vonMangoldt_mul_expTwoPiI_sub_le) uniformly for q ≤ (log x)^B and a coprime to q. This is the β = 0 core of the major-arc approximation.
- **Parseval for S.** [∫₀¹ |S(α)|² dα = ∑_{n≤N} Λ(n)²](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/PrimeExpSum.html#TauCeti.integral_norm_sq_primeExpSum), which is [at most (log 4) N log N](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/PrimeExpSum.html#TauCeti.integral_norm_sq_primeExpSum_le). Together with a supremum bound, this controls the minor-arc integral of S³.
- **The Euler product of the singular series.** [𝔖(N) = ∏_{p∣N} (1 − (p − 1)⁻²) ∏_{p∤N} (1 + (p − 1)⁻³)](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/SingularSeries.html#TauCeti.singularSeries_hasProd). It follows that 𝔖 [vanishes at even N](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/SingularSeries.html#TauCeti.singularSeries_eq_zero_of_even) and is [bounded below on odd N](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/SingularSeries.html#TauCeti.singularSeries_lower_bound_of_odd).
- **The singular integral.** [∫₀¹ T(β)³ e(−Nβ) dβ = (N − 1)(N − 2)/2](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/SingularIntegral.html#TauCeti.integral_sum_expTwoPiI_pow_three_mul), and [restricting to |β| ≤ Q/N](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/SingularIntegral.html#TauCeti.norm_integral_sum_expTwoPiI_pow_three_mul_sub_le) changes it by at most N²/(8Q²).

### Notable definitions and infrastructure

- **The exponential sum over primes.** [S(α) = ∑_{n=1}^N Λ(n) e(nα)](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/PrimeExpSum.html#TauCeti.primeExpSum) is the object that every remaining step of the circle method integrates. It is 1-periodic, satisfies the conjugation symmetry, and obeys [the trivial bound by ψ(N)](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/PrimeExpSum.html#TauCeti.norm_primeExpSum_le_psi).
- **The Siegel–Walfisz proposition.** [`SiegelWalfiszBound`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebyshev/SiegelWalfisz.html#TauCeti.SiegelWalfiszBound) states the logarithmic-saving bound with its constant chosen before x, q and a. This lets §3.2 and §§4.6–4.8 be proved without the supplier.
- **The arcs.** [Major](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/Arcs.html#TauCeti.majorArcs) and [minor arcs](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/Arcs.html#TauCeti.minorArcs) partition [Q/N, 1 + Q/N]. Every minor-arc point has [a reduced approximation with Q < q ≤ N/Q](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/Arcs.html#TauCeti.exists_abs_sub_div_le_of_mem_minorArcs), which is the hypothesis Vaughan's bound needs.

### Roadmap coverage

- **Layer 1** is done.
- **Layer 0** is done except the identification in §0.2 of Ramanujan sums with the Kloosterman sum S(n, 0; q). Ramanujan sums are now [written as sums over the units mod q](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/RamanujanSum.html#TauCeti.ramanujanSum_eq_sum_isUnit), which is the defining shape of S(n, 0; q). Tau Ceti also has a general [Kloosterman sum over finite rings](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/Basic.html#TauCeti.kloostermanSum), but nothing connects the two.
- **Layer 2** is partial. §2.2 is done. §2.1 has S and Vaughan's bound, but not the stated form `norm_primeExpSum_le`.
- **Layer 3** is partial. §3.1 is done: the proposition and the residue-class reduction. §3.2, `primeExpSum_majorArc`, is open.
- **Layer 4** is partial. The arcs (§4.2), the singular series (§4.4) and the singular integral (§4.5) are proved. r(N) and R(N) are not defined, so §4.1 has only [three-summand orthogonality](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/AdditiveCharacter.html#TauCeti.integral_sum_mul_expTwoPiI_pow_three_mul). §4.3 and §§4.6–4.9 are open.

## The frontier

- **Vinogradov's minor-arc bound (§2.1).** Specialise Vaughan's bound at U = V = ⌊N^(2/5)⌋ and absorb the four terms into C (N q^(−1/2) + N^(4/5) + (Nq)^(1/2)) (log N)⁴. This is bookkeeping with no new mathematics.
- **The integral representation (§4.1).** Define r(N) and R(N), then prove r(N) = ∫₀¹ S(α)³ e(−Nα) dα. With S now defined, this should be a direct specialisation of the three-summand orthogonality.
- **The major-arc form (§3.2).** Pass from the twisted Siegel–Walfisz estimate to S(a/q + β) ≈ (μ(q)/φ(q)) T(β) by Abel summation in β. Use the trivial bound for t < √N.
- **The minor-arc integral (§4.3).** Once §2.1 is in its stated form, the minor-arc approximation of §4.2 gives the supremum bound. Multiplying by the Parseval bound gives ∫_𝔪 |S|³.
- **Major arcs, asymptotic formula and Vinogradov's theorem (§§4.6–4.9).** These follow §3.2 and §4.1. For §4.9, no Siegel–Walfisz theorem from AnalyticNumberTheoryPartI turned up in the tree, so `SiegelWalfiszBound` cannot yet be discharged.
