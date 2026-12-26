# Roadmap: global and local registers

**Summary.** This roadmap serves three results that the main assemblies of a machine-written source collection (a manuscript on Tate–Shafarevich groups and its formal library) reach from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (ZerosOfEllipticLFunctions); the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing); and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). One step of each assembly uses a *delivery*, a term of the class defined here, which GlobalAndLocalRegistersPartV constructs with no hypothesis from the models and rolls of GlobalAndLocalRegistersPartII and the markets and motors of GlobalAndLocalRegistersPartIV; this first part states the vocabulary and the class, and proves none of the three results.

Working in the bounded universe of internal types of HyperfiniteLengthCategories at a scale G with residue field R_G, the roadmap measures types by *levels of cardinality* (level n: at most as many elements as the n-th iterated power set of ℕ), turns a feasible inventory contract into a *price reader* (tables and heights indexed by the worlds of the selection oracle), packages it with a scale and a depth budget into an *input*, and over an input builds *registers* (shapes of moderate volume), bundles with capacity, cost and entropy readers, *namings* and *commands*. It then defines lattice programs, compilers, and the delivery class of *mills*, *plants*, *yields*, *zooms*, *chutes* and *deliveries*. Its headline theorems:

- *Levels of cardinality.* For an infinite cardinal κ, the types with at most κ elements are closed under binary sums and products, lists, multisets, subtypes, surjective images, injective preimages and sums of families of such types indexed by such a type, and sets of subsets and function types of them have at most 2^κ elements. At κ = ℶ_n, the cardinality of the n-th iterated power set of ℕ, this says that types of level n are closed under these operations and that sets of subsets and function types of them have level n + 1. For every prime p, ℂ_p has level 1.
- *Price readers exist.* Let P be a palette with countably many keys whose auxiliaries form a type of level 6, E an extra and b a book with spines. If the inventory contract of (P, E) holds, there are, for each world of oracle tickets, a table satisfying Blanket and heights satisfying Cap such that every ticket that b requests is honoured at every world of at most M tickets containing an oracle ticket attached to it.
- *Evaluation against good worlds.* Let z be an input and ω an observer of the selection oracle whose fullness holds, at a parameter triple whose budget is at most the number M of z (an eye, for instance). Every bounded internal reader f has good worlds w with ω.eval f ≤ₐ f(w) and good worlds with f(w) ≤ₐ ω.eval f, comparisons being up to quantities tiny at G; so f(w) ≤ₐ c at every good world gives ω.eval f ≤ₐ c.
- *The register signature.* The registers of an input, with the internal 𝕜-linear maps of signals as arrows and products over index types small at G, form a coherent set of knobs and so a signature at G in the sense of HyperfiniteLengthCategoriesPartIII; the mills and plants of the delivery class are taken at it.

Its suppliers are HyperfiniteLengthCategories with its Parts II, III and V (the internal universe, scales, length categories and the selection oracle), SimultaneousFeasibilityOfPrices (palettes, tables and the inventory contract), PressureLawsAndTaggedPackets with its Part IV (reads and tests), RestrictionSpacesOfStations (rolling actions and gauges) and DeligneWeightsAndPurity (that ℂ_p has the cardinality of the continuum).

Below, Layer 1 treats levels of cardinality and price readers, Layer 2 inputs and evaluation, Layer 3 registers, bundles, namings and commands, Layer 4 lattice programs and compilers, and Layer 5 the delivery class; a closing section compares the class with the manuscript's theorem on categories of global and local registers.

## Conventions

- **Numbering.** The other parts of the family and the roadmaps that use this one cite its sections as §1–§15 with their clause letters and roman numerals. Here the minor id is that number and the major id the layer: §§1–4 are 1.1–1.4, §§5–6 are 2.5–2.6, §§7–10 are 3.7–3.10, §§11–12 are 4.11–4.12 and §§13–15 are 5.13–5.15, so that §13(v) is §5.13(v) and §10(ii) is §3.10(ii). Clauses this roadmap adds take the next free letter of their section: 1.1(d), 1.1(e), 1.1(f) and 2.6(e). The family's §16, a comparison with the manuscript, is the section "Relation to the manuscript" after Layer 5, with its numbered differences (1)–(6).
- **Suppliers' numbering.** HyperfiniteLengthCategories and its Parts II, III and V, SimultaneousFeasibilityOfPrices and RestrictionSpacesOfStations number their sections k.n with n the number by which the family cites them; PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartIV number theirs otherwise. The family's citations translate as follows.

  | Cited in the family as | Section here | Subject |
  | --- | --- | --- |
  | HLC I §1(a); §§4–6; §8; §§9–12 | HyperfiniteLengthCategories §1.1(a); §§2.4, 2.5, 3.6; §3.8; §§4.9–4.12 | alphabets; internal types, ★, transfer, internal maps, finiteness, box; testable types and probes; spaces, laws, plots, legality, closure rules, packing, sections |
  | HLC II §1; §2; §§5–7; §12 | HyperfiniteLengthCategoriesPartII §1.1; §1.2; §§2.5–2.7; §4.12 (hyper sums in §4.10) | ≼_g, ≺_g, ≤ₐ_g, =ₐ_g; scales, moderate and tiny; R_G with res and val, legal residue families, small types; light sets and residue sums |
  | HLC III, Notation; §2; §4; §§6–9; §§15–16 | HyperfiniteLengthCategoriesPartIII Conventions; §1.2; §2.4; §§2.6–2.8, 3.9; §§4.15–4.16 | index types; knobs, coherence, signatures; length categories; zones, dim, leakage, objects and Sub V; products and joins |
  | HLC V §§1–4; §11(b) | HyperfiniteLengthCategoriesPartV §§1.1–1.4; §3.11(b) | tickets, worlds, readers, fitting sets; observers, near, the specification, ready; the master oracle; evaluation; boxed families |
  | SFP §§1–7 | SimultaneousFeasibilityOfPrices §§1.1–1.7 | shapes, contexts, clocks, queries, tables, catalogs; tokens and offer; reindexing and Invariant; blocks, bundles and their prices; scales; rolls, coupons, palettes; the inventory contract |
  | PL §1(c); §2(a) | PressureLawsAndTaggedPackets §1.4; §1.6 | the ring A_inf of two-sided ghost sequences; ports, reads, tests, pull-back, shift, determination, Can, ≤ |
  | PL IV, Notation and §1 | PressureLawsAndTaggedPacketsPartIV §1.1 | tests bounded by d, shifted and additive tests; clause (o), the calculus of ≤ |
  | RSS §8(a); §17 | RestrictionSpacesOfStations §2.8(a); §5.17 | rolling actions with push and pull; reduction data and gauges |

- **The universe and scales.** Internal types, the standard internal type αˢ of a type α, the quotation ★ and transfer, internal maps A →ᵢ B, internal products ×ᵢ, internal predicates, internal finiteness and the internal cardinality |A|ₕ, the dynamic type Dyn with box, testable types and probes, spaces, laws, plots and legality are those of HyperfiniteLengthCategories §§2.4–4.12. The relations ≼_g, ≺_g, ≤ₐ_g, =ₐ_g with s_g = max(2, |g|), scales G with value v(G), moderate and tiny elements, R_G with res and val, small types, light sets, residue sums Σ and hyper sums hsum are those of HyperfiniteLengthCategoriesPartII; ≼ and ≺ without subscript are at g = 2, and ≤ₐ, =ₐ without subscript are at v(G) for the scale G of the input. A family over an internal type is an external map. Index types are internal types of the lowest universe, as in HyperfiniteLengthCategoriesPartIII (Conventions), except in 4.12, whose index types have the probes' universe level 3.
- **Prices.** Grids, shapes with their labels Label(α), the groups Hom(α, β) of 𝕜-linear maps of signals (𝕜 = (colours → ℤ)), volumes, slot lists, contexts, clocks with places, weights and ports, queries, tables and ent are those of SimultaneousFeasibilityOfPrices §1.1; tokens, the token catalog C^tok and the renaming offer are §1.2; reindexings and Invariant are §1.3; blocks and bundles, with their context x.ctx and slot list x.l, are §1.4; the scale of a palette is §1.5; rolls, coupons and palettes with rate, cost and accept are §1.6; menus, extras, Clamp, Blanket, Prices, Cut, trades, Cap, joints, tickets, Holds and the contract are §1.7. The numbers of the scale of a palette are written J, l, Γ, M (naturals) and B, L (reals), with disc = 1/l; Γ is the number that SimultaneousFeasibilityOfPrices writes G, since G is a scale here. The cold mode is none; a place is an element of the places V of the clock.
- **Tests.** Ports, reads, tests (finite multisets of reads), pull-back t∘g, retiming, shifting, "T determines f at depth d", Can and the order S ≤ T are those of PressureLawsAndTaggedPackets §1.6; ex(d, f) is the test with one exact read of f at depth d. Tests bounded by d, shifted tests and additive tests, and the calculus of ≤ (transitivity, 0 ≤ T, S + T ≤ U if and only if S ≤ U and T ≤ U, invariance under shifts, ex(d, f) ≤ T if and only if T determines f at depth d, closure of additive tests under sums, shifts and pull-backs along additive maps) are PressureLawsAndTaggedPacketsPartIV §1.1. From these, S ≤ U and T ≤ V give S + T ≤ U + V.
- **The selection oracle.** Tickets (elements of the alphabet Alphabet_32), worlds (finite sets of tickets), readers, internal readers, fitting sets and the collection's parameter triple (width, precision, ceiling) are those of HyperfiniteLengthCategoriesPartV §1.1; observers with a fullness, "near ω", the specification and the proposition ready are §1.2; the master oracle is §1.3(d); bounded readers, Good(s, w) (card w ≤ ν and s ⊆ w, ν the first member of the parameter triple) and the evaluation calculus are §1.4. An *eye* is an observer, at the collection's parameter triple, whose fullness is the proposition ready; the master oracle is one.
- **Words with other meanings.** A *level of cardinality* (1.1) is not a universe level; "the probes' level" and the level of index types are universe levels. A *frame* (1.3(c)) is not the frame of PressureLawsAndTaggedPackets §1.1. A *book* (1.2(d)) is not the book of SimultaneousFeasibilityOfPrices §4.14. A *catalog of a compiler* (4.12(c)) is not a catalog in the sense of SimultaneousFeasibilityOfPrices §1.1(e), which is the sense everywhere else. A *ticket* is one of SimultaneousFeasibilityOfPrices §1.7(h); an *oracle ticket* is one of HyperfiniteLengthCategoriesPartV §1.1(a); the ticket of a wire of GlobalAndLocalRegistersPartII (the family's §10(b) of that Part) is called a card. A world is *good* for a frame or an input in the sense of 1.3(c) and 2.6, which is not the predicate Good(s, w) of the oracle. An eye is neither the precision eye(g) of RestrictionSpacesOfStations §3.12 nor the eye of a layout in GlobalAndLocalRegistersPartII (the family's §4(b) of that Part). The *bundles* of 3.9 are those of SimultaneousFeasibilityOfPrices §1.4(b). An *input* (2.5) is not the input of HyperfiniteLengthCategories §1.1(b), the quadruple from which a plane sample is built.
- **Names.** The names of the collection's objects (price reader, frame, input, register, bundle, naming, command, mill, plant, yield, zoom, chute, delivery) are defined where they first appear; where the manuscript has a name, it leads (register, capacity, entropy, naming, flatness, observation, reduction).
- **Conventions with witnesses.**
  - *Levels count iterated power sets.* #Alphabet_0 = #ℕ = ℵ₀ and #Alphabet_1 = 2^ℵ₀ = #ℝ, so level 0 is countability and ℝ has level 1 and not level 0.
  - *Strict order of magnitude.* x ≺_g y says that y ≼_g x fails. So 1 ≺_v(G) Γ says that Γ is not moderate at G: Γ > v(G)^n for every standard n. With the arguments exchanged, Γ ≺_v(G) 1 would say that Γ is tiny.
  - *The discount is not tiny.* For an input, d = 1/l with J ≤ l ≤ L, J infinite and L moderate at G; so d is infinitesimal but not tiny at G, and δ = res d of 5.13(i) is a nonzero element of R_G.
- **Sources and statuses.** OAI26TSF is the manuscript on Tate–Shafarevich groups, cited by printed number and page. OAI26lib is the collection's formal library at commit 25d68c0, cited by path and declaration name in plain type, with ER = lean/OAI/NumberTheory/EllipticRank, RC = lean/OAI/NumberTheory/RankCircuits and FQ = ER/FQ; these are the library's names, not Lean names of this roadmap. Both are machine-written and unrefereed, and serve as comparisons and locators. Every section carries a status. *T1*: the route written is complete from Mathlib, the cited sections and earlier sections, and every inequality it uses is written out. A statement of status T1 has, unless the section says it is written here, a declaration with a closed term at its locator, in files with no sorry, axiom or native_decide: it is proved in the collection's Lean development, and nothing is built here. *Definitions*: the part of a section that only defines, stated field by field. A statement only the manuscript makes is one that the manuscript states.

## Layer 1: levels of cardinality and price readers

The data of the later layers live in fixed levels of cardinality, and the price reader, which supplies the tables and heights the registers are priced with, exists because the relevant data have bounded level. This layer states the calculus of levels, the reads and tests a book admits with their narrow codes, price readers and frames, and the existence of a price reader from the inventory contract.

### 1.1 Levels of cardinality

Let Alphabet_n be the alphabets of HyperfiniteLengthCategories §1.1(a): Alphabet_0 = ℕ and Alphabet_(n+1) the set of subsets of Alphabet_n. A type α has *level of cardinality n* (n ∈ ℕ) if #α ≤ #Alphabet_n, the two cardinals compared after lifting to a common universe. The Lean statements write this condition `HasLevel α n` in the form #α ≤ ℶ_n, which is the same condition by (e).

(a) n ↦ #Alphabet_n is monotone and ℵ₀ ≤ #Alphabet_n for every n. A type of level n has every level m ≥ n. Countable types have every level, and ℝ has every level ≥ 1.

(b) If α and β have level n, then so do α ⊕ β, α × β, List α, Multiset α, every subtype of α, every γ with a surjection α → γ or an injection γ → α, and Σ_(x∈α) f(x) when every f(x) has level n. Set α and α → β have level n + 1. The clauses for dependent sums and function types are `HasLevel.sigma` and `HasLevel.arrow`, the case κ = ℶ_n of the two Lean statements of (d) (by (e)); binary sums and products are the dependent sums over a two-element and over a constant family.

(c) For every prime p, ℂ_p has every level ≥ 1, and A_inf = W(ℂ_p) (PressureLawsAndTaggedPackets §1.4) has every level ≥ 2.

(d) *General form.* Let κ be an infinite cardinal, and say that a type α is *of size at most κ* if #α ≤ κ (after lifting). If α and β are of size at most κ, then so are α ⊕ β, α × β, List α, Multiset α, every subtype of α, every γ with a surjection α → γ or an injection γ → α, and Σ_(x∈α) f(x) when every f(x) is of size at most κ; moreover #Set α ≤ 2^κ and #(α → β) ≤ 2^κ. The clauses for dependent sums and function types are `mk_sigma_le_of_aleph0_le` and `mk_arrow_le_two_power_of_aleph0_le`, which take α and the fibres, or α and β, in two universes and κ a cardinal of the larger universe.

(e) #Alphabet_n = ℶ_n for every n ∈ ℕ (Mathlib `Cardinal.beth`: ℶ_0 = ℵ₀ and ℶ_(n+1) = 2^ℶ_n). Hence level n means #α ≤ ℶ_n, and (a)–(b) are (d) at κ = ℶ_n, with 2^κ = ℶ_(n+1).

(f) A_inf has every level ≥ 1.

Route.
- (a) Cantor's theorem gives #Alphabet_n < 2^#Alphabet_n = #Alphabet_(n+1), and #Alphabet_0 = ℵ₀. Countable types have at most ℵ₀ elements, and #ℝ = 2^ℵ₀ = #Alphabet_1.
- (b) Put κ = #Alphabet_n ≥ ℵ₀. Then #(α ⊕ β) = #α + #β ≤ κ + κ = κ; #(α × β) ≤ κ·κ = κ; #Σ_x f(x) ≤ Σ_(x∈α) κ = #α·κ ≤ κ; #List α ≤ max(ℵ₀, #α) ≤ κ; Multiset α is a quotient of List α; a surjection α → γ gives #γ ≤ #α and an injection γ → α gives #γ ≤ #α; #Set α = 2^#α ≤ 2^κ = #Alphabet_(n+1); and α → β injects into Set(α × β) by graphs.
- (c) #ℂ_p = 𝔠 = #ℝ by DeligneWeightsAndPurity §0.20(v). An element of A_inf is determined by its sequence of ghost components (PressureLawsAndTaggedPackets §1.4), so A_inf injects into the maps ℤ → ℂ_p; ℤ is countable, so (b) gives level n + 2 from level n + 1 of ℤ and of ℂ_p.
- (d) The computation of (b) with κ in place of #Alphabet_n: it uses only ℵ₀ ≤ κ.
- (e) Induction on n: #Alphabet_0 = #ℕ = ℵ₀ = ℶ_0, and #Alphabet_(n+1) = #Set Alphabet_n = 2^ℶ_n = ℶ_(n+1).
- (f) #(ℤ → ℂ_p) = 𝔠^ℵ₀ = 𝔠 = ℶ_1, and A_inf injects into ℤ → ℂ_p as in (c).

*Needs:* HyperfiniteLengthCategories 1.1; PressureLawsAndTaggedPackets §1.4; DeligneWeightsAndPurity §§0.5 and 0.20; Mathlib `Cardinal.beth`, `Cardinal.beth_zero`, `Cardinal.beth_add_one`, `Cardinal.mk_set`, `Cardinal.cantor`, `Cardinal.mk_nat`, `Cardinal.mk_real`, `Cardinal.mk_le_aleph0`, `Cardinal.add_le_of_le`, `Cardinal.mul_le_of_le`, `Cardinal.mk_sigma`, `Cardinal.sum_le_sum`, `Cardinal.mk_list_le_max`, `Cardinal.mk_le_of_surjective`, `Cardinal.mk_le_of_injective`, `Cardinal.power_le_power_left`, `Cardinal.mk_arrow`, `Cardinal.continuum_power_aleph0`, `Function.graph_injective`, `PadicComplex`.

Locators: OAI26lib FQ/ShelfSpace.lean (Space, Space.mono', Space.infinite, Space.mono, Space.countable, Space.real_one, Space.real, Space.sum, Space.prod, Space.sigma, Space.surj, Space.inj, Space.subtype, Space.list, Space.multiset, Space.set, Space.arrow) and FQ/GhostSpace.lean (Space.cp, Space.ainf), for types of the lowest universe; the library counts levels by iterated power sets of ℕ and does not use the name ℶ_n. Clauses (d), (e) and (f) are written here. DeligneWeightsAndPurity §0.20 states clause (v) and its companions (vi) and (vii) in a generality the library does not state; RC/EC/Extend.lean has their cases mk_Cp (#ℂ_p = 𝔠), extend_pair_inj (clause (vi) for a countable K and κ = 𝔠) and exists_of_fixed (clause (vii) for a countable k and L = ℂ), used by the collection outside this roadmap. OAI26TSF §10.2.1 (p. 277) places its data in fixed levels of the cumulative hierarchy below a limit level.

*Status:* T1.

**Checks.**

- *Level 0 is countability.* A type has level 0 exactly when it is countable, and ℝ has no level 0, as #ℝ = 2^ℵ₀ > ℵ₀.
- *Set raises the level.* Set ℝ has level 2 and not level 1, since 2^𝔠 > 𝔠: the clause for Set α in (b) cannot keep the level.
- *The rule for maps is an upper bound.* ℕ → ℝ has level 1, as 𝔠^ℵ₀ = 𝔠, although (b) gives level 2 only; likewise A_inf has level 1 by (f), below the level 2 of (c).
- *Lists need the ℵ₀.* List (Fin 1) is countably infinite: the bound #List α ≤ max(ℵ₀, #α) is attained at ℵ₀, and a rule #List α ≤ #α would make it finite.
- *The beth numbers, computed.* (e) at n = 0 and n = 1 reads ℵ₀ = #ℕ and 2^ℵ₀ = #Set ℕ = #ℝ.

### 1.2 Admitted reads, qualified tests, narrow codes

Let P be ports (PressureLawsAndTaggedPackets §1.6) and book a predicate on the probe labels of P.

(a) A read is *admitted* if it is exact, or a probe whose label satisfies book; a test is *exact* if every read of it is exact (the test 0 and every ex(d, f) are exact), and *qualified* if every read of it is admitted. Prove: the test 0 and every exact test are qualified; t + u is qualified if and only if t and u are; pull-backs, retimings, shifts and finite sums of qualified tests are qualified.

(b) A *spine* of book consists of a type Key of level of cardinality 6, a map lab from Key to labels whose range contains every label satisfying book, and, for each i ∈ Key, the condition that the value group of lab(i) has level 6. The *dry spine* has Key empty; it is a spine of every book on ports without labels, such as the ports of the cold mode. A *line* on a type Ω is a depth d ∈ ℝ together with either a map φ : Ω → Set Ω, or a pair (i, φ) of i ∈ Key and φ from Ω to the value group of lab(i). Its *test* is the exact read (d, φ), respectively the probe (d, lab(i), φ); the *rendering* of a list of lines is the sum of their tests. For finite Ω the lines on Ω have level 7.

(c) Every admitted read r has a line whose test T has T ≤ {r} and {r} ≤ T. Every qualified test t has a list of lines whose rendering R has R ≤ t and t ≤ R.

(d) For a clock K, a *book* assigns to each place v a predicate book(v) on the labels of the ports of v; admits(book, none) holds of every label, and admits(book, v) = book(v). *Spines of a book* are a spine of book(v) for every place v; the spine of the cold mode is the dry one. For alphabets α(w), w ∈ W, the context of a family f : Fin n → W has the slot list (Fin n, f) and the symbols Ω = Π_i α(f(i)). A *code* is a tuple (n, f, a mode, starts Fin n → ℝ, a list of lines on the symbols Ω of the context of f, for the spine of the mode), and render(code) is the query (the context of f, the mode, the starts, the rendering of the list). If every α(w) is finite and W has level 6, codes have level 7.

(e) Given spines of the book, for every query q over α with clock K whose test is qualified for admits(book, mode of q), some code c has p(q) = p(render c) for every table p with Invariant(p) (SimultaneousFeasibilityOfPrices §1.3(b)).

Route.
- (a) Each clause is a statement about all reads of a test: pull-back, retiming and shifting change maps and depths, not labels.
- (b) Level 7 by 1.1(b): for finite Ω the maps Ω → Set Ω are finitely many, Key has level 6, and maps from a finite Ω to a value group of level 6 have level 7.
- (c) An exact read (d, f) and the exact read (d, x ↦ {y : f(y) = f(x)}) induce the same partition of Ω, so each determines the other at depth d, and ex(d, f) ≤ T exactly when T determines f at depth d (PressureLawsAndTaggedPacketsPartIV §1.1(o)). A probe read with an admitted label ℓ is the test of the line (i, φ) for some i with lab(i) = ℓ, which exists as ℓ satisfies book. For tests, induct on the multiset of reads, using that S ≤ U and T ≤ V give S + T ≤ U + V.
- (d) Level 7 by 1.1(b), from the levels of ℕ, of maps Fin n → W, of the finitely many modes, of maps Fin n → ℝ and of lists of lines.
- (e) Enumerate the slot indices of the context of q by a bijection a : Fin n ≃ I. The context of the family slot∘a is a reindexing of the context of q (SimultaneousFeasibilityOfPrices §1.3(a)). Pull the test of q back along the induced bijection of symbols (still qualified by (a)) and take, by (c), a list l with render(l) ≤ t′ ≤ render(l). Put c = (n, slot∘a, mode, starts∘a, l). For invariant p, p(q) equals p at the reindexed query by the second clause of Invariant, and that equals p(render c) by its first clause applied in both directions.

*Needs:* §1.1; PressureLawsAndTaggedPackets §1.6; PressureLawsAndTaggedPacketsPartIV §1.1; SimultaneousFeasibilityOfPrices §§1.1 and 1.3.

Locators: OAI26lib FQ/Frame.lean (Admits, Qualified, Book, admits), FQ/Qualified.lean (Qualified.zero, Qualified.exact, Qualified.add_iff, Qualified.pull, Qualified.retime, Qualified.shift, Qualified.sum) and FQ/Narrow.lean (Spine, Spine.dry, Spine.Line, Spine.space_line, Spine.render, Spine.covers_read, Spine.covers_test, Spines, Spines.Code, Spines.space, Spines.render, Spines.covers).

*Status:* T1.

**Checks.**

- *The empty book.* For the book false everywhere the qualified tests are the exact tests, and a spine with Key empty is a spine of it; a probe read is admitted for book exactly when book holds of its label.
- *A line through fibres.* On Ω = {0, 1, 2} with f the parity map (0, 2 ↦ 0 and 1 ↦ 1), the fibre map sends 0 and 2 to {0, 2} and 1 to {1}; ex(d, fibre map) and ex(d, f) determine each other at depth d, so T ≤ {r} ≤ T in (c) although the two maps have different codomains (Set Ω and {0, 1}).
- *(e) needs Invariant.* Tables carry no laws (SimultaneousFeasibilityOfPrices §1.1(d)). The table equal to 0 at the queries render(c) and to 1 elsewhere violates the second clause of Invariant, and at a qualified query q whose context is not the context of a family Fin n → W it takes the value 1, while every code c gives p(render c) = 0.

### 1.3 Price readers and frames

Fix a palette P (SimultaneousFeasibilityOfPrices §1.6(c)), an extra E and a book b for its clock (1.2(d)). A ticket is *requested* unless it is add(j) (SimultaneousFeasibilityOfPrices §1.7(g)–(h)) and some block of the joint j has a test that is not qualified for admits(b, mode of j).

(a) A *price reader* of (P, E, b) consists of a table table(w) on the queries of the token catalog and heights fee(w) on tokens, for every world w of oracle tickets (HyperfiniteLengthCategoriesPartV §1.1(a)), with Blanket(table(w)) and Cap(fee(w)) for every w, and, for every requested ticket t, an oracle ticket x such that Holds(E, table(w), fee(w), t) at every world w with card w ≤ M and x ∈ w. Its readers (HyperfiniteLengthCategoriesPartV §1.1(a)) are quote(u)(w) = table(w)(u) for queries u of the token catalog, spend(t)(w) = fee(w)(t) for tokens t, and fresh(u) = quote(offer(u)) for queries u of the catalog of P (SimultaneousFeasibilityOfPrices §1.2(c)).

(b) Every quote(u) and every spend(t) is *capped*: bounded in absolute value by a real number independent of w. Precisely, |quote(u)(w)| ≤ d·M^20 with d = max(0, the absolute values of the starts of u, the depths of the reads of the test of u), and 0 ≤ spend(t)(w) ≤ Γ^3·vol(t), at every world w.

(c) A *frame* consists of a palette P with an extra E, countably many keys, a book b, a price reader of (P, E, b), a real depth D with 0 ≤ D ≤ B, a type of labels, a finite set of labels (the *marks*) and for each label p a finite set group(p) of places, such that Σ_(v∈group(p)) wt(v) = 1 for every mark p and group(p), group(q) are disjoint for distinct marks p, q. A world w is *good* for the frame if Prices(E, ∅, table(w)) holds for the empty menu ∅ (SimultaneousFeasibilityOfPrices §1.7(c)).

Route (T1). (b) The block of u satisfies Clamp(·, d) for that d, and Blanket bounds |cost| by d·M^20 at every mode (SimultaneousFeasibilityOfPrices §1.7(b)); Cap (SimultaneousFeasibilityOfPrices §1.7(f)) gives the bounds on spend.

*Needs:* §1.2; SimultaneousFeasibilityOfPrices §§1.1, 1.2, 1.4, 1.5, 1.6 and 1.7; HyperfiniteLengthCategoriesPartV 1.1; SimultaneousFeasibilityOfPrices §1.3 (for the first Check only).

Locators: OAI26lib FQ/Frame.lean (Requested, Reader, Reader.quote, Reader.spend, Reader.fresh, Reader.ask, Frame), FQ/Good.lean (Frame.Good) and FQ/Bounded.lean (Capped, Reader.quote_capped, Reader.fresh_capped, Reader.spend_capped). OAI26TSF §10.2.1, after Definition 10.11 "Tests at a volume unit" (p. 278), lets a raw answer function supply internal real representatives, and §10.3 (p. 290) takes the local answer function of §7.3.2 (Definition 7.5, p. 130); the price reader is the library's object for it.

*Status:* definitions; (b) T1.

**Checks.**

- *The empty query.* For the query with empty context and the test 0, d = 0, and (b) gives quote = 0 at every world: Blanket forces the value 0 there, in accordance with the zero law of LocalCore (SimultaneousFeasibilityOfPrices §1.3(c)).
- *Heights of volume 0.* A token of volume 0 has spend 0 at every world, as 0 ≤ spend ≤ Γ^3·0.
- *Requested tickets.* Menu, cut and trade tickets are always requested; add(j) is requested for every book when the blocks of j have exact tests only, and not when a block has a probe whose label fails b(v) at the mode v of j.
- *A frame without marks.* With no marks, the conditions on weights and disjointness are void, and every finite group(p) is allowed off the marks.

### 1.4 Existence of price readers

Let P be a palette with countably many keys whose auxiliaries form a type of level of cardinality 6, E an extra, and b a book with spines (1.2(d)). Suppose that the contract of (P, E) holds (SimultaneousFeasibilityOfPrices §1.7(h)). Then a price reader of (P, E, b) exists.

(a) The tokens of a catalog with countably many keys are countable, and so are the menus of P.

(b) A *state* is a table p with Blanket(p) and heights h with Cap(h); it *wins* a ticket t if Holds(E, p, h, t). The *digest* of a state is the triple (the map code ↦ p(render code) on the codes of 1.2(d) for the slots of the token catalog; h; the set of menus won). Digests have level 8, and two states with the same digest win the same requested tickets.

Route (T1).
- (a) By induction on n, the tokens of depth < n form a countable set. A token of depth < n + 1 is a seed, indexed by the countably many keys, or one of the two children of a fork whose arguments have depth < n; such a child is given by countable data: a natural m, a map from Fin m to tokens of depth < n, two codes of shapes (SimultaneousFeasibilityOfPrices §1.1(a): a natural with a colour for each slot), one of the finitely many isomorphisms between finite signal groups, and a bit (SimultaneousFeasibilityOfPrices §1.2(a)). A menu is determined by its finite set of tokens.
- (b) The slots of the token catalog (tokens and auxiliaries) have level 6, so codes have level 7 (1.2(d)); maps from codes to ℝ, maps from tokens to ℝ and sets of menus have level 8 (1.1). Equal digests: for a query with qualified test, 1.2(e) with the invariance in Blanket gives equal table values. ent, rkey, diff, proj, rebate, minusK, minusI, the ask of a coupon and cost on blocks with exact tests are table values at queries with exact tests (SimultaneousFeasibilityOfPrices §§1.4(c) and 1.6(b)), so Cut and the payoff of every trade agree, and Adds(p, j) agrees for a requested add(j), whose block tests and product test (a sum of pull-backs) are qualified; Honest agrees as the heights agree; a menu is won exactly when it lies in the third component.
- *Main statement.* Let screen(t) be the set of digests of the states winning t. Sets of digests form a type of level 9, hence of level 32 (1.1(a)–(b)), so an injection enc of them into Alphabet_32 exists. Put post(t) = enc(screen(t)), an oracle ticket, and pre(i) = some ticket t with post(t) = i if there is one, any ticket otherwise (Mathlib `Function.invFun`; tickets exist, for instance the ticket of the empty menu). For a world w with card w ≤ M, the contract at {pre(i) : i ∈ w}, a set of at most M tickets, gives a state x_w winning every pre(i) with i ∈ w; for other w the contract at ∅ gives some state x_w. Put table(w) and fee(w) equal to those of x_w, and for requested t put x = post(t). If card w ≤ M and post(t) ∈ w, then x_w wins pre(post(t)); post(pre(post(t))) = post(t) (Mathlib `Function.invFun_eq`) and enc is injective, so screen(pre(post(t))) = screen(t); hence the digest of x_w is that of some y winning t, and x_w wins t by (b).

*Needs:* §§1.1, 1.2 and 1.3; SimultaneousFeasibilityOfPrices §§1.1, 1.2, 1.4, 1.6 and 1.7; HyperfiniteLengthCategoriesPartV 1.1; Mathlib `Function.invFun`, `Function.invFun_eq`.

Locators: OAI26lib FQ/Countable.lean (the countability of tokens and menus), FQ/Digest.lean (State, wins, Data, digest, space, Same, query, winning) and FQ/Reader.lean (exists_reader).

*Status:* T1.

**Checks.**

- *The levels, computed.* Codes have level 7, digests level 8 and sets of digests level 9 ≤ 32. With auxiliaries of level n ≥ 6 the same count gives n + 3, so the route works whenever n ≤ 29; the constant 6 is the family's.
- *The contract at the empty set.* For a world of more than M tickets the reader uses the contract at ∅, which asks only for a blanket table and capped heights, and 1.3(a) asks no ticket to hold at such a world. Some tickets hold there all the same: for a joint j with no blocks, the product block has empty context, no starts and test 0, so Blanket with d = 0 makes its cost 0, and Adds(p, j) reads |0 − 0| = 0 ≤ 1/M at every blanket table p.
- *pre is not a section.* If two tickets t ≠ t′ have the same screen, then post(t) = post(t′) and pre(post(t)) is one of them; the route uses only post(pre(post(t))) = post(t), not pre(post(t)) = t, and does not need pre(post(t)) to be requested.

### Examples

The levels of ℕ, ℝ, ℂ_p, A_inf, Set ℝ and ℕ → ℝ (1.1); the empty book and the line through the fibres of the parity map (1.2); the empty query and a frame without marks (1.3).

### Dependencies

1.1 needs HyperfiniteLengthCategories 1.1, PressureLawsAndTaggedPackets §1.4 and DeligneWeightsAndPurity §§0.5 and 0.20; its clause (d) needs Mathlib only, and its clause (e) needs Mathlib and the alphabets. 1.2 needs 1.1, PressureLawsAndTaggedPackets §1.6, PressureLawsAndTaggedPacketsPartIV §1.1 and SimultaneousFeasibilityOfPrices §§1.1 and 1.3. 1.3 needs 1.2, HyperfiniteLengthCategoriesPartV 1.1 and SimultaneousFeasibilityOfPrices §§1.1, 1.2, 1.4, 1.5, 1.6 and 1.7, and SimultaneousFeasibilityOfPrices §1.3 for its first Check. 1.4 needs 1.1–1.3, HyperfiniteLengthCategoriesPartV 1.1 and SimultaneousFeasibilityOfPrices §§1.1, 1.2, 1.4, 1.6 and 1.7.

## Layer 2: inputs and evaluation

An input fixes an internal frame, a scale and a depth budget; its good worlds are those at which the frame's table satisfies the local price laws. This layer derives the sizes of the scale's numbers at an input and evaluates bounded readers by an observer against good worlds.

### 2.5 Inputs

An *input* z consists of:
- the proposition ready (HyperfiniteLengthCategoriesPartV §1.2(d), at the collection's parameter triple);
- an internal frame f ∈ Frameˢ (HyperfiniteLengthCategories §2.4(c));
- a scale G (HyperfiniteLengthCategoriesPartII §1.2(b));
- A ∈ ℝˢ with 1 ≤ A ≺ J;
- the inequality width ≤ M (width as in HyperfiniteLengthCategoriesPartV §1.1(c));
- L moderate at G;
- 1 ≺_v(G) Γ, that is, Γ is not moderate at G;
- the internal set of marks light at G (HyperfiniteLengthCategoriesPartII §4.12(a));
- the internal type of places testable (HyperfiniteLengthCategories §3.8(b)).

Here J, l, Γ, M, B, L are the transfers ★ of the numbers of the scale of the palette of f, D = ★(depth of f) and d = ★(disc); the grid g, the places, the labels, the marks and the sample space Ω of the roll (SimultaneousFeasibilityOfPrices §1.6(a)) are the transfers at f.

**Statement.** (a) 1 ≺ J and 0 ≤ J ≤ l ≤ L. (b) 0 ≤ Γ ≤ M. (c) 1 ≤ B and 0 ≤ D ≤ B ≤ l. (d) d = 1/l.

Route (T1). Transfer (HyperfiniteLengthCategories §2.5) of the inequalities of a scale (SimultaneousFeasibilityOfPrices §1.5(a): J ≤ l, l^32 ≤ L, Γ^64 ≤ M, 1 ≤ B ≤ l, disc = 1/l) and of 0 ≤ depth ≤ B (1.3(c)); J ≥ 0 and Γ ≥ 0 as transfers of naturals. 1 ≺ J: if J ≼ 1, then 1 ≤ A gives J ≼ A, against A ≺ J (HyperfiniteLengthCategoriesPartII §1.1(b)). As 1 ≺ J and J ≥ 0, J > 1, so l ≥ J > 1 and l ≤ l^32 ≤ L. As 1 ≺_v(G) Γ and Γ ≥ 0, Γ > 1 and Γ ≤ Γ^64 ≤ M.

*Needs:* §1.3; SimultaneousFeasibilityOfPrices §§1.1, 1.5 and 1.6; HyperfiniteLengthCategories 2.4; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategoriesPartII 1.1; HyperfiniteLengthCategoriesPartII 1.2; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartV 1.1; HyperfiniteLengthCategoriesPartV 1.2.

Locators: OAI26lib FQ/Input.lean (Input, the derived objects g, loc, P, marks, Ω, J, l, Gbig, M, B, L, D, d, age_size, j_size, g_size, d_size, d_eq). OAI26TSF §10.2.1 (p. 277) works in the residue field at one fixed infinite scale; the library's input carries its scale G and a depth budget A.

*Status:* T1.

**Checks.**

- *1 ≺ J is derived.* The input asks 1 ≤ A ≺ J; were J finite, J ≼ 1 ≤ A would give J ≼ A. With A = 1 the hypothesis is 1 ≺ J itself.
- *The scale of an input is above ⊥.* L ≥ l ≥ J is infinite and moderate at G, and the infinite elements are not moderate at ⊥, so G > ⊥.
- *The discount.* d = 1/l is infinitesimal (l ≥ J infinite) and not tiny at G (l ≤ L moderate at G), so res d is a positive infinitesimal of R_G: res d ≤ res(1/n) = 1/n for every standard n ≥ 1 by monotonicity of res on moderate elements, and res d ≠ 0.

### 2.6 Good worlds and evaluation

For an input z: the tickets of z are the internal tickets of f; t is *needed* if ★(t is requested) (1.3); Done(t, w) = ★(Holds(E, table(w), fee(w), t)) for internal worlds w; and w is *good* if ★(w is good for f) (1.3(c)). Then w is good if and only if Done(the ticket of the empty menu, w), and the ticket of the empty menu is needed. Let ω be an eye and f, g bounded internal readers (HyperfiniteLengthCategoriesPartV §1.4(c)).

(a) For needed t, some fitting internal set s of oracle tickets has Done(t, w) at every w with Good(s, w).

(b) For needed t, some w has Done(t, w) and ω.eval f ≤ₐ f(w).

(c) For needed t: if f(w) ≤ₐ g(w) whenever Done(t, w), then ω.eval f ≤ₐ ω.eval g; in particular this holds if f(w) ≤ₐ g(w) at every good w.

(d) Some good w has ω.eval f ≤ₐ f(w), and some good w has f(w) ≤ₐ ω.eval f. For c ∈ ℝˢ: if f(w) ≤ₐ c at every good w, then ω.eval f ≤ₐ c; and if c ≤ₐ f(w) at every good w, then c ≤ₐ ω.eval f.

(e) *General form.* Let (ν, ρ, γ) be a parameter triple (HyperfiniteLengthCategoriesPartV §1.1(c)) with ν ≤ M, let full be a proposition that holds, and let ω be an observer with fullness full for that triple (HyperfiniteLengthCategoriesPartV §1.2(a)). Then (a) holds with Good(s, w) read at ν, and (b), (c) and (d) hold for ω. The statements (b)–(d) for an eye are the case of the collection's triple, ν = width ≤ M (2.5) and full = ready, a field of z.

Route (T1).
- The equivalence: being good is Prices at the empty menu, which is Holds at the ticket menu(∅) (SimultaneousFeasibilityOfPrices §1.7(h)), transferred.
- (a) Transfer the clause of the price reader of f: an internal oracle ticket x with Done(t, w) whenever card w ≤ M and x ∈ w. Good({x}, w) gives card w ≤ width ≤ M (2.5) and x ∈ w, and internal singletons fit (HyperfiniteLengthCategoriesPartV §1.1(d)).
- (b) Take s from (a) and put c = ω.eval f − 1/M. Suppose f(w) ≤ c at every w with Done(t, w). Then f ≤ c on the w with Good(s, w); the fullness of ω holds, so monotonicity on a fitting s (HyperfiniteLengthCategoriesPartV §1.4(d)) with the constant reader c (HyperfiniteLengthCategoriesPartV §1.4(b)) gives ω.eval f ≤ c = ω.eval f − 1/M, which is false as M > 0. So some w has Done(t, w) and ω.eval f − f(w) < 1/M. Since 1 ≺_v(G) Γ and 0 < Γ ≤ M (2.5), M > v(G)^n for every standard n, so 0 < 1/M < v(G)^(−n): 1/M is tiny at G, and ω.eval f ≤ₐ f(w).
- (c) Apply (b) to the bounded reader f − g: some w with Done(t, w) has ω.eval f − ω.eval g = ω.eval(f − g) ≤ₐ f(w) − g(w) ≤ₐ 0 (linearity, HyperfiniteLengthCategoriesPartV §1.4(b); ≤ₐ is a preorder compatible with sums, HyperfiniteLengthCategoriesPartII §1.1(b)).
- (d) (b) and (c) at the ticket of the empty menu; the second clause by (b) for −f; then compose with the hypothesis by transitivity of ≤ₐ.
- (e) The routes of (b)–(d) use the eye only through the monotonicity of HyperfiniteLengthCategoriesPartV §1.4(d), which needs that the fullness hold, and use width only through width ≤ M in (a); with ν ≤ M in place of width ≤ M, Good({x}, w) gives card w ≤ ν ≤ M.

*Needs:* §§1.3 and 2.5; SimultaneousFeasibilityOfPrices §1.7; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategoriesPartII 1.1; HyperfiniteLengthCategoriesPartII 1.2; HyperfiniteLengthCategoriesPartV 1.1; HyperfiniteLengthCategoriesPartV 1.2; HyperfiniteLengthCategoriesPartV 1.4; SimultaneousFeasibilityOfPrices §1.5 (for the second Check only).

Locators: OAI26lib FQ/Good.lean (Frame.smallMenu, Frame.Good, Input.Tickets, Input.Needs, Input.Done, Input.Good, Input.emptyTicket, good_iff, needs_empty, honored, optimistic_on, eval_on, eval_mono, optimistic, pessimistic, eval_le, le_eval). The library states (b)–(d) for every eye of type Oracle.Eye and uses the input's field ready only to discharge the fullness; clause (e) is written here. OAI26TSF §10.2.1, after Definition 10.11 (p. 278), asks answers on families of queries to have internal representatives; the library compares one eye with the good worlds.

*Status:* T1.

**Checks.**

- *A good world is produced, not assumed.* No hypothesis asks for a good world; (d) produces one, through the contradiction in the route of (b).
- *1/M is tiny.* M ≥ Γ > v(G)^n for every standard n, so 1/M < v(G)^(−n). That 1/M is infinitesimal needs no field of this kind: M ≥ Γ ≥ L ≥ l ≥ J (SimultaneousFeasibilityOfPrices §1.5(a)–(b), transferred) and J is infinite (2.5). What 1 ≺_v(G) Γ adds is tininess at G. Without it, G could be the scale of M (HyperfiniteLengthCategoriesPartII §1.2(b), when M is below the horizon), at which L, being at most M, is moderate as an input asks; then 1/M ≥ v(G)^(−n) for some standard n, so 1/M is not tiny at G, and (b) would give ω.eval f < f(w) + 1/M only.
- *The fullness is needed.* Evaluation at the empty world, f ↦ f(blank), is an observer with fullness False (HyperfiniteLengthCategoriesPartV §1.2, Checks). For the bounded internal reader equal to 0 at the worlds w with Done(t, w) and to 1 elsewhere, (b) would assert 1 ≤ₐ 0 whenever Done(t, blank) fails; so (b)–(d) need the observer's fullness to hold, as (e) asks.

### Examples

The tickets of the empty menu, needed at every input (2.6); the discount d = 1/l, a positive infinitesimal of R_G after residue (2.5).

### Dependencies

2.5 needs 1.3, SimultaneousFeasibilityOfPrices §§1.1, 1.5 and 1.6, HyperfiniteLengthCategories 2.4, HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategories 3.8, HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 1.2, HyperfiniteLengthCategoriesPartII 4.12, HyperfiniteLengthCategoriesPartV 1.1 and HyperfiniteLengthCategoriesPartV 1.2. 2.6 needs 1.3, 2.5, SimultaneousFeasibilityOfPrices §1.7, HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 1.2, HyperfiniteLengthCategoriesPartV 1.1, HyperfiniteLengthCategoriesPartV 1.2 and HyperfiniteLengthCategoriesPartV 1.4, and SimultaneousFeasibilityOfPrices §1.5 for its second Check.

## Layer 3: registers, signature, bundles, namings and commands

Fix an input z. This layer turns the internal shapes of moderate volume into the wires of a signature at G, gives bundles of the catalog their capacity, posted cost and entropy readers, and defines namings and the commands whose metered prices the plant of Layer 5 reads off as observation zones.

### 3.7 Registers and arrows

The *shapes* of z are the internal shapes of g (SimultaneousFeasibilityOfPrices §1.1(a)), with vol transferred. A shape is *active* if its volume is moderate at G; a *register* (the manuscript's active register) is an active shape. Map(a, b) is the internal type of Hom(a, b), an abelian group by transfer. The *empty register* is the transfer of the empty shape; pair(a, b) is the internal product shape a × b, a register as vol(a × b) = vol a + vol b. focus(a) = a if a is active, and the empty register otherwise. For an internal family w : I →ᵢ shapes, pi₀(w) = ★(Π_i w(i)) if I is internally finite, and the empty shape otherwise. For a family w of registers, skeleton(w) is the internal family packed from their shapes (HyperfiniteLengthCategories §4.12(a)), and many(w) = focus(pi₀(skeleton w)).

**Statement.**

(a) If I is small at G and every w(i) is active, pi₀(w) is active.

(b) If I is small at G and w is a legal family of registers, then I is internally finite and many(w) = pi₀(skeleton w), the transfer of the product of the packed family.

(c) many (as a function of an index type small at G), Map, vol, pair, 0, +, − and subtraction of arrows are legal; a legal family of registers over a testable I is the family of an internal family of active shapes.

Route (T1).
- (a) vol(pi₀ w) = hsum_i vol(w(i)), by additivity of vol on indexed products (SimultaneousFeasibilityOfPrices §1.1(a)) transferred, I being internally finite. i ↦ vol(w(i)) is legal with moderate values, so for I small at G its hyper sum is =ₐ val of the residue sum Σ_i res vol(w(i)) (HyperfiniteLengthCategoriesPartII §4.12(b)); val of an element of R_G is moderate (HyperfiniteLengthCategoriesPartII §2.6(a)), and tiny elements are moderate and moderate ones closed under sums (HyperfiniteLengthCategoriesPartII §1.2(d)), so vol(pi₀ w) is moderate.
- (b) Small types are internally finite and testable (HyperfiniteLengthCategoriesPartII §2.7(d)); over a testable index the pack of a legal family has the family's values (HyperfiniteLengthCategories §4.12(a)); by (a), focus is the identity there.
- (c) The closure rules of legality (HyperfiniteLengthCategories §§4.11 and 4.12(b)), many through (b); for the last clause take the skeleton.

*Needs:* §2.5; SimultaneousFeasibilityOfPrices §1.1; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategories 3.6; HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategories 4.11; HyperfiniteLengthCategories 4.12; HyperfiniteLengthCategoriesPartII 1.2; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartII 2.7; HyperfiniteLengthCategoriesPartII 4.10; HyperfiniteLengthCategoriesPartII 4.12.

Locators: OAI26lib FQ/Carrier.lean (shapes, vol, Active, Reg, Map, sz, sz_mod, empty, pairShape, pair, focus, focus_base, pi₀, pi_active, skeleton, skeleton_apply, many, many_base, legal_many, legal_map, legal_vol, legal_pair, legal_add, legal_zero, legal_sub, legal_neg, reg, unpack). OAI26TSF Definition 10.9 "Active registers" (p. 278) calls a shape of volume v active at a unit V if v/V is moderate; the library has no unit, and activity is moderateness at G.

*Status:* T1.

**Checks.**

- *The empty index.* For I empty, pi₀(w) is the empty product, of volume 0, and active.
- *Activity is a condition.* A shape of volume Γ, which is not moderate at G (2.5), is not a register, and focus sends it to the empty register.
- *Products need internally finite index types.* For I = ℕˢ, which is not internally finite, pi₀(w) is the empty shape whatever w is, so many of the constant family of any register is the empty register; this is why (a), (b) and the signature of 3.8 ask for index types small at G.
- *pair, computed.* For registers of volumes v and v′, pair(a, b) has volume v + v′, moderate as a sum of moderate elements.

### 3.8 The register signature

For an index type I (small at G in every statement below) and a family w of registers: eval_i : many(w) → w(i), single_i : w(i) → many(w), tuple(f) : a → many(w) for arrows f_i : a → w(i), diag : a → many(i ↦ a), and subtotal_p : many(i ↦ a) → a for an internal predicate p on I, are the transfers of Mathlib's `LinearMap.proj`, `LinearMap.single`, `LinearMap.pi`, `LinearMap.pi` of the constant family of identities, and the finite sum Σ_i (proj_i if p(i), else 0), each taken as an arrow of the registers when the types agree and 0 otherwise. The *knobs* of z are: wires the registers; arrows Map; arity "small at G"; product pair; identity, composition, pairing, fst, snd, inl and inr the transfers of `LinearMap.id`, `LinearMap.comp`, `LinearMap.prod`, `LinearMap.fst`, `LinearMap.snd`, `LinearMap.inl` and `LinearMap.inr`; the product wire many; and tuple, eval, diag, single and subtotal as above. Registers carry the law of a subtype of the internal type of shapes, and each Map(a, b) that of an internal type, so every register and every arrow is legal; the type of index types carries the law box into the space of tagged internal values, and every index type is legal (HyperfiniteLengthCategories §§3.6(d), 4.9(c) and 4.10(a)).

**Statement.** The knobs of z are coherent (HyperfiniteLengthCategoriesPartIII §1.2(b)); with arity "small at G" they form a signature sig(z) at G (HyperfiniteLengthCategoriesPartIII §1.2(c)).

Route (T1).
- *Legality.* Every operation is given by ★ from its arguments, from skeleton(w) and, for tuple, from the packed family of the boxes of the f_i; packs of plots are plots (HyperfiniteLengthCategories §4.12(b)), and families given by ★ from plots are plots (HyperfiniteLengthCategories §4.11(a)); pair, many and the group operations are legal by 3.7(c).
- *Identities without families* (fst∘inl = id, fst∘inr = 0, snd∘inl = 0, snd∘inr = id, inl∘fst + inr∘snd = id, fst∘⟨f, g⟩ = f, snd∘⟨f, g⟩ = g): transfer (HyperfiniteLengthCategories §2.5) of Mathlib's identities for `LinearMap.fst`, `LinearMap.snd`, `LinearMap.inl`, `LinearMap.inr` and `LinearMap.prod`, the signal group of a × b being the product.
- *Identities with families.* I is small, hence testable (HyperfiniteLengthCategoriesPartII §2.7(d)). A legal family W of registers is the family of an internal family (3.7(c)), and a constant family is legal, every register being legal. By 3.7(b), I is internally finite and many(W) is the transfer of Π_i W(i), whose signal group is the product of the signal groups, so the types agree and eval, single, tuple, diag and subtotal_p are the transfers of proj, single, pi, pi(id) and Σ_(j∈p) proj_j. A legal family f of arrows is the evaluation of an internal section (HyperfiniteLengthCategories §4.12(c)), so the packed family in tuple(f) has the values box(f_i). The eight identities are then transfers of identities of linear maps over a finite index type: proj_i∘pi(id) = id; an empty sum is 0; Σ_(j∈p∪{i}) proj_j = proj_i + Σ_(j∈p) proj_j for i ∉ p; proj_i∘pi(f) = f_i; proj_i∘single_i = id; proj_j∘single_i = 0 for j ≠ i; (Σ_j proj_j)∘single_i = id; and f∘Σ_j proj_j = (Σ_j proj_j)∘pi(j ↦ f∘proj_j), which is f∘codiag = codiag∘block(i ↦ f).

*Needs:* §3.7; SimultaneousFeasibilityOfPrices §1.1; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategories 3.6; HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategories 4.10; HyperfiniteLengthCategories 4.11; HyperfiniteLengthCategories 4.12; HyperfiniteLengthCategoriesPartII 2.7; HyperfiniteLengthCategoriesPartIII 1.2; Mathlib `LinearMap.proj`, `LinearMap.single`, `LinearMap.pi`, `LinearMap.id`, `LinearMap.comp`, `LinearMap.prod`, `LinearMap.fst`, `LinearMap.snd`, `LinearMap.inl`, `LinearMap.inr`.

Locators: OAI26lib FQ/Ops.lean (want, eval, single, tuple, diag, subtotal, legal_eval, legal_single, legal_tuple, legal_diag, legal_subtotal, knobs), FQ/Wire.lean (packs, the Coherent instance of knobs, sig) and FQ/IndexLaw.lean (indexLaw, indexAllLegal). Comparison: HyperfiniteLengthCategoriesPartIII §1.3 builds the ordinary signature on internal abelian groups with testable arities by the same transfers of Mathlib's additive homomorphisms; here the wires are active shapes, the arrows are 𝕜-linear maps of signals and the arities are the small types. OAI26TSF Definition 10.9 (p. 278) lets internal matrices act within each wire type; Theorem 10.14 (p. 280) states that, for moderate internal lists, both families of component arrows of a sum are legal and obey the Kronecker identities; the paragraph after it (p. 280) identifies, through the coordinate matrices, the concatenation of a moderate list of registers with their direct sum.

*Status:* T1.

**Checks.**

- *subtotal, computed.* For I = [2], p the predicate {0} and a register a with at least one slot, so that its signal group Sig(a) is nonzero (the modulus of the grid is > 1), subtotal_p(x_0, x_1) = x_0 and codiag(x_0, x_1) = x_0 + x_1; the identity subtotal_(p+1) = eval_1 + subtotal_p reads x_0 + x_1 = x_1 + x_0. The plausible rule subtotal_(p+i) = subtotal_p would give codiag = subtotal_∅ = 0, contradicting codiag∘single_0 = id, which is not 0 on Sig(a). At a register without slots, such as the empty register, Sig(a) = 0, every arrow into it is 0, and the two rules cannot be told apart.
- *Why the arities are small.* For the internally infinite ℕˢ, many(i ↦ a) is the empty register, so eval_0 = 0 and eval_0∘diag = id fails for a register a with Sig(a) ≠ 0: ℕˢ cannot be an arity.
- *Single and evaluation.* For I = [2], eval_0∘single_0 is the identity of w(0) and eval_1∘single_0 = 0, as coherence asks for j ≠ i.

### 3.9 Bundles, capacity, cost and entropy readers

For a frame F, bundles x on a and y on b of its catalog (SimultaneousFeasibilityOfPrices §1.4(b)) and f ∈ Hom(a, b):

(a) x *projects to* y along f if some injection i from the slot indices of y to those of x has: the key of x at i(j) is the key of y at j, and the coordinate i(j) of x at v equals the coordinate j of y at f(v), for all signals v of a and all j.

(b) The *capacity* cap(x) is the sum, over the slots of x, of the palette's rate of the key; the *posted cost* cost(x) is the sum of its cost. The *entropy reader* e(x, f) is fresh of the query (x.ctx, none, starts 0, the exact read at depth 1 of u ↦ f∘u): at each world, the table's ent of the image of the label under f (SimultaneousFeasibilityOfPrices §1.1(d)).

(c) For the input z and a register a: Ore(a) is the internal type of bundles of the catalog on a; count(x) = ★(the number of slots of x); x is *fine* if count(x) is moderate at G; prod(x, y) is the internal product bundle on pair(a, b); and cap, cost and e are transferred.

**Statement.** If x and y are fine, prod(x, y) is fine.

Route (T1). count(prod(x, y)) = count(x) + count(y), the size of a juxtaposed slot list, transferred; moderate elements are closed under sums (HyperfiniteLengthCategoriesPartII §1.2(d)).

*Needs:* §§1.3, 2.5 and 3.7; SimultaneousFeasibilityOfPrices §§1.1, 1.4 and 1.6; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategoriesPartII 1.2.

Locators: OAI26lib FQ/Ore.lean (Projects, Frame.normOre, Frame.feeOre, Frame.feeMap, Input.Ore, countOre, Fine, prodOre, fine_prodOre, the transfers normOre, feeOre, feeMap). The library calls the capacity normOre, the posted cost feeOre and the entropy reader feeMap. OAI26TSF Definition 10.13 "Capacity and flatness" (p. 279) adds the internal wire capacities of a register and divides by the unit; Definition 10.12 "Entropy of an exact read" (p. 278).

*Status:* definitions; the statement T1.

**Checks.**

- *Projection along the identity.* Every bundle projects to itself along the identity, with i the identity of its slot indices.
- *The empty bundle.* The bundle nil on the empty shape has count 0, cap 0 and cost 0, and is fine; for a single key k, cap(single k) is the rate of key(k).
- *Fineness is not inherited by halves.* If x is fine and y is not, prod(x, y) is not fine: count(prod(x, y)) − count(x) = count(y) is not moderate, and moderate elements are closed under differences.

### 3.10 Namings, commands and clearness

A *naming* of a shape a (the manuscript's naming of a variable in an abelian group, Definition 10.15) is an abelian group N with a map code : Label(a) → N and an additive map cast : N → Label(a) with cast∘code = id; so code is injective, and need not be additive. The *standard naming* has N = Label(a) and code = id. The *product* of a naming r of a and a naming s of b has N_r × N_s, code(v) = (code_r of the first components, code_s of the second), and cast coordinatewise. For a frame F, a bundle x on a and a naming r of a:

(a) joint(x, r) is fresh of the query (two copies of x.ctx juxtaposed, none, starts 0, the exact read at depth 1 of (u, u′) ↦ code(u) − code(u′)): the entropy of the difference of two independent copies.

(b) A *command* for r assigns to each place v a test t(v) at the ports of v on N; t is *valid* if every t(v) is additive, bounded by 0 (PressureLawsAndTaggedPacketsPartIV §1.1) and qualified for book(v) (1.2(a)). tap(r, f)(v) is the exact read at depth 0 of n ↦ f∘cast(n), for f ∈ Hom(a, b) applied to each component of the label; blind(r, mask)(v) is the exact read at depth 0 of cast if mask(v), and 0 otherwise; stereo(t, u) = t∘pr₁ + u∘pr₂ for the product naming. beam(x, t, v) is the query (x.ctx, v, starts 0, t(v) shifted by the frame's depth D and pulled back along code), and the *metered price* is meter(p, x, t)(w) = Σ_(v∈group(p)) wt(v)·fresh(beam(x, t, v))(w).

(c) For the input z: the internal namings of registers, their products, the internal commands with 0 and +, valid, wait(t, d) (every t(v) shifted by −d), stereo, tap, blind, flip(mask) (the complementary internal predicate on places), meter and joint are the transfers at f. x ∈ Ore(a) is *clear* for r if x is fine and ω.eval(joint(x, r)) ≤ₐ cap(x) for every eye ω.

**Statement.**

(i) For frames and, transferred, for inputs: the zero command, sums of valid commands, wait(t, d) for valid t and d ≥ 0, taps, blinds, and stereos of valid commands are valid.

(ii) e(x, f), meter(p, x, t) and joint(x, r) are bounded readers.

(iii) If x is fine and joint(x, r)(w) ≤ₐ cap(x) at every good world w (2.6), x is clear for r.

Route (T1).
- (i) *Bounded by 0*: depths ≤ 0 are kept by sums, pull-backs, and shifts by −d ≤ 0. *Qualified*: 1.2(a). *Additive*: the exact read of an additive map φ is additive, as its pull-back along (n, n′) ↦ n − n′ is the exact read of φ(n) − φ(n′), determined at its depth by the exact reads of φ∘pr₁ and φ∘pr₂ (PressureLawsAndTaggedPacketsPartIV §1.1(o)); n ↦ f∘cast(n) and cast are additive. For sums, (t + u)∘(n − n′) = t∘(n − n′) + u∘(n − n′) ≤ (t∘pr₁ + t∘pr₂) + (u∘pr₁ + u∘pr₂), as ≤ is kept by sums. A pull-back of an additive test along an additive map φ is additive, pulling the inequality back along φ × φ (pull-backs keep ≤); 0 is additive as 0 ≤ T; shifts keep ≤ and commute with pull-backs and sums, so a shifted additive test is additive.
- (ii) Each reader of the frame is capped (1.3(b); meter is a finite weighted sum of capped readers), and its transfer is bounded (HyperfiniteLengthCategoriesPartV §1.4(c)).
- (iii) 2.6(d) at every eye.

*Needs:* §§1.2, 1.3, 2.6 and 3.9; PressureLawsAndTaggedPackets §1.6; PressureLawsAndTaggedPacketsPartIV §1.1; SimultaneousFeasibilityOfPrices §§1.1 and 1.4; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategoriesPartV 1.4.

Locators: OAI26lib FQ/Voice.lean (Voice, Voice.std, Voice.prod, Frame.joint, Frame.Cmd, Frame.Valid, Frame.tap, Frame.blind, Frame.stereo, Frame.beam, Frame.meter, Input.Voices, prodVoice, Input.Cmd, Input.Valid, waitCmd, stereo, tap, blind, flip, meter, joint, Clear), FQ/Commands.lean (Frame.Valid.zero, Frame.Valid.add, Frame.Valid.shift, Frame.Valid.tap, Frame.Valid.blind, Frame.Valid.stereo and their transfers) and FQ/Bounded.lean (Capped, Frame.feeMap_capped, Frame.meter_capped, Frame.joint_capped, Input.feeMap_bounded, Input.meter_bounded, Input.joint_bounded, Input.clear_of). The library calls a naming a Voice. OAI26TSF Definition 10.13 (p. 279) defines flatness by e(x ± x′) ≤ e(x) for an independent copy x′ of x, and Definition 10.15 (p. 281) asks the naming to satisfy flatness. Difference: clearness bounds the entropy of the difference by the capacity, at every eye, and uses only x − x′.

*Status:* definitions; (i)–(iii) T1.

**Checks.**

- *A naming whose code is not additive.* For a shape with one slot, one hidden repetition and modulus 2, Label(a) = ℤ/2; N = ℤ with cast the reduction mod 2 and code(0) = 0, code(1) = 1 is a naming, and code(1 + 1) = 0 ≠ 2 = code(1) + code(1).
- *Waiting needs d ≥ 0.* For t(v) = ex(0, id), wait(t, −1) has the exact read at depth 1 and is not bounded by 0, so wait(t, d) is valid only for d ≥ 0.
- *Additivity is a condition.* On N = ℤ/3 the exact read of the indicator of 0 is not additive (PressureLawsAndTaggedPacketsPartIV §1.1, Checks), so a command made of it is not valid, while ex(0, id) is.
- *The extreme blinds.* blind(r, mask) with mask empty is the zero command, and with mask full it is the exact read of cast at every place; flip exchanges the two.

### Examples

The standard naming and the naming of ℤ/2 by ℤ (3.10); the register signature on [2] with subtotal (3.8); the empty register and the empty bundle (3.7, 3.9).

### Dependencies

3.7 needs 2.5, SimultaneousFeasibilityOfPrices §1.1, HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategories 3.6, HyperfiniteLengthCategories 3.8, HyperfiniteLengthCategories 4.11, HyperfiniteLengthCategories 4.12, HyperfiniteLengthCategoriesPartII 1.2, HyperfiniteLengthCategoriesPartII 2.6, HyperfiniteLengthCategoriesPartII 2.7, HyperfiniteLengthCategoriesPartII 4.10 and HyperfiniteLengthCategoriesPartII 4.12. 3.8 needs 3.7, SimultaneousFeasibilityOfPrices §1.1, HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategories 3.6, HyperfiniteLengthCategories 4.9, HyperfiniteLengthCategories 4.10, HyperfiniteLengthCategories 4.11, HyperfiniteLengthCategories 4.12, HyperfiniteLengthCategoriesPartII 2.7 and HyperfiniteLengthCategoriesPartIII 1.2. 3.9 needs 1.3, 2.5, 3.7, SimultaneousFeasibilityOfPrices §§1.1, 1.4 and 1.6, HyperfiniteLengthCategories 2.5 and HyperfiniteLengthCategoriesPartII 1.2. 3.10 needs 1.2, 1.3, 2.6, 3.9, PressureLawsAndTaggedPackets §1.6, PressureLawsAndTaggedPacketsPartIV §1.1, SimultaneousFeasibilityOfPrices §§1.1 and 1.4, HyperfiniteLengthCategories 2.5 and HyperfiniteLengthCategoriesPartV 1.4.

## Layer 4: lattice programs and compilers

The mill of Layer 5 asks its cold category to solve layered recursions written as lattice programs, and the yield asks for compilers, predicates on families of zones with depth budgets that bound how zones are built and read. This layer defines both on length categories at a scale.

### 4.11 Lattice programs and depth completeness

Let C be a length category at a scale G (HyperfiniteLengthCategoriesPartIII §2.4), V an object of C with its subobjects Sub V (HyperfiniteLengthCategoriesPartIII §3.9(b)), and I, P index types. *Programs* indexed by P with tables over I are maps P → ((I → Sub V) → Sub V), generated by:
- (p, x) ↦ x(r(p)) for legal r : P → I;
- (p, x) ↦ c(p) for legal c;
- f ⊓ g and f ⊔ g, pointwise, for programs f and g;
- for an index type J small at G and a program f indexed by P ×ᵢ J, (p, x) ↦ ⋁_j f(p, j, x) (HyperfiniteLengthCategoriesPartIII §4.16(d)).

V is *depth complete* at D ∈ ℕˢ if for every testable I, every legal x : I → Sub V and every program f indexed by ℕˢ ×ᵢ I with tables over I, there is a legal y : ℕˢ → (I → Sub V) with y(0) = x and y(t + 1)(i) = f(t, i, y(t)) for all t < D and all i.

**Statement.** Programs are legal. A program reindexed along a legal a : Q → P is a program. For programs f, g and a legal decidable predicate c on P, p ↦ (f(p) if c(p), else g(p)) is a program. For a program f with tables over I and a program F indexed by P ×ᵢ I with tables over an index type K, (p, x) ↦ f(p, i ↦ F(p, i, x)) is a program with tables over K.

Route (T1). Induction on programs. Reindexing: reads and constants compose with a, and the join case reindexes along (q, j) ↦ (a(q), j). Legality: the closure rules (HyperfiniteLengthCategories §4.11), with ⊓, ⊔ and joins of legal families legal (HyperfiniteLengthCategoriesPartIII §§3.9 and 4.16). Cases: (f ⊓ const(⊤ if c, else ⊥)) ⊔ (g ⊓ const(⊥ if c, else ⊤)), the two constants being legal with c. Substitution: the read case is F reindexed along p ↦ (p, r(p)); the other cases are immediate, the join case reindexing F along the projection P ×ᵢ J → P.

Comparison. The case rule is the selector (a ∧ v) ∨ (¬a ∧ u) of BooleanCircuitsAndBitArithmetic (Conventions, "Selectors"), read in the bounded lattice Sub V with ⊤ and ⊥ for 1 and 0; reindexing and substitution are, for terms, the renaming of inputs and the composition of its §§1.2 and 1.3. No statement of that roadmap is applied: programs have values in Sub V, internal index types and joins over small types; depth completeness asks for a legal solution of a layered recursion (the form of its §3.4) over an internal number D of layers; and the compilers of 4.12 are predicates with closure axioms and depth budgets, not circuits.

*Needs:* HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategories 4.11; HyperfiniteLengthCategoriesPartII 2.7; HyperfiniteLengthCategoriesPartIII 2.4; HyperfiniteLengthCategoriesPartIII 3.9; HyperfiniteLengthCategoriesPartIII 4.16; HyperfiniteLengthCategories 4.13 (for the third Check only); HyperfiniteLengthCategoriesPartIII 2.6 (for the third Check only).

Locators: OAI26lib ER/XTR/Iter.lean (Schematic, IDC, Schematic.legal, Schematic.reindex, Schematic.ite, Schematic.subst). The library calls a program a Schematic and depth completeness IDC. OAI26TSF §10.2.2 (p. 281) solves the local equations of an internal acyclic diagram of depth Mid by one legal family; in the library depth completeness is a field of the mill (5.13(ii)).

*Status:* definitions; the statement T1.

**Checks.**

- *Depth 0.* Every object is depth complete at D = 0: the constant family y(t) = x is legal and the recursion asks nothing.
- *Cases, computed.* For c true everywhere, (f ⊓ const ⊤) ⊔ (g ⊓ const ⊥) = f; for c false everywhere it is g; so the selector picks the first branch where c holds.
- *Legality of the condition.* Let V be an object with ⊤ ≠ ⊥ and c the condition "p is standard" on ℕˢ, which is not legal (HyperfiniteLengthCategories §4.13, Checks). Then p ↦ (⊤ if c(p), else ⊥) is not legal: its dimension, legal as dim on zones is (HyperfiniteLengthCategoriesPartIII §2.6(e)) with subtraction in R_G, is dim V > 0 at the standard p and 0 at the others (HyperfiniteLengthCategoriesPartIII §3.9(c)), and on the testable [horizonN] an internal moderate g with res∘g equal to it (HyperfiniteLengthCategoriesPartII §2.7(b)) would exceed val(dim V)/2 exactly at the standard numbers, against overspill (HyperfiniteLengthCategories §4.13(c)). So the case rule does not apply to c, and the selector of const ⊤ and const ⊥ along c is not a program, programs being legal. For V with ⊤ = ⊥ (num = den, HyperfiniteLengthCategoriesPartIII §3.9(b)), Sub V has one element, both constants are the legal constant ⊥, and every map into Sub V is a program.

### 4.12 Compilers

Fix a signature K at G and length categories C, H at G with signature K, with a rolling action on H (RestrictionSpacesOfStations §2.8(a)). In this section index types I, J are internal types of the probes' universe level 3, P is a probe (HyperfiniteLengthCategories §3.8(b)), boxed families are those of HyperfiniteLengthCategoriesPartV §3.11(b), "internal g" means an internal map, and families of zones are external maps.

(a) Readout(f, W), for f : I → R_G and a predicate W on I × R_G, means: some internal r : I → internal readers has master.eval(r(i)) =ₐ val f(i) for all i and, near the master oracle (HyperfiniteLengthCategoriesPartV §1.2(b)), every t.eval(r(i)) is moderate at G with W(i, res t.eval(r(i))).

(b) A *compiler* for C is a predicate Fast(d, Z) on pairs of a budget d : I → ℝˢ and a family of zones Z(i) of wires a(i), with:
- (mono) Fast(d, Z) and d ≤ e pointwise give Fast(e, Z);
- (pull) Fast(d, Z) gives Fast(d∘g, Z∘g) for internal g : J → I;
- (piece) for an internal predicate p, if Z = U on p with d_U ≤ d there and Z = V off p with d_V ≤ d there, then Fast(d_U, U) and Fast(d_V, V) give Fast(d, Z);
- (split) for complementary internal predicates p, q on I, fastness of the restrictions to the internal subtypes of p and of q gives Fast(d, Z);
- (sparse) over a probe P with a legal, Fast(d, Z) gives Z legal;
- (bot) for legal a over a probe, the family ⊥ is fast at the budget 0;

and, for internal g : I → P, legal wires a, b and legal arrows f over P, and zones U(i) of a(g(i)) with Fast(d, U):
- (prod) Fast(d, V) gives Fast(d + 4, U × V);
- (image, kernel) i ↦ U(i).image f(g(i)) and i ↦ ker(U(i), f(g(i))) are fast at d + 4;
- (window) for legal families V ≤ W of zones of a over P with V(g(i)) ≤ U(i) ≤ W(g(i)) for all i, Readout(i ↦ dim U(i), (i, x) ↦ dim V(g(i)) ≤ x ≤ dim W(g(i)));
- (pi) for internal g : I → P, internal types D(p) small at G and legal in p, legal wires a(p, k) (k ∈ D(p)), budgets d ≥ 0 and zones U(i, k) of a(g(i), k): if Fast(d∘u, j ↦ U(u(j), k(j))) for every internal u : J → I and every boxed choice k(j) ∈ D(g(u(j))), then the product zones Π_k U(i, k) (HyperfiniteLengthCategoriesPartIII §4.15(a)) are fast at d + 4.

(c) A *catalog of a compiler* for a budget d and wires a over a probe P consists of an internal family of internal types code(p) and zones zone(p, k) of a(p) (k ∈ code(p)), with Fast(d∘g, i ↦ zone(g(i), k(i))) for internal g and boxed k, and, for internal g and Fast(d∘g, Z), a boxed k with zone(g(i), k(i)) = Z(i) for all i.

(d) A *cold compiler* for C is a compiler with an element A ∈ ℝˢ, A > 0, such that every legal family of zones of legal wires over a probe is fast at the constant budget A·n for some standard n, and a catalog exists for every internal budget d with 0 ≤ d(p) ≼ A and legal wires.

(e) A *hot compiler* for H is a compiler such that legal families of zones of legal wires over a probe are fast at the budget 0, Fast(d, Z) gives Fast(0, Z), and, for internal g, legal a and legal times τ : P → R_G, families U and V fast at 0 give i ↦ push(U(i), τ(g(i))) and i ↦ pull(U(i), τ(g(i)), V(i)) fast at 0.

(f) A *compiler pairing* for (C, H, red, ht), with red_p : zones of C → zones of H for p in an internal type L and ht : zones of C → R_G, consists of a cold compiler of C and a hot compiler of H such that, for internal g, legal a and a family U fast for the cold compiler at a budget d: the reductions i ↦ red_(l(g(i)))(U(i)) are fast for the hot compiler at 0 for every legal l : P → L, and Readout(i ↦ ht(U(i)), (i, x) ↦ x ≥ 0).

*Needs:* HyperfiniteLengthCategories 3.6; HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategoriesPartII 1.1; HyperfiniteLengthCategoriesPartII 1.2; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartII 2.7; HyperfiniteLengthCategoriesPartIII 1.2; HyperfiniteLengthCategoriesPartIII 2.4; HyperfiniteLengthCategoriesPartIII 2.6; HyperfiniteLengthCategoriesPartIII 4.15; HyperfiniteLengthCategoriesPartV 1.1; HyperfiniteLengthCategoriesPartV 1.2; HyperfiniteLengthCategoriesPartV 1.3; HyperfiniteLengthCategoriesPartV 3.11; RestrictionSpacesOfStations §2.8; HyperfiniteLengthCategoriesPartV 1.4 (for the first Check only).

Locators: OAI26lib ER/Low/Compiler.lean (Readout, Compiler with the fields mono, pull, piece, split, sparse, bot, prod, imageKer, pi, window; Catalog; Cold; Hot; Pairing). OAI26TSF Definition 10.10 "Wire tokens and the two bounds on expressions" (p. 278) bounds depth, log tree size and log volume in Full and Base syntax, and §10.2.2 (p. 281) says that a projection adds at most five levels. Difference: the library indexes fastness by depth budgets, each product, image, kernel and hyperfinite product adding 4, and asks a readout of lengths and heights. OAI26TSF §§10.2–10.3 have no numbered statement for the readout or the pairing: §10.2.1, after Definition 10.11 (p. 278), asks that test values and heights be legal on internal families of queries, with internal real representatives; Theorem 10.14 (p. 280) states that the length of a legal family is represented by an internal family; and §10.3 (p. 292) says that the two syntaxes do not depend on its changes of scale.

*Status:* definitions.

**Checks.**

- *The readout of 0.* Readout(i ↦ 0, W) holds exactly when W(i, 0) for every i: the constant reader 0 has master.eval 0 = 0 and t.eval 0 = 0 at every observer (HyperfiniteLengthCategoriesPartV §1.4(b)), and conversely what holds near the master oracle holds at it, where res of an element =ₐ 0 is 0.
- *Hot budgets carry no information.* In a hot compiler, Fast(d, Z) gives Fast(0, Z) and then, by (mono), Fast(e, Z) for every e ≥ 0; the budget matters only for the cold compiler.
- *The bottom family is legal.* (bot) and (sparse) together say that the family ⊥ over a probe with legal wires is legal, in accordance with the legality of ⊥ in a length category (HyperfiniteLengthCategoriesPartIII §2.4, axiom (L)).

### Examples

Depth completeness at 0 for every object, and the selector of two programs (4.11); the readout of the zero family (4.12).

### Dependencies

4.11 needs HyperfiniteLengthCategories 3.8, HyperfiniteLengthCategories 4.11, HyperfiniteLengthCategoriesPartII 2.7, HyperfiniteLengthCategoriesPartIII 2.4, HyperfiniteLengthCategoriesPartIII 3.9 and HyperfiniteLengthCategoriesPartIII 4.16, and HyperfiniteLengthCategories 4.13 and HyperfiniteLengthCategoriesPartIII 2.6 for its third Check. 4.12 needs HyperfiniteLengthCategories 3.6, HyperfiniteLengthCategories 3.8, HyperfiniteLengthCategories 4.9, HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 1.2, HyperfiniteLengthCategoriesPartII 2.6, HyperfiniteLengthCategoriesPartII 2.7, HyperfiniteLengthCategoriesPartIII 1.2, HyperfiniteLengthCategoriesPartIII 2.4, HyperfiniteLengthCategoriesPartIII 2.6, HyperfiniteLengthCategoriesPartIII 4.15, HyperfiniteLengthCategoriesPartV 1.1, HyperfiniteLengthCategoriesPartV 1.2, HyperfiniteLengthCategoriesPartV 1.3, HyperfiniteLengthCategoriesPartV 3.11 and RestrictionSpacesOfStations §2.8, and HyperfiniteLengthCategoriesPartV 1.4 for its first Check.

## Layer 5: the delivery class

Fix an input z. A mill is a gauge whose cold category reads the capacity, cost and entropy of fine bundles as dimensions and heights of zones and pays every accepted coupon; a plant adds observation zones in the hot category whose colength is the metered price; a yield adds a compiler pairing; and a delivery gives a yield for every input with chutes between the scales of zooms. What the construction of a delivery proves are the propositions among the fields of 4.12 and of this layer.

### 5.13 The mill

A *gauge* of z is a gauge (RestrictionSpacesOfStations §5.17(b)) at G for P the internal type of labels of z, labels the marks of z (light at G, 2.5), the depth res D and the signature sig(z) (3.8): cold and hot length categories C and H with signature sig(z), a rolling action on H, reductions red_p, elements δ and lip of R_G, and the height ht. For a small type Ω and f : Ω → R_G, mean(f) = Σ_(ω∈Ω) f(ω)/res(|Ω|ₕ). For registers src, fog and dst, x ∈ Ore(fog), an internal test : Ω →ᵢ Map(pair(src, fog), dst) and S ∈ ℝˢ, Accept(x, test, S) is the transfer of the palette's accept at the coupon (src, fog, noise x, dst, test, S) (SimultaneousFeasibilityOfPrices §1.6(b)). For zones U of src and N of fog, ask(U, N, test) is the mean of ω ↦ dim((U × N).image test(ω)).

A *mill* of z is a gauge with:

(i) δ = res d and lip = res L;

(ii) every object of C is depth complete (4.11) at every N ∈ ℕˢ with N ≼ A;

(iii) for every standard n and every register a, a map browse(n, a) : ℕˢ → zones of a in C, legal in (a, index); and, for every probe P, legal registers a(p) and legal zones U(p) of a(p), some standard N such that for every n ≥ N some internal i : P → ℕˢ has browse(n, a(p))(i(p)) = U(p) for all p;

(iv) dim U ≤ res vol(a) for every zone U of a register a in C;

(v) a zone zone(x) of a in C for every x ∈ Ore(a), legal on fine x, such that for fine x: zone(x).image f = zone(y) whenever ★(x projects to y along f) (3.9(a)); zone(prod(x, y)) = zone(x) × zone(y) for fine y; cap(x) =ₐ val dim zone(x); val ht(zone(x)) ≤ₐ cost(x); and master.eval(e(x, f)) =ₐ val dim(zone(x).image f) for every arrow f;

(vi) (cash) if Ω, the sample space of the roll, is small at G, x ∈ Ore(fog) is fine and Accept(x, test, S), then for every zone U of src in C, with y = ask(U, zone(x), test): val(lip·dim U − 2·lip·y − (1 + δ)·ht U) ≤ₐ S.

*Needs:* §§2.5, 3.7, 3.8, 3.9 and 4.11; RestrictionSpacesOfStations §5.17; SimultaneousFeasibilityOfPrices §1.6; HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartIII 2.4; HyperfiniteLengthCategoriesPartIII 2.6; HyperfiniteLengthCategoriesPartIII 2.7; HyperfiniteLengthCategoriesPartV 1.3; RestrictionSpacesOfStations §5.19 (for the third Check only).

Locators: OAI26lib FQ/Mill.lean (Input.Gauge, meanRoll, Accept, gaugeAsk, Mill with the fields δ_eq, lip_eq, idc, browse, legal_browse, enum_all, vol_bound, ingot, legal_ingot, proj_ingot, prod_ingot, dim_ingot, ht_ingot, fee_ingot, cash; legal_meanRoll). The library calls zone(x) the ingot of x. OAI26TSF §10.2.2, "Subobjects of registers and their quotients", after Theorem 10.14 (p. 280): a register has its capacity as length and a subobject the entropy of a representing token; the height inequalities that §10.2.1 requires after Definition 10.13 (p. 279) have their counterpart in the gauge (Relation to the manuscript, difference (3)). (vi) is the hypothesis that OAI26TSF §10.1.1 states after Definition 10.4 "Score on one register" (p. 273): a table S bounds from above every boosted score −(1 + δ)h(X) + L|X| − 2L·mean|fX + N|, there with δ = 1/E_15 and the join fX + N where the library has the image of U × N; §10.3 (p. 292) verifies it for the registers of Theorem 10.14.

*Status:* definition.

**Checks.**

- *The mean of a constant.* For nonempty small Ω, mean(c) = res(|Ω|ₕ)·c/res(|Ω|ₕ) = c (HyperfiniteLengthCategoriesPartII §4.12(b)); the denominator is nonzero, as the roll is nonempty (SimultaneousFeasibilityOfPrices §1.6(a)), hence so is Ω, and res(|Ω|ₕ) > 0 for nonempty small Ω (HyperfiniteLengthCategoriesPartII §4.12(d)).
- *Zones of the empty register.* By (iv), every zone U of the empty register has dim U ≤ res 0 = 0, so U = ⊥ (HyperfiniteLengthCategoriesPartIII §2.7(b)); in particular zone(nil) = ⊥, and (v) gives cap(nil) = 0 =ₐ 0.
- *The cash law at the zero zone.* At U = ⊥, dim ⊥ = 0 and ht ⊥ = 0 (RestrictionSpacesOfStations §5.19(a)), so (vi) reads val(−2·lip·ask(⊥, zone(x), test)) ≤ₐ S: an accepted coupon's S bounds −2L times its mean image length.
- *The discount is positive.* δ = res d is a positive element of R_G (2.5, Checks), so the factor 1 + δ in (vi) and in the gauge exceeds 1.

### 5.14 The plant

A *plant* of z is a mill with:

(i) if x is clear for r and y is clear for s (3.10(c)), prod(x, y) is clear for the product naming;

(ii) hot zones mute_p(x, t) of a in H (the *observation zone* of t), for labels p, x ∈ Ore(a), namings r of a and commands t for r, legal on clear x and valid t;

and, for x clear for r and valid commands t and u:

(iii) mute_p(x, t) ≤ red_p(zone x);

(iv) for every mark p, master.eval(meter(p, x, t)) =ₐ val(dim red_p(zone x) − dim mute_p(x, t));

(v) mute_p(x, t + u) = mute_p(x, t) ⊓ mute_p(x, u);

(vi) if y ∈ Ore(b) is clear for a naming s of b and u′ is a valid command for s, mute_p(prod(x, y), stereo(t, u′)) = mute_p(x, t) × mute_p(y, u′);

(vii) for d ≥ 0 moderate at G, mute_p(x, wait(t, d)) = pull(red_p(zone x), res d, mute_p(x, t));

and, for x clear for r, without validity:

(viii) mute_p(x, 0) = red_p(zone x);

(ix) mute_p(x, tap(r, f)) = ker(red_p(zone x), f) for every arrow f;

(x) for every internal predicate mask on places and every zone W ≤ red_p(zone x) of H, (W ⊓ mute_p(x, blind(r, mask))) ⊔ (W ⊓ mute_p(x, blind(r, flip mask))) = W.

*Needs:* §§3.10 and 5.13; §2.6 (for the first Check only); RestrictionSpacesOfStations §§2.8 and 5.17; HyperfiniteLengthCategoriesPartIII 2.4; HyperfiniteLengthCategoriesPartIII 2.6; SimultaneousFeasibilityOfPrices §§1.3 and 1.7 (for the first Check only); RestrictionSpacesOfStations §5.18 (for the third Check only).

Locators: OAI26lib FQ/Plant.lean (Plant with the fields clear_prod, mute, legal_mute, mute_le, mute_price, mute_zero, mute_add, mute_stereo, mute_wait, mute_tap, mute_split). OAI26TSF §10.2.2 (p. 279, and after Definition 10.15, p. 281): at a place, the observation relation of an additive test is a subobject whose colength equals its value; stacking tests takes intersections of these relations; Definition 10.19 "Reduction on a bar" (p. 282); Definition 10.20 "Projection deficit" (p. 283). Differences: the library's observation zone lies in the reduction of the zone of x at a label, and its colength there is the metered price, weighted over the places of the label's group.

*Status:* definition.

**Checks.**

- *The zero command, two ways.* (v) at t = u = 0 reads mute(0) = mute(0) ⊓ mute(0), and (viii) with (iii) is consistent with it. At good worlds meter(p, x, 0) vanishes: its queries have the test 0 and starts 0 at contexts that fit the empty menu (x is fine, so x.ctx has a moderate number of slots, at most M^5, all seeds after offer), where LocalCore gives the value 0 (SimultaneousFeasibilityOfPrices §§1.3(c) and 1.7(c)); so 2.6(d) at the master oracle, an eye, gives master.eval(meter(p, x, 0)) =ₐ 0, which is (iv) at t = 0 with (viii).
- *Waiting for no time.* wait(t, 0) = t, and pull(red_p(zone x), 0, mute_p(x, t)) = red_p(zone x) ⊓ mute_p(x, t) = mute_p(x, t) by ρ_0 = id (RestrictionSpacesOfStations §2.8(a)) and (iii): (vii) at d = 0 is consistent.
- *Stereo of zeros.* stereo(0, 0) = 0, and (vi) with (viii) asks red_p(zone(prod(x, y))) = red_p(zone x) × red_p(zone y), which holds by 5.13(v) and the product law of reductions (RestrictionSpacesOfStations §5.18(c)).

### 5.15 Yields, zooms, chutes and deliveries

(a) A *yield* of z is a plant of z with a compiler pairing (4.12(f)) for its C, H, red and ht whose cold compiler has A equal to the A of z.

(b) A *zoom* of z is a scale G′ with G ≤ G′ and 1 ≺_v(G′) Γ. Its *high input* is z with G′ in place of G (L is moderate at G′ and the marks are light at G′, as G ≤ G′; HyperfiniteLengthCategoriesPartII §§1.2(d) and 4.12(a)). Every register a of z is a register up(a) of the high input, and every fine bundle of z is fine there. For an index type I small at G and a legal family a of registers of z: the product wire of (up(a(i)))_i in the high input and up(many(a)) are the same shape; fold from the first to the second and spread back (defined for every family: the identity if the two shapes agree, 0 otherwise) are the identity of that shape, fold∘spread = id, spread∘fold = id, and up(eval_i)∘fold is the projection eval_i of the high input.

(c) A *chute* of a zoom, from a mill m′ of the high input to a mill m of z, is a map drop from zones of up(a) in the cold category of m′ to zones of a in that of m, legal, with: val dim U =ₐ val dim drop(U) and val ht′(U) =ₐ val ht(drop U), both at v(G), the value of the lower scale; for every probe P, legal registers a(p) and legal zones V(p) of m, a legal family U(p) of m′ with drop(U(p)) = V(p); drop(U.image f) = drop(U).image f and drop(ker(U, f)) = ker(drop U, f) for arrows f of z; drop(U × V) = drop U × drop V; drop(zone′(x)) = zone(x) for fine x; drop ⊥ = ⊥, drop(U ⊔ V) = drop U ⊔ drop V and drop(U ⊓ V) = drop U ⊓ drop V; and, for I small at G, legal a and legal U, drop((Π_i U(i)).image fold) = Π_i drop(U(i)).

(d) A *delivery* consists of a yield of z for every input z, and, for every zoom of every input z, a chute from the mill of the yield of its high input to the mill of the yield of z.

**Statement.** In (b), up(a) is a register, fine bundles stay fine, and the identities for fold and spread hold.

Route (T1). Moderate elements at G are moderate at G′ (HyperfiniteLengthCategoriesPartII §1.2(d)); this gives up, fineness, L moderate at G′ and lightness, and 1 ≺_v(G′) Γ is the hypothesis. A type small at G is small at G′, and a legal family is legal at both scales; 3.7(b) at G and at G′ writes both product wires as the transfer of the product of the same packed family, so fold and spread are identities between equal shapes, and eval_i is the same projection.

The construction of a delivery, with no hypothesis, belongs to GlobalAndLocalRegistersPartV (the family's §16(d) of that Part); what it proves are the propositions among the fields of (a)–(d), of 5.13–5.14 and of 4.12.

*Needs:* §§2.5, 3.7, 3.8, 3.9, 4.12, 5.13 and 5.14; HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategoriesPartII 1.2; HyperfiniteLengthCategoriesPartII 2.7; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartIII 2.4; HyperfiniteLengthCategoriesPartIII 2.6; HyperfiniteLengthCategoriesPartIII 4.15; SimultaneousFeasibilityOfPrices §1.1 (for the second Check only).

Locators: OAI26lib FQ/Chute.lean (Zoom, Zoom.high, Zoom.up, Zoom.legal_up, Zoom.fine_up, Zoom.fold, Zoom.spread, Zoom.legal_fold, Zoom.legal_spread, Zoom.many_val, Zoom.fold_spread, Zoom.spread_fold, Zoom.eval_fold, Chute with the fields drop, legal_drop, dim_drop, ht_drop, onto, drop_image, drop_ker, drop_prod, drop_ingot, drop_bot, drop_sup, drop_inf, drop_pi) and FQ/Delivery.lean (Yield, Delivery). OAI26TSF Theorem 10.14 (p. 280) is the manuscript's statement; §§10.2–10.3 have no numbered statement for zooms and chutes, and §10.3 (p. 292) describes the passage to lower scales (Relation to the manuscript, difference (5)).

*Status:* definitions; the statement T1.

**Checks.**

- *The trivial zoom.* G′ = G is a zoom, as 1 ≺_v(G) Γ is a field of z; the high input is z, up is the identity and fold = spread = id. The identity is then a chute from any mill of z to itself: every clause holds with drop = id, the last because fold is the identity.
- *Zooms go up.* For a scale G′ < G, v(G) is not moderate at G′ (HyperfiniteLengthCategoriesPartII §1.2(c)); if the grid has a colour of positive mass m that is moderate at G, the shape of z with N = ⌈v(G)/m⌉ slots of that colour has volume N·m with v(G) ≤ N·m < v(G) + m, moderate at G (HyperfiniteLengthCategoriesPartII §1.2(d)) and not at G′, so it is a register of z that is not a register of the scale G′, and up would fail: a zoom needs G ≤ G′. The colour must be moderate at G: for m not moderate at G, m > v(G), so N = 1 and the shape has volume m, not moderate at G and no register; if every colour of positive mass is of that kind, then, masses being ≥ 0 (SimultaneousFeasibilityOfPrices §1.1(a)), every register of z has only slots of mass 0 and volume 0, a register at every scale, and up does not fail at G′ < G.
- *The empty family of inputs.* An input carries the proposition ready, which SimultaneousNearMinimizers proves, and an internal frame meeting the size conditions of 2.5. Were there no inputs, the empty family would be a delivery; so the class has content only if an input exists, and this roadmap constructs none.

### Examples

The trivial zoom with the identity chute (5.15); the zero command at a clear bundle (5.14); the mean of a constant on the roll (5.13).

### Dependencies

5.13 needs 2.5, 3.7, 3.8, 3.9, 4.11, RestrictionSpacesOfStations §5.17, SimultaneousFeasibilityOfPrices §1.6, HyperfiniteLengthCategories 3.8, HyperfiniteLengthCategoriesPartII 2.6, HyperfiniteLengthCategoriesPartII 4.12, HyperfiniteLengthCategoriesPartIII 2.4, HyperfiniteLengthCategoriesPartIII 2.6, HyperfiniteLengthCategoriesPartIII 2.7 and HyperfiniteLengthCategoriesPartV 1.3, and RestrictionSpacesOfStations §5.19 for its third Check. 5.14 needs 3.10, 5.13, RestrictionSpacesOfStations §§2.8 and 5.17, HyperfiniteLengthCategoriesPartIII 2.4 and HyperfiniteLengthCategoriesPartIII 2.6. Its first Check also needs 2.6 and SimultaneousFeasibilityOfPrices §§1.3 and 1.7, and its third Check RestrictionSpacesOfStations §5.18. 5.15 needs 2.5, 3.7, 3.8, 3.9, 4.12, 5.13, 5.14, HyperfiniteLengthCategories 3.8, HyperfiniteLengthCategoriesPartII 1.2, HyperfiniteLengthCategoriesPartII 2.7, HyperfiniteLengthCategoriesPartII 4.12, HyperfiniteLengthCategoriesPartIII 2.4, HyperfiniteLengthCategoriesPartIII 2.6 and HyperfiniteLengthCategoriesPartIII 4.15, and SimultaneousFeasibilityOfPrices §1.1 for its second Check.

## Relation to the manuscript

OAI26TSF Theorem 10.14 "Categories of global and local registers" (p. 280) states, under the hypotheses of its §10.2.1, that there are global and local categories obeying the rules of its §10.2.2 for registers, lengths and reductions and the strict family axioms of its §7.3.3 (p. 131). They are small abelian categories; their length, valued in its residue field R, is nonnegative, additive on short exact sequences, zero only on the zero object, and scales by the inverse of the volume unit. In each product category the legal families form an abelian subcategory included by an exact functor, and the length of a legal family is represented by an internal family. Length is additive for sums indexed by moderate internal lists, whose component arrows are legal and obey the Kronecker identities. The paragraphs after it (p. 280) give supermodularity of −h with a Lipschitz bound with constant e_16 for the distance dim(A ⊔ B) − dim(A ⊓ B), an exact faithful functor from Base to Full syntax, and, under an optional scalar hypothesis, an action on registers by integers of moderate bit length. This roadmap's delivery class differs as follows.

1. The manuscript has small abelian categories; the class has length categories in the sense of HyperfiniteLengthCategoriesPartIII, with zones and no category.
2. The manuscript has one local category at each retained place; the class has one hot category, with reductions at labels whose groups of places have weight 1, and prices integrated over a group.
3. The manuscript's second height inequality (§10.2.1, after Definition 10.13, p. 279) puts the factor 1 − e_15⁻¹ on the parts; the gauge (RestrictionSpacesOfStations §5.17(b)) puts 1 + δ, with δ = res(1/l), on the whole, with rebates.
4. The manuscript has two syntaxes with an exact faithful functor between them; the class has one cold compiler with depth budgets and one hot compiler at budget 0 (4.12).
5. The manuscript attaches its categories to a class of comparable volume units (Definition 10.8, p. 277) at the scale e_50, and its §10.3 (p. 292) says that its §15.3 reads the global lengths at the lower scales e_17 (with a quotient by the objects of length zero there) and e_9, and makes the local categories strict again at e_13 and e_9; the class has no unit: a zoom raises the scale of an input, and a chute maps the zones at the higher scale onto those at the lower, keeping dim and ht up to tiny quantities at the lower scale (5.15).
6. The optional scalar hypothesis has no counterpart in the delivery class.

## Downstream consumers

- GlobalAndLocalRegistersPartII, GlobalAndLocalRegistersPartIII, GlobalAndLocalRegistersPartIV and GlobalAndLocalRegistersPartV are the later parts of this roadmap: the engine (lengths from a price market; the model of a motor and its rolls), prices in the residue (the press), the forge (the market and the motor of a frame), and the kiln, which assembles a delivery. Part II uses 5.15(d); Part III uses 1.2(a), 1.2(d), 1.3, 2.5, 2.6 and 2.6(c); Part IV uses 1.2, 1.3, 2.5, 3.7–3.10 and 5.15(d); Part V uses 1.3, 1.4(a), 2.5, 2.6 and 3.7–5.15.
- SimultaneousNearMinimizers uses 1.1(a)–(b) for the levels of tickets and worlds; it proves the proposition ready that an input carries.
- InterpolationAtRetainedPlaces, in its five parts, uses 1.1–3.10 and 5.13–5.15, among them 1.1(c), 2.6(d), 3.9(a), 5.13(i), 5.13(iv), 5.13(v), 5.14(ii)–(x), 5.15(b) and 5.15(d).
- VerticalFluxReduction, in its Parts II and III, uses 1.3, 2.5, 3.7, 3.9, 4.11 and 5.13, among them 1.3(a)–(c), 3.9(b) and 5.13(ii), (iii) and (v); ExtractionOfGaussianFlags, in its Parts I and II, uses 4.11; RestrictionToSynchronizedIntervals, in its Parts I and VIII, uses 4.12, 4.12(f), 5.15 and 5.15(b)–(c).

Through GlobalAndLocalRegistersPartV and these roadmaps, the three results named in the overview use this roadmap.

## Scope and ownership

This roadmap owns: levels of cardinality with their calculus, the general closure rules for every infinite cardinal and the identity #Alphabet_n = ℶ_n (1.1); admitted reads, qualified tests, spines, lines, books on a clock, codes and the rendering of qualified queries (1.2); requested tickets, price readers with their readers and caps, frames and good worlds of a frame (1.3); the existence of price readers (1.4); inputs and their size facts (2.5); needed tickets, Done, good worlds of an input and the evaluation of bounded readers by an observer with a fullness that holds (2.6); registers, arrows and products of registers (3.7); the register signature (3.8); projections, capacity, posted cost, entropy readers and fine bundles (3.9); namings, joint, commands, valid commands, metered prices and clearness (3.10); lattice programs and depth completeness (4.11); readouts, compilers, catalogs of compilers, cold and hot compilers and compiler pairings (4.12); mills (5.13); plants (5.14); and yields, zooms, chutes and deliveries (5.15).

Left to named roadmaps:

- the construction of a delivery belongs to GlobalAndLocalRegistersPartV (the family's §16(d) of that Part), with the model of a motor and its rolls of GlobalAndLocalRegistersPartII (the family's §§14 and 16 of that Part) and the market and the motor of a frame of GlobalAndLocalRegistersPartIV (the family's §10(b)–(c) of that Part); this roadmap defines the class only;
- the proof of the proposition ready belongs to SimultaneousNearMinimizers; an input carries ready as a field, and no statement here proves it;
- internal types, transfer and legality are HyperfiniteLengthCategories'; scales, residue fields, small types and residue sums HyperfiniteLengthCategoriesPartII's; signatures, length categories, zones, subobjects, products and joins HyperfiniteLengthCategoriesPartIII's; tickets, worlds, readers, observers, the master oracle, the evaluation calculus and boxed families HyperfiniteLengthCategoriesPartV's; shapes, catalogs, tokens, tables, palettes and the inventory contract SimultaneousFeasibilityOfPrices'; reads, tests and A_inf PressureLawsAndTaggedPackets'; the calculus of the order on tests and additive tests PressureLawsAndTaggedPacketsPartIV's; rolling actions and gauges RestrictionSpacesOfStations'. This roadmap cites them at the sections named above.
- The cardinality of a space with a dense subset, the cardinal clause of the isomorphism of algebraically closed fields extending two embeddings, and the fixed field of the automorphisms of an algebraically closed field over a subfield belong to DeligneWeightsAndPurity §0.20, at the end of its Layer DWP.0 beside §0.5; this roadmap uses its clause (v). EllipticCurveEnvironments and LocalDifferentsThroughEmbeddings cite its clauses (v)–(vii).

Already in the library and cited, not restated: Mathlib's cardinal arithmetic (sums, products, Σ, lists, power sets, maps, the continuum, ℶ), `Function.invFun`, and the linear maps proj, single, pi, id, comp, prod, fst, snd, inl and inr; Tau Ceti's isomorphism of algebraically closed fields of equal transcendence degree over a ring acting faithfully (`TauCeti.IsAlgClosed.nonempty_algEquiv_of_lift_trdeg_eq`), its cardinal clause for a countable ring (`TauCeti.IsAlgClosed.exists_ringEquiv_extend`), and the fixed field over a perfect subfield (`TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed`), which DeligneWeightsAndPurity §0.20 cites; Tau Ceti's separability of ℂ_p (`PadicComplex.separableSpace`) with its bound of a second-countable T₀ space by 𝔠 (`TauCeti.mk_le_continuum_of_secondCountableTopology`) gives #ℂ_p ≤ 𝔠 by another route.

Compared, not used in any route: BooleanCircuitsAndBitArithmetic (its Conventions on selectors and §§1.2, 1.3 and 3.4; compared in 4.11); PerfectoidSpaces §P6.2, whose bound for the completion of a first-countable Hausdorff uniform additive group is the case of DeligneWeightsAndPurity §0.20(v) for a completion; BelyiMaps §10.5, whose first statement is the case L = ℂ of DeligneWeightsAndPurity §0.20(vii); and OAI26TSF, compared in 1.1, 1.3, 2.5, 2.6, 3.7–3.10, 4.11–5.15 and in the section on the manuscript.

This roadmap does not treat the manuscript's abelian categories, its two syntaxes or its scalar hypothesis; they are compared in "Relation to the manuscript" above.

## Exact supplier contracts

### From Mathlib

- `Mathlib/SetTheory/Cardinal/Aleph.lean`: `Cardinal.beth`, `Cardinal.beth_zero`, `Cardinal.beth_add_one` (1.1(e)).
- `Mathlib/SetTheory/Cardinal/Order.lean`: `Cardinal.mk_set`, `Cardinal.cantor`, `Cardinal.mk_le_of_injective`, `Cardinal.mk_le_of_surjective`, `Cardinal.power_le_power_left`, `Cardinal.sum_le_sum`; `Mathlib/SetTheory/Cardinal/Defs.lean`: `Cardinal.mk_nat`, `Cardinal.mk_sigma`, `Cardinal.mk_arrow`; `Mathlib/SetTheory/Cardinal/Arithmetic.lean`: `Cardinal.add_le_of_le`, `Cardinal.mul_le_of_le` (each for a third cardinal c with ℵ₀ ≤ c), `Cardinal.mk_list_le_max`; `Mathlib/SetTheory/Cardinal/Basic.lean`: `Cardinal.mk_le_aleph0`; `Mathlib/SetTheory/Cardinal/Continuum.lean`: `Cardinal.continuum_power_aleph0`; `Mathlib/Analysis/Real/Cardinality.lean`: `Cardinal.mk_real`; `Mathlib/Basic/Rel.lean`: `Function.graph_injective` (1.1).
- `Mathlib/Logic/Function/Basic.lean`: `Function.invFun`, `Function.invFun_eq` (1.4).
- `LinearMap.proj`, `LinearMap.single`, `LinearMap.pi`, `LinearMap.id`, `LinearMap.comp`, `LinearMap.prod`, `LinearMap.fst`, `LinearMap.snd`, `LinearMap.inl`, `LinearMap.inr` (3.8), each as Mathlib defines it, over the ring 𝕜 of a grid.

### From Tau Ceti

- `TauCeti/FieldTheory/IsAlgClosed/Embedding.lean`: `TauCeti.IsAlgClosed.nonempty_algEquiv_of_lift_trdeg_eq` (for a commutative ring R acting faithfully on algebraically closed fields E and Ω with lifts of trdeg R E and trdeg R Ω equal, an R-algebra isomorphism E ≅ Ω) and `TauCeti.IsAlgClosed.exists_ringEquiv_extend` (for a countable commutative ring K, uncountable algebraically closed fields E and L of one cardinality and injective f : K → E, g : K → L, a ring isomorphism σ with σ∘f = g); `TauCeti/FieldTheory/IsAlgClosed/Automorphism.lean`: `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed` (over a perfect field), `Transcendental.exists_algEquiv_apply_eq_add_one`, `AlgEquiv.restrictNormalHom_surjective_of_isAlgClosed`; `TauCeti/FieldTheory/Normal/FixedField.lean`: `TauCeti.IntermediateField.isPurelyInseparable_fixedField_top`; `TauCeti/NumberTheory/Padics/Cardinality.lean`: `TauCeti.Padic.cardinalMk_eq_continuum_of_isAlgebraic` (#ℚ̄_p = 𝔠); `TauCeti/NumberTheory/Padics/Complex/Basic.lean`: `PadicComplex.separableSpace` (the algebraic numbers are a countable dense subset of ℂ_p); `TauCeti/Topology/Bases.lean`: `TauCeti.mk_le_continuum_of_secondCountableTopology` (a second-countable T₀ space has at most 𝔠 points). The first seven are cited in DeligneWeightsAndPurity §0.20; the last two give #ℂ_p ≤ 𝔠 by the other route noted under Scope and ownership above; none is used in a route of this roadmap.

### From TauCetiRoadmap.HyperfiniteLengthCategories

- §1.1(a): the alphabets Alphabet_n (1.1, 1.4).
- §§2.4, 2.5, 3.6: internal types, the standard internal type αˢ, ★ and transfer, internal maps and products, internal predicates and subtypes, internal finiteness, |A|ₕ, Dyn and box (2.5–5.15).
- §3.8: testable types and probes, of the probes' universe level 3 (2.5, 3.7, 4.11, 4.12, 5.13, 5.15).
- §§4.9–4.12: spaces, laws, plots and legal families; legality on internal types; the closure rules; packing, quantifiers over testable types, sections and selection (3.7, 3.8, 4.11, 4.12).
- §4.13: overspill for legal predicates on ℕˢ (its clause (c)) and its Check that "p is standard" is not legal; used in a Check of 4.11 only.

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartII

- §1.1: the relations ≼_g, ≺_g, ≤ₐ_g, =ₐ_g and their laws, among them that ≤ₐ_g is a preorder compatible with sums (2.5, 2.6, 4.12).
- §1.2: scales G with value v(G), their order, moderate and tiny elements and their closure, and the passage from G to G′ ≥ G (2.5, 2.6, 3.7, 3.9, 5.15).
- §§2.5–2.7: R_G with res and val, the laws of res, legal residue families and small types, small types being internally finite and testable (3.7, 3.8, 4.11–5.15); the lift of a legal residue family over a testable type to an internal moderate family (§2.7(b)) is used in a Check of 4.11 only.
- §§4.10 and 4.12: hyper sums, light sets and residue sums with the approximation of a hyper sum by a residue sum and the positivity of res(|Ω|ₕ) for nonempty small Ω (2.5, 3.7, 5.13, 5.15).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartIII

- Conventions: index types of the lowest universe (Conventions above).
- §1.2: knobs, coherence and signatures at G (3.8, 4.12).
- §2.4: length categories at G with wires, arrows, zones, image, kernel and product zones (4.11, 4.12, 5.13, 5.14, 5.15).
- §§2.6, 2.7, 3.9: the lattice of zones, dim and its laws, objects and their subobjects Sub V (4.11, 4.12, 5.13–5.15).
- §§4.15, 4.16: hyperfinite products of zones and joins over small index types (4.11, 4.12, 5.15).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartV

- §1.1: tickets in Alphabet_32, worlds, readers, internal readers, fitting sets with internal singletons fitting, and the collection's parameter triple with width (1.3–2.6, 4.12).
- §1.2: observers with a fullness, "near ω" and the proposition ready (2.5, 2.6, 4.12).
- §1.3: the master oracle (4.12, 5.13).
- §1.4: bounded readers, the linearity and normalisation of evaluation, and monotonicity of evaluation along Good(s, w) for a fitting s when the fullness holds (2.6, 3.10); normalisation is also used in a Check of 4.12.
- §3.11(b): boxed families (4.12).

### From TauCetiRoadmap.SimultaneousFeasibilityOfPrices

- §1.1: grids, shapes, labels, Hom, vol and its additivity on products and indexed products, slot lists, contexts, clocks, queries, tables and ent (1.2, 1.3, 1.4, 2.5, 3.7, 3.8, 3.9, 3.10); that masses are ≥ 0 is also used in a Check of 5.15.
- §1.2: tokens, forks, the token catalog and offer (1.3, 1.4).
- §1.3: reindexings and Invariant (1.2); the zero law of LocalCore (§1.3(c)) is used in Checks of 1.3 and 5.14 only.
- §1.4: blocks, bundles with x.ctx and x.l, and the prices full, diff, proj, rebate, minusK, minusI (1.3, 1.4, 3.9, 3.10).
- §1.5: the scale of a palette and its inequalities (1.3, 2.5); its chain l ≤ L ≤ G ≤ M is also used in a Check of 2.6.
- §1.6: rolls, coupons with ask, and palettes with rate, cost and accept (1.3, 1.4, 2.5, 3.9, 5.13).
- §1.7: menus, extras, Clamp, Blanket, Prices, Cut, trades, Cap, joints, tickets, Holds and the contract (1.3, 1.4, 2.6); Prices at a menu (§1.7(c)) also in a Check of 5.14.

### From TauCetiRoadmap.PressureLawsAndTaggedPackets

- §1.4: A_inf = W(ℂ_p), a set of maps ℤ → ℂ_p with ghost_j(x) = x(j) (1.1).
- §1.6: ports, reads, tests, pull-back, retiming, shifting, determination, Can and the order ≤ with T ≤ T, S ≤ S + T and the preservation of ≤ by pull-backs (1.2, 3.10).

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIV

- §1.1: tests bounded by d, shifted tests and additive tests, and clause (o): transitivity of ≤, 0 ≤ T, the sum rule, invariance under shifts, ex(d, f) ≤ T if and only if T determines f at depth d, and the closure of additive tests under sums, shifts and pull-backs along additive maps (1.2, 3.10).

### From TauCetiRoadmap.RestrictionSpacesOfStations

- §2.8(a): rolling actions on a length category, with the zones push(U, t) and pull(U, t, V) and ρ_t = id for t ≤ 0 (4.12, 5.14).
- §5.17: reduction data at labels with depth D and gauges with δ, lip and the height ht with its grading with rebate (5.13, 5.14); the product law of reductions (§5.18(c)) and ht ⊥ = 0 (§5.19(a)) are used in Checks only.

### From TauCetiRoadmap.DeligneWeightsAndPurity

- §0.5: extension of embeddings of a countable subfield into ℂ, and #ℚ_ℓ = #ℚ̄_ℓ = 𝔠 for every prime ℓ (its clause (iii)), on which §0.20 rests.
- §0.20, cardinalities through dense subsets, isomorphisms extending two embeddings, and fixed fields of automorphism groups, at the end of Layer DWP.0; its clauses are labelled (v)–(vii), after the clauses (i)–(iv) of §0.5. Used here: clause (v), that #Y ≤ (#D)^ℵ₀ for every dense subset D of a first-countable Hausdorff space Y, in particular of a metric space, so that #Y ≤ 𝔠 when #D ≤ 𝔠, and that #ℂ_p = 𝔠 for every prime p (1.1(c), (f)). Its clause (vi), that two embeddings i : K → L and j : K → M of an integral domain into algebraically closed fields differ by a field isomorphism g : L → M with g∘i = j exactly when the transcendence degrees agree, as they do when #L = #M = κ > max(#K, ℵ₀), and its clause (vii), that the fixed field of the automorphisms of an algebraically closed field of characteristic exponent p over a subfield k is the set of z with z^q ∈ k for a power q of p, are not used here. It rests on [ECD] Remark 4.3 (p. 20) for (v) and on [Stacks] Tags 030F, 09GU, 09GV and 030M for (vi) and (vii).

## References

- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, edition of December 19, 2026, in the authors' repository openai/math at commit 25d68c0 (Apache License 2.0), machine-written and not refereed: §7.3.2 and Definition 7.5 (p. 130); §7.3.3 (p. 131); §10.1.1 (p. 271) and Definition 10.4 with the table hypothesis after it (p. 273); §10.2.1 and Definition 10.8 (p. 277); Definitions 10.9–10.12 (p. 278); Definition 10.13 with the requirements after it, and §10.2.2 (p. 279); Theorem 10.14 "Categories of global and local registers" (p. 280) and the paragraphs after it (pp. 280–281); Definition 10.15 (p. 281); Definition 10.19 (p. 282); Definition 10.20 (p. 283); §10.3 (pp. 290–292). Compared only; no route uses it.
- [OAI26lib] OpenAI, formal library of the repository openai/math, folder lean/OAI/NumberTheory, at commit 25d68c0 (Apache License 2.0), machine-written and not refereed, consulted as text and cited by file and declaration: EllipticRank/FQ/ShelfSpace.lean, GhostSpace.lean, Frame.lean, Qualified.lean, Narrow.lean, Countable.lean, Digest.lean, Reader.lean, Input.lean, Good.lean, Bounded.lean, Carrier.lean, Ops.lean, Wire.lean, IndexLaw.lean, Ore.lean, Voice.lean, Commands.lean, Mill.lean, Plant.lean, Chute.lean, Delivery.lean; EllipticRank/XTR/Iter.lean; EllipticRank/Low/Compiler.lean. Located only: EllipticRank/FQ/Finish.lean (the construction of a delivery, FQ.delivery), EllipticRank/Particle/Ready.lean (the proof of ready, Oracle.ready) and RankCircuits/EC/Extend.lean (the cases of the added clauses that the library has: mk_Cp, extend_pair_inj, exists_of_fixed).
- [Stacks] The Stacks project authors, *The Stacks project*, chapter Fields: Tags 09GU and 09GV (extension of embeddings into an algebraic closure; uniqueness of algebraic closures), 030F (transcendence bases exist and have one cardinality), 030M (a normal algebraic extension is Galois over a purely inseparable subextension, which its proof takes to be the fixed field of the automorphism group). Cited for DeligneWeightsAndPurity §0.20.
- [ECD] Peter Scholze, *Étale cohomology of diamonds*, arXiv:1709.07343v4, Remark 4.3 (p. 20): the bound λ^ω for the cardinality of a complete ring with a dense subalgebra of cardinality λ, by Cauchy sequences. Cited for DeligneWeightsAndPurity §0.20.
- Mathlib and Tau Ceti at the pinned commits: the declarations named under Exact supplier contracts.
