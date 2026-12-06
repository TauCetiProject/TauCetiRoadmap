# Roadmap: switching games, forest counts and braced grids

**Summary.** This roadmap takes the matroid union and packing theorems and the cycle matroid of a
graph, both specified in roadmaps on main, and applies them to three questions: how many forests
a graph splits into after one edge is added, who wins Shannon's switching game, and when a grid
of squares braced by diagonals is rigid. Graphs are finite simple graphs, matroids are Mathlib's
matroids with finite ground sets, and the switching game is a finite game of two players who tag
elements in turn until none is left.

The headline theorems are these.

- *One edge more than `k` forests.* For a finite simple graph and `k ≥ 0`, every graph obtained
  by adding one new edge (possibly parallel to an old one) splits into `k` forests if and only if
  every set `X` of at least two vertices spans at most `k (|X| − 1) − 1` edges. For `k = 2` this
  is Laman's count `|E(X)| ≤ 2|X| − 3` of the plane rigidity theory.
- *Edmonds' cospanning-set theorem.* In a finite matroid, a set `N` contains `k` pairwise
  disjoint subsets with one common closure that contains a set `K`, where `N` lies in the
  ground set, if and only if no contraction `M ／ C` lets `N \ C` be covered by `k` independent
  sets one of which does not span `K \ C`.
- *Lehman's theorem.* In the switching game on a finite set `N` of elements of a finite matroid,
  where Cut tags first and Short wins if her tagged set spans `K`, Short wins if and only if `N`
  contains two disjoint sets with the same closure, a closure containing `K`. On a graph this
  says: Short can claim a connected spanning subgraph exactly when the graph has two
  edge-disjoint spanning trees, and she can claim a path between two terminals exactly when some
  vertex set containing both carries two edge-disjoint spanning trees of its induced subgraph.
- *The Bolker–Crapo theorem.* The infinitesimal flexes of an `m × n` grid of unit squares in
  which a set of squares carries a diagonal brace form a space of dimension `2 + c`, where `c` is
  the number of connected components of the bipartite graph joining column `i` to row `j` for
  each braced square `(i, j)`. So a grid with `m + n ≥ 1` is rigid exactly when this graph is
  connected.

The roadmap builds on MatroidOptimization, whose union theorem and covering theorem drive the
forest count and the cospanning-set theorem, and on TuttePolynomialAndArrangements, whose cycle
matroid and its rank formula translate matroid statements into statements about graphs. The
Nash-Williams–Tutte tree-packing theorem itself is not restated: it is proved in a public Lean
library (Scope).

Layer 1 is the forest count, Layer 2 the game on a matroid, Layer 3 its graph forms, and Layer 4,
braced grids, is linear algebra using no other layer.

## Conventions

- **Graphs.** A graph is Mathlib's `SimpleGraph V` on a finite type `V` with decidable equality.
  Edges are unordered pairs `s(x, y) : Sym2 V`. A set `S` of unordered pairs is read as the
  spanning subgraph `SimpleGraph.fromEdgeSet S` on all of `V` (pairs `s(x, x)` are dropped), so
  "a forest", "connected", "reachable" and "a tree" for a set of edges refer to that subgraph. A
  spanning tree of `G` is a set `T ⊆ G.edgeSet` whose subgraph is a tree; there is none when `V`
  is empty. For a finite set `X` of vertices, `i(X)` is the number of edges of `G` with both ends
  in `X`, written `#(G.edgeFinset ∩ X.sym2)`. The subgraph of a set `S` of edges induced on a set
  `U` of vertices is `(SimpleGraph.fromEdgeSet S).induce U`.
- **Cycle matroids.** For a simple graph `H`, a matroid `M` on `Sym2 V` is the cycle matroid of
  `H` when its ground set is `H.edgeSet` and its independent sets are the edge sets of the forests
  of `H` (TuttePolynomialAndArrangements, 4.1). The routes use the cycle matroid of `G` and that
  of the complete graph `⊤`. With `n = |V|` and `c(A)` the number of connected components of the
  subgraph of `A` on all of `V`, the rank of `A ⊆ H.edgeSet` is `n − c(A)`.
- **Matroids.** A matroid is a Mathlib `Matroid α`, finite (`[M.Finite]`) where a statement says
  so. The closure `M.closure X` is a subset of the ground set and equals the closure of
  `X ∩ M.E`; a set `X` spans `K` when `K ⊆ M.closure X`. The contraction `M ／ C` has ground set
  `M.E \ C`, and its closure of `X` is `M.closure (X ∪ C) \ C`. Ranks are `M.eRk X : ℕ∞`, written
  `r(X)`.
- **The switching game.** The game is played on a finite set `N` of elements by Cut and Short,
  with a goal `W`, a predicate on sets of elements. The players tag untagged elements of `N` in
  turn, Cut first, until every element is tagged; Short wins when the set `S` she has tagged
  satisfies `W S`. A position is the set `U` of untagged elements, the set `S` of Short's elements
  and the player to move. `ShortWinsFrom W cutToMove U S` is the outcome by backward induction:
  if `U` is empty it is `W S`; if Cut is to move, Short wins when she wins after every tag of Cut;
  if Short is to move, she wins when some tag of hers leads to a position she wins.
  `ShortWins N W` is this outcome at the start, with `U = N`, `S = ∅` and Cut to move; its
  negation says that Cut wins. Every goal below is monotone in `S`, so a play is won by Short
  exactly when her set satisfies the goal at some moment; stopping a play at that moment, or at
  the moment when the untagged and Short's elements together fail the goal, changes no outcome.
- **Frameworks.** A framework in the plane is a family of points `p : ι → ℝ × ℝ` with a relation
  `bar` on `ι`. An infinitesimal flex is a family `u : ι → ℝ × ℝ` of velocities with
  `(u i − u j) · (p i − p j) = 0` for every bar `i j`, the dot product written out in
  coordinates; the flexes form the subspace `infFlexes p bar`. The trivial flexes are the
  velocities of rigid motions, `u i = (a − ω y_i, b + ω x_i)` where `p i = (x_i, y_i)`, for
  real `a`, `b`, `ω`; the framework is infinitesimally rigid (`IsInfRigid`) when every flex is
  trivial.
- **Braced grids.** The grid has `m` columns and `n` rows of unit squares; the square `(i, j)`,
  with `i : Fin m` and `j : Fin n`, is `[i, i + 1] × [j, j + 1]`. Its joints are the pairs
  `(a, b) : Fin (m + 1) × Fin (n + 1)`, placed at the point `(a, b)` (`gridPoint`). The bars
  (`IsGridBar m n B`) are the unit sides of the squares and, for every square `(i, j)` of a set
  `B`, the brace joining `(i, j)` to `(i + 1, j + 1)`. The bracing graph `braceGraph B` is the
  simple graph on `Fin m ⊕ Fin n` that joins `inl i` to `inr j` exactly when `(i, j) ∈ B`.
  `m = 0` or `n = 0` is allowed: the grid is then a line of joints, or one joint.

## Layer 1: one edge more than `k` forests

### 1.1 Adding an edge to `k` forests

Prove `forall_exists_forests_iff`: for a finite simple graph `G` and `k : ℕ`, the following are
equivalent.

- For all vertices `u ≠ v` there are pairwise disjoint sets `F 0, …, F (k − 1)` of edges of `G`,
  each a forest, with union `G.edgeSet`, such that `u` and `v` are not joined in some `F i`.
- Every finite set `X` of vertices with `|X| ≥ 2` has `i(X) + 1 + k ≤ k |X|`, that is,
  `i(X) ≤ k (|X| − 1) − 1`.

The first condition says that the multigraph obtained from `G` by adding a new edge `uv`, parallel
to an edge of `G` when `uv` is one, is a union of `k` forests: the new edge goes into the forest
`F i` in which `u` and `v` are apart. For `k = 2` the second condition is Laman's count
`i(X) ≤ 2|X| − 3`, the combinatorial condition of Laman's theorem on generic rigidity in the
plane. (Bérczi-Kovács and Frank, the definition of `(k, l)`-forest-sparse graphs and equation
(1.5), p. 4, for `0 ≤ l < k`; here `l = 1` and every `k ≥ 0`.) When `uv` is not an edge of `G`,
the first condition follows from Nash-Williams' covering theorem for simple graphs (Scope) applied
to `G` with `uv` added; when `uv` is an edge, the graph with `uv` doubled is not simple, and that
case is the content of 1.1.

**Checks.**
- `k = 0`: both conditions say that `V` has at most one vertex.
- `k = 1`: both conditions say that `G` has no edge (an edge `uv` is a set `X = {u, v}` with
  `i(X) + 2 > 2`).
- `K₄` fails both conditions for `k = 2` (`i(V) = 6 > 2 · 4 − 3`) and satisfies both for `k = 3`.
  `K₃,₃`, with `9 = 2 · 6 − 3` edges, the triangle and the five-cycle satisfy both for `k = 2`.
- The bound is for `|X| ≥ 2` only: a single vertex has `i(X) + 1 + k = k + 1 > k · 1`.

*Needs:* MatroidOptimization 3.3 (the rank formula of the matroid union theorem);
TuttePolynomialAndArrangements 4.1 (the cycle matroid exists, and `r(A) + c(A) = n`); Mathlib
`Matroid.contract`, `Matroid.IsNonloop.contractElem_indep_iff`, `Matroid.Indep.insert_indep_iff`,
`Matroid.Indep.mem_closure_iff`, `Matroid.Indep.eRk_eq_encard`, `Matroid.IsBasis.encard_eq_eRk`,
`Matroid.exists_isBasis`, `Matroid.Indep.subset`. (Proved here.)

Route. For `k = 0` both conditions say that `V` has at most one vertex. Let `k ≥ 1`, write
`n = |V|`, let `M_G` and `M_⊤` be cycle matroids of `G` and of the complete graph (TuttePolynomial
4.1), and use two facts proved inline.

- *(A) Contracting a nonloop.* If `e` is a nonloop of a matroid `M` and `T` is a finite set, then
  `(M ／ {e}).eRk T + 1 = M.eRk (insert e T)`. Take a basis `J` of `T ∩ (M.E \ {e})` in
  `M ／ {e}`. By `IsNonloop.contractElem_indep_iff`, `insert e J` is independent in `M`; if some
  `x ∈ T` with `x ≠ e` had `insert x (insert e J)` independent, then `insert x J` would be
  independent in `M ／ {e}`, against the choice of `J`. So `insert e J` is a basis of
  `insert e T`, of `|J| + 1` elements.
- *(B) Closure in the cycle matroid of the complete graph.* If `M` is a cycle matroid of `⊤`,
  `S ⊆ ⊤.edgeSet` and `x ≠ y`, then `s(x, y) ∈ M.closure S` if and only if `x` and `y` are
  joined in `S`. Let `J ⊆ S`
  be a basis of `S`; then `r(J) = r(S)` gives `c(J) = c(S)`, and since the components of `J` lie
  inside those of `S` the two partitions agree, so `x`, `y` are joined in `S` exactly when they
  are joined in `J`. With `e = s(x, y)`, an edge of `⊤` and so an element of the ground set,
  `e ∈ M.closure J` exactly when `e ∈ J` or `insert e J` is
  dependent (`Indep.mem_closure_iff`), that is, when `r(insert e J) = r(J)`, that is, when
  `c(insert e J) = c(J)`. Adding the edge `xy` merges the components of `x` and `y` and leaves the
  others, so the count drops exactly when `x` and `y` lie in different components of `J`.

*The second condition implies the first.* Fix `u ≠ v` and `e = s(u, v)`, a nonloop of `M_⊤`.
Apply the union theorem (MatroidOptimization 3.3) to the family over `Fin k` whose member `0` is
`M_⊤ ／ {e}` and whose other members are `M_G`, with `X = G.edgeSet`. It gives sets `I i ⊆ X`,
`I i` independent in the `i`-th member, and `T ⊆ X` with
`|⋃ i, I i| = |X \ T| + (M_⊤ ／ {e}).eRk T + (k − 1) M_G.eRk T`. By (A) and the rank formula,
the last two terms are `n − c(T ∪ {e}) − 1` and `(k − 1)(n − c(T))`. Let `X₁, …, X_c` be the
vertex sets of the components of `T`, `c = c(T)`. Every edge of `T` is an edge of `G` inside one
`X_j`, so `|T| ≤ ∑ j, i(X_j)`, where `i(X_j) = 0` when `|X_j| = 1` and
`i(X_j) ≤ k (|X_j| − 1) − 1` otherwise. If `u` and `v` lie in one `X_j`, that set has at least
two elements, so `|T| ≤ k (n − c) − 1`, and `c(T ∪ {e}) = c`; the rank terms add up to
`k (n − c) − 1`. Otherwise `|T| ≤ k (n − c)` and `c(T ∪ {e}) = c − 1`; the rank terms add up to
`k (n − c)`. In both cases they are at least `|T|`, so `|⋃ i, I i| ≥ |X|`, and since the union
lies in the finite set `X` it equals `X`. By `IsNonloop.contractElem_indep_iff`, `insert e (I 0)`
is independent in `M_⊤` with `e ∉ I 0`, so `I 0` is a forest and, by `Indep.insert_indep_iff`
and (B), `u` and `v` are not joined in `I 0`. The other `I i` are forests of `G`. Put `F 0 = I 0`
and `F i = I i \ ⋃ j < i, I j`: subsets of forests are forests, the union is unchanged, and `u`,
`v` stay apart in `F 0`.

*The first condition implies the second.* Let `|X| ≥ 2` and take `u ≠ v` in `X` with the forests
`F i`. Each `F i ∩ X.sym2` is independent in `M_G`, so its size is its rank `n − c(F i ∩ X.sym2)`.
The vertices outside `X` are isolated in it and `X` meets at least one component, so its size is
at most `|X| − 1`; for the `i` in which `u` and `v` are apart, `X` meets at least two components
and the size is at most `|X| − 2`. The sets `F i ∩ X.sym2` are disjoint with union the edges of `G`
inside `X`, so `i(X) ≤ k (|X| − 1) − 1`.

### Examples

The triangle, `K₃,₃` and the five-cycle satisfy the count for `k = 2`; `K₄` satisfies it for
`k = 3` and not for `k = 2`.

### Dependencies

MatroidOptimization 3.3; TuttePolynomialAndArrangements 4.1; Mathlib's matroid contraction and
closure.

## Layer 2: the switching game on a matroid

### 2.0 The game

Define `ShortWinsFrom W cutToMove U S` and `ShortWins N W` as in the conventions, by recursion on
the number of untagged elements.

**Checks.**
- `N = ∅`: Short wins exactly when `W ∅`.
- `N = {a}`: Cut tags `a`, so Short wins exactly when `W ∅`.
- `N = {a, b}` with `a ≠ b`: Short wins exactly when `W {a}` and `W {b}`.

### 2.1 Edmonds' cospanning-set theorem

Prove `exists_cospanning_iff`: let `M` be a finite matroid, `N ⊆ M.E`, `K` a set and `k : ℕ`.
There are
pairwise disjoint sets `A 0, …, A (k − 1) ⊆ N` with one common closure that contains `K` if and
only if there is no `C ⊆ M.E` with sets `I 0, …, I (k − 1)`, independent in `M ／ C`, whose union
is `N \ C` and one of which does not span `K \ C` in `M ／ C`. (Edmonds, *Lehman's switching game
and a theorem of Tutte and Nash-Williams*, Theorem 5, pp. 76–77, with its proof; Edmonds writes
`M × A` for the contraction to the set `A`, our `M ／ (M.E \ A)`, and asks for a partition of
`N ∩ A` into `k` independent sets, which is the same condition, since shrinking the sets keeps
them independent and keeps the one that does not span `K \ C` from spanning it.)

**Checks.**
- `k = 0`: both sides hold (the empty family; no index `i`).
- `N ⊆ M.E` is needed: if `M` is the free matroid on `{a}`, `N = {x}` with `x ∉ M.E`, `K = {a}`
  and `k = 1`, no subset of `N` spans `a`, and no family of independent sets has union
  `N \ C ∋ x`, so the right side holds and the left side fails.
- `K` need not lie in the ground set: if `K ⊄ M.E`, no closure contains `K`, so the left side
  fails for `k ≥ 1`, and `C = M.E` with every `I i = ∅` is a certificate (the union is
  `N \ M.E = ∅`, and `K \ M.E` is not inside the empty ground set of `M ／ M.E`).
- On the matroid with one element `a`, independent, and `N = K = {a}`, `k = 2`: the left side
  fails (two disjoint subsets of `{a}`, one of them empty, whose closure misses `a`), and
  `C = ∅`, `I 0 = {a}`, `I 1 = ∅` is a certificate.
- On two parallel elements `a`, `b` (rank one, no loops), `N = {a, b}`, `K = {a}`, `k = 2`: the
  sets `{a}` and `{b}` have the closure `{a, b}`.

*Needs:* MatroidOptimization 3.3 (the rank formula of the union theorem) and 3.4 (the covering
form: the ground set is a union of `k` independent sets if and only if `|T| ≤ k r(T)` for every
`T`); Mathlib `Matroid.restrict`, `Matroid.restrict_eRk_eq`, `Matroid.contract_closure_eq`,
`Matroid.contract_loops_eq`, `Matroid.IsBasis.contract_indep_iff`,
`Matroid.IsNonloop.contractElem_indep_iff`, `Matroid.Indep.insert_indep_iff`,
`Matroid.IsBasis.isBasis_closure_right`, `Matroid.IsBasis.closure_eq_closure`,
`Matroid.closure_union_closure_right_eq`, `Matroid.exists_isBasis`,
`Matroid.IsBasis.encard_eq_eRk`. (Proved here, following Edmonds.)

Route. For `k = 0` both sides hold; let `k ≥ 1`. If `K ⊄ M.E`, both sides fail, as in the
Checks; let `K ⊆ M.E`. Write `r` for the rank of `M`.

*Left implies right.* Let `F` be the common closure of the `A i`, so `K ⊆ F`, and let `C`, `I`
be a certificate, with `I j` not spanning `K \ C`. In `M ／ C`, with rank `r'`, the closure of
`A i \ C` is `M.closure (A i ∪ C) \ C ⊇ F \ C` (`contract_closure_eq`), so the set `A i \ C`,
which lies in `F' = F \ C`, spans `F'` and has at least `r'(F')` elements; these sets are
disjoint subsets of `N ∩ F'`, so `|N ∩ F'| ≥ k r'(F')`. On the other hand `N ∩ F'` is the union of
the sets `I j ∩ F'`, each independent in `M ／ C` with at most `r'(F')` elements, and the one that
does not span `K \ C ⊆ F'` does not span `F'`, so it has fewer than `r'(F')` elements. Hence
`|N ∩ F'| < k r'(F')`, a contradiction.

*Right implies left.* Assume no certificate exists.

1. Among the subsets `A ⊆ N` with `|A| = k r(A)` and `|A'| ≤ k r(A')` for every `A' ⊆ A` (the
   empty set is one), choose `A₀` maximal for inclusion, and let `F = M.closure A₀`. The covering
   theorem (MatroidOptimization 3.4) for `M ↾ A₀` writes `A₀` as a union of `k` independent sets;
   each has at most `r(A₀)` elements and together they cover `k r(A₀)` elements, so they are
   pairwise disjoint and each, `I₀ i`, is a basis of `A₀`, hence of `F`.
2. Let `M' = M ／ F`, of rank `r'`, and `N' = N \ F`. There is no nonempty `A₁ ⊆ N'` with
   `|A₁| = k r'(A₁)` and `|A| ≤ k r'(A)` for all `A ⊆ A₁`: the covering theorem for `M' ↾ A₁`
   would give pairwise disjoint bases `I₁ i` of `A₁` in `M'`, and then the sets `I₀ i ∪ I₁ i` are
   independent in `M` (`IsBasis.contract_indep_iff`), pairwise disjoint, with union `A₀ ∪ A₁`,
   and each spans `A₀ ∪ A₁` (it spans `F` and `A₁ ⊆ M.closure (I₁ i ∪ F)`); so each is a basis of
   `A₀ ∪ A₁`, `|A₀ ∪ A₁| = k r(A₀ ∪ A₁)`, and every `A ⊆ A₀ ∪ A₁` has
   `|A| = ∑ i, |A ∩ (I₀ i ∪ I₁ i)| ≤ k r(A)`, against the maximality of `A₀`.
3. Every nonempty `A ⊆ N'` has `|A| < k r'(A)`. The matroid `M'` has no loops, since its loops
   are `M.closure F \ F = ∅` (`contract_loops_eq`). Suppose some nonempty `A ⊆ N'` has
   `|A| ≥ k r'(A)` and take one, `A₂`, minimal for inclusion. Every proper nonempty subset `A` of
   `A₂` has `|A| < k r'(A)`, so `|A₂| = k r'(A₂)` would make `A₂` a set excluded by step 2;
   hence `|A₂| > k r'(A₂) ≥ k` (`A₂` holds a nonloop), so `A₂` has at least two elements, and
   removing one leaves a nonempty `A₃` with `|A₃| = |A₂| − 1 ≥ k r'(A₂) ≥ k r'(A₃)`, against
   minimality.
4. `K ⊆ F`. Otherwise take `g ∈ K \ F`, an element of the ground set of `M'` and a nonloop. For
   every `T ⊆ N'`, `(M' ／ {g}).eRk T ≥ r'(T) − 1`: take a basis `J` of `T` in `M'`; if `g` is not
   in its closure, `J` is independent in `M' ／ {g}` (`contractElem_indep_iff`,
   `Indep.insert_indep_iff`); otherwise extend `{g}` to a basis of `insert g J`, which has `|J|`
   elements, and drop `g`. Apply the union theorem (MatroidOptimization 3.3) to the family over
   `Fin k` with member `0` equal to `M' ／ {g}` and the others `M'`, on `X = N'`. By step 3 the
   rank terms at every nonempty `T ⊆ N'` add up to at least `k r'(T) − 1 ≥ |T|`, and at `T = ∅`
   to `0`; as in 1.1 the union of the sets given by the theorem is `N'`. Its member `0` is
   independent in `M'` and does not span `g` (`contractElem_indep_iff`). With `C = F`, these sets
   form a certificate, which does not exist.

So `K ⊆ F`, and the sets `I₀ i` of step 1 are pairwise disjoint subsets of `N` with the common
closure `F ⊇ K`.

### 2.2 Lehman's theorem

Prove `shortWins_iff`: let `M` be a finite matroid, `N` a finite set and `K` a set. Short wins the
switching game on `N` whose goal is to span `K`, Cut moving first, if and only if there are
disjoint sets `A, B ⊆ N` with `M.closure A = M.closure B` and `K ⊆ M.closure A`. (Edmonds,
Theorem 3, p. 75, with the strategy for Short on p. 75 and, through Theorems 4 and 5, the
strategy for Cut on pp. 75–76; Lehman's theorem, as Edmonds states it for the game
`L(M, N, K)`. Neither `N` nor `K` need lie in the ground set here; elements outside it play no
part.)

Together with 2.1 for `k = 2`, this says that Cut wins, for `N, K ⊆ M.E`, exactly when some
contraction `M ／ C` lets `N \ C` be covered by two independent sets one of which does not span
`K \ C` (Edmonds, Theorem 4, p. 75).

**Checks.**
- `N = K = M.E`: two disjoint sets with closure `M.E` contain two disjoint bases, so Short wins
  exactly when `M` has two disjoint bases. The uniform matroid of rank two on four elements: Short
  wins. Rank two on three elements: Cut wins. One independent element: Cut tags it and wins.
- `K = ∅`: Short wins every play, and `A = B = ∅` is a witness.
- If `K` is not contained in `M.E`, no set spans `K`: Short loses and no witness exists.

*Needs:* 2.0; 2.1 (for `k = 2`); Mathlib `Matroid.IsBase.exchange`, `Matroid.isBase_restrict_iff`,
`Matroid.IsBasis.isBasis_closure_right`, `Matroid.exists_isBasis`, `Matroid.closure_inter_ground`,
`Matroid.closure_subset_ground`, `Matroid.IsBasis.contract_indep_iff`,
`Matroid.contract_closure_eq`, `Matroid.contract_loops_eq`, `Matroid.Indep.fundCircuit_isCircuit`,
`Matroid.Indep.mem_fundCircuit_iff`, `Matroid.fundCircuit_subset_insert`,
`Matroid.singleton_isCircuit`. (Proved here, following Edmonds.)

Route. Positions are written `(U, S)`; every position reached from `(N, ∅)` has `U` and `S`
disjoint, and the elements tagged by Cut are those of `N` outside `U ∪ S`. Two facts about the
definition are used, both by induction on `|U|`: if the goal holds for every set, Short wins from
every position; if it fails for every set, she wins from none.

*Reductions.* If `K ⊄ M.E` no set spans `K`, so both sides fail. Let `K ⊆ M.E`. Intersecting `A`
and `B` with `M.E` changes no closure (`closure_inter_ground`), so the right side holds for `N`
if and only if it holds with `A, B ⊆ N ∩ M.E`.

*Short's strategy.* Let `A`, `B` be as on the right, `A, B ⊆ M.E`, and `F = M.closure A`. A basis
of `A` is a basis of `F` (`IsBasis.isBasis_closure_right`), that is, a base of `M ↾ F`
(`isBase_restrict_iff`); choose such bases `X ⊆ A` and `Y ⊆ B`. Claim: from a position `(U, S)`
with Cut to move, if there are bases `X`, `Y` of `M ↾ F` with `X ∪ Y ⊆ U ∪ S` and `X ∩ Y ⊆ S`,
then Short wins. If `U = ∅`, then `X ⊆ S`, so `M.closure S ⊇ F ⊇ K`. Otherwise let Cut tag
`e ∈ U`. If no element is left, `e` lies in at most one of `X`, `Y`, the other lies in `S`, and
`S` spans `K`. Otherwise Short answers as follows and the claim applies to the new position by
induction.
- If `e ∉ X ∪ Y`, Short tags any untagged element; `X`, `Y` still serve.
- If `e ∈ X \ Y` (the case `e ∈ Y \ X` is symmetric), base exchange in `M ↾ F` (`IsBase.exchange`)
  gives `f ∈ Y \ X` with `X' = insert f (X \ {e})` a base. Short tags `f` if it is untagged, and
  any untagged element if `f ∈ S`. Then `X' ∪ Y` avoids `e` and lies in the untagged elements and
  Short's, and `X' ∩ Y ⊆ (X ∩ Y) ∪ {f}` lies in Short's new set.

At the start `X ∪ Y ⊆ N` and `X ∩ Y = ∅`, so Short wins.

*Cut's strategy.* Suppose the right side fails. By 2.1 for `N ∩ M.E`, `K` and `k = 2`, there are
`C ⊆ M.E` and sets `I 0`, `I 1`, independent in `M ／ C`, with union `(N ∩ M.E) \ C`, one of
which, say `I 1`, does not span `K \ C`; replace `I 0` by `I 0 \ I 1`. Claim: from a position
`(U, S)` with Short to move, Short loses if there are `D` with `C ⊆ D ⊆ M.E` and `S ∩ M.E ⊆ D`,
and disjoint sets `J 0`, `J 1`, independent in `M ／ D`, with union `(U ∩ M.E) \ D`, neither spanning
`K \ D` in `M ／ D`, that is, `K ⊄ M.closure (J i ∪ D)` for both `i`. Two facts are used:
- *(C)* If `J` is independent and `g` is a nonloop with `g ∈ M.closure J`, then `g ∉ J` gives
  some `x ∈ J` with `g ∉ M.closure (J \ {x})`: the fundamental circuit of `g` in `J` is a circuit
  (`Indep.fundCircuit_isCircuit`) other than `{g}` (`singleton_isCircuit`), inside `insert g J`;
  for `x` in it other than `g`, `insert g J \ {x}` is independent
  (`Indep.mem_fundCircuit_iff`). If `g ∈ J`, take `x = g`.
- Removing elements from `J 0` and `J 1` keeps them independent, disjoint and from spanning.

If `U = ∅`, then `J 0 = ∅`, so `K ⊄ M.closure D ⊇ M.closure S`, and Short has lost. Otherwise let
Short tag `e ∈ U`; Cut answers as follows, the claim applies to the new position by induction,
and if no element is left after Short's move the position is lost for Short by the same argument
with the new `D` and `J i = ∅`.
- If `e ∉ J 0 ∪ J 1` (so `e ∉ M.E` or `e ∈ D`), keep `D`; Cut tags any untagged element and
  removes it from `J 0` and `J 1`.
- If `e ∈ J 0` (the case `e ∈ J 1` is symmetric), put `D' = insert e D`. Then `J 0 \ {e}` is
  independent in `M ／ D'` and its closure with `D'` is that of `J 0` with `D`, so it does not
  span. If `e ∉ M.closure (J 1 ∪ D)`, then `J 1` is independent in `M ／ D'`
  (`IsBasis.contract_indep_iff`, with a basis of `D` and `e` added to it). Take
  `g ∈ K \ M.closure (J 0 ∪ D)`; then `g ∉ D'` and `g` is a nonloop of `M ／ D'`
  (`contract_loops_eq`). If `g` is in the closure of `J 1` in `M ／ D'`, Cut tags the element `x`
  given by (C); otherwise she tags any untagged element; in both cases she removes it from the
  sets `J i`. If `e ∈ M.closure (J 1 ∪ D)`, then for a basis `B` of `D` the set
  `J 1 ∪ B ∪ {e}` has rank `|J 1| + |B|`; a basis of it containing the independent set
  `insert e B` misses exactly one element `x` of `J 1`, so `J 1 \ {x}` is independent in
  `M ／ D'`, and its closure with `D'` lies in `M.closure (J 1 ∪ D)`, which does not contain `K`.
  Cut tags `x`.

At the start Cut moves from `(N, ∅)` with `D = C`: she takes `g ∈ K \ C` outside the closure of
`I 1` in `M ／ C`, a nonloop of `M ／ C`, and tags the element given by (C) for `I 0` and `g`, or
any element if `g` is not in the closure of `I 0` (if `N = ∅`, Short has `S = ∅` and
`K ⊄ M.closure C`). The resulting position satisfies the claim, so Short loses.

### Examples

On the cycle matroid of the complete graph on a nonempty vertex type, with `N` the edges of `G`
and `K` all pairs of distinct vertices, the game is the spanning switching game of 3.1; with `K`
the single pair `s(s, t)`, `s ≠ t`, it is Shannon's game of 3.2.

### Dependencies

2.0; 2.1 for 2.2; MatroidOptimization 3.3 and 3.4 for 2.1; Mathlib's bases, closures,
contractions and fundamental circuits.

## Layer 3: Shannon's switching game on a graph

### 3.1 The spanning game

Prove `shortWins_connected_iff`: on a finite simple graph `G`, Short wins the switching game on
the edges of `G` whose goal is a connected spanning subgraph, Cut moving first, if and only if `G`
has two edge-disjoint spanning trees. (Bérczi-Kovács and Frank, Theorem 7.1 (A), p. 16, for
connected graphs with at least three vertices; here every finite simple graph, the empty one
included.)

For nonempty `V`, by the Nash-Williams–Tutte theorem the condition says that for every partition of `V` into `q`
parts at least `2 (q − 1)` edges join different parts, and Cut wins exactly when some partition
has fewer (Bérczi-Kovács and Frank, Theorem 7.1 (B), p. 16).

**Checks.**
- `K₄`: Short wins; the paths `0–1–2–3` and `1–3–0–2` are disjoint spanning trees.
- The five-cycle: Cut wins; two spanning trees need eight edges.
- One vertex: Short wins (her empty set is connected; both trees are empty). Two vertices and one
  edge: Cut tags it and wins. The empty vertex type: Short loses and there is no spanning tree.

*Needs:* 2.2; TuttePolynomialAndArrangements 4.1 (the cycle matroid of the complete graph and its
rank formula); fact (B) of the route of 1.1, proved inline again below; Mathlib
`SimpleGraph.Connected.exists_isTree_le`. (Proved here.)

Route. If `V` is empty, no set of edges is connected, so Short loses, and there is no tree. Let `V`
be nonempty and let `M` be a cycle matroid of the complete graph `⊤` (TuttePolynomial 4.1), with
ground set `K` the set of all pairs `s(x, y)`, `x ≠ y`. For `S ⊆ G.edgeSet`, the subgraph of `S`
is connected exactly when every pair of vertices is joined in `S`, that is, by fact (B) (for a
basis `J` of `S`, `s(x, y) ∈ M.closure S` iff `r(insert s(x, y) J) = r(J)` iff
`c(insert s(x, y) J) = c(J)` iff `x`, `y` are joined in `J`, iff they are joined in `S`), exactly
when `K ⊆ M.closure S`. Two goals that agree on all subsets of `N` give the same outcome, by
induction on `|U|`, so Short wins this game exactly when she wins the game of 2.2 on
`N = G.edgeFinset` with goal to span `K`. By 2.2 this holds exactly when there are disjoint
`A, B ⊆ G.edgeSet` with `M.closure A = M.closure B ⊇ K`, that is, with both subgraphs connected;
spanning trees inside them (`Connected.exists_isTree_le`) are disjoint. Conversely two disjoint
spanning trees are connected, so their closures contain `K` and both equal `M.E = K`.

### 3.2 Shannon's game between two terminals

Prove `shortWins_reachable_iff`: on a finite simple graph `G` with vertices `s` and `t`, Short wins
the switching game on the edges of `G` whose goal is a path from `s` to `t`, Cut moving first, if
and only if there are a set `U` of vertices containing `s` and `t` and disjoint sets `T₁`, `T₂` of
edges of `G` whose subgraphs induced on `U` are trees. (Bérczi-Kovács and Frank, Theorem 7.2 (A),
p. 16; Edmonds, §2.3, p. 75, which states it as two edge-disjoint trees with the same vertex
set containing the terminals.)

**Checks.**
- `s = t`: Short wins every play, and `U = {s}` with `T₁ = T₂ = ∅` is a witness.
- One edge `st`: Cut tags it and wins; a set `U ∋ s, t` would need two disjoint trees on `{s, t}`.
- The triangle with `s`, `t` two of its vertices: Cut tags `st`, and after Short's reply the last
  edge of the other path. `K₄`: Short wins with `U` all four vertices.
- The four-cycle with `s`, `t` opposite: Cut wins.

*Needs:* 2.2; TuttePolynomialAndArrangements 4.1; fact (B) of the route of 1.1, as in 3.1;
Mathlib `SimpleGraph.Connected.exists_isTree_le`, `SimpleGraph.induce`. (Proved here.)

Route. If `s = t`, the goal holds for every set, so Short wins, and `U = {s}`, `T₁ = T₂ = ∅` is a
witness. Let `s ≠ t`, `M` the cycle matroid of `⊤` and `K = {s(s, t)}`. By fact (B), for
`S ⊆ G.edgeSet`, `s` and `t` are joined in `S` exactly when `S` spans `K`, so, as in 3.1, Short
wins exactly when 2.2 gives disjoint `A, B ⊆ G.edgeSet` with `M.closure A = M.closure B ∋ s(s, t)`.
By fact (B) the closure of a set of edges is the set of pairs joined in it, so `A` and `B` have
the same components on the vertices they touch; let `U` be the component of `s` in the subgraph
of `A`, which contains `t` and is also the component of `s` in that of `B`. The subgraphs of `A`
and `B` induced on `U` are connected and contain trees on `U`; their edge sets, inside `A` and
`B`, are disjoint. Conversely, given `U`, `T₁`, `T₂`, keep only the edges of each `T i` with both
ends in `U`: then the closure of each is the set of pairs inside `U`, both closures are equal and
contain `s(s, t)`, and 2.2 applies.

### Examples

The spanning game on `K₄` and the game between two adjacent vertices of `K₄` are won by Short; on
the five-cycle and on the four-cycle between opposite vertices Cut wins.

### Dependencies

2.2; TuttePolynomialAndArrangements 4.1.

## Layer 4: braced grids

### 4.0 Definitions

Define `infFlexes p bar` (a submodule of `ι → ℝ × ℝ`), `IsInfRigid p bar`, `gridPoint m n`,
`IsGridBar m n B` and `braceGraph B` as in the conventions.

### 4.1 The Bolker–Crapo theorem

Prove, for every `m`, `n` and every set `B` of squares:

- `finrank_infFlexes_grid`: the flexes of the braced grid form a space of dimension
  `2 + c`, where `c` is the number of connected components of `braceGraph B`;
- `isInfRigid_grid_iff`: if `m + n ≥ 1`, the braced grid is infinitesimally rigid if and only if
  `braceGraph B` is connected.

(Power, *Non-Euclidean braced grids*, §2: Lemmas 2.2 and 2.3 and the proof of the Bolker–Crapo
theorem, pp. 4–5, for the rigidity criterion on grids with `m, n ≥ 1`; the dimension `m + n + 2`
of the flexes of the unbraced grid is stated in §2.1, p. 3. Power does not state the dimension
formula `2 + c`; it is proved here by the route below, which follows his sheer map `σ` and
Lemma 2.3 (i). The rigidity criterion is due to Bolker and Crapo, 1977.)

**Checks.**
- The unbraced grid: the bracing graph has `m + n` isolated vertices and the flexes have dimension
  `m + n + 2`.
- One square, braced: dimension `3`, rigid. The `2 × 2` grid braced at `(0, 0)`, `(0, 1)`,
  `(1, 0)`: the bracing graph is a tree on four vertices, rigid with three braces. Braced at
  `(0, 0)` and `(1, 1)`: two components, dimension `4`, not rigid.
- A rigid bracing has at least `m + n − 1` braces, the edges of a spanning tree of the bracing
  graph; `3` for the `2 × 2` grid.
- `m = n = 0`: one joint, every flex is a translation (dimension `2 = 2 + 0`), so the framework is
  rigid, while the bracing graph on the empty type is not connected; this is why `m + n ≥ 1` is
  assumed. `m = 0`, `n = 2`: three joints on a line, dimension `4`, not rigid, and two components.

*Needs:* Mathlib `Submodule`, `Module.finrank`, `LinearMap.finrank_range_add_finrank_ker`,
`SimpleGraph.fromRel`, `SimpleGraph.ConnectedComponent`. (Proved here.)

Route. A horizontal bar joins `(a, b)` and `(a + 1, b)`, whose difference is `(−1, 0)`, so a flex
has the same first coordinate at both ends; along each horizontal line it is constant, `h b`.
Likewise the second coordinate is `v a` along each vertical line. So the flexes of the unbraced
grid are the families `u (a, b) = (h b, v a)`, a space of dimension `m + n + 2`. The brace of the
square `(i, j)` joins `(i, j)` and `(i + 1, j + 1)` and gives
`(h (j + 1) − h j) + (v (i + 1) − v i) = 0`. The linear map that sends `(h, v)` to the function
`f` on `Fin m ⊕ Fin n` with `f (inl i) = v (i + 1) − v i` and `f (inr j) = h j − h (j + 1)` is
onto, and its kernel, the pairs of constants, has dimension `2`. A pair `(h, v)` is a flex of the
braced grid exactly when `f (inl i) = f (inr j)` for every braced `(i, j)`, that is, when `f` is
constant on every connected component of `braceGraph B`; these functions form a space of
dimension `c`. So the flexes form a space of dimension `2 + c`. A trivial flex has `h b = a − ω b`
and `v a' = b + ω a'`, so its `f` is the constant `ω`; conversely a flex whose `f` is a constant
`ω` differs from the rotation with speed `ω` by a pair of constants, a translation. If
`braceGraph B` is connected, every flex has constant `f` and is trivial. If `m + n ≥ 1` and the
graph is not connected, it has at least two components, and a function `f` taking different
values on two of them lifts to a flex that is not trivial.

### Examples

The braced `2 × 2` grids above; a `1 × n` strip is rigid exactly when all its `n` squares are
braced.

### Dependencies

Mathlib's linear algebra and connected components of simple graphs; no other layer.

## Scope and ownership

**Owned here:** the forest count after adding one edge (1.1), the switching game on a finite set
with a goal and its outcome (2.0), Edmonds' cospanning-set theorem (2.1), Lehman's theorem for
matroids (2.2) and its two graph forms (3.1, 3.2), and the infinitesimal flexes, rigidity and
bracing graph of braced grids with the Bolker–Crapo theorem (4.0, 4.1).

**Used from roadmaps on main.** MatroidOptimization owns the matroid union theorem with its rank
formula (its 3.3) and the packing and covering theorems (its 3.4); Edmonds' covering theorem, his
Theorem 1, is its 3.4, and his Theorem 2, the packing of `k` spanning sets, is its 3.4 as well.
TuttePolynomialAndArrangements owns the cycle matroid of a simple graph and the rank formula
`r(A) + c(A) = n` (its 4.1). Neither is restated. MatroidOptimization, GraphConnectivityAndFlows
and SpanningTreesAndShortestPaths list the Nash-Williams–Tutte theorems on disjoint spanning trees
as outside their scope.

**Not targets here.** The Nash-Williams–Tutte tree-packing theorem (a graph on a nonempty vertex set has `k` edge-disjoint
spanning trees if and only if every partition into `q` parts has at least `k (q − 1)` crossing
edges), Nash-Williams' covering theorem (the edges split into `k` forests if and only if
`i(X) ≤ k (|X| − 1)` for every nonempty `X`) and the consequence that a `2k`-edge-connected graph
has `k` edge-disjoint spanning trees are proved, for finite simple graphs, in the LeanPool library
(below); the partition form quoted in 3.1 is that theorem. Laman's theorem itself (a graph is
generically minimally rigid in the plane if and only if it has `2|V| − 3` edges and satisfies the
count of 1.1 for `k = 2`) is not treated: 1.1 is its combinatorial side only. Also outside: the
switching game with Short moving first, the graph form of Cut's certificate (Bérczi-Kovács and
Frank, Theorem 7.2 (B)), Gale's game Bridg-it, strategies as objects (the outcome of 2.0 is the
backward-induction value), algorithms for finding the trees or the strategies, braced grids in
three dimensions or with other norms, and finite or infinite frameworks beyond the grids of
Layer 4.

**Prior formalization.** The LeanPool library (`LeanPool/lean-pool`, Apache-2.0, commit
`c948577d`) proves, without `sorry`, in `LeanPool/NashWilliamsTutte/Theorems.lean` by Juan Pablo
Traverso Gianini: `NashWilliamsTutte.tree_packing` (tree packing, partitions given as maps
`V → V`), `NashWilliamsTutte.arboricity` (covering by `k` forests) and
`NashWilliamsTutte.exists_trees_of_isEdgeConnected` (the `2k`-edge-connected case), for finite
simple graphs with Mathlib's `IsTree` and `IsAcyclic`; none of the statements of this roadmap is
among them. The atlas-lean collection (`facebookresearch/atlas-lean`, commit `f99a5a5dc`) proves
Nash-Williams' covering theorem as `nash_williams_arboricity` in
`MathlibExt/Combinatorics/SimpleGraph/NashWilliams.lean` (the same statement appears in
`Lemma/Finset/SimpleGraph/NashWilliams.lean` of `math-proof/lemma`), and Edmonds' partition
theorem for a matroid whose ground set is a whole finite type as `edmonds_matroid_partition` in
`MathlibExt/Combinatorics/Matroid/MatroidPartition.lean`. The cslib-frontier collection
(`cslib-community/cslib-frontier`, commit `2fa0fb67`) proves Edmonds' matroid union and
base-packing theorems in `CslibFrontier/Algorithms/Lean/Matroid/Union.lean` by Samuel
Schlesinger, the statements this roadmap takes from MatroidOptimization. None of these
collections, Mathlib or Tau Ceti develops the switching game, Laman's count or braced grids.

## Exact supplier contracts

### From Mathlib

- Matroids (`Mathlib/Combinatorics/Matroid/`): `Matroid.closure`, `Matroid.closure_subset_ground`,
  `Matroid.closure_inter_ground`, `Matroid.closure_union_closure_right_eq`, `Matroid.restrict`
  with `Matroid.restrict_eRk_eq` (`X ⊆ R`) and `Matroid.isBase_restrict_iff` (`X ⊆ M.E`),
  `Matroid.contract` (notation `／`) with `Matroid.contract_closure_eq`,
  `Matroid.contract_loops_eq`, `Matroid.IsBasis.contract_indep_iff` and
  `Matroid.IsNonloop.contractElem_indep_iff`, `Matroid.Indep.insert_indep_iff`,
  `Matroid.Indep.mem_closure_iff`, `Matroid.Indep.subset`, `Matroid.Indep.eRk_eq_encard`,
  `Matroid.exists_isBasis` (`X ⊆ M.E`), `Matroid.IsBasis.encard_eq_eRk`,
  `Matroid.IsBasis.isBasis_closure_right`, `Matroid.IsBasis.closure_eq_closure`,
  `Matroid.IsBase.exchange`, `Matroid.fundCircuit` with `Matroid.Indep.fundCircuit_isCircuit`
  (`e ∈ M.closure I`, `e ∉ I`), `Matroid.Indep.mem_fundCircuit_iff` (same hypotheses) and
  `Matroid.fundCircuit_subset_insert`, `Matroid.singleton_isCircuit`.
- Graphs: `SimpleGraph.fromEdgeSet`, `SimpleGraph.fromRel`, `SimpleGraph.IsAcyclic`,
  `SimpleGraph.IsTree`, `SimpleGraph.Reachable`, `SimpleGraph.Connected`,
  `SimpleGraph.ConnectedComponent`, `SimpleGraph.induce`, `SimpleGraph.Connected.exists_isTree_le`,
  `Finset.sym2` with `Finset.mem_sym2_iff`.
- Linear algebra: `Submodule`, `Module.finrank`, `LinearMap.finrank_range_add_finrank_ker`
  (finite-dimensional domain).

### From Tau Ceti

Nothing is used.

### From TauCetiRoadmap.MatroidOptimization

- 3.3 `exists_iUnion_indep_encard_eq`: for a family `M : ι → Matroid α` over a `Fintype ι` and a
  finite set `X`, there are sets `I i ⊆ X` independent in `M i` and `T ⊆ X` with
  `(⋃ i, I i).encard = (X \ T).encard + ∑ i, (M i).eRk T`.
- 3.4 `exists_iUnion_indep_eq_ground_iff`: for `M` with `[M.Finite]` and `k : ℕ`, the ground set
  is the union of `k` independent sets if and only if `T.encard ≤ k * M.eRk T` for every
  `T ⊆ M.E`.

### From TauCetiRoadmap.TuttePolynomialAndArrangements

- 4.1 `IsGraphicMatroid M G` (ground set `G.edgeSet`, independent sets the subsets of `G.edgeSet`
  whose subgraph is acyclic) and `numComponents A`, the number of connected components of
  `SimpleGraph.fromEdgeSet A` on all of `V`.
- 4.1 `exists_isGraphicMatroid`: every simple graph has a cycle matroid.
- 4.1 `IsGraphicMatroid.eRk_add_numComponents`: for finite `V` and `A ⊆ G.edgeSet`,
  `M.eRk A + numComponents A = Fintype.card V`.

## References

- E. Bérczi-Kovács and A. Frank, *How to see the forest despite the trees*, arXiv:2510.23614v2
  (2026): Theorems 1.2–1.4, the definition of forest-sparse graphs and (1.5) on p. 4, Theorems 7.1
  and 7.2 on pp. 16–17.
- J. Edmonds, *Lehman's switching game and a theorem of Tutte and Nash-Williams*, J. Res. Nat. Bur.
  Standards 69B (1965), 73–77: Theorems 2–5, pp. 74–77.
- J. Edmonds, *Minimum partition of a matroid into independent subsets*, J. Res. Nat. Bur.
  Standards 69B (1965), 67–72: Theorem 1, the covering theorem, cited by the previous paper.
- S. Power, *Non-Euclidean braced grids*, arXiv:2009.03150v2 (2020): §2, Lemmas 2.2 and 2.3 and
  the proof of the Bolker–Crapo theorem, pp. 3–5.
- E. D. Bolker and H. Crapo, *How to brace a one-story building*, Environment and Planning B 4
  (1977), 125–152 (attribution, as cited by Power).
- A. Lehman, *A solution of the Shannon switching game*, J. SIAM 12 (1964), 687–725
  (attribution, as cited by Edmonds and by Bérczi-Kovács and Frank).
- G. Laman, *On graphs and rigidity of plane skeletal structures*, J. Engineering Mathematics 4
  (1970), 331–340 (attribution, as cited by Bérczi-Kovács and Frank).
