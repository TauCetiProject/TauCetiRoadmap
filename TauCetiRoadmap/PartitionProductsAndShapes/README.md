# Roadmap: Partition products and shapes

**Summary.** A partition of n can be read three ways: as its row lengths
`λ_1 ≥ λ_2 ≥ ⋯`, as its column lengths, the conjugate partition `λ'`, or as its multiplicities
`m_i(λ)`, the number of parts equal to i. Each reading turns a family of partitions into a product
or a sum of products of power series, and conjugation exchanges the first two. This roadmap builds
the dictionary between the three readings and the generating functions it produces, and applies it
to partitions in a rectangle, to the covers of Young's lattice and to unimodal sequences.

The headline theorems are these.

- *Products over part sizes.* For subsets `S_i ⊆ ℕ`, the partitions whose multiplicity of i lies in
  `S_i` for every `i ≥ 1` have generating function `Π_{i ≥ 1} Σ_{j ∈ S_i} x_i^j` in countably many
  variables, and `Π_{i ≥ 1} Σ_{j ∈ S_i} q^{ij}` in one; `m_i(λ') = λ_i − λ_{i+1}`; and
  `n(λ) = Σ_i (i − 1) λ_i = Σ_j C(λ'_j, 2)`.
- *The Durfee square.* The partitions whose Durfee square has side exactly s, weighted by
  `x^ℓ(λ) q^|λ|` with `ℓ(λ)` the number of parts, have generating function
  `x^s q^{s²} / ((1 − q)⋯(1 − q^s)(1 − xq)⋯(1 − xq^s))`; at `x = 1` this is
  `q^{s²} / ((1 − q)⋯(1 − q^s))²`, which is 1 for `s = 0`, the empty diagram alone. Summed over s
  this is the two-variable Durfee identity `Σ_λ x^ℓ(λ) q^|λ| = Σ_s x^s q^{s²}/((q; q)_s (xq; q)_s)`.
- *Covers in Young's lattice.* An addable cell of a partition μ of n extends the first row of some
  length d (with `d = 0` for a new row). Deleting one row of length d from μ is a bijection from the
  pairs (μ, addable cell) onto the partitions of the numbers `0, 1, …, n`, so the number of cover
  pairs `μ ⋖ ν` with `|μ| = n` is `p(0) + p(1) + ⋯ + p(n)`: 1, 2, 4, 7 for `n = 0, 1, 2, 3`.
- *Unimodal sequences.* With `θ(q) = Σ_{i ≥ 0} (−1)^i q^{i(i+1)/2}` and `P(q) = Σ p(n) qⁿ`, the
  number `v(n)` of V-partitions of n and the number `u(n)` of compositions of n whose parts first
  weakly increase and then weakly decrease satisfy `Σ v(n) qⁿ = θ(q) P(q)²` and
  `Σ u(n) qⁿ = (1 − θ(q)) P(q)²`; a sieve on double partitions proves the first, and a bijection
  `u(n) + v(n) = d(n)` with the double partitions of n gives the second.

Mathlib supplies partitions, Young diagrams, conjugation, the one-variable product over part sizes
for weights with `f(i, 0) = 1`, and the pentagonal number theorem; Tau Ceti supplies the
row/column dictionary of conjugation, multiplicity vectors, the Durfee dissection of a Young
diagram, the bounded and length-weighted partition series, addable cells and corners, and the
diagrams in a rectangle with their beta-number subsets and complements. PeckOrdersAndGaussianUnimodality
owns Young's lattice in a box and the identification of its rank numbers with Gaussian
coefficients; QSeriesPartitionsAndMockModularForms owns the Euler identities, the rectangle
polynomial and the rank series; PartitionFunctionAsymptotics owns the Durfee size, Frobenius
coordinates and self-conjugate partitions. The unimodality predicate of Layer 5 holds for every
sequence that is symmetric and monotone on its lower half, the form in which
PeckOrdersAndGaussianUnimodality states the unimodality of Gaussian coefficients. TableauAlgorithms
uses the covers of Young's lattice of Layer 4.

Layer 1 builds the three readings of a partition and the products over part sizes. Layer 2 builds
the generating functions by number of parts and by Durfee square, and Euler's recurrence for
`p(n)`. Layer 3 relates the two rectangle carriers and reads a partition in a rectangle as a
boundary word. Layer 4 grades Young's lattice and counts its covers. Layer 5 builds unimodal
sequences, double partitions and V-partitions.

## Conventions

- **Partitions and diagrams.** A partition of n is Mathlib's `Nat.Partition n`; its Young diagram
  is `YoungDiagram.ofPartition`, and `YoungDiagram.equivPartition` identifies the diagrams with
  `n` cells with the partitions of n. Rows and columns are numbered from 0: Stanley's `λ_i` is
  `rowLen (i − 1)` and his `λ'_j` is `colLen (j − 1)`, `0` past the last row or column. The number
  of parts `ℓ(λ)` is `Multiset.card μ.parts = colLen 0`, the largest part is
  `μ.parts.sup = rowLen 0`, and the size of a diagram is `YoungDiagram.card`. The conjugate is
  Mathlib's `Nat.Partition.conjugate`, whose diagram is the transpose
  (Tau Ceti `YoungDiagram.ofPartition_conjugate`).
- **Multiplicities.** The multiplicity vector of a partition is Tau Ceti's
  `TauCeti.sigmaPartitionEquivFinsupp : (Σ n, Nat.Partition n) ≃ (ℕ →₀ ℕ)`, whose value at `r` is
  the number of parts equal to `r + 1`. A variable `X r` of a power series in countably many
  variables stands for the part size `r + 1`.
- **Counts.** `p(n) = Fintype.card (Nat.Partition n)`, `p_k(n)` is the number of partitions of n
  with exactly k parts (`partsCount n k`), and Stanley's `n(λ) = Σ_i (i − 1) λ_i` is the sum of the
  row indices of the cells (`rowIndexSum`).
- **Series.** Power series are Mathlib's `PowerSeries`; infinite products are taken in
  `PowerSeries.WithPiTopology` or `MvPowerSeries.WithPiTopology`. For q in a commutative ring,
  `(a; q)_k` is Tau Ceti's `TauCeti.qPochhammer a q k = Π_{i<k} (1 − a q^i)`, so `(q; q)_k` is
  `qPochhammer X X k` and `(aq; q)_k` is `qPochhammer (C a * X) X k` in `R⟦X⟧`; a displayed
  quotient by such a product is its `invOfUnit 1`, and identities are stated with denominators
  cleared where that is shorter. The series of partitions with parts at most k weighted by
  `a^ℓ(λ)` is Tau Ceti's `Nat.Partition.boundedPartGenFun a k`; the series of all partitions
  weighted by `a^ℓ(λ)` is Tau Ceti's `Nat.Partition.partCountGenFun a`; the partition series
  `P(q)` is Mathlib's `Nat.Partition.genFun (fun _ _ => 1)`.
- **Durfee square.** The side of the Durfee square of a diagram is Tau Ceti's
  `YoungDiagram.durfeeSize`, the number of diagonal cells (PartitionFunctionAsymptotics §2.1);
  it is the rank of Stanley's EC1 §1.8, not Dyson's rank.
- **Rectangles.** The diagrams inside the rectangle with d rows and m columns are Tau Ceti's
  `Set.Iic (YoungDiagram.rect d m)`. PeckOrdersAndGaussianUnimodality's `L(k, j)` is the type of
  antitone maps `Fin k → Fin (j + 1)`, written `BoxPartition k j` in this roadmap's
  `Suggested.lean`; §3.1 identifies the two.
- **Young's lattice.** Mathlib's `YoungDiagram` with its `DistribLattice` order (containment of
  cells), graded by the number of cells (§4.1). Covers are Mathlib's `CovBy`; addable cells and
  corners are Tau Ceti's `YoungDiagram.IsAddable`, `YoungDiagram.addables`,
  `YoungDiagram.addCell`, `YoungDiagram.IsCorner`, `YoungDiagram.corners`.
- **Words.** A word is `w : Fin N → α`; its inversions are Tau Ceti's
  `Finset.univ.inversions w`, the pairs of positions `i < j` with `w j < w i`.
- **Unimodality.** The predicates of §5.1 call the empty list unimodal. Stanley's unimodal
  sequences of weight n are nonempty compositions (Mathlib's `Composition n`), so `u(0) = 0`.

## Layer 1: three readings of a partition

### 1.1 Rows, columns and multiplicities

Prove, for every Young diagram μ and every partition of n:

- *Multiplicities of the conjugate.* For every `i`, the number of columns of length `i + 1` is
  `μ.rowLen i − μ.rowLen (i + 1)`; for a partition,
  `μ.conjugate.parts.count (i + 1) = rowLen i − rowLen (i + 1)` of its diagram, and, applying this
  to the conjugate, `μ.parts.count (i + 1) = colLen i − colLen (i + 1)`.
- *Bounded length and bounded parts.* Conjugation restricts to bijections between the partitions
  of n with at most k parts and those with every part at most k, and between those with exactly k
  parts and those with largest part k (`conjugateBoundedEquiv`, `conjugateExactEquiv`).
- *Multiplicity vectors.* The partition with multiplicity vector `s : ℕ →₀ ℕ` partitions
  `Σ_r (r + 1) s(r)` and has `Σ_r s(r)` parts.
- *Stanley's Proposition 1.8.3.* Define `rowIndexSum μ = Σ_{(i, j) ∈ μ} i`. Then
  `rowIndexSum μ = Σ_i i · rowLen i = Σ_j C(colLen j, 2)` (the cells of column j contribute
  `0 + 1 + ⋯ + (colLen j − 1)`), and `Σ_j (colLen j)² = μ.card + 2 · rowIndexSum μ`, which is Tau
  Ceti's `Nat.Partition.sum_sq_conjugate_parts_eq_add_two_mul_sum_choose_two` read through the
  first identity.

*Source:* EC1 §1.8, Proposition 1.8.3, p. 69; Pak, *Partition bijections, a survey*, §2.1.1
(conjugation and `λ'_i = m_i + m_{i+1} + ⋯`) and §2.2.1; Macdonald, *Symmetric Functions and Hall
Polynomials*, Ch. I, §1, (1.5) and (1.6); Axiom `Partition/Basic.lean`,
`Partition/Restricted.lean`.

*Needs:* Tau Ceti `YoungDiagram.ofPartition_conjugate`, `Nat.Partition.conjugate_parts`,
`Nat.Partition.card_conjugate_parts`, `Nat.Partition.sup_conjugate_parts`,
`Nat.Partition.sum_map_conjugate_parts`,
`Nat.Partition.sum_sq_conjugate_parts_eq_add_two_mul_sum_choose_two`,
`YoungDiagram.rowLen_ofPartition`, `YoungDiagram.colLen_ofPartition`,
`TauCeti.sigmaPartitionEquivFinsupp`, `TauCeti.parts_sigmaPartitionEquivFinsupp_symm`; Mathlib
`Nat.Partition`, `Nat.Partition.conjugate`, `Nat.Partition.conjugate_conjugate`, `YoungDiagram`,
`YoungDiagram.transpose`.

*Suggested form:* `card_colLen_eq_succ`, `count_conjugate_parts`, `conjugateBoundedEquiv`,
`conjugateExactEquiv`, `fst_sigmaPartitionEquivFinsupp_symm`,
`card_parts_sigmaPartitionEquivFinsupp_symm`, `rowIndexSum`, `rowIndexSum_eq_sum_rowLen`,
`rowIndexSum_eq_sum_choose`, `sum_sq_colLen` in `Suggested.lean`.

**Checks.**

- `λ = 75332` has conjugate `5542211`: two parts 1 (`λ_1 − λ_2 = 2`), two parts 2 (`5 − 3`), none
  equal to 3 (`3 − 3`), one 4 (`3 − 2`) and two 5 (`2 − 0`).
- `n(75332) = 0·7 + 1·5 + 2·3 + 3·3 + 4·2 = 28 = C(5,2) + C(5,2) + C(4,2) + C(2,2) + C(2,2)`, and
  `Σ (λ'_j)² = 25 + 25 + 16 + 4 + 4 + 1 + 1 = 76 = 20 + 2·28`.
- `λ = (3, 1)`: `n(λ) = 1 = C(2, 2)`. Counting rows from 1 (`Σ i λ_i`) gives `5 = n(λ) + |λ|`,
  not `n(λ)`.
- `s = single 0 2 + single 2 1` is the partition `(3, 1, 1)` of `1·2 + 3·1 = 5` with 3 parts.

### 1.2 Products over part sizes

Prove, over every commutative ring R with any topology:

- *Stanley's Proposition 1.8.1.* For `S : ℕ → Set ℕ`, in `MvPowerSeries ℕ R`, the product over r
  of the series `Σ_{j ∈ S(r+1)} (X r)^j` converges to the series whose coefficient at
  `c : ℕ →₀ ℕ` is 1 if `c r ∈ S(r + 1)` for every r and 0 otherwise, that is, by Tau Ceti's
  `sigmaPartitionEquivFinsupp`, to the sum over the partitions with `m_{r+1}(λ) ∈ S(r + 1)` for
  every r of `Π_r (X r)^{m_{r+1}(λ)}`.
- *Stanley's Corollary 1.8.2.* In `R⟦X⟧`, the product over `i ≥ 1` of `Σ_{j ∈ S i} X^{ij}`
  converges to `Σ_n #{λ ⊢ n | m_i(λ) ∈ S i for all i ≥ 1} Xⁿ`, for arbitrary `S i`, including
  those not containing 0 (then the factor has no constant term).

When `0 ∈ S i` for every i, the second statement is Mathlib's `Nat.Partition.hasProd_genFun` for
the weight `f(i, c) = [c ∈ S i]` together with `Nat.Partition.coeff_genFun`; Mathlib's `genFun`
reads `f(i, 0)` as 1, so the case `0 ∉ S i` is a statement of its own. The specializations to
parts in a set and to multiplicities below m are Mathlib's
`Nat.Partition.hasProd_powerSeriesMk_card_restricted` and
`Nat.Partition.hasProd_powerSeriesMk_card_countRestricted`, and to distinct versus odd parts
Mathlib's `Nat.Partition.card_odds_eq_card_distincts`.

*Source:* EC1 §1.8, Proposition 1.8.1, pp. 68–69, and Corollary 1.8.2, p. 69; Pak, *Partition
bijections*, §2.2.1; Andrews, *The Theory of Partitions*, Ch. 1, Theorem 1.1; Axiom
`Partition/Restricted.lean`.

*Needs:* §1.1; Tau Ceti `TauCeti.sigmaPartitionEquivFinsupp`,
`TauCeti.sigmaPartitionEquivFinsupp_apply`; Mathlib `MvPowerSeries.WithPiTopology`,
`PowerSeries.WithPiTopology`, `Nat.Partition.genFun`, `Nat.Partition.hasProd_genFun`.

*Suggested form:* `hasProd_multiplicity`, `hasProd_card_multiplicity` in `Suggested.lean`.

**Checks.**

- `S i = {0, 1}` for all i: the one-variable product is `Π (1 + q^i)`, the series of partitions
  into distinct parts; its coefficient of `q⁴` is 2 (`4`, `31`).
- `S 1 = {1}` and `S i = {0}` for `i ≥ 2`: the product is `q`, and the only partition counted is
  `(1)`. Reading `f(1, 0)` as 1, as Mathlib's `genFun` does, would also count the empty partition.
- `S i = ℕ` for all i gives `P(q)`, with coefficients `1, 1, 2, 3, 5, 7`.

## Layer 2: generating functions by length and the Durfee square

### 2.1 Partitions with a given number of parts

Prove:

- `p_{k+1}(n + 1) = p_k(n) + p_{k+1}(n − k)` for all n and k, with natural subtraction (a
  partition with `k + 1` parts either has a part 1, which is removed, or loses one from each part);
- `(Σ_n p_k(n) qⁿ) · (q; q)_k = q^k` in `R⟦X⟧` over every commutative ring, by §1.1 (exactly k
  parts ↔ largest part k) and Tau Ceti's `Nat.Partition.boundedPartGenFun_mul_qPochhammer`;
- *Euler's recurrence.* For `n ≥ 1`, in ℤ,
  `p(n) = Σ_{k ≥ 1} (−1)^{k+1} (p(n − k(3k − 1)/2) + p(n − k(3k + 1)/2))` with `p(m) = 0` for
  `m < 0`: the coefficient of `qⁿ` in `P(q) · Π_{i ≥ 1} (1 − q^i) = 1`, the product expanded by
  Mathlib's pentagonal number theorem.

Summing the second statement against `a^k` gives the length-weighted series
`Σ_λ a^ℓ(λ) q^|λ| = Σ_k a^k q^k / (q; q)_k`, Euler's expansion of `1/(aq; q)_∞`; the series form is
Tau Ceti's `Nat.Partition.partCountGenFun_eq_invOfUnit_formalQPochhammerTail` with the Euler
identity of QSeriesPartitionsAndMockModularForms §2.4, and is not restated here.
QSeriesPartitionsAndMockModularForms §3.5 states `P(q) · Π (1 − q^i) = 1` on its own carrier.

*Source:* EC1 §1.7, pp. 65–66 (the recurrence for `p_k(n)`), §1.8, (1.76), p. 68, and (1.91), p. 77;
Pak, *Partition bijections*, §2.2.1, §2.2.3 (Euler's first row decomposition) and §5.4 (Euler's
recurrence, bijectively); Andrews, *The Theory of Partitions*, Corollary 1.7; Axiom
`Partition/Basic.lean`, `Partition/Restricted.lean`, `Partition/Pentagonal.lean`.

*Needs:* §1.1; Tau Ceti `Nat.Partition.boundedPartGenFun`,
`Nat.Partition.boundedPartGenFun_mul_qPochhammer`, `Nat.Partition.partCountGenFun`,
`Nat.Partition.partCountGenFun_mul_formalQPochhammerTail`, `TauCeti.formalQPochhammerTail_one`,
`TauCeti.qPochhammer`; Mathlib `PowerSeries.pentagonalSeries`,
`PowerSeries.coeff_pentagonalSeries_mul_eq_extend`, `pentagonal`.

*Suggested form:* `partsCount`, `partsCount_succ_succ`, `partsCount_series_mul_qPochhammer`,
`card_partition_eq_sum_pentagonal` in `Suggested.lean`.

**Checks.**

- `p_2(5) = 2` (`41`, `32`) and `p_3(6) = p_2(5) + p_3(3) = 2 + 1 = 3`.
- `k = 0`: `p_0(n) = [n = 0]` and the series identity reads `1 · 1 = 1`.
- `p(5) = p(4) + p(3) − p(0) = 5 + 3 − 1 = 7`; `p(7) = p(6) + p(5) − p(2) − p(0) = 11 + 7 − 2 − 1
  = 15`.

### 2.2 Distinct parts and the staircase

Prove that subtracting `k, k − 1, …, 1` from the parts, in decreasing order, of a partition of
`m + C(k + 1, 2)` into k distinct parts is a bijection onto the partitions of m into at most k
parts; hence the two sets have the same number of elements. With §2.1 this gives Stanley's
(1.83) term by term; the series `Σ_{distinct} a^ℓ(λ) q^|λ| = Π (1 + a q^i)` is Tau Ceti's
`Nat.Partition.distinctPartGenFun_eq_formalQPochhammerTail`, and its expansion
`Σ_k a^k q^{k(k+1)/2}/(q; q)_k` is the Euler identity of QSeriesPartitionsAndMockModularForms
§2.4.

*Source:* EC1 Proposition 1.8.6(c), p. 72, proof p. 73; Pak, *Partition bijections*, §2.3.4
(Sylvester's triangle); Axiom `Partition/Restricted.lean`.

*Needs:* §1.1; Mathlib `Nat.Partition.distincts`.

*Suggested form:* `card_distincts_card_eq` in `Suggested.lean`.

**Checks.**

- `m = 1`, `k = 2`: the partitions of 4 into two distinct parts are `31` alone, and the
  partitions of 1 into at most two parts are `1` alone.
- `m = 2`, `k = 2`: `41`, `32` correspond to `2`, `11`.
- `k = 0`: one partition on each side when `m = 0`, none when `m > 0`.

### 2.3 The Durfee square

For every commutative ring R, `a ∈ R` and `s ∈ ℕ`, prove:

- *Fixed side with a length marker.* `Σ_n (Σ_{λ ⊢ n, durfeeSize λ = s} a^ℓ(λ)) qⁿ =
  a^s q^{s²} · B_1(s) · B_a(s)`, where `B_a(s) = boundedPartGenFun a s = 1/(aq; q)_s`;
- *Fixed side* (`a = 1`). `(Σ_n #{λ ⊢ n | durfeeSize λ = s} qⁿ) · (q; q)_s² = q^{s²}`; for
  `s = 0` the series is 1, the empty diagram alone;
- *The two-variable Durfee identity* (Stanley's Proposition 1.8.6(b)).
  `Σ_λ a^ℓ(λ) q^|λ| = Σ_s a^s q^{s²} / ((q; q)_s (aq; q)_s)`, each coefficient a finite sum over
  `s ≤ n`.

Route: Tau Ceti's `YoungDiagram.durfeeDissection` cuts a diagram into its Durfee square of side
s, the transpose of the part to its right and the part below, both with rows at most s; the size
is `s² + |right| + |below|` (`YoungDiagram.card_cells_eq_durfeeDissection`) and the number of rows
is `s + ℓ(below)` (`YoungDiagram.colLen_zero_eq_durfeeSize_add`). So the right part contributes
`B_1(s)` and the part below `B_a(s)`, and §1.1 converts "rows at most s" to "parts at most s".
At `a = 1` the sum over s is the value at `z = 1` of the rank series of
QSeriesPartitionsAndMockModularForms §4.3 (Tau Ceti's `Nat.Partition.rankGenFun_eq_durfee`), a
different two-variable refinement: it marks `λ_1 − ℓ(λ)`, this section marks `ℓ(λ)`.

*Source:* EC1 Proposition 1.8.6(b) and Figure 1.18, p. 72; EC2, second edition, supplementary
problem 2 for Chapter 7, p. 575, solution p. 626 (fixed Durfee square); Pak, *Partition bijections*,
§2.3.1 (the Durfee bijection, Euler's and Cauchy's identities); Andrews, *The Theory of Partitions*,
(2.2.9); Axiom `Partition/DurfeeSquare.lean`.

*Needs:* §1.1; PartitionFunctionAsymptotics §2.1; Tau Ceti `YoungDiagram.durfeeSize`,
`YoungDiagram.durfeeDissection`, `YoungDiagram.durfeeDissection_fst`,
`YoungDiagram.card_cells_eq_durfeeDissection`, `YoungDiagram.colLen_zero_eq_durfeeSize_add`,
`Nat.Partition.boundedPartGenFun`, `Nat.Partition.boundedPartGenFun_eq_invOfUnit_qPochhammer`,
`Nat.Partition.partCountGenFun`, `YoungDiagram.rowLen_zero_ofPartition`; Mathlib
`YoungDiagram.equivPartition`.

*Suggested form:* `durfeeSeries_eq`, `durfeeCount_series_mul`, `partCountGenFun_eq_sum_durfee` in
`Suggested.lean`.

**Checks.**

- `s = 0`: the series is 1 (only the empty diagram), and `q^0 / (q; q)_0² = 1`. A convention that
  dropped the empty diagram would give 0.
- `s = 1`: the coefficients of `q/(1 − q)²` are `0, 1, 2, 3, 4, …`, the hooks of each size;
  with the marker, size 3 gives `a + a² + a³` (`3`, `21`, `111`), the coefficient of `q³` in
  `a q / ((1 − q)(1 − aq))`.
- `s = 2`: coefficients `1, 2, 5, 8, 14, 20` at `n = 4, …, 9`, those of `q⁴/((1 − q)(1 − q²))²`;
  `s = 3`: `1, 2, 5, 10, 18` at `n = 9, …, 13`.
- `75332` has Durfee square of side 3, right part `(4, 2)` transposed to `(2, 2, 1, 1)` and part
  below `(3, 2)`: `9 + 6 + 5 = 20` cells and `3 + 2 = 5` rows.
- The sum of the fixed-side series over `s ≤ 4` has coefficient `p(20) = 627` at `q^{20}`.

## Layer 3: partitions in a rectangle

### 3.1 Boxes, transposition and boundary words

Prove:

- *The two carriers.* `f ↦ YoungDiagram.ofRowLensFin f` is an order isomorphism from
  PeckOrdersAndGaussianUnimodality's `L(k, j)` (antitone `Fin k → Fin (j + 1)`) onto Tau Ceti's
  `Set.Iic (YoungDiagram.rect k j)`, with inverse `μ ↦ (i ↦ μ.rowLen i)`, and the diagram of f has
  `Σ_i f i` cells (`boxPartitionOrderIso`).
- *Transposition.* `μ ↦ μᵀ` is an order isomorphism `Set.Iic (rect d m) ≃o Set.Iic (rect m d)`
  preserving the number of cells.
- *Boundary words.* For μ in the rectangle with k rows and j columns, the word
  `w_μ : Fin (j + k) → Fin 2` with the letter 1 exactly at the positions `i + j − μ.rowLen i`
  (`i < k`) has k letters 1 and `inv(w_μ) = μ.card`; `μ ↦ w_μ` is a bijection onto the words with
  k letters 1. (The 1 of row i has `μ.rowLen i` letters 0 after it; reading `w_μ` from the right,
  a 0 is a step along a row and a 1 a step up the boundary of the diagram.)

Consequently the number of diagrams of size m in the rectangle is the number of such words with m
inversions. That both are the coefficient of `q^m` in the Gaussian polynomial `[j + k  k]_q` is
PeckOrdersAndGaussianUnimodality §4.2 (on `L(k, j)`, by a recursion that reads, in Stanley's
notation `p(j, k, n)`, `p(j + 1, k + 1, n) = p(j + 1, k, n) + p(j, k + 1, n − k − 1)`),
QSeriesPartitionsAndMockModularForms §3.1 (through the beta-number subsets), and, for words,
WordAndPermutationStatistics §1.3; the complement of a diagram in the rectangle, which reverses the
order and sends size m to `jk − m`, is Tau Ceti's `YoungDiagram.rectComplementOrderIso`. None of
these is restated here.

*Source:* EC1 §1.7, Proposition 1.7.3 and the paragraph after it, pp. 65–67; Aigner,
*A Course in Enumeration*, pp. 38 and 126; Pak, *Partition bijections*, §2.2.5;
Andrews, *The Theory of Partitions*, Theorem 3.1; Axiom `Partition/Basic.lean`.

*Needs:* PeckOrdersAndGaussianUnimodality §4.1; Tau Ceti `YoungDiagram.rect`,
`YoungDiagram.le_rect_iff`, `YoungDiagram.transpose_rect`, `YoungDiagram.ofRowLensFin`,
`YoungDiagram.rowLen_ofRowLensFin`, `YoungDiagram.ofRowLensFin_rowLen`,
`YoungDiagram.card_ofRowLensFin`, `Finset.inversions`; Mathlib `YoungDiagram.transpose`,
`OrderIso`.

*Suggested form:* `BoxPartition`, `boxPartitionOrderIso`, `card_boxPartitionOrderIso`,
`rectTransposeOrderIso`, `boundaryWord`, `card_boundaryWord_eq_one`,
`card_inversions_boundaryWord`, `bijective_boundaryWord` in `Suggested.lean`.

**Checks.**

- The rectangle with 2 rows and 2 columns: `(2, 1)` has boundary word `1 0 1 0` with 3
  inversions; `∅` has `0 0 1 1` (none) and `(2, 2)` has `1 1 0 0` (four). The six diagrams have
  sizes `0, 1, 2, 2, 3, 4`.
- The rectangle with 2 rows and 3 columns: `(1)` has boundary word `0 0 1 0 1`, with one inversion.
- Placing the 1s at `i + μ.rowLen i` instead can merge their positions: `(1)` in the 2 × 2
  rectangle gives `0 1 0 0`, with only one 1 and two inversions. Even the empty 1 × 1 diagram gets
  `1 0`, with one inversion instead of none.
- `L(1, n)` corresponds to the one-row diagrams `(0), (1), …, (n)`.

## Layer 4: covers in Young's lattice

### 4.1 Covers and cover pairs

Prove:

- `GradeMinOrder ℕ YoungDiagram` with `grade μ = μ.card`;
- `μ ⋖ ν` if and only if `ν = μ.addCell c` for an addable cell c of μ; the diagrams covering μ
  are therefore counted by `#μ.addables`, and those covered by μ by `#μ.corners`
  (Tau Ceti `YoungDiagram.cornersEquivPartition`);
- `#μ.addables` is one more than the number of distinct row lengths of μ, and `#μ.corners` equals
  it (an addable cell sits at the end of the first row of each length d occurring among
  `0` and the row lengths, a corner at the end of the last row of each positive length);
- *the cover-pair bijection.* For an addable cell c of μ, let `d = μ.rowLen c.1`, the length of
  the row that c extends, with `d = 0` when c opens a new row; c is then in the first row of
  length d. Deleting one row of length d from μ (nothing when `d = 0`) gives a partition of
  `|μ| − d`. On the pairs `(μ, c)` with `|μ| = n` this map is a bijection onto the partitions of
  the numbers `0, …, n`: the inverse takes a partition of `j ≤ n`, inserts a row of length
  `n − j` (nothing when `j = n`) and adds the cell at the end of the first row of that length;
- hence the number of cover pairs `μ ⋖ ν` with `|μ| = n` is `p(0) + p(1) + ⋯ + p(n)`.

DifferentialPosets §4.2 owns the order theory of Young's lattice as a whole: its
`isDifferential_youngDiagram` gives a rank function rising by one along covers (D1) and
`#(covers above μ) = #(covers below μ) + 1` (D2), and the *Covers* step of its proof is the cover
description above. This section takes those facts from there and does not restate them as
targets. It adds the instance `GradeMinOrder ℕ YoungDiagram`, which DifferentialPosets does not
declare, the cover description as the named lemma `covBy_iff` for TableauAlgorithms §2.2, the
refinement of the two counts by distinct row lengths, and the cover-pair bijection with its
count.

*Source:* EC2, second edition, supplementary problem 1 for Chapter 7, p. 575, solution p. 626
(cover pairs of Young's lattice); EC1 §3.21, Example 3.21.2(2),
p. 379, and Proposition 3.21.4, p. 382; R. P. Stanley, *Differential posets*, J. Amer. Math. Soc.
1 (1988), §1; S. Fomin, *Duality of graded graphs*, J. Algebraic Combin. 3
(1994).

*Needs:* §1.1; DifferentialPosets §4.2; Tau Ceti `YoungDiagram.IsAddable`, `YoungDiagram.addables`,
`YoungDiagram.mem_addables`, `YoungDiagram.addCell`, `YoungDiagram.card_addCell`,
`YoungDiagram.isAddable_iff_rowLen`, `YoungDiagram.IsCorner`, `YoungDiagram.corners`,
`YoungDiagram.erase`, `YoungDiagram.addCell_erase`, `YoungDiagram.erase_addCell`,
`YoungDiagram.cornersEquivPartition`; Mathlib `YoungDiagram`, `YoungDiagram.rowLens`,
`GradeMinOrder`, `CovBy`, `Nat.Partition.ofMultiset`.

*Suggested form:* `instGradeMinOrderYoungDiagram`, `covBy_iff`, `natCard_covBy`,
`card_addables`, `card_corners`, `coverPairPartition`, `bijOn_coverPairPartition`,
`natCard_coverPairs` in `Suggested.lean`.

**Checks.**

- Cover pairs from rank `0, 1, 2, 3, 4, 5`: `1, 2, 4, 7, 12, 19`, the partial sums of
  `p = 1, 1, 2, 3, 5, 7`. At `n = 0` the single pair is `∅ ⋖ (1)`, sent to the empty partition of
  0.
- Rank 2: `(2)` with the cell extending its row (`d = 2`) goes to `∅`; `(2)` with a new row goes to
  `(2)`; `(1, 1)` with the cell extending row 0 (`d = 1`) goes to `(1)`; `(1, 1)` with a new row
  goes to `(1, 1)`. These are the four partitions of `0, 1, 2`.
- Counting the diagrams ν of rank 3 that cover some μ of rank 2, instead of the pairs, gives
  `p(3) = 3`, not 4: `(2, 1)` covers both `(2)` and `(1, 1)`.
- `75332` has 4 distinct row lengths, 5 addable cells and 4 corners.

## Layer 5: unimodal sequences and V-partitions

### 5.1 Unimodal sequences

Define, for a preorder α:

- `ListIsUnimodal l` for `l : List α`: there is a j with `l.take j` weakly increasing and
  `l.drop j` weakly decreasing (Mathlib's `List.SortedLE`, `List.SortedGE`);
- `IsUnimodal f` for `f : ℕ → α`: there is a j with f monotone on `Set.Iic j` and antitone on
  `Set.Ici j`.

Both call constant sequences, and the empty list, unimodal. Prove: for a linear order,
`ListIsUnimodal l` holds exactly when there are no indices `i < j < k` with `l[j] < l[i]` and
`l[j] < l[k]` (no valley); the predicate is preserved by `List.reverse` and by monotone maps of α;
for lists of natural numbers, `ListIsUnimodal l ↔ IsUnimodal (fun i => l.getD i 0)`; a list of
positive elements of a linearly ordered commutative semiring with strict order
(`IsStrictOrderedRing`) that is log-concave, `l[i] · l[i+2] ≤ l[i+1]²`, is unimodal; a sequence
`f 0, …, f R` with `f (R − i) = f i` for `i ≤ R` and f monotone on `[0, R/2]` is unimodal, which is
how the rank numbers of a Peck order (Tau Ceti's `TauCeti.IsPeck`, fields `rank_symmetric` and
`rank_unimodal`) and the coefficients of a Gaussian polynomial (PeckOrdersAndGaussianUnimodality
§4.5) are unimodal sequences in this sense; and the rows of Pascal's triangle are unimodal.

Route: a valley-free list rises to its first maximum and cannot rise again after it. For
log-concavity, `l[i+1] ≤ l[i]` gives `l[i] · l[i+2] ≤ l[i+1]² ≤ l[i] · l[i+1]`, hence
`l[i+2] ≤ l[i+1]` after cancelling the positive `l[i]`. For a symmetric sequence, the split at
`R/2` works: on `[R/2, R]` it is antitone by symmetry. For Pascal's rows, Mathlib's
`Nat.choose_le_succ_of_lt_half_left` and Tau Ceti's `Nat.choose_succ_le_of_half_le` give the two
halves.

*Source:* EC1 §2.5, p. 238 (definition of unimodal sequences); Stanley, *Log-concave and unimodal
sequences in algebra, combinatorics, and geometry*, Ann. New York Acad. Sci. 576 (1989),
Introduction, p. 500; Axiom `Partition/UnimodalSequence.lean`.

*Needs:* Tau Ceti `Nat.choose_succ_le_of_half_le`, `TauCeti.IsPeck`; Mathlib `List.SortedLE`,
`List.SortedGE`, `MonotoneOn`, `AntitoneOn`, `IsStrictOrderedRing`, `Nat.choose`,
`Nat.choose_le_succ_of_lt_half_left`.

*Suggested form:* `ListIsUnimodal`, `IsUnimodal`, `listIsUnimodal_iff`,
`listIsUnimodal_iff_getD`, `listIsUnimodal_of_logConcave`, `listIsUnimodal_ofFn_of_symm`,
`listIsUnimodal_choose` in `Suggested.lean`.

**Checks.**

- `[1, 3, 2]` and `[2, 2]` are unimodal; `[2, 1, 2]` is not, the valley at the middle.
- The split form agrees with Stanley's `d₁ ≤ ⋯ ≤ d_j ≥ d_{j+1} ≥ ⋯`: for `[1, 2, 3, 1]` the split
  `j = 2` gives `[1, 2]` and `[3, 1]`, and Stanley's peak is at `j = 3`.
- Positivity is needed for log-concavity to imply unimodality: `[1, 0, 0, 1]` is log-concave
  (`1 · 0 ≤ 0²` and `0 · 1 ≤ 0²`) and not unimodal.
- `[1, 4, 6, 4, 1]` (Pascal's row 4) is unimodal and symmetric; the rank numbers `2, 1, 2` of the
  order in the Check of PeckOrdersAndGaussianUnimodality §1.2 are symmetric but not monotone on the
  lower half, and not unimodal.

### 5.2 Double partitions, V-partitions and the sieve

Define:

- `unimodalCompositions n`, the compositions of n whose parts form a nonempty unimodal list;
  `u(n)` is their number, so `u(0) = 0`;
- `doublePartitions n`, the pairs `(μ, ν)` of Young diagrams with `μ.card + ν.card = n`, and
  `d(n)` their number;
- `vPartitions n`, the triples `(c, μ, ν)` with `μ.rowLen 0 ≤ c`, `ν.rowLen 0 ≤ c` and
  `c + μ.card + ν.card = n`, and `v(n)` their number; and for `i ≥ 0` the subset `V^i_n` where
  `c > μ.rowLen 0 > μ.rowLen 1 > ⋯ > μ.rowLen (i − 1)`, so `V^0_n = V_n`;
- `θ(q) = Σ_{i ≥ 0} (−1)^i q^{i(i+1)/2}` over a commutative ring (`triangularSignSeries`).

Prove:

- these sets are finite, and `Σ_n d(n) qⁿ = P(q)²` (Stanley's (2.29));
- (2.26) and its V-analogue: `Σ_n u(n) qⁿ = Σ_{k ≥ 1} q^k P_{k−1}(q) P_k(q)` and
  `Σ_n v(n) qⁿ = Σ_{k ≥ 0} q^k P_k(q)²`, where `P_k = boundedPartGenFun 1 k`, coefficientwise;
- the maps `Γ_i : D_{n − C(i,2)} → V^{i−1}_n` for `i ≥ 1` and `n ≥ C(i, 2)`: add `i − 1 − k` to
  row k of μ for `k < i`, obtaining μ'; then `Γ_i(μ, ν)` is `(μ'.rowLen 0, μ' without its first
  row, ν)` if `μ'.rowLen 0 ≥ ν.rowLen 0`, and `(ν.rowLen 0, μ', ν without its first row)`
  otherwise. Prove that `Γ_i` lands in `V^{i−1}_n`, that each element of `V^i_n` has exactly two
  preimages and each element of `V^{i−1}_n − V^i_n` exactly one, and that `V^i_n = ∅` when
  `n < C(i + 1, 2)`;
- the sieve formula `v(n) = Σ_{i ≥ 0, C(i+1,2) ≤ n} (−1)^i d(n − C(i + 1, 2))` and
  Proposition 2.5.1, `Σ_n v(n) qⁿ = θ(q) P(q)²`, over every commutative ring.

Route: the fibre statement gives `#V^{i−1}_n = d(n − C(i, 2)) − #V^i_n`; telescope until
`V^i_n = ∅`. The product `θ P²` has the sieve formula as its coefficients. For (2.26), a unimodal
composition with largest part k is a partition into parts below k (read backwards), then the
first k, then a partition into parts at most k. The identity
`P_k(q) · (q; q)_k = 1` used to read these series is Tau Ceti's
`Nat.Partition.boundedPartGenFun_mul_qPochhammer`.

*Source:* EC1 §2.5, pp. 238–240, (2.26)–(2.29) and Proposition 2.5.1; F. C. Auluck, *On some new
types of partitions associated with generalized Ferrers graphs*, Proc. Cambridge Philos. Soc. 47
(1951), 679–686; E. M. Wright,
*Stacks*, Quart. J. Math. Oxford Ser. (2) 19 (1968), 313–320; Axiom
`Partition/DoublePartition.lean`, `Partition/GammaFiber.lean`, `Partition/UnimodalSequence.lean`.

*Needs:* §5.1; Tau Ceti `Nat.Partition.boundedPartGenFun`,
`Nat.Partition.boundedPartGenFun_mul_qPochhammer`; Mathlib `YoungDiagram`,
`YoungDiagram.equivPartition`, `Nat.Partition.genFun`, `Nat.Partition.coeff_genFun`,
`Composition`.

*Suggested form:* `unimodalCompositions`, `doublePartitions`, `vPartitions`,
`triangularSignSeries`, `doublePartitions_series`, `unimodalCompositions_series_eq_sum`,
`ncard_vPartitions_eq_sum`, `vPartitions_series` in `Suggested.lean`.

**Checks.**

- `v(0), …, v(8) = 1, 1, 3, 6, 12, 21, 38, 63, 106`; `v(4) = 12`: one V-partition with root 4, one
  each for `1 3`, `3 1`, `2 1 1`, `1 1 2` and `1 2 1`, two for `2 2` and four for `1 1 1 1`.
- `d(0), …, d(8) = 1, 2, 5, 10, 20, 36, 65, 110, 185`, and the sieve formula gives
  `v(6) = d(6) − d(5) + d(3) − d(0) = 65 − 36 + 10 − 1 = 38`.
- `Γ_1(∅, (1)) = (1, ∅, ∅)` and `Γ_1((1), ∅) = (1, ∅, ∅)`: the V-partition `(1; ∅; ∅) ∈ V^1_1` has
  two preimages.
- The fibre counts of `Γ_i` and the identities (2.26), its V-analogue and the sieve formula hold
  for all `n ≤ 12`.

### 5.3 Unimodal sequences of weight n

Prove Stanley's Proposition 2.5.2 bijectively: the map from `D_n` to `U_n ⊔ V_n` sending `(μ, ν)`
to the V-partition `(μ.rowLen 0, μ without its first row, ν)` when `μ.rowLen 0 ≥ ν.rowLen 0`, and
otherwise to the composition whose parts are the row lengths of μ in increasing order followed by
those of ν in decreasing order, is a bijection. Hence `u(n) + v(n) = d(n)`,
`Σ_n u(n) qⁿ + Σ_n v(n) qⁿ = P(q)²`, and Corollary 2.5.3:
`Σ_n u(n) qⁿ = (1 − θ(q)) P(q)² = (Σ_{i ≥ 1} (−1)^{i−1} q^{i(i+1)/2}) P(q)²` over every commutative
ring.

Route: the inverse cuts a nonempty unimodal composition just before its first maximal part; the
part before it is weakly increasing with entries below the maximum, so in the second case
`ν.rowLen 0 > μ.rowLen 0`.

*Source:* EC1 Proposition 2.5.2 and Corollary 2.5.3, pp. 240–241; Wright, *Stacks* (1968); Axiom
`Partition/DoublePartitionBijection.lean`.

*Needs:* §§5.1–5.2.

*Suggested form:* `card_unimodal_add_ncard_vPartitions`, `unimodalCompositions_series` in
`Suggested.lean`.

**Checks.**

- `u(1), …, u(8) = 1, 2, 4, 8, 15, 27, 47, 79`, and `u(n) + v(n) = d(n)` for `n ≤ 12`.
- `u(5) = 15`: of the 16 compositions of 5 only `2 1 2` is not unimodal.
- Counting the empty composition as unimodal would give `u(0) = 1` and `u(0) + v(0) = 2 ≠ d(0) = 1`.

## Downstream consumers

- TableauAlgorithms §2.2 takes the covers of Young's lattice from §4.1, to read standard skew
  tableaux as saturated chains. The count of cover pairs is also an independent check of the rank
  sums of Young's lattice as a 1-differential poset.
- §5.1 offers one predicate for the unimodality of a finite sequence, into which the form
  "symmetric and monotone on the lower half", used by PeckOrdersAndGaussianUnimodality §4.5 and by
  Tau Ceti's `TauCeti.IsPeck`, translates by `listIsUnimodal_ofFn_of_symm`. The unimodal
  compositions of §§5.2–5.3 are stated with it.

## Scope and ownership

Owned here: the multiplicities of the conjugate, conjugation between bounded length and bounded
parts, multiplicity vectors and `n(λ)` (§1.1); products over part sizes in one and in countably
many variables (§1.2); partitions by number of parts and Euler's recurrence (§2.1); the staircase
shift for distinct parts (§2.2); the Durfee-square series at fixed side with a length marker and
the two-variable Durfee identity (§2.3); the bridge between the rectangle carriers, transposition
of a rectangle and boundary words (§3.1); the instance `GradeMinOrder ℕ YoungDiagram`, the cover description as a
named lemma, the counts of addable cells and of corners by distinct row lengths, and the
cover-pair bijection (§4.1); the unimodality predicates (§5.1); double partitions, V-partitions
and unimodal sequences of weight n (§§5.2–5.3).

Taken from elsewhere, not restated:
- Mathlib: partitions, Young diagrams, conjugation, the one-variable products of
  `Nat.Partition.genFun` and their specializations to restricted parts and multiplicities,
  Euler's distinct-versus-odd theorem, the pentagonal number theorem.
- Tau Ceti: the row and column lengths of `YoungDiagram.ofPartition` and of the conjugate,
  `Σ (λ'_j)² = n + 2 Σ C(λ'_j, 2)`, multiplicity vectors, the bounded and length-weighted
  partition series with their product formulas, the Durfee dissection, Dyson's rank series in
  Durfee form, addable cells and corners, the diagrams in a rectangle with their beta-number
  subsets and complements.
- PartitionFunctionAsymptotics: the Durfee size and its API (§2.1), Frobenius coordinates (§2.2),
  self-conjugate partitions with Stanley's Proposition 1.8.4 (§2.3) and their Durfee decomposition
  (§2.4).
- QSeriesPartitionsAndMockModularForms: the Euler identities that expand `1/(aq; q)_∞` and
  `(−aq; q)_∞` (§2.4, Stanley's (1.82) and (1.83) as series), the rectangle polynomial and its
  identification with the Gaussian polynomial (§3.1), `P(q)` and `P(q)·Π(1 − q^i) = 1` on its
  carrier (§3.5), the rank series (§4.3).
- PeckOrdersAndGaussianUnimodality: Young's lattice in a box `L(m, n)`, its rank numbers as
  Gaussian coefficients (Stanley's Proposition 1.7.3), and the symmetry and unimodality of those
  coefficients.
- WordAndPermutationStatistics §1.3: inversions of words of given content and q-multinomial
  coefficients, in particular the inversion distribution of words with j letters 0 and k
  letters 1.
- DifferentialPosets: differential posets and their consequences; from §4.2, that Young's
  lattice is 1-differential, with its rank function, the description of its covers by addable
  cells and corners, and `#(covers above μ) = #(covers below μ) + 1`.

Outside this roadmap: plane partitions (PlanePartitions); tableaux and their enumeration
(TableauAlgorithms, TableauEnumeration); the asymptotics of `p(n)` (PartitionFunctionAsymptotics);
rank, crank and congruences (QSeriesPartitionsAndMockModularForms); the twelvefold way's partition
entries (StirlingLahAndBellNumbers).

## Exact supplier contracts

### From Mathlib

- **Partitions** (`Mathlib/Combinatorics/Enumerative/Partition/`): `Nat.Partition`,
  `Nat.Partition.parts`, `Nat.Partition.restricted`, `Nat.Partition.distincts`,
  `Nat.Partition.ofMultiset`, `Nat.Partition.conjugate`, `Nat.Partition.conjugate_conjugate`,
  `Nat.Partition.genFun`, `Nat.Partition.coeff_genFun`, `Nat.Partition.hasProd_genFun`,
  `Nat.Partition.hasProd_powerSeriesMk_card_restricted`,
  `Nat.Partition.hasProd_powerSeriesMk_card_countRestricted`,
  `Nat.Partition.card_odds_eq_card_distincts`.
- **Young diagrams** (`Mathlib/Combinatorics/Young/YoungDiagram.lean`,
  `Mathlib/Combinatorics/Enumerative/Partition/YoungDiagram.lean`): `YoungDiagram`, `rowLen`,
  `colLen`, `rowLens`, `transpose`, `transpose_transpose`, the `DistribLattice` instance,
  `YoungDiagram.ofPartition`, `YoungDiagram.equivPartition`.
- **Series and order**: `PowerSeries`, `PowerSeries.WithPiTopology`, `MvPowerSeries`,
  `MvPowerSeries.WithPiTopology`, `PowerSeries.invOfUnit`, `PowerSeries.pentagonalSeries`,
  `PowerSeries.coeff_pentagonalSeries_mul_eq_extend`, `pentagonal`, `GradeMinOrder`, `CovBy`,
  `OrderIso`, `List.SortedLE`, `List.SortedGE`, `MonotoneOn`, `AntitoneOn`, `Composition`,
  `Nat.choose_le_succ_of_lt_half_left`.

### From Tau Ceti

- **Partitions** (`TauCeti/Combinatorics/Enumerative/Partition/`): `Conjugate.lean`
  (`YoungDiagram.ofPartition_conjugate`, `Nat.Partition.conjugate_parts`,
  `Nat.Partition.card_conjugate_parts`, `Nat.Partition.sup_conjugate_parts`,
  `Nat.Partition.sum_map_conjugate_parts`); `ColumnSquares.lean`
  (`Nat.Partition.sum_sq_conjugate_parts_eq_add_two_mul_sum_choose_two`); `Multiplicity.lean`
  (`TauCeti.sigmaPartitionEquivFinsupp`, `TauCeti.sigmaPartitionEquivFinsupp_apply`,
  `TauCeti.parts_sigmaPartitionEquivFinsupp_symm`); `BoundedGenFun.lean`
  (`Nat.Partition.boundedPartGenFun`, `Nat.Partition.boundedPartGenFun_mul_qPochhammer`,
  `Nat.Partition.boundedPartGenFun_eq_invOfUnit_qPochhammer`); `WeightedGenFun.lean`
  (`Nat.Partition.partCountGenFun`, `Nat.Partition.distinctPartGenFun`,
  `Nat.Partition.partCountGenFun_mul_formalQPochhammerTail`,
  `Nat.Partition.partCountGenFun_eq_invOfUnit_formalQPochhammerTail`,
  `Nat.Partition.distinctPartGenFun_eq_formalQPochhammerTail`); `RankGenFunDurfee.lean`
  (`Nat.Partition.rankGenFun_eq_durfee`).
- **Young diagrams** (`TauCeti/Combinatorics/Young/`): `Partitions.lean`
  (`YoungDiagram.rowLen_ofPartition`, `YoungDiagram.colLen_ofPartition`,
  `YoungDiagram.rowLen_zero_ofPartition`); `Durfee.lean` (`YoungDiagram.durfeeSize`,
  `YoungDiagram.durfeeDissection`, `YoungDiagram.durfeeDissection_fst`,
  `YoungDiagram.card_cells_eq_durfeeDissection`, `YoungDiagram.colLen_zero_eq_durfeeSize_add`);
  `Addable.lean` (`YoungDiagram.IsAddable`, `YoungDiagram.addables`, `YoungDiagram.mem_addables`,
  `YoungDiagram.addCell`, `YoungDiagram.card_addCell`, `YoungDiagram.isAddable_iff_rowLen`,
  `YoungDiagram.erase_addCell`); `Corner.lean` (`YoungDiagram.IsCorner`, `YoungDiagram.corners`,
  `YoungDiagram.erase`, `YoungDiagram.addCell_erase`, `YoungDiagram.cornersEquivPartition`);
  `OfRowLens.lean` (`YoungDiagram.ofRowLensFin`, `YoungDiagram.rowLen_ofRowLensFin`,
  `YoungDiagram.ofRowLensFin_rowLen`, `YoungDiagram.card_ofRowLensFin`); `Rect/Basic.lean`,
  `Rect/Partitions.lean` (`YoungDiagram.rect`, `YoungDiagram.le_rect_iff`,
  `YoungDiagram.transpose_rect`, `YoungDiagram.rectEquivFinset`,
  `YoungDiagram.rectComplementOrderIso`).
- **q-products and words**: `TauCeti.qPochhammer` (`TauCeti/Algebra/Ring/QPochhammer/Basic.lean`),
  `TauCeti.formalQPochhammerTail_one` (`TauCeti/RingTheory/QCalculus/FormalProduct.lean`),
  `Finset.inversions` (`TauCeti/Data/Finset/Inversions.lean`), `Nat.choose_succ_le_of_half_le`
  (`TauCeti/Data/Nat/Choose/Unimodal.lean`), `TauCeti.IsPeck` (`TauCeti/Order/Peck/Basic.lean`).

### From DifferentialPosets

Section 4.2 supplies `isDifferential_youngDiagram : IsDifferential YoungDiagram 1`: finite
principal down-sets, a rank function vanishing at `∅` and rising by one along covers, and
`{ν | μ ⋖ ν}.encard = {ν | ν ⋖ μ}.encard + 1`; its *Covers* step proves that the upper covers of
`μ` are the `addCell μ c`, `c` addable, and the lower covers the `erase μ c`, `c` a corner.

### From PartitionFunctionAsymptotics

Section 2.1 supplies the Durfee size `YoungDiagram.durfeeSize` with
`durfeeSize_eq_card_lt_rowLen` (Stanley's form) and `durfeeSize_transpose`.

### From PeckOrdersAndGaussianUnimodality

Section 4.1 supplies `L(m, n)`, the antitone maps `Fin m → Fin (n + 1)` with the pointwise order
and grade `Σ_r λ_r`; §4.2 identifies its rank numbers with the Gaussian coefficients and §4.5 proves
their symmetry and unimodality.

## Provenance

The following map from sections to the files of the Axiom formalization is a reading aid only;
Axiom's definitions are not prescriptive, and several differ from the conventions above
(partitions as weakly decreasing sequences indexed from 1, series over ℚ, double partitions as
pairs of multisets).

| Section | Axiom files (under `EnumerativeCombinatorics/Partition/`) |
|---|---|
| 1.1, 1.2 | `Basic.lean`, `Restricted.lean` |
| 2.1, 2.2 | `Basic.lean`, `Restricted.lean`, `Pentagonal.lean` |
| 2.3 | `DurfeeSquare.lean` |
| 3.1 | `Basic.lean`, `QBinomial.lean` |
| 4.1 | none |
| 5.1 | `UnimodalSequence.lean` |
| 5.2 | `DoublePartition.lean`, `GammaFiber.lean`, `UnimodalSequence.lean` |
| 5.3 | `DoublePartitionBijection.lean` |

## References

The locators into Andrews, Aigner, Macdonald and Stanley's *Differential posets* are
unconfirmed: they have not been compared with the text of those works.

- R. P. Stanley, *Enumerative Combinatorics, Volume 1*, second edition, Cambridge University
  Press, 2012: §1.7 (Proposition 1.7.3), §1.8 (Propositions 1.8.1, 1.8.3, 1.8.6, Corollary 1.8.2,
  (1.76), (1.91), Figure 1.18), §2.5 ((2.26)–(2.29), Propositions 2.5.1–2.5.2, Corollary 2.5.3),
  §3.21 (Example 3.21.2, Proposition 3.21.4). Page numbers are those of the author's version of
  15 July 2011 (https://math.mit.edu/~rstan/ec/), whose theorem and equation numbers agree with the
  printed edition.
- R. P. Stanley, *Enumerative Combinatorics, Volume 2*, second edition, Cambridge University
  Press, 2023: supplementary problems 1 (cover pairs of Young's lattice) and 2 (partitions with a
  fixed Durfee square) to Chapter 7.
- I. Pak, *Partition bijections, a survey*, Ramanujan J. 12 (2006), 5–75; section numbers as in
  the author's preprint of 18 September 2002 (https://www.math.ucla.edu/~pak/papers/psurvey.pdf):
  §§2.1.1, 2.2.1, 2.2.3, 2.2.5, 2.3.1, 2.3.4, 5.4.
- G. E. Andrews, *The Theory of Partitions*, Encyclopedia of Mathematics and its Applications 2,
  Addison-Wesley, 1976 (reprinted Cambridge University Press, 1998): Chapters 1–3.
- M. Aigner, *A Course in Enumeration*, Graduate Texts in Mathematics 238, Springer, 2007.
- I. G. Macdonald, *Symmetric Functions and Hall Polynomials*, second edition, Oxford University
  Press, 1995: Chapter I, §1.
- R. P. Stanley, *Differential posets*, J. Amer. Math. Soc. 1 (1988), 919–961.
- S. Fomin, *Duality of graded graphs*, J. Algebraic Combin. 3 (1994), 357–404.
- R. P. Stanley, *Log-concave and unimodal sequences in algebra, combinatorics, and geometry*,
  Ann. New York Acad. Sci. 576 (1989), 500–535. Used: the Introduction, p. 500.
- F. C. Auluck, *On some new types of partitions associated with generalized Ferrers graphs*,
  Proc. Cambridge Philos. Soc. 47 (1951), 679–686.
- E. M. Wright, *Stacks*, Quart. J. Math. Oxford Ser. (2) 19 (1968), 313–320.
- Axiom Math, *R. Stanley's Enumerative Combinatorics formalized in Lean 4*,
  https://github.com/AxiomMath/EnumerativeCombinatorics, commit 21382f1, Apache-2.0; blueprint at
  https://enumerativecombinatorics.axiommath.ai/blueprint.html. It formalizes EC1 (2012) and the
  1999 edition of EC2.
