# Roadmap: Graded posets, geometric lattices and computing Möbius functions

**Summary.** This roadmap builds the general theory of finite partially ordered sets that sits
between Mathlib's order theory and the computations of Möbius functions in
MobiusFunctionsOfLattices: gradings and rank-generating functions, the lattice of set partitions,
the rank criteria for semimodular and modular lattices, geometric lattices, finitary distributive
lattices, the incidence algebra beyond the Möbius function, order complexes, the Möbius algebra of
a lattice and characteristic polynomials of graded posets. The material is that of Stanley's
*Enumerative Combinatorics*, volume 1, Sections 3.1–3.10.

The headline theorems are these.

- *Gradings are unique.* In a poset whose principal ideals are finite, a grading by the natural
  numbers that sends minimal elements to `0` and raises by one along every cover is the height
  function; every maximal chain of an interval `[s, t]` then has `ρ(t) − ρ(s) + 1` elements.
- *The partition lattice.* The set partitions of a finite set form a lattice, order-isomorphic to
  the lattice of equivalence relations, graded by `n − (number of blocks)`, and geometric; its
  rank-generating function is `Σ_k S(n, n − k) x^k`, and `Σ_π μ(0̂, π) x^(#blocks π)` is the
  falling factorial `x (x − 1) ⋯ (x − n + 1)`.
- *Rank criteria and geometric lattices.* A finite lattice is upper semimodular exactly when it is
  graded with `ρ(s ∧ t) + ρ(s ∨ t) ≤ ρ(s) + ρ(t)`, and modular exactly when equality holds. A finite
  upper semimodular lattice is relatively complemented exactly when every element is a join of
  atoms; such a lattice is geometric, and the finite geometric lattices are, up to isomorphism,
  the lattices of flats of finite simple matroids. In a geometric lattice
  `(−1)^(ρ(t) − ρ(s)) μ(s, t) > 0` for all `s ≤ t`.
- *Chains and order-preserving maps.* For a finite poset `P`, the order-preserving maps from `P` to
  an `m`-element chain are counted by the `m`-step multichains of the lattice `J(P)` of lower sets,
  the surjective ones by its chains of length `m`, and the linear extensions by its maximal chains.
- *Incidence algebras, order complexes, crosscuts.* An element of the incidence algebra over a ring
  is a unit exactly when its diagonal values are units; `(2 − ζ)⁻¹(s, t)` counts all chains from `s`
  to `t`; `μ(s, t)` is the reduced Euler characteristic of the order complex of the open interval
  `(s, t)`; the Möbius algebra of a finite lattice over a commutative ring is isomorphic to a product
  of copies of the ring, and this gives the crosscut theorem
  `μ(0̂, 1̂) = Σ_k (−1)^k N_k`, `N_k` the number of `k`-sets of coatoms with meet `0̂`.

The roadmap rests on Mathlib's gradings (`GradeMinOrder`), incidence algebra, `Finpartition`,
`Setoid`, matroids and lower sets, and on Tau Ceti's product gradings and Weisner theorem. It takes
the chain counts and Philip Hall's theorem from EulerianPosetsAndCdIndex, Möbius values of
intervals, products, subspace and partition lattices and Rota's sign theorem from
MobiusFunctionsOfLattices, Möbius inversion from SymbolicMethodAndCombinatorialClasses, and the
lattice of flats of a matroid from MatroidKazhdanLusztigPolynomials. It feeds
MobiusFunctionsOfLattices (the grading of lower sets), FiniteGroupInvariants (the crosscut
theorem), TuttePolynomialAndArrangements (geometric lattices and linear matroids for intersection
posets of arrangements, and the partition lattice for the braid arrangement) and the partition
lattice of ExponentialStructuresAndPartitionLattice.

Layer 1 builds gradings, the partition lattice, rank-generating functions, the gradings of subspace
lattices and lattices of lower sets, and sums, ordinal sums, products and duals. Layer 2 treats
finite lattices: the rank criteria, relative complements, geometric lattices and linear and affine
matroids. Layer 3 treats finitary distributive lattices and chains in `J(P)`. Layer 4 treats the
incidence algebra: units, powers of `ζ − 1`, Möbius functions of chains, boolean algebras and
partition lattices, and order complexes. Layer 5 builds the Möbius algebra, the crosscut theorem
and characteristic polynomials of graded posets.

## Conventions

- **Posets.** A poset is a type with Mathlib's `PartialOrder`. Intervals are `Set.Icc s t`
  (written `[s, t]`), covers are Mathlib's `CovBy` (`s ⋖ t`), chains are sets `C` with
  `IsChain (· ≤ ·) C`, and maximal chains satisfy `IsMaxChain (· ≤ ·) C`. Stanley's `P̂` is
  `WithBot (WithTop P)`. Lower sets (order ideals) are Mathlib's `LowerSet P`, ordered by
  inclusion; for finite `P` this is Stanley's `J(P)`.
- **Gradings.** A grading is a `GradeMinOrder ℕ P` instance, `ρ = grade ℕ`: strictly monotone,
  `ρ(t) = ρ(s) + 1` when `s ⋖ t`, and `ρ(s) = 0` for minimal `s`. A finite nonempty poset is
  *graded of rank `n`* when it has a grading in which every maximal element has grade `n`; for a
  bounded poset this says `ρ(⊤) = n`. Mathlib's `GradeBoundedOrder ℕ` is not used: it asks maximal
  elements to have a maximal grade, and `ℕ` has none. For finite bounded posets this is the
  convention of EulerianPosetsAndCdIndex and of Layer 6 of MobiusFunctionsOfLattices. The length
  `ℓ(s, t)` of an interval is `Order.krullDim (Set.Icc s t)`.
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
  `b ⋖ a ⊔ b`), as in MobiusFunctionsOfLattices; Stanley's form is `IsWeakUpperModularLattice`.
  *Atomic* in Stanley's sense (every element is a join of atoms) is Mathlib's `IsAtomistic`. A
  lattice is *relatively complemented* when for all `a ≤ x ≤ b` there is `y` with `a ≤ y ≤ b`,
  `x ⊓ y = a` and `x ⊔ y = b`; this is stated directly, not as a new predicate. A *geometric
  lattice* is a finite lattice `L` with a bottom element such that `IsAtomistic L` and
  `IsUpperModularLattice L` hold; statements take these as instance hypotheses, and no class
  `IsGeometricLattice` is introduced.
- **Möbius functions.** `μ` is Mathlib's `IncidenceAlgebra.mu`, with values in `ℤ` unless a ring is
  named; `ζ` is `IncidenceAlgebra.zeta`. The incidence algebra over a ring `R` is
  `IncidenceAlgebra R P` for a locally finite `P` with decidable equality.
- **Linear extensions.** A linear extension of a finite poset `P` with `n` elements is a bijection
  `w : Fin n → P` with `w(i) < w(j)` only if `i < j`, as in SymmetricFunctions §5.2; `e(P)` is their
  number.
- **Polynomials.** Rank-generating functions lie in `R[X]` for a commutative semiring `R`;
  characteristic polynomials lie in `ℤ[X]`. The falling factorial `x (x − 1) ⋯ (x − n + 1)` is
  Mathlib's `descPochhammer ℤ n`. Stirling numbers of the second kind are `Nat.stirlingSecond`,
  signed Stirling numbers of the first kind `s(n, k)` are those of StirlingLahAndBellNumbers §1.1,
  and Gaussian binomial coefficients `[n k]_q` are those of ArithmeticStatisticsPartIV §3.2.

## Layer 1: graded posets and rank-generating functions

### 1.1 Gradings, the rank function and maximal chains

Let `P` be a poset in which every principal ideal `Set.Iic t` is finite (Mathlib's
`LocallyFiniteOrderBot P`). This includes every finite poset and every locally finite poset with a
least element, for which Mathlib derives `LocallyFiniteOrderBot` from `LocallyFiniteOrder` and
`OrderBot`.

- **Construction from covers** (`gradeMinOrderOfCovBy`). A function `ρ : P → ℕ` with `ρ(s) = 0`
  for minimal `s` and `ρ(t) = ρ(s) + 1` whenever `s ⋖ t` is a grading: construct the
  `GradeMinOrder ℕ P` instance with `grade = ρ`. Strict monotonicity is proved, not assumed: for
  `s < t` the finite interval `[s, t]` contains a cover sequence from `s` to `t`.
- **Uniqueness** (`grade_eq_height`, `grade_eq_grade`). For a grading,
  `(grade ℕ t : ℕ∞) = Order.height t` for every `t`. Hence two `GradeMinOrder ℕ P` instances have
  the same grade function (Stanley's uniqueness of the rank function).
- **Lengths of intervals** (`ncard_eq_of_isMaxChain_Icc`, `krullDim_Icc_eq`). For any
  `GradeOrder ℕ P`, with no finiteness hypothesis, and `s ≤ t`, every maximal chain of `[s, t]` (a maximal chain of the subtype `Set.Icc s t`) has
  exactly `ρ(t) − ρ(s) + 1` elements, and `Order.krullDim (Set.Icc s t) = ρ(t) − ρ(s)`; this is
  Stanley's `ρ(s, t) = ℓ(s, t)`. (A chain of `[s, t]` is finite, since the grade embeds it in
  `[ρ(s), ρ(t)]`, and consecutive elements of a maximal one are covers.)
- **Characterization** (`nonempty_gradeMinOrder_iff`, `isGradedOfRank_iff`). For finite `P`:
  `P` has a grading exactly when, for every `t`, all maximal chains of `Set.Iic t` have the same
  number of elements. For finite nonempty `P` and `n : ℕ`: every maximal chain of `P` has `n + 1`
  elements exactly when `P` has a grading in which every maximal element has grade `n`.
- **Saturated chains** (`isMaxChain_Icc_iff_covBy`). For a finite chain `C` with least element `s`
  and greatest element `t`, `C` is a maximal chain of `[s, t]` exactly when any two elements
  `x < y` of `C` with no element of `C` strictly between them satisfy `x ⋖ y`.
- **Maximal chains and `c_n`** (`isMaxChain_iff_chain_length`). For finite bounded `P` graded of
  rank `n`, a finite set is a maximal chain of `P` exactly when it is a chain of length `n` from `⊥`
  to `⊤` in the sense of EulerianPosetsAndCdIndex §1.1; so `c_n(⊥, ⊤)` is the number of maximal
  chains, and no separate count of maximal chains is defined.

*Source:* EC1 §3.1, pp. 279–281 (3.1.15, 3.1.24, the rank function and `ρ(s, t) = ℓ(s, t)`);
Axiom `EnumerativeCombinatorics/Poset/Graded.lean`, `Poset/MaximalChain.lean`.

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

- **The lattice** (`Finpartition.instSemilatticeSup`, `Finpartition.instLattice`, `Finpartition.instBoundedOrderFinset`). For a modular
  lattice `α` with a bottom element and decidable equality and `a : α`, `Finpartition a` is a
  join-semilattice, and for a distributive lattice it is a lattice extending Mathlib's
  `SemilatticeInf (Finpartition a)`. The construction follows the open Mathlib pull request #46395:
  `Finpartition.mergeAlong P x` replaces a minimal set of parts of `P` by their join so that the
  merged part lies above `x` (and is `⊤` when `x ≰ a`), with `le_mergeAlong`, `mergeAlong_mono`,
  `mergeAlong_eq_self`, and `P ⊔ Q` folds `mergeAlong` over the parts of `P` starting from `Q`. For
  `s : Finset α` it is a bounded lattice with Mathlib's `⊥` and `⊤`, and two elements of `s` lie in
  one part of `P ⊔ Q` exactly when they are joined by a finite sequence in which consecutive
  elements share a part of `P` or a part of `Q`.
- **Equivalence relations** (`Finpartition.toSetoid`, `Finpartition.ofSetoidOn`,
  `Finpartition.orderIsoSetoid`). For `s : Finset α`, an order isomorphism
  `Finpartition s ≃o Setoid s` sending `P` to the relation "in the same part of `P`" (the kernel
  of `x ↦ P.part x`), with inverse the partition into classes (Mathlib's
  `Finpartition.ofSetSetoid`);
  for a finite type `α` the composite `Finpartition (Finset.univ : Finset α) ≃o Setoid α`, which
  agrees with Mathlib's `Finpartition.ofSetoid` in the inverse direction. The number of parts of
  `P` is `Nat.card` of the quotient by its relation. Being order isomorphisms, both preserve `⊓`,
  `⊔`, `⊥`, `⊤` and covers. Möbius values transfer along them by Tau Ceti's
  `IncidenceAlgebra.mu_map`, which is how §4.5 carries the statements of
  MobiusFunctionsOfLattices about `Setoid α` to `Finpartition`; this section uses no Möbius
  function.
- **Covers.** For `P Q : Finpartition s`, `P ⋖ Q` exactly when `Q` is obtained from `P` by merging
  two distinct parts `B ≠ C` into `B ∪ C`. The same holds in `Setoid α` for classes.
- **Grading** (`Finpartition.instGradeMinOrder`, `Setoid.instGradeMinOrder`). The grading
  `ρ(P) = #s − #P.parts` on `Finpartition s`, and for a finite type `α` the grading
  `ρ(r) = Nat.card α − Nat.card (Quotient r)` on `Setoid α`; the isomorphisms above preserve them.
  For nonempty `s` with `n` elements, `Π_n` is graded of rank `n − 1`.
- **Intervals** (`Finpartition.orderIsoIci`, `Finpartition.orderIsoIic`). For
  `P : Finpartition s`, `Set.Ici P ≃o Finpartition (Finset.univ : Finset P.parts)` (merge parts of
  `P`), sending `P` to `⊥` and `⊤` to `⊤`, and
  `Set.Iic P ≃o ((B : P.parts) → Finpartition (B : Finset α))` (restrict to each part), sending `P`
  to the family of `⊤`s. The decomposition of a general interval `[σ, π]` as a product of
  partition lattices is ExponentialStructuresAndPartitionLattice §1.1.

*Source:* EC1 Examples 3.1.1(d) and 3.10.4; Axiom `EnumerativeCombinatorics/Poset/Basic.lean`,
`Poset/RankExamples.lean`, `Poset/Lattice/Basic.lean`.

*Needs:* Mathlib `Finpartition`, `Finpartition.ofSetoid`, `Finpartition.ofSetSetoid`,
`Finpartition.part`, `Finpartition.bind`, `Finpartition.restrict`, `Setoid.ker`,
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

- **Products** (`rankGenFun_prod`, `rankGenFun_pi`). `rankGenFun R (P × Q) = rankGenFun R P ·
  rankGenFun R Q` for Tau Ceti's `Prod.gradeOrder`, and the product over a finite index for
  `Pi.gradeOrder` (EC1 (3.3)).
- **Invariance** (`rankGenFun_congr`). For `GradeMinOrder ℕ` instances, an order isomorphism
  `P ≃o Q` gives `rankGenFun R P = rankGenFun R Q` (by the uniqueness of §1.1).
- **Values** (`rankGenFun_fin`, `rankGenFun_finset`, `rankGenFun_finpartition`,
  `rankGenFun_setoid`). For `Fin n`: `1 + X + ⋯ + X^(n−1)`. For `Finset α` with `#α = n` and
  Mathlib's `Finset.instGradeMinOrder_nat`: `(1 + X)^n`. For `Finpartition s` with `#s = n`, and for
  `Setoid α` with `#α = n`: `Σ_(k ≤ n) S(n, n − k) X^k` for every `n` (EC1 (3.35), where the sum
  stops at `k = n − 1`; the term `k = n` is `S(n, 0)`, which is `0` for `n ≥ 1` and makes the value
  `1` for `n = 0`), from the count of partitions by number of blocks of
  ExponentialFormulaAndLabelledStructures §2.1.

*Source:* EC1 §3.1, p. 282, (3.3) and (3.35); Axiom `EnumerativeCombinatorics/Poset/RankExamples.lean`.

*Needs:* §§1.1–1.2; Tau Ceti `Prod.gradeOrder`, `Pi.gradeOrder`, `Fin.gradeMinOrder`; Mathlib
`Finset.instGradeMinOrder_nat`, `Nat.stirlingSecond`, `Polynomial.X`;
ExponentialFormulaAndLabelledStructures §2.1.

**Checks.**

- `Π_4`: `1 + 6X + 7X² + X³`, with `S(4, 3) = 6`, `S(4, 2) = 7`. `Π_0`: `1`, the `k = 0` term
  `S(0, 0)`; stopping the sum at `k = n − 1`, as EC1 prints it, would give `0`.
- `Fin 2 × Fin 3`: `(1 + X)(1 + X + X²) = 1 + 2X + 2X² + X³`.
- A `GradeOrder ℕ` that is not a `GradeMinOrder` can shift: grading `Fin 2` by `i ↦ i + 1` gives
  `X + X²`, so invariance is stated for `GradeMinOrder` instances only.

### 1.4 Subspace lattices and lattices of lower sets

- **Subspaces** (`Submodule.instGradeMinOrderFinrank`). For a division ring `K` and a finite-dimensional
  `K`-vector space `V`, `Submodule K V` is graded by `Module.finrank K`, of rank `finrank K V`. For a
  finite field `F` with `q` elements, `rankGenFun R (Submodule F (Fin n → F)) =
  Σ_(k ≤ n) [n k]_q X^k`, from the count of `k`-dimensional subspaces of
  ArithmeticStatisticsPartIV §3.2.
- **Lower sets** (`LowerSet.instGradeMinOrderNcard`). For a finite poset `P`, `LowerSet P` is graded by
  `ρ(I) = #I` (as `Set.ncard`), of rank `#P` (EC1 Prop. 3.4.5). Covers: `I ⋖ J` exactly when
  `J = I ∪ {p}` for a minimal element `p` of the complement `P \ I`
  (`LowerSet.covBy_iff'`, EC1 p. 291). Consequently `rankGenFun R (LowerSet P) = Σ_I X^(#I)`.

*Source:* EC1 §3.1 p. 281 and §3.4 pp. 291–292; Axiom `EnumerativeCombinatorics/Poset/Lattice/Distributive.lean`.

*Needs:* §§1.1, 1.3; Mathlib `Submodule.finrank_lt_finrank_of_lt`,
`Submodule.finrank_sup_add_finrank_inf_eq`, `LowerSet`, `Set.ncard`; ArithmeticStatisticsPartIV §3.2.

**Checks.**

- `Submodule (ZMod 2) (Fin 2 → ZMod 2)`: `1 + 3X + X²`.
- `P = {1, 2, 3, 4}` with `1 < 3`, `2 < 3`, `2 < 4`: the eight lower sets give
  `1 + 2X + 2X² + 2X³ + X⁴`.
- For the two-element antichain `{a, b}`, `∅ < {a, b}` in `LowerSet` is not a cover; for the chain
  `a < b`, `{b}` is not a lower set, so the only cover of `∅` is `{a}`.

### 1.5 Sums, ordinal sums, products and duals

- **Products** (`Prod.gradeMinOrder`). For `GradeMinOrder ℕ` instances on `P` and `Q`, the
  coordinate-sum grading of Tau Ceti's `Prod.gradeOrder` is a `GradeMinOrder`; if `P` and `Q` are
  finite and graded of ranks `m` and `n`, then `P × Q` is graded of rank `m + n` (EC1 p. 284).
- **Disjoint sums.** `P ⊕ Q` (Mathlib's `Sum` order, no relations between the summands) is graded
  by the gradings of the summands, and `rankGenFun R (P ⊕ Q) = rankGenFun R P + rankGenFun R Q`.
- **Ordinal sums** (`Sum.Lex.gradeMinOrder`). If `P` is finite and graded of rank `m`, then
  `P ⊕ₗ Q` (`Sum.Lex`) is graded with `ρ(inr q) = m + 1 + ρ(q)`, and
  `rankGenFun R (P ⊕ₗ Q) = rankGenFun R P + X^(m+1) rankGenFun R Q`.
- **Duals.** If `P` is finite and bounded and graded of rank `n`, then `Pᵒᵈ` is graded by
  `n − ρ`.
- **Isomorphisms** (EC1 §3.2). `P × (Q ⊕ R) ≃o P × Q ⊕ P × R` (from `Equiv.sumProdDistrib`), and
  `(Q ⊕ R →o S) ≃o (Q →o S) × (R →o S)` for the pointwise orders on order-preserving maps.
  Mathlib's `OrderIso.sumComm`, `OrderIso.sumAssoc`, `OrderIso.prodComm`, `OrderIso.prodAssoc` and
  `OrderHom.curry` give the other identities of EC1 §3.2.

*Source:* EC1 §3.2; Axiom `EnumerativeCombinatorics/Poset/Basic.lean`.

*Needs:* §§1.1, 1.3; Tau Ceti `Prod.gradeOrder`; Mathlib `Sum.Lex`, `Equiv.sumProdDistrib`,
`OrderHom`, `OrderDual`.

**Checks.**

- `Fin 2 ⊕ₗ Fin 2 ≃o Fin 4`: `1 + X + X² + X³` both ways; `Fin 2 ⊕ Fin 2`: `2 + 2X`.
- The ordinal-sum grading needs `P` graded: for `P` the disjoint sum of a point `a` and a chain
  `b < c`, the top of `P ⊕ₗ Fin 1` covers both `a` and `c`, which have grades `0` and `1`, so it has
  no grading.

## Layer 2: finite lattices

### 2.1 Semilattices and the rank criteria

- **Finite semilattices** (`Lattice.ofSemilatticeInfOrderTop`). A finite meet-semilattice with a top
  element is a lattice, with `a ⊔ b` the meet of the upper bounds of `a` and `b`; dually a finite
  join-semilattice with a bottom element is a lattice (EC1 Prop. 3.3.1). These are constructions
  (`def`s), the join being determined by the order. Finite nonempty lattices are bounded (Mathlib
  `Fintype.toBoundedOrder`).
- **Grading of semimodular lattices** (`nonempty_gradeMinOrder_of_isUpperModularLattice`). A
  finite upper semimodular lattice has a grading; by §1.1 it is unique, with grade the height.
- **Rank criteria** (`isUpperModularLattice_iff_grade`, `isLowerModularLattice_iff_grade`,
  `isModularLattice_iff_grade`). For a finite lattice `L` with a grading `ρ`:
  `IsUpperModularLattice L` holds exactly when `ρ(a ⊓ b) + ρ(a ⊔ b) ≤ ρ(a) + ρ(b)` for all `a, b`;
  `IsLowerModularLattice L` exactly when `≥` holds; `IsModularLattice L` exactly when equality
  holds (EC1 Prop. 3.3.2 and (3.6)). With MobiusFunctionsOfLattices §2.1, a finite lattice
  satisfying Stanley's semimodularity is graded with submodular rank.

*Source:* EC1 Props. 3.3.1–3.3.2 and (3.6); Axiom `EnumerativeCombinatorics/Poset/Lattice/Basic.lean`.

*Needs:* §1.1; MobiusFunctionsOfLattices §2.1; Mathlib `completeLatticeOfInf`,
`IsUpperModularLattice`, `IsLowerModularLattice`, `IsModularLattice`, `Fintype.toBoundedOrder`.

**Checks.**

- The pentagon `0̂ < a < b < 1̂`, `0̂ < c < 1̂` has no grading, and is not upper semimodular:
  `a ⊓ c = 0̂ ⋖ c` but `a ⋖ a ⊔ c = 1̂` fails.
- The diamond `M₃` is graded of rank `2` with equality everywhere, and modular.
- `Π_4` with `σ = 12|34`, `τ = 13|24`: `σ ⊓ τ = ⊥`, `σ ⊔ τ = ⊤`, and `0 + 3 < 2 + 2`; so `Π_4` is
  upper semimodular but not modular.

### 2.2 Relative complements and atoms

Let `L` be a finite upper semimodular lattice. Then `L` is relatively complemented exactly when
`IsAtomistic L` holds (`relativelyComplemented_iff_isAtomistic`, EC1 Prop. 3.3.3). In particular every geometric lattice is relatively
complemented.

*Source:* EC1 Prop. 3.3.3; Axiom `EnumerativeCombinatorics/Poset/Lattice/Basic.lean`.

*Needs:* §2.1; Mathlib `IsAtomistic`, `IsAtom`.

**Checks.**

- The three-element chain is upper semimodular, not atomistic, and `x` has no complement in
  `[0̂, 1̂]`.
- `Finset α` for finite `α`: atomistic and relatively complemented (complement within `[A, B]` is
  `A ∪ (B \ X)`).

### 2.3 Geometric lattices

- **Intervals** (`isAtomistic_Icc`, `isUpperModularLattice_Icc`). For `a ≤ b` in a geometric
  lattice, `Set.Icc a b` with Mathlib's `Set.Icc.lattice` is geometric.
- **Flats of a matroid** (`isLUB_rankOne_flats`). The lattice of flats of a finite matroid of
  MatroidKazhdanLusztigPolynomials §0.1 is atomistic, its atoms being the flats of rank one (the
  closures of nonloops); with its upper semimodularity there, it is geometric.
- **The atom matroid** (`atomMatroid`, `orderIsoFlatsAtomMatroid`). For a geometric lattice `L` with
  set of atoms `A`, the sets `I ⊆ A` with `ρ(⨆ I) = #I` are the independent sets of a simple matroid
  on `A`, and `F ↦ ⨆ F` is an order isomorphism from its lattice of flats onto `L`, with inverse
  `x ↦ {a ∈ A | a ≤ x}`, under which matroid rank is `ρ`. So the finite geometric lattices are,
  up to isomorphism, the lattices of flats of finite simple matroids.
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

*Source:* EC1 Prop. 3.3.3 and the Note after it, §3.10 (Prop. 3.10.1 and the remark on geometric
lattices); Axiom `EnumerativeCombinatorics/Poset/Lattice/Flats.lean`.

*Needs:* §§1.2, 2.1, 2.2; MatroidKazhdanLusztigPolynomials §0.1; MobiusFunctionsOfLattices §§2.2,
2.3; Mathlib `IsAtomistic`, `IndepMatroid.ofFinite`, `Matroid.IsFlat`, `Matroid.closure`,
`Set.Icc.lattice`.

**Checks.**

- The flats of `U_(2,3)`: `∅`, three points, `E`; `μ(∅, E) = 2 > 0`.
- Atomistic alone is not enough: the lattice `0̂ < a, b, c`, `a, b < d`, `d, c < 1̂` is atomistic
  (`d = a ⊔ b`, `1̂ = a ⊔ c`) but `a ⊓ c = 0̂ ⋖ c` while `a ⋖ 1̂` fails, and it has no grading.
- Semimodular alone is not enough: the three-element chain has `μ(0̂, 1̂) = 0`.
- `Π_3`: `(−1)^2 μ(⊥, ⊤) = 2`; `Submodule (ZMod 2) (Fin 2 → ZMod 2)`: `(−1)^2 μ(0, V) = 2`.

### 2.4 Linear and affine matroids; the lattice L(S)

Let `K` be a division ring, `V` a `K`-vector space and `v : ι → V` a family on a finite type `ι`.

- **The linear matroid** (`linearMatroid v`). The matroid on `ι` with ground set `univ` whose
  independent sets are the `I` with `LinearIndependent K (fun i : I ↦ v i)`. Its rank of `A` is
  `Module.finrank K (Submodule.span K (v '' A))`; its loops are the `i` with `v i = 0`.
- **Flats** (`isFlat_linearMatroid_iff`, `isFlat_affineMatroid_iff`). `F` is a flat exactly when `F = v ⁻¹' W` for some subspace
  `W`, equivalently `F = v ⁻¹' span (v '' F)`; the lattice of flats is order-isomorphic to the
  subspaces spanned by subfamilies of `v`, rank going to dimension.
- **The affine matroid** (`affineMatroid v`). The linear matroid of `i ↦ (v i, 1)` in `V × K`; its
  flats are the `v ⁻¹' W` for affine subspaces `W : AffineSubspace K V`, including `⊥`.
- **L(S)** (EC1 p. 288). For a finite set `S` of vectors (or of points of an affine space), the sets
  `S ∩ W` for linear (or affine) subspaces `W`, ordered by inclusion, form a geometric lattice: the
  lattice of flats of the linear (or affine) matroid of the inclusion of `S`, by §2.3.

*Source:* EC1 p. 288 (the lattice L(S) and Figure 3.7); Axiom `EnumerativeCombinatorics/Poset/Lattice/Flats.lean`.

*Needs:* §2.3; MatroidKazhdanLusztigPolynomials §0.1; Mathlib `IndepMatroid.ofFinite`,
`LinearIndependent`, `Submodule.span`, `AffineSubspace`, `Module.finrank`.

**Checks.**

- `(1, 0), (0, 1), (1, 1)` in `K²` (also over `ZMod 2`): the matroid is `U_(2,3)`, five flats.
- Stanley's Figure 3.7: `a, b, c` collinear and `d` off the line in an affine plane: the affine flats
  are `∅`, `a`, `b`, `c`, `d`, `ad`, `bd`, `cd`, `abc`, `abcd`, ten in all, a modular lattice.
- `(1, 0), (2, 0)` are parallel: `{1}` is not a flat, since the line through `(1, 0)` contains
  `(2, 0)`.

## Layer 3: distributive lattices

### 3.1 Finitary distributive lattices and Young's lattice

- **J_f(P)** (`finiteLowerSets P`). The sublattice of `LowerSet P` of finite lower sets. For every
  poset `P` it is a locally finite distributive lattice with a bottom element (finitary), graded by
  cardinality; the finiteness of principal ideals of `P` is used only to recover `P` from it.
- **Representation** (`orderIsoFiniteLowerSets`). A locally finite distributive lattice `L` with a
  bottom element is order-isomorphic to `finiteLowerSets {a : L // SupIrred a}`, extending Mathlib's
  finite `OrderIso.lowerSetSupIrred` (EC1 Prop. 3.4.3).
- **Young's lattice** (`YoungDiagram.orderIsoFiniteLowerSets`). `YoungDiagram ≃o finiteLowerSets
  (ℕ × ℕ)`, a diagram going to its set of cells; graded by the number of cells, with
  `#{μ | μ.card = n} = #(Nat.Partition n)` (Mathlib `YoungDiagram.equivPartition`), and its
  rank-generating series `Σ_n #{μ | μ.card = n} X^n` is `Nat.Partition.genFun (fun _ _ ↦ 1)`, whose
  product form `∏_(i ≥ 1) (1 + X^i + X^(2i) + ⋯)` is Mathlib's `Nat.Partition.hasProd_genFun`
  (EC1 Example 3.4.4(b)).

*Source:* EC1 §3.4, Prop. 3.4.3 and Example 3.4.4; Axiom `EnumerativeCombinatorics/Poset/Lattice/Distributive.lean`.

*Needs:* §§1.1, 1.4; Mathlib `LowerSet`, `SupIrred`, `OrderIso.lowerSetSupIrred`, `YoungDiagram`,
`YoungDiagram.equivPartition`, `Nat.Partition.genFun`.

**Checks.**

- `finiteLowerSets ℕ ≃o ℕ` (initial segments); `LowerSet ℕ` also contains `ℕ`, which is infinite.
- For an infinite antichain `P`, `finiteLowerSets P` is finitary but has infinitely many elements of
  rank one (EC1 Example 3.4.4(a)).
- Young's lattice has `1, 1, 2, 3, 5, 7` elements of ranks `0, …, 5`.

### 3.2 Order-preserving maps and chains of J(P)

Let `P` be finite with `n` elements and `m ≥ 1`.

- **Order-preserving maps** (`natCard_orderHom_fin`). The number of `f : P →o Fin m` equals
  `Z(⊥, ⊤; m)` in `LowerSet P` (the `m`-step multichains `∅ = I₀ ≤ ⋯ ≤ I_m = P`, `I_j = f⁻¹{< j}`)
  and equals `#LowerSet (P × Fin (m − 1))` (EC1 Prop. 3.5.1).
- **Surjective maps** (`natCard_surjective_orderHom_fin`). The surjective ones are counted by
  `c_m(⊥, ⊤)` in `LowerSet P` (EC1 Prop. 3.5.2).
- **Linear extensions** (`natCard_linearExtension`). `e(P) = c_n(⊥, ⊤)` in `LowerSet P`, the number
  of its maximal chains by §1.1.
- **Examples.** `e(P ⊕ Q) = (#P + #Q choose #P) e(P) e(Q)` for the disjoint sum, so
  `e(Fin a ⊕ Fin b) = (a + b choose a)`; `e(Fin 2 × Fin k) = catalan k` (EC1 Examples 3.5.4–3.5.5).

*Source:* EC1 §3.5; Axiom `EnumerativeCombinatorics/Poset/LinearExtension.lean`.

*Needs:* §§1.1, 1.4; EulerianPosetsAndCdIndex §1.1; SymmetricFunctions §5.2; Mathlib `OrderHom`,
`catalan`, `Nat.choose`.

**Checks.**

- The two-element antichain, `m = 2`: four maps, four two-step multichains in `B_2`; two surjective,
  `c_2(∅, {a, b}) = 2`.
- `e` of an antichain of three is `6`; `e(Fin 2 × Fin 3) = 5`.
- "Order-preserving" is weak: for the chain `a < b` and `m = 2` there are three maps, only one of
  them strictly increasing.

## Layer 4: incidence algebras and Möbius functions

### 4.1 Units of the incidence algebra

Let `R` be a ring and `P` locally finite with decidable equality.

- **Units** (`isUnit_iff_forall_isUnit_apply_self`). `f ∈ IncidenceAlgebra R P` is a unit exactly
  when `f(t, t)` is a unit of `R` for every `t`.
- **Division rings** (`tfae_isUnit`). Over a division ring, the existence of a left inverse, of a
  right inverse, of a two-sided inverse, and `f(t, t) ≠ 0` for all `t`, are equivalent (EC1
  Prop. 3.6.2).
- **Locality** (`inv_apply_eq_of_eqOn_Icc`). If `f` and `g` are units with `f(x, y) = g(x, y)` for
  all `s ≤ x ≤ y ≤ u`, then `f⁻¹(s, u) = g⁻¹(s, u)`; and for an order isomorphism
  `e : [s, u] ≃o [s', u']` of intervals of `P` and `P'` with `f(x, y) = g(e x, e y)`,
  `f⁻¹(s, u) = g⁻¹(s', u')`.

*Source:* EC1 Prop. 3.6.2; Axiom `EnumerativeCombinatorics/IncidenceAlgebra/Basic.lean`.

*Needs:* Mathlib `IncidenceAlgebra`, `IncidenceAlgebra.mul_apply`.

**Checks.**

- On the two-element chain, `f` with `f(0, 0) = 2`, `f(0, 1) = 1`, `f(1, 1) = 3` is not a unit over
  `ℤ`; over `ℚ` its inverse has values `1/2`, `−1/6`, `1/3`.
- Over `ℤ`, `f` with `f(t, t) = −1` for all `t` is a unit: over a ring the criterion is units on the
  diagonal, not nonzero values.

### 4.2 Powers of ζ − 1 and the total number of chains

Let `P` be finite and `R` a ring, `η = ζ − 1`.

- **Chains** (`zeta_sub_one_pow_apply`). `η^k(s, t) = c_k(s, t)` for all `k, s, t`.
- **Vanishing** (`zeta_sub_one_pow_apply_eq_zero`). `η^k(s, t) = 0` when `k > ℓ(s, t)`; in
  particular `η^k = 0` for `k ≥ #P`.
- **Total chains** (`two_sub_zeta_mul_eq_one`). `2 − ζ` is a unit and
  `(2 − ζ)⁻¹(s, t) = Σ_k c_k(s, t)`, the number of chains from `s` to `t` (EC1 p. 301).
- **Relations** (`indicator_pow_apply`). For a relation `r` with `r x y → x < y` and its indicator
  `κ_r` (`κ_r(x, y) = 1` when `r x y`), `κ_r^k(s, t)` is the number of `x : Fin (k + 1) → P` with
  `x 0 = s`, `x k = t` and `r (x i) (x (i + 1))`. For `r = (· ⋖ ·)` in a finite bounded poset graded
  of rank `n`, `κ^n(⊥, ⊤)` is the number of maximal chains.

*Source:* EC1 §3.6, pp. 300–301; Axiom `EnumerativeCombinatorics/IncidenceAlgebra/Basic.lean`.

*Needs:* §§1.1, 4.1; EulerianPosetsAndCdIndex §1.1.

**Checks.**

- `B_2`: `(2 − ζ)⁻¹(∅, {1, 2}) = c_1 + c_2 = 1 + 2 = 3`, and `η^3 = 0`.
- The chain `0 < 1 < 2`: `(2 − ζ)⁻¹(0, 2) = 2`.

### 4.3 Chains, boolean algebras and spanning sets

- **Linear orders** (`mu_linearOrder`). In a locally finite linear order, `μ(s, t)` is `1` if
  `s = t`, `−1` if `s ⋖ t`, and `0` otherwise; in particular on `ℕ` and `ℤ` (EC1 Example 3.8.1).
- **Boolean algebras** (`mu_finset`). On `Finset α`, `μ(A, B) = (−1)^(#(B \ A))` for `A ⊆ B`, and the
  same holds in any poset order-isomorphic to the subsets of a finite set (EC1 Example 3.8.3, (3.18));
  so the boolean algebras are Eulerian in the sense of EulerianPosetsAndCdIndex.
- **Spanning sets** (`card_span_eq_top`). For a finite field `F` with `q` elements, the number of
  subsets of `F^n` whose span is `F^n`, with the convention that `∅` spans nothing, is
  `Σ_(k ≤ n) [n k]_q (−1)^(n−k) q^((n−k) choose 2) (2^(q^k) − 1)` (EC1 Example 3.10.3), by Möbius
  inversion in `Submodule F (Fin n → F)`.

*Source:* EC1 Examples 3.8.1, 3.8.3, 3.10.3; Axiom `EnumerativeCombinatorics/IncidenceAlgebra/MoebiusComputation.lean`.

*Needs:* MobiusFunctionsOfLattices §§1.1, 1.2, 3.1; SymbolicMethodAndCombinatorialClasses §1.4;
ArithmeticStatisticsPartIV §3.2.

**Checks.**

- On `ℕ`: `μ(2, 3) = −1`, `μ(2, 4) = 0`. On `Finset (Fin 3)`: `μ(∅, univ) = −1`.
- Spanning subsets of `F_2^1`: `{1}`, `{0, 1}`, and the formula gives `−1 + 3 = 2`. Of `F_2^2`: the
  formula gives `2 − 9 + 15 = 8`, the subsets of the three nonzero vectors with at least two
  elements, with or without `0`.

### 4.4 Order complexes

- **The order complex** (`orderComplex P`). For a poset `P`, the Mathlib
  `AbstractSimplicialComplex P` whose faces are the nonempty finite chains.
- **Reduced Euler characteristic** (`reducedEulerChar`). For a complex with finitely many faces,
  `χ̃(K) = −1 + Σ_(F ∈ K) (−1)^(#F − 1)`; the `−1` accounts for the empty face, which Mathlib's
  complexes omit.
- **Philip Hall in simplicial form** (`mu_withBot_withTop_eq_reducedEulerChar`,
  `mu_eq_reducedEulerChar_Ioo`). For finite `P`, `μ(⊥, ⊤)` in `WithBot (WithTop P)` is
  `χ̃(Δ(P))`, which is Mathlib's `IncidenceAlgebra.eulerChar ℤ (WithBot (WithTop P))`; for `s < t`
  in a locally finite `P`, `μ(s, t) = χ̃(Δ(Set.Ioo s t))` (EC1 Prop. 3.8.6). `Δ(Pᵒᵈ)` has the faces
  of `Δ(P)`.

*Source:* EC1 Prop. 3.8.6; Axiom `EnumerativeCombinatorics/IncidenceAlgebra/OrderComplex.lean`.

*Needs:* EulerianPosetsAndCdIndex §1.1; Mathlib `AbstractSimplicialComplex`,
`IncidenceAlgebra.eulerChar`, `IncidenceAlgebra.mu_toDual`, `WithBot`, `WithTop`.

**Checks.**

- `P = ∅`: `Δ(P)` has no faces, `χ̃ = −1 = μ(0̂, 1̂)` of the two-element chain. Without the `−1` one
  would get `0`.
- `P` a two-element antichain: `χ̃ = −1 + 2 = 1 = μ(0̂, 1̂)` of `B_2`; `P` a two-element chain:
  `−1 + 2 − 1 = 0`.

### 4.5 Möbius functions on partitions

- **Transfer** (`Finpartition.mu_eq`). For `σ ≤ π` in `Finpartition s`,
  `μ(σ, π) = ∏_(B ∈ π.parts) (−1)^(k_B − 1) (k_B − 1)!` with `k_B` the number of parts of `σ`
  contained in `B`: MobiusFunctionsOfLattices §4.1 along the isomorphism of §1.2.
- **The falling factorial** (`sum_mu_mul_X_pow_card`). For a finite type `α` with `n` elements,
  `Σ_(π : Setoid α) μ(⊥, π) X^(#π) = descPochhammer ℤ n` (EC1 (3.38)), and the same on
  `Finpartition s` with `#s = n`. Route (EC1 Example 3.10.4): for each `σ` and natural `x`,
  counting maps from the blocks of `σ` to `Fin x` by their kernel gives
  `x^(#σ) = Σ_(π ≥ σ) x (x − 1) ⋯ (x − #π + 1)`; as polynomials, then Möbius inversion upward
  (SymbolicMethodAndCombinatorialClasses §1.4, dual form) at `σ = ⊥`.
- **Whitney numbers of the first kind** (`sum_mu_grade_eq`). For `n ≥ 1`,
  `Σ_(ρ(π) = k) μ(⊥, π) = s(n, n − k)`, from StirlingLahAndBellNumbers §1.2.

*Source:* EC1 Example 3.10.4, (3.37)–(3.38); Axiom `EnumerativeCombinatorics/IncidenceAlgebra/MoebiusComputation.lean`.

*Needs:* §1.2; MobiusFunctionsOfLattices §§1.1, 4.1; SymbolicMethodAndCombinatorialClasses §1.4;
StirlingLahAndBellNumbers §1.2; Mathlib `descPochhammer`; Tau Ceti `IncidenceAlgebra.mu_map`.

**Checks.**

- `n = 3`: `X³ − 3X² + 2X = X (X − 1) (X − 2)`; Whitney numbers `1, −3, 2`.
- The sign matters: `Σ_π |μ(⊥, π)| X^(#π)` is the rising factorial `X (X + 1) (X + 2)` for `n = 3`.

## Layer 5: the Möbius algebra, crosscuts and characteristic polynomials

### 5.1 The Möbius algebra

Let `L` be a finite meet-semilattice with a top element and `K` a commutative ring.

- **Definition** (`MeetMonoid L`, `MoebiusAlgebra K L`). The type synonym `MeetMonoid L`, a
  commutative monoid under `⊓` with unit `⊤`, and `MoebiusAlgebra K L = MonoidAlgebra K
  (MeetMonoid L)`, the semigroup algebra of `(L, ∧)` (EC1 Def. 3.9.1).
- **Idempotents** (`moebiusDelta`). `δ_t = Σ_(s ≤ t) μ(s, t) s`; `s = Σ_(t ≤ s) δ_t` (EC1 (3.29)).
- **Structure** (`moebiusAlgebraEquiv`). The `K`-algebra isomorphism `MoebiusAlgebra K L ≃ₐ[K]
  (L → K)` sending `s` to the indicator of `{t | t ≤ s}`; it sends `δ_t` to `Pi.single t 1`. Hence
  the `δ_t` are orthogonal idempotents forming a basis, with sum `⊤` (EC1 Thm. 3.9.2).

*Source:* EC1 Def. 3.9.1 and Thm. 3.9.2; Axiom `EnumerativeCombinatorics/IncidenceAlgebra/MoebiusAlgebra.lean`.

*Needs:* Mathlib `MonoidAlgebra`, `IncidenceAlgebra.mu`, `IncidenceAlgebra.moebius_inversion_bot`,
`Fintype.toLocallyFiniteOrder`.

**Checks.**

- The two-element chain: `δ_0̂ = 0̂`, `δ_1̂ = 1̂ − 0̂`, and `(1̂ − 0̂)² = 1̂ − 0̂` since `0̂ · 1̂ = 0̂`.
- With `⊔` as product instead, `(1̂ − 0̂)² = 1̂ − 2·1̂ + 0̂ = 0̂ − 1̂`: the definition uses the meet.

### 5.2 The crosscut theorem

- **Crosscut theorem** (`mu_bot_top_eq_sum_crosscut`). Let `L` be a finite bounded lattice and
  `X : Finset L` with `⊤ ∉ X` and every `s ≠ ⊤` below some element of `X`. Then
  `μ(⊥, ⊤) = Σ_(Y ⊆ X, Y.inf id = ⊥) (−1)^(#Y)`, the meet of `∅` being `⊤` (EC1 Cor. 3.9.4). Route:
  in the Möbius algebra of §5.1, `∏_(t ∈ X) (⊤ − t) = δ_⊤`; compare coefficients of `⊥`.
- **Crosscuts and coatoms** (`crosscut_iff_coatoms_subset`). For `⊤ ∉ X`, the covering condition
  holds exactly when `X` contains every coatom.
- **Dual form** (`mu_bot_top_eq_sum_crosscut_dual`). With `⊥ ∉ X`, every `s ≠ ⊥` above some element
  of `X`, and joins: `μ(⊥, ⊤) = Σ_(Y ⊆ X, Y.sup id = ⊤) (−1)^(#Y)`.
- **Intervals.** For `s ≤ t` in a locally finite lattice, `μ(s, t)` is the signed count of the sets
  of coatoms of `[s, t]` whose meet with `t` is `s`, computed in `Set.Icc s t` and transported by
  MobiusFunctionsOfLattices §1.1. This is the form P. Hall's vanishing theorem for subgroup lattices
  uses.
- **Vanishing** (`mu_bot_top_eq_zero_of_inf_coatoms_ne_bot`). If the meet of the coatoms of a finite
  bounded lattice is not `⊥`, then `μ(⊥, ⊤) = 0` (EC1 Cor. 3.9.5, first sentence; the dual sentence
  is MobiusFunctionsOfLattices §5.1).

*Source:* EC1 Cors. 3.9.4–3.9.5; Axiom `EnumerativeCombinatorics/IncidenceAlgebra/MoebiusAlgebra.lean`.

*Needs:* §5.1; MobiusFunctionsOfLattices §1.1; Mathlib `Finset.inf`, `Finset.sup`, `IsCoatom`.

**Checks.**

- `M₃` with `X` its three coatoms: `N_2 = 3`, `N_3 = 1`, `μ(0̂, 1̂) = 3 − 1 = 2`.
- `X = coatoms ∪ {⊤}` violates `⊤ ∉ X`, and the signed sum is `0 ≠ 2`.
- The three-element chain: the only coatom is `x ≠ ⊥`, so `μ(⊥, ⊤) = 0`.

### 5.3 Characteristic polynomials of graded posets

For a finite bounded poset `P` with a grading and `n = ρ(⊤)`, define
`χ_P = Σ_t C (μ(⊥, t)) X^(n − ρ(t))` in `ℤ[X]` (EC1 (3.39)); the exponents never truncate since
`ρ(t) ≤ n`. The coefficient of `X^(n−k)` is the Whitney number of the first kind
`w_k = Σ_(ρ(t) = k) μ(⊥, t)`.

- **API** (`charPoly_congr`, `charPoly_prod`, `eval_one_charPoly`). `χ` is invariant under order
  isomorphisms, multiplicative on products with the product grading of §1.5, and `χ_P(1) = 0` when
  `⊥ ≠ ⊤`.
- **Values** (`charPoly_finset`, `charPoly_submodule`, `charPoly_finpartition`).
  `χ_(Finset (Fin n)) = (X − 1)^n`; for a finite field with `q` elements,
  `χ_(Submodule F (Fin n → F)) = ∏_(i < n) (X − q^i)`, from MobiusFunctionsOfLattices §3.1, the
  subspace count of ArithmeticStatisticsPartIV §3.2 and the Gaussian binomial theorem
  `Σ_k (−1)^k q^(k choose 2) [n k]_q X^(n−k) = ∏_(i < n) (X − q^i)`, proved here from the Pascal
  recurrence there; for `n ≥ 1`, `X · χ_(Π_n) = descPochhammer ℤ n`, so
  `χ_(Π_n) = (X − 1)(X − 2) ⋯ (X − n + 1)`, from §4.5.

*Source:* EC1 §3.10, (3.39) and the remarks after Example 3.10.4; Axiom `EnumerativeCombinatorics/IncidenceAlgebra/MoebiusAlgebra.lean` (`posetCharPoly`).

*Needs:* §§1.1–1.5, 4.3, 4.5; MobiusFunctionsOfLattices §§1.1, 1.2, 3.1;
ArithmeticStatisticsPartIV §3.2; Tau Ceti `Prod.gradeOrder`.

**Checks.**

- `Π_3`: `X² − 3X + 2`; `Submodule (ZMod 2) (Fin 2 → ZMod 2)`: `X² − 3X + 2 = (X − 1)(X − 2)`; the
  three-element chain: `X² − X`.
- The exponent `n − ρ(t)`, not `ρ(t)`: the latter gives `1 − 3X + 2X²` for `Π_3`.
- The lattice of flats of `U_(2,4)`: `(X − 1)(X − 3)`, the characteristic polynomial of
  TuttePolynomialAndArrangements §2.1.

## Downstream consumers

MobiusFunctionsOfLattices §6.3 uses the grading of lower sets of §1.4. FiniteGroupInvariants §5.1
uses the crosscut theorem of §5.2 for subgroup lattices. TuttePolynomialAndArrangements uses
§§2.3–2.4 for the intersection poset of a central arrangement, §5.3 for its characteristic
polynomial, and §§1.2, 4.5 for the braid arrangement. ExponentialStructuresAndPartitionLattice and
PPartitionsAndBinomialPosets use the partition lattice of §1.2 and the gradings of §1.1.

## Scope and ownership

Owned here: gradings and their uniqueness, maximal chains, the lattice of set partitions with its
isomorphism to equivalence relations, its grading and intervals, rank-generating functions, the
gradings of subspace and lower-set lattices, sums, ordinal sums, products and duals (Layer 1); the
rank criteria, Prop. 3.3.3, geometric lattices, the atom matroid, linear and affine matroids and
`L(S)` (Layer 2); finitary distributive lattices, Young's lattice as `J_f(ℕ × ℕ)` and the counts of
EC1 §3.5 (Layer 3); units of incidence algebras, powers of `ζ − 1`, Möbius functions of linear
orders and boolean algebras, spanning sets, order complexes and the Möbius function of `Π_n` on
`Finpartition` with (3.38) (Layer 4); the Möbius algebra, the crosscut theorem and characteristic
polynomials of graded posets (Layer 5).

Already in the libraries and not targets: Mathlib's posets, covers, chains, `GradeMinOrder`,
`Order.height`, lattices and their duals, modular and semimodular lattice classes, atoms,
distributive lattices with Birkhoff's representation (`OrderIso.lowerSetSupIrred`), the incidence
algebra with `μ`, its recurrences, duality and the product of two posets (`mu_prod_mu`); Tau Ceti's
product gradings, the bijection between upper sets and antichains (`TauCeti.upperSetEquivAntichains`,
EC1 (3.2) by duality), Weisner's theorem (`IncidenceAlgebra.sum_filter_sup_eq_mu_eq_zero`) and
P. Hall's atom theorem (`TauCeti.exists_finset_isAtom_sup_eq_of_mu_ne_zero`).

Left to named roadmaps: the zeta polynomial, `ζ^m` counting multichains, Philip Hall's chain
formula, Eulerian posets (EulerianPosetsAndCdIndex §1.1); invariance of `μ` under isomorphisms of
intervals, finite products, the coatom recurrence, Rota's sign theorem, `μ` of subspace, partition
and distributive lattices, the vanishing when `t` is not a join of atoms, R-labelings
(MobiusFunctionsOfLattices); Möbius inversion and the divisor poset
(SymbolicMethodAndCombinatorialClasses §§1.4–1.5); the lattice of flats of a matroid with its
grading, semimodularity and minors (MatroidKazhdanLusztigPolynomials §0.1); Stirling numbers and
their combinatorial meaning (StirlingLahAndBellNumbers, ExponentialFormulaAndLabelledStructures
§2.1); Gaussian coefficients (ArithmeticStatisticsPartIV §3.2); P-partitions and linear extensions
as a carrier (SymmetricFunctions §5.2); hyperplane arrangements over fields and over `ℤ`, their
intersection posets, deletion and restriction, general position, the finite field method and the
braid and Shi arrangements (TuttePolynomialAndArrangements Layer 3); rank selection, binomial posets
and EC1 §§3.12–3.20 (PPartitionsAndBinomialPosets); differential posets, EC1 §3.21
(DifferentialPosets).

Outside this roadmap: the topological material of EC1 §3.8 (regular cell complexes, face posets of
manifolds, Cohen–Macaulay posets), shellability and EL-labelings, and the book's exercises.

## Exact supplier contracts

### From Mathlib

- `GradeOrder`, `GradeMinOrder`, `grade` (`Mathlib/Order/Grade.lean`); `Order.height`,
  `Order.krullDim` (`Mathlib/Order/KrullDimension.lean`); `CovBy`, `CovBy.Icc_eq`
  (`Mathlib/Order/Cover.lean`); `IsChain`, `IsMaxChain`; `LTSeries.exists_relSeries_covBy`
  (`Mathlib/Order/RelSeries.lean`): §1.1.
- `Finpartition`, `Finpartition.ofSetoid`, `Finpartition.ofSetSetoid`, `Finpartition.part`,
  `Finpartition.bind`, `Finpartition.restrict` (`Mathlib/Order/Partition/Finpartition.lean`);
  `Setoid.ker`, `Setoid.completeLattice`, `Setoid.correspondence`, `Setoid.classes`: §1.2.
- `Finset.instGradeMinOrder_nat` (`Mathlib/Data/Finset/Grade.lean`), `Nat.stirlingSecond`,
  `Polynomial.X`: §1.3. `Submodule.finrank_lt_finrank_of_lt`,
  `Submodule.finrank_sup_add_finrank_inf_eq`, `LowerSet`, `Set.ncard`: §1.4. `Sum.Lex`,
  `Equiv.sumProdDistrib`, `OrderHom.curry`, `OrderIso.sumComm`: §1.5.
- `completeLatticeOfInf`, `Fintype.toBoundedOrder`, `IsUpperModularLattice`,
  `IsLowerModularLattice`, `IsModularLattice`, `IsAtomistic`, `IsAtom`, `IsCoatom`,
  `Set.Icc.lattice`: Layer 2. `IndepMatroid.ofFinite`, `Matroid.IsFlat`, `Matroid.closure`,
  `LinearIndependent`, `Submodule.span`, `AffineSubspace`, `Module.finrank`: §§2.3–2.4.
- `LowerSet`, `SupIrred`, `OrderIso.lowerSetSupIrred` (`Mathlib/Order/Birkhoff.lean`),
  `YoungDiagram`, `YoungDiagram.equivPartition`, `Nat.Partition.genFun`,
  `Nat.Partition.hasProd_genFun`, `catalan`, `OrderHom`: Layer 3.
- `IncidenceAlgebra`, `IncidenceAlgebra.mu`, `IncidenceAlgebra.zeta`, `IncidenceAlgebra.mul_apply`,
  `IncidenceAlgebra.mu_toDual`, `IncidenceAlgebra.eulerChar`, `IncidenceAlgebra.moebius_inversion_bot`
  (`Mathlib/Combinatorics/Enumerative/IncidenceAlgebra.lean`); `AbstractSimplicialComplex`
  (`Mathlib/AlgebraicTopology/SimplicialComplex/Basic.lean`); `descPochhammer`: Layers 4–5.
  `MonoidAlgebra`, `Finset.inf`, `Finset.sup`, `Fintype.toLocallyFiniteOrder`: Layer 5.
- The open Mathlib pull request #46395 (`Finpartition`s form a lattice) fixes the shape of the
  lattice structure of §1.2; when it lands, §1.2's instance is replaced by Mathlib's.

### From Tau Ceti

- `TauCeti/Order/Grade.lean`: `Prod.gradeOrder`, `Pi.gradeOrder`, `Pi.gradeMinOrder`,
  `Fin.gradeMinOrder`, `Finset.exists_mem_grade_eq_of_covBy`: §§1.1, 1.3, 1.5, 5.3.
- `TauCeti/Order/Catenary.lean`: `TauCeti.Order.IsCatenary`, `TauCeti.Order.IsCatenary.krullDim_Icc_eq_length`: §1.1.
- `TauCeti/Order/UpperLower.lean`: `TauCeti.upperSetEquivAntichains` (cited, not used).
- `TauCeti/Combinatorics/Enumerative/IncidenceAlgebra.lean`: `IncidenceAlgebra.sum_filter_sup_eq_mu_eq_zero`
  (Weisner), `TauCeti.exists_finset_isAtom_sup_eq_of_mu_ne_zero`, `IncidenceAlgebra.map_mu` (cited);
  `IncidenceAlgebra.mu_map` (`μ(e a, e b) = μ(a, b)` for an order isomorphism `e`): §4.5.

### From TauCetiRoadmap.EulerianPosetsAndCdIndex

- §1.1: `numChains` (`c_k(a, b)`), `numMultichains`, `Z(a, b; m)` and Philip Hall's theorem, for a
  finite poset; §§1.1, 3.2, 4.2, 4.4.

### From TauCetiRoadmap.MobiusFunctionsOfLattices

- §1.1 (isomorphic intervals), §1.2 (finite products): §§4.3, 4.5, 5.2, 5.3. §2.1 (Stanley's
  semimodularity is upper semimodularity): §2.1. §§2.2–2.3 (coatom recurrence, Rota's sign
  theorem): §2.3. §3.1 (subspace lattices): §§4.3, 5.3. §4.1 (partition lattices on `Setoid`): §4.5.

### From TauCetiRoadmap.MatroidKazhdanLusztigPolynomials

- §0.1: the lattice of flats of a finite matroid, ordered by inclusion with meet `∩` and join the
  closure of the union, graded by matroid rank, upper semimodular, with its locally finite order;
  §§2.3–2.4.

### From TauCetiRoadmap.SymbolicMethodAndCombinatorialClasses

- §1.4: Möbius inversion with finite principal ideals and its dual form; §§4.3, 4.5.

### From TauCetiRoadmap.ExponentialFormulaAndLabelledStructures

- §2.1: `S(n, k)` counts the partitions of an `n`-element set into `k` blocks; §1.3.

### From TauCetiRoadmap.StirlingLahAndBellNumbers

- §1.1 signed Stirling numbers `s(n, k)`; §1.2 the coefficients of `descPochhammer` are `s(n, k)`;
  §4.5.

### From TauCetiRoadmap.ArithmeticStatisticsPartIV

- §3.2: Gaussian binomial coefficients with their Pascal recurrences and the count of
  `k`-dimensional subspaces of `F_q^n`; §§1.4, 4.3, 5.3.

### From TauCetiRoadmap.SymmetricFunctions

- §5.2: linear extensions of a finite poset as bijections `w : Fin n → P`; §3.2.

## Provenance

The table maps sections to the files of the Axiom formalization where a proof of the corresponding
statements of [EC1] can be read. It is a reading aid only; Axiom's definitions are not
prescriptive, and several differ from the conventions above (Axiom grades posets by a predicate on
maximal chains rather than by `GradeMinOrder`, phrases lattices as properties of a partial order,
uses Stanley's weak semimodularity for geometric lattices, builds a bespoke lattice on
`Finpartition`, counts chains as strictly monotone maps and defines `L(S)` without matroids).

| Section | Axiom files (under `EnumerativeCombinatorics/`) |
|---|---|
| 1.1 | `Poset/Graded.lean`, `Poset/MaximalChain.lean` |
| 1.2–1.5 | `Poset/Basic.lean`, `Poset/RankExamples.lean`, `Poset/Lattice/Basic.lean`, `Poset/Lattice/Distributive.lean` |
| 2.1–2.2 | `Poset/Lattice/Basic.lean` |
| 2.3–2.4 | `Poset/Lattice/Flats.lean` |
| 3.1 | `Poset/Lattice/Distributive.lean` |
| 3.2 | `Poset/LinearExtension.lean` |
| 4.1–4.2 | `IncidenceAlgebra/Basic.lean` |
| 4.3, 4.5 | `IncidenceAlgebra/MoebiusComputation.lean` |
| 4.4 | `IncidenceAlgebra/OrderComplex.lean` |
| 5.1–5.3 | `IncidenceAlgebra/MoebiusAlgebra.lean`, `IncidenceAlgebra/SemimodularMoebius.lean` |

## References

- [EC1] R. P. Stanley, *Enumerative Combinatorics, Volume 1*, second edition, Cambridge University
  Press, 2012; the text read is the author's version of 15 July 2011, and page numbers refer to it.
  §§3.1–3.10: Props. 3.3.1–3.3.3, 3.4.3, 3.4.5, 3.5.1, 3.5.2, 3.6.2, 3.8.6; Examples 3.1.1, 3.4.4,
  3.5.4, 3.5.5, 3.8.1, 3.8.3, 3.10.3, 3.10.4; Def. 3.9.1, Thm. 3.9.2, Cors. 3.9.4–3.9.5; equations
  (3.3), (3.6), (3.18), (3.29), (3.35), (3.38), (3.39).
- R. P. Stanley's EC formalized in Lean 4 by Axiom Math,
  https://github.com/AxiomMath/EnumerativeCombinatorics, commit 21382f1, Apache-2.0; blueprint at
  https://enumerativecombinatorics.axiommath.ai/blueprint.html.
- G.-C. Rota, *On the foundations of combinatorial theory I. Theory of Möbius functions*,
  Z. Wahrscheinlichkeitstheorie 2 (1964), 340–368 (crosscut theorem; sign theorem for geometric
  lattices).
- L. Weisner, *Abstract theory of inversion of finite series*, Trans. AMS 38 (1935), 474–484.
- Mathlib pull request #46395, *`Finpartition`s form a lattice* (open), for the shape of §1.2.
