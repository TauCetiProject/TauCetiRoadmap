<!--tauceti-status:v1 {"roadmap":"QSeriesPartitionsAndMockModularForms","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2","ts":"2026-12-27T11:34:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Φ, Ψ and convergence (2.1-2.3), formal q-binomial adapter (2.4), the 1ψ1 summation itself (2.5), infinite Bailey lemma and limits (2.7)","state":"partial"},{"id":"Layer 3","remaining":"rectangle polynomial (3.1), quintuple product (3.4), q-Lucas congruence mod Φ_m and ring-valued evaluation (3.6), Andrews-Gordon (3.7)","state":"partial"},{"id":"Layer 4","remaining":"complex evaluations (4.3-4.4), full dissections (4.4a), rank equidistribution and ℓ=11 (4.5), eta modules (4.8a), prime powers (4.9)","state":"partial"},{"id":"Layer 5","remaining":"odd theta, eta cocycle, Mordell integral, Zwegers R, completed mu (5.1-5.2, 5.4-5.7), Rogers-Ramanujan theta quotients (5.8)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"8.1-8.4 and 8.5-8.7; in 8.4a everything beyond the holomorphic Jordan-block expansion and boundary criteria","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"a53a9c4c163d5b1c4df79f9a8097e550c42052d51fa94820543a57f1674785af","roadmap":"QSeriesPartitionsAndMockModularForms","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2"}-->
# Status: QSeriesPartitionsAndMockModularForms

This file documents the status of the QSeriesPartitionsAndMockModularForms roadmap up until `28c6021` (2026-12-27T11:34:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done. The Rogers–Ramanujan identities are complete in every form, and Ramanujan's congruences modulo 5 and 7 are proved, now with crank equidistribution behind them. Layers 2–5 are partial. Layer 8 has a first holomorphic fragment. Layers 6, 7 and 9–11 have not begun, and neither have the congruence modulo 11 and the prime-power congruences.

### Named results

- **The Rogers–Ramanujan identities** — for every n ≥ 0, the partitions of n whose parts differ by at least two are as many as the partitions into parts ≡ ±1 mod 5. The companion identity holds too, and both hold analytically for |q| < 1 ([`card_isGapTwo_eq_card_isPlusMinusOneMod5`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/RogersRamanujan.html#Nat.Partition.card_isGapTwo_eq_card_isPlusMinusOneMod5), [`hasSum_rogersRamanujan`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/QPochhammer/RogersRamanujan.html#TauCeti.hasSum_rogersRamanujan)).
- **Crank equidistribution modulo 5 and 7** — the crank residue classes modulo 5 on the partitions of 5n+4 all have the same size, and likewise modulo 7 on the partitions of 7n+5. This explains 5 | p(5n+4) and 7 | p(7n+5) ([`residueCount_crank_five_mul_add_four_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/Crank/Equidistribution.html#Nat.Partition.residueCount_crank_five_mul_add_four_eq), [`five_dvd_card_partition_five_mul_add_four`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/RamanujanCongruence.html#TauCeti.five_dvd_card_partition_five_mul_add_four)).
- **The crank generating function** — C(z;X) = V(z;X) + (1−z)X, with V the vector-partition product. Hence crank m and −m are equally frequent for n ≠ 1 ([`crankGenFun_eq_vectorPartition_genFun_add`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/Crank/GenFun.html#Nat.Partition.crankGenFun_eq_vectorPartition_genFun_add)).
- **The q-binomial theorem in both bases** — Σ(a;q)ₙzⁿ/(q;q)ₙ sums to its product for |q|, |z| < 1, and to (z/q;q⁻¹)∞/(az/q;q⁻¹)∞ for |q| > 1 and |az/q| < 1 ([`hasSum_qPochhammer_mul_pow_div_qPochhammer_of_one_lt_norm`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/QPochhammer/Binomial.html#TauCeti.hasSum_qPochhammer_mul_pow_div_qPochhammer_of_one_lt_norm)).
- **The q-Lucas theorem for an integer upper index** — at a primitive m-th root of unity in a field, the Gaussian coefficient at (mn₁+n₀, mk₁+k₀) is Ring.choose n₁ k₁ times the coefficient at the digits (n₀, k₀) ([`signedGaussianBinomial_mul_add_mul_add`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantumInteger/Laurent/Gaussian.html#TauCeti.signedGaussianBinomial_mul_add_mul_add)).

### Notable definitions and infrastructure

- **The formal infinite q-Pochhammer product**: (a;X)∞ and its unit positive tail in R⟦X⟧ over any commutative ring. They carry the Rogers–Ramanujan and crank identities ([`formalQPochhammer`](https://taucetiproject.org/docs/TauCeti/RingTheory/QCalculus/FormalProduct.html#TauCeti.formalQPochhammer)).
- **The bilateral ₁ψ₁ term**: Ramanujan's series term with a polynomial-ratio negative tail, so b = 0 and b = q^N need no division by b. It converges absolutely on the annulus, as the ₁ψ₁ sum will need ([`ramanujanOnePsiOneTerm`](https://taucetiproject.org/docs/TauCeti/Algebra/Ring/QPochhammer/Ramanujan.html#TauCeti.ramanujanOnePsiOneTerm)).
- **Partition progressions**: the offset δ(M) and the series Σ p(Mn+δ(M))Xⁿ, carried between moduli by Cartier extraction. They turn each prime-power congruence into divisibility of one series ([`progressionGenFun`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/Progression.html#Nat.Partition.progressionGenFun)).

### Roadmap coverage

- **Layer 1 is done.** §1.5's [integer-index inverse-base identity](https://taucetiproject.org/docs/TauCeti/Algebra/Ring/QPochhammer/Basic.html#TauCeti.qPochhammerInt_inv) closed the last gap, with its form for regular quotients.
- **Layer 2 is partial.** Bailey pairs (§2.6) are done. §2.4 has both analytic bases and Euler's expansions but lacks the general formal adapter. §2.5 has the term, its convergence and the b = q^N specializations, but not the summation. §2.7 has only the finite transformation. §§2.1–2.3, the general Φ and Ψ, are untouched.
- **Layer 3 is partial.** §§3.2–3.3 and 3.5 are done. §3.6 has q-Lucas over fields but not the congruence modulo Φₘ. The rectangle polynomial (§3.1), the quintuple product (§3.4) and Andrews–Gordon (§3.7) are untouched.
- **Layer 4 is partial.** §§4.1–4.4, 4.6 and 4.8 are done, though §§4.3–4.4 have no complex evaluations. §4.5 has crank equidistribution and the congruences for 5 and 7, but no rank equidistribution and nothing for 11. §4.4a has only the vanishing vector-crank components (5, 4) and (7, 5). §§4.8a and 4.9 are untouched.
- **Layer 5 is partial.** §5.3 is done apart from derivative bounds on β. The other sections are untouched.
- **Layer 8 is barely partial.** §8.4a has logarithmic expansions under unipotent monodromy and the [boundedness criterion for a logarithmic cusp block](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/VectorValued/LogarithmicCuspBoundary/Basic.html#TauCeti.UpperHalfPlane.boundedAtFilter_logarithmicCuspBlock_iff); the rest is untouched.
- **Layers 6, 7 and 9–11 are untouched.**

## The frontier

- **Ramanujan's ₁ψ₁ (§2.5)**: the term, its convergence and the b = q^(N+1) values are in place. What remains is the product formula on the annulus, by analytic continuation in b from the points q^N.
- **The complete dissections and eleven (§§4.4a–4.5)**: what remains is the full rank and vector-crank dissections for ℓ = 5, 7, 11, not only their zero components. Rank equidistribution and 11 | p(11n+6) follow, with the theta addition identity for eleven.
- **Finishing q-Lucas (§3.6)**: what remains is the congruence modulo Φₘ(Q) in ℤ[Q,Q⁻¹] and evaluation at a root of Φₘ in any commutative ring.
- **Layer 2's series calculus**: what remains is Φ and Ψ on their exact domains with base inversion (§§2.1–2.3), the formal q-binomial adapter, and the infinite Bailey lemma with its limits. The Bailey chain then leads to Andrews–Gordon (§3.7).
- **Prime-power congruences (§§4.8a–4.9)**: the decimation recurrence is done. The degree-five and degree-seven eta equations, their integral modules, and Atkin's genus-one basis at level 11 remain.
