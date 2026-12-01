# Roadmap: the strong perfect graph theorem

**Summary.** A graph is perfect when, in it and in each of its induced subgraphs, the chromatic
number equals the size of a largest clique. An odd cycle on at least five vertices is not perfect,
and neither is its complement. A graph is Berge when no induced subgraph of it is such a cycle or
such a complement. Berge conjectured in 1961 that these are the only obstructions, and Chudnovsky,
Robertson, Seymour and Thomas proved it in 2002: a graph is perfect if and only if it is Berge. This
roadmap proves that theorem through their decomposition theorem for Berge graphs, together with the
earlier theorems of König, Lovász, Chvátal, Olariu, Cornuéjols and Cunningham, Chvátal and Sbihi,
and Roussel and Rubio on which that proof rests.

The headline theorems are these.

- *The strong perfect graph theorem.* A graph is perfect if and only if neither it nor its
  complement has an induced cycle of odd length at least five. No finiteness is assumed, since both
  sides are conditions on the finite induced subgraphs. A finite graph that is not perfect but all
  of whose proper induced subgraphs are perfect is an odd cycle on at least five vertices or the
  complement of one.
- *The decomposition theorem for Berge graphs.* Every finite Berge graph is basic, or it or its
  complement admits a proper 2-join, or it admits a proper homogeneous pair, or it admits a balanced
  skew partition. A graph is basic when it or its complement is bipartite or is the line graph of a
  bipartite graph, or it is a double split graph. A proper 2-join is a partition of the vertices
  into two sides joined by exactly two complete bipartite graphs, with connectivity and
  nondegeneracy conditions on each side. A proper homogeneous pair is a pair of disjoint sets `A`,
  `B` such that every vertex outside them sees all or none of `A` and all or none of `B`, with all
  four behaviours occurring. A skew partition is a partition `(A, B)` in which `A` induces a
  disconnected graph and `B` induces a graph with disconnected complement; it is balanced when
  certain induced paths and their complements between the two parts have even length.
- *What a smallest counterexample cannot have.* A finite imperfect graph all of whose proper induced
  subgraphs are perfect has no star cutset (Chvátal), no pair of antitwins (Olariu), no proper
  2-join (Cornuéjols and Cunningham) and no homogeneous pair (Chvátal and Sbihi). A Berge graph that
  is not perfect and has the fewest vertices among such graphs has no balanced skew partition. Every
  basic graph is perfect.
- *The Roussel–Rubio lemma.* In a Berge graph, let `X` be a set of vertices inducing a graph with
  connected complement, and `P` an induced path of odd length, disjoint from `X`, whose two ends are
  adjacent to every vertex of `X`. Then some edge of `P` has both ends adjacent to all of `X`, apart
  from two exceptional configurations that are described explicitly. So the common neighbours of
  such a set `X` behave like the neighbours of one vertex.

The roadmap builds on Mathlib's simple graphs: induced subgraphs and induced containment, cycle
graphs, line graphs, walks and paths, cliques, colourings and the chromatic number.
PerfectAndChordalGraphs supplies the definition of a perfect graph, Lovász's replication lemma and
the perfect graph theorem that the complement of a perfect graph is perfect; it leaves the strong
perfect graph theorem to this roadmap. GraphConnectivityAndFlows supplies König's edge-colouring
theorem for bipartite graphs, from which the perfection of their line graphs follows, and Tau Ceti
supplies vertex connectivity and Menger's theorem, used for the subdivisions of `3`-connected
graphs. A roadmap that needs the perfection of a class of graphs given by forbidden induced
subgraphs, or the structure of Berge graphs, takes the two headline theorems from the last layer.

Of the ten layers, Layers 1 to 3 are the reduction: Berge graphs, the perfection of the basic
classes, the three decompositions, and the theorems that a smallest counterexample admits none of
them. Layer 4 is the toolkit, the Roussel–Rubio lemma with its corollaries and the lemmas that turn
a skew partition into a balanced one. Layers 5 to 10 prove the decomposition theorem by excluding
one configuration after another from a Berge graph that is not basic and admits no decomposition:
line graphs of subdivisions of `3`-connected graphs, even prisms, long odd prisms, the double
diamond, odd wheels, pseudowheels and wheels, and finally long holes together with long antiholes.
Layer 10 assembles the two headline theorems.

## How to read the build

The main source is the paper of Chudnovsky, Robertson, Seymour and Thomas in the Annals of
Mathematics (see the References), cited below as CRST with its own statement numbers and the page of
the journal: "CRST 2.1, p. 60". The decomposition theorem is CRST 1.3 and the strong perfect graph
theorem CRST 1.2. The later shortening of the last part of the proof by even pairs (Chudnovsky and
Seymour) proves the strong perfect graph theorem but not the decomposition theorem, and the removal
of homogeneous pairs from the decomposition theorem (Chudnovsky) reworks the whole proof for
trigraphs. The decomposition theorem for graphs, in the form with homogeneous pairs, is a headline
here, and the routes below prove it for graphs directly, without even pairs or trigraphs.

Layer 1 defines induced paths, holes and Berge graphs, proves that perfect graphs are Berge, and
defines minimal and minimum imperfect graphs. Layer 2 proves the tools on perfect graphs that are
not in PerfectAndChordalGraphs (stable sets meeting all maximum cliques, clique blow-ups and
weighted covers, the star cutset lemma and its consequences) and the perfection of the five basic
classes. Layer 3 defines the three decompositions and proves that a minimal or minimum imperfect
graph admits none. Layer 4 proves the Roussel–Rubio lemma, its corollaries on anticonnected sets,
paths, antipaths and holes, and the lemmas of §4.4 that produce balanced skew partitions. Layers 1
to 4 depend only on the suppliers and on earlier layers, and Layers 2 and 3 do not use Layer 4.

Layers 5 to 10 exclude, in twelve steps, the configurations of the table below; CRST 1.8 (p. 59)
lists the same twelve steps. Classes `F₁ ⊇ F₂ ⊇ ⋯ ⊇ F₁₁` of Berge graphs are defined where their
ingredients are (§7.5, §8.1, §9.1, §9.3, §9.5, §10.1). Each step is the theorem named in the table:
it shows that a Berge graph of the class reached by the earlier steps that contains the
configuration in the last column is basic or admits a decomposition. The targets are these
theorems, with their hypotheses and outcomes as stated in the sections. The twelve sentences of CRST
1.8 are a summary of them and are not targets, and the assembly in §10.2 does not use them. The
fourth is false as printed: the line graph of `K_{3,3}` minus an edge is a Berge graph in which
every appearance of `K₄` is degenerate, it is not an even prism, it has no proper 2-join and no
balanced skew partition, and it is not in `F₄`, since `K₄` appears in it.

| Step | Section | Theorem | Configuration |
| --- | --- | --- | --- |
| 1 | §5.6 | CRST 5.1 | a nondegenerate appearance of `K₄` |
| 2 | §5.6 | CRST 5.2 | the line graph of `K_{3,3}` as an induced subgraph |
| 3 | §6.2 | CRST 9.6 | a degenerate appearance of `K₄` in `G` or `Gᶜ` |
| 4 | §6.4 | CRST 10.6 | an even prism |
| 5 | §7.4 | CRST 13.4 | a long odd prism |
| 6 | §8.1 | CRST 14.3 | a double diamond |
| 7 | §9.1 | CRST 16.3 | an odd wheel |
| 8 | §9.3 | CRST 18.7 | a pseudowheel |
| 9 | §9.5 | CRST 23.2 | a wheel |
| 10 | §9.5 | CRST 23.4 | a hole of length at least six with a vertex adjacent to three consecutive vertices |
| 11 | §9.5 | CRST 23.5 | a hole and an antihole, both of length at least six |
| 12 | §10.1 | CRST 24.1 | none: a graph of `F₁₁` is complete or bipartite or has a balanced skew partition |

The homogeneous pair occurs only in step 5, the double split graphs only in step 3, and from step 7
on the only decomposition is the balanced skew partition.

Every statement of CRST that is a target is written out below, and the target is the statement as
written here, read with the Conventions below and with the corrections listed there. A route may
name a further statement of CRST by its number and page, with a phrase saying what it is about: that
statement is a lemma of CRST's proof and a step of the route, not a target, and the phrase
identifies it without restating it. Sections of this roadmap are always written with the sign §, as
in §4.1. In Layers 4 to 10 a number without that sign, as in "by 8.5", is a statement number of
CRST. `README.md` is normative. `Suggested.lean` states the headline theorems of Layers 1 to 4 and
10 with the definitions they need.

Suggested homes: `TauCeti/Combinatorics/SimpleGraph/Perfect/Berge.lean` and
`TauCeti/Combinatorics/SimpleGraph/Perfect/MinimalImperfect.lean` for Layers 1 and 2,
`TauCeti/Combinatorics/SimpleGraph/Perfect/Decomposition/` for Layers 3 and 4,
`TauCeti/Combinatorics/SimpleGraph/Perfect/Berge/` for Layers 5 to 9, and
`TauCeti/Combinatorics/SimpleGraph/Perfect/Strong.lean` for the two endpoints.

## Conventions

- **Graphs.** A graph is a Mathlib `SimpleGraph V`. `G.induce s`, written `G[s]`, is the graph
  induced on a set `s` of vertices; `G ∖ s` is `G[sᶜ]`; `Gᶜ` is the complement. `H ⊴ G` is Mathlib's
  `SimpleGraph.IsIndContained`: there is an injective map of vertices that preserves and reflects
  adjacency. The decomposition theorem and every statement of Layers 2, 3 and 5 to 10 that mentions
  a decomposition, a colouring of the whole graph or a maximal structure assumes `[Finite V]`; the
  definitions, the statements about Berge graphs in Layer 1, the Roussel–Rubio lemma and the strong
  perfect graph theorem do not. The empty vertex type is allowed throughout.
- **Perfection.** `IsPerfect G` is that of PerfectAndChordalGraphs §2.1: `χ(G[s]) = ω(G[s])` for
  every finite set `s` of vertices, with `χ` Mathlib's `SimpleGraph.chromaticNumber` in `ℕ∞` and `ω`
  Mathlib's `SimpleGraph.cliqueNum` in `ℕ`. It is not redefined here.
- **Complete and anticomplete.** For a set `X` and a vertex `v`, `v` is `X`-complete when it is
  adjacent to every vertex of `X` (so `v ∉ X`), and `X`-anticomplete when it has no neighbour in
  `X`. An edge is `X`-complete when both its ends are. Disjoint sets `X`, `Y` are complete to each
  other when `G.IsCompleteBetween X Y` (Mathlib: every vertex of `X` is adjacent to every vertex of
  `Y`) and anticomplete when `Gᶜ.IsCompleteBetween X Y`, that is, they are disjoint and no edge
  joins them. No new predicate is introduced for either.
- **Connected and anticonnected sets.** A set `X` is connected when `(G.induce X).Preconnected` and
  anticonnected when `(Gᶜ.induce X).Preconnected`; the empty set is both, as in CRST, p. 54. The
  components of a nonempty set `X` are the vertex sets of the connected components of `G[X]`, and
  its anticomponents are those of `Gᶜ[X]`; the empty set has none. "`X` is not connected" therefore
  means that `X` has at least two components.
- **Paths.** Mathlib's `SimpleGraph.Walk.IsPath` is a walk without repeated vertices; it need not be
  induced. An *induced path* of `G` is a walk `p` with `p.IsPath` and `p.toSubgraph.IsInduced`: two
  of its vertices are adjacent in `G` only when they are consecutive. Its length is `p.length`, its
  ends are its first and last vertex, and its interior `P*` is the set of its other vertices. A walk
  of length `0` is an induced path with empty interior. An *antipath* of `G` is an induced path of
  `Gᶜ`. From Layer 3 on, as in CRST, "path" means induced path and "track" means a Mathlib path of
  some auxiliary graph, not necessarily induced (CRST, pp. 53 and 74). A path "in `G ∖ X`" has no
  vertex in `X`; a path "with interior in `A`" has `P* ⊆ A`, written `InteriorSubset p A`. A path
  or antipath is odd or even according to its length.
- **Holes.** A *hole* of `G` is an induced cycle of length at least four: a closed walk `c` with
  `c.IsCycle`, `c.toSubgraph.IsInduced` and `4 ≤ c.length`. An *antihole* is a hole of `Gᶜ`. For `n
  ≥ 3`, a hole or triangle of length `n` exists exactly when `cycleGraph n ⊴ G` (§1.1), and
  statements about the existence of holes use the second form.
- **Berge graphs.** `IsBerge G` says that for no odd `n ≥ 5` is `cycleGraph n` an induced subgraph
  of `G` or of `Gᶜ`.
- **Minimal and minimum.** `G` is *minimal imperfect* when it is not perfect and `G[s]` is perfect
  for every `s ≠ Set.univ`. `G` is *minimum imperfect* when `V` is finite, `G` is Berge and not
  perfect, and every Berge graph on `Fin n` with `n < Nat.card V` is perfect (CRST, p. 52). The
  first notion compares `G` with its own induced subgraphs; the second compares it with all graphs
  on fewer vertices, which the proof of §3.3 needs.
- **Line graphs.** `G.lineGraph` is Mathlib's, with vertex type `G.edgeSet`. "`G` is the line graph
  of a bipartite graph" means that `G ≃g B.lineGraph` for a graph `B` on some `Fin n` with
  `B.IsBipartite` (Mathlib: `B.Colorable 2`); a finite graph isomorphic to the line graph of any
  bipartite graph is one of these, isolated vertices of `B` being irrelevant. The predicate is
  `IsLineGraphOfBipartite G`.
- **Connectivity.** A graph is `k`-connected when Tau Ceti's `SimpleGraph.IsVertexConnected k`
  holds: it has more than `k` vertices and remains connected after deleting fewer than `k` of them.
  This is the convention of CRST, p. 74.
- **Corrected statements.** Three numbered statements of CRST are false as printed and are targets
  in the following forms; each is stated in full where it occurs.
  - CRST 2.5 (p. 62) assumes in addition that `X` is anticonnected (§4.2).
  - In CRST 9.3 (p. 109) the last clause of the fourth outcome, "`f` is not adjacent to `y₁`", is
    replaced by "`f` has a nonneighbour other than `x₁` in `V(Q₁)`" (§6.1).
  - In CRST 18.3 (p. 184) the statement about the parity of the length of `P′` is asserted only when
    `P′` has length at least two (§9.3).

  Two definitions of CRST are read as follows. In the definition of a proper homogeneous pair (p.
  53) the sets of `A`-complete and `A`-anticomplete vertices are taken among the vertices outside
  `A` (§3.2). In the definition of a recalcitrant graph (p. 154), "`G` and `Gᶜ` are not line graphs"
  means that neither is the line graph of a bipartite graph (§7.5).

  Two statements of CRST are read as follows. In CRST 7.1 (p. 92) the edges `e`, `f` are distinct
  (§5.1). In CRST 18.3 (p. 184) both conclusions that follow the assumption that at least two
  vertices of `P` are `Y`-complete are under that assumption (§9.3).

## Layer 1: Berge graphs

### 1.1 Induced paths and holes

Define `IsInducedPath p` for a walk `p`, the interior of a walk, holes and antiholes as in the
Conventions. This section is the API through which every argument of the form "these two paths close
up to an odd hole" is run.

- Restriction and transport: an initial or final segment of an induced path, and its reverse, are
  induced paths; an induced path of `G[s]` maps to an induced path of `G`
  (`SimpleGraph.Embedding.induce`), and an induced path of `G` with support in `s` comes from one of
  `G[s]`; an isomorphism carries induced paths to induced paths.
- Existence: two vertices joined by a walk in `G[s]` are joined by an induced path of `G` with all
  vertices in `s`, namely a walk of least length (`SimpleGraph.Reachable.exists_path_of_dist` gives
  a path of length `dist`; a chord would shorten it).
- Extension: if `p` is an induced path from `u` to `v` and `w ∉ p.support` is adjacent to `v` and to
  no other vertex of `p`, then `p` followed by the edge `vw` is an induced path.
- Cycles: for `n ≥ 3`, `cycleGraph n ⊴ G` if and only if `G` has a closed walk `c` with `c.IsCycle`,
  `c.toSubgraph.IsInduced` and `c.length = n`.
- Closing up: let `p` and `q` be induced paths from `u` to `v`, where `u` and `v` are distinct and
  nonadjacent, with disjoint interiors and no edge between the interior of one and the interior of
  the other. Then `p` followed by the reverse of `q` is a hole of length `p.length + q.length`. Both
  lengths are at least two, since the ends are nonadjacent.
- A vertex `x ∉ p.support` adjacent to both ends of an induced path `p` of length at least two and
  to no interior vertex of `p` gives a hole of length `p.length + 2`.

**Checks.**
- On the path `0 1 2 3` the walk `0 1 2 3` is an induced path; in `cycleGraph 4` it is a path and
  not an induced path, since `0` and `3` are adjacent.
- `cycleGraph 3 ⊴ G` holds for a triangle, and a triangle is not a hole; the bound `4 ≤ c.length` in
  the definition of a hole excludes it.
- In `(cycleGraph 5)ᶜ`, which is a 5-cycle, the walk `0 2 4 1 3 0` is a hole, so `cycleGraph 5` has
  an antihole of length five.

*Needs:* Mathlib `SimpleGraph.Walk`, `SimpleGraph.Walk.IsPath`, `SimpleGraph.Walk.IsCycle`,
`SimpleGraph.Walk.toSubgraph`, `SimpleGraph.Subgraph.IsInduced`, `SimpleGraph.IsIndContained`,
`SimpleGraph.cycleGraph`, `SimpleGraph.Embedding.induce`,
`SimpleGraph.Reachable.exists_path_of_dist`.

### 1.2 Berge graphs

Define `IsBerge G` as in the Conventions (CRST, p. 51: every hole and antihole has even length).

- Complement: `Gᶜ` is Berge if and only if `G` is.
- Induced containment: if `H ⊴ G` and `G` is Berge, then `H` is Berge
  (`SimpleGraph.IsIndContained.trans`, and `SimpleGraph.compl_isIndContained_compl` for the
  complements). In particular induced subgraphs of Berge graphs are Berge, and Berge is invariant
  under isomorphism.
- `isBerge_iff_forall_isCycle`: `G` is Berge if and only if every hole of `G` and every hole of `Gᶜ`
  has even length.
- `G` is Berge if and only if `G[s]` is Berge for every finite set `s`.
- Parity of paths: in a Berge graph, two induced paths as in the closing-up lemma of §1.1 have
  lengths of the same parity. An induced path of odd length at least three whose ends are adjacent
  to a vertex `x` outside it has an interior vertex adjacent to `x`.
- Every bipartite graph is Berge: an odd hole is an odd cycle, and an odd antihole contains a
  triangle when its length is at least seven and is a 5-cycle when its length is five.

**Checks.**
- `cycleGraph 5` and `cycleGraph 7` are not Berge; the complement of `cycleGraph 7` is not Berge and
  has no induced odd cycle of length at least five in itself. `cycleGraph 6`, its complement and
  every complete graph are Berge.
- The bound is `5 ≤ n`, not `3 ≤ n`: with `3 ≤ n` a triangle would not be Berge.
- The numbers of Berge graphs on the labelled vertex sets with `1, …, 6` elements are `1, 2, 8, 64,
  1012, 30824`. These are the numbers of perfect graphs on those sets, by direct computation of both
  properties, in agreement with §10.3 and with the count `1012` of PerfectAndChordalGraphs §2.1.

*Needs:* §1.1; Mathlib `SimpleGraph.IsIndContained.trans`, `SimpleGraph.compl_isIndContained_compl`,
`SimpleGraph.IsBipartite`.

### 1.3 Perfect graphs are Berge

Prove `IsPerfect.isBerge` (CRST, p. 52).

Route: `cycleGraph n` for odd `n ≥ 5` has chromatic number `3`
(`SimpleGraph.chromaticNumber_cycleGraph_of_odd`) and clique number `2`, so it is not perfect; by
the perfect graph theorem (PerfectAndChordalGraphs §4.2) neither is its complement. Perfection
passes to induced subgraphs and across isomorphisms (PerfectAndChordalGraphs §2.1), and to the
complement, so a perfect graph has neither as an induced subgraph. The clique number of `cycleGraph
n` is `2` for `n ≥ 4`, `3` for `n = 3`, `n` for `n ≤ 2`; this is proved here.

**Checks.**
- The converse is the strong perfect graph theorem, §10.3; at this stage it is known only through
  the counts of §1.2.
- The complement of `cycleGraph 7` has `χ = 4` and `ω = 3`.

*Needs:* §1.2; PerfectAndChordalGraphs §2.1, §4.2; Mathlib
`SimpleGraph.chromaticNumber_cycleGraph_of_odd`, `SimpleGraph.cliqueNum`.

### 1.4 Minimal and minimum imperfect graphs

Define `IsMinimalImperfect G` and `IsMinimumImperfect G` as in the Conventions. Throughout this
section `V` is finite.

- A minimal imperfect graph has `χ(G) > ω(G)`: it is not `ω(G)`-colourable, while `G ∖ {v}` is
  `ω(G)`-colourable for every vertex `v`. It has at least five vertices and at least one edge.
- If `S` is a nonempty stable set of a minimal imperfect graph `G`, then `ω(G ∖ S) = ω(G)`: some
  maximum clique of `G` is disjoint from `S`.
- `IsMinimalImperfect Gᶜ ↔ IsMinimalImperfect G` (PerfectAndChordalGraphs §4.2, and `Gᶜ[s] =
  (G[s])ᶜ`).
- `IsMinimumImperfect.isMinimalImperfect`: a minimum imperfect graph is minimal imperfect, because
  its proper induced subgraphs are Berge (§1.2) and have fewer vertices.
- `IsMinimumImperfect.compl`: the complement of a minimum imperfect graph is minimum imperfect
  (§1.2 for the complement of a Berge graph, and PerfectAndChordalGraphs §4.2).
- Existence: if some Berge graph is not perfect, then some graph on some `Fin n` is minimum
  imperfect. Take a finite set `s` with `χ(G[s]) ≠ ω(G[s])`, so that `G[s]` is a finite Berge graph
  that is not perfect, and then a Berge imperfect graph with the least number of vertices.

**Checks.**
- `cycleGraph 5` is minimal imperfect and is not minimum imperfect, since it is not Berge. By §10.3
  no graph is minimum imperfect; the definition is the hypothesis of a proof by contradiction, and
  the theorems of Layer 3 about it are stated so that they can be applied before §10.3.
- The disjoint union of `cycleGraph 5` and one vertex is imperfect and not minimal imperfect.
- A minimal imperfect graph that is not minimum imperfect, `cycleGraph 5`, has a proper induced
  subgraph `G ∖ {v}`, the path on four vertices, that is perfect; the minimality of a minimum
  imperfect graph also covers graphs that are not its subgraphs, which is used in §3.3 for a graph
  with one added vertex.

*Needs:* §1.2, §1.3; PerfectAndChordalGraphs §2.1, §4.2; Mathlib `SimpleGraph.chromaticNumber`,
`SimpleGraph.cliqueNum`, `SimpleGraph.cliqueNum_le_chromaticNumber`.

### Examples

The cycles `cycleGraph n` for `4 ≤ n ≤ 9` and their complements with their holes and antiholes; the
induced paths of `cycleGraph 6`; the Berge graphs on at most six vertices.

### Dependencies

PerfectAndChordalGraphs §2.1 and §4.2. Mathlib `SimpleGraph.Walk`, `SimpleGraph.Walk.IsPath`,
`SimpleGraph.Walk.IsCycle`, `SimpleGraph.Walk.toSubgraph`, `SimpleGraph.Subgraph.IsInduced`,
`SimpleGraph.IsIndContained`, `SimpleGraph.IsIndContained.trans`,
`SimpleGraph.compl_isIndContained_compl`, `SimpleGraph.cycleGraph`, `SimpleGraph.Embedding.induce`,
`SimpleGraph.Reachable.exists_path_of_dist`, `SimpleGraph.IsBipartite`,
`SimpleGraph.chromaticNumber_cycleGraph_of_odd`, `SimpleGraph.cliqueNum_le_chromaticNumber`. No
other layer.

## Layer 2: perfect graphs, star cutsets and the basic classes

Throughout this layer `V` is finite unless a statement says otherwise.

### 2.1 Stable sets meeting all maximum cliques

A *maximum clique* of a finite graph is a clique with `ω(G)` elements. Prove that the following are
equivalent for a finite graph `G` (Trotignon, Lemma 2.1, p. 5):

1. `G` is perfect;
2. for every set `s` and every `v ∈ s`, the graph `G[s]` has a stable set containing `v` that meets
   every maximum clique of `G[s]`;
3. for every nonempty set `s`, the graph `G[s]` has a stable set that meets every maximum clique of
   `G[s]`.

Route (Trotignon, proof of Lemma 2.1): a colour class of a colouring by `ω` colours meets every
maximum clique, since otherwise the other `ω − 1` classes would colour a clique of size `ω`;
conversely, removing a stable set that meets every maximum clique lowers `ω` by one, and induction
on `ω` colours the graph.

**Checks.**
- In `cycleGraph 5` the maximum cliques are the five edges and no stable set, having at most two
  vertices, meets all of them.
- The condition in 3 is on all induced subgraphs: the disjoint union of `cycleGraph 5` and a
  triangle has a stable set meeting its only maximum clique, the triangle, and is not perfect.
- In `cycleGraph 4` the stable set `{0, 2}` meets all four maximum cliques.

*Needs:* PerfectAndChordalGraphs §2.1; Mathlib `SimpleGraph.IsIndepSet`,
`SimpleGraph.exists_isNClique_cliqueNum`, `SimpleGraph.Coloring.isIndepSet_colorClass`.

### 2.2 Clique blow-ups and weighted covers

For `w : V → ℕ` define the *clique blow-up* `G_w` on `Σ v, Fin (w v)`: two distinct vertices
`(v, i)` and `(u, j)` are adjacent when `v = u` or `G.Adj v u`. A vertex of weight `0` is deleted
and a vertex of weight `k` becomes a clique of `k` vertices with the same neighbours. No finiteness
is needed for the first two statements.

- A clique blow-up of a perfect graph is perfect. Route: a finite induced subgraph of the blow-up
  is isomorphic to a graph obtained from a finite induced subgraph of `G` by repeated replication,
  and PerfectAndChordalGraphs §4.1 applies at each step.
- A clique of `G_w` projects to a clique of `G`, and the preimage of a finite clique `K` of `G` is
  a clique of `G_w` with `∑ v ∈ K, w v` elements, the *weight* of `K`. So, for every `k`, every
  finite clique of `G_w` has at most `k` elements if and only if every finite clique of `G` has
  weight at most `k`. When the weights of the finite cliques of `G` are bounded, in particular when
  `V` is finite, `ω(G_w)` is the largest of them.
- The weighted cover theorem (Lovász; in the form of Chvátal–Sbihi, "The Homogeneous Pair Lemma"):
  let `G` be finite and perfect, `w : V → ℕ`, and `k` a number such that every clique of `G` has
  weight at most `k`. Then there are stable sets `S₁, …, S_k` of `G`, not necessarily distinct or
  nonempty, such that every vertex `v` lies in exactly `w v` of them. Route: colour the blow-up with
  `k` colours and let `Sᵢ` be the set of vertices having a copy of colour `i`.

**Checks.**
- For `w = 1` the blow-up is isomorphic to `G`, and the cover is a colouring by `k` colours.
- `G_w` with `w x = 2` and `w = 1` elsewhere is isomorphic to `replicate G x` of
  PerfectAndChordalGraphs §4.1.
- Perfection is needed: on `cycleGraph 5` with `w = 1`, every clique has weight at most `2` and the
  vertices cannot be covered once each by two stable sets.
- On the path `0 1 2` with `w = (1, 2, 1)` the largest weight of a clique is `3`, and `{0, 2}, {1},
  {1}` is a cover.
- The weights need not be bounded on an infinite type: in the complete graph on `ℕ` with `w = 1`
  the finite cliques have every weight, and Mathlib's `cliqueNum` of the blow-up, the supremum in
  `ℕ` of an unbounded set, is `0`. The statement with a bound `k` holds there, and the one about
  `ω(G_w)` does not apply.

*Needs:* PerfectAndChordalGraphs §2.1, §4.1; Mathlib `SimpleGraph.Coloring`,
`SimpleGraph.Coloring.isIndepSet_colorClass`, `SimpleGraph.cliqueNum`.

### 2.3 The star cutset lemma and minimal imperfect graphs

Define `IsStarCutset G S`: `S` has a vertex adjacent to all other vertices of `S`, and `G ∖ S` is
not connected (Chvátal, 1985, in the form of Chvátal–Sbihi, "The Results"). A single vertex whose
deletion disconnects the graph is a star cutset. Prove, for a finite minimal imperfect graph `G`:

- `IsMinimalImperfect.not_isStarCutset`, Chvátal's star cutset lemma: `G` has no star cutset
  (Trotignon, Lemma 4.1, p. 11). Route (Trotignon, proof of Lemma 4.1): let `v` be the centre of `S`
  and `X`, `Y` nonempty with `X ∪ Y = V ∖ S` and no edge between them. `G[S ∪ X]` and `G[S ∪ Y]` are
  perfect, so by §2.1 each has a stable set containing `v` that meets all its maximum cliques; each
  meets `S` only in `v`, so their union is stable, and it meets every maximum clique of `G`, since
  such a clique lies in `S ∪ X` or in `S ∪ Y`. This contradicts §1.4.
- `G` and `Gᶜ` are connected, and `G` has no clique whose deletion disconnects it.
- No homogeneous set: there is no set `Q` with at least two elements and nonempty complement such
  that every vertex outside `Q` is `Q`-complete or `Q`-anticomplete. Route (Chvátal–Sbihi, "The
  Results"): for `q ∈ Q`, the set consisting of `q` and the `Q`-complete vertices is a star cutset
  of `G` if some vertex outside `Q` is `Q`-anticomplete; otherwise `{q}` is a star cutset of `Gᶜ`.
- No dominated vertex: there are no distinct nonadjacent `u`, `v` with every neighbour of `u` a
  neighbour of `v`. Route: colour `G ∖ {u}` with `ω(G)` colours and give `u` the colour of `v`.
- `IsMinimalImperfect.not_antitwins`, Olariu's antitwin lemma: there are no two distinct vertices
  `u`, `v` such that every other vertex is adjacent to exactly one of them. Route (Olariu, 1988):
  let `A`, `B` be the sets of other neighbours of `u` and of `v`. Colour `G ∖ {v}` with `ω` colours
  and let `S` be the class of `u`; by §1.4 a clique `C` of size `ω` avoids `S`, and it contains `v`,
  so `C ∖ {v} ⊆ B` is a clique of size `ω − 1` to which no vertex of `A ∪ B` outside it is complete.
  The same argument in `Gᶜ` gives a stable set `T ⊆ A` of size `α(G) − 1` to which no vertex of `A ∪
  B` outside it is anticomplete. Choose `x ∈ C ∖ {v}` with the fewest neighbours in `T`; it has a
  neighbour `z ∈ T`, some `y ∈ C ∖ {v}` is nonadjacent to `z`, and `y` has a neighbour `w ∈ T`
  nonadjacent to `x`. Then `u z x y w` is an induced 5-cycle avoiding `v`, a proper induced subgraph
  that is not perfect.
- A vertex of degree two: if some vertex of `G` has exactly two neighbours, then `G` is isomorphic
  to `cycleGraph n` for some odd `n ≥ 5`. Route: if `ω(G) ≥ 3`, a colouring of `G ∖ {v}` by `ω(G)`
  colours extends to `v`; so `ω(G) = 2`, `G` is not bipartite, a shortest odd cycle of `G` is
  induced and has length at least five, and by minimality it is all of `G`.

**Checks.**
- `cycleGraph 5`, `cycleGraph 7`, `cycleGraph 9` and the complements of the last two have no star
  cutset, by enumeration of all vertex sets.
- In the path `0 1 2` the set `{1}` is a star cutset; in `cycleGraph 4` the set `{0, 2}` is not,
  since `0` and `2` are nonadjacent, and `{0, 1, 2}` is not, since its deletion leaves one vertex.
- In `cycleGraph 5` every vertex has degree two, and it is the case `n = 5` of the last statement.
- Antitwins exist in perfect graphs: in the path `0 1 2` the vertices `0` and `1` are antitwins, the
  remaining vertex `2` being adjacent to `1` and not to `0`. In the path `0 1 2 3` the vertices `0`
  and `2` are not antitwins, since `1` is adjacent to both.

*Needs:* §1.4, §2.1; PerfectAndChordalGraphs §2.1, §4.2; Mathlib `SimpleGraph.Preconnected`,
`SimpleGraph.induce`, `SimpleGraph.cycleGraph`.

### 2.4 Bipartite graphs and their complements

- `isPerfect_of_isBipartite`: every bipartite graph is perfect, with no finiteness assumed. An
  induced subgraph on a finite set `s` is `2`-colourable; if it has an edge then `χ = ω = 2`, if it
  has a vertex and no edge then `χ = ω = 1`, and for `s = ∅` both are `0`.
- The complement of a bipartite graph is perfect, by PerfectAndChordalGraphs §4.2.

**Checks.**
- `cycleGraph 6` is bipartite, and its complement, the triangular prism, has `χ = ω = 3`.
- Bipartite graphs are comparability graphs (PerfectAndChordalGraphs §3.1), so the first statement
  also follows from PerfectAndChordalGraphs §3.2; the proof here does not use it.

*Needs:* PerfectAndChordalGraphs §2.1, §4.2; Mathlib `SimpleGraph.IsBipartite`,
`SimpleGraph.Colorable.chromaticNumber_le`, `SimpleGraph.cliqueNum_le_chromaticNumber`.

### 2.5 Line graphs of bipartite graphs

Prove `isPerfect_lineGraph`: if `B` is bipartite then `B.lineGraph` is perfect (König; CRST, p. 53).
No finiteness is assumed. Its complement is then perfect by PerfectAndChordalGraphs §4.2.

- Stars and triangles: in a graph without triangles, a nonempty set of pairwise meeting edges has a
  common end. So a nonempty clique of the line graph of a triangle-free graph `B` is a set of edges
  at one vertex; the empty clique is excluded because the vertex type of `B` may be empty.
- For a finite set `s` of edges of `B`, let `B_s` be the graph with edge set `s`. Then
  `B.lineGraph[s]` is isomorphic to `B_s.lineGraph`, `B_s` is bipartite, `ω(B_s.lineGraph)` is the
  largest degree `Δ(B_s)`, and `χ(B_s.lineGraph) ≤ Δ(B_s)` by the next statement.
- König's theorem for line graphs: if `B` is a bipartite simple graph with finitely many edges, on
  any vertex type, and every vertex of `B` lies on at most `k` edges, then `B.lineGraph` is
  `k`-colourable. On a finite vertex type this is the simple-graph corollary of
  `exists_edgeColoring_iff` that GraphConnectivityAndFlows §6.9 lists among its targets, and it is
  not restated here. Route on any vertex type: restrict `B` to the finite set of ends of its edges,
  which keeps it bipartite, keeps the degree of each of these vertices and does not change the line
  graph up to isomorphism, and apply that corollary.

**Checks.**
- The line graph of `K_{3,3}` has nine vertices, `χ = ω = 3`, is isomorphic to its complement, and
  has neither a skew partition nor a proper 2-join (§3.1, §3.3).
- Bipartiteness is needed: `cycleGraph 5` is its own line graph.
- The star `K_{1,3}` and the triangle have the same line graph, a triangle; only the first is
  bipartite, and the first statement above fails for the triangle, whose three edges pairwise meet
  without a common end.

*Needs:* PerfectAndChordalGraphs §2.1; GraphConnectivityAndFlows §6.9; Mathlib
`SimpleGraph.lineGraph`, `SimpleGraph.lineGraph_adj_iff_exists`, `SimpleGraph.IsBipartite`,
`SimpleGraph.IsBipartite.subgraph`.

### 2.6 Double split graphs

Define `doubleSplitGraph ε` for `ε : Fin m → Fin n → Bool` on `(Fin m × Bool) ⊕ (Fin n × Bool)`,
with `aᵢ = inl (i, false)`, `bᵢ = inl (i, true)`, `cⱼ = inr (j, false)`, `dⱼ = inr (j, true)` (CRST,
p. 52):

- `aᵢ bᵢ` is an edge, and there is no edge between `{aᵢ, bᵢ}` and `{aₖ, bₖ}` for `i ≠ k`;
- `cⱼ dⱼ` is a nonedge, and all four edges between `{cⱼ, dⱼ}` and `{cₗ, dₗ}` are present for `j ≠
  l`;
- between `{aᵢ, bᵢ}` and `{cⱼ, dⱼ}` there are exactly two edges, without a common end: `aᵢ cⱼ` and
  `bᵢ dⱼ` when `ε i j = false`, and `aᵢ dⱼ` and `bᵢ cⱼ` when `ε i j = true`.

`IsDoubleSplit G` says that `G` is isomorphic to `doubleSplitGraph ε` for some `m, n ≥ 2` and some
`ε`. Prove:

- `isPerfect_doubleSplitGraph`: `doubleSplitGraph ε` is perfect, for all `m`, `n`.
- The complement of `doubleSplitGraph ε`, for `ε : Fin m → Fin n → Bool`, is isomorphic to
  `doubleSplitGraph ε′` for some `ε′ : Fin n → Fin m → Bool`; so `IsDoubleSplit Gᶜ ↔ IsDoubleSplit
  G` (CRST, p. 53).

Route for perfection, by a direct colouring (CRST leave this to the reader). Let `s` be a finite set
of vertices, `J` the set of `j` with `cⱼ ∈ s` or `dⱼ ∈ s`, and `k = #J`; then `ω ≥ k`. Call `x ∈ s`
among the `a`s and `b`s *full* when its neighbour in `{cⱼ, dⱼ}` lies in `s` for every `j ∈ J`; a
full vertex with these neighbours is a clique of size `k + 1`. If `k = 0` the graph is a matching
with isolated vertices. If no vertex is full, colour `cⱼ` and `dⱼ` by `j`, and colour a vertex `x`
by some `j ∈ J` for which the neighbour of `x` in `{cⱼ, dⱼ}` is not in `s`; then `aᵢ` and `bᵢ` get
different colours, because the member of `{cⱼ, dⱼ}` in `s` is a neighbour of the other one. If some
vertex is full and some `j₀ ∈ J` has both `c_{j₀}, d_{j₀} ∈ s`, colour `c_{j₀}` by `j₀`, `d_{j₀}` by
a new colour, the other `cⱼ`, `dⱼ` by `j`, and every `x` by the colour of its nonneighbour in
`{c_{j₀}, d_{j₀}}`. If some vertex is full and no such `j₀` exists, colour as in the case without
full vertices and give the full vertices one new colour; they are pairwise nonadjacent, because each
pair `{cⱼ, dⱼ}` with `j ∈ J` has exactly one member in `s`, so that `aᵢ` and `bᵢ` are not both full.
In each case the number of colours is at most the size of a clique.

**Checks.**
- For `m = n = 2` there are sixteen `ε` and two graphs up to isomorphism, each with `8` vertices and
  `14` edges and each isomorphic to its own complement. One is the line graph of `K_{3,3}` with one
  edge deleted, for example for `ε = ((false, false), (false, true))`; the other, for example for
  constant `ε`, is the double diamond of §8.1.
- All `144` graphs `doubleSplitGraph ε` with `(m, n) ∈ {(2, 2), (2, 3), (3, 2)}` are perfect, by
  computing `χ` and `ω` of every induced subgraph.
- For `m = n = 1` and `ε = false` the graph is the path `d₁ b₁ a₁ c₁` on four vertices. It is
  perfect and is not a double split graph, since `IsDoubleSplit` asks for `m, n ≥ 2`; a double split
  graph has at least eight vertices.
- For `m = n = 2` each of the two graphs has exactly one skew partition, with `A` the `a`s and `b`s
  and `B` the `c`s and `d`s, and it is not balanced (§3.3): `c₁ aᵢ bᵢ d₁` or `d₁ aᵢ bᵢ c₁` is an
  induced path of length three between the nonadjacent `c₁`, `d₁` with interior in `A`.

*Needs:* PerfectAndChordalGraphs §2.1; Mathlib `SimpleGraph.fromRel`, `SimpleGraph.Coloring.mk`,
`SimpleGraph.Colorable.chromaticNumber_le`, `SimpleGraph.cliqueNum_le_chromaticNumber`.

### 2.7 Basic graphs

Define `IsBasic G`: `G` or `Gᶜ` is bipartite, or `G` or `Gᶜ` is the line graph of a bipartite graph,
or `G` is a double split graph (CRST, p. 53). Prove `IsBasic.isPerfect` from §2.4, §2.5, §2.6 and
the invariance of perfection under isomorphism, and `IsBasic Gᶜ ↔ IsBasic G` from §2.6.

**Checks.**
- Every complete graph is basic, its complement being bipartite; every graph on at most four
  vertices is basic.
- `cycleGraph 5` is not basic, as it is not perfect.
- The classes overlap: the line graph of `K_{3,3}` minus an edge is a line graph of a bipartite
  graph, the complement of one, and a double split graph (CRST, p. 72).
- The even prism on nine vertices, two triangles `a₁ a₂ a₃`, `b₁ b₂ b₃` joined by three paths `aᵢ mᵢ
  bᵢ`, is basic: it is the line graph of the bipartite graph formed by three paths of length three
  between two vertices. Neither it nor its complement has a proper 2-join, and it has no proper
  homogeneous pair and no skew partition (§3.1 to §3.3), so the decomposition theorem holds for it
  only through the basic classes. The same is true of the line graph of `K_{3,3}` and of `cycleGraph
  6`.

*Needs:* §2.4, §2.5, §2.6; PerfectAndChordalGraphs §2.1, §4.2.

### Examples

`cycleGraph 5` without a stable set meeting its maximum cliques; the weighted cover of the path `0 1
2`; the star cutsets of paths and the absence of star cutsets in odd cycles and their complements;
the line graphs of `K_{3,3}` and of `K_{3,3}` minus an edge; the two double split graphs on eight
vertices with their colourings; the even prism on nine vertices.

### Dependencies

Layer 1. PerfectAndChordalGraphs §2.1, §4.1, §4.2. GraphConnectivityAndFlows §6.9. Mathlib
`SimpleGraph.IsIndepSet`, `SimpleGraph.exists_isNClique_cliqueNum`, `SimpleGraph.Coloring`,
`SimpleGraph.Coloring.mk`, `SimpleGraph.Coloring.isIndepSet_colorClass`,
`SimpleGraph.Colorable.chromaticNumber_le`, `SimpleGraph.cliqueNum_le_chromaticNumber`,
`SimpleGraph.IsBipartite`, `SimpleGraph.IsBipartite.subgraph`, `SimpleGraph.lineGraph`,
`SimpleGraph.lineGraph_adj_iff_exists`, `SimpleGraph.fromRel`, `SimpleGraph.Preconnected`.

## Layer 3: decompositions

From this layer on, "path" means induced path, as in the Conventions. In this layer `V` is finite.

### 3.1 2-joins

A *2-join* of `G` is a partition `(X₁, X₂)` of the vertices together with sets `A₁, B₁ ⊆ X₁` and
`A₂, B₂ ⊆ X₂`, all four nonempty, with `A₁ ∩ B₁ = ∅ = A₂ ∩ B₂`, such that the edges between `X₁` and
`X₂` are exactly the pairs of `A₁ × A₂` and of `B₁ × B₂` (Cornuéjols and Cunningham, 1985;
Cornuéjols, §3, where each side is also required to have at least three vertices; the theorem on
blocks below does not use that requirement, and the corollary assumes it). Define this notion with
the four sets as data. The 2-join is *proper*, `IsProperTwoJoin G X₁ X₂` for some choice of the
four sets, when in addition, for `i = 1, 2` (CRST, p. 53), the side `Xᵢ` satisfies the two
conditions that `IsProperTwoJoinSide G Xᵢ Aᵢ Bᵢ` records:

- every component of `Xᵢ` meets both `Aᵢ` and `Bᵢ`, and
- if `Aᵢ = {a}`, `Bᵢ = {b}` and `G[Xᵢ]` is a path from `a` to `b`, then this path has odd length at
  least three.

"`G[Xᵢ]` is a path from `a` to `b`" means that some induced path of `G` from `a` to `b` has vertex
set `Xᵢ`. Each side of a proper 2-join has at least three vertices: a side with two vertices `a`,
`b` would be the path `ab` of length one.

For a 2-join, a *block for `X₁`* is a set `S₁ = X₁ ∪ V(P)`, where `P` is a path from a vertex of
`A₂` to a vertex of `B₂` with all vertices in `X₂`, of the least length among the walks of `G[X₂]`
from `A₂` to `B₂`; if there is no such walk, a block is a set `X₁ ∪ {p, q}` with `p ∈ A₂` and `q ∈
B₂`. A block for `X₂` is defined in the same way (Cornuéjols, §3, the definition of blocks). The
interior of `P` is disjoint from `A₂ ∪ B₂`, so the vertices of `P` adjacent to `X₁` are its two
ends.

Prove:

- Parity: in a Berge graph with a 2-join in which both `G[X₁]` and `G[X₂]` contain a walk from `Aᵢ`
  to `Bᵢ`, all paths from a vertex of `Aᵢ` to a vertex of `Bᵢ` with interior in `Xᵢ ∖ (Aᵢ ∪ Bᵢ)`,
  for `i = 1` and `i = 2` together, have lengths of the same parity: one from each side closes up to
  a hole (§1.1).
- Replication with a deleted edge (Cornuéjols, §3, Claim 2 of the proof of the 2-join theorem): let
  `uv` be an edge of a graph `Γ` whose ends have no common neighbour, and let `H` be obtained from
  `replicate Γ v` (PerfectAndChordalGraphs §4.1) by deleting the edge between `u` and the new
  vertex. Then `H` is perfect if and only if `Γ` is.
- The theorem of Cornuéjols and Cunningham (Cornuéjols, Theorem 3.2, p. 550): for a 2-join of a
  finite graph `G` with blocks `S₁`, `S₂`, the graph `G` is perfect if and only if `G[S₁]` and
  `G[S₂]` are perfect.
- The corollary of that theorem (Cornuéjols, Corollary 3.3, p. 552): a minimal imperfect graph with
  a 2-join whose two sides have at least three vertices each is isomorphic to `cycleGraph n` for
  some odd `n ≥ 5`.
- `IsMinimalImperfect.not_isProperTwoJoin`: no minimal imperfect graph admits a proper 2-join (CRST,
  p. 56, citing Cornuéjols and Cunningham, for minimum imperfect graphs).

Route for the theorem (Cornuéjols, §3, proof of the 2-join theorem). Blocks are induced subgraphs,
which gives one direction. For the other, let `U` be a set of vertices, `ω = ω(G[U])`, and `aᵢ =
ω(G[Aᵢ ∩ U])`, `bᵢ = ω(G[Bᵢ ∩ U])`, so that `a₁ + a₂ ≤ ω` and `b₁ + b₂ ≤ ω`. Using the perfection of
the block `Sᵢ`, clique blow-ups of the marker path `P` (§2.2) and, when `P` is odd, the replication
with a deleted edge, colour `G[Xᵢ ∩ U]` with `ω` colours so that `Aᵢ ∩ U` uses exactly `aᵢ` colours,
`Bᵢ ∩ U` exactly `bᵢ`, and the number of colours common to both is `max (0, aᵢ + bᵢ − ω)` when the
marker path is odd and `min (aᵢ, bᵢ)` when it is even (Claim 3). The two marker paths have the same
parity: together they form a hole in the block `G[S₁]`, which is perfect and therefore Berge (§1.3).
Renaming the colours on the two sides then gives a colouring of `G[U]` by `ω` colours (Claim 4); the
cases where some `Aᵢ ∩ U` or `Bᵢ ∩ U` is empty, or where a side has no walk from `Aᵢ` to `Bᵢ`, are
treated directly.

Route for the corollary and the last statement. If `G` is minimal imperfect, some block, say `S₁`,
induces an imperfect graph, so `S₁ = V`; as `X₂` has at least three vertices, `X₂` is the vertex set
of the marker path, and an interior vertex of it has degree two in `G`, so `G` is an odd cycle by
§2.3. If the 2-join is proper, `X₂` is then a path from the one vertex of `A₂` to the one vertex of
`B₂`, of odd length at least three, so it has an even number of vertices; `X₁` is the remaining path
of the odd cycle, from the one vertex of `A₁` to the one vertex of `B₁`, and its length `n − #X₂ −
1` is even, which contradicts properness.

**Checks.**
- `cycleGraph 8` has exactly four proper 2-joins, the partitions into two paths on four vertices;
  `cycleGraph 10` has exactly ten; `cycleGraph n` has none for `n ∈ {4, 5, 6, 7, 9, 11}`, and the
  complement of `cycleGraph n` has none for `4 ≤ n ≤ 9`. These are counts of unordered partitions by
  enumeration.
- The partition of `cycleGraph 6` into two paths on three vertices is a 2-join and is not proper:
  the sides are paths of length two.
- The parity condition is needed for the theorem as stated: with "length at least three" in place of
  "odd length at least three", the partition of `cycleGraph 9` into paths on four and five vertices
  would be a proper 2-join of a minimal imperfect graph.
- The partition of `cycleGraph 7` into paths on four and three vertices is a 2-join with both sides
  of at least three vertices, as the corollary allows for an odd cycle.
- For the 2-join of `cycleGraph 8` the blocks are the whole graph, and the theorem is the trivial
  statement that `cycleGraph 8` is perfect if and only if it is.
- The long odd prism on eight vertices, two triangles joined by two edges and a path of length
  three, is Berge and has exactly one proper 2-join.

*Needs:* §1.1 to §1.4, §2.2, §2.3; PerfectAndChordalGraphs §2.1, §4.1; Mathlib
`SimpleGraph.Reachable`, `SimpleGraph.induce`, `SimpleGraph.cycleGraph`.

### 3.2 Homogeneous pairs

For a set `Q`, a vertex outside `Q` is *`Q`-partial* when it has a neighbour and a nonneighbour in
`Q`. A *homogeneous pair* in the sense of Chvátal and Sbihi is a pair `(Q₁, Q₂)` of disjoint sets
such that every `Q₁`-partial vertex lies in `Q₂`, every `Q₂`-partial vertex lies in `Q₁`, at least
one of `Q₁`, `Q₂` has at least two elements, and at least two vertices lie outside `Q₁ ∪ Q₂`
(Chvátal–Sbihi, "The Results").

A *proper homogeneous pair*, `IsProperHomogeneousPair G A B`, is a pair of disjoint nonempty sets
`A`, `B` such that (CRST, p. 53, read as in the Conventions):

- every vertex outside `A ∪ B` is `A`-complete or `A`-anticomplete, and `B`-complete or
  `B`-anticomplete;
- every vertex of `A` has a neighbour and a nonneighbour in `B`, and every vertex of `B` has a
  neighbour and a nonneighbour in `A`;
- among the vertices outside `A ∪ B` there is one complete to both `A` and `B`, one complete to `A`
  and anticomplete to `B`, one anticomplete to `A` and complete to `B`, and one anticomplete to
  both.

Prove:

- `isProperHomogeneousPair_compl`: `(A, B)` is a proper homogeneous pair of `Gᶜ` if and only if it
  is one of `G`; the same holds for homogeneous pairs in the sense of Chvátal and Sbihi.
- A proper homogeneous pair is a homogeneous pair: both sets have at least two elements, and four
  vertices lie outside.
- The homogeneous pair lemma (Chvátal–Sbihi, "The Results" and "The Homogeneous Pair Lemma"): no
  minimal imperfect graph has a homogeneous pair. Hence
  `IsMinimalImperfect.not_isProperHomogeneousPair` (CRST, p. 56).

Route (Chvátal–Sbihi, "The Homogeneous Pair Lemma"). Let `G` be minimal imperfect with a homogeneous
pair `(Q₁, Q₂)`. By §2.3 neither `G` nor `Gᶜ` has a star cutset or a homogeneous set, and from this:
some edge and some nonedge join `Q₁` to `Q₂`; some vertex is complete to `Q₁` and anticomplete to
`Q₂`; some vertex is complete to `Q₂` and anticomplete to `Q₁`. Let `H` be obtained from `G ∖ (Q₁ ∪
Q₂)` by adding four vertices `u₁, u₂, v₁, v₂` with the edges `u₁v₂`, `u₂v₁`, `v₁v₂`, and with `uᵢ`,
`vᵢ` adjacent to the `Qᵢ`-complete vertices. Every induced subgraph of `H` is isomorphic to a proper
induced subgraph of `G` or contains some `uᵢ` together with `vᵢ`, whose neighbours include those of
`uᵢ`; so `H` is perfect, by §2.3 (no dominated vertex). Let `F` be obtained from `G[Q₁ ∪ Q₂]` by
adding two adjacent vertices `x₁`, `x₂` with `xᵢ` complete to `Qᵢ`; every induced subgraph of `F` is
isomorphic to a proper induced subgraph of `G` or contains the antitwins `x₁`, `x₂`, so `F` is
perfect, by §2.3 (Olariu). With the weights `w(u₁) = ω(Q₁)`, `w(v₁) = ω(Q₁ ∪ Q₂) − ω(Q₂)`, `w(u₂) =
ω(Q₂)`, `w(v₂) = ω(Q₁ ∪ Q₂) − ω(Q₁)` and `1` elsewhere, let `k` be the largest weight of a clique of
`H`; a clique of that weight gives a clique of size `k` in `G`. The weighted cover theorem (§2.2)
covers `H` by `k` stable sets; sorting them by which of the pairs `{uᵢ, vᵢ}` they meet and applying
§2.2 to `F`, with the weights of `x₁` and `x₂` the numbers of sets that meet only the second and
only the first pair, gives stable sets of `G[Q₁ ∪ Q₂]` that combine with those of `H` into `k`
stable sets covering `G`. So `χ(G) ≤ k ≤ ω(G)`, which contradicts §1.4.

**Checks.**
- On eight vertices, let `A = {a₁, a₂}`, `B = {b₁, b₂}` with the edges `a₁b₁`, `a₂b₂`, a vertex
  adjacent to `a₁, a₂`, a vertex adjacent to `b₁, b₂`, a vertex adjacent to all four and an isolated
  vertex. This graph is Berge, `(A, B)` and `(B, A)` are its only proper homogeneous pairs, and the
  same holds in the complement.
- In that example no vertex of `A` has a neighbour in `A`. If the `A`-anticomplete vertices were
  taken among all vertices, as the wording of CRST allows, `a₁` would be `A`-anticomplete and the
  pair would not qualify in `G`, although it would in `Gᶜ`; the definition here is invariant under
  complementation, which the decomposition theorem needs (§7.4).
- The graph `H₀` of Chvátal and Sbihi on `{a, …, h}` with the edges `ab, ac, ae, af, bd, be, bf, cd,
  cg, ch, dg, dh, eg, fh` is perfect and isomorphic to its complement; `({a, b}, {c, d})` is a
  homogeneous pair, and `H₀` has no proper homogeneous pair. So the first notion is strictly weaker,
  and the lemma is stated for it.
- The size conditions matter (Chvátal–Sbihi, "The Results"): without "at least two elements", any
  two vertices of a graph with at least four vertices would form a homogeneous pair of singletons.
- Odd cycles and their complements on five, seven and nine vertices have no proper homogeneous pair,
  by enumeration.

*Needs:* §1.4, §2.2, §2.3; PerfectAndChordalGraphs §2.1; Mathlib `SimpleGraph.induce`,
`SimpleGraph.cliqueNum`.

### 3.3 Skew partitions and balanced pairs

A *skew partition* of `G` is a partition `(A, B)` of the vertices such that `A` is not connected and
`B` is not anticonnected: `IsSkewPartition G A B` (Chvátal, 1985; CRST, p. 54). For disjoint sets
`A`, `B`, the pair `(A, B)` is *balanced*, `IsBalanced G A B`, when there is no odd path between
nonadjacent vertices of `B` with interior in `A`, and no odd antipath between adjacent vertices of
`A` with interior in `B` (CRST, p. 54). A *balanced skew partition* is a skew partition `(A, B)`
with `(A, B)` balanced: `IsBalancedSkewPartition G A B`.

Prove:

- `(A, B)` is a skew partition of `G` if and only if `(B, A)` is one of `Gᶜ`; `(A, B)` is balanced
  in `G` if and only if `(B, A)` is balanced in `Gᶜ`; hence `isBalancedSkewPartition_compl`.
- If `(A, B)` is balanced and `A′ ⊆ A`, `B′ ⊆ B`, then `(A′, B′)` is balanced.
- If `(A, B)` is a skew partition and some vertex of `B` is adjacent to all other vertices of `B`,
  then `B` is a star cutset (§2.3).
- `IsMinimumImperfect.not_isBalancedSkewPartition`: no minimum imperfect graph admits a balanced
  skew partition (CRST 1.5, p. 55; Trotignon, Theorem 4.4, p. 13).

Route for the last statement (CRST, proof of 1.5, pp. 55–56). Let `B₁` be an anticomponent of `B`
and `G′` the graph obtained from `G` by adding a vertex `z` with neighbour set `B₁`. Balancedness
gives that `G′` is Berge. Let `s = ω(B₁)` and `t = ω(G)`. For each component `Aᵢ` of `A`, the graph
`G′[B ∪ Aᵢ ∪ {z}]` is Berge and has fewer vertices than `G`: at least two vertices of `G` lie
outside `Aᵢ ∪ B`, since otherwise `A` would be a star cutset of `Gᶜ`, which is minimal imperfect
(§1.4, §2.3). So it is perfect, and so is its clique blow-up in which `z` has weight `t − s` (§2.2);
its cliques have at most `t` vertices, and a colouring of it by `t` colours gives a set `Cᵢ ⊆ Aᵢ`
with `ω(Cᵢ ∪ B₁) = s` and `ω((Aᵢ ∖ Cᵢ) ∪ (B ∖ B₁)) ≤ t − s`. With `C` the union of `B₁` and the
`Cᵢ`, the graphs `G[C]` and `G[V ∖ C]` are perfect with clique numbers at most `s` and `t − s`, so
`G` is `t`-colourable, which contradicts §1.4.

**Checks.**
- The path `0 1 2 3` has exactly one skew partition, `({0, 3}, {1, 2})`, and it is balanced. A cycle
  `cycleGraph n` with `n ≥ 4` has none, and hence neither has its complement: for `n ≥ 5` the second
  part would be an edge, or a vertex with its two neighbours, and deleting either from the cycle
  leaves a path; for `n = 4` this is checked by enumeration.
- An unbalanced skew partition of a Berge graph: on `{0, …, 5}` take the triangle `0 1 4`, the
  4-cycle `0 1 2 3` and the isolated vertex `5`. Then `({1, 2, 5}, {0, 3, 4})` is a skew partition,
  and `3 2 1 4` is a path of length three between the nonadjacent vertices `3`, `4` of the second
  set with interior in the first. The same graph has balanced skew partitions, for example `({4, 5},
  {0, 1, 2, 3})`.
- Every Berge graph on at most six vertices that has a skew partition has a balanced one, by
  enumeration; the double split graphs on eight vertices (§2.6) have a skew partition and no
  balanced one. This is why the double split graphs are a basic class (CRST, p. 54).
- A star cutset need not give a skew partition: a single vertex `v` whose deletion disconnects the
  graph is a star cutset, and `(V ∖ {v}, {v})` is not a skew partition, since a set with one element
  is anticonnected.
- On the empty vertex type and on one vertex there is no skew partition.

*Needs:* §1.1, §1.2, §1.4, §2.2, §2.3; PerfectAndChordalGraphs §2.1, §4.2; Mathlib
`SimpleGraph.Preconnected`, `SimpleGraph.induce`, `IsCompl`.

### Examples

The proper 2-joins of `cycleGraph 8`; the eight-vertex graph with a proper homogeneous pair and the
graph `H₀`; the skew partitions of the path on four vertices, of the six-vertex example and of the
double split graphs on eight vertices.

### Dependencies

Layers 1 and 2. PerfectAndChordalGraphs §2.1, §4.1, §4.2. Mathlib `SimpleGraph.Reachable`,
`SimpleGraph.Preconnected`, `SimpleGraph.induce`, `SimpleGraph.cycleGraph`, `SimpleGraph.cliqueNum`,
`IsCompl`.

## Layer 4: the Roussel–Rubio lemma and skew partitions

In this layer `G` is a Berge graph. The lemma of §4.1 needs no finiteness; in §4.2 to §4.4 the
vertex type is finite, as throughout CRST.

### 4.1 The Roussel–Rubio lemma

Let `P` be a path of length at least two with vertices `p₁, …, pₙ` in order. A *leap* for `P` is a
pair of nonadjacent vertices `a`, `b` such that the edges between `{a, b}` and `V(P)` are exactly
`ap₁, ap₂, apₙ, bp₁, bpₙ₋₁, bpₙ` (CRST, p. 60).

Prove the lemma in the form that also records parities (Roussel and Rubio, 2001; Trotignon, Lemma
7.1, p. 20): let `X` be an anticonnected set and `P` a path in `G ∖ X` whose ends are `X`-complete.
Then one of the following holds:

1. `P` has even length and an even number of `X`-complete edges;
2. `P` has odd length and an odd number of `X`-complete edges;
3. `P` has odd length at least three and `X` contains a leap for `P`;
4. `P` has length three, and its two internal vertices are the ends of an odd antipath with interior
   in `X`.

Deduce `IsBerge.rousselRubio`, CRST 2.1 (p. 60): if `P` has odd length, then some edge of `P` is
`X`-complete, or `P` has length at least five and `X` contains a leap for `P`, or `P` has length
three and there is an odd antipath with interior in `X` joining the internal vertices of `P`. A leap
`a`, `b` for a path `p₁ p₂ p₃ p₄` gives the antipath `p₂ b a p₃`.

Route (Trotignon, proof of Lemma 7.1, pp. 21–23): induction on the number of vertices of `P` and `X`
together. If an internal vertex of `P` is `X`-complete, split `P` there. If `X` is a stable set and
outcome 3 fails, mark the vertices of `P` with a neighbour in `X`; the subpaths between consecutive
marked vertices have even length or length one, the ends of each of length one have a common
neighbour in `X`, and inclusion and exclusion over the subsets of `X` gives the parity. Otherwise
take a longest induced path `Q` of `Gᶜ[X]`, with ends `u`, `v`; it has odd length at least three,
the sets `X ∖ {u}`, `X ∖ {v}` and `X ∖ {u, v}` are anticonnected, and the induction hypothesis for
these three sets gives an edge of `P` whose ends are complete to `X ∖ {u, v}` and which is complete
to neither `X ∖ {u}` nor `X ∖ {v}`; this forces `P` to have length three and gives outcome 4. For an
infinite set `X`, choose for each edge of `P` that is not `X`-complete a vertex of `X` nonadjacent
to one of its ends, and apply the lemma to a finite anticonnected subset of `X` containing these
vertices.

**Checks.**
- The hypothesis that `X` is anticonnected is needed: on `{x₁, x₂, p₁, p₂, p₃, p₄}` with the edges
  `x₁x₂`, `p₁p₂`, `p₂p₃`, `p₃p₄`, `x₁p₁`, `x₁p₂`, `x₁p₄`, `x₂p₁`, `x₂p₃`, `x₂p₄`, the graph is
  Berge, the ends of `P = p₁ p₂ p₃ p₄` are complete to `X = {x₁, x₂}`, and none of the three
  outcomes of CRST 2.1 holds.
- A leap: the path `p₁ ⋯ p₆` with `a` adjacent to `p₁, p₂, p₆` and `b` adjacent to `p₁, p₅, p₆` is a
  Berge graph on eight vertices, a prism; for `X = {a, b}` no edge of `P` is `X`-complete and the
  second outcome holds.
- For `X = {x}` the lemma says that an odd path whose ends are adjacent to `x` has an edge with both
  ends adjacent to `x`: otherwise `x` closes a subpath to an odd hole.
- The three outcomes of CRST 2.1 hold on a sample of `78578` triples `(G, X, P)` with `G` a random
  Berge graph on six to nine vertices and `X` anticonnected with at most three elements; the third
  outcome occurs `379` times and the second twice.

*Needs:* §1.1, §1.2; Mathlib `SimpleGraph.Walk.getVert`, `SimpleGraph.Walk.edges`.

### 4.2 Corollaries of the Roussel–Rubio lemma

A *triangle* is a set of three pairwise adjacent vertices. A vertex `v` *can be linked onto* a
triangle `{a₁, a₂, a₃}` via paths `P₁, P₂, P₃` when the three paths are pairwise vertex-disjoint,
`aᵢ` is an end of `Pᵢ`, `aᵢaⱼ` is the only edge between `V(Pᵢ)` and `V(Pⱼ)` for `i ≠ j`, and `v` has
a neighbour in each `Pᵢ`. An anticonnected set `X` can be linked onto the triangle when the same
holds with the last condition replaced by: each `Pᵢ` contains an `X`-complete vertex. For a hole `C`
and an edge `e = uv` of it, a *leap for `C` at `uv`* is a leap for the path `C ∖ e` in the graph `G`
with the edge `e` deleted, and a *hat for `C` at `uv`* is a vertex adjacent to `u` and `v` and to no
other vertex of `C` (CRST, pp. 61, 63, 65).

Prove, for a Berge graph `G`:

- **CRST 2.2** (p. 60). Let `X` be anticonnected and `P` an odd path in `G ∖ X` with `X`-complete
  ends and no `X`-complete edge. Then every `X`-complete vertex has a neighbour in `P*`.
- **CRST 2.3** (p. 61). Let `X` be anticonnected, `P` a path or hole in `G ∖ X`, and `Q` a subpath
  of `P` with `X`-complete ends. Then the number of `X`-complete edges of `Q` has the parity of the
  length of `Q`, or the ends of `Q` are the only `X`-complete vertices of `P`. If `P` is a hole, it
  has an even number of `X`-complete edges, or exactly two `X`-complete vertices and they are
  adjacent.
- **CRST 2.4** (p. 61). If `v` can be linked onto a triangle, then `v` is adjacent to at least two
  of its vertices.
- **CRST 2.5** (p. 62, with `X` anticonnected). Let `X` be anticonnected and `P = p₁ ⋯ pₙ` an odd
  path in `G ∖ X` with `p₁`, `pₙ` `X`-complete and no `X`-complete edge, and let `v` be
  `X`-complete. Then `v` is adjacent to one of `p₁`, `p₂`, or the only neighbour of `v` in `P*` is
  `pₙ₋₁`.
- **CRST 2.6** (p. 62). If `A`, `B` are disjoint and some vertex outside `A ∪ B` is complete to `B`
  and anticomplete to `A`, then `(A, B)` is balanced.
- **CRST 2.7** (p. 62). Let `(A, B)` be balanced and `C` disjoint from `A ∪ B`. If `A` is connected,
  every vertex of `B` has a neighbour in `A`, and `A` is anticomplete to `C`, then `(C, B)` is
  balanced. If `B` is anticonnected, no vertex of `A` is `B`-complete, and `B` is complete to `C`,
  then `(A, C)` is balanced.
- **CRST 2.8** (p. 63). Let `X` be anticonnected and linked onto a triangle `{a₁, a₂, a₃}` via `P₁,
  P₂, P₃`, where `Pᵢ` has ends `aᵢ`, `bᵢ` and `bᵢ` is the only `X`-complete vertex of `Pᵢ`. Then at
  least two of the three paths have length `0`, or one has length `0` and the other two have length
  `1`; in the second case, with `P₃` of length `0`, every `X`-complete vertex is adjacent to `a₁` or
  to `a₂`.
- **CRST 2.9** (p. 63). Let `X`, `Y` be disjoint nonempty anticonnected sets, complete to each
  other, and `P = p₁ ⋯ pₙ` a path in `G ∖ (X ∪ Y)` of even length greater than `0` such that `p₁` is
  the only `X`-complete vertex of `P` and `pₙ` the only `Y`-complete one. Then one of: `P` has
  length at least four and there are nonadjacent `x₁, x₂ ∈ X` such that `x₁ p₂ ⋯ pₙ x₂` is a path;
  `P` has length at least four and there are nonadjacent `y₁, y₂ ∈ Y` such that `y₁ p₁ ⋯ pₙ₋₁ y₂` is
  a path; `P` has length two and there are an antipath `Q` between `p₂` and `p₃` with interior in
  `X` and an antipath `R` between `p₁` and `p₂` with interior in `Y`, exactly one of which is odd.
  In each case one of `(V(P) ∖ {p₁}, X)`, `(V(P) ∖ {pₙ}, Y)` is not balanced.
- **CRST 2.10** (p. 65). Let `X` be anticonnected, `C` a hole in `G ∖ X` of length greater than
  four, and `uv` an edge of `C` such that `u`, `v` are the only `X`-complete vertices of `C`. Then
  `X` contains a hat for `C` at `uv` or a leap for `C` at `uv`.
- **CRST 2.11** (p. 65). Let `X`, `Y` be disjoint nonempty anticonnected sets, complete to each
  other, and `P = p₁ ⋯ pₙ` a path in `G ∖ (X ∪ Y)` of even length at least four such that `p₁` is
  the only `X`-complete vertex of `P` and `p₁`, `pₙ` are the only `Y`-complete ones. Then some `x ∈
  X` is nonadjacent to all of `p₂, …, pₙ`, or there are nonadjacent `x₁, x₂ ∈ X` such that `x₁ p₂ ⋯
  pₙ x₂` is a path.

**Checks.**
- CRST 2.5 without anticonnectedness is false: add to the six-vertex graph of the first Check of
  §4.1 a vertex `v` adjacent to `x₁` and `x₂` only. The graph is Berge, `v` is `X`-complete, and `v`
  has no neighbour on `P`.
- CRST 2.4 on a single vertex: in the complete graph on `{v, a₁, a₂, a₃}` the paths `Pᵢ` of length
  `0` link `v` onto the triangle, and `v` is adjacent to all three. In the graph of a triangle with
  one pendant vertex at each corner and a vertex `v` adjacent to the three pendant vertices, `v`
  would be linked onto the triangle and adjacent to none of its vertices; this graph is not Berge,
  as it contains a 5-cycle through `v`.
- CRST 2.6 with `A`, `B` singletons is vacuous; with `B = {b₁, b₂}` nonadjacent, `A = {a}` adjacent
  to both and `v` adjacent to `b₁`, `b₂` only, the only path between `b₁` and `b₂` with interior in
  `A` has length two.
- CRST 2.2 holds on the sample of §4.1.

*Needs:* §4.1, §1.1, §1.2, §3.3 (balanced pairs).

### 4.3 Paths and antipaths meeting

Prove, for a Berge graph `G`:

- **CRST 3.1** (p. 66). A hole and an antihole, both of length at least eight, have at most three
  common vertices.
- **CRST 3.2** (p. 66). Let `p₁ ⋯ pₘ` be a path, `2 ≤ s ≤ m − 2`, and `pₛ q₁ ⋯ qₙ pₛ₊₁` an antipath
  with `n ≥ 2` odd, such that each `qᵢ` has a neighbour in `{p₁, …, pₛ₋₁}` and a neighbour in
  `{pₛ₊₂, …, pₘ}`. Then `s ≥ 3` and the only nonedges between `{pₛ₋₂, …, pₛ₊₂}` and `{q₁, …, qₙ}`
  are `pₛ₋₁qₙ`, `pₛq₁`, `pₛ₊₁qₙ`; or `s ≤ m − 3` and the only nonedges between `{pₛ₋₁, …, pₛ₊₃}` and
  `{q₁, …, qₙ}` are `pₛq₁`, `pₛ₊₁qₙ`, `pₛ₊₂q₁`.
- **CRST 3.3** (p. 67). Let `C` be a hole of length at least six with vertices `p₁, …, pₘ` in order,
  `Q` an antipath with vertices `p₁, q₁, …, qₙ, p₂` of even length at least four, and `z` a vertex
  complete to `V(Q)` with no neighbour among `p₃, …, pₘ`. Then at most one vertex of `{p₃, …, pₘ}`
  is complete to `{q₁, …, qₙ₋₁}` or to `{q₂, …, qₙ}`, and such a vertex is `p₃` or `pₘ`.

**Checks.**
- Without the Berge hypothesis a hole and an antihole of length at least eight have at most four
  common vertices, and four common vertices induce a path on four vertices: the common vertices
  induce a graph that is a subgraph of a path and whose complement is one too, and the path on four
  vertices is the only such graph on four or more vertices (CRST, proof of 3.1).
- CRST 3.1 is not used in any other target of the roadmap (CRST, p. 66); its strengthening CRST 15.7
  (§8.2) is.

*Needs:* §4.1, §4.2.

### 4.4 Balanced skew partitions

A skew partition `(A, B)` is *loose* when some vertex of `B` has no neighbour in some component of
`A`, or some vertex of `A` is complete to some anticomponent of `B`. For a component `A′` of `A` and
an anticomponent `B′` of `B`, the pair `(A′, B′)` is a *path pair* when there is an odd path with
ends nonadjacent vertices of `B′` and interior in `A′`, and an *antipath pair* when there is an odd
antipath with ends adjacent vertices of `A′` and interior in `B′`. A *kernel* for `(A, B)` is an
anticonnected subset `W` of `B` such that some component of `A` contains no `W`-complete vertex
(CRST, pp. 68, 69, 71).

Prove, for a Berge graph `G`:

- **CRST 4.1** (p. 68). If `G` admits a skew partition `(A, B)` in which some component of `A` or
  some anticomponent of `B` has only one vertex, then `G` admits a balanced skew partition.
- **CRST 4.2** (p. 68). If `G` admits a loose skew partition, then it admits a balanced skew
  partition.
- **CRST 4.3** (p. 69). Let `(A, B)` be a skew partition. If two vertices of `B` are joined by an
  odd path and by an even path, both with interior in `A`, or two vertices of `A` are joined by an
  odd antipath and by an even antipath, both with interior in `B`, then `(A, B)` is loose.
- **CRST 4.4** (p. 70). Let `(A, B)` be a skew partition with components `A₁, …, Aₘ` of `A` and
  anticomponents `B₁, …, Bₙ` of `B`. Then `(A, B)` is loose or balanced, or every `(Aᵢ, Bⱼ)` is a
  path pair, or every `(Aᵢ, Bⱼ)` is an antipath pair.
- **CRST 4.5** (p. 70). Suppose the vertices are partitioned into four nonempty sets `X, Y, L, R`
  with no edge between `L` and `R` and `X` complete to `Y`. If some vertex of `X ∪ Y` has no
  neighbour in `L` or none in `R`, or some vertex of `L ∪ R` is complete to `X` or to `Y`, or `(L,
  Y)` is balanced, then `G` admits a balanced skew partition.
- **CRST 4.6** (p. 71). Let `(A, B)` be a skew partition, `W` a kernel for it and `A₁` a component
  of `A`. Suppose every two nonadjacent vertices of `W` with neighbours in `A₁` are joined by an
  even path with interior in `A`, and every two adjacent vertices of `A₁` with nonneighbours in `W`
  are joined by an even antipath with interior in `B`. Then `G` admits a balanced skew partition.

In CRST 4.1 and 4.2 the balanced skew partition is in general a different partition from the given
one: the proofs move vertices between the two sides.

**Checks.**
- The skew partition `({1, 2, 5}, {0, 3, 4})` of the six-vertex example of §3.3 is loose: the vertex
  `0` of the second set has no neighbour in the component `{5}` of the first. It has a component
  with one vertex, and the graph has balanced skew partitions, as CRST 4.1 and 4.2 say.
- The skew partition of a double split graph with `m = n = 2` (§2.6) is not loose and not balanced:
  each `cⱼ` and `dⱼ` has a neighbour in each `{aᵢ, bᵢ}`, and no `aᵢ` or `bᵢ` is complete to `{cⱼ,
  dⱼ}`. Every pair `({aᵢ, bᵢ}, {cⱼ, dⱼ})` is both a path pair and an antipath pair, the last two
  alternatives of CRST 4.4.
- In CRST 4.5 the four sets must be nonempty: with `L` or `R` empty the set `L ∪ R` may be
  connected.

*Needs:* §4.1, §4.2, §3.3.

### Examples

The six-vertex graph showing that anticonnectedness is needed and its seven-vertex extension; the
prism with a leap; the loose skew partition of the six-vertex example of §3.3; the path pairs and
antipath pairs of the double split graphs on eight vertices.

### Dependencies

Layers 1 and 3 (definitions of §3.3). Mathlib `SimpleGraph.Walk.getVert`, `SimpleGraph.Walk.edges`.

## Layer 5: line graphs of subdivisions

In Layers 5 to 10 the graph `G` is finite and Berge unless a statement says otherwise, and the
auxiliary graphs `J`, `H` are finite.

### 5.1 Tracks, subdivisions and appearances

A *track* of a graph `H` is a walk of `H` with `SimpleGraph.Walk.IsPath`, of length at least zero;
it need not be induced. A *branch-vertex* of `H` is a vertex of degree at least three, and a
*branch* of `H` is a maximal track no internal vertex of which is a branch-vertex (CRST, p. 74).

For graphs `J` on `W` and `H` on `U`, `H` *is a subdivision of* `J` when there are an injection `f :
W ↪ U` and, for every edge `uv` of `J`, a track `T_uv` of `H` between `f u` and `f v`, such that the
interiors of these tracks are pairwise disjoint and disjoint from the range of `f`, every vertex of
`H` is in the range of `f` or in the interior of some `T_uv`, and every edge of `H` is an edge of
exactly one `T_uv`. Define a structure carrying this data; `H` is a subdivision of `J` when such
data exists. The vertices of `J` are identified with their images. If `J` is `3`-connected, the
images are exactly the branch-vertices of `H` and the tracks `T_uv` are exactly the branches of
`H`. `H` is *cyclically 3-connected* when it is a subdivision of some `3`-connected
graph (CRST, p. 74).

The line graph turns tracks into paths: the edge sets of the tracks of `H` with at least one edge
are exactly the vertex sets of the paths of `H.lineGraph`, which are induced paths as everywhere
from Layer 3 on, a track of length `k ≥ 1` giving a path of length `k − 1`; two tracks with at least
one edge each are vertex-disjoint if and only if the two paths are vertex-disjoint with no edge
between them (CRST, p. 74).

`J` *appears in* `G` when there is a bipartite subdivision `H` of `J` with `H.lineGraph ⊴ G`; the
pair of `H` and the induced embedding is an *appearance* of `J` in `G`, written `L(H)`, and the
vertices of `G` in its image are identified with the edges of `H` (CRST, p. 75). An appearance
`L(H)` of `K₄` is *degenerate* when for some cycle of length four of `K₄` the four corresponding
branches of `H` have length one, and an appearance of `J ≠ K₄` is degenerate when `J = H = K_{3,3}`;
otherwise it is *nondegenerate* (CRST, pp. 72 and 75). Here `K₄` is the complete graph on `Fin 4`
and `K_{3,3}` is `completeBipartiteGraph (Fin 3) (Fin 3)`. For a `3`-connected `J`, a
*`J`-enlargement* is a `3`-connected graph with a proper subgraph isomorphic to a subdivision of `J`
(CRST, p. 75).

For an appearance `L(H)` of `J`: `δ(v)` is the set of edges of `H` at `v`. A set `X` of edges of `H`
*saturates* `L(H)` when at most one edge of `δ(v)` is outside `X` for every branch-vertex `v`. A set
`X ⊆ V(L(H))` is *local* when `X ⊆ δ(v)` for some `v ∈ V(J)` or `X` is contained in the edge set of
a branch. A vertex of `G` outside `L(H)` is *major* when its set of neighbours in `L(H)` saturates
`L(H)`. For induced subgraphs `F`, `K` of `G` with no common vertex, an *attachment* of `F` in `K`
is a vertex of `K` with a neighbour in `F`. Two vertices of a connected bipartite graph have the
same *biparity* when the tracks between them are even (CRST, pp. 74, 77, 81). The appearance is
*overshadowed* when some branch of `H` of odd length at least three, with ends `b₁`, `b₂`, and some
vertex of `G` are such that the vertex is nonadjacent to at most one element of `δ(b₁)` and to at
most one of `δ(b₂)` (CRST, p. 85).

Prove:

- Dirac's theorem on `K₄`: every `3`-connected graph has a subgraph that is a subdivision of `K₄`.
  Route: a cycle in the graph with one vertex deleted, and a fan of three paths from that vertex to
  the cycle (Tau Ceti `SimpleGraph.IsVertexConnected.exists_fan`).
- CRST 7.1 (p. 92): if `c₁`, `c₂` are adjacent vertices of a `3`-connected graph `J` and `e`, `f`
  are two distinct edges at `c₁` other than `c₁c₂`, then there are three tracks from `c₁` to `c₂`,
  pairwise disjoint except for their ends, with first edges `c₁c₂`, `e`, `f`. Route: `J ∖ {c₁}` is
  `2`-connected (Tau Ceti `SimpleGraph.IsVertexConnected.induce_compl`), so the fan lemma in it
  joins `c₂` to the ends other than `c₁` of `e` and `f` by two paths meeting only in `c₂`; with `e`,
  `f` and the edge `c₁c₂` these are the three tracks.
- CRST 5.3 (p. 74): if `H` is bipartite and cyclically `3`-connected, then `H = K_{3,3}`, or `H` is
  a subdivision of `K₄`, or `H` has a subgraph `H′` that is a subdivision of `K₄` with `L(H′)`
  nondegenerate.
- CRST 5.5 (p. 76): if `H` is cyclically `3`-connected and `C`, `D` are subgraphs with `C ∪ D = H`,
  at most two common vertices, and `V(C), V(D) ≠ V(H)`, then one of `C`, `D` is contained in a
  branch of `H`.
- Long tracks: let `H` be a bipartite subdivision of a `3`-connected graph `J` and `c₁`, `c₂`
  vertices of `H` that do not lie in a common branch. Then `c₁`, `c₂` are nonadjacent, and some
  track of `H` from `c₁` to `c₂` has length at least three. Route: an edge of `H` lies in a branch,
  so `c₁`, `c₂` are nonadjacent, and if they have different biparity every track between them has
  odd length at least three. Otherwise suppose every track between them has length two. `H` is
  `2`-connected, so for a neighbour `u` of `c₁` the graph `H ∖ {c₁}` has a track from `u` to `c₂`;
  hence every neighbour of `c₁` is adjacent to `c₂`, and conversely. A common neighbour of degree
  two would put `c₁`, `c₂` in a common branch, so every common neighbour is a branch-vertex. If
  there are exactly two of them, `w₁` and `w₂`, then `c₁` and `c₂` have degree two and the branches
  through them are two branches between `w₁` and `w₂`, which is impossible as `J` is a simple graph.
  If there are at least three, `c₁` and `c₂` are vertices of `J`, and `J ∖ {c₁, c₂}` is connected,
  so `H` has a track from `w₁` to `w₂` avoiding `c₁` and `c₂`; with the edges `c₁w₁` and `w₂c₂` it
  is a track of length at least four.
- Enlarging a `3`-connected graph: let `J` be `3`-connected, let `J⁺` be obtained from `J` by
  subdividing once each edge of a set of at most two edges, and let `c₁`, `c₂` be distinct
  nonadjacent vertices of `J⁺` such that every new vertex is one of them. Then `J⁺` with the edge
  `c₁c₂` added is `3`-connected. Route: delete two vertices. A new vertex `x` on the edge `uv` that
  is not deleted keeps a neighbour among `u`, `v` and the other end of the added edge, and the old
  vertices that remain are connected in `J` minus the deleted old vertices, through `u x v` in place
  of `uv` where needed. If the two deleted vertices are the ends `u`, `v` of a subdivided edge, its
  new vertex `x` survives through the other end of the added edge: an old vertex other than `u`,
  `v`, or the second new vertex, which keeps an old neighbour because the two subdivided edges are
  different. If `x` is deleted together with an old vertex `z`, the graph `J ∖ {z}` is `2`-connected
  and stays connected when the edge `uv` is removed. If both deleted vertices are new, `J` minus two
  edges is connected.
- An appearance of `J` in `G` is one in every graph in which `G` is an induced subgraph, and an
  isomorphism of graphs carries appearances to appearances, preserving degeneracy and being
  overshadowed.

**Checks.**
- `K₄` is not bipartite, so its line graph, the octahedron, is not an appearance of `K₄`. The
  smallest bipartite subdivision of `K₄` subdivides two disjoint edges once; it is `K_{3,3}` with
  one edge deleted, has six vertices, and its line graph is a degenerate appearance of `K₄`, since
  the four edges not subdivided form a cycle of length four. That line graph is a double split graph
  and is isomorphic to its complement (§2.6).
- Subdividing once the three edges of a triangle of `K₄` gives a bipartite graph `H` on seven
  vertices with nine edges. `L(H)` is a nondegenerate appearance of `K₄`: every cycle of length four
  of `K₄` uses an edge of the triangle. It is Berge, has no skew partition and no proper 2-join, and
  it is a line graph of a bipartite graph, as CRST 5.1 requires (§5.6).
- `K_{3,3}` is bipartite and `3`-connected, and its line graph is the degenerate appearance of
  `K_{3,3}` in itself.
- The line graph of a track on `k + 1` vertices is a path on `k` vertices; the line graph of a cycle
  of length `k` is a cycle of length `k`, so even cycles of a bipartite `H` give even holes.
- The paths in the correspondence between tracks and paths are induced. The line graph of the star
  `K_{1,3}` is a triangle; its three vertices are the vertices of a Mathlib path of length two,
  which is not induced, and no track of the star uses all three edges. A track of length `0` gives
  no path, and it meets every track through its vertex.
- In CRST 7.1 the edges `e`, `f` are distinct: three tracks from `c₁` to `c₂` that are pairwise
  disjoint except for their ends have three different first edges.
- A graph with two vertices of degree three joined by three internally disjoint tracks has no
  `3`-connected graph of which it is a subdivision; it is not cyclically `3`-connected.

*Needs:* §1.1, §1.2; Tau Ceti `SimpleGraph.IsVertexConnected`,
`SimpleGraph.IsVertexConnected.exists_fan`, `SimpleGraph.IsVertexConnected.induce_compl`; Mathlib
`SimpleGraph.lineGraph`, `SimpleGraph.IsBipartite`, `SimpleGraph.Walk.IsPath`,
`SimpleGraph.completeBipartiteGraph`, `SimpleGraph.degree`.

### 5.2 Small attachments

Prove:

- CRST 5.6 (p. 76), about a graph `H` only: let `c₁`, `c₂` be nonadjacent vertices of `H` with `H ∖
  {c₁, c₂}` connected, and for `i = 1, 2` let the edges at `cᵢ` be partitioned into `Aᵢ`, `Bᵢ` with
  `A₁`, `A₂` nonempty and at least one of `B₁`, `B₂` nonempty. Assume that `H ∖ {u, v}` is connected
  for every edge `uv ∈ A₁ ∪ A₂` and that no vertex is incident with all edges of `A₁ ∪ A₂`. Then
  there is a track with first edge in `A₁`, second edge in `B₁`, last vertex `c₂` and last edge in
  `A₂`, or a track with first edge in `A₂`, second edge in `B₂`, last vertex `c₁` and last edge in
  `A₁`. In the first case `c₁` is the second vertex of the track, being the common end of its first
  two edges, and in the second case `c₂` is.
- CRST 5.7 (p. 77), about a graph `H` only: let `H` be bipartite and cyclically `3`-connected and `X
  ⊆ E(H)` such that no track of even length at least four has its two end-edges in `X` and no other
  edge in `X`. Then one of the following holds:
  1. `X` saturates `L(H)`;
  2. `X ⊆ δ(b)` for some branch-vertex `b`;
  3. `X ⊆ E(B)` for some branch `B`;
  4. there is a branch `B` with ends `b₁`, `b₂` such that `X ∖ E(B) = δ(b₁) ∖ E(B)`;
  5. there is a branch `B` of odd length with ends `b₁`, `b₂` such that `X ∖ E(B) = (δ(b₁) ∪ δ(b₂))
     ∖ E(B)`;
  6. there are vertices `c₁`, `c₂` of different biparity, not in the same branch, such that `X =
     δ(c₁) ∪ δ(c₂)`.

  In particular, unless 1 or 6 holds, at most two branch-vertices are incident with more than one
  edge of `X`, and exactly two only if 5 holds.
- **CRST 5.8** (p. 81). Let `L(H)` be an appearance in `G` of a `3`-connected graph `J`. For a
  vertex `v` of `H` let `N_v = δ(v)`, and for an edge `uv` of `J` let `R_uv` be the path of `L(H)`
  whose vertex set is the edge set of the branch of `H` between `u` and `v`. Let `F` be a connected
  set outside `L(H)`, none of whose members is major, whose set of attachments in `L(H)` is not
  local. Then there is a path `P` of `G` with `V(P) ⊆ F`, whose ends are named `p₁`, `p₂` in one of
  the two orders and may coincide, such that one of the following holds:
  1. there are vertices `c₁`, `c₂` of `H`, not in the same branch, such that `pᵢ` is complete to
     `N_{cᵢ}` for `i = 1, 2`, and there are no other edges between `V(P)` and `V(L(H))`;
  2. there is an edge of `J`, with its ends named `b₁`, `b₂` in one of the two orders and with `rᵢ`
     the vertex of `N_{bᵢ}` on `R = R_{b₁b₂}`, such that one of the following holds:
     - (a) `p₁` is adjacent to all of `N_{b₁} ∖ {r₁}`, `p₂` has a neighbour in `V(R) ∖ {r₁}`, and
       every edge between `V(P)` and `V(L(H)) ∖ {r₁}` joins `p₁` to `N_{b₁} ∖ {r₁}` or `p₂` to `V(R)
       ∖ {r₁}`;
     - (b) `pᵢ` is adjacent to all of `N_{bᵢ} ∖ {rᵢ}` for `i = 1, 2`, there are no other edges
       between `V(P)` and `V(L(H))` except possibly `p₁r₁` and `p₂r₂`, and the length of `P` has the
       parity of the length of `R`;
     - (c) `p₁ = p₂`, this vertex is adjacent to all of `(N_{b₁} ∪ N_{b₂}) ∖ {r₁, r₂}`, all its
       neighbours in `L(H)` lie in `N_{b₁} ∪ N_{b₂} ∪ V(R)`, and `R` has even length;
     - (d) `r₁ = r₂`, `pᵢ` is adjacent to all of `N_{bᵢ} ∖ {rᵢ}` for `i = 1, 2`, there are no other
       edges between `V(P)` and `V(L(H)) ∖ {r₁}`, and `P` has even length.

  The outcomes are not symmetric in `p₁`, `p₂`: in 2 (a) the two ends play different parts, and the
  statement asserts the outcome for some naming of the ends of `P` and of the edge.

- The enlargement lemma, which CRST use without proof in the proofs of 7.5, 8.5 and 9.3 (§5.4, §5.5,
  §6.1): let `L(H)` be an appearance in a Berge graph `G` of a `3`-connected graph `J`, and `P` a
  path of `G` outside `L(H)` as in outcome 1 of 5.8, that is, with ends `p₁`, `p₂` and vertices
  `c₁`, `c₂` of `H`, not in the same branch, such that `pᵢ` is complete to `δ(cᵢ)` and there are no
  other edges between `V(P)` and `L(H)`. Let `H′` be `H` with a new track from `c₁` to `c₂` having
  as many edges as `P` has vertices. Then `H′` is bipartite, it is a subdivision of a
  `J`-enlargement `J′`, and the subgraph of `G` induced on `V(L(H)) ∪ V(P)` is an appearance `L(H′)`
  of `J′` containing `L(H)` as an induced subgraph. Route: let `n` be the number of vertices of `P`.
  By the lemma on long tracks of §5.1 there is a track `T` of `H` from `c₁` to `c₂` of length `k ≥
  3`; its edges form a path of `L(H)` that meets `δ(c₁)` and `δ(c₂)` in its two ends only, and with
  `P` it is a hole of length `k + n ≥ 4`. So `k + n` is even, the new track has the parity of the
  tracks of `H` from `c₁` to `c₂`, and `H′` is bipartite. `H′` is a subdivision of the graph `J′`
  obtained from `J` by making `c₁` and `c₂` vertices, subdividing the edges of `J` whose branches
  contain them in their interiors, and joining them; `c₁`, `c₂` are nonadjacent there and on
  different edges, since they are in no common branch, so `J′` is `3`-connected by the lemma on
  enlarging of §5.1, and `J′` without the new edge is a subdivision of `J` and a proper subgraph.
  The vertices of `P` are the edges of the new track in order, and the adjacencies of `p₁` and `p₂`
  to `δ(c₁)` and `δ(c₂)` are those of its end-edges in `L(H′)`.

Note on the printed proof of 5.8 (pp. 81–85). Its step (6) asserts three vertex-disjoint paths of
`L(H)` from `N_{v₁}`, `N_{v₂}` and `N_u` to `N_w`. When every neighbour of `p₁` in `N_u` is an edge
from `u` into the branch, the third path meets the other two and the three paths do not exist. That
case is closed by a different argument: `P` and the appearance contain two holes of different
parity. The final enumeration of cases uses step (6) with the ends of `P` exchanged, under which the
list of outcomes is not invariant; it is run with the two namings kept apart, as in the statement
above.

Route for the application of CRST 5.7 to a vertex `y` outside `L(H)`: its set `X` of neighbours in
`L(H)` satisfies the hypothesis of 5.7, since a track of even length at least four with only its
end-edges in `X` is a path of odd length at least three in `L(H)` that `y` closes to an odd hole.

**Checks.**
- For `H = K_{3,3}` and `X = δ(c)` outcome 2 holds. For `X = δ(c₁) ∪ δ(c₂)` with `c₁`, `c₂`
  adjacent, outcome 5 holds for the branch `c₁c₂` of length one; outcome 6 does not occur in
  `K_{3,3}`, where two vertices of different biparity are adjacent and so lie in a common branch. In
  the subdivision of `K₄` on seven vertices of §5.1, outcome 6 holds for exactly three sets `X`.
- For `X = E(H)` outcome 1 holds; for `X = ∅` outcomes 2 and 3 hold.
- The hypothesis on tracks is needed: in `K_{3,3}` with parts `{0, 1, 2}`, `{3, 4, 5}`, the set `X =
  {04, 13}` of two disjoint edges satisfies none of the six outcomes, and the track `4 0 5 1 3` of
  length four has its end-edges in `X` and no other edge in `X`.
- Of the `512` sets of edges of `K_{3,3}`, `86` satisfy the hypothesis, and each of them satisfies
  one of the outcomes; the same holds for the `92` such sets among the `512` sets of edges of the
  subdivision of `K₄` on seven vertices, and for the `71` among the `256` sets of edges of `K_{3,3}`
  minus an edge, by enumeration.

*Needs:* §5.1, §4.1, §4.2 (CRST 2.4).

### 5.3 Major attachments

Prove CRST 6.1 (p. 85): let `L(H)` be an appearance in `G` of a `3`-connected graph `J` and `Y` an
anticonnected set of major vertices such that the set of `Y`-complete vertices of `L(H)` does not
saturate `L(H)`. Then one of the following holds:

- `J` is `K_{3,3}` or `K₄`, and there is an overshadowed appearance of `J` in `G`;
- `J` is `K_{3,3}` or `K₄`, `L(H)` is degenerate, and there is an overshadowed appearance of `J` in
  `Gᶜ`;
- `J = K_{3,3}`, `L(H)` is degenerate, and some `J`-enlargement appears in `Gᶜ`;
- `J = K₄` and `H` has six vertices;
- `J = K₄`, `L(H)` is degenerate, and there are nonadjacent `y, y′ ∈ Y` as follows. The four
  branch-vertices of `H` lie on a cycle of length four of `H`; name its edges `a, b, c, d` in cyclic
  order, in one of the eight possible ways, and let `p`, `q`, `r`, `s` be the third edge of `H` at
  the common end of `a` and `b`, of `b` and `c`, of `c` and `d`, and of `d` and `a`. Then the
  neighbours of `y` in `L(H)` are `a, b, d, q, r` and possibly `c`, and the neighbours of `y′` in
  `L(H)` are `b, c, d, p, s` and possibly `a`.

So for every `3`-connected `J` other than `K₄` and `K_{3,3}`, the common neighbours in `L(H)` of an
anticonnected set of major vertices saturate `L(H)`.

**Checks.**
- For `Y = {y}` with `y` major the hypothesis fails, the `Y`-complete vertices being the neighbours
  of `y`; the theorem concerns sets with at least two elements.
- `J = K₄` with `H` on six vertices is the degenerate appearance of §5.1, the line graph of
  `K_{3,3}` minus an edge, which is treated in Layer 6.

*Needs:* §5.1, §5.2, §4.1, §4.2.

### 5.4 Prisms and rung replacement

A *prism* consists of two disjoint triangles `{a₁, a₂, a₃}`, `{b₁, b₂, b₃}` and three paths `P₁`,
`P₂`, `P₃`, where `Pᵢ` has ends `aᵢ`, `bᵢ`, such that for `i ≠ j` the only edges between `V(Pᵢ)` and
`V(Pⱼ)` are `aᵢaⱼ` and `bᵢbⱼ`; the three paths *form* the prism. Each path has length at least one.
The prism is *long* when at least one of the paths has length greater than one (CRST, p. 93). A
prism in `G` is an induced subgraph of `G` that is a prism.

Prove:

- Transport: an induced embedding `G ↪g G′` carries the triangles and paths forming a prism in `G`
  to ones forming a prism in `G′`, with the same lengths; so "contains a long prism", "contains an
  even prism" and "contains a long odd prism" pass from `G` to every graph in which `G` is an
  induced subgraph, and are invariant under isomorphism.
- **CRST 7.2** (p. 93). The three paths forming a prism in a Berge graph have lengths of the same
  parity. The prism is *even* or *odd* accordingly.
- **CRST 7.3** (p. 93). Let `Y` be anticonnected and let three paths `Pᵢ` in `G ∖ Y`, from `aᵢ` to
  `bᵢ`, all of length greater than one, form a prism. If every vertex of `Y` is adjacent to at least
  two of `a₁, a₂, a₃` and to at least two of `b₁, b₂, b₃`, then at least two of `a₁, a₂, a₃` and at
  least two of `b₁, b₂, b₃` are `Y`-complete.
- **CRST 7.4** (p. 93). Let three paths `Pᵢ` from `aᵢ` to `bᵢ`, of even length at least two, form a
  prism with triangles `A`, `B`, and let `P₁′` be a path from `a₁′` to `b₁` such that `P₁′`, `P₂`,
  `P₃` also form a prism. If a vertex `y` has at least two neighbours in `A` and at least two in
  `B`, then it has at least two neighbours in `{a₁′, a₂, a₃}`.
- **CRST 7.5** (p. 94). If `L(H)` is an overshadowed appearance in `G` of a `3`-connected graph `J`,
  then some `J`-enlargement has a nondegenerate appearance in `G`, or `G` admits a balanced skew
  partition.

Note on the printed proof of 7.5 (pp. 94–98). Its claim (2) replaces the rung `R_{b₁b₂}` by a path
`R′` and asserts that another appearance of `J` results. In case 2 (a) of CRST 5.8 no parity is
supplied, so the new graph `H′` is not yet known to be bipartite; this matters when the edge `b₁b₂`
is not the edge `c₁c₂` of the overshadowed branch. The parity follows from the Berge hypothesis
applied to a hole through `R′` and a track of `H` returning from `b₂` to `b₁`.

**Checks.**
- The prism with paths of lengths `1, 1, 1` is the complement of `cycleGraph 6`; it is not long.
  With lengths `2, 2, 2` it is the even prism on nine vertices of §2.7. With lengths `1, 2, 1` the
  graph has seven vertices and is not Berge, in agreement with CRST 7.2.
- The long odd prism with lengths `1, 1, 3` is the graph of the leap in §4.1.
- A prism with lengths `(ℓ₁, ℓ₂, ℓ₃)`, all at least one, is the line graph of the graph formed by
  three tracks of lengths `ℓ₁ + 1, ℓ₂ + 1, ℓ₃ + 1` between two vertices. That graph is not
  cyclically `3`-connected (§5.1), so a prism is not an appearance of a `3`-connected graph by
  virtue of this description.

*Needs:* §5.1, §5.2, §5.3, §4.1, §4.2, §4.3, §4.4.

### 5.5 Strip systems

Let `J` be `3`-connected. A *`J`-strip system* `(S, N)` in `G` consists of a set `S_uv = S_vu` of
vertices of `G` for each edge `uv` of `J` and a set `N_v` for each vertex `v` of `J`, such that,
with a *`uv`-rung* being a path `R` of `G` with `V(R) ⊆ S_uv` whose ends `s`, `t` are the only
vertices of `R` in `N_u` and in `N_v` respectively (CRST, p. 98):

- the sets `S_uv` are pairwise disjoint;
- `N_u` is contained in the union of the `S_uv` over the neighbours `v` of `u`;
- every vertex of `S_uv` is in a `uv`-rung;
- if `uv`, `wx` are edges of `J` with `u, v, w, x` distinct, there is no edge between `S_uv` and
  `S_wx`;
- if `uv`, `uw` are edges of `J` with `v ≠ w`, then `N_u ∩ S_uv` is complete to `N_u ∩ S_uw`, and
  there are no other edges between `S_uv` and `S_uw`;
- for each edge `uv` there is a `uv`-rung, called special, such that for every cycle `C` of `J` the
  sum of the lengths of the special rungs over the edges of `C` has the parity of the number of
  vertices of `C`.

A rung may have length `0`, when its one vertex lies in `N_u ∩ N_v`. Write `V(S, N)` for the union
of the `S_uv` and `N_uv = N_u ∩ S_uv`. A choice of one rung for each edge *forms* a line graph
`L(H)` of a bipartite subdivision `H` of `J`, by CRST 8.1 below. The strip system is *nondegenerate*
when some choice of rungs forms a nondegenerate appearance of `J`. A set `X ⊆ V(S, N)` *saturates*
the strip system when for every `u` at most one neighbour `v` of `u` has `N_uv ⊄ X`, and a vertex
outside `V(S, N)` is *major* when its neighbours in `V(S, N)` saturate it; `X` is *local* when `X ⊆
N_v` for some `v` or `X ⊆ S_uv` for some edge `uv`. The strip system is *maximal* when no `J`-strip
system `(S′, N′)` has `V(S, N) ⊊ V(S′, N′)` with `S′_uv ∩ V(S, N) = S_uv` for every edge and `N_v ⊆
N′_v` for every vertex (CRST, pp. 99, 100 and 102).

Prove:

- **CRST 8.1** (p. 99). In a `J`-strip system in a Berge graph, all `uv`-rungs have lengths of the
  same parity, for every edge `uv`. Hence every choice of rungs forms an appearance of `J`.
- **CRST 8.2** (p. 99). If for some edge `uv` one `uv`-rung has length `0` and another has length at
  least one, then there is an overshadowed appearance of `J` in `G`.
- **CRST 8.3** (p. 99). If the strip system is nondegenerate and there is no overshadowed appearance
  of `J` in `G`, then every choice of rungs forms a nondegenerate appearance of `J`.
- **CRST 8.4** (p. 100). Let the strip system be nondegenerate if `J = K₄`, let `y` be a vertex
  outside `V(S, N)` and `X` its set of neighbours. If some choice of rungs forms a line graph
  saturated by `X`, then `X` saturates the strip system, or some `J`-enlargement has a nondegenerate
  appearance in `G`, or `J = K₄` and there is an overshadowed appearance of `J` in `G`.
- **CRST 8.5** (p. 102). Let `(S, N)` be a maximal `J`-strip system, and assume that no
  `J`-enlargement has a nondegenerate appearance in `G`, and that if `J = K₄` then `(S, N)` is
  nondegenerate and there is no overshadowed appearance of `J` in `G`. Let `F` be a connected set
  outside `V(S, N)` none of whose members is major. Then the set of attachments of `F` in `V(S, N)`
  is local.

**Checks.**
- An appearance `L(H)` of `J` is a `J`-strip system with `S_uv` the edge set of the branch between
  `u` and `v` and `N_v = δ(v)`; each strip has one rung, and the parity condition on the special
  rungs says that `H` is bipartite: a cycle of `J` with `k` vertices becomes a cycle of `H` whose
  length is the sum over its edges of the rung length plus one.
- In that strip system the notions "saturates", "major" and "local" agree with those of §5.1.
- The parity condition cannot be dropped: three rungs of lengths `0, 0, 0` on a triangle of `J`
  would form the line graph of a graph containing a triangle, which is not bipartite.

*Needs:* §5.1 to §5.4, §4.1, §4.2.

### 5.6 Berge graphs containing a line graph

Prove:

- **CRST 8.6**, which is **CRST 5.4** (pp. 76 and 105). Let `J` be `3`-connected such that no
  `J`-enlargement has a nondegenerate appearance in `G`, and let `L(H₀)` be an appearance of `J` in
  `G` such that, if `L(H₀)` is degenerate, then `H₀ = J = K_{3,3}` and no `J`-enlargement appears in
  `Gᶜ`. Then `G` is isomorphic to `L(H₀)`, or `H₀ ≠ K_{3,3}` and `G` admits a proper 2-join, or `G`
  admits a balanced skew partition.
- **CRST 5.1** (p. 72), step 1. If `G` is Berge and has a nondegenerate appearance of `K₄`, then `G`
  is the line graph of a bipartite graph, or `G` admits a proper 2-join, or `G` admits a balanced
  skew partition.
- **CRST 5.2** (p. 73), step 2. If `G` is Berge and `(K_{3,3}).lineGraph ⊴ G`, then `G` is
  isomorphic to the line graph of `K_{3,3}`, or `K₄` has a nondegenerate appearance in `G` or in
  `Gᶜ`, or `G` admits a balanced skew partition.

Route (CRST, pp. 75–76 and 105–107). For CRST 5.1 choose `J` maximal under enlargement with a
nondegenerate appearance, which exists because `G` is finite, and apply 5.4. For 5.2 use 5.3 to see
that no `K_{3,3}`-enlargement appears in `G` or `Gᶜ` unless `K₄` appears nondegenerately, and apply
5.4. For 5.4 take a maximal strip system containing the given appearance; by 7.5 no appearance of
`J` is overshadowed when `J` is `K₄` or `K_{3,3}`. If the set of vertices major with respect to the
strip system is nonempty, take an anticomponent `Y′` of it. By 6.1, 7.5 and 8.3 the `Y′`-complete
vertices saturate every line graph formed by a choice of rungs, hence the strip system, and with
`Y′` they contain a cutset that gives a loose skew partition (CRST 4.2), the other case being
excluded by 8.5. If no vertex is major, 8.5 shows that every component of the rest of the graph has
its attachments in one set `N_v` or in one strip. In the first case 2.6, 2.7 and 4.5 give a balanced
skew partition. In the second, either the strip system is the whole graph and every strip is a
single rung, so that `G` is `L(H₀)`, or some strip together with the components attached to it is
one side of a proper 2-join, or, when its two ends `N_uv`, `N_vu` share a vertex, 4.1 gives a
balanced skew partition.

**Checks.**
- The line graph of `K_{3,3}` satisfies 5.2 through its first outcome, and has no skew partition
  (§2.5).
- The nondegenerate appearance of `K₄` on nine vertices (§5.1) satisfies CRST 5.1 through its first
  outcome, and has no proper 2-join and no skew partition.
- The conclusion of CRST 5.1 has no complement: it is applied to `G` and to `Gᶜ` separately in the
  assembly (§10.2).

*Needs:* §5.1 to §5.5, §4.2, §4.4, §3.1, §3.3, §2.5.

### Examples

The bipartite subdivisions of `K₄` on six and seven vertices and their line graphs; `K_{3,3}` and
its line graph as a strip system; the prisms with path lengths `(1, 1, 1)`, `(2, 2, 2)`, `(1, 1, 3)`
and `(1, 2, 1)`.

### Dependencies

Layers 1 to 4. Tau Ceti `SimpleGraph.IsVertexConnected`, `SimpleGraph.IsVertexConnected.exists_fan`,
`SimpleGraph.IsVertexConnected.induce_compl`. Mathlib `SimpleGraph.lineGraph`,
`SimpleGraph.IsBipartite`, `SimpleGraph.Walk.IsPath`, `SimpleGraph.completeBipartiteGraph`,
`SimpleGraph.degree`.

## Layer 6: degenerate appearances of `K₄` and even prisms

### 6.1 Knots and striations

Let `P₁`, `P₂` be paths and `Q₁`, `Q₂` antipaths of `G`, pairwise disjoint, with the ends of `Pᵢ`
labelled `aᵢ`, `bᵢ` and the ends of `Qⱼ` labelled `xⱼ`, `yⱼ`. The quadruple `(P₁, P₂, Q₁, Q₂)` is a
*knot* when (CRST, pp. 107–108):

- all four have length at least one;
- there are no edges between `P₁` and `P₂`, and `Q₁` is complete to `Q₂`;
- for `(i, j) ∈ {(1, 1), (1, 2), (2, 1)}` the only edges between `V(Pᵢ)` and `{xⱼ, yⱼ}` are `aᵢxⱼ`
  and `bᵢyⱼ`, and the only edges between `V(P₂)` and `{x₂, y₂}` are `a₂y₂` and `b₂x₂`;
- for `(i, j) ∈ {(1, 1), (1, 2), (2, 1)}` the only nonedges between `V(Qⱼ)` and `{aᵢ, bᵢ}` are
  `aᵢyⱼ` and `bᵢxⱼ`, and the only nonedges between `V(Q₂)` and `{a₂, b₂}` are `a₂x₂` and `b₂y₂`.

The knot *induces* the subgraph `K` on the union of the four vertex sets. A set `X ⊆ V(K)` is
*local* with respect to the knot when it is disjoint from `V(P₁)` or from `V(P₂)`, includes neither
`V(Q₁)` nor `V(Q₂)`, and `X ∩ (V(P₁) ∪ V(P₂))` is complete to `X ∩ (V(Q₁) ∪ V(Q₂))`; it *resolves*
the knot when it includes `V(Q₁)` or `V(Q₂)`, meets both `P₁` and `P₂`, and contains an end of every
edge between `V(P₁) ∪ V(P₂)` and `V(Q₁) ∪ V(Q₂)` (CRST, p. 108).

A triple `S = (A, C, B)` of disjoint sets is a *strip* when `A`, `B` are nonempty and every vertex
of `A ∪ B ∪ C` lies on a path with first vertex in `A`, last vertex in `B` and no other vertex in `A
∪ B`, its interior being in `C`; such a path is a *rung* of `S`, `V(S) = A ∪ B ∪ C`, and the
*reverse* of `S` is `(B, C, A)`. An *antistrip* is a strip of `Gᶜ`, with *antirungs*. A strip `S =
(A, C, B)` and an antistrip `T = (X, Z, Y)` with disjoint vertex sets are *parallel* when `A` is
complete to `X ∪ Z`, `B` is complete to `Y ∪ Z`, `X` is anticomplete to `B ∪ C` and `Y` is
anticomplete to `A ∪ C`; they are *co-parallel* when `S` and the reverse of `T` are parallel. Two
strips *agree* on an antistrip when both are parallel to it or both co-parallel, and *disagree* when
one is parallel and the other co-parallel; likewise for two antistrips and a strip. Strips `S₁`,
`S₂` and antistrips `T₁`, `T₂`, pairwise disjoint, form a *twist* when `S₁`, `S₂` agree on one of
`T₁`, `T₂` and disagree on the other (CRST, p. 111).

A *striation* `L` is a family of strips `S₁, …, Sₘ` and a family of antistrips `T₁, …, Tₙ` such that
(CRST, p. 112):

- all are pairwise disjoint, and all their rungs and antirungs have odd length;
- `m, n ≥ 2`;
- distinct strips are anticomplete to each other and distinct antistrips are complete to each other;
- every `Sᵢ` and `Tⱼ` are parallel or co-parallel;
- for all `i ≠ i′` there are `j ≠ j′` such that `(Sᵢ, Sᵢ′, Tⱼ, Tⱼ′)` is a twist, and for all `j ≠
  j′` there are `i ≠ i′` such that it is a twist.

`V(L)` is the union of the vertex sets. A set `X ⊆ V(L)` is *local* with respect to `L` when it
meets at most one `V(Sᵢ)`, every antirung of every `Tⱼ` has a vertex outside `X`, and the part of
`X` in the strips is complete to the part of `X` in the antistrips; it *resolves* `L` when at most
one `Tⱼ` is not contained in `X`, every rung of every `Sᵢ` meets `X`, and `X` contains an end of
every edge between the strips and the antistrips. `L` is *maximal* when no striation `L′` has `V(L)
⊊ V(L′)` (CRST, p. 112).

Prove:

- A degenerate appearance of `K₄` is a knot, with `Q₁`, `Q₂` of length one (CRST, p. 108): the four
  branches of length one are the edges of a cycle of length four of `H`, `Q₁` and `Q₂` are its two
  pairs of opposite edges, and `P₁`, `P₂` are the paths of `L(H)` on the other two branches. The two
  notions of "local" agree on it; a set resolves the knot if and only if it saturates the appearance
  and meets both `V(P₁)` and `V(P₂)` (**CRST 9.2**, p. 109). Conversely, in any graph, Berge or not,
  a knot in which `Q₁`, `Q₂` have length one and `P₁`, `P₂` have odd length induces a degenerate
  appearance of `K₄` of which it is the knot in this way; in a Berge graph every knot with `Q₁`,
  `Q₂` of length one is of this kind, by CRST 9.1.
- **CRST 9.1** (p. 108). In a knot in a Berge graph all four of `P₁, P₂, Q₁, Q₂` have odd length,
  and both `P₁`, `P₂` have length one or both `Q₁`, `Q₂` have length one.
- **CRST 9.3** (p. 109), in corrected form. Let `(P₁, P₂, Q₁, Q₂)` be a knot inducing `K`, and
  assume that no `K₄`-enlargement appears in `G` or in `Gᶜ` and that no appearance of `K₄` in `G` or
  in `Gᶜ` is overshadowed. Let `F` be a connected set outside `K` whose set of attachments in `K` is
  not local. Then one of the following holds:
  1. some vertex of `F` has a neighbour set in `K` that resolves the knot;
  2. for `(a, P, P′)` one of `(a₁, P₁, P₂)`, `(b₁, P₁, P₂)`, `(a₂, P₂, P₁)`, `(b₂, P₂, P₁)`, and `W
     = V(P′) ∪ V(Q₁) ∪ V(Q₂)`, there is a path `R` in `F` with ends `r₁`, `r₂` such that `r₁` and
     `a` have the same neighbours in `W`, there are no edges between `V(R) ∖ {r₁}` and `W`, `r₂` has
     a neighbour in `V(P) ∖ {a}`, and there are no edges between `V(R) ∖ {r₂}` and `V(P) ∖ {a}`;
  3. for `(a, b, P, P′)` one of `(a₁, b₁, P₁, P₂)`, `(a₂, b₂, P₂, P₁)`, and `W = V(P′) ∪ V(Q₁) ∪
     V(Q₂)`, there is an odd path `R` in `F` with ends `r₁`, `r₂` such that `r₁` and `a` have the
     same neighbours in `W`, `r₂` and `b` have the same neighbours in `W`, there are no edges
     between `R*` and `W`, and every edge between `V(R)` and `V(P)` is `r₁a` or `r₂b`;
  4. for `(x, Q, Q′)` one of `(x₁, Q₁, Q₂)`, `(y₁, Q₁, Q₂)`, `(x₂, Q₂, Q₁)`, `(y₂, Q₂, Q₁)`, some `f
     ∈ F` has the same neighbours as `x` in `V(P₁) ∪ V(P₂) ∪ V(Q′)`, and `f` has a nonneighbour
     other than `x` in `V(Q)`.

  The lists in 2, 3 and 4 are the orbits of the printed outcomes under the symmetries of a knot:
  exchanging `P₁` with `P₂`, exchanging `Q₁` with `Q₂`, and the reversals they induce, a group of
  order eight acting on the cycle of the Checks below. In 3 the two namings of the ends of `R` give
  the same condition.
- **CRST 9.4** (p. 112). Assume that no `K₄`-enlargement appears in `G` or `Gᶜ` and no appearance of
  `K₄` in `G` or `Gᶜ` is overshadowed, and let `L` be a maximal striation. Then the set of
  neighbours in `V(L)` of every vertex outside `V(L)` is local with respect to `L` or resolves `L`.
- **CRST 9.5** (p. 113). Under the same assumptions, if `F` is a connected set outside `V(L)` each
  of whose vertices has a local set of neighbours in `V(L)`, then the set of attachments of `F` in
  `V(L)` is local.

**Checks.**
- In `doubleSplitGraph ε` with `m, n ≥ 2`, take the strips `Sᵢ = ({aᵢ}, ∅, {bᵢ})` and the antistrips
  `Tⱼ = ({cⱼ}, ∅, {dⱼ})`, each with one rung of length one. `Sᵢ` and `Tⱼ` are parallel when `ε i j =
  false` and co-parallel when `ε i j = true`, and all conditions of a striation hold except possibly
  the last. These strips and antistrips form a striation exactly when any two rows of `ε` agree in
  some column and differ in another, and any two columns agree in some row and differ in another;
  for `m = n = 2` this holds for `ε = ((false, false), (false, true))` and fails for constant `ε`.
- The printed fourth outcome of CRST 9.3 asks that `f` be nonadjacent to the other end of `Q`. That
  is the form above when `Q` has length one, and it is not a target for longer `Q`.
- The printed form fails when `Q` has length three, on the graph that the formalization
  `mahdi-jfri/StrongPerfectGraphTheorem` exhibits (see the section on existing formalizations). On
  `Fin 11` join each vertex to the larger vertices listed after it: `0: 1 4 5 6 8 10`, `1: 5 6 7 9`,
  `2: 3 4 5 6 9 10`, `3: 5 6 7 8`, `4: 6 7 8 9 10`, `5: 7 8 9`, `6: 8 9 10`, `7: 8 9 10`, `8: 10`,
  `9: 10`. The graph is Berge; `P₁ = 0 1`, `P₂ = 2 3`, `Q₁ = 4 5 6 7`, `Q₂ = 8 9` form a knot; no
  `K₄`-enlargement appears in it or in its complement; `K₄` appears only in the complement, and no
  appearance is overshadowed; and the attachments `{0, 2, 4, 6, 7, 8, 9}` of `F = {10}` are not
  local. Outcome 1 fails, since neither end of the edge `1 5` is a neighbour of `10`; outcomes 2 and
  3 fail; the corrected fourth outcome holds for `x = x₁ = 4`, with the nonneighbour `5` of `10` in
  `Q₁`. The printed one fails: for `x = 4` because `10` is adjacent to the other end `7` of `Q₁`,
  and for the other three choices of `x` because `10` and `x` have different neighbours in
  `V(P₁) ∪ V(P₂) ∪ V(Q′)`. All of this is checked by enumeration.
- In a knot the eight ends form a cycle `a₁ x₁ a₂ y₂ b₁ y₁ b₂ x₂` of adjacencies between the ends of
  the paths and the ends of the antipaths; exchanging the two paths and renaming, or the two
  antipaths, preserves the definition.
- The converse of CRST 9.2 needs the paths to be odd: with `Q₁ = x₁ y₁`, `Q₂ = x₂ y₂` of length one,
  `P₂ = a₂ b₂` and `P₁ = a₁ m b₁` of length two, the conditions of a knot determine a graph on nine
  vertices, not Berge, in which `x₁ a₁ m b₁ y₂` is an induced 5-cycle, so it is not the line graph
  of a bipartite graph.

*Needs:* §5.1 to §5.5, §4.1, §4.2.

### 6.2 Double split graphs and step 3

Prove:

- A knot is a striation: if `(P₁, P₂, Q₁, Q₂)` is a knot in a Berge graph, then the strips `({aᵢ},
  Pᵢ*, {bᵢ})` and the antistrips `({xⱼ}, Qⱼ*, {yⱼ})` form a striation with `m = n = 2`. The rungs
  and antirungs are the four paths and antipaths, odd by CRST 9.1; each strip is parallel to each
  antistrip except that `P₂` and `Q₂` are co-parallel, so the two strips agree on `Q₁` and disagree
  on `Q₂`. With the first statement of §6.1, a Berge graph with a degenerate appearance of `K₄` has
  a striation, whose vertex set is that of the appearance.
- Disconnected graphs: a Berge graph on at least five vertices that is not connected and has an edge
  admits a balanced skew partition. Route: choose an edge `uv` such that `V ∖ {u, v}` is not
  connected, any edge when there are at least three components and an edge of a component with at
  least three vertices otherwise; then `(V ∖ {u, v}, {u, v})` is a skew partition whose second part
  has anticomponents of one vertex, and CRST 4.1 applies.
- **CRST 9.6** (p. 116), step 3. Let `G` be Berge such that every appearance of `K₄` in `G` and in
  `Gᶜ` is degenerate and `(K_{3,3}).lineGraph` is not an induced subgraph of `G`. Then `G` is a
  double split graph, or `G` admits a balanced skew partition, or one of `G`, `Gᶜ` admits a proper
  2-join, or `K₄` appears in neither `G` nor `Gᶜ`.
- **CRST 9.7** (p. 118). If `G` is Berge and `K₄` appears in `G`, then one of `G`, `Gᶜ` is the line
  graph of a bipartite graph, or `G` is a double split graph, or one of `G`, `Gᶜ` admits a proper
  2-join, or `G` admits a balanced skew partition.

Route (CRST, pp. 116–118). For 9.6: by 5.3 no `K₄`-enlargement appears in `G` or `Gᶜ`, and by 7.5 it
may be assumed that no appearance of `K₄` in either is overshadowed. The hypotheses and the
conclusion are invariant under complementation, so let `G` have a degenerate appearance of `K₄`,
hence a striation, and take a maximal one `L`. By 9.4 the vertices outside `V(L)` form two sets:
`M`, whose members have local sets of neighbours in `V(L)`, and `N`, whose members have sets of
neighbours that resolve `L`. If a vertex of `N` has a nonneighbour in a strip, then 9.5, applied in
`G` and in `Gᶜ`, gives a loose skew partition, and 4.2 applies; so `N` is complete to the strips
and, by complementation, `M` is anticomplete to the antistrips. If `M` and `N` are both nonempty,
9.5 gives a loose skew partition again. If both are empty, then by 9.1 a strip with more than two
vertices is one side of a proper 2-join of `G`, an antistrip with more than two vertices gives one
of `Gᶜ`, and otherwise `G` is a double split graph. In the remaining case, after complementation,
`N` is empty and `M` is not. If a component of `M` has no attachment in `V(L)`, then `G` is not
connected, and the statement on disconnected graphs applies, `G` having an edge and at least eight
vertices. Otherwise let `M₁` be the union of the components of `M` with an attachment in `V(S₁)`,
nonempty after renumbering. If some antistrip `(Xⱼ, Zⱼ, Yⱼ)` has a vertex `z ∈ Zⱼ`, then `z` is
complete to `V(S₁)`, the set `V(S₁) ∪ {z}` is the second part of a skew partition with the
anticomponent `{z}`, and 4.1 applies. If every `Zⱼ` is empty, `M₁ ∪ V(S₁)` is one side of a proper
2-join of `G`. 9.7 combines 5.1, 5.2 and 9.6.

**Checks.**
- The line graph of `K_{3,3}` minus an edge satisfies CRST 9.6 through its first outcome.
- The edgeless graph on eight vertices is Berge and disconnected and has no skew partition, and the
  graph of two disjoint edges has none either; the statement about disconnected graphs in the route
  needs an edge and five vertices. It holds for all `295` and `5991` disconnected Berge graphs with
  an edge on five and six labelled vertices, by enumeration.
- In CRST 9.7 "line graph" is the line graph of a bipartite graph, as in CRST 5.1.

*Needs:* §6.1, §5.1 (CRST 5.3), §5.4 (CRST 7.5), §5.6, §4.4, §3.1, §3.3, §2.6.

### 6.3 Attachments to a prism

For a prism `K` formed by paths `Rᵢ` from `aᵢ` to `bᵢ`: a set `X` *saturates* the prism when it
contains at least two vertices of each triangle; a vertex is *major* with respect to the prism when
its neighbour set saturates it; a set `X ⊆ V(K)` is *local* when `X ⊆ V(Rᵢ)` for some `i` or `X` is
contained in one of the two triangles (CRST, p. 119).

Prove:

- **CRST 10.1** (p. 119). Let `F` be a connected set outside a prism `K` in a Berge graph, with no
  vertex major with respect to `K`, whose set of attachments in `K` is not local. Then there is a
  path `f₁ ⋯ fₙ` in `F` with `n ≥ 1` such that, after a permutation of the indices `1, 2, 3` and
  possibly the exchange of the `aᵢ` with the `bᵢ`, one of the following holds:
  1. `f₁` has two adjacent neighbours in `R₁`, `fₙ` has two adjacent neighbours in `R₂`, and there
     are no other edges between the path and `V(K)`; then `G` has an induced subgraph that is the
     line graph of a bipartite subdivision of `K₄`;
  2. `n ≥ 2`, `f₁` is adjacent to `a₁, a₂, a₃`, `fₙ` to `b₁, b₂, b₃`, and there are no other edges
     between the path and `V(K)`;
  3. `n ≥ 2`, `f₁` is adjacent to `a₁, a₂`, `fₙ` to `b₁, b₂`, and there are no other edges between
     the path and `V(K)`;
  4. `f₁` is adjacent to `a₁, a₂`, there is at least one edge between `fₙ` and `V(R₃) ∖ {a₃}`, and
     there are no other edges between the path and `V(K) ∖ {a₃}`.
- **CRST 10.2** (p. 121). Let `K` and `F` be as in 10.1, and suppose that some path `f₁ ⋯ fₙ` in `F`
  satisfies the first outcome of 10.1 as written there, with `R₁` and `R₂`. Then `R₁` and `R₂` both
  have length one, or `K₄` has a nondegenerate appearance in `G`.
- **CRST 10.3** (p. 122). Let `K₄` have no nondegenerate appearance in `G`, let `R₁, R₂, R₃` form a
  prism `K`, and let `F` be a connected set outside `K` with no vertex major with respect to `K`.
  Suppose `F` has an attachment in the interior of `R₁` and an attachment not in `R₁`. Then there is
  a path `f₁ ⋯ fₙ` in `F` with `n ≥ 1` such that either `f₁` is adjacent to `a₂` and `a₃`, `fₙ` has
  a neighbour in `V(R₁) ∖ {a₁}`, and there are no other edges between `{f₁, …, fₙ}` and `V(K) ∖
  {a₁}`; or the same holds with `b₁, b₂, b₃` in place of `a₁, a₂, a₃`.
- **CRST 10.4** (p. 122). Let `K₄` have no nondegenerate appearance in `G`, let `R₁, R₂, R₃` form a
  prism `K`, and let `F` be a connected set outside `K` such that, if the prism is even, no vertex
  of `F` is major with respect to `K`. If the set of attachments of `F` in `K` is not local and
  contains no vertex of `R₃`, then `F` has at least two vertices and its set of attachments is
  exactly `{a₁, b₁, a₂, b₂}`.
- **CRST 10.5** (p. 123). If `K₄` has no nondegenerate appearance in `G` and some vertex is major
  with respect to an even prism in `G`, then `G` admits a balanced skew partition.

**Checks.**
- In the prism with lengths `(1, 1, 1)` the set `{a₁, a₂, b₁, b₂}` saturates the prism and is not
  local.
- The symmetries used in CRST 10.1 form the group of order twelve generated by the permutations of
  the three paths and the exchange of the two triangles; in 10.3 only the exchange of the triangles
  is used, the path `R₁` being distinguished.
- A vertex adjacent to all six vertices of the prism with lengths `(1, 1, 1)` is major, and CRST
  10.1 does not apply to the set consisting of it.

*Needs:* §5.1, §5.4, §4.1, §4.2, §4.4.

### 6.4 The even prism and step 4

Prove **CRST 10.6** (p. 124), step 4: if `G` is Berge, `K₄` has no nondegenerate appearance in `G`,
and `G` contains an even prism, then `G` is an even prism with nine vertices, or `G` admits a proper
2-join or a balanced skew partition.

Route (CRST, pp. 124–127): by CRST 10.5 no vertex is major with respect to any even prism. A
*hyperprism* is a family of nine nonempty pairwise disjoint sets `Aᵢ, Cᵢ, Bᵢ` (`i = 1, 2, 3`) such
that for `i ≠ j` the set `Aᵢ` is complete to `Aⱼ`, `Bᵢ` is complete to `Bⱼ`, and there are no other
edges between `Sᵢ = Aᵢ ∪ Bᵢ ∪ Cᵢ` and `Sⱼ`; every vertex of `Sᵢ` lies on a path between `Aᵢ` and
`Bᵢ` with interior in `Cᵢ`; and some such path for `i = 1` is even (CRST, p. 124). An even prism is
one, and a hyperprism with the largest union is taken. By 10.3 and 10.5 the set of attachments of
every connected set outside it lies in one `Sᵢ`, in `A₁ ∪ A₂ ∪ A₃` or in `B₁ ∪ B₂ ∪ B₃`. A component
attached only to `A₁ ∪ A₂ ∪ A₃` gives a skew partition that 2.6, 2.7 and 4.5 make balanced.
Otherwise `S₁` with the components attached to it is one side of a proper 2-join, unless it is a
path between the single vertices of `A₁` and `B₁`; if this happens for all three `Sᵢ`, then `G` is
an even prism, which has a proper 2-join or has nine vertices.

**Checks.**
- The even prism on nine vertices has no proper 2-join and no skew partition (§2.7); it is the
  exception named in CRST 10.6.
- The even prism with lengths `(2, 2, 4)` is Berge and has two proper 2-joins.
- The prism with lengths `(1, 1, 1)` is odd, and CRST 10.6 says nothing about it; it is the
  complement of `cycleGraph 6` and has no proper 2-join and no skew partition.

*Needs:* §6.3, §5.6, §4.2, §4.4, §3.1, §3.3.

### Examples

The knot of the line graph of `K_{3,3}` minus an edge; the double split graphs on eight vertices as
striations; the even prisms with path lengths `(2, 2, 2)` and `(2, 2, 4)`.

### Dependencies

Layers 1 to 5.

## Layer 7: long odd prisms

### 7.1 Step-connected strips and 1-breakers

Let `S = (A, C, B)` be a strip (§6.1). A *step* is a pair of rungs `a₁ R₁ b₁`, `a₂ R₂ b₂` with no
common vertex such that `a₁a₂` and `b₁b₂` are edges and there are no other edges between `V(R₁)` and
`V(R₂)`; the edges `a₁a₂`, `b₁b₂` of steps are the *stepped edges*. The strip is *step-connected*
when every vertex of `A ∪ B ∪ C` is in a step, and for every partition of `A`, or of `B`, into two
nonempty sets `X`, `Y` there is a step `R₁`, `R₂` with an end of `R₁` in `X` and an end of `R₂` in
`Y`; equivalently, the graph on `A` whose edges are the stepped edges within `A` is connected, and
likewise for `B` (CRST, pp. 127–128).

For a step-connected strip, a vertex outside `V(S)` is a *left-star* when it is complete to `A` and
anticomplete to `B ∪ C`, and a *right-star* when it is complete to `B` and anticomplete to `A ∪ C`.
A *banister* is a path `a R b` of `G ∖ V(S)` such that `a` is a left-star, `b` is a right-star, and
there are no edges between the interior of `R` and `V(S)`; the left-star is named first, and a
banister may have length one (CRST, p. 128).

A triple `(S, F, Q)` is a *1-breaker* when (CRST, p. 130):

- `S = (A, C, B)` is a step-connected strip;
- `F` is a connected set outside `V(S)` with no edges to `V(S)`, and some left-star and some
  right-star have neighbours in `F`;
- `Q` is an anticonnected set outside `V(S) ∪ F`;
- some vertex of `A` and some vertex of `B` have a nonneighbour in `Q`;
- every vertex of `Q` has a neighbour in `F` and a neighbour in `A ∪ B ∪ C`;
- some left-star with a neighbour in `F` is `Q`-complete;
- no vertex of `Q` is a left-star.

Prove:

- **CRST 11.3** (p. 129). If `G` is Berge and contains no even prism, then every rung of a
  step-connected strip with a banister `a₀ R₀ b₀` has odd length, and so has `R₀`.
- **CRST 11.5** (p. 131). If `K₄` does not appear in `G`, `G` contains no even prism, and there is a
  1-breaker in `G`, then `G` admits a balanced skew partition.

Route for CRST 11.5 (CRST, pp. 128–131). CRST first prove three lemmas on a step-connected strip
`S` with a banister, from CRST 2.4 and the attachments to a prism of §6.3 applied to the prism that
the banister forms with a step: 11.1 and 11.2 (pp. 128–129), by which a vertex outside `V(S)` with a
neighbour in the strip, joined to the ends of the banister by paths avoiding the strip, is a
left-star or is `B`-complete, under hypotheses on appearances of `K₄`; and 11.4 (p. 129), which
excludes an anticonnected set `Q` whose vertices have neighbours both in the strip and in a
connected set with no edges to the strip, under six conditions listed there. These lemmas are steps
of this route, used again in CRST's proofs of 12.1 and 12.5 (§7.2), and not targets.

**Checks.**
- In the long odd prism with path lengths `(1, 1, 3)` and triangles `a₁ a₂ a₃`, `b₁ b₂ b₃`, the
  triple `({a₁, a₂}, ∅, {b₁, b₂})` is a strip with the two rungs `a₁b₁`, `a₂b₂`, which form a step;
  it is step-connected, `a₃` is a left-star, `b₃` a right-star, and the path of length three from
  `a₃` to `b₃` is a banister.
- A strip with one rung is not step-connected: no vertex is in a step.
- In the prism with lengths `(1, 1, 1)` the same strip has the banister `a₃b₃` of length one.

*Needs:* §6.1, §6.3, §5.1, §5.4, §4.1, §4.2, §4.3, §4.4.

### 7.2 Staircases and 2-breakers

A *staircase* is a pair `K = (S, R₀)` of a step-connected strip `S = (A, C, B)` and a banister `a₀
R₀ b₀` of length at least three, with `V(K) = V(R₀) ∪ V(S)`. It is *maximal* when there is no
staircase `((A′, C′, B′), R₀′)` with `A ⊆ A′`, `B ⊆ B′`, `C ⊆ C′` and `V(S) ⊊ V(S′)`. With respect
to a staircase `K` (CRST, p. 134):

- a set `X ⊆ V(K)` is *local* when it is contained in one of `V(S)`, `V(R₀)`, `A ∪ {a₀}`, `B ∪
  {b₀}`;
- a vertex `v` outside `V(K)` is *minor* when its set of neighbours in `V(K)` is local, and *major*
  when it has neighbours in all of `A`, `B` and `V(R₀)`;
- `v` is *left-diagonal* when it is `(A ∪ {b₀})`-complete, *right-diagonal* when it is `(B ∪
  {a₀})`-complete, and *central* when it is `(A ∪ B)`-complete and nonadjacent to both `a₀` and
  `b₀`.

The staircase is *strongly maximal* when it is maximal and, in addition, `C ≠ ∅` or there is no
staircase `(S′, R′)` of the complement `Gᶜ`, with any banister `R′`, such that `V(S) ⊊ V(S′)`. A
*2-breaker* is a pair `(K, Q)` of a strongly maximal staircase `K` and an anticonnected set `Q`
outside `V(K)` such that some vertex of `A` and some vertex of `B` are `Q`-complete, `a₀` and `b₀`
are not `Q`-complete, and some vertex of `R₀` is `Q`-complete (CRST, p. 140).

Prove, for a Berge graph `G` in which `K₄` does not appear and which has no even prism and no
1-breaker:

- **CRST 12.1** (p. 134). Let `K` be a maximal staircase and `v` a vertex outside `V(K)`. Then
  exactly one of the following holds: `v` is minor, and then `v` is a left-star or is not
  `A`-complete, and is a right-star or is not `B`-complete; `v` is major, and then it is
  left-diagonal, right-diagonal or central; `v` is a left-star with a neighbour in `R₀ ∖ a₀`, or a
  right-star with a neighbour in `R₀ ∖ b₀`.
- **CRST 12.2** (p. 136). Let `K` be a maximal staircase and `F` a connected set outside `V(K)`
  whose set of attachments in `V(K)` is not local. Then `F` contains one of the following:
  1. a major vertex;
  2. a banister `u R v` such that there are no edges between `V(R)` and `V(R₀)`;
  3. a path `u R v`, possibly of length zero, such that either `u` is a left-star, `v` has a
     neighbour in `V(R₀) ∖ {a₀}`, and there are no edges between `V(R) ∖ {u}` and `V(S)`; or `u` is
     a right-star, `v` has a neighbour in `V(R₀) ∖ {b₀}`, and there are no edges between `V(R) ∖
     {u}` and `V(S)`.
- **CRST 12.3** (p. 138). Let `K` be a maximal staircase and `F` a connected set outside `V(S)`,
  possibly meeting `V(R₀)`, that contains a left-star and has an attachment in `B ∪ C`. Then `F`
  contains a major vertex or a banister.
- **CRST 12.4** (p. 140). If there is a 2-breaker in `G`, then `G` admits a balanced skew partition.
- **CRST 12.5** (p. 142). Assume also that `G` has no 2-breaker, let `K` be a strongly maximal
  staircase and `q₁ ⋯ q_k` an antipath such that `q₂, …, q_{k−1}` are both left- and right-diagonal,
  `q₁` is left- and not right-diagonal, and `q_k` is right- and not left-diagonal. Then `q₁` is a
  left-star and `q_k` is a right-star.

**Checks.**
- The staircase of the long odd prism with lengths `(1, 1, 3)` from the first Check of §7.1 has `C =
  ∅` and no vertex outside it.
- Strong maximality compares the staircase with staircases of the complement, not of `G`: when `C =
  ∅`, so that every rung is an edge, it is asked that no staircase of `Gᶜ`, whatever its banister,
  has a strip with a strictly larger vertex set. A staircase whose strip has the largest number of
  vertices among the staircases of `G` and of `Gᶜ` together is strongly maximal in its graph.
- A central vertex `q` that is major, the case that occurs in CRST 12.1, gives the 2-breaker `(K,
  {q})` when `K` is strongly maximal (CRST, p. 140).
- "Minor" and "major" exclude each other: a set meeting `A`, `B` and `V(R₀)` is contained in none of
  the four sets of the definition of "local", since `V(S)` and `V(R₀)` are disjoint and `A ∪ {a₀}`
  does not meet `B`.

*Needs:* §7.1, §6.1, §5.1, §5.4, §4.1, §4.2, §4.3, §4.4.

### 7.3 Right-sequences and 3-breakers

For a staircase `K = ((A, C, B), a₀ R₀ b₀)`, a *right-sequence* is a sequence `x₁, …, x_t` of
distinct `B`-complete vertices such that, for each `i`: if `xᵢ` is `A`-complete, then some `x_h`
with `h < i` is nonadjacent to `xᵢ`; and if `xᵢ` is `A`-anticomplete, then there is a banister
`r R xᵢ` such that `r` has a nonneighbour in `{x₁, …, x_{i−1}}`. The *predecessor* of an `xᵢ` with an
earlier nonneighbour is the earliest one. The *trajectory* of `xᵢ` is the antipath `w₁ ⋯ wₙ` with
`w₁ = xᵢ`, each `wⱼ` with `j < n` being `A`-complete with predecessor `wⱼ₊₁`, and `wₙ` having a
nonneighbour in `A`; the trajectory of an `A`-complete vertex `v` outside the sequence and not
complete to it is `v` followed by the trajectory of its earliest nonneighbour. The *birth* of a
left-star not complete to the sequence is its earliest nonneighbour in it, and a banister `a R b` is
*`b`-optimal* when `a` is not complete to the sequence and no banister `a′ R′ b` with `a′` not
complete to the sequence has an earlier birth of `a′` (CRST, p. 145).

A *3-breaker* is a pair `(K, x)` of a strongly maximal staircase `K` and a vertex `x` outside `V(K)`
that is `B`-complete, not `A`-complete and not `A`-anticomplete (CRST, p. 151).

Prove, for a Berge graph `G` in which `K₄` does not appear and which has no even prism, no 1-breaker
and no 2-breaker, and a strongly maximal staircase `K`:

- **CRST 13.1** (p. 145). Let `x₁, …, x_t` be a right-sequence, `b` a right-star, `a R b` a
  `b`-optimal banister and `a w₁ ⋯ wₙ` the trajectory of `a`. Then `n` is odd, and either `b` is the
  only vertex of `R` that is `{w₁, …, wₙ}`-complete, or `R` has length one and there is an even `m`
  with `1 ≤ m < n` such that `a w₁ ⋯ w_m b` is an antipath.
- **CRST 13.2** (p. 148). Every member of a right-sequence is adjacent to `a₀`.
- **CRST 13.3** (p. 151). If there is a 3-breaker in `G`, then `G` admits a balanced skew partition.

**Checks.**
- The empty sequence is a right-sequence, and an initial segment of a right-sequence is one.
- The first member `x₁` of a right-sequence is neither `A`-complete nor `A`-anticomplete, since both
  conditions refer to earlier members; so, when it lies outside `V(K)` and `K` is strongly maximal,
  `(K, x₁)` is a 3-breaker.
- In the staircase of the prism with lengths `(1, 1, 3)` there is no vertex outside, so there is no
  3-breaker.

*Needs:* §7.2, §7.1, §4.1, §4.2, §4.3, §4.4.

### 7.4 The long odd prism and step 5

Prove **CRST 13.4** (p. 152), step 5: let `G` be Berge such that `K₄` appears in neither `G` nor
`Gᶜ`, and suppose that `G` contains a long odd prism. Then one of `G`, `Gᶜ` admits a proper 2-join,
or `G` admits a balanced skew partition, or `G` admits a proper homogeneous pair.

Prove also the two statements with which the proof begins:

- A long odd prism contains a staircase: if paths `R₀, R₁, R₂` from `aᵢ` to `bᵢ` form an odd prism
  and `R₀` has length at least three, then `({a₁, a₂}, R₁* ∪ R₂*, {b₁, b₂})` is a step-connected
  strip, with the single step `R₁`, `R₂`, and `a₀ R₀ b₀` is a banister, so the two form a staircase.
  An odd prism that is long has such a path after renumbering.
- Existence: if `G` or `Gᶜ` has a staircase, then one of `G`, `Gᶜ` has a strongly maximal staircase.
  Among the staircases of both graphs take one whose strip has the largest number of vertices; it is
  maximal in its graph, and no staircase of the complement of that graph has a strip with a strictly
  larger vertex set.

Route (CRST, pp. 152–153). Assume there is no balanced skew partition and no proper 2-join in `G` or
`Gᶜ`. By CRST 10.6 neither `G` nor `Gᶜ` contains an even prism, and by 11.5, 12.4 and 13.3 neither
contains a 1-, 2- or 3-breaker. By the two statements above there is a strongly maximal staircase in
`G` or in `Gᶜ`. Everything used from here on, namely the absence of appearances of `K₄`, of even
prisms, of breakers, of proper 2-joins and of balanced skew partitions in both graphs, and the
conclusion, is the same for `G` and `Gᶜ`; so let `((A, C, B), a₀ R₀ b₀)` be a strongly maximal
staircase in `G`. Let `A₀`, `B₀` be the sets of left- and right-stars and `N` the set of `(A ∪
B)`-complete vertices; by 12.1 and the absence of 3-breakers these are all the `A`-complete and all
the `B`-complete vertices. By 12.3 and 4.5, every component of the rest of the graph either has no
attachment in `V(S)` or has all its attachments in `V(S)`, some of them in `A ∪ C` and some in `B ∪
C`. If `N = ∅`, the strip with the components attached to it is one side of a proper 2-join. If `C`
or the union of those components is nonempty, a skew partition with second part `N ∪ A ∪ B` arises,
and CRST 4.2 with CRST 2.1 contradicts the maximality of the staircase. Otherwise `(A, B)` is a
proper homogeneous pair. Because the staircase may be one of `Gᶜ`, this step needs the invariance of
proper homogeneous pairs under complementation (§3.2).

**Checks.**
- The long odd prism with lengths `(1, 1, 3)` has a proper 2-join; it has no skew partition that is
  balanced.
- This is the only step in which a homogeneous pair is produced (CRST, p. 153).

*Needs:* §7.1, §7.2, §7.3, §6.4, §4.1, §4.4, §3.1, §3.2, §3.3.

### 7.5 The classes `F₁` to `F₅` and recalcitrant graphs

Define the following classes of finite graphs (CRST, pp. 58–59):

- `F₁`: the Berge graphs in which every appearance of `K₄` is degenerate;
- `F₂`: the graphs `G` with `G, Gᶜ ∈ F₁` such that `(K_{3,3}).lineGraph` is not an induced subgraph
  of `G`;
- `F₃`: the Berge graphs `G` such that `K₄` appears in neither `G` nor `Gᶜ`;
- `F₄`: the `G ∈ F₃` with no even prism as an induced subgraph;
- `F₅`: the `G ∈ F₃` such that neither `G` nor `Gᶜ` has a long prism as an induced subgraph.

A graph `G` is *recalcitrant* when it is Berge; neither `G` nor `Gᶜ` is the line graph of a
bipartite graph, and `G` is not a double split graph; neither `G` nor `Gᶜ` admits a proper 2-join;
and `G` admits no proper homogeneous pair and no balanced skew partition (CRST, p. 154).

Prove:

- Each class is closed under induced subgraphs and isomorphism, by the transport statements of §5.1
  and §5.4; `F₅ ⊆ F₄ ⊆ F₃ ⊆ F₂ ⊆ F₁`; `F₂`, `F₃` and `F₅` are closed under complementation; `G` is
  recalcitrant if and only if `Gᶜ` is.
- Every recalcitrant graph belongs to `F₅` (CRST, p. 154): by CRST 9.7 `K₄` appears in neither `G`
  nor `Gᶜ`; by 10.6 applied to `G` and to `Gᶜ`, neither has an even prism, the even prism on nine
  vertices being the line graph of a bipartite graph (§2.7); by 13.4 applied to `G` and to `Gᶜ`,
  neither has a long odd prism.
- **CRST 13.6** (p. 154). Let `G ∈ F₅`, `P` a path of odd length and `X` an anticonnected set
  disjoint from `V(P)` such that both ends of `P` are `X`-complete. Then some edge of `P` is
  `X`-complete, or `P` has length three and there is an odd antipath joining the internal vertices
  of `P` with interior in `X`.
- **CRST 13.7** (p. 154). Let `G ∈ F₅`, let `X`, `Y` be disjoint nonempty anticonnected sets,
  complete to each other, and `P = p₁ ⋯ pₙ` a path of even length greater than `0` such that `p₁` is
  the only `X`-complete vertex of `P` and `pₙ` the only `Y`-complete one. Then `P` has length two,
  and there are an antipath `Q` between `p₂` and `p₃` with interior in `X` and an antipath `R`
  between `p₁` and `p₂` with interior in `Y`, exactly one of which is odd.

In CRST 13.6 and 13.7 the path `P` is disjoint from `X`, respectively from `X ∪ Y`, as in CRST 2.1
and 2.9.

**Checks.**
- `F₅ ⊆ F₄` although `F₅` is defined from `F₃`: an even prism has paths of length at least two and
  is long.
- The complement of `cycleGraph 6` is a prism that is not long, so membership in `F₅` does not
  exclude prisms; the long odd prism with lengths `(1, 1, 3)` is not in `F₅`.
- CRST 13.6 is CRST 2.1 without the leap: a leap for a path of length at least five gives a long
  prism.
- `F₄` is defined asymmetrically, the even prism being excluded from `G` only, and no closure under
  complementation is claimed for it. The assembly applies step 4 to `G` and to `Gᶜ`.
- The complete graph on `n ≥ 1` vertices is the line graph of the star with `n` edges, and
  `cycleGraph 6` is its own line graph, so neither is recalcitrant. Every counterexample to the
  decomposition theorem would be recalcitrant, and the theorem of Layer 10 about recalcitrant graphs
  is that one of `G`, `Gᶜ` is bipartite.

*Needs:* §5.1, §5.4, §5.6, §6.2, §6.4, §7.4, §4.1, §4.2.

### Examples

The staircase in the long odd prism with path lengths `(1, 1, 3)`; the classes `F₁` to `F₅` on the
prisms and on the line graphs of §5.1.

### Dependencies

Layers 1 to 6.

## Layer 8: the double diamond and graphs in `F₆`

### 8.1 Cubes and step 6

The *double diamond* is the graph on `a₁, …, a₄, b₁, …, b₄` in which every two `aᵢ` are adjacent
except `a₃a₄`, every two `bᵢ` are adjacent except `b₃b₄`, and `aᵢbᵢ` is an edge for each `i` (CRST,
p. 155). For disjoint sets `A`, `B`, a *square* in `(A, B)` is a hole `a₁ b₁ b₂ a₂` of length four
with `a₁, a₂ ∈ A` and `b₁, b₂ ∈ B`. The pair `(A, B)` is *square-connected* when `A` and `B` have at
least two elements each, for every partition of `A` into two nonempty sets there is a square `a₁ b₁
b₂ a₂` with `a₁` in one part and `a₂` in the other, and for every partition of `B` into two nonempty
sets there is a square with `b₁` in one part and `b₂` in the other. An *antisquare* is a square of
`Gᶜ`, and `(A, B)` is *antisquare-connected* when it is square-connected in `Gᶜ`. A quadruple `(A,
B, C, D)` is a *cube* when the four sets are pairwise disjoint and nonempty, `A` is complete to `C`,
`B` is complete to `D`, `A` is anticomplete to `D`, `B` is anticomplete to `C`, `(A, B)` is
square-connected and `(C, D)` is antisquare-connected. It is *maximal* when no other cube `(A′, B′,
C′, D′)` has `A ⊆ A′`, `B ⊆ B′`, `C ⊆ C′`, `D ⊆ D′`; it *forms* the subgraph induced on the union
(CRST, pp. 155–156).

Define `F₆`: the `G ∈ F₅` with no induced subgraph isomorphic to the double diamond (CRST, pp.
58–59). Prove:

- If `(A, B, C, D)` is a cube of `G`, then `(C, D, B, A)` is a cube of `Gᶜ`; the double diamond is
  isomorphic to its complement, so `F₆` is closed under complementation.
- A graph with a double diamond has a cube: in the double diamond, `({a₁, a₂}, {b₁, b₂}, {a₃, a₄},
  {b₃, b₄})` is a cube. An induced embedding carries a double diamond to a double diamond and a cube
  to a cube, so `F₆` is closed under induced subgraphs and isomorphism.
- **CRST 14.1** (p. 156). Let `G ∈ F₅`, `(A, B, C, D)` a maximal cube forming `K`, `v` a vertex
  outside `V(K)` and `X` its set of neighbours in `V(K)`. Then either `X` is contained in one of `A
  ∪ B`, `C ∪ D`, `A ∪ C`, `B ∪ D` and `X ∩ (A ∪ C)` is complete to `X ∩ (B ∪ D)`; or `X` includes
  one of `A ∪ B`, `C ∪ D`, `A ∪ D`, `B ∪ C` and `(A ∪ D) ∖ X` is anticomplete to `(B ∪ C) ∖ X`. In
  the first case `v` is *minor* and in the second *major*; no vertex is both.
- **CRST 14.2** (p. 157). Under the same hypotheses, let `F` be a connected set of minor vertices
  outside `V(K)` and `X` its set of attachments in `V(K)`. Then `X` is contained in one of `A ∪ B`,
  `C ∪ D`, `A ∪ C`, `B ∪ D`, and `X ∩ (A ∪ C)` is complete to `X ∩ (B ∪ D)`.
- **CRST 14.3** (p. 160), step 6. If `G ∈ F₅` contains a double diamond, then one of `G`, `Gᶜ`
  admits a proper 2-join, or `G` admits a balanced skew partition. Hence every recalcitrant graph
  belongs to `F₆`.

**Checks.**
- In the double diamond, `({a₁, a₂}, {b₁, b₂}, {a₃, a₄}, {b₃, b₄})` is a cube: `a₁ b₁ b₂ a₂` is a
  square, and `a₃ b₄ b₃ a₄` is an antisquare.
- The double diamond is Berge, is isomorphic to its complement, has exactly one skew partition,
  which is not balanced, and has exactly one proper 2-join, as has its complement; so it satisfies
  CRST 14.3 through the 2-join, whether or not it lies in `F₅`.
- Complementation exchanges minor and major vertices of a cube, which halves the proof of CRST 14.3
  (CRST, p. 156).
- With every rung of length one, "square-connected" for `(A, B)` is "step-connected" for the strip
  `(A, ∅, B)` (CRST, p. 155).

*Needs:* §7.5, §7.1, §4.1, §4.2, §4.4, §3.1, §3.3.

### 8.2 Skew partitions, holes and antiholes in `F₆`

Prove, for `G ∈ F₆`:

- **CRST 15.1** (p. 162). If `G` admits a skew partition, then `G` admits a balanced skew partition.
- **CRST 15.2** (p. 163). Assume `G` admits no balanced skew partition, and let `X`, `Y` be nonempty
  disjoint sets, complete to each other. If `X ∪ Y = V`, then `G` is complete, or `Gᶜ` has exactly
  two components, each with at most two vertices. If `X ∪ Y ≠ V`, then `V ∖ (X ∪ Y)` is connected,
  and if moreover `X` has more than one element, every vertex of `X` has a neighbour in `V ∖ (X ∪
  Y)`.
- **CRST 15.3** (p. 163). Let `C` be a cycle of length at least six with vertices `p₁, …, pₙ` in
  order, `1 < h < i` and `i + 1 < j < n`, such that `C` is induced except possibly for the edge `p_h
  p_j`. Let `Y` be an anticonnected set disjoint from `V(C)` whose only complete vertices on `C` are
  `pₙ, p₁, pᵢ, pᵢ₊₁`, and `F` a path of `G ∖ Y` from `p_h` to `p_j`, possibly of length one, with no
  edges between its interior and `V(C) ∖ {p_h, p_j}`. Then some vertex of `F` is `Y`-complete.
- **CRST 15.4** (p. 164). Let `p₁ ⋯ pₘ` be a path, `2 ≤ s ≤ m − 2`, and `pₛ q₁ ⋯ qₙ pₛ₊₁` an
  antipath with `n ≥ 2`, such that `p₁` and `pₘ` are adjacent to all of `q₁, …, qₙ`. Then `n` is
  even and `m = 4`.
- **CRST 15.5** (p. 164). Let `C` be a hole, `X` an anticonnected set disjoint from `V(C)`, and `P`
  a path of `C` of length greater than one whose ends are `X`-complete and whose internal vertices
  are not. Then `P` has even length.
- **CRST 15.6** (p. 164). The statement CRST 3.3 (§4.3) holds without the vertex `z`.
- **CRST 15.7** (p. 166). A hole of length greater than four and an antihole of length greater than
  four have at most two common vertices.

Route for CRST 15.1 (CRST, p. 162): by CRST 4.2 the partition may be assumed not loose, and, if it
is not balanced, by the symmetry under complementation some odd path of length at least three has
its ends in the second part and its interior in the first. A path of this kind of length at least
five would give a leap, by CRST 2.1, and with it a long prism. So all such paths and antipaths have
length three, and those in two components and two anticomponents give eight vertices inducing a
double diamond or the line graph of `K_{3,3}` minus an edge, an appearance of `K₄`. All three are
excluded in `F₆`.

**Checks.**
- CRST 15.1 fails outside `F₆`: the two double split graphs on eight vertices (§2.6) have a skew
  partition and no balanced one. They are the double diamond and the line graph of `K_{3,3}` minus
  an edge, the two graphs at the end of the route.
- In CRST 15.2 with `X ∪ Y = V`: `cycleGraph 4` has `X = {0, 2}`, `Y = {1, 3}`, no skew partition,
  and its complement has two components with two vertices each.
- With CRST 1.5 (§3.3) and the fact that a minimum imperfect graph is recalcitrant, CRST 15.1 shows
  that a minimum imperfect graph admits no skew partition at all, which is Chvátal's skew partition
  conjecture for minimum imperfect graphs (CRST, p. 162); §10.3 gives it for minimal imperfect
  graphs.
- CRST 15.5 strengthens CRST 2.3: in a general Berge graph, an odd path `P` of this kind can occur
  only when its ends are the only `X`-complete vertices of `C`.

*Needs:* §8.1, §7.5, §4.1 to §4.4.

### Examples

The double diamond with its cube, its skew partition and its 2-join; `cycleGraph 4` in CRST 15.2.

### Dependencies

Layers 1 to 7.

## Layer 9: wheels

### 9.1 Wheels and odd wheels

A *wheel* in `G` is a pair `(C, Y)` such that `C` is a hole of length at least six, `Y` is a
nonempty anticonnected set disjoint from `V(C)`, and two disjoint edges of `C` are `Y`-complete. `C`
is the *rim* and `Y` the *hub*. A *segment*, or `Y`-segment, of a path or hole `H` is a maximal path
of `H` all of whose vertices are `Y`-complete. Here, as everywhere from Layer 3 on, a path is an
induced path of `G`: a path of a hole `C` is a path of `G` all of whose vertices and edges are
vertices and edges of `C`, so it has at most `#V(C) − 1` vertices, and two adjacent vertices of `C`
are joined by exactly one path of `C`, the edge between them. Maximality is among the paths of `H`
all of whose vertices are `Y`-complete. The wheel is *odd* when some segment of `C` has odd
length. Two distinct vertices of the rim have the *same wheel-parity* when some path of the rim
joining them contains an even number of `Y`-complete edges, and *opposite wheel-parity* otherwise
(CRST, pp. 53 and 166).

Define `F₇`: the `G ∈ F₆` such that neither `G` nor `Gᶜ` has an odd wheel (CRST, pp. 58–59). Prove:

- Transport: an induced embedding carries a wheel to a wheel with the same segments, so the
  existence of a wheel, and of an odd wheel, passes to every graph in which `G` is an induced
  subgraph. With the same statement for the complement, `F₇` is closed under induced subgraphs,
  isomorphism and complementation.
- **CRST 16.1** (p. 166). Let `G ∈ F₆`, let `(C, Y)` be a wheel and `v` a vertex outside `V(C) ∪ Y`
  that is not `Y`-complete and has two neighbours in `C` of opposite wheel-parity. Then every path
  of `C` between two neighbours of `v` of opposite wheel-parity contains a `(Y ∪ {v})`-complete
  edge. Moreover one of the following holds:
  1. `v` has exactly two neighbours in `C`, and they are adjacent and both `Y`-complete;
  2. there is a path `p₁ p₂ p₃` of `C` whose three vertices are `(Y ∪ {v})`-complete, and every
     other neighbour of `v` in `C` has the same wheel-parity as `p₁`;
  3. `(C, Y ∪ {v})` is a wheel.
- **CRST 16.2** (p. 169). Let `G ∈ F₆`, let `(C, Y)` be a wheel, and `F` a connected set outside
  `V(C) ∪ Y` with no `Y`-complete vertex. Let `X` be the set of attachments of `F` in `C`, and
  suppose that two vertices of `X` have opposite wheel-parity and two vertices of `X` are
  nonadjacent. Then one of the following holds:
  1. `(C, Y ∪ {v})` is a wheel for some `v ∈ F`;
  2. some `v ∈ F` has at least four neighbours in `C`, and there is a path `p₁ p₂ p₃` of `C` whose
     three vertices are `(Y ∪ {v})`-complete, such that every other neighbour of `v` in `C` has the
     same wheel-parity as `p₁`;
  3. the vertices of `C` can be numbered `p₁, …, pₙ` in order so that `p₁, p₂, p₃` are `Y`-complete
     and there is a path `p₁ f₁ ⋯ f_k p₃` with `f₁, …, f_k ∈ F` such that there are no edges between
     `{f₁, …, f_k}` and `{p₄, …, pₙ}`.
- Noncomplete vertices of an odd wheel (CRST, pp. 166 and 173–174). In a Berge graph the rim of an
  odd wheel `(C, Y)` has two nonadjacent vertices of opposite wheel-parity that are not
  `Y`-complete. Route: if every vertex of `C` were `Y`-complete, the segments would be the paths `C
  ∖ x`, of even length `#V(C) − 2`; so some vertex of `C` is not `Y`-complete. The segments are
  then the maximal runs of consecutive `Y`-complete vertices of the rim, and every `Y`-complete
  edge lies in one of them; the number of these edges is even by CRST 2.3, so at least two
  segments are odd. Take two odd segments with only even segments between them in one direction of
  the rim: the vertices that follow them in that direction are not `Y`-complete, are nonadjacent,
  and have opposite wheel-parity.
- **CRST 16.3** (p. 173), step 7. If `G ∈ F₆` has an odd wheel, then `G` admits a balanced skew
  partition. Hence every recalcitrant graph belongs to `F₇`.

Route for CRST 16.3 (CRST, pp. 173–174): choose an odd wheel `(C, Y)` with `Y` maximal and, subject
to that, with the fewest `Y`-complete edges on `C`. By 16.1 and CRST 2.10, no vertex outside `V(C) ∪
Y` that is not `Y`-complete has nonadjacent neighbours in `C` of opposite wheel-parity. The rim has
two vertices of opposite wheel-parity that are not `Y`-complete, by the statement before 16.3. Let
`X` be the set of `Y`-complete vertices. By CRST 15.2 either `G` admits a balanced skew partition,
or the set of vertices outside `X ∪ Y` is connected; in the second case a minimal connected subset
`F` of it such that two vertices of the rim of opposite wheel-parity, not `Y`-complete, have
neighbours in `F`, is a path and contains no vertex of `C`, and 16.2 turns it into an odd wheel
with hub `Y` and fewer `Y`-complete edges.

Note on the printed proof of 16.1 (pp. 166–169). In its claim (1), a set `Y′ ⊆ Y` is chosen minimal
among the anticonnected sets with an odd number of `Y′`-complete edges on a path `P`; the next step
needs that `v` is not `Y′`-complete, so the minimum is taken among the sets with that property as
well. The parity sentence there is to be read for `i − 1` and `j − i − 1`, and the appeal to
symmetry between the two arcs is not available after the choice of `Y′`: the cases are separated by
the length of the arc, the arc of length two needing an argument of its own.

**Checks.**
- Take `cycleGraph 6` with vertices `0, …, 5` and a vertex `y` adjacent to `0, 1, 3, 4`. Then `(C,
  {y})` is a wheel with the complete edges `01` and `34`, its segments are these two edges, of
  length one, so it is odd. The graph is Berge and has balanced skew partitions, for example `({2,
  5}, {0, 1, 3, 4, y})`.
- With `y` adjacent to `0, 1, 2` only, the complete edges `01`, `12` are not disjoint and `(C, {y})`
  is not a wheel.
- If every vertex of `C` is `Y`-complete, the segments are the paths `C ∖ x` for `x ∈ V(C)`, of
  length `#V(C) − 2`: a walk along `C` through all its vertices is a Mathlib path and is not
  induced, its ends being adjacent, and the hole is not a path. In a Berge graph this length is
  even, so the wheel is not odd: `cycleGraph 6` with a vertex `y` adjacent to all six is a wheel
  `(C, {y})` whose segments have length four. It has the balanced skew partition `({0, 3}, {1, 2,
  4, 5, y})`.
- In the odd wheel on `cycleGraph 6` with `y` adjacent to `0, 1, 3, 4`, the odd segments are `01`
  and `34`, and the vertices `2` and `5` that follow them are not `Y`-complete, are nonadjacent,
  and have opposite wheel-parity: each of the two paths of the rim between them has one
  `Y`-complete edge.
- By CRST 2.3 a hole has an even number of `Y`-complete edges or exactly two adjacent `Y`-complete
  vertices; a wheel has at least four `Y`-complete vertices, so the two paths of the rim between
  nonadjacent vertices have numbers of complete edges of the same parity, and wheel-parity is well
  defined for them. Two adjacent vertices of the rim are joined by one path of the rim only, the
  edge between them, so they have opposite wheel-parity exactly when both are `Y`-complete (CRST,
  proof of 16.2, p. 169).

*Needs:* §8.1, §8.2, §4.1 to §4.4.

### 9.2 Triangles and anticonnected sets in `F₇`

A *reflection* of a triangle `{a₁, a₂, a₃}` is a triangle `{b₁, b₂, b₃}` disjoint from it such that
`a₁b₁`, `a₂b₂`, `a₃b₃` are the only edges between the two; the six vertices induce the prism with
paths of length one. A set `F` *catches* a triangle when it is connected, disjoint from the
triangle, and each vertex of the triangle has a neighbour in `F` (CRST, p. 174).

Prove, for `G ∈ F₇`:

- **CRST 17.1** (p. 174). If `F` catches a triangle `A`, then `F` contains a reflection of `A` or
  some vertex of `F` has at least two neighbours in `A`.
- **CRST 17.4** (p. 177). Let `G ∈ F₇` and `P = p₁ ⋯ pₙ` a path of length greater than one. Let `X`,
  `Y` be anticonnected sets disjoint from `V(P)`, not necessarily disjoint from each other, such
  that `X ∪ Y` is anticonnected, `p₁` is `X`-complete, `pₙ` is the only `Y`-complete vertex of `P`,
  and `pₙ` is not `X`-complete. Let `z` be a vertex outside `X ∪ Y ∪ V(P)`, complete to `X ∪ Y` and
  with no neighbour in `P`. Let `pₙ x₁ ⋯ x_k y` be an antipath with `k ≥ 1`, `x₁, …, x_k ∈ X` and `y
  ∈ Y`. Then `pₙ₋₁` is nonadjacent to `x₁`.
- **CRST 17.5** (p. 178). Let `P = p₁ ⋯ pₙ` be an odd path of length greater than one, and `X`, `Y`
  anticonnected sets disjoint from `V(P)`, not necessarily disjoint from each other, such that `X ∪
  Y` is anticonnected, `p₁` is `X`-complete and `pₙ` is the only `Y`-complete vertex of `P`. Let `z`
  be a vertex outside `X ∪ Y ∪ V(P)`, complete to `X ∪ Y` and with no neighbour in `P`. Then an odd
  number of edges of `P` are `X`-complete.

CRST 17.2 and 17.3 (pp. 175, 177), strengthenings of CRST 2.10 for a connected set `F` and an
anticonnected set `Y` attached to a path `a a′ b′ b` of length three, are lemmas of CRST's proofs
and not targets: 17.2 is a step of the route of 17.5, and 17.3 a step of the route of 19.2 (§9.4).

**Checks.**
- In the prism with paths of length one, each triangle is a reflection of the other, and the set of
  the three vertices of one catches the other without any vertex having two neighbours in it.
- CRST 17.5 is false for general Berge graphs (CRST, p. 178); the hypothesis `G ∈ F₇` is used.
- In CRST 17.5 the path has an even number of vertices `n ≥ 4`, and `p₁` is not `Y`-complete.

*Needs:* §9.1, §8.2, §4.1, §4.2.

### 9.3 Pseudowheels

A *pseudowheel* is a triple `(X, Y, P)` such that `X`, `Y` are disjoint nonempty anticonnected sets,
complete to each other; `P = p₁ ⋯ pₙ` is a path of `G ∖ (X ∪ Y)` with `n ≥ 5`; `p₁` and `pₙ` are the
only `X`-complete vertices of `P`; and `p₁` is `Y`-complete, at least one other vertex of `P` is
`Y`-complete, and `p₂`, `pₙ` are not `Y`-complete. It is *optimal* when no pseudowheel `(X′, Y′,
P′)` has fewer `Y′`-complete vertices on `P′` than there are `Y`-complete vertices on `P`, and no
pseudowheel `(X, Y′, P)` has `Y ⊊ Y′` (CRST, pp. 182, 185).

Define `F₈`: the `G ∈ F₇` such that neither `G` nor `Gᶜ` has a pseudowheel (CRST, pp. 58–59). Prove,
for `G ∈ F₇`:

- Transport: an induced embedding carries a pseudowheel to a pseudowheel, so `F₈` is closed under
  induced subgraphs, isomorphism and complementation.
- **CRST 18.1** (p. 183). Let `X`, `Y` be disjoint nonempty anticonnected sets, complete to each
  other, and `p₁ p₂ p₃ p₄ p₅` a track of `G ∖ (X ∪ Y)`, induced except possibly for the edge `p₂p₅`,
  such that `p₁` and `p₅` are `X`-complete and `p₂, p₃, p₄` are not. If `p₁, p₃, p₄` are
  `Y`-complete, then so is one of `p₂`, `p₅`.
- **CRST 18.2** (p. 183). Let `X`, `Y` be disjoint nonempty anticonnected sets, complete to each
  other, and `P = p₁ ⋯ pₙ` a path of `G` of even length greater than zero such that `p₁` is
  `X`-complete, `pₙ` is not `X`-complete, and `pₙ` is the only `Y`-complete vertex of `P`. Suppose
  some `Y`-complete vertex is nonadjacent to both `pₙ₋₁` and `pₙ₋₂`. Then `P` has an odd number of
  `X`-complete edges, or `n = 3` and there is an odd antipath joining `pₙ₋₁` and `pₙ` with interior
  in `X`. The path is not assumed to avoid `X ∪ Y`; this is the printed form, and it contains the
  form for paths of `G ∖ (X ∪ Y)` in which the statement is used.
- **CRST 18.3** (p. 184), in corrected form. Let `X`, `Y` be disjoint nonempty anticonnected sets,
  complete to each other, and `P = p₁ ⋯ pₙ` a path of `G ∖ (X ∪ Y)` with `n ≥ 5` such that `p₁`,
  `pₙ` are the only `X`-complete vertices of `P`. Then `P` has even length. Assume in addition that
  at least two vertices of `P` are `Y`-complete; both of the following conclusions are under this
  assumption. If `P′` is a maximal subpath of `P` none of whose internal vertices is `Y`-complete,
  and `P′` has length at least two, then the length of `P′` has the parity of the number of ends of
  `P′` that belong to `{p₁, pₙ}` and are not `Y`-complete. And the number of `Y`-complete edges of
  `P` has the parity of the number of elements of `{p₁, pₙ}` that are `Y`-complete.
- **CRST 18.4** (p. 184). In a pseudowheel `(X, Y, P)`, the path `P` contains an odd number, at
  least three, of `Y`-complete edges, and has length at least six.
- **CRST 18.7** (p. 190), step 8. If `G ∈ F₇` has a pseudowheel, then `G` admits a balanced skew
  partition. Hence every recalcitrant graph belongs to `F₈`.

Route for CRST 18.7 (CRST, pp. 185–190). Take an optimal pseudowheel `(X, Y, P)`. CRST first prove
18.5 and 18.6 (pp. 185, 188), on the attachments to `P` of a vertex, and of a connected set, that is
not `Y`-complete; then CRST 15.2 (§8.2), applied to `Y` and the set of `Y`-complete vertices, gives
a balanced skew partition or a connected set whose attachments to `P` contradict 18.6. The two
lemmas are steps of this route, not targets.

**Checks.**
- The restriction to length at least two in CRST 18.3 is needed: a `Y`-complete edge of `P` is a
  maximal subpath without `Y`-complete internal vertices, of length one, with no end that is not
  `Y`-complete; the statement without the restriction would say that `1` is even, while the last
  sentence of 18.3 and 18.4 require `Y`-complete edges.
- The assumption of two `Y`-complete vertices in CRST 18.3 is needed for the count of `Y`-complete
  edges: on the path `0 1 2 3 4` with a vertex `5` adjacent to `0`, `4` and a vertex `6` adjacent
  to `0`, `5`, take `X = {5}` and `Y = {6}`. The graph is in `F₇`, the hypotheses on `X` and `P`
  hold, `0` is the only `Y`-complete vertex of `P`, and `P` has no `Y`-complete edge, while one
  element of `{p₁, pₙ}` is `Y`-complete.
- A wheel `(C, Y)` with a segment `uv` of length one gives the pseudowheel `({u}, Y, C ∖ u)` read
  from `v`: the two neighbours of `u` on `C` are the ends of the path (CRST, p. 182).
- In a pseudowheel `p₁` and `pₙ` are nonadjacent, being ends of an induced path with at least five
  vertices.

*Needs:* §9.1, §9.2, §8.2, §7.5, §4.1, §4.2, §4.4.

### 9.4 Wheel systems

A *frame* is a pair `(z, A₀)` of a vertex `z` and a nonempty connected set `A₀` not containing `z`
or any neighbour of `z`. With respect to a frame, a *wheel system of height `t ≥ 1`* is a sequence
`x₀, …, x_t` of distinct vertices outside `A₀ ∪ {z}` such that (CRST, p. 191):

1. `A₀` contains a neighbour of `x₀` and a neighbour of `x₁`, and no vertex of `A₀` is `{x₀,
   x₁}`-complete;
2. for `2 ≤ i ≤ t` there is a connected set including `A₀`, containing a neighbour of `xᵢ`, no
   neighbour of `z` and no `{x₀, …, x_{i−1}}`-complete vertex;
3. for `1 ≤ i ≤ t`, `xᵢ` is not `{x₀, …, x_{i−1}}`-complete;
4. `z` is adjacent to all of `x₀, …, x_t`.

For `1 ≤ i ≤ t` let `Xᵢ = {x₀, …, xᵢ}` and let `Aᵢ` be the largest connected set that includes `A₀`
and contains no neighbour of `z` and no `Xᵢ`-complete vertex; so `Aᵢ₋₁ ⊆ Aᵢ`, and condition 2 says
that `xᵢ` has a neighbour in `Aᵢ₋₁`. A nonempty anticonnected set `Y` disjoint from `A₀ ∪ {z}` is a
*hub* for the wheel system when `z, x₀, …, x_{t−1}` are `Y`-complete and `x_t` is not (CRST, pp.
191–192).

Let `x₀, …, x_t` be a wheel system and `Y` a nonempty anticonnected set disjoint from
`{z, x₀, …, x_t}` such that `x₀, …, x_{t−1}` are `Y`-complete and `x_t` is not. The system is a
*`Y`-diamond* when `t ≥ 3`, `x_t` is `X_{t−2}`-complete and `x_t` has a neighbour in `A_{t−2}`; a
*`Y`-square* when `t ≥ 3`, `x_t` is adjacent to `x_{t−1}`, `x_t` has no neighbour in `A_{t−2}`, and
some vertex of `A_{t−1}` adjacent to `x_t` has a neighbour in `A_{t−2}`. A `Y`-diamond is *polished*
when `t ≥ 4`, `x_{t−1}` is not `X_{t−3}`-complete, `x_t` has no neighbour in `A_{t−3}`, `x_{t−1}`
has a neighbour in `A_{t−3}`, and some vertex of `A_{t−2}` adjacent to both `x_t` and `x_{t−1}` has
a neighbour in `A_{t−3}` (CRST, p. 200).

Prove:

- **CRST 19.1**, restated as **CRST 21.3** (pp. 192, 214). Let `G ∈ F₈`, `(z, A₀)` a frame, and
  `x₀, …, x_{t+1}` a wheel system with hub `Y` and `t ≥ 1`. Assume that at most one member of `Y`
  has no neighbour in `A₁`, and that for every `r` with `1 ≤ r ≤ t` such that
  `x₀, x₁, …, x_r, x_{t+1}` is a wheel system, every member of `Y` has a neighbour in
  `A_r ∪ {x_{t+1}}`. Then there is a wheel with hub `Y`.
- **CRST 19.2** (p. 193). Let `G ∈ F₇`, `(z, A₀)` a frame and `x₀, x₁, x₂` a wheel system. Let `Y`
  be an anticonnected set not containing `z, x₀, x₁, x₂` such that `x₀`, `x₁` are `Y`-complete and
  `x₂` is not, and every vertex of `Y` nonadjacent to `x₂` has a neighbour in `A₁` and is adjacent
  to `z`. Then `z` is `Y`-complete and there is a wheel `(C, Y)` with `x₀, x₁, z ∈ V(C) ⊆ {x₀, x₁,
  z} ∪ A₁`.
- **CRST 20.1** (p. 200). Let `G ∈ F₇` and `(z, A₀)` a frame. If `Y` is a nonempty anticonnected set
  disjoint from `A₀ ∪ {z}` and there is a `Y`-diamond or a `Y`-square, then `z` is `Y`-complete and
  `G` has a wheel with hub `Y`.

Route for CRST 20.1 (CRST, pp. 200–206): induction on the height, through four lemmas, CRST 20.2 to
20.5 (pp. 201–206): the cases of height three and four, and the reductions of a `Y`-diamond, a
`Y`-square and a polished `Y`-diamond to smaller ones. They are steps of this route, not targets.

Route for CRST 19.1 (CRST, pp. 192 and 214): choose `r` least such that `x_{t+1}` has a neighbour in
`A_r` and a nonneighbour in `X_r`. If `r = 1` apply 19.2; if `r > 1` and `x_{t+1}` has a neighbour
in `A_{r−1}` and is `X_{r−1}`-complete, the system `x₀, …, x_r, x_{t+1}` is a `Y`-diamond and 20.1
applies; if `r > 1` and `x_{t+1}` has no neighbour in `A_{r−1}`, apply CRST 21.2 (p. 209), the case
of 19.1 in which `x_{t+1}` has no neighbour in `A_{t−1}`, for `G ∈ F₇` and a set `Y` that is the
second member of no pseudowheel. CRST prove 21.2 from CRST 21.1 (p. 208), three sufficient
conditions on a path for a wheel with hub `Y`. 21.1 and 21.2 are steps of this route, not targets.

Note on the printed proof of 19.2 (pp. 193–200). Its claim (1) appeals to the minimality of `Y` for
a wheel whose rim lies in `{x₀, x₁, z} ∪ A₁`, not in the smaller set `A` chosen before it, and the
choice of `A` does not provide a neighbour of the vertex `y` in `A`, which claim (3) needs. Claim
(1) is proved for `A₁`, and `A` is then chosen minimal with the further condition that `y` has a
neighbour in it. After this the equality `y₀ = y` of claim (9) is no longer automatic, and the case
in which `x₂` is adjacent to `y` is treated separately.

**Checks.**
- The definition of a wheel system is symmetric in `x₀` and `x₁`.
- From a wheel `(C, Y)` with three consecutive `Y`-complete vertices `x₀, z, x₁`, the pair `(z, V(C)
  ∖ {x₀, z, x₁})` is a frame and `x₀, x₁` is a wheel system of height one with respect to it: the
  rest of the rim is a path on at least three vertices, `x₀` is adjacent to one end of it and to no
  other vertex of it, `x₁` is adjacent to the other end and to no other vertex of it, and so no
  vertex of it is adjacent to both, the hole having length at least six (CRST, p. 192).
- In CRST 19.2 the hypothesis that `x₂` is not `Y`-complete forces `Y` to be nonempty, every vertex
  being complete to the empty set.

*Needs:* §9.1, §9.2, §9.3, §8.2, §4.1, §4.2.

### 9.5 Optimal wheels and steps 9 to 11

A wheel `(C, Y)` is *optimal* when no wheel `(C′, Y′)` has `Y ⊊ Y′`. A *kite* for a wheel `(C, Y)`
is a vertex outside `Y ∪ V(C)`, not `Y`-complete, with at least four neighbours in `C`, three of
which are consecutive and `Y`-complete. For `z ∈ V(C)` with neighbours `x₀`, `x₁` in `C`, a *tail*
for `z` is a path `T` of `G ∖ {x₀, x₁}` from `z` to `V(C) ∖ {z, x₀, x₁}` such that `x₀, z, x₁` are
`Y`-complete, some edge of `C ∖ {x₀, z, x₁}` is `Y`-complete, the neighbour of `z` in `T` is
adjacent to `x₀` and `x₁`, and no internal vertex of `T` is in `Y` or is `Y`-complete (CRST, pp.
215–216).

Define `F₉`: the `G ∈ F₈` such that neither `G` nor `Gᶜ` has a wheel; and `F₁₀`: the `G ∈ F₉` such
that for every hole `C` of length at least six no vertex has three consecutive neighbours in `C`,
and the same holds in `Gᶜ` (CRST, pp. 58–59). Prove:

- `F₉` and `F₁₀` are closed under induced subgraphs, isomorphism and complementation.
- **CRST 22.3** (p. 215) and **CRST 22.5** (p. 218). In a graph of `F₈` without balanced skew
  partition, an optimal wheel has no kite (22.3), and no vertex of its rim has a tail (22.5).
- **CRST 23.2** (p. 219), step 9. A graph of `F₈` that admits no balanced skew partition has no
  wheel. Hence every recalcitrant graph belongs to `F₉`.
- **CRST 23.4** (p. 222), step 10. If `G ∈ F₉` admits no balanced skew partition and `C` is a hole
  of length at least six, then no vertex outside `C` has three consecutive neighbours in `C`. Hence
  every recalcitrant graph belongs to `F₁₀`.
- **CRST 23.5** (p. 222), step 11. A graph of `F₁₀` does not have both a hole of length at least six
  and an antihole of length at least six.

In CRST 23.2 and 23.4 the appeal to a general skew partition is through CRST 15.1: a graph of `F₆`
without balanced skew partition has no skew partition.

Route (CRST, pp. 214–222). On the way to 22.3, 22.5, 23.2 and 23.4, CRST prove five lemmas that are
steps of these routes and not targets: 22.1 and 22.2 (pp. 214–215), the extension of a wheel system
to one with hub `Y` in a graph of `F₈` without balanced skew partition, and its combination with
19.1; 22.4 (p. 216), by which the neighbour `y` of `z` in a tail for `z`, for an optimal wheel
without kite, has a neighbour in `A_t ∪ {x_{t+1}}` for every wheel system `x₀, …, x_{t+1}` with hub
`Y ∪ {y}` over the frame `(z, V(C) ∖ {z, x₀, x₁})`, used for 22.5; 23.1 (p. 219), a path through
three consecutive `Y`-complete vertices of an optimal wheel, used for 23.2; and 23.3 (p. 221), which
excludes, in a graph of `F₉` without balanced skew partition, a vertex complete to a wheel system
and to its `z` with a neighbour in `A_s`, used for 23.4.

**Checks.**
- A vertex of a hole `C` of length at least six has exactly two neighbours in `C`, and they are not
  consecutive; so the condition of `F₁₀` is about vertices outside `C`, as in CRST 23.4.
- `cycleGraph 6` with a vertex adjacent to `0, 1, 2` is a graph in which a vertex has three
  consecutive neighbours in a hole of length six; it is not a wheel (§9.1).
- The neighbour of `z` in a tail is an internal vertex of the tail, since `z` has no neighbour in
  `C` other than `x₀`, `x₁`; so it is not in `Y` and not `Y`-complete.
- The theorem of Conforti, Cornuéjols and Zambelli quoted as CRST 23.6 (p. 223) is an alternative to
  Layer 10 and is not a target.

*Needs:* §9.1 to §9.4, §8.2, §4.1, §4.2, §4.4.

### Examples

The odd wheel on seven vertices of §9.1 with its balanced skew partition; the frame and wheel system
of a wheel with three consecutive complete vertices; a hole of length six with a vertex adjacent to
three consecutive vertices.

### Dependencies

Layers 1 to 8.

## Layer 10: the decomposition theorem and the strong perfect graph theorem

### 10.1 Graphs without long antiholes and step 12

Define `F₁₁`: the `G ∈ F₁₀` in which every antihole has length four (CRST, pp. 58–59); it is closed
under induced subgraphs and isomorphism. Prove:

- **CRST 24.2** (p. 224). Let `G ∈ F₁₁`, `P` a path of odd length and `X` an anticonnected set
  disjoint from `V(P)` such that both ends of `P` are `X`-complete. Then some edge of `P` is
  `X`-complete.
- **CRST 24.3** (p. 224). Let `G ∈ F₁₁`, `X` a nonempty anticonnected set, and `p₁ ⋯ pₙ` a path of
  `G ∖ X` with `n ≥ 4` such that `p₁`, `pₙ` are `X`-complete and `p₂, …, pₙ₋₁` are not. Then no
  vertex outside `X ∪ {p₁, …, pₙ}` is `X`-complete and adjacent to `p₁` and `p₂`.
- **CRST 24.4** (p. 224). Let `G ∈ F₁₁`, let `X₁, X₂, X₃` be disjoint nonempty anticonnected sets,
  complete to each other, and `F` a connected set disjoint from them containing an `Xᵢ`-complete
  vertex for each `i`. Then some vertex of `F` is complete to two of `X₁, X₂, X₃`.
- **CRST 24.5** (p. 226). Let `G ∈ F₁₁` admit no balanced skew partition, let `X`, `Y` be disjoint
  anticonnected sets, complete to each other, and `p₁ ⋯ pₙ` a path of `G ∖ (X ∪ Y)` with `n ≥ 2`
  such that `p₁` is its only `X`-complete vertex and `pₙ` its only `Y`-complete vertex. Then no
  vertex outside `X ∪ Y ∪ {p₁, …, pₙ}` is complete to `X ∪ Y` and nonadjacent to `p₁` and `pₙ`.
- **CRST 24.6** (p. 226). Let `G ∈ F₁₁` admit no balanced skew partition, and let `C` be a hole. If
  a vertex outside `C` has two adjacent neighbours in `C`, then `C` has length four and the vertex
  has a third neighbour in `C`. In particular `G` has no antipath of length four.
- **CRST 24.7** (p. 226). Let `G ∈ F₁₁` admit no balanced skew partition, let `X₁, X₂, X₃` be
  pairwise disjoint nonempty anticonnected sets, complete to each other, and `F` a connected set
  disjoint from them such that for at least two values of `i` every member of `Xᵢ` has a neighbour
  in `F`. Then some vertex of `F` is complete to two of `X₁, X₂, X₃`.
- **CRST 24.1** (p. 224), step 12. If `G ∈ F₁₁`, then `G` is complete, or `G` is bipartite, or `G`
  admits a balanced skew partition.

Route for CRST 24.1 (CRST, p. 227). If `G` is not bipartite, it has a triangle, since it is Berge
and an odd cycle of least length is induced. Choose disjoint nonempty anticonnected sets `X₁, …,
X_k`, pairwise complete, with `k ≥ 3` and with the largest union. If the union is not `V`, the rest
`F` is connected and every vertex of `X₁ ∪ X₂` has a neighbour in it (CRST 15.2); by 24.7 some `v ∈
F` is complete to two of `X₁, X₂, X₃`, and replacing the sets to which `v` is not complete by their
union with `v` gives a larger family. So the union is `V`, the complement of `G` has at least three
components, and `G` is complete by CRST 15.2.

Notes on the printed proofs. In 24.4 (pp. 224–226) the reduction "from the minimality of `F` there
are, up to symmetry, three cases" is stated without argument and is a lemma to be proved, about a
minimal connected set `F` containing an `Xᵢ`-complete vertex for each `i`, no vertex of which is
complete to two of the sets. After a permutation of the indices, either `F` has exactly one
`Xᵢ`-complete vertex `vᵢ` for each `i` and is the union of three paths from the `vᵢ` to a common end
`u ≠ v₁, v₂, v₃`, of length at least one, which pairwise meet only in `u` and have no edges between
them except at `u`; or `F` has exactly one `Xᵢ`-complete vertex `vᵢ` for each `i` and is the union
of three pairwise disjoint paths from `vᵢ` to `uᵢ`, possibly of length zero, with `uᵢuⱼ` the only
edge between the `i`-th and the `j`-th; or `F` is the vertex set of a path between its only
`X₁`-complete vertex and its only `X₂`-complete vertex. In the second case the antipath `Q₁` has
length two, not one as printed, and in the third case claim (1) gives that `n` is even, not odd. In
24.3 (p. 224) the hole through `x` has length at least five by the choice of `i`, hence at least six
because `G` is Berge. In 24.7 (pp. 226–227) three steps are to be read as follows: the antipath `x₁
p₂ Q p₁ x₂` has length at least four, hence contains an antipath of length four, which the last
sentence of 24.6 excludes; 24.5 is not what applies; in the last sentence the hole is `x₂ f P f′ x₁
x₂` with the outside vertex `x₁′`, it may have length four, and the contradiction with 24.6 is then
that `x₁′` has no third neighbour in it; and the hole `x₂ x₁ f′ P f x₁′ x₂` is only known to have
length at least five, which suffices when 24.6 is applied with a vertex of `X₃`.

**Checks.**
- CRST 24.2 is CRST 13.6 without its second outcome: an odd antipath between the internal vertices
  `p₂`, `p₃` of a path `p₁ p₂ p₃ p₄` closes through `p₁` and `p₄` to an antihole of length greater
  than four, which `F₁₁` excludes.
- The two graphs named in CRST 24.1 are consistent with `F₁₁`: a complete graph has no hole and no
  antihole, and in a bipartite graph an antihole of length greater than four would contain a
  triangle or be a 5-cycle.
- In the route the first step uses that a Berge graph without triangles is bipartite: a shortest odd
  cycle is induced.

*Needs:* §9.5, §8.2, §7.5, §4.1, §4.2.

### 10.2 The decomposition theorem

Prove:

- **CRST 13.5** (p. 154). If `G` is recalcitrant, then `G` or `Gᶜ` is bipartite.
- `IsBerge.isBasic_or_decomposition`, **CRST 1.3** (p. 54; see also Trotignon, Theorem 6.1, p. 17,
  whose 2-joins may also have a path side of even length): for every finite Berge graph `G`, either
  `G` is basic, or one of `G`, `Gᶜ` admits a proper 2-join, or `G` admits a proper homogeneous pair,
  or `G` admits a balanced skew partition.

Route. Let `G` be recalcitrant. By §7.5, `G ∈ F₅`. Recalcitrance and each of `F₅, …, F₁₀` are
invariant under complementation (§7.5, §8.1, §9.1, §9.3, §9.5), so the theorems of steps 6 to 10,
each applied to `G` and to `Gᶜ`, give `G ∈ F₆` (CRST 14.3), `G ∈ F₇` (16.3), `G ∈ F₈` (18.7), `G ∈
F₉` (23.2) and `G ∈ F₁₀` (23.4). By 23.5 one of `G`, `Gᶜ` has no antihole of length at least six,
and, being Berge, has only antiholes of length four: it is in `F₁₁`. By 24.1 that graph is complete
or bipartite, and the complement of a complete graph is bipartite. For CRST 1.3: a finite Berge
graph that is not basic and admits none of the decompositions is recalcitrant, since the line graph
of a bipartite graph and a double split graph are basic; by 13.5 it or its complement is bipartite,
so it is basic after all.

**Checks.**
- `cycleGraph 6`, the line graph of `K_{3,3}` and the even prism on nine vertices are basic and
  admit none of the decompositions (§2.7). `cycleGraph 8` has proper 2-joins (§3.1), the path on
  four vertices has a balanced skew partition (§3.3), and the eight-vertex graph of §3.2 has a
  proper homogeneous pair.
- The theorem holds on every Berge graph with at most four vertices through the basic classes
  (§2.7), and for the path on four vertices also through a balanced skew partition (§3.3).
- The line graph of `K_{3,3}` minus an edge has a skew partition, no balanced skew partition, no
  proper 2-join in itself or in its complement and no proper homogeneous pair. With balanced skew
  partitions it is not decomposable, and it is basic, in three ways (CRST, pp. 54 and 72).
- The decomposition theorem without homogeneous pairs (Chudnovsky; CRST 1.4, p. 54) is not a target.

*Needs:* §10.1, §9.1, §9.3, §9.5, §8.1, §7.5, §2.7.

### 10.3 The strong perfect graph theorem

Prove:

- `not_isMinimumImperfect`: no graph is minimum imperfect (CRST, proof of 1.2, p. 56). The
  statement has no finiteness hypothesis of its own: finiteness of the vertex type is part of the
  definition of a minimum imperfect graph (§1.4).
- `isPerfect_iff_isBerge`, **CRST 1.2** (p. 52; Trotignon, Theorem 1.1, p. 3): a graph is perfect if
  and only if it is Berge. No finiteness is assumed.
- `forall_chromaticNumber_induce_eq_cliqueNum_iff`: for a finite graph `G`, `χ(G[s]) = ω(G[s])` for
  every set `s` of vertices if and only if for no odd `n ≥ 5` is `cycleGraph n` an induced subgraph
  of `G` or of `Gᶜ`.
- `IsMinimalImperfect.exists_iso_cycleGraph`: a finite minimal imperfect graph is isomorphic to
  `cycleGraph n` or to its complement for some odd `n ≥ 5`.
- Chvátal's skew partition conjecture: no finite minimal imperfect graph admits a skew partition
  (Chvátal, 1985; CRST, p. 54).

Route. Let `G` be minimum imperfect. It is Berge, so by §10.2 it is basic or admits a decomposition.
It is not basic (§2.7). It is minimal imperfect (§1.4), so it has no proper 2-join (§3.1) and no
proper homogeneous pair (§3.2); its complement is minimum imperfect (§1.4) and has no proper 2-join
either. It has no balanced skew partition (§3.3). So there is no minimum imperfect graph, and by
§1.4 every Berge graph is perfect; the converse is §1.3. The third statement is the second on a
finite vertex type, where every set of vertices is finite. For the fourth, a minimal imperfect graph
is not Berge, so `cycleGraph n` is an induced subgraph of it or of its complement for some odd `n ≥
5`; that subgraph is not perfect, so it is the whole graph. The fifth follows from the fourth, since
a cycle on at least five vertices and its complement have no skew partition (§3.3).

**Checks.**
- The numbers of perfect graphs and of Berge graphs on the labelled vertex sets with `1, …, 6`
  elements agree: `1, 2, 8, 64, 1012, 30824` (§1.2). On samples of `3000` random graphs with seven
  vertices and `800` with eight, a graph is perfect exactly when it is Berge.
- `cycleGraph n` is perfect exactly when `n` is even or `n ≤ 3`.
- The hypotheses of the final theorem are those shown: a graph `G` on an arbitrary type, with no
  finiteness and no decidability assumption, and no target of Layers 1 to 9 survives as an
  assumption.
- On an infinite type the statement with all sets `s` in place of finite sets is false for
  cardinality reasons that have nothing to do with holes: the complete graph on `ℕ` has chromatic
  number `⊤` in `ℕ∞`, and its clique number in `ℕ` is the supremum of an unbounded set, which
  Mathlib evaluates to `0`. The third statement is therefore for finite types.
- The two graphs `cycleGraph 5` and the complement of `cycleGraph 7` are minimal imperfect, and
  neither has a skew partition, a star cutset, a proper 2-join or a proper homogeneous pair (§2.3,
  §3.1 to §3.3).

*Needs:* §10.2, §1.2 to §1.4, §2.7, §3.1 to §3.3.

### Examples

The decomposition theorem on the graphs of the Checks of §10.2; the strong perfect graph theorem on
the graphs with at most six vertices; the minimal imperfect graphs `cycleGraph 5`, `cycleGraph 7`
and their complements.

### Dependencies

Layers 1 to 9.

## Existing formalizations outside Tau Ceti

This section is secondary and prescribes nothing: the statements, definitions and routes are those
above. Two Lean 4 developments prove the strong perfect graph theorem and the decomposition theorem
along CRST. Neither is a supplier, neither is built on this repository's pins, and code adapted from
either keeps its Apache-2.0 attribution and is coordinated with its authors.

- [`mahdi-jfri/StrongPerfectGraphTheorem`](https://github.com/mahdi-jfri/StrongPerfectGraphTheorem/tree/f81220fa3d8ebf987d44ab452f3abadb13c0ac2d)
  (A. Soltani Moakhar, I. Gholami, M. Springer, M. JafariRaviz, M. Hajiaghayi; Apache-2.0; Lean
  `v4.35.0-rc3`) follows the published paper, one module for each numbered statement, and also
  proves the results of Lovász, Chvátal, Cornuéjols and Cunningham, Chvátal and Sbihi, Roussel and
  Rubio and Dirac's theorem on `K₄`. Its headline is stated for finite graphs with Mathlib's
  `cycleGraph` and `IsIndContained`, as `IsBerge` is here, and with perfection over all sets of
  vertices. Internally it uses its own vocabulary: paths and holes are lists of vertices, and a
  separate module translates to Mathlib's notions. Its file `docs/NOTES_ON_THE_PAPER.md` lists the
  places where the printed text needed repair; the three corrected statements and the two readings
  of definitions in the Conventions above, the enlargement lemma of §5.2, the use of Dirac's theorem in CRST 5.3,
  the hypothesis of an edge in §6.2 and the points in the notes on printed proofs in §5.2, §5.4,
  §9.1, §9.4 and §10.1 are recorded there. It exhibits a Berge graph on eleven vertices in which the
  printed fourth outcome of CRST 9.3 fails.
- [`wpegden/spgt`](https://github.com/wpegden/spgt/tree/9a5aa0f22cb7464e2cd01c1b3750c3f1541133f8)
  (the Trellis system, operated by W. Pegden; Apache-2.0; Lean `v4.30.0-rc1`) follows the first
  arXiv version of the paper, in which the proper 2-join asks for length at least three without the
  parity condition, the second decomposition is the M-join, and double split graphs are called
  bicographs. Its natural language statements and proofs accompany each declaration. For the results
  the paper cites it follows Cornuéjols's survey for 2-joins, Chvátal and Sbihi for homogeneous
  pairs, and Trotignon's survey for the Roussel–Rubio lemma, the star cutset lemma and the basic
  classes, the routes given in Layers 2 to 4 here.

| Layer | `mahdi-jfri/StrongPerfectGraphTheorem` | `wpegden/spgt` |
| --- | --- | --- |
| 1 | `Types/Core`, `Statements/S01/Thm_E5_*`, `MathlibForm` | `Tablet/Berge`, `Tablet/PerfectBerge`, `Tablet/MinimumImperfectBerge*` |
| 2 | `Statements/S01/Thm_E4_*`, `Thm_E6_*`, `Thm_E7_*` | `Tablet/BasicPerfect`, `Tablet/MinimallyImperfectNo*`, `Tablet/PerfectWeightedStableCover` |
| 3 | `Types/Decompositions`, `Statements/S01/Thm_E2_*`, `Thm_E3_*`, `Thm_1_5` | `Tablet/TwoJoin*`, `Tablet/HomogeneousPair*`, `Tablet/MJoin*`, `Tablet/kernel`, `Tablet/SkewPartition*` |
| 4 | `Statements/S02` to `S04`, `Types/RousselRubio`, `Types/SkewTools` | `Tablet/RR`, the nodes for CRST §§2–4 |
| 5 to 9 | `Statements/S05` to `S23`, with `Types/Appearances`, `StripSystems`, `Knots`, `Prisms`, `Staircases`, `DoubleDiamond`, `Wheels`, `Pseudowheels`, `WheelSystems` | the nodes for CRST §§5–23 |
| 10 | `Statements/S24`, `Statements/S01/Thm_1_3`, `MainTheorem`, `Solution` | `Tablet/decomp`, `Tablet/SPGC` |

The targets here differ from both in these respects: perfection is that of PerfectAndChordalGraphs,
on finite sets, so that the final theorem needs no finiteness; paths, holes and connectivity are
Mathlib's walks, subgraphs and `Preconnected`, with no parallel list vocabulary; the results on
minimal imperfect graphs, 2-joins, homogeneous pairs, clique blow-ups and weighted covers are stated
in the generality of their sources and not only for the application; and König's theorem and vertex
connectivity come from the suppliers.

## Scope and ownership

This roadmap owns the targets stated above: induced paths and holes of simple graphs; Berge graphs;
minimal and minimum imperfect graphs; the criterion by stable sets meeting all maximum cliques,
clique blow-ups and the weighted cover theorem; star cutsets, antitwins and the other properties of
minimal imperfect graphs of §2.3; the perfection of bipartite graphs, of line graphs of bipartite
graphs and of double split graphs; 2-joins and their blocks, homogeneous pairs, skew partitions and
balanced pairs, with the theorems that minimal or minimum imperfect graphs admit none; the
Roussel–Rubio lemma and the other statements of Layer 4; subdivisions, appearances, strip systems,
knots, striations, prisms, staircases, cubes, wheels, pseudowheels and wheel systems with the
structural theorems stated about them in Layers 5 to 10; the classes `F₁` to `F₁₁`; the
decomposition theorem; and the strong perfect graph theorem with its two corollaries on minimal
imperfect graphs.

Already in the libraries and therefore not targets:

- Mathlib's induced containment `SimpleGraph.IsIndContained` with
  `SimpleGraph.compl_isIndContained_compl`, cycle graphs with
  `SimpleGraph.chromaticNumber_cycleGraph_of_odd`, line graphs, walks, paths and cycles, the
  subgraph of a walk and induced subgraphs, cliques and the clique number, colourings and the
  chromatic number, bipartite graphs, and `SimpleGraph.IsCompleteBetween`. Mathlib has no induced
  paths as such, no holes, no Berge graphs and no perfect graphs.
- Tau Ceti's vertex connectivity for simple graphs, its Menger theorems and the fan lemma
  (`TauCeti/Combinatorics/SimpleGraph/Connectivity/`). Tau Ceti has no perfect graphs; the targets
  of PerfectAndChordalGraphs are consumed through that roadmap.

Left to other roadmaps:

- PerfectAndChordalGraphs owns the definition `IsPerfect`, its invariance under induced subgraphs
  and isomorphism, the replication lemma and the perfect graph theorem, as well as chordal,
  comparability and interval graphs. It states the strong perfect graph theorem only as a pointer;
  the theorem and everything specific to its proof are here. The boundary is: a statement about
  perfect graphs that does not mention Berge graphs, minimal imperfect graphs or one of the
  decompositions belongs there, except the criterion of §2.1, the clique blow-ups of §2.2 and the
  perfection of bipartite graphs, of line graphs of bipartite graphs and of double split graphs,
  which are stated here because the proof needs them and that roadmap does not list them.
- GraphConnectivityAndFlows owns König's edge-colouring theorem (its §6.9), Menger's theorem and the
  fan lemma in all forms, and connectivity in general. The subdivisions of §5.1 are defined here;
  topological minors as a theory, Kuratowski's theorem and the structure of `3`-connected graphs
  beyond CRST 5.3, 5.5 and 7.1 are not targets.
- GraphColouring owns bounds on the chromatic number and the chromatic index and lists perfect
  graphs outside its scope.
- LovaszThetaFunction and CocliquesColouringsAndTheta own the theta function; the computation of the
  chromatic number of a perfect graph through it is not a target here.

Outside the scope: the recognition of Berge graphs (Chudnovsky, Cornuéjols, Liu, Seymour and
Vušković) and every other procedure, with all running times; the shortening of CRST §§17–24 by even
pairs (Chudnovsky and Seymour), with even pairs, even contractions and the theorem of Meyniel that a
minimal imperfect graph has no even pair; trigraphs and the decomposition theorem without
homogeneous pairs (Chudnovsky; CRST 1.4); the refinements that restrict the 2-joins or the skew
partitions further (Trotignon); the theorem of Conforti, Cornuéjols and Zambelli quoted as CRST
23.6; the structure of minimal imperfect graphs by linear algebra beyond what
PerfectAndChordalGraphs §4.3 states (partitionable graphs, the theorems of Padberg); perfect graphs
in polyhedral combinatorics; classes of graphs defined by further forbidden induced subgraphs
(claw-free, bull-free, square-free Berge graphs, Meyniel graphs) and their decomposition theorems;
odd-hole-free and even-hole-free graphs; colouring of Berge graphs through the decomposition
theorem; infinite graphs beyond the statement of the strong perfect graph theorem in §10.3.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Combinatorics/SimpleGraph/Copy.lean`: `SimpleGraph.IsIndContained G H`, notation `G ⊴ H`
  (`Nonempty (G ↪g H)`); `SimpleGraph.IsIndContained.trans`;
  `SimpleGraph.compl_isIndContained_compl` (`Gᶜ ⊴ Hᶜ ↔ G ⊴ H`).
- `Mathlib/Combinatorics/SimpleGraph/Maps.lean`: `SimpleGraph.induce`,
  `SimpleGraph.Embedding.induce`.
- `Mathlib/Combinatorics/SimpleGraph/Basic.lean`: `SimpleGraph.IsCompleteBetween` (every vertex of
  the first set is adjacent to every vertex of the second), `SimpleGraph.fromRel`,
  `SimpleGraph.completeBipartiteGraph`, `SimpleGraph.neighborSet`.
- `Mathlib/Combinatorics/SimpleGraph/CycleGraph.lean`: `SimpleGraph.cycleGraph n` on `Fin n`.
- `Mathlib/Combinatorics/SimpleGraph/Coloring/Constructions.lean`:
  `SimpleGraph.chromaticNumber_cycleGraph_of_odd` (the chromatic number of `cycleGraph n` is `3` for
  odd `n ≥ 2`).
- `Mathlib/Combinatorics/SimpleGraph/Walk/Basic.lean` and `Walk/Traversal.lean`: `SimpleGraph.Walk`,
  `SimpleGraph.Walk.support`, `SimpleGraph.Walk.edges`, `SimpleGraph.Walk.length`,
  `SimpleGraph.Walk.getVert`.
- `Mathlib/Combinatorics/SimpleGraph/Paths.lean`: `SimpleGraph.Walk.IsPath` (no repeated vertex),
  `SimpleGraph.Walk.IsCycle`.
- `Mathlib/Combinatorics/SimpleGraph/Connectivity/Subgraph.lean`: `SimpleGraph.Walk.toSubgraph`.
- `Mathlib/Combinatorics/SimpleGraph/Subgraph.lean`: `SimpleGraph.Subgraph.IsInduced` (two vertices
  of the subgraph adjacent in the graph are adjacent in the subgraph).
- `Mathlib/Combinatorics/SimpleGraph/Connectivity/Connected.lean`: `SimpleGraph.Reachable`,
  `SimpleGraph.Preconnected` (any two vertices are joined by a walk; true on the empty type).
- `Mathlib/Combinatorics/SimpleGraph/Metric.lean`: `SimpleGraph.Reachable.exists_path_of_dist`.
- `Mathlib/Combinatorics/SimpleGraph/Clique.lean`: `SimpleGraph.IsClique`, `SimpleGraph.IsIndepSet`,
  `SimpleGraph.cliqueNum`, `SimpleGraph.exists_isNClique_cliqueNum`.
- `Mathlib/Combinatorics/SimpleGraph/Coloring/Vertex.lean`: `SimpleGraph.Coloring`,
  `SimpleGraph.Coloring.mk`, `SimpleGraph.Coloring.isIndepSet_colorClass`, `SimpleGraph.Colorable`,
  `SimpleGraph.chromaticNumber`, `SimpleGraph.Colorable.chromaticNumber_le`,
  `SimpleGraph.cliqueNum_le_chromaticNumber`.
- `Mathlib/Combinatorics/SimpleGraph/Bipartite.lean`: `SimpleGraph.IsBipartite` (an abbreviation of
  `G.Colorable 2`), `SimpleGraph.IsBipartite.subgraph`.
- `Mathlib/Combinatorics/SimpleGraph/LineGraph.lean`: `SimpleGraph.lineGraph` (on `G.edgeSet`, two
  distinct edges adjacent when they share a vertex), `SimpleGraph.lineGraph_adj_iff_exists`.
- `Mathlib/Combinatorics/SimpleGraph/Finite.lean`: `SimpleGraph.degree`.
- `Mathlib/Order/Disjoint.lean`: `IsCompl`.

### From Tau Ceti

- `TauCeti/Combinatorics/SimpleGraph/Connectivity/VertexConnectivity.lean`:
  `SimpleGraph.IsVertexConnected G k` for `k : ℕ∞` (at least `k + 1` vertices, and any two vertices
  remain joined after deleting fewer than `k` others).
- `TauCeti/Combinatorics/SimpleGraph/Connectivity/Preservation.lean`:
  `SimpleGraph.IsVertexConnected.induce_compl` (deleting finitely many vertices lowers the
  connectivity by at most their number). Used in §5.1.
- `TauCeti/Combinatorics/SimpleGraph/Connectivity/Fan.lean`:
  `SimpleGraph.IsVertexConnected.exists_fan` (in a `k`-connected finite graph, a vertex outside a
  set `U` of at least `k` vertices is joined to `k` distinct vertices of `U` by paths meeting `U`
  only in their ends and each other only in the vertex). Used in §5.1 for Dirac's theorem and for
  CRST 7.1.

### From TauCetiRoadmap.PerfectAndChordalGraphs

- §2.1: `IsPerfect G`, that is `χ(G[s]) = ω(G[s])` for every finite set `s`; an induced subgraph of
  a perfect graph is perfect, and a graph isomorphic to a perfect graph is perfect. Used throughout.
- §4.1: `replicate G x` on `Option V` and `IsPerfect.replicate`. Used in §2.2 and §3.1.
- §4.2: `TauCetiRoadmap.PerfectAndChordalGraphs.isPerfect_compl_iff`. Used in §1.3, §1.4, §2.4,
  §2.5 and through them in Layers 3 and 10.

### From TauCetiRoadmap.GraphConnectivityAndFlows

- §6.9, `exists_edgeColoring_iff`: for every `k : ℕ`, a finite bipartite multigraph has a proper
  edge-colouring by `Fin k` if and only if every vertex has degree at most `k`; and its simple-graph
  corollary: if `B` is a bipartite simple graph on a finite vertex type and every vertex of `B` lies
  on at most `k` edges, then `B.lineGraph` is `k`-colourable. Used in §2.5, which derives from the
  corollary the statement for a bipartite simple graph with finitely many edges on any vertex type.

## References

- [CRST] Maria Chudnovsky, Neil Robertson, Paul Seymour and Robin Thomas, *The strong perfect graph
  theorem*, Annals of Mathematics 164 (2006), 51–229. Statement numbers and pages are those of the
  journal; the authors' manuscript of 4 June 2004 on P. Seymour's page has the same text and
  numbering. The first arXiv version, `math/0212070`, is not the source here: it differs in the
  definition of the 2-join, uses M-joins and bicographs, and has other statements of 5.7, 8.5, 11.3,
  12.1, 13.6, 15.5 and 21.2. Its numbering differs in sections 1, 4, 6 and 19 to 22: 1.2, 1.3 and
  1.8 here are 1.1, 1.2 and 1.3 there, 1.4 has no counterpart there, and 1.5 here is 4.9 there; 4.6
  here is 4.7 there, with the interiors of its paths in `A₁` and of its antipaths in `W`; 6.1 here is
  6.2 there; 19.2 here is 19.1 there, 19.1 here appears there only in the contrapositive form 21.3,
  22.1 and 22.2 here are 21.4 and 21.5 there, and 22.3 and 22.5 here are 22.1 and 22.3 there; and
  the polished `Y`-diamond of §9.4 is called a `Y`-square-diamond there.
- [Trotignon] Nicolas Trotignon, *Perfect graphs: a survey*, arXiv:1301.5149v7, 2015: Lemma 2.1 (p.
  5) for §2.1, Lemma 4.1 (p. 11) for §2.3, Lemma 7.1 (pp. 20–23) for §4.1, Theorem 4.4 (p. 13) for
  §3.3, Theorem 6.1 (p. 17, with a broader notion of 2-join) for §10.2, Theorem 1.1 (p. 3) for
  §10.3, §3 (pp. 7–9) on the basic classes, §10 on trigraphs and §11 on even pairs for the Scope.
- [Cornuéjols] Gérard Cornuéjols, *The strong perfect graph conjecture*, Proceedings of the
  International Congress of Mathematicians, Beijing 2002, Vol. III, from p. 547 (also
  arXiv:math/0304464, with the same page numbers): §3, "2-Join", with the definition of the blocks
  (Definition 3.1), the theorem that a graph with a 2-join is perfect if and only if its blocks are
  (Theorem 3.2, p. 550), the four claims of its proof and its corollary (Corollary 3.3, p. 552), for
  §3.1.
- [Chvátal–Sbihi] Vašek Chvátal and Najiba Sbihi, *Bull-free Berge graphs are perfect*, Graphs and
  Combinatorics 3 (1987), 127–139: the section "The Results" for the definitions of homogeneous
  pairs, homogeneous sets, antitwins and star cutsets and the graph `H₀`, and the section "The
  Homogeneous Pair Lemma" for the proof of that lemma.
- Maria Chudnovsky and Paul Seymour, *Even pairs in Berge graphs*, Journal of Combinatorial Theory,
  Series B 99 (2009), 370–377, for the Scope.
- The papers of Berge (1961), König (1916), Lovász (1972), Chvátal (1985), Olariu (1988), Cornuéjols
  and Cunningham (1985), Roussel and Rubio (2001), Dirac (1952), Meyniel (1987), Chudnovsky (2006,
  on trigraphs), Chudnovsky, Cornuéjols, Liu, Seymour and Vušković (2005) and Conforti, Cornuéjols
  and Zambelli are named as the texts above and the customary attributions credit them; no locator
  into them is given. The routes for Olariu's lemma (§2.3), for double split graphs (§2.6), for
  Dirac's theorem, long tracks and the enlarging of `3`-connected graphs (§5.1) and for the
  enlargement lemma (§5.2) are written out here because the texts above do not contain them.
