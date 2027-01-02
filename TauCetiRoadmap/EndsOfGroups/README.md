# Roadmap: ends of graphs and of groups

**Summary.** Remove a finite set of vertices from an infinite graph and count the infinite pieces
that remain. The supremum of these counts, over all finite sets, is the number of ends of the graph:
the line has two, the planar grid has one, and the regular tree of degree three has infinitely
many. For a finitely generated group the number of ends of a Cayley graph does not depend on the
finite generating family, and it is one of the first invariants that tell groups apart up to
quasi-isometry. This roadmap defines the number of ends of a graph and of a finitely generated
group, starting from the count of the ends of a locally finite connected graph by infinite
components in CoarseGeometryOfGroupsDictionary, and proves the classical theorems about it. Its
main source is Office Hour 10 of *Office Hours with a Geometric Group Theorist*.

The headline theorems are these.

- *Invariance.* Quasi-isometric locally finite connected graphs have the same number of ends.
  The number of ends of a finitely generated group does not depend on the finite generating
  family, and quasi-isometric finitely generated groups have the same number of ends. In
  particular a subgroup of finite index has as many ends as the group.
- *Freudenthal–Hopf.* A finitely generated group has zero, one, two or infinitely many ends. It
  has none if and only if it is finite, which is supplied by CoarseGeometryOfGroupsDictionary.
- *Computations.* `ℤ` has two ends, `ℤⁿ` has one for `n ≥ 2`, and a free group of rank at least
  two has infinitely many. A semidirect product of two infinite finitely generated groups has one
  end.
- *Two ends.* A finitely generated group has two ends if and only if it is infinite and has an
  infinite cyclic subgroup of finite index. Hence a finitely generated group quasi-isometric to
  `ℤ` has a subgroup of finite index isomorphic to `ℤ`.

Neighbours:
- **Mathlib** supplies the ends of a graph as a type (`SimpleGraph.end`), the components of the
  complement of a set of vertices, and virtually cyclic groups.
- **CoarseGeometryOfGroupsDictionary** supplies quasi-isometries, the distance of the Cayley
  graph of a generating family, change of generators and quasi-isometry of groups. It also
  supplies the count of the ends of a locally finite connected graph by infinite components, and
  the fact that a finitely generated group has no ends if and only if it is finite.
- **QuasiIsometries** supplies the quasi-isometry of a group with a subgroup of finite index and
  with a quotient by a finite normal subgroup; it cites this roadmap for the fact that `ℝ` is
  not quasi-isometric to a half-line and for groups quasi-isometric to `ℤ`.
- **GraphSymmetryAndCayleyGraphs** supplies the automorphisms of a Cayley graph given by left
  multiplication, used to translate finite sets in the Freudenthal–Hopf argument.
- **OperatorKTheory** has, in its §7.3, the Cayley graph of a free group of finite rank `n ≥ 1` as
  a tree; §3.1 here is the statement for every alphabet, and does not use it.
- **FreeGroupsAndLimitGroups** owns splittings of groups; Stallings' theorem on groups with more
  than one end would connect the two roadmaps and is not a target here.

How to read the build: Layer 1 is the number of ends of a graph. Layer 2 is the number of ends of
a group and its invariance, with the Freudenthal–Hopf theorem. Layer 3 holds the computations.
Layer 4 is two-ended groups.

## Conventions

- **Graphs** are Mathlib's simple graphs on a vertex type `V`. The theorems are for graphs that
  are locally finite (`SimpleGraph.LocallyFinite`) and connected; the definition of the number of
  ends is made for every graph.
- **Components of a complement.** For a set `K` of vertices, `G.ComponentCompl K` is Mathlib's
  type of connected components of the graph induced on the complement of `K`, and `C.supp` is the
  set of vertices of the component `C`.
- **The number of ends** is an element of `ℕ∞`, with `⊤` for infinitely many. No distinction is
  made between infinite cardinalities.
- **Quasi-isometries of graphs** are stated with Mathlib's `SimpleGraph.dist`, without putting a
  metric space structure on the vertices: a map `f : V → W` between connected graphs `G` and `H`
  is a quasi-isometry when there is `c : ℕ` with `H.dist (f u) (f v) ≤ c * G.dist u v + c` and
  `G.dist u v ≤ c * H.dist (f u) (f v) + c` for all `u, v`, and every vertex of `H` is within
  `H.dist` at most `c` of the range of `f`. With the graph distances as metrics on `V` and `W`,
  such an `f` is an `(L, c)`-quasi-isometric embedding with `c`-dense image for `L = max c 1`,
  hence a quasi-isometry in the sense of CoarseGeometryOfGroupsDictionary §1.2; conversely an
  `(L, C)`-quasi-isometry of that section satisfies the three conditions for every natural
  number `c ≥ max(L, 3·L·C)`.
- **Groups.** `Group.numEnds G` is defined for groups with `Group.FG G`. The Cayley graph of a
  generating family `P` is Mathlib's `SimpleGraph.mulCayley (Set.range P.val)`, and its distance
  is computed in CoarseGeometryOfGroupsDictionary §1.4. For a finite index type the set
  `Set.range P.val` is finite, and the Cayley graph of a finite set is locally finite by Tau
  Ceti's `TauCeti.fintypeNeighborSetMulCayley`, which is stated for a `Finset`.
  `Group.QuasiIsometric G H` is a proposed name for the relation of
  CoarseGeometryOfGroupsDictionary §1.4: `G` and `H` are finitely generated groups whose word
  metrics, for some finite generating families, are quasi-isometric.
- **Names.** A name in code font that is neither in Mathlib or Tau Ceti nor declared in
  `Suggested.lean` is a proposed name for a target of this roadmap. The dot form of this text
  (`G.numEnds`) is the intended one; `Suggested.lean` declares its names inside the roadmap
  namespace, where a name whose first explicit argument has a Mathlib or Tau Ceti type is applied
  as a function (`numEnds G`).

## Layer 1: ends of graphs

### 1.1 The number of ends

Define `SimpleGraph.numEnds G : ℕ∞`, for every graph `G`, as the supremum, over finite sets
`K : Finset V`, of the number `ENat.card {C : G.ComponentCompl K // C.supp.Infinite}` of infinite
components of the complement of `K`. For a locally finite connected graph the complement of a
finite set has finitely many components, by Mathlib (`Ends/Defs.lean`), in any universe.

For a locally finite connected graph `G` on a vertex type in `Type`, three facts are cited from
CoarseGeometryOfGroupsDictionary §1.5, *Counting ends by components*:
- the number of infinite components of the complement of `K` is monotone in `K`;
- the supremum over all finite `K`, which is `G.numEnds`, equals `ENat.card G.end`, for Mathlib's
  `SimpleGraph.end`;
- the supremum may be taken over any family of finite sets such that every finite set is
  contained in one of them.

That section does not define the supremum for a graph that is not locally finite or not
connected, and it does not treat vertex types in other universes. Prove here:
- a graph isomorphism, between graphs on vertex types in any two universes, preserves `numEnds`;
- the three facts hold for a locally finite connected graph on a vertex type in any universe; the
  second is `numEnds_eq_card_end`;
- for such a graph, `G.numEnds = 0` iff `V` is finite; the cited section states this for Cayley
  graphs of groups only.

*Proof sketch.* A locally finite connected graph has countably many vertices, so it is isomorphic
to a graph on a type in `Type`, and an isomorphism carries infinite components to infinite
components and ends to ends. For the last item, a finite `V` leaves no infinite component, and
for infinite `V` in `Type` the type of ends is nonempty by Mathlib's
`SimpleGraph.nonempty_ends_of_infinite`.

*Needs:* CoarseGeometryOfGroupsDictionary §1.5; Mathlib `SimpleGraph.ComponentCompl`,
`SimpleGraph.ComponentCompl.supp`, `SimpleGraph.end`, `SimpleGraph.nonempty_ends_of_infinite`,
`SimpleGraph.LocallyFinite`, `ENat.card`.

**Checks.**

- For a graph with finitely many vertices, `numEnds = 0`.
- Local finiteness is needed for monotonicity: in the star with centre `o` and leaves indexed by
  `ℕ`, the complement of `∅` has one infinite component and the complement of `{o}` has none.
- For a graph that is not connected the definition still counts: the disjoint union of two
  copies of the ray `SimpleGraph.hasse ℕ` has `numEnds = 2`.

### 1.2 First examples

Prove:
- `(SimpleGraph.hasse ℕ).numEnds = 1`, the ray (`numEnds_hasse_nat`);
- `(SimpleGraph.hasse ℤ).numEnds = 2`, the line (`numEnds_hasse_int`);
- `(SimpleGraph.hasse ℤ □ SimpleGraph.hasse ℤ).numEnds = 1`, the planar grid
  (`numEnds_boxProd_hasse_int`);
- a locally finite tree in which every vertex has degree at least `3` has `numEnds = ⊤`
  (`numEnds_eq_top_of_isTree`).

*Needs:* §1.1; Mathlib `SimpleGraph.hasse`, `SimpleGraph.boxProd`, `SimpleGraph.IsTree`,
`SimpleGraph.degree`.

**Checks.**

- In the grid, removing the square `{(i, j) | |i| ≤ n ∧ |j| ≤ n}` leaves one component, infinite;
  removing its boundary `{(i, j) | max |i| |j| = n}`, for `n ≥ 1`, leaves two, of which one is
  infinite (clayMargalit17, Office Hour 10, §10.2).
- In the regular tree of degree `4`, removing one vertex leaves `4` infinite components, removing
  two adjacent vertices leaves `6`, and removing two vertices at distance `2` leaves `7`
  (clayMargalit17, Office Hour 10, §10.2 and Exercise 3).
- A tree in which every vertex has degree `2` is the line, with two ends: degree at least `3` is
  needed.

### 1.3 Invariance under quasi-isometry

Prove (`SimpleGraph.numEnds_eq_of_quasiIsometry`): if `G` and `H` are locally finite connected
graphs and `f : V → W` is a quasi-isometry in the sense of the conventions, then
`G.numEnds = H.numEnds`.

Deduce that `ℝ` and `Set.Ici (0 : ℝ)` are not quasi-isometric as metric spaces, in the sense of
CoarseGeometryOfGroupsDictionary §1.2: otherwise `ℤ` and `ℕ`, with the restricted metrics, which
are the graph distances of `SimpleGraph.hasse ℤ` and `SimpleGraph.hasse ℕ`, would be
quasi-isometric.

*Proof sketch.* For a finite `K ⊆ W` let `K'` be the set of vertices of `G` whose image is within
`2 c` of `K`; it is finite. Two vertices in one component of the complement of `K'` have images
in one component of the complement of `K`, because adjacent vertices have images joined by a path
of length at most `2 c`, which avoids `K`. The fibres of `f` are finite, so this gives a map from
infinite components for `K'` to infinite components for `K`. It is onto, because the range of `f`
is `c`-dense and the finite components for `K'` have finitely many vertices in all. Hence
`H.numEnds ≤ G.numEnds`, and symmetrically with a coarse inverse of `f`.

*Needs:* §§1.1, 1.2; CoarseGeometryOfGroupsDictionary §1.2; Mathlib `SimpleGraph.dist`.

**Checks.**

- The map `ℤ → ℤ`, `n ↦ 2 n`, is a quasi-isometry of `SimpleGraph.hasse ℤ` that is not surjective.
- The map `ℕ → ℤ`, `n ↦ n`, satisfies both distance inequalities and is not a quasi-isometry: its
  range is not coarsely dense, and the numbers of ends differ.

### Dependencies

CoarseGeometryOfGroupsDictionary §§1.2, 1.5; Mathlib `SimpleGraph.end`,
`SimpleGraph.ComponentCompl`.

## Layer 2: ends of groups

### 2.1 The number of ends of a group

Define `Group.Generators.numEnds P` as `(SimpleGraph.mulCayley (Set.range P.val)).numEnds`, the
number of ends of the Cayley graph of `P`, and prove that for generating families `P`, `Q` of
the same group with finite index types, `P.numEnds = Q.numEnds` (`numEnds_mulCayley_eq`;
clayMargalit17, Theorem 10.2). Define `Group.numEnds G : ℕ∞`, for a group with `Group.FG G`, as
this common value, and prove `Group.numEnds G = P.numEnds` for every generating family `P` with
finite index type.

CoarseGeometryOfGroupsDictionary §1.5 defines the number of ends of `G` for a finite generating
set `S` as `e_S(G) = ENat.card ((SimpleGraph.mulCayley S).end)`. Prove that
`Group.numEnds G = e_S(G)` for `S = Set.range P.val` and every generating family `P` with finite
index type; this is `numEnds_eq_card_end` (§1.1) for the Cayley graph of `P`. That section cites
the independence of `e_S(G)` from `S` and does not prove it; the proof is
`numEnds_mulCayley_eq`, from the change of generators and §1.3.

`Suggested.lean` declares neither definition. It writes `P.numEnds` as
`numEnds (SimpleGraph.mulCayley (Set.range P.val))`, and it states a theorem about
`Group.numEnds G`, in this layer and in Layers 3 and 4, for every generating family `P` of `G`
with finite index type.

*Needs:* §§1.1, 1.3; CoarseGeometryOfGroupsDictionary §§1.4, 1.5; GraphSymmetryAndCayleyGraphs
§3.1; Mathlib `Group.Generators`, `Group.fg_iff_nonempty_finite_generators`,
`SimpleGraph.mulCayley`; Tau Ceti `TauCeti.fintypeNeighborSetMulCayley`.

**Checks.**

- For `ℤ` with the family `(1)` the Cayley graph is `SimpleGraph.hasse ℤ`; with the family
  `(2, 3)` it is a different graph, and both have two ends.
- With an infinite index type the count changes: for the family of all elements of `ℤ` the
  Cayley graph is complete, and the complement of every finite set is one infinite component.

### 2.2 Invariance

Prove:
- `Group.numEnds_eq_of_quasiIsometric`, a proposed name that `Suggested.lean` does not declare:
  if `Group.QuasiIsometric G H` (Conventions) then `Group.numEnds G = Group.numEnds H`
  (clayMargalit17, Theorem 10.3);
- for a subgroup `H` of finite index in a finitely generated group `G`,
  `Group.numEnds H = Group.numEnds G` (`numEnds_mulCayley_subgroup`; clayMargalit17, Theorem
  10.6);
- for a finite normal subgroup `N`, `Group.numEnds (G ⧸ N) = Group.numEnds G`
  (`numEnds_mulCayley_quotient`).

*Needs:* §§1.3, 2.1; CoarseGeometryOfGroupsDictionary §1.4; QuasiIsometries §5.2.

**Checks.**

- The infinite dihedral group `DihedralGroup 0` has two ends.

### 2.3 The Freudenthal–Hopf theorem

Prove that `Group.numEnds G ∈ ({0, 1, 2, ⊤} : Set ℕ∞)` (`numEnds_mulCayley_mem`; clayMargalit17,
Theorem 10.4; hopf44; freudenthal45).

That `e_S(G) = 0` iff `G` is finite is cited from CoarseGeometryOfGroupsDictionary §1.5, whose
proof is for groups in `Type`. By §2.1 it says that `Group.numEnds G = 0` iff `G` is finite, and
§1.1 gives this for a group in any universe. `numEnds_mulCayley_eq_zero_iff` states it for
`numEnds`.

*Proof sketch.* Suppose the number of ends is finite and equal to `m ≥ 3`. Some finite set `K` of
vertices of a Cayley graph has `m` infinite components in its complement, and by the monotonicity of
§1.1 so has every larger finite set; hence `K` may be taken connected. The group is infinite and the
graph locally finite, so some `g` has `g K` disjoint from `K` and contained in an infinite component
`C` of the complement of `K`. Left multiplication by `g` is an automorphism, so the complement of
`g K` has `m` infinite components; the connected set `K` lies in one of them, and at least `m - 1`
others lie inside `C` and are components of the complement of `K ∪ g K`. That complement has at
least `(m - 1) + (m - 1) > m` infinite components, a contradiction.

*Needs:* §§1.1, 2.1; CoarseGeometryOfGroupsDictionary §§1.4, 1.5; GraphSymmetryAndCayleyGraphs
§3.2.

**Checks.**

- The theorem is about groups: the graph obtained from three rays by identifying their initial
  vertices is locally finite and connected with exactly three ends.

### Dependencies

Layer 1; CoarseGeometryOfGroupsDictionary §§1.4, 1.5; QuasiIsometries §5.2;
GraphSymmetryAndCayleyGraphs §§3.1, 3.2; Tau Ceti `TauCeti.fintypeNeighborSetMulCayley`.

## Layer 3: computations

### 3.1 Free abelian and free groups

Prove:
- `Group.numEnds (Multiplicative ℤ) = 2` (`numEnds_mulCayley_int`);
- `Group.numEnds (Multiplicative (Fin n → ℤ)) = 1` for `n ≥ 2` (`numEnds_mulCayley_freeAbelian`);
- the Cayley graph of `FreeGroup α` for the family `FreeGroup.of` is a tree, for every type `α`
  (`isTree_mulCayley_freeGroup`, with `SimpleGraph.IsTree`), in which every vertex has `2 |α|`
  neighbours when `α` is finite;
- `Group.numEnds (FreeGroup (Fin n)) = ⊤` for `n ≥ 2` (`numEnds_mulCayley_freeGroup`).

*Proof sketch.* The Cayley graph of `ℤⁿ` for the standard family is the `n`-fold box product of
lines; the complement of a finite set in it has one infinite component for `n ≥ 2`, as in §1.2. The
Cayley graph of `FreeGroup α` as a Serre graph is a tree by Tau Ceti's
`TauCeti.SerreGraph.cayley_isTree`. Its dart from `g` with signed letter `x` corresponds to the dart
of the simple graph from `g` to `g * x`. This is a bijection, since distinct signed letters have
distinct values, none of them `1`, and it preserves sources and reversal; so the simple graph is a
tree by `SimpleGraph.isTree_toSerreGraph_iff`. For `n ≥ 2` the tree of `FreeGroup (Fin n)` has
degree `2 n ≥ 4`, and §1.2 applies.

For `α = Fin n` with `n ≥ 1` the tree is also a statement of OperatorKTheory, §7.3
(K7.FreeGroups).

*Needs:* §§1.2, 2.1; CoarseGeometryOfGroupsDictionary §1.4; Tau Ceti
`TauCeti.SerreGraph.cayley_isTree`, `SimpleGraph.isTree_toSerreGraph_iff`.

**Checks.**

- `ℤ`, `ℤ²` and `FreeGroup (Fin 2)` have `2`, `1` and `⊤` ends, so no two of them are
  quasi-isometric.
- `FreeGroup (Fin 1)` is `ℤ` and has two ends: rank at least `2` is needed.

### 3.2 Semidirect products

Prove that `N ⋊[φ] G` is finitely generated when `N` and `G` are, and (clayMargalit17, Theorem
10.5): if `N` and `G` are infinite finitely generated groups and `φ : G →* MulAut N`, then
`Group.numEnds (N ⋊[φ] G) = 1` (`numEnds_mulCayley_semidirectProduct`). In particular
`Group.numEnds (N × G) = 1`.

*Proof sketch.* Use the union of finite generating families of `N` and `G`. Every element is
uniquely `n g`. For a finite set `K` of vertices, all but finitely many cosets `n G` and all but
finitely many cosets `g N` avoid `K`, each such coset spans a connected subgraph, and any two of
these subgraphs are joined through a third; every vertex outside a larger finite set is joined to
one of them. (clayMargalit17, Office Hour 10, Exercises 14–16.)

*Needs:* §2.1; CoarseGeometryOfGroupsDictionary §1.4; Mathlib `SemidirectProduct`.

**Checks.**

- `FreeGroup (Fin 2) × ℤ/2` has infinitely many ends, by §2.2: both factors must be infinite.
- `ℤ × ℤ` is the case `N = G = ℤ` with the trivial action.

### Dependencies

Layers 1–2; CoarseGeometryOfGroupsDictionary §1.4; Mathlib `SemidirectProduct`; Tau Ceti
`TauCeti.SerreGraph.cayley_isTree`, `SimpleGraph.isTree_toSerreGraph_iff`.

## Layer 4: groups with two ends

### 4.1 The characterization

Prove, for a finitely generated group `G`:
- `Group.numEnds G = 2` iff `G` is infinite and `Group.IsVirtuallyCyclic G`
  (`numEnds_mulCayley_eq_two_iff`);
- hence `Group.IsVirtuallyCyclic G` iff `Group.numEnds G = 0` or `Group.numEnds G = 2`.

*Proof sketch.* If `G` is infinite and virtually cyclic, it has a subgroup of finite index
isomorphic to `ℤ`, and §§2.2, 3.1 apply. Conversely let `G` have two ends, and let `K` be a finite
connected set of vertices of a Cayley graph whose complement has two infinite components. Adding
the finite components to `K`, the complement is the union of these two, `A` and `B`. For `g : G`
the symmetric difference of `A` and `g A` is finite or cofinite; the elements for which it is
finite form a subgroup `H` of index at most `2`. On `H` the function `g ↦ |g A \ A| - |A \ g A|` is
a homomorphism to `ℤ`. Let `g ∈ H` with `g K` disjoint from `K`. If `g K ⊆ A`, the connected set
`K ∪ B` avoids `g K`, so it lies in `g B`, which differs from `B` by a finite set, and `g A ⊊ A`;
if `g K ⊆ B`, then likewise `K ∪ A ⊆ g A`, and `A ⊊ g A`. In both cases the value at `g` is not
`0`, so the kernel lies in the finite set `K K⁻¹`; as `H` is infinite, the image is not `0`.
(clayMargalit17, Office Hour 7, §7.5; stallings71; scottWall79, Theorem 5.12.)

*Needs:* §§2.1–2.3, 3.1; CoarseGeometryOfGroupsDictionary §1.4;
GraphSymmetryAndCayleyGraphs §3.2; Mathlib `Group.IsVirtuallyCyclic`.

**Checks.**

- `ℤ²` has one end and is not virtually cyclic, so having at most two ends does not characterize
  virtually cyclic groups; the statement in the module documentation of Mathlib's
  `VirtuallyCyclic.lean` is to be read as the second item above.
- `DihedralGroup 0` has two ends; it is virtually cyclic and not cyclic.

### 4.2 Groups quasi-isometric to the integers

Prove (clayMargalit17, Theorem 7.6): if `Group.QuasiIsometric G (Multiplicative ℤ)`, then `G` has
a subgroup of finite index isomorphic to `Multiplicative ℤ`.

*Needs:* §§2.2, 3.1, 4.1; CoarseGeometryOfGroupsDictionary §1.4.

**Checks.**

- The converse is QuasiIsometries §5.2.
- `ℤ × ℤ/2` and `DihedralGroup 0` are both quasi-isometric to `ℤ`, and are not isomorphic.

### Dependencies

Layers 1–3; CoarseGeometryOfGroupsDictionary §1.4; GraphSymmetryAndCayleyGraphs §3.2; Mathlib
`Group.IsVirtuallyCyclic`.

## Downstream consumers

- **AsymptoticDimension**: its §4.2 uses §3.1, the Cayley graph of a free group as a tree.
- **RightAngledArtinGroups**, **LamplighterGroups** and **ThompsonGroupF** leave the number of
  ends of their groups out of scope; it would be computed with §§2.3 and 3.2.

QuasiIsometries is a supplier and needs nothing from this roadmap. The Checks of
QuasiIsometries §§1.4, 5.4 point to §1.3 and §3.1 here, and its scope statement points to §4.2.

## Scope and ownership

- **Owned here.** The supremum `numEnds` for every graph, the extension of its comparison with
  Mathlib's ends to vertex types in any universe, and its invariance under quasi-isometry
  (Layer 1); for a finitely generated group, `Group.numEnds` as a number that does not depend on
  the generating family, its identification with `e_S(G)`, its invariance and the
  Freudenthal–Hopf theorem (Layer 2); the Cayley graph of `FreeGroup α`, for every `α`,
  as a tree in the sense of `SimpleGraph.IsTree`, and the ends of `ℤⁿ`, of free groups and of
  semidirect products (Layer 3); the characterization of two-ended groups and of groups
  quasi-isometric to `ℤ` (Layer 4).
- **Supplied by Mathlib at the pin.** Components of complements, the type of ends of a graph and
  its nonemptiness for infinite locally finite connected graphs, Hasse diagrams and box products
  of graphs, Cayley graphs, semidirect products, virtually cyclic groups.
- **Left to CoarseGeometryOfGroupsDictionary.** Quasi-isometries of metric spaces, the distance
  of a Cayley graph, change of generators, quasi-isometry of finitely generated groups; the
  number of ends `e_S(G)` for a finite generating set `S`, and that it is `0` iff `G` is finite;
  for a locally finite connected graph on a vertex type in `Type`, the count of its ends by
  infinite components, with its monotonicity and its computation over a cofinal family.
- **Left to QuasiIsometries.** The quasi-isometry of a group with a subgroup of finite index and
  with a quotient by a finite normal subgroup.
- **Left to GraphSymmetryAndCayleyGraphs.** The action of a group on its Cayley graphs.
- **Left to OperatorKTheory.** The interface of its section K7.FreeGroups for `FreeGroup (Fin n)`,
  `n ≥ 1`: the tree of that rank with reduced words as its geodesics.
- **Braid groups.** That the braid groups on at least three strands have one end
  (clayMargalit17, Theorem 10.7) is not treated here. It would need the pure braid group written
  as a semidirect product of a free group by a pure braid group on one strand less, and then
  §§2.2 and 3.2.
- **Not in scope.** Stallings' theorem, that a finitely generated group with more than one end
  splits over a finite subgroup; the topology on the space of ends, the space of ends of a tree
  as a Cantor set, and the action of a group on its ends (clayMargalit17, §10.5); ends of
  topological spaces and their comparison with ends of graphs; ends of groups that are not
  finitely generated; ends of pairs of groups and of Schreier graphs; the cohomological
  description of the number of ends.

## Exact supplier contracts

### From Mathlib

- `SimpleGraph.ComponentCompl`, `SimpleGraph.ComponentCompl.supp`,
  `SimpleGraph.ComponentCompl.hom`, `SimpleGraph.end`, and the finiteness of the set of
  components of the complement of a finite set in a locally finite connected graph
  (`Mathlib/Combinatorics/SimpleGraph/Ends/Defs.lean`); `SimpleGraph.nonempty_ends_of_infinite`
  (`Mathlib/Combinatorics/SimpleGraph/Ends/Properties.lean`).
- `SimpleGraph.LocallyFinite`, `SimpleGraph.degree`
  (`Mathlib/Combinatorics/SimpleGraph/Finite.lean`); `SimpleGraph.dist`
  (`Mathlib/Combinatorics/SimpleGraph/Metric.lean`); `SimpleGraph.IsTree`.
- `SimpleGraph.hasse` (`Mathlib/Combinatorics/SimpleGraph/Hasse.lean`); `SimpleGraph.boxProd`
  (`Mathlib/Combinatorics/SimpleGraph/Prod.lean`); `SimpleGraph.mulCayley`
  (`Mathlib/Combinatorics/SimpleGraph/Cayley.lean`).
- `ENat.card` (`Mathlib/SetTheory/Cardinal/Finite.lean`).
- `Group.FG`, `Group.Generators`, `Group.fg_iff_nonempty_finite_generators`
  (`Mathlib/GroupTheory/Generators.lean`).
- `SemidirectProduct` (`Mathlib/GroupTheory/SemidirectProduct.lean`);
  `Group.IsVirtuallyCyclic` (`Mathlib/GroupTheory/SpecificGroups/VirtuallyCyclic.lean`);
  `DihedralGroup`.

### From Tau Ceti

- `TauCeti.connected_mulCayley_iff` (`TauCeti/Combinatorics/SimpleGraph/Cayley/Basic.lean`) and
  `TauCeti.mulLeftIso` (`TauCeti/Combinatorics/SimpleGraph/Cayley/Sabidussi.lean`), the two
  declarations of GraphSymmetryAndCayleyGraphs cited below.
- `TauCeti.fintypeNeighborSetMulCayley` (`TauCeti/Combinatorics/SimpleGraph/Cayley/Basic.lean`):
  the Cayley graph of a `Finset` is locally finite.
- `TauCeti.SerreGraph.cayley_isTree` (`TauCeti/Combinatorics/Graph/Serre/Cayley.lean`): the Cayley
  graph of a free group for its basis, as a Serre graph, is a tree. By
  `SimpleGraph.isTree_toSerreGraph_iff` (`TauCeti/Combinatorics/Graph/Serre/OfSimpleGraph.lean`) a
  simple graph is a tree iff its Serre graph is.

### From other roadmaps

- **CoarseGeometryOfGroupsDictionary**: §1.2 (quasi-isometries with coarse inverses, their form
  as quasi-isometric embeddings of dense image, quasi-isometric spaces), §1.4
  (`dist_cayleySimpleGraph`, the change of generators `wordLength_le_iSup_mul_wordLength`,
  quasi-isometric finitely generated groups), §1.5 (the number of ends `e_S(G)`, that it is `0`
  iff `G` is finite, and *Counting ends by components*).
- **QuasiIsometries**: §5.2 (finite index and finite kernels).
- **GraphSymmetryAndCayleyGraphs**: §3.1 (`connected_mulCayley_iff`), §3.2 (`mulLeftIso`).

## References

- **clayMargalit17.** M. Clay and D. Margalit (eds.), *Office Hours with a Geometric Group
  Theorist*, Princeton University Press (2017). Office Hour 10 (N. Koban, J. Meier, *Ends of
  groups*): Theorems 10.2–10.6, Exercises 14–16. Office Hour 7, Theorem 7.6.
- **freudenthal45.** H. Freudenthal, *Über die Enden diskreter Räume und Gruppen*, Comment. Math.
  Helv. 17 (1945), 1–38.
- **hopf44.** H. Hopf, *Enden offener Räume und unendliche diskontinuierliche Gruppen*, Comment.
  Math. Helv. 16 (1944), 81–100.
- **scottWall79.** P. Scott and C. T. C. Wall, *Topological methods in group theory*, in
  *Homological Group Theory*, London Math. Soc. Lecture Note Ser. 36, Cambridge University Press
  (1979), 137–203, Section 5.
- **stallings71.** J. Stallings, *Group Theory and Three-Dimensional Manifolds*, Yale University
  Press (1971).
- **Existing formalizations.** Mathlib's ends of graphs (A. Rao, R. Bottinelli). D. Kaysin,
  `lean-coarse-geometry` (<https://github.com/dkaysin/lean-coarse-geometry>): the number of ends
  of a locally finite graph, its equality with the cardinality of `SimpleGraph.end`, and its
  invariance under quasi-isometry.
