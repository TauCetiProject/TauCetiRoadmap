<!--tauceti-status:v1 {"roadmap":"SidonSetsAndLinearEquations","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Bose's sets (2.2), Singer's perfect difference sets and theorem (2.3), and the size of the largest Sidon set (2.4)","state":"partial"},{"id":"Layer 3","remaining":"the 2|G|/7 sum-free bound in finite abelian groups (3.3)","state":"partial"},{"id":"Layer 4","remaining":"Ruzsa's bound (4.1), the Behrend construction for convex equations (4.2), non-invariant equations (4.3)","state":"untouched"}],"readme_sha":"7703f5d4229c4efe6a0a313d18a53e21109d5619e587568b28ff1085562de08d","roadmap":"SidonSetsAndLinearEquations","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: SidonSetsAndLinearEquations

This file documents the status of the SidonSetsAndLinearEquations roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: Sidon sets, their difference and energy characterisations, the counting bound in finite abelian groups and the Erdős–Turán–Lindström bound are all proved. Layers 2 and 3 have each started with their first theorem, the Erdős–Turán construction and Erdős's sum-free theorem. Singer's theorem, the asymptotic size of the largest Sidon set, the `2|G|/7` bound and all of Layer 4 have not begun.

### Named results

- **The Erdős–Turán–Lindström bound** — a Sidon set inside `{1, …, N}` has fewer than `√N + N^(1/4) + 1` elements ([`Finset.IsSidon.card_lt_sqrt_add_rpow_add_one`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/Sidon/UpperBound.html#Finset.IsSidon.card_lt_sqrt_add_rpow_add_one)).
- **Erdős's theorem on sum-free subsets, with the Alon–Kleitman constant** — every nonempty set of `n` nonzero integers contains a sum-free subset `B` with `3|B| ≥ n + 1` ([`TauCeti.exists_isSumFree_card_add_one_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/SumFree/Erdos.html#TauCeti.exists_isSumFree_card_add_one_le)).
- **The Erdős–Turán Sidon sets** — for every prime `p`, the set `{2pk + (k² mod p) : 0 ≤ k < p}` is a Sidon set of `p` natural numbers below `2p²` ([`TauCeti.isSidon_erdosTuranSet`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/Sidon/ErdosTuran.html#TauCeti.isSidon_erdosTuranSet)).
- **The counting bound in a finite abelian group** — a Sidon set `A` in `G` satisfies `|A|(|A| − 1) ≤ |G| − 1`, which is sharp for Singer's sets ([`Finset.IsSidon.card_mul_card_sub_one_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/Sidon/Basic.html#Finset.IsSidon.card_mul_card_sub_one_le)).
- **The energy identity** — `A` is a Sidon set exactly when its additive energy is the minimum possible, `E(A, A) + |A| = 2|A|²` ([`Finset.isSidon_iff_addEnergy`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/Sidon/Basic.html#Finset.isSidon_iff_addEnergy)).

### Notable definitions and infrastructure

- **Sidon sets** ([`Finset.IsSidon`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/Sidon/Basic.html#Finset.IsSidon)) are defined in the strong form the roadmap fixes, which also forbids `a + a = b + b` with `a ≠ b`. They come with the [difference form](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/Sidon/Basic.html#Finset.isSidon_iff_sub), valid in every abelian group. The difference form is the input that Bose's and Singer's sets will need, and the [image lemma](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/Sidon/Basic.html#Finset.IsSidon.image) is the kind of transfer 2.4 needs to turn residue sets into sets of integers.
- **The middle third of `ℤ/p` is sum-free** for `p = 3j + 2` ([`TauCeti.isSumFree_image_natCast_Icc`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/SumFree/Erdos.html#TauCeti.isSumFree_image_natCast_Icc)). Erdős's theorem is built on this fact, and the same family of intervals is what 3.3 needs for `ℤ/p`.

### Roadmap coverage

Layer 1 (1.1–1.4) is done. Layer 2 is partial: 2.1 is done, although the roadmap's single `erdosTuranSet_spec` is stated as three lemmas (Sidon, cardinality and range). Bose's sets (2.2), Singer's perfect difference sets and Singer's theorem (2.3), and the explicit and asymptotic size of the largest Sidon set (2.4) are untouched. Layer 3 is partial: a sum-free predicate exists in Tau Ceti and Erdős's theorem (3.2) is proved, but the `2|G|/7` bound for finite abelian groups (3.3) is not. Layer 4 is untouched: Ruzsa's bound (4.1), the Behrend-type construction for convex equations (4.2) and the solution-free sets for non-invariant equations (4.3) are all open.

## The frontier

- **Sum-free sets in finite abelian groups (3.3)** — prove that every finite abelian group with at least two elements has a sum-free subset of at least `2|G|/7` elements. The middle-third lemma already covers `p ≡ 2 (mod 3)`. What remains is the interval for `p ≡ 1 (mod 3)`, the passage to a prime-order quotient, and the arithmetic `⌊(p + 1)/3⌋/p ≥ 2/7`.
- **Equations that are not invariant (4.3)** — a residue-class argument modulo `|s| + |c| + 1`. This is self-contained and the cheapest open item.
- **Ruzsa's bound (4.1)** — `|A|² ≤ C(2k, 2)(|a₁| + ⋯ + |a_k|) N` for sets with no solution in `2k` distinct elements, by Cauchy–Schwarz and a count of degenerate solutions.
- **Bose's and Singer's sets (2.2, 2.3)** — the finite-field constructions, with Singer's theorem giving a perfect difference set of `q + 1` residues modulo `q² + q + 1`. This is the heaviest open block and the gate for 2.4.
- **The size of the largest Sidon set (2.4)** — the `√N / 2` lower bound and the asymptotic `sidonNumber N ~ √N`. It waits on 2.3, and uses the Tau Ceti prime number theorem for primes in residue classes, in addition to the upper bound already proved.
