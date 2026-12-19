# Roadmap: Ordered blocks of integer radicals

**Summary.** How many consecutive radicals determine a positive integer?
The radical of a positive integer is the product of its distinct prime
divisors. For two starts `0 < x < y`, the sequences of radicals first
differ at an index at most `y − x`, counting from zero. A complete finite
set of pairs agreeing in the first three positions therefore determines
the least length that distinguishes all positive starts.

The abc conjecture asserts that for each `ε > 0` there is a constant
`C` such that `c ≤ C · R(abc)^(1 + ε)` for positive coprime summands
`a + b = c`, where `R` denotes the radical. A multiplier `K` at exponent
`3/2` bounds the larger start in every three-position collision by `K²`.
Thus the abc conjecture implies the existence of a least distinguishing
length.

Mathlib supplies prime factors, radicals and least witnesses. Tau Ceti
supplies logarithmic estimates for prime divisors and the positive
integer formulation of the abc conjecture.

Layer 1 relates ordered blocks to their prime supports.
Layer 2 bounds the first disagreement and characterizes the least length.
Layer 3 describes the finite sets of collisions below a cutoff.
Layer 4 derives a cutoff from an abc multiplier.

## Conventions

Starts, lengths, cutoffs and indices are natural numbers. Write `R(n)`
for the radical of `n`. Starts are positive in all separation statements.
Indexing begins at zero, so a block of length zero is the empty function.
Count each pair once by requiring `x < y`. All logarithms are natural.

[Suggested.lean](Suggested.lean) gives suggested statements in
`TauCetiRoadmap.RadicalPairs`. The proved lemmas and examples are sanity
checks for the definitions. The specification is given below.

## Layer 1: Ordered blocks and common primes

### 1.1 Evaluation and equality

Define `block` by `B_k(n)(i) = R(n + i)` for `i : Fin k`.
Prove that the product of the elements of `(n + i.val).primeFactors`
equals `UniqueFactorizationMonoid.radical (n + i.val)`. For positive
starts, prove that `B_k(x) = B_k(y)` if and only if, for every `i < k`
and every prime `p`, one has `p ∣ x + i ⇔ p ∣ y + i`. This extends
the two-position condition of [H, §1] to arbitrary lengths.

Show that equality at length `k` implies equality at every shorter
length. Equality at length `k + 1` amounts to equality at length `k`
and equality at index `k`, as checked by `block_succ_eq_iff`.

*Needs:* Mathlib natural prime factors, radicals and function extensionality.

*Check:* Both `2 · 3` and `3 · 4` have radical `6`. Their ordered blocks
are `B₂(2) = (2, 3)` and `B₂(3) = (3, 2)`.

### 1.2 Common support bound

Let `0 < x < y` and `B_k(x) = B_k(y)`. Define `S = blockSupport k x`
as the union of the prime supports of `x + i` over `i < k`.
Every prime in an entry divides the corresponding entry of the other
block, hence their difference `y − x`. This is the common-prime
argument of [ST, proof of Theorem 9.1] applied at each index.
The lemma `dvd_gap_of_block_eq` checks this step.

Prove `blockSupport_of_eq` and `blockSupport_log_bounds` in the forms

    S = blockSupport k y
    S ⊆ (y − x).primeFactors
    (∏ p ∈ S, p) ∣ y − x
    |S| log 2 ≤ ∑ p ∈ S, log p ≤ log(y − x).

Each prime occurs once. The outer bound follows directly from
`Nat.card_primeFactors_mul_log_two_le` and the inclusion above.
For the full chain, use `log 2 ≤ log p` termwise and restrict
`Nat.sum_primeFactors_log_le` to `S` by nonnegativity.

*Needs:* §1.1, Tau Ceti prime divisor bounds.

## Layer 2: First disagreement and least length

### 2.1 A bounded first disagreement

For `0 < x < y` let `f(x,y)` be the least natural `i` with
`R(x + i) ≠ R(y + i)`. Set `firstDisagreement` to zero outside
this domain. Prove existence and the following statements on the domain.

    f(x,y) ≤ y − x
    B_k(x) = B_k(y) ⇔ k ≤ f(x,y)
    y − x < k ⇒ B_k(x) ≠ B_k(y).

These are `firstDisagreement_le_gap`, `block_eq_iff_le_firstDisagreement`
and `block_ne_of_gap_lt`.

For a direct proof, put `d = y − x` and `i = d − ((x − 1) mod d)`.
Then `1 ≤ i ≤ d` and `x + i > 1` is congruent to `1` modulo `d`.
A prime divisor of `x + i` cannot divide `y + i`, since it would
then divide `d` and hence `1`. This argument includes `d = 1`.
Minimality gives agreement at every index below `f(x,y)` and failure
at that index. This proves the equivalence and the final implication.

*Needs:* §1.1, Mathlib prime divisors of naturals, Euclidean division and least witnesses.

*Check:* `f(2,8) = 2`. The first two radicals agree, and the next
radicals are `2` and `10`.

### 2.2 The exact reduction

A length `k` distinguishes all starts if `Set.InjOn (block k) (Set.Ioi 0)`.
By §2.1 this is equivalent to `f(x,y) < k` for every `0 < x < y`.
The quantifier on `k` precedes the quantifiers on the starts
[Su, Conjecture 1].

Let `T` be a finite set of pairs of naturals satisfying

    (x,y) ∈ T ⇔ 0 < x < y ∧ B₃(x) = B₃(y).

Define the natural number `leastLength T` by

    L(T) = max(3, sup {f(x,y) + 1 | (x,y) ∈ T}).

Use `Finset.sup` with empty supremum zero. Prove `isLeast_of_complete`,
which states that `L(T)` is the least distinguishing length. Deduce
`exists_isLeast_of_finite` from finiteness of the set of all
three-position collisions.

Here is the reduction of [H, §4.2, p. 5]. The pair `(2,8)` agrees
for two positions, so any distinguishing length is at least three.
Each member of `T` requires length at least `f(x,y) + 1`. Conversely,
`L(T)` includes the first disagreement for every pair in `T`. Every
pair `0 < x < y` outside `T` already differs in the first three
positions. This proves both bounds.

*Needs:* §2.1, Mathlib finite suprema, finite sets and order predicates.

*Check:* `L(∅) = 3`. The conclusion that length three suffices requires
the completeness hypothesis for `T = ∅`.

## Layer 3: Finite sets of collisions

### 3.1 Finite collisions

For all `k,X` define `C(k,X) = collisions k X` by

    (x,y) ∈ C(k,X) ⇔ 0 < x < y ≤ X ∧ B_k(x) = B_k(y).

Its cardinality equals the `Set.ncard` of the set of pairs satisfying
the right-hand side. The pairs in `C(k,X)` with `R(x + k) = R(y + k)`
are exactly `C(k + 1,X)`. The lemmas `mem_collisions`, `card_collisions`
and `collisions_succ` check these properties.

*Needs:* §1.1, Mathlib finite sets and cardinalities.

*Check:* `C(2,8) = {(2,8)}`, `C(3,8) = ∅` and
`C(0,3) = {(1,2), (1,3), (2,3)}`.

### 3.2 Use of a proven cutoff

Assume `y ≤ X` for every `0 < x < y` with `B₃(x) = B₃(y)`.
Then `C(3,X)` meets the completeness condition of §2.2. Prove
`isLeast_of_cutoff`, which states that `L(C(3,X))` is the least
length distinguishing all positive starts under this hypothesis.

*Needs:* §2.2, §3.1.

## Layer 4: A conditional cutoff for length three

### 4.1 The positive integer estimate

Fix `K ∈ ℕ`. Assume that for every triple of positive integers
`a + b = c` with `gcd(a,b) = 1` the following inequality holds in `ℝ`.

    c ≤ K · R(abc)^(3/2).

For positive `A,D` such that every prime divisor of `A(A + 1)`
divides `D`, prove `A² ≤ K² D³` (`sq_le_of_prime_support`).
Apply the hypothesis to `(A,1,A + 1)` and square. The product of
the distinct prime divisors of `A(A + 1)` divides `D`, so

    A² ≤ (A + 1)² ≤ K² R(A(A + 1))³ ≤ K² D³.

Prove separately that `TauCeti.AbcConjecture` implies the existence
of such a natural `K` (`exists_multiplier_of_abc`). Apply
`TauCeti.abcConjecture_iff_nat` with `ε = 1/2` and take the natural
ceiling of the real multiplier.

*Needs:* Tau Ceti abc conjecture for positive integers, Mathlib radicals and real powers.

### 4.2 From a multiplier to the least length

Let `0 < x < y` with `B₃(x) = B₃(y)`. Put `A = y(y + 2)` and
`D = y − x`. The identity `A + 1 = (y + 1)²` puts every prime divisor
of `A(A + 1)` in the common support of §1.2 [ST, proof of Theorem 9.1].
Each such prime therefore divides `D`. For every `K` satisfying §4.1
prove

    y⁴ ≤ A² ≤ K² (y − x)³ ≤ K² y³.

Since `y > 0`, cancellation gives `y ≤ K²` (`le_sq_of_block_three_eq`).
Deduce that `L(C(3,K²))` is the least distinguishing length
(`isLeast_of_multiplier`). Under `TauCeti.AbcConjecture`, conclude
that a least length exists (`exists_isLeast_of_abc`). A numerical
cutoff requires a value of `K`.

The finiteness of three-position collisions under the abc conjecture
is due to Langevin [La], as reported in [L, §1]. For the corresponding
statement at lengths greater than two, see [ST, §9, opening paragraph].

*Needs:* §1.2, §3.2, §4.1.

## Scope and ownership

The Erdős–Woods problem asks for a single distinguishing length
[W, as discussed in L, §1]. Conjecture 1 of [Su] uses the shifts
`1,…,k`. Reindexing by `x = n + 1` and `y = m + 1` gives the block
convention here. The start `1` is distinguished at the first position
by its empty prime support.

The family `x = 2^h − 2`, `y = 2^h x` for `h ≥ 2` [E] and the pair
`(75,1215)` [M] give length-two collisions [L, §1]. For the family,
`2 ∣ x` and `y + 1 = (x + 1)²` [H, §4.3]. The distinction between equal radicals of
products and equality at each position appears in [L, Theorems 5 and 6].
The targets here concern equality at each position.

Theorem A of the OpenAI preprint [O] states an explicit abc bound for
positive triples. Layer 4 assumes either the inequality in §4.1 for
a given multiplier or the abc conjecture. Theorem A of [V] is background
for the two-position classification [H, §§1–2]. The additional shift
in [H, §4.1] gives a different route to finiteness.

Proofs of the abc conjecture and Vojta’s inequality, the classification
of all two-position collisions and their counting asymptotics lie
outside the scope of this roadmap.

Copyright © 2026 Adam Henriksson. Original roadmap material is licensed
under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
Upstream material retains its existing licences.

## Exact supplier contracts

### From Mathlib

- Use [prime factors](https://github.com/leanprover-community/mathlib4/blob/9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52/Mathlib/Data/Nat/PrimeFin.lean)
  for `Nat.mem_primeFactors`.
- Use [radicals](https://github.com/leanprover-community/mathlib4/blob/9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52/Mathlib/RingTheory/Radical/NatInt.lean)
  for `Nat.radical_eq_prod_primeFactors` and `Nat.primeFactors_radical`.
- Use [least witnesses](https://github.com/leanprover-community/mathlib4/blob/9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52/Mathlib/Data/Nat/Find.lean)
  for `Nat.find_spec` and `Nat.le_find_iff`.
- Use `Finset.sup`, `Set.InjOn` and `IsLeast` directly.

### From Tau Ceti

The [prime divisor bounds](https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/NumberTheory/PrimeFactors/Bounds.lean#L151-L169)
supply `Nat.card_primeFactors_mul_log_two_le` and `Nat.sum_primeFactors_log_le`.
Applied to `y − x` in §1.2, the first bounds `|S| log 2` by monotonicity
of cardinality. The second bounds the sum restricted to `S`.

The [positive integer formulation of the abc conjecture](https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/NumberTheory/AbcConjecture.lean#L173-L176)
is `TauCeti.abcConjecture_iff_nat`. It identifies `TauCeti.AbcConjecture`
with the existence, for every `ε > 0`, of a real `C` such that
`c ≤ C · R(abc)^(1 + ε)` whenever `a,b` are positive coprime integers
with `a + b = c`. Section 4.1 uses this at `ε = 1/2`.

## References

- [O] OpenAI, [*The abc conjecture*](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-abc-conjecture-December-11-2026/paper.pdf),
  preprint of 11 December 2026, [released 12 December 2026](https://github.com/openai/math/blob/main/history.md#december-12-2026),
  [Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-abc-conjecture-December-11-2026/build/main.tex#L128-L137). See also [family 383](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/CONTENTS.md#family-383)
  and the [formal statement of the effective bound](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ABC/Effective/Main.lean#L56-L59).
- [V] OpenAI, [*Vojta’s conjecture and strong Bombieri–Lang*](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf),
  preprint of 11 December 2026, [released 12 December 2026](https://github.com/openai/math/blob/main/history.md#december-12-2026),
  [Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex#L253-L288).
- [H] Adam Henriksson, [*Two consecutive radical equalities and a counting theorem*](https://doi.org/10.5281/zenodo.25138645),
  [preprint v1 and Lean sources](https://zenodo.org/records/25138645),
  12 December 2026, §§1, 2 and 4.1–4.3.
- [E] P. Erdős, *Quelques problèmes de la théorie des nombres*,
  Problème 60, as discussed in [L, §1].
- [M] A. Makowski, *On a problem of Erdős*, L’Enseignement
  Mathématique 14 (1968), 193.
- [W] A. R. Woods, *Some problems in logic and number theory and
  their connections*, doctoral thesis, University of Manchester, 1981.
  See [L, §1] for the consecutive-block formulation.
- [La] M. Langevin, [*Cas d’égalité pour le théorème de Mason et
  applications de la conjecture (abc)*](https://www.persee.fr/doc/cras_0764-4442_1993_num_317_5_57389), C. R. Acad. Sci. Paris
  Sér. I Math. 317 (1993), 441–444.
- [ST] T. N. Shorey and R. Tijdeman, [*Arithmetic properties of
  blocks of consecutive integers*](https://arxiv.org/abs/1612.05438), §§7–9,
  [proof of Theorem 9.1](https://arxiv.org/pdf/1612.05438#page=13).
- [Su] S. Subburam and R. Thangadurai, [*On Erdős-Wood’s conjecture*](https://www.hri.res.in/~thanga/papers/paper42.pdf#page=1),
  [DOI](https://doi.org/10.1007/s12044-015-0229-4), introduction, Conjecture 1.
- [L] N. Lebowitz-Lockard, [*On pairs of consecutive sequences with the same radicals*](https://arxiv.org/abs/2507.09899),
  2025, §1 and Theorems 5 and 6.
