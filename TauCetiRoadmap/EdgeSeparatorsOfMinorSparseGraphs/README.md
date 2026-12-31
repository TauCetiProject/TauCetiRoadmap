# Roadmap: edge separators of minor-sparse graphs

**Summary.** This is general graph theory, written for the NoPatchRuleByDiagonalization programme, whose end goals are arithmetic and are stated there given named inputs: that line-bundle classes span the Frobenius-fixed part of the ℓ-adic H²(1) of a smooth projective scheme of dimension at most 2 over a finite field, and that every abelian variety over a global function field has a finite Tate–Shafarevich group and satisfies the rank and leading-coefficient formula (DivisorClassesOnSurfacesOverFiniteFields), together with the statements on zeros, rank and Ш of ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness. Its sparse minors and partition inequalities reach those goals through the roadmaps NoPatchRuleByDiagonalizationPartII, NoPatchRuleByDiagonalizationPartIII and NoPatchRuleByDiagonalizationPartIX, and no arithmetic statement is proved here.

A finite multigraph is (c, k)-minor-sparse when every minor H of its simplification has at most c(|V(H)| + k) edges. Equivalently, every family of disjoint connected vertex sets, read as a simple quotient graph in which two sets are adjacent when an edge joins them, has at most c(s + k) adjacent pairs, where s is the number of sets. This roadmap develops minor-sparse multigraphs, balanced vertex and edge separators relative to vertex weights, and partitions into connected pieces of bounded size.

The headline theorems:

- *Sparse classes.* Take H simple on t ≥ 3 vertices. A multigraph without an H minor is (2^(t−3), 0)-minor-sparse (Mader). A multigraph whose simplification has a rotation system of genus at most g is (3, 2g)-minor-sparse and has no K_h minor for h = 5 + ⌊√(12g)⌋.
- *Separators.* Let h ≥ 1, and let G be a multigraph on n vertices with no K_h minor.
  - For every vertex weight, G has a balanced vertex separator of at most h^(3/2)·n^(1/2) vertices (Alon–Seymour–Thomas).
  - If G has degrees at most Δ and no vertex weighs more than half the total, G has a balanced edge separator of at most Δ·h^(3/2)·n^(1/2) edges.
  - Let t ≥ 3. A simple graph with no K_t minor, maximum degree at most Δ and m edges has, for every vertex weight under which no vertex weighs more than half the total, a balanced edge separator of at most (t − 1)⌊√((t − 3)mΔ) + Δ⌋ edges (Joret–Lochet–Seweryn).
- *Partitions.* For integers c, a ≥ 1 and Δ ≥ 0 there is an explicit K such that every multigraph on n vertices with degrees at most Δ has a partition into connected parts of at most K vertices with a·(edges between parts) ≤ n + K·k, for every k ≥ 0 for which it is (c, k)-minor-sparse. It is built by merging rounds along heavy edges.
- *Division.* Take a class of multigraphs closed under induced subgraphs, reals β, γ ≥ 0 and ε > 0. If every member on s vertices has, for every vertex weight, a balanced vertex separator of at most β√s + γ vertices, then for every vertex weight at most (2 + √2)β·√(n/ε) + 2γ/ε vertices cut a member on n vertices into pieces of weight at most ε times the total. The same holds for edges when every member on s vertices has a balanced edge separator of at most β√s + γ edges for every weight under which no vertex weighs more than half the total, and the weight to be divided gives no vertex more than ε times the total.

Within Tau Ceti:

- Minors come from LaplacianSpectraAndSpanningTrees, and the multigraph vocabulary from GraphConnectivityAndFlows.
- Combinatorial maps come from PlanarMaps, together with the deletion and contraction of an edge of a map of any genus, on which closure of rotation genus under minors rests.
- The isoperimetric constant comes from ExpanderGraphs, and the strong product of graphs from LovaszThetaFunction.
- Tree decompositions and treewidth are developed here, as far as the edge separator theorem needs them.

## How to read the build

Layer 1 defines minor-sparsity through connected families of vertex sets, proves the minor form and the closure properties, and computes examples. Layers 2 and 3 produce minor-sparse classes: an excluded complete minor, and a bound on the genus of a rotation system. Layer 3 rests on deleting and contracting an edge of a combinatorial map, which PlanarMaps §1.8 states for maps of any genus. Layer 4 sets up weights, flaps, balanced vertex and edge separators and separations, and the passages between them. Layer 5 proves the separator theorem of Alon, Seymour and Thomas through havens. Layer 6 owns tree decompositions as far as Layer 7 needs them. Layer 7 gives edge separators at bounded degree: one bound by passing from vertex separators, and the sharper bound of Joret, Lochet and Seweryn through the treewidth of line graphs. Layers 8 and 9 merge the parts of a partition round by round and prove the partition theorem. Layer 10 iterates separators into a division into small pieces.

Layers 8–9 use only Layer 1, apart from the examples of 9.3, which use 2.1 and 3.4. Layer 10 uses only 4.1, apart from the instances of 10.3. So once Layer 1 stands, Layers 8–9 can be built alongside Layers 2–7.

A Check may quote another section of this roadmap, a later one included, as a test of the statement it accompanies. Such a quotation is no dependency, and the needs lines do not list it.

## Conventions

- **Multigraphs.** A multigraph is Mathlib's `Graph` on a vertex type V and an edge type E, with finite V(G) and E(G). Loops and parallel edges are allowed, as in GraphConnectivityAndFlows Conventions 2. Minor-sparsity quantifies over finite families of vertex sets only, so the consequence in 2.1, whose proof does not use the finiteness of G, is stated for every multigraph, finite or not.
  - n = |V(G)|.
  - G^s is the simplification `Graph.toSimpleGraph`, a simple graph on V(G). Its adjacency is u ≠ v and some edge links u and v.
  - A simple graph H is read as the multigraph `Graph.ofSimpleGraph` H.
  - Statements about simple graphs H on a type W assume `[Fintype W]` and decidable adjacency where the Mathlib definitions need them.
- **Counting edges.**
  - e(G) is the number of non-loop edges of G, with parallel edges counted separately. For a simple graph it is the number of edges.
  - deg(v) is Tau Ceti's `Graph.nonloopIncidenceCount`: loops do not count and parallel edges do. "Degrees at most Δ" bounds every deg(v).
  - For A ⊆ V(G), deg(A) is the number of edges with exactly one end in A, the size of Mathlib's `Graph.edgeCut` G A. Loops never lie in it.
  - For disjoint A and B, e(A, B) is the number of edges with one end in A and the other in B.
- **Subgraphs and connected sets.**
  - G[A] is `Graph.induce`, G − X is `Graph.deleteVerts` and G − F is `Graph.deleteEdges`, which keeps every vertex.
  - A ⊆ V(G) is *connected* when G[A] is connected (Tau Ceti's `Graph.Connected`). Connected sets are nonempty, and the notion depends only on G^s (`Graph.connected_iff_toSimpleGraph_connected`).
  - Components are those of GraphConnectivityAndFlows §1.1. An X-flap is the vertex set of a component of G − X.
- **Minors.**
  - For a simple graph H on a finite type W, G has an H minor when H is a minor of G^s, that is `G.toSimpleGraph.IsMinor H` in the sense of LaplacianSpectraAndSpanningTrees §11.3.
  - A minor model `MinorModel` there consists of pairwise disjoint connected branch sets indexed by W. Whenever two vertices of H are adjacent, an edge of G^s joins their branch sets.
  - The companion Lean file writes this relation `HasMinor` G^s H: the existence of such branch sets, field by field the `MinorModel` of LaplacianSpectraAndSpanningTrees §11.3, which owns it.
  - K_t is Mathlib's `completeGraph (Fin t)`.
- **Weights.**
  - A weight is w : V(G) → ℝ with w ≥ 0. For a vertex set A, w(A) = Σ_(v∈A) w(v), and W = w(V(G)) is the total (`totalWeight`).
  - In the Lean statements a weight is a nonnegative function on the vertex type V, of which only the values on V(G) matter.
  - The uniform weight is 1 at every vertex.
- **Numbers.**
  - c, k, β, γ, ε and r are reals, except that c is a natural number in 9.2 and 9.3.
  - C, Q, Δ, M, R, t, h and g are natural numbers.
  - √ is `Real.sqrt`, ⌊·⌋ and ⌈·⌉ are `Nat.floor` and `Nat.ceil`, and ln is `Real.log`.
- **Widths.** A tree decomposition has width at most k when every bag has at most k + 1 elements. This avoids natural-number subtraction: the edgeless graph and the empty graph have width 0.
- **The formal library.** OAI26lib, called the collection below, is the formal library of the repository openai/math at commit 25d68c0, folder `lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal/`. It is machine-written and unrefereed, and is cited by file and declaration name. It states the forms compared in 1.1 and Layers 8–9 for port maps, its multigraphs of degree at most 4, with fixed constants, and the sparsity class named in Scope and ownership. Every route below is written out from cited statements and earlier sections, and no statement rests on the library.
- **Routes.** The route given with a statement is complete from Mathlib, Tau Ceti, the cited roadmaps and earlier sections, with two exceptions. For [AKS] Lemma 2 and Theorem 1 in 2.2, and for [JLS] Theorem 1 in 7.4 with the parts of its proof stated in 7.2 and 7.3, the statement is exact and the route is an outline of the proof in the source named. The consequences of these theorems in 2.2, 7.5 and 10.3 have complete routes from them.
- **Formal statements.**
  - The companion Lean file states the headline theorems: 2.1 (Mader's bound and its consequence), 2.2 (the theorem of Alon, Krivelevich and Sudakov), 3.4, 5.3(a), 7.1, 7.4, 9.2, 10.2(a), (b) and the edge form of 10.2(c), with the definitions of 1.1, 3.1 and 4.1 that they use.
  - A roadmap file cannot import another, and LaplacianSpectraAndSpanningTrees' `MinorModel` is not in Tau Ceti at the pin. The file therefore restates the minor relation as `HasMinor`, with the conditions of §11.3 field by field: pairwise disjoint branch sets, each inducing a connected subgraph, joined by an edge wherever the minor has one. §11.3 remains its owner.
  - The file states the rotation genus of simple graphs, the case of 3.1 that 3.4 uses, on an `Equiv.Perm` of `SimpleGraph.Dart`, counting faces with Tau Ceti's `TauCeti.orbitCount`, so it needs no map carrier.
  - A class of multigraphs in 10.2 is a set of multigraphs on fixed vertex and edge types, closed under `Graph.induce`.

## Layer 1: Minor-sparse multigraphs

This layer defines the sparsity notion that the rest of the roadmap assumes or produces. The definition quantifies over vertex sets, not over minors. The layer proves the minor form and records the operations and examples that later layers use.

### 1.1 Connected families and minor-sparsity

Define, for a finite multigraph G:

- A *connected family* (`IsConnectedFamily`) is a finite set S of pairwise disjoint connected subsets of V(G). Its *quotient graph* G/S (`quotientGraph`) is the simple graph on S in which two members A ≠ B are adjacent when some edge of G has one end in A and the other in B. e(G/S) is its number of edges.
- For reals c and k, G is *(c, k)-minor-sparse* (`IsMinorSparse`) when e(G/S) ≤ c(|S| + k) for every connected family S.
- A *labelled partition* is a map p : V(G) → ι to a finite type of labels.
  - Its parts are the fibres P_i = p⁻¹(i), which may be empty.
  - p is *connected* when every nonempty part is a connected set.
  - p is *(c, k)-sparse* when every set T of labels has at most c(|T⁺| + k) pairs of distinct labels i, j ∈ T with an edge of G between P_i and P_j. Here T⁺ is the set of labels in T whose parts are nonempty.

Prove:

- *Labelled form.*
  - If G is (c, k)-minor-sparse, every connected labelled partition of G is (c, k)-sparse: the nonempty parts over T form a connected family.
  - Conversely, if every connected labelled partition is (c, k)-sparse, then G is (c, k)-minor-sparse. Label the members of a connected family by themselves and every other vertex by itself.
- *Simplification.*
  - G is (c, k)-minor-sparse iff `Graph.ofSimpleGraph` of G^s is, since connected sets and adjacency of sets are read in G^s.
  - The property is invariant under isomorphisms of multigraphs (`Graph.Iso`) and under isomorphisms of simplifications.
- *Monotonicity.* If 0 ≤ c ≤ c′ and 0 ≤ k ≤ k′, then (c, k)-minor-sparse implies (c′, k′)-minor-sparse.
- *Subgraphs.* A subgraph H ≤ G (Mathlib's order on `Graph`) of a (c, k)-minor-sparse multigraph is (c, k)-minor-sparse. A connected family of H is one of G, and its quotient in H is a subgraph of its quotient in G.

Locator: written here. The collection's form for port maps, with c = 100, is OAI26lib SeparatorSpec.lean (Map.Sparse).

*Needs:* Mathlib `Graph`, `Graph.toSimpleGraph`, `Graph.ofSimpleGraph`, `Graph.induce`; Tau Ceti `Graph.Connected`, `Graph.connected_iff_toSimpleGraph_connected`; GraphConnectivityAndFlows §1.1 (connectedness, components and isomorphisms of multigraphs).

**Checks.**

- *Multiplicity.* Take two vertices u, v joined by five parallel edges, with a loop at u.
  - The only connected family with two members is {{u}, {v}}, and its quotient has one edge. So the multigraph is (1/2, 0)-minor-sparse.
  - Counting the edges between members with multiplicity would give 5 > (1/2)·2 and reject it.
- *Subfamilies.* K₅ together with 100 isolated vertices is not (1, 0)-minor-sparse: the five singletons of K₅ have quotient K₅, and 10 > 5.
  - Quantifying only over families that cover V(G) would accept it. Every covering family has the 100 isolated singletons and at least one more member, so it has at least 101 members and at most 10 quotient edges.
- *Empty labels.* Label K₄ by four of six labels, and let T be all six.
  - With |T⁺| = 4, the six joined pairs exceed 1·(4 + 0), as they must, since K₄ is not (1, 0)-minor-sparse.
  - Counting all labels of T would weaken this one inequality to 6 ≤ 6. The predicate with |T| in place of |T⁺| still rejects K₄, through T⁺ itself (6 > 4); for c ≥ 0 the two predicates agree, since empty parts add no joined pair and |T⁺| ≤ |T|.

### 1.2 The minor form

Prove:

- *Minor form.* G is (c, k)-minor-sparse iff e(H) ≤ c(|W| + k) for every simple graph H on a finite type W that is a minor of G^s.
  - The quotient G/S is a minor of G^s whose branch sets are the members of S.
  - Conversely, the branch sets of a minor model of H form a connected family. Through the bijection of W with that family, H is a spanning subgraph of the quotient.
- *Closure under minors.* If G is (c, k)-minor-sparse and H is a minor of G^s, then `Graph.ofSimpleGraph H` is (c, k)-minor-sparse.
  - A minor of H is a minor of G^s (`IsMinor.trans`).
  - The simplification of `Graph.ofSimpleGraph H` is isomorphic to H (`Graph.toSimpleGraphOfSimpleGraphIso`).
- *Complete minors.* G has a K_t minor iff some connected family with t members has a complete quotient graph.

Locator: written here. The minor form is the classical definition; compare the K_t-models of [JLS] §2 (pp. 3–4).

*Needs:* 1.1; LaplacianSpectraAndSpanningTrees §11.3 (`MinorModel`, `IsMinor`, `IsMinor.of_injective`, `IsMinor.trans`); Mathlib `Graph.toSimpleGraphOfSimpleGraphIso`, `completeGraph`.

**Checks.**

- The 5-cycle has a K₃ minor, with branch sets {v₁}, {v₂} and {v₃, v₄, v₅}. K₃ has 3 ≤ 1·(3 + 0) edges, consistent with the 5-cycle being (1, 0)-minor-sparse (1.4).
- K₄ has no K₅ minor: no connected family of K₄ has five members.

### 1.3 Operations

Prove:

- *Disjoint unions.* Let G and G′ be multigraphs on the same vertex and edge types with disjoint vertex sets and disjoint edge sets. They are then compatible (`Graph.Compatible.of_disjoint_edgeSet`) and have the union `Graph.Compatible.union` of GraphConnectivityAndFlows §1.1. Disjoint vertex sets alone do not give compatibility: a shared edge name may link different ends in the two graphs. If G is (c, k)-minor-sparse and G′ is (c, k′)-minor-sparse, the union is (c, k + k′)-minor-sparse.
  - A connected set of the union lies on one side.
  - A family therefore splits into a family of G and a family of G′, and no member of one is joined to a member of the other.
- *Deleting vertices.* Let c, k ≥ 0 and X ⊆ V(G). If G − X is (c, k)-minor-sparse, then G is (c + |X|, k)-minor-sparse. The step for one vertex x:
  - The members avoiding x form a connected family of G − x.
  - The member containing x, if any, is joined to at most |S| − 1 others.
  - The count closes because c + k + 1 ≥ 0.
  - Then induct on |X|.

  In particular, for c, k ≥ 0, a multigraph obtained from a (c, k)-minor-sparse multigraph by adding one vertex, joined to some of its vertices, is (c + 1, k)-minor-sparse: this is the case |X| = 1.
- *Integer constants.* For k ≥ 0, (c, k)-minor-sparse implies (⌈c⌉, k)-minor-sparse. So nothing is lost by taking c a natural number in Layers 8–9.

Locator: written here.

*Needs:* 1.1; GraphConnectivityAndFlows §1.1 (`Graph.Compatible.union`); Mathlib `Graph.Compatible.of_disjoint_edgeSet`, `Graph.deleteVerts`.

**Checks.**

- *Constants add.* K₄ is (1, 2)-minor-sparse and not (1, k)-minor-sparse for k < 2:
  - its four singletons give 6 ≤ 4 + k;
  - smaller families of s members give s(s − 1)/2 ≤ s.

  Two disjoint copies of K₄ are (1, 4)-minor-sparse, and not (1, 2)-minor-sparse: the eight singletons span 12 > 8 + 2 pairs. So the constant k + k′ cannot be replaced by max(k, k′).
- *Shared edge names.* Let G have vertex set {0, 1} and one edge e linking 0 and 1, and let G′ have vertex set {2, 3} and the same edge e linking 2 and 3.
  - The vertex sets are disjoint, but e links 0 and 1 in G and not in G′, so the two are not compatible and have no union.
  - With distinct edge names the union is two disjoint edges. Each edge is (1/2, 0)-minor-sparse (1 ≤ (1/2)·2), and so is the union: its four singletons span 2 ≤ (1/2)·4 pairs.
- *Apex.* The wheel on six vertices is the 5-cycle plus a vertex adjacent to all five.
  - The 5-cycle is (1, 0)-minor-sparse (1.4), so the wheel is (2, 0)-minor-sparse. Its six singletons span 10 ≤ 12 pairs.
  - It is not (1, 0)-minor-sparse: 10 > 6.

### 1.4 Examples

Prove:

- *Every multigraph.* For c > 0, every G is (c, e(G^s)/c)-minor-sparse. Distinct quotient edges are witnessed by distinct edges of G^s, because the members are disjoint.
- *Forests.* If G^s is acyclic, G is (1, 0)-minor-sparse.
  - A cycle in a quotient G/S gives a K₃ minor of G^s (1.2), hence a cycle of G^s (LaplacianSpectraAndSpanningTrees §11.3). So G/S is acyclic.
  - A nonempty acyclic quotient has fewer edges than vertices (`SimpleGraph.IsAcyclic.ncard_edgeSet_add_one_le_card`, which assumes a nonempty vertex type). For the empty family S = ∅ the required inequality is 0 ≤ 0.
- *Cycles.* For n ≥ 3, the cycle `SimpleGraph.cycleGraph n` is (1, 0)-minor-sparse. A connected proper subset of a cycle is an arc, with at most two edges leaving it. So every quotient has maximum degree at most 2.
- *Complete graphs.* For n ≥ 1, Kₙ is (c, 0)-minor-sparse iff n − 1 ≤ 2c. A connected family of Kₙ with s ≤ n members has quotient K_s.

Locator: written here.

*Needs:* 1.1, 1.2; LaplacianSpectraAndSpanningTrees §11.3 (K₃ is a minor iff there is a cycle); Mathlib `SimpleGraph.IsAcyclic.ncard_edgeSet_add_one_le_card`, `SimpleGraph.cycleGraph`, `completeGraph`.

**Checks.**

- K₅ is (2, 0)-minor-sparse (4 ≤ 4), and K₆ is not: 15 > 2·6.
- K₄ minus an edge has 5 edges on 4 vertices, so it is not (1, 0)-minor-sparse, although each of its cycles is.
- The star K_(1,3) is (1, 0)-minor-sparse as a tree. The first item gives only (c, 3/c).

### Examples

Parallel edges and loops; complete graphs and the threshold n − 1 ≤ 2c; forests, cycles and wheels; disjoint unions of complete graphs, where the constants k add.

### Dependencies

1.1 uses Mathlib's multigraphs, Tau Ceti's connectedness and GraphConnectivityAndFlows §1.1. 1.2 uses 1.1 and LaplacianSpectraAndSpanningTrees §11.3. 1.3 uses 1.1 and the union of GraphConnectivityAndFlows §1.1. 1.4 uses 1.1, 1.2 and LaplacianSpectraAndSpanningTrees §11.3.

## Layer 2: Excluded complete minors

An excluded complete minor bounds the density of every minor, and so gives minor-sparsity with k = 0. This layer gives the exponential bound with a short route, and the order t√(ln t).

### 2.1 Mader's bound

Prove:

- *Density forces a complete minor* (`hasMinor_completeGraph_of_two_pow_mul_card_le`). For t ≥ 3, every finite simple graph with n ≥ 1 vertices and at least 2^(t−3)·n edges has a K_t minor. Equivalently, average degree at least 2^(t−2) forces one.
- *Consequence* (`isMinorSparse_of_not_hasMinor`). Let H be a simple graph on t ≥ 3 vertices. Every multigraph without an H minor, finite or not, is (2^(t−3), 0)-minor-sparse.
  - H is isomorphic to a subgraph of K_t, so a K_t minor gives an H minor (`IsMinor.of_injective`, `IsMinor.trans`).
  - Every quotient is a minor (1.2).

Route: induction on t.

- *Base, t = 3.* At least n edges force a cycle (`SimpleGraph.IsAcyclic.ncard_edgeSet_add_one_le_card`), hence a K₃ minor.
- *Step from t to t + 1.* Let G have at least 2^(t−2)·n edges.
  - Among the minors H′ of G with at least one vertex and at least 2^(t−2)|V(H′)| edges, choose one with |V(H′)| + e(H′) least. This is the minimality step of the proof of [AKS] Theorem 1.
  - H′ has an edge. Contracting an edge xy loses one vertex and 1 + τ edges, where τ is the number of common neighbours of x and y. The contraction is a minor, through the model with branch set {x, y} and singletons elsewhere. Minimality therefore forces τ ≥ 2^(t−2).
  - So for a non-isolated vertex v, the graph induced on the neighbourhood of v has minimum degree at least 2^(t−2), hence at least 2^(t−3) times as many edges as vertices.
  - The induction hypothesis gives a K_t minor in that graph. The branch set {v}, adjacent to all of it, extends the minor to K_(t+1).

Locator: [Diestel6Ch7] Proposition 7.2.1 (statement p. 185, proof pp. 185–186), stated there with average degree at least 2^(r−2). The minimality step is that of the proof of [AKS] Theorem 1 (p. 2).

*Needs:* 1.2; LaplacianSpectraAndSpanningTrees §11.3 (`MinorModel`, `IsMinor.of_injective`, `IsMinor.trans`, K₃ is a minor iff there is a cycle); Mathlib `SimpleGraph.IsAcyclic.ncard_edgeSet_add_one_le_card`, `SimpleGraph.induce`.

**Checks.**

- *t = 3 is sharp.* A tree on n vertices has n − 1 edges and no K₃ minor, so the threshold n cannot be lowered to n − 1. The n-cycle has n edges and a K₃ minor.
- *K_(t−1).* K_(t−1) has no K_t minor, having too few vertices, and its (t − 1)(t − 2)/2 edges are fewer than 2^(t−3)·(t − 1), since t − 2 < 2^(t−2), as the density bound requires. At t = 4, K₃ has 3 < 6 edges. A constant of at most (t − 2)/2 in place of 2^(t−3) would be refuted by K_(t−1).
- *t = 3 in the consequence.* The constant is (1, 0), the value 1.4 gives for forests. The multigraphs without a K₃ minor are exactly those whose simplification is a forest.
- *Average degree.* For t = 5, K₅ has 10 < 4·5 edges, so the density bound does not apply, though K₅ is its own K₅ minor. The bound is sufficient, not necessary.

### 2.2 The order t√(ln t)

Prove:

- *Lemma 2 of [AKS].* There is N₀ such that the following holds for N ≥ N₀. Let H be a graph with at least one vertex and at most N vertices, in which every vertex has degree at least N/6, and let s ≤ N/√(ln N). Let A₁, …, A_s be vertex sets of at most N·e^(−√(ln N)/3) vertices each. Then some set B of at most 3.1√(ln N) vertices satisfies:
  - B dominates all but at most N·e^(−√(ln N)/3) vertices;
  - B meets the complement of every A_j;
  - B induces at most six components.
- *[AKS] Theorem 1* (`exists_hasMinor_completeGraph_of_density`). There is d₀ such that, for every integer d ≥ d₀, every finite simple graph with n ≥ 1 vertices and at least d·n edges has a K_s minor for every natural s ≤ d/(10√(ln d)).
- *Consequence.* There is t₀ ≥ 3 such that, for every integer t ≥ t₀:
  - every finite simple graph with n ≥ 1 vertices and no K_t minor has fewer than ⌈20t√(ln t)⌉·n edges;
  - every multigraph without a K_t minor is (⌈20t√(ln t)⌉, 0)-minor-sparse.

Route:

- *Lemma 2.* Choose about 3.1√(ln N) vertices uniformly and independently with repetition, under the uniform measure on tuples (`ProbabilityTheory.uniformOn`).
  - Domination holds with probability more than 1/2, by 1 − x ≤ e^(−x) (`Real.one_sub_le_exp_neg`) and Markov's inequality (`MeasureTheory.mul_meas_ge_le_integral_of_nonneg`).
  - B lies in no A_j, by a union bound (`MeasureTheory.measure_biUnion_finset_le`).
  - Each chosen vertex has at least a seventh of the other choices as neighbours, by Hoeffding's inequality for the independent coordinates (`ProbabilityTheory.iIndepFun_pi`, `ProbabilityTheory.hasSubgaussianMGF_of_mem_Icc`, `ProbabilityTheory.HasSubgaussianMGF.measure_sum_ge_le_of_iIndepFun`).
  - With high probability there are no repetitions.
  - So every component of the chosen set has more than a seventh of its vertices, and there are at most six components.
- *Theorem 1.* Take the minimal minor of 2.1 with d in place of 2^(t−2). It has exactly d times as many edges as vertices, so some vertex has degree at most 2d. Let H be the graph on its neighbourhood, which has at most 2d vertices and minimum degree at least d.
  - Either deleting fewer than d/3 vertices never disconnects H, or a split gives a side A of at most d vertices in which any two vertices have at least d/3 common neighbours.
  - In that well-connected graph, d/(10√(ln d)) rounds each choose a connected branch set B_i. The graph left after removing the earlier branch sets stays connected, so it has a vertex, and its degrees exceed d/3 = N/6 for N = 2d. Each round applies Lemma 2 to it with the sets of non-neighbours of the earlier branch sets, then connects the at most six components of B_i through at most 65 further vertices, using paths in a graph of diameter at most 14.
- *Consequence.* For t ≥ 3, d = ⌈20t√(ln t)⌉ satisfies d ≤ t⁴. For t ≥ 4, d ≤ 20t√(ln t) + 1 ≤ 21·t^(3/2) ≤ t⁴, since ln t ≤ t and 21 ≤ 4^(5/2) = 32; at t = 3, d = 63 ≤ 81. So ln d ≤ 4 ln t, and d/(10√(ln d)) ≥ 2t√(ln t / ln d) ≥ t. Take t₀ ≥ 3 with ⌈20t₀√(ln t₀)⌉ ≥ d₀; d increases with t.
  - A simple graph with n ≥ 1 vertices and at least d·n edges has a K_t minor by Theorem 1, so a graph without one has fewer.
  - Every quotient with s ≥ 1 members is a minor of G^s (1.2), so by transitivity it has no K_t minor, and it has fewer than d·s edges. The empty family has none.

Locator: [AKS] Theorem 1 (p. 1), Lemma 2 (pp. 1–2), and the proof of Theorem 1 (pp. 2–3). The route of Lemma 2 and Theorem 1 is an outline of those proofs; that of the consequence is complete.

*Needs:* 1.2, 2.1; LaplacianSpectraAndSpanningTrees §11.3 (`IsMinor.trans`); Mathlib `ProbabilityTheory.uniformOn`, `ProbabilityTheory.iIndepFun_pi`, `ProbabilityTheory.hasSubgaussianMGF_of_mem_Icc`, `ProbabilityTheory.HasSubgaussianMGF.measure_sum_ge_le_of_iIndepFun`, `MeasureTheory.mul_meas_ge_le_integral_of_nonneg`, `MeasureTheory.measure_biUnion_finset_le`, `Real.one_sub_le_exp_neg`.

**Checks.**

- *The consequence's arithmetic.* For t = 3, 4, 5, 10, 100 and 10⁵, d = ⌈20t√(ln t)⌉ satisfies d ≤ t⁴ and d/(10√(ln d)) ≥ t. At t = 3, d = 63 and the ratio is 3.095.
- *Comparison with 2.1.* At t = 10, 2.1 gives 2⁷ = 128 and this section gives ⌈200√(ln 10)⌉ = 304. For small t the exponential bound is better. The restriction t ≥ t₀ comes from [AKS] Theorem 1, which holds only for d ≥ d₀.
- *The strict form needs n ≥ 1.* The graph with no vertex has no K_t minor and 0 edges, and 0 < d·0 fails. The minor-sparse form has no such exception: for the empty family it asks only 0 ≤ 0.
- *Lemma 2 needs a vertex.* Take H with no vertex, s = 1 and A₁ = ∅. The degree condition holds vacuously and every size bound holds, but the only candidate B = ∅ does not meet the complement of A₁, which is empty. With a vertex, the degree condition gives H more than N/6 vertices, which is what bounds the chance that B lies in some A_j. For s = 0 the graph with no vertex is no counterexample: B = ∅ satisfies every conclusion.

### Examples

Trees against cycles at t = 3; complete graphs, which meet neither bound; the arithmetic of d = ⌈20t√(ln t)⌉.

### Dependencies

2.1 uses 1.2 and LaplacianSpectraAndSpanningTrees §11.3. 2.2 uses 1.2, 2.1, LaplacianSpectraAndSpanningTrees §11.3 and Mathlib's probability theory.

## Layer 3: Rotation genus

The genus of a graph is defined combinatorially, by rotation systems on its darts read as PlanarMaps combinatorial maps. This layer proves Euler's edge bound and closure under minors, and so places graphs of bounded rotation genus among the minor-sparse multigraphs. Drawings in surfaces are not used. Closure under minors rests on deleting and contracting an edge of a combinatorial map, with the total genus of a map that need not be connected. These belong with combinatorial maps, for maps of any genus, and PlanarMaps states them in its §1.8, at the end of its Layer 1, which 3.1 and 3.3 cite.

### 3.1 Rotation systems and rotation genus

Define, for a finite loopless multigraph G:

- The *darts* of G are the pairs (e, x) of an edge e and an end x of e (Mathlib `Graph.Inc`), two for each edge. The dart (e, x) starts at x, and its reversal α(e, x) is the dart of e at its other end; α is a fixed-point-free involution.
- A *rotation system* of G is a permutation σ of the darts such that:
  - σ(d) starts where d starts;
  - any two darts at a common vertex lie in one cycle of σ (`Equiv.Perm.SameCycle`).

  So the cycles of σ are exactly the sets of darts at the non-isolated vertices. The darts with σ and α then form a PlanarMaps `CombinatorialMap`, written M_σ. Its face permutation `facePerm` is σα.
- F(σ) is the number of cycles of σα, counted by Tau Ceti's `TauCeti.orbitCount`, plus the number of isolated vertices of G.
- With c(G) the number of components of G (`Graph.componentCount`, in which an isolated vertex is a component), put 2Γ(σ) = 2c(G) − n + e(G) − F(σ), an integer.
- G has *rotation genus at most g* when some rotation system has 2Γ(σ) ≤ 2g.
- *Simple graphs.* A simple graph H is read as the multigraph `Graph.ofSimpleGraph` H. Its darts are Mathlib's `SimpleGraph.Dart`: the dart of the edge uv at u is the dart (u, v), and α is `SimpleGraph.Dart.symm`, as a permutation `dartReversal`. So a rotation system of H is a permutation of `SimpleGraph.Dart` H with the two properties above (`IsRotationSystem`). For it, 2Γ(σ) is `twiceRotationGenus`, counting the components with Mathlib's `SimpleGraph.ConnectedComponent`, and H has rotation genus at most g when `HasRotationGenusLE` holds.
- A multigraph with loops has rotation genus at most g when its simplification has.

Prove:

- *Existence.* Every finite loopless multigraph has a rotation system: cycle the darts at each vertex in any order.
- *The genus of the map.* 2Γ(σ) is twice the total genus γ(M_σ) of PlanarMaps §1.8, the number of components of M_σ minus half its Euler characteristic.
  - The vertices of M_σ are the non-isolated vertices of G, and its edges are the edges of G: the `multigraph` of M_σ is G without its isolated vertices.
  - Its components, the orbits of the group generated by σ and α, are the components of G with an edge.
  - Its faces are the cycles of σα.

  Hence Γ(σ) is a natural number, the sum of the genera of the components of M_σ. For connected G with an edge, Γ(σ) is PlanarMaps' `genus` of M_σ.
- *Rotation genus 0.* G has rotation genus 0 iff some rotation system σ has n − e(G) + F(σ) = 2c(G). For a given σ this equality holds iff every component of M_σ, read as a map on its own darts, has Euler characteristic 2, that is, is planar in the sense of PlanarMaps §1.2: an isolated vertex contributes 1 − 0 + 1 = 2 to the left side, and each other component at most 2.
- *Simplification.* G has rotation genus at most g iff its simplification G^s has.
  - Deleting an edge with the same ends as another edge does not raise the total genus (PlanarMaps §1.8). Deleting such edges until one edge joins each adjacent pair leaves a copy of `Graph.ofSimpleGraph` G^s.
  - Conversely, add the edges back one at a time. A new edge e′ with the same ends as an edge e = {d, αd} gets its dart at the start of d placed right after d in the rotation, and its dart at the start of αd right before αd. The face through αd now passes through the new dart at that end instead, and αd with the new dart at the start of d forms a new face of degree 2. So F(σ) and e(G) rise by one each, and Γ is unchanged.
- *Transport.* An isomorphism of loopless multigraphs (`Graph.Iso`), in particular one of simple graphs, carries rotation systems to rotation systems with the same Γ. So rotation genus at most g is invariant, and monotone in g.

Locator: written here, on the carrier of PlanarMaps. The genus of a map is PlanarMaps §1.2.

For loopless multigraphs, rotation genus 0 is planarity defined by plane maps: a rotation system whose Euler characteristic, with one face counted for each isolated vertex, is twice the number of components. At g = 0, the connected bound of 3.2, the closure of 3.3 and the excluded K₅ of 3.4 are the planar edge bound e ≤ 3n − 6 for connected simple graphs on n ≥ 3 vertices, the closure of planarity under minors and the non-planarity of K₅, and 3.4 gives that planar multigraphs are (3, 0)-minor-sparse. Minors are also defined as contractions of subgraphs. For finite simple graphs this is the relation of 1.2: the fibres of such a contraction are disjoint connected branch sets, and conversely, deleting the vertices outside the branch sets of a model and every edge joining two branch sets whose vertices of the minor are not adjacent, then contracting each branch set, gives the minor. So closure of planarity under minors of either kind is 3.3 at g = 0. This is a comparison only: planarity by drawings in surfaces is not used.

*Needs:* PlanarMaps §§1.1, 1.2 and 1.8; GraphConnectivityAndFlows §1.1 (`Graph.componentCount`, `Graph.Iso`); Mathlib `Graph.Inc`, `Graph.ofSimpleGraph`, `SimpleGraph.Dart`, `SimpleGraph.Dart.symm`, `SimpleGraph.ConnectedComponent`, `Equiv.Perm.SameCycle`; Tau Ceti `TauCeti.orbitCount`.

**Checks.**

- *Enumeration.* The distributions of Γ over all rotation systems, computed:

  | graph | rotation systems | Γ = 0 | Γ = 1 | Γ = 2 | Γ = 3 |
  |---|---|---|---|---|---|
  | K₄ | 16 | 2 | 14 | 0 | 0 |
  | K₃,₃ | 64 | 0 | 40 | 24 | 0 |
  | K₅ | 7776 | 0 | 462 | 4974 | 2340 |

  So K₄ has rotation genus 0, and K₃,₃ and K₅ have rotation genus 1.
- *Isolated vertices.* The edgeless graph on n vertices has F = n and Γ = 0. Counting only the cycles of σα would give 2Γ = n.
- *Twice the components, not 2.* Two isolated vertices have n = 2, e = 0, F = 2 and c = 2. So n − e + F = 4 = 2c and Γ = 0: the graph has rotation genus 0 and is planar in the sense of the comparison above. A plane-map condition asking for Euler characteristic 2 would reject it.
- *One cycle per vertex.* On the star K_(1,3), the identity permutation of the darts keeps start vertices but is not a rotation system: it would give 2c − n + e − F = 2 − 4 + 3 − 3 = −2. Each of the two rotation systems has one face and Γ = 0.
- *One edge.* K₂ has one rotation system, the identity, with one face: 2 − 2 + 1 − 1 = 0.
- *Parallel edges.* Join two vertices by three edges. Of the four rotation systems, the two with the same cyclic order of the edges at both ends have one face and 2Γ = 2 − 2 + 3 − 1 = 2; the two with opposite orders have three faces and Γ = 0 (computed). So Γ(σ) is not determined by the simplification K₂, whose one rotation system has Γ = 0, while the rotation genus, 0, agrees with that of K₂.

### 3.2 Euler's edge bound

Let H be a finite simple graph with n vertices, σ a rotation system of H and M_σ its map (3.1). Prove:

- *Short faces.*
  - No face of M_σ has degree 1, because H has no loops.
  - A face of degree 2 is the single face of a component that is one edge.
  - A face of degree 3 runs around a triangle.
- *Connected graphs.* For connected H with n ≥ 3 and every rotation system σ, e(H) ≤ 3n − 6 + 6Γ(σ). If H also has no triangle, e(H) ≤ 2n − 4 + 4Γ(σ).
- *All graphs.* For every H and σ, e(H) ≤ 3n + 6Γ(σ). So rotation genus at most g gives e(H) ≤ 3(n + 2g).

Route: the face degrees sum to the number of darts, 2e(H) (PlanarMaps §1.1).

- Let c₁ be the number of isolated vertices and c₂ the number of components that are one edge. Then 3(F(σ) − c₁ − c₂) + 2c₂ ≤ 2e(H).
- Substituting into 2Γ(σ) gives e(H) ≤ 3n − 6c(H) + 6Γ(σ) + c₂ + 3c₁ ≤ 3n + 6Γ(σ).
- In the connected case c₁ = c₂ = 0 and c(H) = 1.
- Without triangles, every face has degree at least 4.

Locator: written here.

*Needs:* 3.1; PlanarMaps §1.1 (the face degrees sum to the number of darts).

**Checks.**

- K₄ meets the connected bound with equality at Γ = 0: 6 = 3·4 − 6.
- K₅ has 10 > 9 = 3·5 − 6 edges, so it has no rotation system with Γ = 0.
- K₃,₃ passes the general bound (9 ≤ 12) but fails the triangle-free one (9 > 8 = 2·6 − 4), so it has none either. Both agree with the enumeration of 3.1.
- n ≥ 3 is needed in the connected bound: K₂ has 1 > 3·2 − 6 edges. The general bound allows it: 1 ≤ 6.
- *Simple graphs only.* Join two vertices by seven parallel edges, with opposite cyclic orders at the two ends. As for three edges in 3.1, this rotation system has seven faces of degree 2, so 2Γ = 2 − 2 + 7 − 7 = 0, yet 7 > 3·2. Neither bound holds for loopless multigraphs, and there a face of degree 2 need not be the face of a single edge.

### 3.3 Minors

Prove: if H has rotation genus at most g and H′ is a minor of H (`IsMinor`), then H′ has rotation genus at most g.

Route: by LaplacianSpectraAndSpanningTrees §11.3 (minors in steps), it suffices to treat three steps, with transport along isomorphisms (3.1).

- *Deleting an isolated vertex* lowers c, n and F by one each and keeps Γ.
- *Deleting an edge.* The first-return rotation of the deletion of PlanarMaps §1.8 is a rotation system of H minus the edge, and γ does not increase.
- *Contracting an edge xy.* The contraction of PlanarMaps §1.8 gives a map with the same γ. Its underlying multigraph is the contraction with parallel edges, one pair for each common neighbour of x and y.
  - Deleting one edge of each parallel pair does not increase γ.
  - The darts of the resulting map correspond to the darts of the simple contraction, and the rotation transports to a rotation system of it.
  - If x and y both have degree 1, the contraction leaves an isolated vertex, and the identity 2Γ = 2γ of 3.1 still holds.

Locator: written here.

*Needs:* 3.1; PlanarMaps §1.8; LaplacianSpectraAndSpanningTrees §11.3 (minors in steps).

**Checks.**

- *Contraction lowers the genus.* Contracting one edge of K₃,₃ (rotation genus 1) gives K₅ minus two disjoint edges. By enumeration, 2 of its 96 rotation systems have Γ = 0, so it has rotation genus 0.
- The 5-cycle contracts to K₃, and both have rotation genus 0.

### 3.4 Sparse minors from rotation genus

Prove `isMinorSparse_of_hasRotationGenusLE`, for a finite multigraph G:

- *Sparsity.* If G^s has rotation genus at most g, then G is (3, 2g)-minor-sparse: every quotient is a minor (1.2), with rotation genus at most g (3.3) and at most 3(|S| + 2g) edges (3.2). By the simplification item of 3.1, G^s has rotation genus at most g exactly when G has, so the same holds for every multigraph of rotation genus at most g.
- *Excluded complete minors.* Such a G has no K_h minor for h ≥ 3 with (h − 3)(h − 4) > 12g, in particular for h = 5 + ⌊√(12g)⌋.
  - A K_h minor would give rotation genus at most g to K_h, and the connected bound of 3.2 would give h(h − 1)/2 ≤ 3h − 6 + 6g.
  - For h = 5 + ⌊√(12g)⌋, (h − 3)(h − 4) > (⌊√(12g)⌋ + 1)² > 12g.
- *Rotation genus 0.* G is (3, 0)-minor-sparse and has neither a K₅ nor a K₃,₃ minor (3.2, 3.3).

Locator: written here.

*Needs:* 1.2, 3.1, 3.2, 3.3.

**Checks.**

- *Excluded orders.*
  - g = 0 gives h = 5.
  - g = 1 gives h = 5 + 3 = 8, with 5·4 = 20 > 12. At h = 7, 4·3 = 12 is not more than 12, so K₇ is not excluded; it meets the connected bound with equality, 21 = 3·7 − 6 + 6.
  - g = 2 gives ⌊√24⌋ = 4 and h = 9, with 30 > 24.
- *Not comparable constant by constant.* K₅ is (2, 0)-minor-sparse (1.4) and has rotation genus 1, where this section gives only (3, 2).

### Examples

K₄, K₅ and K₃,₃ with their genus distributions; edgeless graphs, stars, single edges and three parallel edges for the conventions; the contraction of K₃,₃ to a graph of rotation genus 0; the excluded orders for g = 0, 1, 2.

### Dependencies

3.1 uses PlanarMaps §§1.1, 1.2 and 1.8, GraphConnectivityAndFlows §1.1, Mathlib's incidences and darts and Tau Ceti's orbit count. 3.2 uses 3.1 and PlanarMaps §1.1. 3.3 uses 3.1, PlanarMaps §1.8 and LaplacianSpectraAndSpanningTrees §11.3. 3.4 uses 1.2, 3.1, 3.2 and 3.3.

## Layer 4: Balanced separators

Separators here are balanced with respect to a vertex weight, not taken between terminals. This layer sets up the notions, passes between vertex separators, edge separators and separations, and records the two examples that govern edge separators: stars and the isoperimetric constant.

### 4.1 Weights, flaps and balanced separators

Define, for a finite multigraph G and a weight w with total W:

- For a real a, X ⊆ V(G) *leaves flaps of weight at most a* (`FlapsWeighAtMost`) when every X-flap A has w(A) ≤ a, and F ⊆ E(G) *leaves components of weight at most a* (`ComponentsWeighAtMost`) when every component of G − F weighs at most a. The components are read in the simplifications of G − X and G − F.
- X is a *w-balanced vertex separator* when it leaves flaps of weight at most W/2, and F is a *w-balanced edge separator* when it leaves components of weight at most W/2. Layer 10 uses the thresholds εW.
- A *separation* is a pair (A, B) of vertex sets with A ∪ B = V(G) and no edge between A ∖ B and B ∖ A. Its order is |A ∩ B|.

Prove:

- *Simplification.* The X-flaps of G and of `Graph.ofSimpleGraph` of G^s coincide (`Graph.toSimpleGraphDeleteVertsIso`, `Graph.toSimpleGraph_reachable_iff`). So balanced vertex separators depend only on G^s.
- *Monotonicity.* If X ⊆ Y ⊆ V(G) and X is w-balanced, so is Y, since each Y-flap lies in an X-flap. Likewise for F ⊆ F′ ⊆ E(G).
- *Degenerate cases.*
  - V(G) is always a w-balanced vertex separator.
  - ∅ is one iff every component weighs at most W/2.
  - E(G) is a w-balanced edge separator iff every vertex weighs at most W/2.
- *Scaling.* Both notions are unchanged when w is multiplied by a positive constant.
- *Weighted centroid.* For a finite tree T and a weight on its vertices, some vertex x leaves only components of T − x of weight at most W/2.
  - From any vertex, step into the unique flap heavier than W/2, if there is one.
  - The heavy flap at the new vertex, if any, is a proper subset of the old one, so the walk stops.
  - For a forest, ∅ or a single vertex is a balanced vertex separator.

Locator: flaps as in [AST] §1. The centroid is the choice of node in the proof of [JLS] Theorem 1 (p. 8).

*Needs:* GraphConnectivityAndFlows §§1.1 and 1.2 (components, `Graph.componentCount`, deletion of edges); Mathlib `Graph.deleteVerts`, `Graph.deleteEdges`, `SimpleGraph.IsTree`; Tau Ceti `Graph.toSimpleGraphDeleteVertsIso`, `Graph.toSimpleGraph_reachable_iff`.

**Checks.**

- *The vertex matters.* Take the single edge uv with w(u) = 1 and w(v) = 0.
  - {u} is a balanced vertex separator, since its flap {v} weighs 0.
  - {v} is not, since its flap {u} weighs 1 > 1/2.
  - No balanced edge separator exists, since u lies in a component of weight 1 whatever is deleted.
- *Centroid.* On the path with five vertices and the uniform weight, the middle vertex leaves flaps of 2 ≤ 5/2 vertices. Its neighbour leaves a flap of 3 > 5/2.

### 4.2 Passages between vertex separators, edge separators and separations

Prove:

- *(a) Vertex to edge.* Let X be a w-balanced vertex separator with w(x) ≤ W/2 for every x ∈ X. The non-loop edges with an end in X form a w-balanced edge separator with at most Σ_(x∈X) deg(x) edges. With degrees at most Δ, that is at most Δ|X| edges. The components of G − F are the singletons {x} for x ∈ X and subsets of X-flaps.
- *(b) Edge to vertex.* Let F be a w-balanced edge separator and X ⊆ V(G) a set meeting an end of every non-loop edge of F. Then X is a w-balanced vertex separator. In particular some w-balanced vertex separator has at most |F| vertices.
- *(c) Separations.* Suppose every X-flap weighs at most 2W/3. Then there is a separation (A, B) with A ∩ B = X and w(A ∖ B), w(B ∖ A) ≤ 2W/3.
  - Take a single flap of weight at least W/3 if there is one. Otherwise add flaps until their total reaches W/3 or all flaps have been used; in the second case all flaps lie on one side and none on the other.
  - Conversely, if a separation (A, B) has w(A ∖ B), w(B ∖ A) ≤ 2W/3, every (A ∩ B)-flap weighs at most 2W/3.

Locator: (c) is the remark after [AST] Theorem 1.2. (a) and (b) are written here; compare the introduction of [JLS] (p. 1).

*Needs:* 4.1; Tau Ceti `Graph.nonloopIncidenceCount`.

**Checks.**

- *(a) needs w(x) ≤ W/2.* In the single-edge example of 4.1, {u} is a balanced vertex separator, but no balanced edge separator exists.
- *(c) differs from balance at W/2.* Take K₃ with the uniform weight.
  - X = ∅ fails, since its one flap weighs 3 > 2.
  - X = {a} gives the separation ({a, b, c}, {a}), with weights 2 ≤ 2 and 0.
  - {a} is not balanced at W/2, since its flap {b, c} weighs 2 > 3/2.

### 4.3 Stars and the isoperimetric constant

Prove:

- *Stars.* Let n ≥ 2 and take the uniform weight. The centre of the star K_(1,n−1) is a balanced vertex separator. The least balanced edge separator has ⌈n/2⌉ edges, since the component of the centre keeps every leaf whose edge stays. So an edge separator has no bound in terms of vertex separators alone, without a bound on degrees.
- *Isoperimetric bound.* Let H be a simple graph on n ≥ 2 vertices and F a balanced edge separator for the uniform weight. Then i(H) ≤ 3|F|/n, where i(H) is the isoperimetric constant `SimpleGraph.isoperimetricConstant` H of ExpanderGraphs §1.1. ExpanderGraphs writes it h(H); here h counts the vertices of an excluded complete minor.
  - The components of H − F have at most n/2 vertices.
  - A union S of them, or its complement, has between n/3 and n/2 vertices.
  - Its edge boundary lies in F, and `SimpleGraph.isoperimetricConstant_le` applies.

Locator: the star is in the introduction of [JLS] (p. 1). The isoperimetric bound is the proof of [JLS] Corollary 4 (p. 3).

*Needs:* 4.1; ExpanderGraphs §1.1 (`SimpleGraph.isoperimetricConstant`, `SimpleGraph.isoperimetricConstant_le`).

**Checks.**

- *K_(1,3).* The least balanced edge separator has ⌈4/2⌉ = 2 edges. i(K_(1,3)) = 1 ≤ 3·2/4.
- *K₄.* The least balanced edge separator has 4 edges, splitting the vertices two and two. i(K₄) = 2 ≤ 3·4/4.

### Examples

A single weighted edge; paths and stars with uniform weights; K₃ for separations against balance at W/2; K_(1,3) and K₄ against the isoperimetric constant.

### Dependencies

4.1 uses GraphConnectivityAndFlows §§1.1–1.2 and Mathlib's deletions. 4.2 uses 4.1. 4.3 uses 4.1 and ExpanderGraphs §1.1.

## Layer 5: The separator theorem

An excluded complete minor forces small balanced vertex separators. The route goes through havens: if no small set is balanced, the heavy flaps form a haven, and a haven of large order builds a complete minor branch set by branch set.

### 5.1 Small connected sets meeting given sets

Prove: let A₁, …, A_k ⊆ V(G) with k ≥ 1, and let r ≥ 1 be real. Then one of the following holds:

- some connected set U with |U| ≤ r meets every A_i;
- some Z ⊆ V(G) with |Z| ≤ (k − 1)n/r has no Z-flap meeting all of A₁, …, A_k.

For k ≥ 2 the same holds for every real r > 0: when r < 1, Z = V(G) has no flaps and |Z| = n ≤ (k − 1)n/r.

Route: for k = 1, a vertex of A₁ or Z = ∅ works. For k ≥ 2, stack k − 1 copies of G^s, joining each vertex of A_i in copy i − 1 to its counterpart in copy i. For a vertex u of the stacked graph, let d(u) be the number of vertices of a shortest path from the copy of A₁ in the first copy to u: one more than the least extended distance `SimpleGraph.edist` from a vertex of that copy, and ∞ when there is no such path (`SimpleGraph.edist_eq_top_of_not_reachable`, and the infimum of the empty set).

- If d(u) ≤ r for some u in the copy of A_k in the last copy, a shortest path (`SimpleGraph.exists_walk_of_edist_eq_coe`) projects to a connected set of at most r vertices meeting every A_i.
- Otherwise d > r on that copy, unreachable vertices included. The layers {d = j} for 1 ≤ j ≤ ⌈r⌉ are disjoint, so one of them has at most (k − 1)n/r vertices, and every path from the first copy of A₁ to the last copy of A_k meets it. Its projection Z meets every path that a Z-flap meeting all the A_i would provide.

Locator: [AST] Lemma 2.1 and its proof, where the connected set is a tree.

*Needs:* 4.1; Mathlib `SimpleGraph.edist`, `SimpleGraph.edist_eq_top_of_not_reachable`, `SimpleGraph.exists_walk_of_edist_eq_coe`, `SimpleGraph.Walk`.

**Checks.**

- *k = 1.* A single vertex of A₁ works, if A₁ is nonempty. Otherwise Z = ∅ works, since no flap meets A₁.
- *Paths.* On the path with n ≥ 2 vertices, let A₁ and A₂ be its two ends, and 1 ≤ r < n.
  - No connected set of at most r vertices meets both.
  - Z = A₁ leaves no flap meeting both, and 1 ≤ n/r.
- *Unreachable sets.* Let G be two isolated vertices u and v, with A₁ = {u}, A₂ = {v}, k = 2 and r = 1.
  - No connected set meets both. Z = ∅ works: its flaps {u} and {v} each miss one of the sets, and 0 ≤ 1·2/1.
  - In the route d(v) = ∞ > r. The truncated distance `SimpleGraph.dist`, which is 0 between unreachable vertices, would put v within reach and give a connecting set that does not exist.

### 5.2 Havens and complete minors

Define:

- A *haven of order κ*, for a real κ, assigns to each X ⊆ V(G) with |X| ≤ κ an X-flap β(X), such that β(Y) ⊆ β(X) whenever X ⊆ Y and |Y| ≤ κ.
- A *covey* is a finite set of pairwise disjoint connected sets, any two joined by an edge. A covey with h members is a connected family with complete quotient, hence a K_h minor (1.2).

Prove: for h ≥ 1, if G has a haven of order h^(3/2)·n^(1/2), then G has a K_h minor.

Route: choose X and a covey 𝒞 with at most h members such that:

- X lies in the union of 𝒞;
- each member meets X in at most √(hn) vertices;
- no member meets β(X);
- subject to these, |𝒞| + 2(|β(X)| + |X ∪ β(X)|) is least.

Suppose |𝒞| = k < h. If k = 0, any single vertex of β(X) is a connected set T as in the first case below. If k ≥ 1, apply 5.1 in G[β(X)] with r = √(hn) ≥ 1 to the sets A_i of vertices of β(X) adjacent to the i-th member.

The orders fit: |X| ≤ k√(hn), and |T| ≤ √(hn) or |Z| ≤ (k − 1)n/√(hn) ≤ √(hn), so X ∪ T and X ∪ Z have at most h^(3/2)·n^(1/2) vertices.

- *A small connected set T.* Adding T to 𝒞 and to X lowers the quantity.
- *A small Z.* Put Y = X ∪ Z. The flap β(Y) lies in β(X) and is a Z-flap of G[β(X)], so it misses some A_i. Enlarge the i-th member to a maximal connected set avoiding β(Y) and the other members. Replace X by the vertices of Z in the enlarged member together with the vertices of X outside the i-th member.
  - Either the quantity drops, or X does not meet the i-th member.
  - In the second case, dropping that member lowers the quantity.

Either way minimality is contradicted, so |𝒞| = h.

Locator: [AST] Theorem 1.5 and its proof in §3.

*Needs:* 1.2, 5.1.

**Checks.**

- *h = 1.* A haven of order n^(1/2) ≥ 0 needs an ∅-flap, so n ≥ 1, and K₁ is a minor.
- *Edgeless graphs.* An edgeless graph has no haven of order 1.
  - β({u}), for u the vertex of β(∅), would have to be a {u}-flap inside {u}.
  - Consistently, an edgeless graph has no K₂ minor.

### 5.3 The separator theorem

Prove: let h ≥ 1, and let G be a multigraph on n vertices with no K_h minor. For every weight w:

- *(a)* some w-balanced vertex separator has at most h^(3/2)·n^(1/2) vertices (`exists_balanced_vertex_separator`);
- *(b)* some separation (A, B) of order at most h^(3/2)·n^(1/2) has w(A ∖ B), w(B ∖ A) ≤ 2W/3;
- *(c)* (a) and (b) hold when G has no H minor, for any simple H on h vertices.

Route:

- *(a)* If no such separator exists, each X with |X| ≤ h^(3/2)·n^(1/2) has exactly one flap heavier than W/2. These flaps form a haven: a heavy Y-flap is a connected set avoiding X, so it lies in an X-flap, which is then heavy. Apply 5.2.
- *(b)* follows from (a) by 4.2(c).
- *(c)* H is a subgraph of K_h.

Flaps and minors are read in G^s (4.1), which gives the multigraph form.

Locator: [AST] Proposition 1.3 and Theorem 1.2, with the reduction to havens in §1.

*Needs:* 1.2, 4.1, 4.2, 5.2; LaplacianSpectraAndSpanningTrees §11.3 (`IsMinor.of_injective`, `IsMinor.trans`).

**Checks.**

- *h = 1.* No K₁ minor means n = 0, and X = ∅ works.
- *h = 2.* No K₂ minor means no non-loop edge, so the flaps of ∅ are single vertices. X = ∅ or a heaviest vertex works, and 1 ≤ 2^(3/2)·n^(1/2) for n ≥ 1.
- *Complete graphs.* Kₙ has no K_(n+1) minor. Under the uniform weight, every balanced vertex separator has at least ⌈n/2⌉ vertices, below the bound (n + 1)^(3/2)·n^(1/2).
- *Rotation genus 0* (h = 5): the bound is 5^(3/2)·n^(1/2), with 5^(3/2) = 11.18 (computed).

### Examples

Paths for the connecting lemma; edgeless graphs, which have no haven of order 1; complete graphs; graphs of rotation genus 0 with the constant 5^(3/2).

### Dependencies

5.1 uses 4.1. 5.2 uses 1.2 and 5.1. 5.3 uses 1.2, 4.1, 4.2, 5.2 and LaplacianSpectraAndSpanningTrees §11.3.

## Layer 6: Tree decompositions

Tree decompositions enter this roadmap through the edge separator theorem of Layer 7, which bounds the treewidth of a line graph. This layer owns the definitions and the properties that route needs, for finite simple graphs.

### 6.1 Tree decompositions and treewidth

Define, for a finite simple graph H on V:

- A *tree decomposition* of H is a tree T on a finite type I (`SimpleGraph.IsTree`) with bags B : I → `Finset` V, such that:
  - every vertex lies in a bag;
  - both ends of every edge lie in a common bag;
  - for every vertex v, the nodes whose bags contain v induce a connected subgraph of T.
- It has *width at most k* when every bag has at most k + 1 vertices.
- H has *treewidth at most k* when it has a tree decomposition of width at most k, and tw(H) is the least such k.
- A multigraph has the treewidth of its simplification.

Prove:

- *(i) Cliques.* Every clique of H lies in some bag.
- *(ii) Connected sets.* For every connected set U, the nodes whose bags meet U induce a connected subgraph of T.
- *(iii) Gluing.* Let V = V₁ ∪ V₂, where every edge of H lies in H[V₁] or in H[V₂] and V₁ ∩ V₂ is a clique of H. If H[V₁] and H[V₂] have treewidth at most k, so does H.
- *(iv) Adding a vertex.* Adding a vertex adjacent to a clique of at most k vertices keeps treewidth at most k.
- *Closure and values.*
  - Subgraphs and isomorphic copies of a graph of treewidth at most k have treewidth at most k.
  - tw(Kₙ) = n − 1 for n ≥ 1.
  - Forests have treewidth at most 1.

Route:

- (i) is the Helly property of subtrees of a tree, by induction on the clique.
- (ii) follows because adjacent vertices of U share a bag.
- (iii) joins the two trees by an edge between nodes whose bags contain the clique, which exist by (i).
- (iv) adds a leaf whose bag is the clique together with the new vertex.

Locator: [JLS] §2 (p. 4), the definition and Fact 5 (i)–(iv). Here width is read through bags of at most k + 1 vertices.

*Needs:* Mathlib `SimpleGraph.IsTree`, `SimpleGraph.induce`, `completeGraph`.

**Checks.**

- *The third condition is needed.* tw(K₃) = 2. Without the third condition, the tree with three nodes whose bags are the three edges would have width 1.
- *Width is bags minus one.* tw(K₁) = 0 and tw(K₂) = 1. The path on n ≥ 2 vertices has treewidth 1, with the edges as bags along a path.
- *K₄.* By (i), K₄ has a bag of four vertices, so tw(K₄) = 3.

### 6.2 Balanced bags

Prove:

- *Anchored centroid.* Let (T, B) be a tree decomposition of H, w a weight on V(H), and u : V(H) → I any map. Some node v has the following property: for every component T′ of T − v, the vertices x with u(x) ∈ T′ weigh at most W/2. Apply the weighted centroid of 4.1 to the node weights t ↦ w(u⁻¹(t)).
- *Balanced bags.* If H has treewidth at most k, then for every weight w some bag is a w-balanced vertex separator of at most k + 1 vertices.
  - Choose u(x) with x ∈ B_(u(x)).
  - A component C of H − B_v has its nodes connected in T − v, by 6.1(ii), so they lie in one component T′.
  - Then w(C) ≤ W/2.

Locator: [JLS] proof of Theorem 1 (p. 8), where the same node is chosen for a decomposition of a line graph.

*Needs:* 4.1, 6.1.

**Checks.**

- *Trees.* A tree with at least two vertices has treewidth 1, so this gives a balanced separator of 2 vertices, where the centroid of 4.1 gives 1. The bound k + 1 is not sharp for such trees. The tree K₁ has treewidth 0 (6.1), and both give its one vertex.
- *Complete graphs.* Kₙ has treewidth n − 1. Its balanced vertex separators under the uniform weight have at least ⌈n/2⌉ ≤ n vertices.

### 6.3 Graph-partitions

Define, for a finite simple graph G:

- A *graph-partition* of G is a finite set 𝒫 of nonempty, pairwise disjoint sets covering V(G), with a simple graph H on 𝒫 in which two distinct parts are adjacent whenever an edge of G joins them. H may have further edges.
- It is a *(k, p)-partition*, for natural k and real p, when H has treewidth at most k and every part has at most p vertices.
- It is *rooted* at a clique {X₁, …, X_h} of H.
- For a simple graph H on a finite type and a natural number q, H ⊠ K_q is the strong product `strongProd` of LovaszThetaFunction §3.1 of H with K_q = `completeGraph (Fin q)`, a graph on V(H) × `Fin` q. Since any two vertices of K_q are equal or adjacent, distinct pairs (x, i) and (y, j) are adjacent in it exactly when x = y or x is adjacent to y in H.

Prove:

- *Blow-up.* A graph with a (k, p)-partition has a tree decomposition with bags of at most (k + 1)⌊p⌋ vertices: replace each bag of H by the union of its parts.
- *Gluing.* Suppose V(G) = V₁ ∪ V₂, every edge of G lies in G[V₁] or in G[V₂], and V₁ ∩ V₂ is the union of parts X₁, …, X_h. Let G[V₁] and G[V₂] have (k, p)-partitions H₁ and H₂, both rooted at {X₁, …, X_h} and with no other common part. Then the union of H₁ and H₂ is a (k, p)-partition of G rooted at {X₁, …, X_h}, by 6.1(iii).
- *Adding a part.* Let X ⊆ V(G) be nonempty with |X| ≤ p, and let H be a (k, p)-partition of G[V(G) ∖ X] rooted at {X₁, …, X_h}, with h ≤ k. Suppose no edge of G joins X to a vertex outside X ∪ X₁ ∪ … ∪ X_h. Then the parts of H together with X, with X adjacent to X₁, …, X_h, form a (k, p)-partition of G rooted at {X₁, …, X_h, X}, by 6.1(iv).
- *Strong products.* G has a (k, p)-partition iff, for some simple graph H on a finite type with treewidth at most k, G is isomorphic to a subgraph of H ⊠ K_⌊p⌋ (Mathlib `SimpleGraph.IsContained`).
  - Given the partition, send the vertices of each part X injectively into {X} × `Fin` ⌊p⌋, which is possible because |X| ≤ p. An edge inside a part goes to two pairs with the same first coordinate, and an edge between parts to pairs whose parts are adjacent in H.
  - Conversely, the nonempty fibres of the first coordinate are the parts, with the graph that H induces on the vertices they occupy, of treewidth at most k (6.1). A fibre has at most ⌊p⌋ vertices, which is at most p when p ≥ 0. When p < 0, ⌊p⌋ = 0 and G has no vertex, as on the other side.

Locator: [JLS] §2 (p. 4), with the observation there that a graph with a (k, p)-partition is isomorphic to a subgraph of H ⊠ K_⌊p⌋; the strong product is defined after [JLS] Theorem 2 (p. 2).

*Needs:* 6.1; LovaszThetaFunction §3.1 (`strongProd`); Tau Ceti `SimpleGraph.strongProd`, `SimpleGraph.eq_or_strongProd_adj_iff`; Mathlib `SimpleGraph.IsContained`, `completeGraph`.

**Checks.**

- *Singletons.* The partition of G into singletons, with H = G, is a (tw(G), 1)-partition, and the blow-up returns the decompositions of G.
- *One part.* For n ≥ 1, the partition with the single part V(G) is a (0, n)-partition, and the blow-up gives one bag of n vertices. For n = 0 that part would be empty: the empty graph has the empty partition, with H on no parts, a (0, 0)-partition.
- *The new part is nonempty.* Take G = K₁ with its one-part (1, 1)-partition, h = 1 and X = ∅. Every condition on X except nonemptiness holds, but adding X would make ∅ a part. With X a new isolated vertex instead, G becomes K₁ plus that vertex, and the two singleton parts, adjacent in H, form a (1, 1)-partition.
- *Extra edges are needed.* The complete graph on the parts is always a graph-partition. The extra edges are what allow a rooted clique of parts that no edge of G joins.
- *Strong, not Cartesian.* K₄ with the parts {a, b} and {c, d} and H = K₂ is a (1, 2)-partition, and K₄ is K₂ ⊠ K₂ (checked in LovaszThetaFunction §3.1), as the strong-products item requires. Reading the product as the Cartesian product would reject every such H: for a forest H, the Cartesian product of H with K₂ has no triangle, so it contains no K₄.

### Examples

Complete graphs and the third condition; paths and trees, where balanced bags are not sharp; singleton and one-part graph-partitions.

### Dependencies

6.1 uses Mathlib's trees and complete graphs. 6.2 uses 4.1 and 6.1. 6.3 uses 6.1, LovaszThetaFunction §3.1 and Mathlib's containment of graphs.

## Layer 7: Edge separators at bounded degree

At bounded degree, small vertex separators give small edge separators. This layer proves the bound obtained by passing through vertex separators, and the sharper bound of Joret, Lochet and Seweryn through the treewidth of line graphs. It then specializes both to rotation genus and to the isoperimetric constant.

### 7.1 Edge separators from vertex separators

Prove `exists_balanced_edge_separator_of_nonloopIncidenceCount_le`: let h ≥ 1, and let G be a multigraph on n vertices with degrees at most Δ and no K_h minor. Let w be a weight with w(v) ≤ W/2 for every vertex. Then some w-balanced edge separator has at most Δ·h^(3/2)·n^(1/2) edges of G, parallel edges counted separately. The same holds for an excluded H on h vertices.

Route: 5.3(a) gives a vertex separator, and 4.2(a) passes to edges.

Locator: written here, from [AST] Proposition 1.3.

*Needs:* 4.2, 5.3; Tau Ceti `Graph.nonloopIncidenceCount`.

**Checks.**

- *h = 2.* Every edge is a loop, so F = ∅ works: the components are single vertices of weight at most W/2.
- *The factor Δ.* The star K_(1,n−1) has no K₃ minor and Δ = n − 1. Under the uniform weight its least balanced edge separator has ⌈n/2⌉ edges (4.3), while its least balanced vertex separator has one vertex. The bound (n − 1)·3^(3/2)·n^(1/2) covers it.
- *Parallel edges count.* Join two vertices by five parallel edges and take the uniform weight. There is no K₃ minor and Δ = 5. Every balanced edge separator deletes all five edges, while one edge suffices in the simplification K₂. The bound 5·3^(3/2)·2^(1/2) = 36.74 (computed) covers the five; a theorem counting the deleted edges of G^s would not state this.

### 7.2 An edge form of the connecting lemma

Prove: let G be a finite simple graph and A₁, …, A_k ⊆ V(G) with k ≥ 1. Let r be real, with r ≥ 1, or r > 0 when k ≥ 2. Then one of the following holds:

- some connected set U with at most r + 1 vertices meets every A_i (it spans a tree with at most r edges);
- some F ⊆ E(G) with |F| ≤ (k − 1)e(G)/r leaves no component of G − F meeting all of A₁, …, A_k.

No hypothesis on isolated vertices is needed.

Route: apply 5.1 to the line graph `SimpleGraph.lineGraph`, with the sets of edges having an end in A_i.

- A connected set of at most r edges spans a connected set of at most r + 1 vertices.
- Otherwise, let Z be the separating set of edges, and suppose a component C of G − Z meets all the A_i.
  - If C has an edge, its edges at chosen vertices of the A_i lie in one component of the line graph minus Z, which is impossible.
  - So C is a single vertex lying in every A_i, and U = C.

Locator: [JLS] Lemma 7 (p. 5) and its proof (p. 5). The lemma is stated there for graphs without isolated vertices, a hypothesis its proof does not use.

*Needs:* 5.1; Mathlib `SimpleGraph.lineGraph`.

**Checks.**

- *An isolated vertex.* Let G be an edge together with an isolated vertex v, and A₁ = A₂ = {v}. Then U = {v} works, with no edge. The conclusion holds although G has an isolated vertex.
- *k = 1.* A single vertex of A₁ works, if A₁ is nonempty. Otherwise F = ∅ works.

### 7.3 Line graphs of minor-free graphs

Let t ≥ 3 and Δ, m ≥ 1 be natural numbers, and put p = √((t − 3)Δm) + Δ. Prove:

- *(a) [JLS] Lemma 8.* Let G be a connected simple graph without a K_t minor, with maximum degree at most Δ and m edges. Let C be a nonempty proper subset of V(G). Let E₁, …, E_h (h ≥ 1) be disjoint nonempty sets of edges outside G[C], with |E_i| ≤ p. Let U₁, …, U_h be a covey in G − C such that every neighbour of C lies in some U_i, and every edge between C and U_i lies in E_i. Then the line graph induced on the edges of G[C] together with E₁ ∪ … ∪ E_h has a (t − 2, p)-partition rooted at {E₁, …, E_h}.
- *(b) [JLS] Theorem 2.* For t ≥ 3, the line graph of every simple graph without a K_t minor, with maximum degree at most Δ and m edges, has a (t − 2, p)-partition. Equivalently (6.3), it is isomorphic to a subgraph of H ⊠ K_⌊p⌋ for some simple graph H of treewidth at most t − 2, the form in which [JLS] states the theorem.
- *(c) [JLS] Theorem 3.* Its line graph has a tree decomposition with bags of at most (t − 1)⌊p⌋ edges.

Route for (a): induction on 2|C| + h. The covey gives h ≤ t − 1.

- *|C| = 1.* The complete graph on {E₁, …, E_h} is the partition.
- *C disconnected.* Split C into two parts with no edge between them, apply induction to each, and glue (6.3).
- *Some A_i = C ∩ N(U_i) empty.* Drop E_i, apply induction, and add E_i back as a part (6.3).
- *Otherwise.* C is connected and meets the neighbourhood of every U_i, so C with the covey is a covey of h + 1 members, and h ≤ t − 2.
  - If a connected set T ⊆ C with |T| ≤ √((h − 1)m/Δ) + 1 meets every A_i, take T as a new member and the edges from T into C as a new part E_(h+1). It has at most Δ|T| ≤ p edges. Apply induction to C ∖ T, or finish with a complete partition if T = C.
  - If no such T exists, then h ≥ 2, since a vertex of A₁ would be such a T. So 7.2 applies with r = √((h − 1)m/Δ) > 0, and gives a least set F of edges of G[C], with |F| ≤ √((h − 1)Δm) ≤ p, such that no component of G[C] − F meets every A_i. For each component C_j, choose i with C_j ∩ A_i = ∅. Replace E_i by F, enlarge U_i by the components meeting A_i, apply induction, and add E_i back. Then glue over j (6.3).

Route for (b) and (c):

- (b): in each component with an edge, take a vertex x and apply (a) with C the other vertices, E₁ the edges at x and U₁ = {x}. Then glue over components. The product form is the strong-product item of 6.3.
- (c) is the blow-up of 6.3.

Locator: [JLS] Lemma 8 (p. 5) with its proof (pp. 5–7); Theorems 2 and 3 (p. 2) with their proofs (pp. 7–8).

*Needs:* 1.2, 5.2, 6.1, 6.3, 7.2; Mathlib `SimpleGraph.lineGraph`.

**Checks.**

- *t = 3.* A graph without a K₃ minor is a forest, and p = Δ. The line graph of a star K_(1,Δ) is K_Δ, a single part of Δ ≤ p edges.
- *The reading of p.* Δ lies outside the square root: the new part E_(h+1) has at most Δ(√((h − 1)m/Δ) + 1) = √((h − 1)Δm) + Δ edges.
- *The product form on a star.* For K_(1,3), t = 3 and Δ = m = 3 give p = 3. Its line graph K₃ is K₁ ⊠ K₃ itself, with H = K₁ of treewidth 0 ≤ 1.

### 7.4 The edge separator theorem

Prove `exists_balanced_edge_separator`: let t ≥ 3, and let G be a simple graph on n vertices without a K_t minor, with maximum degree at most Δ and m edges. Let w be a weight with w(v) ≤ W/2 for every vertex. Then some w-balanced edge separator has at most (t − 1)⌊√((t − 3)mΔ) + Δ⌋ edges.

Route:

- If m = 0, F = ∅ works: every component is a single vertex, of weight at most W/2. Otherwise Δ ≥ 1 too, since a vertex with an edge has degree at least 1, and 7.3 applies.
- Take the tree decomposition of the line graph from 7.3(c).
- The edges at a vertex x form a clique of the line graph, so they lie in a bag B_(u(x)) by 6.1(i).
- The anchored centroid of 6.2 gives a node v. Put F = B_v.
- A component of G − F with an edge has a connected set of edges avoiding F. By 6.1(ii), its nodes lie in one component of T − v, so the component weighs at most W/2.
- A single-vertex component weighs at most W/2 by hypothesis.
- Scaling (4.1) removes [JLS]'s normalization W = 1.

Locator: [JLS] Theorem 1 (p. 2) and its proof (p. 8). The route, with those of 7.2 and 7.3 on which it rests, is an outline of the proof in [JLS].

*Needs:* 4.1, 6.1, 6.2, 7.3.

**Checks.**

- *t = 3: forests.* The bound is 2Δ. The weighted centroid (4.1) with its at most Δ edges already gives Δ.
- *The reading of the formula.* Δ lies outside the square root. On the star K_(1,100), with the uniform weight, every balanced edge separator has at least ⌈101/2⌉ = 51 edges (4.3). The bound 2⌊√0 + 100⌋ = 200 covers it. Reading Δ under the root would give 2⌊√100⌋ = 20, which is false.
- *Growth for fixed t.* At t = 4 the bound reads 3⌊√(mΔ) + Δ⌋. For n ≥ 1, 2.1 gives m < 2^(t−3)·n, so the bound is at most (t − 1)(√((t − 3)·2^(t−3)·Δn) + Δ), of order √(Δn) when Δ ≤ n. The degrees alone give only m ≤ Δn/2, hence order Δ√n, the form used in 7.5(e).

### 7.5 Rotation genus, planar forms and the isoperimetric constant

Prove, with h = 5 + ⌊√(12g)⌋:

- *(a) Vertex separators.* A multigraph on n vertices of rotation genus at most g has, for every weight, a balanced vertex separator of at most h^(3/2)·n^(1/2) vertices (3.4, 5.3).
- *(b) Edge separators.* If moreover its degrees are at most Δ and w(v) ≤ W/2 for every vertex, it has a balanced edge separator of at most Δ·h^(3/2)·n^(1/2) edges (7.1).
- *(c) Simple graphs.* A simple graph satisfying (b) also has one of at most (h − 1)⌊√((h − 3)·3(n + 2g)·Δ) + Δ⌋ edges, by 7.4 with m ≤ 3(n + 2g) (3.2).
- *(d) Rotation genus 0.* The bounds are 5^(3/2)·n^(1/2) vertices, Δ·5^(3/2)·n^(1/2) edges, and, for simple graphs, 4⌊√(6nΔ) + Δ⌋ edges.
- *(e) Isoperimetric constant.* For t ≥ 3 and a simple graph G on n ≥ 2 vertices without a K_t minor, with maximum degree at most Δ,
  `i(G) ≤ 3(t − 1)⌊√((t − 3)e(G)Δ) + Δ⌋/n ≤ 3(t − 1)(Δ√((t − 3)n/2) + Δ)/n`.
  For fixed t and Δ the right side tends to 0 as n tends to infinity.
  - The first inequality follows from 7.4 with the uniform weight and 4.3.
  - The second follows from e(G) ≤ Δn/2 (`SimpleGraph.sum_degrees_eq_twice_card_edges`) and ⌊x⌋ ≤ x for x ≥ 0 (`Nat.floor_le`).
  - The right side is 3(t − 1)Δ(√((t − 3)/2)·n^(−1/2) + 1/n), and n^(−1/2) and 1/n tend to 0 (`Real.tendsto_sqrt_atTop`, `tendsto_inv_atTop_zero`, `tendsto_one_div_atTop_nhds_zero_nat`).

Locator: written here. (e) is the explicit form of [JLS] Corollary 4 (p. 3).

*Needs:* 3.2, 3.4, 4.3, 5.3, 7.1, 7.4; Mathlib `SimpleGraph.sum_degrees_eq_twice_card_edges`, `Nat.floor_le`, `Real.tendsto_sqrt_atTop`, `tendsto_inv_atTop_zero`, `tendsto_one_div_atTop_nhds_zero_nat`.

**Checks.**

- *K₄, rotation genus 0.* With n = 4 and Δ = 3, the simple-graph bound is 4⌊√72 + 3⌋ = 44 edges. Under the uniform weight the least balanced edge separator has 4 edges (4.3); under the weight 1, 1, 1, 0 it has 5, since the three heavy vertices must lie in three components. The vertex bound 5^(3/2)·2 = 22.4 exceeds 2, the least balanced vertex separator under the uniform weight.
- *(e) on K₄ (t = 5).* The bound is 3·4·⌊√(2·6·3) + 3⌋/4 = 27, against i(K₄) = 2. The degree-only bound is 3·4·(3√(2·4/2) + 3)/4 = 27 too.
- *(e) tends to 0.* For t = 3 and Δ = 2 the degree-only bound is 12/n: 3 at n = 4 and 0.12 at n = 100. The path on 100 vertices has i = 1/50 = 0.02.

### Examples

Stars against the factor Δ; forests at t = 3; the reading of p; K₄ against the planar bounds.

### Dependencies

7.1 uses 4.2 and 5.3. 7.2 uses 5.1. 7.3 uses 1.2, the coveys of 5.2, 6.1, 6.3 and 7.2. 7.4 uses 4.1, 6.1, 6.2 and 7.3. 7.5 uses 3.2, 3.4, 4.3, 5.3, 7.1, 7.4 and Mathlib's degree sum, floor and limits.

## Layer 8: Merging rounds

A merging round sends each part of a partition that is heavily joined to a centre into that centre, and keeps the centres lightly joined to one another. This layer states rounds for labelled partitions with possibly empty parts, which is how partitions are carried from round to round. Connectivity is assumed only where it is used.

### 8.1 Labelled partitions, loads and rounds

Fix a finite multigraph G, a labelled partition p : V(G) → ι with parts P_i, and natural numbers C, Q ≥ 1. Define:

- e(P) is the number of non-loop edges whose ends lie in different parts.
- The *load* of a label is ℓ(i) = Q·deg(P_i) + |P_i|.
- A *merging round* on p with constants (C, Q) is a map f : ι → ι with f ∘ f = f such that:
  - (H) ℓ(i) < C·Q·e(P_i, P_(f(i))) for every label i with f(i) ≠ i;
  - (L) C·Q·e(P_i, P_j) ≤ ℓ(i) for all distinct labels i, j with f(i) = i and f(j) = j.
- The labels fixed by f are its *centres*.
- The *merged partition* is p_f = f ∘ p. Its part at a centre i is the union of the parts P_j with f(j) = i, and its parts at non-centres are empty.

Prove:

- *(a) Existence.* Every labelled partition has a merging round with constants (C, Q).
  - Take the labels in an order of non-increasing load. A label is sent to an earlier centre j with ℓ(i) < C·Q·e(P_i, P_j) if there is one, and becomes a centre otherwise.
  - (L) holds for centres i after j: C·Q·e(P_i, P_j) ≤ ℓ(i) by the choice, and ℓ(i) ≤ ℓ(j).
- *Empty parts.* A label with an empty part is a centre of every round, by (H), since its load and its edge counts are 0.
- *(e) Sum of loads.* Σ_i ℓ(i) = 2Q·e(P) + n, since each edge between parts is counted in the degrees of both.

Locator: written here. The collection's form, for port maps with C = 1024, is OAI26lib SeparatorProgress.lean (Step, sum_load), with rounds built by SeparatorDecision.lean (Rule.step).

*Needs:* 1.1 (labelled partitions); Mathlib `Graph.edgeCut`; Tau Ceti `Graph.nonloopIncidenceCount`.

**Checks.**

- *C = 1 merges nothing.* (H) would need ℓ(i) < Q·e(P_i, P_(f(i))) ≤ Q·deg(P_i) ≤ ℓ(i).
- *A path.* Take the path a–b–c in singletons, with Q = 1. The loads are 2, 3 and 2.
  - With C = 4, the greedy round makes b a centre and sends a and c to b, since 2 < 4.
  - With C = 2, nothing merges, since 2 < 2 fails. (L) holds: 2·1 ≤ 2.

### 8.2 The merged partition

Prove, for a merging round f on p:

- *(b) Connectivity.* If p is connected, so is p_f. By (H) and ℓ ≥ 0, each part sent to a centre is joined to the centre's part by an edge.
- *(c) Loads.* For every centre i, the merged part has load at most Σ_(f(j)=i) ℓ(j) ≤ (C + 1)·ℓ(i).
  - The degree of a union is at most the sum of the degrees, and sizes add.
  - For j ≠ i with f(j) = i, ℓ(j) < C·Q·e(P_j, P_i) by (H).
  - Σ_j e(P_j, P_i) ≤ deg(P_i), and Q·deg(P_i) ≤ ℓ(i).
- *(d) Cut edges.* e(P_f) + Σ_(f(i)≠i) e(P_i, P_(f(i))) ≤ e(P).
  - An edge between parts of p_f joins parts of p with different images.
  - Edges between P_i and P_(f(i)) lie inside a merged part.
  - The pairs {i, f(i)} are distinct for distinct non-centres.

Locator: written here. Compare OAI26lib SeparatorProgress.lean: Step.led for (b), Step.load_le for (c), and Step.cross_le for a weaker form of (d).

*Needs:* 1.1 (connected labelled partitions), 8.1.

**Checks.**

- *The path of 8.1, C = 4.*
  - The merged part {a, b, c} has load 3 ≤ 5·3.
  - (d) holds with equality, 0 + 2 = 2.
  - The merged load 3 is less than 2 + 3 + 2 = 7, because edges inside the merged part no longer count.
- *Random cases.* On 3,000 random multigraphs (at most 8 vertices, degrees at most 5) with random labelled partitions (up to n + 2 labels, empty parts allowed), C ≤ 5 and Q ≤ 3, the greedy rounds satisfy f ∘ f = f, (H), (L), (b) to (e), and every empty part is a centre (computed).

### 8.3 Progress

Prove: let c, k ≥ 0 be reals and M a natural number with ℓ(i) ≤ M for every label. Let f be a merging round on p with constants (C, Q). Suppose p is (c, k)-sparse (1.1), which holds when p is connected and G is (c, k)-minor-sparse. Put x = Q·e(P) and y = Q·e(P_f), and let x_c be Q times the number of edges between the parts of two distinct centres. Then:

- C·x_c ≤ c(2x + n + M·k);
- C²·y ≤ (C² − C + 2c)·x + c(n + M·k).

Route:

- *The centres.* By (L) both ways, the natural number C·Q·e(P_i, P_j) is at most min(ℓ(i), ℓ(j)) ≤ M for distinct centres.
  - Count it threshold by threshold over 0 ≤ s < M, a layer-cake identity.
  - The pairs with C·Q·e(P_i, P_j) > s are joined pairs of labels with load more than s. Their number is at most c(|S_s| + k), where S_s is the set of labels with load more than s.
  - Σ_(s<M) |S_s| ≤ Σ_i ℓ(i) = 2x + n by 8.1(e).
- *The rest.* The edges counted in x − x_c have an end in a non-centre, so x − x_c ≤ Σ_(non-centres) ℓ(i) ≤ C·z, by (H), where z = Q·Σ_(f(i)≠i) e(P_i, P_(f(i))). By 8.2(d), z ≤ x − y.
- *Combining.* Multiply x ≤ (c/C)(2x + n + M·k) + C(x − y) by C.

Locator: written here. The collection's form is OAI26lib SeparatorProgress.lean: Step.centers for the layer-cake bound, and Step.progress for C = 1024 under its sparsity with c = 100, with cuts counted in darts.

*Needs:* 1.1, 8.1, 8.2.

**Checks.**

- *Decrease needs C > 2c.* The coefficient C² − C + 2c is less than C² exactly when C > 2c.
- *The collection's constants.* With C = 1024 and c = 100, the second inequality reads y ≤ x − 824x/2^20 + 100(n + M·k)/2^20. Since 824/2^20 ≥ 1/4096 and 100/2^20 ≤ 1/8192, it gives 2x + 4096·2y ≤ 4096·2x + n + M·k. This is the inequality of OAI26lib SeparatorProgress.lean (Step.progress), whose x and y count cut darts and so are 2x and 2y here.
- *Random cases.* In the random cases of 8.2 with connected partitions, take c rational in [0, 12] and k the least value for which the partition is (c, k)-sparse (by enumeration of label sets). Both inequalities hold in all 1,273 cases (computed).

### Examples

The path a–b–c at C = 2 and C = 4; labelled partitions with empty parts; the collection's constants.

### Dependencies

8.1 uses 1.1, Mathlib's edge cuts and Tau Ceti's degrees. 8.2 uses 1.1 and 8.1. 8.3 uses 1.1, 8.1 and 8.2.

## Layer 9: The partition theorem

Iterating merging rounds from the partition into singletons shrinks the number of edges between parts geometrically, up to an error linear in n and k. For suitable constants this gives the partition theorem.

### 9.1 Iteration

Prove: let c ≥ 0 be real, let C and Q ≥ 1 be natural numbers with C > 2c, and let Δ and R be natural numbers. Put K = (C + 1)^R·(QΔ + 1) and λ = 1 − (C − 2c)/C², so that 0 ≤ λ < 1. Let G have n vertices and degrees at most Δ. Let p₀ be its labelling by itself, the partition into singletons, and p_(t+1) = f_t ∘ p_t for merging rounds f_t on p_t with constants (C, Q), for t < R. Then:

- every p_t is connected, and every part of p_t has load at most (C + 1)^t·(QΔ + 1), hence at most K vertices;
- for every real k ≥ 0 for which G is (c, k)-minor-sparse, e(P_R) ≤ λ^R·e(G) + c(n + K·k)/(Q(C − 2c)).

Route:

- *Loads.* A singleton has load at most QΔ + 1, and 8.2(c) multiplies the bound by at most C + 1 in each round. The size of a part is at most its load.
- *Edges.* With x_t = Q·e(P_t), 8.3 with M = K gives x_(t+1) ≤ λx_t + c(n + K·k)/C².
- *Summing.* The geometric sum Σ_(i<R) λ^i ≤ C²/(C − 2c) gives the bound.

Locator: written here. Compare OAI26lib SeparatorProgress.lean (decay, iterates).

*Needs:* 1.1, 8.1, 8.2, 8.3.

**Checks.**

- *R = 0.* K = QΔ + 1, and the bound reads e(G) ≤ e(G) + c(n + K·k)/(Q(C − 2c)).
- *The collection's constants.* For C = 1024 and c = 100, λ = 1 − 824/2^20 and λ^4096 = 0.03995 < 1/16 (computed).
  - *Its cut bound.* Take Δ = 4 and natural numbers a, b and Q with 2a ≤ Q and 4Q ≤ 2^b, R = 4096b and K = 1025^R·(4Q + 1): the parameters of OAI26lib SeparatorProgress.lean (iterates). Let Q ≥ 1. Then 9.1 applies (C = 1024 > 200 = 2c), the parts of p_R are connected with at most K vertices, λ^R ≤ 16^(−b), and e(G) ≤ 2n. So for every k ≥ 0 for which G is (100, k)-minor-sparse,
    `2a·e(P_R) ≤ 4a·16^(−b)·n + (100/824)·(n + K·k) ≤ n + K·k`,
    since 2a ≤ Q, 4a·16^(−b) ≤ 2^(b−1)·16^(−b) ≤ 1/2 and 100/824 < 1/2. The bound only weakens when K is replaced by a larger number, as the collection allows. For Q = 0, a = 0: no part merges and the bound reads 0 ≤ n + K·k.
  - The factor 2 is needed because the collection counts cut darts, two for each edge between parts: this is its bound a·(cut darts) ≤ n + K·k (SeparatorSpec.lean, Cut). At a = 1, Q = 2 and b = 3 the coefficient of n is 4/4096 + 100/824 = 0.12234 and that of K·k is 100/824 = 0.12136 (computed).

### 9.2 The partition theorem

Prove: let c, a ≥ 1 and Δ ≥ 0 be natural numbers, b the least natural number with 2^b ≥ aΔ, R = 8cb and K = (4c + 1)^R·(aΔ + 1). Every finite multigraph G with n vertices and degrees at most Δ has a partition of V(G) into connected sets of at most K vertices with the following property: for every real k ≥ 0 for which G is (c, k)-minor-sparse, a·e(P) ≤ n + K·k/2, so in particular a·e(P) ≤ n + K·k. The partition does not depend on k. In `exists_connected_partition` the partition is a labelling of the vertices by natural numbers, whose nonempty fibres in V(G) are the parts, and b is `Nat.clog 2 (a * Δ)`.

Route:

- Rounds exist by 8.1(a). Take C = 4c and Q = a in 9.1.
- Then λ = 1 − 1/(8c) and c/(Q(C − 2c)) = 1/(2a).
- As 1 − u ≤ e^(−u) (`Real.one_sub_le_exp_neg`) and e^(−1) < 1/2 (`Real.exp_neg_one_lt_half`), λ^(8c) < 1/2. So λ^R ≤ 2^(−b) ≤ 1/(aΔ) when aΔ ≥ 1.
- e(G) ≤ Δn/2, so a·e(P_R) ≤ n/2 + (n + K·k)/2.
- If Δ = 0, then R = 0, K = 1, and the singletons have no edge between them.

Locator: written here. Compare OAI26lib SeparatorProgress.lean (iterates) and SeparatorSpec.lean (Cut), for port maps with Δ = 4.

*Needs:* 1.1 (minor-sparsity), 8.1, 9.1; Mathlib `Real.one_sub_le_exp_neg`, `Real.exp_neg_one_lt_half`.

**Checks.**

- *Constants.* For c = 3, Δ = 4 and a = 10: b = 6, R = 144 and K = 13^144·41.
- *Δ = 0.* b = 0, R = 0 and K = 1: the singletons, with no edge between parts.
- *The decay.* For c = 1, …, 200, (1 − 1/(8c))^(8c) < 0.36777 < e^(−1) = 0.367879… < 1/2 (computed). The values increase with c, and the largest, at c = 200, is (1 − 1/1600)^1600 = 0.3677644…, above 0.36776.
- *Always applicable.* Every multigraph is (c, k)-minor-sparse for some k (1.4), so the theorem always applies. It says something when k is small compared with n/K.

### 9.3 Instances

Prove, with the partition and K = K(c, Δ, a) of 9.2:

- *No H minor.* If G has no H minor, for H simple on t ≥ 3 vertices, then with c = 2^(t−3), a·e(P) ≤ n (2.1).
- *Rotation genus.* If G has rotation genus at most g, then with c = 3, a·e(P) ≤ n + g·K (3.4). In particular a·e(P) ≤ n + 2g·K, the bound n + K·k of 9.2 at k = 2g.
- *Rotation genus 0.* a·e(P) ≤ n. So for ε > 0, deleting at most εn edges splits every multigraph of rotation genus 0 with degrees at most Δ into connected pieces of at most K(3, Δ, ⌈1/ε⌉) vertices.

Locator: written here.

*Needs:* 2.1, 3.4, 9.2.

**Checks.**

- *Size of the pieces.* For ε = 1/10 and Δ = 4, the pieces have at most K(3, 4, 10) = 13^144·41 vertices. The value of 9.2 lies in the bound linear in k and in a partition built round by round. For the same class, 10.3 gives piece sizes polynomial in the cut.
- *Loose constants.* K₆ has no K₇ minor, so the first item applies with c = 2⁴ = 16, while K₆ is (5/2, 0)-minor-sparse and not (2, 0)-minor-sparse (1.4). The excluded-minor constant is far from tight.

### Examples

Graphs without a K_t minor, graphs of rotation genus g, and graphs of rotation genus 0 with ε = 1/10.

### Dependencies

9.1 uses 1.1 and 8.1–8.3. 9.2 uses 1.1, 8.1, 9.1 and Mathlib's exponential bounds. 9.3 uses 2.1, 3.4 and 9.2.

## Layer 10: Recursive division

Applying a separator theorem repeatedly, inside the pieces it produces, divides a graph into pieces of small weight or size. A laminar count with Cauchy–Schwarz at each dyadic level bounds the total cost.

### 10.1 A laminar count

Prove: let U be a finite set with a weight μ ≥ 0, and let a > 0. Let 𝓛 be a laminar family of subsets of U: any two members are disjoint or nested. Suppose μ(D) > a for every D ∈ 𝓛, and μ(D) ≤ μ(D′)/2 whenever D ⊊ D′ in 𝓛. Then |𝓛| ≤ 2μ(U)/a and Σ_(D∈𝓛) √|D| ≤ (2 + √2)·√(|U|·μ(U)/a).

Route:

- The members with μ in (2^j·a, 2^(j+1)·a] are pairwise disjoint. So there are at most μ(U)/(2^j·a) of them, of total size at most |U|.
- Cauchy–Schwarz (`Real.sum_sqrt_mul_sqrt_le`) bounds their Σ√|D| by √(|U|·μ(U)/(2^j·a)).
- Σ_j 2^(−j/2) = 2 + √2 and Σ_j 2^(−j) = 2.

Locator: written here.

*Needs:* Mathlib `Real.sum_sqrt_mul_sqrt_le`.

**Checks.**

- *The series.* Σ_(j≥0) 2^(−j/2) = 1/(1 − 2^(−1/2)) = 2 + √2 = 3.41421 (computed).
- *Dyadic blocks.* Take U of 2^J elements with the uniform weight and a = 1, and let 𝓛 be its dyadic blocks of at least 2 elements.
  - There are 2^J − 1 ≤ 2^(J+1) members.
  - Σ√|D| = 2^J·Σ_(1≤j≤J) 2^(−j/2) < (1 + √2)·2^J ≤ (2 + √2)·2^J.

### 10.2 Division

Let 𝒢 be a class of finite multigraphs closed under induced subgraphs, and β, γ ≥ 0. Prove:

- *(a) Weighted vertex form* (`division_weighted_vertex`). Suppose every G′ ∈ 𝒢 on s vertices has, for every weight, a balanced vertex separator of at most β√s + γ vertices. Let G ∈ 𝒢 have n vertices, w be a weight and ε > 0. Then some X with |X| ≤ (2 + √2)β·√(n/ε) + 2γ/ε leaves only X-flaps of weight at most εW.
- *(b) Weighted edge form* (`division_weighted_edge`). Suppose every G′ ∈ 𝒢 on s vertices has a balanced edge separator of at most β√s + γ edges, for every weight w′ with w′(v) ≤ w′(V(G′))/2 at every vertex. Let G ∈ 𝒢, ε > 0, and w a weight with w(v) ≤ εW at every vertex. Then some F with |F| ≤ (2 + √2)β·√(n/ε) + 2γ/ε leaves only components of weight at most εW.
- *(c) Size form* (`division_size_edge`). Let r > 0. Suppose every connected G′ ∈ 𝒢 with s > r vertices has a set of at most β√s + γ edges whose deletion leaves components of at most s/2 vertices. Then every G ∈ 𝒢 with n vertices has a set of at most (2 + √2)β·n/√r + 2γ·n/r edges whose deletion leaves components of at most r vertices. The same holds with vertices in place of edges: if every such G′ has a set of at most β√s + γ vertices whose deletion leaves flaps of at most s/2 vertices, then every G ∈ 𝒢 with n vertices has a set of at most (2 + √2)β·n/√r + 2γ·n/r vertices whose deletion leaves flaps of at most r vertices.
- *(d) The size form with r ≥ 1.* Let r ≥ 1. Suppose every connected G′ ∈ 𝒢 with s > r vertices has a set of at most β√s + γ edges whose deletion leaves components of at most s/2 vertices. Then every G ∈ 𝒢 with n vertices has a set of at most (2 + 2√2)β·n/√r + 2γ·n/r edges whose deletion leaves components of at most r vertices. The same holds with sets of vertices in place of sets of edges.

Route: delete nothing to begin with. While some component D is too heavy, or too large, apply the hypothesis to G[D] ∈ 𝒢 and delete its separator.

- The split components form a laminar family. Each is at most half as heavy, or half as large, as any split component containing it. 10.1 applies with a = εW, or with a = r and the uniform weight.
- *In (b),* let v be a vertex of D heavier than w(D)/2. Use the weight that is w(D) − w(v) at v and w elsewhere on D. It is admissible.
  - The component of v keeps weight w(v) ≤ εW and is never split again.
  - The other components weigh less than w(D)/2.
- *In (c),* only connected members are needed, because the split components are connected.
- *(d)* follows from (c), since 2 + √2 ≤ 2 + 2√2 and β·n/√r ≥ 0.

Locator: written here. Compare [AST] Proposition 4.1, which states the weighted vertex form for an excluded minor with an O-bound and no written proof.

*Needs:* 4.1, 10.1.

**Checks.**

- *Large r.* If r ≥ n in (c), nothing is deleted.
- *The constant.* The constant 2 + √2 = 3.414 improves 2 + 2√2 = 4.828, which the dyadic count without Cauchy–Schwarz gives. The weaker bound is (d).
- *(b) needs w(v) ≤ εW.* Take one vertex of weight 1 and the others of weight 0, with ε < 1. Every component containing that vertex weighs 1 > ε.

### 10.3 Instances

Prove:

- *Excluded minor.* The multigraphs without a K_h minor (h ≥ 1) satisfy the hypothesis of 10.2(a) with β = h^(3/2) and γ = 0 (5.3), and of the vertex forms of 10.2(c) and (d) through the uniform weight. They are closed under induced subgraphs, since a subgraph's minors are minors (LaplacianSpectraAndSpanningTrees §11.3).
- *Bounded degree.* With degrees at most Δ, they satisfy the hypothesis of 10.2(b) with β = Δ·h^(3/2) and γ = 0 (7.1).
- *Simple graphs.* For h ≥ 3 they satisfy it with β = (h − 1)Δ·√((h − 3)/2) and γ = (h − 1)Δ, by 7.4 with m ≤ Δs/2.
- *Size forms.* Through the uniform weight, which is admissible on members with at least two vertices, the hypothesis of 10.2(b) gives that of the edge forms of 10.2(c) for r ≥ 1 and of 10.2(d), with the same β and γ.
- *Rotation genus.* Multigraphs of rotation genus at most g are instances with h = 5 + ⌊√(12g)⌋ (3.4), and h = 5 for rotation genus 0.

Locator: written here.

*Needs:* 3.4, 5.3, 7.1, 7.4, 10.2; LaplacianSpectraAndSpanningTrees §11.3 (`IsMinor.of_injective`, `IsMinor.trans`).

**Checks.**

- *Rotation genus 0, degrees at most 4, edge size form.* β = 4·5^(3/2) = 44.72, so at most (2 + √2)β·n/√r = 152.69·n/√r edges are deleted. The constant 2 + 2√2 of 10.2(d) gives 215.93·n/√r (computed).
- *Polynomial pieces.* Pieces have at most r vertices for O(n/√r) deleted edges, against the astronomical K of 9.3.

### Examples

Dyadic blocks for the laminar count; graphs of rotation genus 0 and degree at most 4; graphs without a K_h minor with uniform weights.

### Dependencies

10.1 uses Mathlib's Cauchy–Schwarz for square roots. 10.2 uses 4.1 and 10.1. 10.3 uses 3.4, 5.3, 7.1, 7.4, 10.2 and LaplacianSpectraAndSpanningTrees §11.3.

## Downstream consumers

- *NoPatchRuleByDiagonalizationPartII* reads the k-sparsity of its port maps as (100, k)-minor-sparsity in the labelled form of 1.1. It uses the rotation genus of the simple graph of a port map (3.1–3.4).
- *NoPatchRuleByDiagonalizationPartIII* takes merging rounds on labelled partitions with empty parts, their progress inequality and the iteration (8.1–8.3 and 9.1), with C = 1024, c = 100 and Δ = 4. It builds its certified separator on them.
- *NoPatchRuleByDiagonalizationPartIX* uses this roadmap through Part III.

Parts II and III take this roadmap as a supplier; Part IX reaches it through Part III.

## Scope and ownership

This roadmap owns:

- connected families, labelled partitions and minor-sparsity, with the minor form, operations and examples (Layer 1);
- the density of graphs without a complete minor: Mader's bound and the order t√(ln t) (Layer 2);
- rotation systems of loopless multigraphs, with simple graphs as a special case, and rotation genus, read on PlanarMaps' combinatorial maps, with the comparison of rotation genus 0 with planarity by plane maps, Euler's edge bound and closure under minors (Layer 3);
- balanced vertex and edge separators relative to weights, separations, the weighted centroid of a tree, and the passages between them (Layer 4);
- havens, coveys and the separator theorem for graphs excluding a minor (Layer 5);
- tree decompositions, treewidth and graph-partitions (Layer 6). No roadmap on main owns them: GraphConnectivityAndFlows and PerfectAndChordalGraphs both leave treewidth out;
- edge separators at bounded degree, and the line-graph route through Lemma 8 of [JLS] (Layer 7);
- merging rounds, their iteration and the partition theorem (Layers 8–9);
- recursive division (Layer 10).

The total genus of a combinatorial map and the deletion and contraction of a non-loop edge, for maps of any genus, connected or not, belong with PlanarMaps Layer 1 (combinatorial maps): they concern every combinatorial map and rest only on PlanarMaps §§1.1–1.2 and Tau Ceti's transposition lemmas. PlanarMaps states them in §1.8, at the end of that layer, and Layer 3 cites that section. The surviving rotation of the root-edge deletion of PlanarMaps §3.5 is the first-return rotation of PlanarMaps §1.8.

Stated elsewhere and used here, not restated:

- LaplacianSpectraAndSpanningTrees §11.3: minor models, minors, transitivity, minors in steps, and K₃ as a minor iff there is a cycle.
- GraphConnectivityAndFlows Conventions 2 and §§1.1–1.2: multigraphs, components, isomorphisms, unions, edge cuts and deletion of edges. Its separators between terminals are a different notion and are not used.
- PlanarMaps §§1.1–1.2: combinatorial maps, faces, Euler characteristic and genus.
- PlanarMaps §1.8: the total genus of a map, and the deletion and contraction of a non-loop edge with their counts of cells and their total genus.
- ExpanderGraphs §1.1: the isoperimetric constant.
- LovaszThetaFunction §3.1: the strong product of simple graphs.

Not in this roadmap:

- shallow minors, bounded expansion and the theory of sparse classes beyond minor-sparsity;
- algorithms and running times, including [AST] Theorem 1.4;
- separator bounds with a better dependence on h or g, such as the bound of order √(gn) that [AST] §1 attributes to Gilbert, Hutchinson and Tarjan;
- the Lipton–Tarjan bound 2√2·n^(1/2) for planar graphs, [AST] Theorem 1.1, which [AST] cites without proof (here rotation genus 0 gives 5^(3/2)·n^(1/2) through 5.3);
- drawings in surfaces, the comparison of rotation genus with the genus of drawings, and the Kuratowski–Wagner theorem;
- further treewidth theory: minor monotonicity of treewidth, brambles and duality, grid minors, and strong products other than the products H ⊠ K_q of 6.3.

Further treewidth theory is a natural Part II. Drawings in surfaces, the comparison of rotation genus with the genus of drawings and the Kuratowski–Wagner theorem belong to a roadmap of surface topology.

*Comparison with the collection.* OAI26lib states, for port maps (multigraphs of degree at most 4):

- a sparsity predicate equivalent to (100, k)-minor-sparsity in the labelled form of 1.1 (SeparatorSpec.lean, Map.Sparse);
- one round with C = 1024 and a progress inequality (SeparatorProgress.lean, Step.progress);
- the iteration to a cut with connected parts (iterates, with SeparatorSpec.lean's Cut).

Here the constants are general, the partitions are labelled with possibly empty parts, and connectivity is assumed only where it is used. The collection counts cuts in darts, two for each edge between parts. At its constants, 8.3 gives its progress inequality and 9.1 its cut bound, as the Checks there compute; the leaders of its parts and its port-map carrier are not treated here. Its genus-sparsity class (DiskSpec.lean, SparseGenus) is derived from a linear condition on flows and is not compared with rotation genus here.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Combinatorics/Graph/Basic.lean`, `Mathlib/Combinatorics/Graph/Delete.lean` and `Mathlib/Combinatorics/Graph/Simple.lean`: `Graph`, `Graph.induce`, `Graph.deleteVerts`, `Graph.deleteEdges`, `Graph.toSimpleGraph`, `Graph.ofSimpleGraph`, `Graph.toSimpleGraphOfSimpleGraphIso` (the simplification of `Graph.ofSimpleGraph H` is isomorphic to H), `Graph.Compatible.of_disjoint_edgeSet` (multigraphs with disjoint edge sets are compatible), `Graph.Inc` (an edge and one of its ends, the darts of 3.1); used in 1.1–1.3, 3.1 and 4.1.
- `Mathlib/Combinatorics/Graph/Connected/EdgeCut.lean`: `Graph.edgeCut` (the edges with one end in S and the other outside); used in 8.1.
- Simple graphs: `SimpleGraph.Dart`, `SimpleGraph.Dart.symm`, `SimpleGraph.Dart.symm_involutive`, `SimpleGraph.ConnectedComponent` (3.1, and the components of 4.1 in the companion Lean file); `SimpleGraph.fromRel` (the quotient graph of 1.1); `SimpleGraph.IsTree`, `SimpleGraph.induce` (2.1, 4.1, 6.1); `SimpleGraph.IsAcyclic.ncard_edgeSet_add_one_le_card` (an acyclic graph on a finite nonempty type has fewer edges than vertices; 1.4, 2.1); `SimpleGraph.cycleGraph`, `completeGraph` (1.2, 1.4, 6.1, 6.3); `SimpleGraph.IsContained` (G is isomorphic to a subgraph of H; 6.3); `SimpleGraph.sum_degrees_eq_twice_card_edges` (7.5); `SimpleGraph.lineGraph` (7.2, 7.3); `SimpleGraph.edist`, `SimpleGraph.edist_eq_top_of_not_reachable` (unreachable pairs have extended distance ∞), `SimpleGraph.exists_walk_of_edist_eq_coe` (a finite extended distance is the length of a walk), `SimpleGraph.Walk` (5.1).
- `Mathlib/GroupTheory/Perm/Cycle/Basic.lean`: `Equiv.Perm.SameCycle`; `Mathlib/Logic/Equiv/Basic.lean`: `Function.Involutive.toPerm`; used in 3.1.
- Counting and numbers: `Set.ncard`, `Nat.card` and `finsum` (the counts of 1.1, 3.1 and the weights of 4.1); `Nat.clog` (the least b with aΔ ≤ 2^b; 9.2); `Real.sqrt`, `Real.rpow` and `Real.log` (2.2, 5.3, 7.4, 10.2).
- Probability, for 2.2:
  - `ProbabilityTheory.uniformOn` and `ProbabilityTheory.iIndepFun_pi` (the coordinates of a product measure are independent);
  - `ProbabilityTheory.hasSubgaussianMGF_of_mem_Icc` and `ProbabilityTheory.HasSubgaussianMGF.measure_sum_ge_le_of_iIndepFun` (Hoeffding's inequality);
  - `MeasureTheory.mul_meas_ge_le_integral_of_nonneg` (Markov's inequality);
  - `MeasureTheory.measure_biUnion_finset_le` (the union bound).
- Real analysis: `Real.one_sub_le_exp_neg` (1 − x ≤ e^(−x); 2.2, 9.2); `Real.exp_neg_one_lt_half` (e^(−1) < 1/2; 9.2); `Real.sum_sqrt_mul_sqrt_le` (Cauchy–Schwarz for square roots; 10.1); `Nat.floor_le` (⌊x⌋ ≤ x for x ≥ 0), `Real.tendsto_sqrt_atTop`, `tendsto_inv_atTop_zero` and `tendsto_one_div_atTop_nhds_zero_nat` (the limits of √x, 1/x and 1/n; 7.5).

### From Tau Ceti

- `TauCeti/Combinatorics/Graph/Connectivity/Component.lean`: `Graph.Connected` (a connected multigraph has a vertex), `Graph.connected_iff_toSimpleGraph_connected`, and the component count `Graph.componentCount` of GraphConnectivityAndFlows §1.1; used in 1.1 and 3.1. `TauCeti/Combinatorics/Graph/Isomorphism/Basic.lean`: `Graph.Iso`; used in 1.1 and 3.1.
- `TauCeti/Combinatorics/Graph/Connectivity/Walk/OfSimpleGraph.lean`: `Graph.toSimpleGraph_reachable_iff`; `TauCeti/Combinatorics/Graph/Delete.lean`: `Graph.toSimpleGraphDeleteVertsIso` (vertex deletion commutes with simplification); used in 4.1.
- `TauCeti/Combinatorics/Graph/Union.lean`: `Graph.Compatible.union`; used in 1.3.
- `TauCeti/Combinatorics/Graph/Incidence/Basic.lean`: `Graph.nonloopIncidenceCount` (the non-loop edges at a vertex, parallel edges counted separately); used in 4.2, 7.1 and 8.1.
- `TauCeti/GroupTheory/Perm/OrbitCount/Basic.lean`: `TauCeti.orbitCount` (the number of cycles of a permutation, fixed points included); used in 3.1.
- `TauCeti/Combinatorics/SimpleGraph/Isoperimetric.lean`: `SimpleGraph.isoperimetricConstant`, `SimpleGraph.isoperimetricConstant_le` (i(G) ≤ |∂S|/|S| for nonempty S with 2|S| ≤ n); used in 4.3.
- `TauCeti/Combinatorics/SimpleGraph/StrongProduct.lean`: `SimpleGraph.strongProd`, the strong product of LovaszThetaFunction §3.1, and `SimpleGraph.eq_or_strongProd_adj_iff` (two pairs are equal or adjacent in the product exactly when they are equal or adjacent in each coordinate); used in 6.3.
- Through PlanarMaps §§1.2 and 1.8: `TauCeti.PermutationTriple.eulerChar`, `TauCeti.PermutationTriple.genus`, `TauCeti.PermutationTriple.eulerChar_le_two_mul_card_monodromyOrbits` (χ is at most twice the number of monodromy orbits), `TauCeti.PermutationTriple.even_eulerChar` (χ is even), the transposition lemmas of `TauCeti/GroupTheory/Perm/SwapFactors.lean` on which PlanarMaps §1.8 rests, and `TauCeti.isPretransitive_closure_swap_mul_swap_mul` of `TauCeti/Combinatorics/RibbonGraph/Contraction.lean` (contracting a non-loop edge keeps a ribbon graph connected), which PlanarMaps §1.8 compares with its contraction; used in 3.1 and 3.3 through those sections.

### From TauCetiRoadmap.LaplacianSpectraAndSpanningTrees

- §11.3: `MinorModel G H` (pairwise disjoint connected branch sets, joined by an edge wherever H has one), `IsMinor`, `IsMinor.of_injective`, `IsMinor.trans`; minors in steps (deleting an edge, deleting an isolated vertex, contracting an edge); K₃ is a minor iff there is a cycle. Used in 1.2, 1.4, 2.1, 2.2, 3.3, 5.3 and 10.3.

### From TauCetiRoadmap.GraphConnectivityAndFlows

- Conventions 2: multigraphs as Mathlib's `Graph`, their finiteness and `Graph.toSimpleGraph`; used throughout.
- §1.1: components and `Graph.componentCount`, isomorphisms `Graph.Iso`, the union `Graph.Compatible.union`, and the correspondence of reachability with the simplification; used in 1.1, 1.3, 3.1 and 4.1.
- §1.2: edge cuts and deletion of edges; used in 4.1.

### From TauCetiRoadmap.PlanarMaps

- §1.1: `CombinatorialMap` with fields σ and α, `facePerm` = σα, vertices, edges and faces as cycles, `multigraph`, and the face degrees summing to the number of darts; used in 3.1 and 3.2.
- §1.2: `eulerChar`, `genus`, χ ≤ 2c and evenness of χ; used in 3.1.
- §1.8: the number of components and the total genus c − χ/2 of a map of any genus, connected or not, a natural number equal to the genus of a connected map; first-return maps; the deletion and the contraction of a non-loop edge, which exist and are unique, with their numbers of edges, vertices and faces, the total genus not increasing under deletion, and fixed under contraction and under deletion of an edge whose two darts lie in different faces; used in 3.1 and 3.3.

### From TauCetiRoadmap.ExpanderGraphs

- §1.1: the isoperimetric constant `SimpleGraph.isoperimetricConstant` and its bound by any admissible set; used in 4.3 and 7.5.

### From TauCetiRoadmap.LovaszThetaFunction

- §3.1: `strongProd`, the strong product of simple graphs, in which distinct pairs are adjacent when each coordinate is equal or adjacent; used with a complete second factor in 6.3.

## References

- [AST] N. Alon, P. Seymour, R. Thomas, *A Separator Theorem for Graphs with an Excluded Minor and its Applications*, copy on the first author's page, which prints no venue and no page numbers. Cited by theorem, proposition, lemma and section numbers. The journal version is *A separator theorem for nonplanar graphs*, J. Amer. Math. Soc. 3 (1990), DOI 10.1090/S0894-0347-1990-1065053-0.
- [JLS] G. Joret, W. Lochet, M. T. Seweryn, *Edge Separators for Graphs Excluding a Minor*, Electron. J. Combin. 30(4) (2023), #P4.12, DOI 10.37236/11744. Printed page numbers.
- [AKS] N. Alon, M. Krivelevich, B. Sudakov, *Complete minors and average degree – a short proof*, arXiv:2202.08530v2. Published in J. Graph Theory 103 (2023), no. 3, 599–602. Cited by the theorem numbers and page numbers of the arXiv version.
- [Diestel6Ch7] R. Diestel, *Graph Theory*, sixth edition, Chapter 7 (Extremal graph theory), free preview on the author's page. Printed page numbers.
- [OAI26lib] OpenAI, the formal library of the repository openai/math at commit 25d68c0, folder lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal; machine-written and unrefereed, cited by file and declaration name.
