# Roadmap: activation of projected products, part IV

**Summary.** The programme this roadmap serves ends in three results that the source collection's formal assemblies reach from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (ZerosOfEllipticLFunctions); the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing); and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). Their data over a number field include the activation inequality of ActivationOfProjectedProductsPartII, which ActivationOfProjectedProductsPartV proves from three interfaces built here: banks, beacons and the radar at the prime 2.

A *bank* is an arena of costs at an embedding K → ℂ_p in which the price of a full readout of held symbols of size at most 1 on the windows of a *desk*, plus the *credit* of a good *stencil* fitting the desk, is at most the price of their quadratic readout on the stencil's entry windows plus the desk's *cap*. A *beacon* is a stencil on the frame of a chart, built for an activation problem. Banks from scenes ask the scene to have modular prices; the radar is proved under the world rules, which hold at every scene and every prime, so that it also holds without them.

Its headline theorems:
- *The bank inequality at one engine.* Let E be a hydro engine over a normed field, c a good configuration with E(c, empty tape) > −∞, J a good stencil fitting a desk L, ts tests valid at c and f_i symbols held at the core 0 with |f_i| ≤ 1. If the quotes of ts with the full and with the quadratic readout are finite, the first plus credit(J) is at most the second plus cap(L).
- *Banks from scenes.* For every scene with modular prices and every number field K there are costs over the scene and K that have, at every prime p and every ring map K → ℂ_p, an arena that is a bank.
- *The shine theorem.* If an activation problem has light with claim c, then for every chart of the scene and every beat b > 0 some good beacon at beat b has credit at least b·c.
- *The radar.* Under the world rules, let B be a good beacon with a coast and H costs with a bank arena at v : K → ℂ_2. For every ρ < credit(B) − toll(B) there are d > 0 and t_i ≥ 0 such that every valid configuration c holding the bits at the sites that d and the t_i prescribe has H_fin(v)(c + In) + ρ ≤ H_fin(v)(c + Out), where In records the input bits at their depths and Out the output bits at the beat. The same holds at every prime p, bits read modulo p, for a good beacon at a beat b and input depths dep(i) with 2b ≤ dep(i)·m_i ≤ (log p)/p, m_i the lower end of the band of the wire i.

PressureLawsAndTaggedPacketsPartIII supplies arenas and the arena of a pool; PressureLawsAndTaggedPacketsPartII configurations, engines and the costs of a formula; ActivationOfProjectedProductsPartIII fleets, hydro engines and cages; ActivationOfProjectedProductsPartII activation problems; PressureLawsAndTaggedPacketsPartIV sectors and the polar form of the momentum measure.

Below, Layer 1 defines stencils, desks and the bank class, chords, glasses and lenses, and the tests, quotes and local worlds over a normed field in which the readouts are written; Layer 2 proves the bank inequality at one hydro engine through reaches, dials, rigs and tickets, and builds banks from scenes; Layer 3 defines light and proves the shine theorem by radial bins and lexicographic scores; Layer 4 treats halos and literal bits and proves the radar and its forms without the world rules.

## Conventions

- **Sources and status.**
  - OAI26TSF is the manuscript, cited by printed number and page. OAI26lib is its formal library at commit 25d68c0; its locators are paths followed by declaration names in plain type, abbreviated AX = lean/OAI/NumberTheory/EllipticRank/Apex and RC = lean/OAI/NumberTheory/RankCircuits. They are the library's names, not Lean names of this roadmap. Both texts are machine-written and unrefereed.
  - Every section carries a status. *T1*: the route written is complete from Mathlib, the cited sections and earlier sections; in "T1 given X", X names the sections on the route whose own status is weaker. *T2*: the statement is exact; the route is an outline naming the library's steps in order with what each takes, and the detailed proof is the collection's at the files named. "Proved in the collection's Lean development" means that the library has a declaration with a closed term for the statement; nothing is built here, and no statement rests on the library being free of sorry. A section that only defines has status *definitions*. A statement that only the manuscript makes is introduced by "the manuscript states".
  - The deep terms are the instance argument WAPI (4.15 and 4.17), the conjunction of the world rules and the tag rule of PressureLawsAndTaggedPackets §2.1, which holds by PressureLawsAndTaggedPacketsPartIII §4.9(d); and the hypothesis of 2.8(b) that the scene has modular prices. No other statement takes an instance argument beyond algebraic and finiteness structures. 4.18 states the forms without them.
- **Numbering.** The family numbers the sections of this roadmap §1–§17, and some of its parts cite them so; here the minor id is that number, and each clause keeps its letter:

  | Cited as | Here | Subject |
  | --- | --- | --- |
  | §§1–3 | 1.1–1.3 | stencils, desks and the bank class; chords and products that miss a window; glasses and lenses |
  | §§4–8 | 2.4–2.8 | stages and reaches; dials and amplification; reels, tunes and rigs; tickets and the bank inequality at one engine; banks from scenes |
  | §§9–13 | 3.9–3.13 | tints, spots, facets, prisms and light; momentum cells and boxes; bins and zones; lexicographic scores; beacons and the shine theorem |
  | §§14–17 | 4.14–4.17 | halos, coasts and desks of a beacon; reading a literal bit; cabins and the radar statement; the radar theorem |
  | — | 4.18 | the radar without the world rules, and for scenes with modular prices |
  | — | 1.19 | tests, implementing tapes and quotes over a normed field |
  | — | 1.20 | local worlds, evaluation algebras, values and profiles, jobs and blocks |

  The clauses 2.5(d), 2.8(c), 3.12(c) and (d), 3.13(c) and (d), 4.16(a) and 4.17(f) have no counterpart in that numbering.
- **The family.** The roadmap ActivationOfProjectedProducts has five parts: Part I is ActivationOfProjectedProducts and Parts II–V are ActivationOfProjectedProductsPartII, …, ActivationOfProjectedProductsPartV. Their subjects: I, traces, prices, steps and entropy; II, the angular projection, activation problems, certificates and the activation inequality; III, leading terms, route determinants, gas prices and hydro engines; IV, this roadmap; V, from certificates and calls to the activation inequality. This roadmap uses ActivationOfProjectedProductsPartII §4.14, the family's §14 of Part II, and ActivationOfProjectedProductsPartIII §§2.18, 3.15 and 3.16: §§3.15 and 3.16 are the family's §§15–16 of Part III, and §2.18, which has no number in that numbering, states the chunks and fleets that the family cites as §14(d) of Part II.
- **Scenes, frames and cells.** S is a scene, F, C frames of S with momentum spaces M_F, q₁ the first (horizontal) coordinate, H the unit vector with H₁ = 1, site_F the site map, core(r) = (r, 0), and cells, cuts and slabs those of PressureLawsAndTaggedPackets §1.1. A band b = (a_b, b_b) has 0 < a_b < b_b, slab(b) = {a_b < q₁ < b_b} and ell(b) = log(b_b/a_b) (ℓ_b in PressureLawsAndTaggedPackets, Conventions). A *window* is a cell inside some slab (PressureLawsAndTaggedPacketsPartIII §1.2(a)). Λ is the measure of PressureLawsAndTaggedPackets §1.2, mass(U) = Λ(U) and moment(U) = ∫_U q₁ dΛ.
- **Valuations, with a witness.** In a normed ring, val(x) ≥ a means ‖x‖ ≤ e^(−a). Then val(0) ≥ a for every a, val(−x) = val(x), val(x) ≥ a and val(y) ≥ b give val(xy) ≥ a + b, and in an ultrametric ring val(x), val(y) ≥ a give val(x ± y) ≥ a. In ℂ_2 (Mathlib `PadicComplex`), ‖2‖ = 1/2 = e^(−log 2), so val(2) ≥ log 2 ≈ 0.693147, while val(2) ≥ 1 fails, as e^(−1) ≈ 0.367879 < 1/2. A bound val(·) ≥ a is a bound on a norm, never a statement about a valuation ring.
- **Momentum space and charts.** ι is a finite set and Mom = ℝ^({∗}⊔ι) (Mathlib `EuclideanSpace` of the index set with one more index ∗), p_∗ its coordinate at ∗; slopes, dir, slope, sectors K, cone(K), faces, interiors, the angular measure, mass(K) and the constant κ of the density of Λ are those of PressureLawsAndTaggedPacketsPartIV §5.10. A *chart* a of S on the Euclidean space of ι is that of PressureLawsAndTaggedPacketsPartIV §5.10(f), an apartment with its frame; the momentum space of that frame is identified with Mom, with q₁ = p_∗. here(a, f) is the site of the chart's frame at the Riesz vector of a linear form f on Mom (Mathlib `InnerProductSpace.toDual`); here(a, r·p_∗) = core(r), since the Riesz vector of r·p_∗ is r·H.
- **Configurations, engines and arenas.** Configurations, goodness, validity, holding, record(p, f), Mix_t, tapes, used(t), Has, Mix_u, engines over a set of rows at a ring map and their laws are those of PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.5; costs C over (S, K) with the flavours fin(v) are those of PressureLawsAndTaggedPacketsPartII §1.3, and C_fin(v) is written H_fin(v) for costs named H (for v : K → ℂ_p it is the cost C_v of PressureLawsAndTaggedPacketsPartIII §1.2); means are those of PressureLawsAndTaggedPacketsPartII §1.4. Tests (F, U, x, w, h, d) with target r ↦ h + d·r, Valid(c, ts), Meets, arenas for costs at v : K → ℂ_p with their clauses (compact, base, mono, model, wall, test, add_test, copy_bit and the others) are those of PressureLawsAndTaggedPacketsPartIII §1.2; pools, quotes quote_E and the arena of a pool are those of PressureLawsAndTaggedPacketsPartIII §1.3. Over a normed field 𝔽 and a ring map v : K → 𝔽 from any field, tests, Valid, Meets, implementing tapes and quotes are those of 1.19, which are the objects of PressureLawsAndTaggedPacketsPartIII §§1.2(a) and 1.3 when 𝔽 = ℂ_p and K is a number field. R(S, L), the rows of the library, is the set defined in the Conventions of ActivationOfProjectedProductsPartIII and used in ActivationOfProjectedProductsPartIII §3.15: the disjoint union of the *physical names*, a copy of ℕ, and the *auxiliary names* Aux, the disjoint union of ℕ, L and the sequences of splits on the sites of S. A tape on these rows is *physical* if all its variables are physical names; t ≤ u means u = t + w for a tape w; and g*t is the pull-back of a tape t along a map g of label sets (PressureLawsAndTaggedPacketsPartII §1.5), z∘g that of a signal z and w∘g that of a word w, its leaves composed with g (PressureLawsAndTaggedPacketsPartIII §1.1).
- **Fleets.** Chunks (l, m, n) with slots x_k(i, j), y_k(r, i) and entries j = (k, (r, l)), fleets, Wet(R, q) and payoff(R, q, h) = Σ_k h_k·(1 − 20q)·Σ_(i,j) R(x_k(i, j)) are those of ActivationOfProjectedProductsPartIII §2.18, which ActivationOfProjectedProductsPartII §4.14(d) cites for them. Activation problems A (ActivationOfProjectedProductsPartII §4.14(a)), their ranges, groupings and their validity (ActivationOfProjectedProductsPartII §4.14(c)), and the knots and tangents tangent(c, z) = 2cz − c² (ActivationOfProjectedProductsPartII §4.14(e)) are those of ActivationOfProjectedProductsPartII. Boxes box(c, w) are those defined in the Conventions of ActivationOfProjectedProductsPartII and used in ActivationOfProjectedProductsPartII §4.14(c), together with the density dens(R) of Λ at radius R (3.10(b)). kept(j; s, t), for an entry j = (k, (r, l)), holds iff s = x_k(i, l) and t = y_k(r, i) for some i.
- **Choices.** Four definitions involve a choice, and every statement holds for every choice: the injective naming of 1.20 (the statements use only that it is injective and avoids the physical names); the retraction r in the value of a word (1.20), on which the value of a word with an unheld leaf depends (2.5, Checks), while the values that the statements use do not (2.5(d)); the implementing tape in a quote (1.19), on which the quote can depend only at a pair (c, ts) that is not valid (1.19(b)), and the statements here use quotes at valid pairs only; and the interior slopes of the sectors of a coast (4.14), carried by the coast.
- **Words with other meanings.** The words stencil, desk, reel, rig, ticket, stage, dial, prism, spot, tint, cabin and beacon name here the objects that this roadmap defines. They are not: the desks and tickets of PressureLawsAndTaggedPackets §1.9, the reels of PressureLawsAndTaggedPacketsPartIV §2.2, the Witt prisms of PressureLawsAndTaggedPacketsPartIII §3.7, the stages and cabins of PressureLawsAndTaggedPacketsPartV, the stencils and fences of PressureLawsAndTaggedPacketsPartVIII, the stencils and moves of ArithmeticTensorProductFormulaPartVI §3.4, the stencil of a finite-difference scheme, the charts of ActivationOfProjectedProducts (finite sets of spots there, a spot being a root or a declaration), the rig of a context of ActivationOfProjectedProductsPartII, the blocks of a certificate and the predicate Ready of ActivationOfProjectedProductsPartII §§4.14(c) and 4.15(b), the bundle assets of ActivationOfProjectedProductsPartIII, the η-beacons of palettes of ArithmeticTensorProductFormulaPartV, or the bank of wallets of SimultaneousFeasibilityOfPrices. A *glass* (1.3) is not a glass function of PressureLawsAndTaggedPackets §4.1; a *spot* (3.9) is not a spot cost of PressureLawsAndTaggedPacketsPartII §3.10; a *ticket* (2.7) is not a ticket of the costs of a formula of PressureLawsAndTaggedPacketsPartII §3.11; the toll toll(B) of a beacon (4.16) is not the toll of an inner datum of PressureLawsAndTaggedPacketsPartII §3.10, which the route of 2.8 uses. A *route* of a lens (1.3) assigns inputs of a desk to fine pieces; "Route" at the head of a paragraph introduces a proof route. A *fence* is that of ActivationOfProjectedProductsPartIII §3.15. A *local world* (1.20) is not a world of PressureLawsAndTaggedPackets §1.5. A *voice* here is not a voice of the planned SimultaneousArithmeticRealizationPartV, and the quotes quote_E of PressureLawsAndTaggedPacketsPartIII §1.3 and of 1.19 are not the quotes of that roadmap. *Pools* are those of PressureLawsAndTaggedPacketsPartIII §1.3.
- **Reused letters.** Some letters carry several meanings, each fixed where it is introduced: p is a prime, a point of Mom or the endpoint of the full readout (2.6); q the parameter of Wet and of a tint, the endpoint of the quadratic readout, and in q₁ the first coordinate; d the threshold of a desk, the parameter of a halo or the slope of a literal read (4.15); b a band, a beat, a log (2.4) or a value of a focus; R the rates, the rows R(S, L), the third predicate of a trio (2.4) or an arena (4.17); K a number field or a sector; l the first entry of a chunk's shape or, in an entry (k, (r, l)), a lane.
- **Values and junk values.** [−∞, ∞] is Mathlib's `EReal`; engine costs, endpoints and quotes take values there, and the theorems say when they are real. Λ-masses are in [0, ∞]; a window has finite mass (ArithmeticTensorProductFormulaPartII §1.4(d)). ℤ/m is Mathlib's `ZMod`; a bit of ℤ/2 or ℤ/p is read in ℂ_p through its least nonnegative representative.
- **Universes.** Sets of labels, alphabets, index sets of fleets, desks and problems lie in the lowest universe; the index set of a pool lies in the next one, as in PressureLawsAndTaggedPacketsPartIII §1.3.
- **Formal statements.** The headline theorems (the bank inequality at one engine 2.7(f), banks from scenes 2.8(b), the shine theorem 3.13(b) and (d), and the radar 4.17, 4.17(f) and 4.18) are not statable at the pins: they rest on scenes, configurations, engines, arenas, activation problems and charts, which are carriers of other roadmaps and not of Mathlib or Tau Ceti, so they are stated in this README only. `Suggested.lean` states, with `sorry`, one step of the shine theorem that is statable there and is not one of the headline theorems: the separation of compact sets of lexicographically positive vectors in every dimension (3.12(c), `exists_one_le_linearMap_of_isCompact_lexPos`), which turns the lexicographic scores of 3.13 into real scores, with lex-positivity read through Mathlib's lexicographic order `Pi.Lex` on `Fin n → ℝ`. The numerical facts on bins (3.11(a) and (b)) are statements about real parameters alone and stay in this README. The file defines no sector, cone or angular measure, these being the objects of PressureLawsAndTaggedPacketsPartIV §5.10.

## Layer 1: stencils, desks, the bank class, chords, lenses

This layer defines the data of the bank inequality (stencils of a fleet on a frame, desks, the full and quadratic readouts and the bank class), the chord of a relation with the vanishing of products whose momenta miss a window, the glasses and lenses that cut windows into small pieces on which scores are nearly constant, and the tests, implementing tapes and quotes over every normed field (1.19) that the readouts and the bank inequality at one engine are written with, together with the local worlds, evaluation algebras, values, jobs and blocks behind them (1.20).

### 1.1 Stencils, desks, Full and Ask, the bank class

Let S be a scene, C a frame of S, F a fleet (Conventions) and G a set.

(a) A *stencil* J on C for F with tags in G consists of windows D(s) of C for the slots s and Z(j) for the entries j, tags tag(s) ∈ G, a relation edge(j; g, g′) on G for each entry, thresholds h_k for the chunks k, rates R(s) for the slots and a real q. For an entry j and slots s, t, has(j; s, t) means edge(j; tag s, tag t). *Scores* for J are real functions a_s and b_j on M_C, continuous on the closures of D(s) and Z(j), such that a_s(p) + a_t(r) = b_j(p + r) whenever kept(j; s, t), p ∈ D(s) and r ∈ D(t), and b_j(p + r) + 1 ≤ a_s(p) + a_t(r) whenever has(j; s, t) holds, kept(j; s, t) fails, p ∈ D(s), r ∈ D(t) and p + r ∈ Z(j). J is *good* if every window has compact closure; kept(j; s, t) implies has(j; s, t) and D(s) + D(t) ⊆ Z(j); scores exist; every h_k > 0; Wet(R, q) holds; and R(s) < mass(D(s)) for every slot s. Its *credit* is credit(J) = payoff(R, q, h).

(b) A *desk* L on C over a finite set I with tags in G consists of windows U(i), tags tag(i) ∈ G (i ∈ I) and one threshold d = d(L); its *cap* is cap(L) = Σ_i d·mass(U(i)). J *fits* L if every point of the closure of D(s) lies in some U(i) with tag(i) = tag(s), every h_k ≤ d, and d > 0.

(c) Let 𝔽 be a normed field, α a finite nonempty set and f_i : α → 𝔽 (i ∈ I). Full(L, f) is the finite multiset of the tests over 𝔽 (C, U(i), 0, f_i, d + 0·r), i ∈ I (1.19(a); for 𝔽 = ℂ_p the tests of PressureLawsAndTaggedPacketsPartIII §1.2(a)), the word being the leaf f_i; Ask(J, L, f) is that of the tests (C, Z(j), 0, song_j, h_k + 0·r) for the entries j of the chunks k, where song_j is the sum, over the ordered pairs (i, i′) of I with edge(j; tag i, tag i′), of the products (f_i cut U(i))·(f_i′ cut U(i′)). If c is a configuration on α that holds every f_i at core 0 and Valid(c, ts) for a finite multiset ts of tests on α over 𝔽, then Valid(c, ts + Full(L, f)) and Valid(c, ts + Ask(J, L, f)).

(d) Let K be a number field, H costs over (S, K), p a prime, v : K → ℂ_p a ring map and A an arena for H at v (PressureLawsAndTaggedPacketsPartIII §1.2(b)). A is a *bank* if for every frame C′, fleet F, finite set I, set G, good stencil J on C′ for F with tags in G and desk L on C′ over I with tags in G that J fits, every finite nonempty α, configuration c and finite multiset ts of tests on α with Valid(c, ts), and all f_i : α → ℂ_p held by c at core 0 with |f_i| ≤ 1:

      cost(c, ts + Full(L, f)) + credit(J) ≤ cost(c, ts + Ask(J, L, f)) + cap(L).

Route of (c) (T1). The new tests are held at their centre 0: the leaves of Full(L, f) and Ask(J, L, f) are the f_i, which c holds at core 0, and validity of c is that of (c, ts).

*Needs:* §1.19; ActivationOfProjectedProductsPartIII §2.18; PressureLawsAndTaggedPackets §§1.1 and 1.2; PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3; PressureLawsAndTaggedPacketsPartIII §1.2.

Locators: OAI26lib AX/Weave/Stencil.lean (Fleet.kept, Stencil, Desk, Stencil.has, Stencil.Scores, Stencil.Good, Stencil.Fits, Stencil.credit, Desk.cap), AX/Weave/Book.lean (Sheet.song, Sheet.full, Sheet.ask, Sheet.Full, Sheet.Ask, Sheet.full_valid, Sheet.ask_valid), AX/Bank/API.lean (Bank); (c) proved in the collection's Lean development. The manuscript gives pure tasks a cost with rules and the Wishart estimate (OAI26TSF Definition 8.44 and Theorem 8.45, p. 204); no section here defines the cost of a task. The bank inequality takes its place: the cap plays the role of the substitution rule, and the credit that of the Wishart bound in the regime of Wet only, the scalar case Σ_j R(x_j) ≤ 4q·R(y) carrying the loss 20q where the manuscript has hM(1 − M/B).

*Status:* definitions; (c) T1.

**Checks.**

- *Slots force inputs.* If F has a slot s, a good J fitting L needs I nonempty: R(s) > 0 by Wet, so mass(D(s)) > R(s) > 0, D(s) is nonempty, and a point of its closure lies in some U(i). For the empty fleet, credit(J) = 0 and Ask(J, L, f) = ∅, and the bank inequality compares the full readout with the cap alone.
- *A scalar chunk.* For one chunk (1, 1, 1) at q = 1/100 with R(x) = 1 and R(y) = 25, Wet holds (1 ≤ 4·0.01·25 = 1), payoff = (1 − 0.2)·1 = 0.8, and with the threshold h = 2 the credit is 1.6. With R(y) = 24 Wet fails, as 4·0.01·24 = 0.96 < 1.
- *kept is ordered.* For the chunk (1, 1, 1) and its entry j, kept(j; x, y) holds for the slots x = x(0, 0) and y = y(0, 0), and kept(j; y, x) does not: a kept pair puts its x-slot first. A stencil whose kept pairs were unordered would ask exact additivity of the scores twice for one product.

### 1.2 Chords and products that miss a window

**Statement.**

(a) For a relation e on a finite set I and x : I → A, A a commutative ring, the *chord* is chord_e(x) = Σ over the pairs (i, i′) with e(i, i′) of x_i·x_i′.
- (i) If φ : I → I′ and e′ is a relation on I′ with e(i, i′) ⇔ e′(φi, φi′), and y_b = Σ_(φi = b) x_i, then chord_e′(y) = chord_e(x).
- (ii) For relations t ⊆ e, chord_t + chord_(e∖t) = chord_e.
- (iii) For every entry j of a fleet and every w from the slots to A, chord of kept(j; ·, ·) at w is emit_j(w), the product of ActivationOfProjectedProductsPartIII §3.15.
- (iv) In an ultrametric normed ring, if val(x_i) ≥ 0, val(y_i) ≥ 0 and val(x_i − y_i) ≥ a for all i, then val(chord_e x − chord_e y) ≥ a.

(b) Let e_U = e_(F,U) be an action of S on a commutative algebra A over a commutative ring (PressureLawsAndTaggedPacketsPartV §2.3(b)): linear maps with the algebraic laws of the projections of a signal model of PressureLawsAndTaggedPackets §1.3 and no norm. If U and V are windows of F, W a cell, (U + V) ∩ W = ∅, e_U x = x and e_V y = y, then e_W(xy) = 0. If U, V, W, G and H are cells, a > 0, W ⊆ {q₁ > a}, U, V ⊆ {q₁ > −a/4}, and r ∈ U, s ∈ V, r + s ∈ W imply r ∈ G and s ∈ H, then e_W(e_U x·e_V y) = e_W(e_(G∩U) x·e_(H∩V) y) for all x, y ∈ A.

The signal models of PressureLawsAndTaggedPackets §1.3 and of PressureLawsAndTaggedPacketsPartIII §1.1, and the evaluation algebras A_W(x) of 1.20, are such actions.

Route (T1).
- (a)(i) Group the pairs (i, i′) by (φi, φi′): the pairs over (b, b′) contribute x-sums whose product is y_b·y_b′, and the hypothesis says that e′(b, b′) holds exactly when e holds on each of them. (ii) The pairs of e are the disjoint union of those of t and of e ∖ t. (iii) i ↦ (x_k(i, l), y_k(r, i)) is a bijection from the columns of the chunk onto the kept pairs of j = (k, (r, l)), and emit_j(w) is the sum of the products w(x_k(i, l))·w(y_k(r, i)). (iv) x_i x_i′ − y_i y_i′ = (x_i − y_i)·x_i′ + y_i·(x_i′ − y_i′), each term of valuation ≥ a, and the ultrametric inequality over the finite sum.
- (b), first claim. If U or V is empty, x or y is 0. Otherwise U + V is open (Mathlib `IsOpen.add_left`), convex (Mathlib `Convex.add`) and lies in {q₁ > a_U + a_V}, the left ends of the bands of U and V. Separate it from the convex set W by a half-space {f < c} ⊇ U + V with W ∩ {f < c} = ∅ (Mathlib `geometric_hahn_banach_open`). L′ = {q₁ > a_U + a_V} ∩ {f < c} is a cell not containing 0 (two cuts, the first with nonzero constant, the second allowed since 0 ∉ {q₁ > a_U + a_V}), U + V ⊆ L′ and L′ ∩ W = ∅. The products law gives e_L′(xy) = xy, so e_W(xy) = e_W(e_L′(xy)) = e_(W∩L′)(xy) = 0.
- (b), second claim. First, e_W(xy) = 0 whenever e_U x = x, e_V y = y for cells U, V ⊆ {q₁ > −a/4} with (U + V) ∩ W = ∅: split x and y by the cut at q₁ = a/2 (the cut law); a product with a factor fixed by the part {q₁ > a/2} has its momenta in the cell {q₁ > a/4}, which avoids 0, and vanishes under e_W by the separation above; the product of the two lower parts has its momenta in {q₁ < a}, disjoint from W ⊆ {q₁ > a}. Then induct over the cuts that define G, and then H: at each cut the piece of U outside the cut, paired with V, has its sums outside W by hypothesis, so its contribution vanishes by the first step.

*Needs:* ActivationOfProjectedProductsPartIII §§2.18 and 3.15; PressureLawsAndTaggedPacketsPartV §2.3; PressureLawsAndTaggedPackets §§1.1 and 1.3; Mathlib `geometric_hahn_banach_open`, `IsOpen.add_left`, `Convex.add`, `IsUltrametricDist`.

Locators: OAI26lib AX/Weave/Chord.lean (chord and its laws), AX/Weave/High.lean, AX/Bank/Loud.lean (the kept chord as emit), AX/Burn/Hydro.lean (Fleet.emit), AX/Weave/Miss.lean (taking an action of RC/Spectrum/Action.lean), AX/Weave/Local.lean; proved in the collection's Lean development.

*Status:* T1.

**Checks.**

- *The renaming hypothesis is needed.* For I = {1, 2}, φ constant onto one point b and e′ = {(b, b)}: with e the full relation on I, chord_e(x) = (x₁ + x₂)² = y_b² = chord_e′(y); with e the equality relation, the hypothesis of (i) fails at (1, 2) and chord_e(x) = x₁² + x₂², which differs from (x₁ + x₂)² at x = (1, 1) in A = ℤ.
- *An integral witness for (iv).* In ℂ_2, x = (1) and y = (3) on one index with e = {(1, 1)}: val(x − y) = val(−2) ≥ log 2, and chord_e x − chord_e y = 1 − 9 = −8, of valuation 3·log 2 ≥ log 2. Without the hypotheses val(x_i), val(y_i) ≥ 0 the claim fails: x = (2 + 1/4) and y = (1/4) have val(x − y) = val(2) ≥ log 2, but x² − y² = 5, of norm 1, so val(x² − y²) ≥ log 2 fails.

### 1.3 Glasses and lenses

**Statement.**

(a) A *glass* of a window U of a frame is finitely many windows U_i ⊆ U with points p_i ∈ U_i such that Σ_i mass(U_i) ≤ mass(U) and e_U x = Σ_i e_(U_i) x for every action of the scene (1.2(b)) and every x.

(b) If U has compact closure and ε > 0, U has a glass with U_i ⊆ B(p_i, ε). If moreover s is continuous on the closure of U and (H_k) is an open cover of that closure, U has a glass with |s − s(p_i)| ≤ ε on U_i and every U_i inside some H_k.

(c) A *lens* N of a stencil J is a glass of every D(s) and of every Z(j); its pieces of the slot windows are the *fine pieces* σ of the slot s, with window span(σ), and its pieces of the entry windows the *zoom pieces* ζ of the entry j, with window pan(ζ). Hits(ζ; σ, τ) means that (span σ + span τ) ∩ pan ζ ≠ ∅. A *route* of N to a desk L is an index(σ) ∈ I for every fine piece σ of s with tag(index σ) = tag(s) and span σ ⊆ U(index σ). A *focus* of N with gap d and error δ is reals a_σ ≥ d and b_ζ such that |a_σ + a_τ − b_ζ| ≤ δ on hits with kept(j; s, t), and b_ζ + d − δ ≤ a_σ + a_τ on hits with has(j; s, t) and not kept(j; s, t), σ, τ being fine pieces of s, t and ζ a zoom piece of j.

(d) If J is good and fits L and δ > 0, some lens of J has a route to L and a focus with gap d(L) and error δ.

Route (T1).
- (a)–(b) Cut U by hyperplanes: a cut of a window by any affine hyperplane gives cells, since 0 ∉ U, and projections add, by the cut law. The pieces are disjoint open subsets of U, so Σ mass(U_i) ≤ mass(U) by the additivity of Λ, which is finite on U (ArithmeticTensorProductFormulaPartII §1.4(d)). The compact set {(x, y) ∈ closure(U)² : |x − y| ≥ ε} is covered by the open sets of the pairs separated by one hyperplane, so finitely many hyperplanes separate every two points at distance ≥ ε; the nonempty pieces have diameter < ε, and p_i is any point of a piece (empty pieces are dropped). For the second claim take ε below a modulus of uniform continuity of s on the compact closure (Mathlib `IsCompact.uniformContinuousOn_of_continuous`) and below a Lebesgue number of the cover (Mathlib `lebesgue_number_lemma_of_metric`).
- (d) Let d = d(L) and take scores a, b of J. Apply (b) with ε = δ/3 to the functions d·a_s on the slot windows, with the cover by the open U(i) of the tag of s (fit), and to d·b_j on the entry windows. Put m_σ = d·a_s(p_σ), n_ζ = d·b_j(p_ζ), B ≤ every m_σ, a_σ = m_σ + d − B ≥ d and b_ζ = n_ζ + 2(d − B). A hit gives p ∈ span σ, r ∈ span τ with p + r ∈ pan ζ, so a_σ + a_τ − b_ζ = d·(a_s(p) + a_t(r) − b_j(p + r)) up to three errors of δ/3: exact additivity on kept pairs gives |·| ≤ δ, and the gap 1 of the scores gives ≥ d − δ on the others.

*Needs:* §§1.1 and 1.2; PressureLawsAndTaggedPackets §§1.1 and 1.2; ArithmeticTensorProductFormulaPartII §1.4; Mathlib `IsCompact.uniformContinuousOn_of_continuous`, `lebesgue_number_lemma_of_metric`.

Locators: OAI26lib AX/Weave/Glass.lean, AX/Weave/Lens.lean; proved in the collection's Lean development.

*Status:* T1.

**Checks.**

- *The trivial glass.* U itself with any point p ∈ U is a glass, with equality of masses; it satisfies the first claim of (b) only when U ⊆ B(p, ε), which is why (b) cuts.
- *The gap survives the errors.* With d = 1, δ = 0.3 and scores a_s = a_t = 1, b_j = 1 on a non-kept present pair, the gap is 1 + 1 − 1 = 1; the focus asks b_ζ + 1 − 0.3 ≤ a_σ + a_τ, and the shifts a_σ = m_σ + d − B, b_ζ = n_ζ + 2(d − B) keep it, as both sides move by 2(d − B).

### 1.19 Tests, implementing tapes and quotes over a normed field

Let S be a scene, 𝔽 a normed field, K a field, v : K → 𝔽 a ring map and α a finite nonempty set. PressureLawsAndTaggedPacketsPartIII §§1.2(a) and 1.3 define tests, validity, Meets, implementing tapes and quotes for a number field K and v : K → ℂ_p; this section states them over every normed field, the generality at which 1.1(c) and 2.4–2.7 use them. It belongs to Layer 1 of PressureLawsAndTaggedPacketsPartIII, beside its §§1.2 and 1.3. Local worlds, trials, evaluable signals, steepness along fences, the projections e_(F,U), values and profiles are those of 1.20. The definitions are these.
- *Tests over 𝔽.* A test on α over 𝔽 is t = (F, U, x, w, h, d): a frame F, a window U of F, a centre x ∈ ℝ, a word w on α over 𝔽 (PressureLawsAndTaggedPacketsPartIII §1.1) and reals h, d, the target being r ↦ h + d·r. A configuration c on α holds t if it holds every leaf of w at core(x) (PressureLawsAndTaggedPacketsPartII §1.2); for a finite multiset ts of tests, Valid(c, ts) holds when c is valid and holds every member of ts. For a function N on the words on α over 𝔽, Meets(N, w, F, U, g) holds when N(w cut V) ≤ e^(−β) for every cell V ⊆ U and every real β with β ≤ g(q₁) on V.
- *Prepared probes and final taps.* Tapes are those of PressureLawsAndTaggedPacketsPartII §1.5 on the rows R(S, 𝔽) (Conventions). For a test t = (F, U, x, w, h, d) on α over 𝔽, a *prepared probe* for t at v is a physical tape p with a signal z whose variables are variables of p, such that for every finite nonempty set β, surjection g : β → α and local world W′ = (c′, u′, E′) on β whose configuration c′ holds every leaf of w∘g at core(x):
  - if g*p and u′ have no variable in common, then E′(c′, u′ + g*p) = E′(c′, u′);
  - if g*p ≤ u′, then in W′ the signal z∘g is evaluable at every centre, val(x, z∘g) is e_(F,U) of the value at x of w∘g, and z∘g is steep at x along every fence of a finite sequence of fences of F that cuts U out of M_F (starting from M_F, each fence cuts the cell reached, as in PressureLawsAndTaggedPackets §1.1, and the last cell is U), one fence of the sequence having γ < 0.

  The *final tap* of (t, z) is the tape whose one extra is the tap of z at the constant sequence of the pair (core(x + d), h) (PressureLawsAndTaggedPacketsPartII §1.5).
- *Implementing tapes.* The implementing tapes at v of the finite multisets of tests on α over 𝔽 are given by the smallest relation such that the empty tape implements the empty multiset; p plus the final tap of (t, z) implements {t} whenever p is a prepared probe for t with signal z; and p + q implements ts + us whenever p implements ts, q implements us and p and q have no variable in common. This is the construction named in PressureLawsAndTaggedPacketsPartIII §1.3, read over 𝔽.
- *Quotes.* For an engine E over R(S, 𝔽) at v (PressureLawsAndTaggedPacketsPartII §1.5) and a configuration c on α, quote_E(c, ts) = E(c, t) ∈ [−∞, ∞] for an implementing tape t of ts.

For 𝔽 = ℂ_p and K a number field these are the tests, validity, Meets, implementing tapes and quotes of PressureLawsAndTaggedPacketsPartIII §§1.2(a) and 1.3.

**Statement.** Let E be an engine over R(S, 𝔽) at v, c a configuration on α and ts a finite multiset of tests on α over 𝔽.

(a) For every finite set D of row names, ts has an implementing tape none of whose variables lies in D, and every implementing tape is a physical tape.

(b) If Valid(c, ts), all implementing tapes of ts give E the same value at c, so that quote_E(c, ts) is well defined.

(c) If Valid(c, ts), then E(c, empty tape) ≤ quote_E(c, ts).

(d) *Implementing tapes make held tests pass.* Let W = (c′, u, E′) be a local world on α and p an implementing tape of ts with p ≤ u. Then Meets(profile of W at x_t, w_t, F_t, U_t, r ↦ h_t + d_t·r) for every test t = (F_t, U_t, x_t, w_t, h_t, d_t) of ts that c′ holds.

(e) *Further implementing tapes.* Let W = (c′, u, E′) be a local world on α, p an implementing tape of ts that has no variable in common with u, and suppose that c′ holds every test of ts. Then E′(c′, u) ≤ E′(c′, u + p). If moreover q ≤ u for an implementing tape q of a finite multiset us of which every test of ts is a member, then E′(c′, u + p) = E′(c′, u).

Route (T2), the library's steps.
- (a) Induction on ts. For each test a prepared probe is built on physical names outside D and outside the names of the probes built for the earlier tests: a block of the job with the test's word and centre, these names to avoid and the empty seed (1.20), compiled along the word and projected to U along fences that cut U out of M_F, among them the west fence west(a_b) of a band b with U ⊆ slab(b) (ActivationOfProjectedProductsPartIII §3.15), whose level −a_b is negative (RC/Virtual/Probe.lean, prepare; RC/Virtual/Block.lean, Block.first, Block.compile, Block.project). Its final tap has no variable besides those of the signal, so the sum is physical and avoids D (RC/Virtual/Implement.lean, implement_fresh, Prep.footprint, Impl.physical).
- (d) Induction on the implementation. At one test t with prepared probe p₀ and signal z, p₀ ≤ p ≤ u, so the second clause of preparation, for g the identity, says that z is evaluable at every centre with val(x, z) = e_(F,U)(value at x of w); then e_(F,V)(val(x, z)) is the value at x of w cut V for every cell V ⊆ U. The final tap of (t, z) lies in u, so W taps z at the pair (core(x + d), h), and this tap bounds the projections: ‖e_(F,V)(val(x, z))‖ ≤ e^(−β) for every cell V ⊆ U and every real β with β ≤ h + d·q₁ on V (RC/Virtual/Probe.lean, Prep.here, World.Output.sub, World.Output.pass; RC/Virtual/Implement.lean, Impl.pass).
- (e) Induction on the implementation, the local world growing by the tapes already added. At one test t with prepared probe p₀ and signal z: the first clause of preparation, for g the identity, gives E′(c′, u + p₀) = E′(c′, u), and the final tap does not lower the cost, by the law mono_tap of engines (PressureLawsAndTaggedPacketsPartII §1.5) (Impl.mono). Under the second hypothesis t is a member of us and q ≤ u + p₀, so by (d) the profile of the local world (c′, u + p₀, E′) at x meets the target of t; and then the final tap costs nothing: for a signal with the second property of preparation, the tap guarded by the fences that cut out U costs at most mass(U)·a + moment(U)·b when a + b·q₁ ≥ 0 on U and the projections meet the target r ↦ (h − a) + (d − b)·r, and here a = b = 0 (RC/Virtual/Probe.lean, World.Output.buy; RC/Virtual/Fence.lean; RC/Virtual/Implement.lean, Prep.buy, Impl.dup_le).
- (c) The first claim of (e) for the local world (c, empty tape, E), c being good as it is valid (quote_lower).
- (b) For implementing tapes t and t′ of ts take, by (a), a third one t″ with no variable in common with t or t′. In the local world (c, t, E), t being physical by (a), the second claim of (e) for q = t and us = ts gives E(c, t + t″) = E(c, t); in the local world (c, t″, E) it gives E(c, t″ + t) = E(c, t″). So E(c, t) = E(c, t″), and likewise E(c, t′) = E(c, t″) (Impl.dup, Impl.uniq_disj, Impl.uniq, Impl.quote).

*Needs:* §1.20; PressureLawsAndTaggedPackets §1.1; PressureLawsAndTaggedPacketsPartII §§1.2 and 1.5; PressureLawsAndTaggedPacketsPartIII §§1.1, 1.2 and 1.3; ActivationOfProjectedProductsPartIII §3.15; Mathlib `EReal`.

Locators: OAI26lib RC/Spectrum/Test.lean (ATest, Meets, ATest.Held, Valid, for words with coefficients in any type), RC/Virtual/Names.lean (Row), RC/Virtual/Probe.lean (Test, World.Output, Prep, prepare, finalTape, Prep.here, World.Output.sub, World.Output.pass, World.Output.buy), RC/Virtual/Block.lean (Block.first, Block.compile, Block.project), RC/Virtual/Implement.lean (Impl, Prep.footprint, implement_fresh, implement, Impl.physical, Impl.pass, Prep.buy, Impl.mono, Impl.dup_le, Impl.dup, Impl.uniq_disj, Impl.uniq), RC/Virtual/Quote.lean (quote, Impl.quote, quote_lower), all for a normed field L, a field K and v : K →+* L; (a)–(e) proved in the collection's Lean development.

*Status:* definitions; (a)–(e) T2.

**Checks.**

- *The empty multiset.* The empty tape implements the empty multiset of tests, so for a valid c, (b) gives quote_E(c, ∅) = E(c, empty tape), and (c) holds with equality. A definition of quotes that added a fixed preparation tape to every implementation would charge the empty multiset the cost of that tape, against the clause base of the arena of a pool (PressureLawsAndTaggedPacketsPartIII §1.3, route of (a), step 1).
- *A test needs its final tap.* An implementing tape of a single test t contains the final tap of t, so it is not the empty tape. The model in which every multiset of tests is implemented by the empty tape satisfies (a)–(c), with quote_E(c, ts) = E(c, empty tape) for every ts, and (d) excludes it: for a test with d = 0 and every height h, that model would give ‖value at x of w cut V‖ ≤ e^(−h) for every cell V ⊆ U in every local world whose configuration holds the test, so a local world in which such a value has norm m > 0 refutes it at every h > −log m.

### 1.20 Local worlds, evaluation algebras, values and blocks

Let S be a scene, 𝔽 a normed field, K a field, v : K → 𝔽 a ring map and R = R(S, 𝔽) the rows (Conventions); tapes and engines over R at v are those of PressureLawsAndTaggedPacketsPartII §1.5, and physical tapes, the order t ≤ u and pull-backs are those of the Conventions. The objects of this section are those behind the arena of a pool of PressureLawsAndTaggedPacketsPartIII §1.3, which its route names by library locator; they are defined here. The definitions are these.

*Naming.* The library fixes an injective map name from the pairs (z, s) of a signal z on a finite set and a sequence s of splits on sites into Aux; the statements of this roadmap use only that it is injective and that its values are not physical names.

*Local worlds and taps.* A *local world* W on a finite nonempty set α is (c, t, E): a good configuration c, a physical tape t and an engine E over R at v. A tape u is *admissible* for W if t ≤ u, every physical variable of u is a variable of t, and a name name(z, s) is a variable of u only if split(name(z, s), z, s) is an extra of u. For a good configuration d and a physical tape w, Bound(d, w; u, β) means E(d, u + w) ≤ E(c, u) + β. W *taps* a signal z at a sequence p = (p_n) of pairs on sites, Tap_W(z, p), if for all such d and w, every admissible u and every real β: Bound(d, w; u, β) holds as soon as Bound(d, w; u′, β) holds for every admissible u′ ≥ u with Has(u′, n, z, p_n) for all large n (PressureLawsAndTaggedPacketsPartII §1.5).

*The evaluation algebra.* A signal z is *evaluable* at x ∈ ℝ if Tap_W(z, (core x, a)) for some real a, the sequence being constant. The evaluable signals at x form an 𝔽-algebra with the seminorm z ↦ inf{e^(−a) : Tap_W(z, (core x, a))}; its quotient A_W(x) by the elements of seminorm 0 (Mathlib `SeparationQuotient`) is an ultrametric normed commutative 𝔽-algebra with ‖1‖ ≤ 1 and ‖y^n‖ = ‖y‖^n for n ≥ 1. val_W(x, z) ∈ A_W(x), written val(x, z) when W is named, is the class of z if z is evaluable at x and 0 otherwise; bounds val(·) ≥ a are bounds on its norm (Conventions).

*Supports and projections.* For a fence (u, γ) of a frame F, with side {k : ⟨u, k⟩ < γ} (ActivationOfProjectedProductsPartIII §3.15), z is *steep* at x along it if Tap_W(z, (site_F(n·u + x·H), a − n·γ)_n) for some real a; the *region* of a finite set s of fences is the intersection of their sides, and z is *guarded* by s if along each fence of s it is steep at some x. For U ⊆ M_F, Supp(x, F, U) is the set of y ∈ A_W(x) such that every finite set s of fences with U ⊆ region(s) has an evaluable z with val_W(x, z) = y that is steep at x along every fence of s. For a cell U, e_(F,U) is the unique linear map of A_W(x) that fixes Supp(x, F, U) and sends Supp(x, F, V) into Supp(x, F, V ∩ U) for every cell V. With these maps A_W(x) is an action of S over 𝔽 (PressureLawsAndTaggedPacketsPartV §2.3(b)) whose maps at cells are contractions: it has the laws of a signal model of PressureLawsAndTaggedPacketsPartIII §1.1 except completeness.

*Values and profiles.* A *retraction* at x is a map r : α → α that c holds at core(x) with g∘r = g for every g : α → 𝔽 that c holds at core(x); one exists, and the library chooses one. The value at x of a word on α over 𝔽, for a retraction r, is defined by induction: a leaf f is sent to val_W(x, f∘r), f∘r read as a constant signal; sums and products of words to sums and products of values; and the cut of a word by (F, U) to e_(F,U) of its value. The *profile* of W at x is w ↦ ‖value at x of w‖.

*Jobs, trials and blocks.* A *job* J on α is a word w_J, a centre x_J ∈ ℝ, a finite set of names to avoid and a seed tape. A *trial* of J is a finite nonempty set β, a surjection g : β → α and a local world (c′, t′, E′) on β such that c′ holds every leaf of w_J∘g at core(x_J). A *block* B of J is a physical tape tape(B), none of whose variables is to be avoided, such that E′(c′, t′ + g*tape(B)) = E′(c′, t′ + g*seed) for every trial with used(t′) ∖ used(seed) disjoint from used(tape(B)), g* being the pull-back of tapes; B ≤ B′ means tape(B) ≤ tape(B′), and a trial *has* B if g*tape(B) ≤ t′.

*Needs:* PressureLawsAndTaggedPackets §§1.1 and 1.3; PressureLawsAndTaggedPacketsPartII §§1.2 and 1.5; PressureLawsAndTaggedPacketsPartIII §1.1; PressureLawsAndTaggedPacketsPartV §2.3; ActivationOfProjectedProductsPartIII §3.15; Mathlib `SeparationQuotient`, `MvPolynomial`.

Locators: OAI26lib RC/Virtual/Names.lean (Row, key, name, name_inj, not_rows), RC/Virtual/Acquire.lean (Physical, World, World.Ok, World.Bound, World.Tap), RC/Virtual/Evaluation.lean (World.Eval; World.A, a separation quotient), RC/Virtual/Yard.lean, RC/Virtual/Fence.lean (Fence, region, Away, Path, World.Steep, World.Keeps, World.Guard), RC/Virtual/Band.lean, RC/Virtual/Project.lean, RC/Virtual/Execute.lean, RC/Virtual/Multiply.lean, RC/Virtual/Value.lean (selector, pick, value, profile, value_leaf), RC/Virtual/Pull.lean (copy, Own, Apart), RC/Virtual/Block.lean (Job, Trial, Block, Trial.Has), all for a normed field L, a field K and v : K →+* L; the facts stated with the definitions (the normed algebra A_W(x), the existence and uniqueness of the projections e_(F,U) and the laws of an action, the existence of a retraction) are proved in the collection's Lean development.

*Status:* definitions.

**Checks.**

- *The completion is not taken.* A_W(x) is the separation quotient of the evaluable signals with the tap seminorm, not its completion; the signal models of PressureLawsAndTaggedPacketsPartIII §1.1 are complete, which is why A_W(x) is said to have their laws "except completeness".

### Examples

A scalar chunk with its credit (1.1, Checks); a chord under a renaming that fails the hypothesis (1.2, Checks); the trivial glass (1.3, Checks); the quote of the empty multiset of tests and a test without its final tap (1.19, Checks); the separation quotient that is not completed (1.20, Checks).

### Dependencies

1.1 needs 1.19, ActivationOfProjectedProductsPartIII §2.18, PressureLawsAndTaggedPackets §§1.1 and 1.2, PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3 and PressureLawsAndTaggedPacketsPartIII §1.2. 1.2 needs ActivationOfProjectedProductsPartIII §§2.18 and 3.15, PressureLawsAndTaggedPacketsPartV §2.3 and PressureLawsAndTaggedPackets §§1.1 and 1.3. 1.3 needs 1.1, 1.2, PressureLawsAndTaggedPackets §§1.1 and 1.2 and ArithmeticTensorProductFormulaPartII §1.4. 1.19 needs 1.20, PressureLawsAndTaggedPackets §1.1, PressureLawsAndTaggedPacketsPartII §§1.2 and 1.5, PressureLawsAndTaggedPacketsPartIII §§1.1, 1.2 and 1.3 and ActivationOfProjectedProductsPartIII §3.15. 1.20 needs PressureLawsAndTaggedPackets §§1.1 and 1.3, PressureLawsAndTaggedPacketsPartII §§1.2 and 1.5, PressureLawsAndTaggedPacketsPartIII §1.1, PressureLawsAndTaggedPacketsPartV §2.3 and ActivationOfProjectedProductsPartIII §3.15.

## Layer 2: the bank inequality at one engine; banks from scenes

This layer proves the bank inequality one hydro engine at a time: reaches and the midpoint step of a convex engine, dials that buy valuation bounds at the price of window masses, the reels and rigs of a stencil and a desk, and tickets, whose midpoints let the score error of a lens tend to 0. Means of engines then give banks, and the engines of a formula give banks from every scene with modular prices.

### 2.4 Stages, reaches and the midpoint step

Let 𝔽 be a normed field, K a field, v : K → 𝔽 a ring map, R = R(S, 𝔽) the rows (Conventions), E an engine over R at v (PressureLawsAndTaggedPacketsPartII §1.5) and c a good configuration on a finite nonempty set α. The *stage* T = (c, E) prices a tape t by cost(t) = E(c, t) ∈ [−∞, ∞]. As in the Conventions, a tape is *physical* if all its variables are physical names, and t ≤ u means u = t + w for a tape w; a *log* is a physical tape. The definitions are these.
- Keeps(b, t), for logs b ≤ t: cost(b + w) ≤ cost(t + w) for every log w whose variables avoid used(t) ∖ used(b).
- Reach(b, β, P), for a log b, a real β and a predicate P on logs: some log t ≥ b has Keeps(b, t), cost(t) ≤ β and P(u) for every log u ≥ t.
- A *command* for P at b is a tape w with used(w) ⊆ used(b), cost(u) ≤ cost(u + w) for every tape u, P(u) for every log u ≥ b with w ≤ u, and cost(t + w) ≤ cost(t) for every log t ≥ b such that P holds at every log u ≥ t.
- A *trio* (P, Q, R) at b is three commands p, q, r for P, Q, R at b with Mix_(1/2)(p, q, r) (PressureLawsAndTaggedPacketsPartII §1.5).

**Statement.**

(a) If w is a command for P at b, then Reach(b, β, P) holds if and only if cost(b + w) ≤ β.

(b) If w is a command for P and w′ one for Q at b, then w + w′ is a command for P ∧ Q at b; the empty tape is a command for the true predicate. Trios at b combine by conjunction, (P, Q, R) and (P′, Q′, R′) giving (P ∧ P′, Q ∧ Q′, R ∧ R′), and so do finite families of trios.

(c) If Reach(b, β, P), Reach(b, β′, Q), (P, Q, R) is a trio at b and cost(b) > −∞, then Reach(b, (β + β′)/2, R).

Route (T1).
- (a) If t witnesses Reach(b, β, P), then cost(b + w) ≤ cost(t + w) by Keeps (w is a log, its variables lie in used(b)), ≤ cost(t) by the last clause of a command, ≤ β. Conversely t = b + w is a log with Keeps(b, t) (the monotonicity clause of the command), cost ≤ β and P on every log above it.
- (b) The four clauses add: used(w + w′) is the union, monotonicity composes, achievement holds for each part, and installation is done for w′ on the log t + w and then for w; Mix_(1/2) is closed under sums.
- (c) By (a) cost(b + p) ≤ β and cost(b + q) ≤ β′; both are ≥ cost(b) > −∞ by monotonicity, hence real. Mix_(1/2)(b + p, b + q, b + r) and the convex law of the engine at the configurations (c, c, c) give cost(b + r) ≤ (cost(b + p) + cost(b + q))/2 ≤ (β + β′)/2, and (a) for r concludes.

*Needs:* ActivationOfProjectedProductsPartIII §3.15; PressureLawsAndTaggedPacketsPartII §§1.2 and 1.5; Mathlib `EReal`.

Locators: OAI26lib AX/Chorus/Base.lean (Theater, Log, Theater.Keeps, Theater.Reach, Theater.Cmd, Cmd.add, Cmd.sum, Cmd.iff, Theater.Trio, Trio.and, Trio.all, Reach.mid); RC/Virtual/Names.lean (Row, rows), RC/Virtual/Acquire.lean (Physical), RC/Virtual/Implement.lean; proved in the collection's Lean development. The manuscript uses convexity under translation and boundedness on a half-line (OAI26TSF §8.6, from p. 205); the route uses midpoint convexity of the engine.

*Status:* T1.

**Checks.**

- *The empty command.* The empty tape is a command for the true predicate at every b, and (a) reads: Reach(b, β, true) if and only if cost(b) ≤ β. The forward direction is the clause Keeps(b, t) applied to the empty log w, cost(b) ≤ cost(t); a reach defined without Keeps would not give it.
- *The finiteness hypothesis in (c).* The midpoint of β and β′ needs real costs: if cost(b) = −∞ and cost(b + p) = −∞, the convex law, which asks real values, says nothing about cost(b + r).

### 2.5 Dials and amplification

Let 𝔽, K, v and R be as in 2.4, and S a scene. Local worlds, taps, evaluable signals, the evaluation algebras A_W(x), steepness, guards and regions, the projections e_(F,U), values, profiles, jobs, trials and blocks are those of 1.20. The definitions are these.

*Voices, dials and rehearsals.* At a log u the stage T = (c, E) of 2.4 has the local world W_u = (c, u, E). A *voice* x assigns to every log u an element x(u) ∈ A_(W_u)(0). A *dial* for x on U ⊆ M_C at the log b is a signal z with vars(z) ⊆ used(b) and a finite set s of fences with region(s) ⊆ U, one of them with γ < 0, such that for every log u ≥ b, in W_u, z is evaluable at 0 with val(0, z) = x(u) and is guarded by s. A *rehearsal* is a job J such that c holds the leaves of w_J at core(x_J), with a block first of J. A set 𝒮 of blocks is *large* if every block B ≥ first has a block A ≥ B with G ∈ 𝒮 for every block G ≥ A; the large sets form a proper filter. A voice x has a *cue* on a block B if some signal z with vars(z) ⊆ used(tape(B)) and some real a have Tap_(W′)(z∘g, (core 0, a)) in every trial (β, g, W′) that has B, and val(0, z) = x(u) in W_u for every log u ≥ tape(B); x is *played* if the blocks on which it has a cue form a large set.

*Passes, Shines and Amplifies.* For a finite multiset qs of tests, Passes(qs)(u) means Meets(profile of W_u at x_t, w_t, F_t, U_t, r ↦ h_t + d_t·r) for every test t = (F_t, U_t, x_t, w_t, h_t, d_t) of qs, tests and Meets being those over 𝔽 (1.19). endpoint(ts, qs) = quote_E(c, ts + qs), the value of E at c and an implementing tape of ts + qs (1.19). For a cage on slot windows D with slot rows f (ActivationOfProjectedProductsPartIII §3.15), sw_s(u) = val(0, spawn_s) in W_u, spawn_s being the slot signal of f there; Shines(a, h)(u) means val(sw_s(u)) ≥ a for every slot s and val(emit_j(sw(u))) ≥ 2a + h_k for every entry j of the chunk k. Amplifies(ts, D, f, b) means: cost(b) > −∞; Reach(b, x, Passes(qs)) whenever Valid(c, ts + qs) and endpoint(ts, qs) ≤ x; and endpoint(ts, qs) + Σ_s a·mass(D(s)) + payoff(R, q, h) ≤ x whenever Valid(c, ts + qs), Wet(R, q), R(s) < mass(D(s)) for every slot, a ≥ 1, h ≥ 0 and Reach(b, x, Passes(qs) ∧ Shines(a, h)).

**Statement.**

(a) A dial for x at b gives the trio (val x ≥ a, val x ≥ a′, val x ≥ (a + a′)/2) at b, for all reals a, a′.

(b) If Reach(b, β, P), x has a dial on a window U at b, val(x(u)) ≥ 0 for every log u ≥ b, and a ≥ 0, then Reach(b, β + a·mass(U), P ∧ val(x) ≥ a). For finitely many voices x_i with dials on windows U_i and a_i ≥ 0 under the same hypotheses, Reach(b, β + Σ_i a_i·mass(U_i), P ∧ ⋀_i val(x_i) ≥ a_i).

(c) *Lift.* Let E be a hydro engine (ActivationOfProjectedProductsPartIII §3.15), Valid(c, ts), cost(0) > −∞, a cage on slot windows D, and w a word whose leaves c holds at core 0. There are a rehearsal with word w and centre 0 and slot rows f, a map from the slots to R, with ignite_f ≤ tape(first) such that the blocks B with ignite_f ≤ tape(B) and Amplifies(ts, D, f, tape(B)) form a large set. In every rehearsal: the value at 0 of a word is played if in every trial the configuration holds its pulled-back leaves at core 0, so, at the centre 0, for every word in the leaves of w_J; sw_s is played if ignite_f ≤ tape(first) for a cage on D; played voices are closed under sums, differences, products and cuts by cells; and for a played x and a window U, the blocks B such that x cut to U has a dial on U at every log b ≥ tape(B) form a large set.

(d) *Choice of retraction.* For a word all of whose leaves c holds at core(x), the value at x does not depend on the retraction.

Route (T2), the library's steps.
- (a) The command for val x ≥ a is one tap of z at the constant pair (core 0, a). Three such taps at a, a′ and (a + a′)/2 satisfy Mix_(1/2) (PressureLawsAndTaggedPacketsPartII §1.5). A guarded tap is free at a level that the value already has, which is the installation clause.
- (b) The guarded tap at level a is charged at most a·mass(U): the guard improves the tap through the books of its fences, whose bills tend to a times the mass of a window containing their region (RC/Virtual/Yard.lean, RC/Virtual/Fence.lean); induction over the family.
- (c) Tests are bought by a fresh implementing tape (1.19(a)), whose presence makes every later profile meet their targets (1.19(d)), and are free once they pass in every extension (1.19(e); AX/Chorus/Tests.lean, Theater.enter and Theater.pay_pass). The blocks of a rehearsal strip their preparation down to the seed. Installing slot variables is free by the blank law of a hydro engine. The first clause of Amplifies follows by stripping to the seed, the second by buying the tests, and the last by the earn law of a hydro engine on the installation plus the literal flash, whose taps are commands for Shines. For the lift: implement ts, choose fresh physical slot rows, distinct for distinct slots (the physical names are infinitely many), and take as seed the implementation plus the installation. Cues come from compiling and projecting blocks.
- (d) T1: g∘r = g for every g that c holds at core(x), so a held leaf f has f∘r = f and its value is val_W(x, f) for every retraction; the other clauses of the induction do not mention r.

*Needs:* §§1.19, 1.20 and 2.4; ActivationOfProjectedProductsPartIII §§2.18 and 3.15; PressureLawsAndTaggedPacketsPartII §§1.2 and 1.5; PressureLawsAndTaggedPacketsPartIII §1.1; Mathlib `MvPolynomial`.

Locators: OAI26lib AX/Chorus/Dial.lean (Guarded, Voice, cmd_guarded, Dial, Dial.trio, Reach.buy, Reach.drive), AX/Chorus/Build.lean (Rehearsal, Cue, stage, Plays, Plays.add, Plays.sub, Plays.mul, play_word, Plays.cut, Plays.dial), AX/Chorus/Slots.lean, AX/Chorus/Flash.lean, AX/Chorus/Tests.lean, AX/Chorus/Lift.lean (endpoint, Amplifies, amplify, lift), AX/Burn/Hydro.lean (Hydro); for the local worlds and the charge of a guarded tap, the files named in 1.20; (a)–(c) proved in the collection's Lean development; (d) written here.

*Status:* definitions; (a)–(c) T2; (d) T1.

**Checks.**

- *The value of an unheld leaf depends on the retraction.* Let α = {1, 2} and let c have no record sited at core(x). Then c holds at core(x) exactly the constant maps, a retraction is a constant map onto 1 or onto 2, and the leaf f with f(1) = 1 and f(2) = 0 has the value val_W(x, 1) for the first and val_W(x, 0) = 0 for the second. In a local world where the constant 1 is evaluable with nonzero value the two profiles differ at f; this is why (d) asks the leaves to be held, as every test of a valid pair is.
- *A dial needs a fence below 0.* The fence with γ < 0 keeps the region of a dial away from 0; the west fence west(ϱ) = (−H, −ϱ) of ActivationOfProjectedProductsPartIII §3.15 is one, with side {q₁ > ϱ}.

### 2.6 Reels, tunes and rigs

Fix a good stencil J fitting a desk L, a lens N of J with a route to L (1.3), and a stage T = (c, E). The definitions are these.
- A *reel* is the route together with old symbols f_i : α → 𝔽 (i ∈ I) and slot rows w.
- At a log u: old_i is the value at 0 of the word f_i cut U(i); tone_σ = e_(span σ)(sw_s) for a fine piece σ of the slot s; share_i = Σ over the fine pieces σ with index σ = i of tone_σ; diff_i = e_(U(i))(old_i − share_i); for a relation ε on slots and an entry j, trem_(ε,j) = Σ over the pairs of fine pieces (σ, τ) of slots (s, t) with ε(j; s, t) of tone_σ·tone_τ, and note_(ε,ζ) = e_(pan ζ)(trem_(ε,j)) for a zoom piece ζ of j.
- Tune(ε, a, n)(u), for reals a_σ and n_ζ: val(diff_i) ≥ d(L), val(tone_σ) ≥ a_σ and val(note_(ε,ζ)) ≥ n_ζ for all i, σ and ζ.
- Sound(u): val(old_i) ≥ 0, val(tone_σ) ≥ 0, and sw_s = Σ over the fine pieces σ of s of tone_σ.
- A *rig* at a log b with endpoints q, p is: cost(b) > −∞; Sound(u) for every log u ≥ b; dials at b for diff_i on U(i), for tone_σ on span σ and for every note_(ε,ζ) on pan ζ; Reach(b, q, Passes(Ask(J, L, f))); Reach(b, p, Passes(Full(L, f))); and p + Σ_s d′·mass(D(s)) + payoff(R, q_J, k) ≤ x whenever d′ ≥ 1, k ≥ 0 and Reach(b, x, Passes(Full(L, f)) ∧ Shines(d′, k)), q_J being the real q of J.

**Statement.**

(a) Sound, Passes(Ask(J, L, f)) and val(diff_i) ≥ d(L) for all i give Tune(has, 0, (h_k)), the note of a zoom piece of an entry of the chunk k being bounded by h_k.

(b) Passes(Full(L, f)), val(tone_σ) ≥ a_σ ≥ d(L) for all σ, and n_ζ ≤ a_σ + a_τ on the hits (ζ; σ, τ) with ε give Tune(ε, a, n).

(c) Tune(has, a, n), with n_ζ ≤ a_σ + a_τ on the hits with has and not kept, gives Tune(kept, a, n).

(d) Tune(kept, d′, 2d′ + k), Sound and d(L) ≤ d′ give Passes(Full(L, f)) and Shines(d′, k).

(e) If E is a hydro engine, Valid(c, ts), cost(0) > −∞, the f_i are held by c at core 0 with |f_i| ≤ 1, and q = endpoint(ts, Ask(J, L, f)) and p = endpoint(ts, Full(L, f)) are real, there are a reel and a log b carrying a rig at b with endpoints q, p.

Route (T2), the library's steps.
- (a) Passes(Ask) bounds e_(Z(j)) of the chord of the old values by h_k; 1.2(a)(iv) replaces old by share, as val(diff_i) ≥ d(L) ≥ h_k; restrict to pan ζ ⊆ Z(j); 1.2(a)(i) through the route.
- (b) diff = old − share; the terms of a note whose spans miss pan ζ vanish (1.2(b)).
- (c) 1.2(a)(ii): trem_kept = trem_has − trem_(has∖kept), and the second is bounded by the hypothesis.
- (d) old = diff + share and the glass identity e_U = Σ_i e_(U_i) (1.3(a)); the kept trem is supported in Z(j) and equals emit_j(sw) (1.2(a)(i) and (iii)).
- (e) The lift (2.5(c)) for the word Σ_i f_i and a cage on the slot windows, which exists by ActivationOfProjectedProductsPartIII §3.15(a); the voices old_i, tone_σ, diff_i and the notes are played (2.5(c)); one block carries all their dials; the reaches of Ask and Full come from the second clause of Amplifies, and the last clause of the rig from its third. The reel of the library's proof has the given route, the given f_i and fresh physical slot rows; the statement asserts existence only.

*Needs:* §§1.1, 1.2, 1.3, 1.19, 1.20, 2.4 and 2.5; ActivationOfProjectedProductsPartIII §3.15.

Locators: OAI26lib AX/Bank/Loud.lean, AX/Bank/Reel.lean, AX/Bank/Tune.lean, AX/Bank/Rig.lean; proved in the collection's Lean development.

*Status:* definitions; (a)–(e) T2.

**Checks.**

- *The last clause of Sound.* By the glass identity of the lens (1.3(a)), Σ over the fine pieces σ of s of tone_σ = Σ_σ e_(span σ)(sw_s) = e_(D(s))(sw_s). So the clause sw_s = Σ_σ tone_σ says exactly that e_(D(s)) fixes sw_s, the support of the slot signal in its window; a slot signal with a part outside D(s) fails it.

### 2.7 Tickets and the bank inequality at one engine

For a rig with endpoints q, p, coverFee(a) = Σ_σ a_σ·mass(span σ), and a *ticket* (ε, x, a, n) is the statement Reach(b, x + coverFee(a), Tune(ε, a, n)).

**Statement.**

(a) (has, q + cap(L), 0, (h_k)) is a ticket.

(b) If a_σ ≥ d(L) for every σ and n_ζ ≤ a_σ + a_τ on the hits with ε, then (ε, p, a, n) is a ticket.

(c) Tickets (ε, x, a, n) and (ε, y, a′, n′) give the ticket (ε, (x + y)/2, (a + a′)/2, (n + n′)/2).

(d) A ticket (kept, x, d′, 2d′ + k) with d′ ≥ 1, d′ ≥ d(L) and k ≥ 0 gives p + payoff(R, q_J, k) ≤ x.

(e) For a focus (a, b) of the lens with gap d(L) and error δ, (kept, (q + cap(L) + p)/2, a, b + h/2 − δ) is a ticket; and if h_k/4 ≥ δ for every k, then p + 4·payoff(R, q_J, h/4 − δ) ≤ q + cap(L).

(f) **Theorem.** Let (c, E) be a stage with E a hydro engine over a normed field, J a good stencil fitting a desk L, Valid(c, ts), E(c, empty tape) > −∞, the f_i held by c at core 0 with |f_i| ≤ 1, and q = endpoint(ts, Ask(J, L, f)) and p = endpoint(ts, Full(L, f)) real. Then p + credit(J) ≤ q + cap(L).

Route (T1 given 2.4–2.6).
- (a) The reach of Ask with the dials of diff_i at the level d(L) ≥ 0 (2.5(b), on the windows U(i); val(diff_i) ≥ 0 by Sound, diff_i being e_(U(i))(old_i − share_i)) costs q + Σ_i d(L)·mass(U(i)) = q + cap(L); then 2.6(a).
- (b) The reach of Full with the dials of tone_σ at the levels a_σ ≥ d(L) > 0 (2.5(b), on the windows span σ; val(tone_σ) ≥ 0 by Sound) costs p + coverFee(a); then 2.6(b).
- (c) 2.4(c) with the trio of all the dials (2.5(a) and 2.4(b)); coverFee is linear.
- (d) 2.6(d) and the last clause of the rig: p + Σ_s d′·mass(D(s)) + payoff(R, q_J, k) ≤ x + coverFee(d′) ≤ x + Σ_s d′·mass(D(s)), as the masses of a glass add to at most the mass of the window (1.3(a)).
- (e) The midpoint (c) of the ticket (a) and the ticket (has, p, 2a, 2b − 2δ) of (b): 2a_σ ≥ 2d(L) ≥ d(L); on kept hits 2b_ζ − 2δ ≤ 2(a_σ + a_τ); on the other hits with has, b_ζ − δ ≤ a_σ + a_τ − d(L). This gives (has, (q + cap(L) + p)/2, a, b + h/2 − δ), and 2.6(c) turns it into the kept ticket, as b_ζ + h_k/2 − δ ≤ b_ζ + d(L) − δ ≤ a_σ + a_τ (h_k ≤ d(L)). For the second claim put d′ = max(max_σ a_σ, d(L), 1): the ticket (kept, p, 2d′ − a, 4d′ − b − δ) of (b) (2d′ − a_σ ≥ d′ ≥ d(L); on kept hits a_σ + a_τ ≤ b_ζ + δ) and the midpoint with the first give (kept, (q + cap(L) + 3p)/4, d′, 2d′ + h/4 − δ); then (d) with k = h/4 − δ ≥ 0 gives p + payoff(R, q_J, h/4 − δ) ≤ (q + cap(L) + 3p)/4.
- (f) δ ↦ p + 4·payoff(R, q_J, h/4 − δ) is continuous, with the value p + credit(J) at δ = 0, payoff being linear in the thresholds. For 0 < δ < min_k h_k/4 take a lens with a route and a focus of error δ (1.3(d)), a rig (2.6(e)) and the second claim of (e); let δ → 0⁺.

*Needs:* §§1.1, 1.3, 1.19, 2.4, 2.5 and 2.6.

Locators: OAI26lib AX/Bank/Ticket.lean, AX/Bank/Earn.lean (earn_literal, over any normed field). The manuscript's Jensen rule deletes the strict terms of a task (OAI26TSF Theorem 8.45, p. 204); here they are deleted by the two midpoints of (e) on a lens, and the score error tends to 0.

*Status:* T1 given 2.4–2.6; (f) proved in the collection's Lean development.

**Checks.**

- *The midpoint arithmetic of (e).* With d(L) = 1, one threshold h = 1, δ = 1/8, a_σ = 1, b_ζ = 2, q + cap(L) = 10 and p = 2: the first ticket is (kept, 6, 1, 2 + 1/2 − 1/8 = 2.375); d′ = max(1, 1, 1) = 1 and the second is (kept, 2, 2·1 − 1 = 1, 4 − 2 − 1/8 = 1.875); their midpoint (kept, 4, 1, 2.125) equals (kept, (10 + 3·2)/4, d′, 2d′ + h/4 − δ) = (kept, 4, 1, 2 + 1/4 − 1/8). Then (d) with k = 1/8 gives p + payoff(R, q_J, 1/8) ≤ 4. A focus with a_σ < d(L) is excluded: the lens of 1.3(d) has a_σ ≥ d(L) ≥ h_k.

### 2.8 Banks from scenes

**Statement.**

(a) Let K be a number field, H costs over (S, K), p a prime, v : K → ℂ_p a ring map, and P a pool at v for H (PressureLawsAndTaggedPacketsPartIII §1.3): a set I, engines E_i over R(S, ℂ_p) at v and a mean m on I such that, for every finite nonempty α and valid c, i ↦ E_i(c, empty tape) is real and bounded with m-mean H_fin(v)(c). If every E_i is a hydro engine, the arena of P (PressureLawsAndTaggedPacketsPartIII §1.3(a)) is a bank.

(b) **Theorem.** Let S be a scene with modular prices (PressureLawsAndTaggedPacketsPartII §1.13(e), recalled in ArithmeticTensorProductFormulaPartX §2.5) and K a number field. There are costs H over (S, K) such that, for every prime p and every ring map v : K → ℂ_p, some arena of H at v is a bank.

(c) Let S be any scene, K a number field and F a formula for (S, K) (PressureLawsAndTaggedPacketsPartII §2.7). For the costs H of F of PressureLawsAndTaggedPacketsPartII §3.11(b), every prime p and every ring map v : K → ℂ_p, the arena of the pool formed by the representatives Hot(S, p, 1), the engines E_r of PressureLawsAndTaggedPacketsPartII §3.10(a) and F's mean at v is a bank. (b) follows from (c) and PressureLawsAndTaggedPacketsPartII §2.9.

Route (T1 given the cited sections).
- (a) For the data of 1.1(d), the quotes of ts + Full(L, f) and ts + Ask(J, L, f) are real and bounded in i (PressureLawsAndTaggedPacketsPartIII §1.3, API), and each stage (c, E_i), c valid hence good, satisfies 2.7(f) at 𝔽 = ℂ_p, E_i(c, empty tape) being real; its endpoints are these quotes, the quotes of 1.19 at ℂ_p and a number field being those of PressureLawsAndTaggedPacketsPartIII §1.3. The mean m is monotone between bounded functions, additive and normalised (PressureLawsAndTaggedPacketsPartII §1.4), so the means of the quotes satisfy the bank inequality.
- (c) By PressureLawsAndTaggedPacketsPartII §3.11(b), H_fin(v) is the toll of fin(v) under F's mean at v, and the engines E_r, r ∈ Hot(S, p, 1), with that mean form a pool at v: their values at the empty tape are the limits of the spot costs, real and bounded in r (PressureLawsAndTaggedPacketsPartII §3.10). Each E_r is a hydro engine (ActivationOfProjectedProductsPartIII §3.16: ℂ_p has characteristic 0 and fin(v) is a nominal inner datum). Apply (a).
- (b) PressureLawsAndTaggedPacketsPartII §2.9 gives a formula F for (S, K), and (c) applies to its costs. No instance argument enters.

*Needs:* §§1.1, 1.19 and 2.7; ActivationOfProjectedProductsPartIII §3.16; PressureLawsAndTaggedPacketsPartII §§1.4, 1.13, 2.7, 2.9, 3.10 and 3.11; PressureLawsAndTaggedPacketsPartIII §1.3; ArithmeticTensorProductFormulaPartX §2.5.

Locators: OAI26lib AX/Bank/Earn.lean (pool_bank), AX/Bank/FromScene.lean (from_scene, whose route builds the pool from the formula as in (c)), RC/Virtual/Pool.lean, RC/Virtual/Arena.lean; (a) and (b) proved in the collection's Lean development; (c) written here, along the route of from_scene.

*Status:* T1 given the cited sections. The hypothesis that S has modular prices is the deep term of (b); it is not discharged here, and ArithmeticTensorProductFormulaPartX §4.2 proves it for the star scene (4.18).

**Checks.**

- *Trivial engines make no pool.* The constant engine +∞ belongs to no pool, not being real at the empty tape (PressureLawsAndTaggedPacketsPartIII §1.3, Checks). It also satisfies both laws of a hydro engine, ∞ + x being ∞ for real x, so it is a hydro engine about which (a) says nothing.
- *Without modular prices.* A scene in which Step(x, y, r) and Step(x, y, r′) hold with r ≠ r′ has no representatives, hence no formula (PressureLawsAndTaggedPacketsPartII §2.6, Checks); (c) is then vacuous and (b) does not apply.

### Examples

The empty command and Reach of the true predicate (2.4, Checks); the dependence of an unheld leaf on the retraction (2.5, Checks); the midpoint arithmetic of tickets (2.7, Checks).

### Dependencies

2.4 needs ActivationOfProjectedProductsPartIII §3.15 and PressureLawsAndTaggedPacketsPartII §§1.2 and 1.5. 2.5 needs 1.19, 1.20, 2.4, ActivationOfProjectedProductsPartIII §§2.18 and 3.15, PressureLawsAndTaggedPacketsPartII §§1.2 and 1.5 and PressureLawsAndTaggedPacketsPartIII §1.1. 2.6 needs 1.1, 1.2, 1.3, 1.19, 1.20, 2.4, 2.5 and ActivationOfProjectedProductsPartIII §3.15. 2.7 needs 1.1, 1.3, 1.19, 2.4, 2.5 and 2.6. 2.8 needs 1.1, 1.19, 2.7, ActivationOfProjectedProductsPartIII §3.16, PressureLawsAndTaggedPacketsPartII §§1.4, 1.13, 2.7, 2.9, 3.10 and 3.11, PressureLawsAndTaggedPacketsPartIII §1.3 and ArithmeticTensorProductFormulaPartX §2.5; its clause (b) is the one that needs PressureLawsAndTaggedPacketsPartII §§1.13 and 2.9 and ArithmeticTensorProductFormulaPartX §2.5.

## Layer 3: prisms, light and the shine theorem

This layer defines light, the existence of a valid prism for an activation problem, and proves the shine theorem: a valid prism, dilated over finitely many radial bins inside a band of ratio 2 and scored lexicographically, gives a good beacon whose credit pays for the claim.

### 3.9 Tints, spots, facets, prisms and light

Let ι be finite, A an activation problem on ι (ActivationOfProjectedProductsPartII §4.14(a)), written here A = (A.X, A.Y, A.Z; sx, sy, sz; edge) with sx, sy, sz its sectors s_X, s_Y, s_Z, and G a grouping of A (ActivationOfProjectedProductsPartII §4.14(c)), written G = (G_X, G_Y, G_Z; gx, gy, gz; E) with its sets X′, Y′, Z′, maps gx : A.X → G_X, gy, gz and relation E on G_X × G_Y × G_Z. For g ∈ G_X and p ∈ Mom, CoverX(g, p) means p ∈ cone(sx(x)) for some x ∈ A.X with gx(x) = g; CoverY and CoverZ are defined in the same way with (gy, sy) and (gz, sz). A set U ⊆ Mom is a *momentum cell* if it is a cell (PressureLawsAndTaggedPackets §1.1) of the inner product space Mom; no scene or chart enters this definition, and Mom is the momentum space of the frame of every chart on the Euclidean space of ι. The definitions are these.

(a) A *tint* is T = (q, h, δ, w), reals; it is *good* if 0 < h ≤ q, 0 < δ ≤ q, q ≤ 10⁻⁶, w ≥ 0, and δ ≤ q·h when w = 0.

(b) A *spot* is a set D ⊆ Mom, a tag, and real functions s, t on Mom; it is *good* if D is compact, interior(D) is a momentum cell and s, t are continuous; it *offers* r ∈ ℝ if max(r, 0) < Λ(interior D), in [0, ∞].

(c) A *facet* is a chunk c (ActivationOfProjectedProductsPartIII §2.18), rates r on its slots, a linear form χ on Mom, and spots x(i, j) with tags in G_X, y(r, i) with tags in G_Y and z(r, j) with tags in G_Z, for the columns i, rows r and lanes j of the chunk. It is *good* for a tint T if: Wet(r, q); every x(i, j) is good, offers r(x(i, j)), has each of its points p covered by its tag (CoverX(tag, p)), with |p_∗ − 1| ≤ 2q, with |χ(p) − w| ≤ w·h/2 if w > 0 and |p_∗ − 1| ≤ h/2 if w = 0; every y(r, i) is good, offers its rate, is covered (CoverY), and has |p_∗ − δ| ≤ q·δ and |χ(p) − 1| ≤ h/2 at its points; every z(r, j) is good, its set lies in the interior of {p : CoverZ(tag, p)}, and its points have |p_∗ − 1| ≤ 2q, and |p_∗ − (1 + δ)| ≤ h/2 if w = 0; E(tag x(i, j), tag y(r, i), tag z(r, j)) for all i, r, j; and for p in the set of x(i, j) and p′ in that of y(r, i), p + p′ lies in the set of z(r, j) and both score functions add: s_x(p) + s_y(p′) = s_z(p + p′) and t_x(p) + t_y(p′) = t_z(p + p′). Its *fuel* is Σ_(i,j) r(x(i, j)).

(d) A *prism* for A is a grouping G, a tint T and a finite family of facets F_κ. It is *valid with claim* c ∈ ℝ if: T is good; A has range [(1 − q)δ, (1 + q)δ]; G is valid; every facet is good for T; whenever E(tag X, tag Y, tag Z) for X = x(i, j) of F_κ₁, Y = y(r, i′) of F_κ₂ and Z = z(r′, j′) of F_κ₃, then χ_κ₁ = χ_κ₂ = χ_κ₃, and for p in the set of X and p′ in that of Y with p + p′ in that of Z and s_X(p) + s_Y(p′) ≤ s_Z(p + p′), equality holds, and if moreover t_X(p) + t_Y(p′) ≤ t_Z(p + p′), then κ₁ = κ₂ = κ₃, i = i′, r = r′ and j = j′; and c·h ≤ (1 − 1000q)·log 2·Σ_κ fuel(F_κ).

(e) Light(A, c) holds if some prism for A is valid with claim c.

*Needs:* ActivationOfProjectedProductsPartII §4.14; ActivationOfProjectedProductsPartIII §2.18; PressureLawsAndTaggedPackets §§1.1 and 1.2; PressureLawsAndTaggedPacketsPartIV §5.10.

Locators: OAI26lib AX/Prism/API.lean (Tint, Tint.Good, Spot, Spot.Good, Spot.Offers, GoodX, GoodY, GoodZ, Facet, Facet.Good, Facet.fuel, and the prism with its validity and Light), AX/Prism/Cuts.lean (momentum cells); AX/ACT/Cert.lean for the problems and groupings. The manuscript's certificate for a block (OAI26TSF Definition 8.61, p. 222) has in each lane slots for the inputs with one multiplier slot shared by the lanes, bands of ratio two, subslots with disjoint vertical intervals, affine scores and the scalar bound hA(1 − A/M); the facets here are chunks with Wet, the bins are made in 3.13, and the scores are continuous with two levels. The manuscript's activation on a block (OAI26TSF Assumption 8.62, p. 222) is not assumed: ActivationOfProjectedProductsPartV derives its calls from light through the radar of 4.17.

*Status:* definitions.

**Checks.**

- *Empty facets and prisms.* A facet with no lanes has fuel 0. With no facets the last clause of validity reads c·h ≤ 0, so c ≤ 0, h being positive.
- *A good tint at the rigid level.* T = (10⁻⁶, 10⁻⁶, 10⁻¹², 0) is good, δ = q·h; T = (10⁻⁶, 10⁻⁶, 2·10⁻¹², 0) is not, while (10⁻⁶, 10⁻⁶, 2·10⁻¹², 1) is: the rigidity bound δ ≤ q·h is asked only at w = 0, where 3.11(b) uses it.
- *The second score level is asked only where the first ties.* Take one facet whose chunk has one column, one row and two lanes, all tags E-related, t ≡ 0 on every spot, s ≡ 1 on x(0, 0) and z(0, 0) and s ≡ 0 on x(0, 1), y(0, 0) and z(0, 1), the sets placed so that no sum from x(0, 1) and y(0, 0) lies in the set of z(0, 0) while some sum from x(0, 0) and y(0, 0) lies in that of z(0, 1). On the two matching triples both scores add exactly. At the triple (x(0, 0), y(0, 0), z(0, 1)) the first level gives 1 + 0 > 0, so (d) asks nothing there; a validity that asked the clause on t by itself would read 0 + 0 ≤ 0 and demand j = j′, which fails, and would reject this prism.

### 3.10 Momentum cells and boxes

**Statement.**

(a) Mom is a momentum cell. If U is one, so are: U ∩ {f < a} for a linear form f on Mom and a real a, with a ≠ 0 if 0 ∈ U; {p : p_∗ > a} for a > 0; U ∩ ⋂_k W_k for finitely many W_k such that every U ∩ W_k is a momentum cell; U ∩ {|f − c| < r} for a linear form f and reals c, r, if 0 ∉ U; and U ∩ {p : p − v ∈ interior cone(K)} for a sector K and v ∈ Mom, if −v ∈ interior cone(K) when 0 ∈ U.

(b) Let box(c, w) = {p : |p_k − c_k| ≤ w_k/2 for every k ∈ {∗}⊔ι} (the Conventions of ActivationOfProjectedProductsPartII, used in ActivationOfProjectedProductsPartII §4.14(c)), a > 0 with p_∗ > a on the box, and s, t continuous. Then (box(c, w), tag, s, t) is a good spot. If moreover every w_k > 0, q > 0, R > 0 and |p| ≤ R on the box, it offers (1 − q)·dens(R)·Π_k w_k, where dens(R) = κ/R^(#ι+2) is the density of Λ at radius R, κ the angular constant of PressureLawsAndTaggedPacketsPartIV §5.10.

Route (T1).
- (a) The cut by the half-space of the Riesz vector of f (Mathlib `InnerProductSpace.toDual`); for f = 0 the set {0 < a} is Mom or empty, both cells. {p_∗ > a} is the cut of Mom by (−H, −a), with −a ≠ 0. Finite intersections by induction, the intersection of two cells being a cell (PressureLawsAndTaggedPackets §1.1). {|f − c| < r} is two cuts, allowed as 0 ∉ U. The interior of cone(K) is cut out by the strict face inequalities (PressureLawsAndTaggedPacketsPartIV §5.10(a)), so the last set is cut from U by the inequalities f(p) < f(v) over the faces f; when 0 ∈ U, f(v) > 0 since f(−v) < 0, and 0 stays in each intermediate set.
- (b) The box is compact. Its interior is ⋂_k {|p_k − c_k| < w_k/2}, which equals its intersection with {p_∗ > a}, a momentum cell by (a). Its Lebesgue measure is that of the box, Π_k w_k (Mathlib `Convex.addHaar_frontier`), and Λ has the density κ/|p|^(#ι+2) ≥ dens(R) there (PressureLawsAndTaggedPacketsPartIV §5.10(c)); so Λ(interior) ≥ dens(R)·Π_k w_k, which is positive and, as q > 0, exceeds (1 − q)·dens(R)·Π_k w_k; hence max((1 − q)·dens(R)·Π_k w_k, 0) < Λ(interior), the offer of 3.9(b).

*Needs:* §3.9; ActivationOfProjectedProductsPartII §4.14; PressureLawsAndTaggedPackets §1.1; PressureLawsAndTaggedPacketsPartIV §5.10; Mathlib `InnerProductSpace.toDual`, `Convex.addHaar_frontier`.

Locators: OAI26lib AX/Prism/Cuts.lean, AX/Prism/Rect.lean; proved in the collection's Lean development.

*Status:* T1.

**Checks.**

- *A box on the line.* For ι empty, Mom = ℝ, κ = 1 and Λ has density 1/p_∗² on p_∗ > 0. The box box(3/2, 1) = [1, 2] has p_∗ > 1/2 on it, interior (1, 2) of mass 1 − 1/2 = 1/2, and |p| ≤ 2 on it; (b) says that it offers (1 − q)·dens(2)·1 = (1 − q)/4, which is below 1/2.
- *The cut at 0.* {p_∗ > 0} is not a momentum cell: a cell that does not contain 0 avoids a neighbourhood of 0 (PressureLawsAndTaggedPackets §1.1), and {p_∗ > 0} meets every neighbourhood of 0. Accordingly (a) does not produce it: the cut of Mom by (−H, 0) is excluded, Mom containing 0. Its Λ-mass is infinite, as is that of the cell Mom, so the mass alone does not tell cells from other sets.

### 3.11 Bins and zones

Let T be a good tint, step = (1 + 100q)·h, n = ⌊(1 − 500q)·log 2/h⌋ (Mathlib `Nat.floor`), and the *bins* i < n with centres c_i = exp(32q + i·step).

**Statement.**

(a) (1 − 600q)·log 2 ≤ n·h; 1 + 32q ≤ c_i ≤ 2 − 32q; c_i·(1 + 20q)·h < |c_i − c_j| for i ≠ j; c_i·x ∈ (1 + 10q, 2 − 10q) if |x − 1| ≤ 2q; and c_i·x ∈ (δ, 2δ) if |x − δ| ≤ q·δ.

(b) If w = 0, |x − 1| ≤ h/2, |y − δ| ≤ q·δ, |z − 1 − δ| ≤ h/2 and c_i·x + c_j·y = c_k·z, then i = k.

(c) Let u_i(p) = p/c_i and zone_i(X) = c_i·interior(D(X)) for a spot X. If X is good, zone_i(X) is a cell whose closure is compact and lies in u_i⁻¹(D(X)); if moreover zone_i(X) is a window and X offers r, then r/c_i < mass(zone_i(X)).

(d) Let ray_i(w′, χ, p) = 2c_i·χ(p) − c_i²·w′ and score_i(w′, χ, X)(p) = (ray_i(w′, χ, p), s_X(u_i p), t_X(u_i p)) ∈ ℝ³. Then ray_i(w, χ, p) + ray_i(1, χ, p′) = ray_i(w + 1, χ, p + p′). If spots X, Y, Z satisfy the single-spot conditions of 3.9(c) for one form χ, u_i(p) lies in the set of X, u_j(p′) in that of Y, u_k(p + p′) in that of Z, and ray_i(w, χ, p) + ray_j(1, χ, p′) ≤ ray_k(w + 1, χ, p + p′), then i = j = k.

Route (T1).
- (a) n·h > (1 − 500q)·log 2 − h ≥ (1 − 500q)·log 2 − q, and 100q·log 2 ≥ q. c_i ≥ 1 + 32q + i·step ≥ 1 + 32q (Mathlib `Real.add_one_le_exp`). For the upper bound, i·h < (1 − 500q)·log 2 and (1 + 100q)(1 − 500q) ≤ 1 − 400q give i·step ≤ (1 − 400q)·log 2, and 64q ≤ 400q·log 2, so c_i·(1 + 32q) ≤ c_i·e^(32q) ≤ 2, and 2/(1 + 32q) ≤ 2 − 32q for q ≤ 1/32. For i < j, c_j ≥ c_i·(1 + step), so c_j − c_i ≥ c_i·step > c_i·(1 + 20q)·h, and c_j − c_i ≥ c_j·step/(1 + step) > c_j·(1 + 20q)·h, as (1 + 20q)(1 + 100q)·h < 80q. The intervals follow from (1 ± 2q)·c_i, and the second by scaling by δ.
- (b) If i ≠ k, adding the bounds of (a) for (i, k) and (k, i) gives 2|c_i − c_k| > (c_i + c_k)(1 + 20q)·h. But c_i − c_k = c_k·δ − c_j·y − c_i·(x − 1) + c_k·(z − 1 − δ), where c_k·δ and c_j·y lie in (δ, 2δ) by (a) and δ ≤ q·h, so |c_i − c_k| < q·h + (c_i + c_k)·h/2. Together these give (c_i + c_k)·20q·h < 2q·h, impossible as c_i, c_k ≥ 1.
- (c) The dilate of a cell by c_i > 0 is a cell (PressureLawsAndTaggedPackets §1.1); the closure of zone_i(X) is c_i times the closure of interior(D(X)), inside c_i·D(X), D(X) being compact. The image of Λ under p ↦ c·p is c·Λ (ArithmeticTensorProductFormulaPartII §1.4(c)), so c_i·Λ(zone_i(X)) = Λ(interior D(X)) > max(r, 0); and Λ(zone_i(X)) < ∞ for a window, which lies in {|p| > a} for some a > 0 (ArithmeticTensorProductFormulaPartII §1.4(d)).
- (d) Additivity is linearity of χ. For w′ > 0, ray_j(w′, χ, p) = w′·tangent(c_j, χ(p)/w′), and tangent(c, z) = 2cz − c² is larger at c than at c′ when 2|z − c| < |c − c′| (ActivationOfProjectedProductsPartII §4.14(e)). The single-spot conditions give |χ(p′) − c_j| ≤ c_j·h/2 for the Y-term, so by (a) every bin other than j lowers it strictly; for w > 0 they give |χ(p)/w − c_i| ≤ c_i·h/2, so every bin other than i lowers the X-term strictly. For w = 0, i = k by (b) on the first coordinates x = p_∗/c_i, y = p′_∗/c_j, z = (p + p′)_∗/c_k. Writing the hypothesis as [ray_i(w, χ, p) − ray_k(w, χ, p)] + [ray_j(1, χ, p′) − ray_k(1, χ, p′)] ≤ 0, both brackets are ≥ 0 and vanish only for i = k and j = k.

*Needs:* §3.9; ActivationOfProjectedProductsPartII §4.14; PressureLawsAndTaggedPackets §1.1; ArithmeticTensorProductFormulaPartII §1.4; Mathlib `Nat.floor`, `Real.add_one_le_exp`.

Locators: OAI26lib AX/Prism/Bins.lean (step, n, c, count, left, right, gap, middle, in_x, in_y, rigid), AX/Prism/Scale.lean, AX/Prism/Trace.lean; proved in the collection's Lean development.

*Status:* T1.

**Checks.**

- *The bins at the smallest scale.* For q = h = 10⁻⁶: n = ⌊0.9995·log 2·10⁶⌋ = 692800, n·h = 0.6928 ≥ (1 − 600q)·log 2 ≈ 0.692731; c_0 = e^(3.2·10⁻⁵) ≈ 1.000032 ≥ 1 + 32q, and the last centre c_(n−1) ≈ 1.999506 ≤ 2 − 32q = 1.999968; the gap between c_0 and c_1 is ≈ 1.000133·10⁻⁶ > c_0·(1 + 20q)·h ≈ 1.000052·10⁻⁶.
- *Why (b) at w = 0.* For w = 0 the X-term ray_i(0, χ, p) = 2c_i·χ(p) is linear in c_i, so no tangent selects the bin of an X-spot; for χ(p) > 0 it is largest at the largest centre. The bin is selected instead through the first coordinates, which is where the rigidity δ ≤ q·h of a good tint enters.

### 3.12 Lexicographic scores

A vector x ∈ ℝⁿ is *lex-positive* if it is nonzero and its first nonzero coordinate is positive; for n = 3: x₁ ≤ 0 implies x₁ = 0 and (x₂ ≤ 0 implies x₂ = 0 and x₃ > 0).

**Statement.**

(a) For every compact set of lex-positive vectors of ℝ³ there is a linear form f with f ≥ 1 on it.

(b) If the slot windows of a stencil J have compact closures, and continuous a_s, b_j : M_C → ℝ³ satisfy a_s(p) + a_t(r) = b_j(p + r) for kept(j; s, t), p ∈ D(s), r ∈ D(t), while a_s(p) + a_t(r) − b_j(p + r) is lex-positive whenever has(j; s, t) holds, kept(j; s, t) fails and p, r, p + r lie in the closures of D(s), D(t), Z(j), then J has scores (1.1(a)).

(c) For every n ∈ ℕ, every compact set of lex-positive vectors of ℝⁿ has a linear form f with f ≥ 1 on it (`exists_one_le_linearMap_of_isCompact_lexPos`, where ℝⁿ is `Fin n → ℝ` and x is lex-positive when `toLex 0 < toLex x` for Mathlib's lexicographic order `Pi.Lex`). (a) is its case n = 3; for n = 0 the set is empty, the zero vector not being lex-positive.

(d) (b) holds with ℝⁿ, for every n ∈ ℕ, in place of ℝ³, by (c).

Route (T1).
- The step: for a compact set K and continuous f, g on K such that f(x) ≤ 0 implies f(x) = 0 and g(x) > 1, f is positive on the compact set K ∩ {g ≤ 1}, so (1 − g)/f is bounded above by some β there (Mathlib `IsCompact.exists_isMinOn` for the minimum of f), and α = max(β + 1, 0) gives α·f + g > 1 on K: on {g ≤ 1}, α·f + g > β·f + g ≥ 1; elsewhere f ≥ 0 and g > 1.
- (c) by induction on the coordinates from the last: on the compact piece where x₁ = … = x_(n−1) = 0, x_n > 0 and the step with (x_n, 0) gives γ_n with γ_n·x_n > 1; on the piece where the first n − 2 coordinates vanish, the step with (x_(n−1), γ_n·x_n) gives γ_(n−1); and so on up to x₁ on the whole set. f = Σ_k γ_k·x_k has f > 1. (a) is the case n = 3: (x₃, 0), then (x₂, γx₃), then (x₁, βx₂ + γx₃).
- (b) and (d): the differences on the finitely many present non-kept triples form a compact set, the continuous image of the compact set of (p, r) in the closures of D(s) × D(t) with p + r in the closure of Z(j); compose a and b with the form f of (a) or (c). Exact additivity survives by linearity, and f ≥ 1 on the differences is the gap.

*Needs:* §1.1; Mathlib `IsCompact.exists_isMinOn`.

Locators: OAI26lib AX/Prism/Height.lean (the lex-positive vectors of ℝ × ℝ × ℝ and their separation); (a) and (b) proved in the collection's Lean development; (c) and (d) written here.

*Status:* T1.

**Checks.**

- *A computed form.* For K = {(0, 0, 1), (1, −5, 0), (0, 1, −3)}, all lex-positive: (0, 0, 1) asks γ ≥ 1, (0, 1, −3) asks β − 3γ ≥ 1 and (1, −5, 0) asks α − 5β ≥ 1; f = 21x₁ + 4x₂ + x₃ takes the values 1, 1, 1.
- *Compactness is needed.* K = {(0, 1, 0)} ∪ {(1/m, −1, 0) : m ≥ 1} is bounded and lex-positive but not closed (its limit point (0, −1, 0) is not lex-positive), and no linear form is ≥ 1 on it: f(0, 1, 0) = β ≥ 1 and f(1/m, −1, 0) = α/m − β ≥ 1 for all m give −β ≥ 1.
- *Lexicographic, not coordinatewise.* (1, −5, 0) is lex-positive though its second coordinate is negative; a definition asking every coordinate ≥ 0 would exclude it and lose the scores of 3.13, whose first coordinate ray decides the bin.

### 3.13 Beacons and the shine theorem

Fix a chart a of S on the Euclidean space of ι and an activation problem A on ι. The *wires* are A.X ⊔ A.Y with color = sx ⊔ sy; the *ports* of a grouping G are G_X ⊔ G_Y, with mark = gx ⊔ gy from wires to ports; parses(z; g, g′) holds iff g = x ∈ G_X, g′ = y ∈ G_Y and E(x, y, z); beat = (log 2)/8; and for a tint T, minima(i) is 1 on the X-wires and δ on the Y-wires.

(a) A *beacon* B for (A, a) consists of a tint T, a grouping G, a fleet F, a stencil J on the frame of the chart for F with tags in the ports, and a map point from the entries to G_Z. It is *good* if: T is good; A has range [(1 − q)δ, (1 + q)δ]; G is valid; J is good; edge(j) = parses(point j) for every entry j; every p in the closure of every D(s) has a wire i with tag(s) = mark(i), p ∈ cone(color i) and p_∗ ∈ (minima i, 2·minima i); h_k ≤ 2·beat for every chunk k; h_k ≤ beat·p_∗ on Z(j) for the entries j of the chunk k; and every p in the closure of every Z(j) lies in the interior of {CoverZ(point j, ·)} and has p_∗ ∈ (1 + 10q, 2 − 10q). credit(B) = credit(J).

(b) **Theorem.** If Light(A, c), then for every chart a some good beacon B for (A, a) has beat·c ≤ credit(B).

(c) For b > 0, a *beacon at beat b* is a beacon whose goodness asks h_k ≤ 2b and h_k ≤ b·p_∗ on Z(j) in place of the two clauses with beat. A good beacon of (a) is a good beacon at beat log 2/8.

(d) If Light(A, c), then for every chart a and every b > 0 some good beacon B at beat b for (A, a) has b·c ≤ credit(B). (b) is the case b = log 2/8.

Route (T1 given 3.9–3.12), for (d); (b) is its case.
- Take a prism valid with claim c, with tint T and n bins (3.11). The fleet has one copy (i, κ) of the chunk of F_κ for each bin i. A slot gets the tag of its spot, read as a port, the window zone_i(spot) and the rate r/c_i; an entry gets the window zone_i(z-spot), the threshold c_i·(1 − 2q)·b and point = the z-tag; edge = parses of the point. The scores are score_i(w, χ_κ, ·) on the x-slots, score_i(1, χ_κ, ·) on the y-slots and score_i(w + 1, χ_κ, ·) on the entries.
- By 3.11(a) and the shells of 3.9(c), p_∗ lies in (1, 2), in (δ, 2δ) and in (1 + 10q, 2 − 10q) on the closures of the x-, y- and z-zones, so the windows lie in the slabs (δ, 2) and (1, 2).
- J is good: compact closures and the rates by 3.11(c); kept terms are present (the facet's edge) and land (the exact match of 3.9(c) on interiors, a sum of open sets being open); scores agree on kept terms by 3.11(d) and the additivity of s and t; on present non-kept triples the forms χ agree (validity), a nonpositive first coordinate forces one bin (3.11(d)), and then validity gives lex-positivity, so 3.12(b) gives scores; Wet survives the division of all rates of a chunk by c_i, both of its cases being homogeneous.
- The beacon clauses: covers scale, cones being invariant under positive dilation; c_i·(1 − 2q)·b ≤ 2b as c_i ≤ 2; p_∗ ≥ c_i·(1 − 2q) on z-zones gives h ≤ b·p_∗; the interior of a CoverZ set scales.
- The credit: the copy (i, κ) contributes c_i·(1 − 2q)·b·(1 − 20q)·fuel(F_κ)/c_i, so credit(J) = b·(1 − 2q)(1 − 20q)·n·Σ_κ fuel(F_κ). Since (1 − 2q)(1 − 20q)(1 − 600q) ≥ 1 − 622q ≥ 1 − 1000q, (1 − 600q)·log 2 ≤ n·h (3.11(a)) and fuel ≥ 0, validity gives c·h ≤ (1 − 2q)(1 − 20q)·n·h·Σ_κ fuel(F_κ); divide by h and multiply by b.

*Needs:* §§1.1, 3.9, 3.10, 3.11 and 3.12; ActivationOfProjectedProductsPartII §4.14; ActivationOfProjectedProductsPartIII §2.18; PressureLawsAndTaggedPacketsPartIV §5.10.

Locators: OAI26lib AX/Prism/Beacon.lean (Problem.Wire, Problem.color, Grouping.mark, Grouping.parses, beat, Tint.minima, Beacon, Beacon.Good), AX/Prism/Laser.lean, AX/Prism/Seek.lean, AX/Prism/Shine.lean; (a) and (b) proved in the collection's Lean development; (c) and (d) written here, the route being linear in the beat. The manuscript asks subslots with disjoint vertical intervals (OAI26TSF Definition 8.61, p. 222); here each facet is dilated over n bins inside the band (1, 2), and the bin is selected by the first score level.

*Status:* definitions; (b) and (d) T1 given 3.9–3.12.

**Checks.**

- *The credit of one facet.* For one facet with fuel φ at the tint of 3.11 (Checks), credit = b·(1 − 2·10⁻⁶)(1 − 2·10⁻⁵)·692800·φ, and validity allows c ≤ (1 − 10⁻³)·log 2·φ/10⁻⁶ ≈ 692454·φ; the ratio credit/(b·c) is then at least 692800·0.999978/692454 ≈ 1.000478 > 1.
- *The beat at the prime 2.* beat = log 2/8 ≈ 0.086643, so the thresholds are at most 2·beat = log 2/4 ≈ 0.173287, below log 2: the radar (4.17) needs h_k ≤ log 2 to read the echoes.

### Examples

Boxes on the line (3.10, Checks); the bins at q = h = 10⁻⁶ (3.11, Checks); a lexicographic form and a non-closed counterexample (3.12, Checks).

### Dependencies

3.9 needs ActivationOfProjectedProductsPartII §4.14, ActivationOfProjectedProductsPartIII §2.18, PressureLawsAndTaggedPackets §§1.1 and 1.2 and PressureLawsAndTaggedPacketsPartIV §5.10. 3.10 needs 3.9, ActivationOfProjectedProductsPartII §4.14, PressureLawsAndTaggedPackets §1.1 and PressureLawsAndTaggedPacketsPartIV §5.10. 3.11 needs 3.9, ActivationOfProjectedProductsPartII §4.14, PressureLawsAndTaggedPackets §1.1 and ArithmeticTensorProductFormulaPartII §1.4. 3.12 needs 1.1. 3.13 needs 1.1, 3.9, 3.10, 3.11, 3.12, ActivationOfProjectedProductsPartII §4.14, ActivationOfProjectedProductsPartIII §2.18 and PressureLawsAndTaggedPacketsPartIV §5.10.

The clauses of ActivationOfProjectedProductsPartII §4.14 that these sections use: 3.9 uses problems, clause (a), and groupings, clause (c); 3.10 the boxes of its Conventions and the density dens(R), as clause (c) uses them; 3.11 tangents, clause (e); 3.13 ranges, clause (a), and groupings, clause (c).

## Layer 4: halos, literal bits and the radar

This layer enlarges cones to open halos whose first moments in a slab converge to the mass of the sector, reads a literal bit under the world rules, and proves the radar: a bank and a good beacon compare the cost of reading input bits at their depths with that of reading the output bits at the beat. The radar is proved at the prime 2, as the family uses it, and at every prime p, with bits read modulo p and a beat and depths admissible for p (4.16(a)); 4.18 removes the world rules from its hypotheses.

### 4.14 Halos, first moments, coasts and the desk of a beacon

For a sector K of ℝ^ι and an interior slope x_K of K (a point of the interior of K), tip_K(d) = d·dir(x_K) ∈ Mom, the *halo* is halo(K, d) = {p ∈ Mom : tip_K(d) + p ∈ interior cone(K)}, and for a face f of K, dab_(K,d)(f) = (log 2/(−f(tip_K(d))))·f.

**Statement.**

(a) For d > 0: cone(K) ⊆ halo(K, d); halo(K, d) is a momentum cell; p ∈ halo(K, d) if and only if dab_(K,d)(f)(p) < log 2 for every face f; dab_(K,d)(f)(dir y) ≤ 0 for every face f and y ∈ K; and for every p ∈ Mom, p ∈ halo(K, d) ⇔ p ∈ cone(K) for all small d > 0.

(b) For a band b, moment(slab(b) ∩ cone(K)) = ell(b)·mass(K), and moment(slab(b) ∩ halo(K, d)) → ell(b)·mass(K) as d → 0⁺.

(c) Let B be a beacon for (A, a) (3.13). A *coast* C of B gives each entry j a finite set sea(j) of sectors whose cone interiors miss {CoverZ(point j, ·)}, and an interior slope x_K of every sector K that is the colour of a wire or a member of some sea(j); the halos and dabs of these sectors are taken at these slopes. joins(j; i, k) means edge(j; mark i, mark k) for wires i, k. For B good at some beat (3.13(c); a good beacon of 3.13(a) is one at the beat log 2/8), so that δ > 0: band(i) = (minima i, 2·minima i); area(d, i) = slab(band i) ∩ halo(color i, d); depth(i) = 2·beat/minima(i), beat = log 2/8 being the constant of 3.13. Ready(C, d) means: d > 0; whenever joins(j; i, k), p ∈ halo(color i, d), p′ ∈ halo(color k, d) and p + p′ ∈ Z(j), then p ∈ area(d, i) and p′ ∈ area(d, k); and halo(K, d) ∩ Z(j) = ∅ for every K ∈ sea(j). desk(d) is the desk on the chart's frame over the wires with windows area(d, i), tags mark(i) and threshold 2·beat.

(d) If B is good at some beat b (3.13(c)), then for every coast C: Ready(C, d) holds for all small d > 0; for every d > 0, J fits the desk on the chart's frame over the wires with windows area(d, i), tags mark(i) and threshold 2b, which is desk(d) when B is good (b = log 2/8); and moment(area(d, i)) → log 2·mass(color i) as d → 0⁺.

Route (T1).
- (a) tip_K(d) lies in the interior of cone(K), where every face is negative (PressureLawsAndTaggedPacketsPartIV §5.10(a)), and the interior absorbs cone points, interior + cone ⊆ interior for a convex cone. halo(K, d) is the last set of 3.10(a) for U = Mom and v = −tip_K(d). p ∈ halo(K, d) iff f(p + tip_K(d)) < 0 for every face, iff dab(f)(p) < log 2, dividing by −f(tip_K(d)) > 0. dab(f)(dir y) ≤ 0 for y ∈ K by the face inequalities. A point of cone(K) lies in every halo; cone(K) is closed (PressureLawsAndTaggedPacketsPartIV §5.10(a)), so a point outside it stays outside after adding tip_K(d) for all small d, as tip_K(d) → 0.
- (b) PressureLawsAndTaggedPacketsPartIV §5.10(c) for f(p) = p_∗·1{a_b < p_∗ < b_b}·1{slope p ∈ K}, cone membership for p_∗ > 0 being slope membership: ∫ from a_b to b_b of r·r⁻² dr, times mass(K). The limit by dominated convergence (Mathlib `MeasureTheory.tendsto_integral_of_dominated_convergence`, along any sequence d_n → 0⁺), with the bound b_b on the slab, Λ(slab(b)) = 1/a_b − 1/b_b < ∞ (PressureLawsAndTaggedPackets §1.2; finiteness also by ArithmeticTensorProductFormulaPartII §1.4(d), the slab lying in {|p| > a_b}), and the pointwise convergence of (a).
- (d) Compactness of the closure of Z(j) and its margin (the closure lies in the interior of the CoverZ set): for small d, adding the tips keeps CoverZ. Only pairs of an X-wire and a Y-wire join, parses asking a port of G_X and one of G_Y. For p ∈ halo(color i, d), p′ ∈ halo(color k, d) with p + p′ ∈ Z(j), the point p + p′ + tips lies in cone(sz(z)) for some z with gz(z) = point j, so edge(x, y, z) holds by validity of G; the range of A scaled by s = p_∗ + p′_∗ + 2d gives d + p′_∗ ∈ [s(1 − q)δ, s(1 + q)δ]. With p_∗ + p′_∗ ∈ (1 + 10q, 2 − 10q) and 0 < d < q·δ: 1 + q ≤ s(1 − q) and s(1 + q) ≤ 2, so p′_∗ ∈ (δ, 2δ) and p_∗ ∈ (1, 2). The sea sectors stay outside Z(j) likewise, by the clause that their cone interiors miss the CoverZ set. No clause of goodness that involves the beat enters this argument. Fit: the cover clause of the beacon and cone(K) ⊆ halo(K, d), the thresholds h_k ≤ 2b, and 2b > 0. Moments: (b) with ell(band i) = log 2.

*Needs:* §§3.10 and 3.13; ActivationOfProjectedProductsPartII §4.14; PressureLawsAndTaggedPacketsPartIV §5.10; PressureLawsAndTaggedPackets §1.2; ArithmeticTensorProductFormulaPartII §1.4; Mathlib `MeasureTheory.tendsto_integral_of_dominated_convergence`.

Locators: OAI26lib AX/Mist/Halo.lean (tip, halo, tip_inside, halo_cover, halo_cell, halo_settles, dab, halo_iff, dab_low; there x_K is a chosen interior slope of K), AX/Mist/Flux.lean, AX/Mist/Routing.lean (Coast, joins, Good.Ready), AX/Mist/Station.lean (depth, band, area, moment_limit, desk, fits); proved in the collection's Lean development. The manuscript relaxes the cone facets and integrates r against dr/r² on (a, pa) (OAI26TSF §8.6.2, pp. 207–213); here the cones are translated by a tip.

*Status:* definitions; (a), (b) and (d) T1.

**Checks.**

- *The halo of the one sector of the line.* For ι empty, Mom = ℝ, the one sector has cone {p_∗ ≥ 0}, its one face is f = −p_∗, and tip(d) = d; so halo = {p_∗ > −d}, and dab(f) = (log 2/d)·(−p_∗), which is < log 2 exactly when p_∗ > −d. At d = 0.1 and p_∗ = −0.05, dab(f)(p) = 0.346574 < log 2 ≈ 0.693147.
- *First moments.* For ι empty and the band (1, 2), moment(slab ∩ cone) = log 2 (PressureLawsAndTaggedPackets §1.2, Checks); for ι a point and K = [−1, 1], mass(K) = 1/√2 (PressureLawsAndTaggedPacketsPartIV §5.10, Checks) and the moment is log 2/√2 ≈ 0.490129. Integrating r against dr/r instead of dr/r² would give the length b_b − a_b of the band, not ell(b).

### 4.15 Reading a literal bit

Let p be a prime, F a frame, b a band with b_b = p·a_b, d > 0 with d·b_b ≤ log p, and ε > 0. lit is the word on {0, 1} over ℂ_p whose leaf sends z to z ∈ ℂ_p. For a function N on the words on {0, 1}: Lit(N) means Meets(N, lit, F, slab(b), r ↦ d·r) (PressureLawsAndTaggedPacketsPartIII §1.2(a)); Beam(N, j, ε), for a band j, means N(lit cut slab(j)) ≤ exp(ε − d·a_j); and Long(N, t) means N(g cut U) ≤ exp(t·a) for every frame, every cell U ⊆ {q₁ ≤ a} with a < 0 and every leaf g with |g| ≤ 1.

**Statement.** Under WAPI:

(a) A forward world w at p on {0, 1} (PressureLawsAndTaggedPackets §1.5) with Lit(N_w) has Beam(N_w, j, 0) for every band j.

(b) Given that the realizable functions on the words on every finite set form a compact set (the clause compact of an arena, PressureLawsAndTaggedPacketsPartIII §1.2(b), which PressureLawsAndTaggedPacketsPartIII §1.1(c) proves; the route uses the alphabet {0, 1} only): for every finite set of bands there is t ≥ 0 such that every realizable N (with an algebra in the next universe) with Long(N, t) and Lit(N) has Beam(N, j, ε) for every band j of the set.

(c) For every number field K, costs H over (S, K), ring map v : K → ℂ_p and arena A of H at v there is t ≥ 0 such that, for every finite nonempty α, configuration c and tests ts on α with Valid(c, ts), and every z : α → {0, 1} held by c at core 0 and at core(−t) with Meets(N(c, ts, 0), z, F, slab(b), r ↦ d·r): cost(c + record(core d, z), ts) ≤ cost(c, ts) + ε.

Route (T1 given the cited sections).
- (a) World rule (vi) of PressureLawsAndTaggedPackets §2.1 for x : {0, 1} → ℤ the inclusion and k = 1. Its hit on slab(b) = {a_b < q₁ < p·a_b} is Lit: for a nonempty cell V ⊆ slab(b) and c ≤ d·q₁ on V, c ≤ d·b_b ≤ log p, so Deep_1(c, y) holds iff |ghost_0(y)| ≤ e^(−c) (PressureLawsAndTaggedPacketsPartIII §2.4(b) and (c): p divides y − head(y) in W(A), so ghost_0(y) and ghost_0(head y) differ by at most 1/p ≤ e^(−c)); and for y = e^W_(F,V)(wval x), ghost_0(y) = e_(F,V)(val x) (PressureLawsAndTaggedPackets §1.4), of norm N_w(lit cut V). The two values of x are distinct modulo p, so every z : {0, 1} → {0, 1} is allowed.
- (b) Otherwise take N_n failing with t = n. Along a nonprincipal ultrafilter (Mathlib `Ultrafilter`) the profiles converge to the profile of a world (compactness, PressureLawsAndTaggedPacketsPartIII §1.1(c), and Mathlib `isCompact_iff_ultrafilter_le_nhds`). It is forward, since a lifted projection vanishes iff all its ghost components do (W(A) has termwise operations), and those are limits of terms ≤ exp(n·p^j·a) → 0. Lit passes to the limit; (a) and the finiteness of the set give a contradiction.
- (c) The clause copy_bit of the arena gives a finite set of bands for (F, d, ε); (b) gives t; the clause model makes w ↦ N(c, ts, 0)(w∘z) realizable; the clause wall at core(−t) gives Long(·, t), as ⟨−t·H, q⟩ ≥ −t·a on {q₁ ≤ a}.

*Needs:* PressureLawsAndTaggedPackets §§1.4, 1.5 and 2.1; PressureLawsAndTaggedPacketsPartII §§1.1 and 1.2; PressureLawsAndTaggedPacketsPartIII §§1.1, 1.2 and 2.4; Mathlib `Ultrafilter`, `isCompact_iff_ultrafilter_le_nhds`.

Locators: OAI26lib AX/Hoist/Forward.lean (easy, long_wall), AX/Hoist/Bool.lean (lit, Lit, Beam, beam, lamp, copy, at every prime p); proved in the collection's Lean development. The manuscript reads digits with a digit bound under outer limits (OAI26TSF §8.6.2, pp. 207–213); (b) is the compactness step that replaces them.

*Status:* T1 given the cited sections. WAPI is the deep term (PressureLawsAndTaggedPackets §2.1); it holds by PressureLawsAndTaggedPacketsPartIII §4.9(d) (4.18).

**Checks.**

- *The ratio and the slope at p = 2.* For b = (1, 2) and p = 2, d·b_b ≤ log 2 allows d ≤ log 2/2 ≈ 0.346574; the radar uses d = depth(i) = 2·beat on the X-wires, with d·b_b = 4·beat = log 2/2.
- *The shell of rule (vi).* At p = 2 and a_b = 1, slab(b) is the shell (1, 2) of world rule (vi) of PressureLawsAndTaggedPackets §2.1, of mass 1/2 and moment log 2 (PressureLawsAndTaggedPackets §1.2, Checks); Lit is then the hit at height 0 and slope d through one digit, and d·b_b ≤ log p makes every bound c ≤ d·q₁ on a cell of the slab at most log p, where Deep_1 is a bound on ghost_0 alone.

### 4.16 Cabins, shields and the radar statement

Let B be a beacon for (A, a) that is good at some beat (3.13(c)), so that its depths depth(i) are defined (4.14(c)), C a coast of B, K a number field, H costs over (S, K) and v : K → ℂ_2. A *cabin* on a finite nonempty set α is bits wire_i : α → ℤ/2 for the wires i and echo_(j,K) : α → ℤ/2 for the entries j and K ∈ sea(j). Then air_j = chord_(joins j)(wire) − Σ_K echo_(j,K) in ℤ/2 (1.2(a)); In = Σ_i record(core(depth i), wire_i); and Out = Σ_j record(core(beat), air_j). The *ports* of the coast are the wires i, with colour color(i) and bit send(i) = wire_i, and the pairs (j, K), with colour K and bit echo_(j,K). Shield(d, c), for a configuration c on α, means that c holds every port bit at core 0 and at here(a, dab_(color,d)(f)) for every face f of its colour; Back(t, c), for t = (t_i), means that c holds wire_i at core(−t_i) for every wire. toll(B) = Σ_i depth(i)·log 2·mass(color i).

Radar(H, v, C) is the statement: for every real ρ < credit(J) − toll(B) there are d > 0 and t = (t_i) with all t_i ≥ 0 such that for every finite nonempty α, cabin on α and valid c on α with Shield(d, c) and Back(t, c):

      H_fin(v)(c + In) + ρ ≤ H_fin(v)(c + Out).

Shield(d, c) implies that c holds every air_j at core 0, and Shield and Back persist when a configuration is added to c.

(a) *At a prime p.* Let p be a prime, b > 0 a beat and dep(i) > 0 depths on the wires with 2b ≤ dep(i)·minima(i) and dep(i)·p·minima(i) ≤ log p; b and dep are then *admissible for p*. When the tint is good, so that every minima(i) is positive, a wire i has a depth admissible for p at the beat b exactly when 2b·p ≤ log p, for instance dep(i) = 2b/minima(i). Let B be a beacon at beat b (3.13(c)). band_p(i) = (minima i, p·minima i), area_p(d, i) = slab(band_p i) ∩ halo(color i, d), and desk_p(d) has the windows area_p(d, i), tags mark(i) and threshold 2b. dab_p(f) = (log p/log 2)·dab(f), so that a point y ∈ Mom lies in halo(K, d) iff dab_p(f)(y) < log p for every face f. A *cabin at p* is bits wire_i : α → {0, 1} and echo_(j,K) : α → ℤ/p, with air_j = chord_(joins j)(wire) − Σ_K echo_(j,K) in ℤ/p, In = Σ_i record(core(dep i), wire_i) and Out = Σ_j record(core(b), air_j). Shield_p uses dab_p in place of dab, Back is as above, and toll_p = Σ_i dep(i)·log p·mass(color i). Radar_p(H, v, C), for v : K → ℂ_p, is the statement Radar with these objects. At p = 2, b = log 2/8 and dep(i) = 2b/minima(i) the constraints hold (2b = dep(i)·minima(i), and dep(i)·2·minima(i) = log 2/2 ≤ log 2), and Radar_2 is Radar. The manuscript's constants b = log p/(2p²) and dep(i) = p·b/minima(i) (OAI26TSF §8.6.2, pp. 207 and 212) satisfy both constraints at every prime: dep(i)·minima(i) = p·b ≥ 2b and dep(i)·p·minima(i) = log p/2.

Route of the remarks (T1). air_j is a function of the port bits, which c holds at core 0; holding passes to c + x (PressureLawsAndTaggedPacketsPartII §1.2).

*Needs:* §§1.2, 3.13 and 4.14; PressureLawsAndTaggedPacketsPartII §§1.2 and 1.3.

Locators: OAI26lib AX/Radar/Surface.lean (Cabin, Cabin.air, Cabin.In, Cabin.Out, Coast.Port, Coast.color, Cabin.send, Cabin.Shield, Cabin.Back, Shield.add, Back.add, Shield.air), AX/Radar/API.lean (toll, Radar, for v an embedding into ℂ_2); the remarks proved in the collection's Lean development; (a) written here.

*Status:* definitions; the remarks T1.

**Checks.**

- *One entry, two wires.* If the entry j joins exactly the ordered pair (i, k) of an X-wire i and a Y-wire k and sea(j) = ∅, then air_j = wire_i·wire_k in ℤ/2: the chord of the single ordered pair. Out records this product at core(beat), and In records wire_i at core(2·beat) and wire_k at core(2·beat/δ).
- *Bits must be read modulo p.* At p = 3 a cabin with air and echoes in ℤ/2 would give chord(wire) − air − Σ echo ∈ 2ℤ, which can have norm 1 in ℂ_3, as 2 does, so no valuation bound would follow; reduction modulo p makes the difference a multiple of p, of norm at most 1/p.
- *Which beats are admissible.* For a good tint a wire i has a depth admissible for p at the beat b exactly when 2b·p ≤ log p, since dep(i) must lie between 2b/minima(i) and log p/(p·minima(i)), with minima(i) > 0. For the beat log 2/8 of 3.13(a), 2b·p = p·log 2/4 is ≈ 2.252728 ≤ log 13 ≈ 2.564949 at p = 13 and ≈ 2.945876 > log 17 ≈ 2.833213 at p = 17; as p·log 2/4 − log p increases for p ≥ 6, a good beacon of 3.13(a) with a wire has admissible depths at the primes up to 13 only. The larger primes take a good beacon at a smaller beat (3.13(d)), such as the manuscript's b = log p/(2p²), for which 2b·p = log p/p.

### 4.17 The radar theorem

**Theorem.** Under WAPI, let B be a good beacon for (A, a), C a coast of B, H costs over (S, K), v : K → ℂ_2 and R an arena of H at v that is a bank (1.1(d)). Then Radar(H, v, C).

The steps, for Ready(C, d) with d ≤ 1/4, Shield(d, c), Valid(c, ts) and pin_i the bit wire_i read in ℂ_2:

(a) some signal model with a symbol x has ‖eval w‖ = N(c, ts, 0)(w) for every word w whose leaves c holds at core 0;

(b) val(y − e_halo(y)) ≥ log 2 for y = x(port bit), the halo being that of its colour;

(c) if c holds air_j at core(beat), adding the Ask test of j for desk(d) and pin to ts does not raise cost(c, ts);

(d) for valid c, cost(c, Ask(J, desk(d), pin)) ≤ H_fin(v)(c + Out);

(e) there are t_i ≥ 0 such that for every finite nonempty α, cabin and valid c with Shield(d, c) and Back(t, c): H_fin(v)(c + In) ≤ cost(c, Full(desk(d), pin)) + Σ_i (fee(d, i) + d), where fee(d, i) = −2·beat·mass(area(d, i)) + depth(i)·moment(area(d, i)).

(f) **Theorem at every prime.** Under WAPI, let p be a prime, b and dep as in 4.16(a), B a good beacon at beat b for (A, a), C a coast of B, H costs over (S, K), v : K → ℂ_p and R an arena of H at v that is a bank. Then Radar_p(H, v, C). The Theorem above is its case p = 2, b = log 2/8, dep(i) = 2b/minima(i).

Route (T1 given 1.1, 1.2, 4.14–4.16 and the cited sections).
- (a) Quotient α by the records at core 0, and the clause model of the arena (PressureLawsAndTaggedPacketsPartIII §1.2(b)).
- (b) Cut y by the faces of its colour one at a time; the clause wall at here(a, dab f) bounds the outer piece by 1/2, that is val ≥ log 2; 4.14(a).
- (c) The clause add_test with slack (a, b) = (0, 0) needs the target h_k on Z(j). The integer identity chord(wire) = air + Σ echo + 2m, m integer-valued, gives val(chord(x pin) − x(air) − Σ x(echo)) ≥ log 2, as |2| = 1/2 and x is a contraction. val(e_Z x(air)) ≥ h_k by wall at core(beat), h_k ≤ beat·q₁ on Z(j); the echoes vanish on Z(j) up to val ≥ log 2 by halo ∩ Z(j) = ∅ and (b); and h_k ≤ 2·beat ≤ log 2. Then pin → e_halo(pin) (1.2(a)(iv) and (b)) → e_area(pin) (1.2(b), with Z(j) ⊆ {q₁ > 1}, the halos inside {q₁ > −d} and the capture of Ready), which is the song of desk(d); subcells by contraction.
- (d) Add the Ask tests to c + Out one at a time by (c); the clause base gives cost(c + Out, ∅) = H_fin(v)(c + Out); then mono.
- (e) For each wire, 4.15(c) on band(i), of ratio 2 (depth(i)·2·minima(i) = 4·beat ≤ log 2), with ε = d gives t_i. H(c + In) = R(c + In, ∅) ≤ R(c + In, Full) by base and mono. Add record(core depth(i), wire_i) one at a time: cost(c′ + rec, ts) ≤ cost(c′ + rec, ts + tilt) ≤ cost(c′, ts + tilt) + d ≤ cost(c′, ts) + fee(d, i) + d, where tilt is the Full test of i with target 0 + depth(i)·r: the Meets that 4.15(c) asks follows from the clause test at tilt and (b); the price of tilt from add_test with slack (−2·beat, depth(i)), which is ≥ 0 on the band.
- The Theorem. loss(d) = Σ_i (depth(i)·moment(area(d, i)) + d) = cap(desk d) + Σ_i (fee(d, i) + d) → toll(B) (4.14(d)); choose d with Ready(C, d), d ≤ 1/4 and ρ < credit(J) − loss(d). Then H(c + In) + ρ < R(c, Full) + credit(J) − cap ≤ R(c, Ask) ≤ H(c + Out) by (e), the bank inequality (J fits desk(d), ts = ∅, |pin| ≤ 1) and (d).
- (f) The same steps with p in place of 2. (b) with dab_p gives val ≥ log p. In (c) the identity chord(wire) = air + Σ echo + p·m in the integers gives val ≥ log p (|p| = 1/p), and h_k ≤ 2b ≤ log p. In (e), 4.15(c) applies on band_p(i), of ratio p, with dep(i)·p·minima(i) ≤ log p, and add_test with slack (−2b, dep(i)) is ≥ 0 on band_p(i) as dep(i)·minima(i) ≥ 2b. Ready(C, d), which 4.14(d) gives for small d, B being good at the beat b, gives the capture into area(d, i) ⊆ area_p(d, i); and J fits desk_p(d), since it fits the desk with windows area(d, i), tags mark(i) and threshold 2b (4.14(d)) and area(d, i) ⊆ area_p(d, i). loss_p(d) → toll_p by 4.14(b), ell(band_p(i)) being log p. The banks at every prime are those of 2.8.

*Needs:* §§1.1, 1.2, 4.14, 4.15 and 4.16; PressureLawsAndTaggedPacketsPartIII §1.2; PressureLawsAndTaggedPackets §2.1.

Locators: OAI26lib AX/Radar/Receiver.lean, AX/Radar/Spray.lean, AX/Radar/Mixer.lean, AX/Radar/Response.lean, AX/Radar/Charge.lean, AX/Radar/Rate.lean (radar, under the instance WAPI, for v an embedding into ℂ_2); the Theorem proved in the collection's Lean development; (f) written here. The manuscript's activation bounds the cost of the pure task at any prime with s = log p/(2p²) and copies at distance sp/a (OAI26TSF Theorem 8.45, first assertion, p. 204, with §8.6.2, pp. 207 and 212); the library works at p = 2 with beat = s and depth(i) = 2·beat/minima(i), and with the bank inequality in place of a task cost; (f) carries the route to every prime.

*Status:* T1 given the cited sections. The deep terms are WAPI and the hypothesis that R is a bank; 2.8 builds such arenas from scenes with modular prices, and 4.18 removes WAPI.

**Checks.**

- *The toll at p = 2.* An X-wire has depth 2·beat = log 2/4 ≈ 0.173287 and contributes (log 2)²·m/4 ≈ 0.120113·m to toll(B), m the mass of its colour; a Y-wire has depth 2·beat/δ, its band being (δ, 2δ). A toll with ell(band) = log 2 replaced by the mass of the band would not be the limit of the fees (4.14(b)).
- *The constants at p = 3.* With b = log 3/18 ≈ 0.061034 and dep(i) = 3b/minima(i): dep(i)·minima(i) = 3b ≥ 2b, and dep(i)·3·minima(i) = 9b = log 3/2 ≈ 0.549306 ≤ log 3; the thresholds h_k ≤ 2b ≈ 0.122068 stay below log 3, as (c) needs.

### 4.18 The radar without the world rules, and for scenes with modular prices

**Statement.**

(a) For every prime p, every b and dep as in 4.16(a), every bank arena R of costs H over (S, K) at v : K → ℂ_p, every good beacon B at beat b and every coast C of B: Radar_p(H, v, C). In particular Radar(H, v, C) for every bank arena of H at every v : K → ℂ_2, every good beacon and every coast.

(b) For every scene S with modular prices and every number field K there are costs H over (S, K) such that, at every prime p and every v : K → ℂ_p, some arena of H at v is a bank, and Radar_p(H, v, C) holds for every such v, every chart, every b and dep admissible for p (4.16(a)), every good beacon at beat b and every coast; in particular Radar(H, v, C) for every v : K → ℂ_2.

(c) (b) holds for the star scene over every nonempty set of axes (ArithmeticTensorProductFormulaPartX §3.3), with no hypothesis.

Route (T1).
- (a) WAPI holds at every scene and every prime (PressureLawsAndTaggedPacketsPartIII §4.9(d)); apply 4.17(f), and 4.17 at p = 2.
- (b) The costs of 2.8(b), and (a) at each bank arena.
- (c) The star scene has modular prices (ArithmeticTensorProductFormulaPartX §4.2(a′)); apply (b).

*Needs:* §§2.8 and 4.17; PressureLawsAndTaggedPacketsPartIII §4.9; ArithmeticTensorProductFormulaPartX §§3.3 and 4.2.

Locators: OAI26lib AX/Radar/Rate.lean (radar), AX/Bank/FromScene.lean (from_scene); the library makes the discharge of WAPI inside proofs (EllipticRank/Production.lean); this section is written here.

*Status:* T1 given 2.8, 4.17 and the cited sections.

**Checks.**

- *Nothing is left conditional in (c).* For the star scene both deep terms are discharged: WAPI by PressureLawsAndTaggedPacketsPartIII §4.9(d) and modular prices by ArithmeticTensorProductFormulaPartX §4.2(a′); the remaining hypotheses of Radar, Shield and Back, are conditions on the configuration, not on the costs.

### Examples

The halo of the one sector of the line (4.14, Checks); a cabin with one entry joining two wires (4.16, Checks); the toll at the prime 2 and the constants at the prime 3 (4.17, Checks).

### Dependencies

4.14 needs 3.10, 3.13, ActivationOfProjectedProductsPartII §4.14, PressureLawsAndTaggedPacketsPartIV §5.10, PressureLawsAndTaggedPackets §1.2 and ArithmeticTensorProductFormulaPartII §1.4. 4.15 needs PressureLawsAndTaggedPackets §§1.4, 1.5 and 2.1, PressureLawsAndTaggedPacketsPartII §§1.1 and 1.2 and PressureLawsAndTaggedPacketsPartIII §§1.1, 1.2 and 2.4. 4.16 needs 1.2, 3.13, 4.14 and PressureLawsAndTaggedPacketsPartII §§1.2 and 1.3. 4.17 needs 1.1, 1.2, 4.14, 4.15, 4.16, PressureLawsAndTaggedPacketsPartIII §1.2 and PressureLawsAndTaggedPackets §2.1. 4.18 needs 2.8, 4.17, PressureLawsAndTaggedPacketsPartIII §4.9 and ArithmeticTensorProductFormulaPartX §§3.3 and 4.2.

The clauses of ActivationOfProjectedProductsPartII §4.14 that 4.14 uses: ranges, clause (a), and the validity of groupings, clause (c).

## Downstream consumers

A citation of this roadmap in the family's numbering, "§n" or "§n(x)", refers to the section with minor id n (Conventions).
- *ActivationOfProjectedProductsPartV* uses 1.1(d) (the bank class, and 1.1(a) in a Check), 1.2(a) (chords), 2.8(b) (banks from scenes), 3.9 with (d) and (e) (tints, spots, facets, prisms and light), 3.10(a) and (b) (momentum cells and box spots), 3.11 (bins), 3.13 with (b) (beacons, credit and the shine theorem), 4.14(a), (b) and (c) (dab forms, first moments of halos, coasts), 4.16 (cabins, Shield, Back, In, Out, the toll and Radar) and 4.17 (the radar theorem). Its chain: certificates give light (ActivationOfProjectedProductsPartV §§1.4 and 1.5(e)) and light a good beacon (3.13(b)); under WAPI a bank at an embedding into ℂ_2 and a good beacon give the radar (4.17), the radar a call (ActivationOfProjectedProductsPartV §2.9(d)), and a call the activation inequality (ActivationOfProjectedProductsPartV §3.14(c) and (d)); ActivationOfProjectedProductsPartV §3.14(f) composes this with the banks from scenes of 2.8(b). Banks are built at every prime; only the prime 2 enters that inequality.
- Through ActivationOfProjectedProductsPartV, the activation inequality of ActivationOfProjectedProductsPartII §4.15(c), whose manuscript counterpart is Proposition 8.43 with Assumption 8.62 (OAI26TSF, pp. 203 and 222), and through it the assemblies behind ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness named in the Summary, and the roadmaps that apply the inequality with the calculus of ActivationOfProjectedProductsPartII.

## Scope and ownership

This roadmap owns:
- stencils with their scores, goodness and credit, desks with their cap and fitting, the tests Full and Ask, and the bank class (1.1); chords and their laws, and the vanishing and localisation of products under an action (1.2); glasses, lenses, routes and foci (1.3); tests, validity, Meets, prepared probes, final taps, implementing tapes and quotes over a normed field other than ℂ_p (1.19); local worlds, admissible tapes, Bound, taps, evaluable signals and the evaluation algebras A_W(x) with steepness, guards, supports, projections, values and profiles, jobs, trials and blocks (1.20);
- stages, Keeps, reaches, commands, trios and the midpoint step (2.4); voices, dials, rehearsals, cues, played voices, Passes, endpoint, Shines and Amplifies, with the dial trio, the dial charge and the lift (2.5); reels, tunes, Sound and rigs (2.6); coverFee, tickets and the bank inequality at one engine (2.7); banks from pools of hydro engines, from formulas and from scenes (2.8);
- tints, spots, facets, prisms and light (3.9); momentum cells and boxes as spots (3.10); bins, zones and the scores score_i (3.11); lexicographic scores in every dimension (3.12); beacons at every beat and the shine theorem (3.13);
- halos, dabs, coasts, Ready and the desk of a beacon (4.14); literal bits, Lit, Beam and Long (4.15); cabins at 2 and at every prime, ports, Shield, Back, tolls and the radar statements (4.16); the radar theorem at 2 and at every prime (4.17) and its forms without the world rules (4.18).

The local worlds and evaluation algebras of 1.20 are those behind the route of the arena of a pool of PressureLawsAndTaggedPacketsPartIII §1.3, which names them by library locator; they are defined here. Tests, validity, Meets, implementing tapes and quotes over every normed field belong to Layer 1 of PressureLawsAndTaggedPacketsPartIII, beside its §§1.2 and 1.3, which state them over ℂ_p for a number field; 1.19 states them at the generality of 1.1(c) and 2.4–2.7, and agrees with those sections at ℂ_p. 2.8(c) is the general form of 2.8(b) for the costs of any formula; 3.12(c) and (d) extend 3.12(a) and (b) from ℝ³ to ℝⁿ; 3.13(c) and (d) extend 3.13(a) and (b) to every beat; 4.16(a) and 4.17(f) extend 4.16 and 4.17 to every prime, with bits read modulo p; each filed form is a case of its general form.

It leaves to named roadmaps:
- scenes, frames, cells, slabs, Λ, masses and moments, signal models, words, W(A) and its lifted projections, worlds, Forward, the world rules and WAPI to PressureLawsAndTaggedPackets §§1.1–1.5 and 2.1;
- sites, configurations, the cost class, means, engines and their laws, Mix_u, Has, formulas, the product formula from modular prices, the engines E_r and the costs of a formula to PressureLawsAndTaggedPacketsPartII §§1.1–1.5, 2.7, 2.9, 3.10 and 3.11, and the modular prices of a scene to PressureLawsAndTaggedPacketsPartII §1.13(e), recalled in ArithmeticTensorProductFormulaPartX §2.5;
- signal models and words over every normed field, realizable profiles and their compactness, tests, Valid, Meets, arenas and their clauses over ℂ_p, pools, implementing tapes, quotes and the arena of a pool over ℂ_p, heads and Deep, and the theorem that WAPI holds to PressureLawsAndTaggedPacketsPartIII §§1.1, 1.2, 1.3, 2.4 and 4.9;
- sectors, cones, faces, slopes, the angular measure, mass, the density and polar form of Λ on Mom, and charts to PressureLawsAndTaggedPacketsPartIV §5.10;
- actions of a scene on an algebra over a commutative ring to PressureLawsAndTaggedPacketsPartV §2.3(b);
- the dilation and the tail bound of Λ to ArithmeticTensorProductFormulaPartII §1.4(c) and (d);
- the star scene and the theorem that it has modular prices to ArithmeticTensorProductFormulaPartX §§3.3 and 4.2;
- activation problems and their ranges, groupings, knots and tangents to ActivationOfProjectedProductsPartII §4.14, boxes to the Conventions of ActivationOfProjectedProductsPartII (used in ActivationOfProjectedProductsPartII §4.14(c)), and the activation inequality to ActivationOfProjectedProductsPartII §4.15;
- chunks, fleets, Wet and payoffs to ActivationOfProjectedProductsPartIII §2.18, which ActivationOfProjectedProductsPartII §4.14(d) cites for them; the rows R(S, L) to the Conventions of ActivationOfProjectedProductsPartIII (used in ActivationOfProjectedProductsPartIII §3.15); fences, cages, ignition, flash, the slot signals, the products emit_j, hydro engines and the existence of cages on windows to ActivationOfProjectedProductsPartIII §3.15, and the theorem that the engines of nominal inner data are hydro engines to ActivationOfProjectedProductsPartIII §3.16.

## Exact supplier contracts

### From Mathlib

- `PadicComplex` (ℂ_p), `ZMod`, `EReal`, `EuclideanSpace`, `MvPolynomial`, `Ultrafilter`, `SeparationQuotient`, `IsUltrametricDist`, `InnerProductSpace.toDual`, `Nat.floor`.
- `geometric_hahn_banach_open` (Analysis/LocallyConvex/Separation.lean): an open convex set and a disjoint convex set are separated by a continuous linear form, strictly on the open set; `IsOpen.add_left` and `Convex.add` for the sum of two windows (1.2(b)).
- `lebesgue_number_lemma_of_metric` (Topology/MetricSpace/Pseudo/Lemmas.lean) and `IsCompact.uniformContinuousOn_of_continuous` (Topology/UniformSpace/HeineCantor.lean) for glasses (1.3(b)).
- `MeasureTheory.tendsto_integral_of_dominated_convergence` (MeasureTheory/Integral/DominatedConvergence.lean), along sequences, for the halo moments (4.14(b)); `Convex.addHaar_frontier` (Analysis/Convex/Measure.lean), the frontier of a convex set being null, for boxes (3.10(b)).
- `Real.add_one_le_exp` for the bins (3.11(a)); `IsCompact.exists_isMinOn` (Topology/Order/Compact.lean) for lexicographic scores (3.12); `isCompact_iff_ultrafilter_le_nhds` (Topology/Compactness/Compact.lean) for the compactness step (4.15(b)).

### From TauCetiRoadmap.PressureLawsAndTaggedPackets

- §1.1: scenes, frames, M_F, q₁, site_F, cells and cuts, slabs; the intersection and dilation of cells.
- §1.2: Λ, mass and moment; Λ(t·U) = Λ(U)/t; mass(slab(b)) = μ_b and moment(slab(b)) = ℓ_b.
- §1.3: signal models, symbols, words and evaluation, the laws of the projections.
- §1.4: W(A), ghosts, D, Deep, lifted projections and wval, with ghost_0 of a lifted projection the projection of ghost_0.
- §1.5: worlds, N_w, forward worlds.
- §2.1: the world rules (rule (vi)) and WAPI.

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartII

- §§1.1 and 1.2: sites, core, configurations, goodness, validity, holding, records, Mix_t, pull-backs.
- §1.3: costs over (S, K) and the flavours fin(v).
- §1.4: means, monotone between bounded functions, additive and normalised.
- §1.5: engines over a set of rows at a ring map, with tapes, used, Has, Mix_u and the laws mono, mono_tap, mono_split, convex and tap; the constant engines as Checks.
- §1.13(e): the modular prices of a scene.
- §2.7: formulas; §2.9: a formula exists for every scene with modular prices and every number field.
- §3.10(a): the engines E_r of the representatives r of fin(v), with values at the empty tape the limits of the spot costs, bounded in r.
- §3.11(b): the costs of a formula, with C_fin(v) the toll of fin(v) under the formula's mean at v.

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIII

- §1.1: signal models, symbols and words over every normed field, realizability, the bound of a profile and the compactness (c).
- §1.2: tests, windows, Valid, Meets, arenas with the clauses compact, base, mono, model, wall, test, add_test and copy_bit; the definitions of §1.2(a) are read over every normed field in 1.19.
- §1.3: pools, implementing tapes and quotes with their API (quotes well defined, bounded, a held test paid by its fee), and the arena of a pool (a); implementing tapes and quotes are read over every normed field in 1.19, with the API facts that hold there.
- §2.4(b) and (c): heads and Deep through ghost_0 of heads.
- §4.9(d): WAPI holds.

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIV

- §5.10: Mom, slopes, dir, slope, sectors, cones, faces, interiors cut out by the strict face inequalities (a), the angular constant κ, the density κ/|p|^(#ι+2) and the polar form of Λ (c), and charts (f).

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartV

- §2.3(b): actions of a scene over a commutative ring, with the algebraic laws of the projections of a signal model and no norm; the signal models over ℂ_p are actions.

### From TauCetiRoadmap.ArithmeticTensorProductFormulaPartII

- §1.4(c): the image of Λ under x ↦ a·x is a·Λ; §1.4(d): Λ({‖x‖ > s}) is finite, so a window and a slab have finite mass.

### From TauCetiRoadmap.ArithmeticTensorProductFormulaPartX

- §2.5: scenes with modular prices, the definition of PressureLawsAndTaggedPacketsPartII §1.13(e) recalled; §3.3: the star scene; §4.2(a′): the star scene over every nonempty set of axes has modular prices.

### From TauCetiRoadmap.ActivationOfProjectedProductsPartII

- §4.14(a): activation problems on ι, with sectors s_X, s_Y, s_Z of PressureLawsAndTaggedPacketsPartIV §5.10, and their ranges (3.9, 3.13, 4.14); §4.14(c): groupings and their validity (3.9, 3.13, 4.14), with the boxes box(c, w) of the Conventions of ActivationOfProjectedProductsPartII and the density dens(R) as §4.14(c) uses them (3.10); §4.14(e): tangent(c, z) = 2cz − c² and the comparison 2|z − c| < |c − c′| ⇒ tangent(c′, z) < tangent(c, z) (3.11).
- ActivationOfProjectedProductsPartII §4.14(d) cites ActivationOfProjectedProductsPartIII §2.18 for chunks and fleets, which are used from there (below). ActivationOfProjectedProductsPartII §4.15 states the activation inequality, the end of the chain described under Downstream consumers above.

### From TauCetiRoadmap.ActivationOfProjectedProductsPartIII

- §2.18: chunks of shape (l, m, n) with their slots and entries; rates wet at q, Wet(R, q) (0 < q ≤ 1/100, positive rates and, when n ≥ 1, the scalar case, l = m = 1 and Σ_j R(x(0, j)) ≤ 4q·R(y(0, 0)), or the matrix case), both cases homogeneous in R; the payoff (1 − 20q)·Σ R(x) of a chunk over its x-slots; fleets, wet when every chunk is, with payoff(R, q, h) = Σ_k h_k·payoff_k(R, q) for heights h.
- §3.15: the rows R(S, L) of its Conventions as §3.15 uses them, fences and their sides, the west fence, cages, ignite, flash, the slot signals spawn_s and the products emit_j, the class of hydro engines with the laws blank and earn, and (a), a cage exists on every family of windows.
- §3.16(a): for every prime p, field K, ring map v : K → ℂ_p and representative r of fin(v), the engine E_r over R(S, ℂ_p) is a hydro engine.

## References

- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, December 19, 2026 edition (machine-written, not peer reviewed). Proposition 8.43 (p. 203); Definition 8.44 and Theorem 8.45 with its rules and the Wishart estimate (p. 204); §8.6 (from p. 205); §8.6.2 (pp. 207–213, with s = log p/(2p²) on p. 207 and the copy distance sp/a on p. 212); Definition 8.61 and Assumption 8.62 (p. 222).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math at commit 25d68c0, folders lean/OAI/NumberTheory/EllipticRank/Apex (Weave, Chorus, Bank, Prism, Mist, Hoist, Radar, Burn/Hydro.lean, ACT/Cert.lean) and lean/OAI/NumberTheory/RankCircuits/Virtual, with the file lean/OAI/NumberTheory/RankCircuits/Spectrum/Test.lean (machine-written, not refereed); cited by path and declaration in each section.
