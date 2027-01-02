# Roadmap: simultaneous feasibility of prices, part IV

**Summary.** The programme this roadmap serves ends in three results that the source collection's formal assemblies reach from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the line Re s = 1 (ZerosOfEllipticLFunctions); the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing); and the Tate–Shafarevich group of an abelian variety over a number field is finite (TateShafarevichFiniteness). Each assembly uses the realization theorem of SimultaneousArithmeticRealizationPartV, which applies the inventory theorem of SimultaneousFeasibilityOfPricesPartII to the object this roadmap constructs: the wallet bank of a ready expedition.

The family SimultaneousFeasibilityOfPrices has four parts. Its first part defines *wallets* (shelves of ports, a table of prices, an ink, a spent and wire values), the twelve laws a wallet may satisfy, the predicates Production and Execution, and a *wallet bank*: a class of good wallets containing a start wallet, satisfying the twelve laws, and closed under three moves, peel, produce and execute. Its third part defines *expeditions* of an environment over a palette, their sixteen hypotheses of readiness, *stages* of tickets on a trace of the letter supply, *states* (sound stages of owned tickets), the wallet of a stage, and *cuts* and *deals*, and proves the twelve laws at the wallet of every state. This fourth part builds the three moves on states and assembles the bank. Prices throughout are limiting prices of exact tests on traces; E is an environment, P a palette and D an expedition of E over P.

The headline theorems:
- *The bank.* For every E, P and D, if D is ready there is a wallet bank for the extra price laws of D; the bank built below takes the wallets of states as its good wallets.
- *Peeling.* If D is ready, S is a state and A, B are cold blocks with A ⊔ B available in the wallet of S, some state V is reached from S by a receipt on the slots of A, and cold_S(A) + cold_V(B) ≤ cold_S(A ⊔ B).
- *Production and execution at a state.* If D is ready and S is a state: for a bundle a on K × I without hero ports, vol(K × I) ≤ M, n ≥ 2 and n + 2 copies of the kernel or image blueprint of a available, some state V and stamp s satisfy Production; for vol(K × I) ≤ H/4 and (a ⊔ (k ⊔ i)) ⊔ b available, some states V, W and a hero stamp s satisfy Execution.
- *Data processing for trace prices.* Let τ be a trace, φ : F → F′ a homomorphism of abelian groups, x and y signals valued in F, A an exact test with all depths 0 and G a good test on τ with G@0 ≤ A + x ≤ G@0. If y is live at A, then H_τ(G; φ∘x − φ∘y) ≤ H_τ(G; x − y) + p for every bid p of τ for A + x@(−1) + (φ∘x)@0.

SimultaneousFeasibilityOfPrices supplies shapes, bundles, the scale, wallets, Production, Execution and the bank as a structure; SimultaneousFeasibilityOfPricesPartIII supplies expeditions, readiness, stages, the wallet of a stage, the translator calculus, cuts and deals; ActivationOfProjectedProducts supplies traces, prices, bids, steps and the entropy H at a foot; PressureLawsAndTaggedPackets supplies tests and their order.

Below, Layer 1 peels a block off a state; Layer 2 bounds slides, lights and differences of bundles of tickets, with the data-processing bound; Layer 3 mints n sibling copies of a kernel or an image with a production press; Layer 4 executes one split with an armed split and bounds the discrepancy after it; Layer 5 assembles the bank. A comparison with the manuscript follows the layers.

## Conventions

- **Sources and statuses.** OAI26TSF is the manuscript, cited by printed numbers. OAI26lib is its formal library at commit 25d68c0; its locators are files under lean/OAI/NumberTheory/EllipticRank/IPC followed by declaration names in plain type, which are the library's names and not Lean names of this roadmap. Both are machine-written and unrefereed. Status words: *T1*, the route written is complete from the cited sections and earlier sections; *definitions*, a part of a section without a theorem. "Proved in the collection's Lean development" means that the library has a declaration with a closed term for the statement; nothing is built from the library. A statement only the manuscript makes is one the manuscript states.
- **Numbering.** The other parts of the family cite the sections of this roadmap as §1–§21; here the minor id is that number, and every clause keeps its letter:

  | Cited as | Here | Subject |
  | --- | --- | --- |
  | §§1–2 | 1.1, 1.2 | the peel cut and the secant estimate; peeling a state and surveys |
  | §§3–5 | 2.3, 2.4, 2.5 | slides; lights and data processing; bundles of non-hero tickets |
  | §§6–12 | 3.6–3.12 | panels; the press; tiles; rotations; linearity; absorption; production |
  | §§13–19 | 4.13–4.19 | armed splits; the deck; the floor; launch; the rebate; comparison triples; execution |
  | §20 | 5.20 | the wallet bank of a ready expedition |
  | §21 | Comparison with the manuscript | the manuscript's account and the differences |

  A citation "§n" or "§n(x)" of this roadmap in another part of the family means the section with minor id n and its clause (x). Clause 2.4(c) has no counterpart in that numbering.
- **The suppliers' numbering.** SimultaneousFeasibilityOfPrices, SimultaneousFeasibilityOfPricesPartIII and ActivationOfProjectedProducts take as minor ids the numbers by which the family cites their sections, and keep the clause letters. SimultaneousFeasibilityOfPrices: grids, shapes and slot lists §1.1, blocks and bundles §1.4, the scale §1.5, palettes §1.6, stamps, ports and wallets §3.11, Production, Execution, the twelve laws and the bank §3.12, nonnegativity of errors §5.18. SimultaneousFeasibilityOfPricesPartIII: trampolines §1.3, machines §2.4, expeditions §2.5, readiness §2.6, quotes and the extra §2.7, tickets and stages §3.8, supplies and spectators §3.9, soundness under supplies §3.10, motions §4.11, the wallet of a stage §4.12, the translator calculus §4.13, cuts and deals §5.14, the twelve laws at a state §5.15; the clauses (1)–(11) of a working machine and (1)–(16) of readiness are cited as §2.4(n) and §2.6(n). ActivationOfProjectedProducts: environments §1.1, stitching §2.3, traces §3.6, prices and feet §3.7, the order calculus §3.8, start traces and independent parts §4.9, savings and steps §4.10, entropy at a foot §4.11, permutations of roots and seats §5.12, prices of seats and batches §5.13. PressureLawsAndTaggedPackets §1.6 states tests and their order, and PressureLawsAndTaggedPacketsPartIV §1.1(o) the further laws of the order.
- **Needs lines and Dependencies.** A section's *Needs:* line names the sections of this roadmap, of SimultaneousFeasibilityOfPricesPartIII, of PressureLawsAndTaggedPackets and of PressureLawsAndTaggedPacketsPartIV, and the Mathlib declarations, that it needs. The sections of SimultaneousFeasibilityOfPrices and ActivationOfProjectedProducts that it uses are cited at the claims that use them and listed, section by section and with those of SimultaneousFeasibilityOfPricesPartIII, in the Dependencies of its layer.
- **The family.** SimultaneousFeasibilityOfPrices has four parts: I (SimultaneousFeasibilityOfPrices), shapes, tokens and contracts, wallets and banks, books, threats and price lemmas; II (SimultaneousFeasibilityOfPricesPartII), seals, quotes, schedules, execution and the inventory theorem; III (SimultaneousFeasibilityOfPricesPartIII), expeditions, stages and the twelve laws; IV (this roadmap), peel, produce and execute, and the bank of a ready expedition. The inventory theorem involves no number field; the bank is stated for an expedition in an environment, and an environment carries a number field (ActivationOfProjectedProducts §1.1(a)), which is arbitrary here: no statement asks anything of it.
- **Standing data.** E is an environment, P a palette (SimultaneousFeasibilityOfPrices §1.6(c)) and D an expedition of E over P (SimultaneousFeasibilityOfPricesPartIII §2.5), all fixed. D's machine (SimultaneousFeasibilityOfPricesPartIII §2.4) has the predicate *typed* on signals into the labels of a shape, dummy stations dummy(α) (of rate vol α and height 0 when D is ready), a fuel station, a delay δ and, for a seat f of fuel, the translator u ↦ T_f u. y is D's shared root and also the exact read of its symbol at depth 0. The scale of P (SimultaneousFeasibilityOfPrices §1.5(a)) has naturals J, l, G, M and reals L, B with 10⁶ ≤ J ≤ l, l³² ≤ L, L³² ≤ G, G⁶⁴ ≤ M ≤ 2^J and 1 ≤ B ≤ l; H = M^(J⁴), dust = 1/H and fee(v) = dust + v/G⁶⁴. Consequences used below: dust ≥ 0; fee(v) ≥ 0 and fee is nondecreasing for v ≥ 0; 1 ≤ M ≤ H; and G ≥ L³² ≥ l¹⁰²⁴ with l ≥ 10⁶, so G ≥ 21·l² ≥ 26.
- **Tests and traces.** Tests, exact tests, their sums and the order X ≤ Y are those of PressureLawsAndTaggedPackets §1.6. A *signal* valued in a set F is a map Ω → F out of the symbol space Ω of the environment E (ActivationOfProjectedProducts §1.1). For a signal f and a real d, f@d is the exact read of f at depth d, and f alone in a sum means f@0; X@0 is X with every depth set to 0, and r∗X multiplies every depth of X by r. For a trace τ (ActivationOfProjectedProducts §3.6): p_τ(X) is the cold price of an exact test X; X̃ is X read as a test at the port of a mode v (SimultaneousFeasibilityOfPricesPartIII, Conventions), and q_τ^v(X̃) its price at v (ActivationOfProjectedProducts §3.7); H_τ(G; f) = p_τ(G@0 + f@1) (ActivationOfProjectedProducts §4.11); Bid_τ(X; c) says that τ bids c for X, in the cold mode unless a mode is named; May_τ(A; B; c) says that A may be appended to B at fee c; "A is known from B" and "f is live at B" are those of ActivationOfProjectedProducts §3.8. A test X is *good* on τ (τ is good for X) when X is a foot of τ (ActivationOfProjectedProducts §3.7); a signal is *public* on τ when it is live at the empty test. "Foot" alone always means the foot of a stage, and "good" said of a wallet is the predicate of a wallet bank.
- **Stages.** For a stage S (SimultaneousFeasibilityOfPricesPartIII §3.8) with trace τ_S and box box_S: tray(a, d) = Σ_(t∈a) t@d over the tickets t of a set a, and tray(a) = tray(a, 0); base_S(a) = y + tray(box_S \ a); foot_S = y + tray(box_S); slide_S(t, d) = base_S({t}) + t@d. For a seat f of fuel whose root is off τ_S, τ_S^f is τ_S enlarged by that root, and wire_S(f; u, v) = H_(τ_S^f)(foot_S + f; v − T_f u) is the wire from u to v at f (SimultaneousFeasibilityOfPricesPartIII §4.12). w_S is the wallet of S, cold_S its cold price, and wire_w(b, i) the wire value of a wallet w (SimultaneousFeasibilityOfPrices §3.11(b)). p_S, q_S^v and H_S abbreviate the prices and the entropy on τ_S.
- **Draws.** For a draw x of the slots of a bundle a on a shape α (SimultaneousFeasibilityOfPricesPartIII §§3.8, 4.12): box(x) is its set of tickets; β_x, the beam of x, is the α-labelled joint signal of its tickets; film(A, x) is the test of starts and reads of a block A on these slots pulled back along the joint signal of the tickets of x; and block_S(A, x) = base_S(box x) + film(A, x) for a cold block A. For a shape K × I, left, right and zip are the two coordinate maps of Label(K × I) and the pairing of a K-labelled and an I-labelled signal. (x, x′) is the pair of draws x, x′ with disjoint boxes, a draw of the juxtaposed slot lists. The letter y names the shared root; where a statement below also names a draw y, as the family's citations do, the root enters only through base and foot.
- **Cuts.** For a cut C at a stage T (SimultaneousFeasibilityOfPricesPartIII §5.14): keep = box_T \ take; hold = base_T(take) + tray(give); foyer = τ_T enlarged by the props; tape = freeze + hold; charge = p_foyer(tape); rebate = Σ_v wt(v)·gain_foyer(tape, place v); post_T is the stage with the trace of the step of the foyer by (freeze, hold), box keep ∪ give and the ink of T.
- **Wallet bookkeeping.** wr(a) and we(a) are the sums over the slots of a of the stamps' rates and errors (SimultaneousFeasibilityOfPrices §3.11(a)); A ⊔ B juxtaposes blocks, bundles or lots (SimultaneousFeasibilityOfPrices §§1.1(c), 1.4(a)–(b)); A^n is copies(A, n) (SimultaneousFeasibilityOfPrices §1.4(a)).
- **Words with other meanings.** "Bank" is always the wallet bank of SimultaneousFeasibilityOfPrices §3.12(e); the bank of an arena (ActivationOfProjectedProductsPartIV) and the manuscript's bank, the finite set of multiplier labels (OAI26TSF Definition 8.3, p. 168), are other objects. The *press* of 3.7 is not the press of a register or of a network in other roadmaps; the *deck* of 4.13 is not a deck of a flow (PressureLawsAndTaggedPacketsPartV). *Tickets* are tickets of a stage, not the tickets of the contract of SimultaneousFeasibilityOfPrices. *Panels* (3.6) are not panel certificates or activations. *Execution* is the predicate of SimultaneousFeasibilityOfPrices §3.12(c), not the execution of a schedule in SimultaneousFeasibilityOfPricesPartII. *States* are states of stages (SimultaneousFeasibilityOfPricesPartIII §3.8).
- **Formal statements.** The roadmap's Lean file states no theorem. Its headline theorems (the wallet bank of a ready expedition, 5.20; peeling a state, 1.2(a); production at a state, 3.12(f); execution at a state, 4.19(d); data processing for a homomorphism, 2.4(c)) are about traces, their limiting prices, bids and the entropy at a foot (ActivationOfProjectedProducts §§3.6–3.8 and 4.11), the palettes, wallets and wallet banks of SimultaneousFeasibilityOfPrices §§1.6, 3.11 and 3.12 and the expeditions, stages and cuts of SimultaneousFeasibilityOfPricesPartIII §§2.5, 3.8 and 5.14; none of these carriers is in the pinned Mathlib or Tau Ceti, and the file's docstring names each headline with what it lacks. No name in this README is a declaration of that file: the only backticked names are Mathlib's.

## Layer 1: peeling

The peel cut of a draw, the secant estimate after any cut, and the peeling inequality, first at a pair of models and then at a state. This is the lower bound C(A) + C(J | A) ≤ C(A ⊔ J) of the manuscript's (9.1) (OAI26TSF Definition 9.20, p. 246) in wallet form.

### 1.1 The peel cut and the secant estimate

Let A be a cold block (a block over the wallets' keys, the ports and the auxiliaries, with dry ports, SimultaneousFeasibilityOfPrices §3.11(b)) and x a draw of its slots.

**(a) The peel cut.** Define the *peel cut* of x as the cut that takes box(x), gives no ticket, opens no props and freezes film(A, x). Prove that it is sound at every stage T with box(x) ⊆ box_T.

**(b) Secant estimate.** For every cut C, every stage U, reals t, k and every exact test Y: if the foyer of C at U bids k for t∗freeze + Y and Y is good on the trace of post_U, then p_(post_U)(Y) ≤ k − t·charge_C(U).

**(c)** Call (S, V, U) a *pair* for a cut C when C is feasible at U, S models U and V models post_U (models: SimultaneousFeasibilityOfPricesPartIII §4.12). If (S, V, U) is a pair for C, B is a cold block, y a draw of its slots in box(post_U) and the foyer bids k for t∗freeze + block_(post_U)(B, y), then cold_V(B) ≤ k − t·charge_C(U).

**(d) Peeling at a pair.** If A, B are cold blocks, x and y draws of their slots, (S, V, U) a pair for the peel cut of x and box(y) ⊆ keep, then cold_S(A) + cold_V(B) ≤ cold_S(A ⊔ B).

Route.
- (a) The film is known from tray(box x), its reads being functions of the tickets' signals (ActivationOfProjectedProducts §3.8(d)), and tray(box x) ≤ film(A, x)@0, its starts reading every ticket; so both knowledge clauses of feasibility hold with no prop. The clauses on given tickets are empty, and a root permutation fixing the signals of x fixes the film.
- (b) post_U carries the step of the foyer by (freeze, hold), whose charge is charge_C(U). After a step, the cold price of a test good after it is at most every pre-step bid for s∗(the frozen test) + Y less s times the charge: the bill at scale s is the old bill less s·charge, the cold bonus is 0, and a price lies below every bill (ActivationOfProjectedProducts §§4.10(c)–(d) and 3.7(b)). The estimate is that secant bound applied once; convexity enters only inside ActivationOfProjectedProducts, where the bound of a price by every bill comes from the stitch inequality (ActivationOfProjectedProducts §2.3(d)).
- (c) cold_V(B) is the price of the good test block_(post_U)(B, y) (SimultaneousFeasibilityOfPricesPartIII §4.12(a)); apply (b).
- (d) For the peel cut the foyer is τ_U and hold = base_U(box x), so tape = block_U(A, x) and charge = cold_S(A). Since box(post_U) = box_U \ box(x), base_(post_U)(box y) = base_U(box x ∪ box y), and film(A, x) + block_(post_U)(B, y) = block_U(A ⊔ B, (x, y)), films of juxtaposed blocks adding (SimultaneousFeasibilityOfPricesPartIII §4.12(e)). That is a good test priced cold_S(A ⊔ B), hence a bid at that value; apply (c) with t = 1.

Status: T1; proved in the collection's Lean development. Locators: OAI26lib IPC/Peel.lean (peel, peel_sound, secant, Pair.secant, Pair.peel).

**Checks.**
- *The sign of the secant term.* Let C be feasible at a safe U. With t = 1 and Y = hold, the foot of post_U, the foyer bids the tape at its price charge_C(U) (the foyer is good for the tape, SimultaneousFeasibilityOfPricesPartIII §5.14(a)), and (b) gives p_(post_U)(hold) ≤ 0. Equality holds: hold is good on post_U with all depths 0, so its price is 0 (ActivationOfProjectedProducts §3.7(c)). An estimate with + t·charge in place of − t·charge would give only p_(post_U)(hold) ≤ 2·charge_C(U), which is false whenever the charge is negative: for the peel cut of one ticket u of box_U with the one-slot block of start −1 and no test, at a sound U, the foyer is τ_U and the tape is slide_U(u, −1), so charge_C(U) ≤ −wrate(u) + werr(u) by the linearity of u (SimultaneousFeasibilityOfPricesPartIII §3.8), which is negative as soon as wrate(u) > werr(u).
- *The empty block.* For A the noop block of the empty context and x the empty draw, the peel cut takes nothing and freezes the empty test, so the charge is p_U(foot_U) = 0. The empty block costs 0 and nil ⊔ B costs what B does at the sound wallet of S (SimultaneousFeasibilityOfPrices §5.18(a)), so (d) reads cold_V(B) ≤ cold_S(B): cold prices do not increase across a trivial cut, as a receipt asks (SimultaneousFeasibilityOfPricesPartIII §5.14(e)).

*Needs:* PressureLawsAndTaggedPackets §1.6; SimultaneousFeasibilityOfPricesPartIII §§3.8, 4.12 and 5.14.

### 1.2 Peeling a state; surveys

**(a) Peeling a state.** Prove: if D is ready, S is a state and A, B are cold blocks with Has_(w_S)(slots of A ⊔ B), there is a state V with a receipt from w_S to w_V on the slots of A such that cold_S(A) + cold_V(B) ≤ cold_S(A ⊔ B).

**(b) Surveys.** Let a, b be bundles on shapes α, β, f and g maps on their labels, x, y draws of their slots with disjoint boxes in box_U, and r, s reals; read_r(a, f) is the read block of a reading f at depth r from starts 0 (SimultaneousFeasibilityOfPrices §1.4(b)). Prove that film(read_r(a, f), x) = tray(box x) + (f∘β_x)@r and block_U(read_r(a, f) ⊔ read_s(b, g), (x, y)) = foot_U + (f∘β_x)@r + (g∘β_y)@s; and that, if V models U, this test is good on τ_U and its price is the cold price of read_r(a, f) ⊔ read_s(b, g) in w_V.

Route.
- (a) Draft a draw x of the slots of A from S in an expansion T (SimultaneousFeasibilityOfPricesPartIII §5.14(d)). The peel cut of x is sound at T by 1.1(a), so with the draft it is a deal; a side U of T holds a draw y of the slots of B in keep, and the deal gives the pair (S, post_T, U), that post_T is a state, and the receipt (SimultaneousFeasibilityOfPricesPartIII §5.14(e)). Conclude by 1.1(d).
- (b) A read block starts every slot at 0 and reads f at depth r, so its film is the starts, tray(box x), plus the pulled-back read (f∘β_x)@r; base_U(c) + tray(c) = foot_U for c ⊆ box_U; models price blocks (SimultaneousFeasibilityOfPricesPartIII §4.12(a)).

Status: T1; proved in the collection's Lean development. Locators: OAI26lib IPC/Peel.lean (Stage.State.peel), IPC/Survey.lean (Draw.film_read, survey, Model.survey).

**Checks.**
- *The full price of a bundle.* For r = 1 and f the identity, (b) identifies the cold price of read_1(a, id), which is full(a) (SimultaneousFeasibilityOfPrices §1.4(c)), with p_(τ_U)(foot_U + β_x@1) = H_U(foot_U; β_x), the formula of SimultaneousFeasibilityOfPricesPartIII §4.12(b). With f constant the read adds nothing, a constant map being determined by every test (PressureLawsAndTaggedPacketsPartIV §1.1(o)): the film is equivalent to tray(box x) and the block to foot_U, of price 0.

*Needs:* §1.1; SimultaneousFeasibilityOfPricesPartIII §§2.6, 3.8, 4.12 and 5.14; PressureLawsAndTaggedPacketsPartIV §1.1 (for the Check only).

### Examples

- *Peeling a read block.* For A = read_1(a, id) and B = read_1(b, id) with A ⊔ B available at a state S, 1.2(a) and 1.2(b) give full(a) + cold_V(read_1(b, id)) ≤ cold_S(read_1(a, id) ⊔ read_1(b, id)): the joint full price is at least the price of a plus the price of b after a has been peeled.
- *Peeling nothing.* With A the noop block of the empty context, the state V of 1.2(a) may be S itself and the inequality is cold_S(B) ≤ cold_S(B).

### Dependencies

1.1 needs PressureLawsAndTaggedPackets §1.6. 1.2 needs 1.1, and PressureLawsAndTaggedPacketsPartIV §1.1(o) for its Check. The two sections also use the family's suppliers: 1.1 uses SimultaneousFeasibilityOfPrices §§1.4 and 3.11, SimultaneousFeasibilityOfPricesPartIII §§3.8, 4.12 and 5.14 and ActivationOfProjectedProducts §§2.3, 3.7, 3.8 and 4.10, and its second Check SimultaneousFeasibilityOfPrices §5.18(a); 1.2 uses SimultaneousFeasibilityOfPrices §§1.4 and 3.11 and SimultaneousFeasibilityOfPricesPartIII §§2.6, 3.8, 4.12 and 5.14.

## Layer 2: slides, lights and bundles of tickets

Bids for moving the reads of a box of tickets, the lights of a draw on K × I, a data-processing bound for trace prices, and the wire, difference and image bounds for bundles of non-hero tickets at a sound stage.

### 2.3 Slides

Let T be a stage.

**(a)** The error werr of every slot of the wallets (a port or an auxiliary) is ≥ 0, and we(a) ≥ 0 for every bundle a: this is SimultaneousFeasibilityOfPrices §5.18(f), cited.

**(b)** Prove: if T is sound, a ⊆ box_T and |d| ≤ 1, then Bid_(τ_T)(base_T(a) + tray(a, d); Σ_(t∈a)(d·wrate(t) + werr(t))).

**(c)** Let x be a draw of a bundle a on α with box(x) ⊆ box_T. Prove: β_x ≤ foot_T; β_x ≤ base_T(s) for every set s of tickets disjoint from box(x); foot_T ≤ base_T(box x) + β_x; if T is safe, base_T(box x) + β_x@d is good for every real d; if T is sound and |d| ≤ 1, τ_T bids d·wr(a) + we(a) for that test, and its price is at most that.

Route.
- (a) A key slot's error is its stamp's, ≥ 0, and an auxiliary slot's is dust (SimultaneousFeasibilityOfPrices §3.11(a)).
- (b) Induction on a. For a = ∅ the test is foot_T, good with value 0. Adding a ticket t ∉ a: the slide of t is good, its depth-0 form being foot_T (ActivationOfProjectedProducts §3.8(d)–(e)), and t is linear, so p(slide_T(t, d)) ≤ d·wrate(t) + werr(t) (SimultaneousFeasibilityOfPricesPartIII §3.8). Stitch this bid with the bid for a (ActivationOfProjectedProducts §3.8(a)): the depth-0 reads of base_T(a ∪ {t}) are held by both tests; t@d is read at depth d by the first and held at depth 0 by the second; the tickets of a are read at d by the second and held at 0 by the first.
- (c) tray(box x, d) and β_x@d are each ≤ the other, the beam being the tickets' signals through the coordinate isomorphism of a (SimultaneousFeasibilityOfPricesPartIII §4.12(e)); base_T(c) + tray(c) = foot_T for c ⊆ box_T; goodness transfers from foot_T, the depth-0 forms being known from each other; the bid is (b) for box(x), lowered by β_x@d ≤ tray(box x, d); a bid bounds the price of a good test (ActivationOfProjectedProducts §3.8(a)).

Status: T1; proved in the collection's Lean development. Locators: OAI26lib IPC/Slide.lean (err_nn, we_nn, Sound.slide_many, at_zero, at_side, reset, slide_good, slide, slide_price).

**Checks.**
- *One ticket is linearity.* For a = {t}, (b) is the linearity of t (SimultaneousFeasibilityOfPricesPartIII §3.8) at the same d, with the same bound d·wrate(t) + werr(t); for a = ∅ it is the bid 0 for the good foot.
- *Depth 0.* At d = 0 the test of (c) is base_T(box x) + β_x, which is ≤ foot_T and ≥ foot_T, so its price is 0, and the bound we(a) of (c) is consistent with (a): 0 ≤ we(a).

*Needs:* PressureLawsAndTaggedPackets §1.6; SimultaneousFeasibilityOfPricesPartIII §§3.8 and 4.12.

### 2.4 Lights and data processing for trace prices

**(a)** Let τ be a trace, A an exact test with all depths 0, x and y signals valued in Label(K × I) for a shape K × I, G a good test with G@0 ≤ A + x ≤ G@0, y live at A, and p a real with Bid_τ(A + x@(−1) + right x; p). Prove that H_τ(G; right x − right y) ≤ H_τ(G; x − y) + p.

**(b) Lights.** For a draw x of a bundle a on K × I with box(x) ⊆ box_T, put L(s, d) = base_T(box x) + β_x@s + (right β_x)@d and h = H_T(foot_T; right β_x). Prove: if T is safe, L(s, d) is good for all reals s, d; if T is sound, |s| ≤ 1 and s ≤ d, then p_T(L(s, d)) ≤ s·wr(a) + we(a) + (d − s)·h; in particular p_T(L(−1, 0)) ≤ −wr(a) + we(a) + h; and h ≤ p_T(L(−1, 0)) + wr(a) + we(a).

**(c) Data processing for a homomorphism.** Let τ be a trace, F and F′ abelian groups, φ : F → F′ a group homomorphism (Mathlib `AddMonoidHom`), A an exact test with all depths 0, x, y : Ω → F signals, G a good test with G@0 ≤ A + x ≤ G@0, y live at A, and p a real with Bid_τ(A + x@(−1) + (φ∘x)@0; p). Prove that H_τ(G; φ∘x − φ∘y) ≤ H_τ(G; x − y) + p. Statement (a) is the case F = Label(K × I), F′ = Label(I), φ = right.

Route.
- (c) x is live at G, since x ≤ A + x ≤ G@0, and so is y, being live at A ≤ G@0; hence x − y and φ∘x − φ∘y = φ∘(x − y) (Mathlib `map_sub`) are live at G, functions of live signals being live (ActivationOfProjectedProducts §3.8(d)). As y is live at A, which has depths 0 and lies in the bid's test, y is appended to it at depth 0 at no cost: Bid_τ(A + x@(−1) + (φ∘x)@0 + y; p). Stitch the bid H_τ(G; x − y) for G@0 + (x − y)@1 (ActivationOfProjectedProducts §4.11(a)) with this one into A + (x − y)@0 + (φ∘(x − y))@1 (ActivationOfProjectedProducts §§2.3(d) and 3.8(a)): A lies below both tests and has depths 0; (x − y)@0 comes from depth 1 on the left and depth −1 on the right, where x@(−1) is read and y@(−1) ≤ y@0 (PressureLawsAndTaggedPacketsPartIV §1.1(o)); (φ∘(x − y))@1 comes from depth 1 on the left, φ∘(x − y) being a function of x − y, and depth 0 on the right, where φ∘x is read and φ∘y ≤ y. Append y at depth 0 once more and lower to G@0 + (φ∘x − φ∘y)@1, using G@0 ≤ A + x and x ≤ (x − y) + y. The resulting bid H_τ(G; x − y) + p bounds H_τ(G; φ∘x − φ∘y), G being good and φ∘x − φ∘y live at it (ActivationOfProjectedProducts §§3.8(a) and 4.11(a)).
- (a) is (c) at φ = right, an additive map of label groups.
- (b) Goodness by 2.3(c), (right β_x)@d being a read of a signal live at the foot. Upper bound: the bid of 2.3(c) at s, extended by (right β_x)@d over a test that holds (right β_x)@s and is known from foot_T, right β_x being live at foot_T, at cost (d − s)·h (ActivationOfProjectedProducts §4.11(b)); then the bid bounds the price. Lower bound: stitch the bid of the good L(−1, 0) at its price with that of base_T(box x) + β_x@1 at wr(a) + we(a) (2.3(c) at d = 1) into foot_T + (right β_x)@1: base_T(box x) lies below both and has depths 0; β_x@0 comes from depths −1 and 1, and foot_T ≤ base_T(box x) + β_x (2.3(c)); (right β_x)@1 comes from depth 0 on the left and 1 on the right, as (right β_x)@1 ≤ β_x@1. The bid p_T(L(−1, 0)) + wr(a) + we(a) bounds h, foot_T being good and right β_x live at it (ActivationOfProjectedProducts §4.11(a)).

Comparison. (c) is the trace-price counterpart of the second statement of the section *Entropy of products of independent labels in groups*, which PressureLawsAndTaggedPacketsPartV adds at the end of EntropyAndSourceCoding Layer 1: with the label B trivial and X, −Y in the places of Y, X, that statement reads H(φ(X − Y)) + H(X) ≤ H(X − Y) + H(φ(X)) for independent X, Y in an abelian group and a homomorphism φ. Here p stands for H(φ∘x) − H(x), as the bound of (b) shows for φ = right. H is a trace price, not a Shannon entropy, and the route uses the price laws only: the Shannon statement is named for comparison, not applied.

Status: (a), (b) T1, proved in the collection's Lean development; (c) T1. Locators: OAI26lib IPC/DPI.lean (dpi, light_good, light, light_lower, light_price).

**Checks.**
- *An injective φ costs nothing.* If φ is injective, φ∘x@0 and x@0 are each ≤ the other, so A + x@(−1) + (φ∘x)@0 and A + x have the same reads up to the order; the latter is ≤ G@0 and ≥ G@0, hence good with price 0, and p = 0 is a bid. (c) then gives H_τ(G; φ∘x − φ∘y) ≤ H_τ(G; x − y), which is an equality, each of φ∘(x − y) and x − y being a function of the other (ActivationOfProjectedProducts §4.11(c)).
- *The zero homomorphism.* For φ = 0 the conclusion is 0 ≤ H_τ(G; x − y) + p for every bid p of A + x@(−1). Every such bid has p ≥ −H_τ(G; x): stitching A + x@(−1) with G@0 + x@1 gives a test above G@0, which is good with price 0. When −H_τ(G; x) is itself a bid, the conclusion is H_τ(G; x) ≤ H_τ(G; x − y). This happens at the start trace τ = start(s ∪ s′) of disjoint finite sets s, s′ of roots, with A = Σ_(r∈s′) r@0, x the joint signal of the roots of s and y any signal of the roots of s′, which is live at A (ActivationOfProjectedProducts §4.9(c)): G@0 = A + x is the foot of the roots at depth 0, reads of the roots at depths t(r) have price Σ_r t(r)·e(r) (ActivationOfProjectedProducts §4.9(b)), so H_τ(G; x) = Σ_(r∈s) e(r) and p_τ(A + x@(−1)) = −Σ_(r∈s) e(r) is a bid. For s = {r} with e(r) = log 2 the bid is −log 2 ≈ −0.693147 and the conclusion reads log 2 ≤ H_τ(G; x − y), the counterpart of H(X) ≤ H(X − Y) for independent X, Y.
- *The two light bounds agree.* At (s, d) = (−1, 0) the upper bound of (b) is −wr(a) + we(a) + h and the lower bound gives h − wr(a) − we(a) ≤ p_T(L(−1, 0)); the two leave a window of width 2we(a), which is ≥ 0 by 2.3(a).

*Needs:* §2.3; PressureLawsAndTaggedPackets §1.6; PressureLawsAndTaggedPacketsPartIV §1.1; SimultaneousFeasibilityOfPricesPartIII §§3.8 and 4.12; Mathlib `AddMonoidHom`, `map_sub`.

### 2.5 Bundles of non-hero tickets

Let D be ready, T a sound stage, a a bundle on α without hero ports, x, y, z draws of its slots in box_T, and f a seat of fuel whose root is off τ_T.

**(a)** For α-signals u, v live at foot_T with u typed, and an injective homomorphism h of α into a shape β: wire_T(f; u, v) ≤ wire_T(f; h∘u, h∘v). This holds when T is only safe.

**(b)** If box(x) ∩ box(y) = ∅: wire_T(f; β_y, β_x) ≤ wr(a) + we(a).

**(c)** If vol α ≤ M and box(z) is disjoint from box(x) and from box(y): H_T(foot_T; β_x − β_y) ≤ wr(a) + 3we(a) + 7fee(vol α).

**(d)** If α = K × I, vol α ≤ M and the three boxes are pairwise disjoint: H_T(foot_T; right β_x − right β_y) ≤ H_T(foot_T; right β_x) + 4we(a) + 7fee(vol α).

**(e)** If α = K × I and box(x) ∩ box(y) = ∅: wire_T(f; right β_y, right β_x) ≤ H_T(foot_T; right β_x) + 2we(a).

Route.
- (a) h∘v − T_f(h∘u) and h∘(v − T_f u) differ negligibly, T commuting with homomorphisms on typed signals (SimultaneousFeasibilityOfPricesPartIII §4.13(a)), so they have the same H; both are live at foot_T + f (SimultaneousFeasibilityOfPricesPartIII §3.9(e)); and H(w) ≤ H(h∘w) for the injective h, w being a function of h∘w (ActivationOfProjectedProducts §4.11(c)).
- (b) Apply (a) to the coordinate isomorphism of a; the wire of a product is at most the sum of the wires of its factors (SimultaneousFeasibilityOfPricesPartIII §4.13(e)); at a slot the factor is H(x_i − T_f y_i), at most the rate plus the error of its port, by absorption of distinct tickets of a non-hero port in a sound stage (SimultaneousFeasibilityOfPricesPartIII §3.8); the sum is wr(a) + we(a).
- (c) Replace foot_T by the equivalent base_T(box z) + β_z (2.3(c)). The triangle estimate (SimultaneousFeasibilityOfPricesPartIII §4.13(d), at a seat of fuel off τ_T, with vol α ≤ M ≤ H) bounds H(β_x − β_y) by H(β_z − T β_x) + H(β_z − T β_y) + p_T(base_T(box z) + β_z@(−1)) + 7fee(vol α) ≤ 2(wr(a) + we(a)) + (−wr(a) + we(a)) + 7fee(vol α), by (b) twice and 2.3(c) at d = −1.
- (d) 2.4(a) with A = base_T(box x), G = foot_T, the bid of L(−1, 0) at its price, and y, whose beam is ≤ base_T(box x) (2.3(c)) and so live at A; then (c) and 2.4(b): (wr(a) + 3we(a) + 7fee(vol α)) + (−wr(a) + we(a) + H(right β_x)).
- (e) T_f(right β_y) and right(T_f β_y) differ negligibly (SimultaneousFeasibilityOfPricesPartIII §4.13(a)). Apply 2.4(a) on τ_T^f with A = base_T(box x) + f, G = foot_T + f, the signals β_x and T_f β_y (live at β_y + f, hence at A), and the bid of L(−1, 0) + f at the price of L(−1, 0), a fresh seat at depth 0 being free (ActivationOfProjectedProducts §5.13(c)); then (b) and 2.4(b): (wr(a) + we(a)) + (−wr(a) + we(a) + H(right β_x)).

Status: T1; proved in the collection's Lean development. Locators: OAI26lib IPC/Plank.lean (Safe.wire_equiv, Sound.bundle, Sound.bundle_diag), IPC/Shadow.lean (Sound.shadow, Sound.image).

**Checks.**
- *A draw against itself.* (c) does not ask box(x) ∩ box(y) = ∅ and allows x = y. Then the left side is H of the constant 0, which is 0 (ActivationOfProjectedProducts §4.11(c)), and the right side is ≥ 0: by (b) for the disjoint draws z, x, wr(a) + we(a) ≥ wire_T(f; β_z, β_x) ≥ 0, and we(a), fee(vol α) ≥ 0.
- *One-slot bundles.* For a the one-key bundle of a non-hero port t, (b) is the absorption bound rate(t) + err(t) of two distinct tickets at t, and (c) is the bound rate(t) + 3err(t) + 7fee(vol t) through which SimultaneousFeasibilityOfPricesPartIII §5.15 derives the diagonal law diff(one t, one t) ≤ rate(t) + G·(err(t) + fee(vol t)) of SimultaneousFeasibilityOfPrices §3.12(d), using G ≥ 7.

*Needs:* §§2.3 and 2.4; SimultaneousFeasibilityOfPricesPartIII §§2.4, 2.6, 3.8, 3.9, 4.12 and 4.13; SimultaneousFeasibilityOfPricesPartIII §5.15 (for the second Check only).

### Examples

- *Lights of a one-key bundle.* For a the one-key bundle of a port t on K × I with stamp rate r and error ε, and x a ticket of t in box_T at a sound T, 2.4(b) gives p_T(base_T({x}) + x@(−1) + (right x)@0) ≤ −r + ε + H_T(foot_T; right x) and H_T(foot_T; right x) ≤ p_T(base_T({x}) + x@(−1) + (right x)@0) + r + ε.
- *Data processing with a projection to a factor.* For F = A₁ × A₂ and φ the first projection, 2.4(c) bounds H(G; x₁ − y₁) by H(G; x − y) plus a bid for A + x@(−1) + x₁@0.

### Dependencies

2.3 needs PressureLawsAndTaggedPackets §1.6. 2.4 needs 2.3, PressureLawsAndTaggedPackets §1.6, PressureLawsAndTaggedPacketsPartIV §1.1 and Mathlib `AddMonoidHom` and `map_sub`; its clause (c) uses no stage, shape or bundle. 2.5 needs 2.3 and 2.4. Each section also uses the family's suppliers: 2.3 uses SimultaneousFeasibilityOfPrices §§1.4, 3.11 and 5.18, SimultaneousFeasibilityOfPricesPartIII §§3.8 and 4.12 and ActivationOfProjectedProducts §§3.7 and 3.8; 2.4 uses SimultaneousFeasibilityOfPrices §§1.1, 1.4 and 3.11, SimultaneousFeasibilityOfPricesPartIII §§3.8 and 4.12 (in its clause (b)) and ActivationOfProjectedProducts §§2.3, 3.8 and 4.11, and its second Check ActivationOfProjectedProducts §4.9, clauses (b) and (c); 2.5 uses SimultaneousFeasibilityOfPrices §§1.1, 1.4, 1.5 and 3.11, SimultaneousFeasibilityOfPricesPartIII §§2.4, 2.6, 3.8, 3.9, 4.12 and 4.13 and ActivationOfProjectedProducts §§4.11 and 5.13, and its second Check SimultaneousFeasibilityOfPrices §3.12(d) and SimultaneousFeasibilityOfPricesPartIII §5.15.

## Layer 3: production of sibling copies

A production press takes n copies of a bundle a on K × I, freezes the part of each copy that a blueprint reads, and issues n new tickets of one port, each carrying the kernel part (left) or the image part (right) of its copy. The tickets are linear, absorb each other, and compare with a further copy through minusK, minusI and the wire; so a state can always produce.

### 3.6 Panels

Let l be a lot, I a finite set and x a draw of the I-fold product of l: its components x_i are draws of l with pairwise disjoint boxes (SimultaneousFeasibilityOfPricesPartIII §3.8). Define boxes(s) = ∪_(i∈s) box(x_i) for s ⊆ I, so that boxes(I) = box(x) and tray(boxes s) = Σ_(i∈s) tray(box x_i). For an embedding e of a finite set J into I, the *slice* of x by e is the draw of the J-fold product with components x_(e(j)); its box is boxes(e(J)), which is box(x) for a permutation. For a cold block A and such an x on the slots of A, define batch(s) = Σ_(i∈s) film(A, x_i) and panel_T(s) = base_T(boxes s) + batch(s). For every draw y of the slots of A, film(A, y)@0 ≤ tray(box y), the reads of a film being functions of its tickets' signals; so batch(s)@0 ≤ tray(boxes s), and panel_T(s)@0 ≤ foot_T when box(x) ⊆ box_T.

API:
- boxes is monotone and additive over disjoint unions of index sets; boxes(∅) = ∅; boxes({i}) = box(x_i); boxes(s) and boxes(s′) are disjoint for disjoint s, s′.
- The slice by the composite of two embeddings is the slice of the slice; the slice by a permutation of I has box box(x).
- panel_T(∅) = foot_T; for i ∉ s, base_T(boxes s) = base_T(boxes(s ∪ {i})) + tray(box x_i), so panel_T(s ∪ {i}) is panel_T(s) with the depth-0 reads tray(box x_i) replaced by film(A, x_i).

**(a) Patching.** Prove: for a stage T, disjoint a, b ⊆ box_T and exact tests X, Y with X@0 ≤ tray(a) and Y@0 ≤ tray(b), Bid_T(base_T(a) + X; u) and Bid_T(base_T(b) + Y; v) give Bid_T(base_T(a ∪ b) + X + Y; u + v).

**(b)** If S models T and box(x) ⊆ box_T, then for every s ⊆ I with #s = m, panel_T(s) is good and p_T(panel_T(s)) = cold_S(A^m).

**(c)** Under (b), for i ∉ s: p_T(panel_T(s ∪ {i})) ≤ cold_S(A) + p_T(panel_T(s)).

**(d)** Under (b), if #I = n ≥ 2, then for every i ∈ I: p_T(panel_T(I \ {i})) ≤ cold_S(A^n) − cold_S(A) + loss_S(A, n), where loss_S(A, n) = max(0, cold_S(A^(n−2)) + 2cold_S(A) − cold_S(A^n)) is the loss of SimultaneousFeasibilityOfPrices §3.12(a).

**(e)** Under (b), for an exact test X with X@0 ≤ tray(box x_i) and Bid_T(base_T(box x_i) + X; c): Bid_T(base_T(box x) + batch(I \ {i}) + X; p_T(panel_T(I \ {i})) + c).

Route.
- (a) base_T(a) = base_T(a ∪ b) + tray(b), and symmetrically; stitch (ActivationOfProjectedProducts §§2.3(d) and 3.8(a)): base_T(a ∪ b) is held at depth 0 by both tests, X is read at its own depths by the first and held at 0 by the second, Y conversely.
- (b) Enumerate s by an embedding of an m-element set; panel_T(s) is the block of A^m on that slice, and models price blocks (SimultaneousFeasibilityOfPricesPartIII §4.12(a)).
- (c) The block of A on x_i has a bid at cold_S(A); apply (a) to film(A, x_i) and batch(s), whose depth-0 forms lie below their trays, with (b); then the bid bounds the price.
- (d) Pick j ≠ i; s′ = I \ {i, j} has n − 2 elements; by (c) and (b) the price is at most cold_S(A) + cold_S(A^(n−2)) ≤ cold_S(A^n) − cold_S(A) + loss_S(A, n), since the loss is at least cold_S(A^(n−2)) + 2cold_S(A) − cold_S(A^n).
- (e) (a) with (b).

Status: T1; proved in the collection's Lean development. Locators: OAI26lib IPC/Slice.lean (boxes, tray_boxes, boxes_insert, slice, slice_box, perm_box), IPC/Patch.lean (Stage.pair_patch, batch, panel, panel_stamp, panel_model, panel_insert, panel_erase, bid_erase).

**Checks.**
- *Two copies.* For n = 2, I \ {i} has one element and (b) gives p_T(panel_T(I \ {i})) = cold_S(A). A^0 is the empty product, of cold price 0 (SimultaneousFeasibilityOfPrices §5.18(a)), so loss_S(A, 2) = max(0, 2cold_S(A) − cold_S(A²)) and the bound of (d) is max(cold_S(A), cold_S(A²) − cold_S(A)) ≥ cold_S(A): (d) is an equality when 2cold_S(A) ≥ cold_S(A²).
- *The empty panel.* For s = ∅, panel_T(∅) = foot_T, of price 0, and (b) gives cold_S(A^0) = 0, as the wallet of a state has (LocalCore at the empty context, SimultaneousFeasibilityOfPrices §3.12(d)).

*Needs:* PressureLawsAndTaggedPackets §1.6; SimultaneousFeasibilityOfPricesPartIII §§3.8 and 4.12.

### 3.7 The production press

Let a be a bundle on K × I, ε ∈ {kernel, image} and n ∈ ℕ. Define a *press* as a draw x of the n-fold product of the slots of a, a serial number and a market stage S_m. In the wallet w_(S_m) put b = proj(a), score = cold(blueprint(a, ε)), full = cold(blueprint(a, ε)^n) and loss = loss(blueprint(a, ε), n) (SimultaneousFeasibilityOfPrices §§1.4(c), 3.12(a)); blueprint(a, kernel) reads the image of a at depth 1 from start 0, and blueprint(a, image) reads it at depth 0 from start −1.
- The *press stamp* has the serial as identifier, is not a hero, has no source, has rate b (image) or wr(a) − b (kernel), and error fines = G·(loss + we(a) + dust). The *press port* is (I, this stamp) for the image and (K, this stamp) for the kernel.
- For i < n: src_i = β_(x_i); freeze_i = src_i@(−1) (image) or (right src_i)@1 (kernel); out_i = right src_i (image) or left src_i (kernel); tile_i(d) = freeze_i + out_i@d and tile_i = tile_i(0); ticket_i is the ticket at the key of the press port with signal out_i, location y and number i.
- The *press cut* takes box(x), gives {ticket_i : i < n}, opens no props and freezes Σ_i freeze_i; rest_i = panel_T({0, …, n − 1} \ {i}) for the blueprint (3.6).
- The press *fits* a stage T if S_m models T (so D is ready and T is sound, SimultaneousFeasibilityOfPricesPartIII §3.10), box(x) ⊆ box_T, no ticket of T is on the press port, a has no hero port, vol(K × I) ≤ M and n ≥ 2.

**(a)** Prove: i ↦ ticket_i is injective and the give holds n tickets of the press port; freeze + tray(give) = Σ_i tile_i; the foyer is τ_T, tape = base_T(box x) + Σ_i tile_i, and post_T carries the step of τ_T by (freeze, hold).

**(b)** Prove: loss ≥ 0, fines ≥ 0, and loss + 5we(a) + dust ≤ fines.

Route. (a) The numbers separate the tickets; the rest is the definitions. (b) loss is a maximum with 0; loss, we(a), dust ≥ 0 (2.3(a)) and G ≥ 5, so G·loss ≥ loss, G·we(a) ≥ 5we(a) and G·dust ≥ dust.

Status: definitions and T1. Locators: OAI26lib IPC/Press.lean (Press, b, score, full, loss, stamp, port, src, freeze, out, tile, ticket, cut, inj, stock_give, freeze_tray, loss_nn, fines, fines_nn, foyer, tape, post, rest, Fit).

**Checks.**
- *The two depth conventions.* For the image, tile_i = src_i@(−1) + (right src_i)@0 and the film tray(box x_i, −1) + (right src_i)@0 of blueprint(a, image) on x_i are each ≤ the other (starts −1 on every slot, the image read at 0); for the kernel, tile_i = (right src_i)@1 + (left src_i)@0 and the film tray(box x_i) + (right src_i)@1 of blueprint(a, kernel) are each ≤ the other (3.8(a)). Exchanging the freezes, so that the kernel froze src_i@(−1), fails: take K the empty shape, so that left src_i is constant and right src_i carries src_i; the tile would then be equivalent to src_i@(−1), which does not determine a nonconstant src_i at depth 1, so it is not ≥ the kernel film, and the tape would not be ≥ the panel priced full in 3.8(b).
- *A computed instance.* For n = 2, S_m a state and a the one-key bundle of a port t on K × I with stamp rate r and error ε (so wr(a) = r, we(a) = ε): the press cut takes the two tickets of x and gives ticket_0 and ticket_1 of the press port; the empty product has cold price 0 in the wallet of a state, so fines = G·(max(0, 2score − full) + ε + dust); the kernel stamp has rate r − b and the image stamp rate b.

*Needs:* §§2.3 and 3.6; SimultaneousFeasibilityOfPricesPartIII §§3.8, 3.10, 4.12 and 5.14.

### 3.8 Tiles and the charge of a press

Let film_i = film(blueprint(a, ε), x_i).

**(a)** Prove: film_i = tray(box x_i, σ) + (right src_i)@ρ with (σ, ρ) = (−1, 0) for the image and (0, 1) for the kernel; tile_i(d) ≤ src_i@(−1) + (right src_i)@d (image) and tile_i(d) ≤ src_i@d + (right src_i)@1 (kernel); tile_i(0) and film_i are each ≤ the other; tile_i(d)@0 ≤ tray(box x_i) ≤ tile_i(0)@0.

**(b)** Prove: if the press fits T, its cut is feasible at T, post_T is safe, τ_T is ready for (freeze, hold), charge = full, and each rest_i is good with p_T(rest_i) ≤ full − score + loss; and then, for every stage U that S_m models and at which the cut is feasible, the press fits U.

Route.
- (a) Depths and 2.3(c); for the kernel, src_i ≤ left src_i + right src_i and (right src_i)@0 ≤ (right src_i)@1.
- (b) The given tickets are new, owned (their port has no source), typed (parts of a typed beam, SimultaneousFeasibilityOfPricesPartIII §4.12(e)) and located at the root y; there are no props; out and recover by (a) at depth 0. The tape and panel_T({0, …, n − 1}), priced full by 3.6(b), are each ≤ the other by (a), so the bids at their prices give charge = full. rest_i by 3.6(b) and (d). The last clause: S_m models U by hypothesis and box(x) ⊆ box_U as take ⊆ box_U; the separation clause of feasibility at U (SimultaneousFeasibilityOfPricesPartIII §5.14), applied to ticket_0, says that no ticket of U is on the press port; and the absence of hero ports, vol(K × I) ≤ M and n ≥ 2 do not depend on the stage and are taken from the fit at T.

Status: T1; proved in the collection's Lean development. Locators: OAI26lib IPC/Tile.lean (film_eq, tile_le, tile_stamp, tray_le, type_src, type_out, feasible, safe, ready, charge, rest_good, rest_price, refit).

*Needs:* §§2.3, 3.6 and 3.7; SimultaneousFeasibilityOfPricesPartIII §§2.4, 3.8, 4.12 and 5.14.

### 3.9 Rotations and switches

**(a)** Prove: if f permutes {0, …, n − 1} and a root permutation π maps the signal of each ticket of x_i to that of the corresponding ticket of x_(f(i)), then π fixes the freeze and maps out_i to out_(f(i)); and if π fixes every taken signal, it fixes the freeze and every given ticket.

**(b)** Prove: if the press fits T, then for all i, j some π is a switch of ticket_i and ticket_j at post_T: a motion of post_T (a root permutation fixing y and the trace of post_T) exchanging the two signals and fixing the signal of every other ticket (SimultaneousFeasibilityOfPricesPartIII §4.11(a)).

Route. (a) Reading a draw commutes with π; reindex the sum. (b) T is symmetric, being sound: x and its slice by the transposition (i j), of the same box, are sent to each other by a motion of T fixing the other tickets (SimultaneousFeasibilityOfPricesPartIII §4.11(a)); apply (a); a motion of T fixing the freeze and the props is one of post_T (SimultaneousFeasibilityOfPricesPartIII §5.14(b)).

Status: T1; proved in the collection's Lean development. Locators: OAI26lib IPC/Carousel.lean (rotate, stable, Fit.swap).

*Needs:* §3.7; SimultaneousFeasibilityOfPricesPartIII §§3.8, 4.11 and 5.14.

### 3.10 Minted tickets are linear

Let the press fit T.

**(a)** Prove: H_T(foot_T; right src_i) = b; for the kernel, score = b; for the image, b ≤ score + wr(a) + we(a).

**(b)** Prove: if base_T(box x) ≤ X, tile_i(d) ≤ X and tile_j ≤ X for every j ≠ i, then freeze + slide_(post_T)(ticket_i, d) ≤ X.

**(c)** Prove: for |d| ≤ 1, Bid_T(base_T(box x_i) + tile_i(d); score + d·rate + 2we(a)), where rate is the press stamp's rate.

**(d)** Prove: each ticket_i is linear in post_T.

Route.
- (a) In a model, proj is the H of the right part of a beam (SimultaneousFeasibilityOfPricesPartIII §4.12(b)). For the kernel, score is the cold price of proj(a, 0, 1), which is proj(a) by definition. For the image: the lower bound of 2.4(b), and p_T(L(−1, 0)) ≤ score, L(−1, 0) lying below the good block of the blueprint.
- (b) Each term of the left side is a term of X: post_T has box keep ∪ give, so freeze + slide_(post_T)(ticket_i, d) = base_T(box x) + tile_i(d) + Σ_(j≠i) tile_j.
- (c) 2.4(b) at (s, d) = (−1, d) for the image and (d, 1) for the kernel, lowered by 3.8(a). Kernel: d·wr(a) + we(a) + (1 − d)·b ≤ b + d·(wr(a) − b) + 2we(a), as we(a) ≥ 0. Image: −wr(a) + we(a) + (d + 1)·b ≤ score + d·b + 2we(a), by (a).
- (d) 3.6(e) with (c) and 3.8(b) gives the bid (full − score + loss) + (score + d·rate + 2we(a)) for a test lying above 1∗freeze + slide_(post_T)(ticket_i, d) by (b); that slide is good, as in 2.3(b), post_T being safe (3.8(b)); 1.1(b) with t = 1 and charge = full gives p ≤ loss + d·rate + 2we(a) ≤ d·rate + fines by 3.7(b).

Status: T1; proved in the collection's Lean development. Locators: OAI26lib IPC/Temper.lean (kernel_score, other_tile, moving, proj, image_score, pulse, linear).

**Checks.**
- *The kernel's bid at d = 1.* For the kernel at d = 1, (c) bounds the price of base_T(box x_i) + (right src_i)@1 + (left src_i)@1, a test with the reads of L(1, 1), by score + rate + 2we(a) = b + (wr(a) − b) + 2we(a) = wr(a) + 2we(a), against the bound wr(a) + we(a) of 2.3(c) for the same reads: the two agree up to we(a). Exchanging the kernel and image rates would make this bound 2b + 2we(a), which fails when wr(a) − we(a) > 2b + 2we(a): the price is at least wr(a) − we(a), since stitching base_T(box x_i) + β_(x_i)@1 with base_T(box x_i) + β_(x_i)@(−1), of price ≤ −wr(a) + we(a) by 2.3(c), gives the foot, of price 0.

*Needs:* §§1.1, 2.3, 2.4, 3.6, 3.7 and 3.8; SimultaneousFeasibilityOfPricesPartIII §§3.8, 4.12 and 5.14.

### 3.11 Siblings absorb each other

Let the press fit T and f be a seat of fuel whose root is off τ_T.

**(a)** Prove: if z is live at foot_(post_T) + f on τ_(post_T)^f and Bid_(τ_T^f)(tape + f + z@1; c), then H_(τ_(post_T)^f)(foot_(post_T) + f; z) ≤ c − full.

**(b)** Kernel, i ≠ j. Prove: foot_T ≤ rest_i; tape ≤ rest_i + (right src_i)@1; Bid_(τ_T^f)(rest_i + f + (src_i − T_f src_j)@1; p_T(rest_i) + wr(a) + we(a)); and Bid_(τ_T^f)(tape + f + (out_i − T_f out_j)@1; p_T(rest_i) + wr(a) + we(a) + dust).

**(c)** Kernel, i ≠ j. Prove: ticket_i absorbs ticket_j in post_T.

**(d)** Image. Prove: for a draw y of the slots of a in box_T disjoint from box(x_i), with right β_y live at the foot of post_T, and f's root off post_T, wire_(post_T)(f; right β_y, out_i) ≤ rate + fines; hence ticket_i absorbs ticket_j for i ≠ j.

**(e)** Prove: the press cut is sound at T.

Route.
- (a) Enlarging by a fresh root commutes with the step and keeps the charge full (ActivationOfProjectedProducts §4.10(e)); then the secant bound with t = 1, as in 1.1(b), for the test foot_(post_T) + f + z@1, which is good on τ_(post_T)^f (post_T is safe by 3.8(b), f is fresh and z is live) and which with 1∗freeze makes tape + f + z@1.
- (b) The films of the other copies contain their trays; tile_i = (right src_i)@1 + left src_i. First bid: rest_i is good (3.8(b)), so rest_i + f has the bid p_T(rest_i) on τ_T^f, a fresh seat at depth 0 (ActivationOfProjectedProducts §5.13(c)); it is known from foot_T + f and contains it (rest_i@0 ≤ foot_T by 3.6, and foot_T ≤ rest_i); foot_T + f is good on τ_T^f, and src_i − T_f src_j is live at it (src_i, src_j ≤ foot_T, and T_f src_j is live at src_j + f, src_j being typed: SimultaneousFeasibilityOfPricesPartIII §§2.4(10) and 4.12(e)); so (src_i − T_f src_j)@1 is appended at cost wire_T(f; src_j, src_i) (ActivationOfProjectedProducts §4.11(b)), which is ≤ wr(a) + we(a) by 2.5(b) for the disjoint siblings x_i, x_j. Second bid: vol I ≤ vol(K × I) ≤ M ≤ H, so the forward rule (SimultaneousFeasibilityOfPricesPartIII §2.6(3)) at (t, b) = (1, 0) for the typed right src_j lets T_f(right src_j)@1 be appended to (right src_j)@1 + f at fee dust, and with it right(T_f src_j)@1, which differs negligibly from it (SimultaneousFeasibilityOfPricesPartIII §4.13(a)); and (right src_j)@1 ≤ tile_j ≤ film_j ≤ rest_i as j ≠ i (3.8(a)). The test now holds left(src_i − T_f src_j)@1, to which (out_i − T_f out_j)@1 is appended at no cost, out being left src and T_f(left src_j) differing negligibly from left(T_f src_j). Lower to tape + f + (out_i − T_f out_j)@1: tape ≤ rest_i + (right src_i)@1 by the second claim, and (right src_i)@1 lies below right(src_i − T_f src_j)@1 + right(T_f src_j)@1.
- (c) (a) with (b) and 3.8(b): p_T(rest_i) + wr(a) + we(a) + dust − full ≤ wr(a) − b + loss + we(a) + dust ≤ rate + fines, as score = b (3.10(a)) and loss + we(a) + dust ≤ fines (3.7(b)).
- (d) Wires do not increase across a feasible cut (SimultaneousFeasibilityOfPricesPartIII §5.14(a)); then 2.5(e) and 3.10(a): b + 2we(a) ≤ b + fines.
- (e) Feasibility by 3.8(b); linearity by 3.10(d); absorption of two tickets of the one port by (c) and (d); the permutation clauses by 3.9.

Status: T1; proved in the collection's Lean development. Locators: OAI26lib IPC/Wedge.lean (live_src, live_out, burn_peel, foot_le_rest, coverage, read_gap, recover, kernel_abs), IPC/Flash.lean (cable, image_abs, sound).

*Needs:* §§1.1, 2.5, 3.6, 3.7, 3.8, 3.9 and 3.10; SimultaneousFeasibilityOfPricesPartIII §§2.4, 2.6, 3.8, 4.12, 4.13 and 5.14.

### 3.12 A further copy; production

**(a)** Prove: if a cut C is feasible at a safe stage T and u is live at foot_T and at the foot of post_T, then H_(post_T)(foot_(post_T); u) ≤ H_T(foot_T; u).

**(b)** Prove: for a kernel press fitting T, right src_i is public on the trace of post_T.

**(c)** Prove: for every trace τ, G good on τ, x live at G and y public on τ, H_τ(G; x + y) ≤ H_τ(G; x).

**(d)** Let the press fit T, V model post_T and y be a draw of the slots of a in keep; one is the one-key bundle of the press port. Prove: for the kernel, minusK_(w_V)(a, one) ≤ wr(a) + fines + G·fee(vol(K × I)); for the image, minusI_(w_V)(one, a) and wire_(w_V)(a, one) are ≤ rate + fines + G·fee(vol(K × I)).

**(e)** Prove: if the press fits T, S_m drafts x in T and Has_(w_(S_m))(n copies of the slots of a ⊔ the slots of a), then post_T is a state and Production(w_(S_m), a, ε, n, w_(post_T), press stamp) (SimultaneousFeasibilityOfPrices §3.12(b)).

**(f) Production at a state.** Prove: if D is ready, S is a state, a is a bundle on K × I without hero ports, vol(K × I) ≤ M, n ≥ 2 and Has_(w_S)(slots of blueprint(a, ε)^(n+2)), there are a state V and a stamp s with Production(w_S, a, ε, n, w_V, s).

Route.
- (a) The bound of SimultaneousFeasibilityOfPricesPartIII §5.14(a) after a feasible cut at a safe stage, for X = foot_T@0 + u@1 and Y = foot_(post_T) + u@1: both are good, tray(take) ≤ foot_T ≤ X, and Y ≤ X + tray(give) because foot_(post_T) = hold = base_T(take) + tray(give) ≤ foot_T + tray(give).
- (b) right src_i is frozen at depth 1 > 0, and frozen reads at positive depth become public after the step (ActivationOfProjectedProducts §4.10(d)).
- (c) y@1 is appended to the empty test at fee 0, so x + y, a function of the pair (x, y), is read at depth 1 at no cost over G@0 + x@1; then the first bound of ActivationOfProjectedProducts §4.11(c).
- (d) Take i ≠ j, possible as n ≥ 2. Kernel: in post_T, minusK = H(β_y − zip(out_i, 0)) (SimultaneousFeasibilityOfPricesPartIII §4.12(b)), and β_y − zip(left src_i, 0) = (β_y − src_i) + zip(0, right src_i); (c) and (b), then (a) back to T; 2.5(c) for the draws y, x_i, x_j: wr(a) + 3we(a) + 7fee ≤ wr(a) + fines + G·fee, as 3we(a) ≤ fines (3.7(b)) and 7 ≤ G. Image: minusI = H(right src_i − right β_y); (a); 2.5(d): b + 4we(a) + 7fee ≤ rate + fines + G·fee, as rate = b and 4we(a) ≤ fines. Wire: it is wire_(post_T) at the fresh fuel of post_T (SimultaneousFeasibilityOfPricesPartIII §4.12(c)), ≤ rate + fines by 3.11(d).
- (e) With the draft the press cut is a deal (3.11(e)); a side U of T holds the further copy in keep (SimultaneousFeasibilityOfPricesPartIII §5.14(e)); the pair gives that w_(post_T) is priced on post_U and that the press fits U (3.8(b)). Production's move is the deal's receipt; the mint is the n new tickets of a sourceless non-hero port on which S_m had none (SimultaneousFeasibilityOfPricesPartIII §5.14(e)); the rate and the error hold by definition; the three bounds are (d) at U.
- (f) Use n + 1 of the n + 2 copies; draft from S (SimultaneousFeasibilityOfPricesPartIII §5.14(d)); the press with S as market and, as serial, one more than the largest identifier of the ports of the tickets of T (so that no ticket of T is on the press port) fits T; apply (e).

Status: T1; proved in the collection's Lean development. Locators: OAI26lib IPC/Together.lean (Cut.Feasible.pass, Fit.pub, public_add, Together, kernel, image, wire), IPC/Produce.lean (Press.Fit.produce, Stage.State.produce).

**Checks.**
- *A public signal adds nothing.* For y = c constant, which is public on every trace (a constant map is determined by every test), (c) reads H_τ(G; x + c) ≤ H_τ(G; x), and the reverse holds by (c) for −c; so H is invariant under adding a constant, as ActivationOfProjectedProducts §4.11(c) also gives (each of x and x + c is a function of the other). A version of (c) for y merely live at G would be false: with x constant it would give H_τ(G; y) ≤ H_τ(G; 0) = 0 for every y live at G, which fails as soon as some signal live at G has positive H.
- *Constants.* The budgets of (d) are met with room: kernel wr(a) + 3we(a) + 7fee ≤ wr(a) + fines + G·fee needs 3we(a) ≤ fines and 7 ≤ G; image b + 4we(a) + 7fee ≤ b + fines + G·fee needs 4we(a) ≤ fines and 7 ≤ G; both hold, as fines ≥ loss + 5we(a) + dust ≥ 5we(a) (3.7(b)) and G ≥ 26.

*Needs:* §§2.5, 3.7, 3.8, 3.9, 3.10 and 3.11; SimultaneousFeasibilityOfPricesPartIII §§2.6, 3.8, 4.12 and 5.14.

### Examples

- *Production of image copies of a one-key bundle.* For a the one-key bundle of a non-hero port t on K × I with vol(K × I) ≤ M and n = 2, and a state S with four copies of t available, 3.12(f) gives a state V with two new tickets of a port (I, s) where s has rate proj(a), error at most G·(loss + err(t) + dust), and minusI_(w_V)(one, a) ≤ proj(a) + fines + G·fee(vol(K × I)).
- *The kernel and image presses of one bundle.* The stamp rates are wr(a) − proj(a) and proj(a); they add to wr(a), the rate of the bundle, as the kernel and image of a split of a should.

### Dependencies

3.6 needs PressureLawsAndTaggedPackets §1.6. 3.7 needs 2.3 and 3.6. 3.8 needs 2.3, 3.6 and 3.7. 3.9 needs 3.7. 3.10 needs 1.1, 2.3, 2.4, 3.6, 3.7 and 3.8. 3.11 needs 1.1, 2.5 and 3.6–3.10. 3.12 needs 2.5 and 3.7–3.11; its clauses (a) and (c) need no earlier section of this roadmap. Each section also uses the family's suppliers: 3.6 uses SimultaneousFeasibilityOfPrices §§1.4, 3.11 and 3.12, SimultaneousFeasibilityOfPricesPartIII §§3.8 and 4.12 and ActivationOfProjectedProducts §§2.3 and 3.8, and its first Check SimultaneousFeasibilityOfPrices §5.18(a); 3.7 uses SimultaneousFeasibilityOfPrices §§1.4, 1.5, 3.11 and 3.12 and SimultaneousFeasibilityOfPricesPartIII §§3.8, 3.10, 4.12 and 5.14; 3.8 uses SimultaneousFeasibilityOfPrices §3.12 and SimultaneousFeasibilityOfPricesPartIII §§2.4, 3.8, 4.12 and 5.14; 3.9 uses SimultaneousFeasibilityOfPricesPartIII §§3.8, 4.11 and 5.14; 3.10 uses SimultaneousFeasibilityOfPrices §3.11 and SimultaneousFeasibilityOfPricesPartIII §§3.8, 4.12 and 5.14; 3.11 uses SimultaneousFeasibilityOfPrices §§1.5 and 3.11, SimultaneousFeasibilityOfPricesPartIII §§2.4, 2.6, 3.8, 4.12, 4.13 and 5.14 and ActivationOfProjectedProducts §§3.8, 4.10, 4.11 and 5.13; 3.12 uses SimultaneousFeasibilityOfPrices §§1.4, 1.5, 3.11 and 3.12, SimultaneousFeasibilityOfPricesPartIII §§2.6, 3.8, 4.12 and 5.14 and ActivationOfProjectedProducts §§3.8, 4.10 and 4.11, its clauses (a) and (c) only SimultaneousFeasibilityOfPricesPartIII §5.14 and ActivationOfProjectedProducts §4.11. Cited by Checks only and used by no route: 3.8(a) and 3.8(b), by the Check of 3.7 on the two depth conventions, which compares the tiles with the films and the panel of 3.8 and is not on the Needs line of 3.7, since 3.8 needs 3.7.

## Layer 4: execution of a split

An armed split freezes the image of a draw of a bundle a on K × I together with a fresh seat of fuel at depth −δ and a fresh dummy seat on I with its translate at depth 1, and issues one hero ticket carrying the kernel part with the translated image. Its deck, floor and launch show that the ticket is linear and the cut sound; hot values bound the rebate; comparison triples bound the discrepancy after the split; so a state can always execute.

### 4.13 Armed splits

Define the *serial* of a stage T as one more than the largest identifier of the ports of its tickets (auxiliary slots counting 0), and purse = G·fee(vol(K × I)) ≥ 0. For a bundle a on K × I, define an *armed split* as a serial, a draw x of the slots of a, a seat f of fuel and a seat p of dummy(I).
- Its stamp has the serial as identifier, is a hero, has no source, has rate wr(a) and error we(a) + purse; its port is (K × I, this stamp).
- src = β_x, img = right src, ŷ = T_f img, z = T_f p, out = zip(left src, ŷ); the *head* is the ticket at the port's key with signal out, location y and number 0; m = −δ.
- Its cut takes box(x), gives {head}, opens the props {root f, root p} and freezes img + f@m + p@1 + z@1.
- dues = m·rate(fuel) + 2vol I; deck = foot_T + f + p; spark = H_T(foot_T; img).
- The armed split is *loaded* at T if D is ready, T is sound, box(x) ⊆ box_T, no ticket of T is on its port, the roots of τ_T avoid the props, root f ≠ root p and vol(K × I) ≤ H/4.

**(a)** Prove: if D is ready, T is sound, box(x) ⊆ box_T and vol(K × I) ≤ H/4, some armed split with draw x is loaded at T.

**(b)** Prove: if it is loaded at T, then src, img, p, ŷ and out are typed; on every trace ŷ is live at img + f and z at p + f; the cut is feasible at T; a root permutation fixing the taken signals and each prop fixes the freeze and out; and then, for every sound stage U at which the cut is feasible, the armed split is loaded at U.

Route. (a) Fresh seats f, then p, off the roots of τ_T and root f (ActivationOfProjectedProducts §5.12(d)); the serial of T. (b) The machine laws (SimultaneousFeasibilityOfPricesPartIII §2.4); the props at depth 0 are f + p; freeze and out are known from src, f and p, and recover them, as src = zip(left out, img); fuel and dummy have height 0 (SimultaneousFeasibilityOfPricesPartIII §2.4(5), (7)); the translator commutes with root permutations (SimultaneousFeasibilityOfPricesPartIII §2.4(9)). The last clause: feasibility at U gives box(x) ⊆ box_U, roots of τ_U off the props and, by its separation clause applied to the head, no ticket of U on the port (SimultaneousFeasibilityOfPricesPartIII §5.14); the readiness of D, root f ≠ root p and vol(K × I) ≤ H/4 do not depend on the stage and are taken from the load at T.

Status: definitions and T1. Locators: OAI26lib IPC/Arm.lean (serial, Stage.serial, purse, purse_nn, Arm, stamp, port, src, img, y, z, out, head, m, cut, dues, deck, spark, Loaded, load, type_src, type_img, type_p, type_y, type_out, live_y, live_z, props, feasible, stable, reload).

**Checks.**
- *The sign of the fuel depth.* The forward rule of a ready machine (SimultaneousFeasibilityOfPricesPartIII §2.6(3)) appends T_f(u)@(t + b) to u@t + f@(δ·b) at fee (|t| + |b|)·dust. At (t, b) = (1, −1) it appends ŷ@0 = T_f(img)@0 to img@1 + f@(−δ) at fee 2dust: freezing the fuel at m = −δ is what makes the translated image recoverable from the frozen image (4.16(a) at t = r = 1). For δ ≠ 0 and the fuel frozen at +δ instead, the rule applies to img@1 only with b = 1 and yields ŷ at depth 2, not 0.

*Needs:* §2.3; SimultaneousFeasibilityOfPricesPartIII §§2.4, 2.6, 3.8, 4.12 and 5.14.

### 4.14 The deck

Let the armed split be loaded at T and σ be the foyer, τ_T enlarged by root f and root p.

**(a)** Prove: vol I ≤ H; root f and root p are off τ_T.

**(b)** Prove: for G good on τ_T and reals d, e, G + f@d + p@e is good on σ with the bid p_T(G) + d·rate(fuel) + e·vol I, and at every mode v, (G + f@d + p@e)~ has the bid q_T^v(G̃) + d·rate(fuel) + e·vol I; the deck is good on σ.

**(c)** Prove: for u live at foot_T, u is live at the deck and H_σ(deck; u) = H_T(foot_T; u); for u live at foot_T + f on τ_T^f, H_σ(deck; u) = H_(τ_T^f)(foot_T + f; u); ŷ and z are live at the deck.

**(d)** Prove: src, img ≤ foot_T; p_T(foot_T + img@1) = spark; foot_T + img@d is good; foot_T ≤ Y if base_T(box x), img and out@d are ≤ Y with d ≥ 0; tape = img + f@m + p@1 + z@1 + base_T(box x) + out, and tape ≤ Y if foot_T, f@m, p@1, ŷ and z@1 are ≤ Y.

Route. A fresh seat at depth t keeps a good test good and adds t times its rate (ActivationOfProjectedProducts §5.13(c)); rate(dummy I) = vol I (SimultaneousFeasibilityOfPricesPartIII §2.4(4)); spectators leave H unchanged (ActivationOfProjectedProducts §4.11(d)); 2.3(c); the definitions.

Status: T1. Locators: OAI26lib IPC/Deck.lean (small, prep, boot, good, H, spark, fire, foot, tape).

*Needs:* §§2.3 and 4.13; SimultaneousFeasibilityOfPricesPartIII §§2.4, 3.8, 4.12 and 5.14.

### 4.15 The floor

**(a)** Prove: if D is ready, u is typed on a shape α, v on a shape β and f is a seat of fuel, then T_f zip(u, v) and zip(T_f u, T_f v) differ negligibly.

**(b)** Prove: if the armed split is loaded at T, then spark + dues ≤ charge + 16fee(vol I).

Route.
- (a) The translator commutes up to negligible difference with the two projections of a product on typed signals (SimultaneousFeasibilityOfPricesPartIII §4.13(a)); a signal into a product whose two coordinates differ negligibly from those of another differs negligibly from it, the read of a pair being determined by the reads of its coordinates.
- (b) Step 1: Bid_σ(foot_T + f@m + ŷ + p + z; charge − vol I + dust). Left bid: the tape is good on σ (the cut is feasible at the safe T, 4.13(b), SimultaneousFeasibilityOfPricesPartIII §5.14(a)), so it has the bid charge, and foot_T + f@m + ŷ + p@1 + z@1 ≤ tape (4.14(d), with foot_T ≤ tape at d = 0 and ŷ ≤ out). Right bid: 4.14(b) with G = foot_T, of price 0, at (d, e) = (0, −1) gives Bid_σ(foot_T + f + p@(−1); −vol I); ŷ is appended at no cost, being live at img + f ≤ foot_T + f (4.13(b), 4.14(d)); z@(−1) is appended at fee dust by the forward rule (SimultaneousFeasibilityOfPricesPartIII §2.6(3); vol I ≤ H by 4.14(a)) at (t, b) = (−1, 0) for the typed p, the test holding p@(−1) + f. Stitch: foot_T lies below both and has depths 0; f@m comes from depths m and 0, ŷ from 0 and 0, p and z from 1 and −1.
- Step 2: put w = zip(img, p) and let σ′ be τ_T enlarged by root p. For every d, foot_T + img@d is good on τ_T (4.14(d)), so foot_T + img@d + p@d is good on σ′ with price p_T(foot_T + img@d) + d·vol I (ActivationOfProjectedProducts §5.13(c), root p being off τ_T and rate(dummy I) = vol I); this test and foot_T + w@d are each ≤ the other, so foot_T + w@d is good on σ′ with the same price (ActivationOfProjectedProducts §3.8(e)). At d = 1: p_(σ′)(foot_T + w@1) = spark + vol I.
- Step 3: w is typed (SimultaneousFeasibilityOfPricesPartIII §4.13(a)) and σ is σ′ enlarged by root f, which is off σ′ (4.13, 4.14(a)); so foot_T + w + f@m is good on σ, T_f w is live at w + f (SimultaneousFeasibilityOfPricesPartIII §2.4(10)), and X = foot_T + w + f@m + T_f w is good on σ (ActivationOfProjectedProducts §3.8(e)). T_f w differs negligibly from zip(ŷ, z) by (a), img and p being typed, and zip(ŷ, z) ≤ ŷ + z; so T_f w is appended at depth 0 to the test of step 1 at no cost, and X lies below the result, as w ≤ img + p ≤ foot_T + p. Hence p_σ(X) ≤ charge − vol I + dust.
- Step 4: I × I has volume 2vol I ≤ H, as vol K + vol I ≤ H/4. The trampoline of a ready expedition (SimultaneousFeasibilityOfPricesPartIII §4.13(b)) at I × I for the typed w and the offset b = −1, whose fuel depth is δ·b = m, bounces (SimultaneousFeasibilityOfPricesPartIII §1.3(b)) on σ′ with foot_T as its exact test, foot_T + w being good on σ′ and root f off σ′: p_(σ′)(foot_T + w@1) + m·rate(fuel) ≤ p_σ(X) + fee(2vol I) + 6dust. With steps 2 and 3: spark + vol I + m·rate(fuel) ≤ charge − vol I + dust + fee(2vol I) + 6dust, that is spark + dues ≤ charge + 8dust + 2vol I/G⁶⁴ ≤ charge + 16fee(vol I).

Status: T1. Locators: OAI26lib IPC/Floor.lean (Ready.T_zip, recoup, floor).

**Checks.**
- *The constant.* The route gives spark + dues ≤ charge + 8dust + 2vol I/G⁶⁴, and 8dust + 2vol I/G⁶⁴ ≤ 8fee(vol I) ≤ 16fee(vol I) since dust and vol I are ≥ 0; at vol I = 0 the slack is 8dust against 16dust.

*Needs:* §§4.13 and 4.14; SimultaneousFeasibilityOfPricesPartIII §§1.3, 2.4, 2.6, 3.8, 4.13 and 5.14.

### 4.16 Launch; the head is linear

Let the armed split be loaded at T.

**(a)** Prove: for u typed on I, a real t and a real r ≥ 0, May_σ(T_f(u)@(t − r); u@t + f@(r·m); (|t| + r)·dust).

**(b)** Prove: for r ≥ 0 and d + r ≥ 0, May_σ(r∗freeze + base_T(box x) + out@d; base_T(box x) + src@d + img@(d + r) + f@(r·m) + p@(2r); (d + 5r)·dust).

**(c)** Prove: for |d| ≤ 1, Bid_σ(1∗freeze + base_T(box x) + out@d; d·wr(a) + we(a) + spark + dues + (d + 5)·dust).

**(d)** Prove: the head is linear in post_T, and the cut is sound at T.

Route.
- (a) The forward rule (SimultaneousFeasibilityOfPricesPartIII §2.6(3)) at (t, −r), with vol I ≤ H.
- (b) Write R for the second test. By (a) for img at (t, r) = (d + r, r), where |d + r| = d + r, ŷ@d may be appended to img@(d + r) + f@(r·m) at fee (d + 2r)·dust; by (a) for p at (2r, r), z@r may be appended to p@(2r) + f@(r·m) at fee 3r·dust. Both of these tests lie below R, so R + ŷ@d + z@r may be appended to R at fee (d + 5r)·dust (ActivationOfProjectedProducts §3.8(c)). The first test lies below R + ŷ@d + z@r: r∗freeze = img + f@(r·m) + p@r + z@r, with img ≤ img@(d + r) as d + r ≥ 0 and p@r ≤ p@(2r) as r ≥ 0; and out@d = zip(left src, ŷ)@d ≤ src@d + ŷ@d.
- (c) Put X = base_T(box x) + src@d. It is good and has the bid d·wr(a) + we(a) (2.3(c)); it is known from foot_T (base_T(box x) ≤ foot_T, and src is live at foot_T) and holds img@d, img = right src being a function of src. As foot_T is good and img is live at it, the extension rule (ActivationOfProjectedProducts §4.11(b)) from depth d to d + 1 gives Bid_T(X + img@(d + 1); d·wr(a) + we(a) + spark). The test Z = X + img@(d + 1) is good, img being live at X, so p_T(Z) ≤ d·wr(a) + we(a) + spark. 4.14(b) with G = Z at (d, e) = (m, 2) gives Bid_σ(Z + f@m + p@2; p_T(Z) + m·rate(fuel) + 2vol I), and m·rate(fuel) + 2vol I = dues. By (b) with r = 1 (d + 1 ≥ 0 as |d| ≤ 1), 1∗freeze + base_T(box x) + out@d is appended to Z + f@m + p@2 at fee (d + 5)·dust; lower to it.
- (d) The post slide of the head is base_T(box x) + out@d (SimultaneousFeasibilityOfPricesPartIII §5.14(a)), good as in 2.3(b), post_T being safe. 1.1(b) with (c) and 4.15(b): p ≤ d·wr(a) + we(a) + 16fee(vol I) + (d + 5)·dust ≤ d·wr(a) + we(a) + purse, as d ≤ 1, dust ≤ fee(vol I) ≤ fee(vol(K × I)) and 22 ≤ G. Soundness: 4.13(b) and linearity; absorption and switches concern two given tickets, and there is one.

Status: T1. Locators: OAI26lib IPC/Launch.lean (send, launch, lift, linear, sound).

**Checks.**
- *The fee of (b) at r = 0.* At r = 0 and d ≥ 0, 0∗freeze = img + f + p + z, and (b) appends img + f + p + z + base_T(box x) + out@d to base_T(box x) + src@d + img@d + f + p at fee d·dust: z = T_f p is recovered from p + f at fee 0, and ŷ@d from img@d + f at fee d·dust, by (a) with r = 0.
- *Budget of (d).* With d = 1: 16fee(vol I) + 6dust ≤ 22fee(vol I) ≤ 22fee(vol(K × I)) ≤ G·fee(vol(K × I)) = purse; at d = −1 the fee term is 4dust and the bound is the same.

*Needs:* §§1.1, 2.3, 4.13, 4.14 and 4.15; SimultaneousFeasibilityOfPricesPartIII §§2.4, 2.6, 3.8 and 5.14.

### 4.17 Hot values, gains and the rebate

**(a)** Prove: if S models T and x is a draw of a bundle a on K × I in box_T, then for every mode v of the clock the cost in w_S at v of proj_(0,r)(a), the block of a with starts 0 reading the image at depth r (SimultaneousFeasibilityOfPrices §1.4(b)), is q_T^v((foot_T + (right β_x)@r)~), the price on τ_T at D's mode for v (SimultaneousFeasibilityOfPricesPartIII §2.5).

For (b)–(d) let the armed split be loaded at T.

**(b)** Prove: for r ≥ 0 and a mode v, q_σ^v((r∗tape)~) ≤ q_T^v((foot_T + img@r)~) + r·dues + 5r·dust.

**(c)** Prove: for a place v and r ≥ 0, gap_T(foot_T + img@r, v) ≤ gain_σ(tape, v) + 21r·fee(vol I), where gap_T(X, v) = p_T(X) − q_T^v(X) and gain is the saving (ActivationOfProjectedProducts §4.10).

**(d)** Prove: if S models T, then rebate_B(a) in w_S ≤ rebate of the cut + purse.

Route.
- (a) Models price blocks at every mode (SimultaneousFeasibilityOfPricesPartIII §4.12(a)); the block starts at 0, so its watch is (foot_T + (right β_x)@r)~.
- (b) The tape is good on σ, as in 4.15, so r∗tape = r∗freeze + base_T(box x) + out (the hold has depths 0) is good, hence valid at every mode (ActivationOfProjectedProducts §3.7(c)). foot_T + img@r is good on τ_T (4.14(d)); 4.14(b) with it at (d, e) = (r·m, 2r) gives the mode-v bid q_T^v((foot_T + img@r)~) + r·m·rate(fuel) + 2r·vol I for (foot_T + img@r + f@(r·m) + p@(2r))~. By 4.16(b) with d = 0, r∗tape may be appended at fee 5r·dust to base_T(box x) + src + img@r + f@(r·m) + p@(2r), which lies below that test since base_T(box x) + src ≤ foot_T; so (r∗tape)~ has at mode v the bid q_T^v((foot_T + img@r)~) + r·dues + 5r·dust, which bounds its price (ActivationOfProjectedProducts §3.8(a)).
- (c) p_T(foot_T + img@r) = r·spark (ActivationOfProjectedProducts §4.11(a)); for the good tape, p_σ(r∗tape) = r·charge by homogeneity (ActivationOfProjectedProducts §3.7(d)), so r·charge − q_σ^v((r∗tape)~) = gap_σ(r∗tape, v) ≤ gain_σ(tape, v) (ActivationOfProjectedProducts §4.10(b)); with (b) and r times 4.15(b), r·spark − q_T^v((foot_T + img@r)~) ≤ gain_σ(tape, v) + 16r·fee(vol I) + 5r·dust ≤ gain_σ(tape, v) + 21r·fee(vol I).
- (d) By (a) and img = right β_x, rebate_B(a) = Σ_v wt(v)·gap_T(foot_T + img@B, place v) ≤ Σ_v wt(v)·(gain + 21B·fee(vol I)) by (c), as wt ≥ 0 (SimultaneousFeasibilityOfPrices §1.6(c)); then Σ_v wt(v) ≤ l, 21·l·B ≤ 21l² ≤ G and fee(vol I) ≤ fee(vol(K × I)).

Status: T1. Locators: OAI26lib IPC/Collect.lean (Stage.Model.project, hot, gain, rebate).

**Checks.**
- *r = 0.* At r = 0 both sides of (c) involve depth-0 tests: gap_T(foot_T, v) = 0 (the foot is good with all depths 0, ActivationOfProjectedProducts §4.10(b)) and gain_σ(tape, v) ≥ 0, so (c) holds with the fee term 0.
- *The scale budget of (d).* With B ≤ l and Σ_v wt(v) ≤ l, the correction is 21·B·Σ_v wt(v)·fee(vol I) ≤ 21l²·fee(vol I); G ≥ l¹⁰²⁴ ≥ 21l² for l ≥ 10⁶, so it is at most purse.

*Needs:* §§4.13, 4.14, 4.15 and 4.16; SimultaneousFeasibilityOfPricesPartIII §§2.5, 4.12 and 5.14; Mathlib `Finset.sum_le_sum`.

### 4.18 Comparison triples

**(a) Anchored bids.** For a trace τ, define an *anchored bid* (G, X, c) on τ as a good test G, an exact test X known from G, and a real c with Bid_τ(X; c). Prove that anchored bids survive: raising c; lowering X; appending Y with May_τ(Y; Z; c′), Z ≤ X and Y known from G (to X + Y at c + c′); extending by f@1 for f live at G with f ≤ X (at c + H_τ(G; f)); and growing by Z stitched from X and Y, when Bid_τ(Y; c′), G@0 ≤ Y and Z is known from G (to X + Z at c + c′).

API:
- An anchored bid gives the bound p_τ(X′) ≤ c for every good X′ ≤ X.
- Every good test G gives the anchored bid (G, G@0, 0).

**(b) Comparison triples.** Let an armed split be given, with b a bundle on K × I, k a bundle on K and i a bundle on I. A *comparison triple* is three draws u_b, u_k, u_i of their slots with pairwise disjoint boxes. Put B = β_(u_b), F = right B, Y = T_f F, d₁ = B − zip(β_(u_k), 0), d₂ = β_(u_i) − Y, d₃ = src − B, d₄ = ŷ − Y and χ = out − zip(β_(u_k), β_(u_i)); in 4.18 and 4.19 the letters B, F and Y stand for these signals, and the scale's B occurs only in rebate_B. The triple *runs* at T if the armed split is loaded at T and the three boxes lie in keep. Then put μ₁ = H_T(foot_T; d₁), μ₂ = wire_T(f; F, β_(u_i)), μ₃ = H_T(foot_T; d₃) and ω = spark + m·rate(fuel) + μ₁ + μ₂ + μ₃ + 5dust.

**(c)** Prove: if the triple runs at T, then Bid_σ(foot_T + f@m + p + ŷ + χ@1 + d₁@1 + d₂@1; ω); Bid_σ(foot_T + f@m + p + ŷ + χ@1 + Y; ω − wr(b) + we(b) + dust); and Bid_σ(tape + χ@1 + F@1; spark + dues + μ₁ + μ₂ + μ₃ − wr(b) + we(b) + 10dust).

Route.
- (a) Raising and lowering are those of bids and of "known from"; appending uses an appendable test inside a bid, and a sum of tests known from G is known from G; extending is the extension rule of ActivationOfProjectedProducts §4.11(b) from depth 0 to depth 1, f@1 being known from G; growing: X@0 is known from G, so it is free over Y, which contains G@0, and X + Z is stitched from X and Y + X@0, each read of X at its own depth on the left and at depth 0 on the right (ActivationOfProjectedProducts §§2.3(d) and 4.11(b)).
- (a), API. A bid passes to smaller tests and bounds the price of a good test (ActivationOfProjectedProducts §3.8(a)), which gives p_τ(X′) ≤ c. For a good G, G@0 is a retiming of the foot G, hence a foot of price 0 (ActivationOfProjectedProducts §3.7(c)) with the bid 0 (ActivationOfProjectedProducts §3.8(a)), and it is known from G, the two having the same depth-0 reads (ActivationOfProjectedProducts §3.8(d)).
- (c) The draws u_b, u_k, u_i lie in box_T, off box(x), so B, β_(u_k), β_(u_i) and src lie below foot_T; B and F are typed (SimultaneousFeasibilityOfPricesPartIII §§4.12(e), 4.13(a)); Y is live at F + f (SimultaneousFeasibilityOfPricesPartIII §2.4(10)), hence at the deck. The anchored bids are over the deck, good on σ (4.14(b)).
- First bid. 4.14(b) with G = foot_T + img@1, of price spark (4.14(d)), at (m, 0): Bid_σ(foot_T + img@1 + f@m + p; spark + m·rate(fuel)); 4.16(a) for img at (1, 1) appends ŷ to img@1 + f@m at fee 2dust; lowering, foot_T + f@m + p + ŷ has the bid spark + m·rate(fuel) + 2dust, anchored since foot_T + f@m + p has the deck as depth-0 form and ŷ is live at the deck (4.14(c)). Extend by d₁@1: d₁ ≤ foot_T, so d₁ is live at foot_T and at the deck, with H_σ(deck; d₁) = μ₁ (4.14(c)): + μ₁. Append Y: by 4.16(a) for F at (1, 1), Y may be appended to F@1 + f@m at fee 2dust, and F@1 ≤ d₁@1 (F = right d₁): + 2dust. Extend by d₂@1: d₂ = β_(u_i) − Y is live at the deck and d₂ ≤ foot_T + Y; it is live at foot_T + f on τ_T^f, so H_σ(deck; d₂) = wire_T(f; F, β_(u_i)) = μ₂ (4.14(c)): + μ₂. Grow by d₃@1 + d₄@1: d₃ ≤ foot_T is live at foot_T, so Bid_σ(deck + d₃@1; μ₃) (4.14(c), ActivationOfProjectedProducts §4.11(a)); img − F = right d₃ is typed, and by 4.16(a) for it at (1, 0), T_f(img − F)@1 may be appended to d₃@1 + f at fee dust, and with it d₄@1, d₄ = ŷ − Y differing negligibly from T_f(img − F) (SimultaneousFeasibilityOfPricesPartIII §4.13(a)): Bid_σ(deck + d₃@1 + d₄@1; μ₃ + dust). The anchored test holds d₃ and d₄ at depth 0 (d₃ ≤ foot_T, d₄ ≤ ŷ + Y), so d₃@1 + d₄@1 is stitched from it and that test, which contains the deck; d₃ and d₄ are live at the deck: + μ₃ + dust. The total is ω. Lower to the first test: left χ = left d₃ + left d₁ and right χ = d₄ − d₂, so χ@1 ≤ d₁@1 + d₂@1 + d₃@1 + d₄@1.
- Second bid. base_T(box u_b) + B@(−1) is good with price ≤ −wr(b) + we(b) (2.3(c) at d = −1), so on σ it has, with f + p added, the bid −wr(b) + we(b) (4.14(b) at (0, 0)). ŷ is appended at no cost, being live at img + f, and img ≤ src ≤ base_T(box u_b) (2.3(c)); Y@(−1) is appended at fee dust by 4.16(a) for F at (−1, 0), as F@(−1) ≤ B@(−1). Lower to R = base_T(box u_b) + f + p + ŷ + χ + d₁@(−1) + d₂@(−1): χ at depth 0 is a function of ŷ and of src, β_(u_k), β_(u_i), which lie below base_T(box u_b) (2.3(c)); d₁@(−1) is a function of B@(−1) and β_(u_k)@(−1) ≤ β_(u_k); d₂@(−1) of β_(u_i)@(−1) ≤ β_(u_i) and Y@(−1). So Bid_σ(R; −wr(b) + we(b) + dust). Stitch the first bid with it: base_T(box u_b) lies below both and has depths 0; f@m comes from depths m and 0; p and ŷ from 0 and 0; χ@1 from 1 and 0; d₁@0 and d₂@0 from 1 and −1. The stitched test contains the second test: foot_T ≤ base_T(box u_b) + B (2.3(c)) with B = d₁ + zip(β_(u_k), 0), and Y = β_(u_i) − d₂.
- Third bid. Put Q = foot_T + ŷ + χ@1. The trampoline of a ready expedition (SimultaneousFeasibilityOfPricesPartIII §4.13(b)) at the shape I (vol I ≤ H, 4.14(a)) for the typed F and the offset −1 has fuel depth m, translate Y, the station dummy(I) with T_f p = z for its seat p, cap vol I and step 2dust. Its joint move (SimultaneousFeasibilityOfPricesPartIII §1.3(a)) at the seat p takes Bid_σ(Q + F + f@m + Y + p; u) and Bid_σ(Q@0 + F + f + p@1; v) to Bid_σ(Q + F@1 + f@m + p@1 + z@1; u + vol I + 2dust + v + 2dust). The first holds with u = ω − wr(b) + we(b) + dust, by the second bid and F ≤ foot_T. For the other, 4.14(b) with G = foot_T at (0, 1) gives Bid_σ(foot_T + f + p@1; vol I), whose test contains the deck (p ≤ p@1); Q is known from the deck (ŷ is live at it by 4.14(c), hence so is χ, a function of ŷ and of src, β_(u_k), β_(u_i) ≤ foot_T), so Q@0 is appended at no cost (ActivationOfProjectedProducts §4.11(b)), and F ≤ foot_T: v = vol I. The sum is ω + 2vol I − wr(b) + we(b) + 5dust = spark + dues + μ₁ + μ₂ + μ₃ − wr(b) + we(b) + 10dust. Lower to tape + χ@1 + F@1 by 4.14(d).

Status: definitions and T1. Locators: OAI26lib IPC/Tab.lean (Tab, mono, down, append, extendOne, grow), IPC/Trio.lean (Trio, B, F, Y, Runs, bid), IPC/Match.lean (match_bid), IPC/Recoup.lean (recoup), IPC/Hybrid.lean (hybrid).

**Checks.**
- *The bookkeeping of ω.* The first bid adds spark + m·rate(fuel) (the deck extended by img@1 at (m, 0)), 2dust (ŷ), μ₁, 2dust (Y), μ₂, μ₃ and dust (d₄): spark + m·rate(fuel) + μ₁ + μ₂ + μ₃ + 5dust = ω. The third adds to ω − wr(b) + we(b) + dust the cap vol I twice and the step 2dust twice: ω + 2vol I − wr(b) + we(b) + 5dust, and m·rate(fuel) + 2vol I = dues turns this into the stated value.

*Needs:* §§2.3, 4.13, 4.14, 4.15 and 4.16; SimultaneousFeasibilityOfPricesPartIII §§1.3, 2.4, 3.8, 4.12, 4.13 and 5.14.

### 4.19 The estimate; execution

For an armed split A on a and bundles b on K × I, k on K and i on I: one is the one-key bundle of the port of A, and Γ(k, i) is the cold block reading at depth 1, from start 0, the difference of the two components on one ⊔ (k ⊔ i); its slots are the port of A followed by those of k ⊔ i.

**(a)** Prove: if the triple runs at T and V models post_T, then foot_(post_T) + χ@1 + F@1 is good on the trace of post_T and its price is cold_V(Γ(k, i) ⊔ proj_(0,1)(b)), which is ≤ μ₁ + μ₂ + μ₃ − wr(b) + we(b) + 26fee(vol I).

**(b)** Prove: if the triple runs at T and (S, V, T) is a pair for the cut of A, then cold_V(Γ(k, i) ⊔ proj_(0,1)(b)) ≤ minusK_(w_S)(b, k) + wire_(w_S)(b, i) + diff_(w_S)(a, b) − wr(b) + we(b) + 26fee(vol I).

**(c)** Prove: if A is loaded at T and S drafts x in T, then: given Has_(w_S)(a ⊔ (k ⊔ i ⊔ b)), the bound of (b) holds for V = post_T; the spent of w_(post_T) is at most the spent of w_S plus the sum of the tolls of the slots of a minus rebate_B(a) in w_S plus purse; and given Has_(w_S)(a ⊔ (k ⊔ i) ⊔ b) there are states V, W with Execution(w_S, a, b, k, i, w_V, w_W, the stamp of A).

**(d) Execution at a state.** Prove: if D is ready, S is a state, vol(K × I) ≤ H/4 and Has_(w_S)(slots of (a ⊔ (k ⊔ i)) ⊔ b), there are states V, W and a stamp s with Execution(w_S, a, b, k, i, w_V, w_W, s) (SimultaneousFeasibilityOfPrices §3.12(c)).

Route.
- (a) The draw of one ⊔ (k ⊔ i) on (head, u_k, u_i) lies in box(post_T), disjoint from u_b, with beam zip(out, zip(β_(u_k), β_(u_i))); 1.2(b). Then 1.1(b) with t = 1 on the third bid of 4.18(c) (tape = freeze + foot_(post_T)), and 4.15(b): the price is ≤ μ₁ + μ₂ + μ₃ − wr(b) + we(b) + 10dust + 16fee(vol I) ≤ μ₁ + μ₂ + μ₃ − wr(b) + we(b) + 26fee(vol I).
- (b) In the model of the pre-stage, minusK, the wire at the fresh fuel of A, and diff are μ₁, μ₂ and μ₃ (SimultaneousFeasibilityOfPricesPartIII §4.12(b)–(c)).
- (c) The cut is a deal (4.16(d)); a side U holds draws of b, k and i in keep; the triple runs at U (4.13(b)); (b). Spent: the deal's bound (SimultaneousFeasibilityOfPricesPartIII §5.14(e)) and 4.17(d). Execution: V = post_T is a state with one minted hero copy on the port of A; Has passes to w_V; 1.2(a) peels V at Γ(k, i) and proj_(0,1)(b), giving W; the move, the mint, the rate wr(a), the error we(a) + purse and the spent are as shown; the second move w_S → w_W composes receipt, mint and receipt (SimultaneousFeasibilityOfPricesPartIII §5.14(f)); diff_(w_V)(one, k ⊔ i) = cold_V(Γ(k, i)) ≤ cold_V(Γ(k, i) ⊔ proj_(0,1)(b)) − proj_(w_W)(b) ≤ diff(a, b) + (minusK(b, k) − wr(b)) + wire(b, i) − proj_(w_W)(b) + we(b) + 26fee(vol I), and we(b) + 26fee(vol I) ≤ G·(we(a) + we(b) + we(k) + we(i) + fee(vol(K × I))) as G ≥ 26 and the errors are ≥ 0 (2.3(a)).
- (d) Draft the slots of a from S (SimultaneousFeasibilityOfPricesPartIII §5.14(d)); load (4.13(a)); (c).

Status: T1; proved in the collection's Lean development. Locators: OAI26lib IPC/Estimate.lean (Arm.one, Arm.compare, compare, quote, estimate), IPC/Execute.lean (deal, estimate, spent, overhead, execution, Stage.State.execute).

**Checks.**
- *Constants.* 10dust + 16fee(vol I) ≤ 26fee(vol I), as dust ≤ fee(vol I); and we(b) + 26fee(vol I) ≤ G·(we(a) + we(b) + we(k) + we(i) + fee(vol(K × I))) uses only G ≥ 26, the nonnegativity of the errors (2.3(a)) and fee(vol I) ≤ fee(vol(K × I)).

*Needs:* §§1.1, 1.2, 2.3, 4.13, 4.15, 4.16, 4.17 and 4.18; SimultaneousFeasibilityOfPricesPartIII §§2.6, 3.8, 4.12 and 5.14.

### Examples

- *A split of a one-key bundle.* For a the one-key bundle of a port t on K × I with vol(K × I) ≤ H/4 and k, i, b one-key bundles on K, I, K × I, 4.19(d) gives at a state S with (a ⊔ (k ⊔ i)) ⊔ b available two states V, W and a hero stamp of rate rate(t) and error ≤ err(t) + G·fee(vol(K × I)), with diff_(w_V)(one, k ⊔ i) bounded by diff(a, b) + minusK(b, k) − wr(b) + wire(b, i) − proj_(w_W)(b) plus G times the errors and the fee.
- *The rebate of a split.* 4.17(d) and 4.19(c) together say that a split earns, in spent, the rebate of a up to the purse: spent(w_V) ≤ spent(w_S) + bill(a) − rebate_B(a) + purse.

### Dependencies

4.13 needs 2.3. 4.14 needs 2.3 and 4.13. 4.15 needs 4.13 and 4.14. 4.16 needs 1.1, 2.3, 4.13, 4.14 and 4.15. 4.17 needs 4.13–4.16 and Mathlib `Finset.sum_le_sum`. 4.18 needs 2.3 and 4.13–4.16; its clause (a) needs no earlier section of this roadmap. 4.19 needs 1.1, 1.2, 2.3, 4.13 and 4.15–4.18. Each section also uses the family's suppliers: 4.13 uses SimultaneousFeasibilityOfPrices §§1.4, 1.5 and 3.11, SimultaneousFeasibilityOfPricesPartIII §§2.4, 2.6, 3.8, 4.12 and 5.14 and ActivationOfProjectedProducts §§3.8 and 5.12; 4.14 uses SimultaneousFeasibilityOfPrices §1.5, SimultaneousFeasibilityOfPricesPartIII §§2.4, 3.8, 4.12 and 5.14 and ActivationOfProjectedProducts §§4.11 and 5.13; 4.15 uses SimultaneousFeasibilityOfPrices §1.5, SimultaneousFeasibilityOfPricesPartIII §§1.3, 2.4, 2.6, 3.8, 4.13 and 5.14 and ActivationOfProjectedProducts §§3.8 and 5.13; 4.16 uses SimultaneousFeasibilityOfPrices §§1.5 and 3.11, SimultaneousFeasibilityOfPricesPartIII §§2.4, 2.6, 3.8 and 5.14 and ActivationOfProjectedProducts §§3.8 and 4.11; 4.17 uses SimultaneousFeasibilityOfPrices §§1.4, 1.5 and 1.6, SimultaneousFeasibilityOfPricesPartIII §§2.5, 4.12 and 5.14 and ActivationOfProjectedProducts §§3.7, 3.8, 4.10 and 4.11; 4.18 uses SimultaneousFeasibilityOfPrices §§1.4, 1.5 and 3.11, SimultaneousFeasibilityOfPricesPartIII §§1.3, 2.4, 3.8, 4.12, 4.13 and 5.14 and ActivationOfProjectedProducts §§2.3, 3.7, 3.8 and 4.11, its clause (a) only ActivationOfProjectedProducts §§2.3, 3.7, 3.8 and 4.11; 4.19 uses SimultaneousFeasibilityOfPrices §§1.4, 1.5, 3.11 and 3.12 and SimultaneousFeasibilityOfPricesPartIII §§2.6, 3.8, 4.12 and 5.14. Cited by Checks only and used by no route: 4.16(a), by the Check of 4.13 on the sign of the fuel depth, which looks ahead to the launch and is not on the Needs line of 4.13, since 4.16 needs 4.13.

## Layer 5: the wallet bank of a ready expedition

### 5.20 The wallet bank of a ready expedition

Prove: for every environment E (ActivationOfProjectedProducts §1.1(a)), palette P (SimultaneousFeasibilityOfPrices §1.6(c)) and expedition D of E over P (SimultaneousFeasibilityOfPricesPartIII §2.5), if D is ready (the sixteen hypotheses of SimultaneousFeasibilityOfPricesPartIII §2.6), there is a wallet bank for the extra laws of D (SimultaneousFeasibilityOfPrices §3.12(e); the extra of D, SimultaneousFeasibilityOfPricesPartIII §2.7): a predicate "good" on wallets with a good wallet of ink 0 and spent 0; the twelve laws (SimultaneousFeasibilityOfPrices §3.12(d)) for the extra laws of D at every good wallet; and, at every good wallet w, the three moves among good wallets with exactly the hypotheses and conclusions of SimultaneousFeasibilityOfPrices §3.12(e): peel (1.2(a)), produce (n + 2 copies of the blueprint available, n ≥ 2, vol(K × I) ≤ M, no hero port; Production) and execute (vol(K × I) ≤ H/4, (a ⊔ (k ⊔ i)) ⊔ b available; Execution, with an alternative good wallet).

The bank is data (a structure carrying a predicate and the proofs of its laws), so the statement asserts that such a structure exists. Its term is closed: no instance argument, no hypothesis on the number field that E carries, and no input beyond readiness.

Route. Good wallets are the wallets of states, the good wallets of SimultaneousFeasibilityOfPricesPartIII §5.15. Start: the empty stage (the trace started at {y}, no ticket, ink 0) is a state, and its wallet has spent 0 because y has height 0 (SimultaneousFeasibilityOfPricesPartIII §5.15(b)). Laws: the wallet of a state satisfies the twelve laws for the extra laws of D (SimultaneousFeasibilityOfPricesPartIII §5.15(a)). Peel: 1.2(a), a receipt being a move. Produce: 3.12(f). Execute: 4.19(d).

Status: T1; proved in the collection's Lean development, by a closed term with no instance argument. Locators: OAI26lib IPC/Bank.lean (Ready.bank).

The routes of Layers 1–5 use the clock weights only through wt ≥ 0 and Σ_v wt(v) ≤ l, which are laws of the palette (SimultaneousFeasibilityOfPrices §1.6(c)); clause (1) of readiness, which fixes every weight at 1/[K : ℚ] for the number field K of the environment (a field, not the shape K of K × I), is used by none of them. The readiness of D enters only through the cited sections of SimultaneousFeasibilityOfPricesPartIII and through three of its clauses: (2), the machine works, whose clauses (1), (2) and (4)–(10) (SimultaneousFeasibilityOfPricesPartIII §2.4) are applied in 2.5, 3.11, 4.13, 4.14, 4.15 and 4.18, the types of img and out in 4.13(b) coming from (1) and (2) and those of p and ŷ from (6) and (8); (3), the forward rule, applied directly in 3.11, 4.15 and 4.16 and in the Check of 4.13; and (5), the height 0 of the shared root, which enters the route of 5.20 through SimultaneousFeasibilityOfPricesPartIII §5.15(b) and is used in its Check.

**Checks.**
- *The start wallet needs a shared root of height 0.* The empty stage has trace start({y}), no ticket and ink 0, and its spent is ht(y) − Σ_v wt(v)·0 = ht(y), which readiness clause (5) makes 0, as the start of a bank asks. Without clause (5), an expedition whose shared root has height 1 has an empty state of spent 1, so the wallet of the empty state is no start wallet and the route's witness of the start clause is lost.

*Needs:* §§1.2, 3.12 and 4.19; SimultaneousFeasibilityOfPricesPartIII §§2.5, 2.6, 2.7 and 5.15.

### Examples

- *The bank's three moves at the start wallet.* At the wallet of the empty state, every block, bundle and lot whose key slots are native ports is available (SimultaneousFeasibilityOfPrices §3.11(d)), so peel, produce and execute apply to blocks and bundles of supplier ports from the start.

### Dependencies

5.20 needs 1.2, 3.12 and 4.19. It also uses ActivationOfProjectedProducts §1.1, SimultaneousFeasibilityOfPrices §§1.6 and 3.12 and SimultaneousFeasibilityOfPricesPartIII §§2.5, 2.6, 2.7 and 5.15. The Examples also cite SimultaneousFeasibilityOfPrices §3.11(d), which no route uses.

## Comparison with the manuscript

The family cites this section as §21. The manuscript's counterpart of this roadmap is the proof of Theorem 9.9 "Simultaneous feasibility" (OAI26TSF p. 238) in Section 9.3 (from p. 242). The library, and with it this roadmap, differs as follows.
- Definition 9.20 "Blocks of observations" with (9.1) (p. 246) bounds the value of two disjoint exact blocks below by the value of the first plus the conditional value of the second and above by the sum. The lower bound is peeling at a state here, the second block priced after the peel (Layer 1); the upper bound is subadditivity, a price lemma of SimultaneousFeasibilityOfPrices §5.18(b).
- Definition 9.24 "Instances of an expression" (p. 249) and "Isolating the contributions of one or two copies" (p. 251) use the same depths as here (kernel: port at 0, projection at 1; image: −1 and 0), scores b and b − r, rates r − b and b. The manuscript produces a whole level of pools at once, one pool for each atom at each tier; here one press mints n ≥ 2 siblings with the error fines (3.7–3.12).
- (9.3) with "Rates within a tier and sums across tiers" (p. 251) and "Comparing two copies at the same tier" (p. 252) absorb between strictly increasing tiers and average over tiers. Here there are no tiers: siblings absorb each other (3.11), and a further copy is compared through minusK, minusI and the wire (3.12).
- "Passing to images and kernels simultaneously", "The local correction at a split" (p. 254) and "The discrepancy after a split" (p. 255) read the input and its translate, the dummy and its translate at zero, with the fuel at offset −1 and a full dummy. Here the armed split freezes img, the fuel at −δ, and the dummy and its translate at 1, and issues zip(left src, T_f img) (4.13); the manuscript's first three steps after the split are the three bids of 4.18(c), its fourth step (recovering the remaining rate by the lower bound of (9.1)) is the peel in 4.19(c), and the local correction is 4.17.
- The manuscript has no wallet bank: Theorem 9.9 takes its hypotheses on successive tests directly ("Realizing expressions on the chosen inputs", Definition 9.16 and "Linearity and repeated translation", p. 240; "A score bound for several demands on one input", p. 241). The library collects them as the readiness of an expedition (SimultaneousFeasibilityOfPricesPartIII §2.6) and passes through the wallet bank (5.20).
- The manuscript's errors are negligible terms with constants and tier averages; here they are explicit: 16, 21 and 26 times fee(vol I), the purse and the fines.

## Downstream consumers

- SimultaneousArithmeticRealizationPartV applies 5.20 to the trip of a play, which it proves ready, and turns the bank into a contract with the inventory theorem; this is the one application of the bank in the collection.
- SimultaneousFeasibilityOfPricesPartII states the inventory theorem for every wallet bank; 5.20 is the bank to which it is applied.
- SimultaneousArithmeticRealizationPartIV states a data-processing bound at a start trace for signals covering disjoint root sets; it is the instance of 2.4(c) with τ the start trace of the union, A the depth-0 reads of the roots of the second set and x the covering signal.
- Through SimultaneousArithmeticRealizationPartV, the end goals named in the summary: ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness.

## Scope and ownership

This roadmap owns the three moves of a wallet bank on the states of a ready expedition and the bank theorem: the peel cut, the secant estimate and peeling (Layer 1); slides, lights and the bounds for bundles of non-hero tickets (Layer 2); panels, the production press and production at a state (Layer 3); the armed split and execution at a state (Layer 4); and the wallet bank of a ready expedition (Layer 5). It also owns four statements that hold for every trace and every good test, with no stage or expedition, which its routes need: the data-processing bounds 2.4(a) and 2.4(c), the bound 3.12(c) for adding a public signal, and anchored bids 4.18(a). Two statements are kept here as one-line corollaries of SimultaneousFeasibilityOfPricesPartIII, in the form the routes above use: 3.12(a), the bound for the entropy at the foot with no fuel root adjoined, is the instance X = foot_T@0 + u@1, Y = foot_(post_T) + u@1 of the price bound after a feasible cut of SimultaneousFeasibilityOfPricesPartIII §5.14(a), which states that price bound and the entropy bound on the traces enlarged by a fuel root; and 4.15(a), the translator on a pair of typed signals, follows from its commutation with the two projections of a product in SimultaneousFeasibilityOfPricesPartIII §4.13(a).

It leaves to named roadmaps, and cites:
- SimultaneousFeasibilityOfPrices: shapes and slot lists (SimultaneousFeasibilityOfPrices §1.1), blocks, bundles and their prices (SimultaneousFeasibilityOfPrices §1.4), the scale (SimultaneousFeasibilityOfPrices §1.5), palettes (SimultaneousFeasibilityOfPrices §1.6), stamps, ports, wallets, Has, Move and Mint (SimultaneousFeasibilityOfPrices §3.11), blueprints, loss, fines, Production, Execution, the twelve laws and the wallet bank as a structure (SimultaneousFeasibilityOfPrices §3.12), and the nonnegativity of errors (SimultaneousFeasibilityOfPrices §5.18(f)), which is 2.3(a) here.
- SimultaneousFeasibilityOfPricesPartIII: trampolines and the bounce (SimultaneousFeasibilityOfPricesPartIII §1.3), machines, expeditions, readiness and the extra (SimultaneousFeasibilityOfPricesPartIII §§2.4–2.7), tickets, stages, supplies and soundness (SimultaneousFeasibilityOfPricesPartIII §§3.8–3.10), motions (SimultaneousFeasibilityOfPricesPartIII §4.11), the wallet of a stage and models (SimultaneousFeasibilityOfPricesPartIII §4.12), the translator calculus, the reverse estimate, the triangle and wires of products (SimultaneousFeasibilityOfPricesPartIII §4.13), cuts, drafts, deals and receipts (SimultaneousFeasibilityOfPricesPartIII §5.14), and the twelve laws at a state with the empty state (SimultaneousFeasibilityOfPricesPartIII §5.15).
- ActivationOfProjectedProducts: environments (ActivationOfProjectedProducts §1.1), stitching (ActivationOfProjectedProducts §2.3), traces, prices and the order calculus (ActivationOfProjectedProducts §§3.6–3.8), start traces (ActivationOfProjectedProducts §4.9), steps, savings and the secant bound (ActivationOfProjectedProducts §4.10), entropy at a foot (ActivationOfProjectedProducts §4.11), seats and fresh seats (ActivationOfProjectedProducts §§5.12–5.13).
- PressureLawsAndTaggedPackets: tests and their order (PressureLawsAndTaggedPackets §1.6); PressureLawsAndTaggedPacketsPartIV: the further laws of the order (PressureLawsAndTaggedPacketsPartIV §1.1(o)).
- SimultaneousFeasibilityOfPricesPartII: the inventory theorem (SimultaneousFeasibilityOfPricesPartII §5.17(e)), which consumes the bank. Composing the two headline theorems of the family ("every ready expedition has a contract for its extra laws") is done where it is applied, in SimultaneousArithmeticRealizationPartV.

This roadmap does not treat the bank of an arena (ActivationOfProjectedProductsPartIV), an unrelated inequality on arenas, nor Shannon entropy, which occurs only in the comparison of 2.4. No number field occurs beyond the environment's, which is arbitrary.

## Exact supplier contracts

### From Mathlib

- `AddMonoidHom` (Mathlib/Algebra/Group/Hom/Defs.lean) and `map_sub`, the additive form of `map_div` there: φ∘(x − y) = φ∘x − φ∘y for the homomorphism of 2.4(c).
- `Finset.sum_le_sum`, the additive form of `Finset.prod_le_prod` (Mathlib/Algebra/Order/BigOperators/Group/Finset.lean), for the weighted sums of 4.17(d).

### From TauCetiRoadmap.SimultaneousFeasibilityOfPrices

- §1.1: shapes with their volumes (vol ≥ 0, additive on products), products and juxtapositions of slot lists.
- §1.4: blocks, A ⊔ B, copies A^n, bundles, read blocks read_d(a, f) and the blocks proj(a, s, d); the prices full, diff, proj, minusK, minusI and rebate_B of a table.
- §1.5: the scale with H, dust, fee and their nonnegativity.
- §1.6: palettes, with clock weights wt ≥ 0 of sum ≤ l.
- §3.11: stamps (err ≥ 0), ports, the wallets' keys (the ports and the auxiliaries), wrate, werr, wr, we, wallets, cold prices, wire values, Has and its passage to smaller lists, Move and Mint.
- §3.12: blueprints, loss, fines, Production, Execution, the twelve laws Sound, and the wallet bank with its three moves, whose hypotheses and conclusions 5.20 meets exactly.
- §5.18(f): werr, toll, bill and we are ≥ 0 (cited as 2.3(a)); §5.18(a): the empty block has cost 0 (used in Checks).

### From TauCetiRoadmap.SimultaneousFeasibilityOfPricesPartIII

- §1.3: the joint move and the bounce of a trampoline (used in 4.15(b) and 4.18(c)).
- §2.4: machines and their working clauses (1)–(11): typed signals closed under products and homomorphisms, rate and height of dummies and the types of their seats, height 0 of the fuel, the translator typed, equivariant and live at x + f.
- §§2.5–2.7: expeditions with the mode of a clock mode, readiness (sixteen clauses, of which the working machine (2), the forward rule (3) and the shared root's height (5) are used directly), and the extra laws.
- §3.8: tickets, boxes, stages, safety, symmetry, linearity, absorption, soundness, states and draws; §3.9: supplies, spectators and the liveness of v − T_f u at the fuelled foot; §3.10: soundness of every opening of a state.
- §4.11: motions and switches; §4.12: films, blocks, beams, wires and the wallet of a stage, models and their price identities, the calculus of films and beams; §4.13: negligible differences, the translator calculus, the ready trampoline, the triangle estimate and wires of products.
- §5.14: cuts, feasibility and soundness, the post stage, the bound of prices after a feasible cut and its fuelled form, sides, drafts, deals and receipts with their theorem (a)–(f); §5.15: the twelve laws at the wallet of every state and the empty state.

### From TauCetiRoadmap.ActivationOfProjectedProducts

- §1.1: environments. §2.3: stitching and the stitch inequality.
- §§3.6–3.8: traces, prices at modes, valid tests and feet, convergence below every bill (§3.7(b)), retiming (§3.7(c)) and homogeneity of cold prices (§3.7(d)), the order calculus (bids, appending, knowledge, liveness and their rules).
- §4.9: start traces and independent parts; §4.10: savings, steps, readiness for a step, the secant bound and publication of frozen reads, and enlarging by a fresh root; §4.11: entropy at a foot, its extension rule, monotonicity under functions and subadditivity, spectators.
- §5.12: permutations of roots and fresh seats off a finite set; §5.13: a fresh seat at depth t adds t times its rate.

### From TauCetiRoadmap.PressureLawsAndTaggedPackets

- §1.6: reads, tests and their order ≤, with reflexivity, S ≤ S + T and pull-backs.

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIV

- §1.1(o): transitivity of ≤, S + T ≤ U if and only if S ≤ U and T ≤ U, an exact read at depth d below the same read at every larger depth, and a test pulled back along a constant map below every test (used in the Check of 1.2 and in the route of 2.4).

## References

- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, December 19, 2026 edition, in the authors' repository openai/math (commit 25d68c0). Not refereed. Definition 8.3 (p. 168); Theorem 9.9 (p. 238); pp. 240–241; Section 9.3 (from p. 242): Definition 9.20 with (9.1) (p. 246), Definition 9.24 (p. 249), (9.3) and the passages of pp. 251, 252, 254 and 255.
- [OAI26lib] OpenAI, the formal library accompanying the OpenAI Math Release preprints, folder lean/OAI/NumberTheory/EllipticRank/IPC of the same repository and commit. Machine-written, not refereed; consulted as text.
