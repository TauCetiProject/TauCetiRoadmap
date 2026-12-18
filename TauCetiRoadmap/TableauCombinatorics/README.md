# Roadmap: Knuth classes, jeu de taquin, growth diagrams and RSK complements

**Summary.** RepresentationTheory/SchurWeyl builds skew tableaux, jeu de taquin slides and
rectification, the Knuth relations, Greene's theorem, the Littlewood–Richardson rule, evacuation
and the Robinson–Schensted–Knuth correspondence (RSK). This roadmap builds the combinatorial
theory around those objects that the classical texts develop next: Knuth classes and the plactic
monoid, jeu de taquin equivalence and Fomin's growth diagrams, the jeu de taquin form of the
Littlewood–Richardson rule with its reformulations, and the enumerative corollaries of RSK.

The first group of results concerns Knuth classes. Read a tableau row by row from the bottom row
up, each row from left to right. Every word w is Knuth equivalent to the reading word of exactly
one tableau, its insertion tableau `P(w)`; Knuth equivalence is a congruence on the free monoid,
and its quotient, the plactic monoid, is in bijection with tableaux. The dual of Greene's
theorem holds: the largest union of k strictly decreasing subsequences of w has as many letters as
the first k columns of `P(w)`. Consequently a word of length greater than pq has a weakly
increasing subsequence of length greater than p or a strictly decreasing one of length greater
than q, and the number of permutations of n letters whose longest increasing subsequence has
length p is `Σ (f^λ)²`, the sum over the partitions λ of n with largest part p, where `f^λ` is
the number of standard tableaux of shape λ.

The second group concerns jeu de taquin. Two skew tableaux are related by a sequence of slides
exactly when their reading words are Knuth equivalent, so each jeu de taquin class contains
exactly one tableau of straight shape. Standard skew tableaux of shape λ/μ are saturated chains
from μ to λ in Young's lattice, and running all the slides of a rectification side by side gives
Fomin's growth diagram, a rectangle of Young diagrams in which every unit square obeys one local
rule; reading the rule in the other direction proves that rectifying the other half of the
diagram returns the order in which the slides were made. For every standard tableau P of shape ν,
the number of standard tableaux of shape λ/μ that rectify to P is the Littlewood–Richardson
coefficient `c^λ_(μν)`. From this follow two descriptions of the intertwining number
`⟨s_θ, s_σ⟩` of two skew Schur functions (as the number of pairs of standard tableaux with
mutually inverse reading words, and as the number of bijections between the two skew shapes that
carry the weak northwest order into the weak southwest order in both directions), and the
Berenstein–Zelevinsky description of `c^λ_(μν)` as the number of integer points of a polytope.

The third group consists of corollaries of RSK: the number of involutions of n letters is
`Σ_λ f^λ`; symmetric matrices of natural numbers with row sums α correspond to single
semistandard tableaux of content α; the dual correspondence matches `0`-`1` matrices with pairs of
tableaux of transposed shapes; the descent sets of the two RSK tableaux of a permutation w are those
of `w⁻¹` and of w, which gives `Σ_λ s_λ ⊗ s_λ = Σ_w F_(Des(w⁻¹)) ⊗ F_(Des(w))` in quasisymmetric
functions and the double Eulerian identity
`Σ_w q^(maj(w⁻¹)) t^(maj(w)) = Σ_(λ ⊢ n) (Σ_P q^(maj(P))) (Σ_Q t^(maj(Q)))`; and the skew characters
`χ^(λ/μ)(α) = Σ_T (−1)^(ht(T))`, the sums over border-strip tableaux.

RepresentationTheory/SchurWeyl supplies the slides, rectification, Knuth relations, Greene's
theorem, standardisation, dual equivalence, Littlewood–Richardson tableaux, evacuation and RSK.
SymmetricFunctions supplies skew Schur functions, ribbon Schur functions, quasisymmetric functions
with Gessel's expansion, and the principal specializations. PermutationStatistics supplies descent
sets and the major index of words. Tau Ceti's library supplies the tableau carriers, row insertion,
the Robinson–Schensted bijection with its symmetry `RSK(σ⁻¹) = (Q, P)`, rim hooks and the Specht
characters.

Layer 1 builds the reading words of tableaux and Knuth classes, standardization of words, and the
union-length invariants with the dual Greene theorem. Layer 2 builds jeu de taquin equivalence,
standard tableaux as chains, linear extensions and lattice paths, the jeu de taquin growth
diagrams, and the operator Δ behind evacuation. Layer 3 builds the jeu de taquin form of the
Littlewood–Richardson rule, the intertwining numbers and Berenstein–Zelevinsky patterns. Layer 4
builds the RSK complements: symmetric matrices, involutions, dual RSK, the inversion poset and
RSK growth diagrams. Layer 5 builds descents of tableaux with their quasisymmetric and
q-enumerative consequences, reverse semistandard tableaux and border-strip tableaux.

## Conventions

- **Cells, entries and shapes.** Cells are zero-indexed pairs `(i, j)`, row i and column j, rows
  numbered downwards; tableau entries, letters of words and labels of standard tableaux start at
  `0`. Diagrams are `YoungDiagram` and partitions `Nat.Partition n`, with
  `YoungDiagram.ofPartition`. A skew shape is a pair of diagrams `inner ≤ outer` in that argument
  order, written `outer/inner` or λ/μ in prose, as in
  `TauCeti.SkewSemistandardYoungTableau inner outer` and
  `TauCeti.SkewStandardYoungTableau inner outer`. Standard tableaux of straight shape are
  `TauCeti.StandardYoungTableau μ`; `f^μ` is `TauCeti.standardCount μ`.
- **Two reading words.** The *Knuth reading word* reads the rows from the bottom up, each row
  from left to right; it is the word of §1.1, `knuthReadingWord`, and the word whose Knuth class
  is meant whenever a tableau is said to be Knuth equivalent to something. The
  *Littlewood–Richardson reading word* reads the rows from the top down, each row from right to
  left; it is Tau Ceti's `TauCeti.SkewSemistandardYoungTableau.readingWord`, the word in
  `TauCeti.LRTableau` and in §3.2. The first is the reverse of the second. Tau Ceti's
  `TauCeti.StandardYoungTableau.rowWord` (the row index of each label) and
  `TauCeti.SkewSemistandardYoungTableau.rowReadingWord` (one row, read right to left) are other
  objects.
- **Knuth moves.** The elementary Knuth moves are `x z y ↦ z x y` for `x ≤ y < z` and
  `y x z ↦ y z x` for `x < y ≤ z`, inside any word, as in SchurWeyl §7.1; Knuth equivalence is the
  equivalence relation they generate. The weak inequalities are essential for repeated letters:
  the strict pattern `x < y < z` would separate `1 2 1` from `2 1 1`, which have the same
  insertion tableau.
- **Slides.** Inward slides into a corner of the inner diagram and reverse slides into an addable
  cell of the outer diagram are those of SchurWeyl §7.1: in an inward slide the smaller of the
  right and lower neighbours of the hole moves in, the lower one on ties; in a reverse slide the
  larger of the left and upper neighbours, the upper one on ties. On standard tableaux no ties
  occur. `rect T` is the rectification of SchurWeyl §7.1, a semistandard tableau of straight shape.
- **Insertion.** For a word w over a linear order, `P(w)` is the insertion tableau, given as the
  row list `(TauCeti.robinsonSchensted w).1`, and the recording data is
  `(TauCeti.robinsonSchensted w).2`. For a permutation σ of `Fin n`, its one-line word is
  `List.ofFn σ` and `RSK(σ) = (P(σ), Q(σ))` is `TauCeti.rsk n σ`; matrix RSK and RSK of words with
  tableau outputs are those of SchurWeyl §7.2.
- **Littlewood–Richardson coefficients.** `c^λ_(μν) = Nat.card (TauCeti.LRTableau μ λ ν)` (inner
  μ, outer λ, content ν).
- **Descents.** Descents of words and permutations, and the major index, are those of
  PermutationStatistics §1.1: zero-indexed, j is a descent of w when `j + 1 < n` and
  `w(j+1) < w(j)`, and `maj(w) = Σ_(j ∈ Des(w)) (j + 1)`. A standard (skew) tableau with n cells has
  a descent at `i < n − 1` when the entry `i + 1` lies in a row strictly below the entry `i`, as in
  SymmetricFunctions §5.3; `des` is the number of descents. Stanley's subsets of `{1, …, n − 1}`
  are the images under `j ↦ j + 1`.
- **Symmetric and quasisymmetric functions.** Λ is the stable ring `TauCeti.SymmetricFunction R`
  of SchurWeyl §7.5, with the Hall form; skew Schur functions `s_(λ/μ)` and ribbon Schur functions
  `r_α` are those of SymmetricFunctions §§2.2–2.3; QSym, `F_α` and `ι : Λ → QSym` are those of
  SymmetricFunctions §5.1. Counts are natural numbers; identities in Λ hold over every commutative
  ring, with counts cast.

## Layer 1: reading words, Knuth classes, standardization and Greene invariants

### 1.1 Reading words of tableaux and Knuth classes

Define the Knuth reading word `knuthReadingWord T` of a skew semistandard tableau
(`TauCeti.SkewSemistandardYoungTableau inner outer`), its rows from the bottom up, each from left
to right, and prove `knuthReadingWord T = T.readingWord.reverse`. Define it for standard skew
tableaux through `toSemistandard`, and for a list of rows (listed top to bottom, as in
`List.IsTableauRows`) as `rowsKnuthReadingWord rows = rows.reverse.flatten`; prove that a
straight skew tableau and its row list under the conversions of SchurWeyl §7.1 have the same Knuth
reading word.

The two Knuth relations and Knuth equivalence of words over a linear order α are SchurWeyl §7.1's
(the moves of the Conventions); this section writes `KnuthMove` for a single relation applied in
any context `u ++ · ++ v` and `KnuthEquiv = Relation.EqvGen KnuthMove` for the equivalence, using
SchurWeyl's names wherever its implementation gives them. Define the congruence `knuthCon α` on
`FreeMonoid α` generated by the moves and the plactic monoid `Plactic α`, the quotient
`(knuthCon α).Quotient`. Prove that `knuthCon` restricted to words is `KnuthEquiv`, that
`KnuthEquiv` is the reflexive–transitive closure of the symmetric closure of `KnuthMove`, and that
it is preserved by `List.map` along a strictly monotone map.

Prove: every word w satisfies `KnuthEquiv w (rowsKnuthReadingWord P(w))`; for every row list of a
tableau, `P(rowsKnuthReadingWord rows) = rows`; the Knuth reading word is injective on tableaux of
all shapes jointly; each Knuth class contains the Knuth reading word of exactly one tableau, and
the class of a tableau T is `{v | P(v) = T}`; the plactic monoid is in bijection with the tableaux
(row lists with `List.IsTableauRows`), multiplication corresponding to inserting the Knuth reading
word of the second tableau into the first. Prove that Knuth equivalence is preserved by deleting
all letters at least k, and by deleting all letters less than k; deduce the small-letter
insertion lemma `P(w|_(<k))` = the rows of `P(w)` cut to their entries less than k, the empty
rows dropped, for every word (repeated letters allowed). Prove that inserting a letter k into a
tableau P gives a tableau whose Knuth reading word is Knuth equivalent to
`rowsKnuthReadingWord P ++ [k]`. (Stanley EC2 Def A1.1.5, Thms A1.1.4, A1.1.6, Lemmas A1.1.8,
A1.1.10, equation (A1.126) and p. 418; Fulton, *Young Tableaux*, §§2.1, 3.1; Lascoux–Schützenberger.)

The equivalence `KnuthEquiv u v ↔ P(u) = P(v)` is SchurWeyl §7.1's insertion-tableau
characterisation and is used here, not restated.

*Source:* EC2 Appendix 1 §A1.1; Axiom `EnumerativeCombinatorics/YoungTableau/Knuth/`.

*Needs:* SchurWeyl §7.1; Tau Ceti `TauCeti.SkewSemistandardYoungTableau`,
`TauCeti.SkewSemistandardYoungTableau.readingWord`, `TauCeti.SkewStandardYoungTableau`,
`TauCeti.robinsonSchensted`, `TauCeti.rowInsert`, `List.IsTableauRows`; Mathlib `FreeMonoid`,
`conGen`, `Con.Quotient`, `Relation.EqvGen`.

*Suggested form:* `knuthReadingWord`, `rowsKnuthReadingWord`, `KnuthMove`, `KnuthEquiv`,
`knuthCon`, `Plactic`, `knuthEquiv_rowsKnuthReadingWord_robinsonSchensted`,
`robinsonSchensted_rowsKnuthReadingWord`, `existsUnique_isTableauRows_knuthEquiv`,
`robinsonSchensted_filter_lt` in `Suggested.lean`.

**Checks.**

- The skew tableau of shape `(4,4,3)/(2)` with rows `· · 1 2`, `3 5 6 8`, `4 7 9` has Knuth
  reading word `4 7 9 3 5 6 8 1 2`; its Littlewood–Richardson reading word is
  `2 1 8 6 5 3 9 7 4`.
- The tableau with rows `0 1 / 2` has Knuth reading word `2 0 1`, and inserting `2, 0, 1` gives
  back `0 1 / 2`.
- `1 2 1 ≡ 2 1 1` by the move `x z y ↦ z x y` with `x = y = 1`, `z = 2`, and both insert to
  `1 1 / 2`; likewise `1 0 1 ≡ 1 1 0` by `y x z ↦ y z x` with `x = 0`, `y = z = 1`, both inserting to
  `0 1 / 1`. A relation that requires three distinct letters admits no move on any of these four
  words.
- The plactic monoid is not commutative: `0 1` and `1 0` are not Knuth equivalent (insertion
  tableaux a row and a column). On the alphabet `{0}` it is `ℕ` under addition.
- Inserting `1` into the one-row tableau `1 2` gives `1 1 / 2`, with Knuth reading word `2 1 1`,
  and `1 2 · 1 = 1 2 1 ≡ 2 1 1`: the insertion lemma holds when k is already an entry of P, which
  needs the weak inequalities of the moves.

### 1.2 Standardization of words

For a word w of length n over a linear order define its standardization `standardize w`, the
word of `0, …, n − 1` whose letter at position i is the number of positions j with `w_j < w_i`, or
with `w_j = w_i` and `j < i` (equal letters numbered from left to right). Prove that it is a
permutation word, that `standardize` is the identity on permutation words, and that two words
have the same standardization iff they differ by a strictly monotone relabelling of their letter
sets. Prove that RSK is equivariant under strictly monotone relabelling `f` of letters (insertion
tableau mapped by f, recording data unchanged); that w and `standardize w` have the same recording
data; and that `P(w)` is obtained from `P(standardize w)` by replacing each label k by the k-th
smallest letter of w (destandardization). For a skew semistandard tableau T, prove that the Knuth
reading word of its standardization in the sense of SchurWeyl §7.1 (equal entries, which form a
horizontal strip, numbered from left to right) is the standardization of its Knuth reading word.
Prove that standardization preserves Knuth equivalence. For a finitely supported matrix of natural
numbers, prove Stanley's form: matrix RSK (SchurWeyl §7.2) of A is obtained from RSK of the
permutation of the standardized two-line array by destandardizing both tableaux, P by the bottom
row and Q by the top row. (Stanley EC2 §7.11, Lemma 7.11.6; Fulton, *Young Tableaux*, §4.1.)

*Source:* EC2 Lemma 7.11.6; Axiom `EnumerativeCombinatorics/YoungTableau/RSK.lean`.

*Needs:* §1.1; SchurWeyl §§7.1–7.2; Tau Ceti `TauCeti.robinsonSchensted`, `TauCeti.rsk`;
Mathlib `List.mergeSort`.

*Suggested form:* `standardize`, `robinsonSchensted_standardize_snd`,
`robinsonSchensted_standardize_fst`, `robinsonSchensted_map_of_strictMono` in `Suggested.lean`.

**Checks.**

- `standardize (1 0 1) = 1 0 2`; `P(1 0 2) = 0 2 / 1`, and replacing labels by the sorted letters
  `0, 1, 1` gives `0 1 / 1 = P(1 0 1)`. The recording data agree: both words add cells in rows
  `0, 1, 0`.
- Ties must be numbered from left to right: numbering `1 1` from right to left would give `1 0`,
  whose insertion tableau is the column `0 / 1`, while `P(1 1)` is the row `1 1`.

### 1.3 Greene invariants: the dual theorem and the Greene–Schensted counts

For a relation r on α, a word w and `k ∈ ℕ`, define `maxUnionLength r w k`, the largest size of a
union of k sets of positions of w on each of which w is an r-chain in the order of positions.
Greene's invariants are `I_k(w) = maxUnionLength (· ≤ ·) w k` (weakly increasing) and
`D_k(w) = maxUnionLength (· > ·) w k` (strictly decreasing); for permutation words `(· ≤ ·)` and
`(· < ·)` agree. SchurWeyl §7.1 proves Greene's theorem in this vocabulary: `I_k(w)` is the sum of
the first k row lengths of `P(w)`.

Prove the dual Greene theorem: `D_k(w)` is the sum of the first k column lengths of `P(w)`, for
words over any linear order. Prove that the elementary Knuth moves preserve every `I_k` and every
`D_k`; that `P(u)` and `P(v)` have the same shape iff `I_k(u) = I_k(v)` for all k, iff
`D_k(u) = D_k(v)` for all k; and that with λ the shape of `P(w)`, `I_(k+1)(w) − I_k(w) = λ_k` and
`D_(k+1)(w) − D_k(w) = λᵗ_k` for all k, so the two difference sequences are conjugate partitions.
For a permutation w write `is(w) = I_1(w)` and `ds(w) = D_1(w)`. Prove: Erdős–Szekeres, a word of
length greater than pq has `I_1 > p` or `D_1 > q`; `#{w ∈ S_n : is(w) = p} = Σ (f^λ)²` over
`λ ⊢ n` with `λ_0 = p`; and `#{w ∈ S_n : is(w) = p, ds(w) = q} = Σ (f^λ)²` over `λ ⊢ n` with
`λ_0 = p` and `λᵗ_0 = q`. (Stanley EC2 Thms 7.23.13, 7.23.17, Cors 7.23.12, 7.23.18, Thm A1.1.1,
Cor A1.1.2, Lemma A1.1.7; Greene, *An extension of Schensted's theorem*.)

*Source:* EC2 §7.23, §A1.1; Axiom `EnumerativeCombinatorics/YoungTableau/{GreeneTheorem,Schensted}.lean`,
`Knuth/GreeneInvariants.lean`.

*Needs:* §§1.1–1.2; SchurWeyl §7.1; Tau Ceti `TauCeti.robinsonSchensted`, `TauCeti.rsk`,
`TauCeti.standardCount`, `TauCeti.exists_sortedLT_sublist_length_iff_le_length_headD_robinsonSchensted_fst`.

*Suggested form:* `maxUnionLength`, `colLength`, `maxUnionLength_gt_eq_sum_colLength`,
`map_length_robinsonSchensted_eq_iff`, `lt_maxUnionLength_or_lt_maxUnionLength`,
`card_perm_maxUnionLength_eq` in `Suggested.lean`.

**Checks.**

- `w = 1 0 2`: `I = (2, 3)`, `D = (2, 3)`, shape `(2,1)`, which is self-conjugate.
- `w = 0 1 2`: `I_1 = 3`, `D_1 = 1`, `D_2 = 2`, shape `(3)` with columns of length 1.
- The word `0 0` has shape `(2)`: `I_1 = 2` (weakly increasing) and `D_1 = 1 = λᵗ_0`. With weakly
  decreasing chains `D_1` would be 2, which is not a column length; with strictly increasing
  chains `I_1` would be 1, not a row length.
- `n = 3`: `#{is = 1} = 1`, `#{is = 2} = 4`, `#{is = 3} = 1`, the squares of `f^λ = 1, 2, 1`.
  `1 0 3 2` has length `4 = 2 · 2` and `is = ds = 2`, so the bound in Erdős–Szekeres is sharp.

### Examples

The word `2 0 1` has `P = 0 1 / 2`, Knuth reading word of P equal to `2 0 1` itself, `is = 2`,
`ds = 2`, and `D_2 = 3 = λᵗ_0 + λᵗ_1`.

### Dependencies

SchurWeyl §§7.1–7.2 and Tau Ceti's row insertion and Robinson–Schensted correspondence.

## Layer 2: jeu de taquin and growth diagrams

### 2.1 Jeu de taquin equivalence, restriction and relabelling

On the type `Σ inner outer, SkewSemistandardYoungTableau inner outer` define jeu de taquin
equivalence `JdtEquiv` as the equivalence relation generated by the single inward slides of
SchurWeyl §7.1; prove that it is also generated by the reverse slides and is the
reflexive–transitive closure of single slides of either kind, by the inverse-slide law. Prove that
`JdtEquiv S T` holds iff `rect S = rect T`, from SchurWeyl §7.1's independence of rectification
from the slide order, and, with SchurWeyl §7.1's statement that two skew tableaux are Knuth
equivalent iff their rectifications agree, read through the Knuth reading word of §1.1,
`JdtEquiv S T ↔ KnuthEquiv (knuthReadingWord S) (knuthReadingWord T)` for all skew semistandard
tableaux, standard or not; in particular a single slide preserves the Knuth class of the Knuth
reading word (the two-row exchange computation of Stanley p. 421 is the direct proof). Deduce that each jeu de
taquin class contains exactly one tableau of straight shape, `rect T`, and that
`rect T = P(knuthReadingWord T)`. For a word w of length n let `T_w` be the skew tableau of shape
`(n, n−1, …, 1)/(n−1, …, 1, 0)` with `w_k` in the cell `(n − 1 − k, k)`; prove
`knuthReadingWord T_w = w` and `rect T_w = P(w)`.

For a skew semistandard tableau T of shape λ/μ and `a ≤ b` define its restriction `T|_[a,b)`, the
skew tableau of shape `(μ ∪ T^(<b)) / (μ ∪ T^(<a))` formed by the entries in `[a, b)`, where
`μ ∪ T^(<c)` is the diagram of the cells of μ and of the cells with entry less than c. Prove that
jeu de taquin commutes with restriction: `JdtEquiv S T` implies `JdtEquiv (S|_[a,b)) (T|_[a,b))`,
and a single slide of T restricts to a slide or the identity on `T|_[0,b)`. Prove that slides
commute with relabelling entries along a strictly monotone map `ℕ → ℕ`. Prove that the descent set
of a standard skew tableau is invariant under slides; hence the descent set of T is that of
`rect T`. (Stanley EC2 §A1.2, Def A1.2.2, Lemma A1.2.3, Thm A1.2.4, Cors A1.2.5–A1.2.6, pp. 424,
428, 431; Fulton, *Young Tableaux*, §§2.1, 3.1.)

*Source:* EC2 §A1.2; Axiom `EnumerativeCombinatorics/YoungTableau/JeuDeTaquin/{SlideKnuth,Rectify,RestrictEntries,Relabel,DescentSet}.lean`,
`Knuth/TwoRowExchange.lean`.

*Needs:* §1.1; SchurWeyl §7.1; Tau Ceti `TauCeti.SkewSemistandardYoungTableau`,
`TauCeti.SkewStandardYoungTableau`, `YoungDiagram.IsCorner`, `YoungDiagram.IsAddable`;
Mathlib `Relation.EqvGen`.

**Checks.**

- Shape `(2,1)/(1)` with `1` at `(0,1)` and `0` at `(1,0)`: Knuth reading word `0 1`, rectifies to
  the row `0 1`; with `0` on top and `1` below it rectifies to the column `0 / 1`, and has a descent
  at 0, as the column does. A slide moving the larger neighbour would produce the column `1 / 0`
  from the first tableau and the row `1 0` from the second, neither of which is a tableau.
- Ties: the hole at `(0,0)` of `· 1 / 1 2` takes the lower `1` and the slide ends with rows
  `1 1 / 2`; moving the right `1` would leave `1 2 / 1`, which is not column strict.
- `w = 1 0 2`: `T_w` has `1` at `(2,0)`, `0` at `(1,1)`, `2` at `(0,2)`, and rectifies to
  `0 2 / 1 = P(1 0 2)`.
- The restriction of `0 1 / 2` to `[1, 3)` has `1` at `(0,1)` and `2` at `(1,0)` on the shape
  `(2,1)/(1)`; it rectifies to the column `1 / 2 = P(2 1)`.

### 2.2 Standard tableaux as chains, linear extensions and lattice paths

Prove that `μ ⋖ ν` in the lattice `YoungDiagram` iff `ν = μ.addCell c` for an addable cell c of μ.
Construct the equivalence between standard skew tableaux of shape `outer/inner` and saturated
chains `inner = κ_0 ⋖ κ_1 ⋖ ⋯ ⋖ κ_N = outer`, `N = |outer| − |inner|`, sending T to
`k ↦ inner ∪ {cells labelled below k}`; on straight shapes `κ_k` is
`TauCeti.StandardYoungTableau.initialDiagram T k` for `k < N` and `κ_N` is the shape. Construct the equivalence between standard tableaux
of shape μ and the linear extensions of the cells of μ under the product order, in the sense of
SymmetricFunctions §5.2 (bijections `w : Fin |μ| → cells` with `w i < w j` only if `i < j`); it is
the inverse of the labelling. Construct the equivalence between standard tableaux of shape μ, μ
with ℓ rows, and lattice paths `0 = v_0, v_1, …, v_n = (μ_0, …, μ_(ℓ−1))` in `ℕ^ℓ` with unit
coordinate steps staying in the cone `x_0 ≥ x_1 ≥ ⋯ ≥ x_(ℓ−1)`, through
`TauCeti.StandardYoungTableau.latticeWordEquiv` (step k adds 1 in the row of label k). Deduce that
`f^μ` is the number of maximal chains of the interval `[⊥, μ]`, the number of linear extensions of
the cells and the number of cone paths. (Stanley EC2 Prop 7.10.3; EC1 §3.5.)

*Source:* EC2 Prop 7.10.3; Axiom `EnumerativeCombinatorics/YoungTableau/StandardTableauCount.lean`,
`JeuDeTaquin/DiagramChain.lean`.

*Needs:* SymmetricFunctions §5.2; Tau Ceti `TauCeti.SkewStandardYoungTableau`,
`TauCeti.StandardYoungTableau.initialDiagram`, `TauCeti.StandardYoungTableau.latticeWordEquiv`,
`YoungDiagram.IsAddable`, `YoungDiagram.addCell`; Mathlib `CovBy`, `YoungDiagram`.

*Suggested form:* `youngDiagram_covBy_iff`, `nonempty_skewStandardYoungTableau_equiv_chain`,
`nonempty_standardYoungTableau_equiv_linearExtension`,
`nonempty_standardYoungTableau_equiv_conePath` in `Suggested.lean`.

**Checks.**

- `μ = (2,1)`: the chains `⊥ ⋖ (1) ⋖ (2) ⋖ (2,1)` and `⊥ ⋖ (1) ⋖ (1,1) ⋖ (2,1)` are the tableaux
  `0 1 / 2` and `0 2 / 1`; the cone paths are `(0,0), (1,0), (2,0), (2,1)` and
  `(0,0), (1,0), (1,1), (2,1)`, and the path through `(0,1)` leaves the cone.
- `(2) ⋖ (2,1)` but `(2) ⋖ (2,2)` fails, although `(2) < (2,2)`.
- `μ = ⊥`: one chain of length 0, one empty tableau, one path.

### 2.3 Jeu de taquin growth diagrams

Let T be a standard skew tableau of shape λ/μ with N cells and R a standard tableau of shape μ
with `M = |μ|` cells (the slide order). Let `b_k` be the cell of R labelled `M − 1 − k`, so the
first slide goes into the cell of the largest label; `μ_k = μ \ {b_0, …, b_(k−1)}` is a diagram and
`b_k` a corner of it. Let `T_0 = T` and `T_(k+1)` the inward slide of `T_k` into `b_k` (a slide
that moves nothing is allowed). For `0 ≤ k ≤ M` and `0 ≤ j ≤ N` let `G(k, j)` be the diagram of the
cells of `μ_k` together with the cells of `T_k` holding entries below j. Prove: `G(0, ·)` is the
chain of T and `G(M, ·)` the chain of `rect T` (§2.2); `G(·, 0)` is `μ_0 ≥ μ_1 ≥ ⋯ ≥ μ_M = ⊥`, the
chain of R read backwards; every edge `G(k, j) ≤ G(k, j+1)` and `G(k+1, j) ≤ G(k, j)` adds exactly
one cell. Prove the local rule (Prop A1.2.7): for `k < M`, `j < N`, with `ν = G(k+1, j)`,
`μ' = G(k, j)`, `λ' = G(k+1, j+1)`, `ρ = G(k, j+1)`, if μ' is the only diagram κ with `ν ≤ κ ≤ ρ`
and `|κ| = |μ'|` then `λ' = μ'`, and otherwise λ' is the unique such κ other than μ'; and
`λ' ≠ μ'` iff the interval `[ν, ρ]` is order isomorphic to a product of two two-element chains.
The rule is symmetric under exchanging the roles of μ' and λ', and reading the rectangle from the
other side gives the symmetry of jeu de taquin: the standard skew tableau S of shape `λ/ν`, ν the
shape of `rect T`, whose chain is `G(M, N) ≤ G(M − 1, N) ≤ ⋯ ≤ G(0, N)`, rectifies to R. Deduce
that the number of
standard skew tableaux of shape λ/μ rectifying to a given standard tableau P depends only on the
shape ν of P, and that this number times `f^μ` is the number of standard skew tableaux of shape
`λ/ν` whose rectification has shape μ. (Stanley EC2 pp. 422–425, Prop A1.2.7, equations (A1.145)
and (A1.146); Fomin's appendix to EC2 Ch. 7; Haiman, *Dual equivalence with applications*.)

*Source:* EC2 §A1.2 pp. 422–425, §A1.3 p. 431; Axiom `EnumerativeCombinatorics/YoungTableau/JeuDeTaquin/{SlideSequence,GrowthDiagramShape,GrowthLocalRule,GrowthSymmetry}.lean`,
`LittlewoodRichardson/JdtGrowthCount.lean`.

*Needs:* §§2.1–2.2; SchurWeyl §7.1; Tau Ceti `YoungDiagram.IsCorner`, `YoungDiagram.erase`,
`TauCeti.standardCount`.

**Checks.**

- `λ = (2,1)`, `μ = (2)`: the only corner of μ is `(0,1)`, and the slide into it moves nothing,
  since `(0,2)` and `(1,1)` are not cells of λ; trivial slides belong to the diagram.
- Two-by-two case: `ν = (1)`, `ρ = (2,1)`; `[ν, ρ] = {(1), (2), (1,1), (2,1)}` has two middle
  elements, so `μ' = (2)` forces `λ' = (1,1)`. For `ν = (1)`, `ρ = (3)` the interval is a chain and
  `λ' = μ' = (2)`.
- `λ/μ = (2,1)/(1)`: one tableau rectifies to the row and one to the column, so the counts for
  `ν = (2)` and `ν = (1,1)` are 1; and `1 · f^(1) = 1` tableau of shape `(2,1)/(2)` has a
  rectification of shape `(1)`.

### 2.4 The operator Δ and the entries of evacuation

For a standard tableau P of straight shape μ with `N ≥ 1` cells define `Δ P`, the standard tableau
obtained by deleting the entry 0, rectifying, and subtracting 1 from every entry; its shape is μ
minus one corner. Prove that SchurWeyl §7.2's evacuation `evac P` is the tableau whose entry `j`
lies in the unique cell of `sh(Δ^(N−j−1) P) \ sh(Δ^(N−j) P)`; equivalently, the entry of `evac P`
in a cell c is less than j iff c lies in `sh(Δ^(N−j) P)`. Prove `Δ^k P = rect(P|_[k,N))` with every
entry decreased by k, and the large-letter insertion lemma: for a word w and a letter a,
`P(w|_(≥a)) = rect(P(w)|_[a,∞))`. SchurWeyl §7.11 proves `RSK(σ^♯) = (evac P(σ), evac Q(σ))` for
`σ^♯ = w_0 σ w_0`, and that on standard tableaux SchurWeyl §7.2's semistandard `evac_n` is `evac`;
these are used here, not restated. (Stanley EC2 Def A1.2.8, (A1.137), Prop A1.2.9, p. 428.)

*Source:* EC2 §A1.2 pp. 425–428; Axiom `EnumerativeCombinatorics/YoungTableau/Evacuation/`.

*Needs:* §2.1; SchurWeyl §§7.2, 7.11.

**Checks.**

- `P = 0 2 / 1`: `Δ P = 0 1` (shape `(2)`), `Δ² P = 0`, `Δ³ P = ∅`; the vacated cells `(1,0)`,
  `(0,1)`, `(0,0)` carry `2, 1, 0` in `evac P = 0 1 / 2`.
- `w = 1 0 2`, `a = 1`: `w|_(≥1) = 1 2` inserts to the row `1 2`; `P(w) = 0 2 / 1` restricted to
  `[1, 3)` has Knuth reading word `1 2` and rectifies to the same row.
- One row and one column are fixed by `evac`.

### Examples

For the shape `(2,1)/(1)`, the two standard tableaux are the chains `(1) ⋖ (2) ⋖ (2,1)` and
`(1) ⋖ (1,1) ⋖ (2,1)`; they rectify to `0 1` and `0 / 1`.

### Dependencies

Layer 1; SchurWeyl §§7.1, 7.2, 7.11; SymmetricFunctions §5.2.

## Layer 3: the Littlewood–Richardson rule by jeu de taquin

### 3.1 The jeu de taquin form of the Littlewood–Richardson rule

Let `μ ≤ λ` and ν be diagrams with `|λ| = |μ| + |ν|`, let `P_ν = TauCeti.StandardYoungTableau.rowSuperstandard ν`,
and let `N_i = ν_0 + ⋯ + ν_(i−1)`. Prove the following, using standardization of skew tableaux as
in SchurWeyl §7.1.

1. A skew tableau whose Knuth reading word is weakly increasing rectifies to a single row.
2. The window lemma: for a skew semistandard tableau L of content ν and its standardization `st L`,
   every prefix of the Littlewood–Richardson reading word of L has at least as many letters i as
   letters `i + 1` iff `JdtEquiv ((st L)|_[N_i, N_(i+2))) (P_ν|_[N_i, N_(i+2)))`.
3. Lemma A1.3.6, corrected: a standard skew tableau T of shape λ/μ is the standardization of a
   Littlewood–Richardson tableau of content ν iff
   `JdtEquiv (T|_[N_i, N_(i+2))) (P_ν|_[N_i, N_(i+2)))` for every `i < ℓ(ν)`, the last row of ν
   included, with `N_(ℓ(ν)+1) = N_(ℓ(ν))`.
4. Lemma A1.3.7: the standardizations of the Littlewood–Richardson tableaux of shape λ/μ and
   content ν are exactly the standard skew tableaux of shape λ/μ rectifying to `P_ν`; the
   standardization of `TauCeti.LRTableau.highestWeight ν`, the only Littlewood–Richardson tableau
   of straight shape ν and content ν (Tau Ceti's `Unique` instance on `TauCeti.LRTableau ⊥ ν ν`),
   is `P_ν`.
5. Thm A1.3.1: for every standard tableau P of shape ν, the standard skew tableaux of shape λ/μ
   rectifying to P are in bijection with `TauCeti.LRTableau μ λ ν`; for `P = P_ν` the bijection is
   destandardization, and for other P it is composed with the bijection of §2.3 between the
   tableaux rectifying to two tableaux of the same shape. Hence
   `#{T ∈ SYT(λ/μ) : rect T = P} = c^λ_(μν)`, a statement free of symmetric functions.

The identities `s_(λ/μ) = Σ_ν c^λ_(μν) s_ν` (SymmetricFunctions §2.2) and
`s_μ s_ν = Σ_κ c^κ_(μν) s_κ` in `Λ_R` (SchurWeyl §7.10) are used here, not restated; with them the
count gives `s_(λ/μ) = Σ_ν #{T ∈ SYT(λ/μ) : rect T = P_ν} s_ν`. (Stanley EC2 Thms A1.3.1, A1.3.3,
Def A1.3.5, Lemmas A1.3.6–A1.3.7; Fulton, *Young Tableaux*, §5.2.)

*Source:* EC2 §A1.3; Axiom `EnumerativeCombinatorics/YoungTableau/LittlewoodRichardson/{Standardization,StandardizationJdt,LatticeWindow,StraightLRTableau,LRTableauCount,JeuDeTaquinRule}.lean`,
`JeuDeTaquin/RectifyOneRow.lean`.

*Needs:* §§2.1, 2.3; SchurWeyl §7.1; Tau Ceti `TauCeti.LRTableau`, `TauCeti.LRTableau.highestWeight`,
`TauCeti.StandardYoungTableau.rowSuperstandard`, `List.IsLatticeWord`.

*Suggested form:* `natCard_rectify_eq_natCard_lrTableau` in `Suggested.lean`, with rectification
read as insertion of the Knuth reading word (§2.1).

**Checks.**

- `c^((3,2,1))_((2,1),(2,1)) = 2`: the shape `(3,2,1)/(2,1)` has the three pairwise incomparable
  cells `(0,2), (1,1), (2,0)`; its six standard tableaux have as Knuth reading words the six
  permutations of `0 1 2`. Of these `0 2 1` and `2 0 1` insert to `0 1 / 2`, `1 0 2` and `1 2 0` to
  `0 2 / 1`, `0 1 2` to the row and `2 1 0` to the column: two for each tableau of shape `(2,1)`,
  matching SchurWeyl §7.2's two Littlewood–Richardson tableaux.
- Item 3 needs the last index: for `ν = (2)` and `λ/μ = (1,1)/∅` the condition restricted to
  `i < ℓ(ν) − 1` is empty, yet the column `0 / 1` is not the standardization of any tableau of
  content `(2)`, which would put two equal entries in one column; for `i = 0` the condition
  compares the column with the row `0 1` and fails.

### 3.2 Intertwining numbers

For skew shapes `θ = λ/μ` and `σ = κ/ρ` with N cells each, the intertwining number is
`⟨s_θ, s_σ⟩ = Σ_ν c^λ_(μν) c^κ_(ρν)` (SymmetricFunctions §2.2 and the orthonormality of the
`s_ν`). Prove:

1. Reading permutations: for a standard skew tableau T of shape θ, its Littlewood–Richardson
   reading word is a permutation of `0, …, N − 1`, `readingPerm T : Equiv.Perm (Fin N)`. The set
   of reading permutations of standard tableaux of shape θ is a union of classes of permutations
   with a common recording tableau (SchurWeyl §7.1's dual equivalence), and the number of standard
   tableaux of shape θ whose Knuth reading word inserts to a fixed standard tableau of shape ν is
   `c^λ_(μν)` (§3.1).
2. Thm A1.3.9: `⟨s_θ, s_σ⟩` is the number of pairs `(P, Q)` of standard tableaux of shapes θ and σ
   with `readingPerm Q = (readingPerm P)⁻¹`.
3. Thm A1.3.8: write `a ≼_NW b` for the product order `a ≤ b` on `ℕ × ℕ` (row of a at most that of
   b, column of a at most that of b) and `a ≼_SW b` for `b.1 ≤ a.1 ∧ a.2 ≤ b.2` (a in the row of b
   or below, in the column of b or to its left). Then `⟨s_θ, s_σ⟩` is the number of bijections
   `f` from the cells of θ to the cells of σ such that `a ≼_NW b ⇒ f a ≼_SW f b` and
   `f a ≼_NW f b ⇒ a ≼_SW b` for all cells a, b of θ.

4. The mirrored count: with `a ≼_NE b` for `a.1 ≤ b.1 ∧ b.2 ≤ a.2`, the number of bijections f
   with `a ≼_NW b ⇒ f a ≼_NE f b` and `f a ≼_NW f b ⇒ a ≼_NE b` is also `⟨s_θ, s_σ⟩`: composing f
   with the half turn of σ (inside the bounding rectangle of κ, which gives a skew shape `σ°`)
   carries these bijections onto those of item 3 for θ and `σ°`, and `s_(σ°) = s_σ`
   (SymmetricFunctions §2.2).

The southwest relation of item 3 is the pinned form of Thm A1.3.8; the two relations select
different bijections, with the same count. (Stanley EC2 Thms A1.3.8, A1.3.9; Fomin and Greene,
Zelevinsky; Haiman, *Dual equivalence with applications*.)

*Source:* EC2 §A1.3 p. 435; Axiom `EnumerativeCombinatorics/YoungTableau/LittlewoodRichardson/{InverseReadingWords,IntertwiningBijection}.lean`.

*Needs:* §3.1; SchurWeyl §§7.1, 7.5; SymmetricFunctions §2.2; Tau Ceti `TauCeti.rsk`,
`Equiv.Perm.rsk_inv`, `TauCeti.SkewSemistandardYoungTableau.readingWord`.

*Suggested form:* `WeaklySW`, `sum_lr_mul_lr_eq_card_bijections`,
`sum_lr_mul_lr_eq_card_inversePairs` in `Suggested.lean`, with the left sides written as
`Σ_ν c^λ_(μν) c^κ_(ρν)`.

**Checks.**

- `θ = σ = (2)`: one bijection, the identity; the swap fails since `(0,0) ≼_NW (0,1)` while
  `(0,1) ≼_SW (0,0)` fails. With the northeast relation the swap is the one bijection, and the
  identity fails: the count is 1 either way, `⟨h_2, h_2⟩ = 1`, but the selected bijection is not.
- `θ = (2)`, `σ = (1,1)`: no bijection, `⟨h_2, e_2⟩ = 0`.
- `θ = σ = (2,1)/(1)`: the two standard tableaux have reading words `0 1` and `1 0`, both
  involutions, so Thm A1.3.9 counts 2 pairs, and `⟨h_1², h_1²⟩ = 2`.

### 3.3 Berenstein–Zelevinsky patterns

Fix `r ∈ ℕ` and let `I_r = {(i, j, k) ∈ ℕ³ : i, j, k < r, i + j + k = r}`. For functions
`l, m, n : ℕ → ℕ` (read at `1, …, r − 1`), a BZ pattern of type `(r, l, m, n)` is a function
`y : ℕ³ → ℤ`, zero off `I_r`, such that for every `1 ≤ c < r`:

- along the line `i = c`, `Σ_(t=0)^(r−c) y(c, r−c−t, t) = l(r − c)`, with every partial sum
  `Σ_(t=0)^s` nonnegative;
- along the line `j = c`, `Σ_t y(t, c, r−c−t) = m(r − c)`, partial sums in increasing t
  nonnegative;
- along the line `k = c`, `Σ_t y(r−c−t, t, c) = n(r − c)`, partial sums in increasing t
  nonnegative.

In Stanley's triangular picture the node `(i, j, k)` sits in row `r − i` from the apex at position
k from the left side, so the three families are the horizontal rows, the northwest columns and the
southwest columns, and the partial sums start at the arrows of Fig. A1-15. For diagrams λ, μ, ν
with at most r rows and `|λ| = |μ| + |ν|`, the BZ type is `l(i) = λ_(r−i−1) − λ_(r−i)`,
`m(i) = μ_(i−1) − μ_i`, `n(i) = ν_(i−1) − ν_i` (zero-indexed row lengths).

Construct an explicit equivalence between `TauCeti.LRTableau ν λ μ` (shape λ/ν, content μ) and the
BZ patterns of this type, as follows. For an LR tableau L let `a(p, q) = L.rowCount p q`, the
number of entries q in row p (`q ≤ p < r`). Put `Ã(r, q) = μ_(q−1) − μ_q`,
`Ã(p, p) = −(ν_p + Σ_(t<p) a(p, t))` and `Ã(p, q) = a(p, q)` for `q < p < r`; the pattern of L is
`y(i, j, k) = Ã(i + j, i) − Ã(i + j − 1, i − 1)`, the second term absent when `i = 0`. Prove that
its partial sums along the three families are the entries `a(p, q)`, the slacks of column
strictness and the slacks of the ballot condition, that this is a BZ pattern, and that the map is
bijective, with inverse reading `a(p, q)` off partial sums of the lines `j = p − q` and
reconstructing L by `TauCeti.SkewSemistandardYoungTableau.ofRowCount`. Deduce that the set of BZ
patterns of each type is finite and Thm A1.3.11, `#BZ(r, l, m, n) = c^λ_(μν)`, with
`c^λ_(μν) = c^λ_(νμ)` (SchurWeyl §7.2). (Stanley EC2 Def A1.3.10, Thm A1.3.11, (A1.151);
Berenstein–Zelevinsky; Pak–Vallejo.)

Hives are TensorProductCombinatorics' and are not compared here.

*Source:* EC2 §A1.3 pp. 436–437; Axiom `EnumerativeCombinatorics/YoungTableau/LittlewoodRichardson/BZPattern.lean`.

*Needs:* SchurWeyl §7.2; Tau Ceti `TauCeti.LRTableau`, `TauCeti.SkewSemistandardYoungTableau.rowCount`,
`TauCeti.SkewSemistandardYoungTableau.ofRowCount`.

*Suggested form:* `bzIndex`, `IsBZPattern`, `finite_bzPattern_and_natCard_eq` in `Suggested.lean`.

**Checks.**

- `r = 2`, so `I_2 = {(1,1,0), (1,0,1), (0,1,1)}`. `λ = (1,1)`, `μ = ν = (1)`: type
  `l = (0)`, `m = n = (1)`, one pattern `y(0,1,1) = 1`, the others 0, and `c = 1`. `λ = (2)`,
  `μ = ν = (1)`: `l = (2)`, one pattern `y(1,1,0) = y(1,0,1) = 1`, `y(0,1,1) = 0`, and `c = 1`.
  `λ = (1,1)`, `μ = (2)`, `ν = ∅`: no pattern, and `c = 0` since `(2) ⊄ (1,1)`.
- `r = 4`, `l = (1,2,0)`, `m = (1,1,0)`, `n = (1,2,1)` (Fig. A1-15): exactly two patterns. In
  the first, `y(2,0,2) = 2`, `y(2,1,1) = −1`, `y(2,2,0) = 1`, `y(3,0,1) = 1`, `y(0,1,3) = 1`,
  `y(0,3,1) = 1` and the other six nodes are 0; in the second, `y(2,0,2) = 2`, `y(1,1,2) = −1`,
  `y(1,3,0) = 1`, `y(3,0,1) = 1`, `y(0,1,3) = 1`, `y(0,2,2) = 1` and the others 0. Negative entries
  occur, so the patterns are not the LR tableaux' row counts themselves.
- `r = 1`: `I_1` is empty and there is one pattern, matching `c^((a+b))_((a),(b)) = 1`.

### Examples

`c^((3,2,1))_((2,1),(2,1)) = 2` three ways: two Littlewood–Richardson tableaux (SchurWeyl §7.2),
two standard tableaux rectifying to `0 2 / 1` (§3.1), and two BZ patterns of type
`r = 3`, `l = (1,1)`, `m = n = (1,1)` (§3.3).

### Dependencies

Layers 1–2; SchurWeyl §§7.1, 7.2, 7.10; SymmetricFunctions §2.2.

## Layer 4: RSK complements

### 4.1 Symmetric matrices and involutions

For a finitely supported matrix A of natural numbers on `α × α`, α linearly ordered, prove that
`Aᵀ = A` iff `P(A) = Q(A)` for matrix RSK (SchurWeyl §7.2), and that `A ↦ P(A)` is a bijection from
the symmetric matrices with row sums r onto the semistandard tableaux of content r of any shape,
as an equivalence. For permutations prove `σ⁻¹ = σ` iff `P(σ) = Q(σ)` from `Equiv.Perm.rsk_inv`,
and `Σ_(λ ⊢ n) f^λ = #{σ ∈ S_n : σ² = 1}`. Prove that the number of fixed points of an involution σ
is the number of columns of odd length of `P(σ)`. (Stanley EC2 Cors 7.13.6, 7.13.7, 7.13.9;
Knuth; Schützenberger.)

The identity `Σ_λ s_λ = ∏_i (1 − x_i)⁻¹ ∏_(i<j) (1 − x_i x_j)⁻¹` is SymmetricFunctions §4.5's.

*Source:* EC2 §7.13; Axiom `EnumerativeCombinatorics/YoungTableau/RSK/Symmetry.lean`.

*Needs:* SchurWeyl §7.2; Tau Ceti `TauCeti.rsk`, `Equiv.Perm.rsk_inv`, `TauCeti.standardCount`.

*Suggested form:* `sum_standardCount_eq_card_involutions` in `Suggested.lean`.

**Checks.**

- `n = 3`: the involutions are the identity, `(0 1)`, `(0 2)`, `(1 2)`: `4 = 1 + 2 + 1`. `n = 4`:
  `10 = 1 + 3 + 2 + 3 + 1`.
- `[[0,1],[1,0]]` is symmetric and gives `P = Q = 0 / 1`; `[[1,1],[0,0]]` gives `P = 0 1`,
  `Q = 0 0` (SchurWeyl §7.2), unequal.
- The involution `(0 1)` has `P = 0 / 1`, one column of even length, and no fixed point; the
  identity of `Fin 2` has `P = 0 1`, two columns of length 1, and two fixed points.

### 4.2 Dual RSK

Define dual row bumping: inserting x into a strictly increasing row replaces the leftmost entry at
least x, or appends x when there is none; dual insertion bumps row by row as in
`TauCeti.rowInsert`. Prove that it produces tableaux with strictly increasing rows and weakly
increasing columns (transposes of semistandard tableaux), and construct RSK* from finitely
supported `0`-`1` matrices on `α × β` (biword ordered lexicographically, as SchurWeyl §7.2 orders it)
to pairs `(P, Q)` of a common shape with `Pᵀ` semistandard on β and Q semistandard on α, as an
equivalence, with content of P the column sums and content of Q the row sums; the inverse uses
reverse dual bumping. Prove `M_(μν) = Σ_ξ K_(ξᵗμ) K_(ξν)` with `M_(μν)` = `Nat.Partition.zeroOneMatrixCount`
and K = `TauCeti.kostkaNumber`. (Stanley EC2 Thm 7.14.2; Fulton, *Young Tableaux*, Appendix A.4.3.)

The dual Cauchy identity is SymmetricFunctions §1.5's.

*Source:* EC2 §7.14; Axiom `EnumerativeCombinatorics/YoungTableau/DualRSK.lean`.

*Needs:* SchurWeyl §7.2; Tau Ceti `TauCeti.rowBump`, `TauCeti.rowInsert`, `TauCeti.kostkaNumber`,
`Nat.Partition.zeroOneMatrixCount`, `Nat.Partition.natMatrixCount_eq_sum_kostkaNumber_mul`.

*Suggested form:* `zeroOneMatrixCount_eq_sum_kostkaNumber_mul` in `Suggested.lean`.

**Checks.**

- The matrix with 1 at `(0,0)` and `(1,0)` has biword `(0,0), (1,0)` and bottom word `0 0`: dual
  insertion of the second `0` bumps the first, so `P = 0 / 0` (with `Pᵀ = 0 0` semistandard) and
  `Q = 0 / 1`; ordinary RSK gives `P = 0 0`, `Q = 0 1`. The matrix with 1 at `(0,0)` and `(0,1)`
  gives `P = 0 1`, `Q = 0 0` under both. `[[2]]` is not a `0`-`1` matrix.
- `M_((1,1),(1,1)) = 2 = K_((1,1),(1,1)) K_((2),(1,1)) + K_((2),(1,1)) K_((1,1),(1,1))`, and
  `M_((2),(2)) = 0`.

### 4.3 The inversion poset and RSK growth diagrams

For a finite set S of points of `α × β` with pairwise distinct first and pairwise distinct second
coordinates, order S by `(a, b) < (a', b')` iff `a < a'` and `b < b'`. Define the layers
`I_1, I_2, …` of S, `I_i` the points whose longest chain ending there has i elements. Prove that each layer is
an antichain, increasing in the first coordinate and decreasing in the second, and that
`(a, b) ↦ (b, a)` is an order isomorphism onto the transposed set (Lemma 7.13.3). For the
permutation σ with points `(i, σ i)`, prove Lemma 7.13.4: the first row of `P(σ)` lists the second
coordinates of the last points (largest first coordinate) of `I_1, I_2, …`, the first row of
`Q(σ)` the first coordinates of their first points, and the point `(i, σ i)` of `I_k` is inserted
into column `k − 1` of the first row; the number of layers is `is(σ)`.

For σ ∈ `S_n` define the growth diagram `G(i, k)`, `0 ≤ i, k ≤ n`, the shape of the insertion
tableau of the subword of the first i letters of the one-line word with values below k. Prove
Fomin's local rules: `G(i+1, k+1)` is determined by `G(i, k)`, `G(i+1, k)`, `G(i, k+1)` and whether
`σ i = k` (rules L1–L4); that `G(n, ·)` is the chain of `P(σ)` and `G(·, n)` the chain of `Q(σ)`
(§2.2); and that the growth diagram of `σ⁻¹` is the reflection of that of σ, which gives
`RSK(σ⁻¹) = (Q, P)` a second time. The growth diagram `G` is a definition of this section, with
these statements as its basic API.
(Stanley EC2 Lemmas 7.13.3–7.13.4, Thm 7.13.5; Fomin, *Schensted algorithms for dual graded
graphs*.)

*Source:* EC2 §7.13 pp. 324–330; Axiom `EnumerativeCombinatorics/YoungTableau/{InversionPoset,GrowthDiagram}.lean`.

*Needs:* §2.2; Tau Ceti `TauCeti.rsk`, `TauCeti.robinsonSchensted`, `Equiv.Perm.rsk_inv`;
Mathlib `IsAntichain`.

**Checks.**

- `σ = 2 0 1`, points `(0,2), (1,0), (2,1)`: `I_1 = {(0,2), (1,0)}`, `I_2 = {(2,1)}`. The first
  row of `P(σ) = 0 1 / 2` is `0 1`, the second coordinates of the last points; the first row of
  `Q(σ) = 0 2 / 1` is `0 2`, the first coordinates of the first points. The second coordinates of
  the first points, `2 1`, are not a row of P.
- For `σ = 2 0 1`, `G(3, ·)` is `∅, (1), (2), (2,1)` (the chain of P) and `G(·, 3)` is
  `∅, (1), (1,1), (2,1)` (the chain of Q).
- The identity permutation gives n singleton layers and one row; the reversal gives one layer and
  one column.

### Examples

`σ = 1 0 2` is an involution with `P = Q = 0 2 / 1`, whose columns have lengths 2 and 1; one is
odd, matching the single fixed point 2.

### Dependencies

Layers 1–2; SchurWeyl §7.2; Tau Ceti's RSK for permutations.

## Layer 5: descents, quasisymmetric expansions and characters

### 5.1 Descents of RSK tableaux and quasisymmetric expansions

For σ ∈ `S_n` prove `Des(Q(σ)) = Des(σ)` and `Des(P(σ)) = Des(σ⁻¹)`, the second from the first
by `Equiv.Perm.rsk_inv` (Lemma 7.23.1); and `Des(Tᵗ)` is the complement of `Des(T)` in
`{0, …, n − 2}` for a standard tableau T. In `QSym ⊗ QSym` prove Thm 7.23.2:
`(ι ⊗ ι)(C_n) = Σ_(σ ∈ S_n) F_(comp(σ⁻¹)) ⊗ F_(comp(σ))` with `C_n` the Cauchy element of
SymmetricFunctions §1.5 and `comp` the descent composition, and its dual form (7.115) with
`C′_n` and `F_(comp(σ))` replaced by `F_(comp(σ)ᶜ)`. Prove Cor 7.23.4,
`ι(r_α) = Σ_(σ : comp(σ⁻¹) = α) F_(comp(σ))` (r_α of SymmetricFunctions §2.3); Cor 7.23.5,
`(ι ⊗ id)(C_n) = Σ_α F_α ⊗ r_α`; and Cor 7.23.6, `ι(f) = Σ_α ⟨f, r_α⟩ F_α` for every f of degree
n, over every commutative ring. Prove the refinement Prop 7.23.20: for p, q,
`(ι ⊗ ι)(Σ s_λ ⊗ s_λ)` over `λ ⊢ n` with `λ_0 = p`, `λᵗ_0 = q` equals the sum of
`F_(comp(σ⁻¹)) ⊗ F_(comp(σ))` over the σ with `is(σ) = p` and `ds(σ) = q`. The coefficient
formula `⟨r_α, r_β⟩ = #{σ : comp(σ) = α, comp(σ⁻¹) = β}` (Cor 7.23.8) is SymmetricFunctions §5.4's;
with it, prove Cor 7.23.7, `(ι ⊗ ι)(C_n) = Σ_(α,β) ⟨r_α, r_β⟩ F_α ⊗ F_β`.
(Stanley EC2 §7.23 pp. 382–385.)

*Source:* EC2 §7.23; Axiom `EnumerativeCombinatorics/SymmetricFunction/QuasiSymmetric/{RSKDescent,BorderStripSchur}.lean`.

*Needs:* §1.3; SymmetricFunctions §§1.5, 2.3, 5.1, 5.3, 5.4; PermutationStatistics §1.1; Tau Ceti
`TauCeti.rsk`, `Equiv.Perm.rsk_inv`.

*Suggested form:* `tableauDescents_rsk` in `Suggested.lean`.

**Checks.**

- `σ = 1 0 2`: `Q = 0 2 / 1`, `Des(Q) = {0} = Des(σ)`. `σ = 1 2 0`: `Des(σ) = {1}`,
  `σ⁻¹ = 2 0 1` with `Des = {0}`, and `P(σ) = 0 2 / 1` has `Des = {0}`, while `Q(σ) = 0 1 / 2` has
  `Des = {1}`: reading `Des(P) = Des(σ)` is wrong.
- `n = 2`: `(ι ⊗ ι)(C_2) = F_((2)) ⊗ F_((2)) + F_((1,1)) ⊗ F_((1,1))`, from the identity and the
  transposition, both involutions.
- `α = (2,1)`: the σ with `comp(σ⁻¹) = (2,1)` are `0 2 1` and `2 0 1`, so
  `ι(r_((2,1))) = F_((2,1)) + F_((1,2)) = ι(s_((2,1)))`.

### 5.2 Descents of standard skew tableaux

For a skew shape λ/μ with n cells prove: the number of standard tableaux of shape λ/μ with a
descent at i does not depend on `i ∈ {0, …, n − 2}` (Prop 7.19.9); the descent sets `Des(T)` and
`{n − 2 − d : d ∈ Des(T)}` are equidistributed over these tableaux; with SymmetricFunctions
§3.3's stable principal specialization, `ps_q(s_(λ/μ)) · ∏_(k=1)^n (1 − q^k) = Σ_T q^(maj(T))` in
`ℤ⟦q⟧` (Prop 7.19.11); and the finite form
`s_(λ/μ)(1, q, …, q^(m−1)) = Σ_T q^(maj(T)) [m − des(T) + n − 1, n]_q` (Prop 7.19.12), the top
entry computed in ℕ. One route proves, for a composition α of n with subset S,
`F_α(1, q, …, q^(m−1)) = q^(comaj(α)) [m − |S| + n − 1, n]_q` and uses Gessel's expansion
(SymmetricFunctions §5.3) and the equidistribution. (Stanley EC2 Props 7.19.9, 7.19.11, 7.19.12.)

*Source:* EC2 §7.19 pp. 362–364; Axiom `EnumerativeCombinatorics/SymmetricFunction/QuasiSymmetric/{DescentSymmetry,PrincipalSpecialization,PrincipalSpecializationFin}.lean`.

*Needs:* SymmetricFunctions §§2.2, 3.2, 3.3, 5.1, 5.3; SchurWeyl §7.1.

**Checks.**

- `(2,1)/(1)`: the tableau with `0` at `(0,1)`, `1` at `(1,0)` has a descent at 0 and maj 1; the
  other has none; `Σ q^maj = 1 + q = (1 − q)(1 − q²)/(1 − q)²`, the value for
  `s_((2,1)/(1)) = h_1²`.
- Shape `(2,1)`: one tableau has a descent at 0, one at 1.
- `F_((1,2))` (subset `{1}`, n = 3) at `m = 2`: the only sequence `i_0 < i_1 ≤ i_2` in `{0,1}` is
  `0 1 1`, value `q²`; this is `q^(comaj) = q²`, not `q^(maj) = q`, so the single-function formula
  uses comaj while the tableau sum may use maj.

### 5.3 The double Eulerian identity

Let `F_n(q, t) = Σ_(σ ∈ S_n) q^(maj(σ⁻¹)) t^(maj(σ))`. Prove in `ℤ[q, t]`
`F_n(q, t) = Σ_(λ ⊢ n) (Σ_(P ∈ SYT(λ)) q^(maj(P))) (Σ_(Q ∈ SYT(λ)) t^(maj(Q)))`, from §5.1; with
the major-index formula of SymmetricFunctions §5.3, which makes each factor the polynomial
`q^(n(λ)) [n]_q! / ∏_(u ∈ λ) [h(u)]_q`, deduce
`F_n(q, t) = Σ_(λ ⊢ n) q^(n(λ)) t^(n(λ)) [n]_q! [n]_t! / (∏_(u ∈ λ) [h(u)]_q [h(u)]_t)`, and the
product form, in `ℤ⟦q, t, z⟧`,
`Σ_n F_n(q, t) z^n / ((q; q)_n (t; t)_n) · ∏_(i,j ≥ 0) (1 − q^i t^j z) = 1` coefficientwise, with
`(q; q)_n = ∏_(k=1)^n (1 − q^k)`; and over a ℚ-algebra the exponential form
`Σ_n F_n(q, t) z^n / ((q; q)_n (t; t)_n) = exp(Σ_(n ≥ 1) z^n / (n (1 − q^n)(1 − t^n)))`.
(Stanley EC2 Cor 7.23.9; Garsia–Gessel.)

*Source:* EC2 Cor 7.23.9; Axiom `EnumerativeCombinatorics/Permutation/DoubleEulerian.lean`.

*Needs:* §5.1; SymmetricFunctions §§1.5, 3.3, 5.3; PermutationStatistics §1.1.

*Suggested form:* `sum_maj_inv_maj_eq_sum` in `Suggested.lean`.

**Checks.**

- `F_2 = 1 + qt` (the transposition is its own inverse with maj 1).
- `F_3 = 1 + qt + qt² + q²t + q²t² + q³t³`: `1 2 0` has `maj = 2` and inverse `2 0 1` with `maj = 1`,
  giving `q t²`, and `2 0 1` gives `q² t`. The λ-sum agrees: `(3)` gives 1, `(2,1)` gives
  `(q + q²)(t + t²)`, `(1,1,1)` gives `q³t³`. Six terms, one for each permutation.

### 5.4 Reverse semistandard tableaux

A reverse semistandard tableau of shape `outer/inner` is a filling of the skew cells by natural
numbers, weakly decreasing along rows and strictly decreasing down columns (zero elsewhere). Prove
that for entries below N, `e ↦ N − 1 − e` is a bijection with the semistandard tableaux of the same
shape with entries below N, reversing the content; and Prop 7.10.4: for every weak composition a
the number of reverse semistandard tableaux of shape λ/μ and content a equals the skew Kostka
number, the number of semistandard tableaux of shape λ/μ and content a, by complementation in a
large alphabet and the symmetry of the skew Schur polynomial (SymmetricFunctions §2.2).
(Stanley EC2 Prop 7.10.4.)

*Source:* EC2 §7.10; Axiom `EnumerativeCombinatorics/SymmetricFunction/Schur/Kostka.lean`.

*Needs:* SymmetricFunctions §2.2; Tau Ceti `TauCeti.SkewSemistandardYoungTableau`,
`TauCeti.BoundedSkewSSYT`.

*Suggested form:* `IsReverseSkewTableau`, `natCard_reverse_eq_natCard` in `Suggested.lean`.

**Checks.**

- Shape `(2)`, one `0` and one `1`: the tableau `0 1` and the reverse tableau `1 0`, one each.
- Shape `(1,1)`, content two `0`s: none of either kind; a definition with weakly decreasing
  columns would count `0 / 0`.
- Shape `(2,1)`, content `(1,2)`: `0 1 / 1` is the only tableau, `1 1 / 0` the only reverse one.

### 5.5 Border-strip tableaux and skew characters

For diagrams `μ ≤ λ` and a list α of positive integers, a border-strip tableau of shape λ/μ and
type α is a chain `μ = κ_0 ≤ κ_1 ≤ ⋯ ≤ κ_k = λ` with `YoungDiagram.IsRimHook κ_i κ_(i−1)` and
`|κ_i| − |κ_(i−1)| = α_(i−1)`; its height is `Σ_i YoungDiagram.rimHookHeight κ_i κ_(i−1)`. These
form a finite type. Define `χ^(λ/μ)(α) = Σ_T (−1)^(ht T) ∈ ℤ`. Prove, in `Λ_R` over every
commutative ring: `s_μ p_α = Σ_λ χ^(λ/μ)(α) s_λ` (Thm 7.17.3), by iterating SymmetricFunctions
§2.2's rim-hook multiplication rule; `χ^(λ/μ)(α) = ⟨p_α, s_(λ/μ)⟩`, hence it does not depend on the
order of α; `p_α = Σ_λ χ^λ(α) s_λ` (Cor 7.17.4); over a ℚ-algebra
`s_(λ/μ) = Σ_ν z_ν⁻¹ χ^(λ/μ)(ν) p_ν` (Cor 7.17.5). Prove `χ^(λ/∅)(ρ) = TauCeti.spechtCharValue λ ρ`
for every ordering of the parts of ρ, through `TauCeti.spechtCharValue_eq_sum_rimHook`, and
`χ^λ(1ⁿ) = f^λ` as an equivalence between border-strip tableaux of type `1ⁿ` and standard tableaux
(§2.2). Prove that for positive integers `a_1, …, a_k` and a row `i_0` there is a rim hook with
`a_t` cells in row `i_0 + t − 1` and no other cells, and that any two rim hooks with the same row
lengths in consecutive rows are translates of each other in `ℤ²` (Stanley p. 345); and Prop
7.17.7: over ℚ,
`s_δ` with `δ = (m − 1, …, 1, 0)` lies in the subalgebra generated by the odd power sums, since the
staircase has no rim hook of even size. (Stanley EC2 §7.17.)

The character orthogonality relations are Tau Ceti's (`TauCeti.symmetricCharacterTable_row_orthogonality`).

*Source:* EC2 §7.17; Axiom `EnumerativeCombinatorics/SymmetricGroupCharacter/{BorderStrip,BorderStripTableau,PowerSumExpansion,Staircase}.lean`.

*Needs:* §2.2; SymmetricFunctions §§1.2, 2.2; SchurWeyl §7.5; Tau Ceti `YoungDiagram.IsRimHook`,
`YoungDiagram.rimHookHeight`, `TauCeti.spechtCharValue`, `TauCeti.spechtCharValue_eq_sum_rimHook`.

*Suggested form:* `BorderStripTableau`, `finsum_borderStripTableau_eq_spechtCharValue` in
`Suggested.lean`.

**Checks.**

- `χ^((2,1))((3)) = −1`: one tableau, the whole shape, of height 1.
- `χ^((2,2))((2,2)) = 2`: two tableaux, by rows (heights `0 + 0`) and by columns (`1 + 1`).
- `χ^((2,1))((2,1)) = 0`: `(2)` then the corner `(1,0)`, sign `+1`, and `(1,1)` then `(0,1)`, sign
  `−1`. `χ^((2,1))((1,2)) = 0` with no tableau at all, since `(2,1)/(1)` is disconnected; a
  definition admitting disconnected strips would count one.
- `s_((2,1)) = (p_1³ − p_3)/3` lies in `ℚ[p_1, p_3]`, while `s_((2)) = (p_1² + p_2)/2` does not.

### Examples

For `n = 3` the double Eulerian polynomial is `1 + qt + qt² + q²t + q²t² + q³t³`, and the
character `χ^((2,1))` takes the values `2, 0, −1` on `(1,1,1), (2,1), (3)`.

### Dependencies

Layers 1–2; SymmetricFunctions §§1.2, 1.5, 2.2, 2.3, 3.2, 3.3, 5.1, 5.3, 5.4; SchurWeyl §§7.1,
7.5; PermutationStatistics §1.1.

## Scope and ownership

This roadmap owns: the Knuth reading word of tableaux, Knuth equivalence as a congruence and the
plactic monoid, the Knuth-class representatives and the small-letter insertion lemma (§1.1);
standardization of words and RSK under relabelling (§1.2); union lengths, the dual Greene theorem,
the shape criterion, Erdős–Szekeres and the Greene–Schensted counts (§1.3); jeu de taquin
equivalence, restriction and relabelling (§2.1); standard tableaux as chains, linear extensions
and cone paths (§2.2); jeu de taquin growth diagrams and the symmetry of jeu de taquin (§2.3); the
operator Δ, the entries of evacuation and the large-letter insertion lemma (§2.4); the jeu de
taquin form of the Littlewood–Richardson rule (§3.1); intertwining numbers (§3.2);
Berenstein–Zelevinsky patterns (§3.3); symmetric matrices and involutions under RSK (§4.1); dual
RSK (§4.2); the inversion poset and RSK growth diagrams (§4.3); descents of RSK tableaux and the
quasisymmetric expansions (§5.1); descents of standard skew tableaux (§5.2); the double Eulerian
identity (§5.3); reverse semistandard tableaux (§5.4); border-strip tableaux and skew characters
(§5.5).

Left to named roadmaps: skew tableaux and their conversions, slides, rectification, the Knuth
relations, Greene's theorem for weakly increasing subsequences, the insertion-tableau
characterisation of Knuth equivalence, standardisation of skew tableaux, dual equivalence,
Littlewood–Richardson tableaux and the rule in finite alphabets, evacuation, RSK for permutations,
words and matrices with `RSK(Aᵀ) = (Q, P)` and `RSK(reverse σ) = (Pᵗ, evac(Q)ᵗ)` belong to
RepresentationTheory/SchurWeyl §§7.1–7.2; the rule in `Λ_R` to SchurWeyl §7.10; the
reverse-complement law `RSK(σ^♯) = (evac P, evac Q)` and `evac_n = evac` to SchurWeyl §7.11. Skew
and ribbon Schur functions, the adjoint and multiplication rim-hook rules, Gessel's expansion,
`⟨r_α, r_β⟩` as a permutation count, the principal specializations, the major-index formula for
straight shapes, Littlewood's identity `Σ_λ s_λ = ∏(1 − x_i)⁻¹ ∏(1 − x_i x_j)⁻¹` and the dual
Cauchy identity belong to SymmetricFunctions. Descent sets and the major index of words belong to
PermutationStatistics §1.1. Hives, honeycombs and puzzles belong to TensorProductCombinatorics.
Poset promotion and evacuation of linear extensions belong to PPartitionsAndBinomialPosets.
Plane partitions belong to PlanePartitions.

Outside this roadmap: crystal operators and the Lascoux–Schützenberger involution on words,
shifted tableaux and mixed insertion, Hecke and K-theoretic insertion, the book's exercises.

## Exact supplier contracts

### From Mathlib

- `YoungDiagram` with its lattice order and `CovBy`, `transpose`, `rowLen`, `colLen`, `cells`;
  `Nat.Partition` with `conjugate`; `SemistandardYoungTableau`.
- `FreeMonoid`, `FreeMonoid.ofList`, `FreeMonoid.toList`, `conGen`, `Con.Quotient`;
  `Relation.EqvGen`, `Relation.ReflTransGen`; `List.mergeSort`, `List.ofFn`.
- `Equiv.Perm`, `IsAntichain`, `Polynomial`, `PowerSeries`, `MvPowerSeries`.

### From Tau Ceti

- **Tableaux** (`Combinatorics/Young/`): `TauCeti.SkewSemistandardYoungTableau` with `content`,
  `readingWord`, `rowReadingWord`, `rowCount`, `ofRowCount`, `botEquiv` (`SkewTableau.lean`);
  `TauCeti.BoundedSkewSSYT`; `TauCeti.SkewStandardYoungTableau` with `toSemistandard`, `transpose`,
  `botEquiv` (`StandardTableau/Skew.lean`); `TauCeti.StandardYoungTableau` with `rowWord`,
  `latticeWordEquiv` (`StandardTableau/LatticeWord.lean`), `toRows` (`StandardTableau/Rows.lean`),
  `initialDiagram` (`StandardTableau/Order.lean`), `rowSuperstandard` (`StandardTableau/Reading.lean`);
  `TauCeti.standardCount`; `YoungDiagram.IsCorner`, `YoungDiagram.erase` (`Corner.lean`),
  `YoungDiagram.IsAddable`, `YoungDiagram.addCell` (`Addable.lean`), `YoungDiagram.IsRimHook`,
  `YoungDiagram.rimHookHeight` (`RimHook.lean`); `TauCeti.kostkaNumber` (`Kostka.lean`).
- **Littlewood–Richardson** (`Combinatorics/Young/LittlewoodRichardson/Basic.lean`): `TauCeti.LRTableau`,
  `TauCeti.LRTableau.highestWeight`, its `Finite` instance; `List.IsLatticeWord`
  (`RobinsonSchensted.lean`).
- **Insertion and RSK**: `TauCeti.rowBump` (`RowInsertion.lean`), `TauCeti.rowInsert`,
  `List.IsTableauRows` (`Schensted/Basic.lean`), `TauCeti.robinsonSchensted` (`RobinsonSchensted.lean`),
  `TauCeti.rsk` (`RSK.lean`), `Equiv.Perm.rsk_inv` (`Schensted/Symmetry.lean`),
  `TauCeti.exists_sortedLT_sublist_length_iff_le_length_headD_robinsonSchensted_fst`
  (`LongestSubsequence.lean`).
- **Counts and characters**: `Nat.Partition.zeroOneMatrixCount` (`Combinatorics/Enumerative/Partition/GaleRyser.lean`),
  `Nat.Partition.natMatrixCount_eq_sum_kostkaNumber_mul`
  (`RingTheory/MvPolynomial/Symmetric/Complete/Monomial.lean`), `TauCeti.spechtCharValue`
  (`RepresentationTheory/Symmetric/Specht/Character.lean`), `TauCeti.spechtCharValue_eq_sum_rimHook`
  (`Specht/MurnaghanNakayama.lean`), `TauCeti.symmetricCharacterTable_row_orthogonality`
  (`Specht/Orthogonality.lean`); `TauCeti.SymmetricFunction`.

### From TauCetiRoadmap.RepresentationTheory.SchurWeyl

Section 7.1 supplies inward and reverse slides with the tie rules of the Conventions, the
inverse-slide law, rectification and its independence of the slide order, the two Knuth relations
with the weak inequalities, Greene's theorem for weakly increasing subsequences, the
insertion-tableau characterisation of Knuth equivalence, standardisation and destandardisation of
skew tableaux, and dual equivalence with its exchange lemma. Section 7.2 supplies evacuation of
standard tableaux of straight shape with its involution property, semistandard evacuation `evac_d`,
RSK for permutations, words and finitely supported matrices of natural numbers with
`RSK(Aᵀ) = (Q(A), P(A))` and `RSK(reverse σ) = (Pᵗ, evac(Q)ᵗ)`, and `c^κ_(μν) = c^κ_(νμ)`. Section 7.5
supplies `Λ_R` with its Hall form. Section 7.10 supplies the rule `s_μ s_ν = Σ c^κ_(μν) s_κ` in
`Λ_R`. Section 7.11 supplies `evac(Tᵗ) = evac(T)ᵗ`, `RSK(σ^♯) = (evac P(σ), evac Q(σ))` and the
equality of `evac_n` with `evac` on standard tableaux.

### From TauCetiRoadmap.SymmetricFunctions

Section 1.2 supplies the power-sum basis over ℚ; §1.5 the Cauchy elements `C_n`, `C′_n`; §2.2 skew
Schur functions in Λ, `s_(λ/μ) = Σ_ν c^λ_(μν) s_ν`, the half-turn invariance, the specialization to
skew Schur polynomials and the adjoint and multiplication rim-hook rules; §2.3 ribbon Schur
functions `r_α`; §3.2 the finite principal specialization and Gaussian binomials; §3.3 the stable
principal specialization `ps_q`; §4.5 Littlewood's identity; §5.1 QSym, `F_α`, `ι` and the
involution ρ; §5.2 linear extensions of labelled posets; §5.3 Gessel's expansion and `ps_q(F_α)`;
§5.4 `⟨r_α, r_β⟩` as a permutation count.

### From TauCetiRoadmap.PermutationStatistics

Section 1.1 supplies the descent set, `des` and `maj` of a word `w : Fin n → α` over a linear
order, zero-indexed, and on `Equiv.Perm (Fin n)` read as a word.

## Provenance

The table maps sections to the files of the Axiom formalization where a proof can be read. It is a
reading aid: Axiom's definitions are not prescriptive, and several differ from this roadmap's
conventions (Axiom's Knuth moves use strict inequalities and are correct only for distinct
letters, its slides move the right neighbour on ties, its fillings are shape-free functions, and
its Littlewood–Richardson coefficient is a rational Hall inner product).

| Section | Axiom files (under `EnumerativeCombinatorics/`) |
|---|---|
| §1.1 | `YoungTableau/Knuth/{KnuthEquivalence,KnuthReadingWord}.lean` |
| §1.2 | `YoungTableau/RSK.lean` |
| §1.3 | `YoungTableau/{GreeneTheorem,Schensted}.lean`, `YoungTableau/Knuth/GreeneInvariants.lean` |
| §2.1 | `YoungTableau/JeuDeTaquin/{SlideKnuth,Rectify,RestrictEntries,Relabel}.lean`, `YoungTableau/Knuth/TwoRowExchange.lean` |
| §2.2 | `YoungTableau/StandardTableauCount.lean`, `YoungTableau/JeuDeTaquin/DiagramChain.lean` |
| §2.3 | `YoungTableau/JeuDeTaquin/{SlideSequence,GrowthDiagramShape,GrowthLocalRule,GrowthSymmetry}.lean` |
| §2.4 | `YoungTableau/Evacuation/` |
| §3.1 | `YoungTableau/LittlewoodRichardson/{Standardization,StandardizationJdt,LatticeWindow,StraightLRTableau,LRTableauCount,JeuDeTaquinRule}.lean` |
| §3.2 | `YoungTableau/LittlewoodRichardson/{InverseReadingWords,IntertwiningBijection}.lean` |
| §3.3 | `YoungTableau/LittlewoodRichardson/BZPattern.lean` |
| §4.1 | `YoungTableau/RSK/Symmetry.lean` |
| §4.2 | `YoungTableau/DualRSK.lean` |
| §4.3 | `YoungTableau/{InversionPoset,GrowthDiagram}.lean` |
| §5.1 | `SymmetricFunction/QuasiSymmetric/{RSKDescent,BorderStripSchur}.lean` |
| §5.2 | `SymmetricFunction/QuasiSymmetric/{DescentSymmetry,PrincipalSpecialization,PrincipalSpecializationFin}.lean` |
| §5.3 | `Permutation/DoubleEulerian.lean` |
| §5.4 | `SymmetricFunction/Schur/Kostka.lean` |
| §5.5 | `SymmetricGroupCharacter/{BorderStrip,BorderStripTableau,PowerSumExpansion,Staircase}.lean` |

## References

- R. P. Stanley, *Enumerative Combinatorics*, vol. 2, Cambridge University Press, 1999.
  §§7.10–7.11, 7.13–7.14, 7.17, 7.19, 7.23 and Appendix 1 (by S. Fomin), §§A1.1–A1.3. Two printed
  statements appear here in corrected form: equation (A1.126), stated in the book for any positive
  integer k and a standard tableau P with Knuth transformations defined on distinct letters, holds
  for every tableau P and every k with the weak Knuth moves of §1.1 (with moves on distinct letters
  it needs every letter of the word `reading(P) k` distinct); and Lemma
  A1.3.6 needs the window condition for every row of ν including the last. Vol. 1, 2nd ed., 2012,
  §3.5.
  <!-- UNVERIFIED: page numbers pp. 413–437 for Appendix 1 are from the blueprint digest; the precise wording of (A1.126) as printed is from the digest, not the book. -->
- Axiom Math, *Stanley's Enumerative Combinatorics formalized in Lean 4*,
  https://github.com/AxiomMath/EnumerativeCombinatorics, commit 21382f1, Apache-2.0; blueprint at
  https://enumerativecombinatorics.axiommath.ai/blueprint.html.
- Page numbers for EC1 refer to the author's version of 15 July 2011 (https://math.mit.edu/~rstan/ec/),
  whose theorem and equation numbers agree with the printed second edition; page numbers for EC2
  refer to the 1999 printing.
- W. Fulton, *Young Tableaux*, Cambridge University Press, 1997. Chapters 1–5 and Appendix A.
- C. Greene, *An extension of Schensted's theorem*, Adv. Math. 14 (1974), 254–265.
- D. E. Knuth, *Permutations, matrices, and generalized Young tableaux*, Pacific J. Math. 34
  (1970), 709–727.
- A. Lascoux, M.-P. Schützenberger, *Le monoïde plaxique*, in *Noncommutative structures in
  algebra and geometric combinatorics*, Quad. Ric. Sci. 109 (1981), 129–156.
- S. Fomin, *Schensted algorithms for dual graded graphs*, J. Algebraic Combin. 4 (1995), 5–45.
- M. Haiman, *Dual equivalence with applications, including a conjecture of Proctor*, Discrete
  Math. 99 (1992), 79–113.
- A. D. Berenstein, A. V. Zelevinsky, *Triple multiplicities for sl(r+1) and the spectrum of the
  exterior algebra of the adjoint representation*, J. Algebraic Combin. 1 (1992), 7–22.
- I. Pak, E. Vallejo, *Combinatorics and geometry of Littlewood–Richardson cones*, European J.
  Combin. 26 (2005), 995–1008.
- A. M. Garsia, I. Gessel, *Permutation statistics and partitions*, Adv. Math. 31 (1979), 288–305.
<!-- UNVERIFIED: bibliographic details (volumes, pages) of the papers above are from memory. -->
