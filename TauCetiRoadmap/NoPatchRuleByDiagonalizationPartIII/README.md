# Roadmap: no patch rule by diagonalization, part III: local certificates, panel certificates and certified separators

**Summary.** The end goals this roadmap serves are statements made given named inputs: for smooth projective schemes of dimension at most 2 over finite fields, the classes of line bundles span the Frobenius-fixed part of ℓ-adic H²(1), and for abelian varieties over global function fields, Ш is finite and the rank and leading-coefficient formula holds (DivisorClassesOnSurfacesOverFiniteFields); and the statements on zeros, rank and Ш of ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness. They are reached through the failure of the patch rule, which NoPatchRuleByDiagonalization proves given named classes and inputs: modulo a prime through PlanarPricesInPositiveCharacteristic for the first two, and in the dyadic reading through ArithmeticTensorProductFormula for the others. This third part supplies three of those classes with complete routes: schemes of names and sums, panel certificates, and separators.

A *port map* has four darts at each vertex, at the ports 0, 1, 2, 3, paired by an involution whose fixed darts are stubs. A *test* reads, at each vertex, its own label and the labels of its four peers with the ports by which they are reached. Every certificate here is such a test of radius one, and on the maps it certifies exactly one labelling passes it everywhere. The headline theorems:

- *Names and sums.* For every M a test with at most (M + 2)^5 letters certifies, on maps with exactly one root, that the map is connected with at most M vertices, and then gives distinct names in {0, …, M − 1}. For all M and B a test with at most (M + B + 2)^7 letters has exactly one passing labelling on connected maps with at most M vertices, one root and weights in {0, …, B}, and it gives every vertex the total of the weights.
- *Panels.* For b ≥ 1, a test with at most (M + b + 2)^126 letters certifies panels with b terminals and at most M vertices. It reads at radius one a criterion proved on the way: a connected port map with terminal marks, exactly one terminal 0 and distinct names is a panel exactly when port 0 of every vertex with a terminal is a stub, one count holds for the runs of its face permutation, and these runs satisfy a local order condition.
- *Separators.* If 2a ≤ Q, 4Q ≤ 2^b and 1025^(4096b)·(4Q + 1) ≤ K, then on every finite port map with distinct names in {0, …, M − 1} exactly one labelling passes a test of radius one with at most (M + 2)^(1 + 93249·4096b) labels. Its keys split the vertices into connected blocks of at most K vertices, each containing the vertex named by its key, with a·(cut darts) ≤ #V + K·k whenever the map is k-sparse.
- *Merging steps.* For a partition of a port map into blocks and Q ∈ ℕ, let wt(i, j) be the number of darts from block i to another block j, and load(i) = Q·(darts leaving block i) + (vertices of block i). A merging step with constant C is an idempotent map f on the block names with load(i) < C·Q·wt(i, f(i)) whenever f moves i, and C·Q·wt(i, j) ≤ load(i) whenever f fixes i and j. For every C ∈ ℕ exactly one f sends each block i to the first j among the C quantiles of wt(i, ·) that f fixes, that comes before i (by decreasing load, then by name) and that satisfies load(i) < C·Q·wt(i, j), and fixes i when there is none; it is a merging step with constant C. Under the hypotheses of the separators, any 4096b merging steps with constant 1024, applied in turn starting from distinct names, end in a partition with all the properties of the separator's keys.

NoPatchRuleByDiagonalization names the classes and supplies panels and cuts; PlanarPricesInPositiveCharacteristic states the classes, which receive complete routes here; NoPatchRuleByDiagonalizationPartII supplies run structures of the face permutation and the disc criterion by labels; EdgeSeparatorsOfMinorSparseGraphs supplies merging rounds, progress and iteration on multigraphs, read here on the multigraph of a port map.

## How to read the build

Below, Layer 1 holds unique solutions on rooted trees: triangular recursions, parent labels by breadth-first depth with least-port ties, subtree totals and preorder numbers. Layer 2 turns them into the schemes of names and sums and closes the class (NS). Layer 3 reads the disc criterion at radius one and builds the panel certificate, closing (PC). Layer 4 holds the multigraph of a port map, merging steps, progress and iteration. Layer 5 holds the deterministic rule from C quantiles. Layer 6 compiles systems of equations in block totals to tests of radius one. Layer 7 holds the certified round and the certified separator, closing (CS).

## Conventions

- **Port maps.** A port map G on a set V is an involution flip of the darts V × {0, 1, 2, 3}. V is finite, as in PlanarPricesInPositiveCharacteristic §2.2 and NoPatchRuleByDiagonalization Layer 2, everywhere except in Layer 1 and 2.1, whose statements hold for every set V and name the finiteness they use. v(d) is the vertex of a dart d, d is a stub when flip(d) = d, and the *peer* of v at port i is v(flip(v, i)), so a stub makes v its own peer. G is connected when any two vertices are joined by a chain of vertices, each holding a dart whose partner lies at the next; the empty map is connected. The map induced on U ⊆ V keeps the partners lying in U and makes stubs of the darts whose partner leaves U. A map p : V → I is a *partition into connected blocks* when every fibre p⁻¹(i), the *block* i, induces a connected map; empty blocks are allowed. *k-sparse* and the *cut size* cross(p), the number of darts d with p(v(d)) ≠ p(v(flip d)), are "sparse up to k" and the crossing number of PlanarPricesInPositiveCharacteristic §2.2: G is k-sparse when, for every partition into connected blocks p : V → I with I finite and every finite s ⊆ I, at most 200·(#s + k) ordered pairs of distinct blocks of s are joined by a dart.
- **Tests.** For a labelling λ : V → L, the environment env_λ(v) is λ(v) together with, for each port i, the label λ(u) of the peer u at i and the port of flip(v, i). A test is a predicate on environments, possibly with a root bit ρ(v) ∈ {0, 1} or a weight w(v) ∈ ℕ as further arguments, and λ passes it when it holds at env_λ(v), with ρ(v) and w(v), for every v. These are the tests of PlanarPricesInPositiveCharacteristic §2.2.
- **Faces and runs.** rot(v, p) = (v, p + 1) and the face permutation is φ(d) = rot(flip d), as in NoPatchRuleByDiagonalizationPartII Conventions. Witness: at one vertex with the ports 0 and 1 paired and the ports 2 and 3 stubs, φ sends (v, 0) to (v, 2), (v, 2) to (v, 3) and (v, 3) to (v, 0), and fixes (v, 1); the composite flip ∘ rot would fix (v, 0) instead. Run structures, their roots, labels and check, and orderedness are those of NoPatchRuleByDiagonalizationPartII §2.4.
- **Schemes.** The four kinds of certificate are the data whose existence PlanarPricesInPositiveCharacteristic §2.2(c)–(e) asserts, with the clauses written there; they are named, not defined again:
  - a *name scheme for M*: an alphabet of at most (M + 2)^10 letters, a test with a root bit, and a name in [M] for each letter, with the three clauses of PlanarPricesInPositiveCharacteristic §2.2(c): validity (on a connected map with at most M vertices and exactly one root exactly one labelling passes), soundness (on a map with exactly one root a passing labelling exists only if the map is connected with at most M vertices, and then its names are distinct) and rootedness (no labelling passes on a nonempty map without a root);
  - a *sum scheme for (M, B)*: an alphabet of at most (M + B + 2)^10 letters, a test with a root bit and a weight, and a total in ℕ for each letter, with validity (on a connected map with at most M vertices, exactly one root and weights in [B + 1] exactly one labelling passes) and soundness (on a map with exactly one root every passing labelling has at every vertex the total of all the weights);
  - a *panel certificate for M and b ≥ 1*: PlanarPricesInPositiveCharacteristic §2.2(d), with environments of pairs (terminal mark or none, letter);
  - a *separator scheme for (M, a, K)*: an alphabet, a test on environments of pairs (name in [M], letter) and a key in [M] for each letter, such that on every finite map with injective names exactly one labelling passes and the keys of every passing labelling form a cut of shrink a and block size K; the class (CS) adds the bound (M + 2)^e on the alphabet (PlanarPricesInPositiveCharacteristic §2.2(e)).

  Panels with b terminals are those of NoPatchRuleByDiagonalization §2.1 (here b ≥ 1), and cuts of shrink a and block size K for names ν are those of NoPatchRuleByDiagonalization §2.3. The classes (NS), (PC) and (CS) are those of NoPatchRuleByDiagonalization §4.1, which are PlanarPricesInPositiveCharacteristic §2.2(c), (d) and (e).
- **Notation.** [m] = {0, …, m − 1}; #X is the number of elements of X; [P] is 1 if P holds and 0 otherwise. Ports are read modulo 4 and marks modulo b. Constants such as 1025^(4096b) and (M + 2)^93248 stay unevaluated natural numbers.
- **Reading the library.** OAI26lib is the formal library of the repository openai/math at commit 25d68c0, folder lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal (the folder D). It is machine-written and unrefereed, read as text and cited by file and declaration; the words Hit, Generate, Verify, Fill and Accept below are its names for the conditions of 5.1, 3.3 and 3.4. Where a locator names declarations, the statement is proved in the library by those declarations, with no `sorry`, at the library's constants (1024 trials where a number of trials occurs; the exponent 10 in the bounds of 2.1(d), 2.2 and 2.3, and 1000 in that of 3.4). Written here are: the forms for every constant C in 4.2 and Layer 5; 4.2(o), with its comparison with the merging rounds of EdgeSeparatorsOfMinorSparseGraphs, and the same comparison in the last sentence of 5.3(a); the sharper exponents 7 of 2.1(d) and 2.2, 5 of 2.3 and 126 of 3.4(a); and 4.1. Every route below is written out here from Mathlib, Tau Ceti, the cited sections and earlier sections; none rests on the library.
- **Routes.** Each section with a route has a line "Route detail"; "in full" means that every step is written here from Mathlib, Tau Ceti, the cited sections and earlier sections.
- **Formal statements.** `Suggested.lean` states, against the pinned Mathlib and in the namespace of this roadmap, the headline theorems 2.2, 2.3, 3.4, 4.4, 5.3(a), 7.3 and 7.4, with the definitions they need; each section with a declaration names it in a sentence "Lean: …". A roadmap file imports no other, so the objects of the suppliers that these statements use are restated there: port maps as `PortMap` (an involution of V × {0, 1, 2, 3}), connectedness as `PortMap.Connected`, environments as `PortMap.env`, partitions into connected blocks as `PortMap.IsConnectedPartition` and sparseness up to k as `PortMap.SparseUpTo` (PlanarPricesInPositiveCharacteristic §2.2); flows exposed on a list, areas and disks as `PortMap.IsFlow`, `wedge`, `area`, `totalArea` and `PortMap.IsDisk`, panels as `PortMap.IsPanel` (NoPatchRuleByDiagonalization §2.1) and cuts as `PortMap.IsCut` (NoPatchRuleByDiagonalization §2.3); and the four kinds of scheme as the structures `NameScheme`, `SumScheme`, `PanelCertificate` and `SeparatorScheme`, with the clauses of PlanarPricesInPositiveCharacteristic §2.2(c)–(e) and, for the first three, the bounds (M + 2)^10, (M + B + 2)^10 and (M + b + 2)^1000 on the alphabet. The classes (NS), (PC) and (CS) are the existence of these structures, the fourth within a bound (M + 2)^e; the theorems of 2.2, 2.3, 3.4 and 7.4 give them and are stated in their place. No datum is left as `sorry`, and the constants stay symbolic.

## Layer 1: Unique solutions on rooted trees

A labelling that passes a test is unique when the test is a recursion along a well-founded order. This layer gives the recursion lemma and the three recursions on which every certificate here rests: breadth-first depths with least-port parents, subtree totals and preorder numbers. The objects are fixed by local equations alone: no tree is given in advance, and the tree is read off a valid labelling.

### 1.1 Triangular recursions

Prove: let r be a well-founded relation on a set I, A a nonempty set and Φ : A^I → A^I such that Φ(f)(i) = Φ(g)(i) whenever f(j) = g(j) for every j with r(j, i). Then exactly one f satisfies f = Φ(f).

Locator: OAI26lib, D/SeparatorTree.lean (Separator.triangular).

*Needs:* Lean core `WellFounded.fix`, `WellFounded.fix_eq`, `WellFounded.induction`.

Route: fix a ∈ A. For i ∈ I and g defined on the j with r(j, i), let Ψ(i, g) = Φ(ḡ)(i), where ḡ extends g by a outside its domain. The function f = `WellFounded.fix` Ψ satisfies f(i) = Ψ(i, f restricted) by `WellFounded.fix_eq`, and Ψ(i, f restricted) = Φ(f)(i) because Φ(f)(i) depends only on the values at the j with r(j, i). If g = Φ(g) as well, then g(i) = f(i) by well-founded induction: if g and f agree at every j with r(j, i), then g(i) = Φ(g)(i) = Φ(f)(i) = f(i).

Route detail: in full.

**Checks.**

- *Well-foundedness is needed.* On I = ℕ with i depending on i + 1 (r(j, i) when j = i + 1, a relation with the infinite chain 0, 1, 2, …), the map Φ(f)(i) = f(i + 1) over A = {0, 1} has the two constant solutions.
- *A nonempty.* For I = {0} and A empty there is no f at all.

### 1.2 Parent labels

Fix M ∈ ℕ. A *parent label* is (δ, π) ∈ [M] × [4], a depth and a port. For an environment of parent labels, with (δ, π) at the vertex and δ_i the depth of the label of the peer at port i, and a root bit ρ, the *parent test* holds when:

- δ ≤ δ_i + 1 for every i;
- if ρ = 1, then δ = 0 and π = 0;
- if ρ = 0, then δ = δ_π + 1, and π ≤ i for every i with δ = δ_i + 1.

For root bits ρ : V → {0, 1}, a labelling by parent labels is *valid* when it passes the parent test. Prove, for a port map G on a set V with root bits ρ:

- (i) In a valid labelling, ρ(v) = 1 if and only if δ(v) = 0, and the walk from v to the peer at π(v), and from there on in the same way, reaches a root after exactly δ(v) steps. In particular a nonempty map with a valid labelling has a root.
- (ii) There is at most one valid labelling.
- (iii) If exactly one vertex is a root and a valid labelling exists, G is connected.
- (iv) If V is finite, #V ≤ M, G is connected and exactly one vertex r is a root, a valid labelling exists: δ(v) is the least number of steps from v to r from peer to peer, π(r) = 0, and for v ≠ r, π(v) is the least port whose peer has depth δ(v) − 1.

Locator: OAI26lib, D/SeparatorTree.lean (Parent.Label, Parent.depth, Parent.Test, Parent.Valid, Parent.Path, Valid.root_iff, Valid.path, Path.reached, Valid.preconn, Valid.depth_le, Valid.le, Valid.unique, exists_valid), on D/Map.lean (Map.env, Map.Adj, Map.Reach, Map.Preconn).

*Needs:* PlanarPricesInPositiveCharacteristic §2.2.

Route: (i) A root has δ = 0 by the root clause, and a non-root has δ = δ_π + 1 ≥ 1. Induction on δ(v): a non-root steps to the peer at π(v), whose depth is δ(v) − 1. (ii) Let λ and λ′ be valid. By induction along a walk, δ(v) is at most the length of every walk from v to a root along peers, since δ ≤ δ_i + 1 at each step and δ = 0 at roots. By (i), λ′ gives such a walk of length δ′(v), so δ ≤ δ′, and symmetrically δ = δ′. At a root both ports are 0; elsewhere both are the least port i with δ = δ_i + 1, by the last clause and δ = δ_π + 1. (iii) Every vertex reaches the root by (i), and reachability along peers is symmetric, since flip is an involution. (iv) Let δ(v) be the distance from v to r; it is below #V ≤ M, since a shortest walk visits distinct vertices. Distances satisfy δ(v) ≤ δ(u) + 1 for every peer u of v; a vertex v ≠ r has a peer at distance δ(v) − 1, and π(v) is the least port with such a peer. So the clauses hold, and by (ii) this is the only valid labelling.

Route detail: in full.

**Checks.**

- *Exhaustive runs (computed).* On every port map with at most two vertices (775 maps), with M = #V and every set of roots (3,077 cases), no two labellings are valid. With exactly one root, exactly one labelling is valid when the map is connected (1,338 cases), namely the distances and least ports of (iv), and none is valid otherwise. The same holds on every port map with three vertices, with M = 3 and every set of roots (140,152 maps, 1,121,216 cases, 357,696 of them connected with one root).
- *The least port is needed.* Take two vertices r and v with (r, 0) paired with (v, 0) and (r, 1) with (v, 1), and r the root. At v the labels (1, 0) and (1, 1) both satisfy δ = δ_π + 1; the last clause admits only (1, 0) (computed). Without it there would be two valid labellings.
- *M bounds the depth.* On the path r – u – w rooted at r, with M = 2, no labelling by [2] × [4] is valid, since w needs depth 2.

### 1.3 Subtree totals

Fix a valid labelling (δ, π) of (G, ρ). Port i of v *receives* when the peer u at port i is not a root and π(u) is the port of flip(v, i), that is, when the partner of (v, i) is the dart (u, π(u)); u is then a *child* of v. Prove:

- (a) *Receiving ports.* No stub and no dart paired with another dart of its own vertex receives. A child of v has depth δ(v) + 1. Every non-root vertex u is the child at exactly one dart, namely flip(u, π(u)).
- (b) *Subtree totals.* For w : V → ℕ, call s : V → ℕ a *subtree total of w* when s(v) = w(v) + Σ s(peer at i), the sum over the receiving ports i of v, for every v. Exactly one subtree total of w exists. If V is finite and exactly one vertex r is a root, then s(r) = Σ_v w(v) and s(v) ≤ Σ_u w(u) for every v.

Locator: OAI26lib, D/SeparatorTree.lean (sends, child, child_flip, Valid.send_lt, Valid.child_lt, Valid.topDown, subpay, Totals, totals, Totals.root_val, Totals.child_le, Totals.bound).

*Needs:* 1.1, 1.2.

Route: (a) If port i of v receives from u, then δ(u) = δ(v) + 1 by the parent test at u. A stub receiving would make u = v with δ(v) = δ(v) + 1; a dart paired at its own vertex gives the same contradiction. The dart of u from which u is received is flip(u, π(u)), and only that one. (b) Order the vertices by M − δ: the right side at v reads s only at the children of v, of larger depth, so 1.1 gives exactly one solution, with no finiteness needed. For V finite, sum the equations over V. Each non-root vertex is counted once on the right, as the child at its one dart, so Σ_v s(v) = Σ_v w(v) + Σ_(u ≠ r) s(u), and s(r) = Σ_v w(v). The equation at the parent gives s(u) ≤ s(v) for a child u of v; by induction on depth from r, every s(v) ≤ s(r).

Route detail: in full.

**Checks.**

- *A path.* On the path r – u – w (the port 0 of r paired with the port 0 of u, the port 1 of u with the port 0 of w, every other dart a stub) rooted at r, the valid labelling is (0, 0), (1, 0), (2, 0), and the subtree totals of the constant 1 are 3, 2, 1.
- *Receiving ports, not peers.* Take one edge r – u (port 0 of r paired with port 0 of u, the other six darts stubs), rooted at r, with weights 1. The receiving ports give s(u) = 1 and s(r) = 2. Summing over all four peers instead, each stub counting its own vertex, gives s(r) = 1 + s(u) + 3·s(r) and s(u) = 1 + s(r) + 3·s(u), which have no solution in ℕ, since the first says 2·s(r) + s(u) + 1 = 0.

### 1.4 Preorder numberings

Keep the valid labelling of 1.3. For s : V → ℕ put start(v, i) = 1 + Σ s(peer at j), the sum over the receiving ports j < i of v. A *preorder numbering for s* is n : V → ℕ with n(v) = 0 at every root and n(peer at i) = n(v) + start(v, i) at every receiving port i of v. Prove: exactly one preorder numbering for s exists. If s is the subtree total of the constant 1, and V is finite with exactly one root, the numbering is a bijection from V onto [#V].

Locator: OAI26lib, D/SeparatorTree.lean (start, Prefix, prefix_exists, Prefix.unique, four, Prefix.window, Prefix.numbering).

*Needs:* 1.1, 1.3.

Route: each non-root vertex u is the child of exactly one vertex at one port (1.3(a)), so the equations say n(u) = n(parent) + start(parent, port). That is a recursion along increasing depth, and 1.1 gives exactly one solution. For the bijection, the intervals [n(v) + start(v, i), n(v) + start(v, i) + s(child at i)) over the receiving ports i of v, together with {n(v)}, partition [n(v), n(v) + s(v)). By induction on x − n(v), every x in [n(v), n(v) + s(v)) is n(y) for some y. At the root n = 0 and s = #V (1.3(b)), so n maps V onto [#V], hence bijectively.

Route detail: in full.

**Checks.**

- *Exhaustive runs (computed).* On every connected port map with at most three vertices (10, 664 and 119,232 maps) and every choice of root (359,034 cases), with the valid labelling of 1.2(iv) for M = #V and s the subtree total of the constant 1, the equations have exactly one solution in [#V]^V, a bijection onto [#V].
- *A star.* A root r whose ports 1 and 3 are paired with the port 0 of two leaves has the numbering 0 at r, 1 at the leaf of port 1 and 2 at the leaf of port 3; the leaf of port 3 starts after the subtree of the leaf of port 1.

### Examples

The path r – u – w with its depths, totals and numbers; the two parallel edges where the least port decides; the star of 1.4; the chain i ↦ i + 1 where well-foundedness fails.

### Dependencies

1.1 uses Lean core well-founded recursion. 1.2 uses PlanarPricesInPositiveCharacteristic §2.2. 1.3 uses 1.1 and 1.2. 1.4 uses 1.1 and 1.3.

## Layer 2: Schemes of names and sums

A row carries a parent label, a subtree total and one more entry; the three checks of this layer turn the recursions of Layer 1 into tests of radius one. Together they write the complete route of the class (NS).

### 2.1 Rows and their checks

A *row* for (M, t, u) is (λ, σ, τ) with λ a parent label for M, σ ∈ [t + 1] and τ ∈ [u]. In an environment of rows at v, the peer at port i *sends here* when its depth is not 0 and its port entry is the port of flip(v, i) recorded in the environment; read_i is the σ of that peer if it sends here, and 0 otherwise. Define three checks at a root bit ρ:

- the *row check* at a weight w: the parent test on the parent labels, and σ = w + Σ_i read_i;
- the *sum check* at a weight w: the row check, together with τ = σ if ρ = 1, and τ equal to the τ of every peer;
- the *name check*: the row check at w = 1, together with τ = 0 if ρ = 1, and, at every port i whose peer sends here, the τ of that peer equal to τ + 1 + Σ_(j<i) read_j.

Prove, for a labelling c by rows:

- (a) c passes the row check with ρ and w if and only if its parent labels are valid (1.2) and its σ is the subtree total of w (1.3): the peer at i sends here exactly when port i receives.
- (b) c passes the name check if and only if, moreover, its τ is the preorder numbering for σ (1.4).
- (c) If V is finite with exactly one root and c passes the sum check, then τ(v) = Σ_u w(u) at every vertex.
- (d) *Count.* There are 4M(t + 1)u rows. If X ≥ 2, M ≤ X, t + 1 ≤ X² and u ≤ X², then 4M(t + 1)u ≤ X^7, and so at most X^10, the bound the library states.

Locator: OAI26lib, D/SeparatorTree.lean (Row, row_card, read, Check, CountCheck, NameCheck, checked, checkedPrefix, count).

*Needs:* 1.2, 1.3, 1.4.

Route: (a) and (b) compare the clauses one by one. (c) By (a) and 1.2(iii) the map is connected; τ is constant along peers, hence constant, and equals σ at the root, which is Σ w by 1.3(b). (d) 4 ≤ X², so 4M(t + 1)u ≤ X·X²·X²·X² = X^7.

Route detail: in full.

**Checks.**

- *One vertex.* One vertex with four stubs as root, M ≥ 1 and weight w: its peers are itself, of depth 0, so nothing is read. The rows passing the sum check are ((0, 0), w, w), and the rows passing the name check are ((0, 0), 1, 0) (computed for (M, B, w) = (1, 3, 2) and (2, 1, 1)).
- *Reading every peer is wrong.* If σ added the σ of every peer, the vertex above would need σ = w + 4σ, which has no solution in ℕ for w ≥ 1.

### 2.2 The sum scheme

Prove: for all M, B ∈ ℕ, the rows for (M, MB, MB + 1), the sum check and the total τ form a sum scheme for (M, B), with 4M(MB + 1)² ≤ (M + B + 2)^10 letters. More precisely:

- (a) on a connected map with #V ≤ M, exactly one root and weights at most B, exactly one labelling passes, namely (the parent labels of 1.2(iv), the subtree totals of the weights, Σ_v w(v));
- (b) for V finite with exactly one root and any weights, every passing labelling has τ(v) = Σ_u w(u) at every v.

Locator: OAI26lib, D/SeparatorTree.lean (sumScheme), D/SeparatorSpec.lean (SumScheme). Lean: `exists_sumScheme`, the existence of a `SumScheme` for (M, B) with at most (M + B + 2)^7 letters, which the scheme of this section gives.

*Needs:* 1.2, 1.3, 2.1; PlanarPricesInPositiveCharacteristic §2.2.

Route: (a) Rows over ℕ that pass are determined by 2.1(a), 1.2(ii), 1.3(b) and 2.1(c). Those of the statement lie in the alphabet: the depths are below #V ≤ M (1.2(iv)), and every subtree total is at most Σ w ≤ MB (1.3(b)). (b) is 2.1(c). Count: 2.1(d) with X = M + B + 2, as M ≤ X and MB + 1 ≤ X²; so there are at most X^7 ≤ X^10 letters.

Route detail: in full.

**Checks.**

- *Exhaustive runs (computed).* For M = B = 1 on every map with at most one vertex (11 maps), and for M = 2, B = 1 on every two-vertex map (764 maps), with every set of roots and every weight vector with entries up to B + 1 (27,565 cases): exactly one labelling passes, the one of (a), in each of the 5,332 cases where (a) applies, and all 7,988 passing labellings with exactly one root carry the total of the weights.
- *Weights above B.* One vertex as root with M = 1 and weight B + 1 has no passing labelling: σ would be B + 1, outside [B + 1].
- *M = 0.* The alphabet is empty. Both clauses hold vacuously, since a map with exactly one root is nonempty and has no labelling by an empty alphabet.

### 2.3 The name scheme

Prove: for every M ∈ ℕ, the rows for (M, M, M), the name check and the name τ form a name scheme for M, with 4M²(M + 1) ≤ (M + 2)^10 letters. More precisely:

- (a) on a connected map with #V ≤ M and exactly one root, exactly one labelling passes, namely (parent labels, subtree sizes, the preorder numbering);
- (b) with exactly one root, a passing labelling forces G connected, τ injective and #V ≤ M;
- (c) if V is nonempty and a labelling passes, some vertex is a root.

Locator: OAI26lib, D/SeparatorTree.lean (nameScheme), D/SeparatorSpec.lean (NameScheme). Lean: `exists_nameScheme`, the existence of a `NameScheme` for M with at most (M + 2)^5 letters, which the scheme of this section gives.

*Needs:* 1.2, 1.3, 1.4, 2.1; PlanarPricesInPositiveCharacteristic §2.2.

Route: (a) as in 2.2, with 2.1(b) and 1.4. Subtree sizes are at most #V ≤ M, and preorder numbers lie below #V. (b) The map is connected by 1.2(iii), and τ is the preorder numbering for the subtree sizes (2.1(b)), hence injective (1.4); an injective τ into [M] forces #V ≤ M. (c) 1.2(i). Count: 4 ≤ (M + 2)², M² ≤ (M + 2)² and M + 1 < M + 2, so 4M²(M + 1) ≤ (M + 2)^5 ≤ (M + 2)^10.

Route detail: in full.

**Checks.**

- *Exhaustive runs (computed).* On every two-vertex map (764 maps) with M = 2 and every set of roots: with one root, exactly one labelling passes when the map is connected (1,328 cases), namely the one of (a), and none otherwise. Every passing labelling with one root has distinct names, and no labelling passes without a root (764 cases). With M = 1, no labelling passes on any two-vertex map with one root (1,528 cases).

### 2.4 The class (NS)

Prove: (NS) holds, that is, name schemes exist for every M and sum schemes for all M and B. This is the class (NS) of NoPatchRuleByDiagonalization §4.1, which is PlanarPricesInPositiveCharacteristic §2.2(c); this section writes its complete route.

Locator: OAI26lib, D/SeparatorTree.lean (HasNames.assemblyStep), D/SeparatorSpec.lean (HasNames). Lean: the class is the existence of a `NameScheme` for every M and of a `SumScheme` for all M and B, which `exists_nameScheme` and `exists_sumScheme` give.

*Needs:* 2.2, 2.3; NoPatchRuleByDiagonalization §4.1; PlanarPricesInPositiveCharacteristic §2.2.

Route: 2.2 and 2.3.

Route detail: in full.

Comparison. The schemes have four ports and weights in ℕ, as NoPatchRuleByDiagonalization §4.1 asks. Their counts, (M + B + 2)^7 and (M + 2)^5, lie within the bounds (M + B + 2)^10 and (M + 2)^10 of PlanarPricesInPositiveCharacteristic §2.2(c). The same schemes for any number of ports, and sum schemes with weights in any commutative monoid, belong to the general theory of local certification (Scope and ownership).

**Checks.**

- *Sizes.* At M = B = 1 the sum scheme has 4·1·2² = 16 letters ≤ 4^7, and the name scheme has 4·1·2 = 8 letters ≤ 3^5.

### Examples

One vertex with four stubs under the three checks; the empty alphabet at M = 0; weights above B.

### Dependencies

2.1 uses 1.2–1.4. 2.2 uses 1.2, 1.3, 2.1 and PlanarPricesInPositiveCharacteristic §2.2. 2.3 uses 1.2–1.4, 2.1 and PlanarPricesInPositiveCharacteristic §2.2. 2.4 uses 2.2, 2.3, NoPatchRuleByDiagonalization §4.1 and PlanarPricesInPositiveCharacteristic §2.2.

## Layer 3: Panels at radius one

The disc criterion of NoPatchRuleByDiagonalizationPartII reads planarity off the runs of the face permutation. This layer gives the darts keys and marks from the names and terminals of their vertices, so that the run labels become data held at the vertices and the criterion a condition of radius one. With the schemes of Layer 2 this certifies panels and closes the class (PC).

### 3.1 Marks and keys of darts

Fix M, b ≥ 1, a port map G on a finite set V, terminals t : V → {none} ∪ [b] and injective names ν : V → [M]. Define the *mark* and the *key* of a dart:

- mark(v, p) = t(v) if p = 0, and none otherwise;
- key(v, p) = 4ν(v) + p + 4M·[mark(v, p) = none] ∈ [8M].

Prove:

- (a) (φ, mark, key) is a run structure on the darts with keys in [8M] and b marks (NoPatchRuleByDiagonalizationPartII §2.4): keys are injective, and marked keys are below 4M, hence below every unmarked key.
- (b) The darts marked i are exactly the (v, 0) with t(v) = i; so exactly one dart is marked i if and only if exactly one vertex has terminal i.

Locator: OAI26lib, D/DiskPanel.lean (PanelChecker.mark, PanelChecker.key, PanelChecker.runs, mark_eq, each_iff).

*Needs:* NoPatchRuleByDiagonalizationPartII §2.4.

Route: (a) 4ν(v) + p with p < 4 determines (ν(v), p), and ν is injective. The shift by 4M separates marked from unmarked keys. (b) By the definition of mark.

Route detail: in full.

**Checks.**

- *One vertex.* For M = 1, b = 1, and one vertex of name 0 with terminal 0, the keys at the ports 0, 1, 2, 3 are 0, 5, 6, 7.
- *The shift is needed.* Without the term 4M·[mark = none], a marked dart (v, 0) with ν(v) = 1 has key 4, above the unmarked dart (w, 0) with ν(w) = 0 and key 0; the priority of marked keys in NoPatchRuleByDiagonalizationPartII §2.4 fails.
- *Injective names are needed.* Two vertices with the same name and no terminal have the same key at each port.

### 3.2 The panel criterion in counts

Prove: in the setting of 3.1, if exactly one vertex has terminal 0 and G is connected, then G is a panel for t if and only if

- port 0 of every vertex with a terminal is a stub;
- #{d : root(d) = d} + #V = #{d : d is marked or key(d) < key(flip d)} + 1; and
- the run structure is ordered.

Locator: OAI26lib, D/DiskPanel.lean (CountEq, criterion), D/DiskEuler.lean (Net, Runs.Ordered, Runs.Ordered.each, Net.criterion_runs) and D/Disk.lean (Map.Panel).

*Needs:* 3.1; NoPatchRuleByDiagonalizationPartII §§2.4 and 2.5; NoPatchRuleByDiagonalization §2.1.

Route: forward, a panel has each terminal i at exactly one vertex r_i, with (r_i, 0) a stub. Then G with the list ((r_0, 0), …, (r_(b−1), 0)) is a boundary net of NoPatchRuleByDiagonalizationPartII Layer 2: connected, with distinct stubs and b ≥ 1. Its marked darts are exactly the (r_i, 0), with (r_i, 0) marked i (3.1(b)), and NoPatchRuleByDiagonalizationPartII §2.5 gives the count and orderedness from the area identity along that list. Backward, orderedness with exactly one dart marked 0 gives exactly one dart marked i for each i (NoPatchRuleByDiagonalizationPartII §2.4(c)), hence each terminal at exactly one vertex (3.1(b)). With the stub clause, G and ((r_i, 0))_i form a boundary net, and NoPatchRuleByDiagonalizationPartII §2.5 gives the area identity; with connectedness, G is a panel (NoPatchRuleByDiagonalization §2.1).

Route detail: in full.

**Checks.**

- *Exhaustive runs (computed).* On every connected port map with one or two vertices (10 and 664 maps), with the names 0, …, #V − 1, M = #V, b ∈ {1, 2} and every choice of terminals in which exactly one vertex has terminal 0 (20 and 3,984 cases), the three conditions hold exactly when the map is a panel, the area identity being decided by exact linear algebra on the flows (4 and 406 panels). The same holds on two vertices for M = 3, every injective naming and b ≤ 3 (47,808 cases).
- *The stub clause is needed.* Take two vertices named 0 and 1, M = b = 2, terminal 0 at the vertex 0 and terminal 1 at the vertex 1, and the pairs (0, 0)–(0, 1), (0, 2)–(1, 0), (0, 3)–(1, 2) and (1, 1)–(1, 3). The map is connected; φ has the cycle (0, 0), (0, 2), (1, 1), (1, 0), (0, 3), (1, 3), (1, 2) and fixes (0, 1). The roots are (0, 0), (1, 0) and (0, 1), so the left side is 3 + 2 = 5. The darts counted on the right are the marked (0, 0) and (1, 0), and (0, 3) and (1, 1), whose keys 11 and 13 are below the keys 14 and 15 of their partners, so the right side is 4 + 1 = 5. The label of φ(0, 0) = (0, 2) carries the mark 1 and that of φ(1, 0) = (0, 3) the mark 0, so the structure is ordered. Yet (0, 0) is not a stub, so the map is no panel. Among the two-vertex cases with b = 2 above, 138 non-panels satisfy the count and the order without the stub clause (computed).
- *Connectedness is needed.* Let v have four stubs and terminal 0, and let w have its ports 0, 2 paired and 1, 3 paired, with no terminal. The count and the order hold, since w contributes 1 − 2 + 1 = 0 to #V − E + F₀: the roots are the marked dart and one dart of each face cycle without a mark, and the counted darts the marked one and one dart of each edge, so the count of 3.2 reads #V − E + F₀ = 1 here, the form of NoPatchRuleByDiagonalizationPartII §2.3(c). The map is not connected, so it is no panel. It is not even a disk along ((v, 0)): the flows x, y, −x, −y at w have total area 2(x₁y₂ − x₂y₁) ≠ 0 in general, the area being that of NoPatchRuleByDiagonalization §2.1, while the boundary value is 0 (computed).

### 3.3 Data of radius one

In the setting of 3.1, the *datum* of v is (t(v), ν(v), tags), where the tags are a run label in [8M] × [8M] × ({none} ∪ [b]) for each port (NoPatchRuleByDiagonalizationPartII §2.4). In an environment of data at v:

- the key and mark of (v, p) are read from the datum of v as in 3.1, and the key of flip(v, p) from the datum of the peer at p and the port of flip(v, p);
- next_p is the tag that the peer at port p holds at the port following the port of flip(v, p), that is, the tag at φ(v, p);
- *Generate*: for every p, the run check of NoPatchRuleByDiagonalizationPartII §2.4 holds at (key(v, p), mark(v, p), the tag at p, next_p);
- left = 1 + #{p : the first entry of the tag at p is key(v, p)};
- right = #{p : (v, p) is marked or key(v, p) < key(flip(v, p))};
- *Verify*: if t(v) ≠ none, then flip(v, 0) has the key of (v, 0); and for every p marked i, the third entry of next_p is i + 1.

Prove:

- (a) Exactly one family of tags passes Generate at every vertex: the run labels of the run structure of 3.1.
- (b) If exactly one vertex has terminal 0, G is connected and the tags pass Generate everywhere, then G is a panel for t if and only if Verify holds at every vertex and Σ_v left = Σ_v right + 1.
- (c) left ≤ 5 and right ≤ 4 at every vertex.

Locator: OAI26lib, D/DiskPanel.lean (count, count_le, sum_count, Tags, Data, code, nextLabel, Generate, left, right, Verify, view, generate_iff, gen_unique, verify).

*Needs:* 3.1, 3.2; NoPatchRuleByDiagonalizationPartII §2.4.

Route: (a) Generate at every vertex says that the tags, read as a labelling of the darts, pass the run check at every dart. That labelling is the run labels, and only it (NoPatchRuleByDiagonalizationPartII §2.4(b)). (b) With the run labels as tags: keys are injective, so the first clause of Verify is the stub clause of 3.2, and its second clause, at every vertex, is orderedness. A dart is its own root exactly when the first entry of its label is its key (NoPatchRuleByDiagonalizationPartII §2.4(a)). So Σ_v left = #V + #{d : root(d) = d} and Σ_v right = #{d : d is marked or key(d) < key(flip d)}. Apply 3.2. (c) Four ports.

Route detail: in full.

**Checks.**

- *One vertex.* Take b = 1, M = 1, and one vertex with four stubs and terminal 0, so that the keys are 0, 5, 6, 7 (3.1). Then φ(v, p) = (v, p + 1), every run ends at (v, 0), the only root, and the count reads 1 + 1 = 1 + 1. The structure is ordered, since 0 + 1 = 0 modulo 1. So left = 2, right = 1 and 2 = 1 + 1: it is a panel (computed).

### 3.4 The panel certificate and the class (PC)

Let b ≥ 1, N a name scheme for M and S a sum scheme for (M, 5). A *letter* is (x, tags, y, z), with x a letter of N, tags as in 3.3, and y and z letters of S. The root bit of v is [t(v) = 0]. For an environment of pairs (terminal, letter), its *data environment* has at each vertex the datum (terminal, N-name of x, tags). The test asks *Fill* and *Accept*:

- *Fill*: the N-test holds on the x-letters with the root bit; Generate holds on the data environment; the S-test holds on the y-letters with the root bit and weight left, and on the z-letters with the root bit and weight right, left and right taken at the data environment (3.3);
- *Accept*: Verify holds on the data environment, and the S-total of y is the S-total of z plus 1.

The name of a letter is the N-name of x. Prove:

- (a) These letters, test and names form a panel certificate for M and b, with at most (M + b + 2)^126 ≤ (M + b + 2)^1000 letters.
- (b) Hence (PC) holds given (NS), and by 2.4 it holds. This is the class (PC) of NoPatchRuleByDiagonalization §4.1, which is PlanarPricesInPositiveCharacteristic §2.2(d); this section writes its complete route.

Locator: OAI26lib, D/DiskPanel.lean (PanelChecker.alphabet, PanelChecker.card, PanelChecker.root, project, Fill, Accept, loc, root_unique, fill_unique, fill_sound, cert, HasPanelCert.assemblyStep) and D/DiskSpec.lean (PanelCert, HasPanelCert). Lean: `exists_panelCertificate`, for every M and every b ≥ 1 a `PanelCertificate` for M and b with at most (M + b + 2)^126 letters, which (a) and 2.4 give.

*Needs:* 2.4, 3.3; NoPatchRuleByDiagonalization §4.1; PlanarPricesInPositiveCharacteristic §2.2.

Route:

- *Count.* Put u = M + b + 2 ≥ 3. N has at most (M + 2)^10 ≤ u^10 letters. A family of tags takes (8M·8M·(b + 1))^4 ≤ u^36 values, as 8M ≤ u^4 and b + 1 ≤ u. S has at most (M + 7)^10 ≤ u^40 letters, as M + 7 ≤ u^4. In all, u^(10 + 36 + 80) = u^126.
- *Validity.* On a panel with #V ≤ M, exactly one vertex is a root and G is connected. The components are fixed in turn. N gives exactly one passing family of x-letters, whose names are injective by its soundness. Given those names, 3.3(a) gives exactly one family of tags, the run labels. Given the tags, the weights left ≤ 5 and right ≤ 4 (3.3(c)) give exactly one family of y-letters and one of z-letters by the validity of S. Their S-totals are Σ_v left and Σ_v right by the soundness of S, so Accept holds by 3.3(b), G being a panel. A passing labelling has these four components.
- *Soundness.* With exactly one vertex of terminal 0, Fill gives through N that G is connected, the names are injective and #V ≤ M. Through S it gives that the totals are Σ_v left and Σ_v right, V being nonempty. Accept at every vertex is then the condition of 3.3(b), so G is a panel.
- *Rootedness.* That of N.

Route detail: in full.

**Checks.**

- *The count at M = b = 1.* u = 4: the tags take (8·8·2)^4 = 2^28 values, within 4^36.
- *The weights fix S.* left reaches 5 only when all four darts at a vertex are roots of their runs, and right is at most 4. So a sum scheme for (M, 5) serves both totals, and the validity of S applies.

### Examples

The vertex with four stubs and terminal 0 with its keys, runs, counts and data; a vertex with a torus vertex beside it, which passes the counts without being connected; two vertices whose terminal 0 sits at a paired port 0, which pass the count and the order without being a panel; the size of the alphabet at M = b = 1.

### Dependencies

3.1 uses NoPatchRuleByDiagonalizationPartII §2.4. 3.2 uses 3.1, NoPatchRuleByDiagonalizationPartII §§2.4 and 2.5 and NoPatchRuleByDiagonalization §2.1. 3.3 uses 3.1, 3.2 and NoPatchRuleByDiagonalizationPartII §2.4. 3.4 uses 2.4, 3.3, NoPatchRuleByDiagonalization §4.1 and PlanarPricesInPositiveCharacteristic §2.2.

## Layer 4: Merging steps

A merging step sends each block of a partition that is heavily joined to a centre into that centre, and keeps centres lightly joined. Merging rounds on multigraphs, with their progress inequality and iteration, are EdgeSeparatorsOfMinorSparseGraphs §§8.1–9.1. This layer reads them on the multigraph of a port map with the library's constants, adds the leaders that the cuts of NoPatchRuleByDiagonalization §2.3 ask for, and starts the iteration from injective names.

### 4.1 The multigraph of a port map

The *multigraph* of a port map G on a finite set V is the Mathlib `Graph` on V whose edges are the unordered pairs {d, flip d} of distinct partner darts (in `Sym2` of the darts), the edge {d, flip d} linking v(d) and v(flip d). For p : V → I, write P_i = p⁻¹(i), e(A, B) for the number of edges between disjoint vertex sets A and B, deg(A) for the number of edges with exactly one end in A (the size of Mathlib's `Graph.edgeCut`), as in EdgeSeparatorsOfMinorSparseGraphs Conventions, and e(P) for the number of non-loop edges whose ends lie in different blocks, as in EdgeSeparatorsOfMinorSparseGraphs §8.1. Prove:

- (a) An edge is a loop exactly when d and flip d lie at one vertex; every vertex has at most 4 non-loop incidences (Tau Ceti's `Graph.nonloopIncidenceCount`); and the number of non-loop edges is at most 2·#V.
- (b) For p : V → I with I finite, and labels i ≠ j: the number of darts d with p(v(d)) = i and p(v(flip d)) = j is e(P_i, P_j); the number of darts d with p(v(d)) = i ≠ p(v(flip d)) is deg(P_i); and cross(p) = 2·e(P).
- (c) For U ⊆ V nonempty, the map induced on U is connected if and only if U is a connected set of the multigraph (Tau Ceti's `Graph.Connected` of `Graph.induce`). So p is a partition into connected blocks exactly when it is a connected labelled partition (EdgeSeparatorsOfMinorSparseGraphs §1.1).
- (d) If G is k-sparse, every connected labelled partition of its multigraph is (100, k)-sparse, and the multigraph is (100, k)-minor-sparse (EdgeSeparatorsOfMinorSparseGraphs §1.1).

This section belongs in NoPatchRuleByDiagonalizationPartII, Layer 4 (sparse minors), beside NoPatchRuleByDiagonalizationPartII §4.3, whose comparison reads k-sparseness as minor-sparseness of the same multigraph through NoPatchRuleByDiagonalization §2.2(b) and EdgeSeparatorsOfMinorSparseGraphs §1.1.

Locator: written here. The library counts the same quantities on darts: OAI26lib, D/SeparatorProgress.lean (vol, wt, wt_symm, degree, degree_le, sum_degree) and D/SeparatorSpec.lean (Map.arcs, Map.Sparse, Map.cross).

*Needs:* Mathlib `Graph`, `Graph.edgeCut`, `Graph.induce`, `Sym2`; Tau Ceti `Graph.nonloopIncidenceCount`, `Graph.Connected`, `Graph.connected_iff_toSimpleGraph_connected`; EdgeSeparatorsOfMinorSparseGraphs §§1.1 and 8.1; PlanarPricesInPositiveCharacteristic §2.2; NoPatchRuleByDiagonalization §2.2.

Route: (a) A vertex holds four darts. Each non-loop edge has two darts at distinct vertices, so there are at most 4·#V/2 of them. (b) A dart from block i to block j ≠ i is one end of exactly one edge between P_i and P_j, and each such edge has exactly one dart at P_i. Each edge between blocks has its two darts counted in cross(p). (c) A chain of peers inside U is a walk of the induced multigraph, and conversely; loops and stubs join nothing new, and connectedness is read in the simplification (`Graph.connected_iff_toSimpleGraph_connected`). For the blocks of a partition into connected blocks, the forward direction is the part of NoPatchRuleByDiagonalization §2.2(b) that makes the nonempty blocks connected branch sets of the simple graph of G. Empty blocks are connected for port maps, and exempt for labelled partitions. (d) For a connected labelled partition p and a set T of labels, the unordered pairs of distinct labels of T joined by an edge are the pairs joined within T⁺, the labels with nonempty blocks. By (b), these are the edges of the simple graph on the nonempty blocks of s = T⁺ in NoPatchRuleByDiagonalization §2.2(b), p being a partition into connected blocks by (c), so there are at most 100·(#T⁺ + k) of them. The converse of the labelled form of EdgeSeparatorsOfMinorSparseGraphs §1.1 gives minor-sparseness.

Route detail: in full.

**Checks.**

- *Loops do not count.* One vertex with its ports 0 and 1 paired has one loop, no non-loop incidence, and no dart leading to another block.
- *Multiplicity counts.* Two vertices u and w with (u, 0) paired with (w, 0) and (u, 1) with (w, 1) have two parallel edges. In singleton blocks e(P_u, P_w) = 2, while the simplification would give 1, and cross = 4 = 2·2.

### 4.2 Merging steps, leaders and loads

Let G be a port map on a finite set V, I a finite set, p : V → I and Q ∈ ℕ. Put:

- vol(i) = #p⁻¹(i);
- wt(i, j) = #{darts d : p(v(d)) = i, p(v(flip d)) = j, i ≠ j};
- degree(i) = Σ_j wt(i, j);
- load(i) = Q·degree(i) + vol(i).

For n : V → I, p is *led by* n when it is a partition into connected blocks and every nonempty block p⁻¹(i) contains a vertex w with n(w) = i. For C ∈ ℕ, a *merging step with constant C* for (G, p, Q) is f : I → I such that:

- f ∘ f = f;
- load(i) < C·Q·wt(i, f(i)) whenever f(i) ≠ i;
- C·Q·wt(i, j) ≤ load(i) whenever f(i) = i and f(j) = j.

The labels fixed by f are its *centres*. A *merging step* is a merging step with constant 1024. Prove, for a merging step f with constant C:

- (o) *Rounds.* For C, Q ≥ 1, the merging steps with constant C for (G, p, Q) are exactly the merging rounds with constants (C, Q) on the labelled partition p of the multigraph of G (EdgeSeparatorsOfMinorSparseGraphs §8.1). For Q = 0 or C = 0 the only merging step is the identity.
- (a) *Leaders.* If p is led by n, so is f ∘ p.
- (b) *Loads.* The load of f ∘ p at every i is at most (C + 1)·load(i). For merging steps it is at most 1025·load(i).
- (c) *Singletons.* If n : V → I is injective, then n is led by n and load(i) ≤ 4Q + 1 for every i, computed for n.

Locator: OAI26lib, D/SeparatorProgress.lean (Led, Led.base, flood, vol, wt, wt_symm, dart_of_pos, degree, load, Step, Step.dart, Step.led, load_singleton, degree_coarsen, load_coarsen_le, Step.load_le). Lean: `vol`, `PortMap.wt`, `PortMap.degree`, `PortMap.load` and `PortMap.IsMergingStep`, the definitions of this section that 4.4 and 5.3 use.

*Needs:* 4.1; EdgeSeparatorsOfMinorSparseGraphs §§8.1 and 8.2; PlanarPricesInPositiveCharacteristic §2.2.

Route: (o) By 4.1(b), wt(i, j) = e(P_i, P_j) for i ≠ j and load(i) = ℓ(i). The three clauses are those of a round, wt(i, i) being 0 for the case i = j of the last. If Q = 0 or C = 0, f(i) ≠ i would need load(i) < 0, and the identity satisfies the last clause. In what follows, C, Q ≥ 1; otherwise f is the identity and (a)–(b) are immediate.

(a) *Connected blocks.* EdgeSeparatorsOfMinorSparseGraphs §8.2(b), through 4.1(c). *Leaders.* f(i) ≠ i forces wt(i, f(i)) > 0, so f(i) names a nonempty block of p. If f(i) = i, the leader of block i serves. Otherwise the leader w of block f(i) has f(p(w)) = f(f(i)) = f(i) and n(w) = f(i).

(b) EdgeSeparatorsOfMinorSparseGraphs §8.2(c) bounds the load of the merged block at every centre i by (C + 1)·ℓ(i), with no connectivity hypothesis. A label i that is not a centre has an empty merged block, of load 0, since f(j) = i forces f(i) = f(f(j)) = i.

(c) Each block of n has at most one vertex, of at most four darts.

Route detail: in full.

**Checks.**

- *Random steps (computed).* On 150 random maps with at most five vertices, at most four labels and Q ≤ 2, every merging step with constant C ∈ {1, 2, 4, 1024} (770 steps in all) satisfies (b).
- *A path.* On the path a – b – c in singleton blocks named 0, 1, 2 with Q = 1, the loads are 2, 3 and 2. The map sending all three labels to 1 is a merging step with constant 4, since 2 < 4·1·1, and the merged block {a, b, c} has load 3 ≤ 5·3. With constant 2 no label merges, since 2 < 2 fails.
- *Idempotence is needed for leaders.* On the same path with names n = p, the map 0 ↦ 1, 1 ↦ 2, 2 ↦ 2 is not idempotent. Under it the block named 1 is {a}, which contains no vertex named 1.

### 4.3 Progress

Prove: let f be a merging step for (G, p, Q). If p is a partition into connected blocks, every load is at most m and G is k-sparse, then x + 4096·y ≤ 4096·x + #V + m·k, where x = Q·cross(p) and y = Q·cross(f ∘ p).

Locator: OAI26lib, D/SeparatorProgress.lean (layer, Step.centers, cross_coarsen, Step.cross_le, Step.progress).

*Needs:* 4.1, 4.2; EdgeSeparatorsOfMinorSparseGraphs §8.3; PlanarPricesInPositiveCharacteristic §2.2.

Route: if Q = 0, then x = y = 0. Let Q ≥ 1. By 4.2(o) and 4.1(d), f is a merging round with constants (1024, Q) on a (100, k)-sparse labelled partition with loads at most m. EdgeSeparatorsOfMinorSparseGraphs §8.3 with C = 1024, c = 100 and M = m, read in edges (x/2 and y/2 by 4.1(b)), gives 2^20·y/2 ≤ (2^20 − 824)·x/2 + 100·(#V + m·k). Dividing by 128, 4096·y ≤ (130969/32)·x + (25/32)·(#V + m·k) ≤ 4095·x + #V + m·k.

Route detail: in full.

**Checks.**

- *Constants (computed).* (2^20 − 824)/256 = 130969/32 = 4092.78125 and 100/128 = 25/32.
- *Random steps (computed).* On random partitions into connected blocks of maps with at most five vertices, which are 0-sparse (the joined ordered pairs of blocks of s lie among its m ≤ 5 nonempty blocks, at most m(m − 1) ≤ 200·m ≤ 200·#s of them), all 369 merging steps satisfy x + 4096·y ≤ 4096·x + #V with m the largest load.
- *The identity.* When the identity is a merging step, y = x and the inequality reads x ≤ #V + m·k.

### 4.4 Iteration

Prove: let n : V → I be injective and a, b, K ∈ ℕ with 2a ≤ Q, 4Q ≤ 2^b and 1025^(4096b)·(4Q + 1) ≤ K. Let p_0 = n and p_(t+1) = f_t ∘ p_t, with f_t a merging step for (G, p_t, Q), for t < 4096b. Then p_(4096b) is a cut of shrink a and block size K for the names n (NoPatchRuleByDiagonalization §2.3).

Locator: OAI26lib, D/SeparatorProgress.lean (load_singleton, decay, iterates) and D/SeparatorSpec.lean (Cut, Map.Sparse, Map.cross). Lean: `PortMap.isCut_of_mergingSteps`.

*Needs:* 4.1, 4.2; EdgeSeparatorsOfMinorSparseGraphs §9.1; NoPatchRuleByDiagonalization §2.3.

Route:

- *Q = 0.* Then a = 0, every f_t is the identity (4.2(o)), the blocks are those of n, of at most one vertex, with leaders (4.2(c)), and K ≥ 1.
- *Transport along n.* Let Q ≥ 1. Every value of p_t lies in n(V). This holds for p_0, and when f_t(i) ≠ i the block f_t(i) of p_t is nonempty, because wt(i, f_t(i)) > 0. So each f_t maps n(V) into itself. Relabelled through n⁻¹, the f_t become merging rounds with constants (1024, Q) (4.2(o)) on partitions of V labelled by V, starting from the labelling of V by itself, with the same blocks, loads and cut edges; the labels outside n(V) keep empty blocks throughout.
- *Blocks.* EdgeSeparatorsOfMinorSparseGraphs §9.1 applies with C = 1024, c = 100 (C > 2c), degrees at most Δ = 4 (4.1(a)), R = 4096b and its constant K₀ = 1025^R·(4Q + 1) ≤ K. The blocks of p_R are connected, with at most K₀ ≤ K vertices, and they have leaders by 4.2(a) and (c).
- *The cut size.* For every k with G k-sparse, the multigraph is (100, k)-minor-sparse (4.1(d)), and EdgeSeparatorsOfMinorSparseGraphs §9.1 gives e(P_R) ≤ λ^R·e(G) + 100·(#V + K₀·k)/(824·Q), with λ = 1 − 824/2^20. As 16·λ^4096 < 1, λ^R ≤ 16^(−b). With e(G) ≤ 2·#V, 2a ≤ Q and 4a ≤ 2Q ≤ 2^(b−1): a·cross(p_R) = 2a·e(P_R) ≤ 4a·16^(−b)·#V + (25/206)·(#V + K·k) ≤ #V + K·k.

Route detail: in full.

**Checks.**

- *The decay (computed).* λ^4096 = 0.039954… and 16·λ^4096 = 0.6393… < 1.
- *Small parameters.* a = 1, Q = 2, b = 3 satisfy 2a ≤ Q and 4Q = 8 ≤ 2³; then R = 12288 and K = 1025^12288·9.

### Examples

The two parallel edges and the loop as multigraph edges; the path a – b – c at constants 2 and 4; a non-idempotent map without leaders; the parameters a = 1, Q = 2, b = 3.

### Dependencies

4.1 uses Mathlib's `Graph`, Tau Ceti's incidence counts and connectedness, EdgeSeparatorsOfMinorSparseGraphs §§1.1 and 8.1, PlanarPricesInPositiveCharacteristic §2.2 and NoPatchRuleByDiagonalization §2.2. 4.2 uses 4.1, EdgeSeparatorsOfMinorSparseGraphs §§8.1 and 8.2 and PlanarPricesInPositiveCharacteristic §2.2. 4.3 uses 4.1, 4.2, EdgeSeparatorsOfMinorSparseGraphs §8.3 and PlanarPricesInPositiveCharacteristic §2.2. 4.4 uses 4.1, 4.2, EdgeSeparatorsOfMinorSparseGraphs §9.1 and NoPatchRuleByDiagonalization §2.3.

## Layer 5: A deterministic merging rule

The rule of this layer fixes, for each block, the centre it joins, and its unique solution is a merging step with constant C (4.2). Section 5.1 assigns to a weight vector w on [M] with total d > 0 and a trial k ∈ [C] the name x whose interval [C·below(x), C·(below(x) + w(x))) contains k·d, and a given fallback when d = 0. Read on the weights wt(i, ·) of a block i, these names are the targets of i, and every j with degree(i) < C·wt(i, j) is one of them (5.1(b)). Section 5.2 takes the target of the least trial satisfying a predicate, or the fallback when no trial does, and 5.3 asks of the target j that it precede i, be a centre and satisfy load(i) < C·Q·wt(i, j). C is any natural number, and for C = 0, with no trial, nothing merges; the library's rule has C = 1024.

### 5.1 Quantiles

Fix C ∈ ℕ; a *trial* is k ∈ [C]. For w : [M] → ℕ with total d put below(x) = Σ_(j<x) w(j). For i, x ∈ [M], k ∈ [C] and β, μ ∈ ℕ, Hit_C(i, k, d, x, β, μ) holds when:

- x = i, if d = 0;
- C·β ≤ k·d < C·(β + μ), if d ≠ 0.

Prove:

- (a) For every fallback i ∈ [M] and trial k, exactly one x ∈ [M] satisfies Hit_C(i, k, d, x, below(x), w(x)); call it q_w(i, k).
- (b) Every x with d < C·w(x) is q_w(i, k) for some k.

At C = 1024 this is the condition Hit of the library and its 1024 quantiles.

Locator: OAI26lib, D/SeparatorDecision.lean (Trial, Hit, below, below_plus, below_lt, window, hit, quantile, hit_iff, heavy_quantile), with C = 1024. Lean: `below` and `Hit`, the definitions that 5.3 uses.

*Needs:* Lean core `Nat.div_lt_iff_lt_mul`.

Route: (a) For d = 0 only i qualifies. For d > 0 the intervals [C·below(x), C·(below(x) + w(x))) partition [0, C·d), which contains k·d since k < C. Uniqueness follows from below(x) + w(x) ≤ below(y) for x < y. (b) If d < C·w(x), then d > 0 and w(x) ≥ 1. Let t = below(x) + w(x) ≤ d and k = ⌊(C·t − 1)/d⌋. Then k < C, as C·t − 1 < C·d. Also k·d ≤ C·t − 1 < C·t. Finally (k + 1)·d > C·t − 1, so (k + 1)·d ≥ C·t and k·d ≥ C·t − d = C·below(x) + (C·w(x) − d) > C·below(x).

Route detail: in full.

**Checks.**

- *Exhaustive runs (computed).* For every weight vector on at most four names with entries at most 3 (340 vectors), every C ∈ {1, 2, 3, 4, 1024}, every fallback and every trial (1,294,568 cases), exactly one quantile exists, and every heavy name is among the quantiles of every fallback.
- *A small case.* For w = (1, 3), d = 4 and C = 4, the trial 0 gives x = 0 and the trials 1, 2, 3 give x = 1; only x = 1 is heavy (4 < 12, while 4 < 4 fails).
- *Half-open intervals are needed.* With closed intervals the same w at k = 1 would hit both x = 0 (4 ≤ 4·1) and x = 1.

### 5.2 Picks

For a *fallback* i ∈ [M], q : [C] → [M] and a predicate P on trials, x is *picked* when either no k satisfies P and x = i, or x = q(k) for the least k satisfying P. Prove: exactly one x is picked.

At C = 1024 these are the picks of the library.

Locator: OAI26lib, D/SeparatorDecision.lean (Pick, pick), with C = 1024. Lean: `Picked`, the definition that 5.3 uses.

*Needs:* Mathlib `Finset.min'`.

Route: the least element of a nonempty set of trials, or the fallback.

Route detail: in full.

**Checks.**

- *The least trial decides.* With q(0) = 2, q(1) = 3 and P true at both, the pick is 2; with P false everywhere it is i.

### 5.3 The rule

Fix C ∈ ℕ, G, p : V → [M] and Q, with loads as in 4.2. Say that j *precedes* i when load(j) > load(i), or the loads are equal and j < i. The *targets* of i are q_(wt(i, ·))(i, k) for k ∈ [C] (5.1). A map f : [M] → [M] *follows the C-rule* when, for every i, f(i) is picked (5.2) from the targets of i, with fallback i, for the predicate "the target j precedes i, f(j) = j, and load(i) < C·Q·wt(i, j)". Following the rule means following the 1024-rule. Prove:

- (a) For every C ∈ ℕ, exactly one f follows the C-rule, and it is a merging step with constant C for (G, p, Q) (4.2); for C = 0 it is the identity. For C, Q ≥ 1 it is therefore a merging round with constants (C, Q) of EdgeSeparatorsOfMinorSparseGraphs §8.1 (4.2(o)).
- (b) In particular, exactly one f follows the rule, and it is a merging step.

Locator: OAI26lib, D/SeparatorDecision.lean (Before, before_wf, targets, Ok, Rule, rule, targeted, Rule.ok, Rule.no, Rule.light, Rule.step), with C = 1024. Lean: `PortMap.Precedes`, `PortMap.FollowsRule` and `PortMap.existsUnique_followsRule`, which states (a); (b) is its instance C = 1024.

*Needs:* 1.1, 4.2, 5.1, 5.2; EdgeSeparatorsOfMinorSparseGraphs §8.1; Mathlib `Finite.wellFounded_of_trans_of_irrefl`.

Route: precedence is a strict order on a finite set, hence well-founded (`Finite.wellFounded_of_trans_of_irrefl`). The predicate at i reads f only at targets preceding i, so 1.1 with 5.2 gives exactly one f; for M = 0 the empty map is the only one, and for C = 0 every pick is the fallback, so f is the identity.

*Merging step.* Idempotence and the heavy clause are read off the predicate at the picked target. For the last clause, let i be a centre and j precede i with f(j) = j and load(i) < C·Q·wt(i, j). Then Q ≥ 1 and degree(i) < C·wt(i, j), degree(i) being the total of wt(i, ·), so j is a target by 5.1(b). The pick is then a target satisfying the predicate, and it is i; but i does not precede itself. Hence C·Q·wt(i, j) ≤ load(i) for centres i ≠ j with j preceding i. If instead i precedes j, apply this to (j, i), using wt(i, j) = wt(j, i) and load(j) ≤ load(i). Finally wt(i, i) = 0.

Route detail: in full.

Comparison. This is the greedy round of EdgeSeparatorsOfMinorSparseGraphs §8.1(a), the labels taken by non-increasing load with ties broken by name. By 5.1(b) a block merges exactly when some preceding centre is heavy for it, as there, and it joins the first such centre among its quantiles. EdgeSeparatorsOfMinorSparseGraphs §8.1(a) proves that a round exists; the rule makes it unique and decidable from C quantiles.

**Checks.**

- *Random maps (computed).* On 150 random maps with at most six vertices, M ≤ 4, Q ≤ 2 and C ∈ {1, 2, 5, 1024} (600 cases, 157 with a merge), exactly one of the M^M maps follows the C-rule, and it is a merging step with constant C. For Q = 0 or C = 1 it is the identity.
- *The path.* On the path a – b – c in singleton blocks named 0, 1, 2 with Q = 1, the loads are 2, 3, 2, and b precedes a, which precedes c. With C = 4 the targets of b are 0, 0, 2, 2, none of them preceding b, so b is a centre. The targets of a and of c are all 1, and 2 < 4·1·1, so f = (1, 1, 1). With C = 2 the rule gives the identity (computed); these are the rounds of the path in EdgeSeparatorsOfMinorSparseGraphs §8.1.

### Examples

The weights (1, 3) with four trials; the path a – b – c under the rule with two and four trials; Q = 0 and C = 1, where nothing merges.

### Dependencies

5.1 uses Lean core arithmetic. 5.2 uses Mathlib's `Finset.min'`. 5.3 uses 1.1, 4.2, 5.1, 5.2, EdgeSeparatorsOfMinorSparseGraphs §8.1 and Mathlib's `Finite.wellFounded_of_trans_of_irrefl`.

## Layer 6: Block systems at radius one

Section 6.1 restricts tests to the blocks of a partition led by injective names: once every peer in another block is masked, a sum scheme rooted at the leaders computes the total of a weight over each block. Section 6.2 uses these block sums for systems of equations in block totals. A label carries a header, which peers in one block must share, and a letter of the sum scheme for each statistic, and the test asks that the certified totals satisfy the equation of its block. When the system has exactly one solution, exactly one labelling passes.

### 6.1 Masked environments and block sums

Fix M, injective names n : V → [M] on a finite set V, and p : V → [M] led by n (4.2). The *masked environment* of a labelling (p, a) at v replaces every peer in another block by v itself, at the same port. Prove:

- (a) *Masking.* The masked environment at v is the environment of a at v in the map induced on the block of v. Hence a labelling passes a test on the masked environments at every vertex if and only if its restriction to each block passes it on the block's induced map. In every nonempty block exactly one vertex has n(v) = p(v).
- (b) *Block sums.* Let S be a sum scheme for (M, B) and w : V → ℕ. If w ≤ B, exactly one labelling a by letters of S passes, at every v, the S-test on the masked environment with root bit [n(v) = p(v)] and weight w(v). For every w, every labelling a that passes these tests has, at every v, S-total of a(v) equal to the sum of w over the block of v.

Locator: OAI26lib, D/SeparatorBlock.lean (Block.mask, masked, fiberRoot, Checks, onFiber, checks_iff, chk, total).

*Needs:* 4.2; PlanarPricesInPositiveCharacteristic §2.2.

Route: (a) Compare the definitions of masking and of the induced map. A nonempty block i contains a vertex w with n(w) = i = p(w), since p is led by n, and only one, since n is injective. (b) A nonempty block has at most M vertices (n is injective) and induces a connected map whose only root is its leader. Apply the validity of S block by block (an empty block carries nothing) and its soundness on each block.

Route detail: in full.

**Checks.**

- *Masking is needed.* Two singleton blocks u and v, joined at their ports 0, with weights 1 and 2, under the sum scheme of 2.2 for (2, 2). Masked, each block is a vertex with four stubs, and the passing rows give totals 1 and 2. Unmasked, the two roots would have to share τ across the edge with τ = σ = 1 at u and 2 at v, and no labelling passes (computed).
- *Singleton blocks.* For p = n every vertex leads its own block, and the S-total at v is w(v).

### 6.2 Systems in block totals compiled to tests of radius one

In the setting of 6.1 (injective names n : V → [M] on a finite set V, and p : V → [M] led by n), let S be a sum scheme for (M, B). A *system* for (M, B) with headers in a set A and statistics in a set St consists of:

- weights ω(e, s) ≤ B, for environments e of pairs (block name, header) and s ∈ St;
- a check χ(i, h, z), for i ∈ [M], h ∈ A and z : St → ℕ.

A *solution* is H : [M] → A with χ(i, H(i), z_i) for every i ∈ [M], present or not, where z_i(s) is the sum, over the vertices v of block i, of ω at the environment of (p, H ∘ p) at v and s. A *label* is (h, (a_s)_(s∈St)), a header and a letter of S for each statistic. A labelling by labels is read through the triples (n(v), p(v), label of v), and at an environment of such triples (name, block name, label) the *test* asks:

- every peer with the same block name has the same header;
- for every s, the S-test on the masked environment of the letters a_s, with root bit [name = block name] and weight ω(environment of (block name, header), s);
- χ(block name, header, s ↦ S-total of a_s).

Prove: if some solution exists, the headers of every passing labelling are H ∘ p for some solution H. If exactly one solution exists, exactly one labelling passes the test at every vertex.

Locator: OAI26lib, D/SeparatorBlock.lean (System, pay, tot, Solution, Label, Test, Valid, Valid.agree, Valid.chk, Valid.solution, compile).

*Needs:* 4.2, 6.1.

Route: headers agree across partners in a block, hence on the block, which is connected. Let H(i) be that header on present blocks and the value of a given solution H₀ on absent ones. On a present block the S-totals of the a_s are the z_i(s) by 6.1(b), so the last clause is χ for H. On an absent block z_i is an empty sum for every choice of headers, so χ(i, H(i), z_i) is the clause of H₀. Hence H is a solution. If H is the only solution, the labelling (H(p(v)), (a_s)_s), with the a_s of 6.1(b) for the weights ω(·, s), passes. Every passing labelling has these headers, and by 6.1(b) these letters.

Route detail: in full.

**Checks.**

- *A solution is needed.* Take M = 2, one vertex in block 0, block 1 absent, and χ(1, h, z) false for every h. No solution exists, but a labelling whose header at the vertex satisfies χ(0, ·, ·) passes, because the test never reads the absent block.
- *Absent blocks are checked.* A solution must satisfy χ at absent blocks with zero totals. Without that clause the headers of absent blocks would be free, and no system with an absent block and two headers would have exactly one solution.

### Examples

Two joined singleton blocks, masked and unmasked; a system without a solution that a labelling passes.

### Dependencies

6.1 uses 4.2 and PlanarPricesInPositiveCharacteristic §2.2. 6.2 uses 4.2 and 6.1.

## Layer 7: Certified separators

One merging round becomes a system in block totals: 3074 statistics per block, whose unique solution is the rule of 5.3. Compiled by Layer 6, it gives a certified round; 4096b certified rounds give the certified separator and close the class (CS).

### 7.1 The round system

Fix M and Q. A *header* is (κ, vol, deg, θ) ∈ [M] × [M + 1] × [4M + 1] × [M]^[1024]: a next key, a volume, a degree and 1024 targets; its load is Q·deg + vol. The *statistics* are the volume, the degree, and for each trial k three more, less_k, mass_k and eligible_k: 3074 in all. Let v lie in block i with header h, and let its peer at some port lie in block j with header h′. The pair *counts* for:

- the degree, always;
- less_k, if j < θ_k(h);
- mass_k, if j = θ_k(h);
- eligible_k, if j = θ_k(h), j precedes i for the loads of the headers (load(h′) > load(h), or equal loads and j < i), and κ(h′) = j.

The weight of v is 1 for the volume. For each other statistic it is the number of ports of v whose peer has another block name and counts; this is at most 4. The check of (i, h, z) is:

- vol(h) = z(volume) and deg(h) = z(degree);
- Hit_1024(i, k, deg(h), θ_k(h), z(less_k), z(mass_k)) for every k;
- κ(h) is picked (5.2) from θ(h), with fallback i, for the predicate load(h) < 1024·Q·z(eligible_k).

Prove:

- (a) For p : V → [M], H : [M] → headers is a solution of this system (6.2, with B = 4) if and only if, for every i, vol(H(i)) = vol(i), deg(H(i)) = degree(i), θ(H(i)) is the list of targets of i (5.3), and i ↦ κ(H(i)) follows the rule (5.3).
- (b) If there are injective names n : V → [M] (so that #V ≤ M), the system has exactly one solution.

Remark. A header holds 1027 numbers; the 3074 statistics are block totals, each certified by its own family of rows.

Locator: OAI26lib, D/SeparatorRound.lean (Header, volOf, degOf, targetsOf, loadOf, DartStat, Stat, counts, weight, Check, system, total, totalVol, census, totalDeg, totalLess, totalMass, totalElig, solution_iff, solved) and D/SeparatorProgress.lean (hist).

*Needs:* 4.2, 5.1, 5.2, 5.3, 6.2.

Route: (a) Double count. For a statistic s other than the volume, z_i(s) = Σ_j [the pair counts for s at (i, H(i), j, H(j))]·wt(i, j): a vertex of block i contributes 1 for each port into a block j ≠ i, and a stub's peer is the vertex itself, in its own block. So z(degree) = degree(i), z(less_k) = below(θ_k) for wt(i, ·), and z(mass_k) = wt(i, θ_k). Also z(eligible_k) = wt(i, θ_k) if θ_k precedes i and κ(H(θ_k)) = θ_k, and 0 otherwise. With volume and degree equal, the Hit clauses say θ_k(H(i)) = q(i, k) (5.1(a)), header loads are block loads, and the pick is the rule. (b) Exactly one map follows the rule (5.3). The values fit the ranges: vol(i) ≤ M, by the injective names, and degree(i) ≤ 4·vol(i) ≤ 4M.

Route detail: in full.

**Checks.**

- *An absent block.* An absent block i has the header (i, 0, 0, (i, …, i)) in the solution. Its totals vanish, every Hit falls back to i, and the only target, i, does not precede i.
- *The double count (computed).* On 150 random maps with at most five vertices, at most four labels and random headers, the vertex sums of the weights equal Σ_j [counts]·wt(i, j) for the degree, less_k, mass_k and eligible_k at sampled trials (5,728 evaluations).

### 7.2 The certified round

A *round label* is (header, (a_s)_s), with a_s letters of the sum scheme of 2.2 for (M, 4). The *round test* is the test of 6.2 for the system of 7.1, and the *merge key* of a round label is the κ of its header. Prove:

- (a) If n is injective and p is led by n, exactly one labelling passes the round test at every vertex. There is a merging step f for (G, p, Q), the map that follows the rule, with merge key f(p(v)) at every v of every passing labelling.
- (b) There are at most (M + 2)^93248 round labels, where 93248 = 1028 + 30·3074.

Locator: OAI26lib, D/SeparatorRound.lean (sums, Label, merge, Test, Valid, valid, step, stat_card, expn, card).

*Needs:* 2.2, 5.3, 6.2, 7.1.

Route: (a) 6.2 with the scheme of 2.2 and 7.1(b); the merging step is 5.3. (b) There are M(M + 1)(4M + 1)M^1024 ≤ (M + 2)^1028 headers, as 4M + 1 ≤ (M + 2)². The scheme of 2.2 for (M, 4) has at most (M + 6)^10 ≤ (M + 2)^30 letters, as M + 6 ≤ (M + 2)³, and a label carries one letter for each of the 3074 statistics.

Route detail: in full.

**Checks.**

- *Statistics.* 1 + 1 + 3·1024 = 3074, and 1028 + 30·3074 = 93248 (computed).

### 7.3 The certified separator

A *label* for M and t is (κ_0, …, κ_t; c_0, …, c_(t−1)), with κ_i ∈ [M] and c_i round labels (7.2). At an environment of pairs (name, label), the *test* for Q asks:

- κ_0 is the name;
- for every i < t, the round test of 7.2 holds at the environment of triples (name, κ_i, c_i), and κ_(i+1) is the merge key of c_i.

The *key* of a label is κ_t. Prove: let a, b, Q, K ∈ ℕ with 2a ≤ Q, 4Q ≤ 2^b and 1025^(4096b)·(4Q + 1) ≤ K, and t = 4096b. On every port map on a finite set V with injective names n : V → [M]:

- (a) exactly one labelling passes the test at every vertex;
- (b) for every passing labelling, the keys form a cut of shrink a and block size K for n (NoPatchRuleByDiagonalization §2.3).

So these labels, test and key form a separator scheme for (M, a, K), with at most (M + 2)^(t + 1 + 93248·t) labels.

Locator: OAI26lib, D/SeparatorConstruction.lean (Separator.Label, Separator.Test, key, Valid, certificate, scheme, card) and D/SeparatorSpec.lean (SepScheme, Cut). Lean: `exists_separatorScheme`, the existence of a `SeparatorScheme` for (M, a, K) with at most (M + 2)^(t + 1 + 93248·t) letters, which the scheme of this section gives.

*Needs:* 4.2, 4.4, 7.2; NoPatchRuleByDiagonalization §2.3; PlanarPricesInPositiveCharacteristic §2.2.

Route: p_0 = n is led by n (4.2(c)). If p_i is led by n, 7.2(a) gives exactly one passing round labelling c_i and a merging step f_i. Then p_(i+1) = f_i ∘ p_i is the map of merge keys, led by n by 4.2(a). The labelling (p_i, c_i)_i passes. In any passing labelling κ_0 = n; inductively κ_i = p_i, so c_i is the unique passing round labelling and κ_(i+1) = p_(i+1). Then 4.4 makes p_t a cut. Count: M^(t+1) key lists and (M + 2)^(93248·t) lists of round labels.

Route detail: in full.

**Checks.**

- *Small maps (computed).* On 200 random maps with at most six vertices and injective names, with a = 1, Q = 2 and b = 3, the rounds chosen by the rule of 5.3 reach a fixed point; the keys then form connected blocks with leaders, and a·cross ≤ #V. Such maps are 0-sparse: the joined ordered pairs of blocks of s lie among its m ≤ 6 nonempty blocks, so there are at most m(m − 1) ≤ 200·m ≤ 200·#s of them. The same holds on 100 maps at a = Q = b = 0, where the blocks are singletons.
- *A larger shrink.* At shrink 12a, Q = 24a and b = 96a satisfy the hypotheses (4·24a = 96a ≤ 2^(96a)), with t = 393216a and K = 1025^(393216a)·(96a + 1).

### 7.4 The class (CS)

Prove: taking Q = 2a, b = 8a, t = 32768a and K = 1025^(32768a)·(8a + 1) > 0 in 7.3 gives (CS), with e = 3,055,583,232·a + 1. This is the class (CS) of NoPatchRuleByDiagonalization §4.1, which is PlanarPricesInPositiveCharacteristic §2.2(e), with the constant K recorded there; this section writes its complete route.

Locator: OAI26lib, D/SeparatorConstruction.lean (HasSeparator.assemblyStep) and D/SeparatorSpec.lean (HasSeparator). Lean: `exists_separatorScheme_shrink`, for every a and M a `SeparatorScheme` for (M, a, 1025^(32768a)·(8a + 1)) with at most (M + 2)^(3,055,583,232·a + 1) letters.

*Needs:* 7.3; NoPatchRuleByDiagonalization §4.1; PlanarPricesInPositiveCharacteristic §2.2; Lean core `Nat.lt_two_pow_self`.

Route: 4Q = 8a ≤ 2^(8a) (`Nat.lt_two_pow_self`), 4096·8a = 32768a, and 4Q + 1 = 8a + 1. The exponent is t + 1 + 93248·t = 93249·32768a + 1.

Route detail: in full.

**Checks.**

- *a = 0.* Q = b = t = 0, K = 1 and e = 1: the label is the name, and the blocks are singletons.
- *a = 1.* t = 32768 and K = 9·1025^32768, about 2^327729 (computed). The constant is exponential in the shrink parameter, although the header of D/SeparatorSpec.lean calls it polynomial; NoPatchRuleByDiagonalization §4.1 records the same.
- *The exponent.* 93249·32768 = 3,055,583,232 (computed).

### Examples

The absent block's header; the counts 3074 and 93248; the separator at a = 0 and a = 1 and at shrink 12a.

### Dependencies

7.1 uses 4.2, 5.1–5.3 and 6.2. 7.2 uses 2.2, 5.3, 6.2 and 7.1. 7.3 uses 4.2, 4.4, 7.2, NoPatchRuleByDiagonalization §2.3 and PlanarPricesInPositiveCharacteristic §2.2. 7.4 uses 7.3, NoPatchRuleByDiagonalization §4.1 and PlanarPricesInPositiveCharacteristic §2.2.

## Downstream consumers

- *NoPatchRuleByDiagonalization*, a supplier whose named statements receive their routes here. The classes (PC) and (CS) of NoPatchRuleByDiagonalization §4.1 enter its input (I2_φ) (NoPatchRuleByDiagonalization §4.3), and (NS) enters through the route of (PC) (3.4(b)); through (I2_φ) they reach the failure of the patch rule in every reading (NoPatchRuleByDiagonalization §5.2). 2.4, 3.4 and 7.4 write their routes.
- *PlanarPricesInPositiveCharacteristic §2.2(c), (d) and (e)*, statements of a supplier whose routes are written here, state the three classes with an outline of the library's steps; 2.4, 3.4 and 7.4 are their complete routes.
- *NoPatchRuleByDiagonalizationPartVIII* takes the classes (PC) and (CS) as hypotheses of its compression round and of its compression input, and names 2.4, 3.4 and 7.4 in a comparison only; one of its Checks reads the constant of 7.4 at shrink 12a, K = 1025^(393216a)·(96a + 1), the constant of 7.3 with Q = 24a and b = 96a.
- *The later parts NoPatchRuleByDiagonalizationPartIX and NoPatchRuleByDiagonalizationPartX*, planned as roadmaps of their own. NoPatchRuleByDiagonalizationPartIX writes the costs of these tests in the bit language and the separator at the mesoscopic scale; it uses the parent test (1.2), the sum scheme (2.2), quantiles (5.1), block systems (Layer 6), the round (7.1, 7.2) and the separator at constants growing with the scale (7.3). NoPatchRuleByDiagonalizationPartX takes the three classes as closed (2.4, 3.4, 7.4).

## Scope and ownership

This roadmap owns, on port maps with four ports:

- triangular recursions, parent labels by depth with least-port ties, receiving ports, subtree totals and preorder numberings (Layer 1);
- rows, the row, sum and name checks, the sum scheme for (M, B) and the name scheme for M with their alphabets, and the complete route of (NS) (Layer 2);
- marks and keys of darts from terminals and names, the panel criterion in counts of runs, data of radius one with Generate and Verify, the panel certificate with Fill and Accept, and the complete route of (PC) (Layer 3);
- the multigraph of a port map with its dictionary of counts, connectivity and sparseness (4.1), which belongs in NoPatchRuleByDiagonalizationPartII, Layer 4; merging steps with any constant, leaders, the load bound, progress and iteration from injective names (4.2–4.4);
- quantiles and picks for any number C of trials, and the C-rule with its unique solution (Layer 5);
- masked environments, block sums for any sum scheme, and systems in block totals compiled to tests of radius one (Layer 6);
- the round system with its 3074 statistics, the certified round, the certified separator at every admissible (a, Q, b, K), and the complete route of (CS) (Layer 7).

Stated by other roadmaps and not restated here:

- PlanarPricesInPositiveCharacteristic §2.2: port maps, environments and tests, induced maps, partitions into connected blocks, sparseness up to k, the crossing number, and the statements (c), (d) and (e), whose routes are written here; the clauses of the four kinds of scheme are its clauses.
- NoPatchRuleByDiagonalization: panels with b terminals (§2.1), the edge bound 100·(#s + k) for the simple graph on the nonempty blocks of a set s of blocks of a k-sparse map (§2.2(b)), cuts for names and keys in any set and every block size (§2.3), and the classes (NS), (PC) and (CS) as named statements (§4.1).
- NoPatchRuleByDiagonalizationPartII: the face permutation, run structures with their labels, unique local checks and orderedness (§2.4), and the disc criterion by labels (§2.5).
- EdgeSeparatorsOfMinorSparseGraphs: minor-sparsity and its labelled form (§1.1), merging rounds, their connectivity and loads (§§8.1–8.2), progress (§8.3) and iteration (§9.1). Layer 4 reads them on port maps; the leaders and the start from injective names are this roadmap's.

The general theory of local certification of graph properties, with parent labels, subtree totals, interval numbers, schemes of names and sums and systems in block totals for any number of ports and sums in any commutative monoid, belongs to the planned roadmap LocalCertificationOfGraphProperties. Layers 1–2 and Layer 6 here are the four-port forms, with weights in ℕ and the alphabets bounded as NoPatchRuleByDiagonalization §4.1 asks, which the classes of the diagonal argument use.

Not in this part: the costs of these tests in the bit language and the separator at the mesoscopic scale, planned for NoPatchRuleByDiagonalizationPartIX, a roadmap of its own; the uses of (PC) and (CS) in a compression round, which NoPatchRuleByDiagonalizationPartVIII makes. Nothing here depends on the reading of NoPatchRuleByDiagonalization §1.1.

## Exact supplier contracts

### From Mathlib

- `Graph`, `Graph.induce` (`Mathlib/Combinatorics/Graph/Basic.lean`, `Mathlib/Combinatorics/Graph/Delete.lean`), `Graph.edgeCut` (`Mathlib/Combinatorics/Graph/Connected/EdgeCut.lean`) and `Sym2`: the multigraph of a port map, its induced subgraphs and degrees of vertex sets (4.1).
- `Finite.wellFounded_of_trans_of_irrefl` (`Mathlib/Data/Fintype/Card.lean`): a strict order on a finite type is well-founded (5.3).
- `Finset.min'` (`Mathlib/Data/Finset/Max.lean`): the least admissible trial (5.2). Finite sums `Finset.sum` throughout.
- `Function.Involutive`, `Relation.ReflTransGen` and `Finset.filter`: the port maps, connectedness, partitions into connected blocks and counts of darts restated in `Suggested.lean` (Conventions).
- From Lean core, which Mathlib imports: `WellFounded.fix`, `WellFounded.fix_eq` and `WellFounded.induction` (`Init/WF.lean`), existence and uniqueness in triangular recursions (1.1); `Nat.div_lt_iff_lt_mul` and `Nat.lt_two_pow_self`, the heavy quantile (5.1) and 8a ≤ 2^(8a) (7.4).

### From Tau Ceti

- `Graph.nonloopIncidenceCount` (`TauCeti/Combinatorics/Graph/Incidence/Basic.lean`): degrees with loops not counted and parallel edges counted (4.1).
- `Graph.Connected` and `Graph.connected_iff_toSimpleGraph_connected` (`TauCeti/Combinatorics/Graph/Connectivity/Component.lean`): connected vertex sets, read in the simplification (4.1).
- Nothing else: Tau Ceti has no port maps, labelling schemes or merging rounds at the pin.

### From TauCetiRoadmap.PlanarPricesInPositiveCharacteristic

- §2.2: the vocabulary of port maps, tests, partitions into connected blocks, sparseness up to k and the crossing number (Conventions, Layers 1, 4 and 6), the clauses of name and sum schemes, panel certificates and separators (2.2, 2.3, 3.4, 6.1, 7.3), and the statements (c), (d) and (e), taken as worded there, whose routes are 2.4, 3.4 and 7.4.

### From TauCetiRoadmap.NoPatchRuleByDiagonalization

- §2.1: panels with b terminals (3.2). §2.2(b): for a partition of a k-sparse map into connected blocks and a finite set s of blocks, the simple graph on the nonempty blocks of s has at most 100·(#s + k) edges (4.1). §2.3: cuts of shrink a and block size K for names that need not be injective (4.4, 7.3). §4.1: the classes (NS), (PC) and (CS) as named statements (2.4, 3.4, 7.4).

### From TauCetiRoadmap.NoPatchRuleByDiagonalizationPartII

- Conventions: the face permutation φ = rot ∘ flip. §2.4: run structures, roots, labels, the run check, unique local checks (b), each mark once (c), and orderedness (3.1–3.3). §2.5: the disc criterion by labels for boundary nets (3.2).

### From TauCetiRoadmap.EdgeSeparatorsOfMinorSparseGraphs

- Conventions and §1.1: multigraphs, edge counts, connected labelled partitions, (c, k)-sparseness and minor-sparseness with its labelled form (4.1).
- §8.1: labelled partitions with empty parts, the number e(P) of non-loop edges between parts (4.1), loads and merging rounds with constants (C, Q), C, Q ≥ 1 (4.2, 5.3). §8.2(b)–(c): connectivity of the merged partition and its loads at most (C + 1)·ℓ(i), with no connectivity hypothesis in (c) (4.2). §8.3: progress for (c, k)-sparse labelled partitions with loads at most M (4.3). §9.1: iteration from the labelling by vertices, with K = (C + 1)^R·(QΔ + 1) and the bound on e(P_R) (4.4).

## References

- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI, commit 25d68c0, 2026. Machine-written, unrefereed, Apache-2.0. Files of the folder D named per section: SeparatorTree, DiskPanel, DiskEuler, SeparatorProgress, SeparatorDecision, SeparatorBlock, SeparatorRound, SeparatorConstruction, SeparatorSpec, DiskSpec, Map and Disk.
