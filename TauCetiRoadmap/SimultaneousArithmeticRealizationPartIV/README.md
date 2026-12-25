# Roadmap: simultaneous arithmetic realization, part IV

**Summary.** The programme this roadmap serves ends in three results that the source collection's formal assemblies reach from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (ZerosOfEllipticLFunctions); the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing); and the Tate–Shafarevich group of an abelian variety over a number field is finite (TateShafarevichFiniteness). One step of each assembly is the *realization theorem* of the five-part roadmap SimultaneousArithmeticRealization, which its Part V (SimultaneousArithmeticRealizationPartV) proves through Parts II, III and this fourth part; this part supplies the optimal scores of entropy tests on piles and their tensorization, which Part V spends when plays absorb and pay.

Throughout, t is a theater of SimultaneousArithmeticRealization, r a shard and R a roll with a fair bit. A *receipt* at (t, r, R) is an entropy test on piles: a source shape and, for each seed, a destination shape, an additive beam and a noise deck. An *entry* is a pile on the source; its *score* is −ht + L·e − 2L·toll, the toll being the mean over seeds of the entropy of the beamed deck plus noise. The *award* is the supremum of the scores, less dust^8 times a ramp, of the entries of all lifts of the receipt to larger shards. A *series* is a class of receipts of source volume at most H whose lifted products have flat near-winners.

The headline theorems:
- *Tensorization of optimal scores.* If the theater rolls, P is a series and q_λ (λ ∈ Λ, #Λ ≤ H) are receipts in P, every entry x of their product receipt has score(x) ≤ Σ_λ (award(q_λ) + fee(vol src_λ)), where fee(v) = dust + v/G^64. The award of a product of receipts splits in two at the cost of a fee, and the bound follows by induction along a balanced tree, the induction that *dyadic splitting* states for real functions F on finite sets: if F(∅) ≤ 0, F({λ}) ≤ a_λ + c_λ and F(S) ≤ F(T) + F(S \ T) + Σ_(λ∈S) c_λ for every nonempty S and T ⊆ S, then F(S) ≤ Σ_(λ∈S) (a_λ + (d + 1)·c_λ) whenever #S ≤ 2^d.
- *The ledger.* Under the world rules, which hold, if the theater rolls and is social and a supplier honors coupons d_λ (#Λ ≤ H), every entry of the invoice of the product coupon scores at most Σ_λ S(d_λ) + Σ_λ fee(vol src(d_λ)).
- *Piles are capped by volume.* Every pile x on a shape a has e(x) ≤ vol(a); hence a theater rolls exactly when its kit has traffic.

SimultaneousArithmeticRealizationPartII supplies lifts, copies, piles and the clean-start entropy H₀; PressureLawsAndTaggedPacketsPartV the entropy calculus of decks; PressureLawsAndTaggedPacketsPartIV kits, traffic and grading; SimultaneousFeasibilityOfPrices shapes, scales, rolls and coupons; ActivationOfProjectedProducts traces, feet and rosters.

Below, Layer 1 treats covering signals at a clean start, ramps and doubled shards; Layer 2 receipts and awards, the grading of a packet, halving along compatible parts, products, bills, invoices and pads; Layer 3 the tensorization and dyadic splitting, the competition of entries of an item, the ledger and plays; Layer 4 rosters, displays and tracks cashed as piles. A comparison with the manuscript follows the layers.

## Conventions

- **Sources and status.**
  - OAI26TSF is the manuscript, cited by printed numbers and pages. OAI26lib is its formal library at commit 25d68c0; its locators are paths under lean/OAI/NumberTheory, abbreviated GT/ = EllipticRank/Gate, LEX/ = EllipticRank/LEX and DT/ = RankCircuits/DeskTheory, followed by declaration names in plain type. They are the library's names, not Lean names of this roadmap. Both texts are machine-written and unrefereed.
  - *T1*: the route written is complete from Mathlib, the cited sections and earlier sections, every inequality among the scales written out; "T1 given X" names the clauses of weaker status the route uses. *T2*: the statement is exact; the route names the library's steps in order with what each takes, and the detailed proof is the collection's at the files named. *Definitions*: a part of a section without a theorem. Every statement of Layers 1–4 except 3.8(f) and 4.13(g), which are written here, has a declaration with a closed term in the library and is proved in the collection's Lean development; nothing is built from the library. A statement only the manuscript makes is one that the manuscript states.
  - The library closes the inequalities among the scales by tactics that display no steps; every such inequality a T1 route uses is written out below from (S1)–(S3) and (D1)–(D3).
- **Numbering.** The family numbers the sections of this roadmap §1–§14 in its own numbering; the table maps that numbering to the ids here, the minor id being that number, and every clause keeps its letter. Two clauses that the family's numbering does not have take the next free letter: 3.8(f) and 4.13(g).

  | Family numbering | Here | Subject |
  | --- | --- | --- |
  | §§1–2 | 1.1, 1.2 | covering signals, data processing and the triangle at a clean start; ramps, doubled shards and the pair register |
  | §§3–7 | 2.3, 2.4, 2.5, 2.6, 2.7 | receipts and awards; stains and the grading of a packet; dividing a test cost; parts of receipts and halving; products, bills, invoices and pads |
  | §§8–11 | 3.8, 3.9, 3.10, 3.11 | tensorization of optimal scores; entries of an item; scopes and the ledger; mask supplies and plays |
  | §§12–13 | 4.12, 4.13 | rosters, displays and shares; players, matched tracks, runs, screens and pages |
  | §14 | Comparison with the manuscript | the manuscript against this part |
  | — | 3.8(f) | dyadic splitting for real functions on subsets |
  | — | 4.13(g) | rolling is traffic |

- **The family and the numbering of its suppliers.** The roadmap SimultaneousArithmeticRealization has five parts, the later ones named with the suffixes PartII to PartV. Their subjects: cells and bricks, theaters, houses, hosts, uniform fees and far targets (the first); piles, the translator and the table operator (PartII); realization of live signals, integer letters and the initial stock (PartIII); receipts, awards and the tensorization of optimal scores (this part); absorption, tags and the realization theorem (PartV). Every supplier of a family is cited by the ids of its sections, the minor id of a section being its number in its family's numbering, except PressureLawsAndTaggedPackets, ChannelCoding and EntropyAndSourceCoding, which are cited by the ids of their own sections; for instance ActivationOfProjectedProducts §4.9 is its section on start traces and SimultaneousArithmeticRealizationPartII §2.5 its section on piles. The same rule gives the ids of SimultaneousArithmeticRealizationPartIII, whose Layer 0 holds the numbers 18 and 19 and whose Layers 1, 2 and 3 hold the numbers 1–4, 5–12 with 20, and 13–17 (its §2.7 is its section numbered 7), and of SimultaneousArithmeticRealizationPartV, named in prose only, whose Layers 1 to 5 hold the numbers 1–7, 8–12, 13–16, 17–20 and 21–24. On the Needs lines and in the Dependencies paragraphs, the sections of ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII, SimultaneousFeasibilityOfPrices, SimultaneousFeasibilityOfPricesPartIV, SimultaneousArithmeticRealization, SimultaneousArithmeticRealizationPartII and SimultaneousArithmeticRealizationPartIII are written as the roadmap's name followed by one id, without a section sign; such an id always names a section of the roadmap written before it, never a section of this roadmap, even where the numbers agree (SimultaneousArithmeticRealizationPartII 2.3 is that roadmap's section on lifts and copies, not 2.3 here). Every other roadmap is cited there with the sign.
- **Scales.** The scale of the theater (SimultaneousFeasibilityOfPrices §1.5, whose M is written M_I here) has naturals J, l, G, M_I and reals B, L with 10^6 ≤ J ≤ l, l^32 ≤ L, L^32 ≤ G, G^64 ≤ M_I ≤ 2^J and 1 ≤ B ≤ l; H = M_I^(J^4), dust = 1/H and fee(v) = dust + v/G^64. The dial of the theater (SimultaneousArithmeticRealization §2.7) has an environment (d, s, zmin, M, ε) with 10^6 ≤ d, and naturals N, n with G^10000 ≤ N, N^10000 ≤ n ≤ H, H^10000 ≤ 1/s, s^(−1000) ≤ zmin ≤ M and M^(100000·d) ≤ 1/ε. The letter M alone is the environment's largest parameter, not M_I. Consequences used throughout:
  - (S1) J^1024 ≤ G and 10^6 ≤ L ≤ G ≤ M_I ≤ H, since G ≥ L^32 ≥ l^1024 ≥ J^1024 and H = M_I^(J^4) ≥ M_I.
  - (S2) 2L ≤ L² ≤ G^(1/16), so 2L ≤ G^35 and 4L ≤ M_I; and #Λ ≤ H gives #Λ ≤ (2^J)^(J^4) = 2^(J^5).
  - (S3) dust ≤ 10^(−6), so dust^k ≤ dust/2 for k ≥ 2.
  - (D1) 10^6 ≤ N ≤ n ≤ H ≤ 1/s ≤ zmin ≤ M ≤ 1/ε and ε ≤ 10^(−6); 10N ≤ N² ≤ n.
  - (D2) G³ ≤ N, as G^10000 ≤ N.
  - (D3) 4N² ≤ 4M² ≤ M³ ≤ M^(100000·d) ≤ 1/ε, so ε·N ≤ 1/(4N).
- **Notation.** Shards are r, s, b; rows are i ∈ Fin(2N) and row labels (ρ, i) ∈ r × rows; the seeds of a roll R are θ ∈ Ω_R (the library writes i), averaged by 𝔼_θ (Mathlib `Finset.expect`); finite index sets are Λ, with elements λ. E(r) and Z(r) = n·E(r) are the units of SimultaneousArithmeticRealization §2.9. For a pile x (SimultaneousArithmeticRealizationPartII §2.5): e(x), ht(x) and deck(x); for a packet p at r, Pe(r, p) and Ph(r, p) are its rate and height (SimultaneousArithmeticRealization §3.12(b)). Flows and the flow laws are those of PressureLawsAndTaggedPackets §§1.7 and 1.8, and the flow of a kit is that of its setup (PressureLawsAndTaggedPacketsPartIV §2.2). Decks, map(·, φ) along homomorphisms, push(·, g) along arbitrary maps, prod, +, 0, rank, ent, Full, FullAt, StartsGE and the defect δ(x) = ent(x + x) − ent(x) are those of PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2; block(x, b) and the entropy preorder ≤ on decks those of SimultaneousArithmeticRealizationPartII §§1.1 and 1.2. Tests and their order ≤ are those of PressureLawsAndTaggedPackets §1.6; tap(x, d) is the exact read of x at depth d, X@0 sets every depth of X to 0, and T∘f pulls a test back along f. roots(s, d) = Σ_(ρ∈s) tap(sym_ρ, d), start(s) and τ + s are those of ActivationOfProjectedProducts §4.9; p_τ is the cold test value (ActivationOfProjectedProducts §3.7); a *cold bid* of X at y is a bid of X at y at the cold mode (ActivationOfProjectedProducts §3.8); H_τ(X, f) is the entropy at a foot (ActivationOfProjectedProducts §4.11). L₀(s, f) says that f is live at roots(s, 0) for start(s); H₀(s, f) and the spectator entropy Hw(τ, A, s, f) are those of SimultaneousArithmeticRealizationPartII §3.6(c). Lifts u : r → s, their fibres I_u, size(u), glue_u, one(r), repeat(r, b), composites and lifts that are the same, and copies copy_u of decks are those of SimultaneousArithmeticRealizationPartII §2.3; the copy of a pile is that of its §2.5(c).
- **Letters with several uses.** s is a shard in Layers 2 and 3, a finite set of roots in 1.1, 4.12 and 4.13, and the dial's small real only in (D1) and in trim(i) (3.9); t is a theater except in 1.1, where s and t are root sets, and in 3.11, where t is a script together with its theater; J is a natural of the scale except in 3.11, where it is the finite set of demands of the script (SimultaneousArithmeticRealization §3.12(d)); q is a receipt except in 2.5(c) and the route of 2.6(b), where p and q are additive maps; d is a real depth in Layers 1 and 4, a natural in 3.8(d) and (f), a coupon in 2.7(c) and 3.10, and the dial's dimension in (D3); m is a family of noises in 2.3, a supplier in 2.7 and 3.10, a mask supply in 3.11 and the modulus 2^k in 4.13(f); H is the scale, entropies always carry a subscript or an argument (H₀, Hw, H_τ); b is a shard in 1.2, 2.4 and 2.6, the width knob b_p in 3.9, and a deck or a bill where so declared. D is an abelian group in 2.4 and 2.5, the unit of depth in the ratio D/Z of 4.12 and 4.13 (ActivationOfProjectedProducts §1.1(a); SimultaneousArithmeticRealization §2.9), and the stage's set of lanes in 4.13(f) and the Check on pages.
- **What carries depth.** The world rules WAPI (PressureLawsAndTaggedPackets §2.1) are an instance argument of 3.9–3.11 only, and enter only through the carrying of costumes along copies (SimultaneousArithmeticRealizationPartIII §2.7(c)); they hold (PressureLawsAndTaggedPacketsPartIII §4.9(d)), and no statement takes the prism statement. Rolling(t) and Social(t) are the two hypotheses this part leaves open, each named where it is used. The theater *rolls*, Rolling(t), when its kit has traffic and e(x) ≤ vol(a) for every pile x on every shape a (SimultaneousArithmeticRealizationPartII §2.5(d)); by 4.13(g) its only open content is traffic, and the statements below keep Rolling(t) as their hypothesis. Social(t) is defined in 3.10. The theater's field K is Galois over ℚ (SimultaneousArithmeticRealization §2.9), which enters only through costumes. No zero of a zeta function, count of primes, curve or L-function occurs in a statement of this part.
- **Words with other meanings.** A *receipt* (2.3) is not a receipt between wallets (SimultaneousFeasibilityOfPricesPartIII §5.14) nor a receipt of PressureLawsAndTaggedPacketsPartXI §2.6. A *bill* (2.7) is not the bill of a test (ActivationOfProjectedProducts §3.6). A *play* (3.11) is not a play of a basket (SimultaneousFeasibilityOfPrices §4.17(c)). *Stains* (2.4) and the *ledger* (3.10) are not those of PressureLawsAndTaggedPacketsPartXI §3.10 and its Layer 2; the flights of 2.4 are the flights of reels of PressureLawsAndTaggedPacketsPartIV §2.2. A *cut* of a packet (2.4) is not a cut of SimultaneousFeasibilityOfPricesPartIII §5.14. Packets are those of SimultaneousArithmeticRealization §3.12(b), not the Packets of PressureLawsAndTaggedPackets §2.12. A *series* (3.8) is a class of receipts, not a power series. A *part* f : q → a of receipts (2.6) is written "part of receipts" or "part map" and is never a Part of a roadmap. An *entry of a receipt* (2.3) is a pile; an *entry of an item* (3.9) is a pile with a width knob and costumes. A stock of reels is that of PressureLawsAndTaggedPacketsPartIV §2.2, a stock slot that of SimultaneousArithmeticRealization §1.1(e). A foot is that of ActivationOfProjectedProducts §3.7. A frame F = (τ_F, Γ_F) is that of SimultaneousArithmeticRealizationPartII §6.18, the frame chart that of SimultaneousArithmeticRealization §2.9. A block of decks is that of SimultaneousArithmeticRealizationPartII §1.2(d), the block of the grading that of PressureLawsAndTaggedPacketsPartIV §2.3(a) (the block clause of Grading, PressureLawsAndTaggedPackets §2.3). A *score* (2.3) is a real attached to an entry, not the score of a demand in a cast, and the *award* (2.3) is a supremum, not the coupon award(j) of a cast (SimultaneousArithmeticRealization §3.13(c)). Cells and sites are those of SimultaneousArithmeticRealization §§1.1 and 2.8. The wallet bank of SimultaneousFeasibilityOfPrices §3.12(e) is named only in Scope and ownership.
- **Formal statements.** The roadmap's Lean file states nothing. Its headline theorems (3.8(e), 3.10(d), 4.13(a) and (g)) rest on theaters, kits, decks, grids and coupons, which are carriers of other roadmaps and not of the pinned libraries, and are stated in this README only. The dyadic splitting 3.8(f) could be stated from Mathlib alone, but it is a lemma on an arbitrary real function on finite sets, stating in general the induction that 3.8(d) runs on families of receipts, and not a headline; it is a target of this README.
- **Junk values.** The award is Mathlib's supremum on ℝ, which is 0 for a set that is not bounded above (Mathlib `Real.sSup_of_not_bddAbove`); the set of merits is never empty (2.3). Losses use max(0, ·).
- **Conventions with witnesses.**
  - *The fair bit.* For the roll Ω_R = {0, 1} with β the identity, 2·𝔼_θ f(β(θ)) = f(0) + f(1) (SimultaneousFeasibilityOfPrices §1.6(a)); so a pad has 2·toll = e (2.7(d), Checks).
  - *The sign of the score.* score = −ht + L·e − 2L·toll: for the null entry of a receipt whose noises are 0, score = 0, and every positive toll lowers it.
  - *Ramps descend along rows.* rise(i) = 5(2N − i), so rise(0) = 10N and rise(2N − 1) = 5 (1.2).

## Layer 1: lessons at a clean start and ramps

Two calculi that the later layers use as lemmas: the entropy at a clean start of signals that cover their roots, with data processing and the triangle inequality in that setting; and ramps, the depth-weighted cost of a pile that breaks ties between scores, with the doubling of shards and the volume of the pair register.

### 1.1 Covering signals; data processing and the triangle inequality at a clean start

Let E be a letter environment (ActivationOfProjectedProducts §1.1) with symbol space Ω_E, and s, t finite sets of roots. A signal x : Ω_E → A *covers* s when L₀(s, x) and roots(s, d) ≤ tap(x, d) for every real d: x is live at the clean start of s and determines every root symbol of s at every depth.

**Statement.** Let x cover s.

(a) If z : Ω_E → B satisfies z(u) = z(v) exactly when x(u) = x(v), then z covers s. If z covers t and s ∩ t = ∅, the pair (x, z) covers s ∪ t.

(b) For every real d, tap(x, d) is a foot of start(s) with p_start(s)(tap(x, d)) = d·Σ_(ρ∈s) e(ρ); and H₀(s, x) = Σ_(ρ∈s) e(ρ).

(c) For every map f : A → B, p_start(s)(tap(x, −1) + tap(f∘x, 0)) ≤ −H₀(s, x) + H₀(s, f∘x). If moreover y is a signal with L₀(t, y) and s ∩ t = ∅, the test tap(x, −1) + tap(f∘x, 0) + roots(t, 0) + tap(y, 0) has the cold bid −H₀(s, x) + H₀(s, f∘x) on start(s ∪ t).

(d) *Data processing.* Let A, B be abelian groups, f : A → B additive, and y : Ω_E → A a signal with L₀(t, y), where s ∩ t = ∅. Then

    H₀(s ∪ t, f∘(x + y)) ≤ H₀(s ∪ t, x + y) − H₀(s, x) + H₀(s, f∘x).

(e) *Triangle inequality.* Here the standing x is replaced: let A be an abelian group, z : Ω_E → A a signal covering s, s ∩ t = ∅, and x, y : Ω_E → A signals with L₀(t, x) and L₀(t, y). Then

    H₀(t, x + y) ≤ H₀(s ∪ t, z + x) + H₀(s ∪ t, z − y) − H₀(s, z).

Route.
- (a), T1. Liveness passes to functions of a live signal, to pairs of live signals and from start(s) to start(s ∪ t) (ActivationOfProjectedProducts §§3.8(d) and 4.11(d); SimultaneousArithmeticRealizationPartII §3.6(c)). Each read of tap(x, d) is a function of the read of tap(z, d), so tap(x, d) ≤ tap(z, d) (PressureLawsAndTaggedPackets §1.6), and roots(s, d) ≤ tap(z, d) follows. For the pair, roots(s ∪ t, d) = roots(s, d) + roots(t, d) ≤ tap(x, d) + tap(z, d), and the last test and tap((x, z), d) are each ≤ the other (SimultaneousArithmeticRealizationPartII §3.6(a)).
- (b), T2. roots(s, d) is a foot of start(s) of value d·Σ_(ρ∈s) e(ρ) (ActivationOfProjectedProducts §4.9(b)). tap(x, d) is known from roots(s, 0) (x is live there) and dominates roots(s, d), so each of tap(x, d), roots(s, d) is known from the other and tap(x, d) is a foot (ActivationOfProjectedProducts §§3.8(d)–(e)); the bids of the two feet pass down to each other, so their values agree (ActivationOfProjectedProducts §§3.8(a) and 4.11(a)). H₀(s, x) is the case d = 1 at the foot roots(s, 0).
- (c), T2. The foot tap(x, −1) bids its value −Σ_(ρ∈s) e(ρ) = −H₀(s, x); extend the bid by the read of f∘x at depth 0 at the price H₀(s, f∘x) (ActivationOfProjectedProducts §4.11(b), third clause, at a = −1, d = 0, f∘x being a function of x and so live); the cold value of a foot is at most each of its bids. For the second clause, enlarge by start(t), whose foot roots(t, 0) adds 0 (ActivationOfProjectedProducts §4.9(d)), and append the free read tap(y, 0), y being live at roots(t, 0).
- (d), T1 given SimultaneousFeasibilityOfPricesPartIV §2.4(c) and (b)–(c). Apply that clause to τ = start(s ∪ t), the exact test A = roots(t, 0), the signals x and −y, the homomorphism f and the test G = roots(t, 0) + tap(x, 0). Its hypotheses: G@0 = G = A + tap(x, 0); −y is live at A, by L₀(t, y), functions and the passage from start(t) to start(s ∪ t); G is a foot of start(s ∪ t), because x covers s, so that G and roots(s ∪ t, 0) are each known from the other (ActivationOfProjectedProducts §§3.8(d)–(e)); and the bid of A + tap(x, −1) + tap(f∘x, 0) is the second clause of (c), lowered by dropping tap(y, 0) (ActivationOfProjectedProducts §3.8(a)). Its conclusion is H_τ(G, f∘x − f∘(−y)) ≤ H_τ(G, x − (−y)) + (−H₀(s, x) + H₀(s, f∘x)); here f∘x − f∘(−y) = f∘(x + y), f being additive, and the entropies at the foot G equal those at roots(s ∪ t, 0), the two feet being known from each other (SimultaneousArithmeticRealizationPartII §3.6(c), fifth bullet). The library proves (d) directly (T2): the bid of x + y at roots(s ∪ t, 0) with y read freely at 0 is stitched with the bid of (c) along tap(f∘(x + y), 1) + tap(x + y, 0) + roots(t, 0) + tap(y, 0), since f∘(x + y) at depth 1 is a function of f∘x at depth 0 and x + y at depth 1; the cold entropy of f∘(x + y) is bounded by the stitched bid.
- (e), T1 given SimultaneousFeasibilityOfPricesPartIII §4.13(c) and (b). Apply that clause to τ = start(s ∪ t), the exact test A = roots(t, 0) (A@0 = A), the signals −x, y and z, and G = A + tap(z, 0), a foot of start(s ∪ t) known from roots(s ∪ t, 0) and conversely because z covers s; −x and y are live at A. It gives H_τ(G, −x − y) ≤ H_τ(G, z + x) + H_τ(G, z − y) + p_τ(A + tap(z, −1)). Here H_τ(G, −x − y) = H₀(s ∪ t, x + y) = H₀(t, x + y), the two signals being functions of each other and the root set enlarged (SimultaneousArithmeticRealizationPartII §3.6(c)); the other two entropies are H₀(s ∪ t, ·) as in (d); and p_τ(A + tap(z, −1)) = p_start(t)(roots(t, 0)) + p_start(s)(tap(z, −1)) = 0 − Σ_(ρ∈s) e(ρ) = −H₀(s, z), by ActivationOfProjectedProducts §4.9(d) and (b). The library's route (T1 given (a), (b), (d)): (z, z) covers s by (a); apply (d) to (z, z), the pair (x, −y), live on t, and the homomorphism (a, a′) ↦ a − a′, which sends (z, z) + (x, −y) to x + y; H₀(s, z − z) = 0, H₀(s, (z, z)) = H₀(s, z) by (b), H₀(s ∪ t, x + y) = H₀(t, x + y), and H₀ of a pair is at most the sum (ActivationOfProjectedProducts §4.11(c)).

The Shannon counterparts are, for (d), the second statement of the section on entropy inequalities for products of independent labels in groups that PressureLawsAndTaggedPacketsPartV adds at the end of EntropyAndSourceCoding Layer 1, with the label B trivial, and for (e) the triangle form of its first statement with (X, Y, Z) = (−x, z, y). H₀ is a trace price, not a Shannon entropy, and the routes use the price laws only: these are comparisons.

*Needs:* ActivationOfProjectedProducts 1.1; ActivationOfProjectedProducts 3.7; ActivationOfProjectedProducts 3.8; ActivationOfProjectedProducts 4.9; ActivationOfProjectedProducts 4.11; SimultaneousArithmeticRealizationPartII 3.6; PressureLawsAndTaggedPackets §1.6; SimultaneousFeasibilityOfPricesPartIII §4.13; SimultaneousFeasibilityOfPricesPartIV 2.4.

Locators: OAI26lib GT/Lesson/DPI.lean (Over, Over.map, Over.pair, Over.good, Over.price, Over.entropy, Over.good_past, Over.past, Over.past_bid, Over.dpi); GT/Lesson/Triangle.lean (Over.triangle).

*Status:* definitions; (a) T1; (b), (c) T2; (d) T1 given SimultaneousFeasibilityOfPricesPartIV §2.4(c) and (b)–(c), with the library's own route T2; (e) T1 given SimultaneousFeasibilityOfPricesPartIII §4.13(c) and (b), and T1 given (a), (b), (d) by the library's route.

**Checks.**
- *The empty root set.* For s = ∅, roots(∅, d) is the empty test and L₀(∅, x) says that x is live at the empty test for the empty start trace, which holds exactly for the constant signals: a signal live at a test based on the roots of the trace is supported on those roots (ActivationOfProjectedProducts §3.8(d)), a signal supported on no root uses the empty chart, the only sound chart with no root, and is constant, while constants are supported on ∅ (ActivationOfProjectedProducts §1.2, which this Check alone uses), hence live (ActivationOfProjectedProducts §4.9(c)). So the constants are the signals covering ∅, and (b) gives H₀(∅, x) = 0, the empty sum.
- *One root.* For a root ρ of rate log 2, sym_ρ covers {ρ}, H₀({ρ}, sym_ρ) = log 2 ≈ 0.693147 and p_start({ρ})(tap(sym_ρ, −1)) = −log 2, the value −H₀ that (c) and (e) use.
- *Covering asks both directions.* A constant z is a function of x but does not determine x. For s with Σ_(ρ∈s) e(ρ) > 0, a constant does not cover s: (b) would give H₀(s, z) = Σ_(ρ∈s) e(ρ) > 0, while a constant has entropy 0 at every foot (ActivationOfProjectedProducts §4.11(c)). This is why (a) asks z(u) = z(v) exactly when x(u) = x(v).
- *Data processing at f = id and f = 0.* At f = id both sides of (d) are H₀(s ∪ t, x + y). At f = 0 the left side is 0 and (d) reads H₀(s, x) ≤ H₀(s ∪ t, x + y), the counterpart of H(X) ≤ H(X + Y) for independent X, Y.
- *The triangle at x = y = 0.* The left side of (e) is 0, and the right side is H₀(s ∪ t, z) + H₀(s ∪ t, z) − H₀(s, z) = Σ_(ρ∈s) e(ρ) ≥ 0, H₀(s ∪ t, z) = H₀(s, z) by enlarging the root set.

### 1.2 Ramps, doubled shards and the pair register

Let t be a theater, r a shard and a a shape on the grid g(r).

(a) *Ramps.* rise(i) = 5(2N − i) for a row i, so 0 ≤ rise(i) ≤ 10N. ramp_a = Σ_((ρ,i)∈r×rows) exact(rise(i)·n, v ↦ v(ρ, i)), a test on Label(a); for a pile x on a, ramp(x) = rank(deck x, cold, ramp_a)/Z(r). Prove: for a lift u : r → s, ramp_(adjust_s a) pulled back along glue_u is the product test Π_(I_u) ramp_a; 0 ≤ ramp(x) ≤ 10N·e(x); and ramp(copy_u x) = ramp(x).

(b) *Doubled shards.* dbl(r) = Bool × r, with the lift repeat(r, Bool) : r → dbl(r). For a shape a at r, sheets : Label(a) × Label(a) → Label(a at dbl r) puts the first label at the repetitions (0, ρ, i) and the second at (1, ρ, i), and stretch_a is sheets composed with the inverse of the bijection Label(a) × Label(a) ≅ Label(a × a); both are additive bijections. Prove: ramp of a at dbl(r) pulled back along stretch_a is ≤ ramp_(a×a); the copy of a deck y on Label(a) along repeat(r, Bool) is map(prod(y, y), sheets); E(dbl r) = 2E(r) and Z(dbl r) = 2Z(r). For a pile x on a × a at r, stretch(x) is the pile on a at dbl(r) whose packet is that of x mapped by stretch_a (its tone at the row label ((b, ρ), i) and slot z is that of x at (ρ, i) and slot z of the b-th factor). Prove: deck(stretch x) = map(deck x, stretch_a), e(stretch x) = e(x)/2, ht(stretch x) = ht(x)/2 and ramp(stretch x) ≤ ramp(x)/2.

(c) *The pair register.* vol Pair(r) = 2·vol S(r) ≤ G³, where vol S(r) ≤ G² (SimultaneousArithmeticRealizationPartII §3.9(d)).

Route (T1).
- (a) 0 ≤ i < 2N gives 5 ≤ rise(i) ≤ 10N. Pull-back: the bijection s × rows ≅ I_u × (r × rows) (SimultaneousArithmeticRealizationPartII §2.3(b)) reindexes the sum (finite sums). rank ≥ 0. deck x is FullAt 0 (SimultaneousArithmeticRealizationPartII §1.1(c)), hence StartsGE 0, and ramp_a has reads of depth at most 10N·n, so rank(deck x, cold, ramp_a) ≤ 10N·n·ent(deck x) (PressureLawsAndTaggedPacketsPartV §1.2(b)); divide by Z(r) = n·E(r), with e(x) = ent(deck x)/E(r) (SimultaneousArithmeticRealizationPartII §2.5(a)). Copies: the deck of copy_u x and copy_u(deck x) have equal cold ranks (SimultaneousArithmeticRealizationPartII §2.5(c)); copy_u(deck x) = map(block(deck x, I_u), glue_u) (SimultaneousArithmeticRealizationPartII §2.3(c)); the rank of a map is the rank at the pulled-back test (PressureLawsAndTaggedPacketsPartV §1.2(b)) and that of a block at a product test is size(u)·rank(deck x, ramp_a) (SimultaneousArithmeticRealizationPartII §1.2(c)–(d)); and Z(s) = size(u)·Z(r).
- (b) A read of the pulled-back test at ((b, ρ), i) reads one coordinate of the (ρ, i) pair at the same depth, a function of the (ρ, i) read of ramp_(a×a), so it is ≤ that test (PressureLawsAndTaggedPackets §1.6). The copy is the sum over the two fibre points of the scattered maps (SimultaneousArithmeticRealizationPartII §2.3(c)) and prod(y, y) = map(y, inl) + map(y, inr) (PressureLawsAndTaggedPacketsPartV §1.1(c)). Units: #Bool = 2 in E(r) = n·#(r × rows)·W (SimultaneousArithmeticRealization §2.9). e and ht: the same desk, ent unchanged by an injective map (PressureLawsAndTaggedPacketsPartV §1.2(b)), the units doubled. ramp: rank(map(deck x, stretch_a), ·) is the rank of deck x at the pulled-back test, monotone in the test, over Z(dbl r) = 2Z(r).
- (c) Volumes of products add (SimultaneousFeasibilityOfPrices §1.1(a)); vol S(r) ≤ G²; 2G² ≤ G³.

*Needs:* SimultaneousArithmeticRealization 2.7; SimultaneousArithmeticRealization 2.8; SimultaneousArithmeticRealization 2.9; SimultaneousArithmeticRealization 3.13; SimultaneousArithmeticRealizationPartII 1.1; SimultaneousArithmeticRealizationPartII 1.2; SimultaneousArithmeticRealizationPartII 2.3; SimultaneousArithmeticRealizationPartII 2.5; SimultaneousArithmeticRealizationPartII 3.9; PressureLawsAndTaggedPackets §1.6; PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2; SimultaneousFeasibilityOfPrices 1.1; SimultaneousFeasibilityOfPrices 1.5.

Locators: OAI26lib GT/Ord/Ramp.lean (Stage.rise, Stage.rise_nn, Stage.rise_le, Stage.ramp, ramp_transfer, Pile.ramp, Pile.ramp_nn, Pile.ramp_le, Pile.copy_ramp); GT/Ord/Double.lean (Shard.dbl, Stage.sheets, Stage.stretch, Stage.stretch_le, Stage.sheet_copy, Stage.E_dbl, Stage.Z_dbl, Pile.stretch, Pile.stretch_e, Pile.stretch_ht, Pile.stretch_ramp); GT/Ord/Pool.lean (Stage.vol_s, Stage.vol_pair_eq, Stage.vol_pair).

*Status:* definitions; T1.

**Checks.**
- *The ends of a ramp.* rise(0) = 10N and rise(2N − 1) = 5, so for every N every read of ramp_a has depth between 5n and 10N·n. A ramp with rise(i) = 5i would read row 0 at depth 0 and give that row no weight.
- *The null pile.* The null pile (SimultaneousArithmeticRealizationPartII §2.5(b)) has deck 0, so ramp = 0 = 10N·e, the bound of (a) with equality.
- *Units of a doubled shard.* At a one-point shard r, E(r) = 2nN·W and E(dbl r) = 4nN·W, so a stretched pile of a pile with e = 1 has e = 1/2: the rate per unit is halved because the units double while the entropy of the deck does not change.
- *The pair register at every scale.* vol Pair(r) ≤ 2G² ≤ G³ holds for every G ≥ 2 (at G = 10^6 it reads 2·10^12 ≤ 10^18), hence at every scale, where G ≥ J^1024 ≥ 10^6144.

### Examples

The constant signals, which cover ∅; the symbol of one root, which covers it; the null pile, whose ramp is 0; the stretch of a pile on a × a.

### Dependencies

1.1 needs ActivationOfProjectedProducts 1.1; ActivationOfProjectedProducts 3.7; ActivationOfProjectedProducts 3.8; ActivationOfProjectedProducts 4.9; ActivationOfProjectedProducts 4.11; SimultaneousArithmeticRealizationPartII 3.6; PressureLawsAndTaggedPackets §1.6; SimultaneousFeasibilityOfPricesPartIII §4.13; and SimultaneousFeasibilityOfPricesPartIV 2.4. 1.2 needs SimultaneousArithmeticRealization 2.7; SimultaneousArithmeticRealization 2.8; SimultaneousArithmeticRealization 2.9; SimultaneousArithmeticRealization 3.13; SimultaneousArithmeticRealizationPartII 1.1; SimultaneousArithmeticRealizationPartII 1.2; SimultaneousArithmeticRealizationPartII 2.3; SimultaneousArithmeticRealizationPartII 2.5; SimultaneousArithmeticRealizationPartII 3.9; PressureLawsAndTaggedPackets §1.6; PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2; SimultaneousFeasibilityOfPrices 1.1; and SimultaneousFeasibilityOfPrices 1.5. Within 1.1, clause (d) alone uses SimultaneousFeasibilityOfPricesPartIV 2.4, and clause (e) alone SimultaneousFeasibilityOfPricesPartIII §4.13.

## Layer 2: receipts, grading, halving and bills

Receipts are entropy tests on piles; their awards are optimal scores over all lifts. A packet is graded into an image and a kernel, which divides a test cost up to the doubling defect; along a compatible pair of parts of receipts, a flat entry halves into entries of the two parts at a small fee. Products of receipts, bills built from piles, the invoices of a supplier and pads complete the bookkeeping.

### 2.3 Receipts, scores and awards

Let t be a theater, r a shard and R a roll (SimultaneousFeasibilityOfPrices §1.6(a)) with seeds θ ∈ Ω_R. A *receipt* q at (t, r, R) consists of a source shape src on g(r) and, for every seed θ, a destination shape dst_θ on g(r), an additive map beam_θ : Sig(src) → Sig(dst_θ) and a deck mist_θ on Label(dst_θ) of the kit's flow (the *noise*). An *entry* of q is a pile on src. rays_θ applies beam_θ at every repetition; ray_θ(x) = mist_θ + map(deck x, rays_θ); ask_θ(x) = ent(ray_θ(x))/E(r) ≥ 0; toll(x) = 𝔼_θ ask_θ(x) ≥ 0;

    score(x) = −ht(x) + L·e(x) − 2L·toll(x),   merit(x) = score(x) − dust^8·ramp(x) ≤ score(x).

For a lift u : r → s, lift_u(q) has the shapes adjusted to s, the same beams and the noises copy_u(mist_θ); replace(q, m) changes the noises to m. scores(q) is the set of merits of the entries of all lifts lift_u(q), over all shards s and lifts u : r → s; it contains the merit of the null pile. The *award* is award(q) = sSup scores(q): the least upper bound when scores(q) is bounded above (so under Rolling(t), by (d)), and 0 otherwise. An entry x of q is a *near-winner* if award(q) ≤ merit(x) + dust^64.

**Statement.**

(a) lift_v(lift_u q) = lift_(v∘u)(q); the lift along one(r) is q; lifts u, v that are the same give lift_u(q) = lift_v(q). If m_θ ≤ mist_θ for every θ, then merit_q(x) ≤ merit_(replace(q, m))(x), with equality when m = mist.

(b) For a deck y on Label(src) and an entry w of lift_u(q) with deck(w) ≤ copy_u(y): ask_θ(lift_u q, w) ≤ ent(mist_θ + map(y, rays_θ))/E(r). Hence merit_q(x) ≤ merit_(lift_u q)(copy_u x).

(c) If every entry of every lift of q has merit at most m, then award(q) ≤ m. For every δ > 0 some shard s, lift u : r → s and entry x of lift_u(q) have award(q) ≤ merit(x) + δ. For finitely many receipts q_λ at (t, r, R) and δ > 0 there are one shard s and one lift u : r → s with, for every λ, an entry x_λ of lift_u(q_λ) such that award(q_λ) ≤ merit(x_λ) + δ.

(d) Under Rolling(t): score(x) ≤ L·vol(src) − ht(x); merit(x) ≤ award(q) ≤ L·vol(src); award(lift_u q) ≤ award(q); m ≤ mist gives award(q) ≤ award(replace(q, m)); if vol(src) ≤ H², then score(x) ≤ merit(x) + dust^5 ≤ award(q) + dust^5; and some lift u and near-winner x of lift_u(q) have award(q) ≤ merit(x) + dust^64.

Route (T1).
- (a) Copies along one(r), along composites and along lifts that are the same (SimultaneousArithmeticRealizationPartII §2.3(c)). A smaller noise gives smaller asks: ≤ is preserved by adding a deck on the left and ent is monotone for ≤ (SimultaneousArithmeticRealizationPartII §1.1(b)); L ≥ 0.
- (b) ray_θ of w is ≤ copy_u(mist_θ) + map(copy_u y, rays_θ) = copy_u(mist_θ + map(y, rays_θ)), copies being additive, monotone and commuting with maps along additive maps (SimultaneousArithmeticRealizationPartII §2.3(c)); ent(copy_u z) = size(u)·ent(z) and E(s) = size(u)·E(r). For the merit take y = deck(x): e(copy x) = e(x), ht(copy x) ≤ ht(x), deck(copy x) ≤ copy_u(deck x) (SimultaneousArithmeticRealizationPartII §2.5(c)) and ramp(copy x) = ramp(x) (1.2(a)).
- (c) Mathlib `csSup_le` (scores(q) is nonempty) and `exists_lt_of_lt_csSup` at award(q) − δ, which in a conditionally complete linear order needs no bound above. Several receipts: choose (s_λ, u_λ, x_λ); a common lift gives u : r → s and lifts w_λ : s_λ → s with w_λ∘u_λ the same as u (SimultaneousArithmeticRealizationPartII §2.3(a)); then lift_u(q_λ) = lift_(w_λ)(lift_(u_λ) q_λ) by (a), and (b) gives merit(x_λ) ≤ merit(copy_(w_λ) x_λ).
- (d) Rolling gives e(x) ≤ vol(src); toll, ht and ramp are ≥ 0; so L·vol(src) bounds scores(q), lifts keeping the source volume, and Mathlib `le_csSup` applies. The lifts of lift_u(q) are lifts of q by (a). lift_u(replace(q, m)) = replace(lift_u q, copy_u m), and copies are monotone. dust^8·ramp(x) ≤ dust^8·10N·e(x) ≤ dust^8·10N·H² ≤ dust^5, as 10N ≤ n ≤ H (D1). The last clause is (c) at δ = dust^64 > 0, with award(lift_u q) ≤ award(q).

*Needs:* §1.2; SimultaneousArithmeticRealization 2.7; SimultaneousArithmeticRealization 2.8; SimultaneousArithmeticRealization 2.9; SimultaneousArithmeticRealizationPartII 1.1; SimultaneousArithmeticRealizationPartII 2.3; SimultaneousArithmeticRealizationPartII 2.5; SimultaneousFeasibilityOfPrices 1.1; SimultaneousFeasibilityOfPrices 1.5; SimultaneousFeasibilityOfPrices 1.6; PressureLawsAndTaggedPackets §1.7; PressureLawsAndTaggedPacketsPartIV §2.2; PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2; Mathlib `csSup_le`, `le_csSup`, `exists_lt_of_lt_csSup`, `Finset.expect`.

Locators: OAI26lib GT/Cash/Receipt.lean (Receipt, Receipt.Entry, ask, toll, score, merit, score_le, score_merit, lift, replace, merit_replace, ask_lift, merit_copy, lift_trans, lift_one, lift_same, scores, award, award_bound, play, award_upper, le_award, merit_award, score_award, award_lift, award_replace, play_all, Near, champion). OAI26TSF Definition 9.4 "Demands and optimal scores" (p. 228) is compared below.

*Status:* definitions; T1.

**Checks.**
- *A receipt with no noise.* If every mist_θ = 0, the null pile has e = ht = 0 and deck 0, so all its asks are ent(0)/E(r) = 0, its score and merit are 0, and award(q) ≥ 0.
- *The junk value does not occur.* The award would be Mathlib's junk value 0 only if the merits of the lifts of q were unbounded above, and even then the second clause of (c) would hold, an unbounded set of merits having members above −δ. It does not occur in any theater: every pile on a shape a has e ≤ vol(a), with no hypothesis on the theater (4.13(a), which this Check alone uses; 2.3 does not need 4.13), and ht, toll and ramp are ≥ 0 and lifts keep the source volume, so every merit of every lift of q is at most L·vol(src). (a)–(c) use no bound above; (d) keeps Rolling(t) as its hypothesis, as the library states it, and its route uses only the cap e ≤ vol that Rolling(t) contains.
- *Score and merit sandwich the award.* Under Rolling(t) and for vol(src) ≤ H², the ramp term costs at most dust^5, so by (d) every near-winner x of q has award(q) − dust^64 ≤ merit(x) ≤ score(x) ≤ award(q) + dust^5: its score is the award up to dust^5.

### 2.4 Stains and the grading of a packet

Let k be a kit of costs C over (S, K), K a number field (PressureLawsAndTaggedPacketsPartIV §2.2), D, A, B abelian groups and x a packet of the kit's flow on D with station st(x). solo_d(a, f, φ) is the solo price of a signal f on a station d at a face φ of a chart a (ActivationOfProjectedProductsPartII §1.1). For f : D → A, a packet y on D′ and g : D′ → A, *Stain*(x, f; y, g) holds if for every finite ι, chart a of S on ι, type B′, map h : A → B′ and face φ, solo_(st y)(a, h∘g∘sig_y, φ) ≤ solo_(st x)(a, h∘f∘sig_x, φ). From the definition, Stain(x, id; y, id) and Stain(y, g; z, id) give Stain(x, g; z, id) (apply the first at h∘g). rate_x(ψ) = cap(residual reel of st(x) at ψ) − cap(st(x)), cap being the kit's credit (PressureLawsAndTaggedPacketsPartIV §2.2).

**Statement.** Let f : D → A be additive.

(a) *Image.* Some packet y on A has Stain(x, f; y, id), deck y ≤ map(deck x, f), ent(deck y) = ent(map(deck x, f)) and ht(y) ≤ ht(x).

(b) *Kernel.* If k has traffic, some packet y on D has Stain(x, id; y, id), deck y ≤ deck x, ent(deck y) = ent(deck x) − ent(map(deck x, f)), ent(map(deck y, f)) = 0 and ht(y) + rate_x(f∘sig_x) ≤ ht(x).

(c) *Repeated image.* For every ε > 0 some shard b and packet y on (b → A) have Stain(x, f; y, coordinate β) for every β ∈ b, deck y ≤ block(map(deck x, f), b), ent(deck y) = #b·ent(map(deck x, f)) and ht(y) ≤ #b·(rate_x(f∘sig_x) + ε).

(d) *Cuts.* For additive f : D → A, g : D → B and a real ε, a *cut* of x is a shard b, packets left on (b → A) and right on B, and a deck κ on D with κ ≤ deck x, ent(map(κ, f)) = 0, deck left ≤ block(map(deck x, f), b), deck right ≤ map(κ, g), ent(deck x) = ent(deck left)/#b + ent(deck right), ht(left)/#b + ht(right) ≤ ht(x) + ε, Stain(x, f; left, coordinate β) for every β ∈ b and Stain(x, g; right, id). If k has traffic, (f, g) : D → A × B is injective and ε > 0, a cut exists.

Route.
- (a)–(c), T2. The library takes the flight of the ready reel of st(x) along the range of f∘sig_x (a), the residual reel at f∘sig_x with the traffic's kernel law (b), and the factory of #b copies with its output reel (c): these are the image, kernel and block of the grading of a kit (PressureLawsAndTaggedPacketsPartIV §2.3(a), route). The stains come from the cold-price comparisons for the flight and for the factory output (SimultaneousArithmeticRealizationPartII §2.4(c)) and for the residual reel (the price of the residual of a stock at a good configuration is at most the stock's, at every flavour: DT/Flight.lean, Reel.Stock.residual_price); ent and ht are read off the laws of the desk of a ready reel (PressureLawsAndTaggedPacketsPartIV §2.2, API).
- (d), T1 given (a)–(c). Let κ be the deck of the packet of (b); right is (a) applied to that packet at g; left is (c) at f. ent(map(κ, g)) = ent(κ): ≤ by PressureLawsAndTaggedPacketsPartV §1.2(b); ≥ since ent(κ) = ent(map(κ, (f, g))) ≤ ent(map(κ, f)) + ent(map(κ, g)), the map (f, g) being injective and entropy subadditive on pairs (PressureLawsAndTaggedPacketsPartV §1.2(b)). So ent(left)/#b + ent(right) = ent(map(deck x, f)) + ent(deck x) − ent(map(deck x, f)). Cost: ht(left)/#b + ht(right) ≤ rate_x(f∘sig_x) + ε + ht(kernel packet) ≤ ht(x) + ε. The stain of right composes the two stains at h∘g.

The image and kernel are the two children of the manuscript's grading rule ("Splitting an input into image and kernel", OAI26TSF p. 230); the statements are the collection's own.

*Needs:* PressureLawsAndTaggedPackets §1.7; PressureLawsAndTaggedPacketsPartIV §§2.2 and 2.3; PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2; ActivationOfProjectedProductsPartII 1.1; SimultaneousArithmeticRealization 2.8; SimultaneousArithmeticRealizationPartII 1.1; SimultaneousArithmeticRealizationPartII 1.2; SimultaneousArithmeticRealizationPartII 2.4.

Locators: OAI26lib GT/Ord/Grade.lean (Stain, retap, residue, imprint, Cut, cut); DT/Flight.lean (Reel.Stock.residual_price).

*Status:* definitions; (a)–(c) T2; (d) T1 given (a)–(c).

**Checks.**
- *f = 0.* map(deck x, 0) = 0, so (a) gives a packet with entropy 0, (b), when k has traffic, a kernel packet with the entropy of x, and in (d) at f = 0 the left packet carries entropy 0 while right carries all of ent(deck x).
- *Injectivity is needed for a cut.* For f = g = 0 on a nonzero D, the pair (f, g) is not injective. A cut would have deck left ≤ block(map(deck x, 0), b) = 0 and deck right ≤ map(κ, 0) = 0, so both have entropy 0, and the identity of (d) would force ent(deck x) = 0: a packet of positive entropy has no cut for this pair.

### 2.5 Dividing a test cost

Let F be a flow satisfying the flow laws (PressureLawsAndTaggedPackets §§1.7 and 1.8), and D, A, B abelian groups.

**Statement.**

(a) For a deck x on D, additive f : D → A and g : D → B, and a deck z on A × B with ent(map(x, g)) = 0: ent(map(map(x, f), inl) + z) ≤ ent(map(x, (f, g)) + z).

(b) For decks x, κ on D with Full(x), κ ≤ x and ent(map(κ, g)) = 0, and decks a on A and b on B: ent(a + map(κ, f)) + ent(b + map(x, g)) ≤ ent(prod(a, b) + map(x, (f, g))) + δ(x).

(c) For a cut of a packet x (2.4(d)), additive p : A → A′ and q : B → B′, and decks a on A′ and b on B′: ent(a + map(map(deck x, f), p)) + ent(b + map(deck right, q)) ≤ ent(prod(b, a) + map(deck x, (q∘g, p∘f))) + δ(deck x).

Route (T1).
- (a) Let w = map(x, ((f, g), g)) + map(z, inl) on (A × B) × B. Subadditivity over the two coordinates (PressureLawsAndTaggedPacketsPartV §1.2(b)) gives ent(w) ≤ ent(map(x, (f, g)) + z) + ent(map(x, g) + 0), whose last term is ent(map(x, g)) = 0 (the map of a deck by 0 is 0, PressureLawsAndTaggedPacketsPartV §1.1(c)). With c((p₁, p₂), β) = (p₁, p₂ − β), c∘((f, g), g) = inl∘f and c∘inl = id, so map(w, c) = map(map(x, f), inl) + z, and ent(map(w, c)) ≤ ent(w).
- (b) z = map(b, inr) + map(x, (f, g)) has map(z, pr₂) = b + map(x, g). The triangular law (PressureLawsAndTaggedPacketsPartV §1.2(d)) for a + map(κ, f) and z bounds the left side by ent(map(map(κ, f), inl) + map(a, inl) + z); (a) for κ replaces map(map(κ, f), inl) by map(κ, (f, g)); κ ≤ x and the monotonicity of the preorder (SimultaneousArithmeticRealizationPartII §1.1(b)) replace κ by x; data processing for the full deck x (PressureLawsAndTaggedPacketsPartV §1.2(c), last clause, with y = x, φ = (f, g) and the deck prod(a, b) = map(a, inl) + map(b, inr)) bounds ent(prod(a, b) + map(x, (f, g)) + map(x, (f, g))) by ent(prod(a, b) + map(x, (f, g))) + ent(x + x) − ent(x).
- (c) deck right ≤ map(κ, g) bounds the second term by ent(b + map(κ, q∘g)); then (b) with x = deck x (full, SimultaneousArithmeticRealizationPartII §1.1(c)), the maps q∘g and p∘f and the decks b, a; and ent(map(κ, p∘f)) ≤ ent(map(κ, f)) = 0.

The statements are the collection's own: (b) bounds the sum of two test entropies of a full deck along a pair of additive maps, the first taken on a sub-deck that the second map sends to entropy 0, by the joint test entropy plus the doubling defect; no injectivity is assumed, which enters in 2.4(d). The Shannon counterpart of the data processing used is the second statement of the section on entropy inequalities for products of independent labels in groups that PressureLawsAndTaggedPacketsPartV adds at the end of EntropyAndSourceCoding Layer 1, compared only; the nearest statement of the family is the fusion bound of PressureLawsAndTaggedPacketsPartV §1.2(f), with loss 3w·δ(x).

*Needs:* §2.4; PressureLawsAndTaggedPackets §§1.7 and 1.8; PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2; SimultaneousArithmeticRealizationPartII 1.1.

Locators: OAI26lib GT/Ord/Cut.lean (deck_discard, deck_divide, Cut.divide).

*Status:* T1; (c) T1 given 2.4(d).

**Checks.**
- *g = 0.* Then ent(map(κ, g)) = 0 for every κ ≤ x; take κ = x. (b) reads ent(a + map(x, f)) + ent(b) ≤ ent(prod(a, b) + map(x, (f, 0))) + δ(x). Here prod(a, b) + map(x, (f, 0)) = prod(a + map(x, f), b), whose entropy is ent(a + map(x, f)) + ent(b) (PressureLawsAndTaggedPacketsPartV §1.2(b)): the inequality holds with slack δ(x) ≥ 0.
- *The defect is the price of a sub-deck.* At a = 0, b = 0 and f = g = id with κ = 0 (0 ≤ x under the flow laws, SimultaneousArithmeticRealizationPartII §1.1(b), and map(0, g) = 0 has entropy 0), (b) reads ent(0) + ent(x) ≤ ent(x) + δ(x), true since δ(x) ≥ 0 (PressureLawsAndTaggedPacketsPartV §1.2(f)).

### 2.6 Parts of receipts, compatible pairs, halving and splitting

For receipts q, a at (t, r, R), a *part* f : q → a of receipts is given by additive maps src_f : Label(src_q) → Label(src_a) and dst_(f,θ) : Label(dst_(q,θ)) → Label(dst_(a,θ)) such that every slot z of src_a has a slot z′ of src_q of the same colour with the coordinate z of src_f(v) at every row label equal to the coordinate z′ of v there, and rays_(a,θ)∘src_f = dst_(f,θ)∘rays_(q,θ) (the *square law*). Parts f : q → a and g : q → b of receipts are *compatible* if (src_f, src_g) is injective and prod(mist_(b,θ), mist_(a,θ)) = map(mist_(q,θ), (dst_(g,θ), dst_(f,θ))) for every θ. For an entry x of q, a *halving* of x into (a, b) with slack η is a lift u : r → s, an entry y of lift_u(a) and an entry z of b with e(y) + e(z) = e(x), ht(y) + ht(z) ≤ ht(x) + η and ask_θ(lift_u a, y) + ask_θ(b, z) ≤ ask_θ(q, x) + δ(deck x)/E(r) for every θ. A pile x on a shape a is *flat* if δ(deck x)/E(r) ≤ dust^4 + vol(a)/G^100.

**Statement.** Let f : q → a and g : q → b be parts of receipts and x an entry of q.

(a) If a packet y on D and γ : D → Label(src_a) have Stain(x, src_f; y, γ), then y carries the tone of src_a through γ: solo_(st y)(frame, coordinate (i, z) of γ∘sig_y, φ) = 0 whenever φ(dir σ) ≤ 0 on site(i, colour z). If src_f is injective, x mapped by src_f is an entry f(x) of a with the same e and ht.

(b) If f, g are compatible and Rolling(t), then for every η > 0 x has a halving into (a, b) with slack η.

(c) A halving with slack η has toll(lift_u a, y) + toll(b, z) ≤ toll(q, x) + δ(deck x)/E(r) and score_q(x) ≤ score_(lift_u a)(y) + score_b(z) + η + 2L·δ(deck x)/E(r).

(d) *Split.* If f, g are compatible, Rolling(t), x is flat and vol(src_a), vol(src_b) ≤ H², then score_q(x) + dust^64 ≤ award(a) + award(b) + fee(vol src_q)/G.

(e) *Leaf.* If Rolling(t), vol(src_a) ≤ H², mist_(a,θ) = map(mist_(q,θ), dst_(f,θ)) for every θ and src_f is injective, then ask_θ(a, f(x)) ≤ ask_θ(q, x) for every θ and score_q(x) + dust^64 ≤ award(a) + fee(vol src_q)/G.

Route (T1).
- (a) The stain at h = coordinate (i, z) bounds the solo price by that of the coordinate (i, z′) of sig_x, which is 0 by the tone of x (SimultaneousArithmeticRealization §3.13(b)): the tone says that each coordinate has the type of its site on the station of the desk, and a type is the vanishing of the solo price at every face nonpositive on that site (ActivationOfProjectedProductsPartII §1.2); solo prices are ≥ 0 (ActivationOfProjectedProductsPartII §1.1(b)). So the conclusion is the type of the site, unfolded.
- (b) A cut of the packet of x for (src_f, src_g) with ε = η·Z(r) (2.4(d); Rolling(t) gives traffic); u = repeat(r, b); y = left glued along u and z = right, with their tones by (a). e(y) = ent(deck left)/(#b·E(r)) and e(z) = ent(deck right)/E(r), which add to e(x); ht(y) + ht(z) = (ht(left)/#b + ht(right))/Z(r) ≤ ht(x) + η. Asks: deck y ≤ copy_u(map(deck x, src_f)), so 2.3(b) bounds ask_θ(lift_u a, y) by ent(mist_(a,θ) + map(map(deck x, src_f), rays_(a,θ)))/E(r); 2.5(c) with p = rays_(a,θ) and q = rays_(b,θ) bounds the sum of the two entropies by ent(prod(mist_(b,θ), mist_(a,θ)) + map(deck x, (rays_(b,θ)∘src_g, rays_(a,θ)∘src_f))) + δ(deck x); compatibility and the square law make the first term ent(map(ray_(q,θ)(x), (dst_(g,θ), dst_(f,θ)))) ≤ ent(ray_(q,θ)(x)).
- (c) Average the asks over θ; L ≥ 0.
- (d) (b) at η = dust^5 and (c); score(y) ≤ award(lift_u a) + dust^5 ≤ award(a) + dust^5 and score(z) ≤ award(b) + dust^5 (2.3(d)). It remains, for v = vol(src_q) ≥ 0, that 3·dust^5 + dust^64 + 2L·(dust^4 + v/G^100) ≤ dust/G + v/G^65. The terms in v: 2L ≤ G^35 (S2). The others, multiplied by G·H: 3G/H^4 + G/H^63 + 2LG/H³ ≤ 3/H³ + 1/H^62 + 2/H ≤ 1, as L ≤ G ≤ H and H ≥ 10^6 (S1).
- (e) The noise identity and the square law give ray_(a,θ)(f(x)) = map(ray_(q,θ)(x), dst_(f,θ)), whose entropy is at most that of ray_(q,θ)(x) (PressureLawsAndTaggedPacketsPartV §1.2(d)); so score_q(x) ≤ score_a(f(x)) ≤ award(a) + dust^5 (2.3(d)), and dust^5 + dust^64 ≤ dust/G ≤ fee(v)/G, since G·H·(dust^5 + dust^64) ≤ 2/H³ ≤ 1.

*Needs:* §§2.3, 2.4 and 2.5; SimultaneousArithmeticRealization 2.8; SimultaneousArithmeticRealization 2.9; SimultaneousArithmeticRealization 3.13; SimultaneousArithmeticRealizationPartII 1.1; SimultaneousArithmeticRealizationPartII 2.3; SimultaneousArithmeticRealizationPartII 2.4; SimultaneousArithmeticRealizationPartII 2.5; SimultaneousFeasibilityOfPrices 1.1; SimultaneousFeasibilityOfPrices 1.5; PressureLawsAndTaggedPacketsPartIV §2.2; PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2; ActivationOfProjectedProductsPartII 1.1; ActivationOfProjectedProductsPartII 1.2.

Locators: OAI26lib GT/Cash/Part.lean (Receipt.Part, Receipt.Compatible, Receipt.Part.tone, Receipt.Halving, Receipt.Construct.halve, Receipt.Compatible.halve, Receipt.Halving.tolls, Receipt.Halving.score, Pile.Flat, Receipt.Compatible.split, Receipt.Part.one, Receipt.Part.ask_one, Receipt.Part.leaf).

*Status:* definitions; T1, (b) given 2.4(a)–(c).

**Checks.**
- *The identity part.* For a = q, src_f and every dst_(f,θ) the identity, the square law holds and src_f is injective; under Rolling(t), the leaf (e) gives score_q(x) + dust^64 ≤ award(q) + fee(vol src_q)/G for every x with vol(src_q) ≤ H², in agreement with 2.3(d) (score ≤ award + dust^5) since dust^5 + dust^64 ≤ dust/G.
- *The fee arithmetic for every H ≥ 10^6.* The bound of (d) needs 3/H³ + 1/H^62 + 2/H ≤ 1. The left side decreases in H and at H = 10^6 is 2·10^(−6) + 3·10^(−18) + 10^(−372), about 2·10^(−6); so the bound holds for every H ≥ 10^6, hence at every scale, where H ≥ G^64.

### 2.7 Products of receipts, bills, suppliers, invoices and pads

**(a) Products.** For finitely many receipts q_λ (λ ∈ Λ) at (t, r, R), pi(q) has src = Π_λ src_λ, dst_θ = Π_λ dst_(λ,θ), beam_θ coordinatewise and mist_θ = Σ_λ map(mist_(λ,θ), plant_λ), plant_λ being the inclusion of the λ-th factor. Prove: vol src(pi q) = Σ_λ vol src_λ; lift_u(pi q) = pi(lift_u q_λ); the projection is a part of receipts spot_λ : pi(q) → q_λ with mist_(λ,θ) = map(mist_θ(pi q), dst_(spot,θ)), injective on sources when Λ has at most one element; and for every predicate P on Λ, the restrictions to P and to not-P are compatible parts of receipts pi(q) → pi(q|P), pi(q|¬P).

**(b) Bills.** A *bill* b at (t, r, R) consists of a source shape, a finite type I, for each j ∈ I a shape fog_j and a pile pile_j on it, and for each seed θ a shape dst_θ and test_θ ∈ Hom(src × Π_j fog_j, dst_θ) (SimultaneousFeasibilityOfPrices §1.1(a)). haze(b) = Π_j deck(pile_j), carried to Label(Π_j fog_j) (SimultaneousArithmeticRealizationPartII §1.2(c)); receipt(b) has src, dst_θ, beam_θ = test_θ on the first factor and mist_θ = map(haze, spray_θ), where spray_θ applies test_θ on the second factor at every repetition. Prove: map(prod(deck x, haze), eat_θ) = ray_θ(x), eat_θ applying test_θ at every repetition; haze = Σ_j map(deck pile_j, plant_j) = mk(the family context of the piles' desks, 0, sign), sign being the transposed signal ω ↦ (sig_(pile_j)(ω_j))_j (SimultaneousArithmeticRealizationPartII §2.4(a)); ent(haze)/E(r) = Σ_j e(pile_j). lift_u(b) copies the piles; haze(lift_u b) and copy_u(haze b) are each ≤ the other, and so are the noises of receipt(lift_u b) and lift_u(receipt b); under Rolling(t), award(receipt(lift_u b)) ≤ award(lift_u(receipt b)), and the near-winners of lift_u(receipt b) are near-winners of receipt(lift_u b).

**(c) Suppliers and invoices.** For a catalog C of shapes at r (SimultaneousFeasibilityOfPrices §1.1(e)), a *supplier* m gives a pile m(k) on shape(k) for every key k. For a coupon d of C and R (SimultaneousFeasibilityOfPrices §1.6(b)), bill(m, d) has src = src(d), one fog for each slot j of the noise bundle of d with the pile m(k_j), dst = dst(d) and test_θ = test_θ(d)∘(id × coords⁻¹), coords being the bundle's isomorphism of fog(d) with Π_j shape(k_j) (SimultaneousFeasibilityOfPrices §1.4(b)); invoice(m, d) = receipt(bill(m, d)). Prove: for finitely many coupons, invoice(m, Π_λ d_λ) = pi(invoice(m, d_λ)).

**(d) Pads.** padded(m, α) = invoice(m, pad(α)) (SimultaneousFeasibilityOfPrices §1.6(b)). Prove: beam_θ is the identity or 0 as the roll's bit at θ is 1 or 0, and mist_θ = 0; for every lift u and every entry x of lift_u(padded(m, α)), 2·toll(x) = e(x); and award(padded(m, α)) ≤ 0.

Route (T1).
- (a) Coordinatewise; volumes of indexed products add (SimultaneousFeasibilityOfPrices §1.1(a)); copies commute with finite sums and with maps along additive maps (SimultaneousArithmeticRealizationPartII §2.3(c)); the projection to the λ-th factor composed with plant_μ is the identity for μ = λ and 0 otherwise, and a map by 0 gives 0; the sum over Λ splits over P and ¬P.
- (b) Hom maps are additive; Π of decks is Σ of their plants (SimultaneousArithmeticRealizationPartII §1.2(c)); the deck of the family of the piles' desks at the coordinatewise signal is the Π of their decks (SimultaneousArithmeticRealizationPartII §2.4(a), the family identity; the joint packet of its §2.4(b), on the merged desk, has this only up to ≤ both ways); ent of Π is Σ ent and the transposition is injective (SimultaneousArithmeticRealizationPartII §1.2(c); PressureLawsAndTaggedPacketsPartV §1.2(b)). Lifts: copies are additive, and deck(copy pile) and copy(deck pile) are each ≤ the other (SimultaneousArithmeticRealizationPartII §2.5(c)); awards by 2.3(d) and near-winners by 2.3(a).
- (c) The sum over the slots of Π_λ d_λ is a double sum (Mathlib `Fintype.sum_sigma`); compare the plants factor by factor.
- (d) The fog of a pad is empty, so the bill has no piles, the haze is 0 and mist_θ = 0 (copies of 0 are 0); ask_θ(x) is e(x) or ent(0)/E(r) = 0 by the bit; the fair bit gives 2·𝔼_θ F(bit θ) = F(0) + F(1) = e(x) (SimultaneousFeasibilityOfPrices §1.6(a)); so score(x) = −ht(x) ≤ 0, merit ≤ score, and 2.3(c) gives award ≤ 0.

*Needs:* §§2.3 and 2.6; SimultaneousArithmeticRealization 2.9; SimultaneousArithmeticRealizationPartII 1.2; SimultaneousArithmeticRealizationPartII 2.3; SimultaneousArithmeticRealizationPartII 2.4; SimultaneousArithmeticRealizationPartII 2.5; SimultaneousFeasibilityOfPrices 1.1; SimultaneousFeasibilityOfPrices 1.4; SimultaneousFeasibilityOfPrices 1.6; PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2; Mathlib `Fintype.sum_sigma`.

Locators: OAI26lib GT/Cash/Pi.lean (Receipt.plant, Receipt.pi, Receipt.pi_vol, Receipt.pi_mist, Receipt.pi_lift, Receipt.spot, Receipt.spot_noise, Receipt.spot_inj, Receipt.subpart, Receipt.compatible); GT/Cash/Bill.lean (Bill, Bill.haze, Bill.receipt, Bill.eat_deck, Bill.haze_sum, Bill.sign, Bill.haze_stack, Bill.haze_entropy, Bill.lift, Bill.haze_lift, Bill.mist_lift, Bill.award_lift, Bill.near_lift); GT/Cash/Invoice.lean (Supplier, Supplier.bill, Supplier.invoice, Supplier.invoice_pi); GT/Cash/Pad.lean (Supplier.padded, Supplier.pad_beam, Supplier.pad_mist, Supplier.pad_toll, Supplier.pad_award). The pad is the counterpart of OAI26TSF Example 9.5 "A test with optimal score zero" (p. 228).

*Status:* definitions; T1.

**Checks.**
- *A product of one receipt.* For Λ a point, pi(q) is q up to the isomorphism of a one-factor product, vol src(pi q) = vol src, and spot is injective on sources, as (a) says for #Λ ≤ 1. For Λ empty, pi(q) has the empty source of volume 0.
- *The pad needs a fair roll.* On the roll {0, 1, 2} whose bit is 1 only at 0 (not fair, SimultaneousFeasibilityOfPrices Conventions), an entry of a pad would have toll = e(x)/3 and score = −ht(x) + L·e(x)/3, which is positive for a pile with ht = 0 and e > 0: the bound award ≤ 0 of (d) uses fairness.

### Examples

The receipt with zero noises, whose award is at least 0; the identity part of a receipt; the product of the empty family; the pad of a shape, whose award is at most 0.

### Dependencies

2.3 needs 1.2; SimultaneousArithmeticRealization 2.7; SimultaneousArithmeticRealization 2.8; SimultaneousArithmeticRealization 2.9; SimultaneousArithmeticRealizationPartII 1.1; SimultaneousArithmeticRealizationPartII 2.3; SimultaneousArithmeticRealizationPartII 2.5; SimultaneousFeasibilityOfPrices 1.1; SimultaneousFeasibilityOfPrices 1.5; SimultaneousFeasibilityOfPrices 1.6; PressureLawsAndTaggedPackets §1.7; PressureLawsAndTaggedPacketsPartIV §2.2; and PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2. 2.4 needs PressureLawsAndTaggedPackets §1.7; PressureLawsAndTaggedPacketsPartIV §§2.2 and 2.3; PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2; ActivationOfProjectedProductsPartII 1.1; SimultaneousArithmeticRealization 2.8; SimultaneousArithmeticRealizationPartII 1.1; SimultaneousArithmeticRealizationPartII 1.2; and SimultaneousArithmeticRealizationPartII 2.4. 2.5 needs 2.4; PressureLawsAndTaggedPackets §§1.7 and 1.8; PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2; and SimultaneousArithmeticRealizationPartII 1.1. 2.6 needs 2.3, 2.4 and 2.5; SimultaneousArithmeticRealization 2.8; SimultaneousArithmeticRealization 2.9; SimultaneousArithmeticRealization 3.13; SimultaneousArithmeticRealizationPartII 1.1; SimultaneousArithmeticRealizationPartII 2.3; SimultaneousArithmeticRealizationPartII 2.4; SimultaneousArithmeticRealizationPartII 2.5; SimultaneousFeasibilityOfPrices 1.1; SimultaneousFeasibilityOfPrices 1.5; PressureLawsAndTaggedPacketsPartIV §2.2; PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2; ActivationOfProjectedProductsPartII 1.1; and ActivationOfProjectedProductsPartII 1.2. 2.7 needs 2.3 and 2.6; SimultaneousArithmeticRealization 2.9; SimultaneousArithmeticRealizationPartII 1.2; SimultaneousArithmeticRealizationPartII 2.3; SimultaneousArithmeticRealizationPartII 2.4; SimultaneousArithmeticRealizationPartII 2.5; SimultaneousFeasibilityOfPrices 1.1; SimultaneousFeasibilityOfPrices 1.4; SimultaneousFeasibilityOfPrices 1.6; and PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2.

## Layer 3: tensorization, competition, ledger and plays

The award of a product of receipts of a series is bounded by the sum of the awards of the factors, by binary splitting along a balanced tree whose combinatorics is stated in general in 3.8(f). Entries of an item compete by a loss; top entries exist on some shard and protect their rate. A supplier whose bills stay in scope serves a series, which gives the ledger; mask supplies give plays on a common shard.

### 3.8 Tensorization of optimal scores

Let t be a theater, r a shard and R a roll. A class P of receipts at (t, r, R) is a *series* if (basic) P(a) implies vol(src_a) ≤ H, and (flat) for every finite Λ with #Λ ≤ H, every family (q_λ) in P and every lift u : r → s, every near-winner of pi(lift_u q_λ) is flat (2.6).

**Statement.** Let P be a series, Rolling(t), and q_λ (λ ∈ Λ finite) receipts in P with #Λ ≤ H.

(a) vol src(pi q) ≤ H², and some lift u and near-winner x of pi(lift_u q_λ) have award(pi q) ≤ merit(x) + dust^64.

(b) *Binary split.* For every predicate π on Λ, award(pi q) ≤ award(pi(q|π)) + award(pi(q|¬π)) + fee(vol src(pi q))/G.

(c) If Λ has at most one element and λ ∈ Λ, then award(pi q) ≤ award(q_λ) + fee(vol src(pi q))/G; if Λ is empty, award(pi q) ≤ 0. For every nonempty finite family of receipts (no other hypothesis), fee(Σ_λ vol src_λ)/G ≤ Σ_λ fee(vol src_λ)/G.

(d) If #Λ ≤ 2^d (d ∈ ℕ), then award(pi q) ≤ Σ_λ (award(q_λ) + (d + 1)·fee(vol src_λ)/G); and #Λ ≤ 2^(J^5).

(e) *Tensorization.* For every entry x of pi(q): score_(pi q)(x) ≤ Σ_λ (award(q_λ) + fee(vol src_λ)).

(f) *Dyadic splitting.* Let Λ be a set, F a real function on the finite subsets of Λ and a, c : Λ → ℝ, with F(∅) ≤ 0, F({λ}) ≤ a_λ + c_λ for every λ ∈ Λ, and F(S) ≤ F(T) + F(S \ T) + Σ_(λ∈S) c_λ for every nonempty finite S ⊆ Λ and every T ⊆ S. Then F(S) ≤ Σ_(λ∈S) (a_λ + (d + 1)·c_λ) for every d ∈ ℕ and every finite S ⊆ Λ with #S ≤ 2^d. No sign condition is put on a or c. (d) does not apply (f): it runs the same induction on the families of receipts themselves (route of (d)).

Route (T1).
- (a) Σ_λ vol src_λ ≤ #Λ·H ≤ H² (basic); 2.3(d) for pi(q), with lift_u(pi q) = pi(lift_u q_λ) (2.7(a)).
- (b) The near-winner x of (a) is flat (flat); award(pi q) ≤ merit(x) + dust^64 ≤ score(x) + dust^64; 2.6(d) for the compatible restrictions (2.7(a)), whose sources have volume at most H² by (a) for the two subfamilies; the award of a restricted lifted product is award(lift_u(pi(q|π))) ≤ award(pi(q|π)) (2.3(d)); lifts keep the fee.
- (c) One element: for the near-winner x of (a), award(pi q) ≤ score(x) + dust^64; then 2.6(e) for spot_λ from pi(lift_u q) to lift_u q_λ at x (its noise identity and injectivity are 2.7(a)), with vol ≤ H ≤ H²; and award(lift_u q_λ) ≤ award(q_λ) (2.3(d)). Empty: award ≤ L·vol src = 0 (2.3(d)). Fees: dust + Σ_λ v_λ/G^64 ≤ #Λ·dust + Σ_λ v_λ/G^64 when #Λ ≥ 1.
- (f) Induction on d. For d = 0, S is empty or a singleton. For d + 1 and S nonempty, choose T ⊆ S with #T = min(2^d, #S) (Mathlib `Finset.exists_subset_card_eq`); then #(S \ T) ≤ 2^d (it is #S − 2^d ≤ 2^d when #T = 2^d, and 0 when T = S); the split hypothesis and the hypothesis of induction for T and S \ T give Σ_(λ∈S) (a_λ + (d + 1)·c_λ) + Σ_(λ∈S) c_λ = Σ_(λ∈S) (a_λ + (d + 2)·c_λ). The case T = S uses F(∅) ≤ 0.
- (d) Induction on d, for all finite families in P with at most H members at once. For d = 0, Λ has at most one element and (c) gives the bound (for one element vol src(pi q) = vol src_λ). For d + 1 and Λ nonempty, take π true on min(2^d, #Λ) elements (Mathlib `Finset.exists_subset_card_eq`), so that each of q|π and q|¬π has at most 2^d members; (b) bounds award(pi q) by award(pi(q|π)) + award(pi(q|¬π)) + fee(vol src(pi q))/G; the hypothesis of induction applies to the subfamilies q|π and q|¬π themselves, each indexed by its own subtype of Λ (when π holds everywhere, q|¬π is empty and (c) gives award ≤ 0); the two sums over the subtypes add to the sum over Λ (Mathlib `Fintype.sum_subtype_add_sum_subtype`); and the fee bound of (c), with vol src(pi q) = Σ_λ vol src_λ (2.7(a)), gives one more fee(vol src_λ)/G per member, (d + 2) in all. This is the induction of (f), run on the families themselves: (f) applied to F(S) = award(pi(q|S)) would need moreover that the award of a product is unchanged when its index set is replaced by an equivalent one, since (b) for q|S and "in T" bounds the award of a product indexed by the elements of S that lie in T, not by T. Last: #Λ ≤ H (S2).
- (e) Λ empty: score(x) ≤ L·vol src − ht(x) = −ht(x) ≤ 0 (2.3(d)). Otherwise score(x) ≤ award(pi q) + dust^5 (2.3(d), with (a)) ≤ Σ_λ (award(q_λ) + (J^5 + 1)·fee(v_λ)/G) + #Λ·dust^5 by (d) at d = J^5. For v ≥ 0, J^5 + 1 ≤ 2J^5 ≤ G/2 (S1) gives (J^5 + 1)·fee(v)/G + dust^5 ≤ dust/2 + v/(2G^64) + dust^5 ≤ fee(v), as dust^5 ≤ dust/2 (S3).

(e) is a tensorization statement: it bounds the score of a product receipt at every entry by the sum of the optimal scores of the factors, up to the fees and under the flatness hypothesis of a series; the functional is the score of a receipt of a kit's decks, and the route is binary splitting of flat near-winners. It is the collection's own, in the source's form. The nearest statement of the library of roadmaps is ChannelCoding §1.4, the capacity of the n-fold memoryless product of a channel being n times its capacity; it is a comparison only. Mathlib's `Finset.le_sum_of_subadditive` is, through F(S) = f(Σ_(i∈S) g_i), the case c = 0 of (f), where the depth plays no role.

*Needs:* §§2.3, 2.6 and 2.7; SimultaneousArithmeticRealization 2.8; SimultaneousArithmeticRealization 2.9; SimultaneousArithmeticRealizationPartII 2.3; SimultaneousArithmeticRealizationPartII 2.5; SimultaneousFeasibilityOfPrices 1.1; SimultaneousFeasibilityOfPrices 1.5; SimultaneousFeasibilityOfPrices 1.6; Mathlib `Finset.exists_subset_card_eq`, `Fintype.sum_subtype_add_sum_subtype`.

Locators: OAI26lib GT/Cash/Tensor.lean (Receipt.Series, Receipt.Series.small_lot, Receipt.champion_pi, Receipt.Series.binary, Receipt.Series.single, Receipt.lot_fee, Receipt.void, Receipt.Series.depth, Receipt.len_depth, Receipt.Series.tensor); (f) is written here and abstracts the induction of Receipt.Series.depth. OAI26TSF Theorem 9.6 "Tensorization of optimal scores" (p. 228), joint bound, is compared below.

*Status:* definitions; T1.

**Checks.**
- *The fee bound needs a nonempty family.* For the empty family, fee(0)/G = dust/G > 0, while the empty sum is 0: the last clause of (c) is false without "nonempty", and the route of (d) uses it only for nonempty S.
- *The depth factor is needed.* Take Λ = {1, 2}, a = 0, c = 1 and F(∅) = 0, F({1}) = F({2}) = 1, F({1, 2}) = 4. The hypotheses of (f) hold: for S = {1, 2} the split gives 4 ≤ 1 + 1 + 2 at T = {1}, 4 ≤ 4 + 0 + 2 at T = S and 4 ≤ 0 + 4 + 2 at T = ∅; for a singleton S, 1 ≤ 1 + 0 + 1. Then (f) at d = 1 gives F({1, 2}) ≤ Σ(a + 2c) = 4, attained, while the bound Σ(a + c) = 2 of depth factor 1 fails.
- *The costs are forced to be nonnegative.* The split hypothesis of (f) at S = {λ} and T = ∅ reads F({λ}) ≤ F(∅) + F({λ}) + c_λ, that is c_λ ≥ −F(∅) ≥ 0. So, although no sign is assumed, the bound of (f) grows with d, and its case at the least d with #S ≤ 2^d gives the others. Read with c_λ < 0, the conclusion would improve without end as d grows; the hypotheses exclude that reading.
- *Agreement with Mathlib.* For f : M → ℝ on an additive commutative monoid with f(0) ≤ 0 and f(m + m′) ≤ f(m) + f(m′), and g : Λ → M, the set function F(S) = f(Σ_(i∈S) g_i) satisfies the hypotheses of (f) with a_λ = f(g_λ) and c = 0, and (f) gives f(Σ_(i∈S) g_i) ≤ Σ_(i∈S) f(g_i), the conclusion of `Finset.le_sum_of_subadditive`.
- *The number of factors.* #Λ ≤ H = M_I^(J^4) ≤ 2^(J^5) since M_I ≤ 2^J; at J = 2^30 the depth J^5 = 2^150 of (e) is the base-2 logarithm of that bound.
- *The tensorization constant.* With J ≥ 10^6 and G ≥ J^1024, (J^5 + 1)/G ≤ 2·10^(−6·1019) ≤ 1/2: each factor pays at most half its fee for the depth of the tree, and the other half covers dust^5.

### 3.9 Entries of an item and their competition

Let A be an item of the theater t (SimultaneousArithmeticRealization §3.12(b)) with benchmarks h_A and e_A. An *entry* p of A at a shard r is a pile x_p on Pair(r), a real b_p ∈ [0, 1] (the *width knob*) and, for every row label (ρ, i) and stock slot ℓ, a costume (SimultaneousArithmeticRealizationPartIII §2.7(c)) on the frame chart at site(i, colour ℓ) for the SKU of A, with width room(b_p, i) and trim trim(i) (SimultaneousArithmeticRealizationPartIII §3.13(b)), at the desk of x_p, for lift((ρ, i), ℓ, ·)∘sig (SimultaneousArithmeticRealization §3.13(a)). Its *loss* is

    loss(p) = max(0, ht(x_p) − h_A) + max(0, e_A − e(x_p)) + b_p + ε·max(0, N − e(x_p)).

p is *top* if loss(p) ≤ loss(q) + ε^16 for every shard s and every entry q of A at s.

**Statement.**

(a) The packet of an entry is tuned to A (SimultaneousArithmeticRealization §3.13(b)). A starter x of A (SimultaneousArithmeticRealizationPartIII §3.13(a)) gives an entry with b = 0. Under WAPI and Rolling(t), for every lift u : r → s, (copy_u x_p, b_p) with the carried costumes is an entry copy_u(p) at s, top if p is.

(b) 0 ≤ loss(p), and each of b_p, ht(x_p) − h_A and e_A − e(x_p) is at most loss(p).

(c) If p is top and A has an initial supply (SimultaneousArithmeticRealizationPartIII §3.13(a)), then loss(p) ≤ 1/N and b_p + ε^16 ≤ 1.

(d) If A has an initial supply, some shard carries a top entry of A.

(e) *Protection.* If p is top, Rolling(t), and q is an entry at a shard s with ht(x_q) ≤ ht(x_p) and b_q ≤ b_p + ε^16, then e(x_q) ≤ e(x_p) + ε^8.

Route (T1).
- (a) Costumes weaken (SimultaneousArithmeticRealizationPartIII §2.7(c)), and room(b, i) ≤ N^10 for b ≤ 1 and trim(i) ≤ s^5 (SimultaneousArithmeticRealizationPartIII §3.13(b)), which gives the tuning. The starter's costumes widen from N^10/4 and s^5/4 to room(0, i) and trim(i). Copies carry the costumes along the joint packet: the carry law of traffic (SimultaneousArithmeticRealizationPartII §2.4(b)) and the passage of costumes along carrying under WAPI with K Galois (SimultaneousArithmeticRealizationPartIII §2.7(c)); and loss(copy p) ≤ loss(p), as e is kept and ht does not grow (SimultaneousArithmeticRealizationPartII §2.5(c)).
- (b) Each term is ≥ 0.
- (c) For the starter, loss ≤ 1/(4N) + 1/(4N) + 0 + ε·N, and ε·N ≤ 1/(4N) and ε^16 ≤ ε ≤ 1/(4N) by (D3); so loss(p) ≤ loss(starter) + ε^16 ≤ 1/N, and b_p + ε^16 ≤ 1/N + ε^16 ≤ 1.
- (d) The losses of all entries on all shards form a nonempty set (it contains the starter's) bounded below by 0; Mathlib `exists_lt_of_csInf_lt` below the infimum plus ε^16, with `csInf_le`.
- (e) Suppose e(x_q) > e(x_p) + ε^8. Rolling(t) and 1.2(c) give e(x_q) ≤ vol Pair(s) ≤ G³ ≤ N (D2), so max(0, N − e(x_q)) = N − e(x_q); the first two terms of loss(q) − loss(p) are ≤ 0, the knob term is ≤ ε^16 and the last is ≤ −ε·(e(x_q) − e(x_p)) < −ε^9. So loss(q) − loss(p) < ε^16 − ε^9, while top gives loss(p) − loss(q) ≤ ε^16; hence ε^9 < 2ε^16, against 2ε^7 ≤ 1 (D1).

(e) says that a near-optimiser admits no improving step; it is elementary and stated where it is used.

*Needs:* §1.2; SimultaneousArithmeticRealization 1.1; SimultaneousArithmeticRealization 2.7; SimultaneousArithmeticRealization 2.8; SimultaneousArithmeticRealization 2.9; SimultaneousArithmeticRealization 3.12; SimultaneousArithmeticRealization 3.13; SimultaneousArithmeticRealizationPartII 2.3; SimultaneousArithmeticRealizationPartII 2.4; SimultaneousArithmeticRealizationPartII 2.5; SimultaneousArithmeticRealizationPartIII 2.7; SimultaneousArithmeticRealizationPartIII 3.13; SimultaneousFeasibilityOfPrices 1.1; SimultaneousFeasibilityOfPrices 1.5; PressureLawsAndTaggedPackets §2.1; PressureLawsAndTaggedPacketsPartIV §2.2; Mathlib `csInf_le`, `exists_lt_of_csInf_lt`.

Locators: OAI26lib GT/Tag/Competition.lean (Theater.Item.Entry, Entry.tuned, Entry.launch, Entry.copy, Entry.loss, Entry.pays, Entry.Top, Entry.copy_top, Entry.bound, Entry.step, Theater.Item.winner, Entry.protect). The library's form of (c) also takes Rolling(t), which its proof does not use.

*Status:* definitions; T1, (a) given SimultaneousArithmeticRealizationPartIII §2.7(c).

**Checks.**
- *The starter's loss.* A pile that starts A has ht ≤ h_A + 1/(4N) and e ≥ e_A − 1/(4N), so its entry with b = 0 has loss at most 1/(4N) + 1/(4N) + ε·N ≤ 3/(4N), which is at most 7.5·10^(−7) for every N ≥ 10^6, hence at every dial, where N ≥ G^10000.
- *The rate preference is what protects.* Drop the last term of the loss. Two entries p, q with the same height ht ≤ h_A, the same knob b and e_A ≤ e(x_p) < e(x_q) then have equal losses, so p can be top while e(x_q) exceeds e(x_p) by any amount: (e) fails. With the term, loss(q) < loss(p) − ε^9 + ε^16 when e(x_q) > e(x_p) + ε^8.
- *Protection's margin.* ε ≤ 10^(−6) gives 2ε^7 ≤ 2·10^(−42), far below 1.

### 3.10 Scopes, social theaters and the ledger

A pile x on a at r has an *admissible origin* if e(x) = vol(a), or x = x_p for a top entry p of an item with an initial supply. A bill b is *in scope of size* σ if vol src ≤ σ, #I ≤ σ, vol dst_θ ≤ σ for every θ, and vol fog_j ≤ M_I with pile_j of admissible origin for every j. The theater is *social*, Social(t), if for every shard r, roll R and bill b at (t, r, R) in scope of size H², every near-winner of receipt(b) is flat. A supplier m *serves* a receipt q if q = invoice(m, d) for a coupon d with bill(m, d) in scope of size M_I; m *honors* a coupon d if bill(m, d) is in scope of size M_I and award(invoice(m, d)) ≤ S(d), the value of d (SimultaneousFeasibilityOfPrices §1.6(b)).

**Statement.**

(a) Under WAPI and Rolling(t), admissible origins and scopes pass to copies and lifts; a scope of size σ is a scope of every size ≥ σ.

(b) If #Λ ≤ H and every bill(m, d_λ) is in scope of size M_I, then bill(m, Π_λ d_λ) is in scope of size H².

(c) Under WAPI, Rolling(t) and Social(t): for a bill b in scope of size H² and every lift u, the near-winners of lift_u(receipt b) are flat; and the class of receipts served by m is a series.

(d) *The ledger.* Under WAPI, Rolling(t) and Social(t), if #Λ ≤ H and m honors every d_λ, every entry x of invoice(m, Π_λ d_λ) has score(x) ≤ S(Π_λ d_λ) + Σ_λ fee(vol src(d_λ)), where S(Π_λ d_λ) = Σ_λ S(d_λ).

(e) Under Rolling(t), for a bill b in scope of size M_I: toll(receipt b, nil) ≤ M_I², |award(receipt b)| ≤ M_I³, and every near-winner x of receipt(b) has ht(x) ≤ M_I⁴.

Route (T1).
- (a) Copies keep e (SimultaneousArithmeticRealizationPartII §2.5(c)) and top entries copy to top entries (3.9(a)); lifts keep volumes and #I.
- (b) The volumes and #I of the joint bill are sums over λ (SimultaneousFeasibilityOfPrices §1.1(a)), each at most M_I: at most #Λ·M_I ≤ H², as M_I ≤ H (S1).
- (c) Near-winners of lift_u(receipt b) are near-winners of receipt(lift_u b) (2.7(b)), which is in scope by (a). Series: vol src ≤ M_I ≤ H; pi(lift_u invoice(m, d_λ)) = lift_u(invoice(m, Π_λ d_λ)) (2.7(a), (c)), in scope by (b).
- (d) 2.7(c) and 3.8(e) for the served class, then award(invoice(m, d_λ)) ≤ S(d_λ); src(invoice(m, d)) = src(d); and the value of a product of coupons is the sum (SimultaneousFeasibilityOfPrices §1.6(b)).
- (e) ask_θ(nil) = ent(map(haze, spray_θ))/E(r) ≤ ent(haze)/E(r) = Σ_j e(pile_j) ≤ Σ_j vol fog_j ≤ #I·M_I ≤ M_I² (2.7(b); Rolling(t)). score(nil) = −2L·toll(nil) ≤ award + dust^5 (2.3(d), as vol src ≤ M_I ≤ H²), so award ≥ −(2L·M_I² + dust^5) ≥ −M_I³ (4L ≤ M_I by (S2), and dust^5 ≤ M_I³/2); award ≤ L·vol src ≤ L·M_I ≤ M_I³. A near-winner: award ≤ merit(x) + dust^64 ≤ L·M_I − ht(x) + dust^64, so ht(x) ≤ L·M_I + dust^64 + M_I³ ≤ M_I⁴.

*Needs:* §§2.3, 2.6, 2.7, 3.8 and 3.9; SimultaneousArithmeticRealization 2.8; SimultaneousArithmeticRealization 2.9; SimultaneousArithmeticRealization 3.12; SimultaneousArithmeticRealizationPartII 2.3; SimultaneousArithmeticRealizationPartII 2.5; SimultaneousArithmeticRealizationPartIII 3.13; SimultaneousFeasibilityOfPrices 1.1; SimultaneousFeasibilityOfPrices 1.5; SimultaneousFeasibilityOfPrices 1.6; PressureLawsAndTaggedPackets §2.1; PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2.

Locators: OAI26lib GT/Cash/Batch.lean (Pile.Origin, Pile.Origin.copy, Bill.Scope, Bill.Scope.lift, Bill.Scope.mono, Theater.Social, Supplier.scope_many, Supplier.serves, Supplier.Secure, Supplier.secure, Supplier.series, Supplier.honors, Supplier.ledger, Bill.Scope.nil_toll, Bill.Scope.price_bound, Bill.Scope.winner_cost).

*Status:* definitions; T1.

**Checks.**
- *A bill with no piles.* For I empty the haze is 0, the toll of the null entry is 0 and the route of (e) gives award(receipt b) ≥ −dust^5, in agreement with the receipt with zero noises of 2.3 (award ≥ 0 there, the null entry's merit being 0).
- *The ledger at one coupon.* For Λ a point, (d) reads score(x) ≤ S(d) + fee(vol src d) for every entry of invoice(m, d), which also follows, under Rolling(t), from 2.3(d) (score ≤ award + dust^5, as vol src(d) ≤ M_I ≤ H² in scope) and honoring (award ≤ S(d)), since dust^5 ≤ fee(v) for v ≥ 0.
- *The scale of (e).* 4L ≤ M_I holds with room: M_I ≥ G^64 ≥ L^2048.

### 3.11 Mask supplies and plays

Let t be a script (SimultaneousArithmeticRealization §3.12(d)) with items item(u) (u ∈ U, finite), demands j ∈ J (finite) and roll R. A *mask supply* m at r consists of a pile all on Pair(r) with e = vol Pair(r) and ht = 0 and, for every u, an initial supply of item(u) and a top entry set(u) of item(u) at r. supply(none) = all and supply(u) = x_(set(u)); each has an admissible origin. The *bill of demand* j has src the demand's source at r, dst_θ its destinations at r, one fog Pair(r) for each slot k of its noise list with the pile supply(slot k), and the demand's tests (SimultaneousArithmeticRealization §3.12(c)). A *play* at s is a mask supply m at s and, for every demand j, a near-winner of receipt(bill(m, j)).

**Statement.**

(a) bill(m, j) is in scope of size M_I.

(b) Under WAPI and Rolling(t), copying along a lift v : r → s gives a mask supply at s whose supplies are the copies and whose bills are lift_v(bill(m, j)).

(c) Under WAPI and Rolling(t), if every item has an initial supply and every shard r carries a pile on Pair(r) with e = vol Pair(r) and ht = 0, then some shard carries a mask supply.

(d) Under WAPI and Rolling(t), a mask supply at r gives a play at some shard.

Route (T1).
- (a) The demand's bounds (source and destination volumes and noise length at most M_I, SimultaneousArithmeticRealization §3.12(c)) and vol Pair(r) ≤ G³ ≤ M_I (1.2(c)); origins by 3.10.
- (b) 3.9(a); copies keep e, and ht does not grow and is ≥ 0 (SimultaneousArithmeticRealizationPartII §2.5(a), (c)).
- (c) 3.9(d) for every item, a common lift of the finitely many shards (SimultaneousArithmeticRealizationPartII §2.3(a)), copies of the winners (3.9(a)) and the given pile at the common shard.
- (d) 2.3(c) for the receipts of the bills of all demands at δ = dust^64 gives one lift v; then (b), award(lift_v q) ≤ award(q) (2.3(d)) and 2.7(b).

This is the first sentence of OAI26TSF Theorem 9.6 (p. 228), without tiers (see the comparison below).

*Needs:* §§1.2, 2.3, 2.7, 3.9 and 3.10; SimultaneousArithmeticRealization 2.8; SimultaneousArithmeticRealization 3.12; SimultaneousArithmeticRealizationPartII 2.3; SimultaneousArithmeticRealizationPartII 2.5; SimultaneousArithmeticRealizationPartIII 3.13; SimultaneousFeasibilityOfPrices 1.1; SimultaneousFeasibilityOfPrices 1.5; SimultaneousFeasibilityOfPrices 1.6; PressureLawsAndTaggedPackets §2.1.

Locators: OAI26lib GT/Cash/Play.lean (Script.Mist, Script.Mist.supply, Script.Mist.origin, Script.Mist.bill, Script.Mist.scope, Script.Mist.copy, Script.Mist.copy_supply, Script.Mist.copy_bill, Script.Mist.fill, Script.Play, Script.Mist.play).

*Status:* definitions; T1.

**Checks.**
- *A script with no demands.* For J empty, a play at s is a mask supply at s, and (d) holds with the lift one(r).
- *The full-rate pile is needed.* (c) asks for a pile on Pair(r) with e = vol Pair(r) and ht = 0 at every shard; the fountain of 4.13(b) (which this Check alone uses; 3.11 does not need 4.13) on Pair(r) is one, with e = vol Pair(r) and ht = 0, while the twin of 4.13(b) has e = vol S(r) = vol Pair(r)/2 and does not qualify.

### Examples

The two-element family of 3.8 (Checks), where the depth factor is attained; a starter entry with knob 0; the bill with no piles; a script with no demands.

### Dependencies

3.8 needs 2.3, 2.6 and 2.7; SimultaneousArithmeticRealization 2.8; SimultaneousArithmeticRealization 2.9; SimultaneousArithmeticRealizationPartII 2.3; SimultaneousArithmeticRealizationPartII 2.5; SimultaneousFeasibilityOfPrices 1.1; SimultaneousFeasibilityOfPrices 1.5; and SimultaneousFeasibilityOfPrices 1.6. 3.9 needs 1.2; SimultaneousArithmeticRealization 1.1; SimultaneousArithmeticRealization 2.7; SimultaneousArithmeticRealization 2.8; SimultaneousArithmeticRealization 2.9; SimultaneousArithmeticRealization 3.12; SimultaneousArithmeticRealization 3.13; SimultaneousArithmeticRealizationPartII 2.3; SimultaneousArithmeticRealizationPartII 2.4; SimultaneousArithmeticRealizationPartII 2.5; SimultaneousArithmeticRealizationPartIII 2.7; SimultaneousArithmeticRealizationPartIII 3.13; SimultaneousFeasibilityOfPrices 1.1; SimultaneousFeasibilityOfPrices 1.5; PressureLawsAndTaggedPackets §2.1; and PressureLawsAndTaggedPacketsPartIV §2.2. 3.10 needs 2.3, 2.6, 2.7, 3.8 and 3.9; SimultaneousArithmeticRealization 2.8; SimultaneousArithmeticRealization 2.9; SimultaneousArithmeticRealization 3.12; SimultaneousArithmeticRealizationPartII 2.3; SimultaneousArithmeticRealizationPartII 2.5; SimultaneousArithmeticRealizationPartIII 3.13; SimultaneousFeasibilityOfPrices 1.1; SimultaneousFeasibilityOfPrices 1.5; SimultaneousFeasibilityOfPrices 1.6; PressureLawsAndTaggedPackets §2.1; and PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2. 3.11 needs 1.2, 2.3, 2.7, 3.9 and 3.10; SimultaneousArithmeticRealization 2.8; SimultaneousArithmeticRealization 3.12; SimultaneousArithmeticRealizationPartII 2.3; SimultaneousArithmeticRealizationPartII 2.5; SimultaneousArithmeticRealizationPartIII 3.13; SimultaneousFeasibilityOfPrices 1.1; SimultaneousFeasibilityOfPrices 1.5; SimultaneousFeasibilityOfPrices 1.6; and PressureLawsAndTaggedPackets §2.1. Clause (f) of 3.8 needs nothing beyond Mathlib.

## Layer 4: tracks cashed as piles

Rosters of fresh roots display decks; a station that realizes a signal at a foot cashes it as a packet with its rate, height and spectator bounds; a seat of a pile plays its packet, so that the note of the seat is a track of a clean frame with the pile's rate, which caps every pile by the volume of its shape. Matched tracks, runs, screens of bills and the pages of the pair register complete the bridge from traces to piles.

### 4.12 Rosters, displays and shares

Let E be a letter environment (ActivationOfProjectedProducts §1.1) with the flow of its kit, x, y rosters of contexts c, c′ (ActivationOfProjectedProducts §5.13), τ a trace and X an exact test.

(a) *Pair rosters.* If roots(x) ∩ roots(y) = ∅, the pair roster of c × c′ has roots roots(x) ∪ roots(y) and vector (vec_x, vec_y). Prove: tap(vec_x, d) and roots(roots x, d) are each ≤ the other, and L₀(roots x, vec_x); if X is a foot of τ, roots(τ) ∩ roots(x) = ∅ and f is live at the spectator foot (SimultaneousArithmeticRealizationPartII §3.6(c)), then Hw(τ, X, roots x, f) = H_(τ+roots x)(X + tap(vec_x, 0), f); and L₀(roots x, f) gives H₀(roots x, f) = H_start(roots x)(tap(vec_x, 0), f).

(b) *Displays.* Display(s, f, a), for a finite root set s, f : Ω_E → A and a deck a on A, means: some context c, roster x of c and p : Ω_c → A have s = roots(x), f = p∘vec_x and a = mk(c, 0, p). Prove: L₀(s, f) and H₀(s, f) = ent(a)·D/Z; displays over disjoint root sets pair, to the prod of the decks, and push along maps; and a seat w of the station of a packet displays ({root w}, sig∘sym_w, deck).

(c) *Shares.* Share(τ, X, f, p), for a packet p on A, means: for some z, the station st(p) realizes z at X for τ (SimultaneousArithmeticRealizationPartIII §1.4(a)) and f = sig_p∘z. Prove: for every finite set S of places, ht_E(st p) + wt(K)·Σ_(v∈S) earned_τ(v) ≤ Σ_(ρ∈roots τ) ht(ρ); rate_E(st p) = H_τ(X, f); rank(deck p, cold, T dilated by D)/Z ≤ p_τ(X@0 + T∘f) for every exact test T on A; and for a display (s, g, b) with s ∩ roots(τ) = ∅ and a map k : A × B → F, ent(push(prod(deck p, b), k))·D/Z ≤ Hw(τ, X, s, u ↦ k(f(u), g(u))). A station y on range(f) that realizes f, corestricted to its range, at X for τ gives Share(τ, X, f, (y, inclusion)).

Route.
- (a), T1. The union of rosters with distinct roots (ActivationOfProjectedProducts §5.12(c)). roots(roots x, d) ≤ tap(vec_x, d) is SimultaneousArithmeticRealizationPartII §3.6(e). Conversely, a seat's symbol is its code's bijection applied to its root's symbol (ActivationOfProjectedProducts §5.12(c)) and vec_x assembles the seats' symbols (ActivationOfProjectedProducts §5.13), so each read of tap(vec_x, d) is a function of the reads of roots(roots x, d) (PressureLawsAndTaggedPackets §1.6). vec_x is supported on its roots, hence live (ActivationOfProjectedProducts §§4.9(c) and 5.12(c)). tap(vec_x, d) is a foot of start(roots x) (ActivationOfProjectedProducts §5.13(b)) and X + tap(vec_x, 0) a foot of τ + roots(x) (ActivationOfProjectedProducts §4.9(d)); by the comparison these feet and those of H₀ and Hw are known from each other (ActivationOfProjectedProducts §3.8(d)), and the entropies at such feet agree (SimultaneousArithmeticRealizationPartII §3.6(c)).
- (b), T1 given (a). ActivationOfProjectedProducts §5.13(b) (the entropy of f∘vec_x at the start of the roster is ent_c(f)·D/Z) and ent(mk(c, 0, p)) = ent_c(p) (PressureLawsAndTaggedPacketsPartV §1.2(a)); pairs by (a) and prod on representatives (PressureLawsAndTaggedPacketsPartV §1.1(a)); pushes by the definition; a seat by its one-desk roster (ActivationOfProjectedProducts §5.13(c)) and the deck of a packet (SimultaneousArithmeticRealizationPartII §1.1(c)).
- (c), T2, in the library's order. The height bound is the height clause of the realization (SimultaneousArithmeticRealizationPartIII §1.4(a)). Its rate clause gives H_τ(X, z), equal to H_τ(X, sig_p∘z) as sig_p is injective (ActivationOfProjectedProducts §4.11(c)). The rank bound is the one-desk cost bound of SimultaneousArithmeticRealizationPartIII §1.4(d) at T∘sig_p (LEX/Cash.lean, Env.Trace.Coin.Q_le). The joint bound is (a) for the roster of the display, then the entropy form of the spectator clause for a context (SimultaneousArithmeticRealizationPartIII §1.4(d); LEX/Cash.lean, Env.Trace.Coin.H_ctx), prod and push being computed on representatives (PressureLawsAndTaggedPacketsPartV §1.1).

*Needs:* ActivationOfProjectedProducts 1.1; ActivationOfProjectedProducts 3.6; ActivationOfProjectedProducts 3.7; ActivationOfProjectedProducts 3.8; ActivationOfProjectedProducts 4.9; ActivationOfProjectedProducts 4.11; ActivationOfProjectedProducts 5.12; ActivationOfProjectedProducts 5.13; SimultaneousArithmeticRealizationPartII 1.1; SimultaneousArithmeticRealizationPartII 3.6; SimultaneousArithmeticRealizationPartIII 1.4; PressureLawsAndTaggedPackets §§1.6 and 1.7; PressureLawsAndTaggedPacketsPartIV §2.2; PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2.

Locators: OAI26lib GT/Bridge/Roster.lean (pairRoster, pairRoster_roots, pairRoster_vec, from_roots, L₀_vec, Hw_vec, H₀_vec; the comparison roots ≤ tap(vec) is LEX/Roster.lean, Env.Roster.feed_vec); GT/Bridge/Display.lean (Display, Display.live, Display.H, Display.pair, Display.push, Display.packet); GT/Bridge/Share.lean (Share, Share.ht, Share.rate, Share.rank, Share.joint, rangePacket, rangePacket_share).

*Status:* definitions; (a), (b) T1; (c) T2.

**Checks.**
- *A one-seat display.* For a seat w of a station of rate log 3 in an environment with D/Z = 1, (b) gives H₀({root w}, sym_w) = ent(deck) = log 3 ≈ 1.098612, the rate of the station (ActivationOfProjectedProducts §5.13(c)).
- *The empty display.* The empty context has one symbol; its roster has no roots, every f = p∘vec is constant, a = point(p(∗)) and (b) gives H₀(∅, f) = 0 = ent(point).

### 4.13 Players, matched tracks, runs, screens and pages

Fix the theater t and a shard r; the environment is lab(r) (SimultaneousArithmeticRealization §2.9), with D/Z = 1/E(r).

(a) *Players.* A *player* of a packet p is a seat w of st(p) in lab(r); its *note* is note_w = sig_p∘sym_w. Prove: rate(st p) = Pe(r, p) and ht(st p) = Ph(r, p); a display (s, f, a) has H₀(s, f) = ent(a)/E(r); a player displays ({root w}, note_w, deck p), H₀({root w}, note_w) = Pe(r, p) and ht(root w) = Ph(r, p); tap(note_w, d) and tap(sym_w, d) are each ≤ the other; note_w covers {root w} (1.1); and note_w is tuned if p has the tone of a. For a seat w of a pile x on a and a finite root set s ∋ root(w): L₀(s, note_w), and note_w is a track of the clean frame of s (start(s) at roots(s, 0), SimultaneousArithmeticRealizationPartII §6.18) with entropy e(x); every finite s misses the root of some seat. Hence e(x) ≤ vol(a) for every pile x on a, for every theater.

(b) *Fountains and the twin.* fountain(a) is the pile with the packet (the bundle of spring(a), identity) (SimultaneousArithmeticRealizationPartII §4.12(a)). Prove: e(fountain a) = vol(a) and ht = 0. twin(r) is the pile on Pair(r) with the packet of fountain(S r) mapped by v ↦ (i ↦ (v_i, v_i)); prove e(twin r) = vol S(r) and ht = 0.

(c) *Matched tracks.* For a frame F (SimultaneousArithmeticRealizationPartII §6.18), a track x on a and a pile p on a, Matched(x, p) = Share(τ_F, Γ_F, sig_x, packet p). Prove: every track has a matched pile; then e(p) = H(x); ht(p) + wt(K)·Σ_(v∈S) earned(v) ≤ Σ_(ρ∈roots τ_F) ht(ρ) for every finite set S of places; and for a display (s, g, b) with s ∩ roots(τ_F) = ∅, ent(push(prod(deck p, b), k))/E(r) ≤ Hw(τ_F, Γ_F, s, u ↦ k(sig_x(u), g(u))).

(d) *Runs.* slope(a) = Σ_(ρ,i) exact(rise(i), v ↦ v(ρ, i)), which dilated by n is ramp_a; run(a, x) = Σ_(ρ,i) tap(u ↦ x(u)(ρ, i), rise(i)), which is slope(a) pulled back by x. Prove: tap(x, 0) ≤ run(a, x), run(a, x) is known from tap(x, 0), and it is a foot when tap(x, 0) is. For a seat w of a pile x: p_start({root w})(tap(note_w, d)) = d·e(x) and p_start({root w})(run(a, note_w)) = ramp(x). Share(τ, tap(z, 0), z, packet p) implies ramp(p) ≤ p_τ(run(a, z)).

(e) *Screens.* For a bill q (2.7(b)), a *screen* is a roster of the family context of its piles' desks; its fog is sign∘vec. Prove: sign is injective; the screen displays (roots, fog, haze q); fog covers its roots (1.1); H₀(roots, fog) = Σ_j e(pile_j); fog is tuned for Π_j fog_j. For an entry p of receipt(q) and a seat v of p with root(v) outside the screen's roots, H₀({root v} ∪ roots, u ↦ eat_θ(note_v(u), fog(u))) = ask_θ(p), which is also the entropy of the clean-start track (note_v, fog) mapped by test_θ for every s containing all these roots. Every finite s is disjoint from the roots of some screen.

(f) *Pages.* Let D be the set of lanes of the stage (SimultaneousArithmeticRealization §2.8), not the unit of D/Z. Label(Pair r) ≅ ((r × rows) × stock slots → D ⊔ D → ℤ/m) by v ↦ (((ρ, i), ℓ) ↦ (λ ↦ coordinate line(r, ℓ, λ) of v at (ρ, i))), λ running over D ⊔ D, with ℤ/m = ℤ/2^k (SimultaneousArithmeticRealization §2.8); every slot of Pair(r) is some line(r, ℓ, λ), of colour colour(ℓ).

(g) *Rolling is traffic.* For every theater t, Rolling(t) holds if and only if the kit of t has traffic.

Route.
- (a), T1 given ActivationOfProjectedProducts §§5.12(c) and 5.13(c) (the rate and height of a seat), 4.12(b) and SimultaneousArithmeticRealizationPartII §§3.6(c) and 6.18. The two taps compare because sig_p is injective (PressureLawsAndTaggedPackets §1.6). The note covers its root: it is live there, and roots({root w}, d) = tap(sym_(root w), d) ≤ tap(sym_w, d) ≤ tap(note_w, d), the root's symbol being a function of the seat's (ActivationOfProjectedProducts §5.12(c)). A coordinate of type K on a station gives a typed signal at each of its seats (ActivationOfProjectedProductsPartII §2.6(b)), which turns the tone into the tuning. H₀ is unchanged by enlarging s (SimultaneousArithmeticRealizationPartII §3.6(c)). Fresh seats exist off every finite root set (ActivationOfProjectedProducts §5.12(d)). The cap: the note of a seat of x is a track of the clean frame of {root w} with H = e(x), and every track on a has H ≤ vol(a) (SimultaneousArithmeticRealizationPartII §6.18(a)).
- (b), T1. spring(a) is open at vol(a), with rate vol(a) and height 0 (SimultaneousArithmeticRealizationPartII §4.12(a)); the diagonal v ↦ (v, v) is injective, so the deck's entropy is kept, and its tone is that of fountain(S r) on each factor.
- (c), T2. The realization of the live signal sig_x, viewed onto its range (SimultaneousArithmeticRealizationPartIII §1.4(b)), gives a station on that range that realizes it at Γ_F and descends coldly from a chart; types pass along cold descent (SimultaneousArithmeticRealizationPartIII §2.12(a)), so the tuning of x gives the tone; then 4.12(c), with D/Z = 1/E(r).
- (d), T2. The reads of a seat (ActivationOfProjectedProducts §5.13(c)) and 4.12(c) at T = slope(a); slope(a) dilated by n is ramp_a (1.2(a)).
- (e), T1. The display is 4.12(b) at haze = mk(the family context, 0, sign) (2.7(b)). fog covers its roots: it is live by 4.12(b), and roots(roots, d) ≤ tap(vec, d) (4.12(a)) ≤ tap(fog, d), sign being injective (PressureLawsAndTaggedPackets §1.6). The rate by the display's price (a) and 2.7(b). The tuning from the seats' notes (a) and products of tuned signals (SimultaneousArithmeticRealizationPartII §4.10(b)). The ask is 4.12(b) for the paired display pushed by eat_θ, with 2.7(b), and for larger s SimultaneousArithmeticRealizationPartII §3.6(c). Fresh screens by ActivationOfProjectedProducts §5.12(d).
- (f), T1. The inverse map reads, at each row label, the two halves of a signal of Pair(r), since line(r, ℓ, ·) sends the two copies of D in D ⊔ D to the slots (ℓ, ·) of the two factors of Pair(r) (SimultaneousArithmeticRealization §§2.8 and 3.13(a)).
- (g), T1 given (a). Rolling(t) is traffic together with e(x) ≤ vol(a) for every pile (SimultaneousArithmeticRealizationPartII §2.5(d)); the second conjunct holds for every theater by (a).

*Needs:* §§1.1, 1.2, 2.3, 2.7 and 4.12; SimultaneousArithmeticRealization 1.1; SimultaneousArithmeticRealization 2.8; SimultaneousArithmeticRealization 2.9; SimultaneousArithmeticRealization 3.12; SimultaneousArithmeticRealization 3.13; SimultaneousArithmeticRealizationPartII 2.4; SimultaneousArithmeticRealizationPartII 2.5; SimultaneousArithmeticRealizationPartII 3.6; SimultaneousArithmeticRealizationPartII 4.10; SimultaneousArithmeticRealizationPartII 4.12; SimultaneousArithmeticRealizationPartII 6.18; SimultaneousArithmeticRealizationPartIII 1.4; SimultaneousArithmeticRealizationPartIII 2.12; ActivationOfProjectedProducts 1.1; ActivationOfProjectedProducts 3.6; ActivationOfProjectedProducts 3.7; ActivationOfProjectedProducts 3.8; ActivationOfProjectedProducts 4.9; ActivationOfProjectedProducts 5.12; ActivationOfProjectedProducts 5.13; ActivationOfProjectedProductsPartII 1.2; ActivationOfProjectedProductsPartII 2.6; SimultaneousFeasibilityOfPrices 1.1; PressureLawsAndTaggedPackets §1.6; PressureLawsAndTaggedPacketsPartIV §2.2; PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2.

Locators: OAI26lib GT/Bridge/Link.lean (Player, packet_rate, packet_ht, Display.price, Player.note, Player.display, Player.H, Player.height, Player.from_sym, Player.to_sym, Player.tune, Theater.clean, Pile.Seat, Pile.Seat.sing, Pile.Seat.steady, Pile.Seat.fresh, Pile.cap, Theater.fountain, Theater.fountain_e, Theater.fountain_ht; the covering by a note is GT/Hinge/Triad.lean, Player.over); GT/Bridge/Release.lean (Matched, Matched.obtain, Matched.entropy, Matched.cost, Matched.cost_le, Matched.fee); GT/Bridge/Rise.lean (Theater.slope, Theater.slope_ramp, Theater.run, Theater.tap_run, Theater.knows_run, Theater.good_run, Pile.Seat.price, Pile.Seat.price_run, Matched.run); GT/Bridge/Screen.lean (Bill.Screen, Bill.Screen.fog, Bill.Screen.fog_inj, Bill.Screen.display, Bill.Screen.over, Bill.Screen.rate, Bill.Screen.tune, Bill.Screen.track, Bill.Screen.price, Bill.Screen.response, Bill.Screen.fresh); GT/Stock.lean (Theater.twin, Theater.twin_e, Theater.twin_cost); GT/Tag/Line.lean (Stage.Page, Stage.pages, Stage.line_cell, Stage.line_cover). For (g), Theater.Rolling (GT/Ord/Pile.lean) is the pair of the kit's traffic and the cap; (g) is written here.

*Status:* definitions; (a), (b), (e), (f) T1; (c), (d) T2; (g) T1 given (a).

**Checks.**
- *The cap is sharp.* fountain(a) has e = vol(a) and ht = 0, so the bound e(x) ≤ vol(a) of (a) is attained on every shape.
- *The twin is not the fountain of the pair.* e(twin r) = vol S(r) = vol Pair(r)/2 (1.2(c)), while fountain(Pair r) has e = vol Pair(r): the diagonal copies one register into both halves, and doubles no entropy.
- *Pages count slots.* Pair(r) has 2·#(stock slots)·#D slots (SimultaneousArithmeticRealization §2.8), and D ⊔ D, two copies of the set D of lanes, has 2·#D elements, so at each row label the page of (f) has #(stock slots)·2#D coordinates, one for each slot.
- *Rolling is not the cap alone.* By (a) every theater has the cap; a theater whose kit lacks traffic does not roll, and (g) says that traffic is the whole open content of Rolling(t).
- *The null pile's run.* For a seat of the null pile, e = 0 and ramp = 0, so (d) gives p_start({root w})(tap(note_w, d)) = 0 for every d and p_start({root w})(run(a, note_w)) = 0.

### Examples

A one-seat display; the fountain of a shape and the twin of a shard; the null pile's run; the pages of the pair register at one row label.

### Dependencies

4.12 needs ActivationOfProjectedProducts 1.1; ActivationOfProjectedProducts 3.6; ActivationOfProjectedProducts 3.7; ActivationOfProjectedProducts 3.8; ActivationOfProjectedProducts 4.9; ActivationOfProjectedProducts 4.11; ActivationOfProjectedProducts 5.12; ActivationOfProjectedProducts 5.13; SimultaneousArithmeticRealizationPartII 1.1; SimultaneousArithmeticRealizationPartII 3.6; SimultaneousArithmeticRealizationPartIII 1.4; PressureLawsAndTaggedPackets §§1.6 and 1.7; PressureLawsAndTaggedPacketsPartIV §2.2; and PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2. 4.13 needs 1.1, 1.2, 2.3, 2.7 and 4.12; SimultaneousArithmeticRealization 1.1; SimultaneousArithmeticRealization 2.8; SimultaneousArithmeticRealization 2.9; SimultaneousArithmeticRealization 3.12; SimultaneousArithmeticRealization 3.13; SimultaneousArithmeticRealizationPartII 2.4; SimultaneousArithmeticRealizationPartII 2.5; SimultaneousArithmeticRealizationPartII 3.6; SimultaneousArithmeticRealizationPartII 4.10; SimultaneousArithmeticRealizationPartII 4.12; SimultaneousArithmeticRealizationPartII 6.18; SimultaneousArithmeticRealizationPartIII 1.4; SimultaneousArithmeticRealizationPartIII 2.12; ActivationOfProjectedProducts 1.1; ActivationOfProjectedProducts 3.6; ActivationOfProjectedProducts 3.7; ActivationOfProjectedProducts 3.8; ActivationOfProjectedProducts 4.9; ActivationOfProjectedProducts 5.12; ActivationOfProjectedProducts 5.13; ActivationOfProjectedProductsPartII 1.2; ActivationOfProjectedProductsPartII 2.6; SimultaneousFeasibilityOfPrices 1.1; PressureLawsAndTaggedPackets §1.6; PressureLawsAndTaggedPacketsPartIV §2.2; and PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2. Clause (g) of 4.13 needs only clause (a) of 4.13, SimultaneousArithmeticRealizationPartII 2.5 and PressureLawsAndTaggedPacketsPartIV §2.2.

## Comparison with the manuscript

This part states the formal library's counterpart of Section 9.1 "Near additivity of the optimal entropy score" of OAI26TSF (from p. 227); the realization theorem it serves is the library's counterpart of Theorem 9.27 "Simultaneous arithmetic realization" (p. 260). Against the manuscript, one line each:
1. Definition 9.4 "Demands and optimal scores" (p. 228): its score −h + L·e(x) − 2L·𝔼 e(test output) is the score of 2.3; its optimal score, a mean over the actual tiers of tier suprema, is here the award, one supremum over lifts and entries of the merit score − dust^8·ramp, the ramp term having no counterpart there; there are no tiers, groups or systems here.
2. Definitions 9.1–9.2 (p. 227): shapes, shards and the normalisation by r are SimultaneousFeasibilityOfPrices §1.1 at g(r), lifts and E(r), Z(r); the capacity bound e ≤ E_26·v is the cap e ≤ vol of 4.13(a). Definition 9.3 (absorption across tiers, p. 227) is treated in SimultaneousArithmeticRealizationPartV §§1.1–1.7.
3. Theorem 9.6, first sentence (p. 228): the near-optimisers on a common shard multiple are 2.3(c) and 3.11(d); its height bound E_27·v + δ_8 corresponds to ht ≤ M_I⁴ in scope (3.10(e)); absorption is treated in SimultaneousArithmeticRealizationPartV §§1.1–1.7; the noise list of a demand holds mask keys only (SimultaneousArithmeticRealization §3.12(c)), so the plays of 3.11 have no second round with first optimisers among the noises.
4. Theorem 9.6, joint bound: 3.8(e) and 3.10(d), with at most H members and, per member, dust + vol(src)/G^64 in place of the total charge over E_65 plus δ_8 (the manuscript's charge counts the noise volume); padding is 2.7(d) (award ≤ 0, where Example 9.5 "A test with optimal score zero" says 0); the hypothesis is the flatness of near-winners, not the test rules with Lemma 9.7 "Polarization" (p. 231).
5. Theorem 9.6, converse (products give at least the sum): the manuscript states it; this part states nothing of that form.
6. Route (proof of Theorem 9.6, from p. 233): the manuscript polarizes across tiers and swaps noises between groups; here flat near-winners are halved by grading (2.4–2.6) along a tree of depth J^5 (3.8(d), (f)). "Splitting an input into image and kernel" (p. 230) is 2.4, with the image on #b copies; "The data processing inequality" (p. 230) corresponds to 1.1(d), which has no translator (PressureLawsAndTaggedPacketsPartV §1.2(c) for decks).

## Downstream consumers

- SimultaneousArithmeticRealizationPartV uses data processing and the triangle at a clean start (1.1(a), (d), (e)), ramps and stretching (1.2), receipts, near-winners and awards (2.3), halving and flatness (2.6), bills and pads (2.7(b), (d)), the tensorization and the ledger (3.8(e), 3.10(d)) in absorption and payment, entries, scopes, Social(t) and plays (3.9–3.11), displays (4.12(b)), and players, matched piles, clean frames, runs, screens and pages (4.13(a)–(f)) with rolling as traffic (4.13(g)); through them it proves the realization theorem (its §5.24(c)).
- SimultaneousArithmeticRealization and SimultaneousArithmeticRealizationPartII name 3.8(e), 3.10(d) and 3.11 (sections 8(e), 10(d) and 11 in the family's numbering) in their account of the chain to the realization theorem, and SimultaneousArithmeticRealizationPartIII names this part for receipts, awards and the tensorization of optimal scores, in prose only; the three are suppliers of this part.
- SimultaneousFeasibilityOfPricesPartIII names the triangle of 1.1(e) as an instance of its §4.13(c), in prose; supply runs from it to this part.

## Scope and ownership

This roadmap owns:
- covering signals at a clean start, with their bids and entropies, and the data processing and triangle inequalities for them, stated as instances of the trace-level forms of SimultaneousFeasibilityOfPricesPartIV §2.4(c) and SimultaneousFeasibilityOfPricesPartIII §4.13(c) (1.1);
- ramps, doubled shards, stretching and the volume of the pair register (1.2);
- receipts, scores, merits, awards and near-winners (2.3); stains, the image, kernel and repeated image of a packet and cuts (2.4); the division of a test cost (2.5); parts of receipts, compatibility, halving, flatness, the split and the leaf (2.6); products of receipts, bills, suppliers, invoices and pads (2.7);
- series, the tensorization of optimal scores and dyadic splitting for real functions on subsets (3.8); entries of an item, their loss, top entries and protection (3.9); admissible origins, scopes, social theaters and the ledger (3.10); mask supplies and plays (3.11);
- pair rosters, displays and shares (4.12); players, the cap of piles, fountains and the twin, matched tracks, slopes and runs, screens of bills, the pages of the pair register, and the equivalence of rolling with traffic (4.13).

It leaves:
- environments, roots, traces, feet, bids, the order calculus, start traces, entropy at a foot, codes, seats, batches and rosters to ActivationOfProjectedProducts §§1.1, 3.6–3.8, 4.9, 4.11, 5.12 and 5.13; solo prices, types on a station and typed signals at a seat to ActivationOfProjectedProductsPartII §§1.1, 1.2 and 2.6;
- tests and their order to PressureLawsAndTaggedPackets §1.6, flows and the flow laws to its §§1.7 and 1.8, and the world rules WAPI to its §2.1, which hold by PressureLawsAndTaggedPacketsPartIII §4.9(d); kits, stations, reels, residuals, flights, the credit cap and traffic to PressureLawsAndTaggedPacketsPartIV §2.2, and the grading of a kit with traffic to its §2.3(a); decks, rank, ent, Full, FullAt, StartsGE, the triangular law, data processing and the defect to PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2;
- grids, shapes, Hom, volumes, catalogs, bundles, the tower of scales, rolls, coupons with their values, products and pads to SimultaneousFeasibilityOfPrices §§1.1, 1.4, 1.5 and 1.6; the triangle for trace prices to SimultaneousFeasibilityOfPricesPartIII §4.13(c); data processing for trace prices along a homomorphism to SimultaneousFeasibilityOfPricesPartIV §2.4(c);
- environments, stocks and their slots, dials, stages, shards, rows, sites, the register and the pair register, theaters, units, lab(r), items, demands, scripts, packets with their rate and height, lanes, lines, integer lifts, tone and tuning to SimultaneousArithmeticRealization §§1.1, 2.7–2.9, 3.12 and 3.13;
- the deck preorder, packets of a flow, products and blocks of decks, lifts, glue and copies, joint packets and the cold-price comparisons, piles, null piles, copies of piles and rolling theaters, H₀, Hw and the roster comparison, vol S(r) ≤ G², tuned signals and their products, springs, frames and tracks to SimultaneousArithmeticRealizationPartII §§1.1, 1.2, 2.3–2.5, 3.6, 3.9, 4.10, 4.12 and 6.18;
- realizations of live signals, costumes, types along cold descent, starters, room and trim, and initial supplies to SimultaneousArithmeticRealizationPartIII §§1.4, 2.7, 2.12 and 3.13;
- absorption across tiers, tags, steady piles, casts with Quality and Meets, the trip of a play, quotes and the realization theorem to SimultaneousArithmeticRealizationPartV (absorption §§1.1–1.7, casts §3.13, steady piles §3.14, plays §3.15, absorbing, paying and readiness §§4.18–4.20, quotes §§5.21–5.23, the booking and the realization theorem §5.24(b), (c)).

This part does not treat the converse half of Theorem 9.6 of the manuscript (a product receipt scores at least the sum of the awards of its factors).

The realization theorem (SimultaneousArithmeticRealizationPartV §5.24(c)) is proved in the family by this chain: under the world rules WAPI (PressureLawsAndTaggedPackets §2.1) and the prism statement (PressureLawsAndTaggedPacketsPartIII §3.7), a house (SimultaneousArithmeticRealization §3.15(d)) gives every item an initial supply (SimultaneousArithmeticRealizationPartIII §3.16(b)), hence a play (SimultaneousArithmeticRealizationPartV §3.15, with 3.11 above), whose piles are steady (SimultaneousArithmeticRealizationPartV §3.14) and whose cast has Quality and Meets (SimultaneousArithmeticRealizationPartV §3.13); its trip, with the translation machine (SimultaneousArithmeticRealizationPartII §4.13) and the table operator (SimultaneousArithmeticRealizationPartII §§5.14–5.17), absorbs and pays (SimultaneousArithmeticRealizationPartV §§4.18–4.19, with 3.8(e) and 3.10(d) above) and is ready (SimultaneousArithmeticRealizationPartV §4.20); quotes give Direct and Voice (SimultaneousArithmeticRealizationPartV §§5.21–5.23); and the wallet bank of a ready expedition (SimultaneousFeasibilityOfPricesPartIV §5.20) with the inventory theorem (recalled in SimultaneousFeasibilityOfPrices §3.13 from SimultaneousFeasibilityOfPricesPartII §5.17(e)) gives the booking (SimultaneousArithmeticRealizationPartV §5.24(b), (c)). The steps of this chain other than those of this part are not treated here.

Compared only: ChannelCoding §1.4 (the capacity of a memoryless product) in 3.8; the section on entropy inequalities for products of independent labels in groups that PressureLawsAndTaggedPacketsPartV adds at the end of EntropyAndSourceCoding Layer 1, its two statements, in 1.1 and 2.5.

## Exact supplier contracts

### From Mathlib

- `csSup_le`, `le_csSup` and `exists_lt_of_lt_csSup` (`Mathlib/Order/ConditionallyCompleteLattice/Basic.lean`; the last in a conditionally complete linear order, with no bound above), and `Real.sSup_of_not_bddAbove` (`Mathlib/Algebra/Order/Archimedean/Real/Basic.lean`: the supremum of a set of reals that is not bounded above is 0) (2.3).
- `csInf_le` and `exists_lt_of_csInf_lt` (the duals in the same file) (3.9).
- `Finset.expect` (`Mathlib/Algebra/BigOperators/Expect.lean`), the uniform average over the seeds (2.3).
- `Fintype.sum_sigma` (`Mathlib/Data/Fintype/BigOperators.lean`: a sum over a sigma type is the iterated sum) (2.7(c)).
- `Finset.exists_subset_card_eq` (`Mathlib/Data/Finset/Card.lean`: a finite set has subsets of every smaller cardinality) (3.8(d), (f)); `Fintype.sum_subtype_add_sum_subtype` (`Mathlib/Algebra/BigOperators/Group/Finset/Basic.lean`: the sums over the subtypes of a predicate and of its negation add to the sum over the whole type) (3.8(d)); `Finset.le_sum_of_subadditive` (`Mathlib/Algebra/Order/BigOperators/Group/Finset.lean`: a subadditive function f with f(0) ≤ 0 is at most the sum of its values on a finite sum) is compared in 3.8.

### From Tau Ceti

This roadmap uses no declaration of the pinned Tau Ceti; `Suggested.lean` imports Mathlib only.

### From TauCetiRoadmap.PressureLawsAndTaggedPackets

- §1.6: reads, exact reads, tests and the order ≤, a test being ≤ another when each of its reads is determined by the other at its depth (1.1, 1.2, 4.12, 4.13).
- §1.7: flows, with their desks, contexts, costs and ent_c (2.3–2.5, 4.12); §1.8: the flow laws, a hypothesis of 2.5.
- §2.1: the world rules WAPI, as an instance argument of 3.9–3.11, on whose Needs lines it stands; they hold by PressureLawsAndTaggedPacketsPartIII §4.9(d).
- Named in Conventions only: the Packets of §2.12, and the class Grading (§2.3), whose block clause the block of the grading of PressureLawsAndTaggedPacketsPartIV §2.3(a) satisfies.

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIII

- §4.9, clause (d): WAPI holds, named in Conventions and in Scope and ownership.
- §3.7: the prism statement, named in the chain of Scope and ownership.

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIV

- §2.2: kits and the setup of a kit, whose flow is the kit's flow, stations, reels, stocks and ready reels, the residual and the flight of a reel, the credit cap, traffic and the laws of the desk of a ready reel (2.3, 2.4, 2.6, 3.9, 4.12, 4.13).
- §2.3, clause (a) and its route: the setup of every kit with traffic has Grading, with the image, kernel and block from the flight, the residual reel and the factory (2.4); its block is the block of the grading named in Conventions.

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartV

- §1.1: decks, mk, push, map, prod, point, independent sums, with map(x, 0) = 0 and prod(y, y) = map(y, inl) + map(y, inr) (1.2, 2.3–2.7, 3.10, 4.12, 4.13).
- §1.2: rank, ent with ent(mk(c, 0, p)) = ent_c(p), FullAt, StartsGE and Full with the rank bound for StartsGE decks, subadditivity and injective maps, the triangular law, data processing for full decks and the defect δ (1.2, 2.3–2.7, 3.10, 4.12, 4.13).

### From TauCetiRoadmap.ActivationOfProjectedProducts

- §1.1: letter environments, with their units D and Z, and their symbol spaces (1.1, 4.12, 4.13).
- §3.6: traces with their earnings (Conventions, 4.12(c), 4.13(c)); §3.7: cold test values and feet (1.1, 4.12, 4.13); §3.8: bids, appending, known and live signals and the order calculus (1.1, 4.12, 4.13).
- §4.9: start traces, τ + s, roots(s, d), the values and feet of start traces and the addition of feet over disjoint roots (1.1, 4.12, 4.13); §4.11: the entropy at a foot and its laws (1.1, 4.12).
- §5.12: codes, seats, batches and fresh batches off a finite root set (4.12, 4.13); §5.13: rosters, their feet and the entropy of f∘vec at the start of a roster, and one-desk rosters of seats (4.12, 4.13).

### From TauCetiRoadmap.ActivationOfProjectedProductsPartII

- §1.1: solo prices, which are ≥ 0 (2.4, 2.6).
- §1.2: types of a function on a station, a type being the vanishing of the solo price at every face nonpositive on its sector; the tone of a pile is a type of each coordinate (2.6(a), 4.13(a)).
- §2.6, clause (b): a function of type K on a station gives a typed signal at each of its seats (4.13).

### From TauCetiRoadmap.SimultaneousFeasibilityOfPrices

- §1.1: grids, shapes, Label, Hom, volumes with the additivity of volumes of products, and catalogs (1.2, 2.3, 2.6, 2.7, 3.8–3.11, 4.13).
- §1.4, clause (b): bundles and their isomorphism coords (2.7(c)).
- §1.5: the tower of scales, H, dust and fee (Conventions, 1.2, 2.3, 2.6, 3.8–3.11).
- §1.6: rolls with a fair bit, coupons with their values, products of coupons with the values summed, and pads (2.3, 2.7, 3.8, 3.10, 3.11).

### From TauCetiRoadmap.SimultaneousFeasibilityOfPricesPartIII

- §4.13, clause (c): the triangle inequality for trace prices, for an exact A with A@0 = A, a trace good for A + z and signals live at A (1.1(e)).

### From TauCetiRoadmap.SimultaneousFeasibilityOfPricesPartIV

- §2.4, clause (c): data processing for trace prices along a homomorphism, for an exact A of depths 0, a good G with G@0 ≤ A + x ≤ G@0, a signal live at A and a bid of A + x@(−1) + (φ∘x)@0 (1.1(d)).

### From TauCetiRoadmap.SimultaneousArithmeticRealization

- §§2.7 and 2.8: dials with their scale inequalities, stages, rows, sites, the grid g(r), the register S(r), Pair(r) = S(r) × S(r), the set D of lanes and ℤ/2^k (§2.7, the dial: Conventions, 1.2, 2.3 and 3.9; §2.8, stages and shards: Conventions, 1.2, 2.3, 2.4, 2.6, 3.8–3.11 and 4.13).
- §2.9: theaters, E(r), Z(r) = n·E(r), lab(r) with D/Z = 1/E(r), the frame chart, and K Galois over ℚ (1.2, 2.3, 2.6, 2.7, 3.8–3.10, 4.13).
- §3.12, clauses (b)–(d): items with their benchmarks, packets with Pe and Ph, demands with their bounds, and scripts (3.9–3.11, 4.13).
- §3.13, clauses (a)–(b): lines, integer lifts, tone and tuning (1.2, 2.6, 3.9, 4.13).
- §1.1, clause (e): stocks and their slots, which index the costumes of an entry of an item and the pages of the pair register (Conventions, 3.9, 4.13(f)).
- §3.15, clause (d): houses, named in Conventions and in the chain of Scope and ownership.

### From TauCetiRoadmap.SimultaneousArithmeticRealizationPartII

- §1.1, clauses (b)–(c): the entropy preorder on decks and packets of a flow with their decks, FullAt 0 (1.2, 2.3, 2.5, 2.6).
- §1.2, clauses (c)–(d): products and blocks of decks with their ranks and entropies (1.2, 2.7).
- §2.3: lifts, fibres, glue, one(r), repeat(r, b), composites, lifts that are the same, common lifts, and copies of decks with ent(copy_u x) = size(u)·ent(x) (1.2, 2.3, 2.6, 2.7, 3.8–3.11).
- §2.4: the family identity of merged desks (a), joint packets and the carry law under traffic (b), and the cold-price comparisons for products, flights and factory outputs (c) (2.4, 2.6, 2.7, 3.9, 4.13(e)).
- §2.5: piles, e, ht, deck, the null pile, copies of piles with equal e and no larger ht, and rolling theaters (Layers 2–4).
- §3.6, clauses (a), (c) and (e): pairs of reads, H₀, Hw and their laws, and the roster comparison roots ≤ tap(vec) (1.1, 4.12, 4.13).
- §3.9, clause (d): vol S(r) ≤ G² (1.2(c)).
- §4.10, clause (b): tuned signals and their products (4.13(e)).
- §4.12, clause (a): springs, open at vol(a) (4.13(b)).
- §6.18: frames, tracks and H(x) ≤ vol(a) for a track on a (4.13).

### From TauCetiRoadmap.SimultaneousArithmeticRealizationPartIII

- §1.4: realizations of a live signal with their rate, tariff, spectator and height clauses (a), realization of a live signal onto its range (b) and the bounds of a realizing station (d) (4.12(c), 4.13(c)).
- §2.7, clause (c): costumes, their monotonicity and their passage along carrying under WAPI with K Galois (3.9).
- §2.12, clause (a): types along cold descent (4.13(c)).
- §3.13, clauses (a)–(b): starters, initial supplies, room and trim (3.9–3.11).
- §3.16, clause (b): initial supplies from a house, named in the chain of Scope and ownership.

## References

- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, December 19, 2026 edition, in the authors' repository openai/math at commit 25d68c0 (not refereed). Section 9.1 (from p. 227): Definitions 9.1–9.3 (p. 227); Definition 9.4, Example 9.5 and Theorem 9.6 (p. 228); the passages "Splitting an input into image and kernel" and "The data processing inequality" (p. 230); Lemma 9.7 (p. 231); the proof of Theorem 9.6 (from p. 233).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math at commit 25d68c0, folder lean/OAI/NumberTheory: EllipticRank/Gate (Lesson/DPI, Lesson/Triangle, Ord/Ramp, Ord/Double, Ord/Pool, Ord/Grade, Ord/Cut, Ord/Pile, Cash/Receipt, Cash/Part, Cash/Pi, Cash/Bill, Cash/Invoice, Cash/Pad, Cash/Tensor, Cash/Batch, Cash/Play, Tag/Competition, Tag/Line, Bridge/Roster, Bridge/Display, Bridge/Share, Bridge/Link, Bridge/Release, Bridge/Rise, Bridge/Screen, Stock, Hinge/Triad), EllipticRank/LEX (Roster, Cash) and RankCircuits/DeskTheory/Flight (machine-written, not refereed).
