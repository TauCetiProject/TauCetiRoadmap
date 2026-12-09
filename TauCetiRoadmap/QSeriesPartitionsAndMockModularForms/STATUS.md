<!--tauceti-status:v1 {"roadmap":"QSeriesPartitionsAndMockModularForms","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871","ts":"2026-12-06T19:17:05Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the parametrised formal product P̂(a;X) (1.4), two-unit inversion (1.5) and analytic finite-prefix limits (1.6)","state":"partial"},{"id":"Layer 2","remaining":"series Φ, Ψ and convergence (2.1-2.3), large-base and formal q-binomial (2.4), Ramanujan's 1ψ1 (2.5), infinite Bailey lemma and limits (2.7)","state":"partial"},{"id":"Layer 3","remaining":"rectangle polynomial (3.1), residue-class counts and analytic Rogers-Ramanujan (3.3), quintuple product (3.4), partition series (3.5)","state":"partial"},{"id":"Layer 4","remaining":"vector partitions and the crank generating function (4.2-4.3), residue counts, dissections and all congruences (4.4-4.9)","state":"partial"},{"id":"Layer 5","remaining":"derivative bounds for beta, odd theta, eta multiplier, Mordell integral, Zwegers R and the completed mu (5.1-5.2, 5.4-5.7)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"4c75f99ba646f52b0d4306bf4a9ca751e5b4a22af8dc4a8405e795588bbd16b9","roadmap":"QSeriesPartitionsAndMockModularForms","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871"}-->
# Status: QSeriesPartitionsAndMockModularForms

This file documents the status of the QSeriesPartitionsAndMockModularForms roadmap up until `c1b405a` (2026-12-06T19:17:05Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1–5 have all started, and none is finished. The Rogers–Ramanujan identities hold as formal identities, with the gap-two side of the counting theorem proved. Layer 2 has Bailey pairs, the finite Bailey transformation and the analytic q-binomial theorem. The rank generating function has its Durfee-square formula. Everything modular, from Layer 6 onward, has not begun.

### Named results

- **The Rogers–Ramanujan identities, formally**: Σ X^(k²)/(X;X)ₖ and Σ X^(k²+k)/(X;X)ₖ are the inverses of the products of 1 − Xⁿ over n ≡ ±1 and n ≡ ±2 modulo 5. They are proved by passing Schur's finite identities to the limit and factoring the resulting theta series with Jacobi's triple product along progressions ([`rogersRamanujanSeries_eq_invOfUnit_formalQPochhammerResidueProduct`](https://taucetiproject.org/docs/TauCeti/RingTheory/QCalculus/RogersRamanujan.html#TauCeti.rogersRamanujanSeries_eq_invOfUnit_formalQPochhammerResidueProduct), [`rogersRamanujanSeriesTwo_eq_invOfUnit_formalQPochhammerResidueProduct`](https://taucetiproject.org/docs/TauCeti/RingTheory/QCalculus/RogersRamanujan.html#TauCeti.rogersRamanujanSeriesTwo_eq_invOfUnit_formalQPochhammerResidueProduct)).
- **The Rogers–Ramanujan series count gap-two partitions**: the n-th coefficient of the first series is the number of partitions of n whose parts differ pairwise by at least 2. For the second series the parts must also be at least 2 ([`coeff_rogersRamanujanSeries_eq_card_isGapTwo`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/RogersRamanujan.html#TauCeti.coeff_rogersRamanujanSeries_eq_card_isGapTwo), [`coeff_rogersRamanujanSeriesTwo_eq_card_isGapTwo`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/RogersRamanujan.html#TauCeti.coeff_rogersRamanujanSeriesTwo_eq_card_isGapTwo)).
- **The finite Bailey transformation**: for unit parameters ρ₁, ρ₂, the two-parameter Bailey step sends Bailey pairs to Bailey pairs ([`mem_baileyPair_baileyStepAlpha_baileyStepBeta`](https://taucetiproject.org/docs/TauCeti/Algebra/Ring/QPochhammer/Bailey/Transformation.html#TauCeti.mem_baileyPair_baileyStepAlpha_baileyStepBeta)).
- **The q-binomial theorem**: Σ (a;q)ₙzⁿ/(q;q)ₙ = (az;q)∞/(z;q)∞, with absolute convergence for |q| < 1 and |z| < 1 ([`tsum_qPochhammer_mul_pow_div_qPochhammer`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/QPochhammer/Binomial.html#TauCeti.tsum_qPochhammer_mul_pow_div_qPochhammer)).
- **The Durfee-square formula for the rank**: cutting each Young diagram at its Durfee square expresses Dyson's rank generating series as the formal Durfee-square sum, with the two side pieces counted by bounded-part series ([`Nat.Partition.rankGenFun_eq_durfee`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/RankGenFunDurfee.html#Nat.Partition.rankGenFun_eq_durfee)).

### Notable definitions and infrastructure

- **Formal residue-class products** ∏(1 − X^(r+di)) over a set of starting exponents r. Each is a unit, and the products are multiplicative over disjoint unions of starting sets. These are the product sides of Rogers–Ramanujan-type identities and of any future dissection by residues ([`formalQPochhammerResidueProduct`](https://taucetiproject.org/docs/TauCeti/RingTheory/QCalculus/FormalProgression.html#TauCeti.formalQPochhammerResidueProduct)).
- **The module of Bailey pairs** relative to (a, q). Its denominators are specified units rather than quotients, and it transports along ring homomorphisms. The infinite Bailey lemma of §2.7 builds on it ([`baileyPair`](https://taucetiproject.org/docs/TauCeti/Algebra/Ring/QPochhammer/Bailey.html#TauCeti.baileyPair)).
- **Zwegers' error kernel** E(w) = 2∫₀ʷ exp(−πt²) dt as an entire function, with E(x) = sgn(x)(1 − β(x²)) on the real line. This is the input to the nonholomorphic correction R ([`zwegersE`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Erf/Zwegers.html#TauCeti.zwegersE)).

### Roadmap coverage

- **Layer 1 is partial.** Integer-indexed products (§1.2) and regular quotients (§1.3) are done. Formal residue-class products exist, but the parametrised formal product P̂(a;X) of §1.4 does not. Two-unit inversion (§1.5) and finite-prefix limits (§1.6) are untouched.
- **Layer 2 is partial.** Bailey pairs (§2.6) are done. §2.7 has only its finite transformation. §2.4 has only the small-base analytic q-binomial theorem. The series Φ and Ψ with their convergence domains (§§2.1–2.3) and Ramanujan's ₁ψ₁ (§2.5) are untouched.
- **Layer 3 is partial.** Schur's identities (§3.2) are done. §3.1 has the signed-index Gaussian and the subset-sum expansion, but not the rectangle polynomial or the unit-free identity G·Pₖ·Pₙ₋ₖ = Pₙ. §3.3 has both formal identities and the gap-two counts. The residue-class counts and the analytic form are missing. The quintuple product (§3.4) and the partition-series adapters (§3.5) are untouched.
- **Layer 4 is partial.** §4.1 is done, and the rank half of §4.3 is done. Vector partitions, the crank formula, residue counts, dissections and every congruence (§§4.2, 4.4–4.9) are untouched.
- **Layer 5 is partial.** §5.3 is done apart from the derivative bounds on β. §§5.1–5.2 and 5.4–5.7 are untouched.
- **Layers 6–11 are untouched.**

## The frontier

- **The Rogers–Ramanujan counting theorem (§3.3)**: both formal identities and the gap-two counts are in place. What remains is to read the inverse residue-class products as counting partitions into parts ≡ ±1 (resp. ±2) mod 5, defining `IsPlusMinusOneMod5`, and to combine the two readings.
- **Rogers–Ramanujan for |q| < 1 (§3.3)**: the analytic form needs the finite-prefix limits of §1.6 and a formal-to-analytic transfer.
- **The crank generating function (§§4.2–4.3)**: this needs weighted vector partitions and C = V + (1 − z)X. The analytic q-binomial theorem is now available. The formal q-binomial adapter and P̂(a;X) (§1.4) are still missing.
- **The infinite Bailey lemma (§2.7)**: the finite transformation is done. The absolutely convergent form and its one- and two-parameter limits need §1.6.
- **The Mordell integral and Zwegers' R (§§5.4–5.5)**: the kernel E and the tail β are done. What remains is the Gaussian bounds on β's derivatives, plus the odd theta normalization (§5.1) for the completed Lerch sum.
