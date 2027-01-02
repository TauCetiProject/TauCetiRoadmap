# Roadmap: restriction spaces of stations, part III: consequences of the pages and the contracts of rebasing

**Summary.** The result this roadmap ultimately serves is the rank identity for elliptic curves over ℚ that RankAndOrderOfVanishing states: for every elliptic curve E over ℚ, a meromorphic continuation of the L-series of E has order at s = 1 equal to the rank of E(ℚ). Through the same family it also serves two results stated given named inputs, that every zero of the completed L-function of such a curve lies on the line Re s = 1 (ZerosOfEllipticLFunctions) and that Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness); all three are reached through RestrictionSpacesOfStationsPartVI, whose headline gives every fair boat a printing whose plates satisfy the nine pages, the gauge law and the air page, and through InterpolationAtRetainedPlaces and RestrictionToSynchronizedIntervals, which apply the consequences derived here and prove or assume the contracts stated here. This part, the third of six, derives what the pages give for arbitrary station plates and states the contracts of rebasing field by field.

The objects are those of the first two parts of the family. Station parameters (RestrictionSpacesOfStations) carry an internal Galois number field K, a hyperfinite set of lanes, scales u < G ≤ sharp of the hyperreals, a menu of internal primes and two hypernaturals n and T. Station plates (RestrictionSpacesOfStationsPartII) add a lane wire in a cold length category at G, sections V(x) indexed by widths x, cold objects X(s) of slots s, hot sections at the primes of the menu, and a printing: section maps, evaluations ev(s, x) : V(x) → X(s), branch actions, restrictions, and flights between lattice modes at an internal prime. The nine pages of that part are lists of laws for these operations. Here every page is a hypothesis, named in each statement that uses it; nothing else is assumed of a printing.

The headline theorems:

- *Evaluation below and above the critical width.* If the plates satisfy the section page and the cold page, x is a width, I is a G-small internal index type and (s_i) is a legal family of pairwise apart live slots, then the product of the evaluations V(x) → Π_i X(s_i) is injective when res x ≤ Σ_i res μ_(s_i) and surjective when Σ_i res μ_(s_i) ≤ res x, sums and residues being taken at G. In particular one evaluation ev(s, x) is injective when x ≤ μ_s and surjective when μ_s ≤ x, up to errors tiny at G.
- *Tolls and gap bills.* For station parameters, a slot s and a prime p of the menu, the toll toll(s, p), the fare of the exponents that clear the separated and the ratio lattice options at p, is at most s.t·(2·diff(p) + 3·log p) up to an error tiny at G, diff(p) being the local different of the station field at p. If the plates satisfy the flight page, then for every two lattice modes m and m′ the mode m, twisted by the gap bill of (s, p, m, m′), flies into m′.
- *Inertia at an embedding into ℂ_p.* For a Galois number field K, a prime p and a ring map v : K → ℂ_p, the automorphisms σ of K with |v(σx) − v(x)| < 1 whenever |v(x)| ≤ 1 are as many as the ramification index of p in K, and p does not divide the discriminant of K if and only if the identity is the only such σ.

Layer 0 also records the elementary laws of the local differents: for every number field K, diffLog(K, p) = v_p(disc K)·log p/[K : ℚ] is nonnegative, vanishes at the primes prime to the discriminant, and the sum over any finite set of primes containing the primes of the discriminant is log|disc K|/[K : ℚ]. Layer 2 states the contracts of rebasing (grid actions, column bills, quotes and the raw sale, synchronised and good cuts, rooted and watered plates, spans and their rebased sheets, rolling families with their soundness, and the gain law, the mesh law and the upgrade) as definitions with the exact constants that later roadmaps prove or assume; its only theorems are three elementary consequences of the definitions.

HyperfiniteLengthCategories and its Parts II and III supply internal types, transfer, legality, scales, residue fields, residue sums and the calculus of length categories; RestrictionSpacesOfStations and RestrictionSpacesOfStationsPartII supply every object of station parameters and plates, and the pages; PressureLawsAndTaggedPacketsPartIII supplies the places of number fields, with Unram and diffLog; Mathlib supplies ramification and inertia groups of Dedekind extensions.

## How to read the build

Layer 0 is classical algebraic number theory for number fields, with the Galois hypothesis for the inertia criterion: inertia at an embedding into ℂ_p and the local differents. Layer 1 derives, section by section, what the pages give for arbitrary plates: scalars and clearing denominators (1.1), integrality at a prime and coherence (1.2), section maps under the section page (1.3), branch actions under the cold page (1.4), evaluation below and above the critical width (1.5), and flights, tolls and gap bills under the flight page (1.6). Layer 2 states the contracts of rebasing: grids (2.7), column masks and bills (2.8), quotes and carts (2.9), synchronised cuts (2.10), good cuts, totality, boundedness and mesh sales (2.11), rooted and watered plates with spans and their rebased sheets (2.12), and rolling families with the three laws (2.13). Inside the roadmap, 1.2 uses 0.14 and 1.1, 1.4 uses 1.1, 1.5 uses 1.3 and 1.4, and 1.6 uses 1.2; no statement of Layer 2 uses a section of Layers 0 and 1, the operations Layer 2 names being those of a printing, and inside Layer 2, 2.9 uses 2.8, 2.10 uses 2.7, 2.11 and 2.12 use 2.7, 2.9 and 2.10, and 2.13 uses 2.7 and 2.9–2.12; 0.14, 1.1, 1.3, 2.7 and 2.8 use no other section of this roadmap.

## Conventions

- **Numbering.** The other parts of this family and the roadmaps that use it cite this roadmap by the short references §1–§13, with clause letters. Section n of that numbering is section k.n here, k being its layer, and clause letters and numbered sub-clauses are kept: §6(d) is 1.6(d), §12(b)(2) is 2.12(b)(2), §13(d)(6) is 2.13(d)(6).

  | Cited as | Here | Subject |
  | --- | --- | --- |
  | §§1–6 | 1.1–1.6 | scalars and clearing; integrality at a prime and coherence; section maps; branch actions; evaluation; flights, tolls and gap bills |
  | §§7–13 | 2.7–2.13 | grids; column masks and bills; quotes, carts and the raw sale; synchronised cuts; good cuts, totality, boundedness and mesh sales; rooted and watered plates, spans, rebased sheets; rolling families and the laws of rebasing |
  | — | 0.14 | inertia at an embedding into ℂ_p and the local differents of a number field |

  The clauses 1.1(b′), 1.2(c′), 2.12(f) and 2.13(f) are general or derived statements beside the clauses that carry the family's numbering. The inertia criterion at an embedding, on which 1.2(c′) rests, is 0.14(a)(iii); 1.2(c′) itself has no sub-clauses.
- **Citations of the family.** Every roadmap is cited by the ids its headings carry. The family cites RestrictionSpacesOfStations and RestrictionSpacesOfStationsPartII by short references §n(x); section n of that numbering is the section k.n of the layer k that holds it, with its clause letters and numbered clauses:

  | Roadmap | Cited by the family as | Id here |
  | --- | --- | --- |
  | RestrictionSpacesOfStations | §§1–7; §§8–10; §§11–13; §§14–16; §§17–19 | §§1.1–1.7; §§2.8–2.10; §§3.11–3.13; §§4.14–4.16; §§5.17–5.19 |
  | RestrictionSpacesOfStationsPartII | §§1–6; §7; §§8–16; §§17–18; §§19–20 | §§1.1–1.6; §2.7; §§3.8–3.16; §§4.17–4.18; §§5.19–5.20 |

  So the section page, the cold page and the flight page, cited by the family as Part II §§8, 9 and 10, are RestrictionSpacesOfStationsPartII §§3.8, 3.9 and 3.10, and the clause the family cites as Part I §19(c) is RestrictionSpacesOfStations §5.19(c). HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII are cited by their section ids: for instance the residue map is HyperfiniteLengthCategoriesPartII §2.6 and rank–nullity HyperfiniteLengthCategoriesPartIII §3.12(c). Unram and diffLog are defined in the Conventions of PressureLawsAndTaggedPacketsPartIII, and its places are PressureLawsAndTaggedPacketsPartIII §3.6.
- **Needs lines and Dependencies.** The needs line of a section names the sections of this roadmap, of PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartIII and IdelicReciprocityCountsAndCyclotomicClassGroups, and the Mathlib declarations that it uses. The sections of RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartII, HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII that a section uses are listed, section by section, in the Dependencies of its layer, and its route cites each of them at the step that uses it.
- **Station parameters and plates.** z is station parameters (RestrictionSpacesOfStations §1.7(d)) or plates (RestrictionSpacesOfStationsPartII §2.7), plain or not, as each section says. K is the internal station field of z (Galois, internally totally complex; RestrictionSpacesOfStations §§1.5 and 1.7(b)), Gal its internal Galois group, L the lanes, mat the internal type of L × L matrices over K, G = z.G, R = R_G the residue field at G with res : ℝˢ → R and val : R → ℝˢ (HyperfiniteLengthCategoriesPartII §2.6), B = res(bar), and unit the unit of the motor. "p in the menu" means that p belongs to the hyperfinite set of primes of z; "an embedding at p" is an element of the internal type of ring maps K → ℂ_p. home(x) is the internal logarithmic house of RestrictionSpacesOfStations §1.5; ht, price, htB and priceB are the sizes of RestrictionSpacesOfStationsPartII §1.2(b): the row heights and clearing prices of RestrictionSpacesOfStations §1.5, there already divided by n. ord(s) is the order m(n) = ⌈n·s.t⌉ of a slot s (RestrictionSpacesOfStations §1.6(a)).
- **Orders of magnitude.** x ≲ y and x ≈ y are x ≤ₐ y and x =ₐ y at v(sharp); x ≲_G y and x ≈_G y are the same relations at v(G) (HyperfiniteLengthCategoriesPartII §1.1). Since G ≤ sharp, an element tiny at sharp is tiny at G (HyperfiniteLengthCategoriesPartII §1.2(d)), so x ≲ y gives x ≲_G y. Widths, wide widths, live, dyadic and plus slots, and the scales u, d, basic, bigger, floorWide, slotCap, loft and ledge are those of RestrictionSpacesOfStationsPartII §§1.1 and 5.19(a).
- **Letters.** Two matrices or families are written A and A′ (B is res(bar)). Lattice modes are m, m′, m″ (n is the hypernatural of z). The cold restriction X(s) → X(t) of RestrictionSpacesOfStationsPartII §2.7 is written resX(s, t), so that res alone is the residue map. A real bounding a guard in 2.7 is κ (u is a scale of z). Quotes are c, carts f, grid actions g, grid matrices M and N, spans b = (U₀, U₁) (L is the set of lanes), rolling families Φ (r is a scale of z) and quote sheets Ψ. The value of a scale is always written v(G); v alone is an embedding or the liner of the sheets.
- **Pages and classes are hypotheses.** SectionPage, ColdPage, FlightPage, PlusPage and AirPage (RestrictionSpacesOfStationsPartII §§3.8–3.10 and 5.19), Pages and PricePage (RestrictionSpacesOfStationsPartII §§3.16 and 3.13), the class Rooted of 2.12(b) and the smallness of the index type Quota of 2.9(a) are hypotheses wherever they occur, named in each statement. The one hypothesis of a deep kind is that of 1.2(c), the clause of the class PlaceAPI that its route uses; 1.2(c′) removes it.
- **Index types and legality.** Index types I of hyperfinite products and of carts are internal types of the lowest universe, as in HyperfiniteLengthCategoriesPartIII; "G-small" is HyperfiniteLengthCategoriesPartII §2.7(d). Every operation of a printing is legal in all its arguments (RestrictionSpacesOfStationsPartII §2.7), and a family built by composing legal operations with legal families is legal (HyperfiniteLengthCategories §§4.9(d) and 4.11); the routes do not repeat this.
- **Junk values.** x/0 = 0 in R and in ℝˢ; res x = 0 when x is not moderate at G; step(p, x) is the natural ceiling ⌈x·n/log p⌉, which is 0 for x ≤ 0 (RestrictionSpacesOfStationsPartII §1.2(d)).
- **Constants of Layer 2.** The consumers of Layer 2 prove and use its contracts with exactly these constants, taken from the sequences Slack_i, Ej_j = 2^(Ejbits_j) and their scales SlackS_i, EjS_j of HyperfiniteLengthCategoriesPartII §5.14(d)–(e).

  | Constant | Value | Where |
  | --- | --- | --- |
  | the cart index type Quota | [2^(Ejbits_14)], of internal cardinality Ej_14 | 2.9(a) |
  | the quote mesh | quoteMesh = Slack_590000000 | 2.9(a)–(b), (d) |
  | the sheet bound | Slack_580000000 | 2.9(d), 2.13(d)(2), (4) |
  | the accuracies | Slack_600000000 (mesh sales, paying); Ej_12 (saturation, watering, minting, the gain law) | 2.9(c), 2.11(d), 2.12(c)–(d), 2.13(c) |
  | the slack of a bought family | 1/Ej_0 | 2.9(b) |
  | mesh parameters | K0 ≥ 10^9; bar moderate at SlackS_600000000 | 2.12(a) |
  | the factors | 1/100 (target), 1/10^8 (cashBound), 1 (limit), 50 (paying), 1/10^4 (the mesh law) | 2.9(b), 2.11(d), 2.12(d), 2.13(d)(3) |
  | the scales of rebasing | G = EjS_17 and G ≤ EjS_54 for rooted plates; sharp = EjS_54 for rebased sheets | 2.12(b), (e) |
- **Witnesses of the conventions.**
  - *Inertial at v.* For K = ℚ(i) and p = 2, complex conjugation c is inertial at every embedding v : ℚ(i) → ℂ_2: an x = a + bi with |v(x)| ≤ 1 has a, b ∈ ℤ_2, so |v(c x) − v(x)| = |2b| ≤ 1/2. At p = 3, c maps the prime (3) to itself but c(i) − i = −2i has |v(−2i)| = 1, so c is not inertial at 3. The relation is membership in the inertia group, not in the decomposition group (0.14(a)).
  - *Twists and fares.* twist(m, e) adds e to the shift of m (RestrictionSpacesOfStationsPartII §1.6(b)), and fare(p, e) = e·log p/n. Multiplication by powMat(p, −1) = scalar(1/p) flies from twist(m, 1) to m (1.6(b)) and not from m to m, since |v(1/p)| = p > 1 at every embedding at p and 1.6(a) makes flying from m to m the same as integrality at p.
  - *The two relations ≲ and ≲_G.* If G < sharp, then x = 1/v(sharp) is tiny at G (v(sharp) exceeds every standard power of v(G)) but not at sharp, so x ≲_G 0 holds and x ≲ 0 fails: ≲ implies ≲_G, and not conversely.
- **Statuses and the formal library.** Each section carries a status. *T1*: the route written is complete from Mathlib, the cited sections of the named roadmaps and earlier sections. *Definitions*: the section defines and proves nothing beyond what it says is T1. OAI26lib is the formal library of the repository openai/math at commit 25d68c0; its locators are paths under lean/OAI/NumberTheory, abbreviated Rect = RankCircuits/Rectangle, Place = RankCircuits/Place, Dense = EllipticRank/Dense, Rebase = EllipticRank/Rebase and Desk = EllipticRank/Desk, followed by declaration names in plain type. The statements of 1.1–1.6 other than 1.1(b′) and 1.2(c′), the statement 2.9(e), 0.14(a) and the three laws of 0.14(b) have declarations with closed proof terms there, 1.2(c) with the class PlaceAPI in place of the inertia criterion; 1.1(b′), 1.2(c′), 2.12(f) and 2.13(f) are this roadmap's. OAI26lib closes inequalities among scales by tactics that display none; each one a route uses is written out. OAI26TSF (the manuscript on Tate–Shafarevich groups) and OAI26BSD (the manuscript on elliptic curves over ℚ) are cited by printed number and page; their statements are compared, never used. All three texts are machine-written and unrefereed.
- **Formal statements.** The companion Lean file states the headline theorems of 0.14 against the pinned Mathlib: the predicate "inertial at v" (`IsInertialAt`), 0.14(a)(ii) (`card_isInertialAt_eq_ramificationIdxIn`) and 0.14(a)(iii) (`not_dvd_discr_iff_forall_isInertialAt_eq_one`), with Unram written out as p ∤ disc K. The laws of 0.14(b) follow from the factorisation of |disc K| in a few lines and are stated in the README only. The statements of Layers 1 and 2, among them the headline theorems 1.5(e)–(g) and 1.6(d)–(f), are about station parameters, plates, internal types, scales and length categories, which neither Mathlib nor Tau Ceti has at the pins; the module docstring of the companion file names them as not statable, and the file imports no roadmap's file.

## Layer 0: Ramification at an embedding into ℂ_p

This layer states, for number fields, with the Galois hypothesis for the inertia criterion, the two classical facts that the coherence of local families and the local differents of a station field rest on: inertia read at an embedding into ℂ_p, and the factorisation of the discriminant into local differents.

### 0.14 Inertia at an embedding and the local differents of a number field

Let K be a number field, n_K = [K : ℚ], p a prime and v : K → ℂ_p a ring map, ℂ_p being Mathlib's `PadicComplex` with |p| = 1/p. An automorphism σ of K is *inertial at v* if |v(σx) − v(x)| < 1 for every x ∈ K with |v(x)| ≤ 1. The set 𝔭_v = {x ∈ O_K : |v(x)| < 1} is a prime of O_K above p, and |v(·)| induces the 𝔭_v-adic valuation, so that {x ∈ K : |v(x)| ≤ 1} is the localisation of O_K at 𝔭_v (IdelicReciprocityCountsAndCyclotomicClassGroups §1.2(e)). Unram(K, p) means that p does not divide disc K, diffLog(K, p) = v_p(disc K)·log p/n_K, and R_K = log|disc K|/n_K (PressureLawsAndTaggedPacketsPartIII, Conventions; PressureLawsAndTaggedPackets, Conventions).

These classical facts belong with the places of number fields, at the end of PressureLawsAndTaggedPacketsPartIII Layer 3 (places and Witt prisms); they are stated here for number fields, with the Galois hypothesis for the inertia criterion, in a section of their own.

**Statement.**

(a) Let K be Galois over ℚ, with group Gal(K/ℚ). (i) σ ∈ Gal(K/ℚ) is inertial at v if and only if σ lies in the inertia group of 𝔭_v, the σ with σ(x) − x ∈ 𝔭_v for every x ∈ O_K (Mathlib `Ideal.inertia`). (ii) That group has order e_p, the ramification index of p in K. (iii) Unram(K, p) holds if and only if the identity is the only element of Gal(K/ℚ) inertial at v.

In the companion Lean file the predicate is `IsInertialAt`, (ii) is stated as `card_isInertialAt_eq_ramificationIdxIn`, the number of automorphisms inertial at v being the ramification index of the ideal pℤ in O_K, and (iii) as `not_dvd_discr_iff_forall_isInertialAt_eq_one`.

(b) For every number field K and every prime p: diffLog(K, p) ≥ 0; diffLog(K, p) = 0 if Unram(K, p); and R_K = Σ_(p∈s) diffLog(K, p) for every finite set s of primes that contains every prime dividing disc K. R_K is the logarithm of the root discriminant |disc K|^(1/n_K) (Mathlib `NumberField.rootDiscr`).

*Route (T1).*
- (a)(i) Every x ∈ O_K has |v(x)| ≤ 1. If σ is inertial at v, then for x ∈ O_K the element σx − x lies in O_K with |v(σx − x)| < 1, so in 𝔭_v. Conversely let σ lie in the inertia group, and let x ∈ K have |v(x)| ≤ 1; write x = a/b with a, b ∈ O_K and b ∉ 𝔭_v (the localisation above). Then σb − b ∈ 𝔭_v gives σb ∉ 𝔭_v, so |v(b·σb)| = 1, and σx − x = ((σa − a)·b − a·(σb − b))/(b·σb) has numerator in 𝔭_v; so |v(σx − x)| < 1.
- (a)(ii) is Mathlib `Ideal.card_inertia_eq_ramificationIdxIn` for ℤ ⊆ O_K, the group Gal(K/ℚ) and the prime 𝔭_v above (p), the residue fields being finite.
- (a)(iii) The identity is the only inertial element if and only if the inertia group is trivial, by (i), that is, by (ii), if and only if e_p = 1, which is Unram(K, p) (PressureLawsAndTaggedPacketsPartIII §3.6(a)). The same criterion with the inertia groups of the primes above p in place of the automorphisms inertial at v is Tau Ceti `Ideal.isUnramifiedIn_iff_forall_inertia_eq_bot` (with `Ideal.isUnramifiedAt_iff_inertia_eq_bot_of_isMaximal` at one prime) together with Mathlib `NumberField.not_dvd_discr_iff_isUnramifiedIn`; what (a) adds to it is the reading at an embedding, (i).
- (b) D = disc K is a nonzero integer (Mathlib `NumberField.discr_ne_zero`), so v_p(D) ≥ 0 with equality when p ∤ D, and log p > 0. |D| = Π_(p | D) p^(v_p(D)) (Mathlib `Nat.prod_factorization_pow_eq_self` at |D|), so log|D| = Σ_(p | D) v_p(D)·log p (Mathlib `Real.log_nat_eq_sum_factorization`); the primes of s that do not divide D contribute 0. Divide by n_K.

Inertia groups of a Galois extension and the equality of their order with the ramification index are classical (Milne, Algebraic Number Theory, §7 "Ramification groups" with Theorem 7.58, pp. 130–131, for the local inertia group defined by |σα − α| < 1, and Proposition 8.10 with the diagram after it, pp. 139–140, for its global reading); so is Dedekind's theorem that p ramifies exactly when it divides the discriminant (Milne, Theorem 3.35, p. 60). OAI26lib proves (a) in Place/Inertia.lean (padInertia, mem_padInertia, card_padInertia, unram_iff_padE, unram_iff_inertia) and the laws of (b) in Place/API.lean (diffLog_nonneg, Unram.diffLog_eq, cofinite_unram, rdLog_sum), reading the sum off its product formula for ℚ at the discriminant (Place/Product.lean, rat_product_formula). (a)(iii) is the field unram_iff of OAI26lib's Prop-valued class PlaceAPI, which its theorem placeAPI proves (Place/Complete.lean).

*Needs:* IdelicReciprocityCountsAndCyclotomicClassGroups §1.2; PressureLawsAndTaggedPacketsPartIII §3.6; PressureLawsAndTaggedPackets (Conventions); Mathlib `PadicComplex`, `Ideal.inertia`, `Ideal.mem_inertia`, `Ideal.card_inertia_eq_ramificationIdxIn`, `Ideal.ramificationIdxIn`, `NumberField.discr`, `NumberField.discr_ne_zero`, `NumberField.rootDiscr`, `Nat.prod_factorization_pow_eq_self`, `Real.log_nat_eq_sum_factorization`, `padicValInt`, `Real.log`.

*Status:* T1.

**Checks.**

- *A ramified and a split prime.* For K = ℚ(i), disc K = −4 and e_2 = 2. At p = 2 complex conjugation is inertial at every v (Conventions), so the inertia group has the two elements of Gal(K/ℚ), as (ii) asks, and (iii) holds with 2 | 4. At p = 5 = (2 + i)(2 − i) and v with 𝔭_v = (2 + i), conjugation sends 2 + i to 2 − i, and (2 − i) − (2 + i) = −2i has |v(−2i)| = 1: only the identity is inertial, and 5 ∤ 4.
- *Inertia, not decomposition.* The plausible variant "σ preserves |v(·)|", which defines the decomposition group of 𝔭_v, breaks (iii): at p = 3 in ℚ(i) conjugation preserves |v(·)| (the prime (3) is inert) but is not inertial (Conventions), and 3 ∤ 4.
- *The Galois hypothesis of (a).* For the cubic field K = ℚ(α), α³ = α + 1, disc K = −23 and 23 = 𝔭₁𝔭₂² ramifies, but the automorphism group of K is trivial, so the identity is the only inertial automorphism: (iii) fails without "Galois".
- *Values of (b).* For ℚ(i): diffLog(K, 2) = 2·log 2/2 = log 2 ≈ 0.693147 and R_K = log 4/2 = log 2. For ℚ(√−3): diffLog(K, 3) = (log 3)/2 ≈ 0.549306 = R_K. For K = ℚ: disc = 1, every diffLog vanishes and R_ℚ = 0, the empty sum. The sum needs every prime of the discriminant: for ℚ(i) and s = {3, 5} it gives 0 ≠ log 2.

### Examples

ℚ(i) at p = 2 and at p = 5, ℚ(√−3) at p = 3 and the non-Galois cubic of discriminant −23 are computed in the Checks of 0.14.

### Dependencies

0.14 uses IdelicReciprocityCountsAndCyclotomicClassGroups §1.2 for the prime 𝔭_v and the valuation ring of |v(·)|; PressureLawsAndTaggedPacketsPartIII §3.6 for Unram ⟺ e_p = 1, with the definitions of Unram and diffLog in the Conventions of PressureLawsAndTaggedPacketsPartIII; PressureLawsAndTaggedPackets (Conventions) for R_K; and Mathlib. It uses no section of the family's other suppliers.

## Layer 1: Consequences of the pages for arbitrary plates

This layer derives what the pages give for every plates, and what station parameters give before any page: scalar matrices and clearing denominators, integrality and coherence at a prime with the local differents of the station field, the functoriality of the section maps, branch actions and evaluation at the cold slots, and the flights between lattice modes with their tolls and gap bills.

### 1.1 Scalars and clearing denominators

Let z be station parameters (RestrictionSpacesOfStations §1.7), x, y, b ∈ K and A ∈ mat. For a branch family A (an internal map Gal → mat) and x ∈ K, x·A is the family σ ↦ x·A_σ.

**Statement.**

(a) scalar(1) = 1, scalar(0) = 0, scalar(x + y) = scalar(x) + scalar(y), scalar(−x) = −scalar(x) and scalar(xy) = scalar(x)·scalar(y). scalar(x)·A = x·A = A·scalar(x). scalar(x) is Full if x ≠ 0. For a branch family A, vert(scalar(x))·A = x·A = A·vert(scalar(x)). OK(scalar(x)) holds if and only if x is integral; ht(scalar(x)) = home(x)/n; and home(x) ≥ 0.

(b) For every branch family A some integral b ≠ 0 has OkB(b·A), home(b)/n ≤ priceB(A) + 1/n and htB(b·A) ≤ priceB(A) + 1/n. For every A ∈ mat some integral b ≠ 0 has OK(b·A), home(b)/n ≤ price(A) + 1/n and ht(b·A) ≤ price(A) + 1/n. For every x ∈ K some integral b ≠ 0 has bx integral, home(b)/n ≤ price(scalar(x)) + 1/n and home(bx)/n ≤ price(scalar(x)) + 1/n.

(b′) Let r ∈ ℝˢ. If r > priceB(A) for a branch family A, some integral b ≠ 0 has OkB(b·A), home(b)/n ≤ r and htB(b·A) ≤ r. If r > price(A) for A ∈ mat, some integral b ≠ 0 has OK(b·A), home(b)/n ≤ r and ht(b·A) ≤ r. If r > price(scalar(x)) for x ∈ K, some integral b ≠ 0 has bx integral, home(b)/n ≤ r and home(bx)/n ≤ r. (b) is the case r = priceB(A) + 1/n, price(A) + 1/n, price(scalar(x)) + 1/n, as n > 0.

*Route (T1).*
- (a) Transfer (HyperfiniteLengthCategories §2.5) of (x·1)(y·1) = (xy)·1 and (x·1)A = xA = A(x·1) for square matrices on a finite set, of the injectivity of w ↦ xw for x ≠ 0, and pointwise for branch families. If x·1 is integral, so is its diagonal entry x at a lane, L being nonempty (RestrictionSpacesOfStations §1.7(c)). Each row of σ(x·1) has the single nonzero entry σ(x), so the row height of x·1 is log⁺ max_σ |σx|, the logarithmic house of x (RestrictionSpacesOfStations §1.1); divide by n. home ≥ 0 by transfer of log⁺ ≥ 0.
- (b′) priceB(A) = total(A)/n, the common clearing price of the family divided by n (RestrictionSpacesOfStationsPartII §1.2(b)), and Gal is internally finite and nonempty (RestrictionSpacesOfStations §1.5). Since total(A) < n·r, the transfer of RestrictionSpacesOfStations §1.2(c) gives one b clearing every A_σ at n·r: b ≠ 0 is integral, every b·A_σ is integral, the house of b and the row height of every b·A_σ are at most n·r; divide by n. The second claim is the first for vert(A): b·vert(A) = vert(b·A), priceB(vert A) = price(A), OkB(vert A) ⟺ OK(A) and htB(vert A) = ht(A) (RestrictionSpacesOfStationsPartII §1.2(c)). The third is the second for scalar(x), with b·scalar(x) = scalar(bx) and (a).

OAI26lib states (a) and (b) in Rect/Scalar.lean (scalar_one, scalar_zero, scalar_add, scalar_neg, scalar_mul, scalar_mul_matrix, matrix_mul_scalar, scalar_comm, full_scalar, vert_scalar_mul, scalar_commB, ok_scalar_iff, ht_scalar_eq, home_nonneg, clearB, clear, clear_scalar); (b′) is this roadmap's.

*Needs:* Mathlib `Matrix.scalar`, `Matrix.smul_eq_diagonal_mul`, `Matrix.smul_eq_mul_diagonal`.

*Status:* T1.

**Checks.**

- *The house is logarithmic and capped below.* For the standard station field ℚ(i) and x = 1/2, every row of scalar(1/2) has ℓ¹ norm 1/2, so ht(scalar(1/2)) = log⁺(1/2)/n = 0 = home(1/2)/n; the uncapped log max_σ |σx| = −log 2 would give a negative height, which home ≥ 0 excludes.
- *A clearing scalar.* For ℚ(i) and x = 1/2 the integral b with b/2 integral are the elements of 2·ℤ[i], and the nonzero ones have houses at least log 2; b = 2 attains it, so price(scalar(1/2)) = (log 2)/n, and b = 2 meets the third claim of (b) with slack 1/n.

### 1.2 Integrality at a prime, coherence and the local differents

Let z be station parameters and p an internal prime. A local family at p is an internal map A from the embeddings at p to branch families, written A_(v, σ). It is *coherent* if A_(v, gσ) = A_(v, σ) for all v, σ and every g ∈ Gal inertial at v (RestrictionSpacesOfStationsPartII §3.10).

**Statement.**

(a) For a branch family A, OkLocal(atPrime(p, A)) holds if and only if IntegralAt(p, A_σ) for every σ ∈ Gal; for A ∈ mat, OkLocal(vertical(p, A)) if and only if IntegralAt(p, A). OK(A) gives IntegralAt(p, A) for every p, and OkB(A) gives OkLocal(atPrime(p, A)). atPrime(p, ·) and vertical(p, ·) preserve 0, 1, sums, negatives and products; local families at p satisfy 1·A = A = A·1; and vertical(p, scalar(x)), in particular vertical(p, powMat(p, e)) for e ∈ ℤˢ, commutes with every local family at p.

(b) vertical(p, A) is coherent.

(c) Assume the inertia criterion: for every Galois number field K′, every prime p′ and every ring map w : K′ → ℂ_p′, Unram(K′, p′) holds if and only if the identity is the only element of Gal(K′/ℚ) inertial at w. This is the one clause of the class PlaceAPI that the route uses, so it holds wherever that class holds. Then, if not Ram(p), every local family at p is coherent.

(c′) If not Ram(p), every local family at p is coherent.

(d) diff(p) ≥ 0, and diff(p) = 0 if not Ram(p). The hyperfinite sum of diff(p) over the menu (HyperfiniteLengthCategoriesPartII §4.10(b)) is rd; diff(p) ≤ rd for every p; rd and every diff(p) are moderate at u; and Σ_(p in the menu) res diff(p) = res rd, the residue sum of HyperfiniteLengthCategoriesPartII §4.12(b).

*Route (T1).*
- (a) For an embedding w at p and σ ∈ Gal, w∘σ⁻¹ and w∘σ are embeddings at p. OkLocal(atPrime(p, A)) at (w∘σ⁻¹, σ) reads |w(A_σ,ij)| ≤ 1, and IntegralAt(p, A_σ) at w∘σ is the clause of OkLocal at (w, σ). vertical(p, A) = atPrime(p, vert A). Algebraic integers have |w(x)| ≤ 1 (transfer of the integrality of x over ℤ_p). The ring laws hold pointwise by transfer; scalars are central by 1.1(a).
- (b) vertical(p, A) does not depend on σ.
- (c) Ram(p) is the transfer of "p divides disc K" (RestrictionSpacesOfStations §1.5), and K is internally Galois. The transfer of the inertia criterion to K, at the internal prime p and an embedding v at p, gives g = 1 for every g inertial at v when not Ram(p); then A_(v, gσ) = A_(v, σ).
- (c′) 0.14(a)(iii) proves the inertia criterion; apply (c).
- (d) With D = disc K ≠ 0, transfer 0.14(b): diff(p) = v_p(D)·log p/dg ≥ 0, vanishing when p ∤ D (RestrictionSpacesOfStationsPartII §1.2(b): diff(p) is diffLog at p). Every p with Ram(p) lies in the menu (the fits, RestrictionSpacesOfStations §1.7(d)), and rd = log|D|/dg (RestrictionSpacesOfStations §1.5), so the sum of 0.14(b) over the menu is rd. diff(p) ≤ rd: a nonnegative term of that sum when Ram(p), and 0 ≤ rd otherwise. rd is moderate at u by the fits, so is every diff(p) as 0 ≤ diff(p) ≤ rd (HyperfiniteLengthCategoriesPartII §1.2(d)). The menu is light at G (RestrictionSpacesOfStations §1.7(c)), p ↦ diff(p) is internal with values moderate at G (u < G), and HyperfiniteLengthCategoriesPartII §4.12(b) gives Σ_s(res ∘ g) = res of the hyperfinite sum of g for g moderate on a light s.

(c) is OAI26lib's statement with the Prop-valued class PlaceAPI as an instance argument, whose field unram_iff it uses; that class of place data belongs to LocalDifferentsThroughEmbeddings, a roadmap named under Downstream consumers below, so the hypothesis is written here as the inertia criterion itself. OAI26lib states (a)–(d) in Rect/Permit.lean (okLocal_atPrime, okLocal_vertical, OK.integralAt, OkB.okLocal, coherent_vertical, coherent_unram, vertical_one to vertical_mul, atPrime_one to atPrime_mul, one_mulL, mul_oneL, scalar_commL, powComm) and Rect/Diff.lean (diff_nonneg, diff_zero, sum_diff, diff_le, mod_rd, mod_diff, sum_res_diff); (c′) follows there from coherent_unram, the theorem placeAPI supplying that argument.

*Needs:* 0.14; 1.1; PressureLawsAndTaggedPacketsPartIII §3.6; PressureLawsAndTaggedPackets (Conventions).

*Status:* (a), (b), (c′), (d) T1; (c) T1 given its hypothesis.

**Checks.**

- *Coherence fails at a ramified prime.* For the standard station field ℚ(i) and p = 2, let A_(v, σ) be 1 at σ = 1 and 0 at conjugation c. Conjugation is inertial at every v (Conventions), and A_(v, c·1) = 0 ≠ 1 = A_(v, 1): A is not coherent, consistently with Ram(2). At p = 5 only the identity is inertial (0.14), and the same A is coherent, as (c′) asks.
- *The local differents of ℚ(i).* The menu contains 2, the only prime with Ram, and Σ_(p in the menu) diff(p) = log 2 = rd, the other terms vanishing (0.14, Checks).

### 1.3 Section maps under the section page

Let z be plates with SectionPage (RestrictionSpacesOfStationsPartII §3.8), x, y, y′ ∈ ℝˢ, A, A′ ∈ mat, and p in the menu wherever p occurs. The section maps vx(x, y, A) : V(x) → V(y), vy₂(p, x, y, A) : V₂(x, p) → V₂(y, p) and vy(p, x, y, A) : Vy(x, p) → Vy(y, p) are operations of the printing.

**Statement.**

(a) Pass(x, y, A) gives that track(A) descends from V(x) to V(y) (HyperfiniteLengthCategoriesPartIII §3.10(a)) and that vx(x, y, A) is its map: vx(x, y, A)(view a) = view(track(A)a) for every pin a of v(x). Likewise for vy₂(p, x, y, A) from V₂(x, p) to V₂(y, p).

(b) For widths x, vx(x, x, 1) = id. Pass(y, y′, A) and Pass(x, y, A′) give vx(x, y′, AA′) = vx(y, y′, A)∘vx(x, y, A′). Pass(x, y, A) and Pass(x, y, A′) give vx(x, y, A + A′) = vx(x, y, A) + vx(x, y, A′). Pass(x, y, A) gives vx(x, y, −A) = −vx(x, y, A). Pass(x, y, 0) gives vx(x, y, 0) = 0. The same five laws hold for vy₂(p, ·) and for vy(p, ·).

(c) For widths x and y: x ≲_G y gives v(x) ≤ v(y), and x ≈_G y gives v(x) = v(y). Pass(x, y, 1) gives that vx(x, y, 1) is injective.

(d) For widths x, V₂(x, p) is free of bar 2B and mass unit·res x, and Vy(x, p) is free of bar B and mass unit·res x. Pass(x, y, A) gives vy(p, x, y, A) = crop(vy₂(p, x, y, A), B/2, B) (RestrictionSpacesOfStationsPartII §1.5).

(e) For widths x, y and m ∈ ℕˢ with m > 0 and x + logSize(m) ≲ y, vx(x, y, natMat(m)) is injective. Pass(x, y, A) with vx(x, y, A) injective gives that vy₂(p, x, y, A) and vy(p, x, y, A) are injective.

(f) For plain plates and widths x, dim v(x) = unit·res x. Pass(x, y, A) gives track(A)(v(x)) ≤ v(y), and vx(x, y, A) is the map of zone objects v(x) → v(y) given by track(A) (HyperfiniteLengthCategoriesPartIII §3.14(a)): the readout of vx(x, y, A)(a) is track(A) of the readout of a. Likewise for vy₂(p, x, y, A) with the zones red₂(p, v(x)) and red₂(p, v(y)).

*Route (T1).*
- (a) SectionPage (6), (7); a descending wire map acts by view a ↦ view(fa) (HyperfiniteLengthCategoriesPartIII §3.10(a)).
- (b) Maps that agree on the views of pins are equal (HyperfiniteLengthCategoriesPartIII §§3.9(a), 3.12(a)). track(1) = id, and for OK A, A′ (Pass gives OK) track(AA′) = track(A)∘track(A′), track(A + A′) = track(A) + track(A′), track(−A) = −track(A) and track(0) = 0 (RestrictionSpacesOfStationsPartII §1.4(a)); Pass composes, adds and negates, and Pass(x, x, 1) holds for widths (RestrictionSpacesOfStationsPartII §1.2(c)). For vy: (d) and the laws of crop (RestrictionSpacesOfStationsPartII §1.5(a)).
- (c) If x ≤ y, Pass(x, y, 1) holds and track(1) = id descends, so v(x) = num V(x) ≤ num V(y) = v(y). If y < x, likewise v(y) ≤ v(x). Widths are moderate at G (d < G), so x ≲_G y gives res x ≤ res y (HyperfiniteLengthCategoriesPartII §2.6(b)), and with unit ≥ 0 and SectionPage (2), dim V(x) ≤ dim V(y); the den being common, dim v(x) ≤ dim v(y) (HyperfiniteLengthCategoriesPartIII §3.9(c)), and v(y) ≤ v(x) gives v(x) = v(y) (HyperfiniteLengthCategoriesPartIII §2.7(b)). The second claim is the first in both directions. Injectivity: vx(x, y, 1) sends view a to view a, and V(x), V(y) have the same den.
- (d) RestrictionSpacesOfStationsPartII §1.4(c) (freeness with mass dim V(x)) and SectionPage (2). The projection of film(x, p) onto Vy(x, p) is the projection of crop(V₂(x, p), B/2, B) (RestrictionSpacesOfStationsPartII §1.4(b)), and it is onto; SectionPage (8) says that it intertwines vy₂ on the films with vy, which characterises crop(vy₂) (RestrictionSpacesOfStationsPartII §1.5(a)).
- (e) Put ℓ = logSize(m) ≥ 0 (RestrictionSpacesOfStationsPartII §1.2(c)). ℓ and ℓ + x are widths: they are ≥ 0 and at most y + 1, the error of ≲ being below 1, with y moderate at d. SectionPage (9) at the widths (ℓ, x, ℓ + x), where logSize(m) ≈ ℓ and ℓ + x ≈ ℓ + x, makes copair(vx(ℓ, ℓ + x, 1), vx(x, ℓ + x, natMat(m))) bijective, so u ↦ vx(x, ℓ + x, natMat(m))(u), the copair at (0, u), is injective. Pass(x, ℓ + x, natMat(m)) holds (natMat(m) is OK with ht ≤ ℓ, RestrictionSpacesOfStationsPartII §1.2(c)), and so does Pass(ℓ + x, y, 1); by (b), vx(x, y, natMat(m)) = vx(ℓ + x, y, 1)∘vx(x, ℓ + x, natMat(m)), injective by (c). For vy₂: W = where(v(x), track(A), den) ≤ den, as vx(view a) = view(track(A)a) = 0 forces view a = 0; v(x) and den have height 0 (SectionPage (4), (5)), so red₂(p, W) = where(red₂(p, v(x)), track(A), den₂(p)) (RestrictionSpacesOfStations §5.19(c); red₂(p, den) = den₂(p), RestrictionSpacesOfStationsPartII §1.4(b)) and red₂(p, W) ≤ den₂(p) (RestrictionSpacesOfStations §5.18(a)): a pin of red₂(p, v(x)) sent into den₂(p) lies in den₂(p), which is injectivity (HyperfiniteLengthCategoriesPartIII §3.13(a)). For vy: (d) and RestrictionSpacesOfStationsPartII §1.5(c), V₂(x, p) and V₂(y, p) being free of bar 2B.
- (f) den = ⊥ for plain sheets, so V(x) is the zone object of v(x); then (a) and HyperfiniteLengthCategoriesPartIII §3.14(a).

OAI26TSF, §16.1.3 (p. 438), asks for the matrix laws on sections, an injective prefix identity and the radix isomorphism, and OAI26BSD, in the paragraph after Definition 3.31 (p. 52), for an integral action when the increase in width covers the cost; OAI26lib derives the laws from the descent of one track and the radix bijection of two windows. Locator: OAI26lib Rect/Routing.lean (vx_descent, vx_view, vx_one, vx_mul, vx_add, vx_neg, vx_zero, v_mono, v_eq, vx_inc_inj, vy₂_descent, vy₂_view, vy₂_one to vy₂_zero, dim_v_mass, vx_wire, vx_val, vy₂_wire, vy₂_val) and Rect/Slice.lean (free_V₂_mass, free_Vy_mass, vy_crop, vy_one to vy_zero, vx_nat_inj, vy₂_inj, vy_inj).

*Needs:* only sections of the family's suppliers, listed in the Dependencies of this layer.

*Status:* T1.

**Checks.**

- *(e) at m = 1 is (c).* natMat(1) = 1 and logSize(1) = (log 1)/n = 0, so (e) asks x ≲ y and gives vx(x, y, 1) injective, the last claim of (c).
- *The order of the composite.* In (b), vx(x, y′, AA′) = vx(y, y′, A)∘vx(x, y, A′): A′ acts first, from width x to y, because track(AA′) = track(A)∘track(A′); the reversed composite vx(x, y, A′)∘vx(y, y′, A) is not defined unless V(y′) and V(x) agree.

### 1.4 Branch actions under the cold page

Let z be plates with ColdPage (RestrictionSpacesOfStationsPartII §3.9), s a live slot, t ≤ s, and b ∈ K. br(s, A) : X(s) → X(s) is the branch action of a branch family A, ver(s, A) = br(s, vert A) for A ∈ mat, rad(s) the radial view of X(s) and resX(s, t) : X(s) → X(t) the cold restriction (RestrictionSpacesOfStationsPartII §2.7).

**Statement.**

(a) br(s, 0) = 0, and CheapB(A) gives br(s, −A) = −br(s, A). ver(s, 0) = 0 and ver(s, 1) = id. For Cheap A and Cheap A′: ver(s, AA′) = ver(s, A)∘ver(s, A′), ver(s, A + A′) = ver(s, A) + ver(s, A′) and ver(s, −A) = −ver(s, A). Cheap A with Full A gives that ver(s, A) is bijective. Cheap A gives rad(s)(a)∘ver(s, A) = ver(s, A)∘rad(s)(a) for every a, and resX(s, t)∘ver(s, A) = ver(t, A)∘resX(s, t).

(b) Let scalar(b) be Cheap. For CheapB A: br(s, b·A) = ver(s, scalar(b))∘br(s, A) and br(s, A)∘ver(s, scalar(b)) = ver(s, scalar(b))∘br(s, A). For Cheap A: ver(s, b·A) = ver(s, scalar(b))∘ver(s, A) and ver(s, A)∘ver(s, scalar(b)) = ver(s, scalar(b))∘ver(s, A). If b ≠ 0, ver(s, scalar(b)) is bijective.

*Route (T1).* vert is a ring map, CheapB(vert A) ⟺ Cheap(A), CheapB(0) as priceB(0) = 0, and CheapB(−A) as priceB is even (RestrictionSpacesOfStationsPartII §1.2(c)). br(s, 0) = br(s, 0 + 0) = br(s, 0) + br(s, 0) by ColdPage (4); br(s, −A) + br(s, A) = br(s, 0) = 0. Then ColdPage (3), (5), (4) and (6) (each σ-component of vert A is A), (13) and (9). (b) b·A = vert(scalar(b))·A = A·vert(scalar(b)) for branch families and b·A = scalar(b)·A in mat (1.1(a)), with ColdPage (5); scalar(b) is Full for b ≠ 0 (1.1(a)).

Locator: OAI26lib Rect/Vertical.lean (br_zero, br_neg, ver_zero, ver_one, ver_mul, ver_add, ver_neg, ver_full, rad_ver, res_ver, br_smul, ver_smul, br_scalar_comm, ver_scalar_comm, ver_scalar_bijective).

*Needs:* 1.1.

*Status:* T1.

**Checks.**

- *A cheap scalar.* scalar(2) is OK with price(scalar(2)) ≤ home(2)/n = (log 2)/n (RestrictionSpacesOfStationsPartII §1.2(c)), moderate at d, so (b) applies with b = 2 and ver(s, scalar(2)) is bijective.

### 1.5 Evaluation below and above the critical width

Let z be plates with ColdPage, s and t live slots, and x a width. ev(s, x) : V(x) → X(s) is the evaluation of the printing, μ_s the fine length of s, and s, t are *apart* if their bands do not overlap (RestrictionSpacesOfStations §1.6(a)).

**Statement.**

(a) x ≲ μ_s gives ev(s, x) = vx(x, μ_s, 1); μ_s ≲ x gives ev(s, x)∘vx(μ_s, x, 1) = id of X(s), so ev(s, x) is surjective.

(b) For t ≤ s: resX(s, t) = ev(t, μ_s); resX(s, s) = id; resX(t, t′)∘resX(s, t) = resX(s, t′) for t′ ≤ t; and resX(s, t) is surjective.

(c) If s and t are apart, the rank of ⟨ev(s, x), ev(t, x)⟩ : V(x) → X(s) × X(t) is unit·min(res x, res μ_s + res μ_t).

(d) With SectionPage in place of ColdPage, dim X(s) = unit·res μ_s. With both pages, x ≲ μ_s gives that ev(s, x) is injective.

In (e)–(g) z satisfies both pages.

(e) Let I be a G-small internal type of the lowest universe and (s_i) a legal family of live slots, pairwise apart. If res x ≤ Σ_i res μ_(s_i), then Π_i ev(s_i, x) : V(x) → Π_i X(s_i) is injective; if Σ_i res μ_(s_i) ≤ res x, it is surjective.

(f) If s and t are apart: x ≲_G μ_s + μ_t gives that ⟨ev(s, x), ev(t, x)⟩ is injective, and μ_s + μ_t ≲_G x gives that it is surjective.

(g) x ≲_G μ_s gives that ev(s, x) is injective; μ_s ≲_G x gives that ev(s, x) is surjective.

*Route (T1).* μ_s is a width and t ≤ s is live (RestrictionSpacesOfStationsPartII §1.1(c)); x ≲ μ_s gives Pass(x, μ_s, 1) (RestrictionSpacesOfStationsPartII §1.2(c)).
- (a) ColdPage (7) with A = 1, with (1) and with ver(s, 1) = id (1.4(a)).
- (b) ColdPage (8) at x = μ_s with (1); composition: (8) for the live t and t′ ≤ t at x = μ_s; surjectivity: (8) at x = μ_t gives resX(s, t)∘ev(s, μ_t) = ev(t, μ_t) = id.
- (c) ColdPage (2) for the internal family with values s and t on the standard two-element type, which is legal and G-small (HyperfiniteLengthCategoriesPartII §4.12(a)) and apart in both orders, apartness being symmetric; its residue sum is res μ_s + res μ_t (HyperfiniteLengthCategoriesPartII §4.12(b)). The product map and the pair have the same kernel, and rank = dim V(x) − dim ker (HyperfiniteLengthCategoriesPartIII §3.12(c)).
- (d) SectionPage (2) at μ_s; then (a) and 1.3(c).
- (e) A map is injective if and only if dim V(x) ≤ rank, and surjective if and only if dim Π_i X(s_i) ≤ rank (HyperfiniteLengthCategoriesPartIII §3.13(a)); rank = unit·min(res x, Σ_i res μ_(s_i)) by ColdPage (2); dim V(x) = unit·res x; dim Π_i X(s_i) = Σ_i unit·res μ_(s_i) = unit·Σ_i res μ_(s_i) (HyperfiniteLengthCategoriesPartIII §4.17(d); HyperfiniteLengthCategoriesPartII §4.12(b), i ↦ res μ_(s_i) being legal by HyperfiniteLengthCategoriesPartII §2.7(b)).
- (f) (c), with res x ≤ res μ_s + res μ_t (resp. ≥) from ≲_G (HyperfiniteLengthCategoriesPartII §2.6(b)), dim(X(s) × X(t)) = unit·(res μ_s + res μ_t) (HyperfiniteLengthCategoriesPartIII §3.10(b)) and unit ≥ 0.
- (g) If x ≤ μ_s, (d). Otherwise ev(s, x) is surjective by (a), and dim V(x) = unit·res x ≤ unit·res μ_s = dim X(s), so it is bijective (HyperfiniteLengthCategoriesPartIII §3.13(a)). The second claim likewise, with (a) when μ_s ≤ x and injectivity from (d) otherwise.

OAI26TSF, §16.1.3 (p. 438), and OAI26BSD, Definition 3.31 and the paragraph after it (p. 52), make evaluation of a moderate list of disjoint bands an isomorphism at the critical width, the sum of the fine lengths, also with branch projections. OAI26lib takes the rank at every width as a page (RestrictionSpacesOfStationsPartII §3.9(2)) and derives injectivity below and surjectivity above the critical width, up to errors tiny at G; branch projections do not occur. Locator: OAI26lib Rect/Eval.lean (ev_small, ev_inj_small, ev_large, ev_surj_large, res_eq, res_comp, res_surj, dim_X_mass, ev_pi_inj, ev_pi_surj, ev_pair_dim_mass, ev_pair_inj, ev_pair_surj, ev_inj, ev_surj).

*Needs:* 1.3; 1.4.

*Status:* T1.

**Checks.**

- *Apartness cannot be dropped in (c).* For t = s the pair ⟨ev(s, x), ev(s, x)⟩ has the same kernel as ev(s, x), hence the same rank, which is unit·min(res x, res μ_s) by ColdPage (2) on a one-point family; for unit > 0 and res x ≥ 2·res μ_s > 0 this is unit·res μ_s, not unit·min(res x, 2·res μ_s) = 2·unit·res μ_s.
- *(e) on one slot is (g).* For a one-point I, (e) gives ev(s, x) injective when res x ≤ res μ_s and surjective when res μ_s ≤ res x; for widths these are x ≲_G μ_s and μ_s ≲_G x (HyperfiniteLengthCategoriesPartII §2.6(b)), the hypotheses of (g).
- *Both sides of the critical width.* With both pages, if res μ_s = res μ_t = 1 and res x = 3, the pair of (c) has rank 2·unit while dim V(x) = 3·unit: it is surjective and, for unit > 0, not injective; at res x = 2 it is bijective.

### 1.6 Flights, tolls and gap bills

Let z be plates (in (d) and (e) station parameters suffice), s a slot, p an internal prime, m, m′, m″ lattice modes, e ∈ ℤˢ, and A, A′ local families at p (branch families in FliesB, elements of mat in FliesV). Flies(s, p, m, m′, A) is the flight predicate of the printing, FliesB(A) = Flies(atPrime(p, A)), FliesV(A) = Flies(vertical(p, A)) and Sub(s, p, m, m′) = Flies(s, p, m, m′, 1) (RestrictionSpacesOfStationsPartII §2.7). In (a)–(c) and (f) z satisfies FlightPage (RestrictionSpacesOfStationsPartII §3.10).

**Statement.**

(a) IntegralAt(p, A) gives FliesV(s, p, m, m, A) for all s and m, and so does OK(A); FliesV(s, p, m, m, powMat(p, e)) for e ∈ ℕˢ; FliesV(s, p, m, m, A) gives IntegralAt(p, A). Sub(s, p, m, m). Sub(s, p, m′, m″) and Flies(s, p, m, m′, A) give Flies(s, p, m, m″, A); Flies(s, p, m′, m″, A) and Sub(s, p, m, m′) give Flies(s, p, m, m″, A); Sub(s, p, m, m′) and Sub(s, p, m′, m″) give Sub(s, p, m, m″).

(b) FliesV(s, p, twist(m, e), m, powMat(p, −e)). Flies(s, p, m, m′, A) gives Flies(s, p, twist(m, e), twist(m′, e), A); so Sub(s, p, m, m′) gives Sub(s, p, twist(m, e), twist(m′, e)).

(c) FliesB and FliesV are closed under sums and negatives (same s, p, m, m′), and FliesB(s, p, m′, m″, A) with FliesB(s, p, m, m′, A′) gives FliesB(s, p, m, m″, AA′); likewise for FliesV.

(d) For every slot s and every internal prime p: s.t ≤ ord(s)/n ≤ s.t + 1/n; sepBill(s, p) ≥ 0 and fare(p, sepBill(s, p)) ≤ 2(s.t + 1/n)(diff(p) + log p); s.t ≤ ratioBill(s)/n ≤ s.t + 1/n. The *toll* is toll(s, p) = fare(p, ratioBill(s)) + fare(p, sepBill(s, p)); for p in the menu, toll(s, p) ≲_G s.t·(2·diff(p) + 3·log p).

(e) The *gap bill* gapBill(s, p, m, m′) = step(p, X) ∈ ℕˢ, with X = toll(s, p) + fare(p, shift m′) − fare(p, shift m) and step of RestrictionSpacesOfStationsPartII §1.2(d), is ≥ 0 and satisfies X ≤ fare(p, gapBill(s, p, m, m′)) ≤ max(X, 0) + log p/n. For s live, p in the menu and m, m′ valid, load(gapBill(s, p, m, m′)) is moderate at d.

(f) toll(s, p) + fare(p, shift m′) ≤ fare(p, shift m) gives Sub(s, p, m, m′). For all modes m and m′: Sub(s, p, twist(m, gapBill(s, p, m, m′)), m′).

*Route (T1).*
- (a) FlightPage (8) with OkLocal(vertical(p, A)) and coherence (1.2(a), (b)), at equal shapes and shifts; OK(A) gives IntegralAt (1.2(a)); powMat(p, e) = natMat(p^e) is OK for e ∈ ℕˢ (RestrictionSpacesOfStationsPartII §1.2(c)). Converse: FlightPage (6) with m′ = m, vertical(p, powMat(p, 0))·A = A, and 1.2(a). Sub(s, p, m, m) by FlightPage (10); the compositions by FlightPage (4) with 1·A = A = A·1 (1.2(a)).
- (b) FlightPage (9) at twist(m, e) and −e, with twist(twist(m, e), −e) = m (RestrictionSpacesOfStationsPartII §1.6(b)). FlightPage (4) composes FliesV(s, p, m′, twist(m′, e), powMat(p, e)), Flies(s, p, m, m′, A) and the first claim, and the product vertical(p, powMat(p, e))·A·vertical(p, powMat(p, −e)) is A by centrality (1.2(a)) and powMat(p, e)·powMat(p, −e) = powMat(p, 0) = 1 (RestrictionSpacesOfStationsPartII §1.2(c)).
- (c) FlightPage (2)–(4) with 1.2(a).
- (d) n·s.t ≤ ord(s) < n·s.t + 1 (RestrictionSpacesOfStations §1.6(b)). sepBill(s, p) = 2·ord(s)·⌈diff(p)/log p⌉ and ⌈diff(p)/log p⌉ ≤ diff(p)/log p + 1 (RestrictionSpacesOfStationsPartII §3.10; diff(p) ≥ 0 by 1.2(d), log p > 0), so fare(p, sepBill(s, p)) = 2(ord(s)/n)·⌈diff(p)/log p⌉·log p ≤ 2(s.t + 1/n)(diff(p) + log p); ratioBill(s) = ord(s). Hence toll(s, p) ≤ s.t·c_p + c_p/n with c_p = 2·diff(p) + 3·log p. c_p is moderate at u (diff(p) ≤ rd by 1.2(d), and log p by RestrictionSpacesOfStations §1.7(c)), so c_p ≤ v(sharp)^j for a standard j, u being below sharp; and n > v(sharp)^i for every standard i, since 1 ≺_v(sharp) T gives T > 1 and T⁴ ≺_v(sharp) n (RestrictionSpacesOfStations §1.7(c); HyperfiniteLengthCategoriesPartII §1.1(b)). So c_p/n is tiny at sharp, hence at G ≤ sharp (HyperfiniteLengthCategoriesPartII §1.2(d)).
- (e) RestrictionSpacesOfStationsPartII §1.2(d). load(e) = fare(p, e)/log p (RestrictionSpacesOfStationsPartII §1.6(b)), so 0 ≤ load(gapBill) ≤ max(X, 0)/log p + 1/n ≤ toll(s, p)/log p + |load(shift m′)| + |load(shift m)| + 1, and toll(s, p)/log p ≤ (s.t + 1)(2·diff(p)/log p + 3) ≤ (s.t + 1)(4·rd + 3), as log p ≥ 1/2 (RestrictionSpacesOfStations §1.5(b)). s.t is moderate at d for live s (RestrictionSpacesOfStationsPartII §1.1(c)), rd is moderate at u with u < d, and the loads of the shifts of valid modes are moderate at d.
- (f) fare(p, ·) is additive and monotone (RestrictionSpacesOfStationsPartII §1.2(c), (d)), so the hypothesis says ratioBill(s) + sepBill(s, p) + shift m′ ≤ shift m. FlightPage (12) twisted by sepBill(s, p) (by (b)), then (11) and transitivity, give Sub(s, p, m₀, canon) with m₀ = twist(twist(ratio, ratioBill(s)), sepBill(s, p)); twisted by shift m′ this is Sub(s, p, m₁, twist(canon, shift m′)) with m₁ = twist(m₀, shift m′), of shape 2 and shift ratioBill(s) + sepBill(s, p) + shift m′. FlightPage (10) gives Sub(s, p, m, m₁) (shape m ≤ 2, shift m₁ ≤ shift m) and Sub(s, p, twist(canon, shift m′), m′) (shape 0 ≤ shape m′, equal shifts); (a) composes. The second claim: shift(twist(m, e)) = shift m + e for e = gapBill(s, p, m, m′), and fare(p, e) ≥ X by (e).

OAI26TSF, Definition 16.9 (p. 441), bounds the depth of separation by 2tR_p/a and that of the ratio option by tℓ/a. OAI26lib clears by the exponents sepBill and ratioBill, whose total fare is at most s.t·(2·diff(p) + 3·log p) up to an error tiny at G, and joins any two modes by a power of p. Locator: OAI26lib Rect/Permit.lean (fliesV, OK.flies, flies_pow, fliesV_iff, sub_refl, flies_to_sub, flies_from_sub, Sub.trans, flies_twist_neg, twist_flies, Sub.twist, fliesB_add, fliesB_mul, fliesB_neg, fliesV_add, fliesV_mul, fliesV_neg) and Rect/Gap.lean (sepBill_le, ratioBill_load, toll, toll_le, gapBill, gapBill_fare, mod_gapBill, sub_toll, sub_gapBill).

*Needs:* 1.2; Mathlib `Nat.le_ceil`, `Nat.ceil_lt_add_one`.

*Status:* T1.

**Checks.**

- *A toll computed.* The bounds of (d) are transfers of inequalities between real numbers, which can be evaluated at a standard n. For n = 10, s.t = 1/4 and p = 2 in ℚ(i), log p = log 2 ≈ 0.693147 and diff(2) = log 2; then ord(s) = ⌈2.5⌉ = 3, ⌈diff/log p⌉ = 1, fare(2, ratioBill) = 3·log 2/10 ≈ 0.207944, fare(2, sepBill) = 2·3·log 2/10 ≈ 0.415888 and toll ≈ 0.623832, below (s.t + 1/n)(2·diff + 3·log 2) = 0.35·5·log 2 ≈ 1.213008, as (d) asks.
- *The bound s.t·(diff(p) + log p) is too small.* For the same field and prime, with n·s.t integral, the toll is exactly (s.t)(log 2 + 2·log 2) = 3·s.t·log 2. The plausible bound s.t·(diff(p) + log p) = 2·s.t·log 2 is below it; s.t·(2·diff(p) + 3·log p) = 5·s.t·log 2 is not. The coefficients 2 and 3 come from ⌈diff(p)/log p⌉ ≤ diff(p)/log p + 1 in the separation exponent, which is close to equality when diff(p)/log p lies just above an integer.
- *The gap bill of an easy pair.* If fare(p, shift m) ≥ toll(s, p) + fare(p, shift m′), then X ≤ 0, step(p, X) = 0, and (f) reads Sub(s, p, m, m′), its first claim.
- *Direction of twisting.* powMat(p, −1) flies from twist(m, 1) to m by (b) but not from m to m by (a), since scalar(1/p) is not integral at p (Conventions).

### Examples

The standard station field ℚ(i) carries the computed examples of Layer 1: the clearing scalar 2 of 1/2 (1.1), the incoherent local family at 2 and the sum of the local differents (1.2), and the toll at p = 2 (1.6).

### Dependencies

Inside this roadmap, 1.2 uses 0.14 and 1.1; 1.4 uses 1.1; 1.5 uses 1.3 and 1.4; 1.6 uses 1.2. 1.2 also uses PressureLawsAndTaggedPacketsPartIII §3.6 and PressureLawsAndTaggedPackets (Conventions), through 0.14.

Each section also uses the family's suppliers: 1.1 uses RestrictionSpacesOfStations §§1.1, 1.2, 1.5 and 1.7, RestrictionSpacesOfStationsPartII §1.2 and HyperfiniteLengthCategories §2.5; 1.2 uses RestrictionSpacesOfStations §§1.5 and 1.7, RestrictionSpacesOfStationsPartII §§1.2 and 3.10, HyperfiniteLengthCategories §2.5 and HyperfiniteLengthCategoriesPartII §§1.2, 4.10 and 4.12; 1.3 uses RestrictionSpacesOfStations §§5.18 and 5.19, RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.4, 1.5, 2.7 and 3.8, HyperfiniteLengthCategoriesPartII §§1.1 and 2.6 and HyperfiniteLengthCategoriesPartIII §§2.6, 2.7, 3.9, 3.10, 3.12, 3.13 and 3.14; 1.4 uses RestrictionSpacesOfStationsPartII §§1.1, 1.2, 2.7 and 3.9; 1.5 uses RestrictionSpacesOfStations §1.6, RestrictionSpacesOfStationsPartII §§1.1, 1.2, 2.7, 3.8 and 3.9, HyperfiniteLengthCategories §§4.9 and 4.11, HyperfiniteLengthCategoriesPartII §§1.1, 2.6, 2.7 and 4.12 and HyperfiniteLengthCategoriesPartIII §§3.10, 3.12, 3.13, 4.15 and 4.17; 1.6 uses RestrictionSpacesOfStations §§1.5, 1.6 and 1.7, RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.6, 2.7 and 3.10 and HyperfiniteLengthCategoriesPartII §§1.1 and 1.2.

## Layer 2: The contracts of rebasing

This layer states, field by field, the structures through which plates are rebased onto the interval between two synchronised cuts: grid actions, column bills, quotes, carts and the raw sale, synchronised and good cuts, totality and boundedness, mesh sales, rooted and watered plates, spans and their rebased sheets, and rolling families with their soundness and the three laws. They are definitions, with the constants of the Conventions; 2.9(e), 2.12(f) and 2.13(f) are the only theorems. "For every M" ranges over the integer grid of 2.7.

### 2.7 Grids and grid actions

Let z be station parameters with its kit (RestrictionSpacesOfStations §§1.4 and 1.7) and coords = L × arch(k) the internal type of kit coordinates (RestrictionSpacesOfStationsPartII §1.3(a)).

**Definition.**

(a) The *real grid* is the internal type of real matrices indexed by coords × coords, and the *integer grid* that of integer matrices, each with the transferred 0, 1, negation, sum, difference, product and multiplication by elements of ℕˢ; gloss(M) is the integer matrix M read in the real grid. For κ ∈ ℝˢ a real grid matrix is *κ-scoped* if it is κ-guarded (RestrictionSpacesOfStations §1.3, transferred). An integer grid matrix M *represents* A ∈ mat if A is OK and M·coord_L(x) = coord_L(act(A)x) for every x ∈ O_K^L (RestrictionSpacesOfStationsPartII §1.3(a), transferred).

(b) A *grid motor* on a chassis z (RestrictionSpacesOfStationsPartII §1.4(a)) is a legal map strut from the integer grid to the arrows w → w of the motor's signature with strut(1) = id, strut(M + N) = strut(M) + strut(N) and strut(MN) = strut(M)∘strut(N) for all M and N, and strut(M) = track(A) whenever M represents A.

(c) A *grid action* on sheets z (RestrictionSpacesOfStationsPartII §1.4(b)) is a grid motor on the chassis of z with strut(M)(den) ≤ den for every M, and strut(M)(v(x)) ≤ v(y) whenever κ ∈ ℝˢ, gloss(M) is κ-scoped, x and y are widths and x + κ/n ≲ y.

OAI26TSF, §16.1.3 (p. 438), lets a basis matrix act from V[w] to V[w′] when the increase in width covers its cost; the grid action is this rule for integer matrices in kit coordinates, the cost being a guard. Locator: OAI26lib Dense/Grid.lean (realGrid, intGrid, Scoped, gloss, Represents, GridMotor, GridAction).

*Needs:* Mathlib `Matrix`, `Matrix.mulVec`.

*Status:* definitions.

**Checks.**

- *The identity matrix.* Each row of 1 has one nonzero entry, of weight 1 = e⁰, so 1 is κ-scoped exactly for κ ≥ 0. At κ = 0, (c) asks v(x) ≤ v(y) for widths with x ≲ y; under the section page 1.3(c) gives this, a grid action asks it of every sheets.
- *The zero matrix.* 0 is κ-scoped for every κ ∈ ℝˢ, the row sums being 0 ≤ e^κ, and strut(0) = strut(0 + 0) = 2·strut(0) gives strut(0) = 0.

### 2.8 Column masks and bills

Let z be plates, I a G-small internal type of the lowest universe, s a slot, x, y ∈ ℝˢ and c : I → branch families.

**Definition.** emitCols(s, x, y, c) : (Π_I V(x)) × V(y) → X(s) is the copair of −copi_i(br(s, c_i)∘ev(s, x)) and ev(s, y) (HyperfiniteLengthCategoriesPartIII §§3.12(a), 4.16(c)); for a legal c it sends (u, v) to ev(s, y)v − Σ_i br(s, c_i)(ev(s, x)u_i), under the smallness condition of HyperfiniteLengthCategoriesPartIII §4.16(c) on I (the carts of 2.9 are internal maps, hence legal by HyperfiniteLengthCategories §4.10(b)). For a subobject U of X(s), maskCols(s, x, y, c, U) = emitCols(s, x, y, c)⁻¹(U), and bill(s, x, y, c, U) is the height of the zone of maskCols(s, x, y, c, U) (RestrictionSpacesOfStationsPartII §1.4(a)). The three are legal in all arguments.

Locator: OAI26lib Dense/Bill.lean (emitCols, maskCols, bill, legal_emitCols, legal_maskCols, legal_bill).

*Needs:* only sections of the family's suppliers, listed in the Dependencies of this layer.

*Status:* definitions.

**Checks.**

- *No columns.* For I empty, copi over I is 0 and emitCols(s, x, y, c) = copair(0, ev(s, y)); so maskCols(s, x, y, c, ⊥) is the product of the zero object Π_∅ V(x) with ker ev(s, y): a cart without columns is billed for the kernel of evaluation at y.
- *One column is the mask relation.* For a one-point I with c = A, the kernel of emitCols is the set of pairs (u, v) with ev(s, y)v = br(s, A)(ev(s, x)u), the relation whose zone is MM(s, x, y, A) (RestrictionSpacesOfStationsPartII §3.13).

### 2.9 Quotes, clients, carts and the raw sale

**Definition and statement.**

(a) Quota = [2^(Ejbits_14)], the internal type of hypernaturals below the hypernatural whose image in ℝˢ is Ej_14 (HyperfiniteLengthCategories §3.6(c); HyperfiniteLengthCategoriesPartII §5.14(e)), and quoteMesh = Slack_590000000 (HyperfiniteLengthCategoriesPartII §5.14(d)). A *quote* c is an internal triple of a slot c.s and reals c.x, c.y ∈ ℝˢ: an element of the transfer of the type of triples (stamp, real, real) (HyperfiniteLengthCategories §2.4). Its floor is floor(c) = (c.y − μ_(c.s))·ν_(c.s).

(b) Let z be station parameters. A quote c is a *client* if c.s is live, 1/quoteMesh ≤ μ_(c.s), floorWide ≤ c.x ≤ ledge and floorWide ≤ c.y ≤ ledge (RestrictionSpacesOfStationsPartII §1.1). A branch family A is *bought at c* if A = 0, or A = booked(A′) (RestrictionSpacesOfStationsPartII §3.13) for a branch family A′ with c.s dyadic, OkB(A′) and c.x + htB(A′) + logSize(bookingNum) + 1/Ej_0 ≤ c.y. target(c) = (K0/100)·self_(c.s) and cashBound(c) = c.y·ν_(c.s) + (K0/10^8)·self_(c.s). A *cart* is an internal map f : Quota →ᵢ branch families; f is *filled* at c if f(i) is bought at c for every i; replace(f, i, A) is f with its value at i replaced by A.

(c) Let z be plain plates with Quota G-small. For a quote c, a cart f and a cold zone U of w, costCart(c, f, U) = bill(c.s, c.x, c.y, f, hull of U in X(c.s)) (2.8; HyperfiniteLengthCategoriesPartIII §3.9(d)), legal, the components c.s, c.x and c.y of a quote being legal in c (HyperfiniteLengthCategories §4.11(a)). The *raw sale* Sale(z): costCart(c, f, ⊥) ≤ res(cashBound(c))·unit for every client c and every cart f filled at c. A cart f is *saturated* at c if f is filled at c and some i ∈ Quota has f(i) = 0 and val costCart(c, replace(f, i, A), ⊥) ≤ₐ_(Ej_12) val costCart(c, f, ⊥) for every A bought at c.

(d) A *quote sheet* Ψ consists of an internal type J of the lowest universe, hyperfinite and nonempty, an internal map ask : J →ᵢ quotes, and |J|ₕ ≤ Slack_580000000. For station parameters z, Ψ is *quoted* if every ask(j) is a client, and Ψ is a *net* if it is quoted and every client c has some j such that, with c′ = ask(j), each of |c′.s.a − c.s.a|, |c′.s.b − c.s.b|, |c′.s.t − c.s.t|, |c′.x − c.x| and |c′.y − c.y| is at most 1/quoteMesh, and c′.s is dyadic if c.s is.

(e) For a client c of z: c.s is live; if z is roomy, c.x and c.y are wide. If A is bought at c: OkB(A); htB(A) ≤ c.y; and, if c.y is wide, CheapB(A).

*Route of (e) (T1).* Liveness is a clause of the definition. If z is roomy, d = bigger (RestrictionSpacesOfStationsPartII §1.1(a)); ledge = v(K′) with K′ = mid(basic, mid(basic, bigger)) < bigger (HyperfiniteLengthCategoriesPartII §1.4(b)) is moderate at bigger (HyperfiniteLengthCategoriesPartII §1.2(c)–(d)), so floorWide ≤ c.x ≤ ledge with floorWide > 1 makes c.x wide, and likewise c.y. OkB(0), as OK(0) and vert(0) = 0; OkB(booked(A′)) from OkB(A′) (RestrictionSpacesOfStationsPartII §3.13). htB(0) = 0 ≤ c.y; htB(booked(A′)) ≤ logSize(bookingNum) + htB(A′) ≤ c.y − c.x − 1/Ej_0 ≤ c.y (RestrictionSpacesOfStationsPartII §3.13; c.x ≥ 0 and Ej_0 > 0). CheapB: 0 ≤ priceB(A) ≤ htB(A) ≤ c.y (RestrictionSpacesOfStationsPartII §1.2(c)), with c.y moderate at d.

Locator: OAI26lib Rebase/Offer.lean (Quota, quoteMesh, QuoteData, Quote, Quote.floor, Client, Buys, target, cashBound, Cart, Filled, replace, costCart, Sale, Saturated, QuoteSheet, Quoted, Net) and Rebase/Budget.lean (Client.live, Client.wide, Buys.ok, Buys.ht, Buys.cheap).

*Needs:* 2.8.

*Status:* definitions; (e) T1.

**Checks.**

- *Clients exist.* The slot with band (1, 2) and thickness 1 is live (its b, 1/a and t are at most slotCap) and has μ = log 2 ≥ 1/quoteMesh; with c.x = c.y = floorWide < ledge (RestrictionSpacesOfStationsPartII §1.1(b)) it gives a client.
- *The empty purchase.* A = 0 is bought at every quote and satisfies OkB(0). At a client c, htB(0) = 0 ≤ c.y, as required by (e). For the quote with slot band (1, 2), thickness 1, c.x = 0 and c.y = −1, zero is still bought but htB(0) = 0 > −1 = c.y; the height bound requires the client hypothesis.

### 2.10 Synchronised cuts

Let z be sheets and U a cold zone of the lane wire w.

**Definition.** restrict(U, x) is the hull of U in V(x), the subobject (U ⊓ v(x)) ⊔ den (HyperfiniteLengthCategoriesPartIII §3.9(d)), legal in (U, x); mass(U) = dim restrict(U, 1). For plain plates z, U is *synchronised*, Sync(z, U), if:
(1) height(U) = 0;
(2) track(A)(U) ≤ U for every A ∈ mat;
(3) dim restrict(U, x) = mass(U)·res x for every width x;
(4) ev(s, x)(restrict(U, x)) ≤ restrict(U, μ_s) for live s and widths x;
(5) the same for plus slots s (RestrictionSpacesOfStationsPartII §5.19(a)) and 0 ≤ x ≤ loft²;
(6) br(s, A)(restrict(U, μ_s)) ≤ restrict(U, μ_s) for live s and CheapB A.
For a grid action g on the sheets of z (2.7) and W ∈ ℕˢ, U is *radix-synchronised*, RadixSync(g, W, U), if Sync(z, U), dim U = res W·mass(U) and strut(M)(U) ≤ U for every M.

OAI26lib's synchronised cut is one zone of the lane wire, of height zero, stable under the track, under evaluation from live and plus slots and under cheap branch actions, with dimension mass times width on each section. It stands for one member of a natural pair of cuts of OAI26TSF, Definition 16.12 (p. 443), where the manuscript chooses subobjects section by section and slot by slot and asks their lengths to be proportional to the fine length; a span of 2.12(d) is OAI26lib's pair. Locator: OAI26lib Rebase/Sync.lean (restrict, mass, Sync, RadixSync).

*Needs:* 2.7.

*Status:* definitions.

**Checks.**

- *The zero cut.* For plain plates den = ⊥, so restrict(⊥, x) = ⊥ and mass(⊥) = 0; maps send ⊥ to ⊥, so ⊥ satisfies (2)–(6); and height(⊥) = 0, the height of the motor being the height of a gauge, which vanishes at the zero zone (RestrictionSpacesOfStations §5.19(a)). So the zero cut of plain plates is always synchronised, with mass 0.
- *The normalisation of the mass.* 1 is a width and res 1 = 1, so clause (3) at x = 1 is the definition of mass(U); it is a condition only at the other widths, where it asks, for instance, dim restrict(U, 2) = 2·mass(U).

### 2.11 Good cuts, totality, boundedness and mesh sales

Let z be plates, plain or not, and g a grid action on the sheets of z.

**Definition.**

(a) A cold zone U of w is a *good cut*, GoodCut(z, g, U), if:
(1) den ≤ U;
(2) height(U) = 0;
(3) track(A)(U) ≤ U for every A ∈ mat;
(4) strut(M)(U) ≤ U for every M;
(5) dim restrict(U, x) = mass(U)·res x for widths x;
(6) ev(s, x)(restrict(U, x)) ≤ restrict(U, μ_s) for live s and widths x;
(7) br(s, A)(restrict(U, μ_s)) ≤ restrict(U, μ_s) for live s and CheapB A;
(8) dim ey(s, p, x)(onMiddle(p, restrict(U, x))) = B·(mass(U)·res μ_s) for live s, p in the menu and wide x (RestrictionSpacesOfStationsPartII §5.19(b)).

(b) z is *total*, Total(z), if:
(1) ey₂(s, p, floorWide) is surjective for every slot s and every internal prime p;
(2) pour(s, p, 0, m) is surjective for live s and all p and m;
(3) lo(s, t, p) is surjective for all s, t and p;
(4) |cost(s, p, m)| ≤ unit·B² for all s, p and m.

(c) For W ∈ ℕˢ and a cold zone top of w, Bounded(z, g, W, top) holds if:
(1) v(x) ≤ top for every x ∈ ℝˢ;
(2) height(top) = 0;
(3) track(A)(den) ≤ den and (4) track(A)(top) ≤ top for every A ∈ mat;
(5) strut(M)(top) ≤ top for every M;
(6) dim top − dim den = unit·res W.

(d) For a quote c, limit(c) = c.y·ν_(c.s) + K0·self_(c.s). For a quote sheet Ψ, MeshSale(z, Ψ) holds if for every j, with c = ask(j): when c.x and c.y are wide, every A bought at c, A = 0 included, has val(height(MM(c.s, c.x, c.y, A))/unit) ≤ₐ_(Slack_600000000) limit(c) (RestrictionSpacesOfStationsPartII §3.13; division in R, with x/0 = 0).

Locator: OAI26lib Rebase/Result.lean (GoodCut, Total, Bounded, limit, MeshSale).

*Needs:* 2.7; 2.9; 2.10.

*Status:* definitions.

**Checks.**

- *Good cuts against synchronised cuts.* For plain plates (den = ⊥) a good cut satisfies (1)–(4) and (6) of Sync by its (2), (3), (5), (6) and (7); it asks nothing of plus slots and adds the grid action, the den and the hot clause (8).
- *Division by zero in a mesh sale.* If unit = 0, every quotient height/unit is 0, and limit(c) > 0 when c.y is wide (ν_(c.s), self_(c.s) > 0 and K0 ≥ 1), so MeshSale holds for every quote sheet: the definition has content only for unit ≠ 0. The (price) clause of 2.13(b) applies it to rebased sheets whose unit is amount(b) > 0, b minting Ψ.

### 2.12 Rooted and watered plates, spans and rebased sheets

**Definition and statement.**

(a) Station parameters z have *mesh parameters* if 10^9 ≤ K0 and bar is moderate at SlackS_600000000.

(b) Plain plates z are *rooted*, Rooted(z) (a class), if they satisfy Pages (RestrictionSpacesOfStationsPartII §3.16) and PlusPage (RestrictionSpacesOfStationsPartII §5.19(a)) and:
(1) z has mesh parameters;
(2) some air a of z has AirPage(a) (RestrictionSpacesOfStationsPartII §5.19(c));
(3) some cold zone U of w with Sync(z, U) contains every cold zone of w;
(4) num(p) is moderate at u for every p in the menu;
(5) G = EjS_17;
(6) sharp = G;
(7) z is roomy;
(8) G ≤ EjS_54;
(9) 1 ≺_v(EjS_54) T and T⁴ ≺_v(EjS_54) n;
(10) log |L|ₕ ≺_v(EjS_54) n, with |L|ₕ read in ℝˢ and log the internal logarithm of ℝˢ (HyperfiniteLengthCategories §3.7(c)).

(c) With Quota G-small, plain plates z are *watered* if they are rooted, unit = res(Ej_12), val(rate) ≺_(Ej_12) 1 and Sale(z) holds (2.9(c)).

(d) A *span* b of plain plates z consists of cold zones U₀ ≤ U₁ of w with Sync(z, U₀) and Sync(z, U₁); amount(b) = mass(U₁) − mass(U₀). For a grid action g on the sheets of z, b is *g-stable* if strut(M)(U₀) ≤ U₀ and strut(M)(U₁) ≤ U₁ for every M. With Quota G-small, for a quote c and a cart f, gain(c, f) = costCart(c, f, U₀) − costCart(c, f, U₁) − res(floor(c))·amount(b); b *pays* c if some cart f saturated at c has val(gain(c, f)/amount(b)) ≤ₐ_(Slack_600000000) 50·target(c) (division in R, with x/0 = 0); b *mints* a quote sheet Ψ if Ψ is quoted, amount(b) > 0, 1 ≼_(Ej_12) val(amount(b)), and b pays ask(j) for every j.

(e) *Rebased sheets.* For rooted z and a span b = (U₀, U₁), b.sheets are the sheets, not plain, with: the ambient data and the fits of z; the settings of z with roomy = false and sharp = EjS_54, legitimate by (b)(8)–(9); the motor of z (signature, gauge, lane wire, track with its laws) with unit = amount(b); and the liner v′(x) = (U₁ ⊓ v(min(ledge, max(0, x)))) ⊔ U₀, with den = U₀.

(f) For rooted z, Quota is G-small.

*Route of (f) (T1).* |Quota|ₕ = 2^(Ejbits_14) (HyperfiniteLengthCategories §3.6(c)), whose image in ℝˢ is Ej_14 ≤ Ej_17 (HyperfiniteLengthCategoriesPartII §5.14(e)). By (b)(5), G = EjS_17 = of(Ej_17), and v(of(Ej_17)) is equivalent to Ej_17 (HyperfiniteLengthCategoriesPartII §1.2(b)), so Ej_17, and with it Ej_14, is moderate at G; that is, Quota is small at G (HyperfiniteLengthCategoriesPartII §2.7(d)).

OAI26TSF, Definition 16.12 (p. 443), asks the difference of the proportions of a natural pair of cuts to stay strictly positive in the residue, and its Theorem 16.13 (p. 443) divides degrees and lengths by it; OAI26lib's amount is that difference, and it becomes the unit of the rebased sheets. Locator: OAI26lib Rebase/Contract.lean (MeshParameters, Rooted, Watered, Span, Span.amount, Span.Grid, Span.gain, Span.Paid, Span.Mint, Span.sheets); (f) is this roadmap's.

*Needs:* 2.7; 2.9; 2.10.

*Status:* definitions; (f) T1.

**Checks.**

- *(b)(8) follows from (b)(5).* EjS_17 < EjS_54 because 1 ≺_(Ej_17) Ej_54 (HyperfiniteLengthCategoriesPartII §5.14(e)); the class keeps (8) because the rebased sheets of (e) read it as the condition G ≤ sharp.
- *The watered unit is positive.* For rooted z, Ej_12 is moderate at G = EjS_17 and not tiny (Ej_12 ≥ 2), so unit = res(Ej_12) > 0, consistently with SectionPage (1).
- *The liner of the rebased sheets.* v′(x) ≥ U₀ = den for every x, as a liner requires, and v′ is constant for x ≤ 0 and for x ≥ ledge, where it is (U₁ ⊓ v(0)) ⊔ U₀ and (U₁ ⊓ v(ledge)) ⊔ U₀.
- *The amount of a span.* U₀ ≤ U₁ gives restrict(U₀, 1) ≤ restrict(U₁, 1), so amount(b) ≥ 0, with amount(b) = 0 for b = (U, U); such a span mints nothing.

### 2.13 Rolling families and the laws of rebasing

**Definition and statement.**

(a) Let z be rooted. A *rolling family* Φ for z gives, for every span b of z: a printing of b.sheets (RestrictionSpacesOfStationsPartII §2.7); Pages of the plates formed by b.sheets and that printing (RestrictionSpacesOfStationsPartII §3.16); Total of the same plates (2.11(b)); and, for every grid action g on the sheets of z for which b is g-stable, a grid action g_b on b.sheets whose strut is the strut of g. trial(Φ, b) is the trial formed by b.sheets, the printing and the pages (RestrictionSpacesOfStationsPartII §3.16).

(b) Φ is *sound* if:
- (bounded) for W ∈ ℕˢ, a span b = (U₀, U₁) and a grid action g for which b is g-stable, RadixSync(g, W, U₀) and RadixSync(g, W, U₁) give Bounded(trial(Φ, b), g_b, W, U₁);
- (cuts) for W ∈ ℕˢ, a span b = (U₀, U₁), a grid action g for which b is g-stable (U₀ and U₁ are not assumed radix-synchronised) and a cold zone U′ of w with RadixSync(g, W, U′) and U₀ ≤ U′ ≤ U₁, GoodCut(trial(Φ, b), g_b, U′);
- (price) with Quota G-small, for every span b and quote sheet Ψ, if z is watered and b mints Ψ, then MeshSale(trial(Φ, b), Ψ).

(c) *The gain law*, for plain plates z with Quota G-small: 0 ≤ₐ_(Ej_12) val gain(c, f) for every span b, client c and cart f filled at c.

(d) *The mesh law*, for station parameters z: (1) some quote sheet is a net; and for every client c: (2) 0 ≤ floor(c) ≤ Slack_580000000; (3) cashBound(c) ≤ floor(c) + target(c)/10^4; (4) 1/Slack_580000000 ≤ target(c) ≤ Slack_580000000; (5) if z is roomy, c.x and c.y are wide; (6) if z is roomy, every A bought at c is CheapB.

(e) *The upgrade*, for plain plates z: for every quote sheet Ψ, if Ψ is a net and MeshSale(z, Ψ) holds, then PricePage(z) (RestrictionSpacesOfStationsPartII §3.13).

(f) Every station parameters satisfy clauses (5) and (6) of the mesh law; so z satisfies the mesh law if and only if it satisfies its clauses (1)–(4).

*Route of (f) (T1).* (5) is the second claim of 2.9(e). For (6): if z is roomy, c.y is wide by 2.9(e), and a family bought at a client c with c.y wide is CheapB by the last claim of 2.9(e).

The gain law, the mesh law and the upgrade are propositions here, not theorems of this roadmap. The collection's Lean development proves, for every rooted z, a sound rolling family satisfying a further rank condition not stated here (Desk/Finale.lean, RebaseDone; Desk/Exit.lean, rebase_done). OAI26TSF, Theorem 16.13 "Slicing" (p. 443), gives the one-sided hypotheses on the interval between a natural pair of cuts, with degrees and lengths divided by the difference of the proportions; the trials of a sound rolling family are OAI26lib's form of that interval, and the manuscript states the theorem. Locator: OAI26lib Rebase/Contract.lean (Rolling, Rolling.trial, Rolling.Sound, GainLaw, MeshLaw, Upgrade); (f) is this roadmap's.

*Needs:* 2.7; 2.9; 2.10; 2.11; 2.12.

*Status:* definitions; (f) T1.

**Checks.**

- *The gain at a trivial span.* For b = (U, U), amount(b) = 0 and gain(c, f) = costCart(c, f, U) − costCart(c, f, U) − 0 = 0, so the gain law holds there with equality.
- *What clause (3) of the mesh law asks.* With μ, ν and self those of c.s, cashBound(c) − floor(c) = c.y·ν + (K0/10^8)·self − (c.y − μ)·ν = μ·ν + target(c)/10^6, since target(c) = (K0/100)·self. So (3) says μ·ν ≤ (1/10^4 − 1/10^6)·target(c) = 99·target(c)/10^6.

### Examples

The zero cut and the trivial span (2.10, 2.12, 2.13), the client with band (1, 2) (2.9) and the identity grid matrix (2.7) are the degenerate instances computed in the Checks.

### Dependencies

Inside this roadmap, 2.9 uses 2.8; 2.10 uses 2.7; 2.11 and 2.12 use 2.7, 2.9 and 2.10; 2.13 uses 2.7, 2.9, 2.10, 2.11 and 2.12. 2.7 uses Mathlib. No statement of Layer 2 uses a section of Layers 0 and 1.

Three Checks compare with sections that the statements they test do not use: the first Check of 2.7 with 1.3(c), the second Check of 2.8 with RestrictionSpacesOfStationsPartII §3.13, and the second Check of 2.11 with the price clause of 2.13(b).

Each section also uses the family's suppliers: 2.7 uses RestrictionSpacesOfStations §§1.3, 1.4 and 1.7, RestrictionSpacesOfStationsPartII §§1.1, 1.3 and 1.4, HyperfiniteLengthCategories §§2.4, 2.5, 3.7, 4.9 and 4.11, HyperfiniteLengthCategoriesPartII §1.1 and HyperfiniteLengthCategoriesPartIII §2.4; 2.8 uses RestrictionSpacesOfStationsPartII §§1.4 and 2.7, HyperfiniteLengthCategories §4.10, HyperfiniteLengthCategoriesPartII §2.7 and HyperfiniteLengthCategoriesPartIII §§3.9, 3.10, 3.12, 4.15 and 4.16; 2.9 uses RestrictionSpacesOfStations §§1.6 and 1.7, RestrictionSpacesOfStationsPartII §§1.1, 1.2, 2.7 and 3.13, HyperfiniteLengthCategories §§2.4, 3.6 and 4.11, HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 1.4, 2.6, 2.7 and 5.14 and HyperfiniteLengthCategoriesPartIII §3.9; 2.10 uses RestrictionSpacesOfStations §5.19, RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.4, 2.7 and 5.19, HyperfiniteLengthCategoriesPartII §2.6 and HyperfiniteLengthCategoriesPartIII §§3.9 and 3.12; 2.11 uses RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.4, 2.7, 3.13 and 5.19, HyperfiniteLengthCategoriesPartII §§1.1, 2.6 and 5.14 and HyperfiniteLengthCategoriesPartIII §§3.9 and 3.12; 2.12 uses RestrictionSpacesOfStations §§1.5 and 1.7, RestrictionSpacesOfStationsPartII §§1.1, 1.4, 2.7, 3.16 and 5.19, HyperfiniteLengthCategories §§3.6 and 3.7 and HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 2.7 and 5.14; 2.13 uses RestrictionSpacesOfStationsPartII §§1.1, 1.2, 2.7, 3.13 and 3.16 and HyperfiniteLengthCategoriesPartII §§1.1, 2.6 and 5.14.

## Downstream consumers

A citation §n(x) of this roadmap in the family means section k.n(x) here (Conventions).

- *RestrictionSpacesOfStationsPartV* is to use 1.2(a), 1.2(d) and 1.6(d); *RestrictionSpacesOfStationsPartVI* 1.3(a), 1.3(d), 1.5(a) and 1.5(d).
- *InterpolationAtRetainedPlaces*: its Part II is to use 1.2(d), 1.6(d), 2.7 and 2.9 with 2.9(b); its Part III 2.7 with (a)–(c), 2.8, 2.9 with (c) and 2.12 with (a) and (c); its Part IV 2.7(a)–(b), 2.8 and 2.9 with (c); its Part V 2.10 and 2.12(b)–(c).
- *RestrictionToSynchronizedIntervals*: its first part is to use 2.7(a), (c), 2.9(b), (d), 2.10 and 2.11(a)–(d); its Part II 1.2 with 0.14(a), 2.7, 2.12 with (b), (d), (e) and 2.13 with (a)–(b); its Part III 1.3(c), 2.7(a), (c) and 2.10; its Part IV 1.1(a)–(b), 1.3(a), (c), 1.4(a)–(b), 1.5(a), (b), (d), 2.7–2.9 (with 2.9(e)) and 2.10; its Part V 1.5(a), (c), 2.10 and 2.12(b)(2), (b)(7), (e); its Part VI 1.2(a), 1.3(a), (e), 1.4(a), 1.6(a), (b), (d)–(f), 2.10 and 2.12(a)–(b), (d); its Part VII 1.1, 1.4, 1.5, 1.6(e)–(f) and 2.7–2.13, among them 2.9(c), (e), 2.12(b)(2), (3), (8), 2.12(e) and 2.13(a), (b), (e), and it proves the contracts of 2.12–2.13 for rebased plates; its Part VIII 1.3–1.6 with 1.3(a)–(b), and 2.7–2.13, among them 2.9(a)–(d), 2.12(c)–(e) and 2.13(a), (b), (d) with (d)(2), and it states the further rank condition of OAI26lib's soundness.
- *LocalDifferentsThroughEmbeddings* is to use 0.14(a)(iii) for the inertia field of its class of place data and 0.14(b) for the laws of diffLog, and to cite 1.2(c).

## Scope and ownership

This roadmap owns:
- the inertia criterion at an embedding into ℂ_p of a Galois number field and the factorisation of the root discriminant logarithm into local differents (0.14); these classical facts belong with the places of number fields of PressureLawsAndTaggedPacketsPartIII, at the end of its Layer 3, and are stated here for number fields, with the Galois hypothesis for the inertia criterion;
- the consequences of the pages for arbitrary plates of Layer 1: scalars and clearing at every bound above the price, integrality at a prime, coherence of local families with and without the inertia hypothesis, the local differents of a station field, the section maps, branch actions, evaluation below and above the critical width, flights, tolls and gap bills;
- the contracts of rebasing of Layer 2 as definitions: grids and grid actions, column masks and bills, quotes, clients, carts, the raw sale and quote sheets with the client facts, synchronised cuts, good cuts, totality, boundedness and mesh sales, mesh parameters, rooted and watered plates, spans with their gains, payment and minting, rebased sheets, rolling families with soundness, the gain law, the mesh law and the upgrade, with the two derived facts 2.12(f) and 2.13(f).

It cites and does not restate:
- internal types, transfer, internal maps and finiteness, hyper arithmetic and legality (HyperfiniteLengthCategories §§2.4, 2.5, 3.6, 3.7 and 4.9–4.11);
- orders of magnitude, scales, mid, the residue field, legal residue families, small types, hyperfinite and residue sums and the fixed sequences of scales (HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 1.4, 2.6, 2.7, 4.10, 4.12 and 5.14);
- zones and where(U, f, V), objects, descending maps, binary and hyperfinite products, maps with rank–nullity, injectivity criteria, subobjects and zone objects, copi and the dimension of a product (HyperfiniteLengthCategoriesPartIII §§2.4, 2.6, 2.7, 3.9, 3.10, 3.12–3.14 and 4.15–4.17);
- row heights, clearing prices, guards, kits, station fields, internal primes, slots, station parameters, the reduction operations and the heights of a gauge (RestrictionSpacesOfStations §§1.1–1.7, 5.18 and 5.19);
- widths, the matrices at a station with their sizes and tests, coordinates, motors and sheets, crops, lattice modes, printings and plates, the nine pages, Coherent, sepBill, ratioBill, the mask and price pages with booked and MM, Pages and trials, plus slots, air and AirPage (RestrictionSpacesOfStationsPartII §§1.1–1.6, 2.7, 3.8–3.10, 3.13, 3.16 and 5.19);
- Unram, diffLog and Unram ⟺ e_p = 1 (PressureLawsAndTaggedPacketsPartIII, Conventions and §3.6), R_K (PressureLawsAndTaggedPackets, Conventions), and the prime of an embedding into a p-adic normed field (IdelicReciprocityCountsAndCyclotomicClassGroups §1.2(e)).

Already in the library: inertia groups and their order (Mathlib `Ideal.inertia`, `Ideal.card_inertia_eq_ramificationIdxIn`), the discriminant criterion of unramifiedness (Mathlib `NumberField.not_dvd_discr_iff_isUnramifiedIn`), the factorisation of a nonzero natural number (Mathlib `Nat.prod_factorization_pow_eq_self`), and the criterion that a maximal ideal is unramified in a finite flat extension with a Galois group exactly when every inertia group above it is trivial (Tau Ceti `Ideal.isUnramifiedIn_iff_forall_inertia_eq_bot`, and `Ideal.isUnramifiedAt_iff_inertia_eq_bot_of_isMaximal` at one prime). With the discriminant criterion, the last is 0.14(a)(iii) read at the prime 𝔭_v; 0.14 adds the reading at an embedding, 0.14(a)(i).

Not in this roadmap:
- any page, the class Rooted, and the smallness of Quota as results: they are hypotheses wherever they occur, except 2.12(f);
- the family's headline, that every fair boat has a printing whose hoisted plates satisfy the nine pages, the gauge law and the air page, which the sixth part of the family states and proves (it is named under Downstream consumers above);
- the class PlaceAPI of place data and OAI26lib's theorem placeAPI that proves it; 1.2(c) takes only the one clause of it that its route uses, and 1.2(c′) none;
- the proofs that rebased plates satisfy the pages and the contracts, and the further rank condition of OAI26lib's soundness, which later parts of RestrictionToSynchronizedIntervals treat (named under Downstream consumers above);
- the module hypotheses of OAI26TSF and its proof of Theorem 16.13 (OAI26TSF Section 16.4), which OAI26lib replaces by the contracts.

Words with other meanings elsewhere: a *quote* here (2.9) is not a quote Quote_m of RestrictionSpacesOfStations §4.15; a *plate* is a plate of this family, not a plate of VerticalFluxReduction; a *span* is a pair of cuts, not a linear span; a *net* is a covering quote sheet, not a topological net; the *toll* here (1.6(d)) is not the toll of an inner datum of PressureLawsAndTaggedPacketsPartII §3.10; the *flights*, *bills* and *quotes* here are not those of the reels of PressureLawsAndTaggedPacketsPartIV §2.2; the *rebasing*, *minting* and *upgrade* here are not those of the reels of SimultaneousArithmeticRealizationPartIII §§0.19 and 2.12; a *grid*, *mesh*, *sale*, *cart*, *rooted*, *watered* and *trial* are the words defined above.

## Exact supplier contracts

### From Mathlib

- `PadicComplex` (ℂ_[p], with |p| = 1/p) and ring maps into it.
- `Ideal.inertia`, `Ideal.mem_inertia` (σ is in the inertia group of P when σx − x ∈ P for every x), `Ideal.card_inertia_eq_ramificationIdxIn` (its order is the ramification index, for a finite flat extension of domains with a Galois group and separable residue fields), `Ideal.ramificationIdxIn`.
- `NumberField.rootDiscr` (the root discriminant |disc K|^(1/[K : ℚ]), whose logarithm is R_K).
- `NumberField.discr`, `NumberField.discr_ne_zero`, `NumberField.not_dvd_discr_iff_isUnramifiedIn` (named in the scope; the route of 0.14(a)(iii) reaches the same through PressureLawsAndTaggedPacketsPartIII §3.6(a)).
- `Nat.prod_factorization_pow_eq_self` (n ≠ 0 is the product of its prime powers), `Real.log_nat_eq_sum_factorization` (log n is the sum over the factorisation of n of the exponent times log p), `padicValInt`, `Real.log`.
- `Matrix.scalar`, `Matrix.smul_eq_diagonal_mul`, `Matrix.smul_eq_mul_diagonal` (scalar matrices and their products with a matrix, transferred in 1.1(a)); `Matrix` and `Matrix.mulVec` (the grids of 2.7); `Nat.le_ceil` and `Nat.ceil_lt_add_one` (the natural ceiling, transferred in 1.6(d)).

### From Tau Ceti

- `Ideal.isUnramifiedIn_iff_forall_inertia_eq_bot` and `Ideal.isUnramifiedAt_iff_inertia_eq_bot_of_isMaximal` (TauCeti/NumberTheory/RamificationInertia/Unramified.lean): a maximal ideal of the base of a finite flat extension of domains with a Galois group is unramified exactly when every inertia group above it is trivial, and a maximal prime above it is unramified exactly when its inertia group is trivial. Named in 0.14 as the ideal-theoretic form of 0.14(a)(iii); the route of 0.14 does not need them.

### From TauCetiRoadmap.ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups

- §1.2(e): for a ring map σ of a number field into a p-adic normed field, the integers x with |σ(x)| < 1 form a prime above p and the valuation of σ is equivalent to that of this prime. Used in 0.14 for 𝔭_v and the valuation ring {|v(x)| ≤ 1}.

### From TauCetiRoadmap.PressureLawsAndTaggedPackets

- Conventions: n_K = [K : ℚ] and R_K = log|d_K|/n_K, the root discriminant logarithm. Used in 0.14(b) and, through the station fields, in 1.2(d).

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIII

- Conventions: Unram(K, p) means p ∤ disc K, and diffLog(K, p) = −log|disc K|_p/n_K = v_p(disc K)·log p/n_K.
- §3.6(a): for K Galois, Unram(K, p) holds if and only if e_p = 1. Used in 0.14(a)(iii).

### From TauCetiRoadmap.HyperfiniteLengthCategories

- §2.4 internal types and αˢ; §2.5 transfer; §3.6 internal maps, internal finiteness, |A|ₕ and [n]; §3.7 hyper arithmetic, with the internal logarithm of ℝˢ in §3.7(c); §4.9 plots and legal elements, with §4.9(d) (a legal function sends legal elements to legal elements and plots to plots); §4.10(b) internal maps are legal; §4.11 the closure rules of legality (a family given by transfer from plots is a plot, and the logical and data operations preserve plots), with §4.11(a) maps applied classwise to plots in αˢ give plots, so the components of an internal tuple are legal in it.

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartII

- §1.1 the comparison relations and their laws; §1.2 scales, the value v(G), the order of scales, moderate and tiny elements; §1.4(b) mid; §2.6 the residue field R_G with val and res and their laws (res monotone on moderate elements); §2.7 legal residue families and G-small types; §4.10(b) hyperfinite sums; §4.12 light sets and residue sums, with Σ_s(res ∘ g) = res of the hyperfinite sum for g moderate on a light s; §5.14(d)–(e) the sequences Slack_i and Ej_j with their scales.

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartIII

- §2.4 length categories at a scale with their signatures and arrows; §2.6 zones and where(U, f, V); §2.7 dimension of zones, detection of equality by dimension; §3.9 objects, views, subobjects, the dimension of a subobject and the hull; §3.10 descending wire maps and binary products; §3.12 maps, copair, images, preimages, kernels, rank and rank–nullity; §3.13 injective, surjective and bijective maps with the dimension criteria; §3.14 subobjects as objects, quotients and zone objects; §4.15 hyperfinite products; §4.16 copi and sums of maps; §4.17(d) the dimension of a hyperfinite product.

### From TauCetiRoadmap.RestrictionSpacesOfStations

- §§1.1–1.2 row heights, the logarithmic house, clearing, the common clearing price and the existence of a common clearer at any bound above it (§1.2(c)); §1.3 guards; §1.4 kits; §1.5 station fields with home, rd, dg, Ram and internal primes with log p ≥ 1/2 (§1.5(b)); §1.6 slots, their order with n·t ≤ m(n) < n·t + 1 (§1.6(b)) and apartness; §1.7 station parameters, the settings (§1.7(c)) and the fits (§1.7(d)); §5.18(a) the reduction operations, monotone and below where; §5.19(a) the height of a gauge, 0 at the zero zone, and §5.19(c) the reductions of zones of height 0.

### From TauCetiRoadmap.RestrictionSpacesOfStationsPartII

- §1.1 widths, live, wide, dyadic slots and the scales basic, bigger, d, floorWide, slotCap, loft, ledge; §1.2 mat, branch and local families, vert, atPrime, vertical, scalar, powMat, natMat, fare, load, logSize, ht, price, htB, priceB, OK, OkB, Full, OkLocal, Cheap, CheapB, Pass, diff, IntegralAt and step, with their laws (§1.2(c)–(d)); §1.3 coordinates, act and coords; §1.4 motors, chassis, track, height, red₂, rate, liners, sheets, V(x), X(s), V₂, den₂, film, Vy, with freeness (§1.4(c)); §1.5 crops; §1.6 lattice modes, twist, canon, sep, ratio, shape, shift, load and valid modes; §2.7 printings and plates with all their operations and the derived Flies, FliesB, FliesV, Sub and ver; §§3.8, 3.9 and 3.10 SectionPage, ColdPage, Coherent, sepBill, ratioBill and FlightPage; §3.13 MM, booking, bookingNum, booked and PricePage; §3.16 Pages and trials; §5.19 plus slots, PlusPage, onMiddle, air and AirPage.

## References

- OAI26TSF: OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, December 19, 2026 edition, in the repository openai/math (machine-written, not refereed). Cited: §16.1.3 (p. 438), Definition 16.9 (p. 441), Definition 16.12 and Theorem 16.13 (p. 443), all in §16.1 (from p. 436), and §16.4 (from p. 451).
- OAI26BSD: OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, OpenAI Math Release preprint, December 19, 2026 edition, same repository (machine-written, not refereed). Cited: Definition 3.31 and the paragraph after it (p. 52), in §3.4.1 (from p. 50).
- OAI26lib: OpenAI, the formal library accompanying these preprints, folder lean/OAI/NumberTheory of openai/math at commit 25d68c0 (Lean 4 with Mathlib; machine-written, not refereed). Files: RankCircuits/Rectangle/{Scalar, Permit, Diff, Routing, Slice, Vertical, Eval, Gap}.lean; RankCircuits/Place/{API, Inertia, Product, Complete}.lean; EllipticRank/Dense/{Grid, Bill}.lean; EllipticRank/Rebase/{Offer, Budget, Sync, Result, Contract}.lean; EllipticRank/Desk/{Finale, Exit}.lean.
- Mil20: J. S. Milne, *Algebraic Number Theory*, version 3.08 (2020), course notes on the author's page. Cited: Theorem 3.35 (p. 60); §7 "Ramification groups" and Theorem 7.58 (pp. 130–131); Proposition 8.10 and the decomposition and inertia groups after it (pp. 139–140).
