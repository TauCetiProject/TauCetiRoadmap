# Roadmap: global and local registers, part III

**Summary.** This roadmap serves three results that the main assemblies of a machine-written source collection (a manuscript on Tate–Shafarevich groups and its formal library) reach from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (ZerosOfEllipticLFunctions); the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing); and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). One step of each assembly uses a delivery of the class of GlobalAndLocalRegisters, which GlobalAndLocalRegistersPartV constructs from the markets and motors that GlobalAndLocalRegistersPartIV builds on the prices stated here; this third part proves none of the three results.

Fix an input z of GlobalAndLocalRegisters (an internal frame with a price reader and a working scale G with residue field R_G) and an eye ω of the selection oracle. Reading the frame's tables at every world, evaluating by ω and taking residues gives elements of R_G: the *rate* of a *stage* (an internal context of awake slots over a small index type), the *fare* of an internal tape, the *entropy* h(f) of an exact read f, and the *price* of a test on a *bed*, an internal variable whose symbols are coded injectively in an abelian group, with starts whose test is additive. A bed is *ready* if its stage is sound and its starts moderate; a test on a bed is *good* if the bed is ready and the test is additive, qualified and bounded by a moderate number. A link of beds, an additive map of their groups, is *admissible* if both beds are ready, the link is timely and the entropy of (a, b) ↦ code(b) − f(code(a)) is at most the rate of the target; a bed is *flat* if its identity is admissible. The statements hold for every input and eye, those on one table or on variables for every table and variable. The headline theorems:

- *Entropy.* For a sound stage c and exact reads on c, 0 ≤ h(f) ≤ rate(c), with equality on the right for injective f, and h(x) ≤ h(y) + h(z) when y and z together determine x; at one table p satisfying the local core laws on c, ent_p(c, x) ≤ Σ_i ent_p(c, y_i) when finitely many y_i determine x.
- *Shifts.* For a good test t on a bed x, shifting the starts and reads by a moderate d leaves the price unchanged; for good tests t and u on x with t ≤ u shifted by a moderate d ≥ 0, price(t) ≤ price(u) + res(d)·rate(x).
- *Deleting an input.* For a ready bed x and good tests t on x ⊔ y and u on y, price(t∘ι₁) + price(u) ≤ price(t + u∘snd), where ι₁(a) = (a, 0).
- *Substitution.* For an admissible link f : x → y and a good test t on y, price(t∘f) ≤ price(t); and price(t∘(f − g + k)) ≤ price(t) for admissible f, g, k into a flat bed y.

GlobalAndLocalRegisters supplies inputs and the evaluation of bounded readers against the worlds of a needed ticket; HyperfiniteLengthCategories with its Parts II and V the internal universe, the residue field and the oracle; SimultaneousFeasibilityOfPrices supplies tables, their laws, tapes and stitching; PressureLawsAndTaggedPackets and its Part IV supply tests and their order.

## How to read the build

Of the four layers below, Layer 1 turns readers into residues and defines stages, windows and rates; Layer 2 treats fares, records and the entropy of exact reads; Layer 3 variables, their stitchings, beds, admissible links and flat beds; Layer 4 prices of tests on beds, shifts, deletion and substitution. A closing section compares the part with the manuscript.

## Conventions

- **Numbering.** The family cites this part by its sections §1–§17. Here the minor id is that number: §§1–4 are 1.1–1.4, §§5–8 are 2.5–2.8, §§9–13 are 3.9–3.13 and §§14–16 are 4.14–4.16, with every clause letter kept, so that §8(d) is 2.8(d) and §16(e) is 4.16(e). The family's §17, a comparison with the manuscript, is the section "Relation to the manuscript" after Layer 4, with its numbered differences 1–8. Clauses added here take the next free letter of their section: 2.8(e) and 4.15(d).
- **Suppliers' numbering.** The family cites its suppliers by the numbers of their own families; the citations translate as follows.

  | Cited in the family as | Section of the supplier | Subject |
  | --- | --- | --- |
  | Part I, Notation; §2(a), (d); §3, §3(b); §5; §6, §6(c) | GlobalAndLocalRegisters Conventions; §1.2(a), (d); §1.3, §1.3(b); §2.5; §2.6, §2.6(c) | eyes; qualified tests and admits(book, v); price readers, frames and requested tickets, capped quotes; inputs; needed tickets, Done and evaluation against the worlds of a needed ticket |
  | HLC I §§4–8; §§9–12 | HyperfiniteLengthCategories §§2.4, 2.5, 3.6–3.8; §§4.9–4.12 | internal types, transfer and ★, internal maps and finiteness, hyper arithmetic, testable types and probes; plots, legality, closure rules, packing |
  | HLC II §1; §2; §§6–7; §8(c); §§10–12 | HyperfiniteLengthCategoriesPartII §1.1; §1.2; §§2.6–2.7; §3.8(c); §§4.10–4.12 | ≼, ≺, ≤ₐ, =ₐ; scales, moderate and tiny; R_G with val and res, legal residue families, small types; moderate bounds of legal families; finite-support measures, slim, moderate mass, ∫ᴿ, light sets, residue sums Σ |
  | HLC V §1(b); §2(a), (d); §3(d); §4 | HyperfiniteLengthCategoriesPartV §1.1(b); §1.2(a), (d); §1.3(d); §1.4 | worlds and internal readers; observers and ready; the master oracle; the evaluation calculus and blends |
  | SFP I §1; §2; §3; §4(a); §5(a); §7; §9; §10 | SimultaneousFeasibilityOfPrices §1.1; §1.2; §1.3; §1.4(a); §1.5(a); §1.7; §2.9; §2.10 | contexts, reveals, tables, ent and rate; tokens, Fits and vol, the token catalog; Invariant, LocalCore, Local; blocks and cost; scales; good tokens, menus, Clamp, Blanket, Prices, joints, Adds, tickets, Holds; Same and taps; tapes, scenes, stitching facts, fare laws and clamps |
  | ACT I §3(d) | ActivationOfProjectedProducts §2.3(d) | stitching and its passage to larger tests, pull-backs, shifts and sums |
  | PL I §2(a) | PressureLawsAndTaggedPackets §1.6 | ports, reads, tests, pull-back, shift, determination, Can, ≤ |
  | PL IV, Notation and §1 | PressureLawsAndTaggedPacketsPartIV §1.1 | tests bounded by d, shifted and additive tests; clause (o), the calculus of ≤ |

- **The standing data.** z is an input (GlobalAndLocalRegisters §2.5) with internal frame F, working scale G and R = R_G (HyperfiniteLengthCategoriesPartII §2.6); ≈ is =ₐ at v(G), ≤ₐ is taken at v(G), ≼ and ≺ without a subscript are taken at g = 2, and "moderate" and "tiny" are at G (HyperfiniteLengthCategoriesPartII §§1.1–1.2). J, Γ, M, B, L are the transfers of the numbers of the scale of F's palette, of which only J, Γ and M occur below (the letter B below always bounds a test), A ∈ ℝˢ is the depth budget with 1 ≤ A ≺ J, and D the depth of F (GlobalAndLocalRegisters §2.5); A with no subscript is always this budget. An *eye* is an observer at the collection's parameter triple whose fullness is the proposition ready (GlobalAndLocalRegisters, Conventions); ω is an eye and eval = ω.eval. An *internal reader* is an element of Read (HyperfiniteLengthCategoriesPartV §1.1(b)); bounded readers are those of HyperfiniteLengthCategoriesPartV §1.4(c). For an internal world w, p_w is the table of F's price reader at w (GlobalAndLocalRegisters §1.3(a), transferred). Needed tickets and Done(t, w) are those of GlobalAndLocalRegisters §2.6. "Internal" objects are transfers of objects of F; a statement marked internal holds after transfer (HyperfiniteLengthCategories §2.5). The input carries the proposition ready as a field; the statements here use it only through the evaluation rule of GlobalAndLocalRegisters §2.6(c).
- **Modes and ports.** A mode is cold, the transfer of none, or hot(v) = the transfer of some v for an internal place v. The ports of a mode are those of F's clock (SimultaneousFeasibilityOfPrices §1.1(d)); at cold they are the dry ports, which carry no probe labels, so a cold test has exact reads only.
- **Tests, tapes and stitching.** Ports, reads, tests (finite multisets of reads), pull-back t∘g, shifts, "T determines f at depth d", the relation Can and the order S ≤ T are those of PressureLawsAndTaggedPackets §1.6; ex(d, f) is the test with one exact read of f at depth d. Tests bounded by d, tests shifted by x, additive tests on an abelian group, and the calculus of ≤ (transitivity, 0 ≤ T, S + T ≤ U if and only if S ≤ U and T ≤ U, invariance under shifts, T ≤ T shifted by x for x ≥ 0, ex(d, f) ≤ T if and only if T determines f at depth d, a pull-back along a constant map is ≤ every test, and the closure of additive tests under sums, shifts and pull-backs along additive maps) are PressureLawsAndTaggedPacketsPartIV §1.1. Stitching is the relation of SimultaneousFeasibilityOfPrices §1.21, which the stitch law of LocalCore uses; ActivationOfProjectedProducts §2.3(d) defines the same relation, by the same generators, 0 and the same closure under sums and smaller tests, and states its passage to larger tests, pull-backs, shifts and sums. Tapes, their scenes and fares, blank(s), step(a), play(t) and tap(a, f) are those of SimultaneousFeasibilityOfPrices §2.10(a).
- **Three inequalities of the scale.** The library closes inequalities among moderate and tiny quantities by a tactic that displays none; those the routes below use are these three, and every other is written in its route.
  - (S1) M ≥ 2, and every x moderate at G has |x| < M; so x/M is tiny for moderate x. Proof: |x| ≤ v(G)^n for a standard n (HyperfiniteLengthCategoriesPartII §1.2(d)); 1 ≺_v(G) Γ and Γ ≥ 0 give Γ > v(G)^(n+k) for every standard k (HyperfiniteLengthCategoriesPartII §1.1(a)); Γ ≤ Γ^64 ≤ M, the transfer of the inequality G^64 ≤ M of a scale (SimultaneousFeasibilityOfPrices §1.5(a)), with Γ > 1, stated for inputs as 0 ≤ Γ ≤ M (GlobalAndLocalRegisters §2.5(b)). So |x|·v(G)^k < M for every standard k: at k = 0 this is |x| < M, and for all k it is the tininess of x/M; and M ≥ Γ > v(G) ≥ 2.
  - (S2) For tiny d, res(d) = 0; for moderate x, y with x − y tiny, res x = res y (HyperfiniteLengthCategoriesPartII §2.6(b)).
  - (S3) If depth ≼ A, then depth < J: |depth| ≤ 2^n·A for some standard n, and A ≺ J with A ≥ 1 gives J > 2^n·A (HyperfiniteLengthCategoriesPartII §1.1(a), at the scale 2).
- **Two rules for additive tests.** Let t be an additive test on an abelian group A_0, S a test on a type Ω and φ, ψ : Ω → A_0 maps.
  - (R1) If t∘φ ≤ S and t∘ψ ≤ S, then t∘(φ + ψ) ≤ S and t∘(φ − ψ) ≤ S. Proof: pulling the defining inequality t∘(y − y′) ≤ t∘pr₁ + t∘pr₂ back along (φ, ψ) gives t∘(φ − ψ) ≤ t∘φ + t∘ψ ≤ S; with φ the constant 0, t∘(−ψ) ≤ t∘0 + t∘ψ ≤ S, as a pull-back along a constant map is ≤ every test; and then t∘(φ + ψ) = t∘(φ − (−ψ)) ≤ S.
  - (R2) If a test u on a type X is bounded by B and S determines k : Ω → X at depth B, then u∘k ≤ S. Proof: a read of u∘k is (d, ℓ, g∘k) with d ≤ B; two points on which the exact reads of S at depths ≥ d agree also agree on those at depths ≥ B, so they have the same k and the same g∘k; S therefore determines g∘k at depth d and can make the read, exact or probe (PressureLawsAndTaggedPackets §1.6).
- **Conventions with witnesses.**
  - *The twist.* twist(f)(a, b) = b − f(a): on A_x = A_y = ℤ/3 with f the identity, twist(f)(1, 2) = 1, where the other sign gives 2. The choice does not affect the statements: negation is a bijective relabelling, so the read and its negative have the same entropy (2.8(c), along the identity), and for an additive t the tests t∘g and t∘(−g) are each ≤ the other by (R1).
  - *Shifts move later.* late(x, d) has starts s + d; at d = 1 a start 0 becomes 1. Gross values grow with the shift, gross(late(t, d)) = gross(t) + res(d)·rate(x) (4.15(b)), and prices do not move.
  - *Entropy is read at depth one, from zero starts, at cold.* At depth 0 every read would cost nothing (2.7, Checks).
  - *ι₁ = pair(id, 0)*, a ↦ (a, 0), and res(−d) = −res(d) for every d ∈ ℝˢ (HyperfiniteLengthCategoriesPartII §2.6(b)).
- **Words with other meanings.** The *press*, this part's subject in the collection's library, is not the production press of SimultaneousFeasibilityOfPricesPartIV nor the press of ArithmeticTensorProductFormulaPartVI and ArithmeticTensorProductFormulaPartVII. *Flat* (3.13) is not a flat over ℚ of ArithmeticTensorProductFormula. *Ready*, said of a bed (3.11), is neither the proposition ready (HyperfiniteLengthCategoriesPartV §1.2(d)) nor the manuscript's readiness rule, whose place 4.15(b) takes. An *eye* is neither the precision eye(g) of RestrictionSpacesOfStations nor the eye of a layout of GlobalAndLocalRegistersPartII. A *variable* (3.9) is not a naming of GlobalAndLocalRegisters §3.10. A *link* (3.12) is not a framed link of KirbyCalculus. A *stage* is not one of the stages of PressureLawsAndTaggedPacketsPartV or of SimultaneousFeasibilityOfPricesPartIII. A *window* (1.3) is a predicate on worlds, not the interval of HyperfiniteLengthCategoriesPartV §1.1(c). A *menu* (1.3) is a finite set of at most M good tokens (SimultaneousFeasibilityOfPrices §1.7(a)), not the internal predicate on readers of HyperfiniteLengthCategoriesPartV §1.1(b). A *reel* is an internal tape (2.5), not a reel of PressureLawsAndTaggedPacketsPartIV. *Good* is said of tokens (SimultaneousFeasibilityOfPrices §1.7(a)), of worlds (GlobalAndLocalRegisters §§1.3, 2.6), of reels (2.5(c)) and of tests on beds (4.14(a)), and Good(s, w) is the oracle's predicate (HyperfiniteLengthCategoriesPartV §1.4(d)); a *clear* test (4.14(a)) is not a clear command of GlobalAndLocalRegisters §3.10. The play play(x, t) of a test on a variable (3.9(b)) has the starts of x; the play(t) of SimultaneousFeasibilityOfPrices §2.10(a) has zero starts. The letters H, K and B are clamp and test bounds; the horizon of HyperfiniteLengthCategoriesPartII does not occur. h(f) is an entropy, never the heights of SimultaneousFeasibilityOfPrices §1.7(f).
- **Names.** stage, slot, token, window, reel, record, bed and link are the library's names, each defined at first use. Where the manuscript has a name it leads: entropy, variable (the library's slab), admissible (the library's sink), flat (the library's mirror), test on a bed (the library's song), deleting an input, substitution.
- **Sources and statuses.** OAI26TSF is the manuscript on Tate–Shafarevich groups, cited by printed number and page. OAI26lib is the collection's formal library at commit 25d68c0, cited by path and declaration name in plain type, with FP = lean/OAI/NumberTheory/EllipticRank/FQ/Press and ER = lean/OAI/NumberTheory/EllipticRank; these are the library's names, not Lean names of this roadmap. Both are machine-written and unrefereed, and serve as comparisons and locators. *T1*: the route written is complete from Mathlib, the cited sections and earlier sections, and every inequality it uses is written out. Every statement of status T1 has a declaration with a closed term at its locator, in files containing no sorry, axiom or native_decide: it is proved in the collection's Lean development, and nothing is built here; 4.15(d) is the inequality the library's proof of 4.15(c) establishes before it uses tininess, and is stated here. *Definitions*: the part of a section that only defines. A statement only the manuscript makes is one that the manuscript states.

## Layer 1: reading in the residue, stages and rates

The tables of the frame's price reader become elements of R_G by evaluating bounded readers with the eye and taking residues. This layer states how such reads compare, add, scale and sum, defines the stages on which prices are taken and the windows of worlds at which the local price laws hold, and computes rates.

### 1.1 Scores and reads

Fix an eye ω.

(a) For an internal reader r, score(r) = res(eval r) ∈ R. An internal reader r *reads* x ∈ R if r is bounded and eval r ≈ val x. A property p of internal worlds is *on a ticket*, written On(p), if some needed ticket t has p(w) at every internal world w with Done(t, w). On(true) holds, witnessed by the ticket of the empty menu, which is needed (GlobalAndLocalRegisters §2.6).

(b) *Comparison.* If On(p) and r, s are bounded with r(w) ≤ₐ s(w) whenever p(w), then eval r ≤ₐ eval s. If moreover r reads x and s reads y, then r ≤ₐ s on p, or r ≤ s on p, gives x ≤ y; and r ≈ s on p, or r = s on p, gives x = y.

(c) *Calculus.* If r reads x, then eval r is moderate and score(r) = x. If r reads x and s reads y, then r + s reads x + y and r − s reads x − y. For moderate a ∈ ℝˢ, a·r reads res(a)·x and the constant reader a reads res(a); the constant reader 0 reads 0. A bounded r with moderate eval r reads score(r). *Pull-back:* if r reads x, s is bounded, On(p) and s(w) ≈ r(w) whenever p(w), then s reads x. *Between:* if r reads x, s reads y, t is bounded, On(p) and r(w) ≤ t(w) ≤ s(w) whenever p(w), then t reads score(t).

(d) *Blends and sums.* Let μ be an internal finite-support measure on an internal type I, slim and of moderate mass (HyperfiniteLengthCategoriesPartII §§4.10–4.11), and r : I →ᵢ Read an internal family with r(i) reading f(i) for every i. Then blend(μ, r) (HyperfiniteLengthCategoriesPartV §1.4(e)) reads the residue integral ∫ᴿ f dμ. For an internally finite I that is small at G, the reader sum(r) = blend(count(I), r) reads the residue sum Σ_i f(i). Over a probe, if (r_i) is a plot of readers and each r_i reads f(i), then (f(i)) is a plot of R.

Route (T1).
- (b) The ticket t of On(p) is needed and r(w) ≤ₐ s(w) at every w with Done(t, w), so the evaluation rule (GlobalAndLocalRegisters §2.6(c)) gives eval r ≤ₐ eval s. For reads, val x ≈ eval r ≤ₐ eval s ≈ val y gives val x ≤ₐ val y, that is x ≤ y (HyperfiniteLengthCategoriesPartII §2.6(a)); r ≤ s gives r ≤ₐ s, and equality is the two inequalities.
- (c) val x is moderate and eval r − val x is tiny, so eval r is moderate, and res(eval r) = x (HyperfiniteLengthCategoriesPartII §2.6(b)). Sums and differences: eval is ℝˢ-linear (HyperfiniteLengthCategoriesPartV §1.4(b)), bounded readers are closed under sums, differences and multiples (HyperfiniteLengthCategoriesPartV §1.4(c)), and ≈ is compatible with sums (HyperfiniteLengthCategoriesPartII §1.1(b)). Scaling: eval(a·r) = a·eval r ≈ a·val x, as a is moderate, and a ≈ val(res a), so a·val x ≈ val(res(a)·x) (HyperfiniteLengthCategoriesPartII §§1.1(b) and 2.6(b)); eval of the constant a is a (HyperfiniteLengthCategoriesPartV §1.4(b)). Pull-back is (b) in both directions. Between: (b) gives eval r ≤ₐ eval t ≤ₐ eval s, so eval t lies within a tiny amount between two moderate elements and is moderate; then the clause on bounded readers with moderate value.
- (d) Bounded is an internal predicate, so by transfer each r(i) has a bound b(i) with b internal, and |blend(μ, r)(w)| ≤ ∫ b dμ at every w: the blend is bounded. eval blend(μ, r) = ∫ eval r(i) dμ(i) (HyperfiniteLengthCategoriesPartV §1.4(e)); the family i ↦ eval r(i) is legal (HyperfiniteLengthCategoriesPartV §1.4(a)) with eval r(i) ≈ val f(i), so the integral is ≈ val ∫ᴿ f dμ (HyperfiniteLengthCategoriesPartII §4.11(d)). For small I, count(I) is slim of moderate mass and ∫ᴿ f d count(I) = Σ_i f(i) (HyperfiniteLengthCategoriesPartII §4.12(a)–(b)). Plots: f(i) = res(eval r(i)) by (c), and eval and res preserve plots (HyperfiniteLengthCategoriesPartV §1.4(a), HyperfiniteLengthCategoriesPartII §2.7(a)).

*Needs:* GlobalAndLocalRegisters §§2.5 and 2.6; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategoriesPartII 1.1; HyperfiniteLengthCategoriesPartII 1.2; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartII 2.7; HyperfiniteLengthCategoriesPartII 4.10; HyperfiniteLengthCategoriesPartII 4.11; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartV 1.1; HyperfiniteLengthCategoriesPartV 1.2; HyperfiniteLengthCategoriesPartV 1.4.

Locators: OAI26lib FP/Reads.lean (score, Reads, On, on_true, On.eval_ale, Reads.ale, Reads.le, Reads.aeq, Reads.eq, Reads.mod, Reads.score_eq, Reads.add, Reads.sub, Reads.mul, reads_const, reads_zero, reads_score, Reads.pull, reads_between, reads_blend, sumRead, reads_sum, plot_reads).

*Status:* definitions and T1.

**Checks.**

- *On never holds of the false property.* For every needed ticket t, GlobalAndLocalRegisters §2.6(b) gives an internal world w with Done(t, w), so On(false) fails and the comparison (b) is never vacuous.
- *Scaling needs a moderate factor.* The constant reader M is bounded and eval of it is M, which is not moderate (M ≥ Γ > v(G)^n for every standard n), so it reads no element of R; res(M) = 0 is a junk value, and "the constant a reads res(a)" fails at a = M.
- *The sum counts, it does not average.* For I the transfer of a two-point type, small at G, and r the constant readers 1 and 2, sum(r) is the constant reader 3 and reads res(3) = res(1) + res(2); the uniform average would give 3/2.

### 1.2 Tokens, slots and stages

(a) Tok, Slot and Stage are the transfers of the type of tokens of F's catalog, of the slots of its token catalog and of the contexts over the token catalog (SimultaneousFeasibilityOfPrices §§1.1(c) and 1.2), and Mode the transfer of the type of modes of F's clock. For t ∈ Tok: depth(t) ∈ ℝˢ, size(t) = the volume of its shape, Fits(t) = Fits_M(t), Good(t) as in SimultaneousFeasibilityOfPrices §1.7(a), and slot(t) = key(t), each transferred.

(b) A token t is *active* if depth(t) ≼ A, size(t) is moderate and Fits(t). Active tokens are good. A slot is *awake* if it is slot(t) for an active token t.

(c) A stage c has an internally finite index type idx(c) and slots s_i(c), i ∈ idx(c). It is *sound* if idx(c) is small at G (HyperfiniteLengthCategoriesPartII §2.7(d)) and every s_i(c) is awake. There are stages single(s) for a slot s, c ⊔ d, and Π_i c_i for an internally finite I and an internal family c : I →ᵢ Stage, the transfers of the single, juxtaposed and indexed contexts. single(s) is sound for awake s; c ⊔ d is sound for sound c and d; Π_i c_i is sound when I is small and every c_i is sound.

Route (T1). Active ⇒ good: Fits holds, and depth(t) < J by (S3), so depth(t) ≤ J, which is the transferred condition of SimultaneousFeasibilityOfPrices §1.7(a). single(s): its index type is the transfer of a one-point type, small (HyperfiniteLengthCategoriesPartII §4.12(a)), and its slot is s. c ⊔ d: its index type is the internal sum of idx(c) and idx(d), internally finite of cardinality the sum, moderate (HyperfiniteLengthCategoriesPartII §1.2(d)), and each of its slots is a slot of c or of d. Π: the internal dependent sum of small types over a small base is small (HyperfiniteLengthCategoriesPartII §4.12(a)), and each slot is a slot of some c_i.

*Needs:* GlobalAndLocalRegisters §2.5; SimultaneousFeasibilityOfPrices §§1.1, 1.2 and 1.7; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategories 3.6; HyperfiniteLengthCategoriesPartII 1.1; HyperfiniteLengthCategoriesPartII 1.2; HyperfiniteLengthCategoriesPartII 2.7; HyperfiniteLengthCategoriesPartII 4.12.

Locators: OAI26lib FP/Context.lean (sumObj, small_sum, toks, Tok, slots, Slot, modes, Mode, cold, hot, contexts, Stage, Tok.depth, Tok.size, Tok.Fits, Tok.Good, Tok.slot, Tok.Active, Tok.Active.good, Slot.Awake, Stage.idx, Stage.alphabet, Stage.atSlot, Stage.Sound, Stage.single, Stage.prod, Stage.pi, Stage.Sound.prod, Stage.sound_single, Stage.Sound.pi).

*Status:* definitions and T1.

**Checks.**

- *The empty stage.* The stage with empty index type is sound: its index type has cardinality 0, and no slot needs to be awake; c ⊔ (empty stage) has an index type of the cardinality of idx(c).
- *The budget, computed.* Token depths are transfers of natural numbers, so depth(t) ≥ 0 (SimultaneousFeasibilityOfPrices §1.2(b)). A token of depth at most 2A has depth ≼ A, as |depth| ≤ 2^1·A, and A ≺ J gives J > 2A ≥ depth: such a token is good if it fits. A good token of depth J is not active, since J ≼ A would contradict A ≺ J.

### 1.3 Windows

For a frame F, a context c over the token catalog and a world w, *Window(F, c, w)* means: some menu m has Prices(E, m, p_w) (SimultaneousFeasibilityOfPrices §1.7(c)), the slot list of c fits m, and every slot of c is key(t) for some t ∈ m. Then Local(p_w, c, 1/M) (SimultaneousFeasibilityOfPrices §1.3(d)). For a stage c and an internal world w, window(c, w) is the transfer of Window(F, c, w) at the internal frame of z.

**Statement.** If c is a sound stage, then internally every slot of c is the key of a good token, card idx(c) ≤ M and the slot list of c has at most M^5 slots; and On(window(c)).

Route (T1). Prices(E, m, p) gives Local(p, c, 1/M) for every c whose slot list fits m (SimultaneousFeasibilityOfPrices §1.7(c)). For sound c, every slot is awake and active tokens are good (1.2(b)), which transfers; |idx(c)|ₕ is moderate, so it is ≤ M by (S1), and M ≤ M^5. On: by transfer choose good tokens t_i with s_i(c) = key(t_i); m = {t_i} has at most card idx(c) ≤ M good tokens, so it is a menu; the ticket menu(m) is requested (GlobalAndLocalRegisters §1.3), hence needed (GlobalAndLocalRegisters §2.6); Done(menu(m), w) is Prices(E, m, p_w) (SimultaneousFeasibilityOfPrices §1.7(h)), and the slot list of c fits m, having at most M^5 slots, each the key of a token of m.

*Needs:* §§1.1 and 1.2; GlobalAndLocalRegisters §§1.3, 2.5 and 2.6; SimultaneousFeasibilityOfPrices §§1.3, 1.5 and 1.7; SimultaneousFeasibilityOfPrices §1.2 (for the second Check only); HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategoriesPartII 1.1; HyperfiniteLengthCategoriesPartII 1.2.

Locators: OAI26lib FP/Window.lean (Window, Window.db, window, Stage.Sound.pure, Stage.Sound.size, Stage.Sound.on).

*Status:* definitions and T1.

**Checks.**

- *The empty stage.* For the context with no slots, Window(F, c, w) holds exactly when some menu has Prices at w; the empty menu does at every good world (GlobalAndLocalRegisters §1.3(c)), and On(window(empty stage)) is witnessed by the ticket of the empty menu.
- *Auxiliary slots are excluded.* A context with an auxiliary slot aux(a) never has a window: no token of a menu has key equal to aux(a), slots of the token catalog being keys or auxiliaries (SimultaneousFeasibilityOfPrices §1.2(c)); so such a stage is not sound, as its slot is not awake.

### 1.4 Rates

(a) The *reader of a slot* s is w ↦ rate_(p_w)(s) (SimultaneousFeasibilityOfPrices §1.1(d)), a bounded reader (GlobalAndLocalRegisters §1.3(b)); rate_ω(s) is its score. For every token t, active or not, and every internal world w with window(single(slot t), w): 0 ≤ rate_(p_w)(slot t) ≤ size(t). Hence the reader of an awake slot reads its rate, and for active t, 0 ≤ rate_ω(slot t) ≤ res(size t).

(b) The *rate reader* of a stage c is w ↦ Σ_i rate_(p_w)(s_i(c)), and rate_ω(c) is its score. For sound c the rate reader reads rate_ω(c), and rate_ω(c) = Σ_i rate_ω(s_i(c)), the residue sum over idx(c). For sound c, d and small I with sound c_i: rate_ω(c ⊔ d) = rate_ω(c) + rate_ω(d) and rate_ω(Π_i c_i) = Σ_i rate_ω(c_i).

Route (T1).
- (a) Lower bound: at a world of the window, LocalCore gives p(c, none, 0, 0) = 0 for c = single(slot t), and Invariant (in Blanket) gives p(c, none, 0, 0) ≤ p(c, none, 0, ex(1, id)) = rate_p(slot t), as 0 ≤ ex(1, id) (PressureLawsAndTaggedPacketsPartIV §1.1). Upper bound: Prices gives rkey_p(t′) ≤ vol(t′) for the member t′ of the menu with key(t′) = slot(t), and t′ = t, keys being injective (SimultaneousFeasibilityOfPrices §1.1(e)). Reads: 1.1(c) between the constant readers 0 and size(t) on window(single(slot t)), which is on a ticket by 1.3 (single(slot t) being sound for active t, 1.2(c)); the bounds on rate_ω(slot t) are then 1.1(b).
- (b) For small idx(c), the rate reader is sum(r) for the internal family r of the readers of the slots, each reading its rate by (a), so 1.1(d) gives the read of Σ_i rate_ω(s_i(c)); its score is rate_ω(c) by 1.1(c). For ⊔ and Π the readers agree at every world (a sum over a sum and over a dependent sum), and 1.1(b) with On(true) gives the equalities.

*Needs:* §§1.1–1.3; GlobalAndLocalRegisters §1.3; SimultaneousFeasibilityOfPrices §§1.1, 1.3 and 1.7; PressureLawsAndTaggedPacketsPartIV §1.1; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartV 1.4.

Locators: OAI26lib FP/Rates.lean (Slot.reader, Slot.rate, Slot.bounded, Tok.rate_margin, Slot.Awake.reads, Tok.Active.awake, Tok.Active.rate_nn, Tok.Active.rate_le, Stage.rateRead, Stage.rate, Stage.Sound.sum_reads, Stage.Sound.rate_reads, Stage.Sound.rate_prod, Stage.Sound.rate_pi).

*Status:* definitions and T1.

**Checks.**

- *A slot of volume 0.* For an active token t whose shape has volume 0, 0 ≤ rate_ω(slot t) ≤ res(0) = 0, so rate_ω(slot t) = 0.
- *The empty stage* has rate 0, an empty residue sum, and rate_ω(c ⊔ empty stage) = rate_ω(c).
- *The lower bound needs no window.* At every world, Blanket forces p(c, none, 0, 0) = 0, since the block with starts 0 and no test is clamped by 0, so that its quote is bounded by 0·M^20 (GlobalAndLocalRegisters §1.3(b), at d = 0); with Invariant this gives rate_(p_w)(s) ≥ 0 everywhere. Only the upper bound by size(t) uses the menu of the window.

### Examples

The constant readers and the two-point sum (1.1); the empty stage, sound, with a window at every good world and rate 0 (1.2–1.4); a slot of volume 0, of rate 0 (1.4).

### Dependencies

1.1 needs GlobalAndLocalRegisters §§2.5 and 2.6, HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategories 4.9, HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 1.2, HyperfiniteLengthCategoriesPartII 2.6, HyperfiniteLengthCategoriesPartII 2.7, HyperfiniteLengthCategoriesPartII 4.10, HyperfiniteLengthCategoriesPartII 4.11, HyperfiniteLengthCategoriesPartII 4.12, HyperfiniteLengthCategoriesPartV 1.1, HyperfiniteLengthCategoriesPartV 1.2 and HyperfiniteLengthCategoriesPartV 1.4. 1.2 needs GlobalAndLocalRegisters §2.5, SimultaneousFeasibilityOfPrices §§1.1, 1.2 and 1.7, HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategories 3.6, HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 1.2, HyperfiniteLengthCategoriesPartII 2.7 and HyperfiniteLengthCategoriesPartII 4.12. 1.3 needs 1.1, 1.2, GlobalAndLocalRegisters §§1.3, 2.5 and 2.6, SimultaneousFeasibilityOfPrices §§1.3, 1.5 and 1.7, HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategoriesPartII 1.1 and HyperfiniteLengthCategoriesPartII 1.2, and its second Check SimultaneousFeasibilityOfPrices §1.2. 1.4 needs 1.1–1.3, GlobalAndLocalRegisters §1.3, SimultaneousFeasibilityOfPrices §§1.1, 1.3 and 1.7, PressureLawsAndTaggedPacketsPartIV §1.1, HyperfiniteLengthCategoriesPartII 2.6, HyperfiniteLengthCategoriesPartII 4.12 and HyperfiniteLengthCategoriesPartV 1.4.

## Layer 2: tapes, records and entropy

The fare of an internal tape is read in the residue, exactly for steps and between two steps for a clamped tape. A *record* packages a good reel with the residue its reader reads, and records add, compare and stitch. The entropy of an exact read is the record of its cold tap at depth one; it is bounded by the rate, scales with the depth, and is subadditive, at one table and in the residue.

### 2.5 Fares of internal tapes

(a) *The step at one table.* Let α be alphabets over a type W, K a clock, p a table and c a context with Local(p, c, err) (SimultaneousFeasibilityOfPrices §1.3(d)). For every mode v and every real a: |fare_p(v, step(a)) − a·Σ_i rate_p(slot i)| ≤ |a|·err.

(b) A *reel* on a stage c at a mode v is an internal tape on c at the ports of v. Its reader is w ↦ fare_(p_w)(v, x), a bounded reader (GlobalAndLocalRegisters §1.3(b)), and fare_ω(x) is its score. For sound c and moderate a, the reader of step(c, v, a) reads res(a)·rate_ω(c); so fare_ω(step(c, v, a)) = res(a)·rate_ω(c), and step(c, v, 0) reads 0.

(c) Clamp(x, a) is the transfer of Clamp of the block of x (SimultaneousFeasibilityOfPrices §1.7(a)). A reel x at v is *clean* if its test is qualified for admits(book, v) (GlobalAndLocalRegisters §1.2), and *good* if c is sound, x is clean and Clamp(x, a) holds for a moderate a. The reader of a good reel reads its fare; for good reels x, y on c at v with scene(x) ≤ scene(y) internally, fare_ω(x) ≤ fare_ω(y); and step(c, v, a) is good for sound c and moderate a.

Route (T1).
- (a) Put r = Σ_i rate_p(slot i). For real x write x = |x|·y with y = ±1. The bound of Local gives fare_p(none, step y) ≤ y·r + err, and cold scaling (SimultaneousFeasibilityOfPrices §2.10(d)) gives fare_p(none, step x) = |x|·fare_p(none, step y) ≤ x·r + |x|·err. step(x) at v and the cold step(y) stitch to step(x + y) (SimultaneousFeasibilityOfPrices §2.10(c)), so the stitch law of LocalCore gives fare_p(v, step(x + y)) ≤ fare_p(v, step x) + y·r + |y|·err. With (x, y) = (a, −a) and fare_p(v, step 0) = 0 (the zero law) this is fare_p(v, step a) ≥ a·r − |a|·err; with (x, y) = (0, a) it is fare_p(v, step a) ≤ a·r + |a|·err.
- (b) a·(rate reader) reads res(a)·rate_ω(c) (1.1(c), 1.4(b)). At a world of window(c), (a) with err = 1/M (1.3) bounds the difference of the two readers by |a|/M, which is tiny by (S1); pull-back (1.1(c)) with On(window(c)) (1.3).
- (c) Clamp(x, a) gives scene(step(−a)) ≤ scene(x) ≤ scene(step a) (SimultaneousFeasibilityOfPrices §2.10(b)); Invariant, part of Blanket, makes fare_(p_w) monotone in the scene at every world (SimultaneousFeasibilityOfPrices §2.10(d)); so 1.1(c) between, with On(true), and (b) at ±a. Monotonicity is 1.1(b). step(c, v, a): its test is empty, so qualified, and it is clamped by |a|.

*Needs:* §§1.1–1.4; GlobalAndLocalRegisters §§1.2, 1.3 and 2.5; SimultaneousFeasibilityOfPrices §§1.3, 1.5, 1.7 and 2.10; HyperfiniteLengthCategoriesPartII 1.1; HyperfiniteLengthCategoriesPartII 1.2; HyperfiniteLengthCategoriesPartII 2.6.

Locators: OAI26lib FP/Fare.lean (span, a private theorem, for (a); tapes, Reel, Reel.step, Reel.reader, Reel.fare, Reel.bounded, Reel.reads_step, Reel.Clamp, Reel.Clean, Reel.Good, Reel.Good.reads, Reel.Good.mono, Reel.good_step, Reel.fare_step, Reel.reads_zero, Reel.Reads_fare).

*Status:* definitions and T1.

Comparison. SimultaneousFeasibilityOfPrices §5.18(c) bounds the cold step at a sound wallet by the wallet's rates and errors; (a) bounds the step at every mode by the table's own rates and the error of Local.

**Checks.**

- *Degenerate values.* At a = 0, (a) reads |fare_p(v, step 0)| ≤ 0, the zero law of LocalCore; at err = 0 it is the identity fare_p(v, step a) = a·Σ_i rate_p(slot i).
- *The sign of a.* At a = −1, (a) reads |fare_p(v, step(−1)) + Σ_i rate_p(slot i)| ≤ err. The hypotheses of (a) do not make the centre −Σ_i rate_p(slot i) nonpositive, Local being a law at c alone: over the alphabet {0, 1} at every slot, the table equal to −1 at the queries whose context has one slot and to 0 at all others, with c of two slots, satisfies LocalCore(p, c) (every value at c is 0) and Local(p, c, 2), as 0 ≤ 2 − s₁ − s₂ for |s₁|, |s₂| ≤ 1; its singleton rates are −1, the centre is 2, and (a) reads |0 − 2| ≤ 2. For the tables p_w of the price reader the singleton rates are ≥ 0 at every world (1.4, Checks), so the centre is ≤ 0; and Invariant with the zero law, both from Blanket, gives fare_(p_w)(v, step(−1)) ≤ fare_(p_w)(v, step 0) = 0, since scene(step(−1)) ≤ scene(step 0), as ex(−1, f) ≤ ex(0, f).
- *Hot and cold agree on steps.* By (b), fare_ω(step(c, v, 1)) = rate_ω(c) at every mode v, cold or hot.

### 2.6 Records

(a) For reels x on c and y on d at v, x ⊔ y is a reel on c ⊔ d. A good reel is clamped by M. If x and y are good, then x ⊔ y is good and On(w ↦ |reader(x ⊔ y)(w) − reader(x)(w) − reader(y)(w)| ≤ 1/M).

(b) x *records* a ∈ R if x is good and its reader reads a. A good x records fare_ω(x); for sound c and moderate a, step(c, v, a) records res(a)·rate_ω(c), and step(c, v, 0) records 0.

(c) If x records a, then fare_ω(x) = a. Let x on c and y on d, reels at the same mode v, record a and b. Then x ⊔ y records a + b; if their blocks are internally Same (SimultaneousFeasibilityOfPrices §2.9(b)), a = b; if reader(x)(w) ≤ reader(y)(w) (respectively =) at every world, a ≤ b (respectively a = b); if c = d and scene(x) ≤ scene(y) internally, a ≤ b. *Stitching:* if moreover a reel q on any stage at any mode records u, and reader(x)(w) ≤ reader(y)(w) + reader(q)(w) at every world w with window(c, w), then a ≤ b + u.

Route (T1).
- (a) A good reel is clamped by a moderate a ≤ M (S1). x ⊔ y is clean, the qualified tests being closed under pull-backs and sums (GlobalAndLocalRegisters §1.2(a)), and clamped by the larger of the two bounds. The ticket: let j be the joint at v of the two blocks. It has 2 ≤ M blocks (S1), each clamped by M with good key slots (1.3), and the block of x ⊔ y is Same as the product of the two blocks (SimultaneousFeasibilityOfPrices §2.9(b)–(c)), so the product has at most M^5 slots (1.3 for c ⊔ d). The ticket add(j) is requested, both tests being qualified (GlobalAndLocalRegisters §1.3), hence needed; Adds gives |cost(v, Π) − Σ cost| ≤ 1/M at the worlds where it is done, and cost(v, Π) = fare(v, x ⊔ y) by Invariant (SimultaneousFeasibilityOfPrices §§1.7(g) and 2.9(b)).
- (b) 2.5(b)–(c).
- (c) fare_ω(x) = a is 1.1(c). Products: 1.1(c) for the sum of the two reads, and pull-back along (a), 1/M being tiny (S1). Same: the costs are equal at every world by Invariant (SimultaneousFeasibilityOfPrices §2.9(b)), then 1.1(b) with On(true). Readers compared at every world: 1.1(b) with On(true). Scenes: 2.5(c). Stitching: 1.1(b) with On(window(c)) (1.3), for the reader of x against the sum of the readers of y and q.

*Needs:* §§1.1–1.3 and 2.5; GlobalAndLocalRegisters §§1.2, 1.3, 2.5 and 2.6; SimultaneousFeasibilityOfPrices §§1.4, 1.5, 1.7, 2.9 and 2.10; HyperfiniteLengthCategoriesPartII 1.1; HyperfiniteLengthCategoriesPartII 1.2.

Locators: OAI26lib FP/Record.lean (Stage.Sound.pure_all, Reel.prod, Reel.Clamp.mono, Reel.Good.clamp_M, Reel.Good.prod, Reel.Good.prod_on, Record, Reel.Good.record, Stage.Sound.step, Stage.Sound.zero, Record.fare, Record.prod, Record.same, Record.cmp, Record.same_read, Record.stitch, Record.mono).

*Status:* definitions and T1.

**Checks.**

- *The zero reel adds nothing.* For a good x on c and a sound d, x ⊔ step(d, v, 0) records fare_ω(x) + 0.
- *Readers add only up to 1/M, records add exactly.* Adds bounds the defect of additivity of the readers by 1/M, which need not vanish; it is tiny by (S1), so the records of (c) add exactly in R.
- *Stitching with a zero reel.* With q = step(e, cold, 0), which records 0, the stitching clause reads a ≤ b whenever reader(x) ≤ reader(y) + reader(q) on the window of c.

### 2.7 Exact reads and their entropy

(a) An *exact read* on a stage c is an internal map f from the symbols Ω_c to some type (the library's shot). tap(f, v, a) is the reel with zero starts and test ex(a, f) at v, and one(f) = tap(f, cold, 1). For sound c and moderate a, tap(f, v, a) is good. The *entropy* of f is h_ω(f) = fare_ω(one f).

(b) Let c be sound. Then one(f) records h(f), and 0 ≤ h(f) ≤ rate_ω(c). For moderate a ≥ 0, tap(f, cold, a) records res(a)·h(f), and fare_ω(tap(f, v, a)) ≤ res(a)·h(f) at every mode v. For f injective (internally), h(f) = rate_ω(c), and fare_ω(tap(f, v, a)) = res(max(a, 0))·rate_ω(c) for every moderate a. For moderate a ≤ b, res(a)·h(f) − fare_ω(tap(f, v, a)) ≤ res(b)·h(f) − fare_ω(tap(f, v, b)).

Route (T1).
- Good: exact tests are qualified (GlobalAndLocalRegisters §1.2(a)), and tap(f, v, a) is clamped by max(a, 0) (SimultaneousFeasibilityOfPrices §2.10(f)).
- Bounds: 2.6(c) with scene(0) ≤ scene(tap(f, cold, 1)) and with scene(tap(f, cold, 1)) ≤ scene(step 1), the clamp, where step(1) records rate_ω(c) (2.6(b)).
- Cold scaling: at a world of window(c), fare(none, tap(a, f)) = a·fare(none, tap(1, f)) for a ≥ 0 (SimultaneousFeasibilityOfPrices §2.10(d)); then 1.1(b) on window(c).
- At v: the zero tape at v and the cold tap(a, f) stitch to tap(a, f) at v (SimultaneousFeasibilityOfPrices §2.10(c)); 2.6(c) stitching with step(c, v, 0), which records 0.
- Injective f: scene(step a) ≤ ex(a, id) ≤ ex(a, f), as f determines the symbol, and step(0) = 0 ≤ tap for a ≤ 0; the clamp gives the other side.
- The last claim: tap(a, f) at v and the cold tap(b − a, f) stitch to tap(b, f). The zero starts come from the step 0 at v with the cold step 0, the scenes of the two taps lying above those of the zero tapes (SimultaneousFeasibilityOfPrices §2.10(c), passage to larger tests, ActivationOfProjectedProducts §2.3(d)), and ex(b, f) is the generator built from the read ex(a, f) of the first tap and ex(b − a, f) ≤ the scene of the second. 2.6(c) gives fare_ω(tap(f, v, b)) ≤ fare_ω(tap(f, v, a)) + res(b − a)·h(f), and res(b − a) = res b − res a (HyperfiniteLengthCategoriesPartII §2.6(b)).

*Needs:* §§1.1–1.4, 2.5 and 2.6; GlobalAndLocalRegisters §1.2; SimultaneousFeasibilityOfPrices §§1.21 and 2.10; ActivationOfProjectedProducts §2.3; PressureLawsAndTaggedPacketsPartIV §1.1; HyperfiniteLengthCategoriesPartII 2.6.

Locators: OAI26lib FP/Scan.lean (Shot, scans, Scan, Scan.tap, Scan.one, Scan.good, Scan.h, Scan.recOne, Scan.nn, Scan.le_rate, Scan.scaled, Scan.inj, Scan.step_like, Scan.cool, Scan.gap). OAI26TSF Definition 10.12 (p. 278) takes the entropy of an exact read as the global test value with zero starts and the read at depth one.

*Status:* definitions and T1.

Comparison. GlobalAndLocalRegisters §3.9(b) defines the entropy reader of a bundle, the table's ent of the image of its label, at the level of one table; h_ω is its counterpart for exact reads on a stage, evaluated by an eye in the residue. No statement here uses the entropy readers of bundles.

**Checks.**

- *Depth one, not zero.* tap(f, cold, 0) has scene reveals(0) + ex(0, f), and reveals(0) determines every map at depth 0, so the scene and scene(0) are each ≤ the other and its fare is 0 for every f. An entropy read at depth 0 would vanish identically, while at depth 1 an injective read has h = rate_ω(c).
- *Constant reads.* For a constant f, ex(1, f) ≤ every test, so one(f) and step(c, cold, 0) have scenes each ≤ the other, and h(f) = 0.
- *One slot.* On single(s) for an awake slot s, the identity of the symbols is injective and h(id) = rate_ω(s).
- *Negative depths.* For injective f and a = −1, fare_ω(tap(f, v, −1)) = res(0)·rate_ω(c) = 0: the scene of the tap lies between scene(0) and scene(0).
- *The gap at a = 0, b = 1* reads −fare_ω(tap(f, v, 0)) = 0 ≤ h(f) − fare_ω(tap(f, v, 1)): the hot fare at depth 1 is at most the cold one, the clause before it at a = 1.

### 2.8 Projections, marginals and subadditivity

(a) *Projections of contexts.* Let α be alphabets over a type W, c and d contexts over α and f : Ω_c → Ω_d. d is a *projection of c along f* if some injection i : I_d → I_c has slot_d(j) = slot_c(i(j)) and, for all x ∈ Ω_c, the j-th symbol of f(x) equals the i(j)-th symbol of x. Identities, composites, the projections of c ⊔ d onto c and onto d along the two coordinates, of Π_j c_j onto c_j along evaluation, products of two projections (c ⊔ e onto d ⊔ e′ along f × g) and reindexings (along their symbol bijections, SimultaneousFeasibilityOfPrices §1.3(a)) are projections. If d is a projection of c along f, then some context e and some reindexing r of c to d ⊔ e have f(x) = the first component of r(x) for all x.

(b) If c is a sound stage and internally d is a projection of c along some map, then d is sound.

(c) For exact reads x on a stage c and y on a stage d, x is *marginal* to y if internally some projection f of c onto d has x(a) = x(b) if and only if y(f(a)) = y(f(b)), for all a, b. If c is sound and x is marginal to y, then h(x) = h(y).

(d) *Subadditivity.* Let c be sound. If x, y, z are exact reads on c and internally y(a) = y(b) and z(a) = z(b) imply x(a) = x(b), then h(x) ≤ h(y) + h(z). If I is internally finite and small, (y_i) is an internal family of exact reads on c and internally (y_i(a) = y_i(b) for all i) implies x(a) = x(b), then h(x) ≤ Σ_i h(y_i). The entropy is legal in the stage, the read and the proof of soundness: over a probe, a plot of sound stages with a plot of exact reads on them gives a plot of entropies (HyperfiniteLengthCategories §4.9).

(e) *Subadditivity at one table.* Let α be alphabets over W, K a clock, p a table and c a context with LocalCore(p, c) (SimultaneousFeasibilityOfPrices §1.3(c)). Let x and y_i, for i in a finite set s, be maps from Ω_c to arbitrary types such that y_i(a) = y_i(b) for all i ∈ s implies x(a) = x(b). Then ent_p(c, x) ≤ Σ_(i∈s) ent_p(c, y_i). In particular ent_p(c, x) ≤ ent_p(c, y) + ent_p(c, z) when (y, z) determines x; ent_p(c, x) ≤ 0 for constant x; and ent_p(c, x) ≥ 0, from y = z = x.

Route (T1).
- (a) Direct from the definition; for the last clause, e indexes the complement of the range of i, and r is assembled from i and the inclusion of the complement.
- (b) card I_d ≤ card I_c by the injection, so I_d is small (HyperfiniteLengthCategoriesPartII §4.12(a)), and every slot of d is a slot of c, hence awake.
- (c) By (a) and SimultaneousFeasibilityOfPrices §2.9(d) (taps along a reindexing that respects the partitions, and a tap through the first factor), one(x) has a block Same as that of one(y) ⊔ the zero reel on e; d and e are sound by (b), being projections of c (e along the second component of r); one(y) ⊔ step(e, cold, 0) records h(y) + 0 (2.6(b)–(c), 2.7(b)), and reels with Same blocks record the same value (2.6(c)).
- (e) Pair: the cold taps tap(1, y) and tap(1, z) stitch to the tap of (y, z) (SimultaneousFeasibilityOfPrices §2.10(c)), whose scene lies above that of tap(1, x), as (y, z) determines x; so they stitch to tap(1, x) as well (passage to smaller tests, SimultaneousFeasibilityOfPrices §1.21, ActivationOfProjectedProducts §2.3(d)), and the stitch law of LocalCore gives ent_p(c, x) ≤ ent_p(c, y) + ent_p(c, z). Family: induction on s (Mathlib `Finset.induction_on`). For s empty, x is constant; the two zero tapes stitch to a tape whose scene lies above that of tap(1, x), and the zero law gives ent_p(c, x) ≤ 0 + 0. For s with an element i added, the pair bound with y_i and the joint read of the other y_j, then the bound for the smaller set applied to that joint read, which the other y_j determine.
- (d) At a world of window(c), Local(p_w, c, 1/M) holds (1.3), hence LocalCore(p_w, c), and (e), transferred, bounds the reader of one(x) by the sum of the readers of the one(y_i); then 2.6(c) stitching for the pair, and for the family 1.1(d) for the reads of the sum and 1.1(b) on window(c). Legality from 1.1(d), plots of readers giving plots of residues.

*Needs:* §§1.1–1.3, 2.6 and 2.7; SimultaneousFeasibilityOfPrices §§1.1, 1.3, 1.21, 2.9 and 2.10; ActivationOfProjectedProducts §2.3; PressureLawsAndTaggedPacketsPartIV §1.1; HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategoriesPartII 4.12; Mathlib `Finset.induction_on`.

Locators: OAI26lib FP/Project.lean (Ctx.Project, Project.refl, Project.comp, Project.fst, Project.snd, Project.proj, Project.prod, Project.of_reindex, Project.split) and FP/Marginal.lean (Stage.Sound.project, Scan.Marginal, Scan.marginal, Scan.pair_le, Scan.many_le, Scan.hs, Scan.legal_h; local_pair and local_many, private theorems, for (e)). OAI26TSF, in Section 10.2.3 (p. 284), derives the subadditivity of entropy from subadditivity in the positions.

*Status:* definitions and T1.

Comparison, not applied. (c) and (d) are, for the price h, the counterparts of three laws of the Shannon entropy of joint labels on a probability space, invariance under relabelling, monotonicity and subadditivity; EntropyAndSourceCoding §1.1 states relabelling, monotonicity and submodularity, of which subadditivity is the case of disjoint index sets. Here h is a price: the laws used are hypotheses on the tables of the frame's price reader, namely Invariant at every world (from Blanket), LocalCore with its stitch law at the worlds of a window (from Prices) and, for the records of products in (c), Adds at the worlds of the ticket of a joint (2.6(a)), with the clamp and rate bounds. No probability space occurs. In (d) and (e) the scene of tap(1, x) lies below that of the tap of the joint read of y and z, which is stitched from the two cold taps, and the bound at each world is the stitch law for these three tapes, not the chain rule and the nonnegativity of conditional entropy and of mutual information by which EntropyAndSourceCoding §1.1 proceeds. SimultaneousFeasibilityOfPrices §5.18(b) states cold subadditivity for juxtaposed blocks at a sound wallet; (e) is subadditivity of reads on one context.

**Checks.**

- *The empty family.* The hypothesis makes x constant, and (d) reads h(x) ≤ 0, so h(x) = 0 by 2.7(b); (e) gives ent_p(c, x) = 0 for constant x under LocalCore alone.
- *Subadditivity is not additivity.* For y = z = x the hypothesis holds and (d) reads h(x) ≤ 2h(x), strict as soon as h(x) > 0; at one table, the same choice gives ent_p(c, x) ≥ 0 from LocalCore alone.
- *Marginals along a coordinate.* For sound stages c and d, the read (a, b) ↦ y(b) on c ⊔ d is marginal to y along the second projection, and has entropy h(y): adding an unread factor changes nothing.

### Examples

The step identity at a = 0 and a = −1 (2.5); records with a zero reel (2.6); the entropies of constant, injective and one-slot reads and the vanishing of every tap at depth 0 (2.7); the empty family and the pair y = z = x (2.8).

### Dependencies

2.5 needs 1.1–1.4, GlobalAndLocalRegisters §§1.2, 1.3 and 2.5, SimultaneousFeasibilityOfPrices §§1.3, 1.5, 1.7 and 2.10, HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 1.2 and HyperfiniteLengthCategoriesPartII 2.6; its clause (a) needs SimultaneousFeasibilityOfPrices §§1.3 and 2.10 only. 2.6 needs 1.1–1.3, 2.5, GlobalAndLocalRegisters §§1.2, 1.3, 2.5 and 2.6, SimultaneousFeasibilityOfPrices §§1.4, 1.5, 1.7, 2.9 and 2.10, HyperfiniteLengthCategoriesPartII 1.1 and HyperfiniteLengthCategoriesPartII 1.2. 2.7 needs 1.1–1.4, 2.5, 2.6, GlobalAndLocalRegisters §1.2, SimultaneousFeasibilityOfPrices §§1.21 and 2.10, ActivationOfProjectedProducts §2.3, PressureLawsAndTaggedPacketsPartIV §1.1 and HyperfiniteLengthCategoriesPartII 2.6. 2.8 needs 1.1–1.3, 2.6, 2.7, SimultaneousFeasibilityOfPrices §§1.1, 1.3, 1.21, 2.9 and 2.10, ActivationOfProjectedProducts §2.3, PressureLawsAndTaggedPacketsPartIV §1.1, HyperfiniteLengthCategories 4.9 and HyperfiniteLengthCategoriesPartII 4.12; its clause (a) needs SimultaneousFeasibilityOfPrices §§1.1 and 1.3 only, and its clause (e) SimultaneousFeasibilityOfPrices §§1.3, 1.21 and 2.10, ActivationOfProjectedProducts §2.3 and PressureLawsAndTaggedPacketsPartIV §1.1.

## Layer 3: variables, links and admissibility

A variable codes the symbols of a context injectively in an abelian group and carries starts whose test is additive on the group; its tests are played as tapes with those starts. Four stitchings of plays of variables carry the deletion and substitution inequalities of Layer 4. Beds are the internal variables over the token catalog; links between them are additive maps, admissible when the entropy of the difference read is bounded by the rate of the target, and a bed is flat when its identity is admissible.

### 3.9 Variables

Let α be alphabets over a type W.

(a) A *variable* over α (the manuscript's variable, Definition 10.15; the library's slab) consists of a context c over α, an abelian group A_x, a *coding* code : Ω_c → A_x, a *decoding* peel : A_x → Ω_c with peel(code(u)) = u for all u, and starts s on I_c, such that for all ports P the *dawn test* dawn = reveals(s)∘peel, a test on A_x at P, is additive (PressureLawsAndTaggedPacketsPartIV §1.1). Then dawn∘code = reveals(s). Hom(x, y) is the group of additive maps A_x → A_y, and f ∈ Hom(x, y) is *timely* if dawn_y∘f ≤ dawn_x at all ports. Clamp(x, H) means |s_i| ≤ H for all i; then dawn is bounded by H.

(b) *Operations.* x ⊔ y has the context c_x ⊔ c_y, the group A_x × A_y, coding and decoding coordinatewise and the joined starts; its dawn test is dawn_x∘pr₁ + dawn_y∘pr₂. For a finite index type I, Π_i x_i likewise, with dawn test Σ_i dawn_i∘ev_i. late(x, d) has starts s + d, and its dawn test is dawn_x shifted by d. For a test t on A_x at P, the *play* play(x, t) is the tape on c with starts s and test t∘code, of scene reveals(s) + t∘code. Then scene(play(late(x, d), t shifted by d)) = scene(play(x, t)) shifted by d, and play(x ⊔ y, t∘pr₁ + u∘pr₂) = play(x, t) ⊔ play(y, u).

Route (T1). Sums of additive tests, their pull-backs along additive maps and their shifts are additive: the defining inequality is kept by sums, by pulling back along φ × φ and by shifting, as sums, pull-backs and shifts preserve ≤ (PressureLawsAndTaggedPacketsPartIV §1.1). With the reveals of ⊔ and of Π and of shifted starts (SimultaneousFeasibilityOfPrices §§1.1(c) and 2.10(a); reveals(s + d) is reveals(s) shifted by d) this gives the additivity of the dawn tests of x ⊔ y, Π_i x_i and late(x, d), each the sum of pull-backs along the additive coordinate maps or a shift. dawn∘code = reveals(s) as peel∘code is the identity. dawn is bounded by H as the reads of reveals(s) have the depths s_i ≤ H. The plays: unfold the scenes.

*Needs:* SimultaneousFeasibilityOfPrices §§1.1 and 2.10; PressureLawsAndTaggedPackets §1.6; PressureLawsAndTaggedPacketsPartIV §1.1; Mathlib `AddCommGroup`, `AddMonoidHom`, `Function.LeftInverse`.

Locators: OAI26lib FP/Slab.lean (Slab, Slab.dawn, Slab.dawn_additive, Slab.dawn_read, Slab.Hom, Slab.Timely, Slab.Clamp, Slab.Clamp.dawn, Slab.Clamp.mono, Slab.prod, Slab.dawn_prod, Slab.code_prod, Slab.reveals_pi, Slab.pi, Slab.dawn_pi, Slab.code_pi, Slab.reveals_shift, Slab.late, Slab.dawn_late, Slab.play, Slab.scene_play, Slab.scene_late, Slab.play_prod). OAI26TSF Definition 10.15 (p. 281) names the symbols of a test input injectively in an abelian group.

*Status:* definitions and T1.

Comparison. A naming of GlobalAndLocalRegisters §3.10 has an additive decoding cast. On the context of a bundle, whose symbol maps are additive in the label, the composite of each symbol map with cast is additive, so reveals(s)∘cast is additive for any starts s, and a naming with starts is a variable on that context. A variable's decoding need not be additive: in the Check below, peel(1 + 1) = peel(2) differs from peel(1) + peel(1) in (ℤ/2)².

**Checks.**

- *Additivity is a condition on the starts.* Let c have two slots with alphabet {0, 1}, A_x = ℤ/4, code(b₁, b₂) = b₁ + 2b₂ and peel its inverse, with starts s₁ for the low digit and s₂ for the high digit. The dawn test is additive exactly when s₁ ≥ s₂. If s₁ ≥ s₂, the low digit of y − y′ at depth s₁ is determined by the low digits of y and y′, and at depth s₂ the reads determine y and y′ entirely. If s₁ < s₂, the pairs (y, y′) = (1, 1) and (0, 1) agree on every read at depths ≥ s₂ (the high digits, all 0), while y − y′ is 0 and 3, whose high digits differ.
- *Zero starts and the identity coding.* For A_x = Ω_c an abelian group, code = peel = id and s = 0, play(x, t) is the play(t) of SimultaneousFeasibilityOfPrices §2.10(a), and the dawn test reveals(0) is additive, its reads of y − y′ at depth 0 being determined by y and y′.

### 3.10 Stitching for variables

Let x and y be variables over α and P ports; in each clause the second tape is on the dry ports.

(a) Clamp(x, H) gives ex(−H, id) ≤ reveals(s_x).

(b) For a test t on A_x × A_y, a test u on A_y and d ≥ 0, the scene of play(x ⊔ y, t + u∘pr₂) and the scene of 0_x ⊔ step_y(d) stitch to the scene of play(x ⊔ late(y, d), t + (u shifted by d)∘pr₂).

(c) If moreover t is additive and bounded by B, Clamp(y, H) holds and B ≤ d − H, the same two scenes stitch to the scene of play(x, t∘ι₁) ⊔ play(late(y, d), u shifted by d), where ι₁(a) = (a, 0).

(d) For f ∈ Hom(x, y) put twist(f)(a, b) = b − f(a) on A_x × A_y and mix(f) = twist(f)∘code_(x⊔y). If t is an additive test on A_y bounded by B, Clamp(x, H) and Clamp(y, K) hold, f is timely and max(K, B) − d ≤ −H, then the scene of play(x, 0) ⊔ play(late(y, −d), t shifted by −d) and the scene of tap(d, mix(f)) on c_x ⊔ c_y, with zero starts, stitch to the scene of play(x ⊔ y, t∘twist(f)).

Route (T1), by the stitching calculus (SimultaneousFeasibilityOfPrices §1.21, ActivationOfProjectedProducts §2.3(d)) and two consequences of its generating rule, each obtained read by read and summed.
- *Left.* If T ≤ X and ex(0, g) ≤ Y for the map g of every read of T, then T is stitched from X and Y: X can make each read (δ, ℓ, g) of T, and the generator gives (δ + 0, ℓ, g) (SimultaneousFeasibilityOfPrices §1.21(f)).
- *Carry.* If (T∘f) shifted by δ₀ is ≤ X and ex(e, f) ≤ Y, then (T∘f) shifted by δ₀ + e is stitched from X and Y: X can make each read (δ + δ₀, ℓ, g∘f), Y determines f, hence g∘f, at depth e, and the generator gives (δ + δ₀ + e, ℓ, g∘f).
- (a) ex(−H, id) ≤ reveals(−H, …, −H) ≤ reveals(s) (SimultaneousFeasibilityOfPrices §2.10(b)), as every s_i ≥ −H.
- (b) The first scene is X₀ + Y∘pr₂ with X₀ = reveals(s_x)∘pr₁ + t∘code and Y = scene(play(y, u)); the cold scene lies above ex(0, pr₁), and above ex(d, pr₂) ≥ ex(0, pr₂), hence above ex(0, g) for every map g. Left gives X₀, carry with (pr₂, 0, d) gives (Y shifted by d)∘pr₂, and stitching passes to sums.
- (c) Pass from (b) to a smaller test. With S the target of (b): t∘code ≤ S; and t∘(0, code₂) ≤ S by (R2), since t is bounded by B and the symbols of late(y, d) are read in S at depth d − H ≥ B ((a), shifted). (R1) gives t∘(code₁, 0) ≤ S.
- (d) Let u = dawn_y + t, additive and bounded by max(K, B); k = code_y∘pr₂, n = f∘code_x∘pr₁ and r = reveals(s_x)∘pr₁. The first scene is a = r + (u shifted by −d)∘k, and k = mix(f) + n. Left gives r, the tap having zero starts, so that its scene lies above reveals(0) and determines every map at depth 0. n is determined by the reads of a at depth −H ((a)), and u shifted by −d is bounded by −H, so (u shifted by −d)∘n ≤ a by (R2); with (u shifted by −d)∘k ≤ a, (R1) gives (u∘mix(f)) shifted by −d ≤ a, and carry with ex(d, mix(f)) gives u∘mix(f). The target r + reveals(s_y)∘pr₂ + t∘mix(f) lies below r + u∘mix(f): reveals(s_y)∘pr₂ = dawn_y∘(mix(f) + n), dawn_y∘n ≤ dawn_x∘code_x∘pr₁ = r by timeliness, and dawn_y is additive, so (R1) applies.

*Needs:* §3.9; SimultaneousFeasibilityOfPrices §§1.21 and 2.10; ActivationOfProjectedProducts §2.3; PressureLawsAndTaggedPackets §1.6; PressureLawsAndTaggedPacketsPartIV §1.1.

Locators: OAI26lib FP/Stitch.lean (Slab.ahead, Slab.wall_plain, Slab.wall, Slab.twist, Slab.mix, Slab.push); the rules left and carry are ER/LEX/Stitch.lean (Test.Stitch.left, Test.Stitch.carry).

*Status:* T1.

**Checks.**

- *(a) cannot be improved to ex(H, id).* For one slot with alphabet {0, 1} and start −H < 0, Clamp(x, H) holds, and reveals(s) has its only read at depth −H < H, so it determines no non-constant map at depth H: ex(H, id) ≤ reveals(s) fails.
- *(b) at d = 0.* The cold scene is that of the zero tape and the target is the first scene: (b) is then the stitching of a tape with 0 of SimultaneousFeasibilityOfPrices §2.10(c).

### 3.11 Internal variables (beds)

A *bed* is an internal variable over the alphabets of the token catalog of F, with its stage, starts and Clamp by transfer. x ⊔ y, late(x, d) and, for an internally finite I and an internal family (x_i), Π_i x_i are the transfers of the constructions of 3.9(b): stage(x ⊔ y) = stage(x) ⊔ stage(y), stage(late(x, d)) = stage(x) and stage(Π_i x_i) = Π_i stage(x_i). x is *ready* if its stage is sound and its starts are moderate; then Clamp(x, H) holds for a moderate H.

**Statement.** x ⊔ y is ready for ready x and y; late(x, d) is ready for ready x and moderate d; Π_i x_i is ready for small I and ready x_i. Put rate_ω(x) = rate_ω(stage(x)). Then rate_ω(late(x, d)) = rate_ω(x), and for ready beds rate_ω(x ⊔ y) = rate_ω(x) + rate_ω(y) and rate_ω(Π_i x_i) = Σ_i rate_ω(x_i).

Route (T1). The starts of a ready bed form a legal family of moderate values on the small index type, which has a moderate bound (HyperfiniteLengthCategoriesPartII §3.8(c)). Each start of x ⊔ y or of Π_i x_i is a start of a factor, and the starts of late(x, d) are those of x plus d, moderate as a sum of moderate elements (HyperfiniteLengthCategoriesPartII §1.2(d)); the stages are sound by 1.2(c). The rates: 1.4(b).

*Needs:* §§1.2, 1.4 and 3.9; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategoriesPartII 1.2; HyperfiniteLengthCategoriesPartII 3.8; HyperfiniteLengthCategoriesPartII 4.12.

Locators: OAI26lib FP/Bed.lean (beds, Bed, Bed.stage, Bed.start, Bed.Clamp, Bed.Ready, Bed.Ready.bounds, Bed.prod, Bed.stage_prod, Bed.Ready.prod, Bed.late, Bed.stage_late, Bed.Ready.late, Bed.pi, Bed.stages, Bed.stage_pi, Bed.stages_apply, Bed.Ready.pi, Bed.rate, Bed.rate_late, Bed.rate_prod, Bed.rate_pi).

*Status:* definitions and T1.

**Checks.**

- *A late bed needs a moderate shift.* For a ready x whose stage has at least one slot, late(x, Γ) has a sound stage but starts s + Γ, which are not moderate (were s and s + Γ both moderate, so would be their difference Γ), so it is not ready. A bed with the empty stage has no start to test: it is ready, and so is late(x, d) for every d, so readiness does not force the shift to be moderate.
- *Shifts leave rates.* rate_ω(late(x, d)) = rate_ω(x) for every d, the stage being unchanged; gross values move instead (4.15(b)).

### 3.12 Links and admissible links

Fix an eye ω.

(a) A *link* f : x → y of beds is an internal additive map A_x → A_y. There are the links 0, the identity, composites, the projections fst : x ⊔ y → x and snd : x ⊔ y → y, pair(f, g) : x → y ⊔ w for f : x → y and g : x → w, and twist(f) : x ⊔ y → y for f : x → y; timeliness is by transfer. A *face* is a timely link f : x → y with, internally, a projection g of c_x onto c_y (2.8(a)) along which f(code_x(a)) = code_y(g(a)) for all a. mix(f) is the exact read (a, b) ↦ code_y(b) − f(code_x(a)) on stage(x ⊔ y).

(b) f : x → y is *admissible* (the manuscript's admissible map, Definition 10.16; the library's sink) if x and y are ready, f is timely and h(mix(f)) ≤ rate_ω(y).

(c) fst and snd are faces, and the identity is timely. If f : y → w is admissible, g : x → y is a face and x is ready, then f∘g is admissible; in particular, for admissible f : x → w and ready y, f∘fst : x ⊔ y → w is admissible, and for admissible f : y → w and ready x, f∘snd : x ⊔ y → w is admissible. For ready x and y, the link 0 : x → y is admissible. For ready x and y, f : x → y and a face g : y → w, h(g∘mix(f)) = h(mix(g∘f)). If f : x → y ⊔ w has fst∘f and snd∘f admissible, then f is admissible; so pair(f, g) is admissible for admissible f and g.

Route (T1).
- Faces: the dawn test of x ⊔ y is a sum (3.9(b)), so dawn_x∘fst ≤ it, and the coordinates are projections (2.8(a)).
- Composition: a pull-back keeps timeliness, as pull-backs preserve ≤; with g′ the projection of the face g, mix(f∘g) is marginal to mix(f) along g′ × id (2.8(c)), so h(mix(f∘g)) = h(mix(f)) ≤ rate_ω(w).
- Zero: dawn_y∘0 is a pull-back along a constant map, ≤ every test (PressureLawsAndTaggedPacketsPartIV §1.1); mix(0) is marginal to the read code_y along snd, and h(code_y) ≤ rate_ω(y) (2.7(b)).
- g∘mix(f) is marginal to mix(g∘f) along id × g′, g being additive.
- Pairs: timely, as the dawn test of y ⊔ w is a sum; mix(f) is determined by the two reads fst∘mix(f) and snd∘mix(f), whose entropies are those of mix(fst∘f) and mix(snd∘f) by the identity above, so 2.8(d) gives h(mix(f)) ≤ rate_ω(y) + rate_ω(w) = rate_ω(y ⊔ w) (3.11).

*Needs:* §§2.7, 2.8, 3.9 and 3.11; PressureLawsAndTaggedPackets §1.6; PressureLawsAndTaggedPacketsPartIV §1.1.

Locators: OAI26lib FP/Sink.lean (links, Link, Link.refl, Link.comp, Link.fst, Link.snd, Link.pair, Link.twist, Link.Timely, Link.Face, Link.mix, Link.Sink, Link.face_fst, Link.face_snd, Link.timely_refl, Link.Sink.pre, Link.Sink.fst_pre, Link.Sink.snd_pre, Link.sink_zero, Link.aspect, Link.aspect_price, Link.sink_prod, Link.Sink.pair). OAI26TSF Definition 10.16 (p. 281).

*Status:* definitions and T1.

**Checks.**

- *The zero link meets the bound with equality.* code_y is injective, peel being a left inverse, so h(mix(0)) = h(code_y) = rate_ω(y) (2.8(c), 2.7(b)).
- *The bound is by the rate of the target, not of x ⊔ y.* Every exact read on stage(x ⊔ y) has entropy at most rate_ω(x ⊔ y) (2.7(b)), so with that bound every timely link between ready beds would be admissible.

### 3.13 Products and flat beds

For an internally finite I and an internal family of beds y_i, the evaluation ev_i : Π_j y_j → y_i is a face. If moreover I is small, x is ready and every ev_i∘f is admissible, then f : x → Π_j y_j is admissible. A bed x is *flat* (the manuscript's flatness, Definition 10.13; the library's mirror) if its identity is admissible: x is ready and the entropy of (a, b) ↦ code(b) − code(a) on stage(x ⊔ x) is at most rate_ω(x). If y is flat, x is ready and f : x → y is a face, then f is admissible; x ⊔ y is flat when x and y are, and Π_i x_i is flat for small I when every x_i is. The rate is legal on ready beds: over a probe, a plot of ready beds gives a plot of rates.

Route (T1). ev_i is a face: dawn_i∘ev_i is one term of the dawn test Σ_j dawn_j∘ev_j of Π_j y_j (3.9(b)), and stage(y_i) is a projection of the stage of Π_j y_j along the i-th component (2.8(a)). Timely: Σ_i dawn_i∘ev_i∘f ≤ dawn_x termwise, sums of tests ≤ a test being ≤ it. Bound: 2.8(d) for the reads ev_i∘mix(f), with 3.12(c) for their entropies and the monotonicity of Σ on legal families (HyperfiniteLengthCategoriesPartII §4.12(b)); the entropies are legal by 2.8(d), the rates by the last sentence of the statement, which is 1.1(d) for the rate readers; and rate_ω(Π_j y_j) = Σ_j rate_ω(y_j) (3.11). Faces into flat beds: 3.12(c) with the identity. Products: the pair and product rules with the faces fst, snd and ev_i.

*Needs:* §§1.1, 1.4, 2.8, 3.9, 3.11 and 3.12; §2.7 (for the first Check only); PressureLawsAndTaggedPacketsPartIV §1.1; HyperfiniteLengthCategoriesPartII 4.12.

Locators: OAI26lib FP/Mirror.lean (Bed.rate', Bed.legal_rate', Link.proj, Link.face_proj, Link.sink_pi, Bed.Mirror, Bed.Mirror.ready, Bed.Mirror.face, Bed.Mirror.prod, Bed.Mirror.pi). OAI26TSF Definition 10.13 (p. 279).

*Status:* definitions and T1.

**Checks.**

- *The empty product.* For I empty, Π_i x_i has the empty stage, rate 0, and every read on it is constant, of entropy 0 (2.7, Checks); so it is flat, as the statement on products requires.
- *Faces into a flat bed.* For flat x and ready y, fst : x ⊔ y → x is admissible.

### Examples

The two-digit coding of ℤ/4, additive exactly when the low digit starts no earlier than the high one, and the identity coding with zero starts (3.9); a clamp that does not give ex(H, id) (3.10); the zero link, admissible with equality (3.12); the empty product, flat (3.13).

### Dependencies

3.9 needs SimultaneousFeasibilityOfPrices §§1.1 and 2.10, PressureLawsAndTaggedPackets §1.6, PressureLawsAndTaggedPacketsPartIV §1.1 and Mathlib. 3.10 needs 3.9, SimultaneousFeasibilityOfPrices §§1.21 and 2.10, ActivationOfProjectedProducts §2.3, PressureLawsAndTaggedPackets §1.6 and PressureLawsAndTaggedPacketsPartIV §1.1. 3.11 needs 1.2, 1.4, 3.9, HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategoriesPartII 1.2, HyperfiniteLengthCategoriesPartII 3.8 and HyperfiniteLengthCategoriesPartII 4.12. 3.12 needs 2.7, 2.8, 3.9, 3.11, PressureLawsAndTaggedPackets §1.6 and PressureLawsAndTaggedPacketsPartIV §1.1. 3.13 needs 1.1, 1.4, 2.7 (for its first Check only), 2.8, 3.9, 3.11, 3.12, PressureLawsAndTaggedPacketsPartIV §1.1 and HyperfiniteLengthCategoriesPartII 4.12.

## Layer 4: tests on beds and their prices

A test on a bed is played with the bed's starts; its gross value is the fare of the play and its price the gross value less that of the empty test. Prices are additive on independent beds, monotone and nonnegative, unchanged by shifts, and satisfy the inequalities for deleting an input and for substituting admissible links into an additive test.

### 4.14 Tests, gross values and prices

Let x be a bed and v a mode.

(a) A *test on x at v* (the library's song) is an internal test on A_x at the ports of v, with 0, + and ≤ taken internally, and t∘f the pull-back along a link f : y → x. play(t) is the reel play(x, t) on stage(x) (3.9(b)); gross_ω(t) = fare_ω(play(t)); price_ω(t) = gross_ω(t) − gross_ω(0); the reader of t is reader(play(t)) − reader(play(0)). t is *clear* if it is additive and qualified for admits(book, v), and *good* if x is ready, t is clear and t is bounded by a moderate H.

(b) For good t, play(t) is good and records gross_ω(t), and the reader of t reads price_ω(t). The test 0 is good on a ready bed; good tests are closed under + and under pull-back along links from ready beds. price_ω(0) = 0; for good t and u with t ≤ u, price_ω(t) ≤ price_ω(u); and price_ω(t) ≥ 0.

(c) For tests t on x and s on y at v, t ⊠ s = t∘fst + s∘snd on x ⊔ y; it is good if t and s are, and then gross_ω(t ⊠ s) = gross_ω(t) + gross_ω(s), gross_ω(0 on x ⊔ y) = gross_ω(0 on x) + gross_ω(0 on y), and price_ω(t ⊠ s) = price_ω(t) + price_ω(s).

Route (T1).
- (b) play(t) is clean, qualified tests being closed under pull-backs (GlobalAndLocalRegisters §1.2(a)), and clamped by max(H_x, H), where H_x is a moderate clamp of x (3.11), as t∘code is bounded by H; then 2.6(b) and 1.1(c). Closure: sums of additive tests and their pull-backs along links are additive (3.9, Route), those of qualified tests are qualified (GlobalAndLocalRegisters §1.2(a)), a sum is bounded by the larger of two bounds and a pull-back by the same bound (PressureLawsAndTaggedPacketsPartIV §1.1). Monotone: scene(play t) = reveals(s) + t∘code ≤ reveals(s) + u∘code, then 2.6(c). price_ω(t) ≥ price_ω(0) = 0 as 0 ≤ t.
- (c) play(t ⊠ s) = play(t) ⊔ play(s) (3.9(b)), then 2.6(c).

*Needs:* §§1.1, 2.5, 2.6, 3.9, 3.11 and 3.12; GlobalAndLocalRegisters §1.2; PressureLawsAndTaggedPacketsPartIV §1.1.

Locators: OAI26lib FP/Song.lean (songs, Song, Song.pull, Song.play, Song.reader, Song.gross, Song.price, Song.Clear, Song.Bound, Song.Good, Song.Good.play, Song.good_zero, Song.Good.add, Song.Good.pull, Song.Good.record, Song.Good.reads, Song.price_zero, Song.Good.mono, Song.Good.nn, Song.prod, Song.Good.prod, Song.gross_prod, Song.gross_zero_prod, Song.price_prod).

*Status:* definitions and T1.

**Checks.**

- *Gross values carry the starts, prices do not.* price_ω(0) = 0, while gross_ω(0 on late(x, d)) = gross_ω(0 on x) + res(d)·rate_ω(x) (4.15(b) at t = 0), not 0 in general.
- *A test on one factor.* t ⊠ 0 = t∘fst, so price_ω(t∘fst) = price_ω(t) + 0 for good t and a ready second factor.

### 4.15 Shifts

(a) late(t, d) = t shifted by d is a test on late(x, d), good for good t and moderate d. For a context c over any alphabets, a test T on Ω_c at any ports and a real d, T and the cold step(c, d) stitch to T shifted by d.

(b) For good t and moderate d, gross_ω(late(t, d)) = gross_ω(t) + res(d)·rate_ω(x); hence price_ω(late(t, d)) = price_ω(t).

(c) If t and u are good tests on x, d ≥ 0 is tiny and t ≤ u shifted by d internally, then price_ω(t) ≤ price_ω(u).

(d) *Moderate shifts.* If t and u are good tests on x, d ≥ 0 is moderate and t ≤ u shifted by d internally, then price_ω(t) ≤ price_ω(u) + res(d)·rate_ω(x).

Route (T1).
- (a) Carry (3.10, Route) with the identity, 0 and d, as ex(d, id) ≤ scene(step d). Goodness: shifts keep additivity and qualification (PressureLawsAndTaggedPacketsPartIV §1.1, GlobalAndLocalRegisters §1.2(a)), t shifted by d is bounded by H + d, and late(x, d) is ready (3.11).
- (b) scene(play(late(t, d))) = scene(play(t)) shifted by d (3.9(b)), stitched from scene(play(t)) and the cold step(d) by (a); 2.6(c), with step(d) recording res(d)·rate_ω(x) (2.6(b)), gives ≤. The same from late(t, d) with −d gives gross_ω(t) ≤ gross_ω(late(t, d)) + res(−d)·rate_ω(x), and res(−d) = −res(d). late(0, d) = 0, which gives the prices.
- (d) scene(play(t)) ≤ scene(play(u)) shifted by d, as reveals(s) ≤ reveals(s) shifted by d for d ≥ 0 (T ≤ T shifted by d, PressureLawsAndTaggedPacketsPartIV §1.1) and t∘code ≤ (u shifted by d)∘code; so it is stitched from scene(play(u)) and the cold step(d) by (a) and the passage to smaller tests, and 2.6(c) gives gross_ω(t) ≤ gross_ω(u) + res(d)·rate_ω(x). Subtract gross_ω(0).
- (c) (d) and res(d) = 0 (S2).

*Needs:* §§1.3, 2.5, 2.6, 3.9, 3.10, 3.11 and 4.14; §2.7 (for the first Check only); GlobalAndLocalRegisters §1.2; SimultaneousFeasibilityOfPrices §§1.3, 1.21 and 2.10; ActivationOfProjectedProducts §2.3; PressureLawsAndTaggedPackets §1.6; PressureLawsAndTaggedPacketsPartIV §1.1; HyperfiniteLengthCategoriesPartII 2.6.

Locators: OAI26lib FP/Tempo.lean (Song.late, Song.Good.late, give, a private theorem, for the second sentence of (a); Song.gross_late, Song.price_late, Song.tiny). The library's proof of Song.tiny establishes (d) before it uses tininess; (d) is stated here. OAI26TSF, law 3 on test values, the readiness rule (p. 279), moves one start and appends a read; (b) is the rule that takes its place.

*Status:* definitions and T1.

**Checks.**

- *(d) is sharp.* For a ready bed x whose starts are all 0, u = ex(0, id) and t = ex(1, id) are good, being additive, exact and bounded by 0 and 1. play(u) = tap(code, v, 0) and play(t) = tap(code, v, 1) with code injective, so gross_ω(u) = 0, gross_ω(t) = rate_ω(x) and gross_ω(0) = 0 (2.7(b), 2.5(b)). t ≤ u shifted by 1, and (d) at d = 1 reads rate_ω(x) ≤ 0 + rate_ω(x), an equality.
- *(d) needs a moderate shift.* With the same t and u, t ≤ u shifted by Γ = ex(Γ, id), as 1 ≤ Γ; at the non-moderate d = Γ the junk value res(Γ) = 0 would turn (d) into rate_ω(x) ≤ 0, false whenever rate_ω(x) ≠ 0.
- *(c) is (d) at tiny d*, and at t = u and d = 0 it reads price_ω(t) ≤ price_ω(t).

### 4.16 Deleting an input; substituting admissible links

Let x and y be beds, v a mode and ι₁ = pair(id, 0) : x → x ⊔ y.

(a) *Deleting an input.* If x is ready, t is good on x ⊔ y and u is good on y, then price_ω(t∘ι₁) + price_ω(u) ≤ price_ω(t + u∘snd).

(b) If x and y are ready and t is good on x ⊔ y, then price_ω(t∘ι₁) ≤ price_ω(t).

(c) If f : x → y is admissible and t is good on y, then price_ω(t∘twist(f)) ≤ price_ω(t).

(d) *Substitution.* If f : x → y is admissible and t is good on y, then price_ω(t∘f) ≤ price_ω(t).

(e) If f, g, k : x → y are admissible, y is flat and t is good on y, then price_ω(t∘(f − g + k)) ≤ price_ω(t).

Route (T1).
- (a) Let t be bounded by a moderate B and y clamped by a moderate H (3.11); d = max(B + H, 0) is moderate, d ≥ 0 and B ≤ d − H. The reel play(x, t∘ι₁) ⊔ play(late(y, d), u shifted by d) records gross_ω(t∘ι₁) + gross_ω(late(u, d)) (2.6(c), 4.15(a)). At each world of its window, the stitch law of LocalCore with 3.10(c) bounds its reader by that of play(x ⊔ y, t + u∘snd) plus that of the cold 0_x ⊔ step_y(d), which records res(d)·rate_ω(y) (2.6(b)–(c)). 2.6(c) and 4.15(b) give gross_ω(t∘ι₁) + gross_ω(u) ≤ gross_ω(t + u∘snd); subtract gross_ω(0 on x ⊔ y) = gross_ω(0 on x) + gross_ω(0 on y) (4.14(c)).
- (b) (a) with u = 0.
- (c) Let B bound t, H clamp x and K clamp y, all moderate; d = max(max(K, B) + H, 0) is moderate, d ≥ 0 and max(K, B) − d ≤ −H. play(x ⊔ y, t∘twist(f)) records gross_ω(t∘twist(f)); play(x, 0) ⊔ play(late(y, −d), t shifted by −d) records gross_ω(0 on x) + gross_ω(t) − res(d)·rate_ω(y) (4.15(b)); tap(mix(f), cold, d) records res(d)·h(mix(f)) (2.7(b)). By 3.10(d), LocalCore and 2.6(c), gross_ω(t∘twist(f)) ≤ gross_ω(0 on x) + gross_ω(t) + res(d)·(h(mix(f)) − rate_ω(y)) ≤ gross_ω(0 on x) + gross_ω(t), as res(d) ≥ 0 and f is admissible; subtract gross_ω(0 on x ⊔ y).
- (d) k₀ = t∘twist(f) is good on x ⊔ y (4.14(b)); (b) and (c) give price_ω(k₀∘ι₁) ≤ price_ω(k₀) ≤ price_ω(t). k₀∘ι₁ = t∘(−f), and t∘f ≤ t∘(−f) by (R1), t being additive; then 4.14(b).
- (e) y ⊔ y is flat (3.13); a = t∘twist(id_y) and b = a∘twist(id_(y⊔y)) are good; s = pair(pair(k, g), pair(0, f)) : x → (y ⊔ y) ⊔ (y ⊔ y) is admissible (3.12(c)). (d), then (c) twice: price_ω(b∘s) ≤ price_ω(b) ≤ price_ω(a) ≤ price_ω(t), and b∘s = t∘((f − g) − (0 − k)) = t∘(f − g + k).

*Needs:* §§1.3, 2.6, 2.7, 3.10, 3.11, 3.12, 3.13, 4.14 and 4.15; SimultaneousFeasibilityOfPrices §§1.3 and 2.10; PressureLawsAndTaggedPacketsPartIV §1.1; HyperfiniteLengthCategoriesPartII 1.2; HyperfiniteLengthCategoriesPartII 2.6.

Locators: OAI26lib FP/Shear.lean (Link.inl, Song.triangle, Song.restrict, Song.augment, Song.dpi, Link.tern, Song.tern). OAI26TSF Section 10.2.3 (p. 283): the effect of deleting an input with the triangular inequality, and substitution into an additive test.

*Status:* T1.

Comparison, not applied. For labels X and Y with finitely many values in abelian groups, X independent of Y, and homomorphisms f and ψ, the section on the entropy of products of independent labels in groups that PressureLawsAndTaggedPacketsPartV adds to EntropyAndSourceCoding gives, by its first statement with a trivial third label and with −Y and f(X) in the places of its first two labels, H(ψ(f(X))) + H(Y) ≤ H(ψ(Y)) + H(Y − f(X)); so H(Y − f(X)) ≤ H(Y) implies H(ψ(f(X))) ≤ H(ψ(Y)), the shape of (d) with H(Y) in the place of the rate. Its second statement, with a trivial first label and −f(X) in the place of its last label, gives H(ψ(Y − f(X))) + H(Y) ≤ H(ψ(Y)) + H(Y − f(X)), the shape of (c) under the same condition. For homomorphisms a and b of the two groups into a third and any map c on the second, the first step in the route of its first statement gives H(a(X)) + H(c(Y)) ≤ H(a(X) + b(Y), c(Y)), the shape of (a). These shapes are also stated for the costs of a flow, which a frame's price reader is not: the triangular law for additive tests (PressureLawsAndTaggedPacketsPartIV §1.1(e)) and data processing (PressureLawsAndTaggedPacketsPartV §1.2(c)), whose excess w·(ent(y + x) − ent(y)) has the form of the term res(d)·(h(mix(f)) − rate_ω(y)) in the route of (c). SimultaneousFeasibilityOfPrices §5.19 states substitution for bundles at one table at a sound wallet, with the excess diff − wr + we; (a)–(e) are statements on prices of additive tests on beds in the residue, not on entropies, proved from the laws of the tables named in 2.8 through the stitchings of 3.10, not by the chain rule and conditioning.

**Checks.**

- *(a) at t = 0* reads price_ω(u) ≤ price_ω(u∘snd), and indeed u∘snd = 0 ⊠ u has price price_ω(u) (4.14(c)): an equality.
- *(b) for a test on the first factor.* For t = s ⊠ 0 with s good on x, t∘ι₁ = s and (b) reads price_ω(s) ≤ price_ω(s) + 0.
- *(c) at f = 0.* twist(0) = snd, so t∘twist(0) = 0 ⊠ t and both sides of (c) equal price_ω(t).
- *(d) at f = 0.* t∘0 and 0 are each ≤ the other (a pull-back along a constant map), so the left side is price_ω(0) = 0 ≤ price_ω(t) (4.14(b)).
- *(e) at g = k* is (d) for f. At g = 0, admissible by 3.12(c), it gives price_ω(t∘(f + k)) ≤ price_ω(t) for admissible f and k into a flat bed, without the admissibility of f + k.

### Examples

The sharp case of the moderate shift and its failure at d = Γ (4.15); deletion at t = 0, twist by the zero link, and substitution of the zero link (4.16).

### Dependencies

4.14 needs 1.1, 2.5, 2.6, 3.9, 3.11, 3.12, GlobalAndLocalRegisters §1.2 and PressureLawsAndTaggedPacketsPartIV §1.1. 4.15 needs 1.3, 2.5, 2.6, 2.7 (for its first Check only), 3.9, 3.10, 3.11, 4.14, GlobalAndLocalRegisters §1.2, SimultaneousFeasibilityOfPrices §§1.3, 1.21 and 2.10, ActivationOfProjectedProducts §2.3, PressureLawsAndTaggedPackets §1.6, PressureLawsAndTaggedPacketsPartIV §1.1 and HyperfiniteLengthCategoriesPartII 2.6. 4.16 needs 1.3, 2.6, 2.7, 3.10, 3.11, 3.12, 3.13, 4.14, 4.15, SimultaneousFeasibilityOfPrices §§1.3 and 2.10, PressureLawsAndTaggedPacketsPartIV §1.1, HyperfiniteLengthCategoriesPartII 1.2 and HyperfiniteLengthCategoriesPartII 2.6.

## Relation to the manuscript

The manuscript states in its Section 10.2 the four laws of test values (Section 10.2.1, pp. 278–279), Definitions 10.12, 10.13, 10.15 and 10.16 (pp. 278–281) and, in Section 10.2.3 (pp. 283–284), the triangular inequality, substitution and the addition of arrows, all on the way to its Theorem 10.14, "Categories of global and local registers" (p. 280). This part differs as follows.

1. Definition 10.12 takes the global test value with zero starts and the read at depth one; 2.7 takes the cold fare of the frame's tables at every world, evaluated by an eye, in the residue.
2. Definition 10.15 names the symbols injectively in an abelian group and assigns a bar to a variable; 3.9 asks a coding with a decoding left inverse and an additive dawn test, and of a bar only its beginning occurs, as the starts.
3. Definition 10.16 asks e(y ± f(x)) ≤ e(y) and an endpoint rule; 3.12(b) asks one sign, the bound by the rate of y (the sum of the rates of its slots), and timeliness of the dawn tests.
4. The flatness e(x ± x′) ≤ e(x) of Definition 10.13 becomes, in 3.13, the bound of one sign by the rate.
5. Law 3, the readiness rule, moves one start and appends a read; 4.15(b) shifts all starts and reads of a bed together.
6. The manuscript's argument for the triangular inequality compares the values at two displacements by convexity; the route of 4.16(a) uses a shift and a cold step, and no convexity.
7. The manuscript states the equality Q(A(y + f(x))) = Q(A(y)), with an argument by secant slopes; this part has the inequality 4.16(c), for y − f(x) and through 3.10(d), with its consequence 4.16(d) for t∘f, and no equality.
8. The manuscript's addition of arrows bounds e(y + f(x) + g(x)) by e(y), so that sums of admissible maps are admissible, using an independent copy of y; this part does not state that a sum of admissible links is admissible, and has instead 4.16(e), the substitution inequality for f − g + k into a flat bed, whose case g = 0 bounds the price of t∘(f + k). Subadditivity of entropy, which the manuscript derives from subadditivity in the positions, is 2.8(d) from the stitch law.

## Downstream consumers

- GlobalAndLocalRegistersPartIV, the forge, builds the charge of a guard and the market and the motor of a lab on these prices. It uses reads and blends (1.1), modes and stages (1.2), records (2.6), projections and marginals (2.8), variables and plays (3.9), beds (3.11), admissible links and flat beds (3.12, 3.13), prices (4.14), shifts (4.15) and the deletion and substitution inequalities (4.16(a), (d), (e)), with the rules (R1) and (R2) of the Conventions.
- GlobalAndLocalRegistersPartV, the kiln, constructs a delivery. It uses reads (1.1), sound stages, windows and rates (1.2–1.4), fares, records, entropy and subadditivity (2.5–2.8), beds (3.11) and flat beds (3.13).
- Through the delivery of GlobalAndLocalRegistersPartV, the roadmaps that take a delivery, and the three end goals named in the Summary.

## Scope and ownership

This part owns, in the layers above, the prices in the residue at an input and an eye: scores and reads with their calculus, stages, windows and rates (Layer 1); fares of internal tapes, records, the entropy of exact reads and its subadditivity (Layer 2); beds, links, admissible links and flat beds (Layer 3); and prices of tests on beds with their invariance under shifts and the deletion and substitution inequalities (Layer 4). It also owns three statements that involve no input: the step bound at one table (2.5(a)), projections of contexts (2.8(a)) and subadditivity at one table (2.8(e)), together with variables and their stitchings (3.9, 3.10), which hold for every family of alphabets.

It leaves to named roadmaps:
- inputs, frames, price readers, qualified tests and the evaluation rule to GlobalAndLocalRegisters (§§1.2, 1.3, 2.5 and 2.6), and the delivery class to GlobalAndLocalRegisters §5.15(d);
- the internal universe, transfer and legality to HyperfiniteLengthCategories; orders of magnitude, scales, the residue field, small types, residue integrals and residue sums to HyperfiniteLengthCategoriesPartII; observers, the master oracle, evaluation and blends to HyperfiniteLengthCategoriesPartV;
- contexts, tables, their laws Invariant, LocalCore and Local, tokens, menus, tickets, joints, Same blocks, tapes, scenes, the fare laws and stitching to SimultaneousFeasibilityOfPrices (with ActivationOfProjectedProducts §2.3(d) for the stitching calculus);
- tests and the order on them to PressureLawsAndTaggedPackets §1.6, and bounded, shifted and additive tests with the calculus of ≤ to PressureLawsAndTaggedPacketsPartIV §1.1;
- the abstract markets to GlobalAndLocalRegistersPartII, with the models of motors and their rolls (the family's §§14 and 16 of that Part); the charge of a guard to GlobalAndLocalRegistersPartIV, with the market and the motor of a lab (the family's §10(b)–(c) of that Part); the construction of a delivery to GlobalAndLocalRegistersPartV (the family's §16(d) of that Part).

This part does not treat the manuscript's addition of arrows (Relation to the manuscript, item 8). It compares, and does not use, the Shannon entropy of EntropyAndSourceCoding §1.1, the flow calculus of PressureLawsAndTaggedPacketsPartIV §1.1(e)–(f) and PressureLawsAndTaggedPacketsPartV §1.2(c), the price lemmas at a sound wallet of SimultaneousFeasibilityOfPrices §§5.18–5.19, and the entropy readers of bundles and the namings of GlobalAndLocalRegisters §§3.9–3.10.

## Exact supplier contracts

### From Mathlib

- `Finset.induction_on` (Mathlib/Data/Finset/Insert.lean), for the induction on the finite family in 2.8(e).
- `AddCommGroup` and `AddMonoidHom`, for the groups of variables and the links (3.9, 3.12); `Function.LeftInverse` (Lean core, available with Mathlib), for the decoding of a variable (3.9).

### From TauCetiRoadmap.GlobalAndLocalRegisters

- Conventions: eyes, observers at the collection's parameter triple whose fullness is ready.
- §1.2(a) qualified tests, with 0 and exact tests qualified and closure under sums, pull-backs, shifts and finite sums; §1.2(d) admits(book, v).
- §1.3: price readers (table(w) and fee(w) with Blanket and Cap at every world, and the honouring clause), requested tickets and frames; §1.3(b) the bound of every quote by a real number independent of the world.
- §2.5: inputs, with 1 ≤ A ≺ J, 1 ≺_v(G) Γ, and 0 ≤ Γ ≤ M.
- §2.6: needed tickets, Done(t, w), the ticket of the empty menu (needed), (b) a world with Done(t, w) for each needed t, and (c) the evaluation rule: for needed t and bounded f, g with f(w) ≤ₐ g(w) whenever Done(t, w), eval f ≤ₐ eval g.

### From TauCetiRoadmap.HyperfiniteLengthCategories

- §§2.4–2.5 internal types, transfer and the quotation ★; §3.6 internal maps, predicates and internal finiteness; §§3.7–3.8 hyper arithmetic, testable types and probes; §§4.9–4.12 plots, legal elements and families, legality on internal types, closure rules and packing.

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartII

- §1.1 the relations ≼, ≺, ≤ₐ, =ₐ with their laws; §1.2 scales, v(G), moderate and tiny elements and their closure properties.
- §2.6 the residue field R_G with val and res, (a) the comparison of residues through values and (b) the laws of res on moderate elements, with res(−x) = −res(x) for all x; §2.7 legal residue families, (a) the law of R_G over probes, (b) lifts, and (d) small types.
- §3.8(c) a legal family of moderate values on an internal type has a moderate bound.
- §4.10 internal finite-support measures, slim measures; §4.11 moderate mass and residue integrals, (d) the approximation of integrals of legal families; §4.12 (a) small types (transfers of finite types, internal sums and dependent sums over small bases, internal subtypes) and light sets, (b) residue sums with their monotonicity.

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartV

- §1.1(b) worlds and internal readers Read; §1.2(a), (d) observers and ready; §1.3(d) the master oracle.
- §1.4 (a) legality of eval, (b) its ℝˢ-linearity with eval(constant a) = a, (c) bounded readers and their closure, (e) blends, with eval of a blend against a slim measure equal to the integral of the evaluations.

### From TauCetiRoadmap.SimultaneousFeasibilityOfPrices

- §1.1 contexts, reveals, clocks, queries, tables, ent_p and rate_p, catalogs; §1.2 tokens, Fits_M, volumes, the token catalog; §1.21 stitching, with (f) the left rule; §1.3 reindexings, Invariant, LocalCore (zero law, stitch law, cold scaling) and Local; §1.4(a) blocks and cost; §1.5(a) the scale, for (S1); §1.7 good tokens, menus, fitting slot lists, Clamp, Blanket, Prices, joints, Adds, the tickets menu(m) and add(j), Holds.
- §2.9 (b)–(c) Same blocks and piles, (d) taps along reindexings and through a factor; §2.10 (a) tapes, scenes, steps, plays and taps, with ⊔, (b) the order facts and clamps, (c) the stitching facts, (d) the fare laws under LocalCore and Invariant, (f) clamps of taps.

### From TauCetiRoadmap.ActivationOfProjectedProducts

- §2.3(d) stitching of tests and its passage to larger tests, pull-backs, shifts and sums.

### From TauCetiRoadmap.PressureLawsAndTaggedPackets

- §1.6 ports, reads, tests, pull-back and shift, determination, Can (including the reads a test determines at their own depth, probe or exact) and the order ≤.

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIV

- §1.1 tests bounded by d, shifted tests, additive tests on abelian groups, and clause (o): transitivity, 0 ≤ T, the sum rule, shifts preserve ≤, T ≤ T shifted by x for x ≥ 0, ex(d, f) ≤ T if and only if T determines f at depth d, pull-backs along constant maps lie below every test, boundedness passes to pull-backs and shifts, and additive tests are closed under sums, shifts and pull-backs along additive maps, with ex(d, id) additive.

## References

- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, December 19, 2026 edition (machine-written, not refereed): Section 10.2.1 (p. 277), Definition 10.12 (p. 278), the four laws on test values (pp. 278–279) with the readiness rule (p. 279), Definition 10.13 (p. 279), Section 10.2.2 (p. 279), Theorem 10.14 (p. 280), Definitions 10.15 and 10.16 (p. 281), Section 10.2.3 with the effect of deleting an input, the triangular inequality and substitution into an additive test (p. 283), and the addition of arrows with the subadditivity of entropy (p. 284).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math at commit 25d68c0, folder lean/OAI/NumberTheory/EllipticRank/FQ/Press (Reads, Context, Window, Rates, Fare, Record, Scan, Project, Marginal, Slab, Stitch, Bed, Sink, Mirror, Song, Tempo, Shear), with EllipticRank/LEX/Stitch.lean for the rules left and carry; consulted as text, each section naming its files and declarations.
