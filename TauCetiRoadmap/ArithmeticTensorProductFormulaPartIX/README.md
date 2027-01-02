# Roadmap: arithmetic tensor product formula, part IX

**Summary.** The results this roadmap ultimately serves, each reached in a source collection's formal assemblies from named inputs, are: every zero of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (ZerosOfEllipticLFunctions); the rank of such a curve equals the order of its L-function at s = 1 (RankAndOrderOfVanishing); and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). Those assemblies take the family's modular prices as a hypothesis, and the collection's two arithmetic statements, which ArithmeticTensorProductFormulaPartIII derives from a *flat* (a dual-test price over ℚ on a Euclidean space whose wire pseudometric is the distance), enter the proof of order ≤ rank. This ninth part of ten closes the induction that gives flats in every dimension, hence the arithmetic statements with no hypothesis, and proves the reductions, the strip theorem and the systems the collection's applications use.

Its objects are prices at a tariff on the site space Site = ℝ × ℝ² and on Euclidean spaces, dual-test prices, thermal families over number fields, and the scales of the induction with their predicates Feedback, Speed and Trip.

Headline theorems:
- *The diagonal step.* At every scale of every dimension, Feedback and Speed imply Trip.
- *Flats in every dimension.* For every integer k ≥ 0 some dual-test price over ℚ on ℝ^k has the Euclidean distance as wire pseudometric; more generally, for every real inner product space E of any dimension and every field K′ of characteristic 0, some dual-test price over K′ on E has wire pseudometric ‖a − b‖.
- *The arithmetic statements.* For every number field K and every finite-dimensional real inner product space E with dim E ≥ 1 there is an exact price H on E over K such that for every family of coefficient fields dense at infinity and every t > 0 a thermal family for (H, that family, t) exists; in particular, for every totally complex K, the collection's statements (AP), on ℝ^d with d ≥ 2 and the coefficients ℂ at the infinite places, and (BAP), on E with dim E ≥ 2 and algebraically closed coefficients at the finite places, hold.
- *The strip theorem.* For every field K and every nonarchimedean tariff C on K, every law of prices on Site at C is good; more generally a law whose support prices have backings and whose scored prices are translation invariant is good, at every tariff.

ArithmeticTensorProductFormula supplies prices, volumes and laws; ArithmeticTensorProductFormulaPartIII thermal families given a flat; ArithmeticTensorProductFormulaPartIV the scales, the predicates and the four classes of the induction, three of which ArithmeticTensorProductFormulaPartV, ArithmeticTensorProductFormulaPartVII and ArithmeticTensorProductFormulaPartVIII prove; ArithmeticTensorPricesPartII dual-test prices and the plane; ArithmeticTensorPrices soft maxima, to which this part adds Hölder's inequality.

Below, Layer 1 proves the diagonal step, Layer 2 closes the induction and gives flats on every real inner product space, Layer 3 the arithmetic statements without hypothesis, Layer 4 the reductions of prices at a nonarchimedean tariff, Layer 5 backings and the strip theorem, Layer 6 an inequality of volumes under a thermal family, Layer 7 systems and the collection's bundle of interfaces, and Layer 8 the comparison with the manuscripts.

## Conventions

- **Family.** The family is planned in ten parts, Parts I, II, …, X being ArithmeticTensorProductFormula, ArithmeticTensorProductFormulaPartII, …, ArithmeticTensorProductFormulaPartX; sections of the other parts are cited by roadmap name and section, with the clause labels they carry there (ArithmeticTensorProductFormulaPartIV §2.1(v) is clause (v) of its section 2.1).
- **Clause labels.** The other parts cite this one by the labels listed here, Layer k holding the statements they cite as its §k: their "§1" is Layer 1, their "§2(a)", "§2(b)" and "§2(c)" are 2.1(a), 2.2(b) and 2.2(c) here, and their "§5(e)" is 5.4(e). Each lettered clause keeps its letter, and each label occurs once in its layer. The sections and clauses that the other parts do not cite, 1.1–1.4, 2.1(a′), 2.3, 4.1, 4.3, 4.4(iii) and 5.1, carry labels not otherwise used in their layer.
- **Sources and statuses.**
  - OAI26lib is the collection's Lean library, read as text at commit 25d68c0 of the openai/math repository and not built. Locators are paths under lean/OAI/NumberTheory followed by declaration names in plain type; Fl is HeckeWeil/Flats and T is HeckeWeil/T. A statement with a declaration and a closed term in OAI26lib is said to be *proved in the collection's Lean development*. No statement here rests on that development being free of sorry or of extra axioms: each is this roadmap's target, with the library's route as a guide.
  - ATG, OAI26RHE and ACT are the manuscripts *Arithmetic tensor geometry*, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers* and *Adelic comparison for tensors and Hodge filtrations*, cited by printed number and page. They are machine-written and unrefereed; Layer 8 compares them, and no route rests on them.
  - *T1*: the route written in the section is complete from Mathlib, Tau Ceti, the cited roadmap sections and earlier sections. A cited section keeps the status its own roadmap gives it, and "T1 given X" names the cited sections of status T2 on the route.
  - *T2*: the statement is exact and the route is the library's, its main steps named in order with what each takes; the Status line says how far the proofs beneath were read, and the detailed proof is the library's, at the files named.
- **Units.** Prices at a tariff are in nats, with soft_w(x) = w·ln Σ_i e^(x_i/w) for w > 0 and max_i x_i for w = 0 (ArithmeticTensorProductFormula, Conventions). Dual-test prices, local prices and the soft maxima of ArithmeticTensorPrices §8.1 are in bits; a price P at a nonarchimedean tariff divided by ln 2 is a local price (ArithmeticTensorProductFormula §2.4). Values lie in ℝ ∪ {−∞} (Mathlib `WithBot`), and x° is the real value of x, reading −∞ as 0.
- **Spaces.** ℝ^k is Mathlib `EuclideanSpace` ℝ (Fin k), and ℝ⁰ is a point. E is a finite-dimensional real inner product space unless a statement says otherwise; w is the Gaussian width, which on E is the first intrinsic volume V₁ (ArithmeticTensorProductFormula §1.3). Site = ℝ × ℝ², hub(J) = (J, 0) and cloud_r(a) = (0, r·a) (ArithmeticTensorProductFormula, Conventions). For a layout or view L on E and a ∈ ℝ, L·a is L with its points multiplied by a; L·0 has all its points at the origin.
- **Scales.** Scales, their numbers k, M, R0, R, dS, S, dp, dJ, dH, dT, r0, r, s, p, J, H, T, h, P, E, q, and Large_k ("at all large scales of dimension k") are those of ArithmeticTensorProductFormulaPartIV §§1.1 and 1.2. Natural-number quotients are floors (E/r^500 is ⌊E/r^500⌋). x ≈_z y is the closeness of rationals of ArithmeticTensorProductFormulaPartIV §2.1: |x − y − 2^z·m| ≤ 2^(−z) for some integer m. Exteriors, scratches, slots, sockets, settings, inputs, workers, taggable workers, commands, plans, lanes, slices, unlanings, prepared networks and Feedback are those of ArithmeticTensorProductFormulaPartIV §§6.1–6.4; partitions, fast functions, the socket and rail views, the return rail ret, Speed and Trip those of ArithmeticTensorProductFormulaPartIV §§7.1–7.4; tips (±, i) and their poles ±e_i those of its Conventions. Paid(V, f, a), "f is paid at a under V", is the calculus of ArithmeticTensorProductFormulaPartIV §5.1.
- **Flats.** A flat over a field K₀ on a metric space of sites is a dual-test price over K₀ (ArithmeticTensorPricesPartII §8.4) whose wire pseudometric d_p(a, b) = p(E_ab(2)) is the distance; (F_E) says that E carries a flat over ℚ, and (F_k) is (F_E) for E = ℝ^k (ArithmeticTensorProductFormulaPartIII §2.1). The E-flats of GaussianModelsFromPlanarPrices are tensor valuations, another object.
- **Number fields.** Places, |·|_v, n_v = [K_v : ℚ_p]/[K : ℚ], coefficient fields, the completions, the ℂ-family and the extended family, density at infinity, compatible prices, thermal families and the statements (AP) and (BAP) are those of ArithmeticTensorProductFormulaPartIII §§1.1–1.3.
- **Full tariffs.** Part I states its rules of scored prices and volumes at full tariffs, and the one place where its routes use fullness is the lower bound of its atom formula. 5.1 states, at every tariff, the rules the strip theorem needs, and every statement of Layer 5 holds at every tariff; 5.4(e)(ii) is stated at full tariffs as the library's class states it.
- **Sections that belong elsewhere.** 1.3 belongs beside BooleanCircuitsAndBitArithmetic §1.5, 4.1 beside ArithmeticTensorPricesPartII §1.3, and 5.1 beside ArithmeticTensorProductFormula §7.1; each is stated here, at the generality of its home, as a section of this roadmap. Hölder's inequality for soft maxima is ArithmeticTensorPrices §8.6, a section this roadmap adds at the end of that roadmap's Layer 8.
- **Formal statements.** The roadmap's Lean file states the first statement of 3.1 for every E with dim E ≥ 1 (`exists_isExactPrice_forall_isThermalFamily`), the dilation of a local price on E and its limits at both ends (4.1: `IsLocalPrice.convexOn_dilate`, `IsLocalPrice.exists_nearLimit`, `IsLocalPrice.exists_farLimit`), the three existence statements of 4.4 (`exists_isLowerReduction`, `exists_isUpperReduction`, `exists_isReductionAlong`), the strip for one price with a backing (5.3, `satisfiesStrip_totalVolume_of_hasBacking`), and good laws from backings and the strip theorem (5.4(d) and (e)(i): `Law.isGood_of_hasBacking`, `Law.isGood_of_arch_eq_false`).
  - To state them it restates, under this roadmap's name, the definitions of the suppliers it needs, as ArithmeticTensorProductFormulaPartIII restates those of ArithmeticTensorProductFormula. From ArithmeticTensorProductFormula: tariffs (`Tariff`, with `Tariff.corr`, `Tariff.charge`, `Tariff.vecNorm`, `Tariff.opNorm` and the cold tariff `coldTariff`), layouts, their products, atoms, push-forwards, powers and local matrices (`IsLayout`, `prodData`, `atomData`, `mapData`, `powData`, `IsLocalMatrix`), block families (`IsBlockFamily`), soft_w (`soft`), candidate prices (`PriceFn`), prices (`IsPrice`), the Gaussian width (`width`), exact prices (`IsExactPrice`), separating views of finite support and scores (`IsSeparating`, `HasFiniteSupport`, `IsScore`), boxes, tuples of classes, dense layouts, expansions and unscored and scored prices (`IsBox`, `ClassTuple`, `denseData`, `expand`, `viewPrice`, `scoredPriceReal`), the site space, the plane, hubs, clouds, hub prices and volumes per row (`Site`, `Plane`, `hub`, `cloud`, `hubData`, `hubPrice`, `volumePerRow`), generators (`Generator`, with `Generator.IsGenerator`, `Generator.IsFull`, `Generator.ConfinedTo`, `Generator.TiledBy`, `Generator.mapCoeff`, `Generator.rows` and `Generator.tmul`), the unit (`unit`), total volumes (`totalVolume`), laws (`Law`, on `PriceSpace`, with `IsValueMeasurable`, `Law.scored`, `Law.vol`, `Law.total`, `Law.IsExact`, `Law.TranslationInvariant` and `Law.IsGood`). From ArithmeticTensorProductFormulaPartIII: |·|_v, n_v and ‖·‖_v (`placeAbv`, `weight`, `tensorNorm`), coefficient fields and their families (`CoeffField`, `CoeffField.tariff`, `CoeffFamily`, `CoeffFamily.DenseAtInfinity`), costs and compatible prices (`CostsAtMost`, `IsCompatible`), the space of prices (`PriceSpace`) and thermal families (`IsThermalFamily`). From ArithmeticTensorPrices §§8.1–8.4: `IsNonzero`, `pad`, `softMaxBits`, `IsIntegralRestriction`, `IsCoordBlockFamily`, `IsFlexiblePrice` and `IsLocalPrice`, with the grouping of legs at a site (`groupAlong`) as ArithmeticTensorProductFormula restates it for its §2.5.
  - Its own definitions are the strip inequality for a total volume (`SatisfiesStrip`, on the rows `stripRows`), the placement of a tensor along a map of sites (`placeAlong`) and new coefficients of a tensor (`mapCoeff`), the valuation ring, residue field and residue map of 4.2 (`integers`, `residueField`, `red`), the reductions (`IsLowerReduction`, `IsUpperReduction`, `IsReductionAlong`) and backings (`IsBacking`, `HasBacking`).
  - The first statement of 3.1 names no dual-test price, and ArithmeticTensorProductFormulaPartIII states its case dim E ≤ 2 on those carriers in its Lean file. (AP) and (BAP) are its cases at the ℂ-family and the extended family of a totally complex K (3.1); neither family is a declaration at the pins, and they are not restated.
  - The flats (2.2, 2.3) are not statable at the pins, for the reason ArithmeticTensorProductFormulaPartIII gives: dual-test prices are not in Mathlib or Tau Ceti, and ArithmeticTensorPricesPartII, which defines them, does not state them in its Lean file. The diagonal step (1.5) and the induction (2.1) are not statable either: Feedback, Speed and Trip rest on taggable workers, plans, prepared networks and fast functions, defined through gate counts of maps between encoded types (ArithmeticTensorProductFormulaPartIV §3.1), that is derivations over the binary Boolean basis (BooleanCircuitsAndBitArithmetic §1.5), which neither Mathlib nor the pinned Tau Ceti has; and the induction concerns flats.
- **Types** live in the lowest universe, as in the library.

## Layer 1: the diagonal step

A network that is universal in its input is fed the planted description of the plan that Feedback returns for it; what remains after Speed's fast part cancels is a cheap approximation of the return rail. Throughout, c is a scale of dimension k with its numbers, and π_c is a partition of c (ArithmeticTensorProductFormulaPartIV §7.1), chosen once for each scale; Speed(c) holds at every partition (ArithmeticTensorProductFormulaPartIV §7.3), so any choice serves.

### 1.1 Programs, the machine and loading a plan

Let the *grid* of c be {0, …, E/(H·J⁴) − 1} × {0, …, H − 1}, rows times lanes, whose elements are *positions*, and let a *database* be a map from positions to {0, 1}. An *equation* at a position names two positions and a binary Boolean function, and a *program* assigns an equation to every position; a database *satisfies* a program when the bit at every position is the named function of the bits at its two named positions. A *display* is an enable flag, an exponent in ℤ(r³·E) and, for each tick, a setting and an address for each slot: with the flag on it carries the data of a command of ArithmeticTensorProductFormulaPartIV §6.2. Place the bits of a display by lanes: fix a bijection stripe from the ticks {0, …, T − 1} to batches × lanes, the batches being {0, …, T/H − 1}, and an injection of the control bits (the flag and the bits of the exponent) and of the pairs (batch, bit of the setting and addresses of one tick) into the rows; the control bits lie on lane 0, and the bits of the setting and addresses of tick t on the lane of stripe(t), at the rows of the batch of stripe(t). The *command* of a database is the command whose code it holds there (a fixed idle command when that is no code), and its *flag* is the bit at the flag's position. For a program a and w′ from commands to ℚ, the *machine* is

    M(a, w′) = Σ over the databases d that satisfy a and have flag 1 of w′(command of d).

Prove (*loading*): for every plan p at c there is a program a with M(a, w′) = Σ_b w′(m_b) for every w′, the sum over the bit strings b at which p gives a command m_b.

Route. The map sending b to the display of p_cmd(b), with the flag on and the command when p gives one and the flag off with the idle data otherwise, has at most E/J⁵ gates by the cost rules (1)–(3) of ArithmeticTensorProductFormulaPartIV §3.3 and Gates(p_cmd, E/J⁶) (ArithmeticTensorProductFormulaPartIV §6.2). The injection into the rows exists: a tick has a setting of P/J⁸ bits and, for each of its 2k·P/q slots, an address of at most 2·dT + 1 bits (ArithmeticTensorProductFormulaPartIV §6.1), and the control bits with T/H times these are fewer than E/(H·J⁵). The grid has E/J⁴ positions, more than the width of a display plus the bits of b plus E/J⁵. So the gate equations of BooleanCircuitsAndBitArithmetic §3.2, one equation of two arguments per position, have exactly one satisfying database for each b, holding b, the gate values and the display of p_cmd(b) at the placed positions; summing w′ of the command over the satisfying databases with flag 1 gives the formula.

*Needs:* ArithmeticTensorProductFormulaPartIV §1.1; ArithmeticTensorProductFormulaPartIV §3.1; ArithmeticTensorProductFormulaPartIV §3.3; ArithmeticTensorProductFormulaPartIV §6.1; ArithmeticTensorProductFormulaPartIV §6.2; BooleanCircuitsAndBitArithmetic §3.2.

Locators: OAI26lib Fl/Diag/Machine.lean (rows, Position, Base, Instruction, Software, Display, location, command, runs, machine, load_plan), Fl/Diag/Program.lean (Eqn, Sat, program).

*Status:* definitions; loading T2 (Machine.lean read by statement, the proof of load_plan read).

**Checks.**

- *The empty plan.* For the plan with b = 0 whose one bit string gives no command, the one satisfying database has flag 0, and M(a, w′) = 0 for every w′, the value 0 of the empty plan (ArithmeticTensorProductFormulaPartIV §6.2).
- *Why the flag.* For the plan with b = 1 that gives a command m at the bit 1 and none at the bit 0, M(a, w′) = w′(m). Without the flag the database of the bit 0 would add w′(idle command), and M(a, 1) would be 2 instead of 1.

### 1.2 Rails, software and planting

Let m = |Strips| − |Chip| and n = m·H, where each tip carries the exterior cells of its P/q/T pages under π_c, split through an unlaning into H lanes and |Strips| strips per lane, and |Chip| is the number of bits of one column of a program. A strip is one bit: per tip and per lane there are |Strips| = (P/q/T)·(n_ex·q/H) of them, n_ex = T² − T²/r^1000 being the number of exterior cells of a page (ArithmeticTensorProductFormulaPartIV §6.1), so that |Strips|·H = E − E/r^1000 is the number of exterior bits of a tip. A *rail* is a map from lanes to {0,1}^m, so there are 2^n rails.

Prove:
- (i) n ≤ E ≤ n + E/r^900.
- (ii) For every unlaning υ there are maps rails_υ, from exteriors to families of rails indexed by the tips, and software_υ, from exteriors to programs, each bit of whose value is one bit of the exterior, and a map plant_υ from pairs (program a, family of rails ρ) to exteriors, such that rails_υ(plant_υ(a, ρ)) = ρ and software_υ(plant_υ(a, ρ)) = a.
- (iii) *Locality.* If ρ and ρ′ agree at the tip τ, then plant_υ(a, ρ) and plant_υ(a, ρ′) agree at every exterior cell of every page whose tip under π_c is τ.
- (iv) *The echo.* Put ε_υ(x) = 1 if, at every lane and every i < k, the rails of x at the tips (−, i) and (+, i) agree, and 0 otherwise. Then ε_υ(plant_υ(a, ρ)) = ret(ρ), the return rail of ArithmeticTensorProductFormulaPartIV §7.2.

Route. The strips of a tip on a lane are split into m tracks for its rail and one chip carrying the column of the program indexed by the lane, so the program is planted at every tip. (i) is a count: n = |Strips|·H − |Chip|·H = E − E/r^1000 − |Chip|·H, so n ≤ E, and E ≤ n + E/r^900 because the chips and the remainder E/r^1000 of the pages together hold |Chip|·H + E/r^1000 ≤ E/r^900 bits. (ii)–(iv) hold by construction, since a planted cell of a page of tip τ is a bit of the rail of τ or of the program.

*Needs:* §1.1; ArithmeticTensorProductFormulaPartIV §1.1; ArithmeticTensorProductFormulaPartIV §6.1; ArithmeticTensorProductFormulaPartIV §6.3; ArithmeticTensorProductFormulaPartIV §7.1; ArithmeticTensorProductFormulaPartIV §7.2.

Locators: OAI26lib Fl/Diag/Plant.lean (zones, Strip, Chip, tracks, length, length_bound, Rail, rail_card, rails, software, plant, rails_plant, software_plant, plant_local), Fl/Diag/Dispatch.lean (echo, echoAll), Fl/Diag/Close.lean (echo_plant).

*Status:* definitions; (i)–(iv) T2 (the statements and the proofs of rails_plant, software_plant, plant_local and echo_plant read).

**Checks.**

- *Dimension 1.* For k = 1 the echo of a planted exterior is 1 exactly when the two tips carry the same rail, which is the wire [ρ(−, 0) = ρ(+, 0)] on 2^n letters.
- *Locality is what the payment needs.* A slot of a page reads a chunk of its own page (ArithmeticTensorProductFormulaPartIV §6.2), so by (iii) the chunk it reads from a planted exterior depends only on the rail of the tip of that page, which the rail view sees at the pole of that tip (ArithmeticTensorProductFormulaPartIV §7.2).

### 1.3 Lane-parallel derivations and their compilation into prepared networks

Let Σ be a set and G an additive group, the *lanes*. A *lane derivation* over the binary basis from a set of signals Σ × G → {0, 1} is a derivation of BooleanCircuitsAndBitArithmetic §1.5 over B₂ on the situations Σ × G in which a step may also be a *slide*: the signal (σ, l) ↦ u(σ, l + δ) for an available signal u and a fixed δ ∈ G, and a slide of an available code costs its width. When G is the group of lanes of a scale, the vectors of (ℤ/2)^dH (ArithmeticTensorProductFormulaPartIV §6.3), the dH bits of the lane l are moreover available at no cost. A *lane rule system* on a set V of variables, with a subset V₀ of *start variables*, assigns to each v ∈ V ∖ V₀ two variables v₁, v₂ ∈ V, two lanes δ₁, δ₂ and a binary function ω, and to the start variables no rule; an assignment b : V × G → {0, 1} *obeys* it when b(v, l) = ω(b(v₁, l + δ₁), b(v₂, l + δ₂)) for all v ∈ V ∖ V₀ and all l.

Prove:
- (i) If signals are derived by a lane derivation of n steps from start signals, there is a lane rule system whose start variables are the start signals and which has n further variables, such that the obeying assignments that agree with the start signals on the start variables are exactly one, the values of the derived signals.
- (ii) *Compilation.* Let c be a scale, υ an unlaning, G the lanes of c, Γ a finite set with |Γ| ≤ E/H·s^360, R a finite set with |R| ≤ E/H·s^360 and pin an injection of the exterior pairs o = (page, i), i < n_ex, into R × slices. The *exterior bit* of an exterior x at r ∈ R on the lane l is the bit υ(l)₂ of x(o) if pin(o) = (r, υ(l)₁), and 0 if no o has this image, as on the cells of a prepared network (ArithmeticTensorProductFormulaPartIV §6.3). Let φ be a map from (exterior, exponent index j ∈ ℤ(E·s^400), guesses a : G → Γ → {0, 1}) × G to signs {−1, 0, 1} that a lane derivation of at most E/H·s^360 steps derives from the exterior bits at the elements of R, the bits of j and the guesses of the own lane. Then some prepared network g has coeff_g(υ, x, j) = Σ_a Π_(l∈G) φ((x, j, a), l) for every exterior x and every j.

Route. (i) Induction on n: each derived signal is one rule over earlier variables at shifted lanes, so the obeying assignment is unique, as in BooleanCircuitsAndBitArithmetic §3.1. (ii) Give each variable of (i) three rows of a prepared network, with fan-out along cycles of the six directions: the permutations step_δ and the lane shifts carry the arguments of each rule, the sign table of a row enforces its rule, the guesses are free cabling bits, the exterior bits enter through the pin, and the flags read the exponent index. Counting rows: the variables are the two bits of the code of the sign, the elements of R, the dH bits of the lane code, the bits of j, the elements of Γ and at most E/H·s^360 derived variables, and three times their number is at most E·s^400/H, the bound of a prepared network (ArithmeticTensorProductFormulaPartIV §6.3), because |R| and |Γ| are at most E/H·s^360.

This is the lane-parallel form of BooleanCircuitsAndBitArithmetic §§1.5 and 3.1. Slides are steps that neither those sections nor the gate counts of ArithmeticTensorProductFormulaPartIV §3.1 have, so the statement belongs beside BooleanCircuitsAndBitArithmetic §1.5 and is stated here.

*Needs:* BooleanCircuitsAndBitArithmetic §1.5; BooleanCircuitsAndBitArithmetic §3.1; ArithmeticTensorProductFormulaPartIV §1.1; ArithmeticTensorProductFormulaPartIV §3.1; ArithmeticTensorProductFormulaPartIV §6.3.

Locators: OAI26lib Fl/Diag/Slide.lean (laneCode, slide, slide_cost, Slides), Fl/Diag/Clauses.lean (slideMoves, Rule, Obey), Fl/Diag/Net.lean (the one rule per variable and its contraction), Fl/Diag/Compile.lean (compile).

*Status:* definitions; (i), (ii) T2 (Slide.lean read; the other files by statement and docstring).

**Checks.**

- *A rule must not read itself at its own lane.* The rule b(v, l) = ¬b(v, l) has no obeying assignment, and b(v, l) = b(v, l + δ) with δ ≠ 0 of order 2 has two on each orbit {l, l + δ}: a lane derivation reads only earlier signals, so neither rule arises from one.
- *One lane.* For the trivial group G = {0}, slides are identities, and (i) is BooleanCircuitsAndBitArithmetic §3.1.
- *Why the guesses are bounded.* A prepared network has at most E·s^400/H rows, so H·E·s^400/H cells and six cabling bits per cell, and each term of coeff_g is a product of signs: |coeff_g(υ, x, j)| ≤ 2^(6·E·s^400). The constant sign φ ≡ 1 is derived with no step, from constant signals, and Σ_a Π_l φ((x, j, a), l) = 2^(H·|Γ|) is the number of guesses. For |Γ| > 6·E·s^400/H no prepared network has that coefficient, so (ii) is false without its bound on Γ; with |Γ| ≤ E/H·s^360 the count is at most 2^(E·s^360).

### 1.4 The universal test network

For a fast function f at c (ArithmeticTensorProductFormulaPartIV §7.1), an exterior x and a command m, put

    ω_f(x, m) = 2^(e_m) · Σ_z f(t ↦ (setting of m at t, slot σ ↦ fetch(x, z, page of σ, address of m at (t, σ)))),

the sum over the scratches z: the value of the command of ArithmeticTensorProductFormulaPartIV §6.2 with the sensor f in place of the product of the worker over the ticks.

Prove: for every unlaning υ and every fast function f at c there is a prepared network g with g(υ, x) = ε_υ(x) + M(software_υ(x), ω_f(x, ·)) for every exterior x.

Route.
1. *Local sums.* The local function of f has a sign sum with guesses (ArithmeticTensorProductFormulaPartIV §§3.2 and 7.1), so each local sum of f is a signed sum of a judging circuit over guesses.
2. *Dispatch.* A sign map on (exterior, exponent index, guesses) × lanes reads a selector bit broadcast from lane 0. With the selector off it returns 1 exactly when every guess and the exponent index are 0 and the echo holds on its lane; with it on, it runs a trial of the machine on the program software_υ(x): a guessed database, scratch, the public instruction bits of f and the lane's local guesses, checking the equations of the program, the flag, and the lane's share of the instruction on its batch of ticks.
3. *Cost.* The dispatch map has a lane derivation of at most E/H·s^360 steps: the cost rules of ArithmeticTensorProductFormulaPartIV §3.3 and the sorting and batched lookup of ArithmeticTensorProductFormulaPartIV §4.2 on each lane, whose scalar forms are BooleanCircuitsAndBitArithmetic §§8.3, 8.4 and 10.1, with slides for the broadcast and the shifted reads.
4. *Signed count.* Σ_a Π_l of the dispatch map is ε_υ(x) at j = 0 plus the trials at j, and Σ_j 2^j times this is ε_υ(x) + M(software_υ(x), ω_f(x, ·)).
5. *Compile* by 1.3(ii), whose bounds hold here: the guesses on a lane (its column of the database, its share of the scratch, the guesses of the local sign sum, and the selector with the public instruction bits) and the rows R through which the exterior enters, by an injection pin that places the exterior pairs so that each lane reads its rails and its column of the program of 1.2, each number at most E/H·s^360.

*Needs:* §§1.1, 1.2 and 1.3; ArithmeticTensorProductFormulaPartIV §3.2; ArithmeticTensorProductFormulaPartIV §3.3; ArithmeticTensorProductFormulaPartIV §4.2; ArithmeticTensorProductFormulaPartIV §6.1; ArithmeticTensorProductFormulaPartIV §6.2; ArithmeticTensorProductFormulaPartIV §6.3; ArithmeticTensorProductFormulaPartIV §7.1; BooleanCircuitsAndBitArithmetic §8.3; BooleanCircuitsAndBitArithmetic §8.4; BooleanCircuitsAndBitArithmetic §10.1.

Locators: OAI26lib Fl/Diag/Trial.lean (input, weight, Engine, engine, trial, trial_total), Fl/Diag/Dispatch.lean (Guesses, broadcast, echo, echoAll, dispatch, dispatch_cost, dispatch_sum, test_graph).

*Status:* T2 (Dispatch.lean read in its statements and the proofs of dispatch_sum and test_graph; Trial.lean by statement).

**Checks.**

- *The echo alone.* For the fast function with no instruction (a = 0, its one bit string giving none), ω_f = 0, so M(software_υ(x), ω_f(x, ·)) = 0 and g(υ, x) = ε_υ(x): the network computes the echo.
- *Exponents.* The weight 2^(e_m) of ω_f is the weight of the command's value in ArithmeticTensorProductFormulaPartIV §6.2: two commands that differ only in exponents e and e + 1 have ω_f-values in the ratio 2.

### 1.5 The diagonal step

Prove: for every scale c, Feedback(c) and Speed(c) imply Trip(c) (ArithmeticTensorProductFormulaPartIV §§6.4, 7.3 and 7.4). Hence the diagonal class (D) of ArithmeticTensorProductFormulaPartIV §8.1 holds: for every k ≥ 2, indeed for every k, at all large scales of dimension k, Feedback implies that Speed implies Trip.

Route (the library's steps in order).
1. Feedback gives a taggable worker w and an unlaning υ; Speed, at the partition π_c and at w, gives a fast function f and a remainder d with Π_t w(y_t) ≈_(r^5·E) f(y) + d(y), |d| ≤ 2^(E·s^400), and d paid at 2k·E − E/r^100 under the socket view for every choice of settings.
2. 1.4 gives a network g with g(υ, x) = ε_υ(x) + M(software_υ(x), ω_f(x, ·)).
3. Feedback gives a plan p with g(υ, x) ≈_(10·r·E) p(w, x) for every exterior x.
4. 1.1 gives a program a with M(a, w′) = Σ_b w′(m_b) for every w′.
5. For a family ρ of rails, x_ρ = plant_υ(a, ρ) has rails ρ, program a and echo ret(ρ) (1.2).
6. Put S_D(x) = Σ_(b, z) 2^(e of m_b)·D(inputs of m_b on x and z). Then g(υ, x_ρ) = ret(ρ) + S_f(x_ρ), and p(w, x_ρ) = S_D(x_ρ) for D = Π_t w, which is (10·r·E)-close to S_f(x_ρ) + S_d(x_ρ) by the shift and sum rules ArithmeticTensorProductFormulaPartIV §2.1(iii) and (ii) at the intermediate precision r²·E, the exponents being at most r³·E and the summands at most 2^(E/r^1000) in number. Transitivity, ArithmeticTensorProductFormulaPartIV §2.1(v), at r·E < 10·r·E and adding −S_f(x_ρ) (ArithmeticTensorProductFormulaPartIV §2.1(i)) give ret(ρ) ≈_(r·E) S_d(x_ρ).
7. *The trip.* n is the rail length of 1.2, the letters are the 2^n rails, and the function is ρ ↦ S_d(x_ρ). It is bounded by 2^(E·s^500) (ArithmeticTensorProductFormulaPartIV §2.1(vii)). Each summand is the pull-back, along the map that reads the commanded socket chunks from the rails of the poles of their pages, of Speed's paid remainder at the settings of m_b, times a power of 2 (ArithmeticTensorProductFormulaPartIV §5.1, the rule (pull) and (i)); by locality 1.2(iii) the rail view sees at least what that pull-back sees. The support points of the rail view are the poles, within distance 1 of 0, so the rule (mix) over the at most 2^(E/r^1000) summands adds 8k·⌈log₂(their number)⌉ ≤ 8k·E/r^1000, and E/r^500 + 8k·E/r^1000 ≤ E/r^100. So the function is paid at 2k·E − E/r^500 under the rail view.

The statement and the network are the collection's: the device is a diagonal argument, in which a network universal in its input is evaluated at the planted description of the plan returned for it.

*Needs:* §§1.1, 1.2 and 1.4; ArithmeticTensorProductFormulaPartIV §1.1; ArithmeticTensorProductFormulaPartIV §1.2; ArithmeticTensorProductFormulaPartIV §2.1; ArithmeticTensorProductFormulaPartIV §5.1; ArithmeticTensorProductFormulaPartIV §6.1; ArithmeticTensorProductFormulaPartIV §6.2; ArithmeticTensorProductFormulaPartIV §6.4; ArithmeticTensorProductFormulaPartIV §7.2; ArithmeticTensorProductFormulaPartIV §7.3; ArithmeticTensorProductFormulaPartIV §7.4; ArithmeticTensorProductFormulaPartIV §8.1.

Locators: OAI26lib Fl/Diag/Close.lean (echo_plant, rail_radius, reads, observe, observe_eq, samples, observe_price, observe_bound, observe_two, diagonal, diagonalAPI), proved in the collection's Lean development; Fl/Goal.lean (DiagonalAPI); Fl/TripSpec.lean (pole, railView, returnRail, fullPrice, speedSave, tripSave, Speed, Trip).

*Status:* T2 (Close.lean read in full; the other files of Fl/Diag by statement and docstring).

**Checks.**

- *The precisions.* 10·r·E-closeness twice gives r·E-closeness by ArithmeticTensorProductFormulaPartIV §2.1(v), since r·E < 10·r·E; the Check of ArithmeticTensorProductFormulaPartIV §2.1 (0 ≈_1 1/2 ≈_1 1 but not 0 ≈_1 1) shows why the precision must drop.
- *The payment.* k ≤ M ≤ R < r, so 8k·E/r^1000 ≤ E/r^990 and E/r^500 + E/r^990 ≤ 2·E/r^500 ≤ E/r^100. The direct payment of the return rail costs 2k·n ≥ 2k·(E − E/r^900), above 2k·E − E/r^500 (ArithmeticTensorProductFormulaPartIV §7.4, Checks): the trip saves E/r^500 that the direct payment cannot.
- *Every k.* At k = 0 no scale exists, and the diagonal class holds vacuously; the library's instance holds at every k and every scale.

### Examples

The empty plan and the flag (1.1); dimension 1 (1.2); self-reading rules, one lane and the bound on guesses (1.3); the echo alone (1.4); the precisions and the payment (1.5).

### Dependencies

1.1 needs ArithmeticTensorProductFormulaPartIV §1.1, ArithmeticTensorProductFormulaPartIV §3.1, ArithmeticTensorProductFormulaPartIV §3.3, ArithmeticTensorProductFormulaPartIV §6.1, ArithmeticTensorProductFormulaPartIV §6.2 and BooleanCircuitsAndBitArithmetic §3.2. 1.2 needs 1.1, ArithmeticTensorProductFormulaPartIV §1.1, ArithmeticTensorProductFormulaPartIV §6.1, ArithmeticTensorProductFormulaPartIV §6.3, ArithmeticTensorProductFormulaPartIV §7.1 and ArithmeticTensorProductFormulaPartIV §7.2. 1.3 needs BooleanCircuitsAndBitArithmetic §§1.5 and 3.1, ArithmeticTensorProductFormulaPartIV §1.1, ArithmeticTensorProductFormulaPartIV §3.1 and ArithmeticTensorProductFormulaPartIV §6.3. 1.4 needs 1.1, 1.2, 1.3, ArithmeticTensorProductFormulaPartIV §3.2, ArithmeticTensorProductFormulaPartIV §3.3, ArithmeticTensorProductFormulaPartIV §4.2, ArithmeticTensorProductFormulaPartIV §6.1, ArithmeticTensorProductFormulaPartIV §6.2, ArithmeticTensorProductFormulaPartIV §6.3, ArithmeticTensorProductFormulaPartIV §7.1 and BooleanCircuitsAndBitArithmetic §§8.3, 8.4 and 10.1. 1.5 needs 1.1, 1.2, 1.4, ArithmeticTensorProductFormulaPartIV §1.1, ArithmeticTensorProductFormulaPartIV §1.2, ArithmeticTensorProductFormulaPartIV §2.1, ArithmeticTensorProductFormulaPartIV §5.1, ArithmeticTensorProductFormulaPartIV §6.1, ArithmeticTensorProductFormulaPartIV §6.2, ArithmeticTensorProductFormulaPartIV §6.4, ArithmeticTensorProductFormulaPartIV §7.2, ArithmeticTensorProductFormulaPartIV §7.3, ArithmeticTensorProductFormulaPartIV §7.4 and ArithmeticTensorProductFormulaPartIV §8.1.

## Layer 2: the induction on the dimension

### 2.1 The induction step

The collection's induction takes five statements, each a class of its library, here with the sections that state them:
- (L) *the law class*: seventeen statements on dual-test prices, among them their laws, separation, compactness, insertion and change of field (ArithmeticTensorPricesPartII §8.4(a)–(c)), the composition of asymptotic spans (ArithmeticTensorProductFormulaPartIII §5.2(a)), a statement on profiles on the plane over ℂ (ArithmeticTensorPricesPartII §9.0(a)), and the plane: for every number field K some dual-test price over K on ℝ² has d_p = ‖· − ·‖ (ArithmeticTensorPricesPartII §8.4(d) for number fields). This roadmap defines no class: it cites those sections.
- (F), (S), (D), (B): the feedback, speed, diagonal and barrier classes of ArithmeticTensorProductFormulaPartIV §8.1. For k ≥ 1, (F) says that if (F_(k+1)) fails, Large_k(Feedback); for k ≥ 2, (S) says that if (F_(k+1)) fails, Large_k(Speed), (D) that Large_k(Feedback implies (Speed implies Trip)), and (B) that if (F_k) holds, Large_k(Trip fails).

Prove:
- (a′) *Per dimension.* Let k ≥ 1. Suppose that, at this k: if (F_(k+1)) fails then Large_k(Feedback) and Large_k(Speed); Large_k(Feedback implies (Speed implies Trip)); and if (F_k) holds then Large_k(Trip fails). Then (F_k) implies (F_(k+1)).
- (a) Given (F), (S), (D) and (B): for every k ≥ 2, (F_k) implies (F_(k+1)).

Route. (a′) Let (F_k) hold and suppose (F_(k+1)) fails. The four properties hold at all large scales of dimension k, and so does their conjunction (ArithmeticTensorProductFormulaPartIV §1.2(i): the four nested eventualities are filters). As k ≥ 1, some scale of dimension k has the conjunction (ArithmeticTensorProductFormulaPartIV §1.2(ii): choose M, R0, R and dS large in turn and complete the tower). There Feedback and Speed give Trip, which the fourth property excludes. (a) is (a′) at each k ≥ 2, the four hypotheses being (F), (S), (D) and (B) at k.

*Needs:* ArithmeticTensorProductFormulaPartIII §2.1; ArithmeticTensorProductFormulaPartIV §1.2; ArithmeticTensorProductFormulaPartIV §8.1.

Locators: OAI26lib Fl/Induction.lean (step, which uses each class only at k), Fl/Goal.lean (SpeedAPI, DiagonalAPI, BarrierAPI), Fl/Press/FeedbackAPI.lean (FeedbackAPI), Fl/Euc/Frame.lean (Flat), Fl/Scale.lean (Large, Large.and, Large.mono, Large.exists_scale), proved in the collection's Lean development; Transcendence/Schanuel/TensorPrice/Basic.lean (Laws, the law class, with its planar field plane).

*Status:* (a′) T1; (a) T1 given (F), (S), (D) and (B).

**Checks.**

- *Why k ≥ 1.* Large_0(Q) holds for every Q, as no scale has dimension 0 (ArithmeticTensorProductFormulaPartIV §1.2, Checks), so at k = 0 the four hypotheses hold whatever the flats do and the meeting finds no scale; (a′) asks k ≥ 1.

### 2.2 Flats over ℚ in every dimension

Prove:
- (b) Given (F), (S), (D) and (B), and the plane of (L) at K = ℚ (ArithmeticTensorPricesPartII §8.4(d)): (F_k) for every k ≥ 0.
- (c) For every integer k ≥ 0 there is a dual-test price over ℚ on ℝ^k whose wire pseudometric is the Euclidean distance. Hence (F_E) holds for every finite-dimensional real inner product space E (ArithmeticTensorProductFormulaPartIII §2.1(i)), and over every field K′ of characteristic 0 some dual-test price on ℝ^k has the Euclidean distance as wire pseudometric (ArithmeticTensorPricesPartII §8.4(c) along ℚ → K′, which keeps the values at objects over ℚ, among them the wires).

Route. (b) (F_2) is ArithmeticTensorPricesPartII §8.4(d) at K = ℚ, a field of characteristic 0. For k ≥ 2 induct with 2.1(a). For k = 0, 1 pull the planar price back along the isometries x ↦ 0 of ℝ⁰ and x ↦ (x₁, 0) of ℝ¹ into ℝ² (ArithmeticTensorProductFormulaPartIII §2.1(i)). (c) The four classes are theorems, each taking no flat as hypothesis:
- (F) is ArithmeticTensorProductFormulaPartVII §11.1(i), given the strategy class of ArithmeticTensorProductFormulaPartVI §3.8(f), whose instance is ArithmeticTensorProductFormulaPartVI §7.4(iv′) with the meshes of ArithmeticTensorProductFormulaPartV §6.4(e) where a flat fails, the stamp class (ArithmeticTensorProductFormulaPartIV §10.4) and the deployment class (ArithmeticTensorProductFormulaPartIV §9.4, at every scale); the Remark of ArithmeticTensorProductFormulaPartVI §7.1 outlines it.
- (S) is ArithmeticTensorProductFormulaPartVIII §14.2(c), from the box class ArithmeticTensorProductFormulaPartVIII §8.2(c), which ArithmeticTensorProductFormulaPartVIII §10.2(b) gives from the stamp class and the orientation class (ArithmeticTensorProductFormulaPartV §7.3(iii)), with the instances ArithmeticTensorProductFormulaPartVIII §6.3(d) of the pairing class and ArithmeticTensorProductFormulaPartVIII §7.5(e) of the radix class.
- (D) is 1.5.
- (B) is ArithmeticTensorProductFormulaPartV §10.1, from ArithmeticTensorProductFormulaPartIII §7.2(b) at K = ℚ and E = ℝ^k and ArithmeticTensorProductFormulaPartIII §14.1 at t = 1/E with the completions of ℚ.

Then (b) applies, and the consequences follow from ArithmeticTensorProductFormulaPartIII §2.1(i) and ArithmeticTensorPricesPartII §8.4(c). The library brings the terms of (L), (S) and the box class into scope and applies (b); the other classes are the instances named above, so (c) carries no hypothesis. The induction calls (L) only at the plane, its one call of the planar field in Fl; the terms behind (F) and (S) use its other fields.

Remarks.
- (i) After (c) the hypotheses of (F) and (S) are false: they serve as the steps of the contradiction in 2.1(a).
- (ii) The term of (L) assembles the collection's planar chain: transfer laws, the geometry of a price and the metric theorem, the inputs of the diagonal argument of ArithmeticTensorPricesPartII §8.1, the failure of the crossing rule, the block obstruction and the robust bound, as in ArithmeticTensorPricesPartII §§8.1–8.4. ArithmeticTensorPricesPartII §8.1 states those inputs with locators, and PlanarPricesInPositiveCharacteristic §2.4 states them once for both readings, dyadic and modulo m, as the collection proves them; NoPatchRuleByDiagonalization and its later parts plan the routes of these inputs. PlanarPricesInPositiveCharacteristic §4.3, the plane in prime characteristic, is not used here.

The plane is ArithmeticTensorPricesPartII §8.4(d), and PlanarPricesInPositiveCharacteristic §4.3 in prime characteristic; ArithmeticTensorPricesPartII §9.3 records a manuscript's claim of spectral flats in every dimension as unrefereed and unused. (c) for k ≥ 3 is the collection's, and no refereed source states it.

Three inputs of (c) are statements of ArithmeticTensorProductFormulaPartV, the family's part on classes of pseudometrics that exclude a cube: the barrier class (its §10.1), the meshes behind the instance of the strategy class where a flat fails (its §6.4(e)) and the valid frames of the orientation class (its §7.3(iii)). (c) takes them as the route above names them and is stated given them, as its Status says.

*Needs:* §§1.5 and 2.1; ArithmeticTensorProductFormulaPartIII §2.1; ArithmeticTensorProductFormulaPartIII §7.2; ArithmeticTensorProductFormulaPartIII §14.1; ArithmeticTensorPricesPartII §8.4; PlanarPricesInPositiveCharacteristic §2.4; ArithmeticTensorProductFormulaPartIV §1.2; ArithmeticTensorProductFormulaPartIV §8.1; ArithmeticTensorProductFormulaPartIV §9.4; ArithmeticTensorProductFormulaPartIV §10.4; ArithmeticTensorProductFormulaPartVI §3.8; ArithmeticTensorProductFormulaPartVI §7.4; ArithmeticTensorProductFormulaPartVII §11.1; ArithmeticTensorProductFormulaPartVIII §6.3; ArithmeticTensorProductFormulaPartVIII §7.5; ArithmeticTensorProductFormulaPartVIII §8.2; ArithmeticTensorProductFormulaPartVIII §10.2; ArithmeticTensorProductFormulaPartVIII §14.2.

Locators: OAI26lib Fl/Induction.lean (inductionAPI, with the call of the planar field at ℚ), Fl/Spec.lean (API, the class of (c)), Fl/Proof.lean (api, its term), proved in the collection's Lean development; the terms of the classes: Fl/Press/Result.lean (the FeedbackAPI instance, from the strategy class of Fl/Press/Technique.lean with its instance in Fl/Press/Geo/Strategy.lean and the mesh class of Fl/Euc/Mesh.lean with its instance in Fl/Euc/MeshProof.lean, the stamps of Fl/Stamp.lean and deployment, Fl/Deploy/Result.lean), Fl/Speed/Assemble.lean (speedAPI, from the box class of Fl/Speed/BoxSpec.lean with its term in Fl/Speed/Box.lean, which takes pairing, the stamps and the orientation frame of Fl/Euc/Frame.lean with its instance in Fl/Euc/Orientation.lean, and the pairing and radix instances of Fl/Speed/Radix/Pair.lean and Fl/Speed/Radix/Proof.lean), Fl/Diag/Close.lean (diagonalAPI), Fl/Barrier.lean (the BarrierAPI instance); T/Exact/Laws.lean (hwAssembled, the term of the law class).

*Status:* (b) T1 given 2.1(a) and the plane of (L), which is ArithmeticTensorPricesPartII §8.4(d) at K = ℚ; (c) T2 given 1.5, ArithmeticTensorProductFormulaPartV §10.1, ArithmeticTensorProductFormulaPartVII §11.1(i), ArithmeticTensorProductFormulaPartVIII §14.2(c) and ArithmeticTensorPricesPartII §8.4(d), with the planar chain of ArithmeticTensorPricesPartII §§8.1–8.4 beneath the last.

**Checks.**

- *Dimension 0.* On ℝ⁰ the zero function is a dual-test price with wire pseudometric 0, the distance of a point; the pull-back along x ↦ 0 is that price (ArithmeticTensorProductFormulaPartIII §2.1, Checks).
- *Dimension 1.* Along x ↦ (x₁, 0), the wire on q letters between 0 and 3 costs 3·log₂ q in the pull-back, as the Euclidean distance asks.
- *Isometries, not maps.* Pulling back along x ↦ (2x₁, 0) gives wire pseudometric 2|a − b|, which is no flat on ℝ¹: the route uses isometries.

### 2.3 Flats on every real inner product space, over every field of characteristic 0

Prove: let E be a real inner product space of any dimension, complete or not, and K′ a field of characteristic 0. Some dual-test price over K′ on the set of sites E has wire pseudometric d_p(a, b) = ‖a − b‖ for all a, b ∈ E. The consequences of 2.2(c), on finite-dimensional E and on ℝ^k over K′, are its cases.

Route.
1. *Finite sets.* A finite F ⊆ E spans a finite-dimensional subspace V, which is complete (Mathlib `FiniteDimensional.completeSpace`) and so has an orthogonal projection π_V (Mathlib `Submodule.HasOrthogonalProjection.ofCompleteSpace`, `Submodule.starProjection`). By 2.2(c) and ArithmeticTensorProductFormulaPartIII §2.1(i), V carries a flat p_V over ℚ. Its pull-back along π_V (PlanarPricesInPositiveCharacteristic §1.2, API "Pull-backs and multiples") is a dual-test price over ℚ on E with wire pseudometric ‖π_V(a) − π_V(b)‖ = ‖π_V(a − b)‖ ≤ ‖a − b‖ (Mathlib `Submodule.starProjection_norm_le`), with equality on V ⊇ F.
2. *Compactness.* The dual-test prices over ℚ on E with d_p ≤ ‖· − ·‖ form a compact set Z (ArithmeticTensorPricesPartII §8.4(c), with D the distance). For a, b ∈ E the set of p with d_p(a, b) = ‖a − b‖ is closed, the value at the object E_ab(2) being a coordinate of the product topology. Finitely many of these sets meet Z, by step 1 for the finite set of the points named, so all of them meet Z (Mathlib `IsCompact.inter_iInter_nonempty`).
3. *Change of field.* Along the embedding ℚ → K′ (Mathlib `Rat.castHom`), ArithmeticTensorPricesPartII §8.4(c) gives a dual-test price over K′ with the same value at every object over ℚ, among them the wires E_ab(2), whose entries are 0 and 1.

Not decided here: fields of positive characteristic in dimension at least 3. PlanarPricesInPositiveCharacteristic §4.3 gives the plane only, and the barrier of ArithmeticTensorProductFormulaPartV §10.1 is over ℚ, from which no field of positive characteristic is reached by a change of field.

*Needs:* §2.2; ArithmeticTensorProductFormulaPartIII §2.1; ArithmeticTensorPricesPartII §8.4; PlanarPricesInPositiveCharacteristic §1.2; Mathlib `FiniteDimensional.completeSpace`, `Submodule.HasOrthogonalProjection.ofCompleteSpace`, `Submodule.starProjection`, `Submodule.starProjection_norm_le`, `IsCompact.inter_iInter_nonempty`, `Rat.castHom`.

Locators: no declaration of OAI26lib; written here.

*Status:* T1 given 2.2(c).

**Checks.**

- *The projection inequality.* In ℝ² with V the first axis, a = (0, 0) and b = (3, 4) give ‖π_V(a) − π_V(b)‖ = 3 ≤ 5 = ‖a − b‖, so the pulled-back price lies in Z. Equality holds exactly when a − b ∈ V, in particular on the pairs of V: a = (0, 1) and b = (3, 1) lie outside V and give 3 = 3.
- *Why the bound d_p ≤ ‖· − ·‖.* Without it the condition on a finite set does not confine the price: on E = ℝ² with F = {0}, the pull-backs of c times a flat of the line along x ↦ x₂ (PlanarPricesInPositiveCharacteristic §1.2) satisfy the condition on F for every c ≥ 0, with d_p((0, 0), (0, 1)) = c unbounded. Compactness in ArithmeticTensorPricesPartII §8.4(c) needs a bound D on all of E.
- *The zero space.* For E = 0 the zero price is the flat, and the route gives it with V = 0.

### Examples

The meeting at one scale (2.1); dimensions 0 and 1 (2.2); a projection in the plane (2.3).

### Dependencies

2.1 needs ArithmeticTensorProductFormulaPartIII §2.1, ArithmeticTensorProductFormulaPartIV §1.2 and ArithmeticTensorProductFormulaPartIV §8.1. 2.2 needs 1.5, 2.1, ArithmeticTensorProductFormulaPartIII §§2.1, 7.2 and 14.1, ArithmeticTensorPricesPartII §8.4, PlanarPricesInPositiveCharacteristic §2.4, ArithmeticTensorProductFormulaPartIV §1.2, ArithmeticTensorProductFormulaPartIV §8.1, ArithmeticTensorProductFormulaPartIV §9.4, ArithmeticTensorProductFormulaPartIV §10.4, ArithmeticTensorProductFormulaPartVI §3.8, ArithmeticTensorProductFormulaPartVI §7.4, ArithmeticTensorProductFormulaPartVII §11.1 and ArithmeticTensorProductFormulaPartVIII §§6.3, 7.5, 8.2, 10.2 and 14.2. 2.3 needs 2.2, ArithmeticTensorProductFormulaPartIII §2.1, ArithmeticTensorPricesPartII §8.4 and PlanarPricesInPositiveCharacteristic §1.2.

## Layer 3: the arithmetic statements without hypothesis

### 3.1 The arithmetic statements

Prove: let K be a number field and E a finite-dimensional real inner product space with dim E ≥ 1. There is an exact price H on E over K such that for every family k of coefficient fields dense at infinity and every t > 0 a thermal family for (H, k, t) exists (ArithmeticTensorProductFormulaPartIII §1.3(d)); in particular for the completions of K. The collection's statements hold:
- (AP) for every totally complex number field K and every d ≥ 2, some exact price H on ℝ^d over K has a thermal family for (H, the ℂ-family, t) at every t > 0;
- (BAP) for every totally complex K and every E with dim E ≥ 2, some exact price H on E over K has a thermal family for (H, the extended family, t) at every t > 0.

Route. 2.2(c) gives (F_E) and (F_d) for every d; ArithmeticTensorProductFormulaPartIII §15.1(a) gives the first statement, and ArithmeticTensorProductFormulaPartIII §15.2(c) gives (AP) and (BAP) dimension by dimension. The library's two theorems install the term of 2.2(c) as the class of flats and apply its instance of the two statements, where d ≥ 2 enters only as d ≥ 1, dim E ≥ 2 only as dim E ≥ 1, and total complexity only through the density of the ℂ-family and of the extended family at the infinite places. The form for every number field with its completions is no declaration of the library; it is ArithmeticTensorProductFormulaPartIII §15.1(a) with 2.2(c).

For dim E ≤ 2 the statement holds already by ArithmeticTensorProductFormulaPartIII §15.3(d), with the status of the plane. Families that are not dense at infinity, such as the ℂ-family of a field with a real place, are not decided, as there.

Lean: `exists_isExactPrice_forall_isThermalFamily`, the first statement, for every number field K, every E with dim E ≥ 1 and every family dense at infinity.

*Needs:* §2.2; ArithmeticTensorProductFormulaPartIII §1.1; ArithmeticTensorProductFormulaPartIII §1.3; ArithmeticTensorProductFormulaPartIII §15.1; ArithmeticTensorProductFormulaPartIII §15.2.

Locators: OAI26lib T/Arithmetic.lean (arithmetic, extended, arithmeticPrices, bigArithmeticPrices), proved in the collection's Lean development; T/Prices.lean (actual, completion_dense, big_dense, anchor, the TargetAPI instance), T/API.lean (TargetAPI).

*Status:* T2, through 2.2(c) and ArithmeticTensorProductFormulaPartIII §§15.1–15.2.

**Checks.**

- *Real places.* K = ℚ(√2) has two real places; the statement gives thermal families for its completions, while its ℂ-family is not dense at infinity and is not claimed.
- *A totally complex field.* For K = ℚ(i) the ℂ-family is dense at infinity, so (AP) holds at every d ≥ 2 and (BAP) on every E with dim E ≥ 2; on ℝ^1 the first statement still applies, which (AP) does not ask.

### Examples

ℚ(√2) and ℚ(i) (3.1).

### Dependencies

3.1 needs 2.2, ArithmeticTensorProductFormulaPartIII §§1.1, 1.3, 15.1 and 15.2.

## Layer 4: reduction at a nonarchimedean tariff

Prices at a nonarchimedean tariff tend, under dilation of the placement, to exact prices at both ends: near zero over the residue field, near infinity over the field itself. Layer 4 proves this first for local prices on every Euclidean space (4.1), then for prices along any limit datum (4.3), and assembles the two reductions (4.4).

### 4.1 Dilation limits of a local price on a Euclidean space

Prove: let v be a nonarchimedean absolute value on a field A and λ > 0, so that v^λ is again one; let E be a finite-dimensional real inner product space and F a local price for v^λ on E at V₁ (ArithmeticTensorPrices §8.4).
- (i) For every nonzero tensor T over A and placement x, a ↦ F(T; a·x) is convex on [0, ∞), 0·x placing every leg at the origin, and (F(T; a·x) − F(T; 0·x))/a is nondecreasing on a > 0 and bounded in absolute value by Σ_i ‖x_i‖·log₂ q_i, the sum over the legs i of T, of dimension q_i at the point x_i. So it converges at both ends.
- (ii) The statement of ArithmeticTensorPricesPartII §1.3 holds on E: for a commutative ring R, a ring map ι : R → A with v(ι(ρ)) ≤ 1 for all ρ and a surjection j : R → k onto a field with j(ρ) = 0 exactly when v(ι(ρ)) < 1, J(j(T); x) = lim_(a↓0) F(ι(T); a·x)/a defines a local price for the trivial absolute value of k on E at V₁, positively homogeneous and translation invariant, with J(j(T); x) ≤ F(ι(T); x) for every tensor T over R.
- (iii) For every T and x, F⁺(T; x) = lim_(a→∞) F(T; a·x)/a defines a local price for the trivial absolute value of A on E at V₁, positively homogeneous and translation invariant, with F(T; x) ≤ F⁺(T; x) + λ·log₂ max_y v(T_y) for T ≠ 0. So F ≤ F⁺ on tensors whose entries have absolute value at most 1.

Route. V₁ has pair values ‖a − b‖ and V₁(a·S) = a·V₁(S) on E (ArithmeticTensorProductFormula §1.3). (i) Convexity is the API of ArithmeticTensorPricesPartII §1.1 on a real normed space whose width has pair values ‖a − b‖, applied to the affine family a ↦ a·x. F(T; 0·x) = λ·log₂ max_y v(T_y), the value of a tensor with all legs at one site (ArithmeticTensorPrices §9.1), and moving the legs from 0·x to a·x, or back, costs at most a·Σ_i ‖x_i‖·log₂ q_i (ArithmeticTensorPrices §9.2(c)); so the quotient is bounded, and as the slope of a convex function from 0 it is nondecreasing (Mathlib `ConvexOn.monotoneOn_slope_gt`). (ii) The steps of ArithmeticTensorPricesPartII §1.3 at the near end, with (i) in place of its convexity on ℝ², for v^λ, which has the valuation ring of v; translation invariance is ArithmeticTensorPricesPartII §1.2(a) on E. (iii) The same steps at the far end: F(T; a·x)/a = λ·log₂ max_y v(T_y)/a + (the quotient of (i)), the first term tends to 0, and a scalar c adds λ·log₂ v(c)/a, which tends to 0, so F⁺ is invariant under nonzero scalars and monotone under all restrictions; the direct-sum law passes to the limit as soft_(a·w)(a·y) = a·soft_w(y) (ArithmeticTensorPrices §8.1). The inequality is F(T; x) = F(T; 0·x) + (the quotient at a = 1) ≤ F(T; 0·x) + F⁺(T; x).

This statement belongs beside ArithmeticTensorPricesPartII §1.3, which states the near end on ℝ² only; it is stated here at the generality of that section's subject.

Lean: `IsLocalPrice.convexOn_dilate` (i), `IsLocalPrice.exists_nearLimit` (ii) and `IsLocalPrice.exists_farLimit` (iii). There the absolute value v^λ is written as one nonarchimedean absolute value u, so that λ·log₂ v becomes log₂ u; T at the placement a·x is `placeAlong` along x ↦ a·x, legs meeting at one site being grouped; and the limits are stated on real values, the near end tending to −∞ when j(T) = 0 and ι(T) ≠ 0.

*Needs:* ArithmeticTensorProductFormula §1.3; ArithmeticTensorPrices §8.1; ArithmeticTensorPrices §8.4; ArithmeticTensorPrices §9.1; ArithmeticTensorPrices §9.2; ArithmeticTensorPricesPartII §1.1; ArithmeticTensorPricesPartII §1.2; ArithmeticTensorPricesPartII §1.3; Mathlib `ConvexOn.monotoneOn_slope_gt`.

Locators: OAI26lib Transcendence/Arith/Local/Basic.lean (integers, res: the valuation ring and residue field of a norm); T/Cool/Slope.lean (ray, diff, ray_convex, diff_mono, diff_bound, diff_limit), T/Cool/Far.lean (far), on prices at tariffs; ExtendedRiemannHypothesis/Price/Tangent.lean and Residue.lean for the near end on the plane.

*Status:* T1.

**Checks.**

- *Both ends of one matrix.* Take A = ℚ, v = |·|₃, λ = 1, two sites at distance 1, one of them the origin, and T = diag(1, 3). The block family e₀ ⊗ e₀, 3·e₁ ⊗ e₁ gives F(T; a·x) = a·log₂(1 + 3^(−1/a)) at every such local price, and F(T; 0·x) = 0. The quotient is log₂(1 + 3^(−1/a)): ≈ 0.0177 at a = 1/4, ≈ 0.4150 at a = 1 and ≈ 0.9921 at a = 100, nondecreasing between the limits 0 = J(diag(1, 0)) (rank 1) and 1 = F⁺(diag(1, 3)) (rank 2), both below the bound of (i), Σ_i ‖x_i‖·log₂ q_i = 0·log₂ 2 + 1·log₂ 2 = 1, the leg at the origin adding nothing.
- *The far end loses scalars.* F⁺(3·T; x) = F⁺(T; x), while F(3·T; x) = F(T; x) − log₂ 3: the far-end limit is a price for the trivial absolute value.
- *The hypothesis on j is needed.* With R = ℤ and j the reduction onto 𝔽₂, j(3) = 1 although v(3) < 1, and the near-end rate of the scalar 3 is −log₂ 3/a → −∞ (ArithmeticTensorPricesPartII §1.3, Checks).

### 4.2 Lower and upper reductions

Let K be a field with a norm whose distance is ultrametric, O = {x : ‖x‖ ≤ 1} its valuation ring (the valuation subring of Mathlib `NormedField.valuation`), κ = O/𝔪 its residue field (Mathlib `IsLocalRing.ResidueField`) and x ↦ x̄ the residue map on O, extended by x̄ = 0 off O; on O, x̄ = ȳ exactly when ‖x − y‖ < 1. T̄ and ḡ are T and g reduced entrywise.

(a) For a tariff C on K, a *lower reduction* of C consists of a map P ↦ P↓, from prices on Site at C to exact prices on Site over κ, and a map L ↦ L↓, from laws on Site at C to laws at the cold tariff of κ, such that:
1. P↓(V, s; T̄) ≤ P(V, s; T) for every price P, separating view V of a finite X on Site, score s and T : X → K with every ‖T_x‖ ≤ 1;
2. L↓ is exact;
3. ⟨f⟩ under L↓ is ⟨P ↦ f(P↓)⟩ under L, for every real function f of prices at the cold tariff of κ;
4. v_(L↓)(r, ḡ) ≤ v_L(r, g) for every law L, r ∈ ℝ and generator g over K with finitely many rows and entries of norm at most 1 such that g and ḡ are full.

For a tariff C on any field K, an *upper reduction* of C consists of maps P ↦ P↑, to exact prices on Site over K, and L ↦ L↑, to laws at the cold tariff of K, with (2), (3) and:
- (1′) P(V, s; T) ≤ P↑(V, s; T) whenever |T_x| ≤ 1 for the absolute value of C;
- (4′) v_L(r, g) ≤ v_(L↑)(r, g) for every full g with every |g_ix| ≤ 1.

Scores, views, laws, volumes, exact prices and exact laws are those of ArithmeticTensorProductFormula §§3.1–3.3, 5.1, 5.3 and 5.4(c).

Lean: `integers`, `residueField` and `red`; `IsLowerReduction` and `IsUpperReduction`. There views separate and have finite support, s is a score (ArithmeticTensorProductFormula §§3.1 and 3.2), and clause (1) is stated on real values for T̄ ≠ 0: for T̄ = 0 its left side is −∞.

*Needs:* ArithmeticTensorProductFormula §2.1; ArithmeticTensorProductFormula §2.3; ArithmeticTensorProductFormula §3.1; ArithmeticTensorProductFormula §3.2; ArithmeticTensorProductFormula §3.3; ArithmeticTensorProductFormula §5.1; ArithmeticTensorProductFormula §5.3; ArithmeticTensorProductFormula §5.4; Mathlib `NormedField.valuation`, `IsLocalRing.ResidueField`, `IsLocalRing.residue`.

Locators: OAI26lib T/ReductionAPI.lean (Residue, red, red_eq, Lower, Upper, ReductionAPI, lower, upper); Transcendence/Arith/Local/Basic.lean (integers, res).

*Status:* definitions.

**Checks.**

- *The junk value off O.* For ‖x‖ > 1, x̄ = 0; clause (1) asks every ‖T_x‖ ≤ 1, so the junk value never enters it.
- *Trivial norm.* For the trivial norm, O = K, κ = K and x̄ = x. At the cold tariff an exact price P is positively homogeneous, so P(L·a, T)/a = P(L, T) at every a > 0, and the construction of 4.3 gives P↓ = P↑ = P: both reductions are the identity on exact prices.

### 4.3 Limit data and limit prices

Prove: let C be a nonarchimedean tariff with scale λ on a field K, E finite-dimensional and P a price on E at C.
- (i) For a layout L and T ≠ 0, a ↦ P(L·a, T) is convex on ℝ, q(a) = (P(L·a, T) − P(L·0, T))/a is nondecreasing on a > 0 and |q(a)| ≤ Σ_(b ∈ supp L) ‖b‖·ln|X/~_b|, and P(L·0, T) = charge‖T‖_C = λ·ln max_x |T_x|. So q converges at both ends, to its infimum as a ↓ 0 and its supremum as a → ∞, and P(L·a, T)/a = charge‖T‖_C/a + q(a).
- (ii) A *limit datum* consists of a commutative ring R, ring maps i : R → K and j : R → F onto a field F, and an end, a ↓ 0 or a → ∞, at which charge|i(ρ)|/a tends to 0 if j(ρ) ≠ 0 and to −∞ if j(ρ) = 0. Along a limit datum, P(L·a, i∘T)/a tends, at the chosen end, to the end value of q if j∘T ≠ 0 and to −∞ if j∘T = 0. The limit depends only on j∘T, and it is an exact price P_D on E over F; P ↦ P_D is measurable, and pushing laws forward along it gives exact laws L_D with ⟨f⟩ under L_D equal to ⟨P ↦ f(P_D)⟩ under L.

Route. (i) Through the dictionary of ArithmeticTensorProductFormula §2.4, P/ln 2 on dense layouts is a local price for |·|^λ on E at w = V₁, and (i) is 4.1(i) read back; directly: joint convexity at a nonarchimedean tariff (ArithmeticTensorProductFormula §4.4(h), at constant scores) along a ↦ a·id, the slope from 0 (Mathlib `ConvexOn.monotoneOn_slope_gt`), the bound by moving every leg of L to the origin (ArithmeticTensorProductFormula §4.4(g)), and the atom formula (ArithmeticTensorProductFormula §4.1(b)). (ii) charge‖i∘T‖_C/a is the maximum of charge|i(T_x)|/a over x, whose limit is 0 or −∞ as j∘T is nonzero or zero. The laws of an exact price over F pass to the limit: −∞ exactly at 0; additivity; scalars c ≠ 0 free, by a lift ρ with j(ρ) = c, whose charge vanishes in the limit; local matrices lifted entrywise to R, whose charge has a limit at most 0; block families lifted entrywise with 0 lifted to 0, which keeps supports, and the direct-sum law through soft_(a·w)(a·y) = a·soft_w(y) (ArithmeticTensorPrices §8.1); the moving bound; positive homogeneity, as the limit along a·b is b times the limit along a; and translation invariance by ArithmeticTensorProductFormula §4.4(h) at C. The limit along a sequence of a is measurable, and a push-forward of a law along a measurable map is a law (ArithmeticTensorProductFormula §5.4(c)).

*Needs:* §4.1; ArithmeticTensorProductFormula §2.3; ArithmeticTensorProductFormula §2.4; ArithmeticTensorProductFormula §4.1; ArithmeticTensorProductFormula §4.4; ArithmeticTensorProductFormula §5.4; ArithmeticTensorPrices §8.1; Mathlib `ConvexOn.monotoneOn_slope_gt`.

Locators: OAI26lib T/Cool/Slope.lean (ray, diff, ray_convex, diff_mono, diff_bound, diff_limit, decompose, val_diff), T/Cool/Side.lean (Side), T/Cool/Limit.lean (Quench, the limit datum; rate, quoteLim, limit), T/Cool/Price.lean (the exact price of a limit), T/Cool/Law.lean (the pushed-forward law).

*Status:* T2 (Limit.lean and Slope.lean read; Side.lean, Price.lean and Law.lean by statement).

**Checks.**

- *Both ends at one site.* For a layout with every point at the origin, P(L·a, T) = charge‖T‖_C for all a, so q ≡ 0 and the limit price is 0 at nonzero j∘T and −∞ at zero j∘T, the entry size of the trivial absolute value.
- *A non-datum.* For K = ℚ with the 3-adic tariff, R = ℤ, i the inclusion and j the reduction onto 𝔽₂, charge|3|/a = −ln 3/a → −∞ at the near end although j(3) = 1 ≠ 0: no limit datum, and indeed the limit would give the nonzero scalar 1 of 𝔽₂ the value −∞.

### 4.4 The reductions exist

Prove:
- (i) If C is nonarchimedean and its absolute value is the norm of K, a lower reduction of C exists.
- (ii) For every field K and every nonarchimedean tariff C on K, an upper reduction of C exists.
- (iii) *Along every residue datum.* Let C be a nonarchimedean tariff on a field K, R a commutative ring, i : R → K a ring map with |i(ρ)| ≤ 1 for all ρ, for the absolute value of C, and j : R → F a surjection onto a field with j(ρ) = 0 exactly when |i(ρ)| < 1. There are maps P ↦ P↓, to exact prices on Site over F, and L ↦ L↓, to laws at the cold tariff of F, with (2), (3), P↓(V, s; j∘T) ≤ P(V, s; i∘T) for every separating view V, score s and T : X → R, and v_(L↓)(r, j∘g) ≤ v_L(r, i∘g) for every generator g over R with finitely many rows such that i∘g and j∘g are full.

Neither clause says how the reductions are made: the construction, on every finite-dimensional E, takes P↓(L, T̄) to be the limit of P(L·a, T)/a as a ↓ 0 for T over O, and P↑(L, T) its limit as a → ∞.

Route.
1. *(iii), the near end.* (R, i, j, a ↓ 0) is a limit datum (4.3(ii)): if j(ρ) ≠ 0 then |i(ρ)| = 1 and the charge is 0, and if j(ρ) = 0 then |i(ρ)| < 1 and charge|i(ρ)|/a → −∞. Let P↓ be the limit price and L↓ the pushed-forward law. The limit is at most P(L, i∘T): inf q ≤ q(1), and charge‖i∘T‖_C ≤ 0 is 0 when j∘T ≠ 0. The inequality passes to scored prices, since it holds for all layouts and all pairs of tensors related entrywise by a relation closed under products and containing (0, 0) and (1, 1); then to hub prices at every J, to volumes through the limit of ArithmeticTensorProductFormula §7.1(a), and, by monotonicity of averages, to laws.
2. *(i)* is (iii) for R = O, i the inclusion and j the residue map: the hypotheses of (iii) need the absolute value of C to be the norm of K, for which O and κ are defined.
3. *(ii), the far end.* (K, id, id, a → ∞) is a limit datum, as charge|ρ|/a → 0 for ρ ≠ 0. Let P↑ and L↑ be the limit price and law. For |T_x| ≤ 1, charge‖T‖_C ≤ 0 and q(1) ≤ sup q, so P(L, T) ≤ P↑(L, T); scores, volumes and laws as in step 1.

The near end is the residue price of ArithmeticTensorPricesPartII §1.3 and of OAI26RHE Definitions 3.28 and 3.53 (8.4), both at the near end only. The far end and the two reductions, with scores, laws and volumes, are the collection's.

Lean: `exists_isLowerReduction` (i), `exists_isUpperReduction` (ii) and `exists_isReductionAlong` (iii), with `IsReductionAlong` for the maps of (iii).

*Needs:* §§4.2 and 4.3; ArithmeticTensorProductFormula §3.3; ArithmeticTensorProductFormula §4.2; ArithmeticTensorProductFormula §5.3; ArithmeticTensorProductFormula §5.4; ArithmeticTensorProductFormula §7.1.

Locators: OAI26lib T/Reduction.lean (near, val_near, score_near, nearLower, the ReductionAPI instance), proved in the collection's Lean development; T/Cool/Far.lean (Price.v_cross, far, val_far, score_far, farUpper); T/Score/Dominates.lean (sc_pair, the passage to scored prices).

*Status:* (i)–(iii) T2 (ReductionAPI.lean and Reduction.lean read in full, Far.lean in its statements and the proof of farUpper; Dominates.lean by statement).

**Checks.**

- *The norm hypothesis in (i) is needed.* On ℚ with the 3-adic norm (O = ℤ_(3), κ = 𝔽₃), let C be a nonarchimedean tariff of scale λ > 0 whose absolute value is |·|₂. For T = 2 at one point and the score 0, ‖T‖₃ = 1 and T̄ = 2 ≠ 0 in κ, so clause (1) of 4.2(a) would ask P↓(2̄) = 0, the value of a nonzero scalar for an exact price at the cold tariff, to be at most P(2) = λ·ln|2|₂ = −λ·ln 2 < 0. So clause (1) fails at every price P on Site at C, and C has a lower reduction only if it has no price on Site. The construction fails visibly as well: |3|₂ = 1 although 3̄ = 0, so the near-end rate of the scalar 3 is 0, not −∞, and the limit would give 0 ∈ κ a finite value.
- *(1′) on a scalar.* At one point with T = c and |c| ≤ 1, P(c) = λ·ln|c| ≤ 0 = P↑(c) (4.3, Checks); for |c| > 1 the inequality fails, which is why (1′) asks |T_x| ≤ 1.

### Examples

A diagonal matrix at 3 at both ends (4.1); the trivial norm (4.2); one site and a non-datum (4.3); the norm hypothesis and a scalar (4.4).

### Dependencies

4.1 needs ArithmeticTensorProductFormula §1.3, ArithmeticTensorPrices §§8.1, 8.4, 9.1 and 9.2, and ArithmeticTensorPricesPartII §§1.1, 1.2 and 1.3. 4.2 needs ArithmeticTensorProductFormula §§2.1, 2.3, 3.1, 3.2, 3.3, 5.1, 5.3 and 5.4. 4.3 needs 4.1, ArithmeticTensorProductFormula §§2.3, 2.4, 4.1, 4.4 and 5.4 and ArithmeticTensorPrices §8.1. 4.4 needs 4.2, 4.3 and ArithmeticTensorProductFormula §§3.3, 4.2, 5.3, 5.4 and 7.1.

## Layer 5: backings and the strip theorem

The strip theorem bounds the total volume of a product of two generators, restricted to part of its rows, below by what Gram determinants give, up to tag errors. It holds for every price with a backing, a cost bound for arbitrary matrices; nonarchimedean prices and prices compatible with an exact price have one.

### 5.1 Volume rules at every tariff

Prove: let K be a field and C any tariff on K. The following rules of ArithmeticTensorProductFormula hold at C:
- for scored prices, §4.1(a) (the value −∞ exactly at T = 0), the constant scores and single entries of §4.1(b), §4.1(c) (reindexing), §4.2(d) (faces and boxes), §4.2(e) (products, scalars, shifts and comparisons of scores), the three clauses of §4.3(f) (the direct-sum law, the sum bound and copies), §4.4(g) (relocation), §4.5(i) (boundedness over all prices) and §4.5(j) (local matrices);
- for volumes and laws, §7.1(a) (the limit, its monotonicity in J and its bound over all prices), §7.1(b) (isomorphisms, reindexing and determinants), §7.1(c) (shifts and the product rule) and §7.2(d) (labels).

At u = {a}, where W(u) = 0, copies_u is atom_a(X), and the clause on copies is the atom formula of §4.1(b), P(atom_a(X), s; T) = charge‖T‖_(C,s): it too holds at every tariff, from the direct-sum law and single entries.

Route. ArithmeticTensorProductFormula uses fullness of the tariff in one place, its route to the lower bound of the atom formula §4.1(b) through a covector that norms T, which none of these routes takes. Single entries are bounded below by the coordinate functional at the entry, whose operator norm is 1 for either norm of a tariff. Copies follow from the direct-sum law and single entries, the members T_x·e_x forming a block family on u. Reindexing, faces and boxes compare the members of the supremum that defines a scored price, without the atom formula. Boundedness over all prices follows from single entries through boxes below and from relocation to one site and copies there above. Labels follow from the direct-sum law and the sum bound at the hub. The routes are otherwise those of ArithmeticTensorProductFormula. ArithmeticTensorProductFormula states these rules at full tariffs; this section states them at every tariff and belongs beside its §7.1.

*Needs:* ArithmeticTensorProductFormula §4.1; ArithmeticTensorProductFormula §4.2; ArithmeticTensorProductFormula §4.3; ArithmeticTensorProductFormula §4.4; ArithmeticTensorProductFormula §4.5; ArithmeticTensorProductFormula §7.1; ArithmeticTensorProductFormula §7.2.

Locators: OAI26lib T/Score/Base.lean (sc_eq_bot, sc_const, sc_single, sc_box), Reindex.lean (sc_congr, sc_match), Margin.lean (sc_face, sc_shift), Product.lean, Direct.lean (sc_direct, sc_sum_le, ghz_score), Flux.lean and Transfer.lean, and T/Volume/Transport.lean (net_lim, net_ge, vol_bnd, total_bnd), Law.lean (v_product, t_product), Determinant.lean (t_left), Partition.lean (t_split) and Mean.lean: none of these files has a hypothesis that the tariff is full, only that generators are.

*Status:* T2 (the files searched for the hypothesis; Transport.lean, Law.lean and Partition.lean read at the lemmas named, Direct.lean at ghz_score).

**Checks.**

- *A tariff that is not full.* ℝ with its absolute value and the flag on is not full (no isomorphism with ℂ), and it is the tariff of a coefficient field at a real place (ArithmeticTensorProductFormulaPartIII §1.1). There the identity wire wire_a has hub price (√(J² + r²‖a‖²) + c_C)·ln|R|, by the direct-sum law and single entries, so v(wire_a) = 0 (ArithmeticTensorProductFormula §5.3, Checks); and wire_a ⊗ wire_a, with rows R × D, is isomorphic to the identity wire on R × D, so the product rule v(wire_a ⊗ wire_a) = v(wire_a) + v(wire_a) = 0 agrees with it.
- *Single entries at every tariff.* For T = 3·e₁ on two indices with the flag on, ‖T‖_C = 3 for both the ℓ² and the maximum norm, so the single-entry value λ·ln 3 needs no isomorphism with ℂ. For T = (3, 4) the two norms give 5 and 4. Copies at one site u = {a}, where W(u) = 0, give soft_(λ/2)(λ·ln 3, λ·ln 4) = (λ/2)·ln(9 + 16) = λ·ln 5, the ℓ² value, from the direct-sum law and single entries alone; a direct-sum law at width W(u) without c_C would give the maximum λ·ln 4.

### 5.2 Backings

(a) Let C be a tariff on a field K and P a price on E at C. A *backing* of P is a field F, a ring map e : F → K and a price Q on E at the cold tariff of F such that

    P(M, e(A)·T) ≤ P(L, T) + Q(A) + charge‖e(A)‖_op

for all finite X, Y, layouts L of X and M of Y, matrices A ∈ F^(Y×X) (any matrix, not only local ones) and T : X → K, where Q(A) is the price of A read as a tensor on Y × X for the product of the views of M and L (ArithmeticTensorProductFormula §3.2).

(b) Prove:
- (i) at a nonarchimedean tariff every price P has the backing F = K, e = id, Q = P↑, the far-end limit of 4.3 read as a price at the cold tariff of K;
- (ii) for a number field K, an exact price H on E over K, a coefficient field (F′, ι) at a place v and t > 0, every price at C_t compatible with H (ArithmeticTensorProductFormulaPartIII §1.2(c)) has the backing F = K, e = ι, Q = H.

Route. (i) At a nonarchimedean tariff, P(M, AT) ≤ P(L, T) + P(A read as a tensor): tensor T with A, restrict to the box of matching indices and sum the matched leg out. P(A read as a tensor) ≤ P↑(A read as a tensor) + charge‖A‖_C, by 4.3(i) at a = 1, and charge‖A‖_C ≤ charge‖A‖_op. (ii) A read as a tensor bounds the cost of A for H, from L to M, by H(A); the inherited cost of compatibility gives the cost H(A) + t·ln‖ι(A)‖_op for P.

Lean: `IsBacking` and `HasBacking`, for a price on every finite-dimensional E.

*Needs:* §4.3; ArithmeticTensorProductFormula §2.3; ArithmeticTensorProductFormula §3.2; ArithmeticTensorProductFormula §4.2; ArithmeticTensorProductFormulaPartIII §1.1; ArithmeticTensorProductFormulaPartIII §1.2.

Locators: OAI26lib T/Backing/Defs.lean (choi, Backing, dense_choi), T/Backing/Make.lean (far_mass, backing_nonarch, Compatible.backing), proved in the collection's Lean development.

*Status:* definition; (b) T2 (Defs.lean read; Make.lean by statement).

**Checks.**

- *A scalar.* For X = Y a point and A = c ≠ 0, P(c·T) = charge|e(c)| + P(T), Q(c) = 0 at the cold tariff, and charge‖e(c)‖_op = charge|e(c)|: equality. Without the operator-norm term the inequality would fail for |e(c)| > 1.
- *The identity.* For M = L and A the identity of X, the inequality reads P(L, T) ≤ P(L, T) + Q(identity) + 0, which holds because Q ≥ 0 on nonzero tensors at the cold tariff (ArithmeticTensorPrices §9.1, through ArithmeticTensorProductFormula §2.4). A local matrix already costs at most its charge (law (4) of ArithmeticTensorProductFormula §2.3); the backing adds the bound for matrices that are not local.

### 5.3 The strip for one price

Prove: let C be a tariff on a field K, full or not, and P a price on Site at C with a backing. Let I, O, B, D be finite sets, g a full generator with rows I ⊔ O and h a full generator with rows B ⊔ D, both confined to a finite s ⊆ ℝ², h with as many columns as rows and tiled by k ∈ ℕ, and r ∈ ℝ. With t = t_P(r, ·), g_I = g on the rows I and h_B = h on the rows B:

    |B|·t(g) + |D|·t(g_I) + |I|·t(h) + |O|·t(h_B) − 1000·unit_C(r, s)·ln(k + 2)·|I ⊔ O|·|B ⊔ D| ≤ t(g ⊗ h on the rows (I × (B ⊔ D)) ⊔ (O × B)).

As |B|·t(g) + |D|·t(g_I) = |B ⊔ D|·t(g_I) + |B|·(t(g) − t(g_I)), this is the strip inequality of ArithmeticTensorProductFormula §5.4(c) for the law at P.

Route (an outline of the library's steps, with φ = unit_C(r, s)·ln(k + 2)).
1. *Labels.* The prices of the parts of a tensor cut by a label combine by soft maxima; Hölder's inequality for soft maxima with its equality case (ArithmeticTensorPrices §8.6) shows that a label read on part of a configuration earns the difference of widths without error; two-point Gibbs bounds (OnlineConvexOptimization §3.2).
2. *Shores.* Two shores at hub(L) and hub(−J), across which a Boolean label is separated at cost at most 4φ given a backing, the label being copied to a point between them.
3. *Squares.* A full generator with as many columns as rows is a separating view with scores and an invertible matrix; its dual has the inverse transpose and negated scores, its weight σ(h) is Σ scores + λ·ln|det|, and t(h) ≤ σ(h) + |B ⊔ D|·φ, by labels and determinants (5.1).
4. *Teleportation.* A teleportation matrix, applied through the backing, pays the determinant exactly.
5. *The product.* g ⊗ h on the rows of the statement, with one dormant entry standing for the missing rectangle O × D.
6. *Sectors.* Three sectors, cut by the bit of the rows B and an active flag, priced exactly; both shores sent to infinity, the positive one first: |B|·t(g) + |D|·t(g_I) + |I ⊔ O|·σ(h) + |O|·t′(h* on the rows D) − 8φ·|I ⊔ O|·|B ⊔ D| ≤ t(that product), h* the dual of h and t′ the total volume for the price reflected along the axis.
7. *Reversal.* The same for the reversed product bounds t′(h* on the rows D) below by t(h_B) − σ(h) − 8φ·|B ⊔ D|, and with step 3 this gives the statement. If O, B or D is empty, the statement is the product rule of ArithmeticTensorProductFormula §7.1(c) with equality.

The routes use the rules of 5.1, no rule of comparison of generators and no hypothesis that the tariff is full. Backings, the strip inequality and its route are the collection's; no numbered statement of OAI26RHE states them (8.4).

Lean: `satisfiesStrip_totalVolume_of_hasBacking`, with the strip inequality `SatisfiesStrip` for the total volume `totalVolume` of one price, on the rows `stripRows`.

*Needs:* §§5.1 and 5.2; ArithmeticTensorProductFormula §3.3; ArithmeticTensorProductFormula §4.3; ArithmeticTensorProductFormula §5.1; ArithmeticTensorProductFormula §5.2; ArithmeticTensorProductFormula §5.3; ArithmeticTensorProductFormula §5.4; ArithmeticTensorProductFormula §7.1; ArithmeticTensorProductFormula §7.2; ArithmeticTensorPrices §8.1; ArithmeticTensorPrices §8.6; OnlineConvexOptimization §3.2.

Locators: OAI26lib T/Strip/Corner.lean (corner, corner_full, corner_swap, rect, backed), Complement.lean, Intermediate.lean, Archipelago.lean, Soft.lean (boost, lots_conditional), Square.lean, Teleport.lean, Cargo.lean, T/Middle/Copy.lean, proved in the collection's Lean development.

*Status:* T2 (Corner.lean read at backed; Complement.lean, Intermediate.lean and Archipelago.lean in part; the other steps by statement; T/Middle/Path.lean and Anti.lean not read).

**Checks.**

- *Gram determinants.* For real matrices G with independent rows I ⊔ O and H square and invertible with rows B ⊔ D, put t(M) = ln of the volume of the rows of M, the square root of their Gram determinant. Then the left side without its error term equals the right side: the rows I × (B ⊔ D) of G ⊗ H span span(G_I) ⊗ (everything), with volume vol(G_I)^|B⊔D|·|det H|^|I|, and the rows O × B, projected off that span, are (G_O modulo G_I) ⊗ H_B, with volume (vol G/vol G_I)^|B|·vol(H_B)^|O|. For G = [[1, 0], [1, 1]] with I its first row and H = diag(2, 3) with B its first row: the left side is 0 + 0 + ln 6 + ln 2 = ln 12, and the rows (2, 0, 0, 0), (0, 3, 0, 0), (2, 0, 2, 0) have volume 2·3·2 = 12. So the statement says that total volume is at least what Gram determinants give, up to tag errors.
- *Empty rows.* For O = ∅ and D = ∅ the rows are I × B and the statement reads |B|·t(g) + |I|·t(h) − error ≤ t(g ⊗ h), the product rule with equality and a nonnegative error (unit_C ≥ 0).

### 5.4 Good laws and the strip class

Prove:
- (d) a law on Site at a tariff C, each of whose support prices has a backing and whose scored prices of separating views are invariant under translating the view by every e ∈ Site, is good (ArithmeticTensorProductFormula §5.4(c));
- (e) *the strip class*: (i) for every field K and every nonarchimedean tariff C on K, every law on Site at C is good; (ii) for every field K, full tariff C on K and good law L on Site at C, the inequality of 5.3 holds for t = t_L(r, ·) with g, h full and confined to s, now with g, not h, having as many columns as rows and tiled by k.

Route. (d) Average 5.3 over the law, by monotonicity of averages and the boundedness of totals over all prices (5.1, with ArithmeticTensorProductFormula §§5.4(c) and 7.1(a)). (e)(i) (d), with backings by 5.2(b)(i) and translation invariance of scored prices at a nonarchimedean tariff (ArithmeticTensorProductFormula §4.4(h)). (ii) The strip clause of goodness with the factors exchanged: g ⊗ h and h ⊗ g are isomorphic up to a bijection of rows (ArithmeticTensorProductFormula §7.1(b)). (ii) is stated for full tariffs as the library's class states it; its route uses no fullness, since goodness asks none and 5.1 gives ArithmeticTensorProductFormula §7.1(b) at every tariff, and it holds at every tariff.

(e)(i) is the strip theorem that ArithmeticTensorProductFormula §5.4(c) names.

Lean: `Law.isGood_of_hasBacking` (d) and `Law.isGood_of_arch_eq_false` (e)(i), with `Law.TranslationInvariant` and `Law.IsGood`.

*Needs:* §§5.1, 5.2 and 5.3; ArithmeticTensorProductFormula §4.4; ArithmeticTensorProductFormula §5.4; ArithmeticTensorProductFormula §7.1.

Locators: OAI26lib T/Strip.lean (mean_bound, Law.good_of_backing, the StripAPI instance), T/VolAPI.lean (StripAPI, whose clause strip_left asks a full tariff), T/Compare.lean (stripIndex, Law.Good, which asks no fullness of the tariff), proved in the collection's Lean development.

*Status:* (d), (e) T1 from 5.2, 5.3 and ArithmeticTensorProductFormula §§4.4(h), 5.4(c) and 7.1(a)–(b).

**Checks.**

- *The unit.* For r = 1 and s = {(1, 0)}, unit_C(1, s) = w({(0, 0), (1, 0)}) + 3·c_C = 1 at a nonarchimedean tariff, and the error term of the strip is 1000·ln(k + 2)·|I ⊔ O|·|B ⊔ D|.

### Examples

A tariff that is not full (5.1); a scalar (5.2); Gram determinants (5.3); the unit (5.4).

### Dependencies

5.1 needs ArithmeticTensorProductFormula §§4.1, 4.2, 4.3, 4.4, 4.5, 7.1 and 7.2. 5.2 needs 4.3, ArithmeticTensorProductFormula §§2.3, 3.2 and 4.2 and ArithmeticTensorProductFormulaPartIII §§1.1 and 1.2. 5.3 needs 5.1, 5.2, ArithmeticTensorProductFormula §§3.3, 4.3, 5.1, 5.2, 5.3, 5.4, 7.1 and 7.2, ArithmeticTensorPrices §§8.1 and 8.6, and OnlineConvexOptimization §3.2. 5.4 needs 5.1, 5.2, 5.3 and ArithmeticTensorProductFormula §§4.4, 5.4 and 7.1.

## Layer 6: volumes under a thermal family

### 6.1 The laws of a thermal family

Let K be a number field, H an exact price on Site over K, t > 0 and (μ_v) a thermal family for (H, the extended family, t) (ArithmeticTensorProductFormulaPartIII §1.3(d)).

Prove: for every place v there is a law L_v on Site at the tariff of the extended coefficients at v and t (ArithmeticTensorProductFormula §5.4(c)) whose support is that of μ_v and whose average is a linear functional on all real functions of prices that is the integral for μ_v on the bounded μ_v-integrable functions and is ≥ 0 on every bounded function that is ≥ 0 μ_v-almost everywhere. Its averages of bounded measurable functions are their integrals; among them are the scored prices of separating views and the volumes of full generators, whose averages do not depend on the choice of L_v.

Route. Extend the integral from the bounded integrable functions to the bounded functions, positively for the cone of functions ≥ 0 almost everywhere (Mathlib `riesz_extension`, M. Riesz's extension of positive functionals; the bounded functions are dominated by constants), then linearly to all functions, where a law asks no positivity. The support of a regular measure has full measure (Mathlib `MeasureTheory.Measure.support_mem_ae_of_regular`), so monotonicity on the support follows, and bounded convergence for measurable functions is dominated convergence. Scored prices and volumes are bounded over all prices (5.1) and measurable as limits of coordinates.

*Needs:* §5.1; ArithmeticTensorProductFormula §5.4; ArithmeticTensorProductFormulaPartIII §1.3; Mathlib `riesz_extension`, `MeasureTheory.Measure.support`, `MeasureTheory.Measure.support_mem_ae_of_regular`, `MeasureTheory.Measure.Regular`.

Locators: OAI26lib T/Apply/Prob.lean (the law chosen for a regular probability), T/Apply/Transfer.lean (the local laws of a thermal family).

*Status:* T2 (Prob.lean read at the extension; Transfer.lean by statement).

**Checks.**

- *A point mass.* If μ_v is the point mass at a price P₀, every law with these properties averages a bounded function f to f(P₀), and its support is {P₀}.
- *Positivity only where bounded.* The functional may be negative on an unbounded function that is ≥ 0, which no clause of a law forbids; on bounded functions ≥ 0 almost everywhere it is ≥ 0, which monotonicity on the support needs.

### 6.2 Volumes under a thermal family

Prove: with K, H, t, (μ_v) and the laws L_v of 6.1, let R be finite and nonempty, I finite, r ∈ ℝ, S a finite set of places of K containing every infinite place and every place above 2, g a full generator over K with rows R and columns X, confined to a finite s ⊆ ℝ², with |g_ix|_v ≤ 1 at every place v ∉ S, tiled by b : X → I (ArithmeticTensorProductFormula §5.4(c)), w : I → ℝ with Σ_(x∈X) e^(−w(b(x))) ≤ |R|, η > 0, u = s_g + η·(w∘b) (a score) and d > 0. With v_H the volume per row at the law of H, ι_v g the generator with coefficients in the extended coefficients at v and U = |r|·w({0} ∪ s) + (|s| + 2)·t, the unit of ArithmeticTensorProductFormula §5.4(c) with t for c_C:

    −(Σ_(v∈S) n_v)·(2d·(v_H(r, g rescored by u) − v_H(r, g))/η + 20·U·ln|I|) − (t²/d)·ln|X| ≤ Σ_(v∈S) n_v·(v_(L_v)(r, ι_v g) − v_H(r, g)).

In words: the weighted sum over S of local minus exact volumes is bounded below by minus a difference quotient of the exact volume in the score direction w, up to tag errors and (t²/d)·ln|X|.

Route (the library's steps).
1. *Debts.* For views V, W of one finite set and T over K, debt(V, W; T) = (Σ_S n_v)·H°(W, T) − Σ_(v∈S) n_v·⟨P°(V, ι_v T)⟩_(L_v). For T nonzero with |T_x|_v ≤ 1 off S, debt(V, V; T) ≤ 0, by the product inequality of the thermal family, the places off S contributing at most 0 by compatibility.
2. *A Walsh gate.* Two bits at points a, b gain a third bit at the midpoint with the sign (−1)^((x₁+x₂)·x₃) (BooleanFunctionAnalysis §1.1). Its matrix has entries 0 and ±1, one nonzero entry in each row, so the image of a tensor has, up to sign, the entries of the tensor and stays integral at the places off S. A decoder to the same bits at exchanged points, with entries 0 and ±1/2, is a left inverse of the gate in characteristic 0 and is applied only under the exact price H. At the places above 2 the sign matrix on a half segment costs at most soft_(d/2)(0, −t·ln 2) ≤ (d − t + t²/d)·(ln 2)/2, from cosh z ≤ e^(z²/2) (Mathlib `Real.cosh_le_exp_half_sq`). The coupons t/2 at the infinite places and −t + t²/d above 2 sum over S to −t/2 + t²/d, since the weights of the places above one place of ℚ sum to 1 (ArithmeticTensorPrices §2.2).
3. *Exchanges.* Exchanging a family of bit pairs across segments of length d raises the debt by at most fare·|I|·ln 2, with fare = 2d·Σ_S n_v − t/2 + t²/d; by copies on a grid and a limit, moving every point by 2δ with ‖δ‖ = d does the same; by binary codes of rectangular views, the debt between fronts at a and a + 2δ is at most fare·max(ln of the numbers of rows and of columns).
4. *Types.* In the n-th tensor power the sector of one type of tile labels comes within n·ε of n times the hub price, the types being few (a type is a vector of |I| counts between 0 and n, so there are at most (n + 1)^|I| of them), and the hypothesis on w, with the bound for the probability of a type class (LargeDeviations §6.1), bounds the number of words of a type; moving the hub by 2d gives the inequality at hub heights J and J + 2d.
5. Let J → ∞.

The inequality and its route are the collection's; no numbered statement of OAI26RHE states them (8.4).

*Needs:* §6.1; ArithmeticTensorProductFormula §1.3; ArithmeticTensorProductFormula §3.3; ArithmeticTensorProductFormula §4.3; ArithmeticTensorProductFormula §4.4; ArithmeticTensorProductFormula §4.5; ArithmeticTensorProductFormula §5.3; ArithmeticTensorProductFormula §5.4; ArithmeticTensorProductFormula §6.2; ArithmeticTensorProductFormula §7.1; ArithmeticTensorProductFormulaPartIII §1.1; ArithmeticTensorProductFormulaPartIII §1.2; ArithmeticTensorProductFormulaPartIII §1.3; ArithmeticTensorPrices §2.2; LargeDeviations §6.1; BooleanFunctionAnalysis §1.1; Mathlib `Real.cosh_le_exp_half_sq`.

Locators: OAI26lib T/Bridge/PF.lean (Thermal.paid, cold_two, Thermal.pf), proved in the collection's Lean development, for every number field K; T/Bridge/Debt.lean, Gate.lean, Rebate.lean, Packet.lean, Array.lean, Rectangle.lean, Compress.lean, Sector.lean, Hub.lean.

*Status:* T2 (PF.lean read in full; Debt.lean, Packet.lean, Hub.lean, Rebate.lean and Gate.lean in part; the other steps by statement).

**Checks.**

- *The coupon above 2.* At d = t = 1, soft_(1/2)(0, −ln 2) = (1/2)·ln(1 + 1/4) ≈ 0.111572, below the bound (1 − 1 + 1)·(ln 2)/2 ≈ 0.346574.
- *The coupons sum.* Over K = ℚ(i) with S its complex place and its place above 2, each of weight 1, the coupons are t/2 and −t + t²/d, with sum −t/2 + t²/d, as step 2 says.
- *No score direction.* For w ≡ 0 and |X| ≤ |R|, u = s_g and the difference quotient vanishes: the statement bounds Σ_S n_v·(v_(L_v) − v_H) below by −(Σ_S n_v)·20·U·ln|I| − (t²/d)·ln|X|, which for |I| = 1 is −(t²/d)·ln|X|.

### Examples

A point mass (6.1); the coupons over ℚ(i) and the score direction 0 (6.2).

### Dependencies

6.1 needs 5.1, ArithmeticTensorProductFormula §5.4 and ArithmeticTensorProductFormulaPartIII §1.3. 6.2 needs 6.1, ArithmeticTensorProductFormula §§1.3, 3.3, 4.3, 4.4, 4.5, 5.3, 5.4, 6.2 and 7.1, ArithmeticTensorProductFormulaPartIII §§1.1, 1.2 and 1.3, ArithmeticTensorPrices §2.2, LargeDeviations §6.1 and BooleanFunctionAnalysis §1.1.

## Layer 7: systems and the collection's interfaces

### 7.1 Systems

(a) A *system* over a number field K consists of an exact price H on Site over K and, for every place v and t > 0, a law L_(v,t) on Site at the tariff of the extended coefficients at v and t, such that:
- (good) every L_(v,t) is good (ArithmeticTensorProductFormula §5.4(c));
- (finite places) at finite v, every P in the support of L_(v,t) has P(V, s; ι_v∘T) ≤ H(V, s; T) for separating views V, scores s and T over K with every |T_x|_v ≤ 1, and v_(L(v,t))(r, ι_v g) ≤ v_H(r, g) for full g over K with every |g_ix|_v ≤ 1;
- (infinite places) at infinite v, v_(L(v,t))(r, ι_v g) − v_H(r, g) ≤ v_(L(v,t))(r, collapse of ι_v g) for full g, the collapse having scores 0 and all points at 0 (ArithmeticTensorProductFormula §5.1);
- (volumes) the inequality of 6.2 for the laws L_(v,t);
- (realised) for every t > 0 some thermal family (μ_v) for (H, the extended family, t) matches the laws: the support of L_(v,t) is that of μ_v, its averages of bounded μ_v-integrable functions are the integrals, and scored prices of separating views and volumes of full generators are bounded and μ_v-integrable.

*Needs:* §6.2; ArithmeticTensorProductFormula §3.3; ArithmeticTensorProductFormula §5.1; ArithmeticTensorProductFormula §5.3; ArithmeticTensorProductFormula §5.4; ArithmeticTensorProductFormulaPartIII §1.1; ArithmeticTensorProductFormulaPartIII §1.3.

Locators: OAI26lib T/System.lean (Admissible, MatchesMeasure, System).

*Status:* definition.

**Checks.**

- *(finite places) at one element.* For the layout of a one-element set and a scalar c ∈ K with |c|_v ≤ 1, every price at the tariff of scale t gives t·ln|c|_v by law (3) of ArithmeticTensorProductFormula §2.3, and H gives 0 at the cold tariff, so the clause reads t·ln|c|_v ≤ 0; for |c|_v > 1 it would fail, which is why the clause asks |T_x|_v ≤ 1.

### 7.2 Systems exist

(b) Prove: for every totally complex number field K a system over K exists.

Route. (BAP) of 3.1 at E = Site, of dimension 3, gives H and, for each t, a thermal family (μ_v); L_(v,t) is the law of 6.1 for μ_v.
- (good): 5.4(d), with backings by 5.2(b)(ii) on the supports, which are compatible with H, and translation invariance by stationarity.
- (finite places): the upper bound of compatibility, ln‖T‖_v ≤ 0, and its form for volumes.
- (infinite places): a bound by the collapsed generator, using that the extended coefficients are dense at the infinite places; here total complexity is used.
- (volumes): 6.2.
- (realised): a regular probability defines a law that matches it (6.1).

Systems over number fields that are not totally complex are not decided here: total complexity enters through the density of the extended family at the infinite places (ArithmeticTensorProductFormulaPartIII §1.1).

*Needs:* §§3.1, 5.2, 5.4, 6.1, 6.2 and 7.1; ArithmeticTensorProductFormula §7.3; ArithmeticTensorProductFormulaPartIII §1.1; ArithmeticTensorProductFormulaPartIII §1.2; ArithmeticTensorProductFormulaPartIII §1.3.

Locators: OAI26lib T/Proof.lean (make, systems), proved in the collection's Lean development; T/System.lean (SystemAPI, system); T/Apply/Transfer.lean, Coarse.lean, Arch.lean and Prob.lean.

*Status:* T2, through 3.1 and 5.2–6.2 (the fields of make read; the lemmas of T/Apply by statement; T/Apply/Normalize.lean not opened).

**Checks.**

- *ℚ(i).* ℚ(i) is totally complex, so it has a system; its one infinite place is complex, of weight 1.
- *(infinite places) at the identity wire.* For g = wire_0 the collapse is wire_0, of volume 0 (ArithmeticTensorProductFormula §7.3(j), Checks), and the clause reads v_(L)(r, wire_0) − v_H(r, wire_0) ≤ 0, that is 0 ≤ 0.

### 7.3 The collection's bundle of interfaces

(c) Prove: the following hold together: (AP) and (BAP) (3.1); 7.2(b); the width rules (ArithmeticTensorProductFormula §1.3); the rules of scored prices (ArithmeticTensorProductFormula §§4.1–4.6); the comparison rules (ArithmeticTensorProductFormula §6.2); the volume rules (ArithmeticTensorProductFormula §§7.1–7.5); the strip class (5.4(e)); the reduction class (4.4(i)–(ii)); and the fee rules (ArithmeticTensorProductFormula §§8.1–8.2).

Route. One statement per clause: 3.1, 7.2, 4.4, 5.4(e) and the sections of ArithmeticTensorProductFormula named.

The bundle's term is named outside T in the collection's development of the Birch and Swinnerton-Dyer formula (BSD/RADCOM/Join/Part02.lean), whose files take from it the classes of the two arithmetic statements, of widths, scored prices, comparison, volumes and strips, and not those of systems, of reductions or of fees. Of the strip class only (e)(i) is used there, to translate volumes at the cold tariff (BSD/RADCOM/C02/Sep/CrossUpper.lean), and systems, the reduction class and the volume inequality of Layer 6 have no use outside T.

*Needs:* §§3.1, 4.4, 5.4 and 7.2; ArithmeticTensorProductFormula §1.3; ArithmeticTensorProductFormula §4.1; ArithmeticTensorProductFormula §4.2; ArithmeticTensorProductFormula §4.3; ArithmeticTensorProductFormula §4.4; ArithmeticTensorProductFormula §4.5; ArithmeticTensorProductFormula §4.6; ArithmeticTensorProductFormula §6.2; ArithmeticTensorProductFormula §7.1; ArithmeticTensorProductFormula §7.2; ArithmeticTensorProductFormula §7.3; ArithmeticTensorProductFormula §7.4; ArithmeticTensorProductFormula §7.5; ArithmeticTensorProductFormula §8.1; ArithmeticTensorProductFormula §8.2.

Locators: OAI26lib T/Proof.lean (api), T/API.lean (TargetAPI, API), proved in the collection's Lean development; BSD/RADCOM/Join/Part02.lean and Part03.lean, BSD/RADCOM/C02/Sep/CrossUpper.lean (the consumers).

*Status:* T2, through 7.2, 3.1, 4.4 and 5.4 and ArithmeticTensorProductFormula §§1.3, 4.1–4.6, 6.2, 7.1–7.5 and 8.1–8.2.

### Examples

ℚ(i) and the identity wire (7.2).

### Dependencies

7.1 needs 6.2, ArithmeticTensorProductFormula §§3.3, 5.1, 5.3 and 5.4 and ArithmeticTensorProductFormulaPartIII §§1.1 and 1.3. 7.2 needs 3.1, 5.2, 5.4, 6.1, 6.2, 7.1, ArithmeticTensorProductFormula §7.3 and ArithmeticTensorProductFormulaPartIII §§1.1, 1.2 and 1.3. 7.3 needs 3.1, 4.4, 5.4, 7.2 and ArithmeticTensorProductFormula §§1.3, 4.1, 4.2, 4.3, 4.4, 4.5, 4.6, 6.2, 7.1, 7.2, 7.3, 7.4, 7.5, 8.1 and 8.2.

## Layer 8: what the manuscripts state

### 8.1 Euclidean flats in the manuscript on arithmetic tensor geometry

(a) ATG states, as its Theorem 5.8 (Euclidean flats for modular comparison, p. 16), that for every positive integer d there is a modular spectral d-flat: ℝ^d with values on every finite placement of tensors over ℚ that are spectral points monotone for its comparison with a divisible and a small error (its Definition 5.1, p. 12), a binary wire between two points having their distance as value. Its Sections 9–15 prove it by induction from the line (its Proposition 5.7, p. 15): if a k-flat exists and none of dimension k + 1, the uniform obstruction to the corners of a (k + 1)-cube, compression, tagged permutations and routing give a dyadic approximation of the identity on the coordinate rails against its Corollary 8.5 (opposite coordinate terminals, p. 33). OAI26RHE takes a rational modular d-flat for each d from that theorem (its Section 3.2.2, p. 141).

Differences from Layers 1–2, one line each:
- dual-test prices over ℚ (ArithmeticTensorPricesPartII §8.4), not modular spectral functionals;
- the base is the plane (ArithmeticTensorPricesPartII §8.4(d)) with steps from k = 2 and dimensions 0 and 1 by restriction, not the line with a first step by a rank bound;
- the bound violated is the barrier of ArithmeticTensorProductFormulaPartV §10.1 (thermal families in dimension k over ℚ at the places ∞ and 2, magnitudes up to 2^(E·s^500), no bound on denominators), not Corollary 8.5;
- the trip is priced by certificates of an upper price, sound for every exact price (ArithmeticTensorProductFormulaPartIV §5.2), where the manuscript bounds the supremum over the ordinary systems on the whole k-flat;
- the step is k → k + 1 for every k ≥ 2, by a contradiction at one scale, not at a first missing dimension;
- one tower of explicit parameters and four nested "for all large", not asymptotics in a parameter with o(·);
- its Section 15.4 (pp. 72–73) describes the last step as self-application, as in Kleene's recursion theorem, and gives the controller its own program as a read-only input, fixed after the program is written; the library states no fixed point: its test network is universal in its input and is evaluated at the planted description of the plan returned for it (1.5);
- z-closeness on single rationals with one exponent, not two error rates on tensor powers;
- its Corollary 5.9 (invariant functionals on Hilbert space, p. 16) is no statement of the library's files; 2.3 is this roadmap's statement on every real inner product space, for dual-test prices.

*Needs:* §§1.5, 2.2 and 2.3; ArithmeticTensorProductFormulaPartIV §5.2; ArithmeticTensorPricesPartII §8.4.

Locators: ATG Definition 5.1 (p. 12), Proposition 5.7 (p. 15), Theorem 5.8 and Corollary 5.9 (p. 16), Corollary 8.5 (p. 33), Section 9 (p. 34), Section 15.4 (pp. 72–73); OAI26RHE Section 3.2.2 (p. 141).

*Status:* the manuscript states; the comparisons are T1.

### 8.2 The arithmetic tensor product formula of the manuscript on the Riemann hypothesis

(b) OAI26RHE states, as its Theorem 3.5 (Arithmetic tensor product formula, p. 114), that for a number field K ⊂ ℚ̄ with an embedding into ℂ_p inducing each finite place v there exist a geometric tensor functional H over ℚ̄ and, for every finite v and integer t ≥ 1, tensor functionals P_(v,t) of scale 1/t over a common dense subfield of ℂ_p with a fixed average, a positive normalised linear functional, on placements in a Euclidean base times countably many tripods (its Definition 3.1, p. 113), such that:
1. values are finite on nonzero tensors and −∞ at 0, additive, unchanged by grouping legs and jointly convex in the positions of the legs within one apartment; H is homogeneous of degree one and monotone under restriction; each P_(v,t) is monotone under integral restriction, a scalar c adding ln|c|_v/t;
2. direct sums at the Gaussian width w(S), and a sum of m terms at most the largest value plus O_S(ln m), uniformly;
3. P_(v,t) ≤ H on tensors over K integral at v, and Σ_(v∈S_f) n_v·(H(T) − E P_(v,t)(T)) ≤ t⁻¹·Σ_(σ|∞) n_σ·ln‖σT‖₂ for every nonzero T over K and every finite set S_f of finite places containing those where T is not integral.

Against 3.1 and 7.1–7.2, clause by clause:
- one H over K for each K (totally complex in (BAP)), not over ℚ̄; placements in E with dim E ≥ 2, no tripods; laws at every place, the infinite ones included, for every real t > 0 at scale t (its 1/t), regular probabilities on compact spaces of prices, with coefficients an algebraic closure of K_v with its spectral norm and no embedding into ℂ_p;
- (1) is laws (1)–(4) of ArithmeticTensorProductFormula §2.3, legs being grouped at their points by layouts (ArithmeticTensorProductFormula §2.2), joint convexity being ArithmeticTensorProductFormula §4.4(h) for H and at the finite places and absent at the infinite ones, H also translation invariant;
- (2) is law (5) and ArithmeticTensorProductFormula §4.3(f);
- (3): at the finite places the upper bound of compatibility gives P ≤ H on integral T, and the product inequality of ArithmeticTensorProductFormulaPartIII §1.3(d), clause 6, with the upper bound at the infinite places and at the finite places off S_f, gives its inequality;
- goodness, the volume inequality of 6.2 and the clauses on volumes of 7.1(a) have no clause in its Theorem 3.5.

*Needs:* §§3.1, 6.2 and 7.1; ArithmeticTensorProductFormula §2.2; ArithmeticTensorProductFormula §2.3; ArithmeticTensorProductFormula §4.3; ArithmeticTensorProductFormula §4.4; ArithmeticTensorProductFormulaPartIII §1.3.

Locators: OAI26RHE Definition 3.1 (p. 113), Theorem 3.5 (p. 114).

*Status:* the manuscript states; the comparisons are T1.

### 8.3 Adelic comparison and the Euclidean product formula without a flat

(c) ACT Theorem A.1 (p. 6) and OAI26RHE Theorem 3.27 (Euclidean product formula, p. 125) compare clause by clause with the arithmetic statements as in ArithmeticTensorProductFormulaPartIII §§16.1 and 16.2, now without the hypothesis of a flat (3.1).

*Needs:* §3.1; ArithmeticTensorProductFormulaPartIII §16.1; ArithmeticTensorProductFormulaPartIII §16.2.

Locators: ACT Theorem A.1 (p. 6); OAI26RHE Theorem 3.27 (p. 125).

*Status:* the manuscripts state; the comparisons are T1.

### 8.4 Residue functionals, pressure systems and the searches of chapter 3

(d) OAI26RHE states, in its Definitions 3.28 (Residue functional, p. 125) and 3.53 (The induced tensor functional on the residue field, p. 175), the near end of Layer 4: P_res(T̄; x) = lim_(r↓0) P(T; r·x)/r for a locally integral lift, independent of the lift, homogeneous, with P_res ≤ P, by the right derivative, convexity and the sum estimate.
- Against 4.4: the library has every nonarchimedean tariff, every E, scored prices, laws and volumes, and the far end; the manuscript's assertions that the residue functional has the same convexity, distance and width, and that every place above p occurs on the support, are not in the library's statement.
- The nearest printed notion to a system of 7.1 is its Definition 3.22 (Pressure system, p. 121), which fixes, for all configurations at once, the data that its Theorem 3.5 provides and the ultrafilters of its later limits; a system has no ultrafilters, and its clauses (good) and (volumes) are no part of that definition.
- Its chapter 3 (pp. 112–308) uses the word "strip" only in other senses (stripping a scale, strips of a box or about hyperplanes, the open strip of a zeta function), and has no backing, no Walsh matrix and no limit of P(T; r·x)/r as r → ∞ (its Section 3.2.1.2, p. 126, takes both limits of the width quotient W(tP)/t of a polytope), and, in its Section 3.10 (p. 301; Definition 3.151 and Lemma 3.152, p. 304), no bound for a product restricted to part of its rows: no numbered statement for backings, the strip theorem, the far end of Layer 4 or 6.2. Its chapter 4, not compared here, exchanges two coordinates through a Walsh change of basis (its Section 4.47, pp. 462–463).

*Needs:* §§4.4, 5.3, 6.2 and 7.1.

Locators: OAI26RHE Definition 3.22 (p. 121), Definitions 3.28 (p. 125) and 3.53 (p. 175), Section 3.2.1.2 (p. 126), Section 3.10 (p. 301), Definition 3.151 and Lemma 3.152 (p. 304), Section 4.47 (pp. 462–463).

*Status:* the manuscript states; the comparisons are T1.

### Examples

None beyond the comparisons.

### Dependencies

8.1 needs 1.5, 2.2, 2.3, ArithmeticTensorProductFormulaPartIV §5.2 and ArithmeticTensorPricesPartII §8.4. 8.2 needs 3.1, 6.2, 7.1, ArithmeticTensorProductFormula §§2.2, 2.3, 4.3 and 4.4 and ArithmeticTensorProductFormulaPartIII §1.3. 8.3 needs 3.1 and ArithmeticTensorProductFormulaPartIII §§16.1 and 16.2. 8.4 needs 4.4, 5.3, 6.2 and 7.1.

## Downstream consumers

- ArithmeticTensorProductFormulaPartX, the family's last planned part, uses 2.2(c), flats over ℚ on every ℝ^k, for its Euclidean base and the theorem on stars that it states, and names the route of 2.2(b) for the planar statement under the induction.
- The earlier parts of the family name this roadmap in prose only, as forward pointers: ArithmeticTensorProductFormulaPartIV for the routes of its diagonal class and of the induction step, ArithmeticTensorProductFormulaPartV for its remark that the class hypotheses fail once flats exist, ArithmeticTensorProductFormulaPartVI for the account of how the press uses the failure of a flat, ArithmeticTensorProductFormulaPartVII for what each form of its feedback class gives, and ArithmeticTensorProductFormulaPartVIII for its remarks on the instances of its classes.
- GaussianModelsFromPlanarPrices defines its E-flats over every field and on every real inner product space, in its section on flats, and builds them in the plane. GaussianModelsFromPlanarPrices §3.1(a) reads E-flats as ln 2 times the price systems on E with the distance of E, and PlanarPricesInPositiveCharacteristic §1.2(b) turns a dual-test price into a price system on its sites with the wire pseudometric (the passage ArithmeticTensorProductFormulaPartIII Conventions describe); through these, 2.3 gives E-flats on every real inner product space over every field of characteristic 0.
- Outside the tree, the collection's development of the Birch and Swinnerton-Dyer formula installs the bundle of 7.3; the end-goal roadmaps named in the Summary take the collection's statements as named inputs.

## Scope and ownership

Owned here:
- the diagonal step at every scale, with programs, loading, planting, lane-parallel derivations with slides and their compilation, and the universal test network (Layer 1);
- the induction step per dimension and in class form, flats over ℚ in every dimension, and flats on every real inner product space over every field of characteristic 0 (Layer 2);
- the arithmetic statements without hypothesis (Layer 3);
- dilation limits of local prices on every Euclidean space at both ends, limit data and limit prices, and the lower and upper reductions along every residue datum (Layer 4);
- the volume rules at every tariff, backings, the strip inequality for one price, good laws from backings and the strip class (Layer 5);
- the laws of a thermal family and the volume inequality under it (Layer 6);
- systems, their existence for totally complex fields and the collection's bundle of interfaces (Layer 7);
- the comparison with the manuscripts (Layer 8).

Sections owned here that belong beside a section of another roadmap:
- 1.3, lane-parallel derivations, beside BooleanCircuitsAndBitArithmetic §1.5;
- 4.1, dilation limits of a local price on a Euclidean space, beside ArithmeticTensorPricesPartII §1.3;
- 5.1, volume rules at every tariff, beside ArithmeticTensorProductFormula §7.1.

Section this roadmap adds to ArithmeticTensorPrices, at the end of its Layer 8: ArithmeticTensorPrices §8.6, Hölder's inequality for soft maxima, listed under the supplier contracts below.

Owned elsewhere and not restated:
- ArithmeticTensorProductFormula: the Gaussian width (§§1.1–1.3), tariffs, layouts, prices and exact prices (§§2.1–2.4), views, scores and scored prices (§§3.1–3.3), the rules of scored prices (Layer 4), generators, hub prices, volumes, laws, good laws and the unit (§§5.1–5.4), comparison (Layer 6), the volume rules at full tariffs (Layer 7) and fees (Layer 8);
- ArithmeticTensorProductFormulaPartIII: coefficient fields, compatible prices, thermal families, (AP) and (BAP) as statements (§§1.1–1.3), flats and their pull-backs (§2.1), the composition of spans (§5.2), anchors from flats (§7.2), thermal families from an anchor (§14.1), the arithmetic statements given flats (§§15.1–15.3) and their comparison with the manuscripts (§§16.1–16.2);
- ArithmeticTensorProductFormulaPartIV: scales and largeness, closeness, circuits, sorting and lookup, paid functions, the objects at a scale, Feedback, fast functions, Speed, rail views, the return rail, Trip, the four classes as statements, deployment and the stamp class;
- the proofs of the barrier, feedback and speed classes, planned in ArithmeticTensorProductFormulaPartV §10.1, ArithmeticTensorProductFormulaPartVII §11.1 and ArithmeticTensorProductFormulaPartVIII §14.2, with the strategies, meshes and frames of ArithmeticTensorProductFormulaPartVI and ArithmeticTensorProductFormulaPartV behind them;
- ArithmeticTensorPricesPartII: joint convexity, translation invariance and residue prices (§§1.1–1.3), the inputs of the diagonal argument (§8.1), dual-test prices with their laws, compactness, insertion, change of field and the plane (§8.4), profiles (§9.0) and the manuscript's claim of spectral flats (§9.3);
- PlanarPricesInPositiveCharacteristic: pull-backs of dual-test prices (§1.2), the inputs in both readings (§2.4) and the plane in prime characteristic (§4.3);
- BooleanCircuitsAndBitArithmetic: derivations (§1.5), the gate equations (§§3.1–3.2), the bitonic networks (§§8.3–8.4) and batched lookup (§10.1);
- ArithmeticTensorPrices: weights of places (§2.2), soft maxima (§8.1), local prices (§8.4) and their laws (§§9.1–9.2); LargeDeviations: types (§6.1); OnlineConvexOptimization: Gibbs bounds (§3.2); BooleanFunctionAnalysis: Walsh characters (§1.1).

Not here:
- modular comparison, modular prices of site sets and scenes, the Euclidean base, stars and modular prices on products of tripods, which this roadmap does not treat and which the family plans in ArithmeticTensorProductFormulaPartX;
- flats over fields of positive characteristic in dimension at least 3, and systems over number fields that are not totally complex, which this roadmap does not decide.

## Exact supplier contracts

### From Mathlib

- `EuclideanSpace`: ℝ^k (Conventions).
- `Filter.atTop`, `Filter.Eventually`, `Filter.Eventually.and`, `Filter.Eventually.mono`: largeness, through ArithmeticTensorProductFormulaPartIV §1.2 (2.1).
- `ConvexOn.monotoneOn_slope_gt`: the slope of a convex function from a point is nondecreasing to its right (4.1, 4.3).
- `NormedField.valuation`, `IsLocalRing.ResidueField`, `IsLocalRing.residue`: the valuation ring of a norm, its residue field and residue map (4.2).
- `FiniteDimensional.completeSpace`, `Submodule.HasOrthogonalProjection.ofCompleteSpace`, `Submodule.starProjection`, `Submodule.starProjection_norm_le`: orthogonal projections onto finite-dimensional subspaces, of operator norm at most 1 (2.3).
- `IsCompact.inter_iInter_nonempty`: the finite intersection property in a compact set (2.3).
- `Rat.castHom`: the embedding of ℚ in a field of characteristic 0 (2.3).
- `riesz_extension`, `MeasureTheory.Measure.support`, `MeasureTheory.Measure.support_mem_ae_of_regular`, `MeasureTheory.Measure.Regular`: positive extensions and supports of regular measures (6.1).
- `Real.cosh_le_exp_half_sq`: cosh z ≤ e^(z²/2) (6.2).
- Formal statements: `AbsoluteValue`, `AbsoluteValue.trivial`, `IsNonarchimedean`, `IsAbsoluteValue.toAbsoluteValue`, `IsUltrametricDist`, `Setoid`, `Setoid.comap`, `Setoid.ker`, `Matrix.mulVec`, `Matrix.kroneckerMap`, `WithBot`, `finsum`, `Filter.limUnder`, `ProbabilityTheory.stdGaussian`, `NumberField.FinitePlace.mk`, `NumberField.InfinitePlace.mult`, `MeasureTheory.IsProbabilityMeasure`, `MeasurableSpace.comap`, `BorelSpace`, `LinearIndependent`, `ConvexOn`, `MonotoneOn`, `Fintype.equivFin`, `ValuationSubring`, `Valuation.valuationSubring` (Conventions, "Formal statements").

### From Tau Ceti

- `TauCeti.softMaximum`: the soft maximum, through ArithmeticTensorPrices §8.1 (5.3).
- `TauCeti.GlobalNumberFields.Place`: the places of a number field, through ArithmeticTensorProductFormulaPartIII (Layers 3, 6 and 7).
- `TauCeti.CoordTensor`: coordinate tensors, the placed tensors of the local prices restated in the Lean file; `Matrix.kroneckerPi` (TauCeti/LinearAlgebra/Matrix/Kronecker/Pi.lean): the Kronecker product of a finite family of matrices, through which the Lean file restates the integral restrictions of ArithmeticTensorPrices; `NumberField.FinitePlace.relativeAbsValue` and `NumberField.FinitePlace.localDegree`: |·|_v and the local degree at a finite place, through ArithmeticTensorProductFormulaPartIII (Conventions, "Formal statements").

### From TauCetiRoadmap.ArithmeticTensorProductFormula

- §1.3: w = V₁ on E, its pair values, homogeneity and invariance under isometries (4.1, 6.2, 7.3).
- §§2.1–2.4: tariffs with c_C, charge, ‖·‖_C and ‖·‖_op, full and cold tariffs; layouts and local matrices; prices at a tariff with laws (1)–(6) and exact prices; the dictionary with local prices at nonarchimedean tariffs (Layers 4, 5 and 8).
- §§3.1–3.3: views, scores, expansions and scored prices (Layers 4–7).
- Layer 4: the rules of scored prices, among them 4.1(a)–(c), 4.2(d)–(e), 4.3(f), 4.4(g)–(h) and 4.5(i)–(j); 5.1 reads the clauses it lists at every tariff (Layers 4–7).
- §§5.1–5.4: generators, tagged sums, hub prices, volumes, laws, tilings, the unit and good laws, with the strip inequality of 5.4(c) (Layers 4–7).
- §6.2: the comparison rules (6.2, 7.3).
- Layer 7: the volume rules, at full tariffs, with 7.1(a)–(c) and 7.2(d) read at every tariff by 5.1; 7.3(j), the collapse (7.2, 7.3).
- Layer 8: the fee rules (7.3).

### From TauCetiRoadmap.ArithmeticTensorProductFormulaPartIII

- §1.1, §1.2(c), §1.3(d)–(e): coefficient fields and their families, density at infinity, compatible prices, thermal families with their product inequality (clause 6), (AP) and (BAP) (Layers 3, 5, 6, 7 and 8).
- §2.1 with (i): flats, (F_E), (F_k) and pull-backs along isometries (Layer 2).
- §5.2(a): the composition of asymptotic spans, a clause of the law class (2.1).
- §7.2(b) and §14.1: an anchor from a flat and thermal families from an anchor, behind the barrier (2.2).
- §15.1(a), §15.2(b)–(c): the arithmetic statements given flats (3.1); §15.3(d), the plane (3.1).
- §§16.1–16.2: the comparisons with ACT and OAI26RHE given a flat (8.3).

### From TauCetiRoadmap.ArithmeticTensorProductFormulaPartIV

- §§1.1 and 1.2(i)–(ii): scales, Large_k, conjunctions and the existence of a scale (Layers 1 and 2).
- §2.1(i)–(iii), (v), (vii): the calculus of closeness (1.5).
- §§3.1–3.3: encodings, gate counts, sign sums and the cost rules (1.1, 1.3, 1.4).
- §4.2(ii)–(iv): stable sorting and batched lookup (1.4).
- §5.1: paid functions with the rules (pull) and (mix) and their clause (i) (1.5).
- §5.2: the soundness of payments, certificates of an upper price being sound against every exact price (8.1).
- §§6.1–6.4: pages, slots, sockets, workers, taggable workers, commands, plans, lanes, unlanings, prepared networks and Feedback (Layer 1).
- §§7.1–7.4: partitions, fast functions, the socket and rail views, the return rail, Speed and Trip (Layer 1).
- §8.1: the four classes (F), (S), (D), (B) as statements (Layer 2).
- §§9.4 and 10.4: the deployment class and the stamp class, behind (F) and (S) (2.2).

### From TauCetiRoadmap.ArithmeticTensorProductFormulaPartV

- §6.4(e): meshes for the wire pseudometrics of dual-test prices over ℚ where a flat fails, behind the strategy class (2.2).
- §7.3(iii): valid frames, the orientation class, behind the speed class (2.2).
- §10.1: no trip at any scale given a flat, the barrier class (2.2).

### From TauCetiRoadmap.ArithmeticTensorProductFormulaPartVI

- §3.8(f): the strategy class, and §7.4(iv′), its instance under the mesh hypothesis; the Remark of §7.1, how the press uses the failure of a flat (2.2).

### From TauCetiRoadmap.ArithmeticTensorProductFormulaPartVII

- §11.1(i): the feedback class, given the strategy, stamp and deployment classes (2.2).

### From TauCetiRoadmap.ArithmeticTensorProductFormulaPartVIII

- §14.2(c): the speed class, from its box class §8.2(c) and, through its §10.2(b), the stamp and orientation classes, with its pairing and radix instances §§6.3(d) and 7.5(e) (2.2).

### From TauCetiRoadmap.ArithmeticTensorPricesPartII

- §1.1 (API), §1.2(a), §1.3: convexity and translation invariance in the placement on a real normed space with pair values ‖a − b‖, and residue prices at the near end on ℝ² (4.1).
- §8.4(a)–(d): dual-test prices, their laws, separation, compactness (for every bound D on any set of sites), insertion, change of field and the plane over every field of characteristic 0 (Layer 2 and 8.1); §8.1, the inputs beneath (d) (2.2, Remark (ii)).
- §9.0(a): profiles on the plane over ℂ, a clause of the law class (2.1); §9.3: the manuscript's claim of spectral flats, recorded as unrefereed (2.2).

### From TauCetiRoadmap.PlanarPricesInPositiveCharacteristic

- §1.2 (API "Pull-backs and multiples"): pull-backs of dual-test prices along any map of sites, with the pulled-back wire pseudometric (2.3).
- §2.4: the inputs of the diagonal argument in both readings, in the status chain of the plane (2.2); §4.3, the plane in prime characteristic, compared (2.2, 2.3).

### From TauCetiRoadmap.BooleanCircuitsAndBitArithmetic

- §1.5: derivations over a basis, of which 1.3 adds the lane-parallel form with slides (1.3).
- §3.1, §3.2: the gate equations have exactly one solution for each input, and sums over solutions are sums over inputs (1.1, 1.3).
- §§8.3, 8.4 and 10.1: the bitonic merge and sorting network and batched lookup, the scalar forms of the sorting and lookup of 1.4.

### From TauCetiRoadmap.ArithmeticTensorPrices

- §2.2: the weights of the places above one place of ℚ sum to 1 (6.2).
- §8.1: soft maxima, their bounds, homogeneity soft_(λw)(λc) = λ·soft_w(c) and shifts (Layers 4 and 5).
- §§8.1–8.4: soft maxima in bits, block families, flexible prices and local prices, restated in the Lean file (Conventions, "Formal statements"); §8.4, §9.1, §9.2(c): local prices, the value of a tensor with all legs at one site and the moving-leg bound (4.1).
- §8.6, the section this roadmap adds at the end of Layer 8: Hölder's inequality for soft maxima, soft_(w+w′)(c + c′) ≤ soft_w(c) + soft_(w′)(c′) for w, w′ ≥ 0 and families in ℝ ∪ {−∞} on one finite index set, with equality for w, w′ > 0 exactly when (2^(c_i/w))_i and (2^(c′_i/w′))_i are proportional, and the normalised family c′ of soft maximum 0 with soft_(w+w′)(c + c′) = soft_w(c) (5.3).

### From TauCetiRoadmap.LargeDeviations

- §6.1: the method of types for a finite alphabet, with its bound for the probability of a type class (6.2).

### From TauCetiRoadmap.OnlineConvexOptimization

- §3.2: the entropic regularizer and Hedge, the two-point Gibbs bounds of the strip (5.3).

### From TauCetiRoadmap.BooleanFunctionAnalysis

- §1.1: Walsh characters, the signs of the Walsh gate (6.2).

## References

- [OAI26lib] OpenAI, Formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI/NumberTheory, commit 25d68c0, 2026. Machine-written and unrefereed; read as text, not built.
- [ATG] OpenAI, *Arithmetic tensor geometry*, OpenAI Math Release preprint, December 11, 2026 edition, repository openai/math. Not peer reviewed.
- [OAI26RHE] OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, OpenAI Math Release preprint, December 19, 2026 edition, repository openai/math. Not peer reviewed.
- [ACT] OpenAI, *Adelic comparison for tensors and Hodge filtrations*, OpenAI Math Release preprint, December 11, 2026 edition, repository openai/math. Not peer reviewed.
