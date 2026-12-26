# Roadmap: local certification of graph properties

**Summary.** The end goals this roadmap was written for are arithmetic statements made given named inputs: that line-bundle classes span the Frobenius-fixed part of the ℓ-adic H²(1) of a smooth projective scheme of dimension at most 2 over a finite field, and that abelian varieties over global function fields have finite Ш and satisfy the rank and leading-coefficient formula (DivisorClassesOnSurfacesOverFiniteFields), with the statements on zeros, rank and Ш of ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness. They are reached through the failure of the patch rule in NoPatchRuleByDiagonalization (through PlanarPricesInPositiveCharacteristic for the first two, ArithmeticTensorProductFormula for the others), whose diagonal argument runs on schemes with exactly one accepted labelling on maps with four ports and values in ℕ, stated by NoPatchRuleByDiagonalizationPartIII. This roadmap is general graph theory: it states those schemes for any number of ports and any commutative monoid, within the theory of local certification, and proves no arithmetic.

A prover writes a label at each vertex and a verifier, run at each vertex on what it sees within a fixed radius, accepts or rejects; a scheme certifies a property when each instance with it has a labelling accepted everywhere and each other instance rejects every labelling somewhere. Instances are graphs with injective identifiers in ℕ and inputs, graphs with port numberings, and port maps with k ports (involutions of the pairs (vertex, port), whose fixed pairs are stubs), on vertex sets that may be infinite where a route allows.

The headline theorems:

- *Spanning trees.* On a connected graph with identifiers and a selected set T of edges, the radius-one test on pairs (root identifier, distance) accepts a labelling exactly when T is a spanning tree and the labelling is v ↦ (id(r), dist_T(v, r)) for a vertex r.
- *Lower bounds.* For an odd number of vertices, non-bipartiteness, exactly one marked vertex and a selected spanning tree, every scheme of radius r on a class containing every m-cycle with identifiers in {1, …, m²} and any inputs from nonempty sets has (q·2^(s(n)+1))^(4r+2) > (2/3)√n for n ≥ 4r + 3 (n odd for the first two; q = 2 for marks, 1 otherwise), so s(n) is not o(log n). On finite connected graphs with identifiers, having an automorphism other than the identity has no scheme of any radius with labels of o(n²) bits.
- *Exactly one accepted labelling.* On a port map with k ≥ 1 ports and roots R, on any vertex set, at most one labelling by depths and ports passes the parent test, the distances to R with the least ports towards R, and one passes exactly when every vertex reaches R. On a finite connected map with one root exactly one labelling passes the sum check, for weights in any commutative monoid, and it gives every vertex the total weight.
- *Block systems at radius one.* On a finite port map with k ports partitioned into connected blocks led by injective names, a system of equations in the block totals with exactly one solution compiles, through any sum scheme that covers the map and the weights, to a radius-one test that exactly one labelling passes, and its headers are that solution.

It uses Mathlib's simple graphs and trees, the coverings of ExpanderGraphs, the depth-first forests of GraphSearchStructure and the asymmetry count of GraphSymmetryAndCayleyGraphs; port maps are the involutive rotation maps of ExpanderConstructions on any vertex set, and NoPatchRuleByDiagonalizationPartIII states the triangular lemma and the four-port forms of Layer 4.

## How to read the build

Layer 1 below sets up instances, views, environments and coverings, the models of verifiers and the passages between them, and locally checkable labellings. Layer 2 certifies spanning trees by distances and by parent pointers, develops rooted forests (subtree totals in any commutative monoid, interval numbers, depth-first times) and certifies sums, counts and distinct names. Layer 3 gives the universal schemes and the lower bounds on label size. Layer 4 treats schemes with exactly one accepted labelling: composition, parent labels by depth and least port, sum and name schemes, sum schemes as a class, and block systems compiled to radius one. Layers 2 and 3 use Layer 1; Layer 4 uses Layer 1 and the rooted forests of 2.3–2.4, so it can be built beside Layer 3.

## Conventions

- **Notation.** [m] = {0, …, m − 1}, the Lean `Fin m`; #X is the number of elements of X; [P] is 1 if P holds and 0 otherwise; an empty sum is 0. log₂ is `Real.logb 2`, and ⌈log₂ L⌉ is `Nat.clog 2 L`.
- **Graphs and distances.** A graph is a Mathlib `SimpleGraph V` on a type V, which may be infinite. N(v) is `G.neighborSet v`; for a locally finite graph (`SimpleGraph.LocallyFinite`) deg v is `G.degree v`, and "maximum degree at most k" means deg v ≤ k for every v. The hop distance is the extended distance `SimpleGraph.edist`, with values in ℕ∞, equal to ⊤ between vertices in different components; the ball of radius r at v is B(v, r) = {u : edist(v, u) ≤ r}. Mathlib's `SimpleGraph.dist` is 0 between vertices in different components (`SimpleGraph.dist_eq_zero_of_not_reachable`), so it is used only on connected graphs. When V is finite, n = #V.
- **Connectivity.** A graph is connected in the sense of Mathlib's `SimpleGraph.Connected`: nonempty, and any two vertices are joined by a walk. A port map is connected when any two vertices are joined by a walk (`SimpleGraph.Preconnected` of its underlying graph, 1.2), so the map on the empty set is connected.
- **Identifiers and inputs.** Identifiers are injective maps id : V → ℕ; a bound "identifiers below N" is a hypothesis where it is used. Vertex inputs lie in a set X and edge inputs in a set Y.
- **Labels and sizes.** Labels lie in a set Λ. Where a size in bits is stated, labels are bit strings (`List Bool`) and the size of a labelling of a finite set is the length of its longest label (0 on the empty set). A set of L labels is written at the fixed width ⌈log₂ L⌉. Among L distinct bit strings one has length at least log₂(L + 1) − 1, since fewer than 2^b strings are shorter than b. Label sizes take values in ℕ∞ (1.5).
- **Monoids.** "Commutative monoid" means an additive one, Mathlib's `AddCommMonoid`; no cancellation is assumed anywhere.
- **Ports.** Ports are numbered from 0: a vertex of degree d has the ports 0, …, d − 1, and a port map with k ports has the ports [k] at every vertex.
- **Routes.** Every route is complete from Mathlib, Tau Ceti, the cited roadmaps and earlier sections, except that of 3.6, whose statement is exact and whose route is an outline of the proof of [GS] Theorem 6.1.
- **The formal library.** OAI26lib is the formal library of the repository openai/math at commit 25d68c0, folder `lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal/`. It is machine-written and unrefereed and is cited by file and declaration name. It proves forms of 1.2–1.3, 2.3–2.4 and Layer 4 with four ports, names in [M] and values in ℕ; each locator says which form. No route below rests on it.
- **Formal statements.** `Suggested.lean` states the headline theorems against the pinned Mathlib: 2.1(a)–(b), the working forms of 3.5 and 3.6, 4.3(b)–(c), 4.5(a)–(b) and 4.8. The definitions they need are made there: instances with identifiers, isomorphic views and verifiers of radius r (1.1, 1.3, 1.5), port maps, their underlying graphs, environments and partitions into connected blocks (1.2, 1.3), the test of 2.1, the parent test (4.3), rows and their checks (4.5), sum schemes (4.6), masked environments (4.7) and block systems with their compiled test (4.8). Each section with a declaration names it in a sentence "Lean: …". The other targets and every Check are stated here only.

## Layer 1: Instances, schemes and locally checkable labellings

This layer fixes what a vertex sees and what a scheme is. Instances are graphs with identifiers, with or without port numbers, and port maps; a vertex sees a view of fixed radius, a star, or an environment. Coverings of port maps leave environments unchanged, which limits every test that reads no identifier. The models of verifiers are compared, and schemes are matched with locally checkable labellings.

### 1.1 Graphs with identifiers, inputs and port numberings

Define an *instance with identifiers* on a type V as a graph G on V with an injective id : V → ℕ, vertex inputs x : V → X and edge inputs y : E(G) → Y, where E(G) is `G.edgeSet`; each vertex knows the inputs of its edges. An *isomorphism* of such instances is a graph isomorphism (Mathlib `SimpleGraph.Iso`) that keeps id, x and y.

For a locally finite G, a *port numbering* is a family of bijections port_v : N(v) → [deg v], one for each vertex v. An *instance with port numbers* is an instance with identifiers whose graph is locally finite, with a port numbering; an *anonymous instance with port numbers* is a locally finite graph with inputs and a port numbering, and no identifiers. Isomorphisms of these instances also keep the ports: port_(e(v))(e(u)) = port_v(u).

API:

- Instances transport along equivalences V ≃ W, and every instance on a finite type with n elements is isomorphic to one on [n].
- The instance induced on U ⊆ V has the graph `G.induce U`, the restricted identifiers and inputs and, when there are port numbers, for each of its edges the two ports that edge has in G; a vertex of U may have ports whose edges leave U, so these ports are not a port numbering of the induced graph.
- Every locally finite graph has a port numbering: each N(v) is finite with deg v elements.

Lean: `IdInstance`, an instance with identifiers, whose edge inputs are a map on unordered pairs of vertices that is read on the edges of the graph only.

Locator: [GS] Sect. 2, p. 3 and Sect. 2.1, pp. 5–6 (identifiers, labelled graphs); [GS] Sect. 7.1, pp. 25–26 (port numberings); [F] Sect. 3, pp. 5–6 (identifiers, inputs).

*Needs:* Mathlib `SimpleGraph`, `SimpleGraph.Iso`, `SimpleGraph.LocallyFinite`, `SimpleGraph.degree`, `SimpleGraph.induce`.

**Checks.**

- The cycle on m ≥ 3 vertices v₀, …, v_(m−1) (Mathlib's `SimpleGraph.cycleGraph m`) with port 0 of v_i towards v_(i−1) and port 1 towards v_(i+1), indices modulo m, is a port numbering: each N(v_i) has two elements and they get the ports 0 and 1.
- An isomorphism of instances must keep identifiers: on K₂ with identifiers 3 and 8 the swap of the two vertices is a graph automorphism but not an isomorphism of the instance.

### 1.2 Port maps with k ports

Fix k ∈ ℕ. Define a *port map with k ports* on a type V (`PortMap`) as an involution flip of the set of darts V × [k] (Mathlib `Function.Involutive`). It is an involutive rotation map with port set [k] in the sense of ExpanderConstructions, on a vertex type that need not be finite. A dart d with flip d = d is a *stub*. The *peer* of v at port i is the vertex of flip(v, i) and the *back port* at i is the port of flip(v, i); at a stub the peer is v and the back port is i. A *loop* is a pair of ports i ≠ j of one vertex v with flip(v, i) = (v, j); *parallel edges* are two darts of one vertex partnered with darts of one other vertex.

The *underlying graph* of a port map is the simple graph on V in which distinct vertices u and w are adjacent when flip carries a dart of u to a dart of w. Walks, connectivity and the hop distance of the map are those of its underlying graph. The map *induced* on U ⊆ V has the darts U × [k] and the flip of G where it stays in U; a dart whose partner leaves U becomes a stub. For p : V → I, the *blocks* of p are the fibres p⁻¹(i), and p is a *partition into connected blocks* when each block induces a connected map.

API:

- flip is a bijection, and flip(peer, back port at i) = (v, i) for every dart (v, i).
- Adjacency in the underlying graph is symmetric. Stubs and loops give no edge. Two vertices are joined by a walk exactly when they are related by the reflexive-transitive closure of "some dart of u is partnered with a dart of w".
- For a finite V and distinct u, w, the vertices are adjacent exactly when Tau Ceti's `TauCeti.adjCount` of flip at (u, w) is not 0; that count is symmetric (`TauCeti.isSymm_adjCount`).
- The induced map is a port map. Its underlying graph is the induced subgraph of the underlying graph on U. The peer of v ∈ U at i in the induced map is the peer in the map when it lies in U, with the same back port, and v with back port i otherwise.
- Port maps transport along equivalences e : V ≃ W. An *isomorphism* of port maps is an equivalence e with flip_W(e(v), i) = (e(u), j) exactly when flip_V(v, i) = (u, j); it keeps ports, stubs, loops, adjacency and induced maps.

Lean: `PortMap`, with its underlying graph `PortMap.graph` (Mathlib's `SimpleGraph.fromRel` of the relation "some dart of u is partnered with a dart of w") and partitions into connected blocks `PortMap.IsConnectedPartition`, each block inducing a preconnected subgraph of the underlying graph.

Prove:

- *From port numberings.* Let G be a graph of maximum degree at most k with a port numbering. Setting flip(v, port_v(u)) = (u, port_u(v)) for adjacent u, v and flip(v, i) = (v, i) for i ≥ deg v defines a port map with k ports, without loops or parallel edges, whose underlying graph is G. So for nonempty V the map is connected exactly when G is connected.
- *Back to graphs.* Conversely, a port map with no loop and no parallel edges has an underlying graph of maximum degree at most k, in which deg v is the number of non-stub ports of v, and numbering the non-stub ports of each vertex in increasing order gives a port numbering of it.

Route: unwind the definitions. The first map is an involution because flip(u, port_u(v)) = (v, port_v(u)). In the converse, the non-stub ports of v correspond bijectively to N(v), as there are no loops and no parallel edges.

Locator: [GS] Sect. 7.1, pp. 25–26 (the port-numbering model); OAI26lib Map.lean (Map, Map.Adj, Map.Reach, Map.Preconn, Map.induce, Map.Part): the form with k = 4. Port maps with any number k of ports as a class of instances are written here.

*Needs:* 1.1; Mathlib `Function.Involutive`, `SimpleGraph.fromRel`, `SimpleGraph.Preconnected`, `SimpleGraph.induce`, `Relation.ReflTransGen`; Tau Ceti `TauCeti.adjCount`, `TauCeti.isSymm_adjCount`.

**Checks.**

- One vertex v with k = 2 and flip(v, 0) = (v, 1): a loop. The peer is v at both ports, with back ports 1 and 0. The underlying graph has no edge and the map is connected.
- One vertex with k stubs: every peer is v, with back port the port itself; the map is connected.
- The port numbering of the cycle in the Checks of 1.1, with k = 3, gives flip(v_i, 1) = (v_(i+1), 0) and stubs at port 2; its underlying graph is the cycle.
- Two vertices u, w with flip(u, 0) = (w, 0) and flip(u, 1) = (w, 1) have parallel edges: the underlying graph is K₂, of degree 1 at each vertex, while each vertex has two non-stub ports. So the converse needs "no parallel edges".
- The empty map is connected while the empty graph is not `SimpleGraph.Connected`; this is why the first statement assumes V nonempty.

### 1.3 Views, stars and environments

Let λ : V → Λ be a labelling and r ∈ ℕ. For an instance of 1.1, the *view of radius r* at v is the instance induced on B(v, r), with v marked, its identifiers if there are any, its vertex and edge inputs, the restriction of λ and, when there are port numbers, the two ports of each of its edges. An isomorphism of views is an isomorphism of these induced instances that keeps the labels and the ports and takes the marked vertex to the marked vertex.

The *star* at v consists of id(v), x(v), λ(v) and, for each neighbour u, the record id(u), x(u), λ(u), the input of the edge vu and, when there are port numbers, its two ports port_v(u) and port_u(v). Two stars are isomorphic when their own entries agree and a bijection between the neighbourhoods keeps the records. The *proof-labelling star* at v keeps id(v), x(v), λ(v) and, for each incident edge vu, the edge input, its two ports and λ(u): it omits the identifiers and the vertex inputs of the neighbours.

For a port map, the *environment* of λ at v (`PortMap.env`) is λ(v) together with, for each i ∈ [k], the label of the peer at i and the back port at i. An environment over Λ is thus an element of Λ × ([k] → Λ × [k]). A vertex of a port map sees its environment and its own input, and no identifier.

API:

- Views, stars and environments are carried to one another by isomorphisms of instances and of port maps.
- The view of radius r determines the view of every radius r′ ≤ r, as the instance it induces on the smaller ball. The view of radius 1 determines the star and the proof-labelling star.
- Environments are natural in the labels: the environment of g ∘ λ is that of λ with g applied to every label.
- At a stub (v, i) the entry at port i is (λ(v), i).
- For U ⊆ V and v ∈ U, the environment at v in the map induced on U is that of λ in the map, with the entry at every port whose peer lies outside U replaced by (λ(v), i).
- With #Λ = L there are L·(L·k)^k environments over Λ.

Lean: `IdInstance.IsoViews`, isomorphic views of radius r on instances with identifiers, with balls for `SimpleGraph.edist`; `Env`, environments over Λ, with `Env.map`, the naturality in the labels; and `PortMap.env`.

Locator: [GS] Sect. 2.1, pp. 5–6 (balls and the restriction of a proof to a ball); [F] Sect. 3, p. 5 (the neighbourhood at distance T); OAI26lib Map.lean (Env, Map.env, Map.env_map, Env.card): the form with k = 4.

*Needs:* 1.1, 1.2; Mathlib `SimpleGraph.edist`, `SimpleGraph.induce`.

**Checks.**

- Two isolated vertices u and w: B(u, 0) = {u}. The ball {x : dist(u, x) ≤ 0} built with Mathlib's `dist` is {u, w}, since dist(u, w) = 0, so the view of radius 0 would see w.
- On the path a – b – c, the view of radius 1 at a has the vertices a and b and the one edge ab; the edge bc is not in it, although b has a port towards c.
- With k = 4 and L = 2 there are 2·8⁴ = 8192 environments.

### 1.4 Coverings

Define a *covering* of port maps with k ports as a map φ : V_H → V_G with flip_G(φ(u), i) = (φ(w), j) whenever flip_H(u, i) = (w, j); inputs are pulled back, x_H = x_G ∘ φ. A covering need not be surjective.

Prove:

- *Environments pull back.* For every labelling λ of G, the environment of λ ∘ φ at u in H equals the environment of λ at φ(u) in G.
- Coverings map stubs to stubs and loops to loops, and they compose.
- *Graph coverings.* Let G be a graph of maximum degree at most k with a port numbering and φ : H → G a covering in the sense of ExpanderGraphs §5.1 (Tau Ceti `SimpleGraph.Hom.IsCovering`: a surjective homomorphism mapping each N(u) bijectively onto N(φ(u)); H is called a lift of G). Then H has maximum degree at most k, port_u(w) = port_(φ(u))(φ(w)) is a port numbering of H, and φ is a covering of the port maps of 1.2.

Route: in the first statement the entry at port i is λ(φ(w)) with back port j, the entry of λ at φ(u). For graph coverings, φ maps N(u) bijectively onto N(φ(u)) (`SimpleGraph.Hom.IsCovering.bijOn_neighborSet`), so deg u = deg φ(u) and the pulled-back numbering is a bijection N(u) → [deg u]; the ports i ≥ deg u are stubs on both sides.

Locator: [GS] Sect. 7.1, pp. 25–26 (lifts and the port-numbering model).

*Needs:* 1.2, 1.3; ExpanderGraphs §5.1; Tau Ceti `SimpleGraph.Hom.IsCovering`, `SimpleGraph.Hom.IsCovering.bijOn_neighborSet`.

**Checks.**

- For m ≥ 3, v ↦ v mod m is a covering of the cycle on 2m vertices onto the cycle on m vertices. With the ports of the Checks of 1.1 on both cycles, the pulled-back numbering is the numbering of the 2m-cycle, and the environments agree.
- The map from the path on three vertices onto K₂ sending the ends to one vertex is a surjective homomorphism but not a covering: the middle vertex has two neighbours with one image. Its ports do not match either: the middle vertex has two non-stub ports and its image one.

### 1.5 Verifiers, schemes and label size

Fix a kind of instance (one of the three of 1.1, or port maps with k ports and vertex inputs), a class F of instances of that kind closed under isomorphism, a property P ⊆ F closed under isomorphism, and a set Λ of labels.

Define:

- A *verifier* with labels in Λ assigns to each I ∈ F, each labelling λ : V → Λ and each v ∈ V a decision, accept or reject. A labelling is *accepted* when it is accepted at every vertex.
- A verifier on instances of 1.1 has *radius r* when its decisions at v and at v′ agree whenever the views of radius r at v and v′ are isomorphic. It is a *star verifier* when they agree whenever the stars are isomorphic, and a *proof-labelling verifier* when they agree whenever the proof-labelling stars are isomorphic.
- On port maps, a *local test* is a predicate T on pairs (environment over Λ, input); its verifier accepts λ at v when T holds at (environment of λ at v, x(v)).
- (Λ, A) is a *scheme* for P on F when it is *complete* (every I ∈ P has an accepted labelling) and *sound* (on every I ∈ F not in P no labelling is accepted); the scheme *certifies* P on F. A *prover* is a map choosing an accepted labelling on each instance of P.
- For Λ ⊆ `List Bool`, the *label size* of a scheme is s : ℕ → ℕ∞, where s(n) is the supremum, over the instances of P with n vertices, of the least size of an accepted labelling (which exists by completeness). The supremum of the empty family is 0, and s(n) may be ⊤. For a verifier of radius r, a star verifier or a local test it suffices to range over instances on [n], as P is closed under isomorphism and such verifiers carry accepted labellings along isomorphisms (API below).

The verifiers of radius r are the local verifiers of [GS] Sect. 2.1, which [GS] Definition 2.2 uses, and the locally checkable proofs of [F] Definition 4; the proof-labelling verifiers are the proof-labelling schemes of [F] Definition 3 and [GS] Sect. 3.1, with the ports and edge inputs of the incident edges added.

API:

- A verifier of radius r has radius r′ for every r′ ≥ r.
- A scheme for P on F is a scheme for P ∩ F′ on every class F′ ⊆ F closed under isomorphism.
- For a verifier of radius r, a star verifier or a local test, accepted labellings are carried along isomorphisms of instances; so for every verifier of these kinds the instances with an accepted labelling form a class closed under isomorphism.

Lean: `IdVerifier`, a verifier on the instances with identifiers on every vertex type of the lowest universe, the decision "accept" being a proposition; `IdProperty`, a property of such instances; and `IdVerifier.HasRadius`, verifiers of radius r.

Locator: [GS] Sect. 2.1 and Definition 2.2, pp. 5–6; [GS] Sect. 3.1, p. 8; [F] Definitions 2–6, pp. 6–7.

*Needs:* 1.1, 1.2, 1.3; Mathlib `ENat`, `List`.

**Checks.**

- The scheme for P = F with Λ = `List Bool` whose verifier accepts every labelling has s(n) = 0 for every n with an instance on n vertices: the labelling by empty strings is accepted. Measuring instead the largest size of an accepted labelling would give ⊤ for every n ≥ 1.
- If P has no instance with n vertices, s(n) = 0, the supremum of the empty family.
- Three distinct bit strings include one of length at least log₂ 4 − 1 = 1, since the only string of length 0 is the empty one.

### 1.6 Passages between the models and products

Prove:

- (a) *Models.* A star verifier and a proof-labelling verifier have radius 1, and a proof-labelling verifier is a star verifier. A local test on the port maps of graphs of maximum degree at most k (1.2), read on graphs with port numbers, has radius 1. So a scheme in a more restricted model is a scheme in a less restricted one with the same labels, and a lower bound on label size for the less restricted model holds for the more restricted one.
- (b) *Adding identifiers and inputs.* On instances with identifiers and vertex inputs in X, a star verifier A with labels in Λ gives a proof-labelling verifier with labels in Λ × ℕ × X: v checks that the second and third entries of its label are id(v) and x(v), rejects when the star read from the labels is the star of no instance of F under any labelling, and otherwise takes A's decision at any vertex of an instance of F, under a labelling, where the star is isomorphic to it. It certifies the same property, and each label grows by an identifier and an input.
- (c) *Products.* If (Λ₁, A₁) of radius r₁ certifies P₁ and (Λ₂, A₂) of radius r₂ certifies P₂ on F, then (Λ₁ × Λ₂, A₁ and A₂), of radius max(r₁, r₂), certifies P₁ ∩ P₂.

Route. (a) The star and the proof-labelling star are functions of the view of radius 1. The environment at v in the port map of a graph is read from the view of radius 1: the entry at a port i < deg v is the label and the far port of the neighbour at i, and the ports i ≥ deg v are stubs, deg v being the number of neighbours in the view. (b) The proof-labelling star contains the edge inputs and both ports of every incident edge. The decision is well defined, as A agrees on isomorphic stars, and depends only on the proof-labelling star. In an accepted labelling the added entries are the true identifiers and inputs, so the star read from the labels is the true star, a star of an instance of F, and A accepts the first entries everywhere. The labelling with the true entries added is accepted wherever the old one was. (c) Componentwise, with (a)'s first clause and the API of 1.5.

Locator: [GS] Sect. 2.1 and Definition 2.2, pp. 5–6; [GS] Sect. 3.1, p. 8 (the gap between the models closed by adding the hidden local data to the proofs); [F] Definitions 2–6, pp. 6–7.

*Needs:* 1.2, 1.3, 1.5.

**Checks.**

- On K₂ with identifiers 3 and 8, take the star verifier "my label equals the larger identifier of my star". The verifier of (b) rejects the labelling ((8, 8, x), (8, 8, x)) at the vertex with identifier 3, whose second entry is not its identifier, and accepts ((8, 3, x), (8, 8, x)). If the label of the vertex 8 claims the identifier 3, the star read at the vertex 3 has two vertices with identifier 3, the star of no instance, and the vertex 3 rejects by the added clause, without which its decision would not be defined.

### 1.7 Anonymous tests are fooled by coverings

Prove: let F be a class of port maps with k ports and inputs, and (Λ, A) a scheme for P on F given by a local test. If G ∈ P, H ∈ F and H covers G (1.4), then H ∈ P. Hence no local test certifies, on the connected port maps with k ≥ 2 ports and inputs in {0, 1}, that exactly one vertex has input 1. The same holds on the nonempty connected port maps with k ≥ 2 ports and inputs in {0, 1}; this is what the route proves, and it implies the previous sentence by the API of 1.5. The previous sentence also holds for a trivial reason, as the connected port maps include the empty map: it is connected (Conventions), has no vertex of input 1, and its empty labelling is accepted.

Route: if λ is accepted on G, then λ ∘ φ is accepted on H by 1.4, so soundness excludes H ∉ P. For the example, let m ≥ 3, mark one vertex of the port map of the m-cycle (1.2, with stubs at the ports i ≥ 2) and pull the inputs back to the 2m-cycle (the Checks of 1.4): the marked m-cycle has the property, and the 2m-cycle is nonempty and connected, covers the m-cycle, and has two vertices of input 1.

Locator: [GS] Sect. 7.1, p. 26 (a port-numbering verifier is fooled by a lift).

*Needs:* 1.2, 1.4, 1.5.

**Checks.**

- With the ports of the Checks of 1.1 on both cycles, the 6-cycle covers the triangle (the Checks of 1.4). With the input 1 at one vertex of the triangle, the 6-cycle gets the input 1 at two opposite vertices, so the two instances agree on every environment and input and differ on the property.

### 1.8 Locally checkable labellings

Define a *labelling problem* on F with outputs in a set O as a map Π giving each I ∈ F a set Π(I) of maps V → O, its solutions. It is *locally checkable at radius r* when some verifier A of radius r, reading the output as the label, accepts y at every vertex exactly when y ∈ Π(I). Bounded degree and finitely many outputs are not assumed.

Prove:

- (a) If Π is locally checkable at radius r by A, then (O, A) is a scheme of radius r for {I ∈ F : Π(I) ≠ ∅}, whose accepted labellings on I are the solutions.
- (b) If (Λ, A) of radius r certifies P on F, the problem of its accepted labellings is locally checkable at radius r, and P is the set of instances where it has a solution. So P has a scheme of radius r with labels in Λ exactly when P is the set of instances on which some problem locally checkable at radius r with outputs in Λ has a solution.
- (c) If Π is locally checkable at radius r and the instances of F have vertex inputs in O, the property that the input of an instance is a solution is certified at radius r with a single label, of zero bits, by A read on the inputs.

Route: the definitions; in (a) the property is closed under isomorphism by the API of 1.5.

Locator: [GS] Sect. 3, p. 7 and Table 2, p. 5 (problems checkable in this sense need no proof bits); [GS] Sect. 2.2, p. 6 (colourings as proofs); [F] Sect. 2, p. 4 and Sect. 4.2, p. 8 (writing a solution into the certificates).

*Needs:* 1.5.

**Checks.**

- The proper colourings V → [c] (Mathlib `SimpleGraph.Coloring`) are locally checkable by a star verifier. By (a), c-colourability (`SimpleGraph.Colorable c`) has a scheme with labels in [c], of ⌈log₂ c⌉ bits, and bipartiteness (`SimpleGraph.IsBipartite`) one of 1 bit.
- The triangle has no proper 2-colouring, so every labelling by [2] is rejected at some vertex; the hexagon has two.

### Examples

- The port map of the m-cycle and its covering by the 2m-cycle (1.2, 1.4) with the failure of leader election by local tests (1.7).
- Colourings as locally checkable labellings, and bipartiteness with one bit (1.8).

### Dependencies

1.1 uses Mathlib only. 1.2 uses 1.1 and Tau Ceti's adjacency counts; 1.3 uses 1.1–1.2. 1.4 uses 1.2–1.3 and ExpanderGraphs §5.1. 1.5 uses 1.1–1.3; 1.6 uses 1.2, 1.3 and 1.5; 1.7 uses 1.2 and 1.4–1.5; 1.8 uses 1.5.

## Layer 2: Spanning trees, rooted forests and aggregates

A spanning tree certified by distances lets every vertex trust that one vertex is distinguished and that information can be summed along the tree. This layer certifies spanning trees by distances (2.1) and by parent pointers (2.2), develops rooted forests given by parent maps (2.3–2.5), and combines the two into schemes for sums, counts and names (2.6).

### 2.1 A spanning tree certified by the root's identifier and the distance

Let G be a connected graph with identifiers, finite or infinite, whose edge inputs in {0, 1} select a spanning subgraph T ≤ G; the T-neighbours of v are its neighbours in T. Labels are pairs (a, d) of natural numbers. The star verifier at v accepts when:

1. every neighbour of v in G has a label with first entry a(v);
2. if d(v) = 0, then a(v) = id(v) and every T-neighbour has d = 1;
3. if d(v) ≥ 1, exactly one T-neighbour has d = d(v) − 1 and every other T-neighbour has d = d(v) + 1.

Prove:

- (a) If T is a tree (`SimpleGraph.IsTree`), then for every r ∈ V the labelling v ↦ (id(r), dist_T(v, r)) is accepted.
- (b) If some labelling is accepted, then T is a tree, exactly one vertex r has d(r) = 0, and the labelling is v ↦ (id(r), dist_T(v, r)). So the accepted labellings correspond to the vertices when T is a spanning tree, there are none otherwise, and the scheme certifies on connected graphs with identifiers that the selected edges form a spanning tree.
- (c) With n vertices and identifiers below N, the labels of (a) lie in [N] × [n], of ⌈log₂ N⌉ + ⌈log₂ n⌉ bits.

Route. (a) In a tree the T-neighbours of v ≠ r are its neighbour towards r, one step closer, and the others, one step farther; those of r are at distance 1. (b) From v with d(v) ≥ 1 step to the T-neighbour with d(v) − 1; after d(v) steps a vertex with d = 0 is reached along T. Each such vertex has identifier a by condition 2; a is the same at all vertices by condition 1 and the connectivity of G; identifiers are injective; so exactly one vertex r has d = 0 and every vertex is joined to r in T. On a cycle of T, a vertex of largest d has two cycle neighbours with d at most its own, which condition 2 forbids if d = 0 and condition 3 forbids otherwise, as both would have d − 1. So T is a tree, the descent from v is its path to r and d(v) = dist_T(v, r) (`SimpleGraph.isTree_iff_existsUnique_path`). No finiteness is used. (c) Distances in a tree on n vertices are below n.

Lean: `SpanningTreeTest`, the star verifier, and `spanningTreeTest_iff`, which states (a) and (b) together: on a connected graph with injective identifiers and T ≤ G, a labelling is accepted exactly when T is a tree and the labelling is v ↦ (id(r), dist_T(v, r)) for some r.

Locator: [F] Sect. 4.2, pp. 8–9 (the scheme, its soundness and its size); [GS] Sect. 5.1, p. 11.

*Needs:* 1.1, 1.3, 1.5; Mathlib `SimpleGraph.IsTree`, `SimpleGraph.IsAcyclic`, `SimpleGraph.isTree_iff_existsUnique_path`, `SimpleGraph.dist`.

**Checks.**

- On all connected graphs on at most four labelled vertices, with every selection of edges and all labellings whose first entries lie among the identifiers and one further value and whose distances are at most n, an accepted labelling exists exactly when the selection is a spanning tree, and then there are exactly n of them. On four vertices the connected labelled graphs number 38 (16 trees, 15 with four edges, 6 with five, 1 with six), so there are 16·2³ + 15·2⁴ + 6·2⁵ + 2⁶ = 624 pairs of a graph and a selection.
- Connectivity of G is needed: on two components, each with a spanning tree selected, the roots of the two trees with their distinct identifiers give an accepted labelling, although the selection is not a spanning tree.

### 2.2 Parent pointers and one marked vertex

Let G be a connected graph with identifiers and a port numbering, finite or infinite, with vertex inputs m : V → {0, 1}. Labels are triples (a, d, q) of natural numbers. The star verifier at v accepts when:

1. every neighbour's label has first entry a(v);
2. if d(v) = 0, then a(v) = id(v) and m(v) = 1;
3. if d(v) ≥ 1, then m(v) = 0, q(v) < deg v, and the neighbour at port q(v) has d = d(v) − 1.

Prove:

- (a) If exactly one vertex r has m(r) = 1, then for every spanning tree T ≤ G (one exists by `SimpleGraph.Connected.exists_isTree_le`) the labelling by id(r), the distance to r in T and the port towards the next vertex of the T-path to r (q = 0 at r) is accepted.
- (b) If some labelling is accepted, exactly one vertex r is marked; the edges from each v ≠ r to its neighbour at port q(v) form a spanning tree of G; and the walk along these pointers reaches r from v in exactly d(v) steps, so d(v) ≥ dist(v, r).
- (c) With n vertices, identifiers below N and maximum degree Δ, the labels of (a) lie in [N] × [n] × [max(Δ, 1)].
- (d) *Variant by identifiers.* On graphs with identifiers and no port numbers, let the pointer be the parent's identifier and read condition 3 as "some neighbour has identifier q(v) and d = d(v) − 1"; (a) and (b) hold with the neighbour of identifier q(v) in place of the neighbour at port q(v). On port maps with k ≥ 1 ports the pointer is a port in [k] read through the environment; 4.3 states that form with a unique accepted labelling.

Route. (a) Unwinding. (b) The pointer walk from v lowers d by 1 at each step and reaches a vertex with d = 0, which is marked by condition 2 and has identifier a; a is constant by condition 1 and connectivity, so exactly one vertex r has d = 0, and by condition 3 a marked vertex has d = 0. Each v ≠ r owns the edge to its pointer, whose other end has d smaller by one; on a cycle of such edges a vertex of largest d would own both of its cycle edges. So the pointer edges form a forest, connected through r, as in the route of 2.1. (d) The same, with the injectivity of identifiers locating the pointed neighbour.

Locator: [F] Sect. 4.2, p. 9 (a unique vertex with a property, by a spanning tree rooted at it with parent identifiers) and Sect. 2, p. 4 (parent pointers with distances detect cycles); [GS] Sect. 5.1, p. 11 (leader election through a spanning tree rooted at the leader).

*Needs:* 1.1, 1.3, 1.5, 2.1; Mathlib `SimpleGraph.Connected.exists_isTree_le`, `SimpleGraph.dist`.

**Checks.**

- On all connected graphs with at most three vertices, every marking, and all labellings with entries among the identifiers and one further value, d < n and ports below the maximum degree, and on the path, the cycle and the star on four vertices: an accepted labelling exists exactly when exactly one vertex is marked, and in every accepted labelling every pointer walk ends at it.
- Without condition 1 the triangle with two marked vertices, each labelled (its own identifier, 0, 0), and the third pointing to one of them, is accepted.

### 2.3 Rooted forests and subtree totals

Define a *rooted forest* on V as a map par : V → Option V such that from every v the walk v, par(v), par(par(v)), … reaches a root, a vertex with par = none, after finitely many steps; h(v) is the number of these steps. The *children* of v are the u with par(u) = v. Desc(v) is the set of vertices whose walk passes v, v included: the u with `IsAncestor par v u` in the sense of GraphSearchStructure §1.1.

Let A be a commutative monoid and w : V → A. A *subtree total* of w is s : V → A with s(v) = w(v) + Σ_(u child of v) s(u) for every v, when every vertex has finitely many children.

API:

- par is a rooted forest exactly when the relation "a = par(b)" (`fun a b ↦ par b = some a`) is well-founded.
- Desc(v) is the disjoint union of {v} and the Desc(u) over the children u of v; V is the disjoint union of the Desc(r) over the roots r; h(u) = h(v) + 1 for a child u of v, and h(u) > h(v) for every u ∈ Desc(v) other than v.
- Every Desc(v) is finite when V is finite, and when h is bounded and every vertex has finitely many children (induction on the bound minus h(v)).

Prove, assuming every Desc(v) finite:

- (a) *Totals.* Exactly one subtree total of w exists: s(v) = Σ_(u ∈ Desc(v)) w(u). If V is finite, the sum of s over the roots is Σ_V w. For A = ℕ, s(u) ≤ s(v) whenever u ∈ Desc(v).

Route: by the decomposition of Desc(v) the closed form solves the equations; the children of v are finitely many, as they lie in Desc(v). Two solutions agree at v when they agree at its children, so induction on #Desc(v) gives uniqueness. V is the disjoint union of the Desc of the roots. No cancellation in A is used.

Locator: written here. The form for the forest of a valid parent labelling of a map with four ports and depths below M, with values in ℕ and the root value taken by cancellation in ℕ, is OAI26lib SeparatorTree.lean (Totals, totals, Totals.root_val, Totals.bound).

*Needs:* GraphSearchStructure §1.1; Mathlib `Finset.sum`, `WellFounded`.

**Checks.**

- Infinite descent breaks uniqueness. On the ray v₀, v₁, … with par(v_(i+1)) = v_i and par(v₀) = none, a rooted forest with Desc(v_i) infinite, every constant s solves the equations for w = 0 in ℕ.
- Subtree totals in ℤ/3, in ([3], max) and in ([4], bitwise or), the last two without cancellation, checked among all maps on random small forests: exactly one, the closed form, in each of 540 cases.
- On a root r with children a and b and w = (1, 2, 4) at (r, a, b) in ℕ: s = (7, 2, 4); the roots' sum 7 is Σ_V w.

### 2.4 Interval numbers

Let par be a rooted forest with every Desc(v) finite, and order the children of each vertex by a key κ : V → L into a linear order, injective on the children of each vertex. Let c(v) = #Desc(v), the subtree total of 1 (2.3). For a child u of v put start(u) = 1 + Σ c(u′), the sum over the children u′ of v with κ(u′) < κ(u). An *interval numbering* is ν : V → ℕ with ν = 0 at every root and ν(u) = ν(v) + start(u) for every child u of v.

Prove:

- (a) Exactly one interval numbering exists, and ν maps each Desc(v) bijectively onto the interval [ν(v), ν(v) + c(v)).
- (b) With any s : V → ℕ in place of c in the definition of start, the equations again have exactly one solution.
- (c) On each tree Desc(r), r a root, ν is a bijection onto [c(r)]; for u, v in one tree, u ∈ Desc(v) exactly when ν(v) ≤ ν(u) < ν(v) + c(v); and ν(v) ≥ h(v) for every v.

Route. Existence by recursion on h along par; uniqueness by induction on h. For the window, induct on #Desc(v): with the children u₁, …, u_m in increasing key, ν maps Desc(u_j) onto an interval of length c(u_j) starting at ν(v) + start(u_j); as start(u₁) = 1 and start(u_(j+1)) = start(u_j) + c(u_j), these intervals follow one another and fill (ν(v), ν(v) + c(v)), since c(v) = 1 + Σ_j c(u_j). In (c), a number in the window of v is ν of some vertex of Desc(v), and ν is injective on a tree; ν(v) ≥ h(v) as every step down adds start ≥ 1.

Locator: written here. The form for the forest of a valid parent labelling of a map with four ports, children ordered by port, injective with values below #V for one root on a finite map, is OAI26lib SeparatorTree.lean (start, Prefix, prefix_exists, Prefix.unique, Prefix.window, Prefix.numbering).

*Needs:* 2.3.

**Checks.**

- On a root r with children a < b and a child a′ of a: c = (4, 2, 1, 1) at (r, a, b, a′), start(a) = 1, start(b) = 1 + c(a) = 3, and ν = (0, 1, 3, 2) at (r, a, b, a′), a bijection onto [4]. Counting the earlier siblings instead of their subtrees (start(u) = 1 + #{earlier siblings}) gives ν(b) = 2 = ν(a′) and is not injective.
- On a path of three vertices r, a, b: ν = (0, 1, 2) and c = (3, 2, 1).
- With s = 0 in place of c, the unique solution of (b) on a root with two children is (0, 1, 1): not injective, which is why the window statement is for s = c.
- On random forests with at most eight vertices and random orders of the children (480 cases): the window property and the bijection on each tree hold, and on at most five vertices the interval numbering is the only solution of its equations among all maps into [n + 1].

### 2.5 Depth-first times

Let V be finite with exactly one root, ν the interval numbering of 2.4, pre(v) = 2ν(v) − h(v) and post(v) = pre(v) + 2c(v) − 1; both are natural numbers without truncation, as ν(v) ≥ h(v) and c(v) ≥ 1.

Prove: (pre, post, par) is a depth-first forest of the relation "u = par(v)" (`fun u v ↦ par v = some u`) in the sense of GraphSearchStructure §1.2 (`IsDFSForest`): its 2n times fill [2n]. By GraphSearchStructure §2.1 (`IsDFSForest.isAncestor_iff`), u is an ancestor of v exactly when pre(u) ≤ pre(v) and post(v) ≤ post(u).

Route: the induction of 2.4 shows that the times of the vertices of Desc(v) fill [pre(v), post(v)]: pre(v), then the blocks of the children in order (pre(u₁) = pre(v) + 1, pre(u_(j+1)) = post(u_j) + 1, post(u_m) + 1 = post(v), by the formulas), then post(v). This gives the axioms: (D1) at the root, (D2) as c ≥ 1, (D3) as blocks are nested or disjoint, (D4) as the parent's block is the innermost block strictly containing that of v, (D5) and (D6) as the tree arcs are the arcs of the relation and pre(v) < post(par v).

Locator: written here. Depth-first discovery and finishing times of a certified tree serve as identifiers in the proof of [GS] Theorem 7.2, pp. 26–27.

*Needs:* 2.4; GraphSearchStructure §§1.2 and 2.1.

**Checks.**

- A root with one child: times (0, 3) and (1, 2). A path of three vertices: (0, 5), (1, 4), (2, 3). A root with two children: (0, 5), (1, 2), (3, 4). In each the times fill [2n].
- On the one-root cases of the random forests of the Checks of 2.4, (D1)–(D4) and (D6) hold. On random rooted trees with one to eight vertices and random orders of the children (320 trees), the times fill [2n] and the parenthesis criterion agrees with the ancestor relation.

### 2.6 Schemes for sums, counts and names

Let G be a finite connected graph with identifiers and a port numbering, A a commutative monoid, w : V → A a vertex input and S ⊆ A. Labels are (a, d, q) as in 2.2 together with σ ∈ A. The star verifier at v runs the test of 2.2 without the conditions on m; reads as *children* of v the neighbours u with d(u) ≥ 1 whose pointer q(u) is the port of the edge uv at u; and asks σ(v) = w(v) + Σ σ(u) over the children, and σ(v) ∈ S if d(v) = 0.

Prove:

- (a) *Sums.* This certifies Σ_V w ∈ S: in an accepted labelling σ is the subtree total of w for the pointer tree, whose root holds Σ_V w. With w ≡ 1 it certifies a property of the number of vertices (for instance, n odd); with w the input bits, of the number of marked vertices. For identifiers below N, maximum degree Δ and w with values in [B + 1] ⊆ ℕ, the labels of the labelling built from a spanning tree, with q = 0 at the root, lie in [N] × [n] × [max(Δ, 1)] × [nB + 1].
- (b) *Names.* With w ≡ 1 and S = ℕ, add ν ∈ ℕ to the labels and ask ν(v) = 0 if d(v) = 0 and, for the child u at port p of v, ν(u) = ν(v) + 1 + Σ σ over the children of v at ports below p. Then in every accepted labelling ν is a bijection from V onto [n].
- (c) *Without identifiers.* On finite port maps with k ≥ 1 ports, or on finite anonymous graphs with port numbers, whose input marks exactly one vertex (a condition on the class), take the tests of (b) without the entry a, with d = 0 required exactly at the marked vertex; on port maps the pointer is a port in [k] and the children of v are the peers at the ports i of v whose own pointer is the back port at i and whose d is at least 1. An accepted labelling exists exactly when the instance is connected; in every accepted labelling the pointers form a spanning tree rooted at the marked vertex, σ is the subtree size, and ν is a bijection onto [n].

Route. (a) By the route of 2.2(b), the pointers form a spanning tree rooted at the only vertex r with d = 0 (identifiers make it unique); read as the rooted forest par(v) = the neighbour at port q(v), par(r) = none, its children are those read by the test, so σ is a subtree total and σ(r) = Σ_V w by 2.3(a). Completeness with any spanning tree and the totals. (b) ν is an interval numbering for the children ordered by the port at v (2.4), and c(r) = n. (c) The pointer walks end at a vertex with d = 0, the marked one, so every vertex lies in its tree, and 2.3–2.4 apply; on a disconnected instance the vertices of a component without the mark have no walk to it. On a connected instance, completeness with a spanning tree rooted at the mark; on a port map the root's pointer is the port 0, which exists as k ≥ 1.

Locator: [F] Sect. 4.2, p. 9 (counting along a certified spanning tree); [GS] Sect. 5.1, pp. 11–12 (the number of vertices, an odd number of vertices); [GS] Theorem 7.2 with its proof, pp. 26–27 ((c): with an elected leader, a certified spanning tree and the times of a traversal give distinct identifiers in the port-numbering model).

*Needs:* 1.2, 1.3, 1.5, 2.2, 2.3, 2.4.

**Checks.**

- On the path u – r – v with r marked, ports 0 → u and 1 → v at r: σ = (1, 3, 1) and ν = (1, 0, 2) at (u, r, v).
- On the triangle with w ≡ 1 and S the odd numbers the root holds 3 and the labelling is accepted; on the 4-cycle the root holds 4 ∉ S, and every labelling is rejected somewhere.
- In (c), a port map with k = 0 on one marked vertex is connected, but the pointer would range over [0] = ∅, so the vertex has no label at all; this is why (c) takes k ≥ 1. With k = 1 the one dart is a stub and the label (d, q, σ, ν) = (0, 0, 1, 0) is accepted.

### Examples

- The spanning-tree scheme on K₃ with T a path: three accepted labellings, one per root (2.1).
- Interval numbers and depth-first times on a root with two children (2.4, 2.5).
- Counting the vertices of the path on three vertices (2.6).

### Dependencies

2.1 uses 1.1, 1.3 and 1.5; 2.2 uses them and 2.1. 2.3 uses GraphSearchStructure §1.1; 2.4 uses 2.3; 2.5 uses 2.4 and GraphSearchStructure §§1.2 and 2.1. 2.6 uses 1.2, 1.3, 1.5 and 2.2–2.4.

## Layer 3: Universal schemes and lower bounds on label size

Every property of finite connected graphs with identifiers has a scheme, with labels of order n² bits when the identifiers are bounded by a polynomial in n and the inputs lie in finite sets; with port numbers only, every property closed under lifts has one. Lower bounds come from gluing: by crossing two edges of a path at radius one, and by gluing two cycles at any radius, using a count of bipartite graphs without a four-cycle. Symmetry needs labels of order n².

### 3.1 The universal scheme with identifiers

Let F be the finite connected graphs with identifiers, vertex inputs in X and edge inputs in Y, and P ⊆ F any property closed under isomorphism of instances; these keep the identifiers, so P may depend on them. A label is a *description* D: a finite set of identifiers, a graph on it, vertex inputs and edge inputs. The star verifier at v accepts when every neighbour holds D, the graph of D is connected, id(v) is a vertex of D with input x(v) whose D-neighbours are the identifiers of N(v), with the inputs of the edges, and D, read as an instance whose identifiers are its vertices, lies in P.

Prove: this certifies P. For n vertices, identifiers below N, vertex inputs in a finite X and no edge inputs, the honest descriptions are written in n⌈log₂ N⌉ + n(n − 1)/2 + n⌈log₂ #X⌉ bits; edge inputs in a finite Y add at most ⌈log₂ #Y⌉ bits for each of the n(n − 1)/2 pairs. This is of order n² when N is bounded by a polynomial in n. In the proof-labelling model, adding the identifier to the label (1.6(b)) suffices.

Route: one D is held everywhere, as G is connected. The identifiers of G are vertices of D whose D-neighbourhoods are their true neighbourhoods, so they form a nonempty set closed under D-adjacency, hence all of D, which is connected: id is an isomorphism from the instance onto D with its inputs, and D ∈ P gives the instance in P. Completeness with the honest description.

Locator: [GS] Sect. 6, p. 17 (any property of connected graphs, with proofs of O(n²) bits); [F] Sect. 4.1, pp. 7–8 (universal certification).

*Needs:* 1.1, 1.3, 1.5, 1.6.

**Checks.**

- All connected graphs on at most three vertices with identifiers in [5], against all graphs on subsets of [5] as descriptions (383,985 pairs): every vertex accepts exactly when the description is the instance.
- The clause "the graph of D is connected" follows from D ∈ P, as P ⊆ F and the graphs of F are connected. It is needed when the last clause is read through a predicate Q on all finite descriptions with P = Q ∩ F: for Q = "at least three vertices", on the path 1 – 2 the description D = (path 1 – 2) ⊔ (isolated vertex 7) satisfies Q and passes every other condition at both vertices, so without the clause the path, which is not in P, would be accepted.

### 3.2 The universal scheme with port numbers only

Let F be the finite connected anonymous graphs with port numbers, and P ⊆ F closed under lifts in F: if H ∈ F covers some G ∈ P (Tau Ceti `SimpleGraph.Hom.IsCovering`), then H ∈ P. As an isomorphism is a covering, and so is the identity map of a graph whatever port numberings and inputs its two sides carry, P then depends neither on the port numbering nor on the inputs: "D ∈ P" for a graph D means that D with some port numbering and inputs lies in P, and then D with every port numbering and inputs does. Labels are pairs (D, g): a connected graph D on [m], m ≥ 1, and g ∈ [m]. The star verifier at v reads no identifier and accepts when every neighbour holds D, deg v = deg_D(g(v)), {g(u) : u ∈ N(v)} = N_D(g(v)), and D ∈ P.

Prove: this certifies P, with labels of m(m − 1)/2 + ⌈log₂ m⌉ bits, where m = n for the honest labels.

Route: one D is held everywhere. g maps N(v) onto N_D(g(v)), which has the same finite size, so bijectively; its image is nonempty and closed under D-adjacency, hence all of D. So g is a covering, G is a lift of D ∈ P, and G ∈ P. Completeness: D is G with its vertices numbered, g the numbering.

Locator: [GS] Theorem 7.1 with its proof, p. 26.

*Needs:* 1.1, 1.3, 1.4, 1.5; ExpanderGraphs §5.1; Tau Ceti `SimpleGraph.Hom.IsCovering`.

The first two Checks below also use 1.7; the statement and its route do not.

**Checks.**

- Bipartiteness is closed under lifts: compose a 2-colouring with the covering. Non-bipartiteness is not: the 6-cycle covers the triangle. So by 1.7 no local test certifies non-bipartiteness on a class of port maps with k ≥ 2 ports that contains the port map of the triangle, under a port numbering and inputs, and that of the 6-cycle with the numbering and the inputs pulled back along the covering v ↦ v mod 3 (1.4), while on connected graphs with identifiers bounded by a polynomial in n it has a scheme with labels of order log n bits ([GS] Sect. 2, p. 3 and Sect. 5.1, p. 12).
- The numbering in the previous Check matters. Take k = 2 and no inputs, number the triangle v₀v₁v₂ with port 0 of v_i towards v_(i−1) and port 1 towards v_(i+1), and number the 6-cycle so that its edges carry, in turn, the port 0 at both ends and the port 1 at both ends. The local test "the back port at port 0 is 1", with a single label, holds at every vertex of the triangle and at no vertex of the 6-cycle, so it certifies non-bipartiteness on the class of the port maps isomorphic to one of these two. This does not contradict 1.7: no covering of port maps carries this 6-cycle to the triangle, since every port 0 of the triangle has back port 1 and every port 0 of the 6-cycle has back port 0.
- A scheme without identifiers does not make a property closed under lifts. Let P be the instances with port_v(u) = port_u(v) on every edge: it is closed under isomorphism, and the star verifier that reads no identifier and checks the equality on the incident edges certifies it with a single label. The 4-cycle v₀v₁v₂v₃ whose edges carry, in turn, the port 0 and the port 1 at both ends lies in P; with port 0 towards v_(i−1) and port 1 towards v_(i+1) it does not, the edge v₀v₁ being port 1 at v₀ and port 0 at v₁. The identity map, a covering (Tau Ceti `SimpleGraph.Hom.IsCovering`), makes the second a lift of the first, so P is not closed under lifts.

### 3.3 Paths at radius one: crossing edges

Let the verifier at v depend only on id(v), λ(v), deg v and, for each port p < deg v, the label of the neighbour at p and the port of that edge at the neighbour; this covers the proof-labelling verifiers that read the multiset of the neighbours' labels, and local tests on port maps. Let F be the finite connected graphs with identifiers (any injective map to ℕ) and port numberings, and P the paths.

Prove: for every scheme for P on F and every n ≥ 3, on the path v₁, …, v_n with any identifiers, port 0 of v_j towards v_(j−1) and port 1 towards v_(j+1) (port 0 of v₁ towards v₂), every accepted labelling takes at least √⌊n/3⌋ distinct values; so s(n) ≥ ½·log₂⌊n/3⌋ − 1.

Route: let λ be accepted, and suppose 2 ≤ i, i + 3 ≤ j ≤ n − 1, λ(v_i) = λ(v_j) and λ(v_(i+1)) = λ(v_(j+1)). Let C be the cycle on v_(i+1), …, v_j (at least three vertices) whose edge v_j v_(i+1) is port 0 at v_(i+1) and port 1 at v_j, with the other ports, identifiers and labels as on the path. At v_(i+1), port 0 now leads to v_j, with label λ(v_i) and port 1 there, as v_i had (an inner vertex, as i ≥ 2); at v_j, port 1 leads to v_(i+1), with label λ(v_(j+1)) and port 0, as v_(j+1) had; every other vertex sees what it saw. So λ restricted to C is accepted on C ∉ P, against soundness. Hence the pairs (λ(v_i), λ(v_(i+1))) at the ⌊n/3⌋ indices i = 2, 5, 8, … ≤ n − 1 are distinct, and L² ≥ ⌊n/3⌋ for the number L of values; the size bound follows by the counting fact of the Conventions.

Locator: [F] Sect. 4.3 with Figure 4, p. 11 (the crossing argument for paths in the proof-labelling model, for labels of o(log n) bits). The port numbers, the count and the explicit bound are written here.

*Needs:* 1.1, 1.3, 1.5.

**Checks.**

- For 103,156 coincidences in random labellings of paths with 5 to 39 vertices, the data at every vertex of the crossed cycle agree with those on the path; the indices i ≡ 2 (mod 3) in [2, n − 1] number ⌊n/3⌋ for 3 ≤ n < 200.
- The cycle C has fewer vertices but the identifiers of the path, so the route uses that F bounds no identifier in terms of the number of vertices; 3.5 works within such a bound.

### 3.4 Bipartite graphs without a four-cycle

Prove: for n ≥ 1, a bipartite graph between two sets of n vertices without a four-cycle has at most (n/2)(1 + √(4n − 3)) ≤ (3/2)·n^(3/2) edges. In Mathlib's terms, `SimpleGraph.zarankiewicz n n 2 2` is at most (n/2)(1 + √(4n − 3)).

Route: two vertices of one side share at most one neighbour, so Σ_b d(b)(d(b) − 1) ≤ n(n − 1) over the vertices b of the other side; with Σ_b d(b)² ≥ e²/n this gives e² − ne − n²(n − 1) ≤ 0, so e ≤ (n/2)(1 + √(4n − 3)). Finally 1 + √(4n − 3) ≤ 1 + 2√n ≤ 3√n for n ≥ 1.

Locator: [FS] Theorem 3.2 with inequality (3.4), p. 25 (the bound of Reiman for the Zarankiewicz number with sides of n vertices); the route, a count of pairs of neighbours, is written here.

*Needs:* Mathlib `SimpleGraph.zarankiewicz`, `SimpleGraph.completeBipartiteGraph`, `SimpleGraph.Free`, `sq_sum_le_card_mul_sum_sq`, `Real.sqrt`.

**Checks.**

- For n = 1, 2, 3, 4 the largest bipartite graphs without a four-cycle have 1, 3, 6, 9 edges (by exhaustion), against the bounds 1, 3.24, 6 and 9.21 and the weaker 1.5, 4.24, 7.79 and 12.

### 3.5 Four properties of cycles at every radius

Let the vertex inputs lie in a nonempty set X and the edge inputs in a nonempty set Y, let F be a class of graphs with identifiers and inputs that contains, for every m ≥ 3, every cycle on m vertices with identifiers in {1, …, m²} and any inputs, and let the verifier have radius r. Consider the properties: (i) n is odd; (ii) the graph is not bipartite; (iii) the input bits mark exactly one vertex (leader election), for X = {0, 1}; (iv) the edges selected by edge inputs in {0, 1} form a spanning tree, for Y = {0, 1}.

Prove: for each of them, every scheme for it on F with labels in `List Bool` satisfies (q·2^(s(n)+1))^(4r+2) > (2/3)√n for all n ≥ 4r + 3 (n odd in (i) and (ii)), with q = 2 in (iii) and q = 1 otherwise, the left side read as ⊤ when s(n) = ⊤. So s(n) is not o(log n). The working form, for the same n: if a verifier of radius r with labels in `List Bool` is sound for the property on the cycles with m ≥ 3 vertices and identifiers in {1, …, m²}, β ∈ ℕ, and every n-cycle of the property with identifiers in {1, …, n²} has an accepted labelling with labels of at most β bits, then (q·2^(β+1))^(4r+2) > (2/3)√n. A scheme on F is sound on these cycles (1.5), and its least accepted labellings give the first form with β = s(n) when s(n) is finite.

Lean: `IdInstance.IsCycleWithIds`, a cycle on m ≥ 3 vertices with identifiers in {1, …, m²}; `IdVerifier.SoundOnCycles` and `IdVerifier.CompleteOnCycles`, the two hypotheses of the working form; and the working forms `cycle_lowerBound_odd`, `cycle_lowerBound_not_bipartite`, `cycle_lowerBound_uniqueMark` and `cycle_lowerBound_spanningTree`.

Route. Split {1, …, n²} into blocks a₁, …, a_n of ⌊n/2⌋ identifiers and b₁, …, b_n of ⌈n/2⌉; C(a, b) is the n-cycle through a in increasing and b in decreasing order, a[1] adjacent to b[1]. Make it a yes-instance with constant inputs x₀ ∈ X and y₀ ∈ Y, except that in (iii) one vertex is marked and in (iv) every edge but the one joining the last vertices of a and b is selected, and fix an accepted labelling with at most β bits. Colour the edge ab of the complete bipartite graph on {a_i} and {b_j} by the inputs and labels at a[1..2r+1] and b[1..2r+1] (in (iv) every edge there is selected): fewer than (q·2^(β+1))^(4r+2) colours. If the bound failed, some colour class would have more than (3/2)n^(3/2) of the n² edges and by 3.4 contain a four-cycle a₁b₁a₂b₂. Delete the edges a₁[1]b₁[1] and a₂[1]b₂[1] of C(a₁, b₁) and C(a₂, b₂), and join b₁[1] to a₂[1] and b₂[1] to a₁[1] (selected in (iv)): every vertex of the 2n-cycle C sees at radius r what it sees in one of C(a₁, b₁), C(a₂, b₂), C(a₂, b₁), C(a₁, b₂). The ball of a₂[t] or b₁[t] with t ≤ r lies in a₂[1..2r] ∪ b₁[1..2r] and carries the identifiers, inputs and labels it has in C(a₂, b₁), as the colours agree; likewise a₁[t] and b₂[t] with t ≤ r, in C(a₁, b₂). Any other vertex of a_i ∪ b_i has the ball it has in C(a_i, b_i), which does not contain both ends of the deleted edge. Here n ≥ 4r + 3 gives every block 2r + 1 recorded vertices, makes balls paths, and keeps the unselected edge of (iv) out of the recorded part. So C, whose identifiers lie in {1, …, (2n)²}, is accepted; but C has 2n vertices, is bipartite, has two marked vertices, and has 2n − 2 selected edges: a no-instance in each case.

Locator: [GS] Theorem 5.1, p. 12, proved in Sects. 5.3–5.4, pp. 13–17. The route here glues two cycles and uses the count of 3.4 in place of the Bondy–Simonovits theorem; the explicit inequality is written here.

*Needs:* 1.1, 1.3, 1.5, 3.4.

**Checks.**

- At r = 0 and q = 1 the inequality reads 4^(s(n)+1) > (2/3)√n; for the odd n = 2^20 + 1 the right side is (2/3)·√(2^20 + 1) ≈ 682.7, so s(n) ≥ 4 in (i), (ii) and (iv), as 4^4 = 256 < 682.7 < 4^5.
- For (i) at an even n no instance of the property has n vertices, so s(n) = 0, and at r = 0 the inequality 4 > (2/3)√n fails for every even n ≥ 36; the same holds for (ii) on the class of cycles alone. This is why (i) and (ii) take n odd.
- At r = 0 and n = 3: blocks a_i of one identifier and b_j of two, C(a, b) a triangle, and the glued cycle a hexagon, even and bipartite.
- The input sets must be nonempty. With X empty the only instance is the one on the empty vertex set, so F contains no cycle: it is empty or consists of that instance. If F is empty, every verifier is vacuously a scheme for (i) on F with s(n) = 0, and at r = 0 the inequality 4 > (2/3)√n fails for every n ≥ 36. If F consists of the empty instance, no verifier is a scheme for (i) on F: that instance has 0 vertices, an even number, and its empty labelling is accepted, as there is no vertex to reject it. With Y empty no instance has an edge, so again F contains no cycle and may be empty, with the same failure.

### 3.6 Symmetry needs quadratic labels

Let F be the finite connected graphs with identifiers and P the instances whose graph, identifiers forgotten, has an automorphism other than the identity.

Prove: P has no scheme of any radius with labels of o(n²) bits: for every r and every scheme of radius r for P on F with labels in `List Bool`, there is ε > 0 with s(n) > ε·n² for infinitely many n. The working form: for every verifier of radius r with labels in `List Bool` that is sound for P on F there is ε > 0 such that, for infinitely many n, some instance of P on n vertices has a label of more than ε·n² bits in every labelling the verifier accepts. For a scheme, completeness gives each of these instances an accepted labelling, so s(n) > ε·n² at these n.

Lean: `symmetry_lowerBound`, the working form, on instances whose vertex and edge inputs lie in a one-point set.

Route (outline of the proof of [GS] Theorem 6.1). Choose for each isomorphism class of graphs on k vertices one copy on {1, …, k}, and shift it to {k + 1, …, 2k} and to {2k + 1, …, 3k}. For connected graphs G₁, G₂ without nontrivial automorphisms on k ≥ 2r + 1 vertices, the graph on {1, …, 3k} made of the first shifted copy of the class of G₁ and the second of the class of G₂, joined by a path through k + 1, 1, 2, …, k, 2k + 1, is symmetric exactly when G₁ ≅ G₂, as an automorphism other than the identity exchanges the two copies: the k + 1 edges of the joining path are bridges leaving k + j and 2k − j vertices on their two sides (0 ≤ j ≤ k), while a bridge inside a copy cuts off fewer than k vertices of that copy, so an automorphism maps the joining path onto itself; if it fixes the path, it maps each copy onto itself and is the identity there, the copies having no automorphism but the identity; otherwise it reverses the path and carries the copy at k + 1 onto the copy at 2k + 1. Such G₁ fall into a number of isomorphism classes whose logarithm is of order k²: at least 2^(k(k−1)/2)/(4·k!) for large k, since there are at least 2^(k(k−1)/2)/k! classes of graphs on k vertices, at least half of them without nontrivial automorphism by GraphSymmetryAndCayleyGraphs §9.2, and a graph and its complement have the same automorphisms and one of them is connected. Labels of o(n²) bits on the 2r + 1 path vertices nearest the first copy cannot separate all classes, so the labellings of two symmetric graphs with distinct G₁, G₂ combine into an accepted labelling of the asymmetric one.

Locator: [GS] Theorem 6.1, p. 17, with its proof, pp. 17–18.

*Needs:* 1.1, 1.3, 1.5; GraphSymmetryAndCayleyGraphs §9.2.

### Examples

- The universal scheme on the path 1 – 2 (3.1) and the scheme by coverings for bipartiteness (3.2).
- The crossing of the path on ten vertices at i = 2, j = 8 when the pairs at 2 and 8 coincide (3.3).

### Dependencies

3.1 uses 1.1, 1.3, 1.5 and 1.6; 3.2 uses 1.1, 1.3–1.5 and ExpanderGraphs §5.1; 3.3 uses 1.1, 1.3 and 1.5; 3.4 uses Mathlib only; 3.5 uses 1.1, 1.3, 1.5 and 3.4; 3.6 uses 1.1, 1.3, 1.5 and GraphSymmetryAndCayleyGraphs §9.2.

## Layer 4: Schemes with a unique accepted labelling

Arguments that relabel a graph deterministically, round by round, need more than a scheme: on the instances they are made for, exactly one labelling should pass, and every passing labelling should force the property. The uniqueness comes from recursions along a well-founded relation, as for the subtree totals and interval numbers of 2.3–2.4 (the triangular lemma of Scope and ownership is the general form), and from the uniqueness of distances. This layer gives composition, then parent labels by depth and least port on port maps with any number of ports, sum and name schemes with values in any commutative monoid, sum schemes as a class, and finite systems of equations in block totals compiled to a test of radius one. The section number 4.1 is not used; the triangular lemma is cited under Scope and ownership instead of being stated here.

### 4.2 Unique accepted labellings and composition

Define: a scheme (Λ, A) for P on F has a *unique accepted labelling* on a class C ⊆ P when on every I ∈ C exactly one labelling is accepted. The schemes of 4.5 and 4.8 are stated in this form: on the instances they are made for, exactly one labelling passes, and every passing labelling forces the property.

Prove (*composition*): let T₁ be a test on labels in Λ₁ and, for each s in a set S, T_s a test on labels in Λ_s that also reads Λ₁-labels in the same environment or view. If on an instance exactly one λ₁ passes T₁ everywhere and, for that λ₁, exactly one λ_s passes T_s everywhere for each s, then exactly one labelling by Λ₁ × Π_s Λ_s passes the conjunction everywhere. If passing T₁ forces Q₁ and passing T_s with any λ₁ that passes T₁ forces Q_s, passing the conjunction forces all of them.

Route: a labelling passes the conjunction exactly when its Λ₁-part passes T₁ and each Λ_s-part passes T_s with it.

Locator: written here. Compositions of this kind occur in OAI26lib SeparatorTree.lean (sumScheme, nameScheme) and SeparatorBlock.lean (compile).

*Needs:* 1.5.

**Checks.**

- If two λ₁ pass T₁, the conjunction with a T_s that ignores λ₁ has two passing labellings, so the hypothesis on T₁ cannot be dropped.

### 4.3 Depths and the least port towards the parent

Let G be a port map with k ≥ 1 ports on any set V, with root bits ρ : V → {0, 1}, and R = ρ⁻¹(1). A *parent label* is (δ, π) ∈ ℕ × [k]. Writing δ_i for the depth of the peer at port i, the *parent test* (`ParentTest`) at v asks:

- (P1) δ ≤ δ_i + 1 for every i ∈ [k];
- (P2) if ρ(v) = 1, then δ = 0 and π = 0;
- (P3) if ρ(v) = 0, then δ = δ_π + 1, and π ≤ i for every i with δ = δ_i + 1.

The test reads the environment of the parent labels and the root bit. A labelling is *valid* when it passes at every vertex.

Prove:

- (a) In a valid labelling ρ(v) = 1 exactly when δ(v) = 0, and the walk from v through the peers at π reaches R after exactly δ(v) steps.
- (b) In a valid labelling δ(v) is the hop distance from v to R, the least length of a walk from v to a vertex of R; π(v) = 0 on R, and elsewhere π(v) is the least port whose peer is one step closer to R. So at most one labelling is valid; finiteness, connectivity and the number of roots are not used.
- (c) A valid labelling exists exactly when every vertex is joined to R by a walk. Its depths are at most #(V ∖ R) when V is finite, and all of them are below M exactly when every vertex has distance below M from R; its labels then lie in [M] × [k].
- (d) If exactly one vertex is a root and a valid labelling exists, G is connected.

Lean: `ParentTest`, the test on an environment of parent labels and a root bit; `parentTest_depth` and `parentTest_unique`, the two statements of (b); `exists_parentTest_iff`, the first statement of (c).

Route. (a) δ ≥ 1 off R by (P3), δ = 0 on R by (P2); induction on δ along (P3). (b) By (P1) and induction on the length of a walk ending in R, where δ = 0, δ(v) is at most the length of every walk from v to R; by (a) the walk along π has length δ(v). Then (P2) and (P3) determine π. (c) If every vertex reaches R, the distance to R changes by at most 1 between peers, vanishes exactly on R, and off R drops at some peer, the next vertex of a shortest walk; with π the least such port (0 on R, using k ≥ 1), (P1)–(P3) hold, and the distance is defined by `Nat.find`. The converse is (a). A shortest walk from v to R meets R only at its end and repeats no vertex, which bounds its length by #(V ∖ R). (d) Every vertex reaches the root.

Comparison: for finite V, (b) is the uniqueness of the solution of the Bellman equations of SpanningTreesAndShortestPaths §3.4 (`IsBellman.isDist`) for the arrow family on V ⊔ {s} with one arrow from u to w for each dart of u partnered with a dart of w and one arrow from s to each root, all of weight 1 ∈ ℕ, at y(s) = 0 and y = δ + 1 on V. The arrows from s to the roots and, for v ∉ R, the arrow into v given by the dart flip(v, π(v)) form a shortest-path tree from s in the sense of SpanningTreesAndShortestPaths §3.6, with ties broken by the least port.

Locator: written here for k ports and any vertex set. The form with k = 4 and depths in [M] is OAI26lib SeparatorTree.lean (Parent.Label, Parent.Test, Parent.Valid, Valid.root_iff, Valid.path, Valid.preconn, Valid.depth_le, Valid.le, Valid.unique: uniqueness without finiteness; exists_valid: existence for a finite connected map with at most M vertices and exactly one root).

*Needs:* 1.2, 1.3; Mathlib `Nat.find`.

**Checks.**

- On random port maps with at most four vertices and k ≤ 5 ports, every set of roots and all labellings with depths at most n (720 cases): at most one valid labelling; one exists exactly when every vertex reaches a root; its depths are the distances to the roots.
- One vertex with k stubs and ρ = 1 has the valid label (0, 0); on the ray v₀, v₁, … with no root no labelling is valid.
- (P1) is needed. On the triangle r, a, b with root r, the labelling δ = (0, 1, 2) with b pointing to a passes (P2) and (P3), and fails (P1) at b, as δ(b) = 2 > δ(r) + 1.
- The least-port clause is needed. On the 4-cycle r, a, c, b with root r, the vertex c has two peers at depth 1; without "π ≤ i" both choices of π pass.

### 4.4 Receiving ports and the parent forest

Keep the setting of 4.3 and a valid labelling. Port i of v *receives* when the peer u at i is not a root and flip(u, π(u)) = (v, i).

Prove: no stub and no loop receives; every vertex u ∉ R is received at exactly one dart, at a vertex par(u) of depth δ(u) − 1; and par, with par = none on R, is a rooted forest (2.3) whose children of v are the peers at its receiving ports, ordered by port, with h = δ. If the depths are bounded by D, every Desc(v) has at most 1 + k + … + k^D elements.

Route: if i receives from u, the peer of u at π(u) is v, of depth δ(u) − 1 by (P3); a stub or a loop would give u = v and δ(v) = δ(v) − 1; the dart flip(u, π(u)) is unique. A vertex has at most k receiving ports, so at most k children, and the descendants at depth δ(v) + j number at most k^j.

Locator: OAI26lib SeparatorTree.lean (Parent.child, Valid.child_lt, Valid.topDown): the form with k = 4.

*Needs:* 2.3, 4.3.

**Checks.**

- In 504 of the cases of the Checks of 4.3, no stub or loop receives and every vertex off R is received exactly once.
- On the path r – a – b with ports (r: 0 → a; a: 0 → r, 1 → b; b: 0 → a) and root r: π(a) = 0, π(b) = 0; port 0 of r receives a and port 1 of a receives b, so par(a) = r and par(b) = a.

### 4.5 Sum and name schemes with a unique accepted labelling

Let G be a port map with k ≥ 1 ports on a finite V, with root bits ρ, and A a commutative monoid. A *row* is (λ, σ, τ) with λ a parent label (4.3) and σ, τ ∈ A. In an environment of rows, the peer at port i *sends here* when its depth is not 0 and its port entry π equals the back port at i; read_i is that peer's σ if it sends here and 0 otherwise. The *row check* at a root bit and a weight w ∈ A is the parent test on the parent labels together with σ = w + Σ_i read_i. The *sum check* (`SumCheck`) adds: if the root bit is 1, then τ = σ; and τ equals the τ of every peer. The *name check* (`NameCheck`), for A = ℕ and w = 1, adds: if the root bit is 1, then τ = 0; and at every port i whose peer sends here, the peer's τ is τ + 1 + Σ_(j<i) read_j.

Prove:

- (a) *Sums.* If exactly one vertex is a root and a labelling passes the sum check with weights w : V → A at every vertex, then G is connected and τ(v) = Σ_(u∈V) w(u) at every v. If G is connected and has exactly one root, exactly one labelling passes: the parent labels of 4.3, the subtree totals of w for the forest of 4.4, and τ ≡ Σ_V w. For A = ℕ, w ≤ B and #V ≤ M, its rows lie in [M] × [k] × [MB + 1] × [MB + 1], a set of Mk(MB + 1)² rows.
- (b) *Names.* If exactly one vertex is a root and a labelling passes the name check at every vertex, then G is connected and τ is a bijection from V onto [#V]. If G is connected and has exactly one root, exactly one labelling passes: the parent labels, the subtree sizes and the interval numbers of 2.4, children ordered by receiving port. With #V ≤ M its rows lie in [M] × [k] × [M + 1] × [M], a set of kM²(M + 1) rows; with exactly one root, a passing labelling with τ ∈ [M] forces #V ≤ M. If V is nonempty and some labelling passes, some vertex is a root.

Lean: `Row`, `Sends`, `read`, `RowCheck`, `SumCheck` and `NameCheck`; `sumCheck_sound` and `existsUnique_sumCheck`, the first two statements of (a); `nameCheck_sound` and `existsUnique_nameCheck`, the first two statements of (b), the bijection onto [#V] written as an injective τ with values below #V.

Route: the parent part of a passing labelling is valid, the row check containing the parent test, hence unique (4.3(b)). By 4.3(a) a peer sends here exactly when the port receives, so at v, read_i is the σ of the child at port i if port i receives and 0 otherwise (4.4), and σ is a subtree total for the forest of 4.4, unique by 2.3(a) as V is finite. (a) G is connected (4.3(d)); τ agrees along every dart, hence is constant, and at the root τ = σ = Σ_V w by 2.3(a); the closed form needs no cancellation in A. Existence by 4.3(c) and 2.3(a); uniqueness of the whole row by 4.2. Count: δ ≤ #V − 1 by 4.3(c) and σ ≤ Σ_V w ≤ MB. (b) τ is an interval numbering (2.4) with σ the subtree sizes, hence unique and a bijection onto [#V]; injectivity into [M] gives #V ≤ M; a root exists by 4.3(a).

Comparison: for every k the counts are at most k(M + B + 2)^5 and k(M + 2)^5; for k = 4 they are at most (M + B + 2)^7 and (M + 2)^5, within the bounds (M + B + 2)^10 and (M + 2)^10 of the classes SumScheme and NameScheme of OAI26lib SeparatorSpec.lean. The library takes the root value by cancellation in ℕ.

Locator: written here for k ports and any commutative monoid. The form with k = 4 and A = ℕ is OAI26lib SeparatorTree.lean (Row, row_card, read, Check, CountCheck, NameCheck, checked, count, sumScheme, nameScheme, HasNames.assemblyStep) and SeparatorSpec.lean (NameScheme, SumScheme, HasNames).

*Needs:* 2.3, 2.4, 4.2, 4.3, 4.4.

**Checks.**

- On random port maps with at most three vertices and k ≤ 3, every set of roots, all rows with a valid parent part and σ, τ ranging over [2n + 1] ⊆ ℕ, over ℤ/3 and over ([3], max) (504 cases): with one root every passing labelling has τ ≡ Σ w; connected with one root, exactly one passes. Names (168 cases): exactly one passes when connected with one root; τ is a bijection onto [n] whenever one root and a passing labelling exist; something passes only if some vertex is a root; never two.
- On the empty map the empty labelling passes every check, as no vertex can fail it; so the last clause of (b) needs V nonempty.
- On the path u – r – v with ports (r: 0 → u, 1 → v) and root r, the name check's unique labelling has σ = (1, 3, 1) and τ = (1, 0, 2) at (u, r, v), the values of the Checks of 2.6.

### 4.6 Sum schemes as a class

Define, for k ∈ ℕ, a commutative monoid A, a bound M ∈ ℕ∞ and a set W ⊆ A of admissible weights, a *sum scheme for (M, W)* on port maps with k ports: a set Λ, a test T on triples (environment over Λ, root bit, weight in A), and a total t : Λ → A, such that

- (U) on every finite connected port map with k ports, at most M vertices and exactly one root, and every w : V → W, exactly one labelling passes T at every vertex;
- (S) on every finite port map with k ports and exactly one root, every w : V → A and every labelling passing T at every vertex, t of the label at v is Σ_V w for every v.

Lean: `SumScheme`, with labels in a type of any universe, so that the rows over a monoid of any universe are labels, and the maps of (U) and (S) on vertex types of the lowest universe.

Prove: for k ≥ 1, the rows of 4.5 with the sum check and t(λ, σ, τ) = τ form a sum scheme for (⊤, A). For A = ℕ and M, B ∈ ℕ, the rows with entries in [M] × [k] × [MB + 1] × [MB + 1] form a sum scheme for (M, [B + 1]) with Mk(MB + 1)² labels.

Route: 4.5(a), with its count for the bounded rows: the unique passing labelling of 4.5(a) has bounded rows, and a passing labelling by bounded rows passes as a labelling by rows.

Locator: written here. The class with k = 4, A = ℕ and alphabets of at most (M + B + 2)^10 letters is OAI26lib SeparatorSpec.lean (SumScheme).

*Needs:* 4.5.

**Checks.**

- (S) is stated for every weight, (U) only for admissible ones: the bounded rows for (M, [B + 1]) have no passing labelling on one vertex with weight B + 1, since σ = B + 1 > MB when M = 1, and (S) holds there vacuously.

### 4.7 Masked environments

Let G be a port map with k ports and p : V → I. For a labelling a : V → Λ, the *masked environment* of (p, a) at v replaces each peer in another block by v itself at the same port: its entry at port i is (a(peer), back port) when the peer lies in the block p⁻¹(p(v)), and (a(v), i) otherwise. It is read from the environment of (p, a) at v, so a test on masked environments has radius one.

Prove: the masked environment of (p, a) at v is the environment of the restriction of a at v in the map induced on the block of v (1.2). Hence, for labels in any set and any test that reads an environment together with data given at the vertex (such as a root bit and a weight), a labelling a of V passes the test on the masked environments at every vertex exactly when, for every block, the restriction of a passes it at every vertex of the map induced on the block. So if exactly one labelling passes on the map induced on each nonempty block, exactly one labelling of V passes on the masked environments.

Lean: `maskEnv`, the masked environment read from an environment of pairs (block name, label), for block names in a type with decidable equality; the masked environment of (p, a) at v is `maskEnv` of the environment of (p, a) at v.

Route: the API of 1.2 on induced maps; a labelling of V is the family of its restrictions to the blocks, and an empty block carries the empty labelling.

Locator: written here. The form with k = 4 and blocks named in [M] is OAI26lib SeparatorBlock.lean (mask, masked, Checks, onFiber, checks_iff).

*Needs:* 1.2, 1.3.

**Checks.**

- With p constant there is one block and the masked environment is the environment. With p injective every block is one vertex, and the masked environment at v is that of the map induced on {v}: its loops are kept and every other port is a stub.

### 4.8 Block totals and systems compiled to radius one

Let G be a port map with k ports on a finite V, I a set, n : V → I injective (names), and p : V → I a partition into blocks *led* by n: each block induces a connected map (1.2), and each nonempty block p⁻¹(i) contains a vertex w with n(w) = i, its leader, unique as n is injective. In this section n denotes the names, and the number of vertices is written #V. Let S = (Λ, T, t) be a sum scheme for (M, W) (4.6) with #V ≤ M.

- (a) *Block sums.* For w : V → W, exactly one labelling a : V → Λ passes, at every v, the test T on the masked environment of (p, a) with root bit [n(v) = p(v)] and weight w(v); for it, t(a(v)) is the sum of w over the block of v. More generally, in every labelling that passes these tests, with any weights w : V → A, t(a(v)) is the sum of w over the block of v; this uses neither #V ≤ M nor the connectivity of the blocks.
- (b) *Systems.* A system with headers in a set H and statistics in a set St consists of weights ω(e, s) ∈ W, for environments e over I × H and s ∈ St, and a check χ(i, h, z) for i ∈ I, h ∈ H and z : St → A. A *solution* is Hd : I → H with χ(i, Hd(i), z_i) for every i ∈ I, its block present or not, where z_i(s) is the sum over the vertices v of the block p⁻¹(i) of ω(environment of (p, Hd ∘ p) at v, s).
- (c) *Labels and test.* A label is (h, (a_s)_(s∈St)) ∈ H × Λ^St: a header and a label of S for each statistic. At an environment of triples (name, block name, label) the test asks: every peer with the same block name has the same header; for every s, the test T on the masked environment of the a_s, with root bit [name = block name] and weight ω(environment of (block name, header), s); and χ(block name, header, s ↦ t(a_s)).

Prove: if some solution exists, the headers of every labelling that passes at every vertex are Hd ∘ p for some solution Hd; this uses neither #V ≤ M nor weights in W. If exactly one solution exists, exactly one labelling passes at every vertex. For k ≥ 1, with S the rows of 4.5 (a sum scheme for (⊤, A) by 4.6), the statements hold for every commutative monoid A; for A = ℕ, ω ≤ B and #V ≤ M the labels of every labelling that passes at every vertex lie in H × ([M] × [k] × [MB + 1] × [MB + 1])^St, a set of #H·(Mk(MB + 1)²)^(#St) elements when H and St are finite.

Route. (a) In a nonempty block the leader is the only vertex with n(v) = p(v); the block has at most #V ≤ M vertices and induces a connected map whose environments are the masked ones (4.7); apply (U) and (S) block by block, an empty block carrying nothing. Statement: headers agree along the darts inside a block, hence on the block, which is connected. Given a solution Hd₀, let Hd(i) be the common header on a present block and Hd₀(i) on an absent one. On a present block the totals of the a_s are the z_i(s) by (a), so the last clause is χ for Hd; on an absent block z_i is the empty sum whatever the headers, so χ(i, Hd(i), z_i) is the clause of Hd₀; so Hd is a solution. If Hd is the only one, the labelling (Hd(p(v)), (a_s)) with the a_s of (a) for the weights ω(·, s) passes, and every passing labelling has these headers and, by (a), these labels (4.2). The count is that of 4.5(a) on each block.

Lean: `BlockSystem`, `BlockSystem.IsSolution` and `BlockSystem.Test`; `existsUnique_blockSum` and `blockSum_total`, the two statements of (a); `BlockSystem.headers_of_test` and `BlockSystem.existsUnique_test`, the first two statements after (c). The vertex type lies in the lowest universe, where the maps of 4.6 range, and the set I of names has decidable equality, which the root bit [n(v) = p(v)] and the masking read.

Locator: written here for k ports, any set of names and any sum scheme. The form with k = 4, I = [M], weights in ℕ bounded by B and the sum schemes of OAI26lib SeparatorSpec.lean is OAI26lib SeparatorBlock.lean (fiberRoot, chk, total, System, pay, tot, Solution, Label, Test, Valid, Valid.agree, Valid.solution, compile) and SeparatorProgress.lean (Led).

*Needs:* 1.2, 4.2, 4.5, 4.6, 4.7.

**Checks.**

- On 1,982 random cases (port maps with at most four vertices and k ≤ 4, blocks led by injective names with absent names in 1,704 cases, five monoids including ℕ and two without cancellation, two headers, one or two statistics, random ω and χ; all labellings with depths at most #V and, for ℕ, entries at most 2·#V + 1): (a) holds in each; with exactly one solution (884 cases) exactly one labelling passes; with several (571) the passing headers are the Hd ∘ p of the solutions; with none (527) a labelling still passes in 115, so the first claim needs a solution.
- One block (p constant, its leader the vertex named p): (a) is 4.5(a). Singleton blocks (p = n): the passing rows are ((0, 0), w, w), and z_i(s) is ω at the vertex named i; for a name i that no vertex carries, z_i = 0.

### Examples

- Parent labels on the path r – a – b and the forest of receiving ports (4.3, 4.4).
- The name check on the path u – r – v (4.5).
- A system with one header per block whose check asks that the header be the parity of the block size: with blocks of sizes 1 and 2 its unique solution is 1 at the name leading the block of size 1 and 0 at every other name, the name leading the block of size 2 and the names leading no block (whose block sum is the empty sum 0) alike, and exactly one labelling passes (4.8).

### Dependencies

4.2 uses 1.5. 4.3 uses 1.2 and 1.3; 4.4 uses 2.3 and 4.3. 4.5 uses 2.3, 2.4 and 4.2–4.4; 4.6 uses 4.5. 4.7 uses 1.2 and 1.3; 4.8 uses 1.2, 4.2 and 4.5–4.7.

## Scope and ownership

This roadmap owns: instances with identifiers and port numberings and port maps with k ports as classes of instances, with views, stars, environments, induced maps and coverings of port maps; verifiers, schemes and label size, the passages between the models and the invariance of anonymous tests under coverings; locally checkable labellings; the spanning-tree schemes by distance and by parent pointers; rooted forests given by parent maps, subtree totals in every commutative monoid, interval numbers and depth-first times read from them; the schemes for sums, counts and names; the universal schemes; the lower bounds by crossing, by gluing cycles and for symmetry, with the four-cycle count of 3.4; composition, parent labels by depth and least port, sum and name schemes with a unique accepted labelling, sum schemes as a class, masked environments and block systems.

Already in the libraries, and cited, not restated:

- Mathlib's simple graphs, walks, reachability, connectivity, distances, trees and colourings, `SimpleGraph.zarankiewicz` (defined there, with no bound for the four-cycle), and `Prefunctor.IsCovering`, the coverings of quivers.
- Tau Ceti's coverings of graphs `SimpleGraph.Hom.IsCovering` (ExpanderGraphs §5.1) and adjacency counts of rotation maps `TauCeti.adjCount` (ExpanderConstructions, Layer 1).

Left to other roadmaps:

- ExpanderConstructions owns rotation maps of regular multigraphs on finite vertex sets, their adjacency counts, spectra and products (ExpanderConstructions Layer 1, rotation maps and the spectral parameter, ExpanderConstructions §§1.1–1.2). A port map with k ports is an involutive rotation map with port set [k] on a vertex type that need not be finite; this roadmap adds peers, back ports, stubs, environments, induced maps and coverings, and makes no spectral statement.
- ExpanderGraphs §5.1 owns coverings of graphs; 1.4 and 3.2 use them.
- GraphSearchStructure owns depth-first forests and the parenthesis theorem (GraphSearchStructure §§1.1, 1.2 and 2.1); 2.5 shows that the times read from interval numbers form such a forest.
- GraphSymmetryAndCayleyGraphs §9.2 owns the asymmetry of almost all graphs, used in 3.6.
- SpanningTreesAndShortestPaths owns the Bellman equations and shortest-path trees of weighted arrow families (SpanningTreesAndShortestPaths §§3.4 and 3.6); for finite vertex sets 4.3(b) is a case of its uniqueness, as the comparison in 4.3 says, and 4.3 is proved for every vertex set without it.
- NoPatchRuleByDiagonalizationPartIII §1.1 states the triangular lemma: for a well-founded relation ≺ on a set I, a nonempty set A and Φ : A^I → A^I such that Φ(f)(i) = Φ(g)(i) whenever f and g agree at every j ≺ i, exactly one f satisfies f = Φ(f). This roadmap cites it and does not restate it; the subtree totals and interval numbers of 2.3–2.4 are recursions of this kind. BooleanCircuitsAndBitArithmetic §3.1, the unique solution of the gate equations of a circuit, is its case for gates (I the gates, j ≺ i when gate j is an argument of gate i).
- NoPatchRuleByDiagonalizationPartIII states, on port maps with four ports, with depths and names in [M], weights in ℕ and bounded alphabets, the forms the diagonal argument uses: parent labels (NoPatchRuleByDiagonalizationPartIII §1.2), receiving ports and subtree totals (NoPatchRuleByDiagonalizationPartIII §1.3), preorder numberings (NoPatchRuleByDiagonalizationPartIII §1.4), rows with the row, sum and name checks and the sum and name schemes (NoPatchRuleByDiagonalizationPartIII §§2.1–2.3), masked environments with block sums (NoPatchRuleByDiagonalizationPartIII §6.1) and systems in block totals compiled to radius one (NoPatchRuleByDiagonalizationPartIII §6.2). They are the case k = 4, A = ℕ of 4.3–4.5, 4.7 and 4.8 above, NoPatchRuleByDiagonalizationPartIII §1.3 being 2.3 for the forest of 4.4, and NoPatchRuleByDiagonalizationPartIII §1.4 is the case of 2.4 for children ordered by receiving port; this roadmap owns the statements for k ports, on any vertex set where the routes allow, with values in any commutative monoid and for every sum scheme.
- ArithmeticTensorPricesPartII §8.1 owns the maps with four ports of the diagonal argument, the case k = 4 of 1.2 on finite vertex sets. PlanarPricesInPositiveCharacteristic §2.2 owns the classes of the diagonal argument on those maps (open lifts, sparse minors, panel certificates, separators, amounts and mesoscopic separators); its environments and tests are those of 1.3 and 1.5 at k = 4, and its names and sums, its clause (c), is the case k = 4, A = ℕ of 4.5 with the comparison there. The panel certificates, merging rounds and certified separators of the diagonal argument belong to the NoPatchRuleByDiagonalization family.

Not treated here: the lower bounds for non-3-colourability ([GS] Theorem 6.4) and for trees with a fixed-point-free automorphism ([GS] Theorem 6.3); the certification of minimum spanning trees; the classes of properties with schemes of a given label size and their relations to complements, to NP and to definability in logic ([GS] Sects. 7.3–7.5); self-stabilising algorithms that build certificates; and the cost of the tests of 4.5–4.8 as circuits.

## Exact supplier contracts

### From Mathlib

- `SimpleGraph`, `SimpleGraph.Adj`, `SimpleGraph.neighborSet`, `SimpleGraph.edgeSet`, `SimpleGraph.fromRel` (adjacency `v ≠ w` and `r v w ∨ r w v`) (`Mathlib/Combinatorics/SimpleGraph/Basic.lean`), `SimpleGraph.deleteEdges` (`Mathlib/Combinatorics/SimpleGraph/DeleteEdges.lean`), `Sym2` (`Mathlib/Data/Sym/Sym2.lean`), `SimpleGraph.Walk` (`Mathlib/Combinatorics/SimpleGraph/Walk/Basic.lean`), `SimpleGraph.Reachable`, `SimpleGraph.Preconnected` (any two vertices reachable), `SimpleGraph.Connected` (nonempty and preconnected) (`Mathlib/Combinatorics/SimpleGraph/Connectivity/Connected.lean`).
- `SimpleGraph.edist` (values in ℕ∞, ⊤ between unreachable vertices), `SimpleGraph.dist` and `SimpleGraph.dist_eq_zero_of_not_reachable` (`Mathlib/Combinatorics/SimpleGraph/Metric.lean`).
- `SimpleGraph.induce` and `SimpleGraph.Iso` (`Mathlib/Combinatorics/SimpleGraph/Maps.lean`); `SimpleGraph.LocallyFinite`, `SimpleGraph.degree`, `SimpleGraph.neighborFinset` (`Mathlib/Combinatorics/SimpleGraph/Finite.lean`).
- `SimpleGraph.IsTree` (connected and acyclic), `SimpleGraph.IsAcyclic`, `SimpleGraph.isTree_iff_existsUnique_path`, `SimpleGraph.Connected.exists_isTree_le` (`Mathlib/Combinatorics/SimpleGraph/Acyclic.lean`).
- `SimpleGraph.cycleGraph` (`Mathlib/Combinatorics/SimpleGraph/CycleGraph.lean`), `SimpleGraph.Coloring`, `SimpleGraph.Colorable` (`Mathlib/Combinatorics/SimpleGraph/Coloring/Vertex.lean`), `SimpleGraph.IsBipartite` (`Mathlib/Combinatorics/SimpleGraph/Bipartite.lean`).
- `SimpleGraph.zarankiewicz` (the largest number of edges of a K_(s,t)-free bipartite graph with parts of sizes m and n, `Mathlib/Combinatorics/SimpleGraph/Extremal/Zarankiewicz.lean`), `SimpleGraph.completeBipartiteGraph` (`Mathlib/Combinatorics/SimpleGraph/Basic.lean`), `SimpleGraph.Free` (`Mathlib/Combinatorics/SimpleGraph/Copy.lean`), `sq_sum_le_card_mul_sum_sq` (the square of a sum over a finite set s is at most #s times the sum of the squares, `Mathlib/Algebra/Order/Chebyshev.lean`), `Real.sqrt` (`Mathlib/Analysis/Real/Sqrt.lean`).
- `Function.Involutive` (`Mathlib/Logic/Function/Basic.lean`), `Relation.ReflTransGen`, `WellFounded`, `Nat.find`, `Nat.clog`, `Real.logb`, `Finset.sum` over an `AddCommMonoid`, `ENat` with its infima, `List`, `NeZero` (k ≥ 1 in the Lean statements of 4.3 and 4.5).
- `Prefunctor.IsCovering` (`Mathlib/Combinatorics/Quiver/Covering.lean`), cited in Scope and ownership only.

### From Tau Ceti

- `SimpleGraph.Hom.IsCovering`: a homomorphism `f : G →g H` that is surjective and maps each `G.neighborSet x` bijectively onto `H.neighborSet (f x)`; `SimpleGraph.Hom.isCovering_iff`, `SimpleGraph.Hom.IsCovering.bijOn_neighborSet`, `SimpleGraph.Hom.IsCovering.comp` (`TauCeti/Combinatorics/SimpleGraph/Covering.lean`).
- `TauCeti.adjCount`: for `R : V × P → V × P`, the number of ports at `v` sent to `w`; `TauCeti.isSymm_adjCount`: symmetric for an involutive `R` (`TauCeti/Combinatorics/Expanders/RotationMap/Basic.lean`).

### From TauCetiRoadmap.GraphSearchStructure

- §1.1: `IsAncestor parent`, the reflexive-transitive closure of "b has parent a", for `parent : V → Option V` (2.3).
- §1.2: `IsDFSForest r pre post parent`, the six axioms (D1)–(D6) on discovery and finishing times (2.5).
- §2.1: `IsDFSForest.isAncestor_iff`, the parenthesis theorem (2.5).

### From TauCetiRoadmap.ExpanderGraphs

- §5.1: coverings of graphs, `IsCovering`, with composition (1.4, 3.2).

### From TauCetiRoadmap.ExpanderConstructions

- §1.1: rotation maps `R : V × P → V × P` on finite V and P with their adjacency counts `adjCount`, symmetric for an involutive R. A port map with k ports (1.2 above) is an involutive rotation map with port set [k] on a vertex type that need not be finite; 1.2 above uses the Tau Ceti declarations listed under From Tau Ceti, and this section is on no *Needs:* line: it is cited for comparison.
- §1.2: the spectral parameter of an involutive rotation map, named in Scope and ownership as owned there; not used by any route above.

### From TauCetiRoadmap.GraphSymmetryAndCayleyGraphs

- §9.2: the proportion of isomorphism classes of graphs on n vertices containing a graph with a nontrivial automorphism tends to 0 (`tendsto_card_nontrivialAut_div_card_isoClasses`) (3.6).

### From TauCetiRoadmap.SpanningTreesAndShortestPaths

- §3.4: the Bellman equations `IsBellman w s y` and `IsBellman.isDist`: on an arrow family on a finite vertex set, with weights in a linearly ordered cancellative commutative monoid, in which every closed walk of positive length has positive weight, every solution is the distance function from s, so there is at most one; cited in the Comparison of 4.3 and used by no route above.
- §3.6: `exists_shortestPathTree`, a set of arrows giving each vertex reachable from s exactly one walk from s, a shortest one, on a finite arrow family whose closed walks at reachable vertices have nonnegative weight; cited in the Comparison of 4.3 and used by no route above.

### From TauCetiRoadmap.NoPatchRuleByDiagonalizationPartIII

- §1.1: the triangular lemma, for a well-founded relation on any set and any nonempty set of values, as worded there; not used by any route above, and cited in Scope and ownership for comparison, as the statement of the uniqueness of solutions of triangular systems, which this roadmap does not restate.

## References

- [GS] Mika Göös and Jukka Suomela, *Locally Checkable Proofs in Distributed Computing*, Theory of Computing 12 (2016), article 19, pp. 1–33, doi:10.4086/toc.2016.v012a019 (open access, CC-BY). Used: Sect. 2, p. 3; Sect. 2.1 and Definition 2.2, pp. 5–6; Sect. 2.2, p. 6; Table 2, p. 5; Sect. 3, p. 7; Sect. 3.1, p. 8; Sect. 5.1, pp. 11–12; Theorem 5.1, p. 12, with Sects. 5.3–5.4, pp. 13–17; Sect. 6, p. 17; Theorem 6.1, pp. 17–18; Sect. 7.1 with Theorem 7.1, pp. 25–26; Theorem 7.2 with its proof, pp. 26–27. Theorems 6.3 and 6.4 and Sects. 7.3–7.5 are named under Scope and ownership.
- [F] Laurent Feuilloley, *Introduction to local certification*, Discrete Mathematics and Theoretical Computer Science 23:3 (2021), #9, doi:10.46298/dmtcs.6280; arXiv:1910.12747v5, with the journal's page numbers (CC BY 4.0). Used: Sect. 2, p. 4; Sect. 3 with Definitions 2–6, pp. 5–7; Sect. 4.1, pp. 7–8; Sect. 4.2, pp. 8–9; Sect. 4.3 with Figure 4, p. 11.
- [FS] Zoltán Füredi and Miklós Simonovits, *The history of degenerate (bipartite) extremal graph problems*, arXiv:1306.5167v2 (2013). Used: Theorem 3.2 with inequality (3.4), p. 25, the page number printed in the arXiv version.
- OAI26lib: OpenAI, formal library of the repository openai/math, folder `lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal/` at commit 25d68c0 (Apache License 2.0), machine-written and unrefereed. Used: Map.lean, SeparatorTree.lean, SeparatorSpec.lean, SeparatorBlock.lean and SeparatorProgress.lean, by declaration, as the locators say.
