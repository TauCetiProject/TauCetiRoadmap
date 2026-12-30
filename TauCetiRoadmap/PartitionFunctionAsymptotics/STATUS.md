<!--tauceti-status:v1 {"roadmap":"PartitionFunctionAsymptotics","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the bounded-parts reading of the recurrence (DLMF 26.9.9, at most m parts via conjugation) is not stated separately","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the eta relation and modular transformation (3.3) and the modular estimate of log P(e^{-t}) (3.4)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"09749efcff15d1962277c48bea6bb4c9eef717fce794bec455d1969f5581e30f","roadmap":"PartitionFunctionAsymptotics","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: PartitionFunctionAsymptotics

This file documents the status of the PartitionFunctionAsymptotics roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The two combinatorial layers are essentially finished. Layer 2 is complete, and Layer 1 lacks only a separately stated bounded-parts case. The analytic generating function of Layer 3 has its API, its elementary bounds and its minor-arc bound, but not yet the eta relation or the modular transformation. The circle method and the Hardy–Ramanujan asymptotics have not begun.

### Named results

- **The saddle-point bound for the partition numbers**: `p(n) ≤ exp(π√(2n/3))` for every `n`. It follows from `P(e^{−t}) ≤ exp(π²/(6t))` by keeping one term of the series and choosing `t`; [`TauCeti.card_partition_le_exp`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/AnalyticGenFun.html#TauCeti.card_partition_le_exp).
- **The minor-arc bound**: `‖P(e^{−(t+iθ)})‖ ≤ P(e^{−t}) · exp(1 − 1/(11t))` on the minor arcs `t ≤ |θ| ≤ π`. This is the estimate off the major arc that the circle method will consume. It comes from a general [comparison of `‖P(q)‖` with `P(‖q‖)`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/MinorArc.html#TauCeti.norm_partitionGenFun_le_mul_exp); [`TauCeti.norm_partitionGenFun_exp_neg_le_of_le_abs`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/MinorArc.html#TauCeti.norm_partitionGenFun_exp_neg_le_of_le_abs).
- **Self-conjugate partitions and distinct odd parts**: the self-conjugate partitions of `n` are as numerous as the partitions of `n` into distinct odd parts (Stanley EC1, Proposition 1.8.4), with generating function `∏_{i ≥ 0} (1 + X^{2i+1})`; [`Nat.Partition.card_selfConjugates_eq_card_oddDistincts`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/SelfConjugate/Basic.html#Nat.Partition.card_selfConjugates_eq_card_oddDistincts).
- **The Durfee decomposition of self-conjugate partitions**: those with Durfee square of side `k` correspond to the partitions of `(n − k²)/2` into parts at most `k` (Stanley EC1, Exercise 1.76); [`Nat.Partition.card_selfConjugates_durfeeSize`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/SelfConjugate/Durfee.html#Nat.Partition.card_selfConjugates_durfeeSize).
- **The divisor-sum recurrence for restricted partitions**: `n p_S(n) = ∑_{k=1}^{n} σ_S(k) p_S(n − k)` for every set `S` of allowed parts (DLMF 26.10.11). The all-parts and distinct-parts cases and the formal form are proved too, as is the logarithmic derivative `X E′ = −E · ∑ σ(k) Xᵏ` of the [Euler product](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/EulerProductLogDeriv.html#PowerSeries.X_mul_derivative_pentagonalSeries); [`Nat.Partition.mul_card_restricted_eq_sum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/DivisorSum.html#Nat.Partition.mul_card_restricted_eq_sum).

### Notable definitions and infrastructure

- **The partition generating function on the disc**: [`TauCeti.partitionGenFun`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/AnalyticGenFun.html#TauCeti.partitionGenFun) is holomorphic on the open unit disc and equals Euler's product `∏ (1 − qᵏ)⁻¹`. Writing it as the [exponential of a Lambert series](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/AnalyticGenFun.html#TauCeti.partitionGenFun_eq_exp_tsum), `exp ∑ qᵏ/(k(1 − qᵏ))`, gives the real-axis, near-zero and minor-arc bounds.
- **Frobenius coordinates in set form**: [`YoungDiagram.frobeniusSetsEquiv`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Frobenius/Sets.html#YoungDiagram.frobeniusSetsEquiv) identifies Young diagrams with pairs of finite sets of naturals of equal size, through their arms and legs. Under it a diagram has `∑ A + ∑ B + #A` cells and transposition swaps the pair. Its symmetric case, [`YoungDiagram.ofArms`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/OfArms.html#YoungDiagram.ofArms), drives the bijection with distinct odd parts.
- **The Durfee square and its dissection**: [`YoungDiagram.durfeeDissection`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Durfee.html#YoungDiagram.durfeeDissection) cuts a diagram into its square, the part to its right and the part below it. Alongside it are Stanley's row-count form of the Durfee size and the bound [`durfeeSize² ≤ |μ|`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Durfee.html#YoungDiagram.durfeeSize_sq_le_card).

### Roadmap coverage

Layer 2 is done: the Durfee square (2.1), Frobenius coordinates in set form with their bridge, surjectivity and equivalence (2.2), self-conjugate partitions (2.3) and the Durfee decomposition (2.4) are all proved. Layer 1 is done except for the bounded-parts reading of the recurrence (DLMF 26.9.9), which a search of the tree does not find stated separately. Layer 3 is partial. The basic analytic API (3.1), the elementary bounds (3.2) and the minor-arc bound (3.5) are proved. The eta relation and the modular transformation (3.3) and the modular estimate of `log P(e^{−t})` (3.4) are not. Layers 4 and 5 are untouched: the tree has no `saddleCone`, no Gaussian major-arc integral, no coefficient theorem and no asymptotic count for `p(n)`, distinct partitions or self-conjugate partitions.

## The frontier

- **The eta relation and the modular transformation** (3.3): `η(iz/2π) · P(e^{−z}) = e^{−z/24}` and `P(e^{−z}) = √(z/2π) · exp(π²/(6z) − z/24) · P(e^{−4π²/z})` for `Re z > 0`. The README routes this through Mathlib's `ModularForm.eta` and its inversion law. Everything it needs from Layer 3.1 is now in place.
- **The modular estimate of `log P(e^{−t})`** (3.4): take logarithms in 3.3 at real `t` and bound the remainder `log P(e^{−4π²/t})` with 3.1. It is blocked only on 3.3.
- **The circle method** (Layer 4): `saddleCone`, the coefficient integral in exponential coordinates, the Gaussian major arc and the coefficient theorem. It depends only on Mathlib and can proceed in parallel.
- **The Hardy–Ramanujan formula and its relatives** (Layer 5): `p(n) ∼ exp(π√(2n/3))/(4n√3)` needs 3.3 and Layer 4, and its minor-arc input is already proved. The distinct-parts and self-conjugate cases also need their own minor-arc comparisons, for `P(q)/P(q²)` and the analogous quotient.
- **The bounded-parts recurrence** (1.2): state DLMF 26.9.9 for partitions into at most `m` parts. This is the case `S = (· ≤ m)` of the restricted recurrence, transported through conjugation.
