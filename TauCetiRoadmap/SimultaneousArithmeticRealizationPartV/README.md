# Roadmap: simultaneous arithmetic realization, part V

**Summary.** The programme this roadmap serves ends in three results that the source collection's formal assemblies reach from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (ZerosOfEllipticLFunctions); the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing); and the Tate–Shafarevich group of an abelian variety over a number field is finite (TateShafarevichFiniteness). One step of each assembly is the *realization theorem* of the five-part roadmap SimultaneousArithmeticRealization, and this fifth part proves it, on the vocabulary of the first part and the tools of Parts II–IV, by applying the two headline theorems of SimultaneousFeasibilityOfPrices.

Throughout, t is a theater of SimultaneousArithmeticRealization (from Layer 3 on, a script), r a shard, and the environment is the letter environment of the studio of t at r. A *pile* is a packet of the theater's kit with tone, read at r; a *hinge* of a pile is two of its seats and a motor of the translator on three distinct roots, and the pile is *steady* at δ when bending one seat by the translate of the other raises entropy by at most δ. A *play* of a script is a mask supply with near-winning piles for its demands; its *trip* is the expedition whose raw stations are the stations of the cast's packets and whose issues are their notes, paired at table marks with the table operator.

The headline theorems:
- *The realization theorem.* Under the world rules WAPI and the prism statement PrismAPI, every script whose theater has a house has a booking: a shard, a cast with Quality and Meets, and the contract for the cast's palette at the extra laws Direct and Voice. Both hypotheses being theorems, this holds outright.
- *Ready expeditions have contracts.* For every environment, palette and ready expedition, the contract of the palette at the expedition's extra laws holds.
- *Absorption.* Under rolling, every near-winner of the receipt of a bill whose noise piles are steady at dust^64, with at most H² noise piles and destinations of volume at most H², is steady at dust^8; and a pile steady at dust^8 on a shape of volume at most H² is flat wherever the activation inequality holds.
- *Readiness.* Under WAPI, the trip of a play is ready as soon as the theater rolls and is social, the supplier of every key other than a table mark is steady at dust, and the studio at the play's shard satisfies the activation inequality; under PrismAPI as well, a house gives all four.

Four families place it: SimultaneousArithmeticRealization and its Parts II–IV supply theaters, scripts, houses, piles, the translator, the table operator, shades, the dye theorem, receipts, the ledger and plays; SimultaneousFeasibilityOfPrices and its Parts II–IV supply palettes, contracts, expeditions, readiness, quotes, the wallet bank of a ready expedition and the inventory theorem; ActivationOfProjectedProducts supplies traces and entropy at a foot, and its Part II the activation inequality; PressureLawsAndTaggedPackets and its Parts III–V supply WAPI, PrismAPI, kits, estates and decks.

## How to read the build

Layer 1 treats absorption at piles: hinges and steadiness, bending by a gear, the centre of a hinge and its open frame, loot on the doubled shape, screens and the entropy of tests, the squeeze that makes near-winners steady, and the flatness of steady piles. Layer 2 treats the tags of mask entries: publishing a pile from a manuscript, ink and drafts, seals, posters and glyphs, posters from slot and table plays, and the steadiness of top mask entries. Layer 3 treats plays and casts: the supplier and cast of a play with Quality and Meets, steadiness from a house, the existence of a play, and the winner bounds from agreement on plain queries. Layer 4 treats the trip of a play: its issues, absorption and payment at the trip, and readiness. Layer 5 treats quotes, choruses and voices, and states the realization theorem. A comparison with the manuscripts follows the layers.

## Conventions

- **Sources and status.**
  - OAI26TSF (*Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*) and OAI26BSD (*On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q*) are the manuscripts, cited by printed numbers and pages. OAI26lib is their formal library at commit 25d68c0; its locators are paths under lean/OAI/NumberTheory/EllipticRank, abbreviated GT/ = EllipticRank/Gate, followed by declaration names in plain type. They are the library's names, not Lean names of this roadmap. All three texts are machine-written and unrefereed.
  - Every section carries a status. *T1*: the route written is complete from Mathlib, the cited sections and earlier sections, whatever the status of the cited sections, and every inequality among the scales that it uses is written out from the dial; three of the clauses added beyond the family's numbering, 3.14(g), 5.24(d) and 5.24(e), also name in their status the cited sections their route rests on ("T1 given" followed by a section, or "T1 given the cited" for all the sections the route cites). *T2*: the statement is exact, the route names the library's steps in order with what each takes, and the side conditions the library closes by tactics without display are the library's. *Definitions*: a part of a section without a theorem. "Proved in the collection's Lean development" means that the library has a declaration with a closed term for the statement; no statement of this roadmap depends on a declaration of the library or on the library being free of sorry.
- **Numbering.** The other parts of the family and the roadmaps that use this one cite its sections as §1–§24; here the minor id is that number, and every clause keeps its letter. The one-clause statements of §§18 and 20 are their clause (a). Clauses outside the family's numbering take the next free letter.

  | Cited as | Here | Subject |
  | --- | --- | --- |
  | §§1–7 | 1.1–1.7 | hinges and steadiness; bending; the centre of a hinge; loot; screens and test entropy; near-winners are steady; steady piles are flat |
  | §§8–12 | 2.8–2.12 | publishing; ink; seals and posters; posters from plays; mask entries are steady |
  | §§13–16 | 3.13–3.16 | the cast of a play; steadiness from a house; a play exists; winner bounds from plain queries |
  | §§17–20 | 4.17–4.20 | the trip; absorption at the trip; paying at the trip; the trip is ready |
  | §§21–24 | 5.21–5.24 | plain prices from quotes; choruses; voices; the realization theorem |
  | §25 | Comparison with the manuscripts | the manuscripts against this part |
  | — | 3.14(g) | rolling from an estate |
  | — | 4.18(b), 4.19(d), 4.20(b) | absorption, payment and readiness under the four named hypotheses |
  | — | 5.24(d), 5.24(e) | ready expeditions have contracts; the realization theorem with WAPI and PrismAPI discharged |

  A citation "§n" or "§n(x)" of this roadmap, for n from 1 to 24, means the section with minor id n here and its clause (x).
- **The family and the numbering of its suppliers.** The roadmap SimultaneousArithmeticRealization has five parts, the later ones named with the suffixes PartII to PartV. Their subjects: cells and bricks, theaters, houses, hosts, uniform fees and far targets (the first); piles, the translator and the table operator (PartII); realization of live signals, integer letters and the initial stock (PartIII); receipts, awards and the tensorization of optimal scores (PartIV); absorption, tags and the realization theorem (this part). The parts of this family, SimultaneousFeasibilityOfPrices with its Parts III and IV, ActivationOfProjectedProducts and ActivationOfProjectedProductsPartII are cited by ids whose minor number is the number by which their families cite them: for instance SimultaneousArithmeticRealizationPartII §4.13 is the translation machine, SimultaneousArithmeticRealizationPartIV §4.13 players, matched tracks, runs, screens and pages, SimultaneousFeasibilityOfPricesPartIII §2.6 readiness, ActivationOfProjectedProducts §4.11 entropy at a foot and ActivationOfProjectedProductsPartII §4.15 the activation inequality. PressureLawsAndTaggedPackets with its Parts III, IV and V, ActivationOfProjectedProductsPartV and SimultaneousFeasibilityOfPricesPartII are cited at the ids of their sections.
- **Needs lines and Dependencies.** The sections of SimultaneousArithmeticRealization that a section uses are cited at the claims of its statement and route and listed, section by section and with the section sign, in the Dependencies paragraph of its layer. The Needs line of a section carries its other prerequisites: the sections of this roadmap, of SimultaneousArithmeticRealizationPartII, SimultaneousArithmeticRealizationPartIII and SimultaneousArithmeticRealizationPartIV, of SimultaneousFeasibilityOfPrices and its Parts II–IV, of ActivationOfProjectedProducts and ActivationOfProjectedProductsPartII, of PressureLawsAndTaggedPackets and its Parts III–V, and the Mathlib declarations. The prerequisites of a section are its Needs line together with its entry in the Dependencies paragraph of its layer. A section of another roadmap that only a Check of a section cites, as an illustration and not as a step of the statement or its route, is cited in that Check and listed in neither place: SimultaneousArithmeticRealizationPartII §6.21 in the Checks of 1.1, ActivationOfProjectedProductsPartII §3.12 and ActivationOfProjectedProducts §1.1 in those of 1.3, and SimultaneousArithmeticRealizationPartII §6.18 in those of 1.7.
- **Scales.** The dial of the theater (SimultaneousArithmeticRealization §2.7) has an environment (d, s, zmin, M, ε), the scale (J, l, L, G, M_I, B) of SimultaneousFeasibilityOfPrices §1.5, whose M is written M_I here, with H = M_I^(J^4), dust = 1/H and fee(w) = dust + w/G^64, and naturals N, n, k. The letter M alone is the environment's largest parameter; this part uses it only in bounds on the size of the stock. The facts used throughout:
  - (D1) 10^6 ≤ L, L^32 ≤ G, G^64 ≤ M_I ≤ H, so L ≤ G ≤ M_I ≤ H; H ≥ 10^6.
  - (D2) G^10000 ≤ N ≤ n ≤ H and (log(1/ε))^10000 ≤ N, so N ≥ 10^6 and 2G^100 ≤ N.
  - (D3) s ≤ H^(−10000) and ε ≤ s^(10^6); so s^k·H^j ≤ 1 for k ≥ j/10^4, and ε ≤ H^(−10^10).
  - (D4) The stock has at most M slots and at most M labels, the lane set D has #D ≤ 1/s, and 2M/s ≤ M² ≤ 1/ε, the first because 1/s ≤ M^(1/1000) and M ≥ 10^6, the second because the dial has M^(100000·d) ≤ 1/ε with d ≥ 10^6; so the slots of Pair(r), 2·#slots·#D ≤ 2M/s in number, are at most 1/ε, and so are the pairs of a label and a slot (SimultaneousArithmeticRealization §§1.1(e) and 2.8).
  - (D5) W ≥ ε^101 (SimultaneousArithmeticRealization §2.10(b)); E(r) = n·#(r × rows)·W and Z(r) = n·E(r) (SimultaneousArithmeticRealization §2.9).
  - v = ε² is the translator's share, arm = 2/v, the refinery's rate is written fuel, and leak = H·ε·s^20 (SimultaneousArithmeticRealizationPartII, Conventions (F1)); leak ≤ s^5 (SimultaneousArithmeticRealizationPartII §5.14(c)) and s^5 ≤ dust by (D3).
- **Notation.** The lab is the letter environment lab(r) of the studio space(r) of t at r, with symbol space Ω and D/Z = 1/E(r). Tests, reads and their order are those of PressureLawsAndTaggedPackets §1.6; X@d is the exact read of a signal or a seat's symbol X at depth d, and X@0 sets every depth of an exact test to 0. Traces τ, cold test values p_τ, feet ("τ is good for X"), bids, appending at a fee, known and live signals, start traces start(s), τ + s and roots(s, d), steps of a trace with their charge, and the entropy H_τ(X; f) at a foot are those of ActivationOfProjectedProducts §§3.6–4.11; seats, batches and rosters those of ActivationOfProjectedProducts §§5.12–5.13. H₀(s; f) is the entropy at the clean start of a finite root set s, and Hw the spectator entropy (SimultaneousArithmeticRealizationPartII §3.6(c)). A *frame* F is a trace τ_F with an exact test Γ_F for which it is good; tracks on a shape a at F are the tuned signals Ω → Label(a) live at Γ_F, and H(x) = H_(τ_F)(Γ_F; x) (SimultaneousArithmeticRealizationPartII §6.18); the *clean frame* on a finite root set R is start(R) with foot roots(R, 0) (SimultaneousArithmeticRealizationPartIV §4.13(a)). For a pile p on a: e(p), ht(p), deck(p) and ramp(p) (SimultaneousArithmeticRealizationPartII §2.5, SimultaneousArithmeticRealizationPartIV §1.2(a)); a seat w of p has the note note_w = sig_p∘sym_w, which covers its root and is a track of every clean frame containing its root, with H = e(p) (SimultaneousArithmeticRealizationPartIV §4.13(a)); x_w denotes that track. A *motor* is a seat of the refinery, the translator's multiplier pads (SimultaneousArithmeticRealizationPartII §4.11(a)); T_f is the translator with the motor f, and a gear g at F is a motor live at Γ_F, with go = T_g (SimultaneousArithmeticRealizationPartII §6.21(a)). A *mic* is a seat of the pump, a band o at F a mic live at Γ_F, O_(o,𝒯) the table operator of a table 𝒯 with the mic o, play_𝒯 and graph_𝒯(x) = (x, play_𝒯 x) its forms on tracks (SimultaneousArithmeticRealizationPartII §§5.14 and 6.21). Decks, push, map, prod, + and ent are those of PressureLawsAndTaggedPacketsPartV §§1.1–1.2. The seeds of a roll are θ ∈ Ω_R, averaged by 𝔼_θ (Mathlib `Finset.expect`); receipts, asks ask_θ, tolls, scores, merits, awards and near-winners are those of SimultaneousArithmeticRealizationPartIV §2.3, bills, invoices and pads those of SimultaneousArithmeticRealizationPartIV §2.7, rolling Rolling(t) that of SimultaneousArithmeticRealizationPartII §2.5(d).
- **Letters with several uses.** H is the scale; an entropy always carries an argument or a subscript (H(x), H₀, Hw, H_τ, H_open). s is the dial's small real; a second shard is written r′ and a finite root set R or Q. σ ∈ {+1, −1} is a sign; a scalar of the stock is written φ. Tables are written 𝒯, and in 5.23 𝒯_a, 𝒯_b, 𝒯_c, 𝒯_d; a shape is a, a homomorphism of shapes ψ. b is a bill in Layer 1 and the width knob b_p of an entry in Layer 2. K, L and J are sectors in Layer 2; the theater's number field occurs only through the clock weights wt_K = 1/[K : ℚ] (4.20). m is a trim function in 2.8–2.10 and Meets of a cast in Layers 3–5. A mode of a clock is written μ. d₁, d₂, d₃ are depths in 1.3. The seeds of a roll are θ, rows are i < 2N.
- **What carries depth.** The world rules WAPI (PressureLawsAndTaggedPackets §2.1) and the prism statement PrismAPI (PressureLawsAndTaggedPacketsPartIII §3.7) are instance arguments of exactly the statements that name them; both hold (PressureLawsAndTaggedPacketsPartIII §§3.8 and 4.9(d)), and 5.24(e) states the realization theorem with both discharged. An estate of a kit (PressureLawsAndTaggedPacketsPartIV §2.2) is defined under WAPI, because the hot lab of an arena is a lab only under the world rules; so are houses (SimultaneousArithmeticRealization §3.15(d)), and a statement that takes an estate or a house takes WAPI. A house is always a hypothesis: it is an estate of the theater's kit with the activation inequality (ActivationOfProjectedProductsPartII §4.15(c)) in every studio spaceAt(D, Z) of the theater. The definitions of this part (hinges, loot, duo decks, Marked, Manuscript, Ink, Draft, seals, posters, glyphs, the supplier and cast of a play, the trip, choruses) take neither WAPI nor PrismAPI. The theater's field is Galois over ℚ (SimultaneousArithmeticRealization §2.9); it enters only through costumes, shades and the dye theorem of SimultaneousArithmeticRealizationPartIII. SimultaneousArithmeticRealization §4.17(c) carries a count of primes under its own hypotheses; no statement of this part states, uses or composes it, and none mentions a curve, a height or an L-function.
- **Words with other meanings.** A *screen* of a bill (SimultaneousArithmeticRealizationPartIV §4.13(e)) is not a screen of SimultaneousArithmeticRealizationPartIII §1.2. A *seal* (2.10) is not the seal of a wallet bank (SimultaneousFeasibilityOfPricesPartII §2.7). A *play* (SimultaneousArithmeticRealizationPartIV §3.11) is not a threatening play of SimultaneousFeasibilityOfPrices §4.17. *Voice* and *Echo* are those of SimultaneousArithmeticRealization §§3.14–3.15, not the voices of ActivationOfProjectedProductsPartIV nor the echoes of SimultaneousArithmeticRealizationPartIII §1.2. *Ready* of a table (SimultaneousArithmeticRealization §1.2(e)), of an activation problem (ActivationOfProjectedProductsPartII §4.15(b)) and of an expedition (SimultaneousFeasibilityOfPricesPartIII §2.6) are three notions; "τ is ready for (A, B)" (ActivationOfProjectedProducts §4.10) is a fourth. *Absorption* at hinges (Layer 1), absorption of graphs (SimultaneousArithmeticRealizationPartII §6.21(d)) and absorption at the trip (4.18) are three statements, and none is the manuscript's absorption across tiers. A *wallet bank* (SimultaneousFeasibilityOfPrices §3.12(e)) is not a bank arena of ActivationOfProjectedProductsPartIV. A *quote* is that of SimultaneousFeasibilityOfPricesPartIII §2.7. The noise shapes fog_j of a bill and the joint note fog_W of a screen are those of SimultaneousArithmeticRealizationPartIV §§2.7(b) and 4.13(e); the fog of a shade is that of SimultaneousArithmeticRealizationPartIII §2.9; the two fee scales of Layer 2 are called dyefee(r) and pagefee(r). The noise decks mist_θ of a receipt are those of SimultaneousArithmeticRealizationPartIV §2.3. A *bill* (SimultaneousArithmeticRealizationPartIV §2.7(b)) is not the bill of a test (ActivationOfProjectedProducts §3.6).
- **Conventions with witnesses.**
  - *The arm of the translator.* arm = 2/v makes arm·q ≥ 1 for every stroke q, the strokes being the shares with |q/v − 1| ≤ s^10 (SimultaneousArithmeticRealizationPartII §4.11(c)): at q = (1 − s^10)v, arm·q = 2(1 − s^10) ≥ 1. With arm = 1/v it would be 1 − s^10 < 1, and the condition of 1.3(d) at the depths (0, 1, arm) would fail.
  - *The sign of a hinge.* For σ = +1, z_h = y_h + T x_h; for σ = −1, z_h = y_h − T x_h. In 4.18 the hinge (left z, right w, motor f, sign −1) has z_h = note_w − T_f note_z, the difference that readiness asks to absorb.
  - *Ramps descend along rows.* rise(i) = 5(2N − i) (SimultaneousArithmeticRealizationPartIV §1.2(a)), so rise(i − 1) = rise(i) + 5 for 1 ≤ i < 2N, rise(0) = 10N and rise(2N − 1) = 5.
  - *The fee scales of Layer 2.* dyefee(r) = ε^100000·D/Z and pagefee(r) = ε^10000·D/Z for the studio space(r), with D/Z = 1/E(r); so dyefee(r)/ε = ε^99999/E(r) ≤ pagefee(r).
- **Choices and junk values.** The award of a receipt is Mathlib's supremum on ℝ, 0 for a set not bounded above (SimultaneousArithmeticRealizationPartIV §2.3); the uses below are under Rolling(t), where the merits are bounded, except 3.13(a) and 3.16, which hold for either value: a near-winner is defined by the award itself, the value of a demand's coupon is the award of its bill, and the award of a pad is at most 0 with no hypothesis (SimultaneousArithmeticRealizationPartIV §2.7(d)). The least absolute representative of a class of ℤ/2^k is Mathlib's `ZMod.valMinAbs`. fix(𝒯) of 4.17 is 0 for a table that is not a signed cell table. Test values are used only for valid tests. The fresh seats, screens and rosters that routes take exist off every finite root set (ActivationOfProjectedProducts §5.12(d)); every statement holds for every choice.
- **Formal statements.** The headline theorems (the realization theorem 5.24(c) with 5.24(e), the contracts of ready expeditions 5.24(d), absorption 1.6(c) with 1.7(c), and readiness 4.20) are about theaters, scripts and houses, piles and tracks, traces and entropy at a foot, expeditions, palettes and contracts, whose carriers are other roadmaps' and in neither pinned library. None of them is statable at the pins, so the roadmap's Lean file states no theorem, and its module docstring names each of these headlines with the carriers it lacks. The scale arithmetic of the T1 routes (the rise inequality of 1.3(h), the squeeze arithmetic of 1.6(b)–(c), the page count of 2.8, the bounds of 2.10(a) and 2.12(b)) is algebra on reals that names none of these objects; it stands in the routes and Checks that write it out. The monotonicity step of 5.24(a) is Mathlib's `convexHull_mono` and is not restated.
- **Universes.** Number fields, sets of labels, alphabets and index sets lie in the lowest universe, as in the library.

## Layer 1: absorption at piles

A hinge bends one seat of a pile by the translate of another. Its gain is bounded by the credit of its centre, which a step of the clean trace turns into a pile on the doubled shape, the loot; comparing the loot with a near-winner on the doubled shard squeezes the gain, so near-winners of receipts with steady noise are steady, and steady piles are flat wherever the activation inequality holds.

### 1.1 Hinges and steadiness

Let t be a theater, r a shard and p a pile on a shape a at r. A *hinge* h of p consists of two seats left, right of p, a motor, their three roots pairwise distinct, and a sign σ ∈ {+1, −1}. R_h is the set of the three roots. At the clean frame on R_h put x_h = x_left, y_h = x_right, z_h = y_h + σ·T x_h (T the translator with the hinge's motor), pair_h = (x_h, z_h), a track on a × a, and gain(h) = H(z_h) − e(p). The pile p is *steady* at δ, Steady(p, δ), if gain(h) ≤ δ for every hinge h of p.

**Statement.**

(a) H(y_h) = e(p), and gain(h) ≥ 0.

(b) Steady(p, δ) and δ ≤ δ′ give Steady(p, δ′).

(c) If e(p) = vol(a), then Steady(p, 0).

(d) If Steady(p, δ), then for every finite root set R, seats u, w of p and a motor f, the roots of u, w and f pairwise distinct and in R, and every sign σ, at the clean frame on R: H(x_w + σ·T_f x_u) ≤ e(p) + δ.

Route (T1).
- (a) The note of a seat is a track of the clean frame with entropy e(p) (SimultaneousArithmeticRealizationPartIV §4.13(a)), and the clean-start entropy does not change when roots are added (SimultaneousArithmeticRealizationPartII §3.6(c)). The note of right covers its root (SimultaneousArithmeticRealizationPartIV §4.13(a)), and σ·T x_h is live at the clean start of the other two roots (SimultaneousArithmeticRealizationPartII §4.11(b)); data processing at a clean start (SimultaneousArithmeticRealizationPartIV §1.1(d)) with the zero homomorphism gives 0 ≤ H(z_h) − H(y_h) + 0, a constant having entropy 0 (ActivationOfProjectedProducts §4.11(c)).
- (b) The definition.
- (c) A track on a has entropy at most vol(a) (SimultaneousArithmeticRealizationPartII §6.18(a)), so H(z_h) ≤ vol(a) = e(p).
- (d) (u, w, f, σ) is a hinge with roots in R whose z is x_w + σ·T_f x_u, and its entropy at the clean frame on R equals that at the clean frame on its own roots (SimultaneousArithmeticRealizationPartII §3.6(c)).

*Needs:* SimultaneousArithmeticRealizationPartII §2.5; SimultaneousArithmeticRealizationPartII §3.6; SimultaneousArithmeticRealizationPartII §4.11; SimultaneousArithmeticRealizationPartII §6.18; SimultaneousArithmeticRealizationPartIV §1.1; SimultaneousArithmeticRealizationPartIV §4.13; ActivationOfProjectedProducts §4.11.

Locators: OAI26lib GT/Hinge/Triad.lean (Hinge, Hinge.roots, Hinge.push, Hinge.z, Hinge.pair, Hinge.gain, Hinge.base, Hinge.gain_nn, Pile.Steady, Pile.Steady.mono, Pile.Steady.full); GT/Hinge/Turn.lean.

*Status:* definitions; T1.

**Checks.**
- *The null pile.* For the null pile (e = 0, SimultaneousArithmeticRealizationPartII §2.5(b)), H(x_h) = H(y_h) = 0, and the translate listens to x_h at cost s^8·vol(a) (SimultaneousArithmeticRealizationPartII §6.21(a)), so 0 ≤ gain(h) = H(y_h + σ·T x_h) ≤ 0 + 0 + s^8·vol(a): (a) and the listening fee pin the gain in [0, s^8·vol(a)].
- *Full piles need no estate.* The fountain of a shape has e = vol(a) (SimultaneousArithmeticRealizationPartIV §4.13(b)), so (c) makes it steady at 0 with no hypothesis on the kit; on the shape with no slots every pile has e = 0 = vol(a) and is steady at 0.
- *Distinct roots are needed.* If left and right were one seat, z_h = x_h + σ·T x_h would be supported on the roots of x_h and of the motor, and the gain would measure the translate of a seat against itself, which (d) never uses; the definition asks three distinct roots so that y_h is independent of the pair (x_h, motor), which (a) uses.

### 1.2 Bending

Let F be a frame, g a gear at F and T = σ·go for a sign σ.

**Statement.**

(a) For tracks x, z on a shape a and ψ ∈ Hom(a, c): H((x∘ψ, (z + T x)∘ψ)) ≤ H(x∘ψ) + H(z∘ψ) + s^8·vol(c).

(b) For tracks x, z on a, u, w on b and ψ ∈ Hom(a × b, c): H(((x, u)∘ψ, (z + T x, w)∘ψ)) ≤ H((x, u)∘ψ) + H((z, w − T u)∘ψ) + s^8·vol(c).

Route (T1).
- (a) T(x∘ψ) listens to x∘ψ at cost s^8·vol(c) and agrees with (T x)∘ψ up to ≡ (SimultaneousArithmeticRealizationPartII §6.21(a)); hence (x∘ψ, (z + T x)∘ψ) listens to (x∘ψ, z∘ψ) at that cost (SimultaneousArithmeticRealizationPartII §6.18(b)); then the listening bound and the subadditivity of pairs (SimultaneousArithmeticRealizationPartII §6.18(a)).
- (b) (a) for the tracks (x, u) and (z, w − T u) on a × b: T acts on pairs coordinatewise, and (z, w − T u) + T(x, u) = (z + T x, w).

*Needs:* SimultaneousArithmeticRealizationPartII §6.18; SimultaneousArithmeticRealizationPartII §6.21; SimultaneousFeasibilityOfPrices §1.1.

Locators: OAI26lib GT/Hinge/Turn.lean.

*Status:* T1.

**Checks.**
- *No translate.* At x = 0, T x ≡ 0 and (a) reads H((0, z∘ψ)) = H(z∘ψ) ≤ 0 + H(z∘ψ) + s^8·vol(c), true with slack s^8·vol(c). At ψ = 0 both sides of the pair are constant and (a) reads 0 ≤ s^8·vol(c).

### 1.3 The centre of a hinge

Let h be a hinge of a pile p on a, τ = start(R_h) the clean trace on R_h, gas the motor's symbol, run(·) the ramp read (SimultaneousArithmeticRealizationPartIV §4.13(d): the coordinate of row i read at depth rise(i)), and strokes the shares q with |q/v − 1| ≤ s^10 (SimultaneousArithmeticRealizationPartII §4.11(c)). The *centre* of h is C_h = gas@(−1) + pair_h@0, its *credit* is credit(h) = p_τ(C_h) + fuel, and its *open frame* is the step of τ at (gas@(−1), pair_h@0) (ActivationOfProjectedProducts §4.10), with foot pair_h@0; H_open is the entropy at that foot and the open price the cold value of the step.

**Statement.** For reals d₁, d₂, d₃:

(a) Σ_(ρ∈R_h) ht(ρ) = 2·ht(p).

(b) τ bids, in the cold mode, d₁·e(p) + d₂·e(p) + d₃·fuel for x_h@d₁ + y_h@d₂ + gas@d₃, and 2·ramp(p) + d₃·fuel for run(x_h) + run(y_h) + gas@d₃.

(c) C_h is a foot of τ, and the entropy of z_h at the foot C_h is H(z_h).

(d) If d₂ ≤ d₁(1 − q) + d₃·q for every stroke q, τ bids (d₁ + d₂)·e(p) + d₃·fuel for x_h@d₁ + z_h@d₂ + gas@d₃.

(e) gain(h) ≤ arm·credit(h), and credit(h) ≥ 0.

(f) For every real k, if τ bids x for gas@(−k) + Y and Y is a foot of the open frame, the open price of Y is at most x + k·fuel − k·credit(h).

(g) 2·e(p) ≤ H_open(pair_h).

(h) The open price of run(pair_h) is at most 2·ramp(p) − gain(h).

(i) gain(h) ≤ arm·(H(pair_h) − 2·e(p)).

Route (T2), in the library's order.
- (a) The two seats have the height of the pile's packet, ht(p), and the refinery has height 0 (SimultaneousArithmeticRealizationPartII §4.11(a); SimultaneousArithmeticRealizationPartIV §4.13(a)).
- (b) Independent parts (ActivationOfProjectedProducts §4.9(d)) from the three single-root traces, with the read prices of a seat (SimultaneousArithmeticRealizationPartIV §4.13(d)).
- (c) The seats are recovered from the pair and the gas, y_h = z_h − σ·T x_h with T live at the pair and the gas, so the two feet are known from each other (ActivationOfProjectedProducts §3.8(d)–(e)).
- (d) Append z_h@d₂ to (b) at fee 0: z_h = y_h + σ·T x_h is held at d₂ when x_h is held at d₁ and the motor at d₃ (SimultaneousArithmeticRealizationPartII §4.11(c)).
- (e) (d) at (d₁, d₂, d₃) = (0, 1, arm), allowed because 1 ≤ arm·q when v ≤ 2q, stitched with the bid of C_h dilated by arm (ActivationOfProjectedProducts §§3.7(d) and 3.8(a)), and bounded at the foot (ActivationOfProjectedProducts §4.11(a)): gain(h) ≤ arm·(p_τ(C_h) + fuel); and gain(h) ≥ 0 by 1.1(a).
- (f) The secant bound of ActivationOfProjectedProducts §4.10(d) with A = gas@(−1), B = pair_h@0 and scale k: k∗A = gas@(−k), and the charge p_τ(A + B@0) is p_τ(C_h).
- (g) (d) at (−1, −1, −1) bids −2·e(p) − fuel for gas@(−1) + pair_h@(−1); with (f) at k = 1 the open price of pair_h@(−1) is at most −2·e(p) − credit(h); the rebate at a good foot (SimultaneousArithmeticRealizationPartII §3.6(d)) gives 0 ≤ that price + H_open(pair_h); and credit(h) ≥ 0.
- (h) (b) with d₃ = −arm, then run(z_h) appended at fee 0: at a row i ≠ 0 the translate is held at rise(i), since rise(i) ≤ rise(i − 1)(1 − q) − arm·q for every stroke q (rise(i) + 5 = rise(i − 1), arm·q ≤ 2(1 + s^10) ≤ 4 and rise(i − 1)·q ≤ 10N·2ε² ≤ 1), and at row 0 the translate is 0; then (f) with k = arm, and (e).
- (i) Extend the bid of (g) by pair_h@0 at the price H(pair_h) (ActivationOfProjectedProducts §4.11(b)) and price the centre: p_τ(C_h) ≤ H(pair_h) − 2·e(p) − fuel; then (e).

*Needs:* §1.1; ActivationOfProjectedProducts §3.7; ActivationOfProjectedProducts §3.8; ActivationOfProjectedProducts §4.9; ActivationOfProjectedProducts §4.10; ActivationOfProjectedProducts §4.11; SimultaneousArithmeticRealizationPartII §3.6; SimultaneousArithmeticRealizationPartII §4.11; SimultaneousArithmeticRealizationPartIV §1.2; SimultaneousArithmeticRealizationPartIV §4.13.

Locators: OAI26lib GT/Hinge/Poster.lean, GT/Hinge/Wind.lean, GT/Hinge/Open.lean.

*Status:* definitions; T2.

**Checks.**
- *The two depth conditions used.* At (0, 1, arm) the condition of (d) asks 1 ≤ arm·q = 2q/v, which holds for every stroke since q ≥ (1 − s^10)v gives 2q/v ≥ 2 − 2s^10 ≥ 1. At (−1, −1, −1) it asks −1 ≤ −(1 − q) − q = −1, an equality.
- *The rise inequality.* At every dial, a row i = 1 has rise(0) = 10N and rise(1) = 10N − 5; a stroke q has q ≤ (1 + s^10)·v ≤ 2ε² and arm·q ≤ 2·(1 + s^10) ≤ 4, so rise(0)·(1 − q) − arm·q ≥ 10N − 20N·ε² − 4 ≥ 10N − 5, as (h) asks, since 20N·ε² ≤ 20H·H^(−2·10^10) ≤ 1 by N ≤ H (D2) and ε ≤ H^(−10^10) (D3). With rise(i) = 5i, increasing along rows, the inequality would fail at every i ≥ 1.
- *Consistency of (g) and (i).* Since gain(h) ≥ 0 and arm > 0, (i) forces H(pair_h) ≥ 2·e(p), the lower bound that (g) gives at the open frame. The bound is not read off the pair alone: route (c) recovers the seats from the pair together with the gas, T x_h being live where x_h and the motor are (SimultaneousArithmeticRealizationPartII §4.11(b)), so that y_h = z_h − σ·T x_h is live at the pair and the gas. No pointwise reading is meant: where the angular projection of a beam takes a split, it passes to the first coordinate of the split pad of its signal, read from the symbol at a declaration when that signal has a first name (ActivationOfProjectedProductsPartII §3.12(c); ActivationOfProjectedProducts §1.1(d)), so the cited sections give no value of T x_h at a single symbol point.

### 1.4 Loot

For a hinge h of a pile p on a and a pile q on a × a, Loot(h, q) means: ht(q) ≤ 2·ht(p); 2·e(p) ≤ e(q); ramp(q) ≤ 2·ramp(p) − gain(h); and for every finite root set R disjoint from R_h, every signal g with Display(R, g, c) for a deck c on B (SimultaneousArithmeticRealizationPartIV §4.12(b)) and every map ξ : Label(a × a) × B → A,

    ent(push(prod(deck q, c), ξ))/E(r) ≤ H₀(R_h ∪ R; u ↦ ξ(pair_h(u), g(u))).

**Statement.** Every hinge has a loot.

Route (T1). Take q matched with pair_h at the open frame (SimultaneousArithmeticRealizationPartIV §4.13(c)). Then ht(q) ≤ Σ_(ρ∈R_h) ht(ρ) = 2·ht(p) by 1.3(a), the roots of the step being R_h; e(q) = H_open(pair_h) ≥ 2·e(p) by 1.3(g); ramp(q) is at most the open price of run(pair_h) (SimultaneousArithmeticRealizationPartIV §4.13(d)), so at most 2·ramp(p) − gain(h) by 1.3(h). The fee bound of matching (SimultaneousArithmeticRealizationPartIV §4.13(c)) bounds the left side of the display clause by the spectator entropy at the open frame with wings R, and thawing (SimultaneousFeasibilityOfPricesPartIII §1.2(b)) bounds that by the entropy at the clean frame on R_h ∪ R.

*Needs:* §§1.1 and 1.3; SimultaneousArithmeticRealizationPartIV §4.12; SimultaneousArithmeticRealizationPartIV §4.13; SimultaneousFeasibilityOfPricesPartIII §1.2; SimultaneousArithmeticRealizationPartII §3.6; PressureLawsAndTaggedPacketsPartV §1.1.

Locators: OAI26lib GT/Hinge/Loot.lean.

*Status:* definitions; T1.

**Checks.**
- *The loot of a full pile.* For p with e(p) = vol(a), gain(h) = 0 by 1.1(c), and a loot has 2·vol(a) ≤ e(q) ≤ vol(a × a) = 2·vol(a) (SimultaneousArithmeticRealizationPartIV §4.13(a)), so e(q) = 2·vol(a): the loot of a full pile is full.

### 1.5 Screens and test entropy

Let b be a bill at (t, r, R) (SimultaneousArithmeticRealizationPartIV §2.7(b)) with source shape src, noise piles pile_j on shapes fog_j (j ∈ I), tests test_θ : src × Π_j fog_j → dst_θ, and receipt b° = receipt(b). A screen W of b, its joint note fog_W, its display by the haze of b and H₀(roots W; fog_W) = Σ_j e(pile_j) are those of SimultaneousArithmeticRealizationPartIV §4.13(e). For a seed θ let duo_θ(m, (n, n′)) = (test_θ(m₁, n), test_θ(m₂, n′)) on Label(src × src) × Label(Π_j fog_j)², and for a pile x on src × src let duoDeck(x, θ) = push(prod(deck x, prod(haze b, haze b)), duo_θ).

**Statement.** All entropies are at the clean frame on the finite root set R named.

(a) Let p be an entry of b° with a seat y, W a screen with root(y) ∉ roots W, R ⊇ roots W ∪ {root y} finite, and n a track on Π_j fog_j live at the clean start of some U ⊆ R disjoint from {root y} ∪ roots W. Then H((x_y, fog_W + n)∘test_θ) ≤ ask_θ(p) + H(fog_W + n) − Σ_j e(pile_j).

(b) For a track x on Π_j fog_j: H(x) ≤ Σ_j H(x∘proj_j).

(c) If every pile_j is steady at δ, then for disjoint screens W, W′ with roots in R, a motor f with root in R and off both, and a sign σ: H(fog_W′ + σ·T_f fog_W) ≤ Σ_j e(pile_j) + #I·δ; and with p, y as in (a), root(y) off both screens and distinct from root(f): H((x_y, fog_W′ + σ·T_f fog_W)∘test_θ) ≤ ask_θ(p) + #I·δ.

(d) If h is a hinge of an entry p of b°, Loot(h, x) and every pile_j is steady at δ, then ent(duoDeck(x, θ))/E(r) ≤ 2·ask_θ(p) + #I·δ + s^8·vol(dst_θ).

Route (T1).
- (a) Data processing at a clean start (SimultaneousArithmeticRealizationPartIV §1.1(d)) for the covering pair (x_y, fog_W) (SimultaneousArithmeticRealizationPartIV §§1.1(a), 4.13(a) and 4.13(e)), the perturbation (0, n) and the homomorphism test_θ. Its terms: H₀ of (x_y, fog_W)∘test_θ is ask_θ(p) (SimultaneousArithmeticRealizationPartIV §4.13(e)); H((x_y, fog_W)) = e(p) + Σ_j e(pile_j) by independent parts (SimultaneousArithmeticRealizationPartII §3.6(c)); and H((x_y, fog_W + n)) ≤ e(p) + H(fog_W + n) (SimultaneousArithmeticRealizationPartII §6.18(a)).
- (b) Monotonicity and subadditivity over finite families (ActivationOfProjectedProducts §4.11(c)).
- (c) (b), and 1.1(d) in each coordinate, the j-th coordinate of fog_W′ + σ·T_f fog_W agreeing with x_(w′_j) + σ·T_f x_(w_j) for the j-th seats of the two screens, since the translator commutes with projections up to ≡ (SimultaneousArithmeticRealizationPartII §6.21(a)); then (a) with W′ in the role of W and n = σ·T_f fog_W, live at the clean start of roots W ∪ {root f}.
- (d) Take two fresh screens W, W′ with roots off R_h (SimultaneousArithmeticRealizationPartIV §4.13(e)); (fog_W, fog_W′) is displayed on their roots by prod(haze b, haze b) (SimultaneousArithmeticRealizationPartIV §4.12(b)). The display clause of the loot with ξ = duo_θ bounds the left side by H(((x_h, fog_W)∘test_θ, (z_h, fog_W′)∘test_θ)); 1.2(b) bounds that by H((x_h, fog_W)∘test_θ) + H((y_h, fog_W′ − σ·T fog_W)∘test_θ) + s^8·vol(dst_θ), which is ask_θ(p) + (at most ask_θ(p) + #I·δ, by (c) with the sign −σ) + s^8·vol(dst_θ).

*Needs:* §§1.1, 1.2 and 1.4; PressureLawsAndTaggedPacketsPartV §1.1; SimultaneousArithmeticRealizationPartIV §1.1; SimultaneousArithmeticRealizationPartIV §2.3; SimultaneousArithmeticRealizationPartIV §2.7; SimultaneousArithmeticRealizationPartIV §4.12; SimultaneousArithmeticRealizationPartIV §4.13; SimultaneousArithmeticRealizationPartII §3.6; SimultaneousArithmeticRealizationPartII §6.18; SimultaneousArithmeticRealizationPartII §6.21; ActivationOfProjectedProducts §4.11.

Locators: OAI26lib GT/Bridge/Timer.lean; GT/Hinge/Stable.lean; GT/Hinge/Winner.lean.

*Status:* definitions; T1.

**Checks.**
- *No noise pile.* For I empty the noise shape is the empty product, its tracks are constant with entropy 0, (b) and the first bound of (c) read 0 ≤ 0, and the second bound of (c) reads H(x_y∘test_θ) ≤ ask_θ(p), an equality by SimultaneousArithmeticRealizationPartIV §4.13(e).
- *No perturbation.* At n = 0 (live at the clean start of U = ∅), (a) reads H((x_y, fog_W)∘test_θ) ≤ ask_θ(p), which SimultaneousArithmeticRealizationPartIV §4.13(e) gives with equality; a version of (a) without the term −Σ_j e(pile_j) would lose exactly the noise entropy here.

### 1.6 Near-winners are steady

Let b be a bill at (t, r, R), x a pile on src × src and stretch(x) its pile on src at the doubled shard dbl(r) (SimultaneousArithmeticRealizationPartIV §1.2(b)).

**Statement.**

(a) The receipt b° lifted along repeat(r, Bool) : r → dbl(r) (SimultaneousArithmeticRealizationPartII §2.3(a)) asks, at the seed θ and its entry stretch(x), ent(duoDeck(x, θ))/(2·E(r)).

(b) *Squeeze.* Under Rolling(t), let p be a near-winner of b°, x a pile on src × src and g a real with ht(x) ≤ 2·ht(p), 2·e(p) ≤ e(x), ramp(x) ≤ 2·ramp(p) − g, and ent(duoDeck(x, θ))/E(r) ≤ 2·ask_θ(p) + dust^48 for every seed θ. Then g ≤ dust^8.

(c) Under Rolling(t), if every noise pile of b is steady at dust^64, #I ≤ H², vol(dst_θ) ≤ H² for every θ, and p is a near-winner of b°, then p is steady at dust^8.

Route.
- (a) (T2). The lifted noise is the copy of the haze along the two halves of dbl(r) (SimultaneousArithmeticRealizationPartIV §1.2(b)), the ray of the lifted receipt at stretch(x) is the image of duoDeck(x, θ) under an injective map, and E(dbl r) = 2·E(r).
- (b) (T1). By (a) the toll of stretch(x) in the lifted receipt is at most toll(p) + dust^48. Its merit is at most the award of the lifted receipt, which is at most award(b°) ≤ merit(p) + dust^64 (SimultaneousArithmeticRealizationPartIV §2.3(d)). With ht(stretch x) = ht(x)/2, e(stretch x) = e(x)/2 and ramp(stretch x) ≤ ramp(x)/2 (SimultaneousArithmeticRealizationPartIV §1.2(b)), twice this inequality plus the four hypotheses gives dust^8·g ≤ 2·dust^64 + 4L·dust^48 ≤ dust^16, as L ≤ H and H ≥ 10^6 (D1).
- (c) (T1). For a hinge h of p take a loot (1.4); 1.5(d) with δ = dust^64 gives the hypothesis of (b), since #I·dust^64 + s^8·vol(dst_θ) ≤ H^(−62) + H^(−79998) ≤ dust^48 by (D3); then (b) with g = gain(h).

*Needs:* §§1.4 and 1.5; SimultaneousArithmeticRealizationPartIV §1.2; SimultaneousArithmeticRealizationPartIV §2.3; SimultaneousArithmeticRealizationPartIV §2.7; SimultaneousArithmeticRealizationPartII §2.3; SimultaneousArithmeticRealizationPartII §2.5.

Locators: OAI26lib GT/Hinge/Toll.lean (duoDeck, the lifted ask, squeeze); GT/Hinge/Winner.lean. OAI26TSF Lemma 9.7 "Polarization" (p. 231) is compared below.

*Status:* (a) T2; (b), (c) T1.

**Checks.**
- *The squeeze arithmetic for every H ≥ 10^6.* 2·dust^64 + 4L·dust^48 ≤ dust^16 reads, after multiplication by H^16, 2·H^(−48) + 4L·H^(−32) ≤ 1; with L ≤ H the left side is at most 2·10^(−288) + 4·10^(−186) at H = 10^6 and decreases in H.
- *The noise arithmetic.* With #I = vol(dst_θ) = H², #I·dust^64 = H^(−62) and s^8·H² ≤ H^(−79998); their sum is below H^(−48) = dust^48 by a factor at least H^14/2.
- *Units of the doubled shard.* E(dbl r) = 2·E(r): a stretched pile with e(x) = 2 has e = 1, which is why (b) compares 2·e(p) with e(x).

### 1.7 Steady piles are flat

A pile p on a is *flat* (SimultaneousArithmeticRealizationPartIV §2.6) when (ent(deck p + deck p) − ent(deck p))/E(r) ≤ dust^4 + vol(a)/G^100.

**Statement.**

(a) If space(r) satisfies the activation inequality, then for a finite root set Q, a track x on a at the clean frame on Q, a motor f with root off Q, and vol(a) ≤ H²: H(x) ≤ H₀(Q ∪ {root f}; T_f x) + 2·vol(a)/N.

(b) For seats u, w of p with distinct roots, the sum of their notes is displayed on their roots by deck p + deck p.

(c) If p is steady at dust^8, space(r) satisfies the activation inequality and vol(a) ≤ H², then p is flat.

Route (T1).
- (a) The entropy loss of the translator (SimultaneousArithmeticRealizationPartII §4.12(b)), the foot of the enlarged frame being the clean foot on Q ∪ {root f}.
- (b) Displays over disjoint root sets pair, and push along the addition (SimultaneousArithmeticRealizationPartIV §4.12(b)).
- (c) Take seats u, w, a motor f and a further seat z, all roots distinct. The triangle for the covering note of z (SimultaneousArithmeticRealizationPartIV §§1.1(e) and 4.13(a)) gives H(T_f x_u + T_f x_w) ≤ H(x_z + T_f x_u) + H(x_z − T_f x_w) − H(x_z) ≤ e(p) + 2·dust^8, by 1.1(d) twice; T_f(x_u + x_w) agrees with T_f x_u + T_f x_w (SimultaneousArithmeticRealizationPartII §4.11(b)); so (a) gives H(x_u + x_w) ≤ e(p) + 2·dust^8 + 2·vol(a)/N; by (b) the left side is ent(deck p + deck p)/E(r), while ent(deck p)/E(r) = e(p) (SimultaneousArithmeticRealizationPartIV §4.13(a)); and 2·dust^8 + 2·vol(a)/N ≤ dust^4 + vol(a)/G^100 since 2G^100 ≤ N (D2).

*Needs:* §1.1; PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2; SimultaneousArithmeticRealizationPartII §4.11; SimultaneousArithmeticRealizationPartII §4.12; SimultaneousArithmeticRealizationPartIV §1.1; SimultaneousArithmeticRealizationPartIV §2.6; SimultaneousArithmeticRealizationPartIV §4.12; SimultaneousArithmeticRealizationPartIV §4.13; ActivationOfProjectedProductsPartII §4.15.

Locators: OAI26lib GT/Hinge/Flat.lean (launch, display_sum, Steady.flat).

*Status:* T1.

**Checks.**
- *The fountain is flat.* The fountain p of a shape a has e(p) = vol(a) (SimultaneousArithmeticRealizationPartIV §4.13(b)). By (b), ent(deck p + deck p)/E(r) is the entropy of the sum of the notes of two seats, a track on a, hence at most vol(a) by the cap (SimultaneousArithmeticRealizationPartII §6.18(a)), while ent(deck p)/E(r) = e(p) = vol(a) (SimultaneousArithmeticRealizationPartIV §4.13(a)); so the doubling defect over E(r) is at most 0, the fountain is flat, and it is steady at 0 by 1.1(c), in agreement with (c).
- *The constants.* 2·dust^8 ≤ dust^4 since dust ≤ 10^(−6), and 2/N ≤ 1/G^100 since N ≥ G^10000 ≥ 2G^100: each term of the bound of (c) is below the corresponding term of flatness.

### Examples

The null pile, whose gain lies in [0, s^8·vol(a)] (1.1); the fountain, steady at 0, with a full loot, and flat (1.1, 1.4, 1.7); a bill with no noise pile (1.5); the squeeze arithmetic for every H ≥ 10^6 (1.6).

### Dependencies

1.1 needs SimultaneousArithmeticRealizationPartII §2.5; SimultaneousArithmeticRealizationPartII §3.6; SimultaneousArithmeticRealizationPartII §4.11; SimultaneousArithmeticRealizationPartII §6.18; SimultaneousArithmeticRealizationPartIV §1.1; SimultaneousArithmeticRealizationPartIV §4.13; ActivationOfProjectedProducts §4.11. 1.2 needs SimultaneousArithmeticRealizationPartII §6.18; SimultaneousArithmeticRealizationPartII §6.21; SimultaneousFeasibilityOfPrices §1.1. 1.3 needs 1.1; ActivationOfProjectedProducts §3.7; ActivationOfProjectedProducts §3.8; ActivationOfProjectedProducts §4.9; ActivationOfProjectedProducts §4.10; ActivationOfProjectedProducts §4.11; SimultaneousArithmeticRealizationPartII §3.6; SimultaneousArithmeticRealizationPartII §4.11; SimultaneousArithmeticRealizationPartIV §1.2; SimultaneousArithmeticRealizationPartIV §4.13. 1.4 needs 1.1 and 1.3; SimultaneousArithmeticRealizationPartIV §4.12; SimultaneousArithmeticRealizationPartIV §4.13; SimultaneousFeasibilityOfPricesPartIII §1.2; SimultaneousArithmeticRealizationPartII §3.6; PressureLawsAndTaggedPacketsPartV §1.1. 1.5 needs 1.1, 1.2 and 1.4; PressureLawsAndTaggedPacketsPartV §1.1; SimultaneousArithmeticRealizationPartIV §1.1; SimultaneousArithmeticRealizationPartIV §2.3; SimultaneousArithmeticRealizationPartIV §2.7; SimultaneousArithmeticRealizationPartIV §4.12; SimultaneousArithmeticRealizationPartIV §4.13; SimultaneousArithmeticRealizationPartII §3.6; SimultaneousArithmeticRealizationPartII §6.18; SimultaneousArithmeticRealizationPartII §6.21; ActivationOfProjectedProducts §4.11. 1.6 needs 1.4 and 1.5; SimultaneousArithmeticRealizationPartIV §1.2; SimultaneousArithmeticRealizationPartIV §2.3; SimultaneousArithmeticRealizationPartIV §2.7; SimultaneousArithmeticRealizationPartII §2.3; SimultaneousArithmeticRealizationPartII §2.5. 1.7 needs 1.1; PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2; SimultaneousArithmeticRealizationPartII §4.11; SimultaneousArithmeticRealizationPartII §4.12; SimultaneousArithmeticRealizationPartIV §1.1; SimultaneousArithmeticRealizationPartIV §2.6; SimultaneousArithmeticRealizationPartIV §4.12; SimultaneousArithmeticRealizationPartIV §4.13; ActivationOfProjectedProductsPartII §4.15.

## Layer 2: tags of mask entries

A signal whose blocks are shaded is published as a pile carrying the costume of an item; the notes of an entry's seats are inked, and ink becomes a draft with no fog under the prism statement or, beamed against a flake, by the dye theorem. Seals, posters and glyphs package these bounds; slot and table plays of a sealed duet are posters, a seal plus a poster is capped by any capacity bound, and top mask entries are steady.

Here t is a theater, r a shard and A an item (SimultaneousArithmeticRealization §3.12(b)). An estate is an estate of the kit of t; WAPI is an argument exactly of the statements of this layer that take an estate, PrismAPI of those that name it, and 2.9(b), 2.10(a), 2.10(c), 2.11(a) and 2.11(b) take neither WAPI nor an estate (2.9(b) and 2.11(b) take PrismAPI alone). For a row label i and a stock slot z, hall(i, z) is the site of the row of i at the colour of z (SimultaneousArithmeticRealizationPartII §5.14(b)), block(i, z) reads from a label of Pair(r) the lanes of z at the row label i (SimultaneousArithmeticRealizationPartIV §4.13(f)), and lift(i, z, ·) reads the same lanes as least absolute integers (SimultaneousArithmeticRealization §3.13(a)). room(b, i) and trim(i) are those of SimultaneousArithmeticRealizationPartIII §3.13(b).

### 2.8 Publishing

For a pile p on Pair(r) and real functions w, m of the row, *Marked_A(w, m, p)* means: at every row label i and stock slot z, the signal lift(i, z, ·)∘sig_p has, at the desk of p, the costume of A (SimultaneousArithmeticRealizationPartIII §2.7(c)) at the sector hall(i, z), with logarithmic side w(row i) and trim m(row i). For a frame F of (t, r), a shard r′ and x : Ω → Label(Pair r′), *Manuscript_A(F, w, m, x)* means: at every row label i of r′ and stock slot z, block(i, z)∘x is shaded (SimultaneousArithmeticRealizationPartIII §2.9) at (τ_F, Γ_F), the sector hall(i, z), the SKU of A, trim m(row i), side e^(w(row i)) and fee pagefee(r).

**Statement.** Given an estate: let λ ≤ 2 and r′ a shard with E(r′) = λ·E(r), w ≤ N^10 at every row, x live at Γ_F and Manuscript_A(F, w, m, x). Then some pile p on Pair(r′) has Marked_A(w, m, p), λ·ht(p) ≤ Σ_(ρ∈roots τ_F) ht(ρ) and H_(τ_F)(Γ_F; x) ≤ λ·e(p) + ε^16.

Route (T2). Minting (SimultaneousArithmeticRealizationPartIII §2.12(c)) on the pages of x (pairs of a row label of r′ and a stock slot, SimultaneousArithmeticRealizationPartIV §4.13(f)) gives a station with injective integer letters, height at most the sum of the root heights and rate at least H(x) − #pages·pagefee(r), each letter carrying the costume of A. The letters are their own least absolute residues (SimultaneousArithmeticRealizationPartIII §3.13(c)), so they define a pile on Pair(r′), whose tone comes from the types of the letters. Units: λ·ht at r′ is ht at r and the rate at r is λ times the rate at r′, since E(r′) = λ·E(r) and Z(r′) = λ·Z(r). Finally #pages·pagefee(r) ≤ ε^16: #pages = #(row labels of r′)·#(stock slots), and E(r′) = n·#(row labels of r′)·W ≤ 2·E(r), so #pages·pagefee(r) ≤ 2·#(stock slots)·ε^10000/(n·W) ≤ 2·ε^9898, as #(stock slots) ≤ 1/ε (D4) and W ≥ ε^101 (D5).

*Needs:* SimultaneousArithmeticRealizationPartIII §2.7; SimultaneousArithmeticRealizationPartIII §2.9; SimultaneousArithmeticRealizationPartIII §2.12; SimultaneousArithmeticRealizationPartIII §3.13; SimultaneousArithmeticRealizationPartIV §4.13; SimultaneousArithmeticRealizationPartII §2.5; SimultaneousArithmeticRealizationPartII §6.18; PressureLawsAndTaggedPacketsPartIV §2.2.

Locators: OAI26lib GT/Tag/Print.lean.

*Status:* definitions; T2.

**Checks.**
- *The page count bound.* At every dial #(stock slots) ≤ 1/ε (D4), n ≥ 1 and W ≥ ε^101 (D5), so the bound 2·#(stock slots)·ε^10000/(n·W) is at most 2·(1/ε)·ε^10000/ε^101 = 2·ε^9898, and ε ≤ 10^(−6) gives 2·ε^9898 ≤ ε^16. With the fee fog of a shade at the scale ε^100 instead of pagefee(r), the same chain bounds the count only by 2·(1/ε)·ε^100/(n·ε^101) = 2·ε^(−2)/n, which is at least 2·ε^(−2)/H ≥ 2 since n ≤ H (D2) and H ≤ ε^(−1) (D3): far above ε^16, so the chain no longer closes.

### 2.9 Ink

For a frame F, a sector K, reals w, m and x : Ω → (lanes → ℤ/2^k), *Ink_A(F, K, w, m, x)* means: w ≤ N^10; the least absolute representatives of x (Mathlib `ZMod.valMinAbs`) are clear (SimultaneousArithmeticRealizationPartIII §2.7(b)) at K, the SKU of A, trim m and side e^w; and x is live at Γ_F. *Draft_A(F, K, m, side, fee, x)* means: x is shaded (SimultaneousArithmeticRealizationPartIII §2.9) at (τ_F, Γ_F), K, the SKU of A, trim m, side and fee.

**Statement.**

(a) Given an estate: if Marked_A(w, m, p) with w ≤ N^10, and the note of a seat of p is live at Γ_F, then Ink_A(F, hall(i, z), w(row i), m(row i), block(i, z)∘note) for every row label i and stock slot z.

(b) Under PrismAPI, Ink_A(F, K, w, m, x) gives Draft_A(F, K, m, e^w, 0, x).

(c) Given an estate and PrismAPI: if Ink_A(F, K, w, m, x), y : Ω → ℤ/2 is live at Γ_F with integer values a flake on a sector L (SimultaneousArithmeticRealizationPartIII §2.7(b)), and K and L graze site(i, c) at ε (SimultaneousArithmeticRealizationPartIII §2.8), then Draft_A(F, site(i, c), m + 2ε, e^(w + N/2), dyefee(r), u ↦ beam(site(i, c), x(u), y(u))), the beam being that of ActivationOfProjectedProductsPartII §4.16(d).

Route (T2).
- (a) The costume's lit letter carried along the seat by the estate's traffic, its fit, and its type from the seat's tuning (SimultaneousArithmeticRealizationPartIII §2.12(d); SimultaneousArithmeticRealizationPartIV §4.13(a)).
- (b) Clear letters live at a foot are shaded with fog 0 (SimultaneousArithmeticRealizationPartIII §2.9(b)).
- (c) The dye property at space(r) (SimultaneousArithmeticRealizationPartIII §2.11(b)–(c)), with #lanes = 2·#D ≤ 2/s ≤ 1/ε (D4) and e^w·e^(width) ≤ e^(1/ε), as w + width ≤ N^10 + n·G ≤ 2·H^10 ≤ 1/ε by (D2) and (D3).

*Needs:* SimultaneousArithmeticRealizationPartIII §2.7; SimultaneousArithmeticRealizationPartIII §2.8; SimultaneousArithmeticRealizationPartIII §2.9; SimultaneousArithmeticRealizationPartIII §2.11; SimultaneousArithmeticRealizationPartIII §2.12; SimultaneousArithmeticRealizationPartIV §4.13; ActivationOfProjectedProductsPartII §4.16; PressureLawsAndTaggedPacketsPartIII §3.7; PressureLawsAndTaggedPacketsPartIV §2.2; Mathlib `ZMod.valMinAbs`.

Locators: OAI26lib GT/Tag/Ink.lean.

*Status:* definitions; T2.

**Checks.**
- *The least absolute representative.* For k = 2 the classes 0, 1, 2, 3 of ℤ/4 have least absolute representatives 0, 1, 2, −1 (Mathlib `ZMod.valMinAbs`). Fitting a side asks |x| ≤ side·e^(width) at each lane (SimultaneousArithmeticRealizationPartIII §2.7(a)): at a lane of width 0 a letter with the class 3 fits side 1 through the representative −1 and not through 3, while at a lane of width log 4 both fit. At narrow lanes the representative read decides clearness, which is why ink reads the classes through `ZMod.valMinAbs`.
- *The dye side bound.* At the extreme w = N^10 and width = n·G, w + width ≤ 2·H^10, while 1/ε ≥ H^(10^10): the side condition of the dye property holds with a margin of H^(10^10 − 10)/2.

### 2.10 Seals and posters

Put face = (3/4)·N^10, edge = (3/4)·s^5 and bulk = e^(face + N/2). For a frame F and a track x on Pair(r): *Seal_A(x)* means Ink_A(F, hall(i, z), face, edge, block(i, z)∘x) for every (i, z); *Poster_A(x)* means Draft_A(F, hall(i, z), edge + 2ε, bulk/ε, dyefee(r)/ε, block(i, z)∘x) for every (i, z).

**Statement.**

(a) room(b, i) ≤ face for b ≤ 1; trim(i) ≤ edge; edge + 2ε ≤ s^5; and e^face + bulk/ε ≤ e^(N^10).

(b) Given an estate: the note of a seat of an entry of A (SimultaneousArithmeticRealizationPartIV §3.9) live at Γ_F is a seal.

(c) Call x a *glyph* at a sector K if Draft_A(F, K, edge + 2ε, bulk, dyefee(r), x). For an integer n with |n| ≤ 1, if x is a glyph whenever n ≠ 0, then n·x is a glyph. The sum of a finite family of at most 1/ε glyphs satisfies Draft_A(F, K, edge + 2ε, bulk/ε, dyefee(r)/ε, ·).

(d) Given an estate and PrismAPI: if Poster_A(x), Seal_A(y) and every packet on Pair(r) tuned to A has rate at most β (Limit(A, β), SimultaneousArithmeticRealization §3.13(b)), then H(y + x) ≤ β + ε^16.

Route.
- (a) (T1). i < 2N and N ≥ 10^6 give room(b, i) ≤ N^10/4 + 2N·N^8 + 1 ≤ (3/4)·N^10; 2N·s^6 ≤ s^5/2 gives trim(i) ≤ s^5/4 + 2N·s^6 ≤ (3/4)·s^5; 2ε ≤ s^5/4; and (1 + 1/ε)·bulk ≤ ε^(−2)·bulk with 2·log(1/ε) + N/2 ≤ N^10/4, by (D2).
- (b) (T1). 2.9(a) with the knob b ≤ 1 and (a): the entry's costumes have side room(b, i) ≤ face and trim trim(i) ≤ edge, and ink is monotone in side and trim (SimultaneousArithmeticRealizationPartIII §2.7(c)).
- (c) (T1). Shades are closed under 0, negation and finite sums, sides and fees adding (SimultaneousArithmeticRealizationPartIII §2.9(a)).
- (d) (T2). The draft of y (2.9(b)), at side e^face and fee 0, plus the poster: by (a) and dyefee(r)/ε ≤ pagefee(r), y + x satisfies Manuscript_A(F, N^10, s^5, y + x) at r′ = r; 2.8 with λ = 1 gives a pile p tuned to A (its costumes give the fit, SimultaneousArithmeticRealizationPartIII §2.7(c)) with H(y + x) ≤ e(p) + ε^16, and e(p) ≤ β.

*Needs:* §§2.8 and 2.9; SimultaneousArithmeticRealizationPartIII §2.7; SimultaneousArithmeticRealizationPartIII §2.9; SimultaneousArithmeticRealizationPartIII §3.13; SimultaneousArithmeticRealizationPartIV §3.9.

Locators: OAI26lib GT/Tag/Seal.lean.

*Status:* definitions; (a)–(c) T1; (d) T2.

**Checks.**
- *The room at its ends.* room(0, 0) = N^10/4 and room(1, 2N − 1) = N^10/4 + (2N − 1)·N^8 + 1 ≤ (1/4 + 2/N)·N^10, which for every N ≥ 10^6 (D2) is at most (1/4 + 2·10^(−6))·N^10, below face = (3/4)·N^10. The hypothesis b ≤ 1 matters: room(N^10, 0) = (5/4)·N^10 > face.
- *A glyph times −1.* For n = −1 and a glyph x, −x is a glyph by the negation of shades; for n = 0, 0·x = 0 is a glyph with side 0 and fee 0 whatever x is, which is why (c) asks x to be a glyph only when n ≠ 0.

### 2.11 Posters from plays

A *duet* is a track on Pair = S × S (SimultaneousArithmeticRealizationPartII §6.22). For a scalar φ (SimultaneousArithmeticRealization §1.2(a)), slotPlay(φ, x) applies the slot action of φ (SimultaneousArithmeticRealization §3.14(a)) to both halves of x; for a band o and a table 𝒯, playPair(o, 𝒯, x) applies O_(o,𝒯) to both halves.

**Statement.**

(a) block(i, z)∘slotPlay(φ, x) = Σ_u φ(z, u)·block(i, u)∘x, and block(i, z)∘playPair(o, 𝒯, x) = Σ_((y, u)) 𝒯(z, u, y)·beam(hall(i, z), block(i, u)∘x, mic_o(i, y)).

(b) Under PrismAPI, Seal_A(x) gives Poster_A(slotPlay(φ, x)).

(c) Given an estate and PrismAPI: if Seal_A(x) and 𝒯 is a signed cell table, then Poster_A(playPair(o, 𝒯, x)).

Route (T2).
- (a) Coordinates (SimultaneousArithmeticRealizationPartII §§5.14(b) and 5.16(b)).
- (b) (a); the entries of φ lie in {−1, 0, 1} and preserve colours, so hall(i, u) = hall(i, z) where φ(z, u) ≠ 0; there are at most 1/ε stock slots (D4); each term is a glyph by 2.9(b), and 2.10(c) adds them.
- (c) (a); the entries of 𝒯 lie in {−1, 0, 1} and there are at most 1/ε pairs of a label and a slot (D4); each term is a glyph by 2.9(c), the mic bit being a flake (SimultaneousArithmeticRealizationPartIII §2.12(d)) and hall(i, u) and the burner of y grazing hall(i, z) at ε by the range of a signed cell table (SimultaneousArithmeticRealization §§1.2(a) and 1.6(g): the vertical share of the brick is at most (1 + s^8)·ε·s^20 ≤ ε); then 2.10(c).

*Needs:* §§2.9 and 2.10; SimultaneousArithmeticRealizationPartII §5.14; SimultaneousArithmeticRealizationPartII §5.16; SimultaneousArithmeticRealizationPartII §6.21; SimultaneousArithmeticRealizationPartII §6.22; SimultaneousArithmeticRealizationPartIII §2.8; SimultaneousArithmeticRealizationPartIII §2.12.

Locators: OAI26lib GT/Tag/Poster.lean.

*Status:* definitions; T2.

**Checks.**
- *The zero table and the identity scalar.* For 𝒯 = 0, playPair(o, 0, x) = 0 by (a), a poster with side 0 and fee 0; for the identity scalar, slotPlay(φ, x) = x, and (b) says that a seal is a poster, which also follows from 2.9(b) and 2.10(c) at one glyph.
- *Grazing from the range.* For every s ≤ 10^(−6) (D3) the brick's vertical share is at most (1 + s^8)·ε·s^20 ≤ (1 + 10^(−48))·10^(−120)·ε, below ε by a factor of more than 10^119: the grazing at ε that the dye property asks holds with room.

### 2.12 Mask entries are steady

For an entry p of A (SimultaneousArithmeticRealizationPartIV §3.9) with pile p.x on Pair(r) and knob b ≤ 1, put ceiling(p)(i) = room(b + ε^16, i).

**Statement.**

(a) Given an estate and PrismAPI, for a hinge h of p.x: Manuscript_A(F_h, ceiling(p), trim, stretch∘pair_h) at the doubled shard dbl(r), F_h being the clean frame on R_h and stretch the bijection of SimultaneousArithmeticRealizationPartIV §1.2(b).

(b) Given an estate, PrismAPI and Rolling(t): if A has an initial supply (SimultaneousArithmeticRealizationPartIII §3.13(a)) and p is top (SimultaneousArithmeticRealizationPartIV §3.9), then p.x is steady at dust^64.

Route.
- (a) (T2). First halves: x_h is inked at room(b, i) ≤ ceiling(p)(i) (2.9(a)), hence drafted with fog 0 (2.9(b)). Second halves: z_h = y_h + σ·T x_h; the block of the translate at a row i ≠ 0 is the beam of the block of x_h at the row i − 1 against the fuel bit, and 0 at row 0 (SimultaneousArithmeticRealizationPartII §4.11(b)); 2.9(c) applies with the refinery's bit a flake (SimultaneousArithmeticRealizationPartIII §2.12(d)) and the grazing of the fuel site between the sites of consecutive rows (SimultaneousArithmeticRealization §2.11(d): the fuel's vertical share is at most (1 + s^40)·ε² ≤ ε); the trims satisfy trim(i − 1) + 2ε ≤ trim(i), and the sides e^(room(b, i)) + e^(room(b, i − 1) + N^6) ≤ e^(ceiling(p)(i)) (SimultaneousArithmeticRealizationPartIII §3.13(b)).
- (b) (T1). b + ε^16 ≤ 1 (SimultaneousArithmeticRealizationPartIV §3.9(c)), so ceiling(p) ≤ N^10. 2.8 with λ = 2 at dbl(r), where E(dbl r) = 2·E(r) (SimultaneousArithmeticRealizationPartIV §1.2(b)), gives a pile q with 2·ht(q) ≤ 2·ht(p.x) (1.3(a)) and H(pair_h) ≤ 2·e(q) + ε^16. (q, b + ε^16) with its costumes is an entry of A, so protection (SimultaneousArithmeticRealizationPartIV §3.9(e)) gives e(q) ≤ e(p.x) + ε^8. Hence H(pair_h) − 2·e(p.x) ≤ 2ε^8 + ε^16, and 1.3(i) gives gain(h) ≤ (2/ε²)·(2ε^8 + ε^16) ≤ 5ε^6 ≤ dust^64, by (D3).

*Needs:* §§1.1, 1.3, 2.8 and 2.9; SimultaneousArithmeticRealizationPartIII §2.12; SimultaneousArithmeticRealizationPartIII §3.13; SimultaneousArithmeticRealizationPartIV §1.2; SimultaneousArithmeticRealizationPartIV §3.9; SimultaneousArithmeticRealizationPartII §2.5; SimultaneousArithmeticRealizationPartII §4.11.

Locators: OAI26lib GT/Tag/Pass.lean (print, steady).

*Status:* definitions; (a) T2; (b) T1.

**Checks.**
- *The gain arithmetic.* (2/ε²)·(2ε^8 + ε^16) = 4ε^6 + 2ε^14 ≤ 5ε^6, and ε ≤ H^(−10^10) gives 5ε^6 ≤ H^(−64) = dust^64 with a factor H^(6·10^10 − 64)/5 to spare.
- *Why the knob grows by ε^16.* The sides of the second halves need e^(room(b, i)) + e^(room(b, i − 1) + N^6) ≤ e^(room(b′, i)); at b′ = b this fails, the left side exceeding the right, while b′ = b + ε^16 suffices because room(b, i) − room(b, i − 1) = N^8 ≥ N^6 + 16·log(1/ε).

### Examples

The page count bound (2.8); a letter of class 3 in ℤ/4 (2.9); the room at its ends and a glyph times −1 (2.10); the zero table and the identity scalar (2.11).

### Dependencies

2.8 needs SimultaneousArithmeticRealizationPartIII §2.7; SimultaneousArithmeticRealizationPartIII §2.9; SimultaneousArithmeticRealizationPartIII §2.12; SimultaneousArithmeticRealizationPartIII §3.13; SimultaneousArithmeticRealizationPartIV §4.13; SimultaneousArithmeticRealizationPartII §2.5; SimultaneousArithmeticRealizationPartII §6.18; SimultaneousArithmeticRealization §1.1; SimultaneousArithmeticRealization §2.9; SimultaneousArithmeticRealization §2.10; SimultaneousArithmeticRealization §3.13; PressureLawsAndTaggedPacketsPartIV §2.2. 2.9 needs SimultaneousArithmeticRealizationPartIII §2.7; SimultaneousArithmeticRealizationPartIII §2.8; SimultaneousArithmeticRealizationPartIII §2.9; SimultaneousArithmeticRealizationPartIII §2.11; SimultaneousArithmeticRealizationPartIII §2.12; SimultaneousArithmeticRealizationPartIV §4.13; ActivationOfProjectedProductsPartII §4.16; SimultaneousArithmeticRealization §2.8; SimultaneousArithmeticRealization §3.12; PressureLawsAndTaggedPacketsPartIII §3.7; PressureLawsAndTaggedPacketsPartIV §2.2; Mathlib `ZMod.valMinAbs`. 2.10 needs 2.8 and 2.9; SimultaneousArithmeticRealizationPartIII §2.7; SimultaneousArithmeticRealizationPartIII §2.9; SimultaneousArithmeticRealizationPartIII §3.13; SimultaneousArithmeticRealizationPartIV §3.9; SimultaneousArithmeticRealization §3.13. 2.11 needs 2.9 and 2.10; SimultaneousArithmeticRealizationPartII §5.14; SimultaneousArithmeticRealizationPartII §5.16; SimultaneousArithmeticRealizationPartII §6.21; SimultaneousArithmeticRealizationPartII §6.22; SimultaneousArithmeticRealizationPartIII §2.8; SimultaneousArithmeticRealizationPartIII §2.12; SimultaneousArithmeticRealization §1.1; SimultaneousArithmeticRealization §1.2; SimultaneousArithmeticRealization §1.6; SimultaneousArithmeticRealization §3.14. 2.12 needs 1.1, 1.3, 2.8 and 2.9; SimultaneousArithmeticRealizationPartIII §2.12; SimultaneousArithmeticRealizationPartIII §3.13; SimultaneousArithmeticRealizationPartIV §1.2; SimultaneousArithmeticRealizationPartIV §3.9; SimultaneousArithmeticRealizationPartII §2.5; SimultaneousArithmeticRealizationPartII §4.11; SimultaneousArithmeticRealization §2.11.

## Layer 3: plays and casts

A play gives every key of the script a pile, and with the sidecar a cast with Quality and Meets. A house makes every one of these piles steady and makes the theater roll and social, which also produces a play; agreement of a table with the cast's physical prices on plain queries gives the winner bounds of Direct.

From here on t is a script (SimultaneousArithmeticRealization §3.12(d)); its marks are mask(u) for u an item or none and table(𝒯) for the tables 𝒯 of the stock; S = S(r) is the register at r (SimultaneousArithmeticRealization §2.8). A *play* q of t at r (SimultaneousArithmeticRealizationPartIV §3.11) is a mask supply (a pile all on Pair(r) with e = vol Pair(r) and ht = 0, and a top entry set(u) of every item, each item having an initial supply) together with a near-winner win(j) of the receipt of the bill of every demand j.

### 3.13 The cast of a play

The *supplier* of q gives a pile to every key: at a table mark the twin (SimultaneousArithmeticRealizationPartIV §4.13(b)), at mask(u) the mask supply's pile supply(u), at win(j) the pile win(j), and at a nil key the null pile (SimultaneousArithmeticRealizationPartII §2.5(b)). The *cast* of q (SimultaneousArithmeticRealization §3.13(c)) has at every key the packet of the supplier's pile, at every auxiliary slot the packet of t's sidecar, and the score score(j) = award of the receipt of the bill of j.

**Statement.**

(a) The supplier honors every accepted coupon of the cast (SimultaneousArithmeticRealizationPartIV §3.10).

Under Rolling(t):

(b) the cast has Quality (SimultaneousArithmeticRealization §3.15(c));

(c) the cast has Meets: rates and costs lie in [0, M_I^4], the nil keys have rate and cost 0, and |score(j)| ≤ M_I^5 for every demand j.

Route (T1).
- (a) The awards: the bill of j is in scope of size M_I (SimultaneousArithmeticRealizationPartIV §3.11(a)) and its award is score(j), the coupon's value. The pads: volume at most M_I, no noise, and the award of a pad's invoice is at most 0, the pad's value (SimultaneousArithmeticRealizationPartIV §2.7(d)).
- (b) Every pile has tone; the fresh full-rate pile all has rate vol Pair(r) and cost 0; the table marks carry the twin, of rate vol S(r) and cost 0 (SimultaneousArithmeticRealizationPartIV §4.13(b)); the mask piles are tuned to their items, with e_u ≤ e + 1/N and ht ≤ h_u + 1/N from loss ≤ 1/N (SimultaneousArithmeticRealizationPartIV §3.9(a)–(c)).
- (c) Rates and costs are ≥ 0 (SimultaneousArithmeticRealizationPartII §2.5(a)). Keys: e ≤ vol (Rolling(t)) and vol ≤ M_I ≤ M_I^4 (vol Pair(r) ≤ G³ ≤ M_I, SimultaneousArithmeticRealizationPartIV §1.2(c); the sources of demands and the codes of nil keys by definition, SimultaneousArithmeticRealization §3.12(c)–(d)). The cost is 0 at mask(none), at the table marks and at the nil keys; at mask(u) it is at most h_u + 1/N ≤ G^4 + 1/N ≤ M_I^4 by (b) and h_u ≤ G^4 (SimultaneousArithmeticRealization §3.12(b)); at win(j) it is at most M_I^4, and |award| ≤ M_I³ ≤ M_I^5, by the scope M_I (SimultaneousArithmeticRealizationPartIV §3.10(e)). Auxiliary slots: the sidecar's bounds (SimultaneousArithmeticRealization §3.12(b)). Nil keys: e = ht = 0 (SimultaneousArithmeticRealizationPartII §2.5(b)).

*Needs:* SimultaneousArithmeticRealizationPartIV §1.2; SimultaneousArithmeticRealizationPartIV §2.7; SimultaneousArithmeticRealizationPartIV §3.9; SimultaneousArithmeticRealizationPartIV §3.10; SimultaneousArithmeticRealizationPartIV §3.11; SimultaneousArithmeticRealizationPartIV §4.13; SimultaneousArithmeticRealizationPartII §2.5.

Locators: OAI26lib GT/Cash/Company.lean.

*Status:* definitions; T1.

**Checks.**
- *The register rates.* The twin has rate vol S(r) = vol Pair(r)/2 and the pile all has rate vol Pair(r); Quality asks exactly these at the table marks and at mask(none) (SimultaneousArithmeticRealization §3.15(c)). A supplier that put all at the table marks would break Quality, its rate being twice the asked one.
- *A script with no demands and no items.* Then the cast has the keys mask(none), the table marks and the nil keys only, all of cost 0 and rate at most vol Pair(r) ≤ M_I, and Meets holds with no score to bound.

### 3.14 Steadiness from a house

**Statement.**

(a) The null pile on a shape of volume at most M_I is steady at dust.

Under WAPI, given a house of t:

(b) Rolling(t);

and under PrismAPI moreover:

(c) a pile with an admissible origin (SimultaneousArithmeticRealizationPartIV §3.10) is steady at dust^64;

(d) for a bill in scope of size H² (SimultaneousArithmeticRealizationPartIV §3.10), every near-winner of its receipt is steady at dust^8;

(e) Social(t) (SimultaneousArithmeticRealizationPartIV §3.10);

(f) for every shard r, every play q of t at r and every key k other than a table mark, the supplier of q at k (3.13) is steady at dust.

(g) Under WAPI, an estate of the kit of a theater t gives Rolling(t).

Route (T1).
- (a) H(z) ≤ H(y) + H(σ·T x) = 0 + H(σ·T x) ≤ H(x) + s^8·vol = s^8·vol ≤ s^8·M_I ≤ dust (SimultaneousArithmeticRealizationPartII §§6.18 and 6.21(a); (D3)).
- (b) The house's estate gives (g).
- (c) e(x) = vol(a) gives 1.1(c); the pile of a top entry of an item with an initial supply gives 2.12(b), with Rolling(t) by (b).
- (d) 1.6(c), with (c) for the noise piles, which have admissible origins in a bill in scope.
- (e) (d) and 1.7(c), the house giving the activation inequality in space(r), and the sources of bills in scope of size H² having volume at most H².
- (f) Nil keys by (a); demands by (d), the bill of a demand being in scope of size M_I ≤ H² (SimultaneousArithmeticRealizationPartIV §3.11(a)); masks by (c).
- (g) An estate gives traffic under WAPI (PressureLawsAndTaggedPacketsPartIV §2.3(a)), and Rolling(t) holds exactly when the kit has traffic (SimultaneousArithmeticRealizationPartIV §4.13(g)).

*Needs:* §§1.1, 1.6, 1.7, 2.12 and 3.13; SimultaneousArithmeticRealizationPartIV §3.10; SimultaneousArithmeticRealizationPartIV §3.11; SimultaneousArithmeticRealizationPartIV §4.13; SimultaneousArithmeticRealizationPartII §2.5; SimultaneousArithmeticRealizationPartII §6.18; SimultaneousArithmeticRealizationPartII §6.21; PressureLawsAndTaggedPacketsPartIV §§2.2 and 2.3; PressureLawsAndTaggedPackets §2.1; PressureLawsAndTaggedPacketsPartIII §3.7.

Locators: OAI26lib GT/Run.lean (nil_steady, Theater.House.rolling, Theater.House.origin, Theater.House.winner, Theater.House.social, Script.Play.steady). In the library, Theater.House.rolling is the pair of the estate's traffic and the cap of piles, after a section that assumes WAPI; (g) states that term for an estate.

*Status:* T1; (g) T1 given PressureLawsAndTaggedPacketsPartIV §2.3(a).

**Checks.**
- *The null pile's constant.* s^8·M_I·H ≤ H^(−80000)·H² ≤ 1 by (D3), so s^8·M_I ≤ dust; at a volume H² instead of M_I the same bound still holds, but the library and (a) need only M_I.
- *The estate is the whole of rolling.* Every theater has the cap e(x) ≤ vol(a) (SimultaneousArithmeticRealizationPartIV §4.13(a)), so (g) uses the estate only for traffic, and a theater whose kit has no traffic does not roll whatever its studios satisfy.

### 3.15 A play exists

**Statement.** Under WAPI and PrismAPI, a house of t gives a shard r and a play of t at r.

Route (T1). Fill a mask supply (SimultaneousArithmeticRealizationPartIV §3.11(c)) from Rolling(t) (3.14(b)), the initial supply of every item (SimultaneousArithmeticRealizationPartIII §3.16(b)) and, at every shard, the fountain of Pair(r), a pile with e = vol Pair(r) and ht = 0 (SimultaneousArithmeticRealizationPartIV §4.13(b)); then play it (SimultaneousArithmeticRealizationPartIV §3.11(d)).

*Needs:* §3.14; SimultaneousArithmeticRealizationPartIV §3.11; SimultaneousArithmeticRealizationPartIV §4.13; SimultaneousArithmeticRealizationPartIII §3.16; PressureLawsAndTaggedPackets §2.1; PressureLawsAndTaggedPacketsPartIII §3.7.

Locators: OAI26lib GT/RunInitial.lean (Script.play). OAI26TSF "One repetition count for all optimizers" (pp. 270–271) is compared below.

*Status:* T1.

**Checks.**
- *No demands.* For a script with no demands a play is a mask supply, and the route needs no lift beyond the one that carries the items' winners to a common shard.

### 3.16 Agreement on plain queries gives the winner bounds

A slot of the catalog cat(r) is *plain* unless it is a table mark.

**Statement.** Let q be a play of t at r with cast x. If a table p at r agrees with the physical prices of x (SimultaneousArithmeticRealization §3.13(e)) on every query of at most M_I^5 plain slots, then Direct(x, p).

Route (T1). The physical entropy of a context is the entropy of its raw deck over E(r); on (win j) × (noise of j) it is ask_θ(win j) (SimultaneousArithmeticRealizationPartIV §§2.3 and 4.13(e)). The contexts (win j) and (win j) × (noise of j) have 1 and 1 + #noise ≤ 1 + M_I ≤ M_I^5 slots, all plain since the noise keys are masks (SimultaneousArithmeticRealization §3.12(c)), so the hypothesis applies to them: the ask of p is toll(win j) and the rate of p at win(j) is e(win j). As win(j) is a near-winner, score(j) = award ≤ merit(win j) + dust^64 ≤ −ht + L·e − 2L·toll + dust, the ramp term being ≥ 0.

*Needs:* §3.13; SimultaneousArithmeticRealizationPartIV §2.3; SimultaneousArithmeticRealizationPartIV §4.13; SimultaneousFeasibilityOfPrices §1.6; SimultaneousFeasibilityOfPrices §1.7.

Locators: OAI26lib GT/Cash/Direct.lean.

*Status:* T1.

**Checks.**
- *The slot count.* A demand has at most M_I noise keys (SimultaneousArithmeticRealization §3.12(c)), so its context has at most 1 + M_I ≤ M_I^5 slots for every M_I ≥ 2; the threshold M_I^5 of Direct is never the binding constraint for these contexts.

### Examples

A script with no demands and no items, whose cast has Meets (3.13); the null pile at volume M_I (3.14); a script with no demands, whose play is a mask supply (3.15).

### Dependencies

3.13 needs SimultaneousArithmeticRealization §3.12; SimultaneousArithmeticRealization §3.13; SimultaneousArithmeticRealization §3.15; SimultaneousArithmeticRealizationPartIV §1.2; SimultaneousArithmeticRealizationPartIV §2.7; SimultaneousArithmeticRealizationPartIV §3.9; SimultaneousArithmeticRealizationPartIV §3.10; SimultaneousArithmeticRealizationPartIV §3.11; SimultaneousArithmeticRealizationPartIV §4.13; SimultaneousArithmeticRealizationPartII §2.5. 3.14 needs 1.1, 1.6, 1.7, 2.12 and 3.13; SimultaneousArithmeticRealizationPartIV §3.10; SimultaneousArithmeticRealizationPartIV §3.11; SimultaneousArithmeticRealizationPartIV §4.13; SimultaneousArithmeticRealizationPartII §2.5; SimultaneousArithmeticRealizationPartII §6.18; SimultaneousArithmeticRealizationPartII §6.21; SimultaneousArithmeticRealization §3.15; PressureLawsAndTaggedPacketsPartIV §§2.2 and 2.3; PressureLawsAndTaggedPackets §2.1; PressureLawsAndTaggedPacketsPartIII §3.7; its clause (g) needs only SimultaneousArithmeticRealizationPartIV §4.13 and PressureLawsAndTaggedPacketsPartIV §2.3. 3.15 needs 3.14; SimultaneousArithmeticRealizationPartIV §3.11; SimultaneousArithmeticRealizationPartIV §4.13; SimultaneousArithmeticRealizationPartIII §3.16; PressureLawsAndTaggedPackets §2.1; PressureLawsAndTaggedPacketsPartIII §3.7. 3.16 needs 3.13; SimultaneousArithmeticRealization §3.12; SimultaneousArithmeticRealization §3.13; SimultaneousArithmeticRealizationPartIV §2.3; SimultaneousArithmeticRealizationPartIV §4.13; SimultaneousFeasibilityOfPrices §1.6; SimultaneousFeasibilityOfPrices §1.7.

## Layer 4: the trip of a play

The trip is the expedition that a play defines: the translation machine, the retained places, the horn as shared root, and the stations of the cast's packets with their notes as issues, paired at table marks with the table operator of the horn. Its issues satisfy the clauses of readiness on issues; absorption at the trip comes from the steadiness of the suppliers and the absorption of graphs, payment from the ledger, and readiness collects them.

Here q is a play of the script t at r, m is Meets of its cast x (3.13(c)), and P is the palette of x (SimultaneousArithmeticRealization §3.13(d)).

### 4.17 The trip

The *horn* is the seat 0 of the pump (SimultaneousArithmeticRealizationPartII §5.14(a)), and y its root. For a table 𝒯, fix(𝒯) is 𝒯 if 𝒯 is a signed cell table and 0 otherwise. The *issue* of a seat w of the station of the cast's packet at a slot is: at a table mark table(𝒯), duplex(w) = (note_w, O_(horn, fix 𝒯)(note_w)), with note_w the note of w as a seat of fountain(S r), whose station the twin's packet has (SimultaneousArithmeticRealizationPartIV §4.13(b)), so that note_w is a track on S(r) and not the diagonal note of the twin; at every other slot, note_w. At a table mark, note_w has this meaning throughout Layers 4 and 5. The *trip* of q is the expedition of lab(r) over P (SimultaneousFeasibilityOfPricesPartIII §2.5) with the translation machine machine(t, r) (SimultaneousArithmeticRealizationPartII §4.13), the retained places of the theater as places, the shared root y, leak = H·ε·s^20, raw(slot) the station of the cast's packet at the slot, and the issues above.

**Statement.**

(a) issue_k(w) is tuned on the shape of k, for every key k and seat w of raw(k).

(b) issue(π·w) = issue(w)∘π for every permutation π of roots fixing y.

(c) The symbol of every seat is a function of its issue.

(d) In every trace, issue(w)@d may be appended to w@d + y@d′ at fee |d − d′|·leak, for all reals d, d′.

(e) issue(w) is live at w@0 + y@0 in every trace.

Route (T1). At a plain slot the issue is the note. At a table mark table(𝒯) the seat w is a seat of the station of fountain(S r), whose signal is the identity (SimultaneousArithmeticRealizationPartIV §4.13(b)), the issue is duplex(w), and fix(𝒯) is a signed cell table, the zero table being one.
- (a) Plain keys: a seat's note is tuned, the supplier's pile having tone (SimultaneousArithmeticRealizationPartIV §4.13(a)). Table marks: the note is tuned, the table operator of a tuned note is tuned (SimultaneousArithmeticRealizationPartII §5.14(b)), and pairs of tuned signals are tuned (SimultaneousArithmeticRealizationPartII §4.10(b)).
- (b) note(π·w) = note(w)∘π; at a table mark π fixes the horn, and the table operator commutes with permutations of roots (SimultaneousArithmeticRealizationPartII §5.14(b)).
- (c) Plain slots: the packet's signal is injective, so the symbol is a function of the note. Table marks: the symbol is the note, the first coordinate of duplex(w).
- (d) Plain slots: the note at depth d is a function of w@d, at fee 0 ≤ |d − d′|·leak. Table marks: the note likewise, and the table operator of the note at depth d may be appended to note@d + horn@d′ at fee |d − d′|·leak (SimultaneousArithmeticRealizationPartII §5.14(c)), the horn's symbol being a function of y's.
- (e) Plain slots as in (d); table marks: the table operator of a tuned note is live where the note and the horn are (SimultaneousArithmeticRealizationPartII §5.14(b)).

*Needs:* §3.13; SimultaneousFeasibilityOfPricesPartIII §2.5; SimultaneousArithmeticRealizationPartII §4.10; SimultaneousArithmeticRealizationPartII §4.13; SimultaneousArithmeticRealizationPartII §5.14; SimultaneousArithmeticRealizationPartIV §4.13; ActivationOfProjectedProducts §3.8; ActivationOfProjectedProducts §5.12.

Locators: OAI26lib GT/Trip/Lineup.lean.

*Status:* definitions; T1.

**Checks.**
- *fix at a table that is not signed.* For a table with an entry 2, fix gives 0 and the issue at its mark is (note_w, 0): the issue is still tuned, live and cheap, while O with the table itself would not have the depth shift of SimultaneousArithmeticRealizationPartII §5.14(c), which asks a signed cell table.
- *Equal depths cost nothing.* At d = d′ the fee of (d) is 0, as SimultaneousArithmeticRealizationPartII §5.14 (Checks) gives for the table operator.

### 4.18 Absorption at the trip

**Statement.**

(a) Under WAPI and PrismAPI, given a house of t: for a key k, seats w, z of raw(k) and a motor f such that y, w, z and f have pairwise distinct roots, on start{y, w, z, f} with all four read at depth 0, H(issue(w) − T_f issue(z)) ≤ rate(k) + dust.

(b) If Rolling(t) and the supplier of every key other than a table mark is steady at dust, the conclusion of (a) holds.

Route (T1). On start{y, w, z, f} each seat's symbol and its root's symbol are functions of each other at every depth, so the foot of the four seat reads and the clean foot know each other and give the same entropy to a signal live at the clean foot (SimultaneousArithmeticRealizationPartII §3.6(c)).
- Plain k: the issues are notes, and (left z, right w, motor f, sign −1) is a hinge of the supplier's pile of k whose z_h is note_w − T_f note_z, live on its roots; its entropy on the four roots is its entropy at the clean frame of the hinge (SimultaneousArithmeticRealizationPartII §3.6(c)), at most e(supplier of k) + dust by steadiness; and rate(k) = e(supplier of k).
- Table marks table(𝒯): the issue of a seat is graph_(fix 𝒯) of its note for the horn's band at the clean frame (SimultaneousArithmeticRealizationPartII §6.21(d)), fix(𝒯) is a signed cell table, and the absorption of graphs (SimultaneousArithmeticRealizationPartII §6.21(d)) gives H(graph(note_w) − go(graph(note_z))) ≤ vol S(r) + dust; rate(k) = vol S(r) by Quality (3.13(b)).
- (b) is this route; (a) follows from (b) by 3.14(b) and 3.14(f).

*Needs:* §§1.1, 3.13, 3.14 and 4.17; SimultaneousArithmeticRealizationPartII §3.6; SimultaneousArithmeticRealizationPartII §6.21; SimultaneousArithmeticRealizationPartIV §4.13; PressureLawsAndTaggedPackets §2.1; PressureLawsAndTaggedPacketsPartIII §3.7.

Locators: OAI26lib GT/Trip/Steady.lean (absorb); the library's term uses the house only through the steadiness of the suppliers (Script.Play.steady) and rolling (Theater.House.rolling), which (b) names.

*Status:* T1.

**Checks.**
- *A nil key.* At a nil key the supplier is the null pile and rate(k) = 0; the bound reads H(note_w − T_f note_z) ≤ dust, which 3.14(a) gives with the constant s^8·vol ≤ dust.
- *The sign of the hinge.* The hinge used has sign −1; with sign +1 its z would be note_w + T_f note_z, which bounds a different signal, and readiness asks the difference.

### 4.19 Paying at the trip

**Statement.**

(a) A pile matched with a track at a frame F (SimultaneousArithmeticRealizationPartIV §4.13(c)) has height at most spent(τ_F), the spent height of the trip (SimultaneousFeasibilityOfPricesPartIII §2.5).

(b) If the noise slots of a coupon d are plain and every entry of the supplier's invoice of d (SimultaneousArithmeticRealizationPartIV §2.7(c)) has score at most S_d + c, then Pay(τ_F, Γ_F, d, c) (SimultaneousFeasibilityOfPricesPartIII §2.5) at every frame F.

(c) Under WAPI and PrismAPI, given a house of t: for every list l of at most H accepted coupons, Pay(τ_F, Γ_F, Π l, Σ_(d∈l) fee(vol src d)) at every frame F.

(d) Under WAPI, if Rolling(t) and Social(t), the conclusion of (c) holds.

Route (T1).
- (a) The height bound of matching (SimultaneousArithmeticRealizationPartIV §4.13(c)) at the retained places.
- (b) For x typed and live at Γ_F and a fresh lot z: match x by a pile p, so e(p) = H(x); ask_θ(p) is at most the entropy of the θ-th test at the enlarged frame (the fee of matching, with the noise of z issued as notes, which form a screen of the bill, SimultaneousArithmeticRealizationPartIV §4.13(e), and SimultaneousArithmeticRealizationPartII §3.6(c)), so toll(p) is at most the mean over the roll; then L·H(x) − 2L·mean − S_d − c ≤ L·e(p) − 2L·toll(p) − S_d − c ≤ ht(p) ≤ spent(τ_F), by the hypothesis and (a).
- (c), (d) Accepted coupons have plain noise; the ledger (SimultaneousArithmeticRealizationPartIV §3.10(d)) under Rolling(t) and Social(t), with 3.13(a), gives the hypothesis of (b) for Π l; (c) follows from (d) by 3.14(b) and 3.14(e).

*Needs:* §§3.13, 3.14 and 4.17; SimultaneousFeasibilityOfPricesPartIII §2.5; SimultaneousArithmeticRealizationPartIV §2.3; SimultaneousArithmeticRealizationPartIV §2.7; SimultaneousArithmeticRealizationPartIV §3.10; SimultaneousArithmeticRealizationPartIV §4.13; SimultaneousArithmeticRealizationPartII §3.6; SimultaneousFeasibilityOfPrices §1.6; PressureLawsAndTaggedPackets §2.1; PressureLawsAndTaggedPacketsPartIII §3.7.

Locators: OAI26lib GT/Trip/Cash.lean (cost, pay, pay_lot); the library's pay_lot uses the house only through rolling and Social(t), which (d) names.

*Status:* T1.

**Checks.**
- *The empty list.* For l empty, Π l is the product of no coupons, with S = 0 and constant tests, and the fee sum is 0; (c) asks Pay(τ_F, Γ_F, Π l, 0), which holds exactly when spent(τ_F) ≥ 0 (SimultaneousFeasibilityOfPricesPartIII §2.5, Checks): the ledger is not needed there.

### 4.20 The trip is ready

**Statement.**

(a) Under WAPI and PrismAPI, given a house of t: the trip of q is ready (the sixteen clauses of SimultaneousFeasibilityOfPricesPartIII §2.6).

(b) Under WAPI, if Rolling(t), Social(t), the supplier of every key other than a table mark is steady at dust, and space(r) satisfies the activation inequality, the trip of q is ready.

Route (T1), clause by clause.
- (1) The weights: the theater's clock gives every retained place the weight wt_K = 1/[K : ℚ] (SimultaneousArithmeticRealization §2.9).
- (2), (3) The machine works, and Forward(a, dust) for vol(a) ≤ H (SimultaneousArithmeticRealizationPartII §4.13(a)–(b)).
- (4) Active(a, fee(vol a)) for vol(a) ≤ H (SimultaneousArithmeticRealizationPartII §4.13(c)), with the activation inequality in space(r).
- (5) The height of y: the pump has height 0 (SimultaneousArithmeticRealizationPartII §5.14(a)).
- (6) leak ≥ 0.
- (7), (8) The cost and the rate: equalities for the cast's packets (SimultaneousArithmeticRealizationPartIV §4.13(a)).
- (9)–(12) The issues: 4.17(a), (b), (c), (e).
- (13) 4.17(d) at d′ = 0, the fee |d|·leak being at most |d|·dust as leak ≤ s^5 ≤ dust; (14) 4.17(d) at (d, d′) = (0, −1).
- (15) Absorption: 4.18(b).
- (16) Cash: 4.19(d), a trace good for y + side being a frame.
- (a) follows from (b) by 3.14(b), (e) and (f), the house giving the activation inequality in space(r).

*Needs:* §§3.13, 3.14, 4.17, 4.18 and 4.19; SimultaneousFeasibilityOfPricesPartIII §2.6; SimultaneousArithmeticRealizationPartII §4.13; SimultaneousArithmeticRealizationPartII §5.14; SimultaneousArithmeticRealizationPartIV §4.13; ActivationOfProjectedProductsPartII §4.15; PressureLawsAndTaggedPackets §2.1; PressureLawsAndTaggedPacketsPartIII §3.7.

Locators: OAI26lib GT/Trip/Ready.lean (ready); the library's term uses the house only through the activation inequality at r (Theater.House.atSpace), absorption and pay_lot. OAI26TSF Theorem 9.9 (p. 238), whose hypotheses correspond to the sixteen clauses, is compared below.

*Status:* T1.

**Checks.**
- *The leak against dust.* leak = H·ε·s^20 ≤ H^(1 − 10^10 − 200000) and dust = H^(−1); clause (13) at |d| = 1 asks leak ≤ dust, true with a factor H^(10^10) to spare.
- *Clause (14) is the cold step of the horn.* At (d, d′) = (0, −1), 4.17(d) appends the issue at depth 0 to w@0 + y@(−1) at fee leak, exactly clause (14); clause (13) at d = 0 asks fee 0, already given by liveness (4.17(e)).

### Examples

A table with an entry 2, issued as (note, 0) (4.17); a nil key, absorbed at dust (4.18); the empty list of coupons (4.19).

### Dependencies

4.17 needs 3.13; SimultaneousFeasibilityOfPricesPartIII §2.5; SimultaneousArithmeticRealizationPartII §4.10; SimultaneousArithmeticRealizationPartII §4.13; SimultaneousArithmeticRealizationPartII §5.14; SimultaneousArithmeticRealizationPartIV §4.13; SimultaneousArithmeticRealization §3.13; ActivationOfProjectedProducts §3.8; ActivationOfProjectedProducts §5.12. 4.18 needs 1.1, 3.13, 3.14 and 4.17; SimultaneousArithmeticRealizationPartII §3.6; SimultaneousArithmeticRealizationPartII §6.21; SimultaneousArithmeticRealizationPartIV §4.13; PressureLawsAndTaggedPackets §2.1; PressureLawsAndTaggedPacketsPartIII §3.7; its clause (b) needs only 1.1, 3.13 and 4.17; SimultaneousArithmeticRealizationPartII §3.6; SimultaneousArithmeticRealizationPartII §6.21; SimultaneousArithmeticRealizationPartIV §4.13. 4.19 needs 3.13, 3.14 and 4.17; SimultaneousFeasibilityOfPricesPartIII §2.5; SimultaneousArithmeticRealizationPartIV §2.3; SimultaneousArithmeticRealizationPartIV §2.7; SimultaneousArithmeticRealizationPartIV §3.10; SimultaneousArithmeticRealizationPartIV §4.13; SimultaneousArithmeticRealizationPartII §3.6; SimultaneousFeasibilityOfPrices §1.6; PressureLawsAndTaggedPackets §2.1; PressureLawsAndTaggedPacketsPartIII §3.7; its clause (b) needs only 3.13 and 4.17; SimultaneousFeasibilityOfPricesPartIII §2.5; SimultaneousArithmeticRealizationPartIV §2.3; SimultaneousArithmeticRealizationPartIV §2.7; SimultaneousArithmeticRealizationPartIV §4.13; SimultaneousArithmeticRealizationPartII §3.6; SimultaneousFeasibilityOfPrices §1.6; and its clause (d) needs these with SimultaneousArithmeticRealizationPartIV §3.10 and PressureLawsAndTaggedPackets §2.1. 4.20 needs 3.13, 3.14, 4.17, 4.18 and 4.19; SimultaneousFeasibilityOfPricesPartIII §2.6; SimultaneousArithmeticRealizationPartII §4.13; SimultaneousArithmeticRealizationPartII §5.14; SimultaneousArithmeticRealizationPartIV §4.13; SimultaneousArithmeticRealization §2.9; SimultaneousArithmeticRealization §3.15; ActivationOfProjectedProductsPartII §4.15; PressureLawsAndTaggedPackets §2.1; PressureLawsAndTaggedPacketsPartIII §3.7.

## Layer 5: quotes, choruses, voices and the realization theorem

A quote of the trip prices plain queries physically, which gives Direct, and gives a frame at which the table's lyric entropies are the entropies of the issued tracks, a chorus; at a chorus the clauses of Voice follow from the graph and festival bounds of the table operator, from quiet responses and from seals and posters. With the wallet bank of a ready expedition and the inventory theorem this gives the booking.

Here q is a play of t at r with cast x and Meets m, and the trip is that of 4.17.

### 5.21 Plain prices from quotes

**Statement.**

(a) For a fresh roster z of the cast's packets on a plain context c (ActivationOfProjectedProducts §5.13), at start(roots z), the read of the trip of a query (c, μ, u, X) (μ a mode, u starts, X a test) is valid, and its value is physical(c, μ, u, X) (SimultaneousArithmeticRealization §3.13(e)).

(b) If Quote(m′, p) for a menu m′ (SimultaneousFeasibilityOfPricesPartIII §2.7), then Direct(x, p).

Route (T2).
- (a) Plain issues are notes; the reveals agree after relabelling; the start price of a roster (ActivationOfProjectedProducts §5.13(a)), whose ratio D/Z is 1/E(r).
- (b) 3.16, the agreement coming from the fresh reads of the quote at a roster off the quote's trace, and the price splitting over independent parts (ActivationOfProjectedProducts §4.9(d)).

*Needs:* §§3.16 and 4.17; SimultaneousFeasibilityOfPricesPartIII §2.7; ActivationOfProjectedProducts §4.9; ActivationOfProjectedProducts §5.13.

Locators: OAI26lib GT/Trip/Direct.lean.

*Status:* T2.

**Checks.**
- *One slot.* For the one-slot plain context (k), the term Σ_i u_i·rate(slot i) of the physical price is u·rate(k), and a seat of the station of k read at depth u adds u·rate(k) to the value of a start trace (ActivationOfProjectedProducts §5.13(c)); a physical price without that term would differ from the read by u·rate(k) at every start u ≠ 0.

### 5.22 Choruses

For a context c of marks, line(c, z) is the joint issue of a roster z of seats of the marks' stations. *Chorus(p, F)*, for a table p at r and a frame F, means: the horn is live at Γ_F; rate(pump) ≤ H_(τ_F)(Γ_F; horn) + H·leak; and for every context c of marks with at most M_I^5 slots, every roster z with roots off roots(τ_F) and every map f on the symbols of c, the entropy of f on c under the lyric table lyr(p) (SimultaneousArithmeticRealization §3.15(a)) equals the entropy of f∘line(c, z) at the frame F enlarged by the roots of z.

**Statement.** If Quote(m′, p) for a menu m′, some frame F has Chorus(p, F).

Route (T2). The cold fresh clause of the quote (SimultaneousFeasibilityOfPricesPartIII §2.7) gives a trace τ and an exact G with τ good for y + G and p_τ(y@(−1) + G) ≤ −e(y) + H·leak; put F = (τ, y + G). The rebate (SimultaneousArithmeticRealizationPartII §3.6(d)) gives e(y) ≤ H_F(horn) + H·leak, and e(y) is the rate of the pump; the reads give the entropies, the wing foot being identified with the foot of F plus the reads of the roster (SimultaneousArithmeticRealizationPartII §3.6(c), (e)). A context of marks with at most M_I^5 slots fits every menu, marks being read at seeds (SimultaneousFeasibilityOfPrices §1.7(a)).

*Needs:* §4.17; SimultaneousFeasibilityOfPricesPartIII §2.7; SimultaneousArithmeticRealizationPartII §3.6; SimultaneousFeasibilityOfPrices §1.7; ActivationOfProjectedProducts §4.11; ActivationOfProjectedProducts §5.13.

Locators: OAI26lib GT/Encore/Soloist.lean.

*Status:* definitions; T2.

**Checks.**
- *The horn's margin.* On start{y} with G = 0, p(y@(−1)) = −e(y), so the cold bound of the quote holds with margin H·leak ≥ 0, and the rebate gives e(y) ≤ H(horn) + H·leak with H(horn) = e(y): the second clause of a chorus holds with the same margin.

### 5.23 Voices

**Statement.** Let Chorus(p, F).

(a) At fresh seats, lyr(p) at one mark is the entropy of the seat's issue, and its rate at that mark is the entropy of the issue as a track.

(b) For every signed cell table 𝒯, IsGraph(lyr p, s, table(𝒯)) (SimultaneousArithmeticRealization §3.14(b)).

(c) If space(r) satisfies the activation inequality, then Active(lyr p, tol·vol S(r) + s, table(𝒯)) whenever tol ≥ 0 and Ready(tol, 𝒯) (SimultaneousArithmeticRealization §1.2(e)).

(d) For a lyric Λ, marks X, Y, signed cell tables 𝒯_a, 𝒯_b, 𝒯_c, 𝒯_d and a real err: if, for every root set R off roots(τ_F) and seats w of X and y′ of Y with roots in R, at F enlarged by R, H(ŷ′ + response_Λ(𝒯_a, 𝒯_b, 𝒯_c, 𝒯_d)(ŵ)) + 6s^5 ≤ rate_(lyr p)(Y) + err, the hat denoting the issue as a track and the response being that of the horn's band (SimultaneousArithmeticRealizationPartII §6.22(a)), then Echo(Λ, lyr p, err; X, Y, table(𝒯_a), table(𝒯_b), table(𝒯_c), table(𝒯_d)). If every band of every frame is quiet for (Λ, 𝒯_a, 𝒯_b, 𝒯_c, 𝒯_d) (SimultaneousArithmeticRealizationPartII §6.22(b)), this holds with err = s.

(e) Under WAPI and PrismAPI, given a house of t: Voice(p) (SimultaneousArithmeticRealization §3.15(b)).

Route (T2).
- (a) The chorus at a single fresh seat.
- (b) The graph bound of bands, H(graph) ≤ H + s^5 ≤ vol S(r) + s (SimultaneousArithmeticRealizationPartII §6.21(d)); the source seat has the full rate vol S(r).
- (c) The festival (SimultaneousArithmeticRealizationPartII §5.17(b)) with the chorus, whose second clause is the hypothesis on the mic.
- (d) Six fresh seats, 6 ≤ M_I^5; the chorus turns the entropy of the report into that of the issued tracks, whose table columns are graphs; the render bound (SimultaneousArithmeticRealizationPartII §6.22(a)) is at most 4·vol S(r) + H(ŷ′ + response(ŵ)) + 6s^5. Quiet: the triangle H(ŷ′ + response) ≤ H(ŷ′) + s², and s² + 6s^5 ≤ s.
- (e) graph by (b), active by (c) with the house's activation inequality; the clauses add, lane, post, pre, missing and square of Voice from (d) and the quiet lyrics of SimultaneousArithmeticRealizationPartII §6.22(b); keeps and keepsSlot by 2.10(d) applied to 2.11(c) and 2.11(b), with the seals of the mask seats (2.10(b)), and ε^16 + 6s^5 ≤ s.

*Needs:* §§2.10, 2.11, 4.17 and 5.22; SimultaneousArithmeticRealizationPartII §5.17; SimultaneousArithmeticRealizationPartII §6.21; SimultaneousArithmeticRealizationPartII §6.22; ActivationOfProjectedProductsPartII §4.15; PressureLawsAndTaggedPackets §2.1; PressureLawsAndTaggedPacketsPartIII §3.7.

Locators: OAI26lib GT/Encore/Stage.lean, GT/Encore/End.lean. OAI26TSF Definitions 9.29–9.30 and the passage "Bounding the cost of adding a linear image" (p. 262) are compared below.

*Status:* T2.

**Checks.**
- *The error budget.* With s ≤ 10^(−6), s² + 6s^5 = s·(s + 6s^4) ≤ s·(10^(−6) + 6·10^(−24)) ≤ s, and ε ≤ s^(10^6) gives ε^16 ≤ s², so ε^16 + 6s^5 ≤ s² + 6s^5 ≤ s; both bounds are multiples of s, as they must be at the dial's s ≤ H^(−10000), where a constant such as 10^(−12) is far above s. A budget of 6s^5 counting each of the four table columns once at s^5 would be 4s^5, too small for the two composite columns of the render bound (SimultaneousArithmeticRealizationPartII §6.22, Checks).
- *The zero table.* For 𝒯 = 0 the issue at table(0) is (note, 0), and graph_0(x) = (x, 0) has the entropy of x; so (b) at the zero table asks the rate of table(0) to be at most vol S(r) + s and vol S(r) to be at most the face of its first coordinate plus s, both read off the source seat of rate vol S(r) by (a).

### 5.24 The realization theorem

**Statement.**

(a) For a palette P and extras E, E′ with E(m′) ⊆ E′(m′) for every menu m′, a contract for (P, E) (SimultaneousFeasibilityOfPrices §1.7(h)) gives a contract for (P, E′).

(b) Under WAPI and PrismAPI: if every wallet bank for any (P, E) (SimultaneousFeasibilityOfPrices §3.12(e)) gives the contract of (P, E), then every script t whose theater has a house has a booking: a shard r, a cast x with Quality and Meets, and the contract for the palette of x at the extra laws extra(x) that give every menu the set {p : Direct(x, p) and Voice(p)} (SimultaneousArithmeticRealization §3.15(c)).

(c) Under WAPI and PrismAPI, every script whose theater has a house has a booking: Audience (SimultaneousArithmeticRealization §3.15(e)) holds.

(d) For every environment, palette P and expedition D over P that is ready (SimultaneousFeasibilityOfPricesPartIII §2.6), the contract of (P, the extra laws of D) holds, the extra laws of D being those of SimultaneousFeasibilityOfPricesPartIII §2.7.

(e) Every script whose theater has a house, its estate taken under the world rules, which hold (PressureLawsAndTaggedPacketsPartIII §4.9(d)), has a booking.

Route (T1).
- (a) The same table and heights; the menu tickets hold by Mathlib `convexHull_mono`, the convex hull of E(m′) lying in that of E′(m′); the other tickets do not involve the extra.
- (b) 3.15 gives r and q; 3.13(b), (c) give Quality and Meets, with Rolling(t) by 3.14(b); the trip is ready (4.20(a)), so it has a wallet bank for its extra laws, the quotes (SimultaneousFeasibilityOfPricesPartIV §5.20); the hypothesis turns it into the contract; then (a), as a quote gives Direct (5.21(b)) and a chorus (5.22), hence Voice (5.23(e)).
- (c) (b) with the inventory theorem (SimultaneousFeasibilityOfPrices §3.13, proved as SimultaneousFeasibilityOfPricesPartII §5.17(e)).
- (d) SimultaneousFeasibilityOfPricesPartIV §5.20 gives a wallet bank for the extra laws of D, and the inventory theorem (SimultaneousFeasibilityOfPricesPartII §5.17(e)) turns it into the contract.
- (e) (c) with PrismAPI (PressureLawsAndTaggedPacketsPartIII §3.8) and WAPI (PressureLawsAndTaggedPacketsPartIII §4.9(d)).

*Needs:* §§3.13, 3.14, 3.15, 4.20, 5.21, 5.22 and 5.23; SimultaneousFeasibilityOfPrices §1.7; SimultaneousFeasibilityOfPrices §3.12; SimultaneousFeasibilityOfPrices §3.13; SimultaneousFeasibilityOfPricesPartII §5.17; SimultaneousFeasibilityOfPricesPartIII §2.6; SimultaneousFeasibilityOfPricesPartIII §2.7; SimultaneousFeasibilityOfPricesPartIV §5.20; PressureLawsAndTaggedPackets §2.1; PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8 and 4.9; Mathlib `convexHull_mono`.

Locators: OAI26lib GT/Curtain.lean (relax, audience), GT/Audience.lean (fullAudience: a closed term whose only arguments are the instances WAPI and PrismAPI); EllipticRank/Production.lean (the discharge of WAPI and PrismAPI by the proof of the prism statement and WAPI from it). OAI26TSF Theorem 9.27 "Simultaneous arithmetic realization" (p. 260), proved in Section 9.5 (from p. 262), and OAI26BSD Proposition 3.43 (p. 63), which cites it, are compared below.

*Status:* (a)–(c) T1, (c) proved in the collection's Lean development; (d), (e) T1 given the cited.

**Checks.**
- *The identity and the empty hypothesis.* (a) at E′ = E is the identity; (b) asks nothing of a script whose theater has no house, and neither do (c) and (e).
- *An empty extra admits no contract.* If E(m′) is empty for a menu m′, the ticket menu(m′) asks p ∈ convexHull(∅) = ∅, so (P, E) has no contract (SimultaneousFeasibilityOfPricesPartII §5.17, Checks); by (d) such an E is never the extra of a ready expedition, and (a) never enlarges a contract from it.

### Examples

A one-slot plain context (5.21); the horn on start{y} (5.22); the zero table in the clause graph (5.23); an empty extra (5.24).

### Dependencies

5.21 needs 3.16 and 4.17; SimultaneousFeasibilityOfPricesPartIII §2.7; ActivationOfProjectedProducts §4.9; ActivationOfProjectedProducts §5.13; SimultaneousArithmeticRealization §3.13. 5.22 needs 4.17; SimultaneousFeasibilityOfPricesPartIII §2.7; SimultaneousArithmeticRealizationPartII §3.6; SimultaneousArithmeticRealization §3.15; SimultaneousFeasibilityOfPrices §1.7; ActivationOfProjectedProducts §4.11; ActivationOfProjectedProducts §5.13. 5.23 needs 2.10, 2.11, 4.17 and 5.22; SimultaneousArithmeticRealizationPartII §5.17; SimultaneousArithmeticRealizationPartII §6.21; SimultaneousArithmeticRealizationPartII §6.22; SimultaneousArithmeticRealization §1.2; SimultaneousArithmeticRealization §3.14; SimultaneousArithmeticRealization §3.15; ActivationOfProjectedProductsPartII §4.15; PressureLawsAndTaggedPackets §2.1; PressureLawsAndTaggedPacketsPartIII §3.7. 5.24 needs 3.13, 3.14, 3.15, 4.20, 5.21, 5.22 and 5.23; SimultaneousFeasibilityOfPrices §1.7; SimultaneousFeasibilityOfPrices §3.12; SimultaneousFeasibilityOfPrices §3.13; SimultaneousFeasibilityOfPricesPartII §5.17; SimultaneousFeasibilityOfPricesPartIII §2.6; SimultaneousFeasibilityOfPricesPartIII §2.7; SimultaneousFeasibilityOfPricesPartIV §5.20; SimultaneousArithmeticRealization §3.15; PressureLawsAndTaggedPackets §2.1; PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8 and 4.9; Mathlib `convexHull_mono`; its clause (d) needs only SimultaneousFeasibilityOfPricesPartII §5.17, SimultaneousFeasibilityOfPricesPartIII §2.6, SimultaneousFeasibilityOfPricesPartIII §2.7 and SimultaneousFeasibilityOfPricesPartIV §5.20.

## Comparison with the manuscripts

The family cites this section as §25; it states no target. The manuscript's counterpart of this part is Theorem 9.27 "Simultaneous arithmetic realization" of OAI26TSF (p. 260): for every sufficiently large ordinary d (in the manuscript's usage a standard value, as against the internal values of the ultrapowers of its Definition 5.24, p. 80), one list of pressure systems and one repetition count satisfy the hypotheses of Theorem 9.9 (p. 238), its condition Q7 included, together with an additional absorption bound; its proof is Section 9.5 (from p. 262). OAI26BSD cites it in Proposition 3.43 "Uniformity in the coefficient field" (p. 63). The library, and with it this part, differs as follows, one line each.
1. 5.24(c) also composes the inventory theorem, so its booking carries the contract, which is the conclusion of Theorem 9.9.
2. The manuscript fixes n between e_99 and e_101, M = exp(d^0.001), d + g transverse coordinates with 1 ≤ g ≤ 10·log d, bounds on the field and at most M retained places of total weight at most e_14 (p. 260); the library takes any dial, an axis of d coordinates and six tags, and retained places of total weight at most l.
3. There are no tiers: steadiness (1.1) compares two seats of one pile, and the step in width is the knob ε^16 with room and trim (2.12).
4. Lemma 9.7 "Polarization" (p. 231), with loss 2LC + δ_9, corresponds to 1.6(b): one comparison at a near-optimum on the doubled shard, the ramp term of the merit making the gain visible.
5. The first half of Theorem 9.6 "Tensorization of optimal scores" (p. 228) corresponds to plays and 1.6(c); the noise keys are masks only, and there is no second round.
6. The hypotheses of Theorem 9.9 correspond to the sixteen clauses of readiness proved in 4.20: directed absorption with one sign and two seats of one station (4.18), the score bound for several demands (4.19), and quotes for Q7 (5.21–5.23).
7. Definitions 9.29 "Bounded gates" and 9.30 "Graph primitive of a gate" (p. 262), with coefficients of at most e_22 bits, correspond to signed cell tables with entries in {−1, 0, 1}, a table that is not one being issued through 0 (fix, 4.17).
8. The passage "Bounding the cost of adding a linear image" (p. 262), the bound e(z + G(x)) ≤ e(z) + v·n^(−0.8), corresponds to the clauses keeps and keepsSlot, relative to any capacity bound (Limit), through 2.10(d).
9. The passage "One repetition count for all optimizers" (pp. 270–271) corresponds to one shard for all plays (3.15); the manuscript bounds |S| by M^5 with its own M, Meets bounds |score(j)| by M_I^5.
10. The pressure systems correspond to one kit with an estate and the activation inequality, the house.

## Downstream consumers

- InterpolationAtRetainedPlaces and its Parts II–V, planned roadmaps, take Audience as a hypothesis of their headline and name 5.24(c) as where it is proved; 5.24(e) gives it with WAPI and PrismAPI discharged. In the formal library the same hypothesis is an argument of the theorem perform (OAI26lib EllipticRank/Ambient/Perform.lean), beside hospitality, the uniform fees and inputs from other parts of the collection.
- RestrictionToSynchronizedIntervalsPartVIII, a planned roadmap, names 5.24(c) in its production chain.
- SimultaneousArithmeticRealization, SimultaneousArithmeticRealizationPartII, SimultaneousArithmeticRealizationPartIII and SimultaneousArithmeticRealizationPartIV name 3.13–3.15, 4.18–4.20 and 5.21–5.24 in their account of the chain to the realization theorem, and SimultaneousFeasibilityOfPricesPartII and SimultaneousFeasibilityOfPricesPartIV name the composition of their headlines that 5.24(b)–(d) make; in prose only, all of them being suppliers of this part.
- Through the realization theorem, the end goals named in the Summary: ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness.

## Scope and ownership

This roadmap owns:
- hinges of a pile, their gain and steadiness (1.1); bending by a gear (1.2); the centre, credit and open frame of a hinge with its bounds (1.3); loot (1.4); duo decks and the entropy of tests against perturbed screens (1.5); the lifted ask, the squeeze and the steadiness of near-winners (1.6); the flatness of steady piles (1.7);
- Marked, Manuscript and publishing (2.8); Ink and Draft (2.9); seals, posters and glyphs (2.10); slot and table plays of duets (2.11); the ceiling of an entry and the steadiness of top mask entries (2.12);
- the supplier and the cast of a play (3.13); steadiness from a house and rolling from an estate (3.14); the existence of a play (3.15); the winner bounds from plain agreement (3.16);
- the horn, fix, duplex, the issues and the trip of a play (4.17); absorption (4.18), payment (4.19) and readiness (4.20) at the trip;
- plain prices from quotes (5.21); lines and choruses (5.22); voices (5.23); and the realization theorem with its general step, that every ready expedition has a contract for its extra laws (5.24). SimultaneousFeasibilityOfPricesPartII and SimultaneousFeasibilityOfPricesPartIV leave that composition of their two headlines to this part, and it is stated once, in 5.24(d), for every environment.

It leaves to named roadmaps, and cites:
- stocks with their bound on slots and labels, signed cell tables, scalars, Missing, Square and Ready, the range of a signed cell table, dials, stages, the register, theaters and studios with their units, site masses and hops, items, demands, scripts, marks and keys, tone and tuning, casts, Meets, palettes, physical prices and Direct, slot actions, lyrics, Echo, IsGraph, Active, Voice, Quality, bookings, houses and Audience to SimultaneousArithmeticRealization §§1.1, 1.2, 1.6, 2.7–2.11 and 3.12–3.15;
- lifts of shards, piles, null piles and rolling, entropy at a clean start, the rebate and the reads of rosters, tuned signals, the refinery, motors and the translator, the entropy loss of the translator, the translation machine, the pump, mics and the table operator, slot formulas, the festival, frames, tracks and listening, gears, bands and the absorption of graphs, renders and quiet responses to SimultaneousArithmeticRealizationPartII §§2.3, 2.5, 3.6, 4.10–4.13, 5.14, 5.16, 5.17, 6.18, 6.21 and 6.22;
- clear letters, flakes and costumes, grazing, shades, the dye property and the dye theorem, minting and the flakes of seats and pads, room, trim and least absolute residues, and initial supplies to SimultaneousArithmeticRealizationPartIII §§2.7–2.9, 2.11, 2.12, 3.13 and 3.16;
- covering signals with data processing and the triangle at a clean start, ramps and stretching, receipts, awards and near-winners, flatness, bills, suppliers, invoices and pads, entries and protection, scopes, Social and the ledger, mask supplies and plays, displays, players, fountains and the twin, matched tracks, runs, screens, pages and the equivalence of rolling with traffic to SimultaneousArithmeticRealizationPartIV §§1.1, 1.2, 2.3, 2.6, 2.7, 3.9–3.11, 4.12 and 4.13;
- shapes, the scale, rolls, coupons and palettes, the inventory contract, wallet banks and the recalled inventory theorem to SimultaneousFeasibilityOfPrices §§1.1, 1.5–1.7, 3.12 and 3.13; the inventory theorem to SimultaneousFeasibilityOfPricesPartII §5.17(e); thawing, expeditions, readiness and quotes to SimultaneousFeasibilityOfPricesPartIII §§1.2 and 2.5–2.7; the wallet bank of a ready expedition to SimultaneousFeasibilityOfPricesPartIV §5.20;
- traces, test values, the order calculus, start traces and independent parts, steps and the secant bound, entropy at a foot, seats and rosters to ActivationOfProjectedProducts §§3.6–3.8, 4.9–4.11, 5.12 and 5.13; the beams of pads and the activation inequality to ActivationOfProjectedProductsPartII §§4.15 and 4.16;
- tests and the world rules WAPI to PressureLawsAndTaggedPackets §§1.6 and 2.1; the prism statement, its proof and the proof of WAPI to PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8 and 4.9(d); kits, estates and traffic from an estate to PressureLawsAndTaggedPacketsPartIV §§2.2 and 2.3(a); decks and their entropy to PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2.

This part does not treat hosts, hospitality or the uniform fees (SimultaneousArithmeticRealization §§4.16–4.17), and composes none of them with the realization theorem; nor the activation inequality for studios with a bank arena (ActivationOfProjectedProductsPartV §3.14(d)): a house is always a hypothesis here.

The realization theorem (5.24(c)) is proved in the family by this chain: under WAPI (PressureLawsAndTaggedPackets §2.1) and PrismAPI (PressureLawsAndTaggedPacketsPartIII §3.7), a house (SimultaneousArithmeticRealization §3.15(d)) gives every item an initial supply (SimultaneousArithmeticRealizationPartIII §3.16(b)), hence a play (3.15, with SimultaneousArithmeticRealizationPartIV §3.11), whose piles are steady (3.14) and whose cast has Quality and Meets (3.13); its trip, with the translation machine (SimultaneousArithmeticRealizationPartII §4.13) and the table operator (SimultaneousArithmeticRealizationPartII §§5.14–5.17), absorbs and pays (4.18 and 4.19, with SimultaneousArithmeticRealizationPartIV §§3.8(e) and 3.10(d)) and is ready (4.20); quotes give Direct and Voice (5.21–5.23); and the wallet bank of a ready expedition (SimultaneousFeasibilityOfPricesPartIV §5.20) with the inventory theorem (SimultaneousFeasibilityOfPrices §3.13, proved as SimultaneousFeasibilityOfPricesPartII §5.17(e)) gives the booking (5.24(b), (c)).

The Shannon counterparts of the data-processing and triangle bounds used in 1.1, 1.5 and 1.7 are, respectively, the submodularity of the entropy of products of independent labels and the inequality for a homomorphism of groups that has Ruzsa's triangle inequality in entropy form as a special case, both in the section of EntropyAndSourceCoding Layer 1 titled "Entropy of products of independent labels in groups", which PressureLawsAndTaggedPacketsPartV adds to that roadmap. They are compared only: the bounds here are those of SimultaneousArithmeticRealizationPartIV §1.1(d)–(e), on trace prices. The secant bound of 1.3(f) is that of ActivationOfProjectedProducts §4.10(d) applied once; this part adds no convexity argument to it. The tensorization of optimal scores and the splitting of decks with small doubling (a test cost divided up to the doubling defect) are SimultaneousArithmeticRealizationPartIV §§3.8(e) and 2.5(b), stated there in the source's form; 4.19 uses the first through the ledger.

## Exact supplier contracts

### From Mathlib

- `convexHull_mono` (`Mathlib/Analysis/Convex/Hull.lean`: the convex hull is monotone in the set) (5.24(a)).
- `ZMod.valMinAbs` (`Mathlib/Data/ZMod/ValMinAbs.lean`: the representative of a class of ℤ/n in (−n/2, n/2]) (2.9).
- `Finset.expect` (`Mathlib/Algebra/BigOperators/Expect.lean`), the uniform average over the seeds (Conventions).

### From Tau Ceti

Nothing specific: the objects of this roadmap are not in the pinned Tau Ceti.

### From TauCetiRoadmap.SimultaneousArithmeticRealization

- §1.1, clause (e): stocks, and the bound of at most M slots and at most M labels on a stock that fits (Conventions (D4); 2.8, 2.11); §1.2, clauses (a) and (e): signed cell tables, scalars and Ready (2.11, 5.23); §1.6, clause (g): the vertical share of a brick at a nonzero entry of a signed cell table lies within relative error s^8 of ε·s^20 (2.11).
- §§2.7–2.11: dials with their scale inequalities, stages with the lane set D and #D ≤ 1/s, rows, sites and the register, theaters, E(r), Z(r) and space(r), W ≥ ε^101, and the fuel's share between consecutive rows, |q_∗/v − 1| ≤ s^40 (Conventions, 2.8, 2.9, 2.12, 4.20).
- §§3.12–3.15: items, demands, scripts, marks, keys and the sidecar; lines, lifts, tone, tuning and Limit, casts, Meets, palettes, physical prices and Direct; slot actions, lyrics, Echo, IsGraph and Active; lyr, Voice, Quality, extra, shows, bookings, houses and Audience (Layers 2–5).

### From TauCetiRoadmap.SimultaneousArithmeticRealizationPartII

- §2.3: lifts, repeat(r, Bool) and the doubled shard (1.6); §2.5: piles, rate, height, deck, the null pile and rolling (Layers 1–4).
- §3.6: entropy at a clean start and its invariance under added roots, independent parts, the rebate, wings and the reads of rosters (1.1, 1.3–1.5, 4.18, 4.19, 5.22).
- §4.10: tuned signals and their products; §4.11: the refinery, motors, strokes, the translator, its linearity and its depth shift; §4.12, clause (b): the entropy loss of the translator under the activation inequality; §4.13: the translation machine, which works, with Forward(a, dust) and Active(a, fee(vol a)) (Layers 1, 4).
- §5.14: the pump of height 0, mics and the table operator with its depth shift at fee |d − d′|·leak, leak ≤ s^5; §5.16: the coordinate formulas; §5.17, clause (b): the festival (2.11, 4.17, 4.20, 5.23).
- §6.18: frames, tracks, H(x) ≤ vol(a), subadditivity and listening; §6.21: gears and bands with their listening fees, and the absorption of graphs; §6.22: duets, renders and quiet lyrics (1.1, 1.2, 1.5, 2.11, 4.18, 5.23).
- Its Conventions (F1): leak = H·ε·s^20.

### From TauCetiRoadmap.SimultaneousArithmeticRealizationPartIII

- §2.7, clauses (b) and (c): clear letters, flakes and costumes with their monotonicity and fit (2.8–2.10); §2.8: grazing (2.9, 2.11).
- §2.9: shades and their algebra, and clear letters shaded with fog 0 under PrismAPI (2.8–2.10).
- §2.11, clauses (b) and (c): the dye property, given by an estate under WAPI and PrismAPI (2.9).
- §2.12, clauses (c) and (d): minting, and the flakes of seats and of multiplier pads (2.8, 2.9, 2.11, 2.12).
- §3.13: initial supplies, room and trim with their inequalities, and least absolute residues (Layer 2); §3.16, clause (b): initial supplies from a house (3.15).

### From TauCetiRoadmap.SimultaneousArithmeticRealizationPartIV

- §1.1, clauses (a), (d) and (e): covering signals, data processing and the triangle at a clean start (1.1, 1.5, 1.7).
- §1.2: rise, ramps, the doubled shard, stretching and vol Pair(r) ≤ G³ (1.3, 1.6, 2.12, 3.13).
- §2.3: receipts, asks, tolls, scores, merits, awards and near-winners with their bounds under rolling; §2.6: flatness; §2.7: bills, haze, suppliers, invoices and pads (Layers 1, 3, 4).
- §3.9: entries, top entries and protection; §3.10: admissible origins, scopes, Social(t) and the ledger; §3.11: mask supplies and plays (Layers 2–4).
- §4.12, clause (b): displays; §4.13: players and notes, the cap, fountains and the twin, matched tracks with their fees, runs, screens, pages, and rolling as traffic (Layers 1–5).

### From TauCetiRoadmap.SimultaneousFeasibilityOfPrices

- §1.1: shapes and Hom; §1.5: the scale with H, dust and fee; §1.6: rolls, coupons and pads; §1.7: menus, extras, tickets and the contract (Conventions, 1.2, 3.16, 5.22, 5.24).
- §3.12, clause (e): wallet banks; §3.13: the inventory theorem, recalled (5.24).

### From TauCetiRoadmap.SimultaneousFeasibilityOfPricesPartII

- §5.17, clause (e): the inventory theorem, for every palette, extra and wallet bank (5.24).

### From TauCetiRoadmap.SimultaneousFeasibilityOfPricesPartIII

- §1.2, clause (b): thawing (1.4).
- §2.5: expeditions, spent, fresh lots and Pay; §2.6: the sixteen clauses of readiness; §2.7: reads, quotes and the extra laws (Layers 4–5).

### From TauCetiRoadmap.SimultaneousFeasibilityOfPricesPartIV

- §5.20: every ready expedition has a wallet bank for its extra laws (5.24).

### From TauCetiRoadmap.ActivationOfProjectedProducts

- §§3.6–3.8: traces, test values and homogeneity, bids, appending, knowledge and liveness (1.3, 4.17).
- §4.9: start traces and independent parts; §4.10: steps, their charge and the secant bound; §4.11: entropy at a foot with its extension rule, monotonicity and subadditivity (Layers 1, 5).
- §5.12: permutations of roots, seats and fresh batches; §5.13: rosters and their start prices (4.17, 5.21, 5.22).

### From TauCetiRoadmap.ActivationOfProjectedProductsPartII

- §4.15, clause (c): the activation inequality of a studio (1.7, 4.20, 5.23); §4.16, clause (d): beams (2.9).

### From TauCetiRoadmap.PressureLawsAndTaggedPackets

- §1.6: tests and their order (Conventions); §2.1: the world rules WAPI, an instance argument where named.

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIII

- §3.7: the prism statement PrismAPI, an instance argument where named; §3.8: it holds; §4.9, clause (d): WAPI holds (5.24(e)).

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartV

- §1.1: decks, push, map, prod and the independent sum of decks; §1.2: the entropy ent of a deck (Conventions, 1.4, 1.5, 1.7).

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIV

- §2.2: kits and estates, defined under WAPI, and traffic; §2.3, clause (a): under WAPI an estate gives traffic (2.8, 2.9, 3.14).

## References

- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, December 19, 2026 edition, in the authors' repository openai/math at commit 25d68c0 (not refereed). Definition 5.24 (p. 80); Theorem 9.6 (p. 228); Lemma 9.7 (p. 231); Theorem 9.9 (p. 238); Section 9.4 with Theorem 9.27 (p. 260); Definitions 9.29 and 9.30, the passage "Bounding the cost of adding a linear image" and Section 9.5 (p. 262); the passage "One repetition count for all optimizers" (pp. 270–271).
- [OAI26BSD] OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q*, OpenAI Math Release preprint, December 19, 2026 edition, same repository and commit (not refereed). Proposition 3.43 (p. 63).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math at commit 25d68c0, folder lean/OAI/NumberTheory/EllipticRank: Gate/Hinge (Triad, Turn, Poster, Wind, Open, Loot, Stable, Toll, Winner, Flat), Gate/Bridge/Timer, Gate/Tag (Print, Ink, Seal, Poster, Pass), Gate/Cash (Company, Direct), Gate/Run, Gate/RunInitial, Gate/Trip (Lineup, Steady, Cash, Ready, Direct), Gate/Encore (Soloist, Stage, End), Gate/Curtain, Gate/Audience, Production.lean and Ambient/Perform.lean (machine-written, not refereed).
