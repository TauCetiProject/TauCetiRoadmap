# Roadmap: impartial games, Wythoff's game and octal periodicity

**Summary.** An impartial game here is a move relation on a type of positions with a height that
drops along every move (a progressively bounded game). Its Sprague–Grundy function assigns to each
position the least natural number that is not the value of one of its options; the positions of
value zero are the P-positions, from which the player to move loses under normal play. Misère
play, where the player who makes the last move loses, gets its own recursion. Heap games are
played on finite multisets of heaps, a move replacing one heap by at most two smaller heaps; Nim,
Lasker's Nim and the octal games (Kayles, Dawson's Kayles, the subtraction games) are heap games.

The headline theorems are:

- Wythoff's theorem: the P-positions of Wythoff's game are the pairs `(⌊nφ⌋, ⌊nφ²⌋)` and
  `(⌊nφ²⌋, ⌊nφ⌋)`, `n ≥ 0`, with `φ` the golden ratio;
- the additive periodicity of Wythoff's game: for each row `y` there are `p > 0` and `x₀` with
  `G(x + p, y) = G(x, y) + p` for all `x ≥ x₀`;
- the Guy–Smith periodicity theorem: for an octal game with `k` code digits, if
  `G(n + p) = G(n)` for `n₀ ≤ n < 2n₀ + p + k`, where `n₀ ≥ 1`, then `G(n + p) = G(n)` for every
  `n ≥ n₀`; with it, Kayles has period 12 from `n = 71` on and Dawson's Kayles has period 34
  from `n = 53` on, both starting points being the least possible;
- Bouton's theorem for misère Nim and Moore's theorem for `Nim_k`, in which a move lowers between
  one and `k` heaps.

Octal games without splitting moves, the subtraction games among them, have ultimately periodic
Grundy sequences with an explicit bound on preperiod plus period, and Lasker's Nim has the
explicit values `4k+1, 4k+2, 4k+4, 4k+3` on heaps `4k+1, …, 4k+4`.

The roadmap uses Rayleigh's theorem on complementary Beatty sequences from Mathlib. Pinned Mathlib
and Tau Ceti have no combinatorial game theory, so Layer 1 states the two foundational facts
that every later route uses: the characterization of the Grundy function and of the P-positions,
and the Sprague–Grundy theorem for heap games. Layer 2 treats Nim and its variants, Layer 3
Wythoff's game and Layer 4 the octal games.

## Conventions

- `G : ImpartialGame α` has a relation `G.Move y x`, read "one move leads from `x` to `y`", and a
  height `h : α → ℕ` with `h y < h x` whenever `G.Move y x`. An option of `x` is a `y` with
  `G.Move y x`; `x` is terminal if it has none. A position may have infinitely many options; the
  height bounds every play from `x` by `h x` moves.
- `G.grundy x` is the least `v ∈ ℕ` that is not `G.grundy y` for an option `y` of `x` (the mex of
  the options' values), defined by well-founded recursion. The normal-play P-positions are the
  positions with `G.grundy x = 0`.
- `G.IsMisereP x` holds when `x` has an option and no option `y` of `x` has `G.IsMisereP y`.
  Terminal positions are not misère P-positions.
- `nimSum m` is the bitwise exclusive or `^^^` of the elements of a multiset `m`, with
  `nimSum 0 = 0`.
- `heapGame R hR` plays on `Multiset ℕ`. A move picks `n ∈ m` and `a, b` with `R n a b`, and
  replaces `n` by `a` and `b`; a heap of size `0` stands for no heap. The hypothesis `hR` says
  `a < n` and `b < n`. For a heap game we write `g(n)` for the Grundy value of the one-heap
  position `{n}`, for every `n ≥ 0`; `g(0) = 0`.
- `nim` is the heap game with `R n a b ↔ a < n ∧ b = 0`; `lasker` adds the splits
  `R n a b` with `0 < a`, `0 < b`, `a + b = n`.
- An octal code `0.d₁d₂…d_k` is the list `[d₁, …, d_k] : List (Fin 8)`, with `k` its length.
  For `1 ≤ j ≤ k` write `d_j = ε₀ + 2ε₁ + 4ε₂`. The game `octal d` removes `j` tokens from one
  heap: the whole heap if `ε₀ = 1`, leaving one nonempty heap if `ε₁ = 1`, leaving two nonempty
  heaps if `ε₂ = 1`. A digit `0` allows no move, so `octal (d ++ [0]) = octal d`, and `k` may
  always be taken to be the index of the last nonzero digit, as in Siegel's statement of 4.1.
  Kayles is `octal [7, 7]` and Dawson's Kayles is `octal [0, 7]`. A subtraction
  game with subtraction set `S ⊆ {1, …, k}` is the code with `d_j = 3` for `j ∈ S` and `d_j = 0`
  otherwise.
- `mooreNim ι k`, for a finite type `ι` and `k ∈ ℕ`, plays on `x : ι → ℕ`; a move goes to
  `y ≤ x` with `y ≠ x` and `y i ≠ x i` for at most `k` indices. For `k = 0` there are no moves.
- `wythoff` plays on `(x, y) : ℕ × ℕ`; a move lowers one coordinate, or lowers both by the same
  positive amount. We write `G(x, y)` for `wythoff.grundy (x, y)` and call `{(x, y) : x ∈ ℕ}`
  row `y`. `φ = (1 + √5)/2` is `Real.goldenRatio`, and floors are natural-number floors `⌊·⌋₊`.

## Layer 1: the Grundy function and the Sprague–Grundy theorem

### 1.1 Characterization of the Grundy function and of the P-positions

`ImpartialGame.grundy_characterization`. For every impartial game `G` on `α`:

- a function `f : α → ℕ` equals `G.grundy` if and only if for every `x`, no option `y` of `x` has
  `f y = f x`, and every `v < f x` is `f y` for some option `y` of `x`;
- a set `P ⊆ α` equals `{x | G.grundy x = 0}` if and only if no move leads from a position of `P`
  to a position of `P`, and from every position outside `P` some move leads into `P`.

*Needs:* nothing beyond the definitions (`WellFounded.fix_eq`, `Nat.sInf_mem`, `Nat.sInf_le`).

Ferguson, Part I, §3.2 (definition, existence and uniqueness of the Sprague–Grundy function of a
progressively bounded graph). Route. Let `h` be a height of `G` and `O(x)` the set of values
`G.grundy y` over the options `y` of `x`. Unfolding the recursion, `G.grundy x = sInf (O(x))ᶜ`.
First, `G.grundy x ≤ h x` by strong induction on `h x`: every element of `O(x)` is at most
`h y < h x`, so `h x ∉ O(x)` and `sInf ≤ h x`. Hence `(O(x))ᶜ` is nonempty, `G.grundy x ∉ O(x)`,
and every smaller value lies in `O(x)`: the Grundy function has the mex property. Conversely, if
`f` has the mex property then `f x = G.grundy x` by strong induction on `h x`: the values of `f`
and of `G.grundy` on the options of `x` agree, and both `f x` and `G.grundy x` are the least
natural number outside that common set.

For the second item, the zero set `Z` of `G.grundy` admits no move inside it (an option of a
value-0 position has nonzero value) and is entered from every position outside it (a position of
positive value has an option of value `0`). If `P` has the same two properties, then
`x ∈ P ↔ G.grundy x = 0` by strong induction on `h x`: for `x ∈ P` every option lies outside `P`,
so it has nonzero value and `0 ∉ O(x)`; for `x ∉ P` some option lies in `P`, so it has value `0`
and `G.grundy x ≠ 0`.

Checks.

- A height with values in `ℕ` is needed, not only a well-founded move relation. Add to Nim a
  position `ω` with a move to every one-heap position `{n}`: the relation stays well-founded, but
  the options of `ω` take every value `n ∈ ℕ`, so no `f : α → ℕ` has the mex property at `ω` and
  the first item of 1.1 would fail.

### 1.2 The Sprague–Grundy theorem for heap games

`grundy_heapGame`. For every rule `R` with `R n a b → a < n ∧ b < n` and every finite multiset
`m` of heaps, `(heapGame R hR).grundy m = nimSum (m.map g)`, where `g(n)` is the value of `{n}`.

*Needs:* 1.1.

Ferguson, Part I, §4.2, Theorem 2, with the argument adapted to heaps. Route. Write `F(m)` for
`nimSum (m.map g)`; we show `grundy m = F(m)` by strong induction on the height
`∑_{a ∈ m} 3^a`, using the first item of 1.1 at `m` with the induction hypothesis on its
options. An option of `m` replaces some `n ∈ m` by `a, b` with `R n a b`, and has
`F = F(m) ^^^ g(n) ^^^ g(a) ^^^ g(b)`. The position `{a, b}` is an option of `{n}`, so by
induction its value is `g(a) ^^^ g(b)`; the values of the options of `{n}` are therefore exactly
the numbers `g(a) ^^^ g(b)` with `R n a b`. No option of `m` has `F` equal to `F(m)`, since that
would give `g(a) ^^^ g(b) = g(n)`, the value of an option of `{n}` equal to `g(n)`. For
`v < F(m)` let `t = v ^^^ F(m)` and let `2^i` be its highest bit. Since `v < F(m)`, bit `i` of
`F(m)` is `1`, so some `n ∈ m` has bit `i` of `g(n)` equal to `1`, and then `t ^^^ g(n) < g(n)`
(the two agree above bit `i` and differ there). By the mex property of `{n}` some `a, b` with
`R n a b` have `g(a) ^^^ g(b) = t ^^^ g(n)`, and the corresponding option of `m` has `F = v`.

### Examples

- For Nim, `g(n) = n` (the options of `{n}` are the `{a, 0}` with `a < n`), so the position
  `{3, 5, 6}` has value `3 ^^^ 5 ^^^ 6 = 0`: it is a P-position.
- Bouton's theorem for Nim under normal play, `nim.grundy m = 0 ↔ nimSum m = 0`, is 1.2 for
  `nim` together with `g(n) = n`.

### Dependencies

1.1 uses only the definitions. 1.2 uses 1.1.

## Layer 2: Nim under misère play, Moore's Nim and Lasker's Nim

### 2.1 Bouton's theorem for misère Nim

`nim_isMisereP_iff`. A Nim position `m` is a misère P-position if and only if either some heap has
at least two tokens and `nimSum m = 0`, or every heap has at most one token and the number of
one-token heaps is odd.

*Needs:* nothing beyond the definitions (`WellFounded.fix_eq`).

Ferguson, Part I, §2.5 (Bouton's strategy for misère Nim). Route. Unfolding the recursion,
`IsMisereP m` holds iff `m` has an option and no option of `m` satisfies `IsMisereP`. Let `Q` be
the set described on the right. By strong induction on the height it suffices to show: every
position of `Q` has an option; no option of a position of `Q` lies in `Q`; every non-terminal
position outside `Q` has an option in `Q`. A Nim option replaces a heap `a ≥ 1` by `b < a`
(adding an empty heap), and changes the nim-sum by `a ^^^ b ≠ 0`. A position is terminal iff all
heaps are empty.

- Positions of `Q` have an option: the first kind has a heap of size at least `2`, the second a
  heap of size `1`.
- If exactly one heap `a` has `a ≥ 2`, the nim-sum is at least `2`: the other heaps only affect
  bit `0`, and `a` has a nonzero bit above bit `0`. So a position of the first kind has at least
  two heaps of size at least `2`; each option keeps one of them and has nonzero nim-sum, so it is
  of neither kind. An option of a position of the second kind empties a heap of size `1`; it has
  an even number of one-token heaps and no larger heap, so it is of neither kind.
- Let `m ∉ Q` be non-terminal. If every heap has at most one token, the number of one-token heaps
  is even and positive; emptying one of them gives a position of the second kind. If exactly one
  heap `a` has `a ≥ 2`, replace it by `0` or by `1` so that the number of one-token heaps becomes
  odd: a position of the second kind. If at least two heaps have size at least `2`, then
  `s = nimSum m ≠ 0`; let `2^i` be the highest bit of `s` and `a` a heap with bit `i` set; then
  `a ^^^ s < a`, and replacing `a` by `a ^^^ s` gives nim-sum `0` and keeps a heap of size at
  least `2`: a position of the first kind.

Checks.

- Misère and normal play differ: `{1, 1}` has nim-sum `0`, so it is a normal-play P-position, but
  it is not a misère P-position (taking one token leaves `{1, 0}`, a misère P-position).

### 2.2 Moore's theorem for `Nim_k`

`mooreNim_grundy_eq_zero_iff`. For every finite `ι`, every `k ∈ ℕ` and every `x : ι → ℕ`,
`(mooreNim ι k).grundy x = 0` if and only if for every bit position `j`, the number of `i` with bit
`j` of `x i` equal to `1` is divisible by `k + 1`.

*Needs:* 1.1.

Ferguson, Part I, §2.6, Exercise 7 (statement; Moore 1910). (Proved here.) Route. By the second
item of 1.1 it suffices to show that the set `P` described on the right admits no move inside it
and is entered from every position outside it.

- No move inside `P`. Let `x ∈ P` and `y` an option. Let `j` be the highest bit position at which
  some `y i` differs from `x i`. Each such `i` has `y i < x i` and the same bits above `j`, so bit
  `j` drops from `1` to `0`. The count in column `j` drops by a number between `1` and `k`, so it
  is no longer divisible by `k + 1` and `y ∉ P`.
- A move into `P`. Let `x ∉ P`. Process the bit positions from the highest one where some `x i`
  is nonzero down to `0`, keeping a set `T` of changed indices with `|T| ≤ k`; above the current
  position, every changed heap has already dropped (its highest changed bit went from `1` to
  `0`), so its lower bits are free. At position `j`, let `u` be the number of unchanged `i` with
  bit `j` of `x i` equal to `1`, `r ∈ {0, …, k}` with `u + r ≡ 0 (mod k + 1)`, and `q = u mod
  (k + 1)`. If `r ≤ |T|`, set bit `j` to `1` in `r` heaps of `T` and to `0` in the others. If
  `r > |T|`, then `q = k + 1 − r ≥ 1`: clear bit `j` in `q` unchanged heaps having it, add them to
  `T` (they drop at bit `j`), and set bit `j` to `0` in the old heaps of `T`; now
  `|T| + q ≤ k`. Every column count becomes divisible by `k + 1`. At the highest position whose
  count is not divisible, `T` is empty and `r > 0`, so at least one heap changes. The result `y`
  satisfies `y ≤ x`, `y ≠ x`, changes at most `k` heaps, and lies in `P`.

Checks.

- In `mooreNim (Fin 3) 2` the position `(1, 1, 1)` has three `1`s in bit `0`, so it is a
  P-position; in ordinary Nim (`k = 1`) its nim-sum is `1`, and it is not.

### 2.3 Lasker's Nim

`lasker_grundy`. For every `k ≥ 0`, the one-heap values of Lasker's Nim are
`g(4k+1) = 4k+1`, `g(4k+2) = 4k+2`, `g(4k+3) = 4k+4` and `g(4k+4) = 4k+3`.

*Needs:* 1.1, 1.2.

Ferguson, Part I, §4.4, item 1, with proof. Route. By 1.2 the option `{a, b}` of `{n}` has value
`g(a) ^^^ g(b)` (with `g(0) = 0`), so by the first item of 1.1, `g(n)` is the mex of the
`g(a)` for `a < n` and of the `g(a) ^^^ g(b)` for `a, b ≥ 1` with `a + b = n`. Let `f` be the
claimed function, with `f(0) = 0`; it maps each block `{4i+1, …, 4i+4}` onto itself, and its
residue mod `4` is `1, 2, 0, 3` on the residues `1, 2, 3, 0` of the argument (for arguments
`≥ 1`). By strong induction on `n` assume `g = f` below `n`. The single-heap options of `{n}`
give the values `f(0), …, f(n − 1)`, which are `{0, …, n − 1}` for `n ≡ 1, 2, 3 (mod 4)` and
`{0, …, n − 2} ∪ {n}` for `n ≡ 0 (mod 4)`. For a split `a + b = n`, the last two bits of
`f(a) ^^^ f(b)` are the exclusive or of the residues. For `n ≡ 1` the residue pairs give an even
value; for `n ≡ 2` a value that is odd or divisible by `4`; for `n ≡ 3` an odd value, and the
split `(n − 1, 1)` gives `(n − 1) ^^^ 1 = n`; for `n ≡ 0` a value that is even or `≡ 1 (mod 4)`.
In each case the mex is `f(n)`.

### Examples

- Ferguson's position: heaps `2, 5, 7` of Lasker's Nim have values `2, 5, 8` and nim-sum `15`;
  splitting `7` into `1` and `6` (values `1` and `6`, combined value `7`) gives total value `0`.

### Dependencies

2.1 uses the definitions only. 2.2 uses 1.1. 2.3 uses 1.1 and 1.2.

## Layer 3: Wythoff's game

### 3.1 Wythoff's theorem

`wythoff_grundy_eq_zero_iff`. `G(x, y) = 0` if and only if there is `n ∈ ℕ` with
`(x, y) = (⌊nφ⌋₊, ⌊nφ²⌋₊)` or `(x, y) = (⌊nφ²⌋₊, ⌊nφ⌋₊)`.

*Needs:* 1.1; from Mathlib `Irrational.beattySeq_symmDiff_beattySeq_pos`,
`Real.holderConjugate_iff`, `Real.goldenRatio_irrational`, `Real.one_lt_goldenRatio`,
`Real.goldenRatio_sq`.

Duchêne, Fraenkel, Gurvich, Ho, Kimberling and Larsson, *Wythoff visions*, Theorem 2 (Wythoff
1907). Route. Put `A n = ⌊nφ⌋₊` and `B n = ⌊nφ²⌋₊`. Since `φ² = φ + 1`, `B n = A n + n`. Since
`φ > 1`, `A` is strictly increasing, hence so is `B`, and `A n ≥ 1` for `n ≥ 1`. Since
`φ⁻¹ + (φ²)⁻¹ = (φ + 1)/φ² = 1`, `φ` and `φ²` are Hölder conjugate, and Rayleigh's theorem in
Mathlib says that every positive integer is `A n` or `B n` for exactly one of the two sequences and
some `n ≥ 1`, which is unique by monotonicity. Let `P` be the set on the right; by the second item
of 1.1 it suffices to show:

- No move inside `P`. A move along a row or a column keeps one coordinate `v`. If `v ≥ 1`, the
  pair of `P` having `v` in that place is unique, and if `v = 0` it is `(0, 0)`; so the move would
  stay at the same position. A diagonal move keeps `y − x`, which is `n` on `(A n, B n)` and `−n`
  on `(B n, A n)`; the position of `P` with a given value of `y − x` is unique.
- A move into `P`. Let `(x, y) ∉ P`; by symmetry `x ≤ y`. If `x = 0`, move to `(0, 0)`. Otherwise
  `x = B n` or `x = A n` with `n ≥ 1`. If `x = B n`, lower `y` to `A n < B n ≤ y`. If `x = A n`
  and `y > B n`, lower `y` to `B n`. If `x = A n` and `y < B n`, then `d = y − x < n`, so
  `A d < A n` and the diagonal move by `x − A d` leads to `(A d, A d + d) = (A d, B d)`.

### 3.2 Row bounds

`wythoff_grundy_bounds`. For all `x, y`, `x ≤ G(x, y) + 2y` and `G(x, y) ≤ x + y`.

*Needs:* 1.1.

Landman, Lemmas 1 and 2. Route. Upper bound by strong induction on `x + y`: the options have
values at most `x + y − 1`, and the mex of a set of numbers below `x + y` is at most `x + y`.
Lower bound: suppose `v = G(x, y)` and `v + 2y < x`. Values in a row are distinct (each position
of a row is an option of the later ones). Since `v` is not the value of an option, no `x' < x`
has `G(x', y) = v`. At most `v` of the `x' < x` have `G(x', y) < v`. If `G(x', y) > v`, some
option of `(x', y)` has value `v`; it is not in row `y`, so it is `(x', y')` with `y' < y` or
`(x' − i, y − i)` with `i ≥ 1`. In each row `y' < y` the value `v` occurs at most once, at some
`c`, and `(c, y')` serves only `x' = c` and `x' = c + y − y'`; so at most `2y` values of `x'`
are of this kind. Then `x ≤ v + 2y`, a contradiction.

Checks.

- Both bounds are attained: `G(1, 1) = 2 = 1 + 1` and `G(2, 1) = 0`, with `2 = 0 + 2·1`.

### 3.3 Additive periodicity of the rows

`wythoff_row_additivelyPeriodic`. For every `y` there are `x₀` and `p > 0` with
`G(x + p, y) = G(x, y) + p` for all `x ≥ x₀`.

*Needs:* 1.1, 3.2; from Mathlib `Finite.exists_ne_map_eq_of_infinite` (pigeonhole).

Dress, Flammenkamp and Pink (1999); the finite-state argument of Landman, §3, and of *Wythoff
visions*, §6.1. (Proved here.) Route, by strong induction on `y`. Row `0`: the options of `(x, 0)`
are the `(x', 0)` with `x' < x`, so `G(x, 0) = x` by induction on `x` and `p = 1` works. For
`y ≥ 1`, the induction hypothesis gives, for each `y' < y`, a period `p_{y'}` from some
`x_{y'}`; with `Π` the product of the `p_{y'}` and `X` the largest `x_{y'}`,
`G(x + tΠ, y') = G(x, y') + tΠ` for all `y' < y`, `x ≥ X` and `t ∈ ℕ`. For every `x` put
`H(x) = G(x, y) + 2y − x`, an integer in `[0, 3y]` by 3.2, and let `C(x)` be the set of integers
`G(x, y') − x + 2y` (`y' < y`) and `G(x − i, y − i) − x + 2y` (`1 ≤ i ≤ y`). For `x ≥ X + y`,
`C(x)` depends only on `x mod Π`.

By the first item of 1.1, `G(x, y)` is the least number not among the values of the row options
`(x', y)`, `x' < x`, of the column options and of the diagonal options. By 3.2 this least number
is at least `x − 2y`, so it is the least `v ≥ x − 2y` outside that set, and a row option can only
have a value `≥ x − 2y` if `x' + y ≥ x − 2y`. Hence, for `x ≥ x₁ = max(3y, X + y)`, `H(x)` is
the least `u ≥ 0` that is neither `H(x') + x' − x` for `x − 3y ≤ x' < x` nor in `C(x)`. The
state `σ(x) = (x mod Π, H(x − 1), …, H(x − 3y))` takes finitely many values; `H(x)` is a
function of `σ(x)`, and `σ(x + 1)` is a function of `σ(x)` and `H(x)`. By pigeonhole there are
`x₁ ≤ a < b` with `σ(a) = σ(b)`. Then `p = b − a > 0` is a multiple of `Π`, and by induction on
`x ≥ a`, `σ(x + p) = σ(x)`; so `H(x + p) = H(x)` for all `x ≥ a − 3y`, which is
`G(x + p, y) = G(x, y) + p`.

### Examples

- The P-positions with `n ≤ 4` are `(0, 0)`, `(1, 2)`, `(3, 5)`, `(4, 7)`, `(6, 10)` and their
  transposes.
- Row `1` begins `1, 2, 0, 4, 5, 3, 7, 8, 6, …` and satisfies `G(x + 3, 1) = G(x, 1) + 3` from
  `x = 0` on; row `3` begins `3, 4, 5, 6, 2, 0, 1, 9, 10, 12, 8, 7, …`.

### Dependencies

3.1 uses 1.1 and Mathlib's Rayleigh theorem. 3.2 uses 1.1. 3.3 uses 1.1 and 3.2.

## Layer 4: octal games

In this layer `g(n)` is the value of `{n}` in `octal d`. By 1.2 the option of `{n}` that removes
`j` tokens and leaves `a` and `b` (with `a = b = 0`, or `a > 0 = b`, or `a, b > 0`, according to
the digit) has value `g(a) ^^^ g(b)`, and by the first item of 1.1, `g(n)` is the mex of these
values.

### 4.1 The Guy–Smith periodicity theorem

`octal_periodicity`. Let `d` be an octal code with `k` digits, `n₀ ≥ 1` and `p ∈ ℕ`. If
`g(n + p) = g(n)` for all `n` with `n₀ ≤ n < 2n₀ + p + k`, then `g(n + p) = g(n)` for all
`n ≥ n₀`.

*Needs:* 1.1, 1.2.

Siegel, *Misère games and misère quotients*, Theorem 2.4, with proof. Route, by strong induction
on `n`; the range below `2n₀ + p + k` is the hypothesis. Let `n ≥ 2n₀ + p + k`. An option of
`{n + p}` leaves `a + b = n + p − j ≥ 2n₀ + 2p`; order it so that `b ≥ a`, hence `b ≥ n₀ + p`.
Then `n₀ ≤ b − p < n`, so `g(b − p) = g(b)` by induction, and since `b − p ≥ 1` the option of
`{n}` removing the same `j` and leaving `a` and `b − p` is a move of the same kind, with the same
value. Conversely an option of `{n}` leaves `a + b ≥ n − k ≥ 2n₀ + p` with `b ≥ a`, so
`n₀ ≤ b < n`, `g(b + p) = g(b)`, and the option of `{n + p}` leaving `a` and `b + p` has the same
value. The two option-value sets agree, so `g(n + p) = g(n)`.

Checks.

- The hypothesis `n₀ ≥ 1` is needed. For the code `0.4` (`d = [4]`, `k = 1`), `g(0), …, g(3)` are
  `0, 0, 0, 1`. With `n₀ = 0` and `p = 1` the hypothesis asks `g(1) = g(0)` and `g(2) = g(1)`,
  which hold, but `g(3) ≠ g(2)`.

### 4.2 Octal games without splitting

`octal_eventuallyPeriodic_of_lt_four`. If every digit of `d` is less than `4`, there are `n₀` and
`p > 0` with `n₀ + p ≤ (k + 1)^k + 1` and `g(n + p) = g(n)` for all `n ≥ n₀`.

*Needs:* 1.1, 1.2; from Mathlib `Fintype.exists_ne_map_eq_of_card_lt` (pigeonhole).

(Proved here.) Route. No digit has `ε₂ = 1`, so the options of `{n}` are `{0, 0}` (when `n = j`
and `ε₀ = 1`) and `{n − j, 0}` (when `j < n` and `ε₁ = 1`): at most one for each `j`, so
`g(n) ≤ k` for all `n`. For `n ≥ k + 1` only the second kind occurs, and `g(n)` is the mex of
the `g(n − j)` over the `j` whose digit has `ε₁ = 1`: a function of the window
`W(n) = (g(n − 1), …, g(n − k))`, which takes at most `(k + 1)^k` values. Among the
`(k + 1)^k + 1` indices `k + 1 ≤ n ≤ k + 1 + (k + 1)^k` two have equal windows, `W(a) = W(b)`
with `a < b`. Put `p = b − a` and `n₀ = a − k`; then `n₀ + p = b − k ≤ (k + 1)^k + 1`, the window
equality gives `g(n + p) = g(n)` for `n₀ ≤ n < a`, and by induction on `n ≥ a`,
`W(n + p) = W(n)` and so `g(n + p) = g(n)`.

Checks.

- The subtraction game with `S = {1, 2, 3}` (`d = [3, 3, 3]`) has `g(n) = n mod 4`: `n₀ = 0` and
  `p = 4`, within the bound `4^3 + 1 = 65`.

### 4.3 Kayles

`kayles_periodic`. For Kayles (`d = [7, 7]`): `g(n + 12) = g(n)` for all `n ≥ 71`;
`g(82) ≠ g(70)`; and every `p > 0` with `g(n + p) = g(n)` for all large `n` is a multiple of `12`.

*Needs:* 1.1, 1.2, 4.1; from Mathlib `Nat.gcd_rec`.

Siegel, Lecture 2, examples after Theorem 2.4; Ferguson, Part I, §4.4, item 2 and Table 4.1.
Route. The values `g(n)` are determined by the mex recursion above; computing them for `n ≤ 167`
and applying 4.1 with `n₀ = 71`, `p = 12`, `k = 2` (which needs `71 ≤ n < 156`) gives the first
claim; `g(70) = 6` and `g(82) = 2`. If `p` is an eventual period, so is `q = gcd(p, 12)`: if
`r < s` are eventual periods then so is `s − r`, since `g(n + s − r) = g(n + s) = g(n)` for large
`n`; hence so is `s % r` for `r > 0`, and Euclid's recursion `Nat.gcd_rec` reaches
`gcd(p, 12)`. The block `g(71), …, g(82)` is `7, 4, 1, 2, 8, 1, 4, 7, 2, 1, 8, 2`, and for
each proper divisor `q` of `12` it has `g(71 + q) ≠ g(71)`; by the first claim this repeats
every `12` steps, so `q = 12`.

### 4.4 Dawson's Kayles

`dawsonKayles_periodic`. For Dawson's Kayles (`d = [0, 7]`): `g(n + 34) = g(n)` for all
`n ≥ 53`; `g(86) ≠ g(52)`; and every `p > 0` with `g(n + p) = g(n)` for all large `n` is a
multiple of `34`.

*Needs:* 1.1, 1.2, 4.1; from Mathlib `Nat.gcd_rec`.

Siegel, Lecture 2, Figure 4 and the examples after Theorem 2.4. Route. As for 4.3: compute `g(n)`
for `n ≤ 175` and apply 4.1 with `n₀ = 53`, `p = 34`, `k = 2` (which needs `53 ≤ n < 142`);
`g(52) = 2` and `g(86) = 9`. For the proper divisors `q = 1, 2, 17` of `34` the witnesses are
`g(55) ≠ g(54)`, `g(55) ≠ g(53)` and `g(70) ≠ g(53)`.

### Examples

- Kayles begins `0, 1, 2, 3, 1, 4, 3, 2, 1, 4, 2, 6, 4, 1, 2, 7`; Dawson's Kayles begins
  `0, 0, 1, 1, 2, 0, 3, 1, 1, 0, 3, 3, 2, 2, 4, 0` (Siegel's Figure 4).

### Dependencies

4.1 and 4.2 use 1.1 and 1.2. 4.3 and 4.4 use 1.1, 1.2 and 4.1.

## Scope and ownership

This roadmap owns impartial games given by a progressively bounded move relation, their Grundy
function and misère P-positions, heap games on multisets, Nim, Lasker's Nim, Moore's `Nim_k`,
octal games and Wythoff's game, with the theorems above. Layer 1 is the foundation: the
characterization 1.1 and the heap form 1.2 of the Sprague–Grundy theorem are what every route of
Layers 2 to 4 rests on. Mathlib supplies Rayleigh's theorem on Beatty sequences and the golden
ratio. Pinned Mathlib, pinned Tau Ceti and the roadmaps on main have no impartial games, Grundy
functions or nim-sums of games.

Not treated here: partizan games, surreal numbers and the Conway group; misère quotients;
Hackenbush and its colon principle; the arithmetic of nimbers; loopy games; Wythoff's game on
more than two heaps.

**Prior formalization.** Several public Lean developments contain parts of Layer 1 and
variants of Layers 2 and 3, in other settings; none of them has Wythoff's theorem for the
classical game, Bouton's theorem for misère Nim, Moore's theorem, Lasker's Nim, the periodicity
of octal games or of Wythoff's rows.

- [combinatorial-games](https://github.com/vihdzp/combinatorial-games) (Violeta Hernández
  Palacios, Fox Thomson, Julia Markus Himmel, Junyan Xu and others; Apache-2.0; read at commit
  `2e1ece3`), the maintained successor of Mathlib's combinatorial game theory. Games are the type
  `IGame` of well-founded two-sided games, with values in the nimbers. `IGame.grundy_add`
  (`CombinatorialGames/Game/Impartial/Grundy.lean`) is the Sprague–Grundy theorem for sums of
  impartial games at full generality, and `IGame.nim_grundy_equiv` says every impartial game is
  equivalent to Nim on its Grundy value; together they contain 1.2. `GameGraph`
  (`CombinatorialGames/Game/Graph.lean`) turns move functions on a type into games. The library
  is not a dependency of Tau Ceti; 1.1 and 1.2 restate what the routes need for the move-relation
  games of this roadmap.
- [atlas-lean](https://github.com/facebookresearch/atlas-lean) (Meta; Apache-2.0 with a notice
  restricting use for machine-learning models; read at commit `f99a5a5dc`).
  `MathlibExt/GameTheory/SpragueGrundy.lean`: `sprague_grundy`, every game with finite move
  sets and a natural-number rank is equivalent to a Nim heap, where equivalence means that
  adding either game to any third game gives the same outcome.
  `MathlibExt/GameTheory/ImpartialAcyclicGame.lean`: `pPositions_unique`, uniqueness of a set
  of positions that no move stays inside and that every outside position can enter, for a well-founded move relation (the uniqueness half of the second
  item of 1.1). `MathlibExt/GameTheory/BoutonNim.lean`: `bouton_nim_p_positions`, Bouton's
  theorem for normal-play Nim. `MathlibExt/Combinatorics/WythoffTerminalOnePPositions.lean`:
  `wythoffTerminal_one_pPositions`, the P-positions of the variant of Wythoff's game whose
  positions with `x + y ≤ 1` are terminal; `MathlibExt/Combinatorics/WythoffMexGoldenRatio.lean`:
  `wythoffMex_floor_goldenRatio`, the golden-ratio form up to a bounded error of the P-positions
  of the variants with `x + y ≤ ℓ` terminal, for `ℓ ≥ 1`. The classical game (`ℓ = 0`) is not
  covered; neither are misère Nim (only misère games on a cube, `MisereCubeFaceNim.lean`),
  octal periodicity or Wythoff's rows.
- [math-proof/lemma](https://github.com/math-proof/lemma) (read at commit `eb705e14d`):
  `Theorem/GameTheory/SpragueGrundy/Part4.lean`, `sprague_grundy` and `isP_sum_iff`, in the same
  finite setting.
- [lean-pool](https://github.com/LeanPool/lean-pool) (Apache-2.0; read at commit `c948577d`),
  `LeanPool/MisereGames`, by Tomasz Maciosowski and Alfie Davies, with its source
  [misere-games](https://github.com/t4ccer/misere-games) (read at commit `be55ed5`): misère game
  forms, misère universes and quotients, and Hackenbush rulesets; no theorem on misère Nim.
- [theorem-atlas](https://github.com/FawadHa1der/theorem-atlas) (read at commit `28bb3f095`):
  a predicate for misère Nim positions and finite checks of it (`isMisereWin`,
  `misere_nim_endgame_parity_inversion`), not a general theorem.

## Exact supplier contracts

### From Mathlib

- `Irrational.beattySeq_symmDiff_beattySeq_pos` (`Mathlib/NumberTheory/Rayleigh.lean`): for
  `r.HolderConjugate s` and `Irrational r`,
  `{beattySeq r k | k > 0} ∆ {beattySeq s k | k > 0} = {n | 0 < n}`, with
  `beattySeq r k = ⌊k * r⌋` in `ℤ`.
- `Real.holderConjugate_iff` (`Mathlib/Basic/Real/ConjExponents.lean`):
  `p.HolderConjugate q ↔ 1 < p ∧ p⁻¹ + q⁻¹ = 1`.
- `Real.goldenRatio_irrational`, `Real.one_lt_goldenRatio`, `Real.goldenRatio_sq`
  (`φ ^ 2 = φ + 1`) (`Mathlib/NumberTheory/Real/GoldenRatio.lean`).
- `WellFounded.fix_eq` (core): the unfolding equation of well-founded recursion.
- `Nat.sInf_mem` (`s.Nonempty → sInf s ∈ s`) and `Nat.sInf_le` (`m ∈ s → sInf s ≤ m`), for
  `s : Set ℕ`.
- `Finite.exists_ne_map_eq_of_infinite` (`[Infinite α] [Finite β] (f : α → β) : ∃ x y, x ≠ y ∧
  f x = f y`) and `Fintype.exists_ne_map_eq_of_card_lt` (the same when
  `Fintype.card β < Fintype.card α`) (`Mathlib/Data/Fintype/Pigeonhole.lean`): pigeonhole.
- `Nat.gcd_rec` (core): `Nat.gcd m n = Nat.gcd (n % m) m`.

### From Tau Ceti

Nothing is used: pinned Tau Ceti has no impartial games, Grundy functions or Beatty sequences.

## References

- T. S. Ferguson, *Game Theory, Part I: Impartial Combinatorial Games*, class notes for Math
  167, UCLA, Fall 2000,
  [PDF](https://www.cs.cmu.edu/afs/cs/academic/class/15859-f01/www/notes/comb.pdf): §2.5 (misère
  Nim), §2.6 Exercise 7 (Moore's `Nim_k`), §§3.1–3.2 (progressively bounded graphs, the
  Sprague–Grundy function), §4.2 Theorem 2, §4.4 (Lasker's Nim, Kayles, Table 4.1, Dawson's
  chess).
- A. N. Siegel, *Misère games and misère quotients*, lecture notes,
  [arXiv:math/0612616v2](https://arxiv.org/abs/math/0612616v2): Lecture 2, Definition 2.3 (octal
  codes), Theorem 2.4 (Guy–Smith periodicity theorem) with its proof, Figure 4 (Dawson's Kayles).
- E. Duchêne, A. S. Fraenkel, V. Gurvich, N. B. Ho, C. Kimberling and U. Larsson, Wythoff
  visions, in *Games of No Chance 5*, MSRI Publications 70 (2017),
  [PDF](https://library.slmath.org/books/Book70/files/1002.pdf): Theorems 1 and 2, §6.1.
- H. A. Landman, A simple FSM-based proof of the additive periodicity of the Sprague–Grundy
  function of Wythoff's game, in *More Games of No Chance*, MSRI Publications 42 (2002),
  383–386, [PDF](https://library.slmath.org/books/Book42/files/landman.pdf): Lemmas 1 and 2, §3.
