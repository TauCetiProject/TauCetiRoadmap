# Roadmap: obstruction to mixing, part II

**Summary.** The results this roadmap ultimately serves are arithmetic, reached by the source collection's formal assemblies from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (ZerosOfEllipticLFunctions), the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing), and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). It serves them through ObstructionToMixingPartIII, whose veto derives, from a sampling property alone, that for every large hyperreal L some internal stock fitting the environment of L has no active action on an object of length 1 without 2-torsion that admits an expanding net of the stated sizes; this second part builds what that veto runs on: the actions, the stock, the gates that are ready at tolerance 1/L, and the stakes.

Its objects live over a valid environment, with dimension d and small number s, and a stock fitting it: slots carrying cells, labels carrying bricks, and integer tables indexed by a target slot, a source slot and a label. An *action* of a stock on an object V of a length category sends the scalars (the signed partial permutation matrices of the slots that keep colours) and the signed cell tables to endomorphisms of V, compatibly with products, sums that stay in the class, missing tables and the square law. A *packed piece* is the union of a split family of pieces, each with a *panel*: matched boxes and scores of the kind an activation certificate needs. A stage p of ObstructionToMixing has natural numbers n and half and a real L, with A = n^500 and s = exp(−n^40) in its environment e(p); the *stake* of a set of nodes is half its share fraction.

Its headline theorems:

- *Panel activation.* In a valid environment, for a stock fitting it, a packed piece whose input slots carry all but a factor e^(tol/2) of the total payload has, whenever s ≤ tol, a table that is ready at tolerance tol: at every admissible repetition its activation problem has a valid certificate claiming at least (1 − tol)·log 2 times its mass.
- *The stock of a stage.* For every stage p of ObstructionToMixing and every medium of p, the finite stock of hub and stage slots, cables and flashes built from p fits the environment e(p).
- *Ready gates.* A packed piece of the stock of p whose inputs contain every slot of every layer below the top one has a table ready at tolerance 1/L; the padded piece of every parade is packed, ready at 1/L and agrees with its star on the seats; and the walk is ready at 1/L, each of its nonzero entries joining a hub slot and a stage slot of one node.
- *Stakes.* The stake of the nodes of a board agrees with its scaled price up to the factor e^(s^450) and lies between half and twice the coin, the scaled unit price; and for every one-bit step, every suite that is regular at the grid size of its source board loses stake at most A^(−100) on the nodes where it is not good.

ObstructionToMixing, the first part, supplies the stages, prices, boards, rises, palettes, tiles, regular suites and lanes from which the stock of a stage is built, together with environments and the logarithmic comparison. ActivationOfProjectedProductsPartII gives the activation problems and matrix certificates that panel activation constructs, PressureLawsAndTaggedPacketsPartIV the sectors of slopes and their angular measure, and the local foundations supply the length categories and maps in which actions take their values. NonstandardExtensionsAndTransfer supplies the ultrapower transfer theorem, and ValuationsOfOrderedFields supplies the growth classes and coefficient fields used by these foundations. Layer 0 states both these foundations and the cells, bricks, stocks, signed cell tables, scalars and readiness used throughout.

## How to read the build

Below, Layer 0 builds internal types, legality, scales, signatures and the calculus of length categories, defines cells, bricks and stocks over an environment, the tables of a stock with its signed cell tables, scalars, square law and readiness, and proves what Layer 1 uses of the sectors and masses of good cells and bricks and of the range at an entry of a signed cell table. Layer 1 defines actions, closes scalars and signed cell tables under their operations, defines pieces, panels and packs with weights of sets of slots and frame boxes, and builds the certificate of a pack, which gives panel activation. Layer 2 builds the finite stock of a stage: its layers, nodes, shares, forks, batches and slots with their counts, the hub and stage cells, the light, flash and cable bricks, and the fit of the stock to e(p). Layer 3 builds bobbins and the cable lines between them, which are packed, and proves that bridges, padded parades and the walk are ready at tolerance 1/L. Layer 4 defines stakes, switches and baskets, estimates the stakes of scenes, clips, flags and heads, balances the retained sets of a design and bounds the stake lost by a regular suite; its last section compares the roadmap with the manuscript.

## Conventions

- **Numbering.** The other parts of the family and the roadmaps that use this one cite its sections by short references §1–§22 with clause letters. Section k of that numbering is section L.k here, L being its layer, and every clause keeps its letter; the clause 4.17(a) is the general form of the cited §17, whose statement is 4.17(b).

  | Cited as | Here | Subject |
  | --- | --- | --- |
  | §§1–7 | 1.1–1.7 | actions; closure of scalars and tables; pieces, panels, packs; weights; frame boxes; panels at frames; the certificate of a pack and panel activation |
  | §§8–10 | 2.8–2.10 | layers, nodes and slots; tags and cells; labels, bricks and the stock of a stage |
  | §§11–15 | 3.11–3.15 | bobbins and cable lines; bridges; masks, attics, halls; padded parades; the walk |
  | §§16–21 | 4.16–4.21 | stakes; switches and diagonal masks; baskets; stakes of scenes; clips, flags and heads; balance and the chosen suite |
  | §22 | 4.22 | what the manuscript states |

  Layer 0 continues that numbering with the sections 0.23–0.33, which are cited by these ids.

- **Sources and statuses.** OAI26TSF is the manuscript, cited by printed numbers and pages, and compared only (4.22): no route takes an input from it. OAI26lib is its formal library at commit 25d68c0; a Locators line names files under lean/OAI/NumberTheory/EllipticRank (Housing/… and Geo/…) and, for 0.27–0.33, under lean/OAI/NumberTheory (RankCircuits/NSA/… and RankCircuits/HX/…), and declarations in plain type, the library's names and not Lean names of this roadmap. Both texts are machine-written and unrefereed.
  - Every section carries a status. *T1*: the route written is complete from Mathlib, the cited sections of the named roadmaps and earlier sections, its numerical inequalities included; "T1 given ObstructionToMixing" marks a route whose inputs from that roadmap are cited sections. *T2*: the statement is exact, the route names the library's steps in order, and the detailed numerical side conditions are in the library's files named; where they could be written out here they are. *Definition*: the section only defines. 4.22 is a *comparison*.
  - Every statement of 0.23–0.26 and 1.1–4.21 has a declaration with a closed term at its locator and is proved in the collection's Lean development, a statement of Layers 2–4 for the medium the library chooses; nothing is built here. Sections 0.27–0.33 state the general foundations for internal actions, with the collection's definitions and the generality specified at each section. The route of 0.26, the API of 1.1, the general clause 4.17(a), the passage of Layers 2–4 from that medium to every medium (the stage and the medium, below), the Checks and the worked values are written here, each with its own route.
- **Environments and stocks (Layers 0 and 1).** e is an environment (ObstructionToMixing §0.28(a)) with its numbers d, s, zmin, M, ε and δ = ε·s^20; "valid" is its validity. For a valid e: 1000 ≤ d ≤ s^(−1/2), s ≤ 10^(−6), s^(−1000) ≤ zmin ≤ M and ε ≤ M^(−10) ≤ 1. S is a stock with e's d (0.23(d)); slots, labels, colours, cells, bricks, place(i), payload, Good, CellCone, BrickCone, travel, rectangles, core and Apart are those of 0.23, and tables, signed cell tables, scalars, identity, mul, post, pre, Missing, Square, cellSector, brickSector, activation(G, h), mass(h) and Ready(tol, G) those of 0.24; Mom = ℝ^({∗} ⊔ Axis(d)) with Axis(d) the d ballast coordinates and the six tags, tag 0 being called H. For a set X of slots, weight(X) = Σ_(x∈X) payload(place x). A table G(z, x, y) has z the target slot, x the source slot and y the label, and a signed cell table asks τ(place z) − τ(place x) = σ(brick y) on the six tags: target minus source.
- **Logarithmic comparison.** Up(a, x, y) means 0 ≤ x ≤ e^a·y and Close(a, x, y) means Up(a, x, y) and Up(a, y, x) (ObstructionToMixing §0.28(b)), with the calculus of ObstructionToMixing §0.28(c)–(e), the sums over a finite set among it. *Witness:* Up(0, 2, 1) fails and Up(log 2, 2, 1) holds; Close(0, x, y) is x = y ≥ 0. Environments are those of the same section, so that e(p) is an environment in the sense of 0.23, the one to which Fits is applied in 2.10(c), and e(p) and the results of ObstructionToMixing cited below are read with these notions.
- **The order of a product.** mul(a, b)(z, x) = Σ_i a(z, i)·b(i, x), so b acts first, and an action sends mul(a, b) to scalar(a)∘scalar(b). *Witness:* on two slots 0 and 1 of one colour, let a have the single nonzero entry a(1, 0) = 1 and b = diag({0}) (4.17); then mul(a, b) = a and mul(b, a) = 0, so the stated law gives scalar(a)∘scalar(b) = scalar(a) and scalar(b)∘scalar(a) = scalar(0) = 0, while the reversed law scalar(mul(x, y)) = scalar(y)∘scalar(x) would give scalar(b)∘scalar(a) = scalar(a) and scalar(a)∘scalar(b) = 0; the two hold together only when scalar(a) = 0. With E_ij the matrix unit at (i, j), the transpose u ↦ uᵀ, acting on ℤ² by left multiplication, satisfies the reversed law, as (mul(x, y))ᵀ = yᵀ·xᵀ; there scalar(b)∘scalar(a) = E₀₀·E₀₁ = E₀₁ = scalar(a) ≠ 0 and scalar(a)∘scalar(b) = E₀₁·E₀₀ = 0, so it fails the stated law.
- **The stage, the medium and their constants (Layers 2–4).** p is a stage (ObstructionToMixing §1.1) with its natural numbers n and half and its real L; N = n, A = n^500, d = n^200, s = exp(−n^40), w = n^100, spec = n^140, e = e(p) with zmin = e^L, M = exp(L^20) and ε = exp(−L^30). Shapes, boards, hues, push, the dials P and B, price, lanes, unit, signal, count, steps, blocks, rises, the boxes and the palette of a rise, y-tiles, designs, suites, Regular, Good, bypass, media with their maps read, On, Lanes, cylinders, pool(s, i), passes, freq and the blank board, the board with every hue full and the default glyph at every hue, are ObstructionToMixing's (§§1.2–1.7, 2.8, 3.13–3.18, 4.19–4.21 and 5.24–5.27 there). A *medium* of p is fixed with p: lanes, cylinders, passes and the chart of a step are read in it, every object of Layers 2–4 depends on it, and every statement holds for each medium, because the routes use only the axioms of a medium and ObstructionToMixing §§5.26(b)–(d) and 5.27(c), which hold for every medium (§§5.26(e) and 5.27(d) there). The medium chosen in ObstructionToMixing §5.26(a) is one instance, and the formal library works with it. For a step f from a board s to t = push(s, i, 1) along the hue i, its rise r has the numbers t_r, u_r, h_r, I_r and α_r (ObstructionToMixing §3.13), cut, span_r and T_r (§3.14 there), rows, R_r, C_r and good_r (§3.15 there), and the passes Pass_r and y-tiles YID_r (§3.17 there).
- **Letters.** As in ObstructionToMixing, a board is written s, t or u. The stage's constant exp(−n^40) appears only in powers s^k and in the inequality s ≤ tol; s as the argument of a function of boards (ν(s), shares(s), level(s, j), scene(s), price(s)) or as the source of a step is a board. A repetition set is D with elements ρ, and θ = s^(−100) is the parameter P of a certificate's specification, so that P keeps naming a piece and the dial. Some letters are also bound inside one section, and that binding holds there: H is the internal horizon in 0.28–0.30 and names tag 0 in the stock geometry, but is a real with |H| ≤ 1 put at tag 0 in 1.6, and the number ⌈16·L⌉ of layers of the stock wherever layers are counted (2.8, 3.12 and the Examples of Layer 2); M is the environment's bound, but a pack in 1.7 (and M_k the packs in the route of 1.3(d)); N is the stage's n, but in 1.7 a real with #D·N ≤ s^(−10); κ is the constant of dens in 0.25 and 1.5 and dust_p·mesh/zmin in 3.11; and w is n^100 only in the counts of shapes (2.9), being elsewhere a width or, in 4.16(b), a triple (lane, phase, grid cell). The letter n is the stage's n wherever it stands, the index of knot_n (Knots) aside: the size of a cylinder is m in 4.20, as in ObstructionToMixing §5.26, and an atlas size (4.21) is a grid size, written with no letter.
- **Citing other roadmaps.** On the needs lines and in the Dependencies paragraphs, a section of another roadmap is written as the roadmap's full name followed by the section sign and the id of the section's heading there, one id per item and the name repeated before each id (`ObstructionToMixing §5.26`). Each such id is that roadmap's, never the section of this roadmap with the same number.
- **Knots.** For n ≥ 1, w ∈ ℝ and i < n, knot_n(w, i) = (i + 1/2)·w/n − w/2 (ActivationOfProjectedProductsPartII §4.14(e)).
- **Junk values.** ⌈x⌉ and ⌊x⌋ of a nonnegative real are natural numbers (Mathlib `Nat.ceil`, `Nat.floor`); division by zero gives 0, so dens(0) = κ/0 = 0 in 1.5 (radius(0) = 0 is an ordinary product); cardinalities of sets of slots, shares and lanes are natural numbers read in ℝ; finite sums over finite types are Mathlib's `finsum`, as in the library.
- **Words with other meanings.**
  - *Ready* is 0.24(e)'s, not the Ready of an activation problem of ActivationOfProjectedProductsPartII §4.15(b).
  - A *block* of a certificate is ActivationOfProjectedProductsPartII §4.14(c)'s; a block (i, a) of a step (ObstructionToMixing §5.24) is another object, written block(s, i).
  - The *layers* of the stock (2.8) are not the layers of this README; "layer" and "link" are also the manuscript's words (4.22).
  - A *stage* is ObstructionToMixing §1.1's, not a stage of ActivationOfProjectedProductsPartIV §2.4 or of PressureLawsAndTaggedPacketsPartV §2.3(d).
  - A *stock* is 0.23(d)'s, not a stock of PressureLawsAndTaggedPacketsPartIV §2.2. Its *colours* are not the colours of ObstructionToMixing §2.9 (internal hues), and its *slots* are not the 49 slots of the code of ObstructionToMixing §2.12.
  - A *scene* here is the mask of the nodes of a board (4.16), not an internal board of ObstructionToMixing §2.9 and not a scene of PressureLawsAndTaggedPackets §1.1; a *frame* (1.5) is not a frame of PressureLawsAndTaggedPackets §1.1.
  - A *piece* (1.3(a)) is not the piece of a signal along a face of ActivationOfProjectedProductsPartII §3.12. A *panel* (1.3(b)) is not a panel of InterpolationAtRetainedPlacesPartIII nor a panel certificate of NoPatchRuleByDiagonalizationPartIII; a *pack* (1.3(c)) is not the pack of a cube of ObstructionToMixing §2.9, nor the pack of ActivationOfProjectedProductsPartV §3.13; a *cable* (2.10) is not a cable of InterpolationAtRetainedPlacesPartIII.
  - A *switch* (4.17) is a colour-preserving partial bijection of slots, not a switch of ControlledPermutationNetworks §5.2 (a two-element subset) nor the switch of ArithmeticTensorProductFormula §13.1 (a concatenation of wires); a *basket* (4.18) is a set of shares, not a basket of trades of SimultaneousFeasibilityOfPrices §4.17(c) or of SimultaneousFeasibilityOfPricesPartII §0.17(c).
  - *Good* is said of cells and bricks (0.23), of pieces (1.3) and of frames (1.5); Good(S, a, x) of a suite is ObstructionToMixing §4.21's.
- **Formal statements.** The companion Lean file is written against the pinned Mathlib and Tau Ceti alone, and none of the headline theorems is statable there: panel activation 1.7(c) and the ready gates 3.12, 3.14 and 3.15 need Ready (0.24(e)), which rests on the sectors and the angular measure of PressureLawsAndTaggedPacketsPartIV §5.10 and the matrix certificates of ActivationOfProjectedProductsPartII §4.14(c); the fit 2.10(c) needs the stages, rises, y-tiles and media of ObstructionToMixing, from which the stock of a stage is built; the stakes 4.16(c) and 4.21(b), (d) need the stages, boards, prices, regular suites and media of ObstructionToMixing; and actions (1.1) need the internal types, legality and length categories at a scale of 0.27–0.33. The pinned libraries have none of these carriers, so the file states no theorem and its docstring names each headline with the carrier it lacks. The definitions of Layer 0 are carriers of these headlines and its facts are lemmas; since no headline that uses them becomes statable, they are stated in this README only. The closure laws 1.2, the laws of packs 1.3(d) and the switch calculus 4.17(a), which would need only the combinatorial data of a stock (slots, labels, colours and the tag vectors of cells and bricks), integer matrices, tables and `PartialEquiv`, and for 1.3(d) also boxes, rectangles, core and Up, are lemmas of the calculus, not headlines, and are stated in this README only; the matrix identities of 4.17 are Mathlib's laws of `PEquiv.toMatrix`. No definition rests on a theorem left open: the medium is a parameter, never chosen, and 4.21(d) also holds in the form of the existence of a suite regular at ν(s) whose lost stake is at most A^(−100).

## Layer 0: Cells, bricks, stocks and readiness

This layer defines cells, bricks and stocks over an environment, the tables of a stock with its signed cell tables, scalars, square law and readiness, and proves the facts about the sectors and masses of good cells and bricks, and the range at an entry of a signed cell table, on which Layer 1 runs. Sections 0.23–0.26 belong with Layer 1 of SimultaneousArithmeticRealization. Sections 0.27–0.33 build the internal types, legality, scales, signatures, length categories and graph maps needed for actions, naming their intended owners in each section (Scope and ownership).

### 0.23 Cells, bricks and stocks

Let e be an environment (ObstructionToMixing §0.28(a)) with its numbers d, s, zmin, M and ε, and δ = ε·s^20. Axis(d) consists of d ballast coordinates and six tags, tag 0 being called H; Mom = ℝ^({∗} ⊔ Axis(d)), the slopes ℝ^(Axis(d)) and dir are those of PressureLawsAndTaggedPacketsPartIV §5.10 for ι = Axis(d), and a momentum p has the coordinate p_∗ at ∗, ballast coordinates p_i and tags p_k.

(a) A *rectangle* R = (c, w) on ℝ^d has centres c ∈ ℝ^d and widths w ∈ ℝ^d, with no condition of sign. A point u ∈ ℝ^d lies in its *box* if |u_i − c_i| ≤ w_i/2 for every i; vol(R) = Π_i w_i; core(R, σ) = (c, (1 − σ)·w) for real σ; R is *solid* if every w_i > 0; and Apart(R, R′) means that (w_i + w′_i)/2 ≤ |c_i − c′_i| for some i.

(b) A *cell* x consists of a level z ∈ ℝ, tags τ ∈ ℝ^6 and a ballast rectangle (c, w). For real h, x^h is x with τ_H replaced by h; core(x, σ) is x with its rectangle replaced by core((c, w), σ); x is solid if its rectangle is. center(x) is the slope that is c on the ballast and τ on the tags, and width(x, t), for real t, is w on the ballast and (1 − t)·ε on each tag. x is *good* if zmin ≤ z ≤ M, |τ_k| ≤ d for every tag k, and |c_i − z| ≤ s^1000 and 1/M ≤ w_i ≤ s^1000 for every i. CellCone(x, p, t) means p_∗ ≥ 0 and |p_j − p_∗·center(x)_j| ≤ p_∗·width(x, t)_j/2 for every j ∈ Axis(d); CellCone(x, p) is CellCone(x, p, 0). payload(x) = vol(c, w)/z^(d+8).

(c) A *brick* b consists of an active tag a, shifts σ ∈ ℝ^6 and a ballast rectangle (c, w). It is *good* if |σ_a| = 1, |σ_k| ≤ 2d for every tag k, and |c_i| ≤ M and 1/M ≤ w_i ≤ s^1000 for every i. travel(b, p) = σ_a·p_a for a momentum p, p_a being its coordinate at the tag a. BrickCone(b, p) means, with T = travel(b, p): T ≥ 0, |p_∗ − T·δ| ≤ T·δ·s^10, |p_k − T·σ_k| ≤ T·ε·s^10 for every tag k, and |p_i − T·c_i| ≤ T·w_i/2 for every i.

(d) A *stock* S with dimension d consists of finite types of colours, labels and slots, a cell for each colour, a brick brick(y) for each label y and a colour for each slot; place(i) is the cell of the colour of the slot i. For S with e's d, Fits(e, S) means: every cell and every brick of S is good; τ_H = 0 for every cell and σ_H = 0 for every brick of S; S has a slot; and S has at most M colours, at most M labels and at most M slots.

*Needs:* ObstructionToMixing §0.28; PressureLawsAndTaggedPacketsPartIV §5.10.

Locators: OAI26lib Housing/Basic.lean (Rect, Rect.Mem, Rect.vol, Rect.core, Axis, Momentum, Env, Env.Valid, Env.delta, Cell, Brick, Cell.withH, GoodCell, GoodBrick, CellCone, Brick.travel, BrickCone, Cell.payload, Stock, Stock.place, Fits); Housing/Ops.lean (Rect.Apart); Housing/Bounds.lean (Rect.Solid, Cell.Solid, Cell.core); Housing/Cell.lean (Cell.center, Cell.width).

This section belongs with the cells, bricks and stocks of SimultaneousArithmeticRealization Layer 1; it is stated here because every layer of this roadmap uses it.

*Status:* definitions.

**Checks.**

- *A good cell and a good brick.* In the valid environment d = 1000, s = 10^(−6), zmin = M = 10^6000, ε = 10^(−60000) of ObstructionToMixing §0.28 (Checks), the cell with z = 10^6000, τ = 0, every c_i = 10^6000 and every w_i = 10^(−6000) = 1/M = s^1000 is good, and its payload is (10^(−6000))^1000/(10^6000)^1008 = 10^(−12048000); the brick with active tag 1, σ the unit vector at tag 1, c = 0 and every w_i = 10^(−6000) is good and has σ_H = 0.
- *The cones are cones.* Every clause of CellCone(x, ·, t) and of BrickCone(b, ·) is unchanged when p is multiplied by r ≥ 0, since travel(b, r·p) = r·travel(b, p); both hold at p = 0. A brick condition that compared p_∗ with δ instead of T·δ would fail this, and would not describe the cone of a set of slopes.
- *Recentring at a fitting stock.* For S fitting e, τ_H(place x) = 0, so place(x)^0 = place(x) for every slot x.

### 0.24 Tables, scalars, the square law and readiness

Let e be an environment and S a stock with e's d.

(a) A *table* of S is a map G : slots × slots × labels → ℤ, read G(z, x, y) with z the target slot, x the source slot and y the label. G is a *signed cell table* if |G(z, x, y)| ≤ 1 everywhere and G(z, x, y) ≠ 0 forces τ_k(place z) − τ_k(place x) = σ_k(brick y) for the six tags k. A *scalar* is a map u : slots × slots → ℤ with |u(z, x)| ≤ 1 everywhere, at most one nonzero entry in each row and in each column, and nonzero entries only at pairs of slots of one colour: a signed colour-preserving partial permutation. identity(z, x) is 1 if z = x and 0 otherwise; mul(u, v)(z, x) = Σ_i u(z, i)·v(i, x), post(u, G)(z, x, y) = Σ_i u(z, i)·G(i, x, y) and pre(G, u)(z, x, y) = Σ_i G(z, i, y)·u(i, x), the sums over the slots i.

(b) Missing(e, S, G) means that for all slots z, x and labels y, G(z, x, y) = 0 as soon as some real h with |h| ≤ 1 and some momenta p, q have CellCone(place(x)^h, p), BrickCone(brick y, q), CellCone(place(z)^h, p + q) and (p + q)_∗ = 1.

(c) For tables F and G, slots z and x, labels v and y and an integer c, Vote(F, G, z, x, v, y, c) means: (agree) every slot i with F(z, i, v) ≠ 0 and G(i, x, y) ≠ 0 has F(z, i, v)·G(i, x, y) = c; (apart) for two distinct such slots i and j, the rectangles of place(i) and place(j) are Apart; and (cover) if c ≠ 0, then for every real h with |h| ≤ 1 and all momenta p, q, r with CellCone(place(x)^h, p, s^5), BrickCone(brick y, q), BrickCone(brick v, r), CellCone(place(z)^h, p + q + r, s^5) and (p + q + r)_∗ = 1, some such slot i has CellCone(place(i)^h, p + q). Square(e, S, F, G, F′, G′) means that for all slots z, x and labels v, y some integer c has Vote(F, G, z, x, v, y, c) and Vote(F′, G′, z, x, y, v, c), the two labels exchanged in the second.

(d) For a cell x and real t, cellSector(x, t) is a sector of slopes (PressureLawsAndTaggedPacketsPartIV §5.10) whose cone is {p : CellCone(x, p, t)} when such a sector exists, and a fixed sector otherwise; cellSector(x) = cellSector(x, 0). For a brick b, brickSector(b) is likewise a sector whose cone is {p : BrickCone(b, p)} when one exists. A slope u lies in a sector K exactly when dir(u) ∈ cone(K), so two sectors with the same cone are equal, and when a sector with the asked cone exists the choice is that sector.

(e) For a table G, a finite type D and h : D → ℝ, activation(G, h) is the activation problem on Axis(d) (ActivationOfProjectedProductsPartII §4.14(a)) whose inputs and outputs are the pairs (x, ρ) of a slot and an element of D and whose multipliers are the labels, with the sectors s_X(x, ρ) = s_Z(x, ρ) = cellSector(place(x)^(h(ρ))) and s_Y(y) = brickSector(brick y), and with an edge ((x, ρ), y, (z, ρ′)) exactly when ρ = ρ′ and G(z, x, y) ≠ 0; and mass(h) = Σ_(x, ρ) mass(cellSector(place(x)^(h(ρ)))), with the mass of PressureLawsAndTaggedPacketsPartIV §5.10. For real tol, Ready(tol, G) means: G is a signed cell table with all entries ≥ 0, and for every finite type D, every h : D → ℝ with |h(ρ)| ≤ 1 for every ρ and every real N ≥ 1 with #D·N ≤ s^(−10), activation(G, h) activates at (N, (1 − tol)·log 2·mass(h)) (ActivationOfProjectedProductsPartII §4.14(c)).

*Needs:* 0.23; PressureLawsAndTaggedPacketsPartIV §5.10; ActivationOfProjectedProductsPartII §4.14.

Locators: OAI26lib Housing/Basic.lean (Stock.Table, Gate); Housing/Ops.lean (Stock.Scalar, Scalar, Stock.identity, Stock.mul, Stock.post, Stock.pre, Missing, Vote, Square); Housing/Region.lean (zoneOf, cellSector, brickSector); Housing/Ready.lean (activation, Env.repeatCap, activationMass, Ready).

This section belongs with the signed cell tables, scalars, square law and activation problems of SimultaneousArithmeticRealization Layer 1; it is stated here because Layers 1, 3 and 4 use it.

*Status:* definitions.

**Checks.**

- *No repetition.* For D empty, activation(G, h) has no input and no edge, and mass(h) = 0. The matrix certificate with no block, the grouping in which every element is its own group and no groups are related, and the specification q = 10^(−6), h = q, δ = q², P = 1/q with the one axis ∗, is valid at every N and claims 0. So the clause of Ready at D empty holds for every table, and Ready has content only at nonempty D.
- *The sign clause of Ready.* activation(G, h) and activation(−G, h) are the same problem, since an edge asks only G(z, x, y) ≠ 0, and −G is a signed cell table when G is. So for a nonzero signed cell table G with entries ≥ 0, the activation clause holds for −G exactly when it holds for G, while Ready(tol, −G) fails, −G having an entry −1.
- *Colours in post.* Let the slots 1 and 2 have colours whose cells differ at some tag k, let G be a signed cell table whose only nonzero entry is G(2, x, y) = 1, and let u be the swap u(1, 2) = u(2, 1) = 1, a partial permutation that joins two colours and is not a scalar. Then post(u, G)(1, x, y) = 1, while τ_k(place 1) − τ_k(place x) = τ_k(place 1) − τ_k(place 2) + σ_k(brick y) ≠ σ_k(brick y): post(u, G) is not a signed cell table, which is why 1.2(d) asks u to be a scalar.

### 0.25 Sectors and masses of good cells and bricks

Let e be valid. Let dens(r) = κ/r^(d+8) be the density of the angular measure of PressureLawsAndTaggedPacketsPartIV §5.10 for ι = Axis(d), at a slope u with |dir u| = r, where #Axis(d) = d + 6 and κ is the angular constant there, and let factor = dens(√d)·ε^6. Prove:

- (a) For a solid cell x and t < 1, every width(x, t)_j is positive, and cellSector(x, t) is the rectangle of slopes {u : |u_j − center(x)_j| ≤ width(x, t)_j/2 for every j ∈ Axis(d)}. Its cone is {p : CellCone(x, p, t)}, it contains center(x), and its Lebesgue volume is vol·((1 − t)·ε)^6, vol being the volume of the rectangle of x.
- (b) A good cell x is solid and has z > 0, vol > 0 and payload(x) > 0. x^h is good for every real h with |h| ≤ 1, and payload(x^h) = payload(x) for every real h. Every slope u of cellSector(x) has |u_i − z| ≤ 2·s^1000 for every i and |u_k| ≤ 2d for every tag k.
- (c) Let f be a linear form on Mom and c, w ∈ Mom with f(c) = 1, w_j > 0 for every j ∈ {∗} ⊔ Axis(d) and w_∗ < c_∗. Then some sector has the cone {p : f(p) ≥ 0 and |p_j − f(p)·c_j| ≤ f(p)·w_j for every j ∈ {∗} ⊔ Axis(d)}.
- (d) For a good brick b, the cone of brickSector(b) is {p : BrickCone(b, p)}, and BrickCone(b, p) gives p_∗ ≤ 2·δ·travel(b, p).
- (e) If z ≥ s^50·zmin and a momentum p has |p_i − z| ≤ s^(−10) for every i, |p_k| ≤ s^(−10) for every tag k and |p_∗| ≤ s^(−10), then ||p| − √d·z| ≤ s^500·√d·z, with |p| the Euclidean norm. This holds for p = dir(u), u a slope of cellSector(x) for a good cell x of level z.
- (f) factor·V/z^(d+8) = dens(√d·z)·V·ε^6 for all real V and z.
- (g) For a good cell x, Close(s^498, mass(cellSector x), factor·payload(x)).

Route (T1).
- (a) Every w_i > 0 as x is solid, and (1 − t)·ε > 0. A rectangle of slopes with positive widths is a sector whose cone is {p : p_∗ ≥ 0 and |p_j − p_∗·c_j| ≤ p_∗·w_j/2 for every j} (PressureLawsAndTaggedPacketsPartIV §5.10(a)); at c = center(x) and w = width(x, t) this cone is {p : CellCone(x, p, t)}, so cellSector(x, t) is that rectangle (0.24(d)). It contains its centre, and its volume is the product of its widths (Mathlib `Real.volume_Icc_pi`): w_i on the d ballast coordinates and (1 − t)·ε on the six tags.
- (b) s ≤ 1/d² ≤ 10^(−6), so M ≥ zmin ≥ s^(−1000) ≥ 1; hence w_i ≥ 1/M > 0, z ≥ zmin > 0, vol is a product of positive widths and payload(x) a quotient of positive numbers. x^h changes τ_H only, to h with |h| ≤ 1 ≤ d, and payload does not involve the tags. A slope u of cellSector(x) has |u_i − c_i| ≤ w_i/2 ≤ s^1000/2 by (a), so |u_i − z| ≤ s^1000/2 + s^1000 ≤ 2·s^1000; and |u_k − τ_k| ≤ ε/2 with ε ≤ M^(−10) ≤ 1 ≤ d, so |u_k| ≤ d + ε/2 ≤ 2d.
- (c) Write P(p) for the condition on p. The set K of slopes u with P(dir u) is cut out by the linear forms p ↦ −f(p), p ↦ (c_j − w_j)·f(p) − p_j and p ↦ p_j − (c_j + w_j)·f(p), so it is closed. At j = ∗, (dir u)_∗ = 1 gives f(dir u)·(c_∗ − w_∗) ≤ 1, so 0 ≤ f(dir u) ≤ 1/(c_∗ − w_∗) and |u_j| ≤ (|c_j| + w_j)/(c_∗ − w_∗): K is bounded, hence compact. The strict inequalities cut out an open subset of K that contains the slope of c (where c_∗ > w_∗ > 0, f(c/c_∗) = 1/c_∗ > 0 and every deviation vanishes), so K has interior and is a sector (PressureLawsAndTaggedPacketsPartIV §5.10). Its cone is {p : P(p)}: P is positively homogeneous, so r·dir(u) satisfies P for u ∈ K and r ≥ 0; conversely, if P(p) and f(p) = 0 then every |p_j| ≤ 0 and p = 0, while if f(p) > 0 then p_∗ ≥ f(p)·(c_∗ − w_∗) > 0 and p = p_∗·dir(u) with u_j = p_j/p_∗, where P(dir u) holds by homogeneity.
- (d) Apply (c) with f = travel(b, ·), c equal to δ at ∗, σ on the tags and the centres of b on the ballast, and w equal to δ·s^10 at ∗, ε·s^10 on the tags and w_i/2 on the ballast: f(c) = σ_a² = 1 as b is good, w is positive as w_i ≥ 1/M, and δ·s^10 < δ. At these data the condition of (c) is BrickCone(b, ·), clause by clause, so brickSector(b) is that sector (0.24(d)). BrickCone gives p_∗ ≤ T·δ·(1 + s^10) ≤ 2·δ·T with T = travel(b, p) ≥ 0.
- (e) Let m be the momentum with z at every ballast coordinate and 0 at ∗ and at the tags, so |m| = √d·z. p − m has d + 7 coordinates of absolute value at most s^(−10), so ||p| − |m|| ≤ |p − m| ≤ √(d + 7)·s^(−10) (Mathlib `abs_norm_sub_norm_le`), and √(d + 7)·s^(−10) ≤ 2·√d·s^(−10) ≤ s^500·√d·s^(−950) ≤ s^500·√d·z, as z ≥ s^50·zmin ≥ s^(−950). For p = dir(u): (dir u)_∗ = 1, and by (b) |u_i − z| ≤ 2·s^1000 and |u_k| ≤ 2d ≤ 2·s^(−1/2), all at most s^(−10), while z ≥ zmin ≥ s^50·zmin.
- (f) (√d)^(d+8)·z^(d+8) = (√d·z)^(d+8), so both sides are κ·V·ε^6/(√d·z)^(d+8); at z = 0 both are the junk value 0.
- (g) For a sector K and reals a, m: if Close(a, dens(|dir u|)·vol(K), m) holds at every u ∈ K, then Close(a, mass(K), m). Indeed mass(K) is the integral over K of the continuous density dens(|dir u|) (PressureLawsAndTaggedPacketsPartIV §5.10), which takes its least and greatest values on the compact nonempty K at some u₀ and u₁ (Mathlib `IsCompact.exists_isMinOn`, `IsCompact.exists_isMaxOn`), so 0 ≤ vol(K)·dens(|dir u₀|) ≤ mass(K) ≤ vol(K)·dens(|dir u₁|) (Mathlib `MeasureTheory.setIntegral_mono_on`), whence mass(K) ≤ e^a·m and m ≤ e^a·vol(K)·dens(|dir u₀|) ≤ e^a·mass(K). Now let K = cellSector(x) and u ∈ K. By (e), ||dir u| − √d·z| ≤ s^500·√d·z, so Close(s^499, |dir u|, √d·z) (ObstructionToMixing §0.28(e), as s^500 ≤ s^499/2); powers, inverses and the product with the constant κ (ObstructionToMixing §0.28(d)) give Close((d + 8)·s^499, dens(|dir u|), dens(√d·z)), and (d + 8)·s^499 ≤ s^498 because (d + 8)·s ≤ 2d·s ≤ 1. Multiplying by vol(K) = vol·ε^6 ((a) at t = 0) and using (f) with V = vol gives Close(s^498, dens(|dir u|)·vol(K), factor·payload(x)).

*Needs:* 0.23; 0.24; ObstructionToMixing §0.28; PressureLawsAndTaggedPacketsPartIV §5.10; Mathlib `Real.volume_Icc_pi`, `abs_norm_sub_norm_le`, `IsCompact.exists_isMinOn`, `IsCompact.exists_isMaxOn`, `MeasureTheory.setIntegral_mono_on`.

Locators: OAI26lib Housing/Cell.lean (zoneOf_eq, cellCone_iff, Cell.Solid.width_pos, Cell.Solid.sector, Cell.Solid.cone, Cell.Solid.center_mem, Cell.Solid.volume, GoodCell.sector, GoodCell.cone, GoodCell.slope_ball, GoodCell.slope_tag); Housing/Bounds.lean (GoodCell.z_pos, GoodCell.solid, GoodCell.vol_pos, GoodCell.payload_pos, GoodCell.withH, Cell.withH_payload); Housing/Brick.lean (tilted, GoodBrick.cone, BrickCone.vertical_hi); Housing/Mass.lean (radius_abs, GoodCell.radius, Env.factor, factor_eq, dens_close, mass_close).

This section belongs with the sectors and masses of cells and bricks of SimultaneousArithmeticRealization Layer 1; it is stated here because 0.26 and 1.4–1.7 use it.

*Status:* T1.

**Checks.**

- *Brick sectors lie far from cell sectors.* For a good brick b and p in the cone of brickSector(b) with p_∗ = 1, (d) gives 1 ≤ 2·δ·travel(b, p), so |p_a| = travel(b, p) ≥ 1/(2·δ) = 1/(2·ε·s^20) at the active tag; the slopes of the sector of a good cell have |u_k| ≤ 2d at every tag by (b), and 2d < 1/(2·δ). The separation comes from the vertical clause |p_∗ − T·δ| ≤ T·δ·s^10, which forces the travel to be about 1/δ where p_∗ = 1.
- *The clause w_∗ < c_∗ in (c).* Let f(p) = p_1 be the first ballast coordinate, c the momentum with 1 at that coordinate and 0 elsewhere, and w the momentum with every coordinate 1. All hypotheses of (c) hold except w_∗ < c_∗ (here w_∗ = 1 and c_∗ = 0), and the condition reads p_1 ≥ 0 and |p_j| ≤ p_1 for every j other than that coordinate, ∗ included. It holds at the nonzero momentum with p_1 = 1 and every other coordinate 0, whose coordinate at ∗ is 0; that momentum lies in the cone of no sector, as r·dir(u) has the coordinate r at ∗.

### 0.26 The range at an entry of a signed cell table

Let e be valid, S a stock with Fits(e, S), G a signed cell table of S with G(z, x, y) ≠ 0, b = brick y with active tag a and shifts σ, and h real. Prove:

- (a) τ_k(place(z)^h) − τ_k(place(x)^h) = σ_k for the six tags k.
- (b) If |h| ≤ 1, p ∈ cone(cellSector(place(x)^h)), q ∈ cone(brickSector b), p + q ∈ cone(cellSector(place(z)^h)) and (p + q)_∗ = 1, then (1 − s^8)·δ ≤ q_∗ ≤ (1 + s^8)·δ.

Route (T1).
- (a) At the tag H both tags are h and σ_H = 0 by Fits; at the other tags the recentring changes nothing, and the tag rule of the signed cell table G applies.
- (b) place(x)^h and place(z)^h are good (0.25(b)) and b is good (Fits), so CellCone(place(x)^h, p), BrickCone(b, q) and CellCone(place(z)^h, p + q) hold (0.25(a), (b), (d)). Let τ and τ′ be the tags of place(x)^h and place(z)^h and T = travel(b, q) ≥ 0, so that τ′_a = τ_a + σ_a by (a) and
  (T − 1)·σ_a = ((p + q)_a − τ′_a) − (p_a − p_∗·τ_a) + (1 − p_∗)·τ_a − (q_a − T·σ_a).
  At the tag a, CellCone(place(z)^h, p + q) with (p + q)_∗ = 1 bounds the first term by ε/2, CellCone(place(x)^h, p) the second by p_∗·ε/2, and BrickCone(b, q) the last by T·ε·s^10. BrickCone also gives 0 ≤ T·δ·(1 − s^10) ≤ q_∗ ≤ 2·δ·T (0.25(d)), so 0 ≤ p_∗ = 1 − q_∗ ≤ 1 (p_∗ ≥ 0 by CellCone) and 1 − p_∗ = q_∗ ≤ 2·δ·T, while |τ_a| ≤ d. As |σ_a| = 1,
  |T − 1| ≤ ε + T·(2·δ·d + ε·s^10) ≤ ε + T·ε·s^9,
  since 2·δ·d = 2·ε·s^20·d ≤ 2·ε·s^(39/2) ≤ ε·s^19 (d ≤ s^(−1/2)) and s^19 + s^10 ≤ s^9. If T > 2, then T/2 < T − 1 ≤ ε + T/4, so T < 4·ε < 2, which is absurd; hence T ≤ 2 and |T − 1| ≤ ε + 2·ε·s^9 ≤ 2·ε. Finally |q_∗ − δ| ≤ |q_∗ − T·δ| + |T − 1|·δ ≤ 2·δ·s^10 + 2·ε·δ ≤ s^8·δ, as ε ≤ M^(−10) ≤ s^10000.

The library reaches (b) through its pins (rides, locks and the pin of a brick); the route above is the same estimate at the active tag, written directly.

*Needs:* 0.23; 0.24; 0.25.

Locators: OAI26lib Housing/Pin.lean (Gate.tag, Fits.good, Gate.range; the library's route through Ride, Locked, Bridge, Mark, pin_one, BrickCone.ride, Pinned, Pinned.vertical and pin_step).

This section belongs with the pins of SimultaneousArithmeticRealization Layer 1; it is stated here because 1.7 uses it.

*Status:* T1.

**Checks.**

- *Tag H needs Fits.* If brick y had σ_H = 1 (its active tag being another), (a) would fail at the tag H, where τ_H(place(z)^h) − τ_H(place(x)^h) = h − h = 0 ≠ 1.
- *The normalisation.* If p and q satisfy every hypothesis of (b), then 2·p and 2·q satisfy all of them but (p + q)_∗ = 1, the three cones being closed under positive multiples, and 2·q_∗ ≥ 2·(1 − s^8)·δ > (1 + s^8)·δ lies outside the window: (b) needs the normalisation.

### 0.27 Internal types and transfer in a directed universe

These foundations belong in HyperfiniteLengthCategories, Layers 2–3. They are stated here for a general directed system of representations. Fix an ultrafilter U on W, nonempty types J and T of level 0, and maps t_j : W → T. Order J by j ≤ k when t_j = r ∘ t_k for U-most worlds, for some r : T → T, and assume this preorder is directed. Write U_j = (t_j)_*U. The collection's bounded universe is the instance with its worlds, samples and trims; a full ultrapower with W of level 0 is the instance J = {∗}, T = W and t_∗ = id.

(a) For every type A of level u, let B(A) be the classes [a ∘ t_j] in the germs of A-valued functions along U. For D_u = Σ_(A : Type u) A, let type : B(D_u) → B(Type u) be the first projection. An *internal type* I of level u is an element of B(Type u); its elements are the fibre of type over I. Construct a copy of that fibre at level u, with a bijection payload to the fibre. A standard type A gives the constant class ★A, and its elements identify with B(A). Standard elements are constant classes. Representation of I by A_t at j means I = [A_t ∘ t_j]; representation of an element by a_t ∈ A_t means its payload is [(A_t, a_t) ∘ t_j].

Prove the representation API:

- Two families representing elements at j give the same element exactly when they agree for U_j-most samples. Constants embed injectively.
- Reindexing along r with t_j = r ∘ t_k preserves the represented type and element; every finite collection of represented data has a common stage.
- Given a representation of I, every element of I has a representative after such a reindexing. Families with values defined only for U_j-most samples are represented after changing the exceptional samples by a reindexing that is the identity U_j-almost everywhere.
- Each fibre is small at level u: representatives, with their stage and reindexing, form a surjective family indexed by a type of that level.

(b) The notation ★ for a term with internal parameters means evaluation on representatives at a common stage, followed by taking its class; for a proposition it means truth at U_j-most samples. Prove independence of the representation, compatibility with substitution and equality, and transfer of Boolean connectives and quantifiers over internal types, including dependent types and empty fibres. In particular ★(∀x ∈ A_t, P_t(x)) holds exactly when P holds on every element of the internal type, and likewise for ∃. Quantified transfer must allow all later reindexings of the parameters. For nonempty sorts this agrees with the elementary directed union of image ultrapowers of NonstandardExtensionsAndTransfer §1.1(a), (d).

(c) Define internal maps I →ᵢ K and internal predicates on I by ★ of function types and predicates, with evaluation and membership. Prove extensionality, identity, composition, constants, products, dependent pairs and sections, and restriction and patching along internal predicates. Define internal finiteness by ★Finite and internal cardinality |I|ₕ by ★Nat.card. An internally finite I is internally bijective with [|I|ₕ], where [m] = {i ∈ ★ℕ : i < m}; cardinality is invariant under internal bijections and multiplicative on products. Give K = ★ℝ its ordered field structure and standard ordered embedding of ℝ. Its real closedness follows from ValuationsOfOrderedFields §3.4 and the elementary directed-union comparison in (b).

Route. Use germs and common stages for (a), and the image-ultrapower theorem for (b); empty fibres and dependent witnesses use the reindexing in (a). The constructions and identities in (c) are transfers of the corresponding ordinary functions and statements. This gives the typed form of transfer, rather than a new ultrapower theorem.

*Needs:* NonstandardExtensionsAndTransfer §1.1; ValuationsOfOrderedFields §3.4; Mathlib `Filter.Germ`, `Ultrafilter.map`, `Small`, `Shrink`, `Nat.card`, `Finite`.

Locators: OAI26lib RankCircuits/NSA/Boot.lean (GermKit.G, GermKit.Fiber, payload, Rep, Rep.exists_rep, Rep.eq_iff), Runtime.lean (tr_eq, tr_ex, tr_all), Internal.lean (Arr, IPred, HFinite, hcard), and Algebra.lean (the Field, LinearOrder and IsStrictOrderedRing instances on Hy, std_strictMono, std_add, std_mul), for K = ★ℝ, written ℝˢ in Real.lean. These give the collection's instance; the route above applies to every directed system specified here.

*Status:* definitions and their API; the stated route applies to every directed universe of 0.27.

**Checks.**

- For U principal at w, [a ∘ t_j] is the constant class of a(t_j(w)); ★∅ has no elements and ★{0, 1} has exactly two. Existential transfer on ★∅ is false on both sides, and universal transfer is true on both sides.
- At a common stage, adding the constant families 2 and 3 gives the constant class 5. Directedness is what makes a common stage available for nonconstant families too.

### 0.28 Probes, spaces and legality

This section belongs in HyperfiniteLengthCategories, Layers 3–4. In the universe of 0.27 fix an internal natural H exceeding every standard natural. An internal type I is *testable* if it is internally finite and |I|ₕ ≤ H^n for some standard n ∈ ℕ. A *probe* is a testable internal type at level 3. Prove closure of testability under internal subsets, finite products and disjoint unions, and that every testable type is an internal retract of a probe, using an internal bijection with [|I|ₕ] and a universe lift. Empty types are testable. The one-stage ultrapower over a nonprincipal ultrafilter on ℕ, with H = [n ↦ n], is an instance of these standing data.

(a) A *space* consists of a carrier and a class of maps from each probe into it, called plots. Require every map from an empty probe to be a plot, closure under internal reindexing between probes, and closure under patching two plots along an internal predicate. A *law* on A is a coding map A → S into a space S. Families in types carrying laws into the same space are plots when their codes are plots. An element is *legal* if its constant family is a plot on every probe. Prove locality under an internal bipartition and that every member of a plot is legal.

(b) Construct product spaces with componentwise plots, pullbacks of laws, laws on subtypes, and the trivial space in which every family is a plot. Proofs have the trivial law. Define the relation space S ⇒ T: a family R_i of relations is a plot if, after every internal reindexing r : J →ᵢ I, any plot x_j and any family y_j satisfying R_(r(j))(x_j, y_j) give a plot y. A dependent function f is coded by the relation of pairs (code x, code(f x)). Define the witness space of S on predicates of S: a family of predicates is a plot when it has a plot of witnesses. A relation R ⊆ A × B, with A carrying a law, gives B the presented law b ↦ {code a : R(a, b)}.

(c) For an internal type I, use its internal families as plots and code elements into the internal type ★D_u by (I, x). Prove that these form a space and that every element is legal. A family into I over a probe is a plot exactly when it is internal. A legal map from a testable internal type to any internal type is internal, including predicates and dependent sections. Give propositions the coding by their standard truth values, so a plotted family of propositions on a probe is exactly an internal predicate.

(d) Prove the legality calculus: identities, composition, evaluation, pairing, projections and internal quotation preserve plots; legal functions are precisely those that carry plots of arguments to plots of values. A family on a probe is a plot exactly when it is legal as a function. For a presented law, a family on a testable type is legal exactly when it admits a legal family of witnesses. For internal families of types, legal dependent sections over testable indices are evaluations of internal sections. These statements include empty indices.

Route. Patching gives locality by retracting onto each nonempty part. The relation and witness spaces satisfy the axioms by locality and internal reindexing. Internal plots are closed under patching by 0.27(b). Evaluate a legal map on the identity plot of a probe, and pass from probes to testable domains along their retractions. Presented families lift by the definition of the witness space and the same retractions.

*Needs:* 0.27; Mathlib `Filter.hyperfilter`.

Locators: OAI26lib RankCircuits/NSA/Horizon.lean (Testable, Probe), Law.lean (Space, Law, Plot, Legal, Space.hom, Space.witness, Law.present), InternalLaw.lean (plot_internal, Testable.exists_retract, Legal.internal, Legal.dinternal), LegalRules.lean and Present.lean (legal_family_present_iff).

*Status:* definitions and their API; the stated route applies to every directed universe of 0.27.

**Checks.**

- On the internal interval [H], the function that is 1 at standard naturals and 0 elsewhere is a plot into the trivial space on ★ℕ but is not an internal plot: its 1-fibre would have a greatest member m, whereas m + 1 is another standard member below H. Thus declaring all families internal gives the wrong legality law.
- Patching the constant values 2 and 3 on the two-point probe along {0} gives (2, 3), an internal plot; its sum after swapping the coordinates is the constant plot (5, 5). The empty probe has exactly one family into any fixed carrier, regardless of that carrier's legal elements.

### 0.29 Scales, residue values and precisions

This section belongs in HyperfiniteLengthCategoriesPartII, Layers 1–2, and, for precisions, HyperfiniteLengthCategoriesPartIII, Layer 1. Let K = ★ℝ and let H also denote the image in K of the horizon of 0.28. Use the growth classes of ValuationsOfOrderedFields §4.1. A *scale* is a growth class strictly below [H]. Its value v(G) is 2 for the least class, and max(2, |r_G|) for a chosen representative r_G otherwise. Set P_G = {x : |x| ≤ v(G)^n for some standard n} and m_G = {x : |x| < v(G)^(−n) for every standard n}; call their elements moderate and tiny, respectively. The order of scales is inclusion of P_G. These are the convex rings and their maximal ideals of ValuationsOfOrderedFields §2.3, and v(G) is below H in the sense v(G)^n < H for every standard n.

Choose, using ValuationsOfOrderedFields §3.3, a maximal subfield C_G of P_G containing the standard reals. Write R_G for this ordered field, val : R_G → K for its inclusion, and res : K → R_G for the residue retraction on P_G, extended by zero outside P_G. In particular val x − val y ∈ m_G if and only if x = y. Equip R_G with the presented law whose witnesses for y are moderate x ∈ K with res x = y.

Prove the API of these specialisations:

- The scales form a linear order with least element [2], v(G) ≥ 2 and [v(G)] = G. If G ≤ G′, then P_G ⊆ P_G′ and m_G′ ⊆ m_G. Moderate elements form a ring and tiny elements its ideal, so their usual addition, negation and multiplication closure rules hold.
- Every R_G-element is legal. A family in R_G over a testable index is legal exactly when it has an internal family of moderate lifts. Addition, negation and multiplication in R_G are legal, as is res on moderate arguments. No legality of val or of res on all K is required.
- An internal type is *G-small* when it is internally finite and its cardinality lies in P_G. G-small types are testable; they are closed under internal subsets, finite products and disjoint unions, and a G-small type is G′-small for G ≤ G′.
- A *precision* at G is a pair (q, u) with q ≤ G a scale and 0 < u ∈ R_G. An x ∈ R_G vanishes at this precision if val(x/u) ∈ m_q. At the finest precision ⊤ = (G, 1), vanishing is equivalent to x = 0. Vanishing is closed under sums and differences; q-small implies G-small.

Route. Apply the cited valuation results to the real closed field of 0.27; the standard reals lie in every P_G. For legality take moderate internal lifts, operate on them and use the residue homomorphism. For smallness, |I|ₕ ≤ v(G)^n < H, while product and sum cardinalities are bounded by another standard power. Vanishing is membership in the additive subgroup u·m_q; at ⊤ use C_G ∩ m_G = {0}.

*Needs:* 0.27; 0.28; ValuationsOfOrderedFields §2.3; ValuationsOfOrderedFields §3.3; ValuationsOfOrderedFields §4.1.

Locators: OAI26lib RankCircuits/NSA/Scale.lean (Scale, Scale.v, Scale.Mod, Scale.Tiny), Coefficient.lean (Scale.coefficient), Residue.lean (Scale.R, Scale.res), ResidueLaw.lean (Legal.liftRes), and RankCircuits/HX/Obs.lean (Obs, Obs.Vanish, vanish_top).

*Status:* definitions and their API; the stated route applies to every directed universe of 0.27.

**Checks.**

- The classes of 0 and 2 coincide, but their scale value is 2, not 0. At this scale a nonzero infinitesimal ε has res ε = 0, while res(ε/ε) = 1 and res ε/res ε = 0; division cannot be passed through residue without a non-tiny denominator.
- At ⊤, 0 vanishes and 1 does not: |0| < 2^(−n) for every n, whereas 1 < 2^0 fails. For q < G, v(G)^(−1) is q-tiny but not G-tiny, since v(G)^(−1) < v(G)^(−2) fails. This pins the direction of precision.

### 0.30 Signatures for internal families

This section belongs in HyperfiniteLengthCategoriesPartIII, Layer 1. A *system of knobs* has wires A, abelian groups Arr(A, B), and a predicate of arity on internal index types of level 0. Wires have a law into the internal tagged values of level 1, arrows into those of level 0, and every wire and arrow is legal. Its operations are a binary product A × B, identities, composition, pairing, projections and injections; and, for each internal I and wire family W_i, a wire ΠW, tuple maps from families of arrows A → W_i, evaluations ΠW → W_i, diagonal A → Π_I A, injections W_i → ΠW, and subtotal_p : Π_I A → A for internal predicates p on I. Define block(f) by tuple(i ↦ f_i∘eval_i) and codiag as subtotal over all indices.

Call the knobs *coherent* when all binary operations, including arrow addition and negation, are legal; the indexed operations are legal on arities; and the following identities hold:

- fst∘inl = id, snd∘inr = id, fst∘inr = 0, snd∘inl = 0, and inl∘fst + inr∘snd = id; fst∘⟨f, g⟩ = f and snd∘⟨f, g⟩ = g.
- At every arity I, eval_i∘diag = id, subtotal_∅ = 0 and subtotal_(p∪{i}) = eval_i + subtotal_p for i ∉ p. For legal W and f, eval_i∘tuple(f) = f_i; for legal W, eval_j∘single_i is id when i = j and 0 otherwise.
- At every arity I, codiag∘single_i = id for a constant wire family, and f∘codiag = codiag∘block(i ↦ f).

A *signature at G* is coherent knobs for which every G-small type is an arity. No associativity or distributivity of the wire composition is added to coherence; its action on pins in 0.31 supplies the identities needed for the maps of objects.

For every signature, prove legality of the derived product arrows, swap, addition and subtraction arrows, block and codiag, by composition of its legal operations. The definition retains arbitrary coherent knobs; it does not restrict wires to abelian groups or arrows to internal homomorphisms.

*Needs:* 0.27; 0.28; 0.29; Mathlib `AddCommGroup`, `AddMonoidHom`, `Finset.sum`.

Locators: OAI26lib RankCircuits/HX/Signature.lean (Knobs, Knobs.Coherent, Sig) and its derived operations Arr.prod, swap, add, sub, block and codiag.

*Status:* definitions and their API; the statements hold for every signature and length category satisfying the stated axioms.

**Checks.**

- For the finite-index operations of abelian groups, on ℤ², subtotal_({0})(2, 3) = 2 and codiag(2, 3) = 5 = 3 + 2. Replacing subtotal_(p∪{i}) by subtotal_p would give codiag = 0 and violate codiag∘single_0 = id on ℤ.
- One zero wire with only its zero arrow satisfies all the identities, including id = 0. Thus signatures do not assert the existence of a nonzero object.

### 0.31 Length categories at a scale

This section belongs in HyperfiniteLengthCategoriesPartIII, Layer 2. For a scale G and a signature kx, a *length category* consists of abelian groups Pin_s(A), one for every precision s and wire A, and types of zones U of each A. A zone has a subgroup U_s of Pin_s(A) at each s and a length len U ∈ R_G. An arrow f : A → B acts Pin_s(A) → Pin_s(B), additively both in the pin and in f, with id acting as identity and g∘f acting as successive application. The remaining axioms are:

- Zones are determined by their subgroups at ⊤. Write U ≤ V for U_⊤ ⊆ V_⊤; length is monotone. Whenever U ≤ V, at every s the reverse inclusion V_s ⊆ U_s holds exactly when len V − len U vanishes at s.
- There are zones ⊥, f(U), ker(U, f) and U × V, whose subgroups at every s are respectively {0}, the image of U_s, its intersection with the kernel of f, and the pairs of elements of U_s and V_s under the two projections. They satisfy len ker(U, f) + len f(U) = len U.
- Pins at each precision and zones carry laws into spaces, all their elements being legal. Pin zero and addition, arrow action, length, and the four zone operations above are legal. For legal families of wires, zones U_i, arrows f_i and pins y_i in f_i(U_i), indexed by a probe, there is a legal family x_i ∈ U_i with f_i x_i = y_i.
- For q-small I, with s = (q, u), there is a legal tuple map from families of pins of A_i to Pin_s(ΠA). For legal A and x, its i-th evaluation is x_i; for legal A all pins of ΠA with the same evaluations are equal. For G-small I there is a legal product-zone operation ΠU; at any s for which I is q-small, a pin lies in ΠU precisely when all evaluations lie in U_i, provided A and U are legal.
- The data also carry an arbitrary additional predicate on families of zones indexed by internal types of level 3. No axiom below depends on its value; the collection includes this field with default value true.

This is a definition on all signatures and all scales of 0.29, with the signature supplied as data. No transport between different pin precisions is assumed. Write U ⊆[s] V for U_s ⊆ V_s. Prove that ≤ implies ⊆[s] for every s; indeed the kernel of subtraction on U × V represents the intersection at all precisions, and extensionality at ⊤ identifies it with U when U ≤ V. The other zone laws are in 0.32.

*Needs:* 0.28; 0.29; 0.30; Mathlib `AddCommGroup`, `AddSubgroup`.

Locators: OAI26lib RankCircuits/HX/Basic.lean (HX, all its fields), Pin.lean (pair, fst_pair, snd_pair, eta), and Zone.lean (Zone.le_iff, Zone.leAt_iff).

*Status:* definitions and their API; the statements hold for every signature and length category satisfying the stated axioms.

**Checks.**

- In the zero system, pins and zones are singletons and len = 0; the length and detection equations are 0 + 0 = 0 and 0 = 0 at every precision, including empty products.
- Detection cannot be replaced by monotonicity and rank–nullity. With ordinary vector-space pins and subspaces, assigning length 0 to every subspace satisfies 0 + 0 = 0 for rank–nullity, but at ⊤ the inclusion 0 ⊂ ℚ has length difference 0 without ℚ ⊆ 0. This tests the axioms on finite linear data, not an assertion that finite-dimensional spaces furnish every internal product.

### 0.32 Zones, subquotients and their dimensions

This section belongs in HyperfiniteLengthCategoriesPartIII, Layers 2–3. In any length category of 0.31, define the intersection of zones U, V of A as the first projection of ker(U × V, fst − snd), and their sum as the image of U × V under fst + snd. For f : A → B, define where(U, f, V) as the first projection of ker(U × V, f∘fst − snd). Prove that their pins are, at every precision, respectively intersections, sums and {x ∈ U_s : f x ∈ V_s}. Set dim U = len U and D(U, V) = dim U − dim(U ⊓ V).

Prove the zone API:

- Zones form a modular lattice with least element ⊥; the constructions above are legal. The bottom zone has length zero. Dimension is nonnegative and strictly increasing on strict inclusions. The formula dim(U ⊓ V) + dim(U ⊔ V) = dim U + dim V holds, as do dim(U × V) = dim U + dim V and dim ker(U, f) + dim f(U) = dim U.
- U ⊆[s] V exactly when D(U, V) vanishes at s; in particular D(U, V) = 0 exactly when U ≤ V. These relations are preorders, and the relation at ⊤ is ≤.

An *object* X is a wire A and zones den ≤ num. Its group X_s at s is num_s modulo den_s; write view for the quotient map. Code objects by (A, num, den), and give their elements the presented law from numerator pins. A *subobject* is a zone U with den ≤ U ≤ num. Its elements are the views of U_s, its dimension is dim U − dim den, and dim X = dim num − dim den. Prove that subobjects form a bounded modular lattice; their bottom and top are den and num, their meet and join are zone intersection and sum, and all these operations are legal. Dimension is nonnegative, detects bottom and is additive on the lattice identity above; inclusion at s is detected by vanishing of dim U − dim(U ⊓ V). A family of object-elements on a testable domain is legal exactly when it lifts to a legal family of numerator pins.

Route. Kernel and image axioms give all membership descriptions. Rank–nullity on the projections, the subtraction arrow and the addition arrow gives the dimension identities, with len ⊥ = 0 obtained from rank–nullity on the identity of the bottom zone. Detection applied to U ⊓ V ≤ U gives the vanishing criterion. The object statements restrict the zone lattice to [den, num] and subtract dim den; legality of elements is the presented-law lifting rule of 0.28.

*Needs:* 0.28; 0.29; 0.30; 0.31; Mathlib `QuotientAddGroup.mk`, `IsModularLattice`.

Locators: OAI26lib RankCircuits/HX/Zone.lean, ZoneDim.lean (dim_bot, dim_prod, dim_ker_add_image, dim_inf_add_sup), Object.lean (Obj, Obj.El, Obj.view, Obj.plot_el), and Sub.lean (Obj.Sub, Obj.Sub.dim, Obj.dim).

*Status:* definitions and their API; the statements hold for every signature and length category satisfying the stated axioms.

**Checks.**

- On finite linear data, a plane P in ℚ³ modulo a line ℓ ⊂ P has dimension 2 − 1 = 1, whereas P modulo 0 has dimension 2 − 0 = 2. The numerator alone cannot determine an object's dimension.
- For the coordinate lines U, V in ℚ², dim(U ⊓ V) + dim(U ⊔ V) = 0 + 2 = 1 + 1, and D(U, V) = 1 − 0 = 1. For U = V both sides of the lattice identity are 2 and D(U, U) = 0.

### 0.33 Graph maps and their legal families

This section belongs in HyperfiniteLengthCategoriesPartIII, Layer 3. An arrow of wires descends between objects X and Y when it carries num_X into num_Y and den_X into den_Y. Define its action by view p ↦ view(f p), and define X × Y by the products of their numerator and denominator zones. Prove that descending arrows, their actions, binary products and the product, sum and inverse operations on object-elements are legal, with their usual additive identities.

A relation X → Y is a subobject of X × Y. Construct its domain and range by the projections, its inverse by swapping, its vertical part {y : (0, y) ∈ R}, its kernel {x : (x, 0) ∈ R}, and relational composition by intersection and projection in X × Y × Z. Prove the indicated membership descriptions at every precision and legality of these operations. A relation is a graph at s precisely when every x ∈ X_s has exactly one related y ∈ Y_s, equivalently when its domain contains X_s and its vertical part has only zero at s. A graph at ⊤ is a graph at every precision, by 0.32's inclusion criterion.

A *map* X → Y is a relation that is a graph at ⊤; give maps the law of their graph. Prove the following API:

- Every map acts additively at every precision and is determined by its action at ⊤. Identity and composition come from the diagonal and composition of relations. With addition and negation defined by the graphs of pointwise operations, each set of maps is an abelian group and composition is associative, unital and bilinear. These operations, evaluation, pairing and the maps of descending wire arrows are legal.
- Define f(U) and f⁻¹(V) by relational image and preimage, ker f = f⁻¹(⊥), range f = f(⊤). Their elements are the images and preimages at every s. Prove their Galois connection, monotonicity, preservation of joins by images and meets by preimages, and compatibility with composition. Prove f⁻¹(f(U)) = U ⊔ ker f and f(f⁻¹(V)) = V ⊓ range f.
- Prove dim(U ⊓ ker f) + dim f(U) = dim U, and hence dim ker f + dim range f = dim X. All these constructions are legal. Over a testable index, for legal families X_i, Y_i, f_i : X_i → Y_i, subobjects U_i and elements y_i ∈ f_i(U_i), there are legal x_i ∈ U_i with f_i(x_i) = y_i.

Route. Descending maps pass to the quotient groups. Images, kernels and products of zones construct the relation operations. Lift a plotted family in a relation's domain through its first projection, using the lifting axiom of 0.31, and take the second projection; for a graph uniqueness makes this its evaluation. Extensionality at ⊤ proves the map laws. Apply rank–nullity to both projections of graph f intersected with U × Y to obtain the last formula.

*Needs:* 0.28; 0.30; 0.31; 0.32; Mathlib `GaloisConnection`, `AddCommGroup`.

Locators: OAI26lib RankCircuits/HX/External.lean (Descends), Prod.lean (Obj.prod), Rel.lean (Obj.Sub.after, Obj.Sub.lift_dom), Graph.lean (Obj.Sub.IsGraph, IsGraph.atObs, legal_run), Hom.lean (Hom, Hom.ext, Hom.comp, the AddCommGroup instance), and Image.lean (Hom.image, Hom.preimage, Hom.ker, Hom.dim_inf_ker_add_image, Hom.lift_image).

*Status:* definitions and their API; the statements hold for every signature and length category satisfying the stated axioms.

**Checks.**

- On finite linear data the projection ℚ² → ℚ has kernel dimension 1 and image dimension 1, so rank–nullity reads 1 + 1 = 2. For the zero endomorphism of a line, f(f⁻¹(⊤)) = 0 = ⊤ ⊓ range f, rather than ⊤, and its kernel has dimension 1.
- The full relation ℚ × ℚ has two outputs 0 and 1 at input 0 and is not a graph; the diagonal has the unique output x at x. The identity of the wire ℚ descends from (ℚ, ℚ, 0) to (ℚ, ℚ, ℚ), but not back: the latter denominator would have to map into 0.

### Examples

The witness environment of ObstructionToMixing §0.28 (Checks) with its good cell and good brick; a stock of one colour, one label and one slot with these, which fits it; the table 0 and its activation problems.

### Dependencies

0.23 uses ObstructionToMixing §0.28 and PressureLawsAndTaggedPacketsPartIV §5.10. 0.24 uses 0.23, PressureLawsAndTaggedPacketsPartIV §5.10 and ActivationOfProjectedProductsPartII §4.14. 0.25 uses 0.23, 0.24, ObstructionToMixing §0.28, PressureLawsAndTaggedPacketsPartIV §5.10 and Mathlib's volume of a box, compactness and set integrals. 0.26 uses 0.23–0.25.

Section 0.27 uses NonstandardExtensionsAndTransfer §1.1, ValuationsOfOrderedFields §3.4 and Mathlib; 0.28 uses 0.27. Section 0.29 uses 0.27–0.28; ValuationsOfOrderedFields §2.3; ValuationsOfOrderedFields §3.3; ValuationsOfOrderedFields §4.1. Section 0.30 uses 0.27–0.29; 0.31 uses 0.28–0.30; 0.32 uses 0.28–0.31; and 0.33 uses 0.28 and 0.30–0.32.

## Layer 1: Actions of a stock and panel activation

This layer defines actions of a stock on an object of a length category, closes scalars and signed cell tables under products, negatives, post and pre, defines pieces, panels, packs and packed pieces, weighs sets of slots, puts frame boxes around the boxes of a panel, and builds from a pack a matrix certificate of its activation problem, which proves that packed pieces leaving out little input weight have ready tables.

### 1.1 Actions of a stock on an object

Fix a directed internal universe and horizon as in 0.27–0.28. Let G be a scale (0.29), kx a signature (0.30), C a length category at G with signature kx (0.31) and V an object of C (0.32). Let e be an internal environment and S an internal stock with e's number d: elements of the internal types ★Env and ★Stock(d) of the types of environments (ObstructionToMixing §0.28(a)) and of stocks with dimension d (0.23(d)) (0.27).

An *action* of S on V consists of a map scalar from the internal integer matrices on slots × slots to the maps V → V and a map gate from the internal tables to the maps V → V (0.33), such that:

- scalar and gate are legal (0.28);
- scalar(identity) = id;
- scalar(mul(a, b)) = scalar(a)∘scalar(b) for internal scalars a and b;
- scalar(a + b) = scalar(a) + scalar(b) for scalars a, b with a + b a scalar, and gate(a + b) = gate(a) + gate(b) for signed cell tables a, b with a + b a signed cell table;
- gate(post(u, a)) = scalar(u)∘gate(a) and gate(pre(a, u)) = gate(a)∘scalar(u) for a scalar u and a signed cell table a;
- gate(a) = 0 for a signed cell table a with Missing(e, S, a);
- gate(a)∘gate(b) = gate(c)∘gate(d) for signed cell tables a, b, c, d with Square(e, S, a, b, c, d).

The predicates "scalar", "signed cell table", Missing and Square are those of 0.24 read at internal data by the quotation ★; the maps are total, and each law is asked only where its hypotheses hold. The collection's action is this definition in its bounded universe with its horizon.

API (each by the laws above):

- scalar(0) = 0 and gate(0) = 0, from additivity at a = b = 0 (0 is a scalar and a signed cell table, and 0 + 0 = 0); and scalar(−u) = −scalar(u), gate(−a) = −gate(a) for a scalar u and a signed cell table a (1.2(c), (d)).
- For scalars u, v and a signed cell table a: gate(post(u, pre(a, v))) = scalar(u)∘gate(a)∘scalar(v) (1.2(d) makes pre(a, v) a signed cell table).

Route. The bullets of the API: additivity with u + (−u) = 0, and the two composition laws applied in turn.

*Needs:* 0.23; 0.24; 1.2; ObstructionToMixing §0.28; 0.27; 0.28; 0.29; 0.30; 0.31; 0.32; 0.33.

The veto of ObstructionToMixingPartIII quantifies over actions of an internal stock S and, for a hyperreal L, asks of them that the gate of every internal table g with ★Ready(1/L, g) have kernel ⊥; in its route S is the internal stock of an internal stage p and L the real of p. That hypothesis, activity, is not a law of an action.

Locators: OAI26lib Housing/Action.lean (Action, with the fields scalar, gate, legal_scalar, legal_gate, identity, mul, add_scalar, add_gate, post, pre, missing, square).

*Status:* definition; the API T1.

**Checks.**

- *The zero object.* On V = 0 every map V → V is 0 = id, so the constant maps scalar = gate = 0 form an action, the only one.
- *Gates may vanish.* gate ≡ 0 satisfies every law that involves gates (additivity, post, pre, Missing, Square), so the definition leaves room for an action with no information in its gates. Activity, the injectivity at ready tables that ObstructionToMixingPartIII assumes of the internal stock of an internal stage p (L the real of p, as above), does not exclude it on V = 0, where ker 0 = ⊤ = ⊥ and the action of the previous Check is active. It excludes it on an object of length 1, where ⊤ ≠ ⊥ (dim ⊤ = 1 and dim ⊥ = 0, 0.32), as soon as some internal table g has ★Ready(1/L, g): the zero map gate(g) has kernel 0⁻¹(⊥) = ⊤ (0.33). For the internal stock of an internal stage the walk is such a table, ready at 1/L by 3.15 and transfer (0.27(b)); 3.15, a later section, is used by this Check only, and 1.1 does not need it.
- *scalar is not constant.* On a nonzero V the constant map scalar ≡ id fails additivity at a = b = 0, which forces scalar(0) = 2·scalar(0), that is scalar(0) = 0 ≠ id.
- *The order of composition.* With the witness of the Conventions, mul(a, b) = a and mul(b, a) = 0: the law scalar(mul(a, b)) = scalar(a)∘scalar(b) gives scalar(a)∘scalar(b) = scalar(a) and scalar(b)∘scalar(a) = scalar(0) = 0, while the reversed reading would give scalar(b)∘scalar(a) = scalar(a) and scalar(a)∘scalar(b) = 0; the two agree on this pair only when scalar(a) = 0, and the transposed model of the Conventions satisfies the reversed reading with scalar(a) ≠ 0.

### 1.2 Closure of scalars and signed cell tables

Let S be a stock. Prove:

- (a) If mul(u, v)(z, x) ≠ 0, then u(z, i) ≠ 0 ≠ v(i, x) for some slot i. Likewise u(z, i) ≠ 0 ≠ G(i, x, y) for some i if post(u, G)(z, x, y) ≠ 0, and G(z, i, y) ≠ 0 ≠ u(i, x) for some i if pre(G, u)(z, x, y) ≠ 0.
- (b) Let u be a scalar. If u(z, x) ≠ 0, then place(z) = place(x). If u(z, i) ≠ 0, then mul(u, v)(z, x) = u(z, i)·v(i, x) and post(u, G)(z, x, y) = u(z, i)·G(i, x, y) for every matrix v, table G, slot x and label y. If u(i, x) ≠ 0, then mul(v, u)(z, x) = v(z, i)·u(i, x) and pre(G, u)(z, x, y) = G(z, i, y)·u(i, x).
- (c) 0 and the negatives of scalars are scalars; identity and the products of scalars are scalars.
- (d) 0 and the negatives of signed cell tables are signed cell tables, and so are post(u, G) and pre(G, u) for a scalar u and a signed cell table G.

Route (T1). (a) A finite sum with a nonzero value has a nonzero term. (b) A nonzero entry joins two slots of one colour, so their cells agree; a row of u has at most one nonzero entry, so the sum defining mul(u, v)(z, x) or post(u, G)(z, x, y) has one term, and columns likewise for mul(v, u) and pre. (c) For 0 and −u every clause of a scalar is unchanged: the entries keep their absolute values and their places. identity has the entries 0 and 1, the 1s on the diagonal, one in each row and each column, each joining a slot to itself. By (a) and (b), an entry of mul(u, v) is a product of entries of absolute value at most 1, two nonzero entries of one row pass through the one nonzero entry of that row of u and then of v, so they coincide, columns likewise, and colours compose. (d) Entries keep absolute value at most 1 as in (c), and the tag rule holds because place(z) = place(i) for post and place(i) = place(x) for pre.

*Needs:* 0.24.

Locators: OAI26lib Housing/Closure.lean (edge_mul, edge_post, edge_pre, place, row_zero, col_zero, mul_left, mul_right, post_apply, pre_apply, Scalar.mul, Scalar.neg, Scalar.zero, Scalar.identity, Gate.zero, Gate.neg, Gate.post, Gate.pre).

*Status:* T1.

**Checks.**

- *Sums of scalars leave the class.* For a stock with at least one slot x, identity + identity has the entry 2 at (x, x), whose absolute value exceeds 1, so it is not a scalar; this is why the additivity of 1.1 is asked only where the sum is again a scalar. On a stock with no slot the only matrix is 0, and identity + identity = 0 is a scalar.
- *The colour clause in products.* If u is a scalar and v the matrix with the single entry v(1, 0) = 1 between slots of different colours, then mul(u, v) need not be a scalar: for u = identity it is v, whose nonzero entry joins two colours; (c) asks both factors to be scalars.

### 1.3 Pieces, panels and packs

Let e be an environment and S a stock with e's d.

(a) A *piece* P consists of sets P_x of input slots, P_y of labels and P_z of output slots, and a relation edge(x, y, z) on slots × labels × slots; its table is table_P(z, x, y) = 1 if edge(x, y, z) and 0 otherwise. P is *good* if each edge (x, y, z) has x ∈ P_x, y ∈ P_y, z ∈ P_z and τ_k(place z) − τ_k(place x) = σ_k(brick y) for the six tags k. The *union* of a family of pieces P_k (k ∈ K) unites the three sets and the edges. The family is *split* if each slot lies in the input set of at most one P_k, each label in the label set of at most one, and each slot in the output set of at most one.

(b) A *panel* A consists of finite types I (columns), R (rows), J (pairs) and T (tiles), a map tile : J → T, slot sets X(i, j), label sets Y(r, i, u) and slot sets Z(r, j) (i ∈ I, r ∈ R, j ∈ J, u ∈ T), reals z (the level) and t (the ratio), tags τ ∈ ℝ^6, a shift σ ∈ ℝ^6, an active tag a, widths w ∈ ℝ^d, centres c(j) ∈ ℝ^d and offsets b(u) ∈ ℝ^d, and scores f_x(j), f_y(u), f_z(j) : ℝ^d → ℝ. Its rectangles are rx(j) = (c(j), w), ry(u) = (b(u), t·w) and rz(j) = (c(j) + b(tile j), (1 + t)·w); payload(A) = Π_i w_i/z^(d+8); "core" means core(·, s^100). A is *valid* for a piece P when all of the following hold:

- zmin ≤ z ≤ M, s ≤ t ≤ 10, |τ_k| ≤ d and |σ_k| ≤ 2d for every tag k, |σ_a| = 1 and σ_0 = 0;
- 1/M ≤ w_i ≤ 1, |c(j)_i − z| ≤ 1 and |b(u)_i − t·z| ≤ 1 for every i, j and u;
- (cols) #{j : tile j = u} ≤ s^21000·#I for every tile u; (rows) (1 − s²)·#I·(1 + t)^8 ≤ #R;
- (room) Up(s^100, weight(X(i, j)), payload(A)) for every i and j;
- X(i, j) ⊆ P_x, Y(r, i, u) ⊆ P_y and Z(r, j) ⊆ P_z; (full) every x ∈ P_x lies in some X(i, j);
- (interchange) edge(x, y, z) and x′ in the X(i, j) of x give edge(x′, y, z), and likewise for two labels of one Y(r, i, u) and two slots of one Z(r, j);
- (match) x ∈ X(i, j), y ∈ Y(r, i, tile j) and z ∈ Z(r, j) give edge(x, y, z);
- (cover) every point of core(rx(j)) lies in the box of some x ∈ X(i, j) with τ(place x) = τ; every point of core(ry(u)) lies in the box of some y ∈ Y(r, i, u) whose brick has active tag a and shifts σ; and every point of core(rz(j)) lies in the box of some z ∈ Z(r, j) with τ(place z) = τ + σ;
- the scores are continuous, and (score) f_x(j)(p) + f_y(tile j)(q) = f_z(j)(p + q) for all p, q ∈ ℝ^d;
- (select) if some x ∈ X(i, j), y ∈ Y(r, i′, u) and z ∈ Z(r′, j′) have edge(x, y, z), and p ∈ core(rx(j)), q ∈ core(ry(u)) and p + q ∈ core(rz(j′)) have f_x(j)(p) + f_y(u)(q) ≤ f_z(j′)(p + q), then i = i′, r = r′, j = j′ and tile j = u.

(c) A *pack* consists of a finite type K, a split family of good pieces P_k (k ∈ K) and panels A_k valid for P_k; its *output* out is the union of the P_k. A piece is *packed* if it is the output of a pack.

Prove:

- (d) The output of a pack is good, and every edge of out through an input x ∈ (P_k)_x, a label y ∈ (P_k)_y or an output z ∈ (P_k)_z is an edge of P_k. A packed piece is good, and its table is a signed cell table with entries in {0, 1}. A good piece with a panel valid for it is packed, and the union of a split finite family of packed pieces is packed.

Route (T1). An edge of some P_k′ has its input in (P_k′)_x, its label in (P_k′)_y and its output in (P_k′)_z, because P_k′ is good, so splitness forces k′ = k. The table of a good piece takes values in {0, 1} and its nonzero entries satisfy the tag rule. One piece with one valid panel: K a point. Union: choose a pack M_k for each piece; the pack indexed by the pairs (k, k′), k′ a piece of M_k, is split because the family and each M_k are, and its output is the union.

*Needs:* 0.23; 0.24; ObstructionToMixing §0.28.

Locators: OAI26lib Housing/Panel.lean (Stock.weight, Piece, Piece.table, Piece.Good, Piece.Good.gate, Piece.union, Piece.Split, Panel, Panel.rx, Panel.ry, Panel.rz, Panel.payload, Panel.Touches, Panel.Valid, Pack, Pack.out, Piece.Packed); Housing/Pack.lean (out_good, out_iff_x, out_iff_y, out_iff_z, Packed.good, packed, Packed.union).

*Status:* definitions; (d) T1.

**Checks.**

- *The empty pack.* The empty family is split; its union, the empty piece, is packed, and its table is 0.
- *Splitness is needed.* Let two good pieces share the input slot x, with edges (x, y, z) in the first and (x, y′, z′) in the second. Their union has both edges through x, so the clause "every edge of out through x ∈ (P_1)_x is an edge of P_1" fails for (x, y′, z′); the family is not split.
- *A panel with no columns.* If I is empty, (cols) gives #{j : tile j = u} ≤ 0 for every tile, so J is empty, and (full) forces P_x = ∅; every remaining clause is vacuous or numerical (take T empty, or the scores f_y continuous). So a good piece with no input slot, hence no edge, has a valid panel as soon as the numbers z, t, τ, σ, a and w satisfy the first two clauses, and is packed.

### 1.4 Weights of sets of slots

Let e be valid and S fit e. Prove: weight(all slots) = Σ_x payload(place x); weight(∅) = 0; if payload(place x) = c for every x ∈ X, then weight(X) = #X·c; payloads are positive; weight is nonnegative and monotone, positive on nonempty sets, and weight(all slots) > 0; and if every x ∈ X lies in some Y_i, i in a finite set, then weight(X) ≤ Σ_i weight(Y_i).

Up and Close add over finite sets at the same width: Up(a, f_i, g_i) for every i of a finite set gives Up(a, Σ_i f_i, Σ_i g_i), and likewise for Close (ObstructionToMixing §0.28(c), (d)).

Route (T1). Payloads of good cells are positive (0.25(b)), and Fits makes every cell good and gives a slot; monotonicity and positivity are those of a finite sum of nonnegative terms; for the cover bound, bound the indicator of X by the sum of the indicators of the Y_i and exchange the two finite sums.

*Needs:* 0.23; 0.25; 1.3; ObstructionToMixing §0.28.

Locators: OAI26lib Housing/Weight.lean (weight_univ, weight_empty, weight_sum, weight_const, payload_pos, weight_nonneg, weight_pos, full_pos, weight_mono, weight_cover); Housing/Sums.lean (const, prod, comm, le, nonneg, single_le, Up.fsum, Close.fsum).

*Status:* T1.

**Checks.**

- *Overlaps are paid for.* For X = {x} and Y_1 = Y_2 = {x} with payload c > 0, weight(X) = c < 2c = weight(Y_1) + weight(Y_2): the cover bound counts overlaps and is not an equality.
- *Positivity needs Fits.* For a stock with no slot, weight(all slots) = 0; Fits asks for a slot, which gives weight(all slots) > 0.

### 1.5 Frame boxes

Let e be valid, R = (c, w) a rectangle on ℝ^d, z real, p ∈ Mom with coordinates p_∗, ballast p_i and tags p_k, ballast(p) ∈ ℝ^d its ballast part, and t ∈ ℝ^6. Put radius(z) = (1 + s^500)·√d·z. R is a *good frame at z* if s^10·zmin ≤ z ≤ M/s^10, |c_i − z| ≤ 1/s and s^10/M ≤ w_i ≤ 1/s for every i. Envelope(p, R, t) means |p_∗| ≤ 1/s, |p_k − t_k| ≤ (1 − s^4)·ε/2 for every tag and |p_i − c_i| ≤ (1 − s^4)·w_i/2 for every i. Wide(p, R, t) is an envelope with |p_∗ − 1| ≤ ε·s^9. Thin(p, R, t) is an envelope with |p_∗ − δ| ≤ ε·s^50 and |p_k − t_k| ≤ ε·s^50 for every tag.

Prove, for a good frame R at z:

- (a) w_i > 0 for every i and c ∈ core(R, s^100); Close(s^498, dens(radius z), dens(√d·z)) for z ≥ 0; and radius(z) > 0 for z > 0.
- (b) Envelope(p, R, t) with |t_k| ≤ s^(−3) for every tag gives |p| ≤ radius(z).
- (c) Envelope(p, R, t) and |k − 1| ≤ ε·s^9 give ballast(p)/k ∈ core(R, s^100).
- (d) If Wide(p, R, t), x is a good cell with tags t and ballast(p)/p_∗ lies in its box, then p ∈ cone(cellSector x).
- (e) Thin(p, R, t) and |t_a| = 1 give |p_a·t_a − 1| ≤ ε·s^50. If Thin(p, R, σ), b is a good brick with shifts σ and ballast(p)/travel(b, p) lies in its box, then p ∈ cone(brickSector b).

The last two clauses of (a) do not use R: for a valid e they hold for every real z ≥ 0 (z > 0 for the last), with no frame given; a good frame at z has z ≥ s^10·zmin > 0.

Here dens(r) = κ/r^(d+8) is the angular density of PressureLawsAndTaggedPacketsPartIV §5.10 at #Axis(d) = d + 6 coordinates.

Route (T1).
- (a) dens(√d·z)/dens(radius z) = (1 + s^500)^(d+8) ≤ exp((d + 8)·s^500) ≤ exp(s^498), as (d + 8)·s² ≤ 2·s^(3/2) ≤ 1; at z = 0 both densities are the junk value 0.
- (b) 0.25(e) at z ≥ s^10·zmin ≥ s^50·zmin: |p_i − z| ≤ w_i/2 + 1/s ≤ 3/(2s), |p_k| ≤ s^(−3) + ε and |p_∗| ≤ 1/s, all at most s^(−10); so ||p| − √d·z| ≤ s^500·√d·z.
- (c) For |x − c| ≤ (1 − s^4)·w/2, |k − 1| ≤ ε·s^9 and |(k − 1)·c| ≤ s^4·w/4: |x − k·c| ≤ (1 − s^4/2)·w/2 ≤ k·(1 − s^100)·w/2, since (1 − s^4/4)(1 − s^100) ≥ 1 − s^4/2. Here |(k − 1)·c_i| ≤ ε·s^9·2M/s^10 ≤ s^4·(s^10/M)/4, because 8·ε·M² ≤ s^15, as ε·M² ≤ M^(−8) ≤ s^8000.
- (d) p_∗ ≥ 1 − ε·s^9 > 0. For the tags, the inequality of (c) with w = ε, c = t_k and k = p_∗ (|(p_∗ − 1)·t_k| ≤ ε·s^9·d ≤ s^4·ε/4) gives |p_k − p_∗·t_k| ≤ p_∗·ε/2; the ballast clause is the box hypothesis; and the cone of the sector of a good cell is {p : CellCone(x, p)} (0.25(a), (b)).
- (e) p_a·t_a − 1 = t_a·(p_a − t_a) when t_a² = 1. With T = travel(b, p), |T − 1| ≤ ε·s^50 by the first claim: |p_∗ − T·δ| ≤ ε·s^50·(1 + δ) ≤ T·δ·s^10, as δ·s^10 = ε·s^30 and T ≥ 1/2; |p_k − T·σ_k| ≤ ε·s^50·(1 + 2d) ≤ T·ε·s^10; the ballast clause is the box hypothesis; and the cone of the sector of a good brick is {p : BrickCone(b, p)} (0.25(d)).

*Needs:* 0.23; 0.24; 0.25; ObstructionToMixing §0.28; PressureLawsAndTaggedPacketsPartIV §5.10.

Locators: OAI26lib Housing/Frame.lean (ballast, Frame.radius, Frame.Good, Envelope, Wide, Thin, Good.width, Good.center, dens, radius_pos, Envelope.radius_le, shift, normal, normal_mem, Envelope.normal_core, Envelope.core, Wide.cell, Thin.pin, Thin.brick).

*Status:* T1.

**Checks.**

- *Level zero.* At z = 0, radius(0) = 0 and dens(0) = κ/0 = 0, the junk value, as is dens(√d·0); Close(s^498, 0, 0) holds, and radius(0) > 0 fails, which is why the last clause of (a) asks z > 0. The case is that of the frame-free form of the last two clauses, 0 being the level of no good frame.
- *The radius factor.* At d = 1000 and s = 10^(−6): (d + 8)·s^500 = 1008·10^(−3000), far below s^498 = 10^(−2988).
- *The unit tag in (e).* With t_a = 2 and p_a = 2 (so |p_a − t_a| = 0), |p_a·t_a − 1| = 3: the first claim of (e) needs |t_a| = 1.

### 1.6 Panels at frames

Let e be valid, S fit e, A a panel valid for a piece P, |H| ≤ 1, and τ^H the tags τ of A with τ_0 replaced by H. Prove:

- (a) t, z, w_i and payload(A) are positive; rx(j), ry(u) and rz(j) are good frames at z, t·z and (1 + t)·z.
- (b) X(i, j), Y(r, i, u) and Z(r, j) are nonempty.
- (c) |τ^H_k| ≤ s^(−3) and |σ_k| ≤ s^(−3) for every tag.
- (d) If Wide(p, rx(j), τ^H), some x ∈ X(i, j) has p ∈ cone(cellSector(place(x)^H)); if Wide(p, rz(j), τ^H + σ), some z ∈ Z(r, j) has p ∈ cone(cellSector(place(z)^H)); and if Thin(p, ry(u), σ), some y ∈ Y(r, i, u) has p ∈ cone(brickSector(brick y)).

Route (T1). (a) z, t·z ≥ s·zmin ≥ s^10·zmin; (1 + t)·z ≤ 11·M ≤ M/s^10; the centres are within 1, 1 and 2 of z, t·z and (1 + t)·z; the widths w ∈ [1/M, 1], t·w ∈ [s/M, 10] and (1 + t)·w ∈ [1/M, 11] all lie in [s^10/M, 1/s]. (b) (cover) at the centres, which lie in the cores (1.5(a)). (c) d ≤ s^(−1/2). (d) 1.5(c) with k = p_∗ (with k = travel for the brick, |travel − 1| ≤ ε·s^50 by 1.5(e)) puts the normalised ballast in the core; (cover) gives a slot (a label) with the stated tags (shifts and active tag) whose box contains it; place(x)^H is good (0.25(b)) with tags τ^H, and, as σ_0 = 0, place(z)^H has tags τ^H + σ; then 1.5(d), (e).

*Needs:* 0.23; 0.24; 0.25; 1.3; 1.5.

Locators: OAI26lib Housing/PanelFrame.lean (tagH, Valid.t_pos, Valid.z_pos, Valid.w_pos, Valid.payload_pos, Valid.gx, Valid.gy, Valid.gz, Valid.x_nonempty, Valid.y_nonempty, Valid.z_nonempty, Valid.tagH_bdd, Valid.shift_coarse, Valid.wide_x, Valid.wide_z, Valid.thin).

*Status:* T1.

**Checks.**

- *The largest frame.* At t = 10 the level of rz(j) is 11·z ≤ 11·M, and 11 ≤ s^(−10) (at s = 10^(−6), s^(−10) = 10^60), so rz(j) is still a good frame.
- *The recentred tag.* τ^H differs from τ at tag 0 only, where |H| ≤ 1 ≤ s^(−3); at the other tags |τ_k| ≤ d ≤ s^(−1/2) ≤ s^(−3).

### 1.7 The certificate of a pack and panel activation

Let e be valid, S fit e, M a pack with pieces P_k and panels A_k (k ∈ K) and output out, D a finite set, h : D → ℝ with |h(ρ)| ≤ 1 for every ρ, and Π = activation(table_out, h) (0.24(e)): inputs and outputs slots × D, multipliers the labels, and an edge ((x, ρ), y, (z, ρ)) exactly when table_out(z, x, y) ≠ 0.

(a) *Construction.*
- The *specification* of e has q = s², h_e = ε·s^10, δ = ε·s^20, θ = s^(−100), and the seven axes ∗ and the six tags (ActivationOfProjectedProductsPartII §4.14(c)).
- The *grouping by incidence* of Π: the pattern of an input (x, ρ) is the set of pairs (label, output) forming an edge with it, the pattern of a label the set of pairs (input, output), and the pattern of an output the set of pairs (input, label); the groups are the patterns, a member of a group is an element whose pattern it is, and E(X, Y, Z) holds when some edge has patterns X, Y and Z.
- The *keys* are the pairs (k, u) with u a tile of A_k. The *block* B(k, u) has columns I_k, rows R_k and lanes the pairs (j, ρ) with tile_k(j) = u and ρ ∈ D; groups x(i, (j, ρ)), y(r, i) and z(r, (j, ρ)), the unions of the patterns of (x, ρ), of y and of (z, ρ) over x ∈ X_k(i, j), y ∈ Y_k(r, i, u) and z ∈ Z_k(r, j); ratio t_k; the momentum C(j, ρ) with 1 at ∗, c_k(j) on the ballast and τ_k^(h(ρ)) on the tags, and the momentum C′(u) with δ at ∗, b_k(u) on the ballast and σ_k on the tags (the C(j) and D of ActivationOfProjectedProductsPartII §4.14(c)); widths h_e at ∗, (1 − s^4)·w_k on the ballast and (1 − s^4)·ε on the tags; radii R_x = radius(z_k) and R_y = radius(t_k·z_k); the face χ(p) = σ_k,a·p_a, a the active tag of A_k; and the scores f_x(j), f_y(u), f_z(j) of A_k applied to the ballast of a momentum.
- cert(h) is the matrix certificate with this grouping, this specification and these blocks; value(A) = dens(radius z)·(1 − s^4)^(d+6)·Π_i w_i·ε^6 for a panel A.

Prove:

- (b) The grouping is valid. For every real N ≥ 1 with #D·N ≤ s^(−10), cert(h) is valid at N (ActivationOfProjectedProductsPartII §4.14(c)). Its claim is (1 − 10^4·s²)·log 2·Σ_(k,u) #I_k·#{j : tile_k(j) = u}·#D·value(A_k). If s ≤ tol and Up(tol/2, weight(all slots), weight(out_x)), then (1 − tol)·log 2·mass(h) ≤ claim(cert(h)).
- (c) **Theorem (panel activation).** If P is a packed piece, s ≤ tol and Up(tol/2, weight(all slots), weight(P_x)), then Ready(tol, table_P) (0.24(e)).

Route (T1).
- *Grouping.* If a′, b′, c′ have the patterns of a, b, c and form an edge, replacing them one at a time by a, b, c keeps an edge; so edges are exactly the E-related triples of groups. By (interchange) the pattern of each member of a block's group equals the group, its union.
- *Specification.* 0 < s² ≤ 10^(−6); ε·s^10 ≤ s²; δ ≤ s²·ε·s^10; s^(−100) ≥ s^(−2); seven axes, ∗ among them.
- *Range.* An edge of Π is a nonzero entry of the signed cell table table_out (1.3(d)) at one repetition, so 0.26(b) gives q_∗ ∈ [(1 − s^8)·δ, (1 + s^8)·δ] ⊆ [(1 − s²)·δ, (1 + s²)·δ] on the cones of the edge.
- *Boxes.* A point p of bx(j, ρ) satisfies Wide(p, rx(j), τ^(h(ρ))), as |p_∗ − 1| ≤ ε·s^10/2. A point q of by satisfies Thin(q, ry(u), σ): its widths on the axes are 6·w/θ, so |q_∗ − δ| ≤ 3·ε·s^110 and |q_k − σ_k| ≤ 3·ε·s^100 ≤ ε·s^50, and its ballast is within t·(1 − s^4)·w_i/2 of b(u). A point of bz(j, ρ) satisfies Wide(·, rz(j), τ^(h(ρ)) + σ), as |p_∗ − 1| ≤ δ + ε·s^10/2 ≤ ε·s^9.
- *Block validity.* Match by (match) on members, which exist (1.6(b)); 0 < t ≤ 10 ≤ θ; positive widths; C_∗ = 1, C′_∗ = δ and width h_e at ∗; the radii by 1.5(b) with 1.6(a), (c); |χ − 1| ≤ ε·s^50 ≤ h_e/8 and |q_∗ − δ| ≤ ε·s^50 ≤ s²·δ on by (1.5(e)); the covers by 1.6(d); θ^200·#lanes·N ≤ s^(−20000)·s^21000·#I·(#D·N) ≤ s^990·#I by (cols); R_y/R_x = t, so (1 + t)^7·(1 + (R_y/R_x)^(k+1)/t^k) = (1 + t)^8 for every exponent k, and (rows) with q = s² gives the row clause; the scores by (score), with tile j = u.
- *Shared faces and selection.* If E relates groups of the keys (k_1, u_1), (k_2, u_2), (k_3, u_3), members give an edge of out whose output lies in (P_(k_3))_z, so splitness forces k_1 = k_2 = k_3 and equal repetitions; χ depends on k only. 1.5(c) puts the ballasts of p, q and p + q in the cores, and (select) gives equal indices and u_1 = u_2 = u_3.
- *Claim.* A block claims #I·#lanes·dens(R_x)·Π_(k∈Axis(d)) w_k = #I_k·#{j : tile_k(j) = u}·#D·value(A_k) (ActivationOfProjectedProductsPartII §4.14(c)).
- *Load.* With factor = dens(√d)·ε^6 (0.25), (room) multiplied by factor, 0.25(f) (factor·Π_i w_i/z^(d+8) = dens(√d·z)·Π_i w_i·ε^6), 1.5(a) and Close(2·s^4, 1 − s^4, 1) raised to the power d + 6 give Up(s², factor·weight(X(i, j)), value(A)), as s^100 + s^498 + 2(d + 6)·s^4 ≤ s²; by (full) and the cover bound of 1.4, Up(s², #D·factor·weight(out_x), Σ_blocks #I·#lanes·dens(R_x)·Π w).
- *Mass.* Up(s^498, mass(h), #D·factor·weight(all slots)), by 0.25(g) at the good cells place(x)^(h(ρ)), whose payload is that of place(x) (0.25(b)).
- *Chain.* Composing: Up(s^498 + tol/2 + s², mass(h), Σ_blocks …), and s^498 + s² ≤ s/4 ≤ tol/4, so (1 − 3·tol/4)·mass(h) ≤ Σ_blocks … (ObstructionToMixing §0.28(c)); 10^4·s² ≤ s/100 ≤ tol/4 gives 1 − tol ≤ (1 − 10^4·s²)(1 − 3·tol/4); multiply by log 2·mass(h) ≥ 0.
- (c) P is the output of a pack, and table_P is a signed cell table with entries ≥ 0 (1.3(d)); for D, h and N as in Ready, (b) gives a certificate valid at N with claim at least (1 − tol)·log 2·mass(h).

*Needs:* 0.24; 0.25; 0.26; 1.3; 1.4; 1.5; 1.6; ObstructionToMixing §0.28; ActivationOfProjectedProductsPartII §4.14; PressureLawsAndTaggedPacketsPartIV §5.10.

Locators: OAI26lib Housing/Canon.lean (Canon.x, Canon.y, Canon.z, Canon.group, Canon.valid); Housing/DeclareACT.lean (mutableAxes, actSpec, axes_card, valid_spec, Panel.C, Panel.D, Panel.width, Panel.chi, Panel.thin_chi, Pack.gx, Pack.gy, Pack.gz, Pack.block, Pack.cert); Housing/Block.lean (block_valid); Housing/Cert.lean (range, cert_valid); Housing/Activate.lean (Panel.value, Panel.prod_width, Valid.load, Pack.claim_eq, load, mass, claim, Piece.Packed.ready).

*Status:* T1.

**Checks.**

- *No repetitions.* For D empty there are no lanes, mass(h) = 0 and claim(cert(h)) = 0, and (b) reads 0 ≤ 0.
- *The specification at s = 10^(−6).* q = 10^(−12) ≤ 10^(−6); h_e = ε·10^(−60) ≤ q; δ = ε·10^(−120) ≤ q·h_e = ε·10^(−72); θ = 10^600 ≥ 1/q = 10^12; seven axes.
- *The row clause.* At t = 1/2, (1 + t)^7·(1 + t^(k+1)/t^k) = (3/2)^7·(3/2) = (3/2)^8 ≈ 25.63 for every k: with R_y/R_x = t the row clause of a block is exactly the eighth power in (rows), whatever the dimension.
- *The weight hypothesis cannot be dropped.* The empty piece is packed (1.3, Checks) and its table is 0, so activation(0, h) has no edge. A valid block with nonempty columns and lanes also has rows, by the row clause of ActivationOfProjectedProductsPartII §4.14(c), whose left side (1 − q)·#I·(1 + t)^(#axes)·(…) is then positive (0 < q < 1 and 0 < t); its groups x(i, j), y(r, i) and z(r, j) then exist and have members (its covers), and members of E-related groups form an edge; so every valid certificate claims 0, while (1 − tol)·log 2·mass(h) > 0 for tol < 1 and D nonempty, sector masses being positive (PressureLawsAndTaggedPacketsPartIV §5.10(b)). The table 0 is not ready at tol < 1, and (c) does not apply: Up(tol/2, weight(all slots), weight(∅)) fails, as weight(all slots) > 0 (1.4).

### Examples

The empty pack and the single-piece pack of a good piece with a valid panel; the zero object with its only action; the certificate of a pack at D empty and at D a single repetition with h = 0.

### Dependencies

1.1 uses 0.23, 0.24, ObstructionToMixing §0.28, the internal types, transfer, legality, scales, signatures, length categories, objects and maps of 0.27–0.33; its API uses 1.2. 1.2 uses 0.24. 1.3 uses 0.23, 0.24 and ObstructionToMixing §0.28. 1.4 uses 0.23, 0.25, 1.3 and ObstructionToMixing §0.28. 1.5 uses 0.23, 0.24, 0.25, ObstructionToMixing §0.28 and PressureLawsAndTaggedPacketsPartIV §5.10. 1.6 uses 0.23, 0.24, 0.25, 1.3 and 1.5. 1.7 uses 0.24, 0.25, 0.26, 1.3–1.6, ObstructionToMixing §0.28, ActivationOfProjectedProductsPartII §4.14 and PressureLawsAndTaggedPacketsPartIV §5.10.

## Layer 2: The finite stock of a stage

This layer builds, for a stage p and a medium of p, the layers of the stock, its nodes, shares, forks, batches and slots with their counts, the tags and cells of slots, the light, flash and cable bricks, and the stock of p, and proves that it fits the environment e(p).

### 2.8 Layers, nodes and slots of a stage

Put mesh = s^500, dust_p = zmin^(−100), copies = ⌈zmin⌉ and H = ⌈16·L⌉.

(a) The *layers* are the j < H; j is *open* if j + 1 < H. Put lift_j = 4^j, Q_j = 4^j·zmin, W_j = 4^j·dust_p and echo_j = (4^8)^j. For a shape s put ν(s) = ⌈B/(mesh·P)⌉, shares(s) = ⌊copies/P^8⌋, level(s, j) = Q_j·P, total(s, j) = W_j·B and width(s, j) = total(s, j)/ν(s), with P and B the dials of s (ObstructionToMixing §1.3).

(b) A *node* is a board s (ObstructionToMixing §2.8), a lane of s (§5.26 there), a phase below half and a grid cell g : Fin d → Fin ν(s). A *share* is a node x and an index below shares(x). A *fork* is a layer j and a replica below echo_j; a *batch* is a fork and a copy below copies. A *slot* is a hub slot, a pair (fork, share), or a stage slot, a pair (batch, node); its node is that of its share or the node itself, and its fork and layer are those of its fork or batch.

Prove: 16·L ≤ H ≤ 17·L; zmin ≤ copies ≤ 2·zmin; 1 ≤ lift_j ≤ zmin^40; Q_j ≥ zmin; echo_j = lift_j^8; from an open layer to the next, lift, Q and W gain the factor 4 and echo the factor 4^8; Close(s^480, ν(s), B/(mesh·P)) and Close(s^480, shares(s), copies/P^8), so each is within a factor 2 of its comparison value; level(s, j) ≥ zmin; Close(s^480, width(s, j), W_j·mesh·P); and there are at most zmin grid cells of a board, zmin^10 nodes, zmin^20 shares, zmin^400 forks, zmin^450 batches and zmin^500 slots.

Route (T1, the counts T2). L ≥ 1 and ⌈x⌉ ≤ x + 1; 4^j ≤ 4^(17·L) ≤ e^(34·L) ≤ zmin^40. ObstructionToMixing §1.7(b) at x = B/(mesh·P) ≥ (3/5)·s^(−500) and at x = copies/P^8 ≥ zmin/(5/2)^8, with P, B ∈ [3/2, 5/2] (§1.3(c) there), where (s^480/2)·x ≥ 1 because zmin ≥ s^(−100000) (§1.1(a) there); the factor 2 from §1.7(b) there; width is total divided by the ceiling. *The counts.* ν(s)^d ≤ (s^(−10000))^d ≤ zmin (ObstructionToMixing §1.1(c)), as ν(s) ≤ (5/3)·s^(−500) + 1. A board has at most lanes(s) ≤ zmin lanes (§3.13(c) there, the lanes of a medium numbering lanes(s) by §5.26(d) there), half ≤ L ≤ zmin phases and at most zmin grid cells, so at most zmin³ ≤ zmin^5 nodes; with at most A² ≤ zmin boards (§5.24 there) this gives zmin^10 nodes. A node has shares(x) ≤ copies ≤ 2·zmin ≤ zmin³ shares, so there are at most zmin^20 shares. A layer has echo_j ≤ zmin^320 replicas and there are H ≤ 17·L ≤ zmin layers, so at most zmin^400 forks; times copies, at most zmin^450 batches; and forks × shares plus batches × nodes is at most zmin^420 + zmin^460 ≤ zmin^500 slots.

*Needs:* ObstructionToMixing §0.28; ObstructionToMixing §1.1; ObstructionToMixing §1.2; ObstructionToMixing §1.3; ObstructionToMixing §1.7; ObstructionToMixing §2.8; ObstructionToMixing §3.13; ObstructionToMixing §5.24; ObstructionToMixing §5.26.

Locators: OAI26lib Geo/Tower.lean (Stage.height, Stage.copies, Stage.dust, Stage.mesh, height_rule, copies_rule, Layer, Layer.lift, Layer.Q, Layer.W, Layer.echo, lift_rule, Q_ge, echo_eq, Layer.Open, Layer.next, next_lift, next_Q, next_W, next_echo, Shape.gridN, Shape.shares, grid_close, shares_close, Shape.level, Shape.total, Shape.width, level_ge, width_close); Geo/Population.lean (Phase, Grid, FloorPop, Node, Share, Fork, Batch, Slot, Slot.node, Slot.fork, Slot.layer, card_grid, card_node, card_share, card_fork, card_batch, card_slot).

*Status:* T1; the counts T2.

**Checks.**

- *The replicas.* echo_1 = 4^8 = 65536 = lift_1^8; echo_j·4^(−8j) = 1 for every j, which is what makes the layers weigh the same in 3.12.
- *One layer is not open.* The layers are 0, …, H − 1 and exactly H − 1 of them are open; the top layer H − 1 has no next layer.
- *H ≤ 17·L needs L ≥ 1.* At L = 1/32, H = ⌈1/2⌉ = 1 > 17/32; a stage has L ≥ n^(5·10^6) ≥ 1.

### 2.9 Tags and cells of slots

The *hue tags* are red 2, blue 3, mark 4 and fog 5; tag 0 is H and tag 1 the *link tag*. stripe(i) ∈ ℝ^6 is the indicator of the tag of the hue i. The *layer tags* paint_j are j mod 2 at the red tag and 0 elsewhere. The *shape tags* paint(s) are 0 at tag 0, 1 at tag 1 and the count n_i(s) at the tag of each hue i. The *hub cell* of layer j has level Q_j, tags paint_j, every ballast centre Q_j and every width W_j·mesh. The *stage cell* of a shape s at layer j and grid cell g has level level(s, j), tags paint(s), centres level(s, j) + knot_ν(s)(total(s, j), g_i) and widths width(s, j). The *cell of a slot* is the hub cell of its layer for a hub slot, and for a stage slot (b, x) the stage cell of the board of x at the layer of b and the grid cell of x.

Prove:

- (a) |paint_j| ≤ d and |paint(s)| ≤ d at every tag; paint_(j+1) and paint_j differ by 1 at the red tag; and for a step from s to t along the hue i, paint(t) = paint(s) + stripe(i).
- (b) Hub and stage cells are good; stage cells of s at j with distinct grid cells have Apart boxes; and every q ∈ ℝ^d with |q_i − level(s, j)| ≤ total(s, j)/2 for every i lies in the box of some stage cell of s at j.
- (c) The cell of every slot is good and has tag 0 equal to 0.

Route (T1). (a) n_i(s) ≤ full(i) ≤ n^140 ≤ d; parity; t = push(s, i, 1) has the count n_i(s) + 1 at i and the other counts of s (ObstructionToMixing §§2.8(a) and 5.24). (b) ActivationOfProjectedProductsPartII §4.14(e) with total(s, j)/ν(s) = width(s, j): distinct knots are width(s, j) apart, and every point of [−total/2, total/2] is within width/2 of a knot. Goodness: Q_j and level(s, j) lie in [zmin, (5/2)·zmin^41] ⊆ [zmin, M]; the centres lie within total(s, j)/2 ≤ 2·zmin^(−60) ≤ s^1000 of the level; the widths W_j·mesh and width(s, j) ≥ W_j·mesh·P/2 lie in [zmin^(−100)·s^500/2, zmin^(−60)] ⊆ [1/M, s^1000], as M ≥ zmin^100000 (ObstructionToMixing §1.1(a)). (c) (b) and paint_j(0) = paint(s)(0) = 0.

*Needs:* 0.23; 2.8; ActivationOfProjectedProductsPartII §4.14; ObstructionToMixing §1.1; ObstructionToMixing §1.2; ObstructionToMixing §1.3; ObstructionToMixing §2.8; ObstructionToMixing §5.24.

Locators: OAI26lib Geo/Paint.lean (Hue.tag, stripe, Layer.paint, paint_zero, paint_one, paint_bound, paint_next, Shape.paint, paint_tag, Step.paint); Geo/Booth.lean (Layer.width, Layer.booth, Layer.booth_good, Shape.center, Shape.booth, center_bound, Shape.booth_good, booth_apart, booth_cover, Slot.booth, Slot.booth_good, booth_zero).

*Status:* T1.

**Checks.**

- *Two tag vectors.* The base shape (n_red = w, every other count 0) has paint = (0, 1, w, 0, 0, 0) on the tags 0–5, and the hub cell of layer 3 has paint_3 = (0, 0, 1, 0, 0, 0): hub and stage cells differ by 1 at the link tag.
- *A step adds a stripe.* From the base shape, blue is pending, and the step along blue gives the counts n_red = w, n_blue = 1, so paint(t) = (0, 1, w, 1, 0, 0) = paint(base) + stripe(blue). Red is full there, so no step along red starts at the base.

### 2.10 Labels, bricks and the stock of a stage

Let f be a step from s to t along the hue i with rise r, j a layer, grits = ⌈s^(−100)⌉ and subtiles ϑ : Fin d → Fin grits. Put hop = t_r·level(s, j), bite = u_r·total(s, j), spark = total(s, j)·span_r and grain = spark/grits. For a y-tile v ∈ YID_r and a subtile ϑ put η_i = cy(v)_i + knot_grits(span_r, ϑ_i), o_i = hop − total(s, j)·cy(v)_i and aim_i = hop − total(s, j)·η_i (cy is that of ObstructionToMixing §3.18). The *light brick* light(j, v, ϑ) of f has active tag the tag of i, shifts stripe(i), ballast centres aim and widths grain.

A *pitch* of f is a row below R_r, a column below C_r, a y-tile and a subtile. A *flash* is a batch, a step f and a pitch of f; a *cable* is two slots and a tag; a *label* is a cable or a flash. The *flash brick* is the light brick of the flash's step at the layer of its batch, with the y-tile and the subtile of its pitch. For cells x and z of levels z_x and z_z and a tag a, plug(x, z, a) has active tag a, shifts τ(z) − τ(x), ballast centres c(z) − c(x) and widths (z_z/z_x − 1)·w(x)_i; the *dummy* has active tag 1, shifts the indicator of tag 1, centres 0 and widths s^1000. The brick of the cable (x, z, a) is plug(cell x, cell z, a) if that brick is good, and the dummy otherwise. The *stock of p*, stock(p), has as colours the cells of slots, each colour being its own cell; as labels the labels above, with these bricks; as slots the slots of 2.8; and as the colour of a slot its cell.

Prove:

- (a) level(t, j) = level(s, j) + hop; total(t, j) = h_r·total(s, j) = total(s, j) − bite; |η_i| ≤ 1; |o_i − hop| + spark/2 ≤ (1 − cut)·bite/2 and |aim_i − hop| + grain/2 ≤ (1 − cut)·bite/2; every point within spark/2 of o in each coordinate lies in the box of some light(j, v, ϑ); and light bricks are good.
- (b) There are at most zmin^10 pitches of a step and zmin^500 flashes.
- (c) **Theorem (the fit).** Fits(e(p), stock(p)).

Route.
- (a) (T1 but goodness.) P(t) = (1 + t_r)·P(s) and B(t) = h_r·B(s) (ObstructionToMixing §3.13(a)); |cy(v)_i| + span_r/2 ≤ (1 − cut)·u_r/2 (§3.18(a) there) and the knot facts of ActivationOfProjectedProductsPartII §4.14(e); aim_i = o_i − knot_grits(spark, ϑ_i), knots being linear in the width. *Goodness (T2).* The active shift is stripe(i) at the tag of i, of absolute value 1, and every shift has absolute value at most 1 ≤ 2d. |aim_i| ≤ |hop| + total(s, j)·|η_i| ≤ (100/d)·(5/2)·zmin^41 + (5/2)·zmin^(−60) ≤ M. For the widths, side ≥ 1/(4.04·K) and t_r ≥ 1/(100·d) (ObstructionToMixing §§3.13(a) and 3.14(b)) give span_r ≥ 1/(404·d·K), so grain ≥ zmin^(−100)·(3/2)·s^100/(808·d·K) ≥ 1/M, and grain ≤ total(s, j)·span_r ≤ (5/2)·zmin^(−60) ≤ s^1000.
- (b) (T2.) A pitch is counted as R_r·C_r times the numbers of y-tiles and of subtiles. R_r ≤ 2·I_r/rows ≤ 2·zmin and C_r ≤ R_r (ObstructionToMixing §§3.13(c) and 3.15); T_r ≤ target ≤ 40400·K ≤ s^(−10000) (§3.14(b) there) and grits ≤ 2·s^(−100) ≤ s^(−10000), so T_r^d and grits^d are at most zmin by the grid budget of §1.1(c) there; so at most 4·zmin^4 ≤ zmin^10 pitches. Summing over at most A³ ≤ zmin steps (§5.24 there) and multiplying by at most zmin^450 batches (2.8) gives at most zmin^500 flashes.
- (c) (T1 given (a) and (b).) The cells are good with tag 0 equal to 0 (2.9(c)). Cable bricks are good by construction (the dummy: |shift| ≤ 1 ≤ 2d, centre 0 ≤ M, width s^1000 ∈ [1/M, s^1000]); the shifts at tag 0 vanish (τ_0(z) − τ_0(x) = 0, the dummy, and the tag of a hue is not 0); a slot exists (ObstructionToMixing §5.26(d) gives every board a lane); colours ≤ slots ≤ zmin^500, and labels ≤ 6·slots² + flashes ≤ 7·zmin^1000 ≤ M.

*Needs:* 0.23; 2.8; 2.9; ActivationOfProjectedProductsPartII §4.14; ObstructionToMixing §1.1; ObstructionToMixing §3.13; ObstructionToMixing §3.14; ObstructionToMixing §3.15; ObstructionToMixing §3.17; ObstructionToMixing §3.18; ObstructionToMixing §5.24; ObstructionToMixing §5.26.

Locators: OAI26lib Geo/Lights.lean (grits, grits_rule, DustID, hop, bite, spark, grain, level_hop, total_h, total_bite, ysignal, sparkCenter, aim, light, aim_eq, ysignal_bound, spark_bound, aim_bound, spark_cover, light_good); Geo/Inventory.lean (Pitch, Flash, Cable, Label, flashBrick, Cable.plug, Cable.plugOf, Cable.dummy, Cable.box, Cable.good, Cable.zero, labelBrick, Stage.stock, stock_place, color_of, cable_eq, flash_eq, card_pitch, card_flash, fits).

*Status:* (a) T1 but goodness, T2; (b) T2; (c) T1 given (a) and (b).

**Checks.**

- *The cable from a slot to itself.* plug(cell x, cell x, a) has shifts 0 and widths (z_x/z_x − 1)·w = 0, so |σ_a| = 0 ≠ 1 and the widths fall below 1/M: the brick is not good and the cable carries the dummy. Without the dummy, Fits would fail, every brick of a fitting stock being good.
- *The dummy fits.* Active tag 1 with shift 1 there, so |σ_1| = 1; the shift at tag 0 is 0; centres 0 ≤ M; widths s^1000 ∈ [1/M, s^1000]. With active tag 0 and shift 1 at tag 0 it would still be good but would break the clause of Fits on the shift at H.
- *Two slots, one colour.* Two stage slots with the same batch layer, board and grid cell have the same cell and so the same colour; a scalar of stock(p) may join them.

### Examples

The stock of the least stage n = 2^40, L = A^10000 for a medium of it: its layers 0, …, H − 1, the hub cell of layer 0 at level zmin, and the stage cells of the blank board; a cable from a hub slot to a stage slot of one node and its plug.

### Dependencies

2.8 uses ObstructionToMixing §0.28, ObstructionToMixing §1.1, ObstructionToMixing §1.2, ObstructionToMixing §1.3, ObstructionToMixing §1.7, ObstructionToMixing §2.8, ObstructionToMixing §3.13, ObstructionToMixing §5.24 and ObstructionToMixing §5.26. 2.9 uses 0.23, 2.8, ActivationOfProjectedProductsPartII §4.14 and ObstructionToMixing §1.1, ObstructionToMixing §1.2, ObstructionToMixing §1.3, ObstructionToMixing §2.8 and ObstructionToMixing §5.24. 2.10 uses 0.23, 2.8, 2.9, ActivationOfProjectedProductsPartII §4.14 and ObstructionToMixing §1.1, ObstructionToMixing §3.13, ObstructionToMixing §3.14, ObstructionToMixing §3.15, ObstructionToMixing §3.17, ObstructionToMixing §3.18, ObstructionToMixing §5.24 and ObstructionToMixing §5.26.

## Layer 3: Packed cable lines and ready gates

This layer groups slots of a common cell into bobbins, joins bobbins by lines of cables, which are packed by drum panels, and proves that three families of tables are ready at tolerance 1/L: bridges, padded parades and the walk.

### 3.11 Bobbins, cable lines and drum panels

Put κ = dust_p·mesh/zmin. A *bobbin* X is a set sl(X) of slots of stock(p) together with a cell, also written X (level z_X, centres c(X), widths w(X), tags τ(X)), such that the cell of every slot of sl(X) is X; X is good with τ_0(X) = 0 and z_X ≤ zmin^50; Close(s^480, w(X)_i, κ·z_X) for every i; and 1 ≤ s^21000·#sl(X) if sl(X) is nonempty. For bobbins X and Z put jump = z_Z/z_X − 1; X *sends* to Z along the tag a if 1/4 ≤ jump ≤ 10, |τ_a(Z) − τ_a(X)| = 1 and Close(s^10, #sl(X)·(1 + jump)^8, #sl(Z)). The *line* line(X, Z, a) is the piece with inputs sl(X), outputs sl(Z), labels the cables (x, z, a) with x ∈ sl(X) and z ∈ sl(Z), and edges (x, (x, z, a), z). The *drum panel* has I = sl(X), R = sl(Z), one pair and one tile; X(i) = {i}, Z(r) = {r} and Y(r, i) = {(i, r, a)}; level z_X, ratio jump, tags τ(X), shift τ(Z) − τ(X), active tag a, widths w(X), centre c(X), offset c(Z) − c(X) and scores 0.

Prove, for X sending to Z along a:

- (a) plug(X, Z, a) is good; the cable (x, z, a) has the brick plug(X, Z, a) for x ∈ sl(X) and z ∈ sl(Z); and the line is good.
- (b) If sl(X) is nonempty, the drum panel is valid for the line.
- (c) The line is packed.

Route (T1). (a) |shifts| ≤ 2d; |c(Z) − c(X)| ≤ 3·zmin^50 ≤ M; the widths jump·w(X)_i lie in [κ·z_X/8, 20·κ·z_X] ⊆ [1/M, s^1000], as κ·zmin = zmin^(−100)·s^500 ≥ 8/M, M ≥ zmin^100000 (ObstructionToMixing §1.1(a)), and 20·κ·zmin^50 ≤ zmin^(−50). (b) jump ∈ [s, 10]; w ≤ s^1000 ≤ 1; |c(X)_i − z_X| ≤ s^1000; |b_i − jump·z_X| = |(c(Z)_i − z_Z) − (c(X)_i − z_X)| ≤ 2·s^1000; (cols) is 1 ≤ s^21000·#sl(X); (rows) is (1 − s^10)·#sl(X)·(1 + jump)^8 ≤ #sl(Z) with s^10 ≤ s²; (room): weight({x}) = payload(X) = payload of the panel (1.4); covers: core(rx) ⊆ box(X), ry is the box of the plug, and Close(2·s^480, (1 + jump)·w(X)_i, w(Z)_i) with 2·s^480 ≤ s^100 gives core(rz) ⊆ box(Z), whose tags are τ(X) + shift; interchange and match hold on singletons; select: a cable determines (i, r). (c) If sl(X) is nonempty, (b) and 1.3(d). If sl(X) is empty, Close(s^10, 0, #sl(Z)) forces sl(Z) = ∅, and the line is the empty union.

*Needs:* 0.23; 1.3; 1.4; 2.8; 2.9; 2.10; ObstructionToMixing §0.28; ObstructionToMixing §1.1.

Locators: OAI26lib Geo/Bobbin.lean (Bobbin, jump, Sends, z_rule, width_rule, center_rule, ratio, width_ge, shift_near, line, plug, brick, good); Geo/Drum.lean (drum, valid, packed).

*Status:* T1.

**Checks.**

- *Close against zero.* Close(a, 0, y) asks y ≤ e^a·0, so y = 0 at every a: a bobbin with no slot sends only to bobbins with no slot, and their line is the empty piece.
- *A tag step is needed.* If |τ_a(Z) − τ_a(X)| were 0, plug(X, Z, a) would have |σ_a| = 0 and would not be good, and the cables would carry the dummy instead of a brick matching the panel's cover of ry.

### 3.12 Bridges

**Theorem (bridges).** If P is a packed piece of stock(p) whose inputs contain every slot of every open layer, then Ready(1/L, table_P).

Route (T1). echo_j·payload(hub cell of j) = (dust_p·mesh)^d/zmin^(d+8) and echo_j·payload(stage cell of x at j) = (dust_p·B/ν)^d/(zmin·P)^(d+8) do not depend on j, the powers of 4 cancelling. So each layer's slots weigh the same quota = #shares·(dust_p·mesh)^d/zmin^(d+8) + copies·Σ_x (dust_p·B/ν)^d/(zmin·P)^(d+8) ≥ 0, with weight(all slots) = H·quota and weight(slots of open layers) = (H − 1)·quota. H ≥ 16·L ≥ 2·L + 1 gives H ≤ (1 + 1/(2L))·(H − 1), so Up(1/(2L), weight(all slots), weight(open layers)) (ObstructionToMixing §0.28(c)) and, by monotonicity (1.4), Up(1/(2L), weight(all slots), weight(P_x)); s = exp(−n^40) ≤ exp(−n) ≤ 1/L (ObstructionToMixing §1.1); then 1.7(c) at tol = 1/L.

*Needs:* 1.4; 1.7; 2.8; 2.9; 2.10; ObstructionToMixing §0.28; ObstructionToMixing §1.1.

Locators: OAI26lib Geo/Limits.lean (bridge_ready).

*Status:* T1.

**Checks.**

- *The ratio of the two weights.* weight(all slots)/weight(open layers) = H/(H − 1) = 1 + 1/(H − 1), at most 1 + 1/(2L) because H − 1 ≥ 16·L − 1 ≥ 2·L; and 1 + 1/(2L) ≤ e^(1/(2L)) = e^(tol/2) at tol = 1/L.
- *Why the replicas.* Without them the hub cell of layer j would weigh 4^(−8j) times the hub cell of layer 0: payload = (W_j·mesh)^d/Q_j^(d+8) = 4^(jd)·4^(−j(d+8))·(dust_p·mesh)^d/zmin^(d+8). The echo_j = 4^(8j) replicas restore equal layers, so that leaving out the top layer costs a fraction 1/H of the weight.

### 3.13 Masks, attics and halls

A *mask* is a set X of nodes; its share count sh(X) = Σ_(x∈X) shares(x) is the number of shares whose node lies in X. roof(j, X) is the set of hub slots of layer j whose node lies in X, and ground(j, u) the set of stage slots of layer j at the node u. The *attic* attic(j, X) is roof(j, X) with the hub cell of j, and the *hall* hall(j, u) is ground(j, u) with the stage cell of the board of u at j and the grid cell of u.

Prove:

- (a) sh(X) ≥ shares(x) for x ∈ X and sh({x}) = shares(x); #roof(j, X) = echo_j·sh(X) and #ground(j, u) = echo_j·copies; W_j·mesh = κ·Q_j; and attics and halls are bobbins.
- (b) attic(j, {u}) sends to hall(j, u) along tag 1.
- (c) For open j, hall(j, u) sends to attic(j + 1, {u}) along tag 1.
- (d) For open j and masks X and Z with Close(s^10, sh(X), sh(Z)), attic(j, Z) sends to attic(j + 1, X) along the red tag.

Route (T1). (a) Counting; levels ≤ zmin^50 (2.8); the widths are exact for attics and Close(s^480) for halls (2.8); if a roof is nonempty, choose its node x: #roof ≥ shares(x) ≥ copies/(2·P(x)^8) ≥ zmin/(2·(5/2)^8) ≥ s^(−21000); every hall has #ground ≥ copies ≥ zmin ≥ s^(−21000); both because zmin ≥ s^(−100000) (ObstructionToMixing §1.1(a)). (b) 1 + jump = level(s, j)/Q_j = P ∈ [3/2, 5/2] (ObstructionToMixing §1.3(c)); at tag 1, 1 − 0; echo_j·shares(s)·P^8 against echo_j·copies, by Close(s^480) of 2.8. (c) 1 + jump = 4/P ∈ [8/5, 8/3]; at tag 1, 0 − 1; echo_j·copies·4^8/P^8 against echo_(j+1)·shares = 4^8·echo_j·shares. (d) 1 + jump = 4; the parity at the red tag changes (2.9(a)); 4^8·echo_j·sh(Z) against echo_(j+1)·sh(X) = 4^8·echo_j·sh(X), with the Close calculus of ObstructionToMixing §0.28.

*Needs:* 2.8; 2.9; 2.10; 3.11; ObstructionToMixing §0.28; ObstructionToMixing §1.1; ObstructionToMixing §1.3.

Locators: OAI26lib Geo/Yards.lean (Mask, shareCount, shareCount_nonneg, shareCount_sum, shareCount_eq, shareCount_large, Slot.house, roof, ground, roof_card, ground_card, width_ratio, attic, hall); Geo/Routes.lean (descend, ascend, forward).

*Status:* T1.

**Checks.**

- *The three jumps.* Hub to stage multiplies the level by P ∈ [3/2, 5/2], stage to the next hub by 4/P ∈ [8/5, 8/3], and hub to the next hub by 4 = P·(4/P): the two cable steps of (b) and (c) together climb exactly as far as the step of (d), and each 1 + jump lies in [5/4, 11].
- *The link tag goes up and down.* (b) moves tag 1 from 0 to 1 and (c) from 1 back to 0, while (d) keeps tag 1 at 0 and flips the parity at the red tag.

### 3.14 Padded parades

Seat(X) is the set of stage slots whose node lies in the mask X. A *parade* consists of masks X and Z with Close(s^10, sh(X), sh(Z)) and a packed piece star of stock(p) with star_x = Seat(X), star_z ⊆ Seat(Z) and no cable among its labels. Its *padded piece* out is the union of star; of down(j, u) = line(attic(j, {u}), hall(j, u), 1) for every layer j and node u ∉ Z; of up(j, u) = line(hall(j, u), attic(j + 1, {u}), 1) for every open j and u ∉ X; and of over(j) = line(attic(j, Z), attic(j + 1, X), red) for every open j.

**Theorem (padded parades).** out is packed and Ready(1/L, table_out); and for x ∈ Seat(X) the edges of out through x are those of star, so table_out(z, x, y) = table_star(z, x, y).

Route (T1). Each constituent is packed (the hypothesis, 3.11(c) and 3.13). The family is split, by decoding: the constituent whose support contains a given slot or label is determined by it. A hub input with node u at layer j can lie only in over(j) if u ∈ Z and in down(j, u) otherwise; a stage input in star if u ∈ X and in up(j, u) otherwise; a hub output at layer j + 1 in over(j) if u ∈ X and in up(j, u) otherwise; a stage output in star if u ∈ Z and in down(j, u) otherwise; a cable in the line determined by its input slot; a flash in star. A hub output at layer 0 lies in no constituent's output set. Hence out is packed (1.3(d)); every slot of an open layer is an input of the constituent its decoding names; and 3.12 applies. An edge through x ∈ Seat(X) lies in the constituent whose inputs contain x, which is star.

*Needs:* 1.3; 3.11; 3.12; 3.13.

Locators: OAI26lib Geo/Pad.lean (Seat, Parade, Key, Parade.Good, event, event_pack, xKey, x_decode, out, ready, seat_edge, seat_table).

*Status:* T1.

**Checks.**

- *The empty parade.* X = Z = ∅ with the empty star is the march of 3.15.
- *No cables in the star.* If star used a cable (x, z, 1) of down(j, u), x a hub slot at the node u ∉ Z, that label would lie in star and in down(j, u), and the family would not be split; the clause on cables excludes it.

### 3.15 The walk

The *march* is the parade with X = Z = ∅ and star the empty piece; the *walk* is the table of its padded piece.

**Theorem (the walk).** Ready(1/L, walk), and walk(z, x, y) ≠ 0 implies that x and z have the same node and that exactly one of x and z is a hub slot.

Route (T1). 3.14, with Close(s^10, 0, 0). Seat(∅) and roof(j, ∅) are empty, so only the pieces down(j, u) and up(j, u) have edges, from a hub slot to a stage slot of one node and from a stage slot to a hub slot of the same node.

*Needs:* 3.14.

Locators: OAI26lib Geo/Walk.lean (march, walk, walk_ready, walk_edge).

*Status:* T1.

**Checks.**

- *No loops and no hub-to-hub entries.* The lines over(j) of the march join attic(j, ∅) to attic(j + 1, ∅), both empty, so the walk has no entry between two hub slots; and every entry joins a hub slot to a stage slot, never a slot to itself.

### Examples

The march and its walk; the packed line from attic(j, {u}) to hall(j, u) (3.13(b) and 3.11(c)); the bridge given by the padded piece of a parade.

### Dependencies

3.11 uses 0.23, 1.3, 1.4, 2.8–2.10, ObstructionToMixing §0.28 and ObstructionToMixing §1.1. 3.12 uses 1.4, 1.7, 2.8–2.10, ObstructionToMixing §0.28 and ObstructionToMixing §1.1. 3.13 uses 2.8–2.10, 3.11, ObstructionToMixing §0.28, ObstructionToMixing §1.1 and ObstructionToMixing §1.3. 3.14 uses 1.3 and 3.11–3.13. 3.15 uses 3.14.

## Layer 4: Stakes, switches and baskets

This layer defines the stake of a mask, the half share fraction that ObstructionToMixingPartIII reads as a length, compares the stakes of scenes with prices, defines switches and diagonal masks, for every stock and on the stock of a stage, and baskets of shares with their exchange by switches, estimates the stakes of clips, flags and heads of a step, and balances the retained sets of a design, which bounds the stake lost by a regular suite.

### 4.16 Stakes

Put scale = half·copies/mesh^d/(2·#shares), coin = scale·unit and streak = coin·signal. For a mask X, stake(X) = sh(X)/(2·#shares); scene(s) is the mask of the nodes of the board s.

Prove:

- (a) stake(all nodes) = 1/2; 0 ≤ stake ≤ 1/2; stake is monotone; and Σ_s stake(scene s) = 1/2 over the boards s.
- (b) For X ⊆ scene(s), stake(X) = stake(scene s)·freq_w[(s, w) ∈ X], w ranging over the triples (lane, phase, grid cell) of s; and stake(scene s) = lanes(s)·half·ν(s)^d·shares(s)/(2·#shares).
- (c) Close(s^450, stake(scene s), scale·price(s)) and Close(10^7/N^40, stake(scene s), coin); coin/2 ≤ stake(scene s) ≤ 2·coin; and 1/A^3 ≤ coin ≤ 1.

Route (T1). (a) and (b): count the shares by their nodes; a board has lanes(s) lanes (ObstructionToMixing §5.26(d)). (c) scale·price(s) = lanes(s)·half·(B/(mesh·P))^d·(copies/P^8)/(2·#shares); 2.8 gives Close(d·s^480, ν^d, (B/(mesh·P))^d) and Close(s^480, shares, copies/P^8), and (d + 1)·s^480 ≤ s^450; ObstructionToMixing §1.6(a) (Close(10^6·N^(−40), price, unit)) and s^450 ≤ 10^6/N^40 give the second comparison; then the factor 2 (ObstructionToMixing §1.7(b)); Σ_s 2·coin ≥ 1/2 over at most A² boards (§5.24 there) gives coin ≥ 1/(4A²) ≥ 1/A^3; and coin ≤ 2·stake ≤ 1.

*Needs:* 2.8; 3.13; ObstructionToMixing §0.28; ObstructionToMixing §1.1; ObstructionToMixing §1.5; ObstructionToMixing §1.6; ObstructionToMixing §1.7; ObstructionToMixing §5.24; ObstructionToMixing §5.26.

Locators: OAI26lib Geo/Stake.lean (scale, coin, streak, shares_pos, scale_pos, coin_pos, stake, stake_all, stake_nonneg, stake_mono, stake_rule, scene, sum_stake, stake_slice, stake_scene, stake_freq, valuation, value_near, coin_comp, coin_rule).

*Status:* T1.

**Checks.**

- *The normalisation.* stake(all nodes) = #shares/(2·#shares) = 1/2; the plausible normalisation sh(X)/#shares would give 1 and would break (c), whose comparison value scale·price(s) carries the factor 2·#shares.
- *The coin from below.* Σ_s stake(scene s) = 1/2 over the at most A² boards, and stake(scene s) ≤ 2·coin for each, so 1/2 ≤ A²·2·coin, that is coin ≥ 1/(4A²), and 4A² ≤ A^3 as A = n^500 ≥ 4.

### 4.17 Switches and diagonal masks

Let S be a stock (0.23(d)). For a set P of slots, diag(P)(z, x) = 1 if x ∈ P and z = x, and 0 otherwise. A *switch* of S is a partial bijection π of the slots (Mathlib `PartialEquiv`) from a set src onto a set dst that keeps the colour of each slot of src; rev(π) is its inverse; op(π)(z, x) = 1 if x ∈ src and z = π(x), and 0 otherwise; mask(P) is the identity of P as a switch. For a table g, restrict(Q, g, P) = post(diag Q, pre(g, diag P)). The map f_π sending each x ∈ src to π(x), and defined nowhere else, is a partial equivalence of the slots in the sense of Mathlib `PEquiv`; op(π) is the matrix of its inverse, op(rev π) the matrix of f_π, and diag(P) the matrix of `PEquiv.ofSet` P (Mathlib `PEquiv.toMatrix`, `PEquiv.toMatrix_apply`).

Prove:

- (a) *For every stock.* op(π) and diag(P) are scalars; pre(g, op π)(z, x, y) = g(z, π(x), y) if x ∈ src and 0 otherwise; post(op π, g)(z, x, y) = g(π^(−1)(z), x, y) if z ∈ dst and 0 otherwise; diag(∅) = 0; diag(P ∪ Q) = diag P + diag Q for disjoint P and Q; multiplying a table by diag(P) on the left (post) keeps the entries whose target slot lies in P and zeroes the others, and on the right (pre) keeps the entries whose source slot lies in P; restrict(Q, g, P)(z, x, y) = g(z, x, y) if x ∈ P and z ∈ Q, and 0 otherwise; and restrict(Q, g, P) = g if every nonzero entry of g has x ∈ P and z ∈ Q.
- (b) *On the stock of a stage.* On stock(p), where the colour of a slot is its cell (2.10), a switch is a partial bijection of the slots that keeps the cell of each slot of its source, and every statement of (a) holds, as do the matrix identities below.

The matrix identities of the calculus are Mathlib's laws of `PEquiv.toMatrix`, read through f_π and `PEquiv.ofSet`, for integer matrices on slots × slots with mul the matrix product: mul(op π, u)(z, x) = u(π^(−1)(z), x) if z ∈ dst and 0 otherwise (`PEquiv.toMatrix_mul_apply`); mul(u, op π)(z, x) = u(z, π(x)) if x ∈ src and 0 otherwise (`PEquiv.mul_toMatrix_apply` with `PEquiv.symm_symm`); mul(op rev π, op π) = diag(src) and mul(op π, op rev π) = diag(dst) (`PEquiv.toMatrix_trans` with `PEquiv.self_trans_symm` and `PEquiv.symm_trans_self`); diag(all) = identity (`PEquiv.ofSet_univ` and `PEquiv.toMatrix_refl`); and multiplying a matrix by diag(P) on the left keeps the rows of the slots in P and zeroes the others, and on the right keeps the columns of the slots in P, so that mul(diag P, diag Q) = diag(P ∩ Q) (`PEquiv.toMatrix_mul_apply` and `PEquiv.mul_toMatrix_apply` at `PEquiv.ofSet` P).

Route (T1). (a) from 1.2(b): the rows and columns of op(π) have at most one nonzero entry and its nonzero entries join slots of one colour, so op(π) is a scalar, and so is diag(P) = op(mask P); a product of a table with op(π) or diag(P) has one term, which gives the formulas for pre and post and, at π = mask P, the clauses on diag and restrict. (b) is (a) for S = stock(p).

*Needs:* 0.23; 0.24; 1.2; 2.10; Mathlib `PartialEquiv`, `PartialEquiv.symm`, `PartialEquiv.ofSet`, `PEquiv`, `PEquiv.ofSet`, `PEquiv.toMatrix`, `PEquiv.toMatrix_apply`, `PEquiv.toMatrix_mul_apply`, `PEquiv.mul_toMatrix_apply`, `PEquiv.symm_symm`, `PEquiv.toMatrix_trans`, `PEquiv.self_trans_symm`, `PEquiv.symm_trans_self`, `PEquiv.ofSet_univ`, `PEquiv.toMatrix_refl`.

Locators: OAI26lib Geo/Switch.lean (Scope, diag, Switch, src, dst, rev, op, hit, op_ne, scalar, pre, post, mul_left, mul_right, undo, redo, mask, and for diag: scalar, left, right, pre, post, identity, zero, mul, add, onGate, onGate_eval, gate_fix). The library states (b); (a) is written here, its route being the library's with stock(p) replaced by any stock.

*Status:* T1; (a) written here, T1.

**Checks.**

- *A swap of two slots.* For two slots 1 and 2 of one colour and π the swap, op(π) has the entries (1, 2) and (2, 1), rev(π) = π, and mul(op π, op π) is the identity on {1, 2} = diag(src), as the identity mul(op rev π, op π) = diag(src) says.
- *Colours must be kept.* If slots 1 and 2 have different colours, the swap is a partial bijection but op(π) is not a scalar, its nonzero entries joining two colours (0.24, Checks, shows how post then leaves the signed cell tables).
- *The empty switch.* With src = dst = ∅, op(π) = 0 = diag(∅), and both product identities read 0 = diag(∅).

### 4.18 Baskets

A *basket* is a set b of shares; roof(b) is the set of hub slots, of every fork, whose share lies in b; load(X) is the set of shares whose node lies in the mask X; density(b) = #b/(2·#shares). Adds(b, c, a) means that b and c are disjoint with union a. Advance(b, c, a) means that some basket v with #v = #b has Adds(c, v, a), or some basket v with #v = #(complement of c) has Adds(a, v, b).

Prove: density(load X) = stake(X); 0 ≤ density ≤ 1; density(all shares) = 1/2; roof(load X) is the set of hub slots whose node lies in X; Adds(b, c, a) gives disjoint roofs uniting to roof(a) and density(a) = density(b) + density(c); b and its complement add to all shares; for all baskets b and c some a has Advance(b, c, a); and if #b = #c, some switch of stock(p) has src = roof(b) and dst = roof(c).

Route (T1). Counting. Advance: if #b ≤ #(complement of c), take v ⊆ complement of c with #v = #b and a = c ∪ v; otherwise take v ⊆ b with #v = #(complement of c) and a = b minus v (Mathlib `Finset.exists_subset_card_eq`). Exchange: a bijection e : b → c (Mathlib `Fintype.equivOfCardEq`) acts on hub slots by (fork, v) ↦ (fork, e(v)) for v ∈ b, and the cell of a hub slot depends only on its fork (2.9), so this is a switch (4.17(b)).

*Needs:* 2.8; 2.9; 3.13; 4.16; 4.17; Mathlib `Finset.exists_subset_card_eq`, `Fintype.equivOfCardEq`, `Finset.card_compl`.

Locators: OAI26lib Geo/Basket.lean (Basket, roof, load, density, density_load, density_bound, density_all, roof_load, roof_all, Adds, Adds.disj, Adds.cover, Adds.sum, adds_compl, Advance, exists_advance, exchange).

*Status:* T1.

**Checks.**

- *The empty exchange.* For b = c = ∅ the switch given is the empty one, with src = dst = ∅.
- *Advance adds sizes modulo the total.* With four shares {1, 2, 3, 4}: for b = {1, 2} and c = {3}, #b = 2 ≤ 3 = #(complement of c), and v = {1, 2}, a = {1, 2, 3} give Adds(c, v, a), with #a = #b + #c = 3; for b = {1, 2, 3} and c = {2, 3}, #(complement of c) = 2 < 3, and v = {1, 2}, a = {3} give Adds(a, v, b), with #a = 1 = #b + #c − 4.

### 4.19 Stakes of scenes

Prove, for every board s: |stake(scene s) − coin| ≤ streak·N²; if n_fog(s) = 0, then |stake(scene s) − coin| ≤ streak/N; and if n_fog(s) = spec, then |stake(scene s) − (coin − streak·count(s))| ≤ streak/N.

Route (T1). Close(a, x, y), 0 ≤ b ≤ 1 and a ≤ b/2 give |x − y| ≤ b·y (ObstructionToMixing §0.28(e)). *Rough:* a = 10^7/N^40 ≤ 1/(2·N^39), and coin/N^39 ≤ coin·(log 2)^3·N²/(2·N^40) as 2/N ≤ (log 2)^3, both because N ≥ 2^40 (ObstructionToMixing §1.1). *Fog-free:* 4.16(c) with Close(N^(−58), price, unit) (ObstructionToMixing §1.6(a)) gives Close(N^(−57), stake, coin), and coin/N^56 ≤ coin·(log 2)^3/(2·N^41). *Full fog:* stake − (coin − streak·count) = (stake − scale·price) − coin·(1 − price/unit − signal·count) (ObstructionToMixing §1.6(c)), at most s^400·scale·price + coin/N^43 in absolute value, with scale·price ≤ 2·stake ≤ 1, s^400 ≤ (log 2)^3/(4·A^3·N^41) and 4/N² ≤ (log 2)^3, as s^400 = exp(−400·N^40), A = N^500 and N ≥ 2^40 (ObstructionToMixing §1.1).

*Needs:* 4.16; ObstructionToMixing §0.28; ObstructionToMixing §1.1; ObstructionToMixing §1.6.

Locators: OAI26lib Geo/Faces.lean (stake_rough, stake_clear, stake_mist).

*Status:* T1.

**Checks.**

- *The constants at the least stage.* At N = 2^40: 10^7/N^40 ≤ 1/(2·N^39) is 2·10^7 ≤ N ≈ 1.1·10^12; and (log 2)^3 ≈ 0.333 ≥ 2/N.
- *The identity of the full fog.* coin − streak·count = scale·unit·(1 − signal·count), and subtracting it from stake gives (stake − scale·price) + scale·price − scale·unit + scale·unit·signal·count, which is the right side of the route.

### 4.20 Clips, flags and heads

Let f be a step from s to t along the hue i with rise r. For a board u, k ∈ ℕ, w ∈ ℝ and a relation T between passes (ObstructionToMixing §5.27(c)) and points of ℝ^d: clip(u, k) is the mask of the nodes of u whose lane has digit read(block(s, i), lane) < k; flag(u, k, w, T) is the mask of the nodes x ∈ clip(u, k) with T(pass of the lane of x, knots_w(x)), where knots_w(x)_i = knot_ν(u)(w, g_i) for the grid cell g of x. Put head = clip(s, good_r), input = clip(s, C_r) and output = clip(t, R_r); for a design σ, ret_x(σ) = flag(s, C_r, 1, keepX(σ)) and ret_z(σ) = flag(t, R_r, h_r, (a, z) ↦ keepZ(σ, z)) (ObstructionToMixing §3.18); and for a suite S, lost(S) = flag(s, C_r, 1, (a, x) ↦ not Good(S, a, x)) (§4.21 there).

Prove:

- (a) For a cylinder (u, block(s, i), m, pool(s, i)) of size m (ObstructionToMixing §5.26(c)) and k ≤ m: stake(flag(u, k, w, T)) = stake(scene u)·(k/m)·mean_a freq_g T(a, knots_w(g)), the mean over the passes a and the frequency over the grid cells g of u; and stake(clip(u, k)) = stake(scene u)·k/m.
- (b) stake(input) ≤ A/rows.
- (c) stake(scene t) ≤ stake(head) + 1/A^30.

Route (T1 given ObstructionToMixing §§1.7(a), 3.15, 5.26(c) and 5.27(c)). (a) 4.16(b); the chart of the cylinder (ObstructionToMixing §5.27(c)) is a bijection of the lanes of u with the pairs (pass, digit below m), reading both; frequencies of a conjunction of conditions on separate factors multiply (§1.7(a) there). (b) The source cylinder has size I_r (ObstructionToMixing §5.26(c)); C_r/I_r ≤ 2/rows (§3.15 there) and stake ≤ 1/2. (c) stake(head) = stake(scene s)·good_r/I_r; 4.16(c) at s and t with Close(A^(−38), (good_r/I_r)·price(s), price(t)) (ObstructionToMixing §3.15) gives Close(A^(−35), stake(head), stake(scene t)), as 2·s^450 + A^(−38) ≤ A^(−35), since s^450 = exp(−450·n^40), A = n^500 and n ≥ 2^40 (ObstructionToMixing §1.1); so (1 − A^(−35))·stake(scene t) ≤ stake(head), and stake(scene t)/A^35 ≤ 1/A^30.

*Needs:* 2.8; 3.13; 4.16; ObstructionToMixing §0.28; ObstructionToMixing §1.1; ObstructionToMixing §1.7; ObstructionToMixing §3.13; ObstructionToMixing §3.15; ObstructionToMixing §3.18; ObstructionToMixing §4.19; ObstructionToMixing §4.20; ObstructionToMixing §4.21; ObstructionToMixing §5.24; ObstructionToMixing §5.26; ObstructionToMixing §5.27; ActivationOfProjectedProductsPartII §4.14.

Locators: OAI26lib Geo/Expose.lean (Node.loc, Node.loc_bound, clip, flag, head, input, output, testX, testZ, lost, flag_stake, clip_stake, input_stake, head_stake).

*Status:* T1 given ObstructionToMixing.

**Checks.**

- *The full clip.* For k = m and T always true, flag(u, m, w, T) = clip(u, m) = scene(u), since On(u, x) gives read < m for every lane; (a) reads stake(scene u) = stake(scene u)·1·1. For k = 0 the clip is empty and both sides are 0.
- *The input bound is generous.* C_r/I_r ≤ 2/rows gives stake(input) ≤ (1/2)·(2/rows) = 1/rows, and (b) asks only A/rows.

### 4.21 Balance and the chosen suite

Call a grid size an *atlas size* if it is at least s^(−450) and at most s^(−10000), the two hypotheses of ObstructionToMixing §4.20(a) on a grid size. Let f be a step from s to t with rise r.

Prove:

- (a) ν(s) is an atlas size; more generally, ν(u) is an atlas size for every board u, ν(t) among them.
- (b) For every suite S regular at ν(s) (ObstructionToMixing §4.20), stake(lost S) ≤ 1/A^100.
- (c) For every design σ, Close(s^10, sh(ret_x(σ)), sh(ret_z(σ))).
- (d) Suites regular at ν(s) exist (ObstructionToMixing §4.20(a), with (a)); suite(f) is one of them, chosen, and stake(lost(suite f)) ≤ 1/A^100.

Route (T1 given ObstructionToMixing).
- (a) For every board u, ν(u) ∈ [(3/5)·s^(−500), (5/3)·s^(−500) + 1] (2.8, the dials of every shape lying in [3/2, 5/2] by ObstructionToMixing §1.3(c)); and s^50 ≤ e^(−50) ≤ 3/5 and (5/3)·s^(−500) + 1 ≤ 2·s^(−500) ≤ s^(−10000), as s^k = exp(−k·n^40) with n ≥ 1 for every k ≥ 0 (ObstructionToMixing §1.1).
- (b) 4.20(a) with C_r ≤ I_r, ObstructionToMixing §4.21(a) (frequency at most A^(−120) of the grid points not good, for each pass), and stake ≤ 1/2.
- (c) By 4.20(a), stake(ret_x(σ)) = stake(scene s)·(C_r/I_r)·mean_a freq(keepX) and stake(ret_z(σ)) = stake(scene t)·(R_r/(2·I_r))·freq(keepZ), the target cylinder having size 2·I_r (ObstructionToMixing §5.26(c)). Then Close(s^450) twice (4.16(c)), Close(s^500, C_r, R_r/(1 + t_r)^8) (§3.15 there), Close(s^300) for both retentions (§4.19(a) there, at the grid size ν(s) for keepX and ν(t) for keepZ, both fine by (a)), averaged (a mean of values each Close(a) to y is Close(a) to y), and price(t) = price(s)·2·α_r/(1 + t_r)^8 (§3.13(a) there), which makes the main terms equal; 2·s^450 + s^500 + 2·s^300 ≤ 5·s^300 ≤ s^10, as s^290 ≤ e^(−290) ≤ 1/5; share counts are 2·#shares times stakes.
- (d) (b).

*Needs:* 2.8; 4.16; 4.20; ObstructionToMixing §0.28; ObstructionToMixing §1.1; ObstructionToMixing §1.3; ObstructionToMixing §3.13; ObstructionToMixing §3.15; ObstructionToMixing §4.19; ObstructionToMixing §4.20; ObstructionToMixing §4.21; ObstructionToMixing §5.26.

Locators: OAI26lib Geo/Balance.lean (atlas, close_av, close_share, lost_stake, balanced, suite, suite_ok, lost_bound); Geo/Sample.lean (Atlas, regular), for the hypotheses of ObstructionToMixing §4.20(a).

*Status:* T1 given ObstructionToMixing.

**Checks.**

- *The atlas range.* (3/5)·s^(−500) ≥ s^(−450), as 3/5 ≥ s^50; and (5/3)·s^(−500) + 1 ≤ s^(−10000).
- *The lost stake.* (1/2)·1·A^(−120) ≤ A^(−100): stake(scene s) ≤ 1/2, C_r/I_r ≤ 1, and the factor A^(−120) of ObstructionToMixing §4.21(a) leaves the margin A^(−20)/2.
- *Averaging keeps Close.* If Close(a, x_i, y) for every i of a nonempty finite set, then the mean of the x_i lies between e^(−a)·y and e^a·y, which is Close(a, mean, y); for an empty set the mean is the junk value 0 and the claim would fail for y > 0, which is why the passes, numbering bypass ≥ 1, are nonempty.

### 4.22 What the manuscript states

OAI26TSF by printed number and page; one line for each difference.

1. Definition 8.5, "Scalar and gate arrows" (p. 169), represents stacks by objects of an additive category, with composition given by matrix multiplication when a factor is scalar. 1.1 has one object V and exact laws for internal scalars and tables, additive only where the sum is again a scalar or a signed cell table.
2. Definition 8.6, "Square law for two multipliers" (p. 169), tests the square law by coefficients on tiles of slopes with trimmed endpoints. 1.1 uses the votes of 0.24(c).
3. Definitions 8.7–8.9, "Activation test", "Terminal batch" and "Wave batch" (p. 170), build tests from terminal and wave batches; the terminal batch asks m/l = (1 + t)^(g+2) up to fine error and a bypass multiplicity b with l/b ≥ exp(d^0.35), and the wave batch translated box pairs of equal mass up to fine error. 1.3 has one panel type with (rows) (1 − s²)·#I·(1 + t)^8 ≤ #R (g = 6), shared tiles at most s^21000·#I, scores as fields, and repetitions as the D of Ready with #D·N ≤ s^(−10).
4. Theorem 12.9, "Obstruction to mixing" (p. 338), with its requirements on p. 339, asks activation tests of actual rank equal to the volume and masks of rank equal to the volume. Here readiness is proved (1.7, 3.12, 3.14, 3.15), and ObstructionToMixingPartIII derives the lengths of masks from the stakes of 4.16–4.21.
5. §12.4.2, "Realizing the kernel diagram by boxes" (p. 341), builds T = ⌈e_8⌉ layers with Q doubling, anchors and a potential choosing a layer of isomorphisms. Here ⌈16L⌉ layers with ratio 4 serve only the tolerance 1/L of 3.12, and no potential is used.
6. The manuscript's link tag alternates between 0 and 1 on successive layers (p. 341). Here the parity at the red tag of hub cells alternates (2.9), and hub-to-stage cables move tag 1 (3.13).
7. The paragraph "Lengths of repeated copies" (p. 345) doubles discrepancies modulo the total count. Here baskets advance by a fixed basket and are exchanged by switches (4.18), which ObstructionToMixingPartIII uses.

*Needs:* 1.1; 1.3; 1.7; 2.9; 3.12; 3.13; 3.14; 3.15; 4.16; 4.18.

*Status:* comparison.

### Examples

The stakes of the scenes of the blank board and of a board with a full fog, against coin and coin − streak·count; the swap of two hub slots of one fork as a switch; a basket and its complement; the retained sets ret_x(σ) and ret_z(σ) of a design for a step along fog.

### Dependencies

4.16 uses 2.8, 3.13, ObstructionToMixing §0.28, ObstructionToMixing §1.1, ObstructionToMixing §1.5, ObstructionToMixing §1.6, ObstructionToMixing §1.7, ObstructionToMixing §5.24 and ObstructionToMixing §5.26. 4.17 uses 0.23, 0.24, 1.2 and Mathlib `PartialEquiv` and `PEquiv` with the matrices of partial equivalences; its clause (b) also uses 2.10. 4.18 uses 2.8, 2.9, 3.13, 4.16 and 4.17. 4.19 uses 4.16, ObstructionToMixing §0.28, ObstructionToMixing §1.1 and ObstructionToMixing §1.6. 4.20 uses 2.8, 3.13, 4.16, ObstructionToMixing §0.28, ObstructionToMixing §1.1, ObstructionToMixing §1.7, ObstructionToMixing §3.13, ObstructionToMixing §3.15, ObstructionToMixing §3.18, ObstructionToMixing §4.19, ObstructionToMixing §4.20, ObstructionToMixing §4.21, ObstructionToMixing §5.24, ObstructionToMixing §5.26 and ObstructionToMixing §5.27 and ActivationOfProjectedProductsPartII §4.14. 4.21 uses 2.8, 4.16, 4.20, ObstructionToMixing §0.28, ObstructionToMixing §1.1, ObstructionToMixing §1.3, ObstructionToMixing §3.13, ObstructionToMixing §3.15, ObstructionToMixing §4.19, ObstructionToMixing §4.20, ObstructionToMixing §4.21 and ObstructionToMixing §5.26. 4.22 compares 1.1, 1.3, 1.7, 2.9, 3.12–3.15, 4.16 and 4.18 with the manuscript.

## Downstream consumers

A citation §k or §k(x) of this roadmap in the roadmaps below means section L.k (Conventions, Numbering).

- *ObstructionToMixingPartIII* (recipes, the realisation and the veto) builds on 1.1, 1.3, 1.4, 2.8–2.10, 3.13–3.15 and 4.16–4.21, among them the clauses 1.3(a), (b) and (d), 2.8(a)–(b), 2.9(a)–(b), 2.10(a) and (c), 4.16(a) and (c), 4.20(a)–(c) and 4.21(c)–(d): its consoles are actions (1.1), its goal is stated for the stock of a stage and its fit (2.10(c)), and it identifies the stakes of 4.16–4.21 with the lengths of masks. Its headline, in the section its family numbers 21, is the veto, proved in the collection's Lean development (OAI26lib Geo/Relative.lean, relative, applied in Production.lean, production). It derives the goal: for every large hyperreal L there is an internal stock fitting the environment of L such that no active action of the stock on an object of length 1 without 2-torsion, in a length category at any scale at least EjS_2 of HyperfiniteLengthCategoriesPartII §5.14(e), a fixed scale from the collection's sequences of scales that ObstructionToMixingPartIII names in the section stating the veto, admits an expanding net of the stated sizes. It derives it from one hypothesis, the sampling property for every scale, signature, length category, clock and object, which SamplingFromExpandingNetsPartII proves in its section 4.19(b). The veto is conditional on activity, the injectivity of every gate at a table ready at tolerance 1/L, which the roadmap applying the veto provides.
- *InterpolationAtRetainedPlacesPartIII* builds an action of the stock of a performance, its concert, on 1.1.
- *VerticalFluxReductionPartII* uses actions (1.1).
- *VerticalFluxReductionPartIII* uses actions and the closure of scalars and signed cell tables under post and pre (1.1, 1.2(c)–(d)).
- Through the goal of ObstructionToMixingPartIII: InterpolationAtRetainedPlaces Parts III–V; and, in the source collection's formal library, the assemblies of the end results of ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness, which take the goal as a hypothesis.

## Scope and ownership

This roadmap owns:

- internal types and typed transfer, probes and legality, scales with residue values and precisions, signatures, length-category axioms, zones, subquotients and their graph maps (0.27–0.33);
- rectangles, cells, bricks, stocks and Fits; tables, signed cell tables, scalars, identity, mul, post, pre, Missing, votes and Square, chosen sectors, activation problems of a table, mass(h) and Ready; the sectors and masses of good cells and bricks and the range at an entry of a signed cell table (Layer 0);
- actions of a stock on an object of a length category at a scale, the closure of scalars and signed cell tables under products, negatives, post and pre, pieces, panels, packs and packed pieces, weights of sets of slots, frame boxes, panels at frames, the certificate of a pack and panel activation (Layer 1);
- the layers, nodes, shares, forks, batches and slots of a stage, their tags and cells, the light, flash and cable bricks, the stock of a stage and its fit (Layer 2);
- bobbins and their cable lines with drum panels, bridges, masks, attics and halls, padded parades, the march and the walk (Layer 3);
- stakes, coins and streaks, switches and diagonal masks for every stock, baskets with Adds, Advance and their exchange, the stakes of scenes, clips, flags and heads, atlas sizes, the balance of retentions and the lost stake of regular suites (Layer 4).

Sections 0.23–0.26 belong with Layer 1 of SimultaneousArithmeticRealization, its cells, bricks, stocks, signed cell tables, scalars, square law, activation problems, sectors, masses and pins; they are stated here because every layer of this roadmap rests on them. Sections 0.27–0.28 belong in HyperfiniteLengthCategories Layers 2–4, 0.29 in HyperfiniteLengthCategoriesPartII Layers 1–2 and HyperfiniteLengthCategoriesPartIII Layer 1, and 0.30–0.33 in HyperfiniteLengthCategoriesPartIII Layers 1–3. Their general foundations are owned here for the actions of 1.1; the statements use arbitrary signatures, directed universes and horizons. Sections 1.2 and 4.17(a) belong with the scalars and signed cell tables of 0.24, of which they are the closure laws and the calculus of colour-preserving partial bijections.

It leaves to named roadmaps, and states none of:

- environments and their validity, and Up and Close with their calculus: stated by ObstructionToMixing §0.28;
- activation problems, groupings, specifications, blocks and matrix certificates with their validity and claims, and knots: stated by ActivationOfProjectedProductsPartII §4.14;
- sectors of slopes, their cones, the angular measure, its density and the mass of a sector: stated by PressureLawsAndTaggedPacketsPartIV §5.10;
- the many-sorted ultrapower transfer theorem and directed unions of image ultrapowers: stated by NonstandardExtensionsAndTransfer §1.1;
- convex rings at a scale, growth classes and fields of representatives: stated by ValuationsOfOrderedFields §§2.3, 3.3 and 4.1; 0.29 specialises these to the internal real field and adds the legality law and precisions;
- stages and their envelope, shapes, the dials, prices, the unit, the signal and the count, frequencies and coarse comparisons, boards and push, rises, the boxes and the palette of a rise, y-tiles and tiles, retention, suites and regular suites, Good, blocks and steps, media, lanes and cylinders, passes and charts: stated by ObstructionToMixing §§1.1–1.7, 2.8, 3.13–3.15, 3.17, 3.18, 4.19–4.21, 5.24, 5.26 and 5.27;
- finite sums, floors and ceilings, partial equivalences and finite cardinalities, and the matrices of partial equivalences with their products, composites and identities, which are the matrix identities of 4.17: already in the library (Mathlib; the contracts from Mathlib below).

This roadmap proves readiness of tables, not activity: the injectivity of gates at ready tables, the goal and the veto, the identification of stakes with the lengths of masks and the realisation are ObstructionToMixingPartIII's, and the sampling property that the veto assumes is SamplingFromExpandingNetsPartII's. OAI26TSF Definitions 8.5–8.9, Theorem 12.9 and §12.4.2 are compared, not stated (4.22).

## Exact supplier contracts

### From Mathlib

- `Filter.Germ`, `Filter.Germ.coe_eq`, `Ultrafilter.map`, `Filter.hyperfilter`, `Small` and `Shrink`: germs, image ultrafilters and copies of the typed fibres (0.27–0.28).
- `AddCommGroup`, `AddSubgroup`, `QuotientAddGroup.mk`, `IsModularLattice` and `GaloisConnection`: the group, quotient, lattice and order vocabulary of 0.30–0.33.
- `finsum` and its evaluation on a finite type (`finsum_eq_sum_of_fintype`): the finite sums of mul, post, pre, weight and mass (1.2–1.7).
- `Nat.ceil`, `Nat.floor`, `Nat.le_ceil`, `Nat.ceil_lt_add_one`, `Nat.floor_le`, `Nat.lt_floor_add_one`: H, copies, ν(s), shares(s) and grits (2.8, 2.10).
- `PartialEquiv`, `PartialEquiv.symm`, `PartialEquiv.ofSet`: switches, their reverses and masks (4.17, 4.18).
- `PEquiv`, `PEquiv.ofSet` and the matrix `PEquiv.toMatrix` of a partial equivalence, with `PEquiv.toMatrix_apply`, `PEquiv.toMatrix_mul_apply` and `PEquiv.mul_toMatrix_apply` (a product with the matrix of a partial equivalence picks one row or one column), `PEquiv.toMatrix_trans` (the matrix of a composite is the product of the matrices), `PEquiv.self_trans_symm`, `PEquiv.symm_trans_self` and `PEquiv.symm_symm` (composites with the inverse are the partial identities of the domain and of the range), `PEquiv.ofSet_univ` and `PEquiv.toMatrix_refl` (the matrix of the identity is the identity matrix): the matrix identities of 4.17, for matrices over ℤ on the finite type of slots.
- `Finset.exists_subset_card_eq` (a finite set has a subset of every size up to its own), `Finset.card_compl`, `Fintype.equivOfCardEq` (finite types of equal cardinality are equivalent), `Fintype.card_fun`: Advance and the exchange of baskets (4.18), and the counts of grid cells (2.8).

### From Tau Ceti

No declaration of the pinned Tau Ceti is used.

### From TauCetiRoadmap.ActivationOfProjectedProductsPartII

- §4.14(a): activation problems and their range (0.24, 1.7).
- §4.14(c): groupings, specifications, blocks with their boxes and validity at M, matrix certificates, their validity and claim, and "activates at (M, c)" (0.24, 1.7).
- §4.14(e): knot_n(w, i) with the bound |knot| + w/(2n) ≤ w/2, the cover of [−w/2, w/2], the spacing w/n and uniqueness (2.9, 2.10, 4.20).

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIV

- §5.10: Mom, slopes and dir; sectors of slopes and their cones, a slope lying in a sector exactly when its dir lies in the cone; rectangles of slopes with positive widths as sectors, with their cones (§5.10(a)); the angular measure with density c/|dir x|^(#ι+2), the mass of a sector and its positivity (0.23–0.25, 1.5, 1.7).

### From TauCetiRoadmap.NonstandardExtensionsAndTransfer

- §1.1(a), (d): transfer for many-sorted ultrapowers and the elementary union of the image ultrapowers of a directed family of sampling maps; 0.27 builds the typed fibres and dependent representation calculus on this theorem.

### From TauCetiRoadmap.ValuationsOfOrderedFields

- §2.3(a), (d): the convex ring P_g of elements bounded by a standard power of max(2, |g|), its maximal ideal m_g, their order relations and residue comparisons (0.29).
- §3.3(a)–(b): maximal subfields of a convex ring in an ordered real closed field containing a specified subfield, and their unique residue retractions (0.29).
- §3.4: real closedness of ultrapowers and the ordered diagonal embedding (0.27).
- §4.1(a): the linearly ordered growth classes, with their least class and their order by inclusion of rings (0.29).

### From TauCetiRoadmap.ObstructionToMixing

- §0.28: environments and their validity (a); Up and Close (b) with their calculus (c)–(e), including transitivity, products, powers, inverses, quotients, sums over a finite set at a common width, and the passage between Close and absolute bounds (0.23, 0.25, 1.1, 1.3–1.5, 1.7, 2.8, 3.11–3.13, 4.16, 4.19–4.21).
- §1.1: stages, the envelope e(p) and the bounds (a)–(c) (2.8–2.10, 3.11–3.13, 4.16, 4.19–4.21).
- §1.2: shapes, counts and hues (2.8, 2.9).
- §1.3: the dials P and B, with P, B ∈ [3/2, 5/2] (§1.3(c)) (2.8, 2.9, 3.13, 4.21).
- §1.5: lanes and prices (4.16).
- §1.6(a), (c): unit, signal and count, Close(N^(−58), price, unit) for fog-free shapes, Close(10^6·N^(−40), price, unit) for all, and |1 − price/unit − signal·count| ≤ N^(−43) for a full fog (4.16, 4.19).
- §1.7(a), (b): frequencies with the product formula, and Close(a, ⌈x⌉, x), Close(a, ⌊x⌋, x) and the factor 2 (2.8, 4.16, 4.20).
- §2.8: boards and push, push(s, i, 1) adding 1 at a pending hue (2.8, 2.9).
- §3.13(a), (c): rises, P(dst) = (1 + t)·P(src), B(dst) = h·B(src), the price ratio, t ≥ 1/(100d), I ≤ zmin and lanes ≤ zmin (2.8, 2.10, 4.21).
- §3.14: cut, span, side, target and T with their bounds (2.10).
- §3.15: rows, R, C, good and their comparisons (2.10, 4.20, 4.21).
- §§3.17 and 3.18: passes, y-tiles, cy, keepX and keepZ, and the bound (a) on y-centres (2.10, 4.20).
- §4.19(a): retention under random translations (4.21).
- §4.20: suites, Regular and (a) the existence of regular suites at a fine grid size at most s^(−10000) (4.20, 4.21).
- §4.21: Good and (a) the frequency of points not good (4.20, 4.21).
- §5.24: blocks, steps and #boards ≤ A², #steps ≤ A³ (2.8–2.10, 4.16, 4.20).
- §5.26: media, Lanes, cylinders, (c) the source and target cylinders of a step with a common pool, (d) #Lanes(s) = lanes(s), and (e) these for every medium (2.8, 2.10, 4.16, 4.20, 4.21).
- §5.27(c): passes and the chart of a cylinder, for every medium (§5.27(d)) (4.20).

## References

- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, preprint, 2026, in the authors' repository openai/math at commit 25d68c0. Machine-written and not refereed. Definitions 8.5 and 8.6 (p. 169); Definitions 8.7–8.9 (p. 170); Theorem 12.9 (p. 338) with its requirements and the paragraph "Repeating the matrices" (p. 339); §12.4.2 (from p. 341), with its layers and link tag (p. 341); the paragraph "Lengths of repeated copies" (p. 345).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, folder lean/OAI of openai/math at commit 25d68c0. Machine-written and not refereed. The files under lean/OAI/NumberTheory/EllipticRank named at each section: Housing/Basic, Ops, Region, Ready, Cell, Bounds, Brick, Mass, Pin, Action, Closure, Panel, Pack, Weight, Sums, Frame, PanelFrame, Canon, DeclareACT, Block, Cert and Activate; Geo/Tower, Population, Paint, Booth, Lights, Inventory, Bobbin, Drum, Limits, Yards, Routes, Pad, Walk, Stake, Switch, Basket, Faces, Expose, Balance and Sample; and, for the headline of ObstructionToMixingPartIII, Geo/Relative and Production. For 0.27–0.33, the files under lean/OAI/NumberTheory (RankCircuits/NSA/… and RankCircuits/HX/…) and their declarations are named at those sections.
