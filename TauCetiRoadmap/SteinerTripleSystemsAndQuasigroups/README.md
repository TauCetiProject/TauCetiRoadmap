# Roadmap: Steiner triple systems and quasigroups

**Summary.** A Steiner triple system on a finite set of `v` points is a family of three-element
subsets, the triples, such that every two distinct points lie together in exactly one triple. A
quasigroup is a set with a binary operation `∘` for which `a ∘ x = b` and `y ∘ a = b` always have
unique solutions; on a finite set its table is a Latin square. This roadmap proves the classical
existence theory of Steiner triple systems and the quasigroups it is built from:
- Kirkman's theorem: a Steiner triple system on `v` points exists exactly when `v = 0` or
  `v ≡ 1, 3 (mod 6)` (the empty system counts for `v = 0`);
- the Bose construction: for every idempotent commutative quasigroup `Q`, a fixed family of
  triples on `Q × {0, 1, 2}` is a Steiner triple system; and the Skolem construction: for every
  half-idempotent commutative quasigroup on `2n` elements, a fixed family of triples on
  `6n + 1` points is one;
- an idempotent commutative quasigroup with `n` elements exists exactly when `n = 0` or `n` is
  odd, because in a commutative quasigroup with `m` elements each element occurs on the diagonal
  a number of times congruent to `m` modulo two; half-idempotent commutative quasigroups exist in
  every even order;
- Steiner triple systems on a set are the same as Steiner quasigroups on it (operations with
  `x ∘ x = x`, `x ∘ y = y ∘ x` and `x ∘ (x ∘ y) = y`), and any two Steiner triple systems on
  seven points are isomorphic to each other (each is a copy of the Fano plane).

On four or more points a Steiner triple system is exactly a `2`-`(v, 3, 1)` design in the sense
of [StronglyRegularGraphsAndDesigns](../StronglyRegularGraphsAndDesigns/README.md); that
roadmap's replication number and block count carry the necessity half of Kirkman's theorem and
the counting in the uniqueness of the Fano plane, and its Gram identity and the rank of the
incidence matrix apply to every system on four or more points built here.

Layer 1 defines Steiner triple systems, proves the counting criterion used by both
constructions, and identifies them with `2`-designs. Layer 2 treats quasigroups: the diagonal
parity, the odd-order existence theorem and the half-idempotent quasigroups. Layer 3 proves the
correspondence with Steiner quasigroups. Layer 4 proves the Bose and Skolem constructions,
Kirkman's theorem and the uniqueness in order seven.

## Conventions

- **Points and triples.** A triple system on a type `α` with `[DecidableEq α]` is a finite family
  `T : Finset (Finset α)`; its points are all elements of `α`, and its order is
  `Fintype.card α`. `IsSteinerTripleSystem T` says that every member of `T` has exactly three
  elements and that for every `x ≠ y` exactly one member of `T` contains both, counted as the
  cardinality of a filter. No point set is required to be nonempty: on the empty type and on a
  one-point type, `T = ∅` is a Steiner triple system (for one point, [G1, Example 1.1.1 (a)]).
- **Quasigroups.** `IsQuasigroupOp op` for `op : Q → Q → Q` says that for every `a` both
  `x ↦ op a x` and `y ↦ op y a` are bijections; these are the unique solutions of `a ∘ x = b` and
  `y ∘ a = b` [G2, Definition before Example 1.2.1]. Idempotence (`x ∘ x = x`) and commutativity
  (`x ∘ y = y ∘ x`) are written out as hypotheses. The empty operation on an empty type is an
  idempotent commutative quasigroup.
- **Half-idempotent.** `IsHalfIdempotent n op` for `op` on `Fin (2 * n)` says
  `(op i i : ℕ) = i % n`: the elements `0, …, n − 1` are idempotent and `n + i` squares to `i`
  for `i < n`. With `1, …, 2n` in place of `0, …, 2n − 1` this is the definition of [G3, §1.3]:
  cells `(i, i)` and `(n + i, n + i)` contain `i`.
- **Three copies.** The Bose and Skolem constructions use the points `(i, p)` with `p : Fin 3`;
  `p + 1` is the successor modulo three (`2 + 1 = 0`), the sources' `a → b → c → a`. The extra
  point `∞` of the Skolem construction is `none : Option (Fin (2 * n) × Fin 3)`.
- **Isomorphism.** Two triple systems `T` on `α` and `T'` on `β` are isomorphic when some
  `e : α ≃ β` maps the triples of `T` onto those of `T'`: `T.image (fun t ↦ t.map e) = T'`. The
  two point types are separate.
- **Designs.** `Design.IsTwoDesign inc v k ℓ` is the definition of StronglyRegularGraphsAndDesigns
  5.1, copied verbatim in `Suggested.lean`: an incidence relation `inc : P → L → Prop` with
  `Nat.card P = v`, every block on `k` points, every two distinct points together on `ℓ` blocks,
  and `2 ≤ k < v`, `0 < ℓ`. Its replication number there is `r = ℓ (v − 1)/(k − 1)`
  (natural division), written `replication v k ℓ`.

## Layer 1: Steiner triple systems

The definition is `IsSteinerTripleSystem` (Conventions).

### 1.1 The counting criterion

**Theorem** (`isSteinerTripleSystem_of_covers_of_card_le`). Let `α` be finite with `v` points
and let `T` be a family of three-element subsets of `α` such that every two distinct points lie
together in at least one member of `T`, and `6 |T| ≤ v (v − 1)`. Then `T` is a Steiner triple
system [K, Exercise 1.1.4, p. 1, with proof].

*Route (proved here, following [K]).* For a pair `{x, y}` of distinct points let `N(x, y)` be
the number of members of `T` containing both. Counting pairs (pair, triple) with the pair inside
the triple in two ways gives `Σ N(x, y) = 3 |T|`, the sum over the `v (v − 1)/2` unordered pairs,
because each triple contains exactly three pairs. Each `N(x, y) ≥ 1` by the covering hypothesis,
so `v (v − 1)/2 ≤ 3 |T| ≤ v (v − 1)/2`; hence equality holds, and a sum of terms each at least
`1` that equals the number of terms has every term equal to `1`. For `v ≤ 1` there is no pair,
and the conclusion is the three-element hypothesis.

**Checks.**
- The four three-element subsets of a four-point set cover every pair, but `6 · 4 = 24 > 12`:
  the size hypothesis fails, and so does the conclusion (each pair lies in two of them).
- The Fano triples `{0, 1, 3}, {1, 2, 4}, {2, 3, 5}, {3, 4, 6}, {0, 4, 5}, {1, 5, 6}` together
  with `{0, 1, 2}` in place of `{0, 2, 6}` are seven triples on `Fin 7`, so `6 · 7 = 42 = 7 · 6`,
  but the pair `{0, 6}` lies in none of them: the covering hypothesis fails, and so does the
  conclusion.

*Needs:* nothing beyond Mathlib's `Finset.sum_comm` and `Finset.card_eq_sum_ones`.

### 1.2 Steiner triple systems are `2`-designs

**Theorem** (`isSteinerTripleSystem_iff_isTwoDesign`). If `Fintype.card α = v` and `4 ≤ v`, a
family `T` is a Steiner triple system exactly when the membership relation `x ∈ t` between the
points `x : α` and the members `t` of `T` is a `2`-`(v, 3, 1)` design.

*Route (proved here).* `Nat.card {x // x ∈ t}` is the cardinality of `t`, and
`Nat.card {t : T // x ∈ t ∧ y ∈ t}` is the cardinality of the filter in the definition. So the
fields `card_block` and `card_pair` of `IsTwoDesign` with `k = 3` and `ℓ = 1` are the two
clauses of `IsSteinerTripleSystem`; `card_points` is `Fintype.card α = v` by
`Nat.card_eq_fintype_card`; `2 ≤ 3` and `0 < 1` hold, and `3 < v` is `4 ≤ v`.

**Checks.**
- For `v = 3` the single triple `{0, 1, 2}` is a Steiner triple system, but `3 < v` fails, so it
  is not a `2`-design in this sense; this is why `4 ≤ v` is assumed.
- For the Fano triples of 1.1 (`v = 7`): `replication 7 3 1 = 6/2 = 3`, every point lies on
  three triples, and `b k = 7 · 3 = 21 = v r`, as StronglyRegularGraphsAndDesigns 5.1 states.

*Needs:* StronglyRegularGraphsAndDesigns 5.1 (the definition `Design.IsTwoDesign`, copied);
Mathlib `Nat.card_eq_fintype_card`, `Fintype.card_coe`.

### Examples

The empty family on `Fin 0` and on `Fin 1`; `{{0, 1, 2}}` on `Fin 3`; the Fano triples of 1.1 on
`Fin 7`, which is the system `{i, i + 1, i + 3}` modulo `7` [G1, Example 1.1.1 (c), Note 1.1.A];
the twelve lines of the affine plane of order three on nine points [G1, Example 1.1.1 (d)].

### Dependencies

StronglyRegularGraphsAndDesigns 5.1 (the definition of a `2`-design).

## Layer 2: quasigroups

The definitions are `IsQuasigroupOp` and `IsHalfIdempotent` (Conventions).

### 2.1 The diagonal of a commutative quasigroup

**Theorem** (`card_diag_mod_two`). Let `op` be a commutative quasigroup operation on a finite type
`Q` with `m` elements. For every `c : Q`, the number of `x` with `x ∘ x = c` is congruent to `m`
modulo `2`.

*Route (proved here).* Let `C = {(x, y) : x ∘ y = c}`. For each `x` exactly one `y` has
`x ∘ y = c`, because `y ↦ x ∘ y` is a bijection, so `|C| = m`. The swap `(x, y) ↦ (y, x)` maps `C`
to itself by commutativity and is an involution; its fixed points are the diagonal pairs
`(x, x)` with `x ∘ x = c`, and the other elements of `C` fall into orbits of size two. Hence
`m = |C| ≡ #{x : x ∘ x = c} (mod 2)`. For `m = 0` both sides are `0`.

**Checks.**
- All `1, 1, 2, 6, 96, 720` commutative quasigroups on `0, …, 5` elements (symmetric Latin squares
  enumerated exhaustively) satisfy the congruence for every `c`.
- Addition modulo `4` is a commutative quasigroup with diagonal `x + x ∈ {0, 2}`: the values `0`
  and `2` occur twice each and `1`, `3` never, all even, and `m = 4`.
- Negative control: subtraction modulo `3` is a quasigroup that is not commutative
  (`0 − 1 ≠ 1 − 0`); its diagonal `x − x` is `0` three times and `1` never, and the count `0`
  of the value `1` is not congruent to `m = 3` modulo `2`. Commutativity is used.

*Needs:* nothing beyond Mathlib (`Finset.card_eq_sum_card_fiberwise`, a pairing of the
off-diagonal part of `C`).

### 2.2 Idempotent commutative quasigroups

**Theorem** (`exists_idempotent_commutative_quasigroup_iff`). An idempotent commutative
quasigroup operation on `Fin n` exists exactly when `n = 0` or `n` is odd.

*Route (proved here).* If `n` is even and `n ≠ 0`, take any `c`; idempotence gives exactly one
`x` with `x ∘ x = c`, an odd number, while 2.1 makes it congruent to `n`, which is even. For
`n = 0` the empty operation qualifies. For odd `n` work in `ZMod n`, which is `Fin n` by
definition for `n ≥ 1`: `h = (n + 1)/2` satisfies `2h = n + 1 = 1` in `ZMod n`, and
`x ∘ y = (x + y) h` is commutative, idempotent (`2xh = x`), and has `y ↦ x ∘ y` and
`y ↦ y ∘ x` bijective, with inverse `z ↦ 2z − x`. This is the rearranged Cayley table of `ℤ/n`
of [G2, Note before the Bose construction, and Example 1.2.5]; [K, p. 4] states the formula
`i ∘ j = (i + j)/2` for odd `n`, and [M, slide 10] checks its idempotence and commutativity.

**Checks.**
- `x ∘ y = (x + y) h` is an idempotent commutative quasigroup for `n = 1, 3, …, 15`; for `n = 3`
  its table is `0 2 1 / 2 1 0 / 1 0 2`.
- Exhaustive search: among the commutative quasigroups of orders `0, …, 5` the idempotent ones
  number `1, 1, 0, 1, 0, 6`.
- Negative control: the order-`2` quasigroups `x + y` and `x + y + 1` modulo `2` are commutative,
  and neither is idempotent (`1 + 1 = 0`, `0 + 0 + 1 = 1`).

*Needs:* 2.1; Mathlib `ZMod`.

### 2.3 Half-idempotent commutative quasigroups

**Theorem** (`exists_halfIdempotent_commutative_quasigroup`). For every `n` there is a commutative
quasigroup operation on `Fin (2 * n)` that is half-idempotent.

*Route (proved here).* Put `i ∘ j = ((i + j)/2 mod n) + n · ((i + j) mod 2)`, with natural
division; it lies below `2n`. It is commutative, and `i ∘ i = i mod n`. This is the formula of
[K, p. 4] (written there with the two halves `A`, `B` of `ℤ/2n`). For bijectivity of
`j ↦ i ∘ j`, it suffices by finiteness to show injectivity. The value lies in the upper half
`[n, 2n)` exactly when `i + j` is odd, so two `j` with the same value have `i + j` of the same
parity. The `n` values `j` with `i + j` even make `i + j` run through `n` even numbers in steps of
two, so `(i + j)/2` runs through `n` consecutive integers, which are distinct modulo `n`; the
same holds for `i + j` odd. Right multiplication is left multiplication by commutativity. For
`n = 0` the type is empty and every clause holds.

**Checks.**
- The formula gives a commutative, half-idempotent quasigroup for `n = 0, …, 8`.
- For `n = 1` it is addition modulo `2`, with `0 ∘ 0 = 1 ∘ 1 = 0`.
- The tables of [G3, Example 1.3.1] (order four) and [G3, Example 1.3.4 (b)] (order six), shifted
  to `0, …, 2n − 1`, are commutative half-idempotent quasigroups.
- Negative control: addition modulo `4` is a commutative quasigroup but `1 + 1 = 2 ≠ 1 = 1 mod 2`,
  so it is not half-idempotent.

*Needs:* Mathlib `Finite.injective_iff_bijective`, `Nat.div_add_mod`.

### Examples

The midpoint quasigroups `(x + y)/2` of `ℤ/n` for odd `n`; the quasigroups of [G2, Example
1.2.2] of orders three and five; addition modulo `2` as the half-idempotent quasigroup of order
two used in [G3, Example 1.3.3].

### Dependencies

None outside Mathlib.

## Layer 3: Steiner quasigroups

The definition is `steinerTriples op`, the family of the sets `{x, y, x ∘ y}` for `x ≠ y`.

### 3.1 From a Steiner triple system to a Steiner quasigroup

**Theorem** (`exists_steinerQuasigroup_of_isSteinerTripleSystem`). For every Steiner triple
system `T` on a finite type there is an operation with `x ∘ x = x`, `x ∘ y = y ∘ x` and
`x ∘ (x ∘ y) = y` that is a quasigroup operation and satisfies `steinerTriples op = T`
[G4, Note 3.3.A].

*Route (proved here).* Put `x ∘ x = x`, and for `x ≠ y` let `x ∘ y` be the element of the unique
triple `t ∋ x, y` other than `x` and `y` (the opposite-vertex construction of [G4]). It is
commutative because the triple through `x, y` does not depend on the order. For `x ≠ y` put
`z = x ∘ y`; then `x ≠ z` and the unique triple through `x, z` is `t`, whose third element is `y`,
so `x ∘ z = y`; for `x = y` both sides are `x`. Then `y ↦ x ∘ y` is its own inverse, hence a
bijection, and `y ↦ y ∘ x` equals it. Every set `{x, y, x ∘ y}` with `x ≠ y` is the triple
through `x, y`, so `steinerTriples op ⊆ T`; conversely a triple `t ∈ T` has three elements, and
for two distinct `x, y ∈ t`, `t` is the triple through them, so `t = {x, y, x ∘ y}`.

**Checks.**
- Each of the `30` Steiner triple systems on `Fin 7` gives an operation with the three laws that
  is a quasigroup and whose `steinerTriples` is the system again.
- For the Fano triples of 1.1: `0 ∘ 1 = 3`, `0 ∘ 3 = 1`, `0 ∘ 0 = 0`.

*Needs:* nothing beyond Mathlib's `Finset.card_eq_three`.

### 3.2 From a Steiner quasigroup to a Steiner triple system

**Theorem** (`isSteinerTripleSystem_steinerTriples`). If `x ∘ x = x`, `x ∘ y = y ∘ x` and
`x ∘ (x ∘ y) = y` for all `x, y`, then `steinerTriples op` is a Steiner triple system
[G4, Note 3.3.B and Note 3.3.C].

*Route (proved here).* Let `x ≠ y` and `z = x ∘ y`. If `z = x`, then `y = x ∘ z = x ∘ x = x`, a
contradiction; if `z = y`, then by commutativity `x = y ∘ (y ∘ x) = y ∘ z = y ∘ y = y`, also a
contradiction. So `{x, y, z}` has three elements. In such a set any two distinct members multiply
to the third: `x ∘ y = z`, `x ∘ z = y`, and `y ∘ z = y ∘ (y ∘ x) = x`, with commutativity for the
other orders. Hence if `x ≠ y` both lie in a member `{a, b, a ∘ b}`, that member is
`{x, y, x ∘ y}`: the filter of the definition is the single set `{x, y, x ∘ y}`.

**Checks.**
- Exhaustive search over the idempotent commutative operations on `3`, `4` and `5` points: the law
  `x ∘ (x ∘ y) = y` holds for exactly one on three points (`x ∘ y` the third point) and for none
  on four or five points, matching Kirkman's theorem through 3.1.
- Negative control: the midpoint quasigroup of `ℤ/5` is idempotent and commutative, but
  `0 ∘ (0 ∘ 1) = 0 ∘ 3 = 4 ≠ 1`; its sets `{x, y, x ∘ y}` are ten distinct three-element sets on
  five points, containing `3 · 10 = 30` pairs counted with multiplicity, more than the `10` pairs
  of points, so some pair lies in two of them and they are not a Steiner triple system.

*Needs:* nothing beyond Mathlib.

### Examples

The Steiner quasigroup of the Fano plane, tabulated in [G4, p. 2]; on `Fin 3`, `x ∘ y = −x − y`
modulo `3`.

### Dependencies

Layer 1 (the definition).

## Layer 4: the Bose and Skolem constructions and Kirkman's theorem

The definitions are `boseTriples op` on `Q × Fin 3` and `skolemTriples n op` on
`Option (Fin (2 * n) × Fin 3)`, stated in 4.1 and 4.2.

### 4.1 The Bose construction

`boseTriples op` consists of `{(i, 0), (i, 1), (i, 2)}` for every `i : Q` and
`{(i, p), (j, p), (i ∘ j, p + 1)}` for `i ≠ j` and `p : Fin 3`. For a commutative operation the
second family is the sources' family indexed by `i < j`.

**Theorem** (`isSteinerTripleSystem_boseTriples`). If `op` is an idempotent commutative
quasigroup operation on a finite type `Q`, the Bose triples form a Steiner triple system on
`Q × Fin 3` [K, The Bose Construction, pp. 2–3, with proof; M, slides 11 and 13, with proof;
G2, Theorem 1.2.A].

*Route (proved here, following [K]).* Each set has three elements: the first kind has three
distinct second coordinates, and in the second `(i, p) ≠ (j, p)` and `(i ∘ j, p + 1)` has another
second coordinate. Covering: a pair `{(i, p), (i, q)}` lies in a set of the first kind; a pair
`{(i, p), (j, p)}` with `i ≠ j` lies in `{(i, p), (j, p), (i ∘ j, p + 1)}`; a pair with `i ≠ j` and
different second coordinates can be written `{(i, p), (j, p + 1)}` after exchanging the two
points, and with `k` the solution of `i ∘ k = j` (left multiplication is a bijection) it lies in
`{(i, p), (k, p), (j, p + 1)}`, which is of the second kind because `k ≠ i`: `i ∘ i = i ≠ j`.
Counting: with `m = |Q|` there are at most `m` sets of the first kind and, by commutativity, at
most `3 m (m − 1)/2` of the second, and `6 (m + 3 m (m − 1)/2) = 3m (3m − 1)`, the bound of 1.1
for `v = 3m`. Then 1.1 applies.

**Checks.**
- With the midpoint quasigroups of orders `1`, `3` and `5` the Bose triples are Steiner triple
  systems of orders `3`, `9` and `15` with `1`, `12` and `35` triples; for `Q` empty they are the
  empty system.
- Negative control: the commutative quasigroup of order five of [K, Example JK2] (elements
  `1, …, 5`, rows
  `1 5 4 3 2 / 5 4 3 2 1 / 4 3 2 1 5 / 3 2 1 5 4 / 2 1 5 4 3`) has `3 ∘ 3 = 2`, so it is not
  idempotent, and the conclusion fails: the pair `{(5, 0), (5, 1)}` lies in
  `{(5, 0), (5, 1), (5, 2)}` and in `{(3, 0), (5, 0), (5, 1)}`, since `3 ∘ 5 = 5`.

*Needs:* 1.1.

### 4.2 The Skolem construction

`skolemTriples n op` consists of `{(i, 0), (i, 1), (i, 2)}` for `i < n`;
`{∞, (j, p), (j − n, p + 1)}` for `n ≤ j < 2n` and `p : Fin 3`; and
`{(i, p), (j, p), (i ∘ j, p + 1)}` for `i ≠ j` and `p : Fin 3`.

**Theorem** (`isSteinerTripleSystem_skolemTriples`). If `op` is a commutative half-idempotent
quasigroup operation on `Fin (2 * n)`, the Skolem triples form a Steiner triple system on the
`6n + 1` points of `Option (Fin (2 * n) × Fin 3)` [K, The Skolem Construction, pp. 4–5, with
proof; M, slides 16, 18 and 19, with proof; G3, Theorem 1.3.A].

*Route (proved here, following [K]).* Each set has three elements, as in 4.1 (`∞` is not of the
form `(i, p)`). Covering:
- `{∞, (j, p)}`: for `n ≤ j` it lies in `{∞, (j, p), (j − n, p + 1)}`; for `j < n` it lies in
  `{∞, (j + n, p − 1), (j, p)}`.
- `{(i, p), (j, p)}` with `i ≠ j` lies in `{(i, p), (j, p), (i ∘ j, p + 1)}`.
- `{(i, p), (i, p + 1)}` (every pair of points with the same first coordinate has this form after
  exchanging the points): for `i < n` it lies in a set of the first kind. For `n ≤ i` let `l`
  solve `l ∘ i = i`; then `l ≠ i` because `i ∘ i = i − n ≠ i`, and the pair lies in
  `{(l, p), (i, p), (i, p + 1)}`.
- `{(i, p), (j, p + 1)}` with `i ≠ j` (every pair of points with different first and second
  coordinates has this form after exchanging the points): if `n ≤ i` and `j = i − n` it lies in
  `{∞, (i, p), (i − n, p + 1)}`. Otherwise let `x` solve `i ∘ x = j`; then `x ≠ i`, since
  `i ∘ i = i mod n` equals `i` when `i < n` and `i − n` when `n ≤ i`, and neither is `j`; the pair
  lies in `{(i, p), (x, p), (j, p + 1)}`.

Counting: at most `n` sets of the first kind, `3n` of the second, and by commutativity at most
`3 · 2n (2n − 1)/2` of the third, in total at most `6n² + n`, and `6 (6n² + n) = (6n + 1) · 6n`.
Then 1.1 applies.

**Checks.**
- With the formula of 2.3 the Skolem triples are Steiner triple systems of orders `1`, `7` and
  `13` (`n = 0, 1, 2`) with `0`, `7` and `26` triples; with the tables of [G3, Examples 1.3.1 and
  1.3.4 (b)] they are systems of orders `13` and `19`.
- For `n = 1` and addition modulo `2` the triples are `{(0,0), (0,1), (0,2)}`,
  `{∞, (1, p), (0, p + 1)}` for three `p`, and `{(0, p), (1, p), (1, p + 1)}` for three `p`, the
  system of [G3, Example 1.3.3] with `1, 2` written `0, 1`.
- Negative control: addition modulo `4` (`n = 2`) is a commutative quasigroup that is not
  half-idempotent (`1 + 1 = 2`), and the conclusion fails: `0 + 1 = 1`, so the pair
  `{(1, 0), (1, 1)}` lies in `{(1, 0), (1, 1), (1, 2)}` and in `{(0, 0), (1, 0), (1, 1)}`.

*Needs:* 1.1.

### 4.3 Kirkman's theorem

**Theorem** (`exists_isSteinerTripleSystem_iff`). A Steiner triple system on `Fin v` exists
exactly when `v = 0` or `v ≡ 1, 3 (mod 6)` [K, Theorem 1.1.3, p. 1, with proof; G1, Lemma 1.1.A
and Theorem 1.1.3; G3, Theorem 1.3.B]. The sources take the point set nonempty; for `v = 0` the
empty family is a Steiner triple system.

*Route (proved here).* Transport: if `e : α ≃ β` and `T` is a Steiner triple system on `α`, then
`T.image (fun t ↦ t.map e)` is one on `β`, because `t ↦ t.map e` is injective, preserves
cardinality, and `e x ∈ t.map e ↔ x ∈ t`, so the filters of the definition correspond bijectively.

Necessity. For `v ≤ 3`: `v = 2` is impossible, since the two points would lie in a
three-element subset of a two-element set, and `0, 1, 3` are admissible. For `v ≥ 4`, 1.2 makes
`T` a `2`-`(v, 3, 1)` design whose block type is the subtype of `T`, so
StronglyRegularGraphsAndDesigns 5.1 applies: its replication-number theorem at any point (there is
one, as `v ≥ 4`) gives
`r · 2 = v − 1` for `r = replication v 3 1`, so `v` is odd, `v = 2r + 1`;
and its block count gives `3 |T| = v r = (2r + 1) r` (the subtype of `T` has `|T|` elements). If `v ≡ 5 (mod 6)`, then
`r ≡ 2 (mod 3)` and `(2r + 1) r ≡ 5 · 2 ≡ 1 (mod 3)`, which is not divisible by three. So
`v ≡ 1, 3 (mod 6)`. ([K] gives the same argument by counting the triples through a point,
[M, slide 3] by the replication number and the block count.)

Sufficiency. For `v = 0` take `T = ∅`. For `v = 6n + 3`, 2.2 gives an idempotent commutative
quasigroup on `Fin (2n + 1)`, 4.1 a Steiner triple system on `Fin (2n + 1) × Fin 3`, which has
`6n + 3` elements, and transport along `Fintype.equivFinOfCardEq` moves it to `Fin v`. For
`v = 6n + 1`, 2.3 and 4.2 give one on `Option (Fin (2n) × Fin 3)`, which has `6n + 1` elements;
transport again.

**Checks.**
- Exhaustive search: Steiner triple systems on `v` points exist for `v = 0, 1, 3, 7, 9` and not
  for `v = 2, 4, 5, 6, 8, 10, 11`.
- The constructions of 4.1 and 4.2, with the operations of 2.2 and 2.3, give Steiner triple
  systems with `v (v − 1)/6` triples for all admissible `v ≤ 31`: `0, 3, 9, 15, 21, 27` (Bose) and
  `1, 7, 13, 19, 25, 31` (Skolem).

*Needs:* 1.2, 2.2, 2.3, 4.1, 4.2; StronglyRegularGraphsAndDesigns 5.1 (the replication number
and the block count); Mathlib `Fintype.equivFinOfCardEq`, `Nat.card_eq_fintype_card`,
`Fintype.card_coe`.

### 4.4 The Steiner triple system of order seven is unique

**Theorem** (`exists_equiv_of_isSteinerTripleSystem_seven`). If `T` and `T'` are Steiner triple
systems on finite types `α` and `β` with seven elements each, some `e : α ≃ β` maps the triples
of `T` onto those of `T'`.

*Route (proved here).* By 1.2 and StronglyRegularGraphsAndDesigns 5.1, as in 4.3, every point lies
on `replication 7 3 1 = 3` triples and `3 |T| = 7 · 3`, so `|T| = 7`. Label the points of `α`:
choose a triple `{a, b, c} ∈ T` (it exists, since `|T| = 7`) and let `D` be the other four points.
The two other triples through `a` contain neither `b` nor `c` (those pairs are used), so they are
`{a, d₁, d₂}`, `{a, d₃, d₄}` with `D = {d₁, d₂, d₃, d₄}`. The two other triples through `b`
split `D` into two pairs, neither `{d₁, d₂}` nor `{d₃, d₄}` (those pairs are used); after
exchanging the names `d₃, d₄` (which keeps the triples through `a`) they are `{b, d₁, d₃}`,
`{b, d₂, d₄}`. The two other triples through `c` split `D` into pairs avoiding the four pairs
used, so they are `{c, d₁, d₄}`, `{c, d₂, d₃}`. These seven triples are distinct members of `T`,
so they are all of `T`. Label the points of `β` in the same way from `T'`; the bijection sending
each label of `α` to the same label of `β` maps `T` onto `T'`.

**Checks.**
- Exhaustive search over the seven-element families of three-element subsets of `Fin 7`: exactly
  `30` are Steiner triple systems, and each is the image of the Fano triples of 1.1 under a
  permutation; the Fano plane has `5040/30 = 168` automorphisms.

*Needs:* 1.2; StronglyRegularGraphsAndDesigns 5.1 (the replication number and the block
count).

### Examples

The Bose system of order nine, with twelve triples [G2, Example 1.2.4; K, Example JK1]; the
Bose system of order fifteen built on the order-five quasigroup of [G2, Example 1.2.5]; the
Skolem systems of orders seven and nineteen [G3, Examples 1.3.3 and 1.3.4 (b)] and
thirteen [K, Example JK3].

### Dependencies

Layer 1 (1.1, 1.2), Layer 2 (2.2, 2.3); StronglyRegularGraphsAndDesigns 5.1.

## Scope and ownership

**Owned here.** Steiner triple systems as families of three-element sets on a type, the counting
criterion, the identification with `2`-`(v, 3, 1)` designs, quasigroup operations, the diagonal
parity of commutative quasigroups, idempotent and half-idempotent commutative quasigroups, the
Steiner quasigroup correspondence, the Bose and Skolem constructions, Kirkman's theorem and the
uniqueness of the system of order seven.

**Used from other roadmaps.** StronglyRegularGraphsAndDesigns owns `2`-designs: the definition
`Design.IsTwoDesign` (copied verbatim) and, in its 5.1, the replication number and the block
count, which 4.3 and 4.4 use through 1.2. Through 1.2, that roadmap's Gram identity and the rank
of the incidence matrix (from which it derives Fisher's inequality, also
LinearAlgebraMethodInCombinatorics 1.3) apply to the systems on four or more points built here,
and for the Fano plane its statements on symmetric designs, incidence-graph spectra and
projective planes apply; none of them is restated. DelsarteTheoryOfCodesAndDesigns and
AssociationSchemes treat the Fano plane as a design in the Johnson scheme `J(7, 3)`.
MathematicalStatisticsFoundations has a target on the Latin squares `(i, j) ↦ i + a j` of
`ZMod s` and their orthogonality for prime `s`; the quasigroup operations here are
arbitrary binary operations, and no orthogonality is treated.

**Not treated here.** Mutually orthogonal Latin squares and affine and projective planes beyond
the citations above; `λ`-fold, Mendelsohn and Kirkman (resolvable) triple systems; quasigroups
with holes, pairwise balanced designs and the `6n + 5` and Wilson constructions; cyclic Steiner
triple systems; the uniqueness of the system of order nine; the number of Steiner triple systems
of a given order; Steiner systems with larger blocks and Keevash's existence theorem.

**Related formal work.** The following public formal developments contain nearby material; none
proves the existence theorems, the constructions, the quasigroup correspondence or the uniqueness
in order seven. The definitions here are written independently: a filter of cardinality one
on pairs of points rather than a unique-existence statement or a structure over subsets of a
given size.
- facebookresearch/atlas-lean (commit `f99a5a5dc`):
  `MathlibExt/Combinatorics/SetFamily/IndependentSet.lean` defines
  `SetFamily.IsSteinerTripleSystem` (three-uniform, unique triple through each pair) with two
  projection lemmas;
  `WantedExt/Combinatorics/SteinerSystemExistenceErdosProblem722Wanted.lean` states Keevash's
  theorem without proof;
  `v1/Atlas/ProbabilisticMethodsInCombinatorics/code/Chapter10/SteinerTriple.lean` states
  counting bounds with `sorry`; `MathlibExt/Combinatorics/LatinSquare/Mann.lean` proves Mann's
  product criterion for orthogonal Latin squares.
- google-deepmind/formal-conjectures (commit `32b7067`):
  `FormalConjectures/Wikipedia/SteinerSystem.lean` defines `SteinerSystem t k n` on `Fin n`
  and checks the Fano plane as an
  `S(2, 3, 7)` by computation; `FormalConjecturesForMathlib/Combinatorics/LatinSquare.lean` defines
  Latin squares on `Fin n`.
- ericwang2004/combinatorial-designs-formalization (Wang and Uskuplu, commit `2f5c3f8`): balanced
  incomplete block designs, Fisher's inequality, the Kramer–Mesner and Bruck–Ryser–Chowla
  theorems; `CombinatorialDesign/Examples.lean` gives the Fano plane as a design.
- 1337isnot1337/solved-conjectures (commit `523f5e19`): `lean/Conjectures/SteinerSail*.lean` work
  with Steiner triple systems (`SteinerSail.System`) for a colouring problem.
- LeanPool/lean-pool (commit `c948577d`): `LeanPool/LatinQuarter/` (Richard Bean) defines Latin
  squares on `Fin n` (`LatinQuarter.IsLatin`: all rows and all columns bijective) and proves the
  quarter lower bound for their critical sets. `IsQuasigroupOp` here is the classical quasigroup
  condition for an operation on an arbitrary type, stated per element.
- In Isabelle, the Archive of Formal Proofs entry `Design_Theory` (Edmonds and Paulson) has a
  `steiner-system` locale for `t`-designs with `λ = 1`.

## Exact supplier contracts

### From Mathlib

- `Fintype.equivFinOfCardEq : Fintype.card α = n → α ≃ Fin n`
  (`Mathlib/Data/Fintype/EquivFin.lean`).
- `Finite.injective_iff_bijective : Injective f ↔ Bijective f` for `f : α → α`, `[Finite α]`
  (`Mathlib/Data/Fintype/Card.lean`).
- `Fintype.card_coe : Fintype.card s = s.card` for `s : Finset α`
  (`Mathlib/Data/Fintype/Card.lean`).
- `Finset.sum_comm`, `Finset.card_eq_sum_ones` and `Finset.card_eq_sum_card_fiberwise`, for the
  double counting of 1.1 and 2.1 (`Mathlib/Algebra/BigOperators/`).
- `Nat.card_eq_fintype_card : Nat.card α = Fintype.card α`
  (`Mathlib/SetTheory/Cardinal/Finite.lean`).
- `Finset.card_eq_three : #s = 3 ↔ ∃ x y z, x ≠ y ∧ x ≠ z ∧ y ≠ z ∧ s = {x, y, z}`
  (`Mathlib/Data/Finset/Card.lean`).
- `ZMod n` is `Fin n` for `n = k + 1` by definition (`Mathlib/Data/ZMod/Defs.lean`).

### From TauCetiRoadmap.StronglyRegularGraphsAndDesigns

- `Design.IsTwoDesign inc v k ℓ` (5.1), copied verbatim.
- The replication number (5.1): for `h : IsTwoDesign inc v k ℓ` and a point `p`,
  `Nat.card {l // inc p l} = replication v k ℓ ∧ replication v k ℓ * (k - 1) = ℓ * (v - 1)`.
- Counting blocks (5.1): for `h : IsTwoDesign inc v k ℓ`,
  `Nat.card L * k = v * replication v k ℓ`.

## References

- [K] J. Kettinger, *Design Theory Notes*, 8 September 2024,
  https://jakettinger.github.io/Expo/Design_Theory_Notes.pdf (Definition 1.1, Theorem 1.1.3,
  Exercise 1.1.4, Definition 1.2, the Bose and Skolem constructions with proofs, Examples JK1–JK3).
- [M] L. Moura, *Steiner Triple Systems*, course slides, University of Ottawa, Summer 2022,
  https://www.eecs.uottawa.ca/~lucia/courses/7160-17/slides/04SteinerTripleSystems.pdf (slide 3,
  necessary conditions; slide 10, the midpoint quasigroup; slides 11 and 13, the Bose construction
  with its verification; slides 14, 16, 18 and 19, the Skolem construction with its verification).
- [G1]–[G4] R. Gardner, class notes on C. C. Lindner and C. A. Rodger, *Design Theory*, 2nd ed.
  (CRC Press, 2008), East Tennessee State University,
  https://faculty.etsu.edu/gardnerr/Design-Theory/notes-Design-Theory-LR2.htm:
  [G1] §1.1 The Existence Problem (`Design-Theory-LR2-1-1.pdf`);
  [G2] §1.2 The Bose Construction (`Design-Theory-LR2-1-2.pdf`);
  [G3] §1.3 The Skolem Construction (`Design-Theory-LR2-1-3.pdf`);
  [G4] §3.3 Steiner Triple Systems Revisited (`Design-Theory-LR2-3-3.pdf`).
- E. J. Wang and E. Uskuplu, *Formalizing the Bruck–Ryser–Chowla theorem: combinatorial design
  theory in Lean*, Interactive Theorem Proving (ITP 2026), Leibniz International Proceedings in
Informatics, Article 19, https://doi.org/10.4230/LIPIcs.ITP.2026.19.
