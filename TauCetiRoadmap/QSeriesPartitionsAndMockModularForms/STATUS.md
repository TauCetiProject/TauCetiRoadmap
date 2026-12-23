<!--tauceti-status:v1 {"roadmap":"QSeriesPartitionsAndMockModularForms","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239","ts":"2026-12-21T15:16:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the integer-index inverse-base identity of §1.5","state":"partial"},{"id":"Layer 2","remaining":"Φ, Ψ and convergence (2.1-2.3), large-base q-binomial and formal adapter (2.4), Ramanujan's 1ψ1 (2.5), infinite Bailey lemma and limits (2.7)","state":"partial"},{"id":"Layer 3","remaining":"rectangle polynomial (3.1), quintuple product (3.4), q-Lucas congruence mod Φ_m and ring-valued evaluation (3.6), Andrews-Gordon (3.7)","state":"partial"},{"id":"Layer 4","remaining":"complex rank/crank evaluations (4.3-4.4), dissections (4.4a), 11 | p(11n+6) and equidistribution (4.5), eta modules (4.8a), prime powers (4.9)","state":"partial"},{"id":"Layer 5","remaining":"odd theta, eta cocycle, Mordell integral, Zwegers R, completed mu (5.1-5.2, 5.4-5.7), Rogers-Ramanujan theta quotients (5.8)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"a53a9c4c163d5b1c4df79f9a8097e550c42052d51fa94820543a57f1674785af","roadmap":"QSeriesPartitionsAndMockModularForms","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239"}-->
# Status: QSeriesPartitionsAndMockModularForms

This file documents the status of the QSeriesPartitionsAndMockModularForms roadmap up until `08f33bc` (2026-12-21T15:16:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Rogers–Ramanujan identities are complete in counting, formal and analytic form. Ramanujan's congruences modulo 5 and 7 are proved, and so are the formal half of Watson's decimation and the q-Lucas theorem over fields. Layers 1–5 are partial, with Layers 1 and 3 furthest along. The congruence modulo 11, equidistribution, the prime-power congruences and all the modular material from Layer 6 onward have not begun.

### Named results

- **The Rogers–Ramanujan identities**: for every n ≥ 0, the partitions of n into parts that differ by at least two are as many as the partitions into parts ≡ ±1 mod 5. The companion identity holds as well, and both hold as identities for complex |q| < 1 with absolute and locally uniform convergence ([`card_isGapTwo_eq_card_isPlusMinusOneMod5`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/RogersRamanujan.html#Nat.Partition.card_isGapTwo_eq_card_isPlusMinusOneMod5), [`hasSum_rogersRamanujan`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/QPochhammer/RogersRamanujan.html#TauCeti.hasSum_rogersRamanujan)).
- **Ramanujan's congruences modulo 5 and 7**: 5 | p(5n+4) and 7 | p(7n+5). They follow from Jacobi's identity for the cube of Euler's product, not from rank or crank dissections ([`five_dvd_card_partition_five_mul_add_four`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/RamanujanCongruence.html#TauCeti.five_dvd_card_partition_five_mul_add_four)).
- **Watson's alternating eta decimation**: for 1 < ℓ ≤ 23 prime to 6, extracting alternately from the eta quotient gives X·P(X^ℓ) or X·P(X) times the series of p(ℓ^r n + δ) ([`etaDecimation_two_mul_add_one_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/EtaDecimation.html#TauCeti.etaDecimation_two_mul_add_one_eq)).
- **The crank generating function**: C(z;X) = V(z;X) + (1−z)X, with V the vector-partition product. Consequently crank m and crank −m are equally frequent for every n ≠ 1 ([`crankGenFun_eq_vectorPartition_genFun_add`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/CrankGenFun.html#Nat.Partition.crankGenFun_eq_vectorPartition_genFun_add)).
- **The q-Lucas theorem for an integer upper index**: at a primitive m-th root of unity in a field, the Gaussian coefficient at (mn₁+n₀, mk₁+k₀) is Ring.choose n₁ k₁ times the coefficient at the digits (n₀, k₀) ([`signedGaussianBinomial_mul_add_mul_add`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantumInteger/Laurent/Gaussian.html#TauCeti.signedGaussianBinomial_mul_add_mul_add)).

### Notable definitions and infrastructure

- **The formal infinite q-Pochhammer product**: (a;X)∞ and its unit positive tail in R⟦X⟧ over any commutative ring. They are obtained by specializing the integral infinite product, and they carry the Rogers–Ramanujan, crank and partition-series identities ([`formalQPochhammer`](https://taucetiproject.org/docs/TauCeti/RingTheory/QCalculus/FormalProduct.html#TauCeti.formalQPochhammer)).
- **Partition progressions**: the offset δ(M) and the series Σ p(Mn+δ(M))Xⁿ, carried between moduli by Cartier extraction. They turn every congruence of §§4.6–4.9 into divisibility of a single series ([`progressionGenFun`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/Progression.html#Nat.Partition.progressionGenFun)).
- **Formal-to-analytic transfer**: a formal series whose coefficients are eventually the Taylor coefficients of a locally uniformly convergent sequence is the Taylor series of the limit ([`taylorSeries_eq_of_eventually_coeff_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Taylor/Basic.html#TendstoLocallyUniformlyOn.taylorSeries_eq_of_eventually_coeff_eq)).

### Roadmap coverage

- **Layer 1 is partial, with one gap.** §§1.2–1.4 and 1.6 are done. §1.5 has the [finite two-unit inversion](https://taucetiproject.org/docs/TauCeti/Algebra/Ring/QPochhammer/Basic.html#TauCeti.qPochhammer_inv) but not its integer-index form.
- **Layer 2 is partial.** Bailey pairs (§2.6) are done. §2.7 has only the finite transformation. §2.4 has the small-base q-binomial theorem and Euler's expansions, but not the large-base form or the general formal adapter. §§2.1–2.3 and the ₁ψ₁ sum (§2.5) are untouched.
- **Layer 3 is partial.** §§3.2–3.3 are done. This report revises the last one on §3.5, which is also done: the index holds the complex realization [Σ p(n)qⁿ = ∏(1−qᵏ)⁻¹](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/AnalyticGenFun.html#TauCeti.hasProd_partitionGenFun) on the unit disc. §3.1 lacks the rectangle polynomial. §3.6 has the integer-index Gaussian with its product formula and Ring.choose value, and q-Lucas over fields, but lacks the congruence modulo Φₘ. The quintuple product (§3.4) and Andrews–Gordon (§3.7) are untouched.
- **Layer 4 is partial.** §§4.1–4.4 are done in formal form, without complex evaluations, and §§4.6 and 4.8 are done. §4.5 has the congruences for 5 and 7 only. §§4.4a, 4.8a and 4.9 are untouched.
- **Layer 5 is partial.** §5.3 is done apart from derivative bounds on β. §§5.1–5.2 and 5.4–5.8 are untouched.
- **Layers 6–11 are untouched.**

## The frontier

- **Finishing q-Lucas (§3.6)**: what remains is to descend the field statement to the congruence modulo Φₘ(Q) in ℤ[Q,Q⁻¹], and from there to evaluation at a root of Φₘ in any commutative ring.
- **The congruence modulo 11 and equidistribution (§§4.4a–4.5)**: what remains is the complete rank and crank dissections for ℓ = 5, 7, 11, including the theta addition identity that eleven needs.
- **Prime-power congruences (§§4.8a–4.9)**: the decimation recurrence is done. The degree-five and degree-seven eta equations and their integral modules remain. Level 11 also needs Atkin's genus-one basis, which waits on ModularForms Layers 10A–10B.
- **Layer 2's series calculus**: Φ and Ψ on their exact domains, the large-base q-binomial theorem, Ramanujan's ₁ψ₁, and the infinite Bailey lemma with its limits. The Bailey chain then leads to Andrews–Gordon (§3.7).
- **Theta normalizations and the completed Lerch sum (§§5.1–5.2, 5.4–5.7)**: the odd theta, the Mordell integral and Zwegers' R remain. For §5.2, the eta multiplier and the character law for its square exist upstream, but the metaplectic cocycle of the multiplier itself remains.
