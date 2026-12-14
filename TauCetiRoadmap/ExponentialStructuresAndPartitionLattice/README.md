# Roadmap: Exponential structures and multiplicative functions on the partition lattice

**Summary.** The set partitions of a finite set, ordered by refinement, form the partition
lattice `Π(s)`. Every interval of it is a product of smaller partition lattices: for `σ ≤ π`,
the interval `[σ, π]` is isomorphic to the product, over the blocks `B` of `π`, of the partition
lattice of the set of blocks of `σ` contained in `B`. This roadmap builds the enumerative theory
that rests on that fact, after Chapter 5 of Stanley's *Enumerative Combinatorics*, volume 2.

The first main theorem concerns incidence functions. A sequence `F = (F_n)` of incidence functions
on the lattices `Π_n = Π({1, …, n})` is multiplicative with `f` when
`F_n(σ, π) = ∏_{B ∈ π} f(number of blocks of σ in B)` for all `σ ≤ π`. Over any commutative ring
the convolution of two multiplicative sequences is multiplicative, the identity and the zeta
function are multiplicative, and the inverse of a multiplicative unit is multiplicative. Over a
commutative `ℚ`-algebra the map `φ(F) = ∑_{n ≥ 1} F_n(0̂, 1̂) xⁿ/n!` is a bijection from the
multiplicative sequences onto the power series with constant term `0`, and it turns convolution
into composition in the opposite order: `φ(FG) = φ(G)(φ(F))`. In particular `φ(μ) = log(1 + x)`,
which recovers `μ_{Π_n}(0̂, 1̂) = (−1)^{n−1}(n − 1)!`.

The second is the exponential formula for exponential structures. An exponential structure is a
sequence of finite posets `Q_n` with a top element, whose maximal chains have `n` elements, whose
upper intervals are partition lattices and whose lower sets are products `Q_{b_1} × ⋯ × Q_{b_m}`
with `b_1 + ⋯ + b_m = n` matching a product decomposition of the interval above a minimal
element. Every element `π` then has a well defined type, a partition `λ(π)` of `n`. With
`M(n)` the number of minimal elements of `Q_n`,
`∑_n (∑_{π ∈ Q_n} g(ℓ(λ(π))) ∏_{i ∈ λ(π)} f(i)) xⁿ/(n! M(n))` is the composite of
`∑ g(k) xᵏ/k!` with `∑_{n ≥ 1} f(n) xⁿ/(n! M(n))`. The partitions of `{1, …, r} × {1, …, n}`
into blocks whose `r` slices have equal size form an exponential structure with `M(n) = n!^{r−1}`.
The case `r = 2` counts, for every `t ≥ 1`, the `n × n` matrices of natural numbers with all row
and column sums `t` by their irreducible components: their numbers `H_n(t)` satisfy
`∑ H_n(t) xⁿ/n!² = exp ∑ f_t(n) xⁿ/n!²`, with `f_t(n)` the number of irreducible ones, and
`∑ H_n(2) xⁿ/n!² = (1 − x)^{−1/2} e^{x/2}`.

The third is the enumeration of labelled rooted forests by numbers of children. On an `n`-element
set `V`, the generating polynomial of the rooted forests with root set `S ≠ V`, each vertex `v`
weighted by `x_v` to the number of its children, is `(∑_{s ∈ S} x_s)(∑_v x_v)^{n − #S − 1}`. So
the rooted forests with `k ≥ 1` roots and prescribed numbers of children `δ` with
`∑ δ_v = n − k` number `C(n − 1, k − 1)` times the multinomial coefficient of `δ`, and all rooted
forests number `(n + 1)^{n − 1}`.

The partition lattice, its lattice structure and its grading are those of
GradedPosetsAndGeometricLattices. MobiusFunctionsOfLattices computes the Möbius function of the
partition lattice and uses the interval decomposition proved here. The exponential and
compositional formulas over `Π_n` come from ExponentialFormulaAndLabelledStructures and
SymbolicMethodAndCombinatorialClasses; the exponential structures generalize them. Rooted forests
are Tau Ceti's arborescences converging to an added root, so the forest counts of
FormalLagrangeInversion and the matrix-tree theorem of DirectedMatrixTreeAndBEST apply to them.

Layer 1 proves the interval decomposition of the partition lattice and the facts about finite
products of posets that Layers 2, 4 and 5 use, among them that a product of partition lattices
determines its factors. Layer 2 builds multiplicative functions and Theorem 5.1.11. Layer 3 builds
labelled rooted forests by parent functions and counts them by children. Layer 4 builds
exponential structures, their types and the exponential formula, with the r-partitions. Layer 5
applies it to matrices with constant line sums.

## Conventions

- **Partitions.** A set partition of a finset `s` is a Mathlib `Finpartition s`, ordered by
  refinement (`σ ≤ π` when every block of `σ` lies in a block of `π`), so `⊥` is the partition
  into singletons and `⊤` the partition with the single block `s` when `s` is nonempty. The
  empty finset has one partition, with no blocks. `Π(s)` is `Finpartition s` with this order and
  the lattice structure of GradedPosetsAndGeometricLattices §1.2; `Π_n` is
  `Finpartition (univ : Finset (Fin n))`, so `Π_0` has one element. The blocks of `σ` contained in
  a block `B` of `π` are `σ.parts.filter (· ⊆ B)`. The *block type* of `σ` is the multiset
  `σ.parts.val.map Finset.card` of its block sizes, and `#σ` is `σ.parts.card`.
- **Incidence algebras.** `IncidenceAlgebra R P` is Mathlib's, with the locally finite order of a
  finite poset (`Fintype.toLocallyFiniteOrder`); any two such instances are equal.
- **Series.** `R⟦X⟧` is Mathlib's `PowerSeries`. `A.subst B` is Mathlib's substitution, used only
  for `B` with constant coefficient `0`. `egf a = ∑ aₙ Xⁿ/n!` is the exponential generating
  function of ExponentialFormulaAndLabelledStructures §1.1; `exp`, `log` are Mathlib's
  `PowerSeries.exp` and `PowerSeries.log` (the series of `log(1 + X)`), and `exp C` means
  `(exp K).subst C`. `K` is a commutative `ℚ`-algebra wherever a series has denominators; `R` is a
  commutative ring otherwise; counts are natural numbers (`Finset.card`, `Nat.card`).
- **Composition.** In the composition monoid of §2.2, as for Tau Ceti's
  `TauCeti.FormalCoordinate`, the product `φ * ψ` is the composite `φ(ψ) = φ.subst ψ`.
- **Products of posets.** A finite product is the dependent function type `∀ i, P i` with the
  componentwise order; a product `Π_{b_1} × ⋯ × Π_{b_m}` is `(j : Fin m) → Π_{b j}`. Products
  are given by functions `b : Fin m → ℕ`, and the multiset of their factors is
  `univ.val.map b`.
- **Rooted forests.** A rooted forest on a finite type `V` is a parent function
  `p : V → Option V`: `p v = none` makes `v` a root, `p v = some u` makes `u` the parent of `v`,
  and following parents from any vertex reaches a root. Its *number of children* at `v` is
  `#{u | p u = some v}`; Stanley calls it the degree of `v`, which is not the degree of `v` in the
  underlying graph. The *type* of `p` is the multiset of the numbers of children of all vertices.
- **Exponential structures.** Axiom (E3) is read simultaneously: for `π` and a minimal `ρ ≤ π`,
  one list `b` with `∑ b_j = n` gives both `[ρ, π] ≅ ∏ Π_{b_j}` and `Λ_π ≅ ∏ Q_{b_j}`, where
  `Λ_π = {σ ≤ π}`. This is the reading in which Stanley's exponents `a_i` are those of both
  products; §4.1 proves that, given the other axioms, it is equivalent to asking only for the
  second isomorphism. The family is indexed by `ℕ` with `Q_0` a single element, so that
  `M(0) = 1` and the formulas of §4.2 hold at `n = 0` without a separate convention. A type is a
  `Nat.Partition n`.
- **Matrices.** A line-sum matrix is `A : Matrix m m ℕ` over a finite type `m` with every row
  sum and every column sum equal to `r`; for `m = Fin n` these are the magic squares of size `n`
  and line sum `r` of QuasipolynomialsAndEhrhartTheory §8.1, counted by `H_n(r)`. Components are
  pairs `(S, T)` of a row set and a column set.

## Layer 1: the partition lattice and finite products

### 1.1 Intervals of the partition lattice

For partitions `σ ≤ τ` of a finset `s` and a finset `B`, let `τ|_{σ,B}` be the partition of the
set `σ.parts.filter (· ⊆ B)` in which two blocks of `σ` lie in one block when they lie in the
same block of `τ` (Mathlib's `Finpartition.ofSetoid` of the kernel of "the block of `τ`
containing it").

The upper and lower intervals, `Set.Ici σ ≃o Finpartition (univ : Finset σ.parts)` and
`Set.Iic π ≃o ((B : π.parts) → Finpartition B)` (`Finpartition.orderIsoIci`,
`Finpartition.orderIsoIic`), are GradedPosetsAndGeometricLattices §1.2. This section owns the
decomposition of a general interval, with the correspondence of blocks that Layers 2 and 4 count
with, and states its relabelling and `Setoid` forms.

- **The interval decomposition (5.11)** (`Finpartition.nonempty_orderIso_Icc`). For `σ ≤ π`, the map
  `τ ↦ (τ|_{σ,B})_{B ∈ π.parts}` is an order isomorphism from `Set.Icc σ π` onto
  `(B : π.parts) → Finpartition (σ.parts.filter (· ⊆ B))`. For `τ` in the interval and `B ∈ π`,
  `D ↦ σ.parts.filter (· ⊆ D)` is a bijection from the blocks of `τ` inside `B` onto the blocks
  of `τ|_{σ,B}`; in particular `#τ = ∑_B #(τ|_{σ,B})`.
- **Relabelling** (`Finpartition.congr`, `Finpartition.nonempty_orderIso_of_equiv`). An
  equivalence `e : α ≃ β` gives an order isomorphism `Finpartition s ≃o Finpartition (s.map e)`
  preserving block types, the transport of blocks along `e` (Mathlib's `Finpartition.map` along
  the order isomorphism of finsets induced by `e`). It is named and shaped after the open Mathlib
  pull request #42424 (`Finpartition.congr`, `Finset.congrOrderIso`). For finite types,
  `Π(univ α) ≃o Π(univ β)`; hence `Π(s) ≃o Π_{#s}` for every finset `s`.
- **The decomposition on `Setoid`** (`Setoid.nonempty_orderIso_Icc`). For a finite type `α` and
  `σ ≤ π` in `Setoid α`, `Set.Icc σ π` is order-isomorphic to
  `(c : π.classes) → Setoid {x // x ∈ σ.classes ∧ x ⊆ c}`, compatibly with the `Finpartition`
  form along the isomorphism `Finpartition univ ≃o Setoid α` of GradedPosetsAndGeometricLattices
  §1.2.

*Source:* EC2 (5.11), EC1 Example 3.10.4; Axiom
`EnumerativeCombinatorics/ExponentialFormula/PartitionLatticeInterval.lean`.

*Needs:* GradedPosetsAndGeometricLattices §1.2; Mathlib `Finpartition`, `Finpartition.ofSetoid`,
`Finpartition.map`, `Setoid.ker`, `Setoid.classes`, `Setoid.correspondence`, `OrderIso`.

**Checks.**
- On `Fin 4`, `σ = ⊥` and `π = 01|23`: `[σ, π] ≅ Π({0, 1}) × Π({2, 3})` has `2 · 2 = 4`
  elements, `0|1|2|3`, `01|2|3`, `0|1|23`, `01|23`.
- On `Fin 5`, `σ = 0|1|2|34` and `π = 012|34`: `[σ, π] ≅ Π_3 × Π_1`, with `5` elements.
- A plausible wrong decomposition forgets `σ`: `∏_{B ∈ π} Π(B)`. For `σ = 01|2` and `π = ⊤` on
  `Fin 3` the interval `[σ, ⊤] = {01|2, 012}` has `2` elements, while `Π({0, 1, 2})` has `5`; the
  correct factor `Π({{0, 1}, {2}})` has `2`.
- `σ = π`: every factor is `Π` of a one-element set, and the interval is a point.

### 1.2 Intervals and minimal elements of finite products

For a family of partial orders `P i`:
- **Intervals** (`Pi.nonempty_orderIso_Icc`). `Set.Icc x y ≃o ∀ i, Set.Icc (x i) (y i)`
  and `Set.Iic x ≃o ∀ i, Set.Iic (x i)`, by restriction of coordinates; Mathlib's
  `Set.pi_univ_Icc` is the equality of underlying sets.
- **Minimal elements** (`Pi.isMin_iff`). `x` is minimal exactly when every `x i` is, and, for a
  finite index type and finite `P i`, the number of minimal elements of `∀ i, P i` is the product
  of the numbers of minimal elements of the factors (`Pi.card_isMin`).
- **Maximal chains of products of partition lattices** (`ncard_of_isMaxChain_pi`). For
  `b : Fin m → ℕ` with every `b j ≥ 1`, every maximal chain of `(j : Fin m) → Π_{b j}` has
  `1 + ∑_j (b j − 1)` elements.

*Source:* EC2 p. 45 (proof of the properties of types).

*Needs:* GradedPosetsAndGeometricLattices §§1.1–1.2; Tau Ceti `Pi.gradeMinOrder`; Mathlib
`Set.pi_univ_Icc`, `IsMin`, `IsMaxChain`.

**Checks.**
- `Π_2 × Π_2` is the lattice of subsets of a two-element set: one minimal element, and its
  maximal chains have `1 + 1 + 1 = 3` elements.
- For the product of the chains `{0 < 1}` and `{0}` with an extra incomparable element `a` in the
  second factor, the minimal elements are `(0, 0)` and `(0, a)`: `1 · 2 = 2`.
- `m = 0`: the empty product has one element, which is minimal, and its only maximal chain has
  `1` element.

### 1.3 Products of partition lattices determine their factors

Prove `multiset_eq_of_orderIso_pi`: let `b : Fin m → ℕ` and `c : Fin m' → ℕ` have positive values
and equal sums. If `(j : Fin m) → Π_{b j}` and `(j : Fin m') → Π_{c j}` are order-isomorphic,
then `univ.val.map b = univ.val.map c`.

*Route.* An order isomorphism preserves ranks and, for each `x`, the number of elements of rank
`1` below `x`. In `Π_b` the rank-one partitions below `σ` number `∑_{B ∈ σ} C(#B, 2)`. So the
elements `x` of rank `k − 1` with exactly `C(k, 2)` rank-one elements below them number
`∑_j C(b_j, k)` in the product, for every `k ≥ 2`: such an `x` has a single non-trivial
coordinate, a partition with one block of size `k` and singletons. A multiset of positive
integers is determined by its sum and the numbers `∑_j C(b_j, k)` for `k ≥ 2`, by downward
induction on the largest part.

*Source:* EC2 p. 45 ("for unique `a_1, …, a_n`"); Axiom
`EnumerativeCombinatorics/ExponentialFormula/PartitionLatticeRank.lean`,
`ExponentialStructureType.lean`.

*Needs:* §1.2; GradedPosetsAndGeometricLattices §§1.1–1.2.

**Checks.**
- The hypothesis on sums is needed: `Π_2 ≅ Π_2 × Π_1`, with factors `{2}` and `{2, 1}`, since
  `Π_1` has one element.
- Positivity is needed: `Π_0` also has one element, so `{2}` and `{2, 0}` would give another
  counterexample with equal sums.
- `{2, 2}` and `{3, 1}` both sum to `4`, and `Π_2 × Π_2` (`4` elements) is not isomorphic to
  `Π_3 × Π_1` (`5` elements).

### Dependencies

GradedPosetsAndGeometricLattices §§1.1–1.2; Tau Ceti `Pi.gradeMinOrder`; Mathlib `Finpartition`,
`Setoid`, `OrderIso`, `IsMaxChain`.

## Layer 2: multiplicative functions on the partition lattices

### 2.1 Multiplicative sequences of incidence functions

Define `PartitionIncidence R := ∀ n, IncidenceAlgebra R Π_n`, a ring with the componentwise
operations: `(FG)_n = F_n G_n`, the identity `δ` and the zeta function `ζ` componentwise. For
`f : ℕ → R`, `F` is *multiplicative with* `f` (`IsMultiplicativeWith F f`) when
`F_n(σ, π) = ∏_{B ∈ π} f(#(σ.parts.filter (· ⊆ B)))` for all `n` and `σ ≤ π`; `F` is
*multiplicative* (`IsMultiplicative F`) when it is multiplicative with some `f`. The value `f(0)`
never enters, and `F_0(⊥, ⊥) = 1`.

- **Existence and determination** (`existsUnique_isMultiplicativeWith`). For every `f` there is
  exactly one `F` multiplicative with `f`; it has `F_n(⊥, ⊤) = f(n)` for `n ≥ 1`, so two
  multiplicative sequences with the same values `F_n(⊥, ⊤)`, `n ≥ 1`, are equal.
- **Zeta and identity** (`isMultiplicativeWith_zeta`, `isMultiplicativeWith_one`). `ζ` is
  multiplicative with the constant `1`, and `δ` with `n ↦ [n = 1]`.
- **Lemma 5.1.10, with the composition law** (`isMultiplicativeWith_mul`). If `F` is
  multiplicative with `f` and `G` with `g`, then `FG` is multiplicative with
  `h(n) = ∑_{π ∈ Π_n} g(#π) ∏_{B ∈ π} f(#B)` for `n ≥ 1`. The multiplicative sequences form a
  submonoid `multiplicativeSubmonoid R` of `PartitionIncidence R`.
- **Units** (`IsMultiplicativeWith.isUnit_iff`). A sequence multiplicative with `f` is a unit
  exactly when `f(1)` is a unit of `R`.
- **Proposition 5.1.12** (`IsMultiplicative.inv`). If `F` is multiplicative and `FG = 1`, then
  `G` is multiplicative.

*Route.* Multiplicativity of `FG` evaluates `(FG)_n(σ, π) = ∑_{σ ≤ τ ≤ π} F(σ, τ) G(τ, π)` through
§1.1: the sum factors over the blocks of `π`, and each factor is the value at `(⊥, ⊤)` of the
partition lattice of the blocks of `σ` in `B`, which by relabelling is `h(#…)`. Units: the
diagonal entries are `F_n(π, π) = f(1)^{#π}`, and an element of an incidence algebra of a finite
poset is a unit exactly when its diagonal entries are. Inverses: for `f(1)` a unit, define `g` by
the recursion that makes `h = [n = 1]` (it solves for `g(n)` with coefficient `f(1)^n`), take `G'`
multiplicative with `g`; then `F G' = δ` by the composition law, so `G = G'`.

*Source:* EC2 §5.1, Lemma 5.1.10, Proposition 5.1.12; Axiom
`EnumerativeCombinatorics/ExponentialFormula/MultiplicativeFunction.lean`.

*Needs:* §1.1; Mathlib `IncidenceAlgebra`, `IncidenceAlgebra.zeta`, `Fintype.toLocallyFiniteOrder`.

**Checks.**
- `F = G = ζ`: `(ζζ)_n(⊥, ⊤)` is the number of partitions of `Fin n`, the Bell numbers
  `1, 2, 5, 15` for `n = 1, …, 4`, and the composition law gives `∑_π 1`.
- `μ = ζ⁻¹` is multiplicative, with `f(n) = (−1)^{n−1}(n − 1)!`, in agreement with
  MobiusFunctionsOfLattices §4.1.
- Non-example: `F_n(σ, π) = #σ` for `σ ≤ π`. Multiplicativity at `Π_1` forces `f(1) = 1`, but at
  `σ = π = ⊥` in `Π_2` it would need `f(1)² = 2`.
- Over `ℤ`, the sequence multiplicative with `f(n) = 2` for all `n` is not a unit (`F_1(⊥, ⊥) = 2`);
  over `ℚ` it is.

### 2.2 The composition monoid of power series

Define `FormalSubstitution R` for a commutative ring `R`: power series with constant coefficient
`0`, with the product `φ * ψ = φ.subst ψ` and the identity `X`. Prove that it is a monoid, and
that `φ ↦ φ` is an isomorphism from Tau Ceti's group `TauCeti.FormalCoordinate R` onto its group
of units: an element is a unit exactly when its coefficient of `X` is a unit of `R`, and its
inverse is Mathlib's compositional inverse `substInvOfIsUnit`.

Mathlib states associativity of substitution (`PowerSeries.subst_comp_subst_apply`) and has no
bundled monoid of substitutions; Tau Ceti bundles only the invertible ones.

*Needs:* Tau Ceti `TauCeti.FormalCoordinate`, `TauCeti.FormalCoordinate.toPowerSeries_mul`;
Mathlib `PowerSeries.subst`, `PowerSeries.HasSubst.of_constantCoeff_zero'`,
`PowerSeries.subst_comp_subst_apply`, `PowerSeries.subst_X`, `PowerSeries.X_subst`,
`PowerSeries.substInvOfIsUnit`.

**Checks.**
- `X² * (X + X²) = (X + X²)² = X² + 2X³ + X⁴`, while `(X + X²) * X² = X² + X⁴`: the monoid is not
  commutative, and the product is `φ(ψ)`, not `ψ(φ)`.
- `X²` is not a unit; `X + X²` is, with inverse `X − X² + 2X³ − 5X⁴ + ⋯`.

### 2.3 Theorem 5.1.11

Over a commutative `ℚ`-algebra `K`, define
`φ(F) = egf (n ↦ if n = 0 then 0 else F_n(⊥, ⊤))` (`multiplicativeEGF`).

- **Theorem 5.1.11** (`bijOn_multiplicativeEGF`, `multiplicativeEGF_mul`). `φ` is a bijection from
  the multiplicative sequences onto the series with constant coefficient `0`, and
  `φ(FG) = φ(G).subst φ(F)` for multiplicative `F` and `G`. Equivalently, `φ` is an isomorphism of
  monoids from `multiplicativeSubmonoid K` onto `(FormalSubstitution K)ᵐᵒᵖ`
  (`exists_mulEquiv_multiplicativeEGF`), restricting to an isomorphism from its units onto
  `(TauCeti.FormalCoordinate K)ᵐᵒᵖ`.
- **Values** (`multiplicativeEGF_zeta`, `multiplicativeEGF_one`, `multiplicativeEGF_mu`).
  `φ(ζ) = exp − 1`, `φ(δ) = X` and `φ(μ) = log`. Hence
  `μ_{Π_n}(⊥, ⊤) = (−1)^{n−1}(n − 1)!` for `n ≥ 1`.

*Route.* The composition law of §2.1 and the compositional formula
SymbolicMethodAndCombinatorialClasses §4.5, applied to `h(n) = ∑_π g(#π) ∏_B f(#B)`, give
`φ(FG) = φ(G).subst φ(F)`. Bijectivity is the existence and determination statement of §2.1.
`φ(μ)` is the compositional inverse of `φ(ζ) = exp − 1` by Proposition 5.1.12 and the second
part, and Mathlib's `PowerSeries.subst_log_exp_sub_one` identifies it with `log`.

*Source:* EC2 Theorem 5.1.11; Axiom
`EnumerativeCombinatorics/ExponentialFormula/MultiplicativeFunction.lean`.

*Needs:* §§2.1–2.2; SymbolicMethodAndCombinatorialClasses §4.5; ExponentialFormulaAndLabelledStructures
§1.1; Mathlib `PowerSeries.exp`, `PowerSeries.log`, `PowerSeries.subst_log_exp_sub_one`,
`IncidenceAlgebra.mu`, `IncidenceAlgebra.mu_mul_zeta`.

**Checks.**
- Let `F = ζ` and `G` multiplicative with `g(1) = g(2) = 1` and `g(n) = 0` for `n ≥ 3`, so
  `φ(G) = X + X²/2`. Then `(FG)_4(⊥, ⊤) = #{π ∈ Π_4 : #π ≤ 2} = 1 + 7 = 8`, which is `4!` times the
  coefficient of `X⁴` in `φ(G)(φ(F)) = (e^{2X} − 1)/2`; and `(GF)_4(⊥, ⊤) = 10`, the partitions
  of `Fin 4` into blocks of size at most `2`, which is `4!` times the coefficient of `X⁴` in
  `φ(F)(φ(G)) = e^{X + X²/2} − 1`. Composing in the wrong order would give `10` for `FG`.
- `φ(μ)(φ(ζ)) = log(1 + (eˣ − 1)) = X = φ(δ)`.
- `μ_{Π_n}(⊥, ⊤) = 1, −1, 2, −6, 24` for `n = 1, …, 5`.

### Dependencies

Layer 1; SymbolicMethodAndCombinatorialClasses §4.5; ExponentialFormulaAndLabelledStructures §1.1;
Tau Ceti `TauCeti.FormalCoordinate`; Mathlib `IncidenceAlgebra`, `PowerSeries.subst`,
`PowerSeries.exp`, `PowerSeries.log`.

## Layer 3: labelled rooted forests

### 3.1 Rooted forests by parent functions

Define `IsRootedForest p` for `p : V → Option V`, `V` a finite type: the extension
`o ↦ o.bind p` of `p` to `Option V` satisfies Tau Ceti's `TauCeti.IsArborescence none`. Define
`rootSet p = {v | p v = none}`, `numChildren p v = #{u | p u = some v}`, the type
`univ.val.map (numChildren p)`, the edge set `forestEdges p = {s(v, u) | p v = some u}` in
`Sym2 V`, and the tree `treeEdges p = {s(some v, p v) | v ∈ V}` in `Sym2 (Option V)`.

- **Roots and children** (`IsRootedForest.sum_numChildren_add_card_rootSet`,
  `IsRootedForest.existsUnique_root`). `∑_v numChildren p v + #rootSet p = #V`, and every vertex
  reaches exactly one root by iterating `p`; the roots are in bijection with the connected
  components of the simple graph `SimpleGraph.fromEdgeSet (forestEdges p)`.
- **Edge sets** (`bijOn_forestEdges`). For every `R : Finset V`, `forestEdges` is a bijection from
  the rooted forests with root set `R` onto Tau Ceti's `(⊤ : SimpleGraph V).rootedForests R`, the
  edge sets in which every vertex is joined to exactly one vertex of `R`. Its inverse orients each
  edge towards the root of its component.
- **Trees on one more vertex** (`bijOn_treeEdges`). `treeEdges` is a bijection from the rooted
  forests on `V` onto Tau Ceti's `(⊤ : SimpleGraph (Option V)).spanningTrees`.
- **Relabelling.** An equivalence `V ≃ W` transports rooted forests, root sets and numbers of
  children.
- **All rooted forests** (`card_isRootedForest`). There are `(n + 1)^{n − 1}` rooted forests on an
  `n`-element set, for every `n ≥ 0`.

The counts of rooted forests with a prescribed root set, with `k` roots and of rooted trees,
`k n^{n−k−1}`, `C(n − 1, k − 1) n^{n−k}` and `n^{n−1}` (EC2 Proposition 5.3.2(a)–(c)), are
FormalLagrangeInversion §7.3 for the edge sets `rootedForests ⊤ R`, and Cayley's formula
(Proposition 5.3.2(d)) is SpanningTreesAndShortestPaths §5.2; through the bijection above they
count rooted forests by parent functions, and they are not restated here.

*Route.* The total count: by the tree bridge it is the number of trees on `n + 1` labelled
vertices, `(n + 1)^{n − 1}` by SpanningTreesAndShortestPaths §5.2 (for `n = 0`, `1^0 = 1`, the
empty forest). The edge-set bridge sends `p` to a forest by acyclicity of an arborescence; the
inverse uses that every vertex is joined to a unique root.

*Source:* EC2 §5.3, pp. 23–25, Proposition 5.3.2(e); Axiom
`EnumerativeCombinatorics/Tree/PlantedForest.lean`, `PlantedForestGraph.lean`,
`LabeledTree.lean`.

*Needs:* SpanningTreesAndShortestPaths §5.2; Tau Ceti `TauCeti.IsArborescence`,
`SimpleGraph.rootedForests`, `SimpleGraph.spanningTrees`, `SimpleGraph.rootedForests_singleton`;
Mathlib `SimpleGraph.fromEdgeSet`, `SimpleGraph.IsTree`, `SimpleGraph.ConnectedComponent`.

**Checks.**
- `#V = 2`: three rooted forests (both vertices roots; `0` the parent of `1`; `1` the parent of
  `0`), and `(2 + 1)^1 = 3`.
- `#V = 3`: `16 = 4²` rooted forests, `9` with one root, `6` with two and `1` with three.
- `V = Fin 3`, `R = {0, 2}`: the rooted forests with root set `R` give the edge sets `{01}` and
  `{12}`, the two members of `rootedForests ⊤ {0, 2}`.
- Non-example: `p 0 = some 1`, `p 1 = some 0` has every vertex reachable from another but no root;
  it is not a rooted forest. So is any parent function with a cycle avoiding `none`.
- `numChildren` is not the graph degree: in the path `2 → 1 → 0` rooted at `0`, vertex `1` has one
  child and graph degree `2`.

### 3.2 The degree polynomial and degree sequences

In `MvPolynomial V R`, `R` a commutative ring, with `n = #V`:

- **The degree polynomial** (`sum_prod_pow_numChildren_of_rootSet_eq`). For `S ⊆ V` with
  `S ≠ V`, `∑_{rootSet p = S} ∏_v X_v^{numChildren p v} = (∑_{s ∈ S} X_s)(∑_v X_v)^{n − #S − 1}`.
  For `S = V` the only rooted forest has no edge and the sum is `1`.
- **(5.47)** (`sum_prod_pow_numChildren_of_card_rootSet_eq`). For `1 ≤ k ≤ n`, the same sum over
  the rooted forests with `k` roots is `C(n − 1, k − 1)(∑_v X_v)^{n − k}`.
- **Theorem 5.3.4 and (5.46)** (`card_numChildren_eq`, `exists_numChildren_eq_iff`). For `k ≥ 1`
  and `δ : V → ℕ`, a rooted forest with `k` roots and `numChildren p = δ` exists exactly when
  `∑_v δ_v + k = n`, and then there are `C(n − 1, k − 1) · Nat.multinomial univ δ` of them.
- **Corollary 5.3.5** (`card_numChildren_multiset_eq_mul`). For `k ≥ 1` and a multiset `m` of
  natural numbers with `n` elements and sum `n − k`, the number `N` of rooted forests of type `m`
  satisfies `N · ∏_{i ∈ m} i! · ∏_i (multiplicity of i in m)! = C(n − 1, k − 1) (n − k)! n!`.
  Stanley's form divides by the two products.

*Route.* (Suggested.) The rooted forests with root set `S` are the arborescences of `Option V`
converging to `none` for the weights `w(some v, none) = [v ∈ S]`,
`w(some v, some u) = [v ∉ S] X_u`; the weight of `p` is `∏_u X_u^{numChildren p u}`. Tau Ceti's
directed matrix-tree theorem `TauCeti.det_submatrix_outLaplacian` writes the sum as the
determinant of `diag(∑_u X_u) − (X_u)_{v,u}` on the rows and columns of `V ∖ S`, a rank-one
perturbation of a scalar matrix, evaluated by Mathlib's
`Matrix.det_one_add_replicateCol_mul_replicateRow`; this is the computation of
FormalLagrangeInversion §7.3 with indeterminate weights. (5.47) sums over `S` with
`∑_{#S = k} ∑_{s ∈ S} X_s = C(n − 1, k − 1) ∑_v X_v`. Theorem 5.3.4 reads off the coefficient of
`∏ X_v^{δ_v}` by the multinomial theorem, and Corollary 5.3.5 sums it over the `δ` with type `m`,
which number `n!/∏_i (multiplicity of i)!`.

*Source:* EC2 Theorem 5.3.4, (5.46), (5.47), Corollary 5.3.5; Axiom
`EnumerativeCombinatorics/Tree/PlantedForestDegree.lean`, `DegreeSequence.lean`.

*Needs:* §3.1; Tau Ceti `TauCeti.det_submatrix_outLaplacian`, `TauCeti.arborescenceSum`; Mathlib
`MvPolynomial`, `Matrix.det_one_add_replicateCol_mul_replicateRow`, `Nat.multinomial`,
`Finset.sum_pow_eq_sum_piAntidiag`.

**Checks.**
- `V = Fin 3`, `S = {0}`: the three trees rooted at `0` give `X₀² + X₀X₁ + X₀X₂ = X₀(X₀ + X₁ + X₂)`.
- `V = Fin 3`, `k = 1`, `δ = (2, 0, 0)`: one forest, the star with centre `0`. Types: `{2, 0, 0}`
  (stars) `3` forests, `3 · 2 · (1! · 2!) = 12 = C(2, 0) · 2! · 3!`; `{1, 1, 0}` (paths) `6`
  forests, `6 · 1 · (2! · 1!) = 12`; and `3 + 6 = 9 = 3²` rooted trees.
- `V = Fin 3`, `k = 1`, `δ = (1, 1, 0)`: `C(2, 0) · 2!/(1! 1! 0!) = 2` forests, the paths
  `2 → 1 → 0` and `2 → 0 → 1`; read as graph degrees, `(1, 1, 0)` admits no tree, which separates
  numbers of children from degrees.
- `S = ∅` and `n ≥ 1`: no forest, and the right side has the factor `∑_{s ∈ ∅} X_s = 0`.

### 3.3 Exponential generating functions of rooted forests

Let `p_k(n)` be the number of rooted forests on `Fin n` with `k` roots, `r(n) = p_1(n)` the number
of rooted trees, `p(n)` the number of all rooted forests, and `R = egf r` over a commutative
`ℚ`-algebra.

- **(5.40)** (`egf_forestCount_pow`). `R^k = k! · egf p_k` for every `k`.
- **Proposition 5.3.1** (`egf_allForestCount`). `egf p = exp R` and `R = X · exp R`.

Corollaries in prose: `R` is FormalLagrangeInversion §7.2's tree function `T`, since
`r(n) = n^{n−1}` (FormalLagrangeInversion §7.3 through §3.1), and so `R` is the compositional
inverse `substInvOfIsUnit` of `X e^{−X}` by the reversion statement of FormalLagrangeInversion
§4.1.

*Route.* A rooted forest with `k` roots is a partition of the vertices into `k` blocks with a
rooted tree on each: the `k`-block form of the exponential formula of
ExponentialFormulaAndLabelledStructures §1.1 with `c = r` (and `r(0) = 0`), with relabelling of
§3.1. Removing the root of a rooted tree on `n ≥ 1` vertices leaves a rooted forest on the other
`n − 1`, whose roots are the children of the removed root: `r(n) = n p(n − 1)`, which is
`R = X · egf p`.

*Source:* EC2 Proposition 5.3.1, (5.40), (5.42); Axiom `EnumerativeCombinatorics/Tree/RootedTreeEGF.lean`.

*Needs:* §3.1; ExponentialFormulaAndLabelledStructures §1.1; Mathlib `PowerSeries.exp`.

**Checks.**
- `r(1), …, r(4) = 1, 2, 9, 64`; `R = X + X² + 3X³/2 + 8X⁴/3 + ⋯`.
- `k = 2`, `n = 3`: `p_2(3) = 6`, and `3!` times the coefficient `1` of `X³` in `R²/2` is `6`.
- `p(0), …, p(3) = 1, 1, 3, 16`, the coefficients of `exp R` times `n!`.
- Non-example: the series `∑ n^{n−2} Xⁿ/n!` of unrooted trees has coefficient `1/2` at `X²`,
  while `X exp(·)` of it has `1`.

### Dependencies

Layer 3 needs SpanningTreesAndShortestPaths §5.2 (§3.1) and ExponentialFormulaAndLabelledStructures
§1.1 (§3.3); Tau Ceti `TauCeti.IsArborescence`, `TauCeti.det_submatrix_outLaplacian`,
`SimpleGraph.rootedForests`, `SimpleGraph.spanningTrees`; Mathlib `MvPolynomial`,
`Nat.multinomial`.

## Layer 4: exponential structures

### 4.1 Exponential structures, denominators and types

Let `Q : ℕ → Type*` be a family of finite partial orders. `IsExponentialStructure Q` holds when:

- (E0) `Q 0` has exactly one element;
- (E1) every `Q n` has a greatest element, and for `n ≥ 1` every maximal chain of `Q n` (Mathlib
  `IsMaxChain (· ≤ ·)`) has `n` elements;
- (E2) for every `π ∈ Q n` there is `k` with `Set.Ici π ≃o Π_k`;
- (E3) for every `π ∈ Q n` and every minimal `ρ ≤ π` there are `m` and `b : Fin m → ℕ` with
  positive values and `∑_j b j = n` such that both `Set.Icc ρ π ≃o (j : Fin m) → Π_{b j}` and
  `Set.Iic π ≃o (j : Fin m) → Q (b j)`.

The denominator is `M(n) = #{ρ ∈ Q n | IsMin ρ}` (`denom`); `M(0) = 1` by (E0).

- **Basic consequences.** `Q 1` has one element; `M(n) ≥ 1`; every `π` lies above a minimal
  element; for every minimal `ρ`, `Set.Ici ρ ≃o Π_n` (from (E1), (E2) and the grading of
  GradedPosetsAndGeometricLattices §1.2); the `k` of (E2) is unique among `k ≥ 1` (`Π_0` and
  `Π_1` both have one element, so for the top of `Q n` both `k = 0` and `k = 1` serve).
- **The reading of (E3)** (`isExponentialStructure_iff`). Given (E0)–(E2), (E3) is equivalent
  to: for every `π ∈ Q n` there are positive `b` with `∑ b = n` and
  `Set.Iic π ≃o (j : Fin m) → Q (b j)`. The interval isomorphism with the same `b` then follows,
  since a minimal `ρ ≤ π` corresponds to a family of minimal elements `ρ_j` and
  `[ρ, π] ≅ ∏ [ρ_j, ⊤] ≅ ∏ Π_{b_j}` by §1.2. So the simultaneous reading pinned in the Conventions
  and the reading with a separate list for each isomorphism (both summing to `n`) define the same
  structures, by §1.3.
- **Types** (`IsExponentialStructure.type`, `IsExponentialStructure.map_eq_type_parts`). The
  type `λ(π) ⊢ n` of `π ∈ Q n` is the partition whose parts are the values of the list `b` that
  (E3) provides for a chosen minimal `ρ ≤ π`; this is a definition from the data of (E3), not from
  the independence statement. Independence: every `b` with positive values, sum `n` and
  `Set.Icc ρ π ≃o ∏ Π_{b j}` for some minimal `ρ ≤ π` has `univ.val.map b = λ(π).parts`, so the
  lists of (E3) for `π` are exactly the orderings of the parts of `λ(π)`, for every minimal `ρ`.
  For every minimal `ρ ≤ π` and every `e : Set.Ici ρ ≃o Π_n`, `λ(π)` is the block type of `e(π)`.
  `|π|`, the number of parts of `λ(π)`, satisfies `Set.Ici π ≃o Π_{|π|}`
  (`IsExponentialStructure.nonempty_orderIso_Ici`). Minimal elements have type `1ⁿ` and, for `n ≥ 1`, the
  top has type `(n)`.
- **The partition lattices** (`isExponentialStructure_partitionLattice`). `n ↦ Π_n` is an
  exponential structure with `M ≡ 1`, and the type of `σ` is its block type.

*Route for types.* Existence is (E3) for any minimal `ρ ≤ π`, which exists by finiteness.
Independence: `e` restricts to `[ρ, π] ≃o [⊥, e(π)]`, which is `∏_{B ∈ e(π)} Π_{#B}` by §1.1, so
§1.3 identifies every `b` with the block type of `e(π)`; for a second minimal `ρ' ≤ π` the lower
set `Λ_π` is the same.

*Source:* EC2 Definition 5.5.1 and p. 45; Axiom
`EnumerativeCombinatorics/ExponentialFormula/ExponentialStructure.lean`,
`ExponentialStructureType.lean`.

*Needs:* §§1.1–1.3; GradedPosetsAndGeometricLattices §§1.1–1.2; Mathlib `IsMaxChain`, `IsMin`,
`OrderIso`, `Nat.Partition`.

**Checks.**
- In `Π_4`, `σ = 01|2|3` has type `(2, 1, 1)`, `|σ| = 3`, and `[σ, ⊤] ≅ Π_3` has `5` elements.
- Non-example: the chains `Q n = Fin n` (with `Q 0` a point) satisfy (E0) and (E1), but at `n = 3`
  the interval above the least element is a three-element chain, and no `Π_k` is (they have
  `1, 1, 2, 5, 15, …` elements, and `Π_3` is not a chain).
- In every exponential structure, `Q 1` has one element: its maximal chains have one element and
  it has a greatest element.

### 4.2 Counting by type and the compositional formula

Let `Q` be an exponential structure with denominators `M`. Define the weighted series
`denomEGF Q a = ∑_n a(n) Xⁿ/(n! M(n))` over a commutative `ℚ`-algebra `K`.

- **Lemma 5.5.3** (`IsExponentialStructure.card_type_eq_mul`). For `λ ⊢ n` with `a_i` parts equal
  to `i`, `#{π ∈ Q n | λ(π) = λ} · ∏_i (i!)^{a_i} a_i! M(i)^{a_i} = n! M(n)`.
- **Theorem 5.5.4** (`IsExponentialStructure.denomEGF_eq_subst`). For `f, g : ℕ → K` with
  `f(0) = 0`, let `h(n) = ∑_{π ∈ Q n} g(|π|) ∏_{i ∈ λ(π)} f(i)` (product over the parts with
  multiplicity). Then `denomEGF Q h = (egf g).subst (denomEGF Q f)`. At `n = 0`, `h(0) = g(0)`.
- **Corollary 5.5.5** (`IsExponentialStructure.denomEGF_eq_exp`). With `g ≡ 1`,
  `denomEGF Q h = exp (denomEGF Q f)`.

*Route.* Lemma 5.5.3: count the pairs `(ρ, π)` with `ρ ≤ π` minimal and `λ(π) = λ`. Each `π`
lies above `∏_i M(i)^{a_i}` minimal elements, by `Λ_π ≅ ∏ Q_{b_j}` and §1.2. Each `ρ` lies below
as many elements of type `λ` as `Π_n` has partitions of block type `λ`, by `Set.Ici ρ ≃o Π_n` and
§4.1, namely `n!/∏_i (i!)^{a_i} a_i!` by BellPolynomialsAndRiordanArrays §4.2. Theorem 5.5.4: by
Lemma 5.5.3, `h(n)/(n! M(n))` is a sum over `λ ⊢ n` that equals `1/n!` times the corresponding sum
for `Π_n` with weights `f(i)/M(i)`, which is SymbolicMethodAndCombinatorialClasses §4.5.

*Source:* EC2 Lemma 5.5.3, Theorem 5.5.4, Corollary 5.5.5; Axiom
`EnumerativeCombinatorics/ExponentialFormula/ExponentialStructureFormula.lean`.

*Needs:* §4.1; BellPolynomialsAndRiordanArrays §4.2; SymbolicMethodAndCombinatorialClasses §4.5;
ExponentialFormulaAndLabelledStructures §1.1; Mathlib `PowerSeries.subst`, `PowerSeries.exp`.

**Checks.**
- `Q = Π`: `M ≡ 1` and Theorem 5.5.4 is the compositional formula of
  SymbolicMethodAndCombinatorialClasses §4.5. Lemma 5.5.3 on `Π_4`, `λ = (2, 1, 1)`: `6` partitions,
  and `6 · (2! · 1!² · 2! · 1!) = 24 = 4!`.
- 2-partitions (§4.3), `n = 2`: `λ = (2)` is the type of the top only, and
  `1 · (2! · M(2)) = 4 = 2! · M(2)`; `λ = (1, 1)` is the type of the `2` minimal elements, and
  `2 · (1 · 1 · 2!) = 4`.
- Corollary 5.5.5 for 2-partitions with `f(n) = [n ≥ 1]`: `#Q_n = n!² [Xⁿ] exp(∑_{n ≥ 1} Xⁿ/n!²)`, which is `1, 3, 16` for `n = 1, 2, 3`.

### 4.3 r-partitions

For `r ≥ 1` and a finite type `α`, the `j`-th slice of `B ⊆ Fin r × α` is
`{x | (j, x) ∈ B}`. An *r-partition* of `α` is a partition of `Fin r × α` all of whose blocks have
slices of equal size (`IsBalanced`); `RPartition r α` is the set of r-partitions with the order of
`Finpartition`. The `j`-th slice partition of an r-partition `π` is the partition of `α` into the
`j`-th slices of its blocks.

- **Example 5.5.2(d)** (`isExponentialStructure_rPartition`). `n ↦ RPartition r (Fin n)` is an
  exponential structure.
- **Denominators** (`denom_rPartition`). `M(n) = n!^{r−1}`: the minimal r-partitions are those
  whose blocks have slices of size `1`, and they correspond to the `(r − 1)`-tuples of
  permutations of `Fin n`, by matching every slice with the first.
- **Types** (`type_rPartition`). The type of `π` is the block type of each of its slice
  partitions.
- **Basic API.** Every partition coarser than an r-partition is an r-partition; the slices of
  the blocks of an r-partition partition `α` in each coordinate; the top is the partition with
  one block when `α` is nonempty; `Set.Ici π ≃o Finpartition (univ : Finset π.parts)`; `Set.Iic π` is the product
  over the blocks `B` of `π` of the r-partitions of a set with `#(slice B 0)` elements;
  `RPartition 1 α ≃o Π(univ α)`.

*Route.* Verify the criterion of §4.1. Upper intervals: the coarsenings of `π` are r-partitions,
so `Set.Ici π` is the upper interval of `π` in `Finpartition (univ : Finset (Fin r × α))`, which
is `Π(π.parts)` by GradedPosetsAndGeometricLattices §1.2. Lower sets: an r-partition finer than `π` is a family of balanced
partitions of the blocks `B`, and a block with slices of size `b` is an r-partition of a
`b`-element set after relabelling each slice. Maximal chains: a maximal chain runs from a minimal
element to the top, and `Set.Ici ρ ≅ Π_n` for minimal `ρ`.

*Source:* EC2 Example 5.5.2(d); Axiom `EnumerativeCombinatorics/ExponentialFormula/RPartition.lean`,
`RPartitionBasic.lean`. <!-- UNVERIFIED: Examples 5.5.2(a)–(c) of EC2 are not in the
blueprint; their content has to be checked against the book before deciding whether they belong
here. -->

*Needs:* §§1.1, 1.2, 4.1; GradedPosetsAndGeometricLattices §§1.1–1.2; Mathlib `Finpartition`,
`Equiv.Perm`.

**Checks.**
- `r = 2`, `n = 2`: `3` elements, the two minimal ones (the two bijections of `Fin 2`) and the top.
- `r = 2`, `n = 1`: the partition of `{(0, 0), (1, 0)}` into two singletons is not balanced (its
  blocks have slice sizes `1, 0`), so `Q_1` is the single block, as (E1) requires.
- `r = 2`, `n = 3`: `16` elements, `6` of type `(1, 1, 1)`, `9` of type `(2, 1)` and `1` of type
  `(3)`, as Lemma 5.5.3 predicts: `36/6`, `36/4`, `36/36`.
- Without `r ≥ 1`: `Fin 0 × α` is empty, `RPartition 0 (Fin n)` has one element for every `n`,
  and (E1) fails for `n ≥ 2`.

### Dependencies

Layer 1; BellPolynomialsAndRiordanArrays §4.2; SymbolicMethodAndCombinatorialClasses §4.5;
ExponentialFormulaAndLabelledStructures §1.1; GradedPosetsAndGeometricLattices §§1.1–1.2; Mathlib
`IsMaxChain`, `Nat.Partition`, `PowerSeries`.

## Layer 5: matrices with line sums r

### 5.1 Components and irreducible components

For `A : Matrix m m ℕ` and `r ∈ ℕ`, a *component* of `A` (`IsLineSumComponent r A S T`) is a pair
of finsets `(S, T)` with `S` nonempty, `#S = #T`, `∑_{j ∈ T} A i j = r` for `i ∈ S` and
`∑_{i ∈ S} A i j = r` for `j ∈ T`. It is *irreducible* (`IsIrreducibleComponent`) when no other
component `(S', T')` has `S' ⊆ S` and `T' ⊆ T`; `A` is irreducible when `(univ, univ)` is an
irreducible component. Let `A` be a line-sum matrix with line sum `r ≥ 1`.

- `({i}, {j})` is a component exactly when `A i j = r`, and then it is irreducible.
- For nonempty `S`, `T`, `(S, T)` is a component exactly when `A` vanishes on `S × Tᶜ` and on
  `Sᶜ × T`. Two components meet in rows exactly when they meet in columns; then their
  intersection is a component. The complement of a component `(S, T) ≠ (univ, univ)` is a
  component. Two irreducible components that meet are equal, and every row lies in one.
- **The 2-partition** (`irreducibleComponents`, `exists_rPartition_irreducibleComponents`). The
  sets `{0} × S ∪ {1} × T`, for the irreducible components `(S, T)`, are the blocks of a
  2-partition `π_A` of `m`.
- **Relabelling.** `(S, T)` is an irreducible component of `A` exactly when the submatrix of `A`
  on `S × T`, reindexed by any bijections `Fin #S ≃ S`, `Fin #T ≃ T`, is an irreducible line-sum
  matrix.

*Source:* EC2 p. 51; Axiom `EnumerativeCombinatorics/ExponentialFormula/LineSumComponent.lean`.

*Needs:* §4.3; QuasipolynomialsAndEhrhartTheory §8.1.

**Checks.**
- A permutation matrix (`r = 1`) of size `n` has the `n` irreducible components
  `({i}, {σ i})`.
- `[[1, 1], [1, 1]]` with `r = 2` is irreducible: no entry is `2`.
- `r ≥ 1` is needed: for `r = 0` the zero matrix has every `({i}, {j})` as an irreducible
  component, and these overlap.

### 5.2 The exponential formula for line-sum matrices

Let `f_r(n)` be the number of irreducible line-sum matrices of size `n` (`irreducibleCount`), so
`f_r(0) = 0` and `f_r(1) = 1`, and let `H*(n, r)` be the number of line-sum matrices of size `n`
with no entry equal to `r`. Over a commutative `ℚ`-algebra `K`, write `∑ a(n) Xⁿ/n!²` for the
series with these coefficients.

- **Proposition 5.5.8** (`sqFactorialEGF_lineSum_eq_exp`). For `r ≥ 1` and every `t : ℕ → K`,
  `∑_n (∑_A ∏_{(S, T) irreducible} t(#S)) Xⁿ/n!² = exp ∑_{n ≥ 1} f_r(n) t(n) Xⁿ/n!²`, the inner sum
  over the line-sum matrices of size `n`. With `K = MvPolynomial ℕ ℚ` and `t = X` this is Stanley's
  statement with indeterminates `t_i`, and the coefficient of `∏ t_i^{a_i}` is the number of
  matrices with `a_i` irreducible components of size `i`.
- **Corollary 5.5.9** (`sqFactorialEGF_lineSumMatrices`). `∑ H_n(r) Xⁿ/n!² = exp ∑ f_r(n) Xⁿ/n!²`
  and `∑ H*(n, r) Xⁿ/n!² = e^{−X} ∑ H_n(r) Xⁿ/n!²`.

*Route.* `A ↦ (π_A, (A on the blocks))` is a bijection from the line-sum matrices onto the pairs
of a 2-partition and an irreducible line-sum matrix on each block (§5.1), so the inner sum is
`∑_{π} ∏_{B ∈ π} f_r(#B_0) t(#B_0)`. This is Corollary 5.5.5 for 2-partitions, with `M(n) = n!`
and types the slice sizes (§4.3). Corollary 5.5.9 takes `t ≡ 1` and `t(n) = [n ≥ 2]`: the
components of size `1` are the entries equal to `r`, and `f_r(1) = 1`.

*Source:* EC2 Proposition 5.5.8, Corollary 5.5.9; Axiom
`EnumerativeCombinatorics/ExponentialFormula/LineSumIrreducible.lean`.

*Needs:* §§4.2, 4.3, 5.1; QuasipolynomialsAndEhrhartTheory §8.1; Mathlib `PowerSeries.exp`,
`MvPolynomial`.

**Checks.**
- `r = 1`: `H_n(1) = n!`, `f_1(n) = [n = 1]`, and both sides are `e^{t(1) X}`.
- `r = 2`, `n = 2`: `H_2(2) = 3`, `f_2(2) = 1` (the matrix `[[1, 1], [1, 1]]`), `H*(2, 2) = 1`;
  and `4 [X²] exp(X + X²/4) = 3`.

### 5.3 Line sum two

- **Two permutation matrices** (`exists_eq_permMatrix_add_permMatrix`). Every line-sum matrix
  with line sum `2` is `P_σ + P_τ` for permutations `σ`, `τ` (Mathlib `Equiv.Perm.permMatrix`).
- **Components** (`isLineSumComponent_permMatrix_add_permMatrix_iff`). `(S, T)` is a component of
  `P_σ + P_τ` exactly when `S` is nonempty and `σ(S) = T = τ(S)`; for `n ≥ 1` the matrix is
  irreducible exactly when `σ⁻¹τ` has a single orbit, and for `n ≥ 2` it then determines the pair
  `{σ, τ}`.
- **Irreducible counts** (`two_mul_irreducibleCount_two`). `2 f_2(n) = n! (n − 1)!` for `n ≥ 2`.
- **Proposition 5.5.10** (`sqFactorialEGF_lineSum_two`).
  `∑_n (∑_A ∏_{(S,T)} t(#S)) Xⁿ/n!² = exp(t(1) X + ½ ∑_{n ≥ 2} t(n) Xⁿ/n)`.
- **Corollary 5.5.11** (`sqFactorialEGF_lineSumMatrices_two`).
  `∑ H_n(2) Xⁿ/n!² = (1 − X)^{−1/2} e^{X/2}` and `∑ H*(n, 2) Xⁿ/n!² = (1 − X)^{−1/2} e^{−X/2}`,
  with `(1 − X)^{−1/2}` the series `rescale (−1) (binomialSeries K (−1/2))` of Mathlib.

*Route.* Two permutation matrices: `A/2` is doubly stochastic over `ℚ`, so by Mathlib's
`exists_eq_sum_perm_of_mem_doublyStochastic` some `σ` has `A i (σ i) ≥ 1` for all `i`, and
`A − P_σ` has line sums `1` and entries in `ℕ`, so it is a permutation matrix. The count: the
ordered pairs `(σ, τ)` with `σ⁻¹τ` a single cycle number `n! (n − 1)!` (for `n ≥ 2` the
permutations of cycle type `{n}`, Mathlib's `Equiv.Perm.card_of_cycleType_singleton`), and each
irreducible matrix arises from two of them. Proposition 5.5.10 is §5.2 with `f_2(n)/n!² = 1/(2n)`. Corollary 5.5.11: with
`t ≡ 1` the exponent is `X/2 + ½ ∑_{n ≥ 1} Xⁿ/n`; both sides have constant coefficient `1`, and
their squares agree (`(1 − X) · (exp ∑_{n ≥ 1} Xⁿ/n) = 1` and `binomialSeries_add`), and a series
with constant coefficient `1` is determined by its square when `2` is invertible.

*Source:* EC2 Proposition 5.5.10, Corollary 5.5.11; Axiom
`EnumerativeCombinatorics/ExponentialFormula/LineSumTwo.lean`, `PowerSeries/ExpSubst.lean`.

*Needs:* §5.2; Mathlib `Equiv.Perm.permMatrix`, `Equiv.Perm.card_of_cycleType_singleton`,
`doublyStochastic`, `exists_eq_sum_perm_of_mem_doublyStochastic`, `PowerSeries.binomialSeries`,
`PowerSeries.binomialSeries_add`, `PowerSeries.rescale`.

**Checks.**
- `H_3(2) = 21` and `H*(3, 2) = 6` (the six `0/1` matrices `J − P_σ`): `36` times the
  coefficients `7/12` and `1/6` of `X³` in `(1 − X)^{−1/2} e^{±X/2}`.
- `f_2(3) = 6`, and `2 · 6 = 3! · 2!`.
- `n = 1`: `σ = τ`, `A = [2]` is irreducible, and `σ⁻¹τ = 1` has a single orbit; the uniqueness
  of the pair fails only there, which is why the count is stated for `n ≥ 2` and `f_2(1) = 1`.

### Dependencies

Layer 4; QuasipolynomialsAndEhrhartTheory §8.1; Mathlib `Matrix`, `Equiv.Perm.permMatrix`, `doublyStochastic`, `PowerSeries.binomialSeries`.

## Worked examples

- **Π_3 three ways.** As a lattice, `Π_3` has `⊥`, three atoms and `⊤`; `[0|1|2, ⊤] ≅ Π_3` and
  `[01|2, ⊤] ≅ Π_2` (§1.1). As an exponential structure its types are `(1,1,1)`, three times
  `(2,1)` and `(3)`, and the products of Lemma 5.5.3 are `1 · 3!`, `3 · 2!` and `1 · 3!`, each
  equal to `3! M(3) = 6` (§4.2). As a source of multiplicative functions, `μ_{Π_3}(⊥, ⊤) = 2 = 3!` times the coefficient
  `1/3` of `X³` in `log(1 + X)` (§2.3).
- **The number 16.** There are `16` rooted forests on three vertices (§3.1), `16` trees on four
  labelled vertices (SpanningTreesAndShortestPaths §5.2), and `16` 2-partitions of a three-element
  set (§4.3).

## Scope and ownership

This roadmap owns: the explicit interval decomposition of the partition lattice, with its block
correspondence, on `Finpartition` and on `Setoid`, and the relabelling of partition lattices, intervals and minimal elements of finite products, and the uniqueness of the factors of
a product of partition lattices (Layer 1); multiplicative sequences of incidence functions on the
partition lattices with their composition law, units and inverses, the composition monoid of
power series, and Theorem 5.1.11 (Layer 2); labelled rooted forests by parent functions with their
bridges to arborescences, edge-set rooted forests and trees, the count of all rooted forests, the
degree polynomial, Theorem 5.3.4, Corollary 5.3.5, (5.40) and Proposition 5.3.1 for rooted forests
(Layer 3); exponential structures with denominators and types, Lemma 5.5.3, Theorem 5.5.4,
Corollary 5.5.5 and the r-partitions (Layer 4); components of line-sum matrices,
Proposition 5.5.8, Corollary 5.5.9, Proposition 5.5.10 and Corollary 5.5.11 (Layer 5).

Left to named roadmaps:
- The lattice structure of `Finpartition`, its isomorphism with `Setoid`, the grading of the
  partition lattice by number of blocks and its upper and lower intervals belong to
  GradedPosetsAndGeometricLattices §1.2; gradings
  and maximal chains of graded posets to its §1.1.
- The Möbius function of the partition lattice belongs to MobiusFunctionsOfLattices §4.1, which
  takes its interval decomposition from §1.1; §2.3 recovers `μ(⊥, ⊤)` as a corollary of
  Theorem 5.1.11.
- The exponential generating function, the exponential formula, the derivative form, the
  calculus of exponential generating functions, the recurrences from `E_h = exp E_f` and the
  permutations weighted by cycle lengths (EC2 Propositions 5.1.3, 5.1.7, 5.1.15, Corollaries 5.1.6,
  5.1.8, 5.1.9) belong to ExponentialFormulaAndLabelledStructures; the products of exponential
  generating functions (Proposition 5.1.1) and the compositional formula (Theorem 5.1.4) to
  SymbolicMethodAndCombinatorialClasses §§1.2, 4.5.
- Set partitions by block type, `Multiset.bell`, belong to BellPolynomialsAndRiordanArrays §4.2.
- Lagrange inversion (EC2 §5.4) and the tree function belong to FormalLagrangeInversion, with the
  counts of rooted forests with prescribed roots (Proposition 5.3.2(a)–(c)) in its §7.3; Cayley's
  formula (Proposition 5.3.2(d)) belongs to SpanningTreesAndShortestPaths §5.2; rooted forests as
  edge sets and the rooted-forest theorem to LaplacianSpectraAndSpanningTrees §§2.1–2.2.
- Plane trees and forests, Łukasiewicz words, the preorder code and the count of plane forests by
  type (EC2 Lemma 5.3.9, Theorem 5.3.10) belong to BienaymeGaltonWatsonTrees §§1.1, 2.1, 2.6; the
  cycle lemma (Example 5.3.8, Lemma 5.3.7) to its §2.4 and FormalLagrangeInversion §5.1; very pure
  monoids (Lemma 5.3.6) to TransferMatrixMethod.
- Oriented trees, the directed matrix-tree theorem, the BEST theorem, their eigenvalue forms and
  de Bruijn sequences (EC2 §5.6) belong to DirectedMatrixTreeAndBEST; the undirected eigenvalue
  form for simple graphs to LaplacianSpectraAndSpanningTrees §2.3.
- Magic squares and `H_n(r)` belong to QuasipolynomialsAndEhrhartTheory §8.1, and their polynomiality to its §8.3.

Outside this roadmap: the applications of the exponential formula in EC2 §5.2 beyond those of
ExponentialFormulaAndLabelledStructures; species; exponential structures other than the partition
lattices and the r-partitions; q-analogues of the partition lattice; the book's exercises.

## Exact supplier contracts

### From Mathlib

- `Finpartition` with its partial order, `⊥`, `⊤`, `Finpartition.ofSetoid`, `Finpartition.map`,
  its `Fintype` instance (`Mathlib/Order/Partition/Finpartition.lean`); `Setoid`, `Setoid.ker`,
  `Setoid.classes`, `Setoid.correspondence`.
- `IncidenceAlgebra`, `IncidenceAlgebra.zeta`, `IncidenceAlgebra.mu`, `IncidenceAlgebra.mu_mul_zeta`
  (`Mathlib/Combinatorics/Enumerative/IncidenceAlgebra.lean`); `Fintype.toLocallyFiniteOrder`.
- `OrderIso`, `IsMin`, `IsMaxChain`, `Set.pi_univ_Icc`, `Nat.Partition`, `Nat.multinomial`.
- `PowerSeries.subst`, `PowerSeries.HasSubst.of_constantCoeff_zero'`,
  `PowerSeries.subst_comp_subst_apply`, `PowerSeries.subst_X`, `PowerSeries.X_subst`,
  `PowerSeries.substInvOfIsUnit` (`Mathlib/RingTheory/PowerSeries/Substitution.lean`);
  `PowerSeries.exp`; `PowerSeries.log`, `PowerSeries.subst_log_exp_sub_one`
  (`Mathlib/RingTheory/PowerSeries/Log.lean`); `PowerSeries.binomialSeries`,
  `PowerSeries.binomialSeries_add` (`Mathlib/RingTheory/PowerSeries/Binomial.lean`);
  `PowerSeries.rescale`.
- `MvPolynomial`, `Matrix.det_one_add_replicateCol_mul_replicateRow`,
  `Finset.sum_pow_eq_sum_piAntidiag`.
- `SimpleGraph.fromEdgeSet`, `SimpleGraph.IsTree`, `SimpleGraph.ConnectedComponent`.
- `Equiv.Perm.permMatrix`, `Equiv.Perm.card_of_cycleType_singleton`, `doublyStochastic`,
  `exists_eq_sum_perm_of_mem_doublyStochastic` (`Mathlib/Analysis/Convex/Birkhoff.lean`).

Mathlib's `Finpartition` is a `SemilatticeInf` with `⊥` and `⊤` but not a lattice; the open
pull request #46395 makes it one, and GradedPosetsAndGeometricLattices §1.2 builds that
instance in its shape. Mathlib has no bundled monoid of substitutions, no multiplicative
functions on partition lattices and no exponential structures.

### From Tau Ceti

- `TauCeti/Combinatorics/Digraph/Arborescence.lean`: `TauCeti.IsArborescence r p` (`p r = r` and
  every vertex reaches `r` under `p`), `TauCeti.arborescenceSum`.
- `TauCeti/Combinatorics/WeightedDigraph/MatrixTree.lean`: `TauCeti.det_submatrix_outLaplacian`
  (the principal minor of the out-degree Laplacian at `r` is the arborescence sum at `r`), with
  `TauCeti.outLaplacian` (`WeightedDigraph/OutLaplacian.lean`).
- `TauCeti/Combinatorics/SimpleGraph/RootedForest.lean`: `SimpleGraph.rootedForests G R`,
  `SimpleGraph.spanningTrees G`, `SimpleGraph.mem_rootedForests`,
  `SimpleGraph.rootedForests_singleton`.
- `TauCeti/RingTheory/PowerSeries/Coordinate/Basic.lean`: `TauCeti.FormalCoordinate R` with
  `φ * ψ = φ(ψ)`, `TauCeti.FormalCoordinate.toPowerSeries_mul`.
- `TauCeti/Order/Grade.lean`: `Pi.gradeMinOrder`.

### From GradedPosetsAndGeometricLattices

Section 1.1 supplies gradings of finite posets by `GradeMinOrder ℕ` and the count of the elements
of maximal chains of intervals by grades (`ncard_eq_of_isMaxChain_Icc`). Section 1.2 supplies
`Lattice (Finpartition s)`, the order isomorphism `Finpartition (univ : Finset α) ≃o Setoid α`
for finite `α` (`Finpartition.orderIsoSetoid`), the grading of `Π(s)` with
`grade σ = #s − #σ`, and the intervals `Finpartition.orderIsoIci`
(`Set.Ici P ≃o Finpartition (univ : Finset P.parts)`) and `Finpartition.orderIsoIic`
(`Set.Iic P ≃o ((B : P.parts) → Finpartition B)`).

### From ExponentialFormulaAndLabelledStructures

Section 1.1 supplies `egf` and the exponential formula with its `k`-block form.

### From SymbolicMethodAndCombinatorialClasses

Section 4.5 supplies the compositional formula: for `g(0) = 0`,
`h(n) = ∑_π f(#π) ∏_{B ∈ π} g(#B)` over the partitions of `Fin n` has
`egf h = (egf f).subst (egf g)`.

### From BellPolynomialsAndRiordanArrays

Section 4.2 supplies `Finpartition.card_filter_map_card_parts_eq_bell`: for a multiset `m` of
positive integers with sum `#s`, the partitions of `s` with block type `m` number
`Multiset.bell m`, that is `n!/∏_i (i!)^{a_i} a_i!`.

### From FormalLagrangeInversion

Section 4.1 supplies the reversion statement (`lagrangeSolution_eq_substInvOfIsUnit`); §7.2 the
tree function with `T = X e^T`; §7.3 the counts of `rootedForests ⊤ R` on `Fin n`. All three are
used only in prose corollaries of §§3.1 and 3.3.

### From SpanningTreesAndShortestPaths

Section 5.2 supplies Cayley's formula `card_isTree`: a nonempty finite type with `n` elements
carries `n^{n−2}` trees.

### From QuasipolynomialsAndEhrhartTheory

Section 8.1 supplies the magic squares of size `n` and line sum `r`, the `n × n` matrices over
`ℕ` with all row and column sums `r`, their finiteness, and their number `H_n(r)`
(`magicCount n r`).

## Provenance

The table maps sections to the files of the Axiom formalization where a proof of the same
mathematics can be read. It is a reading aid: Axiom's definitions are not prescriptive, and
several differ from the conventions above (Axiom indexes rooted forests by a bespoke structure,
types of line-sum matrices by functions `Fin n → ℕ`, chooses the type of an element by
`Classical.choose` with a fallback value, and states Theorem 5.1.11 as a bijection with a separate
multiplicativity equation).

| Section | Axiom files (under `EnumerativeCombinatorics/`) |
|---|---|
| 1.1 | `ExponentialFormula/PartitionLatticeInterval.lean`, `ExponentialFormula/ExponentialStructure.lean` |
| 1.2, 1.3 | `ExponentialFormula/ExponentialStructureType.lean`, `ExponentialFormula/PartitionLatticeRank.lean` |
| 2.1–2.3 | `ExponentialFormula/MultiplicativeFunction.lean`, `PowerSeries/CompositionalInverse.lean` |
| 3.1 | `Tree/PlantedForest.lean`, `Tree/PlantedForestGraph.lean`, `Tree/LabeledTree.lean`, `Tree/PlantedForestCount.lean` |
| 3.2 | `Tree/PlantedForestDegree.lean`, `Tree/DegreeSequence.lean` |
| 3.3 | `Tree/RootedTreeEGF.lean`, `Tree/PlantedForestRecursion.lean` |
| 4.1, 4.2 | `ExponentialFormula/ExponentialStructure.lean`, `ExponentialFormula/ExponentialStructureType.lean`, `ExponentialFormula/ExponentialStructureFormula.lean`, `Counting/SetPartitionBlockType.lean` |
| 4.3 | `ExponentialFormula/RPartition.lean`, `ExponentialFormula/RPartitionBasic.lean` |
| 5.1, 5.2 | `ExponentialFormula/LineSumComponent.lean`, `ExponentialFormula/LineSumIrreducible.lean` |
| 5.3 | `ExponentialFormula/LineSumTwo.lean`, `PowerSeries/ExpSubst.lean` |

## References

- R. P. Stanley, *Enumerative Combinatorics*, vol. 2, Cambridge University Press, 1999. Chapter 5:
  §5.1 ((5.11), Lemma 5.1.10, Theorem 5.1.11, Proposition 5.1.12), §5.3 (Proposition 5.3.1,
  Proposition 5.3.2(e), Theorem 5.3.4, Corollary 5.3.5), §5.5 (Definition 5.5.1, Example 5.5.2(d),
  Lemma 5.5.3, Theorem 5.5.4, Corollary 5.5.5, Propositions 5.5.8 and 5.5.10, Corollaries 5.5.9 and
  5.5.11).
- R. P. Stanley, *Enumerative Combinatorics*, vol. 1, 2nd ed., Cambridge University Press, 2012.
  Example 3.10.4.
- R. P. Stanley, *Exponential structures*, Stud. Appl. Math. 59 (1978), 73–82.
- R. P. Stanley's *Enumerative Combinatorics* formalized in Lean 4 by Axiom Math,
  https://github.com/AxiomMath/EnumerativeCombinatorics, commit `21382f1`, Apache-2.0; blueprint at
  https://enumerativecombinatorics.axiommath.ai/blueprint.html.
- Page numbers for EC1 refer to the author's version of 15 July 2011 (https://math.mit.edu/~rstan/ec/),
  whose theorem and equation numbers agree with the printed second edition; page numbers for EC2
  refer to the 1999 printing.
