# Roadmap: nowhere-zero flows and cycle double covers

**Summary.** This roadmap develops the theory of group-valued flows on finite multigraphs and of
covers of a multigraph by even subgraphs and cycles. A flow with values in an additive commutative
group `A` assigns to each edge of an oriented multigraph an element of `A` so that at every vertex
the values on the outgoing edges and on the incoming edges have the same sum; it is nowhere-zero
when no edge carries `0`. A set of edges is even when every vertex meets an even number of its
non-loop edges, and a cycle double cover is a finite family of cycles in which every edge lies in
exactly two members. Multigraphs are Mathlib's, with loops and parallel edges.

The headline theorems are these.

- *Tutte's theorems.* Whether a finite multigraph has a nowhere-zero `A`-flow depends only on the
  order of the finite group `A`, and the number of nowhere-zero `A`-flows is the value at `|A|` of
  a polynomial that depends only on the multigraph. A finite multigraph has a nowhere-zero
  `ℤ/k`-flow exactly when it has an integer flow with all values in `{±1, …, ±(k − 1)}`.
- *Seymour's 6-flow theorem.* Every finite multigraph without a bridge has a nowhere-zero
  `ℤ/6`-flow.
- *Jaeger's 8-flow theorem.* Every finite multigraph without a bridge has a nowhere-zero
  `(ℤ/2)³`-flow. Consequently its edges are covered exactly four times by seven even sets.
- *The cycle double cover theorem.* A finite multigraph has a cycle double cover exactly when it
  has no bridge.

The roadmap builds on Mathlib's multigraphs and on the GraphConnectivityAndFlows roadmap as
implemented in Tau Ceti: its multigraph walks and cycles, bridges and edge-connectivity,
orientations, Hoffman's circulation theorem (which yields Tutte's integer-flow theorem) and the
edge form of Menger's theorem (which drives the 6- and 8-flow theorems).

## How to read the build

Layer 1 defines flows of an oriented multigraph with values in an additive commutative group,
proves that their existence does not depend on the orientation, and identifies the `ℤ/2`-flows
with the even edge sets, which decompose into edge-disjoint cycles. Layer 2 treats nowhere-zero
flows: Tutte's theorems, the flow polynomial, and the small cases (2-, 3- and 4-flows, and
`(ℤ/2)^k`-flows as covers by even sets). Layer 3 proves Seymour's 6-flow theorem and Jaeger's
8-flow theorem by the DeVos–Nurse induction. Layer 4 defines even covers and cycle double covers,
relates them, derives covers from flows, and reduces the existence of a cycle double cover to
bridgeless cubic multigraphs. Layer 5 proves the cycle double cover theorem.

## Conventions

1. **Multigraphs.** A multigraph is a Mathlib `Graph α β`, with vertex set `V(G)` and edge set
   `E(G)`; loops and parallel edges are allowed. A finiteness hypothesis bears only on what a
   statement sums or counts over: `[Finite E(G)]` for flows and covers, and `[Finite V(G)]` as
   well where vertices are counted or Menger's theorem is used. Definitions assume neither.
2. **Bridgeless.** `G` is bridgeless when no edge is a bridge in the sense of Mathlib's
   `Graph.IsBridge`. Connectivity is not assumed: a bridgeless multigraph may be disconnected.
3. **Flows.** Flows are taken relative to a Tau Ceti `Graph.Orientation o`, which chooses a tail
   and a head for every edge. For an additive commutative group `A` and `f : E(G) → A`, the
   boundary of `f` at a vertex `x` is the sum of `f e` over the edges with tail `x` minus the sum
   over the edges with head `x`; a loop contributes nothing. `f` is a flow when its
   boundary vanishes at every vertex, and nowhere-zero when `f e ≠ 0` for every edge. The
   orientation-free statement "`G` has a nowhere-zero `A`-flow" means that some orientation
   carries one; Layer 1 shows that then every orientation does.
4. **Even sets and cycles.** An edge set `F ⊆ E(G)` is even when every vertex meets an even
   number of non-loop edges of `F`; loops never affect evenness. A cycle is the edge set of a
   closed walk that is a cycle in the sense of Tau Ceti's `Graph.Walk.IsCycle`. A loop is a cycle,
   and two parallel edges form a cycle.
5. **Covers.** A `k`-fold even cover is a finite indexed family of even sets in which every edge
   of `G` lies in exactly `k` members; repetitions are allowed. A cycle double cover is a
   2-fold cover by cycles. Families are indexed by `Fin n`.
6. **Groups.** `(ℤ/2)^k` is `Fin k → ZMod 2`. Statements about finite groups use `[Finite A]`
   and `Nat.card A`.

## Layer 1: flows on multigraphs

1. **Boundary and flows.** Define the boundary `Graph.Orientation.boundary o f : V(G) → A` and the
   predicate `Graph.Orientation.IsFlow o f`. Prove that the boundary is additive and commutes with
   additive homomorphisms `A →+ B`, so that the flows form an additive subgroup
   `Graph.Orientation.flows o A` of `E(G) → A`, and that the flows of a product of groups are
   the pairs of flows. Prove that the boundary is the transpose of the potential difference along
   the edges: `∑ x, g x * o.boundary f x = ∑ e, (g (o.tail e) - g (o.head e)) * f e` over a
   commutative ring (`Graph.Orientation.sum_mul_boundary`).
2. **Changing the orientation.** For two orientations `o` and `o'`, negating `f` on the edges
   that `o'` directs differently from `o` maps the flows of `o` to the flows of `o'`
   (`Graph.Orientation.isFlow_reorient_iff`). Hence the existence of a nowhere-zero `A`-flow does
   not depend on the orientation (`Graph.HasNowhereZeroFlow`), and in a group of exponent two the
   flows do not depend on the orientation at all.
3. **Cuts.** For every vertex set `X`, the values of a flow on the edges leaving `X` and on the
   edges entering `X` have the same sum. In particular a flow vanishes on every bridge, and a
   multigraph with a bridge has no nowhere-zero flow in any group.
4. **Unions and components.** A function on a disjoint union of multigraphs, or on the edges of
   the components of `G`, is a flow exactly when each restriction is. Flows of `G` restrict to
   flows of the multigraph obtained by deleting a set of edges on which they vanish.
5. **Cycles carry flows.** For every cycle `C` there is a flow with values `±1` on `C` and `0`
   elsewhere; in `ZMod 2` it is the indicator of `C`.
6. **Even sets.** A function `E(G) → ZMod 2` is a flow exactly when its support is an even set
   (`Graph.IsEvenEdgeSet`). The even sets are closed under symmetric difference.
7. **Veblen's theorem.** Every even set is the union of finitely many pairwise disjoint cycles,
   and conversely such a union is even. Source: Veblen (1912); Diestel, Chapter 1.
8. **Contraction.** Define the contraction `G / F` of a set of edges `F`: identify the vertices of
   each component of the subgraph spanned by `F` and delete `F`. Every flow of `G / F` extends to
   a flow of `G` that agrees with it off `F`, and when `F` is the edge set of a connected subgraph
   the extension is unique up to the flows of that subgraph. Source: Diestel, Chapter 6.

Checks: on a single cycle of length three, the `ℤ`-flows are the multiples of the cycle flow of
item 5; on two vertices joined by one edge, the only flow is `0`; a vertex with one loop has the
loop as an even set and as a cycle.

## Layer 2: nowhere-zero flows

1. **Tutte's polynomial count.** Define the flow polynomial `Graph.flowPolynomial G : ℤ[X]` by
   `∑_{S ⊆ E(G)} (-1)^{|E(G) \ S|} X^{n(S)}`, where `n(S) = |S| − |V(G)| + c(S)` and `c(S)` is the
   number of components of the spanning subgraph with edge set `S`. Prove that for every finite
   additive commutative group `A` the number of nowhere-zero `A`-flows equals the value of the
   flow polynomial at `|A|`. The proof counts the flows supported in each `S`: they form a group
   isomorphic to `A^{n(S)}`, through the fundamental cycles of a spanning forest of `S`, and the
   count follows by inclusion–exclusion. Source: Tutte (1954); Diestel, Chapter 6.
2. **Only the order matters.** Consequently two finite additive commutative groups of the same
   order give the same answer to the existence of nowhere-zero flows.
3. **Integer flows.** `G` has a nowhere-zero `ZMod k`-flow exactly when it has an integer flow with
   `0 < |f e| < k` on every edge. The proof applies Hoffman's circulation theorem
   (`TauCeti.exists_isCirculation_iff`) to the bounds `1 ≤ f e ≤ k − 1` on a suitable
   orientation. Source: Tutte (1949, 1954); Diestel, Chapter 6.
4. **Small flows.** `G` has a nowhere-zero `ZMod 2`-flow exactly when `E(G)` is even. It has a
   nowhere-zero `(ℤ/2)^k`-flow exactly when `E(G)` is the union of `k` even sets; for `k = 2`
   this is a nowhere-zero 4-flow. A loopless multigraph in which every vertex meets exactly three
   edges has a nowhere-zero 3-flow exactly when it is bipartite, and a nowhere-zero 4-flow exactly
   when it has a proper edge colouring with three colours: a map `E(G) → Fin 3` that separates
   distinct edges with a common end. Source: Diestel, Chapter 6.

Checks: the flow polynomial of a cycle of length `m` is `X − 1`, and of two vertices joined by
three parallel edges is `(X − 1)(X − 2)`; the complete graph on four vertices has a nowhere-zero
4-flow but no nowhere-zero 3-flow.

## Layer 3: the 6-flow and 8-flow theorems

1. **Seymour's 6-flow theorem.** Every finite bridgeless multigraph has a nowhere-zero
   `ZMod 6`-flow, equivalently a nowhere-zero `ZMod 2 × ZMod 3`-flow. Source: Seymour (1981);
   proof route: DeVos and Nurse (2023), an induction on the number of edges whose inductive
   statement also prescribes a zero first coordinate on the edges at one chosen vertex. Its two
   cases split along a bridge of the graph with that vertex deleted, or contract a connected
   subgraph built from two edge-disjoint paths (the edge form of Menger's theorem,
   `Graph.exists_paths_edgeSeparator_card_eq`) together with a parallel class at the chosen vertex,
   using the contraction of Layer 1, item 8. The inductive statement and the two cases are as in
   the CDC_lean formalization (see Provenance).
2. **Jaeger's 8-flow theorem.** Every finite bridgeless multigraph has a nowhere-zero
   `(ℤ/2)³`-flow. Source: Jaeger (1979), Kilpatrick (1975). Proof route: the induction of item 1
   with `ZMod 2 × ZMod 2` in place of `ZMod 3`. The extension step uses only that the second
   factor has at least three elements; where DeVos and Nurse negate a flow, compose instead with
   an automorphism of `ZMod 2 × ZMod 2`, using that `GL₂(𝔽₂)` acts transitively on the nonzero
   vectors. CDC_lean identifies these as the two properties of `ZMod 3` that the argument uses:
   at least three elements, and nonzero elements permuted transitively by additive automorphisms.
   State the shared induction once, for a second factor `B` with these two properties, and derive
   both theorems from it.

Checks: the inductive statement fails without the bridgeless hypothesis already for two vertices
joined by a single edge; the Petersen graph, every vertex of which meets three edges, has a
nowhere-zero 6-flow.

## Layer 4: even covers and cycle double covers

1. **Definitions.** Define `Graph.IsEvenCover G k F` for `F : Fin n → Set β` and
   `Graph.IsCycleDoubleCover G C` for `C : Fin n → Set β`, following Conventions 4–5.
2. **Even covers and cycle covers.** A 2-fold even cover yields a cycle double cover by
   decomposing each member into cycles (Layer 1, item 7), and every cycle double cover is a
   2-fold even cover.
3. **Bridges.** A bridge lies on no cycle, so a multigraph with a bridge has no cycle double cover
   and no `k`-fold even cover for `k > 0`.
4. **From flows to covers.** A nowhere-zero `(ℤ/2)²`-flow `f` gives the 2-fold even cover by the
   three sets `{e | φ (f e) ≠ 0}`, where `φ` runs over the nonzero linear functionals. A
   nowhere-zero `(ℤ/2)³`-flow gives in the same way a 4-fold even cover by seven sets, so every
   finite bridgeless multigraph has one. Source: Bermond, Jackson and Jaeger (1983).
5. **Components and loops.** `G` has a cycle double cover exactly when each component does; a
   loop is covered by two copies of itself, and deleting loops neither creates nor destroys
   bridges.
6. **Reduction to cubic multigraphs.** Suppressing a vertex that meets exactly two edge ends, and
   replacing a vertex meeting `d ≥ 4` edge ends by a cycle of length `d` whose vertices take over
   its edges one each, preserve bridgelessness; a cycle double cover of the new multigraph maps
   to a 2-fold even cover of the old one, by contracting the new cycles. Hence, if every finite
   bridgeless loopless multigraph in which each vertex meets exactly three edges
   (`(G.incidenceSet x).encard = 3`) has a cycle double cover, then every finite bridgeless multigraph
   has one. A loop in such a multigraph would make its third edge a bridge, so the loopless case
   is all that is needed.

Checks: the complete graph on four vertices has a cycle double cover by its four triangles; a
cycle is covered twice by itself; two vertices joined by one edge have no cycle double cover.

## Layer 5: the cycle double cover theorem

1. **Incidence orders.** In a multigraph where every vertex meets exactly three edge ends and
   there are no loops, choose at each vertex an enumeration `a, b, c` of its three edges. For a
   function `f : E(G) → (ℤ/2)³`, the local label of an edge `e` at an end `v` is `f a` if `e = b`
   and `0` otherwise, and the defect of `e` is the sum of its two local labels.
2. **The consistency lemma.** If `f` is a nowhere-zero `(ℤ/2)³`-flow, there are `t : V(G) → (ℤ/2)³`
   and `ε : E(G) → ZMod 2` with `t u + t v + ε e • f e` equal to the defect of `e` for every edge
   `e` with ends `u` and `v`. The proof is a duality argument: a right-hand side is realizable
   when every dual family satisfying the conditions (5) of the source annihilates it, and the
   defect of a nowhere-zero flow does. Source: OpenAI (2026), Lemma 2.2; Oum (2026).
3. **The label sets.** For such `t` and `ε`, the two-element set
   `{t v + g, t v + g + f e}`, where `g` is the local label of `e` at its end `v`, does not depend
   on the end `v`. For each `x ∈ (ℤ/2)³`, the edges whose label set contains `x` form an even set,
   and every edge lies in exactly two of these eight sets.
4. **The theorem.** Every finite bridgeless multigraph has a cycle double cover: by Layer 4,
   item 6, it suffices to treat the cubic case, where Jaeger's 8-flow theorem and items 1–3 give a
   2-fold even cover by eight even sets, and Layer 4, item 2 turns it into a cycle double cover.
   With Layer 4, item 3: a finite multigraph has a cycle double cover exactly when it has no
   bridge. Sources: the conjecture is due to Szekeres (1973) and Seymour (1979); the proof is
   OpenAI (2026), with an exposition by Oum (2026).

Checks: the Petersen graph, which has no nowhere-zero 4-flow, has a cycle double cover, for
instance by six of its 5-cycles; a multigraph consisting of two vertices joined by two parallel
edges is covered twice by its one cycle.

## Scope and ownership

This roadmap owns group-valued flows on multigraphs, even edge sets, the flow polynomial,
nowhere-zero flows and their small cases, the 6- and 8-flow theorems, even covers and cycle
double covers. Flows in networks with capacities, circulations with bounds, Menger's theorem,
bridges and orientations belong to GraphConnectivityAndFlows, and vertex colourings to
GraphColouring. The duality between flows of
plane multigraphs and colourings of their duals, Jaeger's 4-flow theorem for 4-edge-connected
multigraphs, and the strong forms of the cycle double cover theorem are not part of this
roadmap.

## Exact supplier contracts

### From Mathlib

- `Graph`, `Graph.IsLink`, `Graph.Inc`, `Graph.IsLoopAt`, `Graph.incidenceSet`, `Graph.loopSet`,
  `Graph.IsBridge`, `Graph.deleteEdges`; `ZMod`, `Polynomial`.

### From Tau Ceti (GraphConnectivityAndFlows)

- Walks and cycles: `Graph.Walk`, `Graph.Walk.edges`, `Graph.Walk.IsCycle`, `Graph.Walk.IsPath`.
- Orientations: `Graph.Orientation`.
- Connectivity: `Graph.IsEdgeConnected`,
  `Graph.isEdgeConnected_two_iff_connected_and_forall_not_isBridge`.
- Menger's theorem, edge form: `Graph.exists_paths_edgeSeparator_card_eq`.
- Hoffman's circulation theorem: `TauCeti.exists_isCirculation_iff`.

### Tau Ceti after the pin

All names above are at the Tau Ceti pin of this repository. Tau Ceti has since added declarations
that this roadmap should use once the pin moves: `Graph.edgeDifferential`, whose transpose is the
boundary (Layer 1, item 1), and `Graph.edgeDivergence`, which over a division ring with unit edge
lengths is the boundary, so that the flows are `Graph.harmonicCochains`; `Graph.Orientation.reverseOn`, a
special case of Layer 1, item 2; `Graph.EdgeColoring`, the colourings of Layer 2, item 4; and
`Graph.IsRegularOfDegree`, which unfolds to the cubic hypothesis of Layer 4, item 6.

## Provenance

Two complete Lean formalizations of the cycle double cover theorem exist, both depending only on
the standard axioms. CDC_lean (Bajpai, Carmesin and Okur; Apache-2.0; DOI
10.5281/zenodo.21410822) uses its own `Multigraph` structure and proves Jaeger's 8-flow theorem by
the adapted DeVos–Nurse induction of Layer 3, the cubic case of Layer 5, and the reductions of
Layer 4. The formalization `openai/cdc-lean` by OpenAI proves the same theorem through the
Jaeger–Kilpatrick 8-flow theorem and a cubic expansion; its repository states no licence. This
roadmap specifies the mathematics in Mathlib's and Tau Ceti's vocabulary; neither formalization is
prescriptive.

## References

- J.-C. Bermond, B. Jackson, F. Jaeger, *Shortest coverings of graphs with cycles*, J. Combin.
  Theory Ser. B 35 (1983), 297–308.
- M. DeVos, K. Nurse, *A short proof of Seymour's 6-flow theorem*, arXiv:2307.04768 (2023).
- R. Diestel, *Graph Theory*, 5th ed., Springer, 2017, Chapters 1 and 6.
- F. Jaeger, *Flows and generalized coloring theorems in graphs*, J. Combin. Theory Ser. B 26
  (1979), 205–216.
- P. A. Kilpatrick, *Tutte's first colour-cycle conjecture*, PhD thesis, University of Cape Town,
  1975.
- OpenAI, *A proof of the cycle double cover conjecture*, preprint, 2026.
- S. Oum, *A proof of the cycle double cover conjecture by OpenAI: an exposition*,
  arXiv:2607.16356 (2026).
- P. D. Seymour, *Sums of circuits*, in Graph Theory and Related Topics, Academic Press, 1979,
  341–355.
- P. D. Seymour, *Nowhere-zero 6-flows*, J. Combin. Theory Ser. B 30 (1981), 130–135.
- G. Szekeres, *Polyhedral decompositions of cubic graphs*, Bull. Austral. Math. Soc. 8 (1973),
  367–387.
- W. T. Tutte, *On the imbedding of linear graphs in surfaces*, Proc. London Math. Soc. 51 (1949),
  474–483.
- W. T. Tutte, *A contribution to the theory of chromatic polynomials*, Canad. J. Math. 6 (1954),
  80–91.
- O. Veblen, *An application of modular equations in analysis situs*, Ann. of Math. 14 (1912),
  86–94.
- C.-Q. Zhang, *Integer Flows and Cycle Covers of Graphs*, Marcel Dekker, 1997.
