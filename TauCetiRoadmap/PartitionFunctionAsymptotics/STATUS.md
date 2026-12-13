<!--tauceti-status:v1 {"roadmap":"PartitionFunctionAsymptotics","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the logarithmic derivative of the Euler product (1.3); the bounded-parts case of the recurrence is not stated separately","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"09749efcff15d1962277c48bea6bb4c9eef717fce794bec455d1969f5581e30f","roadmap":"PartitionFunctionAsymptotics","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: PartitionFunctionAsymptotics

This file documents the status of the PartitionFunctionAsymptotics roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The divisor-sum recurrences of Layer 1 are proved in full generality, with their formal power-series form. Layer 1 still needs the logarithmic derivative of the Euler product. Layers 2 to 5 have not begun: Durfee squares and self-conjugate partitions, the analytic generating function, the circle method and the Hardy–Ramanujan asymptotics.

### Named results

- **The divisor-sum recurrence for restricted partitions** — for every predicate `S` on the parts, `n p_S(n) = ∑_{k=1}^{n} σ_S(k) p_S(n − k)`, where `σ_S(k)` is the sum of the divisors of `k` in `S` (DLMF 26.10.11); [`Nat.Partition.mul_card_restricted_eq_sum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/DivisorSum.html#Nat.Partition.mul_card_restricted_eq_sum).
- **The divisor-sum recurrence for the partition numbers** — `n p(n) = ∑_{k=1}^{n} σ(k) p(n − k)` (DLMF 27.14.7), the case where every part is allowed; [`Nat.Partition.mul_card_eq_sum_sigma`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/DivisorSum.html#Nat.Partition.mul_card_eq_sum_sigma).
- **The recurrence for partitions into distinct parts** — `n Q(n) = ∑_{k=1}^{n} σ_odd(k) Q(n − k)`, with `σ_odd(k)` the sum of the odd divisors of `k` (DLMF 26.10.6); [`Nat.Partition.mul_card_distincts_eq_sum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/DivisorSum.html#Nat.Partition.mul_card_distincts_eq_sum).
- **The formal divisor-sum identity** — over every commutative semiring the series `Π_S = ∑ p_S(n) Xⁿ` satisfies `X Π_S′ = Π_S · ∑ σ_S(k) Xᵏ`; [`Nat.Partition.X_mul_derivative_powerSeriesMk_card_restricted`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/DivisorSum.html#Nat.Partition.X_mul_derivative_powerSeriesMk_card_restricted).

### Notable definitions and infrastructure

- **Removing copies of a part** — an equivalence between the partitions of `n` that contain at least `j` copies of `a` and the partitions of `n − ja`. It underlies the combinatorial proof of the recurrences, and it gives the count [`Nat.Partition.card_restricted_le_count`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/Basic.html#Nat.Partition.card_restricted_le_count) and the total multiplicity [`Nat.Partition.sum_count_parts_restricted`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/Basic.html#Nat.Partition.sum_count_parts_restricted); [`Nat.Partition.partitionWithReplicatePartEquiv`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/Basic.html#Nat.Partition.partitionWithReplicatePartEquiv).

### Roadmap coverage

Layer 1 is partial. The multiplicity counts of 1.1 are done. In 1.2, the restricted recurrence, its all-parts and distinct-parts cases, and the formal form are done. The bounded-parts reading (DLMF 26.9.9, partitions into at most `m` parts via conjugation) is not stated separately. The logarithmic derivative of the Euler product (1.3) has not landed. Layers 2, 3, 4 and 5 are untouched. Nothing yet defines the Durfee size, the Frobenius sets, the self-conjugate partitions, `partitionGenFun` or `saddleCone`.

## The frontier

- **The logarithmic derivative of the Euler product** (1.3) — `X E′ = −E · ∑ σ(k) Xᵏ` for `E = ∏ (1 − Xᵏ)`. It follows from the formal identity already proved, with `S` taken to be everything, once `Π · E = 1` is available from QSeriesPartitionsAndMockModularForms 3.5.
- **The circle method** (Layer 4) — `saddleCone`, the Gaussian major-arc asymptotic and the coefficient theorem for generating functions of modular type. This layer depends only on Mathlib and can proceed in parallel with everything else.
- **The analytic generating function** (Layer 3) — define `partitionGenFun`, prove its basic API and the bound `p(n) ≤ e^{π√(2n/3)}`, then use Mathlib's eta inversion law to prove the modular transformation, the estimate of `log P(e^{−t})` and the minor-arc bound. It rests on the analytic realization in QSeriesPartitionsAndMockModularForms 3.5.
- **Durfee squares and self-conjugate partitions** (Layer 2) — `durfeeSize`, the set-form Frobenius coordinates with their surjectivity, the count of self-conjugate partitions by distinct odd parts, and the Durfee decomposition. It consumes the Frobenius-coordinate facts of SymmetricFunctions §2.3.
- **The Hardy–Ramanujan formula and its relatives** (Layer 5) — `p(n) ∼ exp(π√(2n/3))/(4n√3)` and the analogues for distinct parts and self-conjugate partitions. They need Layers 3 and 4, and the self-conjugate case also needs Layer 2.
