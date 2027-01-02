# Roadmap: pressure laws and tagged packets, part XI

**Summary.** The programme this roadmap serves ends in three results that the source collection's formal assemblies reach from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (ZerosOfEllipticLFunctions); the rank of such a curve equals the order of its L-function at s = 1 (RankAndOrderOfVanishing); and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). It serves them through PressureLawsAndTaggedPacketsPartXII, which proves from the calculus built here the coarse input of PressureLawsAndTaggedPackets and the propagation theorem behind the collection's packet estimates; it proves none of the three results.

The eleventh of the twelve parts of the PressureLawsAndTaggedPackets family, it works over a setup P over a number field F in the sense of PressureLawsAndTaggedPackets (desks with entropies, heights, ticket prices and worlds) and a ring map κ : K → F, whose interfaces enter only as hypotheses. It builds a working calculus of desks: costs and flow entropy, tags, reveals and merges, batches of tagged signals in cubes of side e^w, a ledger of cold costs, swaps, bids, wings and flights between widths, a radix descent of widths, a scalarised two-objective programme, and kites with their seed exchange.

Its headline theorems:
- *Swap balance.* Under the pressure laws, a swap of a desk x with injective signal X into a rig (a desk y with signal Y, mail refundable at rate ρ, and sensors with shots S_i) has combine(x, X, y, Y) + income + Σ_i e(S_i) = e_x + e_y, combine being the flow entropy of the independent sum, and costs r + ρ·income + Σ_i r(S_i) ≤ ht_x + liquid_y(ticket).
- *Descent of widths.* Under the world and tag rules, the pressure laws and harvest, for K Galois, a batch tagged on (κ, b, m) in the cube of width w gives, for v ≤ w with 4r_K ≤ e^v, one in the cube of width v with no larger excess and per-lane entropy lower by at most n_K(w − v + 4r_K e^(−v) + 3e^(v−w)).
- *Scalarised programme.* For every C ≥ 1 there is D ≥ 1 such that, for all large t and every M ≥ e^(t/10), every region of cost–deficit pairs with a seed law at cost 0 ≤ X ≤ Ct and lag 1 ≤ Θ ≤ Ct and a hard step at (M, C, g ↦ C(t + g)) has pairs of cost at most Dt and deficit at most e^(−10t) at arbitrarily large widths.
- *Seed law.* Under the world and tag rules, the pressure laws, harvest and Gaussian coupons, for K Galois, with a seed gate of constant D ≥ 1 and caps at the kite's order and at order 1 (given by destruction or by the rebates), the region of a kite of price p, parameter τ and dyadic scale L has the seed law at cost (p + 16τ)R_K/2 + 10p log(3/p) and lag (3D + R_K + 20) log(3L/τ).

PressureLawsAndTaggedPackets supplies the setting, the flow laws and every interface; PressureLawsAndTaggedPacketsPartXII consumes the calculus in its coarse step and its cut; PressureLawsAndTaggedPacketsPartX uses the separation lemma for forward worlds.

Below, Layer 0 derives from the flow laws the calculus of costs and flow entropy; Layers 1 to 5 treat in turn tags, desks, batches and chests; the ledger; swaps, bids and wings; the descent of widths and the programme; and Gaussian batches, the floor and the seed law.

## Conventions

- **Sources and status.**
  - OAI26RHE is the manuscript, cited by printed numbers. OAI26lib is its formal library at commit 25d68c0; its locators are paths followed by declaration names in plain type, abbreviated RC = lean/OAI/NumberTheory/RankCircuits, SP = RC/Sharp/Protocols and LP = RC/Sharp/LP (LP.lean is RC/Sharp/LP.lean). They are the library's names, not Lean names of this roadmap. Both texts are machine-written and unrefereed.
  - Every section carries a status. *T1*: the route written is complete from Mathlib, the cited sections and earlier sections. *T2*: the statement is exact; the route is an outline naming the library's steps in order with what each takes, and the detailed proof is the collection's at the files named. "Proved in the collection's Lean development" means that the library has a declaration with a closed term for the statement; nothing is built here. A section or clause that only defines has status *definitions*.
- **Numbering.** The other parts of the family, PressureLawsAndTaggedPacketsPartX and PressureLawsAndTaggedPacketsPartXII among them, cite this roadmap's sections as §1–§14. Here the minor id is that number, and every clause letter is kept:

  | Cited as | Here | Subject |
  | --- | --- | --- |
  | §§1–4 | 1.1–1.4 | tags; reveals, merges, holding, vanishing; batches; chests |
  | §§5–7 | 2.5–2.7 | cold costs and tapes; receipts and refundable mail; docks |
  | §§8–10 | 3.8–3.10 | swaps; bids; wings, flights, slim rigs and stains |
  | §§11–12 | 4.11–4.12 | the radix register and descent; the scalarised programme |
  | §§13–14 | 5.13–5.14 | order-one Gaussian batches and the floor; kites and the seed |

  A citation "§n" or "§n(x)" of this roadmap in the other parts of the family means the section with minor id n here and its clause (x). The one section of Layer 0, the consequences of the flow laws, continues that numbering as 0.15. The section 0.15 and the clauses 1.2(c′) (holding under Grading), 1.2(d)(ii) (finite interpolation), 3.8(b′) (the equipped rig), 5.13(c′) and 5.13(c″) (the floor from caps and from the rebates), and 5.14(e′) and 5.14(e″) (the seed law from caps and from the rebates) have no counterpart in the family's numbering §1–§14.
- **Fields, embeddings, bands.** As in PressureLawsAndTaggedPackets (Conventions): n_K = [K : ℚ], wt_K = 1/n_K, R_K = log|d_K|/n_K ≥ 0, Arch K the ring maps K → ℂ, har_σ(y) = Re σ(y) + Im σ(y) the Hartley coordinate. A band b = (a_b, b_b) has 0 < a_b < b_b, ℓ_b = log(b_b/a_b) and μ_b = 1/a_b − 1/b_b; L·b = (La_b, Lb_b). *c ⊆ b* means a_b ≤ a_c and b_c ≤ b_b; it is wider than the relation "c inside b" of PressureLawsAndTaggedPackets (a_b < a_c and b_c < b_b), which defines tags. r_K ≥ 1 is the tiling radius of PressureLawsAndTaggedPackets §2.12 (written r_F there). "For large w" is Mathlib's eventually along `Filter.atTop`; "frequently" is its frequently.
- **Flows, contexts, tests.** Flows, contexts c with their symbol sets Ω_c, costs Q_c(v, s, t) at a place v or at none, starts s, tests and the order S ≤ T on tests, exact reads exact(d, f) (the exact read of f at depth d), reveals(s) (the exact read of each coordinate at its start) and the flow entropy ent_c(f) = Q_c(none, 0, exact(1, f)) are those of PressureLawsAndTaggedPackets §§1.6 and 1.7; the flow laws are those of PressureLawsAndTaggedPackets §1.8. For a test t and a real x, t shifted by x adds x to the depth of every read, and s + x adds x to every start. A test is *exact* if all its reads are exact reads. The flow entropy is a cost of the flow, not a Shannon entropy.
- **Setups, desks, tags.** Setups P over F, desks x on finite nonempty alphabets α, the entropy H_x(f) of a map f on α, e_x = H_x(id), the height ht_x, tickets t (an exact test t_σ on α for each σ ∈ Arch F), liquid_x(t), Dom, Carries, Vanish_x, the simple tag Tag_x(b, f) and PowerTag(κ, b, m, x, f) are those of PressureLawsAndTaggedPackets §1.9; batches, Tagged(κ, b, m), Cube(w) and excess(b, m) those of PressureLawsAndTaggedPackets §1.10; worlds, Tag_w and forward worlds those of PressureLawsAndTaggedPackets §1.5. A ticket pulled back along π : β → α is (t∘π)_σ = t_σ∘π; Cube(w) of y ∈ O_K means |har_σ(y)| ≤ e^w/2 for every σ (PressureLawsAndTaggedPackets §2.9).
- **The ledger's quantities.** For an exact test t on α, the *cold cost* is cold_x(t) = Q_x(none, 0, t), the cost of the one-desk context of x (PressureLawsAndTaggedPackets §1.7), so that cold_x(exact(1, f)) = H_x(f). postage(d) = wt_F Σ_σ d_σ for d : Arch F → ℝ, and stamp(d, f) is the ticket σ ↦ exact(d_σ, f).
- **Lanes, marks, cubes.** For a finite nonempty lane set N and X : α → N → O_K: Mark(κ, b, m, x, X) means PowerTag(κ, b, m, x, X(·)(l)) for every lane l; Cubic(w, X) means that every entry X(a)(l) has Cube(w); join(X, Y)(a, b) = X(a) + Y(b) for X : α → A, Y : β → A into an abelian group. A batch is written (x, X), a desk and an injective signal, and then e_x, ht_x are the entropy and the height of the desk. For a batch named by one letter y, e_y and h_y are its entropy and height per lane (the e and h of PressureLawsAndTaggedPackets §1.10) and e^desk_y, ht_y those of its desk, so that #N·e_y = e^desk_y and #N·h_y = ht_y. Sealed(κ, b, m, w) of a batch means Mark of its signal and Cubic(w), that is Tagged(κ, b, m) and Cube(w).
- **Pairs and regions.** A *pair* is a cost and a deficit, h = (x_h, d_h) ∈ ℝ²; a *region* R assigns to u, w ∈ ℝ a set R(u, w) of pairs. Inside 4.12 and 5.14 the letters h, h′, h″ and l, l′ denote pairs (the high and the low pair); heights are always written ht_x, h_y or h_t(x).
- **Letters with one meaning.** Maps between alphabets are π, ϖ; the price and the rate of a wing t are p_t and q_t, and p alone is the relative bandwidth of Soft (4.12) or a kite's price; the bid's width scale and multiplier are ν and B (3.9); the kite's parameter is τ; the lag parameter of the programme is Θ (the library's K), not the measure Λ of PressureLawsAndTaggedPackets §1.2; the depth of a free read in 3.8–3.9 is η. The library's names of predicates and quantities (Mark, Sealed, Holds, Out, Copy, Cubic, Overlap, Tape, Receipt, Refundable, Rig, Swap, Bid, Slim, Wing, Kite, Gap, Seeder, Exchange, AtWidth, Seed, Reach, Hard, Soft; cold, postage, stamp, join, combine, chest, roll, digit, gain, fuel, deficit, lot, drift, delay, starting, lag) are kept so that the later parts can cite them.
- **Words with other meanings.** Mark(κ, b, m, x, X) is not the marker of a stage of the family's gate calculus. A tape here is a sequence of reveals, not a tape of extras, and a shot is a desk with a reveal, not a shot of the family's flow calculus. Hard and Soft (4.12) are not the hard and soft modes of designs (PressureLawsAndTaggedPackets §2.10). A merge of desks (1.2(b), the library's pair(x, y)) is not a pair of 4.12. digit (4.11) is not a family of digits of the gate calculus. Exchange (4.12(a)) is a predicate on pairs; the seed exchange (5.14(d)) is a theorem producing one. Gap (5.14(b)) is a relation between wings; the quantity of the width lemma (4.12(c)) is called the slack.
- **Junk values.** B_A(s) of 4.12(a) is an infimum of reals, used only for okay sets A and s ≥ 0, where the values x_h + s(d_h + 1) for h ∈ A form a nonempty set bounded below by 0, so that the infimum is that of a nonempty set bounded below. In 4.11 the mirror divides by n^k with n ≥ 2.
- **Conventions with witnesses.** The cube has side e^w: over ℚ the chest at w = log 100 has 101 elements (1.4, Checks). The rate of a wing is q_t = (m/L)p_t ≤ p_t (3.10, Checks). The mirror scales by n^(i−k), not n^(k−i) (4.11, Checks). The scalarised objective is x + s(d + 1), not x + sd (4.12, Checks).

## Layer 0: consequences of the flow laws

This layer derives from the flow laws of PressureLawsAndTaggedPackets the facts on costs and on the flow entropy that the later layers use: invariance under a common shift of starts and depths, the growth of a cost under an added exact read, the calculus of the flow entropy, and its triangular law. These statements belong with the consequences of the flow laws that the family's plan gives to the first layer of PressureLawsAndTaggedPacketsPartIV; this roadmap states them, with their routes, because Layers 1 to 3 rest on them.

### 0.15 Consequences of the flow laws

Let a flow satisfy the flow laws (PressureLawsAndTaggedPackets §1.8); let c, c′ be contexts with desks indexed by I, I′, e_i the entropy of the i-th desk of c, v a place or none, s starts, t, u tests, Q = Q_c and ent = ent_c.

**Statement.**

(a) *Shift invariance.* Q(v, s + x, t shifted by x) = Q(v, s, t) for every real x.

(b) *Growth.* For starts s with every s_i ≥ 0, a test t, a map f on Ω_c and d ≥ 0: Q(v, s, t + exact(d, f)) ≤ Q(v, s, t) + d·ent(f). Hence, for finitely many maps f_j and depths d_j ≥ 0, Q(v, s, t + Σ_j exact(d_j, f_j)) ≤ Q(v, s, t) + Σ_j d_j·ent(f_j).

(c) *The flow entropy.* ent(h∘f) ≤ ent(f) for every map h, with equality when h is injective; a constant map has ent 0; ent((f_j)_j) ≤ Σ_j ent(f_j) for a finite family, in particular ent(y ↦ (f(y), g(y))) ≤ ent(f) + ent(g). On the product context c × c′: ent((y, y′) ↦ f(y)) = ent_c(f), and ent((y, y′) ↦ (f(y), g(y′))) = ent_c(f) + ent_c′(g).

(d) *Triangular law.* For an abelian group A, maps f : Ω_c → A and g : Ω_c′ → A and any map u on Ω_c′: ent_c(f) + ent_c′(u) ≤ ent_(c×c′)((y, y′) ↦ (f(y) + g(y′), u(y′))).

Route (T1). From the definitions of PressureLawsAndTaggedPackets §1.6: S ≤ S + T; S + T ≤ U exactly when S ≤ U and T ≤ U; pull-backs preserve ≤; exact(d, f) ≤ T exactly when T determines f at depth d, so exact(e, f) ≤ exact(d, f) for e ≤ d and exact(1, h∘f) ≤ exact(1, f); a read of a constant map lies below every test; a test all of whose depths are at most min_i s_i lies below reveals(s), which determines every map at those depths. Two facts on a convex φ : ℝ → ℝ (Mathlib `ConvexOn`): if φ is bounded above it is constant; and if φ is constant equal to κ on [x₀, ∞) with x₀ > 0, then κ ≤ φ(0).
- (a) x ↦ Q(v, s + x, t shifted by x) is convex by the convexity law of §1.8 with every start moving. With M at least every start and every depth of t, the test t shifted by x lies below reveals((M + x)_i), so by the monotonicity law and the reveal law (at starts s + x ≤ (M + x)_i, with test 0 and Q(v, ·, 0) = 0) its cost is at most Σ_i (M − s_i)e_i, a bound independent of x. A convex function on ℝ bounded above is constant.
- (b) First, Q(v, (E)_i, exact(E + x, f)) = Q(v, 0, exact(x, f)) ≤ x·ent(f) for every E and x ≥ 0, by (a) and the law Q(v, 0, exact(x, f)) ≤ x·ent(f) of §1.8. Next, φ(z) = Q(v, s, t + exact(z, f)) is convex in z (the convexity law with the starts fixed). Take E at least every start and every depth of t. For a ≥ 1, t + exact(ad, f) lies below reveals((E)_i) + exact(E + ad, f), so the monotonicity law, the reveal law at starts s ≤ (E)_i and the first step give φ(ad) ≤ ad·ent(f) + Σ_i (E − s_i)e_i. Convexity between 0 and ad gives φ(d) ≤ (1 − 1/a)φ(0) + d·ent(f) + Σ_i (E − s_i)e_i/a, and a → ∞ gives φ(d) ≤ φ(0) + d·ent(f). Finally φ(0) = Q(v, s, t), as exact(0, f) lies below reveals(s) when every s_i ≥ 0 and the monotonicity law applies in both directions. The finite sums follow by induction, each step at the test that the earlier steps produced.
- (c) ent(f) = Q(none, 0, exact(1, f)). The monotonicity law and exact(1, h∘f) ≤ exact(1, f) give ent(h∘f) ≤ ent(f); for injective h, f is a function of h∘f, so equality. A read of a constant map lies below the empty test, whose cost is 0, and costs are nonnegative (§1.8). exact(1, (f_j)_j) lies below Σ_j exact(1, f_j), which determines the family at depth 1, so (b) at depths 1, from t = 0, bounds the entropy of the family. On c × c′, the exact read at depth 1 of (y, y′) ↦ (f(y), g(y′)) and the sum of the pull-backs of exact(1, f) and exact(1, g) along the projections each lie below the other, and the product law of §1.8 gives ent_c(f) + ent_c′(g); with the empty test on c′, whose cost is 0, it gives ent_c(f) for (y, y′) ↦ f(y).
- (d) Let τ be the exact read at depth 1 of the identity of A; then τ∘(p − q) ≤ τ∘p + τ∘q for maps p, q into A, as the pair determines the difference. Step 1: if τ∘H lies below reveals(s), then Q(v, s, τ∘(F + H) + w) = Q(v, s, τ∘F + w) for every test w: τ∘F ≤ τ∘(F + H) + τ∘H and τ∘(F + H) ≤ τ∘F + τ∘(−H) with τ∘(−H) ≤ τ∘H, and the monotonicity law applies in both directions. Step 2: on c × c′ with starts (0, (x)_i) and x ≥ 1, τ∘(g∘pr₂) lies below the reveals, so Step 1 and the product law give Q(none, (0, (x)_i), τ∘(f ⊕ g) + u∘pr₂ shifted by x) = ent_c(f) + Q_c′(none, (x)_i, u shifted by x), which is ent_c(f) + ent_c′(u) by (a), where f ⊕ g is (y, y′) ↦ f(y) + g(y′) and u stands for exact(1, u). Step 3: the left side is a convex function of x (the convexity law with the starts of c′ moving), constant on [1, ∞) by Step 2, so its value at x = 0, which is ent_(c×c′) of (f ⊕ g, u∘pr₂) by the comparison of tests in (c), is at least ent_c(f) + ent_c′(u).

*Needs:* PressureLawsAndTaggedPackets §§1.6, 1.7 and 1.8; Mathlib `ConvexOn`.

(OAI26lib: RC/Flow/Motion.lean, Q_shift, Q_aligned, Q_growth, Q_add_le, ent_comp_le, ent_comp_eq, ent_const, ent_pair_le, ent_prod_fst, ent_prod, Q_pull_free, Q_free_snd, Q_triangular, ent_triangular; RC/Flow/TestLemmas.lean, the calculus of ≤ on tests.)

*Status:* T1.

**Checks.**

- *The depth factor.* For the context of one desk of entropy e > 0, the reveal law of PressureLawsAndTaggedPackets §1.8 (starts 0, depths 2) gives Q(v, 0, exact(2, id)) = 2e, and (b) at t = 0 bounds it by 2·ent(id) = 2e, with equality. A growth bound without the factor d would claim 2e ≤ e.
- *Nonnegative starts.* For the same desk at the start s = −1, the reveal law (starts −1 ≤ 0) gives Q(v, −1, exact(0, id)) = Q(v, 0, 0) + e = e, while Q(v, −1, 0) + 0·ent(id) = 0: (b) fails at d = 0 when a start is negative, which is why it asks s_i ≥ 0.
- *The second coordinate of the triangular law.* Take, for a setup with Grading, the fresh desk on a finite abelian group A with #A ≥ 2 (e = log #A, PressureLawsAndTaggedPackets §2.3, used by this Check only) twice, and f = g = u = id. The left side of (d) is 2 log #A; the right side is the entropy of the injective map (y, y′) ↦ (y + y′, y′), also 2 log #A by (c). Without the coordinate u(y′) the right side would be ent(y + y′) ≤ rangeLog = log #A < 2 log #A, so the law would fail.

### Examples

A desk read at depth 2 (0.15(b)); the fresh desk on a group taken twice (0.15(d)).

### Dependencies

0.15 needs PressureLawsAndTaggedPackets §§1.6, 1.7 and 1.8 and Mathlib `ConvexOn`.

## Layer 1: tags, desks, batches and chests

This layer extends the tag calculus of PressureLawsAndTaggedPackets to sums, constants, changes of field and overlapping bands; defines reveals and merges of desks as predicates, the relation Holds and the vanishing of functions, with the separation lemma for forward worlds; builds batches from images and reveals; and counts the integers of K in a cube.

### 1.1 The calculus of tags

Let x be a desk on α, f, g : α → O_K, b, c bands and m ∈ ℕ.

**Statement.**

(a) For a world w (PressureLawsAndTaggedPackets §1.5), a frame G, a set U, an embedding v : K → ℂ_p and n ∈ ℕ, the maps f with Tag_w(G, U, v, n, f) are closed under sums and differences. If α is finite, they are closed under multiplication by a constant of O_K, and, for ring maps j : K → K′ and v′ : K′ → ℂ_p with v′∘j = v, Tag_w(G, U, v, n, f) gives Tag_w(G, U, v′, n, j∘f).

(b) Vanish_x(f) gives PowerTag(κ, b, m, x, f). The maps f with PowerTag(κ, b, m, x, f) contain the constants and are closed under sums, differences, finite sums and multiplication by constants of O_K. PowerTag(κ, b, m, x, f) and Vanish_x(g − f) give PowerTag(κ, b, m, x, g). PowerTag passes from b to every c ⊆ b (PressureLawsAndTaggedPackets §1.9 has the bands strictly inside b and the lower orders). For ring maps j : K → K′ and κ′ : K′ → F with κ′∘j = κ, PowerTag(κ, b, m, x, f) gives PowerTag(κ′, b, m, x, j∘f). PowerTag(κ, b, 1, x, f) holds exactly when Tag_x(b, κ∘f). Under the world and tag rules (WAPI), for K Galois over ℚ, PowerTag(κ, b, m, x, f) and Carries(x, f; y, g) give PowerTag(κ, b, m, y, g).

(c) Overlap(b; l, r) means a_l = a_b, b_r = b_b and a_r < b_l. Under Overlap(b; l, r), PowerTag(κ, l, m, x, f) and PowerTag(κ, r, m, x, f) give PowerTag(κ, b, m, x, f); for batches, Tagged(κ, l, m) and Tagged(κ, r, m) give Tagged(κ, b, m).

(d) For a band b with b_b ≤ 2a_b, every ε > 0 and every y ∈ ℝ there are bands l, r with Overlap(b; l, r), b_c ≤ (3/2)a_c and ℓ_b ≤ 16ℓ_c for c = l, r, ℓ_l + ℓ_r ≤ ℓ_b + ε and (μ_l + μ_r)y ≤ μ_b(y + 1).

Route (T1).
- (a) A tag says that the projected signal (e^W_(G,U) ⊗ id)(signal f) lies in the n-th power of the ideal branch(v, 0) (PressureLawsAndTaggedPackets §§1.4 and 1.5). The projected signal is additive in f, which gives sums and differences. For α finite it is the finite sum over a ∈ α of the projection of the indicator of a tensored with f(a), so multiplying f by c multiplies it by 1 ⊗ c, an element of the ring; and the ring map y ⊗ c ↦ y ⊗ j(c) of W(A) ⊗ O_K into W(A) ⊗ O_K′ sends it to the projected signal of j∘f and commutes with the evaluations defining the branch ideals, so it maps branch(v′∘j, 0) into branch(v′, 0), and the n-th power of the first into the n-th power of the second (Mathlib `Ideal.pow_right_mono`).
- (b) If Vanish_x(f), the coordinates of the projected signal in an integral basis are projections of integer-valued functions of f, hence 0. A constant map vanishes: for a positive cell U and j ∈ ℤ, p^jU is a positive cell and does not contain 0, so for a map with constant value c in A_inf the j-th ghost component of its lifted projection is e_(G,p^jU)(ghost_j(c)·1) = ghost_j(c)·e_(G,p^jU)(1) = 0 by the unit law (scaled cells: PressureLawsAndTaggedPackets §1.1; the unit law and the lifted projections: PressureLawsAndTaggedPackets §§1.3 and 1.4); so constants carry every PowerTag. The closure properties are (a) at every place, frame and band inside b. A band inside c is inside b when c ⊆ b. At order 1, a tag on a cell U says that the evaluation of the projected signal at ghost index 0 vanishes; branch(v, 0) is the kernel of that evaluation and the lifted projection commutes with ghost_0 (PressureLawsAndTaggedPackets §1.4), so the condition depends on f only through κ∘f. Transport along Carries is the tag rule (PressureLawsAndTaggedPackets §2.1) on slab cells.
- (c) Fix z with a_r < z < b_l. A band j inside b is inside r if z ≤ a_j and inside l if b_j ≤ z. Otherwise the cut law at q₁ = z (PressureLawsAndTaggedPackets §1.3, for the lifted projections by PressureLawsAndTaggedPackets §1.4) writes the projected signal of the slab of j as the sum of those of the slabs of (a_j, z), inside l, and (z, b_j), inside r, and a power of an ideal is closed under sums.
- (d) Take l = (a_b, (a_b + b_b)/2) and r = (t, b_b) with (2/3)b_b < t < (a_b + b_b)/2, an interval that is nonempty because b_b < 3a_b. Both ratios are at most 3/2 because b_b ≤ 2a_b. For every band, (b − a)/b ≤ ℓ ≤ (b − a)/a (Mathlib `Real.one_sub_inv_le_log_of_pos`, `Real.log_le_sub_one_of_pos`); so ℓ_b ≤ (b_b − a_b)/a_b, while both halves have length at least (b_b − a_b)/2 and upper end at most 2a_b, hence ℓ_c ≥ (b_b − a_b)/(4a_b). The last two inequalities hold for t close to (a_b + b_b)/2, by continuity of log and of 1/t there: at t = (a_b + b_b)/2 the logarithmic lengths add to ℓ_b and the μ's to μ_b.

*Needs:* PressureLawsAndTaggedPackets §§1.1, 1.3, 1.4, 1.5, 1.9 and 2.1; Mathlib `Ideal.pow_right_mono`, `Real.one_sub_inv_le_log_of_pos`, `Real.log_le_sub_one_of_pos`.

(OAI26lib: SP/World.lean, Tag.add, Tag.sub, Tag.mul_const, Tag.map; SP/PowerTag.lean, Vanish.powerTag, PowerTag.carry, narrow, const, add, sub, of_vanish_sub, mul_const, sum, map, one_iff; SP/Overlap.lean, Overlap, Overlap.tag, Overlap.batch, HalfBand, split_band.)

*Status:* T1.

**Checks.**

- *An overlap and a gap.* For b = (1, 2), the bands l = (1, 1.5) and r = (1.45, 2) satisfy Overlap(b; l, r). The bands (1, 1.4) and (1.5, 2) do not: the band (1.35, 1.55) is inside b but inside neither, which is why (c) asks a_r < b_l.
- *The split of (1, 2).* With l = (1, 1.5) and r = (1.45, 2): ℓ_l + ℓ_r ≈ 0.4055 + 0.3216 = 0.7270 against ℓ_b ≈ 0.6931, so ε ≈ 0.034 is reached; at r = (1.499, 2) the sum is ≈ 0.6938. The ratios are 1.5 and ≈ 1.379, and 16ℓ_r ≈ 5.145 ≥ ℓ_b. For y = 10, (μ_l + μ_r)y ≈ (0.3333 + 0.1897)·10 = 5.230 ≤ μ_b·11 = 5.5.

### 1.2 Reveals, merges, holding and vanishing

Assume Grading (PressureLawsAndTaggedPackets §2.3) where a clause says so.

**Statement.**

(a) *Reveals.* A reveal of f : α → A on x is a pair (k, r) of a desk k on α and a real r such that (k, r) is a kernel of (x, f) in the sense of Grading's kernel clause and, for every ε > 0, (x, f) has a block for r and ε in the sense of Grading's block clause; statements quantify over reveals. Under Grading, every (x, f) has a reveal, and every reveal (k, r) of f on x has Dom(k, id; x, id), Carries(x, id; k, id), e_k = e_x − H_x(f), Vanish_k(f), r ≥ 0, liquid_k(t) + r ≤ liquid_x(t) for every ticket t (so ht_k + r ≤ ht_x), and d·H_x(f) + cold_k(t) ≤ cold_x(t + exact(d, f)) for d ≥ 0 and every exact test t.

(b) *Merges.* For desks x on α and y on β, a merge of x and y is a desk z on α × β for which the merge clause of Grading holds for the context of the two desks: the desk of each coordinate carries the identity into z along that coordinate, H_z is the ent of that context, the costs of z with every spectator context equal those of the two desks with it, and liquid_z(σ ↦ t_σ∘pr₁ + u_σ∘pr₂) ≤ liquid_x(t) + liquid_y(u); a product of a finite family of desks z_i on A_i is defined in the same way on Π_i A_i. Under Grading, x and y have a merge z, and every merge has Carries(x, id; z, pr₁), Carries(y, id; z, pr₂), e_z = e_x + e_y, H_z(f∘pr₁) = H_x(f), H_z(g∘pr₂) = H_y(g), liquid_z(σ ↦ t_σ∘pr₁ + u_σ∘pr₂) ≤ liquid_x(t) + liquid_y(u), and so ht_z ≤ ht_x + ht_y. A finite family of desks z_i on A_i has a product, and every product has Carries(z_i, id; product, evaluation at i), height at most Σ_i ht_(z_i) and entropy Σ_i e_(z_i).

(c) *Holding.* Holds(x, y, π), for desks x on α, y on β and π : β → α, means Carries(x, id; y, π) and H_y(f∘π) ≤ H_x(f) for every map f on α. Holds is reflexive and composes (Holds(x, y, π) and Holds(y, z, ϖ) give Holds(x, z, π∘ϖ)); Holds(x, y, π) gives Carries(x, f; y, f∘π) for every f, and Vanish_y(f∘π) from Vanish_x(f). Under Laws, Carries(x, id; y, π) and Dom(y, π; x, id) give Holds(x, y, π); hence Holds(x, k, id) for the desk k of a reveal of a map on x, Holds(x, y, π) from Upgrade(x, y, π, c) (PressureLawsAndTaggedPackets §2.9), and Holds(x, z, pr₁), Holds(y, z, pr₂) for every merge z of x and y.

(c′) The clauses of (c) that assume Laws hold under Grading; (c) under Laws follows, Laws containing Grading.

(d) *Vanishing.* A map f : α → β vanishes on a world w on α if proj_(G,U)(l∘f) = 0 for every frame G, every positive cell U and every l : β → A_inf (PressureLawsAndTaggedPackets §§1.1 and 1.5).
(i) If Vanish_x(f) and g(a) = g(a′) whenever f(a) = f(a′), then Vanish_x(g).
(ii) *Finite interpolation.* Let k be a field, α a finite set and M a k-subalgebra of the k-valued functions on α. A function f : α → k such that any two points a, a′ with f(a) ≠ f(a′) are separated by some member of M lies in M.
(iii) *Separation.* For a forward world w on a finite α (PressureLawsAndTaggedPackets §1.5), a map f : α → β vanishes on w as soon as, for every frame G and all a, a′ with f(a) ≠ f(a′), some g : α → ℤ has g(a) ≠ g(a′) and proj_(G,U)(g) = 0 on every positive cell U.
(iv) Under Probing (PressureLawsAndTaggedPackets §2.2), Vanish_x(f) and Vanish_x(g) give Vanish_x(a ↦ (f(a), g(a))), and Vanish_x of every coordinate of a family of maps (indexed by any set) gives Vanish_x of the family.
(v) Under Probing and Grading, Vanish_x(f) gives H_x(f) = 0; so Vanish_x(id) gives e_x = 0.

When M separates all points of α, (ii) is the finite discrete case of Tau Ceti's `LocallyConstant.exists_mem_subalgebra_eqOn_indicator_of_separatesPoints` (every indicator of a subset, hence every function, lies in M); (ii) asks only that the pairs f distinguishes be separated, and that lemma gives it again on the quotient of α by the relation "no member of M separates a and a′", on which f and the members of M are defined.

Route.
- (a) (T1) Grading's kernel and block clauses give existence. The listed facts are the kernel clause; the ticket bound is its budget at depths d_σ = 0 with the empty request, whose rebate is 0, followed by Grading's monotonicity of tickets, since exact(0, f) ≤ exact(0, id).
- (b) (T1) Grading's merge clause for the two-desk context and for the context of the family gives H_z = ent_c. The product clause of 0.15(c) gives H_z(f∘pr₁) = H_x(f), H_z(g∘pr₂) = H_y(g) and e_z = ent_c((pr₁, pr₂)) = e_x + e_y, and for a finite family the same by induction. The height bound is the ticket bound at zero tickets.
- (c) (T1) Carries along the identity composes (PressureLawsAndTaggedPackets §1.9); vanishing passes along Carries. Dom's clause with the trivial spectator, composed with f, gives H_y(f∘π) ≤ H_x(f) (PressureLawsAndTaggedPackets §1.7 with the flow laws of PressureLawsAndTaggedPackets §1.8, which Grading contains). The kernel of a reveal and an upgrade carry Carries and Dom; the merge equalities of (b) give the two projections. (c′) is the same route.
- (d)(i) (T1) g is a function of f on α, and Vanish passes to functions of the vanishing map.
- (d)(ii) (T1) Build, by induction on a finite subset s ⊆ α, a member of M agreeing with f on s. If one agrees on s and not at a new point a, then for each a′ ∈ s some t ∈ M has t(a) ≠ t(a′) (the separating member if f(a) ≠ f(a′), and the member already built otherwise), and (t − t(a′))/(t(a) − t(a′)) is a member of M equal to 1 at a and 0 at a′. Adding to the member already built (f(a) − its value at a) times the product of these over a′ ∈ s corrects it at a and keeps it on s.
- (d)(iii) (T2, the library's steps). Fix a frame G. The elements y of the signal model with e_(G,U)(y) = 0 on every cell U inside some {q₁ < c} with c < 0 form a subalgebra, and so do those that moreover have e_(G,U)(y) = 0 on every positive cell. For a product and a positive cell inside {c < q₁ < c′}, each factor is cut at q₁ = c/2 (the cut law); a right piece is supported to the right of every level, so its product with the other factor, supported in {q₁ > −1}, lies to the right of the cell, and the product of the two left pieces lies in {q₁ < c}, by the product rule of PressureLawsAndTaggedPackets §1.3. By (ii) a subalgebra of the functions on a finite set contains every function whose values it separates. Forwardness puts val(h) in the first subalgebra for every h : α → ℂ_p, and the hypothesis puts val(g) in the second; so val(ghost_j∘l∘f) lies in the second for every l and j, and by PressureLawsAndTaggedPackets §1.4 the j-th ghost component of proj_(G,U)(l∘f) is its projection to p^j·U, a positive cell.
- (d)(iv) (T1 given (iii)) Two values of (f, g), or of a family, differ in one coordinate; the indicator of a value of that coordinate separates them and has zero projections because the coordinate vanishes. The worlds of a desk are forward under Probing.
- (d)(v) (T1) Grading's image desk y of (x, f) has e_y = H_x(f) and Carries(x, f; y, inclusion), so the inclusion vanishes on the world of y at a place; a vanishing map is quiet (its projections are 0, which has every depth), and the identity of the range is a function of the inclusion, so that world is quiet along the identity, and Probing's quiet law gives e_y = 0. One finite place suffices, and every number field has one.

*Needs:* §0.15; PressureLawsAndTaggedPackets §§1.1, 1.3, 1.4, 1.5, 1.7, 1.8, 1.9, 2.2, 2.3, 2.5 and 2.9; Mathlib `Subalgebra`.

(OAI26lib: SP/Desk.lean, Reveal, Desk.pair, carry_fst, carry_snd, e_pair, H_fst, H_snd, liquid_pair, ht_pair, Desk.pi, carry_pi, ht_pi, e_pi; SP/Holds.lean, Holds, refl, comp, signal, gone, of_dom, fst, snd, Reveal.holds, Vanish.entails, Vanish.e_zero; RC/DeskTheory/Core.lean, Kernel.liquid, Kernel.liquid', Kernel.ht', Dom.le_ent; RC/DeskTheory/Vanish.lean, mem_of_sep, ups, statics, vanish_of_sep, Vanish.prod, vanish_pi, H_zero_of_vanish, Vanish.H_zero.)

*Status:* definitions; (a)–(c′), (d)(i), (ii), (iv), (v) T1; (d)(iii) T2.

**Checks.**

- *Interpolation needs a field.* Over ℤ the subring of ℤ × ℤ (functions on two points) generated by (1, 1) and (0, 2) separates the two points but does not contain (0, 1); over ℚ the same generators give everything, as (ii) says, since (0, 1) = (1/2)·(0, 2).
- *Interpolation separates only what f distinguishes.* On the three points {1, 2, 3}, let M be the functions with equal values at 1 and 2, a subalgebra that does not separate 1 from 2, so that the point-separating case does not apply. The function (1, 1, 0) lies in M, as (ii) says: the pairs it distinguishes, {1, 3} and {2, 3}, are separated by M. The function (1, 0, 0) distinguishes 1 from 2, the hypothesis of (ii) fails, and it is not in M.
- *The two subalgebras of (iii).* For the point model of PressureLawsAndTaggedPackets §1.3 every projection to a cell not containing 0 vanishes, so every world over it is forward and every map vanishes on it; (iii) then holds with any separating g, and (v) gives e = 0 for desks whose worlds are point models.

### 1.3 Batches from images and reveals; sealed batches

Assume Grading; let I, J be finite nonempty sets and f : α → I → O_K.

**Statement.**

(a) Out(x, f, E, H; y), for a batch y, means: each lane j of y has some i ∈ I with Carries(x, f(·)(i); y, the j-th coordinate of the signal of y); every entry of the signal of y is an entry f(a)(i) of f; e_y = E; and h_y ≤ H. Copy(x′, y) means Out(x′, signal of x′, e_x′, h_x′; y). Under WAPI, for K Galois, Out(x, f, E, H; y) and PowerTag(κ, b, m, x, f(·)(i)) for every i give Tagged(κ, b, m) of y; Out(x, f, E, H; y) and Cube(w) of every entry of f give Cube(w) of y.

(b) *Spread.* For a batch x and a bijection from I onto (lanes of x) × J, every product of #J copies of the desk of x, with the signal read through the bijection, is a batch with lanes I, and Copy(x, it).

(c) *Image.* x and f give a batch y with lanes I, Out(x, f, H_x(f)/#I, ht_x/#I; y), Carries(x, f; y, the signal of y), and every value of the signal of y (a map I → O_K) equal to f(a) for some a. *Out of a reveal:* a reveal (k, r) of f on x and ε > 0 give a batch y, with lanes the product of a block index set and I, with Out(x, f, H_x(f)/#I, r/#I + ε; y).

(d) Under Harvest (PressureLawsAndTaggedPackets §2.6), for K Galois, every batch with Tagged(κ, b, m) has excess(b, m) ≥ 0. Mark(κ, b, m, x, ·) is closed under sums and differences, passes to every c ⊆ b and holds for vanishing maps. Under WAPI and Laws, for K Galois: Mark(κ, b, m, x, X) passes along Holds(x, y, π) to X∘π, and Mark(κ, b, m, x, X) and Mark(κ, b, m, y, Y) give Mark(κ, b, m, z, join(X, Y)) on every merge z of x and y; Mark(κ, b, m, x, X) and Cubic(w, X) give a Sealed(κ, b, m, w) batch y with #N·e_y = H_x(X) and #N·h_y ≤ ht_x; and, for a reveal (k, r) of X and ε > 0, one with #N·e_y = H_x(X) and #N·h_y ≤ r + ε (for a given reveal this clause uses WAPI and K Galois only, neither Laws nor Grading); under Harvest, (mμ_b/n_K)·H_x(X) ≤ r.

(e) For a batch y with lanes N: #N·e_y = e^desk_y, #N·h_y = ht_y and #N·excess_y(b, m) = ht_y − (mμ_b/n_K)e^desk_y; Copy(x, y) gives excess_y(b, m) ≤ excess_x(b, m).

Route (T1).
- (a) 1.1(b) along each carry; the cube by the entry condition of Out.
- (b) 1.2(b): the product has entropy #J·e_x and height at most #J·ht_x over #J times the lanes of x, with a carry from each copy.
- (c) Grading's image desk on the range of f with the inclusion as signal. The block of a reveal, at slack ε·#I, is a desk on (block index) → range f with e = #(block index)·H_x(f), height at most #(block index)(r + ε·#I) and a carry from each copy.
- (d) Harvest with one entry (the identity colour, b, m) through κ, in its clause for a Galois field mapped into the field of the setup, gives (mμ_b/n_K)·H_x(signal) ≤ ht_x, and H_x(signal) = e_x for an injective signal; divide by the number of lanes. Mark's laws are 1.1(b) lane by lane; along Holds by 1.1(b) and 1.2(c); on a merge by 1.2(c) for the two projections and sums. The sealed batches are the image and reveal batches of (c), tagged by (a). The bound for a reveal: the reveal batches for every ε > 0 have excess ≥ 0, and ε → 0.
- (e) Unfold the per-lane quantities; Copy keeps e and does not raise h.

*Needs:* §§1.1 and 1.2; PressureLawsAndTaggedPackets §§1.9, 1.10, 2.1, 2.3, 2.5 and 2.6; Mathlib `IsGalois`.

(OAI26lib: SP/Batches.lean, Batch.On, Out, Copy, Out.tagged, Out.cube, spread, copy_spread, Tagged.harvest, Desk.image_batch, Reveal.out; SP/Sealed.lean, Mark, Sealed, Mark.add, Mark.sub, Mark.blank, Mark.narrow, Mark.holds, Mark.joined, Mark.image, Mark.batch, Mark.harvest, Sealed.copy, lane_e, lane_h, lane_excess, copy_excess.)

*Status:* definitions; (a)–(e) T1.

**Checks.**

- *Per lane against per desk.* A batch with three lanes, desk entropy 6 and desk height 3 has e = 2 and h = 1, so excess(b, m) = 1 − 2mμ_b/n_K and 3·excess(b, m) = 3 − 6mμ_b/n_K, as (e) says. Mixing the per-lane height with the desk entropy would give 1 − 6mμ_b/n_K, three times the tag term.
- *A spread is a copy.* For a spread over #J = 2 copies, e and h per lane are those of x: the entropy 2·e^desk_x and the height at most 2·ht_x are divided among twice the lanes.

### 1.4 Chests

**Statement.** Cubic(w, X) is as in the Conventions.

(a) Under Laws, H_x(f) ≤ log #A for f : α → A with A finite, and H_x(f) ≤ #N·log #s for f : α → N → A with all entries in a finite set s.

(b) chest(K, w) is the set of y ∈ O_K with Cube(w). If 4r_K ≤ e^w, chest(K, w) is finite and nonempty and |log #chest(K, w) − n_K(w − R_K/2)| ≤ n_K·4r_K/e^w.

(c) Under Laws, Cubic(w, X) and 4r_K ≤ e^w give H_x(X) ≤ #N·n_K(w − R_K/2 + 4r_K/e^w). Cubic is stable under composition with maps of alphabets, increase of w and negation; Cubic(u, X), Cubic(v, Y) and e^u + e^v ≤ e^w give Cubic(w, X + Y) and Cubic(w, join(X, Y)).

(d) Under Laws, every finite nonempty s ⊆ O_K and finite nonempty N carry a batch (x, X) with lanes N, entries in s, e_x = #N·log #s and ht_x = 0, a *full batch*; for s = chest(K, w) with 4r_K ≤ e^w it has Cubic(w).

Route (T1).
- (a) H_x(f) ≤ rangeLog f (PressureLawsAndTaggedPackets §1.8), and f factors through s^N.
- (b) PressureLawsAndTaggedPackets §2.12 fixes a fundamental domain T of the Hartley vectors of O_K in ℝ^(Arch K), of volume |d_K|^(1/2) = e^(n_K R_K/2) and inside the closed sup-ball of radius r_K: the translates har(y) + T, y ∈ O_K, are pairwise disjoint and cover ℝ^(Arch K). For y in the chest these translates lie in the cube of side e^w + 2r_K about 0, so every finite subset of the chest has at most (e^w + 2r_K)^(n_K)/|d_K|^(1/2) elements (Mathlib `MeasureTheory.measure_biUnion_finset`, `MeasureTheory.measure_mono`, `Real.volume_pi_closedBall`): the chest is finite, and log(1 + 2r_K/e^w) ≤ 2r_K/e^w (Mathlib `Real.log_le_sub_one_of_pos`) gives log #chest ≤ n_K(w − R_K/2 + 2r_K/e^w). Conversely every point z of the cube of side e^w − 2r_K about 0, which is positive as 4r_K ≤ e^w, lies in har(y) + T for some y ∈ O_K, and |har_σ(y)| ≤ |z_σ| + r_K ≤ e^w/2, so y lies in the chest; hence (e^w − 2r_K)^(n_K) ≤ #chest·|d_K|^(1/2) (Mathlib `MeasureTheory.measure_biUnion_finset_le`), and log(1 − u) ≥ −u/(1 − u) ≥ −2u at u = 2r_K/e^w ≤ 1/2 (Mathlib `Real.one_sub_inv_le_log_of_pos`) gives log #chest ≥ n_K(w − R_K/2 − 4r_K/e^w). The chest contains 0.
- (c) (a) with s the chest and (b); the triangle inequality for har_σ.
- (d) Grading's fresh desk on s^N (PressureLawsAndTaggedPackets §2.3) with the identity as signal.

*Needs:* PressureLawsAndTaggedPackets §§1.8, 1.10, 2.3, 2.5, 2.9 and 2.12; Mathlib `MeasureTheory.measure_biUnion_finset`, `MeasureTheory.measure_biUnion_finset_le`, `MeasureTheory.measure_mono`, `Real.volume_pi_closedBall`, `Real.log_le_sub_one_of_pos`, `Real.one_sub_inv_le_log_of_pos`.

(OAI26lib: SP/Chest.lean, alphabet_cap, H_cap, H_support, Cubic, chest, mem_chest, chest_exp, Cubic.comp, mono, neg, add, joined, cap, full, full_cube; RC/Analytic/Box.lean, box_upper, box_lower, box_exp, ball_exp.)

*Status:* definitions; (a)–(d) T1.

**Checks.**

- *The scale of the cube.* Over ℚ (n = 1, R = 0, and 1 ≤ r_ℚ ≤ 2 by the definition of PressureLawsAndTaggedPackets §2.12) at w = log 100, chest(ℚ, w) = {−50, …, 50} has 101 elements, and log 101 − log 100 ≈ 0.00995 ≤ 4r_ℚ/100. Reading Cube(w) as |y| ≤ e^w would give 201 elements and a discrepancy log 2.01 ≈ 0.698 > 0.08, outside (b).

### Examples

The overlap of (1, 1.5) and (1.45, 2) inside (1, 2) and the split of (1, 2) (1.1); interpolation over ℚ against ℤ (1.2); the spread over two copies (1.3); the chest of ℚ at width log 100 (1.4).

### Dependencies

1.1 needs PressureLawsAndTaggedPackets §§1.1, 1.3, 1.4, 1.5, 1.9 and 2.1. 1.2 needs 0.15 and PressureLawsAndTaggedPackets §§1.1, 1.3, 1.4, 1.5, 1.7, 1.8, 1.9, 2.2, 2.3, 2.5 and 2.9. 1.3 needs 1.1, 1.2 and PressureLawsAndTaggedPackets §§1.9, 1.10, 2.1, 2.3, 2.5 and 2.6. 1.4 needs PressureLawsAndTaggedPackets §§1.8, 1.10, 2.3, 2.5, 2.9 and 2.12.

## Layer 2: the ledger: cold costs, tapes, receipts and docks

Assume Laws (PressureLawsAndTaggedPackets §2.5). This layer prices exact reads at the cold cost, assembles reveals of several maps into tapes, defines receipts and refundable mail, and docks finitely many order-one tags at a bounded loss of entropy.

### 2.5 Cold costs, stamps and tapes

**Statement.** cold_x, postage and stamp are as in the Conventions.

(a) cold_x(0) = 0; cold_x is monotone; cold_x(t + exact(d, f)) ≤ cold_x(t) + d·H_x(f) for d ≥ 0, hence the same for finite sums of exact reads; for a desk x given by Grading's merge clause for a context c, cold_x(t) = Q_c(none, 0, t); for every merge z of x and y, cold_z(t∘pr₂) = cold_y(t). For a reveal (k, r) of f on x, a ticket t and depths d_σ ≥ 0: liquid_k(t) + r + postage(d)·H_x(f) ≤ liquid_x(t + stamp(d, f)).

(b) A *shot* S of f : α → W is a desk on α with a reveal of f on it; its entropy is e(S) = H(f) on that desk and its price r(S) is the price of the reveal. For maps f_i : α → W_i (i ∈ I) and a finite s ⊆ I, a *tape* of (x, s, f) is: a shot S_i of every f_i, with Holds(x, desk of S_i, id); and a desk k with Holds(x, k, id), Vanish_k(f_i) for i ∈ s, e_k + Σ_(i∈s) e(S_i) = e_x, ht_k + Σ_(i∈s) r(S_i) ≤ ht_x, liquid_k(t) + Σ_(i∈s) postage(d_i)·e(S_i) ≤ liquid_x(t + Σ_(i∈s) stamp(d_i, f_i)) for tickets t and depths d_i ≥ 0, and cold_k(t) + Σ_(i∈s) d_i·e(S_i) ≤ cold_x(t + Σ_(i∈s) exact(d_i, f_i)) for exact t and d_i ≥ 0. Every (x, s, f) has a tape.

Route (T1).
- (a) cold_x(0) = 0 and monotonicity are the flow laws (PressureLawsAndTaggedPackets §1.8; t ≤ u gives t ≤ u + reveals(0) by PressureLawsAndTaggedPackets §1.6). The bound for d ≥ 0 is the growth bound 0.15(b) for the one-desk context of x, and the finite sums are its second clause. For a desk given by Grading's merge clause for a context c, that clause with the empty spectator gives cold_x = Q_c(none, 0, ·). For a merge z of x and y, the same clause and the product law of §1.8 give cold_z(t∘pr₂) = Q_x(none, 0, 0) + cold_y(t) = cold_y(t). The stamped bound is the kernel's budget with the empty request (PressureLawsAndTaggedPackets §2.3).
- (b) Induction on s: reveal the next f_i on the desk k of the previous step (1.2(a)); the kernel's entropy clause, budget, stamped budget and cold clause add the new terms; Holds composes and carries vanishing (1.2(c)).

*Needs:* §§0.15 and 1.2; PressureLawsAndTaggedPackets §§1.6, 1.7, 1.8, 2.3 and 2.5.

(OAI26lib: SP/Tariff.lean, cold, cold_zero, cold_mono, cold_add, cold_sum, cold_merge, cold_snd, postage, stamp, stamp_budget; SP/Tape.lean, Shot, Shot.e, Shot.r, Tape, Tape.make.)

*Status:* definitions; (a), (b) T1.

**Checks.**

- *The cold cost of one exact read is linear in its depth.* For d ≥ 0, (a) at t = 0 gives cold_x(exact(d, f)) ≤ d·H_x(f), and 1.2(a) at t = 0, with cold_k(0) = 0, gives d·H_x(f) ≤ cold_x(exact(d, f)); so cold_x(exact(d, f)) = d·H_x(f), and at d = 1 this is the definition of H_x(f). A cold cost that ignored the depth (the value H_x(f) at every d > 0) would break the bound of (a) at d = 1/2 whenever H_x(f) > 0.

### 2.6 Receipts, refundable mail and tickets

**Statement.**

(a) For mail : α → A, a ticket and ρ ∈ ℝ, a *receipt* for (x, mail, ticket, ρ) is a desk k and a real income with Holds(x, k, id), Vanish_k(mail), e_k + income = e_x, ht_k + ρ·income ≤ liquid_x(ticket), and cold_k(t) + d·income ≤ cold_x(t + exact(d, mail)) for exact t and d ≥ 0. *Refundable(mail, ticket, ρ)* means that every desk y on β and every π : β → α have a receipt for (y, mail∘π, ticket∘π, ρ). A receipt has income ≤ H_x(mail). Refundable(mail, ticket, ρ) passes to (mail∘π, ticket∘π, ρ); Refundable(mail, 0, 0) holds. If post_j : A → W_j (J finite) are jointly injective and d_j : Arch F → [0, ∞) have postage(d_j) = ρ and, for all j and σ, d_j(σ) = 0 or exact(d_j(σ), post_j∘mail) ≤ ticket_σ, then Refundable(mail, ticket, ρ).

(b) *Decoding.* If every desk z with Carries(x, id; z, id) and Vanish_z(X) has e_z = 0, then H_x(X) = e_x; in particular Vanish_x(R) with a ↦ (X(a), R(a)) injective gives H_x(X) = e_x. *Equip.* Upgrade(x, y, π, c) (PressureLawsAndTaggedPackets §2.9), Refundable(mail, ticket, ρ) on α and sensors s_i : α → V (I finite) with a ↦ (mail(a), (s_i(a))_i) injective give Refundable(mail∘π, ticket∘π, ρ), and Vanish_z(ϖ) for every desk z and map ϖ with Carries(y, id; z, ϖ), Vanish_z(mail∘π∘ϖ) and Vanish_z(s_i∘π∘ϖ) for all i. *Cold cap.* D, u ≥ 0, d_i ≥ 0, u·H_x(mail) ≤ M, u·H_x(X_i) ≤ v_i and t ≤ exact(D, mail) + Σ_i exact(d_i, X_i) give u·cold_x(t) ≤ DM + Σ_i d_i v_i.

Route (T1).
- (a) The cap is the cold clause at t = 0 and d = 1 (2.5(a)). Pull-back: a receipt for (y, mail∘π∘ϖ, ...) is one for the composite. Refundable(mail, 0, 0): the reveal of mail∘π (1.2(a)), with income its entropy. Assembly: a tape of the messages post_j∘mail∘π (2.5(b)); its desk kills each message, hence the joint message, hence mail∘π, which is a function of it (1.2(d)(i), (iv)); the stamped clause with postage ρ and Grading's monotonicity of tickets give the refund; the tape's cold clause at equal depths d, with exact(d, post_j∘mail∘π) ≤ exact(d, mail∘π) and the monotonicity of cold, gives the receipt's cold clause.
- (b) Decoding: the kernel of a reveal of X (1.2(a)) has Carries(x, id; k, id), Vanish_k(X) and e_k = e_x − H_x(X), so the hypothesis gives H_x(X) = e_x. With R: H_x(X) ≥ H_x(X, R) − H_x(R) by the bound for pairs of 0.15(c), H_x(X, R) = e_x as (X, R) is injective (0.15(c)), and H_x(R) = 0 (1.2(d)(v)). Equip: the refund passes to mail∘π by (a); the clearing clause is the upgrade's vanishing clause applied to π∘ϖ, which is a function of the vanishing joint message (1.2(d)(i), (iv)). Cold cap: 2.5(a).

*Needs:* §§0.15, 1.2 and 2.5; PressureLawsAndTaggedPackets §§2.3, 2.5 and 2.9.

(OAI26lib: SP/Parcel.lean, Receipt, Receipt.cap, prior, Refundable, Refundable.comp, Refundable.zero, Refundable.assemble; SP/Ticketed.lean, full_signal, upgrade_holds, equip, cold_cap; SP/Shift.lean, H_determine.)

*Status:* definitions; (a), (b) T1.

**Checks.**

- *Rate zero needs no ticket; a positive rate does.* Refundable(mail, 0, 0) holds for every mail: the reveal of mail∘π gives ht_k + 0·income ≤ ht_y = liquid_y(0). On an alphabet α with at least two points, Refundable(id, 0, ρ) fails for every ρ > 0: take Grading's fresh desk y on two points (e_y = log 2, ht_y = 0) and an injective π into α; a receipt k for (y, π, 0, ρ) kills π, hence the identity of the two points (1.2(d)(i)), so e_k = 0 (1.2(d)(v)) and income = log 2, while ht_k + ρ·log 2 ≤ liquid_y(0) = 0 is impossible since ht_k ≥ 0.

### 2.7 Docks

**Statement.**

(a) H_x((f_i)_i) ≤ Σ_i H_x(f_i) for a finite family.

(b) Under WAPI, for K Galois: for a finite index set t, maps f_i : α → O_K and bands b_i, some y has Dom(y, id; x, id), Carries(x, id; y, id), e_x ≤ e_y + Σ_(i∈t) ℓ_(b_i) and PowerTag(κ, b_i, 1, y, f_i) for i ∈ t.

(c) If moreover f_i : α → N → O_K, b_(b_i) ≤ 2a_(b_i) and ε > 0, then for c_i = (a_(b_i), 2a_(b_i)e^δ) with δ = ε/(#t + 1) (so b_i ⊆ c_i, 2a_(c_i) < b_(c_i) and ℓ_(c_i) = log 2 + δ) some y has Dom(y, id; x, id), Carries(x, id; y, id), e_x ≤ e_y + #N(#t·log 2 + ε) and Mark(κ, c_i, 1, y, f_i) for i ∈ t.

Route (T1).
- (a) The bound for families of 0.15(c) on the one-desk context of x; equivalently 2.5(a) with unit depths, since exact(1, (f_i)_i) ≤ Σ_i exact(1, f_i).
- (b) Induction on t by the sensor clause of Sensors (PressureLawsAndTaggedPackets §2.5; its loss e_x − e_y ≤ ℓ_b), with 1.1(b) for the order-one tags and for carrying the earlier tags along the new carry.
- (c) (b) on t × N with the bands c_i: the loss is #t·#N·(log 2 + δ), and #t·δ ≤ ε.

*Needs:* §§0.15, 1.1 and 2.5; PressureLawsAndTaggedPackets §§2.1 and 2.5.

(OAI26lib: SP/Dock.lean, joint_cap, dock, land.)

*Status:* T1.

**Checks.**

- *The doubled band.* For b = (1, 2), t of one element and ε = 1: δ = 1/2 and c = (1, 2e^(1/2)) ≈ (1, 3.297), with ℓ_c = log 2 + 1/2 ≈ 1.193; b ⊆ c, and the loss bound #N(log 2 + 1) exceeds the actual #N(log 2 + 1/2).

### Examples

The reveal read at depth 1 (2.5); refunds at rate 0 (2.6); the doubled band of (1, 2) (2.7).

### Dependencies

2.5 needs 0.15, 1.2 and PressureLawsAndTaggedPackets §§1.6, 1.7, 1.8, 2.3 and 2.5. 2.6 needs 0.15, 1.2, 2.5 and PressureLawsAndTaggedPackets §§2.3, 2.5 and 2.9. 2.7 needs 0.15, 1.1, 2.5 and PressureLawsAndTaggedPackets §§2.1 and 2.5.

## Layer 3: swaps, bids and wings

Assume Laws; A is an abelian group. This layer defines the entropy of an independent sum, rigs and swaps with their exact balance of entropy, bids with their payout, and wings: a band rescaled by a power of 2 with a price, the cost and deficit of a batch for a wing, flights between widths, slim rigs and stains.

### 3.8 Independent sums, rigs and swaps

**Statement.**

(a) combine(x, X, y, Y), for desks x on α, y on β and X : α → A, Y : β → A, is ent_c(join(X, Y)) for the context c of the two desks (PressureLawsAndTaggedPackets §1.7). A *deck* of a flow is a context with starts and a map on its symbol set, taken up to reindexing the desks and to adjoining desks the map does not read, the flow's counterpart of a random variable; the sum of two decks is the deck of the product context with the sum of the maps. combine(x, X, y, Y) is the flow entropy of the sum of the decks given by x, start 0 and X and by y, start 0 and Y; no statement here uses decks. combine(x, X, y, Y) = H_z(join(X, Y)) for every merge z of x and y. combine is symmetric and at least H_x(X) and H_y(Y). *Ruzsa:* H_y(Y) + combine(x, X, z, Z) ≤ combine(x, X, y, Y) + combine(y, −Y, z, Z). Dom(x, X; y, Y) gives combine(x, X, z, Z) ≤ combine(y, Y, z, Z) and the same in the second slot. Vanish_z(V − U) gives H_z(U) ≤ H_z(V); so Vanish_y(Y − U) gives combine(x, X, y, U) ≤ combine(x, X, y, Y).

(b) A *rig* g is a desk y on β, a signal Y : β → A, a mail map on β, a ticket and ρ with Refundable(mail, ticket, ρ), and sensors s_i : β → V (I finite), such that every desk z with Carries(y, id; z, π), Vanish_z(mail∘π) and Vanish_z(s_i∘π) for all i has Vanish_z(π). Its test is test(D, d) = exact(D, mail) + Σ_i exact(d_i, s_i). A *standby* is (z, π) with Holds(y, z, π) and Vanish_z(mail∘π).

(b′) *The equipped rig.* In the setting of the equip clause of 2.6(b), (y, Y, mail∘π, ticket∘π, ρ, (s_i∘π)_i) is a rig for every Y : β → A.

(c) *Swaps.* A swap of (x, X), X injective, into a rig g is: a merge of x and y and a reveal of join(X, Y) on it, with desk k and price r; a receipt for (k, mail∘pr₂, ticket∘pr₂, ρ), with desk k′ and its income; and a tape of (k′, I, (s_i∘pr₂)_i), with shots S_i. Every (x, X) with X injective and every rig have a swap, and each shot's desk with pr₂ is a standby. *Balance:* the tape's desk has entropy 0, and combine(x, X, y, Y) + income + Σ_i e(S_i) = e_x + e_y; income ≤ H_y(mail). *Expense:* r + ρ·income + Σ_i r(S_i) ≤ ht_x + liquid_y(ticket). *Paid:* for η, D ≥ 0 and d_i ≥ 0, η·combine(x, X, y, Y) + D·income + Σ_i d_i·e(S_i) ≤ cold_z(test(D, d)∘pr₂ + exact(η, join(X, Y))) for the merge z of the swap, and, if Free(y, test(D, d), Y, η) (PressureLawsAndTaggedPackets §2.9), it is at most cold_y(test(D, d)) + η·e_x.

Route (T1).
- (a) The merge clause gives H_z = ent_c; symmetry is the invariance of costs under reindexing (PressureLawsAndTaggedPackets §1.8). The lower bounds: the triangular law 0.15(d) with u constant gives H_x(X) ≤ ent_c((join(X, Y), constant)) = combine(x, X, y, Y), a constant map having ent 0 and a pair with a constant coordinate being an injective function of the other (0.15(c)); symmetry gives the other. The Ruzsa inequality: let c be the context of the desks y, x and z; the triangular law 0.15(d) for the context of y and the context of x and z, with f = Y, g = X∘pr₁ and u = X∘pr₁ + Z∘pr₂, gives H_y(Y) + combine(x, X, z, Z) ≤ ent_c((Y + X, X + Z)); the bijection (p, q) ↦ (p, q − p) of A × A sends this pair to (Y + X, Z − Y) without changing ent_c (0.15(c)), and the bound for pairs of 0.15(c) gives at most ent_c(Y + X) + ent_c(Z − Y), which are combine(y, Y, x, X) = combine(x, X, y, Y) and combine(y, −Y, z, Z), each computed on the context of two of the desks by the product clause of 0.15(c). Domination: the spectator clause of Dom (PressureLawsAndTaggedPackets §1.7) with the spectator z and the map (a, ω) ↦ a + Z(ω). Vanishing: U is a function of (V, V − U), so H_z(U) ≤ H_z(V, V − U) ≤ H_z(V) + H_z(V − U) = H_z(V) (0.15(c); 1.2(d)(v)); for the last claim apply this on a merge w of x and y, where (Y − U)∘pr₂ vanishes by 1.2(c).
- (b′) The refund and the clearing clause of 2.6(b).
- (c) Existence by 1.2(a), 1.2(b), 2.6(a) and 2.5(b). The tape's desk: the mail and the sensors vanish there, so pr₂ vanishes by the clearing clause, and join(X, Y) vanishes, so the injective pair (X(a) + Y(b), b) vanishes and e = 0 by 1.2(d). The balance adds e_k = e_x + e_y − combine, e_k = e_k′ + income and e_k′ = Σ_i e(S_i). The expense adds the kernel's ticket bound, the refund and the tape's cost to liquid_z(ticket∘pr₂) ≤ ht_x + liquid_y(ticket) (1.2(b)). Paid: the reveal's cold clause, then the receipt's and the tape's. Free: cold_z(t∘pr₂ + exact(η, X∘pr₁)) ≤ cold_y(t) + η·H_x(X) (2.5(a)), the Free clause along Carries(y, id; z, pr₂) absorbing exact(η, Y∘pr₂). The balance is the chain rule of the flow entropy along successive reveals.

*Needs:* §§0.15, 1.2, 2.5 and 2.6; PressureLawsAndTaggedPackets §§1.7, 1.8, 2.3, 2.5 and 2.9.

(OAI26lib: SP/Mixing.lean, join, combine, combine.deck, comm, left, right, ruzsa, dom_left, dom_right, via_add, via_right; SP/Swap.lean, Rig, Rig.test, Rig.Standby, Swap, Swap.make, standby, stopped, mail_cap, total, expense, paid, warm; SP/Ticketed.lean, equip; RC/Flow/Deck.lean, Var, Deck, Deck.mk.)

*Status:* (b) definitions; (a), (b′), (c) T1.

**Checks.**

- *Constant signals.* If Y is constant, combine(x, X, y, Y) = H_x(X): join(X, Y) is X shifted by a constant on the product, and a translation is injective (0.15(c)). With X injective the balance then reads e_x + income + Σ_i e(S_i) = e_x + e_y, so all of e_y is income or shot entropy.

### 3.9 Bids

**Definitions.** For a rig g, u, ν > 0 and D, B ≥ 0, a *bid* of g at (u, ν, q, D, B, E, C) is a family of reals M, θ, v_i, p_i, r_i with νρ = uθ, θ ≤ B, p_i ≤ D, u·H_y(mail) ≤ M, u·H_z(s_i∘π) ≤ v_i for every standby (z, π), M + Σ_i v_i ≤ u·e_y + E, ν·liquid_y(ticket) ≤ θM + Σ_i (r_i + p_i v_i) + C, and either q = D, or q ≤ D, Free(y, test(D, (D − p_i)_i), Y, D − q) and u·cold_y(test(D, (D − p_i)_i)) ≤ DM + Σ_i (D − p_i)v_i. The *credit* of a shot S of s_i∘π on a standby is ν·r(S) − p_i·u·e(S) − r_i + B(v_i − u·e(S)); the bid is *settled* if all credits are ≥ 0.

**Statement.** For a swap of (x, X) into g with shots S_i and price r, and Δ with u·combine(x, X, y, Y) = u·e_x + Δ: the losses M − u·income and v_i − u·e(S_i) are ≥ 0 with sum at most Δ + E; Σ_i p_i(v_i − u·e(S_i)) ≤ qΔ + DE; and ν·r + Σ_i credit(S_i) ≤ ν·ht_x + C + qΔ + DE + B(Δ + E), so ν·r ≤ ν·ht_x + C + qΔ + DE + B(Δ + E) if the bid is settled.

Route (T1). The signs come from income ≤ H_y(mail) and the standby bound for each shot (3.8(c)); the sum from the balance of 3.8(c) times u and the entropy clause of the bid. In the second alternative of the free clause, the free bound of 3.8(c) at η = D − q times u, the cold clause and u·combine = u·e_x + Δ give (D − q)Δ ≤ D·(mail loss) + Σ_i (D − p_i)·loss_i; in the first, (D − q)Δ = 0 and the right side is ≥ 0. Hence Σ_i p_i·loss_i ≤ D·(sum of losses) − (D − q)Δ ≤ qΔ + DE. Payout: the expense of 3.8(c) times ν, νρ = uθ, the liquid clause, θ ≤ B and the nonnegative mail loss.

*Needs:* §3.8; PressureLawsAndTaggedPackets §§2.5 and 2.9.

(OAI26lib: SP/Bid.lean, Bid, credit, Settled, mailLoss, loss, mm, nn, total, cap, recovered, recovery, payout, payout_settled.)

*Status:* definitions; the statement T1.

**Checks.**

- *No sensors, no slack.* With I empty, E = 0 and Δ = 0 the losses sum to at most 0, so M = u·income exactly: a bid that reserves more mail entropy than the swap releases must carry it in E.

### 3.10 Wings, flights, slim rigs and stains

**Statement.**

(a) A *wing* t = (b, m, L, a) has Scale(m, L, a) and Fit(a, b) (PressureLawsAndTaggedPackets §2.9). Its high band is L·b, its price p_t = aμ_b and its rate q_t = rate(m, L, a, b) = (m/L)p_t. Its *low wing* is (b, 1, 1, a), with rate p_t and high band b. For a batch x over K: e_t(x) = e_x/(n_K L), h_t(x) = a·h_x/L, cost_t(x) = h_t(x) − q_t·e_t(x), fuel_t(w) = (w − R_K/2 − mℓ_b/n_K)/L and deficit_t(w, x) = fuel_t(w) − e_t(x). x *flies* at w (for t and κ) if it is Sealed(κ, L·b, m, w), and lot_t(w) is the set of pairs (cost_t(x), deficit_t(w, x)) of the batches flying at w. For lanes N, eu_t = 1/(#N n_K L) and hu_t = a/(#N L). For a wing, 0 < q_t ≤ p_t ≤ 2, ℓ_b ≤ 2p_t ≤ 4ℓ_b, b_b ≤ 2a_b, the high band has ratio at most 2, ℓ_(L·b) = ℓ_b and a·m·μ_(L·b) = q_t. cost_t(x) = a·excess_x(L·b, m)/L. Copy(x, y) gives e_t(y) = e_t(x) and cost_t(y) ≤ cost_t(x). w/L − R_K/2 − 1 ≤ fuel_t(w) ≤ w/L. Under Harvest, for K Galois, flying batches have cost_t ≥ 0. For lanes N, eu_t·e^desk_x = e_t(x) and hu_t·ht_x = h_t(x).

(b) Under WAPI, for K Galois: Mark(κ, L·b, m, x, X), Cubic(w, X), a reveal (k, r) of X and ε > 0 give a batch y flying at w with e_t(y) = eu_t·H_x(X) and h_t(y) ≤ hu_t·r + ε. For a batch x with lanes N and a rig g with A = (N → O_K), gain(x, g) = eu_t·combine(x, X, y, Y) − e_t(x); gain(x, g) ≥ 0 and eu_t·H_y(Y) ≤ e_t(x) + gain(x, g). *Flight:* if x flies at w, a swap of x into g has shots S_i, g has a bid at (eu_t, hu_t, q′, D, B, E, C), Mark(κ, L·b, m, y, Y), Cubic(v, Y), e^w + e^v ≤ e^(w′) and ε > 0, then some z flies at w′ with e_t(z) = e_t(x) + gain(x, g) and cost_t(z) + Σ_i credit(S_i) ≤ cost_t(x) + C + (q′ − q_t)·gain(x, g) + DE + B(gain(x, g) + E) + ε.

(c) *Slim(g, v, H)* means that some desk z with Dom(z, id; y, id) and some S : β → N → O_K have Vanish_z(Y − S), Cubic(v, S) and H ≤ H_z(S). Slim(g, v, H) gives H ≤ H_y(Y). For batches x, u with lanes N, Cubic(v′) of the signal of u, e^v + e^(v′) ≤ e^(V′) and 4r_K ≤ e^(V′): H + combine(x, u) ≤ combine(x, g) + #N·n_K(V′ − R_K/2 + 4r_K/e^(V′)), where combine(x, u) is that of the two desks with their signals and combine(x, g) = combine(x, X, y, Y). *Clip:* under WAPI, for K Galois, if x flies at w, Slim(g, v, H), e^v + e^(v′) ≤ e^(V′) and 4r_K ≤ e^(v′), some y flies at v′ with h_t(y) ≤ h_t(x) and deficit_t(v′, y) ≤ gain(x, g) + fuel_t(V′) − eu_t·H + (4r_K/e^(V′) + 4r_K/e^(v′))/L.

(d) *Stain.* Under WAPI, for K Galois, for batches x′ and x with lanes N and Mark(κ, b, m) of the signal of x, some batch y with lanes N has Mark(κ, b, m) of its signal, Carries(x′, signal; y, signal), every value of its signal (a map N → O_K) a value of the signal of x′, e^desk_y = e^desk_x + e^desk_x′ − combine(x, x′) and ht_y ≤ ht_x + ht_x′.

Route (T1).
- (a) For every band a_bμ_b ≤ ℓ_b ≤ b_bμ_b (1 − 1/z ≤ log z ≤ z − 1 at z = b_b/a_b). With Fit: p_t = aμ_b ≤ a/a_b ≤ 2, p_t ≤ 2a_bμ_b ≤ 2ℓ_b, ℓ_b ≤ b_bμ_b ≤ 2aμ_b = 2p_t, and ℓ_b ≤ log 1.7 < 1; q_t = (m/L)p_t with 0 < m/L ≤ 1; μ_(L·b) = μ_b/L and ℓ_(L·b) = ℓ_b. For the fuel, R_K ≥ 0, L ≥ 1 and 0 ≤ mℓ_b/(n_K L) ≤ 1. The rest by expanding the definitions; the harvest bound by 1.3(d).
- (b) 1.3(d) with ε/hu_t. The flight: (b)'s first claim for the reveal of join inside the swap, with the marks joined (1.3(d)) and the cubes added (1.4(c)); then 3.9's payout with u = eu_t, ν = hu_t and Δ = gain(x, g) (eu_t·combine = eu_t·e^desk_x + gain), with cost_t(z) ≤ hu_t·r + ε − q_t(e_t(x) + gain) and hu_t·ht_x = h_t(x).
- (c) Income by 3.8(a) and Dom. The gap inequality: 3.8(a)'s Ruzsa inequality through the slim desk z with S, H_z(S) + combine(x, u) ≤ combine(x, X, z, S) + combine(z, −S, u), then the slim vanishing and the domination for the first term, and 1.4(c) for −S joined with the signal of u for the second. The clip: the full chest batch u at v′ (1.4(d)) stained by x ((d)) gives y with ht_y ≤ ht_x and deficit_t(v′, y) = fuel_t(v′) − e_t(x) − eu_t·#N·log #chest(K, v′) + eu_t·combine(x, u); 1.4(b) gives eu_t·#N·log #chest(K, v′) ≥ (v′ − R_K/2 − 4r_K/e^(v′))/L; the gap times eu_t gives eu_t·combine(x, u) ≤ e_t(x) + gain − eu_t·H + (V′ − R_K/2 + 4r_K/e^(V′))/L; and fuel_t(v′) + (V′ − v′)/L = fuel_t(V′).
- (d) Reveal join on a merge of x and x′ (1.2(a), (b)); on the kernel the second coordinate has full entropy (2.6(b)); its mark is that of the vanishing join minus the mark of x (1.3(d)); take the image batch (1.3(c)).

*Needs:* §§1.1, 1.2, 1.3, 1.4, 2.6, 3.8 and 3.9; PressureLawsAndTaggedPackets §§1.10, 2.1, 2.5, 2.6, 2.9 and 2.12; Mathlib `Real.log_le_sub_one_of_pos`, `Real.one_sub_inv_le_log_of_pos`.

(OAI26lib: SP/Wings.lean, Wing, Wing.high, Wing.p, Wing.q, price, rate, high_mu, high_ell, high_ratio, payment, low, low_p, low_q, low_high; SP/Flying.lean, eu, hu, fuel, e, h, cost, deficit, pair, Fly, lot, fuel_bounds, cost_eq, copy, energy, height, cash_out, Fly.nonneg; SP/Flight.lean, gain, gain_eq, gain_nonneg, gain_lower, step, Rig.Slim, Rig.income, Rig.gap, Wing.clip; SP/Staining.lean, stain.)

*Status:* definitions; (a)–(d) T1.

**Checks.**

- *The rate of a wing.* For b = (1, 3/2), a = 1, m = 3 and L = 4 (Fit and Scale hold): p_t = 1/3, q_t = (3/4)(1/3) = 1/4, the high band is (4, 6) with μ = 1/12, and a·m·μ_(L·b) = 3/12 = q_t. ℓ_b ≈ 0.4055 ≤ 2p_t ≈ 0.6667 ≤ 4ℓ_b ≈ 1.622. Reading the rate as (L/m)p_t would give 4/9 > p_t, against q_t ≤ p_t.
- *The low wing.* The low wing of the same t has rate p_t = 1/3 and high band (1, 3/2), and e_low(x) = e_x/n_K per lane.

### Examples

A batch with a constant rig signal (3.8); a bid with no sensors (3.9); the wing on (1, 3/2) with m = 3, L = 4 (3.10).

### Dependencies

3.8 needs 0.15, 1.2, 2.5, 2.6 and PressureLawsAndTaggedPackets §§1.7, 1.8, 2.3, 2.5 and 2.9. 3.9 needs 3.8 and PressureLawsAndTaggedPackets §§2.5 and 2.9. 3.10 needs 1.1, 1.2, 1.3, 1.4, 2.6, 3.8, 3.9 and PressureLawsAndTaggedPackets §§1.10, 2.1, 2.5, 2.6, 2.9 and 2.12.

## Layer 4: the descent of widths and the scalarised two-objective programme

This layer moves a sealed batch to a smaller cube through a radix register, and proves the programme theorem: a family of cost–deficit pairs with a seed law and a hard step reaches small deficit at bounded cost.

### 4.11 The radix register and the descent of widths

**Statement.**

(a) Let n ≥ 2, k ≥ 1 and f : {0, …, k − 1} → O_K. roll(0) = 0 and roll(i + 1) = n·roll(i) + f(i) for i < k. For y ∈ O_K, mirror_i(y)_σ = har_σ(y)·n^(i−k). A *rounding map* for K is a map approx : ℝ^(Arch K) → O_K with |har_σ(approx(c)) − c_σ| ≤ r_K for all c and σ; for a rounding map, digit_i = roll(i) − approx(mirror_i(roll(k))) for i < k. Rounding maps exist. For every rounding map, roll(k) and the digits determine f. If every f(i) has Cube(w): |har_σ(roll(i)) − mirror_i(roll(k))_σ| ≤ e^w/(2(n − 1)) for i ≤ k; roll(k) has Cube(w + k log n); and if e^w/(n − 1) + 2r_K ≤ e^v, every digit has Cube(v). For a desk x and a family f : α → {0, …, k − 1} → O_K, Mark(κ, b, m, x, f) gives PowerTag(κ, b, m, x, a ↦ roll(f(a))(i)) for each i, and, if Vanish_x(a ↦ roll(f(a))(k)), Mark of the digits.

(b) *Descent.* Under Laws, WAPI and Harvest, for K Galois: a Sealed(κ, b, m, w) batch x, v ≤ w and 4r_K ≤ e^v give a Sealed(κ, b, m, v) batch y with excess_y(b, m) ≤ excess_x(b, m) and e_x ≤ e_y + n_K(w − v + 4r_K/e^v + 3e^(v−w)). For a wing t, x flying at w gives y flying at v with cost_t(y) ≤ cost_t(x) and deficit_t(v, y) ≤ deficit_t(w, x) + (4r_K/e^v + 3e^(v−w))/L.

Route.
- (a) (T1) A rounding map exists because the Hartley vectors of O_K have a fundamental domain inside the sup-ball of radius r_K (PressureLawsAndTaggedPackets §2.12): send c to the lattice point whose translate of the domain contains it. Decoding: equal registers and equal digits give equal roll(j) for every j ≤ k (the rounded term depends on the register only), then f(j) = roll(j + 1) − n·roll(j). The closeness by downward induction: exact at k; going down, the error plus e^w/2 is divided by n, and (e^w/(2(n − 1)) + e^w/2)/n = e^w/(2(n − 1)). At i = 0 it gives |har_σ(roll(k))| ≤ n^k e^w/(2(n − 1)) ≤ n^k e^w/2, and a digit is within e^w/(2(n − 1)) + r_K ≤ e^v/2 of 0. The tags: 1.1(b), the rounded term being a function of the vanishing register (1.2(d)(i)).
- (b) (T2, the library's steps) n = ⌈e^w/(e^v − 2r_K)⌉ + 1 has e^w/(n − 1) + 2r_K ≤ e^v and log n ≤ w − v + 4r_K/e^v + 2e^(v−w). Take k > (w + 1)e^(w−v) and spread x over k copies (1.3(b)); reveal the registers of the k copies of each lane (tagged, with Cube(w + k log n)); on the kernel the digits are tagged, in Cube(v), of entropy e − H(register) (2.6(b), decoding); take their image batch (1.3(d)); the excess by the harvest bound for the reveal (1.3(d)); the entropy by 1.4(c) for the registers, divided by k. The wing form divides by n_K L.

*Needs:* §§1.1, 1.2, 1.3, 1.4, 2.6 and 3.10; PressureLawsAndTaggedPackets §§1.10, 2.1, 2.5, 2.6 and 2.12; Mathlib `Nat.le_ceil`, `Real.add_one_le_exp`.

(OAI26lib: SP/Cashbox.lean, roll, step, har_step, mirror, digit, decode, close, last, smaller, tag_roll, tag_digit; RC/Analytic/Box.lean, exists_har_close, approx, approx_close; SP/Shift.lean, Sealed.descend; SP/Flying.lean, Fly.descend.)

*Status:* definitions; (a) T1; (b) T2.

**Checks.**

- *The register of 37.* Over ℚ with n = 10, k = 2, f = (3, 7) and the nearest-integer rounding (within 1/2 ≤ r_ℚ): roll = (0, 3, 37), mirror_0(37) = 0.37 and mirror_1(37) = 3.7, digits 0 − 0 = 0 and 3 − 4 = −1. Decoding recovers roll(1) = −1 + 4 = 3, f(0) = 3 and f(1) = 37 − 30 = 7. With e^w = 14 (the least for which 7 has Cube(w)) the closeness bound is 14/18 ≈ 0.778 ≥ |3 − 3.7| = 0.7 and ≥ 0.37. Scaling the mirror by n^(k−i) would give mirror_1(37) = 370, and the closeness fails.
- *The radix of a descent.* For w = 10, v = 5 and r_K = 2: e^w/(e^v − 4) ≈ 152.52, n = 154, log n ≈ 5.037 ≤ 5 + 8e^(−5) + 2e^(−5) ≈ 5.067, and e^w/153 + 4 ≈ 147.96 ≤ e^5 ≈ 148.41.

### 4.12 The scalarised two-objective programme

**Statement.**

(a) *Definitions.* A pair (`Pair`) is a cost x and a deficit d, and a region (`Region`) assigns to u, w ∈ ℝ a set R(u, w) of pairs, as in the Conventions; X, Θ, D, C, M are reals.
- *Exchange(k, φ; h, l, h′, l′, t)* (`Exchange`) means t ≥ 0, x_h′ + x_l′ ≤ x_h + x_l + φ(1 + t), d_h′ ≤ d_l + k, d_h′ ≤ d_h − t + k and d_l′ ≤ d_l + t + k.
- *AtWidth(H, J, X, Θ)* (`AtWidth`), for families of sets of pairs H(u) and J(v), means: (high) for some D, every u ∈ [0, 1] has x ≥ 0 and d ≥ −1 on H(u) and a member with x ≤ 0 and d ≤ D; (low) every v ∈ [0, 2] has x ≥ 0 and d ≥ −1 on J(v) and a member with x ≤ X and d ≤ Θ; (exchange) for u ∈ [0, 1], v ∈ (u, 2], h ∈ H(u) and l ∈ J(v) there are h′ ∈ H(u), l′ ∈ J(v) and t with Exchange(Θ log(8/(v − u)), v − u; h, l, h′, l′, t).
- *Seed(R, X, Θ)* (`Seed`): for large w some J has AtWidth(u ↦ R(u, w), J, X, Θ).
- *Reach(R, x, d)* (`Reach`): frequently in w, some u ∈ [0, 1] and h ∈ R(u, w) have x_h ≤ x and d_h ≤ d.
- *Hard(R, M, C, c)* (`Hard`), for c : ℝ → ℝ: for every g ≥ C, for large w, every u ∈ [0, 1] and h ∈ R(u, w) have w′ ≥ w and h′ ∈ R(u, w′) with d_h′ ≤ e^(−g) and x_h′ ≤ x_h + Cg⁴(max(0, d_h) + e^(−g) + 1/M) + c(g).
- *Soft(R, p, C)* (`Soft`): for every g ≥ C and every W, for large w, every u ∈ [0, 1] and h ∈ R(u, w) have w′, w″ ≥ W, h′ ∈ R(u, w′), h″ ∈ R(u, w″) and t with 0 ≤ t ≤ d_h + e^(−g), d_h′ ≤ d_h − t + e^(−g), d_h′ ≤ Cg, x_h′ ≤ x_h + e^(−g)(1 + t), d_h″ ≤ t + e^(−g) and x_h″ ≤ x_h + Cpg.
- A set A of pairs is *okay* if it is nonempty with x ≥ 0 and d ≥ −1 on A. For s ≥ 0, B_A(s) = inf over h ∈ A of x_h + s(d_h + 1). For z ∈ (0, 1), s > 0 and Θ ≥ 1, w(Θ, z, s) = 3Θs(log(8/(zs)) + 4) and margin_A(s) = (1 − z)(B_A(s) − w(Θ, z, s)).

(b) *The programme theorem.* (coarse, `programme_coarse`) For every C ≥ 1 there is D ≥ 1 (the library's is 122C + 406C⁶) such that for all large t, all M ≥ e^(t/10), every region R and all X, Θ with 0 ≤ X ≤ Ct and 1 ≤ Θ ≤ Ct, Seed(R, X, Θ) and Hard(R, M, C, g ↦ C(t + g)) give Reach(R, Dt, e^(−10t)). (sharp, `programme_sharp`) For every C ≥ 1 there is D ≥ 1 such that for M ≥ 1, 0 < p ≤ 1, every region R, X ≥ 0 and Θ ≥ 1, Seed(R, X, Θ), Hard(R, M, C, 0) and Soft(R, p, C) give Reach(R, X + D(p log(3/p) + g⁶/M), e^(−g)) for every g ≥ 1.

(c) *Scalarisation.* For an okay A and s ≥ 0, B_A(s) is finite, ≥ 0, nondecreasing in s, and ≤ x + s(d + 1) when a member has x_h ≤ x and d_h ≤ d. If 0 < z < 1, 0 < s ≤ 1, Θ ≥ 1, A and T are okay and every h ∈ A, l ∈ T admit h′ ∈ A, l′ ∈ T and t with Exchange(Θ log(8/(zs)), zs; h, l, h′, l′, t), then margin_A(2s) − margin_A(s) ≤ B_T(2(1 − z)s) − B_T((1 − z)s). *Width lemma:* AtWidth(H, J, X, Θ) with Θ ≥ 1, X ≥ 0 and z = 1/n for an integer n ≥ 2 gives u ∈ [0, 1] and h ∈ H(u) with x_h ≤ Y and d_h ≤ Y/z², where Y = X + 100z(X + Θ). So Seed(R, X, Θ) gives Reach(R, Y, Y/z²), and, for every p > 0, Reach(R, X + p, d) for some d; Reach(R, x, d) and Seed(R, X, Θ) give d ≥ −1.

Route.
- (c) (T1) For an exchange, x_h′ + 2s(d_h′ + 1) + x_l′ + (1 − z)s(d_l′ + 1) ≤ x_h + s(d_h + 1) + x_l + (2 − z)s(d_l + 1) + zs + 3sk: add the cost clause, s times the copy and high-shift clauses and (1 − z)s times the low-shift clause; the terms in t cancel and zsk ≥ 0. As w(Θ, z, 2s) − w(Θ, z, s) ≥ zs + 3sΘ log(8/(zs)) (since log 2 ≤ 1 and z ≤ 6Θ), the infimum over h gives B_A(2s) + B_T((1 − z)s) ≤ B_A(s) + (x_l + (2 − z)s(d_l + 1)) + w(2s) − w(s) for each l ∈ T; (1 − z) times this plus z·B_T((1 − z)s) ≤ z(x_l + (1 − z)s(d_l + 1)), with (1 − z)(2 − z) + z(1 − z) = 2(1 − z), and the infimum over l give the claim (Mathlib `csInf_le`, `le_csInf`). *Width lemma*, by contradiction: take N with 2^N > z(D + 1), q = n·2^N (so zq = 2^N), scales s_i = z²·2^(i−N) (so s_N = z²), points u_j = z·s_0·j for j < q + 2^N (in [0, (1 + z)z²] ⊆ [0, 1]), and the slack Σ_(j<q) margin_(H(u_j))(s) − Σ_(j<q+2^N) B_(J(u_j))((1 − z)s). As u_(j+2^i) − u_j = z·s_i, the exchange inequality at (u_j, u_(j+2^i)), summed over j < q, the unmatched terms of J being nondecreasing, shows that the slack does not increase from s_i to s_(i+1); so the slack at z² is at most that at s_0, which is at most qz (B_H(s_0) ≤ s_0(D + 1) ≤ z, w ≥ 0, B_J ≥ 0). If every B_(H(u_j))(z²) were ≥ Y: B_J((1 − z)z²) ≤ X + 2zΘ and w(Θ, z, z²) ≤ 30Θz (3 log(2/z) + 4 ≤ 10/z), so each margin exceeds z + (1 + z)(X + 2zΘ) by at least zX(98 − 100z) + zΘ(65 − 70z) > 0 (z ≤ 1/2), and the slack at z² would exceed qz. So some member has x + z²(d + 1) < Y, whence x ≤ Y and d ≤ Y/z². Reach: Seed holds for large w and eventually implies frequently; for p take n > max(2, 100(X + Θ)/p); the lower bound where Reach meets Seed.
- (b) coarse (T1) Reach(R, x, d), Hard(R, M, C, c), 1 ≤ C ≤ g and d ≥ 0 give Reach(R, x + Cg⁴(d + e^(−g) + 1/M) + c(g), e^(−g)). Put y = t^(1/4); for large t, C ≤ y, 10 ≤ y and y^20 ≤ e^y, so y ≤ t/10 and 1/M ≤ e^(−y). The width lemma at n = 2 gives Reach(R, 101Ct, 404Ct); hard steps at g = C, y and 10t add at most (406C⁶ + 2C)t, 5Ct and 14Ct (the last as (10t)⁴e^(−y) ≤ (yt)⁴e^(−y) = y^20 e^(−y) ≤ 1 ≤ t), ending at deficit e^(−10t) and cost (122C + 406C⁶)t.
- (b) sharp (T2, the library's steps; proved in the collection's Lean development) A is a bound beyond which every y has C ≤ y, 10 ≤ y and y^20 ≤ e^y; G = 2A log(3/p), so e^(−G) ≤ p; D = 16 + 20CA. Down: from Reach(R, X + p, d₀) (width lemma), soft steps at g = 5y for y = G + n − 1, …, G (n > d₀) move Reach(R, X + p + 2e^(−(y+1)), 5C(y + 1)) to Reach(R, X + p + 2e^(−y), 5Cy) (fee e^(−5y)(2 + d) ≤ e^(−4y)), reaching Reach(R, X + 3p, 5CG). Clip: among the d ≤ 5CG with Reach(R, X + 3p + p(5CG − d), d) (bounded below by −1) take one within e^(−3G) of the infimum; at g = 5G either the updated pair is frequently reached with d lowered by e^(−3G), which is impossible, or the clipped one is, giving Reach(R, X + (4 + 10CG)p, e^(−2G)). Up: hard steps at g = 2(y + 1) for y = G, G + 1, …, with potential X − 2e^(−y) + 16y⁶/M (2C(2(y + 1))⁴ ≤ e^y and C(2(y + 1))⁴ ≤ 16((y + 1)⁶ − y⁶)), give deficit e^(−g) at added cost 2e^(−G) + 16g⁶/M; finally 4p + 2e^(−G) ≤ 16p log(3/p) and 10CGp = 20CA·p log(3/p).

*Needs:* Mathlib `Filter.atTop`, `Filter.Eventually`, `Filter.Frequently`, `csInf_le`, `le_csInf`, `Real.exp`, `Real.log`, `Real.add_one_le_exp`.

(OAI26lib: LP.lean, Pair, Region, Exchange, AtWidth, Seed, Reach, Hard, Soft, Solution; LP/Exchange.lean, value, B, Okay, Okay.nonneg, Okay.mono, Okay.le, w, margin, w_step, w_small, exchange_point, exchange; LP/Seed.lean, the width lemma; LP/Reach.lean, Reach.mono, Reach.lower, Reach.hard, Reach.soft, Reach.split, Large; LP/Coarse.lean, fee, step, first, second, third, factor, run, main; LP/Iterate.lean, down, clip, up; LP/Solution.lean, solution. OAI26RHE 3.6.9, Definition 3.127 (p. 261), is the manuscript's counterpart of B_A.)

*Status:* (a) definitions; (b) proved in the collection's Lean development, the coarse clause T1 and the sharp clause T2; (c) T1.

*Classification.* B_A is the lower envelope of the scalarised objectives x + s(d + 1); OAI26RHE Definition 3.127 (p. 261) takes the infimum B_D(w, s) of aX + s(w − e/d) over tagged packets at width w. The argument (an exchange inequality on a dyadic grid of band parameters, telescoping, then hard and soft steps) is the collection's own; no dual programme and no Farkas lemma occur, so it is not linear programming duality. It shares with the weighted-sum scalarisation of Pareto efficiency (ParetoEfficiencyAndScalarization) only the form of the objective and uses none of its theorems.

**Checks.**

- *The objective uses d + 1.* For A = {(0, 3), (2, −1)}, B_A(s) = min(4s, 2): B_A(0) = 0, B_A(1/4) = 1, B_A(1) = B_A(3) = 2, nonnegative and nondecreasing. With x + sd instead, the value at s = 3 would be min(9, −1) = −1 < 0, against B_A ≥ 0.
- *The weight step.* At z = 1/2, s = 1/2 and Θ = 1: w(1) − w(1/2) ≈ 20.318 − 11.199 = 9.119 ≥ zs + 3sΘ log(8/(zs)) ≈ 0.25 + 5.199 = 5.449; and w(Θ, 1/2, 1/4) ≈ 6.119 ≤ 30Θz = 15.
- *The width lemma at n = 2.* For X = Θ = 1 and z = 1/2: Y = 1 + 50·2 = 101 and Y/z² = 404, the constants 101Ct and 404Ct of the coarse route at C = t = 1; the margin excess zX(98 − 100z) + zΘ(65 − 70z) = 24 + 15 = 39 > 0.
- *The coarse constant.* At C = 1 the library's D is 122 + 406 = 528, and 101 + 408 + 5 + 14 = 528.
- *A region with one pair.* For R(u, w) = {(0, 0)} at every u and w, J(v) = {(0, 0)}, X = 0 and every Θ ≥ 1, AtWidth holds at every width (the exchange with t = 0 needs 0 ≤ (v − u) and 0 ≤ Θ log(8/(v − u)), true as 0 < v − u ≤ 2), and Hard(R, M, C, c) holds for M > 0, C ≥ 0 and every c ≥ 0 (the theorem has C ≥ 1 and M ≥ e^(t/10)); the conclusion Reach(R, Dt, e^(−10t)) holds with the pair itself. Without the bound d ≥ −1 in the definition of okay sets, A = {(0, −w)} would have B_A(s) = s(1 − w) < 0 for w > 1 and s > 0, against the nonnegativity in (c).

### Examples

The register of 37 in base 10 and the radix of a descent from width 10 to width 5 (4.11); the envelope of {(0, 3), (2, −1)}, the width lemma at n = 2 and the region with one pair (4.12).

### Dependencies

4.11 needs 1.1, 1.2, 1.3, 1.4, 2.6, 3.10 and PressureLawsAndTaggedPackets §§1.10, 2.1, 2.5, 2.6 and 2.12. 4.12 needs only Mathlib.

## Layer 5: order-one Gaussian batches, the floor and the seed

Assume Laws, except where a clause says that it holds without them (5.13(b) and the floor of 5.13(c)). This layer builds order-one batches from Gaussian coupons, bounds the cost of a band, proves the floor of the deficit from caps, and assembles the seed law of a kite: narrow wings, the fold, gaps, the seeder, the seed exchange.

### 5.13 Order-one Gaussian batches; the floor

**Statement.**

(a) Under Gaussian (PressureLawsAndTaggedPackets §2.8), for g ≥ 10, for large v every band b with b_b ≤ 2a_b has a batch x with Sealed(κ, b, 1, v + g + 1), e_x ≥ vol_K(v) − ℓ_b − 5n_K e^(−g) and h_x ≤ feeG_b(v) + 100e^(−g)/a_b (per lane). For a wing t on b, such a batch has cost_low(x) ≤ a·target_K(b) + 210e^(−g) and deficit_low(v + g + 1, x) ≤ g + 2 for the low wing. So for large w every wing has a batch flying for its low wing at w with these bounds.

(b) (Without Laws.) For every band, edge(b) ≤ μ_b(1 + log(1/(a_bμ_b)))/2, in particular for b_b ≤ 2a_b. For b_b ≤ 2a_b: ℓ_b ≤ 1, target_K(b) ≤ μ_b(R_K/2 + 2 log(3/(a_bμ_b))) and a_b·target_K(b) ≤ R_K/2 + 10. For a wing t and 0 < p₀ ≤ min(1, p_t): a·target_K(b) ≤ p_t(R_K/2 + 4 log(3/p₀)).

(c) *The floor.* Under Destruction (PressureLawsAndTaggedPackets §2.11), for K Galois, every m and every ε > 0: for large w, every wing with that m and every batch flying at w have deficit ≥ −ε (without Laws). With Harvest, for large w every pair of such a lot has cost ≥ 0 and deficit ≥ −1. Every wing has at every w a pair in its lot with cost ≤ 0 and deficit ≤ w/L (the zero batch). For every ε > 0, 4r_K/e^w ≤ ε for large w.

(c′) *The floor from caps.* For every real T with Caps(κ, m, T) (PressureLawsAndTaggedPackets §2.11) and every ε > 0, without Laws and without a Galois hypothesis: at every w, every wing with that m and every batch flying at w have deficit ≥ −Te^(−w)/L, which is ≥ −ε for large w. With Harvest, for K Galois, for large w every pair of such a lot has cost ≥ 0 and deficit ≥ −1. The floor of (c) follows from the first clause of Destruction.

(c″) *The floor from the rebates.* For K Galois and P with Laws and Rebates (PressureLawsAndTaggedPackets §2.7), the conclusions of (c) hold: PressureLawsAndTaggedPackets §2.13 gives Caps(κ, m, T) for every m, and (c′) applies.

Route (T1).
- (a) The coupon class of Gaussian with one band, width v, g constant, #L = span(g), zero centres and one message: the alphabet bound #L(vol_K(v) − 5n_K e^(−g)) ≤ log #s gives e; the ticket bound at depth 1 with constant forecasts gives h; the alphabet's bound |har_σ| ≤ e^(v+g) gives the cube; and the coupon's tags are the mark at order 1 by 1.1(b). Then feeG_b(v) − μ_b(vol_K(v) − ℓ_b)/n_K = target_K(b), a·100/a_b ≤ 200, p_t·5e^(−g) ≤ 10e^(−g), and fuel_low(v + g + 1) − e_low(x) ≤ g + 1 + 5e^(−g).
- (b) Edge: the claim reduces to b_b⁻¹ log(b_b/a_b) ≤ μ_b, which is log z ≤ z − 1 at z = b_b/a_b. ℓ_b ≤ log 2. Target: by the edge bound it suffices that −(log 2π + γ)/2 + wt_K ℓ_b + 1/2 + (1/2)log(1/(a_bμ_b)) ≤ 2 log 3 + 2 log(1/(a_bμ_b)), which holds as a_bμ_b ≤ ℓ_b ≤ 1, wt_K ℓ_b ≤ 1, γ > 0 and 3/2 ≤ 2 log 3. Then a_b·target_K(b) ≤ R_K/2 + 2p′ log(3/p′) ≤ R_K/2 + 6 for p′ = a_bμ_b ≤ 1 (p′ log(3/p′) ≤ 3 − p′, R_K ≥ 0). For a wing, a·target_K(b) ≤ p_t(R_K/2 + 2 log(3/(a_bμ_b))) with a_bμ_b ≥ p_t/2 ≥ p₀/2, and log(6/p₀) ≤ 2 log(3/p₀) for p₀ ≤ 3/2.
- (c), (c′) The cube clause of Caps(κ, m, T) for the batch, e ≤ n_K(w + Te^(−w) − R_K/2) − mℓ_(L·b) with ℓ_(L·b) = ℓ_b, gives deficit ≥ −Te^(−w)/L, which is ≥ −ε for large w; the cost by 3.10(a). The zero batch: Grading's fresh desk on one point with the zero signal, tagged as a constant (1.1(b)). (c″) composes PressureLawsAndTaggedPackets §2.13 with (c′).

*Needs:* §§1.1, 1.3, 1.4 and 3.10; PressureLawsAndTaggedPackets §§1.11, 2.3, 2.5, 2.6, 2.7, 2.8, 2.11, 2.12 and 2.13; Mathlib `Real.eulerMascheroniConstant`, `Real.log_le_sub_one_of_pos`.

(OAI26lib: SP/Single.lean, single, Wing.low_cost, Wing.low_deficit, Wing.seed; SP/BandCost.lean, edge, ell_one, target, coarse_target, Wing.ratio, Wing.target; SP/Floor.lean, debit, broad, eventually_small, Wing.floor, Wing.bounds, Wing.zero; RC/Analytic/Calibration.lean, Caps, Destruction.)

*Status:* (a), (b), (c), (c′), (c″) T1.

**Checks.**

- *The reference band.* For refBand = (1, 3/2): edge ≈ 0.3183 ≤ (1/3)(1 + log 3)/2 ≈ 0.3498. Over ℚ, target_ℚ(refBand) ≈ 0.0509 ≤ (1/3)(0 + 2 log 9) ≈ 1.4648; over ℚ(i), target ≈ 0.0988 ≤ (1/3)((log 2)/2 + 2 log 9) ≈ 1.5803 (values of PressureLawsAndTaggedPackets §1.11).
- *The zero batch.* On one point with the zero signal, e = 0 and ht = 0, so cost_t = 0 and deficit_t = fuel_t(w), which lies in [w/L − R_K/2 − 1, w/L] by 3.10(a): every lot is nonempty at every w, as the high clause of AtWidth (4.12, used by this Check only) asks.
- *Caps at T = 0.* Caps(κ, m, 0) gives deficit ≥ 0 for every flying batch at every w; with T > 0 the floor −Te^(−w)/L tends to 0, which is why the bound −ε of (c′) holds only for large w.

### 5.14 Kites and the seed exchange

**Statement.**

(a) A wing t is *narrow* if a_b = a and b_b ≤ (3/2)a; then p_t = 1 − a/b_b ≤ 1/3. A *kite* is a narrow wing (its base, with price p) and a real τ with 0 < τ ≤ p/10000. drift(u) = a·τ·min(max(u, 0), 2), and wing(u) is the base with band (a − drift(u), b_b + drift(u)). The *region* of the kite is (u, w) ↦ lot of wing(u) at w. For a band b with b_b ≤ (3/2)a_b, m > 0 and L a power of 2 with m ≤ L ≤ 2m, some narrow wing has this m, this L and high band b. For a kite, wing(u) fits (it is a wing), wing(0) is the base, the bands grow with u, and for 0 ≤ u ≤ v ≤ 2 both ends move by τ(v − u)a and 0 ≤ p(wing v) − p(wing u) ≤ 8τ(v − u), so p ≤ p(wing u) ≤ p + 16τ for u ∈ [0, 2]. A batch x flying at w on any wing t, with 4r_K ≤ e^w, has e_t(x) ≤ (w + 1)/L. *Fold:* for u ∈ [0, 1], a batch flying at w on wing(u), with 4r_K ≤ e^w, flies on the base, with cost_base ≤ cost_(wing u) + 16τ(w + 1) and deficit_base ≤ deficit_(wing u) + 4τ.

(b) *Gap(t, s, ε)*, for wings t, s with the same a, m and L, means 0 < ε ≤ 1, a_s + εa ≤ a_t, b_t + εa ≤ b_s and p_s − p_t ≤ 8ε; delay(t, D, ε) = D log(2L/ε). Gap(t, s, ε) gives q_s + ε − q_t ≤ 9ε. In a kite, 0 ≤ u < v ≤ 2 gives Gap(wing u, wing v, τ(v − u)).

(c) *The seeder.* Under WAPI, for K Galois, let Gap(t, s, ε), SeedGate(D) for κ (PressureLawsAndTaggedPackets §2.9), v ≥ 0, z a batch with lanes N × {0, …, L − 1} flying for the low wing of s at v, and f a batch with the same lanes and Cubic(v). For every merge zf of the desks of z and f there are a desk y on β, π : β → α_z × α_f and Y : β → N → O_K with Upgrade(zf, y, π, #N·L·ε), Mark(κ, high band of t, m, y, Y), Cubic(Lv + L·delay(t, D, ε), Y), Free(y, exact(10, f∘pr₂∘π) + exact(10 − p_s, z∘pr₁∘π), Y, 10 − (q_s + ε)), and e_k = 0 for every k with Carries(y, id; k, id), Vanish_k((z∘pr₁ − f∘pr₂)∘π) and Vanish_k(Y). Its rig (3.8(b′)) has the filler f∘pr₂∘π as mail (refundable at rate 0, ticket 0) and the low batch z∘pr₁∘π as its only sensor. If ht_f = 0 it carries the bid at (eu_t, hu_t, q_s + ε, 10, 0, ε, cost_low(z)) with M = e_low(f), v_1 = e_low(z), θ = 0, p_1 = p_s and r_1 = 0. If 4r_K ≤ e^v and e^desk_f = #N·L·log #chest(K, v) (as for the full chest batch of 1.4(d)), then e_low(z) ≤ eu_t·H_y(Y) + 4, whatever ht_f is. If ht_f = 0, a swap of a batch x with lanes N into the rig gives l in the low lot of s at v with x_l ≤ credit + ε, the credit being that of the swap's one shot for this bid, and d_l ≤ deficit_low(v, z) + gain(x, rig) + ε.

(d) *The seed exchange.* Under WAPI and Harvest, for K Galois: Gap(t, s, ε), SeedGate(D) for κ with D ≥ 1, delay(t, D, ε) + R_K + 20 ≤ λ, 12ε ≤ φ and 4r_K ≤ e^v give, for every h in the lot of t at Lv and l in the low lot of s at v, h′ and l′ in the same lots and Δ with Exchange(λ, φ; h, l, h′, l′, Δ).

(e) *The seed law.* For a kite, starting(K) = (p + 16τ)R_K/2 + 10p log(3/p) and lag(K, D) = (3D + R_K + 20) log(3L/τ); starting(K) ∈ [0, R_K + 30] and lag(K, D) ≥ 1 for D ≥ 1. Under WAPI, Gaussian, Harvest and Destruction, for K Galois, with SeedGate(D) for κ and D ≥ 1: Seed(region of the kite, starting(K), lag(K, D)).

(e′) *The seed law from caps.* The conclusion of (e) holds under WAPI, Gaussian and Harvest, for K Galois, with SeedGate(D) for κ and D ≥ 1, when Caps(κ, m, T) and Caps(κ, 1, T′) hold for some T, T′, m the order of the kite. (e) follows from the first clause of Destruction.

(e″) *The seed law from the rebates.* For K Galois and P with Rebates, the hypotheses of (e′) other than the caps give the conclusion of (e): PressureLawsAndTaggedPackets §2.13 gives the caps.

Route.
- (a), (b) (T1) The narrow wing of a band b has band b/L and a = a_b/L. drift ≤ 2aτ ≤ a/5000 gives the fit of wing(u) (b_b + drift ≤ 1.5002a ≤ 1.7(a − drift)). 0 ≤ a(1/x − 1/y) = da²/(xy) ≤ 4d for y = x + da, d ≥ 0 and x ≥ a/2, at both ends of the band. The entropy bound by 1.4(c), with H(signal) = e^desk for an injective signal, R_K ≥ 0 and 4r_K/e^w ≤ 1. Fold: narrowing (1.1(b)); cost_base − cost_(wing u) = (q(wing u) − q_base)·e_t(x) with 0 ≤ q(wing u) − q_base ≤ p(wing u) − p ≤ 8τ and 0 ≤ e_t(x) ≤ w + 1; deficit_base − deficit_(wing u) = (m/(n_K L))(ℓ(wing u) − ℓ_b) ≤ log(1 + τ) + log(1 + 2τ) ≤ 3τ, the upper end growing by a factor at most 1 + τ (b_b ≥ a) and the lower one shrinking by a factor at least 1/(1 + 2τ) (drift ≤ aτ ≤ a/2). (b): q_s − q_t = (m/L)(p_s − p_t) ≤ 8ε, as 0 < m/L ≤ 1 and ε > 0.
- (c) (T2) The seed gate with the scale of t, inner band that of t, outer band that of s, the given ε, the lanes of z (order-one tags on the band of s) and the filler; the bid's clauses from 1.2(c), 2.6 and the upgrade's loss (e_low(f) + e_low(z) ≤ eu_t·e_y + ε); the income: on the kernel of the reveal of (z − f)∘π, Y has full entropy by decoding (2.6(b)), (z − f)∘π has Cubic(v + 1), so eu_t·H ≤ v − R_K/2 + 2 (1.4(c)), and e_low(f) ≥ v − R_K/2 − 1 (1.4(b)); the recovery: the sensor's shot is a standby, its batch (3.10(b)) flies, its cost is the credit, its deficit from the loss bound of 3.9.
- (d) (T2) Copy both inputs to common lanes (1.3(b)); the full filler, the seeder and a swap of x into its rig; the flight (3.10(b)) to Lv + L·delay + 1, the descent to Lv (4.11(b), width tax at most L(delay + 1), errors at most 4); with Δ = gain ≥ 0 the four clauses come from the flight, the recovered pair, (b), fuel_t(Lv) ≤ fuel_low(v) + R_K + 1, the income bound and eu_t·H_y(Y) ≤ e_t(x) + gain.
- (e), (e′), (e″) (T2) For large w, H(u) = region(u, w) and J(v) = the low lot of wing(v) at w/L; the bounds and the zero pair by 5.13(c′) at the kite's order and at order 1 (which is where the caps enter, and the only place); the seed pairs with x ≤ starting(K) and d ≤ 12 log(3/p) ≤ lag(K, D) by 5.13(a)–(b) at g = 10 log(3/p); the exchange by (b) and (d) with ε = τ(v − u), λ = lag(K, D)·log(8/(v − u)) and φ = v − u. starting(K) ≤ R_K + 30 as p + 16τ ≤ 2 and p log(3/p) ≤ 3; lag(K, D) ≥ 1 as log(3L/τ) ≥ 1.

*Needs:* §§1.1, 1.2, 1.3, 1.4, 2.6, 3.8, 3.9, 3.10, 4.11, 4.12 and 5.13; PressureLawsAndTaggedPackets §§2.1, 2.5, 2.6, 2.7, 2.8, 2.9, 2.11, 2.12 and 2.13.

(OAI26lib: SP/Wings.lean, Kite, Kite.price, drift, slow, band, wing, endpoints, start, inside, high, gap, increase, bounds; SP/Sink.lean, Wing.Narrow, Wing.make; SP/Flying.lean, Kite.region; SP/Fold.lean, entropy_bound, Kite.ell, Kite.fold; SP/Seeder.lean, Gap, delay, Gap.rate, Seeder, Gap.seed; SP/SeedRig.lean, Seeder.rig, low, filler, liquid, entropy, mail, sensors, bid, income, recover; SP/SeedExchange.lean, Wing.discount, Gap.fuel, Gap.match_lanes, Gap.exchange; SP/Single.lean, Kite.starting, Kite.low; SP/Seed.lean, Kite.lag, lag_pos, affordable, widening, budget, Kite.seed; SP/CoarseShape.lean, Kite.starting_bound.)

*Status:* definitions; (a), (b) T1; (c), (d), (e), (e′), (e″) T2.

**Checks.**

- *A kite on (1, 3/2).* The narrow wing with m = L = 1 on b = (1, 3/2) has a = 1 and p = 1/3; with τ = p/10000, p(wing 2) − p ≈ 9.63·10^(−5) ≤ 16τ ≈ 5.33·10^(−4), and p(wing 1) − p(wing 1/2) ≈ 2.41·10^(−5) ≤ 8τ/2 ≈ 1.33·10^(−4).
- *The starting cost.* For that kite over ℚ (R = 0), starting = 10·(1/3)·log 9 ≈ 7.324 ∈ [0, 30], and lag(ℚ, 1) = 23·log(3/τ) ≈ 23·11.41 ≈ 262.4 ≥ 12 log 9 ≈ 26.4.

### Examples

The kite on (1, 3/2) with τ = p/10000 (5.14); the reference band and the zero batch (5.13).

### Dependencies

5.13 needs 1.1, 1.3, 1.4, 3.10 and PressureLawsAndTaggedPackets §§1.11, 2.3, 2.5, 2.6, 2.7, 2.8, 2.11, 2.12 and 2.13. 5.14 needs 1.1, 1.2, 1.3, 1.4, 2.6, 3.8, 3.9, 3.10, 4.11, 4.12, 5.13 and PressureLawsAndTaggedPackets §§2.1, 2.5, 2.6, 2.7, 2.8, 2.9, 2.11, 2.12 and 2.13.

## Downstream consumers

A citation "§n" or "§n(x)" of this roadmap in the other parts of the family refers to the section with minor id n (Conventions).
- *PressureLawsAndTaggedPacketsPartXII* uses 1.1(b)–(d), 1.2(a)–(c), 1.3(a)–(d), 1.4(a), (c), (d), 2.6(a), (b), 2.7(a), (c), 3.8(b), (c), 3.9, 3.10(a)–(d), 4.11(b), 4.12(a)–(c), 5.13(a)–(c), 5.14(a), (e) and the Conventions (Mark, Sealed, eu, hu, e^desk) for its perturbation plans, its coarse step and its cut. It may cite the floor and the seed law under Destruction (5.13(c), 5.14(e)) or from caps (5.13(c′), 5.14(e′)).
- *PressureLawsAndTaggedPacketsPartX* uses the separation of 1.2(d)(iii) and the finite interpolation of 1.2(d)(ii) for the frozen maps of the trivial hue.
- Later parts of the family that use the flow calculus may cite 0.15.
- A roadmap that needs interpolation by a point-separating subalgebra cites Tau Ceti's `LocallyConstant.exists_mem_subalgebra_eqOn_indicator_of_separatesPoints`; one that needs only the pairs a function distinguishes separated may cite 1.2(d)(ii).

## Scope and ownership

This roadmap owns:
- the consequences of the flow laws used here: shift invariance, the growth bound for exact reads, the calculus of the flow entropy and its triangular law (0.15);
- the calculus of tags and power tags beyond PressureLawsAndTaggedPackets §1.9: closure laws, passage to every c ⊆ b, changes of field, transport along carries, overlapping bands and the split of a band of ratio at most 2 (1.1);
- reveals and merges of desks as predicates with their facts, the relation Holds, the vanishing of functions of vanishing maps, finite interpolation over a field for the pairs a function distinguishes, the separation lemma for forward worlds, and zero entropy of vanishing maps (1.2);
- Out, Copy, spreads, image and reveal batches, Mark and Sealed (1.3); alphabet caps, chests and their count, Cubic and full batches (1.4);
- cold costs, postage, stamps, shots and tapes (2.5); receipts, refundable mail, decoding, equipping and the cold cap (2.6); docks (2.7);
- combine with its Ruzsa inequality, rigs, standbys and swaps with their balance (3.8); bids (3.9); wings, flights, slim rigs, the clip and stains (3.10);
- the radix register, rounding maps and the descent of widths (4.11); the scalarised two-objective programme (4.12);
- order-one Gaussian batches, band-cost bounds and the floor (5.13); narrow wings, kites, the fold, gaps, the seeder, the seed exchange and the seed law (5.14).

The consequences of the flow laws (0.15), the count of the integers of K in a cube (1.4(b)) and the Ruzsa inequality for the flow entropy (3.8(a)) are those the family's plan gives to the flow calculus, the lattice-point counts and the decks of PressureLawsAndTaggedPacketsPartIV and PressureLawsAndTaggedPacketsPartV; here they are stated and proved from the flow laws and the tiling of PressureLawsAndTaggedPackets §§1.8 and 2.12. The count of 1.4(b) is the case of a cube centred at 0, and no deck (3.8(a)) is used.

It cites and does not restate:
- scenes, frames and cells, signal models with the cut and product laws, ghost sequences and branch ideals, worlds with Tag and Carries, tests, flows, contexts, the flow laws, setups, desks, tickets, PowerTag, Vanish, batches and excess, edge and target_K (PressureLawsAndTaggedPackets §§1.1–1.11);
- the world rules and the tag rule (WAPI), Probing, Grading, Sensors and Laws, Harvest, Rebates, Gaussian coupons, Upgrade, Free, Scale, Fit, rate and SeedGate, Caps, Coarse, Calibrated and Destruction, the tiling radius with its fundamental domain, and caps from the pressure laws and rebates (PressureLawsAndTaggedPackets §§2.1–2.3, 2.5–2.9 and 2.11–2.13);
- interpolation of indicators by a point-separating algebra of locally constant functions with values in a field (Tau Ceti `LocallyConstant.exists_mem_subalgebra_eqOn_indicator_of_separatesPoints`), of which 1.2(d)(ii) is the refinement that asks only the pairs a function distinguishes to be separated.

The classes of PressureLawsAndTaggedPackets are hypotheses here. Their instances are the subjects of other parts of the family: WAPI of PressureLawsAndTaggedPacketsPartIII; the pressure laws, Harvest, Rebates and Gaussian of PressureLawsAndTaggedPacketsPartIV; the gates that contain SeedGate of PressureLawsAndTaggedPacketsPartV to PressureLawsAndTaggedPacketsPartX; and Destruction follows from the others by PressureLawsAndTaggedPackets §5.8. These names follow the family's numbering in twelve parts. The Downstream consumers and the Scope and ownership of PressureLawsAndTaggedPackets group the same instances under other names: the world rules, the tag rule, the pressure laws, harvest, rebates and Gaussian coupons under a PressureLawsAndTaggedPacketsPartII, and engines, the coarse input and the packet estimates under a PressureLawsAndTaggedPacketsPartIII.

*The analytic input.* No section uses a zero of a zeta function. The floor (5.13(c)) and the seed law (5.14(e)) have Destruction among their hypotheses and use only its caps, at the wing's order and at order 1, through 5.13(c); 5.13(c′), 5.13(c″), 5.14(e′) and 5.14(e″) state them from caps and from the rebates. Several sections use Harvest, whose instance takes as analytic input the qualitative prime number theorem, in Mathlib as `Chebyshev.tendsto_theta_div_atTop`. Calibrated(κ) and the effective count of primes, the statement P(1/2) of RankAndOrderOfVanishing §4.1, are neither a hypothesis nor a conclusion of any section here; PressureLawsAndTaggedPacketsPartXII obtains them, in its coarse step, through the elimination clause of Destruction. An unconditional use of either made in that way rests on PressureLawsAndTaggedPackets §5.8, and this roadmap gives no route to that section's step on zeros.

Boundaries:
- The coarse step, the cut, masks, payloads, packets and the propagation theorem are PressureLawsAndTaggedPacketsPartXII's; this roadmap takes nothing from it.
- The gate calculus (stages, the selector, games, tests at stations) is that of PressureLawsAndTaggedPacketsPartV to PressureLawsAndTaggedPacketsPartX; this roadmap uses no stage, selector, game or station, and seed gates only through the class SeedGate.
- The routes name the library's files and declarations; the library's encoders behind SeedGate and its intermediate objects in the proof of the descent are not stated here.

## Exact supplier contracts

### From Mathlib

- `Filter.atTop`, `Filter.Eventually`, `Filter.Frequently` ("for large w", "frequently"; 4.12, 5.13, 5.14).
- `ConvexOn` (convex functions on ℝ; 0.15).
- `csInf_le`, `le_csInf` (infima of nonempty sets of reals bounded below; 4.12(c)).
- `Real.exp`, `Real.log`, `Real.add_one_le_exp` (1 + u ≤ e^u; 4.11(b), 4.12), `Real.log_le_sub_one_of_pos` (log z ≤ z − 1 for z > 0) and `Real.one_sub_inv_le_log_of_pos` (1 − 1/z ≤ log z for z > 0) (1.1(d), 1.4(b), 3.10(a), 5.13(b)).
- `MeasureTheory.measure_biUnion_finset` (the measure of a finite disjoint union of measurable sets is the sum), `MeasureTheory.measure_biUnion_finset_le` (subadditivity over a finite family), `MeasureTheory.measure_mono` and `Real.volume_pi_closedBall` (a sup-norm ball of radius r in ℝ^ι has volume (2r)^#ι) (1.4(b)).
- `Nat.le_ceil` (4.11(b)).
- `Ideal.pow_right_mono` (I ≤ J gives Iⁿ ≤ Jⁿ; 1.1(a)).
- `Subalgebra` (1.2(d)(ii)).
- `IsGalois`, `NumberField.RingOfIntegers`, `NumberField.discr` (through PressureLawsAndTaggedPackets), `Real.eulerMascheroniConstant` (γ in target_K; 5.13(b)).
- `Chebyshev.tendsto_theta_div_atTop` (θ(x)/x → 1), named only in the paragraph on the analytic input.

### From TauCetiRoadmap.PressureLawsAndTaggedPackets

- §1.1: cells, positive cells, slabs; §1.3: the cut law and the product rule of a signal model; §1.4: ghost components, lifted projections, branch(v, j) and the signal of a map; §1.5: worlds, forward worlds, Tag_w and Carries.
- §1.6: tests, exact reads, pull-backs, retiming and shifts, determination and the order ≤ (reflexive, S ≤ S + T, preserved by pull-backs; an exact read determines its map at lower depths); §1.7: flows, contexts, Q_c, ent_c, reveals(s), Dom with its spectator clause, and rebates; §1.8: the flow laws (Q(v, s, 0) = 0, monotonicity, the product law, invariance under reindexing, the reveal law, convexity, Q(v, 0, exact(d, f)) ≤ d·ent(f), ent ≤ rangeLog) and the nonnegativity of costs and of ent.
- §1.9: setups, desks, tickets, liquid, H, e, ht, Carries, Dom, Vanish, Tag_x(b, f) and PowerTag, with PowerTag passing to bands inside b and to lower orders; §1.10: batches, Tagged, Cube and excess; §1.11: edge and target_K.
- §2.1: WAPI (the tag rule transports tags along Carries for K Galois); §2.2: Probing (desks' worlds are forward; quiet maps have zero entropy); §2.3: Grading (flow laws, fresh desks, ticket monotonicity, merges, images, kernels and blocks); §2.5: Sensors (its sensor clause) and Laws; §2.6: Harvest (its clause for a Galois field mapped into the setup's field); §2.7: Rebates; §2.8: Gaussian, vol_K, feeG_b and span; §2.9: Upgrade, Free, Scale, Fit, rate, Cube of an element and SeedGate(D); §2.11: Caps, Coarse, Calibrated and Destruction; §2.12: the tiling radius r_F with its fundamental domain of volume |d_F|^(1/2) for the Hartley vectors of O_F inside the sup-ball of radius r_F; §2.13: caps from Laws and Rebates for Galois fields; §5.8, named only in the paragraph on the analytic input.

### Compared only

- Tau Ceti `LocallyConstant.exists_mem_subalgebra_eqOn_indicator_of_separatesPoints` (TauCeti/Topology/LocallyConstant/SeparatesPoints.lean): a subalgebra of the locally constant functions with values in a field that separates points agrees on every compact set with the indicator of every clopen set. Named in 1.2(d)(ii) as the point-separating case; no route here uses it.
- ParetoEfficiencyAndScalarization (weighted-sum scalarisation of Pareto efficiency), in the classification of 4.12.
- OAI26RHE 3.6.9 and Definition 3.127 (p. 261), 3.6.10 and Lemma 3.130 (p. 264): the manuscript's infimum at a prescribed width and its lemma on packets at high frequencies, whose library form, the coarse input, PressureLawsAndTaggedPacketsPartXII proves from this roadmap. The manuscript's comparison of widths (3.6.9, p. 261) also reveals a radix sum of independent copies first, and then their quotients by the ceiling of the ratio of the sides, in archimedean coordinates with representatives of least sup-norm and in basis coordinates with standard lowest digits; 4.11 keeps the register and replaces the quotients by rounded digits.

## References

- [OAI26RHE] OpenAI, *The Riemann hypothesis for elliptic curves over Q and their symmetric powers*, OpenAI Math Release preprint, December 19, 2026 edition (machine-written, not peer reviewed): 3.6.9 and Definition 3.127 (p. 261); 3.6.10 and Lemma 3.130 (p. 264).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI/NumberTheory, commit 25d68c0 (Lean 4 with Mathlib; machine-written, unrefereed): RC/Sharp/Protocols, RC/Sharp/LP.lean and RC/Sharp/LP, RC/Flow/Motion.lean, RC/Flow/TestLemmas.lean, RC/Flow/Deck.lean, RC/DeskTheory/Core.lean, RC/DeskTheory/Vanish.lean, RC/Analytic/Box.lean and RC/Analytic/Calibration.lean, at the declarations named in each section.
