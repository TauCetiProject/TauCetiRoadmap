# Roadmap: no patch rule by diagonalization, part VIII: one compression round and the schedule

**Summary.** The end goals this roadmap serves are, given named inputs, the two statements of DivisorClassesOnSurfacesOverFiniteFields (for smooth projective schemes of dimension at most 2 over finite fields, the classes of line bundles span the Frobenius-fixed part of ℓ-adic H²(1); for abelian varieties over global function fields, Ш is finite and the rank and leading-coefficient formula holds) and the statements on zeros, rank and Ш of ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness. The first two are reached modulo a prime, through PlanarPricesInPositiveCharacteristic, and the others in the dyadic reading, through ArithmeticTensorProductFormula, from the failure of the patch rule that NoPatchRuleByDiagonalization proves by a diagonal argument; this eighth part proves the compression input of that argument: given four classes on maps and certificates, the patch rule implies the compression property, in every reading.

A slab is a panel with b ≥ 1 terminals and a local rule at each vertex; a compression replaces a family of slabs by kits of records with sockets, charged in one cost gate, whose bundle values reproduce every product of slab values up to a tiny error. The proof runs T rounds, each resetting every kit into a cut deck of certified tiles, replacing every part of a configuration by a few alternatives from the patch rule or from cooling, and extending the gate by four coordinates that implement a clipping filter; a round costs an error err(2N) and divides a volume by a = 2^(p+1). The headline theorems, for a reading φ (dyadic, or modulo an integer m ≥ 2):

- *The compression input.* Given the classes of panel certificates, open lifts, sparse minors and bounded-scale separators, if the patch rule holds in φ, then for all p, z, t ∈ ℕ, at every scale with T large, every family of slabs with at least one terminal, at most B(p) vertices and rules small at width B(t) has a compression with parameters z and t in φ; for t ≥ 100 this is the compression property.
- *One round.* Given open lifts and sparse minors, for cut decks with rate 12a and cap K carrying catalogs correct at a width w ≥ 1 for a gate sound at S, with at most N terminals in all: budgeted full kits have a bundle value err(2N)-near that of the outputs under the extended gate, and the outputs are budgeted at every volume N′ with N ≤ a·N′ when 4aK times the number of terminals is at most N and the depth of the round at most S.
- *Clipping.* If B, w ≥ 1, 8B(C + 2) ≤ L and d ≤ 0, and at most N integers x_i each expand in φ over at most 2^(Cw) terms, with the x_i and the coefficients bounded by 2^(Cw), then ω_φ(d)·Π_i x_i is err(CwN)-near the sum of the terms of the expanded product that pass a filter on the exponents.
- *The reset.* Given panel certificates, a kit with heat over finitely many coordinates, well at (K, w, Z, A) with w ≥ 4 and at most A terminals, is refined by the full kit of a cut deck with rate ρ and cap K, ready at (w, Z, A), whenever a separator scheme for (A, ρ, K) has at most (A + 2)^σ letters within the overhead budget.

NoPatchRuleByDiagonalization supplies readings, scales, port maps, local rules and the patch rule, kits, decks and compressions, and names the classes and this input; the planned NoPatchRuleByDiagonalizationPartVII supplies the calculus of records with sockets (projections, refinements, cut decks, descriptors, exhibits, catalogs and their outputs); PlanarPricesInPositiveCharacteristic supplies environments, panel certificates and separator schemes; NoPatchRuleByDiagonalizationPartII supplies windows and substitution.

Below, Layer 0 holds environment sockets; Layers 1–3 the invariants of kits and cut decks, the reset and slabs as kits; Layers 4 and 5 clipping and the extended gate; Layers 6–9 one round; Layers 10–13 the schedule, stages, the plan at large scales (for a = 2^(p+1), if the expansion clause of the patch rule holds at all large widths, the eleven conditions of the plan hold at every scale with T large) and the compression input.

## Conventions

- **Readings and nearness.** A reading φ, its exponent weight ω_φ, its modulus μ_φ and expansion ("x expands as (e_j, v_j)_j in φ") are those of NoPatchRuleByDiagonalization §1.1; ε-nearness in φ, err(n) = 2^(−n) and the calculus (b)(i)–(iv) of nearness are those of its §1.2. Witness: ω_φ(−1) is 1/2 in the dyadic reading and 0 modulo 2, while μ_φ = 2 in both. Every statement below is one statement for both readings. Lean: `Reading`, with `Reading.weight`, `Reading.modulus`, `Reading.Expands` and `Reading.Near`, and `err`.
- **Scales.** Scales, B(i) = 2^(iT), L, N = 2^L and D = N² are those of NoPatchRuleByDiagonalization §1.3; every scale has T > 10^5000. "For all large W" is Mathlib's `Filter.atTop`, and "at every scale with T large" is the filter `Filter.comap` of T along `Filter.atTop`. Lean: `Scale`, with `Scale.B`, `Scale.N` and `Scale.D`.
- **Maps and certificates.** Port maps, their darts, partners, stubs and connectedness are those of the opening of NoPatchRuleByDiagonalization Layer 2; panels with b terminals are those of its §2.1, and cuts of shrink a and block size K for given names those of its §2.3; flows exposed on a list of darts, disks and open lifts along a list are those of its §2.1. Environments of labellings and tests on environments, maps limited by k, partitions into connected blocks and sparseness up to k are those of PlanarPricesInPositiveCharacteristic §2.2. A *panel certificate for (M, b)*, b ≥ 1, is an alphabet of at most (M + b + 2)^1000 letters with a test on environments of pairs (terminal mark or none, letter) and a name in {0, …, M − 1} for every letter, with the three clauses of PlanarPricesInPositiveCharacteristic §2.2(d): on a panel with b terminals and at most M vertices exactly one labelling passes; on a map with terminal marks in which exactly one vertex carries the terminal 0, a passing labelling exists only if the map is a panel with at most M vertices, and then its names are distinct; no labelling passes on a nonempty map in which no vertex carries the terminal 0. A *separator scheme for (M, a, K)* is an alphabet with a test on environments of pairs (name in {0, …, M − 1}, letter) and a key in {0, …, M − 1} for every letter, such that on every finite map with distinct names exactly one labelling passes and the keys of every passing labelling form a cut of shrink a and block size K for the names (PlanarPricesInPositiveCharacteristic §2.2(e)). Lean: `PortMap`, with `PortMap.Connected`; flows as `PortMap.IsFlow`, with `wedge`, `area` and `totalArea`; `PortMap.IsDisk`, `PortMap.LiftsOpenly` and `PortMap.IsPanel`, the terminal 0 being `IsRootMark`; `PortMap.LimitedBy`, `PortMap.IsConnectedPartition`, `PortMap.SparseUpTo` and `PortMap.IsCut`; environments and passing labellings as `PortMap.env` and `PortMap.Passes`; `PanelCertificate` and `SeparatorScheme`.
- **Classes.** (PC), (OL), (SR) and (CS) are the named statements of NoPatchRuleByDiagonalization §4.1, which are PlanarPricesInPositiveCharacteristic §2.2(d), (a), (b) and (e): panel certificates for all M and b ≥ 1; open lifts; sparse minors; for every shrink a some K ≥ 1 and σ with a separator scheme for (M, a, K) of at most (M + 2)^σ letters for every M. A statement "given (X)" takes the class as a hypothesis. The input (I2_φ) of NoPatchRuleByDiagonalization §4.3 is proved in 13.1. Lean: `PanelCertClass`, `OpenLiftClass`, `SparseMinorClass` and `SeparatorClass`.
- **Kits and decks.** Local rules, smallness at a width and partition functions are those of NoPatchRuleByDiagonalization §3.2; sockets, realisation, kits with heat on b ≥ 1 terminals over a set Δ of coordinates, decks and full kits those of its §3.3; configurations at x ∈ {0, 1}^b, costs, weights, cost gates (slopes g, limits l, a coordinate τ), acceptance, the exponent ex_Γ(j, c) = j + c(τ), the coefficient κ_Γ(j, c) (ω_φ(ex_Γ(j, c)) when Γ accepts (j, c), and 0 otherwise), bundle values BV_Γ, slabs within size n′ and width w, compressions and the compression property CP_φ those of its §3.4. The patch rule PR_φ is that of its §3.2. Lean: `LocalRule`, with `LocalRule.Small`, `PortMap.partitionFunction`, `Piece`, with `Piece.value`, and `PatchRule`; `sockets`, `Balanced` and `PortMap.Realises`; the assembly condition and configurations as `Assembles` and `IsConfiguration`; kits with heat as `Kit`, with `Kit.Assembles`, `Kit.IsConfig`, `Kit.cost` and `Kit.weightOf`; decks as `Deck`, with `Deck.Assembles`, `Deck.IsStructConfig` and the full kit `Deck.fullKit`; `CostGate`, with `CostGate.Accepts` and the coefficient `CostGate.coeff`; `bundleValue`; `Slab`, with `Slab.value` and `Slab.Within`; `HasCompression` and `CompressionProperty`.
- **The calculus of records.** Masses, terminal records, projections, refinements, the four-port recoding, trimming, the aggregate weight of a structural configuration of a deck, transfer along equal multisets, socket counts, cut decks, descriptors with their windows, ports, sizes and values, exhibits and their boundaries, alternatives, catalogs, the expanded deck and the bijection of choices are those of the planned NoPatchRuleByDiagonalizationPartVII §§1.1, 2.1, 2.2, 2.4, 3.1–3.3, 4.1–4.3, 5.1, 5.2, 7.1, 8.1, 8.2, 9.1–9.3, 11.1–11.4, 12.1–12.3, 13.1 and 13.2. The names here and there: mass_q(m) is μ_q(m) there; terms(m) is the number of terminal records of m; weight(c), for a structural configuration c of a deck, is its aggregate weight w_L(c); k(d) is the number of ports k_d of a descriptor d; the *output* of a catalog is its expanded deck; back(u) is u↓; expand(j) is the expansion of a choice j; boundary data at width l are the boundaries of width l. Windows with ports and substitution are those of NoPatchRuleByDiagonalizationPartII §3.3. Lean: refinements as `Kit.Refines` and cut decks as `CutDeck`.
- **Notation.** #X is the number of elements of X; [P] is 1 if P holds and 0 otherwise; r ∸ s is truncated subtraction; logarithms are to base 2. In Layers 1–3 the numbers K, w, Z, A, σ and the rate ρ are arbitrary natural numbers; from Layer 5 on, parameters (a, K, M) are fixed (5.1) with ρ = 12a and q = 4a(K + 1); from Layer 10 on, a scale is fixed and N, B(i) and D are those of the scale.
- **Numbering.** The planned NoPatchRuleByDiagonalizationPartIX and NoPatchRuleByDiagonalizationPartX cite this part by paragraph and lettered clause. In such a citation, §N means Layer N and §N(x) its section N.m, x being the m-th letter: §2(b)(i) is 2.2(i), §6(b) is 6.2, §9(d) is 9.4. Section 2.3 has no letter, and Layers 12 and 13 have no letters (§12 is 12.1, §13 is 13.1). Layer 0 and 13.2 have no lettered form.
- **Reading the library.** OAI26lib is the formal library of the repository openai/math at commit 25d68c0, and D is its folder lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal. It is machine-written and unrefereed, read as text and cited by file and declaration; a Locator line names the declarations that prove the statement of its section there, one declaration for both readings. "Route detail: in full" says that the route written in the section is complete from Mathlib, the cited roadmaps and earlier sections.
- **Formal statements.** `Suggested.lean` states, against the pinned Mathlib, in the namespace of this roadmap and with the reading as a parameter, the compression input 13.1 and its form 13.2 for every t, the reset 2.3, clipping 4.4 with its dyadic form 4.3 for real factors, and the plan at large scales 12.1 (the threshold that 13.1 consumes), each section naming its declaration in a sentence "Lean: …". One round on a bundle (9.3 and 9.4) is not stated there: its statement needs catalogs correct for a gate and their outputs, that is descriptors with layouts chosen by choice, windows and substitution (NoPatchRuleByDiagonalizationPartII §3.3), alternatives and the expanded deck of a catalog with its zipper sockets (the planned NoPatchRuleByDiagonalizationPartVII, Layers 9 and 12), the catalog construction of that roadmap rather than a few simple definitions. The integer-arithmetic lemmas 4.2, 5.4 and 8.2, the API, the Checks and the other targets are stated in this README only. A roadmap file imports no other, so the objects of the cited roadmaps that these statements use are restated there as simple definitions, named in the bullets above; a kit there carries a heat at every record, which a compression forgets, and the assembly condition is the separate predicate `Kit.Assembles` (`Deck.Assembles` for a deck), so that the full kit of a deck is a definition. No datum is left as `sorry`.

## Layer 0: Environment sockets

This layer records, for labellings by any alphabet, that the environments of a labelling are exactly the families of environments whose sockets a port map realises. The reset of Layer 2 applies it to its tiles.

### 0.1 Environment sockets over any alphabet

Let Λ be a set. An *environment* over Λ (PlanarPricesInPositiveCharacteristic §2.2) is a centre c ∈ Λ together with a pair (λ_i, p_i) ∈ Λ × {0, 1, 2, 3} at each port i; the environment at v of a labelling ℓ : V → Λ of a port map G has centre ℓ(v) and records at the port i the label ℓ(v′) and the port i′ of the partner (v′, i′) of (v, i), with (v′, i′) = (v, i) at a stub. Define the *socket* of an environment at the port i as the pair ((c, i), (λ_i, p_i)) of keys in Λ × {0, 1, 2, 3}.

Prove: let G be a port map on a finite set V and E_v (v ∈ V) environments over Λ, the dart (v, i) carrying the socket of E_v at i. Then G realises these sockets (NoPatchRuleByDiagonalization §3.3) if and only if, for every v, E_v is the environment at v of the labelling u ↦ centre of E_u. In particular, for every labelling ℓ of G, G realises the family of environments of ℓ.

This statement belongs in NoPatchRuleByDiagonalization, Layer 3 (values in a reading), beside the realisation of sockets of its §3.3, read on the environments of PlanarPricesInPositiveCharacteristic §2.2; it is stated here for every alphabet.

Locator: OAI26lib, D/GrammarSocket.lean (Env.sock, Map.match_env, Map.match_env_of).

*Needs:* NoPatchRuleByDiagonalization §3.3; PlanarPricesInPositiveCharacteristic §2.2.

Route: write c_v for the centre of E_v, and let (v′, i′) be the partner of (v, i). The socket at (v′, i′) is the reverse of ((c_v, i), (λ, p)), the pair E_v records at i, exactly when E_v records (c_(v′), i′) at i and E_(v′) records (c_v, i) at i′. Over all darts the first condition says that every E_v records at every port the centre and port of the partner, which is the claim; the second is the first read at the partner, whose partner is (v, i). At a stub both say that E_v records (c_v, i) at i. The last claim is the converse for the environments of ℓ, whose centres are the values of ℓ.

Route detail: in full.

**Checks.**

- *One vertex.* One vertex v labelled λ with the ports 0 and 1 paired and the ports 2 and 3 stubs: the environment records (λ, 1), (λ, 0), (λ, 2), (λ, 3) at the ports 0, 1, 2, 3, and its sockets ((λ, 0), (λ, 1)), ((λ, 1), (λ, 0)), ((λ, 2), (λ, 2)), ((λ, 3), (λ, 3)) are distinct, so this map is the only one realising them (NoPatchRuleByDiagonalization §3.3(a)(ii)).
- *Ports are needed in the keys.* With sockets (c, λ_i) that forget the ports, the vertex labelled λ with four stubs carries (λ, λ) at every port, and the map pairing the ports 0 and 1 realises the same sockets, although the environment of that map records (λ, 1) at the port 0 and not (λ, 0): the converse would fail.

### Examples

The one-vertex map with two paired ports and its four sockets; keys that forget the ports.

### Dependencies

0.1 uses NoPatchRuleByDiagonalization §3.3 and PlanarPricesInPositiveCharacteristic §2.2.

## Layer 1: Invariants and accounting

This layer names the size invariants that a round keeps, well kits and ready cut decks, the overhead of the reset, and the volume, bill and budget of a tuple of configurations, and proves the lemma that accounts for them.

### 1.1 Well kits

Let K, w, Z, A ∈ ℕ. Define: a kit U with heat on b ≥ 1 terminals over a set Δ (NoPatchRuleByDiagonalization §3.3) is *well at (K, w, Z, A)* when every configuration of U has at most A records, every heat is at most K, every charge has absolute value at most Z, and, for every h ∈ ℕ, at most 2^((h+1)w) records have heat at most h.

API:

- Being well is monotone: a kit well at (K, w, Z, A) is well at (K′, w′, Z′, A′) whenever K ≤ K′, w ≤ w′, Z ≤ Z′ and A ≤ A′.
- A well kit has at most 2^((K+1)w) records (1.5(i)).

Locator: OAI26lib, D/GrammarReset.lean (Well). Lean: `Kit.Well`.

*Needs:* NoPatchRuleByDiagonalization §3.3; NoPatchRuleByDiagonalization §3.4.

Route detail: a definition; the monotonicity is read off it.

**Checks.**

- *The record clause is graded by heat.* Records with the heats 0, 1, 1, 1 meet the record clause at w = 1 (at most 2^1 records of heat 0, at most 2^2 of heat at most 1, at most 2^(h+1) for every h), with 4 > 2^w records in all: the clause bounds the records of heat at most h by 2^((h+1)w), not all records by 2^w.

### 1.2 Ready cut decks

Let K, w, Z, A ∈ ℕ and ρ ∈ ℕ. Define: a cut deck 𝒟 with rate ρ and cap K (NoPatchRuleByDiagonalizationPartVII §9.1) is *ready at (w, Z, A)* when its structural configurations have at most A records, every heat is at most K, every charge has absolute value at most Z, (#records + 2)^K ≤ 2^w, the rule of every record is small at width (K + 1)·2w, the rule of every record of heat 0 is small at width 2w, and the rule of a record r has at most 2^((heat(r)+1)w) states.

API:

- Every rule of a ready deck is small at width 1000(K + 1)·2w, as (K + 1)·2w ≤ 1000(K + 1)·2w; when K is the cap of parameters (5.1), this width is bits(w), the width of the bounded alternatives of 6.1. The width 2w at heat 0 is the one at which 6.3 applies the patch rule to a part.

Locator: OAI26lib, D/GrammarReset.lean (Ready). Lean: `CutDeck.Ready`.

*Needs:* NoPatchRuleByDiagonalization §3.2; NoPatchRuleByDiagonalizationPartVII 9.1.

Route detail: a definition.

**Checks.**

- *Cap 0.* At K = 0 the clause (#records + 2)^K ≤ 2^w reads 1 ≤ 2^w and bounds nothing; the count of 1.5(v) asks K ≥ 1, and then a ready deck has at most 2^w − 2 records.

### 1.3 The overhead of a reset

Define, for K, σ, A, Z, d ∈ ℕ, overhead(K, σ, A, Z, d) = (ℓ·(4ℓ)^4 + 2)^K, where ℓ = (A + 1)·2(K + 1)·(2Z + 1)^d·(2A + 2)^1000·(A + 2)^σ. In 2.2(v), ℓ bounds the labels of a reset deck and ℓ·(4ℓ)^4 its tiles; σ is the exponent of the letters of a separator scheme and d the number of coordinates.

Prove: overhead is nondecreasing in A, in Z and in d.

Locator: OAI26lib, D/GrammarReset.lean (overhead, overhead_mono). Lean: `overhead`.

*Needs:* nothing beyond the libraries.

Route: every factor of ℓ is a nondecreasing function of A, Z and d with values in ℕ, and so is t ↦ (t·(4t)^4 + 2)^K.

Route detail: in full.

**Checks.**

- *A computed value.* At (K, σ, A, Z, d) = (1, 0, 0, 0, 0), ℓ = 1·4·1·2^1000·1 = 2^1002 and overhead = 2^1002·(2^1004)^4 + 2 = 2^5018 + 2; the budget overhead ≤ 2^w of Layer 2 then asks w ≥ 5019.
- *K = 0.* overhead(0, σ, A, Z, d) = 1 for all σ, A, Z, d.

### 1.4 Volumes, bills and budgets

Let I be a finite set and, for i ∈ I, U_i a kit with heat or a deck on b_i terminals over Δ, x_i ∈ {0, 1}^(b_i) and c_i a configuration of U_i at x_i (a structural configuration, for a deck); let q ∈ ℕ. Define volume_q(c) = Σ_i mass_q(c_i) and bill(c) = Σ_i cost(c_i) ∈ ℤ^Δ. For a cost gate Γ on Δ, j ∈ ℤ, N ∈ ℕ and a predicate P on ℤ, the family (U_i) is *budgeted at (Γ, x, j, q, N, P)* when every tuple c of configurations at x with Γ accepting (j, bill(c)) has volume_q(c) ≤ N and P(ex_Γ(j, bill(c))).

API:

- A budget is monotone: budgeted at (Γ, x, j, q, N, P) implies budgeted at (Γ, x, j, q, N′, P′) for N ≤ N′ and P ⊆ P′.

Locator: OAI26lib, D/GrammarReset.lean (volume, bill, Budgeted).

*Needs:* NoPatchRuleByDiagonalization §3.4; NoPatchRuleByDiagonalizationPartVII 1.1.

Route detail: a definition.

**Checks.**

- *The empty family.* For I empty the only tuple is the empty one, with volume 0 and bill 0, and ex_Γ(j, 0) = j: the family is budgeted at (Γ, x, j, q, N, P) exactly when Γ rejects (j, 0) or P(j) holds.
- *q = 0.* mass_0 counts the records of heat 0 (0⁰ = 1), so volume_0 does not bound the number of records: a record of heat 1 has volume_0 equal to 0. The bound of 1.5(ii) asks q ≥ 1.

### 1.5 The accounting lemma

Prove, for tuples as in 1.4:

- (i) A kit well at (K, w, Z, A) has at most 2^((K+1)w) records.
- (ii) For q ≥ 1, Σ_i #c_i ≤ volume_q(c).
- (iii) Projections π_i from the unweighted kit of U_i to that of U′_i (NoPatchRuleByDiagonalizationPartVII §2.1), for kits with heat or decks U_i and U′_i, keep volume and bill: the tuple of the images of the c_i has the volume_q and the bill of c. So if (U′_i) is budgeted at some data, (U_i) is budgeted at the same data.
- (iv) If the full kits of decks 𝒟_i are budgeted at (Γ, x, j, q, N, P), every tuple c of structural configurations at x with Γ accepting (j, bill(c)) and Π_i weight(c_i) ≠ 0 has volume_q(c) ≤ N.
- (v) *Count.* Let the 𝒟_i be cut decks with rate ρ and cap K ≥ 1, ready at (w, Z, A), with q, w ≥ 1 and Σ_i b_i ≤ N. Then every set of tuples of structural configurations at fixed bits x, each of volume_q at most N, has at most 2^(2wN) elements.
- (vi) *Trim.* If U is well at (K, w, Z, A), (K + 1)w + 3 ≤ W′ and Z ≤ 2^h, its trimmed kit (NoPatchRuleByDiagonalizationPartVII §3.3) has at most 2^(W′) records, a finite set of at most 2^(W′) keys and charges of absolute value at most 2^h. At W′ = B(t + 100) and h = B(1) these are the size conditions of a compression (NoPatchRuleByDiagonalization §3.4).

Locator: OAI26lib, D/GrammarReset.lean (Well.card, size_le_volume, volume_proj, bill_proj, Budgeted.of_proj, Budgeted.on_deck, card_le_terms, Ready.count, Well.tiny_trim) and D/GrammarSpec.lean (Grammar.Tiny).

*Needs:* 1.1, 1.2, 1.4; NoPatchRuleByDiagonalization §3.3; NoPatchRuleByDiagonalization §3.4; NoPatchRuleByDiagonalizationPartVII 2.1; NoPatchRuleByDiagonalizationPartVII 2.2; NoPatchRuleByDiagonalizationPartVII 3.3; NoPatchRuleByDiagonalizationPartVII 4.1; NoPatchRuleByDiagonalizationPartVII 4.2; NoPatchRuleByDiagonalizationPartVII 8.1; NoPatchRuleByDiagonalizationPartVII 8.2; Mathlib `Nat.card`.

Route: (i) every record has heat at most K, so the record clause at h = K counts them all. (ii) #m ≤ mass_q(m) for q ≥ 1 (NoPatchRuleByDiagonalizationPartVII §8.1(d)), summed over i. (iii) A projection keeps masses and costs record by record (NoPatchRuleByDiagonalizationPartVII §2.2(b)) and sends configurations at x to configurations at x; an accepted tuple of the U_i gives an accepted tuple of the U′_i with the same volume and exponent. (iv) A nonzero aggregate weight gives, for each i, a configuration u_i of the full kit over c_i (NoPatchRuleByDiagonalizationPartVII §4.2(a)); forgetting the state is a projection (§4.1(a) there), so (u_i) has the volume and the bill of c by (iii), and the budget applies to it. (v) #records + 2 ≤ (#records + 2)^K ≤ 2^w as K ≥ 1, so each deck has at most 2^w − 2 records. A tuple is determined by its family of multisets of records, of total size at most its volume, so at most N by (ii); #I ≤ Σ_i b_i ≤ N as b_i ≥ 1; NoPatchRuleByDiagonalizationPartVII §8.2(iii) with m = 2^w − 2 gives at most (2^w)^(N + #I) ≤ 2^(2wN). (vi) By (i) there are at most 2^((K+1)w) ≤ 2^(W′) records; the trimmed kit has at most 8·#records ≤ 2^((K+1)w + 3) keys (NoPatchRuleByDiagonalizationPartVII §3.3); the charges are those of U.

Route detail: in full.

**Checks.**

- *Count at N = 0.* Σ_i b_i ≤ 0 forces I to be empty, as b_i ≥ 1, and the only tuple is the empty one: 1 = 2^0 element.
- *(iv) needs a nonzero weight.* Let a deck have one record r with the terminal 0 and the sockets (0, 0), (1, 1), (2, 2), (3, 3), and a rule with one state carrying the message (0, 1) at the port 2. The four sockets of r are distinct and their own reverses, so its only realisation has four stubs, and {r} is a structural configuration. At a stub the paired socket ((2, 0), (2, 1)) is not its own reverse, and no other dart carries its reverse, so no configuration of the full kit lies over {r}: the aggregate weight of {r} is 0, the full kit has no configuration, and it is budgeted at N = 0 while volume_1({r}) = 1.

### Examples

The record clause with heats 0, 1, 1, 1; a ready deck with cap 0; overhead(1, 0, 0, 0, 0) = 2^5018 + 2; the empty family and q = 0; the count at N = 0; a structural configuration of weight 0 with no lift.

### Dependencies

1.1 uses NoPatchRuleByDiagonalization §3.3 and NoPatchRuleByDiagonalization §3.4. 1.2 uses NoPatchRuleByDiagonalization §3.2 and NoPatchRuleByDiagonalizationPartVII 9.1. 1.3 uses only the libraries. 1.4 uses NoPatchRuleByDiagonalization §3.4 and NoPatchRuleByDiagonalizationPartVII 1.1. 1.5 uses 1.1, 1.2, 1.4, NoPatchRuleByDiagonalization §3.3, NoPatchRuleByDiagonalization §3.4, NoPatchRuleByDiagonalizationPartVII 2.1, NoPatchRuleByDiagonalizationPartVII 2.2, NoPatchRuleByDiagonalizationPartVII 3.3, NoPatchRuleByDiagonalizationPartVII 4.1, NoPatchRuleByDiagonalizationPartVII 4.2, NoPatchRuleByDiagonalizationPartVII 8.1, NoPatchRuleByDiagonalizationPartVII 8.2 and Mathlib.

## Layer 2: The reset

This layer replaces a kit by a cut deck whose records are tiles certified at radius one by a panel certificate and a separator scheme, as an exact refinement: the information of a record is demoted to the state of a local rule, and the structural layer keeps only profiles and certificates.

Standing setting of the layer: given (PC), let U be a kit with heat on b ≥ 1 terminals over a finite set Δ, well at (K, w, Z, A) with w ≥ 4 and b ≤ A; let 𝒮 be a separator scheme for (A, ρ, K) with at most (A + 2)^σ letters, and assume overhead(K, σ, A, Z, #Δ) ≤ 2^w.

### 2.1 The reset deck

Construct:

- a panel certificate 𝒫 for (A, b), given by (PC);
- messages: by NoPatchRuleByDiagonalizationPartVII §3.2(c), applied to the records of U with the predicate "heat 0", pairs s(r, i) ∈ ℕ² such that s(r, i) is the swap of s(r′, i′) exactly when the socket of r at i is the reverse of that of r′ at i′, with both numbers below 2^((K+1)·2w), and below 2^(2w) when r has heat 0;
- the *profile* of a record r: its terminal, its bit, its heat in {0, …, K} and its charges in {−Z, …, Z}^Δ; a *label*: a profile, a letter of 𝒫 and a letter of 𝒮; a *tile*: an environment of labels (0.1) at which the test of 𝒫 holds on the environment of the pairs (terminal of the profile, 𝒫-letter) and the test of 𝒮 on that of the pairs (𝒫-name of the 𝒫-letter, 𝒮-letter);
- the *reset deck* 𝒟 on b terminals over Δ: its records are the tiles, with the terminal, bit, heat and charges of the profile of the centre; its keys are the pairs (label, port), and its socket at the port i of a tile is the socket of the environment at i (0.1); the rule at a tile has as states the records of U whose profile is that of the centre, the message s(r, i) of the state r at the port i, and the weight of r in U; the name of a tile is the 𝒫-name of the 𝒫-letter of its centre, its part the 𝒮-key of the 𝒮-letter of its centre, and the peer of a key (label, port) is the 𝒮-key of the label.

API:

- The pairs s and the sockets of U have the same matching pattern, so a port map realises records of U exactly when it realises their messages, read as sockets over ℕ (NoPatchRuleByDiagonalizationPartVII §3.2(a)).
- The peer of the first key of the socket of a tile at any port is the part of the tile, the first key being (centre, port).

Locator: OAI26lib, D/GrammarReset.lean (Reset, Reset.profile, Reset.Label, Reset.test, Reset.Tile, Reset.rule, Reset.deck, reset) and D/GrammarSocket.lean (Env.sock).

*Needs:* 0.1, 1.1, 1.5; NoPatchRuleByDiagonalization §3.2; NoPatchRuleByDiagonalization §3.3; NoPatchRuleByDiagonalization §4.1; NoPatchRuleByDiagonalizationPartVII 3.2; NoPatchRuleByDiagonalizationPartVII 9.1; PlanarPricesInPositiveCharacteristic §2.2.

Route: the recoding of NoPatchRuleByDiagonalizationPartVII §3.2(c) gives numbers below 16·#records, and below 8·#{records of heat 0} at the records of heat 0. By 1.5(i), 16·#records ≤ 2^((K+1)w + 4) ≤ 2^((K+1)·2w), as (K + 1)w ≥ 4; by 1.1 at h = 0, 8·#{records of heat 0} ≤ 2^(w+3) ≤ 2^(2w), as w ≥ 3.

Route detail: in full.

**Checks.**

- *The message bounds.* The step 2^((K+1)w + 4) ≤ 2^((K+1)·2w) asks (K + 1)w ≥ 4, which w ≥ 4 gives: at K = 1 and w = 1 a kit well at (1, 1, Z, A) may have 2^((K+1)w) = 4 records, all of heat 1, and the recoding bound 16·4 = 2^6 exceeds 2^((K+1)·2w) = 2^4, while at K = 0 and w = 4 the step is the equality 2^8 = 2^8. At heat 0 the step 2^(w+3) ≤ 2^(2w) holds from w = 3 on, with equality at w = 3.

### 2.2 Tiles certify panels and cuts

Prove, in the setting of the layer:

- (i) A port map G on a finite set V realises tiles f : V → tiles if and only if each f(v) is the environment at v of the labelling v ↦ centre of f(v).
- (ii) If V is finite and nonempty, G realises f and at most one f(v) has the terminal 0, then distinct darts carry distinct sockets, G is a panel for the terminals of the f(v), the names are injective, the parts form a cut of shrink ρ and block size K for the names (NoPatchRuleByDiagonalization §2.3), and #V ≤ A.
- (iii) If V is finite, #V ≤ A and G is a panel for the terminals of a family a : V → profiles, then exactly one f : V → tiles whose centres have the profiles a(v) is realised by G.
- (iv) 𝒟 is a cut deck with rate ρ and cap K (NoPatchRuleByDiagonalizationPartVII §9.1), and its full kit refines U (NoPatchRuleByDiagonalizationPartVII §3.1) through the map (tile, state r) ↦ r.
- (v) 𝒟 is ready at (w, Z, A), and (#tiles + 2)^K ≤ overhead(K, σ, A, Z, #Δ).

Locator: OAI26lib, D/GrammarReset.lean (Reset.realize, Reset.pass, Reset.sound, Reset.unique_lift, Reset.deck, Reset.proj, Reset.refines, Reset.deck_heat, Reset.states, Reset.footprint, Reset.ready).

*Needs:* 0.1, 1.1, 1.2, 1.3, 1.5, 2.1; NoPatchRuleByDiagonalization §2.1; NoPatchRuleByDiagonalization §2.3; NoPatchRuleByDiagonalization §3.3; NoPatchRuleByDiagonalizationPartVII 1.1; NoPatchRuleByDiagonalizationPartVII 2.1; NoPatchRuleByDiagonalizationPartVII 2.4; NoPatchRuleByDiagonalizationPartVII 3.1; NoPatchRuleByDiagonalizationPartVII 3.2; NoPatchRuleByDiagonalizationPartVII 9.1; PlanarPricesInPositiveCharacteristic §2.2.

Route: (i) is 0.1 with the labels as alphabet. (ii) By (i) the labels of the centres form a labelling whose environments are the tiles, so its 𝒫-letters pass the test of 𝒫 and its 𝒮-letters that of 𝒮 at every vertex. V is nonempty, so the third clause of 𝒫 gives a vertex with the terminal 0, hence exactly one; the second clause makes G a panel for the terminals, with at most A vertices and distinct names; the clause of 𝒮 on passing labellings then makes the parts a cut of shrink ρ and block size K. Equal sockets at two darts have the same first key (centre, port), hence the same name, hence the same vertex, and the same port. (iii) The first clause of 𝒫 gives exactly one passing family c of 𝒫-letters on the panel marked by the terminals of a, and its names are distinct by the second clause; the first clause of 𝒮 gives exactly one passing family s of 𝒮-letters for these names; the environments of the labelling (a, c, s) are tiles realised by G (0.1). Every realised f with the profiles a has, by (i), centres forming a labelling that passes both tests, so its letters are c and s. (iv) The assembly condition and the guarantee of a cut deck are (ii), and the peer of a first key is the part (2.1). The map (tile, state r) ↦ r keeps terminal, bit, heat and charges, the state having the profile of the centre, keeps weights, and sends reverse sockets of the full kit to reverse sockets of U, by the matching pattern of the messages (2.1): it is a projection (NoPatchRuleByDiagonalizationPartVII §2.1). For bijectivity, apply the unique-lift criterion (NoPatchRuleByDiagonalizationPartVII §2.4): let a port map G on a finite set W realise f : W → records of U, with the multiset of the f(w) a configuration of U. It has at most A records (1.1), G is a panel for its terminals (NoPatchRuleByDiagonalizationPartVII §1.1), and (iii) gives the unique tiles t with the profiles of f; the lift (t, f) is realised, its messages being matched as the sockets of U are, and every realised lift has first components t by (iii). (v) Sizes by (ii); heats and charges by the profiles; the states of a tile of heat h are records of U of heat h, at most 2^((h+1)w) ≤ 2^((K+1)·2w) of them (1.1), and at most 2^w ≤ 2^(2w) at heat 0; messages by 2.1; weights are those of U. Labels number at most (b + 1)·2(K + 1)·(2Z + 1)^#Δ·(A + b + 2)^1000·(A + 2)^σ ≤ ℓ, as b ≤ A, and tiles at most ℓ·(4ℓ)^4, an environment being a centre and four pairs of a label and a port; so (#tiles + 2)^K ≤ overhead(K, σ, A, Z, #Δ) ≤ 2^w.

Route detail: in full.

**Checks.**

- *At most one root.* At b = 1 and A ≥ 1, the one-vertex panel with four stubs and the terminal 0 has a passing labelling (first clauses of 𝒫 and 𝒮), whose environment is a tile t carrying the terminal 0. Two copies of t at the two vertices of the map with only stubs are realised by it, each vertex recording itself at every port; that map is not connected, so not a panel, and the two names agree. So (ii) needs at most one f(v) with the terminal 0.
- *Nonempty V in (ii).* On the empty set the empty family of tiles is realised by the empty map, which is not a panel for b ≥ 1 terminals; (ii) asks V nonempty, and (iii) never meets the empty set, as a panel with b ≥ 1 terminals has a vertex.

### 2.3 The reset theorem

Prove: given (PC), let U be a kit with heat on b ≥ 1 terminals over a finite set Δ, well at (K, w, Z, A) with w ≥ 4 and b ≤ A, and let some separator scheme for (A, ρ, K) have at most (A + 2)^σ letters, with overhead(K, σ, A, Z, #Δ) ≤ 2^w. Then some cut deck with rate ρ and cap K, ready at (w, Z, A), has a full kit that refines U.

Locator: OAI26lib, D/GrammarReset.lean (reset). Lean: `reset`.

*Needs:* 1.1, 1.2, 1.3, 2.1, 2.2; NoPatchRuleByDiagonalization §4.1.

Route: the reset deck of 2.1, by 2.2(iv) and (v).

Route detail: in full.

### Examples

A root forced by the third clause of the panel certificate; the empty family of tiles; the message bounds at w = 4.

### Dependencies

2.1 uses 0.1, 1.1, 1.5, NoPatchRuleByDiagonalization §3.2, NoPatchRuleByDiagonalization §3.3, NoPatchRuleByDiagonalization §4.1, NoPatchRuleByDiagonalizationPartVII 3.2, NoPatchRuleByDiagonalizationPartVII 9.1 and PlanarPricesInPositiveCharacteristic §2.2. 2.2 uses 0.1, 1.1, 1.2, 1.3, 1.5, 2.1, NoPatchRuleByDiagonalization §2.1, NoPatchRuleByDiagonalization §2.3, NoPatchRuleByDiagonalization §3.3, NoPatchRuleByDiagonalizationPartVII 1.1, NoPatchRuleByDiagonalizationPartVII 2.1, NoPatchRuleByDiagonalizationPartVII 2.4, NoPatchRuleByDiagonalizationPartVII 3.1, NoPatchRuleByDiagonalizationPartVII 3.2, NoPatchRuleByDiagonalizationPartVII 9.1 and PlanarPricesInPositiveCharacteristic §2.2. 2.3 uses 1.1, 1.2, 1.3, 2.1, 2.2 and NoPatchRuleByDiagonalization §4.1.

## Layer 3: Slabs as kits

This layer writes a slab as a kit on one coordinate, whose configurations are the matched state choices of the slab, and gives the bundle values and budgets of slab kits at the initial gate.

### 3.1 The kit of a slab

Let S be a slab with b ≥ 1 terminals within size A and width u (NoPatchRuleByDiagonalization §3.4), on the vertex set V of its panel. Define its *kit*: the records are the pairs (v, y), y a state of the rule of v, with the terminal of v and the bit of y; the keys are the pairs of a dart and a natural number, and the socket of (v, y) at the port i is (((v, i), h), (d′, h′)), where d′ is the partner of (v, i) and (h, h′) the message of y at i; Δ is one point, with charge 0; every heat is 0; the weight of (v, y) is that of y.

Prove:

- (a) The kit satisfies the assembly condition, so it is a kit with heat. A configuration at x has exactly one record over each vertex; the configurations at x correspond bijectively to the choices of a state at every vertex whose messages match at every dart, stubs included (NoPatchRuleByDiagonalization §3.2), with the bits x at the terminals; and S(x) is the sum of their weights.
- (b) Configurations have #V ≤ A records, their masses equal their sizes, and the kit is well at (K, w, Z, A) for all K and Z when A·2^u ≤ 2^w.

Locator: OAI26lib, D/GrammarReset.lean (card_semidirect, Init.socket, Init.uniform, Init.canonical, Init.kit, Init.good_iff, Init.value, Init.size, Init.mass, Init.well, Init.cost).

*Needs:* 1.1; NoPatchRuleByDiagonalization §2.1; NoPatchRuleByDiagonalization §3.2; NoPatchRuleByDiagonalization §3.3; NoPatchRuleByDiagonalization §3.4; NoPatchRuleByDiagonalizationPartVII 1.1; NoPatchRuleByDiagonalizationPartVII 5.1; NoPatchRuleByDiagonalizationPartVII 5.2.

Route: (a) The socket of (v, i) is reversed only by that of its partner, which only records over the vertex of the partner carry. So in a balanced multiset the numbers of records over the two ends of an edge agree (NoPatchRuleByDiagonalizationPartVII §5.2, applied to the vertices of the records with the pairs of darts as sockets), and, the panel being connected, all these numbers are equal; a nonempty balanced multiset with at most one record over the vertex of the terminal 0 therefore has exactly one record over every vertex. For a placement f : W → records on a nonempty finite set W, realised by a port map and with at most one record at the terminal 0, the map w ↦ vertex of f(w) and the identity of V are therefore two placements of one multiset for the sockets ((v, i), partner of (v, i)). The second is realised by the map of S, a panel with distinct sockets at distinct darts, so the first is realised by a panel with distinct sockets (NoPatchRuleByDiagonalizationPartVII §5.1), and so is f, whose sockets extend these. A configuration is thus placed on V itself, one state at each vertex, and the map realising it is the map of S (NoPatchRuleByDiagonalization §3.3(a)(ii)), along which the messages of the states match; conversely such a choice is realised by the map of S. (b) There are at most A·2^u records, all of heat 0, and masses of records of heat 0 are 1.

Route detail: in full.

**Checks.**

- *A one-vertex slab.* One vertex with four stubs and the terminal 0, with two states of weights 1 and −1, bits 0 and 1, and the message (0, 0) at every port (NoPatchRuleByDiagonalization §3.4, Checks): its kit has the two records (v, y₁) and (v, y₂); each is a configuration, at x = 0 and x = 1 respectively, and the weights give S(0) = 1 and S(1) = −1.
- *Messages at stubs.* If the second state carried (0, 1) at the port 2, its socket there, (((v, 2), 0), ((v, 2), 1)), would not be its own reverse, so (v, y₂) would lie in no configuration and S(1) = 0, as the matching at a stub of NoPatchRuleByDiagonalization §3.2 says.

### 3.2 The initial gate

Let Γ₀ be the cost gate on the one coordinate with slope 1 and limit 0. Prove: for slabs S_i (i ∈ I, I finite) with b_i ≥ 1 terminals within size A and width u, bits x_i and j ≤ 0, the bundle value of their kits with Γ₀ at (x, j) is ω_φ(j)·Π_i S_i(x_i); and if (Σ_i b_i)·A ≤ N, these kits are budgeted at (Γ₀, x, j, q, N, P) for every q ∈ ℕ and every predicate P that holds everywhere.

Locator: OAI26lib, D/GrammarReset.lean (Init.gate, Init.bundle, Init.budgeted).

*Needs:* 1.4, 3.1; NoPatchRuleByDiagonalization §1.1; NoPatchRuleByDiagonalization §3.4; Mathlib `Fintype.prod_sum`.

Route: costs vanish, and Γ₀ accepts (j, 0) exactly when j ≤ 0, with exponent j; so the bundle value is ω_φ(j)·Π_i Σ_c weight(c), which is ω_φ(j)·Π_i S_i(x_i) by 3.1(a), after expanding the product of sums (`Fintype.prod_sum`). A tuple has volume Σ_i #c_i ≤ #I·A ≤ (Σ_i b_i)·A by 3.1(b).

Route detail: in full.

**Checks.**

- *j > 0 is excluded.* At j = 1 the gate Γ₀ rejects (1, 0), so the bundle value is 0, while ω_φ(1)·Π_i S_i(x_i) is 2·Π_i S_i(x_i) in the dyadic reading: the statement asks j ≤ 0.
- *No slab.* For I empty both sides are ω_φ(j).

### Examples

The one-vertex slab with two states and its kit; a message that blocks a stub; Γ₀ at j = 1; the empty family.

### Dependencies

3.1 uses 1.1, NoPatchRuleByDiagonalization §2.1, NoPatchRuleByDiagonalization §3.2, NoPatchRuleByDiagonalization §3.3, NoPatchRuleByDiagonalization §3.4, NoPatchRuleByDiagonalizationPartVII 1.1, NoPatchRuleByDiagonalizationPartVII 5.1 and NoPatchRuleByDiagonalizationPartVII 5.2. 3.2 uses 1.4, 3.1, NoPatchRuleByDiagonalization §1.1, NoPatchRuleByDiagonalization §3.4 and Mathlib.

## Layer 4: Clipping a product of expansions

This layer shows that a product of expansions may be replaced by the sum of the terms of the expanded product that pass a filter on the exponents, with an explicit error in the dyadic reading and exactly modulo m. In this layer B, L, w, N and C are natural numbers.

### 4.1 The clipping predicate

Define, for d ∈ ℤ and integers e_i (i in a finite set I): *Clip(B, L, w, N; d, e)* holds when −LwN ≤ d, B·#{i : 2e_i ≤ −Lw} ≤ N and d + Σ_i e_i ≤ 0.

Locator: OAI26lib, D/Clip.lean (Clip). Lean: `Clip`.

*Needs:* nothing beyond the libraries.

Route detail: a definition.

**Checks.**

- *The empty product.* For I empty, Clip(B, L, w, N; d, ()) holds exactly when −LwN ≤ d ≤ 0.

### 4.2 The clipping lemma

Prove: if Clip(B, L, w, N; d, e), e_i ≥ −Lw for every i and #I ≤ N, then d + Σ_i e_i ≥ −2LwN; and, if also L, w ≥ 1, then B·#{i : 2BLw ≤ e_i} ≤ N.

Locator: OAI26lib, D/Clip.lean (Clip.lower, Clip.high_bound).

*Needs:* 4.1.

Route: sum e_i ≥ −Lw over I, which gives Σ_i e_i ≥ −LwN, and add −LwN ≤ d. For the tail, [2BLw ≤ e_i]·2BLw ≤ e_i + Lw for every i; summing, 2BLw·#{i : 2BLw ≤ e_i} ≤ Σ_i e_i + LwN ≤ −d + LwN ≤ 2LwN, and divide by 2Lw > 0.

Route detail: in full.

**Checks.**

- *Random instances.* On 2,072 random instances satisfying Clip, with B ≤ 3, 1 ≤ L ≤ 6, 1 ≤ w ≤ 3, N ≤ 5 and e_i ≥ −Lw, both conclusions hold (computed, exact integers).
- *e_i ≥ −Lw is needed.* With I = {1}, N = B = L = w = 1, d = 0 and e_1 = −5, Clip holds (−1 ≤ 0, one low factor and 1·1 ≤ 1, −5 ≤ 0), while d + e_1 = −5 < −2 = −2LwN.

### 4.3 Clipping in the dyadic reading

Prove: let B, w ≥ 1, 8B(C + 2) ≤ L, d ≤ 0 and #I ≤ N; for each i ∈ I let J_i be a finite set with #J_i ≤ 2^(Cw), x_i a real number with |x_i| ≤ 2^(Cw), and v_i(j), e_i(j) integers with |v_i(j)| ≤ 2^(Cw) and x_i = Σ_(j∈J_i) 2^(e_i(j))·v_i(j). Then 2^d·Π_i x_i is err(CwN)-near modulo 2 to the sum of 2^(d + Σ_i e_i(j_i))·Π_i v_i(j_i) over the tuples (j_i) ∈ Π_i J_i with Clip(B, L, w, N; d, (e_i(j_i))_i).

Locator: OAI26lib, D/Clip.lean (prod_two_zpow, err_eq_zpow, abs_prod_le_two_zpow, abs_sum_le_two_zpow, Near.omit_pos, Near.omit_pos_sum, clip_prod). Lean: `clip_dyadic`.

*Needs:* 4.1; NoPatchRuleByDiagonalization §1.2; Mathlib `Fintype.prod_sum`; Mathlib `Finset.abs_sum_le_sum_abs`.

Route: if d < −LwN, no tuple is kept, and |2^d·Π_i x_i| ≤ 2^(d + CwN) ≤ 2^(−CwN), as L ≥ 2C. Otherwise 2^d·Π_i x_i is the sum over all tuples (`Fintype.prod_sum`). Call j *low* for i when 2e_i(j) ≤ −Lw, so that e_i(j) ≤ −4B(C + 2)w. The low part of x_i, the sum over its low j, has absolute value at most 2^(Cw)·2^(Cw − 4B(C+2)w) ≤ 2^(−2B(C+2)w), and the rest at most 2^(Cw + 1). Group the tuples whose set R of indices with a low choice has B·#R > N by R: a group sums to Π_(i∈R) (low part of x_i)·Π_(i∉R) (rest of x_i), of absolute value at most 2^(N(Cw+1) − 2N(C+2)w) ≤ 2^(−CwN − N); over at most 2^N sets R the dropped sum is at most 2^(−CwN), and 2^d ≤ 1. The tuples left satisfy the first two clauses of Clip; among them a tuple with d + Σ_i e_i(j_i) > 0 contributes an even integer, and dropping these changes the sum by an element of 2ℤ, with error 0. Add the errors (NoPatchRuleByDiagonalization §1.2(b)(i)).

Route detail: in full.

**Checks.**

- *Random instances.* On 2,940 random instances with B ∈ {1, 2}, C = w = 1, L ∈ {24B, 24B + 3}, N ≤ 3, at most two terms per factor and exponents down to −3L, the nearness holds in exact rational arithmetic (computed).
- *A deep exponent.* With B = C = w = N = 1, L = 24, one factor x_1 = 1 = 2^0·1 and d = −25 < −LwN, no tuple is kept: 2^(−25) is err(1)-near 0, as 2^(−25) ≤ 1/2.
- *8B(C + 2) ≤ L is needed.* With B = 2, C = 2, w = N = 1, d = 0 and one factor x_1 = 3/2 = 2^(−1)·3, but L = 2 in place of 8B(C + 2) = 64: the only tuple has 2·(−1) ≤ −Lw, so B·1 = 2 > N and it is dropped, and 3/2 is not err(2)-near 0 modulo 2, its distance to 2ℤ being 1/2 > 1/4. With L = 64 the same tuple is kept, as 2·(−1) > −64, and the sum is exact (computed).

### 4.4 Clipping in every reading

Prove: in the setting of 4.3 with x_i ∈ ℤ and, in place of the identity x_i = Σ_j 2^(e_i(j))·v_i(j), each x_i expanding as (e_i(j), v_i(j))_(j∈J_i) in reading φ, ω_φ(d)·Π_i x_i is err(CwN)-near in φ to the sum of ω_φ(d + Σ_i e_i(j_i))·Π_i v_i(j_i) over the tuples (j_i) ∈ Π_i J_i with Clip(B, L, w, N; d, (e_i(j_i))_i).

Locator: OAI26lib, D/Clip.lean (expands_prod). Lean: `clip_expands`.

*Needs:* 4.1, 4.3; NoPatchRuleByDiagonalization §1.1; NoPatchRuleByDiagonalization §1.2.

Route: in the dyadic reading this is 4.3. Modulo m every e_i(j) is 0. If d = 0, Clip(B, L, w, N; 0, 0) holds for every tuple, as Lw ≥ 1, and Π_i x_i − Σ over all tuples of Π_i v_i(j_i) = Π_i x_i − Π_i Σ_j v_i(j) is divisible by m, the product of the congruences x_i ≡ Σ_j v_i(j); if d < 0, ω_φ vanishes on both sides. The bounds on x, v and J are not used modulo m. This is the first of the two proofs of this roadmap that split by the reading (NoPatchRuleByDiagonalization §1.1, where the readings act); the second is 6.3(i).

Route detail: in full.

**Checks.**

- *Random instances modulo m.* On 2,000 random instances modulo 2, 3 and 5 with N ≤ 3, at most two terms per factor and d ∈ {0, −1, −5}, the nearness holds, with error 0 (computed).
- *A computed value modulo 3.* With x_1 = 4 expanding as ((0, 1), (0, 0)) and x_2 = 5 as ((0, 2)) modulo 3, and d = 0: Π_i x_i = 20 and the kept sum is 1·2 + 0·2 = 2, and 20 − 2 = 18 ≡ 0 modulo 3.

### Examples

The empty product; a factor with an exponent below −Lw; a deep exponent d; a window L below 8B(C + 2); the product 4·5 modulo 3.

### Dependencies

4.1 uses only the libraries. 4.2 uses 4.1. 4.3 uses 4.1, NoPatchRuleByDiagonalization §1.2 and Mathlib. 4.4 uses 4.1, 4.3, NoPatchRuleByDiagonalization §1.1 and NoPatchRuleByDiagonalization §1.2.

## Layer 5: Parameters, the extended gate and tariffs

This layer fixes the constants of a round and extends a cost gate by four coordinates, so that the extended gate accepts the summed charges of the alternatives of a round exactly when the old gate accepts, the volume is within budget and the clipping filter of Layer 4 passes.

### 5.1 Parameters

Define: *parameters* are natural numbers a ≥ 1, K ≥ 1 and M. Put ρ = 12a, q = 4a(K + 1), β = 48aK·q^K, γ = 2β, F = 1000(K + 1), C = 12KF + 2F + 4, λ = max(8γ(C + 2), 2M + 1) and η = 2γλ. For w ∈ ℕ the *patch width* is 2w, bits(w) = F·2w, low_w(e) = [2e ≤ −λ·2w] and high_w(e) = [η·2w ≤ e] for e ∈ ℤ, and depth(w, N) = 2λ·2w·N for N ∈ ℕ.

Prove: q, γ, ρ ≥ 1 and 2M < λ ≤ η.

Locator: OAI26lib, D/GrammarExpand.lean (Params, patchBits, Params.rate, Params.q, Params.damage, Params.B, Params.F, Params.C, Params.L, Params.H, Params.bits, Params.low, Params.high, Params.depth, Params.ML, Params.LH). Lean: `Params`, with `Params.q`, `Params.beta` (β), `Params.gamma` (γ), `Params.F`, `Params.C`, `Params.lam` (λ), `Params.eta` (η) and `Params.depth`.

*Needs:* nothing beyond the libraries.

Route: a ≥ 1 and K ≥ 1 make every factor positive; λ ≥ 2M + 1 and η = 2γλ ≥ λ as 2γ ≥ 1.

Route detail: in full.

**Checks.**

- *The smallest parameters of the plan.* At (a, K, M) = (2, 1, 0), the least parameters with a = 2^(p+1), the case the plan uses (10.1): ρ = 24, q = 16, β = 1536, γ = 3072, F = 2000, C = 28004, λ = 8·3072·28006 = 688275456 and η = 2·3072·688275456 = 4228764401664 (computed). The least parameters that 5.1 allows are (1, 1, 0), with q = 8, β = 384 and γ = 768.

### 5.2 Sound gates

Define: a cost gate Γ on Δ is *sound at S* ∈ ℕ when |g(δ)| ≤ 1 and |l(δ)| ≤ S for every δ ∈ Δ, g(τ) = 1 and l(τ) = 0.

Prove: if Γ is sound at S and accepts (j, c), then ex_Γ(j, c) ≤ 0.

Locator: OAI26lib, D/GrammarExpand.lean (GateOK, GateOK.nonpos).

*Needs:* NoPatchRuleByDiagonalization §3.4.

Route: the condition of acceptance at τ reads c(τ) + j ≤ 0.

Route detail: in full.

**Checks.**

- *The gate of a compression.* The gate of a compression of NoPatchRuleByDiagonalization §3.4 has |g| ≤ 1 and |l| ≤ D; soundness at D adds g(τ) = 1 and l(τ) = 0, which put the exponent of every accepted pair at most 0, as a compression asks.
- *Γ₀.* The initial gate of 3.2 is sound at every S.

### 5.3 The extended gate and tariffs

Define, for a cost gate Γ on Δ and w, N ∈ ℕ: the *extended coordinates* Δ⁺ = Δ ⊔ {vol, neg, low, exp}; the *extended gate* Γ⁺ = Γ⁺(w, N) on Δ⁺ has the slopes and limits of Γ on Δ, the slopes 0, −1, 0, 1 and the limits N, λ·2w·N, N, 0 at vol, neg, low, exp, and τ = exp. The *tariff* of c ∈ ℤ^Δ, m ∈ ℕ and e ∈ ℤ is the vector of ℤ^(Δ⁺) equal to c on Δ, with m at vol, −c(τ) at neg, γ·low_w(e) at low and c(τ) + e at exp.

Locator: OAI26lib, D/GrammarExpand.lean (Field4, Extended, extended_card, four, Params.gate, Params.tariff).

*Needs:* 5.1; NoPatchRuleByDiagonalization §3.4.

Route detail: definitions; #Δ⁺ = #Δ + 4 for a finite Δ.

**Checks.**

- *The sign at neg.* With N = 0 the limit at neg is 0, and Γ⁺ accepts there exactly when −c(τ) − j ≤ 0, that is ex_Γ(j, c) ≥ 0, which is the first clause of Clip at N = 0. With the slope +1 at neg the condition would read j ≤ c(τ): at c(τ) = −3 and j = −4 it would accept, although ex_Γ(j, c) = −7.

### 5.4 The tariff lemma

Prove: let Γ be a cost gate on Δ, w, N ∈ ℕ, j ∈ ℤ, and c_i ∈ ℤ^Δ, m_i ∈ ℕ, e_i ∈ ℤ for i in a finite set I, and t = Σ_i tariff(c_i, m_i, e_i).

- (i) ex_(Γ⁺)(j, t) = ex_Γ(j, Σ_i c_i) + Σ_i e_i.
- (ii) Γ⁺ accepts (j, t) if and only if Γ accepts (j, Σ_i c_i), Σ_i m_i ≤ N and Clip(γ, λ, 2w, N; ex_Γ(j, Σ_i c_i), (e_i)_i).
- (iii) If Γ is sound at S, w ≥ 1 and depth(w, N) ≤ S, then Γ⁺ is sound at S.

Locator: OAI26lib, D/GrammarExpand.lean (Params.gate_ok, Params.exponent_sum, Params.sum_low, Params.sum_high, Params.accept_sum).

*Needs:* 4.1, 5.1, 5.2, 5.3; NoPatchRuleByDiagonalization §3.4.

Route: coordinate by coordinate. On Δ the conditions are those of Γ at Σ_i c_i; at vol, Σ_i m_i ≤ N; at neg, −Σ_i c_i(τ) − j ≤ λ·2w·N, the first clause of Clip; at low, γ·#{i : low_w(e_i) = 1} ≤ N, the second; at exp, Σ_i c_i(τ) + Σ_i e_i + j ≤ 0, the third; and the exponent is read at exp. (iii) The new slopes have absolute value at most 1; the new limits are at most λ·2w·N ≤ depth(w, N) ≤ S, and N ≤ λ·2w·N as λ·2w ≥ 1; the slope and limit at τ = exp are 1 and 0.

Route detail: in full.

**Checks.**

- *Random instances.* On 20,000 random instances with two old coordinates (τ and one more), w ≤ 2, N ≤ 6 and at most three tariffs, (i) and (ii) hold, with λ and γ taken small to reach every case of Clip (computed). The identities use no relation among the constants of 5.1.
- *A computed witness.* With Δ = {τ}, g(τ) = 1, l(τ) = 0, one tariff with c(τ) = −3, m = 2 and e = −1, w = 1, N = 5 and j = 1: the tariff is (−3; 2, 3, γ·low_1(−1), −4), low_1(−1) = 0 since −2 > −2λ; Γ⁺ accepts (1, t), as −2 ≤ 0, 2 ≤ 5, 2 ≤ 10λ, 0 ≤ 5 and −3 ≤ 0, and ex_(Γ⁺)(1, t) = −3 = (1 − 3) + (−1).
- *w ≥ 1 in (iii).* At w = 0 and N = 1, depth(0, 1) = 0 ≤ S = 0, but the limit 1 at vol exceeds S: Γ⁺ is not sound at 0.

### Examples

The constants at (a, K, M) = (2, 1, 0); the initial gate; the sign of the slope at neg; one tariff at j = 1; the extended gate at w = 0.

### Dependencies

5.1 uses only the libraries. 5.2 uses NoPatchRuleByDiagonalization §3.4. 5.3 uses 5.1 and NoPatchRuleByDiagonalization §3.4. 5.4 uses 4.1, 5.1, 5.2, 5.3 and NoPatchRuleByDiagonalization §3.4.

## Layer 6: Alternatives and the catalog of a round

This layer bounds the alternatives of a round: when the expansion clause of the patch rule holds at the patch width, every descriptor of a ready cut deck gets at most 2^(4w) alternatives whose values expand its value, each bounded in exponent, size, heat, width and mass. A descriptor with a terminal record or a record of positive heat keeps its window and every positive heat drops by one; a descriptor with neither is replaced by the pieces that the clause gives for its window, a piece whose exponent e has low_w(e) = 1 or high_w(e) = 1 (5.1) taking the heat K and every other piece the heat 0. Parameters (a, K, M) are fixed (5.1), and 𝒟 is a cut deck with rate ρ = 12a and cap K, ready at (w, Z, A).

### 6.1 Allowances and bounded alternatives

Define, for a descriptor d of 𝒟 (NoPatchRuleByDiagonalizationPartVII §9.2) and e ∈ ℤ, allowance(d, e) = mass_q(d) + 4aK·terms(d) + ρ·k(d) + β·(low_w(e) + high_w(e)). An alternative α for d (NoPatchRuleByDiagonalizationPartVII §12.1), with exponent e(α), is *bounded* when −λ·2w ≤ e(α) ≤ (η + M)·2w, size(α) ≤ 12·size(d), every heat is at most K, every rule is small at width bits(w), the rule at a vertex v has at most 2^(1000(heat(v)+1)·2w) states, and 4a·mass_q(α) ≤ allowance(d, e(α)).

API:

- The rules of a ready deck are small at width bits(w): (K + 1)·2w ≤ 1000(K + 1)·2w.

Locator: OAI26lib, D/GrammarExpand.lean (allowance, AltBounds, wide).

*Needs:* 1.2, 5.1; NoPatchRuleByDiagonalization §3.2; NoPatchRuleByDiagonalizationPartVII 9.2; NoPatchRuleByDiagonalizationPartVII 12.1.

Route detail: definitions; the API is the monotonicity of smallness in the width (NoPatchRuleByDiagonalization §3.2).

### 6.2 The expansion clause of the patch rule

Define, for K, M, λ′, η′, W ∈ ℕ, the *expansion clause* E(K, M, λ′, η′, W): every patch with at most K vertices, rules small at width W and s ≥ 1 distinct stubs as legs has at most 2^(2W) pieces P_j for s legs (NoPatchRuleByDiagonalization §3.2), each with −λ′W ≤ e_j ≤ (η′ + M)W, rules small at width 1000(K + 1)W, and rules small at width 1000W when (−λ′ + M)W < e_j < η′W, such that at every x ∈ (ℕ²)^s the partition function of the patch expands as (e_j, partition function of P_j at x)_j in reading φ. So PR_φ says: for every K there is M > 0 such that, whenever λ′, η′ > 2M, E(K, M, λ′, η′, W) holds for all large W.

Locator: OAI26lib, D/PatchSpec.lean (Patch.Piece, Patch.Piece.Bounds, Patch.CanExpand, PatchRule) and D/GrammarExpand.lean (Params.CanPatch). Lean: `ExpansionClause`.

*Needs:* NoPatchRuleByDiagonalization §1.1; NoPatchRuleByDiagonalization §3.2.

Route detail: a definition; the reading of PR_φ is the definition of NoPatchRuleByDiagonalization §3.2 with its innermost clause named.

**Checks.**

- *The window modulo m.* Modulo m every e_j is 0, and for W ≥ 1 and λ′, η′ > 2M, (−λ′ + M)W < 0 < η′W: every piece then has rules small at width 1000W.

### 6.3 Cooled and fresh alternatives

Prove: if E(K, M, λ, η, 2w) holds, every descriptor d of 𝒟 has c ≤ 2^(4w) bounded alternatives α_1, …, α_c such that value(d)(y) expands as (e(α_i), value(α_i)(y))_i in reading φ at every y ∈ (ℕ²)^(k(d)). They are:

- (i) if terms(d) ≥ 1 or some record of d has positive heat, the *cooled* alternative alone: the window, bits and rules of d, every heat lowered by 1 (0 staying 0), exponent 0;
- (ii) otherwise the *fresh* alternatives: for each piece P_j that E gives for the window of d with the rules of its records and its ports as legs, the window of P_j with its legs as ports and no terminal, bits 0, heat 0 if low_w(e_j) + high_w(e_j) = 0 and K otherwise, the rules of P_j, and exponent e_j.

Locator: OAI26lib, D/GrammarExpand.lean (cooled, cooled_shrink, cooled_bounds, fresh, mild, fresh_bounds, alternatives) and D/PatchSpec.lean (Patch.Piece.Bounds, Patch.CanExpand).

*Needs:* 1.2, 5.1, 6.1, 6.2; NoPatchRuleByDiagonalization §1.1; NoPatchRuleByDiagonalization §3.2; NoPatchRuleByDiagonalizationPartII §3.3; NoPatchRuleByDiagonalizationPartVII 8.1; NoPatchRuleByDiagonalizationPartVII 9.2; NoPatchRuleByDiagonalizationPartVII 9.3; NoPatchRuleByDiagonalizationPartVII 11.4; NoPatchRuleByDiagonalizationPartVII 12.1.

Route: (i) The window of d substitutes for itself and value(α) = value(d); one term of exponent 0 is an expansion in both readings (x = 2^0·x, and e = 0 with x ≡ x): this is the second of the two proofs that split by the reading (NoPatchRuleByDiagonalization §1.1). Bounds: size(α) = size(d); rules small at (K + 1)·2w ≤ bits(w) (6.1); states at most 2^((h+1)w) ≤ 2^(1000((h ∸ 1) + 1)·2w). Mass: term by term q·q^(h ∸ 1) ≤ q^h + q, and size(d) ≤ K, so (K + 1)·4a·mass_q(α) = q·mass_q(α) ≤ mass_q(d) + qK, which is at most (K + 1)(mass_q(d) + 4aK·terms(d)): if terms(d) ≥ 1 because qK = 4a(K + 1)K, and if some heat is positive because then q ≤ mass_q(d). (ii) terms(d) = 0 gives no terminal and k(d) ≥ 1 (NoPatchRuleByDiagonalizationPartVII §9.3); heat 0 gives rules small at 2w (1.2); size(d) ≤ K. So E applies to the window of d, a patch with at most K vertices and k(d) distinct stubs as legs, and gives at most 2^(4w) pieces whose values expand value(d) (NoPatchRuleByDiagonalizationPartVII §11.4). The window of P_j substitutes for that of d (NoPatchRuleByDiagonalizationPartII §3.3): neither has a terminal, the window of d lifts openly along its ports (NoPatchRuleByDiagonalizationPartVII §9.2), and P_j is a disk along its legs; with no terminal its observations are those of d (NoPatchRuleByDiagonalizationPartVII §8.1). Bounds: P_j has at most 3k(d) ≤ 12·size(d) vertices; rules small at 1000(K + 1)·2w = bits(w); if low_w(e_j) + high_w(e_j) = 0 then 2e_j > −λ·2w, and λ > 2M gives (−λ + M)·2w < e_j, while e_j < η·2w, so the rules are small at 1000·2w, which is the state bound at heat 0; at heat K the width bits(w) gives it. Mass: at heat 0, 4a·n(P_j) ≤ 12a·k(d) = ρ·k(d); at heat K, n(P_j) ≤ 12K and 4a·n(P_j)·q^K ≤ 48aK·q^K = β ≤ β·(low_w(e_j) + high_w(e_j)).

Route detail: in full.

**Checks.**

- *The cooled mass bound.* For a ∈ {1, 2, 3}, K ∈ {1, 2, 3}, every descriptor size up to K, every family of heats in {0, …, K} and every number of terminal records with terms ≥ 1 or a positive heat (1,029 cases), 4a·mass_q(α) ≤ mass_q(d) + 4aK·terms(d) for the cooled alternative (computed).
- *Cooling alone does not shrink a cold part.* For a = 1, K ≥ 5 and w ≥ 1, a descriptor of five records of heat 0 with no terminal and one port has 4a·mass_q = 20 for its cooled alternative, against allowance(d, 0) = 5 + 0 + 12 + 0 = 17, as low_w(0) = high_w(0) = 0: the cooled alternative is not bounded there, and the fresh alternatives are the ones used.

### 6.4 Correct catalogs

Define: for a cost gate Γ on Δ, a catalog 𝒜 of 𝒟 over Δ⁺ (NoPatchRuleByDiagonalizationPartVII §12.1) is *correct for (w, Z, A, Γ)* when 𝒟 is ready at (w, Z, A), every descriptor has at most 2^(4w) alternatives, all bounded, value(d) expands as (e(α_i), value(α_i))_i in φ at every y, and the charge of the i-th alternative of d is tariff(cost(d), mass_q(d), e(α_i)) (5.3).

Prove: if E(K, M, λ, η, 2w) holds, a correct catalog exists for every gate Γ on Δ.

Locator: OAI26lib, D/GrammarExpand.lean (Correct, catalog).

*Needs:* 1.2, 5.3, 6.1, 6.2, 6.3; NoPatchRuleByDiagonalizationPartVII 12.1.

Route: choose the alternatives of 6.3 for every descriptor and charge the tariffs.

Route detail: in full.

### Examples

The window of the exponent of the pieces modulo m; the cooled mass bound on 1,029 cases; a cold part with five records and one port.

### Dependencies

6.1 uses 1.2, 5.1, NoPatchRuleByDiagonalization §3.2, NoPatchRuleByDiagonalizationPartVII 9.2 and NoPatchRuleByDiagonalizationPartVII 12.1. 6.2 uses NoPatchRuleByDiagonalization §1.1 and NoPatchRuleByDiagonalization §3.2. 6.3 uses 1.2, 5.1, 6.1, 6.2, NoPatchRuleByDiagonalization §1.1, NoPatchRuleByDiagonalization §3.2, NoPatchRuleByDiagonalizationPartII §3.3, NoPatchRuleByDiagonalizationPartVII 8.1, NoPatchRuleByDiagonalizationPartVII 9.2, NoPatchRuleByDiagonalizationPartVII 9.3, NoPatchRuleByDiagonalizationPartVII 11.4 and NoPatchRuleByDiagonalizationPartVII 12.1. 6.4 uses 1.2, 5.3, 6.1, 6.2, 6.3 and NoPatchRuleByDiagonalizationPartVII 12.1.

## Layer 7: The output of a correct catalog

This layer bounds the output of a correct catalog: its configurations, records, charges and the values of its windows, so that its full kit is again well for the next round. Let 𝒜 be a catalog correct for (w, Z, A, Γ) on a cut deck 𝒟 with rate ρ and cap K, with output 𝒪, and put buffer(w) = K·q^K + γ + (η + M)·2w.

### 7.1 Sizes of the configurations of the output

Prove: given (OL), every configuration of 𝒪 has at most 12A records.

Locator: OAI26lib, D/GrammarExpand.lean (Correct.size).

*Needs:* 1.2, 6.1, 6.4; NoPatchRuleByDiagonalization §4.1; NoPatchRuleByDiagonalizationPartVII 11.1; NoPatchRuleByDiagonalizationPartVII 11.2; NoPatchRuleByDiagonalizationPartVII 12.3; NoPatchRuleByDiagonalizationPartVII 13.1; NoPatchRuleByDiagonalizationPartVII 13.2.

Route: for a configuration u of 𝒪, back(u) has an exhibit (NoPatchRuleByDiagonalizationPartVII §11.1(a)) and u = expand(j) for a choice j (§13.1 there); its records number Σ_i size(α_i) ≤ 12·Σ_i size(d_i) = 12·#back(u) ≤ 12A (§§13.2 and 11.2(c) there; 6.1; 1.2).

Route detail: in full.

### 7.2 Records of the output

Prove: if 12K ≤ w, 𝒪 has at most 2^(6w) records, and for every h at most 2^((h+1)·4096w) records of its full kit have heat at most h.

Locator: OAI26lib, D/GrammarExpand.lean (Correct.tiles, Correct.records).

*Needs:* 1.2, 6.1, 6.4; NoPatchRuleByDiagonalizationPartVII 9.3; NoPatchRuleByDiagonalizationPartVII 12.2.

Route: descriptors number at most (#records + 1)^K ≤ 2^w (NoPatchRuleByDiagonalizationPartVII §9.3, and 1.2), alternatives per descriptor at most 2^(4w), and vertices per alternative at most 12K ≤ w < 2^w. A record of the full kit of heat at most h is such a record with one of at most 2^(1000(h+1)·2w) states (6.1), and 6w + 2000(h + 1)w ≤ 4096(h + 1)w.

Route detail: in full.

**Checks.**

- *The exponent.* 6 + 2000(h + 1) ≤ 4096(h + 1) holds at h = 0 (2006 ≤ 4096) and for every h (computed up to h = 99; the difference grows).

### 7.3 Masses, costs and charges

Prove: mass_q(d) ≤ K·q^K and |cost(d)(δ)| ≤ KZ for every descriptor d and δ ∈ Δ; and if buffer(w) ≤ Z, every charge of 𝒜 has absolute value at most (K + 2)Z.

Locator: OAI26lib, D/GrammarExpand.lean (buffer, Correct.desc_mass, Correct.desc_cost, Correct.charge_bound). Lean: `Params.buffer`, the buffer of the opening of this layer.

*Needs:* 1.2, 5.1, 5.3, 6.1, 6.4; NoPatchRuleByDiagonalizationPartVII 9.3.

Route: a descriptor has at most K records, with heats at most K and charges at most Z. The tariff: on Δ and at neg at most KZ; at vol mass_q(d) ≤ K·q^K ≤ Z; at low at most γ ≤ Z; at exp |cost(d)(τ) + e| ≤ KZ + (η + M)·2w ≤ (K + 1)Z, as |e| ≤ (η + M)·2w by λ ≤ η.

Route detail: in full.

### 7.4 The output is well

Prove: given (OL), if 12K ≤ w and buffer(w) ≤ Z, the full kit of 𝒪 is well at (K, 4096w, (K + 2)Z, 12A).

Locator: OAI26lib, D/GrammarExpand.lean (Correct.well).

*Needs:* 1.1, 6.1, 7.1, 7.2, 7.3; NoPatchRuleByDiagonalization §4.1; NoPatchRuleByDiagonalizationPartVII 4.1; NoPatchRuleByDiagonalizationPartVII 12.2.

Route: sizes by 7.1 through the projection of the full kit onto 𝒪 (NoPatchRuleByDiagonalizationPartVII §4.1); heats at most K (6.1); the charges of the output are charges of 𝒜 or 0 (NoPatchRuleByDiagonalizationPartVII §12.2), so 7.3 bounds them; records by 7.2.

Route detail: in full.

### 7.5 Values and counts within the factor bound

Prove: |value(d)(y)| and |value(α)(y)| are at most 2^(C·2w) for every descriptor d, every alternative α of 𝒜 and every y, and d has at most 2^(C·2w) alternatives.

Locator: OAI26lib, D/GrammarExpand.lean (Correct.factor_old, Correct.factor_alt, Correct.factor_count) and D/PatchLocal.lean (Map.partition_eq, Map.abs_partition_le).

*Needs:* 5.1, 6.1, 6.4; NoPatchRuleByDiagonalization §3.2; NoPatchRuleByDiagonalizationPartVII 9.3; NoPatchRuleByDiagonalizationPartVII 11.4; NoPatchRuleByDiagonalizationPartVII 12.1; Mathlib `Finset.abs_sum_le_sum_abs`.

Route: a partition function of a window with n vertices and rules small at width W is a sum over at most 2^(W·n) choices of states, each contributing a product of weights in {−1, 0, 1}, so its absolute value is at most 2^(W·n). Here W = bits(w), the rules of descriptors being small at bits(w) (6.1), and n ≤ 12K; as 12K·F ≤ C, 2^(bits(w)·12K) ≤ 2^(C·2w). The count: 2^(4w) ≤ 2^(C·2w).

Route detail: in full.

**Checks.**

- *12KF ≤ C.* C − 12KF = 2F + 4 > 0 for every K (computed for K ≤ 49 against the definition).

### Examples

The exponent arithmetic of 7.2; the factor bound of 7.5.

### Dependencies

7.1 uses 1.2, 6.1, 6.4, NoPatchRuleByDiagonalization §4.1, NoPatchRuleByDiagonalizationPartVII 11.1, NoPatchRuleByDiagonalizationPartVII 11.2, NoPatchRuleByDiagonalizationPartVII 12.3, NoPatchRuleByDiagonalizationPartVII 13.1 and NoPatchRuleByDiagonalizationPartVII 13.2. 7.2 uses 1.2, 6.1, 6.4, NoPatchRuleByDiagonalizationPartVII 9.3 and NoPatchRuleByDiagonalizationPartVII 12.2. 7.3 uses 1.2, 5.1, 5.3, 6.1, 6.4 and NoPatchRuleByDiagonalizationPartVII 9.3. 7.4 uses 1.1, 6.1, 7.1, 7.2, 7.3, NoPatchRuleByDiagonalization §4.1, NoPatchRuleByDiagonalizationPartVII 4.1 and NoPatchRuleByDiagonalizationPartVII 12.2. 7.5 uses 5.1, 6.1, 6.4, NoPatchRuleByDiagonalization §3.2, NoPatchRuleByDiagonalizationPartVII 9.3, NoPatchRuleByDiagonalizationPartVII 11.4, NoPatchRuleByDiagonalizationPartVII 12.1 and Mathlib.

## Layer 8: Joint estimates

This layer combines the clipping theorem with the tariff lemma into one estimate for all parts of a bundle at once, and adds up the local mass bounds of the alternatives into the volume bound of a round. Let w ≥ 1, N, S ∈ ℕ, Γ a cost gate on Δ sound at S, j ∈ ℤ, Γ⁺ = Γ⁺(w, N), and I a finite set.

### 8.1 The joint value

Prove: let Y be a finite set with #Y ≤ 2^(2·bits(w)·N) and #I ≤ N; for i ∈ I let J_i be a finite set with #J_i ≤ 2^(C·2w), c_i ∈ ℤ^Δ with Γ accepting (j, Σ_i c_i), m_i ∈ ℕ with Σ_i m_i ≤ N, and e_i(z) integers (z ∈ J_i); let x(y, i) and v(y, i, z) be integers of absolute value at most 2^(C·2w) such that x(y, i) expands as (e_i(z), v(y, i, z))_(z∈J_i) in reading φ for all y and i. Then κ_Γ(j, Σ_i c_i)·Σ_y Π_i x(y, i) is err(4·2w·N)-near in φ to Σ over z ∈ Π_i J_i of κ_(Γ⁺)(j, Σ_i tariff(c_i, m_i, e_i(z_i)))·Σ_y Π_i v(y, i, z_i).

Locator: OAI26lib, D/GrammarExpand.lean (joint_value).

*Needs:* 4.4, 5.1, 5.2, 5.3, 5.4; NoPatchRuleByDiagonalization §1.2; NoPatchRuleByDiagonalization §3.4.

Route: both sides are sums over y. For a fixed y, 4.4 with (B, C, L, w) = (γ, C, λ, 2w), which is allowed as 8γ(C + 2) ≤ λ, and with d = ex_Γ(j, Σ_i c_i) ≤ 0 (5.2) gives err(C·2w·N)-nearness. Here κ_Γ(j, Σ_i c_i) = ω_φ(d), and by 5.4 the coefficient of Γ⁺ at z is ω_φ(d + Σ_i e_i(z_i)) when Clip holds and 0 otherwise, the other two conditions of 5.4(ii) holding. Sum over the #Y ≤ 2^(2F·2w·N) values of y (NoPatchRuleByDiagonalization §1.2(b)(ii)), with 2F·2wN + 4·2wN ≤ C·2wN as 2F + 4 ≤ C.

Route detail: in full.

**Checks.**

- *The error budget.* At (a, K, M) = (2, 1, 0), F = 2000 and C = 28004 (5.1), so 2F + 4 = 4004 ≤ C: the 2^(2F·2wN) boundary data use 2F·2wN of the precision C·2wN of 4.4, and 4·2wN ≤ (C − 2F)·2wN is left for the error of 8.1.

### 8.2 The joint shrink

Prove: let m, k, t, m′ : I → ℕ, d ∈ ℤ and e : I → ℤ with #I ≤ N, Σ_i m_i ≤ N, ρ·Σ_i k_i ≤ N, 4aK·Σ_i t_i ≤ N, Clip(γ, λ, 2w, N; d, e), e_i ≥ −λ·2w and 4a·m′_i ≤ m_i + 4aK·t_i + ρ·k_i + β·(low_w(e_i) + high_w(e_i)) for all i. Then a·Σ_i m′_i ≤ N and d + Σ_i e_i ≥ −depth(w, N).

Locator: OAI26lib, D/GrammarExpand.lean (joint_shrink).

*Needs:* 4.1, 4.2, 5.1.

Route: Clip gives γ·#{low} = 2β·Σ_i low_w(e_i) ≤ N, and 4.2, with B = γ, L = λ and the width 2w, gives 2β·Σ_i high_w(e_i) ≤ N, as high_w(e) = [2γλ·2w ≤ e]. Summing the hypotheses, 4a·Σ_i m′_i ≤ 3N + β·(Σ_i low_w(e_i) + Σ_i high_w(e_i)) ≤ 4N. The lower bound is 4.2: d + Σ_i e_i ≥ −2λ·2w·N.

Route detail: in full.

### Examples

The error budget of 8.1 at (a, K, M) = (2, 1, 0).

### Dependencies

8.1 uses 4.4, 5.1, 5.2, 5.3, 5.4, NoPatchRuleByDiagonalization §1.2 and NoPatchRuleByDiagonalization §3.4. 8.2 uses 4.1, 4.2 and 5.1.

## Layer 9: One round on a bundle

This layer runs one round on a bundle of cut decks with correct catalogs: the old weight of a structural configuration is compared with the sum over its fibre in the outputs, the extended gate certifies the old acceptance and the volume, and the outputs are budgeted at a volume divided by a. Let w ≥ 1, Z, A, N, S ∈ ℕ, Γ a cost gate on Δ sound at S, j ∈ ℤ and Γ⁺ = Γ⁺(w, N). For i in a finite set I let 𝒟_i be a cut deck with rate ρ and cap K on b_i terminals over Δ, 𝒜_i a catalog of 𝒟_i correct for (w, Z, A, Γ), 𝒪_i its output and x_i ∈ {0, 1}^(b_i).

### 9.1 The fibre estimate

Define: the *fibre* of a tuple c of structural configurations of the 𝒟_i at x is the set of tuples u of configurations of the 𝒪_i at x with back(u_i) = c_i for every i.

Prove: given (SR), and given exhibits of the c_i: if Γ accepts (j, bill(c)) and volume_q(c) ≤ N, then κ_Γ(j, bill(c))·Π_i weight(c_i) is err(4·2w·N)-near in φ to the sum over the fibre of c of κ_(Γ⁺)(j, bill(u))·Π_i weight(u_i).

Locator: OAI26lib, D/GrammarStep.lean (Step.Fiber, Step.Parts, Step.Choices, Step.equiv, Step.parts_le, Step.sum_mass, Step.sum_terms, Step.sum_cost, Step.arity, Step.data_count, Step.volume_next, Step.bill_next, Step.weight_old, Step.weight_next, Step.fiber).

*Needs:* 1.2, 1.4, 1.5, 5.3, 6.1, 6.4, 7.5, 8.1; NoPatchRuleByDiagonalization §3.4; NoPatchRuleByDiagonalization §4.1; NoPatchRuleByDiagonalizationPartVII 7.1; NoPatchRuleByDiagonalizationPartVII 11.2; NoPatchRuleByDiagonalizationPartVII 11.3; NoPatchRuleByDiagonalizationPartVII 11.4; NoPatchRuleByDiagonalizationPartVII 13.1; NoPatchRuleByDiagonalizationPartVII 13.2; Mathlib `Fintype.prod_sigma`.

Route: call the pairs (i, part of the exhibit of c_i) the *parts*. By NoPatchRuleByDiagonalizationPartVII §13.1 the fibre is in bijection with the choices z of one alternative per part, and by §13.2 there volume_q(u) is the sum of the masses of the chosen alternatives, bill(u) = Σ_parts tariff(cost(d), mass_q(d), e(chosen)) (6.4), and Π_i weight(u_i) = Σ_y Π_parts value(chosen)(y) over the boundary data y at width bits(w); also Π_i weight(c_i) = Σ_y Π_parts value(d)(y) (§11.4 there, the rules of a ready deck being small at bits(w), 6.1). Over the parts Σ mass_q(d) = volume_q(c), Σ cost(d) = bill(c) and Σ terms(d) = Σ_i b_i (§11.2(c) there); the parts number at most volume_q(c) (1.5(ii)), and ρ·Σ k(d) ≤ volume_q(c) by (SR) (§11.3(a) there), so there are at most 2^(2·bits(w)·volume_q(c)) boundary data (§11.4 there). Apply 8.1 with these data, 7.5 for the bounds and the expansions of correctness (6.4).

Route detail: in full.

### 9.2 Acceptance and volume after a round

Prove: let u in the fibre of c have Γ⁺ accepting (j, bill(u)).

- (i) Given (OL): Γ accepts (j, bill(c)) and volume_q(c) ≤ N.
- (ii) Given (OL) and (SR): if 4aK·Σ_i b_i ≤ N, then a·volume_q(u) ≤ N and ex_(Γ⁺)(j, bill(u)) ≥ −depth(w, N).

Neither 9.2 nor 9.3 uses that Γ is sound, and 9.2(i) does not use w ≥ 1.

Locator: OAI26lib, D/GrammarStep.lean (Step.accept_next, Step.bound_next, Step.descend, Step.bounds).

*Needs:* 1.4, 1.5, 5.1, 5.3, 5.4, 6.1, 6.4, 8.2, 9.1; NoPatchRuleByDiagonalization §3.4; NoPatchRuleByDiagonalization §4.1; NoPatchRuleByDiagonalizationPartVII 11.1; NoPatchRuleByDiagonalizationPartVII 11.2; NoPatchRuleByDiagonalizationPartVII 11.3; NoPatchRuleByDiagonalizationPartVII 13.1; NoPatchRuleByDiagonalizationPartVII 13.2.

Route: exhibits of the c_i exist by (OL) (NoPatchRuleByDiagonalizationPartVII §11.1(a)), and u comes from a choice z, as in 9.1. (i) 5.4(ii) at bill(u) gives the acceptance by Γ, volume_q(c) ≤ N and Clip, with no use of (SR) or of a bound on Σ_i b_i. (ii) 8.2 with m = mass_q(d), k = k(d), t = terms(d), m′ = mass_q(chosen), d = ex_Γ(j, bill(c)) and e = e(chosen), the bounds of bounded alternatives (6.1) giving e ≥ −λ·2w and the local mass bounds, and (SR) giving ρ·Σ k(d) ≤ volume_q(c) ≤ N; then 5.4(i).

Route detail: in full.

### 9.3 The budget of the outputs

Prove: given (OL) and (SR), if 4aK·Σ_i b_i ≤ N ≤ a·N′ and depth(w, N) ≤ S, the full kits of the 𝒪_i are budgeted at (Γ⁺, x, j, q, N′, e ↦ e ≥ −S).

Locator: OAI26lib, D/GrammarStep.lean (Step.budgeted).

*Needs:* 1.4, 1.5, 5.1, 5.3, 9.2; NoPatchRuleByDiagonalization §4.1; NoPatchRuleByDiagonalizationPartVII 4.1.

Route: a tuple of configurations of the full kits projects to configurations of the 𝒪_i with the same volume and bill (1.5(iii), NoPatchRuleByDiagonalizationPartVII §4.1); 9.2(ii) at its image gives a·volume ≤ N ≤ a·N′, so volume ≤ N′, and an exponent at least −depth(w, N) ≥ −S.

Route detail: in full.

### 9.4 Bundle values across a round

Prove: given (OL) and (SR), if Σ_i b_i ≤ N and the full kits of the 𝒟_i are budgeted at (Γ, x, j, q, N, P) for some predicate P, then BV_Γ(𝒟_i⁺; x, j) is err(2N)-near in φ to BV_(Γ⁺)(𝒪_i⁺; x, j).

Locator: OAI26lib, D/GrammarStep.lean (Step.near) and D/GrammarProject.lean (Grammar.sum_pi_fiber, CostGate.coeff, Deck.bundle_eq).

*Needs:* 1.4, 1.5, 5.3, 9.1, 9.2; NoPatchRuleByDiagonalization §1.2; NoPatchRuleByDiagonalization §3.4; NoPatchRuleByDiagonalization §4.1; NoPatchRuleByDiagonalizationPartVII 4.3; NoPatchRuleByDiagonalizationPartVII 13.1.

Route: by NoPatchRuleByDiagonalizationPartVII §4.3(b) both bundle values are sums over tuples c of structural configurations of the 𝒟_i, the new one grouped by back (§13.1 there): κ_Γ(j, bill(c))·Π_i weight(c_i) against the sum over the fibre of c of κ_(Γ⁺)(j, bill(u))·Π_i weight(u_i). Let ℬ be the set of c accepted by Γ with volume_q(c) ≤ N. Off ℬ both terms vanish: the old one by 1.5(iv), the new one by 9.2(i). On ℬ, 9.1 applies. By 1.5(v), #ℬ ≤ 2^(2wN), and 2wN + 2N ≤ 4·2wN, so NoPatchRuleByDiagonalization §1.2(b)(ii) gives err(2N).

Route detail: in full.

**Checks.**

- *No deck.* For I empty, Σ_i b_i = 0 ≤ N and the empty tuple has volume 0. The two bundle values are κ_Γ(j, 0) and κ_(Γ⁺)(j, 0), which differ only when Γ accepts (j, 0) and j < −λ·2w·N; there, in the dyadic reading, the difference is 2^j < 2^(−λ·2w·N) ≤ 2^(−2N), and modulo m both vanish as j < 0.
- *a = 1 makes no progress.* At a = 1 the condition N ≤ a·N′ of 9.3 reads N ≤ N′: the budget of the outputs is not smaller than that of the inputs. The plan takes a = 2^(p+1) ≥ 2, which gives the strict drop of the quotas in 10.2.

### Examples

The bundle of no deck; the volume factor at a = 1.

### Dependencies

9.1 uses 1.2, 1.4, 1.5, 5.3, 6.1, 6.4, 7.5, 8.1, NoPatchRuleByDiagonalization §3.4, NoPatchRuleByDiagonalization §4.1, NoPatchRuleByDiagonalizationPartVII 7.1, NoPatchRuleByDiagonalizationPartVII 11.2, NoPatchRuleByDiagonalizationPartVII 11.3, NoPatchRuleByDiagonalizationPartVII 11.4, NoPatchRuleByDiagonalizationPartVII 13.1, NoPatchRuleByDiagonalizationPartVII 13.2 and Mathlib. 9.2 uses 1.4, 1.5, 5.1, 5.3, 5.4, 6.1, 6.4, 8.2, 9.1, NoPatchRuleByDiagonalization §3.4, NoPatchRuleByDiagonalization §4.1, NoPatchRuleByDiagonalizationPartVII 11.1, NoPatchRuleByDiagonalizationPartVII 11.2, NoPatchRuleByDiagonalizationPartVII 11.3, NoPatchRuleByDiagonalizationPartVII 13.1 and NoPatchRuleByDiagonalizationPartVII 13.2. 9.3 uses 1.4, 1.5, 5.1, 5.3, 9.2, NoPatchRuleByDiagonalization §4.1 and NoPatchRuleByDiagonalizationPartVII 4.1. 9.4 uses 1.4, 1.5, 5.3, 9.1, 9.2, NoPatchRuleByDiagonalization §1.2, NoPatchRuleByDiagonalization §3.4, NoPatchRuleByDiagonalization §4.1, NoPatchRuleByDiagonalizationPartVII 4.3 and NoPatchRuleByDiagonalizationPartVII 13.1.

## Layer 10: The schedule and the plan

This layer fixes the sizes of the T rounds and collects the eleven conditions under which every round can be made. Fix parameters (a, K, M) (5.1), natural numbers p, z, t and σ, and a scale.

### 10.1 The schedule and the plan

Define, for r ∈ ℕ: area(r) = 12^r·B(p), width(r) = 4096^r·B(t + 1), cap(r) = (K + 2)^r·B(t + 50), dim(r) = 1 + 4r and quota(r) = a^(T ∸ r)·N·B(z)·B(1). The *plan* (p, z, t, σ) holds at the scale when:

1. a = 2^(p+1);
2. 4aK ≤ B(1);
3. B(p)·2^(B(t)) ≤ 2^(B(t+1));
4. 12K ≤ B(t + 1);
5. buffer(width(T)) ≤ B(t + 50);
6. depth(width(T), quota(0)) ≤ D;
7. overhead(K, σ, area(T), cap(T), dim(T)) ≤ 2^(B(t+1));
8. E(K, M, λ, η, 2W) holds for every W ≥ B(t + 1);
9. dim(T) ≤ B(1);
10. (K + 1)·width(T) + 3 ≤ B(t + 100);
11. cap(T) ≤ 2^(B(1)).

API (the unfolded conditions): width(T) = B(t + 13), and under (1) a^T = B(p + 1). So (3) is pT + B(t) ≤ B(t + 1); (5) is K·q^K + γ + 2(η + M)·B(t + 13) ≤ B(t + 50); (6) is 4λ·B(p + z + t + 15) ≤ N; (9) is 1 + 4T ≤ 2^T; (10) is (K + 1)·B(t + 13) + 3 ≤ B(t + 100); (11) is T·log(K + 2) + (t + 50)T ≤ 2^T.

Locator: OAI26lib, D/GrammarStep.lean (Params.area, Params.width, Params.cap, Params.dim, Params.terminals, Params.quota, Params.Plan, Params.width_end) and D/GrammarExpand.lean (Params.CanPatch, Params.buffer). Lean: `Scale.area`, `Scale.width`, `Params.cap`, `dim`, `Params.quota` and the plan `Params.Plan`.

*Needs:* 1.3, 5.1, 6.2, 7.3; NoPatchRuleByDiagonalization §1.3.

Route: 4096^T = B(12), so width(T) = B(12)·B(t + 1) = B(t + 13); a^T = 2^((p+1)T) = B(p + 1); D = N², and depth(width(T), quota(0)) = 2λ·2·B(t + 13)·B(p + 1)·N·B(z)·B(1) = 4λ·N·B(p + z + t + 15). The others are logarithms of the conditions.

Route detail: in full.

**Checks.**

- *Toy values.* At the 5,184 toy values p ≤ 2, 1 ≤ K ≤ 3, M ≤ 5, t ≤ 3, z ≤ 2 and 1 ≤ T ≤ 8, in exact integers with the factor N cancelled: width(T) = B(t + 13), quota(r) = a·quota(r + 1) for r < T, depth(width(T), quota(0)) = 4λ·N·B(p + z + t + 15), and buffer(width(T)) = K·q^K + γ + 2(η + M)·B(t + 13) (computed).
- *The sufficient conditions of 12.1.* In exact integers, (3) holds whenever pT + 1 ≤ B(1) (604 cases with p ≤ 3, T ≤ 39, t ≤ 3), (10) whenever K + 4 ≤ B(1) (333 cases with K ≤ 3, T ≤ 39, t ≤ 2), and (5) whenever K·q^K + γ + 2(η + M) ≤ B(1) (72 cases at (a, K, M) ∈ {(2, 1, 0), (2, 1, 5), (4, 1, 3), (2, 2, 0)}, from the least such T on) (computed).
- *Condition (11) at a small scale.* With K = 1 and t = 0, (11) reads T·log 3 + 50T ≤ 2^T, which holds for T ≥ 9 and fails at T = 8 (8·1.585 + 400 > 256); every scale has T > 10^5000.

### 10.2 The schedule lemma

Prove: width, area, cap and dim are nondecreasing in r and quota is nonincreasing; quota(r) ≥ 1, quota(r) = a·quota(r + 1) for r < T, and quota(T) = N·B(z)·B(1). Under the plan: quota(r + 1) < quota(r) for r < T; N·B(z)·B(p) ≤ quota(0); 4aK·N·B(z) ≤ quota(r) and 12K ≤ width(r) for every r; and, for r ≤ T, buffer(width(r)) ≤ cap(r), overhead(K, σ, area(r), cap(r), d) ≤ 2^(width(r)) for every d ≤ dim(r), and depth(width(r), quota(r)) ≤ D.

Locator: OAI26lib, D/GrammarStep.lean (Params.width_mono, Params.start_width, Params.area_mono, Params.cap_mono, Params.dim_mono, Params.quota_anti, Params.quota_pos, Params.quota_step, Params.quota_end, Plan.quota_drop, Plan.quota_start, Plan.terminals_le_quota, Plan.basic_width, Plan.buffer_le_cap, Plan.labels_ok, Plan.depth_ok).

*Needs:* 1.3, 5.1, 7.3, 10.1; NoPatchRuleByDiagonalization §1.3.

Route: under (1), a ≥ 2 gives the strict drop, and a^T·B(1) = B(p + 2) ≥ B(p) gives the bound on quota(0); then (2) with a^(T∸r) ≥ 1 gives 4aK·N·B(z) ≤ N·B(z)·B(1) ≤ quota(r); (4) with B(t + 1) ≤ width(r) gives 12K ≤ width(r). Buffer and depth increase with their arguments, B(t + 50) ≤ cap(r), quota(r) ≤ quota(0) and width(r) ≤ width(T) for r ≤ T, and overhead is monotone (1.3) with 2^(B(t+1)) ≤ 2^(width(r)).

Route detail: in full.

### Examples

The unfolded conditions; the toy values; condition (11) at T = 8 and 9.

### Dependencies

10.1 uses 1.3, 5.1, 6.2, 7.3 and NoPatchRuleByDiagonalization §1.3. 10.2 uses 1.3, 5.1, 7.3, 10.1 and NoPatchRuleByDiagonalization §1.3.

## Layer 11: Stages and the compression

This layer iterates the round: a stage is a family of kits that reproduces all products of slab values within the error and volume quotas of its round, the slabs give stage 0, the reset, the catalog and the round give stage r + 1 from stage r, and stage T is a compression. Assume the plan (p, z, t, σ) at the scale (10.1), and let S_x (x in a set X) be slabs with b_x ≥ 1 terminals.

### 11.1 Stages

Define: a *stage* r consists of a finite set Δ with #Δ ≤ dim(r), a cost gate Γ on Δ sound at D, and kits with heat U_x on b_x terminals over Δ, each well at (K, width(r), cap(r), area(r)), such that for every finite family x_1, …, x_k in X (repetitions allowed) with Σ_i b_(x_i) ≤ N·B(z), all bits y_i ∈ {0, 1}^(b_(x_i)) and every j ≤ 0: ω_φ(j)·Π_i S_(x_i)(y_i) is err(quota(r))-near in φ to BV_Γ(U_(x_i); y, j), and (U_(x_i)) is budgeted at (Γ, y, j, q, quota(r), P_r), where P_0 holds everywhere and P_r(e) is e ≥ −D for r ≥ 1.

Locator: OAI26lib, D/GrammarStep.lean (Stage).

*Needs:* 1.1, 1.4, 5.1, 5.2, 10.1; NoPatchRuleByDiagonalization §1.2; NoPatchRuleByDiagonalization §3.4.

Route detail: a definition.

### 11.2 The initial stage

Prove: if every S_x is within size B(p) and width B(t), stage 0 exists.

Locator: OAI26lib, D/GrammarStep.lean (Plan.start).

*Needs:* 3.1, 3.2, 5.2, 10.1, 10.2, 11.1.

Route: Δ is one point, the gate Γ₀ of 3.2 (sound at D, 5.2), and the kits of 3.1 with A = B(p) and u = B(t): with w = width(0) = B(t + 1) they are well by (3); the near clause holds with equality (3.2); the budget from (Σ_i b_(x_i))·B(p) ≤ N·B(z)·B(p) ≤ quota(0) (10.2).

Route detail: in full.

### 11.3 The advance of a stage

Prove: given (PC), (OL) and (SR), if r < T, stage r exists, b_x ≤ area(r) for every x, and some separator scheme for (area(r), ρ, K) has at most (area(r) + 2)^σ letters, then stage r + 1 exists.

Locator: OAI26lib, D/GrammarStep.lean (Plan.advance).

*Needs:* 1.5, 2.3, 5.1, 5.4, 6.4, 7.4, 9.3, 9.4, 10.1, 10.2, 11.1; NoPatchRuleByDiagonalization §1.2; NoPatchRuleByDiagonalization §4.1; NoPatchRuleByDiagonalizationPartVII 3.1.

Route: put w = width(r) ≥ 12K ≥ 12 (10.2). For each x, 2.3 with A = area(r), Z = cap(r) and the overhead bound of 10.2 at d = #Δ ≤ dim(r) gives a cut deck 𝒟_x, ready at (w, cap(r), area(r)), whose full kit refines U_x; 6.4 with condition (8) at W = w gives a catalog 𝒜_x correct for (w, cap(r), area(r), Γ). The new stage has Δ⁺, with #Δ + 4 ≤ dim(r + 1); the gate Γ⁺(w, quota(r)), sound at D by 5.4(iii) and 10.2; and the full kits of the outputs, well at (K, 4096w, (K + 2)·cap(r), 12·area(r)) = (K, width(r + 1), cap(r + 1), area(r + 1)) by 7.4, as buffer(w) ≤ cap(r) (10.2). For a family, 4aK·Σ b ≤ 4aK·N·B(z) ≤ quota(r) (10.2), so Σ b ≤ quota(r). The budget of the U descends to the full kits of the 𝒟 (1.5(iii)), and their bundle values agree (NoPatchRuleByDiagonalizationPartVII §3.1(b)); 9.4 with N = quota(r) gives err(2·quota(r)), and NoPatchRuleByDiagonalization §1.2(b)(iii) with quota(r + 1) < quota(r) gives err(quota(r + 1)). 9.3 with N′ = quota(r + 1), N = quota(r) = a·N′ and S = D gives the budget with P_(r+1).

Route detail: in full.

### 11.4 The final stage is a compression

Prove: a stage T gives a compression of (S_x)_(x∈X) with parameters z and t (NoPatchRuleByDiagonalization §3.4).

Locator: OAI26lib, D/GrammarStep.lean (Plan.finish).

*Needs:* 1.5, 5.2, 10.1, 10.2, 11.1; NoPatchRuleByDiagonalization §3.4; NoPatchRuleByDiagonalizationPartVII 3.1; NoPatchRuleByDiagonalizationPartVII 3.3.

Route: take Δ, with #Δ ≤ dim(T) ≤ B(1) by (9), the gate Γ, whose slopes and limits are bounded by soundness at D, and the trimmed kits of the U_x (NoPatchRuleByDiagonalizationPartVII §3.3). 1.5(vi) with (10) and (11) gives the size conditions; the trimmed kits have the same bundle values (NoPatchRuleByDiagonalizationPartVII §3.1(b)), and quota(T) = N·B(z)·B(1) (10.2). An accepted tuple of trimmed configurations projects with the same volume and bill (1.5(iii)), so by the budget of stage T, with P_T as T ≥ 1 (every scale has T > 10^5000), it has volume at most N·B(z)·B(1), hence at most as many records (1.5(ii)), and exponent at least −D, and at most 0 by 5.2.

Route detail: in full.

### 11.5 Compression under the plan

Prove: given (PC), (OL) and (SR), if for every A some separator scheme for (A, ρ, K) has at most (A + 2)^σ letters and every S_x is within size B(p) and width B(t), then the family (S_x) has a compression with parameters z and t.

Locator: OAI26lib, D/GrammarStep.lean (Plan.compress).

*Needs:* 5.1, 10.1, 10.2, 11.2, 11.3, 11.4; NoPatchRuleByDiagonalization §2.1; NoPatchRuleByDiagonalization §4.1.

Route: induction on r ≤ T from 11.2 by 11.3, using b_x ≤ #vertices of S_x ≤ B(p) ≤ area(r), the terminals of a panel sitting at distinct vertices (NoPatchRuleByDiagonalization §2.1); then 11.4.

Route detail: in full.

### Examples

Stage 0 from the slab kits; the count #Δ + 4 = dim(r + 1) − (dim(r) − #Δ); stage T and the size conditions of a compression.

### Dependencies

11.1 uses 1.1, 1.4, 5.1, 5.2, 10.1, NoPatchRuleByDiagonalization §1.2 and NoPatchRuleByDiagonalization §3.4. 11.2 uses 3.1, 3.2, 5.2, 10.1, 10.2 and 11.1. 11.3 uses 1.5, 2.3, 5.1, 5.4, 6.4, 7.4, 9.3, 9.4, 10.1, 10.2, 11.1, NoPatchRuleByDiagonalization §1.2, NoPatchRuleByDiagonalization §4.1 and NoPatchRuleByDiagonalizationPartVII 3.1. 11.4 uses 1.5, 5.2, 10.1, 10.2, 11.1, NoPatchRuleByDiagonalization §3.4, NoPatchRuleByDiagonalizationPartVII 3.1 and NoPatchRuleByDiagonalizationPartVII 3.3. 11.5 uses 5.1, 10.1, 10.2, 11.2, 11.3, 11.4, NoPatchRuleByDiagonalization §2.1 and NoPatchRuleByDiagonalization §4.1.

## Layer 12: The plan at large scales

This layer shows that the eleven conditions of the plan hold at every scale with T large, by counting, for each quantity, the power of T in the exponent of a bound 2^(T^d).

### 12.1 The plan holds at large scales

Prove: let parameters (a, K, M) with a = 2^(p+1) be given, and suppose that E(K, M, λ, η, W) holds for all large W. Then for all z, t, σ ∈ ℕ there is T₀ such that the plan (p, z, t, σ) holds at every scale with T ≥ T₀.

Locator: OAI26lib, D/GrammarStep.lean (large, large_T, large_B, Cost, Cost.const, Cost.B, Cost.add, Cost.mul, Cost.pow, Cost.powT, Cost.below, Cost.close, dim_bound, width_end, width_slack, initial_slack, area_cost, cap_cost, label_slack, depth_slack, Params.plan). Lean: `plan_eventually`.

*Needs:* 1.3, 5.1, 6.2, 10.1; NoPatchRuleByDiagonalization §1.3; PlanarPricesInPositiveCharacteristic §2.2; Mathlib `Filter.atTop`; Mathlib `Filter.comap`.

Route: say that a quantity x, a natural number at each scale, has *degree* d when x ≤ 2^(T^d) at every scale with T large. Constants have degree 1 (x ≤ T ≤ 2^T for T large); B(i) has degree 2 (iT ≤ T²); sums and products of quantities of degrees d and e have degree d + e + 1; a power by a constant or by T raises the degree by 1, and a power by an exponent at most T^e for T large raises it by e. At every scale T^d < B(1) for d ≤ 1000, since T^f < 2^T with f ≥ 10^5000 (NoPatchRuleByDiagonalization §1.3); so a quantity of degree at most 1000 is at most 2^(B(1)) for T large. The conditions: (1) holds; (2) and (4) once T ≥ 4aK and T ≥ 12K, as T ≤ B(1) ≤ B(t + 1); (3) once T ≥ p, as pT + 1 ≤ T² + 1 ≤ B(1) and pT + B(t) ≤ (pT + 1)·B(t); (5) once K·q^K + γ + 2(η + M) ≤ B(1), the left side of (5) being then at most B(1)·B(t + 13) = B(t + 14); (10) likewise once K + 4 ≤ B(1); (6): the quantity 4λ·B(t + 13)·a^T·B(z)·B(1) has degree 15, hence is at most 2^(B(1)) ≤ N; (7): overhead(K, σ, area(T), cap(T), dim(T)) has degree 101, with area(T) and cap(T) of degree 5 and dim(T) ≤ T² once T ≥ 5, and B(1) ≤ B(t + 1); (8) once B(1) ≥ W₀, the threshold of E, since then 2W ≥ W ≥ B(t + 1) ≥ W₀; (9): 1 + 4T ≤ T² < B(1) once T ≥ 5; (11): cap(T) has degree 5. Take T₀ beyond all these thresholds.

Route detail: in full.

**Checks.**

- *The degrees, recomputed.* area(T) and cap(T) have degree 5; the two factors of the label bound ℓ of 1.3 have degree 23 each, ℓ degree 47 and overhead degree 101; the quantity of (6) has degree 15; all are at most 1000 (computed by the rules of the route).
- *The threshold is genuine.* By (5), 2(η + M)·B(t + 13) ≤ B(t + 50), so 2(η + M) ≤ B(37). As η = 2γλ ≥ 16γ²(C + 2) and γ = 96aK·q^K ≥ q^K > K^K, this forces 37T > 2K·log K, hence T > K once K ≥ 2^19. With the separator schemes of PlanarPricesInPositiveCharacteristic §2.2(e), whose constant at a shrink s is 1025^(32768s)·(8s + 1) (their construction is the planned NoPatchRuleByDiagonalizationPartIII §7.4), taken at s = ρ = 12a, K = 1025^(393216a)·(96a + 1); at p = 0 (a = 2), K = 1025^786432·193 and log K = 7865435.0416 (computed), a number of about 2.37·10^6 decimal digits, so (5) fails at every scale with T ≤ K. The statement asks for some T₀ only, and T₀ is not made explicit.

### Examples

The degree count; the separator constant at p = 0.

### Dependencies

12.1 uses 1.3, 5.1, 6.2, 10.1, NoPatchRuleByDiagonalization §1.3, PlanarPricesInPositiveCharacteristic §2.2 (the separator constant of its Check) and Mathlib.

## Layer 13: The patch rule implies compression

This layer assembles the rounds into the compression input of the diagonal argument, in every reading at once, and records the form for every t.

### 13.1 The compression input

Prove: given (PC), (OL), (SR) and (CS), in every reading φ, PR_φ implies CP_φ. This is the input (I2_φ) of NoPatchRuleByDiagonalization §4.3.

Locator: OAI26lib, D/GrammarStep.lean (PatchImpliesCompression.stepFlavor, PatchImpliesCompression.assemblyStep), with D/GrammarSpec.lean (HasCompression, PatchImpliesCompression) and D/PatchSpec.lean (PatchRule); the classes enter as the instance arguments HasPanelCert, HasOpenLift, SparseGenus and HasSeparator. Lean: `compression_input`.

*Needs:* 5.1, 6.2, 11.5, 12.1; NoPatchRuleByDiagonalization §3.2; NoPatchRuleByDiagonalization §3.4; NoPatchRuleByDiagonalization §4.1; NoPatchRuleByDiagonalization §4.3.

Route: let p, z and t ≥ 100 be given; t ≥ 100 is not used. (CS) at the shrink 12·2^(p+1) gives K ≥ 1 and σ with a separator scheme for (A, 12·2^(p+1), K) of at most (A + 2)^σ letters for every A. PR_φ at K gives M (M > 0 is not used) such that E(K, M, λ′, η′, W) holds for all large W whenever λ′, η′ > 2M (6.2). Take the parameters (2^(p+1), K, M): then ρ = 12·2^(p+1), λ > 2M and η ≥ λ (5.1), so 12.1 gives T₀. At a scale with T ≥ T₀, every family of slabs, each with at least one terminal, within size B(p) and width B(t), has a compression by 11.5. T₀ depends on p, z and t, on K and σ from (CS), and on M and the threshold of PR_φ, and is not made explicit (12.1, Checks).

Route detail: in full, given the classes.

Comparison. ArithmeticTensorPricesPartII §8.1(c), in the dyadic reading, and PlanarPricesInPositiveCharacteristic §2.4 (c_m), modulo m, state the same implication without the four class hypotheses, with locators; the library's term carries the classes as hypotheses, and NoPatchRuleByDiagonalization §4.3(b) says how 13.1 and the classes give those inputs. The classes are closed in NoPatchRuleByDiagonalizationPartII §3.2(b) (OL) and §4.3 (SR), and in the planned NoPatchRuleByDiagonalizationPartIII §3.4 for (PC), given the class (NS) of its §2.4 (the names and sums of PlanarPricesInPositiveCharacteristic §2.2(c)), and §7.4 for (CS); with these terms supplied, the library applies the implication in its final statement (FF/NoPatch.lean, no_patch, FF being lean/OAI/AlgebraicGeometry/FunctionFieldBSD/SpectralPrices). No statement here rests on these comparisons.

**Checks.**

- *Where the readings enter.* The same statement serves both readings; the reading enters only through ω_φ, expansions and nearness (NoPatchRuleByDiagonalization §§1.1 and 1.2), and the routes split by it only in 4.4 and in 6.3(i); every other route above is read once for both readings.
- *Where the classes enter.* The sections that take a class as a hypothesis are these and no others: (PC) in Layer 2 (2.1–2.3), 11.3 and 11.5; (OL), through the existence of exhibits, in 7.1, 7.4, 9.2–9.4, 11.3 and 11.5; (SR), through the bound on the ports of exhibits, in 9.1–9.4, 11.3 and 11.5; (CS), through the separator schemes it gives for every A, in 13.1 and 13.2, which take all four.

### 13.2 Compression for every t

Prove: given (PC), (OL), (SR) and (CS), in every reading φ, if PR_φ holds, then for all p, z, t ∈ ℕ there is T₀ such that, at every scale with T ≥ T₀, every family of slabs (indexed by any set), each with at least one terminal, within size B(p) and width B(t), has a compression with parameters z and t in φ. Compressions with parameters z and t are defined for every t ∈ ℕ (NoPatchRuleByDiagonalization §3.4), and the compression property is the case t ≥ 100 of this conclusion.

Locator: OAI26lib, D/GrammarStep.lean (PatchImpliesCompression.stepFlavor, whose term discards the hypothesis t ≥ 100). Lean: `compression_every_t`.

*Needs:* 5.1, 6.2, 11.5, 12.1; NoPatchRuleByDiagonalization §3.2; NoPatchRuleByDiagonalization §3.4; NoPatchRuleByDiagonalization §4.1.

Route: let p, z, t ∈ ℕ. (CS) at the shrink 12·2^(p+1) gives K ≥ 1 and σ with a separator scheme for (A, 12·2^(p+1), K) of at most (A + 2)^σ letters for every A; PR_φ at K gives M such that E(K, M, λ′, η′, W) holds for all large W whenever λ′, η′ > 2M (6.2). With the parameters (2^(p+1), K, M), λ > 2M and η ≥ λ (5.1), so 12.1 gives T₀, and at a scale with T ≥ T₀ every such family has a compression by 11.5. No step uses t ≥ 100.

Route detail: in full, given the classes.

**Checks.**

- *t = 0.* At t = 0 the slabs have rules small at width B(0) = 1, so at most two states per vertex and messages in {0, 1}², and the compression has kits with at most 2^(B(100)) records; 13.2 gives it, while CP_φ does not speak of t < 100.

### Examples

The two readings in one statement; the classes taken by each layer; slabs of width B(0).

### Dependencies

13.1 uses 5.1, 6.2, 11.5, 12.1, NoPatchRuleByDiagonalization §3.2, NoPatchRuleByDiagonalization §3.4, NoPatchRuleByDiagonalization §4.1 and NoPatchRuleByDiagonalization §4.3. 13.2 uses 5.1, 6.2, 11.5, 12.1, NoPatchRuleByDiagonalization §3.2, NoPatchRuleByDiagonalization §3.4 and NoPatchRuleByDiagonalization §4.1.

## Downstream consumers

- *NoPatchRuleByDiagonalization.* 13.1 is the route of its named input (I2_φ) (its §4.3), which enters the conditional failure of the patch rule (its §5.1(b)) and, through it, the failure of the patch rule in every reading (its §5.2) and the end goals of the Summary.
- *The planned NoPatchRuleByDiagonalizationPartX*, phase B and the final statements, cites 13.1 for (I2_φ), with the classes supplied, and 12.1 for the threshold of the compression property, which is not made explicit.
- *The planned NoPatchRuleByDiagonalizationPartIX*, compression implies phase A, weaves tiles by the step of 2.2(i), whose general form is 0.1.
- *ArithmeticTensorPricesPartII §8.1(c) and PlanarPricesInPositiveCharacteristic §2.4 (c_m)* state the same implication without the classes, with locators; NoPatchRuleByDiagonalization §4.3(b) derives them from 13.1 and the classes.

## Scope and ownership

This roadmap owns:

- environment sockets over any alphabet (0.1);
- the invariants "well" for kits with heat and "ready" for cut decks, the overhead of a reset, volumes, bills and budgets, and the accounting lemma: the record bound, volume above size, invariance under projections, budgets on decks, the count of tuples and the trim bound (Layer 1);
- the reset of a kit into a cut deck, built from a panel certificate, a separator scheme and recoded messages, with the certification of panels and cuts by tiles, the unique lift, the refinement and readiness, and the reset theorem (Layer 2);
- the kit of a slab, and bundle values and budgets of slab kits at the initial gate (Layer 3);
- the clipping predicate, its lemma, and clipping of a product of expansions in the dyadic reading and in every reading (Layer 4);
- the parameters of a round, sound gates, the extended gate, tariffs and the tariff lemma (Layer 5);
- allowances, bounded alternatives, the expansion clause of the patch rule as a predicate, cooled and fresh alternatives, and correct catalogs with their existence (Layer 6);
- the bounds on the output of a correct catalog (Layer 7); the joint value and the joint shrink (Layer 8); one round on a bundle: the fibre estimate, acceptance and volume, the budget of the outputs and the nearness of bundle values (Layer 9);
- the schedule and the plan with its eleven conditions and its lemma (Layer 10); stages, the initial stage, the advance, the final stage and compression under the plan (Layer 11); the plan at large scales by the degree count (Layer 12);
- the route of the input (I2_φ) in every reading, and its form for every t (Layer 13).

Stated by other roadmaps and not restated here:

- NoPatchRuleByDiagonalization: readings, ω_φ and expansions (§1.1); nearness and its calculus (§1.2); scales (§1.3); port maps (Layer 2), panels with b terminals (§2.1) and cuts (§2.3); local rules, smallness, partition functions, patches, pieces and the patch rule PR_φ (§3.2); sockets, realisation, kits with heat, decks and full kits (§3.3); configurations, costs, weights, cost gates, κ_φ, bundle values, slabs, compressions and the compression property CP_φ (§3.4); the classes (PC), (OL), (SR) and (CS) as named statements (§4.1); the input (I2_φ) as a named statement (§4.3), whose route is 13.1.
- The planned NoPatchRuleByDiagonalizationPartVII: masses and configurations of unweighted kits (§1.1), projections and the unique-lift criterion (§§2.1, 2.2 and 2.4), refinements, the four-port recoding and trimming (§§3.1–3.3), full kits over their decks, aggregate weights and the regrouped bundle value (§§4.1–4.3), transfer and socket counts (§§5.1 and 5.2), boundaries of a width (§7.1), terminal observations, additivity and #m ≤ mass_q(m) (§8.1), the count of families of multisets (§8.2(iii)), cut decks, descriptors and their bounds (§§9.1–9.3), exhibits, their identities, the bound on ports and the factorised weight with its boundary count (§§11.1–11.4), alternatives, catalogs and the expanded deck (§§12.1–12.3), and the bijection of choices with its accounting (§§13.1 and 13.2).
- NoPatchRuleByDiagonalizationPartII: windows with ports and substitution (§3.3); the routes of (OL) and (SR) (§§3.2 and 4.3), a comparison only.
- The planned NoPatchRuleByDiagonalizationPartIII: the routes of (NS), (PC) and (CS) (§§2.4, 3.4 and 7.4), with the separator constant of (CS) (§7.4), a comparison only.
- PlanarPricesInPositiveCharacteristic §2.2: environments and tests, panel certificates, separator schemes, the classes (a), (b), (d) and (e) and the constant of (e); §2.4: the input (c_m), a comparison only.
- ArithmeticTensorPricesPartII §8.1: its input (c), a comparison only.

The bound on partition functions used in 7.5 is a step of its route (at most 2^(W·n) choices of states, each a product of weights in {−1, 0, 1}), not a separate target.

Not in this part: the routes of the statements of the planned NoPatchRuleByDiagonalizationPartVII; the routes of the classes (NoPatchRuleByDiagonalizationPartII §§3.2 and 4.3 for (OL) and (SR), the planned NoPatchRuleByDiagonalizationPartIII §§2.4, 3.4 and 7.4 for (NS), (PC) and (CS)); the use of the compression property in the two phases and the final assembly (the planned NoPatchRuleByDiagonalizationPartIX and NoPatchRuleByDiagonalizationPartX). No statement here discharges a class: 13.1, 13.2 and the sections that say "given (PC)", "given (OL)" or "given (SR)" (Layer 2 says it in its setting) take the classes as hypotheses. No explicit value of T₀ is stated.

## Exact supplier contracts

### From Mathlib

- `Fintype.prod_sum` (`Mathlib/Algebra/BigOperators/Ring/Finset.lean`): a finite product of finite sums is the sum over the families of indices of the products (3.2, 4.3).
- `Filter.atTop` (`Mathlib/Order/Filter/AtTopBot/Defs.lean`) and `Filter.comap` (`Mathlib/Order/Filter/Defs.lean`): "for all large W" and "at every scale with T large" (6.2, 12.1), with `Filter.eventually_atTop` (`Mathlib/Order/Filter/AtTopBot/Basic.lean`) and `Filter.eventually_comap` (`Mathlib/Order/Filter/Map.lean`) to extract thresholds.
- `Finset.abs_sum_le_sum_abs` (`Mathlib/Algebra/Order/BigOperators/Group/Finset.lean`): the bound on partition functions and on low parts (4.3, 7.5).
- `Fintype.prod_sigma` (`Mathlib/Data/Fintype/BigOperators.lean`) and `Nat.card` (`Mathlib/SetTheory/Cardinal/Finite.lean`): regrouping over the parts of a bundle and the counts (9.1, 1.5).
- `Multiset`, `ZMod`, `finsum` (`Mathlib/Algebra/BigOperators/Finprod.lean`) and ℚ-linear maps (`LinearMap`): the carriers of the restated definitions of the Lean file (multisets of records and configurations, expansion modulo m, bundle values, maps limited by k).

### From Tau Ceti

- Nothing at the pin: Tau Ceti has no port maps, sockets, kits, local rules or patch rule.

### From TauCetiRoadmap.NoPatchRuleByDiagonalization

- §1.1: readings, ω_φ and expansion, with the two proofs that split by the reading (4.4, 6.3).
- §1.2: nearness and its calculus (b)(i)–(iv) (4.3, 8.1, 9.4, 11.3).
- §1.3: scales, B(i), N and D, and T^f < 2^T with f ≥ 10^5000 (Layers 10–12).
- §2.1 and the opening of its Layer 2: port maps and panels with b terminals (3.1, 11.5); §2.3: cuts of shrink a and block size K (2.2).
- §3.2: local rules, smallness, partition functions, pieces and PR_φ (1.2, 2.1, 3.1, 6.1, 6.2, 6.3, 7.5, 13.1, 13.2).
- §3.3: sockets, realisation with (a)(ii), kits with heat and decks (0.1, Layers 1–3).
- §3.4: configurations, costs, weights, cost gates, κ_φ, bundle values, slabs, compressions with their size conditions, and CP_φ (Layers 1, 3, 5, 11 and 13).
- §4.1: the classes (PC), (OL), (SR) and (CS) as named hypotheses (Layers 2, 7, 9, 11 and 13); §4.3: the named input (I2_φ), whose route is 13.1.

### From TauCetiRoadmap.NoPatchRuleByDiagonalizationPartVII

- §1.1: unweighted kits, structural configurations and masses (1.4, 3.1); §2.1, §2.2 and §2.4: projections, their action on configurations and the unique-lift criterion (1.5, 2.2); §3.1: refinements keep bundle values (2.2, 11.3, 11.4); §3.2: matching patterns and the four-port recoding (2.1, 2.2); §3.3: trimming (1.5, 11.4).
- §4.1–§4.3: the projection of a full kit onto its deck, aggregate weights, and bundle values regrouped over structural configurations (1.5, 7.4, 9.3, 9.4).
- §5.1 and §5.2: transfer along equal multisets and socket counts (3.1).
- §7.1: boundaries of a width, over which the factorised weight is summed (9.1).
- §8.1: terminal observations, additivity and #m ≤ mass_q(m) for q ≥ 1 (1.5, 6.3); §8.2(iii): the count of families of multisets (1.5).
- §9.1–§9.3: cut decks, layouts, descriptors and their bounds (1.2, 2.1, 6.1, 6.3, 7.2, 7.3, 7.5).
- §11.1–§11.4: exhibits given (OL), their identities, the bound on ports given (SR), the factorised weight and the count of boundaries (6.3, 7.1, 7.5, 9.1, 9.2).
- §12.1–§12.3: alternatives, catalogs and the expanded deck (6.1, 6.3, 6.4, 7.2, 7.4, 7.5); §13.1 and §13.2: the bijection of choices and the accounting (7.1, 9.1, 9.2, 9.4).

### From TauCetiRoadmap.NoPatchRuleByDiagonalizationPartII

- §3.3: windows with ports, substitution in panels and the glued map, for the fresh alternatives (6.3). §3.2(b) and §4.3, the routes of (OL) and (SR), are named in the comparison of 13.1 only.

### From TauCetiRoadmap.PlanarPricesInPositiveCharacteristic

- §2.2: environments and tests (0.1, 2.1); maps limited by k, partitions into connected blocks and sparseness up to k, through the class (SR) and the cuts of the guarantee of a cut deck (Layers 2, 9 and 13); panel certificates, statement (d) (Layer 2); separator schemes, statement (e), with the constant K = 1025^(32768a)·(8a + 1) at shrink a (Layer 2, 12.1, 13.1); the classes (a), (b), (d) and (e) through NoPatchRuleByDiagonalization §4.1.
- §2.4: the input (c_m), compared in 13.1.

### From TauCetiRoadmap.ArithmeticTensorPricesPartII

- §8.1: the input (c), compared in 13.1.

## References

- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI, commit 25d68c0, 2026. Machine-written, unrefereed, Apache-2.0. Files of the folder NumberTheory/Transcendence/Tensor/Diagonal named per section: GrammarReset, Clip, GrammarExpand, GrammarStep, GrammarSpec, GrammarSocket, GrammarProject, PatchSpec and PatchLocal; the final statement in AlgebraicGeometry/FunctionFieldBSD/SpectralPrices/NoPatch.lean.
