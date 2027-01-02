# Roadmap: vertical flux reduction, part II

**Summary.** This roadmap serves three arithmetic results that the source collection's formal proofs reach from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the line Re s = 1 (ZerosOfEllipticLFunctions), the curve's rank equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing), and abelian varieties over number fields have finite Tate–Shafarevich groups (TateShafarevichFiniteness). They are reached through the vertical flux reduction of VerticalFluxReductionPartIII, which derives the flux theorem stated here from the strictification theorem of VerticalFluxReduction and the extraction theorem of ExtractionOfGaussianFlags.

This second part works over an input z of GlobalAndLocalRegisters, with scale G, residue field R_G and a mill m whose cold length category C carries a height ht, a weight with a Lipschitz bound; the *charge* of a subobject is the height of its zone. A *request* on m is an object V with endomorphisms (keepers) and tests, each a surjective map from an object to a power V^K with a rate and a target; a test prices a subobject Y of a power of V by the charge lost when Y is pulled back along it, minus the rate times dim Y. A *regime* bounds G, the constants of z and its roll space against the collection's scales.

Its headline theorems:

- *The flux theorem* (stated here, proved in VerticalFluxReductionPartIII). For every input, mill and pool, heights are predicted (below); and if z has a regime, every request on m that is valid for a pool and has a setup has, for every template of C, an answer: a sector of V^Big with synchronized ends, every test's gain across it at most ten times its target times the sector's dimension, dimension at least 1, and a table of subobjects realising the template with penalty at most a hundredth of that dimension.
- *The prediction of heights.* For every input z, mill m and pool r, with no regime, one internal predictor built from three posted bids gives, for every register B and every paint d of r into B, a G-moderate value a with ht(yield d) ≤ res a ≤ (1 + δ)·ht(yield d), δ the discount of m.
- *The band theorem.* If z has a regime, every test page of a job (a request valid for a pool with id_V + id_V injective) has a page band: two nested sectors s ≤ n of V and a tilt t ∈ [0, 1] such that n maximises the tilted potential pot_t among the sectors of V up to an error tiny at the scale EjS_10, the potential drops from n to s by at most (mass n − mass s)/tier_6 up to such an error, the left score gains at least (mass n − mass s)/8 + dim V/(40·tier_6) from s to n, and every move of V moves both sectors by an amount tiny at the scale EjS_8.

HyperfiniteLengthCategories and its Parts give the universe, the scales, residue fields, length categories and sectors; VerticalFluxReduction gives spellings, the rank distance travel and operations on sectors; GlobalAndLocalRegisters gives inputs and mills, and InterpolationAtRetainedPlaces pools, paints and the statement Prediction(m, r) proved here. To compare peaks at two tilts, this roadmap adds to GraphConnectivityAndFlows a section on approximate maximisers of a supermodular function minus a multiple of a modular one, whose joins and meets at two tilts are again approximate maximisers.

## How to read the build

Below, Layer 1 states the flux theorem with every definition it uses: regimes, charge, bare objects and clean maps, requests with their pullbacks, prices and synchronized subobjects (1.1), valid requests and setups (1.2), and answers to a template (1.3). Layer 2 proves the calculus of charge (2.4), the posting and sandwich bounds of bids (2.5), the dimension of a sheared image with the three-tender estimate it gives (2.6), operations on paints with coatings and approval (2.7), and the prediction of heights (2.8). Layer 3 makes jobs, berths and moves, and scores along moves with their splicing, packing and embedding laws (3.9, 3.10), and turns prices, leakage and security into scores over a test page on rated berths (3.11). Layer 4 defines tilted potentials and their peaks (4.12), presentations of a tray (4.13), comparator sweeps (4.14), signed shift systems whose fixed cuts are products (4.15), saturation and choice on tiny types (4.16), and proves that peaks at every tilt of an internal family can be chosen jointly (4.17). Layer 5 selects anchors along a mesh of tilts and proves the band theorem (5.18, 5.19).

## Conventions

- **Numbering.** The other parts of this roadmap and the roadmaps that use it cite its sections as §1–§19 with clause letters. Section n of that numbering is section k.n here, k its layer, and every clause letter is kept: §11(c) is 3.11(c), §19(e) is 5.19(e). Layer 1 holds §§1–3 (1.1–1.3), Layer 2 §§4–8 (2.4–2.8), Layer 3 §§9–11 (3.9–3.11), Layer 4 §§12–17 (4.12–4.17) and Layer 5 §§18–19 (5.18–5.19). The clauses 2.4(d), 2.6(c), 4.13(f) and 5.19(f) are added here and have no counterpart in that numbering.
- **The suppliers' numbering.** Every supplier is cited by the ids of its headings. In HyperfiniteLengthCategories and its Parts II, III, V and VI, in VerticalFluxReduction, GlobalAndLocalRegisters, InterpolationAtRetainedPlaces, SimultaneousFeasibilityOfPrices, ObstructionToMixingPartII, ObstructionToMixingPartIII, RestrictionSpacesOfStations, SimultaneousNearMinimizers, ActivationOfProjectedProductsPartII, SamplingFromExpandingNets, ExtractionOfGaussianFlags and NonstandardExtensionsAndTransfer, the section with minor id N is the one that the family cites as §N: the family's short reference §14(e) to HyperfiniteLengthCategoriesPartII is HyperfiniteLengthCategoriesPartII §5.14(e), §21 of InterpolationAtRetainedPlaces is its §6.21, and §13(vi) of GlobalAndLocalRegisters is its §5.13(vi). The sections of Layer 0 cited from ObstructionToMixing (§0.28) and ObstructionToMixingPartII (§§0.23 and 0.24) have no number in the family's short references. The yield of a paint, yield(d, m) of InterpolationAtRetainedPlaces §6.21, is the zone the library calls read(d).
- **Needs lines and Dependencies.** The *Needs:* lines cite the sections of this roadmap, of GlobalAndLocalRegisters, InterpolationAtRetainedPlaces, SimultaneousFeasibilityOfPrices, ObstructionToMixing, ObstructionToMixingPartII, ObstructionToMixingPartIII, ActivationOfProjectedProductsPartII, SamplingFromExpandingNets, RestrictionSpacesOfStations, SimultaneousNearMinimizers, ExtractionOfGaussianFlags and GraphConnectivityAndFlows, and the library declarations, directly. The sections of HyperfiniteLengthCategories and its Parts II, III, V and VI, and of VerticalFluxReduction that a section needs are listed, with section signs, section by section in the `### Dependencies` of its layer, and its *Needs:* line names those roadmaps in a closing clause that points there.
- **Notation.** z is an input (GlobalAndLocalRegisters §2.5) with scale G, depth budget A, constants l ≤ L, discount d = 1/l and roll space Ω; m is a mill of z (GlobalAndLocalRegisters §5.13) with cold length category C, height ht, δ = res(1/l) and lip = res L; r is a pool of z (InterpolationAtRetainedPlaces §6.21). R_G is the residue field with val and res (HyperfiniteLengthCategoriesPartII §2.6); for x, y ∈ R_G, "x is EjS_i-moderate (tiny)" refers to val x, and x ≤ₐ[F] y means val x ≤ₐ_v(F) val y. Objects, subobjects (cuts), Sub X, dim, the leakage D(U, V) = dim U − dim(U ⊓ V), hull and maps are those of HyperfiniteLengthCategoriesPartIII §§3.9–3.14; X^I, U^I and f^I are those of ExtractionOfGaussianFlags §1.1(a), for G-small I; sectors s = (lo ≤ hi), obj(s) and up_s are those of HyperfiniteLengthCategoriesPartVI §4.14; travel(U, V) = D(U, V) + D(V, U), the splice identity, sorting, fragments, mass(x) = dim x.lo + dim x.hi and tl(x, y) = D(x.lo, y.lo) + D(x.hi, y.hi) are VerticalFluxReduction §§2.4(a)–(c) and 2.5(a). spill(f, Y) = D(f(Y), Y) for an endomorphism f. The leakage always carries two arguments.
- **Constants.** The scales used are EjS_5, EjS_8, EjS_10, EjS_14, EjS_17 and SlackS_550000000 (HyperfiniteLengthCategoriesPartII §5.14(d)–(e)); tier_n = res(Ej_n); Big = [EjN_12], Page = [EjN_19] and Repeat = [EjN_20], with EjN_n = 2^(Ejbits_n) the hypernatural of Ej_n. Two scale facts are used throughout. (E1) For i < j, Ej_j exceeds every standard power of Ej_i (HyperfiniteLengthCategoriesPartII §5.14(e)), so Ej_i^n/Ej_j is EjS_k-tiny for every standard n and every k < j; and Slack_i ≤ Slack_0 = Ej_0 (HyperfiniteLengthCategoriesPartII §5.14(d)). (E2) Under a regime (1.1(a)), EjS_n ≤ EjS_50 ≤ G for n ≤ 50, so every Ej_n with n ≤ 50 is G-moderate and tier_n > 0; and Ej_15 ≤ l ≤ L (GlobalAndLocalRegisters §2.5) gives lip ≥ Ej_14, lip EjS_16-moderate, and 0 ≤ δ ≤ 1/Ej_15, which is EjS_14-tiny. *Witness:* the bound Ej_14^n·Ej_19/Ej_21 of 3.11(b) is at most Ej_19^(n+1)/Ej_21, after Ej_14 ≤ Ej_19, and (E1) at i = 19, j = 21, k = 17 makes it EjS_17-tiny.
- **Words with two meanings.** Each object below has its own name in prose; the library's name is given once, at its definition, in plain type.

  | Here | Library | Not to be confused with |
  | --- | --- | --- |
  | keepers keep_i of a request (1.1(c)) | guards | the guards of RestrictionSpacesOfStations §1.3 |
  | pull_j(Y), the pullback along a test (1.1(d)) | probe | the probes of HyperfiniteLengthCategories §3.8; bincut(W′) of 4.13(e) |
  | the boosted score bscore (2.5(c)) | score | the scores v along moves (3.10) |
  | Backed(S, x, k) (2.5(a)) | Cert | the ray certificates of ExtractionOfGaussianFlags §2.6 |
  | the shears shear_i = throw(f_i, g_i) (2.6(b)) | test | the tests of a request; the coupon's tests test_t |
  | coatings and canvases (2.7(b)) | Shade, Canvas | the shades of InterpolationAtRetainedPlaces §1.2 |
  | expense_N, expense1_N (2.7(c), 4.14(b)) | cost, costOne | the cost of a bundle (GlobalAndLocalRegisters §3.9) |
  | berths (3.9(b)) | Seat | the seats of ObstructionToMixingPartIII §4.13 |
  | the test cut tc_j(U) of a berth (3.11(a)) | test | the tests j of a request |
  | a test page d : Page → tests (3.11(c)) | Menu | the menus of SimultaneousFeasibilityOfPrices §1.7, HyperfiniteLengthCategoriesPartV §1.1 and SamplingFromExpandingNets §1.5 |
  | the safety score sf and the price score pr (3.11(c)) | B, D | registers B; the leakage D(U, V); scales D |
  | rate(d) of a test page (3.11(c)) | rate | the rate rate_j of one test |
  | presents (4.13(b)) | Offer | the offers of HyperfiniteLengthCategoriesPartV §2.5 |
  | the tray tariff theorem (Tariff) (4.13(e)) | layout | the layout of a plate (VerticalFluxReduction §4.8) |
  | tray triples (4.13(e)) | Trial | the trials of ExtractionOfGaussianFlags §3.12 |
  | Single(a, N, v) (4.13(d)) | Solo | solo of InterpolationAtRetainedPlaces §5.17 |
  | the comparator step cs_k of a sweep (4.14(a)) | tick | the mesh point tick(j, k) (5.19(a)) |
  | the depth q of a sweep or shift system (4.14(a), 4.15(a)) | D | the leakage; scales |
  | signed shift systems (4.15(a)) | Rotor | the rotor of ObstructionToMixingPartIII §1.3 |
  | the clause (Listing) (4.16(b)) | standard_book | the book of a pool (InterpolationAtRetainedPlaces §6.21) |
  | Tendered(v) and spend (4.17(b)) | Quoted, ask | the quotes of RestrictionSpacesOfStations §4.15; ask of SimultaneousFeasibilityOfPrices §1.6(b) and GlobalAndLocalRegisters §5.13 |
  | the address type Addr (4.17(c)) | Lanes | the lanes of ExtractionOfGaussianFlags and HyperfiniteLengthCategoriesPartVI |
  | a page band (5.18(a)) | Band | the bands of ExtractionOfGaussianFlags §2.3 |

  The charge of 1.1(b) is not the charge of a plate (VerticalFluxReduction §4.12). In 2.5 the maps test_t are the coupon's tests (SimultaneousFeasibilityOfPrices §1.6(b)). The scale D of Mat_D (VerticalFluxReduction §1.1(c)) is written D, as there.
- **Legality.** Statements carry the library's legality hypotheses ("for legal W", HyperfiniteLengthCategories §4.9(b)). In routes, a family obtained by composing legal operations with legal families is legal (HyperfiniteLengthCategories §§4.9 and 4.11), and the routes do not repeat it. The side conditions the collection's Lean development closes without display are legality, transfer of finite identities (HyperfiniteLengthCategories §2.5), and comparisons of constants through (E1)–(E2); every comparison of constants a T1 route uses is written out.
- **Junk values.** A quotient of a score by c = 0 is the zero score (3.10(a)); a test page's denominators are positive (3.11(c)), so no other division by zero occurs; tick clips its arguments at EjN_6 and EjN_9 (5.19(a)); bid(y, test) is a chosen real, and every statement holds for every choice (2.5(b)).
- **Statuses and the collection's proofs.** Every section carries a status. *T1*: the route written is complete from Mathlib, the cited sections of the named roadmaps and earlier sections. *T2*: the statement is exact and the route names the steps of the collection's proof in order; the detailed proof is the collection's, in the files named. *Definitions*: the section only defines. A statement with a declaration and a closed term in the collection's Lean development (OAI26lib, lean/OAI/NumberTheory at commit 25d68c0, abbreviated F = EllipticRank/Flux and RC = RankCircuits) is proved there; its files and declarations are named at the section, in plain type, as the library's names and not as Lean names of this roadmap. Written here, and not the collection's: 2.4(d), 2.6(c), 4.13(f), 5.19(f), the addition to GraphConnectivityAndFlows, and every Check. OAI26TSF (M2) and OAI26BSD (M1) are cited by printed number and page and are compared, never used. All three texts are machine-written and unrefereed.
- **The flux theorem's status.** 1.3(b) is stated here; its proof, the vertical flux reduction, is VerticalFluxReductionPartIII §4.18, from the strictification theorem (VerticalFluxReduction §3.7(c), proved in VerticalFluxReduction §5.13(c)) and the extraction theorem (ExtractionOfGaussianFlags §2.8, proved in ExtractionOfGaussianFlagsPartVI §5.17). Its first conjunct (P) is proved here (2.8) and uses neither. No section of this roadmap uses 1.3(b), the strictification theorem or the extraction theorem.
- **Formal statements.** Inputs, mills, pools, length categories, R_G, legality and sectors are the objects of HyperfiniteLengthCategories and its parts, GlobalAndLocalRegisters and InterpolationAtRetainedPlaces, and are in neither pinned library. The headline theorems of this roadmap, the flux theorem (1.3(b)), the prediction of heights (2.8), the joint choice of peaks (4.17(c)) and the band theorem (5.19(e)), are written in these objects, so none of them is statable at the pins: the roadmap's Lean file declares no theorem, and its module docstring names each headline with the carriers it lacks. The clauses statable against Mathlib, the sheared-image identity 2.6(c) and graph travel 4.13(f) for finite-dimensional vector spaces, the signed shift system on 𝔽₂^q of 4.15(b) and the tick mesh 5.19(f) over ℝ, are lemmas and computations that the headlines use, not headlines, and are stated in this README only. The file declares no data and sets no option.
- **Universe levels.** Index types of products, keepers, tests and K are internal types of the lowest universe, as in the collection's Lean development.

## Layer 1: Requests and the statement of the flux theorem

This layer states the flux theorem with every definition it needs: the regime of an input; the charge of a subobject and the bare objects and clean maps it singles out; requests with their pullbacks, prices and synchronized subobjects; valid requests and setups; and the answer to a template.

### 1.1 Regimes; charge, bare objects and clean maps; requests, pullbacks, prices and synchronized subobjects

Let z be an input, m a mill of z with cold category C, and r a pool of z.

(a) *Regimes.* A regime for z consists of: EjS_50 ≤ G; Ej_15 ≤ l; L is EjS_16-moderate; |Ω|ₕ = EjN_30; and Slack_680000000 ≼ A. Under a regime, Big is G-small.

(b) *Charge, bare and clean.* For an object X of C and U ∈ Sub X, charge(U) = ht(zone of U), which is legal. X is *bare* if ht(num X) = ht(den X) = 0. A map f : X → Y is *clean* if the graph of f (HyperfiniteLengthCategoriesPartIII §3.11) has charge 0 in X × Y. A zone of a register B is *pigmented* if it is the yield of a paint of r into B, and X is *plain* if num X and den X are pigmented.

(c) *Requests.* A request a on m consists of an object V of C; an internal type of keepers with a map keep : keepers → (V → V) (the library's guards); a G-small internal type K; and an internal type of tests with, for every test j, an object src_j, a map tube_j : src_j → V^K and elements rate_j, target_j ∈ R_G.

(d) *Pullbacks, prices, synchronized subobjects, good endomorphisms.* For a G-small I and Y ∈ Sub(V^I), let tubePow_j : src_j^I → (V^I)^K be tube_j^I followed by the exchange (V^K)^I ≅ (V^I)^K (ExtractionOfGaussianFlags §1.1(d)), pull_j(Y) = tubePow_j⁻¹(Y^K) (the library's probe), and

    price_j(Y) = charge(pull_j ⊥) − charge(pull_j Y) − rate_j·dim Y.

Y is *synchronized* if charge(Y) and spill(keep_i^I, Y), for every keeper i, are EjS_17-tiny. An endomorphism f of V is *good* if f is clean, f∘keep_i = keep_i∘f for every i, and some legal family of clean maps g_j : src_j → src_j has f^K∘tube_j = tube_j∘g_j for every j. total = V^Big.

Route (T1 for (a)). EjN_12 is G-moderate, since EjS_12 ≤ EjS_50 ≤ G (E2), so [EjN_12] is G-small (HyperfiniteLengthCategoriesPartII §§2.7(d) and 4.12(a)).

*Needs:* GlobalAndLocalRegisters §§2.5, 3.7 and 5.13; InterpolationAtRetainedPlaces §6.21; ExtractionOfGaussianFlags §1.1; and the sections of HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII that the Dependencies of this layer list for this section.

**Checks.**

- *Prices at the bottom.* price_j(⊥) = charge(pull_j ⊥) − charge(pull_j ⊥) − rate_j·0 = 0 for every test j and every I: a price measures a loss relative to ⊥, and the variant without the first term would give −charge(pull_j ⊥), which is not 0 when the kernel pull_j(⊥) of tubePow_j has positive charge.
- *The order of the exchange.* For K = I = {0, 1}, tube_j^I sends (x_0, x_1) to (tube_j x_0, tube_j x_1) ∈ (V^K)^I, and the exchange makes the i-th coordinate of the k-th component the k-th coordinate of tube_j(x_i); so pull_j(Y) is {x : for every k, (tube_j(x_i)_k)_i ∈ Y}. Without the exchange, Y^K would be compared with a point of (V^K)^I, a power of another object.
- *Bare objects for the height dim.* For a height equal to dim, as in the trivial gauge of RestrictionSpacesOfStations §5.17 (ht = dim, δ = 0, lip = 1), which is not the gauge of a mill (a mill has δ = res(1/l) and lip = res L, GlobalAndLocalRegisters §5.13(i)), ht(num X) = ht(den X) = 0 forces num X = den X = ⊥ (HyperfiniteLengthCategoriesPartIII §2.7(b)), so the only bare object is 0 and only maps out of 0 are clean: bareness is a property of the height, and it is not implied by dim X = 0 alone.

Status: definitions; (a) T1. Locator: OAI26lib, F/Request.lean (compileScale, activateScale, feeScale, payScale, synchScale, menuScale, Big, Regime, Bare, Clean, Pigment, Plain, charge, tubePow, probe, fee, Request, spill, price, Sync, Good, total).

### 1.2 Valid requests and setups

Let z have a regime and let a be a request on m.

(a) *Validity.* a is *valid for r* if:
- V is bare; dim V is EjS_5-moderate and not EjS_5-tiny;
- keepers is EjS_18-small, K is EjS_14-small, and tests is SlackS_550000000-small and nonempty;
- keep, src, tube, rate and target are legal;
- for every test j: 0 < target_j, target_j is EjS_5-moderate and not EjS_5-tiny, rate_j is EjS_14-moderate, tube_j is surjective and src_j is bare;
- for every test j: price_j(⊤) ≤ (target_j/1000)·dim(total) on total, and price_j(Y) ≤ₐ[EjS_10] price_j(Y′) for synchronized Y ≤ Y′ in Sub(total);
- V is plain; and there are legal families of paints of r reading den(src_j) (over the tests), the zone of the graph of keep_i in V × V (over the keepers) and the zone of the graph of tube_j in src_j × V^K (over the tests).

(b) *Setups.* A setup of a consists of: an internal environment e and an internal stock S with e's number d, that is, elements of ★Env and ★Stock(d) (ObstructionToMixingPartII §1.1) for the environments of ObstructionToMixing §0.28(a) and the stocks with dimension d of ObstructionToMixingPartII §0.23(d); a hyperreal L′ with Veto(L′, e, S) (ObstructionToMixingPartIII §6.21(b)); and an action of S on V (ObstructionToMixingPartII §1.1) such that scalar(s) is good for every internal scalar s of S and gate(g) is good for every internal signed cell table g of S (ObstructionToMixingPartII §0.24(a)), dim ker gate(g) is EjS_8-tiny for every such g with ★Ready(e, S, 1/L′, g) (ObstructionToMixingPartII §0.24(e)), and id_V + id_V is injective. Readiness is stated through the activation problems and certificates of ActivationOfProjectedProductsPartII §4.14, and the veto quantifies over the length categories at scales at least EjS_2 and over the ports of SamplingFromExpandingNets §1.6. Environments, stocks, scalars, signed cell tables and readiness belong with SimultaneousArithmeticRealization Layer 1; ObstructionToMixing §0.28 and ObstructionToMixingPartII §§0.23 and 0.24 state them for that layer.

*Needs:* 1.1; InterpolationAtRetainedPlaces §6.21; ObstructionToMixing §0.28; ObstructionToMixingPartII §§0.23, 0.24 and 1.1; ObstructionToMixingPartIII §6.21; ActivationOfProjectedProductsPartII §4.14; SamplingFromExpandingNets §1.6; and the sections of HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII that the Dependencies of this layer list for this section.

**Checks.**

- *Bare objects have synchronized ends.* If V is bare, ⊥ and ⊤ of total are synchronized: ht((den V)^Big) = tier_12·ht(den V) = 0 and ht((num V)^Big) = 0, a weight being additive over products (HyperfiniteLengthCategoriesPartIII §4.17(b)), and spill(f, ⊥) = D(⊥, ⊥) = 0, spill(f, ⊤) = D(f(⊤), ⊤) = 0 for every endomorphism f. So the monotonicity clause of validity compares price_j(⊥) = 0 (1.1, Checks) with price_j(⊤) ≤ (target_j/1000)·dim(total), and gives 0 ≤ₐ[EjS_10] price_j(⊤).
- *Validity excludes the zero object.* For V = 0, dim V = 0 is EjS_5-tiny, so no request on the zero object is valid. What the later sections use is that dim V is positive and not EjS_5-tiny: 5.18(c) needs it to place 0.40875·dim V + 8.75ε, with ε EjS_10-tiny, below (3/4)·dim V, and 5.18(d) to place EjS_10-tiny errors below dim V/(40·tier_6).

Status: definitions. Locator: OAI26lib, F/Request.lean (Valid, with the fields bareV, dim_mod, dim_visible, guards_small, columns_small, tests_small, exists_test, legal_guard, legal_src, legal_tube, legal_rate, legal_target, target_pos, target_mod, target_visible, rate_mod, epi, bare_src, price_top, price_mono, plain_V, plain_den, plain_guard, plain_tube); F/Target.lean (Request.Setup, with the fields e, S, tolInv, veto, action, good_scalar, good_gate, activate, double).

### 1.3 Answers to a template; the flux theorem

(a) *Answers.* Let z have a regime, a be a request on m, and t a template for C (ExtractionOfGaussianFlags §2.9(a)) with index type N, emit and penalty. Answer(a, t) means: there are a sector s of total and a legal family u : N → Sub obj(s) such that s.lo and s.hi are synchronized; price_j(s.hi) − price_j(s.lo) ≤ 10·target_j·dim obj(s) for every test j; 1 ≤ dim obj(s); up_s(emit(u)(i)) is synchronized for every i ∈ N; and penalty(u) ≤ dim obj(s)/100.

(b) **The flux theorem.** It is the conjunction of:
- (P) for every input z, every mill m of z and every pool r of z, Prediction(m, r) (InterpolationAtRetainedPlaces §6.21): some internal p on shapes and raw recipes has, for every register B and every paint d of r into B, an element a = ★p(B, d) that is G-moderate with ht(yield d) ≤ res a ≤ (1 + δ)·ht(yield d);
- (A) for every input z with a regime, every mill m of z, every pool r of z and every request a on m: if a is valid for r and has a setup, then Answer(a, t) holds for every template t for C.

Status of (b): stated here. (P) is proved in 2.8 and uses neither hypothesis of the reduction. The conjunction is proved in VerticalFluxReductionPartIII §4.18, from the strictification theorem (VerticalFluxReduction §3.7(c), proved in VerticalFluxReduction §5.13(c)) and the extraction theorem (ExtractionOfGaussianFlags §2.8, proved in ExtractionOfGaussianFlagsPartVI §5.17), with the page band of 5.19(e) for every test page.

*Needs:* 1.1; 1.2; InterpolationAtRetainedPlaces §6.21; ExtractionOfGaussianFlags §2.9; and the sections of HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

**Checks.**

- *The degenerate sector is excluded by the dimension clause.* For a valid request, the degenerate sector s = (⊥, ⊥) of total satisfies every clause of Answer(a, t) except 1 ≤ dim obj(s) whenever penalty(u) ≤ 0 at the only table u (every u(i) = ⊥, as obj(s) has dimension 0): its ends are synchronized (1.2, Checks), every gain is 0 ≤ 0, and up_s(⊥) = s.lo = ⊥. The clause 1 ≤ dim obj(s) is what makes an answer carry information.

Manuscript (a comparison). OAI26TSF Theorem 12.3 "Vertical flux" (p. 329), Proposition 18.3 "Choice of the intervals" (p. 477) and Theorem 18.5 "Simultaneous intervals" (p. 484), and OAI26BSD Theorem 3.65 "A common interval with matching" (p. 88), whose proof cites OAI26TSF Theorem 18.5. The differences: Theorem 12.3 gives a functor to a strict category of flux and realises a violated graph inequality, where 1.3(b) has no functor and an answer for every template; Theorem 18.5 gives a weighted product of diagrams with a natural pair of cuts bounded at every mesh slot, by a minimax and Carathéodory argument from mean bounds of at most 3000 per menu item (Proposition 18.3), where 1.3(a) asks one sector of V^Big with gain at most 10·target_j·width for every test.

Status: (a) definition; (b) stated here, route and status those of VerticalFluxReductionPartIII §4.18. Locator: OAI26lib, F/Target.lean (Request.Answer, Theorem); the term is F/Main.lean (reduction), VerticalFluxReductionPartIII's.

### Examples

The height dim, as in the trivial gauge, under which only the zero object is bare; prices of a test at ⊥ and at ⊤; the degenerate sector (⊥, ⊥), excluded from answers.

### Dependencies

1.1 uses HyperfiniteLengthCategories §§2.5, 4.9, 4.10 and 4.11, HyperfiniteLengthCategoriesPartII §§1.2, 2.6, 2.7, 4.12 and 5.14, HyperfiniteLengthCategoriesPartIII §§3.9, 3.11, 3.12, 3.14 and 4.15, GlobalAndLocalRegisters §§2.5, 3.7 and 5.13, InterpolationAtRetainedPlaces §6.21 and ExtractionOfGaussianFlags §1.1; its Checks also use RestrictionSpacesOfStations §5.17 and HyperfiniteLengthCategoriesPartIII §2.7(b). 1.2 uses 1.1, HyperfiniteLengthCategoriesPartII §§1.2 and 2.7, HyperfiniteLengthCategoriesPartIII §4.17, InterpolationAtRetainedPlaces §6.21, ObstructionToMixing §0.28, ObstructionToMixingPartII §§0.23, 0.24 and 1.1, ObstructionToMixingPartIII §6.21, ActivationOfProjectedProductsPartII §4.14 and SamplingFromExpandingNets §1.6. 1.3 uses 1.1, 1.2, HyperfiniteLengthCategoriesPartVI §4.14, InterpolationAtRetainedPlaces §6.21 and ExtractionOfGaussianFlags §2.9.

## Layer 2: Charge, bids and the prediction of heights

This layer proves the calculus of charge for every weight, the bounds that richness gives a posted bid and its tender, the dimension of a sheared image with the estimate of mean distance plus height that three tenders give, the operations on paints with coatings and approval, and from these the prediction of heights.

### 2.4 The calculus of charge and clean maps

Let X, Y, Z be objects of C, I a G-small internal type and A, B legal families of objects over I.

(a) For U, V ∈ Sub X: 0 ≤ charge(U); charge(U) ≤ charge(V) + lip·travel(U, V); charge(U ⊓ V) + charge(U ⊔ V) ≤ charge(U) + charge(V); charge(U × V) = charge(U) + charge(V); charge(Π_i U_i) = Σ_i charge(U_i) for a legal family U_i ∈ Sub A_i; and charge(U^I) = res|I|ₕ·charge(U). Products, hyperfinite products and powers of bare objects are bare, and on a bare object charge(⊥) = charge(⊤) = 0.

(b) If f : X → Y has a spelling (VerticalFluxReduction §2.3) or is clean, then charge(U ⊓ f⁻¹V) + charge(f(U) ⊔ V) ≤ charge(U) + charge(V) for U ∈ Sub X, V ∈ Sub Y. A clean f has charge(⊤_X) = 0 = charge(⊥_Y), charge(f(U)) ≤ charge(U) and charge(f⁻¹V) ≤ charge(V); the first is an equality if f is injective, and then X is bare; the second is an equality if f is surjective, and then Y is bare. A spelled map between bare objects is clean; in particular 0 and the identity between bare objects are clean.

(c) Clean maps between bare objects are closed under pairing, composition, hyperfinite pairing, blocks, powers, sums, negatives, differences and inverses. The subobjects of charge 0 are closed under ⊓, ⊔, ×, Π, images and preimages along clean maps, and under images along spelled maps into bare objects and preimages along spelled maps from bare objects.

(d) *Every weight.* Let w be a weight on the zones of C (HyperfiniteLengthCategoriesPartIII §4.17) and c ≥ 0 in R_G with w(U) ≤ w(V) + c·travel(U, V) for zones U, V of one wire. Put charge_w(U) = w(zone of U), call X w-bare if w(num X) = w(den X) = 0 and f w-clean if its graph has charge_w 0. Then (a)–(c) hold with charge_w, w-bare, w-clean and c in place of charge, bare, clean and lip. (a)–(c) are the case w = ht, c = lip, which the gauge of m provides (RestrictionSpacesOfStations §5.17(b)).

Route (T1).
- (a) The zone of a subobject determines it, and the zones of U ⊓ V, U ⊔ V, U × V and Π_i U_i are the meet, join and products of the zones (HyperfiniteLengthCategoriesPartIII §§3.9(b), 3.10(b) and 4.15). Nonnegativity, w(U × V) = w(U) + w(V) and w(ΠU) = Σ_i w(U_i) are HyperfiniteLengthCategoriesPartIII §4.17(a)–(b); a residue sum of a constant over I is res|I|ₕ times it (HyperfiniteLengthCategoriesPartII §4.12(b)–(c)); submodularity is VerticalFluxReduction §2.6(a); the Lipschitz clause is the hypothesis on c, travel of subobjects being that of their zones (VerticalFluxReduction §2.4(a)).
- (b) For f spelled by u, the zones of U ⊓ f⁻¹V and f(U) ⊔ V are where(zone U, u, zone V) and u(zone U) ⊔ zone V (HyperfiniteLengthCategoriesPartIII §§2.6(d) and 3.12), and VerticalFluxReduction §2.6(a) gives w(where(U, u, V)) + w(u(U) ⊔ V) ≤ w(U) + w(V). For clean f, with G′ = graph ⊓ fst⁻¹U: f(U) = snd(G′) and U ⊓ f⁻¹V = fst(G′ ⊓ snd⁻¹V); the spelled inequality for fst at (graph, U) and for snd at (G′, V), charge(graph) = 0, and charge(fst H) ≤ charge(H) (HyperfiniteLengthCategoriesPartIII §4.17(a)) give it. charge(⊤_X) ≤ charge(graph) = 0 as ⊤_X = fst(graph); the spelled inequality for fst at (graph, ⊥), where graph ⊓ fst⁻¹⊥ = ⊥ × ⊥, gives charge(⊥_Y) ≤ 0. The inequality for images is the case V = ⊥, and the one for preimages the case U = ⊤_X, with charge(⊤_X) = 0 = charge(⊥_Y) and charge ≥ 0; for injective f, the case U = ⊤_X, V = f(U′) gives charge(U′) ≤ charge(f(U′)), and the resulting equality at U = ⊥_X gives charge(⊥_X) = charge(⊥_Y) = 0; for surjective f, the case (f⁻¹V, ⊥) gives charge(V) ≤ charge(f⁻¹V), and at V = ⊤_Y it gives charge(⊤_Y) = 0. A spelled map between bare objects: the graph is (id, f)(⊤), and its charge is at most charge(⊤_X) = 0.
- (c) The graphs of pairs, composites, blocks, sums, negatives and inverses are images or preimages of graphs along spelled maps between bare products (VerticalFluxReduction §2.3), and (a)–(b) apply.
- (d) The routes above use only the weight axioms, VerticalFluxReduction §2.6(a), which holds for every weight, and the Lipschitz hypothesis.

*Needs:* 1.1; RestrictionSpacesOfStations §5.17; and the sections of HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII and VerticalFluxReduction that the Dependencies of this layer list for this section.

**Checks.**

- *The zero weight.* For w = 0 every object is w-bare and every map w-clean, and every clause of (a)–(c) holds for every c ≥ 0; for w = dim with c = 1 (a weight with the Lipschitz bound, RestrictionSpacesOfStations §5.17, Checks), charge_w(U) = dim U + dim den X (HyperfiniteLengthCategoriesPartIII §3.9(c)), the w-bare objects are the zero objects, and a w-clean map has source 0 (as charge_w(⊤_X) = dim(num X) must vanish).
- *The Lipschitz constant.* For w = dim, c = 1 satisfies the hypothesis of (d), as dim U − dim V ≤ D(U, V) ≤ travel(U, V); c = 0 fails at U = ⊤, V = ⊥ of any object of positive dimension. The clause is a hypothesis on the pair (w, c), and the gauge supplies it for (ht, lip).
- *Equality needs injectivity.* For the zero map 0 : X → Y between bare objects, charge(0(U)) = charge(⊥_Y) = 0 ≤ charge(U), strictly when charge(U) > 0; the equality clause of (b) is asked only for injective maps.

Status: T1; (d) written here. Locator: OAI26lib, F/Charge.lean (charge_nonneg, charge_change, charge_submod, charge_prod, charge_pi, charge_pow, Bare.prod, Bare.pi, Bare.pow, Bare.charge_bot, Bare.charge_top, charge_spell, charge_image_fst_le, Clean.splice, Clean.zero_num, Clean.zero_den, Clean.charge_image_le, Clean.charge_preimage_le, Clean.spell, Clean.zero, Clean.id, Washed and its closure lemmas); F/Clean.lean (pair, comp, pi, block, pow, add, neg, sub, charge_image, charge_preimage, bare_src, bare_dst, symm); proved in the collection's Lean development for w = ht.

### 2.5 Posted bids from richness; the sandwich bound of a tender

Let F be a frame (GlobalAndLocalRegisters §1.3(c)) with the constants L, M, dust and G_P of its palette's scale (SimultaneousFeasibilityOfPrices §1.5; G_P occurs in (b) only) and extra E; let a, b, c be shapes (SimultaneousFeasibilityOfPrices §1.1), y a bundle on b (SimultaneousFeasibilityOfPrices §1.4) and, for t in the roll, test_t : a × b → c the coupon's tests.

(a) For S ∈ ℝ, a bundle x on a and an oracle ticket k, Backed(S, x, k) (the library's Cert) means: every form σ supported on {w : card w ≤ M, k ∈ w} (HyperfiniteLengthCategoriesPartV §1.1(a)) has 2L·E_t σ(e(x × y, test_t)) ≤ L·(cap x + 1/M) − cost x + dust − S, with the entropy reader e, cap and cost of GlobalAndLocalRegisters §3.9(b). Posted(S) means: accept holds for the coupon (a, b, y, c, test, S) (SimultaneousFeasibilityOfPrices §1.6(b)–(c)), and Backed(S, x, k) for some one-slot bundle x and some ticket k. If RichAt(E, (a, b, y, c, test, 0)) (InterpolationAtRetainedPlaces §6.20), then Posted(S) for some S.

(b) bid(y, test) is a chosen real S, for coded shapes and the packed bundle, with Posted(S) whenever some S has Posted(S); it is *posted* if E is rich for a book containing the keys of y and vol a, vol b, vol c and the slot count of y are at most G_P.

(c) Let z be an input with Ω G-small, m a mill of z, y ∈ Ore(b) fine and test internal. For zones U of a, bscore(y, test, U, ρ) = lip·dim U − 2·lip·mean_t dim((U × zone y).image test_t) − ρ·ht U, the boosted score (the library's score). Sandwich(S) means: S is G-moderate, bscore(U, 1 + δ) ≤ res S for every U, and res S ≤ bscore(W, 1) for some W. tender(y, test) = ★bid, and y is *eligible* for r if every key of y is in the book of r. For fine eligible y: Sandwich(tender(y, test)).

Route (T2; the side conditions are the collection's).
- (a) RichAt gives S, acceptance, a key k with an isomorphism i of its shape onto a, and the winner inequality for E's tables; x is the one-slot bundle of k turned by i. The reader honours the empty menu by a ticket whose worlds have tables in the convex hull of E's (GlobalAndLocalRegisters §1.3(a); SimultaneousFeasibilityOfPrices §1.7(c)); the winner inequality cuts out a convex set of tables (Mathlib `convexHull_min`), so it holds at these worlds, where the coupon's ask at the seed bundle of k is the mean of the readers e(x × y, test_t), and rkey(seed k) − rate(k) ≤ 1/M (the blanket, SimultaneousFeasibilityOfPrices §1.7(b)); the readers are bounded by M^20 (GlobalAndLocalRegisters §1.3(b)), so the positivity of supported forms on bounded readers (HyperfiniteLengthCategoriesPartV §1.1(a)) gives Backed.
- (b) A choice.
- (c) The master oracle realises the readers of the tests at the ticket by an internal form supported as Backed asks (HyperfiniteLengthCategoriesPartV §§1.3–1.4; the input's ready and width ≤ M, GlobalAndLocalRegisters §2.5); dust and 1/M are G-tiny; the mill's clauses on zones (GlobalAndLocalRegisters §5.13(v)) give S ≤ₐ_G val bscore(zone x, 1) for the winner; the cash clause (GlobalAndLocalRegisters §5.13(vi)) bounds the boosted scores from above; coding isomorphisms keep scores.

*Needs:* SimultaneousFeasibilityOfPrices §§1.1, 1.4, 1.5, 1.6 and 1.7; GlobalAndLocalRegisters §§1.3, 2.5, 3.7, 3.9 and 5.13; InterpolationAtRetainedPlaces §§6.20 and 6.21; Mathlib `convexHull`, `convexHull_min`; and the sections of HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII and HyperfiniteLengthCategoriesPartV that the Dependencies of this layer list for this section.

**Checks.**

- *The boosted score at ⊥.* bscore(y, test, ⊥, ρ) = −2·lip·mean_t dim(test_t(⊥ × zone y)) for every ρ, as dim ⊥ = ht ⊥ = 0 (HyperfiniteLengthCategoriesPartIII §4.17(a)); so a sandwich gives res S ≥ −2·lip·mean_t dim test_t(⊥ × zone y), the lower bound of the cash clause (GlobalAndLocalRegisters §5.13, Checks).
- *The two boosts differ.* The lower half of Sandwich uses ρ = 1 + δ and the upper half ρ = 1: since ht ≥ 0 and δ ≥ 0, bscore(U, 1 + δ) ≤ bscore(U, 1), so the two halves are compatible; with ρ = 1 + δ in both halves, Sandwich would assert that bscore(·, 1 + δ) attains its maximum at res S, while the stated form asks only that res S lie between that maximum and some value of bscore(·, 1).

Status: T2. Locator: OAI26lib, F/Quote.lean (keyOre, seedOre, ask_eq, conc, feeMap_bound, affine, Cert, Posted, posted_of_richAt); F/Master.lean (dust, tiny_dust, meanRoll_approx, score, upper, Sandwich, hposted, sandwich); F/Normalize.lean (bid, posted_bid, tender, Eligible, hposted_tender, score_packed, sandwich_tender).

### 2.6 The dimension of a sheared image; an estimate of mean distance plus height by three tenders

(a) For zones U of a wire A and N of B and arrows f : B → A, g : B → D, let throw(u, n) = (u + f n, g n) and ker(N, g) = N ⊓ g⁻¹(0). Then

    2·dim throw(U × N) = travel(U, f(ker(N, g))) + dim U + dim g(N) + dim (f, g)(N).

(b) Let z, m be as in 2.5(c), y ∈ Ore(b) fine and eligible for r, and f_i : b → a, g_i : b → c internal arrows (i ∈ Ω). Put mist_i = f_i(ker(zone y, g_i)), echo(g) = mean_i dim g_i(zone y), blank(g)_i = id × g_i, joint_i = (f_i, g_i), shear_i = throw(f_i, g_i), and

    ink = (tender(blank g) + tender(blank joint))/2 − tender(shear).

For a family N_i of zones of a and v ∈ R_G, Aware(N, v) means: v ≤ (1 + δ)·ht U + lip·mean_i travel(U, N_i) for every zone U of a, and ht W + lip·mean_i travel(W, N_i) ≤ v for some W. Then ink is G-moderate and Aware(mist, res ink).

(c) *In vector spaces.* For finite-dimensional vector spaces A, B, D over a field, subspaces U ≤ A and N ≤ B and linear maps f : B → A, g : B → D, with throw(u, n) = (u + f n, g n) and travel(U, W) = 2·dim(U ⊔ W) − dim U − dim W, the identity of (a) holds with ker(N, g) = N ⊓ ker g.

Route (T1).
- (a) The second projection maps throw(U × N) onto g(N) with kernel part U ⊔ f(ker(N, g)), so dim throw(U × N) = dim(U ⊔ f(ker(N, g))) + dim g(N); rank–nullity along the second projection gives dim (f, g)(N) = dim f(ker(N, g)) + dim g(N) (HyperfiniteLengthCategoriesPartIII §2.7(c)); and travel(U, W) = 2·dim(U ⊔ W) − dim U − dim W (VerticalFluxReduction §2.4(a)). Both sides equal 2·dim(U ⊔ f(ker(N, g))) + 2·dim g(N).
- (b) bscore(blank g, U, ρ) = −2·lip·echo(g) − lip·dim U − ρ·ht U, as (U × N).image(id × g_i) = U × g_i(N); Sandwich at ⊥ and at its W gives res tender(blank g) = −2·lip·echo(g), and likewise res tender(blank joint) = −2·lip·echo(joint). By (a), bscore(shear, U, ρ) = −lip·mean_i travel(U, mist_i) − lip·(echo g + echo joint) − ρ·ht U, and res ink = −lip·(echo g + echo joint) − res tender(shear) (res is a ring map, HyperfiniteLengthCategoriesPartII §2.6). Sandwich(tender(shear)) at ρ = 1 + δ gives the upper clause of Aware, and its W at ρ = 1 the lower clause.
- (c) The same computation with Mathlib `Submodule.finrank_sup_add_finrank_inf_eq` and `LinearMap.finrank_range_add_finrank_ker`.

*Needs:* 2.5; GlobalAndLocalRegisters §5.13; Mathlib `Submodule.finrank_sup_add_finrank_inf_eq`, `LinearMap.finrank_range_add_finrank_ker`; and the sections of HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII and VerticalFluxReduction that the Dependencies of this layer list for this section.

**Checks.**

- *A shear in the plane.* Over a field K, A = B = D = K, U = 0, N = K, f = id, g = 0: throw(0 × K) = {(n, 0)} has dimension 1; ker(N, g) = K, travel(0, K) = 1, dim g(N) = 0, dim (f, g)(N) = 1, and the right side is 1 + 0 + 0 + 1 = 2 = 2·1. With g = id instead, throw(0 × K) = {(n, n)}, dimension 1; ker(N, g) = 0, travel(0, 0) = 0, dim g(N) = 1, dim (f, g)(N) = 1: 0 + 0 + 1 + 1 = 2.
- *The factor 2.* At U = A = K, N = K, f = id, g = 0: throw(K × K) = K × 0, dimension 1, and the right side is travel(K, K) + 1 + 0 + 1 = 2. A variant with dim throw(U × N) on the left without the factor 2 would give 1 ≠ 2.
- *The estimate is two-sided.* If every f_i = 0, then mist_i = 0 and Aware(0, v) reads v ≤ (1 + δ)·ht U + lip·dim U for every U and ht W + lip·dim W ≤ v for some W; at U = ⊥ the first gives v ≤ 0 and the second gives v ≥ 0 (ht, dim ≥ 0), so res ink = 0.

Status: T1; (c) written here. Locator: OAI26lib, F/Stamp.lean (meanRoll_const, meanRoll_add, meanRoll_sub, meanRoll_mul, meanRoll_mono, throwMap, dim_pair, dim_throw, blank, joint, test, ink, legal_ink, echo, score_blank, blank_shine, mist, legal_mist, ask_test, split_formula, Aware, aware); proved in the collection's Lean development.

### 2.7 Operations on paints; coatings and canvases; approval of a family of subobjects

(a) *Paints.* For paints d, e of r into registers (InterpolationAtRetainedPlaces §6.21), with yields written yield d: map(d, f) has yield f(yield d); constrain(d, f) has yield ker(yield d, f); prod(d, e) has yield yield d × yield e; join(d, e) has yield yield d ⊔ yield e; inside(d, f, e) has yield {x ∈ yield d : f x ∈ yield e}; meet(d, e) has yield yield d ⊓ yield e; fresh(x), for x fine with keys in the book, has yield zone x; blank has yield ⊥; and pi(d_i), over a G-small I, has yield Π_i yield d_i. All are legal.

(b) *Coatings and canvases.* A coating of U ∈ Sub X (the library's shade) is a paint into the wire of X whose yield is the zone of U; a canvas of X is a pair of coatings of ⊤ and ⊥, and a plain X has one. Legal coatings are built for U × V, Π_i U_i and U^I from those of the factors; for f(U) and f⁻¹(V) from a spelling of f and coatings of U and ⊥_Y (respectively of V and ⊤_X); for the graph of a spelled f from canvases; and canvases for ×, Π and powers, and for X from coatings of a graph out of X and of ⊥_X.

(c) *Approval.* For Ω G-small and a family N : Ω → Sub X, put expense_N(U) = charge U + lip·mean_i travel(U, N_i) (the library's cost). Approved(N, v) means: v ≤ expense_N(U) + δ·charge U for every U ∈ Sub X, and expense_N(W) ≤ v for some W ∈ Sub X. For a legal family of coatings d_i of N_i, approval(d) = res ink(batch of Π_i d_i, eval_i∘out, lock); if X is bare, Approved(N, approval(d)).

Route (T1).
- (a) Zone identities: images compose, kernels of pairs, zones of products of ores (GlobalAndLocalRegisters §5.13(v)), blocks (HyperfiniteLengthCategoriesPartIII §§4.15 and 4.16), with InterpolationAtRetainedPlaces §6.21(a) for pi.
- (b) From (a) and the zones of images and preimages along spellings (VerticalFluxReduction §2.3).
- (c) 2.6(b) with f_i = eval_i∘out and g_i = lock: mist_i = eval_i(Π_j yield d_j) = yield d_i, the zone of N_i. The zone winner W of Aware becomes hull W = (W ⊓ num) ⊔ den (HyperfiniteLengthCategoriesPartIII §3.9(d)): on a bare X, charge(hull W) ≤ ht W, by the weight bounds for ⊓ num and ⊔ den (VerticalFluxReduction §2.6(a), with ht(num) = ht(den) = 0), and travel(hull W, U) ≤ travel(W, zone U), by sorting with num and den (VerticalFluxReduction §2.4(a)). The upper clause of Aware at zone U gives the upper clause of Approved, as charge U = ht(zone U).

*Needs:* 1.1; 2.4; 2.6; GlobalAndLocalRegisters §§3.7, 3.8, 3.9 and 5.13; InterpolationAtRetainedPlaces §6.21; and the sections of HyperfiniteLengthCategoriesPartIII and VerticalFluxReduction that the Dependencies of this layer list for this section.

**Checks.**

- *The blank paint.* blank has yield ⊥, and approval of the constant family of coatings of ⊥ on a bare X has Approved(⊥, v) with v = approval: the lower clause gives v ≥ expense_⊥(W) ≥ 0 for its W, and the upper clause at U = ⊥ gives v ≤ charge(⊥) + 0 = 0, so v = 0, the expense of ⊥ against ⊥.
- *Why hull.* The zone winner W of 2.6(b) need not be the zone of a subobject of X (it need not lie between den and num); on a bare X its hull is, and has no larger charge and no larger travel to every subobject, so the winner of Approved ranges over Sub X as stated.

Status: T1. Locator: OAI26lib, F/Paint.lean (admits, map, constrain, prod, join, requireIn, meet, fresh, nilOre, blank, pi, with their read lemmas); F/Noise.lean (wirePowΩ, noiseBudget, noiseBudget_aware, evalPi, noise, noise_aware); F/Shade.lean (Shade, Canvas, Plain.canvas, move, prod, pi, pow, image, preimage, graph, source); F/Approve.lean (Bare.charge_hull_le, travel_hull_le, cost, Approved, approval, approved); proved in the collection's Lean development.

### 2.8 The prediction of heights by a global predictor

**Theorem (the prediction of heights).** For every input z, every mill m of z and every pool r of z, Prediction(m, r) holds (1.3(b)(P)). No regime is assumed.

Route (T1). Let predict(d) = (bid(batch, id × lock) + bid(batch, id × (out, lock)))/2 − bid(batch, throw(out, lock)) on raw recipes, and p = ★predict. For a register B and a paint d of r into B, ★p(B, d) is the ink of 2.6(b) for the constant families f_i = out and g_i = lock, Ω being G-small for a pool and the batch fine and eligible (InterpolationAtRetainedPlaces §6.21). Then mist_i = out(ker(zone batch, lock)) = yield d for every i, and Aware(yield d, res a) with a = ★p(B, d): at U = yield d the upper clause gives res a ≤ (1 + δ)·ht(yield d); for the lower W, the Lipschitz bound of the gauge (RestrictionSpacesOfStations §5.17(b)) gives ht(yield d) ≤ ht W + lip·travel(W, yield d) ≤ res a. a is G-moderate by 2.6(b).

*Needs:* 1.3; 2.5; 2.6; InterpolationAtRetainedPlaces §6.21; RestrictionSpacesOfStations §5.17.

**Checks.**

- *A paint of height zero.* If ht(yield d) = 0, the theorem gives res a = 0: the predictor is exact on zones of height 0, and the factor 1 + δ matters only on positive heights.
- *The lower bound needs the Lipschitz clause.* The lower clause of Aware gives res a ≥ ht W + lip·travel(W, yield d) for some zone W, which need not be yield d; only the Lipschitz bound ht(yield d) ≤ ht W + lip·travel(W, yield d) of the gauge turns it into res a ≥ ht(yield d). For a height with lip = 0 that is not constant on the zones of a wire, the lower clause would bound res a below only by min_W ht W.

Manuscript (a comparison). OAI26TSF §10.1.2 "Optimizing a score in several variables" (p. 273), its paragraph "Estimating height by optimization" (p. 274), with Definitions 10.2 "Plain subobjects and the global predictor", 10.3 "Ordinary positive primitive noise" and 10.4 "Score on one register" (p. 273). The differences: the manuscript assumes a table bounding boosted scores (with δ = 1/E_15 and L = E_16) and uses one identity test; here the bound comes from richness and the cash clause (δ = res(1/l), lip = res L, no regime) with three tenders, the manuscript's |fX + N| being the image of U × N.

Status: T1, proved in the collection's Lean development. Locator: OAI26lib, F/Predict.lean (white, predict, prediction).

### Examples

The zero weight and the dimension as weights; the shear (n, 0) and the diagonal (n, n) in K × K; the blank paint and its approval 0; paints of height zero, on which the predictor is exact.

### Dependencies

2.4 uses 1.1, HyperfiniteLengthCategoriesPartII §4.12, HyperfiniteLengthCategoriesPartIII §§2.6, 3.9, 3.10, 3.11, 3.12, 4.15 and 4.17, RestrictionSpacesOfStations §5.17 and VerticalFluxReduction §§2.3, 2.4 and 2.6. 2.5 uses HyperfiniteLengthCategoriesPartII §§2.6 and 4.12, HyperfiniteLengthCategoriesPartIII §4.17, HyperfiniteLengthCategoriesPartV §§1.1, 1.3 and 1.4, SimultaneousFeasibilityOfPrices §§1.1, 1.4, 1.5, 1.6 and 1.7, GlobalAndLocalRegisters §§1.3, 2.5, 3.7, 3.9 and 5.13, InterpolationAtRetainedPlaces §§6.20 and 6.21, and Mathlib's convex hull. 2.6 uses 2.5, HyperfiniteLengthCategoriesPartII §§2.6 and 4.12, HyperfiniteLengthCategoriesPartIII §§2.6, 2.7 and 2.8, GlobalAndLocalRegisters §5.13 and VerticalFluxReduction §§2.4 and 2.6. 2.7 uses 1.1, 2.4, 2.6, HyperfiniteLengthCategoriesPartIII §§2.6, 3.9, 4.15, 4.16 and 4.17, GlobalAndLocalRegisters §§3.7, 3.8, 3.9 and 5.13, InterpolationAtRetainedPlaces §6.21 and VerticalFluxReduction §§2.3, 2.4 and 2.6. 2.8 uses 1.3, 2.5, 2.6, InterpolationAtRetainedPlaces §6.21 and RestrictionSpacesOfStations §5.17.

## Layer 3: Scores along moves

From here on z has a regime. This layer packages a valid request as a job, lets it act on berths (objects with keepers and tests of the same shape) by moves, and proves the calculus of scores, the functions on subobjects of berths that are supermodular along every move; prices, leakage and security of a test page become such scores.

### 3.9 Jobs, berths and moves

(a) A *job* p is a request on m, a pool r for which it is valid (1.2(a)), and the injectivity of id_V + id_V. Its keepers and tests are G-small: EjS_18 ≤ G and SlackS_550000000 ≤ EjS_0 ≤ G, by (E1)–(E2).

(b) A *berth* a of p (the library's seat) is an object X, maps keep_i : X → X (i ∈ keepers), objects src_j with surjective maps tube_j : src_j → X^K (j ∈ tests), X and every src_j bare, all legal. base = (V, keep, src, tube) is a berth. For a G-small I, a^I = (X^I, keep_i^I, src_j^I, tubePow_j) is a berth; the library calls base^I the deck.

(c) A *move* f : a → b is a clean map a.X → b.X with f∘keep_i = keep_i∘f for every i and, for every j, a clean g : src_j(a) → src_j(b) with f^K∘tube_j = tube_j∘g. Identities, 0, composites and sums of moves are moves; a good endomorphism of V (1.1(d)) is a move base → base; eval_i : a^I → a and single_i : a → a^I are moves; and for a scale D ≤ G, D-small I and J and F ∈ Mat_D(I, J) (VerticalFluxReduction §1.1(c)), act(F) : a^J → a^I is a move.

Route (T1). (a) Scales are ordered by their values, Slack_550000000 ≤ Slack_0 = Ej_0 ≤ Ej_50 (HyperfiniteLengthCategoriesPartII §5.14(d)–(e)). (b) Powers of bare objects are bare (2.4(a)), and tubePow_j is surjective, tube_j^I and the exchange being so. (c) Clean maps between bare objects are closed under composition, sums and powers (2.4(c)); lifts compose and add; tube compatibility is checked at each k ∈ K (ExtractionOfGaussianFlags §1.1(a), (d)); act(F) is spelled (VerticalFluxReduction §2.3), hence clean between bare objects (2.4(b)), and natural (VerticalFluxReduction §1.1(d)), with lift act(F) on the sources.

*Needs:* 1.1; 1.2; 2.4; ExtractionOfGaussianFlags §1.1; and the sections of HyperfiniteLengthCategoriesPartII and VerticalFluxReduction that the Dependencies of this layer list for this section.

**Checks.**

- *Moves when K is empty.* For K = ∅, X^K is the zero object for every berth, so every tube compatibility f^K∘tube_j = tube_j∘g holds with g = 0, which is clean between the bare sources (2.4(b)); a move is then exactly a clean map commuting with the keepers.
- *The orientation of act.* act(F) : a^J → a^I runs from the power indexed by the columns to the one indexed by the rows of F ∈ Mat_D(I, J) (VerticalFluxReduction §1.1(d)): for I = J = {0, 1} and F = [[0, 1], [0, 0]], act(F)(x₀, x₁) = (x₁, 0), while the transposed reading would give (0, x₀).

Status: definitions; T1. Locator: OAI26lib, F/Seat.lean (Job, Seat, base, Seat.pow, deck, Moves, Moves.good, Moves.id, Moves.zero, Moves.comp); F/Moves.lean (atKey, atKey_pow, compatible_lift, eval, single, actZ, add); proved in the collection's Lean development.

### 3.10 Scores: splicing, retractions, packings and embeddings

A *form* v gives v(a, U) ∈ R_G for every berth a and U ∈ Sub a.X; v is a *score* if it is legal, v(a, ⊥) = 0, and v(a, U) + v(b, V) ≤ v(a, U ⊓ f⁻¹V) + v(b, f(U) ⊔ V) for every move f : a → b, U ∈ Sub a.X and V ∈ Sub b.X.

(a) A score is supermodular on each berth, and v(a, U) ≤ v(a, U ⊓ ker f) + v(b, f(U)) for every move f. Sums, multiples by c ≥ 0, quotients by c ≥ 0 (a quotient by 0 being the zero score) and residue sums of legal families of scores over G-small index types are scores; for every ρ ∈ R_G, ρ·dim is a score, and so is −charge.

(b) If r : a → b and s : b → a are moves with r∘s = id and s(r(U)) ≤ U, then v(a, U) = v(a, U ⊓ ker r) + v(b, r(U)); if r∘s = id, then v(a, s(W)) = v(b, W) for every W ∈ Sub b.X.

(c) v(a^I, U) ≤ Σ_i v(a, fragment_i U) for U ∈ Sub(a^I) (VerticalFluxReduction §2.4(c)).

(d) A *packing* of a legal family of berths (a_i)_(i∈I) into b along f : Π_i a_i.X → b.X is a family in which f∘single_i is a move a_i → b and eval_i = r_i∘f for a move r_i : b → a_i, for every i. Then v(b, f(Π_i U_i)) = Σ_i v(a_i, U_i) for legal U, and f is injective; the constant family a packs into a^I along id, so v(a^I, U^I) = res|I|ₕ·v(a, U); and a packing followed by a move g : b → c with a move r′ : c → b, r′∘g = id, is a packing.

(e) An *embedding* a → b is a pair of moves f : a → b and r : b → a with r∘f = id; then v(b, f(U)) = v(a, U). Embeddings compose; single_i : a → a^I is one; and if |I|ₕ ≤ |J|ₕ, a^I embeds in a^J, by act of the 0/1 matrix of an internal injection I → J and of its transpose.

(f) For G-small I, J, H with |I|ₕ·|J|ₕ ≤ |H|ₕ, the family (base^J)_(i∈I) packs into base^H along copi(act(pick_iᵀ)) for an internal injection I × J → H, where pick_i∘pick_i′ᵀ is the identity for i = i′ and 0 otherwise.

Route (T1).
- (a) The score inequality along id, and along f at V = ⊥, where U ⊓ f⁻¹⊥ = U ⊓ ker f and v(b, ⊥) = 0. Σ is linear and monotone (HyperfiniteLengthCategoriesPartII §4.12(b)). ρ·dim: the splice identity (VerticalFluxReduction §2.4(b)) makes the inequality an equality for every ρ. −charge: 2.4(b) for the clean map f.
- (b) "≤" by (a). For W = U ⊓ ker r: s⁻¹(W) = ⊥ (r∘s = id), s(r(U)) ⊔ W ≤ U, and the splice identity for s with rank–nullity for r (HyperfiniteLengthCategoriesPartIII §3.12(c)) gives equal dimensions, so s(r(U)) ⊔ W = U (HyperfiniteLengthCategoriesPartIII §3.9(c)); the score inequality along s at (r(U), W) gives "≥". The second claim is the first at U = s(W), where s(W) ⊓ ker r = ⊥ and r(s(W)) = W.
- (c) Telescoping along the tails of U for an internal strict total order of I (HyperfiniteLengthCategoriesPartII §4.13(a); VerticalFluxReduction §2.4(c)), with (a) along eval_i.
- (d) The same telescoping with (b) for r_i and s = f∘single_i: single_i(U_i) lies in the i-th tail, and r_i(f(tail)) = U_i.
- (e) (b) with s = f. (f) The entries of pick_i∘pick_i′ᵀ (VerticalFluxReduction §1.1(c)).

*Needs:* 2.4; 3.9; and the sections of HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII and VerticalFluxReduction that the Dependencies of this layer list for this section.

**Checks.**

- *The dimension is a score with equality, of either sign.* For v = ρ·dim the score inequality is ρ times the splice identity, an equality, for ρ > 0, ρ = 0 and ρ < 0 alike; and (b) for v = dim is rank–nullity, dim U = dim(U ⊓ ker r) + dim r(U).
- *A non-score.* v(U) = −(dim U)² is not a score: on a berth whose object contains two distinct lines U, V spanning a plane, with the identity move, supermodularity would ask −1 − 1 ≤ −0 − 4, which fails.
- *Fragments add up.* For v = dim, (c) is an equality: Σ_i dim fragment_i U = dim U (VerticalFluxReduction §2.4, Checks).

Status: T1. Locator: OAI26lib, F/Score.lean (Form, Score, split, supermod, add, mul, div, sum, dim_rate, minus_charge); F/Split.lean (Score.split_eq, Score.inject); F/Packing.lean (Score.fragment_bound, row, Packing, Packing.pow, Score.pack, Score.pi, Score.pow, Packing.injective, Packing.comp); F/Embed.lean (Embed, score, trans, refl, single, by_hcard); F/Slots.lean (slots); proved in the collection's Lean development.

### 3.11 Prices, leakage and security; test pages; rated berths

Let p be a job and a a berth.

(a) *Prices and leaks.* leak_i(U) = spill(keep_i, U), tc_j(U) = tube_j⁻¹(U^K) (the test cut) and price_j(U) = charge(tc_j ⊥) − charge(tc_j U) − rate_j·dim U; on base^I this is the price of 1.1(d). price_j(⊥) = 0, leak_i(⊥) = leak_i(⊤) = 0 ≤ leak_i(U), and price_j and −leak_i are scores.

(b) *Security.* leaks = Σ_i leak_i; deficit = tier_21·charge + 2·lip·tier_20·leaks, which is ≥ 0 and 0 at ⊥ and ⊤; security = deficit/tier_19; U is *safe* if security(U) is EjS_14-moderate. −security is a score; safe subobjects are closed under ⊓ and ⊔; and a safe subobject of base^I is synchronized.

(c) *Test pages.* A test page d is an internal map Page → tests (the library's menu). denom = Σ_i target(d_i), rate(d) = Σ_i rate(d_i), testCost(U) = Σ_i charge(tc_(d_i) U) ≥ 0, the safety score sf = −deficit/denom and the price score pr = Σ_i price_(d_i)/denom = testCost(⊥)/denom − testCost(U)/denom − (rate(d)/denom)·dim U (the library's B and D). Then denom > 0; denom/tier_19 is positive, EjS_5-moderate and not EjS_5-tiny; rate(d)/denom is EjS_14-moderate; sf and pr are scores; sf ≤ 0 and sf(⊤) = 0; and U is safe if and only if sf(U) is EjS_14-moderate.

(d) *Rated berths.* a is *rated* if dim a.X is EjS_14-moderate, price_j(⊤) ≤ (target_j/1000)·dim a.X for every j, and price_j(U) ≤ₐ[EjS_10] price_j(U′) for safe U ≤ U′. base is rated, and base^I is rated if |I|ₕ ≤ EjN_12. For a rated a and a test page: pr(⊤) ≤ dim a.X/1000; pr(U) ≤ₐ[EjS_10] pr(U′) for safe U ≤ U′; 0 ≤ₐ[EjS_10] pr(⊤); testCost(⊥)/denom and max(pr(U), 0) are EjS_14-moderate, and so are pr(U) and testCost(U)/denom for safe U.

Route (T1).
- (a) For a move f with lift g: tc_a(U ⊓ f⁻¹V) = tc_a(U) ⊓ g⁻¹(tc_b V) and, tube_a being surjective, tc_b(f(U) ⊔ V) = g(tc_a U) ⊔ tc_b(V); then 2.4(b) for g and the splice identity. With widen_i(U) = keep_i(U) ⊔ U: leak_i = dim widen_i − dim, f(widen_i U) = widen_i f(U), and widen_i(U ⊓ f⁻¹V) ≤ widen_i U ⊓ f⁻¹(widen_i V).
- (b) security ≥ 0, and 3.10(a). If security(U) ≤ Ej_14^n: charge(U) ≤ Ej_14^n·Ej_19/Ej_21, and each leak_i(U) ≤ Ej_14^n·Ej_19/(2·Ej_14·Ej_20), using lip ≥ Ej_14; both are EjS_17-tiny by (E1) at j = 21 and j = 20, and on base^I they are the charge and the spills of 1.1(d).
- (c) A legal function on the testable Page has extrema (HyperfiniteLengthCategoriesPartII §3.8(e)), so tier_19·f(d_i) ≤ Σ_i f(d_i) ≤ tier_19·f(d_j) for its minimiser i and maximiser j (|Page|ₕ = EjN_19); so denom/tier_19 lies between two targets, and |rate(d)/denom| ≤ Ej_14^n·Ej_5^m for standard n, m; sf = −security·tier_19/denom.
- (d) base: on base^Big, price(⊤) = tier_12·price(⊤) and dim = tier_12·dim V (3.10(d)); monotonicity through the embedding of base into base^Big (3.10(e)) and the monotonicity clause of 1.2(a), embedded safe subobjects being synchronized by (b); base^I likewise. The caps: pr(⊤) ≤ Σ_i (target(d_i)/1000)·dim/denom; for safe U ≤ U′ some page index j has pr(U) − pr(U′) ≤ (tier_19/denom)·(price_(d_j)(U) − price_(d_j)(U′)) ≤ (tier_19/denom)·ε with ε EjS_10-tiny; the rest from the formula for pr, with testCost ≥ 0 and pr(⊥) = 0.

*Needs:* 1.1; 1.2; 2.4; 3.9; 3.10; ExtractionOfGaussianFlags §1.1; and the sections of HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII and VerticalFluxReduction that the Dependencies of this layer list for this section.

**Checks.**

- *Leaks vanish at the ends.* spill(keep_i, ⊥) = D(⊥, ⊥) = 0 and spill(keep_i, ⊤) = D(keep_i(⊤), ⊤) = 0, so deficit(⊥) = tier_21·charge(⊥) and deficit(⊤) = tier_21·charge(⊤), both 0 on a bare X; on K with keep = 0 (the zero map), leak(U) = D(⊥, U) = 0 for every U, while on K² with keep the coordinate swap and U a coordinate axis, leak(U) = D(other axis, U) = 1.
- *The page average.* For a constant test page d_i = j, denom = tier_19·target_j and pr = price_j/target_j: the price score of a constant page is the normalised price of its one test, and denom/tier_19 = target_j, which is EjS_5-moderate and not EjS_5-tiny by validity.
- *The security witness.* With n = 0, security(U) ≤ 1 gives charge(U) ≤ Ej_19/Ej_21, which (E1) makes EjS_20-tiny; the variant deficit = charge + leaks without the tiers would bound charge(U) only by tier_19, which is not tiny at any scale.

Status: T1. Locator: OAI26lib, F/Price.lean (leak, test, price, leak_bot, leak_top, leak_nonneg, price_bot, score_price, widen, leak_eq, score_leak); F/Security.lean (leaks, deficit, security, deficit_nonneg, Safe, Seat.Safe.sync, score_security); F/Bounds.lean (tier, target_size, rate_size, lip_size, discount_size, Page, page_tier); F/Menu.lean (Menu, denom, testCost, rate, B, D, denom_pos, score_B, score_D, B_nonpos, safe_iff, D_formula); F/Rated.lean (Rated, mono_of_embed, base_rated, deck_rated); F/Cap.lean (D_cap, D_mono, D_upper, D_mod, D_floor); proved in the collection's Lean development.

### Examples

The berth base with its powers base^I; the dimension as a score of either sign and −(dim)² as a non-score; constant test pages, whose price score is a normalised price; the coordinate swap on K², with leak 1 at an axis.

### Dependencies

3.9 uses 1.1, 1.2, 2.4, HyperfiniteLengthCategoriesPartII §§2.7, 4.12 and 5.14, ExtractionOfGaussianFlags §1.1 and VerticalFluxReduction §§1.1 and 2.3. 3.10 uses 2.4, 3.9, HyperfiniteLengthCategoriesPartII §§4.12 and 4.13, HyperfiniteLengthCategoriesPartIII §§3.9, 3.12, 3.13, 4.15 and 4.17 and VerticalFluxReduction §§1.1, 2.4 and 2.5. 3.11 uses 1.1, 1.2, 2.4, 3.9, 3.10, HyperfiniteLengthCategoriesPartII §§1.2, 2.6, 3.8, 4.12 and 5.14, HyperfiniteLengthCategoriesPartIII §§3.12 and 3.14, ExtractionOfGaussianFlags §1.1 and VerticalFluxReduction §2.4.

## Layer 4: Peaks at every tilt

This layer defines the tilted potential pot_t of a sector, a supermodular function minus t times the modular sector mass, and its peaks; it proves how peaks at two tilts compare, through the tilted-maximiser statements that this roadmap adds to GraphConnectivityAndFlows; and it proves that for an internal family of tilts the peaks can be chosen jointly, by presenting the tariff of a tray, symmetrising its optimum by comparator sweeps along a signed shift system, and choosing over the browsable subobjects with saturation.

### 4.12 Tilted potentials on sectors and their peaks

Let p be a job, d a test page, a and b berths, and t, s ∈ R_G.

(a) left_t(U) = sf(U) + (1 − t)·dim U, right_t(U) = sf(U) + pr(U) + (−1 − t)·dim U, and pot_t(x) = left_t(x.lo) + right_t(x.hi) for sectors x of a.X. left_t and right_t are scores; pot_t(⊥) = 0; pot_t = pot_s − (t − s)·mass; pot_0(x) = sf(x.lo) + sf(x.hi) + pr(x.hi) − (dim x.hi − dim x.lo) ≤ pr(x.hi), and pot_0(⊤) = pr(⊤); pot_t(x) + pot_t(y) ≤ pot_t(x ⊓ y) + pot_t(x ⊔ y); pot_t(a^I, x) ≤ Σ_i pot_t(a, fragment_i x); pot_t(a^I, x^I) = res|I|ₕ·pot_t(a, x); pot_t is additive along packings (3.10(d)); and along a move f : a → b, pot_t(a, x) + pot_t(b, y) ≤ pot_t(a, x ⊓ f⁻¹y) + pot_t(b, f(x) ⊔ y).

(b) x is a *peak at t on a* if pot_t(y) ≤ₐ[EjS_10] pot_t(x) for every sector y of a.X. A sector y with pot_t(x) ≤ₐ[EjS_10] pot_t(y) for a peak x is a peak; peaks have 0 ≤ₐ[EjS_10] pot_t; and if I is EjS_10-small, x^I is a peak on a^I.

(c) *The two-tilt splice.* For a move f : a → b and sectors x of a.X and y of b.X: pot_t(x) + pot_s(y) + (t − s)·tl(f(x), y) ≤ pot_t(x ⊓ f⁻¹y) + pot_s(f(x) ⊔ y); and the same on one berth with f = id.

(d) *Peaks across tilts.* Let x be a peak at t on a and y a peak at s. If s ≤ t and b = a, then x ⊔ y is a peak at s. If s < t and t − s is not EjS_10-tiny, then tl(x, y) (for b = a) and tl(f(x), y) (for y on b and a move f : a → b) are EjS_10-tiny.

(e) *Peaks on rated berths.* Let a be rated. If t ≥ 0 and min(pot_t(x), 0) is EjS_14-moderate, x.lo and x.hi are safe. ⊤ is a peak at 0. A peak x at t has t·mass(x) ≤ₐ[EjS_10] dim a.X/1000, and left_t(w.lo) ≤ₐ[EjS_10] left_t(x.lo) for every sector w ≤ x.

Route (T1).
- (a) 3.10 and 3.11, sector operations being componentwise (VerticalFluxReduction §2.5(a)); pot_0(x) ≤ pr(x.hi) as sf ≤ 0 and dim x.lo ≤ dim x.hi.
- (b) A sum of two EjS_10-tiny errors is tiny; for powers, pot(a^I, y) ≤ Σ_i pot(a, fragment_i y), and a residue sum of EjS_10-tiny errors over an EjS_10-small type is EjS_10-tiny (HyperfiniteLengthCategoriesPartII §4.13(b)).
- (c) pot_s(u) = pot_t(u) + (t − s)·mass(u) and tl(u, y) = mass(u ⊔ y) − mass(y) (VerticalFluxReduction §2.5(a)): the inequality is the splice of (a) at tilt t. On one berth it is clause (i) of GraphConnectivityAndFlows §4.5 for the lattice of sectors, K = R_G, w = pot_0, which is supermodular by (a), and μ = mass, which is modular and monotone.
- (d) For b = a: a peak at t is a J-maximiser of pot_t for the convex subgroup J of the elements of R_G of EjS_10-tiny value (val is an ordered ring inclusion, HyperfiniteLengthCategoriesPartII §2.6, so x ≤ₐ[EjS_10] y if and only if x ≤ y + j for some j ∈ J), and clause (ii′) of GraphConnectivityAndFlows §4.5 gives that x ⊔ y is a J-maximiser of pot_s and that (t − s)·tl(x, y) ∈ J; as t − s ≥ Ej_10^(−n) for some standard n and tl ≥ 0, tl(x, y) is EjS_10-tiny. For a move f: (c) with pot_t(x ⊓ f⁻¹y) ≤ₐ pot_t(x) and pot_s(f(x) ⊔ y) ≤ₐ pot_s(y) gives (t − s)·tl(f(x), y) ≤ₐ[EjS_10] 0.
- (e) sf(x.lo) + sf(x.hi) = pot_t(x) + t·mass(x) − pr(x.hi) + (dim x.hi − dim x.lo) ≥ min(pot_t(x), 0) − max(pr(x.hi), 0), and sf ≤ 0; then 3.11(c)–(d). Peak at 0: if pot_0(x) ≥ 0, x is safe and pot_0(x) ≤ pr(x.hi) ≤ₐ pr(⊤) = pot_0(⊤); otherwise pot_0(x) < 0 ≤ₐ pr(⊤). Mass: t·mass(x) = pot_0(x) − pot_t(x) ≤ₐ pr(⊤) − 0 ≤ dim a.X/1000. Left: compare x with the sector (w.lo, x.hi).

*Needs:* 3.10; 3.11; GraphConnectivityAndFlows §4.5; and the sections of HyperfiniteLengthCategoriesPartII and VerticalFluxReduction that the Dependencies of this layer list for this section.

**Checks.**

- *The sign of the tilt.* pot_t = pot_s − (t − s)·mass, so a larger tilt penalises mass: pot_t(⊥) = 0 for every t, and pot_t(⊤) = pr(⊤) − 2t·dim a.X decreases in t. In the lattice model of (c), a three-element chain x₀ < x₁ < x₂ with μ = 0, 1, 2 and w = 0, 3/2, 2, the exact maximisers of w − t·μ are x₂ at t = 0 (values 0, 3/2, 2), x₁ at t = 1 (values 0, 1/2, 0) and x₀ at t = 2 (values 0, −1/2, −2): they decrease as t grows, as (d) and the order clause of GraphConnectivityAndFlows §4.5 say; the reversed convention w + t·μ would make them increase.
- *The two-tilt splice is attained on comparable sectors.* For x ≤ y on one berth, x ⊓ y = x and x ⊔ y = y, tl(x, y) = mass(y) − mass(y) = 0, and (c) is the equality pot_t(x) + pot_s(y) = pot_t(x) + pot_s(y).
- *⊤ is a peak at 0 and not at 1/10.* By (e), ⊤ is a peak at t = 0; at t = 1/10 the mass clause of (e) would ask (1/10)·mass(⊤) = (1/5)·dim a.X ≤ₐ[EjS_10] dim a.X/1000, which fails whenever dim a.X is not EjS_10-tiny. So the peaks move down as the tilt grows, and a definition of peaks without the tilt term would keep ⊤ at every tilt.

Status: T1. Locator: OAI26lib, F/Potential.lean (left, right, pot, score_left, score_right, left_bot, right_bot, left_top, right_eq, pot_change, pot_zero, pot_zero_le, pot_zero_top, pot_supermod, pot_fragment, pot_pow, pot_pack, pot_splice, Peak, transfer, nonneg, pow); F/Peak.lean (cross, cross_lattice, adjust, crossLeak, drop, safe_of_pot, peak_zero, mass_tilt, left_mono); proved in the collection's Lean development, which replays the lattice argument in place of the addition.

### 4.13 Molds, folds and presentations; the tray and its tariff

Let p be a job, r its pool, α a type and T an internal type.

(a) *Molds and folds.* A mold over α is an object X with a map cut : α → Sub X; products and powers of molds are taken cutwise. a *folds into* b if some surjective spelled f : a.X → b.X has f⁻¹(b.cut x) = a.cut x for every x. Folding is reflexive, transitive and compatible with ×, and holds between the two associations of a triple product, from a^(I⊔J) to a^I × a^J, from a^(I×J) to (a^J)^I, and from a^I to a^J if |I|ₕ = |J|ₕ.

(b) *Presentations.* a *presents* s : T → α → R_G (the library's offer) if some legal families N_t ∈ Sub(a.X), coatings of the N_t and c_t ∈ R_G have travel(a.cut x, N_t) = s_t(x) + c_t for all t and x. Presentations add over products, pull back along folds given a canvas, and a coated N with travel(cut x, N) = s(x) + c presents the constant family.

(c) *Graph travel.* For f : X → Y, U ∈ Sub X and V ∈ Sub Y: travel(U × V, graph f) = dim U + dim V − 2·dim(U ⊓ f⁻¹V) + dim X; this equals travel(U, f⁻¹V) + dim Y if f is surjective; and travel(U × U, graph g) = 2·spill(g, U) + dim X for g : X → X. travel and spill add over hyperfinite products and blocks.

(d) *Single quotes and boards.* Single(a, N, v) (the library's Solo) means: v ≤ charge(cut x) + lip·travel(cut x, N) + δ·charge(cut x) for every x, and charge(cut x) + lip·travel(cut x, N) ≤ v for some x. Board(r, a) means: for every internal T and legal family of coated N_t there is a legal family v_t with Single(a, N_t, v_t) for every t.

(e) *The tray.* For a test page d: Bin = Π_(i∈Page) src_(d_i), and bincut(W′) = Π_i tc_(d_i)(W′) (so charge(bincut W′) = testCost(W′)). Tray triples are triples (U, V′, W) ∈ Sub V × Sub V × Sub Bin; tray_I is the mold with object V^I × (V^I × Bin) and cut (U^I, V′^I, W); and

    tariff(ρ, σ, ω)(U, V′, W) = 2·tier_20·(leaks U + leaks V′) + ρ·travel(U, V′) + σ·dim U + ω·dim V′ + travel(W, bincut V′).

(Tariff) If |I|ₕ = EjN_21, T is testable and τ : T → R_G is legal with 0 ≤ τ_t ≤ 1, there are ρ and legal σ_t, ω_t with lip·ρ/denom =ₐ[EjS_14] 1, lip·σ_t/denom =ₐ[EjS_14] τ_t and lip·ω_t/denom =ₐ[EjS_14] τ_t + rate(d)/denom, such that tray_I presents t ↦ tariff(ρ, σ_t, ω_t).

(f) *In vector spaces.* For finite-dimensional vector spaces X, Y over a field, subspaces U ≤ X and V ≤ Y and linear maps f : X → Y and g : X → X, with travel(A, B) = dim A + dim B − 2·dim(A ⊓ B), spill(g, U) = dim(g(U) ⊔ U) − dim U and graph f = Mathlib `LinearMap.graph`, the three identities of (c) hold.

Route (T1).
- (a) Spellings compose and pair (VerticalFluxReduction §2.3); the isomorphisms of powers (ExtractionOfGaussianFlags §1.1(c)–(d)); internal bijections.
- (b) travel adds on products (VerticalFluxReduction §2.4(a)); travel(f⁻¹A, f⁻¹B) = travel(A, B) for surjective f (VerticalFluxReduction §2.4(a)); coatings of products and preimages (2.7(b)).
- (c) (id, f) is injective and maps U ⊓ f⁻¹V onto (U × V) ⊓ graph f, and dim graph f = dim X; for surjective f, dim f⁻¹V = dim V + dim X − dim Y; for the spill, the splice identity for g at (U, U) (VerticalFluxReduction §2.4(b)) gives dim(U ⊓ g⁻¹U) = 2·dim U − dim(g(U) ⊔ U).
- (e) Presentations on blocks of the tray: the graph of id on V^E, with E = [⌊val(denom/lip)⌋₊] and ⌊·⌋₊ the transferred natural floor (HyperfiniteLengthCategories §3.7(c)), presents res|E|ₕ·travel(U, V′); the graphs of the keepers on two copies of Links = Repeat × keepers present 2·tier_20·leaks; the graph of the block of tubes on (V^K)^Page × Bin presents travel(W, bincut V′); on R further slots, coatings of ⊥ on an internal set q_t and of ⊤ elsewhere present (Σ_(i∈R) ±1)·dim U, and for legal x_t with |x_t| < res|R|ₕ some q_t has |Σ ±1 − x_t| ≤ 2 (take ⌊(x + n)/2⌋ elements of an n-set, |x| ≤ n, and transfer). Sizes: |Page × K|ₕ and |Links|ₕ are EjS_20-moderate; for n EjS_20-moderate, R = [EjN_21 − n] has res|R|ₕ ≥ tier_21/2 (E1); x_t = v_t·denom/lip with v_t EjS_14-moderate has |x_t| ≤ Ej_14^k·Ej_19·Ej_5^k < tier_21/2; |lip·σ_t/denom − v_t| ≤ 2·lip/denom, and |lip·res|E|ₕ/denom − 1| ≤ lip/denom ≤ Ej_16^k·Ej_5^k/Ej_19, EjS_14-tiny (E1, E2). The U-block [EjN_21] is renamed R ⊔ (Links ⊔ Links) ⊔ E with v_t = τ_t, the V′-block E ⊔ (R′ ⊔ (Links ⊔ Links)) ⊔ (Page × K) with v_t = τ_t + rate(d)/denom (3.11(c)); fold and add.
- (f) The computation of (c) with Mathlib `Submodule.finrank_sup_add_finrank_inf_eq` and `LinearMap.finrank_range_add_finrank_ker`.

*Needs:* 1.2; 2.4; 2.7; 3.9; 3.11; ExtractionOfGaussianFlags §1.1; Mathlib `LinearMap.graph`, `Submodule.finrank_sup_add_finrank_inf_eq`, `LinearMap.finrank_range_add_finrank_ker`; and the sections of HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII and VerticalFluxReduction that the Dependencies of this layer list for this section.

**Checks.**

- *Graph travel on a line.* For X = Y = K and f = id: at U = V = K, travel(K × K, diagonal) = 2 + 1 − 2·1 = 1 and the formula gives 1 + 1 − 2·1 + 1 = 1; at U = 0, V = K, travel(0 × K, diagonal) = 1 + 1 − 0 = 2 and the formula gives 0 + 1 − 0 + 1 = 2.
- *The spill form.* For g the coordinate swap of K² and U the first axis, spill(g, U) = D(second axis, first axis) = 1, (U × U) ⊓ graph g = 0, and travel(U × U, graph g) = 2 + 2 − 0 = 4 = 2·1 + 2. For g = 0 on K and U = K, travel(K × K, K × 0) = 2 + 1 − 2·1 = 1 = 2·0 + 1.
- *Surjectivity in the second identity.* For f = 0 : K → K, U = 0 and V = 0, f⁻¹V = K and travel(0 × 0, graph 0) = 0 + 1 − 0 = 1, while travel(0, K) + dim Y = 1 + 1 = 2: the second identity needs f surjective.

Status: T1; (f) written here. Locator: OAI26lib, F/Fold.lean (Mold, prod, pow, Folds, refl, trans, assoc, unassoc, split, block, rename); F/Offer.lean (Offer, prod, via, const, travel_graph, travel_graph_epi, travel_graph_guard, travel_pi, travel_pow, spill_block, Shade.block); F/Offers.lean (canvas, MoldV, edge_offer, Repeat, Links, guard_offer, Bin, probe, charge_probe, bareBin, has_canvas, moldBin, tube_offer); F/Fill.lean (signs, unary_offer); F/Board.lean (costOne, Solo, Board); F/Layout.lean (cell_budget, eyes_budget, remainder, edge_count, Trial, tray, tariff, canvas_tray, layout); proved in the collection's Lean development.

### 4.14 Comparator sweeps; a fixed subobject no costlier than the mean

Let X be an object; in (b)–(d), Ω is G-small (as it is for every pool, InterpolationAtRetainedPlaces §6.21).

(a) *Sweeps.* A sweep on X consists of: a depth q ∈ ℕˢ, G-moderate, with q ≼ A; spelled injective maps s_g : X → X (g ∈ Ω); for k < q, internal low_k ⊆ Ω and involutions mate_k exchanging low_k and its complement; and braid(g, k, a) ∈ Ω with s(braid(g, 0, a)) = s_g∘s_a, braid(g, q, a) = a, braid(g, k + 1, a) ∈ {braid(g, k, a), mate_k braid(g, k, a)}, braid(g, k, mate_k a) = mate_k braid(g, k, a) and low_k(braid(g, k + 1, a)) ⇔ low_k(a) for k < q; all legal. The comparator step cs_k (the library's tick) sends y : Ω → Sub X to a ↦ y(a) ⊓ y(mate_k a) if low_k(a), and to y(a) ⊔ y(mate_k a) otherwise.

(b) expense1_N(U) = charge U + lip·travel(U, N) is submodular in U. For bare X: expense_(s⁻¹N)(U) = mean_a expense1_N(s_a U), with expense as in 2.7(c) for the family a ↦ s_a⁻¹(N).

(c) (Orbit) If X is bare, then for all U, N ∈ Sub X some V with s_g(V) = V for every g has expense1_N(V) ≤ expense_(s⁻¹N)(U).

(d) If X is bare with a canvas, every cut of a mold a on X is fixed by every s_g, and every subobject fixed by every s_g is a cut of a, then Board(r, a).

Route (T1).
- (b) charge is submodular (2.4(a)), and travel(U ⊓ V, N) + travel(U ⊔ V, N) ≤ travel(U, N) + travel(V, N) by sorting (VerticalFluxReduction §2.4(a)); s_a is injective with equal dimensions, hence bijective, so travel(U, s_a⁻¹N) = travel(s_a U, N), and charge(s_a U) = charge U (2.4(b), s_a being spelled between bare objects).
- (c) Depth completeness at q (GlobalAndLocalRegisters §§4.11 and 5.13(ii)) for the program of comparator steps gives legal y_k with y_0(a) = s_a(U) and y_(k+1) = cs_k(y_k). If v_(k+1)(a) + v_(k+1)(mate_k a) ≤ v_k(a) + v_k(mate_k a) for low_k(a), then mean v_q ≤ mean v_0 (pairs; HyperfiniteLengthCategoriesPartII §§4.12(c) and 4.13(e)). For v_k(a) = expense1_N(y_k(a)), (b) gives the step, so some a has expense1_N(y_q(a)) ≤ expense_(s⁻¹N)(U). For v_k(a) = travel(s_g(y_k a), y_k(braid(g, k, a))): v_0 = 0; s_g(A ⊓ B) = s_g A ⊓ s_g B, the laws of braid and sorting give the step, so v_q = 0 and s_g(y_q a) = y_q a.
- (d) Pulled-back coatings (2.7(b)) and approval (2.7(c)): at a fixed cut expense_(s⁻¹N) = expense1_N, and the winner W of Approved is replaced by the V of (c).

*Needs:* 2.4; 2.7; 4.13; GlobalAndLocalRegisters §§4.11 and 5.13; InterpolationAtRetainedPlaces §6.21; and the sections of HyperfiniteLengthCategoriesPartII and VerticalFluxReduction that the Dependencies of this layer list for this section.

Relation (a comparison, not an input). A comparator step is a comparator stage of ComparisonSortingAndSelection §4.1 on the wires Ω, with ⊓ and ⊔ for min and max. (c) is the counterpart, for an internal family, of clause (iv) of GraphConnectivityAndFlows §4.5: every U is matched by a fixed V with expense1_N(V) ≤ expense_(s⁻¹N)(U), where expense_(s⁻¹N)(V) = expense1_N(V) by (b); no minimum is assumed attained, and no invariance of expense_(s⁻¹N) is used.

**Checks.**

- *One comparator.* For Ω = {0, 1}, q = 1, low_0 = {0} and mate_0 the swap, cs_0 sends (y(0), y(1)) to (y(0) ⊓ y(1), y(0) ⊔ y(1)); for two distinct lines ℓ₁, ℓ₂ of a plane it gives (0, ℓ₁ ⊔ ℓ₂), and the step inequality is expense1_N(0) + expense1_N(ℓ₁ ⊔ ℓ₂) ≤ expense1_N(ℓ₁) + expense1_N(ℓ₂), the submodularity of (b).
- *Travel to a fixed subobject is submodular, not modular.* travel(·, N) is submodular by sorting: for N = 0 it is dim, which is modular, while for N a line ℓ₃ distinct from ℓ₁, ℓ₂ in a plane, travel(0, ℓ₃) + travel(ℓ₁ ⊔ ℓ₂, ℓ₃) = 1 + 1 < travel(ℓ₁, ℓ₃) + travel(ℓ₂, ℓ₃) = 2 + 2.

Status: T1. Locator: OAI26lib, F/Sweep.lean (Sweep, submod, tick, schematic, image_tick, braid_tick, saving, mean_strict, mean_select, Fixed, pull, cost_pull, orbit, board); proved in the collection's Lean development.

### 4.15 Signed shift systems; subobjects fixed by every swing are products

(a) *Signed shift systems.* A signed shift system on types Ω (rolls) and I (slots) of depth q ∈ ℕ (the library's rotor) consists of predicates mute(b, a, i) (b ∈ {0, 1}), surjective maps src_a : I → I, and low_k, mate_k and braid with the laws of 4.14(a) except the one on s, and: src_(braid(g, 0, a)) = src_a∘src_g; mute(b, braid(g, 0, a), i) fails if and only if (mute(b, g, i) ⇔ mute(b, a, src_g i)); for each b some a has src_a = id and, for all c and i, mute(c, a, i) ⇔ c = b; for all i, j some a has src_a(i) = j; and for b and i ≠ j some a has src_a = id, mute(b, a, i) and not mute(b, a, j). Signed shift systems pull back along bijections of Ω.

(b) *The system on 𝔽₂^q.* If 2 + 2n ≤ q, then Ω = 𝔽₂^q carries a signed shift system with I = 𝔽₂^n: a roll a has intercept bits a_0, a_1, slope σ(a) = (a_(2+i))_(i<n) and shift π(a) = (a_(2+n+i))_(i<n); mute(b, a, i) holds if and only if a_b + σ(a)·i = 1; src_a(i) = i + π(a); low_k(a) holds if and only if a_k = 0; mate_k adds e_k; and braid(g, k, a) adds to the bits of a of index ≥ k the vector g + (σ(a)·π(g))·(e_0 + e_1).

(c) *Rows and swings.* Let w be an internal signed shift system (★ of one) on G-small Ω and I, of depth q ∈ ℕˢ, and V, Z objects. row_b(a) : V^I → V^I has i-th coordinate −x_(src_a i) if mute(b, a, i) and x_(src_a i) otherwise; swing(a) = row_0(a) × (row_1(a) × id_Z). Rows and swings are spelled and injective, swing(braid(g, 0, a)) = swing(g)∘swing(a), and U^I × (S^I × R) is fixed by every swing. If id_V + id_V is injective and I is nonempty, every T ∈ Sub(V^I × (V^I × Z)) fixed by every swing is U^I × (S^I × R) for some U, S and R. If q is G-moderate and q ≼ A, the swings form a sweep with the low, mate and braid of w.

Route (T1).
- (b) Over 𝔽₂: braid(g, 0, a) has slope σ(a) + σ(g), shift π(a) + π(g) and intercept a_b + g_b + σ(a)·π(g), so a_b + σ(a)·i evaluated at braid(g, 0, a) is g's value at i plus a's value at i + π(g); the added vector differs from g only at bits 0 and 1, through a's slope, which mate_k changes only for k ≥ 2, when bits 0 and 1 are not updated (the law on mate); intercepts, slopes and shifts can be chosen freely, which gives the three existence laws (for i ≠ j a slope with σ·(i − j) = 1 exists). The bits of index ≥ q are absent, so braid(g, q, a) = a; braid(g, k + 1, a) and braid(g, k, a) differ at most in bit k.
- (c) Fixed product: the image of U^I × (S^I × R) under a swing lies in it and has equal dimension (HyperfiniteLengthCategoriesPartIII §§3.12–3.13). Unfolding: if W is stable under −id × id and id + id is injective, W = fst(W) × snd(W), since x + x ∈ W gives x ∈ W; a cut W of V^I stable under row_b(a) with src_a = id is stable under the projection onto the muted slots of a, x ↦ (x − row x)/2; telescoping the leak along these projections (HyperfiniteLengthCategoriesPartII §4.13(c), with the law the library calls separate) gives single_i(eval_i W) ≤ W; transit gives W = U^I; isolate twice. The sweep laws are those of w transferred (HyperfiniteLengthCategories §2.5), rows being spelled (VerticalFluxReduction §2.3).

*Needs:* 4.14; Mathlib `ZMod`; and the sections of HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII and VerticalFluxReduction that the Dependencies of this layer list for this section.

**Checks.**

- *Depth 2, one slot.* For q = 2 and n = 0, I = 𝔽₂^0 is one point, slopes and shifts are empty, src_a = id and mute(b, a, ∗) holds exactly when a_b = 1; braid(g, 0, a) = a + g, and mute(b, a + g, ∗) holds exactly when exactly one of g_b, a_b is 1, as the law asks. The swings are the four sign patterns (±id) × ((±id) × id_Z).
- *The correction term.* For q = 4 and n = 1, take a = (0, 0, 1, 0) (slope 1, shift 0) and g = (0, 0, 0, 1) (slope 0, shift 1). Then braid(g, 0, a) = a + g + (1·1)(e_0 + e_1) = (1, 1, 1, 1), and mute(0, ·, i) holds there exactly when 1 + i = 1, that is i = 0; the law asks it exactly when exactly one of mute(0, g, i) (never, as g_0 + 0·i = 0) and mute(0, a, i + 1) (when i + 1 = 1, that is i = 0) holds: i = 0, which agrees. Without the term (σ(a)·π(g))(e_0 + e_1), braid(g, 0, a) = (0, 0, 1, 1) and mute(0, ·, i) would hold at i = 1 instead.
- *Doubling is needed.* If 2·x = 0 for every x of V ≠ 0 (an 𝔽₂-object), then −id = id, every row is a permutation and, for I one point, every swing is the identity; the diagonal {(x, (x, 0))} is fixed by every swing and is not of the form U^I × (S^I × R). With id + id injective, (−id) × (id × id) moves (x, (x, 0)) to (−x, (x, 0)), outside the diagonal for x ≠ 0.

Status: T1; (b) is computation over 𝔽₂. Locator: OAI26lib, F/Rotor.lean (Rotor, Rotor.pull, Bus, BitRotor.low, mate, intercept, slope, shift, encode, dot, delta, braid, flip, flip_start, flips and the instance it builds); F/Wheel.lean (Wheel, row, rowSpell, eval_row, inj_row, start_row, swing, swingSpell, inj_swing, start_swing, row_woven, fixed_swing, Wheel.sweep); F/Fixed.lean (OddStock, half, halve, mask, keeps, isolate, peel, unfold_swing); proved in the collection's Lean development.

### 4.16 Saturation for continuum families on tiny types; choice on browsable types

(a) *The tiny horizon.* tinyHorizon = ★rootCount(idx) (HyperfiniteLengthCategories §1.3(c)). If ★(n^(idx+1) ≤ horizonN), then n ≤ tinyHorizon; tinyHorizon ≤ horizonN; an internally finite I with |I|ₕ ≤ tinyHorizon is testable; and n ≤ Cloud_2 implies n ≤ tinyHorizon. The shelf grid [horizonN] × [horizonN] carries internal maps f_k to internal letters, indexed by k : ℕ → ℕ, every internal letter being a value of some f_k.

(b) (Saturation) Let I be internally finite with |I|ₕ ≤ tinyHorizon and P_k internal predicates on I indexed by all maps k : ℕ → ℕ. If every finite set of the P_k has a common point, all P_k have one. (Selection) If moreover J internally injects into the internal letters (every internally finite J does) and p : I × J → Prop is legal with ∀i ∃j p(i, j), some internal f has p(i, f i) for all i. (Listing) If a nonempty type α injects into the letters, an internal list of length at most capacity (SimultaneousNearMinimizers §4.17) contains ★x for every x ∈ α.

(c) *Browsable types.* α with a law is browsable if a sequence of legal maps f_n : ℕˢ → α has every legal x as a value of f_n for all n ≥ some N. Images under legal maps that reach every legal point, and products, of browsable types are browsable; Sub X, the sectors of X, and I → Sub X for testable I are browsable.

(d) (Choice) Let α be browsable, I internally finite with |I|ₕ ≤ tinyHorizon, loss : I × α → R_G legal and ε > 0, and let every i have a legal x with loss(i, x) ≤ 0. Then some legal f : I → α has loss(i, f(i)) ≤ ε for every i.

Route.
- (a) T1: the defining property of rootCount, transferred (HyperfiniteLengthCategories §§1.3(c) and 2.5); tinyHorizon^(idx+1) ≤ horizonN gives testability (HyperfiniteLengthCategories §3.8); n ≤ Cloud_2 gives n^(idx+1) ≤ exp((idx + 1)·Slack_2) ≤ Cloud_1 ≤ horizonN (HyperfiniteLengthCategoriesPartII §5.14(d)); the grid's maps from the shelf queue of SimultaneousNearMinimizers §4.17.
- (b) T2: an internal enumeration moves the P_k into [tinyHorizon]; each is represented at a stage (HyperfiniteLengthCategories §§1.3 and 2.4); a coordinate fresh after all their coordinates (HyperfiniteLengthCategories §1.2) lists finitely many of them at each world, and a chosen common point below rootCount(idx) there gives a common point by Łoś (HyperfiniteLengthCategories §§1.1 and 2.5). Selection: partial choices per chart of the grid, patched, and saturation. Listing: decode a scroll to the element of α whose letter is its first letter (a fixed element otherwise); the list is the germ, at the plane stage after the first, of the decoded flattened tape; it has at most budget, hence capacity, entries, and capture for the constant map to the one-letter scroll of x puts x on it (HyperfiniteLengthCategories §1.1(c); SimultaneousNearMinimizers §4.17(d)).
- (c) T1: Cantor pairing; the mill's enumeration (GlobalAndLocalRegisters §5.13(iii)) clamped by hull, with a retract of I onto a probe (HyperfiniteLengthCategories §3.8(d)).
- (d) T1: (c) gives continuum many legal charts c_k : grid → α covering every legal point; per chart, legal minimisers of j ↦ loss(i, c_k j) (HyperfiniteLengthCategoriesPartII §3.8(f)), an internal approximation g and P_k = {i : ε/2 < g(i)}; patching over finite sets of charts; if no f works, every finite set of the P_k meets, and (b) gives an i in all P_k, against x = c_k j with loss(i, x) ≤ 0.

*Needs:* GlobalAndLocalRegisters §5.13; SimultaneousNearMinimizers §4.17; and the sections of HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII and HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

Relation (a comparison, not an input). NonstandardExtensionsAndTransfer §4.8 at κ = 𝔠 gives (b) along a countably incomplete 𝔠⁺-good ultrafilter; (b) is the collection's own statement, proved in its universe; HyperfiniteLengthCategories §4.13 is the countable case.

**Checks.**

- *Small counts.* rootCount(0) = 3 and rootCount(1) = 1 (HyperfiniteLengthCategories §1.3, Checks): the exponent n + 1 makes rootCount non-monotone in n, so tinyHorizon is the transfer of rootCount at idx and not a limit of its standard values; and at n = 1, ★(1^(idx+1) ≤ horizonN) holds, so 1 ≤ tinyHorizon by (a).

Status: (b) T2; (a), (c), (d) T1. Locator: OAI26lib, RC/NSA/StrongSat.lean (tinyHorizon, le_tinyHorizon, tinyHorizon_le, repr_root, sat_nat, strong_sat, testable_of_tiny, ShelfGrid, shelf_cover, partial_choose, LetterSized, letterSized_of_finite, squeeze, standard_book); F/Tiny.lean (tiny_of_cloud); F/Atlas.lean (Browsable, via, prod, chart, choose, browseSub, browseSub_all, cuts, cut, sector); proved in the collection's Lean development.

### 4.17 Free energy of pairs and tendered invoices; peaks at every tilt chosen jointly

Let p be a job, d a test page, a a berth and τ ∈ R_G.

(a) *Free energy.* free_τ(U, V) = sf(U) + sf(V) + pr(V) − travel(U, V) − τ·(dim U + dim V), and sorted(U, V) = (U ⊓ V, U ⊔ V). Then free_τ(x.lo, x.hi) = pot_τ(x) for sectors x, and free_τ(U, V) ≤ pot_τ(sorted(U, V)) + pr(V) − pr(U ⊔ V). Let a be rated and τ ≥ 0: 0 ≤ₐ[EjS_10] free_τ(U, V) implies that U and V are safe; and if pot_τ(x) ≤ₐ[EjS_10] free_τ(U, V) for every sector x with safe ends, then sorted(U, V) is a peak at τ.

(b) *Invoices.* invoice(ρ, σ, ω)(U, V) = heat(U, V) + lip·spend(U, V), where heat = tier_21·(charge U + charge V) + testCost(V) and spend = 2·tier_20·(leaks U + leaks V) + ρ·travel(U, V) + σ·dim U + ω·dim V. Numbers(τ, ρ, σ, ω) means lip·ρ/denom =ₐ[EjS_14] 1, lip·σ/denom =ₐ[EjS_14] τ and lip·ω/denom =ₐ[EjS_14] τ + rate(d)/denom. Tendered(v) (the library's Quoted) means: invoice(U, V) ≤ v for some U, V, and v ≤ invoice(U, V) + δ·heat(U, V) for all U, V. Then

    invoice/denom = testCost(⊥)/denom − free_τ + (lip·ρ/denom − 1)·travel + (lip·σ/denom − τ)·dim U + (lip·ω/denom − τ − rate(d)/denom)·dim V;

for rated a and Numbers, invoice/denom =ₐ[EjS_10] testCost(⊥)/denom − free_τ; and heat/denom is EjS_14-moderate at safe U, V. (Peak) If moreover τ ≥ 0, Tendered(v) and invoice(U, V) − v ≤ 1, then sorted(U, V) is a peak at τ.

(c) **Theorem (the quiver: peaks at every tilt chosen jointly).** For T internally finite with |T|ₕ ≤ tinyHorizon and a legal τ : T → R_G with 0 ≤ τ_t ≤ 1, some legal family x_t of sectors of V has x_t a peak at τ_t on base for every t.

Route (T1).
- (a) The definitions; for U ≤ V, travel(U, V) = dim V − dim U gives free_τ = left_τ(U) + right_τ(V); in general, dim U + dim V = dim(U ⊓ V) + dim(U ⊔ V), and the difference pot_τ(sorted) + pr(V) − pr(U ⊔ V) − free_τ(U, V) is sf(U ⊓ V) + sf(U ⊔ V) − sf(U) − sf(V) ≥ 0 (3.10(a)). sf ≤ 0 and 3.11(d) give the safety; pot_τ(x) ≤ₐ free ≤ₐ pot_τ(sorted), pr being monotone up to errors on safe V ≤ U ⊔ V, and 4.12(e) where pot_τ ≥ 0.
- (b) Expansion: deficit = tier_21·charge + 2·lip·tier_20·leaks gives invoice = deficit(U) + deficit(V) + testCost(V) + lip·(ρ·travel + σ·dim U + ω·dim V), and testCost(V)/denom = testCost(⊥)/denom − pr(V) − (rate(d)/denom)·dim V (3.11(c)). Under Numbers the three coefficients are EjS_14-tiny, and travel, dim U, dim V ≤ 2·dim a.X are EjS_14-moderate, so the error terms are EjS_10-tiny; tier_21·charge ≤ deficit and 3.11(c)–(d) bound heat. Peak: pot_τ(x) − free_τ(U, V) ≤ₐ[EjS_10] (invoice(U, V) − invoice(x.lo, x.hi))/denom ≤ (1 + δ·heat(x.lo, x.hi))/denom, and 1/denom ≤ Ej_5^k/Ej_19 (E1, E2); then (a).
- (c) Addr = ★𝔽₂^(Ejbits_21) has |Addr|ₕ = EjN_21 and is G-small; 2 + 2·Ejbits_21 ≤ Ejbits_30, and Ejbits_30 ≼ A and is G-moderate, since Ejbits_30 = Qbits_510000000^31 < Q_0 ≤ Slack_680000000 ≼ A (HyperfiniteLengthCategoriesPartII §5.14(b), (d); the regime); |Ω|ₕ = 2^(Ejbits_30), so 4.15(b) with q = Ejbits_30 and n = Ejbits_21, transferred along an internal bijection (HyperfiniteLengthCategoriesPartII §5.14(f)), gives an internal signed shift system on (Ω, Addr). The cuts of the tray are exactly the subobjects fixed by every swing (4.15(c)), so Board(r, tray_Addr) (4.14(d)). The tray tariff theorem (4.13(e)) at I = Addr presents the tariffs; the single quote v_t minus lip·c_t is Tendered for base, the bin component being replaced by bincut V (charge(bincut V) ≤ charge(W) + lip·travel(bincut V, W), 2.4(a)); choice (4.16(d)) on pairs of subobjects with loss invoice − v and ε = 1; base is rated (3.11(d)); and (b).

*Needs:* 2.4; 3.10; 3.11; 4.12; 4.13; 4.14; 4.15; 4.16; and the sections of HyperfiniteLengthCategoriesPartII that the Dependencies of this layer list for this section.

**Checks.**

- *Free energy of a sector.* For U ≤ V, travel(U, V) = dim V − dim U and free_τ(U, V) = sf(U) + (1 − τ)·dim U + sf(V) + pr(V) − (1 + τ)·dim V = left_τ(U) + right_τ(V) = pot_τ(U, V); for an incomparable pair the bound by pot_τ(sorted) can be strict, by the supermodularity defect of sf.
- *Exact numbers.* If lip·ρ = denom, lip·σ = τ·denom and lip·ω = (τ + rate(d)/denom)·denom, the three coefficients vanish and invoice/denom = testCost(⊥)/denom − free_τ exactly.
- *The tolerance.* 1/denom ≤ 1/(tier_19·min_j target_j) ≤ Ej_5^k/Ej_19 for a standard k (3.11(c)), which is EjS_10-tiny by (E1); so the tolerance 1 on the unnormalised invoice becomes an EjS_10-tiny error in the potential, while a tolerance tier_19 would leave an error tier_19/denom ≥ 1/max_j target_j, which is not EjS_10-tiny, the targets being EjS_5-moderate.

Manuscript (a comparison). OAI26TSF Theorem 10.7 "Simultaneous optimization on diagrams" (p. 274), proved in §10.1.3 "Comparing copies of the same variable" (p. 275). The differences: the manuscript optimises every diagram score through copies, random sign changes, cyclic shifts and a coupling bound k_i/2^m, within 1/E_34; here one tray (two cuts and a bin) is optimised to an exactly symmetric, hence diagonal, cut (4.15(c)), with tolerance 1 on the unnormalised invoice and peaks through EjS_10.

Status: T1. Locator: OAI26lib, F/Free.lean (free, sorted, free_pot, sorted_pot, safe_free, peak_of_free); F/Invoice.lean (ask, heat, invoice, Numbers, Quoted, normalized, normalize_approx, heat_mod, Quoted.peak); F/Tilt.lean (charge_tray, quoted_tray, from_tray); F/Quiver.lean (lanes, Lanes, card_lanes, wheel_aux, width, speed, short, board, quiver); proved in the collection's Lean development.

### Examples

The chain of three sectors with masses 0, 1, 2, whose peaks decrease in the tilt; graph travel of the diagonal and of the coordinate swap; one comparator on two lines; the signed shift systems on 𝔽₂² and on 𝔽₂⁴ with the correction term; free energy of a sector.

### Dependencies

4.12 uses 3.10, 3.11, HyperfiniteLengthCategoriesPartII §§2.6 and 4.13, VerticalFluxReduction §2.5, and GraphConnectivityAndFlows §4.5 (clauses (i) and (ii′)). 4.13 uses 1.2, 2.4, 2.7, 3.9, 3.11, HyperfiniteLengthCategories §§2.5, 3.7 and 3.8, HyperfiniteLengthCategoriesPartII §§2.7, 3.8, 4.12 and 5.14, HyperfiniteLengthCategoriesPartIII §§3.12, 3.13, 4.15 and 4.17, ExtractionOfGaussianFlags §1.1, VerticalFluxReduction §§2.3 and 2.4, and Mathlib for (f). 4.14 uses 2.4, 2.7, 4.13, HyperfiniteLengthCategoriesPartII §§4.12 and 4.13, GlobalAndLocalRegisters §§4.11 and 5.13, InterpolationAtRetainedPlaces §6.21 and VerticalFluxReduction §§2.3 and 2.4. 4.15 uses 4.14, HyperfiniteLengthCategories §2.5, HyperfiniteLengthCategoriesPartII §4.13, HyperfiniteLengthCategoriesPartIII §§3.12, 3.13 and 4.15, VerticalFluxReduction §§2.3 and 2.4, and Mathlib `ZMod`. 4.16 uses HyperfiniteLengthCategories §§1.1, 1.2, 1.3, 2.4, 2.5, 3.6, 3.8, 4.9, 4.10, 4.11, 4.12 and 4.13, HyperfiniteLengthCategoriesPartII §§2.6, 2.7, 3.8 and 5.14, HyperfiniteLengthCategoriesPartIII §3.9, HyperfiniteLengthCategoriesPartVI §4.14, GlobalAndLocalRegisters §5.13 and SimultaneousNearMinimizers §4.17. 4.17 uses 2.4, 3.10, 3.11, 4.12–4.16 and HyperfiniteLengthCategoriesPartII §§2.6 and 5.14.

## Layer 5: Bands

This layer selects, along a mesh of tilts in [0, 1/5], anchored peaks, peaks above which every peak moves little under every move, and finds two consecutive anchors between which a credit drops; the join of the two anchors and the later one form a page band.

### 5.18 Guarded and anchored sectors; a page band from a drop of credit

Let p be a job and d a test page; peaks are on base.

(a) A sector x of V is *guarded* if tl(f(x), x) is EjS_8-tiny for every move f : base → base. A *page band* of d (the library's band) consists of sectors s ≤ n of V and a tilt t with 0 ≤ t ≤ 1 such that: n is a peak at t; pot_t(n) − pot_t(s) ≤ₐ[EjS_10] (mass n − mass s)/tier_6; (mass n − mass s)/8 + dim V/(40·tier_6) ≤ left_t(n.lo) − left_t(s.lo); and n and s are guarded.

(b) x is *anchored at t* if x is a peak at t and every peak y ≥ x at t is guarded. ⊤ is anchored at 0. If x is a peak at t, y is a peak at u < t with t − u not EjS_10-tiny, and mass(y) ≤ₐ[EjS_8] mass(x), then x is anchored at t.

(c) *Credit.* credit_t(x) = left_t(x.lo) + 2t·dim V − mass(x)/8. Then credit_0(⊤) = (3/4)·dim V, and if s is a peak at u with 1/10 ≤ u ≤ 1/5, then credit_u(s) < credit_0(⊤).

(d) (Select) If x is anchored at t, s is anchored at u, 0 ≤ t ≤ 1, 1/(20·tier_6) ≤ u − t ≤ 1/tier_6 and credit_u(s) < credit_t(x), then (n, s, t) with n = s ⊔ x is a page band.

(e) (Chain) Let t_j ∈ R_G and sectors x_j be legal in j ∈ ℕˢ, with x_j anchored at t_j for j ≤ EjN_6, t_0 = 0, x_0 = ⊤, 0 ≤ t_j ≤ 1/5 for j ≤ EjN_6, 1/(20·tier_6) ≤ t_(j+1) − t_j ≤ 1/tier_6 for j < EjN_6, and t_(EjN_6) ≥ 1/10. Then d has a page band.

Route (T1).
- (b) At 0: 4.12(e), and tl(f(⊤), ⊤) = mass(f(⊤) ⊔ ⊤) − mass(⊤) = 0. The anchor: for a peak w ≥ x at t and a move f, tl(w, y) and tl(f(w), y) are EjS_10-tiny (4.12(d)), hence EjS_8-tiny; tl(f(w), w) ≤ tl(f(w), y) + tl(y, w) and tl(y, w) = tl(w, y) + mass(y) − mass(w) (VerticalFluxReduction §2.5(a)), with mass(w) ≥ mass(x) ≥ₐ[EjS_8] mass(y).
- (c) credit_0(⊤) = sf(⊤) + dim V − 2·dim V/8 = (3/4)·dim V. With m = mass(s): sf ≤ 0 and dim s.lo ≤ m give credit_u(s) ≤ (7/8 − u)·m + 2u·dim V; 4.12(e) gives u·m ≤ dim V/1000 + ε with ε EjS_10-tiny, so m ≤ dim V/100 + 10ε, and credit_u(s) ≤ (7/8)(dim V/100 + 10ε) + (2/5)·dim V = 0.40875·dim V + 8.75ε < (3/4)·dim V, as dim V > 0 is not EjS_5-tiny (1.2(a)).
- (d) n is a peak at t (4.12(d), u > t). Floor: pot_t = pot_u + (u − t)·mass (4.12(a)), s is a peak at u and mass n ≥ mass s, so pot_t(n) − pot_t(s) ≤ₐ (u − t)(mass n − mass s) ≤ (mass n − mass s)/tier_6. Gain: credit_u(s) < credit_t(x) and left_t(s.lo) = left_u(s.lo) + (u − t)·dim s.lo with dim s.lo ≤ dim V give left_t(x.lo) − left_t(s.lo) ≥ (mass x − mass s)/8 + (u − t)·dim V ≥ (mass x − mass s)/8 + dim V/(20·tier_6); tl(s, x) = mass n − mass x is EjS_10-tiny and left_t(x.lo) ≤ₐ[EjS_10] left_t(n.lo) (4.12(d)–(e); u − t ≥ 1/(20·tier_6) is not EjS_10-tiny), and these errors are below dim V/(40·tier_6), which is not EjS_10-tiny. Guarded: n ≥ x is a peak at t, guarded as x is anchored; s is anchored.
- (e) Without a page band, (d) gives credit_(t_j)(x_j) ≤ credit_(t_(j+1))(x_(j+1)) for j < N = EjN_6, which is G-moderate, so credit_0(⊤) ≤ credit_(t_N)(x_N) (HyperfiniteLengthCategoriesPartII §4.13(e)), against (c).

*Needs:* 1.2; 3.9; 3.11; 4.12; and the sections of HyperfiniteLengthCategoriesPartII and VerticalFluxReduction that the Dependencies of this layer list for this section.

**Checks.**

- *The credit witness.* credit_0(⊤) = 0 + (1 − 0)·dim V + 0 − (2·dim V)/8 = (3/4)·dim V; for a peak s at u = 1/10 the bound is (7/8 − 1/10)·(dim V/100) + (2/10)·dim V = 0.20775·dim V, at u = 1/5 it is (7/8 − 1/5)·(dim V/200) + (2/5)·dim V = 0.403375·dim V, and the route's bound uniform in u, (7/8)·(dim V/100) + (2/5)·dim V = 0.40875·dim V, is below 0.75·dim V. The term 2t·dim V is what (d) needs: without it, a credit drop would give only left_t(x.lo) − left_t(s.lo) > (mass x − mass s)/8 − (u − t)·dim s.lo, with no positive margin, while with it the last term is (u − t)(2·dim V − dim s.lo) ≥ (u − t)·dim V.
- *The gain needs the tilt gap.* With u = t, credit_u(s) < credit_t(x) gives only left_t(x.lo) − left_t(s.lo) > (mass x − mass s)/8, and the margin dim V/(40·tier_6) of the gain clause comes from (u − t)·dim V ≥ dim V/(20·tier_6); the lower bound on u − t in (d) is what supplies it.
- *⊤ is guarded.* tl(f(⊤), ⊤) = mass(f(⊤) ⊔ ⊤) − mass(⊤) = 0 for every move f, so ⊤ is guarded; a sector x = (ℓ, ℓ) for a line ℓ that some move f sends to a different line ℓ′ has tl(f(x), x) = D(ℓ′, ℓ) + D(ℓ′, ℓ) = 2, which is not EjS_8-tiny, so x is not guarded.

Status: T1. Locator: OAI26lib, F/Band.lean (Guarded, Band, Anchored, anchor_zero, Peak.anchor, credit, credit_zero, credit_late, left_change, floor_aux, select, chain); proved in the collection's Lean development.

### 5.19 A mesh of tilts; the band theorem

Let p be a job and d a test page.

(a) *The tick mesh.* tick(j, k) = (j′ + k′/(2·tier_9))/(10·tier_6), with j′ = res min(j, EjN_6) and k′ = res min(k, EjN_9). Then tick(0, 0) = 0; 0 ≤ tick ≤ 1/5; tick(EjN_6, k) ≥ 1/10; for k < EjN_9, tick(j, k + 1) − tick(j, k) = 1/(20·tier_6·tier_9), which is positive and not EjS_10-tiny; and for j < EjN_6, 1/(20·tier_6) ≤ tick(j + 1, l) − tick(j, k) ≤ 1/tier_6.

(b) (Schedule) A legal family y(j, k) (j, k ∈ ℕˢ) has y(j, k) a peak at tick(j, k) for j ≤ EjN_6 and k ≤ EjN_9.

(c) (Quiet) If x is a legal family of sectors of V and k satisfies mass x_k − mass x_(k+1) ≤ mass x_i − mass x_(i+1) for every i < EjN_9, then mass x_k ≤ₐ[EjS_8] mass x_(k+1).

(d) (Itinerary) Legal k_j and x_j have k_0 = 0, x_0 = ⊤ and x_j anchored at tick(j, k_j) for j ≤ EjN_6.

(e) **Theorem (the band theorem).** Every test page of a job has a page band.

(f) *Over ℝ.* For naturals N, M ≥ 1, tick(j, k) = (min(j, N) + min(k, M)/(2M))/(10N) satisfies, for all naturals j, k, l: tick(0, 0) = 0; 0 ≤ tick(j, k) ≤ 1/5; tick(N, k) ≥ 1/10; tick(j, k + 1) − tick(j, k) = 1/(20NM) for k < M; and 1/(20N) ≤ tick(j + 1, l) − tick(j, k) ≤ 1/N for j < N.

Route (T1).
- (a) 0 ≤ j′ ≤ tier_6 and 0 ≤ k′ ≤ tier_9, so tick ≤ (tier_6 + 1/2)/(10·tier_6) ≤ 1/5, as tier_6 ≥ 1/2; j′ = tier_6 at j = EjN_6; the steps j′ ↦ j′ + 1 and k′ ↦ k′ + 1 below the clips; the j-step is (1 + (l′ − k′)/(2·tier_9))/(10·tier_6), with numerator between 1/2 and 3/2; Ej_6·Ej_9 is EjS_10-moderate (E1).
- (b) 4.17(c) on [EjN_6 + 1] × [EjN_9 + 1], whose internal cardinality (EjN_6 + 1)(EjN_9 + 1) ≤ Ej_9^3 ≤ Cloud_2, as Q_(K+1), with K = 510000000, exceeds every standard power of Ej_9 and Cloud_2 every standard power of Q_(K+1) (HyperfiniteLengthCategoriesPartII §5.14(d)–(e)), so it is at most tinyHorizon (4.16(a)).
- (c) Summing over i < N = EjN_9 and telescoping (HyperfiniteLengthCategoriesPartII §4.13(e)): N·(mass x_k − mass x_(k+1)) ≤ mass x_0 − mass x_N ≤ 2·dim V; and 2·dim V/tier_9 is EjS_8-tiny (dim V is EjS_5-moderate; E1).
- (d) For each j a legal l_j < EjN_9 minimises l ↦ mass y(j, l) − mass y(j, l + 1) (HyperfiniteLengthCategoriesPartII §3.8(f)); k_j = l_j + 1 and x_j = y(j, k_j) for j ≠ 0; 5.18(b) with (a) and (c), the predecessor being y(j, l_j) at the tilt tick(j, l_j), a step 1/(20·tier_6·tier_9) below.
- (e) 5.18(e) with t_j = tick(j, k_j), by (a) and (d).
- (f) The computation of (a) with N and M for tier_6 and tier_9.

*Needs:* 1.2; 4.16; 4.17; 5.18; and the sections of HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII that the Dependencies of this layer list for this section.

**Checks.**

- *The mesh at N = M = 1.* tick(0, 0) = 0, tick(0, 1) = (1/2)/10 = 1/20, tick(1, 0) = 1/10 and tick(1, 1) = (3/2)/10 = 3/20 ≤ 1/5; the k-step is 1/20 = 1/(20·1·1); the j-steps tick(1, l) − tick(0, k) take the values 1/10, 1/20, 3/20 and 1/10, all in [1/20, 1].
- *The clip.* Without min(j, N), tick(3, 0) = 3/10 > 1/5 at N = 1; the clip makes tick total with the bound 1/5, and the bounds of (a) hold at every j, k.
- *The quiet step.* If the mass drops of a legal family over i < N are all equal to Δ, then N·Δ ≤ 2·dim V, so Δ ≤ 2·dim V/N; with N = EjN_9 this is EjS_8-tiny, while with N = 1 the bound 2·dim V is not, which is why the fine mesh has EjN_9 steps.

Manuscript (a comparison). OAI26TSF §12.1.1 (pp. 328–329) assumes, at all mesh points of step 1/e_9 in [0, 0.1], one legal family of pairs X ⊆ Y maximising p_t(X) + q_t(Y), with p_t = B + (1 − t)m and q_t = B + D − (1 + t)m, through e_9; §12.2 (p. 330), with its paragraphs "Nested pairs maximizing the perturbed degree" and "Choosing the boundaries of the graded pieces" (p. 331), and Definition 12.5 "Base of a word and its normalization" (p. 333). The differences: the manuscript assumes the optimisers, which 4.17(c) proves through EjS_10 on the tick mesh in [0, 1/5]; the manuscript chooses O(e_6) boundaries with e_8-negligible mass drops and leakage under generating arrows, where here one page band per test page is chosen by a drop of credit, guarded at EjS_8 under every move; the manuscript's normalisation a = Δm(X) + Δm(Y) + 1/e_6 is set against the gain bound of 5.18(a).

Status: T1, (e) proved in the collection's Lean development; (f) written here. Locator: OAI26lib, F/Mesh.lean (Coarse, Fine, Link, tiny, roll, atSix, atNine, tick, atSix_bounds, atNine_bounds, atSix_step, atNine_step, tick_zero, tick_bounds, late, inner, outer, schedule, quiet, itinerary, band).

### Examples

The credit witness at u = 1/10 and u = 1/5; ⊤ as a guarded anchor at tilt 0; the tick mesh at N = M = 1.

### Dependencies

5.18 uses 1.2, 3.9, 3.11, 4.12, HyperfiniteLengthCategoriesPartII §§2.6, 4.13 and 5.14 and VerticalFluxReduction §2.5. 5.19 uses 1.2, 4.16, 4.17, 5.18, HyperfiniteLengthCategories §3.8 and HyperfiniteLengthCategoriesPartII §§3.8, 4.12, 4.13 and 5.14.

## Downstream consumers

- **VerticalFluxReductionPartIII** (tight strata, the compiled action, delivery and mixing, and the vertical flux reduction) takes the flux theorem 1.3(b) as its goal and builds on 1.1–1.3 with 1.1(a), 1.1(d), 1.2(a), 1.2(b), 1.3(a) and 1.3(b), on 2.8, on 3.9–3.11 with 3.9(a), 3.9(c), 3.10(d), 3.10(f) and 3.11(a)–(d), on 4.12 with 4.12(a), 4.12(b) and 4.12(e), on 4.16 with 4.16(a), 4.16(c) and 4.16(d), on 5.18 with 5.18(a), and on 5.19 with 5.19(e): it builds the plate of a page band, applies the strictification and extraction theorems to it and mixes over test pages.
- **RestrictionToSynchronizedIntervalsPartII** names the flux theorem 1.3(b) among the hypotheses of the arrangement it states.
- Through VerticalFluxReductionPartIII, the end goals stated in ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness, whose proofs in the collection's Lean development apply the vertical flux reduction.

## Scope and ownership

This roadmap owns the sections 1.1–5.19 above: the regime of an input, charge, bare objects and clean maps, requests with their pullbacks, prices and synchronized subobjects, valid requests, setups, answers and the statement of the flux theorem (Layer 1); the calculus of charge for every weight, posted bids and the sandwich bound of a tender, the sheared-image identity and the three-tender estimate, operations on paints with coatings and approval, and the prediction of heights (Layer 2); jobs, berths, moves and scores with their packing and embedding laws, and prices, leakage, security, test pages and rated berths (Layer 3); tilted potentials and peaks, molds, presentations and the tray tariff theorem, comparator sweeps, signed shift systems with their fixed subobjects, saturation for continuum families on tiny types with choice on browsable types, and the joint choice of peaks at every tilt (Layer 4); and guarded and anchored sectors, credit, the tick mesh and the band theorem (Layer 5). The comparator sweeps (4.14), the signed shift systems (4.15) and the saturation and choice of 4.16 are tools of the hyperfinite framework, stated here at the generality their uses need; VerticalFluxReductionPartIII cites them here.

It adds to GraphConnectivityAndFlows one section at the end of its Layer 4, §4.5, on tilted maximisers of a supermodular function and invariant minimisers, listed under that roadmap in the supplier contracts below; 4.12 applies its clauses (i) and (ii′), and 4.14 is compared with its clause (iv). Three statements are compared with it and not used: GraphConnectivityAndFlows §4.1 states the exact case at one tilt; RiemannHypothesisForDirichletLFunctions/SlopesOfHermitianVectorBundles §3.1 states, for Hermitian vector bundles, that the largest maximiser of deĝ − θ·dim is non-increasing in θ; and Tau Ceti's Harder–Narasimhan theory (`TauCeti.RankDegree`) works with a strictly monotone modular natural-number rank and a supermodular degree.

It leaves to other roadmaps, by section:
- the universe, the index set with rootCount, transfer, internal types, testable types, probes, legality and countable saturation: HyperfiniteLengthCategories §§1.1–1.3, 2.4, 2.5, 3.6–3.8 and 4.9–4.13;
- scales, moderate and tiny elements, residue fields, small types, extrema, residue sums, telescoping and the collection's sequences of scales Ej_n, Slack_n and Cloud_n: HyperfiniteLengthCategoriesPartII §§1.2, 2.6, 2.7, 3.8, 4.12, 4.13 and 5.14;
- zones, objects, subobjects, hull, graphs, maps, products, sums and weights: HyperfiniteLengthCategoriesPartIII §§2.6–2.8, 3.9–3.14 and 4.15–4.17;
- forms supported on worlds and the master oracle: HyperfiniteLengthCategoriesPartV §§1.1, 1.3 and 1.4;
- sectors, obj and up: HyperfiniteLengthCategoriesPartVI §4.14;
- integer matrices, act and pick, spellings, travel, splice, sorting, tails and fragments, sector operations with mass and tl, and the weight inequalities: VerticalFluxReduction §§1.1, 2.3, 2.4, 2.5 and 2.6; the strictification theorem, VerticalFluxReduction §3.7(c), named in the status of 1.3(b) only;
- frames, inputs, registers, bundles with cap, cost and the entropy reader, depth completeness and mills: GlobalAndLocalRegisters §§1.3, 2.5, 3.7–3.9, 4.11 and 5.13;
- rich palettes, pools, paints, yields and the statement Prediction(m, r): InterpolationAtRetainedPlaces §§6.20 and 6.21;
- shapes, bundles, scales of a palette, coupons, accept, extras, the blanket and prices: SimultaneousFeasibilityOfPrices §§1.1 and 1.4–1.7;
- environments: ObstructionToMixing §0.28; stocks, scalars, signed cell tables and readiness: ObstructionToMixingPartII §§0.23 and 0.24, which with ObstructionToMixing §0.28 belong with SimultaneousArithmeticRealization Layer 1; actions of a stock: ObstructionToMixingPartII §1.1; the veto: ObstructionToMixingPartIII §6.21; activation problems and certificates: ActivationOfProjectedProductsPartII §4.14; nets and ports: SamplingFromExpandingNets §1.6;
- gauges: RestrictionSpacesOfStations §5.17; the shelf queue and capacity: SimultaneousNearMinimizers §4.17;
- powers, the isomorphisms of powers and templates: ExtractionOfGaussianFlags §§1.1 and 2.9; the extraction theorem, ExtractionOfGaussianFlags §2.8, named in the status of 1.3(b) only.

It does not treat the proof of the flux theorem's second conjunct, the plate of a page band, the application of the strictification and extraction theorems to it, or mixing over test pages, which VerticalFluxReductionPartIII states. The manuscript statements named in 1.3, 2.8, 4.17 and 5.19 are compared, not stated. Saturation along good ultrafilters is NonstandardExtensionsAndTransfer §4.8's, compared in 4.16; comparator networks are ComparisonSortingAndSelection §4.1's, compared in 4.14.

## Exact supplier contracts

### From Mathlib

- `convexHull`, `convexHull_min` (the convex hull of a set and its minimality among convex supersets), in the route of 2.5.
- `Submodule.finrank_sup_add_finrank_inf_eq` (dim(s ⊔ t) + dim(s ⊓ t) = dim s + dim t for finite-dimensional subspaces) and `LinearMap.finrank_range_add_finrank_ker` (rank–nullity on a finite-dimensional source), both in `Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean`, for 2.6(c) and 4.13(f).
- `LinearMap.graph` (the graph of a linear map, a submodule of the product, `Mathlib/LinearAlgebra/Prod.lean`), for 4.13(f).
- `ZMod` (𝔽₂ as `ZMod 2`), for 4.15(b).

### From Tau Ceti

- No declaration of Tau Ceti is used by the sections above. The comparison in Scope and ownership names `TauCeti.RankDegree` (`TauCeti/Order/HarderNarasimhan/Basic.lean`: a strictly monotone modular natural-number rank and a supermodular degree on a lattice).

### From TauCetiRoadmap.HyperfiniteLengthCategories

- §§1.1–1.3: samples, capture, fresh coordinates, worlds, stages and rootCount (§1.3(c)), for 4.16.
- §§2.4 and 2.5: internal types and transfer with the quotation ★.
- §§3.6–3.8: internal maps and predicates, hyper arithmetic with the transferred natural floor (§3.7(c)), horizonN, testable types and probes, with retracts onto probes (§3.8(d)).
- §§4.9–4.13: laws, plots and legality, legality on internal types, the closure rules, packing and selection, and countable saturation.

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartII

- §1.2: scales, moderate and tiny elements. §§2.6 and 2.7: R_G with val and res, an ordered ring inclusion, and small types.
- §3.8: extrema of legal families on testable types (§3.8(e)) and legal minimisers (§3.8(f)).
- §§4.12 and 4.13: residue sums and averages, and telescoping (§4.13(a)–(e)).
- §5.14: Q_i, Slack_i, Cloud_i and Ej_j with their gaps (§5.14(b), (d), (e)) and internal bijections (§5.14(f)).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartIII

- §§2.6–2.8: zones, where, detection, rank–nullity, modularity and leakage of zones.
- §§3.9–3.14: objects, subobjects and dim with hull (§3.9(d)), descending arrows and products, graphs, maps with images, preimages and kernels, injective and surjective maps, subobjects as objects.
- §§4.15–4.17: hyperfinite products and blocks, sums, and weights with their additivity over products (§4.17(a)–(b)).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartV

- §1.1: forms supported on a property of worlds, and their positivity on bounded readers (§1.1(a)). §§1.3 and 1.4: the master oracle and realisation by internal forms.

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartVI

- §4.14: sectors s = (lo ≤ hi), obj(s) and up_s.

### From TauCetiRoadmap.VerticalFluxReduction

- §1.1(c)–(d): Mat_D(I, J), pick and act(F) : X^J → X^I. §2.3: spellings. §2.4(a)–(c): travel, sorting, the splice identity, powers of subobjects, tails and fragments. §2.5(a): images, preimages and powers of sectors, mass and tl. §2.6(a): the weight inequalities for every weight.
- §3.7(c): the strictification theorem, named in the status of 1.3(b) and used by VerticalFluxReductionPartIII, not here.

### From TauCetiRoadmap.GlobalAndLocalRegisters

- §1.3: price readers and frames, with the reader honouring menus (§1.3(a)), the bound of readers (§1.3(b)) and frames (§1.3(c)). §2.5: inputs, with scale G, depth budget A, constants l ≤ L and roll space Ω.
- §§3.7–3.9: registers and arrows, the register signature, ores, fine ores, cap, cost and the entropy reader (§3.9(b)).
- §4.11: depth completeness. §5.13: mills, with δ = res d and lip = res L (i), depth completeness (ii), the enumeration (iii), zones of ores (v) and the cash clause (vi).

### From TauCetiRoadmap.InterpolationAtRetainedPlaces

- §6.20: RichAt(E, d). §6.21: pools, paints, yields yield(d, m) (the library's read), product ores and the statement Prediction(m, r), which 2.8 proves.

### From TauCetiRoadmap.SimultaneousFeasibilityOfPrices

- §§1.1 and 1.4–1.7: shapes, bundles, the scale of a palette with L, M, G and dust, rolls, coupons with their tests, accept, palettes, extras, the blanket (§1.7(b)) and prices with the convex hull of an extra (§1.7(c)).

### From TauCetiRoadmap.ObstructionToMixing

- §0.28(a): environments, a natural number d with reals s, zmin, M and ε, and their validity. The section belongs with SimultaneousArithmeticRealization Layer 1.

### From TauCetiRoadmap.ObstructionToMixingPartII

- §0.23(d): stocks with dimension d (finite types of colours, labels and slots, with cells, bricks and places) and Fits(e, S). §0.24: tables, signed cell tables and scalars (§0.24(a)), and activation(G, h) with Ready(tol, G) through the activation problems of ActivationOfProjectedProductsPartII §4.14 (§0.24(e)). Both sections belong with SimultaneousArithmeticRealization Layer 1.
- §1.1: internal environments and stocks, the elements of ★Env and ★Stock(d), and actions of an internal stock on an object, with scalar and gate.

### From TauCetiRoadmap.ObstructionToMixingPartIII

- §6.21: activity and the veto Veto(L, e, S) (§6.21(b)).

### From TauCetiRoadmap.ActivationOfProjectedProductsPartII

- §4.14: activation problems and certificates, through which readiness is stated.

### From TauCetiRoadmap.SamplingFromExpandingNets

- §1.6: nets, expansion and ports, over which the veto quantifies.

### From TauCetiRoadmap.RestrictionSpacesOfStations

- §5.17: gauges, with ht a weight, the Lipschitz bound ht(U) ≤ ht(V) + lip·travel(U, V) and the grading with rebate (§5.17(b)).

### From TauCetiRoadmap.SimultaneousNearMinimizers

- §4.17: the shelf queue and capacity, with the two-stage transfer (§4.17(d)), for 4.16(a)–(b).

### From TauCetiRoadmap.ExtractionOfGaussianFlags

- §1.1: powers X^I, U^I and f^I (a), disjoint unions (c), and the isomorphisms of powers with the exchange (X^I)^J ≅ (X^J)^I (d).
- §2.9(a): templates with N, emit and penalty.
- §2.8: the extraction theorem, named in the status of 1.3(b) and used by VerticalFluxReductionPartIII, not here.

### From TauCetiRoadmap.GraphConnectivityAndFlows

- §4.1: submodular functions on lattices, uncrossing of minimisers and the sublattice of minimisers (`TauCeti.IsSubmodular`, `TauCeti.IsSubmodular.isMinOn_sup_inf`, `TauCeti.IsSubmodular.isSublattice_minimizers`), through §4.5.
- §4.5, *Tilted maximisers of a supermodular function; invariant minimisers*, a section this roadmap adds at the end of Layer 4: for a lattice L, a linearly ordered field K, a supermodular w : L → K, a modular monotone μ : L → K and w_θ = w − θ·μ, (i) the two-tilt inequality w_t(a) + w_s(b) + (t − s)(μ(a ⊔ b) − μ(b)) ≤ w_t(a ⊓ b) + w_s(a ⊔ b); (ii) for s ≤ t, the join of an ε-maximiser a of w_t and an ε′-maximiser b of w_s is an (ε + ε′)-maximiser of w_s, their meet one of w_t, and (t − s)(μ(a ⊔ b) − μ(b)) ≤ ε + ε′; (ii′) the same for J-maximisers, J a convex subgroup of K, with (t − s)(μ(a ⊔ b) − μ(b)) ∈ J; (iii) for s < t and μ strictly monotone, every maximiser of w_t lies below every maximiser of w_s; (iv) for a group acting by lattice automorphisms with finite orbits, the join of the orbit of a minimiser of a submodular invariant function is an invariant minimiser; and (v) (i), (ii) without its quotient bound and (ii′) for every linearly ordered commutative ring. 4.12 uses (i) and (ii′), with K = R_G, the lattice of sectors of a berth, w = pot_0, μ = mass and J the elements of EjS_10-tiny value; 4.14 is compared with (iv).

## References

- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI, commit 25d68c0 (2026); files under lean/OAI/NumberTheory/EllipticRank/Flux and RankCircuits/NSA/StrongSat.lean, cited by file and declaration name. Machine-written, not refereed.
- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, December 19, 2026 edition: Definitions 10.2, 10.3 and 10.4 and §10.1.2 (p. 273), the paragraph "Estimating height by optimization" of §10.1.2 and Theorem 10.7 (p. 274), §10.1.3 (p. 275), §§12.1 and 12.1.1 (pp. 328–329), Theorem 12.3 (p. 329), §12.2 (pp. 330–331), Definition 12.5 (p. 333), Proposition 18.3 (p. 477) and Theorem 18.5 (p. 484). Machine-written, not refereed; compared only.
- [OAI26BSD] OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, OpenAI Math Release preprint, December 19, 2026 edition: Theorem 3.65 (p. 88). Machine-written, not refereed; compared only.
