# Roadmap: pressure laws and tagged packets, part X

**Summary.** The programme this roadmap serves ends in three results that the source collection's formal assemblies reach from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (ZerosOfEllipticLFunctions); the rank of such a curve equals the order of its L-function at s = 1 (RankAndOrderOfVanishing); and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). It serves them through PressureLawsAndTaggedPackets, whose condition Engines(P, C) on a setup it proves here for every setup with the pressure laws, and through PressureLawsAndTaggedPacketsPartXII, whose packet estimates take that condition as input; it proves none of the three results.

It is the tenth of twelve parts restating the formal library behind the pressure chapter of a machine-written manuscript on the Riemann hypothesis for elliptic curves over ℚ. Its objects live on a *radio*: a forward world w at a prime p on a finite set α, over a scene with tripods and a number field K Galois over ℚ, carrying the ring 𝕎 = W(A_w) of two-sided ghost sequences, the rings 𝔹 = 𝕎 ⊗ O_K and 𝒬 = K ⊗ 𝕎, and a germ stage R. A *test* is a port of R: that of a *channel* (an ideal of 𝔹 saturated for the integers and stable under the lifted projections), those of the powers of a branch ideal (*tags*) and of the ideals of elements deep through every number of digits (*read depths*), and the layers of a *decoder* (a layer structure at the prime 2). Desks of a setup P over a number field F meet radios at their *stations*.

Its headline theorems:
- *The digit supply.* For every number field K, every H > 0 and every chip system 𝒞 (a finite set of buckets that sorts each disc |x| ≤ e^w into pieces of diameter at most e^(w−1)), every readout mode digitizes at (H, 1 + (H + 1)(H + 2)N), N the number of chips of the mode. So DigitSupply holds; the grid of 81 buckets, a chip system, makes its constants explicit.
- *The layout supply.* For every A ≥ 1, Layouts holds with the constant C = 10⁶A².
- *The gate step.* The prism statement, Local, DigitSupply and Layouts give a C ≥ 1 with Engines(P, C) for every number field F, every scene with tripods and every setup P over it with the pressure laws. All four premises hold, and C = 10⁶·e^(2·10⁶) works.
- *Tests read the world.* A signal is paid at depth d exactly when every coordinate of it hits at depth d on every label of the world; and a map is frozen for the hue of a decoder exactly when it is quiet.

Four neighbours place it: PressureLawsAndTaggedPackets supplies worlds, desks, setups and the interfaces Probing, Laws, SeedGate, Works and Engines; PressureLawsAndTaggedPacketsPartIII the prism statement, branch kernels and layer structures; PressureLawsAndTaggedPacketsPartV radios, stations, steps, consoles and the premises DigitSupply and Layouts; and PressureLawsAndTaggedPacketsPartVI, PressureLawsAndTaggedPacketsPartVII, PressureLawsAndTaggedPacketsPartIX and PressureLawsAndTaggedPacketsPartXI, read as one area, the calculus on a stage, the seed and lane transactions and the separation of values on a forward world.

Below, Layer 1 builds the tests at one radio (channels with the frozen maps of a hue, tags, read depths, decoders, routing through seeds and chords, and purchases of free reads); Layer 2 reads them at stations, proves that steps are upgrades and that consoles exist, and proves the seed gate and the perturbation gate on desks; Layer 3 proves the digit supply and the layout supply with their arithmetic lemmas on O_K; Layer 4 composes them into the gate step and computes its constant.

## Conventions

- **Sources and status.**
  - OAI26RHE is the manuscript, cited by printed numbers. OAI26lib is its formal library at commit 25d68c0; its locators are paths followed by declaration names in plain type, with RC = lean/OAI/NumberTheory/RankCircuits, SH = RC/Sharp, TS = SH/Test, PL = SH/Payload, GT = SH/Gate and ER = lean/OAI/NumberTheory/EllipticRank. These are the library's names, not Lean names of this roadmap. Both texts are machine-written and unrefereed.
  - Every section carries a status. *T1*: the route written is complete from Mathlib, the cited sections and earlier sections. *T2*: the statement is exact; the route is an outline naming the library's steps in order with what each takes, and the detailed proof is the collection's at the files named. "Proved in the collection's Lean development" means that the library has a declaration with a closed term for the statement; nothing is built here, and no statement rests on the library being free of sorry. A section that only defines has status *definitions*.
  - The names Channel, Tagged, Paid, Decoder, Localized, Routed, Seeded, Chord, Gift and Funded are the library's and are kept so that the other parts of the family can cite them; the lower-case names (rational, gauge, digit, depth, noise, charge, bucket, stone, boost, fare and the like) are words for the objects they define.
- **Numbering.** The other parts of the family cite the sections of this roadmap as §1–§11; here the minor id is that number:

  | Cited as | Here | Subject |
  | --- | --- | --- |
  | §§1–6 | 1.1–1.6 | channels, slots and frozen maps; tags; read depths; decoders; routing, seeds and chords; purchases |
  | §§7–8 | 2.7–2.8 | reports, steps, barriers and consoles; the two gates on desks |
  | §§9–10 | 3.9–3.10 | the digit supply; the layout supply |
  | §11 | 4.11 | the gate step |

  A citation "§n" or "§n(x)" of this roadmap in the other parts of the family means the section with minor id n here and its clause (x). The clause labels follow the same numbering; 1.1(a′) and 1.1(d), 1.3(b′), the clauses "at every prime" of 1.4, 2.7(d)–(g), 3.9(a′), 3.9(a″) and 3.9(f′), 3.10(a′), 3.10(b′), 3.10(d′) and 3.10(e′), and 4.11(c′) have no counterpart in it.
- **The other parts of the family.** PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPacketsPartIV, PressureLawsAndTaggedPacketsPartV, PressureLawsAndTaggedPacketsPartVI, PressureLawsAndTaggedPacketsPartVII, PressureLawsAndTaggedPacketsPartIX and PressureLawsAndTaggedPacketsPartXI are cited by the ids their READMEs carry, with a section sign. In PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPacketsPartIV, PressureLawsAndTaggedPacketsPartV, PressureLawsAndTaggedPacketsPartVI, PressureLawsAndTaggedPacketsPartVII and PressureLawsAndTaggedPacketsPartIX, as in this roadmap, the section that the family cites as §n of that part is its section k.n of Layer k, with minor id n. The sections used are PressureLawsAndTaggedPacketsPartIII §2.4 (the ghost ring), §3.7 (Witt prisms and the prism statement PrismAPI), §3.8 (PrismAPI holds), §4.9 (branch kernels and the tag rule) and §4.10 (layer structures and Local); PressureLawsAndTaggedPacketsPartIV §4.8 (tilings of O_K); PressureLawsAndTaggedPacketsPartV §2.3 (normals, actions, stages, ports, rates, markers, hues), §2.4 (watches and games), §2.5 (the germ stage), §3.6 (radios, stations, steps), §3.7 (barriers, cabins, consoles, Games and ConsoleSupply), §4.8 (modes, Digits, DigitSupply, layouts, Valid, Layouts) and §4.9 (GateStep, GateStepAll and the composition of the gate step); PressureLawsAndTaggedPacketsPartVI §§1.1–1.6 (the calculus on one stage, with tracks and likeness in 1.6) and §3.12 (fuel); PressureLawsAndTaggedPacketsPartVII §2.5 (layers on a stage and pure outputs), §3.8 (the prefix relation), §3.9 (decoding), §4.11 (prefix fuel) and §4.12 (the seed transaction); PressureLawsAndTaggedPacketsPartIX §2.6 (the reserve), §3.9 (vocabularies and response tables), §4.10 (supplies, upshots and target widths) and §4.11 (the lane transaction); PressureLawsAndTaggedPacketsPartXI §1.2 (vanishing, with finite interpolation in (d)(ii) and the separation of values on a forward world in (d)(iii)). So "Part V §6(a)" in the family is PressureLawsAndTaggedPacketsPartV §3.6(a), and so on.
- **Fields, places and bands.** As in PressureLawsAndTaggedPackets (Conventions): n_K = [K : ℚ], Arch K the ring maps K → ℂ, har_σ(x) = Re σ(x) + Im σ(x), a finite place v = (p, ι_v) with ι_v : K → ℂ_p, R_K = log|d_K|/n_K. A band b = (a_b, b_b) has 0 < a_b < b_b, ℓ_b = log(b_b/a_b), μ_b = 1/a_b − 1/b_b, c·b = (c·a_b, c·b_b); r ∈ b means a_b < r < b_b; a band j lies inside b when a_b < a_j and b_j < b_b. O_K[1/N] is the set of x ∈ K with N^k·x ∈ O_K for some k ∈ ℕ.
- **The standing radio of Layer 1.** K is a number field Galois over ℚ, S a scene with tripods T (seven axes), p a prime, α a finite set and u = (T, w) a radio at p on α (PressureLawsAndTaggedPacketsPartV §3.6(a)): w is a forward world at p on α. Put 𝕎 = W(A_w), the ring of two-sided ghost sequences over the algebra of w (PressureLawsAndTaggedPackets §1.4); 𝔹 = 𝕎 ⊗_ℤ O_K; 𝒬 = K ⊗_ℤ 𝕎; ι : 𝔹 → 𝒬 the ring map y ⊗ c ↦ c ⊗ y, injective (PressureLawsAndTaggedPacketsPartV §3.6(a)); R the germ stage of the action id ⊗ e^W_(F,U) on 𝒬 with T, with algebra A_R and its projections e_(F,U); emb : 𝔹 → A_R the map ι followed by the constant germs. For x : α → O_K, hear(x) = tune(x) = emb(signal x) (PressureLawsAndTaggedPackets §1.4, PressureLawsAndTaggedPacketsPartV §3.6(a)), and rec_(F,U)(x) = (e^W_(F,U) ⊗ id)(signal x) ∈ 𝔹, so that e_(F,U)(hear x) = emb(rec_(F,U)(x)). For a ℤ-basis of O_K, coord_i : O_K → ℤ are the coordinate maps; unless said otherwise the basis is Mathlib's `NumberField.RingOfIntegers.basis`.
- **Points, ports and tracks.** A point o of R has a rate r_o > 0 and a slice s_o (PressureLawsAndTaggedPacketsPartV §2.3). A port Π is *stable* if e_(F,U) maps it into itself for every frame F and cell U; Π·Π′ ⊆ Π″ means that Π(x) and Π′(y) give Π″(xy). A *track* (PressureLawsAndTaggedPacketsPartVI §1.6) is a family of ports T(k, r), k ∈ ℕ, r ∈ ℝ, each All and closed under K-scalars, with T(0, 0) everything and T(j, a)·T(k, b) ⊆ T(j + k, a + b); y is *T-on with k tokens* if s_o y ∈ T(k, r_o) at every point o, and *in the window (k, z, δ)* if this holds at the points with |log r_o − z| ≤ δ. For a hue η, elements y, y′ are *alike in η* if y − y′ lies on η (On, Window and Like of PressureLawsAndTaggedPacketsPartVI §1.6). The *trivial hue* is {0}.
- **Letters.** π ∈ O_K is the element of a layer structure, as in PressureLawsAndTaggedPacketsPartIII §4.10; the library and other parts of the family write it ϖ, which here is only a Teichmüller lift of p in A_inf (PressureLawsAndTaggedPackets §1.4). A Teichmüller element of A_inf in 1.3 is written θ. P is a setup; Π a port; η a hue; 𝔇 a decoder; Θ a design (PressureLawsAndTaggedPackets §2.10) with a layout l; d a depth; λ > 0 a scale factor of depths; the costs of a flow are Q_z(v, s, t), always with the desk or context as subscript.
- **Witnesses.** The signed binary steps of 3.10(c): step(0, 0, +) = 1/4 and step(0, 1, −) = −1/8, so x is inside (0, (+)) exactly when 0 < x < 1/2. The prefix multiplier: tint(π, m, j) is 1 for j < m and π for j ≥ m, so tint(π, 2, 1) = 1 and tint(π, 2, 2) = π. The cost of digits: charge(H, N) = 1 + (H + 1)N(H + 2), so charge(1, 324) = 1945.
- **Words with other meanings.** A *station* is one of PressureLawsAndTaggedPacketsPartV §3.6(b), not a ready reel of PressureLawsAndTaggedPacketsPartIV §2.2. *gauge(d)* is an ideal of 𝕎, not a gauge in the sense of other roadmaps of the tree. A *chip system* (3.9) is unrelated to the chip agreement of PressureLawsAndTaggedPacketsPartII. *Funded* is said of a station (1.6), not of a patch of PressureLawsAndTaggedPacketsPartVIII. The *tiles* of a layout (3.10(f)) are not those of PressureLawsAndTaggedPacketsPartVIII. *digit(d)* (1.3) is not Digits of PressureLawsAndTaggedPacketsPartV §4.8. *Tagged* (1.2) is a condition on a port of a radio, not the simple tag or PowerTag of PressureLawsAndTaggedPackets §1.9. *Decoder*, *channel* and *layout* name the objects defined here and in PressureLawsAndTaggedPacketsPartV §4.8, not the decoders of permutation networks, the channels of coding theory or the layouts of a finite set elsewhere in the tree.
- **The analytic input.** No section uses a zero of a zeta function or the prime-count statement P of RankAndOrderOfVanishing §4.1. The gate step takes the prism statement, Local, the supplies of digits and layouts, tripods and the pressure laws; Dirichlet's unit theorem enters only 3.10(a). In the library, counted from import lines, the import closures of TS/Transmission.lean (125 files of the collection) and of PL/Complete.lean (54 files) contain no file of RC/Analytic/Zeta or RC/Analytic/DES and not RC/Analytic/PNT.lean, and SH/Gates.lean reaches RC/Analytic/PNT.lean only through SH/Flowering.lean, the file that defines GateStep.

## Layer 1: tests at one radio

The tests that a radio runs, all of them ports of its germ stage: the ports of channels, with the cell criterion of slots and the frozen maps of a hue; tags of every order; read depths and paid signals; decoders at the prime 2 and at every prime; the transfer of tags and read depths along routes, seeds and chords; and the purchase of free reads at stations. Throughout, the standing radio u of the Conventions is fixed.

### 1.1 Rational ideals, channels, slots and frozen maps

**Statement.**

(a) For an ideal I of 𝔹 put rational(I) = {x ∈ 𝒬 : n·x = ι(y) for some integer n ≥ 1 and some y ∈ I}, an additive subgroup of 𝒬. Then rational(𝔹) = 𝒬; I·J ⊆ H gives rational(I)·rational(J) ⊆ rational(H); and if I is *saturated* (n·y ∈ I with n ≥ 1 an integer gives y ∈ I), then ι(x) ∈ rational(I) if and only if x ∈ I.

(a′) The three claims of (a) hold for every commutative ring M in place of 𝕎, with 𝔹_M = M ⊗_ℤ O_K, 𝒬_M = K ⊗_ℤ M and ι_M(y ⊗ c) = c ⊗ y, whether or not ι_M is injective. (a) is the case M = 𝕎.

(b) A *channel* is a saturated ideal I of 𝔹 mapped into itself by e^W_(F,U) ⊗ id for every frame F and every cell U. Then rational(I) is preserved by the projections id ⊗ e^W_(F,U) of 𝒬 on cells, and port(I), the set of germs lying in rational(I) at 𝒰-most indices, 𝒰 being the ultrafilter of the germ stage (PressureLawsAndTaggedPacketsPartV §2.5(c)), is a port of R that is All, an ideal and stable. port(𝔹) is everything; I ⊆ J gives port(I) ⊆ port(J); I·J ⊆ H gives port(I)·port(J) ⊆ port(H). Moreover port(I) contains emb(x) if and only if x ∈ I; it contains e_(F,U)(hear x) if and only if rec_(F,U)(x) ∈ I; and hear x lies on port(I) if and only if rec_(F,U)(x) ∈ I for every frame F and every positive cell U.

(c) *Slots.* For every frame F and band b, e_(F, slab_F(b)) is the stage's horizontal slab between a_b and b_b, the composite of the horizontal cuts at b_b and at −a_b. Let Π be a stable port.
- If U is a positive cell, E ⊆ ℝ is closed and contains q₁ for every q ∈ U, and s_o x ∈ Π at every point o with r_o ∈ E, then e_(F,U)x ∈ Π.
- x lies on Π if and only if e_(F,U)x ∈ Π for every frame F and every positive cell U.
- If e_(F, slab_F(b))x ∈ Π and r_o ∈ b, then s_o x ∈ Π.

(d) *Frozen maps.* Still functions, blind pairs and frozen maps of a hue are those of PressureLawsAndTaggedPacketsPartV §3.6(a). Let η be a hue of R.
- (i) The still functions of η, the x : α → K with tune(x) on η, form a K-subalgebra of α → K.
- (ii) A map x : α → K is frozen for η if and only if it is still. For x : α → O_K, x is frozen if and only if hear x lies on η; so hear x and hear y are alike in η if and only if x − y is frozen.
- (iii) *Coding.* For every map f : α → β there is enc : β → O_K, injective on the values of f, such that f is frozen if and only if enc ∘ f is, and every map l from β to a nonempty set Z has a map g : O_K → Z with l ∘ f = g ∘ enc ∘ f.
- (iv) *Splitting along opposite slopes.* Let l be a line, a and b reals with −b < a, and x, y : α → K with Slope(l, a, tune x) and Slope(−l, b, tune y). If x + y is frozen for η, then x is frozen for η.
- (v) *The trivial hue.* A map f : α → β is frozen for the trivial hue if and only if w vanishes on f: proj_(F,U)(g ∘ f) = 0 for every frame F, every positive cell U and every g : β → A_inf.

Route (T1).
- (a), (a′). Every element of 𝒬_M is a finite sum of terms (c_k/n_k) ⊗ m_k with c_k ∈ O_K; multiplying by the product of the n_k gives ι_M of an element of 𝔹_M, so rational(𝔹_M) = 𝒬_M. Products: n·x = ι(y) and n′·x′ = ι(y′) give nn′·xx′ = ι(yy′). For the last claim: K = ℚ ⊗_ℤ O_K, so through ι_M the ring 𝒬_M is ℚ ⊗_ℤ 𝔹_M, and the kernel of ι_M is the ℤ-torsion of 𝔹_M. So n·ι(x) = ι(y) with y ∈ I gives m(n·x − y) = 0 for some integer m ≥ 1, hence mn·x = m·y ∈ I and x ∈ I by saturation; the converse takes n = 1. For M = 𝕎 the map ι is injective (PressureLawsAndTaggedPacketsPartV §3.6(a)) and m = 1.
- (b) Ports of subgroups preserved by the projections (PressureLawsAndTaggedPacketsPartV §2.5(c)), with (a); monotonicity, products and the ideal property hold at 𝒰-most indices, the meet of two 𝒰-large sets being 𝒰-large. emb(x) is a constant germ, which lies 𝒰-most in rational(I) if and only if ι(x) lies in it, 𝒰 being proper; then (a). e_(F,U) ∘ emb = emb ∘ (e^W_(F,U) ⊗ id) (PressureLawsAndTaggedPacketsPartV §3.6(a)). The last claim is (c).
- (c) slab_F(b) = {q₁ < b_b} ∩ {−q₁ < −a_b} is cut out by two half-spaces; the projections to them are the cuts of the horizontal normal of F at b_b and of its negative at −a_b, which equal those of ±h because equivalent normals have equal cuts (PressureLawsAndTaggedPacketsPartV §2.3(f)), and projections compose on cells. The cell claim: e_(F,U)x lies on Π, since at a point o with r_o ∈ E stability applies (slices commute with projections to cells), while at a point with r_o ∉ E a band about r_o inside the open complement of E has a slab disjoint from U, so the slice of e_(F,U)x vanishes; U lies in the slab of a band b′ with a_b′ > 0, an element lying on Π has its slab in Π (PressureLawsAndTaggedPacketsPartVI §1.3(d)), and that slab fixes e_(F,U)x. The equivalence: E = ℝ one way, slabs the other. The last claim is the slab law of the stage at the slice of o (PressureLawsAndTaggedPacketsPartVI §1.3(d)).
- (d)(i) Hues are All ideals, so sums and K-multiples of still functions are still; tune is a K-algebra map whose values are positive (PressureLawsAndTaggedPacketsPartV §3.6(a)), and the product of two positive elements lying on a hue lies on it (PressureLawsAndTaggedPacketsPartVI §1.5(e)); 1 lies on every port (PressureLawsAndTaggedPacketsPartVI §1.3(d)).
- (d)(ii) The first claim is PressureLawsAndTaggedPacketsPartV §3.6(a)(vi), whose route there is complete given its claim (v), which is (i) here; it runs as follows. A still function is frozen, by the definition of blind pairs. Conversely, let x be frozen: whenever x(a) ≠ x(b), the pair (a, b) is not blind, so some still function separates a and b. *Finite interpolation* (PressureLawsAndTaggedPacketsPartXI §1.2(d)(ii)) then puts x among the still functions: a K-subalgebra M of the maps from a finite set α to K contains every f such that any a, b with f(a) ≠ f(b) are separated by some g ∈ M; it is applied to the subalgebra of still functions of (i). For x : α → O_K, frozenness of x as a map to O_K and to K agree, and tune(x) = hear x; hear is additive, so hear x − hear y = hear(x − y).
- (d)(iii) The values of f form a finite set; an injection of it into O_K, extended by 0, is enc. Frozenness compares values only through equality, which enc preserves and reflects on the values of f; g is l after the inverse of enc on its image, extended off the image by a point of Z, which needs Z nonempty.
- (d)(iv) Choose t with −b < t < a. The separation of slopes (PressureLawsAndTaggedPacketsPartVI §1.4(d)) gives Matches(high(l, t), tune(x) + tune(y), tune(x)): at every point o, s_o tune(x) = high(l, t)(s_o tune(x + y)). By (ii) tune(x + y) lies on η, which is All, so tune(x) lies on η, and x is frozen by (ii).
- (d)(v) By (iii) it suffices to treat f : α → O_K. The trivial hue is stable, so by (ii) and (c) f is frozen if and only if e_(F,U)(hear f) = 0, that is rec_(F,U)(f) = 0, for every frame F and positive cell U; in a basis of O_K this says that proj_(F,U)(coord_i ∘ f) = 0 for every i. If w vanishes on f, these projections vanish. Conversely, the coordinates coord_i ∘ f are integer-valued maps whose projections to every positive cell vanish, and two distinct values of f differ in some coordinate; the separation of values on a forward world (PressureLawsAndTaggedPacketsPartXI §1.2(d)(iii)) then says that w vanishes on f. For general f, w vanishes on f if and only if it vanishes on enc ∘ f, every map from β to the nonempty set A_inf factoring through enc on the values of f.

*Needs:* PressureLawsAndTaggedPackets §§1.1, 1.3, 1.4 and 1.5; PressureLawsAndTaggedPacketsPartV §§2.3, 2.5 and 3.6; PressureLawsAndTaggedPacketsPartVI §§1.3, 1.4 and 1.5; PressureLawsAndTaggedPacketsPartXI §1.2; Mathlib `TensorProduct`, `Subalgebra`, `Filter.Germ`, `NumberField.RingOfIntegers.basis`.

Locators: OAI26lib TS/Radio.lean (rational, rational_full, rational_product, rational_inc, inc_inj), TS/Channel.lean (Channel, Channel.port, all, port_stable, full, mono, product, ideal, at_embed, at_hear, on_iff), TS/Slots.lean (e_slab, Port.Stable.cell, Port.Stable.on_iff, Port.ok.of_band), GT/Microscope.lean (ports of preserved subgroups), TS/Frozen.lean (Radio.still, Blind, Frozen, frozen_tune, frozen_oa, like, codec, frozen_split, frozen_vanish_int, frozen_vanish) and RC/DeskTheory/Vanish.lean (Proof.mem_of_sep, finite interpolation); proved in the collection's Lean development. OAI26RHE 3.6.3 (p. 244) tests in a ring tensored with O through basis coordinates; the library tests over K and returns to 𝔹 through saturated ideals. Behind (a): through ι, 𝒬 is the localisation of 𝔹 at the nonzero integers, rational(I) is the extension of I and the last claim of (a) is the contraction of an extended ideal (Mathlib `IsLocalization.mem_map_algebraMap_iff` describes the extension); the route proves (a) directly.

*Status:* definitions; (a)–(c) T1; (d) T1 given the separation of PressureLawsAndTaggedPacketsPartXI §1.2(d)(iii), which is T2 there.

**Checks.**

- *Saturation is needed.* For M = ℤ and K = ℚ, 𝔹_M = ℤ and 𝒬_M = ℚ; the ideal 2ℤ is not saturated, and ι(1) = 1 lies in rational(2ℤ) = ℚ (2·1 = ι(2)) although 1 ∉ 2ℤ.
- *No injectivity is needed.* For M = ℤ/2, 𝒬_M = K ⊗ ℤ/2 = 0 while 𝔹_M = (ℤ/2)^(n_K) ≠ 0, so ι_M is not injective; every y ∈ 𝔹_M has 2y = 0, so 𝔹_M is the only saturated ideal and the last claim of (a′) holds, both sides being true for every x.
- *Interpolation needs a subalgebra.* On α = {a, b}, the K-line spanned by the indicator of {a} separates a and b but does not contain the constant 1, whose values need no separation; a subalgebra contains 1.
- *Coding needs a nonempty target.* For α = β = ∅, f the empty map and l the empty map from β to Z = ∅, no map O_K → ∅ exists, O_K being nonempty, so the factorisation of 1.1(d)(iii) fails without its hypothesis on Z; when β is nonempty, every set receiving a map from β is nonempty, and the hypothesis excludes nothing.

### 1.2 Tags

Assume the prism statement PrismAPI (PressureLawsAndTaggedPacketsPartIII §3.7). Let v : K → ℂ_p be a ring map and n ∈ ℕ.

**Statement.**

(a) tags(v, n), the ideal branch(v, 0)^n of 𝔹 (PressureLawsAndTaggedPackets §1.4), is a channel, equal to 𝔹 for n = 0. The *tag track* has T(n, r) = port(tags(v, n)) for every r ∈ ℝ. For x : α → O_K and a band b, *Tagged(v, b, n, x)* means that port(tags(v, n)) contains s_o(hear x) at every point o with r_o ∈ b.

(b) Tagged(v, b, n, x) holds if and only if Tag_w(F, slab_F(j), v, n, x) holds for every frame F and every band j inside b.

(c) *At stations.* Let P be a setup over (F, S), x a desk on α, κ : K → F a ring map, v = (p, ι_v) a finite place of F and f : α → O_K. PowerTag(κ, b, n, x, f) gives Tagged(ι_v ∘ κ, b, n, f ∘ sym) on the radio of every station of x at v. Under Probing, Tagged(ι_v ∘ κ, b, n, f) on the radio of the home station of x at every finite place v gives PowerTag(κ, b, n, x, f).

Route.
- (a) (T2) Take a prism at (v, 0) with μ < 1 (the fine clause). Membership in branch(v, 0)^n is divisibility by β̂^n, where β̂ is the image of β(0, 1), the node of shift 0 and trivial colour (PressureLawsAndTaggedPacketsPartIII §4.9(a)). Stability: e^W_(F,U) ⊗ id is linear over the image of A_inf (PressureLawsAndTaggedPacketsPartIII §2.4(e)), and β̂ comes from A_inf ⊗ O_K through the prism's map. Saturation, by induction on n: if β̂^n divides n′·y with n′ ≥ 1 an integer, the evaluation at the node kills n′·y, and n′ is invertible in the ℂ_p-algebra A_w, so the evaluation kills y and β̂ divides y; β̂ is a nonzerodivisor and cancels (RC/W/Branch.lean, located in the route of PressureLawsAndTaggedPacketsPartIII §4.9(a)). The track laws are those of 1.1(b), with branch^j·branch^k = branch^(j+k).
- (b) (T1) By 1.1(b)–(c): one way with E = [a_j, b_j]; the other through a band j inside b about r_o.
- (c) (T1) (b), with the tag rule along the station's carry (PressureLawsAndTaggedPackets §2.1; it holds under PrismAPI by PressureLawsAndTaggedPacketsPartIII §4.9(b)) at the slabs, which are horizontally bounded cells. The converse is (b) at the home station, whose world is x_v.

*Needs:* §1.1; PressureLawsAndTaggedPackets §§1.4, 1.5, 1.9, 2.1 and 2.2; PressureLawsAndTaggedPacketsPartIII §§2.4, 3.7 and 4.9; PressureLawsAndTaggedPacketsPartV §3.6; PressureLawsAndTaggedPacketsPartVI §1.6.

Locators: OAI26lib TS/Tags.lean (tags, tag_free, tagTrack, Tagged, tagged_iff), TS/Station.lean (Station.tagged, tag_home); RC/W/Tag.lean and RC/W/Branch.lean located; proved in the collection's Lean development.

*Status:* definitions; (a) T2; (b), (c) T1.

**Checks.**

- *Order 0.* tags(v, 0) = 𝔹, whose port is everything, so Tagged(v, b, 0, x) always holds, as Tag of order 0 does (PressureLawsAndTaggedPackets §1.5).

### 1.3 Read depths and paid signals

**Statement.**

(a) gauge(d) = {x ∈ 𝕎 : Deep_k(d, x) for every k ∈ ℕ} is an ideal of 𝕎. gauge(a)·gauge(b) ⊆ gauge(a + b); n·x ∈ gauge(d) with n ≥ 1 an integer gives x ∈ gauge(d); and every additive map f : 𝕎 → 𝕎 with f(θ·z) = θ·f(z) for θ in the image of A_inf, in particular every e^W_(F,U) (PressureLawsAndTaggedPacketsPartIII §2.4(e)), maps gauge(d) into itself. gauge(d) = 𝕎 for d ≤ 0.

(b) digit(d), the ideal of 𝔹 generated by the y ⊗ 1 with y ∈ gauge(d), is a channel. x ∈ digit(d) if and only if every coordinate of x in Mathlib's integral basis of O_K lies in gauge(d). digit(a)·digit(b) ⊆ digit(a + b), and digit(d) = 𝔹 for d ≤ 0.

(b′) The coordinate criterion of (b) holds in every ℤ-basis (β_i) of O_K: digit(d) = ⊕_i gauge(d) ⊗ β_i.

(c) depth(a) = ⋂_(b<a) port(digit(b)) is a port that is All, an ideal and stable; depth(b) ⊆ depth(a) for a ≤ b; depth(a)·depth(b) ⊆ depth(a + b); depth(0) is everything. The *depth track* of (d, fee) has T(k, r) = depth(r·d − k·fee). For x : α → O_K, *Paid(d, x)* means that depth(r_o·d) contains s_o(hear x) at every point o.

(d) **Theorem.** Paid(d, x) holds if and only if Hit_w(l, 0, d, coord_i ∘ x) holds for every coordinate i and every label l, in Mathlib's integral basis or, by (b′), in any ℤ-basis of O_K.

Route.
- (a) (T2) Deep_k is closed under sums and multiples and is multiplicative in the depth (RC/W/Depth.lean). Saturation by strong induction on n: if p | n, Deep_(k+1)(d, p·y) holds if and only if Deep_k(d, y) does; if p ∤ n, some a, b ∈ 𝕎 have a·p^k + b·n = 1, p^k·x is deep through k digits, and x = a·p^k·x + b·n·x. The maps f: for 0 ≤ b < d (a depth ≤ 0 is no condition) some Teichmüller θ ∈ A_inf has b < −log|ghost_0(θ)| < d; then x = θ·y + p^k·z by PressureLawsAndTaggedPacketsPartIII §2.4(c), so f(x) = θ·f(y) + p^k·f(z) is deep through k digits at −log|ghost_0(θ)|, hence at b; and depth is closed from below.
- (b), (b′), (c) (T1) From (a) and 1.1: O_K is free over ℤ, so the extension of an ideal J of 𝕎 to 𝔹 is ⊕_i J ⊗ β_i in any basis; the coordinates of (e^W_(F,U) ⊗ id)x are the e^W_(F,U) of the coordinates of x, which gives stability; for c < a + b some e has c − b < e < a, so digit(e)·digit(c − e) ⊆ digit(c). The depth track has T(0, 0) = depth(0) and T(j, a)·T(k, b) ⊆ T(j + k, a + b) by the product law of (c).
- (d) (T1) Forward: for a label (F, U, k), a cell V ⊆ U (positive, as U is) and c with c ≤ q₁·d on V, 1.1(c) with the closed set {r : c ≤ r·d} puts e_(F,V)(hear x) in depth(c); so for b < c the coordinates of rec_(F,V)(x), which are the projections of the coord_i ∘ x, are deep through k digits at b, hence at c, depth being closed from below. Backward: at a point o and b < r_o·d, a band about r_o inside the open set {r : b < r·d} and the hit at its slab put rec in digit(b), and 1.1(c) concludes. In another basis the coordinates are ℤ-linear combinations of those in the first, and hits are closed under ℤ-linear combinations.

Comparison. Where a Teichmüller θ ∈ A_inf with |ghost_0(θ)| = e^(−d) exists, PressureLawsAndTaggedPacketsPartIII §2.4(c) gives gauge(d) = ⋂_k (θ, p^k).

*Needs:* §1.1; PressureLawsAndTaggedPackets §§1.4 and 1.5; PressureLawsAndTaggedPacketsPartIII §2.4; PressureLawsAndTaggedPacketsPartVI §1.6; Mathlib `NumberField.RingOfIntegers.basis`.

Locators: OAI26lib TS/DepthGauge.lean (gauge, mem_gauge, gauge_mul, gauge_sat, mem_map_iff, digit, digit_mem, digit_product, digit_nonpos, depth, depth_all, depth_ideal, depth_stable, depth_mono, depth_product, depth_zero, depthTrack, Paid, paid_hit); RC/W/Depth.lean located; proved in the collection's Lean development.

*Status:* definitions; (a) T2; (b)–(d) T1.

**Checks.**

- *Depths at most 0.* Deep_k(d, x) with d ≤ 0 asks |ghost_j(D^m x)| ≤ exp(−p^j·d) at every j, a bound ≥ 1 that every element of 𝕎 meets; so gauge(d) = 𝕎, digit(d) = 𝔹 and depth(0) is everything, as stated, and Paid(0, x) holds for every x, as Hit_w(l, 0, 0, ·) does.

### 1.4 Decoders

**Definitions.** Let p = 2. A *decoder* 𝔇 = (π, r) on u is a layer structure (π, r, w) at 2 (PressureLawsAndTaggedPacketsPartIII §4.10: ideals L_n of 𝔹) with r ≥ 1. *Localized(S, π)*: every radio at 2 on a finite set over S has a decoder (π, r) for some r. *At every prime p*: a decoder at p on a radio at p is a layer structure at p (π, r, w) (PressureLawsAndTaggedPacketsPartIII §4.10, every prime) with r ≥ 1, and Localized_p(S, π) is defined in the same way. For a decoder, port_n(𝔇) is the set of germs lying in ι(L_n) at 𝒰-most indices, and an element y of A_R has *level n* if it lies on port_n(𝔇).

**Statement.** Let 𝔇 = (π, r) be a decoder on u, at 2 unless said otherwise.

(a) noise(𝔇) = ⋂_n L_n is a channel, and hue(𝔇) = port(noise(𝔇)) is a hue. hear x lies on hue(𝔇) if and only if Quiet(x); so hear x and hear y are alike in hue(𝔇) if and only if Quiet(x − y).

(b) port_n(𝔇) contains emb(x) if and only if x ∈ L_n; port_n decreases in n; port_m·port_n ⊆ port_(m+n); y ∈ port_n gives 2y ∈ port_(n+r); y ∈ port_n and y² ∈ port_(2n+1) give y ∈ port_(n+1); for y ∈ port_0, π·y ∈ port_(n+1) if and only if y ∈ port_n; and y ∈ port_0 with y ∈ hue(𝔇) gives y ∈ port_n for every n. Hence (port_n) is a family of layers on R that decodes (hue(𝔇), π), in the sense of PressureLawsAndTaggedPacketsPartVII §§2.5(a) and 3.9(a).

(c) hear x has level 0; it has level n if and only if rec_(F,U)(x) ∈ L_n for every frame F and every positive cell U; level n for every n gives Quiet(x); level k·r together with "2^k | x(a) − x(a′) implies x(a) = x(a′)" gives Quiet(x); and 2^k·hear x has level k·r.

(d) For every set β and f : α → β, f is frozen for hue(𝔇) if and only if Quiet(f).

*At every prime p*, for a decoder at p on a radio at p: (a), (c) with p^k in place of 2^k, and (d) hold as stated; in (b), y ∈ port_n gives p·y ∈ port_(n+r), and for every m ≥ 2, y ∈ port_n and y^m ∈ port_(mn+1) give y ∈ port_(n+1), the other laws of (b) being unchanged. The clause "(port_n) is a family of layers on R that decodes (hue(𝔇), π)" is at p = 2 only: the layers of PressureLawsAndTaggedPacketsPartVII §2.5(a) carry the doubling and squaring laws at 2.

Route (T1), from 1.1, PressureLawsAndTaggedPacketsPartIII §4.10 and PressureLawsAndTaggedPacketsPartV §§2.5 and 3.6.
- (a) The stability and saturation clauses of the layer structure make noise a channel; then 1.1(b) and the silence clause (projections of signal(f) in every L_n exactly when Quiet(f)).
- (b) Each germ is the germ of a family (y_j), and lies in port_n if and only if y_j ∈ ι(L_n) for 𝒰-most j; each law holds index by index from one clause of the layer structure (products; 2 ∈ L_r, or p ∈ L_r; strictness; the step for π), ι being injective. For the last claim, y_j = ι(z_j) with y_j ∈ rational(noise), so z_j ∈ noise by 1.1(a). Doubling a level with r ≥ 1 gives y + y ∈ port_(n+1), which with strictness at squares makes (port_n) layers in the sense of PressureLawsAndTaggedPacketsPartVII §2.5(a); the step and the last claim are Decode of PressureLawsAndTaggedPacketsPartVII §3.9(a).
- (c) L_0 = 𝔹; 1.1(c) for port_n, which is stable by the stability clause, with the first claim of (b); the silence and decoding clauses; induction on k with the doubling (or with p ∈ L_r).
- (d) By 1.1(d)(iii) code the values of f injectively into O_K: f is frozen if and only if hear(enc ∘ f) lies on hue(𝔇) (1.1(d)(ii)), if and only if Quiet(enc ∘ f) by (a), if and only if Quiet(f), every map from β to the nonempty set A_inf factoring through the code on the values of f (Quiet quantifies over the maps into A_inf, PressureLawsAndTaggedPackets §1.5).

*Needs:* §1.1; PressureLawsAndTaggedPackets §1.5; PressureLawsAndTaggedPacketsPartIII §4.10; PressureLawsAndTaggedPacketsPartV §§2.5 and 3.6; PressureLawsAndTaggedPacketsPartVII §§2.5 and 3.9; PressureLawsAndTaggedPacketsPartVI §1.3 (for the third Check only).

Locators: OAI26lib TS/Decoder.lean (Decoder, noise, noise_mem, hue, ink_iff, like_iff, image_mem, port, at_embed, anti_port, product, double, strict_port, step_port, quiet_port, layers, decoding, level_zero, level_iff, quiet_of_level, quiet_of_digit, level_two_pow), TS/Frozen.lean (Decoder.frozen_quiet), TS/Reports.lean (Localized); proved in the collection's Lean development at p = 2. OAI26RHE 3.6.8, the paragraph "Multiplying the order at a prime P" (p. 259), computes levels with a uniformizer T, T^e associated to P, and reads the lowest digits as quiet; here r plays e, the level laws are the clauses of the layer structure, and the quiet test is that of the layer structure at the prime of the radio.

*Status:* definitions; T1, the clauses at every prime included.

**Checks.**

- *The rationals at 2.* For K = ℚ the layer structure of PressureLawsAndTaggedPacketsPartIII §4.10 has π = 2 and r = 1; the step and the doubling law agree: 2y ∈ port_(n+1) if and only if y ∈ port_n, for y ∈ port_0.
- *ℚ(i) at 2.* π = 1 + i and r = 2: 2 = −i(1 + i)² gives 2y ∈ port_(n+2), and 4·hear x has level 4 = k·r at k = 2, as (c) says.
- *The last law of (b) asks membership in the hue.* For K = ℚ at 2, take the layer structure of PressureLawsAndTaggedPacketsPartIII §4.10 on a world with nonzero algebra: π = 2, r = 1 and L_n the preimage of the multiples of 2^n in the quotient of 𝕎 by the elements that, for every k, are deep through k digits at some positive depth. Then 1 = emb(1) lies in port_0 (L_0 = 𝔹) and lies on hue(𝔇), its slice at every point being 0 (PressureLawsAndTaggedPacketsPartVI §1.3(d)); but 1 ∉ L_1, 2 not being a unit of that quotient (PressureLawsAndTaggedPacketsPartIII §4.10), so 1 ∉ port_1 by the first law of (b), and 1 ∉ hue(𝔇) by 1.1(b), as noise ⊆ L_1. With "lies on" in place of membership the law would put 1 in every port_n.

### 1.5 Routing, seeds and chords

Let msg_j (j ∈ J), x_i (i ∈ I), y and z be maps α → O_K, band_i, b and c bands, and soft a flag.

**Definitions and statement.**

(a) *Routed(soft, m, L, a, b, c, ε; msg, band, x; y)* means: Scale(m, L, a) (PressureLawsAndTaggedPackets §2.9), ε ≥ 0, and for every track T and every point o, if every hear(msg_j) is T-on with 0 tokens and, for every i and every point s such that [r_o ∈ L·b implies r_s ∈ band_i] and [if soft, then r_s·a·μ_(band_i) ≤ (r_o/L)(a·μ_c + ε)], s_s(hear x_i) ∈ T(1, r_s), then s_o(hear y) ∈ T(m, r_o).

(b) *Tag transfer.* Under PrismAPI, Routed and Tagged(v, band_i, 1, x_i) for every i give Tagged(v, L·b, m, y).

(c) *Depth transfer.* If Routed holds with soft true, λ ≥ 0 and D, h ∈ ℝ, Paid(λD − h, msg_j) for every j and Paid(λ(D − a·μ_(band_i)) − h, x_i) for every i give Paid(λ(D − (rate(m, L, a, c) + ε)) − h, y) (rate of PressureLawsAndTaggedPackets §2.9).

(d) *The window lemma.* Let L ≥ 1, r_o, r_s > 0, t and δ real with |log r_s − (log r_o − log L + log t)| ≤ δ, and let k be a band such that every w > 0 with |log w − log t| ≤ δ has w·b inside k and, if soft, w·a·μ_k ≤ a·μ_c + ε. Then r_o ∈ L·b implies r_s ∈ k, and, if soft, r_s·a·μ_k ≤ (r_o/L)(a·μ_c + ε). (log is Mathlib's, with log t = log|t|; the lemma is applied with t > 0.)

(e) *Seeds.* For x, p : {0, …, L − 1} → (α → O_K), *Seeded(π, m, ε; x, p; y)* is the prefix relation of PressureLawsAndTaggedPacketsPartVII §3.8(a) of order m, precision g_ε = 32 − log ε (the seed precision of PressureLawsAndTaggedPacketsPartVII §4.12), multiplier π and tint 1 at every index i < L, between the inputs hear x_i, the fillers hear p_i and the output hear y. Its clauses are: (track) for every track T and point o, if each hear x_i is in the window (1, log r_o − log L, e^(−4g_ε)) and each hear p_i is T-on with 0 tokens, then s_o(hear y) ∈ T(m, r_o); (specialize) for every hue η in which each hear x_i is alike hear p_i, there are u_i ∈ A_R with Pure(L, hear p_i, u_i) (PressureLawsAndTaggedPacketsPartVII §2.5(b): if hear p_i lies on a hue so does u_i; level n of hear p_i gives level Ln of u_i; level n of hear p_i with level Ln + 1 of u_i gives level n + 1 of hear p_i) and hear y alike Σ_i π^i·u_i.
**Theorem.** If Scale(m, L, a), Fit(a, b), Fit(a, c), 0 < ε ≤ 1, a_c + ε·a ≤ a_b and b_b + ε·a ≤ b_c, then Seeded(π, m, ε; x, p; y) gives Routed(true, m, L, a, b, c, ε; p, (c)_i, x; y), with the fillers as messages and every input band equal to c. If Seeded(π, m, ε; x, p; y) holds with the element π of a decoder 𝔇 = (π, r) at 2, and every x_i − p_i and y are frozen for hue(𝔇), then every p_i and every x_i is frozen for hue(𝔇).

(f) *Chords.* Let Θ be a design (PressureLawsAndTaggedPackets §2.10) with messages M, sensors i with bands band_i, centres center_i and goals goal_i, and l a layout of Θ with L lanes (PressureLawsAndTaggedPacketsPartV §4.8(c)), with prefix code p_j, booster code r and k ∈ ℕ. For msg : α → M and x : I → (α → O_K), *Chord(l, π, soft, m, a, b, g; msg, x; y, z)* is the lane upshot of PressureLawsAndTaggedPacketsPartIX §4.10(b), with message signals hear(e ∘ msg) for e : M → O_K, sensor signals hear x_i and outputs hear y and hear z. Its clauses are: (track) for every track T and point o, if every message signal is T-on with 0 tokens and, for every t > 0 and every sensor i with Supplies(soft, a, g, b, t, band_i) (PressureLawsAndTaggedPacketsPartV §4.8(c)), hear x_i is in the window (1, log r_o − log L + log t, e^(−4g)), then s_o(hear y) ∈ T(m, r_o); (specialize) for every hue η in which each hear x_i is alike hear(goal_i ∘ msg), hear y is alike hear z; (decode) for every hue η in which each hear x_i is alike hear(center_i ∘ msg), there are U_j ∈ A_R (j < L) with Pure(L, hear(p_j ∘ msg), U_j) and hear y alike Σ_j π^j·U_j + 2^(kL)·hear(r ∘ msg).
**Theorem.** Chord and Scale(m, L, a) give Routed(soft, m, L, a, b, b, e^(−g); (e ∘ msg)_e, band, x; y); and for every hue η, if every x_i − goal_i ∘ msg is frozen, so is y − z.

(g) *Resolution.* Let 𝔇 be a decoder at 2, k ∈ ℕ, f_j : α → O_K (j < L) such that 2^k | f_j(a) − f_j(a′) only when f_j(a) = f_j(a′), boost : α → O_K, and z_j ∈ A_R with Pure(L, hear f_j, z_j). If Σ_j π^j·z_j + 2^(kL)·hear(boost) lies on hue(𝔇), then every f_j and boost are frozen for hue(𝔇).

(h) *Collapse of a chord.* Assume PrismAPI. Let 𝔇 be a decoder at 2, a chord as in (f) whose layout is valid for (π, soft, m, a, b, g, A, B, C, R) (PressureLawsAndTaggedPacketsPartV §4.8(c)), v : K → ℂ_2 a ring map, and for each i ∈ pad some band c with 2a_c < b_c and Tagged(v, c, 1, goal_i ∘ msg). If every x_i − goal_i ∘ msg and z are frozen for hue(𝔇), then msg and every x_i are frozen for hue(𝔇).

Route (T1 given the cited statements of PressureLawsAndTaggedPacketsPartVII and PressureLawsAndTaggedPacketsPartIX).
- (b) The track clause for the tag track of 1.2: the messages are tagged at order 0, which is everything, and r_o ∈ L·b puts r_s in band_i, where the tag of order 1 holds; at a point with r_o ∉ L·b, Tagged(v, L·b, m, y) asks nothing.
- (c) The track clause for the depth track of (λD − h, fee) (1.3(c)), with fee = λ(r_o/L)(a·μ_c + ε) at the fixed point o. The messages lie in T(0, r_s) = depth(r_s(λD − h)). An admissible point s has λ·r_s·a·μ_(band_i) ≤ fee, so depth(r_s(λ(D − a·μ_(band_i)) − h)) ⊆ T(1, r_s), depth being antitone. At o, m·fee ≤ λ·r_o(rate(m, L, a, c) + ε) because m ≤ L, so T(m, r_o) ⊆ depth(r_o(λ(D − (rate + ε)) − h)).
- (d) Put w = r_s·L/r_o > 0; then |log w − log t| ≤ δ, so w·b lies inside k, r_s = w·r_o/L, and both conclusions follow by multiplying by r_o/L.
- (e) Routing: (d) at t = 1 and k = c with δ = e^(−4g_ε) = ε⁴e^(−128) ≤ ε/100. Then |w − 1| ≤ ε/4 (as 1 − w ≤ −log w and w − 1 ≤ e^(log w) − 1 ≤ 2|log w| for |log w| ≤ 1); so w·a_b ≥ a_b − (ε/4)a_b > a_b − ε·a ≥ a_c and w·b_b ≤ b_b + (ε/4)b_b < b_b + ε·a ≤ b_c, as a > 0 and a_b < b_b ≤ 2a (Scale, Fit); and (w − 1)·a·μ_c ≤ (ε/4)·2 ≤ ε, as a·μ_c < a/a_c ≤ 2 (Fit). Collapse: by 1.4(d) p_i is frozen if and only if it is quiet, which follows from level n of hear p_i for every n (1.4(c)); that is the decoding of the prefix relation Seeded (PressureLawsAndTaggedPacketsPartVII §3.9(d)) for the layers of 1.4(b), which decode (hue(𝔇), π) with the multiplier π of Seeded, with the inputs alike the fillers (1.1(d)(ii)), the fillers at level 0 (1.4(c)) and hear y alike 0. Then x_i = (x_i − p_i) + p_i is frozen, frozen maps to O_K being closed under sums (1.1(d)(i)–(ii)).
- (f) Track: (d) at the t given by Supplies, with δ = e^(−4g), k = band_i, c = b and ε = e^(−g). Tie: the specialize clause with 1.1(d)(ii).
- (g) g = Σ_j π^j·z_j has level 0 (the level clause of Pure and the power law of decoding, PressureLawsAndTaggedPacketsPartVII §§2.5(b) and 3.9(b)); t = 2^(kL)·hear(boost) has level Lkr (1.4(c)); g is alike −t, so has level Lkr (PressureLawsAndTaggedPacketsPartVII §3.9(b)); recovery (PressureLawsAndTaggedPacketsPartVII §3.9(c)) gives level kr of each hear f_j, so f_j is quiet and frozen (1.4(c)–(d)); by the hue clause of Pure each z_j, hence g, lies on the hue, then t, and hear(boost) = 2^(−kL)·t.
- (h) The offset goal_i − center_i is frozen: off the pad it is 0 (Valid); on the pad, a band j inside c with 2a_j < b_j and the padding clause of the layer structure (PressureLawsAndTaggedPacketsPartIII §4.10), applied to center_i ∘ msg (divisible by π or 2, Valid) and the offset (0 or 1), with the tags at the slabs of j (1.2(b)), make it quiet, hence frozen (1.4(d)). So hear x_i is alike hear(center_i ∘ msg); y − z and z frozen put hear y on the hue; the decode clause and (g), with the lift clause of Valid, freeze every p_j ∘ msg and r ∘ msg; injectivity of s ↦ (r(s), (p_j(s))_j, offsets) (Valid) freezes msg, then each x_i.

*Needs:* §§1.1, 1.2, 1.3 and 1.4; PressureLawsAndTaggedPackets §§1.9, 2.9 and 2.10; PressureLawsAndTaggedPacketsPartIII §4.10; PressureLawsAndTaggedPacketsPartV §§3.6 and 4.8; PressureLawsAndTaggedPacketsPartVI §1.6; PressureLawsAndTaggedPacketsPartVII §§2.5, 3.8, 3.9 and 4.12; PressureLawsAndTaggedPacketsPartIX §4.10.

Locators: OAI26lib TS/Routing.lean (Routed, Routed.tag, Routed.paid, routing), TS/Seeding.lean (Seeded, seed_slack, Seeded.routed, Seeded.collapse), TS/Homing.lean (Chord, Chord.routed, Chord.tie, Decoder.resolve, octave, Chord.collapse); proved in the collection's Lean development. Against OAI26RHE 3.6.8, the paragraphs "Combining tags on a packet" (p. 258), "A uniform construction at order m" and "Specializing the masks" (p. 260): one routing statement serves tags and read depths through tracks, at P = 2; the slot window is |log w − log t| ≤ e^(−4g) and the soft mode adds a price condition; the pad bit is 0 or 1, the centre divisible by π or 2, the band of ratio more than 2, where the manuscript has a digit in [0, P), a centre divisible by P and a sensor of ratio P·e^ε.

*Status:* definitions; T1.

**Checks.**

- *The seed window.* At ε = 1/10, δ = e^(−4g_ε) = 10^(−4)·e^(−128) ≤ 1/1000 = ε/100. With a = 1, b = (0.9, 1.1) and c = (0.8, 1.3): Fit(a, b) and Fit(a, c) hold (1.1 ≤ 1.7·0.9 and 1.3 ≤ 1.7·0.8 = 1.36), a_c + ε·a = 0.9 ≤ a_b and b_b + ε·a = 1.2 ≤ b_c; for |w − 1| ≤ ε/4 = 0.025, w·b ⊆ (0.8775, 1.1275), inside c. At ε = 1 no band c meets the hypotheses of (e) with Fit(a, c): a_c + a ≤ a_b and Fit force b_c ≥ b_b + a > a_b + a ≥ a_c + 2a ≥ 5a/2 > 2a, against b_c ≤ 2a.
- *The window lemma at its centre.* For L = 1, t = 1 and δ = 0 the only w is 1 and r_s = r_o, so the conclusion reads "r_o ∈ b implies r_o ∈ k", which holds because b lies inside k.
- *The collapse needs Seeded.* For a map q : α → O_K that is not frozen for hue(𝔇), the data x_i = p_i = q and y = 0 make every x_i − p_i = 0 and y frozen while no p_i is; so the collapse of (e) holds only with Seeded(π, m, ε; x, p; y), which these data fail.

### 1.6 Purchases

Let P be a setup over (F, S) whose flow satisfies the flow laws (PressureLawsAndTaggedPackets §1.8).

**Definitions and statement.**

(a) For a desk z on γ, a finite place v and tests t, q at v on γ, *Gift(z, v, t, q)* means Q_z(v, 0, t + t′ + q) ≤ Q_z(v, 0, t + t′) for every test t′. Gifts add, finite sums of gifts are gifts, and q′ ≤ q gives Gift(t, q′) from Gift(t, q). *Separation:* if for all a, b ∈ γ with f(a) ≠ f(b) some gift q for t has an exact read at depth ≥ d whose values at a and b differ, then the exact read of f at depth d is a gift for t.

(b) If γ is finite, u is a radio at p_v on γ, Sound(the context of z, v, 0, t, h, w_u) holds (PressureLawsAndTaggedPackets §2.2), h ≤ d, and Y : γ → N → O_K has Paid(d − h, Y(·)(n)) on u for every n, then the exact read of Y at depth d is a gift for t.

(c) *Funded(s, t, λ, h)*, for a station s of a desk y on β (PressureLawsAndTaggedPacketsPartV §3.6(b)), an exact test t on β and λ, h ∈ ℝ: for every exact read (d, g) of t, with g : β → A′, and every l : A′ → O_K, Paid(λ·d − h, l ∘ g ∘ sym) holds on the radio of s.

(d) **Theorem.** Assume Probing. Let y be a desk on β, t an exact test, Y : β → N → O_K and d ∈ ℝ. If for every finite place v, every station s of y at v, every λ > 0 and every h, Funded(s, t, λ, h) gives Paid(λ·d − h, Y(sym(·))(n)) for every n, then Free(y, t, Y, d) (PressureLawsAndTaggedPackets §2.9).

Route (T1).
- (a) Associativity of tests and monotonicity of Q (PressureLawsAndTaggedPackets §1.8). Separation: the sum of the gifts chosen for the finitely many pairs is a gift and determines f at depth d, so the read of f lies below it.
- (b) For a pair with Y(a) ≠ Y(b) choose n and a coordinate f = coord_i(Y(·)(n)) with f(a) ≠ f(b), and k with p^k > |f(a) − f(b)|; by 1.3(d) the hit through k digits on the slab of the band (1, p) at depth d − h holds, the digit clause of Sound makes the read of f modulo p^k at depth d a gift, and it separates a and b; then (a).
- (d) Given z with Carries(y, id; z, f) and a test t′ ≥ t ∘ f, compare the cold cost of t′ with the read of Y ∘ f added through t ∘ f + t′. By the cold law of Probing it is the limit, as λ → ∞, of Q_z(v, 0, ·)/λ at a finite place v with depths multiplied by λ. At each λ > 0 the sound law with anchor h = min(0, λ·d) gives a forward world that continues the carry of y, hence a station of y at v, Funded by the exact clause of Sound and 1.3(d); the hypothesis and (b) make the read at depth λ·d a gift; divide by λ and let λ → ∞.

*Needs:* §§1.1 and 1.3; PressureLawsAndTaggedPackets §§1.6, 1.7, 1.8, 1.9, 2.2 and 2.9; PressureLawsAndTaggedPacketsPartV §3.6.

Locators: OAI26lib TS/Purchase.lean (Gift, Gift.add, Gift.sum, Gift.of_le, Gift.separate, paid_gift, Funded, free); proved in the collection's Lean development. The purchase is the collection's own; (d) is a limit of hot costs.

*Status:* definitions; T1.

**Checks.**

- *The empty gift.* q = 0 is a gift for every t, both sides of the defining inequality being Q_z(v, 0, t + t′).

### Examples

The tag track at order 0, which is everything (1.2); depths at most 0 (1.3); the layers 2^n of ℚ and (1 + i)^n of ℚ(i) as decoders at 2 (1.4); the seed window at ε = 1/10 (1.5).

### Dependencies

1.1 needs PressureLawsAndTaggedPackets §§1.1, 1.3, 1.4 and 1.5; PressureLawsAndTaggedPacketsPartV §§2.3, 2.5 and 3.6; PressureLawsAndTaggedPacketsPartVI §§1.3, 1.4 and 1.5; and PressureLawsAndTaggedPacketsPartXI §1.2. Its clause (d) is the one that needs PressureLawsAndTaggedPacketsPartVI §§1.4 and 1.5 and PressureLawsAndTaggedPacketsPartXI §1.2. 1.2 needs 1.1, PressureLawsAndTaggedPackets §§1.4, 1.5, 1.9, 2.1 and 2.2, PressureLawsAndTaggedPacketsPartIII §§2.4, 3.7 and 4.9, PressureLawsAndTaggedPacketsPartV §3.6 and PressureLawsAndTaggedPacketsPartVI §1.6. 1.3 needs 1.1, PressureLawsAndTaggedPackets §§1.4 and 1.5, PressureLawsAndTaggedPacketsPartIII §2.4 and PressureLawsAndTaggedPacketsPartVI §1.6. 1.4 needs 1.1, PressureLawsAndTaggedPackets §1.5, PressureLawsAndTaggedPacketsPartIII §4.10, PressureLawsAndTaggedPacketsPartV §§2.5 and 3.6, PressureLawsAndTaggedPacketsPartVII §§2.5 and 3.9, and, for its third Check only, PressureLawsAndTaggedPacketsPartVI §1.3. 1.5 needs 1.1–1.4, PressureLawsAndTaggedPackets §§1.9, 2.9 and 2.10, PressureLawsAndTaggedPacketsPartIII §4.10, PressureLawsAndTaggedPacketsPartV §§3.6 and 4.8, PressureLawsAndTaggedPacketsPartVI §1.6, PressureLawsAndTaggedPacketsPartVII §§2.5, 3.8, 3.9 and 4.12, and PressureLawsAndTaggedPacketsPartIX §4.10. 1.6 needs 1.1, 1.3, PressureLawsAndTaggedPackets §§1.6, 1.7, 1.8, 1.9, 2.2 and 2.9, and PressureLawsAndTaggedPacketsPartV §3.6.

## Layer 2: reports at stations, steps and consoles, and the two gates on desks

Let P be a setup over (F, S), T tripods on S (seven axes), K a number field Galois over ℚ and κ : K → F a ring map. This layer reads the tests of Layer 1 at the stations of desks: vanishing as frozen maps, steps as upgrades, barriers as slopes, the moves and consoles, and the seed and perturbation gates of PressureLawsAndTaggedPackets §2.9 and §2.10.

### 2.7 Reports, steps, barriers and consoles

**Statement.** Throughout, x is a desk of P on a finite set α; in (a) and (b), f is a map from α to a set β.

(a) If Vanish_x(f) and s is a station of x at a finite place v, then f ∘ sym is frozen for every hue of the radio of s.

(b) Under Probing, if f ∘ sym is frozen for the trivial hue at every station of x at every finite place, then Vanish_x(f).

(c) **Theorem.** Assume Probing. Let Step(x, y, prev, cost) (PressureLawsAndTaggedPacketsPartV §3.6(c)), Localized(S, π), and z a desk with Carries(y, id; z, id). Suppose that for every embedding v : F → ℂ_2, every station s of z at (2, v), every r and every decoder 𝔇 = (π, r) on the radio of s, prev ∘ sym is frozen for hue(𝔇). Then e_z = 0.

(d) *Steps are upgrades.* Under Probing, Step(x, y, prev, cost) gives Upgrade(x, y, prev, cost) (PressureLawsAndTaggedPackets §2.9).

(e) *Barriers give slopes.* Let β be finite, f : α → β and Barrier(x, l, t, f) (PressureLawsAndTaggedPacketsPartV §3.7(a)). For every station s of x at a finite place, every g : β → K and every slice i of its radio at a rate r, the slice s_i(tune(g ∘ f ∘ sym)) lies in Mark(l, t·r); hence Slope(l, t, tune(g ∘ f ∘ sym)).

(f) *The split and ground moves*, for g ≥ 1 and a line l (Pad as in PressureLawsAndTaggedPacketsPartV §3.7(a)).
- (split, under Angular and Grading) For f : α → Pad(e^g) and t ∈ ℝ, some desk y on Pad(e^(8g)) × α has Step(x, y, pr₂, e^(−g)), Barrier(y, l, t + e^(−32g), pr₁) and Barrier(y, −l, −t + e^(−32g), (u, a) ↦ f(a) − u).
- (ground, under Angular) For every c > 0 some desk y has Step(x, y, id, c), and every station of y is safe along its own map sym.

(g) **Theorem (the console supply).** Under Angular and Grading, the machine game on every Ω (PressureLawsAndTaggedPacketsPartV §3.7(c)) is live (PressureLawsAndTaggedPacketsPartV §2.4(b)), and Games(K, T, P) holds: every desk has a console. Hence ConsoleSupply (PressureLawsAndTaggedPacketsPartV §3.7(e)) holds: for every number field F, scene S, tripods T, setup P over (F, S) with Angular and Grading, and every number field K Galois over ℚ, Games(K, T, P).

Route (T1).
- (a) Vanishing passes along the station's carry on horizontally bounded cells (Carries transports the vanishing of projections there, PressureLawsAndTaggedPackets §1.5), in particular on the slabs slab_F(b), which are positive and horizontally bounded. Code the values of f ∘ sym into O_K (1.1(d)(iii)); then e_(F, slab_F(b)) kills hear(enc ∘ f ∘ sym) for every frame F and band b, its coordinates being projections of maps that factor through f ∘ sym. The slabs suffice: by the slab clause of 1.1(c) every slice of hear(enc ∘ f ∘ sym) is 0, so it lies on the trivial hue, and f ∘ sym is frozen for the trivial hue (1.1(d)(ii) and (iii); the first claim of 1.1(d)(ii) is PressureLawsAndTaggedPacketsPartV §3.6(a)(vi)). And a pair blind for a hue η is blind for the trivial hue, the still functions of the trivial hue being still for η, so a map frozen for the trivial hue is frozen for η.
- (b) Home stations (PressureLawsAndTaggedPacketsPartV §3.6(b)) and the criterion for the trivial hue (PressureLawsAndTaggedPacketsPartV §3.6(a)(vii), proved in 1.1(d)(v)).
- (c) Take some v, the home station of z at (2, v) and a decoder 𝔇 on its radio (Localized). Continued along Carries(y, id; z, id), it is a station of y whose symbol map is the identity; the last clause of the step makes the identity frozen for hue(𝔇), so Quiet(id) (1.4(d)), and the quiet law of Probing (PressureLawsAndTaggedPackets §2.2) gives e_z = 0.
- (d) The route of PressureLawsAndTaggedPacketsPartV §3.6(c), complete there given its claim (a)(vii), which 1.1(d)(v) proves: the first four clauses of a step are those of an upgrade; for the last, given Carries(y, id; z, f) and Vanish_z(prev ∘ f), the home station of z at each finite place v, whose world is z_v, continued along the carry is a station of y with symbol map f, and the criterion for the trivial hue, applied to prev ∘ f and then, after the frozen clause of the step, to f, gives the vanishing of f at v.
- (e) The barrier's vanishing on every horizontally bounded cell U of the frame F of the line apartment of l (PressureLawsAndTaggedPacketsPartV §3.7(a)) beyond the wall of tilt_l(t), carried to the station's world along its carry (PressureLawsAndTaggedPackets §1.5), gives proj_U(h ∘ f ∘ sym) = 0 there for every h : β → A_inf. As β is finite, g = Σ_b g(b)·δ_b with δ_b the indicator of b, so tune(g ∘ f ∘ sym) = Σ_b g(b)·hear(δ_b ∘ f ∘ sym). The projection e_(F,U) of each term is emb(rec_(F,U)(δ_b ∘ f ∘ sym)), and rec_(F,U)(δ_b ∘ f ∘ sym) = 0, its coordinates being integer multiples of the map δ_b ∘ f ∘ sym with values 0 and 1, whose projection to U is proj_U(h ∘ f ∘ sym) for h the indicator of b with values in A_inf. Hence the projections of the sum to these cells vanish, and so do those of its slices, slices commuting with the projections to cells (PressureLawsAndTaggedPacketsPartV §2.3(d)). A slice at rate r of tune(g ∘ f ∘ sym) is bounded horizontally, so this vanishing puts it under the ceiling (tilt_l(t), 0); the marker law (PressureLawsAndTaggedPacketsPartVI §1.3(e)) gives Mark(l, t·r). The slope is the definition (PressureLawsAndTaggedPacketsPartV §2.3(e)).
- (f) Split. Put δ = e^(−32g) and price(r) = log #Pad(r) = log(2⌊r⌋ + 1) for r ≥ 0. Grading (PressureLawsAndTaggedPackets §2.3) gives a desk on Pad(e^(8g)) with entropy price(e^(8g)) and height 0, and its merge clause merges it with x into a fresh desk on Pad(e^(8g)) × α that satisfies the first four clauses of Step(x, ·, pr₂, −price(e^(8g))): the cost is negative, the entropy growing by price(e^(8g)). Then two barriers are bought under Angular (PressureLawsAndTaggedPacketsPartV §3.7(a)): along l at t + δ on pr₁, at cost fee(t + δ)·price(e^(8g)), and along −l at −t + δ on the difference (u, a) ↦ f(a) − u, which takes values in Pad(e^g + e^(8g)), at cost fee(−t + δ)·price(e^g + e^(8g)); the first barrier passes to the last desk along the carry of the second purchase (PressureLawsAndTaggedPackets §1.5). The first four clauses of a step compose, the costs adding (Carries is transitive, PressureLawsAndTaggedPackets §1.5, and dominance composes by its definition, PressureLawsAndTaggedPackets §1.7), so the step costs at most e^(−g) by the *split bound*: for g ≥ 1 and every real t, `−price(e^(8g)) + fee(t + δ)·price(e^(8g)) + fee(−t + δ)·price(e^g + e^(8g)) ≤ e^(−g)`. Proof of the bound: fee(s) = (1 + s/√(s² + 1))/2 has 0 < fee < 1, fee(s) + fee(−s) = 1 and 0 < fee′(s) = (s² + 1)^(−3/2)/2 ≤ 1/2, so fee(t + δ) + fee(−t + δ) ≤ 1 + δ; for r, s ≥ 1, log y ≤ y − 1, ⌊r + s⌋ − ⌊s⌋ ≤ 2r and 2⌊s⌋ + 1 ≥ s give price(r + s) ≤ price(s) + 4r/s, so price(e^g + e^(8g)) ≤ price(e^(8g)) + 4e^(−7g); and 0 ≤ price(e^(8g)) ≤ 8g + 2, as 2⌊r⌋ + 1 ≤ 3r for r ≥ 1. Hence the left side is at most δ·price(e^(8g)) + 4e^(−7g) ≤ δ(8g + 2) + 4e^(−7g), and each of the two terms is at most e^(−g)/2, because e^(31g) ≥ 16g + 4 and e^(6g) ≥ 8 for g ≥ 1. The frozen clause: at a station, if pr₂ ∘ sym is frozen, the reads of pr₁ ∘ sym and of the difference have opposite slopes by (e) and sum to the read of f ∘ pr₂ ∘ sym, which is frozen; so the read of pr₁ ∘ sym is frozen (1.1(d)(iv)), pads read injectively into K, and sym is frozen. Ground: for the finitely many lines in turn, barriers bought at −T on the identity, at costs halving from c/2, with T so large that fee(−T)·log #α is below each cost; at every station, (e) at a slice at rate 0 gives Mark(l, 0) for every line, which is rootedness, so the station is safe along sym.
- (g) *Liveness.* Let g ≥ 1, l a line and χ an integer signal of size g on Ω (PressureLawsAndTaggedPacketsPartV §2.4(a)); then χ = read ∘ D for one map D : Ω → Pad(e^g), read being the map ℤ → K, injective as K has characteristic 0. A watch watch(s, h) seen by a state reads χ as tune(χ ∘ h), which (e) controls only when χ ∘ h is a function of sym; so the cabins are restricted first. *Restriction.* At a state (β, y, c), each room room(b) = seat({b} × ℕ) is infinite, seat being injective, and Pad(e^g) is finite, so some value f(b) of D is taken at the seats seat(b, k) for infinitely many k (Mathlib `Finite.exists_infinite_fiber`). The cabins c₁ with seat₁(b, n) = seat(b, k_b(n)), k_b(n) the n-th such k (Mathlib `Nat.nth`, injective on an infinite set), are injective and restrict c along the identity, so with Step(y, y, id, 0) the game steps from (β, y, c) to (β, y, c₁) at cost 0; and D equals f(b) on room₁(b), for a map f : β → Pad(e^g). *Compact clause.* The compact move (PressureLawsAndTaggedPacketsPartV §3.7(b)) on y with f gives y′ on β with Step(y, y′, id, e^(−g)) and Barrier(y′, l, −e^(32g), f), so (β, y′, c₁) is reached at cost e^(−g). A watch watch(s, h) it sees has h(a) ∈ room₁(sym(a)) for every a, so D ∘ h = f ∘ sym and tune(χ ∘ h) = tune(read ∘ f ∘ sym), which has Slope(l, −e^(32g)) by (e), with the finite set Pad(e^g) as the range of the barrier's map. *Split clause.* For t ∈ ℝ the split move of (f) on y with f and t gives y′ on Pad(e^(8g)) × β with Step(y, y′, pr₂, e^(−g)) and its two barriers. Divide each room₁(b) along pr₂: for an injection ν : Pad(e^(8g)) × ℕ → ℕ, the cabins c₂ with seat₂((j, b), n) = seat₁(b, ν(j, n)) are injective and restrict c₁ along pr₂, so (Pad(e^(8g)) × β, y′, c₂) is reached at cost e^(−g). Let u be the signal equal to read(j) on room₂(j, b) and to 0 off the rooms of c₂, and v = χ − u, the two signals of the split clause of PressureLawsAndTaggedPacketsPartV §2.4(b). The values of u are integers of absolute value at most e^(8g) ≤ e^(32g); on room₂(j, b) the signal v equals read(d(j, b)), where d(j, b) = f(b) − j is the difference of (f), of absolute value at most e^g + e^(8g) ≤ e^(32g), since log(e^g + e^(8g)) ≤ 8g + log 2 ≤ 32g; off those rooms v = χ, of size g. So u and v are integer of size 32g with u + v = χ, and at a watch watch(s, h) of the state reached, u ∘ h = read ∘ pr₁ ∘ sym and v ∘ h = read ∘ d ∘ sym, so (e) gives Slope(l, t + e^(−32g)) at u and Slope(−l, −t + e^(−32g)) at v. Both predicates hold for every scope inside the watches seen by the state reached, so the machine game is live. *Consoles.* A console of x is the machine game on α × ℕ with base the first projection and its right inverse a ↦ (a, 0). For a < b and a task won at cost a, play from the state (α, x, the identity seat) to a state (β, z, c) with Step(x, z, prev, a), c restricting the identity seat along prev, and the task holding on the scope U of the watches that state sees; the ground move of (f) gives Step(z, y, id, b − a) with every station of y safe along its own map sym. Put r(i) = seat_c(i, 0): it lies in room_c(i) ⊆ {prev(i)} × ℕ, so base ∘ r = prev, and Step(x, y, base ∘ r, b) by composition (PressureLawsAndTaggedPacketsPartV §3.6(c)). A station s of y, continued along the carry of the ground step, is a station of z with the same radio and the same map sym (PressureLawsAndTaggedPacketsPartV §3.6(b)), and r(sym(a)) lies in room_c(sym(a)); so s is safe along r ∘ sym, since tune(h ∘ r ∘ sym) = tune((h ∘ r) ∘ sym) is rooted for every h : α × ℕ → K, and watch(s, r ∘ sym) is a watch seen by (β, z, c), hence in U.

*Needs:* §§1.1 and 1.4; PressureLawsAndTaggedPackets §§1.5, 1.7, 1.9, 2.2, 2.3, 2.4 and 2.9; PressureLawsAndTaggedPacketsPartV §§2.3, 2.4, 3.6 and 3.7; PressureLawsAndTaggedPacketsPartVI §1.3; Mathlib `Finite.exists_infinite_fiber`, `Nat.nth`.

Locators: OAI26lib TS/Reports.lean (Station.vanish, vanish_of, Step.e_zero), TS/Station.lean (Step.upgrade), SH/Realize/Barrier.lean (wall_slice, Barrier.mark, Barrier.slope), SH/Realize/Moves.lean (Step.split, Step.ground), SH/Realize/Pad.lean (Pad, Pad.price, Pad.price_eq, Pad.upper, Pad.grow, Pad.split_cost), SH/Realize/Fee.lean (Barrier.fee, Barrier.lipschitz, Barrier.both, Barrier.buy), SH/Realize/Debit.lean (Debit, Debit.post, Debit.fresh), SH/Realize/Console.lean (runs, supply), TS/Transmission.lean (ConsoleSupply); proved in the collection's Lean development.

*Status:* T1.

**Checks.**

- *The trivial hue is the strictest.* For the trivial hue every still function x has tune(x) = 0 at every point, which lies on every hue; so its blind pairs contain those of every hue, and (a) for the trivial hue gives (a) for every hue.
- *The split bound at g = 1 and t = 0.* The numbers are those of the Check "The fresh desk pays for the split" of PressureLawsAndTaggedPacketsPartV §3.7: the split step costs ≈ 0.000503 (price(e^8) = log 5961 and price(e + e^8) = log 5967). What this section adds is the bound δ(8g + 2) + 4e^(−7g) ≈ 0.003648 proved in the route of (f), which lies between that cost and e^(−1) ≈ 0.367879.

### 2.8 The two gates on desks

Assume PrismAPI and Laws(P); let π ∈ O_K, Games(K, T, P) (PressureLawsAndTaggedPacketsPartV §3.7(d)), Localized(S, π), and f a prefix fuel at π (PressureLawsAndTaggedPacketsPartVII §4.11(b): a real C_f with Fuel(wide, C_f) (PressureLawsAndTaggedPacketsPartVI §3.12) and a real W ≥ 0 with |σπ| ≤ e^W for every σ ∈ Arch K), with its constant B_f = 1000(16C_f + W + 1) ≥ 1.

**Statement.**

(a) **Theorem (seed gate).** For every D ≥ B_f, SeedGate(P, κ, D) holds (PressureLawsAndTaggedPackets §2.9).

(b) **Theorem (perturbation gate).** Let Scale(m, L, a), 32 ≤ A ≤ g, R a response table with Vocabulary(A, m, L, addr, R(addr)) (PressureLawsAndTaggedPacketsPartIX §3.9(c)) for every address addr with precision at least A, Θ a design and l a layout of Θ with L lanes valid for (π, soft, m, a, b, g, A, B_f, C, R) (PressureLawsAndTaggedPacketsPartV §4.8(c)). Then Θ works for (P, κ, soft, m, L, a, b, g, C) (PressureLawsAndTaggedPackets §2.10).

Route (T1 given the cited statements).
- (a) Take the console of x and lift X, R along its base. For each lane n ∈ N the seed transaction of PressureLawsAndTaggedPacketsPartVII §4.12(b) (under Scale, 0 < ε ≤ 1, B_f ≤ D and inputs with Cube(w): a win at cost 0.9·Lε of a signal with Cube(Lw + L·D·log(2L/ε)) in the prefix relation of 1.5(e) at every watch of the scope) is a task; one play for all lanes (PressureLawsAndTaggedPacketsPartV §3.7(d)) gives y, r and Step(x, y, base ∘ r, #N·Lε), and Seeded at every station of y, with prev = base ∘ r and Y read along r. The step is an upgrade (PressureLawsAndTaggedPacketsPartV §3.6(c), proved in 2.7(d)). Tags: at home stations 1.2(c) brings the order-one tags of X, 1.5(e) and 1.5(b) give Tagged(L·b, m), and 1.2(c) gives PowerTag. The free read: 1.6(d) with 1.5(c) at D = 10, the R as messages and the X as inputs on the band c. Entropy: for z with Carries(y, id; z, id), Vanish_z((X − R) ∘ prev) and Vanish_z(Y), 2.7(c) applies: 2.7(a) freezes the differences and Y at every station, the collapse of 1.5(e) freezes X and R lane by lane, and injectivity of s ↦ (X s, R s) freezes prev.
- (b) The same moves with the lane transaction of PressureLawsAndTaggedPacketsPartIX §4.11(d) (a win at cost 0.9·n_K·L·e^(−g) of outputs z_false, z_true valued in O_K, every value of z_false with Cube(targetWidth(false)) and every value of z_true with Cube(targetWidth(true)), where targetWidth(special) = v_Θ + L·C·g if soft and not special and v_Θ + L·e^(−g) otherwise (PressureLawsAndTaggedPacketsPartIX §4.10(e)), with the upshot at every watch). This gives Chord at every station and, read along r, the cubes that Works asks of Y (from z_false) and of Z (from z_true). Tags and the free read by 1.5(f), 1.5(b) and 1.5(c) at D = C + 10; Y − Z vanishes by 2.7(b) and the tie of 1.5(f) at the trivial hue; Vanish_z(Z) gives e_z = 0 by 2.7(c), 1.5(h) (the pad tags pass to stations by 1.2(c)) and injectivity of s ↦ (msg s, (X_i s)_i).

*Needs:* §§1.2, 1.4, 1.5, 1.6 and 2.7; PressureLawsAndTaggedPackets §§2.2, 2.3, 2.4, 2.5, 2.9 and 2.10; PressureLawsAndTaggedPacketsPartIII §3.7; PressureLawsAndTaggedPacketsPartV §§2.4, 3.6, 3.7 and 4.8; PressureLawsAndTaggedPacketsPartVI §3.12; PressureLawsAndTaggedPacketsPartVII §§4.11 and 4.12; PressureLawsAndTaggedPacketsPartIX §§3.9, 4.10 and 4.11.

Locators: OAI26lib TS/SeedGate.lean (Games.seed), TS/Perturbation.lean (Games.works); GT/Lane.lean, GT/Selector.lean, GT/Vocabulary.lean and GT/Perturb.lean located; proved in the collection's Lean development. OAI26RHE 3.6.8, the paragraph "Encoding the initial digits" (pp. 259–260), exhausts the entropy by revealing the output; here SeedGate asks that X − R and Y vanish.

*Status:* T1 given the cited statements.

### Examples

The trivial hue and the home station, and the split bound at g = 1 (2.7); the seed gate at D = B_f (2.8).

### Dependencies

2.7 needs 1.1, 1.4, PressureLawsAndTaggedPackets §§1.5, 1.7, 1.9, 2.2, 2.3, 2.4 and 2.9, PressureLawsAndTaggedPacketsPartV §§2.3, 2.4, 3.6 and 3.7 and PressureLawsAndTaggedPacketsPartVI §1.3; its clauses (e)–(g) are the ones that need PressureLawsAndTaggedPacketsPartV §§2.4 and 3.7 and PressureLawsAndTaggedPacketsPartVI §1.3. 2.8 needs 1.2, 1.4, 1.5, 1.6, 2.7, PressureLawsAndTaggedPackets §§2.2, 2.3, 2.4, 2.5, 2.9 and 2.10, PressureLawsAndTaggedPacketsPartIII §3.7, PressureLawsAndTaggedPacketsPartV §§2.4, 3.6, 3.7 and 4.8, PressureLawsAndTaggedPacketsPartVI §3.12, PressureLawsAndTaggedPacketsPartVII §§4.11 and 4.12, and PressureLawsAndTaggedPacketsPartIX §§3.9, 4.10 and 4.11.

## Layer 3: the digit supply and the layout supply

The two arithmetic premises of the gate step, DigitSupply and Layouts of PressureLawsAndTaggedPacketsPartV §4.8, DigitSupply proved for every number field and Layouts for every totally complex number field: digits by successive approximation through a finite net of chips, layouts from units, dyadic mixing weights, signed binary cells, residues modulo powers of 2 and approximation in Hartley coordinates. This layer uses no radio.

### 3.9 The digit supply

Let K be a number field. Modes (wide and focus(σ)), admissible elements and active embeddings are those of PressureLawsAndTaggedPacketsPartV §4.8(b). In a mode z, *Bound_w(x)* means that x is admissible in z and |σ′x| ≤ e^w at every active σ′ (elsewhere in the family written Bound(z, w, x)).

**Definitions and statement.**

(a) A *chip system* is a finite set 𝒞 with a map bucket : ℝ × ℂ → 𝒞 such that |x|, |y| ≤ e^w and bucket(w, x) = bucket(w, y) give |x − y| ≤ e^(w−1). One exists: finitely many open discs of radius e^(−1)/2 with centres in a finite set 𝒞 cover the closed unit disc (Mathlib `IsCompact.finite_cover_balls`), and bucket(w, x) is a centre within e^(−1)/2 of e^(−w)x when |x| ≤ e^w, and a fixed centre otherwise.

(a′) *The grid.* 𝒞 = {−4, …, 4}² with bucket(w, x) the pair of nearest integers (ties rounded down) to 4·Re(e^(−w)x) and 4·Im(e^(−w)x) when |x| ≤ e^w, and (0, 0) otherwise, is a chip system with 81 buckets.

(a″) *Size.* Every chip system has at least 30 buckets.

(b) For a chip system 𝒞 (any one, the same throughout (b)–(e)), Chip(z) = {0, 1} × {0, 1} × (active embeddings of z → 𝒞); #Chip(focus σ) = 4·#𝒞 and #Chip(wide) = 4·(#𝒞)^(n_K) (Mathlib `NumberField.Embeddings.card`). For a mode z, w ∈ ℝ and q ∈ K there are tag : K → Chip(z) and coef : Chip(z) → K with Bound_w(coef(j)) for every j, such that every x with Bound_w(x) has Bound_(w−1)(x − coef(tag x)), and x − coef(tag x) = 0 if moreover x = 0 or x = q.

(c) For q_1, …, q_n ∈ K there are layers (tag_i, coef_i), i < n, with Bound_(w−i)(coef_i(j)), such that error(x) = x − Σ_i coef_i(tag_i x) has Bound_(w−n) whenever Bound_w(x), and error(q_i) = 0 for every i with Bound_w(q_i). With the bits b_(i,j)(x) equal to 1 if j = tag_i(x) and 0 otherwise, Σ_(i,j) coef_i(j)·b_(i,j)(x) = x whenever error(x) = 0.

(d) For h > 0, real b and n ∈ ℕ, Σ_(i<n) e^(b − i/h) ≤ (1 + h)e^b.

(e) For H > 0 every mode z digitizes at (H, charge(H, #Chip(z))), where charge(H, N) = 1 + (H + 1)N(H + 2).

(f) **Theorem.** DigitSupply holds: for H ≥ 1 and a chip system 𝒞, put D = charge(H, 4#𝒞); every number field K digitizes at (H, D) in every focus mode, and at (H, D′_K) with D′_K = charge(H, #Chip(wide)) ≥ 1 in the wide mode. The Galois and totally complex hypotheses of DigitSupply are not used.

(f′) For every chip system 𝒞, every number field K and every H > 0, every focus mode digitizes at (H, charge(H, 4#𝒞)) and the wide mode at (H, charge(H, 4·(#𝒞)^(n_K))). With the grid of (a′): (H, 1 + 324(H + 1)(H + 2)) and (H, 1 + 4·81^(n_K)(H + 1)(H + 2)).

*In `Suggested.lean`.* The chip condition of (a) is `IsChipSystem`, on a map bucket from ℝ × ℂ (curried) to a finite set; the cost of digits is `charge`; and the modes, admissible elements, active embeddings and digit expansions of PressureLawsAndTaggedPacketsPartV §4.8(b) are transcribed clause by clause as `Mode`, `Mode.Admissible`, `Mode.active` and `Digitizes`, the focus mode taking σ ∈ Arch K, a ring map K → ℂ (Conventions). (e) and (f′) are stated for every chip system and every number field as `digitizes_focus` (every focus mode, at (H, charge(H, 4#𝒞))) and `digitizes_wide` (the wide mode, at (H, charge(H, 4·(#𝒞)^(n_K)))), with H > 0; (f) is stated as `digitSupply`: for every H ≥ 1 some D ≥ 1 serves every focus mode of every number field, and the wide mode of each number field digitizes at some D′ ≥ 1, which is DigitSupply without its Galois and totally complex hypotheses.

Route (T1).
- (a) Two points with one bucket have rescalings within e^(−1)/2 of one centre.
- (a′) For |z| ≤ 1 the reals 4·Re z and 4·Im z lie in [−4, 4], so their nearest integers lie in {−4, …, 4}. Two points of one bucket have real parts, and imaginary parts, within 1/4 of each other, so they are within √2/4 ≈ 0.353553 < e^(−1) ≈ 0.367879 (as e < 2√2); scaling by e^w gives |x − y| ≤ e^(w−1).
- (a″) At w = 0 the sets {x : |x| ≤ 1, bucket(0, x) = c}, c ∈ 𝒞, cover the closed unit disc and have diameter at most e^(−1). By the isodiametric inequality (Isoperimetry Layer 2; Tau Ceti `MeasureTheory.Measure.addHaar_le_addHaar_closedBall_diam_div_two`, which bounds the outer measure of any bounded set) each has outer area at most that of a disc of radius e^(−1)/2, which is e^(−2)/4 times the area of the closed unit disc. Comparing areas, #𝒞·e^(−2)/4 ≥ 1, #𝒞 ≥ 4e² ≈ 29.556, and #𝒞 ≥ 30.
- (b) tag(x) records whether x = 0, whether x = q, and the buckets of σ′(x) at the active σ′. coef(j) is an element with Bound_w and tag j if one exists, and 0 otherwise. Equal tags and (a) give the bound, the difference of admissible elements being admissible; the two flags force coef(tag 0) = 0 and, when Bound_w(q), coef(tag q) = q.
- (c) Induction on n: given the layers for q_1, …, q_n, with error e, add the layer of (b) at width w − n with q = e(q_(n+1)), applied to e(x), which has Bound_(w−n); the zero flag keeps the earlier errors 0.
- (d) Induction on n, with 1 + 1/h ≤ e^(1/h) (Mathlib `Real.add_one_le_exp`).
- (e) Given w and a finite S = {q_1, …, q_n}: the index set {0, …, n − 1} × Chip(z), with the bits and coefficients of (c); for x ∈ S with Bound_w(x) the error is 0, so the bits represent x. Costs κ(i, j) = N(H + 2) + i/(H + 1) with N = #Chip(z); by (d), Σ e^(−κ) ≤ N(H + 2)e^(−N(H+2)) ≤ 1. Since (H + 1)κ(i, j) − i = D − 1 with D = charge(H, N), each term satisfies |σ′coef_i(j)|·e^(Hκ(i,j)) ≤ e^(w − i + Hκ(i,j)) ≤ e^(D + w)e^(−κ(i,j)), and the weighted sum is at most e^(D+w).
- (f), (f′) (e) at each mode, with (b) for the number of chips and (a′) for the grid.

*Needs:* PressureLawsAndTaggedPacketsPartV §4.8; Isoperimetry Layer 2; Mathlib `IsCompact.finite_cover_balls`, `NumberField.Embeddings.card`, `Real.add_one_le_exp`; Tau Ceti `MeasureTheory.Measure.addHaar_le_addHaar_closedBall_diam_div_two`.

Locators: OAI26lib PL/Peel.lean (Chips, has_chips, chips, Chip, focus_count, peel_one, Strip, Strip.error, Strip.peel, Strip.bit, Strip.repr), PL/Supply.lean (geometric, charge, charged, supply, digitSupply); SH/Zoom.lean (Zoom, Zoom.Bound, Digits, Digitizes, DigitSupply) located; proved in the collection's Lean development (digitSupply). The library fixes its chip system by choice from the existence statement of (a). The supply is the collection's own construction, a successive approximation by a finite net made exact on the finite set S by the two flags; its known inputs are the finite cover of a compact set and the geometric sum. OAI26RHE, in the proof of Lemma 3.122, the paragraph "Reduction to bits" (p. 251), expands basis coordinates in base p in its global case and uses binary expansions with a scalar near i in its single case; the library has neither.

*Status:* definitions; T1, (a′), (a″) and (f′) included.

**Checks.**

- *The grid and a coarser grid.* The grid of (a′) has 81 buckets and its pieces have diameter at most √2/4 ≈ 0.353553 < e^(−1). The coarser grid with the nearest integers to 2·Re and 2·Im ({−2, …, 2}², 25 buckets) is not a chip system: 0.24 + 0.24i and −0.24 − 0.24i share the bucket (0, 0) at w = 0 and are ≈ 0.678823 > e^(−1) apart; it also has fewer than the 30 buckets of (a″).
- *The geometric bound.* At n = 1 it reads e^b ≤ (1 + h)e^b; the variant with h·e^b on the right fails there at h = 1/2.
- *Constants of the grid.* #Chip(focus σ) = 4·81 = 324 and charge(1, 324) = 1 + 2·324·3 = 1945. For ℚ(i), n_K = 2, #Chip(wide) = 4·81² = 26244 and charge(1, 26244) = 157465. At H = 1 and N = 324, N(H + 2) = 972 and Σ e^(−κ) ≤ 972·e^(−972) ≤ 1.

### 3.10 The layout supply

Let K be a number field; for an embedding σ, v_σ is the infinite place below σ, and |·|_v is the absolute value at an infinite place v (Mathlib `NumberField.InfinitePlace`).

**Statement.**

(a) *Units.* For an infinite place v of K and h, W, q ∈ ℝ there are w ≥ W, u ∈ O_K and c ∈ O_K[1/2] with |u|_v = e^(w+h), c·u = 1, 2 | u, and |σu| ≤ e^(w−q) for every embedding σ not above v.

(a′) The same holds for every integer N ≥ 2 in place of 2: N | u and c ∈ O_K[1/N].

(b) *Mixing.* For a finite set I, x : I × (infinite places of K) → O_K[1/2] and ε > 0 there are h_v ∈ K with Σ_v h_v = 1, with |σ(Σ_v h_v·x(i, v))| ≤ |σ(x(i, v_σ))| + ε for all i and σ, and with 2^k·Σ_v h_v·x(i, v) ∈ O_K for every i and all large k.

(b′) The same holds for every integer N ≥ 2: for x valued in O_K[1/N], with N^k in place of 2^k.

(c) *Signed binary cells.* Put step(W, j, ±) = ±e^(W − j·log 2)/4; for signs a_0, …, a_(n−1), axis(W, a) = Σ_j step(W, j, a_j), and a real x is *inside* (W, a) if |x − axis(W, a)| < e^(W − n·log 2)/2. Then |x| < e^W/2, the first sign is that of x, and x inside (W, a) and (W, a′) gives a = a′.

(d) *Parcels.* O_K/2^k·O_K has 2^(k·n_K) classes (Mathlib `Ideal.absNorm_span_natCast`); each class has a representative with |σ(·)| ≤ 2^k·r_K for every σ; and two chosen representatives congruent modulo 2^k are equal.

(d′) For every integer N ≥ 2 and every tiling as in (e′) of radius r: O_K/N^k·O_K has N^(k·n_K) classes, each with a representative bounded by N^k·r at every σ.

(e) Every c ∈ ℝ^(Arch K) has some x ∈ O_K with |har_σ(x) − c_σ| ≤ r_K for every σ, r_K being the radius of PressureLawsAndTaggedPackets §2.12.

(e′) For every tiling of x ↦ (har_σ(x))_σ on O_K in ℝ^(Arch K) with the sup norm (PressureLawsAndTaggedPacketsPartIV §4.8) lying in the sup-ball of radius r, every c has some x ∈ O_K with |har_σ(x) − c_σ| ≤ r for every σ; (e) is the case of the tiling of radius r_K.

(f) **Theorem.** Layouts holds (PressureLawsAndTaggedPacketsPartV §4.8(c)): for each A ≥ 1 with C = 10⁶A², and, for (K, π, B) with K totally complex, with D = 1 + 3·10⁶A²H³ + H for every real H with H ≥ max(1000, A, B, n_K, r_K, #Chip(wide)) and H ≥ |σπ| for every σ, for a chip system 𝒞 (3.9(a)), with Chip(wide) formed from 𝒞 (3.9(b)).

Route.
- (e), (e′) (T1) The tiling puts c − har(x) in its tile for one x, inside the sup-ball of radius r. Also |σz| ≤ max(|har_σ z|, |har_σ̄ z|) for z ∈ K, since max(|Re + Im|, |Re − Im|) = |Re| + |Im|; this is used in (b) and (d).
- (a), (a′) (T1) A unit e with |e|_v′ < 1 at every infinite place v′ ≠ v, a consequence of Dirichlet's unit theorem, by which the logarithms of the units form a full lattice in the hyperplane Σ y = 0 of ℝ^(infinite places) (Neukirch99 Chapter I, (7.3); Mathlib `NumberField.Units.dirichletUnitTheorem.exists_unit`); |e|_v ≥ 1, a nonzero algebraic integer all of whose conjugates have absolute value at most 1 being a root of unity (Mathlib `NumberField.Embeddings.pow_eq_one_of_norm_le_one`), or, alternatively, by the norm, |N_(K/ℚ)(e)| = 1 with every other factor < 1. Then u = N^(j+1)·e^n with N^j > e^(W+h) and n large, w = log|u|_v − h and c = N^(−j−1)·e^(−n): w ≥ j·log N − h > W, and |σu|/e^(w−q) = (|σe|/|e|_v)^n·e^(h+q) ≤ 1 for n large.
- (b), (b′) (T1) For each v, g_n = x_n/N^n with x_n given by (e) at the vector with entries N^n at the embeddings above v and 0 elsewhere (har_σ(1) = 1), so that σ(g_n) tends to 1 or 0 as σ lies above v or not; h_v = g_n at v, plus 1 − Σ_v g_n at one fixed place; these lie in O_K[1/N] and sum to 1; take n large, then k large to clear the finitely many powers of N.
- (c) (T1) x − step(W, 0, a_0) is inside (W − log 2, (a_1, …)), so its absolute value is < e^(W − log 2)/2 = |step(W, 0, a_0)|: the first sign is that of x, |x| < e^W/2, and induction on n gives uniqueness.
- (d), (d′) (T1) The number of classes is the absolute norm of N^k·O_K. A representative of the class of x is x − N^k·y with y from (e′) at c = har(x)/N^k; it is bounded by N^k·r at every σ by the inequality in (e). Two chosen representatives congruent modulo N^k are equal, being the representatives of one class.
- (f) (T2) The library's steps in order.
  1. *Parameters.* With M = A·L, P = H(g + log L), Rr = M·P and W_0 = 100·A·L·H(g + log L), for each lane i < L a parameter stack at W_i = W_0 + i·log 2 ∈ [W_0, 2W_0] gives, for each k, a design and a layout.
  2. *Tiles* (of the layout). J₀ = ⌈20·Rr⌉ signed positions per embedding; fine = W_i − J₀·log 2; the alphabet of the y ∈ O_K with |har_σ y| ≤ side/2, side = e^(fine − e^(−3g)) + 2r_K, of log-size at least n_K(fine − e^(−3g)) − n_K·R_K/2 (PressureLawsAndTaggedPacketsPartIV §4.8(c)); boost(a, y) = Σ_(τ,j) stone(τ, j, a_τ(j)) + y, with stone(τ, j, ±) within r_K of the Hartley vector having step(W_i, j, ±) at τ (by (e)), so that har_σ(boost) is inside (W_i, a_σ), boost is injective by (c) and has Cube(W_i).
  3. *Messages.* Signs × alphabet × (lanes → O_K/2^k) × (pad → {0, 1}), posted per infinite place (the signs of its two embeddings; the rest at one fixed place), with log #M = n_K·J₀·log 2 + log #alphabet + L·n_K·k·log 2 + #pad·log 2, which gives the entropy clause of Good.
  4. *Keys.* The tile keys (coefficient a stone, bit "the sign is a_τ(j)") and the (layer, chip) keys of a wide peel (3.9(c)), for the chip system 𝒞 of the statement, of ⌈200·Rr⌉ layers at width fine at the point 0, exact on the alphabet because its error is an integer of K all of whose conjugates are < 1 in absolute value, hence 0; so Σ coefficient·bit = boost.
  5. *Calls.* fare_v(tile key above v at position j) = j/(32M), and P for the other keys; the calls are pairs (infinite place v, key), focused at an embedding above v, with t = 20g + fare_v, thin exactly when hard and fare ≤ 100g; Σ_calls e^(−t) ≤ n_K·L·e^(−g)/2.
  6. *Sensors.* The L prefix lanes and the pairs (call, sample); spots (x, r) with |x| ≤ log A and e^(−2g) ≤ r ≤ mesh (mesh = e^(−2g) soft, 1/1000 hard); band (e^(x−2r)a_b, e^(x+2r)b_b); the samples cover [1/A, A] with Supplies; the pad is every sensor but the first m prefix lanes; precision 2g at the prefix lanes and, for a call at v, 2t above v and 2t + n_K elsewhere; fee e^(−g) soft, C·g² hard.
  7. *The radio of a call.* (a) at v with h = A·t² + 2t if thin, −2t if not, q = 2t + n_K and W = max(w₀, 0, A·t² − h), so that w ≥ w₀, w ≥ 0 and A·t² ≤ w + h; centre u·bit, noise width w, pool c times a box of integers. The forecast is 0 except at a thin call at its own place, where the centre is a function of that place's message and h + 6t ≤ (fee/a)·a_band: a thin call is hard with t ≤ 120g, so h + 6t = A·t² + 8t ≤ 14400·A·g² + 960g ≤ 250000·A·g² = (C·g²/a)·a/(4A) at C = 10⁶A², and a_band ≥ a/(4A).
  8. *Prefix lanes.* Lane j has centre tint(π, m, j) times the chosen representative of parcel j ((d)), noise width k·log 2 + 10P, z = k·log 2 + 20P and v_Θ = L·k·log 2 + W_i; goal = centre + pad bit.
  9. *Mixer.* (b) over the finitely many families (e_j)_j with e_j ∈ R(address_j) ∩ O_K[1/2], at ε = e^(W_i − 9g), with coefficient h_v·coefficient(key) at the call (v, key); the output clause holds for all large k.
  10. *Assembly.* Some U ≥ 1 bounds the number of sensors, the precisions and 1/(e^(−2g)·a/(4A)); for all large k each band b with Fit(a, b) gives Good(soft, m, L, a, b, g, C, D, U), v_Θ = L·k·log 2 + W_i, widths ≥ w₀ and the thirteen clauses of Valid; every large v has v ≤ L·k·log 2 + W_i ≤ v + 1 for some i < L and arbitrarily large k, which gives the clause eventual in v.

Comparison. By (e), r_K bounds the covering radius μ_H of har(O_K) in ℝ^(Arch K) for the sup norm. The Hartley map is the Minkowski embedding into Π_(w|∞) K_w followed by the identity at real places and z ↦ (Re z + Im z, Re z − Im z) at complex ones (PressureLawsAndTaggedPacketsPartIV §4.8), and max(|Re z + Im z|, |Re z − Im z|) = |Re z| + |Im z| lies in [|z|, √2·|z|]; a covering radius grows with the norm, so μ_M ≤ μ_H ≤ min(r_K, √2·μ_M), μ_M being the covering radius of the Minkowski lattice for max_w |y_w|; for the Euclidean norm over the r₁ + r₂ infinite places, μ_M ≤ μ_E ≤ √(r₁ + r₂)·μ_M, μ_E the covering radius of GeometryOfNumbersAndQuadraticArithmetic §4.4. The general statements behind (a) and (b) are the S-unit theorem and strong approximation of GlobalFields §§3.5 and 3.3 (the logarithms of the units form a full lattice in the hyperplane Σ y = 0, and the explicit strong approximation with v₀ above 2 and S the infinite places gives the density of O_K[1/2] in K ⊗ ℝ); Kronecker's theorem is used in the same form in IrreducibilityCriteriaAndPrimeDivisors §2.1. The routes above use Mathlib's statements.

*Needs:* §3.9; PressureLawsAndTaggedPackets §§1.10, 2.8, 2.9, 2.10 and 2.12; PressureLawsAndTaggedPacketsPartIV §4.8; PressureLawsAndTaggedPacketsPartV §4.8; Mathlib `NumberField.Units.dirichletUnitTheorem.exists_unit`, `NumberField.Embeddings.pow_eq_one_of_norm_le_one`, `Ideal.absNorm_span_natCast`, `NumberField.InfinitePlace`, `NumberField.IsTotallyComplex`.

Locators: OAI26lib PL/Places.lean (row, dim, tiny_zero), PL/Beacon.lean (beacon), PL/Mix.lean (pulse, partition, mix), PL/Intervals.lean (jump, step, axis, Inside, Inside.small, Inside.sign, Inside.unique), PL/Residue.lean (Parcel, count, small, recover), PL/Parameters.lean (deep, span, Stage), PL/Tiles.lean, PL/Messages.lean, PL/Tokens.lean, PL/Errors.lean, PL/Grid.lean (dust, mesh, Spot), PL/Roster.lean (overhead), PL/Widths.lean (wpre, z, v), PL/Radio.lean, PL/Mixer.lean, PL/Trial.lean (Enough, Trial, design, layout, good, valid, deliver), PL/Complete.lean (boostWidth, cofinal, high_exists, layouts); RC/Analytic/Box.lean (rad, exists_har_close, approx_close) located; proved in the collection's Lean development (layouts). Against OAI26RHE 3.6.14 with Definition 3.139 (p. 278), Definition 3.140 and the paragraph "Encoding the archimedean coordinates" (p. 279): the manuscript rounds B·bit in the lattice PO with B a power of 2 and inserts a bridge datum; the library's centres are u·bit with u a unit times a power of 2 large at one place, its thin calls against the other places stand for the manuscript's Top and Far, a fine alphabet with an exact peel and tile signs replace the bridge datum, and its prefix inputs are order-one sensor readings with centres tint·parcel where the manuscript takes L packets of order q.

*Status:* (a)–(e), (a′), (b′), (d′) and (e′) T1; (f) T2.

**Checks.**

- *Units of ℚ.* K = ℚ has one infinite place and no embedding off it; u = 2^(j+1), c = 2^(−j−1) and w = (j + 1)·log 2 − h ≥ W once 2^j > e^(W+h).
- *One signed step.* For n = 1 and W = 0, x is inside (0, (+)) exactly when |x − 1/4| < 1/4, that is 0 < x < 1/2: then |x| < 1/2 and the sign is +, as (c) says.
- *Parcels of ℚ.* For K = ℚ and k = 1 there are 2 = 2^(1·1) classes, with representatives 0 and ±1, bounded by 2·r_ℚ since r_ℚ ≥ 1; for k = 0 there is one class, as 2^0 = 1.
- *A thin call.* At A = 1 and g = 1: 14400 + 960 = 15360 ≤ 250000, and (C·g²/a)·a/(4A) = 10⁶/4 = 250000 at C = 10⁶.
- *The restriction of (f) to totally complex K cannot be dropped.* A design has an owner map Arch K → J whose fibres have two elements (PressureLawsAndTaggedPackets §2.10), so n_K = 2·#J is even, and ℚ, with one embedding, has no design. Scale(1, 2, 1) holds and the band b = (1, 1.5) has Fit(1, b) (1/2 ≤ 1, 1.5 ≤ 2 and 1.5 ≤ 1.7), so what (f) gives for (K, π, B), a design for every such band at all large v, fails at K = ℚ, as at every number field of odd degree.

### Examples

The grid chip system with 81 buckets (3.9(a′)); the units and parcels of ℚ (3.10(a), (d)); one signed binary step (3.10(c)).

### Dependencies

3.9 needs PressureLawsAndTaggedPacketsPartV §4.8 and Isoperimetry Layer 2; its clause (a″) is the one that needs Isoperimetry Layer 2. 3.10 needs 3.9, PressureLawsAndTaggedPackets §§1.10, 2.8, 2.9, 2.10 and 2.12, PressureLawsAndTaggedPacketsPartIV §4.8 and PressureLawsAndTaggedPacketsPartV §4.8; its clauses (a)–(e) need only PressureLawsAndTaggedPackets §2.12, PressureLawsAndTaggedPacketsPartIV §4.8 and Mathlib.

## Layer 4: the gate step

The gate step from its four premises, and the gate step itself with its constant.

### 4.11 The gate step

GateStep and GateStepAll are those of PressureLawsAndTaggedPacketsPartV §4.9(a): there is C ≥ 1 with Engines(P, C) (PressureLawsAndTaggedPackets §2.10) for every number field F Galois over ℚ (GateStep), respectively every number field F (GateStepAll), every scene S with tripods T and every setup P over (F, S) with Laws (PressureLawsAndTaggedPackets §2.5).

**Statement.**

(a) **Theorem (Transmission, the named statement of PressureLawsAndTaggedPacketsPartV §4.9(b)).** Assume PrismAPI, Local, DigitSupply and Layouts, and Games(K, T, P) for every number field F, scene S, tripods T, setup P over (F, S) with Laws and number field K Galois over ℚ. Then some C ≥ 1 has Engines(P, C) for every number field F, Galois or not, every scene S with tripods and every setup P over (F, S) with Laws.

(b) **Theorem (PressureLawsAndTaggedPacketsPartV §4.9(b) and (c)).** PrismAPI, Local, DigitSupply and Layouts give GateStepAll, and hence GateStep. The conclusion GateStep is the named statement of PressureLawsAndTaggedPacketsPartV §4.9(b); the conclusion GateStepAll is the composition of PressureLawsAndTaggedPacketsPartV §4.9(c).

(c) **Theorem.** GateStep holds, with the constant C = 10⁶A², where A = max(e^(10⁶), 10⁴⁰C₀) and C₀ = 10⁶ + charge(10⁶, 4#𝒞) = 10⁶ + 1 + 4(10⁶ + 1)(10⁶ + 2)·#𝒞 for a chip system 𝒞 (3.9(a)); the library's form takes the chip system it fixes.

(c′) GateStepAll holds with the same constant, for every chip system 𝒞. With the grid of 3.9(a′), C₀ = 10⁶ + charge(10⁶, 324) = 324000973000649 < 10^15, so 10⁴⁰C₀ < 10^55 < e^(10⁶), A = e^(10⁶), and GateStepAll and GateStep hold with C = 10⁶·e^(2·10⁶). For every chip system with at most e^(10⁶)/10^53 buckets, A = e^(10⁶) as well.

Route.
- (a) (T1 given the cited statements) The library's steps in order.
  1. DigitSupply at H = 10⁶ gives D₀ ≥ 1 and, with C₀ = 10⁶ + D₀, Fuel(focus σ, C₀) for every σ and Fuel(wide, 10⁶ + D′_K) for each Galois totally complex K (the fuel supply, PressureLawsAndTaggedPacketsPartVI §3.12(a); Fuel(z, C) means C ≥ 1 and some D ≥ 1 with 10⁶ + D ≤ C at which z digitizes with H = 10⁶).
  2. A = max(e^(10⁶), 10⁴⁰C₀) ≥ 32 (the reserve, PressureLawsAndTaggedPacketsPartIX §2.6(a) and (c)); Layouts at A gives C ≥ A, the constant.
  3. For F, S, T, P with Laws, K Galois and totally complex and κ : K → F: Local gives π and r > 0 with layer structures at every forward world at 2, so Localized(S, π), the world of a radio being forward; the hypothesis gives Games(K, T, P); a prefix fuel f at π exists (PressureLawsAndTaggedPacketsPartVII §4.11(b)); Layouts at (K, π, B_f) gives D ≥ B_f ≥ 1.
  4. 2.8(a): SeedGate(P, κ, D).
  5. For each mode, every Scale(m, L, a) and every g ≥ C: a response table R with vocabularies at every address of precision at least A (PressureLawsAndTaggedPacketsPartIX §3.9(e), from the focus fuel, max(e^(10⁶), 10⁴⁰C₀) ≤ A and m ≤ L ≤ 2m); the U of Layouts; and, for all large v and every fitting band b, a design with Good, the ranges of v_Θ and of the widths, and a valid layout. 2.8(b), with 32 ≤ A ≤ C ≤ g, gives Works. So Gates(κ, C, D) and Engines(P, C).
- (b) (T1) Laws contains Angular and Grading (PressureLawsAndTaggedPackets §2.5), so the console supply (2.7(g)) gives the Games hypothesis of (a), which then gives GateStepAll; restriction to Galois F gives GateStep. This is the composition of PressureLawsAndTaggedPacketsPartV §4.9(c), applied with (a) and 2.7(g).
- (c), (c′) (T1 given the cited sections) The four premises have closed terms: PrismAPI (PressureLawsAndTaggedPacketsPartIII §3.8), Local (PressureLawsAndTaggedPacketsPartIII §4.10(a)), DigitSupply (3.9(f)) and Layouts (3.10(f)); then (b). Following steps 1–2 of (a) with these terms gives D₀ = charge(10⁶, 4#𝒞) (3.9(f)) and C = 10⁶A² (3.10(f)). The grid has #𝒞 = 81, so charge(10⁶, 324) = 1 + 324(10⁶ + 1)(10⁶ + 2) = 324000972000649; and 4(10⁶ + 1)(10⁶ + 2) < 4.00002·10^12 gives 10⁴⁰C₀ < 10^47 + 0.41·e^(10⁶) < e^(10⁶) whenever #𝒞 ≤ e^(10⁶)/10^53.

The library composes the four terms only inside proofs: (b) is applied to the last three in ER/Ambient/Fees.lean (fees) and in lean/OAI/NumberTheory/BSD/RADCOM/C02/Market/Sources.lean, in both under the prism statement as an instance hypothesis of the enclosing theorem, which ER/Production.lean (production) supplies from RC/Spindle/Prism.lean (prismAPI) for the first; no declaration of the library states GateStep alone. Tripods and Laws are hypotheses of GateStep, not premises of (b): in ER/Ambient/Fees.lean they are those of the hosts, Laws being assembled from an estate's four classes, whose instance for the setup of a kit is PressureLawsAndTaggedPacketsPartIV §§2.2–2.3. The library's chip system is chosen from the existence statement of 3.9(a), and the library gives no bound for its size: any chip system may be the chosen one. By 3.9(a″) every chip system has #𝒞 ≥ 30, so C₀ > 10^14 always; which of e^(10⁶) and 10⁴⁰C₀ is the larger depends on #𝒞, and for the grid and every chip system of at most e^(10⁶)/10^53 buckets it is e^(10⁶).

*Needs:* §§1.4, 2.7, 2.8, 3.9 and 3.10; PressureLawsAndTaggedPackets §§2.5 and 2.10; PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8 and 4.10; PressureLawsAndTaggedPacketsPartV §§3.7, 4.8 and 4.9; PressureLawsAndTaggedPacketsPartVI §3.12; PressureLawsAndTaggedPacketsPartVII §4.11; PressureLawsAndTaggedPacketsPartIX §§2.6 and 3.9.

Locators: OAI26lib TS/Transmission.lean (ConsoleSupply, transmission), SH/Gates.lean (gates), SH/Flowering.lean (GateStep); ER/Ambient/Fees.lean, ER/Production.lean and lean/OAI/NumberTheory/BSD/RADCOM/C02/Market/Sources.lean located. (a) and (b) are proved in the collection's Lean development (transmission, gates). OAI26RHE 3.6.6 (p. 255) realises the identities on packets; the differences between the manuscript and the library's gate step are those PressureLawsAndTaggedPacketsPartV §4.9 records.

*Status:* (a), (b) T1 given the cited statements; (c) a composition, its parts T2 (PressureLawsAndTaggedPacketsPartIII §§3.8 and 4.10; 3.10(f)) and T1 (3.9); (c′) likewise.

**Checks.**

- *The constant of the grid.* (10⁶ + 1)(10⁶ + 2) = 1000003000002, times 324 is 324000972000648, so charge(10⁶, 324) = 324000972000649 and C₀ = 324000973000649 ≈ 3.24·10^14; 10⁴⁰C₀ ≈ 3.24·10^54, while e^(10⁶) ≈ 10^434294.
- *GateStep against GateStepAll.* GateStepAll speaks of every number field, such as ℚ(2^(1/3)), which is not Galois; GateStep only of Galois ones. The same C serves both, since GateStepAll restricts to GateStep.

### Examples

The constant 10⁶·e^(2·10⁶) of the grid (4.11(c′)).

### Dependencies

4.11 needs 1.4, 2.7, 2.8, 3.9, 3.10, PressureLawsAndTaggedPackets §§2.5 and 2.10, PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8 and 4.10, PressureLawsAndTaggedPacketsPartV §§3.7, 4.8 and 4.9, PressureLawsAndTaggedPacketsPartVI §3.12, PressureLawsAndTaggedPacketsPartVII §4.11 and PressureLawsAndTaggedPacketsPartIX §§2.6 and 3.9; its clauses (c) and (c′) are the ones that need PressureLawsAndTaggedPacketsPartIII §§3.8 and 4.10.

## Downstream consumers

- *PressureLawsAndTaggedPacketsPartXII* takes Engines(P, C), which asks Gates(κ, C, D) for every κ (PressureLawsAndTaggedPackets §2.10), as a hypothesis of its packet estimates; 4.11 proves it for every setup with the pressure laws.
- The library's ER/Ambient/Fees.lean and lean/OAI/NumberTheory/BSD/RADCOM/C02/Market/Sources.lean apply gates, and ER/Production.lean supplies the prism statement there.

## Scope and ownership

This roadmap owns:
- the tests at one radio: rational ideals, channels and their ports, slots, and the frozen maps of a hue, with coding, splitting and the proofs of the claims on still and frozen maps (1.1); tags (1.2); read depths and paid signals (1.3); decoders at 2 and at every prime (1.4); routing, seeds, chords, resolution and collapse (1.5); gifts, Funded and the purchase of free reads (1.6);
- reports at stations, the proofs that steps are upgrades and that barriers give slopes, of the split and ground moves and of ConsoleSupply (2.7); the seed gate and the perturbation gate on desks (2.8);
- chip systems and the proof of DigitSupply (3.9); units, mixing weights, signed binary cells, parcels, approximation in Hartley coordinates and the proof of Layouts (3.10);
- the proof of Transmission, the gate step from its premises, and the gate step with its constant (4.11).

The claims of 1.1(d) and 2.7(d)–(g) are the frozen-map, upgrade, barrier, move and console claims whose routes need the calculus on one stage; their objects are defined in PressureLawsAndTaggedPacketsPartV §§3.6–3.7. Six of them are claims of PressureLawsAndTaggedPacketsPartV, stated there and proved here, as ConsoleSupply (PressureLawsAndTaggedPacketsPartV §3.7(e), proved in 2.7(g)) and Transmission (PressureLawsAndTaggedPacketsPartV §4.9(b), proved in 4.11(a)) are: 1.1(d)(i), the first claim of 1.1(d)(ii) and 1.1(d)(v) are the claims (v), (vi) and (vii) of PressureLawsAndTaggedPacketsPartV §3.6(a); 2.7(d) is the upgrade claim of PressureLawsAndTaggedPacketsPartV §3.6(c); 2.7(e) is the claim of PressureLawsAndTaggedPacketsPartV §3.7(a) that a barrier gives slopes; and 2.7(f) states the split and ground moves of PressureLawsAndTaggedPacketsPartV §3.7(b). That roadmap leaves to this one the proofs, through the calculus on one stage, of those of its claims whose routes are outlines there. Two of the six have complete routes there, (vi) given (v) and the upgrade given (vii), and the routes of 1.1(d)(ii) and 2.7(d) cite them. The other clauses of 1.1(d) (maps to O_K and likeness in (ii), coding in (iii), splitting in (iv)) and the liveness of the machine game in 2.7(g) are this roadmap's statements; PressureLawsAndTaggedPacketsPartV §3.7(b) proves the compact move. Instances of SeedGate (PressureLawsAndTaggedPackets §2.9) come from 2.8(a).

It leaves to other roadmaps, by section:
- worlds, desks, setups and the interfaces Probing, Laws, Forecast, Upgrade, Free, SeedGate, designs, Good, Works, Gates and Engines, and the radius r_K: PressureLawsAndTaggedPackets §§1.1–1.10, 2.1–2.5, 2.8–2.10 and 2.12;
- the ghost ring, Witt prisms, PrismAPI and its proof, branch kernels, the tag rule, layer structures and Local with its proof: PressureLawsAndTaggedPacketsPartIII §§2.4, 3.7, 3.8, 4.9 and 4.10;
- tilings of O_K in Hartley coordinates: PressureLawsAndTaggedPacketsPartIV §4.8; the instance of Laws for the setup of a kit: PressureLawsAndTaggedPacketsPartIV §§2.2–2.3;
- stages, ports, markers, hues, watches, games, the germ stage, radios, stations, steps, barriers, cabins, consoles, Games, modes, Digits, DigitSupply, layouts, Valid, Layouts, GateStep and GateStepAll: PressureLawsAndTaggedPacketsPartV §§2.3–2.5, 3.6–3.7 and 4.8–4.9;
- the calculus on one stage, tracks and likeness, and fuel with the fuel supply: PressureLawsAndTaggedPacketsPartVI §§1.1–1.6 and 3.12;
- layers on a stage, pure outputs, the prefix relation, decoding and recovery, prefix fuel and the seed transaction: PressureLawsAndTaggedPacketsPartVII §§2.5, 3.8, 3.9, 4.11 and 4.12;
- the reserve, vocabularies and response tables, supplies, upshots and target widths, and the lane transaction: PressureLawsAndTaggedPacketsPartIX §§2.6, 3.9, 4.10 and 4.11;
- finite interpolation over a field and the separation of values on a forward world: PressureLawsAndTaggedPacketsPartXI §1.2(d)(ii) and §1.2(d)(iii).

Already in the library: finite covers of compact sets by balls, Dirichlet's unit theorem in the form of a unit small at all places but one, Kronecker's theorem on algebraic integers, the norm of the ideal n·O_K and the localisation of a ring at a multiplicative set (Mathlib); the isodiametric inequality (Tau Ceti). This roadmap cites them and does not restate them.

## Exact supplier contracts

### From Mathlib

- `IsCompact.finite_cover_balls`: a compact subset of a pseudometric space is covered by finitely many open balls of any positive radius with centres in it (3.9(a)).
- `NumberField.Embeddings.card`: a number field has [K : ℚ] ring maps into an algebraically closed field of characteristic 0 (3.9(b)).
- `Real.add_one_le_exp`: x + 1 ≤ e^x for real x (3.9(d)).
- `NumberField.Units.dirichletUnitTheorem.exists_unit`: for every infinite place w₁ there is a unit u of O_K with log|u|_w < 0 at every infinite place w ≠ w₁ (3.10(a)).
- `NumberField.Embeddings.pow_eq_one_of_norm_le_one`: a nonzero algebraic integer all of whose conjugates have absolute value at most 1 is a root of unity (3.10(a)).
- `Ideal.absNorm_span_natCast`: the absolute norm of n·O is n^(rank of O over ℤ) (3.10(d)).
- `NumberField.InfinitePlace`, `NumberField.IsTotallyComplex`, `NumberField.RingOfIntegers.basis`: infinite places, totally complex fields and the integral basis (1.1, 1.3, 3.10).
- `IsLocalization.mem_map_algebraMap_iff`: membership in the extension of an ideal to a localisation (compared in 1.1).
- `TensorProduct`, `Subalgebra`, `Filter.Germ`: tensor products, subalgebras and germs along a filter (1.1).
- `Finite.exists_infinite_fiber`: a map from an infinite type to a finite one has an infinite fibre; `Nat.nth`: the enumeration of a set of natural numbers in increasing order, injective when the set is infinite (2.7(g)).

### From Tau Ceti

- `MeasureTheory.Measure.addHaar_le_addHaar_closedBall_diam_div_two` (TauCeti/MeasureTheory/Measure/Lebesgue/Isodiametric.lean): in a finite-dimensional real inner product space, every bounded set has outer Haar measure at most that of a closed ball of radius half its diameter; no measurability is asked (3.9(a″)).

### From TauCetiRoadmap.PressureLawsAndTaggedPackets

§§1.1, 1.3, 1.4, 1.5 (scenes, cells, signal models, W(A), A_inf, Deep_k, e^W, branch(v, 0), signal, worlds, Hit, Tag, Quiet, Carries, forward), §§1.6–1.8 (reads, tests, flows, Q, the flow laws), §1.9 (setups, desks, PowerTag, Vanish), §1.10 (batches, Cube, Hartley coordinates), §2.1 (the tag rule), §§2.2–2.5 (Sound, Probing, Grading, Angular, Laws), §2.8 (Forecast), §2.9 (Upgrade, Free, Scale, Fit, rate, SeedGate), §2.10 (designs, Good, Works, Gates, Engines) and §2.12 (r_K), as stated there.

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIII

§2.4 (the ghost ring: (c) depth as an ideal (θ, p^k), (e) A_inf-linearity of the lifted projections), §3.7 (Witt prisms and PrismAPI), §3.8 (PrismAPI holds), §4.9 ((a) the branch kernel generated by the image of β(i); (b) the tag rule under PrismAPI) and §4.10 (layer structures at 2 and at every prime, Local and Local_p, and (a) Local holds).

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIV

§4.8 (tilings of x ↦ (har_σ(x))_σ on O_K and the box counts of (c)); §§2.2–2.3 are named in 4.11's prose only.

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartV

§2.3 (normals, actions, stages, ports, rates, points, markers, slopes, hues; (f) equal cuts of equivalent normals), §2.4 (watches, games, Win, Get, live games), §2.5 ((c) the germ stage and the ports of preserved subgroups), §3.6 ((a) radios, injectivity of ι, emb, tune, still functions, blind pairs, frozen maps; (b) stations and home stations, safe stations and their watches; (c) steps), §3.7 ((a) barriers, fees, debits, Pad; (b) the compact move; (c) cabins and the machine game; (d) consoles, Games and one play; (e) the named statement ConsoleSupply), §4.8 ((b) modes, Digits, DigitSupply; (c) Supplies, tokError, tint, addresses, response tables, Feed, layouts, Valid, Layouts) and §4.9 ((a) GateStep and GateStepAll; (b) the named statements of the gate step from its premises and Transmission; (c) the composition of the gate step).

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartVI

§1.3 ((d) slab laws of ports; (e) markers), §1.4 ((d) matching and the separation of slopes), §1.5 ((e) the product law on a hue), §1.6 (likeness, tracks, On and Window) and §3.12 (Fuel; (a) the fuel supply from DigitSupply).

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartVII

§2.5 ((a) layers on a stage, levels; (b) Pure), §3.8 ((a) the prefix relation), §3.9 ((a) Decode; (b)–(d) decoding and recovery), §4.11 ((b) prefix fuel and its constant B = 1000(16C + W + 1)) and §4.12 ((a) the seed precision; (b) the seed transaction).

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIX

§2.6 ((a), (c) the reserve max(e^(10⁶), 10⁴⁰C) ≥ 1000), §3.9 ((c) vocabularies; (e) the response table), §4.10 ((a) supplies; (b) the lane upshot; (e) target widths) and §4.11 ((d) the lane transaction).

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartXI

§1.2 ((d)(ii) finite interpolation: a subalgebra of the functions on a finite set with values in a field contains every function whose distinct values it separates; (d)(iii) the separation of values on a forward world: a map on a finite set vanishes on a forward world as soon as integer-valued maps whose projections to all positive cells vanish separate its distinct values; T2 there).

### From TauCetiRoadmap.Isoperimetry

Layer 2, whose introduction records the isodiametric inequality |s| ≤ ω_n(diam s/2)^n for bounded s in Tau Ceti (3.9(a″)).

### Compared only

GlobalFields §§3.3 and 3.5 (strong approximation, S-units), GeometryOfNumbersAndQuadraticArithmetic §4.4 (covering radius) and IrreducibilityCriteriaAndPrimeDivisors §2.1 (Kronecker's theorem), in 3.10; the prime-count statement P of RankAndOrderOfVanishing §4.1, named in the Conventions.

## References

- [OAI26RHE] OpenAI, *The Riemann hypothesis for elliptic curves over Q and their symmetric powers*, OpenAI Math Release preprint, December 19, 2026 edition (machine-written, not refereed): 3.6.3 (p. 244); Lemma 3.122 with the paragraph "Reduction to bits" of its proof (p. 251); 3.6.6 (p. 255); 3.6.8 (p. 257) with the paragraphs "Combining tags on a packet" (p. 258), "Multiplying the order at a prime P" (p. 259), "Encoding the initial digits" (pp. 259–260), "A uniform construction at order m" and "Specializing the masks" (p. 260); 3.6.14 with Definition 3.139 (p. 278), Definition 3.140 and the paragraph "Encoding the archimedean coordinates" (p. 279).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math at commit 25d68c0, folder lean/OAI/NumberTheory (machine-written, not refereed): RankCircuits/Sharp/Test, RankCircuits/Sharp/Payload, RankCircuits/Sharp/Realize/{Barrier, Moves, Console, Pad, Fee, Debit}.lean, RankCircuits/Sharp/Gate/{Microscope, Lane, Selector, Vocabulary, Perturb}.lean, RankCircuits/Sharp/{Gates, Zoom, Flowering}.lean, RankCircuits/DeskTheory/Vanish.lean, RankCircuits/W/{Tag, Branch, Depth}.lean, RankCircuits/Analytic/Box.lean, RankCircuits/Spindle/Prism.lean, EllipticRank/{Ambient/Fees, Production}.lean and BSD/RADCOM/C02/Market/Sources.lean, with the files located in each section.
- [Neukirch99] J. Neukirch, *Algebraic Number Theory*, Grundlehren der mathematischen Wissenschaften 322, Springer, 1999: Chapter I, (7.3): the logarithms of the units form a full lattice in the trace-zero hyperplane, the lattice statement within Dirichlet's unit theorem (3.10(a)).
