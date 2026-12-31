# Roadmap: symmetric chain decompositions, Sperner properties and Dedekind numbers

**Summary.** This roadmap develops symmetric chain decompositions of finite graded orders and uses them to prove Sperner-type results.

A *symmetric chain decomposition* (SCD) of a finite graded order of total rank `R` is a partition into saturated chains, each running from some rank `r` to rank `R − r`. Its main consequences are:

- the order is *Sperner*: no antichain is larger than the middle rank level;
- the rank numbers are *symmetric and unimodal*;
- a family containing no chain of `k + 1` elements is no larger than the `k` largest rank levels together (*strong Sperner property*).

The headline theorems are these.

- *de Bruijn–Tengbergen–Kruyswijk (1951).* Every finite product of chains `{0,…,t₁} × ⋯ × {0,…,tₙ}` has a symmetric chain decomposition, given by an explicit construction. Hence every antichain has at most as many elements as the middle level `{x : x₁ + ⋯ + xₙ = ⌊(t₁ + ⋯ + tₙ)/2⌋}`.
- *Sperner's theorem for divisors.* For `m ≠ 0`, a set of divisors of `m`, none of which divides another, has at most as many elements as the set of divisors `d` of `m` with `Ω(d) = ⌊Ω(m)/2⌋`. Here `Ω` counts prime factors with multiplicity.
- *Hansel's theorem (1966).* The `n`-th Dedekind number `D(n)` is the number of monotone Boolean functions of `n` variables, equivalently the number of antichains of subsets of an `n`-element set. It satisfies `2^C(n, ⌊n/2⌋) ≤ D(n) ≤ 3^C(n, ⌊n/2⌋)`.

**Place in Tau Ceti.** The roadmap builds on three Mathlib areas:

- the theory of finite set families, from which it takes Sperner's theorem for the Boolean lattice (`IsAntichain.sperner`). Layer 2 recovers that theorem as a special case.
- graded orders (`GradeOrder`), finite partitions (`Finpartition`) and the covering relation.
- the arithmetic of divisors and prime factorizations.

It does not overlap the roadmap *The linear algebra method in combinatorics*, which bounds set families by dimension arguments. The linear-algebraic proof of the Sperner property of products of chains (Proctor) is outside this roadmap; see *Scope and ownership*.

## How to read the build

The four layers are built in order; each uses the previous ones.

- **Layer 1** is abstract. It defines symmetric chain decompositions of a finite `ℕ`-graded order and derives the Sperner, symmetry, unimodality and strong Sperner properties from any SCD.
- **Layer 2** grades finite products of chains, constructs their explicit de Bruijn–Tengbergen–Kruyswijk decomposition, and specializes it to the Boolean lattice.
- **Layer 3** transfers Layer 2 to the divisors of a positive integer.
- **Layer 4** defines Dedekind numbers and proves Hansel's theorem. It uses a further property, Hansel's complement property, of the Layer 2 decomposition of the Boolean lattice.

## Conventions

- **Grading.** Orders are graded through Mathlib's `GradeOrder ℕ α`, with grade function `grade ℕ`. The total rank `R` of a decomposition is passed explicitly, so no top element is required.
- **Products of chains.** For a finite type `ι` with decidable equality and `t : ι → ℕ`, the product of chains is `(i : ι) → Fin (t i + 1)` with the pointwise order. Coordinate `i` ranges over `{0, …, t i}`, and the grade is `∑ i, (x i : ℕ)`. The total rank is `∑ i, t i`.
- **Boolean lattice.** Subsets of a finite type `α` are `Finset α` ordered by inclusion, graded by cardinality through Mathlib's `GradeMinOrder ℕ (Finset α)` (`grade ℕ s = #s`). The total rank is `Fintype.card α`.
- **Antichains and chains.** Mathlib's `IsAntichain (· ≤ ·)` and `IsChain (· ≤ ·)` on the coercion of a `Finset` to a `Set`. For subsets, the relation is `(· ⊆ ·)`, matching `IsAntichain.sperner`.
- **Middle level.** The middle level is grade `R / 2`, with natural-number division.
- **Dedekind numbers.** `D(n)` is the number of monotone maps `Finset (Fin n) → Bool`, with `false < true`, counted by `Nat.card`. This agrees in value with the definitions of `M n` in the formal-conjectures file `FormalConjectures/Wikipedia/DedekindNumber.lean`. That file is cited, not imported.

## Layer 1: symmetric chain decompositions of graded orders

Throughout, `α` is a finite partial order with decidable equality and `[GradeOrder ℕ α]`, and `R : ℕ`.

### 1.1 Definition

*Needs:* nothing earlier in this roadmap.

A finite partition `P : Finpartition (Finset.univ : Finset α)` is a *symmetric chain decomposition of total rank `R`* if every part `c ∈ P.parts` satisfies three conditions:

- `c` is a chain;
- `c` is saturated: if `x < y` are elements of `c` with no element of `c` strictly between them, then `x ⋖ y`;
- `c` is symmetric: its least element `x` and greatest element `y` satisfy `grade ℕ x + grade ℕ y = R`.

Basic API:

- every part is nonempty;
- along a part, the grade increases by exactly one at each step, so a part with least element of grade `r` meets exactly the levels `r, r + 1, …, R − r`;
- every element of `α` has grade at most `R`;
- every part meets the middle level `R / 2` in exactly one element.

*Check:* in `Finset (Fin 2)`, with total rank `2`, the parts `{∅, {0}, {0, 1}}` and `{{1}}` form a symmetric chain decomposition. The parts `{∅, {0}}` and `{{1}, {0, 1}}` are saturated chains, but they do not form one, since `0 + 1 ≠ 2`.

### 1.2 Sperner property

*Needs:* 1.1.

If `α` has a symmetric chain decomposition of total rank `R`, then every antichain `s : Finset α` satisfies `#s ≤ #{x : α | grade ℕ x = R / 2}`. Moreover, the number of parts equals `#{x : α | grade ℕ x = R / 2}`. The argument is the chain-partition argument of [St13, Proposition 4.4]: an antichain meets each part at most once, and each part meets the middle level exactly once.

### 1.3 Symmetry and unimodality

*Needs:* 1.1.

Under the same hypothesis, for `k ≤ R`, the levels `k` and `R − k` have the same number of elements. For `k ≤ l ≤ R / 2`, level `k` has at most as many elements as level `l`.

### 1.4 Strong Sperner property

*Needs:* 1.1, 1.3.

Under the same hypothesis, let `s : Finset α` contain no chain of `k + 1` elements. Then
`#s ≤ ∑ j ∈ Finset.Icc 1 k, #{x : α | grade ℕ x = (R + 1 - j) / 2}`.
For `k ≤ R + 1`, by 1.3 the right-hand side is the total size of the `k` largest levels. For larger `k` the inequality still holds, since the terms for `j ≤ R + 1` already sum to the number of elements of `α`.

This is [GK76] for symmetric chain decompositions; see also [St13, §4, Exercise 4.6], where a family with no chain of `k + 1` elements appears as a union of `k` antichains.

Proof outline: each part `c` meets `s` in at most `min k #c` elements. The number of parts with at least `j` elements equals the size of level `(R + 1 − j) / 2`, by 1.1.

*Check:* for `Finset (Fin 1)` (a chain with two elements, `R = 1`), every level has one element, and 1.4 gives `#s ≤ k` for `k ≤ 2`.

## Layer 2: products of chains

### 2.1 Grading

*Needs:* nothing earlier in this roadmap.

An instance `GradeOrder ℕ ((i : ι) → Fin (t i + 1))` with `grade ℕ x = ∑ i, (x i : ℕ)`, together with the lemma that `x ⋖ y` holds exactly when `y` is obtained from `x` by increasing one coordinate by one. Every element has grade at most `∑ i, t i`.

### 2.2 The hook decomposition of a chain times a chain

*Needs:* 1.1, 2.1.

Let `c₀ ⋖ c₁ ⋖ ⋯ ⋖ c_m` be a saturated chain and `{0, …, k}` a chain. For `0 ≤ j ≤ min m k`, the *hook* `H_j` is the chain
`(c₀, j), (c₁, j), …, (c_{m−j}, j), (c_{m−j}, j + 1), …, (c_{m−j}, k)`:
it first runs along `c` at height `j`, then up the second factor.

The hooks partition the grid `{c₀, …, c_m} × {0, …, k}` into saturated chains. If `c` is symmetric about `R` in its order, then each hook is symmetric about `R + k`.

The orientation is fixed as stated (first along `c`, then up the second factor), so that 2.3 defines one decomposition.

*Check:* for `m = 2`, `k = 1`, the hooks are `{(c₀,0), (c₁,0), (c₂,0), (c₂,1)}` and `{(c₀,1), (c₁,1)}`.

### 2.3 The de Bruijn–Tengbergen–Kruyswijk decomposition

*Needs:* 2.1, 2.2.

For `ι = Fin n`, a definition of type `Finpartition (Finset.univ : Finset ((i : Fin n) → Fin (t i + 1)))`, the *de Bruijn–Tengbergen–Kruyswijk decomposition* of `(i : Fin n) → Fin (t i + 1)`. It is built by induction on `n`, applying 2.2 to each part of the decomposition for the first `n − 1` coordinates, with the last coordinate as the second factor. The theorem is that it is a symmetric chain decomposition of total rank `∑ i, t i` [dBTK51]. For a general finite `ι`, a symmetric chain decomposition of `(i : ι) → Fin (t i + 1)` exists, transported along an equivalence `ι ≃ Fin (Fintype.card ι)`.

*Check:* for `t = (2, 2)`, the parts are `{(0,0), (1,0), (2,0), (2,1), (2,2)}`, `{(0,1), (1,1), (1,2)}` and `{(0,2)}`: the hooks of 2.2 applied to the chain `(0), (1), (2)` of the first coordinate.

### 2.4 Sperner property of products of chains (de Bruijn–Tengbergen–Kruyswijk)

*Needs:* 1.2, 1.3, 1.4, 2.3.

Every antichain `s` of `(i : ι) → Fin (t i + 1)` satisfies `#s ≤ #{x | ∑ i, (x i : ℕ) = (∑ i, t i) / 2}`. The rank numbers of the product are symmetric and unimodal, and the product has the strong Sperner property. These are Layer 1 applied to 2.3; the Sperner statement is [dBTK51].

### 2.5 The Boolean lattice

*Needs:* 2.3.

An order isomorphism `Finset α ≃o (α → Fin 2)`, sending `s` to its indicator. It matches `grade ℕ s = #s` with the coordinate sum. Transporting 2.3 along it gives a symmetric chain decomposition of `Finset (Fin n)` of total rank `n`, the *Boolean decomposition*.

*Check:* 2.4 applied to `Finset α` recovers Mathlib's `IsAntichain.sperner`, since the middle level of `Finset α` has `C(n, n/2)` elements.

## Layer 3: divisors

### 3.1 Divisors as a product of chains

*Needs:* 2.1.

For `m ≠ 0`, an order isomorphism between `{d // d ∈ m.divisors}`, ordered by divisibility, and `(p : m.primeFactors) → Fin (m.factorization p + 1)`. It sends `d` to the exponents `p ↦ d.factorization p`. Under it, `Ω d` corresponds to the coordinate sum, and `Ω m` to the total rank.

### 3.2 Sperner's theorem for divisors

*Needs:* 2.4, 3.1.

For a finset `s ⊆ m.divisors` that is an antichain for `(· ∣ ·)`: `#s ≤ #{d ∈ m.divisors | Ω d = Ω m / 2}` [dBTK51]. No hypothesis on `m` is needed: `Nat.divisors 0 = ∅`, so for `m = 0` both sides are `0`; for `m ≠ 0` it is 2.4 transported along 3.1.

*Check:* for `m = 12` the bound is `2`, attained by `{2, 3}` and by `{4, 6}`. For `m = 30` the bound is `3`, which agrees with Sperner's theorem for a three-element set.

## Layer 4: Dedekind numbers and Hansel's theorem

### 4.1 Definition and basic API

*Needs:* nothing earlier in this roadmap.

`dedekind n := Nat.card {f : Finset (Fin n) → Bool // Monotone f}`. Two bijections accompany it:

- *Antichains:* `f` corresponds to the antichain of minimal elements of `{s | f s = true}`, so `dedekind n` also counts finsets `𝒜 : Finset (Finset (Fin n))` with `IsAntichain (· ⊆ ·) 𝒜`.
- *Up-sets:* the same count is the number of up-closed families of subsets.

*Check:* `dedekind 0 = 2`, `dedekind 1 = 3`, `dedekind 2 = 6`, `dedekind 3 = 20`, `dedekind 4 = 168`.

### 4.2 Hansel's complement property

*Needs:* 2.3, 2.5.

In the Boolean decomposition (2.5), let `A ⊂ B ⊂ C` be three consecutive elements of a part with `k` elements. Then `A ∪ (C \ B)` lies in a part with `k − 2` elements [Han66].

Proof outline: by induction along the construction 2.3. One step turns a part with `m + 1` elements into parts with `m + 2` and `m` elements. The triple ending at the new top element maps to the shorter new part, and the other triples are handled by the inductive hypothesis.

*Check:* for `n = 4`, the property holds for every part. It is not a property of every symmetric chain decomposition: in `Finset (Fin 4)`, writing `a, b, c, d` for `0, 1, 2, 3`, the parts `∅ ⊂ a ⊂ ab ⊂ abc ⊂ abcd`, `b ⊂ bc ⊂ bcd`, `c ⊂ cd ⊂ acd`, `d ⊂ ad ⊂ abd`, `{ac}` and `{bd}` form a symmetric chain decomposition of total rank `4`, and the triple `a ⊂ ab ⊂ abc` gives `ac`, which lies in a part with one element, not three.

### 4.3 Hansel's theorem

*Needs:* 1.2, 4.1, 4.2.

`2 ^ n.choose (n / 2) ≤ dedekind n ≤ 3 ^ n.choose (n / 2)` [Han66].

- *Lower bound:* every subset of the middle level is an antichain.
- *Upper bound:* process the parts of the Boolean decomposition in order of increasing size. By 4.2, once a monotone function is fixed on all smaller parts, its restriction to the next part has at most three possible values. The number of parts is `C(n, n/2)` by 1.2.

## Scope and ownership

In scope: everything in Layers 1–4.

Outside this roadmap:

- the Lubell–Yamamoto–Meshalkin inequality, Sperner's and the Kruskal–Katona theorems for the Boolean lattice, which are in Mathlib and are used here;
- symmetric chain decompositions of general products of orders with SCDs, and of quotients such as Young's lattice `L(m, n)`;
- linear-algebraic proofs of Sperner properties (Proctor, Stanley);
- asymptotics of Dedekind numbers (Kleitman, Korshunov) and their exact values beyond the Checks of 4.1;
- Dilworth's theorem and the Greene–Kleitman theorem on `k`-families of general posets;
- the Littlewood–Offord problem.

## Exact supplier contracts

### From Mathlib

- `GradeOrder`, `GradeMinOrder`, `grade`, and `Finset.grade_eq` (`grade ℕ s = #s`): grading.
- `CovBy` (`⋖`), `IsChain`, `IsAntichain`, `Finpartition`: decompositions, chains and antichains.
- `Pi.covBy_iff` (covers in a product: one coordinate is covered, the others agree), `Fin.covBy_iff` and `Nat.covBy_iff_add_one_eq`: the covering lemma of 2.1 is their specialisation.
- `IsAntichain.sperner`: Sperner's theorem for `Finset α`, recovered in 2.5.
- `Finset.card_le_card_of_injOn`: the counting step of 1.2.
- `Nat.divisors`, `Nat.mem_divisors`, `Nat.factorization`, `Nat.factorization_le_iff_dvd`, `Nat.primeFactors`, `Nat.Coprime.divisors_mul`: Layer 3.
- `ArithmeticFunction.cardFactors`, with notation `Ω` in scope `ArithmeticFunction.Omega`; `ArithmeticFunction.cardFactors_mul` and `ArithmeticFunction.cardFactors_apply_prime_pow`: Layer 3.
- `Monotone`, `Nat.card`, `Nat.choose`: Layer 4.

## References

- [dBTK51] N. G. de Bruijn, C. van Ebbenhorst Tengbergen, D. Kruyswijk, *On the set of divisors of a number*, Nieuw Arch. Wiskunde (2) 23 (1951), 191–193 (cited for 2.3, 2.4 and 3.2).
- [GK76] C. Greene, D. J. Kleitman, *Strong versions of Sperner's theorem*, J. Combin. Theory Ser. A 20 (1976), 80–88 (cited for 1.4).
- [Han66] G. Hansel, *Sur le nombre des fonctions booléennes monotones de n variables*, C. R. Acad. Sci. Paris Sér. A–B 262 (1966), A1088–A1090 (cited for 4.2 and 4.3).
- [St13] R. P. Stanley, *Algebraic Combinatorics: Walks, Trees, Tableaux, and More*, Springer, 2013, Chapter 4. Locators refer to the author's version of 1 February 2013, https://math.mit.edu/~rstan/algcomb/algcomb.pdf.
- I. Anderson, *Combinatorics of Finite Sets*, Oxford University Press, 1987, Chapter 3 (general reference for symmetric chain decompositions).
- K. Engel, *Sperner Theory*, Cambridge University Press, 1997 (general reference for the Sperner property).
- formal-conjectures, `FormalConjectures/Wikipedia/DedekindNumber.lean` (definitions of Dedekind numbers).
