# Roadmap: pressure laws and tagged packets, part IV

**Summary.** The programme this roadmap serves ends in three results that the source collection's formal assemblies reach from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (ZerosOfEllipticLFunctions); the rank of such a curve equals the order of its L-function at s = 1 (RankAndOrderOfVanishing); and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). It serves them through PressureLawsAndTaggedPackets, whose pressure laws, harvest, rebates and Gaussian coupons it proves for setups built here, these classes being hypotheses of that roadmap's statements, among them its destruction theorem; PressureLawsAndTaggedPacketsPartV and PressureLawsAndTaggedPacketsPartX are planned to build on its flow calculus, its kits and its tilings of rings of integers; it proves none of the three results.

It is the fourth of twelve parts restating the formal library behind the pressure chapter of a machine-written manuscript on the Riemann hypothesis for elliptic curves over ℚ. PressureLawsAndTaggedPackets states its interfaces as conditions on a *setup*: desks over a number field K, a cost Q(v, s, t) for every context of desks, place or none v, starts s and test t (a *flow*), tickets, heights and worlds at the finite places. Here costs C over a scene S and K give *reels*, families of charged configurations indexed by clocks and priced along a horizon filter; ready reels are *stations*; a *kit* of C prices tapes of probes at none and at every finite place and gives each station a world. The setup of a kit has the stations as desks and takes its heights from a tight credit on the monoid of stations; an *estate* makes the labs at the finite places those of arenas of C.

Its headline theorems:
- *The pressure laws.* If K is Galois over ℚ, S a scene and C costs over (S, K) with an arena at every embedding K → ℂ_p, the setup of some kit of C has the pressure laws (Probing, Grading, Angular, Sensors). The library proves this under the world and tag rules, which hold.
- *Harvest and rebates.* Under the prism statement, every setup over a Galois field with the pressure laws has the harvest, the qualitative prime number theorem being its only analytic input, and every setup over a number field whose flow satisfies the flow laws and which has Probing has the rebates. The prism statement holds, so both hold outright.
- *Gaussian coupons.* Every setup with Sensors over a number field F with a finite place (p, ι) whose residues lie in ℤ/p has Gaussian coupons with constant 2(r_K + p) for every K → F; every number field has such places.
- *Sectors.* The angular measure on the slopes ℝ^ι, Lebesgue measure with density c_d·(1 + ‖x‖²)^(−(d+2)/2), d = #ι, is the multivariate t law with two degrees of freedom and scale matrix I/2, and it is the law of the slope of a standard Gaussian vector of ℝ^({∗} ⊔ ι) tilted by √(2π)·max(p_∗, 0). So every set of slopes cut out by finitely many linear inequalities has angular measure √(2π)·∫ p_∗ dγ over the open cone where p_∗ > 0 and the nontrivial inequalities hold strictly; for a sector K, a compact such set with interior, this mass is the chamber weight of its normals, and for every kit with an estate the fresh sector desk of K on α has height 0 and entropy mass(K)·log#α.

PressureLawsAndTaggedPackets supplies the setting and the interfaces; PressureLawsAndTaggedPacketsPartII configurations and the cost class; PressureLawsAndTaggedPacketsPartIII arenas, Frobenius elements, Witt prisms, the prism statement and the world and tag rules; DiophantineApproximationAndTranscendence the simultaneous Dirichlet approximation with which the recurrence over periods starts; StandardDistributions the multivariate t law. The other suppliers, among them the entropy calculus of flows and the Gaussian width, are listed in the supplier contracts at the end.

Below, Layer 1 gathers the calculus of the flow laws; Layer 2 builds kits, their setups and estates and proves the pressure laws; Layer 3 treats primes in windows, a recurrence over periods, the harvest and the rebates; Layer 4 counts lattice points by tilings, proves the Gaussian coupons and assembles every interface for the setup of a kit; Layer 5 treats slope sectors, their mass and fresh sector desks.

## Conventions

- **Sources and status.**
  - OAI26RHE is the manuscript, cited by printed numbers. OAI26lib is its formal library at commit 25d68c0; its locators are paths followed by declaration names in plain type, abbreviated RC = lean/OAI/NumberTheory/RankCircuits, DT = RC/DeskTheory, AN = RC/Analytic, RP = RC/Rectangle/Probe and WI = lean/OAI/NumberTheory/EllipticRank/Apex/Wind. They are the library's names, not Lean names of this roadmap. Both texts are machine-written and unrefereed.
  - Every section carries a status. *T1*: the route written is complete from Mathlib, the cited sections and earlier sections. *T2*: the statement is exact; the route is an outline naming the library's steps in order with what each takes, and the detailed proof is the collection's at the files named. "Proved in the collection's Lean development" means that the library has a declaration with a closed term for the statement; nothing is built here, and no statement rests on the library being free of sorry. A section that only defines has status *definitions*.
  - The class names Probing, Grading, Angular, Sensors, Laws, Harvest, Rebates, Gaussian and Destruction are those of PressureLawsAndTaggedPackets §§2.2–2.11; WAPI (the world and tag rules) is that of PressureLawsAndTaggedPackets §2.1, and the prism statement PrismAPI that of PressureLawsAndTaggedPacketsPartIII §3.7.
- **Numbering.** Other parts of the family cite the sections of this roadmap as §1–§11; here the minor id is that number:

  | Cited as | Here | Subject |
  | --- | --- | --- |
  | §1 | 1.1 | consequences of the flow laws |
  | §§2–3 | 2.2–2.3 | kits, estates and the theorem; the four classes |
  | §§4–7 | 3.4–3.7 | primes in windows; simultaneous approximation and a recurrence; the harvest; the rebates |
  | §§8–9 | 4.8–4.9 | tilings, lattice points and volumes; the Gaussian coupons |
  | §§10–11 | 5.10–5.11 | slope sectors and their mass; fresh sector desks |
  | §2(b) | 2.12(a) | the pressure laws for costs with arenas |
  | — | 4.12 | every interface for the setup of a kit |

  A citation "§n" or "§n(x)" of this roadmap in the other parts of the family, for n from 1 to 11, means the section with minor id n here and its clause (x). The clause labels are those the other parts cite, except that §2(b) is 2.12(a), since it needs the four classes of 2.3, which need the definitions of 2.2; the clauses 1.1(o), 2.2(o), 2.2(c), 2.12(b), 3.6(c), 3.7(b), 4.9(b), 5.10(g), 5.10(h) and 5.11(b), and the API bullets, have no counterpart in that numbering.
- **Fields and places.** As in PressureLawsAndTaggedPackets (Conventions): K, L, F are number fields, n_K = [K : ℚ], wt_K = 1/n_K, R_K = log|d_K|/n_K, Arch K is the set of ring maps K → ℂ, har_σ(x) = Re σ(x) + Im σ(x) is the Hartley coordinate, and a finite place is v = (p, ι_v) with ι_v : K → ℂ_p a ring map. p is *unramified* in K when p ∤ d_K. For K Galois and v : K → ℂ_p, Frob_v is the Frobenius element of PressureLawsAndTaggedPacketsPartIII §3.6(a), and products in Gal(K/ℚ) are compositions: v ∘ Frob_v^j σ is x ↦ v(Frob_v^j(σ(x))).
- **Bands.** A band b = (a, b) has 0 < a < b, with ℓ_b = log(b/a) and μ_b = 1/a − 1/b; rangeLog f = log#range(f) (PressureLawsAndTaggedPackets, Conventions).
- **Tests and flows.** Reads, tests, ≤ on tests, flows, contexts, Q_c, ent_c, reveals and the flow laws are those of PressureLawsAndTaggedPackets §§1.6–1.8. For a test t on Ω and g : Ω′ → Ω, t∘g is t pulled back along g. Starts are maps s : I → ℝ; s + x adds x to every start and (d)_i is the constant start d.
- **Configurations and costs.** Sites, the site 0, core(r) = (r, 0) and Mix_t on sites are those of PressureLawsAndTaggedPacketsPartII §1.1. Configurations, validity, goodness (every size ≥ 0), holding, record(p, f), the operations pull, prod, shift and scale, and rate(b) = log((a + b)²/(4ab)) are those of PressureLawsAndTaggedPacketsPartII §1.2; costs C over (S, K), the flavours cold, fin(v) and arch(σ), the laws diag and cert, clusters and certificates those of PressureLawsAndTaggedPacketsPartII §1.3. C_w(c) is the cost of c at the flavour w, and send(d, f) = record(core(d), f).
- **The toll, with a witness.** toll(p, j) = p^(−max(j,0))·log p for a prime p and j ∈ ℤ. toll(3, 0) = toll(3, −1) = log 3 ≈ 1.098612 and toll(3, 2) = (log 3)/9 ≈ 0.122068: it is the mesh p^(−j)·log p of the shift max(j, 0) in a Witt prism (PressureLawsAndTaggedPacketsPartIII §3.7), constant for j ≤ 0.
- **The prime count, with a witness.** W(x) = Σ_(log p ≤ x) log p = θ(e^x), θ Mathlib's `Chebyshev.theta`; W(log 10) = log 2 + log 3 + log 5 + log 7 = log 210 ≈ 5.347108. The qualitative prime number theorem is W(x) − e^x = o(e^x), which Mathlib `Chebyshev.tendsto_theta_div_atTop` proves; statements below that the library makes under it hold without hypothesis.
- **The angular constant, with a witness.** For d ≥ 0, c_d = ∫_0^∞ (r/√(2π))^(d+1)·(2π)^(−(d+1)/2)·e^(−r²/(4π)) dr, which is Γ((d+2)/2)/π^(d/2) (5.10(g)): c_0 = 1, c_1 = 1/2 and c_2 = 1/π ≈ 0.318310.
- **Two words with other meanings.** A *test* of 1.1 is a test of PressureLawsAndTaggedPackets §1.6, not a test of an arena of PressureLawsAndTaggedPacketsPartIII §1.2. A *tiling* of 4.8 is a bounded measurable tile whose translates partition a space.
- **Junk values.** The price of a reel (2.2) is an infimum of real numbers; it is used for rolls, where it is a limit (2.2, API). The mounted price of a reel is a limit along the horizon and the lab's price a limit along the anchors (Mathlib `limUnder`, a junk value where no limit exists); the lab's price is used for runs of ready reels, where the limit along the anchors is attained.

## Layer 1: the flow calculus

This layer derives from the flow laws alone, or cites from PressureLawsAndTaggedPacketsPartXI §0.15, the calculus of costs and entropies that the later layers and the later parts of the family use: the order on tests, monotonicity and shift invariance, growth under shifted reads, products and additive tests, and the calculus of ent.

### 1.1 Consequences of the flow laws

The definitions are these, for a test t on a set Ω (PressureLawsAndTaggedPackets §1.6) and reals d, x.
- t is *bounded by d* if every read of t has depth at most d.
- *t shifted by x* adds x to the depth of every read of t.
- For an abelian group A, a test t on A is *additive* if t pulled back along (y, y′) ↦ y − y′ is ≤ t∘pr₁ + t∘pr₂ on A × A.
- For f : Ω_c → A and g : Ω_c′ → A, f ⊕ g is the map (y, y′) ↦ f(y) + g(y′) on Ω_c × Ω_c′.

**Statement.** Let a flow satisfy the flow laws (PressureLawsAndTaggedPackets §1.8); let c, c′ be contexts with desks indexed by I and I′, e_i the entropy e of the i-th desk of c, v a place or none, s, s′ starts, t, u tests, Q = Q_c and ent = ent_c.

(o) *The order on tests.* Reflexivity of ≤, S ≤ S + T, the preservation of ≤ by pull-backs and the determination of a map by its exact read at every lower depth are PressureLawsAndTaggedPackets §1.6, cited. Further: ≤ is transitive; 0 ≤ T; T ≤ S + T; S + T ≤ U if and only if S ≤ U and T ≤ U; shifts preserve ≤; T ≤ T shifted by x for x ≥ 0; exact(d, f) ≤ T if and only if T determines f at depth d, so exact(d, f) ≤ exact(e, f) for d ≤ e by those lower depths; a test pulled back along a constant map is ≤ every test; every test is bounded by some d, and boundedness passes to pull-backs and, with d + x, to shifts by x. The tests 0 and exact(d, id_A) are additive, and additive tests are closed under sums, shifts and pull-backs along additive maps.

(a) Q(v, s, t) ≥ 0 (PressureLawsAndTaggedPackets §1.8, cited); t ≤ u gives Q(v, s, t) ≤ Q(v, s, u); t ≤ reveals(s) gives Q(v, s, t) = 0; u ≤ t + reveals(s) gives Q(v, s, t + u) = Q(v, s, t).

(b) For s ≤ s′, Q(v, s, reveals(s′)) = Σ_i (s′_i − s_i)·e_i. If s_i ≤ d for all i, then Q(v, s, exact(d, f)) = Σ_i (d − s_i)·e_i for injective f, and Q(v, s, t) ≤ Σ_i (d − s_i)·e_i for t bounded by d.

(c) Q(v, s + x, t shifted by x) = Q(v, s, t) for every real x (PressureLawsAndTaggedPacketsPartXI §0.15(a), cited).

(d) Q(v, (d)_i, exact(d + x, f)) ≤ x·ent(f) for x ≥ 0. If u ≤ exact(d, f) and x ≥ 0, then Q(v, s, t + u shifted by x) ≤ Q(v, s, t + u) + x·ent(f); if moreover u shifted by −x is ≤ t + reveals(s), then Q(v, s, t + u) ≤ Q(v, s, t) + x·ent(f).

(e) On the product context c × c′ with starts (s, s′), t∘pr₁ costs Q_c(v, s, t) and u∘pr₂ costs Q_c′(v, s′, u). Let t be an additive test on an abelian group A, f : Ω_c → A and g : Ω_c′ → A. For h : Ω_c → A with t∘h ≤ reveals_c(s) and every test u′ on Ω_c, Q_c(v, s, t∘(f + h) + u′) = Q_c(v, s, t∘f + u′). For every test u on Ω_c′, Q_c(v, s, t∘f) + Q_c′(v, s′, u) ≤ Q_(c×c′)(v, (s, s′), t∘(f ⊕ g) + u∘pr₂), with equality when t is bounded by some d ≤ s′_i for all i; in particular Q_c(v, s, t∘f) ≤ Q_(c×c′)(v, (s, s′), t∘(f ⊕ g)).

(f) ent(f) ≥ 0, and so every desk has e ≥ 0 (PressureLawsAndTaggedPackets §1.8, cited); ent(h∘f) ≤ ent(f), with equality for injective h, and constant maps have ent 0 (PressureLawsAndTaggedPacketsPartXI §0.15(c), cited), so ent(f) ≤ ent(g) when g(y) = g(y′) implies f(y) = f(y′), since then f = h∘g for a map h; ent(f) = Σ_i e_i for injective f and ent(f) ≤ Σ_i e_i always; ent(y ↦ (f(y), g(y))) ≤ ent(f) + ent(g), and on c × c′, ent((y, y′) ↦ (f(y), g(y′))) = ent_c(f) + ent_c′(g) (PressureLawsAndTaggedPacketsPartXI §0.15(c), cited); for f : Ω_c → A, g : Ω_c′ → A (A an abelian group) and every u on Ω_c′, ent_c(f) + ent_c′(u) ≤ ent_(c×c′)((y, y′) ↦ (f(y) + g(y′), u(y′))) (the triangular law, PressureLawsAndTaggedPacketsPartXI §0.15(d), cited).

Route (T1).
- Two facts on a convex φ : ℝ → ℝ. If φ(x + a(y − x)) ≤ C + a·D for every a ≥ 1, then φ(y) ≤ φ(x) + D: y lies between x and x + a(y − x), so φ(y) ≤ (1 − 1/a)φ(x) + C/a + D, and a → ∞. If φ is constant, equal to k, on [d, ∞), then k ≤ φ(0): otherwise the slopes of φ would decrease across d.
- (o) From the definitions of PressureLawsAndTaggedPackets §1.6: the relation Can of a sum contains those of its summands, a read determined at depth e is determined at every lower depth, and a constant map is determined by every test.
- (a) Nonnegativity is cited; the rest is the laws empty and mono, using t ≤ u ≤ u + reveals(s).
- (b) The law ready at t = 0. For injective f, exact(d, f) and reveals((d)_i) are each ≤ the other (each symbol is a function of the identity, which f determines), and a test bounded by d is ≤ reveals((d)_i).
- (c) is cited.
- (d) The first clause is the law aligned at starts 0 moved by (c). For the second, z ↦ Q(v, s, t + u shifted by z) is convex (starts fixed); for a ≥ 1 and E above the starts, the depths of t and d, t + u shifted by ax is ≤ reveals((E)_i) + exact(E + ax, f), so by ready and the first clause its cost is at most Σ_i (E − s_i)·e_i + ax·ent(f), and the first fact on convex functions gives the claim. The third clause is the second applied to u shifted by −x, with (a). At u = exact(d, f) and x = d ≥ 0, with every s_i ≥ 0 (so that exact(0, f) ≤ reveals(s)), the third clause is the growth bound of PressureLawsAndTaggedPacketsPartXI §0.15(b); here it holds for every u ≤ exact(d, f) and all starts.
- (e) The law prod with one test 0 gives the first sentence. Additivity gives t∘(f + h) ≤ t∘f + t∘(−h) and t∘f ≤ t∘(f + h) + t∘h, and t∘(−h) ≤ t∘h, a constant being free; (a) then gives the second. In the bounded case t∘g∘pr₂ ≤ reveals(s′), so the second sentence on c × c′ for f∘pr₁ and h = g∘pr₂, with prod, gives equality. In general move the starts of c′ by x and shift u∘pr₂ by x: the cost is convex in x (law convex), constant for large x, where it equals the bounded case, by (c) on c′; the second fact on convex functions at x = 0 gives the inequality.
- (f) ent(f) = Q(none, 0, exact(1, f)). Injective f, and the bound by Σ_i e_i, are (b) at s = 0 and d = 1, exact(1, f) being bounded by 1; and e = ent(id), so e ≥ 0 by the cited nonnegativity of ent. The composition, constant, pair, product and triangular clauses are cited, and the bound by ent(g) is the composition clause read through the factorisation f = h∘g (h is defined on the image of g and extended arbitrarily).

The flow entropy is a price, not a Shannon entropy: (f) is its whole calculus here, and the entropy inequalities of probability are not used.

*Needs:* PressureLawsAndTaggedPackets §§1.6, 1.7 and 1.8; PressureLawsAndTaggedPacketsPartXI §0.15; Mathlib `ConvexOn`, `Multiset`.

Locators: OAI26lib RC/Flow/Test.lean (Test.pull, Test.shift, Test.Bounded, Test.Additive), RC/Flow/TestLemmas.lean (the calculus of ≤: Test.add_le, Test.exact_le, Test.pull_mono, Test.shift_mono, Test.le_shift, Test.pull_const, Test.exists_bounded, Test.Additive.add, Test.additive_exact_id), RC/Flow/Raw.lean (Flow.Laws), RC/Flow/Motion.lean (Q_mono, Q_eq_zero, Q_add_eq, Q_reveals, Q_exact_inj, Q_bound, Q_shift, Q_aligned, Q_growth, Q_add_le, Q_prod_fst, Q_pull_free, Q_free_snd, Q_triangular, Q_delete, ent_mono, ent_comp_eq, ent_const, ent_inj, ent_le, ent_pair_le, ent_prod, ent_triangular, e_nonneg); proved in the collection's Lean development.

*Status:* definitions; (c) and the clauses of (a) and (f) marked cited are citations; the rest of (o) and (a)–(f) T1.

**Checks.**

- *One desk.* For a context of one desk, ent of the identity is e, by (f) with f injective; for a product of two one-desk contexts, (f) gives ent of the identity e₁ + e₂, as (b) does at s = 0, d = 1.
- *The order of the starts in (b).* For one desk of entropy e and starts s′ < s, reveals(s′) ≤ reveals(s), so (a) gives Q(v, s, reveals(s′)) = 0; the formula of (b) read without s ≤ s′ would give the negative value (s′ − s)·e.
- *An additive and a non-additive read.* On A = ℤ/3, exact(1, id) is additive: x − y is a function of (x, y). The exact read of the indicator f of 0 is not: f(1) = f(2) = 0, while f(1 − 1) = 1 and f(1 − 2) = 0, so f(x − y) is not a function of (f(x), f(y)).

### Examples

The one-desk and two-desk contexts with ent(id) = e and e₁ + e₂; the exact reads of the identity and of an indicator on ℤ/3.

### Dependencies

1.1 needs PressureLawsAndTaggedPackets §§1.6, 1.7 and 1.8 and PressureLawsAndTaggedPacketsPartXI §0.15.

## Layer 2: kits, estates and the pressure laws

This layer defines clocks, the horizon, shots, reels and their prices, stocks, ready reels and stations, labs and kits, the setup of a kit with heights from a tight credit, estates and traffic; it proves that some kit has an estate and that the setup of a kit with an estate has the four classes, so the pressure laws.

### 2.2 Kits, estates and the theorem

Let K be a number field, S a scene (PressureLawsAndTaggedPackets §1.1) and C costs over (S, K) (PressureLawsAndTaggedPacketsPartII §1.3). Sets of labels Ω, α are finite and nonempty where prices are taken. The definitions are the library's (DT).

- *Clocks and the horizon.* A *clock* is a map x : ℕ → ℝ, its scales, ordered and added coordinatewise; now(x) = x(0) is the slowest scale, rest(x) = (x(n + 1))_n, and cons(t, x) prepends t. Let slow be the ultrafilter on ℝ that Mathlib's `Ultrafilter.of` chooses finer than atTop. The *tick* of a filter f on clocks is the filter of the sets Y such that, for slow-most t, f-most x have cons(t, x) ∈ Y. A *horizon* is a proper filter h on clocks with h ≤ atTop and tick(h) = h; one exists ((o)), and the library fixes one, written horizon. A map from clocks is *light* if it lies in the least class that contains the constant maps and contains g whenever every g(cons(t, ·)), t ∈ ℝ, lies in it.
- *Shots and bills.* A *shot* on Ω is a pair (c, q) of a configuration c on Ω and a real charge q; shots add, and pull, shift and scale act on c, scale multiplying q too. Its *bill* at a flavour w is C_w(c) − q. Adv(u, d, z) holds when the configuration of z is pushed from those of u and d (Push: for every t ∈ (0, 1), Mix_t of the configurations of u scaled by 1/(1 − t) and of d scaled by 1/t gives that of z, Mix_t as in PressureLawsAndTaggedPacketsPartII §1.2) and the charge of z is the sum of theirs.
- *Reels, quotes and prices.* A *reel* on (Ω, α) is a family of shots on Ω indexed by clocks with a *port* Ω → α. Its *trial* under a configuration T on α at the clock s is its shot at s with T pulled back along the port added. It is *ported* if its shot at every clock s ≥ 0 holds the port at the site 0. A *quote* of x is a shot u with valid configuration such that, for every clock a, there are shots d(t) whose cold bills tend to 0 along the horizon and which, for horizon-most t, are valid, hold the port at 0 and satisfy Adv(u, d(t), shot of x at t − a). The *price* of x at w under T is the infimum, over the quotes u, of the bill at w of u with T pulled back along the port added.
- *Pulses, rolls and stocks.* x is a *pulse* if its shots are light, valid at every clock s ≥ 0, and, for every clock a, the cold bills of its shots at s − a tend to 0 along the horizon. Joined(x, y, z) holds when the three ports agree and Adv(shot of x at s, shot of y at t, shot of z at s + t) for s, t ≥ 0. x *reaches* z if some ported pulse y has Joined(x, y, z); a *roll* is a pulse that reaches itself. A *stock* is a pulse with an onto port that is ported, joined with itself (Joined(x, x, x)) and homogeneous (its shot at r·s is its shot at s scaled by r, for r, s ≥ 0).
- *Ready reels and stations.* x is *behind* if any two distinct labels are separated by some f : α → {0, 1} such that, for every a, horizon-most shots hold f ∘ port at some site core(d) with d ≤ a. A *rail* through x of slope r is a family (M_a)_(a∈ℝ) of ported pulses with the port of x, M_0 = x, Joined(M_a, M_b, M_(a+b)), the shot of M_(ta) at the clock t·s equal to the shot of M_a at s scaled by t for t ≥ 0 and s ≥ 0 (DT/Roll.lean, Scaled), and the charge of M_a at every clock that of x plus a·r; it is *mobile* if moreover, for a ≥ 0 and horizon-most clocks s, the configuration of M_a at s matches shift_(−a) of the configuration of x at s plus send(0, port). Two configurations on Ω *match* when some configuration is reached from each by finitely many *amendments*, an amendment adding record(m, g) for sites p, q, m with Mix_t(p, q, m) for some t ∈ [0, 1] (PressureLawsAndTaggedPacketsPartII §1.1) such that the configuration already holds g at p and at q (DT/Recover.lean, Amend, Match); by the laws mono, free and convex of the costs, matching valid configurations have equal costs at every flavour (Match.cost). For a roll x and f : α → β, H(f) is the cold price of x under send(1, f) (DT/Chase.lean, H), and e(x) = H(id). x is *ready* if it is a stock, behind and mobile along some rail of slope e(x). A *station* on α is a ready reel on some finite nonempty Ω with port to α.
- *Labs and kits.* A *query* on α for ports P is a probe (d, l, f) of PressureLawsAndTaggedPackets §1.6: a depth d ∈ ℝ, a label l of P and a map f : α → Val(l). A *tape* is a finite multiset of queries; it is pulled back along g : β → α by composing every f with g, and {(d, l, f)} is the tape of one query. A pair (x, w) of a configuration and a tape on α is *legitimate at the anchor h* when x is valid and holds every f of w at core(h). For real s, Mix_s on triples of tapes is the least relation that contains (w, w, w), is closed under sums and contains ({(d, l, f)}, {(e, l, f)}, {((1 − s)·d + s·e, l, f)}). A *lab* at a flavour φ with ports P gives a real cost(h, x, w) for every anchor h ∈ ℝ, every finite nonempty α and every configuration x and tape w on α, with the following laws, in which α and β are finite and nonempty and every pair named is legitimate at h (DT/Lab.lean, Lab): *base*, cost(h, x, 0) = C_φ(x) for valid x; *prod*, cost(h, prod(x, y), w∘pr₁ + u∘pr₂) = cost(h, x, w) + cost(h, y, u) for (x, w) on α and (y, u) on β; *pull*, cost(h, pull_e x, w∘e) = cost(h, x, w) for every bijection e : β → α; *mono*, cost(h, x, w) ≤ cost(h, x + y, w + u); *free*, cost(h, x + record(p, g), w) = cost(h, x, w) when x holds g at the site p; *convex*, cost(h, z, r) ≤ (1 − s)·cost(h, x, w) + s·cost(h, y, u) for s ∈ [0, 1], Mix_s(x, y, z) on configurations (PressureLawsAndTaggedPacketsPartII §1.2) and Mix_s(w, u, r) on tapes; *anchor*, cost(h, x, w) = cost(h′, x, w) when (x, w) is legitimate at h and at h′; *exact*, cost(h, x, w + {(d, l, f)}) ≤ cost(h, x, w) when x holds f at core(h) and at core(d); *shallow*, cost(h, x, w + {(d, l, f)}) ≤ cost(h, x, w) when w contains (e, l, f) with d ≤ e; *diff*, cost(h, x, w + {(d, l, f − g)}) ≤ cost(h, x, w) when w contains (d, l, f) and (d, l, g). The *simple lab* at φ is cost(h, x, w) = C_φ(x): base and anchor hold by definition, prod, pull, mono, free and convex are the laws of the same names of the costs (PressureLawsAndTaggedPacketsPartII §1.3), and exact, shallow and diff hold with equality. For a reel x on (Ω, α) with port π, a test t on α, an anchor h and a clock s, the *metered bill* is the lab's cost at h of the configuration c_s + send(h, π) + pull_π(m(t)) and the tape pull_π(w(t)), minus q_s, where (c_s, q_s) is the shot of x at s, m(t) is the configuration that records each exact read (d, f) of t as send(d, f), and w(t) is the tape of the probes of t (DT/Meter.lean, stage, meter); the *mounted price* of x at h under t is the limit of the metered bills along the horizon (DT/Mount.lean, raw, mount). The lab's *price* of x under t is the limit of the mounted prices as the anchor h → −∞, minus the price of x at φ under 0 (DT/Run.lean, Lab.pay). A *kit* of C is a lab at none (the cold flavour) and at each finite place v of K, with the ports of PressureLawsAndTaggedPackets §1.9, and a world at p on α (PressureLawsAndTaggedPackets §1.5) for each station on α and finite place v = (p, ι_v).
- *Flux, potential, budget and credits.* For a function P on flavours and a finite set s of finite places, flux(P, s) = wt_K·(Σ_σ (P_arch(σ) − P_cold) + Σ_(v∈s) (P_fin(v) − P_cold)). For a reel x and a configuration T, pot_x(T) is the infimum over s of flux(w ↦ price of x at w under T, s); the *budget* of x is the infimum of pot_x(T) over good T. Products of stations, up to isomorphism of reels, form a commutative monoid Classes(C) with the budget as a function ≥ 0 on it. A *credit* under a function B ≥ 0 on a commutative monoid R is m : R → ℝ with 0 ≤ m ≤ B and m(x) + m(y) ≤ m(x + y), *tight* if for every x and ε > 0 some n > 0 and y have B(n·x + y) < n·(m(x) + ε) + m(y). cap is the library's choice of a tight credit under the budget on Classes(C) ((o)).
- *The setup of a kit.* For a kit k, the setup over (K, S) has as desks on α the stations on α; the cost at v of a context c with starts s and test t is the price, by the lab of k at v, of the product of the reels of its desks, the i-th placed at s_i (its shots shifted by s_i), under t; a desk x has a *certified ray* at a site p when the cold price of x under record(p, id) is 0; its worlds are those of k; its height is ht_x = pot_x(0) − cap(x), and its tickets are priced by liquid_x(t) = ht_x + wt_K·Σ_σ (P_σ(t_σ) − P_σ(0)), P_σ(T) the price of x at arch(σ) under the configuration that records each exact read of T at the core of its depth.
- *Hot labs, watching and estates.* Assume the world rules (PressureLawsAndTaggedPackets §2.1). For an arena R of C at v = (p, ι_v) (PressureLawsAndTaggedPacketsPartIII §1.2), the *hot lab* of R has the ports of PressureLawsAndTaggedPackets §1.9 at v, whose labels are the labels l = (F, U, k) of PressureLawsAndTaggedPackets §1.5 with values in A_inf, and prices a legitimate pair (x, w) at h by the cost that R gives x and the tests translated from w at the anchor h: each query (d, l, f) of w with l = (F, U, k) becomes the k tests (F, p^j·U, h, ω_(n,j) ∘ f, 0, d − h) of R, n = 0, …, k − 1 (frame, window, centre, word, and the target r ↦ (d − h)·r). Here j = j(l, d − h) is an integer, depending on l and d − h only, with p^j·(d − h)·q₁ ≤ log p on U; ω_(n,j) is the word on A_inf with ω_(0,j) the cut by (F, p^j·U) of the leaf ghost_j and ω_(n+1,j) = p^(−1)·(ω_(n,j) − ω_(n,j−1)^p), and ω_(n,j) ∘ f, the word on α whose leaves are those of ω_(n,j) composed with f, has the value ghost_j(D^n(proj_(F,U)(f))) in every world on α (PressureLawsAndTaggedPackets §§1.3–1.5). Under the world rules the cost does not depend on the integers j, and the hot lab is a lab at fin(v) (DT/Translator.lean, Translator.wick, Translator.translate, Translator.cost_eq, hotLab; RC/WCompiler.lean, WLabel.test, WLabel.compile, WLabel.eval_word). A reel x *watches* R through a world u when, for horizon-most clocks s, the profile that R gives the shot of x at s with no test, read through the port at centre 0, is defined, and these profiles tend along the horizon to the profile N_u of u (DT/Sees.lean, Sees; DT/Watch.lean, Watches). Under WAPI, an *estate* of a kit k is an arena of C at every finite place v such that the lab of k at v is the hot lab of that arena and the reel of every desk watches it through the desk's world at v.
- *Traffic.* For reels x on (Ω, α) and y on (Ω′, β) and f : β → α, Inlet(x, y, f) holds when some onto g : Ω′ → Ω has f ∘ port_y = port_x ∘ g and every shot of y is the pull-back along g of the shot of x at the same clock plus some configuration. The *residual* of x along f attaches send(1, f), and its *flight* along f and a configuration T attaches T to the residual and rebases along f (DT/Edge.lean, residual, flight). A kit has *traffic* when: Inlet(x, y, f) for ready x, y gives Carries(x, id; y, f) between their desks; the desk of x carries the identity into the desk of its residual along f, on which f vanishes (Vanish); and for onto f and good T the desk of x carries f into the desk of its flight (DT/Traffic.lean, Traffic).

**Statement.**

(o) A horizon exists. For every commutative monoid R and every B : R → ℝ with B ≥ 0 there is a tight credit under B.

(a) Under WAPI, for costs C over (S, K) with Arenas for C (PressureLawsAndTaggedPacketsPartIII §1.2), some kit of C has an estate: its lab at none is the simple cold lab, its lab at v is the hot lab of the arena at v, and the world of a station x at v is a world through which x watches that arena.

(c) Without the hypothesis WAPI, (a) holds: for costs C over (S, K) with Arenas for C some kit of C has an estate.

The clause that the other parts cite as §2(b), the pressure laws for the setup of that kit, needs the four classes of 2.3 and is 2.12(a).

API.
- *Prices of rolls are limits.* For a roll x and good T, the price of x at w under T is the limit along the horizon of the bills at w of its trials under T; the price is monotone in T, its cold price under 0 is 0, its price at fin(v) is at most its cold price, and the sum over a finite set s of finite places of (cold price − price at fin(v)) is at most the sum over σ of (price at arch(σ) − cold price), as the law pf of the costs (DT/Roll.lean, Roll.tendsto, Roll.mono, Roll.cold_zero, Roll.fin_le, Roll.pf).
- *Stocks.* Every stock is a roll; for a stock, the price under a push of T and U is at most the price under T plus the cold price under U, and the cold price is homogeneous under scaling of T (DT/Roll.lean, Stock.roll, Stock.price_push, Stock.scale).
- *Ready reels.* Products of ready reels are ready; a ready reel moved by a ≥ 0 gains a·e(x): the price under send(a, id) plus T shifted by a is the price under T plus a·e(x) (DT/Ready.lean, Ready.prod, Ready.move).
- *Heights.* ht_x ≥ 0 and ht of a product is at most the sum; liquid_x(0) = ht_x; cap is monotone along budgets that are monotone in every context (DT/Capital.lean, ht_nonneg, ht_prod, cap_mono; DT/Liquidity.lean, liquid_zero).
- *The desk of a ready reel.* For a kit k and a ready reel x, the desk of x has height ht_x, entropy e(x), ent of f equal to H(f) and cold cost of an exact test t equal to the cold price of x under the records of t (DT/Grading.lean, desk_ht, desk_e, desk_H, desk_cold).

Route (T1 for (o), T2 for (a), T1 for (c)).
- (o), horizons. Among the proper filters f on clocks with tick(f) ≤ f, ordered by ≤, atTop is one (tick(atTop) ≤ atTop, slow being finer than atTop), and every chain has a lower bound in the set, its infimum, proper because the chain is directed; tick is monotone and preserves properness. Zorn's lemma (Mathlib `zorn_le_nonempty₀`, for the reversed order) gives a minimal f; tick(f) lies in the set and tick(f) ≤ f, so tick(f) = f (DT/Clock.lean, exists_fixed).
- (o), credits. The *admissible* m (0 ≤ m ≤ B, superadditive) are ordered pointwise; 0 is one, and the pointwise supremum of a chain is admissible (two members are comparable). Zorn's lemma gives a maximal admissible m. If m were not tight at x and ε, then n·(m(x) + ε) + m(y) ≤ B(n·x + y) for all n and y, and m′(z) = sup{n·(m(x) + ε) + m(y) : n ≥ 0, n·x + y = z} is admissible, ≥ m and > m at x, against maximality (DT/Credit.lean, exists_credit).
- (a) is the construction (DT/Estate.lean, exists_estate): the lab at none is the simple lab, the lab at v the hot lab of the arena of Arenas for C at v, and the world of a station is a limit world of the profiles of its shots at the arena, which exists because the profiles lie in the compact set of realizable functions (PressureLawsAndTaggedPacketsPartIII §1.1(c)) and a light map into a compact set converges along the horizon (DT/Clock.lean, Light.compact; DT/Watch.lean, Stock.exists_watch).
- (c) WAPI holds (PressureLawsAndTaggedPacketsPartIII §4.9(d)).

The manuscript constructs one calculus in OAI26RHE 3.4.18 (p. 200) to 3.4.34 (p. 228); its height is a minimal feasible height below a potential, found by Zorn's lemma, where the library takes pot − cap with a tight credit, tightness playing the part of the manuscript's extractor; the manuscript strips scales in lexicographic order along an ultrafilter, where the library has the one horizon filter.

*Needs:* PressureLawsAndTaggedPackets §§1.1, 1.3, 1.4, 1.5, 1.6, 1.7, 1.8, 1.9 and 2.1; PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3; PressureLawsAndTaggedPacketsPartIII §§1.1, 1.2 and 4.9; Mathlib `Ultrafilter.of`, `zorn_le_nonempty₀`, `Filter.atTop`, `limUnder`.

Locators: OAI26lib DT/Clock.lean (Clock, slow, tick, exists_fixed, horizon, Light), DT/Shot.lean (Shot, Shot.bill, Shot.Adv), DT/Push.lean (Push), DT/Roll.lean (Reel, Reel.trial, Ported, Joined, Pulse, Reaches, Roll, Stock, Scaled, Quote, price, Roll.tendsto), DT/Behind.lean (Trail, Behind), DT/Recover.lean (Amend, Match, Match.cost), DT/Ready.lean (Rail, Mobile, Ready), DT/Chase.lean (H), DT/Capital.lean (Station, Classes, Classes.budget, Classes.cap, Ready.cap, Ready.ht, Ready.tight), DT/Budget.lean (flux, pot, budget), DT/Credit.lean (Admissible, Credit, exists_credit), DT/Liquidity.lean (up, localSum, Ready.liquid), DT/Lab.lean (Query, Tape, Tape.Mix, Legit, Lab, simpleLab), DT/Meter.lean (stage, meter), DT/Mount.lean (raw, mount), DT/Run.lean (Lab.pay), DT/Kit.lean (Reel.ray, Kit, Kit.setup), DT/Translator.lean (Translator.wick, Translator.translate, Translator.cost_eq, hotLab), RC/WCompiler.lean (WLabel.test, WLabel.compile, WLabel.eval_word), DT/Sees.lean (Sees), DT/Watch.lean (Watches, Stock.exists_watch), DT/Edge.lean (residual, flight), DT/Traffic.lean (Inlet, Traffic), DT/Estate.lean (Estate, exists_estate); RC/Spectrum/Arena.lean (Arenas). (a) and the two clauses of (o) are proved in the collection's Lean development.

*Status:* definitions; (o) T1; (a) T2; (c) T1 from (a) and PressureLawsAndTaggedPacketsPartIII §4.9(d).

**Checks.**

- *atTop is no horizon.* Of the sets A₀ = ⋃_n [2n, 2n + 1) and A₁ = ⋃_n [2n + 1, 2n + 2), exactly one lies in the ultrafilter slow, and neither lies in atTop on ℝ. For that A, the clocks with now in A form a set of tick(atTop) outside atTop: so tick(atTop) ≠ atTop, and a horizon is strictly finer than atTop.
- *Tight credits under an additive budget.* If B(x + y) = B(x) + B(y), the only tight credit is m = B: tightness gives n·B(x) + B(y) < n·(m(x) + ε) + m(y) ≤ n·(m(x) + ε) + B(y), so B(x) < m(x) + ε for every ε > 0. The zero function is a credit but not tight once B(x) > 0, since then n·B(x) + B(y) < n·ε fails for ε < B(x).
- *The potential at no test.* For a roll x the cold price under 0 is 0, so flux(prices of x under 0, s) = wt_K·(Σ_σ P_σ(0) + Σ_(v∈s) P_fin(v)(0)) with every P_fin(v)(0) ≤ 0; hence pot_x(0) ≤ wt_K·Σ_σ P_σ(0), the flux at s = ∅, and liquid_x(0) = ht_x since every term P_σ(0) − P_σ(0) of the ticket price vanishes.
- *A lab needs exact, shallow and diff.* cost(h, x, w) = C_φ(x) + (the number of queries of w) satisfies base, prod, pull, mono, free, convex and anchor: the number of queries is additive under sums, unchanged by pull-backs and equal on the three tapes of Mix_s, and the cost terms follow the laws of the same names of the costs. It fails exact (take d = h), shallow (take d = e) and diff: in each, adding the query to the tape raises it by 1, where the law asks that it not rise. Shallow and diff are the counterparts for tapes of the second and third clauses of Can (PressureLawsAndTaggedPackets §1.6).

### 2.3 The four classes for the setup of a kit with an estate

Let k be a kit of C, and E an estate of k under WAPI.

**Statement.**

(a) The flow of the setup of every kit satisfies the flow laws (PressureLawsAndTaggedPackets §1.8). The setup of every kit with traffic has Grading (PressureLawsAndTaggedPackets §2.3); under WAPI every kit with an estate has traffic, so the setup of k has Grading.

(b) The setup of k has Probing (PressureLawsAndTaggedPackets §2.2).

(c) The setup of k has Angular (PressureLawsAndTaggedPackets §2.4).

(d) If K is Galois over ℚ, the setup of k has Sensors (PressureLawsAndTaggedPackets §2.5).

Route (T2), the library's steps in order.
- (a), the flow laws (DT/Current.lean, flow_laws): from the laws of the costs (PressureLawsAndTaggedPacketsPartII §1.3: nonneg to pf) and of the labs, through prices of rolls as limits along the horizon (2.2, API), their additivity on products (DT/ReelProduct.lean), pushes (DT/Push.lean: the cost of a pushed configuration is at most the cost at the flavour plus the cold cost) and matches (DT/Recover.lean).
- (a), traffic: an estate gives traffic (DT/Estate.lean, Estate.traffic), each clause by watching (DT/Watch.lean, Watches.inlet, Watches.attach, Watches.vanish_residual, Watches.flight), using the world rules.
- (a), Grading from traffic (DT/Grading.lean, Traffic.grading): fresh desks (fresh_desk); monotone tickets (ticket_mono); the joint desk of a context as merge (Traffic.merge); the image (Traffic.image); the kernel, the residual reel with entropy e − H(f) (Traffic.kernel; DT/Edge.lean); and the block, from the factory of n copies, of height at most n·(rate + ε) (Traffic.block; DT/Factory.lean).
- (b) DT/Probing.lean, probing: single (each desk is sound for its own world) from the console prices of a ready reel; sound: the panel of the rigged context, priced by the arena, has a limit world along the horizon (a light map into a compact set converges along the filter, DT/Clock.lean, Light.compact, with the compactness of realizable profiles, PressureLawsAndTaggedPacketsPartIII §1.1(c), which rests on MetricUltraproductsOfNormedRings §4.3), and that world is sound (DT/Panel.lean); quiet: a quiet world reads the digits of the identity modulo p^n free of charge by the digit clause, so e = 0 (quiet_of_sound); cold and scale from the cold limits (DT/Current.lean, cold_limit, cold_scale).
- (c) DT/Crown.lean, Estate.angular: flank (DT/Flank.lean); certified rays are invariant under scaling and the common bound (DT/Ray.lean); chamber (Estate.chamber), with, for a frame F, a finite N ∌ 0 in M_F and reals t, u, the *crown* configuration crown(N, t, u) = record(site_F(0), id) + Σ_(n∈N) (record(site_F(t·n), id) + record(site_F(t·n + u·H), id)), H the horizontal unit vector of M_F. Its cost at every flavour, with one more record at b·H, is the Gaussian width (ArithmeticTensorProductFormula §1.1) of these points and b·H times log#α, by the law diag of the costs (PressureLawsAndTaggedPacketsPartII §1.3); the *crown reel* has at the clock s the shot (crown(N, rest(s)(0), s(0)), charge), the charge chosen so that the bills tend to 0; its entropy is the limit of the width differences, weight(N)·log#α (DT/Aperture.lean), weight as in PressureLawsAndTaggedPackets §2.4; it is a stock with price 0 under 0, certified rays at the site_F(n), and its promotion to a ready reel has height 0 (Aperture.height); the confinement of the chamber clause comes from the high rows t·n + u·H.
- (d) DT/Sensors.lean, sensors: cap from digit prices and equal fibres (DT/Spread.lean); marker (DT/Ink.lean): the fresh reel upgraded by the array of unit sensors (DT/Fresh.lean), with its ticket bound by the law cert of the costs (PressureLawsAndTaggedPacketsPartII §1.3, with clusters and the certificates of PressureLawsAndTaggedPackets §2.5) after the bound Σ_i rate(b_i) ≤ cold price of the array (DT/Rate.lean, through x·(log(y/c) − log(x/c)) ≤ y − x, that is log z ≤ z − 1); sensor: a sensor in the test plants a tag (DT/Plant.lean), with rewards and the archimedean discount (DT/Prize.lean). The Galois hypothesis enters through the step reel of a sensor (DT/Sensors.lean, step_reel).
- Used inside: Zorn's lemma and limits along ultrafilters (Mathlib); a subalgebra of functions on a finite set separating the values of f contains f (DT/Vanish.lean).

Against the manuscript (OAI26RHE 3.4.18 to 3.4.34, pp. 200–228): its probe rule passes through an activation with a gain at each place, where the library's sensor law passes through the entropy loss with the constant 100; it divides a stock among sectors with shares adding to one, where Angular has one flank at a time and chamber desks; and the block of Grading gives #I replicas of the image only.

*Needs:* §2.2; PressureLawsAndTaggedPackets §§1.8, 2.1, 2.2, 2.3, 2.4 and 2.5; PressureLawsAndTaggedPacketsPartII §§1.2 and 1.3; PressureLawsAndTaggedPacketsPartIII §§1.1 and 1.2; MetricUltraproductsOfNormedRings §4.3; ArithmeticTensorProductFormula §1.1.

Locators: OAI26lib DT/Current.lean (flow_laws), DT/Estate.lean (Estate.traffic, Estate.grading), DT/Grading.lean (Traffic.grading), DT/Probing.lean (probing), DT/Crown.lean (crown, reel, Estate.chamber, Estate.angular), DT/Sensors.lean (sensors), and the files named in the route; proved in the collection's Lean development for every kit, every kit with traffic, and every kit with an estate.

*Status:* (a)–(d) T2.

**Checks.**

- *The chamber at N = ∅.* weight(∅) = √(2π)·∫ max(q₁, 0) dγ = 1 (PressureLawsAndTaggedPackets §2.4), so the chamber desk at N = ∅ has entropy log#α and height 0, the values of the fresh desk of Grading.
- *A wall.* For N = {H} the chamber {q₁ > 0, ⟨H, q⟩ < 0} is empty and weight({H}) = 0: the chamber desk then has entropy 0.

### 2.12 The pressure laws for costs with arenas

**Statement.**

(a) Let K be Galois over ℚ, S a scene and C costs over (S, K) with Arenas for C (PressureLawsAndTaggedPacketsPartIII §1.2), and assume WAPI. Then some setup over (K, S) has Laws (PressureLawsAndTaggedPackets §2.5), namely the setup of the kit of 2.2(a).

(b) Without the hypothesis WAPI, (a) holds.

Route. (a) (T2): the four classes of the setup of a kit with an estate are 2.3(a)–(d), and Laws is their conjunction (DT/Laws.lean, exists_laws). (b) (T1): WAPI holds (PressureLawsAndTaggedPacketsPartIII §4.9(d)).

*Needs:* §§2.2 and 2.3; PressureLawsAndTaggedPackets §§2.1 and 2.5; PressureLawsAndTaggedPacketsPartIII §§1.2 and 4.9.

Locators: OAI26lib DT/Laws.lean (exists_laws); proved in the collection's Lean development.

*Status:* (a) T2; (b) T1 from (a).

### Examples

The ultrafilter slow and a set of tick(atTop) outside atTop; tight credits under an additive budget; a price of tapes with seven of the ten laws of a lab; the crown configuration at N = ∅ and N = {H}.

### Dependencies

2.2 needs PressureLawsAndTaggedPackets §§1.1, 1.3, 1.4, 1.5, 1.6, 1.7, 1.8, 1.9 and 2.1, PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3, and PressureLawsAndTaggedPacketsPartIII §§1.1, 1.2 and 4.9; its clause (c) is the one that needs PressureLawsAndTaggedPacketsPartIII §4.9. 2.3 needs 2.2 (the definitions), PressureLawsAndTaggedPackets §§1.8, 2.1, 2.2, 2.3, 2.4 and 2.5, PressureLawsAndTaggedPacketsPartII §§1.2 and 1.3, PressureLawsAndTaggedPacketsPartIII §§1.1 and 1.2, MetricUltraproductsOfNormedRings §4.3 and ArithmeticTensorProductFormula §1.1. 2.12 needs 2.2, 2.3, PressureLawsAndTaggedPackets §§2.1 and 2.5, and PressureLawsAndTaggedPacketsPartIII §§1.2 and 4.9.

## Layer 3: primes in windows, recurrence over periods, harvest and rebates

This layer proves the corollaries of the prime number theorem on windows of log p, a recurrence over periods that starts from simultaneous Dirichlet approximation, the harvest for every setup with the pressure laws over a Galois field, and the rebates.

### 3.4 Primes in windows

**Statement.** Write W(x) = Σ_(log p ≤ x) log p, so that W(x) − e^x = o(e^x) (the qualitative prime number theorem; Conventions).

(a) For x ≤ y, e^(−t)·Σ_(t+x < log p ≤ t+y) log p → e^y − e^x as t → ∞; for x < y, all large t have a prime p with t + x < log p < t + y.

(b) For all real x, y, Σ_(t+x < log p ≤ t+y) (log p)/p → max(0, y − x) as t → ∞.

Route (T1).
- (a) The sum is W(t + y) − W(t + x), and W(t + z)/e^t → e^z. The prime is Mathlib `Nat.eventually_exists_prime_mem_Ioc` (for ε > 0, every large X has a prime in (X, (1 + ε)·X]) at X = e^(t+x) and 0 < ε < e^(y−x) − 1.
- (b) For y ≤ x the window is empty. For x < y cut it into n windows of logarithmic length δ = (y − x)/n; on the k-th, starting at t + x_k, 1/p lies between e^(−(t+x_k+δ)) and e^(−(t+x_k)), and by (a) the sum of log p there is e^(t+x_k)·(e^δ − 1)·(1 + o(1)). So every limit point lies between n·(1 − e^(−δ)) and n·(e^δ − 1), and both tend to y − x as n → ∞.

Compared, not used: AnalyticNumberTheoryPartI §0.8 gives |Σ_(p≤X) (log p)/p − log X − E| < 1/(2 log X) for X ≥ 319, from which the window sum of (b) is (y − x) + O(1/t) for x < y, an explicit form of (b).

*Needs:* Mathlib `Chebyshev.theta`, `Chebyshev.tendsto_theta_div_atTop`, `Nat.eventually_exists_prime_mem_Ioc`.

Locators: OAI26lib AN/PNT.lean (W, Basic, Basic.tendsto_add_sum, Basic.prime), DT/InverseSum.lean (window, tendsto_window); proved in the collection's Lean development under the hypothesis PNT.Basic, which Mathlib discharges. ExplicitPrimeCounting Layer 7 states explicit forms of the second clause of (a).

*Status:* T1.

**Checks.**

- *The empty window.* For y = x the limit of (a) is e^x − e^x = 0, and for y < x the sum of (b) is 0 = max(0, y − x); the formula y − x without the maximum would be negative.
- *A window at t = log 10.* For x = 0 and y = log 2, the window is 10 < p ≤ 20, with Σ log p = log(11·13·17·19) = log 46189 ≈ 10.740497 and e^(−t)·Σ ≈ 1.074050, against the limit e^y − e^x = 1.

### 3.5 Simultaneous approximation and a recurrence over periods

Write x ≈_ε p when some integer z has |x − z·p| ≤ ε.

**Statement.**

(a) For a finite set I, reals p_i > 0, ε > 0 and M there is t ≥ M with t ≈_ε p_i for every i.

(b) A *source of periods* on a set A (`IsPeriodSource`) is p : A → (0, ∞) such that for every δ > 0 all large t have some a with |p_a − t| ≤ δ. For D > 0 and a set G of primes containing all but finitely many primes, p ↦ D·log p on G is a source (`isPeriodSource_mul_log`).

(c) For a source, a finite I, a finite s ⊆ I and ε > 0 there are a : I → A and R ≥ 0 such that every x ∈ ℝ^I has some t ∈ [0, R] with t − x_i ≈_ε p_(a_i) for every i ∈ s.

(d) For a source, ε > 0 and a colouring of the reals by a finite set I (a relation "t has colour i") under which all large t have some colour, there are i and a ∈ A such that for every M and x some t ≥ M of colour i has t − x ≈_ε p_a.

(e) For a source, δ > 0 and such a colouring there are a colour i, a ∈ A and a finite J such that for every M some f : J → [M, ∞), with every f_j of colour i, has: every x ∈ ℝ has j ∈ J and k ∈ ℤ with x + k·p_a ∈ (f_j, f_j + δ) (`exists_colour_period_cover`).

Route (T1).
- (a) Simultaneous Dirichlet approximation (DiophantineApproximationAndTranscendence §0.4; Tau Ceti `TauCeti.simultaneous_dirichlet`): for real α_i and Q > 1 there are integers x_i and 0 < y ≤ Q^#I with |x_i − α_i·y| ≤ 1/Q. Take an integer N ≥ max(M, 1), α_i = N/p_i and Q > max(1, max_i p_i/ε); then t = N·y ≥ M and |t − x_i·p_i| = p_i·|α_i·y − x_i| ≤ p_i/Q < ε. For I empty the theorem gives y = 1 and t = N. The library argues instead by compactness of Π_i [0, p_i] along the residues of n ∈ ℕ.
- (b) By 3.4(a), all large t have a prime with log p in (t/D − δ/D, t/D + δ/D), outside the finite exceptional set once t is large.
- A step: for a : I → A, δ and ε > 0 some b has p_b − δ ≈_ε p_(a_i) for every i. Indeed (a) at ε/2 gives large t with t ≈_(ε/2) p_(a_i), and the source gives b with |p_b − (t + δ)| ≤ ε/2.
- (c) Induction on s; for s empty, R = 0. To add i to s, take (a, R) for s at ε/3, δ = ε/3, an integer L > R/δ and, by the step, b with p_b − δ ≈_(δ/L) p_(a_j) for j ∈ s; put a_i = b and R′ = (L + 1)·p_b. For x, write x_i = u + z·p_b with u ∈ [0, p_b], take t ∈ [0, R] for x − u, n = ⌊t/δ⌋ ≤ L and t′ = u + n·p_b: t′ − x_i is a multiple of p_b, and for j ∈ s, t′ − x_j = (t − (x_j − u)) + n·(p_b − δ) + (n·δ − t), the three terms ≈ within ε/3 each.
- (d) Take (a, R) of (c) for s = I at ε. If every i failed with a = a_i, for some M_i and x_i, choose d above all M_i with every t ≥ d coloured, and t ∈ [0, R] for (x_i − d)_i: the colour of t + d contradicts the failure.
- (e) (d) at δ/4 gives i and a; cover [0, p_a] by finitely many open balls of radius δ/4 with centres y_j and take f_j ≥ M of colour i with f_j − (y_j − δ/2) ≈_(δ/4) p_a. A point x, reduced modulo p_a into [0, p_a] and at distance less than δ/4 from y_j, has a translate by a multiple of p_a at distance < δ/2 from f_j + δ/2.

*Needs:* §3.4; DiophantineApproximationAndTranscendence §0.4; Tau Ceti `TauCeti.simultaneous_dirichlet`; Mathlib `Chebyshev.tendsto_theta_div_atTop`.

Locators: OAI26lib DT/Sweep.lean (Hits, recur, Source, Source.next, dense_fin, monochrome, cover, prime); proved in the collection's Lean development, (b) under the hypothesis PNT.Basic.

*Status:* T1.

**Checks.**

- *One period.* In (a) with one period p, every t works once ε ≥ p/2 (in particular for ε ≥ p), and for ε < p/2 the point t = p/2 + kp fails for every k.
- *A long window.* In (e) with δ > p_a one interval suffices: an open interval of length δ > p_a meets every class x + p_a·ℤ.
- *Unbounded is not enough.* The positive integers, p_n = n, are no source of periods, although they are unbounded: for δ < 1/2 the points t = k + 1/2 lie at distance 1/2 from every period. The periods 2·log p over the primes p are a source by (b): for large t the window (t − δ, t + δ] of 2·log p, that is e^((t−δ)/2) < p ≤ e^((t+δ)/2), contains a prime by 3.4(a); at t = 20 and δ = 0.1 it is 20952.2 < p ≤ 23155.8, which holds 227 primes, the least 20959.

### 3.6 The harvest

Let K be Galois over ℚ.

**Statement.**

(a) *Shadow bound.* Assume the prism statement (PressureLawsAndTaggedPacketsPartIII §3.7). For p ∤ d_K, v : K → ℂ_p, a world w at p on α, a frame F, a cell U, j ∈ ℤ, σ ∈ Gal(K/ℚ), m ∈ ℕ and f : α → O_K with Tag_w(F, p^j·U, v ∘ Frob_v^j σ, m, f) (PressureLawsAndTaggedPackets §1.5): ‖e_(F,U)(val(v ∘ σ ∘ f))‖ ≤ exp(−m·toll(p, j)).

(b) Assume the prism statement. Under the qualitative prime number theorem, every setup P over (K, S) with Laws has Harvest (PressureLawsAndTaggedPackets §2.6). Hence, for costs C over (S, K) with Arenas for C, under the prism statement, some setup over (K, S) has Laws and Harvest (2.12(a)).

(c) Without hypothesis: every setup over (K, S) with Laws has Harvest, and for C with Arenas for C some setup over (K, S) has Laws and Harvest.

Route of (a) (T2): the branch kernels of a prism and their products of powers (PressureLawsAndTaggedPacketsPartIII §4.9(a)) and its overlaps at p ∤ d_K (PressureLawsAndTaggedPacketsPartIII §3.7, consequences: e_j·μ = p^(−j)·log p, and c((j, σ), (j′, Frob_v^m σ)) = e_(j′) for j < j′ = j + m). For j ≠ 0, a prism at (v, max(j, 0)) with μ < 1 has the distinct nodes (0, σ) and (j, Frob_v^j σ) with overlap e_(max(j,0)), of mesh toll(p, j); a tag of order m along the second gives the bound at the first. For j = 0 the two nodes coincide (c(i, i) = 0): a tag of order m ≥ 1 there puts the element in the branch ideal of that node, so its evaluation there is 0, and m = 0 is the bound 1 (DT/Shadow.lean, norm_shift, norm_tag).

Route of (b) (T2). Fix a desk x, a separated finite family e of entries (PressureLawsAndTaggedPackets §2.6) and f = (f_j)_(j∈J) with every coordinate tagged by every entry; the image desk of Grading carries the tags, so f may be taken injective on labels (DT/Sky.lean; DT/Soil.lean).
1. *Rewards* (DT/Palette.lean). For a band b and k > 1: if p is unramified, p^j·(a/k, k·b) lies inside the band of e_i and Frob_v^j σ is the colour of e_i, then σ ∘ f has at v the reward (order of e_i)·toll(p, j)/(b + (b − a)/(2(k − 1))) on b (PressureLawsAndTaggedPackets §2.5), by (a).
2. *Pigeonhole over the Galois group* (DT/Palette.lean). For finite sets s_i of such primes and r ≤ wt_K·Σ_i Σ_(p∈s_i) coin_i(p), coin_i(p) the reward of step 1, some σ has an offer of rate r on b: every desk tagged by e has for σ ∘ f rewards on b at finitely many places with wt_K times their sum ≥ r. Each p has n_K embeddings into ℂ_p; at each, for each i, exactly one σ has Frob_v^j σ equal to the colour of e_i, and by separation at most one i fits a pair (v, σ); summing over the n_K elements σ of Gal(K/ℚ), some σ gets at least the mean. No density theorem enters.
3. *Tubes* (DT/Pitch.lean). For 0 < η ≤ 1/4 let tube(t) = (e^t, e^t·(1 + η²)), of logarithmic length δ = log(1 + η²). The primes with t − log b_i + 2η < log p ≤ t − log a_i − 2η fit e_i at j = −1 (toll = log p) for large t, and by 3.4(a) their coins on tube(t), at k = 1 + η, tend to order_i·max(0, e^(−log a_i − 2η) − e^(−log b_i + 2η))/(1 + η² + η/2), which tends to order_i·μ_(b_i) as η → 0. So for r < μ(e) some η has: all large t admit some σ with an offer of rate r on tube(t).
4. *Moves* (DT/Offer.lean; DT/Sky.lean). An offer of rate r, B ≥ 0 with |τ(f_j)| ≤ e^B for every τ ∈ Arch K, β ≥ 1 and d ≤ r − (B + β)/a give, by the sensor law of PressureLawsAndTaggedPackets §2.5, a desk y with Carries(x, id; y, id), Tag_y(b, σ ∘ f_j) for every j, 0 ≤ e_x − e_y ≤ #J·ℓ_b and ht_y − ht_x + d·(e_x − e_y) ≤ #J·100·e^(−β)/a; moves along finitely many tubes compose, the slippages adding.
5. *Recurrence* (3.5(e)). Colour t by the σ with an offer of rate r on tube(t). The periods n_K·log p over the primes p unramified in K at which the coordinates separate labels (for every v : K → ℂ_p, |v(f_j(y)) − v(f_j(y′))| < 1 for all j implies y = y′; all but finitely many p, DT/Hush.lean) form a source (3.5(b)); 3.5(e) gives σ, one such p and tubes t_l ≥ M of colour σ whose intervals (t_l, t_l + δ) cover ℝ modulo n_K·log p.
6. *Extinction* (DT/Hush.lean). A desk tagged by σ ∘ f on all these tubes has e = 0. For r > 0 some l and k have log r + k·n_K·log p ∈ (t_l, t_l + δ); as Frob_v^(n_K·k) = 1 (Lagrange's theorem), (a) with j = k·n_K gives a band around r on whose slab the signal's projection has norm < 1; by the Lebesgue number lemma and the cutting rule of the action every slab has norm < 1; world rule (ix) of PressureLawsAndTaggedPackets §2.1 makes the identity quiet, and the quiet clause of Probing gives e = 0.
7. *The bounds* (DT/Sky.lean; DT/Graft.lean; DT/Soil.lean). For d < r < μ(e), steps 3–6 give y with e_y = 0 and ht_y − ht_x + d·e_x ≤ (number of tubes)·ε for every ε > 0, and ht_y ≥ 0, so d·e_x ≤ ht_x; letting d → μ(e) and passing back from the image, μ(e)·H_x(f) ≤ ht_x. For a subfield L: restriction Gal(K/ℚ) → Gal(L/ℚ) is onto, each entry of L becomes the entries of K over its fibre, still separated, and the bound over K applies. The upper bound: with η = 1/D, D = 4 + B + breadth(e) + ℓ(e), primes with p·tube(−t) inside the bands (j = 1, coins by 3.4(b)) give for large t offers of rate (ℓ(e) − 6)·e^t on tube(−t); one move at rate −u·e^t, u = max(0, B − ℓ(e)) + 6 + 6·log D, then the lower bound for one entry of order 1 on that tube bound wt_K·e by #J·(max(0, B − ℓ(e)) + 100·log D).

The second sentence of (b): WAPI follows from the prism statement (PressureLawsAndTaggedPacketsPartIII §4.9(c)), so 2.12(a) gives a setup with Laws, which has Harvest by the first (DT/Bloom.lean, bloom). Route of (c) (T1): the prism statement holds (PressureLawsAndTaggedPacketsPartIII §3.8) and so does the prime number theorem (Conventions).

Against the manuscript: OAI26RHE 3.4.24 (p. 209) keeps the places whose Frobenius is σ⁻¹ and counts them by Chebotarev's density theorem with the prime number theorem, and bounds the final entropy by O(M^(−1/2)) by copying with a mask; the library keeps all places, takes the best colour (step 2), finds one prime by the recurrence (step 5) and gets entropy exactly 0 (step 6). Used inside: Frobenius elements at an unramified place (PressureLawsAndTaggedPacketsPartIII §3.6(a), with the calculus of IdelicReciprocityCountsAndCyclotomicClassGroups §1.1), Lagrange's theorem (Mathlib `orderOf_dvd_card`; the order of Frob_v is not used) and the Lebesgue number lemma (Mathlib `lebesgue_number_lemma_of_metric`).

*Needs:* §§1.1, 2.12, 3.4 and 3.5; PressureLawsAndTaggedPackets §§1.5, 1.9, 2.1, 2.2, 2.3, 2.5 and 2.6; PressureLawsAndTaggedPacketsPartIII §§3.6, 3.7, 3.8 and 4.9; IdelicReciprocityCountsAndCyclotomicClassGroups §1.1; Mathlib `orderOf_dvd_card`, `lebesgue_number_lemma_of_metric`, `Chebyshev.tendsto_theta_div_atTop`.

Locators: OAI26lib DT/Shadow.lean (toll, norm_shift, norm_tag), DT/Bloom.lean (harvest, bloom), DT/Harvest.lean, and the files named in the route; proved in the collection's Lean development under PrismAPI and PNT.Basic.

*Status:* (a) and (b) T2; (c) T1 from (b).

**Checks.**

- *Order 0.* For m = 0 the bound of (a) is 1, which holds for every f: |v ∘ σ ∘ f| ≤ 1 on O_K, the symbol is bounded by the maximum of |f| and cell projections are contractions.
- *The toll is capped at shift 0.* For j < 0 the overlap of the distinct nodes (0, σ) and (j, Frob_v^j σ) is e_0, of mesh log p, so (a) gives p^(−m) there (at j = 0 the nodes coincide, and a tag of order m ≥ 1 gives the value 0, below p^(−m)); the variant p^(−j)·log p would give p·log p at j = −1 and the bound p^(−pm), which the prism does not give.

### 3.7 The rebates

**Statement.**

(a) Assume the prism statement. For a number field F, a scene S and a setup G over (F, S) whose flow satisfies the flow laws and which has Probing: Rebates(G) (PressureLawsAndTaggedPackets §2.7).

(b) Without the prism statement, the same holds.

Route of (a) (T2). Fix K Galois, p ∤ d_K, ι_v : F → ℂ_p and a desk x; bands with b ≤ 2a satisfy b ≤ p·a (RP/Mesh.lean).
1. A *mesh* cuts the shell (1, p) into N cells of equal logarithmic length (log p)/N, with err = p^(1/N) − 1 (RP/Mesh.lean).
2. For a prism (PressureLawsAndTaggedPacketsPartIII §3.7) at v ∘ κ, with residue field of q elements and mesh μ, a *pane* (k, d) is the ideal (p^k, u^d) of its local ring (RC/Rectangle/Local/Annex.lean), and len(X, Y) = μ·log[Y : X ∩ Y]/log q, the index being Mathlib's relative index of additive subgroups (`AddSubgroup.relIndex`; RC/Rectangle/Local/Rix.lean, RC/Rectangle/Local/Gap.lean). A *scanner* has one pane per cell (RP/Scan.lean); widening the subspace a world detects from X to Y costs at most μ_c·len(X, Y), c the cell, a band whose slab has mass μ_c (RP/Tune.lean), costs being compared with every spectator (RP/Pays.lean).
3. A *value* of a pane on a cell is a subspace X above the pane's floor containing the wave of the projected signal, with r ≤ len(X, everything); a *coupon* at a mesh is a frame with values a_i and r ≤ Σ_i μ_(cell_i)·a_i (RP/Value.lean). A coupon makes reading the k digits at depth h cost at most #(L × basis)·k·(h·log p·(1 + err) + μ) − r.
4. Coupons at every mesh and prism, with r − err·c, give the bound n_K·k·h·log p − r: meshes with err → 0, prisms with μ → 0 by the prism statement (RP/Value.lean; RP/Solo.lean, AddBound).
5. *tag* (RP/Single.lean): a power tag of order m on A makes the branch element of each active cell's node, to the power m, divide the wave; the saved length per cell at shift j is log p/p^j; over the cells meeting A this is m·ℓ_A·s.
6. *multi* (RP/Rebate.lean, multi_rebate): at each active cell of B, the high tag's node and, for j ∈ J_i, the low tags' nodes have contact e_lap by the Frobenius congruence at an unramified p (RP/Contact.lean); powers of distinct branch elements dividing the wave have their product dividing it (RP/Stack.lean, with PressureLawsAndTaggedPacketsPartIII §4.9(a)); the saving n·log p·p^(−lap)·Σ m_i over the hooked tags sums to n·log p·Σ_i m_i·Σ_(j∈J_i) overlap(A_i, B; p^j) up to err·Σ_i m_i·#J_i·2/a_B (RP/Lag.lean); then step 4.

Route of (b) (T1): the prism statement holds (PressureLawsAndTaggedPacketsPartIII §3.8).

Against the manuscript: OAI26RHE 3.4.30 (p. 222), 3.4.31 (p. 223) and 3.9.2.8 (p. 300) measure lengths over the valuation ring of a tilt with Schreier refinements; the library uses indices of subgroups in a prism ring and a limit over prisms and meshes. Used inside: at p ∤ d_K the inertia at an embedding is trivial, so an element of Gal(K/ℚ) congruent to the identity there is 1 (PressureLawsAndTaggedPacketsPartIII §3.6(a)), and the multiplicativity of relative indices (Mathlib `AddSubgroup.relIndex_mul_relIndex`).

*Needs:* §1.1; PressureLawsAndTaggedPackets §§1.5, 1.9, 1.10, 2.2 and 2.7; PressureLawsAndTaggedPacketsPartIII §§3.6, 3.7, 3.8 and 4.9; Mathlib `AddSubgroup.relIndex`, `AddSubgroup.relIndex_mul_relIndex`.

Locators: OAI26lib RP/Rebate.lean (multi_rebate, rebates), its import closure (78 files of the collection, 22 of them under RP and 7 under RC/Rectangle/Local) and the files named in the route; proved in the collection's Lean development under PrismAPI.

*Status:* (a) T2; (b) T1 from (a).

**Checks.**

- *Meshes.* For p = 2 and N = 10, err = 2^(1/10) − 1 ≈ 0.071773, and err → 0 as N → ∞; a uniform (not logarithmic) mesh of the shell (1, 2) into 10 cells would have cells of logarithmic lengths from log(1.1) ≈ 0.095310 down to log(2/1.9) ≈ 0.051293.
- *Bands below 2a.* b ≤ 2a gives b ≤ p·a for every prime p, so each band of a rebate lies in a shell (a, p·a).

### Examples

The window 10 < p ≤ 20 at t = log 10; one period with ε = p/2; the integers, which are no source of periods, against 2·log p over the primes; the toll at shifts 0, −1 and 2; meshes of the shell (1, 2).

### Dependencies

3.4 needs only the libraries. 3.5 needs 3.4 and DiophantineApproximationAndTranscendence §0.4. 3.6 needs 1.1, 2.12, 3.4, 3.5, PressureLawsAndTaggedPackets §§1.5, 1.9, 2.1, 2.2, 2.3, 2.5 and 2.6, PressureLawsAndTaggedPacketsPartIII §§3.6, 3.7, 3.8 and 4.9, and IdelicReciprocityCountsAndCyclotomicClassGroups §1.1; its clause (c) is the one that needs PressureLawsAndTaggedPacketsPartIII §3.8. 3.7 needs 1.1, PressureLawsAndTaggedPackets §§1.5, 1.9, 1.10, 2.2 and 2.7, and PressureLawsAndTaggedPacketsPartIII §§3.6, 3.7, 3.8 and 4.9.

## Layer 4: tilings, lattice points and the Gaussian coupons

This layer counts lattice points by tilings, tiles the integers of a number field in Hartley coordinates, computes volumes of root-mean-square regions, proves the Gaussian coupons for every setup with Sensors and assembles every interface for the setup of a kit.

### 4.8 Tilings, lattice points and volumes

For a map e : G → E into a finite-dimensional real normed space with Lebesgue measure and v ∈ ℝ, a *tiling of volume e^v* is a measurable T ⊆ E of volume e^v, inside the closed ball of some radius ρ ≥ 1 about 0, such that every x ∈ E has exactly one g with x − e(g) ∈ T. The library allows any normed group with a measure, translation-invariant and Borel for (a). For x ∈ ℝ^I, RMS(x, r) means r ≥ 0 and Σ_i x_i² ≤ #I·r²; gv = (1 + log 2π)/2; span(g) = 2⌈e^(2g)/4⌉ (PressureLawsAndTaggedPackets §2.8).

**Statement.**

(a) For a tiling, a finite set s of G and B ⊆ E: if every x within ρ of some e(g), g ∈ s, lies in B, then #s·e^v ≤ vol(B); if every g with e(g) within ρ of a point of B lies in s, then vol(B) ≤ #s·e^v (SieveMethodsAndPrimePatterns §0.12 for the family x_g = e(g), cited).

(b) If G has a ℤ-basis (b_j) and additive e_i : G → ℝ (i in a set of the same size) have |det(e_i(b_j))| = e^v, then g ↦ (e_i(g))_i has a tiling of volume e^v in ℝ^I with the sup norm, of radius 1 + Σ_j sup_i |e_i(b_j)|.

(c) For a number field K and every family (β_σ) of elements of K indexed by Arch K, |det(har_σ(β_τ))|² = |disc(β)|, since Σ_σ har_σ(x)·har_(σ̄)(y) = Tr(xy). So x ↦ (har_σ(x))_σ on O_K has tilings of volume |d_K|^(1/2) in ℝ^(Arch K) with the sup norm, and the radius r_K (PressureLawsAndTaggedPackets §2.12, the radius of a chosen such tiling within 1 of the infimum) is defined. For c, s, w : Arch K → ℝ let box(c, s) = {x ∈ O_K : |har_σ(x) − c_σ| ≤ s_σ/2 for all σ}. If it is nonempty and s_σ + 2r_K ≤ e^(w_σ) for all σ, then log#box(c, s) ≤ Σ_σ w_σ − n_K·R_K/2; if e^(w_σ) + 2r_K ≤ s_σ for all σ, then box(c, s) is nonempty and Σ_σ w_σ − n_K·R_K/2 ≤ log#box(c, s) (PressureLawsAndTaggedPacketsPartXII §0.4(b), cited).

(d) For I nonempty and r > 0: vol{x ∈ ℝ^I : RMS(x, r)} ≤ exp(#I·(log r + gv)); if #I = 2n, it is ≥ exp(#I·(log r + gv) − (log n + 1)); and if g ≥ 10 and span(g) divides #I, vol{x : RMS(x, r) and |x_i| ≤ r·e^g for all i} ≥ exp(#I·(log r + gv − 4e^(−g))).

Route.
- (a) is cited: the translates e(g) + T, g ∈ s, are disjoint of volume e^v and lie in B, respectively cover B.
- (b) (T1) The half-open parallelepiped spanned by the vectors (e_i(b_j))_i is a fundamental domain of volume |det| (Mathlib `ZSpan.fundamentalDomain`, `ZSpan.exist_unique_vadd_mem_fundamentalDomain`, `ZSpan.volume_fundamentalDomain`), inside the ball of radius Σ_j sup_i |e_i(b_j)|; the radius is raised to at least 1.
- (c) (T1) The pairing identity: har_σ̄(y) = Re σy − Im σy, so har_σ(x)·har_σ̄(y) = Re(σ(x)σ(y)) + (Im σx·Re σy − Re σx·Im σy); the second term changes sign from σ to σ̄ and vanishes at real σ, so the sum over σ is Σ_σ Re(σ(x)σ(y)) = Tr(xy). With H = (har_σ(β_τ)) and H′ = (har_σ̄(β_τ)), Hᵀ·H′ = (Tr(β_τ β_τ′)), whose determinant is disc(β), and H′ is H with its rows permuted, so |det H|² = |disc(β)|; then (b) for an integral basis, |d_K| being its discriminant, gives the tilings. Mathlib `NumberField.mixedEmbedding.covolume_integerLattice` gives the same volume through the mixed embedding, of covolume 2^(−r₂)·|d_K|^(1/2), composed with the linear map that is the identity at the real places and z ↦ (Re z + Im z, Re z − Im z) at the complex ones, of determinant ±2^(r₂). The box bounds are cited.
- (d) (T2) For the upper bound, the product of two copies of the region lies in the region of dimension 2·#I, and the volume of the ball of even dimension 2m and radius R is π^m·R^(2m)/m! (Mathlib `InnerProductSpace.volume_ball`), with m(log m − 1) ≤ log m! ≤ m(log m − 1) + log m + 1 for m ≥ 1; for the clip, products over blocks of span(g) coordinates (AN/RMSVol.lean, AN/Shuffle.lean).

Compared, not used: SieveMethodsAndPrimePatterns §0.11a counts the lattice points of convex bodies by successive minima and by volume (Henk's bounds and Davenport's estimate), and GeometryOfNumbersAndQuadraticArithmetic §4.1 cites its counts from there; (a) counts by a tile instead, for every family of points.

*Needs:* PressureLawsAndTaggedPackets §§1.10, 2.8 and 2.12; PressureLawsAndTaggedPacketsPartXII §0.4; SieveMethodsAndPrimePatterns §0.12; Mathlib `ZSpan.fundamentalDomain`, `ZSpan.exist_unique_vadd_mem_fundamentalDomain`, `ZSpan.volume_fundamentalDomain`, `NumberField.mixedEmbedding.covolume_integerLattice`, `Algebra.discr`, `Algebra.trace`, `InnerProductSpace.volume_ball`.

Locators: OAI26lib AN/Tiling.lean (Tiling, card_upper, card_lower, tiling_basis), AN/Box.lean (hart_det, integerTiles_exists, rad, box, box_upper, box_lower), AN/Hartley.lean (hart, har, hart_pairing, rdLog), AN/RMSVol.lean (gaussianVol, rms_volume_upper, rms_volume_lower, spanN, clipped_vol); proved in the collection's Lean development.

*Status:* definitions; (a) cited; (b) and (c) T1, the box bounds of (c) being cited; (d) T2.

**Checks.**

- *The Gaussian field.* For K = ℚ(i) and the basis (1, i), the embeddings send i to ±i, so the Hartley matrix is ((1, 1), (1, −1)) with determinant −2; |det|² = 4 = |disc(1, i)| = |−4|, and the tilings have volume |d_K|^(1/2) = 2.
- *The integers.* For G = ℤ, e = id and the basis 1, (b) gives the tile [0, 1) of volume 1 and radius 1 + 1 = 2; the least radius the definition allows is its floor 1, attained by [0, 1), while without the floor ρ ≥ 1 the tile [−1/2, 1/2) would give 1/2, the least possible, a tile of length 1 not fitting in [−ρ, ρ] for ρ < 1/2.
- *The disc of radius √2.* For #I = 2 and r = 1, the region is {x₁² + x₂² ≤ 2}, of volume 2π ≈ 6.283185; (d) gives 2π ≤ 2π·e ≈ 17.079468 above and exp(2·gv − 1) = 2π below, with equality at n = 1.
- *Odd dimension.* For #I = 1 and r = 1, the region [−1, 1] has volume 2 ≤ exp(gv) = √(2πe) ≈ 4.132731.

### 4.9 The Gaussian coupons

**Statement.**

(a) Let F be a number field, S a scene, P a setup over (F, S) with Sensors (PressureLawsAndTaggedPackets §2.5), v = (p, ι_v) a finite place of F and r : O_F → ℤ/p a ring map with |ι_v(x) − r̃(x)| < 1 for all x ∈ O_F, r̃(x) ∈ {0, …, p − 1} the representative of r(x). Then Gaussian(P) (PressureLawsAndTaggedPackets §2.8), with the constant B = 2(r_K + p) for every K and κ : K → F.

(b) Every setup over (F, S) with Sensors, F any number field, has Gaussian.

Route of (a) (T2). Put ρ = r ∘ κ on O_K.
1. *Alphabets* (AN/Alphabet.lean). If g_σ ≥ 10, span(g_σ) divides #L and 2(r_K + p) ≤ e^(w − g_σ) for all σ (which B + g ≤ w gives), there is an alphabet (w, g, s) (PressureLawsAndTaggedPackets §2.8) whose reductions by ρ are balanced: every translation of (ℤ/p)^L is induced by a permutation of s. By 4.8(c) and (d) the clipped RMS region in Hartley coordinates holds enough points of O_K^L; copying the largest fibre over the residues balances them, at the cost p in B.
2. The readings (m, y) ↦ z_(i,l)(m) + y_i(l) are then spread at v, the residues of the y_i being uniform (AN/Gaussian.lean).
3. The marker clause of Sensors (PressureLawsAndTaggedPackets §2.5) at the bands b_i (b ≤ 2a ≤ pa) gives a desk with the tags, e = log#M + Σ_i (log#s_i − #L·ℓ_(b_i)) and the ticket bound with certificates.
4. *Certificates* (AN/Certificate.lean). At each embedding, scales r = w − log(μ_b·a)/2 and gauges give θ + E_a(lhs) + E_b(rhs) ≤ feeG_b(w) + (100/a)·e^(−g) (AN/Scan.lean), by the factorisation of the Taylor coefficients of (y + z)^p·e^(−tȳz) and of e^(tȳz) (AN/Factor.lean, with Cauchy estimates and the Leibniz rule); free(s) = (s log s − s)/2 and gauge_g(s) = sup_(|h|≤g) (sh − e^(2h)/2) satisfy gauge_g(s) ≤ free(s) ≤ gauge_g(s) + e^(−g)·(1 + s²)/2 for g ≥ 0 and s > 0, free being the convex conjugate of h ↦ e^(2h)/2 (AN/Gauge.lean); and the exponential averages ∫_0^∞ e^(−x)·x^n dx = n! and ∫_0^∞ e^(−x)·x·log x dx = 1 − γ (AN/ExpAvg.lean; Mathlib `Real.Gamma_nat_eq_factorial`, `Real.eulerMascheroniConstant`). The forecast supplies the left factor.

Route of (b) (T1): PressureLawsAndTaggedPacketsPartIII §3.6(b) gives, for every number field F, a finite place v = (p, ι_v) and a ring map r : O_F → ℤ/p with |ι_v(x) − r̃(x)| < 1 for every x ∈ O_F; (a) applies. The library finds such a place for Galois F only (AN/Step.lean, through RC/Place/Split.lean).

Against the manuscript: OAI26RHE §3.5 (p. 231) has K Galois inside F, a real and a complex case, bands (p_j, 2p_j), bits, Newton polynomials and two wires, and Gaussian sampling for the alphabet; the library has any K with a ring map to F, the complex formula feeG only, any bands with b ≤ 2a, a forecast in place of bits, and alphabets by exact ball volumes and tiles.

*Needs:* §4.8; PressureLawsAndTaggedPackets §§1.10, 1.11, 2.5, 2.8 and 2.12; PressureLawsAndTaggedPacketsPartIII §3.6; Mathlib `Complex.Gamma`, `Real.Gamma_nat_eq_factorial`, `Real.eulerMascheroniConstant`.

Locators: OAI26lib AN/Gaussian.lean (gaussian_of_place), AN/Alphabet.lean, AN/Certificate.lean, AN/Scan.lean, AN/Factor.lean, AN/Gauge.lean, AN/ExpAvg.lean; the import closure of AN/Gaussian.lean has 47 files of the collection, eleven of them the tactic RC/Cash. (a) is proved in the collection's Lean development.

*Status:* (a) T2; (b) T1 from (a) and PressureLawsAndTaggedPacketsPartIII §3.6(b).

**Checks.**

- *The gauge against free energy.* At s = 1 and g = 0, free(1) = −1/2, and gauge_0(1) = 1·0 − e^0/2 = −1/2, so the first inequality of step 4 is an equality there; the second allows free ≤ gauge + (1 + 1)/2 = 1/2, with room 1.
- *The exponential averages.* At n = 0 and n = 1 the first average is 0! = 1! = 1; the second is Γ′(2) = 1 − γ ≈ 0.422784.

### 4.12 Every interface for the setup of a kit

**Statement.**

(a) Let K be Galois over ℚ, S a scene, C costs over (S, K) with Arenas for C, and k a kit of C with an estate (2.2(c)). The setup of k has Laws, Harvest, Rebates and Gaussian, and satisfies Destruction (PressureLawsAndTaggedPackets §2.11).

(b) For every scene S with modular prices (PressureLawsAndTaggedPacketsPartII §1.13) and every Galois K there is a setup over (K, S) with Laws, Harvest, Rebates and Gaussian that satisfies Destruction.

Route (T1).
- (a) Laws by 2.3 and 2.12 (with WAPI, PressureLawsAndTaggedPacketsPartIII §4.9(d)); Harvest by 3.6(c); Rebates by 3.7(b), the flow laws and Probing being 2.3(a) and (b); Gaussian by 4.9(b); Destruction by PressureLawsAndTaggedPackets §5.8, which takes WAPI, Laws, Harvest and Rebates.
- (b) PressureLawsAndTaggedPacketsPartIII §1.3(c) gives costs C over (S, K) with Arenas for C; 2.2(c) gives a kit with an estate; (a).

The library makes the last two steps for Galois F in one theorem (AN/Step.lean, analyticStep: under WAPI, Laws, Harvest and Rebates give Gaussian and Destruction).

*Needs:* §§2.2, 2.3, 2.12, 3.6, 3.7 and 4.9; PressureLawsAndTaggedPackets §§2.11 and 5.8; PressureLawsAndTaggedPacketsPartII §1.13; PressureLawsAndTaggedPacketsPartIII §§1.3 and 4.9.

Locators: OAI26lib AN/Step.lean (analyticStep), DT/Bloom.lean (bloom), RP/Rebate.lean (rebates); written here as the composition of these.

*Status:* (a) and (b) T1.

### Examples

ℚ(i) with the Hartley matrix of (1, i); the tile [0, 1) of ℤ; the disc of radius √2; the gauge at s = 1.

### Dependencies

4.8 needs PressureLawsAndTaggedPackets §§1.10, 2.8 and 2.12, PressureLawsAndTaggedPacketsPartXII §0.4 and SieveMethodsAndPrimePatterns §0.12; its clause (c) is the one that needs PressureLawsAndTaggedPacketsPartXII §0.4. 4.9 needs 4.8, PressureLawsAndTaggedPackets §§1.10, 1.11, 2.5, 2.8 and 2.12, and PressureLawsAndTaggedPacketsPartIII §3.6; its clause (b) is the one that needs PressureLawsAndTaggedPacketsPartIII §3.6. 4.12 needs 2.2, 2.3, 2.12, 3.6, 3.7, 4.9, PressureLawsAndTaggedPackets §§2.11 and 5.8, PressureLawsAndTaggedPacketsPartII §1.13, and PressureLawsAndTaggedPacketsPartIII §§1.3 and 4.9; its clause (b) is the one that needs PressureLawsAndTaggedPacketsPartII §1.13 and PressureLawsAndTaggedPacketsPartIII §1.3.

## Layer 5: slope sectors, their mass and fresh sector desks

This layer defines sectors of slopes, their cones and normals, the angular measure and the mass of a sector, identifies the angular measure with a multivariate t law and the mass with the chamber weight of the normals, and proves the properties of fresh sector desks.

### 5.10 Slope sectors and their mass

Let ι be finite and d = #ι. The definitions are these.
- Mom = ℝ^({∗} ⊔ ι) (`Mom`) is the Euclidean space of the index set ι with one more index ∗ (in Lean `EuclideanSpace ℝ (Option ι)`, ∗ being `none`), and p_∗ is the coordinate at ∗; under a chart it is the first coordinate q₁ of PressureLawsAndTaggedPackets §1.1. The *slopes* are the points of the Euclidean space ℝ^ι (`EuclideanSpace ℝ ι`).
- dir(x) = (1, x) ∈ Mom for a slope x (`dir`), and slope(p) = (p_i/p_∗)_i for p ∈ Mom (`slopeOf`); at p_∗ = 0 the quotient is the junk value 0, which the statements below never use.
- For a finite set A of linear forms on Mom, cutOut(A) = {x : a(dir x) ≤ 0 for a ∈ A} (`cutOut`); a set of slopes is *polyhedral* if it is cutOut(A) for some such A.
- A *sector* is a compact set K of slopes with nonempty interior together with a finite set A of linear forms with K = cutOut(A); the library fixes one such A for each polyhedral K, and everything below holds for every A.
- cone(K) = {r·dir(x) : r ≥ 0, x ∈ K}. The *faces* of K are the members of A other than 0, together with p ↦ −p_∗; its *normals* are their Riesz vectors in Mom.
- c = c_d is the *angular constant* `angularConst` of the Conventions, the integral ∫_0^∞ (r/√(2π))^(d+1)·(2π)^(−(d+1)/2)·e^(−r²/(4π)) dr; the *angular measure* `angular` is Lebesgue measure on ℝ^ι with density c·‖dir(x)‖^(−(d+2)); mass(K) = angular(K); γ is the standard Gaussian measure of Mom.

**Statement.**

(a) cone(K) is closed and convex, equal to {p : f(p) ≤ 0 for every face f}; its interior is given by the strict inequalities, and p_∗ > 0 there. Boxes Π_i [x_i, y_i] with x_i < y_i are sectors, in particular the rectangles {x : |x_i − c_i| ≤ w_i/2 for all i} with every w_i > 0, whose cone is {p : p_∗ ≥ 0 and |p_i − p_∗·c_i| ≤ p_∗·w_i/2 for all i}.

(b) angular is a probability measure, and ∫ g d(angular) = √(2π)·∫ max(p_∗, 0)·g(slope(p)) dγ(p) for every measurable g ≥ 0 (`lintegral_angular`); 0 < mass(K) ≤ 1; (1/10)^(d+2) ≤ c ≤ (d + 1)^(d+2); convex sets of slopes have null boundary for angular.

(c) Λ on Mom (PressureLawsAndTaggedPackets §1.2) has density c/|p|^(d+2); for measurable f ≥ 0 vanishing on {p_∗ ≤ 0}, ∫ f dΛ = ∫_0^∞ ∫ r^(−2)·f(r·dir(x)) d(angular)(x) dr.

(d) For H ≥ 0 continuous and positively homogeneous of degree 1 on Mom: ∫_K H(dir x) d(angular)(x) = √(2π)·∫_(cone K) H dγ.

(e) For finite sets U ⊆ V of linear forms on Mom, U nonempty, with h_U(p) = max_(f∈U) f(p), and w the Gaussian width of ArithmeticTensorProductFormula §1.1: w(t·normals ∪ V′) − w(t·normals ∪ U′) → ∫_K (h_V − h_U)(dir x) d(angular)(x) as t → ∞, U′ and V′ the Riesz vectors of U and V.

(f) For a chart, an apartment of S on the Euclidean space of ι with its frame G (PressureLawsAndTaggedPackets §1.1): weight(normals(K)) = mass(K), weight as in PressureLawsAndTaggedPackets §2.4, the momentum space of G identified with Mom.

(g) c = Γ((d+2)/2)/π^(d/2), and angular is the multivariate t law on ℝ^ι with location 0, scale matrix I/2 and two degrees of freedom (StandardDistributions §11.1) (`angular_eq_multivariateT`).

(h) For every finite set A of linear forms on Mom, sector or not, angular(cutOut(A)) = √(2π)·∫ q_∗ dγ(q) over the open chamber {q : q_∗ > 0 and a(q) < 0 for every nonzero a ∈ A} (`angular_cutOut`). For a sector K cut out by A the open chamber is {q : f(q) < 0 for every face f}, the chamber of the normals of K, so mass(K) is the chamber weight of its normals computed in Mom; (f) carries this to the momentum space of a frame by a chart.

Route.
- (a) (T1). The cone satisfies the face inequalities by linearity. Conversely let f(p) ≤ 0 for every face; then p_∗ ≥ 0 and, for x ∈ K and t > 0, p + t·dir(x) satisfies the inequalities and has positive first coordinate, so its slope lies in K and it lies in cone(K); for t ≤ 1 these points lie in {q ∈ cone(K) : q_∗ ≤ p_∗ + 1}, the continuous image of [0, p_∗ + 1] × K, which is compact, so their limit p lies in cone(K). Closedness and convexity follow, and the interior because every face is nonzero. A box is cut out by the forms p ↦ x_i·p_∗ − p_i and p ↦ p_i − y_i·p_∗, is compact, and has interior when x_i < y_i; the cone of a rectangle is read off from these forms.
- (b) (T1), by the change of variables p = r·dir(x) (r > 0, x a slope; Jacobian r^d) on {p_∗ > 0}. For measurable g ≥ 0, √(2π)·∫ max(p_∗, 0)·g(slope p) dγ(p) = ∫ g(x)·|dir x|^(−(d+2))·[√(2π)·(2π)^(−(d+1)/2)·∫_0^∞ u^(d+1)·e^(−u²/2) du] dx after r ↦ r/|dir x|, and the bracket is c (put r = √(2π)·u in its definition); g = 1 gives total mass √(2π)·∫ max(p_∗, 0) dγ = 1. The density is positive and K has interior, so mass(K) > 0; boundaries are null by Mathlib `Convex.addHaar_frontier`, angular being absolutely continuous. The bounds on c follow from (g): Γ((d+2)/2)/π^(d/2) is at least 0.18 for every d ≥ 0 and at most (d + 1)^(d+2).
- (c) (T1). By Tonelli and the linear change p = (√(2π)/r)·g at each r, ∫ f dΛ = ∫ f(p)·[∫_0^∞ (r/√(2π))^(d+1)·(2π)^(−(d+1)/2)·e^(−r²|p|²/(4π)) dr] dp for measurable f ≥ 0 with f(0) = 0, and r ↦ r/|p| turns the bracket into c/|p|^(d+2). This is ArithmeticTensorProductFormulaPartII §1.4(g) at n = d + 1, its constant being c by (g). The second formula is the change of variables.
- (d) (T1). (b) for g = 1_K·(H ∘ dir): max(p_∗, 0)·H(dir(slope p)) = H(p) on {p_∗ > 0}, and cone(K) meets {p_∗ ≤ 0} in 0 only.
- (e) (T1). LowRankRandomizedAndTensorApproximation §3.6, in its form on a finite-dimensional inner product space, on Mom with N the normals (nonzero, the faces being nonzero), C = cone(K) by (a) and the pair of finite sets U′ ⊆ V′ (h_(U′) = h_U and h_(V′) = h_V, the Riesz vectors representing the forms), multiplied by √(2π) (w = √(2π) times the width there), gives √(2π)·∫_(cone K) (h_V − h_U) dγ, which is the right side by (d) for H = h_V − h_U.
- (f) (T1). chamber(normals(K)) is the interior of cone(K) by (a), and the boundary of the cone lies in finitely many hyperplanes, so weight(normals(K)) = √(2π)·∫_(cone K) max(p_∗, 0) dγ, which is mass(K) by (d) with H = max(p_∗, 0); the chart identifies the momentum space of G with Mom isometrically (WI/Chart.lean, mom). The library compares two limits instead: weight(N) is the limit of w({H} ∪ {0} ∪ t·N) − w({0} ∪ t·N) (DT/Aperture.lean), and (e) with U = {0}, V = {0, p ↦ p_∗} gives mass(K).
- (g) (T1). Mathlib `integral_rpow_mul_exp_neg_mul_rpow` at p = 2, q = d + 1 and b = 1/(4π) gives ∫_0^∞ r^(d+1)·e^(−r²/(4π)) dr = (1/2)·Γ((d+2)/2)·(4π)^((d+2)/2), and (2π)^(−(d+1)) times it is Γ((d+2)/2)·π^(−d/2). Under √(2π)·max(p_∗, 0)·γ the coordinate p_∗ has the density t·e^(−t²/2) on t > 0, the chi law of degree 2 and scale 1 (StandardDistributions §10.4), so p_∗ = √V with V of law χ²(2), independent of Z = (p_i)_i, a standard Gaussian vector; hence slope(p) = √(2/V)·(Z/√2) has the law of StandardDistributions §11.1 with ν = 2, m = 0 and S = I/2 (Tau Ceti `TauCeti.Probability.hasLaw_multivariateT_of_gaussian_chiSquared`), whose density Γ((d+2)/2)·π^(−d/2)·(1 + ‖x‖²)^(−(d+2)/2) (Tau Ceti `TauCeti.Probability.multivariateTMeasure_eq_withDensity`) is that of angular.
- (h) (T1). (b) for g the indicator of cutOut(A), a closed set. For q_∗ > 0, dir(slope q) = q/q_∗, so slope(q) ∈ cutOut(A) exactly when a(q) ≤ 0 for every a ∈ A. That set differs from the open chamber by a subset of the hyperplanes {a = 0}, a ∈ A nonzero, which are γ-null; the zero form imposes nothing on either. For a sector the faces are the nonzero members of A and −p_∗, so the open chamber is the chamber of the normals.

Compared, not used: for a finite set S containing 0 and a unit vector e orthogonal to S, the case N = {e}, U = {0}, U′ = S of LowRankRandomizedAndTensorApproximation §3.6, multiplied by √(2π), is the far-point limit w(S ∪ {t·e}) − t → w(S)/2 of ArithmeticTensorProductFormula §1.2(c), whose first clause identifies w with the first intrinsic volume of SpectralPointsOfPlacedTensors §8.1.

Against the manuscript: OAI26RHE Definition 3.141 (p. 288) takes a sector to be a full-dimensional closed polyhedral cone in {r ≥ 0} with mass √(2π)·∫_S r dγ; a sector here is a compact slope polytope, whose cone is such a cone, and (d) with H = max(p_∗, 0) identifies the two masses.

*Needs:* PressureLawsAndTaggedPackets §§1.1, 1.2 and 2.4; ArithmeticTensorProductFormula §1.1; ArithmeticTensorProductFormulaPartII §1.4; StandardDistributions §§10.4 and 11.1; LowRankRandomizedAndTensorApproximation §§3.1 and 3.6; Tau Ceti `TauCeti.Probability.multivariateTMeasure`, `TauCeti.Probability.hasLaw_multivariateT_of_gaussian_chiSquared`, `TauCeti.Probability.multivariateTMeasure_eq_withDensity`; Mathlib `ProbabilityTheory.stdGaussian`, `Convex.addHaar_frontier`, `integral_rpow_mul_exp_neg_mul_rpow`, `MeasureTheory.Measure.withDensity`, `MeasureTheory.lintegral_prod`.

Locators: OAI26lib WI/Sector.lean (Mom, Slope, dir, slope, Poly, Sector, Sector.cone, Sector.box), WI/Faces.lean (Sector.faces, cone_faces, cone_closed, cone_convex, interior_cone_faces), WI/Chart.lean (Chart, mom, dual), WI/Angular.lean (normalizer, dens, angular, Sector.mass), WI/Mass.lean (Sector.mass_pos, Sector.mass_le, angular_frontier, normalizer_upper), WI/Radial.lean (normalizer_lower), WI/Gaussian.lean, WI/Momentum.lean, WI/Polar.lean, WI/Tilt.lean, WI/Width.lean (width_limit), WI/Rect.lean (rect, Sector.ofRect, Sector.cone_rect), WI/Fresh.lean (weight_eq_mass); (a)–(f) proved in the collection's Lean development; (g) and (h) written here.

*Status:* definitions; (a)–(h) T1, the bounds on c in (b) through (g), and T2 along the library's route (WI/Mass.lean, normalizer_upper; WI/Radial.lean, normalizer_lower).

**Checks.**

- *No slopes.* For ι empty, ℝ^ι is a point, angular is the unit mass at it (c = 1), and the one sector has mass 1; with A = ∅ its one normal is the Riesz vector −e₁ of −p_∗, and weight({−e₁}) = 1 (PressureLawsAndTaggedPackets §2.4), as (f) asks.
- *The interval.* For d = 1 and K = [−1, 1], mass(K) = ∫_(−1)^1 (1/2)·(1 + x²)^(−3/2) dx = 1/√2 ≈ 0.707107; cone(K) = {|q₂| ≤ q₁}, and √(2π)·∫_(cone K) q₁ dγ = (1/√(2π))·√(π/2)·√2 = 1/√2, as (f) asks. Without the factor √(2π) the weight would be ≈ 0.282095.
- *The mass in (e).* With U = {0} and V = {0, p ↦ p_∗}, h_V − h_U = max(p_∗, 0), which is 1 at every dir(x), so the limit of (e) is mass(K).
- *The constant.* c_1 = Γ(3/2)/√π = 1/2, the multivariate t density at ν = 2, d = 1, S = 1/2: Γ(3/2)/(Γ(1)·√(2π)·√(1/2)) = 1/2; and (1/10)³ ≤ 1/2 ≤ 2³.
- *The zero form in (h).* For A = {0} every slope is cut out, of angular measure 1, and the open chamber is {q_∗ > 0}, with √(2π)·∫_(q_∗ > 0) q_∗ dγ = √(2π)·(1/√(2π)) = 1. Asking a(q) < 0 of the zero form too would give the empty chamber and the value 0. For A = {p ↦ p_∗} no slope is cut out (a(dir x) = 1) and the chamber {q_∗ > 0, q_∗ < 0} is empty: both sides are 0.

### 5.11 Fresh sector desks

Let C be costs over (S, F), a a chart of S on the Euclidean space of ι with frame G, K a sector, A any set of forms that cuts it out as in 5.10 (the library fixes one such A), normals(K) being those of A, and α finite and nonempty. The *fresh sector reel* is the crown reel of 2.3(c) for N = normals(K), promoted to a ready reel (DT/Aperture.lean); it is ready, so it is a station on α, the *fresh sector station*.

**Statement.**

(a) Under WAPI, for every kit k of C with an estate, the desk x of the fresh sector station satisfies: ht_x = 0; e_x = mass(K)·log#α; x has certified rays at the sites of the normals; proj_(G,U)(g) = 0 at every finite place on every positive cell U on which ⟨n, q⟩ ≥ 0 for some normal n; and, for every normal n, proj_(G,U)(g) = 0 at every finite place on every horizontally bounded cell U on which ⟨n, q⟩ ≥ c for some c > 0 (the wall at n). In both clauses g is any map α → A_inf.

(b) Without the hypothesis WAPI, (a) holds for every kit of C with an estate; such kits exist when C has Arenas for C (2.2(c)).

Route of (a) (T2): the chamber clause of 2.3(c) for N = normals(K) (DT/Crown.lean, Estate.chamber), with 5.10(f) for the entropy; the wall from the low rows t·n of the crown, which the horizon carries to infinity (WI/Fresh.lean, sectorWall); the confinement uses the high rows t·n + u·H. Route of (b) (T1): WAPI holds (PressureLawsAndTaggedPacketsPartIII §4.9(d)).

*Comparison with the manuscript.* OAI26RHE Theorem 3.24 (p. 122, "Localized packet estimate") is stated for a sector, with averages over systems of entropy per unit mass, height per unit mass and band coefficient, and a packet of the sector's type and aperture (OAI26RHE 3.9.2.1–3.9.2.7, pp. 288–299; Definitions 3.141, 3.144 and 3.145, pp. 288–291). This roadmap does not state that form. Against Definitions 3.144 (fresh sector desk) and 3.145 (aperture), the type of the desks of (a) holds at the listed normals only (certified rays and their scaling), their aperture at the defining normals only and stated for Witt projections directly, and the step of the manuscript that writes each inequality holding on the sector as a nonnegative combination of the defining ones (Farkas' lemma, ConvexAnalysisAndDuality §1.4) is not used.

*Needs:* §§2.2, 2.3 and 5.10; PressureLawsAndTaggedPackets §§1.1, 1.5, 2.1 and 2.4; PressureLawsAndTaggedPacketsPartIII §4.9.

Locators: OAI26lib WI/Fresh.lean (sectorReel, sectorReady, sectorStation, sectorChamber, sectorWall); proved in the collection's Lean development.

*Status:* (a) T2; (b) T1 from (a).

**Checks.**

- *No slopes.* For ι empty and A = ∅ the one sector has mass 1 and the one normal −H, and (a) gives a desk with height 0 and entropy log#α, the values of the fresh desk of Grading (PressureLawsAndTaggedPackets §2.3).
- *The interval.* For d = 1 and K = [−1, 1] on two labels, e_x = (1/√2)·log 2 ≈ 0.490129.

### Examples

The empty slope space; the interval [−1, 1] of mass 1/√2; the constant c_1 = 1/2; the cut-out sets of A = {0} (all slopes) and A = {p ↦ p_∗} (none); the fresh sector desk of [−1, 1] on two labels.

### Dependencies

5.10 needs PressureLawsAndTaggedPackets §§1.1, 1.2 and 2.4, ArithmeticTensorProductFormula §1.1, ArithmeticTensorProductFormulaPartII §1.4, StandardDistributions §§10.4 and 11.1, and LowRankRandomizedAndTensorApproximation §§3.1 and 3.6; its clause (e) is the one that needs ArithmeticTensorProductFormula §1.1 and LowRankRandomizedAndTensorApproximation §§3.1 and 3.6. 5.11 needs 2.2, 2.3, 5.10, PressureLawsAndTaggedPackets §§1.1, 1.5, 2.1 and 2.4 and PressureLawsAndTaggedPacketsPartIII §4.9.

## Downstream consumers

A citation "§n" or "§n(x)" of this roadmap in the other parts of the family, n from 1 to 11, refers to the section with minor id n (Conventions).
- Within the family: PressureLawsAndTaggedPacketsPartV is planned to build its decks on the flow calculus 1.1(a)–(f) and the bounded, shifted and additive tests of 1.1; PressureLawsAndTaggedPacketsPartX is planned to build on 2.2, 2.3, 2.12 and 4.8(c).
- Beyond the family, ActivationOfProjectedProducts (its Parts I, II and IV: 1.1(a), (c), (d), 2.2, 2.3(a), 5.10(a), (c)–(f) and 5.11), SimultaneousArithmeticRealization (its Parts I–V: 2.2 with traffic, 2.3(a), 3.6(b), 3.7, 5.10(a), (b), (f) and 5.11), SimultaneousFeasibilityOfPrices (its Part I: 1.1(o)), RestrictionSpacesOfStations (its Parts IV and V: 3.7), GlobalAndLocalRegisters (its Parts I, III and IV: the Conventions, 1.1 and 1.1(e)), ObstructionToMixing (its Part II: 5.10) and InterpolationAtRetainedPlaces (its Parts I–V: 1.1, 1.1(f), 2.2, 2.3(a), 3.6, 3.7, 4.8(b)–(c), 5.10(a), (c), (f) and 5.11) are planned on the sections named.
- The library's AN/Step.lean composes 3.6, 3.7 and 4.9 as 4.12 does; its sector-type calculus (lean/OAI/NumberTheory/EllipticRank/ANG) and EllipticRank/Apex consume the fresh sector desks of 5.11.

## Scope and ownership

This roadmap owns:
- bounded, shifted and additive tests, the order calculus 1.1(o) and the consequences of the flow laws for every flow that 1.1 states without citing them (1.1);
- clocks, the horizon, light maps, shots, bills, reels, quotes and prices, pulses, rolls, stocks, ready reels, stations, labs and the lab's price of a reel, kits and the setup of a kit, flux, potential, budget, tight credits, cap, heights and liquid prices, hot labs, watching, estates and traffic, the existence of a kit with an estate (2.2), the four classes for its setup (2.3) and the pressure laws for costs with arenas (2.12);
- primes in windows of log p (3.4), sources of periods and the recurrence over periods (3.5), the shadow bound and the harvest (3.6), and the rebates (3.7);
- tilings of volume e^v for every map e, the determinant of the Hartley coordinates and the tilings of O_K in them, and the volumes of RMS regions (4.8); the Gaussian coupons (4.9); and the composition of every interface for the setup of a kit (4.12);
- slope sectors, their cones, faces and normals, the angular measure, mass, the polar form of Λ on Mom, the width increment over a sector, mass as chamber weight, and the identification of the angular measure with a multivariate t law (5.10); fresh sector desks (5.11).

The order calculus of 1.1(o) continues PressureLawsAndTaggedPackets §1.6, which states reflexivity, S ≤ S + T, pull-backs and lower depths; 1.1(o) cites these four facts and states the rest of the calculus that the consequences of the flow laws use. The nonnegativity of Q, of ent and of e in 1.1(a) and (f) is cited from PressureLawsAndTaggedPackets §1.8. Shift invariance (1.1(c)) and the composition, constant, pair, product and triangular clauses of 1.1(f) are those of PressureLawsAndTaggedPacketsPartXI §0.15(a), (c) and (d), cited, and so is the bound of ent(f) by ent(g) when f factors through g, which is the composition clause; the third clause of 1.1(d) contains the growth bound of PressureLawsAndTaggedPacketsPartXI §0.15(b) as its case u = exact(d, f), x = d with starts ≥ 0, and holds for every u ≤ exact(d, f) and all starts. PressureLawsAndTaggedPacketsPartXII §0.2(e) states parts of 1.1 for the flow of a setup with Grading; 1.1 states them for every flow with the flow laws. The box bounds of 4.8(c) are PressureLawsAndTaggedPacketsPartXII §0.4(b), cited; 4.8(c) adds the determinant identity and the tilings of O_K behind them.

It cites and does not restate:
- scenes, frames, cells, Λ with mass and moment, signal models, W(A), worlds, Hit, Tag, Quiet and Carries (PressureLawsAndTaggedPackets §§1.1–1.5); reads, tests, ≤, flows, contexts, the flow laws, setups, desks, tickets, tags, PowerTag, Vanish and batches (its §§1.6–1.10); the world rules, the tag rule and WAPI (its §2.1); the classes Probing, Grading, Angular, Sensors and Laws, Harvest, Rebates and Gaussian (its §§2.2–2.8); Destruction and r_F (its §§2.11 and 2.12); destruction from the pressure laws, harvest and rebates (its §5.8);
- configurations, rate and the cost class with clusters and certificates (PressureLawsAndTaggedPacketsPartII §§1.2 and 1.3), modular prices of a scene (PressureLawsAndTaggedPacketsPartII §1.13);
- shift invariance, the composition, constant, pair and product laws of the flow entropy and its triangular law (PressureLawsAndTaggedPacketsPartXI §0.15(a), (c) and (d)), in 1.1(c) and (f); the bounds on the number of integers of a number field in a Hartley box (PressureLawsAndTaggedPacketsPartXII §0.4(b)), in 4.8(c);
- realizable profiles and their compactness, arenas and Arenas for C, arenas from modular prices, Frobenius elements and places with residue maps, Witt prisms with PrismAPI, the prism statement, branch kernels, the tag rule and WAPI (PressureLawsAndTaggedPacketsPartIII §§1.1, 1.2, 1.3, 3.6, 3.7, 3.8 and 4.9);
- the compactness of norm profiles of reduced products (MetricUltraproductsOfNormedRings §4.3), through PressureLawsAndTaggedPacketsPartIII §1.1;
- the Gaussian width (ArithmeticTensorProductFormula §1.1) and its far-point limit (its §1.2(c)), which for sets containing 0 is the case N = {e}, U = {0} of LowRankRandomizedAndTensorApproximation §3.6; the density of Λ in every dimension (ArithmeticTensorProductFormulaPartII §1.4(g));
- simultaneous Dirichlet approximation (DiophantineApproximationAndTranscendence §0.4), the chi and multivariate t laws (StandardDistributions §§10.4 and 11.1), the Gaussian width of LowRankRandomizedAndTensorApproximation §3.1 and its increment along a polyhedral cone (its §3.6, used in 5.10(e)), counting by a tiling (SieveMethodsAndPrimePatterns §0.12, used in 4.8(a)), and Frobenius elements at valuation subrings (IdelicReciprocityCountsAndCyclotomicClassGroups §1.1, a roadmap nested under ShortGRH);
- explicit primes in short intervals (ExplicitPrimeCounting Layer 7), the weighted prime sum (AnalyticNumberTheoryPartI §0.8), Farkas' lemma (ConvexAnalysisAndDuality §1.4), lattice-point counts by successive minima (SieveMethodsAndPrimePatterns §0.11a, to which GeometryOfNumbersAndQuadraticArithmetic §4.1 points) and the first intrinsic volume (SpectralPointsOfPlacedTensors §8.1), as comparisons.

Already in the library: the qualitative prime number theorem (Mathlib `Chebyshev.tendsto_theta_div_atTop`), simultaneous Dirichlet approximation (Tau Ceti `TauCeti.simultaneous_dirichlet`), fundamental domains of ℤ-spans with their volume (Mathlib `ZSpan.fundamentalDomain`, `ZSpan.volume_fundamentalDomain`), the covolume of the integer lattice (Mathlib `NumberField.mixedEmbedding.covolume_integerLattice`) and the multivariate t law with its density (Tau Ceti `TauCeti.Probability.multivariateTMeasure`, `TauCeti.Probability.multivariateTMeasure_eq_withDensity`).

Boundaries:
- The routes of 2.2, 2.3, 3.6, 3.7, 4.9 and 5.11 name the library's files and declarations; their intermediate objects (consoles, panels, factories, meshes, scanners, panes and coupons, alphabets with balanced reductions, certificates by gauges) are the library's and are not stated here.
- The library's sector-type calculus on a kit (lean/OAI/NumberTheory/EllipticRank/ANG: sector types, splits of a sector by a face, sector projections) is not restated here, and neither are the coherent-category objects called Packets and Sector in lean/OAI/NumberTheory/BSD/RADCOM/C14, which are of another kind.
- Decks and their entropy calculus belong to PressureLawsAndTaggedPacketsPartV, and gates, engines and packets to the parts from PressureLawsAndTaggedPacketsPartV to PressureLawsAndTaggedPacketsPartXII; this roadmap does not treat them.
- The harvest (3.6) keeps K Galois, as the library does: its route colours places by Frobenius elements in Gal(K/ℚ).
- The Downstream consumers and the Scope and ownership of PressureLawsAndTaggedPackets group the parts of the family under other names: there a PressureLawsAndTaggedPacketsPartII would prove the instances of the pressure laws, harvest, rebates and Gaussian coupons. In the family's numbering in twelve parts, which this roadmap follows, they are 2.12, 3.6, 3.7 and 4.9 here.

## Exact supplier contracts

### From Mathlib

- `Chebyshev.theta`, `Chebyshev.tendsto_theta_div_atTop` (θ(x)/x → 1) (3.4, 3.5, 3.6).
- `Nat.eventually_exists_prime_mem_Ioc` (for ε > 0, every large X has a prime in (X, (1 + ε)·X]): the second clause of 3.4(a), which 3.5(b) uses.
- `Ultrafilter.of` (an ultrafilter finer than a proper filter), `zorn_le_nonempty₀` (Zorn's lemma), `Filter.atTop`, `limUnder` (2.2).
- `ConvexOn`, `Multiset` (1.1).
- `orderOf_dvd_card` (Lagrange's theorem) and `lebesgue_number_lemma_of_metric` (3.6).
- `AddSubgroup.relIndex` (the relative index [K : H ∩ K]) and `AddSubgroup.relIndex_mul_relIndex` (3.7).
- `ZSpan.fundamentalDomain`, `ZSpan.exist_unique_vadd_mem_fundamentalDomain`, `ZSpan.volume_fundamentalDomain` (the half-open parallelepiped of a basis tiles, with volume |det|), `NumberField.mixedEmbedding.covolume_integerLattice` (covolume 2^(−r₂)·|d_K|^(1/2)), `Algebra.discr`, `Algebra.trace`, `InnerProductSpace.volume_ball` (4.8).
- `Complex.Gamma`, `Real.Gamma_nat_eq_factorial`, `Real.eulerMascheroniConstant` (4.9).
- `ProbabilityTheory.stdGaussian`, `Convex.addHaar_frontier` (the frontier of a convex set is null for an additive Haar measure), `integral_rpow_mul_exp_neg_mul_rpow`, `MeasureTheory.Measure.withDensity`, `MeasureTheory.lintegral_prod` (5.10).
- `EuclideanSpace`, `WithLp.toLp`, `StrongDual` (continuous linear forms), `Real.Gamma`, `Filter.atTop`, `Nat.Prime`: the carriers of the statements of 3.5 and 5.10 in `Suggested.lean`.

### From Tau Ceti

- `TauCeti.simultaneous_dirichlet`: for real α_i (i in a finite type) and Q > 1 there are integers x_i and 0 < y ≤ Q^#I with |x_i − α_i·y| ≤ 1/Q (3.5(a)).
- `TauCeti.Probability.multivariateTMeasure`, `TauCeti.Probability.hasLaw_multivariateT_of_gaussian_chiSquared`, `TauCeti.Probability.multivariateTMeasure_eq_withDensity`: the multivariate t law as the law of m + √(ν/V)·Z and its density for ν > 0 and positive definite S (5.10(g)).

### From TauCetiRoadmap.PressureLawsAndTaggedPackets

- §1.1: scenes, frames F with momentum spaces M_F, q₁, site_F, slab_F(b), cells, positive and horizontally bounded cells.
- §1.2: Λ on every finite-dimensional real inner product space, mass and moment.
- §§1.3–1.4: signal models, symbols, words and their cuts and values; W(A), ghost_j, D and A_inf (the hot lab of 2.2).
- §1.5: worlds at p, proj, N_w, labels (F, U, k), Hit, forward worlds, Quiet, Tag and Carries.
- §§1.6–1.8: reads, tests, determination, ≤ with reflexivity, S ≤ S + T, pull-backs and lower depths (1.1(o)); flows, contexts, Q, ent, reveals, Dom and requests; the flow laws (empty, mono, prod, reindex, ready, convex, aligned, size) and nonnegativity of costs and of ent (1.1(a), (f)).
- §§1.9–1.11: setups, their ports at none and at the finite places, desks, tickets, liquid prices and heights, certified rays, worlds of desks, H_x, e_x, Tag_x, PowerTag, Vanish; batches; edge and target.
- §2.1: the world rules (i)–(ix), the tag rule and WAPI.
- §§2.2–2.8: Probing, Grading, Angular (with weight and chamber), Sensors (with spread families and certificates) and Laws, Harvest (entries, separation, μ(e), ℓ(e), breadth(e)), Rebates (overlap, AddBound), Gaussian (alphabets, span, feeG, Forecast).
- §2.11: Destruction; §2.12: r_F, the radius of a chosen tiling of the Hartley vectors of O_F within 1 of the least radius; §5.8: under WAPI, Laws, Harvest and Rebates give Destruction.

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartII

- §1.1: sites, the site 0, core(r) = (r, 0) and Mix_t on sites (Conventions; matching in 2.2).
- §1.2: configurations of records and sensors, validity and goodness, holding, record, pull, prod, shift, scale, Mix_t, rate(b).
- §1.3: costs C over (S, K) with the flavours cold, fin(v), arch(σ) and the laws nonneg, prod, pull, mono, free, shift, convex, move, diag, pair, copy, held_sensor, mask_zero, scale, arch_held, fees, fin_le, arch_le, pf and cert, with clusters and certificates.
- §1.13: modular prices of a scene (4.12(b)).

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIII

- §1.1(c): the realizable functions on the words over a finite set form a compact set.
- §1.2: tests (F, U, x, w, h, d) of an arena, arenas for C at v : K → ℂ_p with their clauses, and Arenas for C (an arena at every prime and embedding).
- §1.3(c): for every scene with modular prices and every number field, costs with Arenas (4.12(b)).
- §3.6(a): Frobenius elements at v for Galois K, unique and of order f_p at unramified p; §3.6(b): for every number field, finite places (p, v) with a ring map r : O_K → ℤ/p and |v(x) − r(x)| < 1 on O_K.
- §3.7: Witt prisms at (v, J), PrismAPI, and their consequences (overlaps at unramified p); §3.8: PrismAPI holds.
- §4.9(a): branch kernels of W(A) ⊗ O_K and products of powers of branch elements; §4.9(c): PrismAPI gives WAPI; §4.9(d): WAPI holds.

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartXI

- §0.15, for every flow with the flow laws and contexts c, c′: (a) Q(v, s + x, t shifted by x) = Q(v, s, t) for every real x; (c) ent(h∘f) ≤ ent(f), with equality for injective h, ent 0 for constant maps, ent(y ↦ (f(y), g(y))) ≤ ent(f) + ent(g), and ent((y, y′) ↦ (f(y), g(y′))) = ent_c(f) + ent_c′(g) on c × c′; (d) the triangular law ent_c(f) + ent_c′(u) ≤ ent_(c×c′)((y, y′) ↦ (f(y) + g(y′), u(y′))) for f, g into an abelian group (1.1(c), (f)).

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartXII

- §0.4(b): for a number field K and c, s, w : Arch K → ℝ, with box(c, s) = {y ∈ O_K : |har_σ(y) − c_σ| ≤ s_σ/2 for all σ} and r_K the tiling radius of PressureLawsAndTaggedPackets §2.12: if box(c, s) is nonempty and s_σ + 2r_K ≤ e^(w_σ) for all σ, then log#box(c, s) ≤ Σ_σ w_σ − n_K·R_K/2; if e^(w_σ) + 2r_K ≤ s_σ for all σ, then box(c, s) is nonempty and Σ_σ w_σ − n_K·R_K/2 ≤ log#box(c, s) (4.8(c)).

### From TauCetiRoadmap.MetricUltraproductsOfNormedRings

- §4.3: compactness of the set of norm profiles of a class closed under ultraproducts up to profile, used through PressureLawsAndTaggedPacketsPartIII §1.1(c) (2.3(b)).

### From TauCetiRoadmap.ArithmeticTensorProductFormula and ArithmeticTensorProductFormulaPartII

- ArithmeticTensorProductFormula §1.1: the Gaussian width w(S) = √(2π)·∫ max_(x∈S) ⟨g, x⟩ dγ(g) of a finite nonempty set, w(∅) = 0, √(2π) times the Gaussian width of LowRankRandomizedAndTensorApproximation §3.1 (2.3(c), 5.10(e)); its §1.2(c), the far-point limit, is compared in 5.10.
- ArithmeticTensorProductFormulaPartII §1.4(g): Λ on a space of dimension n ≥ 1 has density Γ((n+1)/2)·π^(−(n−1)/2)·‖x‖^(−(n+1)) (5.10(c)).

### From TauCetiRoadmap.DiophantineApproximationAndTranscendence and StandardDistributions

- DiophantineApproximationAndTranscendence §0.4: simultaneous Dirichlet approximation, `TauCeti.simultaneous_dirichlet` (3.5(a)).
- StandardDistributions §10.4 (the chi law) and §11.1 (the multivariate t law, its stochastic representation and density) (5.10(g)).

### From TauCetiRoadmap.IdelicReciprocityCountsAndCyclotomicClassGroups

This roadmap is nested under ShortGRH (its folder is ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups).

- §1.1: decomposition and inertia groups and Frobenius elements at valuation subrings (3.6).

### From TauCetiRoadmap.SieveMethodsAndPrimePatterns

- §0.12 (counting by a tiling), used in 4.8(a) with x_g = e(g): for a normed additive commutative group E with its Borel σ-algebra and a translation-invariant measure vol, a family (x_g)_(g∈G) of points and a measurable T inside the closed ball of radius ρ about 0 such that every point lies in x_g + T for exactly one g, every finite s ⊆ G and every B ⊆ E satisfy #s·vol(T) ≤ vol(B) when the closed ball of radius ρ about x_g lies in B for every g ∈ s, and vol(B) ≤ #s·vol(T) when every g with x_g within ρ of a point of B lies in s; for a discrete full ℤ-lattice of a finite-dimensional real normed space with an additive Haar measure, such a tile has the covolume as its measure, and the half-open parallelepiped of a ℤ-basis is one, with ρ the sum of the norms of the basis vectors.

### From TauCetiRoadmap.LowRankRandomizedAndTensorApproximation

- §3.1: gaussianWidth X = ∫ max_(x∈X) ⟨x, q⟩ dγ(q) for a nonempty finite X ⊆ ℝⁿ, γ the standard Gaussian measure of ℝⁿ.
- §3.6 (the width increment along a polyhedral cone), used in 5.10(e) on Mom: for a finite set N of nonzero vectors, the cone C = {q : ⟨a, q⟩ ≤ 0 for a ∈ N} and finite sets U ⊆ U′ with U nonempty, gaussianWidth(t·N ∪ U′) − gaussianWidth(t·N ∪ U) → ∫_C (h_(U′) − h_U) dγ as t → ∞, h_X(q) = max_(x∈X) ⟨x, q⟩; the statement holds on every finite-dimensional real inner product space V, the width of a finite X ⊆ V being that of its image under a linear isometry onto ℝⁿ, which does not depend on the isometry. Its case N = {e}, U = {0} is the far-point limit of ArithmeticTensorProductFormula §1.2(c) for sets containing 0.

### Compared only

- ExplicitPrimeCounting Layer 7 (3.4), AnalyticNumberTheoryPartI §0.8 (Σ_(p≤x) (log p)/p = log x + E + O(1/log x) for x ≥ 319, with a two-sided bound 1/(2 log x); 3.4(b)), ConvexAnalysisAndDuality §1.4 (5.11), SpectralPointsOfPlacedTensors §8.1 (through ArithmeticTensorProductFormula §1.2(c), 5.10) and GeometryOfNumbersAndQuadraticArithmetic §4.1 (4.8).

## References

- [OAI26RHE] OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, OpenAI Math Release preprint, December 19, 2026 edition (repository openai/math, folder preprints/The-Riemann-hypothesis-for-elliptic-curves-over-Q-and-their-symmetric-powers-December-19-2026, paper.pdf). Machine-written, not peer reviewed. Cited by printed numbers: Theorem 3.24 (p. 122); 3.4.18 (p. 200) to 3.4.34 (p. 228), with 3.4.24 (p. 209), 3.4.30 (p. 222) and 3.4.31 (p. 223); §3.5 (p. 231); §3.9 with 3.9.2.1 and Definition 3.141 (p. 288), 3.9.2.4 and Definition 3.144 (p. 290), Definition 3.145 (p. 291), 3.9.2.5 (p. 293), 3.9.2.6 (p. 295) and 3.9.2.7 (p. 297); 3.9.2.8 (p. 300).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI/NumberTheory, commit 25d68c0 (Lean 4 with Mathlib; machine-written, not refereed). Consulted as text for definitions and routes; the sections name the files and declarations under RankCircuits and EllipticRank/Apex/Wind.
