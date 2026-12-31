# Roadmap: Möbius functions of lattices

**Summary.** The Möbius function `μ` of a locally finite poset is the inverse of its zeta
function in the incidence algebra. On lattices it can often be computed in closed form, and its
values carry combinatorial and topological information. This roadmap builds the classical
theory of Möbius functions of lattices on Mathlib's incidence algebra, with integer values,
together with the R-labelings that interpret them by counting chains.

The headline theorems are these.

- *Rota's sign theorem.* In a graded locally finite lattice that is upper semimodular (`b`
  covers `a ⊓ b` implies that `a ⊔ b` covers `a`), `(−1)^(ρ(t) − ρ(s)) μ(s, t) ≥ 0` for all
  `s ≤ t`, where `ρ` is the rank. It comes from the coatom recurrence
  `μ(s, u) = −∑ μ(s, t)` over the coatoms `t` of `[s, u]` not above a fixed atom. For locally
  finite lattices, Stanley's weaker definition of semimodularity is equivalent to this one.
- *Subspaces, partitions, distributive lattices.* For subspaces `W ≤ W'` of a vector space over
  a field with `q` elements such that `W'/W` has finite dimension `m`, the interval `[W, W']` has
  `μ(W, W') = (−1)^m q^(m choose 2)`. For set partitions `σ ≤ π` of a finite set, `μ(σ, π)` is the
  product over the blocks of `π` of `(−1)^(k−1) (k−1)!`, `k` the number of blocks of `σ` in the
  block. In a locally finite lattice `μ(s, t) = 0` when `t` is not the join of the atoms of
  `[s, t]`; in a distributive one `μ(s, t) = (−1)^k` otherwise, `k` the number of those atoms.
- *R-labelings.* If the covering pairs of a finite bounded graded poset of rank `n` are labelled
  by integers so that every interval has exactly one saturated chain with weakly increasing
  labels, then for `S ⊆ {1, …, n − 1}` the flag h-vector `β(S)` counts the maximal chains whose
  label sequence has descent set `S`; in particular `(−1)^n μ(0̂, 1̂)` counts the maximal chains
  with strictly decreasing labels. For the lattice of lower sets of a finite poset with a
  natural labelling, `β(S)` counts the linear extensions with descent set `S`.

The roadmap builds on Mathlib's incidence algebra, on Tau Ceti's Weisner theorem, which drives
the recurrences of Layers 2–4, and on EulerianPosetsAndCdIndex, whose zeta polynomial (Philip
Hall's theorem) and flag f- and h-vectors Layer 6 uses.

Layer 1 proves that Möbius values are invariant under isomorphisms of intervals and multiply
over finite products. Layer 2 treats semimodular lattices, Layer 3 subspace lattices, Layer 4
partition lattices, Layer 5 atoms and distributive lattices, and Layer 6 R-labelings and flag
h-vectors.

## Conventions

- `μ` is Mathlib's `IncidenceAlgebra.mu ℤ` on a partial order with decidable equality and a
  `LocallyFiniteOrder` instance. For partition lattices and for intervals of subspaces the
  instance is a hypothesis of the statements; Mathlib proves that any two `LocallyFiniteOrder`
  instances on a type are equal (a `Subsingleton` instance), so `μ` does not depend on the choice.
- `[s, t]` is the interval `Set.Icc s t`. An *atom* of `[s, t]` is an `a` with `s ⋖ a ≤ t`, a
  *coatom* is a `u` with `s ≤ u ⋖ t`. When `s = t` there are none.
- *Semimodular.* Mathlib's `IsUpperModularLattice`: `a ⊓ b ⋖ a` implies `b ⋖ a ⊔ b`.
  Stanley's definition [EC1, §3.3] is Mathlib's `IsWeakUpperModularLattice`: if `a` and `b`
  both cover `a ⊓ b`, then `a ⊔ b` covers both. The first implies the second (a Mathlib
  instance), and 2.1 gives the converse for locally finite lattices. Modular lattices, in particular
  lattices of submodules and distributive lattices, are upper semimodular.
- *Graded.* In Layer 2 a grading is a `GradeOrder ℕ` instance `ρ`: strictly monotone, and
  `ρ(b) = ρ(a) + 1` whenever `a ⋖ b`; only differences `ρ(t) − ρ(s)` with `s ≤ t` occur. In
  Layer 6, as in EulerianPosetsAndCdIndex, a poset is finite with a `BoundedOrder`
  and a `GradeMinOrder ℕ` instance, so `ρ(0̂) = 0` and the rank is `n = ρ(1̂)`.
- *Subspaces.* `Submodule K V` for a finite field `K` with `q = #K` elements and a `K`-vector
  space `V`, ordered by inclusion; `dim` is `Module.finrank K`. For `W ≤ W'` the quotient `W'/W`
  is `W' ⧸ W.submoduleOf W'`, and 3.1 computes `μ` in the interval `Set.Icc W W'`, a poset by
  itself; by 1.1 this is `μ(W, W')` of `Submodule K V` whenever that lattice has a
  `LocallyFiniteOrder` instance, for instance when `V` is finite-dimensional.
- *Partitions.* A partition of a type `α` is a `Setoid α`, ordered by Mathlib's refinement order
  (`r ≤ s` when `r x y` implies `s x y`), so `⊥` is the partition into singletons and `⊤` has one
  block when `α` is nonempty. The blocks of `σ` are `σ.classes`. For empty `α`, `⊥ = ⊤` and there
  are no blocks.
- *Words and descents.* A word `w = w₁ ⋯ wₙ` of integers is `w : Fin n → ℤ` with
  `wᵢ = w (i − 1)`. Its descent set is `{i ∈ {1, …, n − 1} : wᵢ > wᵢ₊₁}` (`descentSet`); the
  empty word and a word of length one have no descents.
- *Flag vectors.* For a finite set `S` of naturals, `α(S)` (`flagF`) is the number of chains of
  `P` (sets of pairwise comparable elements) whose set of ranks is exactly `S`, and
  `β(S) = ∑_{T ⊆ S} (−1)^(#(S \ T)) α(T)` (`flagH`). Both definitions are copied verbatim from
  EulerianPosetsAndCdIndex §1.2. For `S ⊆ [n − 1] = {1, …, n − 1}` they are Stanley's
  flag f- and h-vectors [EC1, §3.13].

## Layer 1: intervals and products

### 1.1 Isomorphic intervals

If `[a, b]` in `α` and `[c, d]` in `β` are order-isomorphic, then `μ(a, b) = μ(c, d)`.

*Route.* (Proved here.) Induction on the number of elements of `[a, b]`. If `[a, b]` is empty,
so is `[c, d]`, so `a ≰ b`, `c ≰ d` and both values are `0`. Otherwise `a ≤ b`, the isomorphism
`e` sends the least element `a` of `[a, b]` to the least element `c` of `[c, d]` and `b` to `d`,
and it restricts to isomorphisms `[a, x] ≅ [c, e x]` for every `x ∈ [a, b]`. If `a = b` then
`c = d` and both values are `1`. If `a < b`, then `e` maps `[a, b) = [a, b] \ {b}` bijectively
onto `[c, d)`, and for `x ∈ [a, b)` the interval `[a, x]` is smaller than `[a, b]`, so
`μ(a, x) = μ(c, e x)` by induction. Mathlib's recurrence `μ(a, b) = −∑_{x ∈ [a, b)} μ(a, x)`
(`IncidenceAlgebra.mu_eq_neg_sum_Ico_of_ne`) on both sides gives `μ(a, b) = μ(c, d)`.

*Needs:* Mathlib `IncidenceAlgebra.mu_apply`, `IncidenceAlgebra.mu_eq_neg_sum_Ico_of_ne`,
`IncidenceAlgebra.apply_eq_zero_of_not_le`.

**Checks.**

- In the boolean algebra of subsets of `{1, 2, 3}`, the intervals `[∅, {1, 2}]` and
  `[{3}, {1, 2, 3}]` are both isomorphic to the subsets of a two-element set, and `μ = 1` on
  both.
- An order isomorphism is needed, not a bijection: the four-element chain and the subsets of a
  two-element set have four elements each, with `μ(0̂, 1̂) = 0` and `1` respectively.

### 1.2 Finite products

For a finite index type `ι` and locally finite posets `P i`, the Möbius function of the product
`∀ i, P i` (componentwise order) is `μ(x, y) = ∏_i μ(x i, y i)`.

*Route.* ([EC1, Prop. 3.8.2] and [Rota, §3, Prop. 5], there for two factors; the same computation
for `#ι` factors.) Put
`ν(x, y) = ∏_i μ(x i, y i)`. If `x ≰ y`, some `x i ≰ y i` and both sides are `0`. For `x ≤ y`,
Mathlib's `Pi.Icc_eq` writes `[x, y]` as the set of `z` with `z i ∈ [x i, y i]` for every `i`, so
by `Finset.prod_univ_sum` and `IncidenceAlgebra.sum_Icc_mu_right` in each factor
`∑_{z ∈ [x, y]} ν(x, z) = ∏_i ∑_{z_i ∈ [x i, y i]} μ(x i, z_i) = ∏_i [x i = y i] = [x = y]`.
Hence `ν(x, x) = 1` and `ν(x, y) = −∑_{z ∈ [x, y)} ν(x, z)` for `x < y`, the recurrence that
determines `μ`; induction on the number of elements of `[x, y]` gives `ν = μ`.

*Needs:* Mathlib `Pi.instLocallyFiniteOrder`, `Pi.Icc_eq`, `Finset.prod_univ_sum`,
`IncidenceAlgebra.sum_Icc_mu_right`, `IncidenceAlgebra.mu_apply`.

**Checks.**

- The two-element chain `0 < 1` has `μ(0, 1) = −1`. The product of two copies is the lattice of
  subsets of a two-element set, and `μ((0, 0), (1, 1)) = (−1)(−1) = 1`.
- For empty `ι` the product has one element and both sides are `1`.

### Examples

- The subsets of an `n`-element set `X` form the product of `n` two-element chains (a subset is
  its indicator function), so by 1.1 and 1.2 `μ(A, B) = (−1)^(#(B \ A))` for `A ⊆ B ⊆ X`
  [EC1, Example 3.8.3].

### Dependencies

Mathlib only.

## Layer 2: semimodular lattices

### 2.1 Stanley's semimodularity is upper semimodularity

A locally finite lattice in which `a ⊔ b` covers `a` and `b` whenever `a` and `b` both cover
`a ⊓ b` is upper semimodular: `a ⊓ b ⋖ a` implies `b ⋖ a ⊔ b`.

*Route.* ([EC1, Prop. 3.3.2], there for finite lattices, (ii) implies (i), followed by one more
step.) *Reduction to a finite lattice.* Given `a ⊓ b ⋖ a`, the interval `[a ⊓ b, a ⊔ b]` is a
finite lattice with the operations of `L` (`Set.Icc.lattice`), and since it is order-convex, an
element covers another in it exactly when it does in `L`; so it satisfies the hypothesis, and
`b ⋖ a ⊔ b` in it gives the same in `L`. It remains to treat a finite lattice `L` with the
hypothesis; if `L` is empty there is nothing to prove, so it has a least element `0̂`. *Graded.* If
some interval has two maximal chains of different lengths, take such an interval `[u, v]` with
the fewest elements. Its maximal chains start `u ⋖ s₁` and `u ⋖ s₂` with `s₁ ≠ s₂`, where all
maximal chains of `[s₁, v]` have one length `ℓ₁`, all of `[s₂, v]` one length `ℓ₂`, and
`ℓ₁ ≠ ℓ₂`. Then `s₁ ⊓ s₂ = u`, so by hypothesis `s₁ ⊔ s₂` covers `s₁` and `s₂`; extending a
maximal chain of `[s₁ ⊔ s₂, v]`, of length `ℓ`, gives `ℓ₁ = ℓ + 1 = ℓ₂`, a contradiction. So
`ρ(x)`, the common length of the maximal chains of `[0̂, x]`, is defined, strictly monotone, and
`ρ(y) = ρ(x) + 1` when `x ⋖ y`. *Submodular.* Suppose some pair has
`ρ(s) + ρ(t) < ρ(s ⊓ t) + ρ(s ⊔ t)`, and take one with `ρ(s ⊔ t) − ρ(s ⊓ t)` least and then
`ρ(s) + ρ(t)` least. Comparable `s, t` give equality, and if `s` and `t` both cover `s ⊓ t` then
`ρ(s ⊔ t) = ρ(s) + 1` gives equality; so, after exchanging `s` and `t`, there is `s'` with
`s ⊓ t < s' < s`. Then `s' ⊓ t = s ⊓ t`, `s' ⊔ t ≤ s ⊔ t` and `ρ(s') < ρ(s)`, so by minimality
`ρ(s') + ρ(t) ≥ ρ(s ⊓ t) + ρ(s' ⊔ t)`; subtracting, `ρ(s) + ρ(s' ⊔ t) < ρ(s') + ρ(s ⊔ t)`. Put
`S = s`, `T = s' ⊔ t`: then `S ⊓ T ≥ s'` and `S ⊔ T = s ⊔ t`, so
`ρ(S) + ρ(T) < ρ(S ⊓ T) + ρ(S ⊔ T)` with `ρ(S ⊔ T) − ρ(S ⊓ T) < ρ(s ⊔ t) − ρ(s ⊓ t)`, a
contradiction. *Upper semimodular.* If `a ⊓ b ⋖ a`, then `ρ(a) = ρ(a ⊓ b) + 1`, so
`ρ(a ⊔ b) ≤ ρ(b) + 1`; and `b < a ⊔ b`, since `a ≤ b` would give `a ⊓ b = a`. A strictly
monotone `ρ` leaves no room for an element strictly between `b` and `a ⊔ b`, so `b ⋖ a ⊔ b`.

*Needs:* Mathlib `IsWeakUpperModularLattice`, `IsUpperModularLattice`, `CovBy`,
`Set.Icc.lattice`.

**Checks.**

- The hexagon `0̂ ⋖ x₁ ⋖ y₁ ⋖ 1̂`, `0̂ ⋖ x₂ ⋖ y₂ ⋖ 1̂` fails both conditions: `x₁` and `x₂` cover
  `x₁ ⊓ x₂ = 0̂`, but `x₁ ⊔ x₂ = 1̂` covers neither.
- Among all lattices with at most nine elements, every one satisfying the hypothesis of 2.1
  satisfies its conclusion.

### 2.2 The coatom recurrence

Let `L` be an upper semimodular locally finite lattice and `s ⋖ a ≤ u`. Then
`μ(s, u) = −∑ μ(s, t)`, the sum over the coatoms `t` of `[s, u]` with `a ≰ t`.

*Route.* ([EC1, §3.10, (3.33)], there for `[0̂, 1̂]`.) The interval `I = [s, u]` is a finite
lattice with the operations of `L` (`Set.Icc.lattice`), with least element `s` and greatest
element `u`. Tau Ceti's Weisner theorem in `I`, with the element `a ≠ s`, gives
`∑ μ_I(s, x) = 0` over the `x ∈ I` with `x ⊔ a = u`, and `μ_I(s, x) = μ(s, x)` by 1.1. The term
`x = u` contributes `μ(s, u)`. If `x ≠ u` and `x ⊔ a = u`, then `a ≰ x`, so `x ⊓ a` lies in
`[s, a]` and differs from `a`, hence `x ⊓ a = s ⋖ a`, and upper semimodularity gives
`x ⋖ x ⊔ a = u`. Conversely a coatom `x` of `I` with `a ≰ x` has `x < x ⊔ a ≤ u`, so
`x ⊔ a = u`. Hence the sum is `μ(s, u) + ∑ μ(s, t)` over the coatoms `t` of `[s, u]` with
`a ≰ t`.

*Needs:* 1.1; Tau Ceti `IncidenceAlgebra.sum_filter_sup_eq_mu_eq_zero`; Mathlib
`Set.Icc.lattice`, `Subtype.instLocallyFiniteOrder`, `IsUpperModularLattice`.

**Checks.**

- The partitions of a three-element set: `0̂`, three atoms which are also the coatoms, and `1̂`.
  For any atom `a` the sum runs over the two other atoms, each with `μ(0̂, t) = −1`, so
  `μ(0̂, 1̂) = 2`.
- If `a = u`, the only coatom of `[s, u]` is `s`, and `μ(s, u) = −1`.
- Hypothesis: in the hexagon of 2.1, with `s = 0̂`, `a = x₁`, `u = 1̂`, the only coatom not above
  `x₁` is `y₂`, and `μ(0̂, y₂) = 0` because `[0̂, y₂]` is a three-element chain. The right side is
  `0`, but `μ(0̂, 1̂) = −(1 − 1 − 1 + 0 + 0) = 1`.

### 2.3 Rota's sign theorem

If `L` is an upper semimodular locally finite lattice with a grading `ρ`, then
`(−1)^(ρ(t) − ρ(s)) μ(s, t) ≥ 0` for all `s ≤ t`.

*Route.* ([EC1, Prop. 3.10.1]; [Rota, §7, Thm. 4] for geometric lattices.) Induction on the number
of elements of `[s, t]`. For `s = t` the value is `1`. For `s < t`, the finite interval `[s, t]` has
an atom `a` (a minimal element of `[s, t] \ {s}`). By 2.2, `μ(s, t) = −∑ μ(s, x)` over coatoms `x`
of `[s, t]` with `a ≰ x`. Each such `x` has `ρ(t) = ρ(x) + 1` and `ρ(s) ≤ ρ(x)`, so
`(−1)^(ρ(t) − ρ(s)) μ(s, t) = ∑ (−1)^(ρ(x) − ρ(s)) μ(s, x)`, a sum of terms that are `≥ 0` by
induction.

*Needs:* 2.2; Mathlib `GradeOrder`, `CovBy.grade`.

**Checks.**

- The partition lattice of an `n`-set has rank `n − 1` and `μ(0̂, 1̂) = (−1)^(n−1) (n − 1)!`
  (4.1); the subspace lattice of `K^n` has rank `n` and `μ(0̂, 1̂) = (−1)^n q^(n choose 2)` (3.1).
- Hypothesis: the hexagon of 2.1 is graded of rank `3` with `μ(0̂, 1̂) = 1`, so
  `(−1)^3 μ(0̂, 1̂) = −1 < 0`; it is not upper semimodular.

### Examples

- Lattices of submodules are modular (Mathlib's `Submodule.instIsModularLattice`), hence upper
  semimodular, and 2.2 is the recurrence used in 3.1.

### Dependencies

Layer 1; Tau Ceti Weisner theorem; Mathlib `IsUpperModularLattice`, `IsWeakUpperModularLattice`,
`GradeOrder`.

## Layer 3: subspaces of a vector space over a finite field

### 3.1 The Möbius function of the subspace lattice

Let `K` be a finite field with `q` elements, `V` a `K`-vector space and `W ≤ W'` subspaces such
that `W'/W` has finite dimension `m`. Then in the interval `[W, W']`, ordered by inclusion,
`μ(W, W') = (−1)^m q^(m choose 2)`.

*Route.* ([EC1, Example 3.10.2]; [Rota, §5, Example 2] and [Ardila, §4.5.4, item 8], by Weisner's
theorem; with the count of coatoms proved here.) *Step 1: reduction to
`μ(0, U)`.* Mathlib's `Submodule.mapIic W'` identifies the subspaces of `W'` with `Set.Iic W'`; it
sends the subspaces containing `W.submoduleOf W'` onto `[W, W']`, and
`Submodule.comapMkQRelIso` identifies those with the subspaces of `U = W'/W`. The composite is an
order isomorphism from `Submodule K U` onto `[W, W']` sending `0` to `W` and `U` to `W'`, so by 1.1
it suffices to show `μ(0, U) = (−1)^m q^(m choose 2)` in `Submodule K U` for every `K`-vector space
`U` of finite dimension `m`. Such a `U` is finite (`Module.finite_of_finite`), hence so is
`Submodule K U` (a subspace is determined by its set of elements), and it has a
`LocallyFiniteOrder` instance (`Fintype.toLocallyFiniteOrder`).
*Step 2: induction on `m`.* For `m = 0`, `0 = U` and `μ = 1`. For `m ≥ 1` pick `v ≠ 0` in `U` and
put `a = K v`, of dimension `1`, so `0 ⋖ a`. A subspace `t` is a coatom of `Submodule K U` exactly
when `dim t = m − 1`: dimension is strictly monotone (`Submodule.finrank_lt_finrank_of_lt`), and if
`t ⋖ U` and `w ∉ t` then `t ⊔ K w = U`, of dimension at most `dim t + 1`
(`Submodule.finrank_sup_add_finrank_inf_eq`). Moreover `a ≰ t` exactly when `v ∉ t`. Subspaces form
a modular, hence upper semimodular, lattice, so 2.2 gives `μ(0, U) = −∑ μ(0, t)` over the
hyperplanes `t` with `v ∉ t`. For each, `Submodule.mapIic t` identifies `[0, t]` with
`Submodule K t`, so by 1.1 and induction (`dim t = m − 1`)
`μ(0, t) = (−1)^(m−1) q^((m−1) choose 2)`. *Count.* There are `q^(m−1)` such hyperplanes. They
correspond bijectively to the linear forms `f` on `U` with `f(v) = 1`, by `f ↦ ker f`: `ker f` is a
hyperplane missing `v`; `f` is determined by its kernel and `f(v) = 1`, since `U = ker f ⊕ K v`; and
for a hyperplane `H` missing `v`, `U = H ⊕ K v` and the coefficient of `v` is such an `f`. The map
`f ↦ f(v)` from the dual space, of dimension `m` (`Subspace.dual_finrank_eq`), to `K` is linear and
onto, because some form does not vanish at `v ≠ 0` (`Module.forall_dual_apply_eq_zero_iff`); its
fibres are the cosets of its kernel, so the fibre over `1` has `q^m / q = q^(m−1)` elements
(`Module.card_eq_pow_finrank`). Finally `q^(m−1) · q^((m−1) choose 2) = q^(m choose 2)`.

*Needs:* 1.1, 2.2; Mathlib `Submodule.mapIic`, `Submodule.comapMkQRelIso`, `Submodule.submoduleOf`,
`Module.finite_of_finite`, `Fintype.toLocallyFiniteOrder`, `Submodule.instIsModularLattice`,
`IsModularLattice.to_isUpperModularLattice`, `Submodule.finrank_sup_add_finrank_inf_eq`,
`Submodule.finrank_lt_finrank_of_lt`, `Subspace.dual_finrank_eq`,
`Module.forall_dual_apply_eq_zero_iff`, `Module.card_eq_pow_finrank`.

**Checks.**

- `m = 0` (`W = W'`): `1`; `m = 1`: `−1`, for every `q`.
- `K = F₂`, `W = 0`, `W' = K²`: five subspaces (`0`, three lines, `K²`),
  `μ(0, K²) = −(1 − 3) = 2 = 2^1`.
- `K = F₂`, `W = 0`, `W' = K³`: sixteen subspaces and `μ(0, K³) = −8 = (−1)^3 2^3`; the exponent
  `m (m − 1)` in place of `m choose 2` would give `−64`.
- `K = F₄` (`q = 4`, not prime), `W = 0`, `W' = K²`: five lines and `μ(0, K²) = −(1 − 5) = 4`.
- `V` need not be finite-dimensional: in the space of finitely supported sequences over `K`, with
  `W` the sequences vanishing at index `0` and `W' = V`, `W'/W` has dimension `1`, the interval
  `[W, V]` has two elements and `μ(W, V) = −1`.

### Examples

- `V = K^n`, `W = 0`, `W' = V`: `μ(0, V) = (−1)^n q^(n choose 2)` [EC1, (3.34)].

### Dependencies

Layer 1 (1.1), Layer 2 (2.2); Mathlib linear algebra over finite fields.

## Layer 4: set partitions

### 4.1 The Möbius function of the partition lattice

Let `α` be finite and `σ ≤ π` partitions of `α`. Then `μ(σ, π)` is the product, over the blocks
`B` of `π`, of `(−1)^(k_B − 1) (k_B − 1)!`, where `k_B ≥ 1` is the number of blocks of `σ`
contained in `B`. In particular, for `α` with `n ≥ 1` elements, `μ(⊥, ⊤) = (−1)^(n−1) (n − 1)!`.

*Route.* ([EC1, Example 3.10.4]; [Rota, §7, Example 1]; [Ardila, §4.5.4, item 5].) The partitions of
a finite type are finitely many relations on it, so they form a finite lattice.
*Step 1: `μ(⊥, ⊤)`.* Let `β` have `n ≥ 1` elements; we show `μ(⊥, ⊤) = (−1)^(n−1) (n − 1)!` by
induction on `n`. For `n = 1`, `⊥ = ⊤` and `μ = 1`. For `n ≥ 2` fix `b ∈ β` and let `e` be the
partition with the two blocks `β \ {b}` and `{b}`, so `e ≠ ⊤`. Tau Ceti's Weisner theorem in the
order dual of the partition lattice, with `mu_toDual`, gives `∑ μ(y, ⊤) = 0` over the partitions
`y` with `y ⊓ e = ⊥`. The meet relates two elements when both partitions do, so `y ⊓ e = ⊥` says
that `y` relates no two distinct elements of `β \ {b}`: `y = ⊥`, or `y = y_c` with the single
block `{b, c}` of size two, for one of the `n − 1` elements `c ≠ b`. Mathlib's
`Setoid.correspondence` is an order isomorphism from the partitions above `y_c` to the
partitions of the quotient by `y_c`, which has `n − 1` elements, sending `y_c` to `⊥` and `⊤` to
`⊤`; by 1.1 and induction `μ(y_c, ⊤) = (−1)^(n−2) (n − 2)!`. Hence
`μ(⊥, ⊤) = −(n − 1) (−1)^(n−2) (n − 2)! = (−1)^(n−1) (n − 1)!`.
*Step 2: intervals.* Let `γ` be the set of blocks of `σ` (the quotient by `σ`) and `ρ` the
partition of `γ` that `Setoid.correspondence` assigns to `π`; it identifies `[σ, π]` with
`[⊥, ρ]`. Next, `[⊥, ρ]` is order-isomorphic to the product, over the blocks `c` of `ρ`, of the
partition lattices of `c`: send `r ≤ ρ` to its restrictions to the blocks, and a family of
partitions of the blocks to the relation that relates two elements when they lie in one block
and that block's partition relates them. These maps are inverse and monotone, because `r ≤ ρ`
relates only elements of one block. By 1.1 and 1.2,
`μ(σ, π) = ∏_c μ(⊥, ⊤)` over the partition lattices of the blocks `c`, and Step 1 evaluates each
factor. The blocks `c` of `ρ` correspond to the blocks `B` of `π`, `c` consisting of the blocks
of `σ` contained in `B`, so `#c = k_B ≥ 1`.

*Needs:* 1.1, 1.2; Tau Ceti
`IncidenceAlgebra.sum_filter_sup_eq_mu_eq_zero`; Mathlib `IncidenceAlgebra.mu_toDual`,
`Setoid.completeLattice`, `Setoid.correspondence`, `Setoid.classes`,
`Fintype.toLocallyFiniteOrder`.

**Checks.**

- `μ(⊥, ⊤) = 2, −6, 24` for `n = 3, 4, 5`, on lattices with `5, 15, 52` elements.
- On `{1, …, 5}`, `σ = 1|2|3|45` and `π = 123|45`: the block `123` contains three blocks of
  `σ` and `45` one, so `μ(σ, π) = 2 · 1 = 2`.
- `σ = π`: every block of `π` contains one block of `σ`, and `μ = 1`.
- Empty `α`: `⊥ = ⊤`, there are no blocks, the empty product is `1 = μ(⊥, ⊤)`. The formula
  `(−1)^(n−1) (n − 1)!` itself is stated only for `n ≥ 1`.

### Examples

- The partitions of an `n`-set form a geometric, hence semimodular, lattice of rank `n − 1`
  [EC1, Example 3.10.4], and `μ(⊥, ⊤) = (−1)^(n−1) (n − 1)!` has the sign `(−1)^(n−1)`.

### Dependencies

Layer 1; Tau Ceti Weisner theorem; Mathlib `Setoid`.

## Layer 5: atoms and distributive lattices

### 5.1 Vanishing when `t` is not a join of atoms

Let `L` be a locally finite lattice and `s ≤ u < t` such that every atom of `[s, t]` is below
`u`. Then `μ(s, t) = 0`.

Tau Ceti's `TauCeti.exists_finset_isAtom_sup_eq_of_mu_ne_zero` gives the case `s = ⊥`.

*Route.* (Proved here; [EC1, Cor. 3.9.5], second sentence, and [Ardila, §4.5.4, (22)], there
derived from the crosscut theorem.) Induction on the number of elements of `[s, t]`, for all `s`,
`u`, `t`. First `u ≠ s`: `[s, t]` is finite with `s < t`, so it has an atom (a minimal element of
`[s, t] \ {s}`), and it lies below `u`. Take `x ∈ [s, t)` with `x ≰ u`, and put `u' = x ⊓ u`. Then
`s ≤ u' < x`, and every atom of `[s, x]` is an atom of `[s, t]`, so it lies below `u` and `x`, hence
below `u'`. The interval `[s, x]` is smaller, so `μ(s, x) = 0` by induction. Therefore
`μ(s, t) = −∑_{x ∈ [s, t)} μ(s, x) = −∑_{x ∈ [s, u]} μ(s, x)`, because the `x ∈ [s, t)` with `x ≤ u`
are exactly the `x ∈ [s, u]`. The last sum is `0` because `s ≠ u`
(`IncidenceAlgebra.sum_Icc_mu_right`).

*In Tau Ceti:* the theorem of this section, in `TauCeti/Combinatorics/Enumerative/IncidenceAlgebra.lean`
(Tau Ceti `main` commit `38ecd6e11b535a4ee1ec5b05e4ee2c1908dacd99`, line 430):
`IncidenceAlgebra.mu_eq_zero_of_forall_covBy_le`.

*Needs:* Mathlib `IncidenceAlgebra.mu_eq_neg_sum_Ico_of_ne`, `IncidenceAlgebra.sum_Icc_mu_right`.

**Checks.**

- The chain `0̂ < x < 1̂`: `u = x` lies above the only atom, and `μ(0̂, 1̂) = 0`.
- The pentagon `0̂ < a < b < 1̂`, `0̂ < c < 1̂`: on `[0̂, b]`, with `u = a`, `μ(0̂, b) = 0`. On
  `[0̂, 1̂]` the atoms `a` and `c` have join `1̂`, no `u` exists, and indeed `μ(0̂, 1̂) = 1`.
- For `s = t` no `u` exists, and `μ(s, s) = 1`.

### 5.2 Distributive lattices

Let `L` be a locally finite distributive lattice and `s ≤ t`. If `t` is the join of the atoms of
`[s, t]` (every `u ∈ [s, t]` above all of them is `t`) and there are `k` of them, then
`μ(s, t) = (−1)^k`; otherwise `μ(s, t) = 0`.

*Route.* ([Rota, §5, Example 1] for locally finite distributive lattices; [EC1, Example 3.9.6] and
[Ardila, §4.5.4, item 9] for the lattice of order ideals of a finite poset; the
boolean structure of `[s, t]` is proved here for a distributive lattice.) If `t` is not the join
of the atoms, 5.1 gives `0`. Otherwise let `A` be the set of atoms, `#A = k`, and
`φ(B) = s ⊔ ⨆_{a ∈ B} a` for `B ⊆ A`; then `φ(A) = t`. For atoms `a ≠ b`, `a ⊓ b` lies in
`[s, a]` and is not `a` (else `s < a ≤ b` with `b` covering `s` forces `a = b`), so `a ⊓ b = s`.
*Injective and order-reflecting:* if `a ∈ B` and `φ(B) ≤ φ(B')`, distributivity gives
`a = a ⊓ φ(B') = s ⊔ ⨆_{b ∈ B'} (a ⊓ b)`, which is `s` unless `a ∈ B'`; so `B ⊆ B'`. *Onto:* for
`x ∈ [s, t]`, `x = x ⊓ φ(A) = s ⊔ ⨆_{a ∈ A} (x ⊓ a)`, and `x ⊓ a` is `a` when `a ≤ x` and `s`
otherwise, so `x = φ({a ∈ A : a ≤ x})`. Thus `[s, t]` is isomorphic to the subsets of `A`,
the product of `k` two-element chains, and by 1.1 and 1.2 `μ(s, t) = (−1)^k`.

*Needs:* 1.1, 1.2, 5.1.

**Checks.**

- The subsets of an `n`-set: `μ(∅, X) = (−1)^n`.
- A chain `s < x < ⋯ < t` with at least three elements: one atom, `t` is not its join, `μ = 0`.
- Hypothesis: the diamond `M₃` (`0̂`, three atoms, `1̂`) is modular but not distributive; `1̂` is
  the join of its three atoms, but `μ(0̂, 1̂) = −(1 − 3) = 2 ≠ (−1)^3`.

### Examples

- For the lattice of lower sets (order ideals) of a finite poset, the atoms of `[I, I']` are the
  `I ∪ {p}` with `p` minimal in `I' \ I`, so `μ(I, I') = (−1)^(#(I' \ I))` when `I' \ I` is an
  antichain and `0` otherwise [EC1, Example 3.9.6].

### Dependencies

Layer 1.

## Layer 6: R-labelings and flag h-vectors

Throughout this layer `P` is finite, bounded and graded of rank `n = ρ(1̂)`, with the conventions
of EulerianPosetsAndCdIndex. A *saturated chain* from `s` to `t` is
`s = c₀ ⋖ c₁ ⋖ ⋯ ⋖ c_ℓ = t`, with `ℓ = ρ(t) − ρ(s)`; a *maximal chain* is one from `0̂` to `1̂`.
A *labelling* is a function `λ : P → P → ℤ`, of which only the values `λ(x, y)` with `x ⋖ y`
matter; the label word of a saturated chain is `λ(c₀, c₁) ⋯ λ(c_(ℓ−1), c_ℓ)`. An *R-labelling*
(`IsRLabeling`) is one for which every interval `[s, t]` with `s ≤ t` has exactly one saturated
chain whose label word weakly increases. `numChainsWithDescents λ S` is the number of maximal
chains whose label word has descent set `S`.

### 6.1 The R-labeling theorem

If `λ` is an R-labelling and `S ⊆ [n − 1]`, then `β(S)` is the number of maximal chains whose
label word has descent set `S`.

*Route.* ([EC1, Thm. 3.14.2]; [Wachs, §3.4], on ER-labelings after Thm. 3.4.1, in terms of
rank-selected Möbius values.) Let `T = {a₁ < ⋯ < a_r} ⊆ [n − 1]`. Given a chain `u₁ < ⋯ < u_r` with
ranks `a₁, …, a_r`, put `u₀ = 0̂`, `u_(r+1) = 1̂`, and join the unique increasing saturated chains
of the intervals `[u_(j−1), u_j]`: the result is a maximal chain whose label word can descend only
at the positions `a_j`, so its descent set lies in `T`. Conversely, a maximal chain whose descent
set lies in `T` restricts on the ranks in `T` to a chain with rank set `T`, and between consecutive
positions its labels weakly increase, so each segment is the unique increasing chain of its
interval. These maps are inverse, so `α(T)` is the number of maximal chains with descent set
contained in `T`. Descent sets lie in `[n − 1]`, so `α(T) = ∑_{U ⊆ T} γ(U)`, where `γ(U)` is the
number of maximal chains with descent set `U`. Substituting in the definition of `β` and exchanging
the sums, `β(S) = ∑_{U ⊆ S} γ(U) ∑_{U ⊆ T ⊆ S} (−1)^(#(S \ T))`, and the inner sum is `1` if `U = S`
and `0` otherwise (`Finset.sum_powerset_neg_one_pow_card`, applied to the subsets of `S \ U`).

*Needs:* EulerianPosetsAndCdIndex §1.2 (`flagF`, `flagH`, copied); Mathlib
`Finset.sum_powerset_neg_one_pow_card`, `Finset.sum_comm`.

**Checks.**

- The subsets of `{1, 2, 3}`, labelled by the added element: `α(∅) = 1`, `α({1}) = 3`, so
  `β({1}) = 2`, and the maximal chains correspond to the permutations of `{1, 2, 3}`, of which
  `213` and `312` have descent set `{1}`.
- Hypothesis: the constant labelling of the subsets of a two-element set is not an R-labelling
  (both maximal chains weakly increase). There `β({1}) = α({1}) − α(∅) = 1`, while no maximal
  chain has a descent.

### 6.2 Chains with decreasing labels

If `λ` is an R-labelling, then `(−1)^n μ(0̂, 1̂)` is the number of maximal chains whose label word
has descent set `[n − 1]`; for `n ≥ 1` these are the maximal chains with strictly decreasing
labels.

*Route.* (Proved here, after [EC1, (3.54)]; the case `S = [n − 1]` of [Wachs, §3.4].) For `n = 0`,
`0̂ = 1̂`, both sides are `1`: the one maximal chain has the empty word, with empty descent set
`[n − 1] = ∅`. Let `n ≥ 1`. EulerianPosetsAndCdIndex §1.1 (`eval_zetaPoly`) at `m = 1` gives
`μ_ℚ(0̂, 1̂) = Z(0̂, 1̂; −1) = ∑_k c_k(0̂, 1̂) ((−1) choose k)`, where `c_k` counts chains of length
`k` from `0̂` to `1̂`; here `μ_ℚ` is the rational Möbius function, and `μ_ℚ = μ` because the integer
values satisfy Mathlib's defining recurrence (`IncidenceAlgebra.mu_apply`) in `ℚ` too. Evaluating
`(X choose k)` at `−1` gives `(−1)^k`: `k! (X choose k)` is the falling factorial
`X (X − 1) ⋯ (X − k + 1)` (`Ring.descPochhammer_eq_factorial_smul_choose`), whose value at `−1` is
`(−1)^k k!`. A chain from `0̂` to `1̂` of length `k ≥ 1` is `C ∪ {0̂, 1̂}` for a chain `C` with
`k − 1` elements and rank set in `[n − 1]`, and `c_0(0̂, 1̂) = 0`; so
`μ(0̂, 1̂) = ∑_{T ⊆ [n−1]} (−1)^(#T + 1) α(T)`, and
`(−1)^n μ(0̂, 1̂) = ∑_T (−1)^(n − 1 − #T) α(T) = β([n − 1])`. Now apply 6.1 with `S = [n − 1]`.

*Needs:* 6.1; EulerianPosetsAndCdIndex §1.1 (`eval_zetaPoly`, `zetaPoly`, `numChains`);
Mathlib `IncidenceAlgebra.mu_apply`, `Ring.descPochhammer_eq_factorial_smul_choose`.

**Checks.**

- The subsets of an `n`-set labelled by the added element: the only decreasing maximal chain adds
  `n, n − 1, …, 1`, and `(−1)^n μ(∅, X) = 1`.
- The three-element chain, labelled `1, 2`: no decreasing maximal chain, and
  `(−1)^2 μ(0̂, 1̂) = 0`.
- Hypothesis: for the constant labelling of 6.1, `(−1)^2 μ(0̂, 1̂) = 1`, but no maximal chain has
  descent set `{1}`.

### 6.3 Lower sets and linear extensions

Let `Q` be a finite poset with `n` elements and `ω` a natural labelling, a bijection of `Q` with
`{0, …, n − 1}` such that `x < y` implies `ω(x) < ω(y)`. A linear extension lists `Q` as
`f(0), …, f(n − 1)` with smaller elements first. For `S ⊆ [n − 1]`, the flag h-vector of the
lattice of lower sets of `Q`, graded by cardinality (`instGradeMinOrderLowerSet`), is the number of
linear extensions whose word `ω(f(0)) ⋯ ω(f(n − 1))` has descent set `S`.

*Route.* ([EC1, Thm. 3.13.1]; for an antichain, [Wachs, Example 3.4.3].) *Grading.* Cardinality is
strictly monotone on lower sets. If `I ⋖ J` and `p` is a minimal element of `J \ I`, then
`I ∪ {p}` is a lower set, the join of `I` and `LowerSet.Iic p`, so it is `J` and `#J = #I + 1`; and
`0̂ = ∅` has cardinality `0`. *Count.* Let `T = {a₁ < ⋯ < a_r} ⊆ [n − 1]`; `α(T)` counts the chains
of lower sets `I₁ ⊂ ⋯ ⊂ I_r` with `#I_j = a_j`. Given such a chain, list the elements of `I₁` in
increasing order of `ω`, then those of `I₂ \ I₁`, and so on, ending with `Q \ I_r`. This is a linear
extension: if `x < y`, then `x` lies in every `I_j` that contains `y`, so it comes in an earlier
segment or in the same one, and within a segment `ω(x) < ω(y)` puts it first. Its word increases
within each segment, so its descent set lies in `T`. Conversely, from a linear extension with
descent set in `T`, the first `a_j` elements form lower sets `I_j`, and listing each segment by
increasing `ω` returns the extension, since its word increases within segments. So `α(T)` is the
number of linear extensions with descent set contained in `T`, and inclusion and exclusion as in 6.1
gives the claim.

*Needs:* EulerianPosetsAndCdIndex §1.2 (`flagF`, `flagH`, copied); Mathlib `LowerSet`,
`LowerSet.Iic`, `GradeMinOrder`, `Set.ncard`, `Nat.covBy_iff_add_one_eq`,
`Finset.sum_powerset_neg_one_pow_card`.

**Checks.**

- `Q` with `1 < 3`, `2 < 3`, `2 < 4` and the identity labelling ([EC1, Fig. 3.25], labels
  `1, …, 4`): the linear extensions `1234, 1243, 2134, 2143, 2413` have descent sets `∅, {3},
  {1}, {1, 3}, {2}`; the eight lower sets give `β = 1` at `∅, {1}, {2}, {3}, {1, 3}` and `β = 0`
  at `{1, 2}, {2, 3}, {1, 2, 3}`.
- `Q` an antichain on `n` elements: the lower sets are all subsets, and `β(S)` is the number of
  permutations of `n` letters with descent set `S` [EC1, Cor. 3.13.2]; for `n = 3`,
  `β({1}) = 2`.
- Hypothesis: `Q = {x < y}` labelled `ω(x) = 1`, `ω(y) = 0` is not naturally labelled. The lower
  sets form a three-element chain with `β({1}) = α({1}) − α(∅) = 0`, but the one linear
  extension `x, y` has the word `1 0`, with descent set `{1}`.

### Examples

- For a natural labelling `ω`, labelling a cover `I ⋖ J` of lower sets by `ω` of the element of
  `J \ I` is an R-labelling: the increasing chain from `K` to `K'` adds at each step the element
  of least label that can be added [EC1, Example 3.14.3]. For it, the maximal chains are the
  linear extensions and their label words are the words of 6.3, so 6.1 and 6.3 count the same
  chains.

### Dependencies

EulerianPosetsAndCdIndex §§1.1 and 1.2; Mathlib `LowerSet`, `Set.ncard`,
`Finset.sum_powerset_neg_one_pow_card`, `Ring.descPochhammer_eq_factorial_smul_choose`.

## Scope and ownership

- Mathlib owns the incidence algebra with `IncidenceAlgebra.mu`, its recurrences, duality
  (`mu_toDual`) and the product of two posets (`mu_prod_mu`), the semimodularity classes, gradings
  (`GradeOrder`, `GradeMinOrder`), `Setoid` with its complete lattice and `Submodule` with its
  modular lattice. It has no Möbius function of a finite product of more than two factors, of
  isomorphic intervals, of semimodular, subspace, partition or distributive lattices, and no
  R-labelings.
- Tau Ceti owns Weisner's theorem (`IncidenceAlgebra.sum_filter_sup_eq_mu_eq_zero`),
  used here; P. Hall's theorem (`TauCeti.exists_finset_isAtom_sup_eq_of_mu_ne_zero`), that
  `μ(⊥, x) ≠ 0` in a locally finite join-semilattice with `⊥` only if `x` is the supremum of a
  finite set of atoms, which is 5.1 for `s = ⊥`; and the Möbius function of the lattice of
  noncrossing partitions (`TauCeti.NoncrossingPartition.mu_bot_top`), a different lattice from that
  of Layer 4.
- EulerianPosetsAndCdIndex owns the zeta polynomial and Hall's theorem (its 1.1) and the
  flag f- and h-vectors (its 1.2), which Layer 6 uses; it lists R-labelings and rank-selected
  Möbius invariants of distributive lattices [EC1, §3.13–3.14] as not treated there, and Layer 6
  treats them. TuttePolynomialAndArrangements uses Mathlib's Möbius function of
  intersection posets for characteristic polynomials. ArithmeticStatisticsPartIV §3.2 owns the
  Gaussian binomial coefficients and the count of subspaces of `F_q^n`; 3.1 does not use them.
  FiniteGroupInvariants §5.1 plans P. Hall's vanishing theorem for subgroup lattices
  (`μ(H, G) = 0` unless `H` is an intersection of maximal subgroups), by the crosscut theorem; in
  the order dual of the interval `[H, G]` of `Subgroup G` it is a case of 5.1 here, which does
  not restate it.
- *Generality.* 2.3 takes the grading as an instance. Every finite upper semimodular lattice has
  one (the graded step of the route of 2.1); a locally finite upper semimodular lattice with no
  `ℕ`-valued grading, such as `ℤ`, is outside 2.3.
- The grading of the lower sets of a finite poset by cardinality and the decomposition of an
  interval of partitions on `Setoid` are proved here, in 6.3 and in the route of 4.1. The lattice
  structure on `Finpartition` and its grading belong to GradedPosetsAndGeometricLattices (its 1.2),
  and the interval decomposition on `Finpartition`, with a `Setoid` form stated as a target of its
  own, to ExponentialStructuresAndPartitionLattice (its 1.1).
- IncidenceAlgebrasAndBinomialPosets owns the Möbius algebra and the crosscut theorem [EC1,
  Thm. 3.9.2, Cor. 3.9.4] (its 3.1–3.2), the identity
  `∑_π μ(0̂, π) x^(#π) = x (x − 1) ⋯ (x − n + 1)` for partitions [EC1, (3.38)] (its 3.3), and the
  characteristic polynomials of graded posets (its 3.4).
- Not treated here: the flag h-vector of the subspace lattice [EC1, Thm. 3.13.3], which is
  LabelledPosetsAndRankSelection §3.3; R-labelings of supersolvable and of semimodular lattices
  [EC1, Examples 3.14.4 and 3.14.5], which [EC1] states without proof; EL- and CL-labelings and
  shellability.
- *Prior formalization.* The repository `facebookresearch/atlas-lean` (commit `f99a5a5dc`; its
  licence file restricts use for machine-learning development) proves, in
  `MathlibExt/Order/IncidenceAlgebra/Lattice.lean`, Weisner's theorem in meet form
  (`sum_mu_top_of_inf_eq_bot`) and the crosscut theorem (`mu_bot_top_eq_sum_crosscut`,
  `mu_bot_top_eq_sum_powerset`) for a finite bounded lattice; [EC1] derives from it the vanishing
  `μ(0̂, 1̂) = 0` when `0̂` is not a meet of coatoms, the whole-lattice dual form of 5.1, which is
  not stated there as a theorem. In `MathlibExt/Order/IncidenceAlgebra/MoebiusInversion.lean` it
  proves the pointwise product theorem for two factors (`mu_prod_apply`) and the Möbius function
  of the boolean algebra `Finset ι` (`mu_finset_of_subset`), the case of the Example of Layer 1; in
  `MathlibExt/Order/IncidenceAlgebra/PhilipHall.lean` Philip Hall's chain formula
  (`mu_eq_sum_chainCount`); and `MathlibExt/Combinatorics/Poset/Basic.lean` defines flag f- and
  h-vectors (`flagFVector`, `flagHVector`) without theorems about them. The repository
  `n1stal/conjecture-lab` (commit `5dea44568b`, Apache-2.0) proves, in
  `InverseZProjective/SubspaceMobius.lean`,
  `InverseZProjective.GaussianIncidence.subspace_mu_closed`: for a finite-dimensional space over a
  finite field, `μ(U, W) = (−1)^m q^(m choose 2)` in the whole subspace lattice,
  `m = dim W − dim U`, through a general Möbius formula for posets whose layers are counted by
  Gaussian coefficients; 3.1 states the interval form without the finite-dimensionality of `V` and
  is proved by the coatom recurrence. The repository
  `LStar404/tournament-hamiltonian-counts-20261028` (commit `7a3e3afae1`, no licence file) proves,
  in `formal/TournamentHamiltonian/PartitionWeights.lean`, invariance under order isomorphisms and
  the product formula for values `μ(⊥, x)` in finite posets with a least element
  (`mu_bottom_orderIso`, `mu_bottom_pi`), the restriction `mu_bottom_Iic`, and
  `partition_mu_eq_product_blocks`, `μ(⊥, π) = ∏ μ(⊥, ⊤)` over the blocks of `π` on `Setoid κ`, with
  the values for blocks of one and two elements; 1.1 and 1.2 treat arbitrary intervals of locally
  finite posets, and 4.1 the general interval `[σ, π]` with its closed form. The repository
  `cslib-community/cslib-frontier` (commit `2fa0fb67`, Apache-2.0) proves, in
  `CslibFrontier/Foundations/Combinatorics/SetPartition/JoinMatrix.lean`,
  `Cslib.SetPartition.mu_top`: on `Setoid α`, `μ(x, ⊤) = (−1)^(b−1) (b − 1)!` for a partition `x`
  with `b` blocks, which is the case `π = ⊤` of 4.1, by counting maps rather than by Weisner's
  theorem.

  The repository `google-deepmind/formal-papers` (commit `73c76b4ba`, Apache-2.0) proves in its
  library `PaperLib` the following. `PaperLib/Order/MobiusInversion/ZetaPolynomial.lean`,
  `IncidenceAlgebra.mu_pi_apply`: `μ(x, y) = ∏_i μ(x i, y i)` for a finite product of locally finite
  posets, with coefficients in any commutative ring. This is 1.2, proved there at our generality;
  that repository is not a dependency of Tau Ceti, so the statement remains a target here.
  `PaperLib/Order/MobiusInversion/RLabeling.lean`,
  `IncidenceAlgebra.signed_mu_eq_card_fallingChains`: for an R-labeling with values in a linear
  order of a locally finite poset ranked by `rk`, `(−1)^(rk b − rk a) μ(a, b)` is the number of
  maximal chains of `[a, b]` with strictly decreasing labels, for every `a ≤ b`. This is 6.2, for
  every interval rather than `[0̂, 1̂]`, with its own definitions of R-labelings and of chains
  (finite sets rather than maps from `Fin (n + 1)`); it is proved there up to that translation, and
  since that repository is not a dependency of Tau Ceti, 6.2 remains a target here.
  `PaperLib/Combinatorics/OrderPolytope/FlagHVector.lean`,
  `Order.cast_card_jordanHolderSet_descentSet_eq_flagHCount` with
  `Order.linearExtensionDescentSetEquivJordanHolderSet`: for a natural labelling of a finite poset,
  the linear extensions with descent set `S` are counted by `flagHCount`, a flag h-vector of the
  lattice of lower sets defined through families of lower sets of given sizes. This is 6.3 up to the
  translation between that definition and our `flagH` of `LowerSet Q`, which is built from chains;
  6.3 remains a target here for the same reason. In other forms or generality, PaperLib has:
  `IncidenceAlgebra.mu_orderIso` (`PaperLib/GroupTheory/Subgroup/MobiusIndex.lean`), invariance of
  `μ` under an order isomorphism of the whole posets, and `IncidenceAlgebra.mu_subtype_Icc`
  (`PaperLib/Order/MobiusInversion/Inversion.lean`), `μ` computed inside a closed interval, which
  together give 1.1, not stated there; `isUpperModularLattice_iff_isWeakUpperModularLattice`
  (`PaperLib/Order/ModularLattice/BirkhoffKuroshOreSemimod/SemimodularGeometricLattice.lean`), the
  equivalence of 2.1 for lattices of finite dimension (`FiniteDimensionalOrder`), where 2.1 assumes
  local finiteness, which neither implies nor follows from finite dimension;
  `Matroid.rota_flatMobius_sign_pos` (`PaperLib/Combinatorics/MatroidHodge/WhitneyPolynomial.lean`),
  Rota's sign theorem in the strict form `0 < (−1)^(r(F) − r(G)) μ(G, F)` for the lattice of flats
  of a finite matroid, a finite geometric lattice, where 2.3 treats graded upper semimodular locally
  finite lattices, in which `μ` can vanish; `IncidenceAlgebra.mu_submodule_of_le`
  (`PaperLib/LinearAlgebra/FiniteDimensional/SubspaceMobius.lean`),
  `μ(U, W) = (−1)^m q^(m choose 2)` in the subspace lattice of a finite-dimensional space over a
  finite division ring, where 3.1 computes `μ` inside the interval, over a field, with `V`
  arbitrary; in the same file `IncidenceAlgebra.mu_bot_eq_zero_of_sSup_atoms_ne`, `μ(⊥, x) = 0` in a
  locally finite complete lattice when `x` is not the supremum of the atoms below it;
  `IncidenceAlgebra.mu_finpartition_int` (`PaperLib/Order/Partition/Mobius.lean`), the closed form
  of 4.1, `μ(P, Q) = (−1)^(#P − #Q) ∏_{B ∈ Q} (k_B − 1)!`, `k_B` the number of blocks of `P` in `B`,
  on `Finpartition s` for a finite set `s`, where 4.1 is stated on `Setoid α`; the crosscut theorem
  (`IncidenceAlgebra.mu_bot_top_eq_sum_powerset_of_isLowerCrossCut` and its upper form) and
  `IncidenceAlgebra.mu_bot_top_eq_zero_of_sup_atomFinset_lt_top`
  (`PaperLib/Combinatorics/Enumerative/CrossCut.lean`), `μ(⊥, ⊤) = 0` in a bounded locally finite
  lattice when the join of the atoms is below `⊤`, the case `[s, t] = [⊥, ⊤]` of 5.1; and
  `IncidenceAlgebra.mu_distribLattice_apply`
  (`PaperLib/Order/MobiusInversion/CrapoComplement.lean`), at the generality of 5.2: in a locally
  finite distributive lattice `μ(u, v)` is `(−1)^k`, `k` the number of atoms of `[u, v]`, when
  `u ≤ v` and `[u, v]` is relatively complemented, and `0` otherwise, where 5.2 has the condition
  that `v` is the join of the atoms of `[u, v]`, whose equivalence with relative complementation is
  not proved there. The repository `google-deepmind/formal-papers-2024` (commit `6af5c4815`,
  Apache-2.0), in `arxiv/2406.18932/Papers/arxiv_2406_18932/`, proves `abIndex_eq_sum_statMon_empty`
  (`ExtendedAbExpansion.lean`): for an R-labeling of a finite bounded graded poset the ab-index is
  the sum over maximal chains of the monomials recording their descents, from which 6.1, the count
  for each `S`, follows by comparing coefficients, a step not taken there; and
  `neg_one_pow_mul_posetMu_eq_card_isStrictlyDec` (`StanleyMobius.lean`), the statement of 6.2 for
  every interval of a finite graded poset, with its own Möbius function `posetMu`. None of these
  repositories states the coatom recurrence 2.2, Rota's sign theorem beyond lattices of flats of
  matroids, or 6.1 as a count for each `S`.

## Exact supplier contracts

### From Mathlib

- `IncidenceAlgebra.mu`, `IncidenceAlgebra.mu_apply`, `IncidenceAlgebra.mu_eq_neg_sum_Ico_of_ne`,
  `IncidenceAlgebra.sum_Icc_mu_right`, `IncidenceAlgebra.mu_toDual`
  (`Mathlib/Combinatorics/Enumerative/IncidenceAlgebra.lean`; `[PartialOrder α]`,
  `[LocallyFiniteOrder α]`, `[DecidableEq α]`, coefficients in a ring): 1.1, 1.2, 3.1, 4.1, 5.1,
  6.2.
- `Pi.instLocallyFiniteOrder`, `Pi.Icc_eq` (`Mathlib/Data/Pi/Interval.lean`; `[Fintype ι]`,
  `[DecidableEq ι]`): 1.2. `Finset.prod_univ_sum`: 1.2.
- `IsUpperModularLattice`, `IsWeakUpperModularLattice`, `IsModularLattice.to_isUpperModularLattice`
  (`Mathlib/Order/ModularLattice.lean`): Layer 2, 3.1. `GradeOrder`, `GradeMinOrder`,
  `CovBy.grade` (`Mathlib/Order/Grade.lean`): 2.3, Layer 6.
- `Set.Icc.lattice` (`Mathlib/Order/LatticeIntervals.lean`): 2.1, 2.2.
  `Subtype.instLocallyFiniteOrder` (`Mathlib/Order/Interval/Finset/Defs.lean`): 2.2.
- `Submodule.instIsModularLattice` (`Mathlib/LinearAlgebra/Span/Basic.lean`),
  `Submodule.finrank_sup_add_finrank_inf_eq`
  (`Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean`),
  `Submodule.finrank_lt_finrank_of_lt`, `Submodule.comapMkQRelIso`, `Submodule.mapIic`,
  `Submodule.submoduleOf`, `Module.finite_of_finite`, `Subspace.dual_finrank_eq`,
  `Module.forall_dual_apply_eq_zero_iff`, `Module.card_eq_pow_finrank`
  (`Mathlib/FieldTheory/Finiteness.lean`; `[Fintype K]`, `[Fintype V]`): 3.1.
- `Setoid.completeLattice`, `Setoid.correspondence` (`Mathlib/Order/Setoid/Basic.lean`),
  `Setoid.classes` (`Mathlib/Order/Setoid/Partition.lean`), `Fintype.toLocallyFiniteOrder`: 3.1,
  4.1.
- `Finset.sum_powerset_neg_one_pow_card`, `Finset.sum_comm`: 6.1, 6.3.
- `Ring.descPochhammer_eq_factorial_smul_choose` (`Mathlib/RingTheory/Binomial.lean`): 6.2.
- `LowerSet`, `LowerSet.Iic`, `Set.ncard`, `Nat.covBy_iff_add_one_eq`: 6.3, with the grading
  `instGradeMinOrderLowerSet`.

### From Tau Ceti

- `IncidenceAlgebra.sum_filter_sup_eq_mu_eq_zero`
  (`TauCeti/Combinatorics/Enumerative/IncidenceAlgebra.lean`; `[AddCommGroup 𝕜]`, `[One 𝕜]`,
  `[SemilatticeSup α]`, `[LocallyFiniteOrder α]`, `[DecidableEq α]`, `¬a ≤ c`): Weisner's theorem
  `∑_{x ∈ [c, d], x ⊔ a = d} μ(c, x) = 0`; in a finite lattice with `c = ⊥`, `d = ⊤` the hypothesis
  reads `a ≠ ⊥`; 2.2, 4.1.

### From TauCetiRoadmap.EulerianPosetsAndCdIndex

- 1.1 `eval_zetaPoly` with `numChains` and `zetaPoly` (`[PartialOrder P]`, `[Fintype P]`,
  `[DecidableEq P]`, `[LocallyFiniteOrder P]`, `[DecidableLE P]`): at `m = 1`,
  `Z(a, b; −1) = μ(a, b)` over `ℚ`; 6.2.
- 1.2 `flagF`, `flagH`: copied verbatim into this roadmap's namespace; 6.1, 6.2, 6.3.

## References

- [EC1] R. P. Stanley, *Enumerative Combinatorics, Volume 1*, second edition, Cambridge
  University Press, 2012. The text read is the author's version of 15 July 2011,
  https://math.mit.edu/~rstan/ec/ec1.pdf, and all locators and page numbers refer to it:
  Prop. 3.3.2 (pp. 286–287), Prop. 3.8.2 and Example 3.8.3 (pp. 305–306), Cor. 3.9.3 (Weisner,
  p. 314), Cor. 3.9.5 and Example 3.9.6 (p. 316), §3.10 with (3.33), Prop. 3.10.1 and
  Example 3.10.2 (p. 317), Example 3.10.4 (pp. 318–319), §3.13 with (3.54), Thm. 3.13.1 and
  Cor. 3.13.2 (pp. 335–337), Definition 3.14.1, Thm. 3.14.2 and Example 3.14.3 (pp. 338–339),
  and the Notes to Chapter 3 (pp. 391–392), which attribute Prop. 3.10.1 to Rota (for geometric
  lattices) and (3.34) to P. Hall.
- [Rota] G.-C. Rota, *On the foundations of combinatorial theory I. Theory of Möbius functions*,
  Z. Wahrscheinlichkeitstheorie 2 (1964), 340–368: §3, Prop. 5 (products, p. 345); §5, Example 1
  (distributive lattices, pp. 349–350), the Corollary of Prop. 4 (Weisner) and Example 2 (subspaces,
  pp. 351–352); §7, Thm. 4 (the sign in geometric lattices, p. 357) and Example 1 (partitions,
  p. 359).
- [Ardila] F. Ardila, *Algebraic and geometric methods in enumerative combinatorics*, in M. Bóna
  (ed.), *Handbook of Enumerative Combinatorics*, CRC Press, 2015, 3–172; arXiv:1409.2562, whose
  numbering is used: Thm. 4.5.1 and §4.5.4, items 5, 8, 9 and (22).
- [Wachs] M. L. Wachs, *Poset topology: tools and applications*, in *Geometric Combinatorics*,
  IAS/Park City Math. Ser. 13, Amer. Math. Soc., 2007, 497–615; arXiv:math/0602226, whose numbering
  is used: §3.4, Thm. 3.4.1, the remarks after it and Example 3.4.3.
