# Roadmap: the branching number of a tree and percolation on trees

**Summary.** This roadmap treats Bernoulli bond percolation on an arbitrary locally finite rooted
tree `T`, finite or infinite, with no bound on the degrees. Each edge is open with probability
`p ∈ [0, 1]`, independently; `θ_T(p)` is the probability that the open cluster of the root is
infinite, and `p_c(T)` is the supremum of the `p` with `θ_T(p) = 0`. The number that governs the
transition is the branching number `br T ∈ [0, ∞]`: the supremum of the `t` for which the sums
`∑_{x ∈ C} t^(−|x|)` over the cutsets `C` (sets of vertices met by every infinite path from the
root) stay bounded away from `0`. The headline theorems:

- **Lyons's theorem.** On an infinite locally finite tree, `θ_T(p) = 0` when `p · br T < 1`,
  `θ_T(p) > 0` when `p · br T > 1`, and `p_c(T) = 1 / br T` (with `1/∞ = 0`).
- **Max-flow min-cut to infinity.** For nonnegative capacities on the edges, the largest strength
  of a flow from the root to infinity that respects the capacities exists and equals the infimum
  over cutsets of the total capacity. Consequently `br T` is the supremum of the `t > 0` that admit
  a flow of positive strength bounded by `t^(−n)` on the edges at depth `n`.
- **Branching number and growth.** `br T` is at most the lower growth rate
  `gr T = liminf |T_n|^(1/n)`, with equality when the number of children depends only on the depth;
  the comb, a single infinite path carrying finite binary trees, has `br = 1 < √2 = gr`.

The trees are the pinned locally finite plane trees of Tau Ceti, the state space of the random
trees of BienaymeGaltonWatsonTrees. The percolation measure is a Bernoulli random set, as for the
lattice in BernoulliPercolation; on the `b`-ary tree the theorem gives the critical value `1/b`
found by BranchingProcessesAndRandomGraphs. The proof that `θ_T(p) > 0` above `1 / br T` is a
weighted second-moment estimate fed by a flow; no electrical network and no random walk is used.

## How to read the build

Layer 1 defines rays, cutsets and flows on a tree and proves the max-flow min-cut theorem.
Layer 2 defines the branching number and the lower growth rate and computes them; it uses Layer 1.
Layer 3 defines percolation and proves the two moment bounds and Lyons's theorem; it uses Layers 1
and 2. Seven results, in §§1.1, 1.2, 2.1, 2.2, 3.1 (two) and 3.2, are proved in `Suggested.lean`
and are not among its seven `sorry` targets, which are §§1.3, 2.3–2.6, 3.3 and 3.4.

## Conventions

- **Trees.** `T` is a locally finite plane tree in the Ulam–Harris coding of Tau Ceti: vertices are
  words of positive integers, the root is the empty word `[]`, the children of a vertex `x` are
  `x ++ [j]` for `1 ≤ j ≤ d(x)`, where `d` is the degree function. `|x|` is the length of `x`, `T_n`
  the set of vertices of length `n`, and `|T_n|` its size (finite for every `n`). A non-root
  vertex `x` stands for the edge from `x` to its parent, so functions on edges are functions on
  non-root vertices. Values of such functions at words that are not vertices are never read.
- **Rays and cutsets.** A ray is a sequence `r 0 = [], r 1, r 2, …` of vertices in which each term
  is a child of the previous one. A cutset is a set of non-root vertices that meets every ray. A
  finite tree has no ray, so every set of non-root vertices, the empty set included, is a cutset.
- **Flows.** A flow is a function `θ ≥ 0` on words, in `ℝ≥0`, with `θ(x) = ∑_{j ≤ d(x)} θ(x ++ [j])`
  at every non-root vertex `x` (so `θ(x) = 0` at a non-root leaf). Its strength is
  `∑_{j ≤ d([])} θ([j])`.
- **Branching number.** For `t ∈ [0, ∞]` let `I_T(t)` be the infimum, over cutsets `C`, of
  `∑_{x ∈ C} t⁻¹^|x|` in `[0, ∞]`, with `0⁻¹ = ∞` and `∞⁻¹ = 0`. Then `br T` is the supremum in
  `[0, ∞]` of the `t` with `I_T(t) > 0`. For a finite tree the empty cutset gives `I_T(t) = 0` for
  every `t`, so `br T = 0`. The value `t = ∞` never qualifies, and `t = 0` qualifies exactly when
  `T` is infinite. Lyons–Peres define `br T` for infinite trees as a supremum over `t > 0`; on
  infinite trees the two definitions agree.
- **Growth.** `gr T = liminf_n |T_n|^(1/n)` in `[0, ∞]`; it is `0` for a finite tree. `T` is
  spherically symmetric when vertices of equal length have equal numbers of children.
- **Percolation.** For `p ∈ [0, 1]`, the configuration `ω` is the Bernoulli(`p`) random subset of
  the non-root vertices (Mathlib's Bernoulli random set): a vertex is open when the edge to its
  parent is open. The open cluster of the root is the set of vertices all of whose non-root
  prefixes are open. `θ_T(p)` is the probability that this cluster is infinite, and
  `p_c(T) = sup {p ∈ [0, 1] : θ_T(p) = 0}`, which lies in `[0, 1]` since `θ_T(0) = 0`.
  These mirror the pinned lattice definitions of Tau Ceti on another carrier.
- **Products.** `p · br T` is computed in `[0, ∞]`, where `0 · ∞ = 0`.

## Layer 1: rays, cutsets and flows

### 1.1 Rays

A locally finite tree has a ray exactly when it is infinite (König's lemma). The proof is given
in `Suggested.lean` as `exists_isRay_iff`, to be moved to the library with the definitions.
Define `IsRay`.

- The `n`-th term of a ray is a vertex of length `n`.

*Needs:* Tau Ceti `TauCeti.LocallyFiniteTree.isVertex_append_singleton`,
`TauCeti.LocallyFiniteTree.IsVertex.of_append`.

Route (proved). A ray is injective, so an infinite tree is necessary. Conversely, call a vertex
rich when it has infinitely many descendants; the root is rich, and the descendants of a vertex `x`
are `x` and the descendants of its finitely many children, so a rich vertex has a rich child.
Choosing a rich child at each step gives a ray.

### 1.2 Cutsets cut off a whole level

Define `IsCutset`. Every cutset `C` cuts off a level: there is `N` such that every vertex of
length `N` has a prefix of length between `1` and `N` in `C`. In particular `C` contains a finite
cutset, its elements of length at most `N` (Lyons–Peres, proof of Theorem 3.1, p. 78, where this
is the compactness of the space of rays). The proof is given in `Suggested.lean` as
`IsCutset.exists_level`, to be moved to the library with the definitions.

*Needs:* §1.1.

Route (proved). Let `U` be the set of vertices none of whose non-root prefixes lies in `C`. It is
closed under prefixes. If `U` were infinite, the rich-child recursion of §1.1 inside `U` would
give a ray avoiding `C`. So `U` is finite, and `N` one more than the longest word of `U` works.

**Checks.**

- On the ray (one child everywhere) `{[1, 1, 1]}` is a cutset, and `N = 3`.
- On the binary tree the set of the `2^n` vertices of length `n ≥ 1` is a cutset; the set of all
  vertices of length `n` whose last letter is `1` is not (the ray `[2], [2, 2], …` avoids it).

### 1.3 Max-flow min-cut on a tree

Define `IsFlow` and `strength`, and prove `isGreatest_strength`: for every capacity function
`c ≥ 0` on non-root vertices, the strengths of the flows `θ` with `θ ≤ c` at every non-root vertex
have a largest element, and it equals `inf_C ∑_{x ∈ C} c(x)` over cutsets `C` (Lyons–Peres,
Theorem 3.1, p. 78, for countable networks; Exercise 3.3, p. 81).

- Every flow of strength `s` sends exactly `s` through each level: `∑_{x ∈ T_n} θ(x) = s` for
  `n ≥ 1`.
- A tree has a flow of positive strength only if it is infinite.

*Needs:* §1.2.

Route. Weak duality: let `C` be a cutset and `N` as in §1.2. Assign each vertex of length `N` to
its shortest prefix in `C`. The prefixes so obtained are pairwise incomparable, the flow through
one of them is the sum of the flow through the vertices of length `N` below it, and so
`s = ∑_{x ∈ T_N} θ(x) ≤ ∑_{x ∈ C} c(x)`. Attainment (own argument, simpler on trees than the
network proof of Lyons–Peres): for `N ≥ 1` let `K_N(x) = c(x)` when `|x| = N` and
`K_N(x) = min(c(x), ∑ K_N(children of x))` when `1 ≤ |x| < N`. By induction on `N − |x|`,
`K_N(x)` is the least capacity of a set of vertices below `x` of lengths in `[|x|, N]` meeting
every path from `x` down to `T_N`; at the root such sets are cutsets, so the infimum over cutsets
is at most `∑_j K_N([j])` for every `N`. `K_N` decreases in `N`; its limit `K` satisfies
`K(x) = min(c(x), ∑ K(children of x))`. Send `K([j])` into each `[j]` and split the inflow of
every vertex among its children in proportion to `K`; this is a flow below `c` with strength
`∑_j K([j]) = lim_N ∑_j K_N([j])`, at least the infimum.

**Checks.**

- Binary tree, `c ≡ 1`: the cutset `T_1` has capacity `2`, every cutset has at least two elements
  (a single non-root vertex misses a ray through the other child of the root), and the flow `1`
  on both children of the root, split arbitrarily below, has strength `2`.
- Ray, `c(x) = 2^(−|x|)`: each non-root singleton `{1ⁿ}`, `n ≥ 1`, is a cutset (`{[]}` is not:
  a cutset holds only non-root vertices), so the infimum is `0`. Every flow below `c` is constant
  on the edges, with value at most `2^(−n)` for every `n ≥ 1`, hence zero, and has strength `0`;
  its value at the root is not constrained.
- A finite tree: the empty set is a cutset, so every flow has strength `0` and, by the level
  sums, vanishes at every non-root vertex; a function equal to `1` at a non-root leaf is not a flow.

### Dependencies

§1.1 uses the pinned trees; §1.2 uses §1.1; §1.3 uses §1.2.

## Layer 2: the branching number and the growth rate

### 2.1 The branching number

Define `branchingNumber` as in the Conventions. An infinite tree has `br T ≥ 1`: at `t = 1` every
cutset contains a vertex of a ray, so `I_T(1) ≥ 1`. The proof is given in
`Suggested.lean` as `one_le_branchingNumber`, to be moved to the library with the definitions.

*Needs:* §1.1, §1.2.

**Checks.**

- The one-vertex tree, and every finite tree, have `br = 0`: the empty cutset gives `I_T(t) = 0`.
- The ray has `br = 1`: `t = 1` gives `I = 1`, and for `t > 1` the cutset `{[1, …, 1]}` of length
  `n ≥ 1` gives `t^(−n) → 0`.

### 2.2 Branching number and lower growth

Define `lowerGrowth`. For every tree, `br T ≤ gr T` (Lyons–Peres (1.1), p. 4). The proof is given
in `Suggested.lean` as `branchingNumber_le_lowerGrowth`, to be moved to the library with the
definitions.

*Needs:* §1.2, §2.1.

Route (proved; that of Lyons–Peres). For `n ≥ 1` the level `T_n` is a cutset with sum
`|T_n| t^(−n)`. If `gr T < μ < t`, then `|T_n| < μ^n` for infinitely many `n`, along these `n`
the sums are at most `(μ/t)^n → 0`, and `I_T(t) = 0`.

### 2.3 Flows and the branching number

Prove `branchingNumber_eq_sSup_flow`: `br T` is the supremum of the `t > 0` for which some flow of
positive strength satisfies `θ(x) ≤ t^(−|x|)` at every non-root vertex (Lyons–Peres, p. 81, the
definition of `br T` and (3.4)).

*Needs:* §1.3, §2.1.

Route. For `0 < t < ∞` apply §1.3 to the capacities `t^(−|x|)`: a flow of positive strength below
them exists exactly when `I_T(t) > 0`. The two sets differ only at `t = 0`, which counts in the
definition of `br T` exactly when `T` is infinite, and then both contain `1` (§2.1); for a finite
tree both are empty.

### 2.4 Spherically symmetric trees

Define `IsSphericallySymmetric` and prove `branchingNumber_eq_lowerGrowth`: if vertices of equal
length have equal numbers of children, then `br T = gr T` (Lyons–Peres, Exercise 1.2, p. 17,
stated without proof; Example 1.1, p. 4, treats one tree).

*Needs:* §1.3, §2.1, §2.2.

Route (proved here). One inequality is §2.2. Let `t < gr T`. If `t = 0`, then `gr T > 0` forces
every level to be nonempty, so `T` is infinite and `I_T(0) > 0`. If `0 < t < μ < gr T`, then
`|T_n| > μ^n` for all large `n`, so `c = inf_n |T_n| t^(−n)` is positive (every level is nonempty).
By symmetry each vertex of `T_k` has `|T_(k+1)| / |T_k|` children, so `θ(x) = c / |T_|x||` is a
flow; it is at most `t^(−|x|)` and has strength `c`. Weak duality in §1.3 bounds every cutset sum
below by `c`, so `I_T(t) ≥ c > 0` and `br T ≥ t`.

**Checks.**

- The complete `b`-ary tree has `|T_n| = b^n`, so `br = gr = b`; for `b = 0` it is the one-vertex
  tree and both are `0`.
- Two children at even depth and three at odd depth (Lyons–Peres, Example 1.1): `|T_(2k)| = 6^k`,
  `|T_(2k+1)| = 2 · 6^k`, so `br = gr = √6`.
- Negative control: the comb of §2.6 is not spherically symmetric (the vertex `[1]` has two
  children and `[2]` none), and there `br = 1 < √2 = gr`.

### 2.5 The subtrees at the root

Prove `branchingNumber_eq_iSup_child`: `br T` is the largest of the branching numbers of the
subtrees rooted at the children of the root, and `0` when the root has no child (Lyons–Peres,
Example 1.3, p. 5, for two subtrees).

*Needs:* §1.2, §2.1; Tau Ceti `TauCeti.LocallyFiniteTree.isVertex_cons`.

Route (proved here). For `0 < t < ∞` a cutset of `T` splits by first letter: for each child `[j]`
either it contains `[j]`, or the words it contains below `[j]`, with the first letter removed,
form a cutset of the subtree at `[j]`, because the rays of `T` through `[j]` are those of the
subtree with `j` put in front. Lengths grow by one, so
`I_T(t) = t⁻¹ ∑_j min(1, I_(T_j)(t))`, which is positive exactly when some `I_(T_j)(t)` is. The
value `t = 0` counts for `T` exactly when some subtree is infinite, and `t = ∞` never. So the set
defining `br T` is the union of those of the subtrees.

**Checks.**

- The root of the comb has below `[1]` a tree whose only ray is the spine (branching number `1`)
  and a single vertex below `[2]` (branching number `0`); the maximum is `1`.
- A root with a binary subtree and a ternary subtree has `br = 3`, not the average.

### 2.6 A tree whose branching number is below its growth

Define `comb`: the degree of a word `u` is `2` when `|u|` is at most twice the number of leading
`1`s of `u`, and `0` otherwise, pruned to its vertices. It is the spine `[], [1], [1, 1], …` in
which the spine vertex of length `n` has the children `1ⁿ⁺¹` and `1ⁿ2`, and below `1ⁿ2` hangs a
complete binary tree of height `n`. Prove `branchingNumber_comb`: `br = 1` and `gr = √2`
(the phenomenon of Lyons–Peres, Example 1.2, p. 4, on another tree).

*Needs:* §1.2, §2.1, §2.2; Tau Ceti `TauCeti.prune`, `TauCeti.LocallyFiniteTree.isVertex_prune`.

Route (proved here). The vertex `1ⁿ2v` has children exactly when its length is at most `2n`, so the
tree below `1ⁿ2` has lengths from `n + 1` to `2n + 1`. Hence the spine is the only ray, and for
`t > 1` the one-point cutsets `{1ᴺ}`, `N ≥ 1`, give `I(t) ≤ t^(−N) → 0`; with §2.1, `br = 1`.
Level `m` consists of `1ᵐ` and, for `⌈(m − 1)/2⌉ ≤ n ≤ m − 1`, the `2^(m − 1 − n)` vertices of
length `m` below `1ⁿ2`, so `|T_m| = 2^⌊(m + 1)/2⌋` and `|T_m|^(1/m) → √2`.

**Checks.**

- Level sizes for `m = 0, …, 8`: `1, 2, 2, 4, 4, 8, 8, 16, 16` (enumeration).
- Of the `16` vertices of length `8`, only `1⁸` has descendants of length `16`.

### Dependencies

§2.1 uses §§1.1–1.2; §2.2 uses §1.2 and §2.1; §2.3 uses §1.3 and §2.1; §2.4 uses §1.3, §2.1 and
§2.2; §2.5 uses §1.2 and §2.1; §2.6 uses §1.2, §2.1 and §2.2.

## Layer 3: Bernoulli percolation on a tree

### 3.1 Percolation and its monotonicity

Define `percolationLaw`, `rootCluster` and `percolationProb` as in the Conventions. The function
`p ↦ θ_T(p)` is nondecreasing (Lyons–Peres, p. 140, the standard coupling). It follows from the
pinned monotone coupling of Bernoulli random sets; the proof is given in
`Suggested.lean` as `percolationProb_mono`, to be moved to the library with the definitions.

- The open cluster is closed under prefixes; it is infinite exactly when it meets every level.
- For every `p`, the probability that the open cluster reaches level `n` is nonincreasing in `n`
  and tends to `θ_T(p)`. This follows from the previous bullet by continuity of the measure along
  decreasing events; the proof is given in `Suggested.lean` as
  `antitone_tendsto_reachLevel`, to be moved to the library with the definitions. The probability
  of reaching level `n` depends only on the vertices of length at most `n`: the event is decided
  by which of these vertices are open, and `ProbabilityTheory.map_preimage_setBernoulli`, applied
  to the inclusion of the words of length at most `n`, shows that two trees with the same such
  vertices give that event the same probability.

*Needs:* Tau Ceti `ProbabilityTheory.stochasticLE_setBernoulli`, `TauCeti.StochasticLE.measure_le`,
`ProbabilityTheory.map_preimage_setBernoulli`.

**Checks.**

- `θ_T(0) = 0` (the cluster is the root alone) and, for the ray, `θ_T(1) = 1`.
- On a finite tree `θ_T ≡ 0`.

### 3.2 The first-moment bound

For every `p` and every cutset `C`, `θ_T(p) ≤ ∑_{x ∈ C} p^|x|` (Lyons–Peres, Proposition 5.8,
p. 139, and (5.6), p. 140). The proof is given in `Suggested.lean` as
`ofReal_percolationProb_le_cutset`, to be moved to the library with the definitions.

*Needs:* §1.2, §3.1; Tau Ceti `ProbabilityTheory.setBernoulli_setOf_subset`.

Route (proved). An infinite cluster meets the level `N` of §1.2, and the vertex it meets there has
a prefix in `C`, which lies in the cluster. A vertex `x` is in the cluster exactly when its `|x|`
non-root prefixes are open, which has probability `p^|x|`; a countable union bound ends the proof.

**Checks.**

- Binary tree, `p = 1/2`: every cutset has `∑ 2^(−|x|) ≥ 1` (weak duality in §1.3 with the flow
  `2^(−|x|)`), so the bound is `1` and says nothing at this critical point; there `θ = 0` by the
  Galton–Watson criterion of BranchingProcessesAndRandomGraphs §5.1, not by this roadmap.
- Ray, `p < 1`, `C = {1ⁿ}` with `n ≥ 1`: the bound `pⁿ → 0` gives `θ = 0`.

### 3.3 The weighted second moment

Prove `le_percolationProb_of_flow`: let `p ∈ [0, 1]` and `t` real with `t p > 1`, and let `θ` be a
flow of strength `s` with `θ(x) ≤ t^(−|x|)` at every non-root vertex. Then
`θ_T(p) ≥ s (t p − 1) / (s (t p − 1) + 1)` (Lyons–Peres, Proposition 5.11, p. 142, and (5.11),
p. 143, applied to the cutset `T_n` with the weights of the flow).

*Needs:* §1.3, §3.1; Tau Ceti `ProbabilityTheory.setBernoulli_setOf_subset`.

Route (proved here). Fix `n ≥ 1` and put `μ(y) = θ(y)/s` on `T_n` (when `s > 0`; for `s = 0` the
bound is `0`), a probability vector by §1.3. Let `X = p^(−n) ∑_{y ∈ T_n} μ(y) 1[y in the cluster]`.
Then `E X = 1`. Two vertices `y, y'` of `T_n` whose last common ancestor has length `k` have
`2n − k` non-root prefixes together, so both are in the cluster with probability `p^(2n − k)`, and
`E X² = ∑ μ(y) μ(y') p^(−k)`. Grouping pairs by their last common ancestor `z` and writing
`μ(z) = θ(z)/s` for the mass below `z` (with `μ([]) = 1`),
`E X² ≤ ∑_{j ≤ n} p^(−j) ∑_{z ∈ T_j} μ(z)² ≤ 1 + ∑_{j ≥ 1} (t p)^(−j) / s = 1 + 1/(s (t p − 1))`.
By Cauchy–Schwarz `1 = (E X)² ≤ E X² · P(X > 0)`, and `X > 0` forces the cluster to reach `T_n`.
These events decrease in `n` and their intersection is the event that the cluster is infinite
(§3.1), so the bound passes to `θ_T(p)`.

**Checks.**

- Binary tree, `t = 2`, `θ(x) = 2^(−|x|)`, `s = 1`, `p = 7/10`: the bound is `2/7`; exactly, the
  cluster reaches `T_6` with probability `≈ 0.822` and `1/E X² ≈ 0.606` there (rounded).
- Negative control for `t p > 1`: on the binary tree with `t = 1/10`, `p = 1/2` and the flow `10`
  on both children of the root, split equally below (it satisfies `θ(x) ≤ 10^|x|`), `s = 20` and
  `s (t p − 1) = −19`, and the formula gives `19/18 > 1`.

### 3.4 Lyons's theorem

Define `criticalProb` and prove `criticalProb_eq_inv_branchingNumber`: for an infinite locally
finite tree, `θ_T(p) = 0` when `p · br T < 1`, `θ_T(p) > 0` when `p · br T > 1`, and
`p_c(T) = 1 / br T` (Lyons–Peres, Theorem 5.15, p. 145; Lyons, 1990).

*Needs:* §2.1, §2.3, §3.2, §3.3.

Route (own; Lyons–Peres derive it from Theorem 5.14, (5.6), Theorem 2.3 and the random-walk Theorem
3.5, through infinite electrical networks). If `p · br T < 1`: for `p = 0` the cutset `T_1` has
`p`-sum `0`; for `p > 0`, `t = 1/p > br T` is not admissible in the definition, so the infimum over
cutsets of `∑ p^|x|` is `0`; §3.2 gives `θ_T(p) = 0`. If `p · br T > 1`: choose `1/p < t < br T`;
§2.3 gives a larger admissible `t'` and a flow of positive strength below `t'^(−|x|) ≤ t^(−|x|)`,
and §3.3 gives `θ_T(p) > 0`. Since `br T ≥ 1` (§2.1), the set `{p : θ_T(p) = 0}` contains every
`p < 1/br T` of `[0, 1]` and lies in `[0, 1/br T]`, so its supremum is `1/br T`.

**Checks.**

- Ray: `br = 1`, `θ(p) = 0` for `p < 1`, `θ(1) = 1`, `p_c = 1`.
- Complete `b`-ary tree, `b ≥ 1`: `br = b` (§2.4) and `p_c = 1/b`, the critical value of
  BranchingProcessesAndRandomGraphs §5.1 (cluster infinite with positive probability exactly when
  `b p > 1`, for `b ≥ 2`). For `b = 2`, `p = 2/3`: `θ = 3/4`, the complement of the least fixed
  point `1/4` of `s ↦ (1/3 + 2s/3)²`.
- Comb: `p_c = 1` although `gr = √2`.
- Negative control for infiniteness: a finite tree has `br = 0`, so `1/br = ∞`, while `θ ≡ 0`
  and `p_c = 1`.
- A tree with `br = ∞` (degree `n + 1` at every vertex of length `n`, spherically symmetric with
  `|T_n| = n!`): `θ_T(p) > 0` for every `p > 0` and `p_c = 0`.

### Dependencies

§3.1 uses the pinned Bernoulli random sets; §3.2 uses §1.2 and §3.1; §3.3 uses §1.3 and §3.1;
§3.4 uses §2.1, §2.3, §3.2 and §3.3.

## Scope and ownership

Owned here: rays and cutsets of the pinned locally finite plane trees and the level-cutting
property (§§1.1–1.2), flows and max-flow min-cut to infinity on these trees (§1.3), the branching
number and the lower growth rate with the results of Layer 2, Bernoulli percolation on these
trees with `θ_T` and `p_c(T)`, the two moment bounds and Lyons's theorem (Layer 3). The
definitions `IsRay`, `IsCutset`, `IsFlow`, `strength`, `branchingNumber`, `lowerGrowth`,
`IsSphericallySymmetric`, `comb`, `percolationLaw`, `rootCluster`, `percolationProb` and
`criticalProb` are this roadmap's.

Already in the library: the trees, their generations, subtrees and pruning, and the complete
`b`-ary trees with `|T_n| = b^n` (Tau Ceti); Bernoulli random sets (Mathlib) with their cylinder
probabilities and monotone coupling (Tau Ceti); max-flow min-cut for finite networks (Tau Ceti,
not used here, since the tree argument of §1.3 is direct); bond percolation on `ℤ^d` with its
percolation probability, critical probability and monotonicity (Tau Ceti), whose definitions the
tree versions here mirror.

No roadmap consumes this one. Three roadmaps on main list its subject among what they leave out:
BienaymeGaltonWatsonTrees (Scope: "random walks on trees and percolation on trees"),
BernoulliPercolation (Scope: "site percolation, other lattices and percolation on trees") and
BranchingProcessesAndRandomGraphs (Scope: "percolation on Galton–Watson trees and on general trees
through the branching number"). The last gives the need for random trees as the reason; that holds
for Galton–Watson trees only, and the general-tree theorem here is deterministic.
BranchingProcessesAndRandomGraphs §5.1 keeps its own `b`-ary tree on words over `Fin b`; the
agreement of critical values is a Check of §3.4, not a dependency.

Not treated here: the branching number of Galton–Watson trees (`br T = m` almost surely on
survival, Lyons–Peres Corollary 5.10), which needs the random tree of BienaymeGaltonWatsonTrees
§3.1; the random walk with conductances `t^(−|x|)` and its transience below `br T` (Lyons–Peres
Theorem 3.5), which needs infinite electrical networks, outside ElectricalNetworksAndRandomWalks;
the capacity bound `C/(1 + C) ≤ P(o ↔ ∞)` of Lyons–Peres Theorem 5.14; subperiodic trees and
Furstenberg's equality `br = gr`; Hausdorff dimension of the boundary; behaviour at `p = p_c(T)`.

Prior formalization. In the Lean developments read for this roadmap, the tree percolation and
biased-walk theorems named below are proved on `k`-ary or regular trees, on forests, or on one
decorated ray; the tree file of PaperLib is general.

- facebookresearch/atlas-lean, `MathlibExt/Probability/Percolation/TreePercolation.lean`,
  `StatMech.Percolation.treePc_eq`: for `b ≥ 1`, the critical value `1/b` of the survival
  probability of the Galton–Watson process with `Binomial(b, p)` offspring, which stands there for
  the root cluster of the `b`-ary tree (that identification is not formalized in the file).
- tomhutchcroft/perclib, `PercLib/Models/TreeRecursion.lean`,
  `PercLib.Models.law_cluster_nil_infinite_pos_iff`: for `k ≥ 1`, the root cluster of the rooted
  `k`-ary tree is infinite with positive probability exactly when `k p > 1` or `p = 1` (the second
  case is the ray at `p = 1`); `PercLib.Models.law_cluster_nil_infinite_eq_zero_of_mul_eq_one`:
  for `k ≥ 2` it is almost surely finite at `k p = 1`; `PercLib.Models.tendsto_law_reach_depth`:
  on these trees the probability of reaching depth `n` tends to that of an infinite cluster. The
  library's bond percolation itself is defined for every vertex type.
- tomhutchcroft/perclib, `PercLib/Percolation/Bond/Forest.lean`,
  `PercLib.Percolation.Bond.tau_eq_prod_of_isAcyclic` and
  `PercLib.Percolation.Bond.chi_eq_tsum_paths_of_isAcyclic`: on a countable vertex type, when the
  edges of positive probability form a forest, the two-point function is the product of the edge
  probabilities along the path joining the two points and the susceptibility is the sum of these
  path weights.
- tomhutchcroft/perclib, `PercLib/Models/DecoratedRay.lean`,
  `PercLib.Models.DecoratedRay.ae_forall_cluster_finite` and
  `PercLib.Models.DecoratedRay.exists_decoratedRay`: on a ray carrying pendant paths with
  inhomogeneous intensities, every cluster is almost surely finite at every finite intensity,
  while the susceptibility of the root is finite exactly below `log 2`.
- google-deepmind/formal-papers, `PaperLib/Combinatorics/SimpleGraph/BranchingNumber/`
  `TreeStructure.lean`: on arbitrary rooted trees given as simple graphs, levels, confluents and
  rays, with König's lemma (`SimpleGraph.IsTree.exists_isDownray_of_infinite` for infinite locally
  finite trees and `SimpleGraph.IsTree.not_exists_isDownray_of_finite`: §1.1 on another carrier);
  spherically symmetric trees whose number of children may vary with the depth, with their level
  sizes. It defines no branching number and no growth rate.
- google-deepmind/formal-papers-2022, `arxiv/2207.06685/Papers/arxiv_2207_06685/MainTheorems.lean`,
  `Papers.arxiv_2207_06685.isTransient_biasedWalkKernel_of_lt_sub_one`: for `d ≥ 2` and
  `0 < λ < d − 1`, the `λ`-biased walk on a `d`-regular tree is transient; recurrence for
  `λ ≥ d − 1` is `Papers.arxiv_2207_06685.isRecurrent_biasedWalkKernel_of_sub_one_le`.

None of them defines the branching number or cutsets to infinity, or proves a percolation
criterion on a general locally finite tree.

## Exact supplier contracts

### From Mathlib

- `ProbabilityTheory.setBernoulli` (`Mathlib/Probability/Distributions/SetBernoulli.lean`): the
  Bernoulli random set on `Set ι`; a probability measure.
- `measurable_set_mem` (`Mathlib/MeasureTheory/MeasurableSpace/Constructions.lean`): membership of
  a fixed element is measurable; used for the measurability of the cluster events.
- `ENNReal.tsum_set_const` (`Mathlib/Topology/Algebra/InfiniteSum/ENNReal.lean`): the sum of a
  constant over a set is its cardinality times the constant; §§2.1–2.2.
- `Filter.frequently_lt_of_liminf_lt` (`Mathlib/Order/LiminfLimsup.lean`) and
  `ENNReal.tendsto_pow_atTop_nhds_zero_of_lt_one` (`Mathlib/Analysis/SpecificLimits/Basic.lean`):
  a liminf below `μ` is crossed infinitely often, and `rⁿ → 0` for `r < 1`; §2.2.
- `MeasureTheory.measure_iUnion_le` (`Mathlib/MeasureTheory/OuterMeasure/Basic.lean`): the
  countable union bound, §3.2.
- `MeasureTheory.tendsto_measure_iInter_atTop` (`Mathlib/MeasureTheory/Measure/Continuity.lean`):
  continuity of a measure along decreasing measurable sets of finite measure; the level
  approximation in §3.1.

### From Tau Ceti

- `TauCeti.LocallyFiniteTree`, `TauCeti.LocallyFiniteTree.IsVertex`, `rootDegree`, `child`,
  `generationSize`, `IsFinite` (`TauCeti/Combinatorics/Tree/LocallyFinite.lean`): the carrier.
- `TauCeti.LocallyFiniteTree.isVertex_append_singleton`, `IsVertex.of_append`, `isVertex_cons`,
  `finite_setOf_isVertex_length`, `natCast_generationSize`, and `TauCeti.prune`,
  `TauCeti.LocallyFiniteTree.isVertex_prune` (same file): vertices are closed under prefixes,
  children are the `x ++ [j]` with `1 ≤ j ≤ d(x)`, levels are finite and their sizes are the
  cardinalities of the level sets, and pruning keeps exactly the addresses of a degree function.
- `ProbabilityTheory.setBernoulli_setOf_subset`, `ProbabilityTheory.stochasticLE_setBernoulli` and
  `ProbabilityTheory.map_preimage_setBernoulli`
  (`TauCeti/Probability/Distributions/SetBernoulli.lean`):
  a finite set `F` of eligible elements is contained in the random set with probability `p^#F`;
  parameters `p ≤ q` give stochastically ordered random sets; pulling the random set back along an
  embedding `e` gives the Bernoulli random set with eligible set `e⁻¹(u)` and the same `p` (the
  remark on levels in §3.1).
- `TauCeti.StochasticLE.measure_le` (`TauCeti/Probability/StochasticOrder/UpperSets.lean`): a
  measurable upper set has ordered probabilities.

## References

- R. Lyons and Y. Peres, *Probability on Trees and Networks*, Cambridge University Press, 2016;
  authors' corrected version of 19 August 2026 at `https://rdlyons.pages.iu.edu/prbtree/book.pdf`.
  §1.2 ((1.1) and Examples 1.1–1.3, pp. 2–5), Exercise 1.2 (p. 17), Theorem 3.1 (p. 78),
  Exercise 3.3 and (3.4) (p. 81), Proposition 5.8 (p. 139), (5.6) (p. 140), Proposition 5.11
  (p. 142), (5.11) (p. 143), Theorem 5.14 (p. 144), Theorem 5.15 (p. 145), Corollary 5.10 (p. 141),
  Theorem 3.5 (p. 82).
- R. Lyons, *Random walks and percolation on trees*, Ann. Probab. 18 (1990), 931–958; cited through
  Lyons–Peres as the origin of the branching number and of Theorem 5.15.
