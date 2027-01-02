# Roadmap: domination in graphs

**Summary.** A set `S` of vertices of a graph dominates it when every vertex lies in `S` or has a
neighbour in `S`. This roadmap builds the classical theory of dominating sets for Mathlib's simple
graphs: minimal dominating sets and private neighbours, the parameters of the domination chain,
upper bounds for the domination number, and total domination. The set-level results hold for every
graph; the parameters are defined for finite graphs on `n` vertices.

The main results are these.

- *Minimal dominating sets.* A dominating set is minimal exactly when each of its vertices has a
  private neighbour: a vertex of its closed neighbourhood dominated by no other vertex of the set.
  In a graph without isolated vertices the complement of a minimal dominating set dominates, so
  the domination number `γ` is at most `n / 2`.
- *The domination chain.* With `ir` and `IR` the least size of a maximal irredundant set and the
  largest size of an irredundant set, `i` the least size of an independent dominating set, `α` the
  independence number and `Γ` the largest size of a minimal dominating set,
  `ir ≤ γ ≤ i ≤ α ≤ Γ ≤ IR` for every finite graph. In a graph with no induced claw `K₁,₃`,
  `i = γ` (Allan and Laskar).
- *Upper bounds.* `γ(G) + γ(Gᶜ) ≤ n + 1` for every finite graph (Jaeger and Payan). With `δ` the
  minimum degree, `γ ≤ n (1 + log (δ + 1)) / (δ + 1)`. With `Δ` the maximum degree,
  `γ ≤ H_{Δ+1} ∑ᵥ x(v)` for every fractional dominating function `x`, `H_k` the harmonic number.
- *Total domination.* Without isolated vertices the total domination number satisfies
  `γ ≤ γₜ ≤ 2γ`, and a connected graph on `n ≥ 3` vertices has `γₜ ≤ 2n/3` (Cockayne, Dawes and
  Hedetniemi).

The harmonic bound runs a greedy cover of the closed neighbourhoods through the greedy set-cover
bound of ApproximationGuarantees. The independence number is Mathlib's.

Layer 1 treats dominating, independent and irredundant sets; Layer 2 the domination chain and
claw-free graphs; Layer 3 bounds for the domination number; Layer 4 total domination.

## Conventions

- **Graphs.** `G : SimpleGraph V`. Results about sets of vertices hold for every vertex type; the
  parameters assume `[Fintype V]` and `n = Fintype.card V`. Degrees are Mathlib's `degree`,
  `minDegree` and `maxDegree`, the last two `0` on the empty vertex type. "No isolated vertices"
  is the hypothesis `∀ v, ∃ w, G.Adj v w`. `Gᶜ` is the complement graph.
- **Closed neighbourhoods.** `closedNbhd G v` is the set of `w` with `v = w` or `G.Adj v w`. A
  set `S` dominates `G` (`IsDominating G S`) when every vertex lies in `closedNbhd G v` for some
  `v ∈ S`. A vertex `w` is a private neighbour of `v ∈ S` with respect to `S`
  (`IsPrivateNeighbor G S v w`) when `w ∈ closedNbhd G v` and `w ∉ closedNbhd G u` for every
  `u ∈ S` with `u ≠ v`; `v` may be its own private neighbour. `S` is irredundant
  (`IsIrredundant G S`) when each of its vertices has a private neighbour.
- **Minimal and maximal.** Mathlib's `Minimal` and `Maximal` for the inclusion order on `Set V`.
  An independent set is Mathlib's `G.IsIndepSet`.
- **Parameters.** For finite `V` each parameter is an infimum or a supremum in `ℕ` of the sizes of
  finsets: `domNum` (`γ`, dominating), `indepDomNum` (`i`, independent and dominating),
  `irNum` (`ir`, maximal irredundant), `upperDomNum` (`Γ`, minimal dominating), `upperIrNum` (`IR`,
  irredundant) and `totalDomNum` (`γₜ`, total dominating). The first five families are never
  empty (`Finset.univ` dominates; a maximal independent set and a maximal irredundant set exist).
  The total dominating finsets form an empty family exactly when `G` has an isolated vertex, and
  then `totalDomNum G = 0`; every statement about `γₜ` excludes isolated vertices. `α` is Mathlib's
  `G.indepNum`.
- **Claws.** `G` is claw-free when `starGraph (0 : Fin 4)`, the star `K₁,₃`, is not an induced
  subgraph: `¬ (starGraph (0 : Fin 4)).IsIndContained G`.
- **Fractional dominating functions.** `x : V → ℝ` with `x v ≥ 0` and
  `∑ u with u = v ∨ G.Adj u v, x u ≥ 1` for every `v`. The harmonic number `harmonic k` is
  Mathlib's, `H_k = 1 + 1/2 + … + 1/k`, `H_0 = 0`.

## Layer 1: dominating, independent and irredundant sets

### 1.1 Minimal dominating sets and private neighbours

`minimal_isDominating_iff`: `Minimal (IsDominating G) S ↔ IsDominating G S ∧ IsIrredundant G S`,
for every graph and every set `S`.

**Checks.**
- In `K₁,₃` the three leaves form a minimal dominating set; each leaf is its own private neighbour.
  With "private neighbour" restricted to vertices outside `S`, no leaf would have one and the
  characterization would fail.

Route. If `S` is minimal and `v ∈ S`, the proper subset `S \ {v}` does not dominate: some `w` lies
in no `closedNbhd G u` with `u ∈ S`, `u ≠ v`. As `S` dominates, `w ∈ closedNbhd G v`, so `w` is a
private neighbour of `v`. Conversely, let `S` be dominating and irredundant, `T ⊆ S` dominating and
`v ∈ S`. A private neighbour `w` of `v` lies in `closedNbhd G u` for some `u ∈ T ⊆ S`; privacy
forces `u = v`, so `v ∈ T`. Hence `S ⊆ T`. (Proved here.)

*Needs:* Mathlib `Minimal`.

### 1.2 Complements of minimal dominating sets

- `isDominating_compl_of_minimal`: if `G` has no isolated vertices and `S` is a minimal dominating
  set, then `Sᶜ` dominates `G`.
- `two_mul_domNum_le_card`: if `G` is finite without isolated vertices, `2 * domNum G ≤ n`.

**Checks.**
- The hypothesis is needed: on one vertex `v` the set `{v}` is minimal dominating, its complement
  `∅` dominates nothing, and `2 γ = 2 > 1 = n`.
- `P₃` and `C₆` (`γ = 1` and `2`) show that `γ ≤ n / 2` is not sharp in general; `K₂` attains it.

Route. Vertices outside `S` lie in `Sᶜ`. Let `v ∈ S`. By 1.1 it has a private neighbour `w`. If
`w ≠ v`, then `w ∉ S` (a vertex `w ∈ S` other than `v` lies in its own closed neighbourhood) and
`G.Adj v w`, so `v ∈ closedNbhd G w` with `w ∈ Sᶜ`. If `w = v`, no vertex of `S` other than `v` is
adjacent to `v`; a neighbour `x` of `v`, which exists, is then outside `S`, and
`v ∈ closedNbhd G x`.
For the bound take a dominating finset `D` with `D.card = domNum G`. It is a minimal dominating set:
a proper dominating subset would be a smaller dominating finset. So `Dᶜ` dominates and
`domNum G ≤ n - D.card`, that is `2 * domNum G ≤ n`. (Proved here.)

*Needs:* 1.1; Mathlib `ciInf_le`, `Finset.card_compl`.

### 1.3 Independent dominating sets

`isIndepSet_and_isDominating_iff`: `G.IsIndepSet S ∧ IsDominating G S ↔ Maximal G.IsIndepSet S`,
for every graph and every set `S`.

Route. Let `S` be independent and dominating, and `T ⊇ S` independent. A vertex `x ∈ T \ S` lies in
`closedNbhd G v` for some `v ∈ S`, so `G.Adj v x` with `v, x ∈ T`, impossible; so `T = S`.
Conversely let `S` be a maximal independent set and `x ∉ S`. Then `S ∪ {x}` is not independent, and
as `S` is, `x` is adjacent to some `v ∈ S`; vertices of `S` lie in their own closed neighbourhoods.
(Proved here.)

*Needs:* Mathlib `Maximal`, `SimpleGraph.IsIndepSet`.

### Examples

- In the cycle `C₅` on `0, 1, 2, 3, 4` the set `{0, 2}` is a maximal independent set, hence
  independent and dominating (1.3). The private neighbours of `0` are `0` and `4`, those of `2` are
  `2` and `3`; the vertex `1` lies in both closed neighbourhoods and is private to neither. By 1.1
  the set is minimal dominating.

### Dependencies

Mathlib only.

## Layer 2: the domination chain and claw-free graphs

### 2.1 Minimal dominating sets are maximal irredundant

`maximal_isIrredundant_of_minimal`: every minimal dominating set is a maximal irredundant set, for
every graph.

Route. By 1.1 `S` is irredundant. Let `T ⊇ S` be irredundant and `x ∈ T`. If `x ∉ S`, a private
neighbour `w` of `x` with respect to `T` lies in `closedNbhd G u` for some `u ∈ S ⊆ T`, `u ≠ x`,
which privacy forbids. So `T ⊆ S`. (Proved here.)

*Needs:* 1.1.

### 2.2 The domination chain

`domination_chain`: for every finite graph,
`irNum G ≤ domNum G`, `domNum G ≤ indepDomNum G`, `indepDomNum G ≤ G.indepNum`,
`G.indepNum ≤ upperDomNum G` and `upperDomNum G ≤ upperIrNum G`
(Sun and Hou, Proposition 1.3).

**Checks.**
- `P₃`: `ir = γ = i = 1`, `α = Γ = IR = 2`.
- The double star (adjacent centres `a`, `b`, each with two further leaves, `n = 6`): `ir = γ = 2`
  (`{a, b}`), `i = 3` (`a` and the two leaves of `b`), `α = Γ = IR = 4` (the four leaves).
- With private neighbours restricted to vertices outside the set, the largest "irredundant" set of
  `K₁,₃` has one vertex, while `Γ(K₁,₃) = 3` (the leaves): the closed form of 1.1 is the one for
  which `Γ ≤ IR` holds.

Route. A dominating finset `D` of size `γ` is minimal dominating (1.2), hence maximal irredundant by
2.1, so `irNum G ≤ γ`. An independent dominating finset is dominating, and one exists (below), so
`γ ≤ i`. Let `M` be a maximum independent finset (`SimpleGraph.maximumIndepSet_exists`); it is a
maximal independent set (`SimpleGraph.IsMaximumIndepSet.isMaximalIndepSet`) and `M.card = α`
(`SimpleGraph.maximumIndepSet_card_eq_indepNum`). By 1.3 it is independent and dominating, so
`i ≤ α`. Each vertex of `M` is its own private neighbour, as no other vertex of `M` is adjacent to
it, so `M` is irredundant, hence minimal dominating by 1.1, and `α ≤ Γ`. Every minimal dominating
finset is irredundant by 1.1, so `Γ ≤ IR`. (Sun and Hou take `IR` over maximal irredundant sets;
the number is the same, since a subset of an irredundant set is irredundant.) The suprema are
over finitely many finsets and are attained (`le_ciSup`, `Finite.bddAbove_range`). (Proved here.)

*Needs:* 1.1, 1.2 (the minimality of a smallest dominating finset), 1.3, 2.1; Mathlib
`SimpleGraph.maximumIndepSet_exists`, `SimpleGraph.IsMaximumIndepSet.isMaximalIndepSet`,
`SimpleGraph.maximumIndepSet_card_eq_indepNum`, `ciInf_le`, `le_ciSup`, `ciSup_le'`.

### 2.3 Claw-free graphs

`indepDomNum_eq_domNum_of_clawFree`: if `G` is finite and has no induced `K₁,₃`, then
`indepDomNum G = domNum G` (Allan and Laskar; Davila and Krop, Theorem 1).

**Checks.**
- The double star of 2.2 contains a claw (centre `a`, its two leaves and `b`) and has
  `i = 3 > 2 = γ`.

Route. Among the dominating finsets of size `γ` choose `D` with the fewest edges of `G` joining two
of its vertices. Suppose `u, w ∈ D` are adjacent. `D` is minimal dominating (1.2), so by 1.1 `u` has
a private neighbour; it is not `u`, which lies in `closedNbhd G w`. Let `P` be the set of private
neighbours of `u` other than `u`: each `p ∈ P` is adjacent to `u`, lies outside `D`, and is adjacent
to no vertex of `D` other than `u`. `P` is a clique: two distinct non-adjacent `x, y ∈ P` together
with `u` and `w` would induce `K₁,₃` with centre `u` (`x`, `y`, `w` are distinct, pairwise
non-adjacent and adjacent to `u`). Fix `p ∈ P` and put `D' = (D \ {u}) ∪ {p}`, of size `γ`. It
dominates: `u` is adjacent to `p`; a vertex in the closed neighbourhood of a vertex of `D \ {u}` is
dominated; any other vertex `z` lies in `closedNbhd G u` only, so `z ∈ P` and `z = p` or `z` is
adjacent to `p`. The edges inside `D'` are those inside `D \ {u}`, since `p` has no neighbour there:
fewer than inside `D`, which also contains `uw`. This contradicts the choice of `D`; so `D` is
independent, `i ≤ γ`, and `γ ≤ i` by 2.2. (Proved here.)

*Needs:* 1.1, 1.2, 2.2; Mathlib `SimpleGraph.IsIndContained`, `SimpleGraph.starGraph`,
`Finset.exists_min_image` (the choice of `D`).

### Examples

- `C₆`: `ir = γ = i = 2` (`{0, 3}`), `α = Γ = IR = 3`. Every vertex of a cycle has two
  neighbours, so cycles are claw-free, and `γ = i` as 2.3 asserts.

### Dependencies

Layer 1; Mathlib.

## Layer 3: bounds for the domination number

### 3.1 The sum over a graph and its complement

`domNum_add_domNum_compl_le`: `domNum G + domNum Gᶜ ≤ n + 1` for every finite graph (Jaeger and
Payan; Haynes and Henning, Theorem 2.2 a), stated there for `n ≥ 2`; the route below covers every
`n`).

**Checks.**
- `Kₙ` for `n ≥ 1`: `γ(Kₙ) = 1` and `γ` of the edgeless complement is `n`; equality.
- `C₅`, which is isomorphic to its complement: `2 + 2 ≤ 6`.

Route. For `n = 0` both numbers are `0`. Otherwise let `v` have degree `Δ = G.maxDegree`
(`SimpleGraph.exists_maximal_degree_vertex`). The set of `v` and the `n - Δ - 1` vertices outside
`closedNbhd G v` dominates `G`, so `domNum G ≤ n - Δ`. Let `u` have degree `δ = G.minDegree` in `G`
(`SimpleGraph.exists_minimal_degree_vertex`). The `δ + 1` vertices of `closedNbhd G u` dominate
`Gᶜ`: a vertex `z` outside them satisfies `z ≠ u` and `¬ G.Adj u z`, so `Gᶜ.Adj u z`
(`SimpleGraph.compl_adj`). So `domNum Gᶜ ≤ δ + 1`, and the sum is at most
`n - Δ + δ + 1 ≤ n + 1`, as `δ ≤ Δ` (`SimpleGraph.minDegree_le_maxDegree`). (Proved here.)

*Needs:* Mathlib `SimpleGraph.exists_maximal_degree_vertex`,
`SimpleGraph.exists_minimal_degree_vertex`, `SimpleGraph.minDegree_le_maxDegree`,
`SimpleGraph.card_neighborFinset_eq_degree`, `SimpleGraph.notMem_neighborFinset_self`,
`SimpleGraph.compl_adj`, `Finset.card_compl`, `Finset.card_insert_of_notMem`, `ciInf_le`.

### 3.2 The alteration bound

`domNum_le_alteration`: for every finite graph, with `δ = G.minDegree`,
`(domNum G : ℝ) ≤ n * (1 + Real.log (δ + 1)) / (δ + 1)` (Zhao, Theorem 3.1.1, stated there for
`δ > 1`; the proof below covers every `δ`).

**Checks.**
- The edgeless graph on `n` vertices: `δ = 0`, `γ = n` and the bound is `n`; equality.
- `C₅`: `γ = 2` and the bound is `5 (1 + log 3) / 3 ≈ 3.50`.

Route. Fix `p ∈ [0, 1]` and weight each finset `X` of vertices by
`w X = p ^ X.card * (1 - p) ^ (n - X.card)`. By `Fintype.sum_pow_mul_eq_add_pow` the weights are
nonnegative and sum to `(p + (1 - p)) ^ n = 1`. For a finset `A` the weights of the `X` disjoint
from `A` sum to `(1 - p) ^ A.card`: such `X` are the finsets of the complement of `A`, and the
binomial identity on that complement gives `(1 - p) ^ A.card * 1`. Applied to `A = {v}` this shows
that the weights of the `X` containing `v` sum to `p`, so `∑ X, w X * X.card = n p`. For `X` let
`Y X` be the set of vertices in no `closedNbhd G x` with `x ∈ X`; then `X ∪ Y X` dominates. A vertex
`v` lies in `Y X` exactly when `X` is disjoint from `closedNbhd G v`, which has
`degree v + 1 ≥ δ + 1` elements, so `∑ X, w X * (Y X).card ≤ n (1 - p) ^ (δ + 1)`. A weighted
average with weights summing to `1` bounds its smallest term, so some `X` has
`domNum G ≤ (X ∪ Y X).card ≤ n p + n (1 - p) ^ (δ + 1) ≤ n p + n exp (-p (δ + 1))`, using
`0 ≤ 1 - p ≤ exp (-p)` (`Real.add_one_le_exp`). Take `p = log (δ + 1) / (δ + 1)`: `p ≥ 0`, and
`p < 1` because `log (δ + 1) ≤ δ` (`Real.log_le_sub_one_of_pos`); then
`exp (-p (δ + 1)) = 1 / (δ + 1)` and the bound is `n (log (δ + 1) + 1) / (δ + 1)`. For `δ = 0` the
choice is `p = 0`, with `0 ^ 0 = 1`, and the bound is `n`. (Proved here.)

*Needs:* Mathlib `Fintype.sum_pow_mul_eq_add_pow`, `SimpleGraph.minDegree_le_degree`,
`Real.add_one_le_exp`, `Real.log_le_sub_one_of_pos`, `Real.exp_log`, `ciInf_le`.

### 3.3 The harmonic bound against fractional dominating functions

`domNum_le_harmonic_mul`: for every finite graph and every fractional dominating function `x`,
`(domNum G : ℝ) ≤ harmonic (G.maxDegree + 1) * ∑ v, x v`.

**Checks.**
- The edgeless graph on `n` vertices with `x = 1`: `Δ = 0`, `H_1 = 1`, and `γ = n = 1 · n`;
  equality.
- `C₅` with `x = 1/3`: `γ = 2 ≤ H_3 · 5/3 = 55/18`.

Route. Consider the set system `S v = insert v (G.neighborFinset v)` indexed by `V`, with unit costs
`c = 1`. An element `e` lies in `S i` exactly when `i = e` or `G.Adj i e`, so the hypotheses on `x`
say that `x` is a fractional cover of this system in the sense of ApproximationGuarantees 1.1, and
`(S v).card = degree v + 1 ≤ Δ + 1`. A greedy sequence after which every gain is `0` exists: start
from the empty list and, while some index has positive gain, append one of largest gain; with unit
costs the condition of 1.2 then holds at the new position, the positions before it are unchanged,
and each step covers a new element, so the process stops after at most `n` steps. When every gain is
`0`, each `e`, being an element of `S e`, lies in `S i` for some entry `i` of the list, so the
entries form a dominating finset with at most as many elements as the list has entries. The
harmonic bound of ApproximationGuarantees 1.2 with `d = Δ + 1` bounds the number of entries by
`harmonic (Δ + 1) * ∑ v, x v`. (Proved here from ApproximationGuarantees 1.2.)

*Needs:* ApproximationGuarantees 1.1 (`IsFractionalCover`) and 1.2 (`gain`, `IsGreedy`,
`IsGreedy.sum_cost_le_harmonic_mul`); Mathlib `SimpleGraph.degree_le_maxDegree`,
`SimpleGraph.card_neighborFinset_eq_degree`, `SimpleGraph.notMem_neighborFinset_self`,
`Finset.card_insert_of_notMem`, `Finset.exists_max_image` (an index of largest gain), `harmonic`,
`ciInf_le`.

### Examples

- For `K₁,₃` (`n = 4`, `δ = 1`, `Δ = 3`), `γ = 1`; 3.1 gives `1 + 2 ≤ 5`; 3.2 gives
  `γ ≤ 2 (1 + log 2) ≈ 3.39`; 3.3 with `x` equal to `1` at the centre and `0` elsewhere gives
  `γ ≤ H_4 = 25/12`.

### Dependencies

Mathlib; ApproximationGuarantees §1.1–1.2.

## Layer 4: total domination

### 4.1 Total domination against domination

`IsTotalDominating G S` holds when every vertex is adjacent to some vertex of `S`.
`domNum_le_totalDomNum_and_le_two_mul`: if `G` is finite without isolated vertices,
`domNum G ≤ totalDomNum G` and `totalDomNum G ≤ 2 * domNum G`.

**Checks.**
- The hypothesis is needed: on one vertex there is no total dominating set, `totalDomNum = 0`, and
  `γ = 1`.
- `K₂`: `γ = 1`, `γₜ = 2 = 2γ`.

Route. A total dominating set dominates, and `Finset.univ` is total dominating when there are no
isolated vertices, so `γ ≤ γₜ`. Let `D` be a dominating finset of size `γ` and choose for each
`d ∈ D` a neighbour `f d`. Then `D ∪ D.image f` is total dominating: a vertex outside `D` is
adjacent to a vertex of `D`, and `d ∈ D` is adjacent to `f d`. It has at most `2γ` elements. (Proved
here.)

*Needs:* Mathlib `Finset.card_union_le`, `Finset.card_image_le`, `ciInf_le`.

### 4.2 Connected graphs

`three_mul_totalDomNum_le`: if `G` is finite and connected with `n ≥ 3`, then
`3 * totalDomNum G ≤ 2 * n` (Cockayne, Dawes and Hedetniemi; Bickle, Theorem 1).

**Checks.**
- `P₃` (`γₜ = 2`) and `C₆` (`γₜ = 4`) attain the bound.
- Connectivity is needed: two disjoint edges have no isolated vertex, `n = 4` and `γₜ = 4`. The
  bound `n ≥ 3` is needed: `K₂` has `γₜ = 2`.
- Bickle's proof takes `S₀` below and then replaces leaves, without a separate case for stars. On
  `P₃` with root a leaf, the three classes have one vertex each; excluding the class of the centre
  gives `S₀` = the two leaves, both replaced by the centre, and `{centre}` is not total dominating.
  Case (a) of the route covers this.

Route. Let `T ≤ G` be a spanning tree (`SimpleGraph.Connected.exists_isTree_le`); a total dominating
set of `T` is one of `G`, so it suffices to find one of `T` with `3 |S| ≤ 2n`. "Leaf" means degree
`1` in `T`.
(a) If some `c` is adjacent in `T` to every other vertex, take `S = {c, w}` for some `w ≠ c`: `c`
dominates every other vertex and `w` dominates `c`; `3 · 2 ≤ 2n`.
(b) Otherwise pick a leaf `r` (`SimpleGraph.IsTree.exists_vert_degree_one_of_nontrivial`) and let
`d x` be the length of the unique path from `r` to `x` in `T`
(`SimpleGraph.IsTree.existsUnique_path`).
For `x ≠ r` the vertex before `x` on that path, its parent, is a neighbour with `d = d x - 1`. Every
other neighbour `y` of `x` has `d y = d x + 1`: if `y` were on the path to `x`, its prefix up to `y`
followed by the edge `yx` would be a second path to `x` unless `y` is the parent; so the path to `x`
followed by `xy` is the path to `y`. Hence a vertex `x ≠ r` of degree at least `2` has a parent and
a neighbour with `d = d x + 1`. No two leaves are adjacent, since otherwise these two vertices would
form a component of `T`, and `n ≥ 3`.
Let `C k` be the set of `x` with `d x % 3 = k`, `k = 0, 1, 2`. Their sizes sum to `n`, so some `C i`
has `3 |C i| ≥ n`; put `S₀ = (C i)ᶜ`, so `3 |S₀| ≤ 2n`. Let `L` be the set of leaves in `S₀` whose
neighbour is not in `S₀`, and `S = (S₀ \ L) ∪ {the neighbour of x : x ∈ L}`; `|S| ≤ |S₀|`. Every
vertex `x` has a neighbour in `S`:
- `x ∈ L`: its neighbour is in `S`.
- `x` a leaf in `S₀ \ L`: its neighbour lies in `S₀` and is not a leaf, so it is not in `L`.
- `x ∈ S₀` of degree at least `2`: then `x ≠ r`; its parent and a neighbour with `d = d x + 1` lie
  in the two classes other than that of `x`, and at most one of them is `C i`. The one, `z`, whose
  class is not `C i` is in `S₀`, and `z ∉ L` because its neighbour `x` is in `S₀`.
- `x ∈ C i` a leaf: its neighbour is not a leaf, lies in a class other than `C i`, so in `S₀ \ L`.
- `x ∈ C i` of degree at least `2`: all its neighbours lie in `S₀`. If one of them is not a leaf, it
  is in `S₀ \ L`. If all are leaves, the parent of `x` is a leaf with a neighbour `x` of larger `d`,
  so it is `r`, and every vertex is at distance at most `1` from `x` in `T`: case (a), excluded.
So `S` is total dominating and `3 |S| ≤ 2n`. (Bickle, Theorem 1, with case (a) added.)

*Needs:* 4.1 (the definition); Mathlib `SimpleGraph.Connected.exists_isTree_le`,
`SimpleGraph.IsTree.exists_vert_degree_one_of_nontrivial`, `SimpleGraph.IsTree.existsUnique_path`,
`ciInf_le`.

### Examples

- For the path `P₄`: `γ = γₜ = 2`, and `3 · 2 ≤ 8`.

### Dependencies

Layer 1 (closed neighbourhoods and domination); Mathlib.

## Scope and ownership

This roadmap owns: closed neighbourhoods, dominating, irredundant and total dominating sets and
private neighbours for Mathlib's `SimpleGraph`; the parameters `domNum`, `indepDomNum`,
`upperDomNum`, `irNum`, `upperIrNum` and `totalDomNum`; the characterization of minimal dominating
sets (1.1), complements of minimal dominating sets and `2γ ≤ n` (1.2), independent dominating sets
(1.3), minimal dominating sets as maximal irredundant sets (2.1), the domination chain (2.2), the
claw-free equality (2.3), the sum bound over a graph and its complement (3.1), the alteration bound
(3.2), the harmonic bound (3.3), and the two total domination bounds (4.1, 4.2).

Already in the libraries and not restated here: Mathlib's independent sets, `indepNum`, maximum
independent sets, minimum and maximum degree, induced containment and the star graph, spanning
trees of connected graphs and unique paths in trees. Neither the pinned Mathlib nor the pinned Tau
Ceti library has a notion of domination.

Left to other roadmaps: GraphColouring owns the Nordhaus–Gaddum inequalities for the chromatic
number and `n ≤ χ α`; 3.1 is the analogous sum for `γ` and is not related to them by a statement
here. ApproximationGuarantees owns fractional covers, greedy sequences and the harmonic bound for
set systems (its 1.1–1.2); 3.3 instantiates them for closed neighbourhoods. Matchings, edge
domination and vertex covers are not treated.

Not treated here: the product bound `γ(G) γ(Gᶜ) ≤ n` of Jaeger and Payan; Vizing's bound on the
number of edges of a graph with given domination number; the domatic number; connected, paired,
Roman and other variants of domination; characterizations of extremal graphs; domination in graph
products and Vizing's conjecture.

Outside the scope: algorithms for dominating sets and their running times.

**Prior formalization.** The shared library PaperLib of google-deepmind/formal-papers (Apache-2.0,
commit `91adefe`), which builds on Tau Ceti, proves most of these results in Lean, and this roadmap
restates for Tau Ceti results PaperLib has in Lean. In `PaperLib/Combinatorics`:
`Domination/Bounds.lean` proves `isMinimalDominatingSet_iff_forall_privateNeighborSet_nonempty`
(1.1), `two_mul_dominationNumber_le_card` (1.2) and the product bound
`dominationNumber_mul_compl_le_card`; `Domination/SuperDominationGallai.lean` proves
`IsIsolateFree.isDominatingSet_compl_of_isMinimalDominatingSet` (1.2);
`Domination/Independent.lean` proves `isIndepDominatingSet_iff_maximal_isIndepSet` (1.3);
`Domination/Irredundance.lean` proves `IsMinimalDominatingSet.isMaximalIrredundantSet` (2.1) and
`domination_chain` (2.2, extended by the Grundy domination number);
`SimpleGraph/BoundedDomination.lean` proves
`exists_isIndepSet_isBoundedDominatingSet_two_le_card_of_no_claw` (an independent dominating set of
minimum size in a claw-free graph, which gives 2.3); `Domination/Weighted.lean` proves
`dominationNumber_le_alonSpencer` (3.2); `Domination/Greedy.lean` proves
`greedyDominationNumber_le_one_add_log_mul_fracDominationNumber` (one greedy order against the
fractional domination number with the factor `1 + log (1 + Δ)`, a form of 3.3);
`TotalDomination/Basic.lean` proves `dominationNumber_le_totalDominationNumber` and
`totalDominationNumber_le_two_mul_dominationNumber` (4.1). We found no PaperLib statement of 3.1 or
4.2. ChironTheCentaur/rh-lab-public (Apache-2.0, commit `7b292b7`), in
`problems/graph_classics/lean/GraphClassics/Domination.lean`, proves for finsets and the
"outside `S`" form of domination `GraphClassics.Domination.isDominating_compl` and
`GraphClassics.Domination.exists_isDominating_two_mul_card_le` (1.2) and
`GraphClassics.Domination.exists_isDominating_add_le`, the existence form of 3.1 for a nonempty
vertex type.
facebookresearch/atlas-lean (commit `9b10bd3`) proves the case `δ ≥ 1` of 3.2
(`exists_dominating_set_bound`, `v1/Atlas/ProbabilisticMethodsInCombinatorics/code/Chapter3/`
`DominatingSet.lean`), defines dominating sets, the domination number and the independent
domination number (`MathlibExt/Combinatorics/SimpleGraph/Domination.lean`) and total dominating
sets (`MathlibExt/Combinatorics/SimpleGraph/TotalDomination.lean`); cslib-community/cslib-frontier
(commit `25d6133`) defines dominating sets
(`CslibFrontier/Foundations/Combinatorics/SimpleGraph/DominatingSet.lean`). We found no Lean
statement of 4.2.

**Relation to PaperLib.** PaperLib defines domination by "every vertex outside `S` has a neighbour
in `S`", minimal sets and irredundance through its own predicates, and the parameters as `sInf` and
`sSup` of sets of natural numbers. Here domination is stated through closed neighbourhoods,
minimality and maximality are Mathlib's `Minimal` and `Maximal`, and each parameter is an infimum or
a supremum over finsets.
PaperLib's claw-free hypothesis is written as a condition on three neighbours of a vertex; here it
is Mathlib's induced containment of `K₁,₃`. PaperLib's 3.3 concerns one greedy order and the
fractional domination number; here the bound is stated against every fractional dominating function.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Combinatorics/SimpleGraph/Clique.lean`: `SimpleGraph.IsIndepSet`,
  `SimpleGraph.indepNum`, `SimpleGraph.IsMaximumIndepSet`, `SimpleGraph.maximumIndepSet_exists`
  (`[Finite α]`), `SimpleGraph.IsMaximumIndepSet.isMaximalIndepSet` (a maximum independent finset is
  `Maximal G.IsIndepSet`), `SimpleGraph.maximumIndepSet_card_eq_indepNum`.
- `Mathlib/Combinatorics/SimpleGraph/Finite.lean`: `SimpleGraph.minDegree`,
  `SimpleGraph.maxDegree`, `SimpleGraph.exists_minimal_degree_vertex`,
  `SimpleGraph.exists_maximal_degree_vertex` (`[Nonempty V]`), `SimpleGraph.minDegree_le_degree`,
  `SimpleGraph.degree_le_maxDegree`, `SimpleGraph.card_neighborFinset_eq_degree`.
- `Mathlib/Combinatorics/SimpleGraph/Basic.lean`: `SimpleGraph.compl_adj`.
- `Mathlib/Combinatorics/SimpleGraph/Copy.lean`: `SimpleGraph.IsIndContained`;
  `Mathlib/Combinatorics/SimpleGraph/Star.lean`: `SimpleGraph.starGraph`.
- `Mathlib/Combinatorics/SimpleGraph/Acyclic.lean`: `SimpleGraph.Connected.exists_isTree_le`,
  `SimpleGraph.IsTree.existsUnique_path`, `SimpleGraph.IsTree.exists_vert_degree_one_of_nontrivial`
  (`[Nontrivial V]`).
- `Mathlib/Algebra/BigOperators/Fin.lean`: `Fintype.sum_pow_mul_eq_add_pow`
  (`∑ s : Finset ι, a ^ #s * b ^ (card ι - #s) = (a + b) ^ card ι`).
- `Real.add_one_le_exp`, `Real.log_le_sub_one_of_pos`, `Real.exp_log`; `harmonic`
  (`Mathlib/NumberTheory/Harmonic/Defs.lean`); `Minimal`, `Maximal`; `ciInf_le`, `le_ciSup`,
  `ciSup_le'`, `Finite.bddAbove_range`; `Finset.card_compl`, `Finset.card_union_le`,
  `Finset.card_image_le`, `Finset.card_insert_of_notMem`, `Finset.exists_min_image`,
  `Finset.exists_max_image`; `SimpleGraph.minDegree_le_maxDegree`,
  `SimpleGraph.notMem_neighborFinset_self`.

### From Tau Ceti

Nothing is used: the pinned library has no domination notions and no greedy set-cover statement.

### From TauCetiRoadmap.ApproximationGuarantees

- 1.1 `IsFractionalCover S x` (for `S : ι → Finset α` with `[Fintype ι]`, `[DecidableEq α]`:
  `x ≥ 0` and `1 ≤ ∑ i with e ∈ S i, x i` for every `j` and `e ∈ S j`).
- 1.2 `gain S l j`, `IsGreedy c S l` and `IsGreedy.sum_cost_le_harmonic_mul`: for `c j ≥ 0`,
  `(S j).card ≤ d` for every `j`, `IsGreedy c S l` and `IsFractionalCover S x`,
  `(l.map c).sum ≤ (harmonic d : ℝ) * ∑ j, c j * x j`. Used in 3.3 with `ι = α = V`, `c = 1`,
  `d = G.maxDegree + 1`.

## References

- A. Bickle, *Two short proofs on total domination*, Discuss. Math. Graph Theory 33 (2013) 457–459,
  `https://www.dmgt.uz.zgora.pl/publish/pdf.php?doi=1655`: Theorem 1 and its proof, which credits
  the bound to E. J. Cockayne, R. M. Dawes and S. T. Hedetniemi, Networks 10 (1980) 211–219.
- T. W. Haynes and M. A. Henning, *Nordhaus–Gaddum bounds for upper total domination*, Opuscula
  Math. 42 (2022) 573–582, `doi:10.7494/OpMath.2022.42.4.573`: Theorem 2.2 (Jaeger and Payan, C. R.
  Acad. Sci. Paris A 274 (1972) 728–730).
- Y. Zhao, *Probabilistic Methods in Combinatorics*, lecture notes (MIT 18.226, version of
  18 June 2024), `https://yufeizhao.com/pm/probmethod_notes.pdf`: Theorem 3.1.1 and its proof.
- J. Sun and X. Hou, *Ramsey-type results on parameters related to domination*,
  `arXiv:2308.07667v2`: §1.1, the definitions of `ir`, `γ`, `i`, `α`, `Γ`, `IR` and of private
  neighbourhoods, and Proposition 1.3.
- R. Davila and E. Krop, *On a Vizing-type integer domination conjecture*, `arXiv:1708.01656v1`:
  Theorem 1 (R. B. Allan and R. Laskar, Discrete Math. 23 (1978) 73–76).
