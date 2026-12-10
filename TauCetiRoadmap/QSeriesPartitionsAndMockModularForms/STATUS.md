<!--tauceti-status:v1 {"roadmap":"QSeriesPartitionsAndMockModularForms","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83","ts":"2026-12-09T12:27:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the full formal product P̂(a;X) and its laws (1.4), two-unit inversion (1.5), the splitting P = Pₙ·P(aqⁿ) of 1.6","state":"partial"},{"id":"Layer 2","remaining":"series Φ, Ψ and convergence (2.1-2.3), large-base, Euler and general formal q-binomial (2.4), Ramanujan's 1ψ1 (2.5), infinite Bailey lemma and limits (2.7)","state":"partial"},{"id":"Layer 3","remaining":"rectangle polynomial and unit-free Gaussian identity (3.1), quintuple product (3.4), complex realization of the partition series (3.5)","state":"partial"},{"id":"Layer 4","remaining":"complex filter evaluations (4.3-4.4), complete rank and crank dissections (4.4a), equidistribution and all congruences (4.5-4.9)","state":"partial"},{"id":"Layer 5","remaining":"derivative bounds for beta, odd theta, eta multiplier, Mordell integral, Zwegers R and the completed mu (5.1-5.2, 5.4-5.7)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"58a3d48f309ef323c1e50d2b367b123f0bc50236de4c5ba7f59c8b091d457d23","roadmap":"QSeriesPartitionsAndMockModularForms","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83"}-->
# Status: QSeriesPartitionsAndMockModularForms

This file documents the status of the QSeriesPartitionsAndMockModularForms roadmap up until `e84b508` (2026-12-09T12:27:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Rogers–Ramanujan identities, the roadmap's first headline, are complete: counting, formal and analytic. Layer 4 has the rank and crank generating functions and residue counts, but no dissection or congruence yet. Layers 1, 2 and 5 are partial, and everything modular from Layer 6 onward has not begun.

### Named results

- **The Rogers–Ramanujan counting theorem** — for every n ≥ 0, the partitions of n with parts differing by at least two are as many as those into parts ≡ ±1 mod 5. The second identity does the same for gap-two parts at least 2 against parts ≡ ±2 mod 5 ([`card_isGapTwo_eq_card_isPlusMinusOneMod5`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/RogersRamanujan.html#Nat.Partition.card_isGapTwo_eq_card_isPlusMinusOneMod5), [`card_isGapTwo_and_two_le_eq_card_mod_five_eq_two_or_three`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/RogersRamanujan.html#Nat.Partition.card_isGapTwo_and_two_le_eq_card_mod_five_eq_two_or_three)).
- **The Rogers–Ramanujan identities for |q| < 1** — Σ q^(n²)/(q;q)ₙ = 1/∏(1−q^(5j+1))(1−q^(5j+4)) and its companion hold with absolute and locally uniform convergence on the disc. They are transferred from the formal identities ([`hasSum_rogersRamanujan`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/QPochhammer/RogersRamanujan.html#TauCeti.hasSum_rogersRamanujan), [`hasSum_rogersRamanujanTwo`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/QPochhammer/RogersRamanujan.html#TauCeti.hasSum_rogersRamanujanTwo)).
- **The crank generating function** — C(z;X) = V(z;X) + (1−z)X with V = (X;X)∞/((zX;X)∞(z⁻¹X;X)∞). It follows that crank m and crank −m are equally frequent among partitions of every n ≠ 1 ([`crankGenFun_eq_vectorPartition_genFun_add`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/CrankGenFun.html#Nat.Partition.crankGenFun_eq_vectorPartition_genFun_add), [`card_filter_crank_eq_neg`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/CrankGenFun.html#Nat.Partition.card_filter_crank_eq_neg)).
- **The Durfee-square formula for the rank** — cutting each Young diagram at its Durfee square expresses Dyson's rank generating series as the formal Durfee-square sum ([`Nat.Partition.rankGenFun_eq_durfee`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/RankGenFunDurfee.html#Nat.Partition.rankGenFun_eq_durfee)).
- **The q-binomial theorem** — Σ (a;q)ₙzⁿ/(q;q)ₙ = (az;q)∞/(z;q)∞ for |q|, |z| < 1, with absolute convergence ([`tsum_qPochhammer_mul_pow_div_qPochhammer`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/QPochhammer/Binomial.html#TauCeti.tsum_qPochhammer_mul_pow_div_qPochhammer)).

### Notable definitions and infrastructure

- **Vector partitions**: triples of partitions, the first with distinct parts, signed by the length of the first and graded by the vector crank. Their product formula makes the crank tractable and feeds §4.4a ([`Nat.VectorPartition`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/VectorPartition.html#Nat.VectorPartition)).
- **Residue counts of partition statistics**: N(r,t,n) for any integer-valued statistic, with a division-free character filter at roots of unity for rank and crank. The equidistribution statements of §§4.4a–4.5 are phrased in these terms ([`Nat.Partition.residueCount`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/ResidueCount.html#Nat.Partition.residueCount)).
- **Formal-to-analytic transfer**: if holomorphic functions converge locally uniformly and a formal series eventually matches their Taylor coefficients, it is the Taylor series of the limit. This carries formal q-series identities to the disc ([`taylorSeries_eq_of_eventually_coeff_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Taylor/Basic.html#TendstoLocallyUniformlyOn.taylorSeries_eq_of_eventually_coeff_eq)).

### Roadmap coverage

- **Layer 1 is partial.** §§1.2–1.3 are done. §1.6 has the locally uniform limit of finite products, but the splitting P(a;q) = Pₙ(a;q)P(aqⁿ;q) is not established. A parametrised positive formal tail is in use, but the full product P̂(a;X) and its §1.4 laws are not established. Two-unit inversion (§1.5) is untouched.
- **Layer 2 is partial.** Bailey pairs (§2.6) are done, and §2.7 has only the finite transformation. §2.4 has the small-base analytic q-binomial theorem and a formal special case with base X, but not the large-base form, the Euler identities or the general formal adapter. §§2.1–2.3 and Ramanujan's ₁ψ₁ (§2.5) are untouched.
- **Layer 3 is partial.** Schur's identities (§3.2) and Rogers–Ramanujan (§3.3) are done. §3.1 lacks the rectangle polynomial and the unit-free identity G·Pₖ·Pₙ₋ₖ = Pₙ. In §3.5 a weighted partition series inverts the positive formal tail, but the complex realization Σ p(n)qⁿ = 1/(q;q)∞ is not established. The quintuple product (§3.4) is untouched.
- **Layer 4 is partial.** §§4.1–4.3 are done as formal statements. §4.4 is done in formal, multiplied form, but complex evaluations of the filter are not established. The dissections, offsets, decimation operators and every congruence (§§4.4a–4.9) are untouched.
- **Layer 5 is partial.** §5.3, Zwegers' error kernel, is done apart from the derivative bounds on β. §§5.1–5.2 and 5.4–5.7 are untouched.
- **Layers 6–11 are untouched.**

## The frontier

- **Rank and crank dissections (§4.4a)**: residue counts and the character filter are in place. What remains is to identify each component of R(ζ;q) and V(ζ;q) for ℓ = 5, 7, 11 with its theta product, including the theta addition identity needed for eleven. Equidistribution and the three Ramanujan congruences (§4.5) follow.
- **Analytic realizations of the partition series (§§3.5, 4.3–4.4)**: Σ p(n)qⁿ = 1/(q;q)∞ and complex evaluations of the rank, crank and character filter. The formal-to-analytic transfer used for Rogers–Ramanujan should apply directly.
- **The infinite Bailey lemma (§2.7)**: the finite transformation and locally uniform product limits exist. The absolutely convergent form and its one- and two-parameter limits remain.
- **Basic hypergeometric series and Ramanujan's ₁ψ₁ (§§2.1–2.5)**: Φ and Ψ with their exact convergence domains, the large-base and Euler forms of §2.4, and the bilateral summation, which needs §§2.2–2.3.
- **The Mordell integral and Zwegers' R (§§5.4–5.5)**: the kernel E and the tail β are done. What remains is the Gaussian bounds on β's derivatives, plus the odd theta normalization (§5.1) for the completed Lerch sum.
