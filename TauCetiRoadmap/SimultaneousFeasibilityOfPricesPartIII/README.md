# Roadmap: simultaneous feasibility of prices, part III

**Summary.** The programme this roadmap serves ends in three results that the source collection's formal assemblies reach from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (ZerosOfEllipticLFunctions); the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing); and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). Those assemblies use the realization theorem of SimultaneousArithmeticRealizationPartV, whose hypothesis is the inventory theorem of SimultaneousFeasibilityOfPricesPartII, applied to the wallet bank of a ready expedition built in SimultaneousFeasibilityOfPricesPartIV; this roadmap states expeditions, readiness and the stages whose wallets obey the twelve laws, and proves none of the three results.

Over an environment E with an arbitrary number field and a palette P, an *expedition* D carries a *machine* (typed signals, dummy and fuel stations, and a *translator* T(f, α, x) that moves a typed signal deeper at the price of a fresh fuel seat f), places of E's field for the clock of P, a shared root y, a leak, and raw stations issuing the symbols of P's catalog; *readiness* is sixteen hypotheses on these data. A *stage* is a trace with a finite box of *tickets* and an ink; a *state* is a sound stage all of whose tickets are owned, and its *wallet* collects values that do not depend on how the state is opened. All statements concern limiting prices of tests on traces; none takes a deep term.

Its headline theorems:
- *The twelve laws.* If D is ready, the wallet of every state satisfies the twelve laws of a sound wallet for the extra of D, the tables that D quotes. For every expedition the empty stage is a state, whose wallet has ink 0 and spent ht(y), which is 0 when D is ready.
- *Soundness under every supply.* If D is ready and S is a state, every stage opened from S by a supply of fresh tickets is sound.
- *The reverse estimate.* If the machine works, φ ≥ 0, α has Forward(α, φ) and Active(α, ψ), x is typed on α and live at G, τ is good for G and f is a seat of fuel off the roots of τ, then H_τ(G; x) ≤ H_(τ+{f})(G + f; T(f, α, x)) + ψ + 6φ.
- *The triangle.* For signals x, x′, z into an abelian group, an exact test A with A@0 = A, a trace τ good for G = A + z, and x, x′ live at A: H_τ(G; x − x′) ≤ H_τ(G; z − x) + H_τ(G; z − x′) + p_τ(A + z@(−1)).

ActivationOfProjectedProducts supplies traces, their prices and the entropy H at a foot; SimultaneousFeasibilityOfPrices supplies palettes, wallets and the twelve laws; PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartIV supply tests and their order. SimultaneousFeasibilityOfPricesPartIV peels, produces and executes with the stages and cuts built here.

Below, Layer 1 relabels and thaws traces and proves the bounce of a trampoline; Layer 2 defines machines, expeditions, readiness and quotes; Layer 3 defines stages and proves soundness under every supply; Layer 4 defines values and wallets and develops the translator calculus, the reverse estimate and the triangle; Layer 5 treats cuts and deals and proves the twelve laws.

## Conventions

- **Sources and status.**
  - OAI26TSF is the manuscript *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, cited by printed numbers and pages. OAI26lib is the collection's formal library at commit 25d68c0, cited by path and declaration name in plain type, with ER = lean/OAI/NumberTheory/EllipticRank, LX = ER/LEX and IPC = ER/IPC; these are the library's names, not Lean names of this roadmap. Both texts are machine-written and unrefereed.
  - Every section carries a status. *T1*: the route written is complete from Mathlib, the cited sections and earlier sections (statements of earlier sections may be used whatever their status). A section that only defines has status *definitions*. "Proved in the collection's Lean development" means that the library has a declaration with a closed term for the statement; nothing is built here. The clauses 4.13(f) and 5.15(c) are proved by the routes written here; 5.15(c) is also in the library.
- **Numbering.** The other parts of the family and the roadmaps that use this one cite its sections as §1–§15; here the minor id is that number, and every clause label is kept: the letters (a), (b), … of the statements, the numbered clauses (1)–(11) of a working machine (2.4) and (1)–(16) of readiness (2.6). A citation "§n" or "§n(x)" of this roadmap, or "§4(10)", "§6(3)", means the section with minor id n here and its clause.

  | Cited as | Here | Subject |
  | --- | --- | --- |
  | §§1–3 | 1.1–1.3 | relabelling of traces; thawing; trampolines and the bounce |
  | §§4–7 | 2.4–2.7 | machines; expeditions; readiness; reads and quotes |
  | §§8–10 | 3.8–3.10 | tickets, stages and states; supplies and spectators; soundness under every supply |
  | §§11–13 | 4.11–4.13 | exchangeability and values; the wallet of a stage; the translator calculus, the reverse estimate and the triangle |
  | §§14–15 | 5.14–5.15 | cuts, drafts and deals; the twelve laws at a state |

  The clauses 4.13(f) (the reverse estimate for every working machine) and 5.15(c) (the empty state of every expedition) have no counterpart in that numbering.
- **The letter calculus.** Environments E, the symbol space Ω, roots r with their rate e(r) and height ht(r), stations d with slope, height ht(d) and rate(d) = (slope)·D/Z (D, Z the units of depth and price of E) and charts are those of ActivationOfProjectedProducts §§1.1–1.2; stitching is ActivationOfProjectedProducts §2.3(d), whose class of stitched tests is the one SimultaneousFeasibilityOfPrices §1.21 defines on the symbols of a context; traces τ with roots, rows, fees and earnings, τ + s (roots enlarged by s) and start(s) (roots s, no row, earnings 0) are ActivationOfProjectedProducts §3.6(b); the test value q_τ(v, T) at a mode v, the cold value p_τ, valid tests and feet are ActivationOfProjectedProducts §3.7; bids, discounts, "Y may be appended to X at fee c", "Y is known from X" and "f is live at X" are ActivationOfProjectedProducts §3.8; ρ(s, d) = Σ_(r∈s) r@d (written roots(s, d) there) and independent parts are ActivationOfProjectedProducts §4.9; steps τ.step(A, B) with their charge and gain are ActivationOfProjectedProducts §4.10; H_τ(X; f) = p_τ(X@0 + f@1) is ActivationOfProjectedProducts §4.11; permutations π of roots, their action on Ω, seats with their roots and signals, and batches are ActivationOfProjectedProducts §5.12; a fresh seat at depth t adds t times its rate (ActivationOfProjectedProducts §5.13(c)). *Good*: τ is good for an exact X when X is a foot of τ. A seat or a root also denotes its signal.
- **Tests.** Reads, tests, pull-backs and the order ≤ are those of PressureLawsAndTaggedPackets §1.6, with the order calculus of PressureLawsAndTaggedPacketsPartIV §1.1(o). f@d is the exact read of f at depth d, and f alone in a sum means f@0; X@0 sets every depth of X to 0; X̃ is the exact test X read at the port of a mode; π*T is T pulled back along the action of π on Ω, so that a signal f becomes f∘π.
- **The family.** Grids, shapes with their label groups labels(α), homomorphisms and volume vol α, contexts with symbols Ω_c, sym_i and reveals, renamings, clocks with places v, weights wt(v) and hot ports, tables and the bundle entropies full, diff, proj, minusK, minusI and rate, catalogs with keys and auxiliaries, tokens and offer, blocks with noop, products and copies, bundles, the scale (J, l, L, G, M with dust = 1/H, H = M^(J⁴), fee(u) = dust + u/G^64), rolls, coupons and product coupons, palettes with slot rates and costs and accepted coupons, menus, fitting slot lists and extras, slot-list bookkeeping and Same, stamps, ports, the wallet catalog W, supplier and native ports, wrate, werr, toll, needs, Has, moves, mints, wallets with shelf, ink, spent, table and wire, bills, masks, warm-ups, quotes, the twelve laws Sound(extra) and the wallet bank are those of SimultaneousFeasibilityOfPrices, cited by section where used. Juxtapositions of slot lists, contexts, blocks and bundles are written ⊔.
- **Inequalities of the scale used by the routes.** dust = 1/H > 0; fee(u) ≥ dust for u ≥ 0; 1 ≤ M ≤ H; G ≥ L^32 ≥ l^1024 ≥ (10^6)^1024 > 7 (SimultaneousFeasibilityOfPrices §1.5(a)–(b)).
- **Chosen data.** Four objects are chosen: value_S(w), by Hilbert's choice among the values at openings (4.11(b)); fuel(S), a seat of fuel whose root is not a root of the trace of S (4.12); the code of a station (ActivationOfProjectedProducts §5.12(c)); and test values (ActivationOfProjectedProducts §3.7). Every statement is made about a characterising property: 4.11(c) shows that at a state of a ready expedition the value of a coherent function is its value at every opening, and 4.12 shows that a wire does not depend on the fresh fuel seat. The wallet of a stage that is not a state may depend on the choices; no statement here is about it.
- **Words with other meanings.**
  - A *ticket* (3.8) is a wallet slot with a tag, not a ticket of the inventory contract (menu(m), cut(f), trade(t), add(j), SimultaneousFeasibilityOfPrices §1.7(h)).
  - A *cut* (take, give, prop, freeze) (5.14) is neither the law Cut(p, f) nor the ticket cut(f) of SimultaneousFeasibilityOfPrices §1.7(d), (h).
  - *Supply* has two senses here: supply(b), the renaming of the catalog into the wallet catalog (SimultaneousFeasibilityOfPrices §3.11(a)), always written with its argument; and a supply off a set of roots, a box of fresh tickets (3.8).
  - *Side* has two senses: the side test of a quote (2.7) and a side of a cut (5.14).
  - *Ready*: readiness of an expedition (2.6) is neither "τ is ready for (A, B)" (ActivationOfProjectedProducts §4.10) nor a ready reel (PressureLawsAndTaggedPacketsPartIV §2.2). *Good*: τ good for X (above), and a good wallet (5.15). *Foot*: the foot of a stage (3.8); "X is a foot of τ" is written "τ is good for X".
  - *Bank* is the wallet bank of SimultaneousFeasibilityOfPrices §3.12(e), not the bank of an arena of ActivationOfProjectedProductsPartIV.
  - *Fee*: the fee of a row (ActivationOfProjectedProducts §3.6(b)), fee(u) of the scale, and "appended at fee c" (ActivationOfProjectedProducts §3.8) are three different uses.
  - *Stage*, *stock*, *draw* and *deal* name the objects of 3.8 and 5.14, not the stages of PressureLawsAndTaggedPacketsPartV or SimultaneousArithmeticRealization, nor the stocks of reels of PressureLawsAndTaggedPacketsPartIV §2.2.
  - *Ready*, *cut* and *mask* also name the ready plans, the cut on narrow wings and the masks of PressureLawsAndTaggedPacketsPartXII; *stamp* and *receipt* the stamps and receipts of PressureLawsAndTaggedPacketsPartXI; *port*, *station* and *machine* the ports, the stations on desks and the machine game of PressureLawsAndTaggedPacketsPartV. Those are objects on desks, flows and scenes, not the readiness of 2.6, the machines of 2.4, the cuts and receipts of 5.14, the stamps, masks and ports of SimultaneousFeasibilityOfPrices §3.11 or the stations of ActivationOfProjectedProducts §1.2(a).
- **Conventions with witnesses.**
  - *The action of permutations.* ρ(s, d) pulled back along π is ρ(πs, d), since r@d becomes (πr)@d; so π·start(s) = start(πs) carries the foot ρ(s, 0) to the foot ρ(πs, 0) (1.1, Checks).
  - *Entropy of a root symbol.* H_(start{r})(r@0; r) = e(r), the value of r@0 + r@1 on start{r} (ActivationOfProjectedProducts §4.9(b)); at e(r) = log 2 this is ≈ 0.693147.
  - *The stress at depth −1.* On start{y}, p(y@(−1)) = −e(y): a read below the start costs a negative multiple of the rate, which is the sign of the leak clause of soundness (3.8).
- **Formal statements.** The roadmap's Lean file states no theorem. Its four headlines (the twelve laws at a state, soundness under every supply, the reverse estimate and the triangle) are about expeditions, stages, traces, prices and wallets, whose carriers (the traces and prices of ActivationOfProjectedProducts, the palettes and wallets of SimultaneousFeasibilityOfPrices) are not in the pinned Mathlib or Tau Ceti; its docstring names the four headlines and these missing carriers. The counting fact behind availability (a slot-preserving injection of the indices of a lot into the tickets when every slot carries enough tickets) is a step of the route of 3.9(a), not a headline.

## Layer 1: relabelling, thawing and the bounce of traces

This layer completes the letter calculus of ActivationOfProjectedProducts with three tools used throughout: permutations of roots act on traces and keep every price; a trace can be thawed to the start trace of its roots at no gain; and a trampoline, a package of four appending clauses and an activation bound, moves a signal one unit deeper at the price of a fresh seat.

### 1.1 Relabelling of traces

For a permutation π of roots and a trace τ, the *relabelled trace* π·τ has roots π(roots τ), the rows of τ with their tests pulled back along π and their fees kept, and the earnings of τ.

**Statement.** Let π, σ be permutations of roots and τ a trace.

(a) 1·τ = τ and (πσ)·τ = π·(σ·τ). π·τ has as many rows as τ, the same clock scales, the same filter along which bills converge and the same fee at every clock. π·start(s) = start(πs), π·(τ + s) = π·τ + πs, and π·(τ.step(A, B)) = (π·τ).step(π*A, π*B) for exact A, B.

(b) For every chart c, mode v, test T at v and clock, the bill of π·τ on the image chart πc for π*T equals the bill of τ on c for T. Hence the limits of bills, q at every mode, p and the gain at every place are invariant: q_(π·τ)(v, π*T) = q_τ(v, T), p_(π·τ)(π*X) = p_τ(X), the gain of π·τ at π*X is that of τ at X, and H_(π·τ)(π*X; f∘π) = H_τ(X; f) for every exact X and signal f.

(c) Valid, good, discounts, appending at a fee and knowledge pass from (τ, X, Y) to (π·τ, π*X, π*Y): if X is valid at v for τ, π*X is valid at v for π·τ; if τ is good for X, π·τ is good for π*X; a discount of X against Y at fee φ for τ is one of π*X against π*Y for π·τ; if Y may be appended to X at fee c on τ, then π*Y may be appended to π*X at fee c on π·τ; and if Y is known from X on τ, π*Y is known from π*X on π·τ.

(d) If the rows of τ are based on roots τ, then π·τ depends only on the restriction of π to roots τ, and π·τ = τ when π fixes every root of τ.

Route (T1).
- (a) From the definitions; the step after (b), its new row's fee being a price and its new earnings gains, both invariant by (b).
- (b) Renaming a chart by π keeps its price of a pulled-back test (ActivationOfProjectedProducts §5.12(b)), and keeps its leads and taxes: the lead of πp is the pull-back of the lead of p and e(πp) = e(p) for every spot p (ActivationOfProjectedProducts §§2.5 and 5.12(a)). So the extended increment of π*T on πc equals that of T on c; with (a) the bills agree term by term, and π carries the filter of sound charts to itself (ActivationOfProjectedProducts §5.12(b)).
- (c) From (b), every test being the pull-back along π of its pull-back along π⁻¹.
- (d) A row based on the roots is the same for two permutations that agree there (ActivationOfProjectedProducts §5.12(a)).

*Needs:* PressureLawsAndTaggedPackets §1.6; ActivationOfProjectedProducts 2.5; ActivationOfProjectedProducts 3.6; ActivationOfProjectedProducts 3.7; ActivationOfProjectedProducts 3.8; ActivationOfProjectedProducts 4.9; ActivationOfProjectedProducts 4.10; ActivationOfProjectedProducts 4.11; ActivationOfProjectedProducts 5.12.

Locators: OAI26lib LX/Relabel.lean (push, rootsTest_pull, chart_q, chart_lead, chart_tax, chart_inc, row, perm, perm_one, perm_mul, w_perm, z_perm, far_perm, fee_perm, frozen_perm, bill_perm, limit_perm, q_perm, p_perm, H_perm, gain_perm, perm_step, perm_start, perm_enlarge, Supported.congr, Supported.fixed, Valid.perm, Good.perm, Discount.perm, May.perm, Knows.perm); proved in the collection's Lean development.

*Status:* definitions; (a)–(d) T1.

**Checks.**

- *The direction of the action.* Let π be the 3-cycle r ↦ r′ ↦ r″ ↦ r of three roots of one colour with rate log 2. Then π·start{r} = start{r′}, the foot r@0 becomes (πr)@0 = r′@0, and H_(start{r′})(r′@0; r∘π) = H_(start{r′})(r′@0; r′) = log 2 ≈ 0.693147 = H_(start{r})(r@0; r), as (b) says. Pushing roots by π while pulling tests back along π⁻¹ would pair start{r′} with the signal r∘π⁻¹ = r″, which is not live at r′@0 (it is not based on {r′}): the invariance would fail.
- *Fixed roots.* For τ = start(s), a permutation fixing s pointwise gives π·τ = start(πs) = τ, as (d) says. A permutation with πs ≠ s, for instance one sending a root of s outside s, changes the roots, so π·τ ≠ τ. A permutation that permutes s within itself, such as the transposition of two roots r, r′ of s of one colour, gives π·τ = start(πs) = start(s) = τ although it moves r and r′: fixing a trace does not fix its roots one by one, and this is how a motion (4.11(a)) fixes a trace while exchanging two tickets (3.10, route).

### 1.2 Thawing

Let τ be a trace good for an exact X.

**Statement.**

(a) If start(roots τ) bids x in the cold mode for ρ(roots τ, 0) + X, then p_τ(X) ≤ x.

(b) If f is live at X on τ, then H_τ(X; f) ≤ H_(start(roots τ))(ρ(roots τ, 0); f).

(c) If moreover s ⊆ roots τ and f is live at ρ(s, 0) on start(s), then H_τ(X; f) ≤ H_(start(s))(ρ(s, 0); f).

Route (T1).
- (a) Put as many zeros as τ has rows in front of a clock: every row is read at depth 0 with fee weight 0, so the bill of τ at the shifted clock is the bill of start(roots τ) for R + X, R the sum of the row tests at depth 0. R is based on the roots, hence known from ρ(roots τ, 0) (ActivationOfProjectedProducts §4.9(c)), and the bid for ρ(roots τ, 0) + X gives one for R + X (ActivationOfProjectedProducts §3.8(a), (d)). For y > x some sound chart carrying the rows and X has a clock at which that bill is below y, and p_τ(X) is at most every bill of a valid test on such a chart (ActivationOfProjectedProducts §3.7(b)); so p_τ(X) ≤ y for every y > x.
- (b) (a) for X@0 + f@1, with the bid of start(roots τ) for ρ(roots τ, 0) + f@1 (ActivationOfProjectedProducts §4.11(a)) furnished with X, which is known from ρ(roots τ, 0) (ActivationOfProjectedProducts §§4.9(c) and 4.11(b)).
- (c) roots τ = s ⊔ t with t = roots τ \ s, start(roots τ) = start(s) + t and ρ(roots τ, 0) = ρ(s, 0) + ρ(t, 0); the disjoint part t does not change H (ActivationOfProjectedProducts §4.11(d)); then (b).

*Needs:* PressureLawsAndTaggedPacketsPartIV §1.1; ActivationOfProjectedProducts 3.6; ActivationOfProjectedProducts 3.7; ActivationOfProjectedProducts 3.8; ActivationOfProjectedProducts 4.9; ActivationOfProjectedProducts 4.10; ActivationOfProjectedProducts 4.11.

Locators: OAI26lib LX/Thaw.lean (pre, screen, screen_based, pre_taps, bill_pre, Good.thaw, Good.H_start, Good.H_origin); proved in the collection's Lean development.

*Status:* T1.

**Checks.**

- *Thawing forgets the frozen rows.* Let r be a root of rate log 2 and τ the step of start{r} at the ready pair (r@1, 0) (ActivationOfProjectedProducts §4.10). After the step the empty test is a foot, r is live at 0 and r@1 may be appended to 0 at fee 0 (ActivationOfProjectedProducts §4.10(d)), so H_τ(0; r) = 0, while the right side of (b) is H_(start{r})(r@0; r) = log 2 ≈ 0.693147. So (b) is strict here, and its reverse is false.
- *A start trace is its own thaw.* For τ = start(s) and X = ρ(s, 0), both sides of (b) are H_(start(s))(ρ(s, 0); f).

### 1.3 Trampolines and the bounce

Let X, Y be abelian groups, fuel a station with alphabet F, f a seat of fuel, p a station with alphabet X, x : Ω → X, y : Ω → Y, z ↦ y_z a map from the seats of p to signals Ω → Y, and m, b, c, ℓ, ε reals. These data form a *trampoline* if, in every trace and for every seat z of p:
- y is live at x + f, and y_z is live at z + f;
- *copy*: (x + z)@1 may be appended to (x + z)@0 at fee c;
- *forward*: (y + y_z)@(1 + b) may be appended to (x + z)@1 + f@m at fee ε;
- *up*: y_z@1 may be appended to z@1 + f at fee ε;
- *down*: y_z@(−1 − b) may be appended to z@(−1) + f@(−m) at fee ε;
- *activation*: when the roots of f and z differ, c ≤ H_(start{f, z})(z + f; y_z) + ℓ.

The *bounce* of (f, x, y, m, b, err) is the statement: for every trace τ whose roots do not contain the root of f and every exact A with τ good for A + x, p_τ(A + x@1) + m·rate(fuel) ≤ p_(τ+{f})(A + x + f@m + y@(1 + b)) + err.

**Statement.**

(a) (*Joint move.*) Given a trampoline, a seat z of p, an exact A, a trace τ and reals u, v: if τ bids u in the cold mode for A + x + f@m + y@(1 + b) + z and v for A@0 + x + f + z@1, then τ bids u + c + ε + v + ε in the cold mode for A + x@1 + f@m + z@1 + y_z@(2 + b).

(b) (*Bounce.*) A trampoline gives the bounce of (f, x, y, m, b, ℓ + 3ε).

Route (T1).
- *Rules on tests.* g@d ≤ g@d′ for d ≤ d′; φ(g)@d ≤ g@d for every map φ of the values of g (the read of a pair contains the reads of its coordinates); (g ± h)@d ≤ T when g@d ≤ T and h@d ≤ T. These are PressureLawsAndTaggedPackets §1.6 (a test determining g and h at depth d determines every function of them) with PressureLawsAndTaggedPacketsPartIV §1.1(o) (g@d ≤ T exactly when T determines g at depth d). g@s is stitched from X and an exact Y when g@d ≤ X, g@d′ ≤ Y and s ≤ d + d′; an exact B with B ≤ X and B@0 ≤ Y is stitched from them; sums of stitched tests and tests below a stitched test are stitched (ActivationOfProjectedProducts §2.3(d)); a bid stitched with a cold bid bids the stitched test at the sum, and each of copy, forward, up and down is applied to a bid whose test contains the test it appends to (ActivationOfProjectedProducts §3.8(a)).
- *First stitch, which proves (a).* Copy and forward applied to the bid u of M + z, M = A + x + f@m + y@(1 + b), give a bid u + c + ε of M + z + (x + z)@1 + (y + y_z)@(1 + b), which contains L = A + (x + z)@1 + f@m + z + y_z@(1 + b). Up applied to the bid v gives a bid v + ε of A@0 + x + f + z@1 + y_z@1, which contains R, the same test with (x + z)@0 added. From L and R are stitched A (A ≤ L, A@0 ≤ R), f@m (m ≤ m + 0), z@1 (1 ≤ 0 + 1), (x + z)@1 (1 ≤ 1 + 0) and y_z@(2 + b) (2 + b ≤ (1 + b) + 1); and x@1 lies below (x + z)@1 + z@1.
- *(b).* ρ = τ + {f} is good for M: a fresh seat at depth m keeps a good test good (ActivationOfProjectedProducts §5.13(c)), and y is live at x + f. Take a seat z of p whose root is not a root of ρ (ActivationOfProjectedProducts §5.12(d)), σ = ρ + {z}, e = rate(fuel), e′ = rate(p). Cold bids of σ: M + z at p_ρ(M); A@0 + x + f@d + z@s at d·e + s·e′, A + x being good and priced 0 at depth 0 and a fresh seat at depth t adding t times its rate (ActivationOfProjectedProducts §5.13(c)). By (a) with u = p_ρ(M) and v = e′, σ bids p_ρ(M) + c + ε + e′ + ε for A + x@1 + f@m + z@1 + y_z@(2 + b). Down applied to the bid −m·e − e′ of A@0 + x + f@(−m) + z@(−1) gives a bid −m·e − e′ + ε of that test plus y_z@(−1 − b). The second stitch, from these two bids, gives A, x@1 (1 ≤ 1 + 0), z@0 (0 ≤ 1 − 1), f@0 (0 ≤ m − m) and y_z@1 (1 ≤ (2 + b) − (1 + b)): a bid p_ρ(M) + c + 3ε − m·e of A + x@1 + z + f + y_z@1. On σ = τ + {f, z} that test is priced p_τ(A + x@1) + p_(start{f,z})(z + f + y_z@1) (independent parts, ActivationOfProjectedProducts §4.9(d): τ is good for A + x@1, which has the depth-0 reads of A + x, and start{f, z} for z + f + y_z@1, y_z being live at z + f), and the second term is H_(start{f,z})(z + f; y_z) ≥ c − ℓ by activation. So p_τ(A + x@1) + m·e ≤ p_ρ(M) + ℓ + 3ε.

*Needs:* PressureLawsAndTaggedPackets §1.6; PressureLawsAndTaggedPacketsPartIV §1.1; ActivationOfProjectedProducts 2.3; ActivationOfProjectedProducts 3.7; ActivationOfProjectedProducts 3.8; ActivationOfProjectedProducts 4.9; ActivationOfProjectedProducts 4.11; ActivationOfProjectedProducts 5.12; ActivationOfProjectedProducts 5.13.

Locators: OAI26lib LX/Trampoline.lean (Trampoline, Bounce), LX/Bounce.lean (joint, bounce); proved in the collection's Lean development.

*Status:* definitions; (a), (b) T1.

**Checks.**

- *The bounce arithmetic.* (u + c + ε + e′ + ε) + (−m·e − e′ + ε) = u + c + 3ε − m·e, and with H ≥ c − ℓ this leaves err = ℓ + 3ε. At u = 2, c = 1, ε = 0.1, e′ = 0.5, m = 3, e = 0.2: 3.7 + (−1.0) = 2.7 = 2 + 1 + 0.3 − 0.6. Counting one ε per appending clause used (copy at fee c, then forward, up and down at ε each) gives exactly 3ε; the copy fee c is cancelled by the activation bound, which is why the activation clause compares c, not 0, with H.
- *The depths of the second stitch.* 1 ≤ 1 + 0, 0 ≤ 1 − 1, 0 ≤ m − m and 1 ≤ (2 + b) − (1 + b) hold with equality for all m and b: the joint move must reach y_z at depth 2 + b, one unit beyond the 1 + b of forward, or the down clause at −1 − b would leave y_z at depth 0, where it is free and the bounce would say nothing.

### Examples

The 3-cycle relabelling of a start trace (1.1); the step of start{r} freezing r@1, where thawing is strict (1.2); the bounce arithmetic at u = 2, c = 1, ε = 0.1 (1.3).

### Dependencies

1.1 needs PressureLawsAndTaggedPackets §1.6; ActivationOfProjectedProducts 2.5; ActivationOfProjectedProducts 3.6; ActivationOfProjectedProducts 3.7; ActivationOfProjectedProducts 3.8; ActivationOfProjectedProducts 4.9; ActivationOfProjectedProducts 4.10; ActivationOfProjectedProducts 4.11; ActivationOfProjectedProducts 5.12. 1.2 needs PressureLawsAndTaggedPacketsPartIV §1.1; ActivationOfProjectedProducts 3.6; ActivationOfProjectedProducts 3.7; ActivationOfProjectedProducts 3.8; ActivationOfProjectedProducts 4.9; ActivationOfProjectedProducts 4.10; ActivationOfProjectedProducts 4.11. 1.3 needs PressureLawsAndTaggedPackets §1.6; PressureLawsAndTaggedPacketsPartIV §1.1; ActivationOfProjectedProducts 2.3; ActivationOfProjectedProducts 3.7; ActivationOfProjectedProducts 3.8; ActivationOfProjectedProducts 4.9; ActivationOfProjectedProducts 4.11; ActivationOfProjectedProducts 5.12; ActivationOfProjectedProducts 5.13.

## Layer 2: machines, expeditions and readiness

This layer defines the data of an expedition: a machine with its translator and the conditions under which it works and moves signals forward; the expedition over a palette, with its spent height, fresh lots and the cash condition Pay; the sixteen hypotheses of readiness; and the quotes that make up the extra of an expedition.

### 2.4 Machines

A *machine* on a grid g (SimultaneousFeasibilityOfPrices §1.1(a)) for the environment E consists of: a predicate Typed(α, x) on signals x : Ω → labels(α), for the shapes α on g; for each shape α a station dummy(α) with alphabet labels(α); a type F and a station fuel with alphabet F; a real delay; and the *translator* T(f, α, x) : Ω → labels(α), for a seat f of fuel, a shape α and a signal x : Ω → labels(α). x is *typed on α* when Typed(α, x).

The machine *works* if:
- (1) a finite family of signals x_i typed on shapes α_i gives a signal (with coordinates x_i) typed on the product Π_i α_i;
- (2) a signal typed on α composed, label by label, with a homomorphism α → β is typed on β;
- (3) *capacity*: for x typed on α and reals s ≤ t, in every trace x@t may be appended to x@s at fee (t − s)·vol α;
- (4) rate(dummy α) = vol α; (5) ht(dummy α) = 0; (6) every seat of dummy(α) is typed on α; (7) ht(fuel) = 0;
- (8) T(f, α, x) is typed on α when x is;
- (9) T(π·f, α, x∘π) = T(f, α, x)∘π for x typed on α and every permutation π of roots, π·f being the seat whose root is π(root f);
- (10) T(f, α, x) is live at x + f in every trace, for x typed on α;
- (11) for x typed on α, a homomorphism a : α → β and every depth d, in every trace (T(f, β, a∘x) − a∘T(f, α, x))@d may be appended to the empty test at fee 0.

For a shape α and a real c:
- *Forward(α, c)*: for every seat f of fuel, x typed on α, reals t, b and every trace, T(f, α, x)@(t + b) may be appended to x@t + f@(delay·b) at fee (|t| + |b|)·c;
- *Active(α, c)*: for every seat f of fuel and seat z of dummy(α) with different roots, vol α ≤ H_(start{f, z})(z + f; T(f, α, z)) + c.

*Needs:* PressureLawsAndTaggedPackets §1.6; ActivationOfProjectedProducts 1.2; ActivationOfProjectedProducts 3.6; ActivationOfProjectedProducts 3.7; ActivationOfProjectedProducts 3.8; ActivationOfProjectedProducts 4.9; ActivationOfProjectedProducts 4.11; ActivationOfProjectedProducts 5.12; SimultaneousFeasibilityOfPrices 1.1.

Locators: OAI26lib IPC/Machine.lean (Machine, Works, Forward, Active).

*Status:* definitions.

**Checks.**

- *Capacity at equal depths.* At s = t, (3) asks fee 0, which every x satisfies: x@t ≤ x@t, and a smaller test may be appended at fee 0 (ActivationOfProjectedProducts §3.8(c)).
- *Active excludes the zero translator.* For T ≡ 0 the right side of Active(α, c) is H(z + f; 0) + c = c, H of a constant being 0 (ActivationOfProjectedProducts §4.11(c)); so Active(α, c) fails for c < vol α, though T ≡ 0 satisfies Forward(α, 0), a constant being appended to any test at fee 0.
- *Forward excludes the identity translator.* For T(f, α, x) = x, Active(α, 0) holds: on start{f, z}, H(z + f; z) is the value of z@0 + f@0 + z@1, which is rate(dummy α) = vol α by (4) and ActivationOfProjectedProducts §4.9(b). But Forward(α, c) at t = 0, b = 1 for x = z on start{z, f} would bid z@0 + f@delay + z@1 at delay·rate(fuel) + c, while its value is vol α + delay·rate(fuel) (ActivationOfProjectedProducts §§3.8(a) and 4.9(b)); so it fails for c < vol α. At vol α = 1, readiness asks Forward(α, dust) and Active(α, fee(1)) with dust and fee(1) = dust + G^(−64) both below 1, which excludes both translators.

### 2.5 Expeditions

An *expedition* D for the environment E and a palette P (SimultaneousFeasibilityOfPrices §1.6(c)) consists of:
- a machine on the grid of P (2.4);
- an injection place from the places of the clock of P into the finite places of the number field of E, such that the clock's hot port at v is E's port at place(v);
- a root y, the *shared root*, and a real leak;
- for every slot s of the catalog of P, a type Base(s), a station raw(s) with alphabet Base(s), and for each seat x of raw(s) a signal issue_s(x) : Ω → Sym(s), Sym(s) the alphabet of s.

The *mode* of a clock mode v is place(v) for a place v and the cold mode for the cold v; tests at the clock's ports are read at E's ports through the equality of ports, and this transport keeps 0, sums, ≤, pull-backs, stitching and exact reads.
- spent(τ) = Σ_(r∈roots τ) ht(r) − Σ_v wt(v)·earned_τ(place v), the second sum over the places of the clock.
- A *fresh lot* for a slot list l of the catalog is a batch z of seats z_i of raw(slot i) (ActivationOfProjectedProducts §5.12(c)); for a context c of the catalog, label_c(z) : Ω → Ω_c is the signal whose i-th symbol is issue(z_i).
- For a trace τ, an exact G, a coupon d of P and a real c, *Pay(τ, G, d, c)* says: for every x typed on the source shape of d and live at G, and every fresh lot z for the noise slots of d whose roots are disjoint from roots τ,

      L·H_τ(G; x) − 2L·𝔼_t H_(τ+roots z)(G + z; d.test_t(x, label(z))) − S_d − c ≤ spent(τ),

  where L is the number L of the scale of P, S_d the real S of d, 𝔼_t the mean over the seeds t of the roll of P (Mathlib `Finset.expect`), and the test of d is applied repetition by repetition to the labels of x and of the noise.

*Needs:* §2.4; PressureLawsAndTaggedPackets §1.6; Mathlib `Finset.expect`; ActivationOfProjectedProducts 1.1; ActivationOfProjectedProducts 2.3; ActivationOfProjectedProducts 3.6; ActivationOfProjectedProducts 3.8; ActivationOfProjectedProducts 4.11; ActivationOfProjectedProducts 5.12; SimultaneousFeasibilityOfPrices 1.1; SimultaneousFeasibilityOfPrices 1.4; SimultaneousFeasibilityOfPrices 1.5; SimultaneousFeasibilityOfPrices 1.6.

Locators: OAI26lib IPC/Expedition.lean (Expedition, mode, ports, test, spent, Fresh, label, Pay), IPC/TestCast.lean (tcast, lift_zero, lift_add, lift_mono, lift_pull, lift_stitch, lift_exact, test_zero, test_add, test_mono, test_pull, test_stitch, test_exact, test_sum).

*Status:* definitions; the transport of tests T1.

**Checks.**

- *The spent height of the start trace of y.* spent(start{y}) = ht(y), the start trace having earnings 0 (ActivationOfProjectedProducts §3.6(b)); it is 0 exactly when ht(y) = 0, clause (5) of readiness.
- *Pay at the empty list of coupons.* Let the machine work and let d be the product of the empty list of coupons: its source is the empty product of shapes, its noise empty, its tests constant and S_d = 0. A signal into the labels of the empty product is constant and typed by (1) of 2.4, a constant is live at every G, and H of a constant is 0 (ActivationOfProjectedProducts §4.11(c)); so for τ good for G, Pay(τ, G, d, 0) holds exactly when spent(τ) ≥ 0. This is the route of the law spent in 5.15.

### 2.6 Readiness: the sixteen hypotheses

D is *ready* if:
- (1) wt(v) = 1/[K : ℚ] for every place v of the clock, K the number field of E;
- (2) the machine works;
- (3) Forward(α, dust) and (4) Active(α, fee(vol α)) for every shape α with vol α ≤ H;
- (5) ht(y) = 0;
- (6) leak ≥ 0;
- (7) ht(raw s)/Z ≤ cost(s) and (8) rate(raw s) = rate(s), the palette's rate of s, for every slot s of the catalog; ht(raw s)/Z is the height of the root of a seat of raw(s) (ActivationOfProjectedProducts §5.12(c));
- (9) issue_k(x) is typed on the shape of k for every key k and seat x of raw(k);
- (10) issue_s(π·x) = issue_s(x)∘π for every permutation π of roots fixing y;
- (11) every seat x of raw(s) satisfies x = r∘issue_s(x) for some map r;
- (12) issue_s(x) is live at x + y in every trace;
- (13) in every trace, issue_s(x)@t may be appended to x@t + y at fee |t|·dust, for every real t;
- (14) in every trace, issue_s(x) may be appended to x + y@(−1) at fee leak;
- (15) *absorption*: for a key k, seats x, z of raw(k) and a seat f of fuel such that y, x, z, f have four distinct roots, on start{y, x, z, f}, H(y + x + z + f; issue_k(x) − T(f, shape k, issue_k(z))) ≤ rate(k) + dust;
- (16) *cash*: for every slot list l of at most H accepted coupons, every trace τ with nonnegative earnings having y among its roots and every exact test side with τ good for y + side, Pay(τ, y + side, Πl, Σ_(d∈l) fee(vol src d)), Πl the product coupon of l (SimultaneousFeasibilityOfPrices §1.6(b)).

Comparison with the manuscript, one line each. OAI26TSF states the hypotheses of Theorem 9.9 (p. 238) on pp. 240–241.
- Decorations cost at most τ|t| ("Realizing expressions on the chosen inputs", p. 240) correspond to (13), with dust for τ.
- Shared symbols y of height 0 correspond to (5).
- Dummies of height 0 attaining capacity correspond to (4)–(6) of 2.4, fuel blocks of height 0 to its (7); the capacity requirement stated after Definition 9.16 (p. 240) to its (3).
- Linearity, item (1) of "Linearity and repeated translation" (p. 241), corresponds to (11) of 2.4.
- Translation of depths, item (2) there, corresponds to (3) here; its reverse estimate is a hypothesis there, while the hypothesis here is (4), a lower bound for the entropy of the translate of a dummy, from which 4.13(b) derives the reverse estimate.
- Directed absorption, item (3) there (Y ± TX at two strictly increasing tiers), corresponds to (15): one sign, two seats of one station, no tiers.
- The score bound for several demands on one input (p. 241), asked for inputs realized in allowed arenas, corresponds to (16), for every typed live signal on every trace with nonnegative earnings, the height of the joint input being replaced by spent(τ) and each coupon charged fee(vol src).
- The manuscript asks all this for all sufficiently large d, averaged over systems and tiers; here there is one trace, no systems, no tiers and an arbitrary scale.

*Needs:* §§2.4 and 2.5; ActivationOfProjectedProducts 3.8; ActivationOfProjectedProducts 4.11; ActivationOfProjectedProducts 5.12; SimultaneousFeasibilityOfPrices 1.5; SimultaneousFeasibilityOfPrices 1.6.

Locators: OAI26lib IPC/Expedition.lean (Ready); for the weight in (1), lean/OAI/NumberTheory/RankCircuits/DeskTheory/API.lean (wt, the inverse of the degree of K over ℚ).

*Status:* definitions.

**Checks.**

- *The scale inequalities of the routes.* fee(u) − dust = u/G^64 ≥ 0 for u ≥ 0, so fee(vol α) + 6·dust ≤ 7·fee(vol α) (used in 4.13(b)); and G > 7 gives 3·err + 7·fee ≤ 7·(err + fee) ≤ G·(err + fee) for err, fee ≥ 0 (used in 5.15). At err = 0.1 and fee = 0.01: 0.37 ≤ 0.77 ≤ G·0.11.
- *Clause (13) at depth 0 adds nothing to (12).* At t = 0, (13) asks issue_s(x)@0 to be appended to x@0 + y at fee 0, which already follows from (12) (a signal known from B is appended to B at depth 0 at fee 0, ActivationOfProjectedProducts §3.8(d)); the content of (13) is the linear cost |t|·dust at t ≠ 0, which 3.10 uses at |t| ≤ 1.

### 2.7 Reads and quotes

For a trace τ, a table p on the token catalog (SimultaneousFeasibilityOfPrices §1.7), a clock mode v, a test side at E's port of mode(v), a real base, a context c of token symbols and x : Ω → Ω_c, *Reads(τ, p, v, side, base, c, x)* says: for all starts s and tests t on Ω_c, with T = ỹ + side + (reveals_c(s) + t) pulled back along x, τ is valid for T at mode(v) and p(c, v, s, t) = q_τ(mode v, T) − base. A coordinate of x at a key is *of type* if it is typed on the shape of the key; coordinates at auxiliary slots always are.

*Quote(m, p)*, for a menu m, consists of two conditions.
- (*fresh*) For every clock mode v there are a trace τ with y among its roots and a test side with τ valid for ỹ + side at mode(v) such that: if v is cold, side = G̃ for an exact G with G@0 = G, τ good for y + G and p_τ(y@(−1) + G) ≤ −e(y) + H·leak; and for every context c of the catalog whose offered slot list fits m and every fresh lot z for c whose roots avoid roots τ, Reads(τ + roots z, p, v, side, q_τ(mode v, ỹ + side), offer(c), label_c(z)).
- (*realization*) For every clock mode v and every context c of token symbols whose slot list fits m there are τ, side, base and x with y among the roots of τ, every coordinate of x of type, Reads(τ, p, v, side, base, c, x), and, for every context b of the catalog with offer(b) ⊔ c fitting m and every fresh lot z for b whose roots avoid roots τ, Reads(τ + roots z, p, v, side, base, offer(b) ⊔ c, (label_b(z), x)).

The *extra* of D is extra(m) = {p : Quote(m, p)}, for every menu m; offer(c) is the catalog context renamed into token symbols (SimultaneousFeasibilityOfPrices §1.2(c)).

Comparison with the manuscript. Q7 (OAI26TSF, p. 239) asks for the closed convex hull of realized vectors over one common history, and SimultaneousFeasibilityOfPrices §1.7(c) for the convex hull of extra(m). The manuscript restricts that history (at most H primitive occurrences, y used only through decorations; the paragraph on Q7, p. 242), while a quote takes any trace with y among its roots and asks, in the cold mode, the bound in (fresh).

*Needs:* §§2.4 and 2.5; PressureLawsAndTaggedPackets §1.6; ActivationOfProjectedProducts 3.7; ActivationOfProjectedProducts 4.9; SimultaneousFeasibilityOfPrices 1.1; SimultaneousFeasibilityOfPrices 1.2; SimultaneousFeasibilityOfPrices 1.4; SimultaneousFeasibilityOfPrices 1.5; SimultaneousFeasibilityOfPrices 1.7.

Locators: OAI26lib IPC/Expedition.lean (Reads, type, Quote, extra).

*Status:* definitions.

**Checks.**

- *The cold bound at the start trace of y.* For τ = start{y} and G = 0, p_τ(y@(−1)) = −e(y) (ActivationOfProjectedProducts §4.9(b)), so the cold bound of (fresh) holds with the margin H·leak, which is ≥ 0 exactly when leak ≥ 0; 5.15 uses this bound with G the tray of a box and the margin ink·leak ≤ H·leak.

### Examples

The zero translator and the identity translator, each failing one of Active and Forward (2.4); Pay at the empty list of coupons (2.5); the scale inequalities at err = 0.1, fee = 0.01 (2.6); the cold bound on start{y} (2.7).

### Dependencies

2.4 needs PressureLawsAndTaggedPackets §1.6; ActivationOfProjectedProducts 1.2; ActivationOfProjectedProducts 3.6; ActivationOfProjectedProducts 3.7; ActivationOfProjectedProducts 3.8; ActivationOfProjectedProducts 4.9; ActivationOfProjectedProducts 4.11; ActivationOfProjectedProducts 5.12; SimultaneousFeasibilityOfPrices 1.1. 2.5 needs 2.4; PressureLawsAndTaggedPackets §1.6; Mathlib `Finset.expect`; ActivationOfProjectedProducts 1.1; ActivationOfProjectedProducts 2.3; ActivationOfProjectedProducts 3.6; ActivationOfProjectedProducts 3.8; ActivationOfProjectedProducts 4.11; ActivationOfProjectedProducts 5.12; SimultaneousFeasibilityOfPrices 1.1; SimultaneousFeasibilityOfPrices 1.4; SimultaneousFeasibilityOfPrices 1.5; SimultaneousFeasibilityOfPrices 1.6. 2.6 needs 2.4 and 2.5; ActivationOfProjectedProducts 3.8; ActivationOfProjectedProducts 4.11; ActivationOfProjectedProducts 5.12; SimultaneousFeasibilityOfPrices 1.5; SimultaneousFeasibilityOfPrices 1.6. 2.7 needs 2.4 and 2.5; PressureLawsAndTaggedPackets §1.6; ActivationOfProjectedProducts 3.7; ActivationOfProjectedProducts 4.9; SimultaneousFeasibilityOfPrices 1.1; SimultaneousFeasibilityOfPrices 1.2; SimultaneousFeasibilityOfPrices 1.4; SimultaneousFeasibilityOfPrices 1.5; SimultaneousFeasibilityOfPrices 1.7.

## Layer 3: stages of tickets and their soundness

Fix an expedition D for E and P. This layer defines tickets and their boxes, stages with their foot, safety, symmetry, linear and absorbing tickets, soundness and states, and draws of lots; it proves the bookkeeping of openings and supplies, that fresh tickets are spectators which change no price, and that opening a state by any supply gives a sound stage.

### 3.8 Tickets, stages and states

- A *tag* at a slot s of the wallet catalog W (SimultaneousFeasibilityOfPrices §3.11(a)) is a signal Ω → Sym_W(s) with a root, its *location*, and a serial number in ℕ; a *ticket* is a slot with a tag at it; a *box* is a finite set of tickets; tray(a, d) = Σ_(x∈a) x@d, tray(a) = tray(a, 0), and sites(a) is the set of locations of the tickets of a.
- A slot is *owned* if it is a key at a non-native port; auxiliary slots are not owned. A ticket at a key slot is *typed* if its signal is typed on the shape of the port; tickets at auxiliary slots are typed.
- For a catalog slot s and a seat x of raw(s), buy(s, x) is the ticket at the supplier slot of s whose signal is issue_s(x), read through the identification of the alphabets of s and of its supplier slot (SimultaneousFeasibilityOfPrices §3.11(a)), with location the root of x and serial number 0; such tickets are *fresh*. A *supply off* a set r of roots is a box of fresh tickets with distinct locations, none of them in r.
- A *stage* is S = (τ, box, ink) with ink ∈ ℝ. base(a) = y + tray(box \ a), foot = base(∅) = y + tray(box); S.plus(a) = (τ + sites(a), box ∪ a, ink + #a); S *opens* T if T = S.plus(a) for a supply a off roots τ; shelf(t) is the number of tickets of the box at the key of the port t; slide(x, t) = base({x}) + x@t; stress = y@(−1) + tray(box).
- S is *safe* if τ is good for the foot, y ∈ roots τ, every ticket of the box is typed and sites(box) ⊆ roots τ.
- S is *symmetric* if for any two tags x, x′ at one slot whose tickets lie in the box, some permutation π of roots fixes y and τ (π·τ = τ, 1.1), has x∘π = x′ and x′∘π = x, and fixes the signal of every other ticket of the box.
- A ticket x is *linear* at S if p_τ(slide(x, t)) ≤ t·wrate(slot x) + werr(slot x) for every t with |t| ≤ 1.
- For tags x, x′ at the key of a port t, x *absorbs* x′ at S if for every seat f of fuel whose root is not in roots τ, H_(τ+{f})(foot + f; x − T(f, shape t, x′)) ≤ rate(t) + err(t), the rate and error of the stamp of t.
- S is *sound* if it is safe and symmetric, every ticket of its box is linear, any two distinct tickets of the box at one non-hero port absorb each other, ink ≥ 0, every earning of τ is ≥ 0, and p_τ(stress) ≤ −e(y) + ink·leak. A *state* is a sound stage all of whose tickets are owned.
- A *draw* x of a lot l (a slot list of W) is a tag x_i at each slot of l whose tickets are pairwise distinct; box(x) is the set of these tickets. stock(a, s) is the number of tickets of a at the slot s; a box a is *enough* for l if needs(l, t) ≤ stock(a, key t) for every non-native port t (needs as in SimultaneousFeasibilityOfPrices §3.11(b)).

**Statement.** A sum over box(x) is the sum over the indices of l. Draws x of l and x′ of l′ with disjoint boxes form the *pair* (x, x′), a draw of l ⊔ l′ whose box is the union, and every draw of l ⊔ l′ is such a pair. A draw z of an indexed product Π_i l_i has components z_i, draws of the l_i with pairwise disjoint boxes inside box(z). A tag at s is a draw of the one-slot lot (s).

Route (T1). The tickets of a draw are pairwise distinct, so i ↦ (ticket of x_i) is a bijection from the indices of l onto box(x); the pair is defined index by index on l ⊔ l′, its injectivity coming from the disjointness of the boxes, and a draw of l ⊔ l′ restricts to its two parts; components are restrictions to the indices of each factor.

Comparison with the manuscript. Definition 9.21 (OAI26TSF, p. 246: a port of rate r with error h, moving its read to t = ±1 costing at most tr + h) corresponds to linear tickets; the interchangeable copies of Definition 9.24 (p. 249) correspond to symmetry and draws.

*Needs:* §§1.1, 2.4, 2.5 and 2.6; ActivationOfProjectedProducts 3.7; ActivationOfProjectedProducts 3.8; ActivationOfProjectedProducts 4.9; ActivationOfProjectedProducts 4.11; ActivationOfProjectedProducts 5.12; SimultaneousFeasibilityOfPrices 1.1; SimultaneousFeasibilityOfPrices 1.6; SimultaneousFeasibilityOfPrices 3.11.

Locators: OAI26lib IPC/Stage.lean (Tag, Ticket, Box, tray, sites, owned, typed, buy, Ticket.Fresh, Supply, Stage, base, foot, plus, Opens, shelf, Safe, Symmetric, slide, Linear, Fueled, Absorbs, Sound, Stored, State), IPC/Box.lean (the lemmas on boxes, trays and sites), IPC/Draw.lean (Draw, box, mem_iff, card, sum_box, tray_box, pick, single, nil, dis_iff, pair, pair_box, unpair, nth, nth_sub, nth_dis), IPC/Stock.lean (stock, wanted, Enough, enough_iff); proved in the collection's Lean development.

*Status:* definitions; the statements on pairs, components and sums T1.

**Checks.**

- *The empty stage.* With an empty box, symmetry, linearity and absorption hold vacuously and the stress is y@(−1). On start{y} with ink 0 the foot y@0 is good and the leak clause reads p(y@(−1)) = −e(y) ≤ −e(y) (ActivationOfProjectedProducts §4.9(b)), with equality; no ticket is unowned. So (start{y}, ∅, 0) is a state, as 5.15(c) records.
- *Absorption is asked of distinct tickets only.* For one ticket x at a non-hero port, x absorbs x would ask H(foot + f; x − T(f, shape t, x)) ≤ rate + err with x read in the foot; soundness asks this only for distinct tickets, and the diag law of 5.15 bounds the difference of two copies through a third one.

### 3.9 Supplies and spectators

Let D be ready.

**Statement.**

(a) Opening is reflexive and transitive and enlarges the box and the roots; supplies are closed under subsets and under unions with disjoint sites; opening keeps the shelf at every non-native port. *Availability*: some T opened from S contains a draw of l if and only if S.box is enough for l; and for two openings T, U of such an S some opening V of S contains a draw of l, with T and V having a common opening, and so U and V.

(b) For a fresh ticket x: the signal of its location is a function of the signal of x; x is live at y + location; x may be appended to y@(−1) + location at fee leak; and ht(location) ≤ toll(slot x).

(c) (*Spectators.*) Let a be a supply off roots τ and τ good for X with y ≤ X. Then τ + sites(a) is good for X + tray(a) and p_(τ+sites a)(X + tray(a)) = p_τ(X); the same holds for q at every mode (for X̃ and tray(a)~), for the gain at every place, and for H of every signal live at X. For a test Y valid for τ at a mode v with ỹ ≤ Y, if Y + tray(a)~ is valid for τ + sites(a) at v, then q_(τ+sites a)(v, Y + tray(a)~) = q_τ(v, Y). And (τ + sites a).step(A, B + tray a) = τ.step(A, B) + sites(a) when τ is good for A + B and y ≤ A + B@0.

(d) spent(τ + sites a) ≤ spent(τ) + Σ_(x∈a) toll(slot x). If S is safe and a is a supply off roots τ, S.plus(a) is safe and the stress of S.plus(a) has price at most p_τ(stress of S) + #a·leak.

(e) (*Slides and the fuelled foot.*) If S is safe: τ is good for slide(x, t) for every ticket x of the box and real t, and for the stress; and τ + {f} is good for foot + f for every seat f of fuel whose root is not in roots τ. For every stage S, shape α, u typed on α, signals u and v into labels(α) live at the foot on τ, and every seat f of fuel: v − T(f, α, u) is live at foot + f on τ + {f}.

Route (T1).
- (a) Set bookkeeping. Availability: choose tickets slot by slot, an injection from the indices of l at s into the tickets at s by counting, and add fresh supply tickets for the slots that are not owned; the bridge draws a supply off the roots of both openings.
- (b) From (11), (12), (14) and (7) of 2.6: a seat's signal and its root's symbol are functions of each other, and the root of a seat of a station d has height ht(d)/Z (ActivationOfProjectedProducts §5.12(c)).
- (c) On U = τ + sites(a), the start trace of sites(a) with ρ(sites a, 0) is a disjoint spectator: U is good for X + ρ(sites a, 0) and its value is p_τ(X) (ActivationOfProjectedProducts §4.9(d)). X + ρ(sites a, 0) and X + tray(a) are each known from the other on U: tray(a) from y + ρ(sites a, 0) by (b), with y ≤ X, and ρ(sites a, 0) from tray(a) by (b); so U is good for X + tray(a). The value: by (b), tray(a) is known from y + ρ(sites a, 0), so U bids X + ρ(sites a, 0) + tray(a), hence X + tray(a), at p_τ(X); and ρ(sites a, 0) ≤ tray(a), each root symbol being a function of its ticket's signal by (b), so the value of X + ρ(sites a, 0) is at most that of X + tray(a) (ActivationOfProjectedProducts §3.8(e)). The same two steps hold for a valid test Y at a mode, where the validity of Y + tray(a)~ is the hypothesis. H by the first claim for X@0 + f@1; the gain for the dilations of X; the step by its charge and its gain.
- (d) The roots gain sites(a), each of height at most its toll by (b), and the earnings do not change. Safety by (c) and (9) of 2.6. Stress: tray(a) may be appended to y@(−1) + ρ(sites a, 0) at fee #a·leak by (b) summed (ActivationOfProjectedProducts §3.8(c)), and ρ(sites a, 0) is a free spectator.
- (e) slide(x, t) and the stress have the depth-0 reads of the foot, and whether τ is good for a test depends only on its depth-0 reads and its basing (ActivationOfProjectedProducts §3.7(c)); a fresh seat at depth 0 keeps a good test good (ActivationOfProjectedProducts §5.13(c)); T(f, α, u) is live at u + f by (10) of 2.4; u and v stay live on the larger trace, and a function of two live signals is live (ActivationOfProjectedProducts §§3.8(d) and 4.11(d)).

*Needs:* §§2.4, 2.5, 2.6 and 3.8; PressureLawsAndTaggedPacketsPartIV §1.1; ActivationOfProjectedProducts 3.7; ActivationOfProjectedProducts 3.8; ActivationOfProjectedProducts 4.9; ActivationOfProjectedProducts 4.10; ActivationOfProjectedProducts 4.11; ActivationOfProjectedProducts 5.12; ActivationOfProjectedProducts 5.13; SimultaneousFeasibilityOfPrices 3.11.

Locators: OAI26lib IPC/Opens.lean (base and foot lemmas, plus_union, opens, add_supply, opens_sub, Opens.refl, Opens.sub, Opens.roots, Opens.trans), IPC/Stock.lean (inject_draw, supply_one_many, supply_many, Enough.draw, Enough.after, Supply.stock, Opens.shelf, Opens.enough, availability, Opens.bridge), IPC/Spectate.lean (buy_same, Ticket.Fresh.raw, Ticket.Fresh.live, root_in, raw, knows, free, good, q, price, p, gain, step, H, Safe.slide, Safe.plus, Safe.opens), IPC/Cargo.lean (Ticket.Fresh.ht, Ticket.Fresh.leak, Supply.leak, stress, Safe.stress, Safe.stress_plus, spent_plus, burner, Safe.burn, burn_live); proved in the collection's Lean development.

*Status:* T1.

**Checks.**

- *Availability needs owned tickets.* If the box of S has one ticket at a non-native port t and l asks for two copies of the key of t, the box is not enough for l. A supply adds only fresh tickets, which sit at supplier slots, and supplier ports are native; so no opening of S has two tickets at t, and no opening contains a draw of l, as (a) says. If l asks instead for any number of copies of a supplier slot, S.box is enough for l, and a supply of that many fresh tickets gives the draw.
- *Spectators add their price nowhere.* On S = (start{y}, ∅, 0) and the supply {buy(s, x)} of one fresh ticket, (c) with X = y@0 gives p_(start{y, root x})(y + issue_s(x)) = p_(start{y})(y@0) = 0, although the root of x has rate rate(s) > 0 in general: the fresh ticket is read at depth 0, where it costs nothing.

### 3.10 Soundness under every supply

**Statement.** If D is ready, S is a state and S opens T, then T is sound.

Route (T1). T = S.plus(c) for a supply c off roots τ; T is safe by 3.9(d).
- *No shared slot.* The tickets of S are owned and the fresh ones are not (they sit at supplier slots, whose ports are native), so no old ticket shares a slot with a fresh one.
- *Symmetry.* For two old tickets, take the permutation given by the symmetry of S and change it off roots τ so that it fixes sites(c) pointwise (ActivationOfProjectedProducts §5.12(d), from Mathlib `Equiv.Perm.exists_extending_pair`); the tickets' signals and the rows of τ are based on roots τ, so the new permutation still exchanges the two tickets, fixes the other old ones, τ (1.1(d)) and y, and it fixes the fresh tickets by (10) of 2.6. For two fresh tickets, a permutation fixing roots τ pointwise and exchanging their two locations (of one colour, inside sites(c)) exchanges them and fixes the other fresh tickets by (10) of 2.6.
- *Linearity.* Old tickets by 3.9(c): their slides are good (3.9(e)), so their slide prices do not change. A fresh ticket x = buy(s, z), first on S.plus({x}): the foot of S is good with price 0, so p(foot + z@t) = t·rate(s) on τ + {z} by (8) of 2.6 and ActivationOfProjectedProducts §5.13(c); (13) of 2.6 gives p(slide(x, t)) ≤ t·rate(s) + |t|·dust ≤ t·wrate + werr, because wrate = rate(s) and werr = dust at a supplier slot, |t| ≤ 1 and dust ≥ 0. The other tickets of c form a supply off the roots of S.plus({x}), which is safe, and do not change the slide prices (3.9(c)).
- *Absorption.* Old pairs by 3.9(c) on the trace with the fuel root. Fresh pairs at the supplier port of a key k by 3.9(e), (15) of 2.6 and 1.2(c): H on the large trace is at most H on start{y, x, z, f} at the test ρ of the four roots at depth 0, which has the same H as the test y + x + z + f of (15), each containing the reads of the other (a seat's signal and its root's symbol are functions of each other); the bound rate(k) + dust is the rate plus the error of the supplier stamp.
- *Ink and earnings* stay ≥ 0. *Leak*: 3.9(d) gives p ≤ −e(y) + S.ink·leak + #c·leak = −e(y) + T.ink·leak.

*Needs:* §§1.1, 1.2, 2.6, 3.8 and 3.9; Mathlib `Equiv.Perm.exists_extending_pair`; ActivationOfProjectedProducts 5.12; ActivationOfProjectedProducts 5.13; SimultaneousFeasibilityOfPrices 3.11.

Locators: OAI26lib IPC/Cargo.lean (Safe.slide_opens, Linear.opens, Safe.linear_plus_single, Safe.linear_fresh, Safe.type, Safe.burn_ticket, Absorbs.opens, absorb_at, Safe.absorb_fresh), IPC/Symmetry.lean (buy_perm, Ticket.Fresh.fixed, Motion, Switch, Symmetric.get, symmetric_of, Safe.motion_congr, Motion.restrict, Symmetric.avoiding, Motion.plus, Switch.plus, Safe.switch_fresh, pairs_split, State.opens); proved in the collection's Lean development.

*Status:* T1.

**Checks.**

- *The bound of the route gives linearity only for |t| ≤ 1.* At a supplier slot of rate r, the bound of the route is t·r + |t|·dust, and t·wrate + werr = t·r + dust. At t = ±1 the two agree; at t = 1/2 the slack is dust/2 ≥ 0; at t = 2 the bound 2r + 2·dust exceeds 2r + dust by dust > 0, so the route proves the linear bound exactly in the range |t| ≤ 1 that linearity asks for.

### Examples

The empty stage on start{y} (3.8); a box with one ticket at a non-native port, not enough for two copies (3.9); a fresh ticket read as a spectator on start{y} (3.9); the slide bound of a fresh ticket at t = 1/2 and t = 2 (3.10).

### Dependencies

3.8 needs 1.1, 2.4, 2.5 and 2.6; ActivationOfProjectedProducts 3.7; ActivationOfProjectedProducts 3.8; ActivationOfProjectedProducts 4.9; ActivationOfProjectedProducts 4.11; ActivationOfProjectedProducts 5.12; SimultaneousFeasibilityOfPrices 1.1; SimultaneousFeasibilityOfPrices 1.6; SimultaneousFeasibilityOfPrices 3.11. 3.9 needs 2.4, 2.5, 2.6 and 3.8; PressureLawsAndTaggedPacketsPartIV §1.1; ActivationOfProjectedProducts 3.7; ActivationOfProjectedProducts 3.8; ActivationOfProjectedProducts 4.9; ActivationOfProjectedProducts 4.10; ActivationOfProjectedProducts 4.11; ActivationOfProjectedProducts 5.12; ActivationOfProjectedProducts 5.13; SimultaneousFeasibilityOfPrices 3.11. 3.10 needs 1.1, 1.2, 2.6, 3.8 and 3.9; Mathlib `Equiv.Perm.exists_extending_pair`; ActivationOfProjectedProducts 5.12; ActivationOfProjectedProducts 5.13; SimultaneousFeasibilityOfPrices 3.11.

## Layer 4: values, wallets of stages and the translator calculus

Fix an expedition D for E and P. This layer defines the motions of a stage and the values of functions of stages and draws, proves that at a state of a ready expedition the value of a coherent function is its value at every opening, assembles the wallet of a stage from such values and identifies its entries, and develops the calculus of the translator: negligible differences, the reverse estimate, the triangle and wires of products.

### 4.11 Exchangeability and values

Let S be a stage.

(a) π is a *motion* of S if π(y) = y and π·τ = τ. It *switches* tags x, x′ at one slot if it is a motion, x∘π = x′, x′∘π = x and z∘π = z for every other ticket z of the box. For draws z, w of one lot, π *sends* z to w if it is a motion, π*foot = foot, z_i∘π = w_i for every index i, and π fixes the signal of every ticket of the box that lies in neither draw.

(b) For a function w of stages and draws of a lot l, value_S(w) is, when S.box is enough for l, a chosen element (Hilbert's choice) of the set of w(T, x) over the stages T opened from S and the draws x of l in T.box, and 0 otherwise. w is *coherent* if w(T, x) = w(S, x) whenever S is safe, S opens T and x lies in S.box, and w(S, x) = w(S, x′) whenever S is safe, x and x′ lie in S.box and some π sends x to x′.

**Statement.**

(a) If S is symmetric and the draws z, w of one lot lie in S.box, some π sends z to w, and then π*base(box z) = base(box w).

(c) If D is ready, S is a state, w is coherent, S opens T and x is a draw of l in T.box, then value_S(w) = w(T, x).

Route (T1).
- (a) Induction on the indices where z and w differ, one switch at a time; a switch permutes the tray, so the foot is fixed; the base by cancelling the tray of the draw.
- (c) The chosen value is w(U, x′) for an opening U and a draw x′ in U.box; by 3.9(a) a draw in a common opening V links (T, x) and (U, x′), and stability carries both sides to common openings W, which are sound by 3.10, hence symmetric; (a) and the equality clause conclude.

*Needs:* §§1.1, 2.6, 3.8, 3.9 and 3.10; ActivationOfProjectedProducts 5.12; SimultaneousFeasibilityOfPrices 2.9; SimultaneousFeasibilityOfPrices 3.11.

Locators: OAI26lib IPC/Orbit.lean (Ticket.sound, Switch.sound, box_swap, Switch.tray_eq, Switch.draw, Sends, partial_draw, Symmetric.draw, Sends.base), IPC/Value.lean (value, value_empty, Coherent, Coherent.join, State.value), IPC/Symmetry.lean (Motion, Switch); proved in the collection's Lean development.

*Status:* definitions; (a), (c) T1.

**Checks.**

- *Coherence cannot be dropped.* Let w(T, x) = #T.box, for the empty lot. At any stage the empty draw lies in every opening, and S.plus(∅) and S.plus({x}) (one fresh ticket) are openings with w = n and n + 1, n = #S.box; so the set of values has at least two elements and the chosen value depends on the choice. w is not coherent (stability fails), and (c) would fail for it.
- *The junk value.* If S.box is not enough for l, value_S(w) = 0 for every w, whatever the values of w; 4.12(a) records it as the table's value at a context the wallet does not have. Of the twelve laws only invariant reads the table at such a context: it compares two values at one context, or at two contexts with the same bag of slots (SimultaneousFeasibilityOfPrices §2.9(a)), which the wallet has both or neither (its Has depends on the bag only, SimultaneousFeasibilityOfPrices §3.11(d)), and there it reads 0 ≤ 0 or 0 = 0. Every other law reads the table, if at all, only at contexts that are available under its hypotheses: cash, for one, asks the target to be available and reads its ask at the target juxtaposed with the noise context renamed by supply into supplier slots (SimultaneousFeasibilityOfPrices §§1.6 and 3.11), which is available too, as availability asks nothing of the native supplier ports (3.9, Checks). A junk value that varied with the test could break invariant there; the constant 0 does not.

### 4.12 The wallet of a stage

Let S = (τ, box, ink) be a stage.
- For a draw x of the slot list of a context c of W, read(x) : Ω → Ω_c is the joint signal of its tickets. For a block A = (c, s, t) at a clock mode v (SimultaneousFeasibilityOfPrices §§1.1(d) and 1.4(a)), film(A, x) = (reveals_c(s) + t) pulled back along read(x); watch_S(v, A, x) = base(box x)~ + film(A, x), read at E's port of mode(v); price_S(v, A, x) = q_τ(mode v, watch_S(v, A, x)); and for a cold block block_S(A, x) = base(box x) + film(A, x).
- For a bundle a on a shape α (SimultaneousFeasibilityOfPrices §1.4(b)) and a draw x of its slots, beam_a(x) : Ω → labels(α) is the signal whose coordinates are the tickets' signals.
- For a shape α, signals u, u′ : Ω → labels(α) and a seat f of fuel, wire_S(f; u, u′) = H_(τ+{f})(foot + f; u′ − T(f, α, u)). fuel(S) is a chosen seat of fuel whose root is not in roots τ. For a bundle b on K × I, a bundle i on I and a draw d of b ⊔ i, channel_S(b, i; d) = wire_S(fuel(S); I-part of the beam of the b-part of d, beam of the i-part of d).
- The *wallet* of S has the shelf and the ink of S, spent = spent(τ), the table q(c, v, s, t) = value_S(price at v of the block (c, s, t)), and wire(b, i) = value_S(channel(b, i)). It has l if and only if S.box is enough for l.
- *S Model T* means: D is ready, S is a state and S opens T.

**Statement.** Let S Model T.

(a) For a block A at v and a draw x of its slots in T.box: watch_T(v, A, x) is valid for T.τ at mode(v) and, when A is cold, T.τ is good for block_T(A, x) (both for every safe stage T); q(A) = q_(T.τ)(mode v, watch_T(v, A, x)); for cold A the wallet's cold price of A is p_(T.τ)(block_T(A, x)); and q(c, v, s, t) = 0 if the wallet does not have c's slot list. If S is a state of a ready D and its wallet has l, some T with S Model T contains a draw of l.

(b) For a draw x of the slots of c in T.box and f on Ω_c, the table's entropy ent(c, f) is H_(T.τ)(foot_T; f∘read(x)). So full(a) = H(foot; beam_a x), proj(a) = H(foot; I-part of beam_a x), rate(s) = H(foot; x) for a ticket x at s, and for draws x, x′ with disjoint boxes diff(a, b) = H(foot; beam_a x − beam_b x′), minusK(a, k) = H(foot; beam_a x − (beam_k x′, 0)) and minusI(i, a) = H(foot; beam_i x − I-part of beam_a x′).

(c) wire(b, i) = wire_T(f; I-part of beam_b x, beam_i x′) for every seat f of fuel whose root is not in roots T.τ and draws x, x′ of b, i in T.box with disjoint boxes.

(d) For a context c of W with a draw x in S.box, a context b of the catalog and a fresh lot z for b whose roots avoid roots τ: ent(c ⊔ supply(b), g) = H_(τ+roots z)(foot + z; g(read x, label_b z)).

(e) (*Films and beams*, for all draws; no hypothesis on D or S unless said.) film(A ⊔ B, (x, x′)) = film(A, x) + film(B, x′) and film(Π_i A_i, z) = Σ_i film(A_i, z_i). The read of a pair is the pair of the reads, so beam_(a⊔b)(x, x′) = (beam_a x, beam_b x′); the j-th coordinate of beam_(Πb)(z) is beam_(b_j)(z_j), and for fuse(b) the j-th coordinates of the K-part and of the I-part of the beam of z are the parts of beam_(b_j)(z_j); the beam of a tag at the key of a port t, for the one-port bundle of t, is its signal. For a bundle a on α and a draw x of its slots: at every depth d each of tray(box x, d) and beam_a(x)@d is ≤ the other; if box(x) lies in the box of a stage S, beam_a(x) is live at the foot of S; if moreover D is ready and S is safe, beam_a(x) is typed on α.

Route (T1).
- *Validity.* base(box x) plus the starts of the draw has the depth-0 reads of the foot, so T.τ is good for it; read(x) is live at the foot; a good test plus a test of a live signal is valid, and good if exact (ActivationOfProjectedProducts §3.8(e)).
- *The price is coherent.* Stability by 3.9(c) in its form for valid tests, the supply adding spectators to a watch, which contains ỹ and is valid on both stages; equality by 1.1(b), the sending permutation fixing τ and the foot and carrying one draw's watch to the other's (4.11(a)).
- *The channel is coherent.* wire_S does not depend on the fresh fuel seat: a permutation fixing roots τ moves one seat to the other (1.1(b) and (9) of 2.4). Stability by 3.9(c) on the trace with the fuel; equality as for prices.
- Then 4.11(c) gives (a) and (c), and (b) is (a) at the cold block with starts 0 reading g at depth 1, whose base plus starts is the foot. (d) by (b) for x paired with the tickets buy(z), whose sites are the roots of z: H at the two tests foot + tray and foot + z agree, each knowing the other (3.9(b)). The last claim of (a) is 3.9(a).
- (e) The starts and the test of a product block are sums of pull-backs along the projections, and the read of a pair is determined coordinate by coordinate; the beam and the family of the tickets' signals determine each other through the coordinates of a, which gives the two containments, and liveness since each ticket is read in the foot; typed by (1) and (2) of 2.4 from the typed tickets.

*Needs:* §§1.1, 2.4, 2.5, 2.6, 3.8, 3.9, 3.10 and 4.11; PressureLawsAndTaggedPackets §1.6; ActivationOfProjectedProducts 3.7; ActivationOfProjectedProducts 3.8; ActivationOfProjectedProducts 4.9; ActivationOfProjectedProducts 4.11; ActivationOfProjectedProducts 5.12; SimultaneousFeasibilityOfPrices 1.1; SimultaneousFeasibilityOfPrices 1.3; SimultaneousFeasibilityOfPrices 1.4; SimultaneousFeasibilityOfPrices 3.11.

Locators: OAI26lib IPC/Observe.lean (read, live, sends, starts, film, showAt, film_cold, watch, price, block, watch_cold, opened, Safe.start_good, Safe.watch_valid, Safe.block_good, coherent_price), IPC/Beam.lean (left, right, zip, beam, beam_coord, beam_eq, live_beam, typed_beam, sends_beam, duo, duo_beam, solo_beam, beam_to_tray, tray_to_beam), IPC/Wire.lean (fuel, fuel_fresh, wireAt, Motion.wireAt, Safe.wireAt, channel, Safe.channel, coherent_channel, wallet, wallet_has, Model, Model.sound, Model.more, State.model, State.draw, Model.cost, Model.cold, Model.wire, Model.wire_two), IPC/Entropy.lean (Model.ent, Model.full, Model.proj, Model.two, Model.diff, Model.minusK, Model.minusI, Model.rate), IPC/Core.lean (Model.query), IPC/Fresh.lean (importTag, import_sites, import_supply, import_label, Safe.import_H), IPC/Play.lean (scene_prod, scene_pi, read_pair, film_pair, show_pair, show_noop, read_nth, film_pi), IPC/Redeem.lean (draw_owned), IPC/Split.lean (cell, live_cell, cell_pi, fuse, right_fuse); proved in the collection's Lean development.

*Status:* definitions; (a)–(e) T1.

**Checks.**

- *The noop block is priced 0.* For the noop block of c (starts 0, test 0) and a draw x of its slots, film(noop, x) = reveals_c(0) pulled back along read(x) = tray(box x), so watch_T(v, noop, x) is the foot read at the port of mode(v), whose value at depth 0 is 0 (ActivationOfProjectedProducts §3.7(c)); by (a) the table vanishes at the noop block, the first clause of LocalCore (SimultaneousFeasibilityOfPrices §1.3(c)) that 5.15 checks.
- *A wire into the empty shape is 0.* Let S be safe and f a seat of fuel whose root is not in roots τ, so that foot + f is a foot of τ + {f} (3.9(e)). For I the empty shape, labels(I) has one element, so u′ − T(f, I, u) is constant and wire_S(f; u, u′) = H_(τ+{f})(foot + f; constant) = 0 (ActivationOfProjectedProducts §4.11(c), which gives H of a constant at a foot): the law wire_nil of 5.15, where S is a state and f = fuel(S).

### 4.13 The translator calculus, the reverse estimate and the triangle

Signals u, u′ into an abelian group *differ negligibly* if, in every trace and at every depth d, (u − u′)@d may be appended to the empty test at fee 0.

**Statement.** In (a)–(e) let D be ready.

(a) Negligible difference is an equivalence relation compatible with + and −; if u and u′ differ negligibly, u@d and u′@d may be appended to each other at fee 0, and H_τ(G; u) = H_τ(G; u′) when both are live at G and τ is good for G. Typed signals are closed under pairs, sums, differences and coordinates of products; on typed signals T commutes, up to negligible difference, with homomorphisms, the two projections of a product, the coordinates of a product of shapes, sums and differences.

(b) (*Trampoline and reverse estimate.*) For vol α ≤ H, x typed on α, a seat f of fuel and |b| ≤ 1, the data (f, dummy(α), x, y = T(f, α, x), y_z = T(f, α, z), m = delay·b, b, c = vol α, ℓ = fee(vol α), ε = 2·dust) are a trampoline (1.3). For vol α ≤ H, x typed on α and live at G, τ good for G and a seat f of fuel whose root is not in roots τ: H_τ(G; x) ≤ H_(τ+{f})(G + f; T(f, α, x)) + 7·fee(vol α); and for x, x′ typed on α and live at G, H_τ(G; x − x′) ≤ H_(τ+{f})(G + f; Tx − Tx′) + 7·fee(vol α), where Tx = T(f, α, x).

(c) (*Triangle.*) For signals x, x′, z into an abelian group, an exact A with A@0 = A, τ good for G = A + z and x, x′ live at A: H_τ(G; x − x′) ≤ H_τ(G; z − x) + H_τ(G; z − x′) + p_τ(A + z@(−1)).

(d) For vol α ≤ H, x, x′ typed on α and live at A, z into labels(α), A, G and τ as in (c), and f a seat of fuel whose root is not in roots τ: H_τ(G; x − x′) ≤ H_(τ+{f})(G + f; z − Tx) + H_(τ+{f})(G + f; z − Tx′) + p_τ(A + z@(−1)) + 7·fee(vol α).

(e) (*Wires of products.*) For a safe stage S, a seat f of fuel whose root is not in roots τ, shapes I_j over a finite index set, u typed on Π_j I_j, and u, v : Ω → labels(Π_j I_j) live at the foot: wire_S(f; u, v) ≤ Σ_j wire_S(f; u_j, v_j), u_j and v_j the j-th coordinates.

(f) (*The reverse estimate for every working machine.*) Let the machine work, φ ≥ 0 and ψ be reals, and α a shape with Forward(α, φ) and Active(α, ψ); let x be typed on α, f a seat of fuel and |b| ≤ 1.
- (i) The data (f, dummy(α), x, T(f, α, x), (T(f, α, z))_z, delay·b, b, vol α, ψ, 2φ) are a trampoline.
- (ii) If x is live at G, τ is good for G and the root of f is not in roots τ: H_τ(G; x) ≤ H_(τ+{f})(G + f; T(f, α, x)) + ψ + 6φ.
- (iii) For x, x′ typed on α and live at G, τ and f as in (ii): H_τ(G; x − x′) ≤ H_(τ+{f})(G + f; Tx − Tx′) + ψ + 6φ.
- (iv) For x, x′ typed on α and live at A, z into labels(α), A, G and τ as in (c), and f as in (ii): H_τ(G; x − x′) ≤ H_(τ+{f})(G + f; z − Tx) + H_(τ+{f})(G + f; z − Tx′) + p_τ(A + z@(−1)) + ψ + 6φ.

(b) and (d) are the case φ = dust, ψ = fee(vol α) of (f), by (3), (4) and (2) of 2.6 and fee(vol α) + 6·dust ≤ 7·fee(vol α). (c) mentions no object of D and its route uses the price laws only, so it holds for every trace τ of E, with no hypothesis on D; the Summary and (f)(iv) use it in that form.

Route (T1).
- (a) From (1), (2) and (11) of 2.4 and the calculus of appending (ActivationOfProjectedProducts §3.8(c)); H by comparison in both directions (ActivationOfProjectedProducts §4.11(c)). In (f), (a) is used under Works alone: its route uses no other clause of readiness.
- (f)(i) The two liveness clauses are (10) of 2.4, for x and for the seats of dummy(α), typed by (6) of 2.4. Copy is (3) of 2.4 for x + z from depth 0 to 1, at fee vol α. Forward is Forward(α, φ) at (t, b) = (1, b) for x + z, at fee (1 + |b|)·φ ≤ 2φ, the translate of x + z differing negligibly from Tx + Tz by (a). Up and down are Forward at (1, 0) and at (−1, −b), at fees φ and (1 + |b|)·φ, both ≤ 2φ as φ ≥ 0. Activation is Active(α, ψ).
- (f)(ii) At b = 0 the bounce of 1.3(b) with err = ψ + 3·2φ gives p_τ(G@0 + x@1) ≤ p_(τ+{f})(G@0 + x + f + (Tx)@1) + ψ + 6φ, the term m·rate(fuel) vanishing at m = 0; x at depth 0 is free, being live at G, so the right side is at most H_(τ+{f})(G + f; Tx) + ψ + 6φ (ActivationOfProjectedProducts §4.11(b)).
- (f)(iii) (ii) for x − x′, typed by (a), and T(x − x′) differs negligibly from Tx − Tx′ by (a), so their H agree.
- (f)(iv) (iii), then (c) on τ + {f} with A + f, z, Tx and Tx′ (live at A + f by (10) of 2.4), and p_(τ+{f})(A + z@(−1) + f) = p_τ(A + z@(−1)), a fresh seat at depth 0 (ActivationOfProjectedProducts §5.13(c)).
- (b), (d) From (f) at φ = dust ≥ 0 and ψ = fee(vol α), by (2)–(4) of 2.6, and fee(vol α) + 6·dust ≤ 7·fee(vol α) since dust ≤ fee(vol α) for vol α ≥ 0.
- (c) All bids are cold. z − x and z − x′ are live at G and G@0 = A + z, so τ bids L = A + z + (z − x, z − x′)@1 at H_τ(G; z − x) + H_τ(G; z − x′) (H of a pair is at most the sum, ActivationOfProjectedProducts §4.11(c)). A + z@(−1) has the depth-0 reads of G, so τ is good for it (ActivationOfProjectedProducts §3.7(c)) and bids it at its price; (x − x′)@0 is appended at fee 0 (x − x′ is live at A) and (z − x)@(−1) at fee 0 (z − x is live at A + z, and A with its depths set to −1 lies below A, as A@0 = A): a bid of R = A + z@(−1) + (x − x′)@0 + (z − x)@(−1). By the rules of 1.3, J = A + (x − x′)@1 + (z − x)@0 is stitched from L and R: A ≤ L and A@0 = A ≤ R; x − x′ = (z − x′) − (z − x) is read at depth 1 in L and at 0 in R, and 1 ≤ 1 + 0; z − x is read at 1 in L and at −1 in R, and 0 ≤ 1 − 1. So τ bids J at the sum; x@0 is appended at fee 0 (x is live at A); z@0 lies below (z − x)@0 + x@0, so τ bids G@0 + (x − x′)@1 at the sum, which bounds H_τ(G; x − x′) (ActivationOfProjectedProducts §§2.3(d), 3.8(a) and 4.11(a)).
- (e) τ + {f} is good for foot + f, where v − Tu and the signals below are live (3.9(e)); v − Tu is a function of the family of its coordinates v_j − (Tu)_j, so its H is at most the sum of theirs (H does not increase under functions and is subadditive on finite tuples, ActivationOfProjectedProducts §4.11(c)); and (Tu)_j differs negligibly from T(u_j) by (a), so H of v_j − (Tu)_j is wire_S(f; u_j, v_j).

Classification. (c) is the price counterpart of Ruzsa's triangle inequality in entropy form: for Shannon entropy, H(X − Z) ≤ H(X − Y) + H(Y − Z) − H(Y) for independent random variables X, Y, Z in an abelian group (Tao10, Theorem 1.10, inequality (16), p. 5, in the form given at the start of its proof in Section 2, p. 8), the entropy being that of EntropyAndSourceCoding §1.1; its form H(Z) + H(X − Y) ≤ H(X − Z) + H(Z − Y) for Z independent of (X, Y) is the particular case stated with the first statement of the section *Entropy of products of independent labels in groups*, which PressureLawsAndTaggedPacketsPartV adds at the end of EntropyAndSourceCoding Layer 1; there it is written multiplicatively, with Y in the role of Z. In (c), p_τ(A + z@(−1)) stands for −H(Z). H here is a limiting price, and the route uses the price laws only: the Shannon statements are compared, not applied. The triangle inequality for covering signals at a start trace that SimultaneousArithmeticRealizationPartIV states is the instance τ = start(s ∪ t), A = ρ(t, 0) of (c).

Comparison with the manuscript. The triangle inequality for discrepancies stated after Definition 9.23 (OAI26TSF, p. 248) has its counterpart in (c)–(d), which the diagonal law of 5.15 uses; the reverse estimate, a hypothesis of the manuscript in its item "Translation of depths" (p. 241), is derived in (b) and (f) from Active.

*Needs:* §§1.3, 2.4, 2.6, 3.8, 3.9 and 4.12; PressureLawsAndTaggedPackets §1.6; PressureLawsAndTaggedPacketsPartIV §1.1; ActivationOfProjectedProducts 2.3; ActivationOfProjectedProducts 3.7; ActivationOfProjectedProducts 3.8; ActivationOfProjectedProducts 4.11; ActivationOfProjectedProducts 5.13.

Locators: OAI26lib IPC/Mist.lean (Mist, refl, symm, trans, add, sub, may, H, tap, typed_zip, T_map, T_left, T_right, typed_add, typed_sub, T_add, T_sub), IPC/Split.lean (cell, live_cell, Ready.typed_cell, Ready.T_cell, Safe.wire_pi, cell_pi), IPC/Reverse.lean (Ready.trampoline, Ready.reverse, Ready.reverse_diff), IPC/Triangle.lean (stamp_good, triangle), IPC/Diagonal.lean (Ready.triangle); (a)–(e) are proved in the collection's Lean development; (f) is proved by the route written here, the library stating the ready forms (b) and (d).

*Status:* (a)–(f) T1.

**Checks.**

- *The triangle needs x, x′ live at A, not only at G.* Let w be a seat of a station with alphabet ℤ/2 and rate log 2, and τ = start{root w}. Take A = 0 (so A@0 = A), z = w, G = w@0 (a foot of τ), x = 0 and x′ = w, which is live at G but not at A. The left side of (c) is H(G; −w) = log 2 ≈ 0.693147; the right side is H(G; w) + H(G; 0) + p_τ(w@(−1)) = log 2 + 0 − log 2 = 0 (ActivationOfProjectedProducts §§4.11(c) and 5.13(c)). With x = x′ = 0, both live at A, the inequality reads 0 ≤ log 2 + log 2 − log 2 ≈ 0.693147, true.
- *The constants.* At φ = dust and ψ = fee(vol α), (f) gives the error fee(vol α) + 6·dust, at most 7·fee(vol α); at vol α = 0 the two are dust + 6·dust = 7·dust, equal. A count of one ε per clause of the trampoline gives 3ε = 6φ, not 4ε: copy carries the fee vol α, not ε, and is cancelled by Active.
- *An empty product.* For an empty index set in (e), labels(Π_j I_j) has one element, the left side is the wire into the empty shape, which is 0 (4.12, Checks), and the right side is the empty sum 0.

### Examples

A non-coherent function, the number of tickets of the box (4.11); the noop block and a wire into the empty shape (4.12); the triangle on start{r} with a signal live at G but not at A (4.13).

### Dependencies

4.11 needs 1.1, 2.6, 3.8, 3.9 and 3.10; ActivationOfProjectedProducts 5.12; SimultaneousFeasibilityOfPrices 2.9; SimultaneousFeasibilityOfPrices 3.11; Hilbert's choice (Lean's Classical.epsilon). 4.12 needs 1.1, 2.4, 2.5, 2.6, 3.8, 3.9, 3.10 and 4.11; PressureLawsAndTaggedPackets §1.6; ActivationOfProjectedProducts 3.7; ActivationOfProjectedProducts 3.8; ActivationOfProjectedProducts 4.9; ActivationOfProjectedProducts 4.11; ActivationOfProjectedProducts 5.12; SimultaneousFeasibilityOfPrices 1.1; SimultaneousFeasibilityOfPrices 1.3; SimultaneousFeasibilityOfPrices 1.4; SimultaneousFeasibilityOfPrices 3.11. 4.13 needs 1.3, 2.4, 2.6, 3.8, 3.9 and 4.12; PressureLawsAndTaggedPackets §1.6; PressureLawsAndTaggedPacketsPartIV §1.1; ActivationOfProjectedProducts 2.3; ActivationOfProjectedProducts 3.7; ActivationOfProjectedProducts 3.8; ActivationOfProjectedProducts 4.11; ActivationOfProjectedProducts 5.13.

## Layer 5: cuts, deals and the twelve laws at a state

Fix an expedition D for E and P. This layer defines cuts, which take tickets from a stage, freeze a test and give owned tickets in return, with drafts and deals and receipts between wallets; it proves what a feasible or sound cut does to prices, spent heights and soundness, and that the wallet of every state of a ready expedition satisfies the twelve laws of a sound wallet.

### 5.14 Cuts, drafts and deals

A *cut* C is a quadruple (take, give, prop, freeze): two boxes take and give, a finite set prop of roots and an exact test freeze. At a stage T = (τ, box, ink):
- keep = T.box \ take; hold = base(take) + tray(give); foyer = τ + prop; tape = freeze + hold; charge = p_foyer(tape); rebate = Σ_v wt(v)·gain_foyer(tape) at place(v); post = (foyer.step(freeze, hold), keep ∪ give, ink).
- C is *feasible* at T if take ⊆ T.box; no ticket of give shares a slot with a ticket of T.box; the tickets of give are owned and typed; sites(give) ⊆ roots(foyer); prop is disjoint from roots τ; Σ_(r∈prop) ht(r) = 0; and on the foyer freeze + tray(give) is known from tray(take) + ρ(prop, 0), and conversely.
- C is *sound* at T if it is feasible and: the tickets of give are linear at post; distinct tickets of give at one non-hero port absorb each other at post; every permutation fixing the signals of the take tickets and the roots of prop fixes freeze and the signals of the give tickets; and any two tickets of give at one slot are switched at post by some permutation.
- A *side* of C at T is T.plus(a) for a supply a off roots(post).
- A *draft* of S at T on a draw x of l is: S Model T, x lies in T.box, and T.box \ box(x) ⊆ S.box. A *deal* of C from S at T on x is a draft with take = box(x) and C sound at T.
- A *receipt* from a wallet w by a lot l to a wallet u is a move from w by l to u (SimultaneousFeasibilityOfPrices §3.11(c)) with u.ink ≤ w.ink + blanks(l), blanks(l) the number of slots of l that are not owned.

**Statement.** Readiness of D is assumed only where it is named; a draft, and with it a deal, contains it (Model, 4.12).

(a) If C is feasible at T: base_post(give) = base_T(take), the foot of post is hold, and spent(post) = spent(τ) − rebate. If moreover T is safe: the foyer is good for the tape, that is, ready for (freeze, hold) (ActivationOfProjectedProducts §4.10); post is safe; for X good on τ and Y good on post with tray(take) ≤ X and Y ≤ X + tray(give), p_post(Y) ≤ p_τ(X), and the same with a finite set of roots disjoint from roots(foyer) adjoined to both traces; hence, for a seat f of fuel whose root is not in roots(post) and u live at foot_T + f on τ + {f} and at foot_post + f on post.τ + {f}, H_(post.τ+{f})(foot_post + f; u) ≤ H_(τ+{f})(foot_T + f; u); so the price of the stress does not increase, and the keep tickets of a sound T stay linear; if moreover D is ready, keep pairs that absorb at T absorb at post.

(b) If D is ready and C is sound at a sound T, post is sound. For every cut C and stage T, a motion π of T with π(prop) = prop and π*freeze = freeze is a motion of post.

(c) If C is feasible at T and U = T.plus(a) is a side, C is feasible at U; if moreover T is safe and D is ready, post(U) = post(T).plus(a) and charge(U) = charge(T).

(d) If D is ready and S is a state whose wallet has l, a draft of S on a draw of l exists; for any draft, T = S.plus(a) with a ⊆ box(x), spent(T.τ) ≤ spent(S.τ) + bill(l) and T.ink ≤ S.ink + blanks(l).

(e) For a deal of C from S at T on a draw of l: post is a state; the wallets go from S to post by a receipt for l (cold prices and wires of whatever the wallet of S still has after l do not increase); spent(post) ≤ spent(S) + bill(l) − rebate; for a port t without source whose stamp has hero flag h, and for 0 < n ≤ stock(give, key t), the wallet of S mints n copies at t with flag h to the wallet of post (SimultaneousFeasibilityOfPrices §3.11(c)); if the wallet of S has l ⊔ m, some side U of C at T has a draw of m with box in keep(U); and for every side U of C at T, C is feasible at U, S Model U and post(T) Model post(U).

(f) A receipt from w by l to u, a mint from w to u of one copy at t and a receipt from u by t ⊔ m to v give a move from w by l ⊔ m to v; a receipt from w by l to u and a mint from w to u of one copy at t give Has_u(t ⊔ m) from Has_w(l ⊔ m), and Has_u((t ⊔ m) ⊔ n) from Has_w((l ⊔ m) ⊔ n).

Route (T1).
- (a) The box of post is keep ∪ give, and no give ticket lies in T.box (no give ticket shares a slot with one of T.box); so base_post(give) = y + tray(keep) = base_T(take), and the foot of post is base_T(take) + tray(give) = hold, with no use of readiness or safety. The foyer is good for the tape: the good foot enlarged by ρ(prop, 0) (ActivationOfProjectedProducts §4.9(d)), then exchanged by the two knowledges (ActivationOfProjectedProducts §3.8(e)); the foot of post, hold, is good after the step (ActivationOfProjectedProducts §4.10(d)). spent, from feasibility alone: prop is disjoint from roots τ and has height 0, and the earnings gain the gains of the tape. Main bound: τ + prop bids X + ρ(prop, 0) at p_τ(X); freeze is free given tray(take) + ρ(prop, 0), so it bids freeze at depth 0 plus Y; the secant bound after a step at secant index 0 (ActivationOfProjectedProducts §4.10(d): a bid for A at depths times s plus a test bounds the test's value after the step by the bid minus s·charge) gives p_post(Y) ≤ p_τ(X). Linear and absorbing keep tickets by the main bound applied to base(a) + slide and on the fuelled trace, readiness entering only through the liveness of x − T(f, ·, x′) at the fuelled foot (3.9(e)).
- (b) The motion: π·foyer = foyer by 1.1(a), and the step adds one row, freeze with its fee, which π keeps. Symmetry: keep pairs by the permutation of T, changed off roots τ so as to fix prop pointwise (as in 3.10), and stability, with that motion; give pairs by the switches. Linearity and absorption by (a) and soundness; the earnings rise (gains ≥ 0); the leak by the stress bound, the ink being unchanged.
- (c) Feasibility at U: a fresh ticket is not owned and a give ticket is, so they share no slot; a avoids roots(post), which contains prop; the two knowledges persist on the larger foyer, read by read (ActivationOfProjectedProducts §§3.8(d) and 4.11(d)). The rest by 3.9(c).
- (d) Availability 3.9(a), keeping of the supply only the tickets of the draw; spent by 3.9(d), a ⊆ box(x) and tolls ≥ 0; ink by counting the fresh tickets of a, which are not owned.
- (e) The state: keep tickets lie in S.box and give tickets are owned. Shelf, ink and spent by (d) and rebate ≥ 0 (weights and gains ≥ 0). The side: T.box is enough for l ⊔ m (3.9(a)), so keep(T) = T.box \ box(x) is enough for m by counting, a supply a off roots(post) completes a draw of m, and keep(T.plus a) = keep(T) ∪ a. The Models by (c) and 3.9(a). For cold prices and wires take such a side U with a draw inside keep(U) and compare on U and post(U) by the main bound and its form on the fuelled trace (4.12(a), (c)). The mint: that t has no source and that its stamp has flag h are hypotheses; the shelf of S at t is 0, as the slots of the give tickets, among them the key of t (n > 0), are absent from S.box; and the box of post contains give, so it has at least n tickets at t.
- (f) Bookkeeping of shelves, ink, spent (the minted port has no toll), cold prices and wires.

*Needs:* §§1.1, 2.4, 2.5, 2.6, 3.8, 3.9, 3.10, 4.11 and 4.12; PressureLawsAndTaggedPacketsPartIV §1.1; ActivationOfProjectedProducts 3.7; ActivationOfProjectedProducts 3.8; ActivationOfProjectedProducts 4.9; ActivationOfProjectedProducts 4.10; ActivationOfProjectedProducts 4.11; ActivationOfProjectedProducts 5.12; SimultaneousFeasibilityOfPrices 3.11.

Locators: OAI26lib IPC/Cut.lean (Cut, keep, hold, foyer, tape, charge, rebate, post, Feasible, Sound, base, foot, good, ready, safe, spent), IPC/Through.lean (larger, larger_dis, through_more, through, stress, replace, linear, burn, absorb), IPC/Reflect.lean (fixed, motion, Feasible.split, symmetric, post_sound), IPC/Sides.lean (Side, supply, foyer_plus, plus, post_more, opens, feasible, post, charge), IPC/Draft.lean (Draft, State.draft, precise, spent, papers), IPC/Deal.lean (Deal, Pair, cold, wire, state, side, spent, mint, receipt), IPC/Receipt.lean (blanks, blanks_le, toll_nn, Receipt, with_mint, with_mint_extra, then_mint); proved in the collection's Lean development.

*Status:* definitions; (a)–(f) T1.

**Checks.**

- *The idle cut.* At a safe stage T, the cut (∅, ∅, ∅, 0) is feasible (the two knowledges are between 0 and 0); hold = base(∅) = foot, tape = foot, charge = p_τ(foot) = 0 (a foot at depth 0, ActivationOfProjectedProducts §3.7(c)), and rebate = 0, the gap of s∗foot = foot being 0 at every place (ActivationOfProjectedProducts §4.10(b)). So post = (τ.step(0, foot), box, ink), its foot is hold = foot and spent(post) = spent(τ), as (a) says.
- *The ink of composed receipts.* A port t without source is not native, hence owned, so blanks(t) = 0; receipts w → u by l and u → v by t ⊔ m give v.ink ≤ u.ink + blanks(m) ≤ w.ink + blanks(l) + blanks(m) = w.ink + blanks(l ⊔ m), which is at most w.ink + size(l ⊔ m) (blanks never exceed size), the ink clause of the move in (f).
- *The flag of a mint is the flag of the port.* Let a deal have one give ticket at the key of a port t without source whose stamp is not a hero, and n = 1. Then (e) gives a mint of one copy at t with flag "not hero"; a mint at t with flag "hero" fails, a mint asking the given flag to be that of the stamp of t (SimultaneousFeasibilityOfPrices §3.11(c)). A reading of (e) with h free of t would claim it.

### 5.15 The twelve laws at a state

A *good wallet* of D is the wallet of a state of D.

**Statement.** In (a) and (b) let D be ready.

(a) For every state S, the wallet of S satisfies the twelve laws Sound(extra) of SimultaneousFeasibilityOfPrices §3.12(d), extra the extra of D (2.7).

(b) The empty stage (start{y}, no ticket, ink 0) is a state, and its wallet has ink 0 and spent 0.

(c) For every expedition D, ready or not, the empty stage is a state, and its wallet has ink 0 and spent ht(y). (b) follows from (c) and (5) of 2.6.

Route (T1), law by law, with 4.12 at a Model.
- *spent ≥ 0*: (16) of 2.6 for the empty list of coupons with x constant (H of a constant is 0, no noise, S = 0, fee 0; 2.5, Checks).
- *ink ≥ 0*: soundness.
- *Invariance*: monotone in the test, as values of valid tests are (ActivationOfProjectedProducts §3.8(e)); reindexing by a draw with the same box and reading. At a context the wallet does not have both sides are 0 (4.12(a)), the two contexts of a reindexing having the same bag of slots (SimultaneousFeasibilityOfPrices §2.9(a)) and so being available together.
- *Local core* at a context the wallet has: value 0 at the noop block (its watch is the foot, priced 0 at depth 0 since the foot is good); the stitching inequality, whose hypothesis is stitching in the sense of SimultaneousFeasibilityOfPrices §1.21 on the symbols of the context; pulled back along the read of a draw (its clause (b)) it is stitching of the films, the class of ActivationOfProjectedProducts §2.3(d), which has the same generators and closure rules, and the inequality follows by the validity of the watches and of the cold block (ActivationOfProjectedProducts §§2.3(d) and 3.8(e)); cold homogeneity (values of good tests are homogeneous, ActivationOfProjectedProducts §3.7(d)).
- *noop*: a draw of the noop slots only adds its tray to the base.
- *rate*: 4.12(a) and linearity.
- *cap*: rate ≤ vol by (3) of 2.4 at a ticket.
- *diag*: for three tickets x₀, x₁, x₂ at a non-hero port t with vol ≤ M (≤ H, as M ≥ 1), diff = H(foot; x₀ − x₁) ≤ H′(x₂ − Tx₀) + H′(x₂ − Tx₁) + p(slide(x₂, −1)) + 7·fee by 4.13(d) with A = base({x₂}) and z = x₂, H′ the entropy on the fuelled trace; absorption twice and linearity at t = −1 give at most 2(rate + err) + (−rate + err) + 7·fee = rate + 3·err + 7·fee ≤ rate + G·(err + fee), as G ≥ 7, err ≥ 0 and fee(vol) ≥ 0.
- *wire_nil*: H of a signal into the labels of the empty shape (a constant) is 0.
- *wire_pi*: 4.13(e) at a Model, the coordinates of the beams being the beams of the components (4.12(e)).
- *cash*: draw the target in S.box (its ports are not native, so owned), a fresh lot for the noise, and (16) of 2.6 at side = tray(box); 4.12(b) and (d) identify full and ask. The law's hypothesis ink ≤ H is not used.
- *honors*: for every clock mode v take T and a draw a of the warm-up at v (T = S and a empty when v is cold); side = tray(T.box \ box a)~ plus the warm-up block's test read on a, so that ỹ + side is the warm-up's watch on a. When v is cold, G = tray(box), and p(stress) ≤ −e(y) + ink·leak ≤ −e(y) + H·leak (ink ≤ H, leak ≥ 0). For each fitting c and fresh lot z, the tickets buy(z), placed by the mask, read label_c(z) and form a supply, and Reads holds on T.plus since p = quotes = wallet(warm-up ⊔ A) − wallet(warm-up) (4.12(a)); realization draws the warm-up and the played context together, then adds fresh imports. The hypothesis that warm-ups have at most H slots is not used.
- (c) The foot y is good on start{y}, p(y@(−1)) = −e(y) (ActivationOfProjectedProducts §4.9(b)), every clause on tickets is vacuous, and spent = ht(y), the start trace having no earnings; (b) by (5) of 2.6.

*Needs:* §§2.4, 2.5, 2.6, 2.7, 3.8, 3.9, 3.10, 4.11, 4.12, 4.13 and 5.14; ActivationOfProjectedProducts 2.3; ActivationOfProjectedProducts 3.7; ActivationOfProjectedProducts 3.8; ActivationOfProjectedProducts 4.9; ActivationOfProjectedProducts 4.11; SimultaneousFeasibilityOfPrices 1.21; SimultaneousFeasibilityOfPrices 1.3; SimultaneousFeasibilityOfPrices 1.4; SimultaneousFeasibilityOfPrices 1.5; SimultaneousFeasibilityOfPrices 1.6; SimultaneousFeasibilityOfPrices 2.9; SimultaneousFeasibilityOfPrices 3.11; SimultaneousFeasibilityOfPrices 3.12.

Locators: OAI26lib IPC/Stationary.lean (Stage.State.sound, empty, empty_state, GoodWallet, Stage.State.wallet_good, Ready.start), IPC/Core.lean (noquery, reroute, State.invariant, Model.cold_q, State.core, State.noop), IPC/Entropy.lean (State.cap, State.rate), IPC/Diagonal.lean (Sound.diagonal, State.diag), IPC/Split.lean (State.wire_pi, State.wire_nil), IPC/Redeem.lean (State.with_noise, State.cash, State.spent), IPC/Honor.lean (AGREEMENT, AGREEMENT.reads, AGREEMENT.start, rest_put, AGREEMENT.quote), IPC/Mask.lean (Play, Acts, acts_iff, mask_typed, Acts.typed, mask_same, Acts.film, Acts.prod, mask_import, acts_import); proved in the collection's Lean development, (c) as empty_state with the spent height of the start trace.

*Status:* definition; (a)–(c) T1.

**Checks.**

- *The diag arithmetic.* 2(rate + err) + (−rate + err) + 7·fee = rate + 3·err + 7·fee. At rate = 1, err = 0.1, fee = 0.01 this is 2.2 − 0.9 + 0.07 = 1.37, below rate + 7·(err + fee) = 1.77 and so below rate + G·(err + fee). Without the third ticket, (d) of 4.13 with z = x₁ would need H′(x₁ − Tx₁), which absorption does not bound, the absorbing pairs being distinct.
- *The empty state.* For every expedition, (start{y}, ∅, 0) is safe (y@0 is a foot of start{y}), symmetric, linear and absorbing vacuously, with ink 0, earnings 0 and p(y@(−1)) = −e(y) ≤ −e(y) + 0·leak; its wallet has spent = ht(y), so spent 0 exactly when ht(y) = 0, which is why (b) needs (5) of 2.6 and (c) does not.

### Examples

The idle cut, composed receipts and the flag of a mint (5.14); the diag arithmetic at rate 1, error 0.1, fee 0.01 and the empty state (5.15).

### Dependencies

5.14 needs 1.1, 2.4, 2.5, 2.6, 3.8, 3.9, 3.10, 4.11 and 4.12; PressureLawsAndTaggedPacketsPartIV §1.1; ActivationOfProjectedProducts 3.7; ActivationOfProjectedProducts 3.8; ActivationOfProjectedProducts 4.9; ActivationOfProjectedProducts 4.10; ActivationOfProjectedProducts 4.11; ActivationOfProjectedProducts 5.12; SimultaneousFeasibilityOfPrices 3.11. 5.15 needs 2.4, 2.5, 2.6, 2.7, 3.8, 3.9, 3.10, 4.11, 4.12, 4.13 and 5.14; ActivationOfProjectedProducts 2.3; ActivationOfProjectedProducts 3.7; ActivationOfProjectedProducts 3.8; ActivationOfProjectedProducts 4.9; ActivationOfProjectedProducts 4.11; SimultaneousFeasibilityOfPrices 1.21; SimultaneousFeasibilityOfPrices 1.3; SimultaneousFeasibilityOfPrices 1.4; SimultaneousFeasibilityOfPrices 1.5; SimultaneousFeasibilityOfPrices 1.6; SimultaneousFeasibilityOfPrices 2.9; SimultaneousFeasibilityOfPrices 3.11; SimultaneousFeasibilityOfPrices 3.12.

## Downstream consumers

A citation "§n" or "§n(x)" of this roadmap refers to the section with minor id n (Conventions).
- *SimultaneousFeasibilityOfPricesPartIV* peels, produces and executes with the trampolines of 1.3, the machines, expeditions, readiness and quotes of 2.4–2.7 (among them 2.4(4), 2.4(10) and 2.6(3)), the stages of 3.8–3.10, the motions of 4.11(a), the wallet of 4.12, the translator calculus of 4.13(a)–(e), the cuts and deals of 5.14 and the laws of 5.15, and states as its headline the wallet bank of a ready expedition, from 5.15 and SimultaneousFeasibilityOfPrices §3.12(e).
- *SimultaneousArithmeticRealizationPartII* builds a translator that is a machine (2.4) which works and moves forward, and uses trampolines (1.3).
- *SimultaneousArithmeticRealizationPartV* builds the trip of a play as an expedition (2.5) and proves it ready (2.6), using Pay (2.5), quotes (2.7) and thawing (1.2).
- *SimultaneousArithmeticRealizationPartIV* states a triangle inequality for covering signals at a start trace, the instance τ = start(s ∪ t), A = ρ(t, 0) of 4.13(c).
- *SimultaneousFeasibilityOfPrices* names readiness (2.6) and the triangle (4.13(c)–(d)) in its comparisons.
- Through the family, the three results of the Summary: ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness.

## Scope and ownership

This roadmap owns:
- the relabelling of traces by permutations of roots with its invariance laws (1.1), thawing (1.2), trampolines, the joint move and the bounce (1.3);
- machines, Works, Forward and Active (2.4); expeditions, their modes, spent, fresh lots, labels and Pay (2.5); readiness (2.6); Reads, Quote and the extra of an expedition (2.7);
- tags, tickets, boxes, trays, sites, owned, typed and fresh tickets, supplies, stages with base, foot, plus, opening, shelf, slide and stress, safety, symmetry, linear tickets, absorption, soundness, states, draws, stock and Enough (3.8); the bookkeeping of openings and availability, fresh tickets, spectators, the spent and stress bounds, slides and the fuelled foot (3.9); soundness under every supply (3.10);
- motions, switches, sending, values and coherence, and the value theorem at a state (4.11); reads, films, watches, prices, blocks, beams, wires, channels, the wallet of a stage and Model, with the value identities at a Model (4.12); negligible differences, the translator calculus, the ready trampoline and the reverse estimate, the reverse estimate for every working machine, the triangle at a trace and its translated form, and wires of products (4.13);
- cuts with keep, hold, foyer, tape, charge, rebate and post, feasibility and soundness of cuts, sides, drafts, deals and receipts (5.14); the twelve laws at the wallet of every state and the empty state (5.15).

The triangle at a general trace (4.13(c)) is owned here; the triangle for covering signals of SimultaneousArithmeticRealizationPartIV is its instance.

It cites and does not restate:
- environments, charts, stitching, traces, test values, valid tests and feet, bids, discounts, appending, knowledge and liveness, start traces and independent parts, steps with the secant bound, the entropy at a foot, permutations of roots with their action on charts, seats and batches, and a fresh seat at depth t (ActivationOfProjectedProducts §§1.1, 1.2, 2.3(d), 2.5, 3.6–3.8, 4.9–4.11, 5.12 and 5.13(c));
- grids, shapes, contexts, clocks, tables, catalogs, tokens and offer, the stitching of tests, Invariant and LocalCore, blocks and bundles with their entropies, the scale, rolls, coupons and palettes, menus and extras, slot-list bookkeeping and Same, stamps, ports, the wallet catalog, wallets, moves and mints, warm-ups and quotes, the twelve laws and the wallet bank (SimultaneousFeasibilityOfPrices §§1.1–1.7, 1.21, 2.9, 3.11 and 3.12);
- reads, tests, pull-backs and ≤ (PressureLawsAndTaggedPackets §1.6) and the order calculus on tests (PressureLawsAndTaggedPacketsPartIV §1.1(o)).

Compared only, in 4.13: the entropy of labels (EntropyAndSourceCoding §1.1) and the Shannon form of Ruzsa's triangle inequality, the particular case of the first statement of the section *Entropy of products of independent labels in groups*, which PressureLawsAndTaggedPacketsPartV adds at the end of EntropyAndSourceCoding Layer 1.

Already in the library: the extension of a pair of injections from a finite type to a permutation (Mathlib `Equiv.Perm.exists_extending_pair`), finite means (Mathlib `Finset.expect`) and Hilbert's choice (Lean's Classical.epsilon).

Boundaries:
- The inventory theorem is the headline of SimultaneousFeasibilityOfPricesPartII; peeling, production, execution and the wallet bank of a ready expedition are the subjects of SimultaneousFeasibilityOfPricesPartIV, which instantiates the cuts of 5.14. This roadmap takes nothing from them.
- The instances of the objects defined here, a translator machine and the expedition of a play with its readiness, are the business of SimultaneousArithmeticRealizationPartII and SimultaneousArithmeticRealizationPartV.
- Disjoint sums of traces with simultaneous steps are ActivationOfProjectedProducts §4.15; this roadmap uses start traces only (3.9(c), 1.2(c)).
- No number field occurs beyond the environment's, which is arbitrary, and no statement takes a deep term or an instance argument other than the algebraic structure of value types and finite index sets.

## Exact supplier contracts

### From Mathlib

- `Equiv.Perm.exists_extending_pair` (Mathlib/Logic/Equiv/Fintype.lean: for a finite type α and injective f, g : α → β there is a permutation σ of β with σ(f(a)) = g(a) for all a), through ActivationOfProjectedProducts §5.12(d) (3.10, 5.14(b)).
- `Finset.expect` (Mathlib/Algebra/BigOperators/Expect.lean: the uniform average over a finite set), for the mean over the seeds of a roll in Pay (2.5).
- Hilbert's choice, Lean's Classical.epsilon (core library, Init/Classical.lean, available with Mathlib: an element satisfying a predicate when one exists, in a nonempty type), for value_S (4.11(b)).

### From TauCetiRoadmap.PressureLawsAndTaggedPackets

- §1.6: ports, reads with depths, exact maps and probe labels, tests as finite multisets of reads, pull-backs, "T determines f at depth d", the relation Can and the order ≤, with T ≤ T, S ≤ S + T and the preservation of ≤ by pull-backs; an exact read determines its map at every lower depth (1.1, 1.3, 2.4, 2.5, 2.7, 4.12, 4.13).

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIV

- §1.1(o): ≤ is transitive, 0 ≤ T, T ≤ S + T, S + T ≤ U exactly when S ≤ U and T ≤ U, shifts preserve ≤, and f@d ≤ T exactly when T determines f at depth d, so f@d ≤ f@e for d ≤ e; a test pulled back along a constant map is ≤ every test (1.2, 1.3, 3.9, 4.13, 5.14).

### From TauCetiRoadmap.ActivationOfProjectedProducts

Part I of the family of the activation inequality, cited by the ids of its sections (minor id = the number the family cites it by), with their clause letters:
- §1.1(a)–(c): environments with an arbitrary number field K, the units D, Z > 0, roots and the symbol space Ω; §1.2(a): charts, rates of stations and heights of roots.
- §2.3(d): stitched tests and the stitch inequality; §2.5: leads, taxes and the extended increment.
- §3.6(b): rows, traces, start(s), τ + s and bills; §3.7: limits, test values, valid tests and feet, convergence (b), retiming (c) and homogeneity (d); §3.8: bids with their stitch rule (a), discounts, appending at a fee (c), knowledge and liveness (d), validity of good tests plus live reads (e).
- §4.9(b)–(d): ρ(s, d) with its values, knowledge of based tests, independent parts and spectators; §4.10: savings, ready pairs, steps, the secant bound and publication (d); §4.11(a)–(d): the entropy at a foot, its bids, its comparison rules, subadditivity, and its invariance under independent parts.
- §5.12(a)–(d): permutations of roots and their action on Ω and on charts, codes, seats with e(root) = rate and ht(root) = ht/Z, batches, and permutations extending injections off a finite set; §5.13(c): a fresh seat at depth t adds t times its rate.

### From TauCetiRoadmap.SimultaneousFeasibilityOfPrices

Part I of this family, cited by the ids of its sections (minor id = the number the family cites it by):
- §1.1: grids, shapes, labels, homomorphisms and volume, slot lists, contexts and renamings, clocks, queries and tables, catalogs; §1.2(c): the token catalog and offer; §1.21: the stitching of tests and its pull-backs (b), the hypothesis of the stitching law of LocalCore; §1.3: Invariant and LocalCore; §1.4: blocks, bundles and their entropies; §1.5: the scale with dust and fee; §1.6: rolls, coupons, product coupons and palettes; §1.7: menus, fitting slot lists and extras.
- §2.9: reindexings and Same.
- §3.11: stamps, ports, the wallet catalog W, supplier and native ports, supply, wrate, werr, toll, bills, needs, Has, moves, mints, masks, warm-ups and quotes; §3.12(d): the twelve laws Sound(E, w); §3.12(e): the wallet bank.

### Compared only

- EntropyAndSourceCoding §1.1 (entropy of labels) and the first statement of the section *Entropy of products of independent labels in groups*, which PressureLawsAndTaggedPacketsPartV adds at the end of EntropyAndSourceCoding Layer 1, with its particular case, Ruzsa's triangle inequality in entropy form; with Tao10, in the Classification of 4.13.

## References

- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, December 19, 2026 edition (repository openai/math, folder preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026, paper.pdf). Machine-written, not peer reviewed. Cited by printed numbers: Theorem 9.9 (p. 238); Q7 (p. 239); "Realizing expressions on the chosen inputs" and Definition 9.16 with the capacity requirement after it (p. 240); "Linearity and repeated translation" (pp. 240–241) and the score bound for several demands on one input (p. 241); the paragraph on Q7 (p. 242); Definition 9.21 (p. 246); Definition 9.23 and the triangle inequality after it (p. 248); Definition 9.24 and interchangeable copies (p. 249).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI/NumberTheory, commit 25d68c0 (Lean 4 with Mathlib; machine-written, not refereed). Consulted as text for definitions and routes; the sections name the files and declarations under EllipticRank/LEX and EllipticRank/IPC, and, for the weight of a place in readiness (2.6), the file RankCircuits/DeskTheory/API.lean.
- [Tao10] T. Tao, *Sumset and inverse sumset theory for Shannon entropy*, Combin. Probab. Comput. 19 (2010), 603–639; arXiv:0906.4387, version 5, whose numbering is used: Theorem 1.10, inequality (16), p. 5, with its proof in Section 2, pp. 8–9.
