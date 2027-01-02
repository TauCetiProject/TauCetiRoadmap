# Roadmap: pressure laws and tagged packets, part V

**Summary.** The programme this roadmap serves ends in three results that the source collection's formal assemblies reach from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (ZerosOfEllipticLFunctions); the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing); and the Tate–Shafarevich group of an abelian variety over a number field is finite (TateShafarevichFiniteness). All three rest on the packet estimates of the family PressureLawsAndTaggedPackets, which PressureLawsAndTaggedPacketsPartXI and PressureLawsAndTaggedPacketsPartXII reach through the seed gates and perturbation designs that make up the *engines* of its first part; this fifth part states the *gate step*, which gives engines from three premises and the prism statement, with a calculus of *decks* for the entropy of independent sums.

A *deck* of a flow is its counterpart of the law of a random variable, with independent sums, a *rank* (the cost of a test) and an *entropy*. A *stage* over a field K is a commutative K-algebra with an action of a scene, admissible sums, *slices* by horizontal frequency and *high cuts* along the lines of a tripods datum; *watches* read signals into stages, and *games* buy predicates on the watches in view at costs that add up. On desks, *radios* and *stations* turn worlds into stages, and a *console* is a live game whose plays are realised by costed *steps*.

The headline theorems:
- *A Ruzsa inequality for decks.* For a flow satisfying the flow laws, decks x, z over an abelian group A, a deck b over an abelian group B and a homomorphism φ : A → B, ent(x) + ent(φ(z) + b) ≤ ent(x + z) + ent(b − φ(x)), the sums being independent; hence the doubling defect δ(x) = ent(x + x) − ent(x) lies in [0, ent(x)].
- *The germ stage.* For every action of a scene over a field K on a commutative K-algebra A, every tripods datum with line apartments and every family of partitions, the germs of maps into A along an ultrafilter finer than the filter of large pairs of cut points and offsets form a stage over K into which A embeds, compatibly with the action.
- *The gate step from its premises.* The prism statement, layer structures at 2 (the statement Local), the supply of digits and the supply of layouts give C ≥ 1 such that every setup over a number field Galois over ℚ satisfying the pressure laws, on a scene with a tripods datum on seven axes, has engines with constant C. It is a named statement, proved in the collection's Lean development; its route, which this roadmap leaves to PressureLawsAndTaggedPacketsPartX, passes through two named statements, Transmission and ConsoleSupply.

PressureLawsAndTaggedPackets gives flows, worlds, setups, the pressure laws and engines; PressureLawsAndTaggedPacketsPartIII the prism statement and the layer structures; PressureLawsAndTaggedPacketsPartIV the consequences of the flow laws; ArithmeticTensorProductFormulaPartX the tripods datum; Mathlib and Tau Ceti germs and ultrafilters.

Below, Layer 1 builds decks; Layer 2 stages, watches, games and the germ stage; Layer 3 radios, stations, steps, barriers and consoles on desks; Layer 4 the premises and the gate step. A comparison with the manuscript follows the layers.

## Conventions

- **Sources and status.**
  - OAI26RHE is the manuscript, cited by printed numbers. OAI26lib is its formal library at commit 25d68c0; its locators are paths under lean/OAI/NumberTheory/RankCircuits (Flow/, Spectrum/, Sharp/, with Sharp/Gate/, Sharp/Test/ and Sharp/Realize/) followed by declaration names in plain type. They are the library's names, not Lean names of this roadmap. Both are machine-written and unrefereed.
  - Status words. *T1*: the route written is complete from Mathlib, the cited sections and earlier sections. *T2*: the statement is exact and the route is an outline naming the steps in order with what each takes; the detailed proof is the library's at the files named. *Definitions*: a part of a section without a theorem. A *named statement* is a proposition defined here and proved where the text says. "Proved in the collection's Lean development" means that the library has a declaration with a closed term for the statement; nothing is built from the library. A statement only the manuscript makes is one that the manuscript states.
- **Numbering.** The family numbers the sections of this roadmap §1–§9; here the minor id is that number, and every clause keeps its letter:

  | In the family | Here | Subject |
  | --- | --- | --- |
  | §§1–2 | 1.1, 1.2 | decks; rank, entropy, data processing and the Ruzsa inequality |
  | §§3–5 | 2.3, 2.4, 2.5 | tripods, normals and stages; watches and games; the germ stage |
  | §§6–7 | 3.6, 3.7 | radios, stations and steps; barriers, cabins and consoles |
  | §§8–9 | 4.8, 4.9 | the three premises; the gate step |

  A citation "§n" or "§n(x)" of this roadmap in another part of the family means the section with minor id n and its clause (x).
- **The family.** The roadmap PressureLawsAndTaggedPackets has twelve parts: Part I is PressureLawsAndTaggedPackets, and Parts II–XII are PressureLawsAndTaggedPacketsPartII, …, PressureLawsAndTaggedPacketsPartXII. Their subjects: I, worlds, flows and the analytic half; II, costs from prices; III, signal algebras, worlds and Witt prisms; IV, desks, laws, harvest, rebates, Gaussian stocks and sectors; V, decks, gates and engines; VI, the stage calculus and the binary selector; VII, the power lemma at 2, the prefix code and the seed transaction; VIII, triforms, separation and folios; IX, the token recursion, vocabularies and the lane of the perturbation gate; X, tests, digits, layouts and the proof of the gate step; XI, high frequencies; XII, the cut and packets.
- **The parts of the family cited here.** PressureLawsAndTaggedPackets (Part I) is cited at its README ids: scenes, frames and cells §1.1; signal models §1.3; two-sided ghost sequences, the lifted projections e^W and the signal of an O_K-valued map §1.4; worlds, forwardness, projections and Carries §1.5; reads and tests §1.6; flows, contexts, Q, ent, reveals and Dom §1.7; the flow laws §1.8; setups and desks §1.9; the tag rule §2.1; Probing, Grading, Angular and the pressure laws §§2.2–2.5; Upgrade, Scale, Fit and Cube §2.9; designs, Good, Works, Gates and Engines §2.10; its Conventions for n_K, Arch K, the Hartley coordinate and bands. PressureLawsAndTaggedPacketsPartIII takes the numbers by which the family cites it as minor ids: its §§7 and 10 (Witt prisms with the prism statement; layer structures and Local) are its sections 3.7 and 4.10. PressureLawsAndTaggedPacketsPartIV: its §1 (consequences of the flow laws) is its section 1.1, which opens with the definitions of additive, bounded and shifted tests. ArithmeticTensorProductFormulaPartX: the tripods datum is its section 4.3.
- **Tests.** A test on a type Ω is a finite multiset of reads, ordered by ≤ (PressureLawsAndTaggedPackets §1.6); exact(d, f) is the exact read of f at depth d. As PressureLawsAndTaggedPacketsPartIV §1.1 defines them: a test is *bounded by d* if each of its reads has depth at most d; shift(t, d) adds d to every depth; a test t on an abelian group A is *additive* if t pulled back along (a, b) ↦ a − b lies below the sum of its pull-backs along the two projections. For every d, exact(d, id) is additive, since (a, b) determines a − b.
- **Number fields and bands.** K and F are number fields, types in the lowest universe; n_K = [K : ℚ]; Arch K is the set of ring maps K → ℂ; O_K is Mathlib's `NumberField.RingOfIntegers`, and O_K[1/2] is the set of x ∈ K with 2^n x ∈ O_K for some n ∈ ℕ. Bands b = (a_b, b_b) with 0 < a_b < b_b, ℓ_b = log(b_b/a_b), μ_b = 1/a_b − 1/b_b, w·b = (w a_b, w b_b), and b′ *inside* b when a_b < a_b′ and b_b′ < b_b, are those of PressureLawsAndTaggedPackets (Conventions). A world, radio or station *at 2* has the prime 2. Logarithms are natural.
- **Axes, lines and choices.**
  - Layer 2 works with a tripods datum on any set J of axes; from Layer 3 on, J = {0, …, 6}, the seven axes of the library and of the later parts.
  - A tripods datum is used together with *line apartments*: for each line l = (i, r, s) (2.3(c)) an apartment a_l : ℝ → Y with a_l(1) = ray(i, r) and a_l(−1) = ray(i, s), which exists by the first clause of the datum. Tilts, high cuts and barriers are taken for these apartments. By 2.3(f)(iv), every notion of 2.3(d)–(e) is the same for any two families of line apartments.
  - For a frame G, h_G = (G, (1, 0)) is a horizontal normal; "below (h, c)" and the horizontal cuts mean those of h_G for every frame G, and by 2.3(f)(ii) one frame suffices.
  - The germ stage (2.5) takes an ultrafilter 𝒰 and a family of partitions as data. The radios of Layer 3 take 𝒰₀ = `Ultrafilter.of` of `Filter.atTop` on the index set 𝒥 of 2.5 and the standard partitions (2.5(b)) of the frame of the line apartment of (0, 0, 1). The tuner of a radio is given by a formula (3.6(a)). No definition makes a choice.
- **What does not occur.** No section of this roadmap uses a zero of a zeta function or the effective count of primes, the statement P(σ) of RankAndOrderOfVanishing §4.1 that PressureLawsAndTaggedPackets recalls in its Conventions: the gate step takes the prism statement, the premises of 4.8 and the pressure laws, nothing else. P and calibration enter the packet chain in Parts XI and XII through the class Destruction (PressureLawsAndTaggedPackets §2.11); a use of P without hypothesis there rests on PressureLawsAndTaggedPackets §5.8, which that roadmap proves, under the world and tag rules, from the pressure laws, harvest and rebates, through its §§2.13, 3.8, 5.2 and 5.4–5.7.
- **Words with other meanings.** A *station* (3.6(b)) is not a reel of PressureLawsAndTaggedPacketsPartIV, which that part also calls a station. A *step* of desks (3.6(c)) is not a step of a scene of PressureLawsAndTaggedPacketsPartII. The *layer structures* of 4.8 are not the layers of this README. The *cut* cut_n(c) of 2.3 is an operator on an algebra, not a cut of a cell in the sense of PressureLawsAndTaggedPackets §1.1, from which it is built.

## Layer 1: decks of a flow

The calculus of decks: classes of signals on contexts of desks, their independent products and sums, and the rank and entropy that the flow laws give them, with data processing, a Ruzsa inequality and the doubling defect. Nothing here uses Layers 2–4.

### 1.1 Decks

Let F be a flow (PressureLawsAndTaggedPackets §1.7): a context c is a finite family of desks indexed by I_c, with symbol set Ω_c identified with the product of the symbol sets of its desks, and c × c′ is the product context. Let A be a type.

**(a) Definitions.** A *variable* over A is a triple (c, s, f) of a context c, starts s : I_c → ℝ and a signal f : Ω_c → A. A variable (c, s, f) is a *reindexing* of (c′, s′, f′) when bijections α : I_c → I_c′ and β : Ω_c → Ω_c′ match the desks, the symbols coordinatewise, the starts (s = s′ ∘ α) and the signals (f = f′ ∘ β); the variable (c × c′, (s, s′), f ∘ pr₁) is related to (c, s, f) by *dropping* the factor c′, for every context c′ and starts s′. A *deck* over A is a class of the equivalence relation generated by these two relations (Mathlib `Quot`); mk(c, s, f) is the class of (c, s, f). For decks x = mk(c, s, f) and y = mk(c′, s′, g):
- push(x, k) = mk(c, s, k ∘ f) for k : A → B;
- retime(x, h) = mk(c, h ∘ s, f) for h : ℝ → ℝ;
- prod(x, y) = mk(c × c′, (s, s′), (f, g)), a deck over A × B;
- point(a) = mk(∅, ∅, the constant a), for the empty context;
- support(x) = the range of f.

Each is well defined, and support(x) is finite and nonempty.

**(b) Laws.** push is functorial: push(push(x, k), k′) = push(x, k′ ∘ k) and push(x, id) = x; push(x, the constant b) = point(b); push(x, k) = push(x, k′) when k = k′ on support(x). prod is commutative and associative up to push by the swap and the reassociation of pairs; prod(point a, y) = push(y, b ↦ (a, b)) and prod(x, point b) = push(x, a ↦ (a, b)); push(prod(x, y), pr₁) = x and push(prod(x, y), pr₂) = y; and push commutes with prod: prod(push(x, k), push(y, k′)) = push(prod(x, y), k × k′) for k : A → C and k′ : B → D, where (k × k′)(a, b) = (k(a), k′(b)). retime commutes with push and prod, retime(point a, h) = point(a), retime(x, id) = x and retime(retime(x, h), h′) = retime(x, h′ ∘ h). mk(c, s, the constant a) = point(a) for every context c and starts s. support(push(x, k)) = k(support x), support(prod(x, y)) = support x × support y, support(retime(x, h)) = support x and support(point a) = {a}.

**(c) Sums on abelian groups.** Let A, B be abelian groups. With 0 = point(0) and x + y = push(prod(x, y), (a, b) ↦ a + b), the decks over A form a commutative monoid, the *independent sum*. For a homomorphism φ : A → B, map(x, φ) = push(x, φ) is additive in x, with map(map(x, φ), ψ) = map(x, ψ ∘ φ), map(x, id) = x and map(x, 0) = 0. flip(x) = map(x, −id) satisfies flip(flip x) = x, flip(x + y) = flip x + flip y and map(flip x, φ) = flip(map(x, φ)) = map(x, −φ). Further prod(x, y) = map(x, inl) + map(y, inr), prod(x + x′, y + y′) = prod(x, y) + prod(x′, y′), map(prod(x, y), φ ⊕ ψ) = map(x, φ) + map(y, ψ) for φ ⊕ ψ : (a, b) ↦ φ(a) + ψ(b) (Mathlib `AddMonoidHom.coprod`), retime is additive, support(x + y) = support x + support y and support(0) = {0}.

Route. Well-definedness: each operation respects both generating relations; for prod, reindex by the identity on the other factor, or drop the same factor. Each law holds on representatives: by the swap and associativity bijections of product contexts, and by dropping a factor; the monoid laws follow from those of prod. Status: definitions and T1.

*Needs:* PressureLawsAndTaggedPackets §1.7; Mathlib `Quot`, `AddCommMonoid`, `AddMonoidHom.coprod`.

Locators: OAI26lib Flow/Deck.lean (Var, Var.Rel, Deck, mk, push, retime, prod, point, support, map, flip, mk_const, prod_push, prod_comm, prod_assoc, push_fst, prod_eq, add_prod, support_add) and Flow/Rank.lean (prod_coprod). A deck is the collection's own notion: the flow's counterpart of the law of a random variable, prod that of an independent pair and + that of an independent sum.

**Checks.**
- *The second generator is needed.* mk(c, s, the constant a) = point(a) for every context c, by dropping c from the empty context. Reindexing alone never relates contexts with different numbers of desks, so without dropping, point(a) and mk(c, s, the constant a) would be different decks, and push(prod(x, y), pr₁) = x would fail.
- *Independent copies do not cancel.* Over A = ℤ, let x be a deck with support {0, 1} (the identity signal of a desk with two symbols, coded 0 and 1). Then support(x + flip x) = {0, 1} + {0, −1} = {−1, 0, 1}, while support(0) = {0}: x + flip x ≠ 0, so the independent sum makes a commutative monoid, not a group.
- *prod is the independent square.* For x as above, support(prod(x, x)) = {0, 1}², with four elements, while the diagonal push(x, a ↦ (a, a)) has support {(0, 0), (1, 1)}, with two.

### 1.2 Rank, entropy, data processing and the Ruzsa inequality

Let F satisfy the flow laws (PressureLawsAndTaggedPackets §1.8).

**(a) Definitions.** For a deck x = mk(c, s, f) over A, v a place of F or none, and a test t on A, rank(x, v, t) = Q_c(v, s, t pulled back along f); it does not depend on the representative. ent(x) = rank(retime(x, 0), none, exact(1, id)), so that ent(mk(c, s, f)) = ent_c(f). FullAt(x, d): x = mk(c, the constant d, f) for some context c and injective f. StartsGE(x, d): x = mk(c, s, f) for some representative with every s_i ≥ d. Full(x): FullAt(retime(x, 0), 0). Additive tests and tests bounded by d are those of the Conventions.

**(b) Laws.** For decks x over A and y over B, v and tests t, u:
- rank(x, v, t) ≥ 0; rank(x, v, 0) = 0; t ≤ u gives rank(x, v, t) ≤ rank(x, v, u); rank(push(x, k), v, t) = rank(x, v, t pulled back along k); rank(point a, v, t) = 0; rank(retime(x, · + d), v, shift(t, d)) = rank(x, v, t); rank(prod(x, y), v, t ∘ pr₁ + u ∘ pr₂) = rank(x, v, t) + rank(y, v, u).
- If FullAt(x, d) and d ≤ r, then rank(x, v, exact(r, id)) = (r − d)·ent(x). If StartsGE(x, d), then rank(x, v, t) = 0 for t bounded by d, and rank(x, v, t) ≤ (r − d)·ent(x) for t bounded by r ≥ d.
- FullAt(x, d) gives StartsGE(x, d), Full(x) and FullAt(retime(x, h), h(d)); FullAt(x, d) and FullAt(y, d) give FullAt(prod(x, y), d); StartsGE(x, d) gives StartsGE(x, d′) for d′ ≤ d and StartsGE(map(x, φ), d); StartsGE(retime(x, the constant d), d) always holds.
- ent(x) ≥ 0; ent(x) ≤ log #support(x); ent(retime(x, h)) = ent(x); ent(point a) = 0; ent(push(x, k)) ≤ ent(x), with equality for k injective; ent(prod(x, y)) = ent(x) + ent(y); ent(z) ≤ ent(push(z, pr₁)) + ent(push(z, pr₂)) for z over A × B.

**(c) The triangular law and data processing.** Let A, B be abelian groups.
- For an additive test t on A, any test u on B, a deck x over A and z over A × B: rank(x, v, t) + rank(map(z, pr₂), v, u) ≤ rank(map(x, inl) + z, v, t ∘ pr₁ + u ∘ pr₂); and rank(x, v, t) ≤ rank(x + z′, v, t) for every deck z′ over A.
- *Data processing.* If x, y are decks over A with FullAt(y, d) and StartsGE(x, d), b is a deck over B, φ : A → B a homomorphism, w ≥ 0 and t an additive test on B bounded by d + w, then rank(b + map(y, φ) + map(x, φ), v, t) ≤ rank(b + map(y, φ), v, t) + w·(ent(y + x) − ent(y)).
- Hence, for x, y as in data processing, rank(x, v, t) ≤ rank(y, v, t) + w·(ent(y + x) − ent(y)) for every additive test t on A bounded by d + w; and if Full(y), then ent(b + map(y, φ) + map(x, φ)) ≤ ent(b + map(y, φ)) + ent(y + x) − ent(y) for all decks x over A and b over B.

**(d) Entropy of sums.** For decks x, z over A: ent(x) ≤ ent(x + z), ent(z) ≤ ent(x + z), ent(x + z) ≤ ent(x) + ent(z), ent(n·x) ≤ n·ent(x) for n ∈ ℕ, ent(flip x) = ent(x), ent(map(x, φ)) ≤ ent(x) with equality for φ injective, and ent(0) = 0. *Triangular law:* ent(x) + ent(map(z, pr₂)) ≤ ent(map(x, inl) + z) for x over A and z over A × B.

**(e) The Ruzsa inequality.** For decks x, z over A, b over B and a homomorphism φ : A → B:

    ent(x) + ent(map(z, φ) + b) ≤ ent(x + z) + ent(flip(map(x, φ)) + b).

Hence ent(x) + ent(z + w) ≤ ent(x + z) + ent(flip(x) + w) for decks x, z, w over A (φ = id, b = w), and ent(x) + ent(map(z, φ)) ≤ ent(x + z) + ent(map(x, φ)) (b = 0).

**(f) The defect and fusion.** The *defect* δ(x) = ent(x + x) − ent(x) satisfies 0 ≤ δ(x) ≤ ent(x), ent(x + flip x) ≤ ent(x) + 2δ(x) and δ(prod(x, y)) = δ(x) + δ(y). With Δ : A → A × A, Δ(a) = (a, −a): ent(prod(x, x) + map(x, Δ)) − ent(prod(x, x)) ≤ 3δ(x). *Fusion:* if FullAt(x, d), b is a deck over B, φ, ψ : A → B are homomorphisms, w ≥ 0 and t is an additive test on B bounded by d + w, then rank(b + (map(x, φ) + map(x, ψ)) + map(x, φ − ψ), v, t) ≤ rank(b + (map(x, φ) + map(x, ψ)), v, t) + 3w·δ(x).

**(g) The Ruzsa inequality for a joint deck.** For a deck x over A, a deck p over A × B and a homomorphism φ : A → B:

    ent(x) + ent(map(p, φ ⊕ id)) ≤ ent(x + map(p, pr₁)) + ent(map(p, pr₂) + flip(map(x, φ))),

where φ ⊕ id : (u, v) ↦ φ(u) + v. (e) is the case p = prod(z, b), since map(prod(z, b), φ ⊕ id) = map(z, φ) + b, map(prod(z, b), pr₁) = z and map(prod(z, b), pr₂) = b by (c) of 1.1. Here the two coordinates of p may depend on each other, as the two summands on one side of the manuscript's inequality for aligned entropies may.

Route.
- (a)–(b) on representatives, from the flow laws and their consequences (PressureLawsAndTaggedPacketsPartIV §1.1, clauses (a)–(d) and (f)). rank is well defined because Q is invariant under reindexing and, by the product law with the test 0 on the dropped factor, Q_(c×c′)(v, (s, s′), t ∘ f ∘ pr₁) = Q_c(v, s, t ∘ f) + Q_(c′)(v, s′, 0) = Q_c(v, s, t ∘ f). The laws used: Q ≥ 0; Q(s, t) = 0 when t ≤ reveals(s); Q(s, exact(r, f)) = Σ_i (r − s_i)·e(desk_i) for injective f and s ≤ r; invariance under a common shift of starts and depths; the growth bound Q(s, u) ≤ x·ent_c(f) for x ≥ 0 and u ≤ exact(D, f) with u shifted by −x below reveals(s), which at u = t ∘ f, D = r and x = r − d gives the StartsGE bound by (r − d)·ent(x); ent_c monotone under functions of the signal and additive on independent pairs; ent_c of a pair at most the sum; ent_c(f) ≤ log #range(f).
- (c) The triangular law of a flow for additive tests (PressureLawsAndTaggedPacketsPartIV §1.1(e)) and its case u = 0. Data processing: with the spectator b and the target y revealed, mask the mixed signal at depth d; the reveal law, the growth bound Q(t + shift(u, w)) ≤ Q(t + u) + w·ent for u below an exact read (PressureLawsAndTaggedPacketsPartIV §1.1(d)), and the equality case of the triangular law for a test bounded below the starts of the second block (PressureLawsAndTaggedPacketsPartIV §1.1(e)), which removes the source x once it starts w later, give the bound. The second bullet takes b = 0 and φ = id with rank(x, v, t) ≤ rank(x + y, v, t); the entropy form resets all starts to 0, where Full(y) gives FullAt at 0 and every deck has StartsGE at 0, and takes t = exact(1, id) with w = 1.
- (d) from (b)–(c): ent(x) ≤ ent(x + z) is (c) with exact(1, id) after resetting the starts; subadditivity is (b) for the pair (x, z) pushed along the sum; flip and injective maps by the equality case of (b); n·x by induction on n.
- (g), T1 given (b) and (d). Put z′ = map(p, (u, v) ↦ (u, φ(u) + v)), a deck over A × B with map(z′, pr₂) = map(p, φ ⊕ id). The triangular law (d) gives ent(x) + ent(map(p, φ ⊕ id)) ≤ ent(map(x, inl) + z′). The homomorphism σ(s, t) = (s, t − φ(s)) of A × B is bijective, so ent(map(·, σ)) = ent (b), and σ sends the joint value (X + U, φ(U) + V) of map(x, inl) + z′ to (X + U, V − φ(X)), because φ(X + U) = φ(X) + φ(U). So map(map(x, inl) + z′, σ) has coordinates x + map(p, pr₁) and map(p, pr₂) + flip(map(x, φ)), and subadditivity (b) for its two coordinates gives the claim.
- (e), T1 given (b) and (d): (g) with p = prod(z, b); the corollaries take φ = id and b = w, and b = 0.
- (f) δ ≥ 0 and δ ≤ ent by (d). ent(x + flip x): (e) with z = x and w = flip x gives ent(x) + ent(x + flip x) ≤ ent(x + x) + ent(flip x + flip x) = 2·ent(x + x). δ(prod(x, y)) by ent(prod) = sum and prod(x, y) + prod(x, y) = prod(x + x, y + y) (1.1(c)). The excess: the two coordinates of prod(x, x) + map(x, Δ) are x + x and x + flip x, so subadditivity bounds its entropy by (ent(x) + δ(x)) + (ent(x) + 2δ(x)), and ent(prod(x, x)) = 2·ent(x). Fusion: data processing with target prod(x, x) (FullAt at d by (b)) and source map(x, Δ) (StartsGE at d), through φ ⊕ ψ, which sends Δ to φ − ψ, then the excess bound.

*Needs:* 1.1; PressureLawsAndTaggedPackets §§1.6, 1.7 and 1.8; PressureLawsAndTaggedPacketsPartIV §1.1; Mathlib `Real.log`.

The comparisons of (c), (e) and (g) are with EntropyAndSourceCoding §1.4, on the entropy of products of independent labels in groups; no clause of 1.2 rests on it.

Locators: OAI26lib Flow/Rank.lean (rank, ent, FullAt, StartsGE, Full, rank_mk, ent_mk, rank_push, rank_shift, rank_prod, FullAt.rank_exact, StartsGE.rank_zero, StartsGE.rank_le, ent_le_log, ent_push_eq, ent_prod, ent_pair_le, rank_triangular, rank_le_add, dpi, dpi', Full.ent_dpi, ent_triangular, ent_shear, ruzsa_map, ruzsa, ent_change, defect, defect_nonneg, defect_le, ent_add_flip, defect_prod, antidiag, fusion_excess, FullAt.rank_fusion) and Flow/DPI.lean (Q_mask, Q_dpi). The manuscript's counterpart is its inequality for aligned entropies, stated with (A, B) independent of C (OAI26RHE 3.4.26.1, p. 214, Definition 3.92, p. 215, and the inequality after Example 3.93, p. 216), of which (g) is the deck form.

Comparison. (e) is Ruzsa's triangle inequality in entropy form with a homomorphism; for Shannon entropy the triangle inequality H(X − Z) ≤ H(X − Y) + H(Y − Z) − H(Y) for independent X, Y, Z is Tao10, Theorem 1.10, inequality (16), p. 5, proved in its Section 2. The deck entropy is a flow cost, not a Shannon entropy, so the Shannon statements do not apply to it: (e) and (g) follow the route written for the Shannon form in EntropyAndSourceCoding §1.4, the three facts it needs (the triangular law, invariance under a bijective relabelling, subadditivity) being supplied by the flow laws. Data processing, the library's name, is not an instance of the data processing inequalities for divergences or channels; its two rank forms, the excess and fusion are the collection's own, and its entropy form is the flow's counterpart of the submodularity H(B + Y + X) + H(Y) ≤ H(B + Y) + H(Y + X) of the entropy of sums of independent labels. The defect is the counterpart of the doubling H(X + X′) − H(X) of a law, X′ an independent copy of X. The Shannon forms, for labels with finitely many values in groups and with a homomorphism, are the first and second statements of EntropyAndSourceCoding §1.4.

*Status:* (a) definitions; (b)–(d) and (f) T2, their routes passing through the consequences of the flow laws; (e) and (g) T1 given (b) and (d).

**Checks.**
- *Point decks.* rank(point a, v, t) = 0, ent(point a) = 0 and δ(point a) = ent(point(2a)) − 0 = 0, consistent with 0 ≤ δ ≤ ent; and the excess of (f) at x = point(a) is ent(point(2a, 0)) − ent(point(a, a)) = 0.
- *(e) at x = 0.* The left side is ent(map(z, φ) + b) and the right side ent(z) + ent(b), and (d) gives ent(map(z, φ) + b) ≤ ent(map(z, φ)) + ent(b) ≤ ent(z) + ent(b): the inequality is consistent with subadditivity at the degenerate summand.
- *Two laws at the boundary.* For FullAt(x, d) and r = d, (b) gives rank(x, v, exact(d, id)) = (d − d)·ent(x) = 0, which is the value the StartsGE law gives for the test exact(d, id), bounded by d.
- *The independent sum is what δ measures.* For a deck x over ℤ/2 with ent(x) > 0, the diagonal sum push(x, a ↦ a + a) = point(0) has entropy 0, so a defect defined with it would be −ent(x) < 0, against 0 ≤ δ(x); with the independent sum, δ(x) ≥ 0 by (d).

### Examples

Point decks and the deck of a desk with two symbols (1.1); the defect of a point deck (1.2).

### Dependencies

1.1 needs PressureLawsAndTaggedPackets §1.7. 1.2 needs 1.1. 1.2 needs PressureLawsAndTaggedPackets §§1.6, 1.7 and 1.8 and PressureLawsAndTaggedPacketsPartIV §1.1.

## Layer 2: stages, watches and games

The algebraic setting of the gate calculus: actions of a scene on algebras over a commutative ring, normals and their cuts, lines and tilts of a tripods datum, stages with their ports and markers, watches, games with budgets, and the germ stage that models them. The calculus on one stage is not developed here; it belongs to PressureLawsAndTaggedPacketsPartVI.

### 2.3 Tripods, normals and stages

Let S be a scene (PressureLawsAndTaggedPackets §1.1) with space Y and point 0, and K a commutative ring; from (d) on, K is a field. For a frame G, M_G = ℝ ⊕ E_G is its momentum space, q₁ the horizontal coordinate and site_G(q) = (q₁, G(q₂)) ∈ ℝ × Y.

**(a) Tripods.** A tripods datum T on a set J of axes is that of ArithmeticTensorProductFormulaPartX §4.3: points ray(i, r) ∈ Y for i ∈ J and r ∈ {0, 1, 2}, such that (i) for i ∈ J and r ≠ s some apartment a : ℝ → Y has a(1) = ray(i, r) and a(−1) = ray(i, s); and (ii) for i ≠ j in J, r ≠ s and r′ ≠ s′ some frame G and nonzero x, y in its space have G(x) = ray(i, r), G(−x) = ray(i, s), G(y) = ray(j, r′) and G(−y) = ray(j, s′).

**(b) Normals and actions.** A *normal* is n = (G, v) with G a frame and v ∈ M_G nonzero; −n = (G, −v); site(n) = site_G(v). Normals n and m are *equivalent* if site(n) = site(m) and site(−n) = site(−m); *compatible* if n is equivalent to n′ and m to m′ with n′, m′ normals of one frame. h_G = (G, (1, 0)) and −h_G are the *horizontal* normals. An *action* p of S over K on a commutative K-algebra A is a family of K-linear maps e_(G,U) : A → A, for frames G and sets U ⊆ M_G, with the algebraic laws of the signal models of PressureLawsAndTaggedPackets §1.3 and no norm: e_(G,M_G) = id and e_(G,∅) = 0; the cut law for a cell and a cut of it; the intersection law e_(G,U) ∘ e_(G,V) = e_(G,U∩V) for cells; the unit law (e_(G,U)(1) is 1 or 0 as 0 ∈ U or not, for cells); the products law; and the one-sided tandem law. The normed signal models of PressureLawsAndTaggedPackets §1.3 are actions over ℂ_p, and the lifted projections e^W of PressureLawsAndTaggedPackets §1.4, which that section defines for cells, are an action over A_inf on W(A) when e^W_(G,U) is taken to be 0 for every set U that is not a cell: every law above involves only cells (∅, M_G, the halves of a cut and the sets cut in tandem are cells), so no law constrains e on other sets, and this convention is the one used below. For a normal n = (G, v) and c real, cut_n(c) = e_(G,{q : ⟨v, q⟩ < c}). An element x is *below* (n, c) if c ≠ 0 and cut_n(c)x = x, and *under the ceiling* (n, c) if it is below (n, d) for every d > c with d ≠ 0. Below (h, c) and the horizontal cuts cut_(±h)(c) are those of h_G for every frame G (Conventions).

**(c) Lines and tilts.** A *line* is l = (i, r, s) with i ∈ J and r ≠ s in {0, 1, 2}; −l = (i, s, r); lines l and m are *compatible* if l = ±m or their axes differ. Given line apartments (a_l) for T (Conventions), the *tilt* tilt_l(t), t ∈ ℝ, is the normal of the frame of a_l (with E = ℝ) with vector (t, 1).

**(d) Stages.** A *stage* over a field K consists of:
- a scene S with a tripods datum T and line apartments, a commutative K-algebra A and an action p of S over K on A;
- an index type I and a relation Tot(f, x) between families f : I → A and elements x ("x is the admissible sum of f") such that Tot(0, 0); Tot(f, x) and Tot(g, y) give Tot(f + g, x + y); Tot(f, x) and Tot(f, y) give x = y; and Tot(f, x) gives Tot(f·y, x·y) for every y and Tot(e_(G,U) ∘ f, e_(G,U)x) for every G and U;
- K-linear *slices* s_i, i ∈ I, with Tot((s_i x)_i, x) for every x; Tot(f, x) giving Tot((s_j(f_i))_i, s_j x) for every j; each s_i idempotent and commuting with e_(G,U) for every cell U; and each s_i *deciding* every c ≠ 0: either s_i x is below (h, c) for every x, or s_i x is below (−h, −c) for every x;
- K-linear *high cuts* high(l, t), for lines l and t ∈ ℝ, with Tot(f, x) giving Tot(high(l, t) ∘ f, high(l, t)x); high(l, t) commuting with every slice, with cut_n(c) for c ≠ 0 and every n compatible with tilt_l(t), and with high(m, u) for every m compatible with l; high(l, t)x + high(−l, −t)x = x; and high(l, t)x under the ceiling (tilt_l(t), 0).

**(e) Ports and markers.** Let R be a stage. A *port* is a set of elements containing 0 and closed under sums, negatives, admissible sums (Tot(f, x) with every f_i in it puts x in it), slices and horizontal cuts cut_(±h)(c), c ≠ 0. A port is *safe* for l if closed under every high(l, t); *All* if safe for every line; an *ideal* if closed under multiplication by A. The elements under the ceiling (n, c) form a port cap(n, c). Ge(r) = cap(−h, −r) and Le(r) = cap(h, r); x has *rate* r if x ∈ Ge(r) ∩ Le(r); slice i is *at rate* r if every s_i x has rate r; x is *positive* if x ∈ Ge(0). A *point* is (i, r) with r > 0 and slice i at rate r; x *lies on* a port P if s_i x ∈ P at every point (i, r). Mark(l, a) = cap(tilt_l(0), −a); Slope(l, a, x) holds if s_i x ∈ Mark(l, a·r) at every point (i, r); x is *rooted* if s_i x ∈ Mark(l, 0) for every line l and every slice i at rate 0. A *hue* is an All ideal port; the *trivial hue* is {0}.

**(f) Basic facts.** Let p be an action of S over K on A.
- (i) For c ≠ 0, cut_n(c) + cut_(−n)(−c) = id, and cut_n(c) is idempotent, so cut_n(c)x is below (n, c).
- (ii) Equivalent normals have equal cuts at every c ≠ 0.
- (iii) For normals n, m of one frame G and c, d ≠ 0, cut_n(c) and cut_m(d) commute, and cut_n(c) commutes with e_(G,U) for every cell U of M_G. Cuts of compatible normals at nonzero bounds commute. The horizontal normals are compatible with every normal, and cut_(±h)(c), c ≠ 0, commutes with e_(G,U) for every frame G and every cell U of M_G.
- (iv) For compatible lines l, m and all t, u, the tilts tilt_l(t) and tilt_m(u) are compatible; tilt_(−l)(t) is equivalent to −tilt_l(−t); for l = (i, r, s), site(tilt_l(t)) = (t, ray(i, r)) and site(−tilt_l(t)) = (−t, ray(i, s)). The tilts of l built from two line apartments of l are equivalent, so by (ii) every cut at a nonzero bound, and with it every notion of (d) and (e), is the same for both.

Route of (e) and (f), T1.
- (f)(i): the cut law applied to M_G and its cut by (v, c), allowed because c ≠ 0, with e_(G,M_G) = id; idempotence by the intersection law, the half-space {⟨v, ·⟩ < c} being a cell.
- (f)(ii): for n = (F, v) and m = (G, w) equivalent, U = {⟨v, ·⟩ < c} and V = {⟨w, ·⟩ < c} are cut in tandem (site(n) = site(m)), and so are their complements U′, V′ for −v, −w at −c (site(−n) = site(−m)); the one-sided tandem law gives e_V(e_U x) = e_U x and e_(V′)(e_(U′) x) = e_(U′) x; then e_V(e_(U′) x) = e_(V∩V′)(e_(U′) x) = 0 since V ∩ V′ = ∅, and the split x = e_U x + e_(U′) x of (i) gives e_V x = e_U x.
- (f)(iii): half-spaces with nonzero bounds are cells, and the intersection law gives e_U e_V = e_(U∩V) = e_V e_U; for compatible normals replace each by an equivalent normal of a common frame, by (ii). The horizontal normals of all frames are equivalent: site(h_G) = (1, G(0)) = (1, 0) and site(−h_G) = (−1, 0) for every G. So ±h is equivalent to a normal of the frame of any other normal.
- (f)(iv): sites from site_G(q) = (q₁, G(q₂)): tilt_l(t) has site (t, a_l(1)) = (t, ray(i, r)) and −tilt_l(t) has site (−t, a_l(−1)) = (−t, ray(i, s)), which also gives the independence of the apartment. tilt_(−l)(t) has site (t, ray(i, s)) = site(−tilt_l(−t)), and −tilt_(−l)(t) has site (−t, ray(i, r)) = site(tilt_l(−t)). For l = m both tilts are normals of one frame; for l = −m use the equivalence just shown; for lines on different axes i ≠ j, clause (ii) of the tripods datum gives a frame G and x, y with G(±x), G(±y) the rays of l and m, and the normals (G, (t, x)) and (G, (u, y)) of G are equivalent to tilt_l(t) and tilt_m(u).
- (e) cap(n, c) is a port: sums and negatives by K-linearity of the cuts; admissible sums because Tot(f, x) gives Tot(cut ∘ f, cut x) and the uniqueness of admissible sums; slices because they commute with the cell projection cut_n(d); horizontal cuts by (f)(iii).

*Needs:* PressureLawsAndTaggedPackets §§1.1 and 1.3; ArithmeticTensorProductFormulaPartX §4.3; Mathlib `InnerProductSpace`, `FiniteDimensional`.

Locators: OAI26lib Sharp/Tripods.lean (Tripods, on seven axes); Spectrum/Action.lean (Frame, IsCut, Tandem, Action); Sharp/Gate/Planes.lean (Normal, Normal.Same, Normal.horiz, Normal.cut, Below, Ceiling, Normal.Compatible, Normal.Horizontal, Line, Line.Compatible, Line.tilt, Normal.split, Normal.Same.cut_eq, Normal.comm, Normal.Compatible.comm, Normal.Horizontal.comm, Line.tilt_flip, Line.Compatible.tilt); Sharp/Gate/Stage.lean (Stage, Port, Safe, All, Ideal, under, cap); Sharp/Gate/Rates.lean (Le, Ge, Rate, At, Pos, Point, Port.On, Mark); Sharp/Gate/Boxes.lean (Slope, Rooted); Sharp/Gate/Track.lean (Hue, Hue.zero). The definitions are the collection's own; the manuscript's counterparts are its signals and actions on a label, frames of tripod lines with marker coordinates, and compact signals (OAI26RHE 3.6.3, p. 244, Definitions 3.113 and 3.114, p. 244, and Definition 3.115, p. 245). The library defines actions, normals and cuts over any commutative ring and asks a field of a stage, as here.

*Status:* definitions; (a) cited from ArithmeticTensorProductFormulaPartX §4.3; the claim of (e) and (f) T1.

**Checks.**
- *The point action.* Over any field K, A = K with e_(G,U) = id when 0 ∈ U and 0 otherwise is an action: in a cut of a cell containing 0 exactly one half contains 0, because the bound is nonzero; in the products law 0 = 0 + 0 ∈ U + V ⊆ W; a tandem cut contains 0 exactly when every constant is positive. There cut_n(c) is id for c > 0 and 0 for c < 0, so (f)(i) holds for c ≠ 0; at c = 0 both half-spaces miss 0 and cut_n(0) + cut_(−n)(0) = 0 ≠ id, which is why every cut is taken at a nonzero bound. A nonzero x is under the ceiling (n, c) exactly when c ≥ 0, so it has rate 0 and no other.
- *The sign of the tilt flip.* tilt_(−l)(t) is equivalent to −tilt_l(−t), not to −tilt_l(t): for t ≠ 0 the sites of tilt_(−l)(t) and −tilt_l(t) are (t, ray(i, s)) and (−t, ray(i, s)), which differ.
- *Mark is decreasing in its argument.* cap(n, c) ⊆ cap(n, c′) for c ≤ c′, so Mark(l, b) = cap(tilt_l(0), −b) ⊆ Mark(l, a) for a ≤ b: Slope(l, b, x) gives Slope(l, a, x), and the larger the slope, the stronger the condition.

### 2.4 Watches and games

Let K be a field and J a set of axes; the stages of the watches below carry tripods data on J, and their lines are the lines on J (2.3(c)).

**(a) Definitions.** A *watch* on a type Ω is a pair (R, e) of a stage R over K and a K-algebra map e : (Ω → K) → A_R such that every e(x) is positive and rooted. A *game* over K consists of a type Ω, a type of states, for each state s a set sees(s) of watches on Ω, and costed steps Step(s, t, c), c ∈ ℝ, such that Step(s, t, c) gives sees(t) ⊆ sees(s), Step(s, s, 0) holds, Step(s, t, b) and b ≤ c give Step(s, t, c), and Step(s, t, b) and Step(t, u, c) give Step(s, u, b + c). *Signals* are maps Ω → K and *scopes* are sets of watches on Ω. For a predicate Π on scopes, Win(c, Π) holds when from every state s some state t has Step(s, t, c) and Π(U) for every scope U ⊆ sees(t); Get(g, Π) = Win(e^(−g), Π). A signal is *integer of size* w if each of its values is the image in K of an integer z with abs(z) ≤ e^w. For a watch (R, e), Slope_e(l, a, x) is Slope(l, a, e(x)) in R.

**(b) Live games.** A game is *live* if for every g ≥ 1, every integer signal x of size g and every line l:
- (compact) Get(g, every watch of U has Slope_e(l, −e^(32g), x));
- (split) for every t ∈ ℝ, Get(g, there are signals u, v with u + v = x, both integer of size 32g, such that every watch of U has Slope_e(l, t + e^(−32g), u) and Slope_e(−l, −t + e^(−32g), v)).

**(c) Rules.** In every game:
- Win(c, Π) if c ≥ 0 and Π(U) holds for every scope U; Win(a, Π) gives Win(b, Π) for b ≥ a and Win(a, Π′) when Π implies Π′.
- If Win(a, Π), a + b ≤ c and, for every U with Π(U), Win(b, V ⊆ U ⇒ Π′(V)), then Win(c, Π′). Win(a, Π) and Win(b, Π′) give Win(a + b, Π ∧ Π′); a finite family with Win(c_i, Π_i) gives Win(Σ c_i, all Π_i).
- If Get(a, Π), c + 1 ≤ a and, for every U with Π(U), Get(c + 1, V ⊆ U ⇒ Π′(V)), then Get(c, Π′). Get(a, Π) and Get(b, Π′) with c + 1 ≤ a and c + 1 ≤ b give Get(c, Π ∧ Π′). n tasks each with Get(a) give Get(b) of all of them when n ≤ e^(a−b). If Σ_i e^(−c_i) ≤ 1 over a finite family and Get(a + c_i, Π_i) for each i, then Get(a, all Π_i).

Route, T1. Chain the witnesses: from s play to t, then from t to t′; costs add by the step laws, and every scope inside sees(t′) lies inside sees(t), so the first predicate still holds there. The inequalities: e^(−(c+1)) + e^(−(c+1)) = (2/e)·e^(−c) ≤ e^(−c) since 2 ≤ e; n·e^(−a) ≤ e^(−b) exactly when n ≤ e^(a−b); Σ_i e^(−a−c_i) = e^(−a)·Σ_i e^(−c_i) ≤ e^(−a). The empty family is Win(0, ⊤) by the first rule.

*Needs:* 2.3; Mathlib `Real.exp`.

Locators: OAI26lib Sharp/Gate/Game.lean (Watch, Game, Win, Get, Win.pure, Win.weaken, Win.map, Win.bind, Win.both, Win.batch, Get.bind, Get.both, Get.batch, Get.fraction, Integer, Watch.Slope, Live). The collection's own; the manuscript's counterpart is its actions with budgets, and its compactification and splitting at a slope with bounds polynomial in the inverse of the budget, here e^(32g) at budget e^(−g) (OAI26RHE 3.6.3, pp. 244–245).

*Status:* (a), (b) definitions; (c) T1.

**Checks.**
- *The unit in the pair rule.* At c = 0 two purchases at budget e^(−1) cost 2/e ≈ 0.7358 ≤ 1 = e^0. Without the shift by 1, two purchases at e^(−c) cost 2e^(−c) > e^(−c), so Get(c, Π) and Get(c, Π′) do not give Get(c, Π ∧ Π′) by these rules.
- *The batch rule is sharp in n.* Three tasks at Get(2) give Get(0.9): 3 ≤ e^(1.1) ≈ 3.0042, and indeed 3e^(−2) ≈ 0.4060 ≤ e^(−0.9) ≈ 0.4066; they do not give Get(1), as 3 > e.
- *Sizes.* An integer signal of size 0 takes values among the images of −1, 0 and 1. At g = 1 the compact clause asks Slope_e(l, −e^(32), x), with e^(32) ≈ 7.9·10^13, at budget e^(−1) ≈ 0.3679.

### 2.5 The germ stage

Let p be an action of a scene S over a field K on a commutative K-algebra A, and T a tripods datum on J with line apartments.

**(a) Index set, ultrafilter and germs.** 𝒥 is the set of pairs (t, ε) of a finite set t of nonzero reals and a real ε > 0, ordered by inclusion in t and reversely in ε. 𝒥 is nonempty and directed, so its filter of large elements (Mathlib `Filter.atTop`) is proper. Let 𝒰 be an ultrafilter on 𝒥 finer than `Filter.atTop` (for instance Mathlib `Ultrafilter.of` of it, finer by `Ultrafilter.of_le`). A* is the ring of germs along 𝒰 of maps 𝒥 → A (Mathlib `Filter.Germ`), a commutative ring and a K-algebra by Tau Ceti's pointwise structure `Filter.Germ.algebra`, whose algebra map sends k ∈ K to the constant germ of its image in A; a property of a germ holds when it holds at 𝒰-most indices (Mathlib `Filter.Germ.LiftPred`). *Choice lemma:* if F_i, i ∈ 𝒥, are nonempty sets with properties p_i, and for every family x ∈ Π_i F_i the property p_i(x_i) holds at 𝒰-most indices, then at 𝒰-most indices p_i holds on all of F_i.

**(b) Pieces and partitions.** A *piece* is a K-linear idempotent of A that commutes with every e_(G,U), U a cell, and maps into itself every additive subgroup of A that the e_(G,U), U a cell, preserve. A *partition* for a finite set t of nonzero reals is a finite nonempty family of pieces with sum the identity, each deciding every c ∈ t: all its values are below (h, c), or all are below (−h, −c). For every frame G and t, the *standard partition* of G consists of the composites Π_(c∈t) cut_(σ(c)h_G)(σ(c)c), one for each σ : t → {±1}; it is a partition. Every t has a partition.

**(c) The germ stage.** For a family row of partitions row(t), one for each finite t, the *germ stage* of (p, T, 𝒰, row) has:
- the algebra A*, with e_(G,U) applied at each index;
- the index type I of families j choosing a piece j(i) of row(t_i) at each index i = (t_i, ε_i);
- Tot(f, x) if some maps g_i : row(t_i) → A, i ∈ 𝒥, have f_j = the germ of (g_i(j(i)))_i for every j and x = the germ of (Σ_k g_i(k))_i, an internally finite sum;
- s_j the germ of the pieces j(i);
- high(l, t) the germ of cut_(tilt_l(t))(±ε_i), with the sign + if the first ray of l is smaller than its second ray and − otherwise.

It is a stage over K (2.3(d)). The constant germs A → A* are injective and commute with every e_(G,U). For an additive subgroup V of A preserved by every e_(G,U) with U a cell, the germs lying 𝒰-most in V form a port of the germ stage that is All, and an ideal if V is.

Route, T1.
- (a): 𝒥 is directed, (t, ε) and (t′, ε′) lying below (t ∪ t′, min(ε, ε′)), and nonempty, so `Filter.atTop` is proper. Choice lemma: choose for x_i a counterexample to p_i on F_i wherever one exists and any element otherwise; the hypothesis at this x gives the claim.
- (b): the composites are idempotent and commute with each other and with every cell projection by 2.3(f)(i) and (iii), map each stable subgroup into itself because each factor is a cell projection, and sum to Π_(c∈t) (cut_h(c) + cut_(−h)(−c)) = id by 2.3(f)(i); the composite with factor cut_h(c) has values below (h, c), the one with cut_(−h)(−c) values below (−h, −c). For t = ∅ the partition is the identity alone.
- (c): each law of 2.3(d) holds at each index or at 𝒰-most indices. Admissible sums are unique by the choice lemma: two families g, g′ with the same germs f_j agree on all of row(t_i) at 𝒰-most indices. To decide c ≠ 0: at 𝒰-most indices c ∈ t_i, so the piece j(i) decides c there, and Mathlib `Ultrafilter.eventually_or` picks the side. High cuts commute with the cuts of compatible normals and with the high cuts of compatible lines because cuts of compatible normals at nonzero bounds commute (2.3(f)(iii)) and the tilts of compatible lines are compatible normals (2.3(f)(iv)). high(l, t) + high(−l, −t) = id because the offsets of l and −l are opposite and tilt_(−l)(−t) is equivalent to −tilt_l(t), so at each index the sum is cut_n(ε) + cut_(−n)(−ε) = id with n = tilt_l(t) (2.3(f)(i), (ii)). The ceiling of a high cut: for every d > 0 the offsets are at most d at 𝒰-most indices, and for a nonzero offset e ≤ d the intersection law gives cut_n(d) ∘ cut_n(e) = cut_n(e). The port of V: 0, sums, negatives and products at each index; admissible sums by the choice lemma; slices because pieces map V into itself; horizontal and high cuts because their half-spaces, with nonzero bounds, are cells. Constant germs are injective because 𝒰 is proper (Mathlib `Filter.Germ.const_inj`).

*Needs:* 2.3; Tau Ceti `Filter.Germ.algebra`; Mathlib `Filter.Germ`, `Filter.Germ.LiftPred`, `Filter.Germ.const_inj`, `Filter.atTop`, `Ultrafilter.of`, `Ultrafilter.of_le`, `Ultrafilter.eventually_or`.

Locators: OAI26lib Sharp/Gate/Microscope.lean (Index, ultra, all, Big, Total, total_unique, action, Piece, Partition, parts, row, offset, angular, lens, embed, embed_inj, embed_e, Stable.port, port_all, ideal). Germs along an ultrafilter form the algebraic ultrapower; transfer is used here for equations, for one disjunction and, in the choice lemma, for a universal quantifier over an internal family, and no saturation is used. The manuscript tests in a nonprincipal ultrapower along N → ∞ with micros of width 1/N in [−N, N] (OAI26RHE 3.6.3, p. 245); the library's index set carries finite sets of cut points and offsets ε → 0. For comparison only: first-order ultraproducts are the subject of SaturationAndQuantifierElimination §0.4, which states Keisler's saturation theorem for them and takes Łoś's theorem from Mathlib, and the metric ultraproducts of normed rings of MetricUltraproductsOfNormedRings take bounded families modulo null ones, whereas A* carries no norm and takes all families.

*Status:* T1.

**Checks.**
- *Partitions.* For t = ∅ the standard partition is the identity alone; for t = {c} it is cut_h(c), cut_(−h)(−c), with sum id by 2.3(f)(i); in general it has 2^#t pieces. In the point action with t = {1, 2} the four pieces are id, 0, 0 and 0 (only the pattern with both cuts below contains 0): pieces may vanish, and only their sum and the deciding matter.
- *Opposite offsets.* If l and −l had offsets of the same sign ε, the sum at an index would be cut_n(ε) + cut_(−n)(ε), which in the point action is id + id = 2·id: both half-spaces contain 0. With opposite offsets it is id.
- *Finer than the filter of large indices.* A principal ultrafilter at an index i₀ = (t₀, ε₀) is not finer than `Filter.atTop`: for c ∉ t₀ the set of indices above (t₀ ∪ {c}, ε₀) misses i₀. With it, the germ stage would be A with the pieces of row(t₀), which need not decide c.

### Examples

The point action and its rates (2.3); the purchase of three tasks at budget e^(−2) (2.4); the standard partition of {1, 2} in the point action (2.5).

### Dependencies

2.3 needs PressureLawsAndTaggedPackets §§1.1 and 1.3 and ArithmeticTensorProductFormulaPartX §4.3. 2.4 needs 2.3. 2.5 needs 2.3.

## Layer 3: radios, stations, steps, barriers and consoles on desks

The realisation of the gate calculus on the desks of a setup. Fix a number field K Galois over ℚ, a number field F, a scene S with a tripods datum T on the seven axes with line apartments, and a setup P over (F, S) (PressureLawsAndTaggedPackets §1.9). Some routes below take lemmas of the calculus on one stage, which this roadmap does not state: those routes are outlines (T2), and each such lemma is named with the library file that proves it.

### 3.6 Radios, stations and steps

**(a) Radios.** A *radio* at a prime p on a finite type α is a pair (T, w) with w a forward world at p on α (PressureLawsAndTaggedPackets §1.5). Its ring is Q = K ⊗_ℤ W(A_w), with the action id ⊗ e^W_(G,U), base change of the lifted projections of PressureLawsAndTaggedPackets §1.4, with e^W_(G,U) = 0 for a set U that is not a cell (2.3(b)). Its stage R is the germ stage (2.5) of that action with T, the ultrafilter 𝒰₀ and the standard partitions of the Conventions. The map W(A_w) ⊗_ℤ O_K → Q, b ⊗ c ↦ c ⊗ b, followed by the constant germs, is the *embedding* ε. The *tuner* is tune(x) = Σ_(a∈α) x(a)·ε(signal(δ_a)) for x : α → K, with δ_a : α → O_K the indicator of a and signal that of PressureLawsAndTaggedPackets §1.4. For a hue η of R, the *still* functions are the x : α → K with tune(x) lying on η; a, b ∈ α are *blind* if every still function takes the same value at a and b; f : α → β is *frozen* if f(a) = f(b) for all blind a, b.

Claims:
- (i) id ⊗ e^W is an action of S over K on Q (2.3(b)), so R is a stage over K.
- (ii) The map W(A_w) ⊗_ℤ O_K → Q is injective, and ε commutes with the projections: e_(G,U)(ε(y)) = ε((e^W_(G,U) ⊗ id)(y)).
- (iii) tune is a K-algebra map with tune(x) = ε(signal x) for every x : α → O_K, and it is the only K-algebra map with this property.
- (iv) Every tune(x) is positive.
- (v) For every hue η of R, the still functions of η form a K-subalgebra of the K-valued maps on α.
- (vi) A map x : α → K is frozen for η if and only if it is still.
- (vii) For the trivial hue, a map f : α → β is frozen if and only if w vanishes on f: proj_(G,U)(g ∘ f) = 0 for every frame G, every positive cell U and every g : β → A_inf.

**(b) Stations.** A *station* of a desk x on α at a finite place v of F is a finite type Σ with a forward world w at p_v on Σ, a map sym : Σ → α and Carries(x_v, id; w, sym); its radio is (T, w). For g : Σ → Ω the station is *safe along* g if tune(f ∘ g) is rooted for every f : Ω → K; then watch(s, g) = (R, f ↦ tune(f ∘ g)) is a watch on Ω. Claims: a station (w, sym) of y and Carries(x, id; y, prev) give the station (w, prev ∘ sym) of x; under Probing (PressureLawsAndTaggedPackets §2.2) each desk has its *home station* (x_v, id); and watch(s, g) is a watch on Ω when s is safe along g.

**(c) Steps.** For desks x on α, y on β and prev : β → α, Step(x, y, prev, c) holds when Dom(y, prev; x, id); Carries(x, id; y, prev); liquid_y(t ∘ prev) ≤ liquid_x(t) for every ticket t; e_x − e_y ≤ c; and for every station s of y and every hue η of its radio, if prev ∘ sym is frozen then sym is frozen. Claims: Step(x, y, prev, a) and Step(y, z, f, b) give Step(x, z, prev ∘ f, a + b); Step(x, x, id, 0) holds; Step(x, y, prev, a) and a ≤ b give Step(x, y, prev, b); and under Probing (PressureLawsAndTaggedPackets §2.2), Step(x, y, prev, c) gives Upgrade(x, y, prev, c) (PressureLawsAndTaggedPackets §2.9).

Route.
- (a)(i): each law of 2.3(b) for id ⊗ e^W follows from the same law for e^W, which PressureLawsAndTaggedPackets §1.4 gives over A_inf, because an element of Q fixed by id ⊗ e_U is a sum of tensors k ⊗ e_U(b) (apply id ⊗ e_U to any expression and use idempotence), and products and tandem images of such sums are computed termwise.
- (a)(ii): O_K is a free ℤ-module of rank n_K (Mathlib `NumberField.RingOfIntegers.basis`), so M = W(A_w) ⊗_ℤ O_K ≅ W(A_w)^(n_K) has no ℤ-torsion, W(A_w) being a ring of maps ℤ → A_w with A_w a ℂ_p-algebra. K is the localisation of O_K at the nonzero integers (Mathlib `IsIntegralClosure.isLocalization`, O_K being the integral closure of ℤ in K), so K ⊗_ℤ W(A_w) ≅ K ⊗_(O_K) M is the base change of M to that localisation, and the map M → Q is the localisation of the module M at the nonzero integers (Mathlib `isLocalizedModule_iff_isBaseChange`). Its kernel is the set of elements killed by some nonzero integer (Mathlib `IsLocalizedModule.eq_zero_iff`), the ℤ-torsion of M, which is 0. The projections commute with ε on pure tensors, and the constant germs commute with every e_(G,U) (2.5(c)). The library's route evaluates at the ghost components and at the conjugates of an embedding K → ℂ_p.
- (a)(iii): tune is K-linear by its formula; multiplicative because δ_a δ_b is δ_a or 0 as a = b or not, and ε ∘ signal is a ring map; tune(1) = ε(signal(Σ_a δ_a)) = 1. For x : α → O_K, x = Σ_a x(a)·δ_a, and the signal of a constant c ∈ O_K maps to c under ε, signal being a ring map. Uniqueness: the δ_a span α → K over K.
- (a)(iv): for d > 0, cut_h(−d) is the projection to the cell {q₁ < −d}, which vanishes on every ε(signal δ_a) because w is forward (PressureLawsAndTaggedPackets §1.5) and ε commutes with projections; by 2.3(f)(i), cut_(−h)(d) fixes ε(signal δ_a), which is therefore below (−h, d) for every d > 0. The cuts are K-linear, so every tune(x) = Σ_a x(a)·ε(signal δ_a) is below (−h, d) for every d > 0, that is, in Ge(0).
- (a)(v), outline: sums and K-multiples of still functions are still, tune being K-linear and η a port that is an ideal. tune(1) = 1 lies on η: at a point (i, r), r > 0, the slice s_i(1) lies in Le(0), because cut_h(d)(1) = 1 for d > 0 by the unit law and slices commute with the cuts, and in Ge(r), being at rate r; so cut_h(r/2) and cut_(−h)(−r/2) both fix it, and their composite is the projection to {q₁ < r/2} ∩ {q₁ > r/2} = ∅, which is 0. Products: tune is multiplicative with positive values ((iii), (iv)), and on a stage the product of two positive elements lying on a hue lies on it, by expanding the product over the slices of both factors, a lemma of the calculus on one stage (OAI26lib Sharp/Test/Frozen.lean, Stage.Hue.closed, through Sharp/Gate/Form.lean).
- (a)(vi), T1 given (v): a still function is frozen by the definition of blind pairs. Conversely, if x is frozen, any a, b with x(a) ≠ x(b) are not blind, so some still function separates them, and finite interpolation (PressureLawsAndTaggedPacketsPartXI §1.2, clause (d)(ii)), applied to the K-subalgebra (v) of the maps on the finite set α, puts x among the still functions.
- (a)(vii), outline. *Coding:* an injection enc of the finite set f(α) into O_K, extended by 0, has f frozen exactly when enc ∘ f is, and every map out of β agrees on f(α) with a map out of O_K composed with enc; so both sides of (vii) hold for f exactly when they hold for enc ∘ f, and it suffices to take f : α → O_K. Frozenness is unchanged by the injection O_K → K, so f is frozen if and only if tune(f) = ε(signal f) lies on {0} ((vi), (iii)). The port {0} is mapped into itself by the cell projections, and an element y lies on such a port if and only if the port contains e_(G,U)(y) for every frame G and every positive cell U, a lemma of the calculus on one stage (OAI26lib Sharp/Test/Slots.lean, Port.Stable.on_iff). By (ii), e_(G,U)(ε(signal f)) = 0 exactly when the coordinates of f in an integral basis of O_K, maps α → ℤ, have proj_(G,U) = 0 (OAI26lib Sharp/Test/Tuner.lean, ehear_zero). If w vanishes on f, they do. Conversely, two distinct values of f differ in some coordinate, which separates them and has zero projections to every positive cell of every frame; w is forward, so the separation lemma (PressureLawsAndTaggedPacketsPartXI §1.2, clause (d)(iii)) says that w vanishes on f.
- (b): Carries at every finite place (PressureLawsAndTaggedPackets §1.9) composes with maps (Carries(y_v, id; w, sym) gives Carries(y_v, prev; w, prev ∘ sym), applying the definition to l ∘ prev) and is transitive (PressureLawsAndTaggedPackets §1.5). Under Probing each desk's world x_v is forward, each desk being Sound at its own world (PressureLawsAndTaggedPackets §2.2), and Carries is reflexive. f ↦ tune(f ∘ g) is a K-algebra map, its values are positive by (a)(iv) and rooted by safety.
- (c): Dom composes: Dom(z, f; y, id) applied to the maps h ∘ (prev × id) gives Dom(z, prev ∘ f; y, prev), and two Dom inequalities chain; Carries composes as in (b); liquid_z(t ∘ prev ∘ f) ≤ liquid_y(t ∘ prev) ≤ liquid_x(t); e_x − e_z = (e_x − e_y) + (e_y − e_z) ≤ a + b. The frozen clause of the composite: at a station s of z, if prev ∘ f ∘ sym is frozen, the clause of the first step at the station (w, f ∘ sym) of y, which has the same radio, makes f ∘ sym frozen, and then the clause of the second step makes sym frozen. Step(x, x, id, 0): every clause is reflexive. The upgrade, T1 given (a)(vii) and (b): the first four clauses of a step are those of Upgrade (PressureLawsAndTaggedPackets §2.9). For its last clause let z be a desk on γ with Carries(y, id; z, f) and Vanish_z(prev ∘ f). At a finite place v, the home station (z_v, id) of z, continued along Carries(y, id; z, f) by (b), is a station of y with map f and radio (T, z_v); for the trivial hue of that radio, prev ∘ f is frozen by (a)(vii), z_v vanishing on prev ∘ f; the last clause of the step makes f frozen; and (a)(vii) again says that z_v vanishes on f. At every v, this is Vanish_z(f).

*Needs:* 2.3, 2.4 and 2.5; PressureLawsAndTaggedPackets §§1.4, 1.5, 1.7, 1.9, 2.2 and 2.9; PressureLawsAndTaggedPacketsPartXI §1.2; Mathlib `TensorProduct`, `NumberField.RingOfIntegers.basis`, `IsIntegralClosure.isLocalization`, `isLocalizedModule_iff_isBaseChange`, `IsLocalizedModule.eq_zero_iff`, `IsGalois`, `Subalgebra`.

Locators: OAI26lib Sharp/Test/Radio.lean (Radio, spectrum, inc, inc_inj, spectrum_inc), Sharp/Test/Widen.lean (Widen.action), Sharp/Test/Tuner.lean (R, embed, embed_inj, embed_e, has_tuner, tune, hear, tune_rec, hear_pos, tune_pos, ehear_zero), Sharp/Test/Frozen.lean (Stage.Hue.closed, still, Blind, Frozen, frozen_tune, frozen_oa, codec, frozen_vanish_int, frozen_vanish), Sharp/Test/Slots.lean (Port.Stable.on_iff), DeskTheory/Vanish.lean (Proof.mem_of_sep, World.vanish_of_sep), Sharp/Test/Station.lean (Station, Station.post, Station.home, Step, Step.refl, Step.mono, Step.trans, Step.upgrade), Sharp/Test/Console.lean (Station.Safe, Station.watch). The collection's own.

*Status:* definitions; (a) T2: the routes of (i)–(iv) are complete, that of (vi) is complete given (v), and those of (v) and (vii) are outlines whose lemmas of the calculus on one stage are the library's at the files named; (b) and (c) T1, the upgrade of (c) given (a)(vii).

**Checks.**
- *Torsion-freeness is what (ii) uses.* With ℤ/2 in place of W(A_w), (ℤ/2) ⊗_ℤ O_K ≅ (ℤ/2)^(n_K) is nonzero while K ⊗_ℤ ℤ/2 = 0, so the map is not injective; W(A_w) has no ℤ-torsion because A_w is an algebra over ℂ_p, a field of characteristic 0.
- *The tuner on constants.* For x the constant c ∈ K, tune(x) = c·ε(signal(Σ_a δ_a)) = c·1, the image of c in A_R, as a K-algebra map must give.
- *Costs of steps.* Step(x, y, prev, c) forces c ≥ e_x − e_y, and Step(x, x, id, c) holds for every c ≥ 0; a step of negative cost needs e_y > e_x.
- *Frozen maps grow with the hue.* For hues η ⊆ η′, a function still for η is still for η′, so every pair blind for η′ is blind for η, and a map frozen for η is frozen for η′, not the reverse way round. The trivial hue {0}, contained in every hue, has the fewest frozen maps, and (a)(vii) identifies them with the maps on which w vanishes.

### 3.7 Barriers, cabins and consoles

**(a) Barriers and debits.** For f : α → β, Barrier(x, l, t, f) holds when at every finite place v, for every horizontally bounded cell U of the frame of a_l on which ⟨(t, 1), q⟩ ≥ b for some b > 0, and every g : β → A_inf, proj_U(g ∘ f) = 0 in the world x_v: the vanishing condition of the first clause of Angular (PressureLawsAndTaggedPackets §2.4) for the normal tilt_l(t), which we call the *wall* of tilt_l(t), such cells U lying *beyond* it. fee(t) = (1 + t/√(t² + 1))/2, the flank fee flankFee((t, 1)) of tilt_l(t) (PressureLawsAndTaggedPackets §2.4). Debit(x, y, prev, c) is the conjunction of the first four clauses of Step(x, y, prev, c). Pad(r) is the set of integers in [−⌊r⌋, ⌊r⌋]. Claims: under Angular (PressureLawsAndTaggedPackets §2.4), for β finite and f : α → β, some desk y has Debit(x, y, id, fee(t)·log #β) and Barrier(y, l, t, f). *A barrier gives slopes:* if β is finite, f : α → β and Barrier(x, l, t, f), then for every station s of x at a finite place, every g : β → K and every slice i at a rate r of the stage of its radio, s_i(tune(g ∘ f ∘ sym)) lies in Mark(l, t·r); in particular Slope(l, t, tune(g ∘ f ∘ sym)) holds.

**(b) Moves.** Let g ≥ 1 and l a line.
- (compact, under Angular) For f : α → Pad(e^g) some desk y has Step(x, y, id, e^(−g)) and Barrier(y, l, −e^(32g), f).
- (split, under Angular and Grading, PressureLawsAndTaggedPackets §2.3) For f : α → Pad(e^g) and t ∈ ℝ some desk y on Pad(e^(8g)) × α has Step(x, y, pr₂, e^(−g)), Barrier(y, l, t + e^(−32g), pr₁) and Barrier(y, −l, −t + e^(−32g), d), where d(u, a) = f(a) − u, a map into Pad(e^g + e^(8g)).
- (ground, under Angular) For every c > 0 some desk y has Step(x, y, id, c), and every station of y is safe along its own map sym.

**(c) Cabins and the machine game.** *Cabins* on (Ω, α) are an injective seat : α × ℕ → Ω; room(a) = seat({a} × ℕ). Cabins r′ on (Ω, β) *restrict* cabins r on (Ω, α) along f : β → α if room′(b) ⊆ room(f(b)) for every b. The *machine game* on Ω has as states the triples (β, y, r) of a finite type β, a desk y on β and cabins r on (Ω, β); the state sees the watches watch(s, g) with s a station of y, s safe along g, and g(a) ∈ room(sym(a)) for every a; Step((β, y, r), (β′, y′, r′), c) holds if for some prev : β′ → β the cabins r′ restrict r along prev and Step(y, y′, prev, c). Claim: it is a game (2.4(a)).

**(d) Consoles.** A *console* of a desk x on α is a live game G over K with a map base : Ω_G → α having a right inverse, such that for a < b and every task with Win(a, task) there are a desk y on a finite β, a map r : β → Ω_G and a scope U with Step(x, y, base ∘ r, b), task(U), and, for every station s of y, s safe along r ∘ sym with watch(s, r ∘ sym) ∈ U. *Games(K, T, P)* holds when every desk of P has a console. Claim (one play): for a console, a finite set N, c > 0 and Win(0.9c, task_n) for each n ∈ N, there are y, r and U with Step(x, y, base ∘ r, #N·c) and task_n(U) for every n ∈ N; when N is nonempty, moreover every station s of y is safe along r ∘ sym with watch(s, r ∘ sym) ∈ U.

**(e) ConsoleSupply, a named statement.** For every number field F, scene S, tripods datum T on the seven axes with line apartments, setup P over (F, S) with Angular and Grading (PressureLawsAndTaggedPackets §§2.3 and 2.4), and number field K Galois over ℚ: Games(K, T, P).

Route.
- (a): Angular's flank clause for the normal tilt_l(t) gives y with Dom(y, id; x, id), Carries(x, id; y, id), liquid_y ≤ liquid_x, e_x − e_y ≤ flankFee((t, 1))·rangeLog f and the wall; flankFee((t, 1)) = (1 + t/‖(t, 1)‖)/2 = fee(t), and rangeLog f ≤ log #β.
- (a), a barrier gives slopes, outline. The wall passes to the world w of the station along its carry Carries(x_v, id; w, sym) (PressureLawsAndTaggedPackets §1.5, applied to the maps h ∘ f): proj_U(h ∘ f ∘ sym) = 0 in w on every horizontally bounded cell U beyond the wall of tilt_l(t), for every h : β → A_inf. Writing g as a combination of the indicators δ_b, b ∈ β, tune(g ∘ f ∘ sym) is a K-combination of ε(signal(δ_b ∘ f ∘ sym)), each killed by the projection to every such U (3.6(a)(ii)); so is the K-combination, and so is each of its slices, slices commuting with the projections to cells (2.3(d)). A slice at rate r is fixed by the projection to the horizontal strip V = {abs(q₁) < abs(r) + 1}, being in Le(r) and Ge(r); for b > 0 the set {⟨(t, 1), q⟩ > b} ∩ V of the frame of a_l is a horizontally bounded cell beyond the wall, so cut_(−tilt_l(t))(−b) kills the slice, and by 2.3(f)(i) cut_(tilt_l(t))(b) fixes it: the slice is under the ceiling (tilt_l(t), 0) (OAI26lib Sharp/Realize/Barrier.lean, Stage.wall_slice). An element at rate r under that ceiling lies in Mark(l, t·r), a lemma of the calculus on one stage (OAI26lib Sharp/Gate/Rates.lean, Rate.untilt). The slope is the case of the points, r > 0.
- (b) compact: (a) at t = −e^(32g) gives a debit along the identity, which is a step because its frozen clause, with prev = id, is trivial. The cost: for T > 0, fee(−T) = (√(T² + 1) − T)/(2√(T² + 1)) = 1/(2√(T² + 1)(√(T² + 1) + T)) ≤ 1/T; #Pad(e^g) = 2⌊e^g⌋ + 1 ≤ 3e^g, so log #Pad(e^g) ≤ g + log 3 ≤ g + 2; hence fee(−e^(32g))·log #Pad(e^g) ≤ e^(−32g)(g + 2) ≤ e^(−g), since g + 2 ≤ 3g ≤ e^(31g) for g ≥ 1.
- (b) split, outline. Put δ = e^(−32g) and price(r) = log #Pad(r) = log(2⌊r⌋ + 1) for r ≥ 0. Grading (PressureLawsAndTaggedPackets §2.3) gives a desk on Pad(e^(8g)) with e = price(e^(8g)), and its merge clause merges it with x into a desk p on Pad(e^(8g)) × α with Debit(x, p, pr₂, −price(e^(8g))): the entropy grows by price(e^(8g)). Then (a) twice: a debit along the identity to q with Barrier(q, l, t + δ, pr₁), at cost fee(t + δ)·price(e^(8g)), and one to y with Barrier(y, −l, −t + δ, d), at cost fee(−t + δ)·price(e^g + e^(8g)); the first barrier passes to y along the carry of the second debit (PressureLawsAndTaggedPackets §1.5). Debits compose with costs added, as the first four clauses of steps do in 3.6(c). The cost is at most e^(−g): fee(s) + fee(−s) = 1 and fee has slope at most 1/2, so fee(t + δ) + fee(−t + δ) ≤ 1 + δ; price(e^(8g)) ≤ 8g + 2, and price(e^g + e^(8g)) − price(e^(8g)) ≤ 4e^(−7g), by log(1 + u) ≤ u; so the total is at most δ(8g + 2) + 4e^(−7g) ≤ e^(−g) for g ≥ 1. The frozen clause: at a station s of y with a hue η of its radio, let pr₂ ∘ sym be frozen, and let read be the inclusion of ℤ in K. By (a), tune(read ∘ pr₁ ∘ sym) has Slope(l, t + δ) and tune(read ∘ d ∘ sym) has Slope(−l, −t + δ), with −(−t + δ) < t + δ; their sum read ∘ f ∘ pr₂ ∘ sym is a function of pr₂ ∘ sym, hence frozen. *Separation of slopes:* if tune(u) has Slope(l, a), tune(u′) has Slope(−l, b) with −b < a, and u + u′ is frozen, then u is frozen; for −b < s < a the high cut high(l, s) fixes the slices of tune(u) at the points and kills those of tune(u′), a lemma of the calculus on one stage (OAI26lib Sharp/Gate/Boxes.lean, matches_split), and η is safe for l, so tune(u) lies on η and u is still, hence frozen by 3.6(a)(vi) (OAI26lib Sharp/Test/Frozen.lean, frozen_split). So read ∘ pr₁ ∘ sym is frozen, hence pr₁ ∘ sym, read being injective, and with pr₂ ∘ sym the map sym is frozen.
- (b) ground, outline. The lines on the seven axes form a finite set L. Induct over L, spending c/2 on the first line and c/2 on the rest: for a line l, (a) at the parameter −T with T > 0 so large that fee(−T)·log #α ≤ c/2 (fee(−T) ≤ 1/T, as for the compact move) gives a debit along the identity, which is a step because its frozen clause, with prev = id, is trivial, and Barrier(·, l, −T, id); barriers bought earlier pass to the later desks along the carries (PressureLawsAndTaggedPackets §1.5). The desk y reached has Step(x, y, id, c) and, for every line l, a barrier Barrier(y, l, t_l, id). For a station s of y and f : α → K, the claim of (a) at rate 0 puts every slice at rate 0 of tune(f ∘ sym) in Mark(l, t_l·0) = Mark(l, 0) for every line l: tune(f ∘ sym) is rooted, and s is safe along sym.
- (c): a seen watch watch(s′, g) of the later state is a watch of the earlier one: the station (w′, prev ∘ sym′) of y (3.6(b)) has the same radio and tuner, so the same watch, and g(a) ∈ room′(sym′(a)) ⊆ room(prev(sym′(a))). Step(s, s, 0) by 3.6(c) and the restriction along the identity; costs and restrictions compose, room″(c) ⊆ room′(f(c)) ⊆ room(prev(f(c))).
- (d): for N empty take y = x, r a right inverse of base, so base ∘ r = id, and U empty, with Step(x, x, id, 0) (3.6(c)); otherwise the batch rule of 2.4(c) gives Win(0.9·#N·c, all task_n) and 0.9·#N·c < #N·c, so one play of the console applies.
- (e), outline, under Angular and Grading, in four steps.
  1. *The machine game on every Ω is live.* An integer signal χ of size g on Ω is read from some map D : Ω → Pad(e^g). At a state (β, y, c), each room is infinite and Pad(e^g) finite, so infinitely many seats of each room carry one value of D; restricting every room to such seats (cabins restricting c along the identity) makes D a function f of the symbol. The compact move (b) on y with f gives a step of cost e^(−g) and Barrier(y′, l, −e^(32g), f), and by (a) every watch the new state sees has Slope(l, −e^(32g), χ). The split clause is the same with the split move (b): the cabins are divided further, along pr₂ : Pad(e^(8g)) × β → β, so that a second signal u, read from the first coordinate, is integer of size 8g, and χ − u, read from d, is integer of size log(e^g + e^(8g)) ≤ 32g; by (a) the watches seen have Slope(l, t + e^(−32g)) at u and Slope(−l, −t + e^(−32g)) at χ − u.
  2. *The console.* For a desk x on α, take the machine game on α × ℕ, base = pr₁ and its right inverse a ↦ (a, 0); it is live by step 1.
  3. *A play.* For a < b and a task with Win(a, task), from the state (α, x, the cabins with seat the identity) the game reaches a state (β, z, c) with Step(x, z, prev, a) for some prev : β → α along which c restricts the identity seat, and with task(U) for the scope U that state sees; the ground move (b) gives Step(z, y, id, b − a) with every station of y safe along its own map.
  4. *The seats at row 0.* r(i) = seat_c(i, 0) lies in the room of i under c, which lies in {prev(i)} × ℕ, so base ∘ r = prev, and Step(x, y, base ∘ r, b) by 3.6(c). Each station s of y, continued to z along the carry of the ground step (3.6(b)), keeps its radio and its map sym, and r(sym(a)) lies in the room of sym(a); so watch(s, r ∘ sym) is a watch seen by (β, z, c), it lies in U, and s is safe along r ∘ sym because it is safe along sym.

*Needs:* 2.3, 2.4 and 3.6; PressureLawsAndTaggedPackets §§1.5, 1.9, 2.3 and 2.4; Mathlib `Real.sqrt`, `Int.floor`.

Locators: OAI26lib Sharp/Realize/Fee.lean (length, fee, cheap, lipschitz, both, flank, buy), Sharp/Realize/Barrier.lean (Barrier, Stage.wall_slice, Barrier.mark, Barrier.slope), Sharp/Gate/Rates.lean (Rate.untilt), Sharp/Gate/Boxes.lean (matches_split), Sharp/Test/Frozen.lean (frozen_split), Sharp/Realize/Pad.lean (Pad, price, upper, grow, compact_cost, split_cost), Sharp/Realize/Debit.lean (Debit, Debit.post, Debit.step, Debit.flank, Debit.vertical, Debit.fresh), Sharp/Realize/Moves.lean (Step.compact, Step.split, Step.ground), Sharp/Realize/Cabins.lean (Cabins, room, Restrict), Sharp/Realize/Console.lean (machine, runs, supply), Sharp/Test/Console.lean (Console, Games, Console.lanes), Sharp/Test/Transmission.lean (ConsoleSupply, stated there with the pressure laws in place of Angular and Grading). The collection's own: the library's realisation of the manuscript's identities on packets and of the compactification and splitting of its frequency projections (OAI26RHE 3.6.3, pp. 244–245, and 3.6.6–3.6.8, pp. 255–257).

*Status:* (a)–(d) definitions, their claims T2: the routes written here are complete for the debit of (a), the compact move, the machine game and one play, and are outlines for the slopes of a barrier and the split and ground moves, whose lemmas of the calculus on one stage are the library's at the files named; (e) T2: a named statement, proved in the collection's Lean development (Sharp/Realize/Console.lean, supply), with the outline above.

**Checks.**
- *Fees.* fee(0) = 1/2, fee(1) = (1 + 1/√2)/2 ≈ 0.8536, fee(−1) ≈ 0.1464 and fee(−10) ≈ 0.00248 ≤ 1/10; fee(t) + fee(−t) = 1 for every t, as flankFee(n) + flankFee(−n) = 1 for the opposite normals of PressureLawsAndTaggedPackets §2.4.
- *Pad.* #Pad(e) = 2⌊e⌋ + 1 = 5 at g = 1, so the compact move pays at most fee(−e^(32))·log 5, with fee(−e^(32)) ≤ e^(−32), far below e^(−1).
- *The fresh desk pays for the split.* At g = 1 and t = 0, price(e^8) = log 5961 ≈ 8.692994 and price(e + e^8) = log 5967 ≈ 8.694000, so the three debits of the split move cost −8.692994 + fee(e^(−32))·(8.692994 + 8.694000) ≈ 0.000503, below the bound δ(8g + 2) + 4e^(−7g) ≈ 0.003648 of the route and below e^(−1) ≈ 0.367879. Without the negative cost of the fresh desk the two barriers alone would cost about 8.6935, far above e^(−1).
- *One play with nothing to do.* For N empty the claim of (d) is met by Step(x, x, id, 0) with the empty scope, as the cost #N·c = 0 requires; the clause on stations is asked only for nonempty N, since the empty scope contains no watch.

### Examples

The fees at t = 0, ±1 and −10 and the cost of the split move at g = 1 (3.7); the constant tuned signals (3.6).

### Dependencies

3.6 needs 2.3, 2.4 and 2.5. 3.6 needs PressureLawsAndTaggedPackets §§1.4, 1.5, 1.7, 1.9, 2.2 and 2.9 and PressureLawsAndTaggedPacketsPartXI §1.2. 3.7 needs 2.3, 2.4 and 3.6. 3.7 needs PressureLawsAndTaggedPackets §§1.5, 1.9, 2.3 and 2.4.

## Layer 4: the premises of the gate step and the gate step

The three premises of the gate step (layer structures at 2, digits, layouts) and the gate step, with the named statements whose composition gives it. The routes of the premises and of the named statements are later parts of the family; the outline after 4.9 names their steps.

### 4.8 The three premises

**(a) Layer structures and Local** are PressureLawsAndTaggedPacketsPartIII §4.10, which states the layer structures clause by clause and proves Local; they are not restated. For a number field K, ϖ ∈ O_K, r ∈ ℕ and a world w at 2 on α (PressureLawsAndTaggedPackets §1.5), a layer structure Layers(ϖ, r, w) is a decreasing sequence of ideals L_n of W(A_w) ⊗_ℤ O_K, with W at the prime 2 (PressureLawsAndTaggedPackets §1.4) and L_0 the whole ring, subject to the clauses of that section; of these 4.9 names the strict clause (x ∈ L_n and x² ∈ L_(2n+1) give x ∈ L_(n+1)) and the clauses tying the layers to quietness. *Local*: for every number field K Galois over ℚ there are ϖ ∈ O_K and r > 0 such that, for every scene, every finite α and every forward world w at 2 on α, some Layers(ϖ, r, w) exists. Local is a premise of 4.9.

**(b) Digits.** A *mode* of a number field K is *wide* or *focus*(σ) for σ ∈ Arch K. An element x ∈ K is *admissible* in the wide mode if x ∈ O_K and in focus(σ) if x ∈ O_K[1/2]; every σ′ ∈ Arch K is *active* in the wide mode, and only σ in focus(σ). For H, D, w ∈ ℝ and a finite S ⊆ K, *Digits*(mode, H, D, w, S) consists of a finite set I, bits b_i : K → {0, 1}, admissible coefficients c_i ∈ K and costs κ_i ≥ 0, i ∈ I, such that Σ_i c_i b_i(x) = x for every admissible x ∈ S with abs(σ′(x)) ≤ e^w at the active σ′, Σ_i e^(−κ_i) ≤ 1, and Σ_i abs(σ′(c_i))·e^(H κ_i) ≤ e^(D+w) at every active σ′. A mode *digitizes* at (H, D) if Digits(mode, H, D, w, S) exist for every w and S. *DigitSupply*: for every H ≥ 1 there is D ≥ 1 such that every number field K Galois over ℚ and totally complex (Mathlib `NumberField.IsTotallyComplex`) digitizes at (H, D) in every focus mode and, for some D′ ≥ 1 depending on K, in the wide mode.

**(c) Layouts.** Let d be a design over K (PressureLawsAndTaggedPackets §2.10), with messages M, sensors i ∈ I with bands b_i, log widths w_i, precisions prec_i : Arch K → ℝ, centres center_i and goals goal_i : M → O_K, the set pad ⊆ I and target v_d.
- Supplies(soft, a, g, b, u, c), for bands b, c: for every w > 0 with abs(log w − log u) ≤ e^(−4g), the band w·b lies inside c and, when soft holds, w·a·μ_c ≤ a·μ_b + e^(−g).
- tokError(m, A, t, thin) = m·e^(−t) − t if thin holds, and A·m·t otherwise; tint(ϖ, m, j) = 1 for j < m and ϖ for j ≥ m.
- An *address* is a quadruple of an embedding σ_A ∈ Arch K, a real t, a flag thin and a finite pool ⊆ K; a *response table* assigns a finite subset of K to each address. x ∈ O_K is *admissible noise* for i if abs(σ(x)) ≤ e^(w_i + prec_i(σ)) for every σ ∈ Arch K.
- Feed(A, address, bit, i, c), for bit : M → ℤ: c ∈ O_K[1/2]; c·center_i(s) = bit(s) for every s; for admissible noise x for i, c·x lies in the pool and abs(σ_A(c·x)) ≤ e^(−A t²) if thin holds and ≤ e^(100t) otherwise; for every s, y = c·(goal_i − center_i)(s) lies in the pool and abs(σ_A(y)) ≤ e^(−A t²).
- A *layout* of d with L lanes consists of k ∈ ℕ, a prefix code p : {0, …, L − 1} × M → O_K, a real z, a booster code r : M → O_K, and a finite set T of tokens, each with an address (whose real is its precision t_j), bits bit_j : M → ℤ and a coefficient c_j ∈ K.
- The layout is *valid* for (ϖ, soft, m, a, b, g, A, B, C, R) when: every bit_j(s) is 0 or 1 and Σ_j c_j bit_j(s) = r(s); s ↦ (r(s), (p_j(s))_j, ((goal − center)_i(s))_i) is injective; each (goal − center)_i(s) is 0, or i ∈ pad and it is 1; for i ∈ pad, ϖ or 2 divides every center_i(s); 2^k dividing p_j(s) − p_j(s′) gives p_j(s) = p_j(s′); z ≥ 0 and abs(σ(p_j(s))) ≤ e^z for every σ; for each lane j some sensor i has Supplies(soft, a, g, b, 1, b_i), center_i(s) = tint(ϖ, m, j)·p_j(s) for every s, and abs(σ(center_i(s) + x)) ≤ e^z for every s, admissible noise x for i and σ; every t_j ≥ g; Σ_j e^(−t_j) ≤ n_K L e^(−g)/2; for each token j and 1/A ≤ u ≤ A some sensor i has Supplies(soft, a, g, b, u, b_i) and some c has Feed(A, address_j, bit_j, i, c); and (output) for x ∈ O_K with abs(σ(x)) ≤ e^(Lz + BL(g + log L)) for every σ, every s, each value of a flag special, and e : T → K with e_j ∈ R(address_j) ∩ O_K[1/2] and abs(σ_(A_j)(e_j)) ≤ exp(tokError(m, A, t_j, special or thin_j)) for every j, some y ∈ O_K equals x + 2^(kL)(r(s) + Σ_j c_j e_j) and has Cube(v_d + L·(Cg if soft holds and special does not, e^(−g) otherwise)) (PressureLawsAndTaggedPackets §2.9).
- *Layouts*: for every A ≥ 1 there is C ≥ A such that for every number field K Galois over ℚ and totally complex, every ϖ ∈ O_K and every B ≥ 1 there is D ≥ B with the following: for both values of soft, every (m, L, a) with Scale(m, L, a), every g ≥ C and every response table R there is U ≥ 1 such that for every w₀, for all large v, every band b with Fit(a, b) has a design d with Good(soft, m, L, a, b, g, C, D, U), v ≤ v_d ≤ v + 1 and every w_i ≥ w₀, and a layout of d with L lanes valid for (ϖ, soft, m, a, b, g, A, B, C, R).

Route: (a) is cited; (b) and (c) are definitions. Local is proved in PressureLawsAndTaggedPacketsPartIII §4.10; the proofs of DigitSupply and Layouts are left to PressureLawsAndTaggedPacketsPartX.

*Needs:* PressureLawsAndTaggedPackets §§1.4, 1.5, 2.9 and 2.10; PressureLawsAndTaggedPacketsPartIII §4.10; Mathlib `NumberField.RingOfIntegers`, `IsGalois`, `NumberField.IsTotallyComplex`.

Locators: OAI26lib Sharp/Layers.lean (Layers, Local; stated by PressureLawsAndTaggedPacketsPartIII), Sharp/Zoom.lean (Half, Zoom, Zoom.integral, Zoom.active, Zoom.Bound, Digits, Digitizes, DigitSupply), Sharp/Layout.lean (Supplies, tokError, tint, Address, Responses, Layout, Admissible, Feed, Layout.answer, Layout.Valid, Layouts). The collection's own interfaces: the manuscript's counterpart of layer structures is its levels in the power lemma (OAI26RHE Definition 3.117, p. 246), and the prefix and booster codes and the token calls are its encoding of perturbations (OAI26RHE 3.6.14–3.6.16, pp. 278–282).

*Status:* (a) cited from PressureLawsAndTaggedPacketsPartIII §4.10; (b), (c) definitions.

**Checks.**
- *Admissibility.* In ℚ, 3/4 is admissible in a focus mode (4·(3/4) = 3) and not in the wide mode; 1/3 is admissible in neither.
- *The empty vocabulary.* For S = ∅ the empty family is Digits(mode, H, D, w, ∅) for every H, D, w: the sums are 0 ≤ 1 and 0 ≤ e^(D+w). The content of digitizing at (H, D) lies in the large S.
- *Binary digits digitize ℚ.* In the wide mode of ℚ the admissible x are the integers. For w < 0 the only one with abs(x) ≤ e^w is 0, and the empty family serves, as in the previous Check: its sums are 0, and the empty sum represents 0. Let w ≥ 0, let k be least with 2^k > e^w, so that k ≥ 1 and 2^(k−1) ≤ e^w, that is 2^k ≤ 2e^w; take c_i = 2^i for i < k and c_k = −2^k with the digits of two's complement, which represent every integer in [−2^k, 2^k − 1] and so every x with abs(x) ≤ e^w, and costs κ_i = κ₀ + (k − i)·(log 2)/(2H), i ≤ k, with κ₀ = −log(1 − 2^(−1/(2H))). Then Σ_i e^(−κ_i) ≤ e^(−κ₀)/(1 − 2^(−1/(2H))) = 1 and Σ_(i≤k) abs(c_i) e^(Hκ_i) = e^(Hκ₀) 2^(k/2) Σ_(i≤k) 2^(i/2) ≤ e^(Hκ₀)·2^k/(1 − 2^(−1/2)) = e^(Hκ₀)·2^k·(2 + √2) ≤ e^(Hκ₀ + log(4 + 2√2) + w). So the wide mode of ℚ digitizes at (H, Hκ₀ + log(4 + 2√2)), where 4 + 2√2 ≈ 6.828427: at H = 1, κ₀ ≈ 1.2279 and D ≈ 3.1490; at H = 2, D ≈ 5.5975. At w = 0 the family is 1, −2 and its weighted sum is e^(Hκ₀)·(2 + √2), half the bound. The constant may not be rounded down: at w = (k − 1)·log 2 the weighted sum is e^(Hκ₀ + w)·2(√2 − 2^(−k/2))/(√2 − 1), which exceeds 6.8284·e^(Hκ₀ + w) once k ≥ 35. Equal costs would not do: with κ_i = log(k + 1) for every i, Σ_i e^(−κ_i) = 1 but Σ_(i≤k) abs(c_i) e^(Hκ_i) ≥ 2^k (k + 1)^H, which exceeds e^(D+w) < 2^k e^D once (k + 1)^H > e^D.
- *Supplies needs strict containment.* Supplies(soft, a, g, b, 1, b) fails: at w = 1 the band b is not inside itself (inside asks a_b < a_b). A sensor band must strictly contain every slightly rescaled band it serves.
- *The multiplier.* For L = 4: m = 4 gives tint = 1 on every lane, as in the seed gate; m = 2 gives (1, 1, ϖ, ϖ).

### 4.9 The gate step

**(a) GateStep and GateStepAll.** *GateStep*: there is C ≥ 1 such that for every number field F Galois over ℚ, every scene S with a tripods datum on the seven axes (2.3(a)) and every setup P over (F, S) with Laws (PressureLawsAndTaggedPackets §2.5), Engines(P, C) holds (PressureLawsAndTaggedPackets §2.10). *GateStepAll*: there is C ≥ 1 such that Engines(P, C) holds for every number field F, Galois or not, every scene S, every tripods datum T on S and every setup P over (F, S) with Laws. GateStepAll implies GateStep.

**(b) The gate step from its premises, a named statement.** The prism statement, Local, DigitSupply and Layouts give GateStep. Here the *prism statement* is that of PressureLawsAndTaggedPacketsPartIII §3.7, with two clauses: (fine) for every number field K Galois over ℚ, prime p, ring map v : K → ℂ_p, J ∈ ℤ and ε > 0 there is a W-prism for (v, J) with μ < ε (W-prisms, which that part calls prisms, and their real μ are its own); (local fraction) for every number field K and v : K → ℂ_p, every x ∈ K with abs(v(x)) ≤ 1 has a·x = b for some a, b ∈ O_K with abs(v(a)) = 1. It is used through the tag rule of PressureLawsAndTaggedPackets §2.1, by which tags pass along carries, and through the tags heard by radios. More precisely, *Transmission*, a named statement: if the prism statement, Local, DigitSupply and Layouts hold, and Games(K, T, P) holds for every number field F, scene S, tripods datum T on the seven axes with line apartments, setup P over (F, S) with Laws and number field K Galois over ℚ, then there is C ≥ 1 with Engines(P, C) for every number field F, Galois or not, every scene S, every tripods datum T on S and every setup P over (F, S) with Laws.

**(c) The composition.** If Transmission and ConsoleSupply (3.7(e)) hold, then the prism statement, Local, DigitSupply and Layouts give GateStepAll, and hence GateStep: the named statement (b) follows from the named statements Transmission and ConsoleSupply. This is bookkeeping, not a headline: ConsoleSupply, specialised from Angular and Grading to Laws, is the Games hypothesis of Transmission, and the claim follows by modus ponens.

Route.
- (a): GateStepAll specialises to Galois F, and a scene with a tripods datum has one with line apartments, by clause (i) of the datum.
- (c), T1: Laws(P) contains Angular(P) and Grading(P) (PressureLawsAndTaggedPackets §2.5), so ConsoleSupply gives Games(K, T, P) for every F, S, T, P with Laws and K Galois over ℚ. Transmission then gives GateStepAll, and (a) gives GateStep.

*Outline of the proof of Transmission,* for orientation; the route and the statements of each step belong to the later parts of the family named in it.
1. *Fuel.* A mode has fuel with constant C ≥ 1 when it digitizes with H = 10⁶ at some D ≥ 1 with 10⁶ + D ≤ C (PressureLawsAndTaggedPacketsPartVI). DigitSupply at H = 10⁶ gives C₀ ≥ 1 such that, for every Galois totally complex K, every focus mode has fuel with constant C₀ and the wide mode has fuel with some constant C_K.
2. *The constant.* Layouts at A = max(e^(10⁶), 10⁴⁰C₀) ≥ 32 gives the constant C ≥ A of the gate step.
3. *Radios at 2.* For F, S, T, P with Laws, K Galois totally complex and κ : K → F, Local gives (ϖ, r), hence on every radio at 2 a decoder and a hue whose frozen maps are the quiet ones; ConsoleSupply gives consoles; with W ≥ 0 such that abs(σ(ϖ)) ≤ e^W and B = 1000(16C_K + W + 1), Layouts at (K, ϖ, B) gives D ≥ B, designs and valid layouts (PressureLawsAndTaggedPacketsPartX).
4. *The seed gate.* SeedGate(P, κ, D) of PressureLawsAndTaggedPackets §2.9: the console plays on all lanes at once (3.7(d)) the seed transaction (PressureLawsAndTaggedPacketsPartVII), built from the power lemma at 2 and the prefix code; at every station of the desk reached the prefix relation holds between the heard inputs and the heard output, and its clause on tracks, applied to the tracks of tag orders and of read depths, gives the tag of order m of the output and its free read; the tags of order one of the inputs pass to stations and back from the home stations by the prism statement, through the tag rule of PressureLawsAndTaggedPackets §2.1.
5. *The perturbation gates.* A response table from the focus fuel and A (PressureLawsAndTaggedPacketsPartIX, with the token lemma of PressureLawsAndTaggedPacketsPartVIII); the lane perturbation of a valid layout, prefix plus 2^(kL) times the booster and the token terms; the lanes are read at the stations as in step 4; with A ≤ C ≤ g this gives Works, and Good and the ranges of v_d and w_i come from Layouts (PressureLawsAndTaggedPacketsPartX).
6. *The gate step.* Laws contains Angular and Grading, so ConsoleSupply gives the Games hypothesis, and Transmission gives GateStepAll; this is (c).

*Needs:* 2.3, 3.7 and 4.8; PressureLawsAndTaggedPackets §§2.1, 2.5 and 2.10; PressureLawsAndTaggedPacketsPartIII §§3.7 and 4.10.

Locators: OAI26lib Sharp/Flowering.lean (GateStep), Sharp/Gates.lean (gates, which composes transmission with Console.supply), Sharp/Test/Transmission.lean (ConsoleSupply, transmission, whose conclusion is GateStepAll), Prism.lean (the prism class); the steps of the outline at Sharp/Gate/Selector.lean, Sharp/Gate/Lane.lean, Sharp/Gate/Prefix.lean, Sharp/Gate/Crown.lean, Sharp/Gate/Tie.lean, Sharp/Gate/Tokens.lean, Sharp/Gate/Vocabulary.lean, Sharp/Gate/Perturb.lean and Sharp/Test/{Tags, Seeding, Routing, Homing, SeedGate, Perturbation, Reports, Purchase}.lean, and the application of gates with the three premises at lean/OAI/NumberTheory/EllipticRank/Ambient/Fees.lean. The manuscript's counterpart is OAI26RHE 3.6.3–3.6.8, pp. 244–257, with Lemma 3.118 (at P = 2 only), Lemmas 3.121 and 3.122 and Definitions 3.123 and 3.124, pp. 246–253; the differences are listed after the layers.

*Status:* (a) definitions; (b) named statements, proved in the collection's Lean development (Sharp/Gates.lean, gates, for the gate step from its premises; Sharp/Test/Transmission.lean, transmission); their routes are left to PressureLawsAndTaggedPacketsPartX, and the outline names their steps in order; (c) T1.

**Checks.**
- *Galois and not.* GateStep asks F Galois over ℚ and GateStepAll does not; the library's transmission concludes for every number field, and GateStep is its restriction, so GateStepAll is the stronger statement and the one Transmission gives.
- *Engines are about Galois totally complex K.* Engines(P, C) quantifies over the Galois totally complex K with ring maps κ : K → F (PressureLawsAndTaggedPackets §2.10), so for F = ℚ only K with a ring map to ℚ occur, that is K = ℚ, which is not totally complex: Engines(P, C) holds vacuously for every setup over ℚ, and GateStep has content only for fields F admitting a Galois totally complex subfield.

### Examples

The digits of two's complement over ℚ (4.8); the multiplier tint on four lanes (4.8).

### Dependencies

4.8 needs PressureLawsAndTaggedPackets §§1.4, 1.5, 2.9 and 2.10 and PressureLawsAndTaggedPacketsPartIII §4.10. 4.9 needs 2.3, 3.7 and 4.8. 4.9 needs PressureLawsAndTaggedPackets §§2.1, 2.5 and 2.10 and PressureLawsAndTaggedPacketsPartIII §§3.7 and 4.10.

## Comparison with the manuscript

The manuscript's counterpart of Layers 2–4 is OAI26RHE 3.6.3–3.6.8 (pp. 244–257), with Lemma 3.118 at P = 2 only, Lemmas 3.121 and 3.122 and Definitions 3.123 and 3.124. The library, and with it this roadmap, differs as follows.
- It states two gate interfaces on desks, SeedGate and Works (PressureLawsAndTaggedPackets §§2.9 and 2.10), where the manuscript states lemmas on signals applied inside 3.6.10 and 3.6.14–3.6.16.
- It works at the prime 2 only, with L dyadic and seven axes throughout; the manuscript also multiplies orders by odd primes P with P − 1 tripods.
- It reaches every order m ≤ L ≤ 2m from order one in one gate: a row built from an input x and a filler p has an output of every order m ≤ L, which carries m tokens when x carries one and p none and, for a ∈ K and a hue η, is congruent modulo η to a^m times the output of order 0 whenever x is congruent modulo η to a·p (two elements being congruent modulo η when their difference lies on η, 2.3(e)), so that the further L − m factors are the filler's (the second input in the seed gate, the prefix code of the message in the perturbation gate); the manuscript multiplies orders along m = Lq.
- The multiplier tint is 1 on every lane of the seed gate and is ϖ only on the lanes j ≥ m of the prefix of the perturbation gate (4.8(c)).
- The germ stage of 2.5 replaces the manuscript's ultrapower along N, and the budgets are e^(−g) with bounds e^(32g).
- Engines asks K Galois and totally complex, where the manuscript fixes a Galois K (OAI26RHE 3.6.1, p. 242) and does not ask that it be totally complex.
- The manuscript's ready ports, promotion and replicas become Upgrade, Free and the clauses on carrying and vanishing (PressureLawsAndTaggedPackets §2.9).
- The manuscript compares the cancellation in the cubic case of its power lemma with a lemma of a manuscript it cites as [ERH] (OAI26RHE 3.6.4, p. 246).
- The files of the folder RankCircuits restated or located in this roadmap, MNP.lean aside, import directly only Mathlib, files of that folder and one lemma file on tensor products (lean/OAI/LinearAlgebra/TensorProduct/Induction.lean). MNP.lean imports directly, besides files of RankCircuits, Price/Defs.lean of lean/OAI/NumberTheory/ExtendedRiemannHypothesis; and lean/OAI/NumberTheory/EllipticRank/Ambient/Fees.lean, located for the application of 4.9(b), imports files of EllipticRank and of RankCircuits, among them Analytic/PNT.lean, the file defining the two prime-count statements, and Analytic/Zeta/PNT.lean. The import closures of Sharp/Test/Transmission.lean and Sharp/Realize/Console.lean, which hold the proof of 4.9(b), contain no file on zeros of zeta functions or on the prime count. Sharp/Gates.lean reaches Analytic/PNT.lean only through Sharp/Flowering.lean, where GateStep is defined beside goals that name the prime count and whose last theorem takes the hypothesis MNP. Through Sharp/Flowering.lean and MNP.lean, the import closure of Sharp/Gates.lean contains Price/Defs.lean, a file of definitions of the folder on the extended Riemann hypothesis.
- The manuscript's inequality for aligned entropies (OAI26RHE p. 216) asks (A, B) independent of C, with A and B possibly dependent; the library takes three independent decks, and 1.2(g) states the deck form at the manuscript's generality.
- The consumers in the family: the coarse step of PressureLawsAndTaggedPacketsPartXI and the cut of PressureLawsAndTaggedPacketsPartXII, the library's form of the manuscript's packets at high frequencies (OAI26RHE Lemma 3.130, p. 264) and its sharpening, call the seed gate and the perturbation designs.

## Downstream consumers

- PressureLawsAndTaggedPacketsPartVI uses 2.3, 2.4, 4.8 and 4.8(b), and cites 2.3(f) for its laws of half-spaces and tilts and 3.6(a) for the still functions of a hue.
- PressureLawsAndTaggedPacketsPartIX uses 2.3, 2.4 and 4.8, in particular 2.3(e), 2.4(a), 2.4(c), 4.8(b) and 4.8(c).
- PressureLawsAndTaggedPacketsPartXII takes Engines(P, C) (PressureLawsAndTaggedPackets §2.10) as a hypothesis and names the gate step of 4.9 as its source.

## Scope and ownership

This roadmap owns:
- decks of a flow with their operations, rank, entropy, data processing, the Ruzsa inequality, its form for a joint deck, the defect and fusion (Layer 1);
- actions of a scene over a commutative ring, normals, cuts, lines and tilts, with the basic facts 2.3(f); stages, ports, rates, points, markers, slopes, roots and hues as definitions, with the claim that cap(n, c) is a port; watches, games, the budget rules and live games; the germ stage (Layer 2);
- radios, the tuner, still functions, blind pairs and frozen maps, with the subalgebra of still functions, frozen maps as still ones and the criterion for the trivial hue; stations, steps and their upgrades, barriers and their slopes, debits, the compact, split and ground moves, cabins, the machine game, consoles and Games, with the claims of 3.6 and 3.7; the named statement ConsoleSupply (Layer 3);
- modes, Digits and DigitSupply; Supplies, tokens, layouts, validity and Layouts; GateStep, GateStepAll, the named statement Transmission and the composition 4.9(c) (Layer 4).

It leaves:
- scenes, frames and cells, signal models, the lifted projections e^W, flows, contexts, tests and the flow laws, worlds, setups, the tag rule, the pressure laws, Upgrade, SeedGate, designs and Engines to PressureLawsAndTaggedPackets §§1.1, 1.3–1.9, 2.1–2.5, 2.9 and 2.10, cited above;
- the consequences of the flow laws and the definitions of additive, bounded and shifted tests to PressureLawsAndTaggedPacketsPartIV §1.1;
- the tripods datum to ArithmeticTensorProductFormulaPartX §4.3;
- the pointwise K-algebra structure on germs, already in the library as Tau Ceti's `Filter.Germ.algebra`, which 2.5(a) uses;
- finite interpolation over a field and the separation lemma for forward worlds, used in 3.6(a), to PressureLawsAndTaggedPacketsPartXI §1.2;
- the prism statement to PressureLawsAndTaggedPacketsPartIII §3.7 (proved in its §3.8), and layer structures and Local to its §4.10;
- the calculus on one stage (the laws of ceilings, ports, rates, slabs, markers, boxes, slopes, forms and doubles, hues and tracks) to PressureLawsAndTaggedPacketsPartVI, which cites 2.3(f) for the basic facts of half-spaces and tilts;
- the calculus at the prime 2 (fuel, the selector, ties and the power lemma at 2, prefixes and the seed transaction, triforms, tokens and vocabularies) to PressureLawsAndTaggedPacketsPartVI, PressureLawsAndTaggedPacketsPartVII, PressureLawsAndTaggedPacketsPartVIII and PressureLawsAndTaggedPacketsPartIX;
- to PressureLawsAndTaggedPacketsPartX: the proofs of DigitSupply, Layouts and Transmission, and the proofs through the calculus on one stage of the claims of 3.6 and 3.7 whose routes are outlines here, ConsoleSupply among them.

The Shannon counterparts of the deck inequalities of 1.2, for labels with finitely many values in groups and with a homomorphism, are stated by EntropyAndSourceCoding §1.4; 1.2 compares with them and rests on none of them.

PressureLawsAndTaggedPacketsPartXI §3.8(a) states, and proves from the flow laws, the Ruzsa inequality for its combine(x, X, y, Y), the entropy of the independent sum of the deck of the desk x with the map X and the deck of the desk y with the map Y, both at start 0: H_y(Y) + combine(x, X, z, Z) ≤ combine(x, X, y, Y) + combine(y, −Y, z, Z); PressureLawsAndTaggedPacketsPartXII §0.8(a) states the same inequality for the same combine. Each is the case of the first corollary of 1.2(e) for such decks; 1.2(e) and 1.2(g) are the inequality for all decks, with a homomorphism and a further deck b, which this roadmap keeps.

This roadmap does not treat the instances of its named statements, nor any statement on zeros of zeta functions or on the prime count.

Compared only: SaturationAndQuantifierElimination §0.4 (Keisler's saturation theorem for first-order ultraproducts; Łoś's theorem is Mathlib's) and MetricUltraproductsOfNormedRings (metric ultraproducts), in 2.5; AlmostPeriodicityAndBohrSets §3.1 (Ruzsa's calculus for measures), in EntropyAndSourceCoding §1.4.

## Exact supplier contracts

### From Mathlib

- `Quot`, `AddCommMonoid`, `AddMonoidHom.coprod` (1.1); `Real.log`, `Real.exp`, `Real.sqrt`, `Int.floor` (1.2, 2.4, 3.7).
- `InnerProductSpace`, `FiniteDimensional` (2.3).
- `Filter.Germ` with its commutative ring structure (`Mathlib/Order/Filter/Germ/Basic.lean`; the K-algebra structure is Tau Ceti's, below), `Filter.Germ.LiftPred`, `Filter.Germ.const_inj` (which asks a proper filter), `Filter.atTop` with its properness on a nonempty directed set, `Ultrafilter.of`, `Ultrafilter.of_le`, `Ultrafilter.eventually_or` (`Mathlib/Order/Filter/Ultrafilter/Defs.lean`) (2.5).
- `TensorProduct`, `NumberField.RingOfIntegers`, `NumberField.RingOfIntegers.basis`, `IsGalois` (3.6, 4.8); `Subalgebra` (3.6); `IsIntegralClosure.isLocalization` (`Mathlib/RingTheory/DedekindDomain/IntegralClosure.lean`), `isLocalizedModule_iff_isBaseChange` (`Mathlib/RingTheory/Localization/BaseChange.lean`), `IsLocalizedModule.eq_zero_iff` (`Mathlib/Algebra/Module/LocalizedModule/Basic.lean`) (3.6); `NumberField.IsTotallyComplex` (`Mathlib/NumberTheory/NumberField/InfinitePlace/TotallyRealComplex.lean`) (4.8).

### From Tau Ceti

- `Filter.Germ.algebra` (`TauCeti/Order/Filter/Germ.lean`): for a commutative semiring R, an R-algebra A and any filter, the pointwise R-algebra structure on the germs of maps into A, whose algebra map sends r to the constant germ of the image of r in A (`Filter.Germ.algebraMap_eq`); used with R = K and the ultrafilter 𝒰 (2.5).

### From TauCetiRoadmap.PressureLawsAndTaggedPackets

- §1.1: scenes, frames, momentum spaces, sites and cells (2.3).
- §1.3: the laws of signal models, whose algebraic part is the definition of an action (2.3(b)).
- §1.4: W(A), the lifted projections e^W and their laws over A_inf, ghost components, the signal of an O_K-valued map, a ring map (3.6, 4.8).
- §1.5: worlds, forwardness, the projections proj and Carries with its reflexivity and transitivity (3.6, 3.7, 4.8).
- §1.6: reads, tests, exact reads, the order ≤ and pull-backs (1.2).
- §§1.7 and 1.8: flows, contexts, starts, Q, ent_c, reveals, Dom, and the flow laws (1.1, 1.2, 3.6).
- §1.9: setups, desks, tickets and liquid, the worlds x_v (3.6, 3.7).
- §2.1: the tag rule, named in the outline of 4.9.
- §§2.2–2.5: Probing (forward desk worlds, home stations), Grading (its desks with e = log#α and its merge clause, for the split move), Angular (the flank clause and flankFee), and Laws as their conjunction (3.6, 3.7, 4.9).
- §§2.9 and 2.10: Scale, Fit, Cube, Upgrade, SeedGate, designs, Good, Works, Gates and Engines (3.6(c), 4.8, 4.9).

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIII

- §3.7: Witt prisms and the prism statement with its clauses fine and local fraction (4.9).
- §4.10: layer structures Layers(ϖ, r, w) at 2 with their clauses, among them the strict clause, and Local (4.8, 4.9).

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIV

- §1.1: the consequences of the flow laws, clauses (a)–(f): monotonicity and vanishing below reveals, the reveal law, invariance under a common shift, the growth bound, the triangular law for additive tests with its equality case, and the calculus of ent (1.2).
- §1.1, its opening definitions: tests bounded by d, shifted tests and additive tests (1.2).

### From TauCetiRoadmap.ArithmeticTensorProductFormulaPartX

- §4.3: the tripods datum on a set J of axes with its two clauses (2.3(a)).

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartXI

- §1.2, clause (d)(ii): finite interpolation over a field k, a k-subalgebra of the k-valued maps on a finite set containing every map whose distinct values it separates (3.6(a)(vi)).
- §1.2, clause (d)(iii): the separation lemma, a map vanishing on a forward world as soon as integer-valued maps with zero projections to all positive cells separate its values (3.6(a)(vii)).

### From TauCetiRoadmap.EntropyAndSourceCoding

- §1.4, the entropy of products of independent labels in groups: for groups G, G′ written multiplicatively, a homomorphism φ : G → G′ and labels with finitely many values, its first statement H(X) + H(W·φ(Z)) ≤ H(X·Z) + H(W·φ(X)⁻¹) when X is independent of the pair (Z, W), with Ruzsa's triangle inequality H(Y) + H(X·Z⁻¹) ≤ H(X·Y⁻¹) + H(Y·Z⁻¹) for Y independent of (X, Z) as its case φ = id; and its second statement H(B·φ(Y)·φ(X)) + H(Y) ≤ H(B·φ(Y)) + H(Y·X) for independent B, Y and X. Compared with 1.2(c), (e) and (g); no statement here rests on it.

## References

- [OAI26RHE] OpenAI, *The Riemann hypothesis for elliptic curves over Q and their symmetric powers*, OpenAI Math Release preprint, December 19, 2026 edition (machine-written, not refereed): 3.4.26.1, p. 214, Definition 3.92, p. 215, and the inequality after Example 3.93, p. 216 (1.2); Section 3.6, p. 242, 3.6.1, p. 242, 3.6.3 with Definitions 3.113–3.115, pp. 244–245 (2.3–2.5, 3.7); 3.6.4 with Definition 3.117 and Lemma 3.118, p. 246 (4.8, 4.9); 3.6.5 with Lemmas 3.121 and 3.122 and Definitions 3.123 and 3.124, pp. 250–253 (4.9); 3.6.6–3.6.8, pp. 255–257 (3.7, 4.9); Lemma 3.130, p. 264 (comparison); 3.6.14–3.6.16, pp. 278–282 (4.8).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math at commit 25d68c0, folder lean/OAI/NumberTheory/RankCircuits (Flow, Spectrum, Sharp), consulted as text; each section names its files and declarations.
- [Tao10] T. Tao, *Sumset and inverse sumset theory for Shannon entropy*, Combin. Probab. Comput. 19 (2010), 603–639; arXiv:0906.4387, version 5, whose numbering is used: Theorem 1.10, inequality (16), p. 5, with its proof in Section 2, pp. 8–9 (the Shannon form of the Ruzsa triangle inequality, compared with 1.2(e)).
