<!--tauceti-status:v1 {"roadmap":"QSeriesPartitionsAndMockModularForms","to_sha":"51781f97055ac92adb859626970950eefba37125","ts":"2026-12-13T05:56:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the integer-index inverse-base identity of §1.5","state":"partial"},{"id":"Layer 2","remaining":"Φ, Ψ and convergence (2.1-2.3), large-base q-binomial and formal adapter (2.4), Ramanujan's 1ψ1 (2.5), infinite Bailey lemma and limits (2.7)","state":"partial"},{"id":"Layer 3","remaining":"rectangle polynomial (3.1), quintuple product (3.4), complex partition series (3.5), q-Lucas (3.6), Andrews-Gordon (3.7)","state":"partial"},{"id":"Layer 4","remaining":"rank/crank dissections (4.4a), equidistribution and 11 | p(11n+6) (4.5), integral eta modules (4.8a), prime-power congruences (4.9)","state":"partial"},{"id":"Layer 5","remaining":"odd theta, eta cocycle, Mordell integral, Zwegers R, completed mu (5.1-5.2, 5.4-5.7), Rogers-Ramanujan theta quotients (5.8)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"0cdf11c812d12bd48a099d5052c87b77c73d4cca5f1d9ed612fd71353c66b307","roadmap":"QSeriesPartitionsAndMockModularForms","to_sha":"51781f97055ac92adb859626970950eefba37125"}-->
# Status: QSeriesPartitionsAndMockModularForms

This file documents the status of the QSeriesPartitionsAndMockModularForms roadmap up until `51781f9` (2026-12-13T05:56:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Rogers–Ramanujan identities are complete in all three forms: counting, formal and analytic. Ramanujan's congruences modulo 5 and 7 are proved, and the formal half of Watson's decimation is in place. Layers 1–5 are partial, with Layer 1 nearly done. The congruence modulo 11, equidistribution, the prime-power congruences and everything modular from Layer 6 onward have not begun.

### Named results

- **The Rogers–Ramanujan counting theorem**: for every n ≥ 0, the partitions of n whose parts differ by at least two are as many as the partitions into parts ≡ ±1 mod 5. The [second identity](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/RogersRamanujan.html#Nat.Partition.card_isGapTwo_and_two_le_eq_card_mod_five_eq_two_or_three) pairs gap-two partitions with parts at least 2 against parts ≡ ±2 mod 5 ([`card_isGapTwo_eq_card_isPlusMinusOneMod5`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/RogersRamanujan.html#Nat.Partition.card_isGapTwo_eq_card_isPlusMinusOneMod5)).
- **The Rogers–Ramanujan identities for |q| < 1**: Σ q^(n²)/(q;q)ₙ = 1/∏(1−q^(5j+1))(1−q^(5j+4)) and its companion hold with absolute and locally uniform convergence. They are transferred from the formal identities ([`hasSum_rogersRamanujan`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/QPochhammer/RogersRamanujan.html#TauCeti.hasSum_rogersRamanujan)).
- **Ramanujan's congruences modulo 5 and 7**: 5 | p(5n+4) and 7 | p(7n+5). They follow from Jacobi's identity for the cube of Euler's product, not from rank or crank dissections ([`five_dvd_card_partition_five_mul_add_four`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/RamanujanCongruence.html#TauCeti.five_dvd_card_partition_five_mul_add_four), [`pentagonalSeries_pow_three`](https://taucetiproject.org/docs/TauCeti/RingTheory/QCalculus/Jacobi/Cube.html#TauCeti.pentagonalSeries_pow_three)).
- **Watson's alternating eta decimation**: for 1 < ℓ ≤ 23 prime to 6, alternately extracting from the eta quotient yields X·P(X^ℓ) or X·P(X) times the series of p(ℓ^r n + δ). ([`etaDecimation_two_mul_add_one_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/EtaDecimation.html#TauCeti.etaDecimation_two_mul_add_one_eq)).
- **The crank generating function**: C(z;X) = V(z;X) + (1−z)X, where V is the vector-partition product (X;X)∞/((zX;X)∞(z⁻¹X;X)∞). As a consequence, crank m and crank −m are equally frequent for every n ≠ 1 ([`crankGenFun_eq_vectorPartition_genFun_add`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/CrankGenFun.html#Nat.Partition.crankGenFun_eq_vectorPartition_genFun_add)).

### Notable definitions and infrastructure

- **Partition progressions**: the offset δ(M), the bounded inverse of 24 modulo M, and the series Σ p(Mn+δ(M))Xⁿ. Cartier extraction carries them from one modulus to the next, which phrases every congruence of §§4.6–4.9 as divisibility of one series ([`progressionGenFun`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/Progression.html#Nat.Partition.progressionGenFun)).
- **Residue counts and the character filter**: N(r,t,n) for any partition statistic, with a division-free root-of-unity filter for rank and crank. The equidistribution statements of §§4.4a–4.5 are phrased in these terms ([`residueCount`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/ResidueCount.html#Nat.Partition.residueCount)).
- **Formal-to-analytic transfer**: when holomorphic functions converge locally uniformly and a formal series eventually matches their Taylor coefficients, the formal series is the Taylor series of the limit ([`taylorSeries_eq_of_eventually_coeff_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Taylor/Basic.html#TendstoLocallyUniformlyOn.taylorSeries_eq_of_eventually_coeff_eq)).

### Roadmap coverage

- **Layer 1 is partial, with one gap left.** §§1.2–1.4 and 1.6 are done. This revises the earlier report: the index holds the full formal product [`formalQPochhammer`](https://taucetiproject.org/docs/TauCeti/RingTheory/QCalculus/FormalProduct.html#TauCeti.formalQPochhammer) with its §1.4 laws, and the [splitting](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/QPochhammer.html#TauCeti.tprod_one_sub_mul_pow_eq_qPochhammer_mul) (z;q)∞ = (z;q)_N(zq^N;q)∞. §1.5 has the [finite two-unit inversion](https://taucetiproject.org/docs/TauCeti/Algebra/Ring/QPochhammer/Basic.html#TauCeti.qPochhammer_inv) but not the integer-index form.
- **Layer 2 is partial.** Bailey pairs (§2.6) are done. §2.7 has only the finite transformation. §2.4 has the small-base q-binomial theorem and both [Euler expansions](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/QPochhammer.html#TauCeti.hasSum_inv_tprod_one_sub_mul_pow), but not the large-base form or the division-free formal adapter. §§2.1–2.3 and the ₁ψ₁ sum (§2.5) are untouched.
- **Layer 3 is partial.** §§3.2–3.3 are done. §3.1 has the signed-index Gaussian and its product formula but no rectangle polynomial. §3.5 inverts the formal tail but has no complex realization of Σ p(n)qⁿ. The quintuple product (§3.4), q-Lucas (§3.6) and Andrews–Gordon (§3.7) are untouched.
- **Layer 4 is partial.** §§4.1–4.4 are done in formal form, and §§4.6 and 4.8 are done. §4.7 is served by Cartier operators, but no separate U_t with its composition law and t = 0 value was found. §4.5 has the congruences for 5 and 7 only. §§4.4a, 4.8a and 4.9 are untouched.
- **Layer 5 is partial.** §5.3 is done apart from the derivative bounds on β. §§5.1–5.2 and 5.4–5.8 are untouched.
- **Layers 6–11 are untouched.**

## The frontier

- **The congruence modulo 11 and equidistribution (§§4.4a–4.5)**: what remains is the complete rank and crank dissections for ℓ = 5, 7, 11, including the theta addition identity needed for eleven. Equidistribution and 11 | p(11n+6) follow from them.
- **Prime-power congruences (§§4.8a–4.9)**: the decimation recurrence is done. The degree-five and degree-seven eta equations and their integral modules remain. Level 11 also needs Atkin's genus-one basis, which depends on ModularForms Layers 10A–10B.
- **Analytic partition series (§§3.5, 4.3–4.4)**: Σ p(n)qⁿ = 1/(q;q)∞, and complex evaluations of the rank, crank and character filter.
- **Layer 2's series calculus**: Φ and Ψ on their exact domains, the large-base q-binomial theorem, Ramanujan's ₁ψ₁, and the infinite Bailey lemma with its limits. The Bailey chain then opens the Andrews–Gordon identities (§3.7).
- **Theta normalizations and the completed Lerch sum (§§5.1–5.2, 5.4–5.7)**: the odd theta, the eta cocycle, the Mordell integral and Zwegers' R remain. The kernel E and its tail β are done.
