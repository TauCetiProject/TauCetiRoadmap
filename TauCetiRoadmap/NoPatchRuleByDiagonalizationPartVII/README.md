# Roadmap: no patch rule by diagonalization, part VII: projections, zippers and catalogs of records with sockets

**Summary.** The end goals this roadmap serves are statements made given named inputs: the two statements of DivisorClassesOnSurfacesOverFiniteFields, that for smooth projective schemes of dimension at most 2 over finite fields the classes of line bundles span the Frobenius-fixed part of ℓ-adic H²(1), and that for abelian varieties over global function fields Ш is finite and the rank and leading-coefficient formula holds; and the statements on zeros, rank and Ш of ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness. They are reached from the failure of the patch rule, the headline of NoPatchRuleByDiagonalization, the first two modulo a prime, through the planar input of PlanarPricesInPositiveCharacteristic, and the others in the dyadic reading, through ArithmeticTensorProductFormula; this seventh part supplies the calculus of records with sockets with which NoPatchRuleByDiagonalizationPartVIII writes one compression round of the diagonal argument.

A record carries a socket, an ordered pair of keys, at each of the four ports of a vertex; a finite multiset of records is balanced when it can be placed on a port map whose partner darts carry reverse sockets, and the configurations at x ∈ {0, 1}^b of a kit or a deck on b ≥ 1 terminals are its balanced multisets with exactly one root whose records at each terminal i carry the bit x_i. The headline theorems:

- *Unique lifts.* A projection of kits is a bijection of the configurations at x when every realised configuration below has exactly one lift realised by the same map. If it is one at every x and keeps weights, then for finitely many such pairs every sum Σ g(Σ_i cost(c_i))·Π_i weight(c_i) over the families of configurations, g any function of the total cost to a commutative ring, is kept, bundle values among them.
- *Factorisation.* If finitely many windows are glued along an involution ψ of their ports and the local rules at their vertices are small at width l, the closed partition function of the glued map is Σ_y Π_i Z_(W_i)(y_i), over the assignments y of a pair of numbers below 2^l to every port with y(ψ(p)) the swap of y(p). The same factorisation holds along any partition of the vertices of a port map, the messages on the darts that cross between blocks ranging over any finite set that contains every message the rules carry there; and the aggregate weight of a structural configuration of a deck is the closed partition function of each of its realisations.
- *The zipper.* For connected windows w_t with sockets at their ports, the balanced multisets of the records (t, v) under the zipper sockets are exactly the sums of whole windows whose port sockets are balanced.
- *Catalogs.* Every structural configuration of a cut deck is the sum of exactly one multiset of descriptors of its parts. For a catalog of alternative windows, each substituting for the window of its descriptor, the expanded deck is a deck, and its configurations over a structural configuration c correspond bijectively to the choices of one alternative for each part of c.

NoPatchRuleByDiagonalization supplies port maps, panels, cuts, local rules, sockets, kits and decks; NoPatchRuleByDiagonalizationPartII renaming, windows, glued maps and the theorem that substitution keeps panels; PlanarPricesInPositiveCharacteristic the classes of open lifts and sparse minors; NoPatchRuleByDiagonalizationPartVIII applies this part to one compression round.

Below, Layers 0–4 treat multisets, renaming, configurations, projections, refinements and decks; Layers 5–8 glued windows, the zipper, factorisation and counts; Layers 9–13 cut decks, descriptors, exhibits, catalogs and choices.

## Conventions

- **Records and sockets.** As in NoPatchRuleByDiagonalization §3.3, a socket over a set K of keys is an ordered pair (k, k′) ∈ K × K and its reverse is (k′, k). A set X of records with sockets gives every record r and port i ∈ {0, 1, 2, 3} a socket sock(r, i). For a finite set V and f : V → X the dart (v, i) carries sock(f(v), i), and a port map G on V *realises* f when the partner of every dart carries the reverse of the socket at that dart; so a stub carries a socket with two equal keys. A finite multiset of records is *balanced* when the multiset of all its sockets is unchanged by reversing each. Witness (NoPatchRuleByDiagonalization §3.3, Checks): one record with the sockets (a, b), (b, a), (c, c), (d, d), a ≠ b and c ≠ d, at one vertex, is realised by exactly one port map, the one pairing the ports 0 and 1 and fixing 2 and 3; with (c, c) at both ports 2 and 3 it is realised by two.
- **Multisets of values.** For f : V → X with V finite, ⟦f⟧ is the multiset of its values, Mathlib's `Multiset.map f Finset.univ.val`; for a map p and a multiset m, p(m) is the image multiset; for a finite multiset P of multisets, ΣP is their sum; #m is the number of elements of m counted with multiplicity.
- **Kits and decks.** Kits, kits with heat and decks on b ≥ 1 terminals over a set Δ, their assembly condition, full kits, configurations at x ∈ {0, 1}^b, their costs in ℤ^Δ and weights, cost gates, the coefficients κ_φ(j, c) of a reading φ and bundle values are those of NoPatchRuleByDiagonalization §§3.3 and 3.4. An unweighted kit (1.1) is the data of a kit with heat without its weights. The *roots* of a multiset of records are its records at the terminal 0, counted with multiplicity. Windows (0.3) have any number b ∈ ℕ of terminals, and the statements of Layers 0 and 5–7 that involve no kit and no deck allow every b.
- **Readings.** A reading of NoPatchRuleByDiagonalization §1.1 enters only through κ_φ, in 3.1 and 4.3, and both also hold with any function of the total cost in place of κ_φ(j, ·). Every other statement holds once for both readings.
- **Maps.** Port maps, their darts V × {0, 1, 2, 3}, partners, stubs and connectedness are those of the opening of NoPatchRuleByDiagonalization Layer 2, on finite vertex sets; only the glued maps of infinite families of windows (0.3, 5.3(i), 10.2(a)–(b)) are port maps on infinite sets, those of the Conventions of NoPatchRuleByDiagonalizationPartII, read in 0.3; flows exposed on a list of darts, disks and open lifts along a list, and panels with b terminals for every b ∈ ℕ are those of NoPatchRuleByDiagonalization §2.1. The map induced on a set of vertices (the darts whose partner leaves the set become stubs), partitions into connected blocks, k-sparseness and the crossing number are those of PlanarPricesInPositiveCharacteristic §2.2. Cuts of shrink a and block size K for given names, for all a, K ∈ ℕ, are those of NoPatchRuleByDiagonalization §2.3. Local rules, their messages (pairs of natural numbers), smallness at a width and partition functions with legs are those of NoPatchRuleByDiagonalization §3.2; the swap of a message (h, h′) is (h′, h).
- **Classes.** (OL) and (SR) are the named statements of NoPatchRuleByDiagonalization §4.1, which are PlanarPricesInPositiveCharacteristic §2.2(a) and (b); their complete routes are written in NoPatchRuleByDiagonalizationPartII §§3.2 and 4.3. A statement "given (OL)" or "given (SR)" takes the class as a hypothesis; the unconditional forms beside them (10.1(b), 11.1(b), 11.3(b)) cite PlanarPricesInPositiveCharacteristic §2.2. No input of NoPatchRuleByDiagonalization §4.3 is proved here.
- **Numbering.** Section N.m of Layer N, for N = 1, …, 13, is the clause §N(x) of the numbering by paragraphs and letters of the text this roadmap was written from, x being the m-th letter: §2(d) is 2.4, §8(b)(iii) is 8.2(iii), §11(d) is 11.4. Section 7.4 has no letter. Layer 0 holds the facts (M1)–(M6) on multisets, cited under these labels, and the windows.
- **Reading the library.** OAI26lib is the formal library of the repository openai/math at commit 25d68c0, and D is its folder lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal. It is machine-written and unrefereed, read as text and cited by file and declaration. A Locator line names the declarations that prove the statement of its section there, one declaration for both readings, and says which part of the statement, if any, the library does not state and is written here; "Route detail: in full" says that the route written in the section is complete from Mathlib, the cited roadmaps and earlier sections. The library calls unweighted kits knits and configurations valid multisets; those names appear only in locators.
- **Formal statements.** `Suggested.lean` states, against the pinned Mathlib and in the namespace of this roadmap, the headline theorems 2.4, 3.1(a), 4.2(b), 6.1 with 6.2(a), 7.2, 7.4, 10.1(b) with 10.3, 12.3 (the assembly condition) and 13.1, with the definitions they need. A roadmap file imports no other, so port maps, flows, areas, disks, open lifts, panels, cuts, local rules, partition functions, sockets, balance, realisation and the assembly condition (NoPatchRuleByDiagonalization §§2.1, 2.3, 3.2 and 3.3), partitions into connected blocks, arcs and sparseness (PlanarPricesInPositiveCharacteristic §2.2), and windows, substitution and glued maps (NoPatchRuleByDiagonalizationPartII §3.3) are restated there as those sections define them. A window there has the vertex set {0, …, n − 1} with n ≥ 1, which loses nothing as every notion here is carried along bijections (0.2); the glued map is given by a property that determines it; a configuration is a multiset with a property, so the bijections of 2.4 and 13.1 are stated as unique existence and as a bijection onto a set; the layouts of the descriptors are a datum, a layout choice (9.2), over which exhibits, alternatives and catalogs are taken, and no datum is left as `sorry`. Each section below names its declarations in a sentence "Lean: …". The other statements are not stated there: they are the facts on multisets and the API of the layers, regroupings of finite sums (4.3), compositions of stated theorems (7.3, 11.4, 13.2) and the Checks.

## Layer 0: Multisets of values, renaming and glued windows

This layer fixes the facts on multisets of values of functions on finite sets that the later layers use without comment, and reads realisations on the renamed maps and on the glued maps of windows of NoPatchRuleByDiagonalizationPartII.

### 0.1 Multisets of values of functions on finite sets

Let V and W be finite sets and X, Y and K sets. Prove:

- (M1) Every finite multiset m over X is ⟦f⟧ for some f on a finite set: this is Mathlib's `Multiset.map_univ_coe`, the finite set being the elements of m counted with multiplicity.
- (M2) For f : V → X and g : W → X, ⟦f⟧ = ⟦g⟧ if and only if g = f ∘ e for some bijection e : W → V: this is Tau Ceti's `Function.exists_equiv_of_occCount_eq` (finite families whose values occur equally often differ by a bijection of their index sets) read through `Function.occCount_eq_count_map_univ` (the number of indices at which f takes the value x is the multiplicity of x in ⟦f⟧), with Tau Ceti's `Multiset.map_univ_val_eq_of_equiv` for the converse.
- (M3) For p : Y → X, a multiset m over Y and f : V → X with p(m) = ⟦f⟧, there is g : V → Y with ⟦g⟧ = m and p ∘ g = f.
- (M4) If f : V → X is injective and g, g′ : V → Y satisfy p ∘ g = p ∘ g′ = f and ⟦g⟧ = ⟦g′⟧, then g = g′.
- (M5) For a finite family of finite sets V_i (i ∈ I) and f on their disjoint union, ⟦f⟧ = Σ_i ⟦f restricted to V_i⟧. Also #⟦f⟧ = #V, the multiplicity of x in ⟦f⟧ is the number of elements of f⁻¹(x), and ⟦f⟧ has no repeated element if and only if f is injective: this last claim is Mathlib's `Fintype.nodup_map_univ_iff_injective`.
- (M6) *Involutions on a finite index set.* For a finite set P and s : P → K × K, the multiset ⟦s⟧ of sockets is balanced (unchanged by reversing each socket) if and only if some involution ψ of P has s(ψ(p)) equal to the reverse of s(p) for every p ∈ P. This is the route of NoPatchRuleByDiagonalization §3.3(a)(i) on an arbitrary finite index set in place of the darts of a map.

Locator: OAI26lib, D/GrammarSocket.lean (Multiset.tab, tab_eq_iff, exists_tab, exists_tab_of_map_eq, tab_ext, tab_sigma, card_tab, count_tab, nodup_tab, tab_involutive, inBal_tab).

*Needs:* Mathlib `Multiset.map_univ_coe`, `Multiset.count_map`, `Fintype.nodup_map_univ_iff_injective`, `Equiv.ofFiberEquiv`, `Equiv.sigmaFiberEquiv`, `Fintype.sum_sigma`; Tau Ceti `Function.exists_equiv_of_occCount_eq`, `Function.occCount_eq_count_map_univ`, `Multiset.map_univ_val_eq_of_equiv`.

Route: (M2) if ⟦f⟧ = ⟦g⟧, the fibres f⁻¹(x) and g⁻¹(x) have the same number of elements for every x (`Function.occCount_eq_count_map_univ`), and `Function.exists_equiv_of_occCount_eq` assembles bijections between them into e; conversely, reindexing along e keeps the multiset of values (`Multiset.map_univ_val_eq_of_equiv`). (M3) Write m = ⟦g₀⟧ on a finite set W₀ (M1); then ⟦p ∘ g₀⟧ = ⟦f⟧, so (M2) gives a bijection e : V → W₀ with f = p ∘ g₀ ∘ e, and g = g₀ ∘ e works. (M4) (M2) gives a bijection e of V with g = g′ ∘ e; then f = p ∘ g = f ∘ e, so e is the identity, f being injective. (M5) A finite sum over a disjoint union is the sum of the sums over the pieces (`Fintype.sum_sigma`); the multiplicity is `Multiset.count_map`; the last claim is `Fintype.nodup_map_univ_iff_injective`. (M6) If ⟦s⟧ is balanced, for every socket σ the indices carrying σ and those carrying its reverse are equally many (M5); number both sets and send the j-th index carrying σ to the j-th one carrying its reverse, and back; these bijections of fibres assemble to ψ (`Equiv.ofFiberEquiv`). This is an involution, which fixes exactly the indices whose socket is its own reverse. Conversely, such an involution reindexes ⟦s⟧ onto the multiset of the reverses (M2).

Route detail: in full.

**Checks.**

- *The direction of e in (M2).* For f on V = {a, b} with f(a) = x, f(b) = y and g on W = {1, 2} with g(1) = y, g(2) = x, ⟦f⟧ = ⟦g⟧ = {x, y}, and the bijection is e : W → V with e(1) = b, e(2) = a, so that g = f ∘ e.
- *Injectivity in (M4).* With V = {1, 2}, f and p constant and Y = {y₁, y₂}, the maps g = (y₁, y₂) and g′ = (y₂, y₁) have p ∘ g = p ∘ g′ = f and ⟦g⟧ = ⟦g′⟧ = {y₁, y₂}, but g ≠ g′.
- *(M6) with a self-reverse socket.* For P = {1, 2, 3} and s = ((a, b), (b, a), (c, c)) with a ≠ b, ⟦s⟧ is balanced and exactly one involution works: it exchanges 1 and 2 and fixes 3. For s = ((a, b), (b, a), (a, b)), (a, b) occurs twice and (b, a) once, ⟦s⟧ is not balanced, and no involution works, since the indices paired with 1 and with 3 would both be 2.

### 0.2 Renaming port maps

For a port map G on V and a bijection e : W → V, the *renamed map* G^e on W pairs (w, i) with (w′, i′) exactly when G pairs (e(w), i) with (e(w′), i′): e acts on the vertex of a dart and keeps its port. This is the renamed map of NoPatchRuleByDiagonalizationPartII §1.3 along the bijection e⁻¹ : V → W, and that section carries flows exposed on a list of darts, with their total areas, connectedness, disks, open lifts and panels with any number of terminals between G and G^e, the list and the terminals being read through e.

Prove: for sockets s on the darts of G, G realises s if and only if G^e realises (w, i) ↦ s(e(w), i). In particular G realises records f : V → X if and only if G^e realises f ∘ e.

Locator: OAI26lib, D/Map.lean (Map.rename, rename_flip) and D/GrammarSocket.lean (Map.Match.rename).

*Needs:* NoPatchRuleByDiagonalization §3.3; NoPatchRuleByDiagonalizationPartII §1.3.

Route: realisation is read dart by dart: the partner of (w, i) in G^e is (e⁻¹(v′), i′), where (v′, i′) is the partner of (e(w), i) in G, and the socket s(e(e⁻¹(v′)), i′) = s(v′, i′) sits there. So G^e realises the renamed sockets exactly when G realises s; renaming G^e back along e⁻¹ gives G, which is the converse in the form of the library.

Route detail: in full.

**Checks.**

- *Ports are kept.* For G on {u, v} pairing (u, 1) with (v, 3), and e : {1, 2} → {u, v} with e(1) = v and e(2) = u, the renamed map pairs (2, 1) with (1, 3). The superscript names the bijection W → V: G^e is the renamed map of NoPatchRuleByDiagonalizationPartII §1.3 along e⁻¹ : {u, v} → {1, 2}, and renaming G^e along e : {1, 2} → {u, v} in that sense gives back G, which pairs (e(2), 1) = (u, 1) with (e(1), 3) = (v, 3).

### 0.3 Windows and glued maps

Port maps on a set S, finite or not, with their partners, stubs and connectedness (any two elements of S joined by a finite chain of elements, each holding a dart whose partner lies at the next), are those of the Conventions of NoPatchRuleByDiagonalizationPartII; on a finite set S they are the port maps of the opening of NoPatchRuleByDiagonalization Layer 2, with the same connectedness. Windows with b terminals and k ports, for b, k ∈ ℕ, the relation "W′ substitutes for W", and the glued map of windows W_i (i ∈ I), I any set, along an involution ψ of the set {(i, j) : i ∈ I, j < k_i} of ports of the family, fixed points allowed, are those of NoPatchRuleByDiagonalizationPartII §3.3. So a window is a nonempty finite set V with a connected port map W, k distinct stubs s_0, …, s_(k−1) of W, its *ports* in this order, and a map terminal : V → {none, 0, …, b − 1} such that at every vertex v with a terminal the dart (v, 0) is a stub of W and not a port; it is not asked to carry each terminal once. The glued map is the join of NoPatchRuleByDiagonalizationPartII §1.3 along the ports: the port map on the disjoint union of the vertex sets in which the partner of the port s_j of W_i is the port s_(j′) of W_(i′), where ψ(i, j) = (i′, j′), and the partner of every other dart of W_i is its partner in W_i; every vertex keeps its terminal. The disjoint union is finite exactly when I is, the windows being nonempty and finite, and then the glued map is a port map of NoPatchRuleByDiagonalization Layer 2. By NoPatchRuleByDiagonalizationPartII §1.3(b) and (c), the glued map is connected if and only if any two indices are joined by a finite chain of indices in which consecutive ones have ports paired by ψ, and for finite I the total area of a function on its darts is the sum over i of the total areas of its restrictions to the darts of the W_i.

Define: a port map on a set S realises sockets at its darts, or records on S, as in the Conventions, dart by dart: the partner of every dart carries the reverse of the socket at that dart. On a finite set S this is the realisation of NoPatchRuleByDiagonalization §3.3.

Prove, for the glued map of windows W_i (i ∈ I) along ψ: the partner of a dart of W_i that is not a port lies in W_i and is not a port; and at a vertex with a terminal, the dart (v, 0) is a stub of the glued map.

Locator: OAI26lib, D/Map.lean (Map) and D/DiskWindow.lean (Window, glue, terminals, flip_stub, flip_other, flip_term). Lean: `PortMap` with `PortMap.Connected` and `PortMap.Realises`; windows as `Window`, on the vertex set {0, …, n − 1}; the darts at the ports of a family as `familyPort`; and the glued map as the property `IsGluedMap`, which determines it.

*Needs:* NoPatchRuleByDiagonalization §3.3; NoPatchRuleByDiagonalizationPartII §§1.3 and 3.3.

Route: a dart d of W_i that is not a port has as partner its partner d′ in W_i; if d′ were a port, it would be a stub of W_i, so d = d′ would be a port. The dart (v, 0) of a terminal vertex is a stub of W_i that is not a port, so the glued map keeps it a stub.

Route detail: in full.

**Checks.**

- *One window without ports.* The glued map of one window with no ports is the window itself.
- *Nonempty windows.* If a family could contain a window with no vertex and no port, the glued map of it and a connected window would be connected while the two indices are joined by no chain; windows are nonempty, which the connectedness criterion of NoPatchRuleByDiagonalizationPartII §1.3(b) uses.
- *A fixed port.* A port fixed by ψ stays a stub of the glued map.
- *An infinite family.* For I = ℕ, every W_i the window on one vertex with four stubs, no terminal and no port, and ψ the empty involution, the glued map fixes every dart of a countably infinite set of vertices: a port map on that set, and no port map of NoPatchRuleByDiagonalization Layer 2. It is not connected, no finite chain joining the vertices of the indices 0 and 1, and no chain of indices joins 0 and 1, as the connectedness criterion says.

### Examples

The two presentations of {x, y} and the direction of e; the two lifts of a constant map; the multisets of three sockets with and without balance; the two-vertex map renamed; a window glued alone; an infinite family of one-vertex windows.

### Dependencies

0.1 uses Mathlib. 0.2 uses NoPatchRuleByDiagonalization §3.3 and NoPatchRuleByDiagonalizationPartII §1.3. 0.3 uses NoPatchRuleByDiagonalization §3.3 and NoPatchRuleByDiagonalizationPartII §§1.3 and 3.3.

## Layer 1: Configurations of unweighted kits

This layer names the data that projections compare, kits without their weights, and records three facts on their configurations: every realisation of a configuration is a panel with distinct sockets, a panel has one root, and a nonzero balanced multiset with at most one root is a configuration at exactly one input.

### 1.1 Unweighted kits and the realisations of a configuration

Define an *unweighted kit* on b ≥ 1 terminals over a set Δ: the data of a kit with heat of NoPatchRuleByDiagonalization §3.3 without its weights, that is a set of keys and a finite set of records, each carrying no terminal or a terminal in {0, …, b − 1}, a bit, charges in ℤ^Δ, a heat in ℕ and a socket at each port, subject to the assembly condition of that section. Its configurations at x ∈ {0, 1}^b and their costs are those of NoPatchRuleByDiagonalization §3.4, which do not involve weights. A kit with heat is an unweighted kit with a weight in {−1, 0, 1} at each record, and a deck is an unweighted kit with a local rule at each record whose weights lie in {−1, 0, 1}; the configurations of the unweighted kit of a deck are its *structural configurations*. Giving every record the weight 1 makes an unweighted kit a kit with the same configurations. For q ∈ ℕ the *mass* of a finite multiset m of records is μ_q(m) = Σ_(r∈m) q^heat(r), with 0⁰ = 1.

Prove, for m = ⟦f⟧ with f : V → records and V finite: if m is a configuration at x, then V is nonempty, some port map on V realises f, and every port map on V realising f is a panel with b terminals for terminal ∘ f and carries distinct sockets at distinct darts. Moreover f is injective, m has no repeated record, and an unweighted kit with n records has at most 2^n configurations at each x: this is the statement of NoPatchRuleByDiagonalization §3.4 for the kit with every weight 1, together with (M5).

Locator: OAI26lib, D/GrammarKnit.lean (Knit, Knit.roots, Knit.Valid, Knit.Cfg, Knit.cost, Valid.nonempty, Valid.exists_match, Valid.sound, Valid.sock_inj, Valid.inj, Valid.nodup, the instance Fintype (Knit.Cfg x)) and D/GrammarProject.lean (Knit.mass); the library proves that the configurations at each x form a finite set, and the bound 2^n is the statement of NoPatchRuleByDiagonalization §3.4 named above. Lean: `UnweightedKit` with `UnweightedKit.Config` and `UnweightedKit.cost`, on the configurations `IsConfig` and the assembly condition `AssemblyCondition` of records with terminals, bits and sockets; `sockets` and `Balanced`; panels as `PortMap.IsPanel`, with `PortMap.IsFlow`, `wedge`, `area`, `totalArea` and `PortMap.IsDisk`; kits with heat as `KitWithHeat` and decks as `Deck`. The type of records carries no finiteness, which the statements that need it assume.

*Needs:* 0.1; NoPatchRuleByDiagonalization §2.1; NoPatchRuleByDiagonalization §3.3; NoPatchRuleByDiagonalization §3.4.

Route: m has exactly one root, so V is nonempty; m is balanced, so some port map realises f (NoPatchRuleByDiagonalization §3.3(a)(i)); every realisation places at least one record and exactly one root, so the assembly condition makes it a panel with distinct sockets at distinct darts. The rest is NoPatchRuleByDiagonalization §3.4, whose route shows that f(v) = f(w) puts one socket at the darts (v, 0) and (w, 0); (M5) turns "no repeated record" into "f is injective".

Route detail: in full.

**Checks.**

- *The one-record kit.* Take b = 1, Δ empty and one record r with the terminal 0, the bit 1, heat 0 and the sockets (0, 0), (1, 1), (2, 2), (3, 3) at the ports 0, 1, 2, 3. A placement of at least one record with at most one root is r at one vertex; its four sockets are distinct and their own reverses, so the only realisation fixes all four darts, and it is a panel with one terminal, the flows exposed on ((v, 0)) vanishing. So this is an unweighted kit, and {r} is its configuration at x = 1 and at no other x.
- *Two roots.* {r, r} is balanced and is realised by the map on two vertices with only stubs, which is not connected and has two darts carrying (0, 0): neither conclusion holds without exactly one root.
- *Mass.* μ_1(m) = #m, and μ_0(m) counts the records of heat 0, as 0⁰ = 1; reading 0⁰ as 0 would make μ_0 vanish.

### 1.2 A panel has one root

Prove: for f : V → records with V finite, if some port map on V is a panel with b terminals for terminal ∘ f, then ⟦f⟧ has exactly one root.

Locator: OAI26lib, D/GrammarKnit.lean (roots_eq_of_panel).

*Needs:* 0.1, 1.1; NoPatchRuleByDiagonalization §2.1.

Route: a panel carries the terminal 0 at exactly one vertex (NoPatchRuleByDiagonalization §2.1), and the roots of ⟦f⟧ are counted with (M5).

Route detail: in full.

### 1.3 Balanced multisets with at most one root

Prove: a nonzero balanced finite multiset of records with at most one root is a configuration at exactly one x ∈ {0, 1}^b.

Locator: OAI26lib, D/GrammarKnit.lean (existsUnique_valid).

*Needs:* 0.1, 1.2; NoPatchRuleByDiagonalization §3.3.

Route: write m = ⟦f⟧ on a finite set V (M1), nonempty as m ≠ 0, and realise f by a port map G (NoPatchRuleByDiagonalization §3.3(a)(i)). The assembly condition makes G a panel, with the terminal i at one vertex r_i; then m has exactly one root (1.2), its records at the terminal i are the single record f(r_i), and m is a configuration exactly at the x with x_i = bit(f(r_i)) for every i.

Route detail: in full.

**Checks.**

- *Nonzero is needed.* The empty multiset is balanced and has no root, but it is a configuration at no x.
- *The one-record kit.* {r} is balanced with one root, and x = 1 is forced by the bit of r.

### Examples

The one-record kit and its only configuration; the balanced multiset {r, r} with two roots; masses at q = 0 and q = 1; the empty multiset.

### Dependencies

1.1 uses 0.1, NoPatchRuleByDiagonalization §2.1, NoPatchRuleByDiagonalization §3.3 and NoPatchRuleByDiagonalization §3.4. 1.2 uses 0.1, 1.1 and NoPatchRuleByDiagonalization §2.1. 1.3 uses 0.1, 1.2 and NoPatchRuleByDiagonalization §3.3.

## Layer 2: Projections

This layer compares the configurations of two unweighted kits through a map of records that forgets information, and gives a criterion by unique lifts for that map to be a bijection of configurations.

### 2.1 Projections of unweighted kits

Define, for unweighted kits U and L on b terminals over Δ: a *projection* π : U → L is a map from the records of U to those of L that keeps terminals, bits, charges and heats and is *compatible*: whenever the socket of r at the port i is the reverse of the socket of r′ at the port i′ in U (r = r′ and i = i′ allowed), the socket of π(r) at i is the reverse of that of π(r′) at i′ in L.

Prove the following API.

- The identity map of the records of an unweighted kit is a projection of the kit to itself, and the composite of two projections is a projection.

A projection need not be injective or onto, and distinct sockets may go to equal ones.

Locator: OAI26lib, D/GrammarProject.lean (Knit.Proj); the library states the definition, and the API is written here. Lean: `UnweightedKit.Proj`.

*Needs:* 1.1.

Route detail: in full; the API is read off the definition, compatibility of a composite being that of each factor in turn.

**Checks.**

- *Compatibility is a condition.* Let U have one record u with the terminal 0, the bit 1, heat 0 and the sockets (7, 7), (5, 6), (6, 5), (8, 8): its only realisation fixes the ports 0 and 3 and pairs 1 with 2, a panel with one terminal (a flow exposed on ((v, 0)) is 0, a, −a, 0, of total area wedge(a, −a) = 0), so U is an unweighted kit with the configuration {u} at x = 1. The map u ↦ r to the one-record kit of 1.1 keeps terminal, bit, charges and heat, but it is not compatible: (5, 6) and (6, 5) are reverses, while (1, 1) and (2, 2) are not. The realisation of {u} does not realise {r}.

### 2.2 Configurations through a projection

Prove, for a projection π : U → L:

- (a) A port map realising f : V → records of U realises π ∘ f; hence π maps balanced multisets to balanced multisets.
- (b) π keeps costs, masses, roots and the bits of the records at each terminal: cost(π(m)) = cost(m), μ_q(π(m)) = μ_q(m), and π(m) has as many roots as m.
- (c) A finite multiset m of records of U is a configuration of U at x if and only if m is balanced and π(m) is a configuration of L at x. So π induces a map π_* from the configurations of U at x to those of L at x.

Locator: OAI26lib, D/GrammarProject.lean (Proj.matches_of, Proj.bal_of, Proj.cost_map, Proj.mass_map, Proj.roots_map, Proj.exposes_map, Proj.valid_iff, Proj.cfg).

*Needs:* 0.1, 1.1, 2.1; NoPatchRuleByDiagonalization §3.3.

Route: (a) compatibility acts dart by dart; balance is realisability (NoPatchRuleByDiagonalization §3.3(a)(i), with (M1)). (b) terminals, bits, charges and heats are kept record by record. (c) roots and the bits at terminals are kept, and π(m) is balanced when m is.

Route detail: in full.

### 2.3 Fibres over one realisation

Prove: let c = ⟦f⟧ be a configuration of L at x, with f : V → records of L and V finite, and G a port map realising f. Then g ↦ ⟦g⟧ is a bijection from the maps g : V → records of U with π ∘ g = f that G realises onto the configurations u of U at x with π_*(u) = c.

Locator: OAI26lib, D/GrammarProject.lean (Proj.equiv_fiber).

*Needs:* 0.1, 1.1, 2.2; NoPatchRuleByDiagonalization §3.3.

Route: let π ∘ g = f. If ⟦g⟧ is a configuration, some H realises g, hence f (2.2(a)); f carries distinct sockets at distinct darts (1.1), so H = G (NoPatchRuleByDiagonalization §3.3(a)(ii)), and G realises g. Conversely, if G realises g, ⟦g⟧ is balanced and π(⟦g⟧) = c, so ⟦g⟧ is a configuration (2.2(c)). The map is injective because f is (1.1), by (M4), and onto because π(u) = ⟦f⟧ gives g with ⟦g⟧ = u and π ∘ g = f (M3), which G realises by the first step.

Route detail: in full.

### 2.4 The unique-lift criterion

Prove: fix x ∈ {0, 1}^b. Suppose that for every finite set W, every port map G on W and every f : W → records of L such that ⟦f⟧ is a configuration of L at x and G realises f, exactly one g : W → records of U with π ∘ g = f is realised by G. Then π_* is a bijection at x.

Locator: OAI26lib, D/GrammarProject.lean (Proj.bijective_cfg). Lean: `UnweightedKit.Proj.existsUnique_config_map_eq`, in the form: every configuration of L at x is π(u) for exactly one configuration u of U at x, which is the bijectivity of π_* by 2.2(c).

*Needs:* 0.1, 1.1, 2.3.

Route: write a configuration c of L at x as ⟦f⟧ (M1) and realise it (1.1); by 2.3 the fibre of π_* over c is in bijection with a set of one element.

Route detail: in full.

**Checks.**

- *Two lifts.* Give the record r of the one-record kit of 1.1 a local rule with two states, each with the message (0, 0) at every port: a deck L, with full kit L⁺ (NoPatchRuleByDiagonalization §3.3). The realisation of {r} on one vertex with four stubs has two lifts, (r, first state) and (r, second state), both realised, and forgetting the state sends both configurations of L⁺ at x = 1 to {r}: π_* is onto and not injective, as the hypothesis fails.

### Examples

An incompatible map between two one-record kits; the two lifts of a configuration with a two-state rule.

### Dependencies

2.1 uses 1.1. 2.2 uses 0.1, 1.1, 2.1 and NoPatchRuleByDiagonalization §3.3. 2.3 uses 0.1, 1.1, 2.2 and NoPatchRuleByDiagonalization §3.3. 2.4 uses 0.1, 1.1 and 2.3.

## Layer 3: Refinements, recoding and trimming

This layer defines the projections that keep bundle values, shows that recoding the keys of sockets by small numbers keeps every realisation, and trims the keys of a kit to those it uses.

### 3.1 Refinements keep bundle values

Define: a kit with heat U *refines* a kit with heat L, both on b terminals over Δ, by a projection π of their unweighted kits that keeps weights and for which π_* is a bijection at every x ∈ {0, 1}^b.

Prove: let I be finite and, for every i ∈ I, U_i refine L_i, both on b_i terminals over Δ, and x_i ∈ {0, 1}^(b_i).

- (a) For every commutative ring R and every function g : ℤ^Δ → R, the sum Σ g(Σ_i cost(c_i))·Π_i weight(c_i) over the families (c_i) of configurations c_i of U_i at x_i equals the same sum over the families of configurations of L_i at x_i.
- (b) In particular, for every cost gate C on Δ and j ∈ ℤ, the bundle values of (U_i) and of (L_i) at (x_i) and j agree, in either reading: this is (a) with g = κ_φ(j, ·) (NoPatchRuleByDiagonalization §3.4).

Locator: OAI26lib, D/GrammarProject.lean (Kit.Refines, Refines.weight_map, Refines.value), with D/GrammarKnit.lean (bundleValue); the library states (b), and (a) is written here, by the same route. Lean: `KitWithHeat.Refines`, with the bijectivity of π_* written as in 2.4, and (a) as `KitWithHeat.finsum_eq_of_refines`; (b) is (a) with g = κ_φ(j, ·) and is not stated there.

*Needs:* 2.2; NoPatchRuleByDiagonalization §3.4; Mathlib `Fintype.sum_equiv`.

Route: the product of the bijections (π_i)_* reindexes the finite sum (`Fintype.sum_equiv`); each π_i keeps costs (2.2(b)) and weights, so the terms agree one by one. The sums are finite by NoPatchRuleByDiagonalization §3.4.

Route detail: in full.

**Checks.**

- *Bijectivity is needed.* In the two-lift Check of 2.4 give both states the weight 1, and let L be the one-record kit with the weight 1. Forgetting the state is a projection that keeps weights, but with g ≡ 1 the sum is 2 over the full kit and 1 over L.

### 3.2 Matching patterns and recoding

Define: two socket assignments s and t on a set D of slots, with keys in any two sets, have the *same matching pattern* when, for all d, d′ ∈ D, s(d) is the reverse of s(d′) exactly when t(d) is the reverse of t(d′). For records X the slots are the pairs (r, i), r ∈ X and i a port.

Prove:

- (a) If s and t on the slots of X have the same matching pattern, a port map realises f : V → X for s if and only if it realises f for t.
- (b) *Recoding on slots.* For a finite set D, s : D → K × K and D_P ⊆ D, there is t : D → ℕ × ℕ with the same matching pattern, every key of t below 2·#D + 2·#D_P (so below 4·#D), and every key of t at a slot of D_P below 2·#D_P.
- (c) *Four ports.* For a finite set X of records, any socket assignment s on X and any predicate P on X, there is t with keys in ℕ and the same matching pattern, every key below 16·#X, and every key of a record satisfying P below 8·#{r ∈ X : P(r)}.

Locator: OAI26lib, D/GrammarProject.lean (code_one, code_two, SameMatches, Socket.recode, SameMatches.match_iff). The library states (a) and (c); (b) is written here, and the library's private lemmas code_one and code_two, which number the values of maps on finite sets, are its route.

*Needs:* NoPatchRuleByDiagonalization §3.3.

Route: (a) realisation is a condition on reverses, dart by dart. (b) At most 2·#D_P keys occur at the slots of D_P; number them injectively below 2·#D_P. Number all occurring keys injectively below 2·#D, and give each occurring key that does not occur at D_P its number plus 2·#D_P. This code is injective on the occurring keys and below 2·#D + 2·#D_P; t applies it to both keys of each socket, so t(d) is the reverse of t(d′) exactly when s(d) is the reverse of s(d′). (c) is (b) with D the slots of X and D_P those of the records satisfying P: 2·4#X + 2·4#P ≤ 16·#X.

Route detail: in full.

**Checks.**

- *Random systems.* On 2,000 random socket systems with at most four records and at most six keys, the code of the route keeps the matching pattern and meets the bounds 2·#D + 2·#D_P, 16·#X and 8·#P (computed).
- *The code on eight keys.* For one record with the sockets (0, 1), (2, 3), (4, 5), (6, 7) at its ports and P true, the code of the route is injective on the eight occurring keys, so it uses eight codes, all below 8 = 8·#P: they are 0, …, 7, so no smaller bound holds for an injective code. The bound is one of the injective construction, not of the matching pattern: no socket here is the reverse of another or of itself, and the socket (0, 1) at all four ports has the same matching pattern with the two keys 0 and 1.
- *Injectivity on keys is needed.* The record with the sockets (a, b), (b, a), (c, c), (d, d), c ≠ d, recoded by a map sending c and d to one number, gets equal self-reverse sockets at the ports 2 and 3, and the map pairing these ports now realises it too: the matching pattern has changed.

### 3.3 Trimming

Define: the *trimmed kit* of a kit with heat U keeps its records, terminals, bits, charges, heats, weights and sockets, and takes as keys only those occurring in some socket.

Prove: the trimmed kit has at most 8·#records keys, two for each slot; it has the matching pattern of U and the assembly condition, so it is a kit with heat; and it refines U by the identity of records.

Locator: OAI26lib, D/GrammarProject.lean (Kit.trim, card_trim_key, same_trim, trimRefines).

*Needs:* 2.4, 3.1, 3.2.

Route: four ports with two keys each give at most 8·#records occurring keys. The sockets are unchanged, so realisations, the assembly condition and configurations are the same (3.2(a)); for the identity, every realised f has the unique lift g = f, and 2.4 applies.

Route detail: in full.

**Checks.**

- *Infinitely many keys.* The one-record kit of 1.1 with ℕ as its set of keys has a trimmed kit with the four keys 0, 1, 2, 3, within the bound 8.

### Examples

Two lifts that make sums differ; random recodings; the injective code on eight keys, against two keys for the same matching pattern; a recoding that merges two keys; trimming ℕ to four keys.

### Dependencies

3.1 uses 2.2, NoPatchRuleByDiagonalization §3.4 and Mathlib. 3.2 uses NoPatchRuleByDiagonalization §3.3. 3.3 uses 2.4, 3.1 and 3.2.

## Layer 4: Decks and aggregate weights

This layer projects the full kit of a deck to its structural records, identifies the aggregate weight of a structural configuration with a closed partition function, and regroups bundle values over structural configurations.

### 4.1 The full kit over its deck

For a deck L, its full kit L⁺ (NoPatchRuleByDiagonalization §3.3) has the records (r, y), y a state of the rule of r, and at the port i the socket ((k, h), (k′, h′)) made of the socket (k, k′) of r and the message (h, h′) of y at i.

Prove:

- (a) Forgetting the state, (r, y) ↦ r, is a projection of the unweighted kit of L⁺ to that of L.
- (b) A port map realises f : V → records of L⁺ if and only if it realises the first components and the messages of the states match at every dart: the message at the partner of d is the swap of the message at d, stubs included.

Locator: OAI26lib, D/GrammarProject.lean (Socket.pair, Socket.pair_swap, Deck, Deck.full, Deck.proj, Deck.match_full). Lean: the sockets of the full kit as `Deck.fullSock`, on local rules `LocalRule`.

*Needs:* 2.1; NoPatchRuleByDiagonalization §3.3.

Route: the reverse of ((k, h), (k′, h′)) is ((k′, h′), (k, h)), so a paired socket is the reverse of another exactly when both components are; this gives compatibility and (b). The terminal, bit, charges and heat of (r, y) are those of r. That L⁺ satisfies the assembly condition is NoPatchRuleByDiagonalization §3.3(b).

Route detail: in full.

### 4.2 Aggregate weights

Define: the *aggregate weight* of a structural configuration c of a deck L at x is w_L(c) = Σ_u Π_(r∈u) weight(r), over the configurations u of L⁺ at x with π_*(u) = c.

Prove:

- (a) The sum is finite, and if w_L(c) ≠ 0, some configuration of L⁺ lies over c.
- (b) If c = ⟦f⟧ with f : V → records of L, V finite, and G realises f, then w_L(c) is the closed partition function of G with the rule of f(v) at each vertex v (NoPatchRuleByDiagonalization §3.2).

Locator: OAI26lib, D/GrammarProject.lean (Deck.weight, lift_weight, weight_eq). Lean: `Deck.aggregateWeight`, defined for every finite multiset of records and 0 off the structural configurations at x, with partition functions `PortMap.partitionFunction` and `PortMap.closedPartitionFunction`; (b) is `Deck.aggregateWeight_eq_closedPartitionFunction`.

*Needs:* 0.1, 1.1, 2.3, 4.1; NoPatchRuleByDiagonalization §3.2; NoPatchRuleByDiagonalization §3.4.

Route: (a) L⁺ has finitely many configurations (1.1), and an empty sum is 0. (b) By 2.3 the u over c correspond to the lifts g of f realised by G, and by 4.1(b) these are the choices of a state s(v) of the rule of f(v) at each v with messages matched at every dart; the weight of ⟦g⟧ is Π_v weight(s(v)).

Route detail: in full.

**Checks.**

- *Cancellation.* For the two-lift deck of 2.4 with state weights 1 and −1, w_L({r}) = 1 − 1 = 0 although two configurations lie over {r}: the converse of (a) fails.
- *Messages at stubs.* With two states of weight 1, one carrying (0, 0) at every port and one carrying (0, 1) at the port 2, w_L({r}) = 1, the closed partition function of the one-vertex map with four stubs: the second state cannot sit at a vertex whose port 2 is a stub. Counting states without matching would give 2.

### 4.3 Bundle values regrouped over structural configurations

Prove: let I be finite, L_i decks on b_i terminals over Δ and x_i ∈ {0, 1}^(b_i).

- (a) For every commutative ring R and every function g : ℤ^Δ → R, Σ g(Σ_i cost(u_i))·Π_i weight(u_i), over the families (u_i) of configurations of L_i⁺ at x_i, equals Σ g(Σ_i cost(c_i))·Π_i w_(L_i)(c_i), over the families (c_i) of structural configurations of L_i at x_i.
- (b) In particular, for a cost gate C on Δ and j ∈ ℤ, the bundle value of the full kits (L_i⁺) at (x_i) and j is Σ κ_φ(j, Σ_i cost(c_i))·Π_i w_(L_i)(c_i), in either reading.

Locator: OAI26lib, D/GrammarProject.lean (Grammar.sum_pi_fiber, CostGate.coeff, Deck.bundle_eq); the library states (b), with the regrouping Grammar.sum_pi_fiber as its route, and (a) is written here, by the same route.

*Needs:* 2.2, 4.1, 4.2; NoPatchRuleByDiagonalization §3.4; Mathlib `Equiv.sigmaFiberEquiv`, `Fintype.sum_sigma`, `Fintype.prod_sum`.

Route: group the families (u_i) by their images, a sum over a finite product regrouped over the fibres of a product of maps (`Equiv.sigmaFiberEquiv`, `Fintype.sum_sigma`); costs are kept (2.2(b)), so g is constant on each fibre; expand the product of the fibre sums (`Fintype.prod_sum`).

Route detail: in full.

**Checks.**

- *One deck with cancellation.* For the deck of the first Check of 4.2 and g ≡ 1, the left side is 1 + (−1) = 0 and the right side is w_L({r}) = 0.
- *No deck.* For I empty both sides are g(0), from the one empty family.

### Examples

The full kit of a two-state deck; aggregate weights 0 and 1 of one-vertex decks; the regrouped sum with cancellation.

### Dependencies

4.1 uses 2.1 and NoPatchRuleByDiagonalization §3.3. 4.2 uses 0.1, 1.1, 2.3, 4.1, NoPatchRuleByDiagonalization §3.2 and NoPatchRuleByDiagonalization §3.4. 4.3 uses 2.2, 4.1, 4.2, NoPatchRuleByDiagonalization §3.4 and Mathlib.

## Layer 5: Socket counts, transfer and glued windows

This layer passes distinct sockets and panels between realisations of one multiset, counts a socket that only one port of one record carries, and characterises the sockets realised by a glued map of windows.

### 5.1 Transfer along equal multisets

Prove: let X be a set of records with sockets and terminals in {none, 0, …, b − 1}, f : V → X and g : W → X with V and W finite and ⟦f⟧ = ⟦g⟧, G a port map on V realising f and H one on W realising g. If f carries distinct sockets at distinct darts and G is a panel with b terminals for terminal ∘ f, then g carries distinct sockets at distinct darts and H is a panel for terminal ∘ g.

Locator: OAI26lib, D/GrammarZipper.lean (Map.Match.transfer).

*Needs:* 0.1, 0.2; NoPatchRuleByDiagonalization §3.3; NoPatchRuleByDiagonalizationPartII §1.3.

Route: by (M2), g = f ∘ e for a bijection e : W → V. The renamed map G^e realises g (0.2) with distinct sockets at distinct darts, so it is H (NoPatchRuleByDiagonalization §3.3(a)(ii)); panels are carried along bijections (NoPatchRuleByDiagonalizationPartII §1.3).

Route detail: in full.

**Checks.**

- *Distinct sockets are needed.* One record with the terminal 0 and the sockets (a, a), (a, a), (c, c), (d, d), at one vertex: the map with four stubs realises it and is a panel with one terminal, and the map pairing the ports 0 and 1 realises it too and is not a panel, (v, 0) not being a stub.

### 5.2 Counting a socket

Prove: let σ be the socket of a record r at the port p, carried by no other pair of a record and a port. For every finite multiset m of records, σ occurs among the sockets of m exactly as often as r occurs in m. Hence, if m is balanced and the reverse of σ is the socket of a record r′ at a port p′ and of no other pair, then r and r′ have the same multiplicity in m.

Locator: OAI26lib, D/GrammarZipper.lean (sockets_count, Bal.count_eq).

*Needs:* 0.1; NoPatchRuleByDiagonalization §3.3.

Route: the darts carrying σ are the darts at the port p of the copies of r (M5), and balance counts σ and its reverse equally.

Route detail: in full.

**Checks.**

- *One port only.* For a record r carrying (a, b) at the ports 0 and 1, the socket (a, b) occurs four times among the sockets of {r, r}, while r occurs twice.

### 5.3 Sockets on glued windows

Define, for windows W_i (i ∈ I) with k_i ports (0.3) and the disjoint union of their vertex sets: sockets s at the darts of a window W are *inside-matched* on W when s at the partner of d is the reverse of s(d) for every dart d of W that is not a port; sockets s at the ports of the family *fit* an involution ψ of the ports when s(ψ(p)) is the reverse of s(p) for every port p.

Prove:

- (i) For I any set, the glued map along ψ, a port map on the disjoint union (0.3), realises sockets s at its darts if and only if s is inside-matched on every W_i and its values at the ports fit ψ.
- (ii) If I is finite, the sockets s at the darts of the disjoint union form a balanced multiset, and P is a property of sockets, invariant under reversal, that holds at s(d) exactly when d is a port, then the multiset of the values of s at the ports is balanced.

Locator: OAI26lib, D/GrammarZipper.lean (Fits, Window.Inside, flip_out, Vert, embedStub_injective, stub_bijective, inBal_boundary, match_glue_iff).

*Needs:* 0.1, 0.3.

Route: (i) in the glued map the partner of a port is given by ψ and that of any other dart by its window (0.3). (ii) keeping the members with the property P keeps a multiset of sockets balanced, P being invariant under reversal, and these members are the values at the ports, each port once (M5).

Route detail: in full.

**Checks.**

- *P must mark exactly the ports.* For the window on one vertex v with four stubs and the single port (v, 0), the sockets (a, b), (b, a), (c, c), (c, c) at the ports 0, 1, 2, 3, with a ≠ b, form a balanced multiset, but the port values {(a, b)} do not; the reversal-invariant property "a is one of the two keys" holds at the port and at the dart (v, 1), which is not a port.

### Examples

Two realisations of one record, one a panel; a socket carried at two ports; the window on one vertex with one port.

### Dependencies

5.1 uses 0.1, 0.2, NoPatchRuleByDiagonalization §3.3 and NoPatchRuleByDiagonalizationPartII §1.3. 5.2 uses 0.1 and NoPatchRuleByDiagonalization §3.3. 5.3 uses 0.1 and 0.3.

## Layer 6: The zipper

This layer writes assemblies of copies of windows as multisets of records whose sockets force every window to occur whole.

### 6.1 Zipper sockets and whole windows

Define: let T be a set of window types, and for every t ∈ T let w_t be a window with b terminals and k_t ports, with *port sockets* e_t(j) (j < k_t) with keys in a set K. The *zipper sockets* are carried by the records (t, v), v a vertex of w_t; their keys are the darts of the disjoint union of the w_t and the elements of K, kept apart. The socket of (t, v) at the port p is e_t(j), read in K, if (v, p) is the port j of w_t, and otherwise the *internal socket* ((t, (v, p)), (t, (v′, p′))), (v′, p′) being the partner of (v, p) in w_t. The *copy* of t is the multiset C_t of all (t, v), v a vertex of w_t, and the *flattening* of a finite multiset p of types is Σ_(t∈p) C_t. Fix a vertex v_t of each w_t; the *type multiset* τ(m) of a finite multiset m of records contains t with the multiplicity of (t, v_t) in m.

Prove: if a finite multiset m of records is balanced for the zipper sockets, all records of one type t have the same multiplicity in m. Moreover τ(flattening of p) = p for every finite multiset p of types, and the flattening of τ(m) is m for every balanced m: every balanced multiset is a flattening, made of whole windows.

Locator: OAI26lib, D/GrammarZipper.lean (Grammar.Zipper.rows, Key, external, socket, sock, socket_stub, inside, socket_unique, count_eq, leader, pack, pack_flat, flat_pack). Lean: the records `Zipper.Record`, the zipper sockets `Zipper.sock`, copies `Zipper.copy`, flattenings `Zipper.flatten` and type multisets `Zipper.typeMultiset`, with v_t the vertex 0 of w_t; with 6.2(a), as `Zipper.balanced_iff`: a finite multiset of records is balanced for the zipper sockets if and only if it is the flattening of a finite multiset of types whose port sockets form a balanced multiset.

*Needs:* 0.3, 5.2.

Route: inside w_t, a dart d that is not a port and its partner d′ are not ports, carry internal sockets that are reverses of each other, and each internal socket occurs at its own dart only; so 5.2 gives the vertices of d and d′ the same multiplicity. A port asks nothing, and the connectedness of w_t spreads the equality over its vertices. The two identities compare multiplicities record by record.

Route detail: in full.

**Checks.**

- *All small windows.* For each of the 664 connected port maps on two labelled vertices, every set of at most two of its stubs as ports and every choice of port sockets over two keys of K (32,920 cases, each one window type), each of the 59,976 balanced multisets of records with multiplicities at most 2, the empty one counted in every case, has the same multiplicity at the two vertices (computed).
- *Two window types.* On 200 random families of one or two connected windows, each with one or two vertices, at most two ports and port sockets over two keys of K (99 of the families having two windows), each of the 832 balanced multisets of records with multiplicities at most 2, the empty one counted for every family, has one multiplicity at all vertices of each window; in 386 of them the two windows have different multiplicities, and in 6 both windows occur and the records of neither form a balanced multiset alone, their port sockets balancing only against each other (computed). This tests that the darts of different types are kept apart as keys, which the count on one window type cannot see.
- *Connectedness is needed.* On two vertices with only stubs and no ports, every internal socket is its own reverse, so the multiset with multiplicities 1 and 0 is balanced without being a whole copy; that map is not a window, not being connected.

### 6.2 Balance and realisation of flattenings

Prove: let f : I → T with I finite, and consider the family of windows (w_(f(i)))_(i∈I) with its ports (i, j), j < k_(f(i)).

- (a) The flattening of ⟦f⟧ is balanced if and only if the multiset of the port sockets e_(f(i))(j), over the ports (i, j), is balanced.
- (b) For every involution ψ of the ports to which these port sockets fit, the glued map of the family along ψ realises (i, v) ↦ (f(i), v), whose multiset of values is the flattening of ⟦f⟧.
- (c) If f is injective and the port sockets e_(f(i))(j) are pairwise distinct, distinct darts of the glued family carry distinct sockets.

Locator: OAI26lib, D/GrammarZipper.lean (present, tab_present, sock_stub, matches_glue, balanced, injective_present, injective_sock) and D/GrammarSocket.lean (inBal_tab). Lean: the port sockets of a multiset of types as `Zipper.portSockets`; (a), for the multiset ⟦f⟧ of types, is part of `Zipper.balanced_iff` (6.1).

*Needs:* 0.1, 5.3, 6.1; NoPatchRuleByDiagonalization §3.3.

Route: the multiset of the values of (i, v) ↦ (f(i), v) is the flattening of ⟦f⟧ (M5). If it is balanced: "both keys lie in K" is invariant under reversal and holds exactly at the ports, so 5.3(ii) applies, and reading K into the keys is injective and commutes with reversal. Conversely, a balanced multiset of port sockets is fitted by an involution ψ (M6), the internal sockets are inside-matched by construction, and 5.3(i) gives (b) and hence balance (NoPatchRuleByDiagonalization §3.3(a)(i)). (c) An internal socket determines its dart, (i, v) ↦ (f(i), v) is injective, internal and port sockets differ, and the port sockets are distinct.

Route detail: in full.

**Checks.**

- *f must be injective.* With f(1) = f(2) = t, the two copies of w_t carry the same internal sockets, so the distinct darts (1, d) and (2, d) carry one socket.

### Examples

The exhaustive count on two-vertex windows; random families of two window types; two vertices with only stubs; a repeated window type.

### Dependencies

6.1 uses 0.3 and 5.2. 6.2 uses 0.1, 5.3, 6.1 and NoPatchRuleByDiagonalization §3.3.

## Layer 7: Factorisation over boundary messages

This layer factors the closed partition function of a glued map of windows over the messages on the ports, counts those messages, gives the same for the aggregate weights of decks, and states the factorisation along any partition of the vertices of a port map.

### 7.1 Boundaries and their number

Define: let I be finite, W_i windows with k_i ports (i ∈ I), ψ an involution of their ports and l ∈ ℕ. A *boundary of width l* is an assignment y of a pair of natural numbers below 2^l to every port such that y(ψ(p)) is the swap of y(p); y_i is its restriction to the ports of W_i, in the order of the ports. For local rules ρ at the vertices of a window W with ports s_0, …, s_(k−1) and z ∈ (ℕ²)^k, Z_W(ρ; z) is the partition function of W with the legs s_0, …, s_(k−1) carrying z_0, …, z_(k−1) (NoPatchRuleByDiagonalization §3.2).

Prove: there are at most 2^(2l·Σ_i k_i) boundaries of width l; for an involution with s₁ fixed ports and s₂ orbits of two ports there are exactly 2^(l·s₁ + 2l·s₂).

Locator: OAI26lib, D/GrammarZipper.lean (Window.Boundary, Boundary.get, Boundary.code, Boundary.card, Window.part); the library states the bound, and the exact count is written here. Lean: smallness as `LocalRule.Small`; the boundaries of width l are the index of the sum in 7.2.

*Needs:* 0.3; NoPatchRuleByDiagonalization §3.2.

Route: a boundary is fixed by its values, at most (2^l)² at each port; at a fixed port the value is a pair (h, h), 2^l choices, and on an orbit of two ports the value at one fixes the other.

Route detail: in full.

**Checks.**

- *Exact counts.* For every involution of at most five ports and l ≤ 2 (132 cases) the boundaries number exactly 2^(l·s₁ + 2l·s₂) (computed).
- *No ports.* There is exactly one boundary, the empty one, and 2^0 = 1.

### 7.2 The factorisation on glued windows

Prove: in the setting of 7.1, for any number b ∈ ℕ of terminals, if every rule ρ_v at the vertices v of the family is small at width l, the closed partition function of the glued map with the rules ρ is Σ_y Π_i Z_(W_i)(ρ restricted to W_i; y_i), over the boundaries y of width l.

Locator: OAI26lib, D/GrammarZipper.lean (match_filter, factor). Lean: `IsGluedMap.closedPartitionFunction_eq_sum_boundaries`.

*Needs:* 0.3, 5.3, 7.1; NoPatchRuleByDiagonalization §3.2; Mathlib `Fintype.prod_sum`, `Finset.sum_comm`.

Route: for a choice of states, the glued map matches the messages if and only if they are matched inside every window and fit ψ at the ports (5.3(i), with the messages as sockets over ℕ). Then the messages at the ports form a boundary of width l (smallness), the only one for which every window is matched with these legs; otherwise no boundary works, since it would fit ψ and agree with the messages at the legs. Exchange the two sums (`Finset.sum_comm`); for a fixed y, the sum over the states of the family of the product over the windows is the product of the window sums (`Fintype.prod_sum`), the states of the family being the families of states of the windows.

Route detail: in full.

**Checks.**

- *Random families.* On 400 random families of at most three windows with one or two vertices, rules with one or two states, messages in {0, 1}² and weights in {−1, 0, 1}, and random wirings with fixed points, the two sides agree at l = 1; 95 of these values are nonzero (computed).
- *No window.* For I empty both sides are 1: one empty choice of states and one empty boundary.

### 7.3 Aggregate weights over glued windows

Prove: let L be a deck, W_i (i ∈ I, I finite) windows with an involution ψ of their ports, and c = ⟦f⟧ a structural configuration of L at x, with f from the disjoint union of the vertex sets to the records of L, such that the glued map realises f and the rule of every f(v) is small at width l. Then w_L(c) = Σ_y Π_i Z_(W_i)(rules of f on W_i; y_i), over the boundaries y of width l.

Locator: OAI26lib, D/GrammarZipper.lean (deck_factor).

*Needs:* 4.2, 7.2.

Route: 4.2(b) with the glued map, then 7.2.

Route detail: in full.

### 7.4 Factorisation along any partition

Prove: let G be a port map on a finite set V with a local rule ρ_v at every vertex, π : V → I a map to a finite set, whose fibres, the blocks, need not induce connected maps, and M a finite set of messages containing every message that a state of ρ_v carries at a crossing dart at v, a dart whose partner lies in another block. Then the closed partition function of G is Σ_y Π_(i∈I) Z_(G_i)(y restricted to block i), over the assignments y of a message in M to every crossing dart with y at the partner of d equal to the swap of y(d). Here G_i is the map induced on the block π⁻¹(i), as the opening of NoPatchRuleByDiagonalization Layer 2 defines it (the partners lying in the block are kept, and the darts whose partner leaves it become stubs; the connected partitions of PlanarPricesInPositiveCharacteristic §2.2 are read on the same map), so its crossing darts are stubs, taken as its legs and carrying y.

7.2 is the case of the glued map with the partition by windows: the boundary values at the ports that ψ fixes, or pairs within one window, are summed inside that window, and smallness puts the messages at the other ports in the pairs below 2^l.

Locator: none in OAI26lib, written here; its case 7.2 is factor in D/GrammarZipper.lean. Lean: the induced map as `PortMap.induce`, and the theorem as `PortMap.closedPartitionFunction_eq_sum_blocks`.

*Needs:* NoPatchRuleByDiagonalization §3.2; PlanarPricesInPositiveCharacteristic §2.2; Mathlib `Fintype.prod_sum`, `Finset.sum_comm`.

Route: for a choice s of states, the assignments y that contribute are the messages of s at the crossing darts, which lie in M; the product over the blocks of the indicators that s is matched inside each block with these legs, together with the condition on y at partner darts, is the indicator that s is matched in G. So each s matched in G contributes its weight once and every other s nothing. Exchange the sums and factor over the blocks (`Fintype.prod_sum`).

Route detail: in full.

Comparison. This is the distributive law, written after the choices of states are sorted by the messages they put on the crossing darts. Three statements of other roadmaps are close, and the route above does not rest on them: TemperleyLiebOperatorAlgebras §1.6 compares Potts and ice-type partition functions, the ice partition function being a sum over edge labels of products of vertex entries for one family of vertex tables; LowRankRandomizedAndTensorApproximation §6.1 factors the cut unfolding of a tensor train through one bond by summing over all the others; MeanFieldAndBeliefPropagation §2.2 shows that belief propagation is exact on trees, a message across an edge summing over the configurations of one side.

**Checks.**

- *Random maps and partitions.* On 2,100 random port maps with at most four vertices, one to three states per vertex, messages in {0, 1}², weights in {−1, 0, 1} and random maps to at most three blocks, connected or not, the two sides agree; 111 of these values are nonzero (computed).
- *M must contain the crossing messages.* For two vertices with their ports 0 paired, each vertex its own block, every other dart a stub, and one state of weight 1 at each, carrying (1, 1) at the port 0 and (0, 0) elsewhere, the closed partition function is 1; with M = {(0, 0)} the right side is 0.

### Examples

Boundary counts of small involutions; random glued families; the empty family; two vertices joined by one edge with a message set too small.

### Dependencies

7.1 uses 0.3 and NoPatchRuleByDiagonalization §3.2. 7.2 uses 0.3, 5.3, 7.1, NoPatchRuleByDiagonalization §3.2 and Mathlib. 7.3 uses 4.2 and 7.2. 7.4 uses NoPatchRuleByDiagonalization §3.2, PlanarPricesInPositiveCharacteristic §2.2 and Mathlib.

## Layer 8: Observations and counts

This layer reads configurations through the bits they show at the terminals, records the additivity of the quantities that compression accounts, and counts lists and multisets.

### 8.1 Terminal observations

Define: the *terminal observations* of a finite multiset m of records are the multiset obs(m) of the pairs (i, bit(r)) over the records r ∈ m at a terminal i; their number is the number of *terminal records* of m.

Prove, for an unweighted kit on b terminals:

- (a) m is a configuration at x if and only if m is balanced, exactly one observation has first entry 0, and every observation (i, β) has β = x_i.
- (b) A configuration has exactly b terminal records, and m has no terminal record if and only if obs(m) = 0.
- (c) Observations, numbers of terminal records, masses and costs are additive: for a finite multiset n and multisets m_a (a ∈ n), each of them at Σ_(a∈n) m_a is the sum over a ∈ n of its values at m_a.
- (d) #m ≤ μ_q(m) for every q ≥ 1.

Locator: OAI26lib, D/GrammarZipper.lean (observations, mem_observations, observations_eq_zero, count_observations, observations_bind, Knit.obs, Knit.terms, roots_obs, exposes_obs, valid_obs, terms_zero, Valid.terms, terms_bind, mass_bind, cost_bind, card_le_mass).

*Needs:* 1.1; NoPatchRuleByDiagonalization §3.4.

Route: (a) the roots are the observations with first entry 0, and the bits at the terminals are the second entries. (b) A configuration is realised by a panel (1.1), which carries each terminal at exactly one vertex. (c) Induction on n. (d) q^h ≥ 1 for q ≥ 1.

Route detail: in full.

**Checks.**

- *q = 0.* For a record r of heat 1, μ_0({r}) = 0 < 1 = #{r}: (d) needs q ≥ 1.
- *The one-record kit.* obs({r}) = {(0, 1)}: one observation with first entry 0, and the bit 1 = x_0.

### 8.2 Counting lists and multisets

Prove, for a finite set X and n ∈ ℕ:

- (i) If Y maps injectively to the lists over X of length at most n, then Y is finite and #Y ≤ (#X + 1)^n; the same holds for the multisets over X of size at most n.
- (ii) For a finite set I, if Y maps injectively to the families (λ_i)_(i∈I) of lists over X with Σ_i length(λ_i) ≤ n, then Y is finite and #Y ≤ (#X + 2)^(n + #I).
- (iii) For a finite set I and finite sets Z_i with #Z_i ≤ m, if Y maps injectively to the families of multisets on the Z_i of total size at most n, then Y is finite and #Y ≤ (m + 2)^(n + #I).

Locator: OAI26lib, D/GrammarZipper.lean (Grammar.finite_card_list, finite_card_soup, card_lists, card_soups); the library bounds `Nat.card` Y, which is 0 for an infinite Y, and its route gives the finiteness stated here.

*Needs:* Mathlib `Multiset.toList`, `Nat.card`.

Route: (i) a list of length at most n is fixed by its first n entries, each an element of X or absent; a multiset is fixed by a list of its elements (`Multiset.toList`). (ii) Write the lists in a fixed order of I, each followed by a separator: this is a list of length at most n + #I over X with one more letter, which reads back uniquely; apply (i). (iii) Embed each Z_i in {0, …, m − 1}, list each multiset, and apply (ii).

Route detail: in full.

**Checks.**

- *Exact counts.* Over an a-set the lists of length at most n number Σ_(j≤n) a^j and the multisets C(a + n, n). For a ≤ 5, n ≤ 6 and, in (ii) and (iii), #I ≤ 3 and m ≤ 3, the exact counts lie within the bounds, and the bound of (i) for lists is an equality exactly when n ≤ 1 or a = 0 (computed); over a 2-set the lists of length at most 2 number 7 and the multisets 6, against 9.

### Examples

The observation of the one-record kit; mass at q = 0; the lists and multisets over a 2-set.

### Dependencies

8.1 uses 1.1 and NoPatchRuleByDiagonalization §3.4. 8.2 uses Mathlib.

## Layer 9: Cut decks and descriptors

This layer adds to a deck the certified partition of its configurations into small parts and describes each possible part by the multiset of its records laid out in a window.

### 9.1 Cut decks and outer sockets

Define: a *cut deck* on b ≥ 1 terminals over Δ with rate a ∈ ℕ and cap K ∈ ℕ is a deck L with a set of *part names* and maps name and part from records to part names and peer from keys to part names, such that the first key σ₁ of every socket (σ₁, σ₂) of a record r has peer(σ₁) = part(r), and with the *guarantee*: for every finite set V, every x, every f : V → records with ⟦f⟧ a structural configuration at x and every port map G on V realising f, the names name ∘ f are injective and part ∘ f is a cut of shrink a and block size K for them (NoPatchRuleByDiagonalization §2.3). A socket is *outer* when its two keys have different peers.

Prove: if G realises f : V → records, the socket at a dart d is outer if and only if f(v(d)) and f(v(d′)) lie in different parts, d′ being the partner of d and v(d) the vertex of d.

Locator: OAI26lib, D/GrammarReplace.lean (Grammar.CutDeck, CutDeck.outer, outer_iff). Lean: `CutDeck` with `CutDeck.Outer`; cuts as `PortMap.IsCut`, with `PortMap.IsConnectedPartition`, `PortMap.arcs`, `PortMap.Sparse` and `PortMap.cutSize`.

*Needs:* 1.1; NoPatchRuleByDiagonalization §2.3; NoPatchRuleByDiagonalization §3.3.

Route: the second key of the socket at d is the first key of the socket at d′, since G realises f; first keys give parts.

Route detail: in full.

**Checks.**

- *Cap 0.* A cut of block size 0 exists only on the empty set of vertices (NoPatchRuleByDiagonalization §2.3, Checks) and a structural configuration has a root, so a cut deck with cap 0 has no structural configuration.
- *One part.* The one-record kit of 1.1 with a local rule at r, one part name ι, name(r) = part(r) = ι and every key of peer ι is a cut deck of every rate a and every cap K ≥ 1: on the single vertex the one block is connected, contains its leader, has 1 ≤ K vertices and no crossing dart, and a·0 ≤ 1 + K·k. No socket is outer.

### 9.2 Layouts and descriptors

Define: a *layout* of a part consists of k ∈ ℕ, a window W with b terminals and k ports (0.3), a map ℓ from the vertices of W to records and a part name ι, such that part(ℓ(v)) = ι for every v; name(ℓ(v)) = ι for some v; the terminal of v in W is that of ℓ(v); W has at most K vertices; the socket of ℓ at a dart d is outer if and only if d is a port; the sockets of ℓ are inside-matched on W (5.3); W lifts openly along its ports in order (NoPatchRuleByDiagonalization §2.1); and k ≥ 1 if W has no terminal. A *descriptor* is a finite multiset of records equal to ⟦ℓ⟧ for some layout. One such layout is fixed for each descriptor: such a fixing is a *layout choice*, exhibits, alternatives and catalogs are taken over it, and every statement about them below holds for each layout choice. A descriptor d has the window W_d with k_d ports of its layout, the *port sockets* e_d(j), the sockets of ℓ at the ports, and the rules of its records; its *size* is #d, and its terminal records, mass and cost are those of the multiset.

Locator: OAI26lib, D/GrammarReplace.lean (CutDeck.Layout, CutDeck.Desc, Desc.layout, Desc.k, Desc.W, Desc.row, Desc.edge, Desc.rule, Desc.size, Desc.terms, Desc.mass, Desc.cost). Lean: `CutDeck.Layout`, with open lifts `PortMap.LiftsOpenly`; `CutDeck.IsDescriptor` and `CutDeck.Descriptor`; layout choices `CutDeck.LayoutChoice`, with the layout `CutDeck.LayoutChoice.layout` of a descriptor; and the port sockets `CutDeck.portSocket`.

*Needs:* 0.3, 5.3, 8.1, 9.1; NoPatchRuleByDiagonalization §2.1.

Route detail: definitions only.

**Checks.**

- *The one-part deck.* For the cut deck of the second Check of 9.1, {r} is a descriptor: the window on one vertex with four stubs, the terminal 0 and no port lifts openly along the empty list, the only list of no vectors being the value of the zero flow, of area 0; its darts are stubs carrying self-reverse sockets, so they are inside-matched, and no socket is outer.

### 9.3 Bounds for descriptors

Prove, for a descriptor d: W_d has size(d) vertices; 1 ≤ size(d) ≤ K; k_d ≤ 4·size(d); d has no terminal record if and only if W_d has no terminal, and then k_d ≥ 1. The descriptors form a finite set with at most (#records + 1)^K elements.

Locator: OAI26lib, D/GrammarReplace.lean (Desc.card, Desc.small, Desc.k_le, Desc.size_pos, Desc.terms_zero, Desc.k_pos, card_desc).

*Needs:* 0.1, 8.1, 8.2, 9.2.

Route: #⟦ℓ⟧ is the number of vertices (M5); windows are nonempty; the ports are distinct darts among 4·size(d); the terminals of W_d are those of the records (8.1(b)); a descriptor is fixed by its multiset of at most K records, and 8.2(i) counts them.

Route detail: in full.

**Checks.**

- *K = 0.* No descriptor exists, the size being at least 1, within the bound (#records + 1)^0 = 1.

### Examples

A cut deck with cap 0; the one-part deck and its descriptor.

### Dependencies

9.1 uses 1.1, NoPatchRuleByDiagonalization §2.3 and NoPatchRuleByDiagonalization §3.3. 9.2 uses 0.3, 5.3, 8.1, 9.1 and NoPatchRuleByDiagonalization §2.1. 9.3 uses 0.1, 8.1, 8.2 and 9.2.

## Layer 10: Unique decomposition into descriptors

This layer shows that the parts of a structural configuration of a cut deck are descriptors, that glued descriptors realise their records, and that the decomposition into descriptors is unique.

### 10.1 The parts of a structural configuration are descriptors

Prove: let L be a cut deck and ⟦f⟧, with f : V → records and V finite, a structural configuration at x, and let ι be the part of some f(v).

- (a) Given (OL), the multiset of the f(v) with part(f(v)) = ι is a descriptor. Hence every structural configuration c is Σp for a finite multiset p of descriptors.
- (b) The same holds without hypothesis: (OL) is PlanarPricesInPositiveCharacteristic §2.2(a).

Locator: OAI26lib, D/GrammarReplace.lean (realize, flat, cover), with (OL) as the class HasOpenLift of D/DiskSpec.lean. Lean: the second claim of (b), with 10.3, is `CutDeck.existsUnique_sum_descriptors`.

*Needs:* 0.1, 0.3, 1.1, 9.1, 9.2; NoPatchRuleByDiagonalization §2.3; NoPatchRuleByDiagonalization §4.1; PlanarPricesInPositiveCharacteristic §2.2.

Route: realise ⟦f⟧ by G, a panel (1.1); part ∘ f is a cut (the guarantee). The map H induced on the block B = {v : part(f(v)) = ι} is connected, the cut being a partition into connected blocks. The darts of H whose partner in G leaves B are stubs of H, and (OL) enumerates them without repetition in an order along which H lifts openly: these are the ports. A terminal vertex has its dart at port 0 a stub of G (panel), so that dart is a stub of H and not a port. The layout: the cut gives a vertex of B whose name is ι, and #B ≤ K; a socket is outer exactly at a port by 9.1; the sockets are inside-matched because the partner of a dart that is not a port lies in B, where H and G agree; and if B had no terminal and no port, every partner of a dart at B would lie in B, so B = V by the connectedness of G, and the root would lie in B. The blocks partition V, and (M5) gives c = Σp. For (b), PlanarPricesInPositiveCharacteristic §2.2(a) is (OL) for the open lifts of NoPatchRuleByDiagonalization §2.1 along lists of distinct stubs.

Route detail: in full.

### 10.2 Gluing descriptors

Prove: for a family (d_i)_(i∈I) of descriptors, I any set, with windows W_i, k_i ports and record maps ℓ_i:

- (a) the terminal of the record ℓ_i(v) is that of (i, v) in the glued windows, and a dart of W_i is a port if and only if the socket of ℓ_i there is outer;
- (b) for every involution ψ of the ports to which the port sockets e_(d_i)(j) fit, the glued map, a port map on the disjoint union (0.3), realises (i, v) ↦ ℓ_i(v);
- (c) if I is finite, the multiset of these records is Σ_i d_i, and it is balanced if and only if the multiset of the port sockets e_(d_i)(j) is.

Locator: OAI26lib, D/GrammarReplace.lean (arity, windows, present, tab_present, terminal_present, stubs, cross, glue_match, bal_flat).

*Needs:* 0.1, 0.3, 5.3, 9.1, 9.2; NoPatchRuleByDiagonalization §3.3.

Route: (a) the conditions of a layout. (b) 5.3(i): the sockets are inside-matched by the layout and fit ψ by hypothesis. (c) (M5) for the multiset; for balance, "outer" is invariant under reversal and holds exactly at the ports by (a), so 5.3(ii) gives one direction; conversely (M6) gives a fitting ψ, (b) a realisation, and NoPatchRuleByDiagonalization §3.3(a)(i) balance.

Route detail: in full.

### 10.3 Uniqueness

Prove: if Σp, for a finite multiset p of descriptors, is a structural configuration at some x, then the descriptors in p have pairwise distinct part names, so p has no repetition; each of them is the multiset of the records of Σp in its part; and Σq = Σp implies q = p for every finite multiset q of descriptors.

Locator: OAI26lib, D/GrammarReplace.lean (id_injective, desc_injective, filter_flat, mem_flat, nodup, unique). Lean: with 10.1(b), `CutDeck.existsUnique_sum_descriptors`: every structural configuration is Σp for exactly one finite multiset p of descriptors.

*Needs:* 0.1, 1.1, 9.1, 9.3, 10.2.

Route: write p = ⟦d⟧ (M1) and realise Σp on the vertices (i, v) by the glued map along an involution that the port sockets fit (10.2(c), (M6) and 10.2(b)). The names are injective (the guarantee), so the leaders of d_i and d_j, named by their part names, coincide when the part names agree, and then i = j. Hence the records of Σp in the part of d_i are those of d_i, and a descriptor r is in p if and only if r is the multiset of the records of Σp in the part of r: if it is, then, r being nonempty (9.3), a record of some d_i lies in the part of r, which is therefore the part of d_i, and r = d_i. As Σq = Σp and neither p nor q has a repetition, p = q.

Route detail: in full.

**Checks.**

- *One part.* For the cut deck of 9.1, {r} = Σ{d} with d = {r}, and {r} = Σq only for q = {d}.

### Examples

The one-part decomposition.

### Dependencies

10.1 uses 0.1, 0.3, 1.1, 9.1, 9.2, NoPatchRuleByDiagonalization §2.3, NoPatchRuleByDiagonalization §4.1 and PlanarPricesInPositiveCharacteristic §2.2. 10.2 uses 0.1, 0.3, 5.3, 9.1, 9.2 and NoPatchRuleByDiagonalization §3.3. 10.3 uses 0.1, 1.1, 9.1, 9.3 and 10.2.

## Layer 11: Exhibits

This layer indexes the descriptors of a structural configuration and wires their ports, which gives a disc realising the configuration, the identities of the compression round, the bound that makes ports few, and the weight factored over the parts.

### 11.1 Exhibits and their existence

Define: an *exhibit* of a structural configuration c at x is a finite family (d_i)_(i∈I) of descriptors with Σ_i d_i = c, together with an involution ψ of their ports to which the port sockets fit.

Prove:

- (a) Given (OL), every structural configuration has an exhibit.
- (b) Every structural configuration has an exhibit, (OL) being PlanarPricesInPositiveCharacteristic §2.2(a).

Locator: OAI26lib, D/GrammarReplace.lean (Exhibit, exhibit). Lean: `CutDeck.Exhibit`.

*Needs:* 0.1, 10.1, 10.2; NoPatchRuleByDiagonalization §4.1; PlanarPricesInPositiveCharacteristic §2.2.

Route: 10.1 gives p, (M1) gives d with ⟦d⟧ = p, 10.2(c) gives the balance of the port sockets, and (M6) gives ψ.

Route detail: in full.

### 11.2 The disc of an exhibit

Prove, for an exhibit ((d_i)_(i∈I), ψ) of c at x:

- (a) d is injective, and every finite multiset p of descriptors with Σp = c is ⟦d⟧.
- (b) The glued map of the windows of the d_i along ψ, the *disc* of the exhibit, realises the records (i, v) ↦ ℓ_i(v), whose multiset of values is c; it carries distinct sockets at distinct darts and is a panel with b terminals for the terminals of the windows; the port sockets are pairwise distinct.
- (c) Σ_i size(d_i) = #c, #I ≤ #c, Σ_i #(terminal records of d_i) = b, Σ_i μ_q(d_i) = μ_q(c) for every q, and Σ_i cost(d_i) = cost(c).

Locator: OAI26lib, D/GrammarReplace.lean (Exhibit.valid, inj, tab, tab_unique, disk, realized, panel, stubs_inj, size, parts, terms, mass, cost).

*Needs:* 0.1, 1.1, 8.1, 9.3, 10.2, 10.3, 11.1.

Route: (a) 10.3. (b) 10.2(b), and 1.1 for a realisation of the configuration c; distinct port sockets sit at distinct darts. (c) Sizes are positive (9.3), and the identities are the additivity of 8.1(c) with 8.1(b).

Route detail: in full.

### 11.3 Few ports

Prove, for an exhibit of c in a cut deck of rate a:

- (a) Given (SR), a·Σ_i k_(d_i) ≤ #c.
- (b) a·Σ_i k_(d_i) ≤ #c holds without hypothesis, a panel being 0-sparse by PlanarPricesInPositiveCharacteristic §2.2(b).

Locator: OAI26lib, D/GrammarReplace.lean (Exhibit.bound), with (SR) as the class SparseGenus of D/DiskSpec.lean.

*Needs:* 9.1, 10.2, 11.2; NoPatchRuleByDiagonalization §2.3; NoPatchRuleByDiagonalization §4.1; PlanarPricesInPositiveCharacteristic §2.2; NoPatchRuleByDiagonalizationPartII §1.2.

Route: the guarantee, applied to the disc realising c (11.2(b)), makes the parts a cut of shrink a and block size K, so a·(cut size) ≤ #c + K·k whenever the disc is k-sparse. The disc is a panel, limited by 0 (PlanarPricesInPositiveCharacteristic §2.2(b); NoPatchRuleByDiagonalizationPartII §1.2(d) for any number of terminals), hence 0-sparse given (SR), and 0-sparse without hypothesis by the same statement of PlanarPricesInPositiveCharacteristic §2.2(b). The darts whose partner lies in another part are those with outer sockets (9.1), that is the ports (10.2(a)), so the cut size is Σ_i k_(d_i).

Route detail: in full.

**Checks.**

- *Two parts wired to each other.* Two descriptors with one port each, the two ports paired: Σ_i k_i = 2, and the bound reads 2a ≤ #c, the cut condition of the guarantee at k = 0.

### 11.4 The factorised weight

Define: the *value* of a descriptor d is z ↦ Z_(W_d)(rules of d; z), for z ∈ (ℕ²)^(k_d), with legs at its ports.

Prove: if every rule of L is small at width l, then for an exhibit of c, w_L(c) = Σ_y Π_i value(d_i)(y_i), over the boundaries y of width l of the ports of the exhibit and ψ, of which there are at most 2^(2l·Σ_i k_(d_i)).

Locator: OAI26lib, D/GrammarReplace.lean (Desc.value, Exhibit.Data, data_card, Exhibit.weight).

*Needs:* 7.1, 7.3, 11.2.

Route: 7.3 for the disc, which realises c (11.2(b)), and 7.1 for the count.

Route detail: in full.

**Checks.**

- *The one-part deck.* For the exhibit of {r} with one part and no port there is one boundary, the empty one, and w_L({r}) = value({r}) at the empty list, the closed partition function of the one-vertex map with four stubs (4.2(b)).

### Examples

Two parts wired by one pair of ports; the one-part exhibit and its weight.

### Dependencies

11.1 uses 0.1, 10.1, 10.2, NoPatchRuleByDiagonalization §4.1 and PlanarPricesInPositiveCharacteristic §2.2. 11.2 uses 0.1, 1.1, 8.1, 9.3, 10.2, 10.3 and 11.1. 11.3 uses 9.1, 10.2, 11.2, NoPatchRuleByDiagonalization §2.3, NoPatchRuleByDiagonalization §4.1, PlanarPricesInPositiveCharacteristic §2.2 and NoPatchRuleByDiagonalizationPartII §1.2. 11.4 uses 7.1, 7.3 and 11.2.

## Layer 12: Catalogs and the expanded deck

This layer lists alternative windows for every descriptor and builds the deck whose configurations are the assemblies of alternatives; no class is used.

### 12.1 Alternatives and catalogs

Define: an *alternative* for a descriptor d consists of a window W′ with b terminals and k_d ports that substitutes for W_d (NoPatchRuleByDiagonalizationPartII §3.3, read in 0.3); a bit at each vertex of W′ such that the multiset of the pairs (terminal, bit) of the terminal vertices of W′ is obs(d) (8.1); a heat in ℕ and a local rule with weights in {−1, 0, 1} at each vertex; and an exponent in ℤ. Its *size* is the number of vertices of W′, its *mass* is μ_q = Σ_v q^heat(v), and its *value* is z ↦ Z_(W′)(its rules; z), with legs at its ports. A *catalog* over a set Δ′ assigns to every descriptor d a number n_d ∈ ℕ of alternatives (d, 1), …, (d, n_d) and to each a *charge* χ(d, j) ∈ ℤ^(Δ′). The pairs t = (d, j) are *tags*, and W_t is the window of the alternative.

Locator: OAI26lib, D/GrammarReplace.lean (Alt, Alt.size, Alt.mass, Alt.value, Catalog, Catalog.J, Catalog.Tag, Catalog.win). Lean: substitution as `Window.Substitutes`, alternatives as `CutDeck.Alternative` (size, mass and value are not restated there) and catalogs as `CutDeck.Catalog`, the alternatives of d being numbered 0, …, n_d − 1.

*Needs:* 0.3, 7.1, 8.1, 9.2; NoPatchRuleByDiagonalization §3.2; NoPatchRuleByDiagonalizationPartII §3.3.

Route detail: definitions only.

**Checks.**

- *A descriptor with a terminal.* For the descriptor {r} of 9.2, which carries the terminal 0, the only window substituting for its window is that window itself, so its alternatives differ from it only in heat, rule and exponent; the bit 1 at the terminal vertex is forced by obs({r}) = {(0, 1)}.

### 12.2 The expanded deck

Define: the *expanded deck* of a catalog, on b terminals over Δ′, has as records the pairs (t, v), t a tag and v a vertex of W_t, with the terminal, bit, heat and rule of the alternative at v. Its sockets are the zipper sockets (6.1) of the family (W_t) of all tags, the port sockets of t = (d, j) being e_d. The charge of (t, v) is χ(t) at one fixed vertex of W_t and 0 at the others. For a finite multiset p of tags, old(p) = Σ_((d,j)∈p) d is a multiset of records of L and new(p) = Σ_(t∈p) C_t is the flattening of p; τ is the type multiset of 6.1.

Prove the following API.

- The records of the expanded deck form a finite set: there are finitely many descriptors (9.3), each with finitely many alternatives, each window being finite.

Locator: OAI26lib, D/GrammarReplace.lean (Catalog.R, Catalog.bit, Catalog.terminal, Catalog.sock, Catalog.before, Catalog.after, Catalog.pack, Catalog.output). Lean: the tags `CutDeck.Catalog.Tag` with their windows `CutDeck.Catalog.window`, and the records `CutDeck.Catalog.Record` with their terminals `CutDeck.Catalog.terminal`, bits `CutDeck.Catalog.bit` and sockets `CutDeck.Catalog.sock`; the charges, heats and rules of the records, old(p) and new(p) are not restated there, new(p) being the flattening `Zipper.flatten`.

*Needs:* 6.1, 9.3, 12.1.

Route detail: definitions only; the API is 9.3.

### 12.3 The expanded deck is a deck

Prove: the expanded deck satisfies the assembly condition, so it is a deck, and no class is used. For every finite multiset p of tags:

- (a) new(p) is balanced if and only if old(p) is;
- (b) obs(new(p)) = obs(old(p)), and τ(new(p)) = p;
- (c) new(p) is a configuration of the expanded deck at x if and only if old(p) is a structural configuration of L at x.

For every balanced finite multiset m of records of the expanded deck, new(τ(m)) = m.

Locator: OAI26lib, D/GrammarReplace.lean (bal_after, obs_after, pack_after, after_pack, sound_valid, sound, output, valid_after). Lean: the assembly condition is `CutDeck.Catalog.assemblyCondition`; (a)–(c) and the last claim are not stated there.

*Needs:* 0.1, 1.3, 5.1, 6.1, 6.2, 8.1, 9.3, 10.2, 11.1, 11.2, 12.2; NoPatchRuleByDiagonalization §3.3; NoPatchRuleByDiagonalizationPartII §3.3.

Route: (a) both sides are equivalent to the balance of the same multiset of port sockets (6.2(a), 10.2(c)). (b) Additivity (8.1(c)) and the condition on the bits of an alternative; τ by 6.1. (c) 8.1(a), from (a) and (b). The last claim is 6.1. Assembly: let G on a nonempty finite V realise g with at most one root. Then ⟦g⟧ is balanced (NoPatchRuleByDiagonalization §3.3(a)(i)), so ⟦g⟧ = new(p) for p = τ(⟦g⟧) (6.1); old(p) is balanced, has at most one root (the observations are equal) and is nonzero (V is nonempty and descriptors are nonempty, 9.3), hence a structural configuration at some x (1.3). Write p = ⟦f⟧ with f : I → tags (M1). With ψ from the balance of the old port sockets (10.2(c), (M6)), the old descriptors form an exhibit of old(p) (of 11.1 only the definition of an exhibit is used, not its existence statements), so f is injective (11.2(a)). The glued family of the new windows along ψ realises (i, v) ↦ (f(i), v) with distinct sockets at distinct darts (6.2(b) and (c), the port sockets being distinct by 11.2(b)); it is a panel by NoPatchRuleByDiagonalizationPartII §3.3(a), each new window substituting for its old one and the old disc being a panel (11.2(b)). Its multiset of records is new(p) = ⟦g⟧, and 5.1 transfers both properties to G and g.

Route detail: in full.

**Checks.**

- *The one-part catalog.* For the cut deck of 9.1 and a catalog giving {r} the alternatives (d, 1), …, (d, n) and no alternative to any other descriptor, the expanded deck has the n records ((d, j), v). new(p) is a configuration at x = 1 exactly when p is a single tag, and old(p), which is #p copies of r, is a structural configuration exactly then; for #p = 2, new(p) is balanced with two roots. The clause that no other descriptor has an alternative matters for a cap K ≥ 2: then {r, r} is a descriptor too (two vertices with the terminal 0, the ports 1 paired, every other dart a stub, no port), and a single tag t of an alternative for it has old({t}) = {r, r}, with two roots, so new({t}) is not a configuration.
- *The open lift of a layout is needed.* The assembly uses NoPatchRuleByDiagonalizationPartII §3.3(a), which needs the old window to lift openly along its ports, as 9.2 asks of the window of every descriptor. Let T be the window on one vertex r with the terminal 0, (r, 0) a stub and the ports (r, 1), (r, 2), (r, 3); W the window on one vertex v with four stubs, no terminal and the ports (v, 2), (v, 1), (v, 0); W′ the window on one vertex v′ with four stubs, no terminal and the ports (v′, 0), (v′, 1), (v′, 2); and ψ pairs the j-th port of T with the j-th port of the other window. Glued with W the map is a panel with one terminal: a flow exposed on ((r, 0)) has u(r, 0) = 0, values a, b, c with a + b + c = 0 at (r, 1), (r, 2), (r, 3), and −c, −b, −a at (v, 0), (v, 1), (v, 2), so its total area is area(a, b, c) + area(c, b, a) = 0. W′ is a disk along its ports, while W does not lift openly along its ports, a flow exposed on them having total area −area(l) for its list l of port values; so W′ does not substitute for W. Glued with W′ the map is not a panel: a = (1, 0), b = (0, 1), c = (−1, −1) give total area 1 + 1 = 2, against area((0, 0)) = 0 on the terminal list.

### Examples

The alternatives of a descriptor with a terminal; the expanded deck of the one-part catalog; the terminal window glued to a vertex in two port orders, a panel in one and not in the other.

### Dependencies

12.1 uses 0.3, 7.1, 8.1, 9.2, NoPatchRuleByDiagonalization §3.2 and NoPatchRuleByDiagonalizationPartII §3.3. 12.2 uses 6.1, 9.3 and 12.1. 12.3 uses 0.1, 1.3, 5.1, 6.1, 6.2, 8.1, 9.3, 10.2, 11.1, 11.2, 12.2, NoPatchRuleByDiagonalization §3.3 and NoPatchRuleByDiagonalizationPartII §3.3.

## Layer 13: Choices and accounting

This layer identifies the configurations of the expanded deck over one structural configuration with the choices of one alternative for each of its parts, and accounts for sizes, masses, costs and weights.

### 13.1 New configurations over an old one

Define: for a configuration u of the expanded deck at x, u↓ = old(τ(u)), a structural configuration of L at x (12.3). Let c be a structural configuration of L at x with an exhibit ((d_i)_(i∈I), ψ). A *choice* is a family j = (j_i)_(i∈I) with 1 ≤ j_i ≤ n_(d_i); its *expansion* is new(⟦i ↦ (d_i, j_i)⟧), a configuration of the expanded deck at x.

Prove: (expansion of j)↓ = c, and j ↦ expansion of j is a bijection from the choices onto the configurations u of the expanded deck at x with u↓ = c.

Locator: OAI26lib, D/GrammarReplace.lean (Catalog.back, Choices, tag, tags, before_tags, expand, back_expand, surj, injective, equiv). Lean: u↓ as `CutDeck.Catalog.down`, the expansion as `CutDeck.Catalog.expansion`, with j_i numbered from 0, and the theorem as `CutDeck.Catalog.bijOn_expansion`.

*Needs:* 0.1, 6.1, 11.2, 12.3.

Route: old(⟦i ↦ (d_i, j_i)⟧) = Σ_i d_i = c, and τ inverts new (12.3), so the expansion lies over c and is a configuration (12.3(c)). Onto: if u↓ = c, the descriptors of τ(u) sum to c, so they form ⟦d⟧ (11.2(a)); (M3) along the first component gives j with ⟦i ↦ (d_i, j_i)⟧ = τ(u), and new(τ(u)) = u (12.3). Injective: τ recovers the multiset of tags, d is injective (11.2(a)), and (M4).

Route detail: in full.

**Checks.**

- *The one-part catalog.* The n choices for the single part of {r} give the n configurations of the Check of 12.3; with n = 0 there is no choice and no configuration over {r}.

### 13.2 Accounting

Prove: for a choice j with expansion u, writing α_i for the alternative (d_i, j_i): #u = Σ_i size(α_i); μ_q(u) = Σ_i μ_q(α_i) for every q; cost(u) = Σ_i χ(d_i, j_i). If the rules of all alternatives of the catalog are small at width l, the aggregate weight of u in the expanded deck is Σ_y Π_i value(α_i)(y_i), over the same boundaries y of width l as in 11.4.

So over a fixed c the old weight (11.4) and the new weights factor over the same boundaries with one value for each part, and each new configuration over c is met exactly once (13.1).

Locator: OAI26lib, D/GrammarReplace.lean (charge_cases, cost_tag, Catalog.size, Catalog.mass, Catalog.cost, Catalog.weight).

*Needs:* 6.2, 7.3, 8.1, 11.4, 13.1.

Route: additivity over the copies of windows (8.1(c)); the charge of a tag sits at one vertex of its window; for the weight, 7.3 with the glued new windows along ψ, which realise the expansion (6.2(b)).

Route detail: in full.

**Checks.**

- *The one-part catalog.* For the choice j of the Check of 13.1, #u = 1, cost(u) = χ(d, j), and the aggregate weight of u is the closed partition function of the one-vertex map with four stubs and the rule of the alternative (d, j).

### Examples

The n configurations over the one-part configuration, and their costs and weights.

### Dependencies

13.1 uses 0.1, 6.1, 11.2 and 12.3. 13.2 uses 6.2, 7.3, 8.1, 11.4 and 13.1.

## Downstream consumers

- *NoPatchRuleByDiagonalizationPartVIII*, one compression round and the schedule, writes the route of the input (I2_φ) of NoPatchRuleByDiagonalization §4.3 with these tools: configurations and masses (1.1, 8.1); projections, refinements and the unique-lift criterion (2.1, 2.2, 2.4, 3.1); matching patterns and the four-port recoding (3.2(a), (c)); trimming (3.3); decks, aggregate weights and the regrouped bundle value (Layer 4); transfer and socket counts (5.1, 5.2); boundaries and their number (7.1); cut decks and descriptors (Layer 9); exhibits, their identities, the bound and the factorised weight (Layer 11); catalogs, the expanded deck, the bijection of choices and the accounting (Layers 12 and 13); counts of families of multisets (8.2(iii)).
- *NoPatchRuleByDiagonalizationPartIX*, phase A and the mesoscopic separator, uses the facts on configurations (1.1, 1.3) and (M1)–(M5) of 0.1, (M3) in particular; *NoPatchRuleByDiagonalizationPartX*, phase B and the final statements, uses 1.1 and 1.3.
- Through the route of (I2_φ), this part enters the failure of the patch rule in every reading (NoPatchRuleByDiagonalization §5.2), and through it the end goals of the Summary.

## Scope and ownership

This roadmap owns:

- the facts (M3)–(M6) on multisets of values of functions on finite sets, the last claim of (M5) aside, with the labels (M1)–(M6) under which the later layers cite all six (0.1); realisation of sockets on renamed maps and on port maps on any set, and the partners of darts in glued maps of windows (0.2, 0.3);
- unweighted kits, roots and masses, and the facts on configurations that NoPatchRuleByDiagonalization §3.4 does not state: realisations are panels with distinct sockets, a panel has one root, and a nonzero balanced multiset with at most one root is a configuration at exactly one input (Layer 1);
- projections, the configuration criterion through a projection, the fibres over one realisation and the unique-lift criterion (Layer 2); refinements and their invariance of bundle values for every function of the total cost, matching patterns, recoding of keys on any finite set of slots and its four-port form, and trimming (Layer 3);
- the projection of a full kit to its deck, aggregate weights as closed partition functions, and the regrouping of bundle values over structural configurations (Layer 4);
- transfer along equal multisets, socket counts, inside-matched sockets and the realisation and balance criteria for glued windows (Layer 5); the zipper (Layer 6); boundaries, their number, the factorisation over boundary messages for glued windows and for decks, and its form along any partition of the vertices of a port map (Layer 7); terminal observations, additivity and the counts of lists and multisets (Layer 8);
- cut decks, outer sockets, layouts, descriptors and their bounds (Layer 9); unique decomposition into descriptors (Layer 10); exhibits, their discs, identities, bound and factorised weight (Layer 11); alternatives, catalogs, the expanded deck and its assembly theorem (Layer 12); choices, the bijection onto the configurations over a structural configuration, and the accounting (Layer 13).

Stated by other roadmaps and not restated here:

- NoPatchRuleByDiagonalization: readings (§1.1); port maps, flows exposed on lists, disks, open lifts and panels with any number of terminals (§2.1); cuts for every block size (§2.3); local rules, smallness and partition functions (§3.2); sockets, balance and realisation with §3.3(a)(i)–(ii), kits, kits with heat, the assembly condition, decks and full kits with §3.3(b) (§3.3); configurations, costs, weights, cost gates, κ_φ and bundle values, that a configuration has no repeated record and the bound of 2^n configurations (§3.4); the classes (OL) and (SR) as named statements (§4.1); the inputs (§4.3), none proved here.
- PlanarPricesInPositiveCharacteristic §2.2: induced maps, partitions into connected blocks, k-sparseness and the crossing number; its statements (a) and (b), with the fact that a panel with at least one terminal is limited by 0, which give the unconditional forms of 10.1, 11.1 and 11.3.
- NoPatchRuleByDiagonalizationPartII: port maps on any set; that every panel, with any number of terminals, is limited by 0 (§1.2(d)); renaming of port maps, with the transfer of flows, total areas, connectedness, disks, open lifts and panels, and joins of any family of port maps along stubs, with their connectedness and the additivity of total areas (§1.3); windows with any number of terminals, substitution, glued maps of any family of windows and the theorem that substitution keeps panels (§3.3); the complete routes of (OL) and (SR) (§§3.2 and 4.3), whose statements are cited from PlanarPricesInPositiveCharacteristic §2.2.

Not in this part: the construction of cut decks from panel certificates and separator schemes, the catalogs built from the patch rule, the gate and the schedule of the compression round, which NoPatchRuleByDiagonalizationPartVIII treats. No class of NoPatchRuleByDiagonalization §4.1 and no input of NoPatchRuleByDiagonalization §4.3 is proved here.

Already in the libraries, and cited in 0.1 where the labels name them: (M1) and the last claim of (M5) (Mathlib), and (M2) (Tau Ceti).

Compared in 7.4 and not used by its route: TemperleyLiebOperatorAlgebras §1.6, LowRankRandomizedAndTensorApproximation §6.1 and MeanFieldAndBeliefPropagation §2.2.

## Exact supplier contracts

### From Mathlib

- `Multiset.map_univ_coe` (`Mathlib/Data/Multiset/Fintype.lean`): (M1).
- `Multiset.count_map` (`Mathlib/Data/Multiset/Filter.lean`): multiplicities in (M5); `Fintype.nodup_map_univ_iff_injective` (`Mathlib/Data/Fintype/Defs.lean`): the last claim of (M5), that ⟦f⟧ has no repeated element if and only if f is injective.
- `Equiv.ofFiberEquiv` (`Mathlib/Logic/Equiv/Basic.lean`) and `Equiv.sigmaFiberEquiv` (`Mathlib/Logic/Equiv/Sum.lean`): (M6) and the regrouping of 4.3.
- `Fintype.sum_sigma`, the additive form of `Fintype.prod_sigma` (`Mathlib/Data/Fintype/BigOperators.lean`); `Fintype.sum_equiv`, the additive form of `Fintype.prod_equiv` (`Mathlib/Algebra/BigOperators/Group/Finset/Defs.lean`); `Fintype.prod_sum` (`Mathlib/Algebra/BigOperators/Ring/Finset.lean`), a product of finite sums as a sum over families; `Finset.sum_comm` (`Mathlib/Algebra/BigOperators/Group/Finset/Sigma.lean`): 3.1, 4.3, 7.2 and 7.4.
- `Multiset.toList` (`Mathlib/Data/Multiset/Basic.lean`) and `Nat.card`: the counts of 8.2.
- `finsum` (`Mathlib/Algebra/BigOperators/Finprod.lean`), `Set.BijOn` (`Mathlib/Data/Set/Operations.lean`) and `Relation.ReflTransGen` (`Mathlib/Logic/Relation.lean`): the sums over configurations of 3.1 and 4.2, the bijection of 13.1 and connectedness, as `Suggested.lean` writes them.

### From Tau Ceti

- `Function.exists_equiv_of_occCount_eq` and `Function.occCount_eq_count_map_univ` (`TauCeti/Data/Fintype/Fiber.lean`): two finite families whose values occur equally often differ by a bijection of their index sets, and the number of indices at which a family takes a value is the multiplicity of that value in its multiset of values; together, the forward direction of (M2) (0.1, and through it 5.1).
- `Multiset.map_univ_val_eq_of_equiv` (`TauCeti/Data/Multiset/Fintype.lean`): reindexing a finite family along a bijection keeps its multiset of values, the converse of (M2).
- `Suggested.lean` imports nothing from Tau Ceti: none of these facts enters a headline statement.

### From TauCetiRoadmap.NoPatchRuleByDiagonalization

- §1.1: the readings, entering only through κ_φ (3.1, 4.3).
- §2.1: port maps, flows exposed on a list, disks, open lifts and panels with b terminals for every b ∈ ℕ (1.1, 1.2, 9.2).
- §2.3: cuts of shrink a and block size K for names and keys that need not be injective, K = 0 allowed (9.1, 10.1, 11.3).
- §3.2: local rules, smallness at a width, and partition functions with legs and closed (4.2, Layer 7, 11.4, 12.1).
- §3.3: sockets, balance, realisation and its statements (a)(i) and (a)(ii); kits, kits with heat and the assembly condition; decks and full kits and its statement (b) (Layers 0–6, 9, 10, 12).
- §3.4: configurations, costs, weights, cost gates, κ_φ and bundle values; that a configuration has no repeated record and that there are at most 2^n of them (1.1, 3.1, 4.2, 4.3, 8.1).
- §4.1: the classes (OL) and (SR) as named hypotheses (10.1, 11.1, 11.3).

### From TauCetiRoadmap.PlanarPricesInPositiveCharacteristic

- §2.2: induced maps and partitions into connected blocks (7.4, 10.1), k-sparseness and the crossing number (through the cuts of NoPatchRuleByDiagonalization §2.3); its statement (a), the open lifts (10.1(b), 11.1(b)); its statement (b), sparse minors and that a panel is limited by 0 (11.3).

### From TauCetiRoadmap.NoPatchRuleByDiagonalizationPartII

- Conventions: port maps on any set, with partners, stubs and connectedness by finite chains (0.3, 5.3(i), 10.2).
- §1.2: its statement (d), that every panel, with any number of terminals, is limited by 0 (11.3).
- §1.3: the renamed map along a bijection, carrying flows exposed on a list with their total areas, connectedness, disks, open lifts and panels with any number of terminals (0.2, 5.1); joins of any family of port maps along injective families of stubs, connected exactly when the indices are joined by wired chains if the pieces are connected and nonempty, with total areas additive over a finite family of finite pieces (0.3).
- §3.3: windows with b terminals and k ports for all b, k ∈ ℕ, the relation of substitution, the glued map of any family of windows along an involution of its ports, and its statement (a), that substitution keeps panels for a finite family (0.3, 12.1, 12.3).

### From TauCetiRoadmap.TemperleyLiebOperatorAlgebras

- §1.6: the ice-type partition function as a sum over edge labels of products of vertex entries, for the comparison of 7.4 only.

### From TauCetiRoadmap.LowRankRandomizedAndTensorApproximation

- §6.1: the factorisation of the cut unfolding of a tensor train through one bond, for the comparison of 7.4 only.

### From TauCetiRoadmap.MeanFieldAndBeliefPropagation

- §2.2: belief propagation is exact on trees, for the comparison of 7.4 only.

## References

- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI, commit 25d68c0, 2026. Machine-written, unrefereed, Apache-2.0. Files of the folder NumberTheory/Transcendence/Tensor/Diagonal named per section: GrammarSocket, GrammarKnit, GrammarProject, GrammarZipper, GrammarReplace, DiskWindow, DiskSpec and Map.
