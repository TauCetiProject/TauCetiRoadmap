# Roadmap: interpolation at retained places, part V: alarm fees, locks and rafts, the fair boat and the performance

**Summary.** This roadmap ultimately serves three results that the source collection's formal assemblies reach from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the line Re s = 1 (ZerosOfEllipticLFunctions); the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing); and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). The first two use the conditional construction of interpolation data of the family InterpolationAtRetainedPlaces through the production theorem of RestrictionToSynchronizedIntervalsPartVIII, and the third repeats that construction with further data; this fifth and last part of the family builds the hot realisation of the stations at a retained place and proves the family's headline, the performance, from six hypotheses that it does not prove.

Its objects live on a *run*: a playhouse of InterpolationAtRetainedPlacesPartIII with a view and a rack, at a scale G at which "≈" is equality up to a tiny element. An *alarm* reads the integer coordinates of a focused signal through the scanner of an atlas at a prime p against the lattices of a land, and its *fee* is the cost of that reading; a *lock* is the hot zone that an alarm keeps, a *raft* its image on the run's cable register, and the *deep filter* a filter of colourings of pins by vectors at the chips of the atlas.

The headline theorems:
- *The sounding.* Under WAPI, for a scenery whose theater's setup has Laws, an estate of its desk kit, a focused signal x of width w ≥ 0 with stops s and a land X above the floor Fl, the alarm fee of x at X is at most stopMass(s)·charge(X, O^I) + scanTime·8·taper(s, I), and its fee at Fl exceeds that at X by at most stopMass(s)·charge(Fl, X ⊓ O^I) + scanTime·((w + 8)·taper(s, I) − ent(x)).
- *The weight of a lock.* Under PrismAPI, for a run with OffBook, a pool x laden for a lineup f on a hyperfinite type I, and p in its menu, the lock at the floor is ⊥; under WAPI and provisions as well, val dim lock(x, f, X) ≈ strings·vol(Fl, X ⊓ O^I) for every land X ≥ Fl, and the lock at the integral land is the whole flood.
- *The fair boat.* Under PrismAPI and WAPI, for every run with OffBook and Starry, provisions and a coloured printing t, the boat of t whose buoyant data are the fleet, the rafts and the deep filter satisfies the fairness hypothesis Fair of RestrictionSpacesOfStationsPartVI; so every run with OffBook satisfies Launch.
- *The performance.* Under PrismAPI and WAPI, if (i) the goal of the mixing obstruction holds, (ii) Audience holds, (iii) Hospitality holds, (iv) some K0 ≥ 10^12 has Uniform(K0), (v) the selection oracle is ready and (vi) a delivery is given, then Delivered holds: some real K0 ≥ 10^12 is such that every soundstage with that K0 whose internal field contains a square root of −1 is the stage of a playhouse with a showpiece that premieres and whose plates at (mid, big) satisfy the gauge law. The class arguments can be dropped, since PressureLawsAndTaggedPacketsPartIII proves both statements; the six hypotheses stay.

PressureLawsAndTaggedPackets with its Parts III–V gives the tests, flows and costs, PrismAPI and WAPI; RestrictionSpacesOfStationsPartV the atlases, lands and volumes; RestrictionSpacesOfStationsPartVI the boats and the fairness hypothesis that this roadmap proves; GlobalAndLocalRegisters the commands and the laws of the mute; and InterpolationAtRetainedPlacesPartIII the runs, the contracts and the premiere theorem that turns fairness into Delivered.

Below, Layer 1 bounds alarm fees at a place, Layer 2 turns them into commands of a production, Layer 3 builds locks and rafts on a run, Layer 4 builds the sonar and the deep filter, and Layer 5 proves fairness and the performance.

## Conventions

- **Numbering.** The other parts of the family and the roadmaps that use this one cite its sections as §1–§27 with their clause letters; here the minor id is that number, and every clause letter is kept. A citation "§n" or "§n(x)" of this roadmap means the section with minor id n and its clause (x).

  | Cited as | Here | Subject |
  | --- | --- | --- |
  | §§1–6 | 1.1–1.6 | stops, focus, alarms, payment and baffles; the mass of a sector in a slab; baffled payment; fresh chambers; two focused signals; the sounding |
  | §§7–11 | 2.7–2.11 | earshot and fees; sirens, delays, relays and trials; crates clear an alarm; weighing a panel; audible lots, cues and halyards |
  | §§12–16 | 3.12–3.16 | cues, floods, mutes and meters; locks; laden pools; sails, masts and the fleet; rafts |
  | §§17–22 | 4.17–4.22 | sessions and access; trials through silent commands; waves and colours; the sonar; dry flags and the deep filter; deep colours |
  | §§23–27 | 5.23–5.27 | the fair boat; engagements; the curtain call; signatures; virtuosity, the schedule and the performance |

  Clauses added to the family's numbering take the next free letter: 1.6(c) (the sounding at the classes its route uses), 3.15(e) (the properties of span isomorphisms that the family states with their definition), 4.20(f) (the sonar equivalence for every directed family of filters), 4.21(d)–(e) (the deep filter and the unsafe measure in general form), 5.23(a)–(c) (fairness, Launch, and fairness without the instance arguments) and 5.27(d) (the performance without the instance arguments). A citation of §23 or §27(c) keeps its meaning. In 1.1 the definitions keep the family's letters (a)–(e); the clauses (a)–(e) of its statement are the API of those definitions, its clause (c) being the family's properties of the klaxon and its clause (d) the payment rules that the family lists with the inputs of §9 (2.9).
- **Citation form.** The other parts of the family (InterpolationAtRetainedPlaces, which is Part I, and InterpolationAtRetainedPlacesPartII, InterpolationAtRetainedPlacesPartIII and InterpolationAtRetainedPlacesPartIV) and SimultaneousArithmeticRealization number their sections k.n, with n running through the whole roadmap and k the layer of the section, as this roadmap does. On the *Needs:* lines and in the Dependencies paragraphs SimultaneousArithmeticRealization, and HyperfiniteLengthCategories with its Parts II, III and V, are written without the section sign, one id per item and the roadmap's name repeated before each id (`SimultaneousArithmeticRealization 4.17`), so that every id stands directly after the name of the roadmap it belongs to; elsewhere they carry the sign. Every other supplier, the four other parts of the family and ObstructionToMixingPartIII among them, carries the sign everywhere.
- **Sources and status.** OAI26TSF (M2) and OAI26BSD (M1) are the manuscripts, cited by printed number and page. OAI26lib is the collection's formal library at commit 25d68c0, cited by path and declaration name in plain type, with Amb = lean/OAI/NumberTheory/EllipticRank/Ambient and RC = lean/OAI/NumberTheory/RankCircuits; these are the library's names, not names of this roadmap. All three are machine-written and unrefereed; they are locators and comparisons, never inputs of a route. Every section carries a status. *T1*: the route is complete from Mathlib, the cited sections and earlier sections, every inequality written out. *T2*: the statement is exact, the route names the library's steps in order, and comparisons of scales (moderate, ≈ 0) are the library's, closed by its tactics; each such comparison names the two terms compared. *T1 given cited*: complete from the cited statements, among which T2 statements. *Definitions*: a part of a section without a theorem. "Proved in the collection's Lean development" means that the library has a declaration with a closed term at the locator, under the class arguments and hypotheses shown. Every theorem of 1.1–5.27 is proved in the collection's Lean development in this sense, at the locators of its section, except the clauses 1.6(c), 4.20(f), 4.21(d)–(e), 5.23(c) and 5.27(d), the assertions of 1.1(b) after its first (that quay(O^I, v) is the full panel, that charge(X, Y, v) ≥ 0, and that it vanishes when Y ≤ X), the assertion raft₂(O^(L ⊔ L)) = fleet(p) × fleet(p) of 3.16(c), and the two identities of 5.26(a) that make resonate(v) the inverse of the solo splice, which are not declarations of the library and are derived here, each by its own route.
- **PrismAPI and WAPI.** PrismAPI is the prism statement of PressureLawsAndTaggedPacketsPartIII §3.7 and WAPI the conjunction of the world rules and the tag rule of PressureLawsAndTaggedPackets §2.1. PressureLawsAndTaggedPacketsPartIII proves the prism statement in its §3.8, derives WAPI from it in its §4.9(c) and proves WAPI in its §4.9(d). Both are propositions, so every object formed under them is independent of their proofs. PrismAPI is a class argument of the statements of 3.13–3.16, 4.18–4.22, 5.23, 5.24, 5.25(c)–(d), 5.26(b) and 5.27, where the run's atlas, cables, axes or keys enter; 1.1–2.11 (the stations of a scenery and a production, at one atlas), 3.12, 4.17, 5.25(a)–(b) and 5.26(a) do not take it. WAPI is a hypothesis of a statement exactly where the statement says so. An estate (PressureLawsAndTaggedPacketsPartIV §2.2) is defined only under WAPI, so the sounding (1.6), which quantifies over estates, is defined under WAPI.
- **Sceneries, productions and runs.** A *scenery* z (InterpolationAtRetainedPlacesPartII §1.2) carries a Galois number field K with a kit, a scene, costs, a theater (SimultaneousArithmeticRealization §2.9) whose setup is the setup of the kit, a chart a of the scene on Axis(d) with frame F_a (PressureLawsAndTaggedPacketsPartIV §5.10(f)), lanes L, a precision n ∈ ℕ, the n of its dial, with n ≥ 10^6 (SimultaneousArithmeticRealization §2.7), and a real bar with 0 ≤ bar and 2·bar ≤ B_I (InterpolationAtRetainedPlacesPartII §1.2(a)), bar = 0 included. A *production* P (InterpolationAtRetainedPlacesPartII §1.3) adds a frame of depth D and a naming of its registers; a *playhouse* and its showpieces are those of InterpolationAtRetainedPlacesPartIII. A *run* z = (playhouse, view v, rack r) (InterpolationAtRetainedPlacesPartIII §5.21) has the scale G = level(v), its input and yield at v, its chassis with cold and hot length categories C and H, its string wire w, strings = |T|ₕ (1 for the solo rack, Ej_12 for the big one) and unit = res(strings) > 0; Pool(R) is the internal type Ore(R) of bundles on a register R (GlobalAndLocalRegisters §3.9); zone(x) is the zone of a bundle (GlobalAndLocalRegisters §5.13(v)); Sock is the cable register with pull = spool(here) and push = spool(there) (InterpolationAtRetainedPlacesPartIII §§5.20–5.21); lot(k) is the lot of a ticket, cable(k) = zone(lot k), axis(x) = pull(cable(cubeKey x)), and the sheet of a width x is axis(min(bar, max(0, x))) (InterpolationAtRetainedPlacesPartIII §5.24).
- **Orders of magnitude.** ≲ and ≈ are ≤ₐ and =ₐ at v(G) (HyperfiniteLengthCategoriesPartII §§1.1–1.2); R_G is the residue field with val and res (HyperfiniteLengthCategoriesPartII §2.6), and x ≤ y in R_G exactly when val x ≲ val y; moderate and tiny are at G unless a scale is named. "p in the menu" is the predicate that the input has the internal prime p. Lands, the floor Fl and the integral land O^I on a type I are those of RestrictionSpacesOfStationsPartV §1.2 (the library calls them land, sea and earth).
- **Tapes and stops.** A *tape* on a finite type I is a map I × Arch K → ℤ, the integer coordinates of a vector of O_K^I in the kit's ℤ-basis of O_K, indexed by Arch K. For a finite type T, *stops* on T are maps s : T → sectors of Axis(d) (PressureLawsAndTaggedPacketsPartIV §5.10). Junk values: a sum over an infinite index is 0 where the statement takes a finite sum; natural subtraction truncates at 0 (m − (m − 1) = 0 at m = 0); log 0 = 0; res is 0 off the moderate elements.
- **Witnesses of the conventions.** For the band (1, 2), μ_b = 1/1 − 1/2 = 1/2, the mass of its slab (PressureLawsAndTaggedPackets §1.2). For the interval sector [−1, 1] of Axis(1), mass = 1/√2 ≈ 0.707107 (PressureLawsAndTaggedPacketsPartIV §5.10). For bar = 3 and n = 10^6, scanTime = 2·bar·n = 6·10^6. For w = 1, side(w) = ⌈e⌉ = 3 and log 3 ≈ 1.098612 ≥ w (InterpolationAtRetainedPlaces §2.7(a)).
- **Words with other meanings.** Each is fixed here by its place.
  - *Focus* (1.1(b)) is a predicate on signals, not the focus f(x, y) of a forking pair of RestrictionSpacesOfStationsPartIV; *lock* (3.13) is not the lock of RestrictionSpacesOfStationsPartIV.
  - *Pays* (1.1(d)) is not the depth condition Paid of PressureLawsAndTaggedPacketsPartX; *deep(p, o)* (4.21) is a filter, not the depth predicate Deep_k of PressureLawsAndTaggedPackets §1.4; the *germ* is that of RestrictionSpacesOfStationsPartVI §1.1, here deep(p, o).
  - *charge* (1.1(c)) is a weighted sum of lengths, not the charge of the completed zeta function of PressureLawsAndTaggedPackets §3.2; *rate* (1.1(d)) is a cost, not the rate of a mark of InterpolationAtRetainedPlacesPartII; *fee* (2.7) is not the fees of SimultaneousArithmeticRealization §4.17; *stage door* (1.1(b)) is a context, not a stage of SimultaneousArithmeticRealization §2.8.
  - *Port(p)* (1.1(c)) is the type of atlases at p, not the ports of a flow (PressureLawsAndTaggedPackets §1.6); a *tape* here is a map into ℤ, not a multiset of queries of PressureLawsAndTaggedPacketsPartIV §2.2.
  - A *scanner panel* (1.1(c)) is a family of submodules over the cells of a mesh; a *panel* of a production (InterpolationAtRetainedPlacesPartIII §5.20(a)) is a linear isomorphism of a shape with copies of the raw wire. The *cells* of a mesh (RestrictionSpacesOfStationsPartV §1.1) are indices; the *cells* of a frame (PressureLawsAndTaggedPackets §1.1) are subsets of its momentum space.
  - *scope(a, k, b)* (1.2) is a set of momenta, not a scope law (InterpolationAtRetainedPlacesPartIII §3.11(a)); a *trial* (2.8(d)) is not a trial of a reel (PressureLawsAndTaggedPacketsPartIV §2.2); a *wave* (4.19(b)) is a vector at a chip, not the projected signal wave(w, E, c) of InterpolationAtRetainedPlaces §5.16.
  - *sail* (3.15) is a lot, not the sails of RestrictionSpacesOfStationsPartVI §4.17; *flood* (3.12) is a reduced zone, not the flooding of RestrictionSpacesOfStationsPartVI §3.12; *Launch* is the contract of InterpolationAtRetainedPlacesPartIII §5.26(b), not the launches of RestrictionSpacesOfStationsPartVI §4.19; *beam* (4.22(b)) names a statement, not the query beam of GlobalAndLocalRegisters §3.10(b).
  - Six names here are the library's where InterpolationAtRetainedPlacesPartIII writes others: a *plain* bundle (2.7(b)) is a bare one in its §5.22(a); the *audience* (2.10(a)) is the attendance(r) of its §4.16, not the hypothesis Audience of SimultaneousArithmeticRealization §3.15(e) (5.27(c)); the *roof* (5.25(a)) is the top top(v, r) of its §2.10(c); the *wheel* (5.26(b)) is the carousel of its §5.25(a), not the wheels of InterpolationAtRetainedPlaces §3.13; pin(v, k) and pins(v, k) (5.25(d), 5.26(a)) are the pegs peg(v, k) and pegs(v, k) of its §3.11(c), not pins of a length category (HyperfiniteLengthCategoriesPartIII §2.5), which keep the name pin elsewhere (4.17); and a *hall* (5.24(b), 5.27) is the record of the contracts of its §5.26(c), which it writes Ledger, its hall being the object of its §2.6.

## Layer 1: alarm fees at a place

At one prime p and one atlas of a scenery, a focused signal is read through the scanner of the atlas against the lattices of a land, and the cost of that reading in the flow of the theater is its alarm fee. This layer defines the reading and the payment relation between tests, shows that a signal confined to a sector pays for widening a lattice at the mass of that sector, builds signals that are focused, confined and of large entropy, and combines these into the sounding, the bound of an alarm fee by the charges of the land.

Throughout the layer z is a scenery (InterpolationAtRetainedPlacesPartII §1.2) with field K, kit, chart a with frame F_a, lanes L, precision n and bar; T and I are finite types and p is a prime.

### 1.1 Stops, focus, alarms, payment and baffles

**Definitions.**

(a) For stops s on T, stopMass(s) = Σ_j mass(s(j)) and taper(s, I) = stopMass(s)·#(I × Arch K).

(b) A *stage door* is a context c of the flow of the theater's setup (PressureLawsAndTaggedPackets §1.7), with symbol set Ω_c. For w ∈ ℝ and x : Ω_c → (T → tapes on I), Focus(s, w, c, x) means: x is injective; |x(a)(j)(i)| ≤ e^w for every a, j and i; and for every j the map a ↦ x(a)(j) has type s(j) on the rig station of c (ActivationOfProjectedProductsPartII §1.2).

(c) Port(p) is the type of atlases at (K, p, n, bar) (RestrictionSpacesOfStationsPartV §1.1), and scanTime = 2·bar·n. The reading needs three notions on a prism P with local ring R (PressureLawsAndTaggedPacketsPartIII §3.7) and a finite type N. For a ray (D, E, c) of P, the pane floor floor_D(N) and the pane dual are those of InterpolationAtRetainedPlaces §5.16. A *scanner panel* of a scanner M over a mesh (RestrictionSpacesOfStationsPartV §1.1) is a family X = (X_i) of R-submodules of R^N indexed by the cells i of the mesh; the scanner's floor is the panel of the floors of its panes, and panels are ordered cellwise. For a ray Ra with pane D, a map x : Ω → ℤ^N, a depth h and a submodule Y of R^N, the *radio* of x at Y is the test whose reads are the probes at depth h, with the label of Ra (PressureLawsAndTaggedPackets §1.5), of the maps ω ↦ map(r·x(ω)), r running over a finite family that generates floor_D(N) + Y modulo floor_D(N), chosen once for each D and Y; such a family exists because R^N/floor_D(N) is finite (RestrictionSpacesOfStationsPartIV §2.9). The *scan* of x at depth h by M at a panel X is the sum over the cells i of the radios, along the ray of the cell i, of x at the pane dual of X_i.

At an atlas A ∈ Port(p) and an embedding v : K → ℂ_p, horn(v) is the scanner of A at v with frame F_a, the digit bound k_A and the panes D_(v,i) (RestrictionSpacesOfStationsPartV §1.1(c)); it has fit scanTime. For a land X on I at A (RestrictionSpacesOfStationsPartV §1.2), the *trace* of X at the chip (v, i) is the set of elements of T^I whose image in F^I lies in X_(v,i), and its *flat lattice* is its image in R^(I × Arch K) under the R-linear isomorphism T^I ≅ R^(I × Arch K) given by the kit's basis of O_K. Then:
- quay(X, v) is the scanner panel of horn(v) whose module at the cell i is the flat lattice of the trace of X at (v, i);
- charge(X, Y, v) = Σ_i μ(cell i)·len(X_(v,i), Y_(v,i)), with μ(cell i) = 1/a_i − 1/b_i and len the length of RestrictionSpacesOfStationsPartIV §1.1 at the prism P_v;
- for x : α → T → tapes on I, klaxon(X, v, h, x) = Σ_j (the scan at depth h by horn(v) of a ↦ x(a)(j) at quay(X, v)), a test at p on α;
- for a stage door c and x : Ω_c → T → tapes on I, alarmFee(X, v, c, x) = rate_(c,v)(klaxon(X, v, scanTime, x)).

(d) rate_(c,v)(t) = Q_c((p, v), 0, t), the cost of the test t at the place (p, v) with starts 0 (PressureLawsAndTaggedPackets §1.7). For tests t, u on Ω_c and r ∈ ℝ, Pays(c, v, t, u, r) means rate(t + y + u) ≤ rate(t + y) + r for every test y on Ω_c (every *spectator*). A world w at p on Ω_c *attests* t at v if Sound(c, (p, v), 0, t, 0, w) (PressureLawsAndTaggedPackets §2.2). For a test u and a predicate R on worlds, Checks(c, v, u, R) means: every world that attests a test containing every read of u has R, and every world that attests t and has R makes t pay u at 0.

(e) For a sector k and x : Ω_c → A, Baffled(c, v, a, k, x) means: for every world attesting a test at v, every positive cell U of the momentum space of F_a (PressureLawsAndTaggedPackets §1.1), every face f of k (PressureLawsAndTaggedPacketsPartIV §5.10) positive at the momentum of every point of U, and every g : A → A_inf(p), the world's projection to (F_a, U) of g∘x is 0 (PressureLawsAndTaggedPackets §1.5).

**Statement.**

(a) taper(s, I) ≥ 0 and scanTime ≥ 0.

(b) If Fl ≤ X, quay(X, v) lies above the floor of horn(v); quay(O^I, v) is the full panel R^(I × Arch K) at every cell; charge(X, Y, v) ≥ 0, and charge(X, Y, v) = 0 when Y ≤ X.

(c) The klaxon commutes with pull-backs (klaxon(X, v, h, x)∘f = klaxon(X, v, h, x∘f)), with shifts (shifting klaxon(X, v, h, x) by e gives klaxon(X, v, h + e, x)) and with retimings (retiming by a map φ gives the klaxon at depth φ(h)); it is additive along an additive x on an abelian group (PressureLawsAndTaggedPacketsPartIV §1.1) and bounded by h.

(d) Let G be a setup over a number field F whose flow satisfies the flow laws (PressureLawsAndTaggedPackets §1.8), c a context and v : F → ℂ_p. Then: if t pays u at r and t ≤ a, a pays u at r; if t pays u at r and a ≤ u, t pays a at r; if t pays a at r and b at s, t pays a + b at r + s; if t pays each member of a finite family u_i at r_i, t pays Σ_i u_i at Σ_i r_i, in particular at 0 when every r_i is 0; u ≤ t gives Pays(c, v, t, u, 0); payments at r and s along a chain t, a, b give Pays(c, v, t, b, r + s). No sign of r is assumed. If G has Probing, every test is attested by some world, and Checks(c, v, a, R), Checks(c, v, b, S) with R ⇒ S give Pays(c, v, a, b, 0); a probe (d, l, g) is checked by the property Hit(l, 0, d, g) of worlds.

(e) Under the flow laws, for a scanner M of fit h, x : Ω_c → ℤ^N and a panel X above the floor of M, the scan of x at X is checked by the property that the world hears, at every cell, the pane dual of X_i (InterpolationAtRetainedPlaces §5.16).

Route.
- (a), (b) (T1). Masses are positive (PressureLawsAndTaggedPacketsPartIV §5.10(b)), bar ≥ 0 (InterpolationAtRetainedPlacesPartII §1.2(a)) and n ∈ ℕ, so scanTime = 2·bar·n ≥ 0. The trace of Fl contains the crates of the panes D_(v,i), whose flat lattice is the pane floor (RestrictionSpacesOfStationsPartV §1.2); the trace of O^I is T^I, whose flat lattice is R^(I × Arch K) by the kit's isomorphism; each weight μ(cell i) = 1/a_i − 1/b_i is > 0, as 1 ≤ a_i < b_i for the cells of a mesh (RestrictionSpacesOfStationsPartV §1.1), and lengths are ≥ 0 and vanish on Y ≤ X (RestrictionSpacesOfStationsPartIV §1.1(c)), so every term of the charge is ≥ 0, and 0 when Y ≤ X.
- (c) (T2, the library's steps). Radios, hence scans and klaxons, commute with pull-backs, shifts and retimings read by read; a probe of an additive map is an additive test, sums of additive tests are additive, and every read has depth h (PressureLawsAndTaggedPacketsPartIV §1.1(o)).
- (d) (T2, the library's steps). Monotonicity of the cost under the order on tests (PressureLawsAndTaggedPacketsPartIV §1.1(a)) and the calculus of that order (PressureLawsAndTaggedPacketsPartIV §1.1(o)): for enlargement, rate(a + y + u) ≤ rate(t + (a + y) + u) ≤ rate(t + (a + y)) + r ≤ rate(a + y) + r, by a + y + u ≤ t + (a + y) + u, the payment of t at the spectator a + y, and t + (a + y) ≤ a + y, which holds as t ≤ a ≤ a + y; for a sum, rate(t + y + a + b) ≤ rate(t + (y + a)) + s ≤ rate(t + y) + r + s, the payment of b at the spectator y + a and then that of a at y; the spectator absorbs the earlier tests in the chain; induction on the finite family, the empty sum being the test 0. The attesting world is the clause of Probing at starts 0 (PressureLawsAndTaggedPackets §2.2), and the probe clause is the probe cost clause of Sound with k − m = 0.
- (e) (T2). The radio of each cell is checked by hearing (the generators of the pane dual over the floor are heard exactly when the whole dual is, the floor being heard at fit h, InterpolationAtRetainedPlaces §5.16(a)); checks of a finite family add.

*Needs:* PressureLawsAndTaggedPackets §§1.1, 1.5, 1.6, 1.7, 1.8 and 2.2; PressureLawsAndTaggedPacketsPartIII §3.7; PressureLawsAndTaggedPacketsPartIV §§1.1 and 5.10; ActivationOfProjectedProductsPartII §1.2; RestrictionSpacesOfStationsPartIV §§1.1 and 2.9; RestrictionSpacesOfStationsPartV §§1.1 and 1.2; InterpolationAtRetainedPlaces §5.16; InterpolationAtRetainedPlacesPartII §1.2; SimultaneousArithmeticRealization 2.9.

Locators: OAI26lib Amb/Marina/Sounding.lean (Stops, stopMass, taper, Focus); Amb/Marina/Crosstalk.lean (taper_nonneg, scanTime_nonneg); Amb/Marina/Klaxon.lean (Port, scanTime, Tape, quay, charge, horn, quay_floor, klaxon, klaxon_pull, klaxon_shift, klaxon_additive, klaxon_bounded, alarmFee); Amb/Tide/Siren.lean; Amb/Marina/Baffle.lean (Baffled); RC/Rectangle/Probe/Pays.lean (rate, Pays, Pays.free, Pays.smaller, Pays.enlarge, Pays.add, Pays.sum, Pays.chain, Pays.gratis, Attest, attest, Checks, Checks.implies, Checks.probe); RC/Rectangle/Probe/Radio.lean (gens, radio, radio_pull, radio_shift, radio_bounded, radio_additive, checks); RC/Rectangle/Probe/Scan.lean (Scanner, Scanner.Panel, Scanner.scan, Scanner.Reads, Scanner.checks, scan_pull, scan_shift, scan_additive, scan_bounded).

The payment relation, its rules, radios, scans and scanner panels belong with the probe calculus that the route of PressureLawsAndTaggedPacketsPartIV §3.7 uses inline; that roadmap states the rebates only, and they are stated here, for every setup whose flow satisfies the flow laws.

*Status:* definitions; (a), (b) T1; (c)–(e) T2.

**Checks.**
- *A taper.* For one stop, the interval [−1, 1] of Axis(1), I a point and K = ℚ: taper = (1/√2)·1·1 ≈ 0.707107; for T empty, stopMass = 0 and taper = 0.
- *The trivial payment.* Pays(c, v, t, 0, 0) holds for every t, since t + y + 0 = t + y; under the flow laws Pays(c, v, t, t, 0) holds, as t + y + t ≤ t + y (PressureLawsAndTaggedPacketsPartIV §1.1(o)). Pays(c, v, 0, u, r) is the bound rate(y + u) ≤ rate(y) + r for every spectator y; at y = 0 it gives rate(u) ≤ r, since rate(0) = 0 under the flow laws (PressureLawsAndTaggedPackets §1.8).
- *Charge of a land against itself.* charge(X, X, v) = 0 for every X. For I nonempty and bar > 0, charge(Fl, O^I, v) > 0: at each chip the index [O^I : Fl] = q_c^(#I·k_A·8·beat(c)·[K:ℚ]) is finite and > 1, as k_A = ⌈bar²·n/log p⌉ and beat(c) = ⌈b_i·(bar·n/4)/μ_c⌉ are positive when bar > 0 and n ≥ 1 (RestrictionSpacesOfStationsPartIV §2.9, RestrictionSpacesOfStationsPartV §1.1), so every term is positive; for I empty both lands are 0 and the charge is 0. *Negative control:* at bar = 0, which a scenery allows, k_A = 0 and beat(c) = 0, so Fl = crates_0 (RestrictionSpacesOfStationsPartV §1.2), whose crate C(0, 0) = p^0·O + U^0·O is O (RestrictionSpacesOfStationsPartIV §2.9): Fl = O^I, and charge(Fl, O^I, v) = 0 for every I, by (b); a positivity of the charge that ignored bar would fail there.

### 1.2 The mass of a sector in a slab

For a band b = (a_b, b_b) with 0 < a_b < b_b put μ_b = 1/a_b − 1/b_b, R_b = {q : a_b < p_∗(q) < b_b} in the momentum space of F_a, identified with the momentum space Mom of Axis(d) by the chart (PressureLawsAndTaggedPacketsPartIV §5.10(f)), and scope(a, k, b) = R_b ∩ interior(cone k) for a sector k.

**Statement.**

(a) scope(a, k, b) is a cell (PressureLawsAndTaggedPackets §1.1).

(b) Λ(R_b ∩ slope⁻¹(j)) = μ_b·angular(j) for every measurable set j of slopes.

(c) Λ(scope(a, k, b)) ≤ mass(k)·μ_b.

Route (T1).
- (a) The slab R_b is a positive cell (PressureLawsAndTaggedPackets §1.1). interior(cone k) is cut out by the strict inequalities f < 0 at the faces f of k (PressureLawsAndTaggedPacketsPartIV §5.10(a)), each a nonzero linear form; cutting the slab by these open half-spaces one at a time keeps cells, the slab not containing 0, so the cut with constant 0 is allowed.
- (b) The polar formula of PressureLawsAndTaggedPacketsPartIV §5.10(c) for f(q) = 1(a_b < p_∗(q) < b_b)·1_j(slope q), which vanishes on {p_∗ ≤ 0} as a_b > 0: f(r·dir x) = 1(a_b < r < b_b)·1_j(x), and ∫ r^(−2) dr over (a_b, b_b) is μ_b.
- (c) interior(cone k) has p_∗ > 0 and slopes in k, so scope(a, k, b) ⊆ R_b ∩ slope⁻¹(k); (b) at j = k, a closed set, with angular(k) = mass(k), the slab having finite measure.

*Needs:* PressureLawsAndTaggedPackets §§1.1 and 1.2; PressureLawsAndTaggedPacketsPartIV §5.10.

Locators: OAI26lib Amb/Marina/Clarion.lean (scope, cell, slice, mass).

*Status:* T1.

**Checks.**
- *Equality.* The boundary of k is angular-null (PressureLawsAndTaggedPacketsPartIV §5.10(b)), so (b) at j = interior(k) gives Λ(scope) = μ_b·mass(k): (c) is an equality. For the band (1, 2) and k = [−1, 1]: Λ(scope) = (1/2)·(1/√2) ≈ 0.353553.
- *The band must be positive.* For a_b = 0 the set {0 < p_∗ < b_b} has infinite Λ (PressureLawsAndTaggedPackets §1.2), and 1/a_b has no value; 0 < a_b is what makes μ_b finite and the slab a cell.

### 1.3 Baffled signals pay by aperture mass

Let G be a setup over a number field F and a scene whose flow satisfies the flow laws and which has Probing (PressureLawsAndTaggedPackets §§1.8 and 2.2), c a context, v : F → ℂ_p, a a chart with frame F_a, k a sector, b a band and x : Ω_c → A with Baffled(c, v, a, k, x).

**Statement.**

(a) If w attests t at v, and g : A → A_inf(p), m ∈ ℕ, h ∈ ℝ and μ ≥ 0 satisfy Hit_w((F_a, R_b, m − 1), 0, h, g∘x) and Hit_w((F_a, R_b, m), −μ, h, g∘x), then t pays the probe (h, (F_a, R_b, m), g∘x) at mass(k)·μ_b·μ.

(b) *Tune.* For x : Ω_c → ℤ^N baffled by k, a scanner M with frame F_a over a prism P at p, of fit h, and scanner panels X ≤ Y above its floor, the scan of x at Y pays the scan of x at X at mass(k)·Σ_i μ(cell i)·len_P(X_i, Y_i).

Route (T2, the library's steps).
- (a) The cone label (F_a, scope(a, k, b), m) is a label (1.2(a)). Band hits give cone hits, Hit passing to smaller cells (PressureLawsAndTaggedPackets §1.5). The cost clause of Sound (PressureLawsAndTaggedPackets §2.2) at the cone label, with the constants μ and 0, costs (m − (m − 1))·Λ(scope)·μ ≤ mass(k)·μ_b·μ, by 1.2(c), m − (m − 1) ≤ 1 and μ ≥ 0. The band probe is then free: a cell of the slab split at the faces of k has zero projection beyond each face in every attested world (Baffled), so the cone hit gives the band hit, and the probe is checked by its hit (1.1(d)).
- (b) (a) for one row r of a radio, with the hits at p·r and u·r (multiplication by u moves the intercept of Hit by −μ_P, InterpolationAtRetainedPlaces §5.16(d)); each annexing step of a pane; induction along a chain from X_i to Y_i; and the sum over the cells, through pane duality, which reverses inclusions and keeps lengths.

*Needs:* §§1.1 and 1.2; PressureLawsAndTaggedPackets §§1.5, 1.6, 1.8 and 2.2; PressureLawsAndTaggedPacketsPartIII §3.7; PressureLawsAndTaggedPacketsPartIV §§1.1 and 5.10; RestrictionSpacesOfStationsPartIV §1.1; RestrictionSpacesOfStationsPartV §1.1; InterpolationAtRetainedPlaces §5.16.

Locators: OAI26lib Amb/Marina/Baffle.lean (coneLabel, hears_band, hears_cone, pay_probe); Amb/Marina/Doppler.lean (pay_row, ray_step, ray_tune, tune).

*Status:* T2.

**Checks.**
- *Order zero.* At m = 0 the natural subtraction gives m − 1 = 0 and the factor m − (m − 1) = 0, so the route of (a) gives the cost 0, at most the bound mass(k)·μ_b·μ that (a) states; indeed Hit of order 0 asks Deep_0, which always holds (PressureLawsAndTaggedPackets §1.4).
- *No widening.* For X = Y every length vanishes and (b) gives a payment at 0, which 1.1(d) also gives (u ≤ t).

### 1.4 Fresh chambers

**Statement.** Under WAPI, let the theater's setup of z have Laws (PressureLawsAndTaggedPackets §2.5), let E be an estate of the desk kit of z (PressureLawsAndTaggedPacketsPartIV §2.2), s stops on T and w ∈ ℝ. There are a stage door c and x : Ω_c → T → tapes on I with Focus(s, w, c, x), w·taper(s, I) ≤ ent_c(x), and Baffled(c, v, a, s(j), a′ ↦ x(a′)(j)) for every prime p, every v : K → ℂ_p and every j.

Route (T2, the library's steps). Let A be the set of maps (I × Arch K) → {0, …, side(w) − 1} (InterpolationAtRetainedPlaces §2.7). For each j let d_j be the fresh sector station of s(j) on A (PressureLawsAndTaggedPacketsPartIV §5.11), a desk of the kit's setup, c the context of (d_j)_j, and x(a′)(j) the j-th symbol of a′ read as a tape. Then x is injective, |x| < e^w, and each coordinate has type s(j): the chamber clause of PressureLawsAndTaggedPacketsPartIV §5.11(a) gives the type on the desk's station, and ActivationOfProjectedProductsPartII §1.2(c) carries it to the rig of c. ent_c(x) = Σ_j e(d_j) (PressureLawsAndTaggedPacketsPartIV §1.1(f), x injective) = Σ_j mass(s(j))·#(I × Arch K)·log side(w) (PressureLawsAndTaggedPacketsPartIV §5.11(a)), which is ≥ w·taper(s, I) because log side(w) ≥ w (InterpolationAtRetainedPlaces §2.7(a)) and masses are ≥ 0 (this inequality T1). Baffled: the chamber and wall clauses of PressureLawsAndTaggedPacketsPartIV §5.11(a) at each face, carried to every attesting world along the coordinate (Sound carries the world of each desk into the attesting world, PressureLawsAndTaggedPackets §2.2, and carrying keeps zero projections, PressureLawsAndTaggedPackets §1.5).

*Needs:* §1.1; PressureLawsAndTaggedPackets §§1.5, 2.1, 2.2 and 2.5; PressureLawsAndTaggedPacketsPartIV §§1.1, 2.2, 5.10 and 5.11; ActivationOfProjectedProductsPartII §1.2; InterpolationAtRetainedPlaces §2.7; SimultaneousArithmeticRealization 2.9.

Locators: OAI26lib Amb/Marina/Anechoic.lean (anechoic). Counterpart: M2 Section 15.2.2 "Testing linear forms on the digits of sections" (p. 414) gets the aperture condition (Definition 8.13, p. 173) from the projections onto sectors of Section 8.3 (p. 184).

*Status:* T2.

**Checks.**
- *The ceiling of e^w.* For w = 1, one stop [−1, 1], I a point and K = ℚ: A has side(1) = 3 points, ent_c(x) = (1/√2)·log 3 ≈ 0.776836 ≥ w·taper ≈ 0.707107. The floor ⌊e^w⌋ = 2 in place of side(w) would give (1/√2)·log 2 ≈ 0.490129 < 0.707107: the ceiling is needed.
- *Negative widths.* For w < 0, side(w) = 1, A is a point, ent_c(x) = 0 ≥ w·taper; Focus holds with x = 0, since |0| ≤ e^w.

### 1.5 Comparing two focused signals

Assume Laws for the theater's setup of z (PressureLawsAndTaggedPackets §2.5). Decks mk(c, 0, x), their independent sums, their entropy and rank are those of PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2.

**Statement.**

(a) For w ≥ 0, Focus(s, w, c, x) and Focus(s, w, d, y), the sum of the decks of x and y on c × d has entropy ≤ (w + 3)·taper(s, I).

(b) Under the same hypotheses, alarmFee(X, v, c, x) ≤ alarmFee(X, v, d, y) + scanTime·((w + 3)·taper(s, I) − ent_d(y)).

Route (T1 given cited).
- (a) The entropy of a tuple is at most the sum of the entropies of its coordinates (PressureLawsAndTaggedPacketsPartIV §1.1(f)). The j-th coordinate of the sum signal has type s(j) on the product rig (ActivationOfProjectedProductsPartII §1.2(b)–(c)), so its entropy is at most mass(s(j))·log #range (ActivationOfProjectedProductsPartII §1.3(d)). Its entries are at most 2e^w ≤ e^(w+1) in absolute value, and InterpolationAtRetainedPlaces §2.7(b) at u = w + 1 ≥ 0 gives log #range ≤ #(I × Arch K)·(w + 3). Sum over j.
- (b) The rank of mk(c, 0, x) at (p, v) under klaxon(X, v, scanTime, id) is alarmFee(X, v, c, x). The decks are full at starts 0, the klaxon at the identity is additive and bounded by scanTime ≥ 0 (1.1(a), (c)), and data processing (PressureLawsAndTaggedPacketsPartV §1.2(c)) gives alarmFee(X, v, c, x) ≤ alarmFee(X, v, d, y) + scanTime·(ent(y + x) − ent(y)); then (a).

*Needs:* §1.1; PressureLawsAndTaggedPackets §2.5; PressureLawsAndTaggedPacketsPartIV §1.1; PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2; ActivationOfProjectedProductsPartII §§1.2 and 1.3; InterpolationAtRetainedPlaces §2.7.

Locators: OAI26lib Amb/Marina/Crosstalk.lean (scanTime_nonneg, taper_nonneg, overlap, klaxon_rank, compare_fee).

*Status:* T1 given cited.

**Checks.**
- *The box count.* For w = 0 and one coordinate, x and y take values in {−1, 0, 1} and their sums in {−2, …, 2}: log 5 ≈ 1.609438 ≤ 3 = (w + 3) per unit of mass and coordinate, and the entries satisfy |2| ≤ e^(w+1) ≈ 2.718282.

### 1.6 The sounding

**Definition.** *Sounding* (under WAPI) is the proposition: for every scenery z whose theater's setup has Laws, every estate of its desk kit, all finite T and I, stops s on T, w ≥ 0, every stage door c and x with Focus(s, w, c, x), every prime p, A ∈ Port(p), land X on I at A with Fl ≤ X, and every v : K → ℂ_p,

    alarmFee(X, v, c, x) ≤ stopMass(s)·charge(X, O^I, v) + scanTime·8·taper(s, I),
    alarmFee(Fl, v, c, x) ≤ alarmFee(X, v, c, x) + stopMass(s)·charge(Fl, X ⊓ O^I, v) + scanTime·((w + 8)·taper(s, I) − ent_c(x)).

**Statement.**

(a) Under Laws for the theater's setup, if Fl ≤ X and each a ↦ x(a)(j) is baffled by s(j) at v: alarmFee(X, v, c, x) ≤ stopMass(s)·charge(X, O^I, v), and alarmFee(Fl, v, c, x) ≤ alarmFee(X, v, c, x) + stopMass(s)·charge(Fl, X ⊓ O^I, v).

(b) Sounding holds under WAPI.

(c) (a) holds for every scenery whose theater's setup has Probing and whose flow satisfies the flow laws.

Route.
- (a) (T2). For each j, the scan of x(·)(j) at the full panel quay(O^I, v) is paid at 0 from the test 0: an attested world hears the pane dual of the full panel, the pane floor, at the fit scanTime of horn(v) (1.1(b), (e); InterpolationAtRetainedPlaces §5.16(a)). 1.3(b) from quay(X, v) up to quay(O^I, v) costs mass(s(j))·charge(X, O^I, v), the flat lattices having the lengths of the lattices of X and O^I at each chip; from quay(Fl, v) up to quay(X, v) it costs mass(s(j))·charge(Fl, X ⊓ O^I, v). The payment rules of 1.1(d) sum over j, and rate(0) = 0.
- (b) (T1 given (a), 1.4 and 1.5). Take (d, y) from 1.4 for the given estate and w. First inequality: 1.5(b) for (x, y), (a) for y, and (w + 3)·taper − ent_d(y) ≤ 3·taper ≤ 8·taper, as ent_d(y) ≥ w·taper, taper ≥ 0 and scanTime ≥ 0. Second: 1.5(b) at Fl for (x, y), (a) for y, and 1.5(b) at X for (y, x) give alarmFee(Fl, x) ≤ alarmFee(X, x) + stopMass·charge(Fl, X ⊓ O^I) + scanTime·(2(w + 3)·taper − ent(y) − ent(x)); scanTime·ent(y) ≥ scanTime·w·taper bounds the last term by scanTime·((w + 6)·taper − ent(x)) ≤ scanTime·((w + 8)·taper − ent(x)).
- (c) (T1 given cited). The route of (a) uses 1.3(b), which needs the flow laws and Probing, the attesting world of Probing and the payment rules of 1.1(d); Laws contains Probing and Grading, and Grading contains the flow laws (PressureLawsAndTaggedPackets §§2.2, 2.3 and 2.5).

*Needs:* §§1.1, 1.3, 1.4 and 1.5; PressureLawsAndTaggedPackets §§2.1, 2.2, 2.3 and 2.5; PressureLawsAndTaggedPacketsPartIV §2.2; RestrictionSpacesOfStationsPartIV §1.1; RestrictionSpacesOfStationsPartV §§1.1 and 1.2; InterpolationAtRetainedPlaces §5.16.

Locators: OAI26lib Amb/Marina/Sounding.lean (Sounding); Amb/Marina/Quayside.lean (quayside); Amb/Marina/Soundings.lean (sounding).

*Status:* definition; (a) T2; (b) T1 given (a); (c) T1 given cited.

**Checks.**
- *The integral land is free.* At X = O^I, charge(O^I, O^I, v) = 0, so (a) gives alarmFee(O^I, v, c, x) ≤ 0 for a baffled x, and the fee is ≥ 0 (costs are ≥ 0 under the flow laws, PressureLawsAndTaggedPackets §1.8): it is 0.
- *The slack of the constants.* At w = 0 with ent_d(y) = w·taper = 0, the first bound of (b) needs 3·taper and the second 6·taper; the constants 8 leave room 5·taper and 2·taper.
- *The floor against itself.* At X = Fl, charge(Fl, Fl ⊓ O^I, v) = charge(Fl, Fl, v) = 0 (Fl ≤ O^I), and the second inequality of the sounding reads 0 ≤ scanTime·((w + 8)·taper − ent_c(x)); it holds because Focus bounds ent_c(x) by (w + 2)·taper (the box count of InterpolationAtRetainedPlaces §2.7(b) at u = w with the capacity of ActivationOfProjectedProductsPartII §1.3(d)).

### Examples

The taper of one interval stop (1.1); the slab of the band (1, 2) cut by the cone of [−1, 1], of measure ≈ 0.353553 (1.2); the fresh chamber of width 1 with three values per coordinate (1.4); the box {−2, …, 2} of two sums (1.5); the integral land, at which a baffled alarm is free (1.6).

### Dependencies

1.1 needs PressureLawsAndTaggedPackets §§1.1, 1.5, 1.6, 1.7, 1.8 and 2.2, PressureLawsAndTaggedPacketsPartIII §3.7, PressureLawsAndTaggedPacketsPartIV §§1.1 and 5.10, ActivationOfProjectedProductsPartII §1.2, RestrictionSpacesOfStationsPartIV §§1.1 and 2.9, RestrictionSpacesOfStationsPartV §§1.1 and 1.2, InterpolationAtRetainedPlaces §5.16, InterpolationAtRetainedPlacesPartII §1.2 and SimultaneousArithmeticRealization 2.9. 1.2 needs PressureLawsAndTaggedPackets §§1.1 and 1.2 and PressureLawsAndTaggedPacketsPartIV §5.10. 1.3 needs 1.1, 1.2, PressureLawsAndTaggedPackets §§1.5, 1.6, 1.8 and 2.2, PressureLawsAndTaggedPacketsPartIII §3.7, PressureLawsAndTaggedPacketsPartIV §§1.1 and 5.10, RestrictionSpacesOfStationsPartIV §1.1, RestrictionSpacesOfStationsPartV §1.1 and InterpolationAtRetainedPlaces §5.16. 1.4 needs 1.1, PressureLawsAndTaggedPackets §§1.5, 2.1, 2.2 and 2.5, PressureLawsAndTaggedPacketsPartIV §§1.1, 2.2, 5.10 and 5.11, ActivationOfProjectedProductsPartII §1.2, InterpolationAtRetainedPlaces §2.7 and SimultaneousArithmeticRealization 2.9. 1.5 needs 1.1, PressureLawsAndTaggedPackets §2.5, PressureLawsAndTaggedPacketsPartIV §1.1, PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2, ActivationOfProjectedProductsPartII §§1.2 and 1.3 and InterpolationAtRetainedPlaces §2.7. 1.6 needs 1.1, 1.3, 1.4, 1.5, PressureLawsAndTaggedPackets §§2.1, 2.2, 2.3 and 2.5, PressureLawsAndTaggedPacketsPartIV §2.2, RestrictionSpacesOfStationsPartIV §1.1, RestrictionSpacesOfStationsPartV §§1.1 and 1.2 and InterpolationAtRetainedPlaces §5.16.

## Layer 2: commands of a production

A production carries namings of its registers and commands at its places (GlobalAndLocalRegisters §3.10). This layer reads a command at a bundle as a test at each embedding (its *earshot*), weighs the costs of these tests over the embeddings (the *fee*), and builds the commands of an alarm (*sirens*), with their delays, relays and the trials that see them. Crates of high enough depth make the alarm of a focused signal read the whole signal, and the sounding becomes a bound of the fee of a siren by the tonnage of a land.

Throughout the layer P is a production (InterpolationAtRetainedPlacesPartII §1.3) whose frame has depth D, over the scenery z of Layer 1; R is a shape with a naming r (GlobalAndLocalRegisters §3.10), x ∈ Ore(R) is a bundle with floor context floor(x), call(x) and hear(x, f) = f∘call(x) (InterpolationAtRetainedPlacesPartIII §5.20(b)), t, u are commands for r and v : K → ℂ_p.

### 2.7 Earshot, fee, bonus

**Definitions.** earshot(x, t, v) is 0 if p is not a prime of P; otherwise it is the test t(emb v) shifted by D, retimed by u ↦ n·u and pulled back along code_r∘call(x), where emb v is the place of P at v. For a function a on the embeddings v : K → ℂ_p, dialFee(p, a) = Σ_v wt_K·a(v)/Z, Z > 0 the unit of the stage (SimultaneousArithmeticRealization §2.9); fee(x, p, t) = dialFee(p, v ↦ rate_(floor x, v)(earshot(x, t, v))). Bonus(x, p, t, u) means that earshot(x, t, v) pays earshot(x, u, v) at 0 (1.1(d)) for every v.

**Statement.**

(a) earshot(x, t + u, v) = earshot(x, t, v) + earshot(x, u, v); dialFee(p, ·) is monotone and additive.

(b) For p a prime of P, x plain (InterpolationAtRetainedPlacesPartIII §5.22(a)) and a good world w (GlobalAndLocalRegisters §2.6): meter(p, x, t)(w) = fee(x, p, t) (GlobalAndLocalRegisters §3.10(b)).

(c) Bonus(x, p, t, u) gives fee(x, p, t + u) ≤ fee(x, p, t).

Route.
- (a) (T1). Cases on p; shifts, retimings and pull-backs are additive on tests; wt_K > 0 and Z > 0.
- (b) (T2, the library's steps). The places of the group of p are the images of emb; at a plain bundle and a good world the fresh price of the beam at emb v is rate(earshot(x, t, v))/Z.
- (c) (T1). (a), and the payment of earshot(x, u, v) by earshot(x, t, v) at the spectator 0, which gives rate(earshot(t) + earshot(u)) ≤ rate(earshot(t)); dialFee is monotone.

*Needs:* §1.1; PressureLawsAndTaggedPackets §1.6; PressureLawsAndTaggedPacketsPartIV §1.1; GlobalAndLocalRegisters §§2.6, 3.9 and 3.10; SimultaneousArithmeticRealization 2.9; InterpolationAtRetainedPlacesPartII §1.3; InterpolationAtRetainedPlacesPartIII §5.20; InterpolationAtRetainedPlacesPartIII §5.22.

Locators: OAI26lib Amb/Marina/DialPrice.lean; Amb/Tide/Tonnage.lean (dial_add).

*Status:* definitions; (a) T1; (b) T2; (c) T1.

**Checks.**
- *Primes outside P.* If p is not a prime of P, every earshot is 0; when the flow of the theater's setup satisfies the flow laws, fee(x, p, t) = 0 for every command, since rate(0) = 0 under them (PressureLawsAndTaggedPackets §1.8), and without them the fee is dialFee(p, v ↦ rate(0)), a constant that nothing fixes. Bonus(x, p, t, u) holds for all t and u with no law, since earshot(x, t, v) + y + earshot(x, u, v) and earshot(x, t, v) + y are then the same test y.
- *The weights.* For K of degree 2 and a constant a(v) = 1, dialFee(p, a) = 2·(1/2)·1/Z = 1/Z.

### 2.8 Sirens, relays, trials

Let the theater's setup of P have Laws, A ∈ Port(p), f an additive map from the group of the naming r to T → tapes on I (a *band reading*), and X a land on I at A.

**Definitions and statement.**

(a) siren(A, f, X) is the command for r equal at a place (q, v) to klaxon(X, v, 0, f) if q = p, and to 0 otherwise; it is valid (GlobalAndLocalRegisters §3.10(b)) if P is inked (InterpolationAtRetainedPlacesPartII §1.5(a)). broadcast(x, f) = f∘code_r∘call(x). For p a prime of P: earshot(x, siren(A, f, X), v) = klaxon(X, v, scanTime, broadcast(x, f)); fee(x, p, siren(A, f, X)) = dialFee(p, v ↦ alarmFee(X, v, floor x, broadcast(x, f))); and earshot(x, tap(r, g), v) is the exact read at depth scanTime of hear(x, g).

(b) delay(t, a)(v) = t(v) shifted by −a. Let p be a prime of P, d a pulse at A (a natural at each chip, RestrictionSpacesOfStationsPartV §1.5), a·n ≥ 0 and Fl ≤ X. If a·n·b(cell c) ≤ d(c)·μ(c) at every chip c, then Bonus(x, p, delay(siren(A, f, X), a), siren(A, f, time(d)^*X)); if d(c)·μ(c) ≤ a·n·a(cell c) at every chip c, then Bonus(x, p, siren(A, f, time(d)^*X), delay(siren(A, f, X), a)). Here a(cell c) < b(cell c) are the endpoints of the cell of c, μ(c) the mesh of its prism, and time(d) the pen of RestrictionSpacesOfStationsPartV §2.7.

(c) Relay(g, a, b), for an arrow g : R → S and commands a for r and b for a naming s of S, means: at every place, a pulled back along code_r equals b pulled back along code_s∘(w ↦ g∘w). Relay is reflexive and composes; stereo(a, 0) relays to a along the first projection and stereo(0, b) to b along the second (GlobalAndLocalRegisters §3.10(b)); and for p a prime of P and Relay(g, a, b), earshot(x, a, v) is b(emb v) shifted by D, retimed by n and pulled back along code_s∘hear(x, g).

(d) A *trial* D of (A, x, T) consists of a chip c; a world w and a test t at p on Ω_floor(x), w attesting t at c.v; a *hue* Ω_floor(x) → R_c, the local ring of the prism of c, lying in the coefficient module coef(scanTime, w) of the ray of horn(c.v) at the cell of c (InterpolationAtRetainedPlaces §5.16); and a seat in T. D *sees* a command a if every read of earshot(x, a, c.v) lies in t; D sees a + b exactly when it sees a and b. For y : Ω_floor(x) → (T → vectors of O_K^I), val_D(y) is the blend by the hue of ω ↦ y(ω)(seat) (InterpolationAtRetainedPlaces §5.16(b)), a vector at c (RestrictionSpacesOfStationsPartV §1.2). audibleTapes(x, g, f)(ω)(j) is the vector whose coordinates are the tape f(code_s(hear(x, g)(ω)))(j).

(e) Let p be a prime of P, Fl ≤ X and Relay(g, a, siren(A, f, X)). Every trial that sees a has val_D(audibleTapes(x, g, f)) ∈ X at its chip; and if every trial that sees b has this, then Bonus(x, p, b, a).

Route (T2, the library's steps).
- (a) The siren at emb(v) is the klaxon at depth 0, carried to depth scanTime by the shift, the retiming and the pull-back (1.1(c)); klaxons are additive and bounded, and qualified for an inked book.
- (b) The delayed earshot is the klaxon at depth scanTime − a·n. Reads at X and at time(d)^*X compare by the played-ray inequalities of InterpolationAtRetainedPlaces §5.16(d) at every chip, and Checks (1.1(d)) turns the comparison into a payment.
- (c) The pull-back laws of tests.
- (e) A world seeing the relayed siren hears the pane dual of quay(X, c.v), so the blend by a coefficient row lands in X (InterpolationAtRetainedPlaces §5.16(a)); conversely, worlds attesting the earshots of b are trials, and Checks frees the payment.

*Needs:* §§1.1 and 2.7; PressureLawsAndTaggedPackets §§1.5, 1.6, 2.2 and 2.5; PressureLawsAndTaggedPacketsPartIV §1.1; GlobalAndLocalRegisters §3.10; RestrictionSpacesOfStationsPartV §§1.1, 1.2, 1.5 and 2.7; InterpolationAtRetainedPlaces §5.16; InterpolationAtRetainedPlacesPartII §1.5; InterpolationAtRetainedPlacesPartIII §5.20.

Locators: OAI26lib Amb/Tide/Siren.lean, Amb/Tide/Delay.lean, Amb/Tide/Cleat.lean; Amb/Radio/Relay.lean, Amb/Radio/Reception.lean. Counterpart: M2 Section 8.7 "Shifting the observation depths of a family of signals" (p. 219).

*Status:* definitions; (a)–(c), (e) T2.

**Checks.**
- *No delay.* delay(t, 0) = t. At a = 0 and d = 0, time(0) is the identity pen (RestrictionSpacesOfStationsPartV §2.7) and both inequalities of (b) hold (0 ≤ 0), so (b) gives the trivial bonuses of the siren against itself.
- *The relay of the identity.* Relay(id, a, a) holds for every command a, and Relay(g, stereo(a, 0), ·) composed with the first projection returns a.

### 2.9 Crates clear a focused alarm

**Scanner and payment inputs.** Let F and K be number fields, S a scene, G a setup over (F, S), c a context of its flow, p a prime and v : F → ℂ_p. The test order is that of PressureLawsAndTaggedPackets §1.6, and payment is that of 1.1(d). Under the flow laws, the three payment rules hold: enlargement of the paying test, smaller paid tests, and sums of free payments over finite families (1.1(d)); no sign of r is assumed. Let Π be a prism at (ν, J) with ν : K → ℂ_p and J ∈ ℤ, and M a scanner on a mesh at p with frame E, digit bound k ∈ ℕ and pane depths d_i ∈ ℕ (RestrictionSpacesOfStationsPartV §1.1; the scanners of the route of PressureLawsAndTaggedPacketsPartIV §3.7, its step 2). For a finite type I₀ and n ∈ ℕ, pad_M(n) is the scanner panel whose module at the cell i is the floor of the pane (n, d_i), and digit_n(x) is the coordinatewise reduction of x modulo p^n. *Digit input:* if G has Probing, its flow satisfies the flow laws, h ≥ 0, M fits at h (b_i·h ≤ d_i·μ_Π at every cell i), n ≤ k and x : Ω_c → ℤ^I₀, then the scan by M of x at depth h at pad_M(n) pays the exact read of digit_n∘x at depth h at 0.

**Statement.**

(a) quay(crates_j, v) is the pad of depth j of horn(v).

In (b) and (c) assume Laws for the theater's setup, j ∈ ℕ, j ≤ k_A and w + 2 ≤ j·log p.

(b) For Focus(s, w, c, x) and every map g : Ω_c → α, klaxon(crates_j, v, scanTime, x) pays the exact read of g at depth scanTime at 0.

(c) For p a prime of P and Focus(stops, w, floor x, broadcast(x, f)): Bonus(x, p, siren(A, f, crates_j), tap(r, id)).

Route.
- *Inputs* (T2). The pad scan gives the coordinate hits; the digit rule of a sound world (PressureLawsAndTaggedPackets §2.2, its last clause) makes their residue reads free; their sum determines the residue vector; the payment rules come from the monotonicity of the cost, the spectator in Pays and induction over a finite sum.
- (a) (T2). The trace of crates_j at the chip (v, i) is the lanes of the crate C(j, 8·beat(c)) (RestrictionSpacesOfStationsPartV §1.2), whose flat lattice is the floor of the pane (j, 8·beat(c)) of horn(v).
- (b) (T2). By (a) and the digit input, with the fit scanTime of horn(v), scanTime ≥ 0 and j ≤ k_A, each seat's digit read at depth scanTime is free. A payment persists when its test is enlarged, which moves it to the whole alarm; free payments add, which sums the reads; and a payment covers any smaller read. The exact read of g lies below the sum of the digit reads: two points with the same digits have coordinate differences δ with |δ| ≤ 2e^w < e^(w+2) ≤ e^(j·log p) = p^j (as e² > 2), so their tapes agree (InterpolationAtRetainedPlaces §2.7(a)), and x is injective.
- (c) (T1 given (b)). (b) at every v with 2.8(a), for g = hear(x, id).

*Needs:* §§1.1, 2.7 and 2.8; PressureLawsAndTaggedPackets §§1.6, 1.8, 2.2 and 2.5; PressureLawsAndTaggedPacketsPartIV §1.1; RestrictionSpacesOfStationsPartIV §2.9; RestrictionSpacesOfStationsPartV §§1.1 and 1.2; InterpolationAtRetainedPlaces §2.7; InterpolationAtRetainedPlaces §5.16.

Locators: OAI26lib Amb/Tide/Cleat.lean; RC/Rectangle/Probe/Ray.lean (Ray, Ray.hears, Ray.hear_floor), RC/Rectangle/Probe/Scan.lean (Scanner.price), RC/Rectangle/Probe/Digit.lean, RC/Rectangle/Probe/Pays.lean (Pays.enlarge, Pays.smaller, Pays.gratis). Counterpart: M2 Section 15.1.5 "Local evaluation on Witt vector lattices" (p. 402) reads digits modulo p^l.

*Status:* the scanner and payment inputs T2; (a), (b) T2; (c) T1 given (b).

**Checks.**
- *The digits determine a focused tape.* For w = 0, p = 2 and j = 3: w + 2 = 2 ≤ 3·log 2 ≈ 2.079442, and two tapes with entries in {−1, 0, 1} differ by at most 2 < 8 = 2^3 in each coordinate, so their residues modulo 8 determine them.
- *A negative control.* For w = 1, p = 2 and j = 2 the hypothesis fails (3 > 2·log 2 ≈ 1.386294), and the entries −2 and 2, both of absolute value ≤ e, agree modulo 4: the digits do not determine the tape, so the route of (b) breaks without w + 2 ≤ j·log p.

### 2.10 Weighing a panel

For a panel F of P (InterpolationAtRetainedPlacesPartIII §5.20(a)) with voices T_F: the seats are T_F × the seats of the shard; count = #T_F; the stops are stops(i) = aperture(i.2) (InterpolationAtRetainedPlacesPartIII §4.16); laneFactor(I) = #I/#L; tonnage(X, Y) = Σ_v wt_K·charge(X, Y, v)/rent.

**Statement.**

(a) stopMass(stops) = count·audience; taper(stops, I)/E = count·laneFactor(I)/n, E the entry unit; dialFee(p, v ↦ scanTime·y) = 2·bar·y/E; dialFee(p, v ↦ stopMass(stops)·charge(X, Y, v)) = count·tonnage(X, Y).

(b) *Weighing.* Under WAPI and Laws for the theater's setup, with an estate of the desk kit, w ≥ 0, Focus(stops, w, floor x, broadcast(x, f)), p a prime of P and Fl ≤ X:

    fee(x, p, siren X) ≤ count·tonnage(X, O^I) + 2·bar·(8·count·laneFactor(I)/n),
    fee(x, p, siren Fl) ≤ fee(x, p, siren X) + count·tonnage(Fl, X ⊓ O^I) + 2·bar·((w + 8)·count·laneFactor(I)/n − heardEnt(x, id)).

Route.
- (a) (T1 given cited). The first identity is the sum over the product seats T_F × seats, the audience being the sum of the masses of the apertures over the seats of the shard (its definition in InterpolationAtRetainedPlacesPartIII §4.16); the second is the first with audience·par = E and #(L × Arch K) = rods, par = rods·n (InterpolationAtRetainedPlacesPartIII §4.16(a)); Σ_v wt_K = 1 and Z = E·n (SimultaneousArithmeticRealization §2.9) give the third, dialFee(p, v ↦ 2·bar·n·y) = 2·bar·n·y/(E·n); the fourth is the first with audience·rent = Z (InterpolationAtRetainedPlacesPartIII §4.16(a)).
- (b) (T1 given 1.6). 2.8(a), 1.6(b) at every v, (a), and heardEnt(x, id) = ent(broadcast(x, f))/E (InterpolationAtRetainedPlacesPartIII §5.22(a)), broadcast and call being injective; dialFee is monotone and additive (2.7(a)).

*Needs:* §§1.1, 1.6, 2.7 and 2.8; PressureLawsAndTaggedPackets §§2.1 and 2.5; PressureLawsAndTaggedPacketsPartIV §2.2; SimultaneousArithmeticRealization 2.9; InterpolationAtRetainedPlacesPartIII §4.16; InterpolationAtRetainedPlacesPartIII §5.20; InterpolationAtRetainedPlacesPartIII §5.22.

Locators: OAI26lib Amb/Tide/Tonnage.lean.

*Status:* T1 given cited.

**Checks.**
- *The dial of a constant.* For K of degree 2, dialFee(p, v ↦ scanTime·y) = 2·(1/2)·2·bar·n·y/(E·n) = 2·bar·y/E; a dial weighing each embedding by 1 instead of wt_K would give twice that.

### 2.11 Audible lots, cues, focused halyards

**Statement.**

(a) delta = pr₁ − pr₂ on R × R; diffSong(a) = code_r(first components of a) − code_r(second components of a); Audible(x, r) means that two points of the floor of x × x with the same heard difference have the same diffSong of their calls. On a run with OffBook (InterpolationAtRetainedPlacesPartII §5.28), a feed x (InterpolationAtRetainedPlacesPartIII §5.21(d)) with Audible(x, r) is clear for r (GlobalAndLocalRegisters §3.10(c)).

(b) The *line* of a panel is the group of families of songs indexed by its voices T, a song being a map from the seats of the shard to O_K^L (InterpolationAtRetainedPlacesPartIII §4.16); the panel's record and replay go between lines and labels of its shape, with record∘replay = id (InterpolationAtRetainedPlacesPartIII §5.20(a)). The *bull* of a panel is the naming (GlobalAndLocalRegisters §3.10) of the cable register Sock whose group is the maps s from paths to the line, with code(u)(a) = replay(spool_a∘u), and whose cast is the *winding*: the cast of s is the label of Sock whose spool along every path a is record(s(a)), obtained coordinatewise by applying rewind, the inverse of the isomorphism (spool_a)_a of Sock with the maps from paths to the shape (InterpolationAtRetainedPlacesPartIII §5.20(a)), to a ↦ record(s(a)). The winding is additive, and cast∘code = id because record∘replay = id. If the scenery is curtained (InterpolationAtRetainedPlacesPartIII §4.18(a)), a flyer f prints k within tix (InterpolationAtRetainedPlacesPartII §§3.17 and 5.28) and n·(span_f(a) − fold) + 4 ≤ n·width(dial) for every path a, then Audible(lot k, bull). On a run with OffBook, if f fits and prints k, lot(k) is a feed and clear for the bull.

(c) The *music* of a map s from paths to the line along a path a is its value s(a), a line; for a point u of the cable register, the music of code(u) along a is replay(spool_a∘u). halyard(a) is the band reading of the bull that sends s to the map on the seats (j, v) of the panel (2.10) whose value at (j, v) is the tape of the vector s(a)(j)(v) of O_K^L; braces(a) is the band reading of bull × bull that sends (s, s′) to the map whose value at (j, v) is the tape on L ⊔ L whose two halves are the tapes of s(a)(j)(v) and s′(a)(j)(v) (the twin coordinates). If f prints k within tix, the scenery is curtained and span_f(b) = 0 for every path b ≠ a, then Focus(stops, n·(span_f(a) − fold), floor(lot k), broadcast(lot k, halyard(a))), and likewise for braces(a) on duo(k, k).

Route.
- (a) (T2). The joint entropy of the difference is at most the heard entropy of delta, under Laws for the theater's setup, the first clause of the Score that OffBook contains (InterpolationAtRetainedPlacesPartII §5.28; SimultaneousArithmeticRealization §4.17(a)); by the image law (InterpolationAtRetainedPlacesPartIII §5.22(b)) this is the dimension of the image of zone(x × x) under pr₁ − pr₂, which lies inside zone(x), whose dimension is the capacity (GlobalAndLocalRegisters §5.13(v)); then GlobalAndLocalRegisters §3.10(iii).
- (b) The inequality is T1: for ω = n·(span(a) − fold), width(dial) = k·log 2/n gives ω + 4 ≤ k·log 2, and log(2e^(ω+1)) = ω + 1 + log 2 ≤ ω + 2 < k·log 2, as log 2 ≤ 1. The released blends (InterpolationAtRetainedPlacesPartIV §1.3(c)) bound both songs and recording identifies them modulo 2^k (T2); the cue's tape inequality is the library's.
- (c) (T2). Off the path a the released ranges vanish (span 0 < fold); injectivity, the box bound and the types come from the released blend.

*Needs:* §§1.1, 2.8 and 2.10; PressureLawsAndTaggedPacketsPartIV §1.1; GlobalAndLocalRegisters §§3.10 and 5.13; SimultaneousArithmeticRealization 4.17; InterpolationAtRetainedPlacesPartII §3.17; InterpolationAtRetainedPlacesPartII §5.28; InterpolationAtRetainedPlacesPartIII §4.16; InterpolationAtRetainedPlacesPartIII §4.18; InterpolationAtRetainedPlacesPartIII §5.20; InterpolationAtRetainedPlacesPartIII §5.21; InterpolationAtRetainedPlacesPartIII §5.22; InterpolationAtRetainedPlacesPartIV §1.3.

Locators: OAI26lib Amb/Marina/Humming.lean; Amb/Tide/Bullhorn.lean; Amb/Tide/Rigging.lean.

*Status:* (a) T2; (b) T1 for the inequality, T2 for the rest; (c) T2.

**Checks.**
- *The margin of the width.* For ω = 0 and k = 6: 4 ≤ 6·log 2 ≈ 4.158883, and log(2e) = 1 + log 2 ≈ 1.693147 < 4.158883, so the songs of two points, of absolute value at most 2e^(ω+1), are determined modulo 2^6.

### Examples

A production outside whose primes every fee vanishes (2.7); the undelayed siren (2.8); the digits modulo 8 of a tape of width 0, against the digits modulo 4 of a tape of width 1 (2.9); the dial of a constant over a quadratic field (2.10); the width margin at k = 6 (2.11).

### Dependencies

2.7 needs 1.1, PressureLawsAndTaggedPackets §1.6, PressureLawsAndTaggedPacketsPartIV §1.1, GlobalAndLocalRegisters §§2.6, 3.9 and 3.10, SimultaneousArithmeticRealization 2.9, InterpolationAtRetainedPlacesPartII §1.3, InterpolationAtRetainedPlacesPartIII §5.20 and InterpolationAtRetainedPlacesPartIII §5.22. 2.8 needs 1.1, 2.7, PressureLawsAndTaggedPackets §§1.5, 1.6, 2.2 and 2.5, PressureLawsAndTaggedPacketsPartIV §1.1, GlobalAndLocalRegisters §3.10, RestrictionSpacesOfStationsPartV §§1.1, 1.2, 1.5 and 2.7, InterpolationAtRetainedPlaces §5.16, InterpolationAtRetainedPlacesPartII §1.5 and InterpolationAtRetainedPlacesPartIII §5.20. 2.9 needs 1.1, 2.7, 2.8, PressureLawsAndTaggedPackets §§1.6, 1.8, 2.2 and 2.5, PressureLawsAndTaggedPacketsPartIV §1.1, RestrictionSpacesOfStationsPartIV §2.9, RestrictionSpacesOfStationsPartV §§1.1 and 1.2, InterpolationAtRetainedPlaces §2.7 and InterpolationAtRetainedPlaces §5.16. 2.10 needs 1.1, 1.6, 2.7, 2.8, PressureLawsAndTaggedPackets §§2.1 and 2.5, PressureLawsAndTaggedPacketsPartIV §2.2, SimultaneousArithmeticRealization 2.9, InterpolationAtRetainedPlacesPartIII §4.16, InterpolationAtRetainedPlacesPartIII §5.20 and InterpolationAtRetainedPlacesPartIII §5.22. 2.11 needs 1.1, 2.8, 2.10, PressureLawsAndTaggedPacketsPartIV §1.1, GlobalAndLocalRegisters §§3.10 and 5.13, SimultaneousArithmeticRealization 4.17, InterpolationAtRetainedPlacesPartII §3.17, InterpolationAtRetainedPlacesPartII §5.28, InterpolationAtRetainedPlacesPartIII §4.16, InterpolationAtRetainedPlacesPartIII §4.18, InterpolationAtRetainedPlacesPartIII §5.20, InterpolationAtRetainedPlacesPartIII §5.21, InterpolationAtRetainedPlacesPartIII §5.22 and InterpolationAtRetainedPlacesPartIV §1.3.

## Layer 3: locks and rafts on a run

On a run the commands of Layer 2 act on the hot category of its yield: the mute of a command (GlobalAndLocalRegisters §5.14) is the hot zone that the command keeps, and its colength is the metered price. A *lock* is the mute of a siren. This layer computes the dimension of a lock from the sounding, proves that crates of high depth lock nothing, builds the sails and masts of the cable register from the cube keys, and transports the locks of the masts to the fleet, where they become the *rafts* of the fair boat.

Throughout the layer z is a run. OffBook (InterpolationAtRetainedPlacesPartII §5.28) is assumed in 3.13(a)–(b), in the last clause of 3.14(a), in 3.14(b) and in 3.15–3.16; 3.13(c) does not require it.

### 3.12 Cues, floods, mutes, meters

**Definitions.** Cued(x, r) means that x is a feed (InterpolationAtRetainedPlacesPartIII §5.21(d)) and clear for r (GlobalAndLocalRegisters §3.10(c)). For a label p, flood(p, x) = red₂(p, zone x), the reduction of the zone of x at p (GlobalAndLocalRegisters §5.13(v), RestrictionSpacesOfStations §5.18); mute(p, x, t) is the mute of the yield of the run at the label of p (GlobalAndLocalRegisters §5.14(ii)); meter(p, x, t) = ★fee(x, p, t) and Bonus(p, x, t, u) = ★Bonus(x, p, t, u), the transfers of 2.7 (HyperfiniteLengthCategories §2.5).

**Statement.**

(a) The definitions above.

(b) For Cued(x, r) and valid t, u: mute(p, x, t) ≤ flood(p, x); mute(p, x, t + u) = mute(p, x, t) ⊓ mute(p, x, u); mute(p, x, tap(r, f)) = ker(flood(p, x), f); flood(p, combine(x, y)) = flood(p, x) × flood(p, y) for feeds x, y; and cued pools combine.

(c) Under these hypotheses and p in the menu: val(dim flood(p, x) − dim mute(p, x, t)) ≈ meter(p, x, t).

(d) Under these hypotheses, p in the menu and Bonus(p, x, t, u): mute(p, x, t) ≤ mute(p, x, u).

Route (T1 given cited).
- (b) GlobalAndLocalRegisters §5.14(iii), (v), (ix) and (vi), with the zone of a product (GlobalAndLocalRegisters §5.13(v)) and the product law of reductions (RestrictionSpacesOfStations §5.18).
- (c) GlobalAndLocalRegisters §5.14(iv), with 2.7(b) transferred at good worlds, which applies because a feed is bare, internally (InterpolationAtRetainedPlacesPartIII §5.22(b)); the meter is a bounded reader (GlobalAndLocalRegisters §3.10(ii)), whose value at every good world gives its evaluation up to ≈ (InterpolationAtRetainedPlacesPartIII §5.22(b)).
- (d) 2.7(c) gives meter(t + u) ≤ meter(t). By (c), val dim mute(t) ≲ val dim mute(t + u), so dim mute(t) ≤ dim mute(t + u) in R_G (HyperfiniteLengthCategoriesPartII §2.6). As mute(t + u) = mute(t) ⊓ mute(u) ≤ mute(t), the two are equal (HyperfiniteLengthCategoriesPartIII §2.7(b)), so mute(t) ≤ mute(u).

*Needs:* §2.7; GlobalAndLocalRegisters §§3.10, 5.13 and 5.14; RestrictionSpacesOfStations §5.18; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartIII 2.7; InterpolationAtRetainedPlacesPartIII §5.21; InterpolationAtRetainedPlacesPartIII §5.22.

Locators: OAI26lib Amb/Marina/Mayday.lean.

*Status:* definitions; T1 given cited.

**Checks.**
- *The zero command.* mute(p, x, 0) = flood(p, x) (GlobalAndLocalRegisters §5.14(viii)) and meter(p, x, 0) ≈ 0, so (c) at t = 0 reads val 0 ≈ 0. Bonus(p, x, t, 0) always holds, and (d) then gives mute(t) ≤ mute(0) = flood, as (b) does.

### 3.13 Locks

For a hyperfinite I, a *lineup* on r is ★ of a band reading on the seats of the panel; Focus(x, f, w) = ★Focus(stops, w, floor x, broadcast(x, f)); siren(f, X) = ★siren(A_p, f, X), A_p the run's atlas at p (RestrictionSpacesOfStationsPartV §1.1); and lock(x, f, X) = mute(p, x, siren(f, X)), the hot zone kept by the alarm of the land X.

**Statement.**

(a) siren(f, X) is valid; for Cued(x, r) the lock is legal in (p, X) (HyperfiniteLengthCategories §4.9) and lies in flood(p, x).

(b) If p is in the menu, Cued(x, r), Focus(x, f, w), j ∈ ℕˢ, j ≤ K_p and w + 2 ≤ n·fare(p, j) (RestrictionSpacesOfStationsPartII §1.2): lock(x, f, crates_j) = ⊥.

(c) Under WAPI with provisions (InterpolationAtRetainedPlacesPartII §2.15), w ≥ 0, Focus(x, f, w), p in the menu and Fl ≤ X:

    meter(siren X) ≤ strings·vol(X, O^I) + 2·bar·(8·strings·multiple(I)/n),
    meter(siren Fl) ≤ meter(siren X) + strings·vol(Fl, X ⊓ O^I) + 2·bar·((w + 8)·strings·multiple(I)/n − heard(x, id)).

Route.
- (a) (T1). P is inked (InterpolationAtRetainedPlacesPartII §5.28), so the siren is valid by 2.8(a); legality is GlobalAndLocalRegisters §5.14(ii), composed with the siren family, which is internal in (p, X), being ★ of the ordinary siren at the internally chosen atlas A_p, and so legal (HyperfiniteLengthCategories §§4.9(d) and 4.10(b)); the inclusion is 3.12(b).
- (b) (T1 given cited). n·fare(p, j) = j·log p (RestrictionSpacesOfStationsPartII §1.2). 2.9(c), transferred, with Laws for the theater's setup from the Score that OffBook contains (InterpolationAtRetainedPlacesPartII §5.28; SimultaneousArithmeticRealization §4.17(a)), gives Bonus(siren(crates_j), tap(r, id)); 3.12(d) and (b) give lock ≤ mute(tap(r, id)) = ker(flood, id) = ⊥.
- (c) (T1 given 2.10). 2.10(b), transferred, with the estate of the provisions' house and Laws for the theater's setup from the Score in the ★Privileges that the provisions give (InterpolationAtRetainedPlacesPartII §§2.13 and 2.15; SimultaneousArithmeticRealization §4.17(a)); count = strings, laneFactor = multiple, and vol is the transferred tonnage (RestrictionSpacesOfStationsPartV §1.6(i)).

*Needs:* §§2.8, 2.9, 2.10 and 3.12; PressureLawsAndTaggedPackets §2.1; PressureLawsAndTaggedPacketsPartIII §3.7; GlobalAndLocalRegisters §5.14; RestrictionSpacesOfStationsPartV §§1.1, 1.2 and 1.6; RestrictionSpacesOfStationsPartII §1.2; SimultaneousArithmeticRealization 4.17; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategories 4.10; InterpolationAtRetainedPlacesPartII §2.13; InterpolationAtRetainedPlacesPartII §2.15; InterpolationAtRetainedPlacesPartII §5.28.

Locators: OAI26lib Amb/Tide/Floodgate.lean (siren, lock, valid_siren, lock_legal, lock_le, lock_digit, lock_meter).

*Status:* definitions; (a) T1; (b) T1 given cited; (c) T1 given 2.10.

**Checks.**
- *The digit condition.* For p = 2, j = 3 and w = 0, at every precision n: n·fare(2, 3) = 3·log 2 ≈ 2.079442 ≥ 2 = w + 2, so (b) applies; at j = 2, 2·log 2 ≈ 1.386294 < 2 and it does not.

### 3.14 Laden pools and the weight of a lock

Let I be hyperfinite in the statements on floods and locks; the definition of Laden and the assertion on heard entropy need no finiteness. rangeLog(x) = n·(x − fold). Laden(x, f) means: Cued(x, r), Focus(x, f, rangeLog(master)), multiple(I) moderate, and dim zone(x) = unit·res(multiple I)·res(master), master = bar² (InterpolationAtRetainedPlacesPartII §5.28).

**Statement.** Let Laden(x, f) and p be in the menu.

(a) heard(x, id) ≈ strings·multiple(I)·master; val dim flood(p, x) ≈ strings·vol(Fl, O^I); and lock(x, f, Fl) = ⊥.

(b) Under WAPI with provisions: val dim lock(x, f, X) ≈ strings·vol(Fl, X ⊓ O^I) for every land X with Fl ≤ X, and lock(x, f, O^I) = flood(p, x).

Route (T2: the comparisons of scales are the library's).
- (a) The image law (InterpolationAtRetainedPlacesPartIII §5.22(b)) at the identity; unit = res(strings) and res is multiplicative on moderate elements (HyperfiniteLengthCategoriesPartII §2.6). The dimension of a reduction (RestrictionSpacesOfStations §5.18(a)) and the total volume (RestrictionSpacesOfStationsPartV §1.6(h)) give the flood. Fl = crates_(K_p) (RestrictionSpacesOfStationsPartV §1.2), master ≤ fare(p, K_p) (RestrictionSpacesOfStationsPartII §1.2(d)), and rangeLog(master) + 2 ≤ n·fare(p, K_p) because n·fold ≥ 2; then 3.13(b) at j = K_p and w = rangeLog(master).
- (b) Write F = val dim flood, L(Y) = val dim lock(Y), m(Y) = meter(siren Y) and S = strings. F − L(Y) ≈ m(Y) (3.12(c)); m(Fl) ≈ F ≈ S·vol(Fl, O^I) by (a). The error terms of 3.13(c) are ≈ 0: the compared terms are 16·bar·S·multiple(I)/n ≈ 0 (bar, S and multiple(I) moderate, 1/n tiny); (rangeLog(master) + 8)/n ≈ master; and heard(x, id) ≈ S·multiple(I)·master, so (rangeLog(master) + 8)·S·multiple(I)/n − heard(x, id) ≈ 0. Further vol(Fl, O^I) = vol(Fl, X ⊓ O^I) + vol(X ⊓ O^I, O^I) and vol(X ⊓ O^I, O^I) = vol(X, O^I) (RestrictionSpacesOfStationsPartV §1.6(a)–(b)). So L(X) ≈ F − m(X) ≳ S·vol(Fl, O^I) − S·vol(X, O^I) = S·vol(Fl, X ⊓ O^I), and m(X) ≳ m(Fl) − S·vol(Fl, X ⊓ O^I) gives L(X) ≲ S·vol(Fl, X ⊓ O^I). At O^I the lock lies in the flood with L ≈ F, so the two are equal (HyperfiniteLengthCategoriesPartII §2.6, HyperfiniteLengthCategoriesPartIII §2.7(b)).

*Needs:* §§3.12 and 3.13; PressureLawsAndTaggedPackets §2.1; RestrictionSpacesOfStations §5.18; RestrictionSpacesOfStationsPartV §§1.2 and 1.6; RestrictionSpacesOfStationsPartII §1.2; HyperfiniteLengthCategoriesPartII 1.1; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartIII 2.7; InterpolationAtRetainedPlacesPartII §2.15; InterpolationAtRetainedPlacesPartII §5.28; InterpolationAtRetainedPlacesPartIII §5.22.

Locators: OAI26lib Amb/Tide/Deadweight.lean.

*Status:* T2.

**Checks.**
- *The two ends.* At X = Fl, vol(Fl, Fl ⊓ O^I) = vol(Fl, Fl) = 0 (Fl ≤ O^I), and (b) agrees with lock(x, f, Fl) = ⊥ of (a); at X = O^I, (b) gives val dim lock ≈ strings·vol(Fl, O^I) ≈ val dim flood, as (a) and the equality lock = flood say.

### 3.15 Sails, masts, the fleet

halyard and braces are ★ of 2.11(c) at the first path; sail(x) = lot(cubeKey x) (InterpolationAtRetainedPlacesPartII §5.34), mast = sail(master) and masts = combine(mast, mast). SpanIso(X, f, Y) means that the image of X under f is Y and dim Y = dim X. fleet(p) = red₂(p, axis(master)), a legal family in p: the reduction red is legal in (p, A, U) (RestrictionSpacesOfStations §5.17(a)), the zone axis(master) is legal, as every zone is (axiom (L) of HyperfiniteLengthCategoriesPartIII §2.4), and a legal function applied to a plot, here the plot p ↦ (p, axis(master)) formed by pairing, is a plot (HyperfiniteLengthCategories §§4.9(d) and 4.11(c)).

**Statement** (OffBook; Starry (InterpolationAtRetainedPlacesPartIII §5.24(b)) in (b)–(d)).

(a) For Size x (InterpolationAtRetainedPlacesPartII §5.33): Cued(sail x, bull) and Focus(sail x, halyard, rangeLog x); Focus(masts, braces, rangeLog(master)); mast and masts are cued.

(b) dim zone(sail x) = unit·res x for Size x; Laden(mast, halyard) and Laden(masts, braces).

(c) For Size x, SpanIso(flood(p, sail x), pull, red₂(p, axis x)); hence SpanIso(flood(p, mast), pull, fleet(p)) and SpanIso(flood(p, masts), pull × pull, fleet(p) × fleet(p)).

(d) red₂(p, axis x) ≤ fleet(p) for Size x.

(e) If SpanIso(X, f, Y), then f is injective on X, keeps dim U for U ≤ X, and f(x) ∈ image(U, f) exactly when x ∈ U, for x ∈ X; products of span isomorphisms are span isomorphisms.

Route.
- (a) (T2). 2.11(b)–(c) with the cube prints (InterpolationAtRetainedPlacesPartII §5.34).
- (b) (T1 given cited). The tapped axis (InterpolationAtRetainedPlacesPartIII §§5.23(b) and 5.24(e)) and Starry; multiple(L) = 1 and multiple(twin) = 2 (RestrictionSpacesOfStationsPartV §§1.6 and 2.9).
- (c) (T1 given cited). The tapped-map identity red₂(p, image(U, f)) = image(red₂(p, U), f) is InterpolationAtRetainedPlacesPartIII §5.23(b); reduction dimensions and products are RestrictionSpacesOfStations §5.18; products of floods by 3.12(b); then (e).
- (d) (T1). Starry's widening (InterpolationAtRetainedPlacesPartIII §5.24(b)) with x ≤ master.
- (e) (T1). Rank–nullity (HyperfiniteLengthCategoriesPartIII §2.7(c)) forces a zero kernel on X, and the rest follows.

*Needs:* §§2.11, 3.12, 3.13 and 3.14; PressureLawsAndTaggedPacketsPartIII §3.7; RestrictionSpacesOfStations §§5.17 and 5.18; RestrictionSpacesOfStationsPartV §§1.6 and 2.9; HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategories 4.11; HyperfiniteLengthCategoriesPartIII 2.4; HyperfiniteLengthCategoriesPartIII 2.7; InterpolationAtRetainedPlacesPartII §5.28; InterpolationAtRetainedPlacesPartII §5.33; InterpolationAtRetainedPlacesPartII §5.34; InterpolationAtRetainedPlacesPartIII §5.21; InterpolationAtRetainedPlacesPartIII §5.23; InterpolationAtRetainedPlacesPartIII §5.24.

Locators: OAI26lib Amb/Tide/Mast.lean; Amb/Tide/Anchor.lean.

*Status:* (a) T2; (b), (c) T1 given cited; (d), (e) T1.

**Checks.**
- *The identity.* SpanIso(X, id, X) holds for every zone X; a map killing a nonzero pin of X has image of smaller dimension (HyperfiniteLengthCategoriesPartIII §2.7(c)) and is no span isomorphism.

### 3.16 Rafts

raft(X) is the image of lock(mast, halyard, X) under pull, for lands X on L at p; raft₂(X) is the image of lock(masts, braces, X) under pull × pull, for grounds X (RestrictionSpacesOfStationsPartV §2.9).

**Statement** (OffBook; Starry in (b)–(d)).

(a) raft and raft₂ are legal in (p, X).

(b) raft(X) ≤ fleet(p) and raft₂(X) ≤ fleet(p) × fleet(p); raft(Fl) = ⊥ for p in the menu.

(c) Under WAPI with provisions and p in the menu: raft(O^L) = fleet(p), and val(dim raft(X)/unit) ≈ vol(Fl, X ⊓ O^L) for Fl ≤ X; likewise raft₂(O^(L ⊔ L)) = fleet(p) × fleet(p), and val(dim raft₂(X)/unit) ≈ vol(Fl, X ⊓ O^(L ⊔ L)) for grounds X ≥ Fl.

(d) If d is a pulse playing t (RestrictionSpacesOfStationsPartV §1.5), p is in the menu, Fl ≤ X and x ∈ fleet(p): ρ_t(x) ∈ raft(X) exactly when x ∈ raft(time(d)^*X), ρ_t the roll of RestrictionSpacesOfStations §2.8.

Route.
- (a) (T1). The locks lock(mast, halyard, X) and lock(masts, braces, X) are legal in (p, X) (3.13(a), mast and masts being cued by 3.15(a)); the image of a zone under an arrow is a legal function of the zone and the arrow (axiom (L) of HyperfiniteLengthCategoriesPartIII §2.4); pull and pull × pull are legal, as every arrow is (HyperfiniteLengthCategoriesPartIII §1.2(a)); and a legal function applied to a plot, here the pair of the lock and the arrow, is a plot (HyperfiniteLengthCategories §§4.9(d) and 4.11(c)).
- (b) (T1). 3.12(b), 3.15(c) and 3.14(a).
- (c) (T1 given 3.14). At the integral lands, 3.14(b) for Laden(mast, halyard) and Laden(masts, braces) (3.15(b)) gives lock(mast, halyard, O^L) = flood(p, mast) and lock(masts, braces, O^(L ⊔ L)) = flood(p, masts), whose images under pull and pull × pull are fleet(p) and fleet(p) × fleet(p) by the span isomorphisms of 3.15(c). 3.15(c) keeps dimensions; the passage from val(δ) ≈ S·w to val(δ/unit) ≈ w uses unit = res S with S moderate and ≥ 1 (T2).
- (d) (T1 given cited). RestrictionSpacesOfStationsPartV §1.5(d) gives moderate a₋, a₊ ≥ 0 with res a₋ = res a₊ = t, a₋·n·b(cell c) ≤ d(c)·μ(c) and d(c)·μ(c) ≤ a₊·n·a(cell c) at every chip c, μ(c) the mesh of its prism. Use a₋ with 2.8(b) in the forward direction and a₊ with 2.8(b) in the reverse direction. For y in the flood, ρ_(res a)(y) ∈ mute(u) exactly when y ∈ mute(wait(u, a)) (GlobalAndLocalRegisters §5.14(vii)), where wait(u, a), every u(v) shifted by −a (GlobalAndLocalRegisters §3.10(c)), is the transferred delay(u, a) of 2.8(b); 2.8(b), transferred, with Laws for the theater's setup from the Score that OffBook contains (InterpolationAtRetainedPlacesPartII §5.28; SimultaneousArithmeticRealization §4.17(a)), and 3.12(d) compare the locks both ways; the span isomorphism of the mast (3.15(c)) carries this to the fleet.

*Needs:* §§2.8, 3.12, 3.13, 3.14 and 3.15; PressureLawsAndTaggedPackets §2.1; PressureLawsAndTaggedPacketsPartIII §3.7; GlobalAndLocalRegisters §§3.10 and 5.14; RestrictionSpacesOfStations §2.8; RestrictionSpacesOfStationsPartV §§1.5, 2.7 and 2.9; SimultaneousArithmeticRealization 4.17; HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategories 4.11; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartIII 1.2; HyperfiniteLengthCategoriesPartIII 2.4; InterpolationAtRetainedPlacesPartII §2.15; InterpolationAtRetainedPlacesPartII §5.28; InterpolationAtRetainedPlacesPartIII §5.24.

Locators: OAI26lib Amb/Tide/Raft.lean; Amb/Tide/Swell.lean.

*Status:* (a), (b) T1; (c) T1 given 3.14, with the T2 step named; (d) T1 given cited.

**Checks.**
- *The floor and the integral land.* (b) and (c) agree at X = Fl: vol(Fl, Fl ⊓ O^L) = 0 and raft(Fl) = ⊥. At X = O^L, vol(Fl, O^L) ≈ 2·bar³ (RestrictionSpacesOfStationsPartV §1.6, multiple(L) = 1), so val(dim fleet(p)/unit) ≈ 2·bar³.
- *The zero pulse.* For d = 0 playing t = 0, ρ_0 is the identity and time(0)^*X = X, so (d) is the tautology x ∈ raft(X) ⟺ x ∈ raft(X).

### Examples

The zero command, whose mute is the flood (3.12); the digit condition at j = 3 and j = 2 (3.13); the two ends Fl and O^I of the weight of a lock (3.14); the identity span isomorphism (3.15); the floor and the integral land on the lanes, with val(dim fleet/unit) ≈ 2·bar³ (3.16).

### Dependencies

3.12 needs 2.7, GlobalAndLocalRegisters §§3.10, 5.13 and 5.14, RestrictionSpacesOfStations §5.18, HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategoriesPartII 2.6, HyperfiniteLengthCategoriesPartIII 2.7, InterpolationAtRetainedPlacesPartIII §5.21 and InterpolationAtRetainedPlacesPartIII §5.22. 3.13 needs 2.8, 2.9, 2.10, 3.12, PressureLawsAndTaggedPackets §2.1, PressureLawsAndTaggedPacketsPartIII §3.7, GlobalAndLocalRegisters §5.14, RestrictionSpacesOfStationsPartV §§1.1, 1.2 and 1.6, RestrictionSpacesOfStationsPartII §1.2, SimultaneousArithmeticRealization 4.17, HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategories 4.9, HyperfiniteLengthCategories 4.10, InterpolationAtRetainedPlacesPartII §2.13, InterpolationAtRetainedPlacesPartII §2.15 and InterpolationAtRetainedPlacesPartII §5.28. 3.14 needs 3.12, 3.13, PressureLawsAndTaggedPackets §2.1, RestrictionSpacesOfStations §5.18, RestrictionSpacesOfStationsPartV §§1.2 and 1.6, RestrictionSpacesOfStationsPartII §1.2, HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 2.6, HyperfiniteLengthCategoriesPartIII 2.7, InterpolationAtRetainedPlacesPartII §2.15, InterpolationAtRetainedPlacesPartII §5.28 and InterpolationAtRetainedPlacesPartIII §5.22. 3.15 needs 2.11, 3.12, 3.13, 3.14, PressureLawsAndTaggedPacketsPartIII §3.7, RestrictionSpacesOfStations §§5.17 and 5.18, RestrictionSpacesOfStationsPartV §§1.6 and 2.9, HyperfiniteLengthCategories 4.9, HyperfiniteLengthCategories 4.11, HyperfiniteLengthCategoriesPartIII 2.4, HyperfiniteLengthCategoriesPartIII 2.7, InterpolationAtRetainedPlacesPartII §5.28, InterpolationAtRetainedPlacesPartII §5.33, InterpolationAtRetainedPlacesPartII §5.34, InterpolationAtRetainedPlacesPartIII §5.21, InterpolationAtRetainedPlacesPartIII §5.23 and InterpolationAtRetainedPlacesPartIII §5.24. 3.16 needs 2.8, 3.12, 3.13, 3.14, 3.15, PressureLawsAndTaggedPackets §2.1, PressureLawsAndTaggedPacketsPartIII §3.7, GlobalAndLocalRegisters §§3.10 and 5.14, RestrictionSpacesOfStations §2.8, RestrictionSpacesOfStationsPartV §§1.5, 2.7 and 2.9, SimultaneousArithmeticRealization 4.17, HyperfiniteLengthCategories 4.9, HyperfiniteLengthCategories 4.11, HyperfiniteLengthCategoriesPartII 2.6, HyperfiniteLengthCategoriesPartIII 1.2, HyperfiniteLengthCategoriesPartIII 2.4, InterpolationAtRetainedPlacesPartII §2.15, InterpolationAtRetainedPlacesPartII §5.28 and InterpolationAtRetainedPlacesPartIII §5.24.

## Layer 4: sessions, trials and the deep filter

A pin of a flood lies in a lock exactly when the trials that see the silent commands eventually read the alarm. This layer organises the trials of all sessions into one filter on the pixels of the run's chassis, the *sonar*, along which every pin has a colour: a vector at the chip of the pixel, determined up to the floor. It proves that membership in a raft is read off the colours, that colours are additive and follow the tracks of the station's matrices, and it coarsens the sonar to the *deep filter*, which forgets dry sets of chips and along which the two letters of the stencil hold.

Throughout the layer z is a run and o a precision. OffBook is assumed in 4.18(b), in 4.19(d) after its first assertion, in 4.20(b)–(e), in the second clause of 4.21(c) and in 4.22; the first assertion of 4.19(d) needs no OffBook.

### 4.17 Sessions and access

**Definitions and statement.**

(a) A *session* b at (p, o) consists of a register R, a bundle x ∈ Pool(R) (its *load*), a naming r of R with Cued(x, r), and a pin m of R at o (HyperfiniteLengthCategoriesPartIII §2.5) with m ∈ flood(p, x). b is *silent* at a command t if its pin lies in mute(p, x, t); every session is silent at 0, and at t + u exactly when at t and at u, for valid t and u. Access(b, d, f), for an arrow f from the register of b to that of d, means: the load of b projects to the load of d along f (GlobalAndLocalRegisters §3.9(a)); f sends the pin of b to the pin of d; and for every valid command t for the naming of d some valid command a for the naming of b has Relay(f, a, t) (★2.8(c)) and b is silent at a exactly when d is silent at t.

(b) Sessions form a directed preorder: b ≤ d when d accesses b along some arrow; prod(b, d) (the product register, the combined loads, the product naming and the paired pins) lies above both.

(c) For every session d, eventually along atTop a session b accesses d.

Route (T1 given cited).
- (a) GlobalAndLocalRegisters §5.14(viii) and (v).
- (b) Access composes. prod(b, d) accesses b along the first projection: for valid t, stereo(t, 0) is valid (GlobalAndLocalRegisters §3.10(i)), relays to t (2.8(c)), and prod(b, d) is silent at it exactly when b is silent at t, as mute(stereo(t, 0)) = mute(t) × flood (GlobalAndLocalRegisters §5.14(vi) and (viii)) and the pin of d lies in its flood.
- (c) Directedness: the sessions above d form a set of atTop.

*Needs:* §§2.8 and 3.12; GlobalAndLocalRegisters §§3.9, 3.10 and 5.14; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategoriesPartIII 2.5; Mathlib `Filter.atTop`, `IsDirectedOrder`.

Locators: OAI26lib Amb/Radio/Bridgehead.lean.

*Status:* definitions; T1 given cited.

**Checks.**
- *Access to oneself.* Access(b, b, id) holds: Relay(id, t, t) (2.8(c)) and silence at t is silence at t; so ≤ is reflexive.

### 4.18 Trials seen through silent commands

specimen(p, x) = ★(the trials of (A_p, x, the seats of the panel)) (2.8(d)); cell(D) is the chip of a trial D; seeing and pigment(D, g, f) = val_D(audibleTapes(x, g, f)) are taken by ★. For a session b, filter(b) is the filter on its specimens whose sets are those that contain all the trials seeing some valid command at which b is silent.

**Statement.**

(a) filter(b) is a filter; if b is silent at a valid a, then eventually along filter(b) the trial D sees a.

(b) *Truth.* For hyperfinite I, p in the menu, Fl ≤ X, Access(b, d, g) and a lineup f on the naming of d: the pin of d lies in lock(load_d, f, X) exactly when, eventually along filter(b), pigment(D, g, f) ∈ X.

Route (T1 given cited).
- (a) The command 0 gives the whole set; two sets given by silent a and u contain the set given by a + u, which is valid and silent (4.17(a)), and a trial sees a + u exactly when it sees a and u (2.8(d)).
- (b) Access at the valid siren gives a with Relay(g, a, siren(f, X)) and (b silent at a ⟺ pin_d ∈ lock). Forward: (a) and 2.8(e), whose Laws for the theater's setup is the first clause of the Score that OffBook contains (InterpolationAtRetainedPlacesPartII §5.28; SimultaneousArithmeticRealization §4.17(a)). Backward: a valid silent u whose seeing trials have the membership gives Bonus(u, a) (2.8(e)), so mute(u) ≤ mute(a) (3.12(d)), and b is silent at a.

*Needs:* §§2.8, 3.12, 3.13 and 4.17; SimultaneousArithmeticRealization 4.17; HyperfiniteLengthCategories 2.5; InterpolationAtRetainedPlacesPartII §5.28; Mathlib `Filter`.

Locators: OAI26lib Amb/Radio/Shortwave.lean.

*Status:* definitions; T1 given cited.

**Checks.**
- *Silence at 0.* Every session is silent at 0, whose earshot is the empty test, seen by every trial; so the set of all specimens belongs to filter(b), which is therefore a filter and not the empty family.

### 4.19 Waves, colours, agreement

**Definitions and statement.**

(a) Same(X, x, y) means x − y ∈ X, for a land X and vectors x, y at a chip. It is reflexive, symmetric and transitive, monotone in X, compatible with differences, and carried by a rod sending X into V (RestrictionSpacesOfStationsPartV §2.7); Same(X, x, y) gives x ∈ X ⟺ y ∈ X; Same(Fl) is compatible with zip (RestrictionSpacesOfStationsPartV §2.9).

(b) A *listener* of a session is an arrow f from its register to the string wire. wave(D, f) = val_D of the voiced line voiced(x, f) of a listener f (InterpolationAtRetainedPlacesPartIV §4.15), a vector in O^L at the chip of D; a listener is *short* or *mild* when Short(f) or Mild(f) holds (InterpolationAtRetainedPlacesPartIV §4.16); on a run, by ★. For p in the menu: if D sees tap(r, f), then wave(D, f) ∈ Fl; if D sees a relay along g of blind(u, m) and the place of its chip lies in the mask m, then wave(D, f∘g) ∈ Fl; pigment(D, g, halyard) = wave(D, pull∘g); pigment(D, g, braces) = zip(wave(D, pull∘pr₁∘g), wave(D, pull∘pr₂∘g)); dye h = dye f − dye g gives wave h = wave f − wave g; and dye g = belt(M)(dye f) gives wave g = nib(M)_c(wave f) (InterpolationAtRetainedPlacesPartIV §4.16, RestrictionSpacesOfStationsPartV §2.8).

(c) For a session b: pointsTo(f) = f(pin_b); bench(b) is the bench of b with pin 0 (InterpolationAtRetainedPlacesPartIV §3.13); color_b(D, x) = wave(D, f) for a chosen mild listener f with pointsTo(f) = x (InterpolationAtRetainedPlacesPartIV §4.16), and wave(D, 0) if there is none; color lies in O^L.

(d) For p in the menu, eventually along filter(b): wave(D, f) ∈ Fl if pointsTo(f) = 0; Same(Fl, color(pointsTo f), wave(D, f)) for mild f; Same(Fl, color(pointsTo f − pointsTo g), color(pointsTo f) − color(pointsTo g)) for short f and g; and Same(Fl, nib(A)(color(pointsTo f)), color(track(A)(pointsTo f))) for Pass(u, v, A) (RestrictionSpacesOfStationsPartII §1.2) and short f.

(e) A *mask* is an internal predicate on the places of the input. For p in the menu put morse(c) = emb(c.v); every internal predicate φ on the embeddings at p has a mask m with c ∈ placeFlag(φ) ⟺ morse(c) ∈ m. If Access(b, d, g) and d is silent at blind(r_d, m), r_d the naming of d, then, eventually along filter(b), morse(cell D) ∈ m implies wave(D, f∘g) ∈ Fl.

Route (T1 given the inputs named and the cited results).
- (a) (T1). x − y ∈ X is a congruence modulo a submodule at each chip.
- (b) A tap or blind earshot is the exact read of hear(x, g), and val_D of a function of it lies in Fl (T2); the blend is additive and multiplicative (InterpolationAtRetainedPlaces §5.16(b)).
- (d) tap(f) is silent exactly when the pin lies in ker f (GlobalAndLocalRegisters §5.14(ix)). Two mild listeners with the same pin are compared by the first assertion and the difference law of (b), and this applies to the listener chosen in (c). The difference clause is T2: the difference of short listeners is tight (InterpolationAtRetainedPlacesPartIV §4.16(d)), hence mild by monotonicity in the radius (InterpolationAtRetainedPlacesPartIV §4.15(c)); the comparisons for the difference and the two summands give the Same relation. The two comparisons are loud ≤ 5·loud and loud + 1 ≤ 5·loud, with loud = master·n ≥ 1, of slacks 4·loud ≥ 4 and 4·loud − 1 ≥ 3. For the track clause, InterpolationAtRetainedPlacesPartIV §4.16(g) gives a mild tracked listener and its dye identity; the comparison with the chosen listener and nib(Fl) ≤ Fl finish.
- (e) The embedding is injective; access at the valid blind; (b).

*Needs:* §§2.8, 3.15, 4.17 and 4.18; GlobalAndLocalRegisters §5.14; RestrictionSpacesOfStationsPartV §§1.2, 2.7, 2.8 and 2.9; RestrictionSpacesOfStationsPartII §1.2; HyperfiniteLengthCategories 2.5; InterpolationAtRetainedPlaces §5.16; InterpolationAtRetainedPlacesPartII §5.28; InterpolationAtRetainedPlacesPartIV §3.13; InterpolationAtRetainedPlacesPartIV §4.15; InterpolationAtRetainedPlacesPartIV §4.16.

Locators: OAI26lib Amb/Radio/Snow.lean, Amb/Radio/SpectrumKey.lean, Amb/Radio/Tonal.lean, Amb/Radio/TransferColor.lean, Amb/Radio/Waveband.lean, Amb/Radio/SignalLamp.lean, Amb/Radio/SignalFlag.lean.

*Status:* definitions; the exact-read input of (b) and the difference clause of (d) T2; every other deduction T1 given these inputs and the cited results.

**Checks.**
- *The extreme lands.* Same(X, x, y) holds for all x, y when X is the whole module at the chip, and Same(0, x, y) holds exactly when x = y: Same is the equality modulo X, not a one-sided containment.
- *The slacks of the difference clause.* For loud = 1 the slacks are 4·1 = 4 and 4·1 − 1 = 3, both ≥ 3.

### 4.20 The sonar

Dot(p, o) is the set of pixels of the run's chassis at (p, o) (RestrictionSpacesOfStationsPartVI §1.1(a)); dot(b, D) = (cell D, color_b(D, ·)); and sonar(p, o) = atTop.bind(b ↦ map(dot b)(filter b)), over the sessions at (p, o) (Mathlib `Filter.bind`, `Filter.map`). For Cued(x, r) and m ∈ flood(p, x), session(x, m) is the session with that load, naming and pin.

**Statement** (p in the menu).

(a) Eventually along atTop a session b accesses session(x, m); hence a property holds eventually along the sonar if it holds at dot(b, D) eventually along filter(b) whenever Access(b, session(x, m), g).

(b) *Lock.* For hyperfinite I, a lineup f, Fl ≤ X and colours color(ω) on I at the chip of each pixel ω with Same(Fl, color(dot(b, D)), pigment(D, g, f)) eventually along filter(b) whenever Access(b, session(x, m), g): m ∈ lock(x, f, X) exactly when, eventually along the sonar, color(ω) ∈ X. *Reading:* Access(b, session(x, m), g) and a short f∘g give eventually Same(Fl, color_b(D, f(m)), wave(D, f∘g)).

(c) For Size x, m ∈ flood(p, sail x) and Fl ≤ X: m ∈ lock(sail x, halyard, X) exactly when eventually color(pull m) ∈ X. Under Starry, for i, j ∈ fleet(p): i ∈ raft(X) exactly when eventually color(i) ∈ X, for lands X on L with Fl ≤ X; pair(i, j) ∈ raft₂(X) exactly when eventually zip(color i, color j) ∈ X, for grounds X with Fl ≤ X; eventually Same(Fl, color(i ± j), color i ± color j); and for Pass(u, v, A), eventually Same(Fl, nib(A)(color i), color(track(A)i)).

(d) *Prune.* Under Starry, for a hot zone U ≤ fleet(p), i ∈ U and an internal predicate φ on the embeddings at p, some j ∈ U has, eventually, Same(Fl, prune(placeFlag φ)(color i), color j) (RestrictionSpacesOfStationsPartV §2.9).

(e) *Clearance.* Under Starry, for Size x, j ≤ K_p and x ≲ fare(p, j): red₂(p, axis x) ⊓ raft(crates_j) = ⊥.

(f) *The sonar equivalence.* Let ι be a nonempty preorder in which any two elements have a common upper bound, F a family of filters on a type β indexed by ι, P a predicate on β and Q a proposition. If, eventually along atTop, (eventually along F(i), P) ⟺ Q, then (eventually along atTop.bind F, P) ⟺ Q.

Route.
- (a) (T1). 4.17(c), and the description of the sets of a bind (Mathlib `Filter.eventually_bind`, `Filter.eventually_map`).
- (b) (T1 given 4.18(b)). session(x, m) makes the directed preorder of sessions nonempty, so atTop is proper. By (a), eventually a session accesses session(x, m); at each such session, 4.18(b), Same(Fl) and Fl ≤ X identify the inner eventual assertion with the proposition m ∈ lock(x, f, X); then (f). No properness of the specimen filters is needed. The reading is 4.19(d) at f∘g, with g(pin_b) = m.
- (c) (T1 given cited). (b) with pigment(halyard) = wave(pull∘g) (4.19(b)) and the short cube listeners of the benches (InterpolationAtRetainedPlacesPartIV §§4.16(c) and 4.17(a)); lifts by 3.15(c); zip by 4.19(a). For differences, the paired mast session and 4.19(d) for its two short reads; the sum is the difference clause for (i + j, j), rearranged by Same. Tracking uses the short read of the mast and the track clause of 4.19(d).
- (d) (T1 given cited). A mask m for φ (4.19(e)); i = pull(x) with x in the flood of the mast; W = flood ⊓ pull⁻¹(U) = (W ⊓ hood(m)) ⊔ (W ⊓ hood(flip m)), with hood(m) = mute(blind(bull, m)) (GlobalAndLocalRegisters §5.14(x)); x = a + b and j = pull(b); on the flag prune is the identity and color(pull a) ∈ Fl (4.19(e)); off it prune is 0 and color(pull b) ∈ Fl.
- (e) (T2). A pin i in the meet lifts by the span isomorphism of the sail into lock(sail x, halyard, crates_j) ((c), Fl ≤ crates_j), which is ⊥ by 3.13(b) at w = rangeLog(x); the compared terms are rangeLog(x) + 2 and n·fare(p, j), the library's inequality; if x > fare(p, j), narrow to the width fare(p, j).
- (f) (T1). The sets of atTop.bind F are those whose members hold eventually along F(i) for atTop-many i (Mathlib `Filter.eventually_bind`); the hypothesis makes this equivalent to "eventually along atTop, Q" (Mathlib `Filter.eventually_congr`), which is Q because atTop is proper on a nonempty directed preorder (Mathlib `Filter.atTop_neBot`, `Filter.eventually_const`).

*Needs:* §§3.13, 3.15, 3.16, 4.17, 4.18 and 4.19; PressureLawsAndTaggedPacketsPartIII §3.7; GlobalAndLocalRegisters §5.14; RestrictionSpacesOfStationsPartVI §1.1; RestrictionSpacesOfStationsPartV §§1.2 and 2.9; RestrictionSpacesOfStationsPartII §1.2; InterpolationAtRetainedPlacesPartII §5.28; InterpolationAtRetainedPlacesPartII §5.33; InterpolationAtRetainedPlacesPartIII §5.24; InterpolationAtRetainedPlacesPartIV §4.16; InterpolationAtRetainedPlacesPartIV §4.17; Mathlib `Filter.bind`, `Filter.map`, `Filter.eventually_bind`, `Filter.eventually_map`, `Filter.eventually_congr`, `Filter.eventually_const`, `Filter.atTop_neBot`, `IsDirectedOrder`.

Locators: OAI26lib Amb/Radio/MarkerBuoy.lean; Amb/Radio/DepthChart.lean (sonar_sail, sonar_raft, sonar_raft₂, short_read, sonar_track, sonar_diff, sonar_add); Amb/Radio/Ration.lean; Amb/Radio/Till.lean.

*Status:* definitions; (a)–(d) T1 given cited; (e) T2; (f) T1.

**Checks.**
- *Nonemptiness is needed in (f).* For ι empty, atTop is the trivial filter ⊥, so the hypothesis holds vacuously for Q false, while "eventually along ⊥, P" holds: the conclusion True ⟺ False fails. In (b), session(x, m) supplies the needed element.
- *Directedness is needed in (f) too.* For ι = {a, b} with a and b incomparable, Ici a = {a} and Ici b = {b} are disjoint, so atTop = 𝓟{a} ⊓ 𝓟{b} = ⊥ although ι is nonempty, and the same failure True ⟺ False occurs; the common upper bound is what makes atTop proper (Mathlib `Filter.atTop_neBot`).
- *The zero pin.* At m = 0, which lies in every lock, (b) gives "eventually color(ω) ∈ X"; with the first clause of 4.19(d) (pointsTo = 0 gives a wave in Fl) this is consistent with Fl ≤ X.

### 4.21 Dry flags and the deep filter

A *flag* is an internal set f of chips at p (RestrictionSpacesOfStationsPartV §1.4). Dry(f) means that the integral of its shade against the cloud is ≲ 0 (RestrictionSpacesOfStationsPartV §1.4). widen(X, f) = ★(everything at the chips of f, X elsewhere). deep(p, o) is the filter on Dot(p, o) whose sets are the U for which some dry f has, eventually along the sonar, cell(ω) ∉ f ⟹ ω ∈ U. For a stamp s and a chip c of a scenery's atlas, Safe(s, c) means: if c is lit at s, then s rings (2·trim < ell(s)) and c is lit at core(s) (InterpolationAtRetainedPlacesPartIII §4.15(a), RestrictionSpacesOfStationsPartV §3.10).

**Statement.**

(a) The empty flag and finite unions of dry flags are dry; X ≤ widen(X, f), and a vector u at a chip c lies in widen(X, f) whenever c ∉ f implies u ∈ X; deep(p, o) is a filter, and deep(p, o) ≤ sonar(p, o).

(b) For hyperfinite I with multiple(I) moderate, p in the menu and a dry flag f: vol(Fl, widen(X, f) ⊓ O^I) ≲ vol(Fl, X ⊓ O^I).

(c) The unsafe chips have measure ≤ 2·trim + 3·err; and eventually along deep(p, o), Safe(s, cell ω).

(d) *The deep filter in general.* Let F be a filter on a type β, c : β → γ, and 𝒟 a family of subsets of γ that contains ∅ and is closed under binary unions. The sets U ⊆ β for which some f ∈ 𝒟 has, eventually along F, c(ω) ∉ f ⟹ ω ∈ U, form a filter, and it is ≤ F (every set of F belongs to it).

(e) *The unsafe measure.* Let μ be a finite measure, L′ a measurable set and L ⊇ L′. If μ(L) ≤ ℓ + e and ℓ − 2t − 2e ≤ μ(L′), then μ(L ∖ L′) ≤ 2t + 3e.

Route.
- (a) (T1 given (d)). The shade of a union is at most the sum of the shades; integrals of native integrands are monotone and additive (RestrictionSpacesOfStationsPartV §1.4(a)), and ≲ 0 is closed under sums (HyperfiniteLengthCategoriesPartII §1.1); then (d) with c = cell and 𝒟 the dry flags. At a chip c the land widen(X, f) is the whole space when c ∈ f and is X when c ∉ f, which gives the two widening clauses, by cases on c ∈ f, transferred (HyperfiniteLengthCategories §2.5).
- (b) (T2). density(Fl, widen ⊓ O^I) ≤ density(Fl, X ⊓ O^I) + M·shade_f at each chip, M ≥ 0 the largest density(Fl, O^I), moderate by the library's comparison of the three factors multiple(I), runs(K_p) and height_c(rhythm(8)(c)) of RestrictionSpacesOfStationsPartV §1.6(f); integrate (RestrictionSpacesOfStationsPartV §§1.4(a) and 1.6), and M·∫shade_f ≲ 0 as f is dry and M moderate.
- (c) (T1 for the bound, through (e)). The fog bounds of a slim stamp (RestrictionSpacesOfStationsPartV §1.3(d)) give ell(s) ≤ μ(lit at s) + 2·err and μ(lit at s) ≤ ell(s) + err (ell ≤ 1). If s rings, the unsafe chips are lit(s) ∖ lit(core s), and ell(core s) = ell(s) − 2·trim; (e) with L = lit(s), L′ = lit(core s), ℓ = ell(s), t = trim and e = err gives 2·trim + 3·err. Otherwise ell(s) ≤ 2·trim and the unsafe chips have measure ≤ ell(s) + err ≤ 2·trim + 3·err. The dryness of the unsafe flag is the library's comparison (2·trim + 3·err ≲ 0); then (a).
- (d) (T1). The whole set is given by f = ∅; upward closure is immediate; for U given by f and V by g, f ∪ g ∈ 𝒟 gives U ∩ V (Mathlib `Filter.inter_mem`); a set U of F is given by f = ∅.
- (e) (T1). μ(L ∖ L′) = μ(L) − μ(L′) (Mathlib `MeasureTheory.measureReal_sdiff`) ≤ (ℓ + e) − (ℓ − 2t − 2e).

*Needs:* §4.20; RestrictionSpacesOfStations §1.6; RestrictionSpacesOfStationsPartV §§1.3, 1.4, 1.6 and 3.10; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategoriesPartII 1.1; HyperfiniteLengthCategoriesPartII 4.10; InterpolationAtRetainedPlacesPartII §5.28; InterpolationAtRetainedPlacesPartIII §4.15; Mathlib `Filter`, `Filter.inter_mem`, `MeasureTheory.measureReal_sdiff`.

Locators: OAI26lib Amb/Lighthouse/Shallows.lean (widen, le_widen, holds_widen, dry_widen), Amb/Lighthouse/ChannelBuoy.lean, Amb/Lighthouse/Graves.lean.

*Status:* definitions; (a) T1; (b) T2; (c) T1 for the bound, the dryness T2; (d), (e) T1.

**Checks.**
- *The empty flag is needed.* If 𝒟 is empty, no set is given in (d) and the family is not a filter; with 𝒟 = {∅} the family is F itself.
- *The unsafe bound is attained.* ℓ = 1/2, t = 1/10, e = 1/100, μ(L) = 0.51 and μ(L′) = 0.28 satisfy the hypotheses of (e), and μ(L ∖ L′) = 0.23 = 2t + 3e.
- *Measurability.* (e) needs L′ measurable: μ(L) = μ(L ∩ L′) + μ(L ∖ L′) is the Carathéodory condition at L′. On the finite set of chips of an atlas with the finite-support measure of RestrictionSpacesOfStationsPartV §1.3 every set is measurable, so (e) applies in (c).

### 4.22 Deep colours and the two letters

**Statement** (Starry, p in the menu; WAPI and provisions in (a) and (c)).

(a) For i, j ∈ fleet(p) and Fl ≤ X: i ∈ raft(X) exactly when, eventually along deep(p, o), color(i) ∈ X; and for grounds, pair(i, j) ∈ raft₂(X) exactly when, eventually along deep(p, o), zip(color i, color j) ∈ X.

(b) *Beam.* Let (s, u, w′, a) have a card sound (InterpolationAtRetainedPlacesPartIV §4.17(d)) with s.b ≤ bar, r a pen at p and e ∈ ℕˢ with Note(s, r, atPrime(p, a)) (RestrictionSpacesOfStationsPartV §3.16) and pen(U^(e))·r sending plain(s) into plain(s). If pair(i, j) ∈ red₂(p, pairzone(s, u, w′, a)) (InterpolationAtRetainedPlacesPartIII §5.24(e)) and a land Y has pen(U^(e))^*(ghost(s) ⊔ Fl) ≤ Y, r sending Fl into Y and Fl ≤ Y, then eventually along deep(p, o), Same(Y, r(color i), color j).

(c) *Monochrome.* For a coloured printing t (InterpolationAtRetainedPlacesPartIII §5.25(b)), s live or a plus slot (RestrictionSpacesOfStationsPartII §1.1; RestrictionSpacesOfStationsPartII §5.19) and a width x: red₂(p, zone of ker ev(s, x)) ≤ raft(ghost(s) ⊔ Fl).

(d) *Duplex.* For a coloured t, s live, widths x, y, CheapB A (RestrictionSpacesOfStationsPartII §1.2), pair(i, j) ∈ red₂(p, MM(s, x, y, A)) (RestrictionSpacesOfStationsPartII §3.13), Note(s, r, atPrime(p, A)) and pen(U^(e))·r sending plain(s) into plain(s): eventually along deep(p, o), r(color i) − color j ∈ pen(U^(e))^*(U^(8)·plain(s)).

Route.
- (a) (T1 given cited), from the general form: for hyperfinite I with multiple(I) moderate, if hot(X) ≤ M, val(dim hot(X)/unit) ≈ vol(Fl, X ⊓ O^I) and i ∈ hot(X) ⟺ eventually along the sonar color(i) ∈ X (for i ∈ M and Fl ≤ X), the same holds along deep. Forward: deep ≤ sonar (4.21(a)). Backward: for a dry f with, eventually along the sonar, cell ∉ f ⟹ color(i) ∈ X, put Y = widen(X, f) ≥ X: val(dim hot(Y)/unit) ≈ vol(Fl, Y ⊓ O^I) ≲ vol(Fl, X ⊓ O^I) ≈ val(dim hot(X)/unit) (4.21(b)), and hot(X) ≤ hot(Y), since a pin of hot(X) lies in M and its eventual membership in X gives eventual membership in Y. So hot(X) = hot(Y) (HyperfiniteLengthCategoriesPartII §2.6, unit > 0; HyperfiniteLengthCategoriesPartIII §2.7(b)), and i ∈ hot(Y) as color(i) ∈ Y eventually along the sonar: at each pixel where cell ∉ f ⟹ color(i) ∈ X, the widening rule of 4.21(a) puts color(i) in Y, whether or not the cell lies on f. Apply to raft (3.16, 4.20(c)) and raft₂.
- (b) (T1 given cited). The reduced pairzone is the image of the flood of the card's cued lot (2.11(b)) under (pull, push) (InterpolationAtRetainedPlacesPartIII §§5.23(b) and 5.24(e)): i = pull(m′), j = push(m′). Eventually Safe(s, cell) (4.21(c)); for every session accessing session(lot, m′) along g, eventually color(i) and color(j) agree modulo Fl with wave(pull∘g) and wave(push∘g) (4.20(b)), and at safe trials Same(pen(U^(e))^*(ghost(s) ⊔ Fl), r(wave(pull∘g)), wave(push∘g)) (the panel letter, T2: the duo law of InterpolationAtRetainedPlaces §5.17(d) on the posted rooms of safe trials, from the card's released masks, the twist tag and a denominator of a, InterpolationAtRetainedPlaces §3.14).
- (c) (T1 given (a), (b)). ker × ⊥ ≤ graph gives pair(i, 0) ∈ red₂(pairzone(s, x, μ_s, 1)) (the colouring), and i ∈ fleet (3.15(d)). (b) with r = 1 and e = 0 (pen(U^(0)) = 1: cancel the invertible stroke U^(0) in U^(0+0) = U^(0)·U^(0), then use that pen is a homomorphism), Note(s, 1, 1), and s.b ≤ slotCap < floorWide < v(basic) < bar (RestrictionSpacesOfStationsPartII §§1.1(a)–(b) and 5.19(a), for live or plus s), gives eventually color(i) − color(0) ∈ ghost(s) ⊔ Fl, and color(0) lies there (0 ∈ raft); then (a).
- (d) (T1 given (b)). MM(s, x, y, A) ≤ pairzone(s, x, max(y, μ_s), A) (the colouring), with a card sound there. Y = pen(U^(e))^*(U^(8)·plain(s)): ghost(s) ≤ U^(8)·plain(s) by wind invariance and ghost(s) ≤ plain(s) (RestrictionSpacesOfStationsPartV §3.10(b)); Fl ≤ U^(8)·plain(s) is RestrictionSpacesOfStationsPartV §3.14(f), for live s and retained p; pen(U^(e))·r sends U^(8)·plain(s) into itself, so r sends Fl into Y; Fl ≤ Y as U^(e)·Fl ≤ Fl.

*Needs:* §§2.11, 3.15, 3.16, 4.19, 4.20 and 4.21; PressureLawsAndTaggedPackets §2.1; PressureLawsAndTaggedPacketsPartIII §3.7; RestrictionSpacesOfStationsPartV §§1.2, 2.7, 2.8, 3.10, 3.14 and 3.16; RestrictionSpacesOfStationsPartII §1.1; RestrictionSpacesOfStationsPartII §1.2; RestrictionSpacesOfStationsPartII §3.13; RestrictionSpacesOfStationsPartII §5.19; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartIII 2.7; InterpolationAtRetainedPlaces §3.14; InterpolationAtRetainedPlaces §5.17; InterpolationAtRetainedPlacesPartII §2.15; InterpolationAtRetainedPlacesPartII §5.28; InterpolationAtRetainedPlacesPartIII §5.23; InterpolationAtRetainedPlacesPartIII §5.24; InterpolationAtRetainedPlacesPartIII §5.25; InterpolationAtRetainedPlacesPartIV §4.17.

Locators: OAI26lib Amb/Lighthouse/DeepChart.lean (deep_raft, deep_raft₂), Amb/Lighthouse/Coriolis.lean, Amb/Lighthouse/WheelTurn.lean, Amb/Lighthouse/Letterhead.lean, Amb/Lighthouse/Beam.lean, Amb/Lighthouse/Daymark.lean, Amb/Lighthouse/Beacon.lean.

*Status:* (a) T1 given cited; (b) T1 given cited, the panel letter T2; (c) T1 given (a), (b); (d) T1 given (b).

**Checks.**
- *The trivial pen.* At r = 1 and e = 0, Note(s, 1, 1) holds (RestrictionSpacesOfStationsPartV §3.16(a)) and pen(U^(0)) = 1, so the hypotheses of (b) on r and e hold for every slot; this is the case that (c) uses.
- *A zero pair.* For i = j = 0, every Same relation of (b) holds (0 − 0 ∈ Y), consistently with 0 ∈ red₂(p, pairzone).

### Examples

Access of a session to itself (4.17); silence at 0 (4.18); the extreme lands for Same (4.19); the empty index set and the two-point antichain, which refute the sonar equivalence without nonemptiness and without directedness (4.20); the unsafe bound attained at ℓ = 1/2 (4.21); the trivial pen of monochrome (4.22).

### Dependencies

4.17 needs 2.8, 3.12, GlobalAndLocalRegisters §§3.9, 3.10 and 5.14, HyperfiniteLengthCategories 2.5 and HyperfiniteLengthCategoriesPartIII 2.5. 4.18 needs 2.8, 3.12, 3.13, 4.17, SimultaneousArithmeticRealization 4.17, HyperfiniteLengthCategories 2.5 and InterpolationAtRetainedPlacesPartII §5.28. 4.19 needs 2.8, 3.15, 4.17, 4.18, GlobalAndLocalRegisters §5.14, RestrictionSpacesOfStationsPartV §§1.2, 2.7, 2.8 and 2.9, RestrictionSpacesOfStationsPartII §1.2, HyperfiniteLengthCategories 2.5, InterpolationAtRetainedPlaces §5.16, InterpolationAtRetainedPlacesPartII §5.28, InterpolationAtRetainedPlacesPartIV §3.13, InterpolationAtRetainedPlacesPartIV §4.15 and InterpolationAtRetainedPlacesPartIV §4.16. 4.20 needs 3.13, 3.15, 3.16, 4.17, 4.18, 4.19, PressureLawsAndTaggedPacketsPartIII §3.7, GlobalAndLocalRegisters §5.14, RestrictionSpacesOfStationsPartVI §1.1, RestrictionSpacesOfStationsPartV §§1.2 and 2.9, RestrictionSpacesOfStationsPartII §1.2, InterpolationAtRetainedPlacesPartII §5.28, InterpolationAtRetainedPlacesPartII §5.33, InterpolationAtRetainedPlacesPartIII §5.24, InterpolationAtRetainedPlacesPartIV §4.16 and InterpolationAtRetainedPlacesPartIV §4.17; its clause (f) needs only Mathlib. 4.21 needs 4.20, RestrictionSpacesOfStations §1.6, RestrictionSpacesOfStationsPartV §§1.3, 1.4, 1.6 and 3.10, HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 4.10, InterpolationAtRetainedPlacesPartII §5.28 and InterpolationAtRetainedPlacesPartIII §4.15; its clauses (d) and (e) need only Mathlib. 4.22 needs 2.11, 3.15, 3.16, 4.19, 4.20, 4.21, PressureLawsAndTaggedPackets §2.1, PressureLawsAndTaggedPacketsPartIII §3.7, RestrictionSpacesOfStationsPartV §§1.2, 2.7, 2.8, 3.10, 3.14 and 3.16, RestrictionSpacesOfStationsPartII §1.1, RestrictionSpacesOfStationsPartII §1.2, RestrictionSpacesOfStationsPartII §3.13, RestrictionSpacesOfStationsPartII §5.19, HyperfiniteLengthCategoriesPartII 2.6, HyperfiniteLengthCategoriesPartIII 2.7, InterpolationAtRetainedPlaces §3.14, InterpolationAtRetainedPlaces §5.17, InterpolationAtRetainedPlacesPartII §2.15, InterpolationAtRetainedPlacesPartII §5.28, InterpolationAtRetainedPlacesPartIII §5.23, InterpolationAtRetainedPlacesPartIII §5.24, InterpolationAtRetainedPlacesPartIII §5.25 and InterpolationAtRetainedPlacesPartIV §4.17.

## Layer 5: the fair boat and the performance

The fleet, the rafts and the deep filter of a run are buoyant data on its chassis in the sense of RestrictionSpacesOfStationsPartVI, and the theorems of Layers 3 and 4 are, field by field, the fairness hypothesis of a boat. With the launch so proved, the contracts of InterpolationAtRetainedPlacesPartIII give engagements for every view and rack, a curtain call gives a showpiece that is ready and signed, and the premiere theorem of InterpolationAtRetainedPlacesPartIII turns the six hypotheses into Delivered.

### 5.23 Fairness of the boat of a coloured printing

The *buoyant data* of a run are master(p) = fleet(p), hot = raft and hotPair = raft₂, with their legality (3.15, 3.16(a)), and germ(p, o) = deep(p, o) (4.21).

**Statement.**

(a) Under PrismAPI and WAPI, for a run with OffBook and Starry, provisions (InterpolationAtRetainedPlacesPartII §2.15) and a coloured printing t (InterpolationAtRetainedPlacesPartIII §5.25(b)): Fair(boat(t, these data)) (RestrictionSpacesOfStationsPartVI §1.2), boat(t, k) being the boat of InterpolationAtRetainedPlacesPartIII §5.26(a).

(b) Hence every run with OffBook satisfies Launch (InterpolationAtRetainedPlacesPartIII §5.26(b)).

(c) For every run with OffBook and Starry, provisions and a coloured printing t, formed with the instances of PrismAPI and WAPI that PressureLawsAndTaggedPacketsPartIII §§3.8 and 4.9(d) give, the boat of t with these data satisfies Fair, and therefore Fair⁰ (RestrictionSpacesOfStationsPartVI §1.2(d)).

Route (T1 given cited).
- (a) Field by field:

  | Part of Fair | Given by |
  | --- | --- |
  | SectionPage, ColdPage, PlusPage | the colouring (InterpolationAtRetainedPlacesPartIII §5.25(b)), constructed in InterpolationAtRetainedPlacesPartIV §5.26 |
  | (1), (2) | the definition of the raw view (sharp = G, roomy) |
  | (3) | unit = res(strings) > 0 |
  | (4) | for 0 ≤ x ≤ bar the sheet is axis(x), with Size x (InterpolationAtRetainedPlacesPartIV §2.6(d)) and Starry |
  | (5) | for 0 ≤ x ≤ bar the sheet v(x) is axis(x), with Size x (InterpolationAtRetainedPlacesPartIV §2.6(d)), as in (4); then 3.15(d) |
  | (6), (7), (10) | 3.16(b) |
  | (8), (9), (11) | 3.16(c) |
  | (12), (13) | 4.22(a) |
  | (14), (17), (18) | 4.20(c)–(d), through deep ≤ sonar (4.21(a)) |
  | (15) | 3.16(d) |
  | (16) | for 0 ≤ x ≤ bar the sheet v(x) is axis(x), with Size x (InterpolationAtRetainedPlacesPartIV §2.6(d)), as in (4); then 4.20(e) |
  | (19) | 4.22(c) |
  | (20) | 4.22(d) |

- (b) Launch asks, for provisions, Starry and a coloured printing t, some buoyant data k with Fair(boat(t, k)); (a) gives k.
- (c) PrismAPI and WAPI are propositions, so all their instances are equal; (a) at the instances of PressureLawsAndTaggedPacketsPartIII §§3.8 and 4.9(d), and RestrictionSpacesOfStationsPartVI §1.2(d).

*Needs:* §§3.15, 3.16, 4.20, 4.21 and 4.22; PressureLawsAndTaggedPackets §2.1; PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8 and 4.9; RestrictionSpacesOfStationsPartVI §§1.1 and 1.2; HyperfiniteLengthCategoriesPartIII 2.6; HyperfiniteLengthCategoriesPartIII 2.7; InterpolationAtRetainedPlacesPartII §2.15; InterpolationAtRetainedPlacesPartII §5.28; InterpolationAtRetainedPlacesPartIII §5.24; InterpolationAtRetainedPlacesPartIII §5.25; InterpolationAtRetainedPlacesPartIII §5.26; InterpolationAtRetainedPlacesPartIV §2.6; InterpolationAtRetainedPlacesPartIV §5.26.

Locators: OAI26lib Amb/Lighthouse/CastOff.lean (flotilla, fair, launch); the fields of Fair are those of Amb/Basin/Fair.lean, in the order (1)–(20). Comparison: M2 Theorem 15.1 (p. 399, its second paragraph), with Section 15.1.5 (p. 402), realises rectangle diagrams by exact additive functors at every retained place; the library has volumes of lands, colours along a germ and only the inclusion (19), where M2 has an equality of kernels at locally sufficient width (Definition 15.15, p. 403).

*Status:* T1 given cited.

**Checks.**
- *The germ is not trivial.* RestrictionSpacesOfStationsPartVI §1.1 allows the germ ⊥, along which every eventual assertion holds. Take p in the menu, let o be the top precision, and let i be a nonzero pin of fleet(p) at o, which exists because val(dim fleet(p)/unit) ≈ 2·bar³ (3.16, Checks): a zone of nonzero dimension is not ⊥ (HyperfiniteLengthCategoriesPartIII §2.7(b)), and a zone other than ⊥ has a nonzero element at the top precision (HyperfiniteLengthCategoriesPartIII §2.6(a)). Field (12) at X = Fl, read along the germ at (p, o), says: i ∈ raft(Fl) exactly when, eventually, color(i) ∈ Fl. Its left side is false by field (10) (raft(Fl) = ⊥), while along ⊥ its right side is true; so Fair fails for the germ ⊥, and with germ = deep, 4.22(a) makes the right side false, so deep(p, o) ≠ ⊥ for this precision o. The pin 0 tests nothing here: 0 ∈ raft(Fl), and "eventually color(0) ∈ Fl" holds along deep and along ⊥ alike.
- *The zero colouring is excluded.* If every colour were 0, field (12) would put every pin of the fleet in raft(Fl) = ⊥ (3.16(b)), and field (11) with 3.16(c) at X = O^L would give val(dim fleet(p)/unit) ≈ vol(Fl, O^L) ≈ 2·bar³ ≠ 0 (3.16, Checks): the colours of 4.19 carry content.

### 5.24 Engagements

An *engagement* of a run with OffBook consists of: Starry; a scope law for its grid motor (InterpolationAtRetainedPlacesPartIII §3.11(a)) whose grid action has Canopy at rolls (InterpolationAtRetainedPlacesPartII §§1.1(a) and 1.9); a printing t with Colored(t); Pages and Gauges of the plates of t (RestrictionSpacesOfStationsPartII §3.16; RestrictionSpacesOfStationsPartII §4.18); and an air of them with AirPage (RestrictionSpacesOfStationsPartII §5.19).

**Statement.**

(a) If t is coloured, stitch(plates t, h) (RestrictionSpacesOfStationsPartVI §1.3) is coloured.

(b) Under PrismAPI and WAPI, a hall (InterpolationAtRetainedPlacesPartIII §5.26(c)), provisions and NilSale (InterpolationAtRetainedPlacesPartII §5.32) give an engagement.

Route (T1 given cited).
- (a) RestrictionSpacesOfStationsPartVI §1.3(b) for the three pages; the other fields of Colored speak of sheets, ev, br and masks, which stitching keeps.
- (b) The hall's sections give Starry, a scope law with Canopy and a printing with SectionPage (Span); its guard with NilSale gives a coloured t (Guard); its launch (5.23(b)) gives k with Fair(boat(t, k)); its regatta (RestrictionSpacesOfStationsPartVI §1.4) gives h with Pages, Gauges and an air with AirPage for hoist(boat(t, k), h), whose plates are those of stitch(plates t, h); then (a).

*Needs:* §5.23; PressureLawsAndTaggedPackets §2.1; PressureLawsAndTaggedPacketsPartIII §3.7; RestrictionSpacesOfStationsPartVI §§1.3 and 1.4; RestrictionSpacesOfStationsPartII §3.16; RestrictionSpacesOfStationsPartII §4.18; RestrictionSpacesOfStationsPartII §5.19; InterpolationAtRetainedPlacesPartII §1.1; InterpolationAtRetainedPlacesPartII §1.9; InterpolationAtRetainedPlacesPartII §2.15; InterpolationAtRetainedPlacesPartII §5.28; InterpolationAtRetainedPlacesPartII §5.32; InterpolationAtRetainedPlacesPartIII §3.11; InterpolationAtRetainedPlacesPartIII §5.24; InterpolationAtRetainedPlacesPartIII §5.25; InterpolationAtRetainedPlacesPartIII §5.26.

Locators: OAI26lib Amb/Foyer/Engagement.lean.

*Status:* T1 given cited.

**Checks.**
- *Stitching a printing into its own plates.* For h the printing t itself, stitch(plates t, t) = t (RestrictionSpacesOfStationsPartVI §1.3, Checks), and (a) is the identity.

### 5.25 The curtain call

A *curtain call* d of a playhouse z with OffBook is an engagement of the run (z, v, r) for every view v and rack r; its showpiece piece(d) (InterpolationAtRetainedPlacesPartIII §3.11(b)) has the runs' liners (the axes) and the engagements' printings, scope laws, Pages and PlusPage.

**Statement.**

(a) For every showpiece and every (v, r), the roof zone (InterpolationAtRetainedPlacesPartIII §2.10(c)) has restrict(roof, x) = ⊤ as a subobject of V(x), for every x, and Sync(plates(v, r), roof) (RestrictionSpacesOfStationsPartIII §2.10).

(b) If some air of plates(mid, r) has AirPage, these plates are rooted (RestrictionSpacesOfStationsPartIII §2.12(b)); with Sale at (mid, big) (RestrictionSpacesOfStationsPartIII §2.9(c)), plates(mid, big) are watered (RestrictionSpacesOfStationsPartIII §2.12(c)).

(c) Ready(piece(d)) and Gauges(piece(d).plates(mid, big)).

(d) For a width x of raw(v): plates(v, r).v(x) = axis_(z,v,r)(x); plates(v, solo).v(x) = pin(v, cubeKey x); the image of plates(v, big).v(x) under ear_j is plates(v, solo).v(x) for j in the chorus; dim plates(v, r).v(x) = unit·res x; and plates(v, big).v(x) = Π over the chorus of plates(v, solo).v(x).

Route (T1 given cited; (b) T2).
- (a) The roof contains every cold zone, so (roof ⊓ num) ⊔ den = num; the height is 0; dim V(x) = unit·res x for widths x (RestrictionSpacesOfStationsPartII §3.8); the other clauses hold because the restrictions are everything.
- (b) Pages and PlusPage; the tuning's mesh parameters; the air; (a); num(p) ≤ Q_(10^8); G = EjS_17, sharp = G, roomy; G ≤ EjS_54, and 1 ≺ T, T⁴ ≺ n and log|L| ≺ n at v(EjS_54) from the stage limits (the library's comparisons, HyperfiniteLengthCategoriesPartII §5.14); watered: unit = res(Ej_12), the tuning's rebate bound, Sale.
- (c) From the engagements and (b).
- (d) The sheets on widths are the axes; at the solo rack the sheet axis(x) = pull(cable(cubeKey x)) is pin(v, cubeKey x), because the zone of a lot projects along the pocket to the zone of its projection (GlobalAndLocalRegisters §5.13(v), the computation that 5.26(a) records); the same projection, applied at each voice i of the big rack, shows that the transferred ear of i maps pull(cable(cubeKey x)) of the big rack onto pin(v, cubeKey x), and every ear_j with j in the chorus is the transferred ear of a voice, so the image of plates(v, big).v(x) under ear_j is pin(v, cubeKey x) = plates(v, solo).v(x); Starry for the dimension; for the product, ≤ by the images under the ears, and dim Π = res(#chorus)·1·res x = res(Ej_12)·res x, the dimension of the big section, so the two are equal (HyperfiniteLengthCategoriesPartIII §2.7(b)).

*Needs:* §5.24; GlobalAndLocalRegisters §5.13; RestrictionSpacesOfStationsPartIII §§2.9, 2.10 and 2.12; RestrictionSpacesOfStationsPartII §3.8; RestrictionSpacesOfStationsPartII §5.19; HyperfiniteLengthCategoriesPartII 5.14; HyperfiniteLengthCategoriesPartIII 2.7; InterpolationAtRetainedPlacesPartII §5.28; InterpolationAtRetainedPlacesPartIII §2.10; InterpolationAtRetainedPlacesPartIII §3.11; InterpolationAtRetainedPlacesPartIII §5.21; InterpolationAtRetainedPlacesPartIII §5.24.

Locators: OAI26lib Amb/Foyer/CurtainCall.lean; Amb/Foyer/Refreshment.lean.

*Status:* (a), (c), (d) T1 given cited; (b) T2.

**Checks.**
- *The chorus count.* With #chorus = Ej_12 and unit = res(Ej_12) at the big rack, dim Π = res(Ej_12)·res x equals unit·res x, as the dimension clause of (d) asks at r = big; at r = solo, unit = res(1) = 1 and the dimension clause reads dim plates(v, solo).v(x) = 1·res x = res x; the product clause is stated for the big rack only.

### 5.26 Signatures

**Statement.**

(a) On a run, let splice(i) = ★pocket(i) into the pair wire and spliceEar(i) = ★ear(i) into the raw wire, for a voice i. The image of cable(k) under splice(i) is the view's trace mask at k (InterpolationAtRetainedPlacesPartIII §3.11(c)); hence the image of cable(k) under (pull, push), taken under spliceEar(i) × spliceEar(i), is pins(v, k), and its image under pull, taken under spliceEar(i), is pin(v, k). For a playhouse z and a view v, resonate(v) is the arrow from the pair wire of v to the cable register Sock of the solo run (z, v, solo) transferred from the map that puts a satchel into the one pocket of a sock of the single panel (InterpolationAtRetainedPlacesPartIII §§5.20(a) and 5.21(a)); it is the inverse of splice(i) for the one voice i of the solo rack, resonate(v)∘splice(i) and splice(i)∘resonate(v) being identities. At the solo rack spliceEar is the identity and resonate maps traceMask(v, k) onto the solo cable(k); at the big rack every ear_j is some spliceEar(i).

(b) For a playhouse with OffBook, crank = wheel(high, solo)∘resonate(high), where wheel(high, solo), the library's wheel, is the carousel of the run (z, high, solo) (InterpolationAtRetainedPlacesPartIII §5.25(a)): the arrow from Sock to (Π_Quota wire(high, solo)) × wire(high, solo) whose components are the spools at stepIn(seat i), i ∈ Quota, and push. So crank is an arrow from the pair wire of high to (Π_Quota wire(high, solo)) × wire(high, solo), the target of the arrow out of souvenirs. A *poster* of souvenirs t (InterpolationAtRetainedPlacesPartIII §3.11(c)) has t.cube(x) = cubeKey(x), t.card(s, x, A) = cardKey(s, x, μ_s, A), t.cart(c, f) = cartKey(c, f) and t.out = crank (InterpolationAtRetainedPlacesPartII §5.34). Some souvenirs have a poster. Under PrismAPI and WAPI: for Spot s, Size x and Handy A (InterpolationAtRetainedPlacesPartII §5.33) and graphs equal on both racks to pairzone(s, x, μ_s, A), Imprint(z, v, cardKey(s, x, μ_s, A), graph); and for a curtain call d a poster t gives Signed(piece(d), t), so some t has Signed(piece(d), t).

Route (T1 given cited).
- (a) The zone of a lot projects along the pocket to the zone of its projection (GlobalAndLocalRegisters §5.13(v)). At the solo rack a sock of the single panel is a family indexed by the one voice i (InterpolationAtRetainedPlacesPartIII §§5.20(a) and 5.21(a)), so reading pocket(i) of a sock and putting the result into the one pocket returns the sock, and putting a satchel into the one pocket and then reading pocket(i) returns the satchel; these identities of standard maps transfer (HyperfiniteLengthCategories §2.5) to resonate(v)∘splice(i) = id and splice(i)∘resonate(v) = id. With the first and the image of cable(k) under splice(i), resonate(v) maps traceMask(v, k) onto the solo cable(k).
- (b) Transfer gives the maps; the masks are sharp (InterpolationAtRetainedPlacesPartIII §4.19(c)); the solo and chorus clauses by 5.25(d); ev and br by the graphs of the colourings; the mask clause: the crank's image of the trace mask is the wheel's image of the solo cable ((a)), and the mask columns are given by the colouring at (high, solo).

*Needs:* §§5.24 and 5.25; GlobalAndLocalRegisters §5.13; PressureLawsAndTaggedPackets §2.1; PressureLawsAndTaggedPacketsPartIII §3.7; HyperfiniteLengthCategories 2.5; InterpolationAtRetainedPlacesPartII §5.28; InterpolationAtRetainedPlacesPartII §5.33; InterpolationAtRetainedPlacesPartII §5.34; InterpolationAtRetainedPlacesPartIII §3.11; InterpolationAtRetainedPlacesPartIII §4.19; InterpolationAtRetainedPlacesPartIII §5.20; InterpolationAtRetainedPlacesPartIII §5.21; InterpolationAtRetainedPlacesPartIII §5.24; InterpolationAtRetainedPlacesPartIII §5.25.

Locators: OAI26lib Amb/Foyer/Splice.lean (splice, spliceEar, splice_cable, splice_pins, splice_pin, resonate, resonate_trace); Amb/Foyer/Autograph.lean (crank, Poster, poster, imprint, autograph, signed).

*Status:* T1 given cited.

**Checks.**
- *The solo rack.* At the solo rack the voices form a point and spliceEar is the identity, so the second clause of (a) reads pull(cable(k)) = pin(v, k), the solo case used in 5.25(d).

### 5.27 Virtuosity, the schedule and the performance

*Delivered* (InterpolationAtRetainedPlacesPartIII §3.11(f)) is the proposition: there is a real K0 with 10^12 ≤ K0 such that for every soundstage s (InterpolationAtRetainedPlacesPartII §1.1(b)) with s.K0 = ★K0 and with, internally, some i in the field of s with i² = −1, there are a playhouse z and a showpiece b of z with z.sound = s, Premiere(b) and Gauges(b.plates(mid, big)); the order of the quantifiers is ∃K0 ∀s (two hypotheses) ∃z ∃b. Premiere(b) (InterpolationAtRetainedPlacesPartIII §3.11(e)) is Ready(b), Signed(b, t) for some souvenirs t, and the veto at Ej_20 of the environment and stock of the high showing of z (ObstructionToMixingPartIII §6.21(b)): Delivered contains the veto of ObstructionToMixingPartIII §6.21(b), within the goal of ObstructionToMixingPartIII §6.21(d). A soundstage asks 10^12 ≤ K0 ≼ 1 and a totally complex field.

**Statement.**

(a) Under PrismAPI and WAPI, a hall gives Virtuosity (InterpolationAtRetainedPlacesPartIII §3.12(b)) for the programs with ★Retail (InterpolationAtRetainedPlacesPartII §3.18): every playhouse z with provisions whose program has ★Retail has a showpiece b with Ready(b), Signed(b, t) for some t, and Gauges(b.plates(mid, big)).

(b) Under PrismAPI and WAPI, the six hypotheses of (c) and a hall give Delivered.

(c) *The performance (headline).* Under PrismAPI and WAPI, if (i) the goal of the mixing obstruction holds (ObstructionToMixingPartIII §6.21(d)), (ii) Audience holds (SimultaneousArithmeticRealization §3.15(e)), (iii) Hospitality holds (SimultaneousArithmeticRealization §4.16(a)), (iv) some K0 ≥ 10^12 has Uniform(K0) (SimultaneousArithmeticRealization §4.17(a)), (v) the selection oracle is ready (HyperfiniteLengthCategoriesPartV §1.2(d)) and (vi) a delivery is given (GlobalAndLocalRegisters §5.15(d)), then Delivered holds.

(d) Formed with the instances of PrismAPI and WAPI that PressureLawsAndTaggedPacketsPartIII §§3.8 and 4.9(d) give, the six hypotheses (i)–(vi) give Delivered.

Route (T1 given cited).
- (a) OffBook from the provisions and ★Retail (InterpolationAtRetainedPlacesPartII §5.28); engagements chosen for every view and rack (5.24(b), with the NilSale of InterpolationAtRetainedPlacesPartII §5.32) form a curtain call d; then piece(d), 5.25(c) and 5.26(b).
- (b) The premiere theorem (InterpolationAtRetainedPlacesPartIII §3.12(c)) with the choreography of the programs with ★Retail (InterpolationAtRetainedPlacesPartII §3.19(c)) and (a).
- (c) (b) with the hall whose regatta is RestrictionSpacesOfStationsPartVI §5.31 (under PrismAPI), whose sections and guard are InterpolationAtRetainedPlacesPartIV §§2.11 and 5.26, and whose launch is 5.23(b).
- (d) (c) at those instances; PrismAPI and WAPI being propositions, every object formed under them is the same.

*Needs:* §§5.23, 5.24, 5.25 and 5.26; PressureLawsAndTaggedPackets §2.1; PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8 and 4.9; GlobalAndLocalRegisters §5.15; RestrictionSpacesOfStationsPartVI §§1.4 and 5.31; ObstructionToMixingPartIII §6.21; SimultaneousArithmeticRealization 3.15; SimultaneousArithmeticRealization 4.16; SimultaneousArithmeticRealization 4.17; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategoriesPartV 1.2; InterpolationAtRetainedPlacesPartII §1.1; InterpolationAtRetainedPlacesPartII §2.15; InterpolationAtRetainedPlacesPartII §3.18; InterpolationAtRetainedPlacesPartII §3.19; InterpolationAtRetainedPlacesPartII §5.28; InterpolationAtRetainedPlacesPartII §5.32; InterpolationAtRetainedPlacesPartIII §3.11; InterpolationAtRetainedPlacesPartIII §3.12; InterpolationAtRetainedPlacesPartIII §5.26; InterpolationAtRetainedPlacesPartIV §2.11; InterpolationAtRetainedPlacesPartIV §5.26.

Locators: OAI26lib Amb/Perform.lean (perform); Amb/Foyer/Schedule.lean (virtuosity, schedule); Amb/Delivered.lean (Delivered); Amb/Premiere.lean (Showpiece.Premiere). Counterparts: M2 Theorem 15.1 "Interpolation at all retained places" (p. 399), proved in Section 15.2 (p. 406), states lengths of sections and restriction spaces, the critical isomorphism, masks with height bounds and the local realisation at every retained place. The library differs: it asks an internal square root of −1, one standard K0 ≥ 10^12 and the veto; its local assertion is 5.23, with only the inclusion of kernels; and its views e_17 and e_50 have Ej_j powers of two (M1 Definition 3.42 "Scales for the interpolation argument", p. 63, names e_50, e_17, e_13 and e_9).

*Status:* T1 given cited; (c) is a closed term under PrismAPI, WAPI and the six hypotheses, proved in the collection's Lean development; (d) T1 given (c) and PressureLawsAndTaggedPacketsPartIII §§3.8 and 4.9(d).

**Checks.**
- *The order of the quantifiers.* Delivered fixes one standard K0 before the soundstage: ∃K0 ∀s ∃z ∃b. The K0 of a soundstage is internal, with 10^12 ≤ s.K0 ≼ 1 (InterpolationAtRetainedPlacesPartII §1.1(b)), and need not be the image of a real: for an infinitesimal ε > 0, s.K0 = ★(10^12) + ε is ★K for no real K, since K − 10^12 would be a nonzero real with infinitesimal image. With the order swapped, ∀s ∃K0, the statement would hold whatever its conclusion: ★ is injective on ℝ (transfer, HyperfiniteLengthCategories §2.5), so at most one of ★(10^12) and ★(10^12 + 1) equals s.K0, and taking K0 to be the other real makes the hypothesis s.K0 = ★K0 false (for s.K0 = ★(10^12), K0 = 10^12 + 1). The swapped form would assert nothing.
- *The constant.* K0 = 10^12 is admissible as a real; the bound is not strict, 10^12 ≤ K0.
- *No hypothesis is dropped.* (d) removes the class arguments only; the six hypotheses (i)–(vi) stay hypotheses, and Delivered is never stated without them here.

### Examples

The table of the twenty fields of Fair (5.23); the identity stitch (5.24); the chorus count at the big rack (5.25); the solo rack of the splices (5.26); the order ∃K0 ∀s ∃z ∃b of Delivered (5.27).

### Dependencies

5.23 needs 3.15, 3.16, 4.20, 4.21, 4.22, PressureLawsAndTaggedPackets §2.1, PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8 and 4.9, RestrictionSpacesOfStationsPartVI §§1.1 and 1.2, HyperfiniteLengthCategoriesPartIII 2.6, HyperfiniteLengthCategoriesPartIII 2.7, InterpolationAtRetainedPlacesPartII §2.15, InterpolationAtRetainedPlacesPartII §5.28, InterpolationAtRetainedPlacesPartIII §5.24, InterpolationAtRetainedPlacesPartIII §5.25, InterpolationAtRetainedPlacesPartIII §5.26, InterpolationAtRetainedPlacesPartIV §2.6 and InterpolationAtRetainedPlacesPartIV §5.26. 5.24 needs 5.23, PressureLawsAndTaggedPackets §2.1, PressureLawsAndTaggedPacketsPartIII §3.7, RestrictionSpacesOfStationsPartVI §§1.3 and 1.4, RestrictionSpacesOfStationsPartII §3.16, RestrictionSpacesOfStationsPartII §4.18, RestrictionSpacesOfStationsPartII §5.19, InterpolationAtRetainedPlacesPartII §1.1, InterpolationAtRetainedPlacesPartII §1.9, InterpolationAtRetainedPlacesPartII §2.15, InterpolationAtRetainedPlacesPartII §5.28, InterpolationAtRetainedPlacesPartII §5.32, InterpolationAtRetainedPlacesPartIII §3.11, InterpolationAtRetainedPlacesPartIII §5.24, InterpolationAtRetainedPlacesPartIII §5.25 and InterpolationAtRetainedPlacesPartIII §5.26. 5.25 needs 5.24, GlobalAndLocalRegisters §5.13, RestrictionSpacesOfStationsPartIII §§2.9, 2.10 and 2.12, RestrictionSpacesOfStationsPartII §3.8, RestrictionSpacesOfStationsPartII §5.19, HyperfiniteLengthCategoriesPartII 5.14, HyperfiniteLengthCategoriesPartIII 2.7, InterpolationAtRetainedPlacesPartII §5.28, InterpolationAtRetainedPlacesPartIII §2.10, InterpolationAtRetainedPlacesPartIII §3.11, InterpolationAtRetainedPlacesPartIII §5.21 and InterpolationAtRetainedPlacesPartIII §5.24. 5.26 needs 5.24, 5.25, GlobalAndLocalRegisters §5.13, PressureLawsAndTaggedPackets §2.1, PressureLawsAndTaggedPacketsPartIII §3.7, HyperfiniteLengthCategories 2.5, InterpolationAtRetainedPlacesPartII §5.28, InterpolationAtRetainedPlacesPartII §5.33, InterpolationAtRetainedPlacesPartII §5.34, InterpolationAtRetainedPlacesPartIII §3.11, InterpolationAtRetainedPlacesPartIII §4.19, InterpolationAtRetainedPlacesPartIII §5.20, InterpolationAtRetainedPlacesPartIII §5.21, InterpolationAtRetainedPlacesPartIII §5.24 and InterpolationAtRetainedPlacesPartIII §5.25. 5.27 needs 5.23, 5.24, 5.25, 5.26, PressureLawsAndTaggedPackets §2.1, PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8 and 4.9, GlobalAndLocalRegisters §5.15, RestrictionSpacesOfStationsPartVI §§1.4 and 5.31, ObstructionToMixingPartIII §6.21, SimultaneousArithmeticRealization 3.15, SimultaneousArithmeticRealization 4.16, SimultaneousArithmeticRealization 4.17, HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategoriesPartV 1.2, InterpolationAtRetainedPlacesPartII §1.1, InterpolationAtRetainedPlacesPartII §2.15, InterpolationAtRetainedPlacesPartII §3.18, InterpolationAtRetainedPlacesPartII §3.19, InterpolationAtRetainedPlacesPartII §5.28, InterpolationAtRetainedPlacesPartII §5.32, InterpolationAtRetainedPlacesPartIII §3.11, InterpolationAtRetainedPlacesPartIII §3.12, InterpolationAtRetainedPlacesPartIII §5.26, InterpolationAtRetainedPlacesPartIV §2.11 and InterpolationAtRetainedPlacesPartIV §5.26.

## Downstream consumers

- RestrictionToSynchronizedIntervalsPartVIII: its production theorem (OAI26lib lean/OAI/NumberTheory/EllipticRank/Production.lean, production) composes the performance (5.27(c), or 5.27(d) without the class arguments) with the proofs of the six hypotheses and of PrismAPI and WAPI. Through it, the formal assemblies of RankAndOrderOfVanishing and ZerosOfEllipticLFunctions, and the repetition of the construction for TateShafarevichFiniteness, reach this roadmap.
- RestrictionToSynchronizedIntervalsPartII names the performance as the place where the delivery of interpolation data is proved from hypotheses.
- RestrictionSpacesOfStationsPartVI takes Fair(z) as the hypothesis of its headline; 5.23 proves it, under PrismAPI and WAPI, for the boats of every coloured printing of every run with OffBook, Starry and provisions. That roadmap is earlier in the order of supply and names this one in prose only.
- InterpolationAtRetainedPlaces, InterpolationAtRetainedPlacesPartIII and InterpolationAtRetainedPlacesPartIV name 5.23 (Launch), 5.27(a) (Virtuosity) and 5.27(c) (the performance) in their scopes as the places where these are proved; InterpolationAtRetainedPlacesPartIII defines Launch, the hall (its Ledger), Virtuosity, Delivered and Premiere.

## Scope and ownership

This roadmap owns:
- stops, stopMass and taper; stage doors and Focus; scanner panels, radios and scans; the horn, quay, charge, klaxon and alarm fee of an atlas; the payment relation Pays with its rules, attestation and Checks; Baffled (1.1);
- the mass of a sector in a slab (1.2); baffled payment and the baffled tune (1.3); fresh chambers (1.4); the comparison of two focused signals (1.5); the sounding (1.6);
- earshot, dialFee, fee and Bonus (2.7); sirens, delays, relays, trials, val_D and audibleTapes (2.8); the digit input and the clearing by crates (2.9); weighing a panel (2.10); Audible, the bull, halyards and braces (2.11);
- Cued, floods, mutes on a run and meters (3.12); lineups, sirens and locks on a run (3.13); Laden and the weight of a lock (3.14); sails, masts, SpanIso and the fleet (3.15); rafts (3.16);
- sessions and access (4.17); specimens, filter(b) and Truth (4.18); Same, waves, colours, masks and morse (4.19); Dot, the sonar and the sonar equivalence (4.20); flags, Dry, widen, the deep filter and Safe (4.21); deep colours, the beam, monochrome and duplex (4.22);
- the buoyant data of a run and the fairness of its boats (5.23); engagements (5.24); curtain calls and their showpiece (5.25); splices, the crank and posters (5.26); Virtuosity for the programs with ★Retail, the schedule and the performance (5.27).

The payment relation, its rules, radios, scans, scanner panels and the digit input (1.1(c)–(e), 2.9) belong with the probe calculus that PressureLawsAndTaggedPacketsPartIV uses inside the route of its §3.7, whose statement is the rebates Rebates(G); they are stated here for every setup whose flow satisfies the flow laws. The baffled tune (1.3(b)) is the form of that calculus for a signal confined to a sector, with the factor mass(k).

It cites and does not restate:
- internal types, transfer and legality (HyperfiniteLengthCategories §§2.4, 2.5 and 4.9–4.11); orders of magnitude, scales, the residue field and Ej (HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6 and 5.14); the legality of arrows, zones, images, kernels and products (HyperfiniteLengthCategoriesPartIII §§1.2 and 2.4); pins, zones, dimension, images and kernels, rank–nullity, and that a zone inside another of no smaller dimension equals it (HyperfiniteLengthCategoriesPartIII §§2.5–2.7); Ready (HyperfiniteLengthCategoriesPartV §1.2(d));
- cells, Λ, worlds, Hit and projections, tests, flows, contexts, Q, ent and the flow laws, WAPI, Probing and Laws (PressureLawsAndTaggedPackets §§1.1–1.8, 2.1, 2.2, 2.3 and 2.5); prisms, PrismAPI and its proof, WAPI from PrismAPI and its proof (PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8 and 4.9); the flow calculus, kits and estates, sectors, the angular measure, mass and fresh sector desks (PressureLawsAndTaggedPacketsPartIV §§1.1, 2.2, 5.10 and 5.11); decks and data processing (PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2);
- types on stations and rigs, and the capacity of a typed signal (ActivationOfProjectedProductsPartII §§1.2 and 1.3);
- stamps, reduction data and reductions (RestrictionSpacesOfStations §§1.6, 2.8, 5.17 and 5.18); widths, live slots, matrices, Pass, CheapB, fare, the pages, Pages, Gauges, MM, plus slots and the air (RestrictionSpacesOfStationsPartII §§1.1, 1.2, 3.8, 3.13, 3.16, 4.18 and 5.19); Sale, Sync, rooted and watered plates (RestrictionSpacesOfStationsPartIII §§2.9, 2.10 and 2.12); lengths and crates of a prism (RestrictionSpacesOfStationsPartIV §§1.1 and 2.9); atlases, scanners, lands, crates, Fl, O^I, fogs, the cloud, flags, pulses, volumes, rods, pens, winds, strokes, nibs, prunings, place flags, grounds, zip, ghosts, plain berths and Note (RestrictionSpacesOfStationsPartV §§1.1–1.6, 2.7–2.9, 3.10, 3.14 and 3.16); pixels, buoyant data, boats, Fair, Fair⁰, stitching, hoisting, Regatta and its proof (RestrictionSpacesOfStationsPartVI §§1.1–1.4 and 5.31);
- namings, commands, validity, tap, blind, stereo, wait, the meter and clearness, bundles and their capacity, the zone of a bundle, the mute and its laws, deliveries (GlobalAndLocalRegisters §§3.9, 3.10, 5.13, 5.14 and 5.15);
- dials, stages and theaters, Audience, Hospitality, Score and Uniform (SimultaneousArithmeticRealization §§2.7, 2.8, 2.9, 3.15, 4.16 and 4.17); the veto and the goal of the mixing obstruction (ObstructionToMixingPartIII §6.21);
- boxes of integers, rays, hearing, coefficient modules and blends, common denominators and the duo law (InterpolationAtRetainedPlaces §§2.7, 3.14, 5.16 and 5.17); soundstages, sceneries, productions, inked productions, Canopy, Privileges, provisions, flyers and tix, Retail, Choreography, OffBook, master and fold, NilSale, Spot, Size, Handy and the keys (InterpolationAtRetainedPlacesPartII §§1.1–1.3, 1.5, 1.9, 2.13, 2.15, 3.17–3.19, 5.28 and 5.32–5.34); the roof, scope laws, showpieces, souvenirs, Imprint, Signed, Premiere, Delivered, Virtuosity and the premiere theorem, cores, seats and apertures, curtained sceneries, sharp masks, panels, runs, cables, feeds, plain reads, tapped reads, axes, Starry, Span, Colored, Guard, boats, Launch and the hall, its Ledger (InterpolationAtRetainedPlacesPartIII §§2.10, 3.11, 3.12, 4.15, 4.16, 4.18, 4.19 and 5.20–5.26); released blends, the Size of widths, the theorem on sections, benches, listeners, card sounds and the theorem on cold slots (InterpolationAtRetainedPlacesPartIV §§1.3, 2.6, 2.11, 3.13, 4.15–4.17 and 5.26).

Already in the library: the filter calculus of 4.17–4.21 (Mathlib `Filter.atTop`, `Filter.bind`, `Filter.map`, `Filter.eventually_bind`, `Filter.eventually_map`, `Filter.eventually_congr`, `Filter.eventually_const`, `Filter.atTop_neBot`, `Filter.inter_mem`), the measure of a difference (Mathlib `MeasureTheory.measureReal_sdiff`), and the qualitative prime number theorem (Mathlib `Chebyshev.tendsto_theta_div_atTop`), which reaches the performance through the released albums and sharp masks of InterpolationAtRetainedPlacesPartIII and the theorem on cold slots of InterpolationAtRetainedPlacesPartIV and is a hypothesis of no statement here.

Boundaries:
- The six hypotheses of the performance are not proved here. The goal of the mixing obstruction is the theorem of ObstructionToMixingPartIII §6.21, from the NeedsSampling (its clause (e)) that the sampling theorem of SamplingFromExpandingNetsPartII §4.19(b) proves; Audience is proved by the realization theorem of SimultaneousArithmeticRealizationPartV §5.24(c); Hospitality by SimultaneousArithmeticRealization §4.16(b), from the modular prices of the star scene of ArithmeticTensorProductFormulaPartX §4.2; Uniform(K0) by SimultaneousArithmeticRealization §4.17(c); the readiness of the selection oracle by SimultaneousNearMinimizers §4.21; and a delivery is constructed in GlobalAndLocalRegistersPartV, in clause (d) of its section on the mill, the plant, the yield and the delivery. Their composition with the performance is the production theorem of RestrictionToSynchronizedIntervalsPartVIII, and no statement here asserts Delivered without the six hypotheses.
- Fair(z) is defined in RestrictionSpacesOfStationsPartVI, and Launch, the hall (its Ledger), Virtuosity, Delivered and Premiere in InterpolationAtRetainedPlacesPartIII; 5.23 and 5.27 prove them for the data built here and restate no definition.
- The library's intermediate objects in the routes marked T2 (the generators of radios, the twin coordinates, the released ranges, the tuning's mesh parameters) are named in the routes and not stated as sections.

## Exact supplier contracts

### From Mathlib

- `Filter.atTop`, `IsDirectedOrder`, `Filter.atTop_neBot` (atTop is proper on a nonempty directed preorder), `Filter.bind`, `Filter.map`, `Filter.eventually_bind`, `Filter.eventually_map`, `Filter.eventually_congr`, `Filter.eventually_const` (for a proper filter, a constant proposition holds eventually exactly when it holds), `Filter.inter_mem`: the sessions, the sonar and the deep filter (4.17, 4.20, 4.21).
- `MeasureTheory.measureReal_sdiff` (μ(s₁ ∖ s₂) = μ(s₁) − μ(s₂) for s₂ ⊆ s₁ measurable, μ(s₁) finite): 4.21(e).
- `Chebyshev.tendsto_theta_div_atTop`: named in the scope only.

### From Tau Ceti

Nothing is used.

### From TauCetiRoadmap.PressureLawsAndTaggedPackets

§1.1 (cells), §1.2 (Λ), §1.5 (worlds, labels, Hit, projections, carrying), §1.6 (reads, tests, their order), §1.7 (flows, contexts, Q, ent), §1.8 (the flow laws), §2.1 (WAPI), §2.2 (Sound and Probing), §2.3 (Grading), §2.5 (Laws), each as stated there.

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIII

§3.7 (prisms and PrismAPI), §3.8 (PrismAPI holds), §4.9(c)–(d) (WAPI from PrismAPI; WAPI holds).

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIV

§1.1 (the order on tests, monotonicity of costs, additive and bounded tests, the calculus of ent), §2.2 (kits and estates, estates defined under WAPI), §5.10 (sectors, faces, cones, the angular measure, mass, the polar form of Λ, mass as chamber weight), §5.11 (fresh sector desks with their chamber and wall clauses).

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartV

§1.1 (decks and their independent sums), §1.2 (rank, entropy and data processing, its clause (c)).

### From TauCetiRoadmap.ActivationOfProjectedProductsPartII

§1.2 (types on stations, the rig station of a context, sums and coordinates of typed maps), §1.3 (capacity: H_x(f) ≤ mass(K)·rangeLog f for a map of type K, its clause (d)).

### From TauCetiRoadmap.RestrictionSpacesOfStations

§1.6 (stamps and their ell), §2.8 (rolls ρ_t), §5.17 (reduction data, with the legality of red in (p, A, U), its clause (a)), §5.18 (reductions red_p, their dimensions and products).

### From TauCetiRoadmap.RestrictionSpacesOfStationsPartII

RestrictionSpacesOfStationsPartII §1.1 (widths, live slots, floorWide, slotCap, basic), §1.2 (matrices, Pass, CheapB, fare, atPrime), §§3.8 and 3.9 (the section and cold pages), §3.13 (MM), §3.16 (Pages), §4.18 (Gauges, its clause (c)), §5.19 (plus slots, the air and AirPage).

### From TauCetiRoadmap.RestrictionSpacesOfStationsPartIII

§2.9 (Sale), §2.10 (Sync), §2.12(b)–(c) (rooted and watered plates).

### From TauCetiRoadmap.RestrictionSpacesOfStationsPartIV

§1.1 (lengths of lattices of a prism), §2.9 (crates and their indices).

### From TauCetiRoadmap.RestrictionSpacesOfStationsPartV

§1.1 (atlases, chips, cells, scanners and their fit, k_A, K_p), §1.2 (lands, O^I, crates_j, Fl), §1.3 (the mesh measure and fogs), §1.4 (integrals of native integrands, the cloud, flags and shades), §1.5 (pulses and plays, with the representatives of its clause (d)), §1.6 (density and volume), §2.7 (rods, pens, r^*, time(d)), §2.8 (winds, strokes, nibs), §2.9 (prunings, place flags, the twin, grounds and zip), §3.10 (rooms, lit chips, ghosts and plain berths, its clause (b)), §3.14 (its clause (f)), §3.16 (Note).

### From TauCetiRoadmap.RestrictionSpacesOfStationsPartVI

§1.1 (pixels, buoyant data, boats), §1.2 (Fair with its pages and fields (1)–(20), and Fair⁰, its clause (d)), §1.3 (stitch and hoist), §1.4 (Regatta), §5.31 (Regatta holds).

### From TauCetiRoadmap.GlobalAndLocalRegisters

§2.6 (good worlds), §3.9 (bundles, Ore, capacity, projection), §3.10 (namings, commands, validity, tap, blind, stereo, wait, the meter, clearness, (i)–(iii)), §5.13 (the zone of a bundle, its clause (v)), §5.14 (the mute and its laws (ii)–(x)), §5.15 (deliveries, its clause (d)).

### From TauCetiRoadmap.HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII and HyperfiniteLengthCategoriesPartV

HyperfiniteLengthCategories §§2.4, 2.5, 4.9, 4.10 and 4.11 (internal types, transfer, legality, the legality of internal families); HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 4.10 and 5.14 (orders of magnitude, scales, the residue field, finite-support measures, Ej and EjS); HyperfiniteLengthCategoriesPartIII §1.2 (every arrow legal, its clause (a)), §2.4 (axiom (L): every zone legal, and images, kernels and products of zones legal), §§2.5–2.7 (pins, zones, the order on zones and their elements at a precision, dimension, rank–nullity, equality of nested zones of equal dimension); HyperfiniteLengthCategoriesPartV §1.2 (Ready, its clause (d)).

### From TauCetiRoadmap.SimultaneousArithmeticRealization and ObstructionToMixingPartIII

SimultaneousArithmeticRealization §2.7 (dials, with n ≥ 10^6), §§2.8 and 2.9 (stages, theaters, the units E and Z), §3.15 (Audience, its clause (e)), §4.16 (Hospitality, its clause (a)), §4.17 (Score(P, K0), whose first clause is Laws(P), and Uniform(K0), its clause (a)); ObstructionToMixingPartIII §6.21 (the veto, its clause (b), and the goal, its clause (d)). Audience, Hospitality and Uniform(K0) contain estates and are defined under WAPI.

### From TauCetiRoadmap.InterpolationAtRetainedPlaces, InterpolationAtRetainedPlacesPartII, InterpolationAtRetainedPlacesPartIII and InterpolationAtRetainedPlacesPartIV

InterpolationAtRetainedPlaces §2.7 (boxes of integers and their count), §3.14 (common denominators and twists), §5.16 (panes, rays, hearing, coefficient modules, blends, the played-ray inequalities of its clause (d)), §5.17 (the duo law, its clause (d)); InterpolationAtRetainedPlacesPartII §§1.1–1.3, 1.5, 1.9, 2.13, 2.15, 3.17–3.19, 5.28 and 5.32–5.34; InterpolationAtRetainedPlacesPartIII §§2.10, 3.11, 3.12, 4.15, 4.16, 4.18, 4.19 and 5.20–5.26; InterpolationAtRetainedPlacesPartIV §§1.3, 2.6, 2.11, 3.13, 4.15–4.17 and 5.26.

## References

- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, 2026 (M2): Definition 8.13 (p. 173), Section 8.3 (p. 184), Section 8.7 (p. 219), Theorem 15.1 (p. 399), Section 15.1.5 (p. 402), Definition 15.15 (p. 403), Section 15.2 (p. 406), Section 15.2.2 (p. 414).
- [OAI26BSD] OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, OpenAI Math Release preprint, 2026 (M1): Definition 3.42 (p. 63).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, folder lean/OAI/NumberTheory of the repository openai/math, commit 25d68c0, 2026: EllipticRank/Production.lean (production), EllipticRank/Ambient (Perform.lean, Delivered.lean, Premiere.lean and the folders Marina, Tide, Radio, Lighthouse and Foyer) and RankCircuits/Rectangle/Probe (Pays.lean, Radio.lean, Ray.lean, Scan.lean, Digit.lean).
