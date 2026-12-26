# Roadmap: no patch rule by diagonalization, part II: discs, routing and sparse minors of port maps

**Summary.** The end goals this roadmap serves are two statements that the planned roadmap DivisorClassesOnSurfacesOverFiniteFields is to make given named inputs (for smooth projective schemes of dimension at most 2 over finite fields, line-bundle classes span the Frobenius-fixed part of ℓ-adic H²(1); for abelian varieties over global function fields, Ш is finite and the rank and leading-coefficient formula holds), and the statements on zeros, rank and Ш of ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness. The failure of the patch rule, which NoPatchRuleByDiagonalization proves given named classes and inputs, reaches the first two modulo a prime through PlanarPricesInPositiveCharacteristic and the others in the dyadic reading through ArithmeticTensorProductFormula; this second part writes complete routes for two of those classes, open lifts and sparse minors, which PlanarPricesInPositiveCharacteristic states, through stronger statements of its own, and the theory of discs on port maps on which they rest.

A *port map* has four darts (v, 0), …, (v, 3) at each vertex of a finite set, read in this cyclic order, and an involution of the darts, whose fixed points are stubs. A *flow* with boundary a list l of darts sums to 0 at each vertex and is odd on each pair outside l; the map is a *disk* along l when every flow in ℚ² has total vertex area equal to the signed area of its values along l. No surface is defined: this Stokes-type identity is planarity, and bounded genus is replaced by *limited* maps, where a few linear tests control the area form of closed flows. The headline theorems:

- *The disc criterion.* A connected port map on a finite set with distinct stubs t_0, …, t_(b−1), b ≥ 1, is a disk along them if and only if #V − E + F₀ = 1 and the t_i lie in this cyclic order on one cycle of the face permutation, E being the number of edges and F₀ that of face cycles meeting no t_i; the same holds for connected maps with stubs of any rotation.
- *Routing.* A connected port map on a finite set has, for every set S of its stubs, an enumeration without repetition along which a ℚ-linear map extends boundary values with sum 0 to flows, two such flows having as total area the signed area of their paired boundary values; so it lifts openly along that enumeration.
- *Sparse minors.* A port map on a finite set limited by k has, for every partition into connected blocks and every finite set S of blocks, at most 109·#S + 54k ≤ 200(#S + k) ordered pairs of distinct blocks of S joined by an edge; every finite port map is limited by twice its total genus.
- *Cables and grids.* Panels joined over the hypercube {0, 1}^L by cables of n wires, read in opposite orders at the two ends, form a map limited by one test per cable, 2^L·L/2 in all; rectangular grids are panels.

NoPatchRuleByDiagonalization supplies flows, disks, open lifts and panels and names the classes; PlanarPricesInPositiveCharacteristic and ArithmeticTensorPricesPartII state port maps, the area identity and the two classes; PlanarMaps receives maps with stubs and discs with a boundary; EdgeSeparatorsOfMinorSparseGraphs reads k-sparsity as minor-sparsity.

Below, Layer 1 holds areas, flows and joins; Layer 2 the disc criterion with its labels and its form for maps with stubs; Layer 3 routing, (OL) and substitution in panels; Layer 4 contraction, the slot bound, (SR) and the genus bound; Layer 5 cables and grids.

## Conventions

- **Port maps.** A port map G on a set V is an involution flip of the darts V × ℤ/4, as in NoPatchRuleByDiagonalization Layer 2 and ArithmeticTensorPricesPartII §8.1; (v, p) is the dart at the port p of v, v(d) is the vertex of a dart d, and d is a stub when flip(d) = d. E(G) is the number of two-element orbits of flip, the edges. G is connected when any two vertices are joined by a chain of vertices each holding a dart whose partner lies at the next; the empty map is connected. Vertex sets are finite unless a statement says otherwise. Induced maps, partitions into connected blocks and arcs are those of PlanarPricesInPositiveCharacteristic §2.2: for p : V → I with every fibre inducing a connected map, an arc on a set S ⊆ I is an ordered pair (i, j) of distinct elements of S with a dart at a vertex of block i whose partner lies in block j.
- **Rotation and faces.** rot(v, p) = (v, p + 1), and the face permutation is φ = rot ∘ flip, φ(d) = rot(flip(d)). Read on the map with stubs (V × ℤ/4, rot, flip), it is the face permutation σα of PlanarMaps. Witness: at one vertex with the ports 0 and 1 paired and the ports 2 and 3 stubs, φ sends (v, 0) to (v, 2), (v, 2) to (v, 3), (v, 3) to (v, 0) and fixes (v, 1); the other composite flip ∘ rot would fix (v, 0).
- **Areas.** For x, y ∈ ℚ², wedge(x, y) = x₁y₂ − x₂y₁; for a list p = (p_1, …, p_m), area(p) = Σ_(i<j) wedge(p_i, p_j), twice the signed area of the closed polygon with these edge vectors when they sum to 0. Witness: the positively oriented unit square (1, 0), (0, 1), (−1, 0), (0, −1) has area 2. This is the area of NoPatchRuleByDiagonalization §2.1; PlanarPricesInPositiveCharacteristic §2.2 uses half of it, and every area identity below is homogeneous, so the factor changes nothing.
- **Lists.** Lists are finite sequences; |l| is the length of l and #X the number of elements of X; u(l) is the list of values of u along l; a list is duplicate-free when no member occurs twice. Indices of a boundary list t = (t_0, …, t_(b−1)) are read modulo b, so t_b = t_0.
- **Flows and the four notions.** Flows with boundary l, with values in an abelian group, are defined in 1.2; with values in ℚ or ℚ² they are the flows exposed on l of NoPatchRuleByDiagonalization §2.1. For a flow u with values in ℚ² its total area is Σ_v area(u(v, 0), u(v, 1), u(v, 2), u(v, 3)). The shorthand of this roadmap: Disk(G, l), G is a disk along l, and OpenLift(G, l), G lifts openly along l, as in NoPatchRuleByDiagonalization §2.1 (along every list of darts); Limited(G, k), G is limited by k, as in PlanarPricesInPositiveCharacteristic §2.2: some ℚ-linear map τ from the functions on darts to ℚ^k is such that every closed flow u with values in ℚ² (boundary the empty list) whose first coordinate lies in the kernel of τ has total area 0; Sparse(G, k), G is k-sparse ("sparse up to k" there): for every partition p : V → I into connected blocks with I finite and every S ⊆ I, there are at most 200(#S + k) arcs on S. Panels with b terminals, for every b ∈ ℕ, are those of NoPatchRuleByDiagonalization §2.1: G connected, each i < b the terminal of exactly one vertex r_i, the dart (r_i, 0) a stub, and Disk(G, ((r_0, 0), …, (r_(b−1), 0))).
- **Maps with stubs.** A map with stubs (D, σ, α) is a finite set D of darts with a permutation σ, whose cycles are the vertices, and an involution α, whose fixed points are the stubs; its face permutation is φ = σα. They are defined in PlanarMaps §1.8, at the end of PlanarMaps Layer 1, with their Euler characteristic, stub deletion and discs with a boundary. A port map is the map with stubs (V × ℤ/4, rot, flip).
- **Reading the library.** OAI26lib is the formal library of the repository openai/math at commit 25d68c0; D is its folder lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal. It is machine-written and unrefereed, read as text and cited by file and declaration. Its area, flows (in any additive commutative group), disks, open lifts, limited maps and panels are those above.
- **Routes.** Each section with a route has a line "Route detail"; "in full" means that every step is written here from Mathlib, Tau Ceti, the cited sections and earlier sections. A Locator line names the declarations of OAI26lib that prove the section's statements, and says so where the library proves them in a narrower form (a torsion-free group, a scale, the bound 200); a statement marked "written here" has no counterpart in OAI26lib.
- **Formal statements.** `Suggested.lean` states, against the pinned Mathlib and Tau Ceti and in the namespace of this roadmap, the headline theorems 2.3(c), 2.6(b), 3.2(a), 4.3, 4.4(b) with the integrality of (c), 5.1(c) with one test for each cable, and 5.2, with the definitions they need. A roadmap file imports no other, so port maps, flows, areas, total areas, disks, limited maps, partitions into connected blocks, arcs and panels are restated there as NoPatchRuleByDiagonalization §2.1 and PlanarPricesInPositiveCharacteristic §2.2 define them, and maps with stubs as PlanarMaps §1.8 defines them; no datum is left as `sorry`. Each section below names its declarations in a sentence "Lean: …".

## Layer 1: Signed areas, flows and joins

This layer holds the calculus of signed areas of lists of plane vectors, flows with boundary a list with values in an abelian group, and the two ways of building port maps from others: renaming the vertices and joining maps along stubs.

### 1.1 Signed areas of lists

Prove, for lists a, b of vectors in ℚ² and p ∈ ℚ²:

- (a) *Concatenation.* area(a ++ b) = area(a) + area(b) + wedge(Σa, Σb).
- (b) *Closed lists.* If Σa + Σb = 0, then area(a ++ b) = area(a) + area(b) = area(b ++ a): a list with sum 0 may be rotated without changing its area. If p + Σa = 0, then area(p :: a) = area(a).
- (c) *Reversal, negation, zeros.* Reversing a list negates its area; negating every vector keeps it; inserting or deleting zero vectors anywhere keeps it; the empty list, a single vector and a list of zero vectors have area 0.

Locator: OAI26lib, D/DiskBasic.lean (area_append, area_append_closed, area_cycle, area_cons_closed, area_reverse, area_map_neg, area_append_zero, area_concat_zero, area_replicate_zero, area_singleton). Lean: the definitions `wedge` and `area`.

*Needs:* Mathlib `List.sum`; YoungIntegrationAndRoughPaths §3.1 and YoungIntegrationAndRoughPaths Layer 3 (for the comparison only).

Route: area(p :: a) = area(a) + wedge(p, Σa) is the definition read from the front; (a) follows by induction on a, wedge being bilinear. (b) wedge(Σa, Σb) = wedge(Σa, −Σa) = 0, wedge being alternating; the second form is (a) with a = (p). (c) Reversal by induction with (a) and wedge(y, x) = −wedge(x, y); negation since wedge(−x, −y) = wedge(x, y); a zero vector contributes wedge 0 to every pair.

Route detail: in full.

Comparison. For a list l, area(l) is the difference of the coordinates at the words [0, 1] and [1, 0] of the signature of the piecewise linear path with increments l, the coordinates 0 and 1 being x₁ and x₂: twice the Lévy area of that path (YoungIntegrationAndRoughPaths Layer 3, Examples). The formula (a) is Chen's identity (YoungIntegrationAndRoughPaths §3.1, for continuous paths of finite p-variation with p < 2) at the word [0, 1] minus Chen's identity at the word [1, 0], the path being split where a ends. Here the vectors are rational and (a) is proved by the induction above; nothing is taken from that roadmap.

**Checks.**

- *Rotation needs a closed list.* area((1, 0), (0, 1)) = 1 and area((0, 1), (1, 0)) = −1; the sum (1, 1) is not 0. For the closed square of the Conventions, rotating to (0, 1), (−1, 0), (0, −1), (1, 0) keeps the area 2.
- *The cross term.* With a = ((1, 0)) and b = ((0, 1)), area(a ++ b) = 1 = 0 + 0 + wedge((1, 0), (0, 1)); dropping the cross term would give 0.
- *Reversal.* The unit square traversed backwards has area −2, and the square of side 2 has area 8: area is quadratic, not linear, in the list.

### 1.2 Flows with boundary a list

Let G be a port map on a set V, l a list of darts (a dart may occur more than once and need not be a stub) and A an abelian group. A *flow with boundary l* with values in A is a function u from the darts to A with Σ_p u(v, p) = 0 at every vertex v and u(flip d) = −u(d) for every dart d not in l. A *closed flow* is a flow with boundary the empty list. The flows with boundary l form a subgroup of A^(darts); a flow with boundary l is a flow with boundary l′ whenever every member of l is a member of l′; a function to A × A′ is a flow with boundary l exactly when both coordinates are. For A = ℚ or ℚ² and V finite these are the flows exposed on l of NoPatchRuleByDiagonalization §2.1.

Prove:

- (a) *Stubs off the boundary.* If A has no element of order 2, every flow with boundary l vanishes at every stub that is not a member of l; here l is any list of darts and V any set.
- (b) *Boundary sums.* If A has no element of order 2, V is finite and l is a duplicate-free list of stubs, then Σ_(d∈l) u(d) = 0 for every flow u with boundary l.
- (c) *Torsion-free groups.* In particular (a) and (b) hold for every torsion-free abelian group A (Mathlib `IsAddTorsionFree`). For A = ℚ and ℚ², (b) is NoPatchRuleByDiagonalization §2.1(a).
- (d) *From disks to closed disks and limited maps.* If the members of l are stubs and Disk(G, l), then Disk(G, ()) and Limited(G, k) for every k, with τ = 0. In particular every panel, with any number of terminals, is limited by 0; for panels with at least one terminal this is the statement of PlanarPricesInPositiveCharacteristic §2.2(b) that a panel is limited by 0.

Locator: OAI26lib, D/Disk.lean (Flow, Disk, OpenLift, Limited, Panel) and D/DiskBasic.lean (Flow.mono, Flow.zero, sum_boundary_eq, Flow.boundary_sum, Disk.closed, Disk.limited, Panel.limited); the library asks A torsion-free. Lean: `PortMap` with `PortMap.Connected`, flows with values in any additive group as `PortMap.IsFlow`, `totalArea`, and `PortMap.IsDisk`, `PortMap.Limited` and `PortMap.IsPanel`.

*Needs:* 1.1; NoPatchRuleByDiagonalization §2.1; ArithmeticTensorPricesPartII §8.1; PlanarPricesInPositiveCharacteristic §2.2; Mathlib `IsAddTorsionFree`.

Route: (a) At a stub d outside l, u(d) = u(flip d) = −u(d), so 2u(d) = 0 and u(d) = 0. (b) Sum u over all darts: each vertex contributes 0. The darts outside l that are not stubs pair off as d, flip d with opposite values, flip preserving the complement of l because the members of l are stubs; the stubs outside l contribute 0 by (a); what is left is the sum over l, each member counted once. (c) A torsion-free group has no element of order 2. (d) A closed flow u with values in ℚ² is a flow with boundary l, and vanishes on l by (a), every member of l being a stub; so Disk(G, l) gives total area area(0, …, 0) = 0 (1.1(c)), which is Disk(G, ()); with τ = 0 every closed flow is tested, and its total area is 0. A panel is a disk along a list of stubs.

Route detail: in full.

**Checks.**

- *2-torsion breaks both.* One vertex with four stubs, values 1, 1, 0, 0 in ℤ/2 at its ports and l = ((v, 0)): the vertex sum is 0 and u(d) = −u(d) holds at every dart, so u is a flow with boundary l; it does not vanish at the stub (v, 1), and its sum over l is 1.
- *A group with no element of order 2 that is not torsion-free.* In ℤ/3, 2u(d) = 0 forces u(d) = 0, as 2 is invertible modulo 3; (a) and (b) hold there, though ℤ/3 is all torsion.
- *Stubs are needed in (d).* The one-vertex torus, with the ports 0, 2 paired and 1, 3 paired, is a disk along its four darts in port order, since then the only condition is the vertex sum and both sides are the area of the same four vectors. It is not a disk along the empty list: the closed flow (1, 0), (0, 1), (−1, 0), (0, −1) has total area 2 (computed). This is why (d) asks the members of l to be stubs.
- *Duplicates and non-stubs in (b).* NoPatchRuleByDiagonalization §2.1 (Checks) shows that the sum over l need not vanish when l repeats a stub or contains a dart that is not a stub.

### 1.3 Renaming and joining port maps

*Renaming.* For a bijection e : V → W, the renamed map on W has the involution d ↦ e(flip(e⁻¹ d)), e acting on the vertex of a dart and fixing its port. Prove: a function u on its darts is a flow with boundary the image of l exactly when u ∘ e is a flow of G with boundary l, with the same total area; connectedness, Disk, OpenLift and panels (with terminals transported by e) carry over.

*Joins.* Let (G_i)_(i∈I) be port maps on sets V_i, s_i : B_i → (darts of G_i) injective maps whose values are stubs, and ψ an involution of the disjoint union ⊔_i B_i, fixed points allowed. The *join* is the port map on ⊔_i V_i whose involution sends s_i(β) to s_j(β′) when ψ(i, β) = (j, β′) and agrees with the involution of G_i on the other darts of G_i; a fixed point of ψ leaves its stub a stub. Write i → j when ψ(i, β) has index j for some β.

Prove:

- (a) *Components.* If every G_i is connected, two vertices of the join, at indices i and j, are joined by a chain in the join exactly when i and j are joined by a chain of steps i → j.
- (b) *Connectedness.* If moreover every V_i is nonempty, the join is connected exactly when any two indices are joined by such a chain.
- (c) *Areas.* If I and every V_i are finite, the total area of a function u on the darts of the join is the sum over i of the total areas of its restrictions to the darts of the G_i.

Locator: OAI26lib, D/Map.lean (Map.rename, Map.Preconn.rename) and D/DiskBasic.lean (flow_rename_iff, totalArea_comp, Disk.rename, OpenLift.rename, Panel.rename, join, join_flip_stub, join_flip_other, WiringReach, join_reach_iff, join_preconn_iff, totalArea_sigma).

*Needs:* 1.2; NoPatchRuleByDiagonalization §2.1.

Route: renaming transports every condition dart by dart. (a) Along a dart the index changes only across a wire s_i(β) ↔ s_j(β′), which is a step i → j, and steps are symmetric because ψ is an involution; conversely a wire joins its two vertices, and inside an index every G_i is connected. (b) Pick a vertex at every index. (c) The total area is a finite sum over the disjoint union of the vertex sets.

Route detail: in full.

**Checks.**

- *Nonempty pieces.* With I = {1, 2}, G_1 one vertex with four stubs, G_2 on the empty set and no wires, the join is G_1, which is connected, but 1 and 2 are joined by no chain.
- *Connected pieces.* With G_1 on two vertices with only stubs and no wires, the index set is a single index, trivially joined to itself, while the join is not connected.
- *A fixed point of ψ.* For one piece, a vertex with four stubs, with B = {β}, s(β) = (v, 0) and ψ the identity, the join is the same map: the wired stub stays a stub.

### Examples

The unit square and its rotations and reversal; the flow 1, 1, 0, 0 in ℤ/2 and the group ℤ/3; the one-vertex torus as a disk along its four darts and not along the empty list; joins with an empty piece and with a disconnected piece.

### Dependencies

1.1 uses Mathlib and, for its comparison, YoungIntegrationAndRoughPaths §3.1 and YoungIntegrationAndRoughPaths Layer 3. 1.2 uses 1.1, NoPatchRuleByDiagonalization §2.1, ArithmeticTensorPricesPartII §8.1, PlanarPricesInPositiveCharacteristic §2.2 and Mathlib. 1.3 uses 1.2 and NoPatchRuleByDiagonalization §2.1.

## Layer 2: The disc criterion

A *boundary net* is a connected port map G on a finite set V with pairwise distinct stubs t_0, …, t_(b−1), b ≥ 1; t is the list (t_0, …, t_(b−1)). This layer proves that the area identity along t is a dimension count together with the cyclic order of t along the faces, which in counts is Euler's formula for the faces cut at the boundary; it certifies the criterion by labels whose local checks have exactly one solution, and extends it to maps with stubs of any rotation.

### 2.1 Face functions and the boundary map

For a boundary net, define the following spaces of rational functions on the darts and maps between them:

- A, the functions x with x(flip d) = −x(d) for every dart d not in t;
- B : A → ℚ^V, (Bx)(v) = Σ_p x(v, p); its kernel is the space of flows with boundary t with values in ℚ;
- C, the functions c with c(φ d) = c(d) for every dart d not in t: the functions constant along the cycles of φ cut after each t_i;
- the derivative ∂c(d) = c(rot d) − c(d), and 𝒟 : C → ker B × ℚ, c ↦ (∂c, c(t_0)).

A function c *follows the boundary* when c(φ t_i) = c(t_(i+1)) for every i.

Prove (a): ∂ maps C into ker B, 𝒟 is injective, and B is onto.

Locator: OAI26lib, D/DiskEuler.lean (rot, face, Net, A, B, C, deriv, flow_deriv, D, D_injective, B_surjective).

*Needs:* 1.2; NoPatchRuleByDiagonalization §2.1.

Route: the port sums of ∂c telescope to 0. For c ∈ C and d not in t, c(rot d) = c(φ(flip d)) = c(flip d), flip d not being in t, so ∂c(d) = c(flip d) − c(d) is odd under flip off t. If 𝒟c = 0, c is constant on the darts of each vertex, equal across every edge by the same identity, hence constant by connectedness, and 0 at t_0. The indicator of t_0 lies in A with image the indicator of v(t_0); for a dart d the function 1_d − 1_(flip d) lies in A with image 1_(v(d)) − 1_(v(flip d)); by connectedness these images span ℚ^V.

Route detail: in full.

**Checks.**

- *One vertex.* For one vertex with four stubs and t = ((v, 0)): A is spanned by the indicator of (v, 0); C is the constants, since φ = rot is one cycle cut only after (v, 0); ker B = 0; and 𝒟 sends the constant r to (0, r), an isomorphism.
- *Connectedness is needed.* For two vertices with only stubs and t = ((v, 0)), the indicator of the darts of the other vertex lies in C with 𝒟 = 0, and B misses the indicator of that vertex.

### 2.2 The area identity as integrability

Prove:

- (a) *The key identity.* For m ≥ 1, numbers x_i, y_i (i ∈ ℤ/m) with Σ_i y_i = 0 and c with c_(i+1) − c_i = x_i for every i ∈ ℤ/m: area((x_0, y_0), …, (x_(m−1), y_(m−1))) = Σ_i (2c_i + x_i)·y_i. It is the closed case of the open form: for c_0, …, c_m with c_(i+1) − c_i = x_i (i < m) and any y_0, …, y_(m−1), area((x_i, y_i))_(i<m) + (2c_0 + Σ_i x_i)·Σ_i y_i = Σ_i (2c_i + x_i)·y_i. Every x with Σ_i x_i = 0 has such a c.
- (b) *The criterion.* For a boundary net, Disk(G, t) holds if and only if 𝒟 is onto and every c ∈ C follows the boundary; if and only if dim C + #V = dim A + 1 and every c ∈ C follows the boundary.

Locator: OAI26lib, D/DiskEuler.lean (potential_exists, area_formula, totalFormula, outerFormula, Follows, integrate, integrated_area, disk_iff, criterion).

*Needs:* 1.1, 1.2, 2.1; Mathlib `LinearMap.finrank_range_add_finrank_ker`, `LinearMap.injective_iff_surjective_of_finrank_eq_finrank`, `Module.finrank_prod`, `Module.finrank_pi`; PlanarMaps §1.5 (for the comparison only).

Route: (a) The open form by induction on m from 1.1(a); the closed form is the case Σ y = 0. (b) Suppose Disk(G, t); let x be a flow with boundary t and r ∈ ℚ. The port sums of x vanish, so x = ∂c for some c chosen vertex by vertex by (a); the values x(t_i) sum to 0 (1.2(b)), so z_(i+1) − z_i = x(t_i) has a solution z. For every flow y with boundary t, the key identity at each vertex and along t turns the area identity for the pair (x, y) into the vanishing on ker B of the functional y ↦ Σ_d a(d)·y(d) − Σ_i w_i·y(t_i), with a = 2c + x and w_i = 2z_i + x(t_i). As B is onto, the functional factors through B: there is s : V → ℚ with a(d) − a(flip d) = s(v(d)) − s(v(flip d)) for every dart d and a(t_i) − w_i = s(v(t_i)). Then c′ = c − (s ∘ v)/2 + (r − z_0) lies in C, ∂c′ = x, c′(t_0) = r, and c′ follows the boundary. So 𝒟 is onto, and every element of C follows the boundary (apply this to 𝒟c and use injectivity). Conversely, if every c ∈ C follows the boundary and x = ∂c, then for every flow y with boundary t the function f = (2c + x)·y is odd under flip off t, so Σ_d f(d) = Σ_i f(t_i), and the key identity on both sides gives the area identity for (x, y); a flow with values in ℚ² has first coordinate ∂c for some c ∈ C, 𝒟 being onto. The dimension form: 𝒟 is injective, so it is onto exactly when dim C = dim ker B + 1, and dim ker B = dim A − #V by rank–nullity, B being onto.

Route detail: in full.

Comparison. The spaces of 2.1 are classical ones. ker B is the space of rational flows on the multigraph of G (vertices V, one edge for each two-element orbit of flip) that may leave the graph through the stubs t_i, the other stubs carrying 0 (1.2(a)). C is the space of functions on the faces cut at t: constant on each cycle of φ that contains no t_i, and on each of the pieces into which the other cycles are cut after the t_i. And ∂ is their boundary map: by the route of 2.1, for c ∈ C and a dart d not in t, ∂c(d) = c(flip d) − c(d), the difference of the values of c on the faces of the two darts of the edge of d. As 𝒟 is injective, B is onto and the constant r of C goes to (0, r), the kernel of ∂ on C is the constants, and the dimension count of (b) says exactly that ∂ maps C onto ker B: the boundaries of face functions fill the flows. The route of PlanarMaps §1.5 shows the same for a planar map without stubs and over the field with two elements, that the face boundaries span the cycle space: there the cycle space has dimension E − V + 1, the face boundaries span a space of dimension F − 1, and Euler's formula makes the two equal. What is OAI26lib's own, against these classical spaces, is the area identity as the definition of a disk, the equivalence (b) and the labels of 2.4 and 2.5 with their unique local checks.

**Checks.**

- *The key identity at m = 3.* For x = (1, 1, −2), y = (0, 1, −1) and c = (0, 1, 2), the left side is area((1, 0), (1, 1), (−2, −1)) = 1 − 1 + 1 = 1 and the right side is 1·0 + 3·1 + 2·(−1) = 1. The plausible variant Σ_i c_i·y_i gives 1 − 2 = −1.
- *The count alone does not decide.* One vertex with four stubs and t = ((v, 0), (v, 2), (v, 1)) has dim A = 3, dim C = 3 and #V = 1, so dim C + #V = dim A + 1, yet it is not a disk along t: the indicator of (v, 1) lies in C and does not follow the boundary, since c(φ t_0) = c(v, 1) = 1 while c(t_1) = c(v, 2) = 0; directly, the flow with values (1, 0), (0, 1), (−1, −1), (0, 0) at the ports 0 to 3 has total area 1, while the area of its values along t is −1. The boundary condition is not implied by the count.

### 2.3 The criterion in counts

Written here. For a boundary net, let F be the number of cycles of φ, fixed points included, and F₀ the number of those that contain no t_i. Prove:

- (a) dim A = b + E(G) and dim C = b + F₀;
- (b) every c ∈ C follows the boundary exactly when, for each i, the first t_j among φ(t_i), φ²(t_i), … is t_(i+1);
- (c) hence Disk(G, t) holds if and only if #V − E(G) + F₀ = 1 and, for each i, the first t_j among φ(t_i), φ²(t_i), … is t_(i+1), that is, t_0, …, t_(b−1) lie on one cycle of φ in this cyclic order; and then F₀ = F − 1 and #V − E(G) + F = 2.

Lean: `PortMap.rot`, `PortMap.facePerm`, `PortMap.edgeCount`, `cyclesAvoiding` (the count F₀) and `FollowsInOrder` (the order condition of (b)); (c) is `PortMap.isDisk_iff_counts`.

*Needs:* 2.2.

Route: (a) An element of A is free on t and on one dart of each edge, and vanishes at the other stubs. The cycles of φ cut after each t_i fall into the F₀ cycles without t, on which an element of C is constant, and b chains, each ending at one t_i. (b) c(φ t_i) is the value of c on the chain ending at the first t_j after t_i, and the chains carry independent values. (c) Substitute (a) in 2.2(b); the condition of (b) puts t_(i+1) on the cycle of t_i, so all t_i lie on one cycle in order, which then is the only cycle with a t_i.

Route detail: in full.

**Checks.**

- *One vertex.* One vertex with four stubs has E = 0, F = 1 and F₀ = 0 for every nonempty t. It is a disk along a list of its stubs exactly when the list is in cyclic port order. For t = ((v, 0), (v, 2), (v, 1)) and the flow (1, 0), (0, 1), (−1, −1), (0, 0), the total area is 1 and the area of the values along t is −1: one closed triangle in opposite orders (computed).
- *b = 1.* The order condition is empty: the first t_j after t_0 along φ is t_0 = t_1.
- *Random maps.* On 786 random connected port maps with at most four vertices and random lists of distinct stubs, 388 of them disks, the area identity, decided by exact linear algebra on the flows, holds exactly when the condition of (c) does, and then F₀ = F − 1 (computed).

### 2.4 Run structures and labels with unique local checks

Let X be a finite set, b ∈ ℕ and M ∈ ℕ. A *run structure* on X with b marks is a permutation π of X, marks m : X → {none} ∪ ℤ/b and injective keys κ : X → {0, …, M − 1} with κ(d) ≤ κ(e) whenever d is marked and e is not. Its *step* is π on unmarked elements and the identity on marked ones; root(d) is the element of least key in the forward step orbit of d; dist(d) is the least number of steps from d to root(d); label(d) = (κ(root d), dist(d), m(root d)). A *labelling* λ = (λ¹, λ², λ³) with values in {0, …, M − 1} × {0, …, M − 1} × ({none} ∪ ℤ/b) *passes the check* at d, with λ′ = λ(πd), when: λ¹ ≤ κ(d); if λ¹ = κ(d), then λ² = 0 and λ³ = m(d); if λ¹ ≠ κ(d), then d is unmarked and λ² = λ′² + 1; if d is unmarked, then λ′¹ = λ¹ and λ′³ = λ³. For b ≥ 1 the structure is *ordered* when, for every d marked i, the third entry of label(πd) is i + 1.

Prove:

- (a) *Roots.* root(d) is the marked element that ends the run of d, or, on a cycle of π without marks, its element of least key; root(step d) = root(d) and root(root d) = root(d); dist(d) < M; the first entry of label(d) is κ(d) exactly when d is a root.
- (b) *Unique local checks.* The labels pass the check at every element, and they are the only labelling that does.
- (c) *Each mark once.* If the structure is ordered and exactly one element is marked 0, then for every i ∈ ℤ/b exactly one element is marked i.

Locator: OAI26lib, D/DiskEuler.lean (Runs, Check, step, root, root_step, root_root, distance, bounded, label, valid, unique, at_root, Ordered, Ordered.each).

*Needs:* Mathlib `Equiv.Perm`, `Function.Injective`.

Route: (a) dist(d) < M because the dist(d) + 1 elements d, step d, …, root(d) are distinct with distinct keys below M; marked keys being smallest, the least key on a run that ends at a mark is the mark. (b) The labels pass: the root has the least key of the orbit; at a non-root the distance drops by one along the step, and root and end mark are constant along runs. Uniqueness: for two passing labellings, compare the first entries by well-founded induction on the second entry (a first entry below κ(d) is carried from πd), then the second and third entries the same way. (c) With w_j(d) = 1 if m(d) = j and 0 otherwise, and g(d) = w_(j+1)(root d), orderedness gives w_(j+1)(d) + g(πd) = w_j(d) + g(d) for every d; summing over X, π being a permutation, as many elements are marked j + 1 as are marked j; induction from j = 0.

Route detail: in full.

**Checks.**

- *A cycle without marks.* For π = (d e) with no marks and κ(d) = 0, κ(e) = 1, the labels are (0, 0, none) at d and (0, 1, none) at e, and they pass the four conditions at both elements.
- *Unique solutions.* On 300 random run structures with at most three elements, M ≤ 4 and b ≤ 2, the labels pass, and an exhaustive search over all labellings finds no other that passes (computed). On 2,784 random ordered structures with exactly one element marked 0, every mark occurs exactly once (computed).
- *The priority of marked keys is needed.* For π = (d e), e marked 0, b = 1, κ(d) = 0 and κ(e) = 1, the least key of the orbit of d is d itself, which is unmarked: root(d) is not the mark that ends the run of d, and the third entry of label(d) is none.

### 2.5 The criterion by labels

Prove: for a boundary net and a run structure on its darts with π = φ and m(d) = i exactly when d = t_i, Disk(G, t) holds if and only if #{d : root(d) = d} + #V = #{d : d is marked or κ(d) < κ(flip d)} + 1 and the structure is ordered.

Locator: OAI26lib, D/DiskEuler.lean (finrank_restrict, finrank_A, marked, mem_C, finrank_C, follows_iff, criterion_runs).

*Needs:* 2.2, 2.4; 2.3 (for the second Check only).

Route: c ∈ C exactly when c(d) = c(root d) for every d, c being constant along runs, so restriction to the roots identifies C with ℚ^(roots). Restriction to the darts that are marked or have a smaller key than their partner identifies A with ℚ^(those darts): a stub off t vanishes on A, and of an edge {d, flip d} exactly one dart has the smaller key. Every c ∈ C follows the boundary exactly when root(φ t_i) = t_(i+1) for all i (test with the indicator of the run ending at t_(i+1)), which is orderedness. Apply 2.2(b).

Route detail: in full.

**Checks.**

- *In port order.* One vertex with four stubs, t = ((v, 0), (v, 1), (v, 2)) and keys 0, 1, 2, 3 at the ports 0, 1, 2, 3: the roots are the three marked darts, (v, 3) having root (v, 0); 3 + 1 = 3 + 1; and the labels of φ(v, 0) = (v, 1), φ(v, 1) = (v, 2) and φ(v, 2) = (v, 3) carry the marks 1, 2 and 0. Ordered: a disk.
- *Out of order.* With t = ((v, 0), (v, 2), (v, 1)) the count is the same, but the label of φ(v, 0) = (v, 1) carries the mark 2, not 1: not ordered, not a disk, as in 2.3.

### 2.6 Maps with stubs of any rotation

Written here. Let M = (D, σ, α) be a map with stubs. A flow with boundary a list l of darts, with values in an abelian group, has sum 0 over every cycle of σ and u(αd) = −u(d) for every dart d not in l. For a flow u with values in ℚ², the area of a cycle of σ is area(u(d), u(σd), …, u(σ^(r−1) d)) for a dart d of the cycle and r its length; it does not depend on d, the list having sum 0 (1.1(b)). The total area is the sum of these over the cycles of σ, and Disk(M, l) says that every flow with values in ℚ² and boundary l has total area area(u(l)). M is connected when D is nonempty and the group generated by σ and α is transitive on D.

Prove, for a connected map with stubs and pairwise distinct stubs t_0, …, t_(b−1), b ≥ 1:

- (a) the spaces and maps of 2.1, defined with σ in place of rot, the sums of B taken over the cycles of σ and φ = σα, satisfy 2.1(a), and 2.2(b) holds for them;
- (b) Disk(M, t) holds if and only if V − E + F₀ = 1 and, for each i, the first t_j among φ(t_i), φ²(t_i), … is t_(i+1), V, E, F₀ being the number of cycles of σ, of two-element cycles of α and of cycles of φ containing no t_i;
- (c) if and only if (M, t) is a disc with boundary t in the sense of PlanarMaps §1.8: Euler characteristic 2 and the first t_j after t_i along φ equal to t_(i+1).

For a port map, the map with stubs (V × ℤ/4, rot, flip) has the same flows, the area of the cycle of v taken from (v, 0) is the vertex area in port order, and (a)–(b) are 2.1–2.3. Hence a connected port map on a nonempty finite set is a disk along distinct stubs t_0, …, t_(b−1), b ≥ 1, exactly when either it has one vertex and no edge and t is in cyclic port order, or its stub deletion is planar in the sense of PlanarMaps §1.2 and t is met in this cyclic order along one cycle of φ.

Lean: `MapWithStubs` with `MapWithStubs.facePerm`, `MapWithStubs.Connected`, `MapWithStubs.edgeCount`, flows `MapWithStubs.IsFlow`, the values along a cycle `MapWithStubs.cycleList`, `MapWithStubs.totalArea` and `MapWithStubs.IsDisk`; (b) is `MapWithStubs.isDisk_iff_counts`.

*Needs:* 1.1, 2.1, 2.2, 2.3; PlanarMaps §§1.2 and 1.8.

Route: the routes of 2.1–2.3 never use that the cycles of σ have four darts. Port sums of ∂c, now over the cycles of σ, telescope; ∂c(d) = c(σd) − c(d) = c(φ(αd)) − c(d) is odd off t for c ∈ C; the key identity applies to each cycle of σ read from any of its darts, by the independence above; B is onto by connectedness; and the counts of 2.3 are unchanged. (c) If the order condition holds, F₀ = F − 1, and V − E + F₀ = 1 says V − E + F = 2, which is the Euler characteristic 2 of PlanarMaps §1.8 by its formula χ = V − E + F; the dichotomy of that section (a connected map with stubs has χ = 2 exactly when it has no edge or its stub deletion is planar) gives the last sentence.

Route detail: in full.

**Checks.**

- *Random maps with stubs.* On 729 random connected maps with stubs on at most nine darts, with arbitrary rotations and random lists of distinct stubs, 580 of them disks, the area identity, decided by exact linear algebra, holds exactly when the condition of (b) does, and exactly when (M, t) is a disc with boundary t (computed).
- *A vertex of degree 3.* For D = {0, 1, 2}, σ the cycle (0 1 2) and α the identity, a flow with boundary all three darts is any p, q, r with p + q + r = 0, of total area wedge(p, q); along (0, 2, 1) the area is wedge(p, r) = −wedge(p, q). So M is a disc along (0, 1, 2) and not along (0, 2, 1).
- *A vertex of degree 1.* For D = {0} with σ and α the identity, the only flow with boundary (0) is 0, and V − E + F₀ = 1 − 0 + 0 = 1: a disc along its one stub.

### Examples

One vertex with four stubs, as a boundary net with one, three and four boundary stubs in and out of port order; two vertices with only stubs, where connectedness fails; run structures on a cycle without marks and with a mark of large key; the vertices of degree 3 and 1 as maps with stubs.

### Dependencies

2.1 uses 1.2 and NoPatchRuleByDiagonalization §2.1. 2.2 uses 1.1, 1.2, 2.1 and Mathlib's rank–nullity, and PlanarMaps §1.5 for its comparison. 2.3 uses 2.2. 2.4 uses Mathlib's permutations only. 2.5 uses 2.2 and 2.4, and 2.3 for its second Check. 2.6 uses 1.1, 2.1–2.3 and PlanarMaps §§1.2 and 1.8.

## Layer 3: Routing and substitution

This layer constructs, on every connected port map, linear liftings of boundary flows that realise the boundary area exactly, which gives the class (OL), and shows that substituting discs for windows of a panel keeps a panel.

### 3.1 Routings and open lifts

A *routing* of G for a list l of darts is a ℚ-linear map R of the functions on darts to themselves with (Rx)(d) = x(d) for every d in l, such that for all x, y whose sums over l vanish, Rx is a flow with boundary l and the total area of the pair (Rx, Ry) is area((x(d), y(d)))_(d∈l).

Prove: if l is duplicate-free and G has a routing for l, then OpenLift(G, l).

Locator: OAI26lib, D/DiskRouting.lean (Routing, Flow.pair, Routing.openLift). Lean: `PortMap.IsRouting`.

*Needs:* 1.2; NoPatchRuleByDiagonalization §2.1.

Route: distinct darts can carry any prescribed values, so a list of vectors with sum 0 and of the length of l is (x(d), y(d))_(d∈l) for some x, y with vanishing sums over l; route both coordinates and pair them (1.2).

Route detail: in full.

**Checks.**

- *Duplicate-free is needed.* For one vertex with four stubs and l = ((v, 0), (v, 0)), the map x ↦ (x(v, 0), 0, 0, 0) is a routing: an x whose sum over l vanishes has x(v, 0) = 0 and is sent to the zero flow, of area 0. The map does not lift openly along l (NoPatchRuleByDiagonalization §2.1, Checks).

### 3.2 The routing theorem and the class (OL)

Prove (a), from which the cited statement (b) follows:

- (a) *Routing.* Let G be a connected port map on a finite set V and S any set of stubs. There are a duplicate-free list l whose members are exactly the elements of S and a routing of G for l.
- (b) *The class (OL).* By (a) and 3.1, every connected port map on a finite set has, for every set S of its stubs, an enumeration of S without repetition along which it lifts openly. This is the statement of PlanarPricesInPositiveCharacteristic §2.2(a), the class (OL) of NoPatchRuleByDiagonalization §4.1, and (a) with 3.1 is a complete route to it.

Locator: OAI26lib, D/DiskRouting.lean (Partial, partial_singleton, Partial.rotate, setEdge, Partial.insert, partial_univ, wipe, exists_routing, HasOpenLift.assemblyStep) and D/DiskSpec.lean (HasOpenLift). Lean: (a) is `PortMap.exists_routing`; (b) is not stated there.

*Needs:* 1.1, 1.2, 3.1; 2.3 and 2.6 (for the comparison only); NoPatchRuleByDiagonalization §4.1; PlanarPricesInPositiveCharacteristic §2.2; GraphSearchStructure §4.2 (for the comparison only).

Route: a *partial merger* on a set s of vertices is a pair (l, R): l a duplicate-free list of darts at vertices of s, every dart at s not in l being a non-stub whose partner lies at s; R linear, the identity at the darts off s and on l, keeping x(flip d) = −x(d) when x has it, such that for x, y whose sums over l vanish, Rx has vanishing port sums at s and Σ_(v∈s) area of the four values of (Rx, Ry) at v in port order equals area((x, y)(l)). One vertex with its four darts in port order and R the identity is a partial merger. To extend along a dart d of l whose partner e lies at a vertex w outside s: rotate l to begin with d, l = d·l′ (a closed list may be rotated, 1.1(b)), and the four darts of w to begin with e, e·k′; the new list is l′ ++ k′, and the new map is R ∘ Z, where Z sets the value at d to −Σ_(l′) x and at e to Σ_(l′) x. Then d and e carry opposite values, d·l′ and e·k′ are closed, and the areas add (1.1(b)). A partial merger on a largest set containing a fixed vertex covers V, since otherwise connectedness gives a dart of l leaving it; for V empty take l empty. Finally compose R with the map that sets x to 0 at every dart outside S and keep the members of S in their order in l. The zeroed input is odd under flip outside S (0 = −0, and flip preserves the complement of a set of stubs), so R keeps it odd there; its sum over l is its sum over the kept list; deleting zero vectors changes no area (1.1(c)); and every element of S occurs in l, as a dart missing from l is not a stub. (b) Enumerate the list of (a) and apply 3.1.

Route detail: in full.

Comparison. The darts used for merging form a spanning tree of the multigraph of G, grown one vertex at a time (compare GraphSearchStructure §4.2, spanning trees of finite connected simple graphs). The routing exists for every connected map, whatever its genus, along an order that the construction chooses; G need not be a disk along that list. When S is nonempty, 2.3 makes it a disk along the list only if #V − E(G) + F = 2, which fails when the stub deletion of G has positive genus (2.6).

**Checks.**

- *One vertex.* For one vertex with four stubs and S all of them, the list is the port order and R is the identity; for S = {(v, 0), (v, 2)} the list is ((v, 0), (v, 2)), and a flow with this boundary is a, 0, −a, 0, of total area 0 = area(a, −a).
- *Random maps.* On 310 random connected port maps with at most five vertices and random sets of stubs, the list built by the route enumerates S without repetition and, on random rational inputs with vanishing boundary sums, the routed functions are flows with boundary l whose total area equals the boundary area (computed).
- *Genus one.* On two vertices v, w with (v, 0) and (v, 1) stubs, (v, 2) paired with (w, 0), (v, 3) with (w, 2) and (w, 1) with (w, 3), φ is one cycle through all eight darts, so V − E + F = 2 − 3 + 1 = 0. The route gives a routing along ((v, 0), (v, 1)), and G is a disk along no order of these stubs, since V − E + F₀ = −1 (computed).

### 3.3 Windows and substitution in panels

Define:

- a *window* with b terminals and k ports: a finite nonempty set V with a connected port map W, k pairwise distinct stubs s_0, …, s_(k−1) (the ports) and terminal : V → {none, 0, …, b − 1}, the port 0 of every vertex with a terminal being a stub that is not a port;
- a window W′ with the same b and k *substitutes* for W when W′ = W, or neither has a terminal, OpenLift(W, s) and Disk(W′, s′), s and s′ being their lists of ports;
- for windows W_i (i ∈ I) with k_i ports and an involution ψ of the set of all ports {(i, j) : j < k_i}, fixed points allowed, the *glued map*: the join (1.3) along the ports, with the inherited terminals.

Prove:

- (a) *Substitution.* Let I be finite, W_i and W′_i windows with the same b and k_i, W′_i substituting for W_i, and ψ as above. If the glued map of the W_i is a panel for its terminals, so is the glued map of the W′_i.
- (b) *Disc windows lift openly.* Written here. A window with Disk(W, s) satisfies OpenLift(W, s). So a window that is a disk along its ports may be replaced by another such window with the same number of ports, neither having a terminal. For k ≥ 1 a window is a boundary net along its ports, and by 2.3 and 2.6(c) it is a disk along them exactly when, as a map with stubs, it is a disc with boundary s in the sense of PlanarMaps §1.8; read so, (a) with (b) replaces a sub-disc without terminals of a panel by any window without terminals that is a disc with a boundary of the same length, wired to the rest as before.

Locator: OAI26lib, D/DiskWindow.lean (Window, Subs, Subs.exists_iff, Subs.unique, glue, terminals, glue_preconn_iff, glue_subs); (b) is written here.

*Needs:* 1.2, 1.3, 2.1, 2.3, 2.6; NoPatchRuleByDiagonalization §2.1; PlanarMaps §1.8.

Route: (a) Connectedness: by 1.3(b) each glued map is connected exactly when the same graph on I is, the windows being connected and nonempty. Each terminal value occurs exactly once: a substitute keeps the terminals, or has none where the old window had none. The port 0 of a terminal vertex is a stub of its window and not a port, hence a stub of the glued map. The area identity: let u be a flow on the new glued map with boundary its terminal list. On a replaced window u restricts to a flow with boundary s′, so by Disk(W′_i, s′) its total area is the area of its port values, which sum to 0 (1.2(b)); OpenLift(W_i, s) gives a flow on W_i with the same port values and that total area. Assembled with u on the other windows, this is a flow on the old glued map with boundary its terminal list, the wired ports carrying opposite values as before, and with the same terminal values; total areas agree window by window (1.3(c)), and the old panel's identity gives the new one. (b) A list of port values with sum 0 extends to a flow with boundary s: put the values at the ports, and correct the vertex sums, which add up to 0, by a combination of the functions 1_d − 1_(flip d) for non-stub darts d, which vanish at the ports and reach every vertex function of sum 0 by connectedness (the route of 2.1(a)); Disk(W, s) gives its total area.

Route detail: in full.

**Checks.**

- *Terminals are kept.* Replacing a window that carries the terminal 0 by a disk without terminals would leave the terminal 0 at no vertex, so the glued map could not be a panel; the definition allows replacement only between windows without terminals.
- *No ports.* With one window, no ports and b = 0, the glued map is the window itself, and a window W may be replaced by any window W′ with Disk(W′, ()): OpenLift(W, ()) holds by the zero flow, and the new glued map, W′, is a panel with no terminal.

### Examples

The one-vertex routings in port order and along two opposite ports; the genus-one map on two vertices with a routing that is not a disk; substitution with and without terminals.

### Dependencies

3.1 uses 1.2 and NoPatchRuleByDiagonalization §2.1. 3.2 uses 1.1, 1.2 and 3.1, and 2.3 and 2.6 for its comparison; and NoPatchRuleByDiagonalization §4.1, PlanarPricesInPositiveCharacteristic §2.2 and, for its comparison, GraphSearchStructure §4.2. 3.3 uses 1.2, 1.3, 2.1 and NoPatchRuleByDiagonalization §2.1. For the reading of (b), 3.3 uses 2.3, 2.6 and PlanarMaps §1.8.

## Layer 4: Sparse minors

This layer contracts a limited map along a partition into connected blocks to a family of lists of low rank, bounds the length of such families by a colouring argument, deduces the class (SR), and compares limitation with genus.

### 4.1 Families of lists of low rank; contraction

For a finite set I and a family l = (l(i))_(i∈I) of lists of elements of I: a function x : I × I → ℚ is *skew* when x(j, i) = −x(i, j), and *balanced* for l when Σ_(j∈l(i)) x(i, j) = 0 for every i; l has *rank at most k* when some ℚ-linear map ρ : ℚ^(I×I) → ℚ^k satisfies Σ_i area((x(i, j), y(i, j)))_(j∈l(i)) = 0 for all skew x, y balanced for l with ρ(x) = 0.

Prove (contraction): let V and I be finite, G limited by k, p : V → I a partition into connected blocks and S ⊆ I. There are duplicate-free lists l(i), with j ∈ l(i) exactly when (i, j) is an arc on S, such that l has rank at most k.

Locator: OAI26lib, D/DiskRouting.lean (Skew, Balanced, LowRank, representatives, contraction), D/SeparatorSpec.lean (Map.arcs) and D/Map.lean (Map.Part).

*Needs:* 1.1, 1.2, 3.2; PlanarPricesInPositiveCharacteristic §2.2.

Route: for each arc (i, j) choose one dart from block i to block j, the choice closed under flip (fix an order of the pairs {d, flip d} and take the least pair with the given blocks). In the map induced on block i, which is connected, the chosen darts leaving i are stubs; 3.2(a) gives an order of them with a routing R_i, and l(i) lists their target blocks in that order, distinct since one dart is chosen per arc. For x skew and balanced, route on each block the input d ↦ x(i, block of flip d) and assemble: port sums vanish; a chosen pair carries x(i, j) and x(j, i) = −x(i, j); an unchosen dart between blocks is a stub off the routing list and carries 0; inside a block the routing keeps oddness. The result is a closed flow, linear in x, and ρ is the test of Limited composed with this lift. If ρ(x) = 0, the total area of the lifted pair (x, y) vanishes, and by the area property of the R_i, the vertex sum being grouped by blocks, it equals Σ_i area along l(i).

Route detail: in full.

**Checks.**

- *A square of singletons.* Let G be the square on the vertices (i, j), i, j ∈ {0, 1}, with ((i, 0), 1) paired with ((i, 1), 3) and ((0, j), 2) with ((1, j), 0), every other dart a stub (the grid G(1, 1) of 5.2). It is connected with four edges on four vertices, so its closed flows with values in ℚ form a line; the values of a closed flow with values in ℚ² are then multiples of one vector, every wedge vanishes, and G is limited by 0. For the partition into single vertices with S all four, each l(i) lists the two neighbours of i, so Σ_i |l(i)| = 8, the number of arcs.

### 4.2 The slot bound

Prove: let S ⊆ I and l a family of duplicate-free lists with i ∉ l(i) for every i, l(i) empty for i ∉ S, and rank at most k. Then Σ_i |l(i)| ≤ 109·#S + 54k ≤ 200(#S + k).

Locator: OAI26lib, D/DiskRouting.lean (slots, colors_count, slots_many, RowOk, row_push, rows, area_axis, checks, slot_bound, length_bound), which records the second bound.

*Needs:* 1.1, 4.1; Mathlib `LinearMap.finrank_le_finrank_of_injective`, `Module.finrank_pi`.

Route: colour I by c : I → {0, 1, 2}. Cut each l(i) into consecutive pairs; a pair (a, b) is a *slot* of i when c(i) = 0, c(a) = 1 and c(b) = 2. Fix c; give each slot of each i a parameter t, and let the row of i put (t, 0) at a and (0, t) at b and 0 elsewhere. Its first coordinates vanish off colour 1 and its second off colour 2, its two coordinate sums along l(i) are equal, and its area along l(i) is Σ t² over the slots of i: at a slot, area((t, 0), (0, t), rest) = area(rest) + t² when the sum of rest has equal coordinates (1.1). Put X(i, j) = (row of i)(j)₁ − (row of j)(i)₁ and Y likewise with second coordinates; both are skew. The linear map from the parameters to (the sums of X along l(i) for i ∈ S, the same for Y, ρ(X)) ∈ ℚ^S × ℚ^S × ℚ^k is injective: if it vanishes, X and Y are balanced (the lists are empty off S), so Σ_i area((X, Y)(i, ·) along l(i)) = 0; at i of colour 0, (X, Y)(i, ·) is the row of i, the other rows vanishing at i; at colours 1 and 2 one coordinate vanishes identically, of area 0 (1.1); so Σ t² = 0. Hence for every c the number of slots is at most 2#S + k. For distinct i, a, b, exactly 3^(#I−3) of the 3^#I colourings make (a, b) a slot of i, and l(i) has ⌊|l(i)|/2⌋ pairs, all of distinct elements other than i; so 3^#I·|l(i)| ≤ 54·Σ_c (slots of i) + 3^#I. Summing over i ∈ S and dividing by 3^#I gives Σ_i |l(i)| ≤ 54(2#S + k) + #S.

Route detail: in full.

**Checks.**

- *No blocks.* For S empty every list is empty, and the bound is 0 ≤ 54k.
- *Duplicate-free is needed.* For I = {i, j}, S = {i}, l(i) the list of 1,000 copies of j and l(j) empty, every term of Σ_i area along l(i) is the area of repeated copies of one vector, which is 0; so l has rank at most 0, while Σ |l| = 1,000 > 200.
- *The colour count.* With #I = 3 and l(i) = (a, b), exactly one of the 27 colourings makes (a, b) a slot of i, and 27·2 ≤ 54·1 + 27.

### 4.3 The class (SR)

Prove: let G be a port map on a finite set V with Limited(G, k). For every partition into connected blocks p : V → I with I finite and every S ⊆ I there are at most 109·#S + 54k arcs on S. In particular every panel, being limited by 0 (1.2(d)), has at most 109·#S arcs on every set S of blocks.

As 109·#S + 54k ≤ 200(#S + k), Limited(G, k) implies Sparse(G, k). This is the statement of PlanarPricesInPositiveCharacteristic §2.2(b), the class (SR) of NoPatchRuleByDiagonalization §4.1, and the route of the bound above is a complete route to it.

Locator: OAI26lib, D/DiskRouting.lean (SparseGenus.assemblyStep), D/DiskSpec.lean (SparseGenus, Map.Panel.sparse) and D/SeparatorSpec.lean (Map.Sparse); the library records the bound 200(#S + k). Lean: partitions into connected blocks `PortMap.IsConnectedPartition` and arcs `PortMap.arcs`; the bound is `PortMap.card_arcs_le_of_limited`.

*Needs:* 1.2, 4.1, 4.2; 2.3 (for the first Check only); NoPatchRuleByDiagonalization §4.1; PlanarPricesInPositiveCharacteristic §2.2; NoPatchRuleByDiagonalization §2.2 (for the comparison only); EdgeSeparatorsOfMinorSparseGraphs §1.1 (for the comparison only).

Route: the arcs on S are the pairs (i, j) with j ∈ l(i) for the lists of 4.1, which satisfy the hypotheses of 4.2: they are duplicate-free, i ∉ l(i), and l(i) is empty off S.

Route detail: in full.

Comparison. Sparse(G, k) is (100, k)-minor-sparsity of the multigraph of G (vertices V, one edge for each two-element orbit of flip): by the labelled form of EdgeSeparatorsOfMinorSparseGraphs §1.1, the arcs on S being the ordered pairs of distinct labels joined by an edge, two for each edge of the quotient graph, and for the direction from k-sparsity to the edge bound NoPatchRuleByDiagonalization §2.2(b).

**Checks.**

- *Grids.* The grid G(n, m) of 5.2 (the vertices (i, j), 0 ≤ i ≤ n and 0 ≤ j ≤ m, each paired with its neighbours at the ports 0 up, 1 right, 2 down and 3 left, a port pointing out being a stub) is connected and has (n + 1)(m + 1) vertices, 2nm + n + m edges and nm cycles of φ that avoid the stub ((0, 0), 0); so by 2.3(c) with b = 1 it is a disk along that stub, a panel with the one terminal 0 at (0, 0), and hence limited by 0 (1.2(d)). For the partition into single vertices its arcs are the 2(2nm + n + m) ordered pairs of neighbours, within 109(n + 1)(m + 1); G(2, 3) has 17 edges and 34 arcs (computed).
- *The two constants.* 200(#S + k) − (109·#S + 54k) = 91·#S + 146k, which vanishes only at #S = k = 0; for four blocks and k = 0 the bound here is 436 arcs, against 800 for k-sparsity.

### 4.4 Limitation by the total genus

Written here. For a port map G on a finite set, let Γ(G) be the sum over the components of G of (2 − χ)/2, χ = #V − E + F being counted on the component with all cycles of φ; so 2Γ(G) = 2c − (#V − E(G) + F) for G with c components and F cycles of φ.

Prove:

- (a) *Rank form.* G is limited by k exactly when the antisymmetric form (x, y) ↦ total area of (x, y) on the space of closed flows with values in ℚ has rank at most k.
- (b) *Genus bound.* Every port map G on a finite set is limited by 2Γ(G), and hence 2Γ(G)-sparse (4.3).
- (c) *The genus of the stub deletion.* Γ(G) is a natural number: the sum of the genera (PlanarMaps §1.2) of the components of the stub deletion of G (PlanarMaps §1.8), a component of G that is one vertex with four stubs adding 0.

Lean: the number of components `PortMap.componentCount`; (b) with the integrality of (c) is `PortMap.exists_limited_twice_totalGenus`.

*Needs:* 1.2, 2.1, 2.2, 4.3; PlanarMaps §§1.2 and 1.8; PlanarMaps §1.5 (for the comparison only); EdgeSeparatorsOfMinorSparseGraphs §§3.1 and 3.4 (for the comparison only); PlanarPricesInPositiveCharacteristic §2.2 (for the first Check only).

Route: (a) If τ is a test, the first coordinates allowed by τ on closed flows form a subspace of codimension at most k that lies in the radical of the form; conversely the quotient by the radical, extended to all functions on darts, is a test with as many coordinates as the rank. (b) Tests add over components, so let G be connected. The closed flows form a space of dimension E − #V + 1, the vertex-sum map being onto the vertex functions of sum 0 by the functions 1_d − 1_(flip d) of the route of 2.1(a). The functions ∂c with c constant on the cycles of φ form a subspace of dimension F − 1, the constants being the kernel, since such a c with ∂c = 0 is constant on each vertex and, by c(rot d) = c(φ(flip d)) = c(flip d), across each edge; these are the rational forms of the cycle space of dimension E − V + 1 and of the face boundaries spanning dimension F − 1 in the route of PlanarMaps §1.5, which works over the field with two elements. For such c and every closed flow y, c(rot d) = c(flip d), so f = (2c + ∂c)·y = (c + c ∘ flip)·y is odd under flip, and the total area of (∂c, y) is Σ_d f(d) = 0 by the key identity 2.2(a). So the subspace lies in the radical, which has codimension at most (E − #V + 1) − (F − 1) = 2 − χ, and (a) applies. (c) A component of G is a connected map with stubs; by PlanarMaps §1.8 it is one vertex without edges, with χ = 2, or its stub deletion is connected with the same Euler characteristic, so (2 − χ)/2 is the genus of that stub deletion (PlanarMaps §1.2), a natural number; the stub deletion of G is the disjoint union of those of its components.

Route detail: in full.

Comparison. Unpairing the two darts of an edge multiplies φ by a transposition and changes F by ±1, so it does not raise Γ unless it disconnects a component. Unpairing every loop and all but one edge of each class of parallel edges disconnects nothing, and stubs do not count; so the simple graph of G, with the rotation induced by the ports, has rotation genus at most Γ(G) in the sense of EdgeSeparatorsOfMinorSparseGraphs §3.1, and EdgeSeparatorsOfMinorSparseGraphs §3.4 gives (3, 2Γ(G))-minor-sparsity. So for a map of total genus Γ the classical bound gives Sparse(G, k) for every k ≥ 2Γ, with 3 in place of 100: the values of k at which (b) makes 4.3 apply. For Γ = 0 this is the classical edge bound for planar graphs together with the closure of planarity under minors. OAI26lib applies 4.3 to panels and to cable assemblies, never through a genus, and the collection's proof of 4.2, by colourings and a positive definite area form, uses no Euler formula. Whether Limited(G, k) forces 2Γ(G) ≤ k, that is, whether the rank in (a) always equals 2Γ(G), is not stated here.

**Checks.**

- *The one-vertex torus.* With the ports 0, 2 and 1, 3 paired, χ = 1 − 2 + 1 = 0 and Γ = 1. The closed flows with values in ℚ are (s, t, −s, −t), and the form of (a) sends a pair of them to 2(st′ − ts′), of rank 2: limited by 2 and not by 1, as PlanarPricesInPositiveCharacteristic §2.2 (Checks) finds.
- *The figure eight.* With the ports 0, 1 and 2, 3 paired, χ = 1 − 2 + 3 = 2, Γ = 0, and the closed flows a, −a, c, −c have total area 0: limited by 0.
- *The empty map.* c = 0, #V = E = F = 0, so 2Γ = 0, and the map, with no dart, is limited by 0.
- *Rank and genus.* On 700 random port maps with at most four vertices, connected or not, the rank of the area form on closed flows equals 2c − (#V − E + F) (computed). This is the converse direction that (b) does not state.

### Examples

The square of singletons in the grid G(1, 1); the family with a repeated target; the colourings of three points; the one-vertex torus, the figure eight and the empty map.

### Dependencies

4.1 uses 1.1, 1.2, 3.2 and PlanarPricesInPositiveCharacteristic §2.2. 4.2 uses 1.1, 4.1 and Mathlib. 4.3 uses 1.2, 4.1, 4.2, NoPatchRuleByDiagonalization §4.1 and PlanarPricesInPositiveCharacteristic §2.2, and NoPatchRuleByDiagonalization §2.2 and EdgeSeparatorsOfMinorSparseGraphs §1.1 for its comparison. For its first Check, 4.3 also uses 2.3. 4.4 uses 1.2, 2.1, 2.2, 4.3 and PlanarMaps §§1.2 and 1.8; for its comparisons, PlanarMaps §1.5 and EdgeSeparatorsOfMinorSparseGraphs §§3.1 and 3.4; and for its first Check, PlanarPricesInPositiveCharacteristic §2.2.

## Layer 5: Cable assemblies and grids

This layer builds the two families of maps that the later parts of this roadmap use: panels joined along the cables of the hypercube, and rectangular grids.

### 5.1 Cable assemblies over the hypercube

Let L, n and a be natural numbers, P = {0, 1}^L the processors and ν(p, i) the processor that differs from p exactly at the coordinate i < L. For every p ∈ P let (G_p, terminal_p) be a panel with a + L·n terminals on a finite set V_p. The *cable stub* (p, i, j), for i < L and j < n, is the port 0 of the vertex of G_p carrying the terminal a + i·n + j. The *cable assembly* is the join (1.3) of the G_p along the cable stubs with the wiring (p, i, j) ↦ (ν(p, i), i, n − 1 − j): the cable i of p is joined, slot by slot in reversed order, to the cable i of the processor across the coordinate i. It is the port map on ⊔_p V_p whose involution sends the cable stub (p, i, j) to the cable stub (ν(p, i), i, n − 1 − j) and agrees with the involution of G_p on every other dart of G_p.

Prove:

- (a) *Constancy.* A function f on P with f(ν(p, i)) = f(p) for all p and i is constant.
- (b) *Connectedness.* If n ≥ 1, the cable assembly is connected.
- (c) *Limitation.* The cable assembly is limited by 2^L·L, with the tests x ↦ Σ_(j<n) x(cable stub (p, i, j)) for (p, i) ∈ P × {0, …, L − 1}. On closed flows the tests at the two ends of a cable are opposite, so one test for each cable suffices and the assembly is limited by 2^L·L/2, the number of cables, which is 2^(L−1)·L for L ≥ 1 and 0 for L = 0.

At a scale of NoPatchRuleByDiagonalization §1.3, with N = 2^L, (c) says that the cable assembly is limited by N·L, and by 4.3 it is then (N·L)-sparse; this is how the later parts use it, and no genus is computed.

Locator: OAI26lib, D/DiskCable.lean (neighbor_induct, neighbor_const, cableTerm, cableFlip, cableStub, joinCables, joinCables_preconn, blocks, area_rev_neg, joinCables_limited), D/Scale.lean (Scale, pid, N) and D/Soup.lean (neighbor, neighbor_neighbor); the library states (a)–(c) at a scale, with the N·L tests. Lean: `neighbour`, `cableTerminal` and the cable assembly as the property `IsCableAssembly` of its involution, which determines it when every (G_p, terminal_p) is a panel; (c), with one test for each cable, is `limited_of_isCableAssembly`.

*Needs:* 1.1, 1.2, 1.3, 4.3; 5.2 (for the Checks only); NoPatchRuleByDiagonalization §1.3; NoPatchRuleByDiagonalization §2.1; Tau Ceti `SimpleGraph.hypercube`, `SimpleGraph.hammingGraph_adj`, `SimpleGraph.hammingGraph_connected`; Mathlib `SimpleGraph.Connected`.

Route: (a) p and ν(p, i) are at Hamming distance 1, so they are adjacent in Tau Ceti's `SimpleGraph.hypercube` L, which is connected (`SimpleGraph.hammingGraph_connected`); f is constant along every edge, hence along every walk. OAI26lib proves (a) by induction on the set of coordinates where two processors differ. (b) For L = 0 there is one processor and no cable, so every vertex of the assembly lies at the one index and, G_p being connected, the assembly is connected by 1.3(a); this includes a = 0 with G_p the empty map. For L ≥ 1 and n ≥ 1, every G_p is connected and has a + L·n ≥ 1 terminals, hence a vertex; a step p → ν(p, i) is the wire at the cable stub (p, i, 0); by 1.3(b) and (a) the assembly is connected. (c) Let u be a closed flow on the assembly with values in ℚ² whose tests vanish on its first coordinate. The first a terminals of each G_p are stubs of the assembly, so u vanishes there (1.2(a)). Restricted to G_p, u is a flow with boundary the terminal list, so its total area is the area of its terminal values, G_p being a panel. That list is a block of zeros followed by L blocks of n values whose first coordinates sum to 0, and wedge(x, y) = 0 when x₁ = y₁ = 0, so by 1.1(a) its area is the sum of the areas of the L blocks. The two ends of the cable (p, i) carry opposite values in reversed order, so their areas are opposite (1.1(c)). For fixed i, p ↦ ν(p, i) is an involution of P without fixed points, so Σ_p area(cable (p, i)) = −Σ_p area(cable (p, i)) = 0, and the total area vanishes (1.3(c)). The tests at the two ends of a cable are opposite on closed flows because the wired stubs carry opposite values.

Route detail: in full.

**Checks.**

- *The reversal is needed.* With the wiring (p, i, j) ↦ (ν(p, i), i, j) instead, at L = n = 2 and a = 0, each panel a one-row grid G(0, 3) of 5.2, the area form on closed flows has rank 2 and does not vanish on the closed flows whose eight tests vanish; with the reversed wiring the form vanishes on them (computed).
- *Half the tests.* For (L, n, a) among (3, 1, 0), (3, 1, 1) and (3, 2, 0), with one-row grid panels, the area form on closed flows is not 0 (of rank 2), and the 12 tests at the ends (p, i) with p_i = 0 alone make it vanish, as do all 24. For L ≤ 2 with one- or two-row grid panels, as for (1, 2, 1), (2, 2, 0), (2, 2, 1) and (2, 1, 1), the form vanishes with no test at all, so these instances do not test the tests (computed).
- *No wires.* For n = 0 and L ≥ 1 the assembly is the disjoint union of the 2^L panels, which is not connected when the panels are nonempty, so (b) needs n ≥ 1; (c) still holds, every panel being limited by 0.
- *L = 0.* There is one processor, no cable and no test, and (c) is 1.2(d) for the one panel. With a = 0 that panel has no terminal and may be the empty map, which is a panel with 0 terminals; the assembly is then the empty map, connected, so (b) cannot be routed through nonempty pieces at L = 0.
- *Uniqueness needs panels.* The two conditions on the involution of the assembly (each cable stub sent to the cable stub across its cable, the involution of G_p on the other darts of G_p) determine it only when every piece is a panel. At L = n = 1 and a = 0, let the processor 0 have two vertices with only stubs, both carrying the terminal 0, and the processor 1 none: no cable stub has a vertex at the other end of its cable, and both the involution that fixes the two port-0 darts and the one that exchanges them satisfy the two conditions, agreeing on the six other darts.

### 5.2 Grids are panels

For n, m ∈ ℕ the grid G(n, m) has the vertices (i, j), 0 ≤ i ≤ n and 0 ≤ j ≤ m, and the ports 0 up, 1 right, 2 down and 3 left: flip((i, j), 0) = ((i − 1, j), 2) for i ≥ 1 and flip((i, j), 1) = ((i, j + 1), 3) for j < m, with the inverse pairs; a port pointing out of the rectangle is a stub. For b ≤ m + 1 the vertex (0, j) carries the terminal j for j < b, and no other vertex carries one.

Prove: G(n, m) is connected; it is a disk along (((0, 0), 0), …, ((0, b − 1), 0)); and (G(n, m), terminal) is a panel with b terminals.

Locator: OAI26lib, D/DSLGrid.lean (turn, grid, connected, cell_glue, row_sweep, area_prefix, start, disk, terminal, terminal_iff, panel). Lean: the involution `gridPartner`, the grid `grid` and its terminals `gridTerminal`; the statement is `grid_isPanel`.

*Needs:* 1.1, 1.2; 2.3 (for the first Check only); NoPatchRuleByDiagonalization §2.1.

Route: connectedness along rows and columns. The row sweep: in row i, with up values u_j, right r_j, down d_j and left l_j, each cell closed (u_j + r_j + d_j + l_j = 0), l_(j+1) = −r_j and r_m = l_0 = 0 (stubs off the list, 1.2(a)), gluing cell by cell with 1.1 (area(u, r, d, l) + area(X) = area(u :: X ++ (d)) when ΣX = r) gives Σ_j area of the cell (i, j) = area(u_0, …, u_m) − area(d_0, …, d_m). The down values of row i are minus the up values of row i + 1, so the areas telescope, negation keeping area; the down values of row n and the up values of row 0 beyond the first b vanish; the total is the area of the first b top values in order.

Route detail: in full.

**Checks.**

- *Small grids.* For n, m ≤ 2 and every b ≤ m + 1 the area identity holds, and for b = 3 the reversed list of top stubs fails it, as 2.3 predicts: φ((0, 0), 0) = ((0, 0), 1) and φ((0, 0), 1) = ((0, 1), 0), so the top stubs are met from left to right (computed).
- *Counts.* G(n, m) has (n + 1)(m + 1) vertices, 2nm + n + m edges and nm + 1 cycles of φ, so #V − E + F = 2, and for b ≥ 1 the nm inner cycles are those without a boundary stub.
- *The smallest grid.* G(0, 0) is one vertex with four stubs, a panel with b ≤ 1 terminals.

### Examples

The cable assembly at L = n = 2 with one-row grid panels, with and without the reversal; the grids G(n, m) for n, m ≤ 2.

### Dependencies

5.1 uses 1.1, 1.2, 1.3, 4.3, NoPatchRuleByDiagonalization §1.3, NoPatchRuleByDiagonalization §2.1, Tau Ceti's hypercube and Mathlib's connected graphs. 5.2 uses 1.1, 1.2 and NoPatchRuleByDiagonalization §2.1. For their Checks, 5.1 also uses 5.2, and 5.2 uses 2.3.

## Downstream consumers

- *NoPatchRuleByDiagonalization.* The classes (OL) and (SR) of its §4.1 enter its inputs (I2_φ) and (I3_φ) (its §4.3), and through them the failure of the patch rule in every reading (its §5.2); 3.2 and 4.3 write their routes.
- *PlanarPricesInPositiveCharacteristic §2.2(a) and (b)* state the two classes with an outline of the library's steps; 3.2 and 4.3 are their complete routes.
- *The later parts of this roadmap*, planned as roadmaps of their own: NoPatchRuleByDiagonalizationPartIII uses the run structures and the criterion by labels (2.4, 2.5) for its panel certificates; NoPatchRuleByDiagonalizationPartIV the grids (5.2); NoPatchRuleByDiagonalizationPartV the constancy on the hypercube (5.1(a)); NoPatchRuleByDiagonalizationPartVI the area calculus, flows and joins (Layer 1) and the criterion (2.3, 2.6); NoPatchRuleByDiagonalizationPartVII flows and joins (1.2, 1.3), routing and substitution (Layer 3) and sparse minors (4.1–4.3); NoPatchRuleByDiagonalizationPartVIII the classes and windows (3.2, 3.3, 4.3); NoPatchRuleByDiagonalizationPartIX the class (SR) and cable assemblies (4.3, 5.1); NoPatchRuleByDiagonalizationPartX the two classes (3.2, 4.3).
- *PlanarMaps* receives maps with stubs and discs with a boundary, its §1.8, at the end of its Layer 1.

## Scope and ownership

This roadmap owns:

- the calculus of signed areas of lists, flows with boundary a list with values in any abelian group, their vanishing at stubs and their boundary sums for groups without elements of order 2, the passage from a disk to a closed disk and to limited maps, renaming, and joins of port maps along stubs with their connectedness and the additivity of total areas (Layer 1);
- the spaces of the disc criterion, the criterion in its integrability, dimension and count forms, run structures with their labels and unique local checks, the criterion by labels, and the criterion for maps with stubs of any rotation with its identification with discs with a boundary (Layer 2);
- routings, partial mergers and the routing theorem, the complete route of the class (OL), windows and substitution in panels (Layer 3);
- families of lists of rank at most k, contraction, the slot bound, the bound 109·#S + 54k on the arcs of a map limited by k with the complete route of the class (SR), and the limitation of every port map by twice its total genus (Layer 4);
- cable assemblies over the hypercube and grids as panels (Layer 5);
- PlanarMaps §1.8, maps with stubs, their Euler characteristic and stub deletion, and discs with a boundary, which this roadmap adds at the end of PlanarMaps Layer 1.

Stated by other roadmaps and not restated here:

- NoPatchRuleByDiagonalization: scales (§1.3); flows exposed on any list with values in ℚ or ℚ², disks, open lifts, panels with any number of terminals, the boundary sums of ℚ- and ℚ²-flows along distinct stubs, the one-vertex and empty-map cases (§2.1); port maps without stubs as combinatorial maps and partitions as minors (§2.2); the classes (OL) and (SR) as named statements (§4.1). 1.2(b) generalises its §2.1(a) to groups without elements of order 2.
- PlanarPricesInPositiveCharacteristic §2.2: limited maps, partitions into connected blocks, arcs, k-sparsity, panels with at least one terminal and that they are limited by 0, and the statements (a) and (b), the classes (OL) and (SR), which follow from 3.2(a) with 3.1 and from 4.3, and whose routes are written here.
- ArithmeticTensorPricesPartII §8.1: port maps, connectedness and the area identity along distinct stubs, scales.
- PlanarMaps §§1.1, 1.2 and 1.5: combinatorial maps, their Euler characteristic and genus, and the cycle-space count, used by 2.2 (comparison), 2.6 and 4.4 and by the addition PlanarMaps §1.8. BelyiMaps §§0.1, 0.5 and 0.6: permutation triples, their cycle data, Euler characteristic and genus, used by the addition PlanarMaps §1.8 only, through the Tau Ceti declarations it names. The total genus of a combinatorial map, connected or not, with first-return maps and the deletion and contraction of edges, is the section "Deleting and contracting an edge" that EdgeSeparatorsOfMinorSparseGraphs adds at the end of PlanarMaps Layer 1; 4.4 counts the genus component by component and does not use it, and the rotation of the stub deletion in PlanarMaps §1.8 is the first-return map of that section to the darts that are not stubs.
- EdgeSeparatorsOfMinorSparseGraphs §§1.1, 3.1 and 3.4: minor-sparsity, rotation genus and sparse minors from rotation genus, for the comparisons of 4.3 and 4.4.
- Tau Ceti: the hypercube and its connectedness (5.1(a)); permutation triples with their Euler characteristic and genus, and orbit counts (PlanarMaps §1.8, 2.6, 4.4).

Not in this part, and left to the later parts of this roadmap, planned as roadmaps of their own: the certificate of panels at radius one, which applies 2.4 and 2.5 with schemes of names and sums, and the separators (NoPatchRuleByDiagonalizationPartIII); the uses of Layers 3–5 in the compression and phase arguments (NoPatchRuleByDiagonalizationPartIV, NoPatchRuleByDiagonalizationPartVII, NoPatchRuleByDiagonalizationPartVIII, NoPatchRuleByDiagonalizationPartIX and NoPatchRuleByDiagonalizationPartX).

Not proved and not used: a drawing of a disc with boundary t in a closed disc, meeting the boundary circle in the ends of the t_i in order; the converse of 4.4(b); any surface. Euler's formula for cellular drawings in compact surfaces with boundary, the Euler–Poincaré count for the cellular chains of a surface map, and the correspondence between rotation systems and drawings on closed surfaces are comparisons only: no statement here rests on them.

## Exact supplier contracts

### From Mathlib

- `List.sum`, `List.Nodup` and finite sums: areas, lists and total areas (Layer 1).
- `IsAddTorsionFree` (`Mathlib/Algebra/Group/Monoid.lean`): the torsion-free instance of 1.2(c).
- `LinearMap.finrank_range_add_finrank_ker` and `LinearMap.injective_iff_surjective_of_finrank_eq_finrank` (`Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean`), `Module.finrank_prod` and `Module.finrank_pi` (`Mathlib/LinearAlgebra/Dimension/Constructions.lean`): the dimension form of 2.2 and the counts of 2.3 and 2.5.
- `LinearMap.finrank_le_finrank_of_injective` (`Mathlib/LinearAlgebra/Dimension/StrongRankCondition.lean`): the injectivity count of 4.2.
- `Equiv.Perm`, `Equiv.Perm.SameCycle.setoid`, `Function.minimalPeriod`, `Function.Involutive.toPerm` and `finRotate`: run structures (2.4), the face permutation and the cycles of σ (2.3, 2.6).
- `SimpleGraph.Connected`: constancy along walks (5.1(a)).

### From Tau Ceti

- `SimpleGraph.hammingGraph`, `SimpleGraph.hypercube`, `SimpleGraph.hammingGraph_adj` and `SimpleGraph.hammingGraph_connected` (`TauCeti/Combinatorics/SimpleGraph/Hamming.lean`): the hypercube on `Fin L → Bool`, adjacency at Hamming distance 1 and connectedness for a nonempty alphabet (5.1(a)).
- `TauCeti.orbitCount` (`TauCeti/GroupTheory/Perm/OrbitCount/Basic.lean`): the number of cycles of a permutation, fixed points included (2.6, 4.4).
- Through the addition PlanarMaps §1.8: `TauCeti.PermutationTriple`, `TauCeti.PermutationTriple.ofTwo`, `TauCeti.PermutationTriple.IsConnected`, `TauCeti.PermutationTriple.eulerChar`, `TauCeti.PermutationTriple.genus`, `TauCeti.PermutationTriple.IsConnected.eulerChar_le_two`, `TauCeti.PermutationTriple.even_eulerChar`, `TauCeti.PermutationTriple.IsConnected.two_sub_two_mul_genus` (`TauCeti/Combinatorics/PermutationTriple/Basic.lean` and `EulerCharacteristic.lean`), and `TauCeti.orbitCount_conj`, `Equiv.Perm.orbitCount_inv` and `Equiv.orbitCount_permCongr`. The Euler characteristic of a triple counts the cycles of its three components, fixed points included, less the degree; connectedness asks at least one sheet.

### From TauCetiRoadmap.NoPatchRuleByDiagonalization

- §1.3: scales, processors and neighbours (5.1).
- §2.1: flows exposed on a list with values in ℚ or ℚ², disks and open lifts along any list of darts, panels with any number of terminals, and its statement (a), the boundary sums along distinct stubs, with its Checks on repeated and non-stub lists (1.2, 1.3, 2.1, 3.1, 3.3, 5.1, 5.2).
- §2.2(b): k-sparsity bounds the edges of the minor of blocks (4.3, comparison).
- §4.1: the classes (OL) and (SR) as named statements (3.2, 4.3).

### From TauCetiRoadmap.PlanarPricesInPositiveCharacteristic

- §2.2: limited maps, partitions into connected blocks, arcs and k-sparsity (Conventions, 4.1, 4.3), and its statements (a) and (b), including that a panel is limited by 0 (1.2(d), 3.2, 4.3).

### From TauCetiRoadmap.ArithmeticTensorPricesPartII

- §8.1: port maps, connectedness and the area identity along distinct stubs (Conventions, 1.2).

### From TauCetiRoadmap.PlanarMaps

- §§1.1 and 1.2: combinatorial maps, connectedness, Euler characteristic, genus and planarity (2.6, 4.4 and §1.8); §1.5: the cycle-space and face-boundary count over the field with two elements (2.2, comparison; 4.4).
- §1.8, at the end of Layer 1: maps with stubs, their triple, connectedness, Euler characteristic χ = V − E + F and genus; the stub deletion, with χ = χ(M°) + 2z and the dichotomy for connected maps with stubs (no edge and one vertex, or a connected stub deletion of the same Euler characteristic); χ = 2 exactly when there is no edge or the stub deletion is planar; and discs with a boundary (2.6, 4.4).

### From TauCetiRoadmap.EdgeSeparatorsOfMinorSparseGraphs

- §1.1: (c, k)-minor-sparsity and its labelled form (4.3, comparison).
- §§3.1 and 3.4: rotation systems and rotation genus, and (3, 2g)-minor-sparsity from rotation genus at most g (4.4, comparison).

### From TauCetiRoadmap.GraphSearchStructure

- §4.2: spanning trees of finite connected simple graphs (3.2, comparison).

### From TauCetiRoadmap.YoungIntegrationAndRoughPaths

- §3.1 and Layer 3 (Examples): signatures, Chen's identity for paths of finite p-variation with p < 2, and the signature form of the Lévy area (1.1, comparison).

## References

- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI, commit 25d68c0, 2026. Machine-written, unrefereed, Apache-2.0. Files of the folder NumberTheory/Transcendence/Tensor/Diagonal named per section: Map, Disk, DiskBasic, DiskEuler, DiskRouting, DiskWindow, DiskSpec, DiskCable, SeparatorSpec, Scale, Soup and DSLGrid.
