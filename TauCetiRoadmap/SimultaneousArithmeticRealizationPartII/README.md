# Roadmap: simultaneous arithmetic realization, part II

**Summary.** The programme this roadmap serves ends in three results that the source collection's formal assemblies reach from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (ZerosOfEllipticLFunctions), the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing), and the Tate–Shafarevich group of an abelian variety over a number field is finite (TateShafarevichFiniteness). One step of each assembly is the *realization theorem* of the five-part roadmap SimultaneousArithmeticRealization, stated in SimultaneousArithmeticRealizationPartV and reached through its Parts III and IV; this second part builds what that theorem passes through between the theaters of Part I and the plays of Part V: piles, a translator that shifts reading depths, a table operator that applies signed cell tables with shared multiplier bits, and entropy bounds for their crossings.

Throughout, t is a theater (a dial of scales s, ε, G, N, H with a kit and studios), r a shard (a finite nonempty set of repetitions) and a a shape on the grid g(r). Decks of a flow receive budgets, an entropy preorder and independent products; a *pile* is a packet of the kit's flow with tone at a shard. Signals of the environment lab(r) have an entropy H_τ at a foot of a trace, and a signal with values in the labels of a is *tuned* when its coordinate at each wire is typed on that wire's site. The translator T_w replaces each wire's coordinate by a beam of the coordinate one row earlier against a bit of a motor w; the table operator O_(w,𝒯) sums the beams of the terms of a table 𝒯 against the bits of a mic w.

The headline theorems:
- *The translation machine.* The translator, fed by the refinery with delay 1/v, is a machine that works. Reading a tuned f at depth d and the motor at depth b/v gives T_w f at depth d + b at fee (|d| + |b|)·s^8·vol a. If the studio space(r) satisfies the activation inequality and vol a ≤ H², the translator loses at most 2·vol(a)/N of entropy at a foot, for every tuned signal live at the foot and every motor whose root is new to the trace.
- *The festival.* If space(r) satisfies the activation inequality, 𝒯 is a table Ready at tolerance L ≥ 0, w is a mic live at a foot A of a trace τ with H_τ(A; w) ≥ rate(pump) − H·leak, and ρ bounds the entropy of O_(w,𝒯)(x) for every fresh seat x of the full-rate source of the register, then vol S(r) ≤ ρ + L·vol S(r) + s.
- *Crossings and absorption.* In a frame, with a mic and a motor live at its base test: for signed cell tables passing the square test the two composites of table operators differ by entropy at most s²; for every signed cell table, so do "table after translator" and "translator after table"; and the graph of the table operator of a signed cell table absorbs a translated graph, H(graph_𝒯(x) − go(graph_𝒯(y))) ≤ vol S(r) + dust.
- *Quiet responses.* The report of a lyric on graphs of signed cell tables costs at most 4·vol S(r) + H(y + response(x)) + 6s^5. The response has entropy at most s² at every duet for the square lyric at signed cell tables with Square(𝒯_c, 𝒯_a, 𝒯_d, 𝒯_b), for the add lyric when 𝒯_c = 𝒯_a + 𝒯_b, and for the slide lyric of (σ, μ) when O_(𝒯_b)(μ ∘ f) ≡ σ ∘ O_(𝒯_a) f for every tuned note f, ≡ being agreement up to a transparent signal.

SimultaneousArithmeticRealization supplies theaters, sites, hops, signed cell tables, packets, tone and lyrics; PressureLawsAndTaggedPacketsPartIV and PressureLawsAndTaggedPacketsPartV supply kits, stations and traffic, and decks with their entropy, data processing and fusion; ActivationOfProjectedProducts with its Part II supplies traces, entropy at a foot, typed signals, beams, activation problems and the activation inequality; SimultaneousFeasibilityOfPricesPartIII supplies machines and trampolines. Parts III–V of the family consume this part.

Below, Layer 1 gives decks budgets, a preorder, packets and products; Layer 2 lifts of shards, joint packets and piles; Layer 3 entropy at a foot, the return trip and warm activation problems; Layer 4 the translator and its machine; Layer 5 the table operator and the festival; Layer 6 tracks, cores, crossings, absorption and quiet responses. A comparison with the manuscript follows the layers.

## Conventions

- **Sources and status.**
  - OAI26TSF (M2) is the manuscript, cited by printed numbers and pages. OAI26lib is its formal library at commit 25d68c0; its locators are paths under lean/OAI/NumberTheory, abbreviated Flow/ = RankCircuits/Flow, DT/ = RankCircuits/DeskTheory, Gate/ = EllipticRank/Gate and LEX/ = EllipticRank/LEX, followed by declaration names in plain type. They are the library's names, not Lean names of this roadmap. Both texts are machine-written and unrefereed.
  - *T1*: the route written is complete from Mathlib, the cited sections and earlier sections. *T2*: the statement is exact and the route names the library's steps in order; the detailed proof is the library's at the files named. *Definitions*: a part of a section without a theorem. Every statement of Layers 1–6 has a declaration with a closed term in the library and is proved in the collection's Lean development, except three clauses that combine such declarations: 1.1(f)(ii) applies the instance of good flows under Grading (DT/Core.lean) to the Grading that Traffic.grading gives (DT/Grading.lean) and to the traffic that PressureLawsAndTaggedPacketsPartIV §2.3(a) gives, under WAPI, a kit with an estate; the claim of 2.5(d) that the flow of the kit of a rolling theater is good is 1.1(f)(i) applied to the Grading that the traffic of a rolling theater gives; and 4.13(d) is the step of the proofs of forward and active (Gate/Move/Machine.lean) before their fees are enlarged (pass_fee, pass_high). Nothing is built from the library. A statement only the manuscript makes is one that the manuscript states.
  - The library closes the inequalities among the scales by tactics that display no steps; every such inequality that a T1 route uses is written out below from (F1)–(F5).
- **Numbering.** The other parts of the family cite this roadmap's sections as §1–§23; here the minor id is that number, and every clause they cite keeps its letter. Clauses outside the family's numbering take the next free letter: 1.1(f) and 4.13(d). Section 2.24, also outside it, takes the minor id after §23.

  | Cited as | Here | Subject |
  | --- | --- | --- |
  | §§1–2 | 1.1, 1.2 | budgets, the preorder and packing; independent products and blocks |
  | §§3–5 | 2.3, 2.4, 2.5 | lifts and copies; joint packets; piles |
  | outside §§1–23 | 2.24 | fresh desks of every kit |
  | §§6–9 | 3.6, 3.7, 3.8, 3.9 | entropy at a foot; the return trip; warm problems; the hop problem and the table fee |
  | §§10–13 | 4.10, 4.11, 4.12, 4.13 | tuned signals; the translator; full-rate sources and entropy; the translation machine |
  | §§14–17 | 5.14, 5.15, 5.16, 5.17 | the table operator; routed triple products; sums, lanes, slots and missing paths; the festival |
  | §§18–22 | 6.18, 6.19, 6.20, 6.21, 6.22 | tracks; cores and losses; crossings on cores; gears, bands and graphs; reports and quiet responses |
  | §23 | Comparison with the manuscript | the manuscript against this part |

  A citation "§n" or "§n(x)" of this roadmap in another part of the family means the section with minor id n and its clause (x).
- **The family and the numbering of its suppliers.** The roadmap SimultaneousArithmeticRealization has five parts, the later ones named with the suffixes PartII to PartV. Their subjects: cells and bricks, theaters, houses, hosts and uniform fees, far targets (the first); piles, the translator and the table operator (this one); realization of live signals, integer letters and the initial stock (PartIII); receipts, awards and the tensorization of optimal scores (PartIV); absorption, tags and the realization theorem (PartV). SimultaneousArithmeticRealization, ActivationOfProjectedProducts and ActivationOfProjectedProductsPartII are cited by the ids of the family's scheme, not by ids a text of theirs fixes: the minor id of a section is the number by which the family cites it, and the major id the layer that holds it. On the needs lines and in the Dependencies of the layers, these three roadmaps are written, like every other supplier, as the roadmap's name followed by a section sign and a section id, with the name repeated before each id; each such citation is the section of that roadmap with that id, as listed below.
  - SimultaneousArithmeticRealization: §1.1 environments and cells, §1.2 tables, scalars, Missing, Vote, Square and Ready, §1.4 sectors of cells and bricks, §1.6 pins and shares, §2.7 dials, §2.8 stages and the register, §2.9 theaters and spaces, §2.10 site masses and capacities, §2.11 hops, §3.12 packets with their rate and height, §3.13 tone, §3.14 slot and lane actions and lyrics, §3.15 houses.
  - ActivationOfProjectedProducts: §1.1 environments, §1.2 support on roots, §3.7 traces and feet, §3.8 the order calculus, §4.9 start traces, §4.11 entropy at a foot, §5.12 permutations, codes, seats and batches, §5.13 rosters.
  - ActivationOfProjectedProductsPartII: §1.1 solo prices, §1.2 types on stations, §2.6 studios and typed signals, §2.8 realms and ≡, §2.9 soundness of free deductions, §3.12 the angular projection, §3.13 products and the triple crossing, §4.14 activation problems and certificates, §4.15 the activation inequality, §4.16 cheap signals, open stations, pads, beams and outputs.
  - The grids, shapes, labels and the tower of scales of SimultaneousFeasibilityOfPrices (the sections that family numbers 1 and 5) are cited where SimultaneousFeasibilityOfPricesPartII states them, in its Layer 0: §0.1 grids, shapes and labels, §0.5 the tower of scales with dust and fee.
  - SimultaneousFeasibilityOfPricesPartIII is cited at the ids its text gives: §1.3 trampolines and the bounce, §2.4 machines (the sections its family numbers 3 and 4).
  - PressureLawsAndTaggedPackets and its Parts II, III, IV, V and XI, ActivationOfProjectedProductsPartV, SimultaneousFeasibilityOfPricesPartII, EntropyAndSourceCoding and ProbabilisticAndMetricNumberTheory are cited at the ids of their READMEs.
- **Scales.** The dial of a theater (SimultaneousArithmeticRealization §§1.1, 2.7, 2.8 and 2.11(a); SimultaneousFeasibilityOfPricesPartII §0.5) gives these facts, used throughout.
  - (F1) 0 < s ≤ 10^−6 and 0 < ε ≤ s^(10^6); v = ε², δ = ε·s^20, half = ε/s^100 ≤ 1 and leak = H·δ.
  - (F2) 10^6 ≤ G, G^10000 ≤ N ≤ n ≤ H and H^10000 ≤ 1/s; so 2G² ≤ N and H^j ≤ s^(−j/10^4) for j ≥ 0.
  - (F3) 1 ≤ ratio ≤ G and 1 ≤ width ≤ G, so 0 ≤ vol S(r) = ratio·width ≤ G²; n ≤ k ≤ H² (k·log 2 ≤ G·n, log 2 ≥ 1/2 and 2G ≤ G^64 ≤ H).
  - (F4) For the dial's M (not the M of the tower of scales): 10^6 ≤ M, M^10000 ≤ 1/ε, |cen| ≤ 2M and ε ≤ span ≤ 1; so 100·ε·M ≤ s^5, as s^(−1000) ≤ zmin ≤ M.
  - (F5) d^100000 ≤ 1/s for the dial's dimension d.
  - dust = 1/H and fee(u) = dust + u/G^64 (SimultaneousFeasibilityOfPricesPartII §0.5); hits = s^(−8).
- **Notation.** f@d is the exact read of f at depth d; X⁰ sets every depth of the exact test X to 0; X ⇝_c Y means that Y may be appended to X at fee c in every trace (ActivationOfProjectedProducts §3.8), and X ⇝ Y means X ⇝_0 Y. A trace τ is *good for* X when X is a foot of τ (ActivationOfProjectedProducts §3.7); p_τ is the cold test value of τ, and H_τ(X; f) = p_τ(X⁰ + f@1) is the entropy of f at the foot X (ActivationOfProjectedProducts §4.11). τ + s enlarges τ by the start trace of the root set s, start(s) is the start trace of s, and roots(s, d) = Σ_(ρ∈s) ρ@d (ActivationOfProjectedProducts §4.9). The units of a general studio are written D and Z (3.7); those of space(r) are n and Z(r), with n/Z(r) = 1/E(r) (SimultaneousArithmeticRealization §2.9). For a shape a on g(r), the wires of a are the pairs ξ of a row label in RowLabel(r) = r × rows and a slot of a (SimultaneousArithmeticRealization §2.10(c)), and W(a) = RowLabel(r) × slots(a) is their set; air(ξ) = site(row ξ, cell ξ) is the site of the wire ξ; see_a : Label(a) ≅ (W(a) → R) is the additive bijection by which that section reads a label of a as a map on the wires of a; cap(r, K) = mass(K)·log #R/E(r) is the capacity of a sector K (SimultaneousArithmeticRealization §2.10(d)); and core(ξ) = trimSite(row ξ, cell ξ) is the trimmed site of the wire ξ (SimultaneousArithmeticRealization §2.11), not the core of a cell from which that section builds trimSite.
- **Symbols inside this part.** Several letters of the family carry two meanings; here they are kept apart as follows.
  - *Tables* are written 𝒯, 𝒯′, 𝒯″, 𝒯‴, and in 6.22 𝒯_a, 𝒯_b, 𝒯_c, 𝒯_d (the family writes tables G or a, b, c, d); G is always the scale, g(r) the grid.
  - *Feet* are A, B in 3.6, U, U′ in 3.7, 3.8, 4.11, 4.12, 4.13 and 5.14, A in 5.17, and Γ for the base test of a frame in Layer 6.
  - *H* is the scale; entropies are always written with a subscript or an argument (H_τ(X; f), H(x), H₀, Hw).
  - *k* is the bit count of R = ℤ/2^k; a kit is written 𝒦.
  - *s* is the scale, except in 3.6, where s and t are root sets and no scale occurs.
  - *d* is a depth or a desk; the dial's dimension d occurs only in (F5) and 6.20(a).
  - *M* is the dial's; the bound on repeats in Ready is written Θ. *D* is the lane set of the stage, except in 3.7.
  - *ε*, *δ* are the dial's; the positive slack of the grading clause and of Safe is written η; δ(x) is the defect of a deck.
  - hop(i) is the vector of SimultaneousArithmeticRealization §2.11; Hop(a) is the activation problem of 3.9(b).
- **Words with other meanings.** The packets of 1.1(c) are not the Packets of PressureLawsAndTaggedPackets §2.12; a good flow (1.1(d)) is not Good of PressureLawsAndTaggedPackets §2.10, nor a trace good for a test (ActivationOfProjectedProducts §3.7), nor a good configuration, nor a good cell (SimultaneousArithmeticRealization §1.1). The frames of 6.18 are not the frames of a scene (PressureLawsAndTaggedPackets §1.1) nor the theater's chart, which SimultaneousArithmeticRealization §2.9 calls its frame and 2.5(a) uses. A lift of shards (2.3) is not the integer lift of a lane block of SimultaneousArithmeticRealization §3.13. block(x, I) (1.2(d)) is not the block of Grading (PressureLawsAndTaggedPackets §2.3) nor a block of SimultaneousFeasibilityOfPricesPartII §0.4. Ready is SimultaneousArithmeticRealization §1.2(e)'s for tables and ActivationOfProjectedProductsPartII §4.15(b)'s for problems, neither a ready reel (PressureLawsAndTaggedPacketsPartIV §2.2) nor the readiness of an expedition. A band (6.21) is not a band (a, b) of the PressureLawsAndTaggedPackets Conventions; fee(u) is not "appended at fee c"; the rate of a pile is the rate of its packet at r, not the rate of a station. A bank arena, named in the chain under Downstream consumers, is that of ActivationOfProjectedProductsPartIV (in the section that family numbers 1, clause (d)), and a wallet bank is that of SimultaneousFeasibilityOfPricesPartII §0.12(e). Requests are those of PressureLawsAndTaggedPackets §1.7; cells and sites are those of SimultaneousArithmeticRealization §§1.1 and 2.8, not those of PressureLawsAndTaggedPackets §1.1. The translator is one hop of the manuscript's translator (M2 Definition 8.56, p. 220), and the table operator is the output map of its graph primitive (M2 Definition 9.30, p. 262), whose graph is 6.21(d).
- **What carries depth.** No prism statement or zero of a zeta function occurs in a statement of this part, and world rules and estates occur only in the last clause of 1.1(f)(ii), which holds under WAPI (PressureLawsAndTaggedPackets §2.1) for kits with an estate and which no other statement of this part uses. Besides WAPI there, three hypotheses carry depth, and each is named where it is used: the activation inequality of a studio (ActivationOfProjectedProductsPartII §4.15(c)), which a house of SimultaneousArithmeticRealization §3.15(d) supplies for space(r); the certificates of a signed cell table, Ready (SimultaneousArithmeticRealization §1.2(e)); and traffic of the kit (PressureLawsAndTaggedPacketsPartIV §2.2), a hypothesis of 1.1(f)(ii) and 2.4(b) and a clause of rolling in 2.5(d). A theater has its field K Galois over ℚ; no statement of this part uses that.

## Layer 1: budgets, the preorder, packets and products of decks

A general calculus of decks for every flow: budgets, an order that compares decks through every independent spectator, packets and their decks, good flows with packing and grading, data processing with defects, and independent products and powers. Nothing here uses Layers 2–6. Decks, push, map, prod, point, +, flip, rank, ent, FullAt, Full and the defect δ are those of PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2.

### 1.1 Budgets, the entropy preorder and packing

Let F be a flow (PressureLawsAndTaggedPackets §1.7) and A, B types.

**(a) Budgets.** For a context c with desks desk_i, h(c) = Σ_i ht(desk_i); so h of the empty context is 0, h(single d) = ht(d), and h(c × c′) = h(c) + h(c′). A deck x has *budget* h when x = mk(c, s, f) for some representative with h(c) ≤ h. Prove: every deck has a budget; mk(c, s, f) has budget h(c) and point(a) has budget 0; a budget of x is a budget of x for every larger real; a budget of x is one of push(x, k) and of map(x, φ); if x and y have budgets h and h′, then prod(x, y), and x + y over an abelian group, have budget h + h′; a finite sum Σ_i x_i has budget Σ_i h_i; under the flow laws every budget is ≥ 0.

**(b) The entropy preorder.** For an abelian group A and decks x, y over A, put x ≤ y when ent(map(x, φ) + z) ≤ ent(map(y, φ) + z) for every abelian group B, homomorphism φ : A → B and deck z over B. Prove: ≤ is a preorder; x ≤ y gives ent(x) ≤ ent(y), map(x, φ) ≤ map(y, φ) and w + x ≤ w + y for every deck w; prod is monotone in each factor. Under the flow laws, 0 ≤ x for every deck x, and Dom(c, f; c′, f′) (PressureLawsAndTaggedPackets §1.7) gives mk(c, s, f) ≤ mk(c′, s′, f′) for all starts s, s′.

**(c) Packets.** A *packet* p of F on A is a desk d_p of F with an injective signal σ_p : Sym(d_p) → A: the definition of SimultaneousArithmeticRealization §3.12(b), read for every flow F. Its deck is p̄ = mk(single d_p, 0, σ_p). Prove: FullAt(p̄, 0); p̄ has budget ht(d_p) and support the range of σ_p; under the flow laws ent(p̄) = e(d_p); for an injective g : A → A′, the pair (d_p, g ∘ σ_p) is a packet with deck push(p̄, g).

**(d) Good flows.** F is *good* when it satisfies the flow laws (PressureLawsAndTaggedPackets §1.8) and:
- (fresh) every finite nonempty A has a packet with surjective signal, height 0 and e = log #A;
- (pack) for every context c and f : Ω_c → A, some packet p has Dom(single d_p, σ_p; c, f), e(d_p) = ent_c(f) and ht(d_p) ≤ h(c);
- (grade) for every desk d, map f on Sym(d), request ρ and real η > 0 there are a finite nonempty set I and packets q on Sym(d) and y on I → A with Dom(single d_q, σ_q; single d, id), e(d_q) = e(d) − ent(f), ent(f ∘ σ_q) = 0, Dom(single d_y, σ_y; the family of #I copies of d, ω ↦ (f(ω_i))_i), e(d_y) = #I·ent(f), and ht(d_q) + ht(d_y)/#I + rebate_ρ(single d, f) ≤ ht(d) + η.

**(e) Packing and data processing with defects.** Let F be good. Prove:
- every finite nonempty S ⊆ A is the support of the deck of a packet of height 0, and that deck has ent equal to log #S;
- for an abelian group A, every deck x over A with budget h has a packet p with p̄ ≤ x, ent(p̄) = ent(x), support(p̄) ⊆ support(x) and ht(d_p) ≤ h;
- for abelian groups A, B, decks x, y over A, b over B and homomorphisms φ, ψ : A → B:

      ent(b + map(y, φ) + map(x, φ)) ≤ ent(b + map(y, φ)) + ent(y + x) − ent(y) + δ(y),
      δ(map(x, φ)) ≤ 2·δ(x),
      ent(b + (map(x, φ) + map(x, ψ)) + map(x, φ − ψ)) ≤ ent(b + (map(x, φ) + map(x, ψ))) + 5·δ(x).

**(f) Grading gives a good flow.** (i) If a setup P has Grading (PressureLawsAndTaggedPackets §2.3), the flow of P is good. (ii) Hence the flow of the setup of every kit with traffic is good, and under WAPI so is the flow of the setup of every kit with an estate (PressureLawsAndTaggedPacketsPartIV §2.3(a)).

Route.
- (a) On representatives (PressureLawsAndTaggedPacketsPartV §1.1): push, map and retime keep the context, prod multiplies contexts, a sum is a push of a product, point(a) is mk of the empty context, and heights are ≥ 0 under the flow laws.
- (b) z = 0 and φ = id give the entropy claim; composing homomorphisms gives the map claim; putting map(w, φ) into z gives w + x ≤ w + y; prod(x, y) = map(x, inl) + map(y, inr) (PressureLawsAndTaggedPacketsPartV §1.1(c)) gives monotonicity of prod. 0 ≤ x is ent(z) ≤ ent(x′ + z) (PressureLawsAndTaggedPacketsPartV §1.2(d)). For Dom: with z = mk(d, r, κ), the deck map(mk(c, s, f), φ) + z is mk(c × d, ·, (α, β) ↦ φ(f(α)) + κ(β)), whose ent is that of h(f(p₁), p₂) on c × d for h(a, β) = φ(a) + κ(β), the spectator of Dom; ent does not depend on the starts.
- (c) PressureLawsAndTaggedPacketsPartV §1.2(a)–(b): constant starts 0 with an injective signal are FullAt 0, and ent of an injective signal of one desk is e of the desk.
- (e) The first claim: the fresh packet on S pushed by the inclusion S → A, by (c). The second: (pack) on a representative mk(c, s, f) with h(c) ≤ h, then (b) for Dom. The first inequality: let q = p̄ for a packet p packing y (second claim), so Full(q), ent(q) = ent(y) and q ≤ y. Adding map(q, φ) does not lower ent (0 ≤ q). Data processing for the full deck q (PressureLawsAndTaggedPacketsPartV §1.2(c)), first with source x and spectator b + map(y, φ), then with source y and spectator b, bounds ent(b + map(q, φ) + map(y, φ) + map(x, φ)) by ent(b + map(q, φ)) + ent(q + y) − ent(q) + ent(q + x) − ent(q). By q ≤ y this is at most ent(b + map(y, φ)) + δ(y) + ent(y + x) − ent(y). The second inequality is the first with b = 0 and x = y. The third is the first on A × A with y := prod(x, x), x := map(x, Δ) for Δ(α) = (α, −α), and the homomorphism (α, β) ↦ φ(α) + ψ(β), which sends prod(x, x) to map(x, φ) + map(x, ψ) and Δ to φ − ψ; then δ(prod(x, x)) = 2·δ(x) and the excess ent(prod(x, x) + map(x, Δ)) − ent(prod(x, x)) ≤ 3·δ(x) (PressureLawsAndTaggedPacketsPartV §1.2(f)).
- (f)(i), T1. The flow laws are part of Grading. (fresh): Grading's fresh desk on A with the identity as signal. (pack): the merge clause gives a desk x on Ω_c with H_x = ent_c, costs on x × z equal to those on c × z for every spectator context z, and ht_x = liquid_x(0) ≤ Σ_i liquid_i(0) = h(c); the image clause for (x, f) gives a desk y on the range of f with Dom(y, incl; x, f), e_y = H_x(f) and ht_y ≤ ht_x. Since the spectator entropies on x and on c agree, Dom(single y, incl; c, f) holds and e(y) = ent_c(f). (grade): the kernel clause at the zero ticket, zero depths and the request ρ gives a desk q and a real r₀ ≥ 0 with Dom(q, id; d, id), e_q = e_d − H_d(f), H_q(f) = 0 and ht_q + r₀ + rebate_ρ(d, f) ≤ liquid_d(exact(0, f)) ≤ ht_d, the last step by the ticket clause of Grading since exact(0, f) ≤ 0 + exact(0, id); the block for η gives a finite nonempty I and a desk y on I → range f with ht_y ≤ #I·(r₀ + η), e_y = #I·H_d(f) and the Dom clause, which survives composing the signal with the inclusion of the range of f into A because Dom quantifies over every spectator map. Adding, ht_q + ht_y/#I + rebate_ρ(d, f) ≤ ht_d + η.
- (f)(ii), T1: (i) with PressureLawsAndTaggedPacketsPartIV §2.3(a), which gives Grading to the setup of every kit with traffic and traffic to every kit with an estate under WAPI.

The first inequality of (e), for full y and without the term δ(y), is the last clause of PressureLawsAndTaggedPacketsPartV §1.2(c), the counterpart for flows of the second statement (the submodularity of the entropy of products of independent labels) of the section of EntropyAndSourceCoding titled "Entropy of products of independent labels in groups", which PressureLawsAndTaggedPacketsPartV adds at the end of that roadmap's Layer 1 (a comparison only: deck entropy is a cost of a flow). The forms with δ carry data processing to decks that are not full, at the price of defects.

*Needs:* PressureLawsAndTaggedPackets §§1.6, 1.7, 1.8, 1.9, 2.1 and 2.3; PressureLawsAndTaggedPacketsPartIV §§2.2 and 2.3; PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2.

Locators: OAI26lib Flow/Pack.lean (Budget, LE, Budget.pack, ent_dpi, defect_map, ent_fusion); Flow/Raw.lean (Packet, Good); for (f)(i) DT/Core.lean (the instance of Good for the flow of a setup with Grading), and for (f)(ii) also DT/Grading.lean (Traffic.grading). The packet of a flow, its deck and good flows are the collection's own notions; (f)(ii) is the instance of DT/Core.lean applied to the Grading of Traffic.grading, with no declaration of its own.

*Status:* definitions in (a)–(d); T1 for (a)–(f).

**Checks.**
- *The preorder is neither trivial nor symmetric.* Under the flow laws point(a) ≤ x for every a and every deck x: translation by φ(a) is injective, so ent(map(point a, φ) + z) = ent(z) ≤ ent(map(x, φ) + z). Conversely x ≤ point(a) forces ent(x) ≤ ent(point a) = 0. In a good flow the deck of the fresh packet on a two-element S ⊆ A has ent log 2 > 0, so it lies above 0 and not below it.
- *(e) at a singleton.* For #S = 1 the first claim of (e) gives a deck with one support point, which is point(a), and ent(point a) = 0 = log 1, in agreement with PressureLawsAndTaggedPacketsPartV §1.2(b).
- *The third inequality at φ = ψ.* Then map(x, φ − ψ) = map(x, 0) = 0 and both sides agree up to the term 5·δ(x) ≥ 0; the inequality carries content only through the antidiagonal term, which is why the defect of prod(x, x) and the excess of map(x, Δ) enter.
- *Grading on a point.* Grading's fresh desk on a one-element set has e = log 1 = 0 and height 0, so (f)(i) gives the (fresh) packet on a point, whose deck is point(a) of budget 0.

### 1.2 Independent products and powers of decks

Let I be a finite set, c_i (i ∈ I) contexts with starts s_i, Πc their product context and s = (s_i)_i.

**(a) Exchange and sums.** For i ∈ I and f : Ω_Πc → A, mk(Πc × c_i, (s, s_i), (ω, ω′) ↦ f(ω with its i-th coordinate replaced by ω′)) = mk(Πc, s, f). For an abelian group A, maps f_i : Ω_(c_i) → A and u ⊆ I, mk(Πc, s, ω ↦ Σ_(i∈u) f_i(ω_i)) = Σ_(i∈u) mk(c_i, s_i, f_i). Under the flow laws, for tests t_i on Ω_(c_i), Q_Πc(v, s, Σ_(i∈u) t_i ∘ pr_i) = Σ_(i∈u) Q_(c_i)(v, s_i, t_i).

**(b) Product tests.** For tests t_i on Ω_(c_i) put Πt = Σ_i t_i ∘ pr_i. For maps f_i on Ω_(c_i) and every depth d, exact(d, ω ↦ (f_i(ω_i))_i) and Π_i exact(d, f_i) are each ≤ the other (PressureLawsAndTaggedPackets §1.6).

**(c) Products of decks.** For decks x_i over abelian groups A_i, Πx = Σ_i map(x_i, single_i), a deck over Π_i A_i, single_i being the inclusion of the i-th factor. Prove: Π_i mk(c_i, s_i, f_i) = mk(Πc, s, ω ↦ (f_i(ω_i))_i); Π is monotone in every coordinate for the preorder of 1.1(b), additive, and commutes with n·, retime and coordinatewise push; map(Πx, pr_i) = x_i; budgets h_i of the x_i give the budget Σ_i h_i; FullAt(x_i, d) for all i gives FullAt(Πx, d), and Full likewise. Under the flow laws rank(Πx, v, Πt) = Σ_i rank(x_i, v, t_i), and rank(Πx, v, exact(d, (g_i ∘ pr_i)_i)) = Σ_i rank(x_i, v, exact(d, g_i)) for maps g_i on A_i; ent(Πx) = Σ_i ent(x_i) and δ(Πx) = Σ_i δ(x_i).

**(d) Blocks.** block(x, I) = Π_(i∈I) x, a deck over I → A; rows(φ, I) : (I → A) → (I → B) applies a homomorphism φ coordinatewise and is injective when φ is. Prove: block is monotone, additive, and commutes with n·, flip and retime; map(block(x, I), rows(φ, I)) = block(map(x, φ), I); Full passes to blocks; a budget h of x gives the budget #I·h; under the flow laws ent, δ and rank(·, v, exact(d, rows(φ, I))) of block(x, I) are #I times those of x (the last at exact(d, φ)). The isomorphism (p, q) ↦ (i ↦ (p_i, q_i)) carries prod(block(x, I), block(z, I)) to block(prod(x, z), I), and transposition carries block(block(x, J), I) to block(block(x, I), J).

Route (T1).
- (a) The involution exchanging the i-th factor of Πc with the extra copy matches desks, symbols and starts, so the deck is a reindexing; then drop the unused factor (PressureLawsAndTaggedPacketsPartV §1.1(a)). Sums by induction on u; Q by the product law of the flow laws (PressureLawsAndTaggedPackets §1.8), the test 0 costing 0 on the factors outside u.
- (b) Each read determines the other at depth d.
- (c) (a) and PressureLawsAndTaggedPacketsPartV §1.1(c); rank by the product law and the monotonicity of rank in the test (PressureLawsAndTaggedPacketsPartV §1.2(b)) through (b); ent is rank at v = none and depth 1 after resetting starts; δ because Πx + Πx = Π(x_i + x_i).
- (d) Specialisation of (c); the two isomorphisms are checked on the decks map(x, single_i).

Products of independent labels have additive Shannon entropy (ProbabilisticAndMetricNumberTheory §5.1a, the entropy of an independent pair); ent(Πx) = Σ_i ent(x_i) is the counterpart for flows, compared only.

*Needs:* §1.1; PressureLawsAndTaggedPackets §§1.6, 1.7 and 1.8; PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2.

Locators: OAI26lib Flow/Pi.lean (exchange, Q_pi, Deck.pi, rank_pi, block, block_transpose).

*Status:* T1.

**Checks.**
- *The empty product.* For I empty, Πx is the empty sum 0 over the one-point group, and block(x, ∅) = 0: ent 0 = 0·ent(x), budget 0 = 0·h, as (c) and (d) require.
- *A block is not a diagonal.* For a deck x with ent(x) = log 2 (the fresh packet's deck on two points, in a good flow) and #I = 2, ent(block(x, I)) = 2·log 2, while the diagonal push(x, a ↦ (i ↦ a)) is a push along an injective map and has ent log 2. The two coordinates of a block are independent copies.

### Examples

The deck of a fresh packet on a finite set S in a good flow (ent log #S, budget 0); point(a), the least element of the preorder up to equivalence; the empty product and the block over a one-point set, which is x pushed along the inclusion of the factor.

### Dependencies

1.1 needs PressureLawsAndTaggedPackets §§1.6–1.8 and PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2; its clause (f) alone needs PressureLawsAndTaggedPackets §§1.9, 2.1 and 2.3 and PressureLawsAndTaggedPacketsPartIV §§2.2 and 2.3. 1.2 needs 1.1 and the same sections of PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartV.

## Layer 2: lifts of shards, joint packets and piles

Shards are compared through lifts, decks are copied along lifts, packets of a kit are joined into one packet, and piles (packets with tone at a shard) are copied from one shard to another. From here on, decks are those of the flow of a kit.

### 2.3 Lifts of shards and copies of decks

A shard is a finite nonempty set (SimultaneousArithmeticRealization §2.8).

**(a) Lifts.** A *lift* u : r → s of shards is a shard I_u, its *fiber*, with a bijection s ≅ I_u × r. The lift one(r) : r → r has a point as fiber; repeat(r, f) : r → f × r has fiber f; the composite w ∘ u of u : r → s and w : s → t has fiber I_w × I_u, through t ≅ I_w × s ≅ I_w × (I_u × r). Two lifts u, u′ : r → s are *the same* when a bijection I_u ≅ I_u′ carries one bijection to the other. Prove: for finitely many lifts u_j : r → s_j there are a shard t and a lift v : r → t such that each u_j followed by some lift s_j → t is the same as v; hence finitely many shards s_j have a common shard t with lifts s_j → t.

**(b) Glue.** For a stage, a lift u : r → s and a shape a on g(r): the row labels satisfy RowLabel(s) ≅ I_u × RowLabel(r) (RowLabel(r) = r × rows); the map glue_u : (I_u → Label(a)) → Label(adjust_s a), which gives at a wire of row label (b, i) and slot z the coordinate at (i, z) of the b-th label, is an additive bijection; size(u) = #I_u > 0, E(s) = size(u)·E(r) and Z(s) = size(u)·Z(r).

**(c) Copies of decks.** For a deck x over Label(a), copy_u(x) = map(block(x, I_u), glue_u), which equals Σ_(b∈I_u) map(x, scatter_b), scatter_b placing a label on the rows over b and 0 elsewhere. Prove: copying along one(r) is the identity; the same lifts copy alike; copy_(w∘u) = copy_w ∘ copy_u; copying commutes with map along a homomorphism of signal groups applied row by row; copying is additive (0, sums and finite sums) and monotone; under the flow laws ent(copy_u x) = size(u)·ent(x).

Route (T1).
- (a) The common lift has fiber Π_j I_(u_j), as a repeat of r. The lift u_j is completed by the lift of s_j with fiber Π_(j′≠j) I_(u_j′), splitting the product at j (Mathlib `Equiv.piSplitAt`); for shards, use the lifts from a point.
- (b) Cardinalities of products, with E(r) = n·#(r × rows)·W and Z(r) = n·E(r) (SimultaneousArithmeticRealization §2.9).
- (c) 1.2(d) and coordinatewise checks; ent by 1.2(d) and the injectivity of glue_u (PressureLawsAndTaggedPacketsPartV §1.2(b)).

*Needs:* §1.2; SimultaneousArithmeticRealization §2.8; SimultaneousArithmeticRealization §2.9; SimultaneousFeasibilityOfPricesPartII §0.1; PressureLawsAndTaggedPacketsPartV §1.2; Mathlib `Equiv.piSplitAt`, `Equiv.prodAssoc`.

Locators: OAI26lib Gate/Ord/Lift.lean (Lift, Lift.common, Shard.common, glue); Gate/Ord/Copy.lean (copy, copy_ent). M2 counterpart: the single repetition count of Theorem 9.27 (p. 260).

*Status:* definitions in (a)–(c); T1.

**Checks.**
- *Sizes multiply.* For f, f′ shards with #f = 2 and #f′ = 3, repeat(f × r, f′) ∘ repeat(r, f) has fiber f′ × f of size 6, and (b) gives E(f′ × f × r) = 6·E(r) both directly and through the two steps (3·(2·E(r))).
- *Copies are independent.* Let x be the deck of a packet whose desk has e = log #S and whose signal is the inclusion of a finite S ⊆ Label(a) (the fresh desk of 2.24 gives one; 2.24 is used by this Check only, not by the statements of 2.3), so that ent(x) = log #S. Then copy_u(x) has support the image under glue_u of S^(I_u), with #S^size(u) points, and ent size(u)·log #S, the logarithm of the size of its support. A copy along the diagonal ℓ ↦ glue_u(b ↦ ℓ) would have support of size #S and ent log #S.

### 2.4 Joint packets

Let 𝒦 be a kit (PressureLawsAndTaggedPacketsPartIV §2.2) and use its flow, which satisfies the flow laws (PressureLawsAndTaggedPacketsPartIV §2.3(a)); from 2.5 on, 𝒦 is the kit of the theater.

**(a) Merged desks.** For a context c, the *merged desk* m(c) is the desk of the rig of c at start 0, the rig station of ActivationOfProjectedProductsPartII §1.2(c) (the product of the reels of the desks of c, each placed at 0); when the kit has traffic it is a merged desk of c in the sense of the merge clause of Grading (PressureLawsAndTaggedPackets §2.3). Prove (T2): ht(m(c)) ≤ Σ_i ht(desk_i); for every f on Ω_c, mk(single m(c), 0, f) and mk(c, 0, f) are each ≤ the other and have the same cold rank at every test. Prove (T1): for desks d_i and maps f_i (I finite), mk(family (d_i)_i, 0, ω ↦ (f_i(ω_i))_i) = Π_i mk(single d_i, 0, f_i).

**(b) Joint packets.** For packets x_i on A_i (I finite), the *joint packet* ⊗x has desk m(the family of the d_(x_i)) and the injective signal ω ↦ (σ_(x_i)(ω_i))_i. Prove: ht(⊗x) ≤ Σ_i ht(d_(x_i)); the deck of ⊗x and Π_i x̄_i are each ≤ the other with equal cold ranks; if the kit has traffic (PressureLawsAndTaggedPacketsPartIV §2.2), then for each i the i-th desk carries into ⊗x along the i-th coordinate: Carries(d_(x_i), id; m(c), pr_i).

**(c) Cold prices of products and flights.** For reels x_i that are rolls (PressureLawsAndTaggedPacketsPartIV §2.2; stations are rolls) and a good configuration T on the i-th alphabet, the cold price of T pulled back along pr_i for the product reel equals the cold price of T for x_i; likewise for a rig and its i-th item; so the solo price of f ∘ pr_i on the station of the joint packet equals the solo price of f on the station of x_i, at every chart and face (ActivationOfProjectedProductsPartII §1.1(b)). For ready reels x, y, a surjection f on the alphabet of x and good configurations T, U: the cold price of U for the flight of x along f with T (the residual reel of f with T attached, rebased along f, with port f ∘ port_x; PressureLawsAndTaggedPacketsPartIV §2.2) is at most the cold price of U ∘ f for x; and for the factory output of m copies of x with y along f, which is the flight of (m copies of x) × y along (a, b) ↦ (f(a_i))_i with T, and every i < m, the cold price of U ∘ pr_i is at most that of U ∘ f for x.

Route (T2, the family identity T1).
- (a), (b): the merged-desk facts of the kit (DT/Grading.lean, the ticket bound at zero tickets, with ht = liquid(0); the height of a product of reels is at most the sum, PressureLawsAndTaggedPacketsPartIV §2.2, API) give the inequalities through Dom; the family identity is the reindexing I ≅ Σ_i point (T1, by 1.2(c)); carrying is the inlet clause of traffic, each item of a rig being an inlet of the rig at 0 (DT/Traffic.lean, rig_zero_inlet; DT/Grading.lean).
- (c) Prices of reels add over products of rolls (DT/ReelProduct.lean, DT/Pi.lean), the cold price of the zero configuration being 0; the rig at 0 is isomorphic to the product of its items (DT/Kit.lean), and isomorphic rolls have equal prices (ActivationOfProjectedProducts §5.12(c)). Flight: the flight is scripted over x along f (DT/Flight.lean), and for stocks x, y, z with y scripted over x along f and good T, the cold price of T on y × z is at most that of T ∘ (f × id) on x × z (DT/Extension.lean); take z = x and T = U ∘ pr₁, and the product law on both sides (DT/Factory.lean). Output: the flight bound for (m copies of x) × y, which is ready, then the product laws.

PressureLawsAndTaggedPacketsPartXI states merges of desks chosen under Grading for any setup (its §§1.2(b) and 2.5(a)); (a) here is the explicit merge of a kit, for every kit, compared only.

*Needs:* §§1.1 and 1.2; PressureLawsAndTaggedPackets §§1.7, 1.8, 1.9 and 2.3; PressureLawsAndTaggedPacketsPartIV §§2.2 and 2.3; ActivationOfProjectedProducts §5.12; ActivationOfProjectedProductsPartII §1.1; ActivationOfProjectedProductsPartII §1.2.

Locators: OAI26lib Gate/Ord/Family.lean (joint_pair, together, together_deck); Gate/Ord/Solo.lean (together_solo, flight_cold, output_cold); DT/Grading.lean, DT/Traffic.lean (rig_zero_inlet), DT/ReelProduct.lean, DT/Pi.lean, DT/Kit.lean, DT/Flight.lean, DT/Extension.lean, DT/Factory.lean, DT/Edge.lean.

*Status:* T2; the family identity of (a) T1.

**Checks.**
- *One packet.* For I a point, ⊗x has the desk m(single d_x), and (b) gives that its deck and x̄ (Π over a point) are each ≤ the other, with ht(⊗x) ≤ ht(d_x).
- *The empty family.* For I empty, Π_i x̄_i = 0 and ⊗x is a packet on the one-point set with ht ≤ 0; since heights are ≥ 0 under the flow laws, ht(⊗x) = 0.

### 2.24 Fresh desks of every kit

This statement belongs in PressureLawsAndTaggedPacketsPartIV, Layer 2 (kits, estates and the pressure laws), as a law of the kits of its §2.2, and is stated here in a section of its own. For kits with traffic the fresh clause of Grading (PressureLawsAndTaggedPackets §2.3, through PressureLawsAndTaggedPacketsPartIV §2.3(a)) gives it; the null pile of 2.5(b) needs it for every kit.

Prove (T2): for every kit 𝒦 and every finite nonempty set α, the setup of 𝒦 has a desk on α with e = log #α and height 0. For α a point this desk has e = 0 and height 0.

A witness is the desk of the *fresh reel* on α. The *germ* on α is the reel on (α, α) with the identity as port whose shot at every clock is the configuration send(0, id) with charge 0; the fresh reel is the flight of the germ along the identity with the zero configuration (PressureLawsAndTaggedPacketsPartIV §2.2), which for a stock is its promotion to a ready reel.

Route (T2), the library's steps in order:
- the germ is a stock: its shots are constant and valid, its bills vanish because a record of the identity costs 0 at every flavour, by the law pair of the costs at a step of length 0 with the law free (PressureLawsAndTaggedPacketsPartII §1.3), and it is ported, onto, joined with itself and homogeneous (DT/Fresh.lean, germ_bill, germ_stock);
- its rate is log #α: its cold price under send(1, id) is the cost of send(0, id) + send(1, id), which the law pair at the step from core(0) to core(1), of length 1, makes log #α (germ_e);
- the flight of a stock along the identity with the zero configuration is ready and keeps the rate (DT/Flight.lean, promote, Stock.promote, Stock.promote_e), so the fresh reel is a ready reel on α with the identity as port, a station on α, of rate log #α (fresh, fresh_ready, fresh_e);
- its height is 0: at most 0 because promotion does not raise the potential at 0 (Stock.promote_pot), the germ's price under the zero configuration is 0 (germ_base) and the cap of a ready reel is ≥ 0; at least 0 by the API on heights of PressureLawsAndTaggedPacketsPartIV §2.2 (fresh_ht);
- the desk of a ready reel has the reel's rate and height (PressureLawsAndTaggedPacketsPartIV §2.2, API: the desk of a ready reel), which gives the statement (DT/Grading.lean, fresh_desk).

*Needs:* PressureLawsAndTaggedPacketsPartII §1.3; PressureLawsAndTaggedPacketsPartIV §2.2.

Locators: OAI26lib DT/Fresh.lean (germ, germ_bill, germ_stock, germ_base, germ_e, fresh, fresh_ready, fresh_e, fresh_ht); DT/Flight.lean (promote, Stock.promote, Stock.promote_e, Stock.promote_pot); DT/Grading.lean (fresh_desk, desk_e, desk_ht); proved in the collection's Lean development for every kit.

*Status:* T2.

### 2.5 Piles

Let t be a theater, r a shard and a a shape on g(r).

**(a) Piles.** A *pile* on (r, a) is a packet x of the kit's flow on Label(a) with tone (SimultaneousArithmeticRealization §3.13(b)): for every row label i and slot z, the coordinate ℓ ↦ coord_a(ℓ_i)(z), composed with σ_x, has type site(row i, cell z) on the station of the desk of x, for the theater's frame (ActivationOfProjectedProductsPartII §1.2). Its *rate* e(x) = e(d_x)/E(r) and *height* ht(x) = ht(d_x)/Z(r) are those of its packet at r (SimultaneousArithmeticRealization §3.12(b)). Prove: e(x) ≥ 0, ht(x) ≥ 0 and e(x) = ent(x̄)/E(r).

**(b) The null pile.** The *null pile* on (r, a) has the fresh desk on a point (2.24) and the zero signal. Prove: it has tone, its deck is 0 and e = ht = 0.

**(c) Copies of piles.** For a lift u : r → s, the *copy* of a pile x along u is the pile on (s, adjust_s a) whose packet is glue_u applied to the joint packet of #I_u copies of x (2.4(b)). Prove: it has tone; its deck and copy_u(x̄) are each ≤ the other with equal cold ranks; e(copy) = e(x) and ht(copy) ≤ ht(x).

**(d) Rolling theaters.** The theater *rolls* when its kit has traffic (PressureLawsAndTaggedPacketsPartIV §2.2) and e(x) ≤ vol a for every pile x on every (r, a). Prove: the flow of the kit of a rolling theater is good (1.1(f)).

Route.
- (a) Desks have e ≥ 0 and ht ≥ 0 under the flow laws (PressureLawsAndTaggedPackets §1.8), E(r), Z(r) > 0 (SimultaneousArithmeticRealization §2.9), and ent(x̄) = e(d_x) (1.1(c)).
- (b) A constant has every type (ActivationOfProjectedProductsPartII §1.2(b)); the deck of a constant signal is point(0) = 0 (PressureLawsAndTaggedPacketsPartV §1.1(b)); e and ht by 2.24. Under traffic the fresh clause of Grading (PressureLawsAndTaggedPackets §2.3) also gives this desk; 2.24 gives it for every kit.
- (c) Tone by the solo identity of 2.4(c); the decks by 2.4(b) mapped by the additive bijection glue_u (1.1(b)); e by antisymmetry of ent along the two inequalities, 2.3(c) and E(s) = size(u)·E(r); ht by 2.4(b) and Z(s) = size(u)·Z(r).
- (d) Traffic gives Grading (PressureLawsAndTaggedPacketsPartIV §2.3(a)), and 1.1(f)(i).

*Needs:* §§1.1, 1.2, 2.3, 2.4 and 2.24; PressureLawsAndTaggedPackets §1.8; PressureLawsAndTaggedPacketsPartIV §§2.2 and 2.3; PressureLawsAndTaggedPacketsPartV §1.1; ActivationOfProjectedProductsPartII §1.2; SimultaneousArithmeticRealization §2.8; SimultaneousArithmeticRealization §2.9; SimultaneousArithmeticRealization §3.12; SimultaneousArithmeticRealization §3.13.

Locators: OAI26lib Gate/Ord/Pile.lean (Pile, e_eq, nil, nil_pile, nil_e, nil_ht, copy, copy_pile, copy_rank, copy_e, copy_ht, Theater.Rolling).

*Status:* definitions in (a), (b), (d); T1 given the T2 statements of 2.4 and 2.24.

**Checks.**
- *The null pile is copied to the null deck.* The copy of the null pile along any lift has deck equivalent to 0 and rate 0, and the null pile satisfies the cap of (d) on every (r, a) since 0 ≤ vol a.
- *Heights may drop under copying, rates may not.* ht(copy) is ht(⊗x)/Z(s) ≤ size(u)·ht(d_x)/(size(u)·Z(r)) = ht(x), with equality exactly when the merge loses no height; e(copy) = e(x) always, because ent(copy_u x̄) = size(u)·ent(x̄) and E(s) = size(u)·E(r).

### Examples

The lift repeat(r, f) and the common lift of two repeats; the copy of the deck of a fresh packet; the joint packet of a single packet; the null pile and its copies.

### Dependencies

2.3 needs 1.2, SimultaneousArithmeticRealization §2.8, SimultaneousArithmeticRealization §2.9, SimultaneousFeasibilityOfPricesPartII §0.1 and PressureLawsAndTaggedPacketsPartV §1.2. 2.4 needs 1.1, 1.2, PressureLawsAndTaggedPackets §§1.7–1.9 and 2.3, PressureLawsAndTaggedPacketsPartIV §§2.2 and 2.3, ActivationOfProjectedProducts §5.12, ActivationOfProjectedProductsPartII §1.1 and ActivationOfProjectedProductsPartII §1.2. 2.24 needs PressureLawsAndTaggedPacketsPartII §1.3 and PressureLawsAndTaggedPacketsPartIV §2.2. 2.5 needs 1.1, 1.2, 2.3, 2.4, 2.24, PressureLawsAndTaggedPackets §1.8, PressureLawsAndTaggedPacketsPartV §1.1 and the cited sections of SimultaneousArithmeticRealization, ActivationOfProjectedProductsPartII and PressureLawsAndTaggedPacketsPartIV.

## Layer 3: entropy at a foot, the return trip and warm activation problems

Entropy at a foot of a trace, as ActivationOfProjectedProducts defines it, is computed for pairs, fresh seats, independent parts and batches; the activation inequality is turned into a bound on the entropy lost by an output (the return trip); warm problems and the two problems of this part, the hop problem and the problem of a table, are shown to meet its hypotheses at the scales of a dial.

### 3.6 Lessons on entropy at a foot

Let E be a letter environment (ActivationOfProjectedProducts §1.1), τ a trace, A, B exact tests and f, g signals; root sets are written s, t.

**(a) Pairs, independent parts and fresh seats.** f@d + g@d and (f, g)@d are each ≤ the other. Let τ be good for A and f live at A. If g is live at A, then H_τ(A; (f, g)) = p_τ(A⁰ + f@1 + g@1). If start(s) is good for B, roots(τ) ∩ s = ∅ and g is live at B for start(s), then H_(τ+s)(A + B; (f, g)) = H_τ(A; f) + H_(start s)(B; g). For a seat w of a station p, H_(start{root w})(w@0; w) = rate(p), and if root(w) ∉ roots(τ), H_(τ+{root w})(A + w@0; (f, w)) = H_τ(A; f) + rate(p).

**(b) Bounces bound entropy.** If the bounce of (w, f, g, 0, 0, err) holds (SimultaneousFeasibilityOfPricesPartIII §1.3) for a seat w with root(w) ∉ roots(τ), τ is good for A, f is live at A, and g is live at A + w@0 for τ + {root w}, then H_τ(A; f) ≤ H_(τ+{root w})(A + w@0; g) + err.

**(c) Wings.** Put wings(A, s) = A + roots(s, 0), Hw(τ, A, s; f) = H_(τ+s)(wings(A, s); f) and H₀(s; f) = H_(start s)(roots(s, 0); f). Let τ be good for A and roots(τ) ∩ s = ∅. Prove:
- τ + s is good for wings(A, s); signals live at A, and signals live at roots(s, 0) for start(s) (those supported on s, ActivationOfProjectedProducts §1.2), are live at wings(A, s);
- for f of the second kind, Hw(τ, A, s; f) = H₀(s; f), and Hw(τ, A, s; (f′, f)) = H_τ(A; f′) + H₀(s; f) for f′ live at A;
- for s ⊆ t with roots(τ) ∩ t = ∅: Hw(τ, A, t; f) = Hw(τ, A, s; f) for f live at wings(A, s), and H₀(t; f) = H₀(s; f) = Hw(τ, A, t; f) for f live at roots(s, 0);
- for disjoint s and t, f live at roots(s, 0) for start(s) and g live at roots(t, 0) for start(t): H₀(s ∪ t; (f, g)) = H₀(s; f) + H₀(t; g);
- if τ is good for A and for B, each of A, B is known from the other, and f is live at A, then H_τ(A; f) = H_τ(B; f);
- for a batch β of stations x_i (I finite): H₀(roots β; f) = H_(start(roots β))(sym_β@0; f) for f live at roots(roots β, 0), and Hw(τ, A, roots β; f) = H_(τ+roots β)(A + sym_β@0; f) for f live at the wings; sym_β is live at roots(roots β, 0) and H₀(roots β; sym_β) = Σ_i rate(x_i);
- for a seat z of a station y with root(z) ∈ s: z is live at roots(s, 0) and H₀(s; z) = Hw(τ, A, s; z) = rate(y).

**(d) Symmetry and the rebate.** If τ is good for A, then H_τ(A; (f, g)) = H_τ(A; (g, f)) for f, g live at A. If τ is good for f@0 + A and A⁰ = A, then 0 ≤ p_τ(f@(−1) + A) + H_τ(f@0 + A; f).

**(e) Reads of batches and rosters.** For a batch β (I finite) and every real d, roots(roots β, d) and sym_β@d are each ≤ the other; for a roster x of a context, roots(roots x, d) ≤ vec_x@d. These complement ActivationOfProjectedProducts §§5.12 and 5.13.

Route (T1).
- (a) PressureLawsAndTaggedPackets §1.6 for the reads; ActivationOfProjectedProducts §§3.8(e), 4.9(d), 4.11 and 5.13(c).
- (b) The bounce at A⁰ (τ is good for A⁰ + f@0, ActivationOfProjectedProducts §4.11(a)) gives p_τ(A⁰ + f@1) ≤ p_(τ+{root w})(A⁰ + f@0 + w@0 + g@1) + err; f@0, known from A + w@0, is dropped (ActivationOfProjectedProducts §§3.8(a), 3.8(d) and 4.11(d)).
- (c) ActivationOfProjectedProducts §§4.9(c)–(d), 4.11(c)–(d), 5.12 and 5.13, with (e) for batches.
- (d) The swap of a pair; for the rebate, A + f@(−1) and A + f@0 know each other, raising f from depth −1 to 0 costs at most H_τ(f@0 + A; f) (ActivationOfProjectedProducts §4.11(b)), and p_τ(A + f@0) = 0 (ActivationOfProjectedProducts §3.7(c)).
- (e) A seat's symbol is its code's bijection applied to its root's symbol (ActivationOfProjectedProducts §5.12(c)), and vec_x assembles the symbols of the seats (ActivationOfProjectedProducts §5.13); so each read of one of the two tests at depth d is a function of the reads of the other at depth d (PressureLawsAndTaggedPackets §1.6).

Monotonicity and subadditivity of Shannon entropy (EntropyAndSourceCoding §1.1) and its additivity on independent pairs (ProbabilisticAndMetricNumberTheory §5.1a) are the counterparts of (a) and (c), compared only.

*Needs:* ActivationOfProjectedProducts §1.1; ActivationOfProjectedProducts §1.2; ActivationOfProjectedProducts §3.7; ActivationOfProjectedProducts §3.8; ActivationOfProjectedProducts §4.9; ActivationOfProjectedProducts §4.11; ActivationOfProjectedProducts §5.12; ActivationOfProjectedProducts §5.13; SimultaneousFeasibilityOfPricesPartIII §1.3; PressureLawsAndTaggedPackets §1.6.

Locators: OAI26lib Gate/Lesson/Pair.lean (H_pair_eq, H_fresh); Gate/Lesson/Bounce.lean; Gate/Lesson/Wings.lean (H₀_splice, H₀_batch_rate, rebate); for (e), LEX/Deploy.lean (the two comparisons for batches) and LEX/Roster.lean (the comparison for rosters).

*Status:* definitions in (c); T1.

**Checks.**
- *The empty root set.* For s = ∅, wings(A, ∅) = A and τ + ∅ = τ, so Hw(τ, A, ∅; f) = H_τ(A; f); the third bullet of (c) at s = ∅ ⊆ t says that enlarging by fresh roots does not change the entropy of a signal live at A.
- *A seat of a station of rate 0.* For a seat w of the fresh desk on a point (2.24, used by this Check only, not by the statements of 3.6), (a) gives H_(start{root w})(w@0; w) = 0 and H_(τ+{root w})(A + w@0; (f, w)) = H_τ(A; f).

### 3.7 The return trip

Let E be a studio (ActivationOfProjectedProductsPartII §2.6), with units D and Z, satisfying the activation inequality (ActivationOfProjectedProductsPartII §4.15(c)). Let A be an activation problem, R and I finite sets, k ∈ ℕ and a, b, Θ, claim reals with Ready(A, k, a, b, Θ, claim) (ActivationOfProjectedProductsPartII §4.15(b)) and #I·k ≤ Θ. Put val = (1 − (b − a)·2k)·#R·#I·k·claim·D/Z, the left side of the activation inequality at (E, R, I, k, a, b, claim). Let w be a seat of the multiplier pads for (E, A, R) and f an input-typed signal (ActivationOfProjectedProductsPartII §4.16(c)); xCap and yCap are those of ActivationOfProjectedProductsPartII §4.15(a).

**(a) The output bound.** If τ is good for U, f is live at U and root(w) ∉ roots(τ), then

    val ≤ H_(τ+{root w})(U + w@0; output(f, w)) + (2k + 1/a)·(xCap − H_τ(U; f)).

**(b) Safe slacks.** Safe(a, b, m, u, η) means: η ≥ 0 and, for every q ∈ [a, b], 1 + u ≤ (1 + η)(1 − q) + m·q, −(1 + u) ≤ (−1 + η)(1 − q) − m·q and 1 ≤ (1 + η)(1 − q). Prove: under the standing hypotheses of this section, Safe(a, b, m, u, η) gives the bounce of (w, f, output(f, w), m, u, (xCap − val) + 3η·xCap) (SimultaneousFeasibilityOfPricesPartIII §1.3); and Safe(a, b, 0, 0, 2b) holds whenever 0 ≤ a ≤ b ≤ 1/2.

**(c) The return trip.** Under the hypotheses of (a):

    H_τ(U; f) ≤ H_(τ+{root w})(U + w@0; output(f, w)) + (xCap − val) + 6b·xCap.

Route (T1).
- (a) The activation inequality at τ + {root w}, at the foot U + w@0 (ActivationOfProjectedProducts §5.13(c)), with inputs f and w, which are live there (ActivationOfProjectedProducts §§3.8(d) and 4.11(d)) and typed (ActivationOfProjectedProductsPartII §4.16(c)); and H_(τ+{root w})(U + w@0; (f, w)) = H_τ(U; f) + yCap by 3.6(a), the multiplier pads being open at yCap.
- (b) A trampoline (SimultaneousFeasibilityOfPricesPartIII §1.3) with p the input pads (open at xCap), x = f, y = output(f, w), y_z = output(z, w), c = xCap, fee η·xCap and ℓ = xCap − val. Liveness: ActivationOfProjectedProductsPartII §4.16(e). Copy: f + z is input-typed, hence cheap at xCap. Forward: output(f + z, w) ≡ output(f, w) + output(z, w), and the fee rule of ActivationOfProjectedProductsPartII §4.16(e) at (d, c, e) = (1, 1 + u, m). Up and down: the same rule at (1, 1, 0) and at (−1, −1 − u, −m). Activation: (a) on start{root z} at the foot z@0, where H(z@0; z) = xCap (3.6(a)). Then SimultaneousFeasibilityOfPricesPartIII §1.3(b) gives err = ℓ + 3η·xCap. For Safe(a, b, 0, 0, 2b): on [a, b], 2b(1 − q) ≥ 2b(1 − b) ≥ b ≥ q because b ≤ 1/2, so (1 + 2b)(1 − q) ≥ 1, and (−1 + 2b)(1 − q) = −1 + q + 2b(1 − q) ≥ −1 because q ≥ a ≥ 0.
- (c) (b) at (m, u, η) = (0, 0, 2b), which applies because Ready gives 0 < a ≤ b ≤ 1/2, then 3.6(b).

*Needs:* §3.6; ActivationOfProjectedProducts §3.8; ActivationOfProjectedProducts §4.11; ActivationOfProjectedProducts §5.13; ActivationOfProjectedProductsPartII §2.6; ActivationOfProjectedProductsPartII §4.15; ActivationOfProjectedProductsPartII §4.16; SimultaneousFeasibilityOfPricesPartIII §1.3.

Locators: OAI26lib Gate/Drum/Return.lean (forwardH, Safe, return_trip, safe_zero, liftH). M2 counterpart: Lemma 8.63 with Assumption 8.62 (p. 222).

*Status:* definitions in (b); T1.

**Checks.**
- *The bound b ≤ 1/2 is needed.* For b > 1/2 and q = b ∈ [a, b], (1 + 2b)(1 − b) = 1 + b(1 − 2b) < 1, so Safe(a, b, 0, 0, 2b) fails; at b = 1/2 and q = 1/2 it holds with equality, (1 + 1)·(1/2) = 1.
- *The slack is needed.* With η = 0, the third condition reads 1 ≤ 1 − q, which fails for every q > 0; with the second condition, which reads q ≥ 0, Safe(a, b, 0, 0, 0) holds exactly when [a, b] ⊆ {0}, and a ready problem (0 < a ≤ b) needs η > 0.

### 3.8 Warm problems

Let t be a stage and A an activation problem on Axis(d) (ActivationOfProjectedProductsPartII §4.14). Put ask(A, ℓ) = (1 − ℓ)·log 2·Σ_x mass(s_X(x)). A is *warm* at (ℓ, π) when 0 < π ≤ ε, A has range [π/2, 2π], ℓ ≥ 0, and A activates or scalar-activates at (hits, ask(A, ℓ)) (ActivationOfProjectedProductsPartII §4.14).

Prove:
- (a) n ≤ k ≤ H².
- (b) If A is warm at (ℓ, π), then 3πk ≤ s², Ready(A, k, π/2, 2π, hits, ask(A, ℓ)) holds, and for every studio E on Axis(d) and finite R, I, (1 − ℓ − s²)·xCap ≤ val, where xCap is taken at (E, A, R, I, k) and val at (π/2, 2π, ask(A, ℓ)).
- (c) If moreover E satisfies the activation inequality, #I·k ≤ hits, τ is good for U, f and g are live at U with f input-typed and g multiplier-typed, and xCap + yCap − H_τ(U; (f, g)) ≤ L, then (1 − ℓ − s²)·xCap ≤ H_τ(U; output(f, g)) + (2k + 2/π)·L.

Route (T1).
- (a) (F3).
- (b) 3πk ≤ 3ε·H² ≤ 3·s^(10^6)·s^(−2/10^4) ≤ s² by (F1)–(F3). Ready: 0 < π/2 ≤ 2π ≤ 2ε ≤ 1/2, (2π − π/2)·2k = 3πk ≤ 1 and k > 0. val = (1 − μ)(1 − ℓ)·xCap with μ = 3πk ∈ [0, s²], and 1 − ℓ − s² ≤ (1 − μ)(1 − ℓ) = 1 − ℓ − μ + μℓ since μ ≤ s² and μℓ ≥ 0; multiply by xCap ≥ 0.
- (c) (b), the activation inequality, whose factor at a = π/2 is 2k + 2/π ≥ 0.

*Needs:* ActivationOfProjectedProducts §3.7; ActivationOfProjectedProducts §3.8; ActivationOfProjectedProducts §4.11; ActivationOfProjectedProductsPartII §2.6; ActivationOfProjectedProductsPartII §4.14; ActivationOfProjectedProductsPartII §4.15; ActivationOfProjectedProductsPartII §4.16; SimultaneousArithmeticRealization §1.1; SimultaneousArithmeticRealization §2.7; SimultaneousArithmeticRealization §2.8.

Locators: OAI26lib Gate/Cert/Common.lean (Warm, value, bound).

*Status:* definitions; T1.

**Checks.**
- *The equality case.* At ℓ = 0 and μ = 3πk = s², val = (1 − s²)·xCap, which is the bound of (b) with equality; at ℓ = 1, ask(A, 1) = 0 and the bound of (b) reads −s²·xCap ≤ 0.
- *The factor of (c).* The activation inequality has the factor 2k + 1/a; at the lower end a = π/2 of the range this is 2k + 2/π, which is the constant of (c) (not 2k + π/2).

### 3.9 The hop problem, warm tables and the table fee

Let t be a stage, r a shard and a a shape on g(r). The wires W(a), the sites air(ξ), the map see_a, the capacities cap(r, ·) and the cores core(ξ) are those of the Notation of the Conventions, and the centres cen, the widths span, the vectors hop and the sites trimSite, fuelSite and burner are those of SimultaneousArithmeticRealization §2.11; the predecessor of a row i is i − 1 modulo 2N.

**(a) The mixed point.** For a row i, a colour c, u ∈ trimSite(i − 1, c) and y ∈ fuelSite(i), the point (1 − v)u + vy is interior to site(i, c).

**(b) The hop problem.** Put prevWire(ℓ, i, z) = (ℓ, i − 1, z). The *hop problem* Hop(a) has X = Z = W(a), Y = RowLabel(r), s_X = s_Z = air, s_Y(ℓ, i) = fuelSite(i), and edge(x, y, z) exactly when x = prevWire(z) and y is the row label of z. Prove: its range is [(1 − s^10)v, (1 + s^10)v]; if vol a ≤ H², the scalar certificate (ActivationOfProjectedProductsPartII §4.14(b)) with q = s^10, its δ equal to v, index set W(a), x = prevWire, y = the row label, z = id and K_ξ = core(prevWire ξ) is valid at hits, so Hop(a) scalar-activates at (hits, (1 − s²)·log 2·Σ_ξ mass(air ξ)), and Hop(a) is warm at (s², v).

**(c) The problem of a table.** For a table 𝒯 (SimultaneousArithmeticRealization §1.2(a)), fire(𝒯) is its activation problem (SimultaneousArithmeticRealization §1.2(e)) with repeats D × rows and offset h(d, i) = offset(i). Prove: if 𝒯 is Ready at tolerance L ≥ 0, then fire(𝒯) is warm at (L, δ).

**(d) The repeat set and the table fee.** Bis = {0, …, ⌈s^(−4)⌉ − 1}. Prove: s^(−4) ≤ #Bis ≤ 2s^(−4) and #Bis·k ≤ hits; vol S(r) ≤ G²; and if (1 − L − s²)·#Bis·vol S(r) ≤ #Bis·ρ + (2k + 2/δ)·H·leak, then vol S(r) ≤ ρ + L·vol S(r) + s.

**(e) Capacities.** xCap(space r, Hop(a), point, point, k) = vol a and xCap(space r, fire(𝒯), r, Bis, k) = #Bis·vol S(r).

Route (T1).
- (a) site(i, c) and trimSite(i − 1, c) are the boxes of centres cen(i, c) = cen(i − 1, c) + hop(i) and cen(i − 1, c) and widths span(c) and (1 − s^5)·span(c) (SimultaneousArithmeticRealization §2.11(a)); fuelSite(i) has centre hop(i)/v and half-width ε·s^100/(2v). Coordinatewise, (1 − v)u + vy − cen(i, c) = (u − cen(i − 1, c)) + (vy − hop(i)) − vu, with |u − cen(i − 1, c)| ≤ (1 − s^5)·span/2, |vy − hop(i)| ≤ ε·s^100/2 < s^5·span/10 (span ≥ ε), and |vu| ≤ 10M·ε² ≤ s^5·span/10 (|u| ≤ 2M + 1 ≤ 10M and 100εM ≤ s^5, (F1), (F4)). So the distance to the centre is at most (1 − s^5)·span/2 + s^5·span/5 < span/2.
- (b) Range: |q_∗/v − 1| ≤ s^40 ≤ s^10 on the edges of the hop (SimultaneousArithmeticRealization §2.11(d)). Validity: 0 < v ≤ s^10 ≤ 10^(−6); edges, diagonal and subsets by construction; mixing by (a); load: the sets K_ξ of the wires ξ of one row label have total mass at most Σ_z mass(site(i − 1, cell z)) ≤ 2μ(a) = 2·vol(a)·W/width with W ≤ ε·mass(fuelSite i) (SimultaneousArithmeticRealization §§2.10(c) and 2.11(f)), so s^(−8)·2μ(a) ≤ 2s^(−8)·H²·ε·mass(fuelSite i) ≤ s^10·mass(fuelSite i)/v because 2H²ε³ ≤ s^18. Claim: 1 − s² ≤ (1 − 10^4·s^10)(1 − s³) since s³ + 10^4·s^10 ≤ s²; (1 − s³)·mass(site) ≤ mass(trimSite) (SimultaneousArithmeticRealization §2.11(a)); prevWire is a bijection. Warm: 0 < v ≤ ε, (1 − s^10)v ≥ v/2 and (1 + s^10)v ≤ 2v.
- (c) 0 < δ ≤ ε; the shares of a table lie in [(1 − s^8)δ, (1 + s^8)δ] ⊆ [δ/2, 2δ] (SimultaneousArithmeticRealization §1.6(g); |offset| ≤ 1 by SimultaneousArithmeticRealization §2.11(a)); Ready's activation at h = offset with count hits ≥ 1, and #(D × rows)·hits ≤ s^(−1)·2N·s^(−8) ≤ s^(−10) (#D ≤ 1/s by SimultaneousArithmeticRealization §2.8 and 2N ≤ 1/s), its claim being ask(fire 𝒯, L).
- (d) ⌈x⌉ < x + 1 ≤ 2x for x ≥ 1 (Mathlib `Nat.ceil_lt_add_one`, `Nat.le_ceil`); 2s^(−4)·H² ≤ s^(−8); ratio and width are at most G. Then s²·vol S(r) ≤ s²G² ≤ s/2, and (2k + 2/δ)·H·leak = 2kH²δ + 2H² ≤ s^(−3)/2 ≤ #Bis·s/2 by (F1)–(F3); add, and divide by #Bis.
- (e) n/Z(r) = 1/E(r) and (Σ_ξ mass(air ξ))·k·log 2 = E(r)·vol a (SimultaneousArithmeticRealization §§2.9 and 2.10(c)); the bijection r × X(fire 𝒯) ≅ W(S r), (ℓ, (x, (d, i))) ↦ ((ℓ, i), (x, d)), carries s_X to air.

*Needs:* §3.8; ActivationOfProjectedProductsPartII §4.14; ActivationOfProjectedProductsPartII §4.15; SimultaneousArithmeticRealization §1.2; SimultaneousArithmeticRealization §1.6; SimultaneousArithmeticRealization §2.8; SimultaneousArithmeticRealization §2.9; SimultaneousArithmeticRealization §2.10; SimultaneousArithmeticRealization §2.11; Mathlib `Nat.ceil`, `Nat.ceil_lt_add_one`, `Nat.le_ceil`.

Locators: OAI26lib Gate/Hop/Cert.lean (inner_mix, hopAct, hop_cert, hop_activates); Gate/Cert/Use.lean (warmHop, warmGate, billGate, xCapGate). M2 counterpart: Definition 8.61 with Assumption 8.62 (p. 222), whose load condition stands for the smallness of A/M in the manuscript's bound hA(1 − A/M).

*Status:* definitions in (b)–(d); T1.

**Checks.**
- *The ceiling.* When 1/s is an integer, for instance s = 10^(−m), Bis has exactly s^(−4) elements, the lower bound of (d); when s^(−4) is not an integer, #Bis = ⌊s^(−4)⌋ + 1 < s^(−4) + 1 ≤ 2s^(−4).
- *The empty shape.* For a shape a with no slots, W(a) is empty, vol a = 0 and (e) gives xCap(space r, Hop(a), point, point, k) = 0, the empty sum.
- *Direction of the mix.* The weight v sits on the fuel point: with the weight 1 − v on y instead, the point would lie near hop(i)/v, whose coordinate at H has size at least 1.9/(ε·s^100), while site(i, c) lies within 2M + 1 of the origin; the distance exceeds 1/(ε·s^100).

### Examples

The hop problem of the register S(r) (warm at (s², v)); the problem fire(𝒯) of a Ready table (warm at (L, δ)); a seat of the fresh desk on a point, which adds nothing to the entropy at a foot.

### Dependencies

3.6 needs ActivationOfProjectedProducts §1.1, ActivationOfProjectedProducts §1.2, ActivationOfProjectedProducts §3.7, ActivationOfProjectedProducts §3.8, ActivationOfProjectedProducts §4.9, ActivationOfProjectedProducts §4.11, ActivationOfProjectedProducts §5.12, ActivationOfProjectedProducts §5.13, SimultaneousFeasibilityOfPricesPartIII §1.3 and PressureLawsAndTaggedPackets §1.6. 3.7 needs 3.6, ActivationOfProjectedProducts §3.8, ActivationOfProjectedProducts §4.11, ActivationOfProjectedProducts §5.13, ActivationOfProjectedProductsPartII §2.6, ActivationOfProjectedProductsPartII §4.15, ActivationOfProjectedProductsPartII §4.16 and SimultaneousFeasibilityOfPricesPartIII §1.3. 3.8 needs ActivationOfProjectedProducts §3.7, ActivationOfProjectedProducts §3.8, ActivationOfProjectedProducts §4.11, ActivationOfProjectedProductsPartII §2.6, ActivationOfProjectedProductsPartII §4.14, ActivationOfProjectedProductsPartII §4.15, ActivationOfProjectedProductsPartII §4.16, SimultaneousArithmeticRealization §1.1, SimultaneousArithmeticRealization §2.7 and SimultaneousArithmeticRealization §2.8. 3.9 needs 3.8, ActivationOfProjectedProductsPartII §4.14, ActivationOfProjectedProductsPartII §4.15, SimultaneousArithmeticRealization §1.2, SimultaneousArithmeticRealization §1.6, SimultaneousArithmeticRealization §2.8, SimultaneousArithmeticRealization §2.9, SimultaneousArithmeticRealization §2.10 and SimultaneousArithmeticRealization §2.11.

## Layer 4: the translator

Signals with values in the labels of a shape are read wire by wire; the tuned ones are those whose wire coordinates have the types of their sites. The translator moves the coordinate of each wire one row forward through a beam against one fuel bit; it shifts reading depths at a small fee, keeps entropy up to 2·vol(a)/N under the activation inequality, and with full-rate sources forms a machine.

### 4.10 Wire coefficients and tuned signals

**(a) Wire coefficients.** Let a, b be shapes on a grid and e ∈ Hom(a, b) (SimultaneousFeasibilityOfPricesPartII §0.1). basis(x) is the signal with coordinate 1 at the slot x and 0 elsewhere, so that σ = Σ_x coord(σ)(x)·basis(x). Put cf_e(z, x) = coord_b(e(basis x))(z). Prove: cf_e(z, x) = 0 unless cell x = cell z, and coord_b(eσ)(z) = Σ_(x : cell x = cell z) cf_e(z, x)·coord_a(σ)(x).

**(b) Ears and tuned signals.** For a shape a on g(r), f : Ω_r → Label(a) and a wire ξ, the *ear* ear_ξ(f) is the ξ-coordinate of see_a ∘ f. f is *tuned* when every ear_ξ(f) is typed on air(ξ) (ActivationOfProjectedProductsPartII §2.6(b)). Prove:
- f is live (held at d in a realm) exactly when all its ears are; ears are additive; f ≡ g exactly when ear_ξ(f) ≡ ear_ξ(g) for all ξ; ear_ξ(e ∘ f) = Σ_(z : cell z = cell ξ) cf_e(ξ₂, z)·ear_((ξ₁, z))(f) for e ∈ Hom(a, b), where ξ = (ξ₁, ξ₂) splits into its row label and slot;
- if each ear_ξ(f) is cheap at cap(r, air ξ), then f is cheap at vol a; a signal Ω_r → R typed on K is cheap at cap(r, K);
- tuned signals contain 0 and are closed under +, −, pointwise homomorphisms, finite indexed products and products of shapes, and permutations of roots; their ears are colorful; they are cheap at vol a.

Route (T1).
- (a) The coordinate bijection of SimultaneousFeasibilityOfPricesPartII §0.1(a). Vanishing: with r the indicator of the colours other than cell z, r·basis(x) = basis(x) when cell x ≠ cell z, and e is linear over the coefficients of the grid.
- (b) see_a is an additive bijection; ActivationOfProjectedProducts §3.8(d) and ActivationOfProjectedProductsPartII §2.8 for the realm rules; cheapness by ActivationOfProjectedProductsPartII §4.16(a) (injective maps and tuples) with Σ_ξ cap(r, air ξ) = vol a, and log #R and n/Z(r) = 1/E(r) for typed signals; closure by ActivationOfProjectedProductsPartII §2.6(b) with (a), since air((ξ₁, z)) = air(ξ) when cell z = cell ξ₂.

*Needs:* SimultaneousFeasibilityOfPricesPartII §0.1; ActivationOfProjectedProducts §3.8; ActivationOfProjectedProducts §5.12; ActivationOfProjectedProductsPartII §2.6; ActivationOfProjectedProductsPartII §2.8; ActivationOfProjectedProductsPartII §4.16; SimultaneousArithmeticRealization §2.8; SimultaneousArithmeticRealization §2.9; SimultaneousArithmeticRealization §2.10.

Locators: OAI26lib Gate/Move/Slot.lean (cf, cf_fiber); Gate/Move/Tune.lean (Tune, ear_map, cheap_register).

*Status:* definitions; T1.

**Checks.**
- *The identity homomorphism.* cf_id(z, x) = 1 if z = x and 0 otherwise, and the formula of (a) returns coord_a(σ)(z).
- *Homomorphisms keep colours.* A map of labels that moves a coordinate from a slot of one colour to a slot of another colour is not in Hom(a, b): its coefficient at (z, x) with cell x ≠ cell z is nonzero, against (a).
- *Constants are tuned.* A constant signal has every type (ActivationOfProjectedProductsPartII §1.2(b)), so every constant f is tuned and live at every foot.

### 4.11 The translator

**(a) The refinery.** The *refinery* is the multiplier pad station of Hop(S r) with R a point (ActivationOfProjectedProductsPartII §4.16(c)): one bit for each row label, the bit of (ℓ, i) typed on fuelSite(i); its height is 0. A *motor* is a seat w of the refinery, and gas_w(ℓ, i) is the bit of (ℓ, i) of the signal of w.

**(b) The translator.** For a shape a, T_w(f) is the signal with ear_ξ(T_w f) = 0 for ξ in row 0 and ear_ξ(T_w f) = beam_(air ξ)(ear_(prevWire ξ)(f), gas_w(row label of ξ)) otherwise (ActivationOfProjectedProductsPartII §4.16(d)). Prove, for tuned f and g: T_w f is tuned, and live at U when f and w are; T_w(f + g) ≡ T_w f + T_w g; T_w(e ∘ f) ≡ e ∘ T_w f for e ∈ Hom(a, b); T_(π·w)(f ∘ π) = (T_w f) ∘ π for every permutation π of roots.

**(c) Shifts of depth.** strokes = [(1 − s^10)v, (1 + s^10)v]. Prove, for tuned f:
- if c ≤ d(1 − q) + e·q for every q ∈ strokes and a realm holds f at d and w at e, it holds T_w f at c; so f@d + w@e ⇝ (T_w f)@c in every trace;
- for q ∈ strokes: v ≤ 2q ≤ 4v, |q/v − 1| ≤ s^10, and for all reals d, b, d + b ≤ (d + (|d| + |b|)·s^8)(1 − q) + (b/v)·q;
- hence, in every trace and for all reals d, b, f@d + w@(b/v) ⇝_c (T_w f)@(d + b) with c = (|d| + |b|)·s^8·vol a; in particular f@1 + w@0 ⇝_(s^8·vol a) (T_w f)@1.

Route (T1).
- (a) ActivationOfProjectedProductsPartII §4.16(c).
- (b) Beams ear by ear (ActivationOfProjectedProductsPartII §4.16(d) and 4.10(b)); linearity: beams are additive and ℤ/2^k-homogeneous up to ≡, with the formula of 4.10(b) for ear_ξ(e ∘ f) and air((ξ₁, z)) = air(ξ); permutations by ActivationOfProjectedProductsPartII §3.13(d).
- (c) ActivationOfProjectedProductsPartII §4.16(d) at each ear off row 0, q_∗ of an edge of Hop(a) lying in strokes (3.9(b)), then ActivationOfProjectedProductsPartII §2.9. Arithmetic: q ≥ (1 − s^10)v ≥ v/2 > 0 and q ≤ (1 + s^10)v ≤ 2v; dq ≤ |d|q ≤ |d|s^8(1 − q) as q ≤ 2ε² ≤ s^8/2 ≤ s^8(1 − q); b(1 − q/v) ≤ |b|s^10 ≤ |b|s^8(1 − q); add. Fee: with d′ = d + (|d| + |b|)s^8 ≥ d, the free step from f@d′ + w@(b/v) to (T_w f)@(d + b), and f@d ⇝_((d′ − d)·vol a) f@d′ because f is cheap at vol a (4.10(b)).

*Needs:* §§3.9 and 4.10; ActivationOfProjectedProducts §3.8; ActivationOfProjectedProducts §5.12; ActivationOfProjectedProductsPartII §2.9; ActivationOfProjectedProductsPartII §3.13; ActivationOfProjectedProductsPartII §4.16.

Locators: OAI26lib Gate/Move/Pass.lean (refinery, pass, pass_map); Gate/Move/Thrust.lean (strokes, thrust, stroke_eq, pass_fee). M2 counterpart: Definitions 8.55–8.56 (p. 220) and Theorem 8.64 (1)–(2) (p. 223), with the differences listed in the comparison below.

*Status:* definitions in (a)–(c); T1.

**Checks.**
- *The delay is 1/v.* At q = v, d = 0 and b = 1 the inequality of (c) reads 1 ≤ s^8(1 − v) + (1/v)·v = 1 + s^8(1 − v): raising the motor's depth by 1/v raises the output's depth by 1. With the motor read at depth b·v instead, the right side would be s^8(1 − v) + v², far below 1.
- *No shift, no fee.* At d = b = 0 the fee is 0 and the step f@0 + w@0 ⇝ (T_w f)@0 is free, as the first bullet of (c) gives at c = d = e = 0.

### 4.12 Full-rate sources; the translator keeps entropy

**(a) Springs.** Renaming a station x on B along a bijection e : A ≅ B gives a station on A, open at κ when x is (rate and height are kept), on which f ∘ e has type K when f has type K on x. spring(a) is the renaming along see_a of the product over the wires ξ of the fresh sector stations on air(ξ) with alphabet R (PressureLawsAndTaggedPacketsPartIV §5.11). Prove: spring(a) is open at vol a, its ξ-coordinate has type air(ξ), and its seats are tuned.

**(b) The translator keeps entropy.** Let space(r) satisfy the activation inequality, w be a motor, f tuned and live at U, τ good for U, root(w) ∉ roots(τ), and vol a ≤ H². The *looped translator* T°_w f is defined as T_w f with row 0 included and fed by row 2N − 1. Prove:

    H_τ(U; f) ≤ H_(τ+{root w})(U + w@0; T°_w f) + vol(a)/N;

for every trace σ good for U′ with f and w live at U′, H_σ(U′; T°_w f) ≤ H_σ(U′; T_w f) + vol(a)/N; hence

    H_τ(U; f) ≤ H_(τ+{root w})(U + w@0; T_w f) + 2·vol(a)/N.

Route.
- (a) T2 for the renaming: isomorphic reels keep slope and height (ActivationOfProjectedProducts §5.12(c)) and types (ActivationOfProjectedProductsPartII §1.2(c)). T1 for the rest: fresh sector stations on K with alphabet R are open at mass(K)·log #R·n/Z(r) = cap(r, K) (ActivationOfProjectedProductsPartII §4.16(c)), finite products add (same clause), types by ActivationOfProjectedProductsPartII §2.6(b), and Σ_ξ cap(r, air ξ) = vol a.
- (b) T1. T°_w f = output(Hop(a), f′, w) with f′(point, point, ξ) = ear_ξ(f), and f is a function of f′. Apply 3.7(c) to Hop(a), whose multiplier pads are the refinery for every a and which is warm at (s², v) (3.9(b), with k ≤ H² ≤ s^(−8) = hits): the cost is (xCap − val) + 12v·xCap ≤ (2s² + 12ε²)·vol a ≤ vol(a)/N, since xCap = vol a (3.9(e)), val ≥ (1 − 2s²)·vol a (3.8(b)) and 14s² ≤ s^(1/10^4) ≤ 1/N. Second: the tail (T°_w f on row 0, 0 elsewhere) is live and cheap at the row-0 sum of cap(r, air ξ), at most vol(a)/N (4.10(b), SimultaneousArithmeticRealization §2.10(d)), and T°_w f is a function of the pair (T_w f, tail) (ActivationOfProjectedProducts §4.11(c), ActivationOfProjectedProductsPartII §4.16(a)). Third: the first two, the second at τ + {root w} and U + w@0.

*Needs:* §§3.7, 3.8, 3.9, 4.10 and 4.11; ActivationOfProjectedProducts §4.11; ActivationOfProjectedProducts §5.12; ActivationOfProjectedProducts §5.13; ActivationOfProjectedProductsPartII §1.2; ActivationOfProjectedProductsPartII §2.6; ActivationOfProjectedProductsPartII §4.15; ActivationOfProjectedProductsPartII §4.16; PressureLawsAndTaggedPacketsPartIV §5.11; SimultaneousArithmeticRealization §2.10; SimultaneousArithmeticRealization §2.11.

Locators: OAI26lib Gate/Move/Virgin.lean (spring, spring_open); Gate/Move/Free.lean (loop, loop_high, loop_fee, pass_high). M2 counterpart: Theorem 8.64 (3) with Lemma 8.63 (pp. 222–223) and Section 8.7.5 (p. 224).

*Status:* (a) T2 for the renaming, otherwise T1; (b) T1.

**Checks.**
- *The constant of (b).* With s ≤ 10^(−6), 14s² ≤ s^(1/10^4) because s^(2 − 10^(−4)) ≤ 10^(−11.9) < 1/14, and N ≤ H ≤ s^(−1/10^4) by (F2); so the activation step costs at most vol(a)/N, and the row-0 tail another vol(a)/N.
- *The empty shape.* For the shape a with no slots, vol a = 0 and spring(a) is the empty product, open at 0 = vol a; Label(a) is the zero group, so f, T_w f and T°_w f are the zero signal and the fees of (b) are 0.

### 4.13 The translation machine

machine(t, r) is the machine on g(r) for lab(r) (SimultaneousFeasibilityOfPricesPartIII §2.4) with Typed = tuned, dummy(a) = spring(a), the refinery as fuel, delay 1/v and the translator T. Prove:
- (a) it works;
- (b) Forward(a, dust) when vol a ≤ H;
- (c) if space(r) satisfies the activation inequality, Active(a, fee(vol a)) when vol a ≤ H;
- (d) Forward(a, s^8·vol a) for every shape a on g(r); and if space(r) satisfies the activation inequality, Active(a, 2·vol(a)/N) for every shape a with vol a ≤ H².

Route (T1).
- (a) Clauses (1), (2): 4.10(b); (3): tuned signals are cheap at vol a; (4)–(6): 4.12(a); (7): 4.11(a); (8)–(10): 4.11(b); (11): T(e ∘ x) − e ∘ T(x) is transparent (4.11(b)), so it is held at every depth and appended for free (ActivationOfProjectedProductsPartII §2.9).
- (d), first claim: 4.11(c) as it stands is Forward at delay 1/v with c = s^8·vol a. Second claim: for seats w of the refinery and z of spring(a) with distinct roots, 4.12(b) on start{root z} at the foot z@0, where H(z@0; z) = vol a (3.6(a), 4.12(a)), gives vol a ≤ H_(start{root w, root z})(z + w; T_w z) + 2·vol(a)/N; it needs only vol a ≤ H².
- (b), (c) from (d): Forward and Active are monotone in the fee; s^8·vol a ≤ s^8·H ≤ 1/H = dust when vol a ≤ H (s^8·H² ≤ 1 by (F2)); 2·vol(a)/N ≤ vol(a)/G^64 ≤ fee(vol a) because 2G^64 ≤ N; and vol a ≤ H ≤ H².

SimultaneousFeasibilityOfPricesPartIII §4.13(f) states the reverse estimate for every working machine: for a shape α with Forward(α, φ), φ ≥ 0, and Active(α, ψ), the trampoline of SimultaneousFeasibilityOfPricesPartIII §1.3 with ℓ = ψ and ε = 2φ has a bounce with the error ℓ + 3ε = ψ + 6φ. For machine(t, r), which works by (a), the fees of (d) (the forward fee (|d| + |b|)·s^8·vol a at |d|, |b| ≤ 1, and the activation loss 2·vol(a)/N) give φ = s^8·vol a and ψ = 2·vol(a)/N. So, when space(r) satisfies the activation inequality and vol a ≤ H², that section gives H_τ(U; f) ≤ H_(τ+{root w})(U + w@0; T_w f) + 2·vol(a)/N + 6·s^8·vol a for every motor w, f tuned and live at U, τ good for U and root(w) ∉ roots(τ). For the translator alone, 4.12(b) already gives the smaller loss 2·vol(a)/N.

*Needs:* §§3.6, 4.10, 4.11 and 4.12; SimultaneousFeasibilityOfPricesPartII §0.5; SimultaneousFeasibilityOfPricesPartIII §2.4; ActivationOfProjectedProductsPartII §2.9.

Locators: OAI26lib Gate/Move/Machine.lean (machine, works, forward, active); for (d), Gate/Move/Thrust.lean (pass_fee) and Gate/Move/Free.lean (pass_high). M2 counterpart: Theorem 8.64 (pp. 223–224).

*Status:* definitions; T1; (d) is the step of the library's proofs of forward and active before their fees are enlarged (Gate/Move/Thrust.lean, pass_fee; Gate/Move/Free.lean, pass_high), with no declaration of its own.

**Checks.**
- *The fees of (d) are below those of (b) and (c).* For vol a ≤ H, s^8·vol a ≤ s^8·H ≤ dust because s^8·H² ≤ s^(8 − 2/10^4) ≤ 1; and 2·vol(a)/N ≤ vol(a)/G^64 because N ≥ G^10000 ≥ 2G^64. For the empty shape both fees are 0, while dust > 0.
- *Clause (11) holds up to ≡ only.* Ear by ear, T_w(e ∘ f) is a beam of a combination of coordinates and e ∘ T_w f the same combination of beams; they agree up to a transparent signal (4.11(b)), not as signals, and clause (11) asks only that their difference be appended at fee 0, which transparency gives (ActivationOfProjectedProductsPartII §2.9).

### Examples

The translator on the register S(r); the looped translator; the spring of the empty shape; machine(t, r) with its fees s^8·vol a and 2·vol(a)/N.

### Dependencies

4.10 needs SimultaneousFeasibilityOfPricesPartII §0.1, ActivationOfProjectedProducts §3.8, ActivationOfProjectedProducts §5.12, ActivationOfProjectedProductsPartII §2.6, ActivationOfProjectedProductsPartII §2.8, ActivationOfProjectedProductsPartII §4.16, SimultaneousArithmeticRealization §2.8, SimultaneousArithmeticRealization §2.9 and SimultaneousArithmeticRealization §2.10. 4.11 needs 3.9, 4.10, ActivationOfProjectedProducts §3.8, ActivationOfProjectedProducts §5.12, ActivationOfProjectedProductsPartII §2.9, ActivationOfProjectedProductsPartII §3.13 and ActivationOfProjectedProductsPartII §4.16. 4.12 needs 3.7–3.9, 4.10, 4.11, PressureLawsAndTaggedPacketsPartIV §5.11 and the cited sections of ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII and SimultaneousArithmeticRealization. 4.13 needs 3.6, 4.10–4.12, SimultaneousFeasibilityOfPricesPartII §0.5, SimultaneousFeasibilityOfPricesPartIII §2.4 and ActivationOfProjectedProductsPartII §2.9.

## Layer 5: the table operator

A table applies, at each row, a signed combination of beams of the coordinates of a note against shared mic bits. This layer defines the operator, proves its depth shift and its algebra (sums, lanes, slots, missing paths) up to ≡, and bounds the volume of the register through the activation inequality for many tables at once (the festival).

### 5.14 The table operator

A table is 𝒯 : slots × slots × labels → ℤ (SimultaneousArithmeticRealization §1.2(a)), with entries 𝒯(z, x, y) for a target slot z, a source slot x and a brick label y.

**(a) The pump.** The *pump* is the multiplier pad station of fire(0) with shard repeats r: one bit for each shard element ℓ and label y, typed on burner(y); its height is 0. A *mic* is a seat w of the pump, and mic_w(i, y) is the bit of (ℓ, y) for a row label i = (ℓ, row), the same for all rows and lanes.

**(b) Notes and the operator.** A *note* is f : Ω_r → Label(S r), whose wires are (i, z, κ) with κ ∈ D; hall(i, z) = site(row i, colour z). The table operator is defined by

    ear_((i, z, κ))(O_(w,𝒯) f) = Σ_y Σ_x 𝒯(z, x, y)·beam_(hall(i, z))(ear_((i, x, κ)) f, mic_w(i, y)).

Prove, for tuned f: O_(w,𝒯) f is tuned, live at U′ when f and w are, and O_(π·w)(f ∘ π) = (O_w f) ∘ π for every permutation π of roots.

**(c) Shifts of depth.** Let 𝒯 be a signed cell table (SimultaneousArithmeticRealization §1.2(a)) and f tuned. Prove: if c ≤ d(1 − q) + e·q for every q ∈ [0, 2δ] and a realm holds f at d and w at e, it holds O f at c; in every trace and for all reals d, e, f@d + w@e ⇝_(|d − e|·leak) (O f)@d; and leak ≤ s^5.

Route (T1).
- (a) ActivationOfProjectedProductsPartII §4.16(c).
- (b) ActivationOfProjectedProductsPartII §§2.6(b), 3.13(d) and 4.16.
- (c) For a nonzero entry the shares lie in [(1 − s^8)δ, (1 + s^8)δ] ⊆ [0, 2δ] (SimultaneousArithmeticRealization §1.6(g)); then ActivationOfProjectedProductsPartII §4.16(d). Fee: c = d − 2δ·|d − e| satisfies c ≤ d − q(d − e) on [0, 2δ]; O f is cheap at vol S(r) ≤ G² (4.10(b), 3.9(d)), so (O f)@c ⇝_((d − c)·vol S) (O f)@d, and 2δ·|d − e|·vol S ≤ |d − e|·H·δ because 2G² ≤ H; finally leak = H·ε·s^20 ≤ s^(−1/10^4)·s^(10^6 + 20) ≤ s^5.

*Needs:* §§3.9 and 4.10; ActivationOfProjectedProducts §5.12; ActivationOfProjectedProductsPartII §2.6; ActivationOfProjectedProductsPartII §2.9; ActivationOfProjectedProductsPartII §3.13; ActivationOfProjectedProductsPartII §4.16; SimultaneousArithmeticRealization §1.2; SimultaneousArithmeticRealization §1.6; SimultaneousArithmeticRealization §2.8; SimultaneousArithmeticRealization §2.11.

Locators: OAI26lib Gate/Wave/Basic.lean (pump, wave, wave_thrust, wave_fee). M2 counterpart: Definitions 9.29–9.30 (p. 262), with entries in {−1, 0, 1} and bits shared by rows and lanes.

*Status:* definitions in (a), (b); T1.

**Checks.**
- *Equal depths cost nothing.* At d = e the fee |d − e|·leak is 0: f@d + w@d ⇝ (O f)@d, since c = d satisfies c ≤ d(1 − q) + d·q for every q.
- *The zero table.* For 𝒯 = 0 every ear of O_(w,0) f is the empty sum, so O_(w,0) f = 0.

### 5.15 Routed triple products

Let E be a studio, x : Ω_E → ℤ/2^n typed on K, y, z : Ω_E → ℤ/2 typed on L and M, and J a sector with M ∩ J = ∅. Call (p, q, ρ) a *triple* when p ∈ cone K, q ∈ cone L, ρ ∈ cone M, p + q + ρ ∈ cone J and (p + q + ρ)_∗ = 1.

**(a)** If p + q ∈ cone V for every triple, then beam_J(beam_V(x, y), z) ≡ beam_J(x·ȳ, z).

**(b)** Let V_i be finitely many sectors and c, w_i integers with w_i ∈ {0, c}, such that V_i and V_j are interior-disjoint when i ≠ j and w_i, w_j ≠ 0, and, if c ≠ 0, every triple has p + q ∈ cone V_i for some i with w_i ≠ 0. Then Σ_i w_i·beam_J(beam_(V_i)(x, y), z) ≡ c·beam_J(x·ȳ, z).

**(c) Recalled.** For colorful x, y and a ∈ ℤ, the facts proj_J(a·x) ≡ a·proj_J(x) and proj_J(Σ_i x_i) ≡ Σ_i proj_J(x_i) are ActivationOfProjectedProductsPartII §3.12(d); beam_J(a·x, y) ≡ a·beam_J(x, y) is ActivationOfProjectedProductsPartII §4.16(d); proj_J(beam_K(x, y)) ≡ beam_J(x, y) for J ⊆ K is ActivationOfProjectedProductsPartII §3.13(c) (nested projections, at x·ȳ). 5.16 and 6.20 use them in this form.

Route (T1). The triple crossing (ActivationOfProjectedProductsPartII §3.13(c)) for the family of the V_i with w_i ≠ 0, which is apart (one sector in (a)); multiply by c; the case c = 0 is the empty sum.

*Needs:* ActivationOfProjectedProductsPartII §2.6; ActivationOfProjectedProductsPartII §2.8; ActivationOfProjectedProductsPartII §3.12; ActivationOfProjectedProductsPartII §3.13; ActivationOfProjectedProductsPartII §4.16.

Locators: OAI26lib Gate/Wave/Algebra.lean (mirror_trip, routed_trip).

*Status:* T1.

**Checks.**
- *Interior-disjointness is needed.* With V_1 = V_2 = V covering every triple and w_1 = w_2 = c = 1, the left side of (b) is 2·beam_J(x·ȳ, z) by (a), which differs from c·beam_J(x·ȳ, z) whenever beam_J(x·ȳ, z) ≢ 0; the two equal sectors are not interior-disjoint, and (b) excludes them.
- *(a) is (b) for one sector.* (b) with one sector V_1 = V and w_1 = c = 1 is (a).

### 5.16 Sums, lanes, slots and missing paths

Let w be a mic and f, g tuned notes.

**(a) Sums and chimes.** O_(𝒯+𝒯′) f = O_𝒯 f + O_(𝒯′) f; O(f − g) ≡ O f − O g; O 0 ≡ 0. Put chime(f, i, J, κ, y, x) = beam_J(ear_((i, x, κ)) f, mic(i, y)), which is colorful. For J ⊆ hall(i, z), proj_J(ear_((i, z, κ))(O_𝒯 f)) ≡ Σ_y Σ_x 𝒯(z, x, y)·chime(f, i, J, κ, y, x); for colorful β and every J, beam_J(ear_((i, z, κ))(O_𝒯 f), β) ≡ Σ_y Σ_x 𝒯(z, x, y)·beam_J(chime(f, i, hall(i, z), κ, y, x), β). dais(i, z) = trimSite(row i, colour z) is disjoint from every burner(y).

**(b) Missing paths, lanes and slots.** If 𝒯 has no one-step path (Missing, SimultaneousArithmeticRealization §1.2(b)), then O_𝒯 f ≡ 0. For an integer D × D matrix Λ and a signed partial permutation σ within colours (Scalar, SimultaneousArithmeticRealization §1.2(a)), with laneMul(Λ), slotMul(σ) ∈ Hom(S r, S r) (SimultaneousArithmeticRealization §3.14(a)) applied row by row: ear_((i, z, κ))(Λ ∘ f) = Σ_λ Λ(κ, λ)·ear_((i, z, λ)) f; ear_((i, z, κ))(σ ∘ f) = Σ_x σ(z, x)·ear_((i, x, κ)) f; O_𝒯(Λ ∘ f) ≡ Λ ∘ O_𝒯 f; O_(post(σ, 𝒯)) f ≡ σ ∘ O_𝒯 f; and O_𝒯(σ ∘ f) ≡ O_(pre(𝒯, σ)) f.

Route (T1).
- (a) ActivationOfProjectedProductsPartII §4.16(d) and 5.15(c); the sector of a good brick misses that of every good cell (SimultaneousArithmeticRealization §1.4(d)), and trimSite ⊆ site (SimultaneousArithmeticRealization §2.11(a)).
- (b) Missing: no nonzero term has an equilibrium (the hypothesis at h = offset), so each projected product is transparent (ActivationOfProjectedProductsPartII §3.13(b)). Lanes and slots: 5.15(c) with the coordinate formulas of SimultaneousArithmeticRealization §3.14(a); for post, σ(z, u) ≠ 0 forces colour z = colour u.

*Needs:* §§5.14 and 5.15; ActivationOfProjectedProductsPartII §3.13; ActivationOfProjectedProductsPartII §4.16; SimultaneousArithmeticRealization §1.2; SimultaneousArithmeticRealization §1.4; SimultaneousArithmeticRealization §2.11; SimultaneousArithmeticRealization §3.14.

Locators: OAI26lib Gate/Wave/Effects.lean (wave_proj, wave_after); Gate/Wave/Actions.lean (wave_missing, wave_post).

*Status:* definitions in (a); T1.

**Checks.**
- *Negation.* O_(−𝒯) f = −O_𝒯 f by additivity in the table, so O_𝒯 f + O_(−𝒯) f = O_0 f = 0.
- *The identity scalar.* For σ the identity of SimultaneousArithmeticRealization §1.2(a), post(σ, 𝒯) = 𝒯 and slotMul(σ) = id, and the post formula reads O_𝒯 f ≡ O_𝒯 f.

### 5.17 The festival

**(a) The fan.** fan : (Bis → Label(S r)) ≅ (r × Bis × X(fire 𝒯) → R) is the bijection fan(f)(ℓ, h, (x, (d, i))) = ear_((ℓ, i), (x, d))(f(h)). Prove: if 𝒯 is Ready at some tolerance, then output(fire 𝒯, u ↦ fan(h ↦ f_h(u)), w) = u ↦ fan(h ↦ (O_(w,𝒯) f_h)(u)).

**(b) The festival.** Let space(r) satisfy the activation inequality, 𝒯 be Ready at L ≥ 0, τ good for A, w a mic live at A with rate(pump) ≤ H_τ(A; w) + H·leak, and ρ ∈ ℝ such that H_(τ+{root x})(A + (root x)@0; O_(w,𝒯)(x)) ≤ ρ for every seat x of spring(S r) with root outside roots(τ). Prove: vol S(r) ≤ ρ + L·vol S(r) + s.

Route (T1).
- (a) Unfold output (ActivationOfProjectedProductsPartII §4.15(a)): the edges into (z, (d, i)) are the (x, (d, i)) with 𝒯(z, x, y) ≠ 0, and then 𝒯(z, x, y) = 1 because Ready asks entries ≥ 0 and in {−1, 0, 1}.
- (b) Take a batch β of #Bis seats of spring(S r) with roots off roots(τ) (ActivationOfProjectedProducts §5.12(d)) and F = fan ∘ sym_β. Then H₀(roots β; F) ≥ H₀(roots β; sym_β) = #Bis·vol S(r) = xCap (3.6(c), 4.12(a), 3.9(e)), and rate(pump) = yCap; so H(wings; (w, F)) = H_τ(A; w) + H₀(roots β; F) ≥ xCap + yCap − H·leak (3.6(c)), and H(wings; (F, w)) is the same (3.6(d), τ + roots β being good for the wings). 3.8(c) for fire(𝒯), which is warm at (L, δ) (3.9(c)) and whose multiplier pads are the pump for every table, gives (1 − L − s²)·#Bis·vol S(r) ≤ H(wings; output) + (2k + 2/δ)·H·leak. By (a) the output is the fan of (O x_h)_h, whose entropy is at most Σ_h Hw(τ, A, roots β; O x_h) = Σ_h Hw(τ, A, {root x_h}; O x_h) ≤ #Bis·ρ (ActivationOfProjectedProducts §4.11(c), 3.6(c)). Then 3.9(d).

*Needs:* §§3.6, 3.8, 3.9, 4.12 and 5.14; ActivationOfProjectedProducts §4.11; ActivationOfProjectedProducts §5.12; ActivationOfProjectedProductsPartII §4.15; ActivationOfProjectedProductsPartII §4.16.

Locators: OAI26lib Gate/Wave/Festival.lean (fan, fan_output, festival). M2 counterpart: Section 14.3.4 (p. 395).

*Status:* definitions in (a); T1.

**Checks.**
- *The fan is a bijection of finite sets of equal size.* Both sides are maps into R from sets of the same size, #Bis·#(r × rows)·#(slots × D) = #r·#Bis·#X(fire 𝒯), since X(fire 𝒯) = slots × (D × rows).
- *A large tolerance makes (b) empty.* For L ≥ 1 and ρ ≥ 0 the conclusion holds trivially, since L·vol S(r) ≥ vol S(r) ≥ 0; (b) has content only for L < 1.

### Examples

The zero table and its operator; a table with no one-step path, whose operator is ≡ 0; the fan for one repeat.

### Dependencies

5.14 needs 3.9, 4.10, ActivationOfProjectedProducts §5.12, ActivationOfProjectedProductsPartII §2.6, ActivationOfProjectedProductsPartII §2.9, ActivationOfProjectedProductsPartII §3.13, ActivationOfProjectedProductsPartII §4.16, SimultaneousArithmeticRealization §1.2, SimultaneousArithmeticRealization §1.6, SimultaneousArithmeticRealization §2.8 and SimultaneousArithmeticRealization §2.11. 5.15 needs ActivationOfProjectedProductsPartII §2.6, ActivationOfProjectedProductsPartII §2.8, ActivationOfProjectedProductsPartII §3.12, ActivationOfProjectedProductsPartII §3.13 and ActivationOfProjectedProductsPartII §4.16. 5.16 needs 5.14, 5.15, ActivationOfProjectedProductsPartII §3.13, ActivationOfProjectedProductsPartII §4.16, SimultaneousArithmeticRealization §1.2, SimultaneousArithmeticRealization §1.4, SimultaneousArithmeticRealization §2.11 and SimultaneousArithmeticRealization §3.14. 5.17 needs 3.6, 3.8, 3.9, 4.12, 5.14, ActivationOfProjectedProducts §4.11, ActivationOfProjectedProducts §5.12, ActivationOfProjectedProductsPartII §4.15 and ActivationOfProjectedProductsPartII §4.16.

## Layer 6: tracks, crossings and absorption

Signals tuned and live at the base test of a frame are compared by their entropy there; this entropy is a pseudometric on differences. On cores of sites the translator and table operators commute and table operators satisfy the square identity; the remaining boundary costs at most s³ per unit volume. Hence gears and bands, the translator and table operators read in a frame, absorb translated graphs and give small responses for the lyrics of SimultaneousArithmeticRealization.

### 6.18 Tracks and listening

A *frame* F of (t, r) is a trace τ of lab(r) with an exact test Γ for which it is good. The *tracks* on a shape a are the tuned f : Ω_r → Label(a) live at Γ; they form an abelian group. Put H(x) = H_τ(Γ; x).

**(a) Entropy of tracks.** H(x) ≤ vol a; if y determines x pointwise, H(x) ≤ H(y); if (x, y) determines z, H(z) ≤ H(x) + H(y); so H(x ± y) ≤ H(x) + H(y), H(x) ≤ H(y) + H(x − y), H(x − y) = H(y − x) and H(x − z) ≤ H(x − y) + H(y − z); H(0) = 0; x ≡ y gives H(x) = H(y). For e ∈ Hom(a, b), e ∘ x is a track with H(e ∘ x) ≤ H(x), additive in x and functorial; (x, y) is a track on a × b with H((x, y)) ≤ H(x) + H(y), with its projections.

**(b) Listening.** x *listens to* s at cost d, written x ⊲_d s, when Γ⁰ + s@1 ⇝_d x@1. Prove: x ⊲_d s gives H(x) ≤ H(s) + d; x ⊲_0 x; costs may be raised; x ⊲_d s and y ⊲_e x give y ⊲_(d+e) s; if x determines y pointwise, x ⊲_d s gives y ⊲_d s; x ⊲_d s and y ⊲_e s give (x, y) ⊲_(d+e) s and x + y ⊲_(d+e) s; x ⊲_d s and x ≡ y give y ⊲_d s.

Route (T1). (a) Tracks are cheap at vol a (4.10(b), ActivationOfProjectedProductsPartII §4.16(a)); ActivationOfProjectedProducts §4.11(c); ≡ by ActivationOfProjectedProductsPartII §4.16(b). (b) ActivationOfProjectedProducts §§3.8(c) and 4.11(c); ActivationOfProjectedProductsPartII §4.16(b).

Shannon monotonicity and subadditivity (EntropyAndSourceCoding §1.1) are the counterparts of (a), compared only. The triangle H(x − z) ≤ H(x − y) + H(y − z), for signals of one frame, follows from monotonicity and subadditivity alone; it is not Ruzsa's triangle inequality in entropy form, which has H(y) added on the left and asks y independent of (x, z): the special case of the first statement of the section of EntropyAndSourceCoding titled "Entropy of products of independent labels in groups", which PressureLawsAndTaggedPacketsPartV adds at the end of that roadmap's Layer 1.

*Needs:* §4.10; ActivationOfProjectedProducts §3.7; ActivationOfProjectedProducts §3.8; ActivationOfProjectedProducts §4.11; ActivationOfProjectedProductsPartII §4.16.

Locators: OAI26lib Gate/Song/Track.lean (Frame, Track, dist_triangle, Listen).

*Status:* definitions; T1.

**Checks.**
- *A pseudometric, not a metric.* d(x, y) = H(x − y) is symmetric, vanishes on the diagonal and satisfies the triangle inequality, and it vanishes on x ≠ y whenever x − y is transparent (x ≡ y); for instance two tracks differing by a signal ≡ 0 are at distance 0.
- *Listening is not symmetric.* 0 ⊲_0 s for every track s, since s ⊲_0 s and s determines 0; but s ⊲_d 0 forces H(s) ≤ H(0) + d = d, so a track of positive entropy does not listen to 0 for free. Two listenings at s^5 compose to one at 2s^5, the costs used in 6.22.

### 6.19 Cores and the cost of crossing

Let F be a frame and a a shape.

**(a) Transparent projections cost capacity.** If J ⊆ K, x : Ω_r → R is typed on K and live at Γ, and proj_J(x) is transparent, then H(x) + cap(r, J) ≤ cap(r, K).

**(b) Dark and centred tracks.** A track x is *dark* when proj_(core ξ)(ear_ξ x) is transparent for every wire ξ, and *centred* when each ear_ξ x is typed on core(ξ). Prove: dark tracks have H ≤ s³·vol a; every track x has a centred track y with H(x − y) ≤ s³·vol a; if proj_(core ξ)(ear_ξ x) ≡ proj_(core ξ)(ear_ξ y) for all ξ, then H(x − y) ≤ s³·vol a.

**(c) Losses.** A map Φ on tracks has *loss* d when H(Φx − Φy) ≤ H(x − y) + d for all tracks x, y; losses add under composition. Prove: if Φ and Ψ have losses d and e and proj_(core ξ)(ear_ξ Φx) ≡ proj_(core ξ)(ear_ξ Ψx) for every centred x and wire ξ, then H(Φx − Ψx) ≤ 3s³·vol a + d + e for every track x.

Route (T1).
- (a) A fresh seat ω of the fresh sector station on J with alphabet R (PressureLawsAndTaggedPacketsPartIV §5.11), off roots(τ) (ActivationOfProjectedProducts §5.12(d)), typed on J and open at cap(r, J) (ActivationOfProjectedProductsPartII §§2.6(c) and 4.16(c)): H(x) + cap(r, J) = H_(τ+{root ω})(Γ + ω@0; (x, ω)) (3.6(a)); proj_J(x + ω) ≡ ω (ActivationOfProjectedProductsPartII §3.12(d)), so a realm holding x + ω holds ω and x, and (x, ω)@1 is free from (x + ω)@1 (ActivationOfProjectedProductsPartII §2.9); and H(x + ω) ≤ cap(r, K) (4.10(b)).
- (b) H(x) ≤ Σ_ξ H(ear_ξ x) (ActivationOfProjectedProducts §4.11(c)); (a) with core ξ ⊆ air ξ and (1 − s³)·mass(site) ≤ mass(trimSite) (SimultaneousArithmeticRealization §2.11(a)) gives H(ear_ξ x) ≤ s³·cap(r, air ξ), and these sum to s³·vol a. For the centred y take ear_ξ y = proj_(core ξ)(ear_ξ x) (ActivationOfProjectedProductsPartII §§3.12(d) and 4.16(b)); then x − y is dark.
- (c) For y centred near x, H(Φx − Ψx) ≤ H(Φx − Φy) + H(Φy − Ψy) + H(Ψy − Ψx).

*Needs:* §§3.6, 4.10 and 6.18; ActivationOfProjectedProducts §4.11; ActivationOfProjectedProducts §5.12; ActivationOfProjectedProductsPartII §2.6; ActivationOfProjectedProductsPartII §2.8; ActivationOfProjectedProductsPartII §2.9; ActivationOfProjectedProductsPartII §3.12; ActivationOfProjectedProductsPartII §4.16; PressureLawsAndTaggedPacketsPartIV §5.11; SimultaneousArithmeticRealization §2.10; SimultaneousArithmeticRealization §2.11.

Locators: OAI26lib Gate/Song/Center.lean (edge, edge_cap, crop, crop_cross).

*Status:* definitions in (b), (c); T1.

**Checks.**
- *Φ = Ψ.* Then the hypothesis of (c) holds trivially and H(Φx − Ψx) = H(0) = 0 ≤ 3s³·vol a + 2d; the bound is not sharp in this case, and its constant 3s³·vol a comes from the two centrings and the dark remainder.

### 6.20 The crossing identities on cores

Let X be a centred line (a track on S(r)), w a mic, m a motor and 𝒯 a signed cell table.

**(a)** fuelSite(i) is disjoint from dais(i, z) for every z.

**(b) Translator against table.** At every wire (i, z, κ): proj_(dais(i, z))(ear(O_𝒯(T_m X))) ≡ proj_(dais(i, z))(ear(T_m(O_𝒯 X))).

**(c) Two tables.** For tables 𝒯, 𝒯′ and tuned f: proj_(dais(i, z))(ear_((i, z, κ))(O_𝒯 O_(𝒯′) f)) ≡ Σ_(v, y, x, u) 𝒯(z, u, v)·𝒯′(u, x, y)·beam_(dais(i, z))(chime(f, i, hall(i, u), κ, y, x), mic(i, v)).

**(d) The square identity.** If tables 𝒯, 𝒯′, 𝒯″, 𝒯‴ pass the coefficient test Square(𝒯, 𝒯′, 𝒯″, 𝒯‴) (SimultaneousArithmeticRealization §1.2(c)), then proj_(dais(i, z))(ear(O_𝒯 O_(𝒯′) X)) ≡ proj_(dais(i, z))(ear(O_(𝒯″) O_(𝒯‴) X)) at every wire.

Route (T1).
- (a) On trimSite(i, z) the slope at tag 0 has size at most 2d (SimultaneousArithmeticRealization §1.4(b)); on fuelSite(i) it lies within ε·s^100/(2v) of 2·offset(i)/v, of size 2/(ε·s^100), so it is at least 1/ε > 2d by (F1) and (F5).
- (b) Row 0: both sides are ≡ 0. Otherwise expand by 5.16(a) and 5.15(c): each term combines X(i − 1, x, κ), mic(i, y) and gas_m(i). By 5.15(a) both orders are ≡ beam_dais(X·m̄ic·ḡas): with the table first, hall(i − 1, z) covers p + ρ; with the translator first, hall(i, x) covers p + q; here p ∈ trimSite(i − 1, colour x), q ∈ fuelSite(i), ρ ∈ burner(y), p + q + ρ ∈ dais(i, z) at vertical 1 and 𝒯(z, x, y) ≠ 0 (the intermediate cones of a hop and a table term, SimultaneousArithmeticRealization §2.11(e)); the third factors miss dais by (a) and 5.16(a).
- (c) 5.16(a) twice.
- (d) For fixed z, x, v, y the test gives c with both votes; 5.15(b) with V_u = hall(i, u) and w_u = 𝒯(z, u, v)·𝒯′(u, x, y): the votes agree with c, the contributing u have apart boxes, hence interior-disjoint sectors (SimultaneousArithmeticRealization §1.4(b)), and the cover clause at h = offset(row i) supplies u (SimultaneousArithmeticRealization §§1.2(c) and 2.11(a)). Both sides become Σ c·beam_dais(X·m̄ic(y), mic(v)), the second with v and y exchanged; products commute.

*Needs:* §§4.11, 5.14, 5.15, 5.16, 6.18 and 6.19; ActivationOfProjectedProductsPartII §3.12; ActivationOfProjectedProductsPartII §3.13; SimultaneousArithmeticRealization §1.2; SimultaneousArithmeticRealization §1.4; SimultaneousArithmeticRealization §2.8; SimultaneousArithmeticRealization §2.11.

Locators: OAI26lib Gate/Wave/Cross.lean (pass_wave); Gate/Wave/Square.lean (diamond). M2 counterparts: Definitions 8.5–8.6 (p. 169); Theorem 14.4 (p. 391) and "Comparing the two compositions around a square" in Section 14.3.2 (p. 394); "Comparing the two orders of multiplication and translation" and "Commutation away from the boundaries of the cells" in Section 9.5 (p. 265).

*Status:* T1.

**Checks.**
- *The slopes are far apart.* With d ≤ s^(−1/10^5) by (F5) and 1/ε ≥ s^(−10^6), the fuel slopes exceed the cell slopes by a factor at least s^(−10^6 + 10^(−5))/2. For a site centred at hop(i) instead of hop(i)/v, the slope at H would be 2·half = 2ε/s^100 ≤ 2 ≤ 2d, inside the range of the cell slopes, and the separation of (a) would fail; the division by v is what separates the fuel.
- *The labels are exchanged.* Square(𝒯, 𝒯′, 𝒯″, 𝒯‴) asks the vote of the second composite at (z, x, y, v), with the two labels exchanged (SimultaneousArithmeticRealization §1.2(c)): the first composite applies mic(y) then mic(v), the second mic(v) then mic(y), and (d) holds because products of ℤ/2 bits commute. So Square(𝒯, 𝒯′, 𝒯, 𝒯′) is not automatic: it asks the votes of the composite of 𝒯 and 𝒯′ to be symmetric in the two labels.
- *Zero tables.* Square(0, 0, 0, 0) holds with c = 0 (no slot contributes, and the cover clause asks nothing when c = 0), and (d) reads 0 ≡ 0.

### 6.21 Gears, bands and absorption of graphs

Let F be a frame.

**(a) Gears.** A *gear* is a motor m live at Γ, and go(x) = T_m x on tracks. Prove: go(x) ⊲_(s^8·vol a) x; go(x ± y) ≡ go x ± go y; go(e ∘ x) ≡ e ∘ go(x); go((x, y)) = (go x, go y); H(go x − go y) ≤ H(x − y) + s^8·vol a.

**(b) Bands.** A *band* is a mic w live at Γ, and play_𝒯(x) = O_(w,𝒯) x on lines. Prove, for a signed cell table 𝒯: play(x − y) ≡ play x − play y; play_𝒯(x) ⊲_(s^5) x and play x − play y ⊲_(s^5) x − y; play_𝒯 has loss s^5.

**(c) Square and cross bounds.** For signed cell tables with Square(𝒯, 𝒯′, 𝒯″, 𝒯‴): H(play_𝒯 play_(𝒯′) x − play_(𝒯″) play_(𝒯‴) x) ≤ s². For a gear and a signed cell table 𝒯: H(play_𝒯(go x) − go(play_𝒯 x)) ≤ s².

**(d) Graphs and absorption.** For a signed cell table 𝒯, graph_𝒯(x) = (x, play_𝒯 x) is a track on S × S with H(graph_𝒯 x) ≤ H(x) + s^5, and for every gear and lines x, y: H(graph_𝒯(x) − go(graph_𝒯 y)) ≤ vol S(r) + dust.

Route (T1).
- (a) 4.11(c) at (d, b) = (1, 0), with m@0 known from Γ; 4.11(b), 6.18(b).
- (b) 5.14(c) at (1, 0), with w@0 known from Γ and leak ≤ s^5; 5.16(a), 6.18(b).
- (c) 6.19(c) with 6.20(d) for Φ = play_𝒯 ∘ play_(𝒯′) and Ψ = play_(𝒯″) ∘ play_(𝒯‴) (losses 2s^5 each), and with 6.20(b) for Φ = play_𝒯 ∘ go and Ψ = go ∘ play_𝒯 (go has loss s^8·vol S ≤ s^5); then 3s³·vol S + 4s^5 ≤ s² because 3s·G² + 4s³ ≤ 1.
- (d) 6.18(b) with x ⊲_0 x. Absorption: graph(x) − go(graph y) = (x − go y, ω + ϵ) with ω = play x − play(go y) and ϵ = play(go y) − go(play y); H((x − go y, ω)) ≤ vol S + s^5 (6.18); adding ϵ costs H(ϵ) ≤ s² by (c); and s^5 + s² ≤ 1/H = dust by (F2).

*Needs:* §§4.11, 5.14, 5.16, 6.18, 6.19 and 6.20; SimultaneousFeasibilityOfPricesPartII §0.5.

Locators: OAI26lib Gate/Song/Gear.lean (go_dist); Gate/Song/Band.lean (square, cross, absorb). M2 counterpart: "Adding a translated graph to another graph" in Section 9.5 (p. 266).

*Status:* definitions in (a), (b), (d); T1.

**Checks.**
- *The constants of (c) and (d).* 3s·G² + 4s³ ≤ 3s^(1 − 2/10^4) + 4s³ < 1 for s ≤ 10^(−6) (G² ≤ H² ≤ s^(−2/10^4) by (F2)); and s^5 + s² ≤ 2s² ≤ s^(1/10^4) ≤ 1/H.
- *The graph of the zero table.* For 𝒯 = 0, play_0 x = 0 and graph_0(x) = (x, 0) with H(graph_0 x) = H(x), within the bound H(x) + s^5 of (d).

### 6.22 Reports and quiet responses

Let o be a band, Duo = S × S, *duets* the tracks on Duo, and Λ a lyric (SimultaneousArithmeticRealization §3.14(b)): homomorphisms ua, ub, uc : Duo → S, ac : S → S, Λx : Duo → Duo and Λa, Λb, Λc, Λd : S → Duo.

**(a) The render bound.** render(Λ; x, y, A, B, C, D) = (((A₁ − ua x, B₁ − ub x), (C₁ − (uc x + ac A₂), D₁ − B₂)), y + Λx x + Λa A₂ + Λb B₂ + Λc C₂ + Λd D₂), pointwise the report matrix of Λ on the six columns (SimultaneousArithmeticRealization §3.14(b)). response(x) = Λx x + Λa u + Λb v + Λc ω + Λd ζ with u = play_(𝒯_a)(ua x), v = play_(𝒯_b)(ub x), ω = play_(𝒯_c)(uc x + ac u) and ζ = play_(𝒯_d)(v). Prove: for signed cell tables 𝒯_a, 𝒯_b, 𝒯_c, 𝒯_d, duets x, y and lines p, q, m, n,

    H(render(Λ; x, y, graph_(𝒯_a) p, graph_(𝒯_b) q, graph_(𝒯_c) m, graph_(𝒯_d) n)) ≤ 4·vol S + H(y + response(x)) + 6s^5.

**(b) Quiet lyrics.** Λ is *quiet* at (𝒯_a, 𝒯_b, 𝒯_c, 𝒯_d) when H(response(x)) ≤ s² for all duets x. Prove that these are quiet: the square lyric at (𝒯_a, 𝒯_b, 𝒯_c, 𝒯_d) for signed cell tables with Square(𝒯_c, 𝒯_a, 𝒯_d, 𝒯_b); the add lyric at (𝒯_a, 𝒯_b, 𝒯_a + 𝒯_b, 𝒯_d); the slide lyric of (σ, μ) at (𝒯_a, 𝒯_b, 𝒯_c, 𝒯_d) whenever O_(𝒯_b)(μ ∘ f) ≡ σ ∘ O_(𝒯_a) f for all tuned notes f; hence slide(laneMul Λ′, laneMul Λ′) at (𝒯_a, 𝒯_a, 𝒯_c, 𝒯_d), slide(slotMul σ, id) at (𝒯_a, post(σ, 𝒯_a), 𝒯_c, 𝒯_d) and slide(id, slotMul σ) at (pre(𝒯_a, σ), 𝒯_a, 𝒯_c, 𝒯_d) for Scalar σ, and slide(id, 0) at (𝒯_a, 𝒯_a, 𝒯_c, 𝒯_d) when 𝒯_a has no one-step path. For the mask lyric, response(x) = (play_(𝒯_a) x₁, play_(𝒯_b) x₂).

Route (T1).
- (a) Write the render as (syndromes, ans) with ans = y + response(x): H ≤ 4·vol S + H(ans) (6.18(a)). With P = play_(𝒯_a) p and likewise Q, M, N, the last column is ans + Λa(P − u) + Λb(Q − v) + Λc(M − ω) + Λd(N − ζ); P − u and Q − v listen to the syndromes at s^5 (6.21(b), through p − ua x and q − ub x); M − ω listens at 2s^5 (m − uc x − ac u = (m − uc x − ac P) + ac(P − u)); N − ζ listens at 2s^5 (n − v = (n − Q) + (Q − v)); in total 6s^5 (6.18(b)).
- (b) Square: the response is play_(𝒯_c) play_(𝒯_a) x₁ − play_(𝒯_d) play_(𝒯_b) x₁ in the second factor, bounded by 6.21(c); add: play_(𝒯_a) + play_(𝒯_b) = play_(𝒯_a + 𝒯_b) (5.16(a)); slide: the response is ≡ 0; the instances by 5.16(b).

*Needs:* §§5.16, 6.18 and 6.21; SimultaneousArithmeticRealization §1.2; SimultaneousArithmeticRealization §3.14.

Locators: OAI26lib Gate/Song/Echo.lean (render_cap); Gate/Song/Response.lean (quiet_square, quiet_slide). M2 counterpart: Section 14.3.1 with "Bounding the rank of a circuit by entropy" (pp. 392–393) and Section 14.3.2 (p. 394).

*Status:* definitions in (a); T1.

**Checks.**
- *The fee 6s^5 is the sum of the four listenings.* s^5 + s^5 + 2s^5 + 2s^5 = 6s^5; a count with each of the four columns at s^5 would give 4s^5, too small for the two composite columns.
- *Graphs of the right lines give the response.* For p = ua x, q = ub x, m = uc x + ac u and n = v, the four syndromes vanish and the last column is y + response(x) exactly, so the bound reads H(render) ≤ 4·vol S + H(y + response(x)) with room 6s^5.

### Examples

The mask lyric, whose response is the pair of plays; the add lyric at (𝒯_a, 𝒯_b, 𝒯_a + 𝒯_b, 𝒯_d); a gear and a band in one frame, with the absorption bound vol S(r) + dust.

### Dependencies

6.18 needs 4.10, ActivationOfProjectedProducts §3.7, ActivationOfProjectedProducts §3.8, ActivationOfProjectedProducts §4.11 and ActivationOfProjectedProductsPartII §4.16. 6.19 needs 3.6, 4.10, 6.18, ActivationOfProjectedProducts §4.11, ActivationOfProjectedProducts §5.12, ActivationOfProjectedProductsPartII §2.6, ActivationOfProjectedProductsPartII §2.8, ActivationOfProjectedProductsPartII §2.9, ActivationOfProjectedProductsPartII §3.12, ActivationOfProjectedProductsPartII §4.16, PressureLawsAndTaggedPacketsPartIV §5.11, SimultaneousArithmeticRealization §2.10 and SimultaneousArithmeticRealization §2.11. 6.20 needs 4.11, 5.14–5.16, 6.18, 6.19, ActivationOfProjectedProductsPartII §3.12, ActivationOfProjectedProductsPartII §3.13, SimultaneousArithmeticRealization §1.2, SimultaneousArithmeticRealization §1.4, SimultaneousArithmeticRealization §2.8 and SimultaneousArithmeticRealization §2.11. 6.21 needs 4.11, 5.14, 5.16, 6.18–6.20 and SimultaneousFeasibilityOfPricesPartII §0.5. 6.22 needs 5.16, 6.18, 6.21, SimultaneousArithmeticRealization §1.2 and SimultaneousArithmeticRealization §3.14.

## Comparison with the manuscript

This part states, for a theater and a shard, the machinery of Section 8.7 of M2 (p. 219), the table passages of its Section 9.5 (p. 262) and the entropy estimates in the proof of its Theorem 14.4 (Section 14.3, pp. 391–395). Against M2, one line each, the letters ε, δ, B, w and t being the manuscript's in its items:
1. Definitions 8.55–8.56 (p. 220) use two hops, out by ε·e^B along H and back, two bits per block and v = ε^(3/2); here one hop per row, from row i − 1 across the offsets ±ε/s^100, one bit per shard element and row, row 0 dropped, and v = ε² (4.11).
2. Theorem 8.64 (1)–(2) (p. 223) with the rule (4) of Section 8.7.2 (p. 221), free reads at (1 − w)t_x + w·t_z: 4.11(b)–(c), with fee (|d| + |b|)·s^8·vol a; Forward at dust (4.13).
3. Theorem 8.64 (3), Lemma 8.63, Assumption 8.62 (pp. 222–223) and Section 8.7.5 (p. 224): no blocks; instead of k padding bits per lane, one fresh pad with values in ℤ/2^k per wire (the input pads of 3.7(b); the seats of spring(a) in 4.13); 4.12(b), from the certificate of 3.9 and the bounce of 3.7(b), is Active (4.13), from which SimultaneousFeasibilityOfPricesPartIII §4.13(f) derives the reverse estimate.
4. Definition 8.61 with Assumption 8.62 (p. 222): for one hop the library asks the scalar certificate of ActivationOfProjectedProductsPartII §4.14(b), supplied in 3.9(b), whose load condition stands for the smallness of A/M in the manuscript's bound hA(1 − A/M); the slots, bands and scores of Definition 8.61 are not objects of this part (item (10) of the comparison of ActivationOfProjectedProductsPartII places them). For tables: the certificates of Ready (SimultaneousArithmeticRealization §1.2(e)), used on ⌈s^(−4)⌉ repeats (5.17).
5. Definition 8.6 with Definition 8.5 (p. 169): the square law is required of the additive category that represents the stacks; Theorem 14.4 (1) (p. 391) states it for the manuscript's realization, and its proof ("Comparing the two compositions around a square", Section 14.3.2, p. 394) compares the two compositions on trimmed endpoint cells by the triple crossing, then on the original cells. Here: 6.20(d) on cores from the coefficient test, then 6.19(c) and the bound s² on lines (6.21(c)); the statements of this part are entropy bounds, and no category occurs in them.
6. Definitions 9.29–9.30 (p. 262): entries in {−1, 0, 1} (SimultaneousArithmeticRealization §1.2(a)), not coefficients whose signed representatives have at most e_22 bits, where e_j = exp((log d)^j) for the manuscript's integer d of Theorem 9.27 (p. 260); bits shared by rows and lanes (5.14).
7. The commutation of a table term with two hops off cell boundaries and the sum of translated graphs in Section 9.5 (pp. 265–266): 6.20(b) on cores trimmed by s^5, boundaries at 3s³·vol a (6.19(c)); 6.21(d), with one sign and no tiers.
8. The single repetition count of Theorem 9.27 (p. 260): 2.3(a).
9. Theorem 14.4 "Simultaneous representation" (p. 391), in its proof. Section 14.3.1 with "Bounding the rank of a circuit by entropy" (pp. 392–393): the syndromes u − a at the manuscript's gates (the tables here) are read beside the true answer, and the differences of guessed and true values propagate through them at a loss of at most 4δ in depth each, the share of y being at most 2δ: 6.22(a), with 5.14(c). Section 14.3.2 (p. 394): the addition, zero and scalar composition laws from agreement modulo transparent signals, a coefficient without path being discarded: 5.16 and 6.22(b). Section 14.3.4 (p. 395): the activation bound with all shards together and the shared bits y, shares in [δ/2, 2δ], the leakage of y, and the bit test repeated with a common multiplier: 3.9(c)–(d) and 5.17.

## Downstream consumers

- SimultaneousArithmeticRealizationPartIII uses lifts and common shards (2.3(a)), joint packets (2.4(b)), piles (2.5(a)) and the return trip (3.7(c)).
- SimultaneousArithmeticRealizationPartIV uses the deck calculus (1.1(b)–(c), 1.2(c)–(d)), lifts, glue and copies (2.3), joint packets and the cold-price comparisons (2.4), piles and their copies (2.5), H₀ and the roster comparison (3.6(c), (e)), vol S(r) ≤ G² (3.9(d)), products of tuned signals (4.10(b)), springs (4.12(a)) and frames (6.18).
- SimultaneousArithmeticRealizationPartV uses lifts, piles and rolling (2.3, 2.5), the entropy at clean feet and the rebate (3.6(c)–(e)), the refinery and the translator (4.11), the machine (4.13(a)–(c)), the pump and the table operator (5.14, 5.16(b)), the festival (5.17(b)), tracks (6.18), gears, bands and absorption of graphs (6.21) and the render and quietness statements (6.22); through them it proves the realization theorem.
- SimultaneousArithmeticRealization names good flows (1.1(d)), frames (6.18) and the machine and table operator (4.13, Layer 5) in prose only; it is a supplier of this part.
- SimultaneousFeasibilityOfPricesPartIII names machine(t, r) as an instance of its machines; supply runs from it to this part.

The realization theorem, clause (c) of the section that SimultaneousArithmeticRealizationPartV numbers 24 in its family's scheme, is proved in the family by this chain. Under the world rules WAPI (PressureLawsAndTaggedPackets §2.1) and the prism statement PrismAPI (PressureLawsAndTaggedPacketsPartIII §3.7), a house (SimultaneousArithmeticRealization §3.15(d)) gives every item an initial supply (SimultaneousArithmeticRealizationPartIII, the section numbered 16, clause (b)), hence a play (SimultaneousArithmeticRealizationPartV, the section numbered 15, with SimultaneousArithmeticRealizationPartIV, the section numbered 11), whose piles are steady (Part V, section 14) and whose cast has Quality and Meets (Part V, section 13); its trip, with the translation machine (4.13) and the table operator (5.14–5.17), absorbs and pays (Part V, sections 18 and 19; Part IV, clauses 8(e) and 10(d)) and is ready (Part V, section 20); quotes give Direct and Voice (Part V, sections 21 to 23); and the wallet bank of a ready expedition (SimultaneousFeasibilityOfPricesPartIV, the section numbered 20) with the inventory theorem (SimultaneousFeasibilityOfPricesPartII §5.17(e), which SimultaneousFeasibilityOfPrices recalls in the section numbered 13) gives the booking. The activation inequality, which space(r) carries as a hypothesis in 4.12, 4.13 and 5.17, is proved for studios with a bank arena over 2 under WAPI in ActivationOfProjectedProductsPartV §3.14, and a house supplies it. The steps of this chain other than the translation machine and the table operator are not treated here.

## Scope and ownership

This roadmap owns:
- budgets of decks, the entropy preorder, packets of a flow with their decks, good flows, packing and the data-processing inequalities with defects, the statement that Grading gives a good flow, and independent products and blocks of decks (Layer 1);
- lifts of shards, glue, copies of decks, merged desks and joint packets of a kit with the cold-price comparisons for products, flights and factory outputs (2.4(a), (c)), and the fresh desk of every kit (2.24), all three stated and owned here as laws of the kits and reels of PressureLawsAndTaggedPacketsPartIV §2.2; piles and rolling theaters (Layer 2);
- the lessons on entropy at a foot, including the comparisons of reads of batches and rosters (3.6(e)), the return trip, warm problems, the hop problem, the problem of a table and the table fee (Layer 3);
- wire coefficients, tuned signals, the refinery, motors, the translator, springs, the looped translator and the translation machine (Layer 4);
- the pump, mics, notes, the table operator, routed triple products, the algebra of table operators and the festival (Layer 5);
- frames, tracks, listening, cores, losses, the crossing identities, gears, bands, graphs, renders and quiet lyrics (Layer 6).

It leaves:
- flows, contexts, tests, the flow laws, desks, Carries, Vanish, WAPI and Grading to PressureLawsAndTaggedPackets §§1.6–1.9, 2.1 and 2.3;
- costs and their laws, of which 2.24 uses pair and free, to PressureLawsAndTaggedPacketsPartII §1.3;
- kits, reels, stations, rolls, stocks, ready reels, the setup and flow of a kit, estates, inlets, residuals, flights and traffic to PressureLawsAndTaggedPacketsPartIV §2.2; the flow laws for every kit, Grading from traffic and traffic from an estate to its §2.3(a); fresh sector stations to its §5.11;
- decks, their operations, rank, ent, FullAt, Full, the defect, data processing and fusion to PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2;
- environments, support on roots, traces, feet, appending at a fee, live and known signals, start traces, entropy at a foot, permutations, codes, seats, batches and rosters to ActivationOfProjectedProducts §§1.1, 1.2, 3.7, 3.8, 4.9, 4.11, 5.12 and 5.13;
- solo prices, types on stations, studios, typed and colorful signals, realms and ≡, free deductions, the angular projection and its algebra (the facts recalled in 5.15(c)), the triple crossing, activation problems and certificates, Ready for problems, the activation inequality, cheap signals, open stations, pads, beams and outputs to ActivationOfProjectedProductsPartII §§1.1, 1.2, 2.6, 2.8, 2.9, 3.10, 3.12, 3.13 and 4.14–4.16;
- grids, shapes, homomorphisms, volumes, labels, dust and fee to SimultaneousFeasibilityOfPricesPartII §§0.1 and 0.5, which state them for the base part SimultaneousFeasibilityOfPrices; trampolines, the bounce, machines, Works, Forward and Active, and the reverse estimate for every working machine, to SimultaneousFeasibilityOfPricesPartIII §§1.3, 2.4 and 4.13(f);
- cells, signed cell tables, scalars, Missing, Square, Ready for tables, sectors of cells and bricks, shares, dials, stages, shards, rows, sites, theaters, E(r), Z(r), space(r), lab(r), wires, capacities, hops, packets with their rate and height, tone, slot and lane actions, lyrics and houses to SimultaneousArithmeticRealization §§1.1, 1.2, 1.4, 1.6, 2.7–2.11, 3.12–3.15;
- what Parts III–V build on piles, the translator and the table operator: the realization of live signals and the initial stock (SimultaneousArithmeticRealizationPartIII), receipts, awards and tensorization (SimultaneousArithmeticRealizationPartIV), and absorption at piles, tags, plays and the realization theorem (SimultaneousArithmeticRealizationPartV).

Compared only: EntropyAndSourceCoding §1.1 (monotonicity and subadditivity of Shannon entropy) in 3.6 and 6.18; ProbabilisticAndMetricNumberTheory §5.1a (the entropy of an independent pair) in 1.2 and 3.6; PressureLawsAndTaggedPacketsPartXI §§1.2(b) and 2.5(a) (merges under Grading) in 2.4; the section of EntropyAndSourceCoding titled "Entropy of products of independent labels in groups", which PressureLawsAndTaggedPacketsPartV adds at the end of that roadmap's Layer 1, in 1.1 and 6.18.

## Exact supplier contracts

### From Mathlib

- `Equiv.piSplitAt` (`Mathlib/Logic/Equiv/Prod.lean`: for i in a type with decidable equality, the functions on it are equivalent to pairs of a value at i and a function on the complement of i), `Equiv.prodAssoc` (2.3).
- `Nat.ceil`, `Nat.le_ceil`, `Nat.ceil_lt_add_one` (the last for a nonnegative argument) (3.9(d)).
- `ZMod` for R = ℤ/2^k and the coefficients ℤ/2, ℤ/2^n (Layers 4–6); `Real.log`; finite sums.

### From Tau Ceti

Nothing specific: the objects of this roadmap are not in the pinned Tau Ceti.

### From TauCetiRoadmap.PressureLawsAndTaggedPackets

- §1.6: reads, tests, exact reads and ≤ (1.2(b), 3.6).
- §1.7: flows, contexts, starts, Q, ent_c, e, Dom, requests and rebates (Layer 1, 2.4).
- §1.8: the flow laws, with nonnegative heights (Layer 1, 2.4, 2.5).
- §1.9: setups, desks, tickets and liquid, Carries and Vanish (1.1(f), 2.4(b)).
- §2.1: WAPI, the hypothesis of the last clause of 1.1(f)(ii); also named in the chain under Downstream consumers.
- §2.3: Grading, with its fresh, ticket, merge, image and kernel clauses and the block (1.1(f), 2.4(a)).
- Named in Conventions only: frames of a scene (§1.1), Good of designs (§2.10), Packets (§2.12).

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartII

- §1.3: costs and their laws; the law pair (records of the identity at the two ends of a step of length d cost d·log #α together) and the law free are used (2.24).

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIV

- §2.2: kits, labs, reels, rolls, stocks, ready reels, stations, the setup and flow of a kit, prices and cold prices, configurations good for a reel, the API on heights of products and on the desk of a ready reel, estates, inlets, the residual and the flight of a reel, and traffic (1.1(f), Layer 2).
- §2.3, clause (a): the flow of the setup of every kit satisfies the flow laws; the setup of every kit with traffic has Grading; under WAPI every kit with an estate has traffic (1.1(f), 2.4, 2.5(d)).
- §5.11: the fresh sector station on a sector with a finite alphabet (4.12(a), 6.19(a)).
- The fresh desk of every kit, which this roadmap needs for every kit, is stated as 2.24 above.

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartV

- §1.1: decks, mk, push, map, prod, point, sums, flip, retime and support, with their laws (Layer 1, 2.3).
- §1.2: rank, ent, FullAt, Full, the triangular law, data processing for full decks, entropy of sums, the defect δ and fusion with its excess bound 3δ(x) (Layer 1, 2.3).

### From TauCetiRoadmap.ActivationOfProjectedProducts

- §1.1: letter environments (3.6). §1.2: signals supported on a set of roots (3.6(c)).
- §3.7: traces, cold test values p_τ and feet, with p_τ(A + f@0) = 0 at a foot (3.6, 3.7, 3.8, 6.18).
- §3.8: appending at a fee, live and known signals, the stitch of bids and the reads of pairs (Layers 3–6).
- §4.9: start traces, τ + s and roots(s, d) (3.6).
- §4.11: the entropy H_τ at a foot and its laws (monotonicity, pairs, raising depth, functions of signals) (Layers 3–6).
- §5.12: permutations of roots, codes, seats, batches and fresh batches off a root set (2.4(c), 3.6, 4.10–4.12, 5.14, 5.17, 6.19).
- §5.13: rosters and the seat added at a foot (3.6, 3.7, 4.12).

### From TauCetiRoadmap.ActivationOfProjectedProductsPartII

- §1.1: solo prices at a chart and face (2.4(c)). §1.2: types on stations, constants of every type, types under isomorphisms of reels, the rig station (2.4, 2.5, 4.12(a)).
- §2.6: studios, the environment lab, typed signals and their closure, fresh sector stations in a studio (Layers 3–6). §2.8: realms, transparency and ≡ (4.10, 5.15, 6.19). §2.9: what every realm holding Y has may be appended to Y for free (4.11, 4.13, 6.19).
- §3.12: colorful signals and the angular projection with its algebra (5.15(c), 6.19, 6.20). §3.13: products, transparency of products without equilibrium, nested projections, permutations and the triple crossing (5.14–5.16, 6.20).
- §4.14: activation problems, ranges, scalar certificates and activation (3.8, 3.9). §4.15: slot, output, xCap, yCap, Ready for problems and the activation inequality (3.7, 3.8, 3.9, 5.17). §4.16: cheap signals, open stations and the openness of fresh sector stations at mass(K)·log #A·D/Z, input and multiplier pads, beams and outputs with their depth rules (Layers 3–6).

### From TauCetiRoadmap.SimultaneousFeasibilityOfPricesPartII

- §0.1: grids, shapes, Hom, vol, labels and the coordinate bijection, stated in that roadmap's Layer 0 for the base part SimultaneousFeasibilityOfPrices (2.3, 4.10).
- §0.5: the tower of scales, dust = 1/H and fee(u) = dust + u/G^64 (Conventions, 4.13, 6.21(d)).
- Named only: blocks (§0.4) and wallet banks (§0.12(e)) in the Conventions; the inventory theorem (§5.17(e)) in the chain under Downstream consumers.

### From TauCetiRoadmap.SimultaneousFeasibilityOfPricesPartIII

- §1.3: trampolines and the bounce with err = ℓ + 3ε (3.6(b), 3.7(b)).
- §2.4: machines, Works with its clauses (1)–(11), Forward and Active (4.13).
- §4.13(f): the reverse estimate for every working machine with Forward(α, φ) and Active(α, ψ), with the error ψ + 6φ (named in the remark closing 4.13 and in the comparison with the manuscript).

### From TauCetiRoadmap.SimultaneousArithmeticRealization

- §§1.1 and 2.7: environments, cells and dials with the scale facts (F1)–(F5) (Conventions, 3.8).
- §1.2: tables, signed cell tables, scalars, post and pre, Missing, Square, the activation problem of a table and Ready for tables (3.9, Layer 5, 6.20, 6.22).
- §1.4: sectors of good cells and bricks, their slopes and apartness (5.16, 6.20). §1.6: the shares of a table term (3.9(c), 5.14(c)).
- §2.8: shards, stages, rows, offsets, sites, g(r), the register S(r), adjust and R (Layers 2–6). §2.9: theaters, E(r), Z(r), space(r), lab(r), Ω_r and the frame (2.3, 2.5, Layers 3–6).
- §2.10: the wires of a shape, the site of a wire and the reading of a label as a map on wires (written W(a), air and see_a here), cap and the row bound (3.9, 4.10, 4.12, 6.19). §2.11: hops, trimSite, fuelSite, burner, cen, span, the trimmed site of a wire (written core here) and the intermediate cones (3.9, 4.12, 5.14, 5.16, 6.19, 6.20).
- §3.12: packets with their rate and height at a shard (1.1(c), 2.5). §3.13: tone (2.5). §3.14: slot and lane actions and lyrics (5.16, 6.22). §3.15: houses, named in Conventions only.

### Compared only

EntropyAndSourceCoding §1.1 and ProbabilisticAndMetricNumberTheory §5.1a; PressureLawsAndTaggedPacketsPartXI §§1.2(b) and 2.5(a); the section of EntropyAndSourceCoding titled "Entropy of products of independent labels in groups", which PressureLawsAndTaggedPacketsPartV adds at the end of that roadmap's Layer 1.

## References

- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, December 19, 2026 edition (machine-written, not refereed): Definitions 8.5 and 8.6 (p. 169); Section 8.7 (p. 219), Definitions 8.55 and 8.56 and Section 8.7.2 (p. 220), Definition 8.61, Assumption 8.62 and Lemma 8.63 (p. 222), Theorem 8.64 and Section 8.7.4 (p. 223), Section 8.7.5 (p. 224); Theorem 9.27 (p. 260); Definitions 9.29 and 9.30 and Section 9.5 (p. 262), with the passages "Comparing the two orders of multiplication and translation" and "Commutation away from the boundaries of the cells" (p. 265) and "Adding a translated graph to another graph" (p. 266); Theorem 14.4 (p. 391), Section 14.3.1 (p. 392) with "Bounding the rank of a circuit by entropy" (p. 393), Section 14.3.2 with "Comparing the two compositions around a square" (p. 394) and Section 14.3.4 (p. 395).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math at commit 25d68c0, folder lean/OAI/NumberTheory (RankCircuits/Flow, RankCircuits/DeskTheory, EllipticRank/Gate, EllipticRank/LEX), consulted as text; each section names its files and declarations.
