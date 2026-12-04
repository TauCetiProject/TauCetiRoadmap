# Roadmap: Macaulay's theorem on Hilbert functions

**Summary.** This roadmap builds the classical theory of the possible Hilbert functions of a
standard graded algebra `k[x_1, …, x_n]/I`, for a field `k` and a homogeneous ideal `I`. The
Hilbert function sends `d` to the dimension of the degree-`d` part of the quotient. Its numerical
language is the Macaulay expansion `a = C(m_d, d) + C(m_{d-1}, d-1) + ⋯ + C(m_δ, δ)` of a natural
number `a ≥ 1` in degree `d ≥ 1` (`m_d > ⋯ > m_δ ≥ δ ≥ 1`), which exists and is unique, and the
two operators read off from it: `a^⟨d⟩`, which raises every binomial by one in both entries, and
`a_⟨d⟩`, which lowers every top entry by one. Its combinatorial language is the lexicographic
order on monomials, in which the first variable is the largest.

The headline theorems are these.

- *Macaulay's theorem.* For every homogeneous ideal there is exactly one lex ideal (a monomial
  ideal whose monomials of each degree form an initial segment of the lexicographic order) with
  the same Hilbert function. A function `h : ℕ → ℕ` is the Hilbert function of a quotient by a proper homogeneous ideal of
  the polynomial ring in `n` variables if and only if `h(0) = 1`, `h(1) ≤ n` and
  `h(i + 1) ≤ h(i)^⟨i⟩` for all `i ≥ 1` (an O-sequence with `h(1) ≤ n`). Its forward half is
  Macaulay's bound `H(d + 1) ≤ H(d)^⟨d⟩`.
- *The Clements–Lindström theorem.* For bounds `e_1 ≤ e_2 ≤ ⋯ ≤ e_n` on the exponents of
  `x_1 > x_2 > ⋯ > x_n` (infinite bounds allowed),
  among the sets of monomials of degree `d` with exponents below the bounds, a lexicographic
  initial segment of a given size has the fewest products with the variables that stay below the
  bounds. With no bounds this is Macaulay's combinatorial theorem.
- *Green's hyperplane restriction theorem.* Over an infinite field, a general linear form `ℓ`
  satisfies `H_{I+(ℓ)}(d) ≤ H_I(d)_⟨d⟩` for `d ≥ 1`.
- *Gotzmann's representation theorem.* For every homogeneous ideal there is exactly one weakly
  decreasing list `a_1 ≥ ⋯ ≥ a_s ≥ 0` with
  `H(d) = C(d + a_1, a_1) + C(d + a_2 − 1, a_2) + ⋯ + C(d + a_s − (s − 1), a_s)` for all large `d`.

Layer 1 is the arithmetic of Macaulay expansions and of the operators. Layer 2 is the
combinatorics of lex segments of monomials and the Clements–Lindström theorem. Layer 3 reduces
every Hilbert function to a count of monomials, using the Gröbner-basis dimension count of Tau
Ceti, and proves the headline results on Hilbert functions.

The roadmap sits beside the Hilbert–Serre theorem of AlgebraicModuliForArithmeticGeometry, which
gives the eventual polynomial in general; Gotzmann's representation gives its shape for quotients
of polynomial rings over a field. Downstream, Gotzmann's regularity and persistence theorems (not
treated here), with the Gotzmann number of a Hilbert polynomial, give the embedding of the
Hilbert scheme into a product of two Grassmannians and its equations (Haiman–Sturmfels, §4,
Proposition 4.2 and display (20)); Green's theorem gives variations of the Eakin–Sathaye theorem
on reductions of ideals (Caviglia, Introduction); and the Eisenbud–Green–Harris conjecture
generalises Macaulay's theorem (Güntürkün, §3, Conjecture 3.4).

## Conventions

1. `k` is a field and `S = MvPolynomial (Fin n) k`, graded by total degree:
   `MvPolynomial.homogeneousSubmodule (Fin n) k d` is the space `S_d` of homogeneous polynomials
   of degree `d`, with Mathlib's grading `MvPolynomial.gradedAlgebra` (a local instance in the
   Lean file, as Mathlib does). An ideal is homogeneous when `I.IsHomogeneous` holds for this
   grading. `n = 0` is allowed: then `S = k`.
2. Monomials are exponent vectors `u : Fin n →₀ ℕ`, of degree `u.degree`. The lexicographic order
   is Mathlib's order on `Lex (Fin n →₀ ℕ)`: the first index at which two exponent vectors differ
   decides, and the larger exponent wins, so `X 0 > X 1 > ⋯ > X (n − 1)`
   (`Finsupp.Lex.single_lt_iff`). There are `n.multichoose d = C(n + d − 1, d)` monomials of
   degree `d`.
3. The Hilbert function of `S/I` is `hilbertFunction I d`, the dimension over `k` of the image of
   `S_d` in `S/I` (Tau Ceti's `TauCeti.GradedAlgebra.quotientPiece`). It is defined for every
   ideal; every theorem about it assumes homogeneity.
4. Macaulay expansions. For `d ≥ 1` and `a ≥ 1`, a Macaulay expansion of `a` in degree `d` is a
   list `s = [m_d, m_{d-1}, …, m_δ]` (its entry `s_k` in position `k` is `m_{d-k}`), strictly
   decreasing, with at most `d` entries, `s_k ≥ d − k`, and `a = ∑ₖ C(s_k, d − k)`. The definition
   `macaulayCoeffs d a` computes it greedily: `m_d` is the largest `m` with `C(m, d) ≤ a`, and the
   rest is the expansion of `a − C(m_d, d)` in degree `d − 1`. Then
   `a^⟨d⟩ = ∑ₖ C(s_k + 1, d − k + 1)` (`macaulayUpper d a`) and `a_⟨d⟩ = ∑ₖ C(s_k − 1, d − k)`
   (`macaulayLower d a`). For `a = 0` the list is empty and both operators give `0`, as in the
   sources. For `d = 0` the list is empty by definition and both operators give `0`; this value
   has no meaning, and every statement that uses an operator in degree `d` assumes `d ≥ 1`.
5. Bounded monomials. For `e : Fin n → ℕ∞`, `boxMonomials e d` is the set of monomials of degree
   `d` with `u i < e i` for all `i` (`e i = ⊤` imposes nothing): the monomials that survive in
   `S/(X i ^ e i)`. A *lex segment* of `boxMonomials e d` is a finite subset `L` of it that
   contains every member of `boxMonomials e d` lexicographically at least as large as one of its
   own members (`IsLexSegment e d L`). `upperShadow A` is the set of all `X i · u` with `u ∈ A`.
6. A *lex ideal* (`IsLexIdeal`) is an ideal that contains every monomial occurring in each of its
   elements and contains, with a monomial `X^t`, every monomial `X^s` of the same degree with
   `t ≤ s` lexicographically. Its monomials of each degree form a lex segment.
7. An *O-sequence* (`IsOSequence h`) is `h : ℕ → ℕ` with `h 0 = 1` and `h (i + 1) ≤ (h i)^⟨i⟩`
   for every `i ≥ 1`.
8. *General linear forms.* Over an infinite field, "a general linear form `ℓ = ∑ c_i X i`
   satisfies P" is stated as: there is a nonzero polynomial `F` in `n` variables such that every
   coefficient vector `c` with `F(c) ≠ 0` gives a form satisfying P.

## Layer 1: Macaulay expansions

### 1.1 Existence and uniqueness of the Macaulay expansion

For `d ≥ 1` and every `a`, a list `s` is a Macaulay expansion of `a` in degree `d` (the
predicate of Convention 4, read for every `a`) if and only if `s = macaulayCoeffs d a`
(`isMacaulayExpansion_iff`). So the expansion exists and is unique, and `macaulayUpper` and
`macaulayLower` are the operators of the sources. For `a = 0` both sides say `s = []`, since each
term `C(s_k, d − k)` of an admissible nonempty list is at least `1`; the sources state the range
`a ≥ 1`.

Checks.
- `21 = C(6,4) + C(4,3) + C(2,2) + C(1,1)`, so `21^⟨4⟩ = C(7,5) + C(5,4) + C(3,3) + C(2,2) = 28`
  and `21_⟨4⟩ = C(5,4) + C(3,3) + C(1,2) + C(0,1) = 6` (the value `28` is Güntürkün's example,
  p. 3).
- `7 = C(4,3) + C(3,2)` gives `7^⟨3⟩ = C(5,4) + C(4,3) = 9` (Favacchio's example, §1).
- The degree matters: `3 = C(3,1)` gives `3^⟨1⟩ = C(4,2) = 6`, while `3 = C(3,2)` gives
  `3^⟨2⟩ = C(4,3) = 4`.
- `C(n + d − 1, d)^⟨d⟩ = C(n + d, d + 1)` and `C(n + d − 1, d)_⟨d⟩ = C(n + d − 2, d)` for
  `n, d ≥ 1`: one binomial term.
- Exhaustively for `1 ≤ d ≤ 5`: every strictly decreasing list with entries at most `16` and
  entry `k` at least `d − k` was evaluated; each `a` from `1` up to `min(399, C(17, d) − 1)` has
  exactly one such expansion, and it is the greedy list.

*Needs:* Mathlib `Nat.choose`, `Nat.findGreatest`.

Proved here. Existence: let `m` be the largest number with `C(m, d) ≤ a`. It is at least `d`,
since `C(d, d) = 1 ≤ a`, and at most `a + d − 1`, since `C(m, d)` is increasing in `m ≥ d` and
`C(a + d, d) ≥ a + d > a`; so it lies in the range `0, …, a + d − 1` that `macaulayCoeffs`
searches. Then
`r = a − C(m, d) < C(m + 1, d) − C(m, d) = C(m, d − 1)`.
If `r = 0` the list is `[m]`. Otherwise `d ≥ 2` (for `d = 1`, `C(m, 1) = m`, the largest
admissible `m` is `a`, and `r = 0`), and the expansion of `r` in degree `d − 1` starts with
`m' < m` because `C(m', d − 1) ≤ r < C(m, d − 1)`; by induction on `d` it satisfies the entry
bounds. Uniqueness: if `s` is an expansion with first entry `m`, the rest has entries at most
`m − 1, m − 2, …`, so by the hockey-stick identity it sums to at most
`C(m − 1, d − 1) + C(m − 2, d − 2) + ⋯ + C(m − d + 1, 1) = C(m, d − 1) − 1`. Hence
`C(m, d) ≤ a < C(m + 1, d)`, so `m` is the greedy choice, and induction on `d` applies to the
rest. Sources: Gasharov §2, display (1) (statement and the operator `a_⟨d⟩`, display (2));
Favacchio §1 (the operator `a^⟨d⟩` and the convention `0^⟨d⟩ = 0`) and the proof of Lemma 2.6,
whose greedy argument is the one above for a slightly different normal form.

### 1.2 Arithmetic of the operators

Let `d ≥ 1`, and write `s = macaulayCoeffs d a`, with `m_j` the entry of `s` in degree `j`.

1. *Comparison.* For all `a, b`, `a < b` if and only if `s`, padded with zeros to length `d`, is
   lexicographically smaller than the padded list of `b`.
2. *Monotonicity.* If `a < b` then `a^⟨d⟩ < b^⟨d⟩`, `a_⟨d⟩ ≤ b_⟨d⟩` and
   `a − a_⟨d⟩ ≤ b − b_⟨d⟩`.
3. *Pascal.* `a − a_⟨d⟩ = ∑ C(m_j − 1, j − 1)` (both entries lowered by one).
4. *One step down.* If `s` is nonempty and its last entry satisfies `m_δ > δ`, then
   `(a − 1)_⟨d⟩ = a_⟨d⟩ − 1`. (The condition excludes `a = 1`, whose list is `[d]`.)
5. *Raising the top entries.* Write `a^+ = ∑ C(m_j + 1, j)` (top entries raised by one, bottom
   entries kept; `0^+ = 0`). It is a third operator: `1^+ = C(d + 1, d) = d + 1` while
   `1^⟨d⟩ = 1`. For all `r`, `a^+ ≤ r` if and only if `a ≤ r_⟨d⟩`.
6. *Recursion.* For `d ≥ 2`, `a^+ = a + (a − a_⟨d⟩)^+`, the second operator taken in degree
   `d − 1`. With item 5 in degrees `d − 1` and `d` this gives, for all `c`: if
   `a − a_⟨d⟩ ≤ c_⟨d−1⟩` then `a ≤ (a + c)_⟨d⟩`.

Checks.
- `d = 4`, `a = 21`: `21 − 21_⟨4⟩ = 15 = C(5,3) + C(3,2) + C(1,1) + C(0,0)`.
- The hypothesis of item 4 is needed: `d = 2`, `a = 4 = C(3,2) + C(1,1)` has last entry
  `m_1 = 1 = δ`, and `3_⟨2⟩ = C(2,2) = 1 = 4_⟨2⟩ = C(2,2) + C(0,1)`, not `4_⟨2⟩ − 1 = 0`.
- Exhaustively for `1 ≤ d ≤ 6` and `0 ≤ a < 300`: items 1–4 hold (items 1 and 2 against every
  `b` with `a < b < a + 60`).
- Items 5 and 6 for `d = 4`, `a = 21 = C(6,4) + C(4,3) + C(2,2) + C(1,1)`:
  `21^+ = C(7,4) + C(5,3) + C(3,2) + C(2,1) = 50`, and `50_⟨4⟩ = 21` while `49_⟨4⟩ = 20`, so
  `21^+ ≤ r` exactly when `21 ≤ r_⟨4⟩`. In degree `3`,
  `21 − 21_⟨4⟩ = 15 = C(5,3) + C(3,2) + C(2,1)` (the trailing `C(0,0)` of item 3 is carried into
  `C(2,1)`), `15^+ = C(6,3) + C(4,2) + C(3,1) = 29`, and `21 + 29 = 50`.
- Exhaustively for `1 ≤ d ≤ 6` (item 6 and its consequence: `2 ≤ d ≤ 6`): item 5 for all
  `a, r < 300`, item 6 for all `a < 300`, the consequence for all `a, c < 200`, and the third
  inequality of item 2 against every `b` with `a < b < a + 60`.

*Needs:* 1.1.

Proved here. Item 1: if the first entries differ, say `m < l`, then by the bound in the
uniqueness part of 1.1, `a < C(m + 1, d) ≤ C(l, d) ≤ b`; if they agree, subtract and compare the
rests in degree `d − 1` (a list that ends first has remainder `0`, and padded zeros are below
every entry `m_j ≥ j ≥ 1`). Item 2: let the padded lists of `a < b` first differ in position
`p`. The list `[m_j + 1]` is the expansion of `a^⟨d⟩` in degree `d + 1` (strictly decreasing,
`m_j + 1 ≥ j + 1`), the raised lists still first differ strictly in position `p`, and item 1 in
degree `d + 1` gives `a^⟨d⟩ < b^⟨d⟩`. The list `[m_j − 1]` with its tail of entries `m_j = j`
dropped (their binomials vanish) is the expansion of `a_⟨d⟩`; after this change the padded lists
agree before position `p` and are weakly ordered there (both entries may become `0`), so item 1
gives `a_⟨d⟩ ≤ b_⟨d⟩`. Item 3 is Pascal's rule
`C(m, j) = C(m − 1, j) + C(m − 1, j − 1)` termwise. Item 4: by the hockey-stick identity,
`C(m_δ, δ) − 1 = C(m_δ − 1, δ) + C(m_δ − 2, δ − 1) + ⋯ + C(m_δ − δ, 1)`, which, when `m_δ > δ`,
replaces the last term of `s` to give the expansion of `a − 1`; lowering it gives
`C(m_δ − 2, δ) + ⋯ + C(m_δ − δ − 1, 1) = C(m_δ − 1, δ) − 1`. For the third
inequality of item 2, `(a + 1)_⟨d⟩ − a_⟨d⟩` is `1` or `0`: item 4 applied to `a + 1` when its last
entry exceeds its degree, and otherwise the list of `a` is that of `a + 1` without its last term
`C(δ, δ)`, which lowering sends to `0`. Item 5: the list `[m_j + 1]` in degrees `j` is an
expansion of `a^+` in degree `d`. If `a ≤ r_⟨d⟩`, with `r = ∑ C(l_j, j)`, the padded list of `a`
is lexicographically at most the list `[l_j − 1]` of `r_⟨d⟩` (item 1, with the entries `l_j = j`
replaced by zeros), so `[m_j + 1]` is at most `[l_j]` and `a^+ ≤ r` by item 1. Conversely the
expansion of `r_⟨d⟩ + 1` exceeds `[l_j − 1]` at a first position `p`, where its entry is at least
`l_p` (at least `p` if `l_p = p`), so its raised list exceeds `[l_j]` there and
`(r_⟨d⟩ + 1)^+ > r`; since `a ↦ a^+` is increasing (item 1 again), `a^+ ≤ r` forces
`a ≤ r_⟨d⟩`. Item 6: by Pascal's rule
`a^+ = a + ∑ C(m_j, j − 1)`. By item 3, `a − a_⟨d⟩` is `∑ C(m_j − 1, j − 1)`, whose list
`[m_j − 1]` in degrees `j − 1` is an expansion in degree `d − 1` except for a trailing
`C(m_1 − 1, 0) = 1` when `δ = 1`; adding it by `C(x, i) + C(x, i − 1) = C(x + 1, i)` from the
bottom gives the expansion, and since `C(x + 1, i) + C(x + 1, i − 1) = C(x + 2, i)` the top-raise
of the carried list is still `∑ C(m_j, j − 1)`. The consequence: `a − a_⟨d⟩ ≤ c_⟨d−1⟩` gives
`(a − a_⟨d⟩)^+ ≤ c` (item 5 in degree `d − 1`), so `a^+ ≤ a + c` (item 6) and `a ≤ (a + c)_⟨d⟩`
(item 5 in degree `d`). Sources: Blancafort, Lemma 2.1 (items 1 and 2, and item 4 as the strict
inequality `(a − 1)_⟨d⟩ < a_⟨d⟩`; the equality in item 4 is proved here), the operator `(n_d)^+` of
§2 (which is `a^+`) and the use of items 2–6 in the proof of Theorem 2.2. There
Blancafort quotes Corollary 4.11 of Robbiano's notes (item 5 in degree `d − 1` combined with
item 6) and Corollary 4.12 (item 5 in degree `d`); item 6 in the form stated here is not quoted.
Items 5 and 6 are proved here.

### Dependencies

Mathlib only (1.2 uses 1.1).

## Layer 2: lex segments of monomials

### 2.1 How lex segments grow

Let `d ≥ 1` and let `L` be a lex segment of the monomials of degree `d` (no bounds). Then
`upperShadow L` is a lex segment of the monomials of degree `d + 1`, and if `a` monomials of
degree `d` lie outside `L`, exactly `a^⟨d⟩` monomials of degree `d + 1` lie outside
`upperShadow L` (`lexSegment_upperShadow`).

Checks.
- `n = 3`, `d = 2`: the monomials of degree two in lex order are `X0², X0X1, X0X2, X1², X1X2,
  X2²`. For `L = {X0², X0X1}`, `a = 4 = C(3,2) + C(1,1)`; the upper shadow is the first five
  monomials of degree three, `X0³, X0²X1, X0²X2, X0X1², X0X1X2`, leaving `10 − 5 = 5` outside, and
  `4^⟨2⟩ = C(4,3) + C(2,2) = 5`.
- `d ≥ 1` is needed: for `n = 3`, `d = 0` and `L = ∅`, one monomial of degree `0` lies outside
  and three monomials of degree `1` lie outside the (empty) shadow, while `1^⟨0⟩ = 0` by
  Convention 4; the count fails and the lex-segment half still holds.
- Exhaustively for `0 ≤ n ≤ 5`, `1 ≤ d ≤ 5` and every lex segment: the shadow is a lex segment
  and the count is `a^⟨d⟩`.

*Needs:* 1.1.

Sources: Mermin, Proposition 1.2.5 (the shadow of a lex segment is a lex segment) and
Theorem 2.2.8(2) with its proof (the count, with equality when the lex ideal has no generators in
degree `d + 1`); Mermin–Peeva, Lemma 2.7 (the first statement). Route, as in Mermin's proof of
Theorem 2.2.8: a lex segment of degree `d` that is neither empty nor everything consists, for
some `i < d`, of all monomials divisible by `X 0 ^ (i + 1)` together with `X 0 ^ i` times a lex
segment of degree `d − i` in the variables after `X 0`; the complement splits the same way, and
the count follows by induction on the number of variables, the binomial terms of the expansion
of `a` matching the pieces.

### 2.2 The Clements–Lindström theorem

Let `e : Fin n → ℕ∞` be monotone (`e 0 ≤ e 1 ≤ ⋯`). If `A` is a set of monomials in
`boxMonomials e d` and `L` is a lex segment of `boxMonomials e d` with `|L| = |A|`, then the
upper shadow of `L` has at most as many members in `boxMonomials e (d + 1)` as the upper shadow of
`A` (`card_upperShadow_lexSegment_le`). With every `e i = ⊤` this is Macaulay's combinatorial
theorem.

Checks.
- Monotonicity of `e` is needed: for `n = 2`, `e = (3, 2)`, `d = 1`, the lex segment `{X0}` has
  the two products `X0², X0X1` below the bounds, while `{X1}` has only `X0X1` (`X1²` is cut off).
- Exhaustively for `1 ≤ n ≤ 3`, every monotone `e` with entries in `{0, 1, 2, 3, ⊤}`, `d ≤ 4`
  and every `A` (when `boxMonomials e d` has at most twelve members): the inequality holds. The
  antitone bounds `e = (⊤, 3, 2)`, `d = 1`, fail as in the first Check (`{X2}` against `{X0}`).

*Needs:* 2.1 (lex segments of degree `d` in the variables after `X 0` grow into lex segments).

Sources: Mermin–Peeva, Theorem 2.20(1) and its proof (the case of no bounds is Theorem 2.18(1)).
Route, following that proof: for `n ≤ 2` count directly (the ordering of the bounds excludes the
one bad case `e 1 ≤ d + 1 < e 0`). For `n ≥ 3`, compress: replace `A` by its compression in
each variable `z` (write `A` as `⋃_j z^{d−j} U_j` and replace each `U_j` by its lex segment of the
same size in the other variables), which does not increase the shadow below the bounds by the
case `n − 1` (Lemma 2.19) and terminates since each step makes the set lexicographically larger.
A set compressed in every variable is Borel, and for Borel sets the shadow below the bounds is
counted by Bigatti's formula `∑_i r_{i, e_i − 1}` (Lemma 2.5), where `r_{i,j}` counts members
with largest variable at most `X i` not divisible by `X i ^ j`; the comparison
`r_{i,j}(L) ≤ r_{i,j}(C)` for a compressed `C` with `|L| ≤ |C|` (Lemma 2.10) finishes the proof.

### Examples

- With every `e i = 2`, the members of `boxMonomials e d` are the squarefree monomials, that is
  the `d`-subsets of the variables, and 2.2 is the Kruskal–Katona theorem in the form of upper
  shadows (Mermin–Peeva, Introduction).

### Dependencies

Layer 1 (2.1 uses 1.1).

## Layer 3: Hilbert functions of graded quotients

### 3.1 Macaulay's theorem: lex ideals

For every homogeneous ideal `I` of `S` there is exactly one lex ideal `L` with
`hilbertFunction L d = hilbertFunction I d` for all `d`
(`existsUnique_isLexIdeal_hilbertFunction`).

Checks.
- `I = (x³, xy, y⁴, yz, z²)` in `k[x, y, z]` has Hilbert function `(1, 3, 3, 2, 0, 0, …)`
  (the surviving monomials are `1; x, y, z; x², xz, y²; x²z, y³`; Güntürkün, Example 2.3). Its
  lex ideal has degree-two part spanned by `x², xy, xz`, degree-three part by the first eight
  monomials of degree three, and contains every monomial of degree at least four.

*Needs:* 2.1, 2.2 (no bounds); Tau Ceti `MonomialOrder.finrank_map_weightedHomogeneousSubmodule`
and `TauCeti.GradedAlgebra.quotientPiece`; Mathlib `MonomialOrder.degLex`,
`MvPolynomial.weightedHomogeneousSubmodule_one`, `Finsupp.degree_eq_weight_one`,
`MvPolynomial.mem_ideal_span_monomial_image`.

Sources: Mermin–Peeva, Theorem 2.18(2) and the proof that (1) implies (2); Güntürkün,
Theorem 2.6(a); Hoefel–Mermin, Corollary 2.5 (uniqueness). Route: fix the monomial order
`MonomialOrder.degLex`. By Tau Ceti's `MonomialOrder.finrank_map_weightedHomogeneousSubmodule`
(weight `1`, which is the total degree), `hilbertFunction I d` is the number of standard
monomials of `I` of degree `d`, so `H_I(d) = C(n + d − 1, d) − |A_d|`, where `A_d` is the set of
degree-`d` monomials `c` with `m.degree p ≤ c` for some nonzero `p ∈ I`. If `c ∈ A_d` then
`c + e_i ∈ A_{d+1}`, so `upperShadow A_d ⊆ A_{d+1}`. Let `L_d` be the lex segment of degree `d`
with `|L_d| = |A_d|`. By 2.2, `|upperShadow L_d| ≤ |upperShadow A_d| ≤ |L_{d+1}|`, and by 2.1
`upperShadow L_d` is a lex segment (for `d = 0` directly: `L_0` is empty or `{0}`), so `upperShadow L_d ⊆ L_{d+1}` (lex segments are nested by
size). Hence the span `L` of the monomials in all `L_d` is an ideal, its monomials of degree `d`
are exactly `L_d` (Mathlib `MvPolynomial.mem_ideal_span_monomial_image`), it is a lex ideal, and
for a monomial ideal the standard monomials are the monomials outside it, so
`H_L(d) = C(n + d − 1, d) − |L_d| = H_I(d)`. Uniqueness: a lex ideal is the span of its
monomials, and its monomials of degree `d` form the lex segment of size `C(n + d − 1, d) − H(d)`,
which the Hilbert function determines.

### 3.2 Macaulay's bound

For a homogeneous ideal `I` and `d ≥ 1`, `hilbertFunction I (d + 1) ≤ (hilbertFunction I d)^⟨d⟩`
(`hilbertFunction_succ_le_macaulayUpper`). It is a corollary of 3.1 and 2.1, stated on its own
because the forward half of 3.3 is this bound.

Checks.
- `(1, 2, 4)` is not the start of a Hilbert function: `2 = C(2,1)` and `2^⟨1⟩ = C(3,2) = 3 < 4`.
- `S` itself (`I = 0`) attains the bound in every degree `d ≥ 1`:
  `C(n + d − 1, d)^⟨d⟩ = C(n + d, d + 1)` (Güntürkün, Example 2.7).

*Needs:* 3.1, 2.1.

Sources: Güntürkün, Theorem 2.6(b); Dellaca, Theorem 2.2(2). Argument, from 3.1 and 2.1: take the
lex ideal `L` of 3.1. Its monomials of degree `d + 1` contain the upper shadow of its monomials of
degree `d`, a lex segment whose complement has `H(d)^⟨d⟩` members by 2.1; so
`H(d + 1) = H_L(d + 1) ≤ H(d)^⟨d⟩`.

### 3.3 Macaulay's characterisation of Hilbert functions

A function `h : ℕ → ℕ` is the Hilbert function of `S/I` for some proper homogeneous ideal `I` of
`S = MvPolynomial (Fin n) k` if and only if `h` is an O-sequence and `h 1 ≤ n`
(`exists_hilbertFunction_eq_iff`).

Checks.
- `(1, 3, 3, 2, 0, 0, …)` is an O-sequence with `h 1 = 3`: `3^⟨1⟩ = 6`, `3^⟨2⟩ = 4`,
  `2^⟨3⟩ = 2`, `0^⟨4⟩ = 0`; it is the Hilbert function of the ideal in the Check of 3.1.
- `(1, 3, 5, 8, …)` is not: `5 = C(3,2) + C(2,1)` and `5^⟨2⟩ = C(4,3) + C(3,2) = 7 < 8`.
- `n = 0`: the only such function is `(1, 0, 0, …)`, the Hilbert function of `I = 0` in `S = k`.
- Exhaustively for `0 ≤ n ≤ 3`: every O-sequence `(h 0, …, h 4)` with `h 1 ≤ n` makes the
  degree-wise lex segments of sizes `C(n + d − 1, d) − h d` an ideal (shadows nested).

*Needs:* 3.1, 3.2, 2.1, 1.2; Tau Ceti `MonomialOrder.finrank_map_weightedHomogeneousSubmodule`;
Mathlib `MvPolynomial.mem_ideal_span_monomial_image`, `Nat.multichoose_eq`.

Sources: Blancafort, Theorem 2.8 with `R_0 = k` (the case `n ≥ 1`, for ideals inside the
irrelevant ideal, which for homogeneous ideals means proper); Favacchio, Definition 1.1,
Theorem 1.2 and Proposition 3.2. Route, `⇒`: a proper homogeneous ideal contains no nonzero
constant, so `h 0 = 1`; `h 1 ≤ dim S_1 = n`; 3.2 gives the rest. `⇐`: first `h d ≤ C(n + d − 1, d)`
for all `d`, by induction: `h 1 ≤ n`, and
`h(d + 1) ≤ h(d)^⟨d⟩ ≤ C(n + d − 1, d)^⟨d⟩ = C(n + d, d + 1)`,
using that `a ↦ a^⟨d⟩` is increasing (1.2) and the value at the top (2.1 with `L = ∅`). Let `L_d` be
the lex segment of degree `d` of size `C(n + d − 1, d) − h(d)` (empty for `d = 0`). By 2.1,
`upperShadow L_d` is a lex segment of size `C(n + d, d + 1) − h(d)^⟨d⟩ ≤ |L_{d+1}|` for `d ≥ 1`, so
it lies in `L_{d+1}`; the span of all these monomials is a proper homogeneous lex ideal with
Hilbert function `h`, as in the route of 3.1. The case `n = 0` is immediate.

### 3.4 Green's hyperplane restriction theorem

Let `k` be infinite, `I` homogeneous and `d ≥ 1`. There is a nonzero polynomial `F` such that
for every `c : Fin n → k` with `F(c) ≠ 0`, the linear form `ℓ = ∑ c_i X i` satisfies
`hilbertFunction (I + (ℓ)) d ≤ (hilbertFunction I d)_⟨d⟩`
(`exists_hilbertFunction_sup_linearForm_le`).

Checks.
- Why `k` is infinite: over `𝔽₂`, take `I = (xy(x + y))` in `𝔽₂[x, y]` and `d = 3`.
  `H_I(3) = 3 = C(3,3) + C(2,2) + C(1,1)`, so `3_⟨3⟩ = 0`, but `ℓ = 0` leaves `H = 3`, and each of
  `x, y, x + y` divides the generator, so `H_{I+(ℓ)}(3) = 1`: no linear form satisfies the bound.
  The statement itself does not fail there, since `F = X 0 ^ 2 − X 0` is nonzero and vanishes at
  every point of `𝔽₂²`; what fails is the existence of a good form, which over an infinite field
  follows from `F ≠ 0`. Over `ℚ`, `ℓ = x + 2y` gives `H_{I+(ℓ)}(3) = 0`.
- For `I = 0` and `n ≥ 1`: `C(n + d − 1, d)_⟨d⟩ = C(n + d − 2, d)`, the dimension of the
  degree-`d` part of a
  polynomial ring in `n − 1` variables, attained by every nonzero `ℓ`.
- Over `ℚ`, `I = (x² − y², xy − z²)` in `ℚ[x, y, z, w]` and `ℓ = x + 2y + 3z + 5w`, `d = 3`:
  `H_I(3) = 12 = C(5,3) + C(2,2) + C(1,1)`, so `12_⟨3⟩ = C(4,3) + C(1,2) + C(0,1) = 4`, and
  `H_{I+(ℓ)}(3) = 4` (exact rank of the degree-three part of `I + (ℓ)`): the bound holds with
  equality.

*Needs:* 1.1, 1.2; Mathlib `MvPolynomial.funext` (a nonzero polynomial over an infinite field has
a non-root, used to combine finitely many conditions), `MvPolynomial.aeval`,
`MvPolynomial.IsHomogeneous.aeval`, `MvPolynomial.finSuccEquiv`,
`MvPolynomial.finSuccEquiv_X_zero`, `Polynomial.quotientSpanXSubCAlgEquiv`.

The passage to `n − 1` variables is part of 3.4. For a nonzero linear form `ℓ`, choose an
invertible matrix sending `ℓ` to `X 0`; the substitutions `MvPolynomial.aeval` by the linear
forms of the matrix and of its inverse are mutually inverse `k`-algebra maps of `S` (checked on
the variables), and `MvPolynomial.IsHomogeneous.aeval` shows that each maps `S_d` into `S_d`, so
they preserve homogeneity and `hilbertFunction`. Mathlib's `MvPolynomial.finSuccEquiv` writes `S`
as polynomials in `X 0` over the polynomial ring in the other `n − 1` variables, sending `X 0` to
`Polynomial.X` (`MvPolynomial.finSuccEquiv_X_zero`), and `Polynomial.quotientSpanXSubCAlgEquiv`
at `0` identifies the quotient by `X 0` with that ring. The automorphism of `S` and the
compatibility of these identifications with the grading are proved here; the image of
`I + (X 0)` there has the same Hilbert function as `I + (X 0)`.

Sources: Blancafort, Theorem 2.2 with `R_0 = k` (the good forms are a Zariski-open set, and the
bound) and its proof; Caviglia §1 (the statement over any infinite field, of any characteristic,
with "general" meaning "in a nonempty Zariski-open set"); Gasharov §2 and Theorem 2.2(1)
(statement, for generic forms, all `d ≥ 1`);
Güntürkün, Theorem 2.9; Dellaca, Theorem 2.2(1). Route, following Blancafort's proof: the
forms `ℓ` for which `dim (I_d + ℓ S_{d−1})` is maximal are those at which some minor of maximal
size of the matrix of multiplication by `ℓ` (from `S_{d−1}` to `S_d / I_d`, entries linear in
`c`) does not vanish (Blancafort's set `U_R(d, V)`); choose one such minor `F` that is not
identically zero, and every `c` with `F(c) ≠ 0` gives such a form. The
bound is proved by induction on `(n, d)` in lexicographic order: `n = 1` and `d = 1` directly,
and for `n, d ≥ 2` by the exact sequences of multiplication by `ℓ` and by a second general form,
on `S_d / I_d` and on the colon space `(I_d : ℓ)` of degree `d − 1`, with the numerical properties
of the operators in 1.2 (Blancafort uses items 2 and 3 there, item 4 as the strict inequality of
his Lemma 2.1(ii), and items 5 and 6, in the form `a − a_⟨d⟩ ≤ c_⟨d−1⟩ ⇒ a ≤ (a + c)_⟨d⟩`, in
subcase (a) of case (1) of the inductive step).
Several general conditions are combined by
multiplying their polynomials, whose product is nonzero and has a non-root
(`MvPolynomial.funext`).

### 3.5 Gotzmann's representation of the Hilbert function

For every homogeneous ideal `I` there is exactly one weakly decreasing list `a_0 ≥ a_1 ≥ ⋯` of
natural numbers with `hilbertFunction I d = ∑ᵢ C(d + a_i − i, a_i)` for all large `d`
(`existsUnique_gotzmannRepresentation`; the index `i` starts at `0`).

Checks.
- `I = (x²)` in `k[x, y]`: `H(d) = 2 = C(d, 0) + C(d − 1, 0)` for `d ≥ 1`, list `(0, 0)`.
- A nonzero quadratic form `q` in `k[x, y, z]`: multiplication by `q` is injective, so
  `H(d) = C(d + 2, 2) − C(d, 2) = 2d + 1 = C(d + 1, 1) + C(d, 1)`, list `(1, 1)`.
- An ideal whose Hilbert function is eventually `0` (for example `(x, y, z)`) has the empty list.
- Uniqueness: the 462 weakly decreasing lists with entries at most `4` and length at most `6` give
  pairwise different values at `d = 40, …, 47`.

*Needs:* 3.1, 2.1, 1.1; Mathlib `MvPolynomial.isNoetherianRing`,
`MvPolynomial.mem_ideal_span_monomial_image`.

Sources: Blancafort, Corollary 3.7(i) with `R_0 = k` (existence; Blancafort attributes the
field case to Gotzmann and Green) and Definition 3.10 (uniqueness of the coefficients); Dellaca, Definition 2.3 and
Theorem 2.5 (statement). Proved here as follows. Existence: let `L` be the lex ideal of 3.1. The
ideals spanned by the monomials of `L` of degree at most `D` increase with `D` and stabilise
(Noetherianity) at some `D₀ ≥ 1`, and then every monomial of `L` of degree `d + 1 > D₀` is a
multiple of one of degree `d`, so the degree-`(d + 1)` monomials of `L` are the upper shadow of
those of degree `d`, and by 2.1 `H(d + 1) = H(d)^⟨d⟩` for all `d ≥ D₀`. If `H(D₀) = 0` then `H`
vanishes from `D₀` on and the empty list works. Otherwise write the expansion
`H(D₀) = ∑ₖ C(s_k, D₀ − k)`; raising both entries by one keeps it an expansion, so
`H(D₀ + t) = ∑ₖ C(s_k + t, D₀ − k + t) = ∑ₖ C(d + a_k − k, a_k)` with `d = D₀ + t` and
`a_k = s_k − D₀ + k`, a weakly decreasing list since `s_k > s_{k+1}`. Uniqueness: if two weakly
decreasing lists give the same values for large `d`, either both are empty (a nonempty list gives
a polynomial with positive leading coefficient), or their first entries agree (the degree of the
polynomial), and subtracting the first term, `P(d + 1) − C(d + 1 + a_0, a_0)` is the polynomial of
the rest of the list at `d`; induct on the length.

### Examples

- The Hilbert function of `k[x, y, z]/(x³, xy, y⁴, yz, z²)` is `(1, 3, 3, 2, 0, …)`; it grows
  maximally from degree four on (`0^⟨j⟩ = 0`), but not from degree three to four
  (`2^⟨3⟩ = 2 > 0`), and its Gotzmann list is empty.

### Dependencies

Layers 1 and 2 (1.2 is used by 3.3 and 3.4); Tau Ceti `GradedAlgebra/Quotient` and
`MvPolynomial/Groebner/Homogeneous`; Mathlib.

## Scope and ownership

Owned here: Macaulay expansions and the Macaulay operators, lex segments and their growth, the
Clements–Lindström theorem (with Macaulay's combinatorial theorem as its unbounded case), lex
ideals, Macaulay's theorem (the lex ideal, Macaulay's bound and the characterisation of Hilbert
functions), Green's hyperplane restriction theorem for linear forms, and Gotzmann's representation
theorem for quotients of polynomial rings over a field.

Already in the library or owned elsewhere, and not restated:
- Mathlib proves the Kruskal–Katona theorem in the colex, lower-shadow form
  (`Finset.kruskal_katona`), the squarefree setting of 2.2 (all bounds `2`) in another
  formulation; no route here uses it.
- Tau Ceti proves that a homogeneous ideal and its ideal of leading terms have quotients with the
  same Hilbert function (`MonomialOrder.finrank_map_weightedHomogeneousSubmodule_span_leadingTerm`)
  and counts the dimension by standard monomials
  (`MonomialOrder.finrank_map_weightedHomogeneousSubmodule`,
  used in 3.1); it also has the Hilbert function of a quotient by one homogeneous regular element
  (`TauCeti.GradedAlgebra.finrank_quotientPiece_span_singleton_add`).
- The Hilbert–Serre theorem and the existence of the Hilbert polynomial are owned by
  AlgebraicModuliForArithmeticGeometry §1.5; the Hilbert–Samuel polynomial by
  PadicLocalLanglandsForGL2Qp §0.5. Gotzmann's representation in 3.5 is proved without them.
- GroebnerGeometry §4.9 defines the Hilbert function, Hilbert series and eventual Hilbert
  polynomial of every finitely generated graded module over a polynomial ring and proves the graded
  syzygy theorem; `hilbertFunction I` is its Hilbert function for the cyclic module `S/I` (the image
  of `S_d` in `S/I` is the degree-`d` part of `S/I` for homogeneous `I`). 3.5 adds the Gotzmann
  shape of the eventual polynomial of `S/I`, proved without the syzygy theorem. GroebnerGeometry
  §2.6 owns the Hilbert functions of semigroup rings. Hilbert functions of curve models are owned
  by CanonicalModelsAndGonality §2.2.

Not treated here: regular sequences and complete intersections (Güntürkün, Remark 2.4, compares
a complete intersection of `n` forms with the ideal of powers of the variables), depth, primary
decomposition, Gotzmann's regularity theorem
(Castelnuovo–Mumford regularity of the saturation), generic initial ideals as objects, Green's
theorem for forms of higher degree (Herzog–Popescu, Gasharov), and the Eisenbud–Green–Harris and
lex-plus-powers conjectures.

Gotzmann's persistence theorem is not a target here. The proof of it among the sources
of this roadmap, Dellaca's proof of Theorem 6.1, goes through graded Betti numbers and Pardue's
deformation of an ideal to its lex ideal, which this roadmap does not own.

Prior formalization. The ATLAS library (`facebookresearch/atlas-lean`, commit `f99a5a5dc`)
proves Macaulay's bound for Hilbert functions in any number of variables over any field
(`MathlibExt/RingTheory/ProjectiveHilbertGrowth.lean` and
`MathlibExt/RingTheory/MvPolynomial/MacaulayGrowth.lean`, declaration
`MathlibExt.RingTheory.ProjectiveHilbertGrowth.macaulay_growth`: `H(d + 1)` is at most the upper
Macaulay transform of `H(d)` for `d > 0`). In the same
library, `MathlibExt/Combinatorics/Enumerative/MacaulayBound.lean`
(`Finsupp.card_le_macaulayPow_card_of_forall_sub_single_mem`) proves the bound for a set of
monomials of degree `d + 1` all of whose degree-`d` divisors lie in a given set, and
`MathlibExt/Combinatorics/Enumerative/MacaulayMonomialShadow.lean`
(`MetaMathlibExt.macaulay_multiset_shadow_minimal`) proves a lower bound for the lower shadow of a
family of monomials of one degree; these are forms of Macaulay's combinatorial theorem (the
unbounded case of 2.2), with no bounds `e` and no lex segments. Its `MathlibExt/Combinatorics/Enumerative/MacaulayPow.lean` defines the upper operator
(`Nat.macaulayPow`) by the same greedy rule as Convention 4, and its
`WantedExt/AlgebraicGeometry/ProjectiveHilbertGrowthWanted.lean` states Gotzmann's persistence
theorem as an open wanted statement, without proof. Nothing there
treats lex ideals, Green's theorem or Gotzmann's representation. The
formal-conjectures repository (`google-deepmind/formal-conjectures`, commit `32b7067`) states,
with `sorry`, the Eisenbud–Green–Harris conjecture and, as solved variants, the existence half of
3.1 and the Clements–Lindström theorem in ideal form
(`FormalConjectures/Paper/EisenbudGreenHarris.lean`), on its own definitions of the Hilbert
function of an ideal (the dimension of `I_d`) and of lex ideals
(`FormalConjecturesForMathlib/RingTheory/MvPolynomial/LexPlusPowers.lean`). The LeanPool library (`LeanPool/BooleanIsoperimetry/`, Alexey Milovanov,
Apache-2.0, commit `c948577d`) proves, in `KruskalKatona.lean`, that initial segments of its
simplicial order minimise the upper shadow among `r`-uniform families of the Boolean cube
(`upperLayerShadow_min`, transported from Mathlib's `Finset.kruskal_katona`), and develops binomial
cascades for Harper's theorem in `Cascade.lean` and `Macaulay.lean`. This is a squarefree
setting of 2.2 with its own extremal order; it has no monomials with repeated variables, no lex
ideals and no Hilbert functions.

## Exact supplier contracts

### From Mathlib

- `MvPolynomial.homogeneousSubmodule σ R d`, `MvPolynomial.gradedAlgebra` (the grading by total
  degree, an `abbrev` that Mathlib makes a local instance), `Ideal.IsHomogeneous`,
  `MvPolynomial.weightedHomogeneousSubmodule_one` (`weightedHomogeneousSubmodule R 1 d =
  homogeneousSubmodule σ R d`, by `rfl`), `Finsupp.degree_eq_weight_one`.
- `Finsupp.Lex.single_lt_iff`: `toLex (single b 1) < toLex (single a 1) ↔ a < b`.
- `Nat.multichoose`, `Nat.multichoose_eq` (`n.multichoose k = (n + k - 1).choose k`),
  `Nat.choose`, `Nat.findGreatest`.
- `MonomialOrder.degLex` (`[LinearOrder σ] [WellFoundedGT σ]`).
- `MvPolynomial.mem_ideal_span_monomial_image`: `x ∈ Ideal.span ((fun s => monomial s 1) '' S)`
  iff every exponent in the support of `x` is above some member of `S`.
- `MvPolynomial.isNoetherianRing` (`[Finite σ] [IsNoetherianRing R]`).
- `MvPolynomial.funext` (`[IsDomain R] [Infinite R]`): polynomials with equal evaluations are
  equal.
- `MvPolynomial.aeval`, and `MvPolynomial.IsHomogeneous.aeval`: substituting homogeneous
  polynomials of degree `n` into a homogeneous polynomial of degree `m` gives one of degree `n * m`.
- `MvPolynomial.finSuccEquiv R n : MvPolynomial (Fin (n + 1)) R ≃ₐ[R] Polynomial (MvPolynomial
  (Fin n) R)`, with `MvPolynomial.finSuccEquiv_X_zero` (`X 0 ↦ Polynomial.X`).
- `Polynomial.quotientSpanXSubCAlgEquiv x : (R[X] ⧸ Ideal.span {X − C x}) ≃ₐ[R] R`.
- `Finset.kruskal_katona` (cited in Scope only).

### From Tau Ceti

- `TauCeti.GradedAlgebra.quotientPiece 𝒜 I i` (`TauCeti/RingTheory/GradedAlgebra/Quotient.lean`):
  the image of `𝒜 i` in `A ⧸ I`, for `[I.IsTwoSided]`.
- `MonomialOrder.finrank_map_weightedHomogeneousSubmodule`
  (`TauCeti/RingTheory/MvPolynomial/Groebner/Homogeneous.lean`): over a field, for `I` homogeneous
  for the weight `w`, the dimension of the image of the weight-`n` polynomials in the quotient is
  `Nat.card (m.standardMonomials I ∩ {c | weight w c = n})`.
- `MonomialOrder.standardMonomials` (`…/Groebner/NormalForm.lean`): exponents not above the
  leading exponent of any nonzero element of `I`.
- Cited in Scope only: `MonomialOrder.finrank_map_weightedHomogeneousSubmodule_span_leadingTerm`
  (same file as above) and `TauCeti.GradedAlgebra.finrank_quotientPiece_span_singleton_add`
  (`TauCeti/RingTheory/GradedAlgebra/HilbertSeries/RegularElement.lean`).

## References

- S. Güntürkün, *A survey on the Eisenbud–Green–Harris conjecture*, arXiv:2103.14106v2 (2021):
  Example 2.3, Remark 2.4, the Macaulay representation and the example `21^⟨4⟩ = 28` on p. 3,
  Example 2.7, Theorems 2.6 and 2.9; §3, Conjecture 3.4.
- V. Gasharov, *Hilbert functions and homogeneous generic forms II*, Compositio Math. 116 (1999),
  167–172 (publisher's open page): §2, displays (1) and (2) and Theorem 2.2(1).
- J. Mermin and I. Peeva, *Hilbert functions and lex ideals*, J. Algebra 313 (2007),
  doi:10.1016/j.jalgebra.2007.03.036 (version on J. Mermin's page, whose numbering is cited):
  Introduction; §2, Lemmas 2.5, 2.7, 2.10, 2.19, Theorems 2.18 and 2.20 with proofs.
- J. Mermin, *Lexicographic ideals*, PhD thesis, Cornell University (2006) (author's page):
  Proposition 1.2.5, Theorem 2.2.8 with proof.
- G. Favacchio, *A numerical property of Hilbert functions and lex segment ideals*,
  arXiv:1710.09358v3 (2018): §1 (the operator and Definition 1.1), Theorem 1.2, Lemma 2.6,
  Proposition 3.2.
- A. H. Hoefel and J. Mermin, *Gotzmann squarefree ideals*, arXiv:1010.3194v1 (2010):
  Corollary 2.5.
- R. Dellaca, *Hilbert polynomials and module generating degrees*, arXiv:1511.07859v1 (2015):
  Definition 2.3, Theorems 2.2 and 2.5, and the proof of Theorem 6.1 (Scope).
- M. Haiman and B. Sturmfels, *Multigraded Hilbert schemes*, arXiv:math/0201271v1 (2002): §4,
  Proposition 4.2 with the paragraph before it, and display (20).
- G. Caviglia, *A hyperplane restriction theorem and applications to reductions of ideals*,
  arXiv:2104.11836v1 (2021): Introduction; §1, the definition of general linear forms and the
  General Hyperplane Restriction Theorem (1.1) with the remark on the characteristic.
- C. Blancafort, *Hilbert functions of graded algebras over Artinian rings*, arXiv:math/9504203v1
  (1995): §2 (the operators `(n_d)^±`), Lemma 2.1, Theorem 2.2 with its proof, Theorem 2.8,
  Corollary 3.7, Definition 3.10.
- F. S. Macaulay, *Some properties of enumeration in the theory of modular systems*, Proc. London
  Math. Soc. 26 (1927), 531–555; G. Gotzmann, *Eine Bedingung für die Flachheit und das
  Hilbertpolynom eines graduierten Ringes*, Math. Z. 158 (1978), 61–70; M. Green, *Restrictions of
  linear series to hyperplanes, and some results of Macaulay and Gotzmann*, Lecture Notes in
  Math. 1389 (1989), 76–86; G. F. Clements and B. Lindström, *A generalization of a combinatorial
  theorem of Macaulay*, J. Combin. Theory 7 (1969), 230–238 (attributions, as cited by Gasharov
  and by Mermin–Peeva); K. Pardue, *Deformation classes of graded modules and maximal Betti
  numbers*, Illinois J. Math. 40 (1996), 564–585 (attribution, as cited by Dellaca); L. Robbiano,
  *Introduction to the theory of Hilbert functions*, The Curves Seminar at Queen's VII, Queen's
  Papers in Pure and Appl. Math. 85 (1990) (attribution, Corollaries 4.11 and 4.12 as cited by
  Blancafort).
