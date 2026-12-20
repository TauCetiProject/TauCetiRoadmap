# Roadmap: Promotion, insertion and jeu de taquin

**Summary.** A standard Young tableau can be read in three ways: as a linear extension of the poset
of its cells, as a chain of Young diagrams growing by one cell at a time, and as the result of
inserting a word letter by letter. This roadmap builds the algorithms that act on each of these
forms and proves that they agree.

The first group of results needs only a finite poset `P` with `p` elements. A linear extension of
`P` lists its elements with smaller elements first. Let `τ_i` exchange the elements in positions
`i` and `i + 1` when they are incomparable, and do nothing otherwise. The `τ_i` are involutions, and
`τ_i`, `τ_j` commute for `|i − j| > 1`. Promotion `∂` slides a hole along a chain of `P` from the
first element of the list to a maximal element; it is the composite of `τ_0, τ_1, …, τ_(p−2)`,
applied in this order. Evacuation `ε` promotes repeatedly, freezing one element each time, and `ε*`
is evacuation in the opposite poset. Schützenberger's theorem holds: `ε` and `ε*` are involutions,
`∂^p` is `ε` followed by `ε*`, and `∂ε∂ = ε`. All of it follows from the two relations among the
`τ_i`.

The second group concerns words over a linear order. Read a tableau row by row from the bottom row
up, each row from left to right. Every word `w` is Knuth equivalent to the reading word of exactly
one tableau, its insertion tableau `P(w)`, so the quotient of the free monoid by Knuth equivalence,
the plactic monoid, is in bijection with tableaux. The `k`-th entry of the first row of `P(w)` is
the least letter in which a weakly increasing subsequence of `w` of length `k` can end; the largest
union of `k` strictly decreasing subsequences of `w` has as many letters as the first `k` columns of
`P(w)`. Putting a letter in front of `w` inserts it into the columns of `P(w)`, as appending a
letter inserts it into the rows.

The third group concerns skew tableaux. Standard tableaux of shape `λ/μ` are the saturated chains
from `μ` to `λ` in Young's lattice, and semistandard ones are the chains of horizontal strips. Two
skew tableaux are related by jeu de taquin slides exactly when their reading words are Knuth
equivalent. Running the slides of a rectification side by side gives Fomin's growth diagram, a
rectangle of Young diagrams in which every unit square obeys one local rule; the rule is symmetric,
and reading the rectangle from the other side recovers the order in which the slides were made. For
one standard tableau with `N` cells the shapes of the rectifications of the parts with entries in
`[k, j)` form a triangle obeying the same rule, and evacuation is the reflection of this triangle in
its axis of symmetry. Promotion and evacuation of tableaux are those of the poset of cells.

The last group concerns matrices. A symmetric matrix of natural numbers corresponds to a single
semistandard tableau, whose content is the vector of row sums; the involutions of `n` letters are
counted by the standard tableaux with `n` cells, the fixed points by the columns of odd length.
Dual RSK matches the `0`-`1` matrices with the pairs of tableaux of transposed shapes. The shapes
obtained from a permutation matrix by inserting only its first `i` rows and `k` columns obey
Fomin's local rules.

RepresentationTheory/SchurWeyl supplies the slides, the independence of rectification from the
order of slides, the Knuth relations, Greene's theorem for increasing subsequences, evacuation of
tableaux, and the symmetry of matrix RSK under transposition. LabelledPosetsAndRankSelection
supplies linear extensions, and WordAndPermutationStatistics the standardization of words. The
roadmap feeds TableauEnumeration, which counts with these algorithms, and PlanePartitions.

Layer 0 builds the operators `τ_i`, promotion and evacuation on linear extensions. Layer 1 builds
reading words and Knuth classes, standardization, the subsequence invariants of insertion, and
column insertion. Layer 2 builds jeu de taquin equivalence, skew tableaux as chains, the growth
diagrams of slides, and evacuation, and then identifies promotion and evacuation of tableaux with
those of Layer 0. Layer 3 builds the correspondences for symmetric and for `0`-`1` matrices and the
growth diagram of a permutation.

## Conventions

- **Operators on linear extensions.** `P` is a finite partial order with `p` elements. A linear
  extension is a bijection `w : Fin p ≃ P` with `w(i) < w(j)` only if `i < j`, and `LinExt P` is
  the type of them, as in LabelledPosetsAndRankSelection §1.1; it is written as the word
  `w(0) w(1) ⋯ w(p − 1)`, and the position of `t` is `w⁻¹(t)`. Operators are composed as functions,
  `(φ ∘ ψ)(w) = φ(ψ(w))`. Stanley and Schützenberger write them on the right, so Stanley's
  `∂^p = ε ε*` (apply `ε` first) is `∂^p = ε* ∘ ε` here. A word in the symbols `τ_i` acts by
  applying its letters from left to right. Positions start at `0`: `τ_i` is Stanley's `τ_(i+1)`.
- **Cells, entries and shapes.** Cells are zero-indexed pairs `(i, j)`, row `i` and column `j`, rows
  numbered downwards; tableau entries, letters and labels start at `0`. Diagrams are Mathlib's
  `YoungDiagram`, partitions `Nat.Partition n`, with `YoungDiagram.ofPartition`. A skew shape is a
  pair `inner ≤ outer` in that argument order, written `outer/inner` or `λ/μ`, as in
  `TauCeti.SkewSemistandardYoungTableau inner outer` and
  `TauCeti.SkewStandardYoungTableau inner outer`. Standard tableaux of straight shape are
  `TauCeti.StandardYoungTableau μ`, and `f^μ` is `TauCeti.standardCount μ`. In examples rows are
  separated by `/`.
- **Two reading words.** The *Knuth reading word* reads the rows from the bottom up, each from left
  to right; it is `knuthReadingWord` of §1.1 and the word meant whenever a tableau is said to be
  Knuth equivalent to something. The *Littlewood–Richardson reading word* reads the rows from the
  top down, each from right to left; it is Tau Ceti's
  `TauCeti.SkewSemistandardYoungTableau.readingWord`. Each is the reverse of the other. Tau Ceti's
  `TauCeti.StandardYoungTableau.rowWord`, the row index of each label, is a third word.
- **Knuth relations.** `x z y ≡ z x y` for `x ≤ y < z` and `y x z ≡ y z x` for `x < y ≤ z`, inside any
  word, as in SchurWeyl §7.1. The weak inequalities are needed for repeated letters.
- **Slides.** Inward and reverse slides are those of SchurWeyl §7.1: in an inward slide the smaller of
  the right and lower neighbours of the hole moves in, the lower one on ties. `rect T` is the
  rectification of SchurWeyl §7.1.
- **Insertion.** A tableau of straight shape with entries in a linear order is a list of rows with
  `List.IsTableauRows`. For a word `w`, `P(w)` is `(TauCeti.robinsonSchensted w).1` and the
  recording word is `(TauCeti.robinsonSchensted w).2`. A permutation `σ` of `Fin n` is read as the
  word `σ(0) ⋯ σ(n − 1)`, and `RSK(σ) = (P(σ), Q(σ))` is `TauCeti.rsk n σ`.
- **Matrices.** A finitely supported matrix `A : α × β →₀ ℕ` is identified with its two-line array:
  the multiset of index pairs, each `(a, b)` taken `A(a, b)` times, sorted lexicographically, the
  top letter `a` first. It is a list `ws` of pairs for which `ws.map toLex` is weakly sorted.
  `RSK(A)` is `TauCeti.robinsonSchenstedKnuth ws`, whose two lists of rows are tableaux of one
  shape: bottom letters are inserted, so the column sums of `A` are the content of `P(A)`, and top
  letters are recorded, so the row sums of `A` are the content of `Q(A)`.
- **Descents.** Descents of words are those of WordAndPermutationStatistics §1.1, zero-indexed. A
  standard skew tableau has a descent at `i` when the entry `i + 1` lies in a row strictly below the
  entry `i`, as in SymmetricFunctions §2.6.
- Counts are natural numbers.

## Layer 0: adjacent swaps, promotion and evacuation of linear extensions

Throughout this layer `P` is a finite partial order with `p` elements.

### 0.1 The operators `τ_i`

For `i + 1 < p` let `τ_i : LinExt P → LinExt P` exchange the elements in positions `i` and `i + 1`
when they are incomparable, and fix `w` otherwise; for `i + 1 ≥ p` let `τ_i` be the identity. Prove:

- `τ_i` preserves linear extensions, is an involution, and commutes with `τ_j` for `|i − j| > 1`;
- hence, for the Coxeter matrix on `Fin (p − 1)` with entry `0` (no relation) between neighbours
  `i, i + 1` and `2` between other distinct indices, whose group is `G_p`, there is a homomorphism
  `G_p →* Equiv.Perm (LinExt P)` sending the `i`-th generator to `τ_i`;
- any two linear extensions of `P` are related by a word in the `τ_i`, so this action is transitive.

In any monoid with elements `τ_0, τ_1, …` define the words `δ_j = τ_0 τ_1 ⋯ τ_(j−1)`,
`γ_j = δ_j δ_(j−1) ⋯ δ_1` and `γ*_j = ∏_(k=0)^(j−1) τ_(j−1) τ_(j−2) ⋯ τ_k`. Prove that if `τ_i² = 1`
for all `i` and `τ_i τ_j = τ_j τ_i` whenever `|i − j| > 1`, then

`γ_j² = 1`, `(γ*_j)² = 1`, `δ_j^(j+1) = γ_j γ*_j` and `δ_j γ_j δ_j = γ_j`.

The last identity is `δ_j γ_j = γ_j δ_j⁻¹` without an inverse.

*Source:* Stanley, *Promotion and evacuation*, Lemma 2.2 (p. 6, in a monoid); EC1 §3.20, Lemma
3.20.2 (p. 376); Haiman 1992, Lemma 2.7; Axiom
`EnumerativeCombinatorics/Poset/Promotion/TauOperator.lean`.

*Needs:* LabelledPosetsAndRankSelection §1.1; Mathlib `CoxeterMatrix`, `CoxeterMatrix.Group`,
`PresentedGroup.toGroup`.

*Suggested form:* `tau`, `tau_involutive`, `tau_comm`, `promotionCoxeterMatrix`,
`promotionGroupHom`, `deltaWord`, `gammaWord`, `gammaStarWord`, `words_relations` in
`Suggested.lean`.

**Checks.**

- On a chain every `τ_i` is the identity. On the three-element antichain `τ_0 τ_1` has order `3`; for
  `P = {a < c, b}`, with the three extensions `abc`, `acb`, `bac`, it also has order `3`.
- `j = 2`: `γ_2 = τ_0 τ_1 τ_0` and `γ*_2 = τ_1 τ_0 τ_1`. In `G_3` the element `τ_0 τ_1` has infinite
  order and these two differ, so a proof using the braid relation proves too little.

### 0.2 Promotion and evacuation

*Promotion.* For `p ≥ 1` and `w ∈ LinExt P` with position function `f = w⁻¹`, the *sliding chain* is
`t_0 = w(0)` and, while `t_k` is not maximal, `t_(k+1)` the element covering `t_k` whose position is
least; let `t_m` be its last element. Define `∂w` by its position function: `t_k` goes to
`f(t_(k+1)) − 1` for `k < m`, `t_m` goes to `p − 1`, and every other `x` goes to `f(x) − 1`. For
`p = 0`, `∂` is the identity.

*Evacuation.* Let `t` be the last element of `∂w`. Then `εw` has `t` in position `p − 1`, and its first
`p − 1` letters are the evacuation of the first `p − 1` letters of `∂w`, a linear extension of
`P \ {t}`. *Dual evacuation* is `ε* = (·)* ∘ ε_(Pᵒᵈ) ∘ (·)*`, where `w*` is the reversed word, a linear
extension of `Pᵒᵈ`.

Prove:

- `∂w` and `εw` are linear extensions, `∂` is the action of the word `δ_(p−1)`, `ε` that of `γ_(p−1)`
  and `ε*` that of `γ*_(p−1)`; so `∂ = τ_(p−2) ∘ ⋯ ∘ τ_1 ∘ τ_0`;
- `∂` is a bijection, with inverse `τ_0 ∘ ⋯ ∘ τ_(p−2)`, and `∂⁻¹ = (·)* ∘ ∂_(Pᵒᵈ) ∘ (·)*`;
- Schützenberger's theorem: `ε ∘ ε = id`, `ε* ∘ ε* = id`, `∂^p = ε* ∘ ε` and `∂ ∘ ε ∘ ∂ = ε`;
- naturality: an order isomorphism `P ≃o P'` carries `τ_i`, `∂`, `ε`, `ε*` of `P` to those of `P'`.

*Source:* Stanley, *Promotion and evacuation*, Theorem 2.1 (pp. 4–5) and its proof (pp. 7–8); EC1
Theorem 3.20.1 (p. 375); Schützenberger 1972; Axiom
`EnumerativeCombinatorics/Poset/Promotion/PromotionEvacuation.lean`.

*Needs:* §0.1; LabelledPosetsAndRankSelection §1.1; Mathlib `CovBy`, `IsMax`, `OrderDual`.

*Suggested form:* `promotion`, `evacuation`, `dualEvacuation` as words, `IsPromotionChain`,
`promotion_eq_slide`, `promotion_evacuation` in `Suggested.lean`.

**Checks.**

- *The order of composition*, on the N-shaped poset `a < c`, `b < c`, `b < d`, with five linear
  extensions. `∂` exchanges `abcd` and `badc` and has the cycle `abdc ↦ bdac ↦ bacd ↦ abdc`; `ε`
  exchanges `abcd ↔ badc` and `bacd ↔ bdac` and fixes `abdc`; `ε*` exchanges `abcd ↔ badc` and
  `abdc ↔ bdac` and fixes `bacd`. So `∂⁴(abdc) = bdac = ε*(ε(abdc))`, while
  `ε(ε*(abdc)) = ε(bdac) = bacd`: the formula with the two factors exchanged is false.
- `∂(abdc)` by sliding: the chain is `a, c`, with `c` in position `3`; `a` goes to position `2`, `c` to
  `3`, `b` to `0` and `d` to `1`, giving `bdac`.
- On the antichain with `p` elements `∂` is the cyclic shift of the word, `ε` its reversal, and
  `∂^p = id`.
- `P = {a < c, b}`: `∂` is the cycle `abc ↦ bac ↦ acb ↦ abc`; `ε` and `ε*` both fix `abc` and exchange
  the other two.

### Dependencies

LabelledPosetsAndRankSelection §1.1 and Mathlib.

## Layer 1: reading words, Knuth classes, standardization and insertion

### 1.1 Reading words of tableaux and Knuth classes

Define the Knuth reading word `knuthReadingWord T` of a skew semistandard tableau, its rows from the
bottom up, each from left to right, and prove `knuthReadingWord T = T.readingWord.reverse`. Define it
for standard skew tableaux through `toSemistandard`, and for a list of rows, listed top to bottom, as
`rowsKnuthReadingWord rows = rows.reverse.flatten`; prove that a straight skew tableau and its list of
rows under the conversions of SchurWeyl §7.1 have the same Knuth reading word.

Write `KnuthEquiv` for SchurWeyl §7.1's Knuth equivalence of words over a linear order `α`. Define the
congruence `knuthCon α` on `FreeMonoid α` generated by the Knuth relations and the *plactic monoid*
`Plactic α`, its quotient. Prove that `knuthCon` on words is `KnuthEquiv`, and that Knuth equivalence
is preserved by strictly monotone relabelling of letters. Prove:

- every word satisfies `KnuthEquiv w (rowsKnuthReadingWord P(w))`, and
  `P(rowsKnuthReadingWord rows) = rows` for every tableau, so the reading word is injective on
  tableaux of all shapes jointly;
- each Knuth class contains the reading word of exactly one tableau, and the class of a tableau `T`
  is `{v | P(v) = T}`;
- `w ↦ P(w)` induces a bijection from `Plactic α` onto tableaux, under which the product of the
  classes of `T` and `U` is the tableau obtained by inserting the reading word of `U` into `T`;
- for a tableau `P` and a letter `k`, the reading word of `P` with `k` inserted is Knuth equivalent to
  `rowsKnuthReadingWord P ++ [k]`;
- Knuth equivalence is preserved by deleting all letters `≥ k`, and by deleting all letters `< k`;
  hence the *small-letter lemma*: the insertion tableau of the letters of `w` below `k` is `P(w)` cut
  to its entries below `k`, empty rows dropped.

The equivalence `KnuthEquiv u v ↔ P(u) = P(v)` is SchurWeyl §7.1's and is used here.

*Source:* Fulton, §§2.1, 3.1 (and Ch. 3, the proofs); Sagan, §3.4; Lascoux–Schützenberger 1981; EC2
§A1.1, Theorems A1.1.4 and A1.1.6, Lemmas A1.1.8 and A1.1.10; Axiom
`EnumerativeCombinatorics/YoungTableau/Knuth/`.

*Needs:* SchurWeyl §7.1; Tau Ceti `TauCeti.SkewSemistandardYoungTableau`,
`TauCeti.SkewSemistandardYoungTableau.readingWord`, `TauCeti.SkewStandardYoungTableau`,
`TauCeti.robinsonSchensted`, `TauCeti.rowInsert`, `List.IsTableauRows`; Mathlib `FreeMonoid`,
`conGen`, `Con.Quotient`, `Relation.EqvGen`.

*Suggested form:* `knuthReadingWord`, `rowsKnuthReadingWord`, `knuthCon`, `Plactic`,
`knuthEquiv_rowsKnuthReadingWord_robinsonSchensted`, `robinsonSchensted_rowsKnuthReadingWord`,
`existsUnique_isTableauRows_knuthEquiv`, `exists_plactic_equiv`, `robinsonSchensted_filter_lt` in
`Suggested.lean`.

**Checks.**

- The skew tableau of shape `(4,4,3)/(2)` with rows `· · 1 2`, `3 5 6 8`, `4 7 9` has Knuth reading
  word `4 7 9 3 5 6 8 1 2`; its Littlewood–Richardson reading word is `2 1 8 6 5 3 9 7 4`.
- `1 2 1 ≡ 2 1 1` by the first relation with `x = y = 1`, `z = 2`, and both insert to `1 1 / 2`;
  `1 0 1 ≡ 1 1 0` by the second with `x = 0`, `y = z = 1`, and both insert to `0 1 / 1`. Relations
  requiring three distinct letters apply to none of these words.
- Reading the rows from the top down instead would give `0 1 / 2` the word `0 1 2`, which inserts to
  one row.
- The plactic monoid of `{0}` is `ℕ` under addition; on `{0, 1}` it is not commutative: `0 1` inserts
  to a row and `1 0` to a column.

### 1.2 Standardization and insertion

The standardization `standardize w`, a permutation numbering equal letters from left to right, is
that of WordAndPermutationStatistics §1.1. For a word `w` given as a list, `stdWord w` is the same
permutation written as a word in `0, …, n − 1`. Prove:

- for words `u`, `v` of the same length, over possibly different linear orders,
  `standardize u = standardize v` if and only if `u_i ≤ u_j ⇔ v_i ≤ v_j` for all positions `i < j`;
- insertion is equivariant under a strictly monotone map `f` of letters: `P(f(w)) = f(P(w))`, with the
  same recording word;
- `w` and `stdWord w` have the same recording word, and `P(w)` is obtained from `P(stdWord w)` by
  replacing each label `k` by the `k`-th smallest letter of `w` (*destandardization*);
- standardization preserves Knuth equivalence;
- for a skew semistandard tableau `T`, the Knuth reading word of its standardization in the sense of
  SchurWeyl §7.1 is the standardization of its Knuth reading word;
- for a matrix with two-line array `ws`, let `π` be the standardization of the bottom word. Then
  `P(A)` and `Q(A)` are obtained from `P(π)` and `Q(π)` by replacing the label `k` of `P(π)` by the
  `k`-th smallest bottom letter and the label `k` of `Q(π)` by the `k`-th top letter.

*Source:* EC2 Lemma 7.11.6; Fulton, §4.1; Axiom `EnumerativeCombinatorics/YoungTableau/RSK.lean`.

*Needs:* §1.1; WordAndPermutationStatistics §1.1; SchurWeyl §§7.1–7.2; Tau Ceti
`TauCeti.robinsonSchensted`, `TauCeti.rsk`, `TauCeti.robinsonSchenstedKnuth`; Mathlib
`List.mergeSort`.

*Suggested form:* `standardize_eq_iff`, `stdWord`, `robinsonSchensted_map_of_strictMono`,
`robinsonSchensted_stdWord_snd`, `robinsonSchensted_stdWord_fst`, `knuthEquiv_stdWord` in
`Suggested.lean`.

**Checks.**

- `0 0` and `0 1` both standardize to `0 1`, and no map of letters sends `0 0` to `0 1`: words with the
  same standardization need not be relabellings of each other. The criterion compares positions
  `i < j` only; for `i = 1`, `j = 0` the two words differ, as `0 ≤ 0` but not `1 ≤ 0`.
- `standardize (1 0 1) = 1 0 2`, `P(1 0 2) = 0 2 / 1`, and replacing labels by the sorted letters
  `0, 1, 1` gives `0 1 / 1 = P(1 0 1)`.
- Numbering the letters of `1 1` from right to left would give `1 0`, which inserts to a column, while
  `P(1 1)` is a row.

### 1.3 Greene invariants, the first row and longest subsequences

For a relation `r` on `α`, a word `w` and `k ∈ ℕ`, let `maxUnionLength r w k` be the largest size of a
union of `k` sets of positions of `w` on each of which `w` is an `r`-chain in the order of positions.
Write `I_k(w)` for `r = (≤)`, the weakly increasing case, and `D_k(w)` for `r = (>)`, the strictly
decreasing case. SchurWeyl §7.1 proves Greene's theorem: `I_k(w)` is the sum of the first `k` row
lengths of `P(w)`. Prove:

- *Dual theorem.* `D_k(w)` is the sum of the first `k` column lengths of `P(w)`.
- *Shapes.* `P(u)` and `P(v)` have the same shape iff `I_k(u) = I_k(v)` for all `k`, iff
  `D_k(u) = D_k(v)` for all `k`; with `λ` the shape of `P(w)`, `I_(k+1)(w) − I_k(w)` is the length of
  row `k` and `D_(k+1)(w) − D_k(w)` that of column `k`. In particular Knuth equivalent words have the
  same `I_k` and `D_k`.
- *The first row.* For `k ≥ 1` not exceeding the length of the first row of `P(w)`, the `k`-th entry of
  that row is the least letter `a` such that `w` has a weakly increasing subsequence of length `k`
  with last letter `a`; for larger `k` there is no such subsequence. For a word without repeated
  letters, the letter `w_i` enters the first row in the column `k − 1` where `k` is the length of the
  longest increasing subsequence ending at position `i`.
- *Erdős–Szekeres.* A word of length greater than `pq` has `I_1 > p` or `D_1 > q`.
- *Counts.* For permutations of `n` letters, with `is = I_1` and `ds = D_1`: the number with `is = p`
  is `Σ (f^λ)²` over `λ ⊢ n` with `λ_0 = p`, and the number with `is = p` and `ds = q` is the sum over
  those `λ` that also have `q` rows.

*Source:* Schensted 1961; Greene 1974; Sagan, §§3.3, 3.5; Fulton, Ch. 3; EC2 Theorems 7.23.13,
7.23.17, A1.1.1; Axiom `EnumerativeCombinatorics/YoungTableau/{GreeneTheorem,Schensted}.lean`.

*Needs:* §§1.1–1.2; SchurWeyl §7.1; Tau Ceti `TauCeti.robinsonSchensted`, `TauCeti.rsk`,
`TauCeti.standardCount`,
`TauCeti.exists_sortedLE_sublist_length_iff_le_length_headD_robinsonSchensted_fst`.

*Suggested form:* `maxUnionLength`, `colLength`, `maxUnionLength_gt_eq_sum_colLength`,
`map_length_robinsonSchensted_eq_iff`, `isLeast_getElem_firstRow`,
`lt_maxUnionLength_or_lt_maxUnionLength`, `card_perm_maxUnionLength_eq` in `Suggested.lean`.

**Checks.**

- `w = 2 0 3 1` has `P(w) = 0 1 / 2 3`. Increasing subsequences of length 1 end at least in `0`; those
  of length 2 are `2 3`, `0 3` and `0 1`, with least final letter `1`.
- *The length of the first row does not determine how it is updated.* `1 2` and `0 1` both have
  `I_1 = 2`. Appending `1` gives `1 2 1` with `I_1 = 2` and `0 1 1` with `I_1 = 3`.
- `0 0` has shape `(2)`, `I_1 = 2` and `D_1 = 1`. Weakly decreasing chains would give `D_1 = 2`, which
  is not a column length, and strictly increasing ones `I_1 = 1`, not a row length.
- `n = 3`: `is` takes the values `1, 2, 3` on `1, 4, 1` permutations. `1 0 3 2` has length `2 · 2` and
  `is = ds = 2`, so the bound of Erdős–Szekeres is sharp.

### 1.4 Dual row insertion and column insertion

*Dual row bumping* of a letter `x` into a strictly increasing row replaces the leftmost entry at least
`x`, or appends `x` when there is none; *dual row insertion* bumps the replaced entry into the next
row, as `TauCeti.rowInsert` does. For a tableau `T` let *column insertion* `x → T` be dual row
insertion of `x` into the list of columns of `T`: `x` replaces the topmost entry at least `x` of the
first column, the replaced entry goes to the next column, and so on, or `x` is put at the foot of the
column. Prove:

- dual row insertion preserves transposes of tableaux (strictly increasing rows, weakly increasing
  columns) and adds one cell at an addable position; so `x → T` is a tableau with one cell more;
- the reading word of `x → T` is Knuth equivalent to `x` followed by the reading word of `T`; hence
  `P(x w) = x → P(w)`, and `P(w_0 ⋯ w_(n−1)) = w_0 → (w_1 → ⋯ (w_(n−1) → ∅))`;
- row and column insertion commute: `(x → T) ← y = x → (T ← y)`, where `T ← y` is
  `TauCeti.rowInsert y T`;
- reverse dual row insertion from a corner undoes dual row insertion.

For permutations these facts and the transposition of columns into rows give a second proof of
`P(reverse σ) = P(σ)ᵗ`, which is SchurWeyl §7.2's.

*Source:* Sagan, §3.2; Fulton, §1.1 and Appendix A.2; Knuth 1970.

*Needs:* §1.1; SchurWeyl §7.1; Tau Ceti `TauCeti.rowBump`, `TauCeti.rowInsert`,
`TauCeti.robinsonSchensted`, `List.IsTableauRows`.

*Suggested form:* `dualRowBump`, `dualRowInsert`, `dualRowInsertIndex`, `transposeRows`, `colInsert`,
`isTableauRows_colInsert`, `robinsonSchensted_cons_fst`, `rowInsert_colInsert` in `Suggested.lean`.

**Checks.**

- `1 → (1 2)` is `1 1 2`: the letter `1` replaces the equal entry of the first column, the old `1`
  replaces `2`, and `2` is put in the third column. This is `P(1 1 2)`. A rule that bumped only
  strictly larger entries would put the second `1` below the first, which is not a tableau.
- `2 0 1`: `1 → ∅ = 1`, `0 → 1 = 0 1`, `2 → (0 1) = 0 1 / 2 = P(2 0 1)`.

### Dependencies

SchurWeyl §§7.1–7.2; WordAndPermutationStatistics §1.1; Tau Ceti's row insertion.

## Layer 2: skew tableaux, jeu de taquin and evacuation

### 2.1 Jeu de taquin equivalence, restriction and relabelling

On the type `Σ inner outer, SkewSemistandardYoungTableau inner outer` define *jeu de taquin
equivalence* `JdtEquiv` as the equivalence relation generated by the inward slides of SchurWeyl §7.1.
Independence of the order of slides is SchurWeyl §7.1's. Prove:

- a single inward slide preserves the Knuth class of the Knuth reading word;
- `JdtEquiv S T ↔ rect S = rect T ↔ KnuthEquiv (knuthReadingWord S) (knuthReadingWord T)`, and
  `JdtEquiv` is the reflexive–transitive closure of inward and reverse slides;
- each class contains exactly one tableau of straight shape, and `rect T = P(knuthReadingWord T)`;
- for a word `w` of length `n`, the skew tableau `T_w` of shape `(n, n−1, …, 1)/(n−1, …, 1, 0)` with
  `w_k` in the cell `(n − 1 − k, k)` has Knuth reading word `w`, so `rect T_w = P(w)`.

For a skew semistandard tableau `T` of shape `λ/μ` and `a ≤ b` define the *restriction* `T|_[a,b)`:
its entries in `[a, b)`, on the skew shape whose outer and inner diagrams are `μ` with the cells of
entry less than `b` and with those of entry less than `a`. Prove that a slide of `T` restricts to a
slide or to the identity on `T|_[a,b)`, so `JdtEquiv S T` implies
`JdtEquiv (S|_[a,b)) (T|_[a,b))`; that slides commute with strictly monotone relabelling `ℕ → ℕ`; and
that the descent set of a standard skew tableau is unchanged by slides, hence equals that of `rect T`.

*Source:* Fulton, §§1.2, 2.1, 3.1; Sagan, §3.7; Adin–Roichman, Prop. 4.3 and Definition 4.7; EC2
§A1.2, Lemma A1.2.3, Theorem A1.2.4; Axiom
`EnumerativeCombinatorics/YoungTableau/JeuDeTaquin/{SlideKnuth,Rectify,RestrictEntries,Relabel,DescentSet}.lean`.

*Needs:* §1.1; SchurWeyl §7.1; SymmetricFunctions §2.6; Tau Ceti
`TauCeti.SkewSemistandardYoungTableau`, `TauCeti.SkewStandardYoungTableau`,
`YoungDiagram.IsCorner`, `YoungDiagram.IsAddable`; Mathlib `Relation.EqvGen`.

**Checks.**

- Shape `(2,1)/(1)`: with `1` at `(0,1)` and `0` at `(1,0)` the reading word is `0 1` and the tableau
  rectifies to the row `0 1`; with the entries exchanged it rectifies to the column `0 / 1`, and has a
  descent at `0`, as the column does.
- Ties: the hole at `(0,0)` of `· 1 / 1 2` takes the lower `1` and the slide ends in `1 1 / 2`; moving
  the right `1` would leave `1 2 / 1`, which is not a tableau.
- `w = 1 0 2`: `T_w` has `1` at `(2,0)`, `0` at `(1,1)`, `2` at `(0,2)`, and rectifies to `0 2 / 1`.
- The restriction of `0 1 / 2` to `[1, 3)` has `1` at `(0,1)` and `2` at `(1,0)` on `(2,1)/(1)`, and
  rectifies to the column `1 / 2 = P(2 1)`.

### 2.2 Skew tableaux as chains of diagrams

The covers `μ ⋖ ν` of Young's lattice are the pairs `ν = μ.addCell c` with `c` addable to `μ`
(PartitionProductsAndShapes §4.1). Construct:

- for diagrams `μ`, `λ`, the equivalence between standard skew tableaux of shape `λ/μ` and saturated
  chains `μ = κ_0 ⋖ κ_1 ⋖ ⋯ ⋖ κ_N = λ`, `N = |λ| − |μ|`, where `κ_k` consists of `μ` and the cells
  labelled below `k`; on straight shapes `κ_k` is
  `TauCeti.StandardYoungTableau.initialDiagram T k` for `k < N`;
- for `d ∈ ℕ`, the equivalence between skew semistandard tableaux of shape `λ/μ` with entries below
  `d` and chains `μ = κ_0 ≤ κ_1 ≤ ⋯ ≤ κ_d = λ` in which each `κ_(k+1)/κ_k` is a horizontal strip, in
  Tau Ceti's form `(κ (k+1)).InterlacedBy (κ k)`, where `κ_k` consists of `μ` and the cells with entry
  below `k`; the content of the tableau is `k ↦ |κ_(k+1)| − |κ_k|`;
- for `μ ≤ λ`, the equivalence between standard skew tableaux of shape `λ/μ` and the linear
  extensions of the skew cells under the product order of `ℕ × ℕ`, a label being a position; for
  `μ = ⊥` this is the equivalence for `TauCeti.StandardYoungTableau λ`;
- for `μ` with `ℓ` rows, the equivalence between standard tableaux of shape `μ` and lattice paths
  `0 = v_0, v_1, …, v_n = (μ_0, …, μ_(ℓ−1))` in `ℕ^ℓ` with unit coordinate steps in the cone
  `x_0 ≥ x_1 ≥ ⋯ ≥ x_(ℓ−1)`, through `TauCeti.StandardYoungTableau.latticeWordEquiv`.

Deduce that the linear extensions of the skew cells, the saturated chains and the standard skew
tableaux of shape `λ/μ` are equinumerous, and that the saturated chains from `⊥` to `μ` and the cone
paths to `μ` both number `f^μ`.

*Source:* Adin–Roichman, Definition 2.3 and §2.5 (linear extensions, chains in Young's lattice,
ballot sequences and lattice paths, with the skew case); EC2 Prop. 7.10.3; Axiom
`EnumerativeCombinatorics/YoungTableau/{StandardTableauCount,JeuDeTaquin/DiagramChain}.lean`.

*Needs:* LabelledPosetsAndRankSelection §1.1; PartitionProductsAndShapes §4.1; Tau Ceti
`TauCeti.SkewStandardYoungTableau`, `TauCeti.BoundedSkewSSYT`, `YoungDiagram.InterlacedBy`,
`TauCeti.StandardYoungTableau.initialDiagram`, `TauCeti.StandardYoungTableau.latticeWordEquiv`,
`YoungDiagram.IsAddable`, `YoungDiagram.addCell`; Mathlib `CovBy`, `YoungDiagram`.

*Suggested form:* `exists_skewStandard_equiv_chain`, `exists_boundedSkew_equiv_stripChain`,
`exists_skewStandard_equiv_linExt`, `nonempty_standardYoungTableau_equiv_conePath` in
`Suggested.lean`.

**Checks.**

- `μ = (2,1)`: the chains `⊥ ⋖ (1) ⋖ (2) ⋖ (2,1)` and `⊥ ⋖ (1) ⋖ (1,1) ⋖ (2,1)` are `0 1 / 2` and
  `0 2 / 1`; the cone paths are `(0,0), (1,0), (2,0), (2,1)` and `(0,0), (1,0), (1,1), (2,1)`.
- Shape `(2,1)`, `d = 2`: the tableaux `0 0 / 1` and `0 1 / 1` are the chains `⊥ ≤ (2) ≤ (2,1)` and
  `⊥ ≤ (1) ≤ (2,1)`. The chain `⊥ ≤ (1,1) ≤ (2,1)` is excluded: `(1,1)` has two cells in one column.
- `μ = λ`: one chain of length `0`, one empty tableau; for `d = 2` one chain, constant.

### 2.3 Jeu de taquin growth diagrams

Let `T` be a standard skew tableau of shape `λ/μ` with `N` cells and `R` a standard tableau of shape
`μ` with `M` cells, the *slide order*. Let `b_k` be the cell of `R` labelled `M − 1 − k` and
`μ_k = μ \ {b_0, …, b_(k−1)}`, a diagram of which `b_k` is a corner. Let `T_0 = T` and `T_(k+1)` the
inward slide of `T_k` into `b_k`, a slide that moves nothing being allowed. For `0 ≤ k ≤ M` and
`0 ≤ j ≤ N` let `G(k, j)` consist of `μ_k` and the cells of `T_k` with entries below `j`. Prove:

- *Boundary.* `G(0, ·)` is the chain of `T` and `G(M, ·)` that of `rect T` (§2.2); `G(·, 0)` is the
  chain of `R` read backwards; each step `G(k, j) ⋖ G(k, j+1)` and `G(k+1, j) ⋖ G(k, j)` is a cover.
- *Local rule.* For `k < M` and `j < N`, the diagrams `κ` with
  `G(k+1, j) ⋖ κ ⋖ G(k, j+1)` are exactly `G(k, j)` and `G(k+1, j+1)`. There are one or two such
  `κ`, so `G(k+1, j+1)` is `G(k, j)` if that is the only one, and the other one if there are two.
- *Symmetry.* The rule treats the two middle corners alike. Hence the standard skew tableau `S` of
  shape `λ/ν`, `ν` the shape of `rect T`, whose chain is `G(M, N) ⋖ G(M−1, N) ⋖ ⋯ ⋖ G(0, N)`,
  rectifies to `R`; and `(T, R) ↦ (S, rect T)` is a bijection, inverse to the same construction.
- *Counts.* The number of standard skew tableaux of shape `λ/μ` rectifying to a standard tableau `U`
  of shape `ν` depends only on `ν`, and multiplied by `f^μ` it is the number of standard skew
  tableaux of shape `λ/ν` whose rectification has shape `μ`.

*Source:* Fomin's appendix to EC2, pp. 422–425, Prop. A1.2.7; Haiman 1992; Sagan, §3.7; Axiom
`EnumerativeCombinatorics/YoungTableau/JeuDeTaquin/{SlideSequence,GrowthDiagramShape,GrowthLocalRule,GrowthSymmetry}.lean`.

*Needs:* §§2.1–2.2; SchurWeyl §7.1; Tau Ceti `YoungDiagram.IsCorner`, `YoungDiagram.erase`,
`TauCeti.standardCount`.

*Suggested form:* `natCard_rectify_mul_standardCount` in `Suggested.lean`, with rectification read as
insertion of the Knuth reading word (§2.1).

**Checks.**

- `λ = (2,1)`, `μ = (2)`: the slide into `(0,1)` moves nothing, since `(0,2)` and `(1,1)` are not
  cells of `λ`; such slides belong to the diagram.
- Between `(1)` and `(2,1)` lie `(2)` and `(1,1)`, so the two middle corners differ; between `(1)` and
  `(3)` lies only `(2)`, and they agree.
- `λ/μ = (2,1)/(1)`: one tableau rectifies to the row and one to the column, so the counts for
  `ν = (2)` and `ν = (1,1)` are `1`, and `1 · f^((1)) = 1` is the number of tableaux of shape
  `(2,1)/(2)` with rectification of shape `(1)`.

### 2.4 The operator Δ and evacuation by reflection

For a standard tableau `P` of straight shape with `N ≥ 1` cells let `ΔP` be the standard tableau
obtained by deleting the entry `0`, sliding into its cell, and lowering every entry by `1`. Let `evac`
be the evacuation of SchurWeyl §7.2. Prove:

- `Δ^k P` is `rect(P|_[k,N))` with every entry lowered by `k`;
- *entries of evacuation:* the entry of `evac P` in a cell `c` is less than `j` iff `c` lies in the
  shape of `Δ^(N−j) P`;
- *large letters:* `P(w|_(≥a)) = rect(P(w)|_[a,∞))` for a word `w` and a letter `a`, where `w|_(≥a)`
  keeps the letters at least `a`;
- *the triangle:* for `0 ≤ k ≤ j ≤ N` let `G_P(k, j)` be the shape of `rect(P|_[k,j))`, equivalently of
  the insertion tableau of the letters of the Knuth reading word of `P` in `[k, j)`. Then `G_P(0, ·)`
  is the chain of `P`, `G_P(k, k) = ∅`, and for `k < j < N` the diagrams `κ` with
  `G_P(k+1, j) ⋖ κ ⋖ G_P(k, j+1)` are exactly `G_P(k, j)` and `G_P(k+1, j+1)`, the local rule of
  §2.3. The row `G_P(0, ·)` determines the triangle;
- *reflection:* `G_(evac P)(k, j) = G_P(N − j, N − k)`. So the chain of `evac P` is
  `j ↦ G_P(N − j, N)`, the last column of the triangle read upwards.

The reflection `(k, j) ↦ (N − j, N − k)` is an involution, which gives a second proof that `evac` is
one, as SchurWeyl §7.2 states. `RSK(σ^♯) = (evac P(σ), evac Q(σ))` is SchurWeyl §7.11's.

*Source:* Fomin's appendix to EC2, pp. 425–428, Definition A1.2.8; Sagan, §3.9; Stanley, *Promotion
and evacuation*, §2; Axiom `EnumerativeCombinatorics/YoungTableau/Evacuation/`.

*Needs:* §§1.1, 2.1–2.3; SchurWeyl §§7.1–7.2.

*Suggested form:* `shapeTriangle`, `tableauTriangle`, `covBy_and_covBy_shapeTriangle_iff`,
`existsUnique_tableauTriangle_reflect` in `Suggested.lean`.

**Checks.**

- `P = 0 2 / 1`: the rows of the triangle, `j = k, …, 3`, are `∅, (1), (1,1), (2,1)`; `∅, (1), (2)`;
  `∅, (1)`; `∅`. The last column read upwards is `∅, (1), (2), (2,1)`, the chain of
  `evac P = 0 1 / 2`.
- In that triangle the square with `k = 0`, `j = 2` lies between `(1)` and `(2,1)`, with middle corners
  `(1,1)` and `(2)`.
- `w = 1 0 2`, `a = 1`: `w|_(≥1) = 1 2` inserts to the row `1 2`, and `P(w) = 0 2 / 1` restricted to
  `[1, 3)` rectifies to the same row.
- One row and one column are fixed by `evac`.

### 2.5 Promotion and evacuation of standard tableaux

Identify standard tableaux of shape `λ`, with `N` cells, with linear extensions of the cells of `λ` by
§2.2. Prove:

- `∂` becomes Schützenberger's promotion of tableaux: for `N ≥ 1`, delete the entry `0`, slide into its
  cell, lower every entry by `1`, and put `N − 1` in the vacated cell; so `ΔP` is `∂P` without its
  largest entry;
- `ε` becomes `evac` of SchurWeyl §7.2; hence the identities of §0.2 hold for tableaux:
  `∂^N = ε* ∘ ε` and `∂ ∘ evac ∘ ∂ = evac`;
- `G_(∂P)(k, j) = G_P(k + 1, j + 1)` for `0 ≤ k ≤ j < N`, in the notation of §2.4;
- transposition of tableaux commutes with `∂`, `ε` and `ε*`, by the naturality of §0.2 applied to
  the isomorphism `(i, j) ↦ (j, i)` from the cells of `λ` to those of `λᵗ`.

*Source:* Sagan, §3.9; Stanley, *Promotion and evacuation*, p. 3 (tableaux as linear extensions);
EC1 §3.20; EC2 Prop. A1.2.9; Axiom
`EnumerativeCombinatorics/YoungTableau/Evacuation/{PosetEvacuation,DeltaOperator}.lean`.

*Needs:* §§0.2, 2.2, 2.4; SchurWeyl §7.2.

*Suggested form:* `tableauTriangle_promotion`, `tableauTriangle_evacuation` in `Suggested.lean`.

**Checks.**

- `λ = (2,1)`: `∂` and `ε` both exchange `0 1 / 2` and `0 2 / 1`. For `P = 0 2 / 1`, `∂P = 0 1 / 2` and
  `ΔP = 0 1`.
- A one-row or one-column shape is a chain, with one linear extension, fixed by `∂` and `ε`.

### Dependencies

Layers 0–1; SchurWeyl §§7.1–7.2; SymmetricFunctions §2.6; LabelledPosetsAndRankSelection §1.1;
PartitionProductsAndShapes §4.1.

## Layer 3: matrix correspondences and growth diagrams of permutations

### 3.1 Symmetric matrices and involutions

For a matrix `A` of natural numbers on `α × α`, `α` linearly ordered, SchurWeyl §7.2 proves
`RSK(Aᵀ) = (Q(A), P(A))`. Prove:

- `Aᵀ = A` if and only if `P(A) = Q(A)`;
- `A ↦ P(A)` is a bijection from the symmetric matrices with row sums `r` onto the tableaux of
  content `r`, of any shape;
- for a permutation, `σ² = 1` if and only if `P(σ) = Q(σ)`, and `Σ_(λ ⊢ n) f^λ` is the number of
  involutions of `n` letters, the identity included;
- the trace of a symmetric matrix `A` is the number of columns of odd length of `P(A)`; in
  particular the fixed points of an involution `σ` are as many as the columns of odd length of
  `P(σ)`.

The same sum `Σ f^λ` is obtained from the commutation relation of Young's lattice as a
1-differential poset, the subject of DifferentialPosets; the bijection here refines it by shape and fixed points.

*Source:* Aigner, pp. 367–373, Theorem 8.15; Knuth 1970, §5; Adin–Roichman, Cor. 4.12 and Theorem
4.13; EC2 §7.13, Theorem 7.13.5 (2nd ed. p. 363), Cors. 7.13.6–7.13.9; Axiom
`EnumerativeCombinatorics/YoungTableau/RSK/Symmetry.lean`.

*Needs:* §§1.2–1.3; SchurWeyl §7.2; Tau Ceti `TauCeti.robinsonSchenstedKnuth`,
`TauCeti.robinsonSchenstedKnuthEquiv`, `TauCeti.rsk`, `Equiv.Perm.rsk_inv`,
`TauCeti.standardCount`.

*Suggested form:* `robinsonSchenstedKnuth_fst_eq_snd_iff`, `bijOn_robinsonSchenstedKnuth_symmetric`,
`sum_standardCount_eq_card_involutions`, `card_fixedPoints_eq_card_odd_colLen` in `Suggested.lean`.

**Checks.**

- `[[0,1],[1,0]]` has the array `(0,1), (1,0)` and `P = Q = 0 / 1`. `[[1,1],[0,0]]` has `P = 0 1` and
  `Q = 0 0`: the column sums `(1,1)` are the content of `P`, the row sums `(2,0)` that of `Q`.
- Row sums `(1,1)`: two symmetric matrices, the identity and `[[0,1],[1,0]]`, and two tableaux of
  content `(1,1)`, a row and a column. Their traces are `2` and `0`; the row has two columns of length
  `1`, the column none of odd length. Odd rows would give `0` and `2`.
- The involutions of `3` and `4` letters number `4 = 1 + 2 + 1` and `10 = 1 + 3 + 2 + 3 + 1`.

### 3.2 Dual RSK

For a `0`-`1` matrix on `α × β` of finite support, with two-line array `ws` (strictly increasing, since
no pair repeats), define `RSK*(A) = (P, Q)`: the bottom letters are inserted by dual row insertion
(§1.4), and each top letter is recorded in the new cell. Prove:

- `Pᵗ` is a tableau, `Q` is a tableau of the shape of `P`, the content of `P` is the column sums of `A`
  and that of `Q` the row sums;
- `A ↦ (P, Q)` is a bijection from the `0`-`1` matrices onto the pairs of one shape with `Pᵗ` and `Q`
  tableaux, the inverse using reverse dual row insertion;
- `Pᵗ` is the ordinary insertion tableau of the bottom word read backwards;
- comparing contents, the number of `0`-`1` matrices with row sums `ν` and column sums `μ`, for `μ`
  and `ν` partitions of `n`, is `Σ_ξ K_(ξᵗ μ) K_(ξ ν)`.

The last identity also follows at once from three expansions in Tau Ceti,
`TauCeti.stableEsymmPart_eq_sum_zeroOneMatrixCount_smul_stableMsymm`,
`TauCeti.stableEsymmPart_eq_sum_kostkaNumber_conjugate_smul_stableSchur` and
`TauCeti.stableSchur_eq_sum_kostkaNumber_smul_stableMsymm`; the bijection is the target. The dual
Cauchy identity is SymmetricFunctions §1.5's.

*Source:* Knuth 1970, §5; Fulton, Appendix A.4.3; EC2 §7.14, Theorem 7.14.2 (2nd ed. p. 367); Axiom
`EnumerativeCombinatorics/YoungTableau/DualRSK.lean`.

*Needs:* §1.4; Tau Ceti `TauCeti.robinsonSchenstedKnuth`, `TauCeti.appendToRow`,
`TauCeti.kostkaNumber`, `Nat.Partition.zeroOneMatrixCount`.

*Suggested form:* `dualRSK`, `dualRSK_fst`, `bijOn_dualRSK` in `Suggested.lean`.

**Checks.**

- The array `(0,0), (1,0)` has bottom word `0 0`: the second `0` bumps the first, so `P = 0 / 0` and
  `Q = 0 / 1`, where ordinary RSK gives `P = 0 0`, `Q = 0 1`. The array `(0,0), (0,1)` gives
  `P = 0 1`, `Q = 0 0` under both.
- The `64` matrices of size `2 × 3` match the pairs with `Pᵗ` on `{0, 1, 2}` and `Q` on `{0, 1}`.
- The array `(0,0), (0,0)` of the matrix `[[2]]` gives `P = 0 / 0` and `Q = 0 / 0`, which is not a
  tableau: the restriction to `0`-`1` matrices is needed.

### 3.3 The inversion poset and RSK growth diagrams

Let `S` be a finite subset of `α × β` whose points have distinct first and distinct second coordinates,
ordered by `(a, b) < (a', b')` iff `a < a'` and `b < b'`. Its *layer* `S_i`, `i ≥ 1`, consists of the
points at which the longest chain ending there has `i` elements. Prove that each layer is an antichain
along which the second coordinate decreases as the first increases, and that `(a, b) ↦ (b, a)` carries
layers to layers of the transposed set. For the points `(i, σ(i))` of a permutation, prove that
`σ(i)` enters the first row of the insertion tableau in column `k − 1` when `(i, σ(i)) ∈ S_k`; that
the first row of `P(σ)` lists the second coordinates of the last points of `S_1, S_2, …`, and that of
`Q(σ)` the first coordinates of their first points; and that the number of layers is `is(σ)`.

For `σ ∈ S_n` and `0 ≤ i, k ≤ n` let `G(i, k)` be the shape of the insertion tableau of the letters
below `k` among the first `i` letters of `σ`. Write `ν = G(i, k)`, `μ = G(i+1, k)`, `λ = G(i, k+1)`,
`ρ = G(i+1, k+1)`. Prove *Fomin's local rules*:

1. if `μ ≠ λ`, then `ρ = μ ∪ λ`;
2. if `μ = λ ≠ ν`, then `μ` is `ν` with a cell added in some row `r`, and `ρ` is `μ` with a cell added
   in row `r + 1`;
3. if `μ = λ = ν` and `σ(i) ≠ k`, then `ρ = ν`;
4. if `σ(i) = k`, then `μ = λ = ν`, and `ρ` is `ν` with a cell added in row `0`.

These rules, with `G(i, 0) = G(0, k) = ∅`, determine `G`. Prove that `G(n, ·)` is the chain of `P(σ)` and
`G(·, n)` that of `Q(σ)` (§2.2), and that the growth diagram of `σ⁻¹` is `(i, k) ↦ G(k, i)`, the rules
being symmetric in `μ` and `λ`. This proves `RSK(σ⁻¹) = (Q(σ), P(σ))` a second time, without the
library's `Equiv.Perm.rsk_inv`.

*Source:* Fomin 1994, 1995; Sagan, §5.2 (growths); EC2 §7.13, pp. 324–330, Lemmas 7.13.3–7.13.4;
Axiom `EnumerativeCombinatorics/YoungTableau/{InversionPoset,GrowthDiagram}.lean`.

*Needs:* §§1.1, 1.3, 2.2; Tau Ceti `TauCeti.rsk`, `TauCeti.robinsonSchensted`,
`YoungDiagram.IsAddable`, `YoungDiagram.addCell`; Mathlib `IsAntichain`.

*Suggested form:* `rskGrowth`, `rskGrowth_localRules`, `rskGrowth_inv` in `Suggested.lean`.

**Checks.**

- `σ = 2 0 1`, points `(0,2), (1,0), (2,1)`: `S_1 = {(0,2), (1,0)}`, `S_2 = {(2,1)}`. The first row of
  `P(σ) = 0 1 / 2` is `0 1`, from the last points; that of `Q(σ) = 0 2 / 1` is `0 2`, from the first
  points.
- For the same `σ`, `G(3, ·)` is `∅, (1), (2), (2,1)` and `G(·, 3)` is `∅, (1), (1,1), (2,1)`.
- `σ = 1 0`: at `i = k = 1`, `ν = ∅`, `μ = λ = (1)`, and rule 2 gives `ρ = (1,1)`. Adding the cell in the
  same row would give `(2)`, the shape of the identity.

### Dependencies

Layers 1–2; SchurWeyl §7.2; Tau Ceti's Robinson–Schensted–Knuth correspondence.

## Worked examples

- `σ = 1 0 2` is an involution with `P = Q = 0 2 / 1` (§3.1). Its columns have lengths `2` and `1`, and
  its one fixed point is `2`. The Knuth reading word of `P` is `1 0 2` itself (§1.1); the least final
  letters of increasing subsequences of lengths `1` and `2` are `0` and `2`, the first row (§1.3).
  `evac P = 0 1 / 2` (§2.4) is also `∂P` (§2.5).

## Downstream consumers

TableauEnumeration uses §1.2 and §§2.1–2.3 for the jeu de taquin form of the Littlewood–Richardson
rule, §1.3 for counts by longest subsequences, and §2.2 for border-strip tableaux. PlanePartitions
uses matrix RSK and the chains of §2.2.

## Scope and ownership

This roadmap owns: the operators `τ_i`, promotion and evacuation of linear extensions of a finite
poset (Layer 0); Knuth reading words, the plactic monoid and the representatives of Knuth classes;
the behaviour of insertion under standardization; the dual Greene theorem, the first row and the
counts by longest subsequences; dual row insertion and column insertion (Layer 1); jeu de taquin
equivalence, restriction and relabelling; skew tableaux as chains, linear extensions and cone paths;
jeu de taquin growth diagrams; the operator `Δ`, the triangle of shapes and evacuation by reflection;
tableau promotion (Layer 2); symmetric matrices, dual RSK, the inversion poset and RSK growth
diagrams (Layer 3).

Left to named roadmaps:

- RepresentationTheory/SchurWeyl §§7.1–7.2: skew tableaux and their conversions, slides,
  rectification and its independence of the order of slides, the Knuth relations, the
  characterization of Knuth equivalence by insertion tableaux, Greene's theorem for weakly increasing
  subsequences, standardization of skew tableaux, dual equivalence, Littlewood–Richardson tableaux,
  evacuation of tableaux, and RSK for words and matrices with `RSK(Aᵀ) = (Q, P)`; §7.11: the reverse
  complement law and `evac(Tᵗ) = evac(T)ᵗ`.
- LabelledPosetsAndRankSelection: linear extensions and `(P, γ)`-partitions.
- WordAndPermutationStatistics: standardization and descents of words.
- SymmetricFunctions: descents of standard skew tableaux, the Cauchy and dual Cauchy identities, and
  Littlewood's identity `Σ_λ s_λ = ∏(1 − x_i)⁻¹ ∏(1 − x_i x_j)⁻¹`.
- PartitionProductsAndShapes: the covers of Young's lattice. DifferentialPosets: the enumeration of
  chains and walks in differential posets by the commutation relation.
- TableauEnumeration: the Littlewood–Richardson rule by jeu de taquin, intertwining numbers,
  Berenstein–Zelevinsky patterns, descents of the RSK tableaux and double Eulerian identities,
  border-strip tableaux.
- PlanePartitions: plane partitions.

Outside this roadmap: cycle structure and cyclic sieving of promotion, promotion on chains of
general graded posets, crystal operators, shifted tableaux, and K-theoretic insertion.

## Exact supplier contracts

### From Mathlib

- `YoungDiagram` with its lattice order, `rowLen`, `colLen`, `transpose`, `ofRowLens`; `Nat.Partition`;
  `CovBy`, `IsMax`, `IsAntichain`, `OrderDual`, `OrderIso`.
- `CoxeterMatrix`, `CoxeterMatrix.Group`, `PresentedGroup.toGroup`, `Equiv.Perm`.
- `FreeMonoid`, `conGen`, `Con.Quotient`, `Relation.EqvGen`; `List.mergeSort`, `List.ofFn`,
  `List.Sublist`; `Finsupp`.

### From Tau Ceti

- **Tableaux** (`Combinatorics/Young/`): `TauCeti.SkewSemistandardYoungTableau`, its `readingWord`,
  `TauCeti.BoundedSkewSSYT` (`SkewTableau.lean`); `TauCeti.SkewStandardYoungTableau` with
  `toSemistandard` (`StandardTableau/Skew.lean`); `TauCeti.StandardYoungTableau` and
  `TauCeti.standardCount` (`StandardTableau/Basic.lean`), `initialDiagram`
  (`StandardTableau/Order.lean`), `rowWord`, `latticeWordEquiv` (`StandardTableau/LatticeWord.lean`),
  `toRows` (`StandardTableau/Rows.lean`); `YoungDiagram.IsCorner`, `YoungDiagram.erase`
  (`Corner.lean`), `YoungDiagram.IsAddable`, `YoungDiagram.addCell` (`Addable.lean`),
  `YoungDiagram.InterlacedBy` (`Interlacing.lean`); `TauCeti.kostkaNumber` (`Kostka.lean`).
- **Insertion**: `TauCeti.rowBump` (`RowInsertion.lean`); `TauCeti.rowInsert`, `TauCeti.appendToRow`,
  `List.IsTableauRows` (`Schensted/Basic.lean`); `TauCeti.robinsonSchensted`
  (`RobinsonSchensted.lean`); `TauCeti.rsk` (`RSK.lean`); `Equiv.Perm.rsk_inv`
  (`Schensted/Symmetry.lean`); `TauCeti.robinsonSchenstedKnuth` and
  `TauCeti.robinsonSchenstedKnuthEquiv`, RSK on two-line arrays (`KnuthCorrespondence.lean`);
  `TauCeti.exists_sortedLE_sublist_length_iff_le_length_headD_robinsonSchensted_fst`
  (`LongestSubsequence.lean`).
- **Counts**: `Nat.Partition.zeroOneMatrixCount` (`Combinatorics/Enumerative/Partition/GaleRyser.lean`).

### From TauCetiRoadmap.RepresentationTheory.SchurWeyl

Section 7.1 supplies slides with the tie rules of the Conventions, the inverse-slide law,
rectification and its independence of the order of slides, the Knuth relations, the characterization
of Knuth equivalence by insertion tableaux, Greene's theorem, and standardization of skew tableaux.
Section 7.2 supplies evacuation of standard tableaux and matrix RSK with `RSK(Aᵀ) = (Q(A), P(A))`.

### From TauCetiRoadmap.LabelledPosetsAndRankSelection

Section 1.1 supplies `LinExt P`, the linear extensions of a finite poset.

### From TauCetiRoadmap.WordAndPermutationStatistics

Section 1.1 supplies `standardize`, its invariance under strictly monotone relabelling and its value on
permutations, and descent sets of words.

### From TauCetiRoadmap.SymmetricFunctions

Section 2.6 supplies the descent set of a standard skew tableau.

### From TauCetiRoadmap.PartitionProductsAndShapes

Section 4.1 supplies the covers of Young's lattice, `μ ⋖ ν` iff `ν = μ.addCell c` with `c` addable.

## Provenance

The table maps sections to files of the Axiom formalization where a proof can be read. It is a reading
aid: Axiom's definitions are not prescriptive, and several differ from this roadmap's (its Knuth moves
use strict inequalities and are correct only for distinct letters, its slides move the right
neighbour on ties, its linear extensions are label functions).

| Section | Axiom files (under `EnumerativeCombinatorics/`) |
|---|---|
| §§0.1–0.2 | `Poset/Promotion/{TauOperator,PromotionEvacuation}.lean` |
| §1.1 | `YoungTableau/Knuth/{KnuthEquivalence,KnuthReadingWord}.lean` |
| §1.2 | `YoungTableau/RSK.lean` |
| §1.3 | `YoungTableau/{GreeneTheorem,Schensted}.lean`, `YoungTableau/Knuth/GreeneInvariants.lean` |
| §2.1 | `YoungTableau/JeuDeTaquin/{SlideKnuth,Rectify,RestrictEntries,Relabel,DescentSet}.lean`, `YoungTableau/Knuth/TwoRowExchange.lean` |
| §2.2 | `YoungTableau/StandardTableauCount.lean`, `YoungTableau/JeuDeTaquin/DiagramChain.lean` |
| §2.3 | `YoungTableau/JeuDeTaquin/{SlideSequence,GrowthDiagramShape,GrowthLocalRule,GrowthSymmetry}.lean` |
| §§2.4–2.5 | `YoungTableau/Evacuation/` |
| §3.1 | `YoungTableau/RSK/Symmetry.lean` |
| §3.2 | `YoungTableau/DualRSK.lean` |
| §3.3 | `YoungTableau/{InversionPoset,GrowthDiagram}.lean` |

## References

- B. E. Sagan, *The Symmetric Group: Representations, Combinatorial Algorithms, and Symmetric
  Functions*, 2nd ed., Graduate Texts in Mathematics 203, Springer, 2001. Chapter 3 and §5.2.
  <!-- UNVERIFIED: Sagan's section numbers are from memory. -->
- W. Fulton, *Young Tableaux*, London Mathematical Society Student Texts 35, Cambridge University
  Press, 1997. Chapters 1–4 and Appendix A.
  <!-- UNVERIFIED: Fulton's section numbers are from memory. -->
- M. Aigner, *A Course in Enumeration*, Graduate Texts in Mathematics 238, Springer, 2007. Pp.
  367–373, Theorem 8.15 (p. 370). <!-- UNVERIFIED: locators not checked against a copy. -->
- R. M. Adin, Y. Roichman, *Standard Young tableaux*, in M. Bóna (ed.), *Handbook of Enumerative
  Combinatorics*, CRC Press, 2015, pp. 895–974; in particular pp. 903–904 and 908–912. Section and
  result numbers are those of arXiv:1408.4497.
  <!-- UNVERIFIED: the printed chapter's page numbers and numbering. -->
- R. P. Stanley, *Promotion and evacuation*, Electron. J. Combin. 16(2) (2009), #R9. Result and page
  numbers are those of arXiv:0806.4717v2.
- [EC1] R. P. Stanley, *Enumerative Combinatorics*, vol. 1, 2nd ed., Cambridge University Press, 2012,
  §3.20. Page numbers are those of the author's version of 15 July 2011
  (https://math.mit.edu/~rstan/ec/).
- [EC2] R. P. Stanley, *Enumerative Combinatorics*, vol. 2, Cambridge University Press, 1999,
  §§7.10–7.14, 7.23 and Appendix 1 (by S. Fomin), §§A1.1–A1.2. Numbers and pages are those of this
  edition unless marked "2nd ed.", which refers to the second edition of 2023, whose Appendix 1 is
  numbered differently. The author's errata change two references on pp. 421–422 from Theorem A1.1.4
  to Theorem A1.1.6. Theorem numbers were taken from the Axiom blueprint; their wording was not
  compared with the printed book.
- M.-P. Schützenberger, *Promotion des morphismes d'ensembles ordonnés*, Discrete Math. 2 (1972),
  73–94.
- C. Schensted, *Longest increasing and decreasing subsequences*, Canad. J. Math. 13 (1961), 179–191.
- D. E. Knuth, *Permutations, matrices, and generalized Young tableaux*, Pacific J. Math. 34 (1970),
  709–727.
- C. Greene, *An extension of Schensted's theorem*, Adv. Math. 14 (1974), 254–265.
- A. Lascoux, M.-P. Schützenberger, *Le monoïde plaxique*, in *Noncommutative structures in algebra
  and geometric combinatorics*, Quad. Ric. Sci. 109 (1981), 129–156.
- M. Haiman, *Dual equivalence with applications, including a conjecture of Proctor*, Discrete Math. 99
  (1992), 79–113.
- S. Fomin, *Duality of graded graphs*, J. Algebraic Combin. 3 (1994), 357–404; *Schensted algorithms
  for dual graded graphs*, J. Algebraic Combin. 4 (1995), 5–45.
- Axiom Math, *Stanley's Enumerative Combinatorics formalized in Lean 4*,
  https://github.com/AxiomMath/EnumerativeCombinatorics, commit 21382f1, Apache-2.0; blueprint at
  https://enumerativecombinatorics.axiommath.ai/blueprint.html.
