# Roadmap: pressure laws and tagged packets, part II

**Summary.** The programme this roadmap serves ends in three results that the source collection's formal assemblies reach from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (ZerosOfEllipticLFunctions); the rank of such a curve equals the order of its L-function at s = 1 (RankAndOrderOfVanishing); and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). It serves them through the later parts of its family, PressureLawsAndTaggedPacketsPartIII to PressureLawsAndTaggedPacketsPartXII, which build arenas, kits, decks and packet estimates on the cost class stated here; it proves none of these results.

It is the second of twelve parts restating the formal library behind the pressure chapter of a machine-written manuscript on the Riemann hypothesis for elliptic curves over ℚ. Over a *scene* (a space Y with apartments) and a field K it defines *configurations* of records and sensors on a finite set of labels; a class of *costs*, a real cost of each configuration at each flavour (cold, a finite place, an embedding into ℂ) with about twenty laws; *means* on a set; *engines*, the extended-real cost systems of one chip, and *chip agreement* of costs with engines at an embedding K → ℂ_p; representatives of crude prices, menus and *formulas*, means over representatives at every place obeying a product formula; and tolls.

Its headline theorems:
- *Characters over places.* Let K be a number field of degree n, s a finite set of finite places (a prime p with a ring map K → ℂ_p), and β a real budget at each place whose sum over the embeddings K → ℂ and the places of s is at least 2n·log n. Then every additive χ : O_K → ℝ/ℤ is x ↦ Σ_w ψ_w(w(x)), the sum over those places, for additive ψ_w on ℂ or ℂ_p with ‖ψ_w(z)‖ ≤ e^(β(w))·|z|. The library's threshold, the number of these places times 2n·log 16, is a case.
- *Means.* A mean on a set is a normalised linear functional on all real functions, monotone between bounded ones. If a set of real functions on a set contains 0, is closed under addition, and every upper bound of each member is nonnegative, some mean is nonnegative on its bounded members. Every nonempty commutative semigroup carries a mean that does not change when a bounded function is translated.
- *Costs from modular prices* (the library's route, in outline). If every finite set of sites of a scene S carries a modular table realising its steps, then for every number field K there is a formula for (S, K), and from it costs over (S, K) with chip agreement at every embedding K → ℂ_p.

PressureLawsAndTaggedPackets supplies scenes, frames, Λ, bands and certificates; ArithmeticTensorProductFormulaPartII crude prices, their geometry, sector prices, devices and widths along an air; ArithmeticTensorPricesPartII the minimax lemma for means; AmenableGroups the Markov–Kakutani theorem and the invariant means on the bounded functions of a commutative semigroup; ArithmeticTensorPrices the covering by adelic balls and the two-error comparison that modular comparison extends.

Below, Layer 1 states sites and steps, configurations, the cost class, means, engines with chip agreement, and modular prices of a scene; Layer 2 representatives, menus and formulas, characters over places and the product formula from modular prices; Layer 3 tolls with their engines, costs from a formula, and a comparison with the manuscript.

## Conventions

- **Sources and status.**
  - OAI26RHE is the manuscript, cited by printed numbers. OAI26lib is its formal library at commit 25d68c0; its locators are paths under lean/OAI/NumberTheory/RankCircuits (abbreviated as below) followed by declaration names, written in plain type. They are the library's names, not Lean names of this roadmap. Both are machine-written and unrefereed.
  - Abbreviated folders: CF = Config, CH = Chip, PF = PF, AE = Aero, all under RankCircuits.
  - Every section carries a status. *T1*: the route written is complete from Mathlib, the cited sections and earlier sections. *T2*: the statement is exact; the route is an outline naming the library's steps in order with what each takes, and the detailed proof is the collection's at the files named. "Proved in the collection's Lean development" means that the library has a declaration with a closed term for the statement; nothing is built here, and no statement rests on the library being free of sorry. A section without a theorem has status *definition*; 3.12 is a *comparison*.
- **Numbering.** The other parts of the family cite the sections of this roadmap by the numbers §1–§12. Here the minor id is that number:

  | Family | Here | Subject |
  | --- | --- | --- |
  | §§1–5 | 1.1–1.5 | sites, steps, mixes; configurations; the cost class; means; engines and chip agreement |
  | §§6–9 | 2.6–2.9 | states and representatives; menus and formulas; characters over places; the product formula |
  | §§10–12 | 3.10–3.12 | inner tolls; costs from a formula; the manuscript |
  | — | 1.13 | modular comparison and modular prices of a scene |

  A citation "§n" or "§n(x)" in the other parts of the family means the section with minor id n here and its clause (x). The clause labels follow that numbering; 1.4(c), 2.8(b), 3.11(c) and the API bullets extend it.
- **Fields and places.**
  - K is a field. O_K is Mathlib's `NumberField.RingOfIntegers`, the integral closure of ℤ in K, defined for every field. When K is a number field, n_K = [K : ℚ], and Arch K is the set of ring maps K → ℂ (embeddings, not places), as in the Conventions of PressureLawsAndTaggedPackets.
  - A *finite place* is v = (p, ι_v) with p prime and ι_v : K → ℂ_p a ring map, ℂ_p being Mathlib's `PadicComplex`, with |p| = 1/p. Distinct embeddings over one prime ideal are distinct finite places. The *places* of K are the members of Arch K and the finite places. In Suggested.lean a finite place is a `PadicEmbedding` of K: a natural number p, the fact that it is prime, and a ring map K → ℂ_p. It is finer than Mathlib's `NumberField.FinitePlace`, the absolute value of a place, which identifies the embeddings over one prime ideal.
- **Bands, logarithms and counts.** A band b = (a, b) has 0 < a < b (PressureLawsAndTaggedPackets, Conventions). Logarithms are natural. #X is the number of elements of a finite set, log#X its logarithm, and rangeLog f = log#(range f) for a map f from a finite set to any set.
- **The circle.** ℝ/ℤ is Mathlib's `UnitAddCircle`, and ‖θ‖ is the distance from a representative of θ to ℤ.
- **Values.** ℝ ∪ {−∞} is Mathlib's `WithBot` of ℝ, and the real value x° of x reads −∞ as 0. [−∞, ∞] is Mathlib's `EReal`, with x + ∞ = ∞ for x > −∞.
- **Universes.** Sets of labels, legs, row names and words lie in the lowest universe. The index set of chip agreement (1.5) lies in the next one: it is a set of representatives (2.6), ultrafilters on states whose prices are functions on all layouts.
- **Sets of sites.** ArithmeticTensorProductFormulaPartII states layouts, prices at a width function, crude prices and devices on a set S of sites; its definitions use no structure of S (its §4.4(d) forms S ⊔ I for any set I). Here they are read on the set ℝ × Y of sites of a scene and on its subsets.
- **Two meanings of "engine".** An engine here is the cost system of one chip (1.5). It is not the condition Engines(P, C) on setups of PressureLawsAndTaggedPackets §2.10.
- **Two meanings of "modular price".** The modular prices of a scene (1.13(e)) are a property of a scene: every finite set of sites carries a table of pair distances of a price that respects modular comparison and realises the steps. A modular price of ArithmeticTensorPrices §4.2 is one price on a finite set of parties, monotone along the comparison ⪯₂ of ArithmeticTensorPrices §4.1. The two meet in 1.13(b) and (c): modular comparison extends ⪯₂, and a price that respects it is the analogue of a modular price for the prices of ArithmeticTensorProductFormulaPartII §3.2.
- **Two meanings of "toll".** The toll of an inner datum (3.10) is a mean of limits of costs of raw ledgers. It is not the toll of a matrix between scored norms of ArithmeticTensorProductFormula §3.3.
- **Suggested.lean.** It states 1.4(a), 1.4(c), 2.8(a) and 2.8(b), with the definitions they need: means (`IsMean`, 1.4), finite places (`PadicEmbedding`, above) and admitted characters (`AdmittedAt`, 2.8). The objects of 1.1–1.3, 1.5, 1.13 and Layers 2 and 3 other than 2.8 rest on scenes, the Gaussian width, crude prices and devices, which are stated in roadmaps of their own and are not carriers of the pinned libraries, so the theorems about them are stated in this README only.
- **Junk values.** The bills of 1.5 are Lebesgue integrals, finite under the goodness conditions that the laws attach to them (1.5, API). eval (2.7) is Mathlib's `Filter.limUnder`; 2.7 proves that the limit exists at every mode. The one-wire value hc(D, c) of ArithmeticTensorProductFormulaPartII §6.2 is used at c > 0 or at D = 0, where it is 0.
- **The sensor convention, with a witness.** A sensor m with band (a, b), centre c and size s has plus_m = c + s and minus_m = c − s; the pair minus(m) = (core(minus_m), b·s) carries the larger slope b, and plus(m) = (core(plus_m), −a·s) the smaller slope a (1.5). For the band (1, 2), c = 0 and s = 1: minus(m) = (core(−1), 2) and plus(m) = (core(1), −1), so the split of m has the book {minus(m)} and the lower pair plus(m), of score −1 < 2.

## Layer 1: the cost class and its vocabulary

This layer states the vocabulary that the later parts of the family take from this one: sites and steps of a scene, configurations, the class of costs, means, engines and chip agreement, and the modular prices of a scene that the product formula of Layer 2 assumes.

### 1.1 Sites, steps and mixes

The definitions and laws of this section, with the modular prices of 1.13, belong to the subject of ArithmeticTensorProductFormulaPartX (modular prices of site sets and scenes), a planned later part of the ArithmeticTensorProductFormula family that is to state their calculus; the definitions are stated here.

Let S be a scene with space Y (PressureLawsAndTaggedPackets §1.1). A *site* is a point of ℝ × Y, with 0 = (0, 0) and t·(r, y) = (tr, t·y). Put core(r) = (r, 0) and shift_r(x₁, y) = (x₁ + r, y). For an apartment a : E → Y, the *floor space* is ℝ × E with the ℓ² norm (Mathlib `WithLp` 2), and site_a(p) = (p₁, a(p₂)); for a frame F this is site_F, and the floor space is the momentum space M_F (PressureLawsAndTaggedPackets §1.1).
- Step(x, y, d) holds when some apartment a : E → Y and points p, q of its floor space have x = site_a(p), y = site_a(q) and d = ‖p − q‖.
- Mix_t(x, y, z), for real t, holds when some apartment a and points p, q of its floor space have x = site_a(p), y = site_a(q) and z = site_a((1 − t)p + tq).

(i) For s, t ≥ 0, every site x and every real r: 1·x = x, 0·x = 0, (st)·x = s·(t·x) and t·core(r) = core(tr). For every real t and r: t·shift_r(x) = shift_(tr)(t·x), shift_r(core s) = core(s + r), shift_0(x) = x and shift_s(shift_r(x)) = shift_(r+s)(x).

(ii) Step(x, x, 0). Step(x, y, d) gives d ≥ 0 and Step(y, x, d). Step((r, y), (r′, y), |r − r′|). Mix_t(x, x, x). Mix_t((r, y), (r′, y), ((1 − t)r + tr′, y)). At y = 0 the third and the fifth read Step(core r, core r′, |r − r′|) and Mix_t(core r, core r′, core((1 − t)r + tr′)).

Route.
- Every site is site_a(p) for an apartment a from a line, by the last axiom of a scene.
- (i) Apartments commute with nonnegative scalings and send 0 to 0, so t·a(v) = a(tv) for t ≥ 0 and t·0 = 0 in Y. The identities for shifts concern the first coordinate only.
- (ii) For Step(x, x, 0) take p = q. Symmetry exchanges p and q. For the horizontal laws pick an apartment a and v with a(v) = y, and take p = (r, v) and q = (r′, v): then ‖p − q‖ = |r − r′| and (1 − t)p + tq = ((1 − t)r + tr′, v).

*Needs:* PressureLawsAndTaggedPackets §1.1; Mathlib `WithLp`.

Locators: OAI26lib Scene.lean (Site, Apt, core, shift, Apt.site, shift_core, shift_shift, smul_core, smul_shift, one_smul_site, zero_smul_site, mul_smul_site, Step, Step.refl, Step.symm, Step.horiz, Step.core, Mix, Mix.refl, Mix.horiz, Mix.core).

*Status:* definitions; (i) and (ii) T1.

**Checks.**

- *The Euclidean scene.* Let Y = ℝ², with the linear isometric embeddings E → ℝ² as apartments: they are closed under precomposition with linear isometric embeddings, and every point lies on a line through 0. Then Step(x, y, d) holds exactly when d is the Euclidean distance of x and y in ℝ × ℝ² = ℝ³ (a linear isometry keeps ‖p₂ − q₂‖, and the identity of ℝ² is an apartment), and Mix_t(x, y, z) exactly when z = (1 − t)x + ty. For instance Step(core 0, (0, (3, 4)), 5).
- *Steps need not determine distances.* Let Y = ℝ, with the linear functionals ⟨w, ·⟩ on finite-dimensional spaces as apartments (closed under precomposition, and the identity of ℝ covers every point). For every d > 0 the apartment v ↦ v/d on ℝ and p = (0, 0), q = (0, d) give Step((0, 0), (0, 1), d). This scene has no modular prices (1.13, Checks).

### 1.2 Configurations

Let S be a scene, K a field and α a set of labels. The definitions are these.
- *Rate.* rate(b) = log((a + b)²/(4ab)) for a band b = (a, b).
- *Records and sensors.* A record is a site together with an equivalence relation on α. A sensor z = (b_z, f_z, c_z, s_z) is a band b_z, a reading f_z : α → O_K, a centre c_z ∈ ℝ and a size s_z ∈ ℝ; plus_z = c_z + s_z and minus_z = c_z − s_z.
- *Configurations.* A configuration x on α is a pair of finite multisets, one of records and one of sensors. With 0 and the sum of multisets, the configurations on α form a commutative monoid.
- *Validity.* Sep(x) holds when labels related by every record of x are equal; Good(x) when every size is ≥ 0; x is valid when both hold.
- *Holding.* x holds f : α → B, for any set B, at a site p when labels related by every record of x sited at p have equal f-values.
- *Generators.* record(p, f) is the configuration with one record, at p, whose relation is "equal f-values" (Mathlib `Setoid.ker`); sensor(z) is the configuration with the one sensor z; mask(b, f, c, s) = sensor((b, f, c, s)).
- *Operations.* For g : β → α, pull_g maps configurations on α to configurations on β: relations are pulled back along g, readings composed with g, and sites, bands, centres and sizes are kept. prod(x, y) = pull_(pr₁)x + pull_(pr₂)y on α × β, for x on α and y on β. shift_r moves every site by shift_r and adds r to every centre. scale_t multiplies sites, centres and sizes by t.
- *Mixing.* Mix_t is the least relation on triples of configurations on α that contains (x, x, x), is closed under sums, contains (record(p, f), record(q, f), record(m, f)) whenever Mix_t(p, q, m) (1.1) and f : α → B, and contains (mask(b, f, c, s), mask(b, f, c′, s′), mask(b, f, (1 − t)c + tc′, (1 − t)s + ts′)).
- rangeLog f = log#range(f), as in PressureLawsAndTaggedPackets (Conventions).

API.
- pull_g, shift_r and scale_t are homomorphisms of commutative monoids. pull along the identity is the identity, and pull_(g∘h) = pull_h ∘ pull_g. shift_s ∘ shift_r = shift_(r+s), and scale_t ∘ shift_r = shift_(tr) ∘ scale_t for t ≥ 0, by 1.1(i).
- record(p, f) = record(p, f′) whenever f and f′ have the same fibres.
- If x is valid and y good, x + y is valid. prod(x, y) is valid when x and y are. pull_e x is valid when x is and e is a bijection. shift_r and scale_t, for t ≥ 0, keep validity.
- x + record(p, f) holds f at p. If x holds f at p, then x holds h∘f at p for every map h, and x + y holds f at p for every y.

*Needs:* §1.1; Mathlib `Multiset`, `Setoid.ker`, `NumberField.RingOfIntegers`.

Locators: OAI26lib CF/Syntax.lean (Band.rate, Record, Sensor, Sensor.plus, Sensor.minus, Config, Sep, Good, Valid, Holds, record, sensor, mask, map, pull, prod, shift, scale, Mix), CF/Cost.lean (rangeLog).

*Status:* definitions; the API T1.

**Checks.**

- *The rate.* rate(1, 2) = log(9/8) ≈ 0.117783. In general rate(b) = 2·log((a + b)/(2√(ab))), twice the logarithm of the ratio of the arithmetic and the geometric mean; the variant without the factor 2 gives ≈ 0.058892 at (1, 2).
- *Validity separates.* The configuration 0 is valid only when α has at most one element, since Sep(0) says that any two labels are equal. record(p, id) is valid on every α.
- *Holding is local to the site.* record(p, id) holds every f at p. If q ≠ p, record(q, id) holds at p only the constant maps, since it has no record sited at p.

### 1.3 The cost class

Let S be a scene and K a number field. The definitions are these.
- *Flavours.* The flavours of K are cold, fin(v) for a finite place v, and arch(σ) for σ ∈ Arch K. Cold and fin(v) are *nonarchimedean*. C_σ stands for C_arch(σ).
- *Fees.* Fees give a real fee(b, f) ≥ 0 for every finite nonempty α, band b and f : α → O_K. For a configuration x, total(x) is the sum over the sensors z of x, with multiplicity, of fee(b_z, f_z).
- *Clusters.* For a finite set I, bands b_i, readings z_i : α → O_K and s ∈ ℝ, cluster(b, z, s) = record(0, id) + record(core(−s), id) + Σ_i mask(b_i, z_i, 0, s).
- *Certificates.* A certificate at σ ∈ Arch K for (b, z, u, d), where the b_i are any bands, u : α → B maps into any set B and d is real, and its bound bound(c), are those of PressureLawsAndTaggedPackets §2.5 for the family (b_i, z_i), with u in place of the reading r there; that section asks nothing of the values of r, and the condition b_i ≤ p·a_i of its opening sentence concerns spread families and is not asked here.

**Definition.** *Costs* C over (S, K) give a real C_v(x) for every finite nonempty α, flavour v and configuration x on α, with the following laws. In them x, x′ and z are configurations on α, y is a good configuration on α, y′ is a configuration on a finite nonempty β, and the hypotheses are in brackets.

The general laws, at every flavour v:
- *nonneg*: C_v(x) ≥ 0 [x valid].
- *prod*: C_v(prod(x, y′)) = C_v(x) + C_v(y′) [x and y′ valid].
- *pull*: C_v(pull_e x) = C_v(x) [x valid, e : β → α a bijection].
- *mono*: C_v(x) ≤ C_v(x + y) [x valid].
- *free*: C_v(x + record(p, f)) = C_v(x) [x valid and holding f : α → B at p].
- *shift*: C_v(shift_r x) = C_v(x) [x valid, r real].
- *convex*: C_v(z) ≤ (1 − t)·C_v(x) + t·C_v(x′) [x and x′ valid, t ∈ [0, 1], Mix_t(x, x′, z)].
- *move*: C_v(x + record(q, f)) ≤ C_v(x + record(p, f)) + d·rangeLog f [Step(p, q, d), x + record(p, f) valid].
- *diag*: C_v(Σ_(p∈s) record(site_a(p), id)) = w(s)·log#α [a an apartment on a finite-dimensional E, s a nonempty finite subset of its floor space, w the Gaussian width of ArithmeticTensorProductFormula §1.1 on the floor space].
- *pair*: C_v(record(p, id) + record(q, id)) = d·log#α [Step(p, q, d)].

The laws at the nonarchimedean flavours v:
- *copy*: C_v(x + Σ_(p∈r) record(site_a(p), f)) ≤ C_v(x) + (w(r) − w(s))·rangeLog f [x valid, a an apartment, s ⊆ r finite subsets of its floor space, s nonempty, x holding f at site_a(p) for every p ∈ s].
- *held_sensor*: C_v(x + sensor z′) = C_v(x) [x valid, s_(z′) ≥ 0, x holding f_(z′) at core(plus_(z′))].
- *mask_zero*: C_v(x + mask(b, f, c, 0)) = C_v(x + record(core c, f)) [x valid].

The further laws:
- *scale*: C_cold(scale_t x) = t·C_cold(x) [x valid, t ≥ 0].
- *arch_held*: C_σ(x + sensor z′) ≤ C_σ(x) + 100e^(−β)/a [x valid, s_(z′) ≥ 0, x holding f_(z′) at core(plus_(z′)), β ≥ 1 with β + log max(1, |σ(f_(z′)(i))|) ≤ s_(z′)·a for every label i, a the left end of b_(z′)].
- *fees*: a choice of fees.
- *fin_le*: C_fin(v)(x) ≤ C_cold(x) [x valid].
- *arch_le*: C_σ(x) ≤ C_cold(x) + total(x) [x valid].
- *pf*: Σ_(v∈s) (C_cold(x) − C_fin(v)(x)) ≤ Σ_(σ∈Arch K) (C_σ(x) − C_cold(x)) [x valid, s a finite set of finite places].
- *cert*: for all large real s, C_σ(cluster(b, z, s) + record(core d, u)) ≤ s·(log#α + Σ_i rate(b_i)) + d·rangeLog u + bound(c) + ε [d > 0, c a certificate at σ for (b, z, u, d), ε > 0].

API.
- *One point.* C_v(record(p, id)) = 0 at every flavour, by diag at one point.
- *Flavours agree without sensors.* Let x be valid with no sensor, so that total(x) = 0. By arch_le every term C_σ(x) − C_cold(x) is ≤ 0, and by fin_le every term C_cold(x) − C_fin(v)(x) is ≥ 0. So pf at s = ∅ gives C_σ(x) = C_cold(x) for every σ, and then pf at s = {v} gives C_fin(v)(x) = C_cold(x) for every v.
- *The excess is bounded by the fees.* For valid x and every finite set s of finite places, 0 ≤ Σ_(v∈s) (C_cold(x) − C_fin(v)(x)) ≤ n_K·total(x).

*Needs:* §§1.1 and 1.2; PressureLawsAndTaggedPackets §2.5; ArithmeticTensorProductFormula §1.1.

Locators: OAI26lib CF/Cost.lean (Flavor, Flavor.NA, Fees, Fees.total, expAvg, cluster, Gauge, Cert, Cert.bound, rangeLog, Costs).

*Status:* a class (definition); its instance is 3.11; the API T1.

**Checks.**

- *One label, one point.* A valid configuration separates the labels by its records, so 0 is valid only when α has one element. diag at one point gives C_v(record(p, id)) = 0, the Gaussian width of a point being 0.
- *diag and pair agree.* For two points p, q of a floor space, w({p, q}) = ‖p − q‖ (the normalisation of ArithmeticTensorProductFormula §1.1), and Step(site_a(p), site_a(q), ‖p − q‖). So both laws give ‖p − q‖·log#α: in the Euclidean scene (1.1, Checks), for core 0 and (0, (3, 4)) on two labels, 5·log 2 ≈ 3.465736. Without the factor √(2π) in w, diag would give ≈ 1.382629 and contradict pair.
- *The zero function is not a cost system.* pair at Step(core 0, core 1, 1) on two labels forces the value log 2.
- *Some scenes carry no costs.* In the scene of linear functionals (1.1, Checks), pair at Step((0, 0), (0, 1), 1) and at Step((0, 0), (0, 1), 2) on two labels would give log 2 = 2·log 2.

### 1.4 Means

Let I be a set. A real function f on I is *bounded* if |f| ≤ C for some C. A *mean* E on I is a map from all real functions on I to ℝ with E(c) = c for constants c, E(f + g) = E(f) + E(g), E(c·f) = c·E(f), and E(f) ≤ E(g) whenever f ≤ g and both are bounded. Then I is nonempty: on the empty set the constants 0 and 1 are one function. Along m : I → J a mean E gives the mean f ↦ E(f∘m) on J, its image. In Suggested.lean a mean is a real linear map E on the functions I → ℝ satisfying `IsMean`: E(1) = 1, and E(f) ≤ E(g) whenever f ≤ g and f, g have bounded range (Mathlib `Bornology.IsBounded`); E(c) = c follows by linearity.

API.
- E(−f) = −E(f), E(f − g) = E(f) − E(g), and E commutes with finite sums.
- If f is bounded and f ≤ c, then E(f) ≤ c; if c ≤ f, then c ≤ E(f).
- On a finite set every function is bounded, and the means are the maps f ↦ Σ_i λ_i·f(i) with λ_i ≥ 0 and Σ_i λ_i = 1.
- Images compose: the image along n∘m is the image along n of the image along m.

**Statement.**

(a) *Tests.* Let 𝒯 be a set of real functions on I that contains 0, is closed under addition, and is such that every upper bound of every member is ≥ 0. Then some mean E on I has E(f) ≥ 0 for every bounded f in 𝒯 (`exists_isMean_of_tests`).

(b) *Invariant means.* On every commutative monoid M some mean E has E(f(· + a)) = E(f) for every bounded f and every a ∈ M.

(c) *Semigroups.* On every nonempty commutative semigroup M, written additively, some mean E has E(f(· + a)) = E(f) for every bounded f and every a ∈ M (`exists_isMean_add_invariant`). A commutative monoid is a nonempty commutative semigroup, so (b) is the case of (c).

Route.
- (a) Specialise ArithmeticTensorPricesPartII §4.1, the minimax lemma for means: if 𝒮 is a set of bounded real functions on I with 0 ∈ 𝒮, such that any f, g ∈ 𝒮 have some h ∈ 𝒮 with h ≤ f + g, and sup f ≥ 0 for every f ∈ 𝒮, then some positive linear functional M on the bounded functions with M(1) = 1 has M(f) ≥ 0 for every f ∈ 𝒮.
  - At f = 0 and the upper bound −1, the hypothesis makes I nonempty.
  - Let 𝒮 be the set of bounded members of 𝒯. It contains 0 and is closed under addition, and for f ∈ 𝒮 the number sup f is an upper bound of f, hence ≥ 0.
  - Extend M linearly from the bounded functions to all functions (Mathlib `LinearMap.exists_extend`). The extension is normalised, additive and homogeneous, monotone between bounded functions, and ≥ 0 on the bounded members of 𝒯.
  - The library proves (a) directly, by M. Riesz extension (Mathlib `riesz_extension`) on the cone of the bounded x for which some c gives, for every r ≥ 0, a member f of 𝒯 with f ≤ r·x + c (Mean.lean, exists_by_tests).
- (b) and (c), first route. Apply AmenableGroups §9.7, *Invariant means on commutative semigroups*, to the nonempty commutative semigroup M with the discrete topology: it gives a normalised positive linear functional on the bounded functions on M invariant under every translation, from the Markov–Kakutani theorem of AmenableGroups §9.2. Extend it linearly to all functions as in (a).
- (b) and (c), second route, through (a). Take as tests the finite sums of functions g(· + a) − g, with g bounded and a ∈ M; they contain 0 (the empty sum) and are closed under addition. Let f = Σ_(k≤n) (g_k(· + a_k) − g_k), with |g_k| ≤ C_k, be bounded above by b. Fix x ∈ M and N ≥ 1, and average f over the N^n points x + Σ_k m_k·a_k with 0 ≤ m_k < N. The k-th summand telescopes along the k-th coordinate, so the average is at least −Σ_k 2C_k/N. Hence b ≥ 0. A mean from (a) has E(g(· + a) − g) ≥ 0 and E((−g)(· + a) + g) ≥ 0, so E(g(· + a)) = E(g). This uses a point of M and commutativity, not a neutral element (Mean.lean, invariant, for commutative monoids).

*Needs:* ArithmeticTensorPricesPartII §4.1; Mathlib `LinearMap.exists_extend`; AmenableGroups §§9.2 and 9.7.

The first route of (b) and (c) is the one that needs AmenableGroups §§9.2 and 9.7; (a), and (b) and (c) by the second route, need ArithmeticTensorPricesPartII §4.1 and `LinearMap.exists_extend` only.

Locators: OAI26lib Mean.lean (Bounded, Mean, Mean.nonempty, Mean.map, exists_by_tests, invariant); (a) and (b) are proved in the collection's Lean development; (c) is not in it and rests on its two routes above.

*Status:* definitions; (a) T1; (b) and (c) T1 given AmenableGroups §9.7 by the first route, and T1 by the second; the API T1.

For a commutative group with the discrete topology, (b) is the amenability of AmenableGroups §6.3, read on bounded functions.

**Checks.**

- *Two points.* On I = {1, 2} the means are E(f) = λ·f(1) + (1 − λ)·f(2) with λ ∈ [0, 1].
- *The test hypothesis is needed.* The set {0, −1, −2, …} of constants contains 0 and is closed under addition, but −1 has the upper bound −1 < 0, and no mean has E(−1) ≥ 0.
- *Invariance kills finite sets.* On the monoid ℕ, the point mass at 0 is a mean but not invariant: it is 1 at the indicator of {0}, whose translate by 1 is the zero function. Write δ_k for the indicator of {k}. Every invariant mean of (b) has E(δ_0) = E(δ_0(· + 1)) = E(0) = 0, and E(δ_k) = E(δ_k(· + k)) = E(δ_0) = 0 for every k.
- *Nonemptiness in (c).* The positive integers under addition form a commutative semigroup without neutral element, to which (c) applies; the empty semigroup carries no mean.

### 1.5 Engines and chip agreement

Let S be a scene, K a field, L a normed field, v : K → L a ring map and R a set of row names. The definitions are these.

*Pairs, books and splits.* Pairs, their fitting, their profiles and books with their profiles are those of ArithmeticTensorProductFormulaPartII §6.1: a pair (y, b) has a site y and a score b; p fits q when they have the same site and the score of p is at most that of q; on a real inner product space the profile of (y, b) is k ↦ b + ⟨y, k⟩; a book is a row pair with a finite set of pairs of strictly lower score, and its profile is the maximum of the profiles of its pairs. Here:
- pairs(A) is the row pair of a book A together with its other pairs, and sites(A) is the set of their sites;
- A fits B when every pair of A fits some pair of B;
- pairs and books are carried along a map of sites by mapping their sites and keeping their scores;
- a *split* s is a book B_s with a pair lo_s whose score is below that of the row pair of B_s.

*Signals and tapes.*
- Signals are polynomials in variables X_r (r ∈ R) with coefficients functions α → L (Mathlib `MvPolynomial` over the ring of functions α → L). A function f : α → L is a constant signal; vars(z) is the set of variables of z.
- An *extra* on α is tap(z, p), with z a signal and p = (p_n)_(n∈ℕ) a sequence of pairs on sites, or split(r, z, s), with r ∈ R and s = (s_n) a sequence of splits on sites. Its variables are vars(z), together with r for a split.
- A *tape* t is a finite multiset of extras, and used(t) is the union of their variables. Tapes pull back along maps of labels, by composing the coefficients.
- Has(t, n, z, p) holds when t has a tap (z, q) with p fitting q_n, or a split (r, w, s) with either z = X_r and p fitting a pair of the book of s_n, or z = w − X_r and p fitting lo of s_n. HasBook(t, n, z, A) holds when Has(t, n, z, q) for every pair q of A.
- Mix_u on triples of tapes is the least relation that contains (t, t, t), is closed under sums, and contains the triple of single taps of one signal z at the constant pairs (core x, a), (core y, b) and (core((1 − u)x + uy), (1 − u)a + ub).

*Sensors as splits.* For a sensor m with band (a, b): minus(m) = (core(minus_m), b·s_m) and plus(m) = (core(plus_m), −a·s_m). For s_m > 0, split(m) is the split with book {minus(m)} and lo = plus(m). reading_v(m) is the constant signal i ↦ v(f_m(i)).

*Free taps.* For a configuration c, a tape t and n ∈ ℕ, Free(c, t, n) is the least relation on pairs (signal, pair) that contains:
- (z, p) when Has(t, n, z, p);
- (f, p) for a constant signal f held by c at the site of p with |f(i)| ≤ e^(−score(p)) for every label i;
- (z − w, p) when Has(t, n, z, p) and Has(t, n, w, p);
- (z·w, (x, a + b)) when Has(t, n, z, (x, a)) and Has(t, n, w, (x, b));
- (z, (core((1 − u)x + uy), d)) when Has(t, n, z, (core x, a)), Has(t, n, z, (core y, b)), 0 < u < 1 and d < (1 − u)a + ub;
- (z, (x, a)) when Has(t, n, z, (x, b)) and Has(t, n, z^k, (x, k·a)) for some k ≥ 1.

*Bills and goodness.* For a frame F, a book A and a pair p on M_F, with Λ the measure of PressureLawsAndTaggedPackets §1.2 on M_F:
- tapBill(A, p) = ∫ max(0, prof_p − prof_A) dΛ;
- splitBill(A, s) = ∫ max(0, min(prof_(B_s), prof_(lo_s)) − prof_A) dΛ, for a split s on M_F;
- TapGood(A, p): the site of p lies in sites(A), and the score of p is below that of the row of A;
- SplitGood(A, s): A fits B_s; the score of lo_s is below the row score of A; the site of lo_s lies in sites(A), or sites(B_s) = sites(A), or for reals a < b < c, sites(A) = {(b, 0)}, sites(B_s) = {(b, 0), (a, 0)} and lo_s sits at (c, 0); and min(prof_(B_s), prof_(lo_s)) − prof_A is bounded above;
- AtMost(x, b), for a real sequence x and a real b: for every ε > 0, x_n ≤ b + ε for all large n.

**Definition.** An *engine* E over R at v gives an extended real E(c, t) for every finite nonempty α, configuration c on α and tape t on α, with the following laws; c and every other configuration named are good.
- *prod*: E(prod(c, d), t pulled along pr₁ + w pulled along pr₂) = f + g when E(c, t) = f and E(d, w) = g are real and used(t), used(w) are disjoint.
- *pull*: E(pull_e c, t pulled along e) = E(c, t) for a bijection e.
- *mono*: E(c, t) ≤ E(c + d, t).
- *mono_tap*: E(c, t) ≤ E(c, t + tap(z, p)).
- *mono_split*: E(c, t) ≤ E(c, t + split(r, z, s)) when r ∉ used(t) ∪ vars(z).
- *free*: E(c + record(x, f), t) = E(c, t) when c holds f at x.
- *convex*: E(e, u) ≤ (1 − x)·f + x·g for x ∈ [0, 1], Mix_x(c, d, e), Mix_x(t, w, u) and real E(c, t) = f, E(d, w) = g.
- *move*: E(c + record(y, f), t) ≤ E(c + record(x, f), t) + d·rangeLog f for Step(x, y, d).
- *copy*: for a frame F and finite s ⊆ r ⊆ M_F, s nonempty, with c holding f at site_F(q) for every q ∈ s, E(c + Σ_(q∈r) record(site_F(q), f), t) ≤ E(c, t) + (w(r) − w(s))·rangeLog f.
- *mask_zero*: E(c + mask(b, f, x, 0), t) = E(c + record(core x, f), t).
- *bit*: for z : α → {0, 1}, a band b, x ∈ ℝ and d > 0, E(c + record(core(x + d), z), t) ≤ E(c + mask(b, 1_z, x, d), t) + 2d·log((2a + b)/(a + b)), where 1_z is the reading with values 0 and 1.
- *sensor*: E(c + sensor m, t) = E(c, t + split(r, reading_v(m), (split(m))_n)) for s_m > 0 and r ∉ used(t).
- *free_sensor*: E(c + sensor m, t) = E(c, t) when s_m > 0 and some signal z has, for all large n, Has(t, n, z, minus(m)) and Has(t, n, reading_v(m) − z, plus(m)).
- *free_tap*: E(c, t + tap(z, p)) = E(c, t) when Free(c, t, n) holds at (z, p_n) for all large n.
- *tap*: for a frame F, books A_n and pairs p_n on M_F with TapGood(A_n, p_n) and HasBook(t, n, z, A_n carried by site_F) for all large n, and AtMost(tapBill(A_n, p_n), b): E(c, t + tap(z, (site_F p_n)_n)) ≤ E(c, t) + b.
- *split*: for r ∉ used(t) ∪ vars(z), a frame F, books A_n and splits s_n on M_F with SplitGood(A_n, s_n) and HasBook(t, n, z, A_n carried) for all large n, and AtMost(splitBill(A_n, s_n), 0): E(c, t + split(r, z, (s_n carried)_n)) = E(c, t).

**Definition.** *Chip agreement.* Let K be a number field. Costs C over (S, K) (1.3) and an embedding v : K → ℂ_p *agree* if for every infinite set R there are a set I (in the next universe), engines E_i over R at v (i ∈ I) and a mean on I (1.4) such that, for every finite nonempty α and valid c on α, i ↦ E_i(c, empty tape) is real-valued and bounded and its mean is C_fin((p, v))(c).

API.
- *Bills are finite under goodness.* Under TapGood(A, p) the integrand of tapBill is at most max(0, b_p − b_q) for a pair q of A at the site of p, and it vanishes on a ball about 0, where the profile of the row, of larger score than p, dominates that of p (the whole space when p and the row have one site). Λ gives finite mass to the complement of every ball about 0, by the half-space masses of PressureLawsAndTaggedPackets §1.2: in a space of dimension m ≥ 1 with an orthonormal basis e_1, …, e_m, the points at distance more than ρ > 0 from 0 lie in the 2m half-spaces {±⟨e_j, ·⟩ > ρ/√m}, of total mass 2m·√m/ρ. So tapBill(A, p) is a finite integral, and it is ≥ 0. Likewise under SplitGood(A, s), where near 0 the lower envelope tends to the score of lo_s, below the row score of A.
- *AtMost.* AtMost(x, b) holds exactly when lim sup x_n ≤ b; for a sequence of nonnegative bills it forces b ≥ 0.
- *Tapes.* used(t + t′) = used(t) ∪ used(t′). Pulling a tape t back along g : β → α gives a tape whose used set is contained in used(t) (Mathlib `MvPolynomial.vars_map`), with equality when g is surjective, as for a bijection and for the projections of a product of nonempty sets, the maps of the laws pull and prod: then composing with g is injective on coefficients, so no variable is lost (Mathlib `MvPolynomial.vars_map_of_injective`), and a split keeps its row name in either case. Has(t, n, z, p) gives Has(t + t′, n, z, p), and Free(c, t, n) contains Has(t, n, ·, ·).

*Needs:* §§1.1, 1.2, 1.3 and 1.4; PressureLawsAndTaggedPackets §§1.1 and 1.2; ArithmeticTensorProductFormula §1.1; ArithmeticTensorProductFormulaPartII §6.1; Mathlib `MvPolynomial`, `MvPolynomial.vars_map`, `MvPolynomial.vars_map_of_injective`, `EReal`.

Locators: OAI26lib CH/Book.lean (Pair, Fits, Pair.map, profile, Book, pairs, sites, Book.Fits, Book.map), CH/Syntax.lean (Split, Signal, ofFun, variableAt, vars, Extra, Extras, used, Has, HasBook, Mix, minus, plus, sensorSplit, reading), CH/Engine.lean (tapBill, splitBill, TapGood, SplitGood, AtMost, Free, Engine), CH/Interface.lean (Agree).

*Status:* definitions; the API T1. Engines are built in 3.10, and chip agreement for the instance is 3.11.

**Checks.**

- *A tap bill.* Take a frame on the zero space, so that M_F = ℝ and Λ has density 1/k² on each half-line (Λ({k > c}) = 1/c, PressureLawsAndTaggedPackets §1.2). Let A have the row (0, 1) and the other pair (1, 0), and p = (1, 1/2); TapGood holds. The integrand is (k − 1/2)⁺ on k ≤ 1 and 1/2 on k > 1, so tapBill(A, p) = (log 2 − 1/2) + 1/2 = log 2 ≈ 0.693147. If p had the score 0 of the pair of A at its site, the bill would be 0.
- *The sensor convention* (Conventions). For the band (1, 2), centre 0 and size 1, the split of the sensor has book {(core(−1), 2)} and lo = (core(1), −1).
- *Trivial engines and chip agreement.* The constant +∞ satisfies every law of an engine: the laws with a real hypothesis are vacuous, and ∞ + x = ∞. So does the constant 0: Step gives d ≥ 0, rangeLog f ≥ 0 since α is nonempty, the Gaussian width is monotone under inclusion, log((2a + b)/(a + b)) > 0, and AtMost of nonnegative bills forces b ≥ 0. Chip agreement excludes both as witnesses. It asks real values at the empty tape, and with zero engines it would make C_fin((p, v)) vanish on valid configurations, whereas pair (1.3) gives C_fin((p, v))(record(core 0, id) + record(core 1, id)) = log 2 on two labels.
- *AtMost.* For x_n = (−1)^n, AtMost(x, 1) holds and AtMost(x, 0) fails.
- *Pull-backs can lose variables.* Let α = {1, 2}, β = {1}, g(1) = 1, and z = c·X_r with c the indicator function of {2}. The tape with the one tap (z, p) has used = {r}. Its pull-back along g has the coefficient c∘g = 0, hence the signal 0 and used = ∅ ⊆ {r}, so used is not kept along a map that is not surjective.

### 1.13 Modular comparison and modular prices of a scene

This section, with 1.1, holds what the product formula of 2.9 assumes. Its definitions are stated here. Their calculus, their duality against prices and the theorems on modular prices are planned for ArithmeticTensorProductFormulaPartX (modular comparison of rational tensors, and modular prices of site sets and scenes), a later part of the ArithmeticTensorProductFormula family, which is to cite this section.

Let S be a set. A *tensor* on S is a layout L of a finite set X on S (ArithmeticTensorProductFormulaPartII §3.1) with a function t : X → ℚ; L^n is the n-th power of L, on X^n, and t^⊗n(x₁, …, x_n) = t(x₁)⋯t(x_n). The definitions are these.

(a) *Approximation.*
- A rational x has *height at most k* (k ∈ ℕ) if |x| ≤ 2^k and 2^k·x ∈ ℤ. Such an x is a dyadic rational, and this is its height of ArithmeticTensorPrices §3.1 (denominator and absolute value at most 2^k).
- For tensors (L, t) and (M, u) on S with index sets X and Y, a kernel f : X × Y → ℚ is *pure of height k* if f is the product over the sites s ∈ S (Mathlib `finprod`) of functions f_s, each seen at s by L × M and of height at most k at every argument.
- A *mixture of height k and rank r* is a sum of at most 2^r pure kernels of height k.
- A rational e is *b-close to 2^b·ℤ* if |e − 2^b·z| ≤ 2^(−b) for some integer z, that is, if e and 0 are b-close in the sense of ArithmeticTensorPrices §3.1, where for real numbers the Gaussian integer may be taken in ℤ.
- (L, t) is *(b, k, r)-approximated* by (M, u) if some mixture f of height k and rank r makes t(x) − Σ_y f(x, y)·u(y) b-close to 2^b·ℤ for every x.

(b) *Modular comparison.* (L, t) ⪯ (M, u) if for every integer c ≥ 1 there is k ≥ 0 such that, for all large n, (L^n, t^⊗n) is (cn, kn, ⌊n/c⌋)-approximated by (M^n, u^⊗n). One parameter c raises the precision and lowers the rate together.

This is the two-error comparison ⪯₂ of ArithmeticTensorPrices §4.1, extended in three ways: rational entries in place of dyadic ones, layouts on any set of sites in place of a finite set of at least two parties, and one parameter c in place of the pair ε, c. On a finite set J of at least two parties, a tensor with dyadic entries is a tensor on the dense layout of its index sets (the party a sees the a-th index), its n-th tensor power is the tensor on the n-th power of that layout, and a pure kernel of height k between dense layouts is a restriction by one matrix of height k per party, the factor at a being the matrix at a. On these tensors ⪯ is ⪯₂:
- given c ≥ 1 here, take ε = 1/(2c) and the precision c in ArithmeticTensorPrices §4.1, with k = max(⌈C⌉, 0) for its C, since 2^(n/(2c)) ≤ 2^⌊n/c⌋ for n ≥ c;
- given ε > 0 and c ≥ 1 there, take an integer c′ ≥ max(c, 1/ε) here, since a (c′n)-close pair is (cn)-close (ArithmeticTensorPrices §3.1) and 2^⌊n/c′⌋ ≤ 2^(εn).

(c) *Respecting prices.* For finite S, a price P on S at a width function W for the trivial absolute value of ℚ (ArithmeticTensorProductFormulaPartII §3.2) *respects modular comparison* if P(L, t) ≤ P(M, u) whenever (L, t) ⪯ (M, u). This is the analogue, for the prices of ArithmeticTensorProductFormulaPartII §3.2, of the modular prices of ArithmeticTensorPrices §4.2, prices on a finite set of parties that are monotone along ⪯₂ between nonzero tensors with entries in {0, 1}; here monotonicity is asked along ⪯ between all tensors with rational entries.

(d) *Modular tables.* For finite S, a function d on S × S is a *modular table* if d(x, y) = W({x, y}) for a width function W and a price at W that respects modular comparison.

(e) *Modular prices of a scene.* A scene S has *modular prices* if every finite set s of sites carries a modular table d with d(x, y) = r for all x, y ∈ s and every r with Step(x, y, r) (1.1).

API.
- A modular table is a pseudometric: it is the pair distance of a price (ArithmeticTensorProductFormulaPartII §4.1(a)). In particular d(x, x) = 0, as Step(x, x, 0) asks.

*Needs:* §1.1; ArithmeticTensorPrices §§3.1 and 4.1; ArithmeticTensorProductFormulaPartII §§3.1, 3.2 and 4.1; Mathlib `finprod`.

Locators: OAI26lib Modular/Comparison.lean (Small, Pure, Mixture, Error, applyK, Approx, Comparison), MNP.lean (Respects, Distances), Scene/Prices.lean (ModularPrices).

*Status:* definitions; the API T1.

**Checks.**

- *Reflexivity.* (L, t) ⪯ (L, t): the kernel Π_s [x ~_s y], equal to 1 when x and y have the same data at every site and 0 otherwise, is pure of height 0 and a mixture of rank 0, and it reproduces t^⊗n exactly at every power. On dyadic tensors this is the Check *Degenerate* of ArithmeticTensorPrices §4.1, the identity restriction.
- *A non-example.* If some entry of t is 1, then (L, t) ⪯ (M, 0) fails: at c = 1 the entry 1 of t^⊗n would satisfy |1 − 2^n·z| ≤ 2^(−n) for an integer z, while |1 − 2^n·z| ≥ 1 for every integer z and n ≥ 1.
- *Steps must determine distances.* If Step(x, y, r) and Step(x, y, r′) with r ≠ r′, then S has no modular prices, since the table on {x, y} has one value d(x, y). The scene of linear functionals of 1.1 is such a scene. The tables for different finite sets need not agree, and nothing is asked of widths of more than two sites, of homogeneity or of shifts.

### Examples

The Euclidean scene, with Step the Euclidean distance on ℝ³ and Mix the affine combination; configurations of records with the relation "equal labels", on which all flavours of a cost system agree; point masses and invariant means on ℕ; the constant engines 0 and +∞, which satisfy every law of an engine but witness no chip agreement.

### Dependencies

1.1 needs PressureLawsAndTaggedPackets §1.1. 1.2 needs 1.1. 1.3 needs 1.1, 1.2, PressureLawsAndTaggedPackets §2.5 and ArithmeticTensorProductFormula §1.1. 1.4 needs ArithmeticTensorPricesPartII §4.1 for (a) and for the second route of (b) and (c), and AmenableGroups §§9.2 and 9.7 for the first route of (b) and (c). 1.5 needs 1.1–1.4, PressureLawsAndTaggedPackets §§1.1 and 1.2, ArithmeticTensorProductFormula §1.1 and ArithmeticTensorProductFormulaPartII §6.1. 1.13 needs 1.1, ArithmeticTensorPrices §§3.1 and 4.1 and ArithmeticTensorProductFormulaPartII §§3.1, 3.2 and 4.1.

## Layer 2: the product formula

This layer defines states and representatives of crude prices, menus of priced rounds and formulas, proves the decomposition of characters of the integers over places, and states the theorem that a scene with modular prices carries a formula over every number field.

### 2.6 States, representatives and modes

Let S be a scene, L a field with an absolute value v (Mathlib `AbsoluteValue`), a flag (on or off) and k ∈ ℝ. The definitions are these.
- *States.* A state is a positive integer t together with a crude price of charge k/t for v with that flag on the set of sites of S (ArithmeticTensorProductFormulaPartII §3.3); its distance is the pair distance d(x, y) of that crude price.
- *Good filters.* A filter of states is good if t → ∞; d(x, y) → r for every Step(x, y, r); with the flag on, for every R, eventually d(core x, core y) = |x − y| for all x, y ∈ [−R, R]; and (d(core x, core y) − |x − y|)·log t → 0 for all reals x, y.
- *Representatives.* A representative is a good ultrafilter of states. Cold(S) is the set of representatives for the trivial absolute value of ℂ, the flag on and k = 0; Hot(S, p, k) those for the absolute value of ℂ_p with the flag on; Warm(S, k) those for the usual absolute value of ℂ with the flag off.
- *Modes.* A ring map σ from a field K is in mode (v, flag, k) when σ : K → ℂ, v is trivial, the flag on and k = 0 (*cold*); or σ : K → ℂ, v is the usual absolute value, the flag off and k > 0 (*arch*); or σ : K → ℂ_p, v is that of ℂ_p, the flag on and k > 0 (*finite*).

API.
- *Binding.* For an ultrafilter u on a set J and representatives P_j (j ∈ J) at one (v, flag, k), the ultrafilter of the sets of states that, for u-most j, belong to P_j is a representative: each condition of goodness holds eventually along each P_j.
- *Zoom.* If σ is in mode (v, flag, k), it is in mode (v, flag, k/r) for every r > 0. For r > 0, pulling the crude price of a state back along x ↦ r·x and dividing it by r gives a crude price of charge k/(rt) with distance d(r·x, r·y)/r; this zoom of states, applied to the members of a representative at (v, flag, k), gives a representative at (v, flag, k/r), since r·site_a(p) = site_a(r·p) turns steps into steps (1.1(i)) and r·core(x) = core(rx).

*Needs:* §1.1; ArithmeticTensorProductFormulaPartII §3.3; Mathlib `Ultrafilter`, `AbsoluteValue`, `PadicComplex`.

Locators: OAI26lib PF/Rep.lean (State, Good, Rep, Cold, Hot, Warm, Rep.bind, Rep.bind_eventually, State.zoom, Rep.zoom), PF/Menu.lean (Mode, Mode.zoom).

*Status:* definitions; the API T1.

**Checks.**

- *Charges.* At the cold mode every state has charge 0; at Hot(S, p, 1) the state with t = 2 has charge 1/2.
- *No representatives without determined steps.* If Step(x, y, r) and Step(x, y, r′) with r ≠ r′, no proper filter of states is good, since d(x, y) cannot tend to both. Then Cold(S), every Hot(S, p, k) and every Warm(S, k) are empty, they carry no mean (1.4), and S has no formula (2.7).
- *The flag on the core line.* With the flag on, goodness asks the exact distance |x − y| eventually on every bounded interval of the core line; with the flag off it asks only (d(core x, core y) − |x − y|)·log t → 0.

### 2.7 Menus and formulas

Let K be a field and S a scene. The definitions are these.
- *Rounds.* A round on a finite set D of legs is a finite set X with a layout on D (ArithmeticTensorProductFormulaPartII §3.1) and a nonzero T : X → K whose entries are integral over ℤ. Its cost at σ : K → L, sites x : D → ℝ × Y and a state i is the real value (−∞ read as 0) of the price of i on (the layout carried by x, σ∘T).
- *Cards.* A card consists of finite legs D, rounds R_t (t ∈ ℕ), sites x of the legs, a rate > 0, scores sc(t) and a bill ≥ 0, such that:
  - for all large t, |σ(R_t(e))| ≤ exp(t·bill/rate) for every σ ∈ Arch K and every entry e;
  - some C has log#X_t ≤ C·log t for all large t;
  - for every leg d whose site is not on the core line, the logarithm of the number of classes of X_t seen at d is bounded for all large t;
  - for every σ in a mode and every representative P at that mode, the *play* sc(t_i) + rate·cost_σ(R_(t_i), x, i) of the card at i is bounded above for P-most i.
- *Menus.* A menu m is finitely many cards and a real floor. play_σ(m, i) is the largest of the floor and the plays of its cards, and eval_σ(m, P) is the limit of play_σ(m, ·) along P.
- *Paying and scaling.* pay_r m adds r·bill to the scores of every card, for r real. scale_r m, for r > 0, multiplies the sites by r and divides rates and bills by r. Both are menus: the bound on plays moves by r·bill, and for scale_r it is read at the zoomed mode (2.6, API).
- *Formulas.* Let K be a number field. A formula for (S, K) is σ₀ ∈ Arch K, a mean on Cold(S), for each finite place v a mean on Hot(S, p_v, 1), and for each σ ∈ Arch K a mean on Warm(S, 1) (1.4), such that, writing c(m), f(m, v) and a(m, σ) for the means of P ↦ eval_σ₀(m, P), eval_(ι_v)(m, P) and eval_σ(m, P), every menu m has:
  - f(m, v) ≤ c(m);
  - a(m, σ) ≤ c(pay_1 m);
  - Σ_(v∈s) (c(m) − f(m, v)) ≤ Σ_(σ∈Arch K) (a(m, σ) − c(m)) for every finite set s of finite places;
  - c(scale_r m) = c(m) for r > 0.

**Statement.** For σ in a mode and P a representative at it, play_σ(m, ·) tends to eval_σ(m, P) along P, and P ↦ eval_σ(m, P) is bounded.

Route.
- Eventually along P the play lies between the floor and the largest of the upper bounds of the cards, so it converges along the ultrafilter P in that compact interval.
- An ultrafilter on representatives binds to a representative (2.6, API), and eval at the bound representative is the limit of the evals along the ultrafilter. So every ultrafilter on the set of evals converges in it: that set is compact, hence bounded.

*Needs:* §§1.4 and 2.6; ArithmeticTensorProductFormulaPartII §§3.1 and 3.3; Mathlib `Filter.limUnder`.

Locators: OAI26lib PF/Menu.lean (Round, Round.cost, Card, Card.play, Menu, play, eval, tendsto, bounded, Card.pay, Menu.pay, Card.scale, Menu.scale, Means, Formula), PF/Rep.lean (Rep.tendsto_bind, Rep.range_compact); proved in the collection's Lean development.

*Status:* definitions; the Statement T1.

So the means in the laws of a formula are taken of bounded functions, and the monotonicity of means applies to them.

**Checks.**

- *The empty menu.* A menu without cards has play equal to its floor at every state and mode, so c, f and a are all the floor, and the four laws hold with equality whatever the means. The content of a formula is in its cards.
- *A constant round.* For the round on the one-point layout with entry 1, the price at every state is 0, by the product law (2) that crude prices satisfy (ArithmeticTensorProductFormulaPartII §3.3), since the one-point layout with entry 1 is its own square, so a card of such rounds, with scores sc(t) bounded above for large t, has play sc(t_i) at every state and mode, and the menu of that card alone with floor φ has eval the limit of max(φ, sc(t_i)) along P.
- *Paying.* pay_1 raises the play of each card by its bill, so a card of bill 0 is unchanged; the law a(m, σ) ≤ c(pay_1 m) compares the archimedean side of m with the cold side of the menu whose cards have paid their bills.

### 2.8 Characters of the integers over places

Let K be a number field. The definitions are these.
- For a place w, L_w is ℂ (w = σ ∈ Arch K) or ℂ_p (w = (p, ι)) with its absolute value, and |x|_w = |w(x)| for x ∈ K.
- For a finite set s of finite places, spots(s) is Arch K together with s.
- A homomorphism χ : L → ℝ/ℤ is *admitted at* β ∈ ℝ for an absolute value |·| on L if ‖χ(z)‖ ≤ e^β·|z| for every z. In Suggested.lean this is `AdmittedAt`, for an additive map from a seminormed group (ℂ, or ℂ_p with its norm) to `UnitAddCircle`.
- gap(K) = 16^(2n_K), 16 to the real dimension of ℂ^(Arch K).

**Statement.** Let K be a number field, s a finite set of finite places, β a real function on places and χ : O_K → ℝ/ℤ additive.

(a) If Σ_(w∈spots(s)) β(w) ≥ #spots(s)·log gap(K), there are additive ψ_w : L_w → ℝ/ℤ, with ψ_w admitted at β(w) for every w ∈ spots(s), such that Σ_(w∈spots(s)) ψ_w(w(x)) = χ(x) for every x ∈ O_K (`exists_decomposition_of_gap_budget`).

(b) The same conclusion holds if Σ_(w∈spots(s)) β(w) ≥ 2n_K·log n_K. Since #spots(s) ≥ n_K and n_K·log 16 ≥ log n_K, the budget of (a) is at least 2n_K²·log 16 ≥ 2n_K·log n_K, so (a) follows from (b) (`exists_decomposition_of_budget`).

In Suggested.lean, β is given by its values at the members of Arch K and at the finite places, s is a finite set of `PadicEmbedding`s of K, and the ψ_w are given at every place, those outside spots(s) entering neither a sum nor a bound. The places of s must be distinct: a family that lists one finite place twice, with budget B at each copy, counts 2B in the sum while the sum of the two characters there is only admitted at B + log 2, and the conclusion then fails (Checks).

Route of (a) (T1).
1. For nonzero x ∈ O_K, Σ_(w∈spots(s)) log|x|_w ≥ 0. By Mathlib `Algebra.norm_eq_prod_embeddings`, Σ_(σ∈Arch K) log|σ(x)| = log|N(x)|, and for each p, Σ_ι log|ι(x)|_p = log|N(x)|_p, ι over the embeddings K → ℂ_p. The product formula for N(x) ∈ ℚ^× (Mathlib `NumberField.prod_abs_eq_one` at ℚ) makes the sum over all places 0, and every finite place has log|x|_w ≤ 0, x being integral.
2. Let F : O_K → ℂ^(Arch K), F(x)_σ = e^(β(σ))·σ(x), with the sup norm, and G : O_K → Π_(v∈s) ℂ_p/B_v, with B_v the open ball of radius e^(−β(v)), a subgroup since |·|_p is ultrametric. If G(x) = 0 and ‖F(x)‖ < gap(K), then x = 0. Otherwise log|x|_w + β(w) < log gap(K) at every w ∈ spots(s) (at v ∈ s, |x|_v < e^(−β(v)) and gap(K) ≥ 1), and the sum over spots(s) contradicts step 1 and the budget.
3. *Transference.* F is injective, and by step 2 the nonzero elements of Γ = F(ker G) have sup norm ≥ gap(K). So Γ is a discrete subgroup of E = ℂ^(Arch K), hence a full lattice in its real span V, with a ℤ-basis that is a basis of V (LocallyCompactAbelianGroups §0.5), and χ = χ̄∘F on ker G for a character χ̄ of Γ.
   - On E take the real inner product ⟨x, y⟩ = Re Σ_σ x_σ·conj(y_σ) and its norm |y|, so that ‖y‖ ≤ |y| ≤ √n_K·‖y‖ for the sup norm ‖·‖. Let r = dim V ≤ 2n_K. If r = 0 put u = 0.
   - Otherwise choose ℓ₀ ∈ V with ⟨ℓ₀, γ⟩ ≡ χ̄(γ) modulo ℤ on a ℤ-basis of Γ. The ℓ ∈ V with ⟨ℓ, ·⟩ ≡ χ̄ modulo ℤ on Γ form the coset ℓ₀ + Γ* of the dual lattice Γ* of Γ in V.
   - For c = gap(K)/(2√r) the lattice c⁻¹Γ has first minimum ≥ 2√r > √r and dual cΓ*, so by GeometryOfNumbersAndQuadraticArithmetic §4.4.12 the translate cℓ₀ + cΓ* meets the closed ball of radius √r: some ℓ ∈ ℓ₀ + Γ* has |ℓ| ≤ 2r/gap(K).
   - Put u(y) = ⟨ℓ, y⟩ modulo ℤ for y ∈ E. Then u is additive, u∘F = χ on ker G, and ‖u(y)‖ ≤ |ℓ|·|y| ≤ (2r·√n_K/gap(K))·‖y‖ ≤ ‖y‖, since 4·n_K^(3/2) ≤ 16^(2n_K).
   - The library does not use transference. By an induction of its own on the dimension it proves that, for a real normed space E′ of dimension ≤ m and additive f : A → E′, χ : A → ℝ/ℤ on an abelian group A such that every a with ‖f(a)‖ < 16^m has f(a) = 0 and χ(a) = 0, some additive ψ on E′ has ψ∘f = χ and ‖ψ(y)‖ ≤ ‖y‖ (Characters.lean, detect_one and extend_spaced). It applies this with the sup norm and m = 2n_K; the constant of gap(K) is the one of that induction.
4. χ − u∘F vanishes on ker G, so it factors through G. Characters extend from subgroups of discrete abelian groups (LocallyCompactAbelianGroups §1.4, in its elementary case; Mathlib `Module.Baer.of_divisible`), so some additive u′ on Π ℂ_p/B_v has u′∘G = χ − u∘F.
5. Put ψ_σ(z) = u(e^(β(σ))·z placed at σ), admitted at β(σ) by the bound on u; ψ_v = u′ on the v-th factor after ℂ_p → ℂ_p/B_v, admitted at β(v), since it vanishes where |z| < e^(−β(v)) and elsewhere ‖ψ_v(z)‖ ≤ 1/2 < e^(β(v))·|z|; and ψ_w = 0 at the other places. Then Σ_w ψ_w(w(x)) = u(F(x)) + u′(G(x)) = χ(x).

Route of (b) (T1), the covering by adelic balls of ArithmeticTensorPrices §2.5 in place of steps 1–3: closed balls of radii 2^(ρ_v) in the completions K_v, with 2^(ρ_v) a value of |·|_v at finite v and the ball the ring of integers at almost all v, have a common point in K if Σ_v n_v·ρ_v ≥ log₂(n_K·|d_K|^(1/n_K)), where n_v = [K_v : ℚ_p]/n_K for v over the place p of ℚ.
- *The kernel.* A finite place v = (p, ι) lies over the prime 𝔭 of O_K made of the integers x with |ι(x)| < 1, and |ι(x)|^(e_𝔭f_𝔭) is the value at x of the finite place of 𝔭, so that |ι(x)| = p^(−v_𝔭(x)/e_𝔭) (Tau Ceti `RingHom.padicPrime`, `RingHom.mem_padicPrime_iff`, `RingHom.norm_pow_localDegree`; Mathlib `NumberField.FinitePlace.mk`). So 𝔟 = ker G is the ideal Π 𝔭^(k_𝔭) of O_K, where k_𝔭 is the least integer ≥ 0 that exceeds e_𝔭·β(v)/log p for every v ∈ s over 𝔭 (e_𝔭 and f_𝔭 the ramification index and the residue degree; k_𝔭 = 0 when s has no place over 𝔭). At most e_𝔭·f_𝔭 embeddings K → ℂ_p lie over 𝔭, by the norm identity of step 1 of the route of (a) at an element of valuation 1 at 𝔭 and 0 at the other primes over p: some x ∈ O_K has v_𝔭(x) = 1 and v_𝔮(x) = 0 at every other prime 𝔮 over p (Mathlib `IsDedekindDomain.exists_forall_sub_mem_ideal`); |N(x)| is the absolute norm of x·O_K, whose p-part is p^(f_𝔭) (Mathlib `Ideal.absNorm_span_singleton`, `Ideal.natAbs_pow_inertiaDeg`), so the product of the |ι(x)| over the embeddings ι : K → ℂ_p is |N(x)|_p = p^(−f_𝔭), while |ι(x)| is p^(−1/e_𝔭) at each of the m embeddings over 𝔭 and 1 at the others; hence p^(−m/e_𝔭) = p^(−f_𝔭) and m = e_𝔭·f_𝔭. So log N(𝔟) ≥ Σ_(v∈s) β(v).
- *The character on 𝔟.* χ on 𝔟 is x ↦ Tr(a·x) modulo ℤ for some a ∈ K ⊗ ℝ, with coordinates a_σ (σ ∈ Arch K), since the trace form is nondegenerate; and Tr(c·) is integral on 𝔟 exactly for c in 𝔟⁻¹𝔡⁻¹, 𝔡 the different (Mathlib `FractionalIdeal.dual`).
- *The balls.* For an infinite place w let β*(w) be the larger of β at its embeddings and R_w = e^(β*(w))/n_K. Take the balls of radius R_w about the coordinates of a at the infinite places, and the completions of 𝔟⁻¹𝔡⁻¹ at the finite ones, whose normalised radii multiply to N(𝔟)·|d_K|. In normalised radii the hypothesis of ArithmeticTensorPrices §2.5 reads n_K^(n_K)·|d_K| ≤ N(𝔟)·|d_K|·Π_w R_w^(m_w), with m_w = 1 at real and 2 at complex w; that is, log N(𝔟) + Σ_w m_w·β*(w) ≥ 2n_K·log n_K. Since Σ_w m_w·β*(w) ≥ Σ_σ β(σ), it holds under the budget of (b).
- *The linear form.* So some y ∈ 𝔟⁻¹𝔡⁻¹ lies within R_w of a at every infinite place, and c = a − y has |c_σ| ≤ R_w for every w and every σ at w, and Tr(c·x) ≡ χ(x) for x ∈ 𝔟. Put ℓ_σ = e^(−β(σ))·c_σ at real σ; at a complex pair, ℓ_σ = 2e^(−β(σ))·conj(c_σ) at an embedding σ of largest budget and ℓ = 0 at its conjugate. Then u(y) = Re Σ_σ ℓ_σ·conj(y_σ) modulo ℤ has u(F(x)) = Tr(c·x) ≡ χ(x) for x ∈ 𝔟, and ‖u(y)‖ ≤ Σ_σ |ℓ_σ|·‖y‖ ≤ ((r₁ + 2r₂)/n_K)·‖y‖ = ‖y‖.
- Then steps 4 and 5.

The form of this section (a budget at each embedding into ℂ and into ℂ_p, characters of ℂ and of ℂ_p) and the threshold #spots(s)·log gap(K) of (a) are the library's. The covering asks 2n_K·log n_K. Steps 1–3 follow the library, with the transference of GeometryOfNumbersAndQuadraticArithmetic §§4.4.12 and 4.4.14 (constant n) where the library has an induction of its own (constant 16^n), and step 4 is the extension of characters.

*Needs:* GeometryOfNumbersAndQuadraticArithmetic §4.4.12; ArithmeticTensorPrices §2.5; LocallyCompactAbelianGroups §§0.5 and 1.4; Mathlib `Algebra.norm_eq_prod_embeddings`, `NumberField.prod_abs_eq_one`, `Module.Baer.of_divisible`, `FractionalIdeal.dual`, `NumberField.FinitePlace.mk`, `IsDedekindDomain.exists_forall_sub_mem_ideal`, `Ideal.absNorm_span_singleton`, `Ideal.natAbs_pow_inertiaDeg`, `UnitAddCircle`; Tau Ceti `RingHom.padicPrime`, `RingHom.mem_padicPrime_iff`, `RingHom.norm_pow_localDegree`.

Locators: OAI26lib PF/Characters.lean (extend_character, detect_one, extend_spaced, ball, localMap, local_admits, spots, spots_log_nonneg, gap, decompose), PF/Query.lean (Admits), Place/Product.lean (finsum_log, the product formula); (a) is proved in the collection's Lean development; (b) is not in it and rests on its route above.

*Status:* (a) T1; (b) T1.

**Checks.**

- *Degenerate cases.* For s empty the budget of (a) reads Σ_σ β(σ) ≥ n_K·log gap(K), and every ψ_w is archimedean. At x = 0 both sides vanish.
- *The rationals.* gap(ℚ) = 16² = 256. For K = ℚ, s = ∅ and χ(x) = x/2 modulo ℤ, every decomposition has ‖ψ(1)‖ = 1/2, so it needs e^β ≥ 1/2. The budget β ≥ 0 of (b) suffices, with ψ(z) = Re(z)/2 modulo ℤ; at β = −1 no decomposition exists (e^(−1) ≈ 0.367879 < 1/2), so some budget is needed. (a) asks β ≥ log 256 ≈ 5.545177.
- *The Gaussian field.* For K = ℚ(i), s = ∅ and equal budgets β at the two embeddings, (b) asks 2β ≥ 4·log 2, that is β ≥ 2·log 2 ≈ 1.386294, and then R_w = e^β/2 ≥ 2 exceeds √2/4 ≈ 0.353553, the covering radius of the codifferent (1/2)·ℤ[i]. gap(ℚ(i)) = 16⁴ = 65536.
- *The places are distinct.* For K = ℚ, list the 3-adic place twice, with budget 4 at each copy, and give the embedding the budget −8: the total 0 meets the threshold 2·1·log 1 = 0 of (b). No decomposition of χ(x) = x/2 modulo ℤ exists. The sum ψ of the two 3-adic characters has ‖ψ(z)‖ ≤ 2e⁴·|z|_3 ≤ 2e⁴·3^(−6) ≈ 0.1498 < 1/4 on the subgroup |z|_3 ≤ 3^(−6), so it vanishes there, a nonzero subgroup of ℝ/ℤ having a member at distance at least 1/4 from 0. Then the archimedean character takes 729 = 3⁶ to 729/2 ≡ 1/2, while it is admitted at −8: ‖ψ_∞(729)‖ ≤ e^(−8)·729 ≈ 0.2446. With the place listed once, at budget 8, (b) applies.

### 2.9 The product formula from modular prices

**Theorem.** Let S be a scene with modular prices (1.13: every finite set s of sites carries a modular table d on s with d(x, y) = r for all x, y ∈ s and every r with Step(x, y, r)), and K a number field. Then a formula for (S, K) exists (2.7). Inside the proof the library uses, for all prices at once, the proposition made of ArithmeticTensorProductFormulaPartII §§4.2(b), 4.6(c) and 4.4(d), with its own term.

Route (outline; the library's steps in order).
1. *Markets of character queries* (PF/Protocol.lean, Query.lean, Rules.lean, Digits.lean, Kernel.lean).
   - A market on visible names V with names S′ is a pattern (a tensor with entries 0 or 1, not all 0, on a layout of V) with a copy count, a cost m > 0 per copy and a precision penalty μ > 0, together with an ultrafilter on ℕ with rates ρ_n → 0 and an inclusion V → S′ with a left inverse (Protocol.lean, Query.lean).
   - A session is an absolute value with a flag, a charge 0 ≤ k ≤ μ and a test character (Query.lean).
   - The raw cost q(L, T) of a nonzero tensor is the infimum of the b such that, for every box test g, character χ admitted at β and precision τ, the reply a ↦ Σ_x g(a, x)·χ(T(x)) is within 2^(−τ) of 0, or is answered within 2^(−τ) by a modular mixture of n copies of the pattern with m·n ≤ b + μτ·log 2 + kβ (Protocol.lean, Query.lean).
   - Its rules: local isomorphisms; sums, at most the larger plus a fee; scalars, adding k·log v(z); tensor products; kernels with bounded columns (Rules.lean, Kernel.lean).
2. *Values and supporting prices* (PF/Goods.lean, Stock.lean, Rate.lean, Value.lean, Penalty.lean, Tangent.lean, Stable.lean, Prices.lean).
   - For a nonnegative real combination x of goods (nonzero tensors up to isomorphism, multiplied by tensor products), Q(x) is the infimum of the limits, along the market's ultrafilter, of ρ_n·q(a_n) over sequences of goods a_n of rate x (Value.lean).
   - An auction is a compact nonempty space A with a map f to nonnegative combinations of goods, continuous in each coordinate and supported in one finite set, and a continuous score, such that every mixture t·f(a) + (1 − t)·f(b), t ∈ [0, 1], is f(c) for some c with score(c) ≥ t·score(a) + (1 − t)·score(b).
   - For every auction some a ∈ A maximises Q∘f + score and also p∘f + score, for a linear functional p on combinations of goods that is *stable*: p(x) + g ≤ max(p(y), p(z)) whenever, for every combination b ≥ 0 and every r > 0, some t ∈ [0, 1] has Q(b + r·x) + r·g ≤ Q(b + r·(t·y + (1 − t)·z)) (Tangent.lean). A stable functional is a crude price of the session (Stable.lean, Prices.lean).
   - For a differentiable Q this is the first-order condition at a maximum, with p the derivative. Neither convexity nor differentiability of Q is shown, so the subgradients of convex functions (ConvexAnalysisAndDuality §3.2) do not give it. The library takes p as a limit, along an ultrafilter on pairs (finite set of goods, n), of the gradients of quadratic penalties at maximisers of penalised problems on a compact product (Penalty.lean, Tangent.lean).
   - Hence Q(x) ≤ Q(y) + c for x, y ≥ 0 whenever every crude price p of the session has p(x) ≤ p(y) + c (Prices.lean).
3. *Places* (PF/Cold.lean, Characters.lean, Compare.lean). By 2.8 the cold raw cost of an integral tensor, counted once per member of spots(s), is at most the sum over w ∈ spots(s) of its raw costs at w, at a charge k > 0, each plus a fee and k·log gap(K) (Compare.lean). So Σ_(spots(s)) Q_cold ≤ Σ_w Q_w, and Q_w ≤ Q_cold + k·(height + tax·size).
4. *Charts* (PF/Pattern.lean, Calibration.lean, Chart.lean).
   - A modular table of positive sum on a finite set gives a market whose cold value on nets of cables is at most the table's weighted sum plus δ for weights in [0, 2], and at least the table's sum minus δ at weights 1 (Calibration.lean; through Cold.lean, where a pattern not modularly comparable with another is detected by a market).
   - A chart is a finite set V of sites containing core(±R) and core(x) for x in a finite set H of reals, a table exact on steps, and a market calibrated to it within ε/100. One exists for all s, H, r and δ, and an atlas is an ultrafilter on charts that eventually contains every site and every real, with R → ∞ and εR → 0 (Chart.lean).
5. *Games* (PF/Game.lean, Reservoir.lean). Two-player games on simplices of goods have winners, differences of pots and the product of pots over places (Game.lean). The reservoir game of a chart forces a price that wins it to be sound, near the table on V, near |x − y| on the core, and at the right distances from core(±R), by a co-area cut on a segment (Reservoir.lean).
6. *Books* (PF/Listings.lean, Books.lean, Cool.lean, Relocate.lean, Fit.lean, BooksLimit.lean).
   - The book of a listing of menus at a chart is the scaled pot of the reservoir against the listing's game, with the product and upper bounds over places, and differences bounded by plays at a local price (Books.lean).
   - As the charge tends to 0, local prices become prices for the trivial absolute value (Cool.lean). Sound prices on a chart move to prices on the sites of S (Relocate.lean) by the CN inequality and insertion (ArithmeticTensorProductFormulaPartII §§4.6(c) and 4.4(d)). Along the atlas the marks give a representative (Fit.lean).
   - The value V of a bag (a finite multiset of menus) is the limit of books along the atlas, with differences bounded by profiles, the warm value at most the cold value after paying, and Σ_(spots(s)) V_cold ≤ Σ_w V_w (BooksLimit.lean).
7. *Dilations* (PF/Dilation.lean, Ray.lean, Germ.lean). Scaling a menu by a factor in (0, 1] does not raise its eval at a cold representative (Ray.lean). The germ of a bag is the infimum of the cold V over its dilations (Germ.lean). Differences of germs are bounded by differences of cold profiles, germs are invariant under dilation of a summand, and the warm comparison passes to germs (Germ.lean).
8. *Separation* (PF/Separate.lean).
   - By 1.4(b), an invariant mean on the commutative monoid of bags averages the increments x ↦ germ(x + y) − germ(x) into an additive H on bags, invariant under dilations, with H(x) − H(y) ≤ b whenever every cold profile difference is ≤ b, and with the comparison over places.
   - 1.4(a), applied on the cold representatives to the tests profile(x) − profile(y) − (H(x) − H(y)), and on families of representatives indexed by places to the tests of the comparison, gives a cold mean with mean H and a mean on families whose images at each place are the warm and hot means. The four laws of 2.7 follow.

*Needs:* §§1.4, 1.13, 2.6, 2.7 and 2.8; ArithmeticTensorProductFormulaPartII §§3.1–3.5, 4.1–4.6 and 5.1–5.4; Mathlib `Ultrafilter`.

Locators: OAI26lib PF.lean (exists_formula) and the files of PF named in the route; proved in the collection's Lean development.

*Status:* T2.

The library's EllipticRank/Apex/Bank/FromScene.lean (from_scene) composes this theorem and 3.11 with arenas built from chip agreement, which are planned for PressureLawsAndTaggedPacketsPartIII.

**Checks.**

- *The hypothesis is needed.* A scene in which some Step(x, y, r) and Step(x, y, r′) have r ≠ r′, as in the scene of linear functionals of 1.1, has no representatives (2.6, Checks), hence no mean on Cold(S) and no formula; such a scene has no modular prices (1.13, Checks).

### Examples

Rounds of the constant tensor 1, whose cost is 0; the empty menu, on which every family of means satisfies the four laws; the decomposition of the character x ↦ x/2 of ℤ by ψ(z) = Re(z)/2.

### Dependencies

2.6 needs 1.1 and ArithmeticTensorProductFormulaPartII §3.3. 2.7 needs 1.4, 2.6 and ArithmeticTensorProductFormulaPartII §§3.1 and 3.3. 2.8 needs GeometryOfNumbersAndQuadraticArithmetic §4.4.12, ArithmeticTensorPrices §2.5 and LocallyCompactAbelianGroups §§0.5 and 1.4. 2.9 needs 1.4, 1.13, 2.6, 2.7, 2.8 and ArithmeticTensorProductFormulaPartII §§3.1–3.5, 4.1–4.6 and 5.1–5.4.

## Layer 3: costs from a formula and chip agreement

This layer defines tolls of inner data on the device calculus of ArithmeticTensorProductFormulaPartII, gives an engine to every representative of each inner datum fin(v) of charge 1, builds costs from a formula with chip agreement at every embedding into ℂ_p, and compares the whole with the manuscript.

### 3.10 Inner tolls and chip agreement

Let S be a scene and K a field. The definitions are these.
- *Inner data.* An inner datum d is a ring map σ : K → L, an absolute value on L and a charge k, with σ in a mode with the flag on (2.6: cold, or finite with any k > 0). Its states and representatives are those of 2.6 for this absolute value, the flag on and k. The named data are cold(σ) for σ ∈ Arch K (the trivial absolute value of ℂ, k = 0) and fin(v) for v : K → ℂ_p (the absolute value of ℂ_p, k = 1). The inner data of charge 1 whose absolute value is the norm of L are exactly the data fin(v).
- *The price of a state.* At a state i, with distance d_i, the crude price is a price P_i at the nonarchimedean absolute value w_i with w_i(c) = |c|^(k/t_i) for c ≠ 0 and w_i(0) = 0 (ArithmeticTensorProductFormulaPartII §3.5(v)).
- *Assets.* For a commutative L-algebra A, an asset at i is a device on the sites of S with values in A (ArithmeticTensorProductFormulaPartII §6.1), taken up to the equivalence ≡ for P_i and ordered by ≤ (ArithmeticTensorProductFormulaPartII §6.2). The sum of two assets is the class of the product of the devices, and coin(c), for c real, is the class of pure(1) + c.
- *Ledgers.* A ledger at i on α is an asset with A = L^α, the L-algebra of functions α → L. The cost of a ledger is the price, in [−∞, ∞], of the L-valued device obtained by composing the values with f ↦ Σ_a f(a).
- *Stamps.* For finite α, the stamp of g : α → X at a site s is the device with one word for each value x of g, all seen at s, of score 0, with value the indicator function of g⁻¹(x).
- *Front and rear.* For a sensor z with band (a, b), front_z = (core(plus_z), −s_z·a/t_i) and rear_z = (core(minus_z), s_z·b/t_i).
- *Raw ledgers.* The raw ledger of a configuration x at i is the sum, with multiplicity, of: the stamp, at the site of each record of x, of the map from α to the classes of its relation; and, for each sensor z of x, of row(rear_z, tap(front_z, σ∘f_z + X)), which is mask(rear_z, ∅, {front_z}, σ∘f_z) of ArithmeticTensorProductFormulaPartII §6.1 up to ≡, plus coin(−hc(d_i(core(plus_z), core(minus_z)), s_z·(a + b)/t_i)), hc the one-wire value of ArithmeticTensorProductFormulaPartII §6.2.
- *Spots and tolls.* spot_x(i) is the cost of the raw ledger of x at i, with ±∞ read as 0. For a mean m on the representatives of d, toll_m(x) is the m-mean of r ↦ lim_r spot_x.

API.
- *Ledgers are well defined.* The cost of a ledger is the bill of the reader that sums over α, so it depends only on the class of the device; the sum of assets is well defined, products being monotone for ≤ (ArithmeticTensorProductFormulaPartII §6.3(a)); coin(0) is the unit of the sum.
- *Spots.* For valid x the cost of the raw ledger of x is real and ≥ 0, spot_x converges along every representative r of d, and these limits are bounded in r (AE/Hub.lean). So toll_m(x) is defined for valid x.

**Statement.**

(a) Let K be any field, p a prime, v : K → ℂ_p a ring map, r a representative in Hot(S, p, 1), the representatives of fin(v), and R a set. There is an engine E_r over R at v (1.5) such that, for every finite nonempty α and valid c on α, E_r(c, empty tape) is the limit of spot_c along r, spot being that of fin(v); for each such c these limits are bounded in r. In particular (a) holds for every number field K, the case that (b) and 3.11 use.

(b) Let K be a number field, C costs over (S, K), p a prime, v : K → ℂ_p and m a mean on Hot(S, p, 1). If C_fin((p, v))(c) = toll_m(c) for fin(v), for every finite nonempty α and valid c on α, then C and v satisfy chip agreement.

Route (outline).
- (b) from (a): take the set of representatives Hot(S, p, 1) as I, the engines E_r and the mean m. By (a) the values at the empty tape are the limits of spot_c, real and bounded in r, and their m-mean is the toll, which is C_fin((p, v))(c).
- (a) E_r(c, t) is the limit in the extended reals, along the ultrafilter on pairs (n, i) that takes, for most levels n of an ultrafilter finer than n → ∞, most states i of r, of the value of the board of (c, t) at (n, i). The board is the raw ledger of c with the extras of t compiled at level n: taps into ports, splits into their packets, less a rent (AE/Spin.lean, Board.lean, Rent.lean).
- Each law of an engine is a lemma on these limits (AE/Spin.lean, Fare.lean), from identities and inequalities of boards and raw ledgers at each state (AE/Board.lean, Raw.lean, Hub.lean, Wire.lean), with the limits along the representative of the distances of the states on steps (2.6) for move, and of the widths of their prices (AE/Wire.lean) for copy. AE/Chipped.lean assembles them for an inner datum of charge 1 whose absolute value is the norm (AE/Gratis.lean), which free_tap uses (AE/Fare.lean).
- The value at the empty tape is the limit of the spot cost (AE/Chipped.lean, engine_empty), and boundedness comes from the convergence of spot (AE/Hub.lean).

*Needs:* §§1.2, 1.3, 1.4, 1.5 and 2.6; ArithmeticTensorProductFormulaPartII §§3.3, 3.5, 4.1, 5.1–5.4 and 6.1–6.5.

Locators: OAI26lib AE/Inner.lean (Inner, cold, fin, w, price, market), AE/Sector.lean, AE/Asset.lean, AE/Ledger.lean, AE/Stamp.lean, AE/Notes.lean, AE/Raw.lean, AE/Scope.lean, AE/Hub.lean, AE/Quote.lean, AE/Chipped.lean (engine, engine_empty, agree); proved in the collection's Lean development.

*Status:* definitions; the first API bullet T1, the second T2; the Statement T2, with (b) following from (a) by the route written.

**Checks.**

- *The price of a state.* For fin(v) with p = 3 and a state with t_i = 2, w_i(3) = 3^(−1/2) ≈ 0.577350. For cold(σ), k = 0 and every w_i is the trivial absolute value.
- *Two records give a wire.* On α, the product of the stamps of id at p and at q, composed with the sum over α, has value 1 at (a, b) when a = b and 0 otherwise: it is wire_pq(α) at score 0. Its cost is d_i(p, q)·log#α (ArithmeticTensorProductFormulaPartII §§4.1(a) and 5.2(a)), and along a representative of fin(v) it tends to d·log#α for Step(p, q, d), by goodness (2.6): the pair law of 1.3 for the toll. One record record(p, id) gives the label at one site, of cost w_(P_i)({p})·log#α = 0, as diag at one point asks.
- *Sensors of size 0.* Then plus_z = minus_z, the distance d_i(core(plus_z), core(minus_z)) is 0, and the coin is coin(−hc(0, 0)) = coin(0), the unit.
- *One coin.* For d_i = 2 and s_z·(a + b)/t_i = 1 the coin subtracts hc(2, 1) ≈ 1.865504, the one-wire model of the sensor (ArithmeticTensorProductFormulaPartII §6.4(f)).

### 3.11 Costs from a formula

Let K be a number field, S a scene and F a formula for (S, K) (2.7). The library's instance is described by locator; its meshes, peak values and plain markets are the library's own and are not unfolded here, and the Theorem does not need them.
- A *mesh* gives a gap > 0 for every band and natural number (AE/Case.lean).
- For a mesh M and a level n ≥ 1, a *ticket* at σ under a mean m is the m-mean of the limits of the peak value of x in the plain market of the state (AE/Peak.lean, Plain.lean, Ticket.lean). This is the library's word in AE, not a ticket of PressureLawsAndTaggedPackets §1.9.
- *Swelling* x by r > 0 adds r to the size of every sensor and keeps its plus end (AE/Strict.lean).
- The *warm cost* at σ is the limit of the tickets at σ under F's warm mean at σ, at the standard mesh, of x swollen by r, along an ultrafilter on pairs (r, n) that takes, for most r of an ultrafilter finer than r → 0 from above, most n of an ultrafilter finer than n → ∞ (AE/Cloud.lean).
- The *standard fee* of (b, f) is g_f·span(b, f), where g_f ≥ 0 is a chosen number with 2·max(1, |σ(f(i))|) ≤ e^(g_f) for all σ and all labels i, and span(b, f) = max(1, 4(log 2 + log((m·a + b)/(a + b)) + 1)/a) with m = #range(f) (AE/Playbill.lean, Return.lean).

**Theorem.**

(a) There are costs C over (S, K) such that C and every embedding v : K → ℂ_p, p prime, satisfy chip agreement (1.5).

(b) The library's C has C_cold = toll of cold(σ₀) under F's cold mean and C_fin(v) = toll of fin(ι_v) under F's mean at v (3.10), so that at every v, for every set R, the engines E_r of 3.10(a) with F's mean at v witness chip agreement. Its C_σ is the warm cost at σ, and its fees are the standard fees.

(c) For every scene S with modular prices (1.13) and every number field K there are costs C over (S, K) such that C and every ring map v : K → ℂ_p, p prime, satisfy chip agreement.

Route of (a) and (b) (outline).
1. *Laws of tolls,* for every inner datum (AE/Hub.lean, Contact.lean, Moving.lean, Wire.lean, Decode.lean):
   - nonnegativity, products, pull-backs, monotonicity, free records and held sensors, from the device calculus (ArithmeticTensorProductFormulaPartII §§6.1–6.5; the scope uses the one-wire value and the free masks, AE/Scope.lean);
   - moves, from the distances of the states;
   - convexity, by extending the prices of the states with inserted points (AE/Lift.lean, through the proposition of ArithmeticTensorProductFormulaPartII §§4.2(b), 4.6(c) and 4.4(d), with its own term);
   - shifts, from convexity with boundedness along shifts;
   - diag and copy, from the widths along the air of the prices of the states (ArithmeticTensorProductFormulaPartII §9.1(a); AE/Wire.lean), and pair from the distances of the states (AE/Wire.lean);
   - mask_zero.
2. Every valid configuration is shown by a position of a truss, and its ticket is the mean of the evals of the menu of script plays of that position (AE/Truss.lean, Playbill.lean, Ticket.lean). So the laws of F give, for tickets: fin ≤ cold; warm ≤ cold + total fee, paying the bill back; the sum over places; and homogeneity of the cold ticket (AE/Ticket.lean).
3. For a configuration with positive sizes, the tickets of an inner datum tend to its toll as n → ∞ at every mesh that returns it: the standard mesh for the cold datum, and the flat meshes of large gap for every datum (AE/Return.lean). Tolls are continuous under swelling, which makes sizes positive (AE/Contact.lean, Strict.lean).
4. *The warm cost and the comparisons.*
   - Tickets in a mode satisfy nonneg, mono, free, move, pull, prod and, between configurations with positive sizes, convex (AE/Ticket.lean, Sky.lean). Those at σ lie between 0 and the cold ticket plus the total fee, so the limit defining the warm cost exists (AE/Cloud.lean).
   - These laws pass to the warm cost along that ultrafilter, and shift follows from convex and the bound arch_le as in step 1 (AE/Cloud.lean).
   - Tickets of an inner datum are at most its toll (AE/Rig.lean). With steps 2 and 3 this gives fin_le (through the flat meshes), arch_le, pf and scale (AE/Cloud.lean; scale at t = 0 and its extension from positive sizes, AE/Contact.lean).
   - The warm cost equals the cold one on configurations without sensors, by arch_le and pf at s = ∅ (AE/Cloud.lean; 1.3, API), which gives diag and pair at σ (AE/Result.lean).
   - arch_held comes from the same inequality for tickets (AE/Latch.lean, Cloud.lean), and cert from the ticket bound for certified clusters (AE/Ground.lean, Cloud.lean).
   - Each field of C is one lemma (AE/Result.lean, costs).
5. Chip agreement at every v is 3.10(b) with m = F's mean at v (AE/Result.lean, Config.exists_costs).

Route of (c) (T1 from 2.9 and (a)). By 2.9 there is a formula F for (S, K); (a) applied to F gives the costs.

*Needs:* §§1.3, 1.5, 1.13, 2.6, 2.7, 2.9 and 3.10; ArithmeticTensorProductFormulaPartII §§4.2, 4.4, 4.6, 6.1–6.5 and 9.1.

Locators: OAI26lib AE/Result.lean (cost, costs, Config.exists_costs) and the files of AE named in the route; EllipticRank/Apex/Bank/FromScene.lean (from_scene) composes 2.9 with (a) as in (c); proved in the collection's Lean development.

*Status:* (a) and (b) T2; (c) T1 given 2.9 and (a).

Arenas built from chip agreement are planned for PressureLawsAndTaggedPacketsPartIII, and kits on those arenas for PressureLawsAndTaggedPacketsPartIV.

**Checks.**

- *Fees are nonnegative.* g_f ≥ 0 and span(b, f) ≥ 1, so the standard fee is ≥ 0, as a choice of fees requires. For the band (1, 2) and a reading with one value, span = 4(log 2 + 1) ≈ 6.772589.
- *Without sensors the flavours agree* (1.3, API): on a valid configuration with no sensor, the warm cost and the hot tolls equal the cold toll, which is how step 4 obtains diag and pair at σ.

### 3.12 What the manuscript states

This section compares; it states no target. Sections 3.1.2–3.1.4 and 3.4.1–3.4.8 of OAI26RHE build one pressure calculus from the functionals and averages of its Theorem 3.5 (the arithmetic tensor product formula). The differences, one each:
1. The inequality (3.1) of Theorem 3.5 (p. 114) is for single tensors, with place weights n_v and an archimedean side t⁻¹Σ n_σ log of Euclidean norms. The library's formula (2.7) is for menus of rounds, with means over representatives, places as embeddings, and warm means with the bill paid back; it comes from the modular prices of the scene (2.9), not from Theorem 3.5.
2. The manuscript constructs the pressures; the library states laws (1.3) and builds one instance (3.11). States and stripping (3.4.1.2, p. 174; 3.4.7) and potentials (Definition 3.19, p. 120, in 3.1.4) are not at this level.
3. The cap (3.2) (p. 116) becomes pf, arch_le with fees, arch_held and cert; there is no activation.
4. diag and pair are equalities at every flavour; the manuscript states the copying inequality (3.1.4; 3.4.2, p. 175).
5. The basis formula for several rows of 3.4.4 (p. 179), with its greedy choice of a basis, has no counterpart in the library restated here or in ArithmeticTensorProductFormulaPartII. The library has one row (ArithmeticTensorProductFormulaPartII §7.4), increment inequalities and two-part splits.
6. The free operations stated after Definition 3.56 (p. 177) use linear programming duality in a whole apartment; Free (1.5) has weakening at one site, products at a common site, and convex combination on the core line only.
7. 3.4.7 (Passing to ordered limits) and 3.4.8 (Exact pressure for equidistributed residues), p. 184, have no counterpart in the library restated here.
8. The ν_t of Definition 3.57 (p. 178) has the factor 2/t, the measure of ArithmeticTensorProductFormulaPartII §1.1.
9. Sensors sit on the core line, records keep only partitions, and places are embeddings.

*Needs:* §§1.3, 1.5, 2.7, 2.9 and 3.11.

Locators: OAI26RHE 3.1.2 (p. 115), 3.1.3 (p. 117), 3.1.4 (p. 119), Theorem 3.5 (p. 114), 3.4.1 (p. 173) to 3.4.8 (p. 184).

*Status:* comparison.

### Examples

The wire of two records, whose cost along a representative is the step distance times log#α; a sensor of size 0, whose coin is the unit; the empty menu, from which a formula gives the cold, hot and warm means of constants.

### Dependencies

3.10 needs 1.2–1.5, 2.6 and ArithmeticTensorProductFormulaPartII §§3.3, 3.5, 4.1, 5.1–5.4 and 6.1–6.5. 3.11 needs 1.3, 1.5, 1.13, 2.6, 2.7, 2.9, 3.10 and ArithmeticTensorProductFormulaPartII §§4.2, 4.4, 4.6, 6.1–6.5 and 9.1; its clause (c) is the one that needs 1.13 and 2.9. 3.12 needs 1.3, 1.5, 2.7, 2.9 and 3.11.

## Downstream consumers

A citation "§n" or "§n(x)" of this roadmap in the other parts of the family refers to the section with minor id n (Conventions). The consumers below are planned, except the library's assembly and the citations by subject at the end.
- *PressureLawsAndTaggedPacketsPartIII* is to use 1.1–1.5 (in its Notation and its section on signal algebras), and to build arenas from chip agreement (1.5, 3.10, 3.11).
- *PressureLawsAndTaggedPacketsPartIV* is to use 1.2 and 1.3 for its kits.
- *PressureLawsAndTaggedPacketsPartV* is to name 1.1, to tell a step of desks from a step of a scene.
- *ActivationOfProjectedProducts*: Part I is to use 1.1–1.3; Part II 1.2 and 1.3; Part III 1.1, 1.2, 1.5, 2.6, 3.10 and 3.10(a), at every ring map v from a field into ℂ_p (the data fin(v) of charge 1), with the assets of 3.10; Part IV 1.1–1.5, 2.9, 3.10, 3.11 and 3.11(c). Its parts are to take "S has modular prices" from 1.13.
- *ArithmeticTensorProductFormulaPartX* is to take from 1.1 and 1.13 the sites, steps and mixes, modular comparison, respecting prices, modular tables and modular prices of a scene, and to state their calculus, their duality against prices and the theorem on modular prices of finite-support products of tripods.
- The library's EllipticRank/Apex/Bank/FromScene.lean (from_scene) composes 2.9 and 3.11 with arenas built from chip agreement, planned for PressureLawsAndTaggedPacketsPartIII.
- Invariant means on commutative semigroups have two forms: AmenableGroups §9.7 gives a translation-invariant normalised positive functional on the bounded functions, and 1.4(c) an invariant mean in the sense of 1.4, defined on all real functions. The decomposition of characters of rings of integers over places is 2.8.

## Scope and ownership

This roadmap owns:
- sites, core, shifts, site_a, Step and Mix_t of a scene, with their laws (1.1), and the extension of the two-error comparison ⪯₂ of ArithmeticTensorPrices §4.1 to tensors with rational entries on layouts over any set (modular comparison), respecting prices, modular tables and modular prices of a scene (1.13). Their calculus, their duality against prices and the theorems on modular prices are planned for ArithmeticTensorProductFormulaPartX, which is to cite these definitions;
- configurations of records and sensors with their operations and the mixing relation (1.2);
- the cost class with its flavours, fees, clusters and laws (1.3);
- means on a set, tests and invariant means on commutative monoids and semigroups (1.4);
- signals, extras and tapes, splits, Has, HasBook, Free, the bills and the goodness conditions, engines and chip agreement (1.5);
- states, good filters, representatives and modes (2.6);
- rounds, cards, menus, their evaluation, paying and scaling, and formulas (2.7);
- the decomposition of characters of the integers over places (2.8);
- the product formula from modular prices (2.9);
- inner data, assets and ledgers, stamps, raw ledgers, spots and tolls, and the engines of inner data (3.10);
- costs from a formula, and costs with chip agreement from modular prices (3.11).

It cites and does not restate:
- scenes, apartments, frames, M_F and site_F (PressureLawsAndTaggedPackets §1.1), Λ (PressureLawsAndTaggedPackets §1.2), certificates and their bound (PressureLawsAndTaggedPackets §2.5), and the conventions on bands, embeddings and finite places of PressureLawsAndTaggedPackets;
- the Gaussian width (ArithmeticTensorProductFormula §1.1);
- layouts, prices at a width function, crude prices, their width and distance, prices from crude prices (ArithmeticTensorProductFormulaPartII Layer 3), the geometry of a price (its Layer 4), sector prices (its Layer 5), pairs, books, profiles, devices, readers, bills, ≤, ≡, models, masks and the one-wire value (its Layer 6), the one-row formula (its §7.4) and widths along an air (its §9.1);
- the minimax lemma for means (ArithmeticTensorPricesPartII §4.1);
- the Markov–Kakutani theorem and amenability of abelian groups (AmenableGroups §§9.2 and 6.3), and invariant means on the bounded functions of a commutative semigroup (AmenableGroups §9.7). The means of 1.4(c) differ from those of AmenableGroups §9.7 only in being defined on all real functions, by linear extension;
- closed subgroups of ℝⁿ and the extension of characters (LocallyCompactAbelianGroups §§0.5 and 1.4);
- transference between a lattice and its dual (GeometryOfNumbersAndQuadraticArithmetic §§4.4.12 and 4.4.14);
- the covering of a number field by adelic balls (ArithmeticTensorPrices §2.5), and dyadic heights, P-closeness and the two-error comparison ⪯₂ (ArithmeticTensorPrices §§3.1 and 4.1), which 1.13 extends.

Already in the library: the extension of characters into the circle (Mathlib `Module.Baer.of_divisible`, with the instance of `DivisibleBy` on `AddCircle`), the product formula of a number field (Mathlib `NumberField.prod_abs_eq_one`) and the norm as a product of embeddings (Mathlib `Algebra.norm_eq_prod_embeddings`). Tau Ceti's amenability (`TauCeti.Amenable`, `TauCeti.Mean`) concerns topological groups and means on uniformly continuous bounded functions; it is not used here.

Boundaries:
- An engine here is the cost system of one chip; Engines(P, C) of PressureLawsAndTaggedPackets §2.10 is a condition on setups and is not used.
- Arenas built from chip agreement, kits and desks are outside this roadmap: the arenas are planned for PressureLawsAndTaggedPacketsPartIII, the kits and desks for PressureLawsAndTaggedPacketsPartIV, and the rest of the calculus for the later parts of the family.
- The Downstream consumers and the Scope and ownership of PressureLawsAndTaggedPackets group the family's parts in another way, in which "PressureLawsAndTaggedPacketsPartII" names the instances of its world rules and tag rule, pressure laws, harvest, rebates and Gaussian coupons. In the twelve-part numbering of the family, which this roadmap follows, the world rules and the tag rule are planned for PressureLawsAndTaggedPacketsPartIII and the pressure laws, harvest, rebates and Gaussian coupons for PressureLawsAndTaggedPacketsPartIV; this roadmap, the family's Part II, states the cost class and the product formula.
- The modular prices of a scene (1.13(e)) are a property of a scene, not a modular price of ArithmeticTensorPrices §4.2, whose analogue for prices at a width function is 1.13(c); and the product formula of 2.9 is not the product formula for one geometric price of ArithmeticTensorPricesPartII §2.2: it concerns menus over a scene, with means over representatives.
- Nothing here concerns zeros of zeta functions.

## Exact supplier contracts

### From Mathlib

- `WithLp` (the ℓ² product norm on floor spaces), `Multiset`, `Setoid.ker`, `finprod`.
- `NumberField.RingOfIntegers`, `PadicComplex` (a normed field, the norm of p being 1/p), `AbsoluteValue`, `UnitAddCircle` (with its norm, the distance to ℤ), `Module.finrank`, `Real.exp`, `Real.log`, `EReal`, `MvPolynomial`, with `MvPolynomial.vars_map` (mapping the coefficients creates no new variable) and `MvPolynomial.vars_map_of_injective` (an injective map of coefficients keeps the variables).
- `Ultrafilter` and `Filter.limUnder`, for representatives and evaluations.
- `Bornology.IsBounded` (bounded ranges, for the means of 1.4), `LinearMap.exists_extend` (a linear map on a subspace extends to the space) and `riesz_extension` (the library's route of 1.4(a)).
- `NumberField.FinitePlace`, named in the Conventions as the coarser notion that identifies the embeddings into ℂ_p over one prime ideal, and `NumberField.FinitePlace.mk` (the finite place of a prime of O_K), through which the kernel step of 2.8(b) reads the absolute value of a finite place (p, ι).
- `Algebra.norm_eq_prod_embeddings` (for a finite separable extension and an algebraically closed field, the norm is the product of the embeddings), `NumberField.prod_abs_eq_one` (the product formula of a number field, used at ℚ), `Module.Baer.of_divisible` and `Module.Baer.extension_property_addMonoidHom` (homomorphisms into a divisible group extend), `FractionalIdeal.dual` (the trace dual of a fractional ideal).
- `IsDedekindDomain.exists_forall_sub_mem_ideal` (the Chinese remainder theorem in a Dedekind domain), `Ideal.absNorm_span_singleton` (the absolute norm of a principal ideal is the absolute value of the norm of its generator) and `Ideal.natAbs_pow_inertiaDeg` (a prime of O_K over p has absolute norm p to its residue degree), through which the kernel step of 2.8(b) counts the embeddings K → ℂ_p over a prime of O_K.

### From Tau Ceti

- `RingHom.padicPrime`, with `RingHom.mem_padicPrime_iff` and `RingHom.norm_pow_localDegree` (TauCeti/NumberTheory/NumberField/FinitePlace/Padic/Embedding.lean): for a number field K, a prime p and a ring map ι from K into a normed field over ℚ_p such as ℂ_p, the prime of O_K made of the integers x with |ι(x)| < 1, and |ι(x)| raised to the local degree e·f of that prime is the value at x of its finite place. The kernel step of the route of 2.8(b) uses them.

### From TauCetiRoadmap.PressureLawsAndTaggedPackets

- §1.1: scenes (a space Y with 0 and a scaling, apartments a : E → Y from finite-dimensional real inner product spaces with a(0) = 0 and a(tv) = t·a(v) for t ≥ 0, closed under precomposition with linear isometric embeddings, every point on an apartment from a line), frames, M_F = ℝ ⊕ E and site_F.
- §1.2: Λ on every finite-dimensional real inner product space, with Λ({⟨x, ·⟩ > c}) = 1/c for a unit vector x and c > 0.
- §1.9: setups, desks and tags, with their tickets; named in 3.11 only to tell them from the library's tickets of AE; not used.
- §2.5: certificates at σ ∈ Arch K for a family (b_i, f_i, r, d) and their bound θ + Σ_i (E_(a_i) g_i + E_(b_i) h_i); the definition uses neither the finite place nor the condition b_i ≤ p·a_i of that section's opening sentence, which concern spread families, so 1.3 reads it for any bands; the values of r are unrestricted, and 1.3 reads them with u : α → B.
- §2.10: designs, gates and the condition Engines(P, C) on setups; named in the Conventions and the Boundaries only to tell it from the engines of 1.5; not used.
- Conventions: bands, Arch K, finite places (p, ι_v) with ℂ_p = `PadicComplex`, log# and rangeLog.

### From TauCetiRoadmap.ArithmeticTensorProductFormula

- §1.1: the Gaussian width w(s) = √(2π)·∫ max_(x∈s) ⟨g, x⟩ dγ_E(g) of a nonempty finite s ⊆ E, with w(∅) = 0, so that w({0, e}) = ‖e‖.
- §3.3: scored prices, scored norms and the toll of a matrix between scored norms; named in the Conventions only to tell it from the tolls of 3.10; not used.

### From TauCetiRoadmap.ArithmeticTensorProductFormulaPartII

- §1.1: the measures ν_t, whose mixing measure ρ_t carries the factor 2/t, and Λ; named in 3.12 (its eighth difference) in the comparison with Definition 3.57 of OAI26RHE; not used.
- §3.1: layouts of finite sets on a set of sites, products and powers, transport, labels and wires, pure kernels.
- §3.2: prices on a set at a width function for a nonarchimedean absolute value, with laws (1)–(5) and pair distance.
- §3.3: crude prices of charge k with a flag, their width and distance; §3.4: folding and direct sums; §3.5(v): a crude price with the flag on is a price at its width for the absolute value |·|^k.
- §§4.1–4.6: distances, pull-backs and extensions; Busemann convexity and the crossing inequality (4.2(b)); limits (4.3(e)); insertion (4.4(d)); the CN inequality for prices (4.6(c)). The library proves 4.2(b), 4.4(d) and 4.6(c) as one proposition about all prices, with its own term.
- §§5.1–5.4: sector prices, their values, products, sums and wires, among them the value hc of a wire on ℕ with a linear score.
- §§6.1–6.5: pairs, fitting, profiles and books; devices with values in a commutative algebra, pure, taps, products, rows, bundles and masks; prices of devices, readers, bills, ≤ and ≡; the rules of devices; models, the one-wire value hc, increments and masks.
- §7.4: the one-row formula; named in 3.12 (its fifth difference) in the comparison with the basis formula of OAI26RHE; not used.
- §9.1(a): along an air, widths of prices tend to the Gaussian width.

### From TauCetiRoadmap.ArithmeticTensorPricesPartII

- §2.2: the product formula for one geometric price, from the height inequality and an upper price; named in the Boundaries only to tell it from the product formula of 2.9; not used.
- §4.1: the minimax lemma for means, for a set of bounded functions containing 0, subadditively closed up to domination, with nonnegative suprema.

### From TauCetiRoadmap.ArithmeticTensorPrices

- §2.5: covering by adelic balls, in the normalised form n_K^(n_K)·|d_K| ≤ Π_(v∤∞) R_v·Π_(w|∞) R_w^(m_w).
- §3.1: P-closeness (x − y = 2^P·g + e with g a Gaussian integer, in ℤ for real x and y, and |e| ≤ 2^(−P); P-close pairs are P′-close for 0 ≤ P′ ≤ P) and the height of a dyadic rational (denominator and absolute value at most 2^h), read in 1.13(a) on rationals.
- §4.1: the two-error comparison ⪯₂ of tensors with dyadic entries on a finite set of at least two parties; 1.13(b) extends it and agrees with it on those tensors.
- §4.2: modular prices on a finite set of parties, named in 1.13(c) and in the Conventions as the model of prices that respect modular comparison; not used.

### From TauCetiRoadmap.AmenableGroups

- §6.3: every commutative group is amenable (named in 1.4 as the comparison of (b) for discrete groups).
- §9.2: the Markov–Kakutani theorem for a commuting family of continuous affine self-maps of a nonempty compact convex set in a Hausdorff real topological vector space.
- §9.7, *Invariant means on commutative semigroups*: every nonempty commutative semigroup M, written additively, with the discrete topology, carries a real linear functional m on the bounded real functions M →ᵇ ℝ with m(1) = 1 and m(f) ≥ 0 for f ≥ 0, invariant under every translation x ↦ x + a, a ∈ M; no neutral element is assumed. It rests on §9.2, applied to the weak-* compact convex set of such functionals. 1.4 uses it for the first route of (b) and (c), on the commutative monoid or the nonempty commutative semigroup M, extending m linearly to all functions.

### From TauCetiRoadmap.LocallyCompactAbelianGroups

- §0.5: a closed subgroup of a finite-dimensional real normed space is ℝ^a × ℤ^b in a suitable basis, and it is discrete exactly when a = 0; a discrete subgroup is then a lattice in its span with a ℤ-basis that is a basis of the span.
- §1.4: extension of characters, in its elementary case: a character of a subgroup of a discrete abelian group extends, by divisibility of the circle.

### From TauCetiRoadmap.GeometryOfNumbersAndQuadraticArithmetic

- §4.4.12: for a full Euclidean lattice L of rank n ≥ 1 with λ₁(L) > √n, every translate of L* meets the closed ball of radius √n.
- §4.4.14: μ(L)·λ₁(L*) ≤ n for a full Euclidean lattice of rank n ≥ 1 (named in 2.8 in the comparison of the two routes).

### From TauCetiRoadmap.ConvexAnalysisAndDuality

- §3.2: a convex function continuous at a point has a nonempty subdifferential there, and the max formula; named in step 2 of the route of 2.9, where the value Q is shown neither convex nor differentiable, to say that it does not give the stable functionals; not used.

## References

- [OAI26RHE] OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, OpenAI Math Release preprint, December 19, 2026 edition (repository openai/math, folder preprints/The-Riemann-hypothesis-for-elliptic-curves-over-Q-and-their-symmetric-powers-December-19-2026, paper.pdf). Machine-written, not peer reviewed. Cited by printed numbers: Theorem 3.5 and (3.1) (p. 114); 3.1.2 (p. 115) and (3.2) (p. 116); 3.1.3 (p. 117); 3.1.4 (p. 119) and Definition 3.19 (p. 120); 3.4.1 (p. 173) and 3.4.1.2 (p. 174); 3.4.2 (p. 175); 3.4.3 (p. 176) and Definition 3.56 (p. 177); 3.4.4 and Definition 3.57 (p. 178), the basis formula (p. 179); 3.4.5 (p. 181); 3.4.6 (p. 183); 3.4.7 and 3.4.8 (p. 184).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI/NumberTheory, commit 25d68c0 (Lean 4 with Mathlib; machine-written, not refereed). Consulted as text for definitions and routes; the sections name the files and declarations under RankCircuits, and EllipticRank/Apex/Bank/FromScene.lean as a consumer.
