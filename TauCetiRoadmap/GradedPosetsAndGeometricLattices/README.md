# Roadmap: Graded posets, geometric lattices and distributive lattices

**Summary.** This roadmap builds the structure theory of finite and locally finite partially
ordered sets that the enumerative uses of posets rest on: gradings and their rank functions,
rank-generating functions, the lattice of set partitions, the rank criteria for semimodular and
modular lattices, geometric lattices and their representation by matroids, the lattices of flats
of vector configurations, and finitary distributive lattices with their lattices of lower sets.

The headline theorems are these.

- *Ranks come from covers.* In a poset whose principal ideals are finite, a function to the
  natural numbers that vanishes on minimal elements and rises by one along every cover is a
  grading, and it is the height function, so gradings are unique; every maximal chain of an
  interval `[s, t]` then has `ρ(t) − ρ(s) + 1` elements. Products, ordinal sums, lower sets of a
  finite poset (rank = cardinality), subspaces of a finite-dimensional vector space (rank =
  dimension), set partitions (rank = `n − #blocks`) and flats of a matroid (rank = matroid rank)
  are graded in this sense.
- *The partition lattice.* The set partitions of a finite set form a geometric lattice,
  order-isomorphic to the lattice of equivalence relations, with rank-generating function
  `Σ_k S(n, n − k) x^k`. It is the lattice of flats of the complete graphic matroid, the
  vectors `e_i − e_j` over any field: a partition goes to the edges inside its blocks, finer
  partitions lie below coarser ones, and the rank of the flat is `n − #blocks`.
- *Modularity criteria and geometric lattices.* A finite lattice is upper semimodular exactly when
  it is graded with `ρ(s ∧ t) + ρ(s ∨ t) ≤ ρ(s) + ρ(t)`, and modular exactly when equality holds.
  A finite upper semimodular lattice is relatively complemented exactly when every element is a
  join of atoms. The finite geometric lattices are, up to isomorphism, the lattices of flats of
  finite simple matroids, among them the lattices of flats of finite vector configurations, and in
  a geometric lattice `(−1)^(ρ(t) − ρ(s)) μ(s, t) > 0` for all `s ≤ t`.
- *Distributive lattices.* If every principal ideal of a poset `P` is finite, the finite lower sets
  of `P` form a distributive lattice with finite principal ideals whose join-irreducibles are the
  principal ideals of `P`; conversely a distributive lattice with a least element and finite
  principal ideals is the lattice of finite lower sets of its join-irreducibles, which again have
  finite principal ideals. Young's lattice is the case `P = ℕ × ℕ`. For a finite poset `P`, the
  order-preserving maps to an `m`-element chain are the `m`-step multichains of its lattice of
  lower sets, the surjective ones its chains of length `m`, and the linear extensions its maximal
  chains.

The roadmap rests on Mathlib's gradings (`GradeMinOrder`), `Finpartition`, `Setoid`, lower sets,
sublattices and matroids, and on Tau Ceti's product gradings. It takes the chain counts from
EulerianPosetsAndCdIndex, the lattice of flats of a matroid from MatroidKazhdanLusztigPolynomials,
the coatom recurrence and Rota's sign theorem from MobiusFunctionsOfLattices, and the count of set
partitions by blocks from ExponentialFormulaAndLabelledStructures. It feeds
IncidenceAlgebrasAndBinomialPosets (gradings, partition, subspace and lower-set lattices for its
incidence-algebra computations) and ExponentialStructuresAndPartitionLattice (the partition lattice
and its intervals). TuttePolynomialAndArrangements does not depend on it: that roadmap proves what
it needs about intersection posets of arrangements directly from linear algebra.

Layer 1 builds gradings, the partition lattice, rank-generating functions, the gradings of subspace
lattices and lattices of lower sets, and products, sums, ordinal sums and duals. Layer 2 treats
finite lattices: finite semilattices, the rank criteria, relative complements, geometric lattices
and their matroids, linear and affine matroids, and the complete graphic matroid. Layer 3 treats
finitary distributive lattices and the chains of the lattice of lower sets of a finite poset.

## Conventions

- **Posets.** A poset is a type with Mathlib's `PartialOrder`. Intervals are `Set.Icc s t`
  (written `[s, t]`), covers are Mathlib's `CovBy` (`s ⋖ t`), chains are sets `C` with
  `IsChain (· ≤ ·) C`, and maximal chains satisfy `IsMaxChain (· ≤ ·) C`. Lower sets (order
  ideals) are Mathlib's `LowerSet P`, ordered by inclusion; for finite `P` this is `J(P)`. A
  *principal ideal* is `Set.Iic t`.
- **Gradings.** A grading is a `GradeMinOrder ℕ P` instance, `ρ = grade ℕ`: strictly monotone,
  `ρ(t) = ρ(s) + 1` when `s ⋖ t`, and `ρ(s) = 0` for minimal `s`. A finite nonempty poset is
  *graded of rank `n`* when it has a grading in which every maximal element has grade `n`; for a
  bounded poset this says `ρ(⊤) = n`. Mathlib's `GradeBoundedOrder ℕ` is not used: it asks maximal
  elements to have a maximal grade, and `ℕ` has none. For finite bounded posets this is the
  convention of EulerianPosetsAndCdIndex and of Layer 6 of MobiusFunctionsOfLattices. The length
  `ℓ(s, t)` of an interval is `Order.krullDim (Set.Icc s t)`. Where a grading is itself a target
  (partitions, subspaces), it is stated as the existence of a `GradeMinOrder ℕ` structure with a
  given grade function, and statements about such a poset hold for every grading; by §1.1 there is
  at most one grade function, so nothing depends on the choice.
- **Chain counts.** `c_k(s, t)` is the number of chains of length `k` from `s` to `t`, counted as
  finite sets, and `Z(s, t; m)` the number of `m`-step multichains, both exactly as in
  EulerianPosetsAndCdIndex §1.1 (`numChains`, `numMultichains`) for a finite poset. No second
  count of chains is introduced.
- **Set partitions.** A partition of a finite set `s : Finset α` is Mathlib's `Finpartition s`,
  ordered by refinement (`P ≤ Q` when every part of `P` lies in a part of `Q`), so `⊥` has singleton
  parts. A partition of a type `α` is a `Setoid α` with Mathlib's order, as in
  MobiusFunctionsOfLattices; §1.2 identifies the two. `#π` is the number of parts (blocks) of `π`.
  `Π_n` denotes the partitions of an `n`-element set.
- **Lattices.** *Semimodular* means Mathlib's `IsUpperModularLattice` (`a ⊓ b ⋖ a` implies
  `b ⋖ a ⊔ b`), as in MobiusFunctionsOfLattices; the weaker condition "if `a` and `b` both cover
  `a ⊓ b`, then `a ⊔ b` covers both" is Mathlib's `IsWeakUpperModularLattice`. *Atomic* in the sense
  "every element is a join of atoms" is Mathlib's `IsAtomistic`. A lattice is *relatively
  complemented* when for all `a ≤ x ≤ b` there is `y` with `a ≤ y ≤ b`, `x ⊓ y = a` and
  `x ⊔ y = b`; this is stated directly, not as a new predicate. A *geometric lattice* is a finite
  lattice `L` with a bottom element such that `IsAtomistic L` and `IsUpperModularLattice L` hold;
  statements take these as instance hypotheses, and no class `IsGeometricLattice` is introduced.
- **Matroids.** Matroids are Mathlib's `Matroid α`, with `Matroid.IsFlat`, `Matroid.closure` and
  `Matroid.eRk` (rank in `ℕ∞`). The *lattice of flats* of a finite matroid is the subtype
  `{F // M.IsFlat F}` ordered by inclusion, with the lattice structure and grading of
  MatroidKazhdanLusztigPolynomials §0.1. A matroid is *simple* when `∅` and every singleton of its
  ground set are flats (no loops, no parallel pairs).
- **Möbius functions.** `μ` is Mathlib's `IncidenceAlgebra.mu`, with values in `ℤ`. It enters this
  roadmap only through the sign theorem of §2.3.
- **Linear extensions.** A linear extension of a finite poset `P` with `n` elements is a bijection
  `w : Fin n → P` with `w(i) < w(j)` only if `i < j`, as in SymmetricFunctions §5.2;
  `e(P)` is their number.
- **Polynomials.** Rank-generating functions lie in `R[X]` for a commutative semiring `R`. Stirling
  numbers of the second kind are `Nat.stirlingSecond`, and Gaussian binomial coefficients
  `[n k]_q` are those of ArithmeticStatisticsPartIV §3.2.

## Layer 1: graded posets and rank-generating functions

### 1.1 Gradings, the rank function and maximal chains

Let `P` be a poset in which every principal ideal `Set.Iic t` is finite (Mathlib's
`LocallyFiniteOrderBot P`). This includes every finite poset and every locally finite poset with a
least element, for which Mathlib derives `LocallyFiniteOrderBot` from `LocallyFiniteOrder` and
`OrderBot`.

- **Construction from covers** (`exists_gradeMinOrder_of_covBy`). A function `ρ : P → ℕ` with
  `ρ(s) = 0` for minimal `s` and `ρ(t) = ρ(s) + 1` whenever `s ⋖ t` is the grade function of a
  `GradeMinOrder ℕ P` structure. Strict monotonicity is proved, not assumed: for `s < t` the
  finite interval `[s, t]` contains a cover sequence from `s` to `t`.
- **Uniqueness** (`grade_eq_height`, `grade_eq_grade`). For a grading,
  `(grade ℕ t : ℕ∞) = Order.height t` for every `t`. Hence two `GradeMinOrder ℕ P` structures have
  the same grade function.
- **Lengths of intervals** (`ncard_eq_of_isMaxChain_Icc`, `krullDim_Icc_eq`). For any
  `GradeOrder ℕ P`, with no finiteness hypothesis, and `s ≤ t`, every maximal chain of `[s, t]`
  (a maximal chain of the subtype `Set.Icc s t`) has exactly `ρ(t) − ρ(s) + 1` elements, and
  `Order.krullDim (Set.Icc s t) = ρ(t) − ρ(s)`: the rank difference is the length `ℓ(s, t)`. (A
  chain of `[s, t]` is finite, since the grade embeds it in `[ρ(s), ρ(t)]`, and consecutive elements
  of a maximal one are covers.)
- **Characterization** (`nonempty_gradeMinOrder_iff`, `isGradedOfRank_iff`). For finite `P`:
  `P` has a grading exactly when, for every `t`, all maximal chains of `Set.Iic t` have the same
  number of elements. For finite nonempty `P` and `n : ℕ`: every maximal chain of `P` has `n + 1`
  elements exactly when `P` has a grading in which every maximal element has grade `n`.
- **Saturated chains** (`isMaxChain_Icc_iff_covBy`). For a finite chain `C` with least element `s`
  and greatest element `t`, `C` is a maximal chain of `[s, t]` exactly when any two elements
  `x < y` of `C` with no element of `C` strictly between them satisfy `x ⋖ y`.
- **Maximal chains and `c_n`** (`isMaxChain_iff_chain_length`). For finite bounded `P` with a
  grading, a finite set is a maximal chain of `P` exactly when it is a chain with `ρ(⊤) + 1`
  elements containing `⊥` and `⊤`, that is a chain of length `ρ(⊤)` from `⊥` to `⊤` in the sense of
  EulerianPosetsAndCdIndex §1.1; so `c_n(⊥, ⊤)`, `n = ρ(⊤)`, is the number of maximal chains, and no
  separate count of maximal chains is defined.

*Source:* EC1 §3.1, p. 281 (graded posets, the rank function and `ρ(s, t) = ℓ(s, t)`); Ardila,
§4.1, p. 63 (graded posets and the rank function from covers); Birkhoff (the
Jordan–Dedekind chain condition); Axiom `EnumerativeCombinatorics/Poset/Graded.lean`,
`Poset/MaximalChain.lean`.

*Needs:* Mathlib `GradeMinOrder`, `Order.height`, `Order.krullDim`, `IsMaxChain`, `CovBy`,
`LTSeries.exists_relSeries_covBy`, `LocallyFiniteOrderBot`; Tau Ceti
`Finset.exists_mem_grade_eq_of_covBy`, `TauCeti.Order.IsCatenary`,
`TauCeti.Order.IsCatenary.krullDim_Icc_eq_length`; EulerianPosetsAndCdIndex §1.1.

**Checks.**

- `Fin 4` with Tau Ceti's `Fin.gradeMinOrder`: the grade, the value and the height agree.
- The five-element poset `0̂ < a < 1̂`, `0̂ < b < c < 1̂` has maximal chains with three and four
  elements and no grading: `a ⋖ 1̂` and `c ⋖ 1̂` would force `ρ(1̂) = 2` and `ρ(1̂) = 3`.
- The construction needs covers to raise `ρ` by exactly one: on `Fin 3` the function `i ↦ 2i` is
  strictly monotone and vanishes at `0` but is not a grade.
- The nonemptiness in the rank characterization is needed: in the empty poset the empty set is the
  one maximal chain, with `0` elements, while the grading condition holds for every `n`.
- `0̂ ⋖ 1̂` in the two-element chain and `Set.Icc 0̂ 1̂ = {0̂, 1̂}` (Mathlib `CovBy.Icc_eq`); in the
  three-element chain `0̂ < x < 1̂`, `Set.Icc 0̂ 1̂` has three elements and `0̂ ⋖ 1̂` fails.

### 1.2 The lattice of set partitions

Let `α` have decidable equality and `s : Finset α`.

- **The lattice** (`Finpartition.instLatticeFinset`, `Finpartition.instBoundedOrderFinset`).
  `Finpartition s` is a bounded lattice extending Mathlib's `SemilatticeInf (Finpartition s)`, with
  Mathlib's `⊥` (singletons) and `⊤` (one part, or none for `s = ∅`). The join is determined by the
  order: `P ⊔ Q` is the meet of the finitely many common upper bounds of `P` and `Q`, a set that
  contains `⊤`. Its description (`Finpartition.part_sup_eq_part_sup_iff`): two elements of `s` lie
  in one part of `P ⊔ Q` exactly when they are joined by a finite sequence in which consecutive
  elements share a part of `P` or a part of `Q`.
- **Equivalence relations** (`Finpartition.toSetoid`, `Finpartition.ofSetoidOn`,
  `Finpartition.exists_orderIso_setoid`, `Finpartition.card_parts_eq_natCard_quotient`). An order
  isomorphism `Finpartition s ≃o Setoid s` sending `P` to the relation "in the same part of `P`"
  (the kernel of `x ↦ P.part x`), with inverse the partition into classes (built from Mathlib's
  `Finpartition.ofSetSetoid`); for a finite type `α` and `s = univ` the inverse agrees with
  Mathlib's `Finpartition.ofSetoid`. The number of parts of `P` is `Nat.card` of the quotient by its
  relation. Being an order isomorphism, it preserves `⊓`, `⊔`, `⊥`, `⊤` and covers, and Möbius
  values transfer along it by Tau Ceti's `OrderIso.mu_map`. Neither library has an instance
  `LocallyFiniteOrder (Finpartition s)`; a statement about `IncidenceAlgebra.mu` on `Finpartition s`
  takes one as an argument.
- **Covers** (`Finpartition.covBy_iff`). For `P Q : Finpartition s`, `P ⋖ Q` exactly when `Q` is
  obtained from `P` by merging two distinct parts `B ≠ C` into `B ∪ C`. The same holds in
  `Setoid α` for classes.
- **Grading** (`Finpartition.exists_gradeMinOrder`, `Setoid.exists_gradeMinOrder`). There is a
  grading of `Finpartition s` with `ρ(P) = #s − #P.parts`, and for a finite type `α` a grading of
  `Setoid α` with `ρ(r) = Nat.card α − Nat.card (Quotient r)`; the isomorphism above matches them.
  For nonempty `s` with `n` elements, `Π_n` is graded of rank `n − 1`.
- **Intervals** (`Finpartition.exists_orderIso_Ici`, `Finpartition.exists_orderIso_Iic`). For
  `P : Finpartition s`, `Set.Ici P ≃o Finpartition (Finset.univ : Finset P.parts)` (merge parts of
  `P`), sending `P` to `⊥` and `⊤` to `⊤`, and
  `Set.Iic P ≃o ((B : P.parts) → Finpartition (B : Finset α))` (restrict to each part), sending `P`
  to the family of `⊤`s. The decomposition of a general interval `[σ, π]` as a product of
  partition lattices is ExponentialStructuresAndPartitionLattice's.

For an element `a` of a distributive lattice the same refinement order on `Finpartition a` is also
a lattice, its join merging parts; this roadmap specifies the finite-set case, which is what its
consumers use.

*Source:* EC1 Example 3.1.1(d), p. 278, and Example 3.10.4, p. 318; Ardila, §4.1, Example 4.1.1(5),
p. 62; Kung–Rota–Yan (the partition lattice);
Axiom `EnumerativeCombinatorics/Poset/Basic.lean`, `Poset/RankExamples.lean`,
`Poset/Lattice/Basic.lean`.

*Needs:* Mathlib `Finpartition`, `Finpartition.ofSetoid`, `Finpartition.ofSetSetoid`,
`Finpartition.part`, `Finpartition.bind`, `Finpartition.restrict`, `Finset.inf`, `Setoid.ker`,
`Setoid.completeLattice`, `Setoid.classes`, `Setoid.correspondence`; §1.1.

**Checks.**

- `s = {1, 2, 3}`: five partitions, `⊥` of grade `0`, three of grade `1`, `⊤` of grade `2`;
  `(12|3) ⊔ (13|2) = ⊤` and `(12|3) ⊓ (13|2) = ⊥`.
- The join is not the union of the relations: in `Setoid {1, 2, 3}` the union of the relations of
  `12|3` and `23|1` relates `1, 2` and `2, 3` but not `1, 3`; their join is `⊤`.
- The number of blocks is antitone, not a grade: `⊥` has `#s` blocks.
- `Π_4` has `15` elements with `1, 6, 7, 1` of grades `0, 1, 2, 3`.
- For empty `s` there is one partition, with no parts, `⊥ = ⊤` and grade `0`.

### 1.3 Rank-generating functions

For a finite poset `P` with `[GradeOrder ℕ P]` and a commutative semiring `R`, define
`rankGenFun R P = Σ_(t : P) X^(grade ℕ t)` in `R[X]`; its coefficient of `X^k` is the number of
elements of grade `k` (the Whitney number of the second kind `W_k` when the grading is a
`GradeMinOrder`).

- **Products** (`rankGenFun_prod`). `rankGenFun R (P × Q) = rankGenFun R P · rankGenFun R Q` for Tau
  Ceti's `Prod.gradeOrder`, and the product over a finite index for `Pi.gradeOrder`.
- **Invariance** (`rankGenFun_congr`). For `GradeMinOrder ℕ` structures, an order isomorphism
  `P ≃o Q` gives `rankGenFun R P = rankGenFun R Q` (by the uniqueness of §1.1).
- **Values** (`rankGenFun_fin`, `rankGenFun_finset`, `rankGenFun_finpartition`). For `Fin n`:
  `1 + X + ⋯ + X^(n−1)`. For `Finset α` with `#α = n` and Mathlib's `Finset.instGradeMinOrder_nat`:
  `(1 + X)^n`. For `Finpartition s` with `#s = n`, and for `Setoid α` with `#α = n`, with any
  grading: `Σ_(k ≤ n) S(n, n − k) X^k` for every `n` (the term `k = n` is `S(n, 0)`, which is `0`
  for `n ≥ 1` and makes the value `1` for `n = 0`), from the count of partitions by number of
  blocks of ExponentialFormulaAndLabelledStructures §2.1.

*Source:* EC1 §3.1, p. 281 (definition), §3.2, p. 284, (3.3), and Example 3.10.4, p. 318, (3.35);
Ardila, §4.1, p. 63 (definition and products); Axiom `EnumerativeCombinatorics/Poset/RankExamples.lean`.

*Needs:* §§1.1–1.2; Tau Ceti `Prod.gradeOrder`, `Pi.gradeOrder`, `Fin.gradeMinOrder`; Mathlib
`Finset.instGradeMinOrder_nat`, `Nat.stirlingSecond`, `Polynomial.X`;
ExponentialFormulaAndLabelledStructures §2.1.

**Checks.**

- `Π_4`: `1 + 6X + 7X² + X³`, with `S(4, 3) = 6`, `S(4, 2) = 7`. `Π_0`: `1`, the `k = 0` term
  `S(0, 0)`; stopping the sum at `k = n − 1` would give `0`.
- `Fin 2 × Fin 3`: `(1 + X)(1 + X + X²) = 1 + 2X + 2X² + X³`.
- A `GradeOrder ℕ` that is not a `GradeMinOrder` can shift: grading `Fin 2` by `i ↦ i + 1` gives
  `X + X²`, so invariance is stated for `GradeMinOrder` structures only.

### 1.4 Subspace lattices and lattices of lower sets

- **Subspaces** (`Submodule.exists_gradeMinOrder_finrank`). For a division ring `K` and a
  finite-dimensional `K`-vector space `V`, `Submodule K V` has a grading with grade
  `Module.finrank K`, of rank `finrank K V`. For a finite field `F` with `q` elements and any
  grading, `rankGenFun R (Submodule F (Fin n → F)) = Σ_(k ≤ n) [n k]_q X^k`
  (`rankGenFun_submodule`), from the count of `k`-dimensional subspaces of
  ArithmeticStatisticsPartIV §3.2, which Tau Ceti proves as
  `TauCeti.card_submodule_finrank_eq_gaussianBinomial`; its `TauCeti.gaussianBinomial` is `[n k]_q`.
- **Lower sets** (`LowerSet.covBy_iff'`, `LowerSet.grade_eq_ncard`). For a finite poset `P`,
  `I ⋖ J` in `LowerSet P` exactly when `J = I ∪ {p}` for a minimal element `p` of the complement
  `P \ I`. Consequently, by §1.1, `ρ(I) = #I` (as `Set.ncard`) is the grade function of every
  grading of `LowerSet P`, which is graded of rank `#P`, and `rankGenFun R (LowerSet P) = Σ_I X^(#I)`.
  The cardinality grading itself is the instance `instGradeMinOrderLowerSet` of
  MobiusFunctionsOfLattices §6.3; this section does not define a second one.

*Source:* EC1 §3.3, p. 287 (subspaces, rank the dimension) and §3.4, p. 291 (covers of `J(P)` and
Prop. 3.4.5); Ardila, §4.1, Example 4.1.1(8)–(9), pp. 62–63, and §4.2, Theorem 4.2.3, p. 64;
Axiom `EnumerativeCombinatorics/Poset/Lattice/Distributive.lean`.

*Needs:* §§1.1, 1.3; Mathlib `Submodule.finrank_lt_finrank_of_lt`,
`Submodule.finrank_sup_add_finrank_inf_eq`, `LowerSet`, `Set.ncard`; Tau Ceti
`TauCeti.gaussianBinomial`, `TauCeti.card_submodule_finrank_eq_gaussianBinomial`;
ArithmeticStatisticsPartIV §3.2.

**Checks.**

- `Submodule (ZMod 2) (Fin 2 → ZMod 2)`: `1 + 3X + X²`.
- `P = {1, 2, 3, 4}` with `1 < 3`, `2 < 3`, `2 < 4`: the eight lower sets give
  `1 + 2X + 2X² + 2X³ + X⁴`.
- For the two-element antichain `{a, b}`, `∅ < {a, b}` in `LowerSet` is not a cover; for the chain
  `a < b`, `{b}` is not a lower set, so the only cover of `∅` is `{a}`.

### 1.5 Sums, ordinal sums, products and duals

- **Products** (`Prod.gradeMinOrder`). For `GradeMinOrder ℕ` structures on `P` and `Q`, the
  coordinate-sum grading of Tau Ceti's `Prod.gradeOrder` is a `GradeMinOrder`; if `P` and `Q` are
  finite and graded of ranks `m` and `n`, then `P × Q` is graded of rank `m + n`.
- **Disjoint sums.** `P ⊕ Q` (Mathlib's `Sum` order, no relations between the summands) is graded
  by the gradings of the summands, and its rank-generating function is
  `rankGenFun R P + rankGenFun R Q`.
- **Ordinal sums** (`Sum.Lex.exists_gradeMinOrder`). If `P` is finite and nonempty and every
  maximal element of `P` has grade `m`, then `P ⊕ₗ Q` (`Sum.Lex`) has a grading with
  `ρ(inl p) = ρ(p)` and `ρ(inr q) = m + 1 + ρ(q)`, and its rank-generating function is
  `rankGenFun R P + X^(m+1) rankGenFun R Q`.
- **Duals.** If `P` is finite and bounded and graded of rank `n`, then `Pᵒᵈ` is graded by
  `n − ρ`.
- **Isomorphisms.** `P × (Q ⊕ R) ≃o P × Q ⊕ P × R` (from `Equiv.sumProdDistrib`), and
  `(Q ⊕ R →o S) ≃o (Q →o S) × (R →o S)` for the pointwise orders on order-preserving maps.
  Mathlib's `OrderIso.sumComm`, `OrderIso.sumAssoc`, `OrderIso.prodComm`, `OrderIso.prodAssoc` and
  `OrderHom.curry` give the other identities of this calculus.

*Source:* EC1 §3.2, pp. 283–284; Ardila, §4.1, p. 63 (direct sums and products); Axiom
`EnumerativeCombinatorics/Poset/Basic.lean`.

*Needs:* §§1.1, 1.3; Tau Ceti `Prod.gradeOrder`; Mathlib `Sum.Lex`, `Equiv.sumProdDistrib`,
`OrderHom`, `OrderDual`.

**Checks.**

- `Fin 2 ⊕ₗ Fin 2 ≃o Fin 4`: `1 + X + X² + X³` both ways; `Fin 2 ⊕ Fin 2`: `2 + 2X`.
- The ordinal-sum grading needs the maximal elements of `P` at one grade: for `P` the disjoint sum
  of a point `a` and a chain `b < c`, the top of `P ⊕ₗ Fin 1` covers both `a` and `c`, which have
  grades `0` and `1`, so it has no grading.
- It also needs `P` to be nonempty: for `P = ∅` and `Q` a point, the hypothesis on maximal elements
  holds for every `m`, but the point is minimal in `P ⊕ₗ Q` and has grade `0`, not `m + 1`.

## Layer 2: finite lattices

### 2.1 Semilattices and the rank criteria

- **Finite semilattices** (`latticeOfSemilatticeInfOrderTop`). A finite meet-semilattice with a top
  element is a lattice, with `a ⊔ b` the meet of the common upper bounds of `a` and `b`; dually a
  finite join-semilattice with a bottom element is a lattice. These are constructions (`def`s), the
  join being determined by the order. Finite nonempty lattices are bounded (Mathlib
  `Fintype.toBoundedOrder`).
- **Grading of semimodular lattices** (`nonempty_gradeMinOrder_of_isUpperModularLattice`). A
  finite upper semimodular lattice has a grading; by §1.1 it is unique, with grade the height.
- **Rank criteria** (`isUpperModularLattice_iff_grade`, `isLowerModularLattice_iff_grade`,
  `isModularLattice_iff_grade`). For a finite lattice `L` with a grading `ρ`:
  `IsUpperModularLattice L` holds exactly when `ρ(a ⊓ b) + ρ(a ⊔ b) ≤ ρ(a) + ρ(b)` for all `a, b`;
  `IsLowerModularLattice L` exactly when `≥` holds; `IsModularLattice L` exactly when equality
  holds. In particular `Submodule K V` for finite-dimensional `V` satisfies the modular equality for
  `finrank`, matching Mathlib's modular-lattice instance.

That a finite lattice satisfying the weak condition `IsWeakUpperModularLattice` is upper semimodular
is MobiusFunctionsOfLattices §2.1.

*Source:* EC1 Props. 3.3.1–3.3.2, p. 286, and (3.6), p. 287; Ardila, §4.2, p. 66 (the two forms of
semimodularity); Aigner and Birkhoff (semimodular and modular lattices); Axiom
`EnumerativeCombinatorics/Poset/Lattice/Basic.lean`.

*Needs:* §1.1; Mathlib `Finset.inf`, `IsUpperModularLattice`, `IsLowerModularLattice`,
`IsModularLattice`, `IsWeakUpperModularLattice`, `Fintype.toBoundedOrder`,
`Submodule.finrank_sup_add_finrank_inf_eq`.

**Checks.**

- The pentagon `0̂ < a < b < 1̂`, `0̂ < c < 1̂` has no grading, and is not upper semimodular:
  `a ⊓ c = 0̂ ⋖ c` but `a ⋖ a ⊔ c = 1̂` fails.
- The diamond `M₃` is graded of rank `2` with equality everywhere, and modular.
- `Π_4` with `σ = 12|34`, `τ = 13|24`: `σ ⊓ τ = ⊥`, `σ ⊔ τ = ⊤`, and `0 + 3 < 2 + 2`; so `Π_4` is
  upper semimodular but not modular.

### 2.2 Relative complements and atoms

Let `L` be a finite upper semimodular lattice with a bottom element. Then `L` is relatively
complemented exactly when `IsAtomistic L` holds (`relativelyComplemented_iff_isAtomistic`). In
particular every geometric lattice is relatively complemented.

*Source:* EC1 Prop. 3.3.3, p. 288; Birkhoff and Aigner (geometric lattices are relatively
complemented); Axiom
`EnumerativeCombinatorics/Poset/Lattice/Basic.lean`.

*Needs:* §2.1; Mathlib `IsAtomistic`, `IsAtom`.

**Checks.**

- The three-element chain is upper semimodular, not atomistic, and `x` has no complement in
  `[0̂, 1̂]`.
- `Finset α` for finite `α`: atomistic and relatively complemented (complement of `X` within
  `[A, B]` is `A ∪ (B \ X)`).

### 2.3 Geometric lattices

- **Intervals** (`isAtomistic_Icc`, `isUpperModularLattice_Icc`). For `a ≤ b` in a geometric
  lattice, `Set.Icc a b` with Mathlib's `Set.Icc.lattice` is geometric.
- **Flats of a matroid** (`isLUB_rankOne_flats`, `eRk_eq_height`). The lattice of flats of a
  finite matroid of MatroidKazhdanLusztigPolynomials §0.1 is atomistic, its atoms being the flats of
  rank one (the closures of nonloops); with its upper semimodularity there, it is geometric. The
  rank of a flat is its height in the lattice of flats (§1.1, the closure of `∅` having rank `0` and
  covers of flats raising rank by one).
- **Geometric lattices are lattices of flats** (`exists_simple_matroid_orderIso`). For a geometric
  lattice `L` with set of atoms `A`, there is a simple matroid on `A` whose independent sets are the
  `I ⊆ A` with `ρ(⨆ I) = #I`, and `x ↦ {a ∈ A | a ≤ x}` is an order isomorphism from `L` onto its
  lattice of flats, with inverse `F ↦ ⨆ F`, under which matroid rank is the height. So the finite
  geometric lattices are, up to isomorphism, the lattices of flats of finite simple matroids.
- **Standard examples** (`Finpartition.isAtomistic`, `Finpartition.isUpperModularLattice`). The
  lattices `Finset α` for finite `α`, `Submodule K V` for a finite division ring `K` and
  finite-dimensional `V` (Mathlib's atomistic instance with modularity), `Finpartition s`, and
  `Setoid α` for finite `α` are geometric; the atoms of `Π_n` are the partitions with one
  two-element part.
- **Rota's theorem for geometric lattices** (`mu_sign_pos`). In a geometric lattice,
  `(−1)^(ρ(t) − ρ(s)) μ(s, t) > 0` for all `s ≤ t`. Route: induction with the coatom recurrence of
  MobiusFunctionsOfLattices §2.2 in `[s, t]`; for `s < t` and an atom `a` of `[s, t]`, some coatom
  of `[s, t]` misses `a`: a relative complement `y` of `a` in `[s, t]` (§2.2, the interval being
  geometric) lies below a coatom `x`, and `a ≤ x` would give `t = a ⊔ y ≤ x`. Every term
  `−μ(s, x)` then has the sign given by MobiusFunctionsOfLattices §2.3 and is nonzero by
  induction, `[s, x]` being geometric.

*Source:* EC1 Prop. 3.3.3 and the Note after it, p. 288, and Exercise 3.100(b), p. 428 (the strict
sign; the route is that of its parts (a)–(b)); Ardila, §4.2, p. 66, and §7.2, p. 113 (geometric
lattices and simple matroids); Kung–Rota–Yan; Rota (1964), §7, Thm. 4 (the sign theorem); Axiom
`EnumerativeCombinatorics/Poset/Lattice/Flats.lean`.

*Needs:* §§1.1, 1.2, 2.1, 2.2; MatroidKazhdanLusztigPolynomials §0.1; MobiusFunctionsOfLattices
§§2.2, 2.3; Mathlib `IsAtomistic`, `IndepMatroid.ofFinite`, `Matroid.IsFlat`, `Matroid.closure`,
`Matroid.eRk`, `Set.Icc.lattice`.

**Checks.**

- The flats of `U_(2,3)`: `∅`, three points, `E`; `μ(∅, E) = 2 > 0`.
- Atomistic alone is not enough: the lattice `0̂ < a, b, c`, `a, b < d`, `d, c < 1̂` is atomistic
  (`d = a ⊔ b`, `1̂ = a ⊔ c`) but `a ⊓ c = 0̂ ⋖ c` while `a ⋖ 1̂` fails, and it has no grading.
- Semimodular alone is not enough: the three-element chain has `μ(0̂, 1̂) = 0`.
- `Π_3`: `(−1)^2 μ(⊥, ⊤) = 2`; `Submodule (ZMod 2) (Fin 2 → ZMod 2)`: `(−1)^2 μ(0, V) = 2`.
- The atom matroid of `Π_3` is `U_(2,3)` on its three atoms.

### 2.4 Linear and affine matroids; the lattice of a vector configuration

Let `K` be a division ring, `V` a `K`-vector space and `v : ι → V` a family on a finite type `ι`.

- **The linear matroid** (`IsLinearMatroid`, `exists_isLinearMatroid`, `IsLinearMatroid.eRk_eq`).
  `M` is the linear matroid of `v` when its ground set is `univ` and its independent sets are the
  `I` with `LinearIndependent K (fun i : I ↦ v i)`; every finite family has one, unique since a
  matroid is determined by its ground set and independent sets. Its rank of `A` is
  `Module.finrank K (Submodule.span K (v '' A))`; its loops are the `i` with `v i = 0`.
- **Flats** (`IsLinearMatroid.isFlat_iff`). `F` is a flat exactly when `F = v ⁻¹' W` for some
  subspace `W`, equivalently `F = v ⁻¹' span (v '' F)`; the lattice of flats is order-isomorphic to
  the subspaces spanned by subfamilies of `v`, rank going to dimension.
- **The affine matroid** (`IsLinearMatroid.isFlat_affine_iff`). The linear matroid of
  `i ↦ (v i, 1)` in `V × K`; its flats are the `v ⁻¹' W` for affine subspaces
  `W : AffineSubspace K V`, including `⊥`.
- **The lattice `L(S)`.** For a finite set `S` of vectors (or of points of an affine space), the
  sets `S ∩ W` for linear (or affine) subspaces `W`, ordered by inclusion, form a geometric lattice:
  the lattice of flats of the linear (or affine) matroid of the inclusion of `S`, by §2.3.

*Source:* EC1 p. 288 (the lattice `L(S)` and Figure 3.7); Ardila, §4.2, p. 66 (the lattice of flats
of a vector configuration, Figure 4.3) and §7.3, item 1a, p. 113 (linear matroids); Axiom
`EnumerativeCombinatorics/Poset/Lattice/Flats.lean`.

*Needs:* §2.3; MatroidKazhdanLusztigPolynomials §0.1; Mathlib `IndepMatroid.ofFinite`,
`LinearIndependent`, `Submodule.span`, `AffineSubspace`, `Module.finrank`.

**Checks.**

- `(1, 0), (0, 1), (1, 1)` in `K²` (also over `ZMod 2`): the matroid is `U_(2,3)`, five flats.
- `a, b, c` collinear and `d` off the line in an affine plane: the affine flats are `∅`, `a`, `b`,
  `c`, `d`, `ad`, `bd`, `cd`, `abc`, `abcd`, ten in all, a modular lattice.
- `(1, 0), (2, 0)` are parallel: `{1}` is not a flat, since the line through `(1, 0)` contains
  `(2, 0)`.

### 2.5 The complete graphic matroid and set partitions

Let `K` be a field and `α` a finite linearly ordered type with `n` elements. The *complete graphic
matroid* on `α` is the linear matroid (§2.4) of the family `completeGraphVector K α`, indexed by
the pairs `i < j`, sending `(i, j)` to `e_i − e_j` in `α → K`; its independent sets are the edge
sets of forests of the complete graph on `α`.

- **Flats are set partitions** (`exists_orderIso_finpartition_flats`). There is an order
  isomorphism `Finpartition (univ : Finset α) ≃o {F // M.IsFlat F}` sending `π` to the set of
  pairs `(i, j)` lying in one block of `π`, with inverse sending a flat `F` to the partition into
  connected components of the graph with edge set `F`; finer partitions lie below coarser ones, and
  the rank of the flat of `π` is `n − #π`. With §1.2 this makes the partition lattice graded by the
  matroid rank, and with §2.3 it gives a second proof that `Π_n` is geometric.
- The isomorphism and the rank do not depend on `K`.

The cycle matroid of the complete graph in TuttePolynomialAndArrangements §4.1 has the same
independent sets, with the edge `{i, j}` in place of the pair `i < j`;
MatroidKazhdanLusztigPolynomials §3.3 states the partition comparison on that ground set. The two
comparisons are proved independently: the one here uses only the vectors `e_i − e_j`, and no
identification of the two ground sets is a target of this section.

*Source:* Ardila, §7.3, item 2, p. 113 (graphic matroids), and §7.8, p. 130 (the matroid of `K_n`
is that of the vector configuration `A_(n−1)`); Kung–Rota–Yan; EC1 Example 3.10.4, p. 318 (the
partition lattice as a geometric lattice); Axiom `EnumerativeCombinatorics/Poset/Lattice/Flats.lean`.

*Needs:* §§1.2, 2.4; Mathlib `Pi.single`, `Matroid.IsFlat`, `Matroid.eRk`, `Finpartition.part`.

**Checks.**

- `n = 3`: five flats, `∅`, the three single edges and the whole edge set, matching the five
  partitions of `{1, 2, 3}`; over `ℚ` and over `ZMod 2` alike.
- `n = 4`: fifteen flats with ranks `0, 1, 2, 3` taken `1, 6, 7, 1` times, the rank of the flat of
  `π` being `4 − #π`; the flat of `12|34` is `{12, 34}`, of rank `2`.
- The edges `{12, 23}` do not form a flat: their closure contains `13`, because
  `e_1 − e_3 = (e_1 − e_2) + (e_2 − e_3)`.

## Layer 3: distributive lattices

### 3.1 Finitary distributive lattices and Young's lattice

The finiteness hypotheses are stated on principal ideals, as `(Set.Iic x).Finite`.

- **`J_f(P)`** (`finiteLowerSets P`, `finiteLowerSets.finite_Iic`). The sublattice of
  `LowerSet P` of finite lower sets, a distributive lattice with least element `∅`. For every poset
  `P` its principal ideals are finite (a finite lower set has finitely many lower subsets), and it
  is graded by cardinality.
- **From posets** (`exists_orderIso_supIrred_finiteLowerSets`). If every principal ideal of `P`
  is finite, then `p ↦ Iic p` is an order isomorphism from `P` onto the join-irreducible elements
  of `finiteLowerSets P`.
- **From lattices** (`exists_orderIso_finiteLowerSets`). If `L` is a distributive lattice with a
  bottom element in which every principal ideal is finite, then every principal ideal of the poset
  `{a : L // SupIrred a}` is finite, and `x ↦ {a | a ≤ x}` is an order isomorphism
  `L ≃o finiteLowerSets {a : L // SupIrred a}`. For finite `L` this is Mathlib's
  `OrderIso.lowerSetSupIrred`, every lower set being finite.
- **Young's lattice** (`exists_orderIso_youngDiagram`). `YoungDiagram ≃o finiteLowerSets
  (ℕ × ℕ)`, a diagram going to its set of cells; graded by the number of cells, with
  `#{μ | μ.card = n} = #(Nat.Partition n)` (Mathlib `YoungDiagram.equivPartition`), and its
  rank-generating series `Σ_n #{μ | μ.card = n} X^n` is `Nat.Partition.genFun (fun _ _ ↦ 1)`, whose
  product form `∏_(i ≥ 1) (1 + X^i + X^(2i) + ⋯)` is Mathlib's `Nat.Partition.hasProd_genFun`.

*Source:* EC1 §3.4, Theorem 3.4.1 (finite case), p. 290, Prop. 3.4.3 and Example 3.4.4, p. 291;
Ardila, §4.2, Theorem 4.2.3, p. 64 (finite case) and §4.1, Example 4.1.1(4), p. 62 (Young's
lattice); Birkhoff (the representation of distributive lattices); Axiom
`EnumerativeCombinatorics/Poset/Lattice/Distributive.lean`.

*Needs:* §§1.1, 1.4; Mathlib `LowerSet`, `Sublattice`, `SupIrred`, `OrderIso.lowerSetSupIrred`,
`YoungDiagram`, `YoungDiagram.equivPartition`, `Nat.Partition.genFun`,
`Nat.Partition.hasProd_genFun`.

**Checks.**

- `finiteLowerSets ℕ ≃o ℕ` (initial segments); `LowerSet ℕ` also contains `ℕ`, which is infinite.
- For an infinite antichain `P`, `finiteLowerSets P` has finite principal ideals but infinitely many
  elements of rank one (and of every positive rank).
- The finiteness hypothesis on `P` is needed: in `WithTop ℕ` the principal ideal of `⊤` is infinite,
  `finiteLowerSets (WithTop ℕ) ≃o ℕ`, and its join-irreducibles form a poset isomorphic to `ℕ`,
  which has no top element, so it is not `WithTop ℕ`.
- The finiteness hypothesis on `L` is needed: `L = WithTop ℕ` is distributive with a bottom element,
  its join-irreducibles are the positive integers and `⊤`, and the finite lower sets of that poset
  form a lattice isomorphic to `ℕ`, not to `L`.
- Young's lattice has `1, 1, 2, 3, 5, 7` elements of ranks `0, …, 5`.

### 3.2 Order-preserving maps and chains of J(P)

Let `P` be finite with `n` elements and `m ≥ 1`.

- **Order-preserving maps** (`natCard_orderHom_fin`, `natCard_orderHom_fin_eq_card_lowerSet`). The
  number of `f : P →o Fin m` equals `Z(⊥, ⊤; m)` in `LowerSet P` (the `m`-step multichains
  `∅ = I₀ ≤ ⋯ ≤ I_m = P`, `I_j = f⁻¹{< j}`) and equals the number of lower sets of
  `P × Fin (m − 1)`.
- **Surjective maps** (`natCard_surjective_orderHom_fin`). The surjective ones are counted by
  `c_m(⊥, ⊤)` in `LowerSet P`.
- **Linear extensions** (`natCard_linearExtension`). `e(P) = c_n(⊥, ⊤)` in `LowerSet P`, the number
  of its maximal chains by §1.1.
- **Examples** (`natCard_linearExtension_fin_sum`, `natCard_linearExtension_fin_two_prod`).
  `e(P ⊕ Q) = (#P + #Q choose #P) e(P) e(Q)` for the disjoint sum, so
  `e(Fin a ⊕ Fin b) = (a + b choose a)`; `e(Fin 2 × Fin k) = catalan k`.

*Source:* EC1 §3.5, Props. 3.5.1–3.5.2, p. 295, and Examples 3.5.4–3.5.5, pp. 296–297; Ardila,
§4.3, Props. 4.3.2–4.3.3, pp. 67–68; Axiom `EnumerativeCombinatorics/Poset/LinearExtension.lean`.

*Needs:* §§1.1, 1.4; EulerianPosetsAndCdIndex §1.1; Mathlib `OrderHom`, `catalan`, `Nat.choose`.

**Checks.**

- The two-element antichain, `m = 2`: four maps, four two-step multichains in `B_2`; two surjective,
  `c_2(∅, {a, b}) = 2`.
- `e` of an antichain of three is `6`; `e(Fin 2 × Fin 3) = 5`; `e(Fin 2 ⊕ Fin 3) = 10`.
- "Order-preserving" is weak: for the chain `a < b` and `m = 2` there are three maps, only one of
  them strictly increasing.

## Downstream consumers

IncidenceAlgebrasAndBinomialPosets uses the gradings of §§1.1–1.5, the partition lattice of §1.2
and the subspace and lower-set lattices of §1.4 for its computations of Möbius functions, chain
counts and characteristic polynomials. ExponentialStructuresAndPartitionLattice uses the gradings of
§1.1 and the partition lattice of §1.2. LabelledPosetsAndRankSelection uses §§1.1 and 1.4 for rank
selection.

## Scope and ownership

Owned here: gradings, their construction from covers and their uniqueness, maximal chains, the
lattice of set partitions with its isomorphism to equivalence relations, its covers, grading and
intervals, rank-generating functions, the gradings of subspace lattices and the covers of lower-set
lattices, products, sums, ordinal sums and duals (Layer 1); finite semilattices, the rank criteria
for upper and lower semimodularity and modularity, relative complements, geometric lattices and
their intervals, the atomisticity and ranks of lattices of flats, the representation of geometric
lattices by simple matroids, Rota's strict sign theorem for geometric lattices, linear and affine
matroids with the lattice of a vector configuration, and the complete graphic matroid with its
flats as set partitions (Layer 2); finitary distributive lattices with their representation by
join-irreducibles, Young's lattice as `J_f(ℕ × ℕ)`, and the counts of order-preserving maps and
linear extensions by chains of `J(P)` (Layer 3).

Already in the libraries and not targets: Mathlib's posets, covers, chains, `GradeMinOrder`,
`Order.height`, lattices and their duals, modular and semimodular lattice classes, atoms, sublattices,
finite distributive lattices with Birkhoff's representation (`OrderIso.lowerSetSupIrred`), matroids
with flats, closure and rank; Tau Ceti's product gradings and the bijection between upper sets and
antichains (`TauCeti.upperSetEquivAntichains`).

Left to named roadmaps: the incidence algebra beyond Mathlib (units, powers of `ζ − 1` and chain
counts, Möbius functions of chains, boolean algebras and partition lattices on `Finpartition`,
order complexes, the Möbius algebra, crosscuts, characteristic polynomials of graded posets) and
binomial posets (IncidenceAlgebrasAndBinomialPosets); the zeta polynomial, chain and multichain
counts and Eulerian posets (EulerianPosetsAndCdIndex); invariance of `μ` under isomorphisms of
intervals, finite products, the weak semimodularity criterion, the coatom recurrence, Rota's sign
theorem for semimodular lattices, `μ` of subspace, partition and distributive lattices, R-labelings
and the cardinality grading of `LowerSet` (MobiusFunctionsOfLattices); the lattice of flats of a
matroid with its grading, semimodularity, interval minors and simplification, and the partition
comparison for the cycle matroid of the complete graph (MatroidKazhdanLusztigPolynomials §§0.1,
3.3); cycle matroids of graphs, arrangements and their intersection posets
(TuttePolynomialAndArrangements); Stirling numbers as counts of set partitions
(ExponentialFormulaAndLabelledStructures §2.1); Gaussian coefficients (ArithmeticStatisticsPartIV
§3.2); P-partitions and their decomposition by linear extensions (SymmetricFunctions
§5.2); the generating functions of P-partitions, rank selection and flag counts
(LabelledPosetsAndRankSelection); intervals of the partition lattice as products and
exponential structures (ExponentialStructuresAndPartitionLattice); differential posets
(DifferentialPosets).

Outside this roadmap: the topology of posets (regular cell complexes, Cohen–Macaulay posets,
shellability and EL-labelings).

## Exact supplier contracts

### From Mathlib

- `GradeOrder`, `GradeMinOrder`, `grade` (`Mathlib/Order/Grade.lean`); `Order.height`,
  `Order.krullDim` (`Mathlib/Order/KrullDimension.lean`); `CovBy`, `CovBy.Icc_eq`
  (`Mathlib/Order/Cover.lean`); `IsChain`, `IsMaxChain`; `LTSeries.exists_relSeries_covBy`
  (`Mathlib/Order/RelSeries.lean`); `LocallyFiniteOrderBot`: §1.1.
- `Finpartition`, `Finpartition.ofSetoid`, `Finpartition.ofSetSetoid`, `Finpartition.part`,
  `Finpartition.bind`, `Finpartition.restrict` (`Mathlib/Order/Partition/Finpartition.lean`);
  `Finset.inf`; `Setoid.ker`, `Setoid.completeLattice`, `Setoid.correspondence`, `Setoid.classes`:
  §1.2.
- `Finset.instGradeMinOrder_nat` (`Mathlib/Data/Finset/Grade.lean`), `Nat.stirlingSecond`,
  `Polynomial.X`: §1.3. `Submodule.finrank_lt_finrank_of_lt`,
  `Submodule.finrank_sup_add_finrank_inf_eq`, `LowerSet`, `Set.ncard`: §1.4. `Sum.Lex`,
  `Equiv.sumProdDistrib`, `OrderHom.curry`, `OrderIso.sumComm`: §1.5.
- `Fintype.toBoundedOrder`, `IsUpperModularLattice`, `IsLowerModularLattice`,
  `IsWeakUpperModularLattice`, `IsModularLattice`, `IsAtomistic`, `IsAtom`, `Set.Icc.lattice`:
  §§2.1–2.3. `IndepMatroid.ofFinite`, `Matroid.IsFlat`, `Matroid.closure`, `Matroid.eRk`
  (`Mathlib/Combinatorics/Matroid/`), `LinearIndependent`, `Submodule.span`, `AffineSubspace`,
  `Module.finrank`, `Pi.single`: §§2.3–2.5. `IncidenceAlgebra.mu`
  (`Mathlib/Combinatorics/Enumerative/IncidenceAlgebra.lean`): §2.3.
- `LowerSet`, `Sublattice` (`Mathlib/Order/Sublattice.lean`), `SupIrred`,
  `OrderIso.lowerSetSupIrred` (`Mathlib/Order/Birkhoff.lean`), `YoungDiagram`,
  `YoungDiagram.equivPartition`, `Nat.Partition.genFun`, `Nat.Partition.hasProd_genFun`, `catalan`,
  `OrderHom`: Layer 3.

### From Tau Ceti

- `TauCeti/Order/Grade.lean`: `Prod.gradeOrder`, `Pi.gradeOrder`, `Pi.gradeMinOrder`,
  `Fin.gradeMinOrder`, `Finset.exists_mem_grade_eq_of_covBy`: §§1.1, 1.3, 1.5.
- `TauCeti/Order/Catenary.lean`: `TauCeti.Order.IsCatenary`,
  `TauCeti.Order.IsCatenary.krullDim_Icc_eq_length`: §1.1.
- `TauCeti/Order/UpperLower.lean`: `TauCeti.upperSetEquivAntichains` (cited, not used).
- `TauCeti/Combinatorics/Enumerative/IncidenceAlgebra.lean`: `OrderIso.mu_map`
  (`μ(e a, e b) = μ(a, b)` for an order isomorphism `e`), cited in §1.2 for consumers.
- `TauCeti/RingTheory/Polynomial/GaussianBinomial/Basic.lean`: `TauCeti.gaussianBinomial`;
  `TauCeti/LinearAlgebra/Submodule/CardFinrank.lean`:
  `TauCeti.card_submodule_finrank_eq_gaussianBinomial`, the number of `k`-dimensional subspaces of a
  finite vector space over a finite division ring: §1.4.

### From TauCetiRoadmap.EulerianPosetsAndCdIndex

- §1.1: `numChains` (`c_k(a, b)`) and `numMultichains` (`Z(a, b; m)`) for a finite poset; §§1.1,
  3.2.

### From TauCetiRoadmap.MatroidKazhdanLusztigPolynomials

- §0.1: the lattice of flats of a finite matroid, ordered by inclusion with meet `∩` and join the
  closure of the union, graded by matroid rank with covers raising rank by one, upper semimodular;
  §§2.3–2.4. §0.1 rests on Mathlib alone.

### From TauCetiRoadmap.MobiusFunctionsOfLattices

- §2.2 (the coatom recurrence in an upper semimodular locally finite lattice) and §2.3 (Rota's sign
  theorem `(−1)^(ρ(t) − ρ(s)) μ(s, t) ≥ 0`): §2.3.

### From TauCetiRoadmap.ExponentialFormulaAndLabelledStructures

- §2.1: `S(n, k)` counts the partitions of an `n`-element set into `k` blocks; §1.3.

### From TauCetiRoadmap.ArithmeticStatisticsPartIV

- §3.2: Gaussian binomial coefficients and the count of `k`-dimensional subspaces of `F_q^n`; §1.4.

## Provenance

The table maps sections to the files of the Axiom formalization where a proof of the corresponding
statements of [EC1] can be read. It is a reading aid only; Axiom's definitions are not
prescriptive, and several differ from the conventions above (Axiom grades posets by a predicate on
maximal chains rather than by `GradeMinOrder`, phrases lattices as properties of a partial order,
uses the weak form of semimodularity for geometric lattices, builds a bespoke lattice on
`Finpartition`, counts chains as strictly monotone maps and defines `L(S)` without matroids).

| Section | Axiom files (under `EnumerativeCombinatorics/`) |
|---|---|
| 1.1 | `Poset/Graded.lean`, `Poset/MaximalChain.lean` |
| 1.2–1.5 | `Poset/Basic.lean`, `Poset/RankExamples.lean`, `Poset/Lattice/Basic.lean`, `Poset/Lattice/Distributive.lean` |
| 2.1–2.2 | `Poset/Lattice/Basic.lean` |
| 2.3–2.5 | `Poset/Lattice/Flats.lean` |
| 3.1 | `Poset/Lattice/Distributive.lean` |
| 3.2 | `Poset/LinearExtension.lean` |

## References

- [EC1] R. P. Stanley, *Enumerative Combinatorics, Volume 1*, second edition, Cambridge Studies in
  Advanced Mathematics 49, Cambridge University Press, 2012; the text read is the author's version
  of 15 July 2011, and page numbers refer to it. §§3.1–3.5 and 3.10: Example 3.1.1, p. 278;
  pp. 281–284 and (3.3); Props. 3.3.1–3.3.3, pp. 286–288, and (3.6); Theorem 3.4.1, Prop. 3.4.3,
  Example 3.4.4 and Prop. 3.4.5, pp. 290–291; Props. 3.5.1–3.5.2 and Examples 3.5.4–3.5.5,
  pp. 295–297; Example 3.10.4 and (3.35), p. 318; Exercise 3.100, p. 428.
- [Ardila] F. Ardila, *Algebraic and geometric methods in enumerative combinatorics*, in
  M. Bóna (ed.), *Handbook of Enumerative Combinatorics*, CRC Press, 2015, pp. 3–172;
  arXiv:1409.2562v2, whose section, theorem and page numbers are the ones cited: §4.1 (Example 4.1.1,
  pp. 62–63), §4.2 (Theorem 4.2.3, p. 64; semimodular and geometric lattices, p. 66), §4.3
  (Props. 4.3.2–4.3.3, pp. 67–68), §7.2 (p. 113), §7.3 (pp. 113–114), §7.8 (p. 130).
- [KRY] J. P. S. Kung, G.-C. Rota and C. H. Yan, *Combinatorics: The Rota Way*, Cambridge
  Mathematical Library, Cambridge University Press, 2009 (the partition lattice as a geometric
  lattice).
- [Aigner] M. Aigner, *Combinatorial Theory*, Grundlehren der mathematischen Wissenschaften 234,
  Springer, 1979 (modular, semimodular and geometric lattices).
- [Birkhoff] G. Birkhoff, *Lattice Theory*, third edition, American Mathematical Society Colloquium
  Publications 25, 1967 (chain conditions, distributive and modular lattices, geometric
  lattices).
- G.-C. Rota, *On the foundations of combinatorial theory I. Theory of Möbius functions*,
  Z. Wahrscheinlichkeitstheorie und verw. Gebiete 2 (1964), 340–368 (the sign theorem for geometric
  lattices).
- R. P. Stanley's EC formalized in Lean 4 by Axiom Math,
  https://github.com/AxiomMath/EnumerativeCombinatorics, commit 21382f1, Apache-2.0; blueprint at
  https://enumerativecombinatorics.axiommath.ai/blueprint.html.
