<!--tauceti-status:v1 {"roadmap":"PartitionFunctionAsymptotics","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8","ts":"2026-12-29T08:54:21Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the bounded-parts reading of the recurrence (DLMF 26.9.9, at most m parts via conjugation) is not stated separately","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"the asymptotic count of self-conjugate partitions (5.3), isEquivalent_card_selfConjugates; its generating function and minor-arc bounds are proved","state":"partial"}],"readme_sha":"09749efcff15d1962277c48bea6bb4c9eef717fce794bec455d1969f5581e30f","roadmap":"PartitionFunctionAsymptotics","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8"}-->
# Status: PartitionFunctionAsymptotics

This file documents the status of the PartitionFunctionAsymptotics roadmap up until `6eb5ff9` (2026-12-29T08:54:21Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The analytic summit has been reached. The Hardy–Ramanujan formula and the asymptotic count of partitions into distinct parts are both proved. The analytic generating function (Layer 3), the circle method (Layer 4) and the combinatorics of Layer 2 are complete. Two pieces are still open: the asymptotic count of self-conjugate partitions in Layer 5, and a separately stated bounded-parts case of the divisor-sum recurrence in Layer 1.

### Named results

- **The Hardy–Ramanujan formula**: the number of partitions of `n` satisfies `p(n) ∼ e^{π√(2n/3)}/(4√3 n)`. The corollaries `log p(n) ∼ π√(2n/3)` and `p(n + 1)/p(n) → 1` are proved with it; [`TauCeti.isEquivalent_card_partition`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/HardyRamanujan.html#TauCeti.isEquivalent_card_partition).
- **The asymptotic count of partitions into distinct parts**: `Q(n) ∼ e^{π√(n/3)}/(4 · 3^{1/4} n^{3/4})`. It comes from the generating function `P(q)/P(q²)` and its own minor-arc bound; [`TauCeti.isEquivalent_card_distincts`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/DistinctParts/Asymptotics.html#TauCeti.isEquivalent_card_distincts).
- **The modular transformation of the partition generating function**: `P(e^{−z}) = √(z/2π) exp(π²/(6z) − z/24) P(e^{−4π²/z})` for `Re z > 0`, with the principal root. It is derived from the relation `η(iz/2π) P(e^{−z}) = e^{−z/24}` with the Dedekind eta function; [`TauCeti.partitionGenFun_modular`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/ModularTransformation.html#TauCeti.partitionGenFun_modular).
- **The circle-method coefficient theorem**: let `F(z) = ∑ aₙ e^{−nz}` behave like `C z^β e^{A/z}` as `z → 0` in the saddle cone, and be smaller by a factor `e^{−c/t}` on the minor arcs. Then `aₙ` has an explicit asymptotic of the form `e^{2√(An)} n^{−β/2−3/4}` times a constant. This general theorem is applied to each count; [`TauCeti.isEquivalent_coeff_of_saddleCone`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/CircleMethod.html#TauCeti.isEquivalent_coeff_of_saddleCone).
- **Self-conjugate partitions and distinct odd parts**: the self-conjugate partitions of `n` are as numerous as the partitions of `n` into distinct odd parts (Stanley EC1, Proposition 1.8.4); [`Nat.Partition.card_selfConjugates_eq_card_oddDistincts`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/SelfConjugate/Basic.html#Nat.Partition.card_selfConjugates_eq_card_oddDistincts).

### Notable definitions and infrastructure

- **The partition generating function on the disc**: [`TauCeti.partitionGenFun`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/AnalyticGenFun.html#TauCeti.partitionGenFun) is holomorphic on the open unit disc, equals Euler's product and is the exponential of a Lambert series. These representations give the real-axis, near-zero and minor-arc bounds. They also let the distinct-parts and self-conjugate generating functions be written as quotients `P(q)/P(q²)` and `P(q)P(q⁴)/P(q²)²`.
- **The saddle cone**: [`TauCeti.saddleCone`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/GaussianMajorArc.html#TauCeti.saddleCone) is the cone `|Im z| ≤ Re z`, along which the major arcs approach `0`. Limits taken in it are the major-arc hypothesis of the circle method. The [Gaussian major-arc asymptotic](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/GaussianMajorArc.html#TauCeti.isEquivalent_integral_majorArc) is stated on it.
- **Frobenius coordinates in set form**: [`YoungDiagram.frobeniusSetsEquiv`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Frobenius/Sets.html#YoungDiagram.frobeniusSetsEquiv) identifies Young diagrams with pairs of finite sets of naturals of equal size. Its symmetric case drives the bijection between self-conjugate partitions and partitions into distinct odd parts.

### Roadmap coverage

- **Layer 2 is done**: the Durfee square, Frobenius coordinates in set form, self-conjugate partitions and their Durfee decomposition.
- **Layer 3 is done**: the analytic API (3.1), the elementary bounds (3.2), the eta relation and modular transformation (3.3), the [modular estimate](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/ModularTransformation.html#TauCeti.log_partitionGenFun_exp_neg_bounds) of `log P(e^{−t})` (3.4) and the minor-arc bound (3.5).
- **Layer 4 is done**: `saddleCone`, Cauchy's formula in exponential coordinates (4.1), the Gaussian major arc (4.2) and the coefficient theorem (4.3).
- **Layer 1 is done except the bounded-parts case**: the divisor-sum recurrence for restricted partitions, its all-parts, distinct-parts and formal forms, and the logarithmic derivative of the Euler product are proved. A search of the tree finds no separate statement of the bounded-parts reading (DLMF 26.9.9).
- **Layer 5 is partial**: 5.1 (Hardy–Ramanujan) and 5.2 (distinct parts) are done. For 5.3, the generating function `P(q)P(q⁴)/P(q²)²`, its comparison with the real axis and its [explicit minor-arc bound](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/SelfConjugate/GenFun.html#TauCeti.norm_selfConjugates_genFun_exp_neg_le_of_le_abs) are proved. The asymptotic count `sc(n) ∼ …` is not in the tree.

## The frontier

- **The asymptotic count of self-conjugate partitions** (5.3): `sc(n) ∼ e^{π√(n/6)}/(2 · 24^{1/4} n^{3/4})`. What remains is the major-arc input and the final step. Apply the modular transformation at `z`, `2z` and `4z` to write `S(e^{−z}) = e^{π²/(24z) − z/24} P(e^{−4π²/z}) P(e^{−π²/z}) / P(e^{−2π²/z})²`. Then apply the coefficient theorem with `A = π²/24`, `β = 0`, `C = 1`, using the explicit minor-arc bound already proved. Every prerequisite is in place, and the distinct-parts proof is a direct template.
- **The bounded-parts recurrence** (1.2): state DLMF 26.9.9 for partitions into at most `m` parts. This is the case `S = (· ≤ m)` of the restricted recurrence, [`Nat.Partition.mul_card_restricted_eq_sum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/DivisorSum.html#Nat.Partition.mul_card_restricted_eq_sum), transported through conjugation.
