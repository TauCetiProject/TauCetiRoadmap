# Roadmap: Exponential structures and multiplicative functions on the partition lattice

**Summary.** The set partitions of a finite set, ordered by refinement, form the partition
lattice `Π(s)`. Its lower intervals are products over blocks: the partitions below `π` are the
families of partitions of the blocks of `π`. Its upper intervals are partition lattices of the
block set: the partitions above `σ` are the partitions of the set of blocks of `σ`. Together these
make every interval a product of smaller partition lattices: for `σ ≤ π`, the interval `[σ, π]`
is the product, over the blocks `B` of `π`, of the partition lattice of the set of blocks of `σ`
contained in `B`. This roadmap builds the enumerative theory that rests on that fact.

The first main theorem concerns incidence functions. A sequence `F = (F_n)` of incidence functions
on the lattices `Π_n = Π({1, …, n})` is multiplicative with `f` when
`F_n(σ, π) = ∏_{B ∈ π} f(number of blocks of σ in B)` for all `σ ≤ π`. Over any commutative ring
the convolution `FG`, taken in the order of the incidence algebra (`F` on the lower part of an
interval, `G` on the upper), of two multiplicative sequences is multiplicative, the identity and the
zeta function are multiplicative, and the inverse of a multiplicative unit is multiplicative. Its
value at size `n` is `∑_k g(k) B_{n,k}(f(1), f(2), …)`, with the partial Bell polynomials
`B_{n,k}`. Over a commutative `ℚ`-algebra, in particular over every field of characteristic zero,
the exponential series `E_F = ∑_{n ≥ 1} F_n(0̂, 1̂) xⁿ/n!`, starting at size one, is a bijection from
the multiplicative sequences onto the power series with constant term `0`, and
`E_{FG} = E_G(E_F)`: convolution becomes composition with the order of the factors reversed. This
holds for every pair of multiplicative sequences, also when `f(1) = 0`; the multiplicative units,
which form a group, are those with `f(1)` invertible, and they correspond to the series with
invertible linear coefficient. In particular `E_μ = log(1 + x)`, which recovers
`μ_{Π_n}(0̂, 1̂) = (−1)^{n−1}(n − 1)!`. The lower-interval sums `∑_{#π = k} F_n(0̂, π)` are the
entries of the Bell matrix of `E_F`, and these matrices multiply in the order of the incidence
algebra: `L(FG) = L(F) L(G)`.

The second is the exponential formula for exponential structures. An exponential structure is a
sequence of finite posets `Q_n` with a top element, whose maximal chains have `n` elements, whose
upper intervals are partition lattices and whose lower sets are products `Q_{b_1} × ⋯ × Q_{b_m}`
with `b_1 + ⋯ + b_m = n` matching a product decomposition of the interval above a minimal
element. Every element `π` then has a well defined type, a partition `λ(π)` of `n`. With
`M(n)` the number of minimal elements of `Q_n`,
`∑_n (∑_{π ∈ Q_n} g(ℓ(λ(π))) ∏_{i ∈ λ(π)} f(i)) xⁿ/(n! M(n))` is the composite of
`∑ g(k) xᵏ/k!` with `∑_{n ≥ 1} f(n) xⁿ/(n! M(n))`. The partitions of `{1, …, r} × {1, …, n}`
into blocks whose `r` slices have equal size form an exponential structure with `M(n) = n!^{r−1}`.
The case `r = 2` decomposes every `n × n` matrix of natural numbers with all row and column sums
`t ≥ 1` into irreducible components: the numbers `H_n(t)` of such matrices satisfy
`∑ H_n(t) xⁿ/n!² = exp ∑ f_t(n) xⁿ/n!²`, with `f_t(n)` the number of irreducible ones, and
`∑ H_n(2) xⁿ/n!² = (1 − x)^{−1/2} e^{x/2}`.

The partition lattice, its lattice structure, its grading and its upper and lower intervals are
those of GradedPosetsAndGeometricLattices. BellPolynomialsAndRiordanArrays supplies the partial
Bell polynomials, the Faà di Bruno formula, the Bell matrices with their multiplicativity and the
count of set partitions by block type; this roadmap identifies the lower-interval sums of the
partition lattices with its Bell matrices. MobiusFunctionsOfLattices computes the Möbius function
of the partition lattice with its own proof, on `Setoid`, of the interval decomposition, which
agrees with the one proved here; neither roadmap uses the other's. The compositional formula over
`Π_n` comes from SymbolicMethodAndCombinatorialClasses and ExponentialFormulaAndLabelledStructures;
the exponential structures generalize it. LatticePointEnumeration supplies the magic squares whose
decomposition into components Layer 4 studies.

Layer 1 proves the interval decomposition of the partition lattice and the facts about finite
products of posets that Layers 2 to 4 use, among them that a product of partition lattices
determines its factors. Layer 2 builds multiplicative functions, the composition monoid of power
series, the convolution theorem and the lower-interval sums. Layer 3 builds exponential structures,
their types and the exponential formula, with the r-partitions. Layer 4 applies it to matrices with
constant line sums.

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
  finite poset (`Fintype.toLocallyFiniteOrder`); any two such instances are equal. The product is
  `(FG)(σ, π) = ∑_{σ ≤ τ ≤ π} F(σ, τ) G(τ, π)`: the left factor is evaluated on the lower part
  `[σ, τ]` and the right factor on the upper part `[τ, π]`.
- **Series.** `R⟦X⟧` is Mathlib's `PowerSeries`. `A.subst B` is Mathlib's substitution, written
  `A(B)`, used only for `B` with constant coefficient `0`. `egf a = ∑ aₙ Xⁿ/n!` is the exponential
  generating function of ExponentialFormulaAndLabelledStructures §1.1; `exp`, `log` are Mathlib's
  `PowerSeries.exp` and `PowerSeries.log` (the series of `log(1 + X)`), and `exp C` means
  `(exp K).subst C`. `K` is a commutative `ℚ`-algebra wherever a series has denominators; `R` is a
  commutative ring otherwise; counts are natural numbers (`Finset.card`, `Nat.card`).
- **Bell polynomials.** `B_{n,k}` is `MvPolynomial.partialBell` of BellPolynomialsAndRiordanArrays
  §4.1, a polynomial in the variables `x_m = X m`; `B_{n,k}(f)` for `f : ℕ → R` is its evaluation
  `MvPolynomial.eval f`, in which `f(0)` never enters. `[g, h]` is the exponential Riordan array
  `expRiordanArray g h` of BellPolynomialsAndRiordanArrays §6.1, and `[1, h]` is the Bell matrix of
  `h`.
- **Composition.** In the composition monoid of §2.2, as for Tau Ceti's
  `TauCeti.FormalCoordinate`, the product `φ * ψ` is the composite `φ(ψ) = φ.subst ψ`.
- **Products of posets.** A finite product is the dependent function type `∀ i, P i` with the
  componentwise order; a product `Π_{b_1} × ⋯ × Π_{b_m}` is `(j : Fin m) → Π_{b j}`. Products
  are given by functions `b : Fin m → ℕ`, and the multiset of their factors is
  `univ.val.map b`.
- **Exponential structures.** Axiom (E3) is read simultaneously: for `π` and a minimal `ρ ≤ π`,
  one list `b` with `∑ b_j = n` gives both `[ρ, π] ≅ ∏ Π_{b_j}` and `Λ_π ≅ ∏ Q_{b_j}`, where
  `Λ_π = {σ ≤ π}`. §3.1 proves that, given the other axioms, this is equivalent to asking only for
  the second isomorphism, so the choice of reading does not change the class of structures. The
  family is indexed by `ℕ` with `Q_0` a single element, so that `M(0) = 1` and the formulas of §3.2
  hold at `n = 0` without a separate convention. A type is a `Nat.Partition n`.
- **Matrices.** A line-sum matrix is `A : Matrix m m ℕ` over a finite type `m` with every row
  sum and every column sum equal to `r`; for `m = Fin n` these are the magic squares of size `n`
  and line sum `r` of LatticePointEnumeration §6.1, counted by `H_n(r)`. Components are pairs
  `(S, T)` of a row set and a column set.

## Layer 1: the partition lattice and finite products

### 1.1 Intervals of the partition lattice

For partitions `σ ≤ τ` of a finset `s` and a finset `B`, let `τ|_{σ,B}` be the partition of the
set `σ.parts.filter (· ⊆ B)` in which two blocks of `σ` lie in one block when they lie in the
same block of `τ` (Mathlib's `Finpartition.ofSetoid` of the kernel of "the block of `τ`
containing it").

The upper and lower intervals, `Set.Ici σ ≃o Finpartition (univ : Finset σ.parts)` and
`Set.Iic π ≃o ((B : π.parts) → Finpartition B)` (`Finpartition.exists_orderIso_Ici`,
`Finpartition.exists_orderIso_Iic`), are GradedPosetsAndGeometricLattices §1.2. This section owns
the decomposition of a general interval, with the correspondence of blocks that Layers 2 and 3 count
with, and states its relabelling and `Setoid` forms.

- **The interval decomposition (5.11)** (`Finpartition.exists_orderIso_Icc`). For `σ ≤ π`, the map
  `τ ↦ (τ|_{σ,B})_{B ∈ π.parts}` is an order isomorphism from `Set.Icc σ π` onto
  `(B : π.parts) → Finpartition (σ.parts.filter (· ⊆ B))`. For `τ` in the interval and `B ∈ π`,
  `D ↦ σ.parts.filter (· ⊆ D)` is a bijection from the blocks of `τ` inside `B` onto the blocks
  of `τ|_{σ,B}`; in particular `#τ = ∑_B #(τ|_{σ,B})`.
- **Relabelling** (`Finpartition.exists_orderIso_map_equiv`). An equivalence `e : α ≃ β` gives an
  order isomorphism `Finpartition s ≃o Finpartition (s.map e)` preserving block types, the transport
  of blocks along `e` (Mathlib's `Finpartition.map` along the order isomorphism of finsets induced
  by `e`); the bundled isomorphism, which Mathlib does not have at the pin, takes the name
  `Finpartition.congr`. For finite types, `Π(univ α) ≃o Π(univ β)`; hence `Π(s) ≃o Π_{#s}` for every
  finset `s`.
- **The decomposition on `Setoid`** (`Setoid.exists_orderIso_Icc`). For a finite type `α` and
  `σ ≤ π` in `Setoid α`, `Set.Icc σ π` is order-isomorphic to
  `(c : π.classes) → Setoid {x // x ∈ σ.classes ∧ x ⊆ c}`: `τ` goes to the family of relations "in
  the same class of `τ`" on the classes of `σ`. This is compatible with the `Finpartition` form
  along the isomorphism `Finpartition univ ≃o Setoid α`, which is
  `Finpartition.exists_orderIso_setoid` of GradedPosetsAndGeometricLattices §1.2
  (`Finpartition s ≃o Setoid s`) at `s = univ`, carried along `univ ≃ α`.

*Source:* EC2 (5.11); EC1 Example 3.10.4; Doubilet–Rota–Stanley, §5.2; Axiom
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

### 1.2 Intervals, minimal elements and maximal chains of finite products

For a family of partial orders `P i`:
- **Intervals** (`Pi.nonempty_orderIso_Icc`, `Pi.nonempty_orderIso_Iic`).
  `Set.Icc x y ≃o ∀ i, Set.Icc (x i) (y i)` and `Set.Iic x ≃o ∀ i, Set.Iic (x i)`, by restriction
  of coordinates; Mathlib's `Set.pi_univ_Icc` is the equality of underlying sets.
- **Minimal elements** (`Pi.isMin_iff`, `Pi.card_isMin`). `x` is minimal exactly when every `x i`
  is (one direction is Tau Ceti's `IsMin.apply`), and, for a finite index type and finite `P i`,
  the number of minimal elements of `∀ i, P i` is the product of the numbers of minimal elements of
  the factors.
- **Maximal chains of products of partition lattices** (`ncard_of_isMaxChain_pi`). For
  `b : Fin m → ℕ` with every `b j ≥ 1`, every maximal chain of `(j : Fin m) → Π_{b j}` has
  `1 + ∑_j (b j − 1)` elements.

*Source:* EC2 §5.5, the properties of types following Definition 5.5.1; Stanley, *Exponential
structures*, 1978, §2, p. 74.

*Needs:* GradedPosetsAndGeometricLattices §§1.1–1.2; Tau Ceti `Pi.gradeMinOrder`, `IsMin.apply`;
Mathlib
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

*Source:* EC2 §5.5, the uniqueness of the exponents in the product decomposition following
Definition 5.5.1; Stanley, *Exponential structures*, 1978, §2, p. 74; Axiom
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

GradedPosetsAndGeometricLattices §§1.1–1.2; Tau Ceti `Pi.gradeMinOrder`, `IsMin.apply`; Mathlib
`Finpartition`, `Setoid`, `OrderIso`, `IsMaxChain`.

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
diagonal entries are `F_n(π, π) = f(1)^{#π}`, and by IncidenceAlgebrasAndBinomialPosets §1.2 an
element of an incidence algebra over a ring is a unit exactly when its diagonal entries are.
Inverses: for `f(1)` a unit, define `g` by
the recursion that makes `h = [n = 1]` (it solves for `g(n)` with coefficient `f(1)^n`), take `G'`
multiplicative with `g`; then `F G' = δ` by the composition law, so `G = G'`, `F` being a unit.

*Source:* EC2 §5.1, Lemma 5.1.10, Proposition 5.1.12; Doubilet–Rota–Stanley, §5.2; Axiom
 `EnumerativeCombinatorics/ExponentialFormula/MultiplicativeFunction.lean`.

*Needs:* §1.1; IncidenceAlgebrasAndBinomialPosets §1.2; Mathlib `IncidenceAlgebra`,
`IncidenceAlgebra.zeta`, `Fintype.toLocallyFiniteOrder`.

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
`0`, with the product `φ * ψ = φ.subst ψ` and the identity `X`. It is a monoid, with
the laws proved from Mathlib's associativity of substitution. Prove that an element is a unit exactly when its coefficient of `X` is a unit of `R`
(`FormalSubstitution.isUnit_iff`), and that `φ ↦ φ` is an isomorphism from Tau Ceti's group
`TauCeti.FormalCoordinate R` onto the group of units (`FormalSubstitution.nonempty_mulEquiv_units`),
with inverse Mathlib's compositional inverse `substInvOfIsUnit`.

Mathlib states associativity of substitution (`PowerSeries.subst_comp_subst_apply`) and has no
bundled monoid of substitutions; Tau Ceti bundles only the invertible ones.

*Needs:* Tau Ceti `TauCeti.FormalCoordinate`, `TauCeti.FormalCoordinate.toPowerSeries_mul`;
Mathlib `PowerSeries.subst`, `PowerSeries.HasSubst.of_constantCoeff_zero'`,
`PowerSeries.subst_comp_subst_apply`, `PowerSeries.subst_X`, `PowerSeries.X_subst`,
`PowerSeries.substInvOfIsUnit`.

**Checks.**
- `X² * (X + X²) = (X + X²)² = X² + 2X³ + X⁴`, while `(X + X²) * X² = X² + X⁴`: the monoid is not
  commutative, and the product is `φ(ψ)`, not `ψ(φ)`.
- `X²` is not a unit, its linear coefficient being `0`; `X + X²` is, with inverse
  `X − X² + 2X³ − 5X⁴ + ⋯`.

### 2.3 Convolution as composition of exponential generating functions

Over a commutative `ℚ`-algebra `K` (in particular over a field of characteristic zero), define the
exponential series of a sequence, starting at size one,
`E_F = egf (n ↦ if n = 0 then 0 else F_n(⊥, ⊤))` (`multiplicativeEGF`).

- **The composition law in Bell form** (`IsMultiplicativeWith.mul_apply_bot_top`). Over a
  commutative ring, for `F` multiplicative with `f`, `G` with `g` and `n ≥ 1`,
  `(FG)_n(⊥, ⊤) = ∑_{k ≤ n} g(k) B_{n,k}(f(1), f(2), …)`. Over `K` this is the coefficient of
  `xⁿ` in `E_{FG}` in exponential normalization.
- **Theorem 5.1.11** (`bijOn_multiplicativeEGF`, `multiplicativeEGF_mul`). `F ↦ E_F` is a
  bijection from the multiplicative sequences onto the series with constant coefficient `0`, and
  `E_{FG} = E_G(E_F)` for multiplicative `F` and `G`: the order of the factors is reversed. No
  hypothesis on `f(1)` or `g(1)` enters; the formula holds when the linear coefficient is `0`.
  Equivalently, `F ↦ E_F` is an isomorphism of monoids from `multiplicativeSubmonoid K` onto
  `(FormalSubstitution K)ᵐᵒᵖ` (`exists_mulEquiv_multiplicativeEGF`).
- **The group law.** That isomorphism restricts to an isomorphism from the group of units of
  `multiplicativeSubmonoid K`, the sequences with `f(1)` a unit, onto
  `(TauCeti.FormalCoordinate K)ᵐᵒᵖ`, the series with invertible linear coefficient (by §2.1, §2.2
  and `[x¹] E_F = f(1)`).
- **Values** (`multiplicativeEGF_one`, `multiplicativeEGF_zeta`, `multiplicativeEGF_mu`).
  `E_δ = X`, `E_ζ = exp − 1` and `E_μ = log`. Hence `μ_{Π_n}(⊥, ⊤) = (−1)^{n−1}(n − 1)!` for
  `n ≥ 1`.

*Route.* Bell form: group the partitions in the composition law of §2.1 by their number `k` of
blocks; the sum of `∏_{B ∈ π} f(#B)` over the `π` with `k` blocks is `B_{n,k}(f)` by the definition
of BellPolynomialsAndRiordanArrays §4.1. Theorem 5.1.11: the Faà di Bruno formula of
BellPolynomialsAndRiordanArrays §5.1 gives `n! [xⁿ] E_G(E_F) = ∑_k k! [xᵏ] E_G · B_{n,k}(E_F)`, where
`k! [xᵏ] E_G = g(k)` for `k ≥ 1`, the exponential coefficients of `E_F` are the `f(m)`, `m ≥ 1`, and
the term `k = 0` vanishes for `n ≥ 1` because `B_{n,0} = 0`; this is the Bell form. Bijectivity is
the existence and determination statement of §2.1. `E_μ` is the compositional inverse of
`E_ζ = exp − 1` by Proposition 5.1.12 and the second part, and Mathlib's
`PowerSeries.subst_log_exp_sub_one` identifies it with `log`.

*Source:* EC2 Theorem 5.1.11 (2nd ed. p. 8); Doubilet–Rota–Stanley, §5.2;
Comtet, Theorem 3.4A, [4c], p. 137 and Pitman, (1.11), p. 17, for the Bell form;
Bergeron–Labelle–Leroux, substitution of species, for composition as substitution; Axiom
`EnumerativeCombinatorics/ExponentialFormula/MultiplicativeFunction.lean`.

*Needs:* §§2.1–2.2; BellPolynomialsAndRiordanArrays §§4.1, 5.1; ExponentialFormulaAndLabelledStructures
§1.1; Tau Ceti `TauCeti.FormalCoordinate`; Mathlib `PowerSeries.exp`, `PowerSeries.log`,
`PowerSeries.subst_log_exp_sub_one`, `IncidenceAlgebra.mu`, `IncidenceAlgebra.mu_mul_zeta`.

**Checks.**
- Let `F = ζ` and `G` multiplicative with `g(1) = g(2) = 1` and `g(n) = 0` for `n ≥ 3`, so
  `E_G = X + X²/2`. Then `(FG)_4(⊥, ⊤) = #{π ∈ Π_4 : #π ≤ 2} = 1 + 7 = 8`, which is `4!` times the
  coefficient of `X⁴` in `E_G(E_F) = (e^{2X} − 1)/2`; and `(GF)_4(⊥, ⊤) = 10`, the partitions
  of `Fin 4` into blocks of size at most `2`, which is `4!` times the coefficient of `X⁴` in
  `E_F(E_G) = e^{X + X²/2} − 1`. Composing in the wrong order would give `10` for `FG`.
- Bell form for the same pair: `∑_k g(k) B_{4,k}(1, 1, …) = S(4, 1) + S(4, 2) = 1 + 7 = 8`.
- Linear coefficient zero: `F` multiplicative with `f(2) = 1` and `f(n) = 0` otherwise, so
  `E_F = X²/2` and `F` is not a unit. With `G = ζ`, `(FG)_4(⊥, ⊤) = 3`, the perfect matchings of
  `Fin 4`, and `4! [X⁴] (e^{X²/2} − 1) = 24/8 = 3`.
- `E_μ(E_ζ) = log(1 + (eˣ − 1)) = X = E_δ`.
- `μ_{Π_n}(⊥, ⊤) = 1, −1, 2, −6, 24` for `n = 1, …, 5`.

### 2.4 Lower intervals and Bell matrices

For `F : PartitionIncidence R` define the lower-interval sums
`L(F)_{n,k} = ∑_{π ∈ Π_n, #π = k} F_n(⊥, π)` (`lowerIntervalSum`).

- **Bell polynomials** (`IsMultiplicativeWith.lowerIntervalSum_eq`). If `F` is multiplicative with
  `f`, then `L(F)_{n,k} = B_{n,k}(f(1), f(2), …)` for all `n, k`.
- **The product rule** (`lowerIntervalSum_mul`). If `G` is multiplicative, then for every `F`,
  `L(FG)_{n,k} = ∑_{j ≤ n} L(F)_{n,j} L(G)_{j,k}`: the lower-interval matrices multiply in the
  order of the incidence algebra.
- **Bell matrices** (`IsMultiplicative.lowerIntervalSum_eq_expRiordanArray`). Over `K`, for
  multiplicative `F`, `L(F)_{n,k} = [1, E_F]_{n,k}`, the entry of the Bell matrix of `E_F`.

Corollaries in prose: column `k = 1` of the product rule is the Bell form of §2.3, since
`L(G)_{j,1} = g(j)` for `j ≥ 1`. Over `K`, by the Bell matrix identification and Theorem 5.1.11, the
product rule for multiplicative `F` and `G` is the multiplicativity
`B(E_G(E_F)) = B(E_F) B(E_G)` of BellPolynomialsAndRiordanArrays §5.2: the reversal of the order in
Theorem 5.1.11 and the reversal in the multiplicativity of Bell matrices cancel.

*Route.* Bell polynomials: `F_n(⊥, π) = ∏_{B ∈ π} f(#B)`, since the blocks of `⊥` in `B` are its
`#B` singletons; sum over the `π` with `k` blocks as in §2.3. Product rule:
`L(FG)_{n,k} = ∑_τ F_n(⊥, τ) ∑_{π ≥ τ, #π = k} G_n(τ, π)`. With `G` multiplicative with `g`, the
upper interval `Set.Ici τ ≃o Π(τ.parts)` of GradedPosetsAndGeometricLattices §1.2 matches the
blocks of `π` with the blocks of the corresponding partition of `τ.parts`, so the inner sum is the
sum over the partitions of the `#τ`-element set `τ.parts` into `k` blocks of `∏ g(#block)`, which is
`B_{#τ,k}(g) = L(G)_{#τ,k}` by the relabelling of BellPolynomialsAndRiordanArrays §4.1; group the
`τ` by `#τ = j`. Bell matrices: the first statement and `expRiordanArray_one_eq_eval_partialBell` of
BellPolynomialsAndRiordanArrays §6.4, whose evaluation at the exponential coefficients of `E_F`
is `B_{n,k}(f)`.

*Source:* Comtet, [3a'], p. 133, and Theorem 3.3A, p. 134; Pitman, (1.7), p. 16, and
Exercise 1.2.4, p. 19; EC2 §5.1.

*Needs:* §§2.1, 2.3; GradedPosetsAndGeometricLattices §1.2; BellPolynomialsAndRiordanArrays §§4.1,
5.2, 6.4.

**Checks.**
- `L(ζ)_{n,k} = S(n, k)`, the Stirling numbers of the second kind: rows `1`; `0 1`; `0 1 1`;
  `0 1 3 1`; `0 1 7 6 1`, the Bell matrix `[1, eᵗ − 1]` of `E_ζ`.
- `L(μ)_{n,k} = s(n, k)`, the signed Stirling numbers of the first kind: rows `1`; `0 1`;
  `0 −1 1`; `0 2 −3 1`; `0 −6 11 −6 1`, the Bell matrix `[1, log(1 + t)]` of `E_μ`.
- `L(δ)` is the identity matrix, and the product rule for `ζμ = δ` is Stirling orthogonality
  `∑_j S(n, j) s(j, k) = [n = k]`, checked for `n ≤ 5`.
- Order: for `F = ζ` and `G` as in the first Check of §2.3, `L(FG)_{4,1} = 8 = ∑_j L(F)_{4,j} L(G)_{j,1}`,
  while the product in the other order, `∑_j L(G)_{4,j} L(F)_{j,1}`, is `10`.

### Dependencies

Layer 1; GradedPosetsAndGeometricLattices §1.2; BellPolynomialsAndRiordanArrays §§4.1, 5.1, 5.2,
6.4; IncidenceAlgebrasAndBinomialPosets §1.2; ExponentialFormulaAndLabelledStructures §1.1; Tau Ceti
`TauCeti.FormalCoordinate`; Mathlib `IncidenceAlgebra`, `PowerSeries.subst`, `PowerSeries.exp`,
`PowerSeries.log`.

## Layer 3: exponential structures

### 3.1 Exponential structures, denominators and types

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
  element (`exists_isMin_le`); for every minimal `ρ`, `Set.Ici ρ ≃o Π_n` (from (E1), (E2) and the
  grading of GradedPosetsAndGeometricLattices §1.2); the `k` of (E2) is unique among `k ≥ 1`
  (`Π_0` and `Π_1` both have one element, so for the top of `Q n` both `k = 0` and `k = 1` serve).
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
  (`IsExponentialStructure.nonempty_orderIso_Ici`). Minimal elements have type `1ⁿ` and, for
  `n ≥ 1`, the top has type `(n)`.
- **The partition lattices** (`isExponentialStructure_partitionLattice`). `n ↦ Π_n` is an
  exponential structure with `M ≡ 1`, and the type of `σ` is its block type.

*Route for types.* Existence is (E3) for any minimal `ρ ≤ π`, which exists by finiteness.
Independence: `e` restricts to `[ρ, π] ≃o [⊥, e(π)]`, which is `∏_{B ∈ e(π)} Π_{#B}` by §1.1, so
§1.3 identifies every `b` with the block type of `e(π)`; for a second minimal `ρ' ≤ π` the lower
set `Λ_π` is the same.

*Source:* EC2 Definition 5.5.1 (2nd ed. p. 45); Stanley, *Exponential structures*, 1978, §2,
p. 74; Axiom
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

### 3.2 Counting by type and the compositional formula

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
§3.1, namely `n!/∏_i (i!)^{a_i} a_i!` by BellPolynomialsAndRiordanArrays §4.2. Theorem 5.5.4: by
Lemma 5.5.3, `h(n)/(n! M(n))` is a sum over `λ ⊢ n` that equals `1/n!` times the corresponding sum
for `Π_n` with weights `f(i)/M(i)`, which is SymbolicMethodAndCombinatorialClasses §4.5.

*Source:* EC2 Lemma 5.5.3, Theorem 5.5.4 (2nd ed. p. 48), Corollary 5.5.5; Stanley, *Exponential
structures*, 1978, Lemma 3.1, p. 76, Theorem 3.2, p. 77, and Corollary 3.3, p. 78; for `Q = Π`,
Bergeron–Labelle–Leroux, weighted species; Axiom
`EnumerativeCombinatorics/ExponentialFormula/ExponentialStructureFormula.lean`.

*Needs:* §3.1; BellPolynomialsAndRiordanArrays §4.2; SymbolicMethodAndCombinatorialClasses §4.5;
ExponentialFormulaAndLabelledStructures §1.1; Mathlib `PowerSeries.subst`, `PowerSeries.exp`.

**Checks.**
- `Q = Π`: `M ≡ 1` and Theorem 5.5.4 is the compositional formula of
  SymbolicMethodAndCombinatorialClasses §4.5. Lemma 5.5.3 on `Π_4`, `λ = (2, 1, 1)`: `6` partitions,
  and `6 · (2! · 1!² · 2! · 1!) = 24 = 4!`.
- 2-partitions (§3.3), `n = 2`: `λ = (2)` is the type of the top only, and
  `1 · (2! · M(2)) = 4 = 2! · M(2)`; `λ = (1, 1)` is the type of the `2` minimal elements, and
  `2 · (1 · 1 · 2!) = 4`.
- Corollary 5.5.5 for 2-partitions with `f(n) = [n ≥ 1]`: `#Q_n = n!² [Xⁿ] exp(∑_{n ≥ 1} Xⁿ/n!²)`,
  which is `1, 3, 16` for `n = 1, 2, 3`.

### 3.3 r-partitions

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
  one block when `α` is nonempty; `Set.Ici π ≃o Finpartition (univ : Finset π.parts)`;
  `Set.Iic π` is the product over the blocks `B` of `π` of the r-partitions of a set with
  `#(slice B 0)` elements; `RPartition 1 α ≃o Π(univ α)`.

*Route.* Verify the criterion of §3.1. Upper intervals: the coarsenings of `π` are r-partitions,
so `Set.Ici π` is the upper interval of `π` in `Finpartition (univ : Finset (Fin r × α))`, which
is `Π(π.parts)` by GradedPosetsAndGeometricLattices §1.2. Lower sets: an r-partition finer than
`π` is a family of balanced partitions of the blocks `B`, and a block with slices of size `b` is an
r-partition of a `b`-element set after relabelling each slice. Maximal chains: a maximal chain runs
from a minimal element to the top, and `Set.Ici ρ ≅ Π_n` for minimal `ρ`.

*Source:* EC2 Example 5.5.2(d) (2nd ed. p. 47); Stanley, *Exponential structures*, 1978,
Example 2.5, p. 76; Axiom
`EnumerativeCombinatorics/ExponentialFormula/RPartition.lean`, `RPartitionBasic.lean`.

*Needs:* §§1.1, 1.2, 3.1; GradedPosetsAndGeometricLattices §§1.1–1.2; Mathlib `Finpartition`,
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

## Layer 4: matrices with line sums r

### 4.1 Components and irreducible components

For `A : Matrix m m ℕ` and `r ∈ ℕ`, a *component* of `A` (`IsLineSumComponent r A S T`) is a pair
of finsets `(S, T)` with `S` nonempty, `#S = #T`, `∑_{j ∈ T} A i j = r` for `i ∈ S` and
`∑_{i ∈ S} A i j = r` for `j ∈ T`. It is *irreducible* (`IsIrreducibleComponent`) when no other
component `(S', T')` has `S' ⊆ S` and `T' ⊆ T`; `A` is irreducible when `(univ, univ)` is an
irreducible component. `lineSumMatrices n r` is the finite set of magic squares of size `n` and
line sum `r`, with `#lineSumMatrices n r = H_n(r)` (`card_lineSumMatrices`). Let `A` be a line-sum
matrix with line sum `r ≥ 1`.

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

*Source:* EC2 §5.5, the discussion preceding Proposition 5.5.8; Anand–Dumir–Gupta; Axiom
 `EnumerativeCombinatorics/ExponentialFormula/LineSumComponent.lean`.

*Needs:* §3.3; LatticePointEnumeration §6.1.

**Checks.**
- A permutation matrix (`r = 1`) of size `n` has the `n` irreducible components
  `({i}, {σ i})`.
- `[[1, 1], [1, 1]]` with `r = 2` is irreducible: no entry is `2`.
- `r ≥ 1` is needed: for `r = 0` the zero matrix has every `({i}, {j})` as an irreducible
  component, and these overlap.

### 4.2 The exponential formula for line-sum matrices

Let `f_r(n)` be the number of irreducible line-sum matrices of size `n` (`irreducibleCount`), so
`f_r(0) = 0` and `f_r(1) = 1`, and let `H*(n, r)` be the number of line-sum matrices of size `n`
with no entry equal to `r`. Over a commutative `ℚ`-algebra `K`, write `∑ a(n) Xⁿ/n!²`
(`sqFactorialEGF`) for the series with these coefficients.

- **Proposition 5.5.8** (`sqFactorialEGF_lineSum_eq_exp`). For `r ≥ 1` and every `t : ℕ → K`,
  `∑_n (∑_A ∏_{(S, T) irreducible} t(#S)) Xⁿ/n!² = exp ∑_{n ≥ 1} f_r(n) t(n) Xⁿ/n!²`, the inner sum
  over the line-sum matrices of size `n`. With `K = MvPolynomial ℕ ℚ` and `t = X` this is the form
  with indeterminates `t_i`, and the coefficient of `∏ t_i^{a_i}` is the number of matrices with
  `a_i` irreducible components of size `i`.
- **Corollary 5.5.9** (`sqFactorialEGF_lineSumMatrices`). `∑ H_n(r) Xⁿ/n!² = exp ∑ f_r(n) Xⁿ/n!²`
  and `∑ H*(n, r) Xⁿ/n!² = e^{−X} ∑ H_n(r) Xⁿ/n!²`.

*Route.* `A ↦ (π_A, (A on the blocks))` is a bijection from the line-sum matrices onto the pairs
of a 2-partition and an irreducible line-sum matrix on each block (§4.1), so the inner sum is
`∑_{π} ∏_{B ∈ π} f_r(#B_0) t(#B_0)`. This is Corollary 5.5.5 for 2-partitions, with `M(n) = n!`
and types the slice sizes (§3.3). Corollary 5.5.9 takes `t ≡ 1` and `t(n) = [n ≥ 2]`: the
components of size `1` are the entries equal to `r`, and `f_r(1) = 1`.

*Source:* EC2 Proposition 5.5.8 (2nd ed. p. 52), Corollary 5.5.9; Axiom
`EnumerativeCombinatorics/ExponentialFormula/LineSumIrreducible.lean`.

*Needs:* §§3.2, 3.3, 4.1; LatticePointEnumeration §6.1; Mathlib `PowerSeries.exp`,
`MvPolynomial`.

**Checks.**
- `r = 1`: `H_n(1) = n!`, `f_1(n) = [n = 1]`, and both sides are `e^{t(1) X}`.
- `r = 2`, `n = 2`: `H_2(2) = 3`, `f_2(2) = 1` (the matrix `[[1, 1], [1, 1]]`), `H*(2, 2) = 1`;
  and `4 [X²] exp(X + X²/4) = 3`.

### 4.3 Line sum two

- **Two permutation matrices** (`exists_eq_permMatrix_add_permMatrix`). Every line-sum matrix
  with line sum `2` is `P_σ + P_τ` for permutations `σ`, `τ` (Mathlib `Equiv.Perm.permMatrix`).
- **Components** (`isLineSumComponent_permMatrix_add_permMatrix_iff`). `(S, T)` is a component of
  `P_σ + P_τ` exactly when `S` is nonempty and `σ(S) = T = τ(S)`. For `n ≥ 1` the matrix is
  irreducible exactly when `σ⁻¹τ` has a single orbit; it then determines the unordered pair
  `{σ, τ}`, and for `n ≥ 2` the two permutations are distinct, so it arises from exactly two
  ordered pairs `(σ, τ)` and `(τ, σ)`.
- **Irreducible counts** (`two_mul_irreducibleCount_two`). `2 f_2(n) = n! (n − 1)!` for `n ≥ 2`.
- **Proposition 5.5.10** (`sqFactorialEGF_lineSum_two`).
  `∑_n (∑_A ∏_{(S,T)} t(#S)) Xⁿ/n!² = exp(t(1) X + ½ ∑_{n ≥ 2} t(n) Xⁿ/n)`.
- **Corollary 5.5.11** (`sqFactorialEGF_lineSumMatrices_two`).
  `∑ H_n(2) Xⁿ/n!² = (1 − X)^{−1/2} e^{X/2}` and `∑ H*(n, 2) Xⁿ/n!² = (1 − X)^{−1/2} e^{−X/2}`,
  with `(1 − X)^{−1/2}` the series `rescale (−1) (binomialSeries K (−1/2))` of Mathlib.

*Route.* Two permutation matrices: `A/2` is doubly stochastic over `ℚ`, so by Mathlib's
`exists_eq_sum_perm_of_mem_doublyStochastic` some `σ` has `A i (σ i) ≥ 1` for all `i`, and
`A − P_σ` has line sums `1` and entries in `ℕ`, so it is a permutation matrix. Components: the
components are the nonempty unions of orbits of `τ⁻¹σ`, so the irreducible ones are its orbits.
The count: the ordered pairs `(σ, τ)` with `σ⁻¹τ` a single cycle number `n! (n − 1)!` (for `n ≥ 2`
the permutations of cycle type `{n}`, Mathlib's `Equiv.Perm.card_of_cycleType_singleton`), and
each irreducible matrix arises from two of them. Proposition 5.5.10 is §4.2 with
`f_2(n)/n!² = 1/(2n)` for `n ≥ 2`. Corollary 5.5.11: with `t ≡ 1` the exponent is
`X/2 + ½ ∑_{n ≥ 1} Xⁿ/n`; both sides have constant coefficient `1`, and their squares agree
(`(1 − X) · (exp ∑_{n ≥ 1} Xⁿ/n) = 1` and `binomialSeries_add`), and a series with constant
coefficient `1` is determined by its square when `2` is invertible.

*Source:* EC2 Proposition 5.5.10, Corollary 5.5.11; Anand–Dumir–Gupta for
`∑ H_n(2) Xⁿ/n!²`; Axiom `EnumerativeCombinatorics/ExponentialFormula/LineSumTwo.lean`,
`PowerSeries/ExpSubst.lean`.

*Needs:* §4.2; Mathlib `Equiv.Perm.permMatrix`, `Equiv.Perm.card_of_cycleType_singleton`,
`doublyStochastic`, `exists_eq_sum_perm_of_mem_doublyStochastic`, `PowerSeries.binomialSeries`,
`PowerSeries.binomialSeries_add`, `PowerSeries.rescale`.

**Checks.**
- `H_3(2) = 21` and `H*(3, 2) = 6` (the six `0/1` matrices `J − P_σ`): `36` times the
  coefficients `7/12` and `1/6` of `X³` in `(1 − X)^{−1/2} e^{±X/2}`.
- `f_2(3) = 6`, and `2 · 6 = 3! · 2!`.
- `n = 1`: `A = [2] = P_1 + P_1` is irreducible, `σ⁻¹τ = 1` has a single orbit, and the unordered
  pair `{σ, τ} = {1}` is unique. The ordered pairs `(σ, τ)` and `(τ, σ)` coincide only there, so
  the matrix arises from one ordered pair, not two, which is why the count is stated for `n ≥ 2`
  and `f_2(1) = 1`.

### Dependencies

Layer 3; LatticePointEnumeration §6.1; Mathlib `Matrix`, `Equiv.Perm.permMatrix`,
`doublyStochastic`, `PowerSeries.binomialSeries`.

## Worked examples

- **Π_3 three ways.** As a lattice, `Π_3` has `⊥`, three atoms and `⊤`; `[0|1|2, ⊤] ≅ Π_3` and
  `[01|2, ⊤] ≅ Π_2` (§1.1). As an exponential structure its types are `(1,1,1)`, three times
  `(2,1)` and `(3)`, and the products of Lemma 5.5.3 are `1 · 3!`, `3 · 2!` and `1 · 3!`, each
  equal to `3! M(3) = 6` (§3.2). As a source of multiplicative functions,
  `μ_{Π_3}(⊥, ⊤) = 2 = 3!` times the coefficient `1/3` of `X³` in `log(1 + X)` (§2.3).
- **Stirling numbers as lower-interval sums.** `L(ζ)` and `L(μ)` are the Stirling matrices of the
  second and the signed first kind (§2.4); `ζμ = δ` and the product rule give their orthogonality,
  and Theorem 5.1.11 gives `E_μ(E_ζ) = log(eˣ) = X`, the same fact read through composition in the
  reversed order.

## Scope and ownership

This roadmap owns: the explicit interval decomposition of the partition lattice, with its block
correspondence, on `Finpartition` and on `Setoid`, the relabelling of partition lattices,
intervals, minimal elements and maximal chains of finite products, and the uniqueness of the
factors of a product of partition lattices (Layer 1); multiplicative sequences of incidence
functions on the partition lattices with their composition law, units and inverses, the
composition monoid of power series, the convolution theorem (EC2 Theorem 5.1.11) with its Bell
form, and the lower-interval sums with their product rule and their identification with Bell
matrices (Layer 2); exponential structures with denominators and types, Lemma 5.5.3,
Theorem 5.5.4, Corollary 5.5.5 and the r-partitions (Layer 3); components of line-sum matrices,
Proposition 5.5.8, Corollary 5.5.9, Proposition 5.5.10 and Corollary 5.5.11 (Layer 4).

Left to named roadmaps:
- The lattice structure of `Finpartition`, its isomorphism with `Setoid`, the grading of the
  partition lattice by number of blocks and its upper and lower intervals belong to
  GradedPosetsAndGeometricLattices §1.2; gradings and maximal chains of graded posets to its
  §1.1.
- Partial Bell polynomials, set partitions by block type (`Multiset.bell`), the Faà di Bruno
  formula, Bell matrices, their multiplicativity and exponential Riordan arrays belong to
  BellPolynomialsAndRiordanArrays (§§4.1, 4.2, 5.1, 5.2, 6.1, 6.4). That roadmap's series theorems
  carry no partition lattice; the identification of Bell matrices with lower-interval sums is here.
- The Möbius function of the partition lattice belongs to MobiusFunctionsOfLattices §4.1, whose
  route proves the interval decomposition on `Setoid` itself; it agrees with that of §1.1 and is not
  taken from it. §2.3 recovers `μ(⊥, ⊤)` as a corollary of
  Theorem 5.1.11.
- The exponential generating function, the exponential formula, the derivative form, the
  calculus of exponential generating functions, the recurrences from `E_h = exp E_f` and the
  permutations weighted by cycle lengths (EC2 Propositions 5.1.3, 5.1.7, 5.1.15, Corollaries 5.1.6,
  5.1.8, 5.1.9) belong to ExponentialFormulaAndLabelledStructures; the products of exponential
  generating functions (Proposition 5.1.1) and the compositional formula (Theorem 5.1.4) to
  SymbolicMethodAndCombinatorialClasses §§1.2, 4.5.
- Labelled rooted forests by parent functions, their counts by numbers of children (the degree
  polynomial, Theorem 5.3.4, Corollary 5.3.5, (5.40), (5.47)) and their exponential generating
  functions belong to FormalLagrangeInversion §§7.4–7.6, next to its tree function and its forests with
  prescribed roots (§§7.2–7.3); Lagrange inversion (EC2 §5.4) belongs to FormalLagrangeInversion;
  Cayley's formula to SpanningTreesAndShortestPaths §5.2.
- Plane trees and forests, Łukasiewicz words, the preorder code and the count of plane forests by
  type (EC2 Lemma 5.3.9, Theorem 5.3.10) belong to BienaymeGaltonWatsonTrees §§1.1, 2.1, 2.6 and
  PlaneTreesAndDissections; the cycle lemma to BienaymeGaltonWatsonTrees §2.4 and
  FormalLagrangeInversion §5.1.
- Oriented trees, the directed matrix-tree theorem, the BEST theorem, their eigenvalue forms and
  de Bruijn sequences (EC2 §5.6) belong to DirectedMatrixTreeAndBEST.
- Magic squares, `H_n(r)` and the count of all magic squares as the line sum varies (polynomiality
  and reciprocity) belong to LatticePointEnumeration §§6.1, 6.3; Layer 4 decomposes a matrix of
  fixed line sum into its components.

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
- `OrderIso`, `IsMin`, `IsMaxChain`, `Set.pi_univ_Icc`, `Nat.Partition`, `MvPolynomial.eval`.
- `PowerSeries.subst`, `PowerSeries.HasSubst.of_constantCoeff_zero'`,
  `PowerSeries.subst_comp_subst_apply`, `PowerSeries.subst_X`, `PowerSeries.X_subst`,
  `PowerSeries.substInvOfIsUnit` (`Mathlib/RingTheory/PowerSeries/Substitution.lean`);
  `PowerSeries.exp`; `PowerSeries.log`, `PowerSeries.subst_log_exp_sub_one`
  (`Mathlib/RingTheory/PowerSeries/Log.lean`); `PowerSeries.binomialSeries`,
  `PowerSeries.binomialSeries_add` (`Mathlib/RingTheory/PowerSeries/Binomial.lean`);
  `PowerSeries.rescale`.
- `Equiv.Perm.permMatrix`, `Equiv.Perm.card_of_cycleType_singleton`, `doublyStochastic`,
  `exists_eq_sum_perm_of_mem_doublyStochastic` (`Mathlib/Analysis/Convex/Birkhoff.lean`).

Mathlib's `Finpartition` is a `SemilatticeInf` with `⊥` and `⊤` but not a lattice;
GradedPosetsAndGeometricLattices §1.2 builds the lattice instance. Mathlib has no bundled monoid of
substitutions, no multiplicative functions on partition lattices and no exponential structures.

### From Tau Ceti

- `TauCeti/RingTheory/PowerSeries/Coordinate/Basic.lean`: `TauCeti.FormalCoordinate R` with
  `φ * ψ = φ(ψ)`, `TauCeti.FormalCoordinate.toPowerSeries_mul`.
- `TauCeti/Order/Grade.lean`: `Pi.gradeMinOrder`; `TauCeti/Order/Pi.lean`: `IsMin.apply`.

### From GradedPosetsAndGeometricLattices

Section 1.1 supplies gradings of finite posets by `GradeMinOrder ℕ` and the count of the elements
of maximal chains of intervals by grades. Section 1.2 supplies `Lattice (Finpartition s)`, the
order isomorphism `Finpartition s ≃o Setoid s` sending `P` to "in the same part of `P`"
(`Finpartition.exists_orderIso_setoid`), the grading of `Π(s)` with `grade σ = #s − #σ`, and the
intervals `Finpartition.exists_orderIso_Ici` (`Set.Ici P ≃o Finpartition (univ : Finset P.parts)`)
and `Finpartition.exists_orderIso_Iic` (`Set.Iic P ≃o ((B : P.parts) → Finpartition B)`).

### From IncidenceAlgebrasAndBinomialPosets

Section 1.2 supplies the unit criterion `isUnit_iff_forall_isUnit_apply_self`: over a ring, an
element `f` of the incidence algebra of a locally finite poset is a unit exactly when `f(t, t)` is
a unit for every `t`.

### From BellPolynomialsAndRiordanArrays

Section 4.1 supplies `MvPolynomial.partialBell R n k`, the sum over the partitions of `Fin n` into
`k` blocks of `∏ x_{#B}`, and its relabelling `MvPolynomial.sum_finpartition_prod_X_eq_partialBell`
to any finite set. Section 4.2 supplies `Finpartition.card_filter_map_card_parts_eq_bell`: for a
multiset `m` of positive integers with sum `#s`, the partitions of `s` with block type `m` number
`Multiset.bell m`, that is `n!/∏_i (i!)^{a_i} a_i!`. Section 5.1 supplies the Faà di Bruno formula
`PowerSeries.factorial_mul_coeff_subst`: for `g(0) = 0`,
`n! [tⁿ] f(g) = ∑_{k ≤ n} k! [tᵏ] f · B_{n,k}(g)`. Section 5.2 supplies
`PowerSeries.eval_partialBell_subst`, `B(f ∘ g) = B(g) B(f)`. Section 6.1 supplies
`expRiordanArray`, and §6.4 `expRiordanArray_one_eq_eval_partialBell`: for `g(0) = 0`, `[1, g]` has
entries `B_{n,k}(g)`.

### From ExponentialFormulaAndLabelledStructures

Section 1.1 supplies `egf` and the exponential formula with its `k`-block form.

### From SymbolicMethodAndCombinatorialClasses

Section 4.5 supplies the compositional formula: for `g(0) = 0`,
`h(n) = ∑_π f(#π) ∏_{B ∈ π} g(#B)` over the partitions of `Fin n` has
`egf h = (egf f).subst (egf g)`.

### From LatticePointEnumeration

Section 6.1 supplies the magic squares of size `n` and line sum `r`, the `n × n` matrices over
`ℕ` with all row and column sums `r`, their finiteness, and their number `H_n(r)`
(`magicCount n r`).

## Provenance

The table maps sections to the files of the Axiom formalization where a proof of the same
mathematics can be read. It is a reading aid: Axiom's definitions are not prescriptive, and
several differ from the conventions above (Axiom indexes types of line-sum matrices by functions
`Fin n → ℕ`, chooses the type of an element by `Classical.choose` with a fallback value, and states
Theorem 5.1.11 as a bijection with a separate multiplicativity equation).

| Section | Axiom files (under `EnumerativeCombinatorics/`) |
|---|---|
| 1.1 | `ExponentialFormula/PartitionLatticeInterval.lean`, `ExponentialFormula/ExponentialStructure.lean` |
| 1.2, 1.3 | `ExponentialFormula/ExponentialStructureType.lean`, `ExponentialFormula/PartitionLatticeRank.lean` |
| 2.1–2.3 | `ExponentialFormula/MultiplicativeFunction.lean`, `PowerSeries/CompositionalInverse.lean` |
| 3.1, 3.2 | `ExponentialFormula/ExponentialStructure.lean`, `ExponentialFormula/ExponentialStructureType.lean`, `ExponentialFormula/ExponentialStructureFormula.lean`, `Counting/SetPartitionBlockType.lean` |
| 3.3 | `ExponentialFormula/RPartition.lean`, `ExponentialFormula/RPartitionBasic.lean` |
| 4.1, 4.2 | `ExponentialFormula/LineSumComponent.lean`, `ExponentialFormula/LineSumIrreducible.lean` |
| 4.3 | `ExponentialFormula/LineSumTwo.lean`, `PowerSeries/ExpSubst.lean` |

## References

Theorem, section and equation numbers of EC2 are those of the first edition (1999), which the
second edition keeps for the results cited here; page numbers of EC2 are those of the second
edition (2023). Page numbers of EC1 are those of the author's version of 15 July 2011
(https://math.mit.edu/~rstan/ec/), whose theorem numbers agree with the printed second edition.

- R. P. Stanley, *Enumerative Combinatorics*, vol. 2, Cambridge University Press, 1999; 2nd ed.,
  2023. Chapter 5: §5.1 ((5.11), Lemma 5.1.10, Theorem 5.1.11 (2nd ed. p. 8), Proposition 5.1.12),
  §5.5 (Definition 5.5.1 (p. 45), Example 5.5.2(d) (p. 47), Lemma 5.5.3, Theorem 5.5.4 (p. 48),
  Corollary 5.5.5, Proposition 5.5.8 (p. 52), Corollary 5.5.9, Proposition 5.5.10,
  Corollary 5.5.11).
- R. P. Stanley, *Enumerative Combinatorics*, vol. 1, 2nd ed., Cambridge University Press, 2012.
  Example 3.10.4.
- R. P. Stanley, Exponential structures, *Studies in Applied Mathematics* 59 (1978), 73–82. Used:
  §2, p. 74 (the axioms and the type); Example 2.5, p. 76; Lemma 3.1, p. 76; Theorem 3.2, p. 77;
  Corollary 3.3, p. 78.
- P. Doubilet, G.-C. Rota and R. Stanley, On the foundations of combinatorial theory VI. The idea
  of generating function, in *Proceedings of the Sixth Berkeley Symposium on Mathematical
  Statistics and Probability*, vol. 2, University of California Press, 1972, 267–318. Used: §5.2,
  multiplicative functions on the lattice of partitions, the section cited for them in Stanley,
  *Exponential structures*, p. 74.
- L. Comtet, *Advanced Combinatorics*, revised and enlarged edition, Reidel, 1974. Used: [3a'],
  p. 133; Theorem 3.3A, p. 134; Theorem 3.4A, [4c], p. 137.
- F. Bergeron, G. Labelle and P. Leroux, *Combinatorial Species and Tree-like Structures*,
  Encyclopedia of Mathematics and its Applications 67, Cambridge University Press, 1998. Used:
  substitution of species, and weighted species.
- J. Pitman, *Combinatorial Stochastic Processes*, Lecture Notes in Mathematics 1875, Springer,
  2006. Used: (1.7), p. 16; (1.11), p. 17; Exercise 1.2.4, p. 19.
- H. Anand, V. C. Dumir and H. Gupta, A combinatorial distribution problem, *Duke Mathematical
  Journal* 33 (1966), 757–769.
- R. P. Stanley's *Enumerative Combinatorics* formalized in Lean 4 by Axiom Math,
  https://github.com/AxiomMath/EnumerativeCombinatorics, commit `21382f1`, Apache-2.0; blueprint at
  https://enumerativecombinatorics.axiommath.ai/blueprint.html.
