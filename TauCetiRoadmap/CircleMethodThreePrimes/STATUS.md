<!--tauceti-status:v1 {"roadmap":"CircleMethodThreePrimes","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8","ts":"2026-12-29T08:54:21Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"identify ramanujanSum q n with the Kloosterman sum S(n, 0; q) (§0.2)","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"§4.8 (R(N) asymptotic, Vinogradov's theorem under the proposition) and §4.9 (prove SiegelWalfiszBound, unconditional theorem)","state":"partial"}],"readme_sha":"42ca43f7bbe71d4b38b2c3bf9c1ee47e0b656d5b68c8dea8b051c8db158016f8","roadmap":"CircleMethodThreePrimes","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8"}-->
# Status: CircleMethodThreePrimes

This file documents the status of the CircleMethodThreePrimes roadmap up until `6eb5ff9` (2026-12-29T08:54:21Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1, 2 and 3 are done. The circle method reaches the asymptotic formula for the weighted count r(N), proved conditionally on the Siegel–Walfisz proposition. Two steps have not begun: passing from r(N) to the prime count R(N), which gives Vinogradov's theorem, and discharging the proposition. Layer 0 lacks only the identification of Ramanujan sums with Kloosterman sums.

### Named results

- **The asymptotic formula for r(N)** — assuming `SiegelWalfiszBound`, for every A > 0, [|r(N) − ½ 𝔖(N) N²| ≤ C N² (log N)^(−A)](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/AsymptoticFormula.html#TauCeti.SiegelWalfiszBound.threePrimeWeight_asymptotic). It combines [the major-arc integral](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/AsymptoticFormula.html#TauCeti.SiegelWalfiszBound.exists_norm_setIntegral_majorArcs_sub_le), the minor-arc moment and the truncation of the singular series.
- **The major-arc approximation** — under the proposition, for q ≤ (log N)^B, [S(a/q + β) differs from (μ(q)/φ(q)) T(β)](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/MajorArc.html#TauCeti.SiegelWalfiszBound.primeExpSum_majorArc) by a logarithmic saving. This is §3.2, obtained by Abel summation in β from Siegel–Walfisz twisted by e(an/q).
- **Vinogradov's minor-arc bound** — when α lies within q⁻² of a reduced a/q, [|S(α)| ≤ C (N/√q + N^(4/5) + √(Nq)) (log N)⁴](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/MinorArc.html#TauCeti.norm_primeExpSum_le). Combined with Parseval it bounds [the cubic moment on the minor arcs](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/CubicMoment.html#TauCeti.setIntegral_norm_primeExpSum_pow_three_minorArcs_le).
- **The singular series** — [its Euler product](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/SingularSeries.html#TauCeti.singularSeries_hasProd) gives that 𝔖 [vanishes at even N](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/SingularSeries.html#TauCeti.singularSeries_eq_zero_of_even) and is [bounded below on odd N](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/SingularSeries.html#TauCeti.singularSeries_lower_bound_of_odd). By [the closed form 𝔖(N) = 𝔖(1) ∏_{p∣N} (1 − 1/(p² − 3p + 3))](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/SingularSeries.html#TauCeti.singularSeries_eq_singularSeries_one_mul_prod_primeFactors), it is also at most 𝔖(1).
- **The integral representation** — [r(N) = ∫₀¹ S(α)³ e(−Nα) dα](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/ThreePrimeCount.html#TauCeti.threePrimeWeight_eq_integral), by orthogonality of the additive character.

### Notable definitions and infrastructure

- **The exponential sum over primes.** [S(α) = ∑_{n≤N} Λ(n) e(nα)](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/PrimeExpSum.html#TauCeti.primeExpSum) is the object every layer from 2 on estimates.
- **The Siegel–Walfisz proposition.** [`SiegelWalfiszBound`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebyshev/SiegelWalfisz.html#TauCeti.SiegelWalfiszBound) fixes its constant before x, q and a. Because the major-arc results take it as a hypothesis, §§3.2–4.7 could be proved without the supplier roadmap.
- **The three-primes counts.** [The weighted count r(N)](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/ThreePrimeCount.html#TauCeti.threePrimeWeight) and [the number R(N) of ordered prime triples](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/ThreePrimeCount.html#TauCeti.threePrimeCount) are both defined, with the vanishing for N ≤ 5 and the roadmap's small values. R(N) is the count that §4.8 still has to reach.

### Roadmap coverage

- **Layers 1, 2 and 3** are done.
- **Layer 0** is done except the §0.2 identification of `ramanujanSum q n` with the Kloosterman sum S(n, 0; q). Ramanujan sums are [written over the units mod q](https://taucetiproject.org/docs/TauCeti/NumberTheory/CircleMethod/RamanujanSum.html#TauCeti.ramanujanSum_eq_sum_isUnit), and Tau Ceti has a [Kloosterman sum over finite rings](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/Basic.html#TauCeti.kloostermanSum), but no theorem in the tree connects the two.
- **Layer 4** is partial. §§4.1–4.7 are done, conditional on the proposition where the roadmap says they should be. Neither §4.8 (`threePrimeCount_asymptotic`, `vinogradov_threePrimes`) nor §4.9 is in the tree.

## The frontier

- **From r(N) to R(N) (§4.8).** Prove that R(N) (log N)³ / N² − ½ 𝔖(N) → 0 under the proposition. This means removing the prime-power contribution, which is O(N^(3/2) (log N)³), and then removing the logarithmic weights by partial summation. Every input is in place.
- **Vinogradov's theorem from the proposition (§4.8).** This is immediate once the R(N) asymptotic is proved: combine it with the lower bound for 𝔖 on odd N to get an existential N₀ beyond which every odd N is a sum of three primes.
- **Discharging the proposition (§4.9).** This needs a Siegel–Walfisz theorem that is uniform in q ≤ (log x)^B, which the roadmap takes from AnalyticNumberTheoryPartI. The tree has only the [prime number theorem with any log-power saving in a fixed residue class](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebyshev/PrimeNumberTheorem.html#Chebyshev.exists_abs_psiAP_sub_div_totient_le_div_log_pow). That holds one modulus at a time, which by Convention 7 does not give `SiegelWalfiszBound`. No uniform version was found. This step is the real blocker for the unconditional theorem.
- **Ramanujan sums as Kloosterman sums (§0.2).** Identify `ramanujanSum q n` with S(n, 0; q) for the existing finite-ring Kloosterman sum. This is a small, independent step that nothing downstream depends on.
