<!--tauceti-status:v1 {"roadmap":"QSeriesPartitionsAndMockModularForms","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"formal q-Pochhammer products (1.4), two-unit inversion (1.5) and analytic finite-prefix limits (1.6)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"rectangle polynomial and integral Gaussian identity (3.1), Rogers-Ramanujan identities (3.3), quintuple product (3.4), partition series (3.5)","state":"partial"},{"id":"Layer 4","remaining":"vector partitions, rank and crank generating functions, residue filters, dissections and all congruences (4.2-4.9)","state":"partial"},{"id":"Layer 5","remaining":"derivative bounds for beta, odd theta, eta multiplier, Mordell integral, Zwegers R and the completed mu (5.1-5.2, 5.4-5.7)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"4c75f99ba646f52b0d4306bf4a9ca751e5b4a22af8dc4a8405e795588bbd16b9","roadmap":"QSeriesPartitionsAndMockModularForms","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: QSeriesPartitionsAndMockModularForms

This file documents the status of the QSeriesPartitionsAndMockModularForms roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is finished, but four have started. Layers 1, 3, 4 and 5 each have one or two sections complete: integer-indexed q-products and their quotients, Schur's finite identities, the rank and crank, and Zwegers' error kernel. Layer 2's hypergeometric calculus and everything modular from Layer 6 onward have not begun.

### Named results

- **Schur's polynomial identities**: for every n, Σⱼ t^(j²)[n−j, j]ₜ and Σⱼ t^(j²+j)[n−j, j]ₜ equal Schur's alternating sums of Gaussian binomials with exponents h(5h+1)/2 and h(5h+3)/2. These are the finite forms behind the Rogers–Ramanujan identities ([`rogersRamanujanSum_eq_schurAlternatingSum`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/RogersRamanujan.html#TauCeti.rogersRamanujanSum_eq_schurAlternatingSum), [`rogersRamanujanSumTwo_eq_schurAlternatingSumTwo`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/RogersRamanujan.html#TauCeti.rogersRamanujanSumTwo_eq_schurAlternatingSumTwo)).
- **Concatenation of integer-indexed q-Pochhammer products**: (a;q)ᵢ₊ⱼ = (a;q)ᵢ(aqⁱ;q)ⱼ for all integers i, j at which the three products are defined, mixed signs included ([`qPochhammerInt_add`](https://taucetiproject.org/docs/TauCeti/Algebra/Ring/QPochhammer/Basic.html#TauCeti.qPochhammerInt_add)).
- **Conjugation negates the rank**: Dyson's rank of the conjugate partition is minus the original rank, so rank m and rank −m are equally frequent among the partitions of each n ([`Nat.Partition.rank_conjugate`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/RankCrank.html#Nat.Partition.rank_conjugate)).
- **Zwegers' kernel on the real line**: E(x) = sgn(x)(1 − β(x²)), linking the entire error kernel E to its Gaussian tail β = erfc(√(πt)) ([`zwegersE_ofReal_eq_sign_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Erf/Zwegers.html#TauCeti.zwegersE_ofReal_eq_sign_mul)).

### Notable definitions and infrastructure

- **The regular quotient coefficient** Qⱼ(A;B;q) of two parameter lists. It requires only the denominator that actually occurs to be a unit, so it terminates correctly where an individual negative-index product has a pole. Bilateral series in Layer 2 are built on it ([`List.qPochhammerRatio`](https://taucetiproject.org/docs/TauCeti/Algebra/Ring/QPochhammer/Quotient.html#List.qPochhammerRatio)).
- **The Gaussian binomial with an integer lower index**, which is zero below 0 and satisfies both q-Pascal recursions for every integer k. It lets Schur's floor indices go out of range without special cases ([`gaussianBinomialInt`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/GaussianBinomial.html#TauCeti.gaussianBinomialInt)).
- **Zwegers' error kernel** E(w) = 2∫₀ʷ exp(−πt²) dt as an entire function, with E′ = 2exp(−πw²), oddness and the erf comparison. This is the input to the nonholomorphic correction R ([`zwegersE`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Erf/Zwegers.html#TauCeti.zwegersE)).

### Roadmap coverage

Within Layer 1, §1.2 (integer-indexed products) and §1.3 (regular quotients) are done. Formal products (§1.4), two-unit inversion (§1.5) and analytic finite-prefix limits (§1.6) are not.

Within Layer 3, the finite Schur identities of §3.2 are done, together with their recurrences. Of §3.1 only the signed-index Gaussian has landed: the rectangle-partition polynomial and the integral identity G·Pₖ·Pₙ₋ₖ = Pₙ are missing. The Rogers–Ramanujan identities (§3.3), the quintuple product (§3.4) and the partition-series adapters (§3.5) are untouched.

Within Layer 4, §4.1 (rank, crank, conjugation, and the crank formulas with and without ones) is done. The generating series exist only as coefficientwise definitions; the Durfee-square and vector-partition formulas (§§4.2–4.3), residue counts, dissections and every congruence (§§4.4–4.9) are untouched.

Within Layer 5, §5.3 is done except for the derivative bounds on β that the completion series uses. The odd theta, the eta multiplier, the Mordell integral, R and the completed μ (§§5.1–5.2, 5.4–5.7) are untouched.

Layers 2 and 6–11 are untouched.

## The frontier

- **Rogers–Ramanujan identities (§3.3)**: Schur's identities are in place. The coefficientwise limit still needs the rectangle-partition reading of the Gaussian binomial (§3.1), formal q-products (§1.4) and the imported triple product.
- **Formal q-Pochhammer products (§1.4)**: specialize HabiroCyclotomicCompletions' integral infinite product to P̂(a;X) and its unit tail P̂₊. Sections 3.3, 3.5, 4.2 and 4.3 all wait on this.
- **Unilateral and bilateral basic hypergeometric series (§§2.1–2.2)**: the coefficient calculus from §§1.2–1.3 is ready. Layer 2 has not started, and the q-binomial theorem (§2.4) also needs the analytic limits of §1.6.
- **Rank and crank generating functions (§4.3)**: what remains is the Durfee-square formula for the rank series and C = V + (1−z)X for the crank. These need vector partitions (§4.2) and the q-binomial theorem.
- **The Mordell integral and Zwegers' R (§§5.4–5.5)**: the kernel E and the tail β are done. What remains is the Gaussian bounds on β's derivatives, plus the odd theta normalization (§5.1) for the completed Lerch sum.
