# Roadmap: restriction spaces of stations, part VI: colours, drawing and the pages on a fair boat

**Summary.** The results this roadmap ultimately serves are three statements that the source collection's formal assemblies reach from named inputs: for an elliptic curve over ℚ, the rank of its rational points equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing), every zero of its completed L-function lies on the line Re s = 1 (ZerosOfEllipticLFunctions), and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). All three are reached through InterpolationAtRetainedPlaces, whose interpolation theorem applies the headline of this roadmap to build raw stations; for RankAndOrderOfVanishing these feed the arithmetic joint statement behind its upper bound, rank at most order. This is the last of the six parts of RestrictionSpacesOfStations.

A *boat* is a set of plain plates together with buoyant data: hot zones of the lane wire indexed by lands, and, at each internal prime p and precision o, a filter, the germ, on pixels, which are chips colouring every pin of the wire by a vector. The *fairness hypothesis* Fair(z) asks the section, cold and plus pages of the plates and twenty fields tying hot zones to lands through colours taken eventually along the germ. Fair⁰(z) is the same hypothesis without the plus page, and Fair(z) gives it. Every statement about a chassis or a boat is made under the prism statement PrismAPI, a proposition. Stages are subquotients of the lane wire that fit or model an interval of lands, and the stencil is the printing formed by the twenty hot operations of a station.

The headline theorems:

- *Regatta.* For every boat z with Fair⁰(z), in particular with Fair(z), the pressed plates press(z), the sheets of z printed by its stencil, satisfy the nine pages and the gauge law, and their air satisfies the air page. Since PrismAPI holds, this needs no class argument.
- *Drawing.* On a boat with Fair⁰(z): if a stage X fits an interval [K, L] of lands, a stage Y models [P, Q], and a pen r sends K into P and L into Q, then exactly one map from X to Y paints r modulo P, and it is a plot with pen r.
- *Dimension is volume.* On a boat with Fair⁰(z): a stage X modelling [K, L] has val(dim X/unit) ≈ vol(K, L), and a stage fitting [K, L] with vol(K, L) ≲ val(dim X/unit) models it.
- *Free hulls.* On a boat with Fair⁰(z), for a live slot s and a prime p of the menu, the double hull is a free bar of length 2B and mass unit·res μ_s, and every hull is one of length B and the same mass.

HyperfiniteLengthCategories and its Parts II and III supply internal types, residue fields and length categories; RestrictionSpacesOfStations supplies rolls, free bars and radial views; RestrictionSpacesOfStationsPartII supplies the plates and the pages proved here; RestrictionSpacesOfStationsPartV supplies lands, volumes, pens and berths; PressureLawsAndTaggedPacketsPartIII states and proves PrismAPI.

Below, Layer 1 defines boats, fairness, hoisting and the statement Regatta; Layer 2 the colour calculus, stages, marks, paints and drawing; Layer 3 bisection, radial splittings, the sections as stages, digit maps and tides; Layer 4 the hot operations and the stencil; Layer 5 the pages and the headline.

## Conventions

- **Numbering.** The roadmaps that use this one cite its sections as §1–§31, the fields of the fairness hypothesis as §2(1)–§2(20), and the clauses by their letters; here the minor id is that number, and every field number and clause letter is kept. A citation "§n" or "§n(x)" of this roadmap means the section with minor id n and its clause (x).

  | Cited as | Here | Subject |
  | --- | --- | --- |
  | §§1–4 | 1.1–1.4 | pixels, buoyant data and boats; the fairness hypothesis with fields (1)–(20) and consequences (a)–(c); hoisting; Regatta |
  | §§5–11 | 2.5–2.11 | dyes, hues and tints; stages, fits and models; marks and tiles; images, rolls and tightening; paints and plots; the first projection of a paired hot zone; drawing |
  | §§12–16 | 3.12–3.16 | bisection, flooding and two linear facts; radial splittings; sections as stages; digit maps; tides and flooded arcs |
  | §§17–23 | 4.17–4.23 | hulls and sails; carries, uprights and powers; launches; trays and pours; the radar; the node; the stencil and the pressed boat |
  | §§24–31 | 5.24–5.31 | free hulls, changes and powers; the flight and hot pages; the tray page; levels and the digit page; masks, the air and edges; the lens page; gauges; the headline |

  The statements of §4 and §31 are clause (a) of 1.4 and 5.31. Seven clauses take the next free letter of their section: 1.2(d) (the fairness hypothesis without the plus page), 1.4(b) and 5.31(b) (the statement and the headline under it), 5.31(c) (the headline with PrismAPI discharged), 2.5(c) (the calculus of hues along any filter), and 3.12(f), 3.12(g) (the two linear facts of 3.12 for modules).
- **The family's suppliers.** RestrictionSpacesOfStations and its Parts II–V, and HyperfiniteLengthCategories and its Parts II and III, take the numbers by which the family cites them as minor ids, the major id being the layer that holds the section:

  | Roadmap | Cited sections (subject) |
  | --- | --- |
  | RestrictionSpacesOfStations | §1.6 slots, bands, μ_s, ν_s, the order t ≤ s, cells and the fine length μ_s(l, r) of a pair; §1.7 station parameters (lanes, the menu of primes, the marked prime, roomy); §2.8 rolls ρ_t, preimages ρ_t⁻¹ and roll images rollIm; §2.9 depth, free bars, Nakayama and the criteria; §3.11 projectors, radial views and slices; §5.17 reduction data and gauges (reductions are free bars); §5.18 the reduction operations red_p |
  | RestrictionSpacesOfStationsPartII | §1.1 widths, live slots, floorWide, slotCap, loft; §1.2 local families, vertical, atPrime, powMat, fare, load, OK and OkLocal matrices, Pass, CheapB, asHigh, step; §1.4 motors, chassis and their reductions red₂, the lane wire, sheets, the sections V(x), V₂(x, p), film(x, p), Vy(x, p) and the projection proj(x, p); §1.6 modes, twist, canon, sep, flag, valid modes, notches; §2.7 printings and plates, Flies and the derived operations, Pairing; §§3.8–3.16 the nine pages; §4.17 tails; §4.18 tensor units, universal orders and the gauge law; §5.19 plus slots, onMiddle, airs and the air page; §5.20 drips, mounts and wraps |
  | RestrictionSpacesOfStationsPartIII | §1.3 section maps under the section page; §1.5 evaluation above the critical width |
  | RestrictionSpacesOfStationsPartIV | §2.7 the focus of a forking pair and the Chinese remainder selector; §5.19 one realisation at two shifts |
  | RestrictionSpacesOfStationsPartV | §§1.1–1.6 chips, cells, K_p, lands, the floor Fl, O^I, crates_j, fog, integrals, pulses, rhythms, density and volume; §§2.7–2.9 rods, pens, winds, walls, the raise, Digits, prunings, bows, the twin and zip; §§3.10–3.16 rooms, ghosts, berths, debt, drag, depth, the exchange of p against U, grids, notes and visas; §§4.17–4.20 joint and slit lattices, polaris, the bounds for a pairing, the trim pen |
  | HyperfiniteLengthCategories | §2.4 internal types; §2.5 transfer and the quotation ★; §3.6 internal maps and predicates, ℕˢ and ℤˢ; §3.7 hyper arithmetic and the logarithm on ℝˢ; §4.9 spaces, laws, plots and legality; §4.11 the closure rules of legal families |
  | HyperfiniteLengthCategoriesPartII | §1.1 the relations ≤ₐ and =ₐ at a scale; §1.2 scales, moderate and tiny elements; §2.6 the residue field R_G with val and res |
  | HyperfiniteLengthCategoriesPartIII | §1.1 precisions; §1.2 signatures and product wires; §2.4 length categories; §2.5 pins; §2.6 zones; §2.7 the leakage D(U, V), detection, rank–nullity and the modular law; §2.8 the laws of the leakage; §3.9 objects as subquotients and subobjects; §3.10 binary products of objects; §3.12 maps, images, preimages, kernels, ranges and rank, pairings ⟨f, g⟩ and copairings; §3.13 onto maps, automorphisms and endomorphism rings; §3.14 subobjects as objects and quotients |

  On the *Needs:* lines and in the Dependencies paragraphs five of these eight roadmaps, RestrictionSpacesOfStationsPartII, RestrictionSpacesOfStationsPartV and HyperfiniteLengthCategories with its Parts II and III, are written without the section sign, one id per item and the roadmap's name repeated before each id (`RestrictionSpacesOfStationsPartV 1.6`), so that every id stands directly after the name of the roadmap it belongs to; elsewhere they carry the sign. RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartIII, RestrictionSpacesOfStationsPartIV and PressureLawsAndTaggedPacketsPartIII are cited with the section sign everywhere: PressureLawsAndTaggedPacketsPartIII §3.7 states Witt prisms and the class PrismAPI, and PressureLawsAndTaggedPacketsPartIII §3.8 proves that the class holds.
- **Standing notation.** z is a boat (1.1). Its scale G, the residue field R = R_G with val and res, B = res(bar), unit ∈ R, the menu of internal primes, live slots, widths and valid modes are those of RestrictionSpacesOfStationsPartII. H is the hot category of the chassis and w its lane wire; a *pin* at a precision o is an element of Pin_o(w) in H (HyperfiniteLengthCategoriesPartIII §2.5), and x ∈ U for a zone U means membership at the precision of x. x ≲ y and x ≈ y are ≤ₐ and =ₐ at v(G) (HyperfiniteLengthCategoriesPartII §1.1); RestrictionSpacesOfStationsPartII takes them at v(sharp), and sharp = G on a fair boat (field (1) of 1.2). p is an internal prime, s, t, u slots, a, b, c modes, and q, e, j ∈ ℕˢ. Λ is the set of lanes of the station (RestrictionSpacesOfStations and RestrictionSpacesOfStationsPartV write it L): a *land on the lanes* at p is a land on the type Λ, a *ground* is a land on the twin Λ ⊔ Λ, O^Λ and O^(Λ ⊔ Λ) are their integral lands, and Fl is the floor of either. K, L, M, N, P, Q denote lands. For a pen r and a chip c, r_c(v) is r at c applied to a vector v at c. A stage is read as its object, and a subobject as its object, its roll image carried by the inclusion when it is compared inside the ambient object (HyperfiniteLengthCategoriesPartIII §3.14). rollIm(Y, t) is the roll image Im_t of an object Y (RestrictionSpacesOfStations §2.8). Mathlib's filters are used: "eventually along a filter F, φ(ω)" is `Filter.Eventually`.
- **The class argument.** PrismAPI (PressureLawsAndTaggedPacketsPartIII §3.7) is an instance argument of every statement and construction of this roadmap about a chassis or a boat, as of RestrictionSpacesOfStationsPartV's atlases; the calculus of hues along any filter (2.5(c)) and the linear facts 3.12(d)–(g) do not involve it. It is a proposition, so nothing defined under it depends on its proof, and PressureLawsAndTaggedPacketsPartIII §3.8 proves it; 5.31(c) uses this.
- **The fairness hypotheses.** Fair(z) (1.2) is the hypothesis of the collection's declarations, with the plus page. Fair⁰(z) (1.2(d)) is Fair(z) without the plus page, which no route of 1.2(a)–(c) or of Layers 2–5 uses. From 2.6 on every statement on a boat assumes Fair⁰(z); the collection's declarations take Fair(z). For each such statement, its form under Fair(z) is a target beside the Fair⁰ form, follows from it because Fair(z) gives Fair⁰(z) (1.2(d)), and is what "proved in the collection's Lean development" refers to.
- **Words with other meanings.**
  - *L, B, U, p, d, q* name two objects each in the family's texts. Here Λ is the lane set and L a land; B = res(bar) and B_s(a) is a berth (RestrictionSpacesOfStationsPartV §3.10), while subobjects are S, S′, V, W and local families A, A′; U is the element of a prism and U^d, U^(i) are its winds (RestrictionSpacesOfStationsPartV §2.8), never a subobject; p is a prime, and maps on a radial view are σ, τ; d is a pulse (RestrictionSpacesOfStationsPartV §1.5), the density of a radial splitting is κ (3.13) and a small element of R is ε (3.16); ϖ = z.q is the marked prime of the station (RestrictionSpacesOfStations §1.7), which RestrictionSpacesOfStationsPartII calls the distinguished prime, and q is an exponent.
  - *k* names three objects: the station field in field (18) of 1.2 and in 5.30, the number K_p in 3.14, and an exponent in 3.15(c) (an element of ℤˢ) and in 4.22 (that of a pairing).
  - *res* is the residue map of R_G only. The cold restriction X(s) → X(t) of a printing, which RestrictionSpacesOfStationsPartII calls res(s, t), is written resX(s, t); its projection slice(x, p) : film(x, p) → Vy(x, p) is written proj(x, p), and slice(P, l, r) is the slice of a radial view (RestrictionSpacesOfStations §3.11).
  - *hoist* is the hoisting of a printing (1.3); the winch being *safe* (4.20) is a condition on a mode, which the collection's library calls a structure Hoist.
  - *Dye, hue, mark, paint* are colours of a fair boat, not the marks on worlds, O_K-valued dyes and paints into registers of InterpolationAtRetainedPlaces, nor the hues of PressureLawsAndTaggedPacketsPartX, and the dye theorem of SimultaneousArithmeticRealizationPartIII is another statement; a *stage* is not a stage of PressureLawsAndTaggedPacketsPartV; *stencils, stages* and *tints* are not those of ActivationOfProjectedProductsPartIV; a *theater* is not a theater of SimultaneousArithmeticRealization nor a rolling theater of SimultaneousArithmeticRealizationPartII; the *stencil* is not the stencil of RestrictionToSynchronizedIntervalsPartVIII nor a numerical stencil; *press* is not the press of GlobalAndLocalRegisters; a *fishtail* is a kernel of a clip (5.30), not a fishtail fibre; *glasses, lenses* and the *radar* are not those of ActivationOfProjectedProductsPartIV, nor *trays* and a *carry* those of ActivationOfProjectedProductsPartV.
- **Sources and status.** OAI26TSF (M2) is the manuscript *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields* and OAI26BSD (M1) the manuscript *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, both cited by printed number and page. OAI26lib is the collection's formal library at commit 25d68c0, cited by path and declaration name in plain type, with Basin = lean/OAI/NumberTheory/EllipticRank/Ambient/Basin and Rect = lean/OAI/NumberTheory/RankCircuits/Rectangle; these are the library's names, not names of this roadmap. All three are machine-written and unrefereed and serve as comparisons and locators. Every section carries a status. *T1*: the route written is complete from Mathlib, the cited sections and earlier sections, and every comparison of scales it uses is written. *T2*: the statement is exact; the route names the library's steps in order with what each takes; side conditions among scales are the library's, closed by its tactics. *Definitions*: a part of a section without a theorem. Every theorem carried from the collection has a declaration with a closed term at its locator, under PrismAPI when it is about a chassis or a boat and, where stated, Fair(z) (for a statement made under Fair⁰(z), its form under Fair(z), as the paragraph on the fairness hypotheses says), and is proved in the collection's Lean development; nothing is built here. The clauses this roadmap adds, 1.2(d), 1.4(b), 2.5(c), 3.12(f), 3.12(g), 5.31(b) and 5.31(c), and the forms under Fair⁰(z) have no declaration in the collection: they are proved by the routes written here, a T2 route being the library's steps, none of which uses the plus page (1.2(d)).
- **Conventions with witnesses.**
  - *Colours are taken eventually.* At one chip with vectors in ℚ, lands X = 2ℤ and Y = 3ℤ, and pixels ℕ with the cofinite filter, a colouring n ↦ 2 (n even), 3 (n odd) lies frequently in X and frequently in Y but never in X ⊓ Y = 6ℤ; with "eventually" it lies in neither, and the meet law hot(X ⊓ Y) = hot(X) ⊓ hot(Y) of 1.2(b) survives.
  - *Pens compose right to left.* At one chip with vectors in ℚ², for the pens r(x, y) = (y, 0) and t(x, y) = (x, 0) and the vector (0, 1): (rt)_c(0, 1) = r(t(0, 1)) = 0, while t(r(0, 1)) = (1, 0); (rt).paint = r.paint∘t.paint, and a map painting r after one painting t paints rt (2.9(a)).
  - *The leakage counts the part outside.* leak(S, V) = dim S − dim(S ⊓ V), the leakage that HyperfiniteLengthCategoriesPartIII §2.7 defines and writes D(S, V): for a stage X modelling [K, L], ⊤ marks L and ⊥ marks K, and leak(⊤, ⊥) = dim X with val(dim X/unit) ≈ vol(K, L), while leak(⊥, ⊤) = 0 = vol(L, K) (2.7(c)).
  - *A theater has the larger land on top.* theater(K, L) = (hot(L), hot(L) ⊓ hot(K)); for Fl ≤ K ≤ L its denominator is hot(K) (1.2(b)), so its dimension is dim hot(L) − dim hot(K) ≥ 0.
  - *Rolls do nothing at nonpositive times.* rollIm(Y, t) = ⊤ for t ≤ 0 (RestrictionSpacesOfStations §2.8), which settles the cases of nonpositive residue in 5.24(c), 5.27(b) and 5.29.
- **Formal statements.** `Suggested.lean` states no theorem. The headline Regatta (1.4, 5.31) and the theorems on drawing (2.11(a)), on dimension and volume (2.6(b), (c)) and on free hulls (5.24(a)) are not statable at the pins: boats, internal objects, scales, length categories, lands, pens and plates are the carriers of HyperfiniteLengthCategories, its Parts II and III, RestrictionSpacesOfStations and its Parts II–V and PressureLawsAndTaggedPacketsPartIII, and the pinned Mathlib and Tau Ceti have none of them. The two linear facts for modules, 3.12(f) and (g), are statable against the pinned Mathlib, but they are lemmas about arbitrary modules, not headline theorems, and they are stated in this README only, as are the laws of the calculus of hues along any filter (2.5(c)), each one step from Mathlib's filter lemmas.

## Layer 1: fair boats and the statement

A boat is a set of plain plates with hot zones indexed by lands and a filter of colourings at each prime and precision; the fairness hypothesis ties the two together and is the only hypothesis of the headline besides PrismAPI. Hoisting replaces the seven cold and section operations of an arbitrary printing by the boat's own, so that the pages a boat carries pass to the hoisted plates. The statement Regatta closes the layer; it is proved in 5.31.

### 1.1 Pixels, buoyant data and boats

Let z be a chassis (RestrictionSpacesOfStationsPartII §1.4), p an internal prime and o a precision.

**Statement.**

(a) A *pixel* at (p, o) is a chip c at p (RestrictionSpacesOfStationsPartV §1.1) together with a map color from the pins of w at o to the vectors at c, every color(x) lying in O^Λ.

(b) *Buoyant data* on z consist of: a hot zone master(p) of w for every p; a hot zone hot(X) of w for every land X on the lanes at p; a hot zone hotPair(X) of w × w for every ground X at p; the three families legal (HyperfiniteLengthCategories §4.9); and a filter germ(p, o) on the pixels at (p, o) for every p and o.

(c) A *boat* is a set of plain plates (RestrictionSpacesOfStationsPartII §2.7) together with buoyant data on its chassis.

*Needs:* RestrictionSpacesOfStations §1.7; RestrictionSpacesOfStationsPartII 1.4; RestrictionSpacesOfStationsPartII 2.7; RestrictionSpacesOfStationsPartV 1.1; RestrictionSpacesOfStationsPartV 1.2; RestrictionSpacesOfStationsPartV 2.9; HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategoriesPartIII 1.1; HyperfiniteLengthCategoriesPartIII 1.2; HyperfiniteLengthCategoriesPartIII 2.5; HyperfiniteLengthCategoriesPartIII 2.6; Mathlib `Filter`.

Locators: OAI26lib Basin/Boat.lean (Chassis.Bit, Pixel, Buoyant, Boat, master, hot, hotPair, germ, Sample, color_earth). Comparison: M2 Definition 16.8 (p. 440) realises the local diagrams of a station by module lattices; a boat carries hot zones of lands and colourings in their place.

*Status:* definitions.

**Checks.**
- *The germ is data.* Nothing ties germ(p, o) to the pixels beyond its type: the trivial filter ⊥ is allowed, and then every "eventually" holds. The fairness hypothesis 1.2 is what gives the germ meaning, through its colour clauses (12)–(14), (17), (18) and (20).

### 1.2 The fairness hypothesis

Let z be a boat. For a land X on the lanes and a pin x ∈ master(p), "eventually color(x) ∈ X" means that eventually along germ(p, o), the colour of x at the pixel lies in X; likewise for every colour clause below.

**Definition.** Fair(z) is the class consisting of SectionPage(z), ColdPage(z) and PlusPage(z) (RestrictionSpacesOfStationsPartII §§3.8, 3.9 and 5.19) and the following twenty fields. Fair⁰(z) is the same class without PlusPage(z) (clause (d)).

1. sharp = G.
2. z is roomy.
3. unit > 0.
4. If 0 ≤ x ≤ bar, then dim v(x) = unit·res x.
5. If 0 ≤ x ≤ bar, then red₂(p, v(x)) ≤ master(p) for every p.
6. hot(X) ≤ master(p) for every land X on the lanes at p.
7. hotPair(X) ≤ master(p) × master(p) for every ground X at p.

and, for every p in the menu:

8. If X is a land on the lanes with Fl ≤ X, then val(dim hot(X)/unit) ≈ vol(Fl, X ⊓ O^Λ).
9. If X is a ground with Fl ≤ X, then val(dim hotPair(X)/unit) ≈ vol(Fl, X ⊓ O^(Λ ⊔ Λ)).
10. hot(Fl) = ⊥.
11. hot(O^Λ) = master(p).
12. If X is a land on the lanes with Fl ≤ X and x is a pin in master(p): x ∈ hot(X) if and only if eventually color(x) ∈ X.
13. If X is a ground with Fl ≤ X and x, y are pins in master(p): pair(x, y) ∈ hotPair(X) if and only if eventually zip(color x, color y) ∈ X.
14. If x, y are pins in master(p): eventually color(x + y) − color(x) − color(y) ∈ Fl.
15. If the pulse d plays t, X is a land on the lanes with Fl ≤ X and x is a pin in master(p): ρ_t(x) ∈ hot(X) if and only if x ∈ hot(time(d)^*(X)).
16. If 0 ≤ x ≤ bar, j ≤ K_p and x ≲ fare(p, j): red₂(p, v(x)) ⊓ hot(crates_j) = ⊥.
17. If Pass(x, y, A) and the pins i and track(A)(i) lie in master(p): eventually nib(A)_c(color i) − color(track(A)(i)) ∈ Fl, c being the chip of the pixel.
18. If E ≤ master(p) is a hot zone, i ∈ E is a pin and φ is an internal predicate on the embeddings of k at p: some pin j ∈ E has, eventually, prune(the place flag of φ)_c(color i) − color(j) ∈ Fl.
19. If s is live or a plus slot (RestrictionSpacesOfStationsPartII §5.19) and x is a width: red₂(p, zone of ker ev(s, x)) ≤ hot(ghost(s) ⊔ Fl).
20. If s is live, x and y are widths, CheapB A, and pair(i, j) ∈ red₂(p, MM(s, x, y, A)) (RestrictionSpacesOfStationsPartII §3.13): for every pen r and every e ∈ ℕˢ such that Note(s, r, atPrime(p, A)) and pen(U^(e))·r sends plain(s) into plain(s), eventually r_c(color i) − color(j) ∈ pen(U^(e))^*(U^(8)·plain(s)).

**Statement.**

(a) Let z satisfy Fair⁰(z) (which Fair(z) gives, by (d)) and let p be in the menu. Then eventually color(0) ∈ Fl; and for pins x, y ∈ master(p), eventually color(x − y) − (color x − color y) ∈ Fl.

(b) Under the same hypotheses: if Fl ≤ X ≤ Y are lands on the lanes, then hot(X) ≤ hot(Y); and if Fl ≤ X and Fl ≤ Y, then hot(X ⊓ Y) = hot(X) ⊓ hot(Y).

(c) Under the same hypotheses: if Fl ≤ X ≤ Y ≤ X ⊔ O^Λ, then val((dim hot(Y) − dim hot(X))/unit) ≈ vol(X, Y).

(d) Fair⁰(z) is the class consisting of SectionPage(z), ColdPage(z) and the fields (1)–(20). Fair(z) is Fair⁰(z) together with PlusPage(z); in particular Fair(z) gives Fair⁰(z).

Route (T1).
- (a) 0 lies in every zone, in particular in master(p) and in hot(Fl); field (12) at X = Fl gives the first clause. Field (14) at the pair (x − y, y), both in master(p), gives color(x) − color(x − y) − color(y) ∈ Fl eventually, and Fl is closed under negation (RestrictionSpacesOfStationsPartV §1.2).
- (b) A pin x ∈ hot(X) lies in master(p) by field (6); field (12) at X and at Y, and the monotonicity of "eventually" (Mathlib `Filter.Eventually.mono`), give x ∈ hot(Y). For the meet, "eventually" of a conjunction is the conjunction of the two (Mathlib `Filter.eventually_and`), and field (12) at X, Y and X ⊓ Y ≥ Fl.
- (c) Field (8) at Y and at X. Along the linked chain Fl ≤ X ⊓ O^Λ ≤ Y ⊓ O^Λ, vol(Fl, Y ⊓ O^Λ) = vol(Fl, X ⊓ O^Λ) + vol(X ⊓ O^Λ, Y ⊓ O^Λ), and vol(X ⊓ O^Λ, Y ⊓ O^Λ) = vol(X, Y) because Y ≤ X ⊔ O^Λ (RestrictionSpacesOfStationsPartV §1.6, its clauses on additivity along links and on meets with O^I). val is additive (HyperfiniteLengthCategoriesPartII §2.6), and the difference of two relations ≈ is a relation ≈ (HyperfiniteLengthCategoriesPartII §1.1).
- (d) By definition. No route of (a)–(c) or of Layers 2–5 uses a clause of PlusPage(z): the plus slots that field (19) and 5.28(b) speak of are those of the definition in RestrictionSpacesOfStationsPartII §5.19, not of its page.

*Needs:* §1.1; RestrictionSpacesOfStations §§1.6, 1.7, 2.8 and 5.18; RestrictionSpacesOfStationsPartII 1.1; RestrictionSpacesOfStationsPartII 1.2; RestrictionSpacesOfStationsPartII 1.4; RestrictionSpacesOfStationsPartII 2.7; RestrictionSpacesOfStationsPartII 3.8; RestrictionSpacesOfStationsPartII 3.9; RestrictionSpacesOfStationsPartII 3.13; RestrictionSpacesOfStationsPartII 5.19; RestrictionSpacesOfStationsPartV 1.1; RestrictionSpacesOfStationsPartV 1.2; RestrictionSpacesOfStationsPartV 1.5; RestrictionSpacesOfStationsPartV 1.6; RestrictionSpacesOfStationsPartV 2.7; RestrictionSpacesOfStationsPartV 2.8; RestrictionSpacesOfStationsPartV 2.9; RestrictionSpacesOfStationsPartV 3.10; RestrictionSpacesOfStationsPartV 3.16; HyperfiniteLengthCategories 3.6; HyperfiniteLengthCategoriesPartII 1.1; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartIII 2.5; HyperfiniteLengthCategoriesPartIII 2.7; Mathlib `Filter.Eventually.mono`, `Filter.eventually_and`.

The fields are hypotheses of the headline that no part of the family proves. The volume fields (8) and (9) are the only place where the lattice volumes of RestrictionSpacesOfStationsPartV become dimensions of hot objects, every comparison of a dimension with a volume in Layers 2–5 passes through them, and the dimensions of sections come from field (4) and the reductions of RestrictionSpacesOfStations §5.18. The colour fields (12)–(20) tie hot pins to lands. InterpolationAtRetainedPlacesPartV proves Fair(z) for the boats of every coloured printing of a run (Downstream consumers).

Locators: OAI26lib Basin/Fair.lean (Fair, with the fields sharp_eq, space, unit_pos, dim_strip, under, hot_le, hotPair_le, dim_hot, dim_hotPair, hot_sea, hot_earth, color_iff, pair_color_iff, color_add, hot_roll, clears, color_track, color_prune, monochrome, duplex, in this order (1)–(20); color_zero, color_sub, hot_mono, hot_inf, gap_hot for (a)–(c)); proved in the collection's Lean development. The instance of Fair for the collection's boats is OAI26lib EllipticRank/Ambient/Lighthouse/CastOff.lean (fair). Comparison: M2 Section 15.1.5 (p. 402) has rectangles, Witt vector lattices and an equality of kernels; the library has volumes of lands, colours along a germ and, in field (19), only the inclusion.

*Status:* definition; (a)–(c) T1; (d) definition.

**Checks.**
- *Eventually, not frequently.* With the colouring n ↦ 2 (n even), 3 (n odd) of the Conventions, at one chip with vectors in ℚ, lands 2ℤ and 3ℤ and the cofinite filter on ℕ, a field (12) read with "frequently" would put the pin in hot(2ℤ) and in hot(3ℤ) and not in hot(6ℤ), against hot(X ⊓ Y) = hot(X) ⊓ hot(Y) in (b).
- *The degenerate interval.* At X = Y, (c) says val(0/unit) = 0 ≈ vol(X, X), and vol(X, X) = 0 because X ≤ X (RestrictionSpacesOfStationsPartV §1.6).
- *The zero colouring is excluded.* If every colour were 0, field (12) would give hot(X) = master(p) for every land X ≥ Fl, and field (10) would then force master(p) = hot(Fl) = ⊥; with field (11) and field (8) at X = O^Λ, val(dim master(p)/unit) = 0 ≈ vol(Fl, O^Λ), which fails unless vol(Fl, O^Λ) ≈ 0.

### 1.3 Hoisting a printing

Let z be plain plates and h a printing of the sheets of z.

**Statement.**

(a) stitch(z, h) is the printing h with its seven operations vx, vy, vy₂, ev, br, resX and rad, and their legality, replaced by those of z; hoist(z, h) is the plain plates (sheets of z, stitch(z, h)).

(b) SectionPage(z), ColdPage(z) and PlusPage(z) give SectionPage(hoist(z, h)), ColdPage(hoist(z, h)) and PlusPage(hoist(z, h)) respectively.

Route (T1). The clauses of the three pages (RestrictionSpacesOfStationsPartII §§3.8, 3.9 and 5.19) speak only of the sheets and of the seven operations that stitch keeps.

*Needs:* RestrictionSpacesOfStationsPartII 2.7; RestrictionSpacesOfStationsPartII 3.8; RestrictionSpacesOfStationsPartII 3.9; RestrictionSpacesOfStationsPartII 5.19.

Locators: OAI26lib Basin/Hoist.lean (stitch, hoist, hoist_sections, hoist_cold, hoist_plus); proved in the collection's Lean development.

*Status:* definitions; T1.

**Checks.**
- *The identity case.* For the printing h of z itself, stitch(z, h) = h and hoist(z, h) = z. In general hoist(z, h) depends on h only through its twenty other fields (the hot slot, the flights with permit and cost, the mounting, the node and the digits), and its seven kept operations are those of z whatever h is.

### 1.4 The statement

**Statement.**

(a) *Regatta* is the proposition: for every boat z with Fair(z) there is a printing h of the sheets of z such that Pages(hoist(z, h)) (RestrictionSpacesOfStationsPartII §3.16), Gauges(hoist(z, h)) (RestrictionSpacesOfStationsPartII §4.18), and some air a of hoist(z, h) (RestrictionSpacesOfStationsPartII §5.19) satisfies AirPage(a).

(b) *Regatta⁰* is the same proposition with Fair⁰(z) in place of Fair(z). Regatta⁰ gives Regatta, because Fair(z) gives Fair⁰(z) (1.2(d)).

Route (T1 for the implication in (b)). A boat with Fair(z) has Fair⁰(z); the printing that Regatta⁰ gives for it serves for Regatta.

*Needs:* §§1.2 and 1.3; RestrictionSpacesOfStationsPartII 3.16; RestrictionSpacesOfStationsPartII 4.18; RestrictionSpacesOfStationsPartII 5.19.

Locators: OAI26lib Basin/Regatta.lean (Regatta). Counterparts: M2 Definition 16.8 (p. 440, realisation of the local diagrams) and Definition 16.11 (p. 442, module hypotheses); M2 Theorem 16.10 (p. 441), which M1 Theorem 3.34 (p. 53) quotes and which derives the degree and specialisation rules from them, has no declaration in the library: the manuscript states it.

*Status:* definition; proved in 5.31 (Regatta in 5.31(a), Regatta⁰ in 5.31(b)).

### Examples

The colouring n ↦ 2, 3 against the lands 2ℤ, 3ℤ and 6ℤ (1.2); the trivial germ ⊥ (1.1).

### Dependencies

1.1 needs RestrictionSpacesOfStations §1.7; RestrictionSpacesOfStationsPartII 1.4 and RestrictionSpacesOfStationsPartII 2.7; RestrictionSpacesOfStationsPartV 1.1, RestrictionSpacesOfStationsPartV 1.2 and RestrictionSpacesOfStationsPartV 2.9; HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategoriesPartIII 1.1, HyperfiniteLengthCategoriesPartIII 1.2, HyperfiniteLengthCategoriesPartIII 2.5 and HyperfiniteLengthCategoriesPartIII 2.6. 1.2 needs 1.1; RestrictionSpacesOfStations §§1.6, 1.7, 2.8 and 5.18; RestrictionSpacesOfStationsPartII 1.1, RestrictionSpacesOfStationsPartII 1.2, RestrictionSpacesOfStationsPartII 1.4, RestrictionSpacesOfStationsPartII 2.7, RestrictionSpacesOfStationsPartII 3.8, RestrictionSpacesOfStationsPartII 3.9, RestrictionSpacesOfStationsPartII 3.13 and RestrictionSpacesOfStationsPartII 5.19; RestrictionSpacesOfStationsPartV 1.1, RestrictionSpacesOfStationsPartV 1.2, RestrictionSpacesOfStationsPartV 1.5, RestrictionSpacesOfStationsPartV 1.6, RestrictionSpacesOfStationsPartV 2.7, RestrictionSpacesOfStationsPartV 2.8, RestrictionSpacesOfStationsPartV 2.9, RestrictionSpacesOfStationsPartV 3.10 and RestrictionSpacesOfStationsPartV 3.16; HyperfiniteLengthCategories 3.6; HyperfiniteLengthCategoriesPartII 1.1 and HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartIII 2.5 and HyperfiniteLengthCategoriesPartIII 2.7. 1.3 needs RestrictionSpacesOfStationsPartII 2.7, RestrictionSpacesOfStationsPartII 3.8, RestrictionSpacesOfStationsPartII 3.9 and RestrictionSpacesOfStationsPartII 5.19. 1.4 needs 1.2 and 1.3; RestrictionSpacesOfStationsPartII 3.16, RestrictionSpacesOfStationsPartII 4.18 and RestrictionSpacesOfStationsPartII 5.19.

## Layer 2: colours, stages, marks, paints and drawing

The calculus that turns pens acting on lands into maps of the hot category. A dye is a family of vectors along the germ; its hue is the land it eventually lies in, and two dyes have the same tint modulo a land when their difference has that hue. A stage is a subquotient of the lane wire; it fits an interval [K, L] of lands when its numerator lies in hot(L) and meets hot(K) in its denominator, and models it when its numerator and hot(K) together span hot(L). Subobjects of a stage that are cut out by a hue are marks, and the volume clauses of the fairness hypothesis make the dimension of a mark the volume of its interval. A map paints a pen when it sends colours to colours up to a tint; drawing produces, from a pen, the unique map that paints it. From 2.6 on, z is a boat with Fair⁰(z) (the Conventions); 2.5(a) and (c) need no hypothesis on z.

### 2.5 Dyes, hues and tints

Let z be a boat, p an internal prime and o a precision.

**Statement.**

(a) A *dye* a at (p, o) assigns to every pixel ω at (p, o) a vector a(ω) at its chip; dyes form an abelian group pointwise. For a pin x, dyeHot(x)(ω) = color_ω(x); for a pen r, r.paint(a)(ω) = r_c(a(ω)), c being the chip of ω. For a land K on the lanes, Hue(a, K) holds if eventually along germ(p, o), a(ω) ∈ K; Tint(K, a, b) holds if Hue(a − b, K). Then:
- Hue(·, K) holds for 0, is closed under + and −, and grows with K; Hue(a, K ⊓ L) holds if and only if Hue(a, K) and Hue(a, L); and Hue(a, r^*(L)) holds if and only if Hue(r.paint a, L).
- Tint(K) is an equivalence relation compatible with + and −, growing with K, and Tint(K, a, 0) holds if and only if Hue(a, K).
- r.paint is additive in a and in r; (rt).paint = r.paint∘t.paint; 1.paint is the identity.
- If r sends K into L, then Hue(a, K) gives Hue(r.paint a, L) and Tint(K, a, b) gives Tint(L, r.paint a, r.paint b).

(b) Let z satisfy Fair⁰(z), let p be in the menu, L a land on the lanes with Fl ≤ L, and x, y pins in master(p). Then x ∈ hot(L) if and only if Hue(dyeHot x, L); Tint(Fl) relates dyeHot(x + y) to dyeHot x + dyeHot y, dyeHot(x − y) to dyeHot x − dyeHot y, and dyeHot(0) to 0; and Tint(L, dyeHot x, dyeHot y) holds if and only if x − y ∈ hot(L).

(c) *Along any filter.* Let F be a filter on a type Ω, (A_ω) a family of additive commutative groups, and call an element a of Π_ω A_ω a dye. For a family K = (K_ω) of additive subgroups put Hue_F(a, K) if eventually along F, a(ω) ∈ K_ω, and Tint_F(K, a, b) if Hue_F(a − b, K). Then the dyes with Hue_F(·, K) form an additive subgroup, growing with K; Hue_F(a, K ⊓ K′) holds if and only if Hue_F(a, K) and Hue_F(a, K′); for a family φ = (φ_ω) of additive maps A_ω → A_ω, Hue_F(a, φ⁻¹K) holds if and only if Hue_F(φ∘a, K); Tint_F(K) is the congruence modulo that subgroup, so an equivalence relation compatible with + and −, with Tint_F(K, a, 0) if and only if Hue_F(a, K); and if every φ_ω maps K_ω into K′_ω, Hue_F(·, K) and Tint_F(K) pass to φ∘a modulo K′. (a) is the instance with Ω the pixels at (p, o), F = germ(p, o), A_ω the vectors at the chip of ω, K_ω = K at that chip and φ_ω = r at that chip.

Route (T1).
- (c) Hue_F(·, K) is the set of a with {ω : a(ω) ∈ K_ω} ∈ F; it contains 0 (Mathlib `Filter.Eventually.of_forall`), and a pair of events intersects (Mathlib `Filter.Eventually.and`, `Filter.Eventually.mono`), each K_ω being a subgroup. The meet law is Mathlib `Filter.eventually_and`. The preimage law is pointwise: a(ω) ∈ φ_ω⁻¹(K_ω) exactly when φ_ω(a(ω)) ∈ K_ω. The rest follows from the subgroup property.
- (a) The instance of (c): lands are families of subgroups of the vectors at the chips (RestrictionSpacesOfStationsPartV §1.2), pens act chipwise and additively, r^*(L) is the chipwise preimage, and the composite, sum and identity of pens act chipwise (RestrictionSpacesOfStationsPartV §2.7).
- (b) 1.2, field (12) for the first claim; field (14) and 1.2(a) for the tints modulo Fl; for the last claim, Tint(L, dyeHot x, dyeHot y) holds exactly when Hue(dyeHot(x − y), L), because dyeHot(x − y) and dyeHot x − dyeHot y have the same tint modulo Fl ≤ L, and x − y ∈ master(p).

*Needs:* §§1.1 and 1.2; RestrictionSpacesOfStationsPartV 1.2; RestrictionSpacesOfStationsPartV 2.7; Mathlib `Filter.Eventually.of_forall`, `Filter.Eventually.and`, `Filter.Eventually.mono`, `Filter.eventually_and`, `AddSubgroup`.

Locators: OAI26lib Rect/Engine/Dye.lean (Dye, dyeHot, Rod.paint, Hue, Hue.mono, Hue.add, Hue.sub, hue_zero, hue_inf, hue_pull, Tint, Tint.mono, tint_zero, tint_refl, Tint.symm, Tint.trans, Tint.iff, Tint.add, Tint.sub, the paint laws, Rod.Sends.hue, Rod.Sends.tint, dyeHot_truth, dyeHot_member, dyeHot_zero, dyeHot_sub, dyeHot_add, dyeHot_tint); proved in the collection's Lean development for (a) and (b). (c) is (a) with the germ and the chips forgotten.

*Status:* definitions; (a)–(c) T1.

**Checks.**
- *The zero pen.* For r = 0, r^*(L) contains every vector, so Hue(a, 0^*(L)) holds for every dye, and Hue(0.paint a, L) = Hue(0, L) holds too, as (a) says.
- *The trivial filter.* For F = ⊥ in (c) every dye has every hue and Tint_F(K) is the total relation; every law of (c) holds, which is why none of them asks F ≠ ⊥.
- *Order of composition.* With the pens r(x, y) = (y, 0) and t(x, y) = (x, 0) on ℚ² of the Conventions and the constant dye (0, 1): (rt).paint gives the constant dye 0, while t.paint(r.paint(0, 1)) is the constant dye (1, 0).
- *Eventually, not frequently, in (c).* For Ω = ℕ with the cofinite filter, every A_ω = ℚ, K = 2ℤ and K′ = 3ℤ at every ω, the dye n ↦ 2 (n even), 3 (n odd) lies frequently in K and frequently in K′ but never in K ⊓ K′ = 6ℤ; a hue read with "frequently" would break the meet law of (c), while with "eventually" the dye has neither hue and the law holds.

### 2.6 Stages, fits and models

Let z satisfy Fair⁰(z).

**Statement.**

A *stage* X is a pair of hot zones den ≤ num of w; obj(X) = (w, num, den) is its object (HyperfiniteLengthCategoriesPartIII §3.9). For a subobject S of obj(X), sub(X, S) = (zone of S, den) and quo(X, S) = (num, zone of S). For lands K, L on the lanes at p, X *fits* [K, L] if p is in the menu, Fl ≤ K ≤ L ≤ K ⊔ O^Λ, num ≤ hot(L) and num ⊓ hot(K) = den; X *models* [K, L] if moreover num ⊔ hot(K) = hot(L). theater(K, L) = (hot(L), hot(L) ⊓ hot(K)), legal in p, K and L.

(a) If p is in the menu and Fl ≤ K ≤ L ≤ K ⊔ O^Λ, theater(K, L) models [K, L].

(b) Let X fit [K, L]. Then num ≤ master(p); Hue(dyeHot x, L) for every pin x ∈ num; for pins x, y ∈ num, Tint(K, dyeHot x, dyeHot y) holds if and only if view(x) = view(y); dim X = dim(num ⊔ hot K) − dim hot K; and if vol(K, L) ≲ val(dim X/unit), then X models [K, L].

(c) Let X model [K, L]. Then val(dim X/unit) ≈ vol(K, L), and every pin x ∈ hot(L) has a pin y ∈ num with Tint(K, dyeHot x, dyeHot y).

Route (T1).
- (a) 1.2(b): hot(K) ≤ hot(L), so hot(L) ⊔ hot(K) = hot(L).
- (b) num ≤ hot(L) ≤ master(p) by field (6), and 2.5(b) gives the hue. view(x) = view(y) exactly when x − y ∈ den = num ⊓ hot(K), that is (as x − y ∈ num) when x − y ∈ hot(K), that is Tint(K, dyeHot x, dyeHot y) by 2.5(b). The dimension: dim X = dim num − dim(num ⊓ hot K) = dim(num ⊔ hot K) − dim hot K by the modular law of zones (HyperfiniteLengthCategoriesPartIII §2.7). The model criterion: num ⊔ hot(K) ≤ hot(L) by 1.2(b); by 1.2(c), val((dim hot L − dim hot K)/unit) ≈ vol(K, L) ≲ val((dim(num ⊔ hot K) − dim hot K)/unit), so dim hot L ≤ dim(num ⊔ hot K) in R (HyperfiniteLengthCategoriesPartII §2.6, with unit > 0 by field (3)), and a zone inside another of no smaller dimension equals it (HyperfiniteLengthCategoriesPartIII §2.7).
- (c) dim X = dim hot L − dim hot K by the dimension formula and num ⊔ hot K = hot L, then 1.2(c). A pin x of hot(L) = num ⊔ hot(K) is y + u with y ∈ num and u ∈ hot(K), and x − y = u gives the tint by 2.5(b).

*Needs:* §§1.2 and 2.5; RestrictionSpacesOfStationsPartV 1.2; RestrictionSpacesOfStationsPartV 1.6; HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategoriesPartII 1.1; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartIII 2.6; HyperfiniteLengthCategoriesPartIII 2.7; HyperfiniteLengthCategoriesPartIII 3.9.

Locators: OAI26lib Rect/Engine/Stage.lean (Stage, obj, sub, quo, Fits, Model, theater, theater_model, Fits.master, Fits.hue, Fits.tint, Fits.link, Fits.amount, Fits.model, Model.size, Model.lift); proved in the collection's Lean development.

*Status:* definitions; (a)–(c) T1.

**Checks.**
- *Fits against models, in a model of the zones.* Let the zones be subspaces of k³ over a field with dim the dimension, hot(K) = ⟨e₁⟩ and hot(L) = ⟨e₁, e₂⟩. The stages (⟨e₂⟩, 0), (⟨e₁ + e₂⟩, 0) and theater(K, L) = (⟨e₁, e₂⟩, ⟨e₁⟩) satisfy the zone conditions of a model, each of dimension 1 = dim hot L − dim hot K. The stage (⟨e₁⟩, ⟨e₁⟩) satisfies those of a fit and not of a model (num ⊔ hot K = ⟨e₁⟩), and its dimension 0 is below 2 − 1, as (b) demands of a fit that is not a model.
- *A wrong fit.* A variant of "fits" asking den = hot(K) excludes the model (⟨e₂⟩, 0) above, since den ≤ num would put e₁ in ⟨e₂⟩; the condition num ⊓ hot(K) = den admits it.
- *The dimension formula.* For (⟨e₁ + e₂⟩, 0): dim num − dim den = 1 and dim(num ⊔ hot K) − dim hot K = 2 − 1 = 1.

### 2.7 Marks and tiles

Let z satisfy Fair⁰(z).

**Statement.**

For a stage X, a subobject S of obj(X) and a land N on the lanes, S *marks* N if, at every precision, a pin x ∈ num has view(x) ∈ S if and only if Hue(dyeHot x, N). tile(X, N) is the subobject with zone (num ⊓ hot(N)) ⊔ den.

(a) If S marks N, V marks M and N ≤ M, then S ≤ V; so a land has at most one mark. If S marks N and V marks M, then S ⊓ V marks N ⊓ M.

(b) Let X fit [K, L]. Then ⊤ marks L and ⊥ marks K. For every land N with K ≤ N, tile(X, N) has zone num ⊓ hot(N) and marks N. If S marks N with K ≤ N ≤ L, then sub(X, S) fits [K, N] and quo(X, S) fits [N, L].

(c) Let X model [K, L] and S mark N with K ≤ N ≤ L. Then:
- sub(X, S) models [K, N] and quo(X, S) models [N, L];
- val(dim S/unit) ≈ vol(K, N);
- for every V marking a land M ≥ K, val(leak(S, V)/unit) ≈ vol(M, N);
- every subobject S′ ≤ tile(X, N) with vol(K, N) ≲ val(dim S′/unit) marks N;
- for every V marking a land M with K ≤ M ≤ L, S ⊔ V marks N ⊔ M.

Route (T1).
- (a) Every element of obj X is a view (HyperfiniteLengthCategoriesPartIII §3.9); Hue grows with the land and Hue of a meet is the conjunction (2.5(a)).
- (b) den = num ⊓ hot(K) ≤ num ⊓ hot(N) by 1.2(b), so the tile's zone is num ⊓ hot(N); a pin of num lies in it exactly when it lies in hot(N), that is when Hue(dyeHot x, N) (2.5(b)). At N = L the tile is ⊤, at N = K it is ⊥. If S marks N, S = tile(X, N) by (a); then sub(X, S) has numerator num ⊓ hot(N) ≤ hot(N), meeting hot(K) in den, and N ≤ L ≤ K ⊔ O^Λ; quo(X, S) has num ⊓ hot(N) as denominator, and L ≤ K ⊔ O^Λ ≤ N ⊔ O^Λ.
- (c) By (b) the numerator of sub(X, S) is num ⊓ hot(N), and (num ⊓ hot N) ⊔ hot K = (num ⊔ hot K) ⊓ hot N = hot N by the modular law (HyperfiniteLengthCategoriesPartIII §2.7) and hot(K) ≤ hot(N) (1.2(b)); for quo(X, S), hot L = num ⊔ hot K ≤ num ⊔ hot N ≤ hot L. dim S = dim sub(X, S), and 2.6(c) gives the volume. The leakage: S ⊓ V marks N ⊓ M ≥ K, and vol(K, N) = vol(K, N ⊓ M) + vol(N ⊓ M, N) along the linked K ≤ N ⊓ M ≤ N, with vol(N ⊓ M, N) = vol(M, N) (RestrictionSpacesOfStationsPartV §1.6); subtract the two volume relations. The criterion: val(dim tile(X, N)/unit) ≈ vol(K, N) ≲ val(dim S′/unit), so dim tile(X, N) ≤ dim S′ (HyperfiniteLengthCategoriesPartII §2.6, unit > 0), and S′ = tile(X, N) (HyperfiniteLengthCategoriesPartIII §3.9). The join: S, V ≤ tile(X, N ⊔ M) by (a) and (b); dim(S ⊔ V) = leak(S, V) + dim V (HyperfiniteLengthCategoriesPartIII §3.9) and vol(K, N ⊔ M) = vol(K, M) + vol(M, N ⊔ M) with vol(M, N ⊔ M) = vol(M ⊓ N, N) = vol(M, N), so val(dim(S ⊔ V)/unit) ≈ vol(K, N ⊔ M), and the criterion applies.

*Needs:* §§1.2, 2.5 and 2.6; RestrictionSpacesOfStationsPartV 1.6; HyperfiniteLengthCategoriesPartII 1.1; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartIII 2.7; HyperfiniteLengthCategoriesPartIII 2.8; HyperfiniteLengthCategoriesPartIII 3.9.

Locators: OAI26lib Rect/Engine/Marks.lean (Marks, Marks.zone, Marks.le, Marks.eq, Marks.inf, tile, Fits.tile_zone, Fits.marks, Fits.marks_top, Fits.marks_bot, Fits.mark_zone, Fits.sub, Fits.quo, Model.sub, Model.quo, Model.dim, Model.leak, Model.mark_if, Model.sup); proved in the collection's Lean development.

*Status:* definitions; (a)–(c) T1.

**Checks.**
- *The ends of a theater.* For X = theater(K, L) the tile at N = K has zone (hot L ⊓ hot K) ⊔ den = hot K = den, so tile(X, K) = ⊥, and at N = L it is hot L = num, so tile(X, L) = ⊤: the marks of K and L of (b).
- *The direction of the leakage.* With S = ⊤ marking L and V = ⊥ marking K, (c) gives val(leak(⊤, ⊥)/unit) = val(dim X/unit) ≈ vol(K, L); with S = ⊥ (N = K) and V = ⊤ (M = L), leak(⊥, ⊤) = 0 and vol(L, K) = 0 since K ≤ L. A leakage read as dim V − dim(S ⊓ V) would swap the two values.
- *Marks beyond L.* If V marks M ≥ L, every pin of num has the hue L ≤ M, so V = ⊤ and leak(S, V) = 0, while vol(M, N) = 0 because N ≤ L ≤ M; (c) holds without asking M ≤ L.

### 2.8 Images, rolls and tightening

Let z satisfy Fair⁰(z).

**Statement.**

(a) Let X model [K, L] and Y model [P, Q]; let S mark N in obj X with K ≤ N ≤ L; let the pen r send K into P and N into Q; and let V be a subobject of obj Y such that every subobject W of obj Y marking a land M ≥ P has a subobject S′ of obj X marking r^*(M) with leak(V, W) = leak(S, S′). Then V marks P ⊔ r_*(N).

(b) Let the pulse d play t.
- If X fits [K, L] and S marks a land N ≥ Fl, then ρ_t⁻¹(S) marks time(d)^*(N); and if moreover time(d) sends L into N, then rollIm(obj X, t) ≤ S.
- If X models [K, L] and S marks N with K ≤ N ≤ L, then ρ_t(S) marks K ⊔ time(d)_*(N); in particular rollIm(obj X, t) marks K ⊔ U^d·L.
- The rhythms of 2, 4 and 8 beats play B/2, B and 2B.

(c) *Tightening.* If X models [K, L], Fl ≤ M, K ⊔ M = L, M ≤ (K ⊓ M) ⊔ O^Λ and num ≤ hot(M), then X models [K ⊓ M, M]. If X fits [K, L], d plays t, K ≤ N ≤ M, time(d) sends L into N and rollIm(obj X, t) marks M, then rollIm(obj X, t) marks N.

Route (T1).
- (a) For W marking M ≥ P, the given S′ marks r^*(M) ≥ K (r sends K into P ≤ M), so 2.7(c) and vol(r^*(M), N) = vol(M, r_*(N)) (RestrictionSpacesOfStationsPartV §2.7) give val(leak(V, W)/unit) ≈ vol(M, r_*(N)). At W = tile(Y, P ⊔ r_*(N)) the volume is 0 (RestrictionSpacesOfStationsPartV §1.6), so leak(V, W) = 0 and V ≤ W (HyperfiniteLengthCategoriesPartII §2.6; HyperfiniteLengthCategoriesPartIII §3.9); at W = ⊥, which marks P, val(dim V/unit) ≈ vol(P, P ⊔ r_*(N)); as P ⊔ r_*(N) ≤ Q, the criterion of 2.7(c) applies.
- (b) For a pin x of num, ρ_t(x) lies in num and in master(p), zones being stable under rolls (RestrictionSpacesOfStations §2.8); field (15) and 2.5(b) give the mark of ρ_t⁻¹(S), with Fl ≤ N ≤ time(d)^*(N) because time(d) sends every land into itself (RestrictionSpacesOfStationsPartV §2.7). ⊤ marks L ≤ time(d)^*(N), so ⊤ ≤ ρ_t⁻¹(S) (2.7(a)), that is rollIm(obj X, t) ≤ S (RestrictionSpacesOfStations §2.8). For the image, apply (a) to Y = X with r = time(d) = pen(U^d) (RestrictionSpacesOfStationsPartV §2.8), S′ = ρ_t⁻¹(W) and leak(ρ_t S, W) = leak(S, ρ_t⁻¹ W) (RestrictionSpacesOfStations §2.8). The rhythms: RestrictionSpacesOfStationsPartV §1.5.
- (c) The fit of [K ⊓ M, M] by 1.2(b) and num ≤ hot(M); vol(K ⊓ M, M) = vol(K, M) = vol(K, K ⊔ M) = vol(K, L) ≈ val(dim X/unit) (RestrictionSpacesOfStationsPartV §1.6; 2.6(c)), and 2.6(b). Second claim: tile(X, N) marks N (2.7(b)); rollIm(obj X, t) ≤ tile(X, N) by (b), and tile(X, N) ≤ rollIm(obj X, t) by 2.7(a), as N ≤ M.

*Needs:* §§1.2, 2.5, 2.6 and 2.7; RestrictionSpacesOfStations §2.8; RestrictionSpacesOfStationsPartV 1.5; RestrictionSpacesOfStationsPartV 1.6; RestrictionSpacesOfStationsPartV 2.7; RestrictionSpacesOfStationsPartV 2.8; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartIII 3.9.

Locators: OAI26lib Rect/Engine/MarksRoll.lean, Rect/Deck/Tight.lean (Model.tighten) and Rect/Deck/Bars.lean; proved in the collection's Lean development.

*Status:* T1.

**Checks.**
- *Agreement with bisection.* The rhythms of (b) are those 3.12(a) uses: with i = 2, rhythm(4) plays B and rhythm(2) plays B/2, so a model of [K, L] with U^(4)·L = K is a free bar of length B; with i = 4, rhythm(8) plays 2B and rhythm(4) plays B, giving length 2B.
- *Tightening at M = L.* Then K ⊓ M = K and the first claim of (c) returns the model of [K, L] itself; the hypothesis M ≤ (K ⊓ M) ⊔ O^Λ is L ≤ K ⊔ O^Λ, which a model already has.

### 2.9 Paints and plots

Let z satisfy Fair⁰(z).

**Statement.**

For stages X, Y, a map f : obj X → obj Y, a land N on the lanes and a pen r, f *paints r modulo N* if f(view x) = view y, for pins x ∈ num X and y ∈ num Y, gives Tint(N, r.paint dyeHot x, dyeHot y). A *plot* of f over [K, L] → [M, N] with pen r means: f paints r modulo M, X fits [K, L], Y fits [M, N], r sends K into M and L into N. Let f paint r modulo N.

(a)
- f paints r modulo every larger land.
- If Y fits [N, P]: f(view x) = view y holds if and only if Tint(N, r.paint dyeHot x, dyeHot y); every map painting r modulo N equals f; f ± g paints r ± s whenever g paints s modulo N; and ker f marks r^*(N).
- f⁻¹(V) marks r^*(M) whenever V marks a land M ≥ N.
- If X fits [K, L] and r − s sends L into N, then f paints s modulo N.
- If g : obj Z → obj X paints s modulo K and r sends K into N, then f∘g paints rs modulo N.
- If Y fits [N, P], the zero map obj X → obj Y paints the pen 0 modulo N; if X fits [K, L], the identity of obj X paints the pen 1 modulo K.
- If f(S) ≤ V, the induced map sub(X, S) → sub(Y, V) paints r modulo N, and so does the induced map quo(X, S) → quo(Y, V) if quo(Y, V) fits [N, P].
- f(S) ≤ V whenever S marks M, V marks a land P′ ≥ N and r sends M into P′.

(b) Let X model [K, L], Y model [N, P] and r send K into N. If S marks M with K ≤ M ≤ L and r sends M into P, then f(S) marks N ⊔ r_*(M). If r sends L into P, then range f marks N ⊔ r_*(L), val(rank f/unit) ≈ vol(N, r_*(L)), and f is onto when P ≤ N ⊔ r_*(L).

(c) If X fits [K, L] and g : obj X → obj X paints prune(the place flag of φ) modulo K for an internal predicate φ on the embeddings at p, then g(S) ≤ S for every subobject S of obj X.

(d) Plots compose (the pens multiply), add, are unique for equal pens and for pens whose difference sends L into M, and have kernels, ranges and surjectivity as in (a) and (b); the identity of a fitted stage is a plot with pen 1.

Route (T1).
- (a) Every element is a view (HyperfiniteLengthCategoriesPartIII §3.9); the tints of 2.5(a); for Y fitting [N, P], 2.6(b) turns tints modulo N of colours of num Y into equalities of views. The kernel: view y = 0 exactly when Hue(dyeHot y, N), exactly when Hue(r.paint dyeHot x, N), exactly when Hue(dyeHot x, r^*(N)). The induced maps of sub- and quotient objects are those of HyperfiniteLengthCategoriesPartIII §3.14.
- (b) 2.8(a) with S′ = f⁻¹(W), which marks r^*(M′) when W marks M′ ≥ N by (a), and leak(f(S), W) = leak(S, f⁻¹W) (HyperfiniteLengthCategoriesPartIII §3.12); range f = f(⊤) with ⊤ marking L (2.7(b)); the rank by 2.7(c) and vol(N, N ⊔ r_*(L)) = vol(N, r_*(L)) (RestrictionSpacesOfStationsPartV §1.6); onto as ⊤ marks P ≤ N ⊔ r_*(L) (2.7(a)).
- (c) Field (18) at the zone of S: some pin j of that zone has the pruned colour of i modulo Fl ≤ K; then (a).
- (d) (a) and (b).

*Needs:* §§1.2, 2.5, 2.6, 2.7 and 2.8; RestrictionSpacesOfStationsPartV 1.6; RestrictionSpacesOfStationsPartV 2.7; RestrictionSpacesOfStationsPartV 2.9; HyperfiniteLengthCategoriesPartIII 3.9; HyperfiniteLengthCategoriesPartIII 3.12; HyperfiniteLengthCategoriesPartIII 3.14.

Locators: OAI26lib Rect/Engine/Paints.lean (Paints and its laws: mono, iff, eq, congr, after, preimage, ker, image, range, add, sub, Fits.paints_zero, Fits.paints_id, Paints.surj, Paints.maps, Paints.comp, Paints.eq_of, Paints.eq_same), Rect/Engine/Prune.lean (Paints.prunes), Rect/Deck/Sign.lean (subMap, quoMap), Rect/Deck/Bow.lean (range_dim) and Rect/Vessel/Plot.lean (Plot and its laws); proved in the collection's Lean development.

*Status:* definitions; (a)–(d) T1.

**Checks.**
- *Pens multiply in the order of composition.* If g paints s and f paints r, then f∘g paints rs, not sr: with the pens r and t on ℚ² of the Conventions, a map painting r after one painting t paints rt, and rt ≠ tr since (rt)(0, 1) = 0 and (tr)(0, 1) = (1, 0).
- *Uniqueness needs the target to fit.* The clause "every map painting r modulo N equals f" is stated for Y fitting [N, P]: there den Y = num Y ⊓ hot(N), so a tint modulo N of two colours of num Y is an equality of views (2.6(b)); without it the tint fixes views only modulo a larger zone.

### 2.10 The first projection of a paired hot zone

Let z satisfy Fair⁰(z).

**Statement.**

left and right are the rods (RestrictionSpacesOfStationsPartV §2.7) from the twin to Λ with left(zip(x, y)) = x and right(zip(x, y)) = y; both send Fl into Fl and O^(Λ ⊔ Λ) into O^Λ, and zip(x, y) lies in O^(Λ ⊔ Λ) when x and y lie in O^Λ. Let p be in the menu and X a ground with Fl ≤ X.

(a) The kernel of the first projection w × w → w on hotPair(X) lies in hotPair(left^*(Fl) ⊓ X).

(b) If L is a land on the lanes with Fl ≤ L and left_*(X ⊓ O^(Λ ⊔ Λ)) = L ⊓ O^Λ, then the first projection maps hotPair(X) onto hot(L).

Route (T1).
- (a) A pin of the kernel is pair(0, y) in hotPair(X), with y ∈ master(p) by field (7); field (13) at X and at left^*(Fl) ⊓ X ≥ Fl, with color(0) ∈ Fl eventually (1.2(a)).
- (b) ≤: for pair(x, y) in hotPair(X), eventually zip(color x, color y) ∈ X ⊓ O^(Λ ⊔ Λ) (field (13) and 1.1), so color x ∈ left_*(X ⊓ O^(Λ ⊔ Λ)) ≤ L eventually and x ∈ hot(L) (field (12)). ≥: put E = left^*(Fl) ⊓ X. By rank–nullity (HyperfiniteLengthCategoriesPartIII §2.7), (a) and field (9) at X and at E, val(dim image/unit) = val(dim hotPair(X)/unit) − val(dim kernel/unit) ≳ vol(Fl, X ⊓ O^(Λ ⊔ Λ)) − vol(Fl, E ⊓ O^(Λ ⊔ Λ)) = vol(E ⊓ O^(Λ ⊔ Λ), X ⊓ O^(Λ ⊔ Λ)) = vol(left^*(Fl), X ⊓ O^(Λ ⊔ Λ)) = vol(Fl, left_*(X ⊓ O^(Λ ⊔ Λ))) = vol(Fl, L ⊓ O^Λ) ≈ val(dim hot(L)/unit) (RestrictionSpacesOfStationsPartV §§1.6 and 2.7; field (8)); so dim hot(L) ≤ dim image (HyperfiniteLengthCategoriesPartII §2.6), and the image, a zone inside hot(L), equals it (HyperfiniteLengthCategoriesPartIII §2.7).

*Needs:* §§1.1 and 1.2; RestrictionSpacesOfStationsPartV 1.6; RestrictionSpacesOfStationsPartV 2.7; RestrictionSpacesOfStationsPartV 2.9; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartIII 1.2; HyperfiniteLengthCategoriesPartIII 2.7; HyperfiniteLengthCategoriesPartIII 3.12.

Locators: OAI26lib Rect/Engine/Project.lean (left, right, proj_ker, project); proved in the collection's Lean development.

*Status:* definitions; (a) and (b) T1.

**Checks.**
- *The covering hypothesis is needed.* For X the floor of the twin, field (9) gives val(dim hotPair(X)/unit) ≈ vol(Fl, Fl) = 0, so hotPair(X) = ⊥, while for L = O^Λ field (11) gives hot(L) = master(p); the projection is onto only if master(p) = ⊥, and indeed left_*(X ⊓ O^(Λ ⊔ Λ)) lies in Fl, not in general equal to O^Λ.

### 2.11 Drawing an arrow from a pen

Let z satisfy Fair⁰(z).

**Statement.**

For a pen r and a land P on the lanes, scr(P, r) = (r∘left − right)^*(P), a ground. CanDraw(X, Y, K, L, P, Q, r) means: X fits [K, L], Y models [P, Q], and r sends K into P and L into Q.

(a) If CanDraw(X, Y, K, L, P, Q, r), the subobject of obj(X) × obj(Y) with zone num(X × Y) ⊓ hotPair(scr(P, r)) is the graph of a map draw : obj X → obj Y; (view x, view y) lies in it if and only if Tint(P, r.paint dyeHot x, dyeHot y); draw paints r modulo P and is a plot with pen r.

(b) For a proposition Φ given with a proof that Φ and "p is in the menu" give "X fits [K, L] and Y models [P, Q]", render(Φ, X, Y, K, L, P, Q, r) is draw when Φ holds, p is in the menu and r sends K into P and L into Q, and the zero map otherwise. It is legal, and under those conditions it paints r modulo P.

Route (T1).
- Membership: field (13) at scr(P, r), which contains Fl (left and right send Fl into Fl, r sends Fl ≤ K into P ≥ Fl). den(X × Y) lies in the zone, by 2.5.
- Single-valued: two values y, y′ of the same view x have colours with the same tint modulo P, so equal views (2.6(b) for Y, which fits [P, Q]).
- Total: X′ = scr(P, r) ⊓ left^*(L) has left_*(X′ ⊓ O^(Λ ⊔ Λ)) = L ⊓ O^Λ: for v ∈ L ⊓ O^Λ, r_c(v) ∈ Q ≤ P ⊔ O^Λ is a + b with a ∈ P and b ∈ O^Λ, and zip(v, b) ∈ X′ ⊓ O^(Λ ⊔ Λ). Fl ≤ X′, so by 2.10(b) each x ∈ num X is the first coordinate of a pair (x, y′) in hotPair(X′), with Tint(P, r.paint dyeHot x, dyeHot y′) by field (13); y′ ∈ hot(Q), as r.paint dyeHot x has the hue Q (r sends L into Q) and P ≤ Q (2.5); 2.6(c) moves y′ into num Y.
- (b) By cases on the conditions; legality by the closure rules (HyperfiniteLengthCategories §4.11).

*Needs:* §§1.2, 2.5, 2.6, 2.9 and 2.10; RestrictionSpacesOfStationsPartV 2.7; RestrictionSpacesOfStationsPartV 2.9; HyperfiniteLengthCategories 4.11; HyperfiniteLengthCategoriesPartIII 3.10; HyperfiniteLengthCategoriesPartIII 3.12.

Locators: OAI26lib Rect/Engine/Draw.lean (scrHot, sea_scrHot, scrHot_truth, CanDraw, CanDraw.graph, CanDraw.draw, CanDraw.paints, render, paints_render) and Rect/Lens/Joint.lean (CanDraw.plot); proved in the collection's Lean development.

*Status:* definitions; T1.

**Checks.**
- *The sign of scr is immaterial.* P is a subgroup, so (r∘left − right)^*(P) = (right − r∘left)^*(P).
- *The zero pen draws the zero map.* For r = 0, draw(view x) = view y forces Hue(dyeHot y, P), that is y ∈ num Y ⊓ hot(P) = den Y, so draw = 0. The variant (r∘right − left)^*(P) would at r = 0 give the pairs with left coordinate in P, a condition on the source and not the graph of a map.
- *render off the menu.* If p is not in the menu, render(Φ, X, Y, K, L, P, Q, r) is the zero map whatever Φ is.

### Examples

Subspaces ⟨e₁⟩ ≤ ⟨e₁, e₂⟩ of k³ as hot(K) ≤ hot(L), with the stages (⟨e₂⟩, 0), (⟨e₁ + e₂⟩, 0), theater(K, L) and the fit (⟨e₁⟩, ⟨e₁⟩) that is not a model (2.6, 2.7); the pens (x, y) ↦ (y, 0) and (x, y) ↦ (x, 0) on ℚ² (2.5, 2.9); the floor of the twin (2.10); the zero pen (2.5, 2.11).

### Dependencies

2.5 needs 1.1 and 1.2; RestrictionSpacesOfStationsPartV 1.2 and RestrictionSpacesOfStationsPartV 2.7. 2.6 needs 1.2 and 2.5; RestrictionSpacesOfStationsPartV 1.2 and RestrictionSpacesOfStationsPartV 1.6; HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategoriesPartII 1.1 and HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartIII 2.6, HyperfiniteLengthCategoriesPartIII 2.7 and HyperfiniteLengthCategoriesPartIII 3.9. 2.7 needs 1.2, 2.5 and 2.6; RestrictionSpacesOfStationsPartV 1.6; HyperfiniteLengthCategoriesPartII 1.1 and HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartIII 2.7, HyperfiniteLengthCategoriesPartIII 2.8 and HyperfiniteLengthCategoriesPartIII 3.9. 2.8 needs 1.2, 2.5, 2.6 and 2.7; RestrictionSpacesOfStations §2.8; RestrictionSpacesOfStationsPartV 1.5, RestrictionSpacesOfStationsPartV 1.6, RestrictionSpacesOfStationsPartV 2.7 and RestrictionSpacesOfStationsPartV 2.8; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartIII 3.9. 2.9 needs 1.2, 2.5, 2.6, 2.7 and 2.8; RestrictionSpacesOfStationsPartV 1.6, RestrictionSpacesOfStationsPartV 2.7 and RestrictionSpacesOfStationsPartV 2.9; HyperfiniteLengthCategoriesPartIII 3.9, HyperfiniteLengthCategoriesPartIII 3.12 and HyperfiniteLengthCategoriesPartIII 3.14. 2.10 needs 1.1 and 1.2; RestrictionSpacesOfStationsPartV 1.6, RestrictionSpacesOfStationsPartV 2.7 and RestrictionSpacesOfStationsPartV 2.9; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartIII 1.2, HyperfiniteLengthCategoriesPartIII 2.7 and HyperfiniteLengthCategoriesPartIII 3.12. 2.11 needs 1.2, 2.5, 2.6, 2.9 and 2.10; RestrictionSpacesOfStationsPartV 2.7 and RestrictionSpacesOfStationsPartV 2.9; HyperfiniteLengthCategories 4.11; HyperfiniteLengthCategoriesPartIII 3.10 and HyperfiniteLengthCategoriesPartIII 3.12.

## Layer 3: bars, splittings and sections as stages

The calculus of Layer 2 recognises the objects of RestrictionSpacesOfStations: a model whose interval is cut by a stroke is a free bar, a map painting the pen 1 onto a deep enough interval is onto, and a family of maps painting bows with constant density is a radial view. The sections of the plates become stages, the digit cut and the arcs become maps drawn from pens, and the tide argument turns surjectivity at every larger width into surjectivity at the given one. Two facts of linear algebra, stated in a length category and, beside them, for modules, are the engine of the tide and of the lens page. In 3.12(a)–(c) and 3.13–3.16, z is a boat with Fair⁰(z) and p is in the menu.

### 3.12 Bisection, flooding and two linear facts

**Statement.**

(a) *Bisection.* Let z satisfy Fair⁰(z) and p be in the menu. If X models [K, L], B′ > 0 in R, rhythm(2i) plays B′, rhythm(i) plays B′/2, U^(2i)·L = K and dim X = B′·m, then obj(X) is a free bar of length B′ and mass m. In particular U^(4)·L = K and dim X = B·m give Free(B, m), and U^(8)·L = K and dim X = 2B·m give Free(2B, m).

(b) *Rolls are nilpotent on models.* Let z satisfy Fair⁰(z) and p be in the menu. If Y models [M, N], then rollIm(obj Y, 2B) = ⊥.

(c) *Flooding.* Let z satisfy Fair⁰(z) and p be in the menu. If X models [K, L], Y models [M, N], h > 0, the pulse d plays h, K ≤ M ⊔ U^d·N, M ⊔ L = N, and f : obj X → obj Y paints 1 modulo M ⊔ U^d·N, then f is onto.

(d) In a length category, let f : X → Z, g : Y → Z, a : X → X, b : Y → Y, i : X → Y and r : Y → X be maps with r∘i = id, r∘b = a∘r, g∘i = f and g∘b onto. Then dim Z − rank(f∘a) ≤ dim Y − dim X.

(e) In a length category, let f : X → Y, g : X → Z, a : Y → V and b : Z → V be maps with a∘f = b∘g, f onto and ker b ≤ g(ker f). Then range⟨f, g⟩ = ker copair(a, −b).

(f) *(e) for modules.* Let R be a ring, X, Y, Z, V modules over R, and f : X → Y, g : X → Z, a : Y → V, b : Z → V linear maps with a∘f = b∘g, f surjective and ker b ≤ g(ker f). Then the range of ⟨f, g⟩ : X → Y × Z is the kernel of the copairing of a and −b on Y × Z: in Mathlib's terms, `LinearMap.range (f.prod g) = LinearMap.ker (a.coprod (-b))`. So the range of ⟨f, g⟩ is the fibre product of a and b.

(g) *(d) for vector spaces.* Let K be a division ring, X, Y, Z vector spaces over K with Y finite-dimensional, and f : X → Z, g : Y → Z, a : X → X, b : Y → Y, i : X → Y, r : Y → X linear maps with r∘i = id, r∘b = a∘r, g∘i = f and g∘b surjective. Then dim Z + dim X ≤ dim Y + rank(f∘a). (X and Z are then finite-dimensional too, since i is injective and g∘b is onto.)

Route (T1).
- (a) rollIm(obj X, B′) marks K ⊔ U^(2i)·L = K (2.8(b)), as ⊥ does, so it is ⊥ (2.7(a), (b)). With L′ = U^(i)·L: K = U^(i)·L′ ≤ L′ ≤ L, and rollIm(obj X, B′/2) marks K ⊔ L′ = L′. So val(dim X/unit) ≈ vol(K, L) = vol(K, L′) + vol(L′, L) = 2·vol(K, L′) ≈ 2·val(dim rollIm(obj X, B′/2)/unit) (2.6(c), 2.7(c); winds keep volumes, RestrictionSpacesOfStationsPartV §§1.6 and 2.8), whence dim rollIm(obj X, B′/2) = dim X/2 = (B′ − B′/2)·m in R (HyperfiniteLengthCategoriesPartII §2.6). The criterion at one time, RestrictionSpacesOfStations §2.9(d) at s = B′/2 ∈ (0, B′), gives the free bar. The two special cases take i = 2 and i = 4 with the rhythms of 2.8(b).
- (b) rollIm(obj Y, 2B) marks M ⊔ U^(8)·N (2.8(b), with 8 beats playing 2B), and U^(8)·N ≤ U^(8)·M ⊔ U^(8)·O^Λ ≤ M ⊔ Fl = M, as N ≤ M ⊔ O^Λ, U^(8)·O^Λ ≤ Fl and M is a land (RestrictionSpacesOfStationsPartV §§2.8 and 2.9); so it is ⊥, the mark of M (2.7(a), (b)).
- (c) S = rollIm(obj Y, h) marks P = M ⊔ U^d·N, and f⁻¹(S) marks P in obj X (2.8(b), 2.9(a)); K ≤ P, M ≤ P and P ⊔ L = N, so by 2.7(c), val(leak(⊤, f⁻¹S)/unit) ≈ vol(P, L) = vol(P, N) ≈ val(leak(⊤, S)/unit) (RestrictionSpacesOfStationsPartV §1.6). Hence leak(range f, S) = leak(⊤, S) (HyperfiniteLengthCategoriesPartIII §3.12; HyperfiniteLengthCategoriesPartII §2.6), so ⊤ ≤ S ⊔ range f (HyperfiniteLengthCategoriesPartIII §3.9); then (b) and Nakayama for rolls (RestrictionSpacesOfStations §2.9(c)) give range f = ⊤.
- (d) Every z ∈ Z is g(b y) for some y; b y − i(a(r y)) ∈ ker r, since r∘b = a∘r and r∘i = id; so z = f(a(r y)) + g(b y − i(a(r y))) ∈ range(f∘a) + g(ker r), and dim ker r = dim Y − dim X, r being onto (HyperfiniteLengthCategoriesPartIII §§3.12 and 3.13).
- (e) ⊆ by a∘f = b∘g. For (y, z) with a y = b z, write y = f x; then z − g x ∈ ker b, so z − g x = g x′ with f x′ = 0, and ⟨f, g⟩(x + x′) = (y, z).
- (f) The route of (e), with `LinearMap.prod`, `LinearMap.coprod`, `LinearMap.range` and `LinearMap.ker`.
- (g) X embeds in Y by i and Z = g(b(Y)), so both are finite-dimensional (Mathlib `FiniteDimensional.of_injective`, `FiniteDimensional.of_surjective`). The route of (d): Z = g(ker r) + range(f∘a), so dim Z ≤ dim g(ker r) + rank(f∘a) ≤ dim ker r + rank(f∘a) (Mathlib `Submodule.finrank_add_le_finrank_add_finrank`, `Submodule.finrank_map_le`), and dim ker r = dim Y − dim X by rank–nullity for the surjection r (Mathlib `LinearMap.finrank_range_add_finrank_ker`).

*Needs:* §§2.6, 2.7, 2.8 and 2.9; RestrictionSpacesOfStations §§2.8 and 2.9; RestrictionSpacesOfStationsPartV 1.5; RestrictionSpacesOfStationsPartV 1.6; RestrictionSpacesOfStationsPartV 2.8; RestrictionSpacesOfStationsPartV 2.9; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartIII 2.4; HyperfiniteLengthCategoriesPartIII 3.9; HyperfiniteLengthCategoriesPartIII 3.12; HyperfiniteLengthCategoriesPartIII 3.13; Mathlib `LinearMap.prod`, `LinearMap.coprod`, `LinearMap.range`, `LinearMap.ker`, `LinearMap.finrank_range_add_finrank_ker`, `Submodule.finrank_add_le_finrank_add_finrank`, `Submodule.finrank_map_le`, `FiniteDimensional.of_injective`, `FiniteDimensional.of_surjective`.

Locators: OAI26lib Rect/Vessel/Bisect.lean (bisect, free_four, free_eight), Rect/Vessel/Fill.lean (Paints.covers, Model.nilpotent, flood), Rect/Vessel/Tide.lean (tide_cost) and Rect/Lens/Rendezvous.lean (paired_range); proved in the collection's Lean development for (a)–(e). (d) and (e) are linear algebra, proved in the library in a length category; Mathlib states `LinearMap.range_prod_le` and, for a product of two maps whose kernels span, `LinearMap.range_prod_eq`, and (f) is the fibre-product form beside them. Neither pinned library states (f) or (g).

*Status:* (a)–(g) T1.

**Checks.**
- *(g) with equality.* K a field, X = K, Y = Z = K², i(x) = (x, 0), r(y₁, y₂) = y₁, a = id, b = id, g = id and f = g∘i: the hypotheses hold and dim Z + dim X = 3 = dim Y + rank(f∘a) = 2 + 1.
- *r∘b = a∘r is needed in (g).* The same data with a = 0 and b the swap (y₁, y₂) ↦ (y₂, y₁): r∘i = id, g∘i = f, g∘b is onto, but r∘b(y) = y₂ while a∘r = 0, and dim Z + dim X = 3 > dim Y + rank(f∘a) = 2 + 0.
- *Surjectivity of f is needed in (f).* X = 0, Y = K, Z = V = 0: range⟨f, g⟩ = 0 while ker copair(a, −b) = K × 0.
- *The kernel condition is needed in (f).* X = Y = V = 0, Z = K, b = 0: f is onto, ker b = K ⊄ g(ker f) = 0, and range⟨f, g⟩ = 0 while ker copair(a, −b) = 0 × K.
- *(f) as a fibre product.* For R = ℤ, X = Y = Z = V = ℤ, f = g = id and a = b = multiplication by 2: ker b = 0 and the range of ⟨id, id⟩ is the diagonal, which is the kernel of (y, z) ↦ 2y − 2z.
- *The classical bisection.* In the classical model of RestrictionSpacesOfStations §2.9 (ρ_t multiplication by p^t on (ℤ/p²)^m with length as dimension), the module is a free bar of length 2 and mass m, and its roll image at time 1 has length m, half the length 2m: the halving that (a) derives from the volumes.

### 3.13 Regular radial splittings

**Statement.**

Let z satisfy Fair⁰(z) and p be in the menu. For a stage X, lands K, L, a family P of radial views of obj(X) indexed by ℝˢ, and κ, a, b ∈ ℝˢ, Rainbow(X, K, L, P, κ, a, b) holds when: X models [K, L]; P(a) is legal; each P(l)(r) paints bow(l, r) modulo K; 0 < a ≤ b ≤ a·p; κ is G-moderate; density(K, L)(c) ≈ κ at every chip c in Fog(a, b); and val(dim X/unit) ≈ κ·log(b/a). If Rainbow(X, K, L, P, κ, a, b), then:

(a) val(rank P(l)(r)/unit) ≈ κ·log(r/l) for a ≤ l ≤ r ≤ b;

(b) P(a) is a radial view on [a, b];

(c) slice(P(a), l, r) = P(l)(r) for a ≤ l ≤ r ≤ b.

Route (T1). Maps painting bows modulo K are projectors, commute as their pens do and are determined by their pens (RestrictionSpacesOfStationsPartV §2.9; 2.9(a)).
- (a) By 2.9(b), val(rank P(l)(r)/unit) ≈ vol(K, bow(l, r)_*(L)), a land of density ≈ κ on Fog(l, r) ⊆ Fog(a, b) and 0 off it (RestrictionSpacesOfStationsPartV §§1.3 and 2.9); as 0 < l ≤ r ≤ b ≤ a·p ≤ l·p, the integral over the fog gives κ·log(r/l) (RestrictionSpacesOfStationsPartV §1.4).
- (b) The composition law and P(a)(a) = 0 come from bow(a, x)·bow(a, y) = bow(a, min(x, y)) and bow(a, a) = 0; by (a), val(rank P(a)(b)/unit) ≈ κ·log(b/a) ≈ val(dim X/unit), so the projector P(a)(b) has range ⊤ and is the identity (HyperfiniteLengthCategoriesPartII §2.6; HyperfiniteLengthCategoriesPartIII §3.9; RestrictionSpacesOfStations §3.11(a)).
- (c) τ = P(l)(r) is a projector; σ = slice(P(a), l, r) paints bow(a, r) − bow(a, l), and bow(a, r)·bow(l, r) = bow(l, r) and bow(a, l)·bow(l, r) = 0 (as a ≤ l and r ≤ a·p) give σ∘τ = τ = τ∘σ; rank σ = rank P(a)(r) − rank P(a)(l) (RestrictionSpacesOfStations §3.11(c)) and log(r/a) − log(l/a) = log(r/l) give rank σ = rank τ by (a). So range τ ≤ range σ are equal (HyperfiniteLengthCategoriesPartIII §3.9), and σ u = τ(σ u) = τ u.

*Needs:* §§2.6, 2.7 and 2.9; RestrictionSpacesOfStations §3.11; RestrictionSpacesOfStationsPartV 1.3; RestrictionSpacesOfStationsPartV 1.4; RestrictionSpacesOfStationsPartV 1.6; RestrictionSpacesOfStationsPartV 2.9; HyperfiniteLengthCategories 3.7; HyperfiniteLengthCategoriesPartII 1.2; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartIII 3.9; HyperfiniteLengthCategoriesPartIII 3.12.

Locators: OAI26lib Rect/Deck/Bow.lean (the bow laws) and Rect/Deck/Rainbow.lean (RadialView.On.dim_slice, carve, carve_id, Rainbow, Rainbow.on, Rainbow.slice, Rainbow.dim); proved in the collection's Lean development.

*Status:* definition; (a)–(c) T1.

**Checks.**
- *The band must not wrap.* For p = 2, a = 1 and b = 4 = a·p², every chip has a layer inside (1, 4), and Fog(1, 4) has measure at most (1 + err)·log 2 (RestrictionSpacesOfStationsPartV §1.3), so the volume of (a) at l = 1, r = 4 would be about κ·log 2, not κ·log 4 = 2κ·log 2: the hypothesis b ≤ a·p excludes this.
- *Additivity of the ranks.* For a ≤ l ≤ r ≤ b, (a) gives val(rank P(a)(r)/unit) − val(rank P(a)(l)/unit) ≈ κ·(log(r/a) − log(l/a)) = κ·log(r/l), the rank of the slice in (c): for p ≥ 5, a = 1 and 4 ≤ b ≤ p (so that b ≤ a·p), at l = 2 and r = 4, log 4 − log 2 = log 2. With the p = 2 of the Check above no such splitting exists, since r ≤ b ≤ a·p = 2.

### 3.14 Sections as stages

**Statement.**

Let z satisfy Fair⁰(z) and p be in the menu. stage₂(p, x) = (red₂(p, v(x)), ⊥); stageFilm(p, x) = sub(stage₂(p, x), film(x, p)); stageY(p, x) = quo(stageFilm(p, x), rollIm(film(x, p), B)); their objects are V₂(x, p), film(x, p) and Vy(x, p) (RestrictionSpacesOfStationsPartII §1.4). Let 0 ≤ x ≤ bar and k = K_p.

(a) stage₂(p, x) fits [W(j, 8), O^Λ] if j ≤ k and x ≲ fare(p, j), and models it if Digits(p, j, x).

(b) If Digits(p, j, x): film(x, p) marks W(j, 2) in stage₂(p, x); stageFilm(p, x) models [W(j, 8), W(j, 2)], with rollIm(film(x, p), B) marking W(j, 6); and stageY(p, x) models [W(j, 6), W(j, 2)] and [rim(j), stock].

(c) stage₂(p, x) fits [W(k, 8), O^Λ] and [Fl, O^Λ]; stageY(p, x) fits [tailstock, stock].

Route.
- (a) (T1) Fl ≤ W(j, 8) = crates_j ≤ O^Λ (RestrictionSpacesOfStationsPartV §2.9); red₂(p, v(x)) ≤ master(p) = hot(O^Λ) by fields (5) and (11); red₂(p, v(x)) ⊓ hot(crates_j) = ⊥ by field (16). Under Digits(p, j, x), j ≤ k and fare(p, j) ≈ x (RestrictionSpacesOfStationsPartV §2.9), and dim red₂(p, v(x)) = 2B·unit·res x (RestrictionSpacesOfStations §5.18, reductions being free of bar 2B with mass the dimension; field (4)), so val(dim/unit) = val(res(2·bar·x)) ≈ 2·bar·x ≈ vol(W(j, 8), O^Λ) (HyperfiniteLengthCategoriesPartII §2.6; RestrictionSpacesOfStationsPartV §2.9), and 2.6(b) gives the model.
- (b), (c) (T2), in the library's order: film(x, p) = rollIm(V₂(x, p), B/2); 2.8(b) with 2 and 4 beats and the wall identities of RestrictionSpacesOfStationsPartV §2.9; 2.7(c) for stageFilm and [W(j, 6), W(j, 2)]. Then (c): (a) at j = k, as x ≤ bar ≤ bar² ≤ fare(p, k), with W(k, 8) = Fl (RestrictionSpacesOfStationsPartV §§1.1 and 2.9); Digits(p, step(p, x), x) (RestrictionSpacesOfStationsPartV §2.9), the marks just found and 2.8(c) give the marks at k, and 2.7(b) the fits. Last, [rim(j), stock] by 2.8(c) with M = stock and num ≤ hot(stock) from (c).

*Needs:* §§1.2, 2.6, 2.7 and 2.8; RestrictionSpacesOfStations §§2.8, 5.17 and 5.18; RestrictionSpacesOfStationsPartII 1.2; RestrictionSpacesOfStationsPartII 1.4; RestrictionSpacesOfStationsPartV 1.1; RestrictionSpacesOfStationsPartV 1.5; RestrictionSpacesOfStationsPartV 2.9; HyperfiniteLengthCategoriesPartII 2.6.

Locators: OAI26lib Rect/Deck/Sheet.lean (stage₂, stageFilm, stageY, stage₂_num, fits_stage₂, model_stage₂, master_fits₂), Rect/Deck/Spool.lean (marks_film, model_film, marks_film_exit, model_stageY_wide, master_marks_film, master_fits_film, master_marks_exit, master_fitsY, model_stageY) and Rect/Vessel/Port.lean (fits_sea); proved in the collection's Lean development.

*Status:* definitions; (a) T1; (b), (c) T2.

**Checks.**
- *The dimension of a reduced section.* For x = bar/2 (so 0 ≤ x ≤ bar), dim red₂(p, v(x)) = 2B·unit·res(bar/2) = B²·unit in R, as res is multiplicative and res(bar) = B; the model of (a) then asks vol(W(j, 8), O^Λ) ≈ val(B²) ≈ bar².

### 3.15 Digit maps

**Statement.**

Let z satisfy Fair⁰(z) and p be in the menu. The digit map exposeDigit(p, x, y, r) : Vy(x, p) → Vy(y, p) is render(Φ; stageY(p, x), stageY(p, y); tailstock, stock, rim(step(p, y)), stock; r) with Φ the proposition "0 ≤ x ≤ bar and 0 ≤ y ≤ bar"; the *digit cut* is snip(p, x, y) = exposeDigit(p, x, y, 1); the *arc* lunar(p, x, a) is the family of radial views b ↦ exposeDigit(p, x, x, bow(a, b)) of Vy(x, p); all are legal.

(a) If Pass(x, y, A), then vy₂(p, x, y, A) paints nib(A) modulo Fl from stage₂(p, x) to stage₂(p, y), and vy(p, x, y, A) paints nib(A) modulo tailstock from stageY(p, x) to stageY(p, y).

(b) If 0 ≤ x ≤ bar, Digits(p, j, y) and r sends tailstock and stock into themselves, exposeDigit(p, x, y, r) paints r modulo rim(j).

(c)
- snip(p, y, x)∘vy(p, x, y, 1) = id for widths x ≲ y;
- snip(p, y, x)∘snip(p, w, y) = snip(p, w, x) for x, y, w ∈ [0, bar] with x ≲ y;
- for a > 0 and Digits(p, j, x), Rainbow(stageY(p, x), rim(j), stock, lunar(p, x), bar·x/log p, a, a·p);
- for 0 < a ≤ b ≤ a·p and 0 ≤ x ≤ bar, range lunar(p, x, a)(b) is a free bar of length B and mass unit·res(x·log(b/a)/log p);
- lunar(p, x, a·p^k)(b·p^k) = lunar(p, x, a)(b) for k ∈ ℤˢ;
- for x, y ∈ [0, bar] with x ≲ y, snip(p, y, x)∘lunar(p, y, a)(b) = lunar(p, x, a)(b)∘snip(p, y, x);
- lunar(p, x, a)(b) commutes with vy(p, x, x, A) when Pass(x, x, A), and lunar(p, y, a)(b)∘vy(p, x, y, powMat(p, e)) = vy(p, x, y, powMat(p, e))∘lunar(p, x, a)(b) for widths with x + fare(p, e) ≈ y;
- snip(p, y, w)∘vy(p, x, y, powMat(p, e)) = 0 for widths with x + fare(p, e) ≲ y and w ≲ fare(p, e).

Route (T2).
- (a) vy₂ acts on views by track(A) (RestrictionSpacesOfStationsPartIII §1.3(a)), so field (17) applies, the pins lying in master(p) by field (5); vy = crop(vy₂, B/2, B) (RestrictionSpacesOfStationsPartIII §1.3(d)), so 2.9(a) for the induced maps, with 3.14(c).
- (b) 2.11(b); 2.9(a) against a drawing at rim(j) if j > step(p, y).
- (c) Both sides of each identity paint one pen (bows commute with nibs and ballasts, RestrictionSpacesOfStationsPartV §§2.8 and 2.9), so 2.9(a) identifies them; the radial splitting from the density and volume of [rim(j), stock] (RestrictionSpacesOfStationsPartV §§1.5, 1.6 and 2.9) and 3.13; the range of a projector of dimension B·m in the free bar Vy(x, p) (RestrictionSpacesOfStationsPartII §1.4) is free (RestrictionSpacesOfStations §§2.8, 2.9 and 3.11); nib(powMat(p, e)) sends stock into rim(min(step(p, w), e)) (RestrictionSpacesOfStationsPartV §§2.8 and 2.9).

*Needs:* §§1.2, 2.9, 2.11, 3.13 and 3.14; RestrictionSpacesOfStations §§2.8, 2.9 and 3.11; RestrictionSpacesOfStationsPartII 1.2; RestrictionSpacesOfStationsPartII 1.4; RestrictionSpacesOfStationsPartII 2.7; RestrictionSpacesOfStationsPartIII §1.3; RestrictionSpacesOfStationsPartV 1.5; RestrictionSpacesOfStationsPartV 1.6; RestrictionSpacesOfStationsPartV 2.8; RestrictionSpacesOfStationsPartV 2.9.

Locators: OAI26lib Rect/Deck/Sign.lean (sign_iy₂, sign_iy), Rect/Deck/Cut.lean (exposeDigit, snip, sign_exposeDigit, sign_snip, snip_iy, snip_comp, pass_pow, snip_shift_zero) and Rect/Deck/Arc.lean (lunar, sign_lunar, lunar_rainbow, lunar_free, lunar_shift, snip_lunar, lunar_iy, lunar_shift_iy); proved in the collection's Lean development.

*Status:* definitions; (a)–(c) T2.

**Checks.**
- *The mass of an arc over a full period.* For b = a·p, the mass in (c) is unit·res(x·log p/log p) = unit·res x, and B·unit·res x = dim Vy(x, p) (RestrictionSpacesOfStationsPartII §1.4 with field (4)): the arc over a whole period is onto, as 3.13(b) says of P(a)(a·p).
- *The empty arc.* For b = a the mass is unit·res 0 = 0, matching P(a)(a) = 0 in 3.13(b).

### 3.16 Tides and flooded arcs

**Statement.**

Let z satisfy Fair⁰(z), p be in the menu and x be a width.

(a) Let f : Vy(x, p) → Y. If every width y with res x < res y has a map g : Vy(y, p) → Y with g∘vy(p, x, y, 1) = f and g∘lunar(p, y, a)(b) onto, then f∘lunar(p, x, a)(b) is onto.

(b) Let s be a slot, L a land on the lanes with O^Λ ≤ L ≤ U^(4)·L ⊔ O^Λ, and Y a stage modelling [U^(6)·L, U^(2)·L]. Let f : Vy(x, p) → obj Y paint 1 modulo U^(6)·L. Suppose that every vector at a chip where s is not lit lies in U^(6)·L, and that for every width y with Digits(p, j, y) and res x < res y there are h > 0 and a pulse d playing h with p^j·L ≤ U^d·L. Then f∘lunar(p, x, s.a)(s.b) is onto.

Route.
- (a) (T1 given 3.15(c)) Onto means dim Y ≤ rank (HyperfiniteLengthCategoriesPartIII §3.13). If rank(f∘lunar(p, x, a)(b)) < dim Y, take ε ∈ R with 0 < ε ≤ 1 and B·unit·ε < dim Y − rank (B, unit > 0), and y = x + val ε: a width, as 0 ≤ y ≤ x + 1, with x ≤ y and res y = res x + ε > res x (HyperfiniteLengthCategoriesPartII §2.6); every width y satisfies 0 ≤ y ≤ bar (RestrictionSpacesOfStationsPartV §2.9), so field (4) applies to it. 3.12(d) with i = vy(p, x, y, 1), r = snip(p, y, x), a = lunar(p, x, a)(b), b = lunar(p, y, a)(b) and 3.15(c) gives dim Y − rank ≤ dim Vy(y, p) − dim Vy(x, p) = B·unit·ε (RestrictionSpacesOfStationsPartII §1.4, field (4)), a contradiction.
- (b) (T2) (a), with g the drawing of the pen 1 (2.11), 2.9(a), and 3.12(c) at j = step(p, y), bow(s.a, s.b) differing from 1 only at chips where s is not lit.

*Needs:* §§1.2, 2.9, 2.11, 3.12 and 3.15; RestrictionSpacesOfStationsPartII 1.1; RestrictionSpacesOfStationsPartII 1.4; RestrictionSpacesOfStationsPartII 2.7; RestrictionSpacesOfStationsPartV 1.5; RestrictionSpacesOfStationsPartV 2.8; RestrictionSpacesOfStationsPartV 2.9; RestrictionSpacesOfStationsPartV 3.10; HyperfiniteLengthCategoriesPartII 1.2; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartIII 3.13.

Locators: OAI26lib Rect/Vessel/Tide.lean (tide) and Rect/Vessel/Inlet.lean (floodArc); proved in the collection's Lean development.

*Status:* (a) T1 given 3.15(c); (b) T2.

**Checks.**
- *The step is exact.* For y = x + val ε with 0 < ε ≤ 1, res y − res x = ε because res∘val is the identity, so dim Vy(y, p) − dim Vy(x, p) = B·unit·ε exactly (field (4) at x and at y); if dim Y − rank = 3·B·unit/2, the choice ε = 1 gives B·unit < 3·B·unit/2 and the contradiction of the route.

### Examples

The vector spaces K, K² with the swap (3.12(g)); the diagonal of ℤ × ℤ as a fibre product (3.12(f)); (ℤ/p²)^m as a classical free bar (3.12(a)); the band (1, 4) at p = 2, which wraps (3.13); the arc over a full period and the empty arc (3.15).

### Dependencies

3.12 needs 2.6, 2.7, 2.8 and 2.9; RestrictionSpacesOfStations §§2.8 and 2.9; RestrictionSpacesOfStationsPartV 1.5, RestrictionSpacesOfStationsPartV 1.6, RestrictionSpacesOfStationsPartV 2.8 and RestrictionSpacesOfStationsPartV 2.9; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartIII 2.4, HyperfiniteLengthCategoriesPartIII 3.9, HyperfiniteLengthCategoriesPartIII 3.12 and HyperfiniteLengthCategoriesPartIII 3.13. Its clauses (d) and (e) need only HyperfiniteLengthCategoriesPartIII 2.4, HyperfiniteLengthCategoriesPartIII 3.12 and HyperfiniteLengthCategoriesPartIII 3.13, and its clauses (f) and (g) Mathlib only. 3.13 needs 2.6, 2.7 and 2.9; RestrictionSpacesOfStations §3.11; RestrictionSpacesOfStationsPartV 1.3, RestrictionSpacesOfStationsPartV 1.4, RestrictionSpacesOfStationsPartV 1.6 and RestrictionSpacesOfStationsPartV 2.9; HyperfiniteLengthCategories 3.7; HyperfiniteLengthCategoriesPartII 1.2 and HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartIII 3.9 and HyperfiniteLengthCategoriesPartIII 3.12. 3.14 needs 1.2, 2.6, 2.7 and 2.8; RestrictionSpacesOfStations §§2.8, 5.17 and 5.18; RestrictionSpacesOfStationsPartII 1.2 and RestrictionSpacesOfStationsPartII 1.4; RestrictionSpacesOfStationsPartV 1.1, RestrictionSpacesOfStationsPartV 1.5 and RestrictionSpacesOfStationsPartV 2.9; HyperfiniteLengthCategoriesPartII 2.6. 3.15 needs 1.2, 2.9, 2.11, 3.13 and 3.14; RestrictionSpacesOfStations §§2.8, 2.9 and 3.11; RestrictionSpacesOfStationsPartII 1.2, RestrictionSpacesOfStationsPartII 1.4 and RestrictionSpacesOfStationsPartII 2.7; RestrictionSpacesOfStationsPartIII §1.3; RestrictionSpacesOfStationsPartV 1.5, RestrictionSpacesOfStationsPartV 1.6, RestrictionSpacesOfStationsPartV 2.8 and RestrictionSpacesOfStationsPartV 2.9. 3.16 needs 1.2, 2.9, 2.11, 3.12 and 3.15; RestrictionSpacesOfStationsPartII 1.1, RestrictionSpacesOfStationsPartII 1.4 and RestrictionSpacesOfStationsPartII 2.7; RestrictionSpacesOfStationsPartV 1.5, RestrictionSpacesOfStationsPartV 2.8, RestrictionSpacesOfStationsPartV 2.9 and RestrictionSpacesOfStationsPartV 3.10; HyperfiniteLengthCategoriesPartII 1.2 and HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartIII 3.13.

## Layer 4: the hot operations

The twenty hot operations of a station: theaters (the hot slot of a slot that is not live being a section stage instead), maps and families of maps drawn from pens, the tray cut out of the double hot slot by a tile, the visa as the permit and the depth as the cost. A hot slot is the theater between two strokes of a berth, the double hot slot the theater between the eighth stroke of the plain berth and the plain berth itself; sails are the maps drawn between them, and carries, uprights and powers are sails whose pens are notes of local families, nibs and ballasts. Launches send the sections into the hulls, trays and pours present a hull as a subquotient of the double hull, the radar is a radial splitting of a hull, and the node is the theater of a joint lattice with its sights and shine. The layer ends by assembling them into the printing stencil(z). In 4.17–4.23, z is a boat with Fair⁰(z); in the clauses (a)–(e) of 4.17–4.22, p is in the menu and s is live.

### 4.17 Hulls and sails

**Statement.**

bowtop(s, a) = U^(2)·B_s(a), stern(s, a) = U^(6)·B_s(a) and baseboard(s) = U^(8)·plain(s), where B_s(a) and plain(s) are the berths of RestrictionSpacesOfStationsPartV §3.10. The double hull is hull₂(s, p) = theater(baseboard(s), plain(s)); the hull is hull(s, p, a) = theater(stern(s, stow a), bowtop(s, stow a)) if s is live and stageY(p, μ_s) otherwise. sail₂(s, t, p, r) and sail(s, t, p, a, b, r) are the renders (2.11(b)), under "s and t are live", of the pen r from hull₂(s, p) to hull₂(t, p), and from hull(s, p, a) to hull(t, p, b), over the lands of their theaters. clipHull(s, t, p, a) = sail(s, t, p, a, a, 1) and clipHull₂(s, t, p) = sail₂(s, t, p, 1). All are legal. Let z satisfy Fair⁰(z), p be in the menu and s be live.

(a) hull₂(s, p) models [baseboard(s), plain(s)]; hull(s, p, a) models [stern(s, stow a), bowtop(s, stow a)], which is [stern(s, a), bowtop(s, a)] for valid a.

(b) For t live: sail₂(s, t, p, r) is a plot with pen r if r sends plain(s) into plain(t); for valid a, b, sail(s, t, p, a, b, r) is a plot with pen r if r sends B_s(a) into B_t(b).

(c) For valid a and slots u ≤ t ≤ s: clipHull(s, s, p, a) = id; clipHull(t, u, p, a)∘clipHull(s, t, p, a) = clipHull(s, u, p, a); clipHull(s, t, p, a) is onto; and clipHull₂(s, t, p) is a plot with pen 1.

Route.
- (a) (T2) 2.6(a): Fl ≤ stern ≤ bowtop, Fl ≤ baseboard, plain(s) ≤ ghost(s) ⊔ O^Λ, and winds fix ghosts (RestrictionSpacesOfStationsPartV §§2.8, 3.10, 3.13 and 3.14).
- (b) (T2) 2.11(b).
- (c) (T1 given (a) and (b)) (b) with the pen 1, as B_s(a) ≤ B_t(a) and t is live (RestrictionSpacesOfStationsPartV §3.10; RestrictionSpacesOfStationsPartII §1.1); 2.9(d) for the identity and the composite; onto by 2.9(b), as bowtop(t, a) = U^(2)·(B_s(a) ⊔ ghost(t)) ≤ bowtop(s, a) ⊔ stern(t, a) (RestrictionSpacesOfStationsPartV §§2.8, 3.10 and 3.14).

*Needs:* §§2.6, 2.9, 2.11 and 3.14; RestrictionSpacesOfStations §1.6; RestrictionSpacesOfStationsPartII 1.1; RestrictionSpacesOfStationsPartII 1.6; RestrictionSpacesOfStationsPartV 2.8; RestrictionSpacesOfStationsPartV 3.10; RestrictionSpacesOfStationsPartV 3.13; RestrictionSpacesOfStationsPartV 3.14; RestrictionSpacesOfStationsPartV 1.5 and RestrictionSpacesOfStationsPartV 3.12 (for the first Check only).

Locators: OAI26lib Rect/Vessel/Hull.lean (bowtop, stern, baseboard, hull₂, hull, model_hull₂, model_hull) and Rect/Vessel/Course.lean (sail₂, sail, clipHull, clipHull₂, plot_sail₂, plot_sail, plot_clipHull, plot_clipHull₂); proved in the collection's Lean development. Comparison: M2 16.1.5 (p. 440) builds the hot slots from rectangles; the library takes each hot slot as a theater between two strokes of a berth.

*Status:* definitions; (a), (b) T2; (c) T1 given (a) and (b).

**Checks.**
- *The sizes of the hulls.* By 2.6(c), val(dim hull₂(s, p)/unit) ≈ vol(baseboard(s), plain(s)) ≈ 2·bar·μ_s and val(dim hull(s, p, a)/unit) ≈ vol(stern(s, a), bowtop(s, a)) ≈ bar·μ_s (RestrictionSpacesOfStationsPartV §§1.5, 2.8 and 3.12): the double hull is twice the hull, as 5.24(a) makes exact.
- *The degenerate clip.* clipHull(s, s, p, a) paints 1 between two copies of one model, so it is the identity by uniqueness (2.9(a)); a clip that is not the identity at t = s would break the composition law at u = t = s.

### 4.18 Carries, uprights and powers

**Statement.**

For local families A at p: carry(s, p, a, b, A) = sail(s, s, p, a, b, poem(s, A)); upright(s, p, a, b, M) = carry(s, p, a, b, vertical(p, M)); rowPower(s, p, a, e) = upright(s, p, a, a, powMat(p, e)); upright₂(s, p, M) = sail₂(s, s, p, nib(M)); carry₂(s, p, A) = sail₂(s, s, p, poem(s, A)). A pen r is *prepaid* at s, Prepaid(s, r), if pen(U^(1))·r sends plain(s) into plain(s). Let z satisfy Fair⁰(z), p be in the menu, s be live and a, b, c be valid.

(a) If Note(s, r, A) and r sends B_s(a) into B_s(b), then carry(s, p, a, b, A) is a plot with pen r between the models of 4.17(a); so, under Visa(s, a, b, A), it is a plot with pen poem(s, A).

(b)
- carry(s, p, a, a, 1) = id;
- under Visa(s, a, b, A) and Visa(s, a, b, A′), carry(s, p, a, b, A + A′) = carry(s, p, a, b, A) + carry(s, p, a, b, A′);
- under Visa(s, b, c, A) and Visa(s, a, b, A′), carry(s, p, a, c, AA′) = carry(s, p, b, c, A)∘carry(s, p, a, b, A′);
- for t ≤ s, under Visa(s, a, b, A), clipHull(s, t, p, b)∘carry(s, p, a, b, A) = carry(t, p, a, b, A)∘clipHull(s, t, p, a);
- carry(s, p, a, a, mask φ)(S) ≤ S for every subobject S and every internal predicate φ on the embeddings at p.

(c) For OK M, nib(M) sends B_t(c) into itself for every slot t and mode c, and upright(s, p, a, a, M) and upright₂(s, p, M) are plots with pen nib(M); rowPower(s, p, a, e) is a plot with pen p^e.

(d) carry₂(s, p, 1) = id; under Visa(s, canon, canon, A) and Visa(s, canon, canon, A′), carry₂(s, p, A + A′) = carry₂(s, p, A) + carry₂(s, p, A′) and carry₂(s, p, AA′) = carry₂(s, p, A)∘carry₂(s, p, A′); for t ≤ s, under Visa(s, canon, canon, A), clipHull₂(s, t, p)∘carry₂(s, p, A) = carry₂(t, p, A)∘clipHull₂(s, t, p); carry₂(s, p, mask φ)(S) ≤ S for every subobject S; and carry₂(s, p, vertical(p, M)) = upright₂(s, p, M) for OK M.

(e) If r sends B_s(a) into B_s(b), then Prepaid(s, r).

Route (T2).
- (a) poem(s, A) is a note of A; two notes differ by a pen sending every land into ghost(s) ≤ B_s(b), stern(s, b) (RestrictionSpacesOfStationsPartV §§3.14 and 3.16); 4.17(b), 2.9(d).
- (b) Notes of sums and products (RestrictionSpacesOfStationsPartV §3.16); prune(the place flag of φ) is a note of mask(φ), and 2.9(c).
- (c) nib(M) sends the power lattice of the room, at every chip, into itself (RestrictionSpacesOfStationsPartV §2.8, its lattice clause), so nib(M) keeps B_t(c); nib(M) is a note of vertical(p, M) (RestrictionSpacesOfStationsPartV §3.16); nib(powMat(p, e)) = pen(p^e) (RestrictionSpacesOfStationsPartV §2.8).
- (d) As (a)–(c), with 4.17(b) for sail₂ and the berth plain(s).
- (e) A twist by p^(−shift a), one stroke inward (RestrictionSpacesOfStationsPartV §§3.10 and 3.14).

*Needs:* §§2.9 and 4.17; RestrictionSpacesOfStationsPartII 1.2; RestrictionSpacesOfStationsPartII 1.6; RestrictionSpacesOfStationsPartII 2.7; RestrictionSpacesOfStationsPartV 2.8; RestrictionSpacesOfStationsPartV 2.9; RestrictionSpacesOfStationsPartV 3.10; RestrictionSpacesOfStationsPartV 3.14; RestrictionSpacesOfStationsPartV 3.16.

Locators: OAI26lib Rect/Vessel/Carry.lean (carry, cruise_note, cruise_visa, cruise_poem, cruise_one, carry_one, carry_add, carry_mul, clipHull_carry, upright, rowPower, upright₂, nib_berth, cruise_upright₂, cruise_upright, cruise_power), Rect/Vessel/Curtain.lean (note_mask, carry_mask), Rect/Mail/Prepaid.lean (Prepaid, Prepaid.base, prepaid) and Rect/Mail/Double.lean (carry₂, twin_note, twin_visa, twin_poem, carry₂_one, carry₂_add, carry₂_mul, clipHull_carry₂, carry₂_mask, carry₂_ver); proved in the collection's Lean development.

*Status:* definitions; (a)–(e) T2.

**Checks.**
- *The order of a product.* carry(s, p, a, c, AA′) applies A′ first, from mode a to b, and then A, from b to c: the composite of the plots has pen poem(s, A)·poem(s, A′), the order of 2.9(a).
- *Powers at e = 0.* powMat(p, 0) = 1 and p⁰ = 1, so rowPower(s, p, a, 0) = carry(s, p, a, a, 1) = id, the pen 1 of (c).

### 4.19 Launches

**Statement.**

launch₂(s, p, x) = render(Φ; stage₂(p, x), hull₂(s, p); Fl, O^Λ, baseboard(s), plain(s); 1) and launch(s, p, x) = render(Φ; stageY(p, x), hull(s, p, canon); tailstock, stock, stern(s, canon), bowtop(s, canon); 1), with Φ the proposition "s is live and 0 ≤ x ≤ bar". Let z satisfy Fair⁰(z), p be in the menu and s be live.

(a) For 0 ≤ x ≤ bar: launch₂(s, p, x) and launch(s, p, x) are plots with pen 1; for t ≤ s, clipHull₂(s, t, p)∘launch₂(s, p, x) = launch₂(t, p, x) and clipHull(s, t, p, canon)∘launch(s, p, x) = launch(t, p, x); and Pass(x, y, M) gives launch₂(s, p, y)∘vy₂(p, x, y, M) = upright₂(s, p, M)∘launch₂(s, p, x) and launch(s, p, y)∘vy(p, x, y, M) = upright(s, p, canon, canon, M)∘launch(s, p, x).

(b) For a width x with s.t·log p ≲ x, launch(s, p, x)∘lunar(p, x, s.a)(s.b) is onto, hence so is launch(s, p, x); launch₂(s, p, x) is onto for wide x.

(c) For a width x, red₂(p, zone of ker ev(s, x)) ≤ zone of ker launch₂(s, p, x).

Route.
- (a) (T2) 2.11(b), 3.15(a), 4.18(c) and 2.9(d).
- (b) (T2) 3.16(b) with L = plain(s): the chips where s is not lit lie in ghost(s) (RestrictionSpacesOfStationsPartV §3.10); for res x < res y and Digits(p, j, y), the exchange of a power of p against a roll on a berth (RestrictionSpacesOfStationsPartV §3.14) at h = (y − s.t·log p)/s.b; launch₂ by 3.12(c) from 3.14(a).
- (c) (T1 given (a)) ker launch₂(s, p, x) marks baseboard(s) (2.9(a)), so its zone is red₂(p, v(x)) ⊓ hot(baseboard(s)) (2.7(b)); reductions are monotone (RestrictionSpacesOfStations §5.18), so red₂(p, zone of ker ev(s, x)) ≤ red₂(p, v(x)); field (19) and 1.2(b) give red₂(p, zone of ker ev(s, x)) ≤ hot(ghost(s) ⊔ Fl) ≤ hot(baseboard(s)), with ghost(s) ⊔ Fl ≤ baseboard(s) (RestrictionSpacesOfStationsPartV §3.14; 4.17(a)).

*Needs:* §§1.2, 2.7, 2.9, 2.11, 3.12, 3.14, 3.15, 3.16, 4.17 and 4.18; RestrictionSpacesOfStations §5.18; RestrictionSpacesOfStationsPartII 1.1; RestrictionSpacesOfStationsPartII 1.2; RestrictionSpacesOfStationsPartII 1.4; RestrictionSpacesOfStationsPartII 2.7; RestrictionSpacesOfStationsPartV 3.10; RestrictionSpacesOfStationsPartV 3.14.

Locators: OAI26lib Rect/Vessel/Port.lean (fits_sea, launch₂, launch, plot_launch₂, plot_launch, clip_launch₂, clip_launch, plot_iy₂, plot_iy, launch_iy₂, launch_iy), Rect/Vessel/Wide.lean (extra_plain, launch_arc, launch_full, launch₂_full) and Rect/Mail/Light.lean (launch₂_kernel); proved in the collection's Lean development.

*Status:* definitions; (a), (b) T2; (c) T1 given (a).

**Checks.**
- *Off the live slots.* For s not live, Φ fails and launch₂(s, p, x) and launch(s, p, x) are the zero maps (2.11(b)); (a)–(c) are stated for live s only.

### 4.20 Trays and pours

**Statement.**

Let ϖ = z.q be the marked prime. rewind(p, q, a) = twist(a, q) if p = ϖ and a otherwise; it undoes unwind (RestrictionSpacesOfStationsPartII §3.12). winch(q) = ϖ^q, a jib, with winch(q)·B_s(a) = B_s(rewind(p, q, a)) (RestrictionSpacesOfStationsPartV §§2.8 and 3.10). The winch is *safe* at (s, p, q, a) if baseboard(s) ≤ winch(q)·stern(s, a), U^(4)·plain(s) ≤ winch(q)·bowtop(s, a) and winch(q)·bowtop(s, a) ≤ plain(s). The tray is basket(s, p, q, a) = tile(hull₂(s, p), winch(q)·bowtop(s, stow a)); the pour is drain(s, p, q, a) = render(Φ; sub(hull₂(s, p), basket(s, p, q, a)), hull(s, p, a); baseboard(s), winch(q)·bowtop(s, stow a), stern(s, stow a), bowtop(s, stow a); pen(winch(q)⁻¹)), with Φ the proposition "s is live, baseboard(s) ≤ winch(q)·bowtop(s, stow a) and winch(q)·bowtop(s, stow a) ≤ plain(s)". Both are legal. Let z satisfy Fair⁰(z), p be in the menu, s be live and Seat q, and put c(p) = res(fare(ϖ, q)·ν_s) if p = ϖ and c(p) = 0 otherwise.

(a) The winch is safe at (s, p, q, a) for every light mode a; for valid a, vol(baseboard(s), winch(q)·bowtop(s, a)) ≈ val(3B/2·res μ_s + dep(s, p, a) − c(p)).

(b) rollIm(obj hull₂(s, p), B) ≤ basket(s, p, q, a); for valid a, basket(s, p, q, a) marks winch(q)·bowtop(s, a) and dim basket(s, p, q, a)/unit = 3B/2·res μ_s + dep(s, p, a) − c(p); and basket(s, p, q, unwind(p, q, canon)) = rollIm(obj hull₂(s, p), B/2).

(c) For every mode a, drain(s, p, q, a) is a plot with pen winch(q)⁻¹ over [baseboard(s), winch(q)·bowtop(s, stow a)] → [stern(s, stow a), bowtop(s, stow a)], is onto, and has kernel rollIm(basket(s, p, q, a), B); for valid a these intervals are [baseboard(s), winch(q)·bowtop(s, a)] and [stern(s, a), bowtop(s, a)].

(d) For valid a, b, the following pairs satisfy Mounts (RestrictionSpacesOfStationsPartII §3.12) with the pours at the modes shown:
- (id, carry(s, p, a, b, 1)), from drain(s, p, q, a) to drain(s, p, q, b), under Visa(s, a, b, 1);
- (upright₂(s, p, A), upright(s, p, a, b, A)), likewise, for OK A under Visa(s, a, b, vertical(p, A));
- (clipHull₂(s, t, p), clipHull(s, t, p, a)), from drain(s, p, q, a) to drain(t, p, q, a), for t ≤ s;
- (upright₂(s, p, powMat(ϖ, q′ − q)), id), from drain(s, p, q, a) to drain(s, p, q′, a), for Seat q′ with q ≤ q′;
- (upright₂(s, p, powMat(ϖ, q))∘launch₂(s, p, x), launch(s, p, x)), from proj(x, p) to drain(s, p, q, canon), the subobjects being film(x, p) and basket(s, p, q, canon), for 0 ≤ x ≤ bar;
- (carry₂(s, p, A), carry(s, p, a, b, A)), from drain(s, p, q, a) to drain(s, p, q, b), under Visa(s, canon, canon, A) and Visa(s, a, b, A).

The first five pairs are the clauses (8), (12), (11), (14) and (13) of the tray page (5.26); the sixth is clause (7) of the air page (5.28(c)).

Route (T2).
- (a) rewind keeps modes light; strokes inward (RestrictionSpacesOfStationsPartV §3.14); the volume from the debts of winds, the gusts of 8 and 2 beats on berths, and drag(s, p, rewind(p, q, a)) ≈ dep(s, p, a) − c(p) (RestrictionSpacesOfStationsPartV §§3.12 and 3.13).
- (b) 2.7(b), 2.7(c) and 2.8(b) on hull₂(s, p), and (a); rollIm(obj hull₂(s, p), B/2) marks U^(2)·plain(s) = winch(q)·bowtop(s, unwind(p, q, canon)).
- (c) stow a is light (RestrictionSpacesOfStationsPartV §3.13), so by (a) the winch is safe at (s, p, q, stow a) and baseboard(s) ≤ winch(q)·stern(s, stow a) ≤ winch(q)·bowtop(s, stow a) ≤ plain(s): the condition Φ holds, basket(s, p, q, a) marks winch(q)·bowtop(s, stow a) and sub(hull₂(s, p), basket(s, p, q, a)) models [baseboard(s), winch(q)·bowtop(s, stow a)] (2.7(b), (c)), and hull(s, p, a) models [stern(s, stow a), bowtop(s, stow a)] (4.17(a)). Then 2.11(b) for the plot, 2.9(b) for onto and 2.8(b) for the kernel; stow a = a for valid a.
- (d) If f paints r into hull₂(s, p), S marks K with r sending K into winch(q)·bowtop(s, a), π paints r₂, g is a plot with pen r₁ and winch(q)⁻¹·r = r₁·r₂, then Mounts(f, g, π, drain(s, p, q, a)): 2.9(a) for f(S) ≤ basket(s, p, q, a) and for the square.

*Needs:* §§2.7, 2.8, 2.9, 2.11, 4.17, 4.18 and 4.19; §5.24 (for the two Checks only); RestrictionSpacesOfStations §§1.7 and 2.8; RestrictionSpacesOfStationsPartII 1.2; RestrictionSpacesOfStationsPartII 1.4; RestrictionSpacesOfStationsPartII 1.6; RestrictionSpacesOfStationsPartII 3.12; RestrictionSpacesOfStationsPartV 1.5; RestrictionSpacesOfStationsPartV 2.8; RestrictionSpacesOfStationsPartV 3.10; RestrictionSpacesOfStationsPartV 3.12; RestrictionSpacesOfStationsPartV 3.13; RestrictionSpacesOfStationsPartV 3.14; RestrictionSpacesOfStationsPartV 3.16.

Locators: OAI26lib Rect/Vessel/Hoist.lean (rewind, winch, and the structure Hoist, which says that the winch is safe), Rect/Vessel/Basket.lean (basket, drain), Rect/Vessel/Lift.lean and Rect/Mail/Double.lean (carry_drain); proved in the collection's Lean development. Comparison: M2 16.1.6 (p. 440) specialises evaluation through a sufficiently tall rectangle; the library presents the single-bar slot inside one double-bar slot.

*Status:* definitions; (a)–(d) T2.

**Checks.**
- *The tray at the unwound mode.* At a = unwind(p, q, canon), (b) gives dim basket/unit = 3B/2·res μ_s + dep(s, p, unwind(p, q, canon)) − c(p). If p ≠ ϖ, unwind(p, q, canon) = canon and dep(s, p, canon) = 0 = c(p); if p = ϖ, unwind(p, q, canon) = twist(canon, −q) and dep(s, p, twist(canon, −q)) = 0 − res(fare(ϖ, −q)·ν_s) = res(fare(ϖ, q)·ν_s) = c(p) (RestrictionSpacesOfStationsPartV §3.13, load(q) being d-moderate under Seat q). Either way dim basket = 3B/2·unit·res μ_s, which is dim rollIm(obj hull₂(s, p), B/2) = (2B − B/2)·unit·res μ_s for the free bar of 5.24(a): the last clause of (b) agrees with its dimension formula.
- *The pour loses one bar.* By (c) and rank–nullity, dim hull(s, p, a) = dim basket − dim rollIm(basket, B). For a = unwind(p, q, canon), valid under Seat q, the tray is rollIm(obj hull₂(s, p), B/2) by (b), and its roll image at time B is rollIm(obj hull₂(s, p), 3B/2), rolls composing additively at nonnegative times (RestrictionSpacesOfStations §2.8); with m = unit·res μ_s and the free bar of 5.24(a), this is (2B − B/2)·m − (2B − 3B/2)·m = 3B/2·m − B/2·m = B·m, the dimension of the hull in 5.24(a), for p = ϖ and p ≠ ϖ alike. At a = canon and p = ϖ the tray has dimension (3B/2·res μ_s − c(p))·unit by (b), so both terms there move by c(p)·unit and only their difference stays B·m.

### 4.21 The radar

**Statement.**

radar(s, p, a) is the family of radial views x ↦ sail(s, s, p, a, a, bow(s.a, x)) of hull(s, p, a); it is legal. Let z satisfy Fair⁰(z), p be in the menu, s be live and a be valid.

(a) Rainbow(hull(s, p, a), stern(s, a), bowtop(s, a), b ↦ (y ↦ sail(s, s, p, a, a, bow(b, y))), bar·s.t, s.a, s.b); so radar(s, p, a) is a radial view on [s.a, s.b], and rank slice(radar(s, p, a), x, y) = B·unit·res μ_s(x, y) on every cell (x, y) of s, μ_s(x, y) = s.t·log(y/x) being the fine length on the cell (RestrictionSpacesOfStations §1.6(c)).

(b) For t ≤ s, clipHull(s, t, p, a)∘radar(s, p, a)(x) = radar(t, p, a)(x)∘clipHull(s, t, p, a); for valid b, under Visa(s, a, b, A), radar(s, p, b)(x)∘carry(s, p, a, b, A) = carry(s, p, a, b, A)∘radar(s, p, a)(x).

Route (T2).
- (a) The density is ≈ bar·s.t on the fog of s and the volume ≈ bar·μ_s (RestrictionSpacesOfStationsPartV §§1.5, 3.10 and 3.12); 3.13.
- (b) bow(s.a, x) − bow(t.a, x) sends every land into ghost(t) (RestrictionSpacesOfStationsPartV §§2.9 and 3.10); bows commute with poems (RestrictionSpacesOfStationsPartV §2.9); 2.9(d).

*Needs:* §§2.9, 3.13, 4.17 and 4.18; §5.24 (for the first Check only); RestrictionSpacesOfStations §§1.6 and 3.11; RestrictionSpacesOfStationsPartV 1.5; RestrictionSpacesOfStationsPartV 2.9; RestrictionSpacesOfStationsPartV 3.10; RestrictionSpacesOfStationsPartV 3.12; RestrictionSpacesOfStationsPartV 3.16.

Locators: OAI26lib Rect/Vessel/Radar.lean (bow_part, rotor, radar, cruise_rotor, cruise_radar, rotor_rainbow, radar_on, radar_rank, clipHull_radar, radar_carry); proved in the collection's Lean development.

*Status:* definition; (a), (b) T2.

**Checks.**
- *The whole band.* On the cell (s.a, s.b), μ_s(s.a, s.b) = s.t·log(s.b/s.a) = μ_s, so (a) gives rank slice(radar, s.a, s.b) = B·unit·res μ_s = dim hull(s, p, a) (5.24(a)): the slice over the whole band is the identity, as a radial view on [s.a, s.b] requires.
- *Agreement with 3.13(a).* val(rank slice/unit) ≈ val(B·res μ_s(x, y)) ≈ bar·s.t·log(y/x) = κ·log(y/x) with κ = bar·s.t, the density of (a).

### 4.22 The node: glass, sights and shine

**Statement.**

Let Pairing(s, t, p, k) (RestrictionSpacesOfStationsPartII §2.7). rimLens(s, t) = U^(2)·joint(s, t), ovalLens(s, t) = U^(2)·freejoint(s, t) and keelLens(s, t) = U^(6)·joint(s, t) (RestrictionSpacesOfStationsPartV §4.17); glass(s, t, p) = theater(rimLens(s, t), ovalLens(s, t)) and deckPair(s, t, p) = theater(keelLens(s, t), rimLens(s, t)). Say that (s, t) is *paired at p* if Pairing(s, t, p, k) holds for some k. refract(s, t, s′, t′, p, r) renders the pen r from glass(s, t, p) to glass(s′, t′, p), under "(s, t) and (s′, t′) are paired at p". Under "(s, t) is paired at p": sightLo(s, t, p) renders polaris(s, t) from hull(s, p, canon) to glass(s, t, p); sightHi(s, t, p) is minus the render of polaris(t, s) from hull(t, p, canon) to glass(s, t, p), over the lands of the theaters. shrinkGlass is refract of the pen 1. duet(s, t, M, N) is a pen chosen, when one exists, that is a note of M at s and of N at t and sends O^Λ into O^Λ; shine(s, t, p, M, N) = refract(s, t, s, t, p, duet(s, t, M, N)). All are legal. Let z satisfy Fair⁰(z) and Pairing(s, t, p, k).

(a) glass(s, t, p) models [rimLens(s, t), ovalLens(s, t)], and dim glass(s, t, p) = unit·res(s.t·ν_t·log p).

(b) sightLo(s, t, p) and sightHi(s, t, p) are onto; ker sightLo(s, t, p) marks U^(2)·slit(s, t) and ker sightHi(s, t, p) marks U^(2)·slit(t, s).

(c) For slots s′ ≤ s and t′ ≤ t with Pairing(s′, t′, p, k): shrinkGlass∘sightLo(s, t, p) = sightLo(s′, t′, p)∘clipHull(s, s′, p, canon) and shrinkGlass∘sightHi(s, t, p) = sightHi(s′, t′, p)∘clipHull(t, t′, p, canon).

(d) If M, N are OkLocal and Coherent (RestrictionSpacesOfStationsPartII §§1.2 and 3.10) with M_(v, σ) = N_(v, asHigh(v, k, σ)), such a duet exists, shine∘sightLo(s, t, p) = sightLo(s, t, p)∘carry(s, p, canon, canon, M), and shine∘sightHi(s, t, p) = sightHi(s, t, p)∘carry(t, p, canon, canon, N).

(e) Let draw_s and draw_t be the draws of the pen 1 from deckPair(s, t, p) to hull(s, p, canon) and to hull(t, p, canon). Then sightLo(s, t, p)∘draw_s = sightHi(s, t, p)∘draw_t, draw_s is onto, and ker sightHi(s, t, p) ≤ draw_t(ker draw_s).

Route (T2).
- (a) 2.6 and vol(joint, freejoint) ≈ s.t·ν_t·log p (RestrictionSpacesOfStationsPartV §§4.17 and 4.19).
- (b) polaris, the Chinese remainder selector of the split joint (RestrictionSpacesOfStationsPartIV §2.7; RestrictionSpacesOfStationsPartV §§4.18 and 4.19), pulls rimLens back to U^(2)·slit, sends stern into rimLens, and sends bowtop onto ovalLens modulo rimLens; 2.9.
- (c) polaris along band inclusions; 2.9(d).
- (d) One realisation at two shifts (RestrictionSpacesOfStationsPartIV §5.19(c)) at each chip; notes preserve berths (RestrictionSpacesOfStationsPartV §3.16); 2.9(d).
- (e) polaris(s, t) + polaris(t, s) sends joint(s, t), hence rimLens, into itself (RestrictionSpacesOfStationsPartV §§2.8 and 4.18), so the difference of the two composites is 0 (2.9(a)); draw_s onto and the kernels by 2.9(b), with the slit bound of RestrictionSpacesOfStationsPartV §§4.17 and 4.18.

*Needs:* §§2.6, 2.9, 2.11, 4.17 and 4.18; RestrictionSpacesOfStationsPartII 1.2; RestrictionSpacesOfStationsPartII 2.7; RestrictionSpacesOfStationsPartII 3.10; RestrictionSpacesOfStationsPartIV §§2.7 and 5.19; RestrictionSpacesOfStationsPartV 2.8; RestrictionSpacesOfStationsPartV 3.16; RestrictionSpacesOfStationsPartV 4.17; RestrictionSpacesOfStationsPartV 4.18; RestrictionSpacesOfStationsPartV 4.19.

Locators: OAI26lib Rect/Lens/Glass.lean, Rect/Lens/Sight.lean, Rect/Lens/Shrink.lean, Rect/Lens/Joint.lean and Rect/Lens/Shine.lean (rimLens, ovalLens, keelLens, glass, deckPair, refract, sightLo, sightHi, shrinkGlass, duet, shine and their laws); proved in the collection's Lean development. Comparison: M2 Example 16.7 (p. 439); the library's node exists only for bands that differ by a prime power, with the printed node length, which is the lens page of RestrictionSpacesOfStationsPartII §3.15.

*Status:* definitions; (a)–(e) T2.

**Checks.**
- *The length of the node.* For Pairing(s, t, p, k), t.a = p^k·s.a and t.b = p^k·s.b, so ν_t = t.t·(1/t.a − 1/t.b) = p^(−k)·t.t·(1/s.a − 1/s.b) and dim glass = unit·res(s.t·t.t·p^(−k)·(1/s.a − 1/s.b)·log p): for k = 1, p = 2, s.a = 1, s.b = 2 and s.t = t.t = 1 this is unit·res((log 2)/4).

### 4.23 The stencil and the pressed boat

**Statement.**

stencil(z) is the printing of the sheets of z with the seven operations vx, vy, vy₂, ev, br, resX and rad of z and the following twenty fields, each legal:

| Field of the printing | Operation | Section |
| --- | --- | --- |
| Y(s, p, a) | obj hull(s, p, a) | 4.17 |
| ey | launch | 4.19 |
| resY | clipHull | 4.17 |
| radY | radar | 4.21 |
| permit | permits, the internal predicate whose reading at (s, p, a, b, A) is Visa(s, a, b, A) (RestrictionSpacesOfStationsPartV §3.16) | — |
| fly | carry | 4.18 |
| cost(s, p, a) | unit·dep(s, p, a) | — |
| Y₂(s, p) | obj hull₂(s, p) | 4.17 |
| ey₂ | launch₂ | 4.19 |
| ver₂ | upright₂ | 4.18 |
| res₂ | clipHull₂ | 4.17 |
| tray | basket | 4.20 |
| pour | drain | 4.20 |
| Lens(s, t, p) | obj glass(s, t, p) | 4.22 |
| lo | sightLo | 4.22 |
| hi | sightHi | 4.22 |
| focus | shrinkGlass | 4.22 |
| beam | shine | 4.22 |
| cut | snip | 3.15 |
| arc | lunar | 3.15 |

press(z) = hoist(z, stencil(z)). For press(z), Flies(s, p, a, b, A) holds if and only if Visa(s, a, b, A), and the derived operations brY, verY, changeY and powY (RestrictionSpacesOfStationsPartII §2.7) are carry at atPrime(p, ·), upright, carry of 1 and rowPower.

Route (T1). By the definitions of the derived operations (RestrictionSpacesOfStationsPartII §2.7) and of hoisting (1.3).

*Needs:* §§1.3, 3.15, 4.17, 4.18, 4.19, 4.20, 4.21 and 4.22; RestrictionSpacesOfStationsPartII 2.7; RestrictionSpacesOfStationsPartV 3.13; RestrictionSpacesOfStationsPartV 3.16.

Locators: OAI26lib Rect/Install/Casting.lean (stencil, press); proved in the collection's Lean development.

*Status:* definitions; T1.

### Examples

The sizes of the hulls (4.17, 5.24); the tray at the unwound mode (4.20); the node for k = 1, p = 2 and the band (1, 2) (4.22); the stencil's table (4.23).

### Dependencies

4.17 needs 2.6, 2.9, 2.11 and 3.14; RestrictionSpacesOfStations §1.6; RestrictionSpacesOfStationsPartII 1.1 and RestrictionSpacesOfStationsPartII 1.6; RestrictionSpacesOfStationsPartV 2.8, RestrictionSpacesOfStationsPartV 3.10, RestrictionSpacesOfStationsPartV 3.13 and RestrictionSpacesOfStationsPartV 3.14, and its first Check RestrictionSpacesOfStationsPartV 1.5 and RestrictionSpacesOfStationsPartV 3.12. 4.18 needs 2.9 and 4.17; RestrictionSpacesOfStationsPartII 1.2, RestrictionSpacesOfStationsPartII 1.6 and RestrictionSpacesOfStationsPartII 2.7; RestrictionSpacesOfStationsPartV 2.8, RestrictionSpacesOfStationsPartV 2.9, RestrictionSpacesOfStationsPartV 3.10, RestrictionSpacesOfStationsPartV 3.14 and RestrictionSpacesOfStationsPartV 3.16. 4.19 needs 1.2, 2.7, 2.9, 2.11, 3.12, 3.14, 3.15, 3.16, 4.17 and 4.18; RestrictionSpacesOfStations §5.18; RestrictionSpacesOfStationsPartII 1.1, RestrictionSpacesOfStationsPartII 1.2, RestrictionSpacesOfStationsPartII 1.4 and RestrictionSpacesOfStationsPartII 2.7; RestrictionSpacesOfStationsPartV 3.10 and RestrictionSpacesOfStationsPartV 3.14. 4.20 needs 2.7, 2.8, 2.9, 2.11, 4.17, 4.18 and 4.19, and 5.24 for its two Checks; RestrictionSpacesOfStations §§1.7 and 2.8; RestrictionSpacesOfStationsPartII 1.2, RestrictionSpacesOfStationsPartII 1.4, RestrictionSpacesOfStationsPartII 1.6 and RestrictionSpacesOfStationsPartII 3.12; RestrictionSpacesOfStationsPartV 1.5, RestrictionSpacesOfStationsPartV 2.8, RestrictionSpacesOfStationsPartV 3.10, RestrictionSpacesOfStationsPartV 3.12, RestrictionSpacesOfStationsPartV 3.13, RestrictionSpacesOfStationsPartV 3.14 and RestrictionSpacesOfStationsPartV 3.16. 4.21 needs 2.9, 3.13, 4.17 and 4.18, and 5.24 for its first Check; RestrictionSpacesOfStations §§1.6 and 3.11; RestrictionSpacesOfStationsPartV 1.5, RestrictionSpacesOfStationsPartV 2.9, RestrictionSpacesOfStationsPartV 3.10, RestrictionSpacesOfStationsPartV 3.12 and RestrictionSpacesOfStationsPartV 3.16. 4.22 needs 2.6, 2.9, 2.11, 4.17 and 4.18; RestrictionSpacesOfStationsPartII 1.2, RestrictionSpacesOfStationsPartII 2.7 and RestrictionSpacesOfStationsPartII 3.10; RestrictionSpacesOfStationsPartIV §§2.7 and 5.19; RestrictionSpacesOfStationsPartV 2.8, RestrictionSpacesOfStationsPartV 3.16, RestrictionSpacesOfStationsPartV 4.17, RestrictionSpacesOfStationsPartV 4.18 and RestrictionSpacesOfStationsPartV 4.19. 4.23 needs 1.3, 3.15, 4.17, 4.18, 4.19, 4.20, 4.21 and 4.22; RestrictionSpacesOfStationsPartII 2.7; RestrictionSpacesOfStationsPartV 3.13 and RestrictionSpacesOfStationsPartV 3.16.

## Layer 5: the pages hold

The pressed plates press(z) = hoist(z, stencil(z)) carry the section and cold pages of z by 1.3; this layer proves the other seven pages of RestrictionSpacesOfStationsPartII, the gauge law and the air page for them, page by page, each clause from the sections of Layer 4 that give it, and assembles the headline. In 5.24–5.31, z is a boat with Fair⁰(z) (the forms with the plus page take Fair(z)); in 5.24, p is in the menu and s is live.

### 5.24 Free hulls, changes and powers

**Statement.**

Let z satisfy Fair⁰(z), p be in the menu and s be live.

(a) obj hull₂(s, p) is a free bar of length 2B and mass unit·res μ_s; obj hull(s, p, a) is a free bar of length B and mass unit·res μ_s for every mode a.

(b) For valid a, b with Visa(s, a, b, 1): range carry(s, p, a, b, 1) marks bowtop(s, a), and its dimension divided by unit is B·res μ_s − (dep(s, p, b) − dep(s, p, a)).

(c) For valid a, a G-moderate h and e ∈ ℕˢ: if h·s.b ≲ fare(p, e) − s.t·log p·flag(a), then range rowPower(s, p, a, e) ≤ rollIm(obj hull(s, p, a), res h); if fare(p, e) + s.t·log p·flag(a) ≲ h·s.a, then rollIm(obj hull(s, p, a), res h) ≤ range rowPower(s, p, a, e).

(d) For valid a and e, f ∈ ℕˢ: range rowPower(s, p, a, e) = ⊤ if fare(p, e) ≈ 0; rowPower(s, p, a, e + f) = rowPower(s, p, a, e)∘rowPower(s, p, a, f); and fare(p, e) ≲ fare(p, f) gives range rowPower(s, p, a, f) ≤ range rowPower(s, p, a, e).

Route.
- (a) (T2) 3.12(a) with vol(baseboard(s), plain(s)) ≈ 2·bar·μ_s and vol(stern(s, a), bowtop(s, a)) ≈ bar·μ_s (RestrictionSpacesOfStationsPartV §§1.5, 2.8 and 3.12), and B·res μ = res(bar·μ) (HyperfiniteLengthCategoriesPartII §2.6).
- (b) (T2) 2.9(b), stern(s, b) ≤ bowtop(s, a), vol(bowtop(s, a), bowtop(s, b)) = drag(b) − drag(a) and drag ≈ dep (RestrictionSpacesOfStationsPartV §§3.13 and 3.14); 2.7(c).
- (c) (T1 given 2.8(b), 2.9(b) and 4.18(c)) range rowPower(s, p, a, e) marks stern ⊔ p^e·bowtop (2.9(b), 4.18(c)) and, for a pulse d playing res h, rollIm(obj hull(s, p, a), res h) marks stern ⊔ U^d·bowtop (2.8(b)). First claim: if res h ≤ 0 the roll image is ⊤ (RestrictionSpacesOfStations §2.8); otherwise RestrictionSpacesOfStationsPartV §3.14 gives d with p^e·B_s(a) ≤ U^d·B_s(a), the same holds after U^(2) (RestrictionSpacesOfStationsPartV §2.8), and 2.7(a). Second claim: RestrictionSpacesOfStationsPartV §3.14 gives d with the reverse inclusion; 2.7(a).
- (d) (T2) If fare(p, e) ≈ 0, then load(e) ≈ 0 and U^(4)·berth ≤ p^e·berth (RestrictionSpacesOfStationsPartV §3.14); so the leakage of ⊤ against the range is ≈ the debt of p^e ≈ fare(p, e)·ν_s ≈ 0 (2.7(c); RestrictionSpacesOfStationsPartV §3.12). Additivity from plots and the additivity of ballasts (2.9(d), 4.18(c); RestrictionSpacesOfStationsPartV §2.8). For fare(p, e) ≲ fare(p, f): if e ≤ f, ballasts are antitone and marks compare; otherwise e = f + g with fare(p, g) ≈ 0, so rowPower(e) = rowPower(f)∘rowPower(g) and the two ranges coincide.

*Needs:* §§2.7, 2.8, 2.9, 3.12, 4.17 and 4.18; §2.6 (for the third Check only); RestrictionSpacesOfStations §2.8; RestrictionSpacesOfStationsPartII 1.2; RestrictionSpacesOfStationsPartII 1.6; RestrictionSpacesOfStationsPartV 1.5; RestrictionSpacesOfStationsPartV 2.8; RestrictionSpacesOfStationsPartV 3.12; RestrictionSpacesOfStationsPartV 3.13; RestrictionSpacesOfStationsPartV 3.14; HyperfiniteLengthCategoriesPartII 2.6.

Locators: OAI26lib Rect/Vessel/Hold.lean, Rect/Vessel/Wake.lean and Rect/Lens/Spark.lean; proved in the collection's Lean development.

*Status:* (a), (b), (d) T2; (c) T1 given 2.8(b), 2.9(b) and 4.18(c).

**Checks.**
- *The identity change.* At a = b, carry(s, p, a, a, 1) = id (4.18(b)), its range ⊤ marks bowtop(s, a), and (b) gives the dimension B·res μ_s − 0 = B·res μ_s, the dimension of the hull in (a) divided by unit.
- *Powers at e = 0.* fare(p, 0) = 0, so (d) gives range rowPower(s, p, a, 0) = ⊤, as rowPower(s, p, a, 0) = id (4.18(c)).
- *Masses against volumes.* In (a), val(dim hull(s, p, a)/unit) = val(B·res μ_s) ≈ bar·μ_s, the volume of [stern(s, a), bowtop(s, a)] that 2.6(c) gives; for the double hull, 2B·res μ_s against 2·bar·μ_s.

### 5.25 The flight page and the hot page

**Statement.** Let z satisfy Fair⁰(z). FlightPage(press z) and HotPage(press z) hold (RestrictionSpacesOfStationsPartII §§3.10 and 3.11).

Route (T2), by clauses:

| Clause | Given by |
| --- | --- |
| FlightPage, each clause | the matching law of Visa (RestrictionSpacesOfStationsPartV §3.16), through 4.23 |
| HotPage (1) | 5.24(a) |
| HotPage (2)–(6) | 4.17(c) and 4.19(a), clipHull being onto for every valid mode |
| HotPage (7), (9) | 4.21(a) |
| HotPage (8) | 4.21(b) |
| HotPage (10) | 4.19(b) |
| HotPage (11) | 4.19(a) |
| HotPage (12)–(17) | 4.18(b) and 4.21(b) |
| HotPage (18) | 4.17 and 3.14 |
| HotPage (19)–(20) | 5.24(c) |
| HotPage (21)–(22) | dep(s, p, canon) = 0 and dep(s, p, twist(a, e)) = dep(s, p, a) − res(fare(p, e)·ν_s) (RestrictionSpacesOfStationsPartV §3.13), times unit |
| HotPage (23) | 5.24(b), times unit > 0 |

*Needs:* §§1.2, 3.14, 4.17, 4.18, 4.19, 4.21, 4.23 and 5.24; RestrictionSpacesOfStationsPartII 3.10; RestrictionSpacesOfStationsPartII 3.11; RestrictionSpacesOfStationsPartV 3.13; RestrictionSpacesOfStationsPartV 3.16.

Locators: OAI26lib Rect/Install/Flight.lean (flights, heat); proved in the collection's Lean development.

*Status:* T2.

### 5.26 The tray page

**Statement.** Let z satisfy Fair⁰(z). TrayPage(press z) holds (RestrictionSpacesOfStationsPartII §3.12).

Route (T2), by clauses:

| Clause | Given by |
| --- | --- |
| (1) | 5.24(a) |
| (2) | onto by 4.19(b); the kernel by the argument below |
| (3)–(6) | 4.20(b) and (c) |
| (7) | 4.20(b), times unit |
| (8), (11)–(14) | 4.20(d) |
| (9), (10) | 4.19(a) |

The kernel of clause (2): ≥ by 4.19(c), with equal dimensions. For wide x, ev(s, x) is onto (RestrictionSpacesOfStationsPartIII §1.5(a), as μ_s < floorWide ≤ x, RestrictionSpacesOfStationsPartII §1.1), so dim ker ev(s, x) = dim V(x) − dim X(s) = unit·(res x − res μ_s) (RestrictionSpacesOfStationsPartII §3.8, its clause (2); RestrictionSpacesOfStationsPartIII §1.5(d)); reduction multiplies it by 2B (RestrictionSpacesOfStations §5.18); and dim ker launch₂(s, p, x) = dim V₂(x, p) − dim obj hull₂(s, p) = 2B·unit·(res x − res μ_s) (RestrictionSpacesOfStationsPartIII §1.3(d); 5.24(a)); a zone inside another of no smaller dimension equals it (HyperfiniteLengthCategoriesPartIII §2.7).

*Needs:* §§1.2, 4.19, 4.20, 4.23 and 5.24; RestrictionSpacesOfStations §5.18; RestrictionSpacesOfStationsPartII 1.1; RestrictionSpacesOfStationsPartII 1.4; RestrictionSpacesOfStationsPartII 3.8; RestrictionSpacesOfStationsPartII 3.12; RestrictionSpacesOfStationsPartIII §§1.3 and 1.5; HyperfiniteLengthCategoriesPartIII 2.7.

Locators: OAI26lib Rect/Install/Trays.lean (trays) and Rect/Mail/Light.lean (launch₂_kernel); proved in the collection's Lean development.

*Status:* T2.

**Checks.**
- *The two kernels have one dimension.* For wide x, 2B·dim ker ev(s, x) = 2B·unit·(res x − res μ_s) = 2B·unit·res x − 2B·unit·res μ_s = dim V₂(x, p) − dim obj hull₂(s, p), V₂(x, p) being free of length 2B with mass unit·res x (RestrictionSpacesOfStationsPartII §1.4, field (4)) and hull₂ of mass unit·res μ_s (5.24(a)).

### 5.27 Levels and the digit page

**Statement.**

Let z satisfy Fair⁰(z). For 0 ≤ x ≤ bar: levelSlot(s, p, x, j, t) = launch(s, p, x)⁻¹(range rowPower(s, p, canon, j) ⊔ rollIm(obj hull(s, p, canon), t)) and levelArc(s, p, x, y, t) = (lunar(p, y, s.a)(s.b)∘snip(p, x, y))⁻¹(rollIm(Vy(y, p), t)), subobjects of Vy(x, p).

(a) If Digits(p, j, y) (which includes that p is in the menu) and d plays t, then levelArc(s, p, x, y, t) marks bow(s.a, s.b)^*(raise(grid(j, d, O^Λ))). For s live and p in the menu, levelSlot(s, p, x, j, t) marks U^(2)·grid(j, d, plain(s)), and, under Digits(p, j, y), levelArc(s, p, x, y, t) ≤ levelSlot(s, p, x, j, t).

(b) For s live, Digits(p, j, y), a G-moderate h and y + h·s.b ≲ s.t·log p: levelSlot(s, p, x, j, res h) = levelArc(s, p, x, y, res h).

(c) For s live, p in the menu, 0 ≤ y ≤ bar, a G-moderate h and s.t·log p + h·s.b ≲ y: levelArc(s, p, x, y, res h) ≤ launch(s, p, x)⁻¹(rollIm(obj hull(s, p, canon), res h)).

(d) DigitPage(press z) holds (RestrictionSpacesOfStationsPartII §3.14).

Route (T2).
- (a) Preimages of marks (2.9(a), 3.15(b), 4.19(a)); the join of the marks of 5.24(c) (2.7(c)); a comparison of lands (RestrictionSpacesOfStationsPartV §3.15).
- (b) ≥ by (a); ≤: for res h > 0, a pulse d playing res h with fare(p, j) + height·pitch ≤ ask(p, s) at lit chips (RestrictionSpacesOfStationsPartV §3.14), then RestrictionSpacesOfStationsPartV §3.15, ⊤ marking stock (3.14(c)); for res h ≤ 0 both sides are ⊤.
- (c) (a) and 5.24(c) at e = step(p, y).
- (d) By clauses: (1)–(10) from 3.15(c), with 3.13(b), (c) for (3) and (4); (11) from 4.19(b); (12) from (b); (13) from (c).

*Needs:* §§2.7, 2.9, 3.13, 3.14, 3.15, 4.17, 4.19, 4.23 and 5.24; RestrictionSpacesOfStations §2.8; RestrictionSpacesOfStationsPartII 1.2; RestrictionSpacesOfStationsPartII 3.14; RestrictionSpacesOfStationsPartV 1.5; RestrictionSpacesOfStationsPartV 2.9; RestrictionSpacesOfStationsPartV 3.10; RestrictionSpacesOfStationsPartV 3.14; RestrictionSpacesOfStationsPartV 3.15.

Locators: OAI26lib Rect/Vessel/WakeDigit.lean (levelSlot, levelArc, marks_levelArc, marks_levelSlot, level_le, level_eq, level_slot) and Rect/Install/Digits.lean (digits); proved in the collection's Lean development.

*Status:* definitions; (a)–(d) T2.

**Checks.**
- *Nonpositive times.* For res h ≤ 0, rollIm(Vy(y, p), res h) = ⊤ and rollIm(obj hull(s, p, canon), res h) = ⊤, so levelArc and levelSlot are both ⊤ and (b) and (c) hold trivially; this is the case the route of (b) sets aside.

### 5.28 Masks, the air and edges

**Statement.**

Let z satisfy Fair⁰(z). In (a), let p be in the menu, s be live, Seat q, a, b valid, x, y widths and CheapB A, and let Ψ(x, y) be the image under launch₂(s, p, x) × launch₂(s, p, y) of the hull of red₂(p, MM(s, x, y, A)) in V₂(x, p) × V₂(y, p).

(a) Under Visa(s, a, b, atPrime(p, A)), the image under drain(s, p, q, a) × drain(s, p, q, b) of the preimage of Ψ(x, y) under the inclusions of the trays lies in the graph of carry(s, p, a, b, atPrime(p, A)). Under Visa(s, canon, canon, atPrime(p, A)), Ψ(x, y) lies in the graph of carry₂(s, p, atPrime(p, A)).

(b) Let s be a plus slot, not assumed live, p in the menu, x = s.t·log p, 0 ≤ y ≤ x, 0 ≤ h ≤ bar and res(y + h·s.b) < res x. Then onMiddle(p, ker ev(s, x)) ≤ levelArc(s, p, x, y, res h) (RestrictionSpacesOfStationsPartII §5.19).

(c) With the air fly₂ = carry₂ of press(z), MaskPage(press z), AirPage(carry₂) and EdgePage(press z) hold.

Route (T2).
- (a) Field (20) with the note poem(s, atPrime(p, A)), which is prepaid (4.18(e)): a tint modulo U^(7)·plain(s), the pull of baseboard(s) by one stroke; launch₂ paints 1 (4.19(a)); winch(q)⁻¹ sends U^(7)·plain(s) into stern(s, b) (RestrictionSpacesOfStationsPartV §3.14); 2.9(a). For carry₂, field (20) at e = 0.
- (b) For a plus slot too, pitch < s.b at lit chips and Fl ≤ baseboard(s) (from s.t ≤ loft and s.b ≤ slotCap). Field (19) puts the colours of the reduced kernel in ghost(s) ⊔ Fl ≤ U^(2)·grid(step(p, y), pulse(h), plain(s)), whose meet with stock lies in the land of 5.27(a) (RestrictionSpacesOfStationsPartV §§3.10, 3.14 and 3.15: fare + height·pitch ≤ ask on lit chips, as res(y + h·s.b) < res x and pitch < s.b); 5.27(a).
- (c) By clauses:

  | Clause | Given by |
  | --- | --- |
  | MaskPage | (a) |
  | AirPage (1) | (b) |
  | AirPage (2)–(6), (8) | 4.18(d) |
  | AirPage (7) | 4.20(d) |
  | AirPage (9) | (a) |
  | EdgePage | at q = 0, 4.20(d) for (carry₂, carry) carries drips (RestrictionSpacesOfStationsPartII §5.20); carry₂ keeps ker res₂ (4.18(d)) |

*Needs:* §§1.2, 2.9, 3.15, 4.18, 4.19, 4.20, 4.23 and 5.27; RestrictionSpacesOfStations §5.18; RestrictionSpacesOfStationsPartII 1.1; RestrictionSpacesOfStationsPartII 1.2; RestrictionSpacesOfStationsPartII 1.4; RestrictionSpacesOfStationsPartII 3.12; RestrictionSpacesOfStationsPartII 3.13; RestrictionSpacesOfStationsPartII 5.19; RestrictionSpacesOfStationsPartII 5.20; RestrictionSpacesOfStationsPartV 3.10; RestrictionSpacesOfStationsPartV 3.14; RestrictionSpacesOfStationsPartV 3.15; RestrictionSpacesOfStationsPartV 3.16.

Locators: OAI26lib Rect/Mail/Spill.lean (spill_graph, spill_graph₂), Rect/Mail/Light.lean (aux) and Rect/Install/Masks.lean (masks, air, wind, edges); proved in the collection's Lean development.

*Status:* (a)–(c) T2.

### 5.29 The lens page

**Statement.** Let z satisfy Fair⁰(z). LensPage(press z) holds (RestrictionSpacesOfStationsPartII §3.15).

Route (T2), by clauses:

| Clause | Given by |
| --- | --- |
| (1)–(2) | 4.22(b) |
| (3) | 4.22(a) |
| (4) | launch(s, p, x) = draw_s∘c and launch(t, p, x) = draw_t∘c for the draw c of the pen 1 from stageY(p, x) to deckPair(s, t, p) (2.11, 2.9(d)), and 4.22(e) |
| (5) | for (s.t + t.t)·log p ≲ x, c∘lunar(p, x, s.a)(s.b) is onto by 3.16(b) on the joint lattice (RestrictionSpacesOfStationsPartV §§4.17 and 4.19), then 3.12(e) with 4.22(e) |
| (6), (7), (10) | the pulses below |
| (8), (9) | RestrictionSpacesOfStationsPartV §4.19, the marks of ker sightHi and of the powers, then approximate antitonicity (4.22(b), 5.24(c) and (d)) |
| (11) | 4.22(c) |
| (12) | 4.22(d) |

For (6), (7) and (10), put h₊ = (t.t + s.t)·log p/t.a, h₋ = (t.t − s.t)·log p/t.b and h_w = (t.t − (s.t − w.t))·log p/t.b, all G-moderate. For h₋ and h_w with nonpositive residue the roll image is ⊤. Otherwise choose pulses playing res h₊, res h₋ and res h_w whose height·pitch at the chips lit for t is respectively ≥ ask(p, s) + ask(p, t), ≤ ask(p, t) − ask(p, s) and ≤ ask(p, t) + ask(p, w) − ask(p, s) (RestrictionSpacesOfStationsPartV §3.14, at t). Compare the marks of ker sightLo and of the roll images (4.22(b), 2.8(b)) by RestrictionSpacesOfStationsPartV §4.19; for (10) also meet with the mark of ker clipHull (2.7(b), 2.9(a), 4.17(c)).

*Needs:* §§2.7, 2.8, 2.9, 2.11, 3.12, 3.16, 4.17, 4.22, 4.23 and 5.24; RestrictionSpacesOfStationsPartII 2.7; RestrictionSpacesOfStationsPartII 3.15; RestrictionSpacesOfStationsPartV 1.5; RestrictionSpacesOfStationsPartV 3.14; RestrictionSpacesOfStationsPartV 4.17; RestrictionSpacesOfStationsPartV 4.19.

Locators: OAI26lib Rect/Lens/Kernel.lean, Rect/Lens/Rendezvous.lean (canPair, toPort, toStar, sights_launch, fullJoint, sights_fill) and Rect/Install/Polish.lean (lenses); proved in the collection's Lean development.

*Status:* T2.

### 5.30 Gauges

**Statement.**

Let z satisfy Fair⁰(z), p be in the menu and s be live; let J be an internal type of the lowest universe (HyperfiniteLengthCategories §2.4), k the station field, and f : J → (Gal → k), ℓ : Λ → J and e : Λ → ℤˢ internal maps. trueGlass(s, p, f, ℓ, e) is the automorphism sail(s, s, p, sep, sep, trim(s, p, f, ℓ, e)) of obj hull(s, p, sep) (RestrictionSpacesOfStationsPartV §4.20), and the identity if s is not live or p is not in the menu. fishtail(s, p, q) = ker clipHull(s, notch(s, q), p, sep), which is tailY(s, p, sep, q) of press(z) (RestrictionSpacesOfStationsPartII §4.17).

(a) trueGlass(s, p, f, ℓ, e) is bijective, with inverse the sail of trim(s, p, f, ℓ, −e). It fixes every subobject that marks a land L ≥ stern(s, sep) sent into itself by trim(s, p, f, ℓ, e); in particular it fixes range carry(s, p, canon, sep, 1) and every fishtail.

(b) If every f(j) is a tensor unit at p (RestrictionSpacesOfStationsPartII §4.18), then for A, A′ ∈ intSquare and h ∈ ℕˢ with HasOrder(A, A′, ℓ, e, h), and for every q, the composite upright(s, p, sep, sep, fromInt A)∘trueGlass(s, p, f, ℓ, e)∘carry(s, p, sep, sep, atPrime(p, spin(f, ℓ, e)))∘upright(s, p, sep, sep, fromInt A′) maps fishtail(s, p, q) into fishtail(s, p, q + h).

(c) Gauges(press z) holds (RestrictionSpacesOfStationsPartII §4.18), with trueGlass as its automorphism.

Route (T2).
- (a) trim preserves berths and trim(e)·trim(−e) = 1 (RestrictionSpacesOfStationsPartV §4.20); 2.9(d); the image of such a subobject lies in it (2.9(a)), and automorphisms keep dimensions (HyperfiniteLengthCategoriesPartIII §§3.9 and 3.13); the range marks bowtop(s, canon) (5.24(b), with Visa(s, canon, sep, 1) from RestrictionSpacesOfStationsPartV §3.16(c), as shift sep = shift canon = 0 and shape canon = 0 ≤ 1 = shape sep, RestrictionSpacesOfStationsPartII §1.6(a)), the fishtail stern(s, sep) ⊔ ghost(notch(s, q)) (2.9(a)).
- (b) A plot with pen nib(A)·trim·poem·nib(A′): the uprights by 4.18(c), fromInt A and fromInt A′ being OK (RestrictionSpacesOfStationsPartII §4.18); trueGlass by 4.17(b), trim sending B_s(sep) into itself (RestrictionSpacesOfStationsPartV §4.20); the carry by 4.18(a), since the poem of atPrime(p, spin(f, ℓ, e)) is a note of that family and sends B_s(sep) into itself, the family being OkLocal for tensor units and sep separated (RestrictionSpacesOfStationsPartV §§3.16(a) and 4.20); 2.9(a) for the composite. The pen sends ghost(notch(s, q)) into ghost(notch(s, q + h)) by the universal order of the tensor units (RestrictionSpacesOfStationsPartV §4.20); 2.9(a).
- (c) By (a), (b) and 4.17(c).

*Needs:* §§2.7, 2.9, 4.17, 4.18, 4.23 and 5.24; RestrictionSpacesOfStationsPartII 1.6; RestrictionSpacesOfStationsPartII 4.17; RestrictionSpacesOfStationsPartII 4.18; RestrictionSpacesOfStationsPartV 3.10; RestrictionSpacesOfStationsPartV 3.16; RestrictionSpacesOfStationsPartV 4.20; HyperfiniteLengthCategories 2.4; HyperfiniteLengthCategories 3.6; HyperfiniteLengthCategoriesPartIII 3.9; HyperfiniteLengthCategoriesPartIII 3.13.

Locators: OAI26lib Rect/Compass/True.lean (trueGlass), Rect/Compass/Sword.lean (fishtail) and Rect/Install/Polish.lean (gauges); proved in the collection's Lean development.

*Status:* definitions; (a)–(c) T2.

**Checks.**
- *The trivial twist.* For e = 0, trim(s, p, f, ℓ, 0) = 1 and trueGlass(s, p, f, ℓ, 0) = clipHull(s, s, p, sep) = id (4.17(c)); its inverse, the sail of trim(s, p, f, ℓ, −0), is the identity too, as (a) says.

### 5.31 The headline

**Statement.**

(a) *Regatta holds.* For every boat z with Fair(z), the printing stencil(z) gives Pages(press z), Gauges(press z), and the air carry₂ of press(z) satisfies AirPage.

(b) *Regatta⁰ holds,* by the same printing: for every boat z with Fair⁰(z), Pages(press z), Gauges(press z) and AirPage(carry₂).

(c) *Without the class argument.* PrismAPI holds (PressureLawsAndTaggedPacketsPartIII §3.8), and nothing defined under it depends on its proof; so for every boat z with Fair⁰(z), in particular with Fair(z), formed with that instance, Pages(press z), Gauges(press z) and AirPage(carry₂) hold.

Route.
- (a) By pages:

  | Conclusion | Given by |
  | --- | --- |
  | SectionPage, ColdPage of press(z) | 1.3, from the fields of Fair(z) |
  | FlightPage, HotPage | 5.25 |
  | TrayPage | 5.26 |
  | DigitPage | 5.27(d) |
  | MaskPage, EdgePage | 5.28(c) |
  | LensPage | 5.29 |
  | Gauges | 5.30(c) |
  | the air carry₂ and AirPage | 5.28(c) |

- (b) The same table under Fair⁰(z): 1.3 uses only SectionPage(z) and ColdPage(z), and 5.25–5.30 assume Fair⁰(z).
- (c) (b) at the instance of PressureLawsAndTaggedPacketsPartIII §3.8; PrismAPI being a proposition, all its instances are equal.

*Needs:* §§1.3, 1.4, 4.23, 5.25, 5.26, 5.27, 5.28, 5.29 and 5.30; PressureLawsAndTaggedPacketsPartIII §§3.7 and 3.8; RestrictionSpacesOfStationsPartII 3.16; RestrictionSpacesOfStationsPartII 4.18; RestrictionSpacesOfStationsPartII 5.19.

Locators: OAI26lib Rect/Install/Bind.lean (fitted, regatta), a closed term under the class argument PrismAPI, proved in the collection's Lean development; for (c), OAI26lib RankCircuits/Spindle/Prism.lean (prismAPI), the theorem that PressureLawsAndTaggedPacketsPartIII §3.8 states.

*Status:* (a) T1 given 1.3 and 5.25–5.30; (b) T1 given the same routes; (c) T1 given (b) and PressureLawsAndTaggedPacketsPartIII §3.8.

### Examples

The two kernels of the tray page (5.26); the identity change and the trivial twist (5.24, 5.30); the table of pages (5.31).

### Dependencies

5.24 needs 2.7, 2.8, 2.9, 3.12, 4.17 and 4.18, and 2.6 for its third Check; RestrictionSpacesOfStations §2.8; RestrictionSpacesOfStationsPartII 1.2 and RestrictionSpacesOfStationsPartII 1.6; RestrictionSpacesOfStationsPartV 1.5, RestrictionSpacesOfStationsPartV 2.8, RestrictionSpacesOfStationsPartV 3.12, RestrictionSpacesOfStationsPartV 3.13 and RestrictionSpacesOfStationsPartV 3.14; HyperfiniteLengthCategoriesPartII 2.6. 5.25 needs 1.2, 3.14, 4.17, 4.18, 4.19, 4.21, 4.23 and 5.24; RestrictionSpacesOfStationsPartII 3.10 and RestrictionSpacesOfStationsPartII 3.11; RestrictionSpacesOfStationsPartV 3.13 and RestrictionSpacesOfStationsPartV 3.16. 5.26 needs 1.2, 4.19, 4.20, 4.23 and 5.24; RestrictionSpacesOfStations §5.18; RestrictionSpacesOfStationsPartII 1.1, RestrictionSpacesOfStationsPartII 1.4, RestrictionSpacesOfStationsPartII 3.8 and RestrictionSpacesOfStationsPartII 3.12; RestrictionSpacesOfStationsPartIII §§1.3 and 1.5; HyperfiniteLengthCategoriesPartIII 2.7. 5.27 needs 2.7, 2.9, 3.13, 3.14, 3.15, 4.17, 4.19, 4.23 and 5.24; RestrictionSpacesOfStations §2.8; RestrictionSpacesOfStationsPartII 1.2 and RestrictionSpacesOfStationsPartII 3.14; RestrictionSpacesOfStationsPartV 1.5, RestrictionSpacesOfStationsPartV 2.9, RestrictionSpacesOfStationsPartV 3.10, RestrictionSpacesOfStationsPartV 3.14 and RestrictionSpacesOfStationsPartV 3.15. 5.28 needs 1.2, 2.9, 3.15, 4.18, 4.19, 4.20, 4.23 and 5.27; RestrictionSpacesOfStations §5.18; RestrictionSpacesOfStationsPartII 1.1, RestrictionSpacesOfStationsPartII 1.2, RestrictionSpacesOfStationsPartII 1.4, RestrictionSpacesOfStationsPartII 3.12, RestrictionSpacesOfStationsPartII 3.13, RestrictionSpacesOfStationsPartII 5.19 and RestrictionSpacesOfStationsPartII 5.20; RestrictionSpacesOfStationsPartV 3.10, RestrictionSpacesOfStationsPartV 3.14, RestrictionSpacesOfStationsPartV 3.15 and RestrictionSpacesOfStationsPartV 3.16. 5.29 needs 2.7, 2.8, 2.9, 2.11, 3.12, 3.16, 4.17, 4.22, 4.23 and 5.24; RestrictionSpacesOfStationsPartII 2.7 and RestrictionSpacesOfStationsPartII 3.15; RestrictionSpacesOfStationsPartV 1.5, RestrictionSpacesOfStationsPartV 3.14, RestrictionSpacesOfStationsPartV 4.17 and RestrictionSpacesOfStationsPartV 4.19. 5.30 needs 2.7, 2.9, 4.17, 4.18, 4.23 and 5.24; RestrictionSpacesOfStationsPartII 1.6, RestrictionSpacesOfStationsPartII 4.17 and RestrictionSpacesOfStationsPartII 4.18; RestrictionSpacesOfStationsPartV 3.10, RestrictionSpacesOfStationsPartV 3.16 and RestrictionSpacesOfStationsPartV 4.20; HyperfiniteLengthCategories 2.4 and HyperfiniteLengthCategories 3.6; HyperfiniteLengthCategoriesPartIII 3.9 and HyperfiniteLengthCategoriesPartIII 3.13. 5.31 needs 1.3, 1.4, 4.23, 5.25, 5.26, 5.27, 5.28, 5.29 and 5.30; PressureLawsAndTaggedPacketsPartIII §§3.7 and 3.8; RestrictionSpacesOfStationsPartII 3.16, RestrictionSpacesOfStationsPartII 4.18 and RestrictionSpacesOfStationsPartII 5.19.

## Downstream consumers

- *InterpolationAtRetainedPlaces* and its Parts II–V treat the fairness hypothesis 1.2 as the hypothesis they discharge. InterpolationAtRetainedPlacesPartV proves Fair(z), field by field with the numbers (1)–(20), for the boat of every coloured printing of a run, uses hoisting (1.3) and applies the headline (5.31); InterpolationAtRetainedPlacesPartIII cites boats, the fairness hypothesis and Regatta (1.1, 1.2, 1.4) and the headline (5.31); InterpolationAtRetainedPlaces cites 1.2 and 5.31, and its Parts II and IV cite 1.2. Since Fair(z) gives Fair⁰(z), that proof supplies both forms of the hypothesis.
- Through them the headline reaches the end goals of the Summary (the manuscript's counterpart of the interpolation theorem is M2 Theorem 15.1, p. 399, interpolation at all retained places): RankAndOrderOfVanishing, at its arithmetic joint statement behind the upper bound, rank at most order (RankAndOrderOfVanishing §§5.3 and 6.1), ZerosOfEllipticLFunctions and TateShafarevichFiniteness.

## Scope and ownership

This roadmap owns:
- boats, buoyant data, the fairness hypotheses Fair and Fair⁰, hoisting and the statement Regatta (Layer 1);
- the calculus of dyes, hues and tints, stages, fits and models, marks and tiles, paints and plots, the first projection of a paired hot zone, and drawing (Layer 2), with the calculus of hues along any filter (2.5(c));
- bisection, flooding and the two linear facts in a length category and for modules (3.12), regular radial splittings (3.13), the sections as stages (3.14), the digit maps (3.15) and the tides (3.16);
- the hot operations and the printing stencil(z) (Layer 4);
- the proofs of the flight, hot, tray, digit, mask, edge and lens pages, the gauge law and the air page for press(z), and the headline in its three forms (Layer 5).

The module forms 3.12(f) and (g) are stated here because the routes of 3.16 and 5.29 apply their length-category forms (d) and (e). The pinned Mathlib has `LinearMap.range_prod_le` and `LinearMap.range_prod_eq`, which are other statements; the pinned Tau Ceti realises the fibre product of two linear maps α and β as the kernel of (ξ, η) ↦ α ξ − β η (TauCeti/LinearAlgebra/Prod/FiberProduct.lean, for instance `LinearMap.map_prodComm_ker_coprod_neg`), and 3.12(f) identifies the range of a pairing with such a kernel.

This roadmap leaves to named roadmaps:
- internal types, transfer, internal maps and legality to HyperfiniteLengthCategories (§§2.4, 2.5, 3.6–3.8, 4.9–4.12); the relations ≤ₐ and =ₐ, scales and the residue field R_G to HyperfiniteLengthCategoriesPartII (§§1.1, 1.2, 2.6); length categories, pins, zones, objects, subobjects and maps to HyperfiniteLengthCategoriesPartIII (§§1.1, 1.2, 2.4–2.8, 3.9, 3.10, 3.12–3.14);
- station parameters, rolls, free bars, radial views and reductions to RestrictionSpacesOfStations (§§1.6, 1.7, 2.8, 2.9, 3.11, 5.17, 5.18);
- widths, matrices, sheets, modes, printings, plates, the nine pages, tails, the gauge law, plus slots, airs, the air page, drips and mounts to RestrictionSpacesOfStationsPartII, all of it, in particular §§1.1–1.6, 2.7, 3.8–3.16, 4.17, 4.18, 5.19 and 5.20;
- the section maps under the section page and evaluation above the critical width to RestrictionSpacesOfStationsPartIII (§§1.3, 1.5);
- the Chinese remainder selector of a forking pair and one realisation at two shifts to RestrictionSpacesOfStationsPartIV (§§2.7, 5.19);
- chips, lands, the floor, fog, pulses, volumes, pens, winds, walls, bows, berths, debts, depths, exchanges, grids, notes, visas, joint lattices, polaris and the trim pen to RestrictionSpacesOfStationsPartV (§§1.1–1.6, 2.7–2.9, 3.10–3.16, 4.17–4.20);
- the class PrismAPI and its proof to PressureLawsAndTaggedPacketsPartIII (§§3.7, 3.8).

This roadmap does not prove the fairness hypothesis for any boat, and its headline is conditional on it; the roadmap that proves it for the boats the collection builds is named under Downstream consumers above (the library's instance is in EllipticRank/Ambient/Lighthouse/CastOff.lean). It does not state M2 Theorem 16.10 (M1 Theorem 3.34), the derivation of the degree and specialisation rules from the module hypotheses, which has no declaration in the collection's library. Neither pinned library has boats, colours along a germ, stages, marks or the hot operations; Mathlib supplies the filters and the linear algebra of 3.12(f), (g), and Tau Ceti the form of the fibre product in which 3.12(f) is read.

## Exact supplier contracts

### From Mathlib

- Filters: `Filter` and `Filter.Eventually` (Order/Filter/Defs.lean), and `Filter.Eventually.of_forall`, `Filter.Eventually.and`, `Filter.Eventually.mono` and `Filter.eventually_and` (Order/Filter/Basic.lean), for the colour clauses of 1.2 and the calculus 2.5; `AddSubgroup` for 2.5(c).
- Linear algebra for 3.12(f), (g): `LinearMap.prod`, `LinearMap.coprod`, `LinearMap.range`, `LinearMap.ker` (LinearAlgebra/Prod.lean and the basic files), `LinearMap.finrank_range_add_finrank_ker` (rank–nullity over a ring with the rank–nullity property, used for a division ring), `Submodule.finrank_add_le_finrank_add_finrank` (over a division ring, for finite-dimensional submodules), `Submodule.finrank_map_le`, and `FiniteDimensional.of_injective` and `FiniteDimensional.of_surjective` (finiteness along an injective and a surjective linear map), with `Module.finrank`. For comparison only: `LinearMap.range_prod_le` and `LinearMap.range_prod_eq` (the latter under ker f ⊔ ker g = ⊤), and `LinearMap.exact_iff` (exactness as kernel equal to range).

### From Tau Ceti

No declaration is consumed. For comparison with 3.12(f): TauCeti/LinearAlgebra/Prod/FiberProduct.lean takes the kernel of (ξ, η) ↦ α ξ − β η as the fibre product of linear maps α and β (for instance `LinearMap.map_prodComm_ker_coprod_neg`, the exchange of the two factors). TauCeti/LinearAlgebra/Exact.lean takes as a hypothesis what 3.12(f) concludes, the exactness of `α₀.prod δ` and `d.coprod (-α₁)` (by Mathlib `LinearMap.exact_iff`, range equal to kernel): `Function.Exact.comp_eq_comp_of_prod_coprod` recovers from it the commuting square that 3.12(f) assumes, and `Function.Exact.bijective_restrict_ker_of_prod_coprod` and `Function.Exact.bijective_mapQ_range_of_prod_coprod` derive bijections on kernels and cokernels.

### From TauCetiRoadmap.HyperfiniteLengthCategories

§2.4 (internal types, the lowest universe), §2.5 (transfer and the quotation ★), §3.6 (internal maps and predicates, ℕˢ and ℤˢ), §3.7 (hyper arithmetic and the logarithm on ℝˢ), §4.9 (legality of families) and §4.11 (the closure rules), as that roadmap states them. Every object here is internal and every family legal in its arguments.

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartII

§1.1 (the relations ≤ₐ and =ₐ at a scale, and the compatibility of =ₐ with sums and differences), §1.2 (scales, moderate and tiny elements, the order of scales) and §2.6 (the residue field R_G, val and res, res∘val = id, and x ≤ y in R_G exactly when val x ≤ₐ val y). The passage from a relation ≈ of values to an equality in R, used in 2.6, 2.7, 2.8 and 3.12, is the last clause of §2.6.

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartIII

§1.1 (precisions), §1.2 (signatures, with the product wires A × B, pairing, fst and snd), §2.4 (length categories at a scale), §2.5 (pins), §2.6 (zones and their lattice), §2.7 (the leakage D(S, V) = dim S − dim(S ⊓ V), written leak(S, V) here; detection: a zone inside another of no smaller dimension equals it; rank–nullity; the modular law of dimensions), §2.8 (the laws of the leakage), §3.9 (objects as subquotients (w, num, den), subobjects, views, dim(S ⊔ V) = leak(S, V) + dim V), §3.10 (binary products X × Y of objects), §3.12 (maps, images, preimages, kernels, ranges, rank, ⟨f, g⟩ and copair, leak(f(S), V) = leak(S, f⁻¹V), rank–nullity on subobjects), §3.13 (onto maps by dimension, automorphisms) and §3.14 (subobjects as objects, quotients, induced maps).

### From TauCetiRoadmap.RestrictionSpacesOfStations

§1.6 (slots, bands, thickness, μ_s, ν_s, the order t ≤ s, cells and the fine length μ_s(l, r) = s.t·log(r/l) on a cell), §1.7 (station parameters: lanes, the menu of primes, the marked prime, sharp, roomy), §2.8 (rolls ρ_t, preimages ρ_t⁻¹, roll images, the Galois connection, the leakage of rolls, rollIm = ⊤ at nonpositive times), §2.9 (free bars, Nakayama in clause (c), the criterion at one time in clause (d)), §3.11 (projectors, radial views on [a, b], slices and their ranks), §5.17 (reduction data and gauges: the reductions red_p at a label are free bars of the depth with mass the dimension) and §5.18 (the reduction operations: red_p monotone, sending ⊥ to ⊥, of dimension active(p)·dim U).

### From TauCetiRoadmap.RestrictionSpacesOfStationsPartII

§1.1 (widths, live slots, floorWide, slotCap, loft), §1.2 (local families, vert, vertical, atPrime, powMat, fare, load, OK and OkLocal, Pass, CheapB, asHigh, step), §1.4 (motors, chassis and their reductions red₂(p, U) = red_p(U), free of bar 2B for p in the menu, the lane wire, track, sheets, V(x), V₂(x, p), film(x, p), Vy(x, p) and the projection proj(x, p), free of bar 2B and B), §1.6 (modes, twist, canon, sep, flag, valid modes, notches), §2.7 (printings with their twenty-seven families, plain plates, Flies and the derived operations, mask, Pairing), §3.8 (SectionPage, with its clause (2)), §3.9 (ColdPage), §3.10 (FlightPage and Coherent families), §3.11 (HotPage, clauses (1)–(23)), §3.12 (Seat, unwind, Mounts, TrayPage, EdgePage), §3.13 (MM, MaskPage), §3.14 (DigitPage), §3.15 (LensPage), §3.16 (Pages), §4.17 (tails tailY), §4.18 (tensor units, intSquare, fromInt, HasOrder, spin, Gauges), §5.19 (plus slots, PlusPage, onMiddle, airs and AirPage (1)–(9)) and §5.20 (drips). The pages are the classes that 1.3 and Layer 5 establish for press(z); their clauses are used as that roadmap numbers them.

### From TauCetiRoadmap.RestrictionSpacesOfStationsPartIII

§1.3, clauses (a) and (d) (vy₂ acts on views by track(A); vy = crop(vy₂, B/2, B), V₂ and Vy free) and §1.5, clauses (a) and (d) (ev(s, x) is onto above the critical width; dim X(s) = unit·res μ_s), under the section and cold pages, which the boat carries.

### From TauCetiRoadmap.RestrictionSpacesOfStationsPartIV

§2.7 (the focus of a forking pair and the Chinese remainder selector, through which polaris is built) and §5.19, clause (c) (one realisation at two shifts, for the duet of 4.22(d)).

### From TauCetiRoadmap.RestrictionSpacesOfStationsPartV

§1.1 (chips, cells, K_p), §1.2 (lands on a type I, O^I, the floor, crates, the modular lattice of lands, membership closed under 0, + and −), §1.3 (fog and its measure), §1.4 (integrals over the fog), §1.5 (pulses, heights, pulses playing t, rhythms, the rhythms of 2, 4 and 8 beats playing B/2, B and 2B), §1.6 (density, vol, additivity along links, vol(X ⊓ Y, Y) = vol(X, Y) = vol(X, X ⊔ Y), vol = 0 for Y ≤ X, meets with O^I), §2.7 (rods and pens, r^*, r_*, "r sends X into Y", time(d) sending every land into itself, vol(r^*(Y), X) = vol(Y, r_*(X))), §2.8 (winds, gusts U^d, ballasts p^e, strokes U^(i), jibs, nibs with their lattice clause, winds keeping volumes), §2.9 (walls W(j, r) with W(K_p, 8) = Fl, the raise, stock, tailstock, rim, Strip, Digits, prunings, place flags, bows and their laws, the twin and zip), §3.10 (rooms, lit chips, pitch, ghosts, berths B_s(a), plain(s)), §3.12 (gaps of berths and volumes of gusts and ballasts), §3.13 (debt, drag, light modes, stow, dep and its twist law), §3.14 (the exchange of powers of p against rolls on a berth, ask), §3.15 (grids), §3.16 (notes, poems, visas, permits), §4.17 (lens matches, joint, freejoint and slit lattices), §4.18 (polaris), §4.19 (the bounds for a pairing) and §4.20 (the trim pen and the gauge boost).

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIII

§3.7 (Witt prisms and the class PrismAPI, an instance argument of every statement here about a chassis or a boat) and §3.8 (PrismAPI holds), used in 5.31(c).

## References

- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, December 19, 2026 edition (repository openai/math at commit 25d68c0, not peer reviewed): Theorem 15.1 (p. 399), Section 15.1.5 (p. 402), Example 16.7 (p. 439), 16.1.5 with Definition 16.8 and 16.1.6 (p. 440), Theorem 16.10 (p. 441), Definition 16.11 (p. 442).
- [OAI26BSD] OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, OpenAI Math Release preprint, December 19, 2026 edition (same repository and commit, not peer reviewed): Theorem 3.34 (p. 53).
- [OAI26lib] OpenAI, the formal library accompanying the OpenAI Math Release preprints, folder lean/OAI of openai/math at commit 25d68c0 (machine-written, not refereed): lean/OAI/NumberTheory/EllipticRank/Ambient/Basin (Boat, Fair, Hoist, Regatta) and lean/OAI/NumberTheory/RankCircuits/Rectangle (Engine, Deck, Vessel, Lens, Mail, Compass, Install), file by file at each section; located for the Scope and 5.31(c): EllipticRank/Ambient/Lighthouse/CastOff.lean and RankCircuits/Spindle/Prism.lean.
