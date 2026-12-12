# Roadmap: random mappings and functional graphs

**Summary.** A map `f` of a finite set `α` of `n` elements to itself draws a graph on `α`: join
each `x` to `f x`. Every component of this functional graph is a cycle of cyclic points with a
rooted tree hanging from each, and iterating `f` from a point `x` runs along a tail into a cycle,
tracing the letter ρ. This roadmap counts the `nⁿ` maps by these features and finds the
first-order behaviour of the counts. It is a consumer of three roadmaps on main:
FormalLagrangeInversion for the tree function `T = X e^T` and the count of rooted forests,
AnalyticCombinatoricsSingularityAnalysis for the square-root singularity of `T` and the transfer
theorem used for the components, and ExponentialFormulaAndLabelledStructures for the split of a map into its
components.

The headline results are these:
- For `1 ≤ k ≤ n`, the maps whose cyclic points form a given set of `k` points number
  `k! · k · nⁿ⁻ᵏ⁻¹` (1.1).
- The connected maps number `nⁿ⁻¹ Q(n)`, where `Q(n) = ∑_{k=1}^{n} n(n − 1)⋯(n − k + 1)/nᵏ` is
  Ramanujan's function (1.2; Katz). Summed over all maps, the cyclic points number `nⁿ Q(n)`
  (1.3).
- For a fixed point `x`, the maps whose orbit from `x` has more than `k` distinct points number
  `(n − 1)(n − 2)⋯(n − k) nⁿ⁻ᵏ`. The total rho length, cycle length and tail length follow
  (1.4).
- Counts of points of each in-degree (1.5), of idempotent maps (1.6), and Joyal's bijection
  between maps and trees with two marked vertices (1.7).
- The exponential generating functions, with `K = log (1/(1 − T))`: `K` for connected maps,
  `K^k/k!` for maps with `k` components, `T/(1 − T)²` for the totals of cyclic points, and
  `K/(1 − T)` for the totals of components (Layer 2).
- `Q(n) ∼ √(πn/2)`. A random map is connected with probability `∼ √(π/(2n))`. A random point has
  mean cycle length and mean tail length `∼ √(πn/8)`. The mean number of components is
  `∼ (log n)/2` (Layer 3).

Layer 1 proves the exact counts by bijections. Layer 2 turns them into identities of formal
power series over `ℚ`, with Lagrange–Bürmann from the pinned Tau Ceti. Layer 3 reads `Q(n)` off
the central exponential partial sums of the pinned Tau Ceti, and continues the tree function
analytically to a Δ-domain at `1/e` to transfer the generating function of the components.

## Conventions

- `α` is a finite type (`[Fintype α] [DecidableEq α]`) with `n = Fintype.card α` elements, and a
  map is a function `f : α → α`. The maps of a set of `n` elements number `nⁿ`, with `0⁰ = 1`.
- The cyclic points of `f` are Mathlib's `Function.periodicPts f`: the `x` with `f^[m] x = x` for
  some `m ≥ 1`. On a finite type they form the range of `f^[m]` for every `m ≥ n` (Tau Ceti
  `Function.range_iterate_of_card_le`), and `f` permutes them.
- The functional graph `functionalGraph f` is `SimpleGraph.fromRel fun x y ↦ f x = y`: `x` and
  `y` are adjacent when they differ and one is the image of the other. Fixed points carry no loop
  and a 2-cycle gives one edge. `numComponents f` is the number of its connected components.
  Mathlib's `Connected` includes nonemptiness, so no map of the empty type is connected.
- The forward orbit `Function.forwardOrbit f x` (Tau Ceti) is the set `{f^[m] x : m ≥ 0}`. Its
  number of points is the rho length `rhoLength f x`. Following Flajolet–Odlyzko, the cycle length
  `cycleLength f x` (written `μ`) is the number of its cyclic points and the tail length
  `tailLength f x` (written `λ`) the number of its other points, so `λ + μ = ρ`.
- `ramanujanQ n = ∑_{k=1}^{n} n.descFactorial k / nᵏ` in `ℚ`, with `ramanujanQ 0 = 0`; here
  `n.descFactorial k = n(n − 1)⋯(n − k + 1)`.
- A count of maps is `Nat.card` of a subtype of `α → α`. In 1.1 the division by `n` is avoided
  by multiplying through: "`n · #A = …`".
- `treeFunction ℚ` is FormalLagrangeInversion's tree function `T = ∑_{n ≥ 1} n^(n−1) Xⁿ/n!` and
  `egf a = ∑ aₙ Xⁿ/n!` is ExponentialFormulaAndLabelledStructures' exponential generating function,
  both copied verbatim in `Suggested.lean`. `log (1/(1 − T))` is written `-logOf (1 - T)`, with
  Mathlib's `PowerSeries.logOf F = (log ℚ).subst (F − 1)` and `log ℚ` the series of `log(1 + X)`.
  `exp K` is the substitution `(PowerSeries.exp ℚ).subst K`.
- `ρ = e⁻¹` throughout Layer 3, `u = 1 − z/ρ`, and the Δ-domains are those of
  AnalyticCombinatoricsSingularityAnalysis §1.1. `z^(1/2)` is the principal branch (`Complex.cpow`).
- "Proved here" means the route is written out in full below. It claims no novelty.

## Layer 1: exact counts

### 1.1 Maps with prescribed cyclic points

Define `functionalGraph`, `numComponents`, `rhoLength`, `cycleLength`, `tailLength` and
`ramanujanQ` as in the Conventions.

Prove `mul_card_periodicPts_eq`: for every finite set `C ⊆ α` of `k` points,
`n · #{f : periodicPts f = C} = k! · k · nⁿ⁻ᵏ`, and for every `k`,
`n · #{f : |periodicPts f| = k} = n.descFactorial k · k · nⁿ⁻ᵏ`.

This is the decomposition of a map into a permutation of its cyclic points and a forest of trees
rooted at them (Flajolet–Sedgewick, section II.5.2, pp. 129–130; Cameron, section 10.2).
Flajolet–Sedgewick count it through generating functions; the bijective route below is written
here.

*Needs:* FormalLagrangeInversion §7.3 (`mul_card_rootedForests_top`, with `rootedForests` of
LaplacianSpectraAndSpanningTrees §2.1); Tau Ceti `Function.range_iterate_of_card_le`.

*Route* (proved here).
1. `k = 0`: if `n ≥ 1`, `periodicPts f = range f^[n]` is nonempty, so no map has `C = ∅`, and
   both sides are `0`; if `n = 0` the left side is `0 · 1` and the right side has the factor
   `k = 0`. Assume `k ≥ 1` from now on.
2. Let `periodicPts f = C`. Then `f` maps `C` into `C` and is injective there (on a cyclic point
   `x` of period `p`, `f^[p−1]` inverts `f`), so `σ = f|_C` is a permutation of `C`. The edges
   `{x, f x}` for `x ∉ C` form a set `F` of edges of the complete graph on `α`.
3. `F` is a forest rooted at `C`. Let `h x` be the least `m` with `f^[m] x ∈ C`; it is at most
   `n`, since `range f^[n] = C`. An edge `{w, f w}` of `F` has `w ∉ C` and joins heights `h w` and
   `h w − 1`, so `F` has no edge inside `C`, and each `v ∉ C` has exactly one neighbour in `F` of
   smaller height, namely `f v`. A cycle of `F`, or a path in `F` joining two points of `C`, would
   have an interior vertex of greatest height with two neighbours of smaller height on it. So `F`
   is acyclic and no component contains two points of `C`; descending along `f`, every vertex
   reaches a point of `C`.
4. Conversely, given a permutation `σ` of `C` and a forest `F` rooted at `C`, define `f = σ` on
   `C`, and for `x ∉ C` let `f x` be the neighbour of `x` on the path in `F` from `x` to its root.
   Points of `C` are cyclic under `σ`. A point `x ∉ C` moves one step closer to `C` at each
   iterate and, once in `C`, stays in `C`, so it never returns to `x`. Hence
   `periodicPts f = C`. The two constructions are inverse.
5. So `#{f : periodicPts f = C} = k! · #rootedForests(⊤, C)`. Transporting along
   `Fintype.equivFin α`, FormalLagrangeInversion §7.3 gives
   `n · #rootedForests(⊤, C) = k · nⁿ⁻ᵏ`. Multiply by `k!`.
6. Sum over the `n.choose k` sets `C` of size `k` and use
   `n.choose k · k! = n.descFactorial k` (Mathlib `Nat.descFactorial_eq_factorial_mul_choose`).

**Checks.**
- `n = 3`, `C = {0}`: `3 · # = 1! · 1 · 3² = 9`, so `# = 3`: `f 0 = 0` with `1 ↦ 0, 2 ↦ 0`, or
  `1 ↦ 2 ↦ 0`, or `2 ↦ 1 ↦ 0`.
- `n = 3`, by `k`: `9`, `12`, `6` maps have `1`, `2`, `3` cyclic points
  (`3 · # = 3·1·9`, `6·2·3`, `6·3·1`), and `9 + 12 + 6 = 27 = 3³`.

### 1.2 Connected maps

Prove `card_connected`: `#{f : functionalGraph f connected} = nⁿ⁻¹ Q(n) = (n − 1)! ∑_{j<n} nʲ/j!`
in `ℚ`, with natural subtraction (both sides are `0` for `n = 0`).

This is Flajolet–Sedgewick (50), p. 130, `Kₙ = nⁿ⁻¹ Q(n)`, there derived by Lagrange inversion.
The route below is bijective, from 1.1.

*Needs:* §1.1; FormalLagrangeInversion §7.3; Mathlib `Equiv.Perm.card_of_cycleType`.

*Route* (proved here).
1. Two points `x`, `y` lie in the same component of `functionalGraph f` iff `f^[n] x` and
   `f^[n] y` lie in the same cycle of `σ = f|_{periodicPts f}`. If: each `x` is joined to
   `f^[n] x` by the path `x, f x, …`, and a cycle is a closed path. Only if: an edge `{x, f x}`
   does not change the cycle of `σ` containing `f^[n] x`, since `f^[n] (f x) = σ (f^[n] x)`.
   So the components correspond to the cycles of `σ`, and `numComponents f` is the number of
   cycles of `σ`, fixed points included.
2. Hence `f` is connected iff `n ≥ 1` and `σ` is a single cycle on `C = periodicPts f`. A set of
   `k ≥ 1` points has `(k − 1)!` cyclic permutations (Mathlib
   `Equiv.Perm.card_of_cycleType` with cycle type `{k}` for `k ≥ 2`; the identity for `k = 1`).
3. As in 1.1, `n · #{connected f, periodicPts f = C} = (k − 1)! · k · nⁿ⁻ᵏ`. Summing over `C`,
   `n · #connected = ∑_{k=1}^{n} n.descFactorial k · nⁿ⁻ᵏ = nⁿ Q(n)`.
4. With `j = n − k`, `n.descFactorial k = n!/j!` and `n!/(j! n) · nʲ = (n − 1)! nʲ/j!`, which gives
   the second form.

**Checks.**
- `n = 3`: `3² · Q(3) = 9 · 17/9 = 17` and `2! · (1 + 3 + 9/2) = 17`.
- `n = 4`: `4³ · 71/32 = 142` and `3! · (1 + 4 + 8 + 64/6) = 142`; `Q(4) = 1 + 3/4 + 3/8 + 3/32`.

### 1.3 Totals of cyclic points and of components

Prove `sum_ncard_periodicPts`: `∑_f |periodicPts f| = nⁿ Q(n)` (in `ℚ`) and
`∑_f |periodicPts f| = n · #connected`.

Prove `sum_numComponents`: `∑_f numComponents f = ∑_{k=1}^{n} (n choose k) (k − 1)! nⁿ⁻ᵏ`.

Dividing by `nⁿ` gives the mean number of cyclic points `Q(n)` (Flajolet–Sedgewick (36),
p. 462) and of components (Flajolet–Odlyzko, Theorem 2 (i), whose generating function (25) is
Layer 2 here).

*Needs:* §1.1, §1.2.

*Route* (proved here).
1. `∑_f |periodicPts f| = ∑_x #{f : x ∈ periodicPts f}`. The maps in which `x` is cyclic with
   cycle of length `k` are chosen by distinct `x₁, …, x_{k−1} ≠ x` (`(n − 1).descFactorial (k − 1)`
   ways), `f x = x₁, …, f x_{k−1} = x`, and `f` free on the other `n − k` points. Summing over `k`
   and `x`, `∑_f |periodicPts f| = ∑_{k=1}^{n} n.descFactorial k · nⁿ⁻ᵏ`, which is `nⁿ Q(n)` and,
   by step 3 of 1.2, `n · #connected`.
2. By step 1 of 1.2, `numComponents f` is the number of cycles of `f` on its cyclic points. A set
   `D` of `k ≥ 1` points with a cyclic order is a cycle of `f` iff `f` acts on `D` by that cyclic
   permutation; the other `n − k` points are mapped freely. So
   `∑_f numComponents f = ∑_D (k − 1)! nⁿ⁻ᵏ`, summed over the nonempty `D`.

**Checks.**
- `n = 3`: `∑_f |periodicPts f| = 27 · 17/9 = 51 = 3 · 17`; `∑_f numComponents f = 3 · 1 · 9 +
  3 · 1 · 3 + 1 · 2 · 1 = 38`. Directly: `17` maps are connected (1.2), only the identity has
  three components, so `27 − 18 = 9` have two, and `17 + 2 · 9 + 3 · 1 = 38`.

### 1.4 Rho length, cycle length and tail length

Prove `card_lt_rhoLength`: for `x : α` and every `k`, `#{f : k < rhoLength f x} =
(n − 1).descFactorial k · nⁿ⁻ᵏ`.

Prove `sum_rhoLength`: for `x : α`, `∑_f rhoLength f x = nⁿ Q(n)` (in `ℚ`),
`2 ∑_f cycleLength f x = ∑_f rhoLength f x + nⁿ`, and
`2 ∑_f tailLength f x + nⁿ = ∑_f rhoLength f x`.

The rho length, cycle length and tail length are defined by Flajolet–Odlyzko (section 2, p. 3), who
give their means `∼ √(πn/2)`, `√(πn/8)`, `√(πn/8)` (Theorem 3, p. 10; Flajolet–Sedgewick,
Figure VII.7, p. 463) by generating functions. The exact laws below are proved here by counting,
as in the birthday problem.

*Needs:* Tau Ceti `Function.forwardOrbit`, `Function.mem_forwardOrbit_iff_exists_lt_ncard`.

*Route* (proved here).
1. Write `xᵢ = f^[i] x`. By Tau Ceti `Function.mem_forwardOrbit_iff_exists_lt_ncard`,
   `ρ = rhoLength f x` is the least `i` with `xᵢ ∈ {x₀, …, x_{i−1}}`, and `x₀, …, x_{ρ−1}` are
   distinct. So `k < ρ` iff `x₀, …, x_k` are distinct (for `k ≥ 0`). Such maps are chosen by the
   values `f x₀, …, f x_{k−1}`, distinct and different from `x` (`(n − 1).descFactorial k` ways),
   and `f` free on the other `n − k` points. For `k ≥ n` both sides are `0`.
2. `∑_f ρ = ∑_{k ≥ 0} #{k < ρ} = ∑_{k=0}^{n−1} (n − 1).descFactorial k · nⁿ⁻ᵏ`, and
   `n · (n − 1).descFactorial k = n.descFactorial (k + 1)` turns this into
   `∑_{k=1}^{n} n.descFactorial k · nⁿ⁻ᵏ = nⁿ Q(n)`.
3. Fix `m ≥ 1` and distinct `x₀ = x, x₁, …, x_{m−1}`. The maps with `f xᵢ = x_{i+1}` for `i < m − 1`
   and `f x_{m−1} = x_j` have `ρ = m`, and their number, `nⁿ⁻ᵐ`, does not depend on `j < m`.
   For them the cyclic points of the orbit are `x_j, …, x_{m−1}`, so `μ = m − j` and `λ = j`.
   Summing over `j`, `∑ μ = (m + 1)/2 · #` and `∑ λ = (m − 1)/2 · #` over the maps with `ρ = m`.
   Summing over `m` gives `2 ∑ μ = ∑ (ρ + 1)` and `2 ∑ λ = ∑ (ρ − 1)`.

**Checks.**
- `n = 3`: `#{k < ρ}` is `27`, `18`, `6`, `0` for `k = 0, 1, 2, 3`, so `∑ ρ = 51 = 27 · 17/9`;
  `∑ μ = 39` and `∑ λ = 12`, and `2 · 39 = 51 + 27`, `2 · 12 + 27 = 51`.

### 1.5 In-degrees and terminal points

Prove `sum_card_inDegree_eq`: for every `r`, `∑_f #{y : #{x : f x = y} = r} =
n (n choose r) (n − 1)ⁿ⁻ʳ`. The case `r = 0` counts the terminal points (points with no
preimage).

Prove `tendsto_sum_card_inDegree_eq`: on `Fin n`, the left side divided by `nⁿ⁺¹` tends to
`e⁻¹/r!`.

This is Flajolet–Odlyzko, Theorem 4 (i), p. 11: the mean number of `r`-nodes is `∼ n e⁻¹/r!`;
the terminal points (`r = 0`) have mean `∼ n/e` (Flajolet–Sedgewick, Figure VII.7).

*Needs:* Mathlib `Real.tendsto_one_add_div_pow_exp`.

*Route* (proved here).
1. Exchange the sums: `∑_f #{y : …} = ∑_y #{f : #f⁻¹(y) = r}`. A map with `#f⁻¹(y) = r` is chosen
   by the preimage set (`n choose r` ways) and a map of the other `n − r` points into `α ∖ {y}`.
2. `n (n choose r) (n − 1)ⁿ⁻ʳ / nⁿ⁺¹ = ((n choose r)/nʳ) · (1 − 1/n)ⁿ · (1 − 1/n)⁻ʳ`. The first
   factor is `n.descFactorial r/(r! nʳ) → 1/r!`, the second tends to `e⁻¹` (Mathlib
   `Real.tendsto_one_add_div_pow_exp` at `−1`), the third to `1`.

**Checks.**
- `n = 3`: `24`, `36`, `18`, `3` for `r = 0, 1, 2, 3`, summing to `81 = 3 · 3³` (each of the `27`
  maps has `3` points).

### 1.6 Idempotent maps

Prove `card_idempotent`: `#{f : f ∘ f = f} = ∑_{k=0}^{n} (n choose k) kⁿ⁻ᵏ`.

Flajolet–Sedgewick, p. 131 (idempotent maps, EGF `e^{z eᶻ}`).

*Needs:* nothing beyond Mathlib.

*Route* (proved here). `f ∘ f = f` iff `f` is the identity on its range `S`. Choose `S` of size
`k` and any map of `α ∖ S` into `S`: `(n choose k) kⁿ⁻ᵏ` maps for each `k`, with `0⁰ = 1` giving
the empty map at `n = 0`.

**Checks.**
- `n = 0, …, 4`: `1`, `1`, `3`, `10`, `41` (for `n = 3`: `0 + 3 · 1 + 3 · 2 + 1 = 10`).

### 1.7 Joyal's bijection

Prove `exists_equiv_isTree_prod`: for `α` nonempty there is an equivalence `e` from the maps to
the triples `(T, a, b)` of a tree `T` on `α` and two vertices such that, for every `f`, the cyclic
points of `f` are the vertices of the path from `a` to `b` in `T`, and every non-cyclic `x` is
adjacent to `f x` in `T`.

This is Joyal's proof of Cayley's formula (Cameron, section 10.2: vertebrates `n² T(n)` against
endofunctions `nⁿ`, the periodic points forming the spine).

*Needs:* §1.1; Mathlib `SimpleGraph.IsTree.existsUnique_path`, `Fintype.equivFin`.

*Route* (proved here). Order `α` by `Fintype.equivFin`. Let `C = periodicPts f`, listed as
`c₁ < ⋯ < c_k`, and `vᵢ = f cᵢ`; `(v₁, …, v_k)` lists `C` in another order, since `f` permutes `C`.
Let `T` have the edges `{vᵢ, vᵢ₊₁}` (`i < k`) and `{x, f x}` (`x ∉ C`), and put `a = v₁`,
`b = v_k`. By 1.1 the second set of edges is a forest rooted at `C`, and the spine `v₁ ⋯ v_k`
joins its trees, so `T` is a tree with `n − 1` edges whose path from `a` to `b` is the spine.
Inverse: from `(T, a, b)` take the path `a = v₁, …, v_k = b`, its vertex set `C` listed as
`c₁ < ⋯ < c_k`, and put `f cᵢ = vᵢ` and, for `x ∉ C`, `f x =` the neighbour of `x` towards the
path. By step 4 of 1.1, `periodicPts f = C`, and the two constructions are inverse.

**Checks.**
- Counting: `#trees · n² = nⁿ⁻² · n² = nⁿ` for `n ≥ 1`, which is SpanningTreesAndShortestPaths
  §5.2; at `n = 4`, `16 · 16 = 256`.
- `n = 2`, with the route's construction: there is one tree, the edge `{0, 1}`. The map `id`
  has `C = {0, 1}` and `v = (0, 1)`, so `(a, b) = (0, 1)`; `swap` has `v = (1, 0)`, giving
  `(1, 0)`; `const 0` has `C = {0}`, giving `(0, 0)`; `const 1` gives `(1, 1)`. The four pairs
  are distinct. For `n ≤ 5` the construction gives trees, the spine property and `nⁿ` distinct
  images.

### Examples

- The identity has `n` cyclic points, `n` components, and `ρ = μ = 1` at every point; a constant
  map has one cyclic point, one component, and `ρ = 2`, `λ = μ = 1` off its value.

### Dependencies

FormalLagrangeInversion §7.3; SpanningTreesAndShortestPaths §5.2 (Check only). Tau Ceti
`Function.forwardOrbit`, `Function.mem_forwardOrbit_iff_exists_lt_ncard`,
`Function.range_iterate_of_card_le`. Mathlib `Function.periodicPts`, `SimpleGraph.fromRel`,
`SimpleGraph.ConnectedComponent`, `Equiv.Perm.card_of_cycleType`,
`Nat.descFactorial_eq_factorial_mul_choose`, `Real.tendsto_one_add_div_pow_exp`,
`SimpleGraph.IsTree.existsUnique_path`.

## Layer 2: exponential generating functions

### 2.1 Connected maps and components

Prove `egf_connected_and_components`. With `T = treeFunction ℚ` and `K = -logOf (1 - T)`:
- `egf (#connected maps of Fin n) = K`;
- `k! · egf (#{f : Fin n → Fin n, numComponents f = k}) = K^k` for every `k`;
- `egf (nⁿ) = exp K`.

This is the specification "maps = SET(CYC(rooted trees))" of Flajolet–Sedgewick (48)–(50),
p. 130, and Flajolet–Odlyzko (2).

*Needs:* §1.2; FormalLagrangeInversion §7.2; ExponentialFormulaAndLabelledStructures §1.1; Tau
Ceti `PowerSeries.natCast_mul_coeff_subst_eq_coeff_derivative_mul_pow_of_eq_X_mul_subst`.

*Route* (proved here).
1. `K = G.subst T` with `G = -logOf (1 - X) = ∑_{k ≥ 1} Xᵏ/k` (Mathlib
   `PowerSeries.subst_comp_subst_apply`; `G` has `G' = ∑ Xʲ`). FormalLagrangeInversion §7.2
   gives `T = X · (exp ℚ).subst T`. The Tau Ceti Lagrange–Bürmann theorem with `Φ = exp ℚ` gives,
   for `n ≥ 1`, `n [Xⁿ] K = [Xⁿ⁻¹] G' e^{nX} = ∑_{j<n} nʲ/j!`. So
   `n! [Xⁿ] K = (n − 1)! ∑_{j<n} nʲ/j!`, which is the count of 1.2. Both sides are `0` at `n = 0`.
2. By step 1 of 1.2 each component of `functionalGraph f` is closed under `f`. So a map of `Fin n`
   with `k` components is the same as a partition of `Fin n` into `k` blocks with a connected map
   on each block. Connectedness transports along bijections, so a block of size `m` carries
   `conn(m)` connected maps. The number of such maps is therefore the sum over partitions with `k`
   blocks of `∏_B conn(#B)`, and `conn(0) = 0`. ExponentialFormulaAndLabelledStructures §1.1
   (`exponential_formula`, `k`-block form) with `c = conn` and the first item gives the second.
3. Every map has some number `k ≤ n` of components. Sum the second item over `k`, using
   `PowerSeries.coeff_exp` and Mathlib's `coeff_subst'` for power series.

**Checks.**
- `[Xⁿ] K = 0, 1, 3/2, 17/6, 71/12, 523/40` for `n ≤ 5`; times `n!`, these are `0, 1, 3, 17, 142,
  1569`, the counts of 1.2.
- `k = 2`, `n = 3`: `K² = X² + 3X³ + ⋯`, so `#{2 components} = 3!/2! · 3 = 9`.
- `exp K = 1/(1 − T)`: `(1 + X + 2X² + 9/2 X³)(1 − X − X² − 3/2 X³) = 1 + O(X⁴)`, the series of
  `nⁿ/n!` being `1, 1, 2, 9/2`.

### 2.2 Totals of cyclic points and components

Prove `egf_sum_periodicPts_and_components`:
`egf (∑_f |periodicPts f|) · (1 − T)² = T` and `egf (∑_f numComponents f) · (1 − T) = K`, over
the maps of `Fin n`.

Flajolet–Sedgewick (36), p. 462 (`T/(1 − T)²`); Flajolet–Odlyzko (25), p. 9 (`Ξ₁ = K/(1 − t)` and
`Ξ₂ = t/(1 − t)²`).

*Needs:* §1.3, §2.1; FormalLagrangeInversion §7.2; Tau Ceti
`PowerSeries.mk_coeff_mul_pow_mul_one_sub_eq_subst_of_eq_X_mul_subst`.

*Route* (proved here).
1. By 1.3, `∑_f |periodicPts f| = n · #connected`, so its EGF is `X · K'`. By the chain rule
   (`PowerSeries.derivative_subst`), `K' (1 − T) = T'`. Differentiating `T = X e^T` gives
   `X T' = T + T · X T'`, so `X T' (1 − T) = T`. Hence `X K' (1 − T)² = X T' (1 − T) = T`.
2. The Tau Ceti second form of Lagrange–Bürmann with `Φ = exp ℚ` and `G = 1` reads
   `egf (nⁿ) · (1 − X · (exp ℚ).subst T) = 1`, that is `egf (nⁿ) · (1 − T) = 1`, so by 2.1
   `exp K · (1 − T) = 1`.
3. `∑_f numComponents f = ∑_k k · #{numComponents = k}`, whose EGF by 2.1 is
   `∑_{k ≥ 1} K^k/(k − 1)! = K · exp K` (coefficientwise a finite sum). Multiply by `1 − T` and use
   step 2.

**Checks.**
- The EGF of `∑ |periodicPts|` starts `0, 1, 3, 17/2, 71/3`, and `(1 − T)² = 1 − 2X − X² − X³ +
  ⋯`: the product starts `0, 1, 1, 3/2`, the coefficients of `T`.
- The EGF of `∑ numComponents` starts `0, 1, 5/2, 19/3`; times `1 − X − X² − ⋯` it starts
  `0, 1, 3/2, 17/6`, the coefficients of `K`.

### Examples

- `n = 2`: of the four maps, three are connected (`swap`, the two constants) and `id` has two
  components; `2! [X²] K = 3`, and `2! · #/2! = [X²] K² = 1` gives `# = 1` map with two
  components.

### Dependencies

FormalLagrangeInversion §7.2; ExponentialFormulaAndLabelledStructures §1.1. Tau Ceti
`PowerSeries.natCast_mul_coeff_subst_eq_coeff_derivative_mul_pow_of_eq_X_mul_subst`,
`PowerSeries.mk_coeff_mul_pow_mul_one_sub_eq_subst_of_eq_X_mul_subst`. Mathlib
`PowerSeries.logOf`, `PowerSeries.exp`, `PowerSeries.coeff_exp`, `PowerSeries.subst`,
`PowerSeries.subst_comp_subst_apply`, `PowerSeries.derivative_subst`, and `coeff_subst'` in
`PowerSeries`.

## Layer 3: asymptotics

### 3.1 The tree function near `1/e`

Prove `exists_deltaDomain_treeFunction`: there are `0 < φ₀ < π/2`, `R₀ > 1` and a function `y`,
differentiable on `deltaDomainAt ρ φ₀ R₀`, with `Re (1 − y z) > 0` there,
`y z − (1 − √2 u^(1/2)) = O(|u|)` as `z → ρ` in the domain, and, for `|z| < ρ`,
`∑ [zⁿ]T zⁿ = y z`, `∑ (∑_f |periodicPts f|)/n! zⁿ = y/(1 − y)²` and
`∑ (∑_f numComponents f)/n! zⁿ = −log (1 − y)/(1 − y)`.

The expansion is Flajolet–Odlyzko, Proposition 1 (11), p. 6, and Flajolet–Sedgewick,
Example VII.3, p. 449 (`T ∼ 1 − √2 √(1 − ez)`). It is the case `φ = exp` of
AnalyticCombinatoricsSingularityAnalysis §5.2. The positivity of `Re (1 − y)`, which makes the
logarithm and the quotients holomorphic on the domain, is proved here.

*Needs:* §2.2; FormalLagrangeInversion §7.2; AnalyticCombinatoricsSingularityAnalysis §1.1, §5.2.

*Route* (proved here).
1. Take `c n = 1/n!`, `Rφ = 2`, `τ = 1`. Then `treeKernel c = exp` (Mathlib
   `NormedSpace.exp_eq_tsum_div`, `Complex.exp_eq_exp_ℂ`), the characteristic equation
   `φ(τ) = τ φ'(τ)` holds at `τ = 1`, `c` is aperiodic (`c 0, c 1 ≠ 0`), `τ/φ(τ) = ρ`, and
   `(2φ(τ)/φ''(τ))^(1/2) = 2^(1/2) = √2` (`Complex.ofReal_cpow`).
   AnalyticCombinatoricsSingularityAnalysis §5.2 (`treeFunction_exists`,
   `treeFunction_singularExpansion`) gives `a`, `φ₀`, `R₀` and `y` with the expansion,
   `y = ∑ aₙ zⁿ` on `|z| < ρ`, and uniqueness of `a`.
2. `aₙ = [Xⁿ] T`. Let `t(z) = ∑ [Xⁿ]T zⁿ`. Since `0 ≤ [Xⁿ]T = nⁿ⁻¹/n! ≤ eⁿ`, the series
   converges absolutely for `|z| < ρ`, and `∑_k t(|z|)ᵏ/k! < ∞`. So there evaluation commutes
   with products (Mathlib
   `tsum_mul_tsum_eq_tsum_sum_antidiagonal_of_summable_norm`). It also commutes with
   `(exp ℚ).subst T`, whose coefficients are the finite sums `∑_{k ≤ n} [Xⁿ]Tᵏ/k!`
   (`coeff_subst'` in `PowerSeries`), by interchanging the absolutely summable double sum. So
   FormalLagrangeInversion §7.2 gives `t(z) = z e^{t(z)}` for `|z| < ρ`, and the uniqueness
   clause of AnalyticCombinatoricsSingularityAnalysis §5.2 gives `[Xⁿ]T = aₙ`.
3. `∑ aₙ ρⁿ = 1`: on `0 ≤ r < ρ`, `y(r) = ∑ aₙ rⁿ` increases, and by the expansion `y(r) → 1` as
   `r → ρ⁻`. By monotone convergence the sum at `ρ` is `1`. So the series converges absolutely
   on the closed disc `|z| ≤ ρ`, where its sum is continuous and agrees with `y` off `ρ`, since
   `deltaDomainAt ρ φ₀ R₀` contains the closed disc without `ρ`.
4. On the closed disc without `ρ`, `|y z| < 1`. Indeed `|y z| ≤ ∑ aₙ |z|ⁿ ≤ 1`, and equality in the
   triangle inequality would need `a₁ z` and `a₂ z²` (both coefficients `> 0`) to have the same
   argument, so `z > 0`, and then `z = ρ`. So `Re (1 − y) > 0` there.
5. Near `ρ`, write `1 − y = √2 u^(1/2) + O(|u|)`. On the Δ-domain `|arg u| < π − φ₀`, so
   `Re u^(1/2) ≥ sin(φ₀/2) |u|^(1/2)`, and `Re (1 − y) > 0` for `|u| < δ` with `δ` small.
6. The set `K = {|z| ≤ ρ, |z − ρ| ≥ ρδ/2}` is compact and lies in the open Δ-domain, and
   `Re (1 − y)` is positive and continuous on it, so positive on an `ε`-neighbourhood of `K`
   inside the domain. Replace `R₀` by `R₁ = min(R₀, 1 + δ/2, 1 + ε/(2ρ))` and keep `φ₀`. A point of
   the smaller Δ-domain with `|u| ≥ δ` either lies in `K` or has `ρ ≤ |z| < R₁ρ`; then its radial
   projection to the circle `|z| = ρ` is within `(R₁ − 1)ρ < ε` of it and at distance at least
   `ρδ − ρδ/2` from `ρ`, so lies in `K`. Hence `Re (1 − y) > 0` on the smaller domain. The
   expansion and differentiability restrict to it.
7. For `|z| < ρ`, `Σ aₙ |z|ⁿ < 1`, so the power series of 2.2 evaluated at `z` converge absolutely.
   Their coefficients are bounded by `n · nⁿ/n! ≤ n eⁿ`. Evaluating the identities of 2.2 as in
   step 2, with `−log(1 − w) = ∑ wᵏ/k` for `|w| < 1`
   (Mathlib `Complex.hasSum_taylorSeries_neg_log`),
   gives the last two `HasSum`s, after dividing by `(1 − y)²`, `1 − y ≠ 0`.

**Checks.**
- `ρ = τ/φ(τ) = 1/e`, `φ''(1) = e`, `√(2e/e) = √2`.
- `[Xⁿ] T = 1, 1, 3/2, 8/3` for `n = 1, …, 4`, and `X e^T = X (1 + X + 3/2 X² + 8/3 X³ + ⋯)`
  to that order: `e^T = 1 + T + T²/2 + T³/6 + ⋯` with `T² = X² + 2X³ + ⋯`, `T³ = X³ + ⋯`.
- `aₙ ρⁿ = nⁿ⁻¹ e⁻ⁿ/n! ∼ n^(−3/2)/√(2π)`, so the series converges at `ρ` (to `1`, by step 3).

### 3.2 Ramanujan's function and the square-root laws

Prove `ramanujanQ_isEquivalent`:
- `Q(n) ∼ √(πn/2)`;
- `#connected/nⁿ ∼ √(π/(2n))`;
- `(∑_f ∑_x cycleLength f x)/nⁿ⁺¹ ∼ √(πn/8)` and the same for `tailLength`.

Flajolet–Sedgewick (36), p. 462 (`μₙ = n!/nⁿ [zⁿ] T/(1 − T)² ∼ √(πn/2)`) and Example VII.3,
p. 449 (`Kₙ = nⁿ √(π/(2n))(1 + O(n^(−1/2)))`); Flajolet–Odlyzko, Theorem 3, p. 10.

*Needs:* §1.2, §1.4; Tau Ceti `TauCeti.tendsto_exp_neg_mul_sum_range_atTop`; Mathlib
`Stirling.factorial_isEquivalent_stirling`, `Nat.factorial_mul_descFactorial`.

*Route* (proved here). Flajolet–Sedgewick obtain the first item by transfer from `T/(1 − T)²`;
the pinned Tau Ceti already has the analytic input in the form of the central exponential
partial sums, so no transfer is needed.
1. `Q(n) = (n!/nⁿ) ∑_{k<n} nᵏ/k!` for every `n`: put `j = n − k` in the definition and use
   `n.descFactorial (n − j) · j! = n!` (Mathlib `Nat.factorial_mul_descFactorial`); both sides
   are `0` at `n = 0`.
2. Tau Ceti `TauCeti.tendsto_exp_neg_mul_sum_range_atTop`
   (`TauCeti/Analysis/SpecialFunctions/IncompleteGamma/Diagonal/Ramanujan.lean`) gives
   `e⁻ⁿ ∑_{k<n} nᵏ/k! → 1/2`, so `Q(n) ∼ n! eⁿ/(2nⁿ)`, and Stirling's formula
   `n! ∼ √(2πn) (n/e)ⁿ` gives `Q(n) ∼ √(2πn)/2 = √(πn/2)`.
3. By 1.2, `#connected/nⁿ = Q(n)/n ∼ √(π/(2n))` for `n ≥ 1`.
4. By 1.4, applied at every `x`, `∑_f ∑_x μ = n · nⁿ (Q(n) + 1)/2` and
   `∑_f ∑_x λ = n · nⁿ (Q(n) − 1)/2`. Divided by `nⁿ⁺¹`: `(Q(n) ± 1)/2 ∼ √(πn/8)`, since
   `Q(n) → ∞`.

**Checks.**
- The constant: `n!eⁿ/nⁿ ∼ √(2πn)`, and `½ √(2πn) = √(πn/2)`.
- `Q(4) = 71/32 = 2.22` against `√(2π) = 2.51`; at `n = 10⁵` the ratio `Q(n)/√(πn/2)` is
  `0.99916`, and `Q(n) − √(πn/2) → −1/3` (the next term, not stated here).
- Step 1 at `n = 3`: `(3!/27)(1 + 3 + 9/2) = 17/9 = Q(3)`.

### 3.3 The number of components

Prove `sum_numComponents_isEquivalent`: `(∑_f numComponents f)/nⁿ ∼ (log n)/2`.

Flajolet–Odlyzko, Theorem 2 (i), p. 8, with (25)–(27); Flajolet–Sedgewick, Example VII.3,
p. 449 (`½ log n + log √(2e^γ) + O(n^(−1/2))`).

*Needs:* §3.1; AnalyticCombinatoricsSingularityAnalysis §2.2, §3.3; Mathlib
`Stirling.factorial_isEquivalent_stirling`, `Complex.Gamma_one_half_eq`.

*Route* (proved here, after Flajolet–Odlyzko).
1. Let `g = −log(1 − y)/(1 − y)`, holomorphic on the Δ-domain of 3.1 (principal logarithm,
   `Re (1 − y) > 0`). By 3.1, `1 − y = √2 u^(1/2)(1 + ε)` with `ε = O(|u|^(1/2))`. The arguments of
   the three factors add inside `(−π, π)`, so
   `−log (1 − y) = ½ log (1/u) − ½ log 2 + O(|u|^(1/2))` and
   `g = (1/(2√2)) u^(−1/2) log (1/u) + O(|u|^(−1/2))`.
2. `standardFn (1/2) 1 (z/ρ) = u^(−1/2) · log (1/u)/(z/ρ)`, and `z/ρ = 1 + O(|u|)`, so
   `g − (1/(2√2)) standardFn (1/2) 1 (z/ρ) = O(|u|^(−1/2))`.
3. AnalyticCombinatoricsSingularityAnalysis §3.3 (`coeff_sub_isBigO_of_singularExpansions`, one
   singularity `ζ = ρ`, `A = 1/2`, `B = 0`) with the `HasSum` of 3.1 gives
   `(∑_f numComponents f)/n! = eⁿ (1/(2√2)) standardCoeff (1/2) 1 n + O(eⁿ n^(−1/2))`.
4. §2.2 (`standardCoeff_expansion` with `N = 1`) gives
   `standardCoeff (1/2) 1 n = n^(−1/2) log n/Γ(1/2) + O(n^(−1/2))`, and `Γ(1/2) = √π`.
5. So `(∑_f numComponents f)/n! ∼ eⁿ n^(−1/2) log n/(2√(2π))`; multiply by
   `n!/nⁿ ∼ √(2πn) e⁻ⁿ`.

**Checks.**
- The constant: `√(2πn) · n^(−1/2)/(2√(2π)) = 1/2`.
- By 1.3 the mean is `∑_{k=1}^{n} n.descFactorial k/(k nᵏ)`. At `n = 6` it is
  `78960/46656 = 1.692`. Numerically its difference from `½ log n` is `0.676`, `0.648`, `0.6365`
  at `n = 10², 10³, 10⁵`, approaching `log √(2e^γ) = 0.635` (the next term, not stated here).

### Examples

- Pollard's rho method for factoring iterates a map modulo an integer; the heuristic that it
  behaves like a random map gives the `√n` scale of 3.2 (Flajolet–Odlyzko, section 1, Assertion 5).

### Dependencies

AnalyticCombinatoricsSingularityAnalysis §1.1, §2.2, §3.3, §5.2; FormalLagrangeInversion
§7.2. Tau Ceti `TauCeti.tendsto_exp_neg_mul_sum_range_atTop`. Mathlib
`Nat.factorial_mul_descFactorial`, `Stirling.factorial_isEquivalent_stirling`,
`NormedSpace.exp_eq_tsum_div`,
`Complex.exp_eq_exp_ℂ`, `Complex.ofReal_cpow`, `Complex.hasSum_taylorSeries_neg_log`,
`tsum_mul_tsum_eq_tsum_sum_antidiagonal_of_summable_norm`, `Complex.Gamma_one_half_eq`,
`Asymptotics.IsEquivalent.mul`, `Asymptotics.IsEquivalent.div`.

## Scope and ownership

Owned here:
- `functionalGraph`, `numComponents`, `rhoLength`, `cycleLength`, `tailLength`, `ramanujanQ`;
- the exact counts of Layer 1, the generating functions of Layer 2 and the asymptotics of Layer 3.

Not owned here:
- The tree function and the count of rooted forests are FormalLagrangeInversion §7.2, §7.3, and
  Lagrange inversion belongs to that roadmap. The analytic tree function and the transfer theorems
  are AnalyticCombinatoricsSingularityAnalysis §3.3, §5.2; that roadmap names random
  mappings as a consumer, and 3.1 is its instance `φ = exp`. The exponential formula is
  ExponentialFormulaAndLabelledStructures §1.1. Cayley's formula is SpanningTreesAndShortestPaths
  §5.2, and 1.7 only re-proves it as a Check.
- Birthday-type occupancy problems, where values rather than orbits collide, are
  PoissonApproximation and BallsIntoBinsAndTwoChoices. Preperiodic points in arithmetic dynamics
  are ArithmeticDynamics.
- Not treated: the next term `Q(n) = √(πn/2) − 1/3 + O(n^(−1/2))`; the constant
  `½ log 2 + γ/2` of 3.3;
  the Rayleigh limit law of `ρ/√n` (from 1.4 and a birthday-type limit; see PaperLib below);
  the Gaussian limit of the number of components; extremal statistics (largest cycle, tree or
  component; Flajolet–Odlyzko, section 4); the image size of iterates; random mappings with
  constraints.
  The labelled constructions SET and CYC of SymbolicMethodAndCombinatorialClasses §4.3–§4.4 would
  give 2.1 by the symbolic method; the route above uses the exponential formula instead.
- The next term of `Q(n)` is within reach of the pinned Tau Ceti: by step 1 of 3.2 and
  `TauCeti.sum_range_add_ramanujanTheta`, `Q(n) + θ(n) = n! eⁿ/(2nⁿ)` for Ramanujan's `θ(n)`,
  and `θ(n) → 1/3` (`TauCeti.tendsto_ramanujanTheta_atTop`); what remains is Stirling's formula
  with its error term.

Related formal work:
- google-deepmind/formal-papers (PaperLib, commit `91adefe64`, Apache-2.0),
  `PaperLib/Probability/Combinatorics/RandomMapping.lean`, proves the mean and concentration of
  the size of the image of `f ∘ f` for a random map, with limit density `1 − e^(−1 + e⁻¹)`; this is
  a different statistic. Its `PaperLib/Probability/Combinatorics/Birthday/Approx.lean` proves
  `PaperLib.ProbabilityTheory.tendsto_descFactorial_div_pow_poisson`, the scaling limit of
  `n.descFactorial k/nᵏ`, which with 1.4 would give the Rayleigh law of the rho length (not
  treated here).
- cslib-community/cslib-frontier (commit `25d61334a`),
  `CslibFrontier/Foundations/Combinatorics/FunctionalGraph.lean` and the folder beside it, gives
  structural API for functional graphs (cycles, phases, hitting times) without counts.
- xiangyazi24/proof_in_the_book (commit `8ccc127c6`), `ProofsInTheBook/Chapter31.lean`, proves
  that one direction of a Joyal-type correspondence is injective
  (`ProofsInTheBook.Chapter31.joyalTreeToFunction_injective`,
  `ProofsInTheBook.Chapter31.joyal_doubly_rooted_card_bound`), without the spine property
  or surjectivity.
- nickgou-nuke/info-geometry-lean (commit `e2aa23c78`, Apache-2.0),
  `src/Omega/Zeta/XiPrimeRegisterIdempotentUniqueNormalForm.lean`, gives a normal form of
  idempotent maps of `Fin n` and counts maps of the complement into a fixed set; it does not
  state the total count of 1.6.
- Nothing in the pinned Mathlib or Tau Ceti counts maps by these statistics; the pinned Tau Ceti
  has the central exponential partial sums and Ramanujan's `θ(n)` used in 3.2.

## Exact supplier contracts

### From [FormalLagrangeInversion](../FormalLagrangeInversion/README.md)

- §7.2: `treeFunction A = mk fun n ↦ if n = 0 then 0 else algebraMap ℚ A (n^(n−1)/n!)`, copied
  verbatim, and `treeFunction_eq : treeFunction A = X * (exp A).subst (treeFunction A)`.
- §7.3: `mul_card_rootedForests_top (n) (R : Finset (Fin n)) : n * (rootedForests ⊤ R).card =
  R.card * n ^ (n - R.card)`, with `rootedForests` of LaplacianSpectraAndSpanningTrees §2.1: the
  edge sets that are acyclic and in which every vertex reaches exactly one vertex of `R`.

### From [AnalyticCombinatoricsSingularityAnalysis](../AnalyticCombinatoricsSingularityAnalysis/README.md)

- §1.1: `deltaDomain`, `deltaDomainAt`, copied verbatim.
- §2.2: `standardFn`, `standardCoeff`, `standardCoeff_expansion`.
- §3.3: `coeff_sub_isBigO_of_singularExpansions`, used with one dominant singularity.
- §5.2: `treeKernel`, `treeFunction_exists`, `treeFunction_singularExpansion` (for `c ≥ 0`,
  `c 0 ≠ 0`, aperiodic, summable below `Rφ`, `0 < τ < Rφ` with `φ(τ) = τ φ'(τ)`: the solution
  `y` continues to a Δ-domain at `τ/φ(τ)` with `y = τ − (2φ(τ)/φ''(τ))^(1/2) u^(1/2) + O(|u|)`).

### From [ExponentialFormulaAndLabelledStructures](../ExponentialFormulaAndLabelledStructures/README.md)

- §1.1: `egf`, copied verbatim, and `exponential_formula` (`c 0 = 0`; `k!` times the sum over
  partitions of `Fin n` with `k` blocks of `∏ c(#B)` is `n! [Xⁿ] (egf c)^k`).

### From [SpanningTreesAndShortestPaths](../SpanningTreesAndShortestPaths/README.md)

- §5.2: `card_isTree`, Cayley's formula, in a Check of 1.7.

### From Tau Ceti

- `Function.forwardOrbit`, `Function.mem_forwardOrbit_iff_exists_lt_ncard`
  (`TauCeti/Dynamics/ForwardOrbit.lean`); `Function.range_iterate_of_card_le`
  (`TauCeti/Dynamics/PeriodicPts/Finite.lean`).
- `PowerSeries.natCast_mul_coeff_subst_eq_coeff_derivative_mul_pow_of_eq_X_mul_subst`
  (`T = X Φ(T)` gives `n [Xⁿ] G(T) = [Xⁿ⁻¹] G' Φⁿ` for `n ≠ 0`) and
  `PowerSeries.mk_coeff_mul_pow_mul_one_sub_eq_subst_of_eq_X_mul_subst`
  (`(∑ [Xⁿ](G Φⁿ) Xⁿ)(1 − X Φ'(T)) = G(T)`), in
  `TauCeti/RingTheory/PowerSeries/LagrangeBurmann.lean`.
- `TauCeti.tendsto_exp_neg_mul_sum_range_atTop` (`e⁻ⁿ ∑_{k<n} nᵏ/k! → 1/2`), and
  `TauCeti.ramanujanTheta`, `TauCeti.sum_range_add_ramanujanTheta`,
  `TauCeti.tendsto_ramanujanTheta_atTop` for the next term (Scope), in
  `TauCeti/Analysis/SpecialFunctions/IncompleteGamma/Diagonal/Ramanujan.lean`.

### From Mathlib

- `Function.periodicPts`, `SimpleGraph.fromRel`, `SimpleGraph.Connected`,
  `SimpleGraph.ConnectedComponent`, `SimpleGraph.IsTree`, `SimpleGraph.IsTree.existsUnique_path`,
  `Equiv.Perm.card_of_cycleType`, `Nat.descFactorial_eq_factorial_mul_choose`,
  `Nat.factorial_mul_descFactorial`, `Fintype.equivFin`.
- `PowerSeries.exp`, `PowerSeries.coeff_exp`, `PowerSeries.log`, `PowerSeries.logOf`,
  `PowerSeries.subst`, `coeff_subst'` (namespace `PowerSeries`),
  `PowerSeries.subst_comp_subst_apply`, `PowerSeries.derivative_subst`.
- `Stirling.factorial_isEquivalent_stirling`, `Real.tendsto_one_add_div_pow_exp`,
  `NormedSpace.exp_eq_tsum_div`, `Complex.exp_eq_exp_ℂ`, `Complex.ofReal_cpow`,
  `Complex.hasSum_taylorSeries_neg_log`, `tsum_mul_tsum_eq_tsum_sum_antidiagonal_of_summable_norm`,
  `Complex.Gamma_one_half_eq`, `Asymptotics.IsEquivalent`.

## References

- Philippe Flajolet and Robert Sedgewick, *Analytic Combinatorics*, Cambridge University Press,
  2009; the authors' edition at https://algo.inria.fr/flajolet/Publications/book.pdf. Section
  II.5.2, (48)–(50) and idempotent maps, pp. 129–131; Example VII.3, p. 449; section VII.3.3,
  (35)–(36) and Figure VII.7, pp. 462–463.
- Philippe Flajolet and Andrew M. Odlyzko, "Random mapping statistics", in *Advances in
  Cryptology — EUROCRYPT '89*, LNCS 434, Springer, 1990, pp. 329–354; the authors' preprint at
  https://algo.inria.fr/flajolet/Publications/maps.ps.gz. Section 2 and Proposition 1, pp. 3–6;
  Theorem 2 with (23)–(27), pp. 8–9; Theorem 3, p. 10; Theorem 4, p. 11.
- Peter J. Cameron, "Enumerative Combinatorics 10: Cayley's Theorem", LTCC lecture notes, 2013,
  https://www.ltcc.ac.uk/media/london-taught-course-centre/documents/Notes-for-lecture-on-2-December---10.pdf.
  Section 10.2 (Joyal's proof).
