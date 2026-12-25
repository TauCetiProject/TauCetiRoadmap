# Roadmap: activation of projected products, part II

**Summary.** The programme this roadmap serves ends in three results that the source collection's formal assemblies reach from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (ZerosOfEllipticLFunctions); the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing); and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). Those assemblies take as one field of their data over a number field the *activation inequality*, a lower bound on the entropy of sums of sector projections of products of signals; ActivationOfProjectedProductsPartIII, ActivationOfProjectedProductsPartIV and ActivationOfProjectedProductsPartV prove it, under the world rules, for every studio whose costs carry, at an embedding of the field into ℂ_2, an arena that is a bank. This roadmap states the inequality and builds the angular calculus beneath it; it proves none of the three results.

The setting is that of ActivationOfProjectedProducts (Part I of this family) and of PressureLawsAndTaggedPacketsPartIV. A *station* is a ready reel of configurations over a scene, priced by costs over a number field; a *signal* is a map on the symbol space of an environment whose charts are priced by the stations of a kit. Every statement on stations and signals holds for every number field K, every scene, all costs over them, every kit and all units D, Z > 0; none assumes an estate, the world rules or a restriction on primes. A *sector* is a compact polyhedral set of slopes with interior, a *face* a linear form on the momentum space ℝ ⊕ ℝ^ι, and a map f on a station has *type K* when its solo price vanishes at every face that is ≤ 0 on K.

Its headline theorems:
- *Capacity.* If f has type K on a station x, its entropy H_x(f) is at most mass(K)·log #range(f), and its solo price at every face p is at most the positive-part angular integral of p over K times log #range(f).
- *The pivot.* If f and g, with values in one abelian group, have types K and L on a station and a nonzero face is ≤ 0 on K and ≥ 0 on L, then in every booth on the station, f is known wherever f + g is known.
- *The sandwich.* For polyhedral cones X, Y, Z of a finite-dimensional real space, a linear form positive on the nonzero points of X and Y, and linear forms a, b, c with c(p + q) ≤ a(p) + b(q) whenever p ∈ X, q ∈ Y, p + q ∈ Z and p + q has level 1, some linear form f satisfies f ≤ a on X, f ≤ b on Y and c ≤ f on Z.
- *The angular projection.* For a signal x with values in ℤ/m typed on some sector and any sector J, the projection proj_J(x) is typed on J, held wherever x is, additive up to agreement, agrees with x when x is typed on J, is transparent when x is typed on a sector whose interior misses that of J, and does not depend, up to agreement, on the choices made in defining it; for an apart family of sectors whose cones cover the interior of x's cone at level 1, x agrees with the sum of its projections.

Part I supplies environments, charts, traces, feet, the entropy at a foot and the permutations of roots in which signals are read; PressureLawsAndTaggedPacketsPartIV supplies reels, stations, labs and kits, sectors with their angular measure and mass, and fresh sector stations; PressureLawsAndTaggedPacketsPartII supplies configurations and the class of costs; ConvexAnalysisAndDuality supplies Fourier–Motzkin elimination along a finite-dimensional factor and the cut of a convex body by finitely many hyperplanes, which carry the sandwich and the splits of sectors.

Below, Layer 1 prices maps on a station through booths and offers, defines sector types, and proves copying, capacity, the Gaussian bounds on the rise, the pivot and the facts on fresh sector stations for all costs; Layer 2 defines studios, typed signals, realms with transparency and agreement, and proves that what every realm deduces may be appended to a trace for free; Layer 3 treats polyhedral cones, the hull and the sandwich, splits of sectors, and the angular projection with its algebra, refinement, products and partitions; Layer 4 defines activation problems and their certificates, states the activation inequality, and bridges typed inputs to fresh pads and projected outputs.

## Conventions

- **Sources and status.**
  - OAI26TSF is the manuscript, cited by printed numbers and pages. OAI26lib is its formal library at commit 25d68c0; its locators are paths followed by declaration names in plain type, abbreviated ER = lean/OAI/NumberTheory/EllipticRank, ANG = ER/ANG, AX = ER/Apex, GD = ER/Gate/Drum, DT = lean/OAI/NumberTheory/RankCircuits/DeskTheory. They are the library's names, not Lean names of this roadmap. Both texts are machine-written and unrefereed.
  - Every section carries a status. *T1*: the route written is complete from Mathlib, Tau Ceti, the cited sections and earlier sections. *T2*: the statement is exact; the route is an outline naming the library's steps in order with what each takes, and the detailed proof is the collection's at the files named. "Proved in the collection's Lean development" means that the library has a declaration with a closed term for the statement; nothing is built here, and no statement rests on the library being free of sorry. A section that only defines has status *definitions*; 4.17 is a *comparison*. No theorem here takes a hypothesis on the costs, the kit or the number field, such as the world rules or an estate: all hold for any costs, any kit and any number field.
- **Numbering.** The roadmaps that use this one cite its sections either by their ids or as §1–§17; here the minor id is that number, and each clause keeps its letter:

  | Cited as | Here | Subject |
  | --- | --- | --- |
  | §§1–5 | 1.1–1.5 | booths, solo prices and offers; sector types; copying and capacity; the rise; the pivot |
  | §§6–9 | 2.6–2.9 | studios and typed signals; vertical comparison and enabled splits; realms; soundness of free deductions |
  | §§10–13 | 3.10–3.13 | polyhedral cones, hulls and the sandwich; splits, slices and splices; the angular projection; refinement, products and partitions |
  | §§14–17 | 4.14–4.17 | activation problems and certificates; the activation inequality; fresh pads and outputs; what the manuscript states |

  Section 1.18 and the clauses 3.10(e), 3.12(e), 3.13(e) and 4.16(f) have no counterpart in that numbering.
- **The family.** ActivationOfProjectedProducts is Part I. Its sections are cited by the ids whose minor number is the number the family uses: 1.1 (environments, roots, declarations with argument, pad and residual, the symbol space Ω, first names, split pads), 1.2 (charts, legal declarations, sound charts, "eventually along charts", support on a set of roots, based tests, Enabled), 2.4 (chart prices, renamings of contexts), 2.5 (leads), 3.6 (traces, bills, the filter far), 3.7 (feet), 3.8 (discounts, appending at a fee, known from, live at, the Lipschitz rule), 4.9 (start traces), 4.11 (the entropy H_τ at a foot) and 5.12 (permutations of roots, seats), with their clause letters. PressureLawsAndTaggedPacketsPartIV is cited by its section ids 1.1, 2.2, 2.3, 5.10 and 5.11, and ActivationOfProjectedProductsPartIII by its section id 2.18. The sections of ActivationOfProjectedProducts that a section of this roadmap uses are named in its statement or route and, section by section and clause by clause, in the Dependencies paragraph of its layer and in the supplier contracts; the `*Needs:*` lines name the other prerequisites.
- **Slopes and faces.** ι is a finite set and d = #ι. Mom = ℝ^({∗} ⊔ ι) with the Euclidean inner product, p_∗ the coordinate at ∗ and e_∗ the form p ↦ p_∗; slopes are the points s of ℝ^ι and dir(s) = (1, s). A *face* is a continuous linear form on Mom (not a face of a polyhedron), p̂ its Riesz vector (Mathlib `InnerProductSpace.toDual`), and side(f) = {s : f(dir s) ≤ 0}. The *level* of p ∈ Mom is p_∗.
- **Sectors.** Sectors, their cones cone(K) = {r·dir(s) : r ≥ 0, s ∈ K}, their faces (the forms that cut them out other than 0, with −e_∗), normals, the angular measure ω on slopes, mass(K) = ω(K), the measure Λ on Mom with its density dens(R) at radius R, and the Gaussian measure γ of Mom are those of PressureLawsAndTaggedPacketsPartIV §5.10. K ⊆ L for sectors is inclusion of slope sets. A sector carries its finite set of cutting forms; every statement below holds for every such set.
- **Splits.** A *split* of a sector K by a face f is a pair of sectors (L, R), with any cutting forms, such that f ≠ 0, L = K ∩ side(f) and R = K ∩ side(−f) as sets of slopes; then L, R ⊆ K. 3.11(a) decides when a split exists, and slice(K, f) takes the split whose cutting forms are those of K with f, respectively −f, added.
- **Charts and sites.** A *chart* a is an apartment of the scene on the Euclidean space of ι (PressureLawsAndTaggedPacketsPartIV §5.10(f)); under it Mom is the floor space ℝ ⊕ ℝ^ι, ∗ the horizontal coordinate. Sites, core(r) = (r, 0), site maps, steps and mixes are those of PressureLawsAndTaggedPacketsPartII §1.1, recalled in ArithmeticTensorProductFormulaPartX §2.4. For a face p, here(p) = site_a(p̂).
- **Configurations, costs and tests.** Configurations, goodness, holding, record(p, f), pull-backs, scale_t and Mix_t are those of PressureLawsAndTaggedPacketsPartII §1.2, costs C over (S, K) with the flavours cold and fin(v) and their laws (among them copy) those of PressureLawsAndTaggedPacketsPartII §1.3. Reads, tests, exact tests and ≤ are those of PressureLawsAndTaggedPackets §1.6; flows, contexts, Q_c, ent_c and reveals those of PressureLawsAndTaggedPackets §1.7, the flow laws those of PressureLawsAndTaggedPackets §1.8, and desks with H_x those of PressureLawsAndTaggedPackets §1.9. rangeLog f = log #range(f) (PressureLawsAndTaggedPackets, Conventions). A *mode* v is cold or a finite place of K; its flavour is cold or fin(v), and its ports those of PressureLawsAndTaggedPackets §1.9.
- **Stations and prices.** Clocks, the horizon, reels, rolls, stocks, ready reels, stations, the price of a reel at a flavour under a configuration, labs with their laws (base, prod, pull, mono, free, convex, anchor, exact, shallow, diff) and the lab's price of a reel under a test, kits, the setup of a kit and heights ht are those of PressureLawsAndTaggedPacketsPartIV §2.2. The *rig* of a context c of a kit's flow is this roadmap's name for the product of the reels of the desks of c, with port to Ω_c, whose price by the kit's lab is the kit's cost of c at starts 0 in the setup of the kit (PressureLawsAndTaggedPacketsPartIV §2.2); the desks being stations, the rig is ready, hence a station, by the clause of the API of that section that products of ready reels are ready (DT/Kit.lean, Kit.rig_ready). For a station x and a mode v, price_v(T) is the price of the reel of x at the flavour of v under T, price_cold the cold price, H_x(f) = price_cold(record(core(1), f)) and e(x) = H_x(id).
- **Conventions with a witness.**
  - *Vertical faces.* here(d·e_∗) = core(d): the Riesz vector of d·e_∗ is d times the unit vector at ∗, whose site is (d, 0). So tap(f, d·e_∗) = record(core(d), f) (1.1(b), 2.7(a)), and tap(f, e_∗) is the record that H_x prices.
  - *Sides.* e_∗(dir s) = 1, so side(e_∗) = ∅ and side(−e_∗) is every slope. For d = 1 and f(p) = p₁ − p_∗, side(f) = {s ≤ 1}; type K asks solo prices to vanish at the faces ≤ 0 on K, and the opposite sign would exclude the identity of the fresh station of K (1.2, Checks).
  - *Boxes.* box(c, w) = {p : |p_k − c_k| ≤ w_k/2 for every k}, w the full widths: box((1, 0), (h, 1)) = {p : |p_∗ − 1| ≤ h/2, |p₁| ≤ 1/2}.
  - *The angular measure for d = 1.* ω has density (1/2)·(1 + s²)^(−3/2) on ℝ, so mass([−1, 1]) = 1/√2 ≈ 0.707107 and mass([0, 1]) = 1/(2√2) ≈ 0.353553 (PressureLawsAndTaggedPacketsPartIV §5.10, Checks).
- **Choices.** Two definitions use a choice, and every statement holds for every such choice: origin(x), a sector on which x is typed, chosen as a function of the set of sectors on which x is typed alone, so that signals typed on the same sectors have the same origin (3.12(b)); and the order in which the faces of a sector are listed (3.12(c)). 3.12(e) and 3.13(e) prove that the projection does not depend on them, up to agreement. The split pad uses no choice: a first name is unique when it exists (ActivationOfProjectedProducts §1.1(i)). slice(K, f) is not a choice: exactly one of its three cases holds (3.11(a)).
- **Junk values.** q_b(u) is defined as a limit along the horizon (Mathlib `Filter.limUnder`); 1.1(a) proves that the limit exists for good u, and every statement about q_b is made for good configurations.
- **Words with other meanings.** The angular projection proj_J is not the Witt projection proj_(G,U) of PressureLawsAndTaggedPackets §1.9. A *studio* (2.6) is not the studio of PressureLawsAndTaggedPacketsPartXII; a *booth* (1.1) is not the booth of a hall of InterpolationAtRetainedPlacesPartIII; the *blocks* of a certificate (4.14) are not the blocks of a job of ActivationOfProjectedProductsPartIV, *Ready* (4.15) is not the readiness of a coast there, and the certificates of 4.14 are not the balance certificates of ArithmeticTensorProductFormulaPartIV. The *pivot* (1.5) is not a pivot step of ActivationOfProjectedProductsPartIII §1.3, and the *rig* of a context is not a rig of SamplingFromExpandingNets. A *chart* a of the scene (above) is not a chart c of an environment, a finite set of spots (ActivationOfProjectedProducts §1.2); 2.6 uses both, with these letters.
- **Universes.** Sets of labels, alphabets, index sets of problems and certificates lie in the lowest universe, as in the library.
- **Formal statements.** `Suggested.lean` states the sandwich for polyhedral cones of 3.10(e) (`polyhedralCone_sandwich`), its polyhedral cones being the cones of Mathlib `PointedCone.DualFG` for the pairing of V with its dual space. The other headline theorems (capacity, the pivot, the angular projection, the activation inequality) are about stations, configurations, environments and traces, carriers of other roadmaps that the pinned libraries do not have, and are stated in this README only; so are the closure properties of 3.10(a), the trichotomy 3.11(a) and the knots and tangents of 4.14(e).

## Layer 1: booths and sector types on stations

This layer prices maps on a station through booths, the solo price and offers, defines the sector type of a map, and proves copying at a width price, capacity, the Gaussian bounds on the rise, the pivot, and the type, slope and height of fresh sector stations for all costs.

### 1.1 Booths, solo prices and offers

Let K be a number field, S a scene (PressureLawsAndTaggedPackets §1.1), C costs over (S, K), α a set of labels and a a chart. For a test t on α at the ports of a mode v, its *manifest* man(t) is the configuration Σ record(core(d), h) over its exact reads (d, h), and its *tape* the multiset of its probe reads; for an exact test y, widen(y) is y read as a test at the ports of v.

- A *booth* b on α is a station x on α, a mode v, a lab ℓ of C at the flavour of v with the ports of v, and a test t on α at those ports. A lab gives a real cost to an anchor, a configuration and a tape (PressureLawsAndTaggedPacketsPartIV §2.2).
- For a configuration u, q_b(u) is the limit along the horizon of the map that sends a clock s to the cost by ℓ, at anchor 0, of the configuration of the shot of the reel of x at s plus the pull-backs along the port of u and of man(t), with the tape of t pulled back along the port, minus the charge of that shot.
- The *cold booth* of x has mode cold, the simple cold lab and the test 0.
- For f : α → A and a face p, tap(f, p) = record(here(p), f) and the *solo price* is solo_x(f, p) = price_cold(tap(f, p)).
- For configurations u, w and a real c, w is *offered over u at price c* in b, Offer_b(u; w; c), if w is good and q_b(u + z + w) ≤ q_b(u + z) + c for every z with u + z good. f is *known* at p over u, Knows_b(u; f, p), if tap(f, p) is offered over u at 0.

**Statement.** Let b be a booth on the station x, and u, u′ good configurations.

(a) The limit defining q_b(u) exists; q_b(u) ≤ q_b(u + u′); q_b(u + record(p, f)) = q_b(u) when u holds f at p or p is the site 0; q_b(z) ≤ (1 − t)·q_b(u) + t·q_b(u′) for t ∈ [0, 1] and Mix_t(u, u′, z); some good u₀ has q_b(u) ≤ price_cold(u + u₀) for every good u; if t has no probe reads, q_b(u) = price_v(u + man(t)); the cold booth of x has q(u) = price_cold(u); and for an exact test y, the lab's price of the reel of x under widen(y) + t equals q_b(man(y)) − price_v(0).

(b) price_cold(0) = 0 and solo_x(f, p) ≥ 0; solo_x(f, s·p) = s·solo_x(f, p) for s ≥ 0, so solo_x(f, 0) = 0; price_cold(tap(f, p + r) + u) ≤ price_cold(tap(f, p) + u) + solo_x(f, r); and in every booth b on x, q_b(u + tap(f, p + r)) ≤ q_b(u + tap(f, p)) + solo_x(f, r).

(c) Offers weaken in the price; 0 is offered at 0; an offer over u is an offer over u + w′; Offer_b(u; w; c) and Offer_b(u + w; w′; c′) give Offer_b(u; w + w′; c + c′) and Offer_b(u; w′; c + c′); offers over u add, finite sums of offers too; Offer_b(u; w; c) with u good gives q_b(u + w) ≤ q_b(u) + c; offers at every price c′ > c give an offer at c; record(p, f) is offered at 0 over u when u holds f at p, and tap(f, 0) always; if w is offered at c and holds f at p, record(p, f) is offered at c; if g factors through f, an offer of record(p, f) is one of record(p, g); offers of record(p, f) at c and of record(p, g) at c′ give one of record(p, h) at c + c′ when h factors through (f, g); an offer of tap(f, p) at c gives one of tap(f, q) at c + solo_x(f, q − p); and in the cold booth, Offer(0; w; c) gives price_cold(w) ≤ c.

Route.
- (a) (T2). The cost of a lab has the laws base, prod, pull, mono, free, convex, anchor, exact, shallow and diff, fields of a lab in PressureLawsAndTaggedPacketsPartIV §2.2. The library's steps: for a test without probes the cost is that of C on the configuration with the manifest added, and costs grow with the test (DT/Meter.lean, Lab.meter_plain, Lab.meter_add); every test is dominated, uniformly in the configuration, by one without probes (DT/Meter.lean, Lab.meter_majorant), so the booth's values lie eventually between two families converging to prices of the reel, which are limits along the horizon (PressureLawsAndTaggedPacketsPartIV §2.2, API); a light map of clocks that is eventually in a compact set converges along the horizon (DT/Clock.lean, Light.compact). The inequalities come from the laws mono, free and convex at each clock; the cold bound from the dominating test and price_v ≤ price_cold (PressureLawsAndTaggedPacketsPartIV §2.2, API); the last identity from the lab's price of a ready reel (DT/Run.lean, Lab.pay_eq), the port of a ready reel being recoverable at anchor 0.
- (b) The laws of the reel are T2: price_cold(0) = 0 and the homogeneity of the cold price and its push inequality are PressureLawsAndTaggedPacketsPartIV §2.2, API (Roll.cold_zero, Stock.scale, Stock.price_push), with price_cold ≥ 0 and price_cold(T + scale_0 U) = price_cold(T) for good T, U from DT/Roll.lean (Roll.nonneg, Roll.collapse); Mix_s of taps holds by linearity of here, and Mix_s(scale_(1/(1−s)) u, scale_0 u, u) for every configuration u (DT/Push.lean, Push, Push.stationary). The booth inequality is T1: with c₀ = price_cold(tap(f, p) + u + u₀) and s ∈ (0, 1), Mix_s(tap(f, p), tap(f, p + r/s), tap(f, p + r)) and convexity give q_b(u + tap(f, p + r)) ≤ (1 − s)·q_b(u + tap(f, p)) + s·q_b(u + tap(f, p + r/s)) ≤ (1 − s)·q_b(u + tap(f, p)) + s·c₀ + solo_x(f, r) by the cold bound, the push inequality and homogeneity; let s → 0.
- (c) (T1) from (a) and (b), each item in one or two lines; the limit of prices by Mathlib `le_of_tendsto_of_tendsto` and density of ℝ.

Known: the booth inequality is a recession bound; ConvexAnalysisAndDuality §2.4 bounds f(x + d) − f(x) by the recession function of a convex function, and the one-variable argument is written out here because configurations are not a vector space.

*Needs:* PressureLawsAndTaggedPackets §§1.1, 1.6 and 1.9; PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3; PressureLawsAndTaggedPacketsPartIV §§2.2 and 5.10; ArithmeticTensorProductFormulaPartX §2.4; Mathlib `Filter.limUnder`, `le_of_tendsto_of_tendsto`.

Locators: OAI26lib ANG/Raw/Price.lean (Booth, Booth.q, Booth.plain, Booth.tendsto, Booth.cold_bound, Booth.mono, Booth.free, Booth.convex, Booth.pay_vertical), ANG/Raw/Solo.lean (tap, solo, solo_nonneg, solo_smul, solo_zero, solo_recede, Booth.recede), ANG/Raw/Offer.lean (Offer, Offer.weaken, zero, shift, step, add, then_offer, sum, cost, of_le_all, read, base, fetch, by_eq, fetch₂, copy, Knows), ANG/Raw/Type.lean (cold, cold_q, Offer.cold); proved in the collection's Lean development.

*Status:* definitions; (a) and the laws of the reel in (b) T2; the booth inequality of (b) and (c) T1.

**Checks.**

- *Prices of offers over good u are nonnegative.* Taking z = 0 and monotonicity, Offer_b(u; w; c) with u good gives q_b(u) ≤ q_b(u + w) ≤ q_b(u) + c, so c ≥ 0. With ≥ in place of ≤ in the definition, every c ≤ 0 would be a price at which every good w is offered, by monotonicity.
- *The cold booth at 0.* q(0) = price_cold(0) = 0, so in the cold booth Offer(0; w; c) reads price_cold(w) ≤ c, the last clause of (c).
- *Homogeneity at 0.* (b) at s = 0 gives solo_x(f, 0) = 0, consistent with tap(f, 0) = record(core(0), f) being offered at 0 in every booth.

### 1.2 Sector types on stations

For a station x on α, a sector K and f : α → A, f has *type K* on x, Type_x(K, f), if solo_x(f, p) = 0 for every face p with p(dir s) ≤ 0 for all s ∈ K. Types are taken for the chart a of 1.1.

**Statement.**

(a) If Type_x(K, f) and q(dir s) ≤ p(dir s) for s ∈ K, an offer of tap(f, p) at c in a booth on x gives one of tap(f, q) at c. Type_x(K, f) and p ≤ 0 on K (at dir s) give Knows_b(u; f, p) for every booth b on x and every u. Type_x(K, f) holds if and only if f is known at every such p over 0 in the cold booth of x.

(b) Types grow with K; constants have every type; a function of one or of two maps of type K has type K, and so do sums and differences; a function of a finite family of maps of type K, and a finite tuple of them, has type K.

(c) If e is the map of labels of an isomorphism of reels from the reel of x to that of y, then solo_x(f∘e, p) = solo_y(f, p) for every face p, so f∘e has type K on x if and only if f has it on y. On the product station of x and y, f∘pr₁ (f∘pr₂) has type K if and only if f has it on x (on y), and likewise for a coordinate of a finite product. For contexts c, d of a kit's flow, on their rig stations: if ρ is a renaming of c to d (ActivationOfProjectedProducts §2.4(h)), f∘ρ has type K on the rig of c if and only if f has it on the rig of d; a map on Ω_c × Ω_d has type K on the rig of c × d if and only if it has it on the product of the two rig stations; and for f on the alphabet of the i-th desk of c, f of the i-th symbol has type K on the rig of c if and only if f has it on that desk's station.

Route.
- (a), (b) (T1) from 1.1: copying costs solo_x(f, q − p) = 0 since (q − p)(dir s) ≤ 0 on K; the converse of the characterisation by 1.1(c) in the cold booth and solo ≥ 0; (b) by the rules for records and finite sums of offers in 1.1(c).
- (c) (T2), by laws of reels in the library: an isomorphism of reels (shots pulled back along a bijection of the reels' spaces, ports commuting with a bijection e of the alphabets) keeps the price at every flavour of a good configuration pulled back along e (DT/ReelIso.lean, Iso.price); on a product of reels the price of prod(T, U) is the sum of the prices, also over finite families (DT/ReelProduct.lean, Roll.price_prod; DT/Pi.lean, Reel.price_pi), with price_cold(0) = 0; the rig of a context is isomorphic to the product of the stations of its desks, the rig of a product of contexts to the product of the rigs, and a renaming of contexts gives an isomorphism of rigs (DT/Kit.lean, Kit.rig_ready; DT/Symmetry.lean, prod_iso; ER/LEX/Rename.lean, Rename.iso).

*Needs:* §1.1; PressureLawsAndTaggedPacketsPartIV §2.2.

Locators: OAI26lib ANG/Raw/Type.lean (Hue, Offer.move, Hue.mono, Hue.knows, Hue.knowsCold, Hue.make, Hue.const, Hue.by_eq, Hue.by_pair, Hue.add, Hue.sub, Hue.by_pi, Hue.pi), ANG/Raw/Product.lean (prodSt, rigSt, solo_iso, hue_iso, solo_fst, solo_snd, hue_fst, hue_snd, piSt, solo_pi, hue_pi, hue_rename); proved in the collection's Lean development.

*Status:* definition; (a), (b) T1; (c) T2.

**Checks.**

- *The sign convention.* On the fresh sector station x of K = [−1, 1] (d = 1) with two labels, e_∗ is ≥ 0 everywhere and solo_x(id, e_∗) = H_x(id) = e(x) = (1/√2)·log 2 ≈ 0.490129 > 0 (1.3(d) and 1.18, which this Check alone uses), while the identity has type K. A definition asking solo prices to vanish at the faces ≥ 0 on K would fail for the identity at e_∗.
- *Constants.* A constant f is held at every site by every configuration, so tap(f, p) is offered at 0 by 1.1(c) and solo_x(f, p) = 0 at every face: f has every type, including that of a sector disjoint from any given one.

### 1.3 Copying and capacity

For a sector K and a face p, the *rise* is rise_K(p) = ∫_K max(p(dir s), 0) dω(s). For finite sets U of faces, h_U(m) = max over q ∈ U of q(m). Let x be a station and f : α → A.

**Statement.**

(a) If solo_x(f, r) = 0 for every face r of K, U ⊆ V are finite sets of faces with U nonempty, p ∈ V, and f is known at every q ∈ U over u in the cold booth, then the cold booth offers tap(f, p) over u at (∫_K (h_V − h_U)(dir s) dω(s))·rangeLog f.

(b) Under the same hypothesis on the faces of K, solo_x(f, p) ≤ rise_K(p)·rangeLog f for every face p.

(c) Type_x(K, f) holds if and only if solo_x(f, r) = 0 for every face r of K.

(d) On the rig station of a context c of a kit's flow, H(f) = ent_c(f); and a station x, as a desk of a kit's setup, has the H_x of PressureLawsAndTaggedPackets §1.9 (the identity of slopes of ActivationOfProjectedProducts §1.2(a)). rise_K(e_∗) = mass(K) and solo_x(f, e_∗) = H_x(f), so Type_x(K, f) gives H_x(f) ≤ mass(K)·rangeLog f.

Route (T1; H = ent_c on a rig in (d) T2).
- (a) First, for finite sets P ⊆ Q of points of the floor space of a, P nonempty, and u holding f at the sites of P, the cold booth offers Σ over y ∈ Q of record(site_a(y), f) over u at (w(Q) − w(P))·rangeLog f, w the Gaussian width of ArithmeticTensorProductFormula §1.1: at each clock this is the law copy of PressureLawsAndTaggedPacketsPartII §1.3 at the cold flavour on the trial configuration, the port being onto, and then the limit along the horizon. For t ≥ 0 let camp_t(U) be t times the normals of K together with the Riesz vectors of U. Its records are offered at 0: at t·n̂ by copying from tap(f, 0) at cost t·solo_x(f, n) = 0 for a face n of K (1.1(b), (c)), on U by hypothesis. By the first step over u plus these records, composed with their offer (1.1(c)), the records on camp_t(V), hence tap(f, p), are offered over u at (w(camp_t V) − w(camp_t U))·rangeLog f. This tends to the displayed price as t → ∞ by PressureLawsAndTaggedPacketsPartIV §5.10(e), whose route goes through the width increment along the normals of a polyhedral cone (LowRankRandomizedAndTensorApproximation §3.6), and offers pass to limits of prices (1.1(c)).
- (b) (a) with U = {0}, V = {0, p} and u = 0, then the last clause of 1.1(c).
- (c) A face p ≤ 0 on K has rise_K(p) = 0, so (b) gives solo_x(f, p) = 0; conversely the faces of K are ≤ 0 on K.
- (d) dir(s)_∗ = 1, and here(e_∗) = core(1) (Conventions). H = ent_c on a rig is T2: the kit's cost of an exact read at the cold mode is the rig's cold price of its record (DT/Kit.lean, Kit.ent_eq; PressureLawsAndTaggedPacketsPartIV §2.2, API, the desk of a ready reel), and the desk form is the identity of slopes of ActivationOfProjectedProducts §1.2(a).

*Needs:* §§1.1 and 1.2; PressureLawsAndTaggedPacketsPartII §1.3; PressureLawsAndTaggedPacketsPartIV §§2.2 and 5.10; ArithmeticTensorProductFormula §1.1; PressureLawsAndTaggedPackets §§1.7 and 1.9.

Locators: OAI26lib ANG/Raw/Copy.lean (offer_copy, Offer.close, offer_sharp, rise, solo_le_rise, Hue.faces, Hue.of_faces, rise_vert, vert_solo, Hue.capacity); proved in the collection's Lean development.

*Status:* definitions; T1, the identity H = ent_c on a rig in (d) T2.

**Checks.**

- *The vertical face.* rise_K(e_∗) = ∫_K 1 dω = mass(K), and rise_K(−e_∗) = 0; for K = [−1, 1] (d = 1) the first is 1/√2 ≈ 0.707107.
- *A tilted face.* For K = [−1, 1] and p(m) = m₁, rise_K(p) = ∫_0^1 s·(1/2)(1 + s²)^(−3/2) ds = (1 − 1/√2)/2 ≈ 0.146447, below the bound 2‖p̂‖ = 2 of 1.4(a), which this Check alone uses.
- *U = V.* Then h_V − h_U = 0 and (a) offers tap(f, p) at 0, as the hypothesis already gives for p ∈ U.

### 1.4 Bounds on the rise

**Statement.** Let K be a sector and f, g faces.

(a) 0 ≤ rise_K(f) ≤ 2‖f̂‖.

(b) If f(dir s) ≤ 0 for s ∈ K, then ‖f̂‖·rise_K(f + g) ≤ 2‖ĝ‖².

Route (T1).
- By PressureLawsAndTaggedPacketsPartIV §5.10(d) with H = max(f, 0), rise_K(f) = √(2π)·∫ 1_(cone K)·max(f, 0) dγ, so rise_K(f) ≤ √(2π)·∫ h dγ for every integrable h ≥ 0 with h ≥ f on cone K (Mathlib `MeasureTheory.integral_mono_of_nonneg`).
- For m ∈ Mom, √(2π)·∫ |⟨m, z⟩| dγ(z) = 2‖m‖: ArithmeticTensorProductFormula §1.3(a) gives w({0, m}) = ‖m‖, that is √(2π)·∫ ⟨z, m⟩⁺ dγ = ‖m‖, and |t| = t⁺ + (−t)⁺ with γ symmetric.
- (a): h = |f|.
- (b): h = |f + g| + |f − g| − 2|f| ≥ 0. For reals A ≤ 0 and B, max(A + B, 0) ≤ |A + B| + |A − B| + 2A: if A + B ≤ 0 the right side is ≥ |2A| + 2A = 0, and otherwise B > 0 ≥ A and it equals 2(A + B). On cone K, f ≤ 0, so rise_K(f + g) ≤ 2(x + y − 2n) with n = ‖f̂‖, x = ‖f̂ + ĝ‖, y = ‖f̂ − ĝ‖. Adding (x − n)² ≥ 0, (y − n)² ≥ 0 and x² + y² = 2n² + 2‖ĝ‖² (Mathlib `parallelogram_law_with_norm`) gives n(x + y − 2n) ≤ ‖ĝ‖².

*Needs:* ArithmeticTensorProductFormula §§1.1 and 1.3; PressureLawsAndTaggedPacketsPartIV §5.10; Mathlib `ProbabilityTheory.stdGaussian`, `MeasureTheory.integral_mono_of_nonneg`, `parallelogram_law_with_norm`.

Locators: OAI26lib ANG/Raw/Rise.lean (rise_nonneg, rise_le, rise_quadratic), DT/Gaussian.lean (Gaussian.abs_projection); proved in the collection's Lean development.

*Status:* T1.

**Checks.**

- *Degenerate faces.* f = 0 makes (b) read 0 ≤ 2‖ĝ‖²; f = −e_∗ and g = 0 give 0 ≤ 0.
- *A computed case.* For K = [−1, 1] (d = 1), f(m) = m₁ − m_∗ (≤ 0 on K) and g = e_∗: f + g = m₁, so ‖f̂‖·rise_K(f + g) = √2·(1 − 1/√2)/2 ≈ 0.207107 ≤ 2‖ĝ‖² = 2. Without the hypothesis f ≤ 0 on K the bound fails: for f = c·e_∗ with c > 0 and g = 0, the left side is c·c·mass(K) > 0 = 2‖ĝ‖².

### 1.5 The pivot

Let b be a booth on the station x and u a configuration.

**Statement.**

(a) Offers of tap(f, p) at c and of tap(f, q) at c′ give one of tap(f, (1 − s)p + sq) at (1 − s)c + sc′ for s ∈ [0, 1]; so the faces at which f is known over u form a convex set.

(b) If w is offered over u at some price, and every price e > c at which w is offered has an offered price below it, then w is offered at c.

(c) Let A be an abelian group, f, g : α → A with Type_x(K, f) and Type_x(L, g), and r ≠ 0 a face with r(dir s) ≤ 0 for s ∈ K and r(dir s) ≥ 0 for s ∈ L. If f + g is known at p over u, so is f.

Route (T1) from §§1.1–1.4.
- (a) Convexity of q_b (1.1(a)) with Mix_s of taps.
- (b) If w is not offered at c, every offered price exceeds c; the infimum of the offered prices is offered (1.1(c)), and the hypothesis there contradicts minimality.
- (c) *Step 1:* if moreover f + g is known at p + r, then f is known at p. f is offered at p at solo_x(f, p) (copying from tap(f, 0)); by (b) it suffices, given an offer at e > 0, to offer f at p below e. By 1.3(b) and 1.4(b), solo_x(f, r + sp) ≤ 2s²‖p̂‖²·rangeLog f/‖r̂‖ < s·e for some s ∈ (0, 1). Mixing with tap(f, 0), f is offered at (1 − s)p at (1 − s)e; copying, at p + r at (1 − s)e + solo_x(f, r + sp); with f + g known there, g is offered at p + r at that price and at p (type L, p ≤ p + r on L, 1.2(a)); with f + g known at p, f is offered at p below e. *Step 2:* with B ≥ r(dir s) on L (L is compact) and w = −max(B, 0)·e_∗, w and w + r are ≤ 0 on K and on L, so f, g and f + g are known at both (1.2(a)). For s ∈ (0, 1), by (a), f + g is known at P_s = (1 − s)p + sw and at P_s + s·r; Step 1 applied to the face s·r gives f at P_s, and copying gives f offered at p at s·solo_x(f, p − w), which tends to 0; then the last clauses of 1.1(c).

*Needs:* §§1.1, 1.2, 1.3 and 1.4.

Locators: OAI26lib ANG/Raw/Pivot.lean (rangeLog_nonneg, Offer.mix, Offer.mix_free, Offer.discount, small, tilted, Offer.pivot); proved in the collection's Lean development.

*Status:* T1.

**Checks.**

- *r ≠ 0 is needed.* On a station x with e(x) > 0 (the fresh sector station of 1.18, which this Check alone uses, on [−1, 1] with alphabet ℤ/2 has e(x) ≈ 0.490129), let f = g = id in ℤ/2: both have type K = [−1, 1], and f + g = 0 is known everywhere. With r = 0 every other hypothesis of (c) holds, yet f is not known at e_∗ over 0 in the cold booth, since solo_x(id, e_∗) = e(x) > 0 (1.1(c), 1.3(d)).
- *Mixing prices.* By (a), offers of tap(f, 0) at 0 and of tap(f, e_∗) at H_x(f) give tap(f, e_∗/2) at H_x(f)/2, which 1.1(b) gives as solo_x(f, e_∗/2) = H_x(f)/2 by homogeneity.

### 1.18 Fresh sector stations for all costs

Let F be a number field, S a scene, C costs over (S, F), a a chart of S on ι, K a sector with any cutting forms and A a finite nonempty set. The fresh sector station x on K with alphabet A is that of PressureLawsAndTaggedPacketsPartIV §5.11: the crown reel of the normals of K, promoted to a ready reel.

**Statement.** The identity of A has type K on x; e(x) = mass(K)·log #A; and ht(x) = 0.

These three facts belong in PressureLawsAndTaggedPacketsPartIV Layer 5, beside PressureLawsAndTaggedPacketsPartIV §5.11, which states their form for the desk of a kit with an estate (its clause (a) under the world rules, its clause (b) without them); they are stated here for all costs, with no kit, estate or world rules, and PressureLawsAndTaggedPacketsPartIV §5.11(b) is their case for the desk of such a kit.

Route (T2 for the three facts on the reels; the type T1 from them). On the crown reel of the normals of K, the record of the identity at the site of each normal has cold price 0, and the slope is weight(normals K)·log #A (DT/Crown.lean, Aperture.free, Aperture.entropy); the promotion to a ready reel keeps both (DT/Ray.lean, Stock.promote_ray; DT/Flight.lean, Stock.promote, Stock.promote_e) and has height 0 (DT/Crown.lean, Aperture.height); and weight(normals K) = mass(K) (PressureLawsAndTaggedPacketsPartIV §5.10(f); ER/Apex/Wind/Fresh.lean, weight_eq_mass). The site of the normal of a face n of K is here(n), so the first fact says that solo_x(id, n) = 0 at every face n of K, and 1.3(c) gives the type.

*Needs:* §§1.2 and 1.3; PressureLawsAndTaggedPackets §1.1; PressureLawsAndTaggedPacketsPartII §1.3; PressureLawsAndTaggedPacketsPartIV §§2.2, 5.10 and 5.11.

Locators: OAI26lib ANG/Pads.lean (fresh_hue, fresh_e, fresh_ht); proved in the collection's Lean development for all costs, every chart and every sector.

*Status:* T2 for the three facts on the crown reel and its promotion; the type T1 from them by 1.3(c).

**Checks.**

- *No slopes.* For ι empty there is one sector, of mass 1, and the fresh station on it with alphabet A has e = log #A and height 0, the values of the fresh desk of PressureLawsAndTaggedPackets §2.3.
- *The interval.* For d = 1, K = [−1, 1] and two labels, e(x) = (1/√2)·log 2 ≈ 0.490129, the value PressureLawsAndTaggedPacketsPartIV §5.11 (Checks) gives for the desk; a slope of log #A without the factor mass(K) would give log 2 ≈ 0.693147, which is the value for ι empty only.
- *Redundant cutting forms.* Adding to the forms of K a nonzero form f ≤ 0 on K adds a normal but leaves the chamber {q : g(q) < 0 for every face g} unchanged, since f < 0 on the interior of cone(K) (a nonzero linear form that is ≤ 0 on a cone cannot vanish at an interior point); so the crown reel changes but weight(normals K) = mass(K) still, and e(x) = mass(K)·log #A whatever the cutting forms.

### Examples

The vertical faces d·e_∗ and their taps at core(d); the interval [−1, 1] with mass 1/√2, the rise (1 − 1/√2)/2 of p(m) = m₁ and the bound of 1.4(b) at f(m) = m₁ − m_∗; the identity of a fresh sector station as a map of type K and the failure of the pivot at r = 0.

### Dependencies

1.1 needs PressureLawsAndTaggedPackets §§1.1, 1.6 and 1.9, PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3, PressureLawsAndTaggedPacketsPartIV §§2.2 and 5.10, and ArithmeticTensorProductFormulaPartX §2.4. 1.2 needs 1.1, PressureLawsAndTaggedPacketsPartIV §2.2 and ActivationOfProjectedProducts §2.4. 1.3 needs 1.1, 1.2, PressureLawsAndTaggedPacketsPartII §1.3, PressureLawsAndTaggedPacketsPartIV §§2.2 and 5.10, ArithmeticTensorProductFormula §1.1, PressureLawsAndTaggedPackets §§1.7 and 1.9 and ActivationOfProjectedProducts §1.2. 1.4 needs ArithmeticTensorProductFormula §§1.1 and 1.3 and PressureLawsAndTaggedPacketsPartIV §5.10. 1.5 needs 1.1–1.4. 1.18 needs 1.2, 1.3, PressureLawsAndTaggedPackets §1.1, PressureLawsAndTaggedPacketsPartII §1.3 and PressureLawsAndTaggedPacketsPartIV §§2.2, 5.10 and 5.11. 1.1 uses the charts of clause (f) of PressureLawsAndTaggedPacketsPartIV §5.10; 1.3 uses clauses (e) and (f) of PressureLawsAndTaggedPacketsPartIV §5.10; 1.4 uses clauses (d) and (f) of PressureLawsAndTaggedPacketsPartIV §5.10; 1.18 uses clause (f) of PressureLawsAndTaggedPacketsPartIV §5.10; 1.2(c) uses the renamings of ActivationOfProjectedProducts §2.4(h); 1.3(d) uses the identity of slopes of ActivationOfProjectedProducts §1.2(a).

## Layer 2: studios, typed signals and free deductions

This layer defines studios and the environment they carry, typed signals with their closure properties, realms of deduction with transparency and agreement, and proves that what every realm deduces may be appended to a trace for free.

### 2.6 Studios and typed signals

(a) A *studio* E on ι is a number field K, a scene S, costs C over (S, K), a kit of C, a chart a of S on ι, and reals D, Z > 0. A *kind* is (m, L, R) with m ≥ 1 and L, R sectors. The environment E.lex is the environment of ActivationOfProjectedProducts §1.1(a) with the field, scene, costs, kit, D and Z of E, these kinds, argument and output alphabets ℤ/m, pad alphabet ℤ/m × ℤ/m, pad station the product of the fresh sector stations on L and on R with alphabet ℤ/m (PressureLawsAndTaggedPacketsPartIV §5.11), and residual(x, (p₁, p₂)) = x − p₁ − p₂; Ω_E is its symbol space. For a chart c of E.lex (ActivationOfProjectedProducts §1.2(a)), gallery(c) is the rig station of c's context.

(b) A signal f : Ω_E → A is *typed* on a sector K, Typed(K, f), if f is supported on all roots and f∘emb_c has type K on gallery(c) eventually along charts (ActivationOfProjectedProducts §1.2(c): for all sound charts containing some sound chart; below also "in all large sound charts"). Typed(K, f) is monotone in K and closed under functions of one or two typed signals, constants, sums, differences, products, finite sums and finite tuples. For every chart c on whose spots f depends, f∘emb_c has type K on gallery(c). A function of the symbol of a spot lying in all large sound charts that has type K on the spot's station is typed on K (for a root with no condition: a root lies in all large sound charts, since the chart of a root is sound and so is a union of sound charts, ActivationOfProjectedProducts §1.2(i)). For a seat of a station (ActivationOfProjectedProducts §5.12(c)), a function of type K on the station gives a typed signal. Typed(K, f∘π) holds if and only if Typed(K, f) does, for every permutation π of the roots (ActivationOfProjectedProducts §5.12(a)).

(c) On the pad station of a kind (m, L, R), the product of the fresh sector stations on L and on R with alphabet ℤ/m, the two coordinates have types L and R, the height is 0 and e = (mass L + mass R)·log m. For a split (L, R) of K, mass(K) ≤ mass(L) + mass(R), so mass(K)·log m is at most e of that pad.

Route.
- (b) (T1) from 1.2 through the chart filter, except: for disjoint charts the gallery of the union is isomorphic as a reel to the product of the galleries, through the renaming of ActivationOfProjectedProducts §2.4(h), so 1.2(c) moves types between c, d and c ∪ d; spots, roots, seats and permutations (through the renaming ρ_c of ActivationOfProjectedProducts §5.12(b)) by isomorphisms of reels (T2 for these isomorphisms).
- (c) (T2 for the facts on products, the rest T1). Pads: the two fresh sector stations have the identity of types L and R, heights 0 and slopes mass(L)·log m and mass(R)·log m (1.18); on a product of two stations e is the sum of the e's and the height is ≥ 0 and at most the sum of the heights (PressureLawsAndTaggedPacketsPartIV §2.2, API: ht_nonneg, ht_prod; DT/Chase.lean, Roll.e_prod), with 1.2(c) for the types. The split: K ⊆ L ∪ R and ω is subadditive; the masses depend on the slope sets only, so the inequality holds whatever the cutting forms of L and R.

*Needs:* §§1.2, 1.3 and 1.18; PressureLawsAndTaggedPackets §1.1; PressureLawsAndTaggedPacketsPartII §1.3; PressureLawsAndTaggedPacketsPartIV §§2.2, 5.10 and 5.11.

Locators: OAI26lib ANG/Studio.lean (Studio, Studio.Kind, Studio.lex, gallery, Typed), ANG/Typed.lean (Typed.mono, by_eq, map, constant, const, pair, by_pair, zero, neg, add, sub, mul, sum, tuple, pi, hue_superset, Typed.every, hue_spot, Typed.spot), ANG/Pads.lean (pad_l, pad_r, pad_ht, pad_e, Split.mass_le, Split.budget), ANG/Perm.lean; proved in the collection's Lean development.

*Status:* definitions; (b) T1, the isomorphisms of reels T2; (c) T2 for the facts on products, the rest T1.

**Checks.**

- *A pad that is exact.* For K = [−1, 1] (d = 1), the split by f(m) = m₁ gives L = [−1, 0] and R = [0, 1] with mass 1/(2√2) each, so the pad of (2, L, R) has e = (1/√2)·log 2 ≈ 0.490129 = mass(K)·log 2: the inequality of (c) is an equality here, the common boundary {0} being ω-null.

### 2.7 Vertical comparison and enabled splits

**Statement.**

(a) tap(f, d·e_∗) = record(core(d), f); solo_x(f, d·e_∗) = 0 for d ≤ 0; and f known at e·e_∗ over u is known at d·e_∗ for d ≤ e.

(b) Let k be a kit of costs C over (S, K), c a context of its flow, a a chart, s ∈ ℝ, v a mode and X, Y exact tests on Ω_c. Suppose that for every booth b whose station is the rig of c and every configuration u, if each read (d, h) of Y has h known at (d − s)·e_∗ over u, then so has each read of X. Then Q_c(v, s, widen(Y + X) + T) ≤ Q_c(v, s, widen(Y) + T) for every test T at the ports of v, all starts equal to s.

(c) If x : Ω_E → ℤ/m is typed on K and (L, R) is a split of K by a face f, the kind (m, L, R) is enabled at x (ActivationOfProjectedProducts §1.2(c)).

Route.
- (a) here(d·e_∗) = core(d) (Conventions). For d ≤ 0 (T2): for a station's reel, adding the record of any map at core(d) changes no price of a good configuration, the port of a ready reel being recoverable at every depth ≤ 0 (DT/Run.lean, Ready.anchor; DT/Flight.lean, Roll.record_free), and price_cold(0) = 0. The last clause by copying (1.1(c), T1).
- (b) (T2). Take the booth (rig of c, v, the lab of k at v, T shifted by −s) and u the manifest of Y shifted by −s, which holds the reads of Y; the hypothesis gives the reads of X known, so the manifest of X shifted by −s is offered at 0. Q_c(v, s, widen(Z) + T) = q_b(man(Z shifted by −s)) − price_v(0) for every exact Z, by translation invariance (PressureLawsAndTaggedPacketsPartIV §1.1(c), the kit's flow having the flow laws by PressureLawsAndTaggedPacketsPartIV §2.3(a)) and the last identity of 1.1(a), the kit's cost of c being its lab's price of the rig (PressureLawsAndTaggedPacketsPartIV §2.2).
- (c) (T1). x is supported on all roots, being typed. The four clauses of legality (ActivationOfProjectedProducts §1.2(b)) for the declaration of a first name of x: nonconstancy from the definition of a first name (ActivationOfProjectedProducts §1.1(d)); pad height 0 (2.6(c)); capacity: the residual x − pad₁ − pad₂ has type K on every chart that x uses and that carries the declaration, so its entropy is at most mass(K)·log m, which is at most e of the pad (1.3(d), 2.6(c); rangeLog ≤ log m for maps into ℤ/m); recovery: by (b), in a booth on the rig with x and the residual z known at a vertical face, pad₁ + pad₂ = x − z is known, the pivot (1.5(c)) with the face f gives pad₁, then pad₂ and the pad by fetching (1.1(c)).

*Needs:* §§1.1, 1.2, 1.3, 1.5 and 2.6; PressureLawsAndTaggedPackets §§1.6, 1.7, 1.8 and 1.9; PressureLawsAndTaggedPacketsPartIV §§1.1, 2.2 and 2.3.

Locators: OAI26lib ANG/Vertical.lean (tap_vert, solo_down, Offer.down, vertical), ANG/Enable.lean (rangeLog_zmod, recover, Split.enabled); proved in the collection's Lean development.

*Status:* (c) and the last clause of (a) T1; (b) and the clause d ≤ 0 of (a) T2.

**Checks.**

- *Depth 0.* At d = 0, (a) reads solo_x(f, 0) = 0, which 1.1(b) gives by homogeneity; at d = 1 the face is e_∗ and solo_x(f, e_∗) = H_x(f) > 0 for the identity of a station with e > 0, so the clause d ≤ 0 cannot be extended to d > 0.
- *X = 0.* With X the empty test the hypothesis of (b) is vacuous and the conclusion is an equality.

### 2.8 Realms, transparency and agreement

A *profile* is a map P from ℝ (the depth of a common floor) to faces; vert(d) is the constant profile d·e_∗. A *realm* of the studio E is a predicate Holds(x, P), for every set A, signal x : Ω_E → A and profile P, with six rules:
- *ground*: Holds(x, t ↦ t·e_∗);
- *move*: Holds(x, P), Typed(K, x) and Q(t)(dir s) ≤ P(t)(dir s) for all t and all s ∈ K give Holds(x, Q);
- *down*: Holds(x, vert(a)) and b ≤ a give Holds(x, vert(b));
- *read*: if x is determined by finitely many y_i with Holds(y_i, P), then Holds(x, P);
- *pivot*: for x, y into an abelian group, typed on K and on L, and a face f ≠ 0 with f(dir s) ≤ 0 on K and ≥ 0 on L, Holds(x + y, P) gives Holds(x, P);
- *declaration*: for a declaration a of E.lex lying in all large sound charts and d : ℝ → ℝ, Holds(res_a, t ↦ d(t)·e_∗).

x is *held at depth d* if Holds(x, vert(d)); a realm *has* an exact test X if each read (d, h) of X is held at d. x is *transparent* if every realm holds x at every profile; for x, y into an abelian group, x *agrees* with y, x ≡ y, if x − y is transparent.

**Statement.** In a realm, constants are held at every profile, and functions, pairs, sums, differences, products, finite tuples and finite sums of held signals are held. Transparent signals are closed under functions and sums. ≡ is an equivalence relation, compatible with negation, sums, finite sums and additive homomorphisms; signals that agree are held alike; x ≡ 0 if and only if x is transparent.

Route (T1): the rule read and the definitions.

*Needs:* §2.6.

Locators: OAI26lib ANG/Realm.lean (Temp, vert, Realm, Black, Agree, Realm.Held, Realm.Has, Holds.const, constant, zero, by_eq, map, by_pair, pair, neg, add, sub, mul, pi, sum, Black.const, Black.map, Black.add, Agree.refl, Agree.symm, Agree.trans, Agree.holds, Agree.black, Agree.neg, Agree.add, Agree.sub, Agree.map, Agree.sum); proved in the collection's Lean development.

*Status:* definitions; T1.

**Checks.**

- *Constants are transparent.* A constant is determined by the empty family, so the rule read holds it at every profile in every realm. Hence any two constants with values in one abelian group agree, and x ≡ x + c for every signal x and constant c, since x − (x + c) = −c.

### 2.9 Soundness of free deductions

**Statement.** Let τ be a trace of E.lex and X, Y exact tests on Ω_E (ActivationOfProjectedProducts §3.6(b)). If every realm that has Y has X, then X may be appended to Y at fee 0 in τ (ActivationOfProjectedProducts §3.8).

Route (T2). One realm for Y: Holds(x, P) if, for all large sound charts c, every w and all large z, in every booth on gallery(c) and over every configuration in which each read (d, h) of lead_c(w, z) + Y (ActivationOfProjectedProducts §2.5) has h∘emb_c known at D·(d + 2w)·e_∗, x∘emb_c is known at the face D·(P(−2w) + 2w·e_∗). The rules: ground is the tap at 0 (1.1(c)); move is 1.2(a) with the eventual type; down is 2.7(a); read sums offers and fetches (1.1(c)); pivot is 1.5(c); declaration: the lead holds its residual at depth z, large enough, then down. This realm has Y, hence X. Along the filter far (ActivationOfProjectedProducts §3.6(b)) the clock coordinates at #rows and #rows + 1 give w and z; 2.7(b) at the common start −2w compares the chart prices with and without X; reordering the frozen rows of the bill gives bill(widen(Y + X) + T) ≤ bill(widen(Y) + T) at every mode, hence the discount for every δ > 0.

*Needs:* §§1.1, 1.2, 1.5, 2.6, 2.7 and 2.8.

Locators: OAI26lib ANG/May.lean (LocalHas, shift, Sound.Holds, move, read, key, realm, has, valid, compare, may); proved in the collection's Lean development.

*Status:* T2.

**Checks.**

- *Y = X.* Every realm that has Y has Y, and appending Y to Y at fee 0 is the reflexivity of appending (ActivationOfProjectedProducts §3.8).

### Examples

The split pad of (2, [−1, 0], [0, 1]) with e = mass([−1, 1])·log 2; the one sector of the empty slope space; constants as transparent signals.

### Dependencies

2.6 needs 1.2, 1.3, 1.18, PressureLawsAndTaggedPackets §1.1, PressureLawsAndTaggedPacketsPartII §1.3, PressureLawsAndTaggedPacketsPartIV §§2.2, 5.10 and 5.11 and ActivationOfProjectedProducts §§1.1, 1.2, 2.4 and 5.12. 2.7 needs 1.1, 1.2, 1.3, 1.5, 2.6, PressureLawsAndTaggedPackets §§1.6, 1.7, 1.8 and 1.9, PressureLawsAndTaggedPacketsPartIV §§1.1, 2.2 and 2.3 and ActivationOfProjectedProducts §§1.1 and 1.2. 2.8 needs 2.6 and ActivationOfProjectedProducts §§1.1 and 1.2. 2.9 needs 1.1, 1.2, 1.5, 2.6, 2.7, 2.8 and ActivationOfProjectedProducts §§1.2, 2.4, 2.5, 3.6 and 3.8. By clause: 2.6 uses ActivationOfProjectedProducts §§1.1(a), 1.2, 2.4(h) and 5.12(a)–(c); 2.7 uses ActivationOfProjectedProducts §§1.1(d), 1.2(b) and 1.2(c) and PressureLawsAndTaggedPacketsPartIV §§1.1(c) and 2.3(a); 2.8 uses ActivationOfProjectedProducts §§1.1(c) and 1.2(c); 2.9 uses ActivationOfProjectedProducts §§1.2(c), 2.4, 2.5, 3.6(b), 3.6(i) and 3.8.

## Layer 3: polyhedral cones, splits and the angular projection

This layer treats polyhedral cones in a real normed space, the hull of two sectors and the sandwich, the three ways a face meets a sector, and the angular projection with its algebra, refinement, products and partitions.

### 3.10 Polyhedral cones, hulls and the sandwich

In a real normed space A, a set s is a *polyhedral cone* if s = {x : f(x) ≤ 0 for every f ∈ T} for a finite set T of continuous linear forms. In finite dimension these are the cones of Mathlib `PointedCone.DualFG` for the pairing of the space with its dual: the cone {x : φ(x) ≥ 0 for every φ ∈ S} of a finite set S of linear forms is the polyhedral cone of T = −S.

**Statement.**

(a) Half-spaces {f ≤ 0}, intersections, and preimages under continuous linear maps of polyhedral cones are polyhedral cones; so is {x : ∃ t ∈ ℝ, x + t·a ∈ s} for a ∈ A, and {x : ∃ y, (x, y) ∈ s} for a polyhedral cone s ⊆ A × B with B finite-dimensional. The cone of a sector is the polyhedral cone of its faces.

(b) The *hull* of sectors K, L is the set of slopes s with dir(s) − p ∈ cone(L) for some p ∈ cone(K). It is a sector containing K and L and contained in every sector containing both, so its slope set is the convex hull of K ∪ L; every point of its cone is p + q with p ∈ cone(K) and q ∈ cone(L), and every such sum lies in it; each interior point of its cone is a sum of interior points of cone(K) and cone(L); it lies in side(f) if K and L do.

(c) *Sandwich.* For sectors X, Y, Z and faces a, b, c with c(p + q) ≤ a(p) + b(q) whenever p ∈ cone(X), q ∈ cone(Y), p + q ∈ cone(Z) and (p + q)_∗ = 1, some face f has f(dir s) ≤ a(dir s) for s ∈ X, f(dir s) ≤ b(dir s) for s ∈ Y and c(dir s) ≤ f(dir s) for s ∈ Z.

(d) For disjoint sectors X, Y and faces a, b, some face f has f(dir s) ≤ a(dir s) on X and b(dir s) ≤ f(dir s) on Y.

(e) *Sandwich for polyhedral cones* (`polyhedralCone_sandwich`). Let V be a finite-dimensional real vector space, X, Y, Z ⊆ V polyhedral cones and ℓ a linear form with ℓ(p) > 0 for every nonzero p ∈ X ∪ Y. If a, b, c are linear forms with c(p + q) ≤ a(p) + b(q) whenever p ∈ X, q ∈ Y, p + q ∈ Z and ℓ(p + q) = 1, then some linear form f has f ≤ a on X, f ≤ b on Y and c ≤ f on Z. (c) is the case V = Mom, ℓ = e_∗, the cones of the sectors, by homogeneity.

Route (T1).
- (a) Half-spaces, intersections and preimages from the definition. The rest is Fourier–Motzkin elimination along a finite-dimensional factor (ConvexAnalysisAndDuality §1.5), with B finite-dimensional, and with B = ℝ for the sweep along a; the forms it gives are continuous since those of s are. The cone of a sector: PressureLawsAndTaggedPacketsPartIV §5.10(a).
- (b) The hull is the slice at dir(s) of the projection of {(m, p) : p ∈ cone(K), m − p ∈ cone(L)}, so polyhedral by (a); compact as a closed subset of the image of {(p, q) ∈ cone(K) × cone(L) : p_∗, q_∗ ≤ 1}; interior points: r − t·(dir(x) + dir(y)) stays in the cone for small t > 0, x and y interior slopes of K and L. A sector containing K and L is convex, so contains the slopes of the sums, which are the convex combinations of slopes of K and L.
- (e) By (a), bad = {(m, h) ∈ V × ℝ : ∃ p ∈ X, q ∈ Y with p + q − m ∈ Z and a(p) + b(q) − c(p + q − m) ≤ h} is a polyhedral cone, cut out by finitely many forms g. (0, −1) ∉ bad: ℓ(p + q) = 0 forces p = q = 0, and otherwise scaling to ℓ(p + q) = 1 contradicts the hypothesis. So some g has g(0, −1) > 0, and f(m) = g(m, 0)/g(0, −1) satisfies f(m) ≤ h on bad, which contains (p, a(p)) for p ∈ X, (q, b(q)) for q ∈ Y and (−r, −c(r)) for r ∈ Z.
- (c) is (e) for the cones of X, Y, Z with ℓ = e_∗, positive on the nonzero points of the cone of a sector, read at dir(s). (d) is (c) with Y := X, Z := Y, b := a and c := b, the hypothesis being vacuous since a sum of points of cone(X) at level 1 has its slope in X.

Known: Tau Ceti eliminates one nonnegative parameter from continuous affine inequalities on every real topological vector space, with explicit rows (`TauCeti.exists_nonneg_affine_le_iff`, `TauCeti.setOf_exists_nonneg_add_smul_forall_le_eq`, `TauCeti.IsConvexPolyhedron.sweep`), and a free parameter is a sweep along a and one along −a. In finite dimension the projection of (a) also follows from Minkowski–Weyl (Tau Ceti `PointedCone.fg_iff_dualFG`) with Mathlib `Submodule.FG.map`. ScatteringDiagrams §1.1 states the cone form of Minkowski–Weyl and ConvexAnalysisAndDuality §1.3 consumes it; TensorProductCombinatorics §1.3 asks for elimination as an adapter for rational polyhedra; ConvexAnalysisAndDuality §1.4 is Farkas' lemma for matrices, and Tau Ceti's affine Farkas lemma `Matrix.forall_dotProduct_le_iff_exists_vecMul_add_vecMul_eq` is a second route to (e) in coordinates.

*Needs:* ConvexAnalysisAndDuality §1.5; PressureLawsAndTaggedPacketsPartIV §5.10; Mathlib `Module.finBasis`, `ContinuousLinearMap`, `IsCompact`, `PointedCone.DualFG`.

Locators: OAI26lib ANG/Polyhedron.lean (PolyCone, PolyCone.half, inter, preimage, sweep, proj, sector), ANG/Hull.lean (hullSet, hullSet_poly, hullSet_compact, hull, hull_left, hull_right, hull_split, hull_le, side_cone, hull_side, hull_interior), ANG/Balance.lean (bad, bad_poly, balance, across); Zie95 Lecture 1 (Fourier–Motzkin elimination); proved in the collection's Lean development, except (e), written here.

*Status:* T1.

**Checks.**

- *No slopes.* For ι empty, Mom = ℝ, the one sector has cone [0, ∞) and faces are a·e_∗, b·e_∗, c·e_∗. The hypothesis of (c) at (p, q) = (1, 0) and (0, 1) and its convex combinations reads c ≤ min(a, b), and f = min(a, b)·e_∗ is the face (c) asks for; if c > min(a, b) no face lies between.
- *The hull is the convex hull.* For d = 1, the hull of [−2, −1] and [1, 2] is [−2, 2]: the slope of r₁·dir(s₁) + r₂·dir(s₂) is (r₁s₁ + r₂s₂)/(r₁ + r₂). The union [−2, −1] ∪ [1, 2] is not convex, so not a sector.
- *ℓ in (e).* Without positivity of ℓ on X ∖ {0} the conclusion fails. In V = ℝ take X = Z = ℝ (cut out by no form), Y = {0}, ℓ = id (negative at −1 ∈ X), a = id and b = c = 0. The hypothesis asks only c(1) = 0 ≤ a(1) = 1, which holds; but f ≤ a on X = ℝ forces f = id, and c ≤ f on Z = ℝ forces f = 0. Here (0, −1) lies in bad, through p = −1, q = 0.

### 3.11 Splits, slices and splices

Let K be a sector and f a face.

**Statement.**

(a) Exactly one of the following holds: K ⊆ side(f) (*all*); f ≠ 0 and K ⊆ side(−f) (*none*); a split of K by f exists. slice(K, f) is the alternative that holds, with, in the third case, the split (K ∩ side(f), K ∩ side(−f)) whose cutting forms are those of K with f, respectively −f, added.

(b) Let (L, R) be a split of K by f and x : Ω_E → ℤ/m typed on K. Let pad(x) be the split pad of the kind (m, L, R) at x (ActivationOfProjectedProducts §1.1(d)) and L(x), R(x) its coordinates. Either x and pad(x) are constant, or the declaration of the first name of x, whose argument is x, has pad pad(x) and lies in all large sound charts. L(x) is typed on L and R(x) on R; pad(x) is supported on every root set on which x is; every realm holds x − L(x) − R(x) at every profile t ↦ d(t)·e_∗; and x ≡ L(x) + R(x).

(c) A signal typed on K and held, in a realm, at every profile t ↦ d(t)·e_∗ is held at every profile.

Route (T1).
- (a) If f∘dir is not constant, apply the cuts of a convex body by hyperplanes (ConvexAnalysisAndDuality §1.6) to P = K, m = 1 and g₁ = f∘dir: the pieces K ∩ side(f) and K ∩ side(−f) with nonempty interior cover K and have disjoint interiors. If both have interior they are sectors, cut out by the forms of K with f, respectively −f, added, and form a split; if only the first has, it is K and K ⊆ side(f); if only the second, K ⊆ side(−f) and f ≠ 0. If f∘dir is the constant c, then f = c·e_∗, and K ⊆ side(f) for c ≤ 0, K ⊆ side(−f) with f ≠ 0 for c > 0, and no split exists. At most one alternative holds because s ↦ f(dir s) is affine and vanishes on no open set unless f = 0, while K ∩ side(∓f) has no interior when K ⊆ side(±f) and f ≠ 0. The direct route needs only Mathlib: if neither K ⊆ side(f) nor K ⊆ side(−f), the interior of K is not inside side(−f), since K is the closure of its interior (Mathlib `Convex.closure_interior_eq_closure_of_nonempty_interior`), so K ∩ side(f) has an interior point.
- (b) First names and the split pad (ActivationOfProjectedProducts §1.1(d), (i)); the declaration of a first name of an enabled signal lies in all large sound charts (2.7(c), ActivationOfProjectedProducts §1.2(iii)); types through the spot (2.6(b), (c)); the residual of a declaration is held by the rule declaration, a constant by the rule read.
- (c) Choose d(t) ≥ max over s ∈ K of P(t)(dir s) (K is compact) and use the rule move. Then x − L(x) − R(x) is typed on K and held at every vertical profile, so transparent, which is (b)'s last clause.

*Needs:* §§2.6, 2.7 and 2.8; ConvexAnalysisAndDuality §1.6; Mathlib `Convex.closure_interior_eq_closure_of_nonempty_interior`.

Locators: OAI26lib ANG/Slice.lean (Split, Slice, mem_side_neg, reg, thick, slice, Split.l_le, Split.r_le, Split.low, Split.high), ANG/Splice.lean (cases, pad_typed, left_typed, right_typed, pad_on, holds_residual, Typed.everywhere, Split.agree), ANG/Projection.lean (Split.kind, Split.pad, Split.L, Split.R); proved in the collection's Lean development.

*Status:* T1.

**Checks.**

- *The three cases.* For K = [−1, 1] (d = 1): f(m) = m₁ − 2m_∗ has f(dir s) = s − 2 < 0 on K (all); f(m) = 2m_∗ − m₁ has f(dir s) = 2 − s > 0 on K (none); f(m) = m₁ splits K into [−1, 0] and [0, 1]; f = 0 is all and not none, since none asks f ≠ 0.
- *The split is exact on the boundary.* The two pieces of the split by m₁ meet in the ω-null slope 0, so mass([−1, 0]) + mass([0, 1]) = mass(K) (2.6(c), Checks).

### 3.12 Pieces, paths and the angular projection

Let A be an abelian group and x, y, z signals on Ω_E.

(a) Half(f, x): x = 0 or x is typed on some sector K ⊆ side(f). y is a *piece* of x along f if Half(f, y) and x ≡ y + z for some z with Half(−f, z), with z = 0 if f = 0. A *path* along a list f₁, …, f_n of faces from x to y is: x ≡ y if n = 0; otherwise a piece z of x along f₁ and a path along f₂, …, f_n from z to y.

(b) x is *colorful* if it is typed on some sector. origin(x) is a fixed choice of a sector on which x is typed when one exists, and an arbitrary sector otherwise, made as a function of the set {K : Typed(K, x)} alone: signals typed on the same sectors have the same origin, and all signals that are not colorful have one common origin. So origin(x∘π) = origin(x) for every permutation π of the roots, since x∘π is typed on exactly the sectors x is (2.6(b)).

(c) For x : Ω_E → ℤ/m (m ≥ 1), a sector K and a list t of faces: trim(t, K, x) = x if t is empty; for t = f followed by t′, trim(t, K, x) is trim(t′, K, x) if slice(K, f) is all, 0 if it is none, and trim(t′, L, L(x)) for the split (L, R) it takes, L(x) being the first coordinate of the split pad of the kind (m, L, R) at x, which ActivationOfProjectedProducts §1.1(d) defines for every x. The *angular projection* of x to a sector J is proj_J(x) = trim(t_J, origin(x), x), where t_J lists the faces of J in a fixed order.

**Statement.**

(a) Half, pieces and paths are closed under sums (by the hull, 3.10(b)), negation and additive homomorphisms; in a realm a piece, and the end of a path, is held wherever its start is (rule pivot); paths from x to y and from z to w along the same list, with x ≡ z, give y ≡ w.

(b) Colorful signals are closed under functions, constants, sums, differences, products and finite sums.

(d) For colorful x, y : Ω_E → ℤ/m: a path along the faces of J leads from x to proj_J(x); proj_J(x) is supported on every root set on which x is, typed on J, and held wherever x is; proj_J respects ≡ and transparency; proj_J(x + y) ≡ proj_J(x) + proj_J(y), and likewise for negation, differences, finite sums and additive homomorphisms ℤ/m → ℤ/n; proj_J(x) ≡ x if x is typed on J; if x is typed on K, proj_J(x) is transparent or agrees with a signal typed on a sector inside K and J, and it is transparent if K and J have disjoint interiors.

(e) For sectors K, K′ on which x is typed and every list t of faces, trim(t, K, x) ≡ trim(t, K′, x). So proj_J(x) does not depend, up to ≡, on the choice of origin(x).

Route (T1) from §§2.8, 3.10 and 3.11.
- A path from x to trim(t, K, x) for x typed on K, by induction on t: all gives the piece x; none the piece 0 with z = x; a split the piece L(x) with z = R(x) (3.11(b)). The end is 0 or typed on a sector inside K and inside side(f) for every f in t, hence inside J when t lists the faces of J.
- Additivity by adding paths along one list and (a); for x typed on J the constant path from x to x along the faces of J is a path, since J ⊆ side(f) for each, so proj_J(x) ≡ x by (a); for x typed on K compare by (a) the path from origin(x) with the path trimmed from K, whose end is 0 or typed inside K and J; the last clause of (d) since sectors have interior.
- (e) Two paths along t from x, to trim(t, K, x) and to trim(t, K′, x), and (a) with x ≡ x.

*Needs:* §§2.6, 2.8, 3.10 and 3.11.

Locators: OAI26lib ANG/Path.lean (Half, Half.add, Half.neg, Half.map, Piece, Piece.low, Piece.high, Piece.add, Piece.neg, Piece.map, Piece.holds, Path, Path.holds, Path.add, Path.neg, Path.agree, Path.map, Path.low), ANG/Projection.lean (Colorful, trim, origin, proj), ANG/Algebra.lean (trim_path, trim_on, trim_support, Typed.color, Colorful.start, Colorful.map, constant, by_pair, add, sub, mul, sum, proj_path, proj_on, proj_typed, proj_holds, proj_agree, proj_black, proj_zero, proj_add, proj_map, proj_neg, proj_sub, proj_sum, proj_of_typed, proj_support, proj_orthogonal); proved in the collection's Lean development, except (e), written here.

*Status:* definitions; T1.

**Checks.**

- *A projection that vanishes.* For d = 1, x typed on K = [−1, −1/2] with origin(x) = K, and J = [1/2, 1], cut out by m ↦ m_∗/2 − m₁ and m ↦ m₁ − m_∗: at the first face, f(dir s) = 1/2 − s ≥ 1 on K, so slice is none and the trim is 0, whatever the order of the faces (the other faces give all on K). So proj_J(x) = 0, transparent, as the last clause of (d) says for disjoint interiors.
- *A projection that splits.* For x typed on K = [−1, 1] with origin(x) = K, and J = [0, 1], cut out by m ↦ −m₁ and m ↦ m₁ − m_∗: the first face splits K into [0, 1] and [−1, 0], the others give all, so proj_J(x) = L(x), and x ≡ L(x) + R(x) with R(x) typed on [−1, 0] (3.11(b)).

### 3.13 Refinement, products and partitions

Let J, K, L, T be sectors and x, y, z : Ω_E → ℤ/m.

**Statement.**

(a) K *faces* L if K ⊆ L or the interior of cone(K) misses cone(L). Let x be typed on K, (L_i) a finite family of sectors and Φ a predicate on signals such that Φ(x′) holds whenever x′ ≡ y′ + z′ with x′, y′, z′ colorful, Φ(y′) and Φ(z′), and Φ(y′) holds for every y′ typed on a sector K′ ⊆ K that faces every L_i. Then Φ(x).

(b) *Products.* If a realm holds x at P and y at P′, x is typed on K and y on L, and Q(t)(p + q) ≤ P(t)(p) + P′(t)(q) for all t and all p ∈ cone(K), q ∈ cone(L) with p + q ∈ cone(J) and (p + q)_∗ = 1, then it holds proj_J(x·y) at Q; vertically, x held at a, y at b and c ≤ a·p_∗ + b·q_∗ on those p, q give proj_J(x·y) held at c. If x is transparent and colorful, y typed on L and L ∩ J = ∅, then proj_J(x·y) is transparent; so x ≡ x′ (colorful) gives proj_J(x·y) ≡ proj_J(x′·y). If no interior points p of cone(K) and q of cone(L) have p + q interior to cone(J) and (p + q)_∗ = 1, proj_J(x·y) is transparent.

(c) *Partitions.* A family (R_i) of sectors indexed by a finite set S is *apart* if R_i and R_j have disjoint interiors whenever i ≠ j. Let x be typed on K and (R_i) apart. If every interior point p of cone(K) with p_∗ = 1 lies in some cone(R_i), then x ≡ Σ_i proj_(R_i)(x). If every such p that is also interior to cone(J) does, proj_J(x) ≡ Σ_i proj_J(proj_(R_i)(x)). For every colorful x′ and sectors M ⊆ N, proj_M(proj_N(x′)) ≡ proj_M(x′). For y typed on L with L ∩ J = ∅, if every pair of interior points p, q with p + q interior to cone(J) and (p + q)_∗ = 1 has p in some cone(R_i), then proj_J(x·y) ≡ Σ_i proj_J(proj_(R_i)(x)·y). For y typed on L and z typed on T with T ∩ J = ∅, if every triple of interior points p, q, r with p + q + r interior to cone(J) at level 1 has p + q in some cone(R_i), then proj_J(x·y·z) ≡ Σ_i proj_J(proj_(R_i)(x·y)·z) (the *triple crossing*).

(d) proj_J(x)∘π = proj_J(x∘π) for every permutation π of the roots (ActivationOfProjectedProducts §5.12(a)).

(e) For x typed on K and two lists t, t′ of the faces of J, trim(t, K, x) ≡ trim(t′, K, x). So proj_J does not depend, up to ≡, on the order in which the faces of J are listed.

Route (T1) from §§2.8 and 3.10–3.12.
- (a) Recursion along the faces of all L_i, slicing at each step the sector reached, with x ≡ L(x) + R(x) (3.11(b)); at the end each face of each L_i is all or none for the sector K′ reached, so K′ faces L_i: an interior point of cone(K′) in cone(L_i) would give a face f ≠ 0 of L_i with K′ ⊆ side(−f), positive there.
- (b) The sandwich (3.10(c)) gives for each t a face below P(t) on K and P′(t) on L and above Q(t) on J: move, multiply, project (3.12(d)), move. For transparent x: 3.10(d) and ground for y. Missing products: x·y is typed on the hull of K and L, whose interior points are sums of interior points (3.10(b)).
- (c) (a) for Φ(x′): f(x′) ≡ Σ_i f(proj_(R_i)(x′)), with f the identity, proj_J or x′ ↦ proj_J(x′·y), each additive up to ≡, compatible with ≡ and preserving transparency on colorful signals (3.12(d), (b)), which gives the additivity of Φ. On a cell inside some R_i one term remains, the others transparent by disjoint interiors; on a cell missing every R_i both sides are transparent by the cover condition with 3.12(d) and (b). The triple form is the pair form for x·y on the hull of K and L.
- (d) Induction along trim: split pads commute with permutations of roots (ActivationOfProjectedProducts §5.12(a)), and origin(x∘π) = origin(x) (3.12(b)), so both sides are trimmed from the same sector along the same list.
- (e) (a) with the family {J} and Φ(x′) the relation trim(t, K′, x′) ≡ trim(t′, K′, x′) for every sector K′ on which x′ is typed. If x′ ≡ y′ + z′, the paths along t from y′ and from z′ add to a path from y′ + z′, so by 3.12(a) the trims along t, and likewise along t′, of x′ agree with the sums of those of y′ and z′, which gives Φ(x′) from Φ(y′) and Φ(z′). On a cell K″ ⊆ K with K″ ⊆ J, the path from y′ along any list of the faces of J is constant, J lying in the side of each, so both trims agree with y′ (with 3.12(e) for the choice of type sector). On a cell K″ whose cone has interior missing cone(J), both trims from K″ are 0, since a sector inside K″ and J would put an interior point of cone(K″) in cone(J).

*Needs:* §§2.8, 3.10, 3.11 and 3.12.

Locators: OAI26lib ANG/Refine.lean (side_strict, Facing, Fixed, Typed.refine, slope_disjoint), ANG/Product.lean (Realm.Holds.product, Realm.Holds.product_vert, Black.product, Agree.product, product_missing), ANG/Crossing.lean (Apart, expansion, proj_cover, proj_nested, resolution, product_cover, triple_cover), ANG/Perm.lean, ANG/Core.lean; proved in the collection's Lean development, except (e), written here.

*Status:* T1.

**Checks.**

- *A two-piece partition.* For K = [−1, 1] (d = 1), R₁ = [−1, 0] and R₂ = [0, 1] are apart and their cones cover cone(K), so x ≡ proj_(R₁)(x) + proj_(R₂)(x) for x typed on K; for x typed on R₂ the first term is transparent (disjoint interiors) and the second agrees with x.
- *A repeated index.* The family R₁ = R₂ = K, indexed by S = {1, 2}, has the one member K but is not apart, since R₁ and R₂ have the same interior, which is nonempty; its cones cover cone(K), and for it the first clause of (c) would give x ≡ proj_K(x) + proj_K(x) ≡ 2x (3.12(d)), that is, every x typed on K transparent. Apartness is asked of distinct indices, not of distinct sectors.
- *Facing.* [0, 1] faces [−1, 1] (it lies inside) and faces [−3, −2] (the interior of its cone misses that cone); [−1, 1] faces neither [0, 2] nor [−2, 0].

### Examples

The hull [−2, 2] of [−2, −1] and [1, 2]; the sandwich on the empty slope space; the three slices of [−1, 1]; a vanishing and a splitting projection for d = 1; the partition of [−1, 1] at 0.

### Dependencies

3.10 needs ConvexAnalysisAndDuality §1.5 (Fourier–Motzkin elimination) and PressureLawsAndTaggedPacketsPartIV §5.10. 3.11 needs 2.6, 2.7, 2.8, ActivationOfProjectedProducts §§1.1 and 1.2 and ConvexAnalysisAndDuality §1.6 (cuts of a convex body by hyperplanes). 3.12 needs 2.6, 2.8, 3.10, 3.11 and ActivationOfProjectedProducts §1.1. 3.13 needs 2.8, 3.10, 3.11, 3.12 and ActivationOfProjectedProducts §5.12. By clause: 3.10 uses PressureLawsAndTaggedPacketsPartIV §5.10(a); 3.11 uses ActivationOfProjectedProducts §§1.1(d), 1.1(i), 1.2(c) and 1.2(iii); 3.12 uses ActivationOfProjectedProducts §1.1(d); 3.13 uses ActivationOfProjectedProducts §5.12(a).

## Layer 4: activation problems, certificates and the activation inequality

This layer defines activation problems with their two kinds of certificate, states the activation inequality as a property of a studio, and proves the bridge from typed inputs to fresh pads and projected outputs.

### 4.14 Activation problems and certificates

(a) An *activation problem* A on ι is finite sets X (inputs), Y (multipliers) and Z (outputs), sectors s_X(x), s_Y(y), s_Z(z) and a relation edge(x, y, z). A has *range* [a, b] if for every edge (x, y, z) and all p ∈ cone(s_X(x)), q ∈ cone(s_Y(y)) with p + q ∈ cone(s_Z(z)) and (p + q)_∗ = 1, q_∗ ∈ [a, b].

(b) A *scalar certificate* is reals q, δ, a finite set I, maps x, y, z from I to X, Y, Z and sectors K_i (i ∈ I). It is *valid at M* ∈ ℝ if: 0 < δ ≤ q ≤ 10⁻⁶; A has range [(1 − q)δ, (1 + q)δ]; each (x_i, y_i, z_i) is an edge; an edge (x_i, y, z_j) forces i = j and y = y_i; K_i ⊆ s_X(x_i); (1 − δ)u + δv is interior to s_Z(z_i) for u ∈ K_i and v ∈ s_Y(y_i); and M·Σ over i with y_i = y of mass(K_i) ≤ q·mass(s_Y(y))/δ for each y. Its *claim* is (1 − 10⁴q)·log 2·Σ_i mass(K_i). A *scalar-activates* at (M, c) if a certificate valid at M has claim ≥ c.

(c) A *matrix certificate* is a grouping, a specification and a finite family of blocks.
- A *grouping* is finite sets X′, Y′, Z′, maps X → X′, Y → Y′, Z → Z′ and a relation E on X′ × Y′ × Z′; it is valid if edge(x, y, z) holds exactly when E holds of the groups of x, y, z.
- A *specification* is reals q, h, δ, P and a set of axes among {∗} ⊔ ι; it is valid if 0 < q ≤ 10⁻⁶, 0 < h ≤ q, 0 < δ ≤ qh, P ≥ 1/q, there are at most 12 axes and ∗ is one of them.
- A *block* is finite sets I (columns), R (rows) and J (lanes); groups x(i, j), y(r, i), z(r, j); t ∈ ℝ; C(j), D, w ∈ Mom; reals R_x, R_y; a face χ; and real functions f_x(i, j), f_y(r, i), f_z(r, j) on Mom. With box(c, w) as in Conventions, bx(j) = box(C(j), w), by = box(D, wy) with wy_k = 6w_k/P on axes and t·w_k elsewhere, and bz(j) = box(C(j) + D, wz) with wz_k = w_k on axes and (1 + t)w_k elsewhere.
- A block is *valid at M* if: E(x(i, j), y(r, i), z(r, j)) for all i, r, j; 0 < t ≤ P; every w_k > 0; C(j)_∗ = 1, D_∗ = δ and w_∗ = h; R_x, R_y > 0; the Euclidean norm is ≤ R_x on each bx(j) and ≤ R_y on by; |χ − 1| ≤ h/8 and |p_∗ − δ| ≤ qδ on by; each point of bx(j), by and bz(j) lies in the cone of a member of the group x(i, j), y(r, i), z(r, j) respectively; P²⁰⁰·#J·M ≤ #I; if J is nonempty, (1 − q)·#I·(1 + t)^(#axes)·(1 + (R_y/R_x)^(d+2)/t^(d+1)) ≤ #R; the f's are continuous; and f_x(i, j)(p) + f_y(r, i)(p′) = f_z(r, j)(p + p′) for p ∈ bx(j), p′ ∈ by and p + p′ ∈ bz(j).
- The certificate is *valid at M* if A has range [(1 − q)δ, (1 + q)δ], the specification, grouping and blocks are valid, blocks whose groups are E-related share χ, and whenever E(x_α(i, j), y_β(r, i′), z_γ(r′, j′)), p ∈ bx_α(j), p′ ∈ by_β, p + p′ ∈ bz_γ(j′) and f_x,α(i, j)(p) + f_y,β(r, i′)(p′) ≤ f_z,γ(r′, j′)(p + p′), then α = β = γ and (i, r, j) = (i′, r′, j′).
- Its *claim* is (1 − 10⁴q)·log 2·Σ over the blocks of #I·#J·dens(R_x)·Π over k ∈ ι of w_k, dens(R) the density of Λ at radius R. A *activates* at (M, c) if a certificate valid at M has claim ≥ c.

(d) *Chunks* (l, m, n) with their slots and entries, *wet* rates Wet(R, q) with their scalar and matrix cases, *payoffs*, and *fleets* with their wet rates and their payoff for heights h are those of ActivationOfProjectedProductsPartIII §2.18.

(e) For w ∈ ℝ and n ≥ 1, knot_i = (i + 1/2)w/n − w/2 (i < n) and tangent(c, z) = 2cz − c². For w > 0: |knot_i| + w/(2n) ≤ w/2, and each z with |z| ≤ w/2 is within w/(2n) of some knot. For every w: distinct knots are at least w/n apart; |z − knot_i| < w/(2n) and |z − knot_j| ≤ w/(2n) force i = j; 2|z − c| < |c − c′| gives tangent(c′, z) < tangent(c, z); so if |z − knot_i| < w/(2n), knot_i is the unique maximiser of c ↦ tangent(c, z) over the knots.

Route. (a)–(c) are definitions, and (d) cites them. (e) (T1): for w > 0 and 0 ≤ i ≤ n − 1, (i + 1/2)w/n ∈ [w/(2n), w − w/(2n)], so |knot_i| ≤ w/2 − w/(2n); knot_i − knot_j = (i − j)w/n, so |knot_i − knot_j| ≥ |w|/n ≥ w/n for i ≠ j, while |z − knot_i| < w/(2n) and |z − knot_j| ≤ w/(2n) give |knot_i − knot_j| < w/n; the cover: u = (z + w/2)n/w ∈ [0, n] and i = min(⌊u⌋, n − 1) give |u − (i + 1/2)| ≤ 1/2 (Mathlib `Nat.floor`); tangent(c, z) = z² − (z − c)² and |z − c′| ≥ |c − c′| − |z − c| > |z − c|; for the maximiser, 2|z − knot_i| < w/n ≤ |knot_i − knot_j|. For w ≤ 0 the clauses with a strict bound w/(2n) are vacuous.

*Needs:* PressureLawsAndTaggedPacketsPartIV §5.10; ActivationOfProjectedProductsPartIII §2.18; Mathlib `Nat.floor`, `abs_sub_abs_le_abs_sub`.

Locators: OAI26lib AX/ACT/Cert.lean (Problem, Problem.Range, Grouping, Grouping.Valid, Spec, Spec.Valid, box, Block, Block.wy, Block.wz, Block.bx, Block.by', Block.bz, Block.claim, Block.Valid, Cert, Cert.claim, Cert.Valid, Activates), AX/ACT/Hop.lean (Hop.Cert, Hop.Cert.claim, Hop.Cert.Valid, Hop.Activates), AX/Shape.lean (Chunk, Chunk.Wet, Chunk.payoff, Fleet, Fleet.Wet, Fleet.payoff), AX/ACT/Knot.lean (knot, abs_knot_add, knot_separate, knot_unique, knot_cover, tangent, tangent_lt, tangent_knot), ER/Apex/Wind/Angular.lean (dens, radius); (e) proved in the collection's Lean development.

*Status:* definitions; (e) T1.

**Checks.**

- *Two knots.* For w = 2 and n = 2 the knots are −1/2 and 1/2, |±1/2| + 1/2 = 1 = w/2, and every |z| ≤ 1 is within 1/2 of one. At z = 0.3, |z − 1/2| = 0.2 < 1/2 and tangent(1/2, 0.3) = 0.05 > tangent(−1/2, 0.3) = −0.55.
- *The empty scalar certificate.* With I empty, the claim is 0, and the certificate is valid at every M as soon as 0 < δ ≤ q ≤ 10⁻⁶ and A has range [(1 − q)δ, (1 + q)δ]; a problem without edges has every range, so it scalar-activates at (M, c) for every c ≤ 0.
- *A dry chunk.* A chunk with n = 0 is wet at every q ∈ (0, 1/100] for every positive rates, and its payoff is 0, since it has no x-slots.
- *Exponents.* dim(Mom) = d + 1, so the row condition carries (R_y/R_x)^(d+2)/t^(d+1); for ι empty it reads (1 − q)·#I·(1 + t)^(#axes)·(1 + (R_y/R_x)²/t) ≤ #R.

### 4.15 The activation inequality

Let E be a studio, A an activation problem on ι and k ∈ ℕ.

(a) For f : X → (Ω_E → ℤ/2^k), g : Y → (Ω_E → ℤ/2) and z ∈ Z, slot(f, g)(z) is the sum over x, y with edge(x, y, z) of proj_(s_Z(z))(f_x·ḡ_y), ḡ_y the value 0 or 1 of g_y read in ℤ/2^k. For finite sets R (shards) and I (repeats), f : Ω_E → (R × I × X → ℤ/2^k) and g : Ω_E → (R × Y → ℤ/2), output(f, g)(r, i, z) = slot(f(r, i, ·), g(r, ·))(z). xCap = #R·#I·k·log 2·Σ_x mass(s_X(x))·D/Z and yCap = #R·log 2·Σ_y mass(s_Y(y))·D/Z.

(b) Ready(A, k, a, b, M, c) means: A activates or scalar-activates at (M, c) (4.14); A has range [a, b]; 0 < a ≤ b ≤ 1/2; (b − a)·2k ≤ 1; and k > 0.

(c) E *satisfies the activation inequality* if, for every A, k, reals a, b, M, c, finite R and I, trace τ of E.lex, exact test G on Ω_E and f, g as in (a): if Ready(A, k, a, b, M, c), #I·k ≤ M, G is a foot of τ, f and g are live at G (ActivationOfProjectedProducts §§3.7 and 3.8), each f(r, i, x) is typed on s_X(x) and each g(r, y) on s_Y(y), then

      (1 − (b − a)·2k)·#R·#I·k·c·D/Z ≤ H_τ(G, output(f, g)) + (2k + 1/a)·(xCap + yCap − H_τ(G, (f, g))),

  H_τ(G, u) being the entropy of u at the foot G (ActivationOfProjectedProducts §4.11), the cold test value in τ of G with all depths set to 0 and u read at depth 1.

Route: definitions. The activation inequality holds for every studio whose costs have, at an embedding of K into ℂ_2, an arena that is a bank (the bank class of ActivationOfProjectedProductsPartIV §1.1(d)), under the world rules: ActivationOfProjectedProductsPartV §3.14(d) proves it through the hydro engine of ActivationOfProjectedProductsPartIII and the banks, beacons and radar of ActivationOfProjectedProductsPartIV (Downstream consumers).

*Needs:* §§2.6, 3.12 and 4.14; PressureLawsAndTaggedPacketsPartIV §5.10.

Locators: OAI26lib AX/Spirit.lean (Problem.slot, Drum.output, Drum.xCap, Drum.yCap, Drum.Ready, Drum.val, Spirit).

*Status:* definitions.

**Checks.**

- *A problem without edges.* The output is 0, of entropy 0 at a foot (ActivationOfProjectedProducts §4.11(c)). The empty scalar certificate is valid at every M with claim 0 (4.14, Checks), so Ready holds for c ≤ 0 with any a, b, k allowed by (b), and the left side is ≤ 0, its factor 1 − (b − a)·2k being ≥ 0; on the right, H_τ(G, (f, g)) ≤ xCap + yCap by 4.16(a), (c), which this Check alone uses and which take from 4.15 only the definitions of its clause (a), and subadditivity of H (ActivationOfProjectedProducts §4.11(c)), so the inequality holds in this case for every studio.
- *The constants at the prime 2.* At a = b = 1/4 and k = 2 the factor is 1 and the loss coefficient is 2k + 1/a = 8; at b − a = 1/(2k) the factor vanishes and the inequality only asks the right side to be ≥ 0.

### 4.16 From typed inputs to fresh pads and projected outputs

Let F be an environment (ActivationOfProjectedProducts §1.1(a)) and E a studio.

**Statement.**

(a) f : Ω_F → A is *cheap* at κ if, for every trace τ and a ≤ b, f at depth b may be appended to f at depth a for the fee (b − a)·κ. Cheap at κ gives cheap at every κ′ ≥ κ; if p∘f is cheap and p is injective, f is cheap; a finite tuple of coordinates cheap at κ_i is cheap at Σκ_i; H_τ(X, f) ≤ κ for a foot X and f live at X; and in E a signal typed on K with finite alphabet A is cheap at mass(K)·log #A·D/Z.

(b) If f ≡ g, g at depth d may be appended to f at depth d for free; finite sums of typed (colorful, held) signals are typed (colorful, held); ≡ passes to tuples and finite sums; a projection of a colorful live signal is live; 0 and finite sums of live signals are live.

(c) A station x is *open* at κ if its rate e(x)·D/Z is κ and its height 0. Finite products of stations open at κ_i are open at Σκ_i; the fresh sector station on K with finite nonempty alphabet A is open at mass(K)·log #A·D/Z. The *input pads* are the product over R × I × X of the fresh sector stations on s_X(x) with alphabet ℤ/2^k, the *multiplier pads* the product over R × Y of those on s_Y(y) with alphabet ℤ/2; they are open at xCap and yCap, their coordinates have the types s_X(x), s_Y(y), and for a seat of either (ActivationOfProjectedProducts §5.12(c)) each coordinate of the seated tuple is typed. f is *input-typed* if each f(r, i, x) is typed on s_X(x) (multiplier-typed and output-typed likewise with s_Y and s_Z); input-typed f is cheap at xCap and multiplier-typed g at yCap.

(d) For a sector J, x : Ω_E → ℤ/2^k and y : Ω_E → ℤ/2, beam_J(x, y) = proj_J(x·ȳ). For colorful x, y it is typed on J, live where x and y are, additive and ℤ/2^k-homogeneous in x up to ≡, with beam_J(0, y) ≡ 0, and compatible with finite sums; if x is typed on K and held at a, y typed on L and held at b, and c ≤ a·p_∗ + b·q_∗ for p ∈ cone(K), q ∈ cone(L), p + q ∈ cone(J) and (p + q)_∗ = 1, the beam is held at c.

(e) output(f, g)(r, i, z) = Σ over (x, y) with edge(x, y, z) of beam_(s_Z(z))(f(r, i, x), g(r, y)). For input-typed f and multiplier-typed g: the output is output-typed; output(f + f′, g) ≡ output(f, g) + output(f′, g) for input-typed f′; the output is live at G where f and g are; if A has range [a, b], c ≤ d(1 − q) + e·q for q ∈ [a, b], and a realm holds f at d and g at e, it holds the output at c; so the output at c may be appended to f at d and g at e for free, and, for δ ≥ 0 with c ≤ (d + δ)(1 − q) + e·q on [a, b], for the fee δ·xCap.

(f) *Beams over any modulus.* For m ≥ 1, a finite set B, φ : B → ℤ/m, a sector J, x : Ω_E → ℤ/m and y : Ω_E → B, put beam^φ_J(x, y) = proj_J(x·(φ∘y)). For colorful x, y it is typed on J, live where x and y are, additive and ℤ/m-homogeneous in x up to ≡, with beam^φ_J(0, y) ≡ 0, compatible with finite sums, and held at c under the hypotheses of (d). (d) is the case m = 2^k, B = ℤ/2 and φ the value 0 or 1 read in ℤ/2^k.

Route (T1 from §§1.2–3.13 and ActivationOfProjectedProducts §§3.8, 4.11 and 5.12, except the laws of products in (c)).
- (a) Injective p: reads of f and p∘f determine each other; tuples: sums of appendings (ActivationOfProjectedProducts §3.8(c)); the bound on H: ActivationOfProjectedProducts §4.11(c), H ≤ κ when f at depth 1 may be appended to the foot for κ; typed signals: the Lipschitz rule of ActivationOfProjectedProducts §3.8(f) with ent_c(f∘emb_c) = H on gallery(c) ≤ mass(K)·log #A (1.3(d), rangeLog ≤ log #A).
- (b) 2.9 with 2.8 and 3.12.
- (c) (T2): e adds over finite products of stations, heights are ≥ 0, and the height of a finite product is at most the sum (PressureLawsAndTaggedPacketsPartIV §2.2, API: ht_nonneg, ht_prod; DT/Chase.lean, Roll.e_prod; DT/Family.lean, Ready.pi, ht_pi); then 1.18, 2.6(c), 1.2(c), 2.6(b), (a).
- (d), (f) 3.12(d) and 3.13(b), φ∘y being a function of y; homogeneity is 3.12(d) for the additive map of multiplication by a constant.
- (e) The slot is the sum over the edges through z, then (d): q_∗ ∈ [a, b] when (p + q)_∗ = 1 gives c ≤ d·p_∗ + e·q_∗; appending by 2.9; the fee by climbing f from d to d + δ at xCap.

*Needs:* §§1.2, 1.3, 1.18, 2.6, 2.8, 2.9, 3.12, 3.13 and 4.15; PressureLawsAndTaggedPacketsPartIV §§2.2 and 5.11.

Locators: OAI26lib GD/Copy.lean (Cheap, Cheap.unit, Cheap.H, Cheap.mono, Cheap.reflect, Cheap.pi, Cheap.typed), GD/Form.lean (agreed_at, proj_live), GD/Space.lean (OpenAir, piAir, OpenAir.pi, OpenAir.sector, hueAir, xPad, fuel, xPad_hue, fuel_hue, xCap_sum, yCap_sum, xPad_open, fuel_open, XTyped, YTyped, ZTyped, XTyped.add, XTyped.cheap, YTyped.cheap, xPad_typed, fuel_typed), GD/Beam.lean (lamp, beam, beam.typed, beam.live, beam.holds, beam.zero, beam.add, beam.neg, beam.mul, beam.fin), GD/Path.lean (slot_paths, output_typed, output_add, output_live, output_held, output_may, output_may_fee); proved in the collection's Lean development, except (f), written here.

*Status:* T1; the laws of products in (c) T2.

**Checks.**

- *Pads and caps agree.* For ι empty, R, I and X singletons and k = 3, xCap = 3·log 2·D/Z = log 8·D/Z, the rate of the fresh station of the one sector with alphabet ℤ/8, as (c) says.
- *Fees.* At δ = 0 the fee δ·xCap of (e) is 0 and the condition on c is the free one.

### 4.17 What the manuscript states

The manuscript OAI26TSF reaches the activation inequality through its own definitions; the differences from this roadmap, one line each:
1. Its §8.3.1 (p. 185) copies a typed signal at log #range times ∫_K (max_i v_i)⁺ dω, and its Definition 8.24 (p. 186) sets the capacity ω(K)·log #A: here 1.3, with the range of f, and the type follows from the faces of K alone.
2. Its pivot in §8.3.1 climbs in O(1/h) steps across thin strips: 1.5 uses 1.4(b) and an infimum of offered prices.
3. Its Definition 8.25 (p. 187) splices along recursive partitions, for every finite abelian group: here binary splits along the faces of the target, with groups ℤ/m (3.11–3.12).
4. Its Definition 8.26 (p. 189) deduces by finitely many uses of four rules: here realms with six rules (ground and declaration added), and transparency as holding in every realm (2.8–2.9).
5. Its Definition 8.27 (p. 189) projects to a class modulo transparent signals over an arrangement: here a signal trimmed from a chosen type sector, determined up to ≡ (3.12).
6. Its Definition 8.28 (p. 189) reads a strict projected product at the minimum over equilibria of αh₁ + (1 − α)h₂ by a Farkas certificate at vertices: here 3.13(b), at all cone pairs at level 1, by 3.10(c); strictness is the disjointness of the other factor's sector from the output.
7. Its triple crossing lemma (§8.3.3, pp. 190–191): here 3.13(c); trees of strict products have no counterpart here.
8. Its Definition 8.41 (p. 203): shares in [a, b] at positive level, for any prime and b < 1: here 4.14(a) at level 1, and p = 2 with b ≤ 1/2 in 4.15.
9. Its Proposition 8.43 (p. 203) bounds the activation below by (1 − (b − a)(k − 1)/(1 − b))₊ times (standalone activation − L/a)/N, L the leakage of its Definition 8.42: 4.15 has the factor 1 − (b − a)·2k, a certificate's claim, and the loss (2k + 1/a)(xCap + yCap − H(f, g)) for all live typed f, g, shards and repeats, with no division; the manuscript's bound on L for fresh multipliers has no counterpart here.
10. Its Assumption 8.62 (p. 222), on the certificate of its Definition 8.61 with scalar bound hA(1 − A/M): 4.15 with the certificates of 4.14, the load condition playing the part of A/M small; the bands, subslots and scores of Definition 8.61 are the prisms of ActivationOfProjectedProductsPartIV §3.9.
11. Its Theorem 14.1 with §14.2 (p. 387), radial bins with scores 2cz − c², rows and columns: 4.14(c) has that shape with the sizes as hypotheses, and the scores are the tangents of 4.14(e).
12. Its §§8.3.4–8.3.5 (pp. 191–192): no counterpart here.

*Needs:* §§1.3, 1.5, 2.8, 2.9, 3.11, 3.12, 3.13, 4.14 and 4.15.

Locators: OAI26TSF §8.3 (p. 184), §§8.3.1–8.3.5 (pp. 185–192), Definitions 8.24–8.28 (pp. 186–189), the triple crossing lemma (pp. 190–191), Definitions 8.41–8.42 and Proposition 8.43 (p. 203), Definition 8.61 and Assumption 8.62 (p. 222), §14.2 and Theorem 14.1 (p. 387).

*Status:* the manuscript states; the comparisons are written here.

### Examples

Two knots at w = 2 and the unique maximiser of the tangent at z = 0.3; the empty scalar certificate and the activation inequality for a problem without edges; the input pad of the empty slope space with alphabet ℤ/8.

### Dependencies

4.14 needs PressureLawsAndTaggedPacketsPartIV §5.10, ActivationOfProjectedProductsPartIII §2.18 and Mathlib. 4.15 needs 2.6, 3.12, 4.14, PressureLawsAndTaggedPacketsPartIV §5.10 and ActivationOfProjectedProducts §§3.7, 3.8 and 4.11. 4.16 needs 1.2, 1.3, 1.18, 2.6, 2.8, 2.9, 3.12, 3.13, 4.15, PressureLawsAndTaggedPacketsPartIV §§2.2 and 5.11 and ActivationOfProjectedProducts §§1.1, 3.7, 3.8, 4.11 and 5.12. 4.17 needs 1.3, 1.5, 2.8, 2.9, 3.11, 3.12, 3.13, 4.14 and 4.15. By clause: 4.14 uses the sectors, mass and the density of Λ of PressureLawsAndTaggedPacketsPartIV §5.10; 4.15 uses the mass of PressureLawsAndTaggedPacketsPartIV §5.10; 4.14(d) uses ActivationOfProjectedProductsPartIII §2.18; 4.16 uses ActivationOfProjectedProducts §§1.1(a), 3.7, 3.8, 4.11(c) and 5.12(c).

## Downstream consumers

A citation "§n" or "§n(x)" of this roadmap in the roadmaps below refers to the section with minor id n (Conventions). ActivationOfProjectedProductsPartV, SimultaneousArithmeticRealizationPartII, SimultaneousArithmeticRealizationPartIII and SimultaneousArithmeticRealizationPartIV use the sections named for them below; the other uses listed are planned.
- *ActivationOfProjectedProductsPartIV* is to use 4.14(a), (c), (d), (e) and 4.15(b), (c); *ActivationOfProjectedProductsPartV* uses 1.1(a), (c), 1.2(a), 1.18, 2.6(a), (b), 2.8, 2.9, 3.11(a), 3.12(b), (d), 3.13(a)–(c), 4.14(a)–(e), 4.15 and 4.16(a), (b), (c), (e), and compares its meshing of a sector with the cuts of a convex body of ConvexAnalysisAndDuality §1.6. ActivationOfProjectedProducts names this roadmap as the one that states the activation inequality, the family's headline (4.15(c)).
- *SimultaneousArithmeticRealizationPartII* uses 1.1, 1.2, 2.6, 2.8, 2.9, 3.12, 3.13 and 4.14–4.16: solo prices, types on stations, studios and typed signals, realms and agreement, free deductions, the angular projection with its algebra and the triple crossing, activation problems and certificates, the activation inequality, cheap signals, open stations, pads, beams and outputs. *SimultaneousArithmeticRealizationPartIII* uses 1.1–1.4, 2.6, 2.8, 2.9, 3.10–3.12 and 4.14–4.16: solo prices and offers, sector types, rises and their bounds, studios and typed signals, realms and agreement, free deductions, hulls, the trichotomy of a sector and a face with split pads, the angular projection, activation problems and certificates, the activation inequality, open stations, pads and outputs. *SimultaneousArithmeticRealizationPartIV* uses 1.1 (the solo price, nonnegative by its clause (b)), 1.2 and 2.6(b). The other parts of *SimultaneousArithmeticRealization* are to use 1.1, 1.2, 2.6, 4.14(a), (c), (e) and 4.15(b), (c) (Part I) and 4.15 (Part V).
- *ObstructionToMixing* (its Parts I–III) is to use 4.14, 4.14(a), (c), (e) and 4.15(b); *InterpolationAtRetainedPlaces* (its Parts III–V) 1.2, 1.2(b), (c), 1.3 and 1.3(d).
- The family's route to the inequality: the engines of nominal inner data are hydro engines (ActivationOfProjectedProductsPartIII §3.16); a scene with modular prices (ArithmeticTensorProductFormulaPartX §2.5) gives costs with, at every prime p and every embedding into ℂ_p, an arena that is a bank (ActivationOfProjectedProductsPartIV §§1.1(d) and 2.8(b)); certificates give light (ActivationOfProjectedProductsPartV §§1.4 and 1.5(e)) and light a good beacon (ActivationOfProjectedProductsPartIV §3.13(b)); under the world rules a bank at an embedding into ℂ_2 and a good beacon give the radar (ActivationOfProjectedProductsPartIV §4.17), the radar a call (ActivationOfProjectedProductsPartV §2.9(d)), and a call the activation inequality 4.15(c) (ActivationOfProjectedProductsPartV §3.14(c), (d)). Banks exist at every prime; only the prime 2 enters 4.15.
- Through the activation inequality, the collection's assemblies for ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness, which reach this roadmap through the parts above.

## Scope and ownership

This roadmap owns:
- booths, their price q_b, solo prices, offers and knowledge on a station, and the offer calculus (1.1); sector types of maps on stations and their transport along isomorphisms and products of reels (1.2); copying at a width price, the rise and capacity (1.3); the Gaussian bounds on the rise (1.4); the pivot (1.5); the type, slope and height of fresh sector stations for all costs (1.18);
- studios, kinds, the environment E.lex, galleries, typed signals, the facts on pad stations (2.6); the vertical comparison and enabled splits (2.7); realms, transparency and agreement (2.8); the soundness of free deductions (2.9);
- polyhedral cones in a real normed space, cut out by finitely many continuous linear forms, with their closure properties, the hull of two sectors and the sandwich, for sectors and for polyhedral cones with a positive form (3.10); splits, slices and split pads (3.11); pieces, paths, colorful signals and the angular projection with its algebra (3.12); refinement, products, partitions and the triple crossing (3.13);
- activation problems, ranges, scalar and matrix certificates, knots and tangents (4.14); the activation inequality as a property of a studio (4.15); cheap signals, open stations, input and multiplier pads, beams and outputs (4.16).

The facts of 1.18 on fresh sector stations for all costs belong in PressureLawsAndTaggedPacketsPartIV Layer 5, beside PressureLawsAndTaggedPacketsPartIV §5.11, which states their desk form for a kit with an estate.

It cites and does not restate:
- environments, roots, declarations, the symbol space, first names, split pads, charts, legality, sound charts, the chart filters, support, Enabled, chart prices and renamings, leads, traces, bills, the filter far, feet, appending at a fee, liveness, the Lipschitz rule, start traces, the entropy at a foot, permutations of roots and seats (ActivationOfProjectedProducts §§1.1, 1.2, 2.4, 2.5, 3.6, 3.7, 3.8, 4.9, 4.11 and 5.12);
- the flow calculus (PressureLawsAndTaggedPacketsPartIV §1.1); clocks, the horizon, reels, prices at a flavour, stations, labs with their laws, kits and their setup, whose cost of a context is a lab's price of the product of the reels of its desks (the rig of the context, Conventions), and heights (PressureLawsAndTaggedPacketsPartIV §2.2); the flow laws for the setup of every kit (PressureLawsAndTaggedPacketsPartIV §2.3(a)); sectors, cones, faces, normals, the angular measure, mass, Λ and its density, the tilted Gaussian identity, the width limit and charts (PressureLawsAndTaggedPacketsPartIV §5.10); fresh sector stations and their desks (PressureLawsAndTaggedPacketsPartIV §5.11);
- sites, core, steps and mixes (PressureLawsAndTaggedPacketsPartII §1.1, recalled in ArithmeticTensorProductFormulaPartX §2.4), configurations (PressureLawsAndTaggedPacketsPartII §1.2) and the cost class with the law copy (PressureLawsAndTaggedPacketsPartII §1.3);
- scenes (PressureLawsAndTaggedPackets §1.1), tests (PressureLawsAndTaggedPackets §1.6), flows, contexts, Q_c and ent_c (PressureLawsAndTaggedPackets §1.7), the flow laws (PressureLawsAndTaggedPackets §1.8), desks and H_x (PressureLawsAndTaggedPackets §1.9), the world rules and WAPI (PressureLawsAndTaggedPackets §2.1, named only in the route of 4.15);
- the Gaussian width and w({0, m}) = ‖m‖ (ArithmeticTensorProductFormula §§1.1 and 1.3);
- chunks with their slots and entries, wet rates, payoffs and fleets (ActivationOfProjectedProductsPartIII §2.18, cited in 4.14(d));
- Fourier–Motzkin elimination along a finite-dimensional factor, with the images and sums of polyhedral cones of finite-dimensional spaces (ConvexAnalysisAndDuality §1.5), on which 3.10(a), (b) and (e) rest, and the cuts of a convex body by finitely many hyperplanes (ConvexAnalysisAndDuality §1.6), on which the route of 3.11(a) rests. The polyhedral cones of 3.10 are those of a real normed space, cut out by continuous forms; those of ConvexAnalysisAndDuality §1.5 are cut out by linear forms on a real vector space, and the two notions agree in finite dimension.

Already in the library: the elimination of one nonnegative parameter from continuous affine inequalities (Tau Ceti `TauCeti.exists_nonneg_affine_le_iff`, `TauCeti.setOf_exists_nonneg_add_smul_forall_le_eq`, `TauCeti.IsConvexPolyhedron.sweep`), Minkowski–Weyl for cones (Tau Ceti `PointedCone.fg_iff_dualFG`), sign cells of a finite affine arrangement (Tau Ceti `TauCeti.Convex.signCell`), polyhedral cones as duals of finite sets (Mathlib `PointedCone.DualFG`), and the parallelogram law (Mathlib `parallelogram_law_with_norm`).

Boundaries:
- The proof of the activation inequality is outside this roadmap: ActivationOfProjectedProductsPartIII owns the hydro engine, and the later parts of the family named under Downstream consumers above own banks from scenes, prisms, beacons, the radar and the passage from certificates and calls to the inequality. No theorem here takes the world rules, the prism statement or an estate.
- The laws of labs, reels and stations that the T2 routes of 1.1, 1.2(c), 1.3(d), 1.18, 2.6, 2.7 and 4.16(c) use are those of PressureLawsAndTaggedPacketsPartIV §2.2 where that section states them, and otherwise the library's steps at the files named; they are not stated here.
- The manuscript's §§8.3.4–8.3.5 (costs of projections at finite depths, small integer representatives) are not treated here, and neither are the library's other files on sector projections (Haze, Shade, Dye, Paint, Spill under ANG).
- 4.15 is at the prime 2 only, with inputs in ℤ/2^k, multipliers in ℤ/2 and b ≤ 1/2; the manuscript's general-prime form is compared in 4.17 and is not a target.

## Exact supplier contracts

### From Mathlib

- `Filter.limUnder`, `le_of_tendsto_of_tendsto` (1.1).
- `ProbabilityTheory.stdGaussian`, `MeasureTheory.integral_mono_of_nonneg`, `parallelogram_law_with_norm` (‖x + y‖² + ‖x − y‖² = 2(‖x‖² + ‖y‖²) in an inner product space) (1.4).
- `Module.finBasis` (a basis of a finite-dimensional space indexed by `Fin` of its rank), `ContinuousLinearMap`, `IsCompact`, `PointedCone.DualFG`, `Submodule.FG.map` (3.10).
- `Convex.closure_interior_eq_closure_of_nonempty_interior` (in a real topological vector space, the closure of the interior of a convex set with nonempty interior is its closure) (3.11).
- `InnerProductSpace.toDual` (Riesz vectors, Conventions).
- `Nat.floor`, `abs_sub_abs_le_abs_sub` (4.14(e)).

### From Tau Ceti

- `TauCeti.exists_nonneg_affine_le_iff`, `TauCeti.setOf_exists_nonneg_add_smul_forall_le_eq`, `TauCeti.IsConvexPolyhedron.sweep`: for continuous affine rows g_i on a real topological vector space and reals a_i, some t ≥ 0 has g_i(y) + a_i·t ≤ 0 for all i exactly when the explicit rows (g_i for a_i ≥ 0, a_j·g_i − a_i·g_j for a_i < 0 < a_j) are ≤ 0 at y; sweeping a convex polyhedron along a ray keeps it polyhedral (3.10, Known). The route of ConvexAnalysisAndDuality §1.5 applies at each point the scalar step under them, `TauCeti.exists_nonneg_mul_le_iff` (over a linearly ordered field, some t ≥ 0 has a_i·t ≤ b_i for finitely many i exactly when b_i ≥ 0 for a_i ≥ 0 and a_i·b_j ≤ a_j·b_i for a_i < 0 < a_j), which needs no topology.
- `PointedCone.fg_iff_dualFG` (Minkowski–Weyl for cones in finite dimension), `Matrix.forall_dotProduct_le_iff_exists_vecMul_add_vecMul_eq` (affine Farkas lemma), as Known routes (3.10).
- `TauCeti.Convex.signCell`, `TauCeti.Convex.isOpen_signCell`, `TauCeti.Convex.closure_signCell`, `TauCeti.Convex.iUnion_signCell`, `TauCeti.Convex.signCell_disjoint`: the cells of a finite affine arrangement on the whole space, compared in Scope and ownership; they are the case P = V of ConvexAnalysisAndDuality §1.6.

### From TauCetiRoadmap.ActivationOfProjectedProducts

- §1.1: environments (a), the symbol space and its reads (c), first names and split pads (d), uniqueness of first names (i).
- §1.2: charts with emb_c and the identity of slopes (a), legal declarations (b), sound charts, "eventually along charts", support and Enabled (c), its clause (i) that charts of roots and unions of sound charts are sound, and its clause (iii) on declarations of enabled signals.
- §2.4: chart prices and renamings of contexts (h); §2.5: leads.
- §3.6: traces, bills and the filter far (b), and its clause (i); §3.7: feet; §3.8: discounts, appending at a fee with its rules (c), knowledge, liveness and the Lipschitz rule (f).
- §4.11: the entropy H_τ at a foot and its laws (c).
- §5.12: permutations of roots (a), the renaming ρ_c (b) and seats (c).

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIV

- §1.1(c): translation invariance Q(v, s + x, t shifted by x) = Q(v, s, t) under the flow laws (2.7(b)).
- §2.2: clocks and the horizon, shots, reels, prices at a flavour, rolls, stocks, ready reels and stations, labs with the laws base, prod, pull, mono, free, convex, anchor, exact, shallow and diff, the lab's price of a reel, kits and the setup of a kit, whose cost of a context is the lab's price of the product of the reels of its desks (the rig of the context, Conventions), heights; its API: prices of rolls as limits along the horizon, monotone, cold price 0 under 0 and fin ≤ cold; stocks with the push inequality and cold homogeneity; products of ready reels; ht ≥ 0 and ht of a product at most the sum; the desk of a ready reel (Layers 1, 2, 4.16).
- §2.3(a): the flow of the setup of every kit satisfies the flow laws (2.7(b)).
- §5.10: sectors with their cutting forms, cones (a), faces, normals, the angular measure and mass (b), Λ with density dens (c), √(2π)·∫_(cone K) H dγ = ∫_K H(dir s) dω for H ≥ 0 continuous and positively homogeneous (d), the width limit (e), charts and weight(normals K) = mass(K) (f).
- §5.11: the fresh sector reel of a sector, promoted to a ready reel, and its station; the desk form of 1.18 for a kit with an estate. The three facts on that station for all costs, which belong beside that section, are stated in 1.18 above (1.18, 2.6, 4.16).

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartII

- §1.1: sites, core(r), site maps, steps and Mix_t of sites.
- §1.2: configurations, goodness, holding, record(p, f), pull-backs, prod, scale_t and Mix_t of configurations.
- §1.3: costs C over (S, K) with the flavours cold and fin(v) and their laws, among them copy at the nonarchimedean flavours: C_v(x + Σ_(p∈r) record(site_a(p), f)) ≤ C_v(x) + (w(r) − w(s))·rangeLog f for s ⊆ r finite, s nonempty and x holding f at site_a(p) for p ∈ s (1.3(a)).

### From TauCetiRoadmap.PressureLawsAndTaggedPackets

- §1.1: scenes and apartments; §1.6: reads, tests, exact tests and ≤; §1.7: flows, contexts, Q_c, ent_c and reveals; §1.8: the flow laws; §1.9: desks, H_x and e_x, ports at none and at the finite places; Conventions: rangeLog. §2.1 (the world rules and WAPI) and §2.3 (the fresh desk of Grading) are named in 4.15 and in Checks only.

### From TauCetiRoadmap.ArithmeticTensorProductFormula and ArithmeticTensorProductFormulaPartX

- ArithmeticTensorProductFormula §1.1: the Gaussian width w(S) = √(2π)·∫ max_(x∈S) ⟨g, x⟩ dγ(g) (1.3, 1.4); §1.3(a): w({x, y}) = ‖x − y‖, so √(2π)·∫ ⟨z, m⟩⁺ dγ = ‖m‖ (1.4).
- ArithmeticTensorProductFormulaPartX §2.4: sites of a scene, core and site maps, recalled from PressureLawsAndTaggedPacketsPartII §1.1 (1.1).

### From TauCetiRoadmap.ActivationOfProjectedProductsPartIII

- §2.18: chunks of shape (l, m, n) with their slots x_ij, y_ki and entries (k, j); rates wet at q, Wet(R, q) (0 < q ≤ 1/100, positive rates and, when n ≥ 1, the scalar or the matrix case); the payoff (1 − 20q)·Σ R(x_ij) of a chunk; fleets, wet when every chunk is, with the payoff Σ_k h_k·payoff_k for heights h (4.14(d)).

### From TauCetiRoadmap.ConvexAnalysisAndDuality

- §2.4 (recession functions), §§1.3–1.4 (Minkowski–Weyl for polyhedra, Farkas' lemma): compared in 1.1 and 3.10.
- §1.5 (Fourier–Motzkin elimination): for a real vector space A, a finite-dimensional real vector space B and linear forms F_1, …, F_n on A × B, the projection {x : ∃ y ∈ B, F_i(x, y) ≤ 0 for all i} is {x : G_j(x, 0) ≤ 0 for all j} for finitely many linear forms G_j, each a combination of the F_i with coefficients ≥ 0 that vanishes on {0} × B, and continuous when the F_i are; images under linear maps and sums of polyhedral cones of finite-dimensional real spaces are polyhedral cones (3.10(a), (b), (e)).
- §1.6 (cuts of a convex body by hyperplanes): for a closed convex set P with nonempty interior in a finite-dimensional real space and nonconstant affine functions g_1, …, g_m, the pieces P_ε = {x ∈ P : ε_i·g_i(x) ≤ 0 for all i}, ε ∈ {1, −1}^m, have as interiors the points of the interior of P where the inequalities are strict, and the pieces with nonempty interior cover P (the route of 3.11(a), with m = 1).

### Compared only

- ConvexAnalysisAndDuality §§1.3, 1.4 and 2.4, ScatteringDiagrams §1.1 and TensorProductCombinatorics §1.3 (1.1, 3.10); LowRankRandomizedAndTensorApproximation §3.6, through PressureLawsAndTaggedPacketsPartIV §5.10(e) (1.3).

## References

- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, December 19, 2026 edition (repository openai/math, folder preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026, paper.pdf). Machine-written, not peer reviewed. Cited by printed numbers: §8.3 (p. 184) with §§8.3.1 (p. 185), 8.3.2 (p. 187), 8.3.3 (p. 189), 8.3.4 (p. 191) and 8.3.5 (p. 192); Definitions 8.24 (p. 186), 8.25 (p. 187), 8.26–8.28 (p. 189); the triple crossing lemma (pp. 190–191); Definitions 8.41–8.42 and Proposition 8.43 (p. 203); Definition 8.61 and Assumption 8.62 (p. 222); §14.2 and Theorem 14.1 (p. 387).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI/NumberTheory, commit 25d68c0 (Lean 4 with Mathlib; machine-written, not refereed). Consulted as text for definitions and routes; the sections name the files and declarations under EllipticRank/ANG, EllipticRank/Apex, EllipticRank/Gate/Drum, EllipticRank/LEX and RankCircuits/DeskTheory.
- [Zie95] G. M. Ziegler, *Lectures on Polytopes*, Graduate Texts in Mathematics 152, Springer, 1995: Lecture 1 (polytopes, polyhedra and cones; Fourier–Motzkin elimination).
