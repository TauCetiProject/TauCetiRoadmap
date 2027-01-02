# Roadmap: nowhere-zero flows and cycle double covers

**Summary.** This roadmap develops the theory of group-valued flows on finite multigraphs and of
covers of a multigraph by even subgraphs and cycles. A flow with values in an additive commutative
group `A` assigns to each edge of an oriented multigraph an element of `A` so that at every vertex
the values on the outgoing edges and on the incoming edges have the same sum; it is nowhere-zero
when no edge carries `0`. A set of edges is even when every vertex meets an even number of its
non-loop edges, and a cycle double cover is a finite family of cycles in which every edge lies in
exactly two members. Loops and parallel edges are allowed throughout.

The headline theorems are these.

- *Tutte's theorems.* For a finite group `A`, the number of nowhere-zero `A`-flows of a finite
  multigraph is the value at `|A|` of a polynomial that depends only on the multigraph; in
  particular the existence of such a flow depends only on the order of `A`. For `k ≥ 1` a finite
  multigraph has a nowhere-zero `ℤ/k`-flow exactly when it has an integer flow with all values in
  `{±1, …, ±(k − 1)}`.
- *Seymour's 6-flow theorem.* Every finite multigraph without a bridge has a nowhere-zero
  `ℤ/6`-flow.
- *Jaeger's 8-flow theorem.* Every finite multigraph without a bridge has a nowhere-zero
  `(ℤ/2)³`-flow. Consequently its edges are covered exactly four times by seven even sets.
- *The cycle double cover theorem.* A finite multigraph has a cycle double cover exactly when it has
  no bridge. In that case its edges are also covered exactly twice by eight even sets.

The roadmap builds on Mathlib's multigraphs and on GraphConnectivityAndFlows, which supplies their
walks, cycles, components and bridges, the edge form of Menger's theorem, which drives the 6- and
8-flow theorems, and the rounding of flows to integers, which gives Tutte's theorem on integer
flows. FreeGroupsAndLimitGroups supplies the integral and binary cycle spaces of a multigraph with
their bases of fundamental cycles, from which the flows are counted. TuttePolynomialAndArrangements
expresses the number of nowhere-zero `ℤ/k`-flows of a finite simple graph by the Tutte polynomial of
its cycle matroid; here the polynomial is defined for multigraphs and counts the flows in every
finite group, and the two are compared.

## How to read the build

Layer 1 defines flows of an oriented multigraph with values in an additive commutative group, proves
that their existence does not depend on the orientation, identifies the `ℤ/2`-flows with the even
edge sets, which decompose into disjoint cycles, and shows how flows behave under contraction.
Layer 2 treats nowhere-zero flows: Tutte's theorems, the flow polynomial, and the flows in groups of
order two, three and four. Layer 3 proves Seymour's 6-flow theorem and Jaeger's 8-flow theorem by
one induction, due to DeVos and Nurse. Layer 4 defines even covers and cycle double covers, relates
them, derives covers from flows, and reduces the existence of a cycle double cover to cubic
multigraphs. Layer 5 proves the cycle double cover theorem. It does not use Layer 2, and of Layer 3
only the 8-flow theorem.

## Conventions

1. **Names.** `boundary`, `IsFlow` and the other names of `Suggested.lean` are introduced by this
   roadmap. Every other declaration name in code font is one of Mathlib or Tau Ceti.
2. **Multigraphs.** A multigraph is a Mathlib `Graph α β`, with vertex set `V(G)` and edge set
   `E(G)`; loops and parallel edges are allowed. A multigraph is finite when both sets are. A
   statement that assumes finiteness says so: usually that `E(G)` is finite, and `V(G)` as well
   where vertices are counted or a theorem used in the proof asks for it. Where nothing is said,
   none is assumed.
3. **Bridges.** `G` is bridgeless when no edge is a bridge in the sense of Mathlib's
   `Graph.IsBridge`. Connectedness is not assumed: a bridgeless multigraph may be disconnected.
4. **Flows.** Flows are taken relative to a Tau Ceti `Graph.Orientation`, which chooses a tail and a
   head for every edge. For an additive commutative group `A` and `f : E(G) → A`, the boundary of
   `f` at a vertex `x` is one sum over the edges `e`: the term of `e` is `f e` if `x` is its tail,
   minus `f e` if `x` is its head. A loop therefore contributes `0`. `f` is a flow when its boundary
   vanishes at every vertex, and nowhere-zero when `f e ≠ 0` for every edge `e`.
5. **Even sets and cycles.** A set `F` of edges of `G` is even when every vertex meets an even
   number of edges of `F` that are not loops. A cycle is the edge set of a closed walk that is a
   cycle in the sense of Tau Ceti's `Graph.Walk.IsCycle`. A loop is a cycle, and so are two parallel
   edges.
6. **Covers.** A `k`-fold even cover of `G` is a finite family of even sets such that every edge of
   `G` lies in exactly `k` members. A cycle double cover is a finite family of cycles such that
   every edge lies in exactly two members. Families are indexed by `Fin n`, and a set may occur more
   than once.
7. **Cubic multigraphs.** `G` is cubic when it has no loop (Mathlib's `Graph.Loopless`) and every
   vertex meets exactly three edges (Tau Ceti's `Graph.IsRegularOfDegree` with degree `3`). Parallel
   edges are allowed.
8. **Groups.** `(ℤ/2)^k` is `Fin k → ZMod 2`. The order of a group is `Nat.card`.

## Layer 1: flows on multigraphs

### 1.1 Boundary and flows

Let `o` be an orientation of `G` and `A` an additive commutative group. Define the boundary
`boundary o f : V(G) → A` of a function `f : E(G) → A`, the predicate `IsFlow o f`, and, for `E(G)`
finite, the additive group `flows A o` of all flows.

- For functions with finite support, so for all functions if `E(G)` is finite, the boundary is
  additive in `f` and commutes with additive homomorphisms `A →+ B`, and a function with values in a
  product of groups is a flow exactly when each of its components is.
- *Transpose* (`finsum_smul_boundary`). Let `E(G)` be finite, `A` a module over a ring `R` and
  `g : V(G) → R`. Then `∑_x g(x) • ∂f(x) = ∑_e (g(tail e) − g(head e)) • f(e)`, whose coefficients
  are Tau Ceti's `Graph.edgeDifferential`. For `g = 1`: the boundary sums to `0` over all vertices.
- For `E(G)` finite and `A` a division ring, the boundary is Tau Ceti's `Graph.edgeDivergence` with
  all lengths equal to `1`, and the flows are its `Graph.harmonicCochains`.

*Needs:* Mathlib `Graph`, `finsum`; Tau Ceti `Graph.Orientation`, `Graph.edgeDifferential`,
`Graph.edgeDivergence`, `Graph.harmonicCochains`.

**Checks.**
- On a triangle whose edges are oriented around it, the `ℤ`-flows are the constant functions.
- On two vertices joined by one edge, the only flow is `0`.
- On one vertex with one loop, every function is a flow.
- Additivity needs finite support. Let infinitely many edges go from `x` to `y`. An infinite sum of
  nonzero terms counts as `0`, so the function that is `1 : ℤ` on every edge and the function that
  is `0` on one edge and `−1` on all others are flows; their sum is not.

### 1.2 Changing the orientation

- *Reversal* (`boundary_reverseOn`). Reversing the edges in a set (Tau Ceti's
  `Graph.Orientation.reverseOn`) and replacing `f` by `−f` on them leaves the boundary unchanged.
  Two orientations of `G` differ by the reversal of the edges at which their tails differ.
- *Existence* (`hasNowhereZeroFlow_iff_forall`). `HasNowhereZeroFlow G A` says that some orientation
  of `G` has a nowhere-zero `A`-flow; then every orientation has one.
- If `a + a = 0` for every `a : A`, the boundary does not depend on the orientation.

No finiteness is assumed: reversal does not change the term of any edge in the boundary.

*Needs:* §1.1; Tau Ceti `Graph.Orientation.reverseOn`.

**Checks.**
- The boundary has to be one sum, not the difference of a sum over the outgoing and a sum over the
  incoming edges. Let infinitely many edges go from `x` to `y`, and let `f` be `1 : ℤ` on each of
  them. An infinite sum of nonzero terms counts as `0`, so with two sums the boundary at `x` would
  be `0`; after reversing one edge and changing the sign there, it would be `1`.

### 1.3 Cuts

Let `E(G)` be finite and `X` a set of vertices. For a flow, the sum of the values on the edges that
leave `X` equals the sum on the edges that enter `X`: apply the transpose identity of §1.1 to the
indicator function of `X`. Hence a flow vanishes on every bridge (`IsFlow.eq_zero_of_isBridge`), and
a multigraph with a bridge has no nowhere-zero flow in any group (Diestel, Proposition 6.1.1 and
Corollary 6.1.2, p. 157).

*Needs:* §1.1; Mathlib `Graph.edgeCut`, `Graph.IsBridge`.

### 1.4 Subgraphs and components

- For a set `F` of edges, a function on `E(G)` that vanishes outside `F` is a flow of `G` exactly
  when its restriction is a flow of the spanning subgraph `G.restrict F` (Mathlib's
  `Graph.restrict`) with the restricted orientation (Tau Ceti's `Graph.Orientation.restrict`).
- A function on `E(G)` is a flow exactly when its restriction to every connected component of `G` is
  one. So `G` has a nowhere-zero `A`-flow exactly when every component has one.

*Needs:* §§1.1, 1.2; GraphConnectivityAndFlows §1.1; Mathlib `Graph.restrict`; Tau Ceti
`Graph.Orientation.restrict`, `Graph.ConnectedComponent`.

### 1.5 Walks and cycles

Let `p` be a walk of `G` from `x` to `y`. For every step of `p` add `1` at its edge if the step goes
from tail to head, and `−1` if it goes from head to tail; a loop counts as traversed from tail to
head. This gives a function `E(G) → ℤ` that vanishes outside the edges of `p`. Its boundary is `1`
at `x`, `−1` at `y` and `0` elsewhere if `x ≠ y`, and `0` everywhere if `x = y`. Multiplied by
`a : A` it gives a function `E(G) → A` with boundary `a` at `x` and `−a` at `y`.

For a cycle `C` this is an integer flow that is `±1` on the edges of `C` and `0` elsewhere, because
a cycle traverses each of its edges once. So every `a : A` gives an `A`-flow with values `±a` on `C`
and `0` elsewhere. In `ZMod 2` the flow of `C` is its indicator function.

*Needs:* §1.1; GraphConnectivityAndFlows §1.1; Tau Ceti `Graph.Walk.IsCycle`.

### 1.6 Even sets

Define `IsEvenEdgeSet G F`: `F ⊆ E(G)`, and Tau Ceti's `Graph.nonloopIncidenceCount` of
`G.restrict F` is even at every vertex.

- `isFlow_zmod_two_iff`: for `E(G)` finite, a function `E(G) → ZMod 2` is a flow exactly when its
  support is an even set.
- The empty set and every cycle are even, and adding or removing loops does not affect evenness. For
  `E(G)` finite, the symmetric difference of two even sets is even.
- For `E(G)` finite, an even set contains no bridge of `G`, and none of the spanning subgraph whose
  edges it is.

*Needs:* §§1.1–1.5; Mathlib `Graph.incidenceSet`, `Graph.loopSet`; Tau Ceti
`Graph.nonloopIncidenceCount`.

**Checks.**
- On one vertex with one loop, the set of the loop is even. Tau Ceti's `Graph.incidenceCount`, which
  counts the loop once, would make it odd, and §1.7 would fail.

### 1.7 Veblen's theorem

`IsCycleEdgeSet G C` says that `C` is a cycle of `G`. Prove `isEvenEdgeSet_iff_exists_cycles`: for
`E(G)` finite, a set of edges is even exactly when it is the union of finitely many pairwise
disjoint cycles (Veblen, 1912; Diestel, Proposition 1.9.1, (ii) and (iii), p. 24, for simple
graphs). SpanningTreesAndShortestPaths §4.2 has the case in which the multigraph is a simple graph
and the set consists of all its edges.

Route: let `F` be even and `e ∈ F`. By §1.6 `e` is not a bridge of `G.restrict F`, so it lies on a
cycle `C ⊆ F` (Tau Ceti's `Graph.isBridge_iff_forall_cycle_notMem`). Now `F ∖ C` is even and
smaller.

*Needs:* §1.6; GraphConnectivityAndFlows §2.1; Tau Ceti `Graph.isBridge_iff_forall_cycle_notMem`.

**Checks.**
- Two vertices joined by four parallel edges: the set of all edges is the union of two disjoint
  cycles with two edges each. The three ways of pairing the edges show that the cycles are not
  determined by the set.

### 1.8 Contraction

Let `F` be a set of edges. Define the contraction `contract G F`, written `G/F`: its vertices are
the connected components of `G.restrict F`, and its edges are the edges of `G` outside `F`, each
joining the components of its ends. An orientation of `G` induces one of `G/F`
(`contractOrientation`).

- *Vertices.* For `V(G)` finite, `G/F` has as many vertices as `G.restrict F` has components, so
  fewer than `G` exactly when `F` contains an edge of `G` that is not a loop.
- *Mathlib's vertex maps.* If `c` sends every vertex of `G` to its component in `G.restrict F`, then
  `G/F` is the image of `G.deleteEdges F` under `c` in the sense of `Graph.map`.
- *Serre graphs.* Tau Ceti's `TauCeti.SerreGraph.collapse` contracts a set of darts of a Serre
  graph. Applied to `G.toSerreGraph` and the darts over the edges in `F`, it gives a graph
  isomorphic to the Serre graph of `G/F`, by an isomorphism that keeps the edge of every dart.
- *Cuts.* The edge cuts of `G/F` are the edge cuts of `G` that are disjoint from `F`. So an edge
  outside `F` is a bridge of `G/F` exactly when it is a bridge of `G` (`isBridge_contract_iff`), and
  `G/F` is connected exactly when `G` is.
- *Flows* (`isFlow_contractOrientation_iff`). For `E(G)` finite, the flows of `G/F` are exactly the
  restrictions to its edges of the flows of `G`. For `A = ZMod 2`: the even sets of `G/F` are the
  sets `F' ∖ F` with `F'` an even set of `G`.
- *Stages.* `(G/F)/F'` is isomorphic to `G/(F ∪ F')` by an isomorphism that is the identity on
  edges.

Route for the flows: the boundary of a function on the edges of `G/F` at a component is the sum over
the vertices of that component of the boundary of its extension by `0`; this gives one direction.
For the other, let `b` be the boundary of the extension by `0` of a flow of `G/F`; it sums to `0`
over every component of `G.restrict F`. Choose a vertex in every component. For every vertex `x`
with `b(x) ≠ 0`, a walk in `G.restrict F` from `x` to the chosen vertex `r` of its component
carries, by §1.5, a function that vanishes outside `F` and has boundary `b(x)` at `x` and `−b(x)` at
`r`. The sum of these functions has boundary `b`; subtract it. Diestel, Lemma 6.1.3, p. 157, is the
case of one edge.

*Needs:* §§1.1, 1.4, 1.5, 1.6; GraphConnectivityAndFlows §§1.1, 2.1; FreeGroupsAndLimitGroups §2.1;
Mathlib `Graph.restrict`, `Graph.deleteEdges`, `Graph.map`, `Graph.IsEdgeCut`, `Graph.IsBridge`; Tau
Ceti `Graph.ConnectedComponent`, `Graph.componentCount`, `TauCeti.SerreGraph.collapse`.

**Checks.**
- Contracting one of two parallel edges leaves one vertex with a loop, the other edge. A contraction
  that discards loops would lose it.
- Contracting all edges that are not bridges gives Tau Ceti's bridge forest `Graph.bridgeForest`.
- Contracting a loop deletes it.

### 1.9 Cycle spaces and the number of flows

FreeGroupsAndLimitGroups §2.2a owns the integral and binary cycle modules of a multigraph and their
bases of fundamental cycles, stated for Serre graphs. This section identifies them with groups of
flows and counts flows by them.

- *Comparison* (`boundary_ofEdgeEnds_eq_neg_incidenceBoundary`). Let `E(G)` be finite, `R` a ring
  and `O` the set of darts of `G.toSerreGraph` with second component `true`, one for every edge. For
  the orientation `Graph.Orientation.ofEdgeEnds G` the boundary, which is tail minus head, is the
  negative of `TauCeti.SerreGraph.incidenceBoundary`, which is head minus tail. So the `ℤ`-flows are
  the elements of `TauCeti.SerreGraph.cycleLattice`, and the `ZMod 2`-flows, that is, the even sets,
  are those of `TauCeti.SerreGraph.modTwoCycleSpace`. §1.2 passes to any other orientation.
- *Number* (`natCard_flows_mul`). For `G` and `A` finite, `G` with `c` components has
  `|A|^(|E(G)| − |V(G)| + c)` flows. Applied to `G.restrict S`, with §1.4: the number of flows of
  `G` that vanish outside `S` is `|A|^(|S| − |V(G)| + c(S))`, where `c(S)` is the number of
  components of `G.restrict S`.

Route for the number: `A` is a finite product of groups `ZMod m` with `m ≥ 1`, and by §1.1 the flows
with values in a product are the families of flows, so let `A = ZMod m`. This is a ring, and by the
comparison the flows are the kernel of the incidence boundary. The library's basis of that kernel is
indexed by the edges outside a spanning forest (`TauCeti.SerreGraph.IsSpanningForest.cycleBasis`),
and there are `|E(G)| − |V(G)| + c` of them.

*Needs:* §§1.1, 1.2, 1.4, 1.6; FreeGroupsAndLimitGroups §§2.1, 2.2a; GraphConnectivityAndFlows §1.1;
Mathlib `AddCommGroup.equiv_directSum_zmod_of_finite`; Tau Ceti `Graph.toSerreGraph`,
`Graph.Orientation.ofEdgeEnds`, `TauCeti.SerreGraph.incidenceBoundary`,
`TauCeti.SerreGraph.IsSpanningForest.cycleBasis`, `Graph.componentCount`.

**Checks.**
- For one edge with tail `x` and head `y ≠ x` and the value `1`, the boundary is `1` at `x` and `−1`
  at `y`, and the incidence boundary has the opposite signs.
- Three parallel edges have `|A|²` flows, and one vertex with `n` loops has `|A|ⁿ`.

## Layer 2: nowhere-zero flows

### 2.1 Tutte's polynomial

For a finite multigraph `G` define `flowPolynomial G : ℤ[X]` by

    P_G(X) = ∑_{S ⊆ E(G)} (−1)^(|E(G)| − |S|) X^(|S| − |V(G)| + c(S)),

with `c(S)` as in §1.9; no exponent is negative. For a simple graph this is the flow polynomial of
TuttePolynomialAndArrangements §4.5, as §2.5 shows.

- *Count* (`natCard_nowhereZeroFlow`). For every orientation of `G` and every finite `A` the number
  of nowhere-zero `A`-flows is `P_G(|A|)` (Tutte, 1954; Diestel, Theorem 6.3.1, p. 161, whose
  polynomial is `P_G(X + 1)`). Route: inclusion–exclusion over the set of edges on which a flow is
  `0`, with the number of flows that vanish outside `S` from §1.9.
- *Recursion.* `P_G = 1` if `G` has no edges, `P_G = (X − 1) P_(G−e)` for a loop `e`, and
  `P_G = P_(G/e) − P_(G−e)` for every other edge `e`.
- `P_G = 0` if `G` has a bridge. Otherwise `P_G` is monic of degree `|E(G)| − |V(G)| + c(E(G))`.
- Isomorphic multigraphs have the same polynomial, and `P_G` is the product of the polynomials of
  the components of `G`.

*Needs:* §§1.3, 1.4, 1.8, 1.9; GraphConnectivityAndFlows §§1.1, 2.1; Mathlib `Polynomial`,
`Finset.inclusion_exclusion_card_inf_compl`; Tau Ceti `Graph.componentCount`.

**Checks.**
- A cycle of any length has the polynomial `X − 1`, and three parallel edges have `(X − 1)(X − 2)`.
- The complete graph on four vertices has `(X − 1)(X − 2)(X − 3)`.
- Two vertices joined by one edge: the two terms cancel and the polynomial is `0`.

### 2.2 Only the order of the group matters

Prove `hasNowhereZeroFlow_congr_of_card_eq`: for finite groups `A` and `B` of the same order, a
finite multigraph has a nowhere-zero `A`-flow exactly when it has a nowhere-zero `B`-flow (Diestel,
Corollary 6.3.2, p. 162).

*Needs:* §§1.2, 2.1.

**Checks.**
- The complete graph on four vertices has six nowhere-zero flows with values in `ZMod 4` and six
  with values in `(ℤ/2)²`, although the groups are not isomorphic.

### 2.3 Integer flows

Prove `hasNowhereZeroFlow_zmod_iff`: for `k ≥ 1`, a finite multigraph has a nowhere-zero
`ZMod k`-flow exactly when it has an integer flow `f` with `0 < |f e| < k` for every edge `e`
(Tutte, 1949; Diestel, Theorem 6.3.3, p. 162). Consequently a finite multigraph with a nowhere-zero
`ZMod k`-flow has a nowhere-zero `A`-flow for every finite `A` of order at least `k`.

Route: reduction modulo `k` gives one direction. For the other, lift the values of a nowhere-zero
`ZMod k`-flow to a function `f : E(G) → {1, …, k − 1}`. Its boundary is `k·b` for some
`b : V(G) → ℤ`. So the rational function `f/k` has values between `0` and `1` and the integral
boundary `b`, and Tau Ceti's rounding theorem `TauCeti.exists_integerRounding_mem_Icc`, applied to
the arrows `Graph.Orientation.Hom` of the orientation, gives a function `h : E(G) → {0, 1}` with
boundary `b`. Then `f − k·h` is an integer flow, and its value at `e` is `f e` or `f e − k`. Tau
Ceti's `TauCeti.excessAt` is incoming minus outgoing, the negative of the boundary.

*Needs:* §§1.1, 1.2, 2.2; GraphConnectivityAndFlows §8.7; Tau Ceti `Graph.Orientation.Hom`,
`Graph.Orientation.totalHomEquiv`, `TauCeti.excessAt`, `TauCeti.exists_integerRounding_mem_Icc`.

**Checks.**
- For `k = 1` both sides say that `G` has no edges.
- The hypothesis `k ≥ 1` is needed: `ZMod 0` is `ℤ`, a triangle has a nowhere-zero `ℤ`-flow, and no
  integer `n` satisfies `0 < |n| < 0`.

### 2.4 Groups of order two, three and four

Let `E(G)` be finite.

- `G` has a nowhere-zero `ZMod 2`-flow exactly when `E(G)` is even (Diestel, Proposition 6.4.1,
  p. 165).
- `hasNowhereZeroFlow_pi_zmod_two_iff`: `G` has a nowhere-zero `(ℤ/2)^k`-flow exactly when `E(G)` is
  a union of `k` even sets, the supports of the coordinates. For `k = 2` and `V(G)` finite this is
  equivalent to a nowhere-zero `ZMod 4`-flow by §2.2 (Diestel, Proposition 6.4.5 (i), p. 166).
- `hasNowhereZeroFlow_zmod_three_iff_of_cubic`: a finite cubic multigraph has a nowhere-zero
  `ZMod 3`-flow exactly when it is bipartite (Diestel, Proposition 6.4.2, p. 165). Route: reverse
  the edges with value `2`, so that every value is `1`; then at every vertex the three edges all
  leave or all enter.
- `hasNowhereZeroFlow_pi_two_zmod_two_iff_of_cubic`: a cubic multigraph has a nowhere-zero
  `(ℤ/2)²`-flow exactly when it has a proper edge-colouring with three colours, an element of Tau
  Ceti's `Graph.EdgeColoring` (Diestel, Proposition 6.4.5 (ii), p. 166). Route: three nonzero
  elements of `(ℤ/2)²` have the sum `0` exactly when they are distinct.

*Needs:* §§1.2, 1.6, 2.2; GraphConnectivityAndFlows §6.9; Mathlib `Graph.Loopless`; Tau Ceti
`Graph.IsRegularOfDegree`, `Graph.IsBipartition`, `Graph.EdgeColoring`.

**Checks.**
- The complete graph on four vertices has a nowhere-zero `ZMod 4`-flow and no nowhere-zero
  `ZMod 3`-flow.
- The Petersen graph has no nowhere-zero `ZMod 4`-flow (Diestel, p. 171).
- Loops have to be excluded in the third statement. Two vertices joined by two parallel edges, with
  a loop at each, meet three edges each and have a nowhere-zero `ZMod 3`-flow, but a multigraph with
  a loop has no bipartition.

### 2.5 The Tutte polynomial of a simple graph

Prove `flowPolynomial_ofSimpleGraph`: let `H` be a finite simple graph with edge set `E`, `n`
vertices and `c` components, and `T` the Tutte polynomial of its cycle matroid. Then the polynomial
of the multigraph `Graph.ofSimpleGraph H` is `(−1)^(|E| − n + c) T(0, 1 − X)`. Its value at `k ≥ 1`
is the number of nowhere-zero `ℤ/k`-flows of `H` in TuttePolynomialAndArrangements §4.5. Route: both
sides are sums over the sets `S ⊆ E`, by §2.1 and by the definition of `T`, and the rank of `S` in
the cycle matroid is `n − c(S)`.

*Needs:* §2.1; TuttePolynomialAndArrangements §§1.1, 4.1, 4.5; Mathlib `Graph.ofSimpleGraph`; Tau
Ceti `Matroid.tuttePolynomial`, `Graph.componentCount_ofSimpleGraph`.

**Checks.**
- The four-cycle has `T(x, y) = x³ + x² + x + y`, so the right side is `−(1 − X) = X − 1`, as in
  §2.1.

## Layer 3: the 6-flow and 8-flow theorems

### 3.1 The induction of DeVos and Nurse

Let `B` be an additive commutative group with at least three elements such that every nonzero
element is mapped to every other nonzero element by some additive automorphism. Prove
`exists_isFlow_zmod_two_isFlow`: for every finite connected bridgeless multigraph `G`, every
orientation and every vertex `u`, there are a `ZMod 2`-flow `f₂` and a `B`-flow `f` such that `f₂`
and `f` are not both `0` on any edge and `f₂` is `0` on every edge at `u`. (DeVos and Nurse,
Theorem 2; Diestel, proof of Theorem 6.6.1, pp. 172–174; both for `B = ZMod 3`.)

Route: induction on the number of vertices. If `u` is the only vertex, every edge is a loop; take
`f₂ = 0` and `f` constant and nonzero. Otherwise let `G − u` be the multigraph obtained by deleting
`u`.

1. *`G − u` has a bridge `e`.* Then `V(G) ∖ {u}` is the disjoint union of two sets `V₁` and `V₂`
   such that `e` is the only edge between them. Let `Eᵢ` be the set of the edges other than `e` with
   both ends in `Vᵢ ∪ {u}`, with the loops at `u` in `E₁` only. If a component of `G.restrict E₁`
   were contained in `V₁`, then at most the edge `e` would leave it, against the hypotheses on `G`;
   so `V₁ ∪ {u}` is one component, and likewise `V₂ ∪ {u}` for `E₂`. By §1.8, `G/E₁` and `G/E₂` are
   connected and bridgeless, and they have fewer vertices than `G`. The edges of `G/E₁` are `e` and
   those of `E₂`, the edges of `G/E₂` are `e` and those of `E₁`, and `e` is an edge at the vertex
   that contains `u` in both. Apply the induction hypothesis at these vertices. The two
   `ZMod 2`-flows are `0` on `e`, so the two `B`-flows are not, and after an automorphism of `B`
   they agree on `e`. Define `f₂` and `f` by the flows of `G/E₁` on `E₂`, by those of `G/E₂` on `E₁`
   and by the common values on `e`. Their boundaries vanish at every vertex of `V₁` and `V₂`, hence
   also at `u`, since they sum to `0` (§1.1).
2. *`G − u` has no bridge.* Let `K` be a component of `G − u`. The edges between `u` and `K` form a
   cut of `G`, so there are at least two; let `x` and `x'` be the ends in `K` of two of them. By
   Menger's theorem (`Graph.isEdgeReachable_iff_exists_paths`) there are two paths from `x` to `x'`
   in `G − u` without a common edge, both trivial if `x = x'`. Let `W` be the set of their vertices,
   `D` the set of their edges and `S` the set of the edges between `u` and `W`. Then `D` is even,
   `S` has at least two elements, and `W ∪ {u}` is one component of `G.restrict (D ∪ S)`. Apply the
   induction hypothesis to `G/(D ∪ S)` at the vertex that contains `u`; it gives flows `g₂` and `g`.
   - Let `f₂` be `g₂` outside `D ∪ S`, `1` on `D` and `0` on `S`. It is a flow, because `g₂` is `0`
     on every edge outside `D ∪ S` that has an end in `W ∪ {u}`, and `D` is even. For the same
     reason it is `0` on the edges at `u`.
   - Let `f` be a flow of `G` that extends `g` (§1.8). Any two edges of `S` lie on a cycle whose
     other edges are in `D`, and adding a flow of this cycle (§1.5) changes `f` only on these two
     edges and on `D`. In this way make `f` nonzero on the edges of `S` one after another until two
     are left, and then on the last two at once: this excludes at most two elements of `B`, and `B`
     has a third.

   Now `f₂` is nonzero on `D`, `f` is nonzero on `S`, and on every other edge the pair is that of
   `g₂` and `g`.

*Needs:* §§1.1, 1.3, 1.5, 1.6, 1.8; GraphConnectivityAndFlows §§1.1, 2.1, 5.1; Mathlib
`Graph.deleteVerts`; Tau Ceti `Graph.isEdgeReachable_iff_exists_paths`.

**Checks.**
- A bridge has to be excluded: on two vertices joined by one edge all flows are `0`.
- `B` needs three elements: with `B = ZMod 2` the statement would give the Petersen graph a
  nowhere-zero `(ℤ/2)²`-flow, against §2.4.
- The condition at `u` cannot be imposed on `f` instead of `f₂`: then `f₂` would be `1` on every
  edge at `u`, which is impossible if `u` meets three edges and no loop.

### 3.2 Seymour's 6-flow theorem

Prove `hasNowhereZeroFlow_zmod_six`: every finite bridgeless multigraph has a nowhere-zero
`ZMod 6`-flow (Seymour, 1981; Diestel, Theorem 6.6.1, p. 172). Apply §3.1 with `B = ZMod 3` to every
component and use that `ZMod 6` is the product of `ZMod 2` and `ZMod 3`. By §2.3 there is then a
nowhere-zero `A`-flow for every finite `A` of order at least `6`.

*Needs:* §§1.1, 1.2, 1.4, 2.3, 3.1; Mathlib `ZMod.chineseRemainder`.

**Checks.**
- The Petersen graph has a nowhere-zero `ZMod 6`-flow and no nowhere-zero `ZMod 4`-flow, so `6`
  cannot be replaced by `4`.

### 3.3 Jaeger's 8-flow theorem

Prove `hasNowhereZeroFlow_pi_three_zmod_two`: every finite bridgeless multigraph has a nowhere-zero
`(ℤ/2)³`-flow (Jaeger, 1979; Kilpatrick, 1975). Apply §3.1 with `B = (ℤ/2)²` to every component: its
additive automorphisms are the invertible `2 × 2` matrices over `ZMod 2`, which permute the nonzero
vectors transitively. The theorem also follows from §3.2 with §2.3; the direct proof makes Layer 5
independent of Layer 2.

*Needs:* §§1.1, 1.2, 1.4, 3.1.

## Layer 4: even covers and cycle double covers

### 4.1 Definitions

Define `IsEvenCover G k F` for `F : Fin n → Set β` and `IsCycleDoubleCover G C` for
`C : Fin n → Set β`, as in Convention 6. Prove that both are preserved by permuting the family, that
empty sets may be added to an even cover, and that a `k`-fold and an `l`-fold even cover together
form a `(k + l)`-fold one.

*Needs:* §§1.6, 1.7.

**Checks.**
- The four triangles of the complete graph on four vertices are a cycle double cover of it.
- A cycle, taken twice, is a cycle double cover of itself; this is why a family may repeat a set.

### 4.2 Even covers and cycle double covers

Prove `exists_isCycleDoubleCover_iff_exists_isEvenCover_two`: for `E(G)` finite, `G` has a cycle
double cover exactly when it has a 2-fold even cover. Cycles are even sets; conversely, decompose
every member of an even cover into cycles (§1.7).

*Needs:* §§1.6, 1.7, 4.1.

### 4.3 Bridges

A bridge lies on no cycle, so a multigraph with a bridge has no cycle double cover
(`not_isCycleDoubleCover_of_isBridge`). For `E(G)` finite it has no `k`-fold even cover with `k ≥ 1`
either (§1.6).

*Needs:* §§1.6, 4.1; GraphConnectivityAndFlows §2.1; Tau Ceti
`Graph.isBridge_iff_forall_cycle_notMem`.

### 4.4 From flows to covers

Let `E(G)` be finite, `k ≥ 1` and `f` a nowhere-zero `(ℤ/2)^k`-flow of `G`. For a nonzero linear
functional `φ` on `(ℤ/2)^k` the set `{e | φ (f e) ≠ 0}` is even, and the `2^k − 1` sets of this form
are a `2^(k−1)`-fold even cover of `G`, because every nonzero vector is mapped to `1` by exactly
`2^(k−1)` functionals. For `k = 2` this is a 2-fold even cover by three sets. For `k = 3` it gives,
with §3.3, `exists_isEvenCover_four`: every finite bridgeless multigraph has a 4-fold even cover by
seven sets (Bermond, Jackson and Jaeger, 1983).

*Needs:* §§1.1, 1.6, 3.3, 4.1.

### 4.5 Components and loops

For `E(G)` finite, `G` has a cycle double cover exactly when each of its components has one, and
exactly when the multigraph obtained by deleting its loops has one: a loop is covered by the set of
the loop, taken twice.

*Needs:* §4.1; GraphConnectivityAndFlows §1.1; Mathlib `Graph.deleteEdges`; Tau Ceti
`Graph.ConnectedComponent`.

### 4.6 The cubic expansion

Let `G` be a finite bridgeless multigraph and `D` the set of the ends of its edges, two for every
edge, also for a loop. No vertex carries exactly one end, since the edge of that end would be a
bridge. Choose a permutation `σ` of `D` that permutes the ends at every vertex in a single cycle.
The cubic expansion `H` of `G` has the vertex set `D`; its edges are the edges of `G`, each joining
its two ends, and one new edge from `d` to `σ d` for every `d ∈ D`. Prove:

- `H` is a finite cubic multigraph: every `d ∈ D` meets the edge of `G` whose end it is and the new
  edges of `d` and of `σ⁻¹ d`, and `σ d ≠ d`.
- Contracting the new edges gives `G` without its isolated vertices, with the identity on edges.
- `H` is bridgeless: a new edge lies on a cycle of new edges, and an edge of `G` that is a bridge of
  `H` is one of the contraction, hence of `G` (§1.8).
- For every even set `F` of `H`, the edges of `G` in `F` form an even set of `G` (§1.8). So a 2-fold
  even cover of `H` by `n` sets restricts to one of `G` by `n` sets.

`exists_cubic_expansion` states what the later sections use. With §4.2: if every finite bridgeless
cubic multigraph has a cycle double cover, then so does every finite bridgeless multigraph. That
cubic multigraphs suffice is standard (Jaeger, 1985, Proposition 4); expanding all vertices at once,
including those with two ends, avoids a separate treatment of vertices of degree two.

*Needs:* §§1.5, 1.6, 1.8, 4.1, 4.2; GraphConnectivityAndFlows §2.1; Mathlib `Finset.exists_cycleOn`;
Tau Ceti `Graph.IsRegularOfDegree`.

**Checks.**
- One vertex with one loop has two ends, and its expansion consists of two vertices joined by three
  parallel edges.
- For two vertices joined by one edge the construction gives a loop at each end; this is where
  bridges have to be excluded.

## Layer 5: the cycle double cover theorem

Sections 5.1 to 5.3 fix a cubic multigraph `G` with `E(G)` finite and a nowhere-zero flow
`f : E(G) → (ℤ/2)³`. By §1.2 no orientation is needed: at every vertex the values of `f` on the
three edges have the sum `0`. As they are nonzero, they are pairwise distinct. The argument is that
of OpenAI (2026), Section 2, and Oum (2026), Sections 5 to 7; it is given here in full.

### 5.1 Local labels

At every vertex `v` choose two of its three edges, a first one `a` and a second one `b`; let `c` be
the third. The local label `ℓ_v(e)` of an edge `e` at `v` is `f(a)` if `e = b`, and `0` if `e` is
`a` or `c` (`localLabel`). The defect of an edge `e` with ends `u` and `v` is
`d(e) = ℓ_u(e) + ℓ_v(e)`. The two-element sets `{ℓ_v(e), ℓ_v(e) + f(e)}` for `e = a, b, c` are
`{0, f(a)}`, `{f(a), f(c)}` and `{0, f(c)}`, so every element of `(ℤ/2)³` lies in none or in exactly
two of them.

Oum's labels are symmetric in the three edges: the label of `e` at `v` is the value of `f` on either
of the two other edges, up to a multiple of `f(e)`. Up to multiples of `f(e)` they are the labels
here plus the constant `f(b)` at each vertex.

*Needs:* §§1.1, 1.2; Tau Ceti `Graph.IsRegularOfDegree`.

### 5.2 The consistency lemma

Prove `exists_vertex_labels`: there are functions `t : V(G) → (ℤ/2)³` and `ε : E(G) → ZMod 2` such
that `t(u) + t(v) + ε(e) f(e) = d(e)` for every edge `e` with ends `u` and `v`. (OpenAI, Lemma 2.2;
Oum, Proposition 14 and display (1) in the proof of Proposition 15.)

Proof. The left sides form the range of a linear map in the variables `t` and `ε`. So it suffices
that every linear functional on the functions `E(G) → (ℤ/2)³` that vanishes on this range vanishes
on `d` (Mathlib's `Subspace.forall_mem_dualAnnihilator_apply_eq_zero_iff`). A functional is a family
of functionals `η_e` on `(ℤ/2)³`, one for every edge, and it vanishes on the range exactly when

    η_e(f(e)) = 0 for every edge e,    and    ∑_{e at v} η_e = 0 for every vertex v

(conditions (5) in OpenAI's proof, display (2) in Oum's). Fix such a family and a vertex `v` with
edges `a`, `b`, `c` as in §5.1. Then `∑_{e at v} η_e(ℓ_v(e)) = η_b(f(a))`; call this value `λ`. From
`f(c) = f(a) + f(b)`, `η_c = η_a + η_b` and `η_c(f(c)) = 0` it follows that `η_a(f(b)) = λ`.

- If `λ = 1`, then `η_a`, `η_b` and `η_c` are nonzero, since
  `η_a(f(b)) = η_b(f(a)) = η_c(f(a)) = 1`.
- If `λ = 0`, all three vanish on the plane spanned by `f(a)` and `f(b)`. Only one nonzero
  functional does, so each of the three is this one or `0`; as their sum is `0`, the number of
  nonzero ones is even.

In both cases `λ` is the parity of the number of edges `e` at `v` with `η_e ≠ 0`. Sum over all
vertices: on one side this gives `∑_e η_e(d(e))`, because every edge has two ends, and on the other
side every edge with `η_e ≠ 0` is counted twice. So `∑_e η_e(d(e)) = 0`.

*Needs:* §5.1; Mathlib `Subspace.forall_mem_dualAnnihilator_apply_eq_zero_iff`.

**Checks.**
- Two vertices `u`, `v` joined by three parallel edges `1`, `2`, `3` with `f(3) = f(1) + f(2)`. Let
  the first and the second edge be `1`, `2` at `u` and `2`, `1` at `v`. The defects are `f(2)`,
  `f(1)`, `0`, and `t(u) + t(v) = f(3)`, `ε = 1` is a solution. With `ε = 0` there is none, since
  the defects differ.

### 5.3 The label sets

Let `t` and `ε` be as in §5.2. For an edge `e` with ends `u` and `v` the sets
`{t(u) + ℓ_u(e), t(u) + ℓ_u(e) + f(e)}` and `{t(v) + ℓ_v(e), t(v) + ℓ_v(e) + f(e)}` are equal,
because by §5.2 the sum of their first elements is `0` or `f(e)`; call this set `P(e)`. It has two
elements, since `f(e) ≠ 0`. For `x ∈ (ℤ/2)³` let `M_x` be the set of the edges `e` with `x ∈ P(e)`.
By §5.1, applied to `x + t(v)`, every vertex `v` meets none or exactly two edges of `M_x`. So the
eight sets `M_x` are even, and every edge lies in exactly two of them: they are a 2-fold even cover
of `G`. (OpenAI, Lemma 2.1; Oum, Lemmas 11 and 12.)

*Needs:* §§1.6, 4.1, 5.1, 5.2.

### 5.4 The theorem

- `exists_isEvenCover_two`: every finite bridgeless multigraph has a 2-fold even cover by eight even
  sets. By §4.6 it suffices to treat a finite bridgeless cubic multigraph; it has a nowhere-zero
  `(ℤ/2)³`-flow by §3.3, and §5.3 gives the cover (Oum, Theorem 18).
- `exists_isCycleDoubleCover_iff`: a finite multigraph has a cycle double cover exactly when it has
  no bridge. Combine the first statement with §4.2, and §4.3 for the converse.

That every bridgeless multigraph has a cycle double cover was conjectured by Szekeres (1973), for
cubic multigraphs, by Itai and Rodeh (1978), in an equivalent form, and by Seymour (1979). The proof
is due to OpenAI (2026).

*Needs:* §§3.3, 4.1–4.3, 4.6, 5.3.

**Checks.**
- The Petersen graph is covered twice by six of its cycles of length five, although it has no
  nowhere-zero `(ℤ/2)²`-flow.
- Eight even sets cannot be replaced by four: a cubic multigraph with a 2-fold even cover by four
  even sets has a proper edge-colouring with three colours (Oum, Theorem 19), and the Petersen graph
  has none.

## Scope and ownership

This roadmap owns flows on multigraphs with values in an additive commutative group, even edge sets,
the contraction of a set of edges of a multigraph with its cuts and flows, nowhere-zero flows and
their number, the 6- and 8-flow theorems, even covers and cycle double covers.

Left to other roadmaps:

- GraphConnectivityAndFlows owns walks, cycles, components, cuts and bridges of multigraphs (its
  §§1.1, 1.2 and 2.1), Menger's theorem (its §5.1), proper edge-colourings of multigraphs (its
  §6.9), and flows and circulations with bounds in ordered groups (its Layers 3 and 8). It leaves
  general contractions of graphs outside its scope.
- FreeGroupsAndLimitGroups §2.2a owns the integral and binary cycle modules of a multigraph, their
  spanning forests and their bases of fundamental cycles. The flows of this roadmap have values in
  any additive commutative group and refer to an orientation of the multigraph; §1.9 compares them.
- TuttePolynomialAndArrangements owns the Tutte polynomial and, in its §4.5, the number of
  nowhere-zero `ℤ/k`-flows of a finite simple graph as one of its values. The polynomial of §2.1 is
  defined without matroids, for multigraphs with loops and parallel edges, and counts flows in every
  finite group; §2.5 compares the two.
- SpanningTreesAndShortestPaths §4.2 owns Veblen's theorem for the set of all edges of a finite
  simple graph; §1.7 treats a set of edges of a multigraph.
- GraphColouring owns colourings of simple graphs.

**Existing formalizations.** Two Lean formalizations of the cycle double cover theorem are sources
of this roadmap; neither is a dependency, and neither is prescriptive.
[CDC_lean](https://doi.org/10.5281/zenodo.21410822) by Bajpai, Carmesin and Okur (Apache-2.0) uses
its own multigraphs and proves the 8-flow theorem by the induction of §3.1, the cubic case and the
reduction to it. [cdc-lean](https://github.com/openai/cdc-lean) by OpenAI, which is only cited,
proves the theorem for multigraphs without loops.

**Outside the scope.** The duality between the flows of a plane multigraph and the colourings of its
dual, Jaeger's 4-flow theorem for 4-edge-connected multigraphs, minors of multigraphs, and the
strong forms of the cycle double cover theorem, such as covers by five even sets, by oriented
cycles, or by the faces of an embedding in a surface.

## Exact supplier contracts

### From Mathlib

- Multigraphs: `Graph`, `Graph.IsLink`, `Graph.Inc`, `Graph.IsLoopAt`, `Graph.Loopless`,
  `Graph.incidenceSet`, `Graph.loopSet`, `Graph.restrict`, `Graph.deleteEdges`, `Graph.deleteVerts`,
  `Graph.map`, `Graph.ofSimpleGraph`.
- Cuts: `Graph.edgeCut`, `Graph.IsEdgeCut`, `Graph.IsBridge`.
- Sums and counting: `finsum`, `Finset.inclusion_exclusion_card_inf_compl`, `Polynomial`.
- Algebra: `ZMod`, `ZMod.chineseRemainder`, `AddCommGroup.equiv_directSum_zmod_of_finite`,
  `Subspace.forall_mem_dualAnnihilator_apply_eq_zero_iff`, `Finset.exists_cycleOn`.
- Proposals: [#36210](https://github.com/leanprover-community/mathlib4/pull/36210) defines a
  contraction of a simple graph as its image under a vertex map with connected fibres, the form that
  §1.8 gives for `Graph.map`; [#38326](https://github.com/leanprover-community/mathlib4/pull/38326)
  defines the degree of a vertex of a `Graph`, counting a loop twice, which for the multigraphs
  without loops of Convention 7 is the number of edges at the vertex.

### From Tau Ceti

- Orientations: `Graph.Orientation`, with `Graph.Orientation.reverseOn`,
  `Graph.Orientation.restrict`, `Graph.Orientation.ofEdgeEnds`, `Graph.Orientation.Hom` and
  `Graph.Orientation.totalHomEquiv`.
- Cochains: `Graph.edgeDifferential`, `Graph.edgeDivergence`, `Graph.harmonicCochains`.
- Degrees and colourings: `Graph.incidenceCount`, `Graph.nonloopIncidenceCount`,
  `Graph.IsRegularOfDegree`, `Graph.IsBipartition`, `Graph.EdgeColoring`.
- The Tutte polynomial: `Matroid.tuttePolynomial`, `SimpleGraph.numComponents`.
- Contraction of Serre graphs: `TauCeti.SerreGraph.collapse`.

### From TauCetiRoadmap.GraphConnectivityAndFlows

- §1.1: `Graph.Walk`, `Graph.Walk.IsCycle`, `Graph.Walk.IsPath`, `Graph.Connected`,
  `Graph.ConnectedComponent`, `Graph.componentCount`, `Graph.componentCount_ofSimpleGraph`.
- §2.1: `Graph.isBridge_iff_forall_cycle_notMem`, and `Graph.bridgeForest` of §2.5 for a Check.
- §5.1: `Graph.isEdgeReachable_iff_exists_paths`, Menger's theorem for two paths without a common
  edge.
- §6.9: `Graph.EdgeColoring`.
- §8.7: `TauCeti.exists_integerRounding_mem_Icc`, with `TauCeti.excessAt`.

### From TauCetiRoadmap.FreeGroupsAndLimitGroups

- §2.1: `Graph.toSerreGraph`.
- §2.2a: `TauCeti.SerreGraph.incidenceBoundary`, `TauCeti.SerreGraph.cycleLattice`,
  `TauCeti.SerreGraph.modTwoCycleSpace`, `TauCeti.SerreGraph.exists_spanningForest`,
  `TauCeti.SerreGraph.IsSpanningForest.cycleBasis`,
  `TauCeti.SerreGraph.IsSpanningForest.card_add_card_connectedComponent`.

### From TauCetiRoadmap.TuttePolynomialAndArrangements

- §§1.1, 4.1 and 4.5: the Tutte polynomial of the cycle matroid of a finite simple graph, the rank
  of a set of edges in that matroid, and the number of nowhere-zero `ℤ/k`-flows.

## References

- J.-C. Bermond, B. Jackson and F. Jaeger, *Shortest coverings of graphs with cycles*, J. Combin.
  Theory Ser. B 35 (1983), 297–308.
- M. DeVos and K. Nurse, *A short proof of Seymour's 6-flow theorem*, Electron. J. Combin. 32
  (2025), no. 4, #P4.13, [doi:10.37236/14483](https://doi.org/10.37236/14483).
- R. Diestel, *Graph Theory*, sixth edition, Springer, 2025; the free preview on the author's site
  (`diestel-graph-theory.com`, chapter files of June 2024), Chapter 1, §1.9, and Chapter 6, §§6.1,
  6.3, 6.4 and 6.6. The page numbers are those of the preview. Its proof of Theorem 6.6.1 is that of
  DeVos and Nurse.
- A. Itai and M. Rodeh, *Covering a graph by circuits*, in Automata, Languages and Programming
  (Udine, 1978), Lecture Notes in Comput. Sci. 62, Springer, 1978, 289–299.
- F. Jaeger, *Flows and generalized coloring theorems in graphs*, J. Combin. Theory Ser. B 26
  (1979), 205–216.
- F. Jaeger, *A survey of the cycle double cover conjecture*, in Cycles in Graphs, North-Holland
  Math. Stud. 115, North-Holland, 1985, 1–12.
- P. A. Kilpatrick, *Tutte's first colour-cycle conjecture*, MSc thesis, University of Cape Town,
  1975, [hdl:11427/12307](http://hdl.handle.net/11427/12307).
- OpenAI, *A proof of the cycle double cover conjecture*, 2026,
  [PDF](https://cdn.openai.com/pdf/04d1d1e4-bc75-476a-97cf-49055cd98d31/cdc_proof.pdf).
- S. Oum, *A proof of the cycle double cover conjecture by OpenAI: An exposition*,
  [arXiv:2607.16356v3](https://arxiv.org/abs/2607.16356v3), 2026.
- P. D. Seymour, *Sums of circuits*, in Graph Theory and Related Topics, Academic Press, 1979,
  341–355.
- P. D. Seymour, *Nowhere-zero 6-flows*, J. Combin. Theory Ser. B 30 (1981), 130–135.
- G. Szekeres, *Polyhedral decompositions of cubic graphs*, Bull. Austral. Math. Soc. 8 (1973),
  367–387.
- W. T. Tutte, *On the imbedding of linear graphs in surfaces*, Proc. London Math. Soc. (2) 51
  (1949), 474–483.
- W. T. Tutte, *A contribution to the theory of chromatic polynomials*, Canad. J. Math. 6 (1954),
  80–91.
- O. Veblen, *An application of modular equations in analysis situs*, Ann. of Math. 14 (1912),
  86–94.
