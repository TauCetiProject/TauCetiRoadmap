# Roadmap: the exponential formula and labelled structures

**Summary.** A labelled structure on a finite set splits uniquely into connected pieces, one on
each block of a set partition: a graph into its connected components, a permutation into its
cycles. The exponential formula turns this splitting into an identity of exponential generating
functions. This roadmap states it for formal power series over a commutative `ℚ`-algebra and
derives the classical labelled counts from it.

The basic object is a weight `c(m)` for each block size `m`, with `c(0) = 0`. Sum, over all set
partitions of `{1, …, n}`, the product of the weights of the block sizes. Write `C` for the
exponential generating function `∑ c(m) Xᵐ / m!`. The restricted sum over partitions with exactly
`k` blocks is then `n!` times the coefficient of `Xⁿ` in `C^k / k!`. The full sum has exponential
generating function `exp C`.

For graphs, the structures are encoded as a class of labelled graphs that is closed under
isomorphism and holds for a graph exactly when it holds for each connected component. For such a
class with connected members counted by `D`, the members with `k` components are counted by
`D^k / k!`, and all members by `exp D`.

The headline consequences are these:
- Let `p` be any condition on cycle lengths. The permutations of `n` letters whose cycles, fixed
  points included, all have lengths satisfying `p` have exponential generating function
  `exp(∑_{m ≥ 1, p(m)} Xᵐ / m)`. Involutions and derangements are cases.
- The connected labelled graphs have exponential generating function
  `log(∑ 2^(n choose 2) Xⁿ / n!)`.
- There are `(m − 1)!/2` connected graphs on `m ≥ 3` labelled vertices in which every vertex has
  degree two. All such 2-regular graphs together have exponential generating function
  `exp(∑_{m ≥ 3} Xᵐ / (2m))`.
- The square of the exponential generating function of the two-colourable labelled graphs is the
  exponential generating function of `∑ₖ (n choose k) 2^(k(n − k))`.

The roadmap also proves that the Stirling numbers of the second kind count set partitions by
number of blocks, with their exponential generating functions and that of the Bell numbers.

The roadmap uses Mathlib's set partitions, its formal power series with substitution,
exponential and logarithm, its simple graphs, its permutations with their cycle types, and its
Stirling and Bell numbers. Cayley's count of labelled trees belongs to
SpanningTreesAndShortestPaths, and the asymptotics of the coefficients of these series are not
treated here; AnalyticCombinatoricsSingularityAnalysis is about them.

Layer 1 proves the exponential formula for block weights, with its derivative form, the
operations on exponential generating functions and the recurrences that follow from
`egf h = exp (egf f)`. Layer 2 treats set partitions and permutations, including permutations
weighted by their cycle lengths and number of cycles with the cycle indicator of `S_n`, and
Layer 3 labelled graphs.

## Conventions

- `R` is a commutative ring with an algebra structure over `ℚ`. The exponential generating
  function of a sequence `a : ℕ → R` is `egf a = ∑ aₙ Xⁿ / n!`, a Mathlib `PowerSeries R`, and
  `[Xⁿ] F` is the coefficient `PowerSeries.coeff n F`.
- For a series `C` with constant coefficient `0`, `exp C` is the substitution
  `(PowerSeries.exp R).subst C`, equal to `∑ₖ C^k / k!`. For `F` with constant coefficient `1`,
  `log F` is Mathlib's `PowerSeries.logOf F`, the substitution of `F − 1` into `log(1 + X)`.
  Mathlib's substitution into a series whose constant coefficient is not nilpotent is a junk
  value, which is why every exponential below is taken of a series with constant coefficient `0`.
- A set partition of a finite set `s` is a Mathlib `Finpartition s`: a finite set of nonempty,
  pairwise disjoint blocks whose union is `s`. The empty set has exactly one partition, with no
  blocks. For `c : ℕ → R`, the block-product sum `blockProductSum c n` is the sum over the
  partitions `P` of `Fin n` of `∏_{B ∈ P} c(#B)`; its value at `n = 0` is `1`.
- A labelled graph on `n` vertices is a `SimpleGraph (Fin n)`. Mathlib's `Connected` includes
  nonemptiness, so the graph on `Fin 0` is not connected and has no connected components.
- The cycle of a permutation `σ` through `i` has length `Function.minimalPeriod σ i`, which is
  `1` at a fixed point. Mathlib's `Equiv.Perm.cycleType` omits fixed points, so it is not used to
  state conditions on all cycle lengths.
- All counts are `Nat.card` of subtypes of finite types, cast to `ℚ` where they enter a series.
- "Proved here" means that the proof route is written out in full below. It claims no novelty.

## Layer 1: the exponential formula for block weights

### 1.1 The exponential formula

Define the exponential generating function `egf` and the block-product sum `blockProductSum`.

Prove `exponential_formula`. Let `c : ℕ → R` with `c(0) = 0`, and let `C = egf c`. Then:
- for all `n` and `k`, `k!` times the sum, over the partitions of `Fin n` with exactly `k` blocks,
  of `∏_{B ∈ P} c(#B)` equals `n! [Xⁿ] C^k`;
- `egf (blockProductSum c) = exp C`.

This is Flajolet–Sedgewick's translation of the constructions `SET_k` and `SET` (Theorem II.1,
pp. 103–104, proved on pp. 100–103), and Wilf's exponential formula (Theorem 3.4.1 and (3.4.5),
p. 81, proved through the Fundamental Lemma on p. 79). Both state it for numbers of objects. Here
the weights `c(m)` lie in any commutative `ℚ`-algebra; the route below is Flajolet–Sedgewick's
and uses nothing about the weights beyond `c(0) = 0`.

*Route* (proved here, after Flajolet–Sedgewick).
1. For `k ≥ 0` call a `k`-tuple `(B₁, …, B_k)` of nonempty, pairwise disjoint subsets of
   `Fin n` with union `Fin n` an ordered partition. Let `T(n, k)` be the sum of
   `∏ᵢ c(#Bᵢ)` over the ordered partitions with `k` parts.
2. The ordered partitions with sizes `(n₁, …, n_k)`, all `nᵢ ≥ 1` and `∑ nᵢ = n`, number
   `n!/(n₁! ⋯ n_k!)`. By induction on `k`: choose `B₁` among the `(n choose n₁)` subsets of size
   `n₁` (Mathlib `Finset.card_powersetCard`), then an ordered partition of the complement.
3. So `T(n, k) = ∑ n!/(n₁! ⋯ n_k!) ∏ c(nᵢ)` over these size vectors. The coefficient `[Xⁿ] C^k`
   is the sum of `∏ c(nᵢ)/nᵢ!` over all `(n₁, …, n_k)` with `∑ nᵢ = n` (Mathlib
   `PowerSeries.coeff_mul`, by induction on `k`). The terms with some `nᵢ = 0` vanish because
   `c(0) = 0`. Hence `T(n, k) = n! [Xⁿ] C^k`.
4. Sending an ordered partition to its set of parts is exactly `k!`-to-one onto the partitions
   with `k` blocks. The parts are `k` distinct sets, since they are nonempty and pairwise
   disjoint. Conversely the orderings of the `k` blocks of a partition are its `k!` preimages.
   This proves the first statement: `k!` times the restricted sum is `T(n, k)`.
5. `C` has constant coefficient `0`, so it can be substituted
   (`PowerSeries.HasSubst.of_constantCoeff_zero'`). By `PowerSeries.coeff_subst'` and
   `PowerSeries.coeff_exp`, `[Xⁿ] exp C = ∑ₖ [Xⁿ] C^k / k!`. Only `k ≤ n` contribute, because
   `C^k` has order at least `k`.
6. A partition of `Fin n` has at most `n` blocks. Summing the first statement over `k ≤ n` gives
   `blockProductSum c n / n! = [Xⁿ] exp C`, which is the second statement.

*Needs:* Mathlib `Finpartition`, `Finset.card_powersetCard`, `PowerSeries.coeff_mul`,
`PowerSeries.HasSubst.of_constantCoeff_zero'`, `PowerSeries.coeff_subst'`,
`PowerSeries.coeff_exp`.

**Checks.**
- `n = k = 0`: the empty partition has `0` blocks, and both sides are `1`.
- Weights `c = (0, 1, 1, 1, …)`, `n = 4`, `k = 2`. There are `7` partitions of `Fin 4` into two
  blocks, so the left side is `2! · 7 = 14`. On the right, `C = eˣ − 1` and
  `C² = e^(2x) − 2eˣ + 1`, whose coefficient of `x⁴` is `(16 − 2)/24`, and `4!` times it is `14`.
- The hypothesis `c(0) = 0` is needed. For `c = (1, 1, 1, …)`, `n = 0`, `k = 1`, no partition of
  `Fin 0` has a block, so the left side is `0`, while `[X⁰] C = c(0) = 1` makes the right side
  `1`.

### 1.2 The derivative form

Prove `mul_blockProductSum`. For every `c : ℕ → R`, with `R` any commutative semiring, and every
`n`, writing `h = blockProductSum c`:

```
n · h(n) = ∑_{k=0}^{n} (n choose k) · k · c(k) · h(n − k).
```

This is Wilf's recurrence (Theorem 3.10.1, p. 87), stated there for `n ≥ 1` and numbers of cards.
Wilf derives it from the exponential formula by logarithmic differentiation (his §1.6). Here it
holds for all weights and needs no hypothesis on `c(0)`, because the term `k = 0` carries the
factor `k`. At `n = 0` both sides are `0`.

Prove also `sum_finpartition_eq_blockProductSum`, the relabelling of step 1 below: for every
finset `s` with `#s = n` and every `g : ℕ → R`,
`∑_{P : Finpartition s} g(#P.parts) ∏_{B ∈ P} c(#B)` depends only on `n`, and for `g ≡ 1` it is
`blockProductSum c n`. Sections 2.3, 2.4 and 3.1 use it.

*Route* (proved here, combinatorially).
1. Relabelling. For a finite set `s` with `#s = m`, the sum over the partitions of `s` of
   `∏_{B} c(#B)` equals `h(m)`. Take a bijection `e : s ≃ Fin m` (Mathlib `Fintype.equivFin`
   composed with the equivalence of `s` with its subtype). Taking images of blocks under `e` is a
   bijection of partitions that preserves block sizes.
2. Write `n · ∏_{B ∈ P} c(#B) = ∑_{B ∈ P} #B · ∏_{B′ ∈ P} c(#B′)`, since the block sizes add up
   to `n`. Sum over `P`.
3. The pairs `(P, B)` with `B ∈ P` correspond bijectively to the pairs `(B, Q)` with `B` a
   nonempty subset of `Fin n` and `Q` a partition of its complement. The map takes `Q` to be the
   remaining blocks of `P`, and the inverse adds `B` to `Q`. Under it,
   `∏_{B′ ∈ P} c(#B′) = c(#B) ∏_{B′ ∈ Q} c(#B′)`.
4. By step 1 the inner sum over `Q` is `h(n − #B)`. Grouping the sets `B` by size `k ≥ 1` gives
   `(n choose k)` sets each. The missing term `k = 0` is `0`.

*Needs:* Mathlib `Finpartition`, `Fintype.equivFin`, `Finset.card_powersetCard`.

**Checks.**
- `c = (0, 1, 1, …)`, so `h` is the Bell numbers `1, 1, 2, 5, …`, and `n = 3`. The left side is
  `3 · 5 = 15`. The right side is `3·1·1·2 + 3·2·1·1 + 1·3·1·1 = 6 + 6 + 3 = 15`.
- `c(k)` is the number of connected graphs on `k` labelled vertices, `0, 1, 1, 4, …`, so that
  `h(n) = 2^(n choose 2)` (graphs counted by their components, Layer 3), and `n = 3`. The left
  side is `3 · 8 = 24`. The right side is `3·1·1·2 + 3·2·1·1 + 1·3·4·1 = 6 + 6 + 12 = 24`.

### 1.3 Operations on exponential generating functions

Prove, for `a, b : ℕ → R`:
- `egf_add`: `egf (a + b) = egf a + egf b`;
- `X_mul_egf`: `X · egf a = egf a'` with `a'(0) = 0` and `a'(n) = n · a(n − 1)` for `n ≥ 1`;
- `derivative_egf`: `d⁄dX (egf a) = egf (n ↦ a(n + 1))`, with Mathlib's `PowerSeries.derivative`;
- `X_mul_derivative_egf`: `X · d⁄dX (egf a) = egf (n ↦ n · a(n))`;
- `prod_egf`: for `k ∈ ℕ` and `f : Fin k → ℕ → R`, `∏_i egf (f i) = egf Ω` with
  `Ω(n) = ∑_{c : Fin n → Fin k} ∏_i f i (#c⁻¹(i))`, the sum over the weak ordered partitions of
  `Fin n` into `k` blocks, empty blocks allowed.

These are Stanley EC2, Proposition 5.1.15, (5.14)–(5.21), and Proposition 5.1.3. For sequences
counting labelled objects, the product is Flajolet–Sedgewick §II.2, (2)–(3), and
`X_mul_derivative_egf` is their pointing operation, Theorem II.3 (§II.6.1).

*Route* (proved here). The first four compare coefficients (Mathlib `PowerSeries.coeff_succ_X_mul`,
`PowerSeries.coeff_derivative`). The product is by induction on `k`.
1. Two factors. By `PowerSeries.coeff_mul`,
   `[Xⁿ](egf a · egf b) = ∑_{j ≤ n} a(j) b(n − j)/(j! (n − j)!)`, and
   `n!/(j! (n − j)!) = (n choose j)` by `Nat.add_choose_mul_factorial_mul_factorial`. So
   `egf a · egf b` is the `egf` of `n ↦ ∑_{j ≤ n} (n choose j) a(j) b(n − j)`.
2. A map `Fin n → Fin (k + 1)` is a subset `S = c⁻¹(k)` together with a map from the complement of
   `S` to `Fin k`. Composition with a bijection `Sᶜ ≃ Fin (n − #S)` is a bijection from the maps
   `Sᶜ → Fin k` to the maps `Fin (n − #S) → Fin k` that preserves the sizes of the fibres, so the
   sum over the maps with `c⁻¹(k) = S` is `f_k(#S)` times the sum `Ω` of the first `k` sequences at
   `n − #S`. There are `(n choose j)` subsets `S` with `j` elements, and step 1 is the induction
   step. For `k = 0` there is one map if `n = 0` and none otherwise.

*Needs:* 1.1; Mathlib `PowerSeries.coeff_mul`, `PowerSeries.derivative`,
`PowerSeries.coeff_derivative`, `PowerSeries.coeff_succ_X_mul`,
`Nat.add_choose_mul_factorial_mul_factorial`, `Finset.card_powersetCard`, `Fintype.equivFin`.

**Checks.**
- `f i ≡ 1`: `Ω(n) = kⁿ`, and `egf` of it is `(eˣ)^k = e^(kX)`; `k = 0`: `Ω(n) = [n = 0]` and the
  empty product is `1`.
- Requiring nonempty blocks (surjections `c`) instead gives `(eˣ − 1)^k`, a different series: at
  `n = 1`, `k = 2` there are `2` maps but no surjection.
- `a ≡ 1`: `d⁄dX eˣ = eˣ` and `X · d⁄dX eˣ = egf (n ↦ n) = X eˣ`.

### 1.4 Recurrences from `egf h = exp (egf f)`

Prove `succ_eq_sum_of_egf_eq_exp`: if `f(0) = 0` and `egf h = exp (egf f)`, then for every `n`,
- `h(n + 1) = ∑_{k=0}^{n} (n choose k) h(k) f(n + 1 − k)`, and
- `f(n + 1) = h(n + 1) − ∑_{k=1}^{n} (n choose k) h(k) f(n + 1 − k)`.

This is Stanley EC2, Proposition 5.1.7, (5.7) and (5.8); Wilf's Theorem 3.10.1 (p. 87) is the first
identity multiplied by `n + 1`, for numbers of objects. For `h = blockProductSum c` the first is
1.2 at `n + 1` divided by `n + 1`; here `h` is any sequence with this series, over a `ℚ`-algebra.

*Route* (proved here). By `PowerSeries.derivative_subst` and `PowerSeries.derivative_exp`,
`d⁄dX (egf h) = d⁄dX (egf f) · egf h`; read coefficients with `derivative_egf` and the product of
two factors in step 1 of the route of 1.3. The second identity isolates the term `k = 0`, where
`h(0) = 1` (`PowerSeries.constantCoeff_exp`).

*Needs:* 1.1, 1.3; Mathlib `PowerSeries.derivative_subst`,
`PowerSeries.derivative_exp`, `PowerSeries.constantCoeff_exp`.

**Checks.**
- `f = (0, 1, 1, …)`: `h` is the Bell numbers and the first identity is `Nat.bell_succ`; the
  second at `n = 2` reads `1 = 5 − (2 · 1 · 1 + 1 · 2 · 1)`.
- `f(n) = (n − 1)!` for `n ≥ 1`: `h(n) = n!`, and `∑_k (n choose k) k! (n − k)! = (n + 1)!`.

### Examples

- `c = (0, 1, 1, …)` gives the set partitions (Layer 2). `c(0) = 0` and `c(m) = (m − 1)!` for
  `m ≥ 1` give all permutations, with `C = log(1/(1 − X))` and `exp C = 1/(1 − X)`.

### Dependencies

Mathlib: `Finpartition`, `PowerSeries` with `coeff_mul`, `exp`, `coeff_exp`, `subst`,
`HasSubst.of_constantCoeff_zero'`, `coeff_subst'`, `derivative`, `derivative_subst`,
`derivative_exp`, `coeff_derivative`, `coeff_succ_X_mul`, `constantCoeff_exp`;
`Nat.add_choose_mul_factorial_mul_factorial`, `Finset.card_powersetCard`, `Fintype.equivFin`.

## Layer 2: set partitions and permutations

### 2.1 Stirling numbers count set partitions

Prove `card_finpartition_filter_card_parts`. For every finite set `s` in a type with decidable
equality and every `k`, the number of partitions of `s` with exactly `k` blocks is
`Nat.stirlingSecond (#s) k`, which Mathlib defines by its recursion. The statement is the
content of Wilf's §3.6 (p. 83) and Flajolet–Sedgewick's §II.3.1 (pp. 108–109), where these
numbers are defined as the count.

*Route* (proved here), by induction on `#s`.
1. If `s = ∅`, there is one partition, with `0` blocks. This agrees with
   `Nat.stirlingSecond_zero` and `Nat.stirlingSecond_zero_succ`.
2. If `s` is nonempty, no partition has `0` blocks. This agrees with
   `Nat.stirlingSecond_succ_zero`.
3. It remains to count the partitions of `s = insert a t`, with `a ∉ t`, into `k + 1` blocks.
4. Those in which `{a}` is a block correspond to the partitions of `t` with `k` blocks: remove or
   add that block.
5. In the others, `a` lies in a block with further elements. Removing `a` from its block gives a
   partition of `t` with `k + 1` blocks together with the choice of one of them. Conversely, add
   `a` to the chosen block.
6. So the count is `(k + 1) S(#t, k + 1) + S(#t, k)`. This is `Nat.stirlingSecond_succ_succ`.

*Needs:* Mathlib `Finpartition`, `Nat.stirlingSecond`, `Nat.stirlingSecond_zero`,
`Nat.stirlingSecond_zero_succ`, `Nat.stirlingSecond_succ_zero`, `Nat.stirlingSecond_succ_succ`.

**Checks.**
- `#s = 4`: `1, 7, 6, 1` partitions with `1, 2, 3, 4` blocks, `15` in all.
- `k > #s`: no partition, and `S(#s, k) = 0`.

### 2.2 Generating functions of the Stirling and Bell numbers

Prove `egf_stirlingSecond_and_bell`:
- for every `k`, `k! · ∑ₙ S(n, k) Xⁿ / n! = (eˣ − 1)^k`, where `eˣ − 1` is
  `PowerSeries.exp ℚ − 1`;
- `∑ₙ Bₙ Xⁿ / n! = exp(eˣ − 1)`, with `Bₙ` Mathlib's `Nat.bell`.

These are Flajolet–Sedgewick (13) and the set-partition series of §II.3.1 (Figure II.3 and
pp. 107–109), and Wilf (3.6.1) and (3.6.2) (p. 83).

*Route* (proved here).
1. Stirling numbers. Take `c = (0, 1, 1, …)`, whose exponential generating function is
   `PowerSeries.exp ℚ − 1`, coefficient by coefficient. By 1.1, `k!` times the number of
   partitions of `Fin n` with `k` blocks is `n! [Xⁿ] (eˣ − 1)^k`. By 2.1 that number is
   `S(n, k)`.
2. Bell numbers. `Nat.bell` is defined by its recursion `Nat.bell_succ`:
   `B(n + 1) = ∑_{i ≤ n} (n choose i) B(n − i)`.
3. Let `F = exp(eˣ − 1)` and `g = eˣ − 1`. By the chain rule `PowerSeries.derivative_subst` and
   `PowerSeries.derivative_exp`, `F′ = F · eˣ`.
4. Writing `F = ∑ fₙ Xⁿ` and comparing coefficients of `Xⁿ`:
   `(n + 1) f_{n+1} = ∑_{i ≤ n} fᵢ / (n − i)!`.
5. So `bₙ = n! fₙ` satisfies `b_{n+1} = ∑_{i ≤ n} (n choose i) bᵢ`. Reindexing `i ↦ n − i`, this
   is the recursion of `Nat.bell`.
6. The constant coefficient of `F` is that of `PowerSeries.exp ℚ`, namely `1`
   (`PowerSeries.constantCoeff_subst_of_constantCoeff_zero`, `PowerSeries.constantCoeff_exp`).
   This is `B₀ = 1`.
7. By induction `bₙ = Bₙ`.

*Needs:* 1.1, 2.1; Mathlib `PowerSeries.exp`, `PowerSeries.derivative_subst`,
`PowerSeries.derivative_exp`, `PowerSeries.constantCoeff_subst_of_constantCoeff_zero`,
`PowerSeries.constantCoeff_exp`, `Nat.bell`, `Nat.bell_succ`.

**Checks.**
- `k = 0`: `S(n, 0)` is `1` at `n = 0` and `0` otherwise, and `(eˣ − 1)⁰ = 1`.
- `k = 2`: `S(n, 2) = 2^(n−1) − 1` for `n ≥ 1`, which is `n!/2` times the coefficient
  `(2ⁿ − 2)/n!` of `xⁿ` in `(eˣ − 1)²`.
- `B₀, …, B₆ = 1, 1, 2, 5, 15, 52, 203`, the coefficients of `exp(eˣ − 1)` times `n!`, and the
  numbers of partitions of `Fin n` (the sums over `k` of 2.1).

### 2.3 Permutations with restricted cycle lengths

Prove `egf_card_perm_cycle_lengths`. Let `p` be a decidable predicate on `ℕ`. Count the
permutations `σ` of `Fin n` such that `p(minimalPeriod σ i)` holds for every `i`, that is,
every cycle of `σ`, fixed points included, has a length satisfying `p`. These counts have
exponential generating function `exp(∑_{m ≥ 1, p(m)} Xᵐ / m)`.

This is Flajolet–Sedgewick, Proposition II.4 (p. 120), with no condition on the number of
cycles, and Wilf's §3.5 (pp. 81–83). The special case `p(m) ⇔ m ∣ M` is Wilf's Theorem 3.8.1
(pp. 84–85). Flajolet–Sedgewick justify the statement by the decomposition of a permutation into
its cycles together with Theorem II.1; the route below writes that out.

*Route* (proved here).
1. Weights. Let `c(m) = (m − 1)!` if `m ≥ 1` and `p(m)`, and `c(m) = 0` otherwise. Then
   `c(0) = 0` and `egf c = ∑_{m ≥ 1, p(m)} Xᵐ / m`, since `(m − 1)!/m! = 1/m`.
2. Cyclic permutations of a block. Call a permutation of a finite set `B` cyclic if it has a
   single orbit. For `#B = m ≥ 2` these are the permutations of cycle type `{m}`: a cyclic
   permutation is a cycle whose support is `B` (Mathlib `Equiv.Perm.IsCycle.cycleType`).
   Transport to `Fin m` and apply `Equiv.Perm.card_of_cycleType_singleton` with
   `(m choose m) = 1`: there are `(m − 1)!` of them. For `m = 1` the identity is the only one,
   and `0! = 1`.
3. Decomposition. A permutation `σ` of `Fin n` determines the partition of `Fin n` into its
   orbits, and on each orbit it restricts to a cyclic permutation. Conversely, given a partition
   and a cyclic permutation of each block, there is exactly one `σ` that acts as the given
   permutation on each block. Every point lies in exactly one block, and the orbits of this `σ`
   are the blocks.
4. Orbit sizes. The orbit of `i` has `minimalPeriod σ i` elements (Mathlib
   `MulAction.minimalPeriod_eq_card` for the cyclic subgroup generated by `σ`, with
   `Equiv.Perm.smul_def`). So the permutations counted are exactly those whose orbit partition
   has all block sizes satisfying `p`.
5. By steps 2–4 and the relabelling step 1 of 1.2, their number is
   `∑_P ∏_{B ∈ P} c(#B) = blockProductSum c n`. Conclude by 1.1.

*Needs:* 1.1, the relabelling step of 1.2; Mathlib `Equiv.Perm.cycleType`,
`Equiv.Perm.IsCycle.cycleType`, `Equiv.Perm.card_of_cycleType_singleton`,
`MulAction.minimalPeriod_eq_card`, `Equiv.Perm.smul_def`.

**Checks.**
- `p` always true: `exp(log(1/(1 − X))) = 1/(1 − X)`, and all `n!` permutations are counted.
- Involutions, `p(m) ⇔ m ≤ 2` (Flajolet–Sedgewick, Example II.13, p. 122). By
  `Function.isPeriodicPt_iff_minimalPeriod_dvd` these are the `σ` with `σ² = 1`. Counts for
  `n = 0, …, 6`: `1, 1, 2, 4, 10, 26, 76`, the coefficients of `exp(X + X²/2)` times `n!`.
- Derangements, `p(m) ⇔ m ≥ 2`: `1, 0, 1, 2, 9, 44, 265`, Mathlib's `numDerangements`, from
  `exp(−X)/(1 − X)`.
- Wilf's Theorem 3.8.1 with `M = 3`, `p(m) ⇔ m ∣ 3`: `1, 1, 1, 3, 9, 21, 81`.
- `p` never true: only the empty permutation, so the series is `1`.
- A plausible wrong reading puts the condition on Mathlib's `cycleType`, which lists only cycles
  of length at least two. For `p(m) ⇔ m ≥ 2` that reading would count all `6` permutations of
  `Fin 3` instead of the `2` derangements.

### 2.4 Permutations weighted by their cycles

For a finite type `α` and `f, g : ℕ → R`, let
`P_{f,g}(α) = ∑_{σ : Equiv.Perm α} g(ℓ(σ)) ∏_{m ∈ σ.partition} f(m)`, where Mathlib's
`Equiv.Perm.partition σ` is the partition of `card α` into the cycle lengths of `σ`, fixed points
included, and `ℓ(σ)` is its number of parts, the number of cycles of `σ`. This is Tau Ceti's
`TauCeti.orbitCount σ`, by `Equiv.Perm.orbitCount_eq_card_parts_partition`. Let
`L_f = ∑_{m ≥ 1} f(m) Xᵐ/m` (`cycleSeries f`), which is `egf c` for `c(0) = 0` and
`c(m) = (m − 1)! f(m)`.

- **Orbit decomposition** (`card_perm_orbit_eq`). For a partition `P` of `univ : Finset α`, the
  permutations whose cycles, fixed points included, are the blocks of `P` number
  `∏_{B ∈ P} (#B − 1)!`. This is steps 2–4 of 2.3 as a lemma.
- **The compositional form** (`permSum_congr`, `egf_permSum`). `P_{f,g}(α)` depends only on
  `card α`, and `egf (n ↦ P_{f,g}(Fin n)) = (egf g).subst L_f`. No condition on `g(0)` is needed:
  the coefficient at `n = 0` is `g(0)`.
- **The exponential form and the cycle indicator** (`egf_sum_prod_cycleWeight`). For
  `t : ℕ → R`, `egf (n ↦ ∑_{σ : Equiv.Perm (Fin n)} ∏_{m ∈ σ.partition} t(m)) = exp L_t`. In
  particular, in `MvPolynomial ℕ ℚ` with `t(m)` the variable `t_m`, the cycle indicator
  `Z_n = (1/n!) ∑_σ ∏_i t_i^(c_i(σ))`, with `c_i(σ)` the number of cycles of length `i`,
  satisfies `∑_n Z_n Xⁿ = exp(∑_{i ≥ 1} t_i Xⁱ/i)` in `(MvPolynomial ℕ ℚ)⟦X⟧`.

These are Stanley EC2, Corollaries 5.1.8 and 5.1.9, and Stanley EC1, Theorem 1.3.3 (2nd ed.,
§1.3), which states the universal case of the exponential form; 2.3 is the case `g ≡ 1`,
`t = [p]`. Flajolet–Sedgewick, Proposition II.4 (p. 120), is the compositional form for `f` and `g`
with values in `{0, 1}`. The weights lie in any commutative `ℚ`-algebra, as Stanley EC2, Proposition
7.7.4 needs (it takes them in a ring of symmetric functions).

*Route* (proved here). The orbit decomposition is steps 2–4 of 2.3. Grouping permutations by
their orbit partition, `P_{f,g}(α) = ∑_P g(#P) ∏_{B ∈ P} c(#B)`, which depends only on `card α` by
the relabelling lemma of 1.2. For the compositional form take `α = Fin n` and split the sum by
`k = #P ≤ n`. Since `c(0) = 0`, the first statement of 1.1 gives `n! [Xⁿ] L_f^k / k!` for the
partitions with `k` blocks, so
`P_{f,g}(Fin n) = n! ∑_{k ≤ n} (g(k)/k!) [Xⁿ] L_f^k`. This is `n!` times the coefficient of `Xⁿ` in
`(egf g).subst L_f` by `PowerSeries.coeff_subst'`, the terms with `k > n` vanishing because `L_f^k`
has order at least `k`. The exponential form is `g ≡ 1`.

*Needs:* 1.1, 1.2, 2.3; Tau Ceti `TauCeti.orbitCount`,
`Equiv.Perm.orbitCount_eq_card_parts_partition`; Mathlib `Equiv.Perm.partition`,
`Equiv.Perm.card_of_cycleType_singleton`, `PowerSeries.HasSubst.of_constantCoeff_zero'`,
`PowerSeries.coeff_subst'`, `MvPolynomial`.

**Checks.**
- `f ≡ 1`, `g(k) = sᵏ` over `ℚ[s]`: `∑_σ s^(ℓ(σ)) = s(s + 1)⋯(s + n − 1)`; for `n = 3`,
  `s³ + 3s² + 2s`, from `(1 − X)^(−s)`.
- `t ≡ 1`: `exp(log(1/(1 − X))) = 1/(1 − X)`, and `∑_σ 1 = n!`. `t(1) = 1`, `t(m) = 0` for
  `m ≥ 2`: only the identity has nonzero weight, and the series is `exp X`.
- `t(m) = [m ≤ 2]`: the involutions `1, 1, 2, 4, 10, 26`, as in 2.3.
- `Z_2 = (t_1² + t_2)/2` and `Z_3 = (t_1³ + 3 t_1 t_2 + 2 t_3)/6`, the coefficients of `X²` and
  `X³` of `exp(t_1 X + t_2 X²/2 + t_3 X³/3)`.
- On `Fin 3`, the partition `01|2` is the orbit partition of one permutation, `1! · 0!`, and `⊤`
  of the two `3`-cycles, `2!`.
- Using `Equiv.Perm.cycleType`, which omits fixed points, in place of `Equiv.Perm.partition`
  would weight the identity of `Fin 3` by `s⁰` instead of `s³` in the first Check, and `t(1) = 0`
  would not cut out the derangements.

### Examples

- Set partitions with all blocks of size at most two are counted by `exp(X + X²/2)`, by 1.1 with
  `c = (0, 1, 1, 0, 0, …)`, the same numbers as the involutions of 2.3.

### Dependencies

Layer 1; Tau Ceti `TauCeti.orbitCount`, `Equiv.Perm.orbitCount_eq_card_parts_partition`; Mathlib
`Nat.stirlingSecond` and its recursion lemmas, `Nat.bell`, `Nat.bell_succ`, `Equiv.Perm.partition`,
`PowerSeries.derivative_subst`, `PowerSeries.derivative_exp`,
`PowerSeries.constantCoeff_subst_of_constantCoeff_zero`, `PowerSeries.constantCoeff_exp`,
`Equiv.Perm.cycleType`, `Equiv.Perm.IsCycle.cycleType`, `Equiv.Perm.card_of_cycleType_singleton`,
`MulAction.minimalPeriod_eq_card`, `Equiv.Perm.smul_def`.

## Layer 3: labelled graphs

### 3.1 Classes of graphs closed under components

Define `ComponentClosedGraphClass`. It consists of a property `Mem` of graphs `G` on `Fin n`, for
every `n`, satisfying two conditions:
- it is invariant under isomorphism between graphs on `Fin m` and `Fin n`;
- `Mem G` holds exactly when every connected component `C` of `G` is isomorphic, as the induced
  graph `G.induce C.supp`, to a member on some `Fin m`.
The second condition forces the graph on `Fin 0`, which has no components, to be a member. It also
implies the first, since an isomorphism carries the components of one graph to isomorphic components
of the other; the first is kept as a field because the routes below use it directly.

Prove `ComponentClosedGraphClass.exponential_formula`. Let `𝒢` be such a class and `D` the
exponential generating function of the numbers of connected members on `Fin m`. Then:
- for all `n` and `k`, `k!` times the number of members on `Fin n` with exactly `k` connected
  components is `n! [Xⁿ] D^k`;
- the exponential generating function of the numbers of members is `exp D`.

This is Wilf's Theorem 3.4.1 (p. 81) for an exponential family whose cards are the connected
members (his §3.3, Example 1, pp. 76–77, for all graphs). It is also Flajolet–Sedgewick's
relation `G = SET(K)` of Example II.15 (p. 138), with the count by number of components given by
the construction `SET_k` of Theorem II.1 (p. 104). Both sources treat the family of all graphs and
individual families; the class here is any class closed under components.

*Route* (proved here).
1. The component partition. For a graph `G` on `Fin n`, the supports of its connected
   components form a partition `π(G)` of `Fin n`. Its number of blocks is
   `Nat.card G.ConnectedComponent`.
2. Graphs with a given component partition. Fix a partition `P`. The graphs `G` with
   `π(G) = P` correspond bijectively to the families `(G_B)_{B ∈ P}` with each `G_B` a
   connected graph on `B`. The map takes `G_B = G.induce B`, and the inverse takes the union.
   A graph with `π(G) = P` has no edge between different blocks, and the components of a union
   of connected graphs on disjoint blocks are those blocks.
3. Membership. By the second condition, `G` is a member exactly when each `G_B` is isomorphic to
   a member. By the first condition, this does not depend on which bijection `B ≃ Fin #B` is used
   to transport it (Mathlib `Fintype.equivFin`).
4. Counting. The connected members on `B` number `d(#B)`, where `d(m)` counts the connected
   members on `Fin m`; transport along a bijection preserves connectedness. Also `d(0) = 0`,
   since no graph on `Fin 0` is connected.
5. So the members with `k` components number the `k`-block part of `blockProductSum d n`, and
   all members number `blockProductSum d n`. Conclude by 1.1.

*Needs:* 1.1, the relabelling step of 1.2; Mathlib `SimpleGraph.ConnectedComponent`,
`SimpleGraph.ConnectedComponent.supp`, `SimpleGraph.ConnectedComponent.mem_supp_iff`,
`SimpleGraph.induce`, `SimpleGraph.Iso`, `SimpleGraph.Connected`, `Fintype.equivFin`.

**Checks.**
- The graph on `Fin 0` is a member of every such class, so the series of all members has
  constant coefficient `1`, as `exp D` does.
- All graphs, `n = 1, …, 6`: `1, 1, 4, 38, 728, 26704` connected, `1, 2, 8, 64, 1024, 32768` in
  all.
- Two-colourable graphs, `n = 1, …, 6`: `1, 1, 3, 19, 195, 3031` connected,
  `1, 2, 7, 41, 376, 5177` in all.
- Graphs with every degree equal to `2`, `n = 1, …, 6`: `0, 0, 1, 3, 12, 60` connected,
  `0, 0, 1, 3, 12, 70` in all.
- The property "connected" is not such a class. The graph on `Fin 0` has no components, so the
  second condition would make it a member, but it is not connected.

### 3.2 Connected labelled graphs

Prove `egf_card_connected`: the exponential generating function of the numbers of connected
simple graphs on `Fin n` is `log(∑ₙ 2^(n choose 2) Xⁿ / n!)`. This is Flajolet–Sedgewick,
Example II.15, (57) (p. 138), and Wilf §3.10 (pp. 86–87), where the series is noted to be
divergent and is used as a formal series.

*Route* (proved here).
1. The class of all graphs satisfies both conditions of 3.1. For the second, the induced graph
   on a component is isomorphic to its transport to `Fin m` along `Fintype.equivFin`.
2. There are `2^(n choose 2)` graphs on `Fin n`. A graph is determined by its edge set
   (`SimpleGraph.edgeSet_injective`), and every set of non-diagonal elements of `Sym2 (Fin n)`
   is the edge set of exactly one graph (`SimpleGraph.fromEdgeSet`). There are
   `(n choose 2)` such elements (`Sym2.card_subtype_not_diag`).
3. By 3.1, `G = exp D` with `G = egf(2^(n choose 2))` and `D` the series of connected graphs,
   whose constant coefficient is `0`.
4. Take `log` of both sides. Substitution of `D` is an algebra map
   (`PowerSeries.coe_substAlgHom`), so it sends `1` to `1`, and with `PowerSeries.subst_sub`
   this gives `G − 1 = (exp − 1).subst D`. By `PowerSeries.subst_comp_subst_apply` (with
   `PowerSeries.HasSubst.exp_sub_one`), `logOf G = ((log).subst(exp − 1)).subst D`.
5. By `PowerSeries.subst_log_exp_sub_one` this is `X.subst D`, which is `D` by
   `PowerSeries.subst_X`.

*Needs:* 3.1; Mathlib `SimpleGraph.edgeSet_injective`, `SimpleGraph.fromEdgeSet`,
`Sym2.card_subtype_not_diag`, `PowerSeries.logOf`, `PowerSeries.coe_substAlgHom`,
`PowerSeries.HasSubst.exp_sub_one`, `PowerSeries.subst_sub`,
`PowerSeries.subst_comp_subst_apply`, `PowerSeries.subst_log_exp_sub_one`,
`PowerSeries.subst_X`, `Fintype.equivFin`.

**Checks.**
- Connected graphs on `1, …, 6` vertices: `1, 1, 4, 38, 728, 26704` (Wilf, p. 87). On three
  vertices, the `4` are the three paths and the triangle, out of `8` graphs.
- Wilf's recurrence (3.10.2) at `n = 3` is the second Check of 1.2.

### 3.3 Two-regular labelled graphs

Prove `card_two_regular`:
- for every `m`, the number of connected simple graphs on `Fin m` in which every vertex has
  exactly two neighbours is `(m − 1)!/2` if `m ≥ 3`, and `0` if `m ≤ 2`;
- the exponential generating function of the numbers of all simple graphs on `Fin n` in which
  every vertex has exactly two neighbours is `exp(∑_{m ≥ 3} Xᵐ / (2m))`.

The quotient `(m − 1)!/2` is exact for `m ≥ 3`. This is Wilf §3.9, (3.9.1) (pp. 85–86), and
Flajolet–Sedgewick, Note II.22, (53) (p. 133). Both sources give the connected count as the
number of undirected cycles of length `m`. The route proves the correspondence.

*Route for the connected count* (proved here). Let `V = Fin m`.
1. Small `m`. If `m = 1` or `m = 2`, a vertex has at most `m − 1 ≤ 1` neighbours, so no graph
   on `Fin m` is 2-regular. For `m = 0` the graph on `Fin 0` is vacuously 2-regular but not
   connected. From now on `m ≥ 3`.
2. Cyclic permutations. A permutation of `V` with a single orbit has cycle type `{m}`, and there
   are `(m − 1)!` of them (step 2 of 2.3).
3. The graph of a cyclic permutation. For such a `σ`, let `G_σ` have `u ~ v` if and only if
   `v = σ u` or `u = σ v`. It has no loops, as `σ` has no fixed point. The neighbours of `u` are
   `σ u` and `σ⁻¹ u`, which are distinct because `σ² u ≠ u` (the period of `u` is `m ≥ 3`). So
   `G_σ` is 2-regular. It is connected, because every vertex is `σʲ u₀` and `σʲ u₀ ~ σʲ⁺¹ u₀`.
4. Each such graph comes from exactly two permutations. Clearly `G_σ = G_{σ⁻¹}`, and `σ ≠ σ⁻¹`
   since `σ² ≠ 1`. Conversely let `G_τ = G_σ`, where `τ` is also cyclic, and fix `u₀`. Then
   `τ u₀` is a neighbour of `u₀`, so `τ u₀ = σ u₀` or `τ u₀ = σ⁻¹ u₀`; replacing `σ` by `σ⁻¹`,
   assume the first.
5. We show `τʲ u₀ = σʲ u₀` for all `j` by induction. Suppose it holds up to `j ≥ 1`. Then
   `τʲ⁺¹ u₀` is a neighbour of `σʲ u₀`, so it is `σʲ⁺¹ u₀` or `σʲ⁻¹ u₀ = τʲ⁻¹ u₀`. The second
   would give `τ²(τʲ⁻¹ u₀) = τʲ⁻¹ u₀`, impossible for a cyclic `τ` on `m ≥ 3` points.
6. Since `u₀` generates `V` under `σ`, this gives `τ = σ`.
7. Every connected 2-regular graph `G` arises. Pick `u₀` and a neighbour `u₁`. Let `u_{j+1}` be
   the neighbour of `u_j` other than `u_{j−1}`, and let `r` be the least index with
   `u_r ∈ {u₀, …, u_{r−1}}`. Then `u_r = u₀`:
   - `u_r ≠ u_{r−1}`, since there are no loops;
   - `u_r ≠ u_{r−2}`, by the choice of `u_r`;
   - `u_r = u_i` with `1 ≤ i ≤ r − 3` would give `u_i` the three distinct neighbours
     `u_{i−1}`, `u_{i+1}` and `u_{r−1}`.
   Also `r ≥ 3`. Every `u_i` with `i < r` then has both of its neighbours among
   `u₀, …, u_{r−1}`. Since `G` is connected, these are all the vertices, so `r = m`.
8. Put `σ(u_i) = u_{i+1 mod m}`. This `σ` is cyclic, every edge `u_i u_{i+1}` of `G_σ` is an edge
   of `G`, and both graphs are 2-regular, so `G_σ = G`.
9. So the connected 2-regular graphs number `(m − 1)!/2`.

*Route for the series* (proved here).
1. The property "every vertex has exactly two neighbours" satisfies both conditions of 3.1.
   An isomorphism carries neighbour sets bijectively. The neighbours of a vertex lie in its
   component, and they are its neighbours in the induced graph on that component.
2. By the connected count, `D = ∑_{m ≥ 3} ((m − 1)!/2) Xᵐ/m! = ∑_{m ≥ 3} Xᵐ / (2m)`.
   Conclude by 3.1.

*Needs:* 2.3 (its step 2), 3.1; Mathlib `Equiv.Perm.cycleType`,
`Equiv.Perm.card_of_cycleType_singleton`, `SimpleGraph.neighborSet`, `SimpleGraph.Connected`,
`SimpleGraph.ConnectedComponent`.

**Checks.**
- Connected counts for `m = 3, 4, 5, 6`: `1, 3, 12, 60`, which are `2!/2, 3!/2, 4!/2, 5!/2`.
- All 2-regular graphs for `n = 0, …, 6`: `1, 0, 0, 1, 3, 12, 70`. At `n = 6` the count is the
  `60` hexagons plus the `10` ways to split six vertices into two triangles.
- Connectivity matters in the first statement. At `m = 6` there are `70` 2-regular graphs but
  only `60 = 5!/2` connected ones.

### 3.4 Labelled bipartite graphs

Prove `egf_card_colorable_two_sq`. Let `β(n)` be the number of two-colourable simple graphs on
`Fin n`, those with a proper colouring by `Fin 2` (Mathlib `SimpleGraph.Colorable 2`), and let
`γₙ = ∑ₖ (n choose k) 2^(k(n − k))`. Then `(∑ β(n) Xⁿ/n!)² = ∑ γₙ Xⁿ/n!`. The square root of
a series with constant coefficient `1` is unique among series with constant coefficient `1`, so
this is Wilf's Theorem 3.11.1, (3.11.5) (p. 89; proof pp. 87–89). Flajolet–Sedgewick, Note II.27
(p. 138), gives `γₙ`, the connected two-coloured graphs as its logarithm, and the two-colourable
graphs as `exp(½ log Γ) = Γ^(1/2)`, with `Γ = ∑ γₙ Xⁿ/n!`.

*Route* (proved here, after Wilf).
1. The class. Two-colourability satisfies both conditions of 3.1. Compose a colouring with an
   isomorphism; colour each component separately; restrict a colouring to an induced subgraph.
   Let `D` be the series of connected two-colourable graphs. By 3.1, the two-colourable graphs
   with `k` components number `n! [Xⁿ] D^k / k!`, and `egf β = exp D`.
2. Colourings of a connected graph. A connected two-colourable graph on a nonempty vertex set has
   exactly two proper colourings by `Fin 2`. The colours alternate along every edge, so the
   colour of `u` is that of a fixed vertex `v₀` plus the length of any walk from `v₀` to `u`,
   modulo `2`. So a colouring is determined by its value at `v₀`, and both values occur, one
   colouring being the other followed by the swap of `Fin 2`.
3. Colourings of a two-colourable graph. One with `k` components has `2^k` proper colourings,
   since its colourings are the families of colourings of its components.
4. Counting pairs. The pairs `(G, c)` of a graph on `Fin n` and a proper colouring
   `c : Fin n → Fin 2` number `γₙ`. Choose `c`, with `k = #c⁻¹(0)`, in `(n choose k)` ways. Then
   choose `G` among the graphs all of whose edges join `c⁻¹(0)` to `c⁻¹(1)`: `2^(k(n − k))`
   ways.
5. By steps 3–4 and step 1, `γₙ = ∑ₖ 2^k n! [Xⁿ] D^k / k!`.
6. The same sum is `n! [Xⁿ] (exp D)²`. By `PowerSeries.subst_pow`,
   `(exp D)² = (exp²).subst D`; by `PowerSeries.exp_pow_eq_rescale_exp`, `exp² = rescale 2 exp`,
   whose coefficient of `Xᵏ` is `2^k/k!` (`PowerSeries.coeff_rescale`,
   `PowerSeries.coeff_exp`); and `PowerSeries.coeff_subst'` expands the substitution.

*Needs:* 3.1; Mathlib `SimpleGraph.Colorable`, `SimpleGraph.Coloring`, `SimpleGraph.Walk`,
`PowerSeries.subst_pow`, `PowerSeries.exp_pow_eq_rescale_exp`, `PowerSeries.coeff_rescale`,
`PowerSeries.coeff_exp`, `PowerSeries.coeff_subst'`.

**Checks.**
- `β(0), …, β(6) = 1, 1, 2, 7, 41, 376, 5177` and `γ₀, …, γ₆ = 1, 2, 6, 26, 162, 1442, 18306`.
  For example the coefficient of `X²` is `2β(2)/2! + β(1)² = 2 + 1 = 3 = γ₂/2!`.
- On three vertices the triangle is the only graph that is not two-colourable: `β(3) = 8 − 1`.
- The number of proper colourings by `Fin 2` of a two-colourable graph with `k` components is
  `2^k` for every graph on at most six vertices. This includes isolated vertices, which have two
  colourings each.
- Counting graphs together with a chosen proper colouring, instead of two-colourable graphs,
  gives `γₙ`, which counts each two-colourable graph with `k` components `2^k` times: at `n = 2`,
  `γ₂ = 6` against `β(2) = 2`.

### Examples

- Forests. Acyclicity satisfies both conditions of 3.1, so the forests on `Fin n` have
  exponential generating function `exp T`, with `T` the series of trees. By
  SpanningTreesAndShortestPaths §5.2 there are `nⁿ⁻²` trees on `n ≥ 1` vertices, so
  `T = X + X²/2 + 3X³/6 + 16X⁴/24 + ⋯`, and for `n = 0, …, 4` the forests number
  `1, 1, 2, 7, 38`, `n!` times the coefficients of `exp T`.

### Dependencies

Layers 1 and 2; Mathlib `SimpleGraph` (`Connected`, `ConnectedComponent`, `induce`, `Iso`,
`neighborSet`, `Colorable`, `Coloring`, `Walk`, `edgeSet_injective`, `fromEdgeSet`),
`Sym2.card_subtype_not_diag`, `PowerSeries.logOf`, `PowerSeries.coe_substAlgHom`,
`PowerSeries.HasSubst.exp_sub_one`, `PowerSeries.subst_sub`,
`PowerSeries.subst_comp_subst_apply`, `PowerSeries.subst_log_exp_sub_one`, `PowerSeries.subst_X`,
`PowerSeries.subst_pow`, `PowerSeries.exp_pow_eq_rescale_exp`, `PowerSeries.coeff_rescale`.

## Scope and ownership

Owned here:
- the exponential generating function `egf`, the block-product sum with its relabelling, the
  exponential formula with `k` blocks and in full, its derivative form, the operations on
  exponential generating functions and the recurrences from `egf h = exp (egf f)` (Layer 1);
- the count of set partitions by number of blocks, the generating functions of the Stirling
  numbers of the second kind and of the Bell numbers, permutations with restricted cycle
  lengths, and permutations weighted by their cycle lengths and number of cycles, with Stanley's
  cycle indicator of `S_n` (Layer 2);
- classes of graphs closed under components with their exponential formula, connected graphs,
  2-regular graphs and two-colourable graphs (Layer 3).

Not owned here:
- Cayley's count `nⁿ⁻²` of labelled trees is owned by SpanningTreesAndShortestPaths §5.2, through
  the Prüfer correspondence. LaplacianSpectraAndSpanningTrees recovers these numbers for the
  complete graphs in a Check of its matrix-tree theorem, and RungeKuttaOrderTheoryAndBSeries counts
  the fully labelled rooted trees. Wilf's proof of Cayley's
  formula by the exponential formula (Theorem 3.12.1) needs Lagrange inversion, which is not
  treated here; it is used above only for the forest example of Layer 3.
- Asymptotics of the coefficients are not treated here. AsymptoticExpansions owns Darboux's
  method and saddle-point expansions of integrals. AnalyticCombinatoricsSingularityAnalysis treats
  singularity analysis and Hayman's method, with the series `exp(z + z²/2)` of the involutions and
  `exp(eᶻ − 1)` of the Bell numbers among its examples; 2.3 and 2.2 prove that these series count
  the involutions and the set partitions.
- Mathlib owns the number of permutations of each cycle type (`Equiv.Perm.card_of_cycleType`) and
  the derangement numbers (`numDerangements`), used above or in Checks. It defines the Bell
  numbers by their recursion (`Nat.bell`), with their multiset refinement `Multiset.bell`.
- SymbolicMethodAndCombinatorialClasses states, on the `egf` of 1.1, the product of two exponential
  generating functions (its §1.2) and the compositional formula for set partitions (its §4.5). The
  routes of 1.3, 1.4 and 2.4 need only the coefficient comparisons written there.
- The count of permutations of an `n`-element type by their number of cycles alone is
  StirlingLahAndBellNumbers §3.1. The cycle index of a general permutation group and Pólya's theorem
  are SymmetricFunctions §4.7; 2.4 owns the generating function of the polynomials `Z_n` of the full
  symmetric groups.
- Multiplicative functions on the partition lattices (Stanley EC2, Theorem 5.1.11) and the
  exponential formula for exponential structures belong to ExponentialStructuresAndPartitionLattice.
- EquivariantLayersAndConvolutionalNetworks shows, inside the route of its 1.2, that the
  partitions of `Fin m` with `j` blocks number `S(m, j)`. 2.1 states this count as a theorem, for
  every finite set.
- Mathlib defines `Nat.stirlingSecond` and `Nat.bell` by their recursions and does not prove that
  they count set partitions.
- Not treated: unlabelled enumeration (Wilf §3.14–3.17; Flajolet–Sedgewick Chapter I); the theory of
  species; polynomials of binomial type (Wilf §3.13); multivariate exponential formulas beyond the
  number of components.

Related formal work:
- facebookresearch/atlas-lean (commit `f99a5a5dc`),
  `MathlibExt/Combinatorics/Finpartition/Card.lean`, proves `Finpartition.card_eq_bell`: a
  finite set `s` has `Nat.bell #s` partitions. It does not count by number of blocks or treat
  generating functions. Its
  `MathlibExt/Combinatorics/BellPermutationsSecondKind.lean` counts restricted growth functions by
  `Nat.stirlingSecond` in a private lemma.
- math-proof/lemma (commit `eb705e14d`) relates `Nat.stirlingSecond` to a set of tuples of
  blocks (`Lemma/Finset/StirlingSecond/eq/NcardParts.lean`), not to `Finpartition`.
- cslib-community/cslib-frontier (commit `2fa0fb67`),
  `CslibFrontier/Foundations/Data/Finset/Finpartition.lean`, proves `card_finpartition_le`: a
  finset in a linear order has at most `#s ^ #s` partitions. It gives no exact count.

## Exact supplier contracts

### From Mathlib

- `Finpartition` (`Mathlib/Order/Partition/Finpartition.lean`) with its `Fintype` instance for
  partitions of a finset in a type with decidable equality.
- `PowerSeries.exp`, `PowerSeries.coeff_exp`, `PowerSeries.constantCoeff_exp`,
  `PowerSeries.derivative_exp`, `PowerSeries.exp_pow_eq_rescale_exp`
  (`Mathlib/RingTheory/PowerSeries/Exp.lean`), over a `ℚ`-algebra.
- `PowerSeries.logOf`, `PowerSeries.subst_log_exp_sub_one`, `PowerSeries.HasSubst.exp_sub_one`
  (`Mathlib/RingTheory/PowerSeries/Log.lean`).
- `PowerSeries.subst`, `PowerSeries.HasSubst.of_constantCoeff_zero'`, `PowerSeries.coeff_subst'`,
  `PowerSeries.coe_substAlgHom`, `PowerSeries.subst_pow`, `PowerSeries.subst_sub`,
  `PowerSeries.subst_X`,
  `PowerSeries.subst_comp_subst_apply`, `PowerSeries.constantCoeff_subst_of_constantCoeff_zero`
  (`Mathlib/RingTheory/PowerSeries/Substitution.lean`); `PowerSeries.derivative_subst`
  (`Mathlib/RingTheory/PowerSeries/Derivative.lean`), each for substitution of a series with
  constant coefficient `0`.
- `PowerSeries.coeff_mul`, `PowerSeries.coeff_rescale`, `PowerSeries.coeff_succ_X_mul`,
  `PowerSeries.coeff_derivative`; `Nat.add_choose_mul_factorial_mul_factorial`
  (`(i + j choose i) i! j! = (i + j)!`).
- `Nat.stirlingSecond` with `Nat.stirlingSecond_zero`, `Nat.stirlingSecond_zero_succ`,
  `Nat.stirlingSecond_succ_zero`, `Nat.stirlingSecond_succ_succ`
  (`Mathlib/Combinatorics/Enumerative/Stirling.lean`); `Nat.bell`, `Nat.bell_succ`
  (`Mathlib/Combinatorics/Enumerative/Bell.lean`).
- `Equiv.Perm.cycleType`, `Equiv.Perm.IsCycle.cycleType`,
  `Equiv.Perm.card_of_cycleType_singleton` (for `2 ≤ n ≤ card α`, the number of permutations of
  cycle type `{n}` is `(n − 1)! (card α choose n)`), `Equiv.Perm.smul_def`,
  `MulAction.minimalPeriod_eq_card`, `Function.isPeriodicPt_iff_minimalPeriod_dvd`,
  `numDerangements`.
- `SimpleGraph.Connected`, `SimpleGraph.ConnectedComponent`, `SimpleGraph.ConnectedComponent.supp`,
  `SimpleGraph.ConnectedComponent.mem_supp_iff`, `SimpleGraph.induce`, `SimpleGraph.Iso`,
  `SimpleGraph.neighborSet`, `SimpleGraph.Colorable`, `SimpleGraph.Coloring`, `SimpleGraph.Walk`,
  `SimpleGraph.edgeSet_injective`, `SimpleGraph.fromEdgeSet`, `Sym2.card_subtype_not_diag`.
- `Finset.card_powersetCard`, `Fintype.equivFin`.

### From Tau Ceti

- `TauCeti/GroupTheory/Perm/OrbitCount/Basic.lean`: `TauCeti.orbitCount σ`, the number of orbits of
  a permutation, and `Equiv.Perm.orbitCount_eq_card_parts_partition`, which identifies it on a
  finite type with the number of parts of `Equiv.Perm.partition σ`; 2.4.

The pinned Tau Ceti has free cumulants over non-crossing partitions and
graph-homomorphism counts, which are different objects. It has the exponential generating function
of a sequence, `TauCeti.egf`, the block-product sum, `TauCeti.blockProductSum`, and the exponential
formula, `TauCeti.factorial_mul_coeff_egf_pow` for `k` blocks and `TauCeti.egf_blockProductSum`
(`TauCeti/Combinatorics/Enumerative/ExponentialFormula.lean`), and the series of the Stirling and
Bell numbers, `TauCeti.factorial_smul_egf_stirlingSecond` and `TauCeti.egf_bell`
(`TauCeti/Combinatorics/Enumerative/ExponentialFormula/SetPartitions.lean`); it has no exponential
generating functions of permutations or of labelled graphs. `Suggested.lean` does not import these
modules and defines `egf`, over a commutative ring where the library's is over a semiring, and
`blockProductSum`, which agrees with the library's, under local names.

### From TauCetiRoadmap.SpanningTreesAndShortestPaths

- §5.2, Cayley's formula: a nonempty finite type with `n` elements carries `n^(n − 2)` trees. Used
  only in the forest example of Layer 3.

## References

- Philippe Flajolet and Robert Sedgewick, *Analytic Combinatorics*, Cambridge University Press,
  2009; the authors' edition at https://ac.cs.princeton.edu/home/AC.pdf. Chapter II: §II.2,
  (2)–(3), and Theorem II.1 with the labelled constructions, pp. 100–104; §II.3.1, Figure II.3 and
  (13), pp. 107–109; Proposition II.4, p. 120; Example II.13, p. 122; Note II.22, p. 133; Example
  II.15, (57), and Note II.27, p. 138; §II.6.1, Theorem II.3.
- Richard P. Stanley, *Enumerative Combinatorics, Volume 1*, second edition, Cambridge University
  Press, 2012 (cited as EC1): Theorem 1.3.3.
- Richard P. Stanley, *Enumerative Combinatorics, Volume 2*, Cambridge University Press, 1999 (cited
  as EC2; locators are those of this first edition): Propositions 5.1.3, 5.1.7 and 5.1.15,
  Corollaries 5.1.8 and 5.1.9, Theorem 5.1.11, Proposition 7.7.4.
- Herbert S. Wilf, *generatingfunctionology*, second edition, Academic Press, 1994; the author's
  internet edition, https://www2.math.upenn.edu/~wilf/gfologyLinked2.pdf. Chapter 3: the
  Fundamental Lemma, p. 79; Theorem 3.4.1, p. 81; §3.5–§3.6, pp. 81–83; Theorem 3.8.1,
  pp. 84–85; §3.9, pp. 85–86; Theorem 3.10.1, p. 87; Theorem 3.11.1, pp. 87–89.
