# Roadmap: pressure laws and tagged packets, part III

**Summary.** The programme this roadmap serves ends in three results that the source collection's formal assemblies reach from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (ZerosOfEllipticLFunctions); the rank of such a curve equals the order of its L-function at s = 1 (RankAndOrderOfVanishing); and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). It serves them through PressureLawsAndTaggedPackets, whose world rules and tag rule (WAPI) it proves, and through the later parts of that family, PressureLawsAndTaggedPacketsPartIV to PressureLawsAndTaggedPacketsPartXII, which build the packet estimates on the arenas, prisms and layer structures constructed here; it proves none of the three results.

It is the third of twelve parts restating the formal library behind the pressure chapter of a machine-written manuscript on the Riemann hypothesis for elliptic curves over ℚ. Its objects live over a *scene* (a space with apartments, cut into cells in momentum spaces) and a number field K with an embedding v : K → ℂ_p. *Signal models* over a normed field are complete ultrametric power-multiplicative algebras with projections indexed by cells; their norm profiles on words are the *realizable* functions. An *arena* for a cost system C at v assigns a cost to each configuration with a multiset of tests and a profile at each centre, with twenty-one laws. W(A) is the ring of two-sided ghost sequences of such an algebra; a *Witt prism* at (v, J) is a local domain mapping to A_inf with branch elements β(j, σ) in its tensor product with O_K, one for each shift j ≤ J and each σ ∈ Gal(K/ℚ), and overlap numbers between them.

Its headline theorems:
- *Compactness of realizable profiles.* For every scene and every normed field L, the realizable functions on the words over a finite set form a compact set in the product topology; along every proper filter on its index set, the limsup of a family of realizable functions is realizable.
- *Arenas from chip agreement.* If costs C over (S, K) and v : K → ℂ_p satisfy chip agreement, there is an arena for C at v; so every scene with modular prices carries, over every number field, costs with an arena at every finite place.
- *The world and tag rules.* The world rules hold at every scene and prime; under the prism statement PrismAPI (every Galois number field has, at every embedding into ℂ_p and for every J, Witt prisms at (v, J) of mesh μ < ε for every ε > 0, and elements integral at v have local fractions) the tag rule holds; PrismAPI holds, so WAPI, the conjunction of the world and tag rules, holds.
- *Layer structures.* For every Galois number field K and prime p there are an element π of O_K with |w(π)| = p^(−1/e_p) for every embedding w : K → ℂ_p and r = e_p such that every forward world at p on a finite set has a layer structure (π, r) on W(A) ⊗ O_K; at p = 2 this gives the statement Local.

PressureLawsAndTaggedPackets supplies scenes, cells, signal models over ℂ_p, the ring W(A), worlds and the interface proved here; PressureLawsAndTaggedPacketsPartII configurations, the cost class, means, engines and chip agreement; MetricUltraproductsOfNormedRings reduced products of normed algebras; ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups and Mathlib places, Frobenius elements and the different of a number field. The comparison with Witt vectors of a tilt rests on PerfectoidQuotients and PerfectoidSpaces.

Below, Layer 1 treats realizable profiles, tests and arenas, and builds arenas from chip agreement; Layer 2 the adic structure of W(A), the world rules and the comparison of W(A) with Witt vectors of a tilt; Layer 3 a number field at an embedding into ℂ_p, Witt prisms and the existence of fine prisms; Layer 4 the kernels of the branch maps, the tag rule, WAPI and layer structures.

## Conventions

- **Sources and status.**
  - OAI26RHE is the manuscript, cited by printed numbers. OAI26lib is its formal library at commit 25d68c0; its locators are paths under lean/OAI/NumberTheory/RankCircuits, abbreviated V = Virtual, SPC = Spectrum, W = W, SD = Spindle, PL = Place, followed by declaration names in plain type. They are the library's names, not Lean names of this roadmap. Both texts are machine-written and unrefereed.
  - Every section carries a status. *T1*: the route written is complete from Mathlib, the cited sections and earlier sections. *T2*: the statement is exact; the route is an outline naming the library's steps in order with what each takes, and the detailed proof is the collection's at the files named. "Proved in the collection's Lean development" means that the library has a declaration with a closed term for the statement; nothing is built here, and no statement rests on the library being free of sorry. A section without a theorem has status *definitions*.
  - The names Arena, WAPI, PrismAPI, Local, Hit, Tag and Quiet are the library's and are kept so that the later parts of the family can cite them.
- **Numbering.** The other parts of the family cite the sections of this roadmap as §1–§10; here the minor id is that number:

  | Cited as | Here | Subject |
  | --- | --- | --- |
  | §§1–3 | 1.1–1.3 | realizable profiles; tests and arenas; arenas from chip agreement |
  | §§4–5 | 2.4–2.5 | the ghost ring; the world rules |
  | §§6–8 | 3.6–3.8 | places; Witt prisms; the prism statement holds |
  | §§9–10 | 4.9–4.10 | branch kernels, the tag rule and WAPI; layer structures and Local |
  | — | 2.11 | the ghost ring as Witt vectors of a tilt |

  A citation "§n" or "§n(x)" of this roadmap in the other parts of the family means the section with minor id n here and its clause (x). The clause labels and the names of the clauses of an arena (compact, stable, base, …, copy_bit) follow the same numbering; 1.3(a), 1.3(c), 3.6(d′), 3.6(e′), 4.10(b) and the API bullets lie outside it.
- **Fields and places.** K is a number field, a type in the lowest universe, n_K = [K : ℚ], and Gal(K/ℚ) is the group of ℚ-automorphisms of K (for K not Galois, its automorphism group). An embedding v : K → ℂ_p is a ring map, ℂ_p being Mathlib's `PadicComplex`, and |·| on ℂ_p has |p| = 1/p; a finite place is a pair (p, v) (PressureLawsAndTaggedPackets, Conventions). For K Galois, e_p and f_p are the ramification index and the residue degree of p in K, and ρ_p = p^(−1/e_p). Unram(K, p) means p ∤ disc K, and diffLog(K, p) = −log|disc K|_p/n_K = v_p(disc K)·log p/n_K (in `Suggested.lean`, `Unram` and `diffLog`).
- **Frobenius elements.** A *Frobenius at v* is σ ∈ Gal(K/ℚ) with |v(σx) − v(x)^p| < 1 for every x ∈ K with |v(x)| ≤ 1 (`IsFrobeniusAt`); Frob_v is a chosen one, any σ when none exists (`frobeniusAt`; for K Galois one exists, 3.6(a)). The two definitions use nothing of a number field: `Suggested.lean` states them for every field K, in any universe, with a ring map v : K → ℂ_p, and every statement applies them to number fields. The *colour* σ of a node acts through v∘σ, and the product colour(k) = Frob_v^m·colour(i) is composition, x ↦ Frob_v^m(σ(x)).
- **Two rings called A_inf, and two elements called ϖ.** A_inf is the ring of two-sided ghost sequences W(ℂ_p) of PressureLawsAndTaggedPackets §1.4, and ϖ ∈ A_inf a Teichmüller lift of p there, with ξ = p − ϖ; under the comparison of 2.11 it is the Teichmüller lift [p♭] of an element p♭ of the tilt with (p♭)♯ = p. Fontaine's ring is written W(O_C♭) for a complete algebraically closed field C, and 2.11 identifies W(O_(ℂ_p)♭) with A_inf. The element of O_K with |w(π)| = ρ_p at every w (3.6(d), 3.8, 4.10) is written π, a *uniformizing element above p*; the library writes it ϖ.
- **Shifts of ghost sequences, with a witness.** For x ∈ W(A) and i ∈ ℤ, φ_i(x) is the sequence with ghost_j(φ_i x) = ghost_(j+i)(x); so p·D(x) = x − φ_(−1)(x)^p, that is ghost_j(Dx) = (ghost_j(x) − ghost_(j−1)(x)^p)/p, the operator D of PressureLawsAndTaggedPackets §1.4. Witness: for the integer 2 ∈ W(A) (the constant sequence) D(2) = (2 − 2^p)/p, which is −1 at p = 2 and −2 at p = 3; and ghost_0(φ_1 ϖ) = ghost_1(ϖ) = p^p. The scalar map A_inf → W(A) is t ↦ (ghost_j(t)·1_A)_j.
- **A_inf in `Suggested.lean`.** A_inf is the subring of the product ring of sequences ℤ → ℂ_p, with the ghostwise operations, of the sequences x such that every iterate D^n x, n ≥ 0, has all its entries of norm at most 1 (PressureLawsAndTaggedPackets §1.4). `Suggested.lean` writes D on sequences as `ghostD` and membership in A_inf as `IsAinf`, and a ring map R → A_inf as a ring map R → (ℤ → ℂ_p) all of whose values satisfy `IsAinf`; its ghost_j is the j-th coordinate. Witness: the constant sequence 0 lies in A_inf, and so does the Teichmüller lift ϖ of p (ghost_j(ϖ) = p^(p^j), D(ϖ) = 0), while the constant sequence 1/p does not, its entries having norm p.
- **Tents, with a witness.** For a sensor z with band (a, b), centre c and size s, plus_z = c + s and minus_z = c − s (PressureLawsAndTaggedPacketsPartII §1.2), and for h ∈ (minus_z, plus_z): tent_z(h, r) = min((plus_z − h)r − a·s, (minus_z − h)r + b·s), lo_z(h) = a·s/(plus_z − h) and hi_z(h) = b·s/(h − minus_z). The tent is ≥ 0 exactly on [lo_z(h), hi_z(h)]. Witness: band (1, 2), centre 0, size 1, h = 0: tent(0, r) = min(r − 1, 2 − r), with values 0, 1/2, 0 at r = 1, 3/2, 2 and −1/2 at r = 1/2 and 5/2; lo = 1 and hi = 2.
- **Configurations, recalled.** PressureLawsAndTaggedPacketsPartII §1.2 defines, for a scene S, a field K and a set α of labels: configurations c (finite multisets of records, a site with a partition of α, and of sensors z = (band, reading f_z : α → O_K, centre, size)); c + d, record(x, f), sensor(z), mask(b, f, x, s) = sensor((b, f, x, s)), pull_g, the product c × d on α × β (written prod there), shift_m and Mix_t; validity (the records separate the labels and every size is ≥ 0); "c holds f at x"; and rangeLog f = log#range(f). Its §1.1 defines sites, core(x) = (x, 0), shift_x, site_F and Step(x, y, d), and its §1.3 the cost class, a cost C_v(c) = C_fin((p, v))(c) of each valid c at each finite place.
- **Universes.** Sets of labels, words, frames and row names lie in the lowest universe. The algebras of the signal models that realize a function, and the index sets of 1.1(a) and of chip agreement, lie in the next universe (in the library's terms, Type 1). 1.1(b) lifts realizability from algebras in the lowest universe.
- **Junk values.** A cost of an arena is a real number; the arena of a pool (1.3) reads an infinite quote as 0, which happens only off the valid pairs (c, ts), where no clause applies.
- **Three words with other meanings elsewhere.** A *test* here is a test of an arena (1.2), not a test of PressureLawsAndTaggedPackets §1.6. A *prism* here (3.7) carries no δ-structure and is not a prism in the sense of PrismaticCohomologyPartIII §7.12. An *engine* is that of PressureLawsAndTaggedPacketsPartII §1.5, not the condition Engines(P, C) of PressureLawsAndTaggedPackets §2.10.

## Layer 1: realizable profiles and arenas

This layer extends signal models to every normed field, proves that their norm profiles are closed under limsups along filters and form a compact set, defines the tests and the structure of an arena, and builds an arena at a finite place from chip agreement.

### 1.1 Realizable profiles: least upper bounds and compactness

Let S be a scene (PressureLawsAndTaggedPackets §1.1) and L a normed field. A *signal model over L* is a complete normed commutative L-algebra A with ultrametric norm, ‖1‖ ≤ 1 and ‖a^n‖ = ‖a‖^n for n ≥ 1, together with L-linear maps e_(F,U) : A → A for frames F and sets U ⊆ M_F, each a contraction when U is a cell, satisfying the laws of PressureLawsAndTaggedPackets §1.3 (identity at M_F, zero at ∅, cut, intersection, unit, products, tandem). For L = ℂ_p this is the signal model of PressureLawsAndTaggedPackets §1.3; the definition belongs there, and is stated here at the generality of every normed field. Symbols on a set α (algebra maps val : (α → L) → A with ‖val f‖ ≤ c whenever |f| ≤ c pointwise, c ≥ 0), words on α over L (leaves f : α → L, sums, products, cuts by a frame and a cell) and evaluation are as there. A function N on the words on α is *realizable* if some signal model over L, with algebra in the universe of the index sets (Conventions), and a symbol on α have N(w) = ‖eval(w)‖ for every word w.

**Statement.** Let α be finite.

(a) For every family (N_i)_(i∈I) of realizable functions on the words on α (I in the universe of the algebras) and every filter l on I there is a realizable n such that, for every word w and real c: n(w) ≤ c if and only if c ≥ 0 and, for every c′ > c, N_i(w) ≤ c′ for l-most i.

(b) Taking for l the filter whose only member is I: n ≥ N_i for every i, and n(w) ≤ c whenever c ≥ 0 and N_i(w) ≤ c for all i. A function realizable with an algebra in the lowest universe is realizable.

(c) For every scene S and normed field L, the realizable functions on the words on α form a compact subset of ℝ^(words), with the product topology.

API.
- Every realizable N is ≥ 0 and bounded on each word by its bound b(w): b(leaf f) = max_a |f(a)|, b(v + w) = b(v) + b(w), b(vw) = b(v)·b(w) and b(cut of w) = b(w), since symbols are bounded by the maximum of |f|, the norm is submultiplicative and cuts by cells are contractions.
- If N is realizable on the words on α and f : α → β, then w ↦ N(w∘f) (leaves composed with f) is realizable on the words on β, by the symbol g ↦ val(g∘f).
- In (a), if l is improper (in particular if I is empty), n = 0, realized by the zero algebra; if l is proper, n(w) = limsup_l N_i(w).

Route (T1).
- If l is improper, the condition of (a) reads n(w) ≤ c ⟺ c ≥ 0, so n = 0, which the zero algebra realizes.
- Let l be proper and let A_i with symbols val_i realize N_i. Form the reduced product A = ∏_l A_i of normed algebras over L (MetricUltraproductsOfNormedRings §§1.2, 2.1 and 2.2), with norm ‖[x]‖ = limsup_l ‖x_i‖; it is complete because every A_i is (MetricUltraproductsOfNormedRings §1.4), and ultrametric and power-multiplicative with ‖1‖ ≤ 1 (MetricUltraproductsOfNormedRings §2.5). The library instead completes the bounded families with the limsup seminorm (Mathlib `UniformSpace.Completion`); the two give the same normed algebra.
- For a cell U the maps e_(F,U) of the A_i are contractions, so they induce a contraction e_(F,U) of A computed coordinatewise (MetricUltraproductsOfNormedRings §§1.5 and 2.3, with constants 1); for U not a cell put e_(F,U) = 0. Every law of PressureLawsAndTaggedPackets §1.3 involves cells only (M_F and ∅ are cells). The identities (identity, zero, cut, intersection, unit) hold in every coordinate, hence in A (MetricUltraproductsOfNormedRings §2.5, identities).
- The two conditional laws. If e_(F,U)[a] = [a], replace the representative a by (e_(F,U)(a_i))_i, which has the same class and is fixed exactly in every coordinate, e_(F,U) being idempotent on a cell; the products law and the tandem law then hold coordinatewise for these representatives.
- The symbol f ↦ [(val_i(f))_i] is an algebra map with ‖val(f)‖ ≤ c when |f| ≤ c, since every val_i(f) is. By induction on words, eval(w) = [(eval_i(w))_i], so ‖eval(w)‖ = limsup_l N_i(w) (MetricUltraproductsOfNormedRings §4.2, which computes profiles of reduced products in the same way). The N_i(w) are ≥ 0 and bounded in i by b(w), and n(w) = limsup_l N_i(w) satisfies the condition of (a).
- (b) is (a) with l = {I}, where l-most means all. The lift of universe is the construction of (a) and (b) for a one-point family whose algebra lies in the lowest universe: that construction uses nothing of the universe of the A_i, and its reduced product lies in the universe of the index set (V/Profiles.lean, realize_filter, which takes algebras in any universe, and realize_lift).
- (c) The set lies in the product ∏_w [0, b(w)], compact by Tychonoff (Mathlib `isCompact_univ_pi`), and it is closed: if an ultrafilter on the set of realizable functions converges to a point P, (a) applied to that ultrafilter, the family being indexed by the realizable functions themselves, gives a realizable n with n(w) = lim N(w) = P(w) for every w (Mathlib `isCompact_iff_ultrafilter_le_nhds`). This is the argument of MetricUltraproductsOfNormedRings §4.3, run for the class of signal models with symbols, which is not a class of structures in that section's sense: its projections are contractions only on cells, and two of its laws are conditional.

*Needs:* PressureLawsAndTaggedPackets §§1.1 and 1.3; MetricUltraproductsOfNormedRings §§1.2, 1.4, 1.5, 2.1, 2.2, 2.3, 2.5, 4.2 and 4.3; Mathlib `isCompact_univ_pi`, `isCompact_iff_ultrafilter_le_nhds`, `Ultrafilter`, `Filter.limsup`.

Locators: OAI26lib V/Profiles.lean (Bundle.yard, Bundle.action, Bundle.symbol, realize_filter, realize_sup, realize_lift, compact), V/Yard.lean, V/Completion.lean, SPC/Model.lean (Model, Word, Model.Symbol, Realizable, ModelCompact); proved in the collection's Lean development. OAI26RHE Definition 3.12 (Banach ultraproduct, p. 118) and the paragraph "Outer limits" of 3.4.12 (p. 192) take ultraproducts of the algebras themselves; the library takes least upper bounds and compactness of profiles.

*Status:* definitions; (a)–(c) T1.

**Checks.**

- *The limsup, not the liminf.* Let L = ℂ_p, α a point, A_i the point model of PressureLawsAndTaggedPackets §1.3 for even i and the zero algebra for odd i, each with its unique symbol. At the word 1 the profiles are 1, 0, 1, 0, …; along the cofinite filter on ℕ, (a) gives n(1) = 1, while the liminf is 0; along an ultrafilter containing the odd numbers it gives 0.
- *A principal filter.* For l the principal ultrafilter at i₀, (a) gives n(w) ≤ c ⟺ c ≥ N_(i₀)(w), so n = N_(i₀).
- *Archimedean fields.* Over a normed field with |2| > 1, such as ℝ or ℂ, only the zero algebra is a signal model: ‖2a‖ = |2|·‖a‖ and ‖a + a‖ ≤ ‖a‖ force a = 0. The only realizable function there is 0, and (c) holds with a one-point set.

### 1.2 Tests and arenas

Let S be a scene, K a number field, p a prime and v : K → ℂ_p. The definitions are these.

(a) *Tests,* with the tents of the Conventions.
- *Windows and tests.* A *window* of a frame F is a cell of M_F contained in slab_F(b) for some band b (PressureLawsAndTaggedPackets §1.1). A *test* on α is t = (F, U, x, w, h, d): a frame F, a window U of F, a centre x ∈ ℝ, a word w on α over ℂ_p and reals h, d, the target being r ↦ h + d·r. A configuration c *holds* t if c holds every leaf of w at core(x).
- *Operations on tests.* shift_m t moves the centre to x + m; pull_g t, for g : β → α, replaces w by its pullback along g (leaves composed with g). Mix_t on triples of finite multisets of tests is the least relation that contains (ts, ts, ts), is closed under sums, and contains the triple of single tests ({t₀}, {t₁}, {t′}) equal but for their targets, with h′ = (1 − t)h₀ + t·h₁ and d′ = (1 − t)d₀ + t·d₁.
- *Validity.* Valid(c, ts) holds when c is valid and holds every member of ts.
- *Meeting a target.* For a function N on the words on α: Meets(N, w, F, U, g) holds when N(w cut V) ≤ e^(−β) for every cell V ⊆ U and every real β with β ≤ g(q₁) on V; Slabs(N, w, F, a, b, g) holds when N(w cut slab_F(i)) ≤ e^(−β) for every band i with a ≤ a_i and b_i ≤ b and every β ≤ g on (a_i, b_i).
- *Stability.* Stable(S, L), for a normed field L, holds when for every set β, every function N on the words on β over L, every window U of a frame F, every continuous g : ℝ → ℝ, every word w with Meets(N, w, F, U, g) and every ε > 0, every realizable N′ (1.1) in some neighbourhood of N in the product topology has Meets(N′, w, F, U, g − ε).

**Definition (b).** Let C be costs over (S, K) (PressureLawsAndTaggedPacketsPartII §1.3). An *arena for C at v* gives, for every finite nonempty α, configuration c on α and finite multiset ts of tests on α, a real cost(c, ts), and for each centre x ∈ ℝ a function N(c, ts, x) on the words on α, with the clauses below. Valid(c, ts) is assumed in every clause except move, which assumes Valid(c + record(x, f), ts) and Valid(c + record(y, f), ts) instead; prod, mono, convex and extend assume besides the validity of the further pairs they name.
- *compact*: the realizable functions on the words over ℂ_p on every finite set form a compact set (1.1(c)).
- *stable*: Stable(S, ℂ_p).
- *base*: cost(c, ∅) = C_v(c).
- *prod*: cost(c × d, ts∘pr₁ + us∘pr₂) = cost(c, ts) + cost(d, us) for Valid(d, us), d on a finite nonempty β, the tests pulled back along the projections.
- *pull*: cost(pull_e c, ts∘e) = cost(c, ts) for a bijection e : β → α.
- *mono*: cost(c, ts) ≤ cost(c + d, ts + us) for Valid(c + d, ts + us).
- *free*: cost(c + record(x, f), ts) = cost(c, ts) when c holds f at the site x, for f : α → B into any set.
- *convex*: cost(e, ws) ≤ (1 − t)·cost(c, ts) + t·cost(d, us) for t ∈ [0, 1], Valid(d, us), Valid(e, ws), Mix_t(c, d, e) and Mix_t(ts, us, ws).
- *move*: for Step(x, y, d) (PressureLawsAndTaggedPacketsPartII §1.1), cost(c + record(y, f), ts) ≤ cost(c + record(x, f), ts) + d·rangeLog f.
- *copy*: for a frame F and finite sets s ⊆ r ⊆ M_F with s nonempty and c holding f at site_F(q) for every q ∈ s, cost(c + Σ_(q∈r) record(site_F(q), f), ts) ≤ cost(c, ts) + (w(r) − w(s))·rangeLog f, w the Gaussian width of ArithmeticTensorProductFormula §1.1 on M_F.
- *mask_zero*: cost(c + mask(b, f, x, 0), ts) = cost(c + record(core x, f), ts).
- *model*: if c holds f : α → B at core(x), the function w ↦ N(c, ts, x)(w∘f) on the words on B is realizable.
- *extend*: for m ∈ ℝ, an onto map g : β → α, a word w all of whose leaves c holds at core(x), and c′ = pull_g(shift_m c) + d, ts′ = (ts shifted by m and pulled back along g) + us with Valid(c′, ts′): N(c′, ts′, x + m)(w pulled back along g) ≤ N(c, ts, x)(w).
- *transport*: if c holds the leaves of w at core(x) and at core(y), U is a cell and (y − x)q₁ ≤ d on U, then N(c, ts, y)(w cut U) ≤ e^d·N(c, ts, x)(w cut U).
- *wall*: if f : α → ℂ_p has |f| ≤ 1, c holds f at core(x) and at shift_x(site_F(z)) for some z ∈ M_F, and β ≤ ⟨z, q⟩ on the cell U, then N(c, ts, x)(f cut U) ≤ e^(−β).
- *test*: Meets(N(c, ts, x_t), w_t, F_t, U_t, r ↦ h_t + d_t·r) for every t ∈ ts.
- *add_test*: if c holds a test t, a + b·q₁ ≥ 0 on U_t and Meets(N(c, ts, x_t), w_t, F_t, U_t, r ↦ (h_t − a) + (d_t − b)r), then cost(c, ts + t) ≤ cost(c, ts) + mass(U_t)·a + moment(U_t)·b (PressureLawsAndTaggedPackets §1.2).
- *sensor*: for a sensor z of c, x ∈ (minus_z, plus_z) with c holding f_z at core(x), a frame F, a band i and β ≤ tent_z(x, r) for r ∈ (a_i, b_i): N(c, ts, x)((v∘f_z) cut slab_F(i)) ≤ e^(−β).
- *add_sensor*: for any sensor z on α (not necessarily of c), x ∈ (minus_z, plus_z) with c holding f_z at core(x), and a frame F with Slabs(N(c, ts, x), v∘f_z, F, lo_z(x), hi_z(x), tent_z(x, ·)): cost(c + sensor z, ts) = cost(c, ts).
- *add_shift_sensor*: for a sensor z of c, x as in sensor, δ ≥ 0 and z′ the sensor z with centre moved by δ, if x ∈ (minus_z′, plus_z′) then cost(c + sensor z′, ts) ≤ cost(c, ts) + δ·max(0, log(hi_z′(x)/lo_z′(x))).
- *copy_bit*: for every frame F, d > 0 and ε > 0 there is a finite set T of bands such that, for every finite nonempty α, valid (c, ts), x ∈ ℝ and z : α → {0, 1} held by c at core(x) with N(c, ts, x)(1_z cut slab_F(i)) ≤ e^(ε − d·a_i) for every i ∈ T (1_z the leaf with values 0 and 1 in ℂ_p), cost(c + record(core(x + d), z), ts) ≤ cost(c, ts) + ε.

*Arenas for C* is the statement that there is an arena for C at every prime p and every v : K → ℂ_p.

API.
- *Holding passes along extend.* If c holds t, then pull_g(shift_m c) + d holds pull_g(shift_m t) for every map g : β → α and every configuration d on β, holding passing to shifts, pull-backs and sums (PressureLawsAndTaggedPacketsPartII §1.2).
- *Tests mix.* Mix_t(ts, us, ws) relates multisets of the same size, matched so that matched members differ only in their targets.

*Needs:* §1.1; PressureLawsAndTaggedPackets §§1.1, 1.2 and 1.3; PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3; ArithmeticTensorProductFormula §1.1.

Locators: OAI26lib SPC/Test.lean (Frame.slab, Frame.Window, Frame.mass, Frame.moment, ATest, Meets, ATest.Held, ATest.shift, ATest.pull, ATest.Mix, Valid, Sensor.tent, Sensor.lo, Sensor.hi), SPC/Arena.lean (EnvelopeStable, which is Stable here; Slabs; Arena; Arenas). OAI26RHE 3.4.10–3.4.13 (pp. 188–192) construct one algebra of signals; its transport is an isomorphism of pieces where an arena has inequalities of profiles, and its probes have constant targets where tests have affine ones.

*Status:* definitions; the API T1.

**Checks.**

- *Validity of the empty configuration.* A valid configuration separates the labels by its records, so the empty configuration is valid only when α (nonempty here) has one element; base then gives cost(0, ∅) = C_v(0).
- *Empty multisets of tests.* For ts = ∅ the clause test is vacuous, while add_test still prices the first test.
- *The tent of a sensor.* For the sensor of the Conventions at x = 0, the window of add_sensor is the band (1, 2) itself: lo = 1 and hi = 2. For add_shift_sensor with δ = 1/2 the moved sensor has plus = 3/2 and minus = −1/2, so lo = 2/3, hi = 4 and the charge is (1/2)·log 6 ≈ 0.895880. With the sign of the second term of the tent reversed, (minus_z − h)r − b·s, the tent would be negative for every r > 0 at this sensor.
- *A slab test.* For the window slab_F(1, 2), add_test with (a, b) = (1, 0) charges mass = 1/2, and with (a, b) = (0, 1) charges moment = log 2 ≈ 0.693147 (PressureLawsAndTaggedPackets §1.2).

### 1.3 Arenas from chip agreement

Let S be a scene, K a number field, C costs over (S, K), p a prime and v : K → ℂ_p. The definitions are these.

- *Pools.* Let R be the library's set of row names over ℂ_p (V/Names.lean, Row): the disjoint union of the rows proper, a copy of ℕ, with an auxiliary set, itself the disjoint union of ℕ, ℂ_p and the sequences of splits of sites of S; it is infinite, and the auxiliary set receives, injectively, the names of the signals that implementing tapes introduce. A *pool* at v is a set I in the universe of the algebras, engines E_i over R at v (i ∈ I; PressureLawsAndTaggedPacketsPartII §1.5) and a mean m on I (PressureLawsAndTaggedPacketsPartII §1.4) such that, for every finite nonempty α and valid c on α, i ↦ E_i(c, empty tape) is real-valued and bounded, with m-mean C_v(c).
- *Implementing tapes and quotes.* An *implementing tape* of a finite multiset ts of tests on α is the library's: a sum, over the members of ts, of tapes on pairwise disjoint sets of row names, each the probe tape prepared for its test followed by its final tap (V/Implement.lean, Impl; V/Probe.lean). Its construction is the library's own and is not unfolded here; what is used of it is the API below. For an engine E, the *quote* quote_E(c, ts) is E(c, t) for an implementing tape t of ts.
- *The arena of a pool.* For a pool P: cost_P(c, ts) is the m-mean of i ↦ quote_(E_i)(c, ts), with an infinite quote read as 0 (Conventions); N_P(c, ts, ·) is the largest family of functions on the words on α that is realizable at every centre and satisfies the clauses transport, wall, test and sensor of 1.2 for (c, ts). It exists by 1.1(b): the pointwise supremum of all such families is realizable at each centre, and each of the four clauses is preserved by suprema (the zero family is one of them). It depends on v, c and ts only.

API.
- *Quotes are well defined.* Every finite multiset of tests has an implementing tape, and for valid (c, ts) all its implementing tapes give every engine the same value at c (V/Implement.lean, implement; V/Quote.lean, Impl.quote).
- *Quotes are bounded.* For valid (c, ts): E(c, empty tape) ≤ quote_E(c, ts) ≤ E(c, empty tape) + b for a real b depending on (c, ts) but not on E; so for a pool the quotes are real and bounded in i, and cost_P is defined (V/Quote.lean, quote_lower, quote_upper; V/Pool.lean, Pool.info).
- *A held test is paid by its fee.* If c holds t and t's target is met with slack (a, b) by N_P(c, ts, ·) as in add_test, then quote_E(c, ts + t) ≤ quote_E(c, ts) + mass(U_t)·a + moment(U_t)·b (V/Quote.lean, quote_test; V/Charge.lean).

**Statement.**

(a) For every pool P at v, (cost_P, N_P) is an arena for C at v. This is the statement of the library's construction (V/Arena.lean, Pool.arena): cost_P is defined through the library's row names and implementing tapes, and what it uses of them is the API above. (b) and (c) do not mention them, and an arena built by another construction proves them as well.

(b) If C and v satisfy chip agreement (PressureLawsAndTaggedPacketsPartII §1.5), there is an arena for C at v.

(c) For every scene S with modular prices (PressureLawsAndTaggedPacketsPartII §1.13) and every number field K there are costs C over (S, K) with Arenas for C.

Route of (a) (T2), the library's steps in order.
1. base: the empty multiset has the empty tape as implementing tape, so cost_P(c, ∅) is the m-mean of the E_i(c, empty tape), which is C_v(c) (V/Pool.lean, Pool.base).
2. prod, pull, mono, free, convex, move, copy and mask_zero pass from the laws of the engines (PressureLawsAndTaggedPacketsPartII §1.5) through the mean, with implementations of ts and us on disjoint row names for prod and coupled implementations for convex (V/Prices.lean; V/Mix.lean).
3. compact is 1.1(c); stable subdivides a window into thin slabs on which the continuous g varies by less than ε/4 (V/Mesh.lean).
4. model, extend, transport, wall, test and sensor hold for N_P by its definition: model by 1.1 (API, maps of labels), extend because the restriction of a family for (c′, ts′) along shift and pull-back is a family for (c, ts) (V/Logic.lean, Theory.restrict).
5. add_test: a test whose target is met with slack (a, b) is paid by its fee, through the preparation of a probe tape and the rule that a tap costs at most its limiting excess (V/Arena.lean, Pool.add_test; V/Quote.lean, quote_test; V/Charge.lean; V/Probe.lean; V/Dominated.lean).
6. add_sensor and add_shift_sensor by the binary split at the crossing of the sensor (V/InstallSensor.lean; V/Sensor.lean); copy_bit through the engines' bit law (V/Bit.lean, copy_bit).
7. Behind steps 4–6, a local world (V/Acquire.lean) has an evaluation algebra at each centre, the separation quotient of the bounded signals, completed (V/Evaluation.lean, V/Completion.lean), with cell projections from additive support subspaces (V/Project.lean, V/Band.lean) built by the binary split and steep taps on fences (V/Split.lean, V/Fence.lean), products (V/Multiply.lean) and transport between centres (V/Execute.lean). The files V/Acquire, Tap, Evaluation, Fence, Split, Band, Execute, Dominated and Probe are cited by their statements.

Route of (b) (T1 from (a)). Chip agreement applied to the infinite set R gives I, engines E_i over R at v and a mean m with the agreement of a pool (V/Pool.lean, pool); (a) gives the arena.

Route of (c) (T1 from (b)). PressureLawsAndTaggedPacketsPartII §3.11(c) gives costs C over (S, K) such that C and every v : K → ℂ_p satisfy chip agreement; (b) at each (p, v) gives Arenas for C.

*Needs:* §§1.1 and 1.2; PressureLawsAndTaggedPacketsPartII §§1.4, 1.5, 1.13 and 3.11.

Locators: OAI26lib V/Pool.lean (Pool, pool, Pool.bill, Pool.price, Pool.info, Pool.base), V/Implement.lean (Impl, implement), V/Quote.lean (quote, Impl.quote, quote_lower, quote_upper, quote_test), V/Logic.lean (Theory, exists_worst, worst, worst_theory, Theory.restrict), V/Arena.lean (Pool.arena, the theorem arena) and the files named in the route; SPC/Arena.lean (Arenas); EllipticRank/Apex/Bank/FromScene.lean composes (b) with PressureLawsAndTaggedPacketsPartII §3.11 as in (c). (a) and (b) are proved in the collection's Lean development.

*Status:* definitions; (a) T2; (b) T1 from (a); (c) T1 from (b).

**Checks.**

- *One engine.* For a pool with I a point, E a single engine real-valued at the empty tape on valid configurations and m the evaluation, cost_P(c, ts) = quote_E(c, ts) for valid (c, ts), and base reads E(c, empty tape) = C_v(c).
- *Trivial engines make no pool.* The constant engine +∞ satisfies the laws of an engine (PressureLawsAndTaggedPacketsPartII §1.5, Checks) but is not real at the empty tape, so it is in no pool; the constant engine 0 would give C_v = 0 on valid configurations, against the pair law of the cost class, which gives C_v(record(core 0, id) + record(core 1, id)) = log 2 on two labels.

### Examples

The point model and the zero algebra with their profiles; the reduced profile of an alternating family, the limsup along the cofinite filter; the sensor of band (1, 2), centre 0 and size 1, whose tent vanishes at the ends of its band; the slab (1, 2) of mass 1/2 and moment log 2.

### Dependencies

1.1 needs PressureLawsAndTaggedPackets §§1.1 and 1.3 and MetricUltraproductsOfNormedRings §§1.2, 1.4, 1.5, 2.1, 2.2, 2.3, 2.5, 4.2 and 4.3. 1.2 needs 1.1, PressureLawsAndTaggedPackets §§1.1, 1.2 and 1.3, ArithmeticTensorProductFormula §1.1 and PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3. 1.3 needs 1.1, 1.2 and PressureLawsAndTaggedPacketsPartII §§1.4, 1.5, 1.13 and 3.11; its clause (c) is the one that needs PressureLawsAndTaggedPacketsPartII §§1.13 and 3.11.

## Layer 2: the ghost ring and the world rules

This layer proves the adic structure of the ring W(A) of two-sided ghost sequences (p-adic completeness, heads, depth ideals, divisibility by ξ), proves the world rules at every scene and prime, and identifies W(A) with the Witt vectors of the tilt of the unit ball of A.

### 2.4 The ghost ring

Let A be a complete normed commutative ℂ_p-algebra with ultrametric norm, ‖1‖ ≤ 1 and ‖a^n‖ = ‖a‖^n for n ≥ 1, and W(A) the ring of two-sided ghost sequences of PressureLawsAndTaggedPackets §1.4, whose definition uses only this structure of A; φ_i is the shift of the Conventions, D the operator of PressureLawsAndTaggedPackets §1.4, and t ↦ t the scalar map A_inf → W(A). x ∈ W(A) is *Teichmüller* if D(x) = 0, that is ghost_(j+1)(x) = ghost_j(x)^p for all j.

**Statement.**

(a) p is a nonzerodivisor of W(A); ⋂_n p^n·W(A) = 0; if p^n divides f(n + 1) − f(n) for every n ∈ ℕ, some x ∈ W(A) has p^n | x − f(n) for every n; and 1 + px is a unit for every x.

(b) Teichmüller elements are closed under products and under every φ_i. Each x has a unique Teichmüller head(x) with p | x − head(x); head is multiplicative, and head(x) = 0 if and only if p | x. A Teichmüller element one of whose ghosts is 0 is 0. Every c ∈ ℂ_p with |c| ≤ 1 is ghost_0 of a Teichmüller element of A_inf; for c = p this is the existence of Teichmüller lifts of p of PressureLawsAndTaggedPackets §1.4.

(c) For k ∈ ℕ and real h, Deep_k(h, x) holds if and only if |ghost_0(head(D^i x))| ≤ e^(−h) for every i < k. If t ∈ A_inf is Teichmüller with |ghost_0(t)| = e^(−h), then Deep_k(h, x) holds if and only if x lies in the ideal (t, p^k) of W(A).

(d) If t ∈ A_inf has ghost_j(t) = 0 and |ghost_j(head t)| ≥ 1/p for some j, then t divides x in W(A) if and only if ghost_j(x) = 0. ξ is a nonzerodivisor of W(A), ξ divides x if and only if ghost_0(x) = 0, and ghost_j(ξ) ≠ 0 for j ≠ 0. An element t of A_inf is a unit if and only if |ghost_i(t)| = 1, for any one i.

(e) The lifted projections e^W_(F,U) of a signal model, defined on cells by ghost_j(e^W_(F,U)x) = e_(F,p^jU)(ghost_j x), are those of PressureLawsAndTaggedPackets §1.4, which proves that they preserve W(A), are A_inf-linear, satisfy the laws of PressureLawsAndTaggedPackets §1.3 other than contractivity (W(A) carries no norm), and that D preserves the elements fixed by e^W_(F,U). Moreover φ_i ∘ e^W_(F,U) = e^W_(F,p^iU) ∘ φ_i for every cell U and every i ∈ ℤ.

Route (T2), the library's steps.
- (a) Ghostwise, p being a unit of A: regularity; |ghost_i(x)| ≤ p^(−n) when p^n | x, which gives the intersection; completeness through ghostwise limits, D being continuous for the product topology; 1 + px by the fixed point of y ↦ 1 − pxy modulo increasing powers of p (W/Adic.lean, regular, norm_ghost_le_of_dvd, separated, complete, unit_one_add).
- (b) A Teichmüller lift of a sequence of p-power roots, ℂ_p being algebraically closed (WBase.lean); heads by contraction of x ↦ φ_(−1)(x)^p modulo increasing powers of p (W/Adic.lean, head, head_teich, head_dvd, head_eq, head_mul, head_eq_zero, IsTeich.eq_zero_of_ghost); division of a Teichmüller x ∈ W(A) by a Teichmüller t ∈ A_inf with |ghost_0(x)| ≤ |ghost_0(t)| (W/Adic.lean, teich_div).
- (c) For Teichmüller t, |ghost_j(t)| = |ghost_0(t)|^(p^j), which reduces the bounds of Deep at all j with p^j·h ≤ log p to j = 0 (W/Depth.lean, IsTeich.ghost_norm, high_ghost, deep_iff); x ∈ (t, p^k) by peeling t·y off the head and dividing by p, k times (W/Depth.lean, deep_factor, deep_ideal).
- (d) Peel t off modulo p and complete by (a), φ_j moving ghost_j to ghost_0 (W/Xi.lean, generator_zero, generator); for ξ, head(−ξ) = ϖ, whose ghost_0 has norm 1/p (W/Xi.lean, head_neg_xi, xi_regular, xi_dvd, xi_ghost_ne); units by inverting a Teichmüller head and 1 + p·(…) (W/Xi.lean, unit_ghost).
- (e) The shift identity ghostwise: both sides have ghost_j equal to e_(F,p^(i+j)U)(ghost_(i+j) x) (WAction.lean, phi_e). The properties cited from PressureLawsAndTaggedPackets §1.4 are proved in the library by induction on the number of digits and on the cuts of a cell (WAction.lean, wact, ghost_e, D_support).

*Needs:* PressureLawsAndTaggedPackets §§1.3 and 1.4; Mathlib `PadicComplex`, `IsAlgClosed`, `IsUltrametricDist`, `IsPowMul`, `NormedAlgebra`.

Locators: OAI26lib WBase.lean, W/Adic.lean, W/Depth.lean, W/Xi.lean, WAction.lean (phi_e); proved in the collection's Lean development. OAI26RHE 3.4.14 (The tilt and its Witt algebra, p. 194) states that the ghosts of the Witt ring of the tilt are jointly injective, the negative ones already through their reductions modulo p; its Definition 3.76 (p. 195) states the depth ideal of (c) and that ξ generates the kernel of θ and is regular, without the surjectivity of θ. The comparison of the two rings is 2.11.

*Status:* (a)–(d) and the shift identity of (e) T2; the rest of (e) is PressureLawsAndTaggedPackets §1.4.

**Checks.**

- *Teichmüller elements are not closed under sums.* For A ≠ 0 the integer 2 = 1 + 1 has D(2) = (2 − 2^p)/p ≠ 0: −1 at p = 2. So "closed under products and shifts" in (b) cannot be strengthened to subrings.
- *The kernel of ghost_0.* ghost_0(ξ) = p − p = 0 and ghost_1(ξ) = p − p^p, of norm 1/p, so ξ satisfies the hypothesis of the first clause of (d) at j = 0 and not at j = 1. A convention with ghost_0(ϖ) = 1 would make ghost_0(ξ) = p − 1, whatever p-th root of unity ghost_(−1)(ϖ) is, so ξ would be a unit of A_inf by the last clause of (d) (|p − 1| = 1), dividing 1, whose ghost_0 is not 0.
- *Units.* 1 + ϖ is a unit of A_inf: |ghost_0(1 + ϖ)| = |1 + p| = 1, and |ghost_1(1 + ϖ)| = |1 + p^p| = 1 agrees. ϖ is not: |ghost_0(ϖ)| = 1/p, and |ghost_(−1)(ϖ)| = p^(−1/p) < 1 agrees.
- *Depth at k = 0.* Deep_0(h, x) holds for every x, and (t, p^0) is the unit ideal, as (c) asks.

### 2.5 The world rules

**Statement.** For every scene S and every prime p, the world rules (i)–(ix) of PressureLawsAndTaggedPackets §2.1 hold.

Route (T2), the library's lemma for each rule.
- (i) By 2.4(e) and PressureLawsAndTaggedPackets §1.4, ghost_j of the lifted projection is the projection of ghost_j to p^jU, and a hit through k digits is the conjunction over n < k of one-digit conditions on D^n of the projection, each the test compiled at a shift j at which p^j(h + q₁d) ≤ log p, by 2.4(c) (W/Transport.lean; W/Slope.lean).
- (ii) Restriction of the cell and of the bound (W/Slope.lean). (iii) A nonpositive depth bound is empty (W/Depth.lean, deep_nonpos).
- (iv) For hits, a shear of Meets along the slope by subdivision of the cell, the mesh law of the action (W/Mesh.lean; W/Transport.lean); for Carries, a telescoping identity expressing D-iterates of projections as words, transported by Shift (W/Carry.lean).
- (v) Closedness of vanishing and of ξ^n-divisibility under pointwise limits of profiles (W/Carry.lean), through 2.4(d).
- (vi) For a forward world and d ≥ 0, a hit at height 0 of slope d on the shell (a, pa) through k digits gives the slope filtration of every function of x modulo p^k: integers incongruent modulo p^k are separated by a unit among the D-iterates, and finite interpolation (a subring of the functions α → A_inf containing the constants contains every f such that any two labels with distinct f-values are separated by a member whose difference there is a unit) applied to the functions of slope d; then the projection of the indicator to slab_F(b) has norm at most e^(−d·a_b) (W/Digit.lean; W/Shell.lean).
- (vii) W/Slope.lean. (viii) For a forward world the functions quiet through k digits form a subring, and interpolation gives every function of the residues (W/Quiet.lean). (ix) Teichmüller lifts of the x_i, small on every slab, are quiet through one digit, and a separation argument gives every function of the residue classes (W/Quiet.lean).

*Needs:* §§1.2 and 2.4; PressureLawsAndTaggedPackets §§1.4, 1.5 and 2.1.

Locators: OAI26lib W/Rules.lean (World.worldRules), W/Transport.lean, W/Slope.lean, W/Carry.lean, W/Digit.lean, W/Shell.lean, W/Mesh.lean, W/Quiet.lean; proved in the collection's Lean development. OAI26RHE 3.4.15 (p. 196) and 3.4.17 (p. 198) lift the projections digit by digit with carries and copy digits by Lagrange indicators; the library lifts ghostwise and reads digits through D-iterates.

*Status:* T2.

**Checks.**

- *Rule (iii) at its boundary.* For h + q₁d ≤ 0 on U and a nonempty cell V ⊆ U the only depth asked is Deep_k(c, ·) with c ≤ 0, and |ghost_j(y)| ≤ 1 ≤ exp(−p^j c) holds for every y ∈ W(A); for V = ∅ every real c is admitted, and Deep_k(c, ·) holds because the projection e^W_(F,∅) is 0 and Deep_k(c, 0) holds for every c.
- *The shell of rule (vi) at p = 2.* For a = 1 the shell is the cell {1 < q₁ < 2} = slab_F(1, 2), of mass 1/2 and moment log 2; for a forward world, x : α → ℤ and d ≥ 0, a hit Hit((F, slab_F(1, 2), k), 0, d, x) bounds N_w(cut of z by slab_F(b)) by exp(−d·a_b) for every band b and every z : α → {0, 1} constant on the classes of x modulo 2^k.

### 2.11 The ghost ring as Witt vectors of a tilt

Let A be as in 2.4 with A ≠ 0, R = {a ∈ A : ‖a‖ ≤ 1} its unit ball and R♭ = lim_(x↦x^p) R/p its tilt (Mathlib `PreTilt`), with Witt vectors W(R♭) (Mathlib `WittVector`), Frobenius φ, Fontaine's map θ = `WittVector.fontaineTheta` : W(R♭) → R and θ_j = θ∘φ^j for j ∈ ℤ.

**Statement.** R is a nonzero p-torsion-free p-adically complete ring, and x ↦ (θ_j(x))_(j∈ℤ) is a ring isomorphism Θ from W(R♭) onto W(A). It carries φ to φ_1, the Teichmüller lift [b] to the Teichmüller element with ghosts (b^(p^j))♯, the Teichmüller lift [x_0] of the first digit of x to head(Θ(x)), and φ^(−1)∘δ to D, δ being the p-derivation of W(R♭) (φ(x) = x^p + p·δ(x)). For A = ℂ_p it identifies Fontaine's ring W(O_(ℂ_p)♭) (PerfectoidSpaces §P1.33) with A_inf, and the element p − [p♭], for p♭ with (p♭)♯ = p, with ξ = p − ϖ for the Teichmüller lift ϖ of p with ghost_(−n)(ϖ) = ((p♭)^(p^(−n)))♯, the p^n-th roots of p that p♭ determines.

Route (T1).
- ‖p·a‖ = ‖a‖/p in a normed ℂ_p-algebra (p is invertible in ℂ_p), so p^n·R is the closed ball of radius p^(−n): R is p-torsion-free, p-adically separated and, A being complete, p-adically complete. R contains 1 ≠ 0.
- PerfectoidQuotients §0.8 gives, for every such R, an injective ring map W(R♭) → ∏_ℤ R, x ↦ (θ_j(x))_j, carrying φ to the shift, with θ_j(x) − θ_(j−1)(x)^p = p·θ_(j−1)(δx), whose image is the set of sequences all of whose iterates under (Δy)_j = (y_j − y_(j−1)^p)/p have their entries in R. For R the unit ball, Δ is the D of PressureLawsAndTaggedPackets §1.4 and that set is W(A).
- The relation gives Θ(φ^(−1)δx) = D(Θx); θ_j([b]) = θ([b^(p^j)]) = (b^(p^j))♯ (Mathlib `WittVector.fontaineTheta_teichmuller`); x − [x_0] ∈ p·W(R♭), and head is the unique Teichmüller element congruent modulo p (2.4(b)).

Read through Θ, 2.4(a)–(b) are the Witt structure of W of a perfect ring (PrismaticCohomology §0.65; Teichmüller expansions and units as in PerfectoidSpaces §P1.16, stated there for the plus ring of a perfectoid pair); the ideal (t, p^k) of 2.4(c) is that of PerfectoidSpaces §P1.34 (Teichmüller digits below k); 2.4(d) is PerfectoidSpaces §P1.35(a)–(b) (kernels of the Frobenius twists of θ), which for A = ℂ_p is PerfectoidSpaces §P1.18 (ker θ = (p − [p♭])) with §P1.16 (Frobenius twists of primitive elements) and AInfCohomology §AI.0.1 (the kernel of θ∘φ^(−1)); the divisibility by products of powers of distinct ξ_j in A_inf, PerfectoidSpaces §P1.35(c), is, for consecutive twists without powers, the kernel of the maps θ_r of AInfCohomology §AI.0.2; and for A = ℂ_p, 4.9(a) gives explicit generators of the kernels of the evaluations ev_(j,κ) of RelativeFarguesFontaine §3.10, each of which, on the one factor on which it does not vanish, is the map θ_E of RelativeFarguesFontaine §3.1 on the ramified Witt vectors of VectorBundlesAndIsocrystals Layer 0, preceded by φ^j ⊗ id. PerfectoidQuotients §0.2 constructs, for every p-complete ring in which p is not a unit, the maps θ_r : W(R♭) → W_r(R) with θ_r([b]) = [b♯]; the tilt and θ of a complete uniform Tate ring are PerfectoidSpaces §P1.7. PressureLawsAndTaggedPackets §1.4 states W(A) without this comparison, and no route of Layers 1–4 uses it.

*Needs:* §2.4; PressureLawsAndTaggedPackets §1.4; PerfectoidQuotients §0.8; Mathlib `PreTilt`, `WittVector`, `WittVector.fontaineTheta`, `WittVector.fontaineTheta_teichmuller`.

Locators: OAI26RHE Definitions 3.64 and 3.65 (p. 187) and 3.4.14 (p. 194) define the manuscript's ring at a centre as W(B), B the tilt of the unit ball, with ghosts θ_j = θ∘φ^j, and do not describe the image of the ghosts. The library defines W(A) by ghost sequences and has no comparison.

*Status:* T1; written here, not in the collection's Lean development.

**Checks.**

- *The zero algebra.* For A = 0 the unit ball R is the zero ring, in which p is a unit: Mathlib's θ is not defined for it and PerfectoidQuotients §0.8 excludes it. Both rings are then 0, so the identification itself holds, but the clause "R is nonzero" fails; 2.11 is stated for A ≠ 0.
- *Frobenius goes to φ_1, not φ_(−1).* θ_j(φx) = θ_(j+1)(x) = ghost_j(φ_1 Θx); with ghost_0(φ_1 ϖ) = p^p (Conventions), the image of φ([p♭]) = [p♭^p] has ghost_0 equal to (p♭^p)♯ = p^p, as it must.

### Examples

The integer 2 in W(A), with D(2) = (2 − 2^p)/p; the Teichmüller lift ϖ of p and the unit 1 + ϖ; ξ, regular and generating the kernel of ghost_0; Fontaine's A_inf as A_inf, for A = ℂ_p.

### Dependencies

2.4 needs PressureLawsAndTaggedPackets §§1.3 and 1.4. 2.5 needs 1.2, 2.4 and PressureLawsAndTaggedPackets §§1.4, 1.5 and 2.1; its route is the one that needs 1.2, for the predicate Meets. 2.11 needs 2.4, PressureLawsAndTaggedPackets §1.4 and PerfectoidQuotients §0.8.

## Layer 3: places and Witt prisms

This layer collects the facts about a number field at an embedding into ℂ_p that prisms use (Frobenius elements, primes of degree one, integral weak approximation, uniformizing elements, the discriminant bound), defines Witt prisms at (v, J) with the statement PrismAPI, and proves that fine prisms exist.

### 3.6 Places

Let K be a number field and p a prime. For an embedding w : K → ℂ_p, 𝔭_w = {x ∈ O_K : |w(x)| < 1} is a prime of O_K above p, and |w(·)| is the 𝔭_w-adic absolute value normalised by |p| = 1/p (IdelicReciprocityCountsAndCyclotomicClassGroups §1.2(e)); every prime above p is 𝔭_w for some w.

**Statement.**

(a) For K Galois and v : K → ℂ_p a Frobenius at v exists; if Unram(K, p), it is unique and has order f_p; and Unram(K, p) holds if and only if e_p = 1.

(b) For every n there are a prime p > n, an embedding v : K → ℂ_p and a ring map r : O_K → ℤ/p with |v(x) − r(x)| < 1 for every x ∈ O_K, r(x) read as an integer in [0, p). For K Galois there are moreover a prime p > n and v : K → ℂ_p with Frob_v = 1.

(c) If |w(x)| ≤ 1 for every w : K → ℂ_p, some integer z with p ∤ z has zx ∈ O_K. For v : K → ℂ_p, x ∈ K with |v(x)| ≤ 1 and radii r_w > 0, some y ∈ O_K has |w(y) − w(x)| < r_w for every w : K → ℂ_p inducing the absolute value of v and |w(y)| < r_w for every other w : K → ℂ_p.

(d) For K Galois some π ∈ O_K has |w(π)| = ρ_p for every w : K → ℂ_p.

(d′) For every number field K some π ∈ O_K has 𝔭-adic valuation 1 at every prime 𝔭 of O_K above p, that is |w(π)| = p^(−1/e(𝔭_w)) for every w : K → ℂ_p, e(𝔭) the ramification index of 𝔭. For K Galois this is (d).

(e) For K Galois, if p | disc K then diffLog(K, p) ≥ (log p)/2.

(e′) For every number field K, v_p(disc K) ≥ Σ_(𝔭|p) f(𝔭)·(e(𝔭) − 1), the sum over the primes of O_K above p with their residue degrees and ramification indices. For K Galois it gives (e).

Route (T1), the applications written.
- (a) Existence: Mathlib `IsArithFrobAt.exists_of_isInvariant` gives an arithmetic Frobenius at the prime 𝔭_v, for Gal(K/ℚ) acting on O_K; such a σ maps 𝔭_v into itself and has σ(x) ≡ x^p modulo 𝔭_v, which, |v(·)| being the 𝔭_v-adic absolute value on the elements integral at 𝔭_v (IdelicReciprocityCountsAndCyclotomicClassGroups §1.2(e)), is the condition of a Frobenius at v; conversely a Frobenius at v is an arithmetic Frobenius at 𝔭_v. ArithmeticGaloisRepresentations §2.1 and IdelicReciprocityCountsAndCyclotomicClassGroups §1.1 (items 2 and 3) state the same calculus for valuation subrings: arithmetic Frobenius elements form one coset of inertia. Uniqueness at an unramified prime is Mathlib `AlgHom.IsArithFrobAt.eq_of_isUnramifiedAt`, and the order is the inertia degree by Tau Ceti `Ideal.orderOf_eq_inertiaDeg_of_isArithFrobAt`. Unram(K, p) ⟺ e_p = 1 is Mathlib `NumberField.not_dvd_discr_iff_isUnramifiedIn`, all primes above p having the ramification index e_p (Mathlib `Ideal.ramificationIdxIn`).
- (b) Infinitely many places of K have prime norm, as IdelicReciprocityCountsAndCyclotomicClassGroups §8.1(c) states; in the library this is Tau Ceti `NumberField.Chebotarev.infinite_frobeniusPrimeSet_inter_setOf_inertiaDeg_eq_one` for the trivial extension L = K and its one Frobenius class, which gives infinitely many primes of O_K of residue degree one over ℚ. Only finitely many places lie over each prime, so some place 𝔭 has prime norm p > n with p ∤ disc K; its residue field is ℤ/p, which gives r. The completion K_𝔭 is finite over ℚ_p and embeds over ℚ_p into the algebraically closed ℂ_p, and the composite v : K → ℂ_p has 𝔭_v = 𝔭 (IdelicReciprocityCountsAndCyclotomicClassGroups §1.2(e)), whence |v(x) − r(x)| < 1. For K Galois every place above p then has degree one, so the identity is a Frobenius at v, and Frob_v = 1 by the uniqueness in (a).
- (c) The first clause: x is integral at every prime above p, so the ideal of denominators {a ∈ O_K : ax ∈ O_K} lies in none of them, and its norm, an integer prime to p lying in it, is such a z. The second: for N ≥ 1, x is congruent modulo 𝔭_v^N to some x′ ∈ O_K (O_K/𝔭^N is also the quotient of the local ring at 𝔭), and the Chinese remainder theorem (Mathlib `IsDedekindDomain.exists_forall_sub_mem_ideal`) gives y ∈ O_K with y ≡ x′ modulo 𝔭_v^N and y ≡ 0 modulo 𝔭^N at the other primes 𝔭 above p; N large gives the bounds. It is the integral form of weak approximation, which AdelicAlgebraicGroups §4.1 states for the additive group.
- (d′) Choose π_𝔭 ∈ 𝔭 ∖ 𝔭² for every prime 𝔭 above p and, by the Chinese remainder theorem as in (c), y ≡ π_𝔭 modulo 𝔭² for every such 𝔭. (d) follows: for K Galois every ramification index is e_p (Mathlib `Ideal.ramificationIdxIn`), so |w(y)| = p^(−1/e_p) = ρ_p.
- (e′) |disc K| is the norm of the different 𝔇 of O_K over ℤ (Mathlib `NumberField.absNorm_differentIdeal`), and 𝔭^(e(𝔭)−1) divides 𝔇 for every prime 𝔭 above p (Mathlib `pow_sub_one_dvd_differentIdeal`, the inequality of Dedekind's different theorem); the 𝔭 are pairwise coprime and N(𝔭) = p^(f(𝔭)).
- (e) For K Galois all e(𝔭) = e_p and f(𝔭) = f_p, with g primes above p and n_K = e_p·f_p·g (Mathlib `Ideal.ncard_primesOver_mul_ramificationIdxIn_mul_inertiaDegIn`), so v_p(disc K)/n_K ≥ 1 − 1/e_p by (e′), and diffLog(K, p) ≥ (1 − 1/e_p)·log p ≥ (log p)/2 when e_p ≥ 2, that is, by (a), when p | disc K.

The library's route for (b) is elementary: a primitive integral t, whose distinct conjugates stay distinct at almost all places; mt − 1, with m a large multiple of the product of finitely many excluded primes, has every archimedean absolute value > 1, so by the product formula some place outside them divides it; there Frob_v fixes t, so Frob_v = 1 and the residue field has p elements; a field that is not Galois through its normal closure. It is of the kind of Schur's theorem on prime divisors of polynomial values (IrreducibilityCriteriaAndPrimeDivisors §6.2). The exact exponent of 𝔇 at 𝔭 is Hilbert's formula Σ_(i≥0)(#G_i − 1) for the local extension (RamificationOfCompleteDiscretelyValuedFields §3a.1), which (e′) does not need.

*Needs:* IdelicReciprocityCountsAndCyclotomicClassGroups §1.2; Mathlib `IsArithFrobAt.exists_of_isInvariant`, `AlgHom.IsArithFrobAt.eq_of_isUnramifiedAt`, `NumberField.not_dvd_discr_iff_isUnramifiedIn`, `Ideal.ramificationIdxIn`, `Ideal.inertiaDegIn`, `Ideal.ncard_primesOver_mul_ramificationIdxIn_mul_inertiaDegIn`, `IsDedekindDomain.exists_forall_sub_mem_ideal`, `NumberField.absNorm_differentIdeal`, `pow_sub_one_dvd_differentIdeal`, `PadicComplex`; Tau Ceti `Ideal.orderOf_eq_inertiaDeg_of_isArithFrobAt`, `NumberField.Chebotarev.infinite_frobeniusPrimeSet_inter_setOf_inertiaDeg_eq_one`.

Locators: OAI26lib PL/Frobenius.lean (Unram, IsFrobenius, frobeniusAt, diffLog), PL/Inertia.lean (unram_iff_padE, pad_frob_spec, pad_frob_unique, Unram.orderOf_frobeniusAt) for (a), PL/Split.lean (exists_split_galois, pad_exists_split, exists_frob_trivial) for (b), PL/Weak.lean (clear_p, weak_single) for (c), PL/Uniformizer.lean (exists_uniform_all) for (d), with PL/Basic.lean, PL/Residue.lean and PL/Product.lean for the prime and the residue field of an embedding and the product formula; SD/Different.lean for (e), there a lemma on the data of the prism construction of 3.8, which SD/Loom.lean supplies for every Galois K, v and J. (a)–(d) are proved in the collection's Lean development. OAI26RHE Definition 3.108 (Gaussian stock, p. 233) uses a completely split prime.

*Status:* (a)–(e), (d′) and (e′) T1.

**Checks.**

- *The Galois hypothesis of (e).* The cubic field ℚ(α), α³ = α + 1, has discriminant −23, and x³ − x − 1 ≡ (x − 3)(x − 10)² modulo 23, so 23 = 𝔭₁𝔭₂² with residue degrees 1. (e′) reads v_23(−23) = 1 ≥ 1·(2 − 1), with equality, and diffLog = (log 23)/3 ≈ 1.045165 < (log 23)/2 ≈ 1.567747: (e) fails for this field, which is not Galois.
- *Equality in (e).* For ℚ(√−3) and p = 3, disc = −3 and diffLog = (log 3)/2 ≈ 0.549306, the bound of (e) with equality; for ℚ(i) and p = 2, disc = −4 and diffLog = log 2 ≈ 0.693147 > (log 2)/2.
- *Uniformizing elements.* For ℚ(i) and p = 2, π = 1 + i has |w(π)| = 2^(−1/2) = ρ_2 at both embeddings; for p = 5, which splits, π = 5 works, e_5 = 1 and ρ_5 = 1/5. The variant |w(π)| = 1/p is met at p = 2 by π = 2, of valuation 2 at the ramified prime of ℚ(i): it gives no uniformizing element, and 4.10 needs π^(e_p) and p to be associates, not π and p.
- *Uniqueness needs Unram.* For ℚ(i) and p = 2 both elements of Gal(ℚ(i)/ℚ) are Frobenius elements at every v: the residue field is 𝔽_2, and complex conjugation fixes it.

### 3.7 Witt prisms

Let K be a number field, v : K → ℂ_p and J ∈ ℤ. The *shifts* are the integers j ≤ J (`Shift`); the *nodes* are the pairs i = (j, σ) of a shift and σ ∈ Gal(K/ℚ), with shift(i) = j and colour(i) = σ (`Node`, which `Suggested.lean` states for every field K in the lowest universe).

**Definition.** A *prism at (v, J)* consists of a local domain R in the lowest universe, with maximal ideal m_R; an element u ∈ R; a real μ; a ring map map : R → A_inf; naturals e_j and elements Ξ_j ∈ R for the shifts j; elements β(i) of T = R ⊗_ℤ O_K and naturals c(i, k) for the nodes i, k. Put ζ_j = ghost_j ∘ map : R → ℂ_p, eval_(j,σ) : T → ℂ_p the ring map x ⊗ a ↦ ζ_j(x)·v(σa), U = u ⊗ 1 and q = #(R/m_R). In `Suggested.lean` these data form `PrismData`, with `PrismData.ζ`, `PrismData.eval`, `PrismData.U` and `PrismData.q`, map being a ring map into the sequences ℤ → ℂ_p with values in A_inf (Conventions), and a prism is `Prism`. The conditions are:
- *the base:* q > 1; p and u are prime elements of R, neither divides the other, and m_R = (p, u);
- *the mesh:* μ > 0; map(u) is Teichmüller with |ghost_0(map(u))| = e^(−μ); e_j > 0 and e_j·μ = p^(−j)·log p for every shift j;
- *lifting:* every v(x) with x ∈ K and |v(x)| ≤ 1 lies in ζ_j(R), for every shift j;
- *the Eisenstein elements:* Ξ_j = p·a − u^(e_j)·b for units a, b of R, and Π_σ β(j, σ) = Ξ_j ⊗ 1;
- *the branches:* each β(i) is a nonzerodivisor of T; β(i) divides x if and only if eval_i(x) = 0; β(i) divides neither U nor p; every x with |eval_i(x)| = 1 is invertible modulo β(i); and #T/(β(i), U) = q;
- *the overlaps:* for i ≠ k some unit a of R has β(i) | β(k) − U^(c(i,k))·(a ⊗ 1); c is symmetric and c(i, i) = 0; (Σ_τ c((j, σ), (j, τ)))·μ = p^(−j)·diffLog(K, p) for every node (j, σ); and Σ_τ c((j, σ), (j′, τ)) = e_(max(j,j′)) for shifts j ≠ j′;
- *colours of overlapping branches:* if c(i, k) > 0 and shift(k) = shift(i) + m with m ∈ ℕ, then |v(colour(k)x) − v(colour(i)x)^(p^m)| < 1 for every x ∈ K with |v(colour(i)x)| ≤ 1, and, if Unram(K, p), colour(k) = Frob_v^m·colour(i); if c(i, k) > 0, then |v(colour(k)x)| = |v(colour(i)x)| for every x ∈ K;
- *the discriminant:* if not Unram(K, p), then diffLog(K, p) ≥ (log p)/2.

**Definition.** *PrismAPI* (`PrismAPI`) is the conjunction of:
- *fine:* for every Galois number field K, every v : K → ℂ_p, every J ∈ ℤ and every ε > 0 there is a prism at (v, J) with μ < ε;
- *local fractions:* for every number field K, every v : K → ℂ_p and every x ∈ K with |v(x)| ≤ 1 there are a, b ∈ O_K with |v(a)| = 1 and ax = b.

**Statement (consequences).** For a prism at (v, J): each β(i) is a prime element of T; eval_i(β(k)) ≠ 0 for i ≠ k; every integer prime to p is a unit of R; and if Unram(K, p), then c((j, σ), (j, τ)) = 0 for all σ, τ, and c((j, σ), (j′, Frob_v^m·σ)) = e_(j′) for shifts j < j′ = j + m.

Route (T1).
- β(i) is prime: T is nontrivial (eval_i is a ring map to a field), β(i) is not a unit since it does not divide p, and β(i) | xy ⟺ eval_i(xy) = 0 ⟺ eval_i(x) = 0 or eval_i(y) = 0.
- eval_i(β(k)) = eval_i(U)^(c(i,k))·ζ(a), with eval_i(U) ≠ 0 because β(i) ∤ U and a a unit.
- An integer n prime to p lies outside m_R = (p, u): n and p are coprime in ℤ, so 1 = an + bp would put 1 in m_R.
- At an unramified prime diffLog(K, p) = 0, so the sum over τ vanishes and every c((j, σ), (j, τ)) is 0. For j < j′ = j + m, a positive c((j, σ), (j′, τ)) forces τ = Frob_v^m·σ, so the sum over τ, which is e_(j′), is that one term.

*Needs:* §§2.4 and 3.6; PressureLawsAndTaggedPackets §1.4; Mathlib `IsLocalRing`, `TensorProduct`, `NumberField.RingOfIntegers`, `Nat.card`.

Locators: OAI26lib Prism.lean (PrismRaw, WPrism, PrismAPI, WPrism.beta_prime, WPrism.eval_beta_ne_zero, WPrism.nat_unit, WPrism.c_unram, WPrism.c_unram_lt).

*Status:* definitions; the consequences T1.

**Checks.**

- *The rationals.* For K = ℚ the nodes are the shifts and diffLog(ℚ, p) = 0; the sums of overlaps say c(j, j) = 0, as c(i, i) = 0 asks, and c(j, j′) = e_(max(j,j′)) for j ≠ j′.
- *The mesh is consistent across shifts.* e_j·μ = p^(−j)·log p forces e_(j−1) = p·e_j, and then |ζ_j(u)|^(e_j) = e^(−p^j·μ·e_j) = 1/p = |p|, the balance that puts Ξ_j in the kernel of ζ_j. For p = 3, e = 2 and μ = (log 3/2)·3^(−4): e_j = 3^(4−j)·2, and e_j·μ = 3^(−j)·log 3 at j = 4, 2, 0, −1 (≈ 0.013563, 0.122068, 1.098612, 3.295837).
- *Overlaps are the mesh of the later shift.* In the same prism (e_0 = 162, e_1 = 54), for j = 0 and j′ = 1: |ζ_0(u)|^(e_1) = 3^(−1/3) ≈ 0.693361 > 1/3, so |ζ_0(Ξ_1)| = |ζ_0(u)|^(e_1) and the overlap is e_1 = e_(max(0,1)); for j = 1 and j′ = 0: |ζ_1(u)|^(e_0) = 1/27 < 1/3, so |ζ_1(Ξ_0)| = 1/3 = |ζ_1(u)|^(e_1), again e_1. The variant e_(min(j,j′)) = e_0 would ask |ζ_0(Ξ_1)| = |ζ_0(u)|^162 = 1/3, whereas it is 3^(−1/3).

### 3.8 The prism statement holds

**Statement.** PrismAPI holds (`prismAPI`).

Route (T2).
- *Local fractions:* by 3.6(c), choose a ∈ O_K close to 1 at the w inducing the absolute value of v and small at the other w above p, so that ax is integral above p, then multiply by an integer prime to p (3.6(c), first clause) to make it integral (SD/Prism.lean, prismAPI).
- *Fine,* for K Galois, with f = f_p and e = e_p:
  1. Base is the φ_f-fixed subring of A_inf, a local principal ideal domain with prime p; R = Base[X] localised at (p, X), with u = X, is a noetherian local domain with m_R = (p, u) (SD/Base.lean; SD/Surface.lean).
  2. A marker: t ∈ O_K with ℚ(t) = K and c ∈ A_inf with φ_f(c) = c, |ghost_0(c) − v(t)| = ρ_p and |Π_σ(ghost_0(c) − v(σt))| = |p|, built from a ∈ O_K whose conjugates σa stay within distance < 1 of a at v exactly for σ in the inertia group, the root z of z^(p^f) = z within ρ_p of v(a) (a contraction), its φ_f-periodic lift c, a uniformizing element π of 3.6(d), and a primitive t close to a^(p^f) + π at every embedding (SD/Marker.lean).
  3. D ≥ J with μ = (log p/e)·p^(−D) < ε; a Teichmüller s with ghost_0(s) = v(t) − ghost_0(c) (2.4(b)); and map : R → A_inf the identity on Base with u ↦ φ_(−D)(s) (SD/Loom.lean; SD/Surface.lean).
  4. e_j = p^(D−j)·e; mark_j = u^(p^(D−j)) + a_j with ζ_j(mark_j) = v(t); β(j, σ) = mark_j ⊗ 1 − 1 ⊗ σ^(−1)(t); Ξ_j with Π_σ β(j, σ) = Ξ_j ⊗ 1, generating the kernel of ζ_j in the Eisenstein form (SD/Loom.lean; SD/Strand.lean).
  5. Divisibility by β(i) is vanishing of eval_i; regularity, units and the residue count; the overlap c(i, k) is the exponent with β(i) | β(k) − U^c·unit; symmetry, the sums over another shift and the Frobenius coupling (SD/Nodes.lean).
  6. The overlaps of one shift sum to the discriminant: ρ_j^(Σ_(σ,τ) c((j,σ),(j,τ))) = |disc K|_p, with ρ_j = |ζ_j(u)|, by the determinant of the evaluations of an integral basis; and the bound of 3.6(e) for ramified p through the inertia group (SD/Different.lean).
  7. SD/Prism.lean assembles the prism.

Under the comparison of 2.11, Base is W(𝔽_(p^f)), the digits of a φ_f-fixed Witt vector lying in 𝔽_(p^f); R → A_inf plays the part of the Breuil–Kisin prism W[[u]] → A_inf of PrismaticCohomologyPartIII §7.12, with a polynomial ring localised at (p, u) for the power series and a primitive element of K close to a uniformizing element for the uniformizer; and the discriminant bound is 3.6(e). The overlap numbers, with all shifts at once, are the collection's own.

*Needs:* §§2.4, 3.6 and 3.7; Mathlib `IsDedekindDomain.exists_forall_sub_mem_ideal`, `NumberField.discr`.

Locators: OAI26lib SD/Prism.lean (prismAPI), SD/Base.lean, SD/Surface.lean, SD/Strand.lean, SD/Marker.lean, SD/Loom.lean (Loom, Loom.fine), SD/Nodes.lean, SD/Different.lean; proved in the collection's Lean development. OAI26RHE 3.4.16 (Branches over a number field, p. 197) decomposes O_K ⊗ ℤ_p into local factors W[T]/E with branch factors T − [t]; the library's prism keeps all shifts j ≤ J, overlap numbers and a mesh μ < ε.

*Status:* T2.

**Checks.**

- *The mesh of the construction.* With μ = (log p/e)·p^(−D) and e_j = p^(D−j)·e, e_j·μ = p^(−j)·log p at every shift, as 3.7 asks; for p = 3, e = 2 and D = 4 these are the values of the Check of 3.7, with μ = (log 3/2)·3^(−4) ≈ 0.006782, and larger D gives smaller μ.

### Examples

The rationals, whose prisms have one node per shift; ℚ(i) at p = 2, with ρ_2 = 2^(−1/2), π = 1 + i and diffLog = log 2; the cubic field of discriminant −23, where the bound of 3.6(e) fails.

### Dependencies

3.6 needs IdelicReciprocityCountsAndCyclotomicClassGroups §1.2. 3.7 needs 2.4, 3.6 and PressureLawsAndTaggedPackets §1.4. 3.8 needs 2.4, 3.6 and 3.7.

## Layer 4: branch kernels, the tag rule and layer structures

This layer computes the kernels of the branch maps of W(A) ⊗ O_K through a prism, proves the tag rule and WAPI, and constructs layer structures on W(A) ⊗ O_K for forward worlds at every prime.

### 4.9 Branch kernels, the tag rule and WAPI

**Statement.**

(a) Let K be Galois, P a prism at (v, J), i a node and A as in 2.4. The kernel of the ring map W(A) ⊗_ℤ O_K → A, x ⊗ a ↦ ghost_(shift i)(x)·v(colour(i)a), is generated by the image of β(i) under map ⊗ id, its n-th power by the image of β(i)^n, and a product of powers of the images of distinct β(i) divides an element x if and only if each of the powers does.

(b) Under PrismAPI, the tag rule of PressureLawsAndTaggedPackets §2.1 holds at every scene and every prime.

(c) Under PrismAPI, WAPI holds.

(d) WAPI holds.

Route (T2 for (a)–(c); (d) T1 from (c) and 3.8).
- (a) The image of Ξ_j in W(A) is a nonzerodivisor and generates the kernel of ghost_j: by Ξ_j = p·a − u^(e_j)·b the head of the image of −Ξ_j has ghost_j of norm 1/p, and 2.4(d) applies (W/Branch.lean, WPrism.Xi_regular, WPrism.Xi_dvd). Let x lie in the kernel at i = (j, σ) and c = Π_(τ≠σ) β(j, τ). Every evaluation y ⊗ a ↦ ghost_j(y)·v(τa), τ ∈ Gal(K/ℚ), kills the image of c·x; for K Galois each coordinate of an element of W(A) ⊗ O_K in an integral basis has as ghost_j a combination of these evaluations, with coefficients v(τd), d in the trace-dual basis. So each coordinate is divisible by the image of Ξ_j, that is, the image of Ξ_j ⊗ 1 = c·β(i) divides the image of c·x, and the image of c, a nonzerodivisor, is cancelled (Over/Embeddings.lean; W/Branch.lean, WPrism.overMap_beta_dvd, WPrism.branch_eq, WPrism.mem_branch_pow). Products of powers: induction on the set of nodes, cancelling the image of β(i)^m, at which eval_k does not vanish for k ≠ i (3.7, consequences; W/Branch.lean, WPrism.beta_cancel, WPrism.prod_overMap_beta_dvd).
- (b) Take a prism at J = 0 with μ < 1; β(0, 1)^n has cofactor c in Ξ_0^n ⊗ 1, so a tag of order n is ξ^n-divisibility of every coordinate, in an integral basis of O_K, of the projection of map(c)·signal, using 2.4(d) for ξ and Ξ_0; Carries transports ξ^n-divisibility of projections coordinate by coordinate (W/Tag.lean, Carries.tag, tagRules).
- (c) 2.5 and (b) (W/Rules.lean, wapi_of_prism).
- (d) (c) with 3.8; the library has no declaration for (d) and makes this composition inside proofs (EllipticRank/Production.lean, production).

*Needs:* §§2.4, 2.5, 3.7 and 3.8; PressureLawsAndTaggedPackets §§1.4, 1.5 and 2.1; Mathlib `TensorProduct`, `NumberField.RingOfIntegers.basis`, `Algebra.traceForm`.

Locators: OAI26lib W/Branch.lean, Over/Embeddings.lean, W/Tag.lean (World.tagRules), W/Rules.lean (wapi_of_prism), EllipticRank/Production.lean; (a)–(c) proved in the collection's Lean development, (d) their composition with 3.8. OAI26RHE 3.4.16 (p. 197) transports tags by the same cofactor argument.

*Status:* (a)–(c) T2; (d) T1 from (c) and 3.8.

**Checks.**

- *One node.* For K = ℚ, T = R, β(j) = Ξ_j and (a) at the node j is 2.4(d) for t = map(Ξ_j): ghost_j(map Ξ_j) = 0, and |ghost_j(head(−map Ξ_j))| = |ζ_j(u)|^(e_j) = 1/p.
- *Order 0.* The tag of order 0 always holds (PressureLawsAndTaggedPackets §1.5), and so does its transport in (b): the 0-th power of an ideal is the unit ideal.

### 4.10 Layer structures and Local

Let p be a prime, K a number field, w a world at p on a finite set α (PressureLawsAndTaggedPackets §1.5) with algebra A, and π ∈ O_K, r ∈ ℕ. The maps e^W_(F,U) ⊗ id act on W(A) ⊗_ℤ O_K, and signal(f) ∈ W(A) ⊗ O_K for f : α → O_K is that of PressureLawsAndTaggedPackets §1.4.

**Definition (at 2).** For p = 2, a *layer structure* (π, r, w) is a sequence of ideals L_n of W(A) ⊗ O_K with:
- L_0 is everything, L_(n+1) ⊆ L_n and L_m·L_n ⊆ L_(m+n);
- each L_n is stable under e^W_(F,U) ⊗ id for every frame F and cell U;
- *step:* (1 ⊗ π)x ∈ L_(n+1) if and only if x ∈ L_n; and 2 ∈ L_r;
- *strictness:* x ∈ L_n and x² ∈ L_(2n+1) imply x ∈ L_(n+1);
- *saturation:* if n ≥ 1 and nx ∈ L_i for all i, then x ∈ L_i for all i;
- *silence:* for f : α → O_K, the projections of signal(f) to all positive cells of all frames lie in every L_n if and only if Quiet(f);
- *decoding:* for k ∈ ℕ, if they lie in L_(kr) and f(a) ≡ f(b) modulo 2^k in O_K implies f(a) = f(b), then Quiet(f);
- *padding:* if f, z : α → O_K, z takes values in {0, 1}, π | f(a) or 2 | f(a) for every a, v : K → ℂ_2 and b is a band with 2a_b < b_b, then Tag(F, slab_F(b), v, 1, f + z) for every frame F implies Quiet(z);
- constant maps are Quiet, and a map into a product is Quiet if each coordinate is.

*Local* is the statement: for every Galois number field K there are π ∈ O_K and r ≥ 1 such that every forward world at 2 on a finite set, over any scene, has a layer structure (π, r, w).

**Definition (every prime).** A *layer structure at p* (π, r, w) is a sequence of ideals L_n of W(A) ⊗ O_K with the clauses above, with p in place of 2 in step and decoding, with strictness in the form "for every m ≥ 2, x ∈ L_n and x^m ∈ L_(mn+1) imply x ∈ L_(n+1)", and with padding for v : K → ℂ_p, "π | f(a) or p | f(a)", and every band with p·a_b ≤ b_b. *Local_p* is the statement Local with layer structures at p for forward worlds at p. A layer structure at 2 is a layer structure (π, r, w) as defined for p = 2 above: its strictness at m = 2 is the clause there, and its padding asks less of the band.

**Statement.**

(a) Local holds, with π as in 3.6(d) at p = 2 and r = e_2.

(b) For every prime p, Local_p holds, with π as in 3.6(d) at p and r = e_p. At p = 2 it gives (a).

Route (T2).
- Let H_k = {x ∈ W(A) : Deep_k(h, x) for some h > 0}, an ideal, N_w = ⋂_k H_k and Q = W(A)/N_w. p is a nonzerodivisor of Q; the shift passes to an automorphism of Q with x^(p^n) ≡ φ_n(x) modulo p; and integers prime to p are units of Q, through A_inf (2.4(d)) (W/Quiet.lean; W/Tint.lean, noise, regular_p, shift_residue).
- L_n is the preimage of π^n·(Q ⊗ O_K) (W/Layers.lean, layer). In Q ⊗ O_K, with e = e_p and f = f_p: if a, b ∈ O_K, a ≠ 0, have |w(b)| ≤ |w(a)| for every w : K → ℂ_p, then 1 ⊗ a divides 1 ⊗ b, some integer z prime to p, a unit of Q, having zb/a ∈ O_K (3.6(c)); so π^e and p divide each other, π is a nonzerodivisor, and π divides 1 ⊗ (b^(p^f) − b) for b ∈ O_K, the residue fields above p having p^f elements; hence x^(p^f) ≡ (φ_f ⊗ id)(x) modulo π for every x, and iterating, x^(p^(fk)) ≡ (φ_f ⊗ id)^k(x) modulo π. If π | x^m with m ≥ 1, then π | x^(p^(fk)) for p^(fk) ≥ m, so π | (φ_f ⊗ id)^k(x) and, φ_f ⊗ id being an automorphism that fixes 1 ⊗ π, π | x (W/Tint.lean, dvd_over, Uniform.pow_dvd_p, Uniform.dvd_residue, Uniform.dvd_shift, Uniform.dvd_of_sq, Uniform.strict, at every p, for m = 2). These steps are elementary and hold for every p-torsion-free ring with such an automorphism and such units in place of Q; they give the step, p ∈ L_e and strictness.
- Saturation by regularity of the integers in Q ⊗ O_K; stability by 2.4(e), projections preserving each Deep_k (W/Layers.lean, stable, Uniform.saturated).
- x ∈ L_(ke) if and only if its coordinates in an integral basis of O_K lie in H_k, and x lies in every L_n if and only if its image in Q ⊗ O_K is 0 (W/Layers.lean, Uniform.level, Uniform.all_layer); silence and decoding from these and rule (viii) of 2.5 (W/Layers.lean, Uniform.silence, Uniform.decode).
- Padding through quietness read on one shell: a family g fixed by every shift whose projections to slab_F(b), for a band with b_b ≥ p·a_b, lie in H_k for every frame is quiet through k digits (W/Layers.lean, hush_shell, Uniform.pad). Constant maps and products by separation (W/Quiet.lean; W/Layers.lean, quiet_pi).
- The library's lemmas above are stated at every prime p, except the assembly, which it makes at p = 2 (W/Layers.lean, layers, encoderLocal), with π from PL/Uniformizer.lean (exists_uniform_all) and r = e_2. (b) is the same assembly at p, with strictness for every m ≥ 2 as in the second step.

*Needs:* §§2.4, 2.5 and 3.6; PressureLawsAndTaggedPackets §§1.4, 1.5 and 2.1; Mathlib `TensorProduct`, `NumberField.RingOfIntegers.basis`.

Locators: OAI26lib Sharp/Layers.lean (Encoder.Layers, Encoder.Local), W/Tint.lean, W/Layers.lean (encoderLocal); (a) proved in the collection's Lean development. OAI26RHE Definition 3.117 (Level in the power lemma, p. 246) takes, for the levels of its power lemma, a ring in which an element T is a nonzerodivisor dividing P with reduced quotient, divisibility by the powers of T being stable under the projections: the counterpart of a layer structure. Its Definition 3.76(2) (p. 195) and 3.4.14 (p. 194) state that the quotient by the ideal of positive digits is again a Witt ring; the library works modulo the elements of positive depth through every number of digits.

*Status:* definitions; (a) T2; (b) T2, written here from the library's lemmas at every prime.

**Checks.**

- *The rationals at 2.* For K = ℚ, e_2 = 1 and π = 2 (|2| = 1/2 = ρ_2): L_n is the preimage of 2^n·Q, step says 2x ∈ L_(n+1) ⟺ x ∈ L_n, and 2 ∈ L_1.
- *ℚ(i) at 2.* e_2 = 2, π = 1 + i and r = 2: 2 = −i·(1 + i)² lies in L_2, and for A ≠ 0 not in L_3, 2 not being a unit of Q (the head of 1 − 2y is 1, of depth 0). With r = e_2, L_(kr) is the preimage of 2^k·(Q ⊗ O_K), π^(e_2) and 2 being associates, which is what decoding compares with residues modulo 2^k.
- *Strictness and nilpotents.* In 𝔽_2[ε]/(ε²) with layers ε^n, the element ε has ε² = 0 in every layer but ε ∉ L_2: strictness is the reducedness that the quotient Q ⊗ O_K/π has and this ring lacks.

### Examples

The layers 2^n of K = ℚ at p = 2; the layers (1 + i)^n of ℚ(i) at 2, with r = 2; the tag rule at order 0.

### Dependencies

4.9 needs 2.4, 2.5, 3.7, 3.8 and PressureLawsAndTaggedPackets §§1.4, 1.5 and 2.1; its clause (d) is the one that needs 3.8. 4.10 needs 2.4, 2.5, 3.6 and PressureLawsAndTaggedPackets §§1.4, 1.5 and 2.1.

## Downstream consumers

A citation "§n" or "§n(x)" of this roadmap in the other parts of the family refers to the section with minor id n (Conventions). The last item but one names the library's own assemblies.
- *PressureLawsAndTaggedPacketsPartIV* is to build its setup with the pressure laws from arenas (1.1(c), 1.2(b)), and to use Frobenius elements (3.6(a)), prisms with their consequences (3.7) and branch kernels with WAPI (4.9(a), 4.9(c)).
- *PressureLawsAndTaggedPacketsPartV* is to take PrismAPI and Local in its gate step (3.7, 3.8, 4.10).
- *PressureLawsAndTaggedPacketsPartX* is to use 2.4(b)–(c), 2.4(e), 3.7, 3.8, 4.9(a), 4.9(b) and 4.10; *PressureLawsAndTaggedPacketsPartXII* 3.7, 3.8 and 4.9.
- *ActivationOfProjectedProductsPartIII* is to use the windows of 1.2(a); *ActivationOfProjectedProductsPartIV* 1.1, 1.1(c), 1.2, the arena of a pool and its quotes (1.3), 2.4(b)–(c) and 4.9(d).
- *SimultaneousArithmeticRealization* (its Parts I–V) is to use 3.7, 3.8, 4.9(a), 4.9(c) and 4.9(d); *RestrictionSpacesOfStations* (its Parts I–VI) 3.6, 3.6(a), 3.7 and 3.8; *InterpolationAtRetainedPlaces* (its Parts III–V) 3.7, 3.8, 4.9(c) and 4.9(d).
- The library's EllipticRank/Production.lean composes 3.8 and 4.9(c); DeskTheory/Laws.lean consumes arenas, and Sharp/Gates.lean consumes Local.
- Roadmaps that need compactness of norm profiles of normed algebras with projections on cells may cite 1.1, and roadmaps that work with embeddings of number fields into ℂ_p may cite 3.6.

## Scope and ownership

This roadmap owns:
- signal models over every normed field, realizable functions, their least upper bounds along filters and their compactness (1.1);
- windows and tests of an arena, Valid, Meets, Slabs, Stable, tents, the structure of an arena and Arenas (1.2);
- pools, implementing tapes and quotes as the library has them, the arena of a pool, arenas from chip agreement and from modular prices (1.3);
- the adic structure of the ring of two-sided ghost sequences, heads, depth ideals, divisibility by ξ and by Teichmüller-type elements, units of A_inf and the shift identity for lifted projections (2.4);
- the instance of the world rules at every scene and prime (2.5);
- the comparison of W(A) with the Witt vectors of the tilt of its unit ball (2.11);
- Frobenius elements at an embedding into ℂ_p, primes of degree one with residue maps, integral weak approximation at the embeddings above p, uniformizing elements above p and the discriminant bound (3.6);
- Witt prisms with branch elements and overlap numbers, PrismAPI and its consequences (3.7), and PrismAPI itself (3.8);
- branch kernels of W(A) ⊗ O_K, the tag rule, WAPI (4.9), layer structures at every prime, Local and Local_p (4.10).

It cites and does not restate:
- scenes, frames, cells and slabs (PressureLawsAndTaggedPackets §1.1), Λ with mass and moment (its §1.2), signal models over ℂ_p, symbols and words (its §1.3), W(A), ghosts, D, Deep, A_inf, ξ, the lifted projections with their laws, signal and the branch maps (its §1.4), worlds, Hit, Quiet, Tag and Carries (its §1.5), and Shift, the world rules, the tag rule and WAPI as statements (its §2.1);
- sites, core, shift, Step and Mix (PressureLawsAndTaggedPacketsPartII §1.1), configurations and their operations (its §1.2), the cost class (its §1.3), means (its §1.4), engines and chip agreement (its §1.5), modular prices of a scene (its §1.13) and costs with chip agreement from modular prices (its §3.11);
- reduced products of normed algebras and the passage of norm properties (MetricUltraproductsOfNormedRings Layers 1 and 2) and the profiles of reduced products (its §§4.2 and 4.3);
- the Gaussian width (ArithmeticTensorProductFormula §1.1);
- places above a prime and the primes of prime norm (IdelicReciprocityCountsAndCyclotomicClassGroups §§1.2 and 8.1), with the calculus of Frobenius elements at valuation subrings (its §1.1 and ArithmeticGaloisRepresentations §2.1);
- the tilt, θ, Witt vectors of perfect rings, primitive elements, the kernels of Frobenius twists of θ and ramified Witt vectors (PerfectoidSpaces §§P1.7, P1.16, P1.18 and P1.33, PerfectoidQuotients §0.2, PrismaticCohomology §0.65, AInfCohomology §§AI.0.1 and AI.0.2, RelativeFarguesFontaine §3.1, VectorBundlesAndIsocrystals Layer 0), for the comparison of 2.11;
- the Breuil–Kisin and A_inf prisms (PrismaticCohomologyPartIII §7.12), compared with Witt prisms in 3.8; Schur's theorem (IrreducibilityCriteriaAndPrimeDivisors §6.2), Hilbert's formula for the different (RamificationOfCompleteDiscretelyValuedFields §3a.1) and weak approximation (AdelicAlgebraicGroups §4.1), compared in 3.6.

Four general statements through which 2.11 reads its comparison are stated in their own roadmaps: the ghost map of Witt vectors of a tilt (PerfectoidQuotients §0.8), Teichmüller digits and the ideals ([a], p^k) (PerfectoidSpaces §P1.34), the kernels of the Frobenius twists of θ beyond perfectoid rings with the coprimality of distinct ξ_j (PerfectoidSpaces §P1.35), and the branch kernels of A_inf ⊗ O_K (RelativeFarguesFontaine §3.10). Only 2.11 uses them.

Already in the library: arithmetic Frobenius elements with their uniqueness at unramified primes (Mathlib `IsArithFrobAt.exists_of_isInvariant`, `AlgHom.IsArithFrobAt.eq_of_isUnramifiedAt`) and their order (Tau Ceti `Ideal.orderOf_eq_inertiaDeg_of_isArithFrobAt`), infinitely many primes of residue degree one (Tau Ceti `NumberField.Chebotarev.infinite_frobeniusPrimeSet_inter_setOf_inertiaDeg_eq_one`), the discriminant criterion of unramifiedness (Mathlib `NumberField.not_dvd_discr_iff_isUnramifiedIn`), Dedekind's different theorem in the form used (Mathlib `pow_sub_one_dvd_differentIdeal`, `NumberField.absNorm_differentIdeal`), the Chinese remainder theorem in Dedekind domains (Mathlib `IsDedekindDomain.exists_forall_sub_mem_ideal`) and Fontaine's θ on W(R♭) (Mathlib `WittVector.fontaineTheta`).

Boundaries:
- The local worlds, evaluation algebras, taps, fences and probe tapes of the route of 1.3 are the library's, named by locator; they are not stated here, and ActivationOfProjectedProductsPartIV is to state the local worlds.
- A test here is not a test of PressureLawsAndTaggedPackets §1.6, a prism here is not a prism of PrismaticCohomologyPartIII §7.12, and the prisms of ActivationOfProjectedProductsPartIV and the arenas of HyperfiniteLengthCategoriesPartVI are other objects.
- The setup with the pressure laws built from arenas, harvest, rebates and coupons belong to PressureLawsAndTaggedPacketsPartIV; the gate step that consumes Local belongs to PressureLawsAndTaggedPacketsPartV and PressureLawsAndTaggedPacketsPartX.
- The Downstream consumers and the Scope and ownership of PressureLawsAndTaggedPackets group the parts of the family under other names: there a PressureLawsAndTaggedPacketsPartII would prove the world rules, the tag rule, the pressure laws, harvest, rebates and Gaussian coupons, and a PressureLawsAndTaggedPacketsPartIII engines, the coarse input and the packet estimates. This roadmap follows the numbering of the family in twelve parts, in which its Part III holds WAPI, arenas, prisms and layer structures: of the interfaces of PressureLawsAndTaggedPackets it proves that of its §2.1 alone, and engines, the coarse input and the packet estimates (its §§2.10–2.12) belong to the later parts.
- PrismAPI (fine) and 4.9(a) are stated for Galois K: the colours of a prism are Gal(K/ℚ), and the route uses the ramification index, residue degree and residue count common to all nodes.

## Exact supplier contracts

### From Mathlib

- `PadicComplex` (ℂ_p, with |p| = 1/p), `IsAlgClosed`, `IsUltrametricDist`, `IsPowMul`, `NormedAlgebra`, `Ultrafilter`, `Filter.limsup`, `isCompact_univ_pi`, `isCompact_iff_ultrafilter_le_nhds` (1.1); `UniformSpace.Completion` (the library's route of 1.1).
- `NumberField.RingOfIntegers`, `NumberField.RingOfIntegers.basis`, `NumberField.discr`, `TensorProduct`, `IsLocalRing`, `Nat.card`, `Algebra.traceForm` (3.7, 4.9, 4.10).
- `IsArithFrobAt.exists_of_isInvariant` (an arithmetic Frobenius exists for a finite group acting on a ring with invariants the base), `AlgHom.IsArithFrobAt.eq_of_isUnramifiedAt` (two arithmetic Frobenius elements at an unramified prime agree), `NumberField.not_dvd_discr_iff_isUnramifiedIn` (p ∤ disc K exactly when p is unramified in O_K), `Ideal.ramificationIdxIn`, `Ideal.inertiaDegIn`, `Ideal.ncard_primesOver_mul_ramificationIdxIn_mul_inertiaDegIn` (g·e·f = [L : K] in a Galois extension), `IsDedekindDomain.exists_forall_sub_mem_ideal` (the Chinese remainder theorem for powers of distinct primes), `NumberField.absNorm_differentIdeal` (the norm of the different is |disc K|), `pow_sub_one_dvd_differentIdeal` (P^(e−1) divides the different when P^e divides pO) (3.6, 3.8).
- `PreTilt`, `WittVector`, `WittVector.fontaineTheta` (θ : W(R♭) → R for a p-adically complete ring R), `WittVector.fontaineTheta_teichmuller` (θ([x]) = x♯) (2.11).

### From Tau Ceti

- `Ideal.orderOf_eq_inertiaDeg_of_isArithFrobAt`: in a Galois extension of number fields, an arithmetic Frobenius at an unramified prime has order the inertia degree (3.6(a)).
- `NumberField.Chebotarev.infinite_frobeniusPrimeSet_inter_setOf_inertiaDeg_eq_one`: for a Galois extension L/K of number fields, every conjugacy class of Gal(L/K) is the Frobenius class of infinitely many primes of O_K of residue degree one over ℚ; for L = K, infinitely many primes of O_K have prime norm (3.6(b)).

### From TauCetiRoadmap.PressureLawsAndTaggedPackets

- §1.1: scenes, frames F with momentum spaces M_F = ℝ ⊕ E, q₁, site_F, slab_F(b), cells and cuts, positive and horizontally bounded cells.
- §1.2: Λ on M_F, mass(U) = Λ(U) and moment(U) = ∫_U q₁ dΛ, with mass(slab_F(b)) = 1/a − 1/b and moment(slab_F(b)) = log(b/a).
- §1.3: signal models over ℂ_p (complete ultrametric power-multiplicative with ‖1‖ ≤ 1, projections e_(F,U) contracting on cells, with the laws identity, zero, cut, intersection, unit, products and tandem), symbols, words and evaluation; 1.1 extends the definition to every normed field.
- §1.4: W(A) = {x : ℤ → A : every iterate of δ has entries of norm ≤ 1}, ghost_j, D, Teichmüller elements, Deep_k, A_inf = W(ℂ_p), Teichmüller lifts ϖ of p, ξ = p − ϖ, the lifted projections e^W_(F,U) with ghost_j ∘ e^W_(F,U) = e_(F,p^jU) ∘ ghost_j, preserving W(A), satisfying the laws of §1.3 over A_inf and with D preserving the elements they fix; wval, branch(v, j) and signal(f).
- §1.5: worlds at p (signal models with a symbol), proj, N_w, labels, Hit, forward worlds, QuietThrough, Quiet, Tag and Carries.
- §2.1: Shift, the world rules (i)–(ix) at a scene and a prime, the tag rule for Galois K, and WAPI, their conjunction at every scene and prime.

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartII

- §1.1: sites ℝ × Y, core, shift_r, site_F, Step(x, y, d) and Mix_t of sites.
- §1.2: configurations of records and sensors on a set of labels, validity, holding, record, sensor, mask, pull_g, prod, shift_m, Mix_t, rangeLog; sensors with plus_z and minus_z.
- §1.3: costs C over (S, K), with C_fin((p, v))(c) the cost of a valid c at a finite place.
- §1.4: means on a set (normalised, additive, homogeneous, monotone between bounded functions).
- §1.5: engines over a set of row names at an embedding, tapes of extras, and chip agreement of costs with an embedding K → ℂ_p.
- §1.13: modular prices of a scene.
- §3.11(c): for every scene with modular prices and every number field K, costs over (S, K) with chip agreement at every ring map K → ℂ_p.

### From TauCetiRoadmap.MetricUltraproductsOfNormedRings

- §1.2: the reduced product ∏_F E_i along a filter, with ‖[x]‖ = limsup_F ‖x_i‖; §1.4: it is complete when the factors are; §1.5: maps induced by families uniform on bounded sets, computed coordinatewise.
- §2.1: reduced products of normed rings; §2.2: of modules and algebras over a fixed ring of scalars; §2.3: bounded additive maps with constants C_i induce maps of norm ≤ limsup C_i; §2.5: ‖1‖ ≤ 1, ultrametricity, power-multiplicativity and identities pass to reduced products along every filter.
- §4.2: the profile of a reduced product of structures is the limsup of the profiles; §4.3: the ultrafilter argument that makes a class closed under ultraproducts up to profile have a compact set of profiles.

### From TauCetiRoadmap.ArithmeticTensorProductFormula

- §1.1: the Gaussian width w(s) = √(2π)·∫ max_(x∈s) ⟨g, x⟩ dγ(g) of a finite nonempty subset of a finite-dimensional inner product space, w(∅) = 0, so that w({0, e}) = ‖e‖.

### From TauCetiRoadmap.ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups

- §1.1 (items 2 and 3): Frobenius elements at a valuation subring and their calculus (compared in 3.6(a)).
- §1.2(e): an embedding of a number field into a p-adic normed field defines a prime 𝔭_v = {x : |v(x)| < 1} whose valuation is equivalent to that of v.
- §8.1(c): infinitely many places of a number field have prime norm (compared in 3.6(b), whose route takes the Tau Ceti form of this fact).

### From TauCetiRoadmap.ArithmeticGaloisRepresentations

- §2.1: decomposition and inertia groups and arithmetic Frobenius elements, one coset of inertia (compared in 3.6(a)).

### From TauCetiRoadmap.AdelicAlgebraicGroups, IrreducibilityCriteriaAndPrimeDivisors and RamificationOfCompleteDiscretelyValuedFields

- AdelicAlgebraicGroups §4.1 (weak approximation), IrreducibilityCriteriaAndPrimeDivisors §6.2 (Schur's theorem) and RamificationOfCompleteDiscretelyValuedFields §3a.1 (the different and Hilbert's formula) are compared in 3.6; no route uses them.

### From TauCetiRoadmap.PerfectoidSpaces, PrismaticCohomology, AInfCohomology, VectorBundlesAndIsocrystals and PrismaticCohomologyPartIII

- PerfectoidSpaces §P1.7 (the tilt and θ of a complete uniform Tate ring), §P1.16 (primitive elements, Teichmüller expansions in the plus ring, Frobenius twists), §P1.18 (the kernel of Fontaine's θ is generated by a primitive element of degree one), §P1.33 (A_inf = W(O_C♭)); PrismaticCohomology §0.65 (Witt vectors of perfect rings are p-torsion-free and p-adically complete with W(B)/p = B); AInfCohomology §§AI.0.1 and AI.0.2 (the kernel of θ∘φ^(−1) and of the finite maps θ_r); VectorBundlesAndIsocrystals Layer 0 (ramified Witt vectors); PrismaticCohomologyPartIII §7.12 (the Breuil–Kisin and A_inf prisms). All are compared in 2.11 and 3.8; no route uses them.
- PerfectoidSpaces §P1.34: for a perfect ring P of characteristic p, a ∈ P and k ∈ ℕ, the elements of W(P) whose Teichmüller digits x_0, …, x_(k−1) lie in aP form the ideal ([a], p^k) (read in 2.11 as the ideal of 2.4(c)).
- PerfectoidSpaces §P1.35: for C complete algebraically closed nonarchimedean of residue characteristic p, A_inf(C) = W(O_C♭), ξ_j = φ^(−j)(p − [p♭]) and R ≠ 0 a p-torsion-free p-adically complete O_C-algebra that is p-root closed in R[1/p] (the unit ball of a nonzero algebra A as in 2.4 over C is one): ker θ_j = ξ_j·W(R♭) and ξ_j is a nonzerodivisor of W(R♭); t ∈ A_inf(C) with θ_j(t) = 0 generates ker θ_j exactly when |θ_j([t_0])| = |p|; in A_inf(C), distinct ξ_i and ξ_j generate distinct prime ideals, a product of powers of distinct ξ_j divides x exactly when each power does, and A_inf(C)/(ξ_i, ξ_j) ≅ O_C♭/(p♭)^(p^(−max(i,j))) (read in 2.11 as 2.4(d) and as the divisibility by products of 4.9(a)).

### From TauCetiRoadmap.PerfectoidQuotients

- §0.2: for a p-complete ring R in which p is not a unit, the maps θ_r : W(R♭) → W_r(R) with θ_r([b]) = [b♯], through W(R♭) = lim_F W_r(R) (compared in 2.11).
- PerfectoidQuotients §0.8: for a nonzero p-torsion-free p-adically complete ring R with tilt R♭, the ghost map x ↦ (θ_j(x))_(j∈ℤ), θ_j = θ∘φ^j with θ Mathlib's `WittVector.fontaineTheta`, is an injective ring map W(R♭) → ∏_ℤ R carrying φ to the shift, with θ_j(x) − θ_(j−1)(x)^p = p·θ_(j−1)(δx), whose image is the set of sequences all of whose iterates under (Δy)_j = (y_j − y_(j−1)^p)/p have their entries in R (the route of 2.11).

### From TauCetiRoadmap.RelativeFarguesFontaine

- §3.1: the kernel of θ_E for a local field E and an untilt is principal, generated by a primitive element π − a[ϖ], and regular (compared in 2.11).
- RelativeFarguesFontaine §3.10: for C as in PerfectoidSpaces §P1.35 and a number field K, A_inf(C) ⊗_ℤ O_K is the product, over the primes 𝔭 above p and the embeddings τ of residue fields, of the ramified Witt vectors A_inf(C) ⊗_(W(k_𝔭),τ) O_(K_𝔭); each evaluation ev_(j,κ) : x ⊗ a ↦ θ_j(x)·κ(a), for a ring map κ : K → C, maps onto O_C with kernel generated by one nonzerodivisor of the one factor on which it does not vanish; and the product of the kernels of the ev_(j,κ) over all κ is generated by ξ_j ⊗ 1 (compared in 2.11 with 4.9(a) for A = ℂ_p).

## References

- [OAI26RHE] OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, OpenAI Math Release preprint, December 19, 2026 edition (repository openai/math, folder preprints/The-Riemann-hypothesis-for-elliptic-curves-over-Q-and-their-symmetric-powers-December-19-2026, paper.pdf). Machine-written, not peer reviewed. Cited by printed numbers: Definition 3.12 (p. 118); Definitions 3.64 and 3.65 (p. 187); 3.4.10 (p. 188) to 3.4.13 (p. 192), with the paragraph "Outer limits" of 3.4.12 (p. 192); 3.4.14 (p. 194); Definition 3.76 (p. 195); 3.4.15 (p. 196); 3.4.16 (p. 197); 3.4.17 (p. 198); Definition 3.108 (p. 233); Definition 3.117 (p. 246).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI/NumberTheory, commit 25d68c0 (Lean 4 with Mathlib; machine-written, not refereed). Consulted as text for definitions and routes; the sections name the files and declarations under RankCircuits, and EllipticRank/Production.lean and EllipticRank/Apex/Bank/FromScene.lean as consumers.
