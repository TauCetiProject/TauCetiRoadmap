# Roadmap: weakly compact cardinals, trees and reflection

**Summary.** An uncountable cardinal `κ` is *weakly compact* when `κ → (κ)²₂`: every colouring of
the two-element subsets of a set of size `κ` by two colours has a homogeneous set of size `κ`. The
roadmap proves the classical combinatorial theory of these cardinals, keeping the partition
relation as the one definition throughout.

The first headline is the theorem of Erdős and Tarski: for uncountable `κ` the following are
equivalent. (i) `κ` is weakly compact. (ii) `κ` is inaccessible and every linear order of size `κ`
contains an increasing or a decreasing sequence of length `κ`. (iii) `κ` is inaccessible and every
`κ`-tree, a tree of height `κ` whose levels have fewer than `κ` nodes, has a branch of length
`κ`, an increasing sequence of nodes with one node on each level. (iv)
`κ → (κ)²` with `μ` colours holds for every `μ < κ`. The strong limit part of inaccessibility comes
out of Sierpiński's theorem that `2^λ → (λ⁺)²₂` fails for every infinite `λ`, proved here from the
fact that the lexicographic order on binary sequences of length `λ` has no increasing or decreasing
sequence of length `λ⁺`.

The second headline is reflection: if `κ` is weakly compact, every stationary subset of `κ` is
stationary below some uncountable regular `λ < κ`. Consequently a weakly compact cardinal is
Mahlo, the Mahlo cardinals below it form a stationary set, and the least Mahlo cardinal is not
weakly compact. The third headline is that every `Π¹₁`-indescribable cardinal is weakly compact:
a second-order statement about `(V_κ, ∈, A)` of the form "for all subsets `X`, φ" that holds at
`κ` holds at some smaller level `V_α`. On the way, every cardinal that is not inaccessible is
described by a first-order sentence.

The roadmap builds on MeasurableCardinalsAndUltrapowers, whose Mahlo cardinals it uses and whose
Ramsey cardinals give an example (a measurable cardinal is weakly compact), and on Tau Ceti's
partition relation and model theory of sets. It complements HanfNumbers, which keeps the positive
partition calculus and leaves Sierpiński's relation out.

Layer 0 proves Sierpiński's negative partition relation. Layer 1 defines trees, the tree property
and the linear-order property and proves the equivalence. Layer 2 proves reflection of stationary
sets and the Mahlo consequences. Layer 3 treats describability and `Π¹₁`-indescribability.

## Conventions

- Cardinals are `Cardinal.{u}`; `κ`, `λ`, `μ` denote cardinals and `λ⁺` is `Order.succ λ`. Every
  linear order, tree and colour type lives in `Type u`.
- **Partition relation.** `κ → (λ)² with μ colours` is Tau Ceti's `Cardinal.PartitionRel κ λ 2 μ`:
  for every linear order `J` with `#J = κ`, every type `D` with `#D ≤ μ` and every colouring of
  the increasing pairs of `J` by `D`, some `H` with `λ ≤ #H` is homogeneous
  (`TauCeti.IsHomogeneousOn`). `κ → (κ)²₂` is `Cardinal.PartitionRel κ κ 2 2`. For `μ = 0` and an
  infinite `κ` the relation holds vacuously, since no colouring of a nonempty set of pairs takes
  values in an empty type.
- **Weakly compact** means `ℵ₀ < κ` and `κ → (κ)²₂`; this is the definition (`IsWeaklyCompact`).
  Inaccessibility is the theorem §1.2, not part of the definition. Inaccessible is Mathlib's
  `Cardinal.IsInaccessible` (uncountable, regular, strong limit).
- **Sequences.** A sequence of length `κ` in a linear order `L` is a map from `κ.ord.ToType`, the
  well-order of type `κ.ord`. For a well-ordered type `ι`, `Lex (ι → Bool)` is the lexicographic
  order: `f < g` when `f` and `g` differ and `f i < g i` at the least `i` where they differ.
- **Trees.** A tree is a partial order with well-founded `<` in which the predecessors of each node
  form a chain. The height of a node is its rank for `<`, which is the order type of its set of
  predecessors. A `κ`-tree is a tree whose nodes all have height `< κ`, which has a node of every
  height `< κ`, and in which each node's level (the nodes of the same height) has fewer than `κ`
  elements. A branch of length `κ` in a tree is a strictly monotone map from `κ.ord.ToType`
  whose term at `i` has height `i`. For `κ = 0` the only `κ`-trees are empty, and the empty map is
  a branch of length `0`, which gives the tree property at `0`.
- **Tree property, linear-order property.** `κ` has the tree property when every `κ`-tree has a
  branch of length `κ`; it has the linear-order property when every linear order of
  cardinality `κ` admits a strictly monotone or a strictly antitone sequence of length `κ`. Neither
  definition requires `κ` to be infinite.
- **Clubs and stationary sets** are Mathlib's `IsClub` and `IsStationary` on a linear order. A
  subset of `κ` is a `Set κ.ord.ToType`; an element `a` is read as the ordinal
  `(Ordinal.ToType.toOrd a : Ordinal)`. For `S ⊆ κ.ord.ToType` and `a` in it, "`S ∩ a` is
  stationary in `a`" means `IsStationary` of `{x : Set.Iio a | x ∈ S}` in the order `Set.Iio a`.
  When `κ` is regular, `κ.ord.ToType` is a regular cardinal order: its order type is `κ.ord` and
  its cofinality is `κ.ord.cof = κ`. When `κ` is regular and uncountable, Fodor's lemma
  (`exists_isStationary_preimage_singleton`) applies to it. At `κ = ℵ₀` it fails: the stationary
  subsets of `ω` are the cofinite ones, and `n ↦ n − 1` (with `0 ↦ 0`) is regressive on the
  stationary set of `n ≥ 1` with every fibre of at most two points.
- **Mahlo.** `IsMahlo κ` is the definition of MeasurableCardinalsAndUltrapowers §1.3: `κ` is
  inaccessible and the set of `a : κ.ord.ToType` whose ordinal is `c.ord` for a regular cardinal
  `c` is stationary. `Suggested.lean` restates that definition so that §2.3 can be stated.
- **Levels of the universe.** `V_α` is Mathlib's `ZFSet.vonNeumann α`. An expansion `(V_α, ∈, A, X)`
  with `A X : Set ZFSet.{u}` is a structure for the language `levelLang` with the binary relation
  symbol `∈` and two unary symbols, read as membership in `A` and in `X`; only `A ∩ V_α` and
  `X ∩ V_α` matter. A `Π¹₁` statement about `(V_α, ∈, A)` is "for every `X`, `(V_α, ∈, A, X) ⊨ φ`"
  for a first-order sentence `φ` of this language.
- **Homes.** `TauCeti/SetTheory/Cardinal/Partition/` for Layer 0 and
  `TauCeti/SetTheory/Cardinal/WeaklyCompact/` for Layers 1 to 3.

## Layer 0: Sierpiński's negative partition relation

### 0.1 Long monotone sequences in lexicographic powers

Let `κ` be an infinite cardinal and `ι` a well-ordered type with `#ι ≤ κ`. Then no map from
`(Order.succ κ).ord.ToType`, the well-order of type `κ⁺`, to `Lex (ι → Bool)` is strictly monotone,
and none is strictly antitone (`not_strictMono_and_not_strictAnti`; Monk, Theorem 21.5, stated there
for `ι = κ`).

*Needs:* Mathlib `Pi.Lex.linearOrder`, `Cardinal.isRegular_succ`, `Cardinal.mk_ord_toType`.

**Checks.**

- The infinite hypothesis is needed: for `κ = 1`, `ι = Fin 1` and the two-element order
  `(Order.succ 1).ord.ToType`, the map sending the smaller element to the constant `false`
  function and the larger to the constant `true` function is strictly monotone.
- For `ι = ℕ` the sequence `fₙ = ` indicator of `{0, …, n − 1}` is strictly increasing in
  `Lex (ℕ → Bool)`: `fₙ` and `fₙ₊₁` first differ at `n`, where `fₙ n = false < true = fₙ₊₁ n`. So
  sequences of length `ω` exist, and the theorem forbids length `ω₁`.

Route (Monk's argument, checked). Suppose `f` is strictly monotone; the antitone case is the same
argument applied to `i ↦ !f(α) i`, since negating every coordinate reverses the lexicographic order.
Call a pair `(γ, Γ)`, with `γ` an initial segment of `ι` (or `ι` itself) and `Γ` a set of
indices of cardinality `κ⁺`, *good* if the restrictions `f(α)↾γ` are strictly increasing on
`Γ`. `(ι, univ)` is good. Given a good `(γ, Γ)`, the set `Γ` has no largest element; for `α ∈ Γ`
let `α'` be the next element of `Γ` and `δ(α)` the first coordinate where `f(α)↾γ` and
`f(α')↾γ` differ, so `δ(α) ∈ γ`. There are at most `κ` values of `δ` and `κ⁺` is regular, so
`δ = δ₀` on a set `Δ ⊆ Γ` of cardinality `κ⁺`. Then `(δ₀, Δ)` is good: if `α < β` in `Δ` and
`f(α)↾δ₀ = f(β)↾δ₀`, then `f(α')(δ₀) = true`, `f(β)(δ₀) = false`, `α' ≤ β` and
`f(α')↾δ₀ = f(α)↾δ₀ = f(β)↾δ₀`, so `f(β)↾γ < f(α')↾γ ≤ f(β)↾γ`, a contradiction; and the
restrictions to `δ₀` are weakly increasing, hence strictly. So every good pair yields a good pair
with a strictly smaller segment, contradicting well-foundedness of `ι`.

### 0.2 Sierpiński's theorem

For every infinite cardinal `λ`, `2^λ → (λ⁺)²₂` fails: `¬ Cardinal.PartitionRel (2 ^ λ) λ⁺ 2 2`
(`not_partitionRel_two_power`; Monk, Theorem 24.5; Sierpiński 1933 proves `ℵ₁ ↛ (ℵ₁)²₂`).

- By `Cardinal.PartitionRel.mono` and `λ⁺ ≤ 2 ^ λ`, also `λ⁺ → (λ⁺)²₂` fails (Monk,
  Corollary 24.6): no uncountable successor cardinal is weakly compact.

*Needs:* §0.1; Tau Ceti `Cardinal.PartitionRel`, `Cardinal.partitionRel_iff_of_mk_eq`.

**Checks.**

- The bound is sharp: Tau Ceti's Erdős–Rado theorem `Cardinal.erdos_rado` at `n = 1`, with
  `Cardinal.iteratedTwoPow λ 1 = 2 ^ λ`, gives `PartitionRel (2 ^ λ)⁺ λ⁺ 2 λ`, so one cardinal
  higher even `λ` colours admit homogeneous sets of size `λ⁺`.
- At `λ = ℵ₀` the statement is `2^ℵ₀ ↛ (ℵ₁)²₂`. Sierpiński's colouring of a set of reals indexed
  by ordinals compares the order of the indices with the order of the reals; a homogeneous set of
  size `ℵ₁` would be an uncountable well-ordered or conversely well-ordered set of reals, which
  does not exist because distinct consecutive elements enclose distinct rationals.

Route. By `Cardinal.partitionRel_iff_of_mk_eq` it suffices to colour the increasing pairs of
`J = (2 ^ λ).ord.ToType`. Fix a bijection `e` from `J` onto `λ.ord.ToType → Bool` and colour
`a < b` by whether `e a < e b` in `Lex`. A homogeneous `H` with `λ⁺ ≤ #H` is well-ordered by the
order of `J`, so it has an initial part of order type `(λ⁺).ord`; along it `e` is strictly
monotone or strictly antitone into `Lex (λ.ord.ToType → Bool)`, contradicting §0.1 with
`ι = λ.ord.ToType`.

### Dependencies

§0.1 uses Mathlib only; §0.2 uses §0.1 and Tau Ceti.

## Layer 1: trees, linear orders and the equivalence

### 1.1 Trees and the two properties

Define, for `T : Type u` with a partial order whose `<` is well-founded:

- `height x`, the rank of `x` for `<` (Mathlib `WellFounded.rank`);
- `IsKappaTree κ T`: the predecessors of every node form a chain, every node has height `< κ.ord`,
  every ordinal `< κ.ord` is the height of a node, and for every node `x` fewer than `κ` nodes have
  the height of `x`;
- `HasTreeProperty κ`: every `κ`-tree `T : Type u` has a branch of length `κ`, a strictly
  monotone `b : κ.ord.ToType → T` with `height (b i) = i` for every `i`;
- `HasLinearOrderProperty κ`: every linear order `L : Type u` with `#L = κ` admits a map
  `κ.ord.ToType → L` that is strictly monotone or strictly antitone;
- `IsWeaklyCompact κ`: `ℵ₀ < κ` and `Cardinal.PartitionRel κ κ 2 2`.

API (proved here): in a `κ`-tree every chain has cardinality at most `κ` (its nodes have distinct
heights), a chain of cardinality `κ` has nodes of arbitrarily large height below `κ`, and its
downward closure is a chain meeting every level; the height of a node is the order type of its
predecessors, and a node of height `β` has exactly one predecessor of each height `< β`. Hence a
`κ`-tree has a branch of length `κ` exactly when it has a chain of cardinality `κ`, for every `κ`:
a branch is injective and its range is such a chain; conversely, the downward closure of such a
chain meets each level below `κ` in exactly one node, and listing these nodes by height is a
branch.

*Needs:* Mathlib `WellFounded.rank`, `IsChain`, `Cardinal.ord`, `Ordinal.ToType`; Tau Ceti
`Cardinal.PartitionRel`.

**Checks.**

- `ℵ₀` has the tree property (Kőnig's lemma; Monk, Theorem 22.1) and `ℵ₀ → (ℵ₀)²₂` holds (Ramsey's
  theorem), yet `ℵ₀` is not weakly compact: the clause `ℵ₀ < κ` is what excludes it.
- `ℵ₁` fails the tree property: an Aronszajn tree is an `ℵ₁`-tree with no uncountable chain (Monk,
  Theorem 22.3), while the range of a branch of length `ℵ₁` is an uncountable chain.
- A singular cardinal fails the tree property. For `κ = ℵ_ω` take a root `r` and, above it, disjoint
  chains `{(n, β) : β < ω_n}` for `n < ω`, with `r < (n, β)` and `(n, β) < (n, β')` for `β < β'`.
  The node `(n, β)` has height `1 + β`; heights `< ω_ω` all occur; the level of height `1 + β` has
  at most `ℵ₀` nodes; and every chain lies in `{r}` together with one of these chains, so has
  cardinality at most `ℵ_n < ℵ_ω`, while the range of a branch of length `ℵ_ω` has cardinality
  `ℵ_ω` (Monk, Theorem 22.2).
- The level condition matters: the tree with a root and, for each `n ≥ 1`, a chain of `n` nodes
  above it has all heights finite, a node of every finite height and no infinite chain, hence no
  branch of length `ω`. It is not an `ℵ₀`-tree, because the level of height `1` is infinite;
  without the level condition `ℵ₀` would fail the tree property, contradicting Kőnig's lemma.
- `ℵ₁` fails the linear-order property: in a set of `ℵ₁` reals with the real order, a strictly
  monotone or strictly antitone `ω₁`-sequence would give `ℵ₁` disjoint open intervals between
  consecutive terms, each containing a different rational.

### 1.2 Weakly compact cardinals are inaccessible

If `ℵ₀ < κ` and `κ → (κ)²₂`, then `κ` is inaccessible (`IsWeaklyCompact.isInaccessible`; Monk,
Theorem 26.7, first part of (i)⇒(ii)).

*Needs:* §§0.2, 1.1; Mathlib `Cardinal.IsInaccessible`, `Cardinal.IsRegular`,
`Cardinal.IsStrongLimit`; Tau Ceti `Cardinal.PartitionRel.mono`.

**Checks.**

- `ℵ_ω` is not weakly compact: split `ω_ω` into the pieces `ω_0` and `[ω_n, ω_{n+1})` for `n < ω`,
  and colour a pair `0` when both points lie in one piece. A homogeneous set of colour `0` lies in
  one piece, of size at most `ℵ_{n+1}`; one of colour `1` meets each piece at most once, so it is
  countable.
- `ℵ₁` is regular but `2^ℵ₀ ≥ ℵ₁`, so it is not a strong limit: §0.2 at `λ = ℵ₀` is the obstruction.

Route. Regularity: if `κ` is the union of fewer than `κ` disjoint pieces each of size `< κ`,
colour a pair by whether its points share a piece; a homogeneous set of size `κ` of the first
colour lies in one piece, and of the second colour injects into the index set. Strong limit: if
`λ < κ ≤ 2^λ`, then `λ` is infinite because `κ` is uncountable, and `λ⁺ ≤ κ`. Restrict a colouring
of `2^λ` with no homogeneous set of size `λ⁺` (§0.2) to a subset of size `κ`; a homogeneous set of
size `κ` for the restriction contains one of size `λ⁺`.

### 1.3 The partition relation gives the linear-order property

If `κ → (κ)²₂`, then `κ` has the linear-order property (`hasLinearOrderProperty_of_partitionRel`;
Monk, Theorem 26.7, second part of (i)⇒(ii), stated there for weakly compact `κ`; the argument uses
only the partition relation).

*Needs:* §1.1; Tau Ceti `Cardinal.PartitionRel`.

**Checks.**

- At `κ = ℵ₀` Ramsey's theorem gives: every infinite linear order contains a strictly increasing or
  strictly decreasing `ω`-sequence.
- At `κ = ℵ₁` both sides fail: the relation by §0.2, the property by the set of reals of §1.1.

Route. Let `L` have cardinality `κ` and fix a well-order `≺` of `L`, of type `κ.ord`. Colour a
`≺`-increasing pair `a ≺ b` by whether `a < b`. A homogeneous set `H` of cardinality `κ` is
well-ordered by `<` (first colour) or by `>` (second colour), in either case with order type at
least `κ.ord`, so its initial part of type `κ.ord` is the required sequence.

### 1.4 The linear-order property gives the tree property

If `κ` is regular and has the linear-order property, then `κ` has the tree property
(`hasTreeProperty_of_hasLinearOrderProperty`; Monk, Lemma 26.6).

*Needs:* §1.1; Mathlib `Cardinal.IsRegular`.

Route. Let `T` be a `κ`-tree; for a node `x` and `α ≤ height x` let `xα` be its predecessor of
height `α` (`x` itself at `α = height x`). For incomparable `x, y` let `χ(x, y)` be the least `α`
with `xα ≠ yα`. Fix a well-order `≺` of `T` and put `x ⊏ y` when `x < y`, or `x, y` are
incomparable and `xχ ≺ yχ` with `χ = χ(x, y)`. This is a linear order. Transitivity of
`x ⊏ y ⊏ z` splits into the cases `x < y < z`; `x < y` with `y, z` incomparable (according as
`height x < χ(y, z)` or not); `x, y` incomparable with `y < z`; and `x, y` and `y, z` both
incomparable, with `χ(y, z)` less than, equal to or greater than `χ(x, y)`. In each case one first
shows that `x` and `z` are incomparable or `x < z`, then that `χ(x, z)` is the smaller of the two
indices involved. Key property: if `t < x`, `t < y` and `x ⊏ a ⊏ y`, then `t < a`. Otherwise `a`
is incomparable with `t`, hence with `x` and `y` (a node below `x` is comparable with `t`, and
`x < a` gives `t < a`); then `χ(a, x) = χ(a, t) = χ(a, y)` and `x`, `y` agree there, so `x` and
`y` lie on the same side of `a`.

By the linear-order property there is a `⊏`-increasing or `⊏`-decreasing `κ`-sequence with range
`R`. In the increasing case let `B` be the set of nodes `t` such that, for some `x ∈ R`, `t ≤ a`
for every `a ∈ R` with `x ⊑ a`. Two elements of `B` lie below a common element of `R`, so `B` is a
chain. For `α < κ`, fewer than `κ` nodes have height `< α` (regularity), so the elements of `R`
of height `≥ α` form a set of size `κ`, covered by the fewer than `κ` sets `R_t = {x ∈ R : t ≤ x}`
with `height t = α`; one `R_t` has size `κ` and is cofinal in `R`, and the key property, applied
to elements of `R_t` other than `t`, puts `t` in `B`. So the chain `B` meets every level below
`κ`, each in exactly one node, and listing these nodes by height is a branch of length `κ`. The
decreasing case is symmetric.

### 1.5 The tree property gives the partition relation with fewer than `κ` colours

If `κ` is inaccessible and has the tree property, then `κ → (κ)²` with `μ` colours for every
`μ < κ` (`partitionRel_of_hasTreeProperty`; Monk, Theorem 26.7, (iii)⇒(iv), stated there for
`1 < μ < κ`).

*Needs:* §1.1; Mathlib `Cardinal.IsInaccessible`; Tau Ceti `Cardinal.PartitionRel`,
`Cardinal.partitionRel_iff_of_mk_eq`.

**Checks.**

- For `μ = 0` and `μ = 1` the conclusion holds for every infinite `κ`, without the tree property:
  there is no colouring by an empty type, and a colouring by a one-element type is constant.

Route. Colour the increasing pairs of `κ.ord.ToType` by `F` with values in a type of size `μ < κ`.
Build by recursion on `α < κ` partial sequences `t_α`, each defined on an ordinal: `t_α` is the
longest sequence `s` such that for every `ξ` in its domain, `s↾ξ = t_β` for some (necessarily
unique) `β < α` and `s(ξ) = F{β, α}`. The `t_α` are distinct, `{t_α}` is closed under restriction,
the domain of `t_α` has cardinality at most `|α|`, and the set of `t_α` with domain `ξ` has
cardinality at most `μ^{|ξ|} < κ` because `κ` is a strong limit. Ordered by extension they form a
`κ`-tree, and `t_β ⊊ t_α` implies `β < α` and `F{β, α} = t_α(dom t_β)`. The tree property gives a
branch of length `κ`; its range `B` is a chain with a node of every height. For each colour `ξ`, the
set `H_ξ` of `α` with `t_α ∈ B` and `t_α` extended by `ξ` in `B` is homogeneous of colour `ξ`; these
fewer than `κ` sets cover the `κ` indices of `B`, so one has size `κ` by regularity.

### 1.6 The Erdős–Tarski equivalence

For uncountable `κ` the following are equivalent (`tfae_isWeaklyCompact`; Monk, Theorem 26.7):
`κ` is weakly compact; `κ` is inaccessible and has the linear-order property; `κ` is inaccessible
and has the tree property; `κ → (κ)²` with `μ` colours for every `μ < κ`.

- §1.2 derives inaccessibility from the partition relation; §1.3 uses neither regularity nor the
  strong limit property, §1.4 uses regularity only, and §1.5 uses regularity and the strong limit
  property, the latter to bound the levels of its tree.

*Needs:* §§1.2–1.5.

Route. §§1.2–1.3 give the first implication, §1.4 the second (an inaccessible cardinal is
regular), §1.5 the third, and the fourth statement at `μ = 2 < κ` is the first.

### Examples

A measurable cardinal is weakly compact. MeasurableCardinalsAndUltrapowers §1.2 defines a
measurable cardinal as uncountable (`IsMeasurable`), and its §1.4 proves that a measurable cardinal
is Ramsey (`IsMeasurable.isRamsey`) and that a Ramsey cardinal satisfies
`Cardinal.PartitionRel κ κ n μ` for every `n` and every `μ < κ` (`IsRamsey.partitionRel`); take
`n = μ = 2`, which is `< κ`.

### Dependencies

§1.1 uses Mathlib and Tau Ceti; §1.2 uses §§0.2, 1.1; §§1.3–1.5 use §1.1; §1.6 uses §§1.2–1.5. The
example uses MeasurableCardinalsAndUltrapowers §§1.2, 1.4.

## Layer 2: reflection of stationary sets

### 2.1 Injective regressive functions

Let `A` be a bounded set of infinite cardinals such that for every regular cardinal `μ` the set
of `a : μ.ord.ToType` whose ordinal is `c.ord` for some `c ∈ A` is not stationary. Then some
`f : Cardinal → Ordinal` is injective on `A` with `f c < c.ord` for `c ∈ A`
(`exists_injOn_regressive`; Monk, Lemma 26.9).

*Needs:* Mathlib `IsClub`, `IsStationary`, `Cardinal.IsRegular`, `Set.InjOn`.

**Checks.**

- `A = {ℵ₁}`: the hypothesis holds (at `μ = ℵ₁` the set is empty because `ω₁` is not below
  itself, and for `μ ≠ ℵ₁` the set is empty or bounded), and `f ℵ₁ = ω` works.
- `A = {ℵ_n : n ≥ 1} ∪ {ℵ_ω}` satisfies the hypothesis (for regular `μ` the set is finite or
  countable of order type `≤ ω + 1` inside an uncountable regular `μ`, hence bounded, or empty at
  `μ = ℵ₀`), and `f ℵ_{n+1} = (ℵ_n).ord`, `f ℵ_ω = 0` is injective and regressive on `A`.

Route (Monk's induction on `γ = sup A`, checked). `γ = 0` or `γ = ω`: `A` is empty or `{ℵ₀}`. `γ`
a successor cardinal `ν⁺`: then `γ ∈ A` (a successor cardinal that is a supremum of cardinals is
attained), use the induction hypothesis on `A \ {γ}` and send `γ` to `ν.ord`. `γ` singular: fix a
continuous increasing sequence `(μ_ξ)_{ξ < cf γ}` of cardinals cofinal in `γ` with `cf γ < μ₀`,
and functions `g_ξ` for `A ∩ μ_ξ` by induction. Below `μ₀` use `g₀ + 1` (or `g₀ + 2` when
`cf γ = ω`); on `(μ_ξ, μ_{ξ+1})` use `μ_ξ + g_{ξ+1} + 1`; send `μ_ξ` to a nonzero limit ordinal
`ν_ξ < cf γ` chosen injectively (when `cf γ = ω`, send `μ₀` to `1` and `μ_{ξ+1}` to `μ_ξ`); send `γ` to `0`.
The value ranges are pairwise disjoint and each value is below its argument because an infinite
cardinal is closed under ordinal addition. `γ` regular and a limit: by hypothesis a club `C` of
`γ`, which may be taken to consist of infinite ordinals, misses `A`; enumerate it as `(μ_ξ)` and
proceed as in the singular case on the intervals `(μ_ξ, μ_{ξ+1})`, which cover `A ∩ γ \ μ₀`
because `C` is closed.

### 2.2 Reflection at a weakly compact cardinal

If `κ` is weakly compact and `S ⊆ κ.ord.ToType` is stationary, then for some `a` whose ordinal is
`c.ord` for an uncountable regular cardinal `c`, the set `S ∩ a` is stationary in `a`
(`IsWeaklyCompact.exists_isStationary_inter`; Monk, Lemma 26.10, with the reflecting cardinal
made uncountable here).

*Needs:* §§1.2, 1.6, 2.1; Mathlib `IsClub`, `IsStationary`,
`exists_isStationary_preimage_singleton`, `IsRegularCardinalOrder`.

**Checks.**

- At `κ = ℵ₁`, which is not weakly compact, reflection fails for `S = Set.univ`, which is
  stationary: there is no uncountable regular cardinal below `ℵ₁`.
- Allowing `c = ℵ₀` would make the statement trivial for many `S`: a subset of `ω` is stationary in
  `ω` exactly when its complement is finite, since every unbounded subset of `ω` is a club.

Route. Replace `S` by its intersection with the club of uncountable cardinals below `κ`; it stays
stationary and `S ∩ ω = ∅` is not stationary in `ω`. Suppose `S ∩ a` is nonstationary in `a` for
every regular `a < κ`. Enumerate `S` increasingly as `(λ_η)_{η < κ}` and let `T` be the tree,
under extension, of the injective sequences `s` on an ordinal `ξ < κ` with `s(η) < λ_η`. Level `ξ`
is nonempty: §2.1 applies to `{λ_η : η < ξ}` (for regular `μ < κ` by assumption, for regular
`μ ≥ κ` because the set is bounded in `μ`), and it has at most `(sup_{η<ξ} λ_η)^{|ξ|} < κ`
elements by §1.2. So `T` is a `κ`-tree; by §1.6 it has a branch of length `κ`, and the union of
its terms is an injective function `F` on `κ` with `F(η) < λ_η`. Reindex it along the
enumeration: put `g(λ_η) = F(η)` and `g(x) = 0` for `x ∉ S`. Then `g` is injective on `S`, since
`η ↦ λ_η` is a bijection onto `S` and `F` is injective, and regressive on `S`, since
`g(λ_η) = F(η) < λ_η`. By Fodor's lemma on `κ.ord.ToType`, a regular cardinal order of
uncountable cofinality, `g` is constant on a stationary, hence unbounded, subset of `S`, which has
two distinct points: a contradiction with injectivity.

### 2.3 Mahlo cardinals below a weakly compact cardinal

If `κ` is weakly compact then `IsMahlo κ` (`IsWeaklyCompact.isMahlo`), and the set of
`a : κ.ord.ToType` whose ordinal is `c.ord` for a Mahlo cardinal `c` is stationary
(`IsWeaklyCompact.isStationary_setOf_isMahlo`; Monk, Theorem 26.11). Consequently a cardinal that
is at most every Mahlo cardinal, in particular the least Mahlo cardinal, is not weakly compact
(`not_isWeaklyCompact_of_forall_isMahlo_le`; Monk, remark after Theorem 26.15).

*Needs:* §§1.2, 2.2; MeasurableCardinalsAndUltrapowers §1.3; Mathlib `IsClub`, `IsStationary`,
`Cardinal.IsInaccessible`.

**Checks.**

- The least inaccessible cardinal, if it exists, is not weakly compact: below a weakly compact
  cardinal the set of Mahlo cardinals is stationary, hence nonempty, and a Mahlo cardinal is
  inaccessible.
- `ℵ₁` is not Mahlo, since it is not a strong limit.

Route. Mahlo: `κ` is inaccessible (§1.2). For a club `C`, apply §2.2 to `C`, stationary because
`κ` is regular and uncountable: a regular `c < κ` has `C ∩ c` stationary, hence unbounded, in
`c`, so `c ∈ C` as `C` is closed. Mahlo cardinals below `κ`: let `R` be the stationary set of
regular cardinals below `κ` and `D` the set of strong limit cardinals below `κ`, a club because
`κ` is inaccessible. For a club `C`, apply §2.2 to `C ∩ D ∩ R`: an uncountable regular `c < κ`
has `C ∩ D ∩ R ∩ c` stationary in `c`. Then `c ∈ C`; `c` is a limit of strong limit cardinals,
hence a strong limit, hence inaccessible; and the regular cardinals below `c` are stationary in
`c`, transported to `c.ord.ToType` along the order isomorphism with `Set.Iio a`. So `c` is Mahlo
(Monk's proof concludes only that the regular cardinals below `c` are stationary; the set `D`
supplies the strong limit property). The last statement: a weakly compact `κ` has a Mahlo
cardinal `c < κ`.

### Dependencies

§2.1 uses Mathlib only; §2.2 uses §§1.2, 1.6, 2.1; §2.3 uses §§1.2, 2.2 and
MeasurableCardinalsAndUltrapowers §1.3.

## Layer 3: describability and `Π¹₁`-indescribability

### 3.1 Cardinals that are not inaccessible are describable

Define the language `levelLang` (relation symbols `∈`, of arity 2, and two of arity 1), the
expansions `(V_α, ∈, A, X)` as `LevelExpansion.Carrier`, and:

- `IsFirstOrderDescribable κ`: for some `A` and some sentence `φ`, `(V_κ, ∈, A, X) ⊨ φ` for every
  `X` and `(V_α, ∈, A, X) ⊭ φ` for every `α < κ.ord` and every `X`;
- `IsPiOneOneIndescribable κ`: for every `A` and every sentence `φ`, if `(V_κ, ∈, A, X) ⊨ φ` for
  every `X`, then some `α < κ.ord` has `(V_α, ∈, A, X) ⊨ φ` for every `X`.

For sentences not mentioning the symbol for `X`, describability is the usual notion (Monk,
before Theorem 26.14), and in general it reduces to it by replacing that symbol by falsity and
taking `X = ∅`. One second-order variable and one parameter give the usual notion with finitely
many of each, for infinite `κ`: code `X₀, …, X_{n−1}` as one `X` of Kuratowski pairs `⟨i, x⟩` with
`x ∈ Xᵢ` and the finite ordinal `i < n` (likewise the parameters into `A`), rewrite `x ∈ Xᵢ` as
"`⟨i, x⟩ ∈ X`" with the pair formula, and add the conjunct "something exists, and every set is a
member of some set". That conjunct holds in `V_α` exactly when `α` is a nonzero limit, and there
`⟨i, x⟩ ∈ V_α` exactly when `x ∈ V_α`, so the coded `X` ranges over all `n`-tuples of subsets of
`V_α` and the rewritten sentence says what the original says. A describable cardinal is not
`Π¹₁`-indescribable. Prove: every cardinal that is
not inaccessible is first-order describable
(`isFirstOrderDescribable_of_not_isInaccessible`; Monk, Theorem 26.14, for infinite `κ`).

API (proved here): the map of languages from Tau Ceti's `FirstOrder.Language.set` to `levelLang`
sending membership to `∈` makes each expansion an expansion of the set `V_α` with
`ZFSet.instStructureCoe`, so a formula of set theory has the same meaning in both (Mathlib
`FirstOrder.Language.LHom.realize_onBoundedFormula`); in particular Tau Ceti's `Δ₀` absoluteness
for transitive sets and its pair formula apply in `(V_α, ∈, A, X)`.

*Needs:* Mathlib `ZFSet.vonNeumann`, `ZFSet.mem_vonNeumann`, `ZFSet.isTransitive_vonNeumann`,
`ZFSet.rank_pair`, `ZFSet.rank_powerset`, `FirstOrder.Language.LHom.realize_onBoundedFormula`,
`Cardinal.IsInaccessible`; Tau Ceti `FirstOrder.Language.set`, `ZFSet.instStructureCoe`,
`FirstOrder.Language.BoundedFormula.IsDeltaZero.realize_val_comp`,
`FirstOrder.Language.set.pairFormula`, `ZFSet.IsTransitive.realize_pairFormula`.

**Checks.**

- `κ = ℵ₀`: the sentence "something exists, and every set is a member of some set" holds in
  `V_ω` and fails in every `V_n`: `V_0` is empty, and in `V_{n+1}` the ordinal `n` belongs to no
  member of `V_{n+1}`.
- `κ = 0` is describable by the true sentence, since no `α < 0` exists.

Route (own proof; Monk's proof is a sketch). `κ = 0`: the true sentence. `κ = n ≥ 1` finite:
`A = {(n − 1).toZFSet}` and `φ` = "some `x` is in `A`", which holds in `V_α` exactly when
`n − 1 < α`. `κ = ℵ₀`: the sentence of the Check. Otherwise `κ` is uncountable and singular, or
`λ < κ ≤ 2^λ` for some `λ < κ`. Choose `D ∈ V_κ` and `f : D → κ` with range unbounded in `κ`:
`D = (cf κ).ord.toZFSet` in the first case, the power set of `λ.ord.toZFSet` with a surjection
onto `κ` in the second. Put `A = {⟨∅, D⟩} ∪ {⟨{∅}, ⟨d, f d⟩⟩ : d ∈ D}` (Kuratowski pairs, ordinals
as sets) and let `φ` say: there is `m` with `⟨∅, m⟩ ∈ A` such that for every `d ∈ m` some `y` has
`⟨{∅}, ⟨d, y⟩⟩ ∈ A`, the pairs written with Tau Ceti's pair formula. In `V_κ`, a limit level, the
pairs exist, so `φ` holds. If `φ` holds in `V_α` with `α < κ`, then by absoluteness of the pair
formula `m = D`, and for each `d ∈ D` the pair `⟨{∅}, ⟨d, f d⟩⟩` is in `V_α`, so its member
`f d` is, and `f d < α`; the range of `f` is then bounded by `α < κ`, a contradiction.

### 3.2 `Π¹₁`-indescribable cardinals are weakly compact

Every `Π¹₁`-indescribable cardinal is weakly compact
(`IsPiOneOneIndescribable.isWeaklyCompact`; Monk, Theorem 26.15, the implication from
indescribability).

*Needs:* §§1.6, 3.1.

**Checks.**

- `ℵ₀` has the tree property and is not `Π¹₁`-indescribable: by §3.1 it is describable.

Route (own repair; Monk's argument asserts that the branch sentence holds at every level below
`κ`, which fails at successor levels). `κ` is inaccessible by §3.1. For the tree property let `T`
be a `κ`-tree with no branch of length `κ`. Its levels `T_ξ` have sizes `1 ≤ |T_ξ| < κ`; put
`γ_ξ = Σ_{η<ξ} |T_η|` (ordinal sum of the initial ordinals), a continuous strictly increasing
sequence below `κ` by regularity, and recode `T` on `κ` so that `T_ξ` becomes the interval
`[γ_ξ, γ_{ξ+1})`; then `x ≺ y` implies `x < y` as ordinals. Let `A` be the set of pairs
`⟨x, y⟩` of ordinals with `x ≺ y`, and `φ` the conjunction of: something exists; every set is a
member of a set; for every ordinal `β` some ordinal `x` has height `β`, witnessed by an
order isomorphism from `β` onto `{y : ⟨y, x⟩ ∈ A}`; and `X` is not a `≺`-chain whose elements are
unbounded among the ordinals. At `κ` the sentence holds for every `X`, since a chain unbounded in
`κ` has nodes of arbitrarily large height, so its downward closure meets every level below `κ` and
gives a branch of length `κ`. Let `α < κ` reflect it. Then `α` is a nonzero limit, and at
a limit level the pairs and isomorphisms involved exist and are absolute, so every `β < α` is the
height of a node below `α`: `γ_β < α` for `β < α`, hence `γ_α = α` by continuity. A node of
height `α` exists; its predecessors lie below `γ_α = α`, form a chain and meet every level below
`α`, so they are unbounded in `α`. Taking `X` to be this set falsifies the last conjunct at `α`.
So `κ` is inaccessible with the tree property, and weakly compact by §1.6.

### Dependencies

§3.1 uses Mathlib and Tau Ceti; §3.2 uses §§1.6, 3.1.

## Scope and ownership

Owned here: the lexicographic lemma and Sierpiński's relation (Layer 0); trees, `κ`-trees, the
tree property, the linear-order property, weak compactness as `κ → (κ)²₂` with `κ` uncountable,
and the Erdős–Tarski equivalence (Layer 1); injective regressive functions, reflection of
stationary sets at weakly compact cardinals and the Mahlo consequences (Layer 2); describability,
`Π¹₁`-indescribability, and indescribability implies weak compactness (Layer 3).

Stated elsewhere and used here: the partition relation, homogeneous sets and the Erdős–Rado theorem
are in the Tau Ceti library (the subject of HanfNumbers §§0.1–0.4); Mahlo cardinals, measurable and
Ramsey cardinals are stated by MeasurableCardinalsAndUltrapowers (§§1.2–1.4); clubs, stationary
sets and Fodor's lemma are in Mathlib; Tau Ceti has the structure on a set and `Δ₀` absoluteness
for transitive sets. TransitiveModelsAndAbsoluteness lists indescribable cardinals outside its
scope, and its relative notions of cardinals in classes are not needed here.

Not treated here:

- Weak compactness of the infinitary logic `L_{κκ}` and the implication from weak compactness to
  `Π¹₁`-indescribability. Monk's proofs of both use formulas with quantifier blocks of length
  `< κ`, while Tau Ceti's infinitary formulas allow only finitely many bound variables at a time.
- The extension (filter) property, the embedding characterization, `Π¹ₙ`-indescribability for
  `n ≥ 2`, ineffable and Erdős cardinals, and the measure-one set of weakly compact cardinals below
  a measurable cardinal.
- Aronszajn trees on `ℵ₁`, Kőnig's lemma and Ramsey's theorem: they appear as Checks only.
- The converse of §3.1 (inaccessible cardinals are first-order indescribable).

No roadmap on main uses these results.

Prior formalization. No public Lean library connects the definitions. facebookresearch/atlas-lean
(commit `59666f06`, Apache 2.0 with a notice against use for training models) defines
`MetaMathlibExt.IsWeaklyCompact` (`MathlibExt/SetTheory/Cardinal/LargeCardinal/WeaklyCompact.lean`,
the partition definition), `MetaMathlibExt.HasTreeProperty` (`.../TreeProperty.lean`, no
Aronszajn tree at `κ`), `MetaMathlibExt.IsMahlo` (`.../Mahlo.lean`), and proves the existence of
an Aronszajn tree (`MathlibExt/SetTheory/Tree/AronszajnExistence.lean`, `exists_aronszajn_tree`).
google-deepmind/formal-papers (PaperLib, Apache 2.0) defines weak compactness topologically and
proves that such cardinals are inaccessible
(`PaperLib/SetTheory/Descriptive/GeneralizedBaire/Selections.lean`,
`Cardinal.IsWeaklyCompactCardinal.isInaccessible`), and proves that Ramsey cardinals are strong
limits by a lexicographic argument inside `Cardinal.IsRamsey.isStrongLimit`
(`PaperLib/SetTheory/Cardinal/RamseyCardinal.lean`).

## Exact supplier contracts

### From Mathlib

- `Mathlib/Order/PiLex.lean`: `Pi.Lex.linearOrder`, the lexicographic linear order on
  `Lex (ι → β)` for well-ordered `ι` (§§0.1–0.2).
- `Mathlib/SetTheory/Cardinal/Regular.lean`, `Order.lean`: `Cardinal.IsRegular`,
  `Cardinal.IsStrongLimit`, `Cardinal.IsInaccessible`, `Cardinal.isRegular_succ` (needs
  `ℵ₀ ≤ c`); `Mathlib/SetTheory/Ordinal/Basic.lean`: `Cardinal.mk_ord_toType`.
- `Mathlib/SetTheory/Ordinal/Rank.lean`: `WellFounded.rank`, the height of a node (§1.1).
- `Mathlib/SetTheory/Cardinal/Cofinality/Club.lean`: `IsClub`, `IsStationary`,
  `exists_isStationary_preimage_singleton` (Fodor's lemma; needs `IsRegularCardinalOrder` and
  `Order.cof α ≠ ℵ₀`, §2.2); `Mathlib/SetTheory/Cardinal/Cofinality/Enum.lean`:
  `IsRegularCardinalOrder`.
- `Mathlib/SetTheory/ZFC/VonNeumann.lean`: `ZFSet.vonNeumann`, `ZFSet.mem_vonNeumann`,
  `ZFSet.isTransitive_vonNeumann`; `Mathlib/SetTheory/ZFC/Rank.lean`: `ZFSet.rank_pair`,
  `ZFSet.rank_powerset` (Layer 3).
- `Mathlib/ModelTheory/Semantics.lean`: `FirstOrder.Language.LHom.realize_onBoundedFormula`
  (needs `IsExpansionOn`, §3.1).

### From Tau Ceti

- `TauCeti/SetTheory/Cardinal/Partition/Basic.lean`: `Cardinal.PartitionRel`,
  `TauCeti.IsHomogeneousOn`, `Cardinal.PartitionRel.mono`, `Cardinal.partitionRel_iff_of_mk_eq`.
- `TauCeti/SetTheory/Cardinal/Partition/ErdosRado.lean`: `Cardinal.erdos_rado`,
  `Cardinal.iteratedTwoPow_succ`, `Cardinal.iteratedTwoPow_zero` (Check of §0.2 only).
- `TauCeti/ModelTheory/SetTheory.lean` and, in `TauCeti/ModelTheory/SetTheory/`, `ZFSet.lean`,
  `DeltaZero.lean`, `Pair.lean`:
  `FirstOrder.Language.set`, `ZFSet.instStructureCoe`,
  `FirstOrder.Language.BoundedFormula.IsDeltaZero.realize_val_comp` (for a transitive set),
  `FirstOrder.Language.set.pairFormula`, `ZFSet.IsTransitive.realize_pairFormula` (§§3.1–3.2).

### From TauCetiRoadmap.MeasurableCardinalsAndUltrapowers

- §1.3: `IsMahlo` (copied verbatim): `κ` inaccessible and the set of `a : κ.ord.ToType` whose
  ordinal is `c.ord` for a regular cardinal `c` stationary (§2.3).
- §§1.2, 1.4, for the example of Layer 1 only: `IsMeasurable` (uncountable by definition),
  `IsMeasurable.isRamsey`, `IsRamsey.partitionRel`.

## References

- J. Donald Monk, *Notes on Set Theory*, version of 22 July 2024, lecture notes,
  https://euclid.colorado.edu/~monkd/full.pdf — Theorem 21.5; Theorem 24.5 and Corollary 24.6;
  Theorems 22.1–22.3; Chapter 26: Lemma 26.6, Theorem 26.7, Lemmas 26.9–26.10, Theorem 26.11,
  Theorems 26.14–26.15 and the remark after it.
- Wacław Sierpiński, *Sur un problème de la théorie des relations*, Annali della Scuola Normale
  Superiore di Pisa (2) 2 (1933), 285–287, http://www.numdam.org/item?id=ASNSP_1933_2_2_3_285_0 —
  the relation `ℵ₁ ↛ (ℵ₁)²₂`, the corollary of §0.2 at `λ = ℵ₀`.
- Paul Erdős and Alfred Tarski, *On some problems involving inaccessible cardinals*, in *Essays on
  the Foundations of Mathematics*, Magnes Press, Jerusalem, 1961, 50–82 — the equivalence of §1.6;
  cited second-hand from Monk, not read.
- William Hanf and Dana Scott, *Classifying inaccessible cardinals*, Notices of the American
  Mathematical Society 8 (1961), 445, abstract — indescribability; cited second-hand, not read.
