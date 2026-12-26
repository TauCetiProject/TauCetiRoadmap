# Roadmap: simultaneous arithmetic realization, part III

**Summary.** The programme this roadmap serves ends in three results that the source collection's formal assemblies reach from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (ZerosOfEllipticLFunctions); the rank of such a curve equals the order of its L-function at s = 1 (RankAndOrderOfVanishing); and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). One step of each assembly is the *realization theorem* of the five-part roadmap SimultaneousArithmeticRealization, stated in its planned Part V (SimultaneousArithmeticRealizationPartV) and reached through its Part IV and this part: under the world rules and the prism statement, every script whose theater has a house has a booking. This third part supplies three steps of that proof: a live signal is realized by a station, integer letters keep their Witt tags through projected products, and every item of a theater with a house has an initial stock. It proves none of the three results.

Its objects live over an environment of the letter supply: a number field F, a scene, costs, a kit, and units D, Z > 0 of depth and price. A *trace* τ records frozen rows of exact tests; a *foot* X of τ is an exact test at which signals f are *live* and have an entropy H_τ(X, f), a limit of chart prices; a *station* is a ready reel of the kit, with a slope e(d), a height ht(d) and cold prices. An *integer letter* is a map x : Ω → A → ℤ on the symbol space, read through the Witt projections of the worlds of a desk; it is *hazy* on a sector K when its projections vanish on the cells whose momenta avoid the cone of K. Dials, stages, theaters, items and houses are those of SimultaneousArithmeticRealization.

Its headline theorems:
- *Realization of a live signal.* If X is a foot of a trace τ and f is live at X, then for all large sound charts c some station d on the range of f realizes f at X: its rate e(d)·D/Z equals H_τ(X, f); its cold tariff at every exact test T is at most the test value p_τ(X@0 + T∘f), also beside every context whose roster has roots outside τ; its height divided by Z, plus wt_F times the savings of τ at any finite set of finite places, is at most the sum of the heights of the roots of τ; and its cold prices are at most those of the rig of c pulled back along f.
- *The dye theorem.* Let E be a studio on the axes of a dial, over a field Galois over ℚ, whose kit has an estate. If x is a clear letter on a sector K, y a flake on a sector L, both live at a foot X, and K, L graze a rectangle J at ε, with #A ≤ 1/ε, side ≥ 0 and side·e^(width(i)) ≤ e^(1/ε) for every i ∈ A, then for every m ≥ 1 the projected product proj_J(x·y mod m) has a shade whose trim grows by 2ε, whose side grows by the factor e^(N/2) and whose fee is ε^100000·D/Z.
- *The initial stock.* In a theater (its field Galois over ℚ) with a house, every item (an SKU with a height h and a rate e) has an initial supply: a shard r and a pile on Pair(r) with height at most h + 1/(4N) and rate at least e − 1/(4N), whose integer lifts carry costumes at every row and slot.

PressureLawsAndTaggedPacketsPartIV supplies reels, stations, kits, estates and their traffic, sectors and fresh sector stations; PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartIII the worlds, Witt projections and tags, the world and tag rules and the prism statement; ActivationOfProjectedProducts the charts, traces, test values, feet, entropy at a foot, seats and rosters, and ActivationOfProjectedProductsPartII solo prices, sector types, studios, typed signals, realms, the angular projection, activation problems and the activation inequality; SimultaneousArithmeticRealization and SimultaneousArithmeticRealizationPartII dials, stages, theaters, SKUs, items, houses, far targets, lifts of shards, piles and the return trip. SimultaneousArithmeticRealizationPartIV and SimultaneousArithmeticRealizationPartV consume this part.

## How to read the build

Below, Layer 0 develops a calculus of reels (scripts and plays, extensions, attachments, promotion and upgrades) on which the realization runs; Layer 1 realizes live signals by stations, through grafted clocks, multi-scale attachments, mirrors of charts and a cash-out script; Layer 2 treats integer letters with Witt tags: haze and walls, tags on subcells, lit and washed letters and costumes, tags through a projected product, shades, short integer representatives, the dye theorem and the minting of shaded letters into one station; Layer 3 builds the initial stock of a theater with a house from pallets, sources, flights and pools. The comparison with the manuscript closes Layer 3.

## Conventions

- **Sources and status.**
  - OAI26TSF (M2) is the manuscript *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, cited by printed numbers and pages. OAI26lib is its formal library at commit 25d68c0; its locators are paths followed by declaration names in plain type, abbreviated LX = lean/OAI/NumberTheory/EllipticRank/LEX, ANG = EllipticRank/ANG, MK = EllipticRank/ANG/Mask, GT = EllipticRank/Gate/Tag, DT = lean/OAI/NumberTheory/RankCircuits/DeskTheory and W = RankCircuits/W. They are the library's names, not Lean names of this roadmap. Both texts are machine-written and unrefereed.
  - Every section carries a status. *T1*: the route written is complete from Mathlib, Tau Ceti, the cited sections and earlier sections; "T1 given X" names the cited clauses of weaker status that the route uses. *T2*: the statement is exact; the route names the library's steps in order with what each takes, and the detailed proof is the collection's at the files named. *Definitions*: a part of a section that only defines. "Proved in the collection's Lean development" means that the library has a declaration with a closed term for the statement; nothing is built here, and no statement rests on the library being free of sorry. 3.17 is a *comparison* and states no target.
  - The library closes inequalities among powers of s and ε by tactics that display no steps; every such inequality that a T1 route below uses is written out.
- **Numbering.** The other parts of this family cite the sections of this roadmap as §1–§17; here the minor id is that number, and every clause keeps its letter:

  | Cited as | Here | Subject |
  | --- | --- | --- |
  | §§1–4 | 1.1–1.4 | grafted clocks and multi-scale attachments; screens, blanks, echoes and mirrors; the cash-out script; realizations of a live signal |
  | §§5–12 | 2.5–2.12 | haze; walls and broadening; lit and washed letters, costumes; tags through a projected product; shades; short integer representatives; the dye theorem; types along stations, minting, seats |
  | §§13–16 | 3.13–3.16 | starters and slacks; pallets and sources; flights; pools and the initial stock |
  | §17 | 3.17 | the comparison with the manuscript |
  | — | 0.18, 0.19 | the calculus of reels |
  | — | 2.20 | tags on subcells (clause 2.5(e)) |
  | — | 1.2(f), 2.11(d), 3.16(c) | the credit floor in general; the dye property and the initial supply without the hypotheses WAPI and PrismAPI |

  A citation "§n" or "§n(x)" of this roadmap in another part of the family, for n from 1 to 17, means the section with minor id n here and its clause (x); the clauses (i)–(v) of 1.3(b) keep their labels.
- **The suppliers' numbering.** Every supplier is cited by the ids of its sections, with a section sign. In ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII, SimultaneousArithmeticRealization and SimultaneousArithmeticRealizationPartII the minor number of a section's id is the number by which its family cites it: for instance ActivationOfProjectedProducts §4.11 is entropy at a foot, ActivationOfProjectedProductsPartII §4.15 the activation inequality, SimultaneousArithmeticRealization §3.15 voices and houses, SimultaneousArithmeticRealizationPartII §2.5 piles. The other parts of this family cite PressureLawsAndTaggedPackets and its Parts II–IV by family numbers, which read as follows here:

  | Supplier | Family numbers | Sections cited here |
  | --- | --- | --- |
  | PressureLawsAndTaggedPackets | 1(a), 1(b), 1(c), 1(d), 3(a), 4, 5(b), 5(c) | 1.1, 1.3, 1.4, 1.5, 1.9, 2.1, 2.3, 2.4 |
  | PressureLawsAndTaggedPacketsPartII | 2 (good configurations) | 1.2 |
  | PressureLawsAndTaggedPacketsPartIII | 7, 8, 9 | 3.7, 3.8, 4.9 |
  | PressureLawsAndTaggedPacketsPartIV | 2, 3(a), 10, 11 | 2.2, 2.3(a), 5.10, 5.11 |
  | SimultaneousArithmeticRealizationPartII | 4(b) (joint packets; the family cites it for inlets and the traffic of a kit, which that section itself takes from PressureLawsAndTaggedPacketsPartIV §2.2) | PressureLawsAndTaggedPacketsPartIV §2.2 (traffic) and PressureLawsAndTaggedPacketsPartIV §2.3(a) (an estate gives traffic) |
- **Needs lines and Dependencies.** The sections of SimultaneousArithmeticRealization that a section uses are cited at the claims of its statement and route and listed, section by section and with the section sign, in the Dependencies paragraph of its layer. The Needs line of a section carries its other prerequisites: the sections of this roadmap, of PressureLawsAndTaggedPackets and its Parts II–IV, of ActivationOfProjectedProducts and ActivationOfProjectedProductsPartII, of SimultaneousArithmeticRealizationPartII and of ConvexAnalysisAndDuality, and the Mathlib declarations. The prerequisites of a section are its Needs line together with its entry in the Dependencies paragraph of its layer.
- **The field and the hypotheses.** The number field of an environment, a studio or a theater is written F (ActivationOfProjectedProducts and SimultaneousArithmeticRealization write K), since K is a sector here; wt_F = 1/[F : ℚ] (PressureLawsAndTaggedPackets, Conventions). WAPI, the world rules with the tag rule (PressureLawsAndTaggedPackets §2.1), and the prism statement PrismAPI (PressureLawsAndTaggedPacketsPartIII §3.7) are hypotheses wherever a clause says "under WAPI" or "under PrismAPI"; both are theorems (PressureLawsAndTaggedPacketsPartIII §§3.8 and 4.9(d)), and 2.11(d) and 3.16(c) state the two headlines that the later parts use without them. An *estate* of a kit (PressureLawsAndTaggedPacketsPartIV §2.2) is defined under WAPI and is a hypothesis wherever a clause says "with an estate"; "with traffic" asks only that the kit have traffic (PressureLawsAndTaggedPacketsPartIV §2.2), which an estate gives (PressureLawsAndTaggedPacketsPartIV §2.3(a)). A *house* of a theater (SimultaneousArithmeticRealization §3.15(d)) is an estate of its kit together with, for all units D, Z > 0, the activation inequality (ActivationOfProjectedProductsPartII §4.15(c)) in the studio spaceAt(D, Z) of the theater; it is a hypothesis of 3.14(c), 3.15 and 3.16. ActivationOfProjectedProductsPartV proves the activation inequality, under WAPI, for studios whose costs carry a bank arena over 2 (the bank of the planned ActivationOfProjectedProductsPartIV), and the realization theorem takes the house as a hypothesis. "F Galois" means Galois over ℚ and is assumed only where said: the tag rule and the clause fine of the prism statement need it, so it enters 2.7(c)–(e), 2.8(d) and (f), 2.9(b), 2.11, 2.12(c)–(d) and 2.20 (clause 2.5(e)); Layers 0 and 1, 2.5(a)–(d), 2.6, 2.9(a), 2.10 and 2.12(a)–(b) hold over every number field. A theater's field is Galois over ℚ by definition (SimultaneousArithmeticRealization §2.9), which the uses of 2.7, 2.11 and 2.12 in Layer 3 need.
- **Reels and stations.** Clocks, the horizon (a horizon in general), light maps, shots and Adv, reels with their ports and trials, prices at a flavour, rolls, stocks, rails, ready reels, stations with slope e(x) = H_x(id) and H_x(f), the cold price of x under rec(1, f), budgets, potentials pot_x, credits and tightness, cap, heights ht, liquid prices, labs, kits and their setups, the desk of a ready reel, watching an arena through a world, estates, inlets, residuals, flights and traffic are those of PressureLawsAndTaggedPacketsPartIV §2.2. The *product* x × y of reels x on (Ω, α) and y on (Ω′, β) is the reel on (Ω × Ω′, α × β) with port port_x × port_y whose shot at each clock is the sum of the shots of x and of y at that clock pulled back along the two projections; the product of a finite family of reels is formed in the same way (OAI26lib DT/Pi.lean, pi, pi_shot, pi_port). These are the products of the setup of a kit and of the API of PressureLawsAndTaggedPacketsPartIV §2.2. *Slopes add over products:* for stations x_1, …, x_n of a kit, e(x_1 × ⋯ × x_n) = e(x_1) + ⋯ + e(x_n). Indeed, by the definition of the setup, the context with desks x_1, …, x_n and the one-desk context of their product, which is ready, have the same costs at starts 0, both being prices of the product reel (a product of one reel is isomorphic to it, and lab prices do not change along isomorphisms, the law pull); on the first, ent of the identity is Σ_i e(x_i) (PressureLawsAndTaggedPacketsPartIV §1.1(f), ent of an injective map, the setup of every kit satisfying the flow laws by PressureLawsAndTaggedPacketsPartIV §2.3(a)); on the second it is e of the product, the desk of a ready reel having entropy e and ent equal to H (PressureLawsAndTaggedPacketsPartIV §2.2, API). The library proves the general form, H of a product at a coordinatewise map being the sum of the H of the factors (DT/Family.lean, H_tuple). A *roll* is used in its sense there (the class of reels, containing the stocks, for which prices are limits along the horizon). Configurations, goodness, holding, record(p, f), pull, shift, scale and prod are those of PressureLawsAndTaggedPacketsPartII §1.2, sites and core(d) = (d, 0) those of PressureLawsAndTaggedPacketsPartII §1.1, costs C over (S, F) and the flavours cold, fin(v) and arch(σ) those of PressureLawsAndTaggedPacketsPartII §1.3. rec(d, f) = record(core(d), f) (send(d, f) in PressureLawsAndTaggedPacketsPartIV); price_v(x, T) is the price of a reel x at the flavour of v under the configuration T, and price_c(x, T) the cold price.
- **The letter supply.** Environments with units D, Z, the symbol space Ω, spots, roots, declarations with pads and residuals res_a, "uses", charts c with ctx(c), read_c and emb_c, soundness, "eventually along charts", support and scoping are those of ActivationOfProjectedProducts §1.1 and ActivationOfProjectedProducts §1.2; e(p), ht(r) and rate(d) = e(d)·D/Z are those of ActivationOfProjectedProducts §1.2(a), and ht_E(d) = ht(d)/Z. Tests are those of PressureLawsAndTaggedPackets §1.6, with exact(d, f) the exact read of f at depth d, X@d the test X with every depth set to d, r∗X with every depth multiplied by r and solid(X) the test X with each probe read (d, ℓ, g) replaced by exact(d, g) (ActivationOfProjectedProducts, Conventions). q_c(v, u, T) and e_c(f) are those of ActivationOfProjectedProducts §2.4, inc_c that of ActivationOfProjectedProducts §2.5; traces τ with m rows, roots(τ), the earnings earned_τ, w(κ) = κ(m), prolog_c, offset_c, bills and far(τ) those of ActivationOfProjectedProducts §3.6; test values q_τ, p_τ = q_τ(cold, ·), validity, feet and "τ holds on c" those of ActivationOfProjectedProducts §3.7; liveness, knowledge and appending those of ActivationOfProjectedProducts §3.8; start(s) and τ + s those of ActivationOfProjectedProducts §4.9; manifest_c(u, X), the configuration of (D∗X)∘emb_c shifted by −D·u, that of ActivationOfProjectedProducts §4.10(a) (written M_c(u, X) there); H_τ(X, f) = p_τ(X@0 + exact(1, f)) that of ActivationOfProjectedProducts §4.11; seats y with their roots and signals sym_y that of ActivationOfProjectedProducts §5.12; rosters ρ of a context z with vec_ρ and roots(ρ) those of ActivationOfProjectedProducts §5.13. rig(z) is the rig of a context z of the kit's flow at starts 0, the rig of a chart c that of ctx(c); for a test t, manifest(t) = Σ rec(d, h) over its exact reads (d, h) (ActivationOfProjectedProductsPartII §1.1, written man(t) there). The *tariff* of a reel x at an exact test T on its alphabet is tariff(x, T) = price_c(x, manifest(D∗T))/Z.
- **Studios and the angular calculus.** Studios E (a number field F, a scene, costs, a kit, a chart a on ι, units D, Z), E.lex, Ω_E, gallery(c) and Typed(K, f) are those of ActivationOfProjectedProductsPartII §2.6; tap(f, p) and solo prices solo_x(f, p) those of ActivationOfProjectedProductsPartII §1.1; the type Type_x(K, f) of a map on a station that of ActivationOfProjectedProductsPartII §1.2; rises that of ActivationOfProjectedProductsPartII §1.3; realms, "held", ≡ and transparency those of ActivationOfProjectedProductsPartII §2.8; splits (L, R) of a sector by a face (its Conventions), the trichotomy and split pads with coordinates L(·), R(·) those of ActivationOfProjectedProductsPartII §3.11; colorful signals and the angular projection proj_K those of ActivationOfProjectedProductsPartII §3.12; activation problems, Ready, xCap, outputs, open stations, multiplier pads and input-typed signals those of ActivationOfProjectedProductsPartII §4.14, ActivationOfProjectedProductsPartII §4.15 and ActivationOfProjectedProductsPartII §4.16.
- **Slopes, sectors and momenta.** Mom = ℝ^({∗} ⊔ ι), p_∗, slopes, dir(s) = (1, s), sectors K with cone(K), faces and normals, the angular measure and mass(K), and rectangles rect(c, w) are those of PressureLawsAndTaggedPacketsPartIV §5.10; a *face* is a linear form on Mom, p̂ its Riesz vector, side(p) = {s : p(dir s) ≤ 0}, e_∗ the form p ↦ p_∗, and the hull of sectors that of ActivationOfProjectedProductsPartII §3.10. For a chart a of a scene on ι, the momentum space M_F of its frame F is identified with Mom (PressureLawsAndTaggedPacketsPartIV §5.10(f)), and mom(q) ∈ Mom is the momentum of q ∈ M_F. The fresh sector station on K is that of PressureLawsAndTaggedPacketsPartIV §5.11.
- **Worlds and tags.** Frames F, slabs slab_F(b), cells, cuts, horizontally bounded and positive sets are those of PressureLawsAndTaggedPackets §1.1; the laws of the projections e_(F,U) (cut, intersection, tandem) those of PressureLawsAndTaggedPackets §1.3; W(A), A_inf, ghost_j, the lifted projections e^W_(F,U), wval, branch(v, j) and signal(f) those of PressureLawsAndTaggedPackets §1.4, branch(v) being branch(v, 0); worlds w, proj_(F,U), forward worlds, Tag_w(F, U, v, n, f) and Carries those of PressureLawsAndTaggedPackets §1.5, with Carries(d, f; d′, g) and Vanish for desks those of PressureLawsAndTaggedPackets §1.9. An integer map x : α → ℤ is read in A_inf through ℤ → A_inf. A band j = (a_j, b_j) has 0 < a_j < b_j (PressureLawsAndTaggedPackets, Conventions).
- **Dials, theaters and items.** Dials (with d, s, zmin, M, ε, the scale with G and H, N, n and k) are those of SimultaneousArithmeticRealization §2.7; stages, shards, rows i < 2N, sites site(i, c), ω, W, the register, Pair(r) and R = ℤ/2^k those of SimultaneousArithmeticRealization §2.8, the stage's set of lanes being written 𝔇 and Lane = 𝔇 ⊔ 𝔇; theaters, the units E(r) and Z(r) = n·E(r), spaceAt(D, Z) and space(r) = spaceAt(n, Z(r)) those of SimultaneousArithmeticRealization §2.9; SKUs with stripes γ = (form_γ, ι_γ, b_γ, m_γ), In(γ, trim, j), Short, TrueOn, Fit and Supply those of SimultaneousArithmeticRealization §3.12(a); base and items A, with A.sku, A.h and A.e, those of SimultaneousArithmeticRealization §3.12(b); pitch, line and lift(i, l, ·) those of SimultaneousArithmeticRealization §3.13(a); the source box S = rect(0, all widths 2s^(−20)), λ = ⌈ε^(−4000)⌉, m_J = ⌈λ/mass(J)⌉, problem(Y, J) and Good(Y, J) those of SimultaneousArithmeticRealization §5.18 (written there with Z for J). Lifts of shards and common shards are those of SimultaneousArithmeticRealizationPartII §2.3(a), and piles on Pair(r), with rate e(desk)/E(r) and height ht(desk)/Z(r), those of SimultaneousArithmeticRealizationPartII §2.5(a).
- **Letters.** Letters that the family uses twice are kept apart as follows. K, L, Y and J are sectors (J is written Z in the library and in SimultaneousArithmeticRealization §5.18); F is the number field. θ is a multi-scale attachment (1.1) and m a modulus or the number of rows of a trace (1.3); μ is the function of 1.2(a) and (f); η is the size parameter of 2.10 and 2.11 (H in the library), and H is the dial's scale, entropies always carrying a subscript and an argument (H_τ(X, f), H_x(f)); 𝒩 is a finite set of faces (2.5, 2.6), N the dial's; n is the number of scales of 1.1, a tag order in 2.5 and 2.8, and the dial's n in Layer 3; σ and κ are clocks in Layer 1; w is a world in 2.5 and the side of a letter in 2.7–2.12, and ℓ the logarithmic side of a costume or a pallet; V is a finite set of finite places in 1.3 and 1.4; γ is a stripe; Π an activation problem; 𝒟 a dial in 2.11; a₀ and b₀ the ends of the range of a flight (3.15); χ and φ the symbols of the tray and of the tank (3.15); G is the frame of the chart a in Layer 2, the dial's scale constant in Layer 3 (as in 0 ≤ A.e ≤ G^4 and ρ ≤ G ≤ n), and, in 3.15(c) and the routes of 3.15(c) and (d), also the test exact(0, χ) + exact(0, φ), wherever it stands as the test of an entropy H_τ(G, ·), a shade (τ, G, …) or a foot.
- **Words with other meanings.** A *flight* of a reel (PressureLawsAndTaggedPacketsPartIV §2.2) is not a flight of 3.15. A *port* of a reel is not a port p = (slot, row) of 3.16. The cash-out script block(τ, c, X, f) of 1.3, a block of Grading (PressureLawsAndTaggedPackets §2.3, used in 2.12(a)) and the blocks of decks of SimultaneousArithmeticRealizationPartII are three things. A stock of reels (PressureLawsAndTaggedPacketsPartIV §2.2), the stock of a stage (SimultaneousArithmeticRealization §1.1) and "in stock at J" (3.14) are three things. Lifts of shards (SimultaneousArithmeticRealizationPartII §2.3(a)) are not lift(i, l, ·) (SimultaneousArithmeticRealization §3.13(a)). The source of an item (3.14) is not the source box S. A mirror or an echo here is not the Echo of lyrics of SimultaneousArithmeticRealization, and screens here are not the screens of SimultaneousArithmeticRealizationPartIV. space(t) of 3.15 is spaceAt(1, 1), not space(r) = spaceAt(n, Z(r)). The rate of a station (ActivationOfProjectedProducts §1.2(a)) is not the rate of a pile (SimultaneousArithmeticRealizationPartII §2.5(a)). A pool here is not a pool of PressureLawsAndTaggedPacketsPartIII. The tray of 3.15(c), a seat of the crate, is not a tray of ActivationOfProjectedProductsPartV §3.12, which is a bid. Tinting (1.4(a)) is not the library file W/Tint.lean. The upgrade of a reel at a configuration (0.19) is not the relation Upgrade(x, y, prev, c) between desks of PressureLawsAndTaggedPackets §2.9. Fit and Good are those of SimultaneousArithmeticRealization §§3.12(a) and 5.18(a), not the predicates of PressureLawsAndTaggedPackets §§2.9–2.10; Ready is that of ActivationOfProjectedProductsPartII §4.15(b), a ready reel that of PressureLawsAndTaggedPacketsPartIV §2.2; a foot is that of ActivationOfProjectedProducts §3.7, a good configuration that of PressureLawsAndTaggedPacketsPartII §1.2; a bank arena is that of the planned ActivationOfProjectedProductsPartIV, a wallet bank that of SimultaneousFeasibilityOfPrices, stated in SimultaneousFeasibilityOfPricesPartII §0.12(e). In Layer 2 a cell, a frame and a site are those of PressureLawsAndTaggedPackets §1.1 and PressureLawsAndTaggedPacketsPartIV §5.11; in Layer 3 a cell and a site are those of SimultaneousArithmeticRealization §1.1 and SimultaneousArithmeticRealization §2.8, and the frame is the theater's chart (SimultaneousArithmeticRealization §2.9).
- **Conventions with a witness.**
  - *The flank fee.* flankFee(n) = (1 + n₁/‖n‖)/2 (PressureLawsAndTaggedPackets §2.4), n₁ the coordinate at ∗: the fee of the unit vector at ∗ is (1 + 1)/2 = 1, and that of its negative is (1 − 1)/2 = 0. For the face ±e_i − u·e_∗ (u > 0) the Riesz vector has first coordinate −u and norm √(u² + 1), so its fee is (1 − u/√(u² + 1))/2; at u = 1 this is (1 − 1/√2)/2 ≈ 0.146447, below 1/u = 1, as 2.6(d) uses.
  - *Tariffs of taps.* For a stock x and g on its alphabet, tariff(x, exact(1, g)) = H_x(g)·D/Z: the manifest of D∗exact(1, g) is rec(D, g), whose cold price is D·H_x(g) by the cold scaling of stocks (PressureLawsAndTaggedPacketsPartIV §2.2, API). With D = Z this is H_x(g); a definition without the division by Z would give D·H_x(g).
  - *Spillage.* spillage(L, η) = (2L + 8)/η; spillage(log 2, 2) = (2·0.693147 + 8)/2 ≈ 4.693147.
  - *Least absolute residues.* For R = ℤ/4, Mathlib's `ZMod.valMinAbs` sends the classes of 3 and 2 to −1 and 2 (the value y with 2y ∈ (−4, 4]): the integer −2 has residue 2 ≠ −2, which is why 3.13(c) asks 2|z| < 2^k.
- **Choices and junk values.** A test value q_τ(v, T) is unspecified when no limit exists (ActivationOfProjectedProducts §3.7) and is used only for valid tests. The realizing station of 1.4(b) is an existence statement. The representatives minus and plus of 2.10(b) are the least nonnegative ones (`ZMod.val`). λ and m_J are ceilings (Mathlib `Nat.ceil`). No datum that a statement depends on is chosen without being named.
- **Formal statements.** The three headline theorems, the realization of a live signal, the dye theorem and the initial stock, rest on reels, traces, studios, worlds and theaters, carriers of other roadmaps and not of the pinned libraries, so they are not statable at the pins; the roadmap's Lean file states nothing, and its module docstring says so. The credit floor 1.2(f) is statable from Mathlib alone, but it is a lemma on an arbitrary additive commutative monoid that names none of the roadmap's objects, not a headline; it is stated in this README only, as are the clock identities of 1.1(a), the cone lemma in the route of 2.6(a), and the inequalities among real numbers of 2.6(d), 2.8(e), 2.10(a) and 3.13(b).
- **Universes.** Number fields, sets of labels, alphabets and the index sets of problems lie in the lowest universe, as in the library; the monoid R of 1.2(a) and (f) lies in any universe.

## Layer 0: a calculus of reels

This layer gives the reels of PressureLawsAndTaggedPacketsPartIV §2.2 the calculus on which the realization of Layer 1 runs: scripts, plays, open scripts and scripted reels; extensions of a reel along a map, along which caps grow; attaching a configuration, rebasing, promotion and upgrades; inlets of products; and the forward worlds of an estate. Both sections belong with the kits of PressureLawsAndTaggedPacketsPartIV Layer 2 (kits, estates and the pressure laws), whose §2.2 defines reels, residuals, flights and traffic and whose §2.3 lets an estate give traffic. No clause of this layer assumes an estate, WAPI or a Galois field, except 0.19(f).

### 0.18 Scripts, plays and extensions

Let C be costs over (S, F), α, β, γ finite nonempty sets of labels, Ω, Ω′, Ω₁ finite nonempty sets and x a reel on (Ω, α). In the bullets on plays, open scripts and scripted reels and in (b) and (c), y is a reel on (Ω, β), on the space of x, since a play compares shots of y with shots of x; in the bullet on extensions and in (a), y is a reel on (Ω′, β).

- A *script* on α is a triple 𝔰 = (A, fee, depth) of a configuration A on α and two reals.
- A *play* of 𝔰 from a clock σ to a clock κ, Play(x, y, 𝔰, σ, κ), means: the configuration of the shot of y at κ, shifted by depth, is the configuration of the shot of x at σ plus A pulled back along port_x; and the charge of the shot of y at κ is that of x at σ plus fee.
- 𝔰 is *open* for (x, y) if A is good, depth ≥ 0, and every clock σ ≥ 0 has a play to some clock κ ≥ 0.
- y is *scripted over x along* f : α → β if port_y = f ∘ port_x; every clock κ ≥ 0 is reached, from some clock σ ≥ 0, by a play of some open script; and some script (scale_0 A, 0, 0) is open.
- y is an *extension* of x along f : α → β if f is onto and, for every ready reel z on (Ω₁, γ): H_(y×z)(g) ≤ H_(x×z)(g ∘ (f × id)) for every map g on β × γ, and budget(x × z) ≤ budget(y × z).
- For a script 𝔰 on α, f : α → β and a configuration T on β × γ, augment(𝔰, f, T) is the configuration on α × γ given by A pulled back along the first projection plus (T shifted by depth) pulled back along f × id. A reel z *placed at* d has each shot shifted by d (PressureLawsAndTaggedPacketsPartIV §2.2).

**Statement.**

(a) If y is an extension of x along f and y′ an extension of y along g, then y′ is an extension of x along g ∘ f. If x and y are ready and y is an extension of x along f, then cap(x) ≤ cap(y); if x and y are rolls, H_y(g) ≤ H_x(g ∘ f) for every map g on β.

(b) Let port_y = f ∘ port_x, 𝔰 = (A, fee, depth) open for (x, y), and x, y rolls. For every flavour v and good T on β, price_v(y, T) ≤ price_v(x, A + (T shifted by depth) pulled back along f) − fee. For every roll z on (Ω₁, γ) and good T on β × γ (the *duet bound*), price_v(y × z, T) ≤ price_v(x × (z placed at depth), augment(𝔰, f, T)) − fee.

(c) Let y be scripted over x along f. If x and y are rolls and z is ready, then budget(x × z) ≤ budget(y × z). If x, y and z are stocks and T on β × γ is good, then price_c(y × z, T) ≤ price_c(x × z, T pulled back along f × id). A stock scripted over a stock along f is an extension of it along f.

Route (T2), the library's steps in order.
- (a) Compose the two inequalities. Caps are monotone along budgets that grow in every product context (PressureLawsAndTaggedPacketsPartIV §2.2, API: cap is monotone). For H, compare x with the product of x and the one-point ready reel (DT/Extension.lean, Extension.H), whose H is that of x.
- (b) The bill of a play: the bill at v of the trial of y under T at κ is the bill at v of the trial of x under A + (T shifted by depth) pulled back along f at σ, minus fee (Play.bill); prices of rolls are limits of the bills of trials along the horizon (PressureLawsAndTaggedPacketsPartIV §2.2, API), and every σ ≥ 0 has a play. The duet bound is the same with independent clocks on the two factors of a product (duet, Roll.price_duet, Play.bill_duet, OpenScript.le_duet).
- (c) The budget comparison approximates each test's profile on y × z by tests on x × z up to additive constants (Roll.budget_le_of, Scripted.budget); the cold clause is the duet bound for the open zero script at the cold flavour (Scripted.cold); for the extension, f is onto because the port of the stock y is onto, and the two inequalities are the first two clauses (Scripted.extension).

*Needs:* PressureLawsAndTaggedPacketsPartIV §2.2; PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3.

Locators: OAI26lib DT/Extension.lean (Extension, Extension.trans, Extension.cap, Extension.H, duet, Roll.price_duet, Roll.budget_le_of, Script, Play, OpenScript, Scripted, Script.augment, OpenScript.good_aug, Play.bill, OpenScript.price, Play.bill_duet, OpenScript.le_duet, Scripted.budget, Scripted.cold, Scripted.extension); proved in the collection's Lean development.

*Status:* definitions; (a)–(c) T2.

**Checks.**

- *The zero script.* Every reel x is scripted over itself along the identity: the script (0, 0, 0) is open, its play from κ to κ adds nothing, and it is of the form (scale_0 A, 0, 0) with A = 0. For it the bound of (b) reads price_v(x, T) ≤ price_v(x, T), an equality; a definition of a play that added the charge with the opposite sign would turn the bound of (b) for a script with fee > 0 into price_v(y, T) ≤ price_v(x, ·) + fee, which no longer lowers prices.

### 0.19 Attaching, rebasing, promotion and upgrades; inlets of products; the worlds of an estate

Let x be a reel on (Ω, α).

- *Rebasing* x along f : α → β by a real function d of clocks gives the reel on (Ω, β) with port f ∘ port_x whose shot at κ is the shot of x at κ shifted by d(κ).
- *Attaching* a configuration T on α gives attach(x, T): its port is that of x, and its shot at a clock κ is the shot of x at the clock (κ(1), κ(2), …) plus the pull-back along the port of the shot (T scaled by κ(0), charge κ(0)·price_c(x, T)). So T is installed on a new slowest scale with its cold price as charge.
- The residual of x along f : α → β is attach(x, rec(1, f)), and the flight of x along f at T is the residual with T attached, rebased along f by κ ↦ −κ(1) (PressureLawsAndTaggedPacketsPartIV §2.2, recalled).
- The *promotion* of x is its flight along the identity at the configuration 0. The *upgrade* of x at T is the promotion of attach(x, T); its *loss* is e(x) − e(upgrade).

**Statement.**

(a) For a stock x and a good T, attach(x, T) is a stock, scripted over x along the identity, hence an extension of x along the identity (0.18(c)). If x is a stock, f is onto, d is light, d(κ + κ′) = d(κ) + d(κ′), d(r·κ) = r·d(κ) for r ≥ 0, and for every clock κ ≥ 0 the shot of x at κ, shifted by d(κ), holds f ∘ port_x at the site 0, then x rebased along f by d is a stock.

(b) For a stock x, an onto f and a good T, the flight of x along f at T is ready, scripted over x along f and an extension of x along f; and price_v(residual of x along f, T) ≤ price_v(x, T) at every flavour v for good T.

(c) For a stock x, the promotion of x is ready, has slope e(x), is an extension of x along the identity, and for every flavour v, good T and d ≥ 0 has price_v(promotion, T) ≤ price_v(x, rec(d, id) + T shifted by d) − d·e(x); in particular price_v(promotion, T) ≤ price_v(x, T).

(d) For a stock x and a good T, the upgrade of x at T is ready, an extension of x along the identity, has the slope of attach(x, T), and its loss is ≥ 0; for ready x, cap(x) ≤ cap(upgrade).

(e) For reels x on (Ω, α) and y on (Ω′, β) with Ω′ nonempty, x is an inlet of x × y along the first projection; for a finite family (x_i) of reels with nonempty spaces, each x_i is an inlet of their product along the i-th coordinate (inlets as in PressureLawsAndTaggedPacketsPartIV §2.2).

(f) Under WAPI, for a kit with an estate (PressureLawsAndTaggedPacketsPartIV §2.2), the world of every desk of its setup at every finite place is forward (PressureLawsAndTaggedPackets §1.5).

Route (T2), the library's steps.
- (a) Installation of a slowest scale keeps the clauses of a stock (DT/Attach.lean, install, Stock.attach); the scripts (scale_r T, r·price_c(x, T), 0), r ≥ 0, play x into attach(x, T) (DT/Flight.lean, attach_scripted), and 0.18(c) gives the extension (Stock.attach_ext). Rebasing: the clauses of a stock one by one (DT/Rebase.lean, rebase, Joined.rebase, Scaled.rebase, Stock.rebase).
- (b) The itinerary scripts (scale_a rec(1, f) + scale_b T, a·H_x(f) + b·price_c(residual, T), a), a, b ≥ 0, play x into the flight (DT/Flight.lean, itinerary, flight_play, itinerary_open, flight_scripted); readiness from the rail along the edge (DT/Edge.lean, Stock.flight_result; DT/Flight.lean, Stock.flight); the extension by 0.18(c) (Stock.flight_ext); the residual's prices (Stock.residual_price).
- (c) The flight along the identity (DT/Flight.lean, promote, Stock.promote, Stock.promote_e, Stock.promote_ext, Stock.promote_bound, Stock.promote_price).
- (d) (a) and (c) composed (DT/Support.lean, upgrade, loss, Stock.upgrade, Stock.upgrade_ext, Stock.upgrade_e, Stock.loss_nonneg, Ready.upgrade_cap), the loss being ≥ 0 by 0.18(a) for H at the identity.
- (e) The projections are onto and the shots of a product are sums of pulled-back shots (DT/Traffic.lean, inlet_left, inlet_pi).
- (f) The reel of a desk watches the estate's arena through the desk's world, and a behind reel watching an arena has a forward limit world (DT/Estate.lean, Estate.forward; DT/Sees.lean).

*Needs:* §0.18; PressureLawsAndTaggedPacketsPartIV §§2.2 and 2.3; PressureLawsAndTaggedPacketsPartII §§1.1 and 1.2; PressureLawsAndTaggedPackets §§1.5 and 2.1.

Locators: OAI26lib DT/Attach.lean (install, tariff, attach, Stock.attach), DT/Rebase.lean (rebase, placeAt, Stock.rebase), DT/Edge.lean (residual, flight, Stock.flight_result), DT/Flight.lean (attach_scripted, Stock.attach_ext, Stock.residual_ext, itinerary, flight_play, itinerary_open, flight_scripted, Stock.flight, Stock.flight_ext, Stock.residual_price, Stock.residual_trivial, promote, Stock.promote, Stock.promote_e, Stock.promote_ext, Stock.promote_bound, Stock.promote_price), DT/Support.lean (upgrade, loss, Stock.upgrade, Stock.upgrade_ext, Stock.upgrade_e, Stock.loss_nonneg, Ready.upgrade_cap), DT/Traffic.lean (inlet_left, inlet_pi), DT/Estate.lean (Estate.forward); proved in the collection's Lean development.

*Status:* definitions; (a)–(f) T2.

**Checks.**

- *The rebasing keeps the slope.* For a stock x, the residual along the identity has H(id) = 0 (DT/Flight.lean, Stock.residual_trivial), while the promotion, which is this residual with the configuration 0 attached and then rebased by κ ↦ −κ(1), has slope e(x) by (c). A promotion defined as the residual without the rebasing would therefore give a station of slope 0 from every stock.

### Examples

The zero script and the scripts of an attachment (0.18, 0.19(a)); the residual along the identity against the promotion (0.19, Checks).

### Dependencies

0.18 needs PressureLawsAndTaggedPacketsPartIV §2.2 and PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3. 0.19 needs 0.18, PressureLawsAndTaggedPacketsPartIV §§2.2 and 2.3, PressureLawsAndTaggedPacketsPartII §§1.1 and 1.2 and PressureLawsAndTaggedPackets §§1.5 and 2.1; its clause (f) is the one that needs PressureLawsAndTaggedPacketsPartIV §2.3 and PressureLawsAndTaggedPackets §§1.5 and 2.1.

## Layer 1: realization of live signals

This layer cashes a signal f live at a foot X of a trace τ into a station on the range of f whose rate is the entropy H_τ(X, f), whose cold tariffs are bounded by test values of τ, also beside spectators, and whose height plus the weighted savings of τ is at most the sum of the heights of the roots. It works through clocks grafted at a depth, attachments of many scales at once, mirrors of charts that echo their rigs, and an explicit cash-out script. The height clause 1.3(b)(iv) and the realization 1.4 are the bound of the weighted savings by the input heights in OAI26TSF Theorem 8.40 (2) and the paragraph "Realization" after it, which ActivationOfProjectedProducts §5.14 (its items 8 and 10) lists as not stated in that roadmap.

### 1.1 Grafted clocks and multi-scale attachments

(a) For n ∈ ℕ and clocks σ, κ: drop_n(κ)(i) = κ(i + n), and graft_n(σ, κ)(i) = σ(i) for i < n and κ(i − n) for i ≥ n. A map F on clocks is *n-short* if F(σ) = F(σ′) whenever σ and σ′ agree below n. Prove: drop_n(graft_n(σ, κ)) = κ; drop_n is linear and keeps clocks ≥ 0; graft_n of clocks ≥ 0 is ≥ 0; an n-short F is light (PressureLawsAndTaggedPacketsPartIV §2.2). For every horizon h (a proper filter on clocks with h ≤ atTop and tick(h) = h, PressureLawsAndTaggedPacketsPartIV §2.2), in particular the horizon fixed there: a predicate P holds eventually along h if and only if, eventually in σ along h, eventually in κ along h, P(graft_n(σ, κ)); and if, eventually in σ, F(graft_n(σ, ·)) → g(σ) along h and g → a along h, then F → a along h.

(b) A *multi-scale attachment* θ on (α, β) consists of n ∈ ℕ, a *cue* giving a shot on α for each clock, a *depth* giving a real for each clock, and a map out : α → β. For a reel x on (Ω, α), pre_θ(x) has the port of x and, at κ, the shot of x at drop_n(κ) plus the cue at κ pulled back along the port; emit_θ(x) is pre_θ(x) rebased along out by −depth (0.19). θ is *booked* on x if: x is a stock; cue and depth are n-short; every cue configuration is good; depth ≥ 0 on clocks ≥ 0, depth(κ + κ′) = depth(κ) + depth(κ′) and depth(r·κ) = r·depth(κ) for all reals r; for all clocks κ, κ′ the cues at κ and κ′ advance to the cue at κ + κ′ (Adv, PressureLawsAndTaggedPacketsPartIV §2.2); the cue at r·κ is the cue at κ scaled by r for r ≥ 0; out is onto; each cue configuration holds out at core(depth); and for every clock a, price_c(x, cue configuration at κ − a) minus the cue's charge at κ − a tends to 0 along the horizon.

Prove, for θ booked on x: pre_θ(x) and emit_θ(x) are stocks; emit_θ(x) is scripted over x along out (0.18); for a flavour v, good T on β and r ∈ ℝ, if price_v(x, cue(κ) + (T shifted by depth(κ)) pulled back along out) minus the cue's charge at κ tends to r along the horizon, then price_v(emit_θ(x), T) = r; and for a ready z and a clock σ ≥ 0, at every flavour and good T on β × γ, the price of emit_θ(x) × z under T is at most the price of x × z under rec(depth(σ), pr₂) + augment(script(σ), out, T), less depth(σ)·e(z) + charge(cue σ), where script(σ) = (cue configuration at σ, cue charge at σ, depth(σ)) is the play of the cue (z sent to depth(σ)).

(c) Under the world rules of PressureLawsAndTaggedPackets §2.1 at the scene and the residue prime of a finite place v (a part of WAPI): if θ is booked on x, x watches an arena R of the costs at v through a world w, and emit_θ(x) watches R through a world u (PressureLawsAndTaggedPacketsPartIV §2.2), then Carries(w, out; u, id).

Route.
- (a) (T1) by induction on n. A 0-short F is constant, and fixing the first scale of an (n + 1)-short F leaves an n-short one; light maps are the constants and the maps that are light after fixing the first scale (PressureLawsAndTaggedPacketsPartIV §2.2). A horizon satisfies "eventually P(κ) along h if and only if, for slow-most t, eventually P(cons(t, κ)) along h", which is tick(h) = h, and graft_(n+1)(σ, κ) prepends σ(0) to graft_n((σ(1), σ(2), …), κ), so the clause for n + 1 follows from that for n by applying tick(h) = h once to P and once to σ ↦ (eventually in κ, P(graft_(n+1)(σ, κ))). The limit clause follows from the eventuality clause applied to the sets {F ∈ U} for neighbourhoods U of a.
- (b) (T2). The clauses of a stock for pre_θ(x) from those of x and of the cue (light, valid, capturing by (a), joined, homogeneous); emit_θ(x) by rebasing a stock (0.19(a)); scripted by the plays of the cue's scripts (0.18); the price by the limit formula of PressureLawsAndTaggedPacketsPartIV §2.2 through (a) and the bill of a play (0.18(b)); the duet by the duet bound of an open script beside a third reel (0.18(b)) and by moving z (a ready reel moved by a ≥ 0 gains a·e(z), PressureLawsAndTaggedPacketsPartIV §2.2, API).
- (c) (T2). Carrying is preserved by grafting (LX/Glance.lean, Sees.carries_graft, through DT/Sees.lean, carries_cons) and reels that watch an arena carry (DT/Sees.lean, carries).

*Needs:* §§0.18 and 0.19; PressureLawsAndTaggedPacketsPartIV §2.2; PressureLawsAndTaggedPacketsPartII §§1.1 and 1.2; PressureLawsAndTaggedPackets §§1.5 and 2.1.

Locators: OAI26lib LX/Graft.lean (drop, graft, Short, drop_apply, drop_add, drop_nonneg, drop_graft, graft_lt, graft_nonneg, Short.graft_eq, Short.light, Light.drop, horizon_graft, tendsto_graft), LX/Multi.lean (Multi, pre, emit, script, play, Booked, pre_bill, Booked.pre, Booked.emit, play_graft, playable, scripted, price, duet), LX/Glance.lean (Sees.carries_graft, Multi.Booked.carries); proved in the collection's Lean development, (a) for the horizon fixed by the library.

*Status:* definitions; (a) T1; (b), (c) T2.

**Checks.**

- *Grafting at n = 0 and n = 1.* graft_0(σ, κ) = κ and every map is 0-short only if constant; graft_1(σ, κ) = (σ(0), κ(0), κ(1), …), and drop_1 of it is κ. The order matters: graft_1(σ, κ) keeps the slowest scale of σ, so "eventually in σ, eventually in κ" lets κ(0) grow after σ(0); the reversed graft (κ first) would make the clause of (a) say that the later scale is chosen first.
- *The horizon is no product filter.* At n = 1, the set of clocks with κ(1) ≥ κ(0)² lies eventually along the horizon by (a) (for each σ(0), eventually κ(0) ≥ σ(0)²), whereas for the reversed order of quantifiers it would fail; atTop on clocks, which is not tick-invariant (PressureLawsAndTaggedPacketsPartIV §2.2, Checks), does not satisfy (a).

### 1.2 Screens, blanks, echoes and mirrors

(a) Let μ be superadditive on an additive commutative monoid R, 0 ≤ μ ≤ B, and μ tight for B (for every x and ε > 0 some n > 0 and y have B(n·x + y) < n·(μ(x) + ε) + μ(y)), that is, μ a tight credit under B (PressureLawsAndTaggedPacketsPartIV §2.2). If r + B(z) ≤ B(x + z) for every z, then r ≤ μ(x).

(b) A ready reel with a one-point alphabet has height 0.

(c) screen(x, f) has the shots of x and the port f ∘ port_x; blank(x) is the screen to a point. The blank of a stock is ready; if x and screen(x, f) are rolls and T is good, price_v(screen(x, f), T) = price_v(x, T pulled back along f) at every flavour v.

(d) x *echoes* y (reels with the same alphabet) if both are ready, ht(x) ≤ ht(y), price_v(x, T) − price_v(x, 0) = price_v(y, T) − price_v(y, 0) for every good T at every flavour, and for every roll z and good T the cold prices of x × z and y × z under T agree. If z is isomorphic to x × y along bijections (e, E) (ActivationOfProjectedProducts, Conventions), x is a stock and y is ready, then screen(z, pr₂ ∘ e) echoes y.

(e) For charts c ⊆ d, mirror(c, d) = screen(rig of d, read_c ∘ emb_d) echoes the rig of c. For a sound chart c whose roots lie in a finite set s of roots, ht(rig of c)/Z ≤ Σ_(r∈s) ht(r); and e(rig of c)·D/Z = Σ_(p∈c) e(p).

(f) (*The credit floor in general.*) Let R be an additive commutative monoid and μ, B : R → ℝ with μ ≤ B and μ tight for B (for every x and ε > 0 some n > 0 and y have B(n·x + y) < n·(μ(x) + ε) + μ(y)). If r + B(z) ≤ B(x + z) for every z, then r ≤ μ(x). Neither superadditivity nor 0 ≤ μ is assumed, and (a) is the case of a tight credit.

Route.
- (f), hence (a) (T1). By induction on n, n·r + μ(z) ≤ B(n·x + z) for every z: n = 0 is μ ≤ B, and the step is the hypothesis at n·x + z. Given ε > 0, tightness gives n > 0 and y with n·r + μ(y) ≤ B(n·x + y) < n·(μ(x) + ε) + μ(y), so r < μ(x) + ε.
- (b)–(e) (T2). (b) The budget of x × y dominates pot_x(0) plus the budget of y when the alphabet of x is a point (LX/Blank.lean, Roll.budget_void), so (a) applies to the credit cap with r = pot_x(0) (DT/Credit.lean), and ht = pot(0) − cap ≤ 0 ≤ ht. (c) The blank is mobile with a constant rebasing (DT/Edge.lean, Rail.rebase; DT/Ready.lean); the screen's trials are those of x under pulled-back configurations. (d) Along the isomorphism the blank of x splits off with height 0, by (b) and (c). (e) The rig of c is a product of the stations of its spots, the height of a product being at most the sum (PressureLawsAndTaggedPacketsPartIV §2.2, API), the pad stations of the declarations of a sound chart have height 0 (ActivationOfProjectedProducts §1.2(b)), slopes add over products of stations of the kit (Conventions, from PressureLawsAndTaggedPacketsPartIV §1.1(f) and PressureLawsAndTaggedPacketsPartIV §2.3(a)), and (d) with the rig of d isomorphic to the product of the rigs of c and of d ∖ c through the renaming of disjoint charts (ActivationOfProjectedProducts §2.4(h)).

*Needs:* §0.19; PressureLawsAndTaggedPacketsPartIV §§1.1, 2.2 and 2.3; ActivationOfProjectedProducts §§1.2 and 2.4.

Locators: OAI26lib LX/Blank.lean (Credit.floor, Roll.right_price, Roll.budget_void, Ready.ht_void, screen, blank, Stock.blank, Echo, Iso.echo, price_screen), LX/Mirror.lean (join_iso, mirror, echo, ht, rate_eq, roots_rate), DT/Credit.lean (Credit); (a)–(e) proved in the collection's Lean development; (f) written here, the library's proof of (a) reading only the clauses μ ≤ B and tightness.

*Status:* definitions; (a), (f) T1; (b)–(e) T2.

**Checks.**

- *Tightness is needed in (f).* R = ℕ, B = 0, μ = −1 and r = 0: r + B(z) ≤ B(x + z) holds and μ ≤ B, but r > μ(x); μ is not tight, since 0 < n·(−1 + ε) − 1 fails for every n when ε < 1.
- *An additive ceiling.* If B is additive, the only tight credit is μ = B (PressureLawsAndTaggedPacketsPartIV §2.2, Checks), and (f) at r = B(x) gives B(x) ≤ μ(x) = B(x): the hypothesis r + B(z) ≤ B(x + z) holds with equality.
- *A one-point alphabet.* For the fresh desk on a point (e = log 1 = 0, height 0), (b) gives height 0, as the fresh clause of Grading does (PressureLawsAndTaggedPackets §2.3, used by this Check only).

### 1.3 The cash-out script and its mounting

Let E be an environment (ActivationOfProjectedProducts §1.1(a)), τ a trace with m rows, X an exact test, f : Ω → α, and c, d charts. back(κ) = 2D·w(κ). The *cash-out script* block(τ, c, X, f) is the multi-scale attachment (1.1(b)) with n = m + 2, cue at κ the shot whose configuration is manifest_c(−2w(κ), prolog_c(κ) + (X + exact(0, f))@0) and whose charge is Z·offset_c(κ) (ActivationOfProjectedProducts §3.6(i), ActivationOfProjectedProducts §4.10(a)), depth back, and out = f ∘ emb_c. A *mounting* (τ, c, d, X, f) means: X is a foot of τ; f is live at X and onto; τ holds on c; the roots of c lie in roots(τ); X is scoped in c; f uses c; and c ⊆ d.

**Statement.**

(a) If X is a foot, and f is live at X and onto, then eventually along charts d some c gives a mounting (τ, c, d, X, f).

(b) For a mounting, block(τ, c, X, f) is booked on mirror(c, d) (1.2(e)); its emission is a stock, whose promotion (0.19) is a station d₀ on α with:
  - (i) tariff(d₀, T) ≤ p_τ(X@0 + T∘f) for every exact test T on α, with equality for the emission;
  - (ii) rate(d₀) = H_τ(X, f);
  - (iii) price_v(d₀, T) ≤ price_v(mirror(c, d), T pulled back along f ∘ emb_c) for every good T, at every flavour v;
  - (iv) ht_E(d₀) + wt_F·Σ_(v∈V) earned_τ(v) ≤ Σ_(r∈roots τ) ht(r) for every finite set V of finite places;
  - (v) for a context z of the kit's flow, a roster ρ of z with roots disjoint from roots(τ) and an exact test T on α × Ω_z: tariff(d₀ × rig(z), T) ≤ p_(τ+roots ρ)(X@0 + exact(0, vec_ρ) + T∘(f, vec_ρ)).

Route (T2), the library's steps.
- (a) Supported traces hold on charts eventually (ActivationOfProjectedProducts §3.7(a)), with soundness and scoping eventually (ActivationOfProjectedProducts §1.2(ii)), and f uses a chart eventually since it is live at X and X is based on roots(τ) (ActivationOfProjectedProducts §3.8(d)).
- (b) Booking: the cue is n-short and linear in the first m + 2 coordinates of the clock (ActivationOfProjectedProducts §3.6(i)); the advance from the additivity of manifests (LX/Print.lean, manifest_add, push); capture from the convergence of bills at cold (ActivationOfProjectedProducts §3.7(b)) through the echo of 1.2(e). (i) Adding exact(0, f) changes no test value at X, f being live there (ActivationOfProjectedProducts §3.8(d)); the price of the emission is the limit of bills (1.1(b), ActivationOfProjectedProducts §3.7(b)); promotion lowers prices (0.19(c)). (ii) (i) at T = exact(1, id), the cold tariff of a tap being H·D/Z (Conventions, the witness), with the slope kept by the promotion (0.19(c)). (iii) The play of the script at clock 0. (iv) The extension cap (0.18(a), 0.19(c)) and the liquid rebate of the promotion at each v ∈ V, where the emission's price at fin(v) under 0 is the mirror's less earned_τ(v)·Z (PressureLawsAndTaggedPacketsPartIV §2.2, liquid prices; DT/Liquidity.lean), then the echo's height (1.2(d)) and 1.2(e). (v) The roster's chart is disjoint from c (ActivationOfProjectedProducts §1.2(i)); the joint bill splits into the chart prices and the fare of the roster's roots (LX/Parquet.lean, right_price, fare_offset, prolog_union; ActivationOfProjectedProducts §5.13, ActivationOfProjectedProducts §4.9(d)); the duet bound of 1.1(b) bounds the emission beside the rig, limits along far(τ), and the promotion, a flight of the emission, has no larger cold price beside the rig (0.18(c), 0.19(b)).

*Needs:* §§0.18, 0.19, 1.1 and 1.2; PressureLawsAndTaggedPacketsPartIV §2.2; PressureLawsAndTaggedPacketsPartII §§1.1 and 1.2; PressureLawsAndTaggedPackets §1.6; ActivationOfProjectedProducts §§1.1, 1.2, 3.6, 3.7, 3.8, 4.9, 4.10, 4.11 and 5.13.

Locators: OAI26lib LX/Print.lean (manifest_add, manifest_tap, manifest_from, push, scaled, back, back_lin, block, Mount, Good.mount, cue_script, Mount.echo, Mount.good, Mount.small, Mount.price_limit, Mount.baseline, Mount.book), LX/Issue.lean (aug_p, tariff_tap, price_zero_script, Mount.basis, Mount.stock, Mount.medal, basis_base, basis_cold, Mount.price, Mount.colors, Mount.bound, Mount.rate, Mount.base_le, Mount.height), LX/Parquet.lean (iso0, inv_vec, fare, manifest_eq, right_iso, right_price, fare_offset, prolog_union), LX/Pairing.lean (dis, joint_le, basis_joint, joint, coin); proved in the collection's Lean development.

*Status:* definitions; (a), (b) T2.

**Checks.**

- *The sign of the depth.* back(κ) = 2D·w(κ) ≥ 0 once w(κ) ≥ 0, as booking asks of the depth on clocks ≥ 0; the emission is rebased by −back, which returns the reads frozen at 2w(κ) to depth 0. With back = −2D·w(κ) the depth would be negative along far(τ), where w → ∞ (ActivationOfProjectedProducts §3.6(v)), and the script would not be booked.
- *The tap.* At T = exact(1, id) clause (i) gives tariff(d₀, exact(1, id)) = H_(d₀)(id)·D/Z = rate(d₀) ≤ p_τ(X@0 + exact(1, f)) = H_τ(X, f): the inequality half of (ii).

### 1.4 Realizations of a live signal

Let τ be a trace, X an exact test and f : Ω → α.

(a) A station d on α *realizes* f at X for τ if: X is a foot of τ; f is live at X; rate(d) = H_τ(X, f); tariff(d, T) ≤ p_τ(X@0 + T∘f) for every exact test T on α; (*spectators*) 1.3(b)(v) holds for d in place of d₀; and (*height*) 1.3(b)(iv) holds for d. d *descends coldly* from a chart c along f if f uses c and price_c(d, T) ≤ price_c(rig of c, T pulled back along f ∘ emb_c) for every good T. The gallery of c (ActivationOfProjectedProductsPartII §2.6(a)) *casts* f onto d if the desk of the gallery carries f ∘ emb_c to the desk of d along the identity (PressureLawsAndTaggedPackets §1.9). c *tints* f with a ghost g onto d if some station j on the range of (f, g) receives the pair (f, g) by casting from the gallery of c, its desk has Vanish of the second coordinate, and its desk carries the first coordinate to the desk of d along the identity.

(b) (*Realization of a live signal.*) If X is a foot, and f is live at X and onto, then eventually along charts c some station realizes f at X and descends coldly from c along f. Without "onto" the same holds for f viewed as a map onto its range, which has the same entropy at X.

(c) Under WAPI, with an estate of the kit, the station of (b) may moreover be taken so that the gallery of c casts f onto it.

(d) Let d realize f at X for τ.
  - H_d(k)·D/Z ≤ H_τ(X, k∘f) for every map k on α.
  - The cost Q of the one-desk context of d at the cold flavour, start 0 and test D∗T, divided by Z, is at most p_τ(X@0 + T∘f) for every exact test T on α.
  - For a context z of the kit's flow, a roster ρ of z with roots disjoint from roots(τ) and a map k on α × Ω_z: H_(d×rig(z))(k)·D/Z ≤ H_(τ+roots ρ)(X + exact(0, vec_ρ), k∘(f, vec_ρ)), and the same bound holds for ent(k)·D/Z on the product of the one-desk context of d with z.
  - For a seat y of a station d′ whose root lies outside roots(τ): H_(d×d′)(k)·D/Z ≤ H_(τ+{root y})(X + exact(0, sym_y), k∘(f, sym_y)).
  - For every station d, realizing or not, rate(d) ≤ H_d(g)·D/Z + H_d(k)·D/Z whenever (g, k) is injective.
  - If d realizes f, a ready reel y scripted over d along g (0.18) with ht(y) ≤ ht(d) and H_τ(X, g∘f) ≤ rate(y) realizes g∘f, and cold descent from c along f passes to y along g∘f.

Route (T2).
- (b) 1.3(a) and 1.3(b) with d₀; the chart of (b) is the larger chart d of the mounting (τ, c, d, X, f) of 1.3, and c is its smaller chart. Cold descent from d: 1.3(b)(iii), the mirror's cold prices being those of the rig of d pulled back along read_c ∘ emb_d, and f ∘ emb_c ∘ read_c = f since f uses c (ActivationOfProjectedProducts §2.4(h)). Without "onto": f viewed onto its range is live at X, and the two entropies agree since each map is a function of the other (ActivationOfProjectedProducts §4.11(c)).
- (c) The estate's watches carry the gallery to the mirror, the mirror's world to the emission's (1.1(c)), and the emission's to the promotion's by the flight clause of traffic (PressureLawsAndTaggedPacketsPartIV §2.3(a); LX/Cast.lean, Mount.casts).
- (d) The first clause is (a) at T = exact(1, k), the cold tariff of a tap being H·D/Z; the second is (a) itself, the cold cost of a one-desk context being its reel's cold price (ActivationOfProjectedProducts §1.2(a)); the roster clauses are 1.3(b)(v) at T = exact(1, k), the rig of a product of contexts being isomorphic to the product of the rigs (ActivationOfProjectedProductsPartII §1.2(c)), and for a seat with its one-desk roster (ActivationOfProjectedProducts §5.13(c)); the subadditivity of H on a station: on the one-desk context of d, ent is H_d (ActivationOfProjectedProducts §1.2(a)), the flow of the kit's setup satisfies the flow laws (PressureLawsAndTaggedPacketsPartIV §2.3(a)), ent of a pair is at most the sum of the ents and ent of an injective map is e (PressureLawsAndTaggedPacketsPartIV §1.1(f)); scripted reels have lower cold prices (0.18(c)), and the height and rate clauses pass by hypothesis.

*Needs:* §§0.18, 1.1, 1.2 and 1.3; PressureLawsAndTaggedPackets §§1.6, 1.9 and 2.1; PressureLawsAndTaggedPacketsPartIV §§1.1, 2.2 and 2.3; ActivationOfProjectedProductsPartII §§1.2 and 2.6; ActivationOfProjectedProducts §§1.2, 2.4, 3.7, 3.8, 4.11, 5.12 and 5.13.

Locators: OAI26lib LX/Coin.lean (tariff, Coin, Chart.Colors, wrap, wrap_onto), LX/Cash.lean (Good.mint, Live.wrap, Good.mint_range, Good.H_wrap, Coin.H_le, Coin.Q_le, Coin.H_roster, Coin.H_ctx, Coin.H_seat), LX/Cast.lean (Mount.casts, Good.mint_cast), LX/Tint.lean (Chart.gallery, Chart.Casts, Tints), LX/Refine.lean (value, value_nn, value_pair, scripted_price, Chart.Colors.post, Coin.value_le, Coin.post); proved in the collection's Lean development.

*Status:* definitions; (b)–(d) T2.

**Checks.**

- *A root symbol.* On the start trace of one root r with e(r) > 0, at the foot exact(0, sym_r), H = e(r) (ActivationOfProjectedProducts §4.11, Checks); a station realizing sym_r has rate e(r), and the height clause at V = ∅ reads ht(d)/Z ≤ ht(r). The station of the root itself satisfies both; a station of the same alphabet with a larger slope fails the rate clause.
- *Constants.* A constant f has entropy 0 at every foot (ActivationOfProjectedProducts §4.11(c)); its range is a point, and a station realizing it has rate 0 and, by 1.2(b), height 0.

### Examples

Grafts at n = 0 and 1 and the order of the scales (1.1); the credit floor without tightness and for an additive ceiling (1.2); the sign of the depth of the cash-out script (1.3); a root symbol and a constant signal (1.4).

### Dependencies

1.1 needs 0.18, 0.19, PressureLawsAndTaggedPacketsPartIV §2.2, PressureLawsAndTaggedPacketsPartII §§1.1 and 1.2 and PressureLawsAndTaggedPackets §§1.5 and 2.1; its clause (c) is the one that needs PressureLawsAndTaggedPackets §§1.5 and 2.1. 1.2 needs 0.19, PressureLawsAndTaggedPacketsPartIV §§1.1, 2.2 and 2.3, ActivationOfProjectedProducts §§1.2 and 2.4; its clause (e) is the one that needs PressureLawsAndTaggedPacketsPartIV §§1.1 and 2.3; its clause (a) needs PressureLawsAndTaggedPacketsPartIV §2.2 only for the word credit, and (f) needs nothing beyond the libraries. 1.3 needs 0.18, 0.19, 1.1, 1.2, ActivationOfProjectedProducts §§1.1, 1.2, 3.6, 3.7, 3.8, 4.9, 4.10, 4.11 and 5.13, PressureLawsAndTaggedPacketsPartIV §2.2, PressureLawsAndTaggedPacketsPartII §§1.1 and 1.2 and PressureLawsAndTaggedPackets §1.6. 1.4 needs 0.18, 1.1, 1.2, 1.3, ActivationOfProjectedProducts §§1.2, 2.4, 3.7, 3.8, 4.11, 5.12 and 5.13, ActivationOfProjectedProductsPartII §§1.2 and 2.6, PressureLawsAndTaggedPackets §§1.6, 1.9 and 2.1 and PressureLawsAndTaggedPacketsPartIV §§1.1, 2.2 and 2.3; its clause (c) is the one that needs 1.1, PressureLawsAndTaggedPackets §2.1 and PressureLawsAndTaggedPacketsPartIV §2.3.

## Layer 2: integer letters with Witt tags

This layer treats integer letters read through the Witt projections of the worlds of desks. A letter is hazy on a sector when its projections vanish on the cells whose momenta stay away from the sector's cone; walls give haze, and fresh sector stations are crisp. Lit letters carry the tags of an SKU, washed letters do so up to a fog, and costumes add a bound on the size. Tags pass through a projected product when the two sectors graze the target; shades record a letter, a fog of bounded entropy and a modular ideal that they reproduce up to agreement. Short integer representatives, tilts, the spill fee, peeling and dressing lead to the dye theorem, and minting puts shaded letters into one station. Under the prism statement a tag on a cell passes to its subcells (2.20). Throughout, a is a chart of a scene on a finite set ι, with frame G, and K, L, J are sectors on ι.

### 2.5 Haze, bare and crisp signals

Let w be a world on α and d a desk.

(a) x : α → ℤ is *bare* on a set U if proj_(G,U)(x) = 0, x read in A_inf. x is *hazy* on K in w if it is bare on every horizontally bounded cell U such that mom(q) ∉ cone(K) for every q in the closure of U; *hazy on K at d* if hazy in the world of d at every finite place. x is *crisp* on K at d if it is hazy on K at d and, at every finite place, bare on every positive cell U with mom(q) ∉ interior(cone K) for q ∈ U.

(b) Bare and hazy signals form subgroups. For finite A and an additive φ : ℤ^A → ℤ, bare (hazy) coordinates x_i give a bare (hazy) φ∘x; for an additive φ : ℤ^A → O_F, coordinates bare on U give (e^W_(G,U) ⊗ id)(signal(φ∘x)) = 0. Haze and crispness pass along carrying: if x is hazy (crisp) on K at d and Carries(d, x; d′, y), then y is hazy (crisp) on K at d′. Tags add over the two pieces of a cut of a cell; a tag on slab_G(b) is one on slab_G′(b) for every frame G′; a subset of a slab is positive and does not contain 0 (PressureLawsAndTaggedPackets §1.1). *Cut induction:* let U be a cell, 𝒩 a finite set of faces with 0 ∉ 𝒩, and b ∈ ℝ with b ≠ 0 if 0 ∈ U; a property P of subsets of U which passes to V ⊆ U from the two pieces of every cut of V, holds on every cell V ⊆ U on which some r ∈ 𝒩 has r(mom q) > b, and holds on every cell V ⊆ U on which every r ∈ 𝒩 has r(mom q) < b, holds on U. For a sector K and a cell U with 0 ∉ U the same holds with 𝒩 the faces of K, b = 0 and, in the last clause, the cells V ⊆ U with mom(q) in the interior of cone(K) for q ∈ V.

(c) (*Walls give haze.*) Let 𝒩 be a finite set of faces with 0 ∉ 𝒩 and cone(K) = {p : r(p) ≤ 0 for r ∈ 𝒩}, and suppose d has the wall at r̂ for x for each r ∈ 𝒩, the last clause of the flank law of PressureLawsAndTaggedPackets §2.4: at every finite place, proj_(G,U)(g∘x) = 0 for every map g on every horizontally bounded cell U on which ⟨r̂, mom q⟩ ≥ c for some c > 0. Then x is hazy on K at d.

(d) Under WAPI, with an estate of a kit, every x on the alphabet of the fresh sector station on K is crisp on K at its desk.

(e) Under PrismAPI, for F Galois, a tag on a cell is a tag on each of its subcells: this is 2.20, a section of its own.

Route (T1).
- (b) Linearity of proj; the zero clause of Carries (PressureLawsAndTaggedPackets §1.5); cut additivity and tandem cuts (PressureLawsAndTaggedPackets §1.3). Cut induction by induction on 𝒩: cut V by ⟨r̂, ·⟩ = b for one r ∈ 𝒩; the piece where it exceeds b is a cell of the second kind, and the other piece is treated with the remaining faces. For a sector the interior of cone(K) is given by the strict face inequalities (PressureLawsAndTaggedPacketsPartIV §5.10(a)).
- (c) Let U be bounded in q₁ and avoid the cone near its closure; say U ⊆ {q₁ < β}. C = {p ∈ cone(K) : p_∗ ≤ β + 1} is compact (PressureLawsAndTaggedPacketsPartIV §5.10(a)) and D, the closure of mom(U), is closed and misses cone(K), so C − D is closed (Mathlib `IsClosed.add_left_of_isCompact`) and misses 0. For an interior slope s of K and small t ∈ (0, 1], p = t·dir(s) is interior to cone(K) and outside C − D, so mom(q) + p ∉ cone(K) for q ∈ U (it would lie in C). Take 0 < b < −r(p) for r ∈ 𝒩, and cut U by ⟨r̂, ·⟩ = b for r ∈ 𝒩: on a piece where ⟨r̂, ·⟩ > b the wall gives bareness; the piece where all are < b is empty, since there mom(q) + p lies in the cone; bareness adds over cuts.
- (d) (c) with the faces of K and the walls of PressureLawsAndTaggedPacketsPartIV §5.11(a). For the second clause cut a positive cell by the faces of K at level 0: the pieces where a face is positive are bare by the chamber clause of PressureLawsAndTaggedPacketsPartIV §5.11(a), and the piece inside interior(cone K) is empty by hypothesis.

*Needs:* PressureLawsAndTaggedPackets §§1.1, 1.3, 1.4, 1.5, 1.9, 2.1 and 2.4; PressureLawsAndTaggedPacketsPartIV §§2.2, 5.10 and 5.11; Mathlib `IsClosed.add_left_of_isCompact`.

Locators: OAI26lib ANG/Haze.lean (HazeAt, Haze), ANG/Paint/Cells.lean (or_inside, or_cone, proj_cut, oe_cut, tag_cut, tag_slab, slab_positive, slab_away), ANG/Paint/Pmix.lean (iproj, Bare, bare_zero, Bare.sub, bare_form, haze_form, bare_form_oe), ANG/Paint/Fresh.lean (buffer, bare_cut, haze_walls, Crisp, Crisp.carry, Crisp.zero, crisp_fresh), ANG/Paint/Wash.lean (Haze.carry, Haze.sub, Haze.zero); proved in the collection's Lean development.

*Status:* definitions; (a)–(d) T1; (e) is 2.20.

**Checks.**

- *Constants are hazy and crisp on every sector.* A cell whose closure avoids cone(K) does not contain 0 ∈ cone(K), nor does a positive cell; so p^j·U avoids 0 for every j, and the unit law of PressureLawsAndTaggedPackets §1.3 gives e_(G,p^j U)(c·1) = 0 at every ghost index for a constant c. The zero signal is bare on every set.
- *Cut induction needs b ≠ 0 at a cell containing 0.* For U = M_G and b = 0 the cut by (r̂, 0) is not a cut of a cell containing 0 (PressureLawsAndTaggedPackets §1.1), so the pieces of the induction would not be cells.

### 2.6 Walls and broadening

(a) Let x be a station, f a map on its alphabet, and 𝒩 a finite set of faces with {p : r(p) ≤ 0 for r ∈ 𝒩} ⊆ cone(K). If solo_x(f, r) = 0 for r ∈ 𝒩, then Type_x(K, f).

(b) Under WAPI, for an estate of a kit 𝒦, a desk x on α of the setup of 𝒦 and a finite set 𝒩 of faces with 0 ∉ 𝒩, some desk y on α has: Carries(x, id; y, id); ht(y) ≤ ht(x); e_x − e_y ≤ (Σ_(r∈𝒩) flankFee(r̂))·log #α; and, for every r ∈ 𝒩, solo_y(id, r) = 0 and the wall at r̂ for id.

(c) If moreover cone(K) = {p : r(p) ≤ 0 for r ∈ 𝒩}, y can be taken with Type_y(K, id) and every f : α → ℤ hazy on K at y.

(d) (*Broadening.*) For u > 0, ι nonempty and K the slope box centred at 0 with all widths 2u, such a y exists with e_x − e_y ≤ 2·#ι·u⁻¹·log #α.

Route.
- (a) (T1). solo_x(f, ·) is ≥ 0, positively homogeneous and subadditive (ActivationOfProjectedProductsPartII §1.1(b), at u = 0). A face q that is ≤ 0 on K is ≤ 0 on cone(K) ⊇ {p : r(p) ≤ 0 for r ∈ 𝒩}. By Farkas' lemma (ConvexAnalysisAndDuality §1.4) in a basis of Mom, with A the matrix whose columns are the coordinates of the r ∈ 𝒩 and b those of q (a y with Aᵀy ≥ 0 and b·y < 0 would give the point p = −y with r(p) ≤ 0 for all r ∈ 𝒩 and q(p) > 0), q = Σ λ_r·r with λ ≥ 0, so 0 ≤ solo_x(f, q) ≤ Σ λ_r·solo_x(f, r) = 0. (The library separates directly, with Mathlib `geometric_hahn_banach_closed_point`.)
- (b) (T2). Induction on 𝒩; each step is the flank law of PressureLawsAndTaggedPackets §2.4 realized as the upgrade (0.19) of the reel by the record of the identity at the site of r̂ (DT/Flank.lean, flank_reel, flank; DT/Lift.lean, upgrade, for the estate), the carrying from traffic (PressureLawsAndTaggedPacketsPartIV §2.3(a)).
- (c) (T1) from (a), (b) and 2.5(c).
- (d) (T1) from (c): 𝒩 = {±e_i − u·e_∗ : i ∈ ι}, 0 ∉ 𝒩, cuts out cone(K) (ι nonempty forces p_∗ ≥ 0); each Riesz vector has first coordinate −u and norm √(u² + 1), so its flankFee is (1 − u/√(u² + 1))/2 = 1/(2√(u² + 1)(√(u² + 1) + u)) ≤ 1/(4u) ≤ 1/u, and #𝒩 ≤ 2#ι.

*Needs:* §§0.19 and 2.5; ConvexAnalysisAndDuality §1.4; PressureLawsAndTaggedPackets §§1.9, 2.1 and 2.4; PressureLawsAndTaggedPacketsPartIV §§2.2, 2.3 and 5.10; ActivationOfProjectedProductsPartII §§1.1 and 1.2.

Locators: OAI26lib MK/Wall.lean (hue_walls, rim, rims, castwalls), MK/Broad.lean (tilt, tilt_ok, tilts, broaden), DT/Flank.lean (flank_width, Ready.flank, flank_reel, flank), DT/Lift.lean (promote, intermediate, upgrade); proved in the collection's Lean development; the route of (a) through Farkas' lemma written here.

*Status:* (a), (c), (d) T1; (b) T2.

**Checks.**

- *The fee at the unit box.* For ι = {1} and u = 1, 𝒩 = {e₁ − e_∗, −e₁ − e_∗} cuts out the cone of [−1, 1], and the two fees are (1 − 1/√2)/2 ≈ 0.146447 each, total ≈ 0.292893, within the bound 2·#ι·u⁻¹ = 2 of (d).
- *The faces of K.* With 𝒩 the faces of K the cut-out set is cone(K) itself (PressureLawsAndTaggedPacketsPartIV §5.10(a)), and (a) is the "if" half of ActivationOfProjectedProductsPartII §1.3(c) (used by this Check only). With 𝒩 = ∅ the cut-out set is all of Mom, which lies in no cone (every cone(K) lies in {p_∗ ≥ 0}), so (a) gives nothing from an empty set of faces: the inclusion is what ties 𝒩 to K.

### 2.7 Lit and washed letters; costumes

Let T be an SKU on a set A over a number field (SimultaneousArithmeticRealization §3.12(a)), trim ∈ ℝ, d a desk, and x, fog : α → A → ℤ.

(a) x is *lit* (a, K, T, trim) at d if TrueOn(T, trim, d, x) (SimultaneousArithmeticRealization §3.12(a)) and each coordinate of x is hazy on K at d. x is *washed* (a, K, T, trim) by fog at d if each coordinate of x is hazy on K at d and, at every finite place v, for every stripe γ of T, every band j with In(γ, trim, j) and every cell U ⊆ slab_G(j): if mom(q) ∈ cone(K) for q ∈ U, Tag(G, U, ι_v ∘ ι_γ, m_γ, form_γ ∘ (x + fog)) holds in the world of d at v; if mom(q) ∉ cone(K) for q ∈ U, the same tag holds for form_γ ∘ x. x *fits* T with side w if |x(u, i)| ≤ w·e^(width(i)) for all u and i.

(b) In a studio E: x : Ω_E → A → ℤ is *clear* (K, T, trim, w) if eventually along charts c, x ∘ emb_c is lit (a, K, T, trim) at the gallery of c, x is typed on K, and x fits T with side w. y : Ω_E → ℤ is a *flake* on K if eventually along charts y ∘ emb_c is hazy on K at the gallery of c, y is typed on K and |y| ≤ 1. For x, y and m ≥ 1, the *stroke* is stroke(J, m, x, y)_i = proj_J((x_i mod m)·(y mod m)) (ActivationOfProjectedProductsPartII §3.12).

(c) A *costume* (a, K, T, ℓ, b) of f at d means: f is lit (a, K, T, b) at d and fits T with side e^ℓ. Costumes are monotone in ℓ and b; under WAPI, for F Galois, a costume of f at d passes along Carries(d, id; d′, ζ) to a costume of f ∘ ζ at d′; and a costume (a, K, T, ℓ, b) gives Fit(ℓ, b, d, f) for T (SimultaneousArithmeticRealization §3.12(a)).

(d) Lit and washed letters are monotone in trim. Under WAPI, for F Galois, they pass along carrying (a washed pair (x, fog) along a carrying of the pair). Washed pairs form a group under addition. Washed by a fog with Vanish at d gives lit. Under WAPI, for F Galois, if a chart c tints f with ghost g onto d (1.4(a)) and x ∘ f ∘ emb_c is washed by s ∘ g ∘ emb_c at the gallery of c, then x is lit at d.

(e) Under PrismAPI, for F Galois, lit gives washed by 0.

Route.
- (c), (d) (T1). The tag rule (PressureLawsAndTaggedPackets §2.1), the zero clause of Carries (PressureLawsAndTaggedPackets §1.5), and the monotonicity of In(γ, r, j) in r. Vanish: cut the cells of a slab by the faces of K (2.5(b)); the outer pieces carry the tag of x, the inner pieces that of x + fog, where the fog's projection is 0. Tinting: the casting carries the pair to the station j, where the ghost vanishes, then to d.
- (e) (T1 given 2.20). TrueOn gives the tag of form_γ ∘ x on slab_G(j) for In(γ, trim, j); 2.20 passes it to every cell U ⊆ slab_G(j); with fog 0 both clauses of washed are that tag.

*Needs:* §§1.4, 2.5 and 2.20; PressureLawsAndTaggedPackets §§1.1, 1.5, 1.9 and 2.1; PressureLawsAndTaggedPacketsPartIV §5.10; PressureLawsAndTaggedPacketsPartIII §3.7; ActivationOfProjectedProductsPartII §§2.6 and 3.12; ActivationOfProjectedProducts §1.2.

Locators: OAI26lib ANG/Shade.lean (Lit, Wash, Fits, castLetter, Clear, Flake, stroke), ANG/Paint/Wash.lean (SKU.TrueOn.carry, Haze.carry, Lit.carry, SKU.In.mono, Lit.mono, Lit.wash, Wash.mono, Wash.carry, Wash.lit, Wash.sub, Wash.zero, Wash.neg, Wash.add, tint_lit), GT/Preserve.lean (Costume, Costume.mono, Costume.carry, Costume.fit); proved in the collection's Lean development.

*Status:* definitions; (c), (d) T1; (e) T1 given 2.20.

**Checks.**

- *Fog 0.* The fog 0 has Vanish at every desk (its projections are 0), so a letter washed by 0 is lit by (d); conversely (e) gives washed by 0 from lit, under PrismAPI. The two clauses of washed coincide at fog 0.
- *Trim goes the other way.* Larger trims allow fewer bands: for a stripe with band (1, 2), the band (1.1, 1.9) is in it at trim 0 but not at trim log 1.2, since 1.2 > 1.1 (SimultaneousArithmeticRealization §3.12, Checks); so lit at trim 0 gives lit at trim log 1.2, and not conversely.

### 2.8 Tags through a projected product

Let δ ∈ ℝ. K and L *graze* J at δ if q_∗ ≤ δ·(p + q)_∗ whenever p ∈ cone(K), q ∈ cone(L) and p + q ∈ cone(J). Bands i = (a_i, b_i) and j = (a_j, b_j) form a *shim* at δ if δ ≤ 1, a_i < (1 − δ)·a_j and b_j < b_i. In (d) and (f) the set A is finite.

(a) It suffices to check grazing when (p + q)_∗ = 1.

(b) If K, L graze J at δ and (i, j) is a shim at δ, some face f and reals u, v have f < u on {p ∈ cone(K) : p_∗ ≤ a_i}, f < v on {q ∈ cone(L) : q_∗ ≤ b_i}, and u + v < f(r) for r ∈ cone(J) with r_∗ ≥ a_j.

(c) For a forward world w, x hazy on K and y hazy on L in w, a shim (i, j) at δ, K, L grazing J at δ and a cell U ⊆ slab_G(j) with mom(q) ∈ cone(J) for q ∈ U: e^W_(G,U)(x̃·ỹ) = e^W_(G,U)(e^W_(G,slab i)(x̃)·ỹ), where x̃ = wval(x) and ỹ = wval(y) in W(A).

(d) Under PrismAPI, for F Galois, with the same data, x : α → A → ℤ with coordinates x_d hazy on K, and an additive φ : ℤ^A → O_F: Tag(G, slab_G(i), v, n, φ∘x) gives Tag(G, U, v, n, φ∘(x·y)).

(e) If In(γ, r + 2δ, j) and 0 ≤ δ ≤ 1/2, some band i has In(γ, r, i) and (i, j) is a shim at δ.

(f) x is *inked* (a, J, T, trim) at d if, at every finite place v, for every stripe γ, band j with In(γ, trim, j) and cell U ⊆ slab_G(j) with mom(q) ∈ cone(J) for q ∈ U, Tag(G, U, ι_v ∘ ι_γ, m_γ, form_γ ∘ x) holds in the world of d at v. Under PrismAPI, for F Galois: if every world of d is forward, x is lit (a, K, T, r) at d, y is hazy on L at d, K and L graze J at δ and 0 ≤ δ ≤ 1/2, then x·y is inked (a, J, T, r + 2δ) at d. If X is inked (a, J, T, trim) at d, every coordinate Y_i is crisp on K at d, and no point of cone(J) is interior to cone(K), then X − Y is inked. If X + Y is inked (a, J, T, trim) at d and every coordinate X_i is crisp on J at d, then X is washed (a, J, T, trim) by Y at d.

Route.
- (a) (T1) by scaling, the coordinate ∗ being ≥ 0 on cones: if (p + q)_∗ = 0 then p = q = 0 and q_∗ = 0.
- (b) (T1). The compact convex set {p ∈ cone(K) : p_∗ ≤ a_i} + {q ∈ cone(L) : q_∗ ≤ b_i} misses the closed convex set {r ∈ cone(J) : r_∗ ≥ a_j}: for r = p + q in both, grazing gives a_i < (1 − δ)·a_j ≤ (1 − δ)·r_∗ ≤ r_∗ − q_∗ = p_∗ ≤ a_i. Mathlib `geometric_hahn_banach_compact_closed` gives f and u′ < v′ separating them; with M the maximum of f on the first slice (which contains 0), take u = M + v′ − u′ and v = u′ − M.
- (c) (T2). Truncate x̃ below b_i (U lies below b_j < b_i) and split off slab_G(i) (forward worlds, cuts, PressureLawsAndTaggedPackets §1.3); on the remainder cut by ⟨f̂, ·⟩ = u + v: x̃ and ỹ live on half-spaces whose sum lies outside U, by haze and (b) (ANG/Paint/Trim.lean, separate, truncate_half, trim_signal; ANG/Paint/Pmix.lean, pmix).
- (d) (T1 given (c)). φ∘(x·y) = y·(φ∘x). Coordinate by coordinate in an integral basis of O_F, the coordinates of φ∘x being hazy on K (2.5(b)), (c) gives e_U(signal(φ∘(x·y))) = e_U(ỹ·e_(slab i)(signal(φ∘x))); the tag puts e_(slab i)(signal(φ∘x)) in branch(v)^n, an ideal, and 2.20 keeps the product there under e_U.
- (e) (T1). (1 − δ)e^(2δ) ≥ (1 − δ)(1 + 2δ) = 1 + δ(1 − 2δ) ≥ 1, so, with b_γ = (a′, b′), a′·e^r ≤ (1 − δ)·a′·e^(r+2δ) < (1 − δ)·a_j; take a_i strictly between a′·e^r and (1 − δ)·a_j, and b_i strictly between b_j and b′; then a_i < a_j < b_j < b_i.
- (f) (T1) from (d), (e) and 2.5(b).

*Needs:* §§2.5, 2.7 and 2.20; PressureLawsAndTaggedPackets §§1.1, 1.3, 1.4 and 1.5; PressureLawsAndTaggedPacketsPartIV §5.10; PressureLawsAndTaggedPacketsPartIII §§3.7 and 4.9; Mathlib `geometric_hahn_banach_compact_closed`, `Real.add_one_le_exp`.

Locators: OAI26lib ANG/Shade.lean (Grazes), ANG/Grazes.lean (grazes_slice), ANG/Paint/Trim.lean (Shim, cap, zero_cap, cap_convex, separate, sig, bound_pos, truncate_half, trim_signal), ANG/Paint/Pmix.lean (bare_form_oe, oe_branch, mix, pmix, shim_inside, Inky, pmix_inky), ANG/Paint/Fresh.lean (Inky.discard, Inky.wash); proved in the collection's Lean development.

*Status:* definitions; (a), (b), (e) T1; (c) T2; (d), (f) T1 given (c).

**Checks.**

- *Grazing at δ = 1 always holds.* p_∗ ≥ 0 on cone(K), so q_∗ ≤ (p + q)_∗. At δ = 1 no shim exists: it would need 0 < a_i < (1 − 1)·a_j = 0. So (e) needs a bound on δ.
- *The bound δ ≤ 1/2 in (e).* At δ = 0.9, a′ = 1, r = 0 and a_j = 6.1, In(γ, 1.8, j) holds (e^1.8 ≈ 6.049647 < 6.1, with b_j < b′), but a shim asks a_i < 0.1·6.1 = 0.61 while In(γ, 0, i) asks a_i > 1: no band i exists. Here (1 − δ)·e^(2δ) ≈ 0.604965 < 1.

### 2.9 Shades

In a studio E, let τ be a trace of E.lex, X an exact test, T an SKU on A, m ≥ 1 and ideal : Ω_E → A → ℤ/m. A *shade* (τ, X, K, T, trim, side, fee) of ideal is a pair (x, fog) of maps Ω_E → A → ℤ with: x typed on K and fitting T with side; fog colorful; x and fog live at X; H_τ(X, fog) ≤ fee; eventually along charts c, x ∘ emb_c washed (a, K, T, trim) by fog ∘ emb_c at the gallery of c; and ideal_i − (x_i mod m) ≡ proj_K(fog_i mod m) for each i (ActivationOfProjectedProductsPartII §2.8 and ActivationOfProjectedProductsPartII §3.12). ideal is *shaded* (τ, X, K, T, trim, side, fee) if it has a shade.

**Statement.**

(a) Shades are monotone in trim, side and fee. At a foot X, 0 has the shade (0, 0) with side 0 and fee 0. At a foot, shades of f and g with sides w, w′ and fees b, b′ give a shade of f + g with side w + w′ and fee b + b′, and a shade of −f with side w and fee b; so a finite sum over I of ideals shaded with side w and fee b is shaded with side #I·w and fee #I·b. For finite A, in every realm holding fog at a profile, ideal − (x mod m) is held there.

(b) Under PrismAPI, for F Galois, a clear (K, T, trim, w) letter x live at a foot X has the shade (x, 0) of x mod m with fee 0.

Route (T1).
- (a) H_τ(X, x + y) ≤ H_τ(X, x) + H_τ(X, y) for x, y live at X (ActivationOfProjectedProducts §4.11(c)); washed pairs add (2.7(d)); proj_K is additive up to ≡ on colorful signals (ActivationOfProjectedProductsPartII §3.12(d)); the realm clause by proj_K of held colorful signals (ActivationOfProjectedProductsPartII §3.12(d)) and agreement (ActivationOfProjectedProductsPartII §2.8).
- (b) 2.7(e), and proj_K of 0 (ActivationOfProjectedProductsPartII §3.12(d)).

*Needs:* §2.7; PressureLawsAndTaggedPackets §1.6; PressureLawsAndTaggedPacketsPartIII §3.7; ActivationOfProjectedProductsPartII §§2.6, 2.8 and 3.12; ActivationOfProjectedProducts §§3.8 and 4.11.

Locators: OAI26lib ANG/Shade.lean (Shade, Shaded), ANG/Shaded.lean (fee_add, live_const, Clear.mono, Shade.mono, ghost_color, diff_holds, Shade.zero, Shade.neg, Shade.add, Clear.shade, Shaded.mono, Shaded.zero, Shaded.neg, Shaded.add, Shaded.sum, Shaded.finsum); proved in the collection's Lean development.

*Status:* definitions; T1.

**Checks.**

- *The zero shade.* (0, 0) is a shade of 0: 0 is typed and fits with side 0, the fog 0 is colorful and live with H_τ(X, 0) = 0 (ActivationOfProjectedProducts §4.11(c)), washing by 0 holds at fog 0 for the letter 0, and 0 − 0 ≡ proj_K(0) = 0.

### 2.10 Short integer representatives

Let m ≥ 1 and η > 0.

(a) If |x| ≤ w and 2w < m, then x(u) ≡ x(v) mod m gives x(u) = x(v). If |x| ≤ m/η² on a finite nonempty set and y takes values in ℤ/m, then log #range(x − ȳ) ≤ log m + 2/η², ȳ the least nonnegative representative of y.

(b) For a split (L, R) of K by a face f and x : Ω_E → ℤ typed on K, with L(·), R(·) the coordinates of the split pad at x mod m (ActivationOfProjectedProductsPartII §3.11(b)): minus is the least nonnegative representative of L(x mod m), plus that of R(x mod m), and spill = x − minus − plus. Then minus is typed on L, plus on R and spill on K, and (spill mod m) = (x mod m) − L(x mod m) − R(x mod m) in ℤ/m.

(c) A *tilt* (a, d, K, r, L, η, q) of a map r : α → A on a station d consists of a sector K′ ⊆ side(q) and maps u, v on α with Type_d(K′, u), log #range u ≤ L, Type_d(K, v), log #range v ≤ L + 2/η², and r a function of (u, v). spillage(L, η) = (2L + 8)/η. If f is a function of r, Type_d(K, f), log #range f ≤ L, L ≥ 0, η ≥ 1, q ≠ 0, and tilts exist at q and at −q, then price_c(d, rec(1, r) + rec(t, f)) ≤ spillage(L, η) + t·mass(K)·L for some t ≥ 0.

(d) If, eventually along charts c, some declaration a ∈ c and t ≥ 0 have Q_ctx(c)(cold, 0, exact(1, f ∘ emb_c) + exact(t, res_a ∘ emb_c)) ≤ b + t·e(pad of the kind of a), then H_τ(X, f) ≤ b·D/Z for every foot X at which f is live. (*Plain form:* if, eventually along charts c, some t has inc_c(cold, 0, t, exact(1, f)) ≤ b, then H_τ(X, f) ≤ b.)

(e) (*Spill fee.*) If η ≥ 2, |x| ≤ m/η², x is typed on K, X is a foot and spill is live at X, then H_τ(X, spill) ≤ spillage(log m, η)·D/Z.

(f) (*Peeling.*) Peel(J, K, n) is the least relation with Peel(J, J, 0) and such that a split (L, R) of K with Peel(J, L, n) gives Peel(J, K, n + 1). Then Peel(J, K, n) gives J ⊆ K, and J ⊆ L for a split (L, R) gives no point of cone(J) interior to cone(R). If ι is nonempty and J is a rectangle, then for all sectors K, L some sector contains both and peels to J in n steps, 0 < n ≤ 2#ι.

(g) (*Dressing.*) Under WAPI, with an estate: let (L, R) be a split of K, A finite, and x : Ω_E → A → ℤ fitting T with side w, typed on K and live at a foot X, with reals w, Λ ≥ 0 and η ≥ 2 such that w·η³·e^(width i) ≤ e^Λ for all i. Then there are y typed on L and z typed on R with: y fitting T with side w·η³; y and x − y − z live at X; H_τ(X, x − y − z) ≤ #A·spillage(Λ, η)·D/Z; and, eventually along charts c, the coordinates of y ∘ emb_c and z ∘ emb_c crisp on L and on R at the gallery of c.

Route.
- (a), (f) (T1). |x(u) − x(v)| ≤ 2w < m. The range of x − ȳ lies in an interval of m + 2⌊m/η²⌋ integers, and log(1 + t) ≤ t. For (f): J ⊆ L puts cone(J) in {f ≤ 0}, f the face of the split, while f > 0 on the interior of cone(R) (f ≠ 0 and R ⊆ side(−f)). J is cut out by at most 2#ι faces of its box. Start from the hull M of K, L, J and a unit box at a slope outside J (ActivationOfProjectedProductsPartII §3.10(b); J is compact) and take those faces in turn: by ActivationOfProjectedProductsPartII §3.11(a) either the current sector lies in side(f) (no step), or it has a split by f and the step passes to its left child, which contains J (the third alternative, the sector inside side(−f) with f ≠ 0, is excluded by an interior point of J); after the last face the sector lies in J, so equals it. M ≠ J gives n > 0.
- (b) (T1) from ActivationOfProjectedProductsPartII §3.11 and ActivationOfProjectedProductsPartII §3.12.
- (c) (T2). At p = t·q + e_∗ with t·‖q̂‖ = η the tilt offers tap(r, p) at rise_K(p)·L + spillage (ActivationOfProjectedProductsPartII §§1.1–1.4: rise_K′(p) ≤ 2/η and rise_K(p) ≤ 4η); copy f to z·e_∗, z ≥ 0 above p and −t·q + e_∗ on K (the statement's t), at (z·mass(K) − rise_K(p))·L more; average the reads at p and at −t·q + e_∗.
- (d) (T2). The bill at a clock with w = 0 and the stamp bound (ActivationOfProjectedProducts §3.6, ActivationOfProjectedProducts §3.7); declarations by recovery and capacity (ActivationOfProjectedProducts §1.2(b)).
- (e) (T2). A constant x mod m makes x constant by (a); otherwise the declaration of the first name of x mod m lies in all large sound charts (ActivationOfProjectedProductsPartII §3.11(b)), (c) applies on the gallery with the tilts of minus and plus, and (d) with e(pad) ≥ mass(K)·log m (ActivationOfProjectedProductsPartII §2.6(c)).
- (g) (T2). Coordinate by coordinate, with w_i = w·e^(width i), so that |x_i| ≤ w_i and w_i·η³ ≤ e^Λ. A constant coordinate takes y_i = z_i = 0: the zero signal is typed, fits with every side ≥ 0, is crisp (2.5) and is live as a function of x (ActivationOfProjectedProducts §3.8(d)), and the difference x_i is constant, of entropy 0 at the foot (ActivationOfProjectedProducts §4.11(c)). A coordinate that is not constant takes a nonzero integer value, so w_i ≥ 1; the modulus q = ⌈w_i·η²⌉ then satisfies 2w_i < w_i·η² ≤ q ≤ w_i·η² + 1 ≤ w_i·η³ (as 1 ≤ w_i·η² and η ≥ 2), so |x_i| ≤ q/η² and log q ≤ Λ, and (b) and (e) give y_i = minus and z_i = plus, with 0 ≤ y_i < q and the fee spillage(log q, η)·D/Z ≤ spillage(Λ, η)·D/Z; the crispness of fresh pads (2.5(d)) is carried into the galleries by the estate's traffic (PressureLawsAndTaggedPacketsPartIV §2.3(a)). The entropies of the #A coordinates add (ActivationOfProjectedProducts §4.11(c)).

*Needs:* §§2.5 and 2.7; PressureLawsAndTaggedPacketsPartIV §§2.2, 2.3 and 5.10; PressureLawsAndTaggedPackets §§1.6 and 2.1; ActivationOfProjectedProductsPartII §§1.1, 1.2, 1.3, 1.4, 2.6, 3.10, 3.11 and 3.12; ActivationOfProjectedProducts §§1.2, 2.5, 3.6, 3.7, 3.8 and 4.11; Mathlib `Nat.floor`, `Real.log_le_sub_one_of_pos`.

Locators: OAI26lib ANG/Spill/Cut.lean (modSignal, onPaper, fits, onPaper_fits, fits.mono, fits.mod_eq, fits.rangeLog, Split.minus, Split.plus, Split.spill, minus_typed, plus_typed, spill_typed, spill_mod, spill_fee), ANG/Raw/Short.lean (together, Hue.offer, Tilt, spillage, Tilt.offer, short), ANG/Spill/Recede.lean (rows, stamp, recede, recede_spot, recede_key), ANG/Spill/Peel.lean (Peel, Peel.le, peel_aux, rect_faces, peel_path, Split.out, Split.ortho), ANG/Spill/Dress.lean (crisp_pair, one, dress); proved in the collection's Lean development.

*Status:* definitions; (a), (b), (f) T1; (c)–(e), (g) T2.

**Checks.**

- *The hypothesis 2w < m.* For m = 2 and w = 1, the values 1 and −1 are congruent modulo 2 and distinct; with 2w < m, |x| ≤ w admits only values that differ by less than m.
- *A range bound.* For m = 4 and η = 2, |x| ≤ 1 and ȳ ∈ {0, 1, 2, 3} give x − ȳ ∈ [−4, 1], six integers: log 6 ≈ 1.791759 ≤ log 4 + 2/4 ≈ 1.886294.
- *Peeling in no step.* Peel(J, J, 0) holds, and (f) asks n > 0 because the hull contains a unit box at a slope outside J, so it is not J; for K = L = J the bound n ≤ 2#ι is the number of faces of a box.

### 2.11 The dye theorem

(a) Let E be a studio on a nonempty finite set ι. Under WAPI and PrismAPI, for F Galois, with an estate of the kit of E: let X be a foot, A finite, Λ ≥ 0, η ≥ 2 and w ≥ 0 reals with w·(η³)^(2#ι)·e^(width i) ≤ e^Λ for all i, x and y live at X, x clear (K, T, r, w), y a flake on L, J a rectangle, K and L grazing J at δ with 0 ≤ δ ≤ 1/2, and m ≥ 1. Then stroke(J, m, x, y) is shaded (τ, X, J, T, r + 2δ, w·(η³)^(2#ι), 2#ι·#A·spillage(Λ, η)·D/Z). In particular this holds for a studio on Axis(d) for a dial 𝒟 of dimension d (SimultaneousArithmeticRealization §2.7).

(b) Let 𝒟 be a dial of dimension d and E a studio on Axis(d). E has the *dye property* at 𝒟 if, for every finite A, SKU T, reals trim and side, trace τ, exact test X, sectors K, L, J and x, y: if X is a foot, x and y are live at X, x is clear (K, T, trim, side), y is a flake on L, J is a rectangle, K and L graze J at ε, #A ≤ 1/ε, side ≥ 0 and side·e^(width i) ≤ e^(1/ε) for all i, then for every m ≥ 1, stroke(J, m, x, y) is shaded (τ, X, J, T, trim + 2ε, side·e^(N/2), ε^100000·D/Z).

(c) Under WAPI and PrismAPI, for F Galois, an estate of the kit of E gives the dye property at 𝒟.

(d) For every dial 𝒟 of dimension d and every studio E on Axis(d) whose field is Galois over ℚ, every estate of the kit of E gives the dye property at 𝒟.

Route.
- (a) (T2). Peel a sector containing K and L to J (2.10(f)). Induct along the peel with ideal = proj_J(x·y mod m), starting from the shade-to-be (x·y, 0), inked by 2.8(f) with the estate's forward worlds (0.19(f)); at a split, dress (2.10(g), with the same Λ and η) and discard the R-piece (2.8(f)), the fog growing by x − y − z; at the end wash by crispness (2.8(f)). ≡ through additivity and the vanishing of proj_J on signals typed on R, whose interior is disjoint from that of J (2.10(f), ActivationOfProjectedProductsPartII §3.12(d)).
- (b) Definition.
- (c) (T1 given (a)) with η = ε^(−100100) ≥ 2, Λ = 2/ε and δ = ε. From the dial (SimultaneousArithmeticRealization §2.7): #Axis = d + 6, 2#Axis ≤ 3d ≤ N ≤ 1/ε and ε ≤ 1/2. (η³)^(2#Axis) ≤ e^(N/2), as the logarithm of the left side is 2#Axis·300300·log(1/ε) ≤ 10⁶·d·log(1/ε) and N ≥ max(d, log(1/ε))^10000. spillage(2/ε, η) ≤ ε^(−2)·ε^100100, as 4/ε + 8 ≤ ε^(−2); so, with #A ≤ 1/ε, 2#Axis·#A·spillage(2/ε, η) ≤ ε^100096 ≤ ε^100000. side·(η³)^(2#Axis)·e^(width i) ≤ e^(1/ε + N/2) ≤ e^Λ.
- (d) (T1). WAPI and PrismAPI hold (PressureLawsAndTaggedPacketsPartIII §§3.8 and 4.9(d)); then (c).

*Needs:* §§0.19, 2.5, 2.7, 2.8, 2.9 and 2.10; PressureLawsAndTaggedPackets §§1.6 and 2.1; PressureLawsAndTaggedPacketsPartIV §2.2; PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8 and 4.9; ActivationOfProjectedProductsPartII §§2.6, 3.11 and 3.12.

Locators: OAI26lib ANG/Spill/Dyed.lean (readMod, to_shade, dyed), ANG/Dye.lean (Dye), ANG/DyeTheorem.lean (tiny, numbers, dye); (a) and (c) proved in the collection's Lean development; (d) their composition with PressureLawsAndTaggedPacketsPartIII §§3.8 and 4.9(d).

*Status:* (a) T2; (b) definition; (c) T1 given (a); (d) T1 from (c).

**Checks.**

- *The axes of a dial.* At d = 10^6, 2#Axis = 2·(10^6 + 6) = 2000012 ≤ 3d = 3000000, and the exponent 2#ι of (a) is 2000012; the fee factor 2#Axis·#A ≤ (1/ε)² is what the bound 4/ε + 8 ≤ ε^(−2) leaves room for.
- *The trim grows by 2δ.* (a) at δ = ε gives trim r + 2ε, the trim of (b). With trim r + ε instead, a band j with a_j just above a′·e^(r+ε) (b_γ = (a′, b′)) would need a band i with a′·e^r < a_i < (1 − ε)·a_j; since (1 − ε)·e^ε < 1 for ε ∈ (0, 1) (its derivative in ε is −ε·e^ε), there is none for a_j close enough to a′·e^(r+ε). The factor 2 is what 2.8(e) needs.

### 2.12 Types along stations; minting; seats

(a) If price_c(y, T) ≤ price_c(x, T pulled back along f) for every good T, then Type_x(K, g∘f) gives Type_y(K, g). So types pass to flights, residuals, images and upgrades of a station (0.19), the image of a station x along f being its flight along f, viewed as a map onto its range, at the configuration 0, and Typed(K, g∘f) with cold descent of d from c along f (1.4(a)) gives Type_d(K, g). For a kit with traffic, a ready x, a map f and ε > 0, some block of Grading for (the desk of x, f) (PressureLawsAndTaggedPackets §2.3), the one built from the factory of copies with height at most #I·(r + ε), r ≥ 0 the factory rate of f on x (PressureLawsAndTaggedPacketsPartIV §2.3(a), its route through the factory; DT/Factory.lean, rate), has every copy coordinate inherit types: Type_x(K, g∘f) gives Type(K, z ↦ g(z_i)) on the block's desk for each i.

(b) Under WAPI, with an estate: for a foot X and f, v live at X with f : Ω_E → A onto, eventually along charts c some station y on A has ht_E(y) ≤ Σ_(r∈roots τ) ht(r), H_τ(X, (f, v)) − H_τ(X, v) ≤ rate(y), cold descent from c along f, and c tints f with ghost v onto y.

(c) (*Minting.*) Under WAPI, for F Galois, A and I finite, with an estate: for a foot X and f : Ω_E → I → A → ℤ/m live at X with each f(·, i) shaded (τ, X, K_i, T, r_i, w_i, fee) (trims r_i and sides w_i depending on i, one fee), there are a station d on some α and an injective z : α → I → A → ℤ with ht_E(d) ≤ Σ_(ρ∈roots τ) ht(ρ) and H_τ(X, f) − #I·fee ≤ rate(d), and, for each i, Type_d(K_i, z_i), z_i lit (a, K_i, T, r_i) at d and z_i fitting T with side w_i.

(d) With traffic: for a spot p of a chart c, the desk of the station of p carries the identity to the gallery of c along sym_p ∘ emb_c; for a seat ζ of a station d, eventually along charts c the desk of d carries the identity to the gallery of c along sym_ζ ∘ emb_c. A letter x with Type_d(K, x), lit (a, K, T, r) at d and fitting T with side w gives a clear (K, T, r, w) letter x ∘ sym_ζ under WAPI, for F Galois; and y with Type_d(K, y), hazy on K at d, with |y| ≤ 1 gives a flake y ∘ sym_ζ on K. Under WAPI, with an estate, for an activation problem Π, a finite R and a seat ζ of the multiplier pads of (E, Π, R) (ActivationOfProjectedProductsPartII §4.16(c)), each coordinate (r, y) of the seated pads, read in {0, 1} ⊆ ℤ, is a flake on s_Y(y).

Route (T2).
- (a) Cold descent lowers solo prices, which are cold prices of records (ActivationOfProjectedProductsPartII §1.1); flights, residuals and upgrades have lower cold prices (0.18(c), 0.19(b)–(d)); the block from the factory of copies, whose outputs carry types (DT/Factory.lean, output; DT/Grading.lean, Traffic.block).
- (b) 1.4(c) for the pair (f, v); the residual of the ghost lowers e by its value and keeps the height (0.19); the flight to f; subadditivity of H on a station (1.4(d)).
- (c) Shades (x_i, fog_i); (b) for x and the fogs; f follows freely from (x, fog) (ActivationOfProjectedProductsPartII §2.9 with 2.9(a) of this roadmap), and H_τ of the fogs is at most #I·fee (ActivationOfProjectedProducts §4.11(c)); types by (a), letters by 2.7(d).
- (d) The estate's traffic carries a spot's station into the galleries (PressureLawsAndTaggedPacketsPartIV §2.3(a), with 0.19(e) for the rig as a product); fresh stations are crisp (2.5(d)); seats by ActivationOfProjectedProducts §5.12(c) and ActivationOfProjectedProductsPartII §2.6(b).

*Needs:* §§0.18, 0.19, 1.4, 2.5, 2.7 and 2.9; PressureLawsAndTaggedPackets §§1.9, 2.1 and 2.3; PressureLawsAndTaggedPacketsPartIV §§2.2 and 2.3; ActivationOfProjectedProductsPartII §§1.1, 1.2, 2.6, 2.9 and 4.16; ActivationOfProjectedProducts §§1.2, 3.8, 4.11 and 5.12.

Locators: OAI26lib ANG/Inherit.lean (Hue.lower, Typed.tint, Colder, colder_script, colder_attach, colder_flight, Hue.flight, Hue.residual, imageSt, Hue.image, imageSt_spec, Hue.output, colored_block, Hue.upgrade), ANG/Paint/Coin.lean (pay_tint), ANG/Paint/Mint.lean (mint_shaded', mint_shaded), ANG/Paint/Seat.lean (spot_carries, seat_carries, Clear.seat, Flake.seat), ANG/Paint/Fuel.lean (carry_pi, carry_air, fuel_flake), DT/Factory.lean (output, rate, factory); proved in the collection's Lean development.

*Status:* T2.

**Checks.**

- *Descent along the identity.* For y = x and f the identity the hypothesis of (a) is an equality and the conclusion is Type_x(K, g) from Type_x(K, g); for a station x and its promotion, (a) with 0.19(c) passes every type of x to the promotion.
- *The minting bound at one index.* For #I = 1 and a shade with fee 0 (2.9(b)), (c) gives a station with rate(d) ≥ H_τ(X, f): the fee is the only loss.

### 2.20 Tags on subcells

This section belongs with the branch kernels of PressureLawsAndTaggedPacketsPartIII Layer 4 (branch kernels, the tag rule and layer structures), whose §4.9 proves the tag rule from the same prism. It is clause 2.5(e), and is used by 2.7(e) and 2.8(d).

**Statement.** Under PrismAPI, for F Galois, a world w at p, an embedding v : F → ℂ_p, n ∈ ℕ and a frame G: for every cell U, e^W_(G,U) ⊗ id maps branch(v)^n into itself; so, for cells V ⊆ U and f : α → O_F, Tag_w(G, U, v, n, f) gives Tag_w(G, V, v, n, f).

Route (T1 given PressureLawsAndTaggedPacketsPartIII §4.9(a)). Take a prism at (v, 0) (PressureLawsAndTaggedPacketsPartIII §3.7, the clause fine). By PressureLawsAndTaggedPacketsPartIII §4.9(a) at the node (0, 1), branch(v)^n is the ideal generated by the image b of β(0, 1)^n, an image of an element of A_inf ⊗ O_F. e^W_(G,U) ⊗ id is linear over the image of A_inf ⊗ O_F (ghost by ghost, PressureLawsAndTaggedPackets §1.4, e_(G,·) being ℂ_p-linear, PressureLawsAndTaggedPackets §1.3), so it sends b·z to b·(e^W_(G,U) ⊗ id)(z); and e^W_(G,V)e^W_(G,U) = e^W_(G,V∩U) = e^W_(G,V) on cells, ghost by ghost (PressureLawsAndTaggedPackets §1.3), so the projection to V of a signal whose projection to U lies in branch(v)^n lies there too.

*Needs:* PressureLawsAndTaggedPackets §§1.1, 1.3, 1.4 and 1.5; PressureLawsAndTaggedPacketsPartIII §§3.7 and 4.9.

Locators: OAI26lib W/Tag.lean (Tag.subcell); proved in the collection's Lean development.

*Status:* T1 given PressureLawsAndTaggedPacketsPartIII §4.9(a).

### Examples

Constants and the zero signal on every sector (2.5); the fee at the unit box (2.6); fog 0 and the direction of trims (2.7); grazing at δ = 1 and a stripe with no shim at δ = 0.9 (2.8); the zero shade (2.9); congruent values 1 and −1 modulo 2 and a range of six integers (2.10); the axes of a dial (2.11); descent along the identity (2.12).

### Dependencies

2.5 needs PressureLawsAndTaggedPackets §§1.1, 1.3, 1.4, 1.5, 1.9, 2.1 and 2.4 and PressureLawsAndTaggedPacketsPartIV §§2.2, 5.10 and 5.11; its clause (d) is the one that needs PressureLawsAndTaggedPacketsPartIV §§2.2 and 5.11, and its clause (e) is 2.20. 2.6 needs 0.19, 2.5, ConvexAnalysisAndDuality §1.4, ActivationOfProjectedProductsPartII §§1.1 and 1.2, PressureLawsAndTaggedPackets §§1.9, 2.1 and 2.4 and PressureLawsAndTaggedPacketsPartIV §§2.2, 2.3 and 5.10. 2.7 needs 1.4, 2.5, 2.20, SimultaneousArithmeticRealization §3.12, ActivationOfProjectedProducts §1.2, ActivationOfProjectedProductsPartII §§2.6 and 3.12, PressureLawsAndTaggedPackets §§1.1, 1.5, 1.9 and 2.1, PressureLawsAndTaggedPacketsPartIV §5.10 and PressureLawsAndTaggedPacketsPartIII §3.7; its clause (e) is the one that needs 2.20 and PressureLawsAndTaggedPacketsPartIII §3.7. 2.8 needs 2.5, 2.7, 2.20, SimultaneousArithmeticRealization §3.12, PressureLawsAndTaggedPackets §§1.1, 1.3, 1.4 and 1.5, PressureLawsAndTaggedPacketsPartIV §5.10 and PressureLawsAndTaggedPacketsPartIII §§3.7 and 4.9; its clauses (d) and (f) are the ones that need 2.20. 2.9 needs 2.7, ActivationOfProjectedProducts §§3.8 and 4.11, ActivationOfProjectedProductsPartII §§2.6, 2.8 and 3.12, SimultaneousArithmeticRealization §3.12, PressureLawsAndTaggedPackets §1.6 and PressureLawsAndTaggedPacketsPartIII §3.7; its clause (b) is the one that needs PressureLawsAndTaggedPacketsPartIII §3.7. 2.10 needs 2.5, 2.7, ActivationOfProjectedProducts §§1.2, 2.5, 3.6, 3.7, 3.8 and 4.11, ActivationOfProjectedProductsPartII §§1.1, 1.2, 1.3, 1.4, 2.6, 3.10, 3.11 and 3.12, SimultaneousArithmeticRealization §3.12, PressureLawsAndTaggedPacketsPartIV §§2.2, 2.3 and 5.10 and PressureLawsAndTaggedPackets §§1.6 and 2.1; its clause (g) is the one that needs 2.5, 2.7, PressureLawsAndTaggedPacketsPartIV §2.3 and PressureLawsAndTaggedPackets §2.1. 2.11 needs 0.19, 2.5, 2.7, 2.8, 2.9, 2.10, SimultaneousArithmeticRealization §2.7, ActivationOfProjectedProductsPartII §§2.6, 3.11 and 3.12, PressureLawsAndTaggedPackets §§1.6 and 2.1, PressureLawsAndTaggedPacketsPartIV §2.2 and PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8 and 4.9; its clause (d) is the one that needs PressureLawsAndTaggedPacketsPartIII §3.8. 2.12 needs 0.18, 0.19, 1.4, 2.5, 2.7, 2.9, ActivationOfProjectedProducts §§1.2, 3.8, 4.11 and 5.12, ActivationOfProjectedProductsPartII §§1.1, 1.2, 2.6, 2.9 and 4.16, PressureLawsAndTaggedPackets §§1.9, 2.1 and 2.3 and PressureLawsAndTaggedPacketsPartIV §§2.2 and 2.3. 2.20 needs PressureLawsAndTaggedPackets §§1.1, 1.3, 1.4 and 1.5 and PressureLawsAndTaggedPacketsPartIII §§3.7 and 4.9.

## Layer 3: the initial stock of a theater with a house

This layer builds, for every item of a theater with a house, a starter pile: a pile on Pair(r) whose height and rate are within 1/(4N) of the item's and whose integer lifts carry costumes. Each port of the register is fed separately: a cheap source of the item is broadened to the source box, flown through a far target into the port's site by the return trip of SimultaneousArithmeticRealizationPartII, whose outputs are shaded by the dye theorem and minted into a pallet; the pallets of all ports are lifted to a common shard and assembled into one pile. Throughout, t is a theater (SimultaneousArithmeticRealization §2.9; its field F is Galois over ℚ, which the uses of 2.7, 2.11 and 2.12 below need), A an item (SimultaneousArithmeticRealization §3.12(b)) and rows are i < 2N.

### 3.13 Starters and slacks

(a) For a shard r and a pile x on Pair(r) (SimultaneousArithmeticRealizationPartII §2.5(a)), x *starts* A if ht(x) ≤ A.h + 1/(4N), A.e ≤ e(x) + 1/(4N), and, for every row label i (an element of r with a row) and every slot l of the stage's stock, lift(i, l, ·) of the signal of x (SimultaneousArithmeticRealization §3.13(a)) has a costume (frame, site(row of i, colour of l), A.sku, N^10/4, s^5/4) (2.7(c)) at the desk of x. A has an *initial supply* if some shard and some pile on it start A.

(b) room(b, i) = N^10/4 + i·N^8 + b and trim(i) = s^5/4 + i·s^6 for reals b and rows i. Then N^10/4 ≤ room(0, i); room(b, i) ≤ N^10 for b ≤ 1; s^5/4 ≤ trim(i) ≤ s^5; and, for rows i < j, trim(i) + s^6 ≤ trim(j) and e^(z + room(b, j)) + e^(z + room(b, i) + N^6) ≤ e^(z + room(b + ε^16, j)) for every real z.

(c) If z ∈ ℤ and |z| ≤ e^(width_A(a) + N^10) for a lane a, then the least absolute residue of z mod 2^k (Mathlib `ZMod.valMinAbs`) is z.

Route (T1).
- (b) 2N·N^8 ≤ N^10/4 and 1 ≤ N^10/4, as N ≥ 10^6; 2N·s ≤ 3/4, since s ≤ n^(−10000) and N ≤ n (SimultaneousArithmeticRealization §2.7). For the last clause, divide by e^(z + room(b, j)): it reads 1 + e^(room(b, i) − room(b, j) + N^6) ≤ e^(ε^16); e^(ε^16) ≥ 1 + ε^16, and room(b, j) − room(b, i) = (j − i)·N^8 ≥ N^8 ≥ N^6 + 16·log(1/ε), as log(1/ε) ≤ N^(1/10000).
- (c) width_A(a) ≤ n·width − n·N^(−100) = k·log 2 − n·N^(−100) (SimultaneousArithmeticRealization §3.12(b), width = k·log 2/n); log 2 ≤ N^10 and 2N^10 < n·N^(−100), as n ≥ N^10000; so log(2|z|) < k·log 2, that is 2|z| < 2^k, and Mathlib `ZMod.valMinAbs_spec` applies.

*Needs:* §2.7; SimultaneousArithmeticRealizationPartII §2.5; Mathlib `ZMod.valMinAbs_spec`, `Real.add_one_le_exp`.

Locators: OAI26lib GT/Start.lean (Starts, Initial), GT/Room.lean (room, tagTrim, room_start, room_end, tagTrim_start, tagTrim_end, tagTrim_skip, room_step, room_skip, unpack); proved in the collection's Lean development.

*Status:* definitions; (b), (c) T1.

**Checks.**

- *The ends of the room.* room(0, 0) = N^10/4 and room(1, 2N − 1) = N^10/4 + (2N − 1)·N^8 + 1 ≤ N^10/4 + N^10/4 + N^10/4 < N^10. The hypothesis b ≤ 1 matters: at b = N^10 already room(b, 0) > N^10.
- *The residue needs 2|z| < 2^k.* For k = 2, the class of z = −2 has least absolute residue 2 (Conventions); the bound of (c) excludes |z| = 2^(k−1).

### 3.14 Pallets and sources

Let J be a sector on Axis(d) and r a shard.

(a) A *pallet* (A, J, r, ℓ, trim) is a desk of the setup of the theater's kit on a type Ω together with letters x : Ω → r → Lane → ℤ such that: each x(·, i) has a costume (frame, J, A.sku, ℓ, trim) at the desk; each x(·, i, j) mod 2^k has type J on the desk's station; and u ↦ (x(u) mod 2^k) is injective. A is *in stock* at J if some shard r and some pallet (A, J, r, N^10/4, s^5/4) have ht ≤ A.h·n·base·#r·mass(J) and (A.e − 1/(4N))·base·#r·mass(J) ≤ e. A *source* of A is a pallet (A, S, r, 0, 0), S the source box (half-width s^(−20)); it is *cheap* if ht ≤ A.h·n·base·#r and (A.e − s^10)·base·#r ≤ e.

(b) base ≥ 1; #Axis ≤ 1/s; #Lane ≤ s^(−2); k·log 2 ≤ 1/s; and if ℓ ≤ N^10/4 and every x(u, i) is Short(ℓ, ·) for A.sku (SimultaneousArithmeticRealization §3.12(a)), then x mod 2^k is injective when x is.

(c) Under WAPI, a house gives a cheap source of every item.

Route (T1).
- (b) base = n·#𝔇/ρ with ρ ≤ G ≤ n; #Axis = d + 6 ≤ 2d ≤ N ≤ 1/s; #Lane = 2#𝔇 ≤ 2/s ≤ s^(−2) (#𝔇 ≤ 1/s, s ≤ 1/2); k·log 2 = n·width ≤ n·G ≤ H² ≤ 1/s (SimultaneousArithmeticRealization §2.7, SimultaneousArithmeticRealization §2.8); injectivity by 3.13(c).
- (c) The item's supply (SimultaneousArithmeticRealization §3.12(a), (b)) gives letters x with Fit at (0, 0), ht ≤ A.h·base·n·#I and A.e·base·#I ≤ e, injective, so injective mod 2^k by (b). 2.6(d) at u = s^(−20) gives a desk y with the types and the haze of 2.6(c), and TrueOn carries along Carries(x, id; y, id) by the tag rule (PressureLawsAndTaggedPackets §2.1). log #Ω ≤ #I·#Lane·k·log 2, and 2·#Axis·s^20·#I·#Lane·k·log 2 ≤ 2s^16·#I ≤ s^10·base·#I, so (A.e − s^10)·base·#I ≤ e_y.

*Needs:* §§2.6, 2.7 and 3.13; PressureLawsAndTaggedPackets §2.1; PressureLawsAndTaggedPacketsPartIV §2.2; ActivationOfProjectedProductsPartII §1.2.

Locators: OAI26lib MK/Pallet.lean (Sec, Pallet, slack, room, cut, InStock, base_ge, recover, recover_inj, lanes, width), MK/Source.lean (Source, CheapSource, axes, source, CheapSource.nn); proved in the collection's Lean development.

*Status:* definitions; (b), (c) T1.

**Checks.**

- *The broadening fee is small.* With u = s^(−20), 2.6(d) costs at most 2·#Axis·s^20·log #Ω ≤ 2·s^(−1)·s^20·#I·s^(−2)·s^(−1) = 2s^16·#I, and 2s^16 ≤ s^10 ≤ s^10·base (base ≥ 1 by (b)). With a source box of half-width 1 instead (u = 1) the same estimates give only 2·#Axis·log #Ω ≤ 2s^(−4)·#I, which exceeds s^10·base·#I: base = n·#𝔇/ρ ≤ n/s (ρ ≥ 1, #𝔇 ≤ 1/s) and n ≤ s^(−1/10000), so s^10·base ≤ s^(9 − 1/10000) < 1 < 2s^(−4). On a supply with #I = 1 and #Ω = 2 the fee bound of 2.6(d) at u = 1 is 2·#Axis·log 2 ≥ 2·(10^6 + 6)·0.693147 ≈ 1.39·10^6, far above the allowance s^10·base < 1.

### 3.15 Flights

space(t) is the studio spaceAt(1, 1) of the theater (units D = Z = 1); λ = ⌈ε^(−4000)⌉ and m_J = ⌈λ/mass(J)⌉ are those of SimultaneousArithmeticRealization §5.18.

(a) A *flight* consists of sectors Y and J, J a rectangle with ε^100 ≤ mass(J), and the far-target supply Good(Y, J) (SimultaneousArithmeticRealization §5.18(a)). Put a₀ = (1 − s^20)·ε^6, b₀ = (1 + s^20)·ε^6 and claim = (1 − s^10)·λ·mass(S)·log 2.

**Statement.**

(b) For a flight with problem Π = problem(Y, J): Ready(Π, k, a₀, b₀, ε^(−100), claim) (ActivationOfProjectedProductsPartII §4.15(b)); #Lane·k ≤ ε^(−100); S and Y graze J at ε (2.8); and (xCap − val) + 6b₀·xCap ≤ s^5·#r·λ for every shard r, where xCap is that of ActivationOfProjectedProductsPartII §4.15(a) at space(t) with labels R = r and repeats I = Lane, and val = (1 − (b₀ − a₀)·2k)·#r·#Lane·k·claim.

(c) Let P be a source of A at r, the *crate* the product of λ copies of its desk's station, the *tray* a seat of the crate with signal χ, the *tank* a seat of the multiplier pads of Π over the labels of r (ActivationOfProjectedProductsPartII §4.16(c)) with signal φ, τ = start({root of tray}) + {root of tank} (ActivationOfProjectedProducts §4.9) and G = exact(0, χ) + exact(0, φ). Then:
  - the letters f(u)(i, a, x) = P.x(χ(u)(x), i, a) mod 2^k (i ∈ r, a ∈ Lane, x < λ) are input-typed (ActivationOfProjectedProductsPartII §4.16(c));
  - under WAPI and a house, each integer letter u ↦ P.x(χ(u)(x), i) (i ∈ r, x < λ) is clear (S, A.sku, 0, 1) (2.7(b));
  - Σ_(ρ∈roots τ) ht(ρ) ≤ λ·ht(P), the height of P's desk;
  - λ·e(P) ≤ H_start({root of tray})(exact(0, χ), f);
  - for out(u)(j, i), j ∈ r × [m_J], the output of (f, φ) (ActivationOfProjectedProductsPartII §4.15(a)) at (j₁, i, j₂): under WAPI and a house, λ·e(P) ≤ H_τ(G, out) + s^5·#r·λ; and under WAPI, PrismAPI and a house, out(·, j) is shaded (τ, G, J, A.sku, s^5/4, e^(N^10/4), λ·ε^100000) (2.9).

(d) (*Landing.*) Under WAPI, PrismAPI and a house, A is in stock at J.

Route (T1 given the cited sections).
- (b) The target's range is [a₀, b₀] with b₀ ≤ 1/2, and the certificate activates at ε^(−100) with claim (SimultaneousArithmeticRealization §5.18(a)). (b₀ − a₀)·2k = 4s^20·ε^6·k ≤ s^10 ≤ 1, since k ≤ 2/s ≤ s^(−2) (k·log 2 ≤ 1/s, 3.14(b), and log 2 ≥ 1/2). #Lane·k ≤ s^(−4) ≤ ε^(−100). Grazing from the range and 2.8(a), b₀ ≤ ε. xCap = #r·#Lane·k·log 2·λ·mass(S) and val = (1 − g)(1 − s^10)·xCap with g = (b₀ − a₀)·2k ≤ s^10, so the left side is (g + (1 − g)s^10 + 6b₀)·xCap ≤ s^9·xCap ≤ s^5·#r·λ: g ≤ s^10 and b₀ ≤ ε ≤ s^10 make the factor ≤ 8s^10 ≤ s^9, #Lane·k·log 2 ≤ s^(−3) by 3.14(b), and mass(S) ≤ 1.
- (c) *Input-typed:* the types of P's letters pass to a coordinate of the crate and along the tray (ActivationOfProjectedProductsPartII §1.2(c), ActivationOfProjectedProductsPartII §2.6(b)). *Clear:* the costume of P is carried into the crate by the inlet of a factor (0.19(e), 2.7(c)) and along the tray (2.12(d)); the integer letter is its own least absolute residue by 3.13(c) (the costume gives Short at 0, 2.7(c)), so it is a function of its residues, which gives its type. *Heights:* the roots of τ are those of the tray and of the tank, of heights ht(crate)/Z ≤ λ·ht(P) and 0 (ActivationOfProjectedProducts §5.12(c); the multiplier pads have height 0, ActivationOfProjectedProductsPartII §4.16(c); the height of a product of ready reels is at most the sum of the heights, PressureLawsAndTaggedPacketsPartIV §2.2, API, and DT/Family.lean, ht_pi; Z = 1). *Input:* f determines χ, as P's letters are injective mod 2^k, so H_start(X, f) ≥ H_start(X, χ) = rate(crate) = λ·e(P) (ActivationOfProjectedProducts §4.11(c), ActivationOfProjectedProducts §5.13(c); slopes add over products of stations of a kit, Conventions, from PressureLawsAndTaggedPacketsPartIV §1.1(f) and PressureLawsAndTaggedPacketsPartIV §2.3(a); DT/Family.lean, H_tuple). *Transfer:* the return trip SimultaneousArithmeticRealizationPartII §3.7(c) (under the activation inequality, Ready(Π, k, a₀, b₀, Θ, claim) and #I·k ≤ Θ, Θ the bound in Ready, here Θ = ε^(−100) and I = Lane by (b), for input-typed f live at a foot X of a trace τ₀ and a seat of the multiplier pads whose root lies outside roots(τ₀): H_τ₀(X, f) ≤ H_(τ₀+{root})(X + exact(0, sym), output(f, sym)) + (xCap − val) + 6b₀·xCap; it is used at τ₀ = start({root of tray}), X = exact(0, χ) and the tank as the seat, so that its left side is the H_start({root of tray})(exact(0, χ), f) of the fourth bullet of (c) and its right side is at τ₀ + {root of tank} = τ and exact(0, χ) + exact(0, φ) = G) with the house's activation inequality at space(t) (SimultaneousArithmeticRealization §3.15(d)) and (b); out determines the output. *The shade:* out(·, j) = Σ_x stroke(J, 2^k, letter_x, multiplier bit), and 2.11(c) for each x (clear letters; flakes by 2.12(d); #Lane ≤ 1/ε), e^(width) ≤ e^(1/ε), 2.9(a) over λ terms, 2ε ≤ s^5/4 and λ·e^(N/2) ≤ e^(N^10/4) (log λ ≤ 1 + 4000·N ≤ N^10/4 − N/2).
- (d) 3.14(c) gives a cheap source P; out is live at G, as f and φ are (ActivationOfProjectedProductsPartII §4.16(e), ActivationOfProjectedProducts §4.11(d)). 2.12(c) on the shades of out(·, j), j ∈ r × [m_J], all at J, gives the pallet at the shard r × [m_J] (costumes from lit and fit, injectivity mod 2^k by 3.14(b)). With raw = base·#r·m_J·mass(J) ∈ [base·#r·λ, base·#r·(1 + s^10)·λ] (SimultaneousArithmeticRealization §5.18(b)): ht ≤ λ·ht(P) ≤ A.h·n·raw (A.h ≥ 0, as 0 ≤ ht(P) ≤ A.h·n·base·#r), and (A.e − 1/(4N))·raw ≤ H_τ(G, out) − #r·m_J·λ·ε^100000 ≤ rate, since m_J ≤ ε^(−5000) (SimultaneousArithmeticRealization §5.18(b), mass(J) ≥ ε^100), m_J·ε^100000 ≤ ε^95000 ≤ s^5 ≤ s^5·base, and A.e·s^10 + s^10 + 2s^5 ≤ 1/(4N) (0 ≤ A.e ≤ G^4, SimultaneousArithmeticRealization §3.12(b); A.e ≥ 0 gives A.e·raw ≤ A.e·(1 + s^10)·base·#r·λ).

*Needs:* §§0.19, 2.7, 2.8, 2.9, 2.11, 2.12, 3.13 and 3.14; PressureLawsAndTaggedPacketsPartIV §§1.1, 2.2 and 2.3; PressureLawsAndTaggedPackets §§1.6 and 2.1; PressureLawsAndTaggedPacketsPartIII §3.7; SimultaneousArithmeticRealizationPartII §3.7; ActivationOfProjectedProductsPartII §§1.2, 2.6, 4.14, 4.15 and 4.16; ActivationOfProjectedProducts §§4.9, 4.11, 5.12 and 5.13.

Locators: OAI26lib MK/Flight.lean (space, Flight, len, Src, a, b, claim, lim, small, a_pos, a_le, b_le, gap, problem, ready, grazes, fee), MK/Takeoff.lean (crate, tray, tank, letter, f, trace0, τ, test, apart, new, good_test, typed, clear, ht, live_f, input, out0, out, live_out, transfer), MK/Trail.lean (side, narrow, fog, bit, strokeAt, applySum, out_eq, trail), MK/Land.lean (cards, raw, raw_lb, raw_ub, cost, rate, land), DT/Family.lean (ht_pi, H_tuple); proved in the collection's Lean development.

*Status:* definitions; (b)–(d) T1 given 2.11, 2.12, SimultaneousArithmeticRealization §5.18, SimultaneousArithmeticRealizationPartII §3.7(c), ActivationOfProjectedProductsPartII §4.15 and ActivationOfProjectedProductsPartII §4.16 and the laws of products of stations (heights: PressureLawsAndTaggedPacketsPartIV §2.2, API, DT/Family.lean, ht_pi; slopes: the Conventions, from PressureLawsAndTaggedPacketsPartIV §1.1(f) and PressureLawsAndTaggedPacketsPartIV §2.3(a), DT/Family.lean, H_tuple).

**Checks.**

- *The range is narrow.* b₀ − a₀ = 2s^20·ε^6, so (b₀ − a₀)·2k ≤ 4s^18·ε^6 for k ≤ s^(−2): the factor 1 − (b₀ − a₀)·2k of val is within s^10 of 1. A range [0, ε^6] instead would have a₀ = 0, which Ready excludes (it asks 0 < a).
- *The fee of the trail.* With λ terms of fee ε^100000 each, 2.9(a) gives the fee λ·ε^100000 for each output; over the #r·m_J outputs the landing subtracts #r·m_J·λ·ε^100000 ≤ #r·λ·ε^95000 (m_J ≤ ε^(−5000)), which is at most s^5·#r·λ since ε ≤ s.

### 3.16 Pools and the initial stock

A *port* is a pair p = (slot, row); site(p) is the site of the row and of the slot's colour (SimultaneousArithmeticRealization §2.8); unit(p, r) = base·#r·mass(site p).

(a) Σ_p unit(p, r) = E(r). A *pool* for A consists of a shard r(p) for each port p, a shard w with lifts r(p) → w (SimultaneousArithmeticRealizationPartII §2.3(a)), and pallets (A, site p, r(p), N^10/4, s^5/4) with ht ≤ A.h·n·unit(p, r(p)) and (A.e − 1/(4N))·unit(p, r(p)) ≤ e. The product of its desks over the lifted copies, with the letters assembled into the signal of Pair(w), is a pile on Pair(w) with ht ≤ A.h and e ≥ A.e − 1/(4N); under WAPI, with traffic, it starts A. So, under WAPI with traffic, if A is in stock at every site, A has an initial supply.

(b) Under WAPI and PrismAPI, a house gives every item an initial supply.

(c) For every theater with a house (its estate taken under the world rules, which hold), every item has an initial supply.

Route (T1 given the cited sections).
- (a) unit sums to n·#(r × rows)·W = E(r) by the definitions of ω and W (SimultaneousArithmeticRealization §2.8, SimultaneousArithmeticRealization §2.9); weights add over lifts; the height of a finite product of ready reels is at most the sum of the heights (PressureLawsAndTaggedPacketsPartIV §2.2, API; DT/Family.lean, ht_pi), and the slope of a finite product of stations of the kit is the sum of the slopes (Conventions, from PressureLawsAndTaggedPacketsPartIV §1.1(f) and PressureLawsAndTaggedPacketsPartIV §2.3(a); DT/Family.lean, H_tuple); the signal is injective as each pallet's letters are injective mod 2^k; tones from types (ActivationOfProjectedProductsPartII §1.2(c)); tags from costumes carried into the product (0.19(e), 2.7(c)), lift (SimultaneousArithmeticRealization §3.13(a)) recovering the letters by 3.13(c); a common shard (SimultaneousArithmeticRealizationPartII §2.3(a)).
- (b) For each port p, the far target of the cell of site(p) (SimultaneousArithmeticRealization §5.19(c)) gives a flight with J = site(p), mass(J) ≥ ε^100 (SimultaneousArithmeticRealization §2.10(a)); 3.15(d) puts A in stock at site(p); then (a), an estate giving traffic (PressureLawsAndTaggedPacketsPartIV §2.3(a)).
- (c) (T1). WAPI and PrismAPI hold (PressureLawsAndTaggedPacketsPartIII §§3.8 and 4.9(d)); then (b).

*Needs:* §§0.19, 2.7, 3.13, 3.14 and 3.15; PressureLawsAndTaggedPacketsPartIV §§1.1, 2.2 and 2.3; PressureLawsAndTaggedPackets §2.1; PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8 and 4.9; SimultaneousArithmeticRealizationPartII §§2.3 and 2.5; ActivationOfProjectedProductsPartII §1.2.

Locators: OAI26lib MK/Pool.lean (Port, site, unit, total, Pool, Pool.weight, cost_total, rate_total, letter, signal, pitch, inj, tone_letter, tone, pile, starts, pool), MK/Initial.lean (initial), DT/Family.lean (H_tuple, ht_pi); (a) and (b) proved in the collection's Lean development; (c) their composition with PressureLawsAndTaggedPacketsPartIII §§3.8 and 4.9(d).

*Status:* definitions; (a), (b) T1 given 3.15, SimultaneousArithmeticRealization §2.8, SimultaneousArithmeticRealization §2.10(a), SimultaneousArithmeticRealization §5.19(c), SimultaneousArithmeticRealizationPartII §2.3(a), SimultaneousArithmeticRealizationPartII §2.5(a) and the laws of products of stations (heights: PressureLawsAndTaggedPacketsPartIV §2.2, API, DT/Family.lean, ht_pi; slopes: the Conventions, from PressureLawsAndTaggedPacketsPartIV §1.1(f) and PressureLawsAndTaggedPacketsPartIV §2.3(a), DT/Family.lean, H_tuple); (c) T1 from (b).

**Checks.**

- *Units add to E(r).* For one colour c, one slot and one lane (#𝔇 = 1), Σ_p unit(p, r) = base·#r·Σ_rows mass(site(i, c)) = (n/ρ)·#r·2N·ω(c), and E(r) = n·#r·2N·W with W = ω(c)/ρ (SimultaneousArithmeticRealization §2.8, Checks): the two agree. With ω defined without the average over the 2N rows, E(r) would be 2N times the sum of the units.

### 3.17 What the manuscript states

OAI26TSF (M2) against this part, one line each; this section states no target.
1. Theorem 8.40 (2) (p. 196): `Σ_(steps s, places v) n_v·saving(s, v) ≤ Σ_(inputs i) ht(i)`. 1.3(b)(iv): for the realized station, with weight wt_F at every place, on any finite set of places, its height added.
2. The paragraph "Realization" (p. 196): an active signal is an ordinary input state with its symbol and range, entropy e(z) and that height. 1.4(b): f onto its range, rate = H_τ(X, f), the height clause; the recipe is the promoted emission of 1.3.
3. The paragraph after it (pp. 196–197), the domination by the arena's test values, with spectators at arbitrary starts and new declarations: 1.3(b)(v) has spectators as a roster read at depth 0 and any exact test on the pair.
4. The paragraph after that (p. 197), monotonicity for ordinary recipes: cold descent from the chart (1.4(a)) and its passage to scripted reels (1.4(d)).
5. Section 8.3.4 (p. 191): no declaration of this part states it; 2.10(d) is the nearest.
6. Section 8.3.5 (p. 192): H ≥ 100, m ≥ 2, cost C·log m/H with C absolute. 2.10(e): η ≥ 2, any m ≥ 1, (2·log m + 8)/η in units D/Z, through tilts at ±q.
7. Section 8.3.5, "Using the same representatives for all moduli" (p. 193), and Section 9.5, "Reduction to one integer tuple" (p. 267), with O(p) cuts, then the exact box: 2.10(f)–(g) and 2.11(a), at most 2#ι splits with a modulus ⌈w·η²⌉ per split.
8. Section 9.5, "Divisibility at the original center" (p. 268): M2 trims log bands by √ε at both ends and carries a divisible and a deep summand. 2.8: a trim of 2δ at the lower end, with exact tags since haze kills off-cone projections.
9. Section 9.5, "Comparing a cyclic observation with the entropy of a tuple" (p. 267): shades and minting (2.9, 2.12) with side growth (η³)^(2#ι) ≤ e^(N/2) in place of the enlarged box.
10. Section 9.5, "Height and entropy bounds for the inputs" (p. 263), bounds starting primitives by v·e^30 in height; it has no statement of the form of 3.16.

*Needs:* nothing beyond the libraries.

### Examples

The ends of the room and a residue that is not least absolute (3.13); the broadening fee of a source (3.14); the narrow range of a flight and the fee of its trail (3.15); one colour, one slot and one lane (3.16).

### Dependencies

3.13 needs 2.7, SimultaneousArithmeticRealization §§2.7, 2.8, 3.12 and 3.13 and SimultaneousArithmeticRealizationPartII §2.5. 3.14 needs 2.6, 2.7, 3.13, SimultaneousArithmeticRealization §§2.7, 2.8, 2.9, 3.12, 3.15 and 5.18, ActivationOfProjectedProductsPartII §1.2, PressureLawsAndTaggedPackets §2.1 and PressureLawsAndTaggedPacketsPartIV §2.2. 3.15 needs 0.19, 2.7, 2.8, 2.9, 2.11, 2.12, 3.13, 3.14, SimultaneousArithmeticRealization §§2.7, 2.8, 2.9, 3.12, 3.15 and 5.18, SimultaneousArithmeticRealizationPartII §3.7, ActivationOfProjectedProducts §§4.9, 4.11, 5.12 and 5.13, ActivationOfProjectedProductsPartII §§1.2, 2.6, 4.14, 4.15 and 4.16, PressureLawsAndTaggedPacketsPartIV §§1.1, 2.2 and 2.3, PressureLawsAndTaggedPackets §§1.6 and 2.1 and PressureLawsAndTaggedPacketsPartIII §3.7. 3.16 needs 0.19, 2.7, 3.13, 3.14, 3.15, SimultaneousArithmeticRealization §§2.8, 2.9, 2.10, 3.12, 3.13, 3.15 and 5.19, SimultaneousArithmeticRealizationPartII §§2.3 and 2.5, ActivationOfProjectedProductsPartII §1.2, PressureLawsAndTaggedPacketsPartIV §§1.1, 2.2 and 2.3, PressureLawsAndTaggedPackets §2.1 and PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8 and 4.9; its clause (c) is the one that needs PressureLawsAndTaggedPacketsPartIII §§3.8 and 4.9. 3.17 needs nothing.

## Downstream consumers

A citation "§n" or "§n(x)" of this roadmap in another part of the family, n from 1 to 17, refers to the section with minor id n (Conventions).
- *SimultaneousArithmeticRealizationPartIV* cashes tracks as piles by the realization of a live signal (1.4(a), (b), (d)), uses costumes (2.7(c)) and types along cold descent (2.12(a)), and starts from starters, room and trim (3.13(a), (b)); it names the initial supply (3.16(b)) in its scope.
- *SimultaneousArithmeticRealizationPartV* uses clear letters and flakes (2.7(b)), costumes (2.7(c)), grazing (2.8), shades and their algebra (2.9(a), (b)), the dye property and the dye theorem (2.11(b), (c)), minting and the flakes of seats and multiplier pads (2.12(c), (d)), room, trim and residues (3.13(b), (c)) and the initial supply (3.16(b)) in the proof of the realization theorem (its section 24(c) in the family's numbering).
- *SimultaneousArithmeticRealization* and *SimultaneousArithmeticRealizationPartII* name the initial supply (3.16(b)) in their scope; *ActivationOfProjectedProducts* names the realization of a live signal (1.4) as treated here.
- Through the family, the results the programme serves (Summary) use this part only through SimultaneousArithmeticRealizationPartV.

## Scope and ownership

**What this roadmap owns.**
- Layer 0, the calculus of reels: scripts, plays, open scripts, scripted reels and extensions (0.18); attaching, rebasing, promotion and upgrades, inlets of products and the forward worlds of an estate (0.19). It belongs with the kits of PressureLawsAndTaggedPacketsPartIV Layer 2, which states reels, residuals, flights and traffic but not this calculus. The flight case of the cold bound of 0.18(c), that the cold price of U on the flight of a ready reel x along an onto map f is at most that of U ∘ f on x, is stated by SimultaneousArithmeticRealizationPartII §2.4(c); here it follows from 0.19(b), the flight being scripted over x along f, with the cold bound of 0.18(c) for every stock scripted over a stock.
- Layer 1: grafted clocks and multi-scale attachments (1.1); screens, blanks, echoes, mirrors and the credit floor in both forms (1.2); the cash-out script and its mounting (1.3); realizations of a live signal, cold descent, casting and tinting (1.4).
- Layer 2: bare, hazy and crisp signals, cut induction and walls (2.5); walls and broadening (2.6); lit and washed letters and costumes (2.7); grazing, shims and inked letters (2.8); shades (2.9); short integer representatives, tilts, the spill fee, peeling and dressing (2.10); the dye theorem and the dye property (2.11); types along stations, minting and seats (2.12); tags on subcells (2.20), which belongs with the branch kernels of PressureLawsAndTaggedPacketsPartIII Layer 4.
- Layer 3: starters, initial supply, room and trim (3.13); pallets, stock at a sector, sources (3.14); flights (3.15); pools and the initial supply (3.16); and the comparison 3.17.

**What it leaves to other roadmaps.**
- Clocks, horizons, reels, prices, rolls, stocks, ready reels and stations, credits and cap, heights, labs, kits and their setups, watching, estates, inlets, residuals, flights and traffic: PressureLawsAndTaggedPacketsPartIV §2.2; the flow laws of a kit's setup and traffic from an estate: PressureLawsAndTaggedPacketsPartIV §2.3(a); sectors, their cones and mass, rectangles and charts: PressureLawsAndTaggedPacketsPartIV §5.10; fresh sector stations: PressureLawsAndTaggedPacketsPartIV §5.11.
- Frames, cells, signal models, W(A), worlds, Witt projections, tags, Carries, desks, Grading and Angular: PressureLawsAndTaggedPackets §§1.1–1.9 and 2.3–2.4; the world rules, the tag rule and WAPI: PressureLawsAndTaggedPackets §2.1. Prisms and the prism statement, branch kernels and the proof of WAPI: PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8 and 4.9. Configurations and costs: PressureLawsAndTaggedPacketsPartII §§1.1–1.3.
- Environments, charts, soundness, chart prices, traces, bills, test values, feet, liveness, start traces, savings, entropy at a foot, seats and rosters: ActivationOfProjectedProducts §§1.1–5.13.
- Solo prices, sector types and their transport along isomorphisms and products, rises, studios, galleries, typed signals, realms and agreement, free deductions, hulls, splits and split pads, colorful signals and the angular projection, activation problems, Ready, the activation inequality, open stations, pads and outputs: ActivationOfProjectedProductsPartII §§1.1–4.16. The separation of 2.8(b), of compact slices of two cones with offsets, is not the sandwich of ActivationOfProjectedProductsPartII §3.10, which separates by a face at level 1; the transport of types along cold descent (2.12(a)) is this roadmap's.
- Dials, stages, theaters, SKUs, items, pitches and lifts, houses and far targets with their activation supply: SimultaneousArithmeticRealization §§2.7–5.19. Lifts of shards, piles and the return trip: SimultaneousArithmeticRealizationPartII §§2.3, 2.5 and 3.7.
- Receipts, awards and the tensorization of optimal scores: SimultaneousArithmeticRealizationPartIV. Absorption, the tags of mask entries, plays and the realization theorem: the planned SimultaneousArithmeticRealizationPartV. The activation inequality for studios with a bank arena: ActivationOfProjectedProductsPartV. The wallet bank and the inventory theorem: SimultaneousFeasibilityOfPrices and its parts, stated in SimultaneousFeasibilityOfPricesPartII §§0.12(e) and 5.17(e).
- Farkas' lemma is ConvexAnalysisAndDuality §1.4, realized in Tau Ceti; strict separation of a compact convex set from a closed convex set and least absolute residues are in Mathlib.

## Exact supplier contracts

### From Mathlib

- `geometric_hahn_banach_compact_closed` (Analysis/LocallyConvex/Separation.lean): disjoint convex sets s, t of a real locally convex topological vector space, s compact and t closed, are separated by a continuous linear functional f and reals u < v with f < u on s and f > v on t. Used in 2.8(b).
- `geometric_hahn_banach_closed_point` (the same file): a closed convex set and a point outside are strictly separated; the library's direct route of 2.6(a), compared in its route.
- `IsClosed.add_left_of_isCompact` (Topology/Algebra/Group/Pointwise.lean): the sum of a compact set and a closed set of a topological additive group is closed. Used in 2.5(c).
- `ZMod.valMinAbs` and `ZMod.valMinAbs_spec` (Data/ZMod/ValMinAbs.lean): the least absolute representative, characterized by x.valMinAbs = y if and only if x = y in ℤ/n and 2y ∈ (−n, n]. Used in 3.13(c) and the Conventions. `ZMod.val`, the least nonnegative representative, in 2.10(b).
- `Real.add_one_le_exp` and `Real.log_le_sub_one_of_pos` (x + 1 ≤ e^x; log x ≤ x − 1 for x > 0), in 2.8(e), 2.10(a) and 3.13(b); `Nat.ceil`, `Nat.floor`, `Filter.Tendsto`, `Filter.Eventually`, `Filter.atTop` throughout.

### From Tau Ceti

- `Matrix.exists_nonneg_mulVec_eq_iff` (Geometry/Convex/Cone/Farkas.lean): for a matrix A and a vector b over an ordered field, A·x = b has a solution x ≥ 0 if and only if no y has Aᵀ·y ≥ 0 and b·y < 0. Through ConvexAnalysisAndDuality §1.4, in 2.6(a).

### From TauCetiRoadmap.ConvexAnalysisAndDuality

- §1.4 (Farkas' lemma, `Matrix.exists_nonneg_mulVec_eq_iff`), applied in a basis of Mom in 2.6(a).

### From TauCetiRoadmap.PressureLawsAndTaggedPackets

- §1.1 (scenes, frames, M_F, slabs, cells, cuts, horizontally bounded and positive sets), §1.3 (signal models and the laws cut, intersection, unit and tandem of the projections), §1.4 (W(A), A_inf, ghosts, lifted projections, wval, branch(v, j), signal), §1.5 (worlds, proj_(F,U), forward worlds, Tag, Carries with its zero clause), §1.6 (reads, exact reads at a depth, tests, retiming and pull-back of tests), §1.9 (setups, desks, ht, e, H_x, Carries and Vanish for desks), §2.1 (the world rules, the tag rule, WAPI), §2.3 (Grading and its blocks), §2.4 (flankFee, the flank law and its walls). The Conventions (fields, wt_F, bands, rangeLog) are recalled.

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartII

- §1.1 (sites, core(d)), §1.2 (configurations, goodness, record, pull, shift, scale, prod, holding), §1.3 (costs and their flavours).

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIII

- §3.7 (prisms and the prism statement with its clause fine), §3.8 (the prism statement holds), §4.9 ((a) branch kernels through a prism; (d) WAPI holds). The prism statement of §3.7 is the hypothesis PrismAPI of 2.7(e), 2.8(d) and (f), 2.9(b), 2.11(a) and (c), 2.20, 3.15(c) and (d) and 3.16(b); §§3.8 and 4.9 are used in 2.8(d), 2.11(d), 3.16(c) and 2.20.

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIV

- §1.1 (the calculus of the flow laws: ent of pairs and of injective maps), §2.2 (clocks and horizons, light maps, shots and Adv, reels, trials, prices, quotes, pulses, rolls, stocks, rails, ready reels, stations, H and e, budgets, potentials, credits, tightness, cap, heights, liquid prices, labs, kits, setups, the desk of a ready reel, watching, estates, inlets, residuals, flights, traffic, and the API on prices of rolls, stocks, ready reels and heights), §2.3(a) (the flow laws for the setup of a kit; traffic gives Grading; an estate gives traffic, through its flight clause), §5.10 (Mom, slopes, sectors, cones, faces, normals, mass, rectangles, the chart identification of momenta), §5.11 (fresh sector stations, with walls and the chamber clause under an estate).

### From TauCetiRoadmap.ActivationOfProjectedProducts

- §1.1 (environments, roots, declarations, pads, residuals, uses, first names and split pads), §1.2 (charts, ctx, read and emb, legality with pads of height 0, soundness, the filter along charts, support, scoping, e(p), ht(r), rate and the identity of slopes), §2.4 (raw chart prices q_c and the renaming of disjoint charts), §2.5 (inc_c), §3.6 (traces, rows, earnings, w(κ), prolog and offset, bills, far), §3.7 (test values, validity, feet, holding on a chart, convergence), §3.8 (liveness, knowledge and appending), §4.9 (start traces, τ + s, spectators), §4.10 (manifest_c(u, X)), §4.11 (entropy at a foot and its calculus), §5.12 (seats with their roots, signals, slopes and heights), §5.13 (rosters, vec, and their prices). These ids are the family's numbers as minor ids.

### From TauCetiRoadmap.ActivationOfProjectedProductsPartII

- §1.1 (manifests, taps, solo prices, offers), §1.2 (sector types on stations and their transport along isomorphisms, products and rigs), §1.3 (rises; solo price at e_∗ is H), §1.4 (bounds on the rise), §2.6 (studios, E.lex, galleries and typed signals, among them the functions of a typed map read through a seat; the pads of a kind, whose slope is at least mass(K)·log m for a split of K), §2.8 (realms, holding, ≡), §2.9 (soundness of free deductions), §3.10 (hulls), §3.11 (the trichotomy of a sector and a face, split pads), §3.12 (colorful signals and the angular projection), §4.14 (activation problems and certificates), §4.15 (Ready, xCap, outputs, the activation inequality), §4.16 (open stations, input and multiplier pads, input-typed signals, liveness of outputs).

### From TauCetiRoadmap.SimultaneousArithmeticRealization

- §2.7 (dials and their consequences), §2.8 (stages, shards, rows, sites, ω, W, the register, Pair(r), R = ℤ/2^k), §2.9 (theaters, E(r), Z(r), spaceAt, space(r)), §2.10 (site masses, ε^100 ≤ mass(site)), §3.12 (SKUs, stripes, In, Short, TrueOn, Fit, Supply; base, items), §3.13 (pitch, line, lift, tone), §3.15 (houses), §5.18 (the source box, λ, m_J, problem(Y, J), targets, Good), §5.19 (the activation supply of far targets and of good cells).

### From TauCetiRoadmap.SimultaneousArithmeticRealizationPartII

- §2.3 (lifts of shards, common shards), §2.5 (piles with their rate and height), §3.7 (the return trip, clause (c)).

## References

- OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, December 19, 2026 edition, repository openai/math at commit 25d68c0 (OAI26TSF). Section 8.3.4 (p. 191), Section 8.3.5 (pp. 192–193), Theorem 8.40 and the paragraph "Realization" (pp. 196–197), Theorem 9.27 (p. 260), Section 9.5 (pp. 262–268).
- OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI/NumberTheory, commit 25d68c0 (OAI26lib): EllipticRank/LEX, EllipticRank/ANG (with Paint, Raw, Spill and Mask), EllipticRank/Gate/Tag, RankCircuits/DeskTheory and RankCircuits/W/Tag.lean, by the files and declarations named in the sections.
