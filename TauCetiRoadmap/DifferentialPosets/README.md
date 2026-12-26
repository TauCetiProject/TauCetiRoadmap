# Roadmap: differential posets

**Summary.** A poset `P` with a least element is *`r`-differential*, for an integer `r ≥ 1`, if
its principal down-sets are finite, it is graded (some rank function is `0` at the bottom and
rises by one along every cover), every element covering exactly `k` elements is covered by
exactly `k + r` elements, and any two distinct elements have as many common upper covers as
common lower covers. These are Stanley's axioms (D1)–(D3). Young's lattice of all partitions is
`1`-differential, and products add the parameters. Every enumerative statement below is about
an arbitrary `r`-differential poset.

The headline theorems are these.

- *The commutation relation.* For a graded poset with finite principal down-sets and `r ≥ 1`,
  the poset is `r`-differential if and only if the up operator `U` (sum over the elements
  covered) and the down operator `D` (sum over the covering elements), acting on all
  integer-valued functions, satisfy `DU − UD = r·I`.
- *Hasse walks from the bottom.* If `t` has rank `n`, the number of walks of length `n + 2j`
  along cover relations from the bottom to `t` is `C(n + 2j, n) · (2j − 1)!! · rʲ · e(t)`, where
  `e(t)` is the number of saturated chains from the bottom to `t`. For `t` the bottom this is
  Stanley's count `(2j − 1)!! rʲ` of closed walks.
- *Chains.* `∑ e(t)² = rⁿ n!` and `∑ e(t) = ∑_j C(n, 2j) (2j − 1)!! r^{n − j}`, summed over the
  elements of rank `n`. For Young's lattice, where `e(λ)` is the number of standard Young
  tableaux of shape `λ`, these are `∑ (f^λ)² = n!` and the number of involutions of `n` letters.
- *Two consecutive levels.* The rank sizes `p_i` weakly increase, and the adjacency matrix of
  the Hasse diagram restricted to ranks `n` and `n + 1` has characteristic polynomial
  `X^{p_{n+1} − p_n} (X² − r(n + 1))^{p_0} ∏_{s < n} (X² − r(n − s))^{p_{s+1} − p_s}`.

Layer 1 states the axioms, a uniqueness property of common covers, and the commutation relation.
Layer 2 counts chains and Hasse walks with it. Layer 3 proves the rank inequality and the
spectrum of two consecutive levels. Layer 4 shows that products of differential posets are
differential and that Young's lattice is `1`-differential, and identifies its chain counts with
the standard Young tableau counts of Tau Ceti. The roadmap sits beside *Peck orders, the sl₂
method and the unimodality of Gaussian coefficients*, whose raising and lowering operators live
on the bounded lattices `L(m, n)` with a different commutator.

## Conventions

- A poset is a type `P` with `[PartialOrder P] [OrderBot P]`; `⊥` is its bottom. `a ⋖ b` is
  Mathlib's cover relation `CovBy`. Counts of possibly infinite sets of elements use
  `Set.encard` (values in `ℕ∞`).
- `IsDifferential P r` holds when `0 < r`, every `Set.Iic t` is finite, some `ρ : P → ℕ` has
  `ρ ⊥ = 0` and `ρ b = ρ a + 1` whenever `a ⋖ b`, every `t` satisfies
  `{u | t ⋖ u}.encard = {s | s ⋖ t}.encard + r`, and distinct `s, t` satisfy
  `{u | s ⋖ u ∧ t ⋖ u}.encard = {u | u ⋖ s ∧ u ⋖ t}.encard`. In a poset with a least element,
  finiteness of all principal down-sets is local finiteness; the rank function is the
  gradedness of (D1).
- *Operators.* Functions `f : P → ℤ` are the coefficient vectors of formal, possibly infinite,
  integer combinations of elements. `upOp f t = ∑ᶠ s ∈ {s | s ⋖ t}, f s` and
  `downOp f t = ∑ᶠ u ∈ {u | t ⋖ u}, f u` (Mathlib's `finsum`). The first sum is over a finite
  set once principal down-sets are finite; the second is over a finite set in a differential
  poset. `δ_s` is the function equal to `1` at `s` and `0` elsewhere.
- *Chains and levels.* `IsBotChain c`, for `c : Fin (n + 1) → P`, says `c 0 = ⊥` and
  `c i ⋖ c (i + 1)` for `i < n`. `rankLevel P n`, the level `P_n`, is the set of last entries of
  such chains; `p_n = (rankLevel P n).ncard`. `chainCount n t` is the number of such chains
  ending at `t`; for `t ∈ P_n` it is `e(t)`, and it is `0` for `t ∉ P_n`.
- *Walks.* `IsHasseWalk w`, for `w : Fin (ℓ + 1) → P`, says that for each `i < ℓ` either
  `w i ⋖ w (i + 1)` or `w (i + 1) ⋖ w i`. `hasseWalkCount ℓ s t` is the number of Hasse walks of
  length `ℓ` with `w 0 = s` and `w ℓ = t`.
- `chainCount` and `hasseWalkCount` are `Set.ncard` of sets of maps; the theorems apply them only
  in differential posets, where these sets are finite (2.1). A finsum `∑ᶠ t : P, chainCount n t`
  is a finite sum over `P_n`.
- `(m)!!` is Mathlib's `Nat.doubleFactorial m`, with `0!! = 1!! = 1`; in `ℕ`, `2 · 0 − 1 = 0`,
  so `(2j − 1)!!` is `1` at `j = 0`, as in the sources' convention `(−1)!! = 1`.
- *Two levels.* `levelPair P n = P_n ∪ P_{n+1}`, and `pairAdjacency n` is the integer matrix on
  it with entry `1` where the two elements are related by a cover and `0` elsewhere. Its
  characteristic polynomial is Mathlib's `Matrix.charpoly`, in `ℤ[X]`.
- *Young's lattice* is Mathlib's `YoungDiagram`, ordered by inclusion of cells, with `⊥` the
  empty diagram and `μ.card` the number of cells. Addable cells and corners are Tau Ceti's
  `YoungDiagram.IsAddable` and `YoungDiagram.IsCorner`.

## Layer 1: the axioms and the commutation relation

### 1.1 Common covers are unique

Let `P` be `r`-differential and `s ≠ t`. Then `s` and `t` have at most one common lower cover and
at most one common upper cover (`encard_commonCovers_le_one`).

*Needs:* the definition.

Source: Stanley, EC1, note (a) after Definition 3.21.1. Proved here, following that note. Fix a
rank function `ρ`. Suppose some pair `s ≠ t` has two distinct common lower covers `u₁, u₂`;
choose such a pair with `ρ(s)` least. Then `ρ(u₁) = ρ(u₂) = ρ(s) − 1`, and `s, t` are two
distinct common upper covers of `u₁ ≠ u₂`. By (D3) the pair `u₁, u₂` has at least two common
lower covers, while `ρ(u₁) < ρ(s)`: a contradiction. (The least value cannot be `ρ(s) = 0`,
since the only element of rank `0` is `⊥`, which covers nothing.) The statement for upper covers
follows, because (D3) equates the two counts.

Check: in Young's lattice, `(2)` and `(1,1)` have the single common lower cover `(1)` and the
single common upper cover `(2,1)`.

### 1.2 The commutation relation

Let `r ≥ 1`, let every principal down-set `Set.Iic t` be finite, and let some `ρ : P → ℕ` have
`ρ ⊥ = 0` and `ρ b = ρ a + 1` whenever `a ⋖ b`. Then `P` is `r`-differential if and only if
`downOp (upOp f) − upOp (downOp f) = r • f` for every `f : P → ℤ`
(`isDifferential_iff_downOp_upOp_sub`).

*Needs:* the definition; Mathlib `finsum_mem_eq_finite_toFinset_sum`, `Set.encard`.

Source: Stanley, EC1, Proposition 3.21.3 (stated over a field, with continuous maps on infinite
combinations). Proved here. Lower-cover sets are finite, as subsets of `Set.Iic t`.

- If `P` is `r`-differential, every upper-cover set is finite by (D2). Then
  `downOp (upOp f) t = ∑_v f v · #{u : t ⋖ u, v ⋖ u}` and
  `upOp (downOp f) t = ∑_v f v · #{u : u ⋖ t, u ⋖ v}`, finite sums over the `v` that share an
  upper, respectively lower, cover with `t`. The coefficient of `f t` in the difference is
  `#{u : t ⋖ u} − #{u : u ⋖ t} = r` by (D2); for `v ≠ t` it is `0` by (D3).
- Conversely apply the identity to `f = δ_s` and evaluate at `t`. Here `upOp δ_s u` is `1` if
  `s ⋖ u` and `0` otherwise, and `downOp δ_s v` is `1` if `v ⋖ s` and `0` otherwise, so
  `upOp (downOp δ_s) t = #{u : u ⋖ t, u ⋖ s}`, a finite count. The term `downOp (upOp δ_s) t` is
  the finsum of the indicator of `{u : t ⋖ u, s ⋖ u}`: its size if that set is finite, and `0`
  if not. Take `s = t`. If `t` had infinitely many upper covers, the identity would read
  `0 − #{u : u ⋖ t} = r`, impossible for `r ≥ 1`. So the set is finite, and the identity reads
  `#{u : t ⋖ u} − #{u : u ⋖ t} = r`: this is (D2). For `s ≠ t` the set `{u : t ⋖ u, s ⋖ u}` is
  finite, inside the finite set of upper covers of `t`, and the identity reads (D3).

Checks.
- The hypothesis `r ≥ 1` is needed: the one-point poset satisfies the identity with `r = 0`
  (both operators are `0`), but it is not `0`-differential, since the definition asks `0 < r`.
- In the boolean lattice `B₃` the identity fails at `f = δ_∅`, evaluated at `∅`:
  `downOp (upOp δ_∅) ∅ = 3` and `upOp (downOp δ_∅) ∅ = 0`, while at `f = δ_{0}`, evaluated at
  `{0}`, the values are `2` and `1`. No single `r` gives both `3 − 0` and `2 − 1`; `B₃` violates
  (D2).
- For Young's lattice, `r = 1`, and `f = δ_{(1)}` evaluated at `(1)`: `(1)` has the two upper
  covers `(2)` and `(1,1)` and one lower cover `∅`, so the difference is `2 − 1 = 1`.

### Examples

- The `r`-Fibonacci differential poset `Z_r` of EC1, Example 3.21.2(4), built from one point by
  reflection-extension, has rank sizes `1, 1, 2, 3, 5, 8, 13, …` for `r = 1` and
  `1, 2, 5, 12, 29, 70, 169` for `r = 2` (ranks `0` to `6`), with `p_{n+1} = r p_n + p_{n−1}`.
  Axioms (D2) and (D3) hold on these ranks.

### Dependencies

Mathlib only.

## Layer 2: rank levels, chains and Hasse walks

### 2.1 The rank levels

Let `P` be `r`-differential. Every level `P_n` is finite, and every element lies in exactly one
level (`rankLevel_finite_and_unique`).

*Needs:* the definition.

Proved here. Uniqueness: along a chain with `IsBotChain c` a rank function satisfies
`ρ(c i) = i`, so `t ∈ P_n` forces `n = ρ(t)`. Existence, by induction on the size of the finite
set `Set.Iic t`: if `t = ⊥` the chain of length `0` works; otherwise the finite nonempty set of
elements below `t` has a maximal element `s`, which `t` covers, and `Set.Iic s` is smaller than
`Set.Iic t` (it omits `t`); extend a chain to `s` by `t`. Finiteness, by induction on `n`:
`P_0 = {⊥}`, and every element of `P_{n+1}` covers an element of `P_n`, so `P_{n+1}` lies in the
union over `s ∈ P_n` of the upper-cover sets of `s`, each finite by (D2).

Consequently each set of chains counted by `chainCount n t` is finite (its entries lie in the
finite set `Set.Iic t`), and each set of walks counted by `hasseWalkCount ℓ s t` with `s ∈ P_m`
is finite (its entries lie in the finite levels `P_0, …, P_{m+ℓ}`).

### 2.2 Hasse walks from the bottom

Let `P` be `r`-differential, `t ∈ P_n` and `j ≥ 0`. Then
`hasseWalkCount (n + 2j) ⊥ t = C(n + 2j, n) · (2j − 1)!! · rʲ · chainCount n t`
(`hasseWalkCount_bot`). For `n = 0` and `t = ⊥`, where `chainCount 0 ⊥ = 1`, the number of
closed Hasse walks of length `2j` at the bottom is `(2j − 1)!! rʲ`.

*Needs:* 1.2, 2.1; Mathlib `Nat.choose_succ_succ'`, `Nat.choose_succ_right_eq`,
`Nat.doubleFactorial_add_two`.

Sources: Stanley, EC1, Theorem 3.21.7 (closed walks at the bottom); Stanley, *Topics in Algebraic
Combinatorics*, Lemma 8.6 and Theorem 8.7 (the general count, for Young's lattice, `r = 1`).
Proved here, along the route of Lemma 8.6 there, for every `r`. All functions below are
finitely supported, and `U`, `D` stand for `upOp`, `downOp`, which are additive in a
differential poset (their sums run over finite sets).

1. *Walks.* `(U f + D f) t = ∑ f w` over the `w` with `w ⋖ t` or `t ⋖ w` (the two sets are
   disjoint). By induction on `ℓ`, the `ℓ`-fold iterate of `f ↦ U f + D f` applied to `δ_⊥` takes
   the value `hasseWalkCount ℓ ⊥ t` at `t`: a walk of length `ℓ + 1` ending at `t` is a walk of
   length `ℓ` ending at a neighbour `w` of `t`, followed by `t`. In the same way `(Uᵏ δ_⊥) t` is
   `chainCount k t`, which vanishes off `P_k`.
2. *Normal ordering.* `D δ_⊥ = 0`, since nothing lies below `⊥`. From 1.2,
   `D (Uᵏ⁺¹ δ_⊥) = U (D (Uᵏ δ_⊥)) + r Uᵏ δ_⊥`, so by induction `D (Uᵏ δ_⊥) = r k Uᵏ⁻¹ δ_⊥` for
   `k ≥ 1`.
3. *Coefficients.* For `ℓ, k ≥ 0` let `a(ℓ, k) = C(ℓ, k) (2i − 1)!! rⁱ` when `ℓ − k = 2i ≥ 0` and
   `a(ℓ, k) = 0` otherwise. Then the `ℓ`-fold iterate applied to `δ_⊥` equals
   `∑_{k ≤ ℓ} a(ℓ, k) Uᵏ δ_⊥`. By step 2, applying `U + D` to the right-hand side gives
   coefficients `a(ℓ, k − 1) + r (k + 1) a(ℓ, k + 1)` (the first term absent for `k = 0`), and
   these equal `a(ℓ + 1, k)`: write `ℓ + 1 − k = 2i`. Both sides vanish unless `i` is an integer
   with `0 ≤ i`. For `i = 0` (`k = ℓ + 1`) the second term vanishes and the first is
   `a(ℓ, ℓ) = 1 = a(ℓ + 1, ℓ + 1)`. For `i ≥ 1`, `(k + 1) C(ℓ, k + 1) = (ℓ − k) C(ℓ, k)` and
   `ℓ − k = 2i − 1`, so the second term is `rⁱ (2i − 1)!! C(ℓ, k)` and the sum is
   `rⁱ (2i − 1)!! (C(ℓ, k − 1) + C(ℓ, k)) = rⁱ (2i − 1)!! C(ℓ + 1, k)` by Pascal's rule (with
   `C(ℓ, −1) = 0` at `k = 0`).
4. Evaluate at `t ∈ P_n`: by step 1 only `k = n` contributes, so
   `hasseWalkCount (n + 2j) ⊥ t = a(n + 2j, n) chainCount n t`.

Checks.
- Young's lattice, closed walks: `1, 1, 3, 15, 105, 945` for `2j = 0, 2, …, 10`; `r = 2`:
  `1, 2, 12, 120, 1680` for `2j = 0, …, 8`.
- Young's lattice, `t = (2, 1)` (rank `3`, `e(t) = 2`), length `5` (`j = 1`): `C(5, 3) · 1 · 1 · 2
  = 20` walks.
- The formula agrees with direct walk counts for every length `ℓ ≤ R` and every endpoint of
  rank at most `ℓ`, where `R = 8` for Young's lattice, `R = 9` for `Z_1` and `R = 6` for `Z_2`,
  `Y × Y` and `Y × Z_1`; walks whose length has the wrong parity do not exist.

### 2.3 The sum of squares

Let `P` be `r`-differential. Then `∑ᶠ t : P, chainCount n t ^ 2 = rⁿ n!`
(`finsum_chainCount_sq`).

*Needs:* 1.2, 2.1, 2.2 (steps 1 and 2 of its route).

Source: Stanley, EC1, Theorem 3.21.8, whose proof is "analogous" to that of Theorem 3.21.7.
Proved here. For every `g : P → ℤ` and `m ≥ 0`,
`(Dᵐ g) ⊥ = ∑_{t ∈ P_m} chainCount m t · g t`, by induction on `m`:
`(Dᵐ⁺¹ g) ⊥ = (Dᵐ (D g)) ⊥ = ∑_{s ∈ P_m} e(s) ∑_{s ⋖ u} g u`, which equals
`∑_{u ∈ P_{m+1}} g u ∑_{s ⋖ u} e(s)`, and `∑_{s ⋖ u} e(s) = e(u)` (a chain to `u` passes
through exactly one lower cover of `u` last). Take
`g = Uⁿ δ_⊥`, whose value at `t` is `chainCount n t`: the left-hand side of the theorem is
`(Dⁿ Uⁿ δ_⊥) ⊥`. Step 2 of 2.2 applied `n` times gives `Dⁿ Uⁿ δ_⊥ = rⁿ n! δ_⊥`.

Checks.
- Young's lattice, `n = 4`: the values of `e` on rank `4` are `1, 3, 2, 3, 1`, and
  `1 + 9 + 4 + 9 + 1 = 24 = 4!`.
- `Z_2`, `n = 2`: rank `1` has two atoms (`e = 1`); rank `2` has the reflection of `⊥`, which
  covers both atoms (`e = 2`), and two new elements above each atom (`e = 1`). So
  `∑ e² = 4 + 4 · 1 = 8 = 2² · 2!`.

### 2.4 The number of chains to a rank

Let `P` be `r`-differential. Then
`∑ᶠ t : P, chainCount n t = ∑_{j ≤ n/2} C(n, 2j) (2j − 1)!! r^{n − j}` (`finsum_chainCount`).

*Needs:* 1.2, 2.1, 2.3 (its identity for `(Dᵐ g) ⊥`); Mathlib `Nat.doubleFactorial_two_mul`,
`Nat.factorial_eq_mul_doubleFactorial`.

Source: Stanley, EC1, Theorem 3.21.10 (first identity, as the exponential generating function
`exp(rx + rx²/2)`) and the note after it, which writes the number as a sum over involutions of
`n` letters. Proved here. Let `𝟙` be the constant function `1`. By 2.3,
`∑_{t ∈ P_n} e(t) = (Dⁿ 𝟙) ⊥`. By (D2), `D 𝟙 = U 𝟙 + r 𝟙` (at `t` both sides count the upper
covers of `t`). From 1.2, `D Uᵏ⁺¹ g = U (D Uᵏ g) + r Uᵏ g` for every `g`, so by induction
`D Uᵏ 𝟙 = Uᵏ⁺¹ 𝟙 + r Uᵏ 𝟙 + r k Uᵏ⁻¹ 𝟙`. Hence `Dⁿ 𝟙 = ∑_k b(n, k) Uᵏ 𝟙` with `b(0, k) = [k = 0]`
and `b(n + 1, k) = b(n, k − 1) + r b(n, k) + r (k + 1) b(n, k + 1)`. Since `(U g) ⊥ = 0` for
every `g` (nothing is covered by `⊥`), `(Dⁿ 𝟙) ⊥ = b(n, 0)`. Now
`b(n, k) = ∑_j M(n, k, j) r^{n − k − j}` with
`M(n, k, j) = n! / (k! 2ʲ j! (n − k − 2j)!)` for `k + 2j ≤ n` and `0` otherwise: with
`Δ = k! 2ʲ j! (n + 1 − k − 2j)!`, the three terms
`M(n, k − 1, j) + M(n, k, j) + (k + 1) M(n, k + 1, j − 1)` are `n! k / Δ`,
`n! (n + 1 − k − 2j) / Δ` and `n! 2j / Δ`, which add up to `(n + 1)! / Δ = M(n + 1, k, j)`; the
powers of `r` match the recursion term by term. At `k = 0`, `M(n, 0, j) = C(n, 2j) (2j − 1)!!`,
because `(2j)! = 2ʲ j! (2j − 1)!!`.

Checks.
- `r = 1`: `1, 1, 2, 4, 10, 26, 76, 232` for `n = 0, …, 7`, the numbers of involutions; for
  Young's lattice these are the sums of `f^λ` over the partitions of `n`.
- `r = 2`: `1, 2, 6, 20, 76, 312` for `n = 0, …, 5`; on `Y × Y`, rank `2` has five elements and
  `∑ e = 6`.
- `n = 3`: `r³ + 3r²`, as in the note after EC1, Theorem 3.21.10.

### Examples

The identities of 2.2–2.4 hold, in exact integer arithmetic, on Young's lattice (ranks `0` to
`8`), on `Z_1` (to `9`), `Z_2` (to `6`), `Y × Y` and `Y × Z_1` (to `6`).

### Dependencies

Layer 1.

## Layer 3: rank growth and the spectrum of two consecutive levels

### 3.1 The rank sizes increase

Let `P` be `r`-differential. Then `p_n ≤ p_{n+1}` for every `n` (`ncard_rankLevel_le_succ`).

*Needs:* 1.2, 2.1; Mathlib `LinearMap.finrank_le_finrank_of_injective`.

Source: Stanley, EC1, proof of Theorem 3.21.12 (proof read). Proved here, along that proof. Let
`V_i` be the real functions supported on the finite level `P_i`, with the inner product
`⟨f, g⟩ = ∑ f g`. Restricted to `V_i`, `U` maps into `V_{i+1}` and `D` into `V_{i−1}` (`D` is `0`
on `V_0`), and `⟨U f, g⟩ = ⟨f, D g⟩` for `f ∈ V_i`, `g ∈ V_{i+1}` (both count pairs `s ⋖ u`).
Evaluating 1.2 on the basis functions `δ_s`, `s ∈ P_n`, gives `D U f = U D f + r f` for `f ∈ V_n`.
Hence `‖U f‖² = ⟨D U f, f⟩ = ‖D f‖² + r ‖f‖²`, which is positive for `f ≠ 0`. So the map
`U : V_n → V_{n+1}` is injective and `p_n = dim V_n ≤ dim V_{n+1} = p_{n+1}`.

Check: Young's lattice has `p = 1, 1, 2, 3, 5, 7, 11, 15, 22` on ranks `0` to `8`; `Z_1` has the
Fibonacci numbers.

### 3.2 The spectrum of two consecutive levels

Let `P` be `r`-differential and `n ≥ 0`. The characteristic polynomial of `pairAdjacency n` is

`X^{p_{n+1} − p_n} · (X² − r(n + 1))^{p_0} · ∏_{s < n} (X² − r(n − s))^{p_{s+1} − p_s}`

(`charpoly_pairAdjacency`; the statement assumes `Fintype` and `DecidableEq` instances on
`levelPair P n`, which is a finite set by 2.1, and every such instance gives the same
polynomial). All exponents are differences of natural numbers that are nonnegative by 3.1. The
degree is `p_n + p_{n+1}`, and `p_0 = 1`.

*Needs:* 1.2, 2.1, 3.1; Mathlib `Matrix.rank_transpose`,
`Module.End.eigenvectors_linearIndependent`, `Matrix.charpoly_units_conj`,
`Matrix.charpoly_diagonal`, `Matrix.charpoly_map`.

Source: Stanley, EC1, Theorem 3.21.12 with `j = n + 1`, proof read in full: eigenvalue `0` with
multiplicity `p_j − p_{j−1}`, and `±√(r s)` with multiplicity `p_{j−s} − p_{j−s−1}` for
`1 ≤ s ≤ j` (with `p_{−1} = 0`); the factor `(X² − r(n + 1))^{p_0}` is `s = j` there, and the
product over `s < n` collects `s = 1, …, n` there after the substitution `s ↦ n − s`. Route,
over `ℝ`, with the notation of 3.1 (`W = V_n ⊕ V_{n+1}`, on which the matrix acts as
`A(f + g) = D g + U f`):
1. `D : V_{n+1} → V_n` is onto, as the adjoint of the injective `U : V_n → V_{n+1}` of 3.1; so
   `ker D ∩ V_{n+1}` has dimension `p_{n+1} − p_n` and is killed by `A`.
2. From 1.2, `D Uᵐ w = Uᵐ D w + r m Uᵐ⁻¹ w` (induction on `m`, as in 2.2). For `0 ≤ s ≤ n` and
   `w ∈ V_s` with `D w = 0`, put `c = √(r (n + 1 − s))` and `w^± = ± c Uⁿ⁻ˢ w + Uⁿ⁺¹⁻ˢ w ∈ W`.
   Then `A w^± = ± c Uⁿ⁺¹⁻ˢ w + D Uⁿ⁺¹⁻ˢ w = ± c Uⁿ⁺¹⁻ˢ w + r (n + 1 − s) Uⁿ⁻ˢ w = ± c w^±`.
3. For fixed `s` and sign, a basis of `ker D ∩ V_s` (dimension `p_s − p_{s−1}`, by step 1 one
   level down; `p_0` for `s = 0`) gives linearly independent vectors `w^±`, because `U` is
   injective on every level (3.1). Eigenvectors for distinct eigenvalues are independent, and the
   eigenvalues `0` and `± √(r (n + 1 − s))` are pairwise distinct since `r ≥ 1`.
4. The count is `(p_{n+1} − p_n) + 2 p_0 + 2 ∑_{1 ≤ s ≤ n} (p_s − p_{s−1}) = p_{n+1} + p_n = dim W`,
   so these vectors form a basis of eigenvectors. With the invertible matrix `S` of this basis,
   `S⁻¹ A S` is diagonal, and `Matrix.charpoly_units_conj` and `Matrix.charpoly_diagonal` give
   the characteristic polynomial over `ℝ` as the product of the factors `X − λ`. Pairing `± c`
   gives `X² − c²`. The integer matrix has the same characteristic polynomial after the injective
   map `ℤ[X] → ℝ[X]` (`Matrix.charpoly_map`).

Checks.
- `n = 0`: `P_0 ∪ P_1` is a star with `r` leaves; its characteristic polynomial is
  `X^{r−1} (X² − r)`, and the formula gives `X^{p_1 − p_0} (X² − r)^{1}` with `p_1 = r`.
- Young's lattice, `n = 1` (ranks `1` and `2`, a path on three vertices): `X (X² − 2)`; the
  formula gives `X^{2−1} (X² − 2)^1 (X² − 1)^{p_1 − p_0} = X (X² − 2)`, since `p_1 − p_0 = 0`.
- Young's lattice, `n = 3` (ranks `3` and `4`):
  `X² (X² − 4) (X² − 3)^0 (X² − 2) (X² − 1)`, of degree `8 = 3 + 5`.
- The formula agrees with the exact characteristic polynomials of all two-level matrices of
  Young's lattice up to ranks `7, 8`, `Z_1` up to `8, 9`, and `Z_2`, `Y × Y`, `Y × Z_1` up to
  `5, 6`.

### Examples

For Young's lattice, `p_n` is the number of partitions of `n`, and 3.2 is Theorem 8.9 of
*Topics in Algebraic Combinatorics*.

### Dependencies

Layers 1 and 2.

## Layer 4: products and Young's lattice

### 4.1 Products

If `P` is `r`-differential and `Q` is `s`-differential, then `P × Q`, with the componentwise
order, is `(r + s)`-differential (`IsDifferential.prod`).

*Needs:* the definition; Mathlib `Prod.mk_covBy_mk_iff`, `Set.encard_union_eq`.

Source: Stanley, EC1, Example 3.21.2(1) ("easy to see"). Proved here. By
`Prod.mk_covBy_mk_iff`, `(a, b) ⋖ (c, d)` holds exactly when `a ⋖ c` and `b = d`, or `a = c`
and `b ⋖ d`.
- (D1): `Set.Iic (a, b) = Set.Iic a ×ˢ Set.Iic b` is finite, and `ρ(a, b) = ρ_P(a) + ρ_Q(b)` is a
  rank function.
- (D2): the upper covers of `(a, b)` are the disjoint union of the `(c, b)` with `a ⋖ c` and the
  `(a, d)` with `b ⋖ d`; likewise the lower covers. So the upper count is
  `(k_a + r) + (k_b + s)` where `k_a`, `k_b` are the lower counts of `a` and `b`.
- (D3): let `(a, b) ≠ (c, d)`. If `a ≠ c` and `b ≠ d`, a common lower cover has to be `(c, b)`
  (needing `c ⋖ a` and `b ⋖ d`) or `(a, d)` (needing `a ⋖ c` and `d ⋖ b`), and a common upper
  cover has to be `(a, d)` (needing `b ⋖ d` and `c ⋖ a`) or `(c, b)` (needing `a ⋖ c` and
  `d ⋖ b`): the two counts agree. If `a = c` (so `b ≠ d`), the common lower covers are the
  `(a, y)` with `y` a common lower cover of `b, d`, and the common upper covers are the `(a, y)`
  with `y` a common upper cover of `b, d` (a cover changing the first coordinate would leave
  `b ≠ d` in the second); (D3) in `Q` concludes. The case `b = d` is symmetric.

Check: `Y × Y` is `2`-differential, with rank sizes `1, 2, 5, 10, 20, 36, 65` on ranks `0` to
`6`; `Y × Z_1` has `1, 2, 5, 10, 20, 37, 68`.

### 4.2 Young's lattice

`YoungDiagram` is `1`-differential (`isDifferential_youngDiagram`).

*Needs:* the definition; Mathlib `YoungDiagram.cells_sup`, `YoungDiagram.cells_inf`; Tau Ceti
`YoungDiagram.isAddable_iff_rowLen`, `YoungDiagram.IsAddable.card_addCell`,
`YoungDiagram.isAddable_iff_isLowerSet`, `YoungDiagram.IsCorner`,
`YoungDiagram.IsCorner.card_erase`, `YoungDiagram.IsCorner.addCell_erase`,
`YoungDiagram.IsAddable.erase_addCell`.

Sources: Stanley, EC1, Example 3.21.2(2) (a sketch: distributivity for (D3), alternation of
addable and removable cells for (D2)); *Topics in Algebraic Combinatorics*, Lemma 8.3 (proof
read; it takes "`r + 1` ways to add a square, `r` to remove one" as clear). The two counts are
proved, in another encoding, in the library named under "Prior formalization"; 4.2 states them
as this roadmap's predicate on Mathlib's `YoungDiagram`, the instance through which every
general theorem applies to Young's lattice. Proved here.
- *Covers.* If `μ ⋖ ν`, take a cell `c` of `ν` not in `μ` that is minimal for the product order
  among such cells. A cell below `c` lies in `ν` (a lower set) and, by minimality, not in
  `ν` without `μ`; so it lies in `μ`, and `c` is addable to `μ`. Then `μ < addCell μ c ≤ ν`,
  so `ν = addCell μ c`. Conversely `μ ⋖ addCell μ c` for addable `c`: the cell counts differ by
  one (`IsAddable.card_addCell`) and `card` is strictly monotone on diagrams. So the upper covers
  of `μ` are the diagrams `addCell μ c`, `c` addable, distinct for distinct `c`, and (by
  `IsAddable.erase_addCell`, `IsCorner.addCell_erase`) the lower covers are the `erase μ c`, `c`
  a corner.
- (D1): `Set.Iic μ` injects into the subsets of `μ.cells`; `ρ = card` rises by one along covers.
- (D2): write `λ_i` for the length of row `i`. By `isAddable_iff_rowLen` the addable cells are
  `(0, λ_0)` and the `(i + 1, λ_{i+1})` with `λ_{i+1} < λ_i`. A cell `(i, j)` is a corner exactly
  when `j = λ_i − 1` and `λ_{i+1} < λ_i`. So `(i, λ_i − 1) ↦ (i + 1, λ_{i+1})` is a bijection from
  the corners onto the addable cells outside row `0`, and there is one more addable cell than
  corners. For `μ = ⊥` there is one addable cell and no corner.
- (D3): let `μ ≠ ν`. A common lower cover has `card` one less than both, and a common upper cover
  one more, so both counts are `0` unless `μ.card = ν.card = m`. Then `μ ⊓ ν < μ` (equality would
  give `μ ≤ ν` with equal sizes, so `μ = ν`) and `μ < μ ⊔ ν`. A common lower cover `u` satisfies
  `u ≤ μ ⊓ ν` and has `m − 1` cells, so `u = μ ⊓ ν`, and this happens exactly when
  `(μ ⊓ ν).card = m − 1` (then `μ ⊓ ν ⋖ μ`, since `card` is strictly monotone on diagrams).
  Likewise there is a common upper cover, namely `μ ⊔ ν`, exactly when `(μ ⊔ ν).card = m + 1`.
  By `cells_sup` and `cells_inf`, `(μ ⊓ ν).card + (μ ⊔ ν).card = 2m`, so the two conditions agree.

Checks.
- `μ = (3, 1, 1)`: addable cells `(0, 3)`, `(1, 1)`, `(3, 0)`; corners `(0, 2)`, `(2, 0)`.
- The equality `#addable = #corners + 1` holds for every partition of at most `8`.

### 4.3 Chains in Young's lattice are standard tableaux

For every Young diagram `μ`, `chainCount μ.card μ = TauCeti.standardCount μ`
(`chainCount_youngDiagram`).

*Needs:* 2.1, 4.2; Tau Ceti `TauCeti.standardCount`, `TauCeti.standardCount_eq_sum_corners`,
`YoungDiagram.IsCorner.card_erase`.

Source: *Topics in Algebraic Combinatorics*, Chapter 8, the encoding of a saturated chain from
`∅` by the tableau that records when each cell was added (p. 133). Proved here, by induction on
`μ.card`. For `μ = ⊥` both sides are `1`. Otherwise the chains of length `m + 1 = μ.card` ending
at `μ` are counted by their last step: `chainCount (m + 1) μ = ∑_{ν ⋖ μ} chainCount m ν`. By the
cover description of 4.2 the `ν ⋖ μ` are the `erase μ c` with `c` a corner, each with `m` cells
and distinct for distinct `c`. Induction and `TauCeti.standardCount_eq_sum_corners` conclude.

Consequently 2.3 and 2.4 for Young's lattice read `∑_{λ ⊢ n} (f^λ)² = n!` and
`∑_{λ ⊢ n} f^λ = ∑_j C(n, 2j) (2j − 1)!!`, the number of involutions of `n` letters; the first is
already Tau Ceti's `TauCeti.sum_sq_standardCount`, proved through Specht modules.

Check: chain counts agree with the hook-length formula for every partition of at most `8`; for
`(2, 2, 1)` both give `5`.

### Examples

- `rankLevel YoungDiagram n` is the set of diagrams with `n` cells.
- Rank `4` of Young's lattice: `(4), (3, 1), (2, 2), (2, 1, 1), (1, 1, 1, 1)`, with
  `e = 1, 3, 2, 3, 1`.

### Dependencies

Layers 1 and 2; Mathlib `YoungDiagram`; Tau Ceti `Combinatorics/Young`.

## Scope and ownership

Owned here: the notion of an `r`-differential poset, the up and down operators on integer
functions and their commutation relation, the uniqueness of common covers, the finiteness of
rank levels, the counts of Hasse walks from the bottom, of squared and plain chain counts, the
monotonicity of rank sizes, the spectrum of two consecutive levels, products, and the
`1`-differential structure of Young's lattice with its chain counts.

Already in the library or owned elsewhere, and not restated:
- Mathlib owns `YoungDiagram`, its distributive lattice structure, and `CovBy`.
- Tau Ceti owns addable cells and corners of Young diagrams, standard Young tableaux and their
  count `TauCeti.standardCount` with the corner recursion (used in 4.3), the hook-length formula
  (`TauCeti.standardCount_mul_prod_hookLength`), and the identity `∑ (f^λ)² = n!`
  (`TauCeti.sum_sq_standardCount`, in `RepresentationTheory/Symmetric/Specht/SumOfSquares.lean`);
  2.3 is its generalisation to every differential poset, and 4.3 connects the two.
- *Peck orders, the sl₂ method and the unimodality of Gaussian coefficients* owns the bounded
  Young lattices `L(m, n)` as finite graded orders, with weighted raising and lowering operators
  whose commutator is the sl₂ weight operator. The differential relation here is on the infinite
  lattice of all partitions, with unweighted operators. *Symmetric chain decompositions, Sperner
  properties and Dedekind numbers* owns the combinatorial side of Sperner theory; neither is
  used.
- Robinson–Schensted–Knuth correspondences and Specht modules belong to Tau Ceti; 2.3 is not
  proved through them.

Not treated here: Eulerian posets and the `cd`-index; the Fibonacci differential posets `Z_r` as
defined objects (EC1 asserts that they are lattices, "easy to check"; they appear only as test
cases); the exponential identities of EC1, Theorem 3.21.6, and the generating functions of
Theorems 3.21.9 and 3.21.11 (for the identity `exp((U + D)x) = exp(rx²/2 + Ux) exp(Dx)` EC1
indicates an induction on the coefficients and writes out a proof through the representation
`U = z`, `D = r d/dz`; the routes of 2.2–2.4 use instead the relation `D Uᵏ = Uᵏ D + r k Uᵏ⁻¹`
derived from 1.2); the count of all Hasse walks from the bottom (EC1, Theorem 3.21.10, second identity);
dual graded graphs and other generalisations; and the classification questions about
`1`-differential posets (EC1, Exercise 205).

Prior formalization. The ATLAS library (`facebookresearch/atlas-lean`, commit `f99a5a5dc`)
formalizes, in `v1/Atlas/AlgebraicCombinatorics/code/`, Chapter 8 of *Topics in Algebraic
Combinatorics* for Young's lattice only (`r = 1`), on its own definitions. Its
`HasseWalkFormula.numSYT λ` is defined as the number of saturated chains from the empty diagram
to `λ` (this roadmap's `chainCount λ.card λ` on `YoungDiagram`), and its
`HasseWalkFormula.hasseWalkCount ℓ λ` counts the Hasse walks of length `ℓ` from the empty diagram
(this roadmap's `hasseWalkCount ℓ ⊥ λ`); both use maps from `Fin (ℓ + 1)`, the encoding used
here, and no declaration is taken from it.
- `YoungTableaux.lean`, `YoungDiagram.young_commutation_coeff`: the coefficient form of (D2) and
  (D3) for Young's lattice, over its own lists of covering diagrams (the counts behind 4.2);
  `WalkCountOps.lean`, `WalkCountFormula.liftD_comp_liftU_sub`, and `WalkCountBridge.lean`,
  `WalkCountBridge.liftD_Q_mul_liftU_Q_sub`: `DU − UD = 1` on finitely supported integer and
  rational combinations of Young diagrams (the Young case of the forward half of 1.2);
- `HasseWalkFormula.lean`, `HasseWalkFormula.hasseWalkCount_formula` and
  `HasseWalkFormula.closedWalkCount_eq_doubleFactorial`: the Young case of 2.2;
- `SumSquaresFactorial.lean`, `sum_numSYT_sq_eq_factorial`: the sum of the squares of its chain
  counts over the diagrams with `n` cells is `n!` (the Young case of 2.3); the file imports
  `WalkTypeCount.lean`, whose finiteness instance `HasseWalks.hasseWalk_finite` is a `sorry`;
- `YoungEigenvalues.lean`, `YoungEigenvalues.young_lattice_eigenvalues_closed`: eigenspace
  dimensions of the two-level operator for an abstract family of operators on partition spaces
  whose fields assume `DU − UD = I`, `U` injective and `D` surjective (the file
  `YoungLatticeFamilyInstance.lean` contains only imports); `YoungEigenvalues.p_mono`: the
  partition numbers increase, by adding a part `1`.
Its `MathlibExt/Combinatorics/YoungTableaux/SumSYTCountSq.lean` proves `∑ (f^λ)² = n!` for
standard Young tableaux by deleting largest entries (`HookLengthWanted.sum_sytCount_sq`, in the
namespace `MathlibExt.Combinatorics.YoungTableaux`). Nothing there treats a general differential
poset, a parameter `r`, products, the converse half of 1.2, or the identification 4.3 of chains
with tableaux. The repository `math-proof/lemma` (commit `eb705e14d`) carries a reorganised copy
of these ATLAS files.

## Exact supplier contracts

### From Mathlib

- `CovBy` (`a ⋖ b`), `OrderBot`, `Set.Iic`, `Set.encard`, `Set.ncard`, `finsum` (`∑ᶠ`),
  `Nat.doubleFactorial`, `Nat.choose`, `Nat.factorial`.
- `Prod.mk_covBy_mk_iff`: `(a₁, b₁) ⋖ (a₂, b₂) ↔ a₁ ⋖ a₂ ∧ b₁ = b₂ ∨ b₁ ⋖ b₂ ∧ a₁ = a₂`
  (`Mathlib/Order/Cover.lean`).
- `Set.encard_union_eq`: `Disjoint s t → (s ∪ t).encard = s.encard + t.encard`
  (`Mathlib/Data/Set/Card.lean`).
- `finsum_mem_eq_finite_toFinset_sum`: a finsum over a finite set is the finset sum
  (`Mathlib/Algebra/BigOperators/Finprod.lean`).
- `YoungDiagram` with its `DistribLattice` and `OrderBot` instances, `YoungDiagram.card`,
  `YoungDiagram.cells_sup`, `YoungDiagram.cells_inf`
  (`Mathlib/Combinatorics/Young/YoungDiagram.lean`).
- `Nat.choose_succ_succ'` (Pascal's rule), `Nat.choose_succ_right_eq`
  (`C(n, k + 1) (k + 1) = C(n, k) (n − k)`), `Nat.doubleFactorial_add_two`,
  `Nat.doubleFactorial_two_mul` (`(2n)!! = 2ⁿ n!`), `Nat.factorial_eq_mul_doubleFactorial`
  (`(n + 1)! = (n + 1)!! n!!`) (`Mathlib/Data/Nat/Choose/Basic.lean`,
  `Mathlib/Data/Nat/Factorial/DoubleFactorial.lean`).
- `LinearMap.finrank_le_finrank_of_injective`, `Matrix.rank_transpose`,
  `Module.End.eigenvectors_linearIndependent` (eigenvectors for distinct eigenvalues are
  linearly independent).
- `Matrix.charpoly`, `Matrix.charpoly_units_conj` (conjugate matrices have the same
  characteristic polynomial), `Matrix.charpoly_diagonal`, `Matrix.charpoly_map`
  (`Mathlib/LinearAlgebra/Matrix/Charpoly/Basic.lean`).

### From Tau Ceti

- `TauCeti.standardCount μ = Fintype.card (StandardYoungTableau μ)`
  (`TauCeti/Combinatorics/Young/StandardTableau/Basic.lean`).
- `TauCeti.standardCount_eq_sum_corners (hμ : 0 < μ.card)`:
  `standardCount μ = ∑ c ∈ corners μ, standardCount (erase μ c)`
  (`TauCeti/Combinatorics/Young/StandardTableau/Corner.lean`).
- `YoungDiagram.IsAddable`, `YoungDiagram.addCell`, `YoungDiagram.isAddable_iff_rowLen`,
  `YoungDiagram.isAddable_iff_isLowerSet`, `YoungDiagram.IsAddable.card_addCell`,
  `YoungDiagram.IsAddable.erase_addCell` (`TauCeti/Combinatorics/Young/Addable.lean`).
- `YoungDiagram.IsCorner`, `YoungDiagram.erase`, `YoungDiagram.IsCorner.card_erase`
  (`TauCeti/Combinatorics/Young/Corner.lean`) and `YoungDiagram.IsCorner.addCell_erase`
  (`Addable.lean`).
- Cited in Scope only: `TauCeti.sum_sq_standardCount`,
  `TauCeti.standardCount_mul_prod_hookLength`.

## References

- R. P. Stanley, *Enumerative Combinatorics, Volume 1*, 2nd ed., version of 15 July 2011,
  https://math.mit.edu/~rstan/ec/ec1.pdf: §3.21, Definition 3.21.1 with note (a),
  Example 3.21.2, Propositions 3.21.3 and 3.21.4, Theorems 3.21.7, 3.21.8, 3.21.10 (with the
  note after it) and 3.21.12 with its proof; Exercise 205 of Chapter 3.
- R. P. Stanley, *Topics in Algebraic Combinatorics*, version of 1 February 2013,
  https://math.mit.edu/~rstan/algcomb/algcomb.pdf: Chapter 8, p. 133 (chains and standard
  tableaux), Lemma 8.3, Lemma 8.6, Theorem 8.7, Corollary 8.8 and Theorem 8.9.
- R. P. Stanley, *Differential posets*, J. Amer. Math. Soc. 1 (1988), 919–961, cited by EC1 as
  the origin of the notion together with S. Fomin's work on duality of graded graphs.
