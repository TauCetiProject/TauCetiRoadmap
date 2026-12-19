# Roadmap: tournament scores, kings and kernels

**Summary.** A tournament is a digraph with exactly one arc between any two distinct vertices; the
score of a vertex is the number of arcs leaving it. This roadmap builds the classical structure
theory of finite tournaments read off their scores and short paths, and two existence theorems for
independent sets in arbitrary finite digraphs. Every vertex set is finite; digraphs may have loops,
and a set is independent when no arc joins two distinct members.

Headline theorems:

- **Landau's score theorem.** Nonnegative integers `s₁ ≤ ⋯ ≤ sₙ` are the scores of a tournament
  on `n` vertices if and only if `s₁ + ⋯ + sₖ ≥ k(k − 1)/2` for every `k ≤ n`, with equality at
  `k = n`. With the scores listed in this order, the tournament is strongly connected exactly when
  the inequality is strict for every `1 ≤ k < n`.
- **Kings.** A king is a vertex from which every other vertex is reached along one arc or two. In
  a finite tournament every vertex of largest score is a king. If every vertex of a finite nonempty
  tournament has an arc into it, there are at least three kings; there is exactly one king if and
  only if some vertex has an arc to every other vertex, and never exactly two.
- **Path partitions (Gallai and Milgram).** The vertices of every finite digraph can be split into
  disjoint directed paths with one vertex chosen on each path so that the chosen vertices are
  independent; so the number of paths can be kept at most the size of a largest independent set.
- **Kernels and quasi-kernels (Richardson; Chvátal and Lovász).** A finite digraph with no closed
  walk of odd length has a kernel: an independent set from which every other vertex receives an
  arc. Every finite digraph has a quasi-kernel: an independent set from which every other vertex
  is reached along one arc or two.

The tournaments are those of HamiltonianCycles, whose theorems of Rédei and Camion on spanning paths
and cycles are not restated; for a tournament on a nonempty vertex type the path-partition theorem
gives back the existence of a spanning path. Landau's theorem rests on Tau Ceti's
prescribed-outdegree theorem for orientations of multigraphs (Hakimi's theorem), applied to the
complete graph. Richardson's theorem
uses Tau Ceti's reachability order on strongly connected components and its closed walks along the
arcs of a digraph. Strong connectivity of digraphs, Robbins' theorem and the theorem of Gallai, Roy
and Vitaver belong to GraphConnectivityAndFlows and GraphColouring and are not restated.

Layer 1 treats scores, Layer 2 kings, Layer 3 path partitions and Layer 4 kernels and
quasi-kernels. Layer 2 uses Layer 1's scores; Layer 3 stands alone, and Layer 4 uses only its
independent sets.

## Conventions

- **Digraphs.** A digraph on a vertex type `W` is a Mathlib `Digraph W`, a relation `Adj`; loops
  `Adj v v` are allowed. An arc from `u` to `v` is `Adj u v`, written `u → v`. Every theorem below
  assumes `W` finite (`Fintype W` where a count is taken, `Finite W` otherwise), except 4.2.
- **Tournaments.** `IsTournament T`, copied verbatim from HamiltonianCycles 5.1: no two vertices
  have arcs in both directions, and any two distinct vertices have an arc in one direction. A
  tournament has no loops. Moon's word "dominates" is "has an arc to".
- **Scores.** The score `score T v` of a vertex `v` is the number of vertices `w` with `v → w`.
  On a tournament, a loop never counts, and the scores sum to `binom(n, 2)` on `n` vertices.
- **Strong connectivity** of `T` is `∀ u v, Relation.ReflTransGen T.Adj u v`, as in
  HamiltonianCycles; Tau Ceti's `Digraph.isStronglyConnected_iff` identifies it with Mathlib's
  `Quiver.IsStronglyConnected` for the arcs of `T`. On the empty vertex type and on one vertex
  every tournament is strongly connected.
- **Independence.** `IsIndependent D S`: no arc joins two distinct members of `S`. A loop at a
  member does not matter. In a tournament the independent sets are the sets with at most one
  element.
- **Closed walks.** A walk is a `TauCeti.ArrowWalk` along the arrow family `Digraph.AdjHom D`,
  which has one arrow from `u` to `v` exactly when `u → v`; its length is the number of arcs. A
  closed walk of odd length contains a directed cycle of odd length (split it at a repeated vertex
  into two shorter closed walks, one of which has odd length), so "every closed walk has even
  length" says "no directed cycle has odd length"; a loop is a closed walk of length one.
- **Kernels.** A kernel of `D` is an independent set `K` such that every vertex outside `K` has an
  arc from some vertex of `K`; a quasi-kernel is an independent set `Q` such that every vertex
  outside `Q` is reached from `Q` along one arc or along two. This is the orientation of Chvátal
  and Lovász and of the survey of Erdős, Győri, Mezei, Salia and Tyomkyn; Diestel's kernels have
  the arcs reversed, and reversing all arcs exchanges the two notions and keeps every hypothesis
  below. With this orientation a singleton `{v}` is a quasi-kernel of a tournament exactly when `v`
  is a king.

## Layer 1: scores

### 1.1 Tournaments and scores

Use `IsTournament`, copied from HamiltonianCycles 5.1. Define `score D v` for a digraph `D` on a
finite vertex type: the number of `w` with `D.Adj v w`.

- For a tournament `T` and a set `S` of vertices, the scores over `S` add up to `binom(#S, 2)` plus
  the number of arcs from `S` to its complement: each pair inside `S` carries exactly one arc and
  there are no loops. This counting identity is the first step of the route of 1.3.

**Checks.**
- The transitive tournament on `{0, 1, 2}`, with `i → j` exactly when `i < j`, has scores
  `(2, 1, 0)`; the cyclic triangle `0 → 1 → 2 → 0` has scores `(1, 1, 1)`.
- On the digraph with a single vertex and a loop, the score is `1`; that digraph is not a
  tournament, which is why the identity above needs the absence of loops.

*Needs:* Mathlib `Digraph`, `Finset.filter`.

### 1.2 Landau's theorem

Prove `exists_isTournament_score_eq_iff_of_monotone`: for a nondecreasing `s : Fin n → ℕ`, there
is a tournament `T` on `Fin n` with `score T = s` if and only if, for every `k ≤ n`, the first `k`
values sum to at least `binom(k, 2)`, and all `n` values sum to `binom(n, 2)` (Landau, 1953; Moon,
Theorem 29, pp. 79–81, with Ryser's proof).

Route. (Proved here, from Tau Ceti's Hakimi theorem.)

1. Subset form. For any `d : Fin n → ℕ`, there is a tournament `T` with `score T = d` if and only
   if every set `S` of vertices has `∑_{v ∈ S} d v ≥ binom(#S, 2)` and `∑_v d v = binom(n, 2)`. Let
   `G` be Mathlib's `Graph.ofSimpleGraph` of the complete graph `⊤` on `Fin n`: every vertex is a
   vertex of `G`, and the edges are the pairs `s(u, v)` with `u ≠ v`. An orientation `o` of `G`
   (Tau Ceti's `Graph.Orientation`) chooses a tail and a head on every edge; the digraph with
   `u → v` exactly when `u ≠ v` and `o` gives the edge `s(u, v)` tail `u` and head `v` is a
   tournament, every tournament arises from exactly one orientation in this way, and the outdegree
   `Graph.Orientation.outdegree` of `o` at `x` is the score of `x`. The number of edges of `G` is
   `binom(n, 2)` (Mathlib's `SimpleGraph.card_edgeFinset_top_eq_card_choose_two`), and the edges of
   `G` internal to a set `S` (Tau Ceti's `Graph.internalEdges`) are the pairs of distinct elements
   of `S`, `binom(#S, 2)` of them. Tau Ceti's `Graph.exists_orientation_outdegree_eq_iff`, applied
   to `d` transported along the bijection between `Fin n` and the vertex set of `G`, is then the
   subset form.
2. The condition of 1 for the set `{0, …, k − 1}` is the condition here at `k`. Conversely let `S`
   have `k` elements `t₀ < t₁ < ⋯ < t_{k−1}`; then `tⱼ ≥ j`, so `s tⱼ ≥ s j` because `s` is
   nondecreasing, and the sum over `S` is at least the sum of the first `k` values, hence at least
   `binom(k, 2)`. Moon's induction on `n` (Ryser's proof) is a direct route that avoids Hakimi's
   theorem.

**Checks.**
- The nondecreasing score sequences on `n = 0, 1, …, 6` vertices number `1, 1, 1, 2, 4, 9, 22`,
  counted both by the condition and by listing all `2^binom(n, 2)` labelled tournaments.
- The hypothesis that `s` is nondecreasing is needed: `s = (3, 0, 0)` satisfies the prefix
  conditions (`3 ≥ 0`, `3 ≥ 1`, `3 = 3`) but no tournament on three vertices has a score `3`; the
  subset form of step 1 rejects it, as the two vertices of score `0` have sum `0 < 1 = binom(2, 2)`.
- In the subset form a value `d v ≥ n` is excluded by the condition for `S` the complement of
  `{v}`; exhaustively on at most four vertices and all values `d v ≤ n + 2`, the two sides of the
  subset form agree.

*Needs:* 1.1; Mathlib `Graph.ofSimpleGraph`, `SimpleGraph.card_edgeFinset_top_eq_card_choose_two`;
Tau Ceti `Graph.exists_orientation_outdegree_eq_iff`, `Graph.Orientation.outdegree`,
`Graph.Orientation`, `Graph.internalEdges`.

### 1.3 Strong connectivity from the scores

Prove `IsTournament.reflTransGen_iff_choose_lt_sum`: let `T` be a tournament on a finite vertex
type with `n` elements, listed as `e 0, …, e (n − 1)` with nondecreasing scores. Then `T` is
strongly connected if and only if, for every `1 ≤ k < n`, the scores of `e 0, …, e (k − 1)` sum to
more than `binom(k, 2)` (Moon, §2, p. 2, statement; Theorem 2, p. 6, with proof, for strong
connectivity against reducibility).

Route. (Proved here.)

1. By the identity of 1.1, a nonempty proper set `S` has score sum exactly `binom(#S, 2)` if and
   only if no arc leaves `S`.
2. `T` is strongly connected if and only if every nonempty proper set `S` has an arc leaving it.
   If no arc leaves `S`, a vertex of `S` reaches no vertex outside `S`. If `p` does not reach `q`,
   the set of vertices reached from `p` contains `p`, misses `q`, and no arc leaves it (Moon,
   proof of Theorem 2).
3. Suppose `T` is strongly connected and `1 ≤ k < n`. The set `{e 0, …, e (k − 1)}` is nonempty and
   proper since `e` is a bijection, so its score sum exceeds `binom(k, 2)` by 1 and 2.
4. Suppose `T` is not strongly connected. By 2 there is a nonempty proper set `S`, of size `k`, with
   no arc leaving it. Every vertex outside `S` then has an arc to each of the `k` vertices of `S`,
   so its score is at least `k`, while a vertex of `S` has arcs only inside `S`, so its score is at
   most `k − 1`. As the scores along `e` are nondecreasing, the vertices of `S` come first:
   `S = {e 0, …, e (k − 1)}`, and by 1 their score sum is `binom(k, 2)`.

**Checks.**
- Exhaustively on at most six vertices, the criterion with the scores sorted agrees with strong
  connectivity; of the 64 labelled tournaments on four vertices, 24 are strongly connected.
- The ordering hypothesis is needed: the transitive tournament on three vertices listed with scores
  `(2, 1, 0)` has prefix sums `2 > 0` and `3 > 1`, yet it is not strongly connected.
- On zero vertices and on one vertex both sides hold: there is no `k` with `1 ≤ k < n`.

*Needs:* 1.1; Mathlib `Relation.ReflTransGen`.

### Examples

The transitive tournament on `n` vertices has scores `0, 1, …, n − 1`, all prefix inequalities of
1.2 are equalities, and it is strongly connected only for `n ≤ 1`. The regular tournament on `ℤ/5`
with `i → i + 1, i + 2` has all scores `2` and is strongly connected.

### Dependencies

Mathlib `Digraph`, `Graph.ofSimpleGraph`, `SimpleGraph.card_edgeFinset_top_eq_card_choose_two`,
`Relation.ReflTransGen`; Tau Ceti `Graph.exists_orientation_outdegree_eq_iff`,
`Graph.Orientation`, `Graph.Orientation.outdegree`, `Graph.internalEdges`; HamiltonianCycles 5.1
(`IsTournament`).

## Layer 2: kings

### 2.1 Kings

Define `IsKing D v`: every vertex `w ≠ v` is reached from `v` along one arc or two, that is, `v`
has an arc to some `u` with `u = w` or `u → w`.

**Checks.**
- In the cyclic triangle every vertex is a king; in the transitive tournament on three vertices
  only the vertex of score `2` is.
- On the tournament on the natural numbers with `i → j` exactly when `j < i`, no vertex is a king:
  a vertex reaches only smaller numbers, though every vertex has an arc into it. Finiteness is
  needed in 2.3.

*Needs:* Mathlib `Digraph`.

### 2.2 Landau's king theorem

Prove `IsTournament.isKing_of_forall_score_le_score`: in a tournament on a finite vertex type, a
vertex `v` whose score is at least the score of every vertex is a king (Landau, 1953; Moon, §21,
Exercise 3, p. 81, for the existence of such a vertex). In particular every tournament on a finite
nonempty vertex type has a king, a vertex of largest score (Mathlib's `Finset.exists_max_image`).

Route. (Proved here.) Suppose `w ≠ v` is not reached from `v` along one arc or two. Then `v ↛ w`,
so `w → v`. For each `x` with `v → x` we have `x ≠ w` and `x ↛ w`, so `w → x`. Thus `w` has an arc
to `v` and to every vertex `v` has an arc to; `v` is not among the latter since a tournament has no
loops, so the score of `w` exceeds that of `v`, a contradiction.

**Checks.**
- A king need not have largest score: in the tournament on `{0, 1, 2, 3}` with arcs `0 → 1`,
  `0 → 2`, `1 → 2`, `1 → 3`, `2 → 3`, `3 → 0`, vertex `3` has score `1` and reaches `0` directly and
  `1`, `2` through `0`.

*Needs:* 1.1, 2.1; Mathlib `Finset.exists_max_image`.

### 2.3 At least three kings

Prove `IsTournament.three_le_card_isKing`: if `T` is a tournament on a finite nonempty vertex type
and every vertex has an arc into it, then `T` has at least three kings. The statement was posed by
Silverman in 1961 as Problem 463 of *Mathematics Magazine* and solved by Moon in 1962, as Moon's
references, p. 131, record; Moon, §21, Exercise 4, p. 82, states it with all arcs reversed and
credits Silverman, and the survey of Erdős, Győri, Mezei, Salia and Tyomkyn, §1, p. 2, credits
Moon, 1962.

Route. (Proved here.)

1. If `x` is any vertex and `y` is a king of the tournament induced on the set of vertices with an
   arc to `x` (Tau Ceti's `Digraph.induce`), then `y` is a king of `T`: a vertex with an arc to `x`
   is reached from `y` inside the induced tournament; `x` itself is reached since `y → x`; any other
   vertex `w` has `x → w`, and `y → x → w`.
2. Let `x` be a king (2.2). Its set of in-neighbours is nonempty by hypothesis, so the tournament
   induced on it has a king `y` (2.2 on that finite vertex type), a king of `T` by 1. Likewise the
   in-neighbours of `y` contain a king `z` of `T`.
3. `y ≠ x` and `z ≠ y` since a tournament has no loops, and `z ≠ x` since `x → y` and `y → x`
   cannot both hold.

**Checks.**
- The nonemptiness hypothesis is needed: on the empty vertex type the other hypothesis holds and
  there is no king. The in-arc hypothesis is needed: the transitive tournament has one king.
- On five vertices, of the 1024 labelled tournaments, 320 have one king, 520 three, 120 four and
  64 five.

*Needs:* 2.2; Tau Ceti `Digraph.induce`, `Digraph.induce_adj`.

### 2.4 The number of kings

Prove `IsTournament.card_isKing_eq_one_iff_and_ne_two`: a tournament on a finite vertex type has
exactly one king if and only if some vertex has an arc to every other vertex, and the number of its
kings is never two.

Route. (Proved here.) If `v` has an arc to every other vertex, `v` is a king, and no other vertex
`w` is, since nothing has an arc into `v`, so `w` reaches `v` neither along one arc nor along two.
If no vertex has an arc to every other vertex, then each vertex `v` misses some `w ≠ v`, which then
has an arc into `v`; so either the vertex type is empty and there is no king, or 2.3 gives at least
three kings. Both parts follow.

**Checks.**
- On six vertices the numbers of labelled tournaments with `1, 3, 4, 5, 6` kings are `6144, 11600,
  7920, 5424, 1680`, and none has two or none; `6144 = 6 · 2^10` counts the choice of a vertex with
  arcs to all others and an arbitrary tournament on the rest.
- On the empty vertex type there are no kings and no vertex with arcs to all others, so both sides
  of the first part fail.

*Needs:* 2.1, 2.2, 2.3.

### Examples

The tournaments on three vertices: the transitive one has one king, the cyclic one three. On
four vertices, 32 of the 64 labelled tournaments have a vertex with arcs to all others and one
king; the other 32 have three kings.

### Dependencies

Layer 1 (`score`, `IsTournament`); Mathlib `Finset.exists_max_image`; Tau Ceti `Digraph.induce`,
`Digraph.induce_adj`.

## Layer 3: path partitions

### 3.1 The theorem of Gallai and Milgram

Define `IsIndependent D S` (Conventions) and `IsPathPartition D P` for a list `P` of lists of
vertices: every member of `P` is nonempty and has an arc from each entry to the next, and every
vertex occurs exactly once in the concatenation of the members of `P`.

Prove `exists_isPathPartition_forall₂_mem_isIndependent`: every digraph on a finite vertex type has
a path partition `P` and a list `R`, of the same length, whose `i`-th entry lies on the `i`-th path,
such that the entries of `R` form an independent set (Gallai and Milgram, 1960; Diestel,
Theorem 2.5.1, pp. 55–56, with proof). The entries of `R` are distinct, as the paths are disjoint;
so if every independent set has at most `a` elements, the vertices are covered by at most `a`
disjoint paths.

Route (Diestel, proof of Theorem 2.5.1). The last entries of the members of a path partition form
its set of ends. Prove by strong induction on the number of vertices that for every path partition
`P` whose set of ends is minimal under inclusion among the sets of ends of path partitions, there is
a choice `R` as stated; a path partition exists (one path per vertex), and the finiteness of the
vertex type gives one with a minimal set of ends. On the empty type take `P = R = []`.

1. If the ends are independent, take them as `R`.
2. Otherwise some two distinct ends are joined by an arc, say from the end `v₂` of `P₂` to the end
   `v₁` of `P₁`. If `P₁ = [v₁]`, deleting `P₁` and appending `v₁` to `P₂` gives a path partition
   whose ends are those of `P` without `v₂`, against minimality. So `P₁` has a vertex `v` just
   before `v₁`.
3. Removing `v₁` from `P₁` gives a path partition `P'` of the digraph induced on the other vertices
   (Tau Ceti's `Digraph.induce`), with ends those of `P` with `v` in place of `v₁`. Its set of ends
   is minimal. Take a path partition of the smaller digraph whose set of ends is properly
   contained in that of `P'`. If one of its paths ends at `v`, append `v₁` to it; if none ends at
   `v` but one ends at `v₂`, append `v₁` to that one; if neither, add the path `[v₁]`. Each case
   gives a path partition of `D` whose set of ends is properly contained in that of `P`.
4. The induction hypothesis gives an independent choice for `P'`; with the entry on the shortened
   `P₁` taken for `P₁`, it is a choice for `P`, independent in `D` since arcs between vertices other
   than `v₁` are the same in both digraphs.

**Checks.**
- On a tournament the independent sets have at most one element, so there is at most one path: on a
  nonempty vertex type a single path through every vertex, the existence part of Rédei's theorem
  (HamiltonianCycles 5.2).
- On the digraph with no arcs, every path has one vertex and `R` lists all vertices.
- The directed cycle on four vertices has the partition into one path with any vertex chosen, and
  also the partition `[[0, 1], [2, 3]]` with the choice `0, 2`, which is independent.
- Exhaustively on at most three vertices, loops allowed, the statement holds.

*Needs:* Mathlib `List.IsChain`, `List.Nodup`, `List.Forall₂`; Tau Ceti `Digraph.induce`,
`Digraph.induce_adj`.

### Examples

For the transitive tournament the single path is the order itself; for a digraph made of two
disjoint directed triangles the two triangles, each written as a path, with one vertex chosen on
each.

### Dependencies

Mathlib `Digraph`, `List.IsChain`, `List.Nodup`, `List.Forall₂`; Tau Ceti `Digraph.induce`,
`Digraph.induce_adj`.

## Layer 4: kernels and quasi-kernels

### 4.1 Kernels and quasi-kernels

Define `IsKernel D K` and `IsQuasiKernel D Q` as in the Conventions: an independent set from which
every outside vertex receives an arc, respectively is reached along one arc or along two (survey of
Erdős, Győri, Mezei, Salia and Tyomkyn, §1, p. 2; Diestel, §5.4, with the arcs reversed).

**Checks.**
- The directed cycle `0 → 1 → 2 → 0` has no kernel: an independent set has at most one vertex, and
  `{0}` sends no arc to `2`. Each `{v}` is a quasi-kernel.
- The directed cycle on four vertices has the kernels `{0, 2}` and `{1, 3}`.
- In a tournament on a nonempty vertex type the quasi-kernels are exactly the sets `{v}` with `v` a
  king; on the empty vertex type the empty set is a quasi-kernel and there is no king.

*Needs:* 3.1 (`IsIndependent`).

### 4.2 Two colours on a strongly connected digraph

Prove `exists_bool_ne_of_forall_even_length`: if `D` is strongly connected and every closed walk of
`D` has even length, there is `c : W → Bool` with `c u ≠ c v` whenever `u → v`. No finiteness is
needed.

Route. (Proved here.) On the empty type any `c` works. Otherwise fix `r`; every `v` is reached from
`r` (Tau Ceti's `Digraph.nonempty_arrowWalk_iff_reflTransGen`), and `c v` is the parity of the
length of a chosen walk from `r` to `v`. Two walks `p`, `q` from `r` to `v` have lengths of equal
parity: with a walk `s` from `v` back to `r`, the closed walks `p` then `s` and `q` then `s` have
even lengths `|p| + |s|` and `|q| + |s|` (Mathlib's `Quiver.Path.comp` and
`Quiver.Path.length_comp`). If `u → v`, the chosen walk to `u` followed by this arc is a walk to `v`
of length one more, so `c v ≠ c u`.

**Checks.**
- Strong connectivity is needed: the transitive triangle `0 → 1`, `1 → 2`, `0 → 2` has no closed
  walk of positive length, and no two-colouring separates the ends of all three arcs.
- Exhaustively on at most four vertices, loops allowed, the 115 strongly connected digraphs with
  only even closed walks all have such a colouring.

*Needs:* Mathlib `Quiver.Path.comp`, `Quiver.Path.length_comp`; Tau Ceti `TauCeti.ArrowWalk`,
`TauCeti.ArrowWalk.length`, `Digraph.AdjHom`, `Digraph.nonempty_arrowWalk_iff_reflTransGen`.

### 4.3 Richardson's theorem

Prove `exists_isKernel_of_forall_even_length`: a digraph on a finite vertex type whose closed walks
all have even length has a kernel (Richardson, 1953, as stated in the survey of Erdős, Győri, Mezei,
Salia and Tyomkyn, §3.2, p. 5, and by Kostochka, Luo and Shan, Theorem 1, p. 2, in the stronger form
that every induced subdigraph has a kernel; Diestel, Chapter 5, Exercise 36, with the arcs
reversed).

Route. (Proved here.) Strong induction on the number of vertices; the empty set is a kernel of the
empty digraph.

1. The hypothesis passes to induced subdigraphs: a closed walk in `D.induce S` maps arc by arc,
   along `Subtype.val` and `Digraph.induce_adj`, to a closed walk in `D` of the same length
   (Mathlib's `Prefunctor.mapPath` with `Prefunctor.mapPath_cons` and `Quiver.Path.length_cons`,
   by induction on the walk).
2. The strongly connected components of the arcs of `D` are finitely many and partially ordered by
   reachability (Tau Ceti's `Quiver.StronglyConnectedComponent.instPartialOrder`); take a minimal
   one, `C` (Mathlib's `Finite.exists_le_minimal`). If `u → x` with `x ∈ C`, the component of `u` is
   below that of `x` (`Quiver.StronglyConnectedComponent.mk_le_mk`), hence equal: no arc enters `C`
   from outside.
3. The digraph induced on `C` is strongly connected: a walk between two vertices of `C` stays in
   `C`, as each of its vertices is reached from the first and reaches the last
   (`Digraph.reflTransGen_induce_iff`). By 1 and 4.2 it has a two-colouring `c`. Fix `r ∈ C` and let
   `K₀` be the vertices of `C` coloured like `r`. Then `K₀` is independent, and every other vertex
   `x` of `C` has an arc from `K₀`: the last arc `y → x` of a walk from `r` to `x` inside `C` has
   `c y ≠ c x`, so `y ∈ K₀`.
4. Let `S` be the vertices neither in `K₀` nor receiving an arc from `K₀`. By 3, `S` misses all of
   `C`, in particular `r`, so it has fewer vertices than `W`; by the induction hypothesis with 1,
   `D.induce S` has a kernel `K'`. Then `K = K₀ ∪ K'` is a kernel of `D`. No arc runs from `K₀` to
   `K'`, as `S` has no vertex receiving an arc from `K₀`; none runs from `K'` to `K₀`, as no arc
   enters `C` from outside (2). A vertex outside `K` either receives an arc from `K₀`, or lies in
   `S` and receives one from `K'`.

**Checks.**
- The hypothesis is needed: the directed triangle (a closed walk of length three) has no kernel
  (4.1). A digraph with a loop never satisfies it.
- The transitive triangle has the kernel `{0}`; the directed cycle on four vertices has two.
- Exhaustively on at most four vertices, loops allowed, each of the 1754 digraphs whose closed
  walks all have even length has a kernel.

*Needs:* 3.1, 4.1, 4.2; Mathlib `Prefunctor.mapPath`, `Prefunctor.mapPath_cons`,
`Quiver.Path.length_cons`, `Finite.exists_le_minimal`; Tau Ceti `Digraph.induce`,
`Digraph.induce_adj`, `Digraph.reflTransGen_induce_iff`,
`Quiver.StronglyConnectedComponent.instPartialOrder`, `Quiver.StronglyConnectedComponent.mk_le_mk`.

### 4.4 The theorem of Chvátal and Lovász

Prove `exists_isQuasiKernel`: every digraph on a finite vertex type has a quasi-kernel (Chvátal and
Lovász, 1974; survey of Erdős, Győri, Mezei, Salia and Tyomkyn, Theorem 1, p. 2, with a proof in
the form of a two-phase selection, §2, p. 3). Loops play no role.

Route. (Proved here.) Strong induction on the number of vertices; on the empty type the empty set
is a quasi-kernel. Otherwise pick a vertex `v` and let `S` be the vertices other than `v` that do
not receive an arc from `v`. The digraph `D.induce S` has fewer vertices, so it has a quasi-kernel
`Q'`; paths in it are paths in `D`.

1. If some `q ∈ Q'` has `q → v`, then `Q'` is a quasi-kernel of `D`: `v` is reached from `q` along
   one arc, and each vertex `w ≠ v` with `v → w` along two, `q → v → w`.
2. Otherwise `Q = Q' ∪ {v}` is one. It is independent: no `q ∈ Q'` has `q → v`, and none has
   `v → q` since `Q'` lies in `S`. The vertices `w ≠ v` with `v → w` are reached from `v`; the
   others are in `S` and reached from `Q'`.

**Checks.**
- Finiteness is needed: in the tournament on the natural numbers with `i → j` exactly when `j < i`,
  an independent set has at most one vertex, and a vertex reaches only smaller numbers.
- On the directed triangle each singleton is a quasi-kernel and there is no kernel.
- Exhaustively on at most four vertices, loops allowed, every digraph has a quasi-kernel.

*Needs:* 3.1, 4.1; Tau Ceti `Digraph.induce`, `Digraph.induce_adj`.

### Examples

For a tournament on a nonempty vertex type, 4.4 with the last Check of 4.1 gives a king again,
independently of 2.2. Orient a bipartite graph with no isolated vertex with all arcs from one side
to the other: every closed walk is empty, and the side the arcs leave is a kernel.

### Dependencies

Layer 3 (`IsIndependent`); Mathlib `Quiver.Path`, `Prefunctor.mapPath`,
`Finite.exists_le_minimal`; Tau Ceti `TauCeti.ArrowWalk`, `Digraph.AdjHom`, `Digraph.induce`,
`Digraph.nonempty_arrowWalk_iff_reflTransGen`, `Digraph.reflTransGen_induce_iff`,
`Quiver.StronglyConnectedComponent.instPartialOrder`, `Quiver.StronglyConnectedComponent.mk_le_mk`.

## Scope and ownership

**Owned here.** Scores of digraphs, Landau's theorem in Moon's form (its subset form is a step of
the route), the criterion for strong connectivity by scores (Layer 1); kings, Landau's king
theorem, the theorem on three kings and the number of kings (Layer 2); path partitions with
independent representatives (Layer 3); kernels, quasi-kernels, two-colourings of strongly connected
digraphs with only even closed walks, Richardson's theorem and the theorem of Chvátal and Lovász
(Layer 4).

**Used from other roadmaps.** HamiltonianCycles owns tournaments (5.1, whose `IsTournament` is
copied here), Rédei's theorem on spanning paths (5.2) and Camion's theorem on spanning cycles
(5.3); its README also states Moon's characterisation of strong tournaments by reducibility, whose
short proof is step 2 of the route of 1.3. The Checks of 3.1 compare with 5.2; nothing there is
restated.

**Left to other roadmaps.** GraphConnectivityAndFlows owns directed connectivity and Robbins'
theorem on strongly connected orientations; GraphColouring owns the theorem of Gallai, Roy and
Vitaver (3.1 there), which bounds the chromatic number by the longest directed path of an
orientation, where 3.1 here bounds the number of paths in a partition by the largest independent
set. DirectedMatrixTreeAndBEST owns arborescences, out-degree Laplacians and Eulerian digraphs; its
out-degree is defined on quivers with multiple arrows, while `score` here counts arcs of a
`Digraph`. Pinned Tau Ceti already has topological orderings of acyclic quivers
(`TauCeti.Quiver.IsAcyclic.exists_pairwise_isEmpty_hom`) and the reachability order on strongly
connected components, which 4.3 uses; neither is restated.

**Not treated.** Ghouila-Houri's theorem and Meyniel's theorem on Hamiltonian digraphs; strong
kings; score sequences of oriented graphs and multipartite tournaments; the small quasi-kernel
conjecture; kernel-perfect digraphs beyond Richardson's theorem; tournaments on infinite vertex
types.

**Prior formalization.** google-deepmind/formal-papers (PaperLib, commit `91adefe64`, Apache-2.0)
proves, without `sorry`, the headlines of all four layers in `PaperLib/Combinatorics/Digraph/`:
Landau's theorem in subset and sorted form (`Digraph.exists_isTournament_outDegree_eq_iff` and
`Digraph.exists_isTournament_fin_outDegree_eq_iff_of_monotone` in `Tournament.lean`, again as
`Digraph.Structural.landau_score_sequence_subset_iff` and
`Digraph.Structural.landau_score_sequence_iff` in `Structural/Tournaments.lean`) and the strong
criterion on `Fin n` (`Digraph.Structural.isStronglyConnected_iff_strict_landau_prefix`, same file);
three kings and no two kings in `Tournament.lean` (`exists_three_isKing_of_forall_inDegree_pos`,
`ncard_isKing_ne_two`, in the namespace `Digraph.IsTournament`, and Landau's king
theorem in the same file), and the unique king
(`existsUnique_isKing_iff_exists_inDegree_eq_zero`, same namespace, `StrongKing.lean`); the
theorem of Gallai and Milgram for loopless digraphs (`Digraph.gallai_milgram`,
`GallaiMilgram.lean`); Richardson's theorem with odd directed cycles excluded
(`Digraph.exists_isKernelSet_of_forall_isCycle_even`, `KernelPerfect.lean`); the theorem of Chvátal
and Lovász for loopless digraphs (`Digraph.IsLoopless.exists_isQuasiKernel`, `QuasiKernel.lean`,
and `Digraph.IsLoopless.exists_isStepKernel_two`, `Kernel.lean`). That library is not a dependency
of Tau Ceti; this roadmap restates for Tau Ceti results that PaperLib has in Lean. Also credited:
ChironTheCentaur/rh-lab-public (commit `7b292b7fa8`, Apache-2.0), in
`problems/graph_classics/lean/GraphClassics/`, proves Landau's theorem in subset form
(`landau_score`, `LandauScore.lean`), a king in every tournament (`exists_king_of_tournament`,
`King.lean`), three kings and the count of kings (`exists_three_kings_of_tournament`,
`card_kings_of_tournament`, `Kings.lean`), the path-cover bound by the independence number
(`exists_pathCover_card_le_indepNum`, `GallaiMilgram.lean`), Richardson's theorem
(`exists_isKernel`, `Richardson.lean`) and the theorem of Chvátal and Lovász for irreflexive
relations (`exists_quasiKernel`, `QuasiKernel.lean`); facebookresearch/atlas-lean (commit
`9b10bd3211`), `MathlibExt/Combinatorics/Digraph/TournamentScoreSequence.lean`, proves Landau's
theorem in sorted form for Boolean matrices (`landau_score_sequence`);
EdouardBonnet/leaning (commit `5c67914103`), `diestel/Chapter02/theorem_2_5_1.lean`, proves
Diestel's Theorem 2.5.1 (`theorem_2_5_1`); rainwangphy/aftd-platform (commit `c65a459441`),
`lean/AFTD/Kb/Tcs/TournamentIsKingOfMaxOutdegree.lean`, proves Landau's king theorem on `Fin n`
(`tournament_is_king_of_max_outdegree`).

**Relation to PaperLib.** Tournaments are HamiltonianCycles' `IsTournament` on Mathlib's `Digraph`,
where PaperLib uses its own orientation predicate; scores are counted directly, without PaperLib's
degree API. Independence ignores loops, so 3.1 and 4.4 need no looplessness hypothesis, where
PaperLib's independent sets exclude vertices with loops and its two theorems assume a loopless
digraph. PaperLib's kernels and quasi-kernels (`Digraph.IsKernelSet`, `Digraph.IsQuasiKernel`)
are absorbing, every outside vertex reaching the set; ours are reached from the set, the orientation
of its `Digraph.IsStepKernel` and of kings. Kings and quasi-kernels are defined by an arc to a
vertex that is the target or has an arc to it, where PaperLib lists one arc or two as
alternatives. The hypothesis of Richardson's
theorem is on all closed walks along Tau Ceti's `TauCeti.ArrowWalk`, where PaperLib's is on
directed cycles; path partitions are lists of lists with a list of representatives, where PaperLib
uses finite sets of paths with a cross-cut.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Combinatorics/Digraph/Basic.lean`: `Digraph` (a relation `Adj`; loops allowed).
- `Mathlib/Combinatorics/Graph/Simple.lean`: `Graph.ofSimpleGraph G`, the multigraph with vertex
  set `Set.univ`, edge type `Sym2 α` and edges the edges of `G`; `Graph.ofSimpleGraph_isLink`.
- `SimpleGraph.card_edgeFinset_top_eq_card_choose_two`: the complete graph on a finite type with
  `n` elements has `binom(n, 2)` edges.
- `Finset.exists_max_image`: a function on a nonempty finset attains a maximum.
- `Finite.exists_le_minimal`: in a finite preorder, below every element satisfying `p` lies a
  minimal one.
- `Quiver.Path.comp`, `Quiver.Path.length_comp`, `Quiver.Path.length_cons`,
  `Prefunctor.mapPath`, `Prefunctor.mapPath_cons`: concatenation of paths and its length, and the
  image of a path under a prefunctor.
- `List.IsChain`, `List.Nodup`, `List.Forall₂`, `List.flatten`, `Relation.ReflTransGen`.

### From Tau Ceti

- `TauCeti/Combinatorics/Graph/Orientation/Hakimi.lean`:
  `Graph.exists_orientation_outdegree_eq_iff` (for a multigraph with finitely many vertices and
  edges, an orientation with outdegree `d` exists if and only if `d` sums to the number of edges and
  every vertex set `S` has at most `∑_{x ∈ S} d x` internal edges).
- `TauCeti/Combinatorics/Graph/Orientation/Indegree.lean`: `Graph.Orientation.outdegree`;
  `TauCeti/Combinatorics/Graph/Orientation/Basic.lean`: `Graph.Orientation`;
  `TauCeti/Combinatorics/Graph/Incidence.lean`: `Graph.internalEdges` (the edges with both ends in
  `S`).
- `TauCeti/Combinatorics/Digraph/Basic.lean`: `Digraph.induce D S` on the subtype `S`, with
  `Digraph.induce_adj`.
- `TauCeti/Combinatorics/Digraph/ArrowWalk.lean`: `Digraph.AdjHom` (one arrow from `v` to `w`
  exactly when `D.Adj v w`), `Digraph.nonempty_arrowWalk_iff_reflTransGen`,
  `Digraph.isStronglyConnected_iff`, `Digraph.reflTransGen_induce_iff` (reachability in an induced
  digraph is a walk of `D` through vertices of the set).
- `TauCeti/Combinatorics/Network/Walk.lean`: `TauCeti.ArrowWalk Q s t` (Mathlib's `Quiver.Path` for
  the arrow family `Q`) and `TauCeti.ArrowWalk.length`.
- `TauCeti/Combinatorics/Quiver/StronglyConnectedComponent.lean`:
  `Quiver.StronglyConnectedComponent.instPartialOrder` (strongly connected components ordered by
  reachability, finitely many on a finite vertex type),
  `Quiver.StronglyConnectedComponent.mk_le_mk`.

### From TauCetiRoadmap.HamiltonianCycles

- 5.1: `IsTournament`, copied verbatim with its section variable `{W : Type*}`.
- 5.2: Rédei's theorem, cited in a Check of 3.1.

## References

- John W. Moon, *Topics on Tournaments*, Holt, Rinehart and Winston, 1968; electronic edition,
  Project Gutenberg EBook #42833, 2013, https://www.gutenberg.org/ebooks/42833: §2, p. 2; §3,
  Theorem 2, p. 6; §21, Theorem 29, pp. 79–81, and Exercises 3–4, pp. 81–82; references, p. 131
  (Silverman, 1961, with Moon's solution, 1962).
- Reinhard Diestel, *Graph Theory*, sixth edition, Springer, 2025; the free preview of the main
  text on the author's site (https://diestel-graph-theory.com, chapter files `Ch2.pdf` and
  `Ch5.pdf` of June 2024): Chapter 2, §2.5, Theorem 2.5.1, pp. 55–56; Chapter 5, §5.4 (kernels,
  defined before Lemma 5.4.3) and Exercise 36.
- Péter L. Erdős, Ervin Győri, Tamás Róbert Mezei, Nika Salia and Mykhaylo Tyomkyn, *On the small
  quasi-kernel conjecture: a survey*, arXiv:2307.04112v3, 2024: §1, pp. 1–2 (definitions,
  Theorem 1); §2, p. 3 (proof of Theorem 1); §3.2, p. 5 (Richardson's theorem).
- Alexandr V. Kostochka, Ruth Luo and Songling Shan, *Towards the small quasi-kernel conjecture*,
  arXiv:2001.04003v1, 2020: §1, p. 2 (definitions, Theorem 1).
