# Roadmap: simultaneous feasibility of prices, part II: seals, quotes, doubling schedules and the inventory theorem

**Summary.** The end goals this roadmap serves are three statements, each given the inputs its roadmap names: for an elliptic curve over ℚ, every zero of the completed L-function lies on the central line Re s = 1 (ZerosOfEllipticLFunctions) and the rank equals the order of vanishing of the L-function at s = 1 (RankAndOrderOfVanishing); for an abelian variety over a number field, the Tate–Shafarevich group is finite (TateShafarevichFiniteness). They are reached through the realization theorem of SimultaneousArithmeticRealizationPartV, whose hypothesis is the inventory theorem proved here, applied once, to the wallet bank of a ready expedition that SimultaneousFeasibilityOfPricesPartIV builds.

This second part of SimultaneousFeasibilityOfPrices fixes a palette P with working scales T = M^J, F = T^J, R = F^J and H = R^J, an extra E (a set of tables for each menu) and a wallet bank W for (P, E): a predicate "good" on wallets whose members obey the twelve wallet laws, with a good start wallet and the operations peel, produce and execute. A state of W is a good wallet with a dormant bill; its potential is the wallet's spending minus the bill's claim, plus a small charge for ink and coupons.

The headline theorems:

- *The inventory theorem.* For every palette P, every extra E for P and every wallet bank W for (P, E), the contract of (P, E) holds: every finite set of at most M tickets has one table p and one height function h with Blanket(p), Cap(h) and every ticket of the set holding for (p, h).
- *Seals.* For every book B, W has a seal: a mask and a base state of potential at most R^30 such that every state within radius T^300 of the base is ready for B and gives every cold atom of B a value stable to within 1/F, while no gap of size 0 from the base wallet reaches a potential more than 1 below the base's.
- *Seal against threat.* A seal of W for a book B and a threatening play of B cannot both exist.
- *Doubling schedules.* Every play of a book has a schedule: a cargo route from a start cargo of at most T^25 tokens and credit at most mass·burden + tank/G^5, through u slow and u fast units with G^8 ≤ u ≤ G^9 and at most l^2 fast steps, to a cargo covering the dues of all units.

It reads tests from PressureLawsAndTaggedPackets; the threat of an unsolved book, which the seals contradict, rests on a separation theorem for convex sets in ConvexAnalysisAndDuality; SimultaneousFeasibilityOfPricesPartIV builds the wallet bank to which SimultaneousArithmeticRealizationPartV applies the inventory theorem; and the first fundamental theorem of asset pricing (DiscreteTimeFinance) has a step of the same shape and is compared, not applied.

Below, Layer 0 states the vocabulary of the family (palettes, the contract, wallets and wallet banks, books, plays and threats, the price lemmas at a sound wallet), the reduction of the contract to books and the threat of an unsolved book; Layer 1 treats states, potentials, forward balls, the settling of a bounded score and peeling; Layer 2 towers of ready states, built one depth of tokens at a time, and seals; Layer 3 quoted tables near a seal, averaged over random warm-ups through the smoothing lemma, a general fact on multisets: averaged over random backgrounds with multiplicities uniform in {0, …, N − 1}, the marginal of a real function of multisets whose increments are at most K, on the sizes the backgrounds and s reach, is additive up to K·#s·(#s − 1)/N at a multiset s, and nearly linear along a ray; Layer 4 doubling schedules; Layer 5 the execution of a schedule against a threat and the inventory theorem.

## Conventions

- **Numbering.** Section N of this roadmap is the section k.N of Layer k: §§1–4 are 1.1–1.4, §§5–7 are 2.5–2.7, §§8–10 are 3.8–3.10, §§11–12 are 4.11–4.12 and §§13–17 are 5.13–5.17; §17(e), for instance, is 5.17(e). Clause letters (a), (b), … are kept; a clause this roadmap adds takes the next free letter: 1.2(i), 1.3(b), 2.5(d)–(e), 3.9(c) and 4.11(f), of which 1.3(b), 3.9(c) and 4.11(f) are general forms. Layer 0 is outside this numbering: its sections are 0.N, N being the number under which the family of SimultaneousFeasibilityOfPrices cites the section of that roadmap in which the statement belongs (§§1–7 the vocabulary and the contract, §§8–10 bookkeeping, §§11–12 wallets and wallet banks, §§14–17 books and threats, §§18–20 the price lemmas), with the same clause letters; 0.21 is the stitching of tests, and Layer 0 has no 0.13 or 0.16, the inventory theorem being 5.17(e) and the separation of convex sets ConvexAnalysisAndDuality §1.5. The comparison with the manuscript, which states no target, stands after Layer 5.
- **Layer 0 and the base part.** The objects of Layer 0 belong in the base part of the family, SimultaneousFeasibilityOfPrices, and each section of Layer 0 names the layer of that roadmap in which it belongs. They are: shapes, volumes and codes (0.1); tokens, forks, children, depth and Fits (0.2); the stitching of tests (0.21); the laws Invariant, LocalCore and Local on tables (0.3); blocks, bundles, juxtaposition, products, copies, noop, fusion and stubs, and the prices full, diff, proj, rebate, minusK and minusI (0.4); the scale (0.5); rolls with their fair bit, coupons, pads, ask and palettes (0.6); good tokens, menus, extras, Clamp, Blanket, Prices, Cut, the trades reset, split and cash with their payoffs and Honest, Cap, joints, Adds, tickets and the contract (0.7); slot lists, bags and counting (0.8); reindexings, Same blocks, piles, taps, the blocks of bundles and rewiring (0.9); stamps, ports, the wallet catalog, supply, native and hero ports, tolls, bills of lots, masks, wallets, bills, needs and availability, Move, Mint, warm-ups and masked quotes (0.11); blueprints, loss, fines, Production, Execution, the twelve laws of soundness and wallet banks (0.12); cabinets, books, visible tokens, known forks, Quoted, Solved and the reduction to books (0.14); Small, probes and atoms (0.15); excess, plays, pools, bulk, debts, earnings and threats (0.17); and the price lemmas at a sound wallet (0.18–0.20).
- **Tests.** Ports, reads, tests (finite multisets of reads), the relation Can(T, r), "T determines f at depth d", the order S ≤ T, the pull-back t∘g along a map g, retiming and shifting are those of PressureLawsAndTaggedPackets §1.6; the calculus of ≤ (transitivity, 0 ≤ T, S + T ≤ U if and only if S ≤ U and T ≤ U, invariance under shifts, and ex(d, f) ≤ T if and only if T determines f at depth d) is PressureLawsAndTaggedPacketsPartIV §1.1(o). ex(d, f) is the test with one exact read of f at depth d. A *mode* is none (cold) or a place; at none the ports are the dry ports, with no probe labels, so a cold test has exact reads only.
- **Junk values and signs.** In loss (0.12(a)), n − 2 is subtraction of natural numbers, and loss is used with n ≥ 2 only; copies(A, 0) is the empty product, Same as nil; the maximum over the empty family of argument depths of a fork is 0. diff(x, y) reads the label of x minus that of y and is symmetric for Invariant tables (0.9(e)); rebate is the cold cost minus the hot one, nonnegative at a sound wallet (0.20(b)); the image blueprint has starts −1 and its read at depth 0, the kernel blueprint starts 0 and its read at depth 1 (0.12(a)).
- **Standing data.** P is a palette with scale J, l, G, M (natural numbers) and B, L (reals): `10^6 ≤ J ≤ l`, `l^32 ≤ L`, `L^32 ≤ G`, `G^64 ≤ M ≤ 2^J`, `1 ≤ B ≤ l`; `disc = 1/l`, `slack(v) = 1/M + v/G`, `T = M^J`, `F = T^J`, `R = F^J`, `H = R^J = M^(J^4)`, `dust = 1/H` and `fee(v) = dust + v/G^64` (§0.5(a)). E is an extra for P and W a wallet bank for (P, E) (§0.12(e)); "bank" alone means W. A table is a real function on the queries of the token catalog with the clock of P.
- **Letters.** B names a book, except where it is the real B of the scale: in the inequalities of the scale, in `proj(·, 0, B)` and in `rebate_q(B, ·)`, B being the depth at which rebates are read. R is always the scale F^J; the natural number that bounds the sizes in the general form 3.9(c) is Z.
- **Sizes.** Every inequality among the scales used below follows from these: M ≥ 10^6; `M^a ≤ T` for a ≤ 10^6, `T^a ≤ F` and `F^a ≤ R` likewise, and `R^a ≤ H` for a ≤ 10^6; `G ≤ M` and `L ≤ G^(1/32)`. For instance `T^4/F ≤ 1/T^500` (as J ≥ 504), `R^100·T^300 ≤ H/2`, `2·T^20 < F`, `M^7 ≤ T` and `2l ≤ G`. Witness: J = l = 2^30, L = 2^960, G = 2^30720, M = G^64 = 2^1966080 and B = 1 form a scale, since 1966080 ≤ 2^30; there `G^8 = 2^245760`.
- **Wallets.** For a wallet w: shelf_w(k) counts the copies of a port k, and ink, spent, the table q and wire are its fields (§0.11(b)); prices at w are those of q. cold_w(A) = cost_q(none, A) is the cold value of a cold block A (a block of the wallet catalog at the cold mode). #l is the number of slots of a lot l (a slot list of the wallet catalog) and bill(l) the sum of their tolls; wrate, werr, wr and we are the rates and errors of slots and their sums over a bundle (§0.11(a)). one(s, α) is the bundle with the single port (α, s). For a mask μ and a block A on tokens, μA is A with its key slots carried to wallet ports by μ, and μ(t) is the port of a token t. For a state x, w_x is its wallet and `rebate_x(b) = rebate_q(B, b)` with q the table of w_x.
- **Juxtaposition.** A·A′ is the juxtaposition of blocks (or of bundles, or of lots) A and A′, A^m = copies(A, m) is the juxtaposition of m copies, and Π_i A_i the juxtaposition of a finite family (§0.4(a)–(b)). For bundles k on K and i on I, k·i is a bundle on K × I.
- **Words with other meanings.** A *state* (1.2) is a good wallet with a dormant bill, not a state of a stage of an expedition. A *tower* (2.5) is a ready forward ball, not the tower of scales of §0.5. A *seal* (2.7) belongs to a wallet bank and a book. A *cargo route* (4.11) is an object; "Route." heads each proof route. The *ray* of a window (3.9) is a multiset of generators. "Bank" is never the bank of an arena (ActivationOfProjectedProductsPartIV, in the section that family numbers 1, clause (d)) nor the manuscript's bank of multiplier labels (OAI26TSF, Definition 8.3, p. 168). Pre-quotes (3.8) are not the quotes of an expedition. The *waypoints* of 5.16 are the objects the source calls checkpoints.
- **Reading the library.** OAI26lib is the formal library of the repository openai/math at commit 25d68c0; IV is its folder lean/OAI/NumberTheory/EllipticRank/Inv, and every path of a Locator line is under IV, except that a path beginning with EllipticRank/ is under lean/OAI/NumberTheory. It is machine-written and unrefereed, consulted as text: a Locator line names the files and declarations of a section, in plain type, and every one of them has a closed proof term there, so the statement is proved in that development. "Status: T1" says that the route written in the section is complete from Mathlib, the cited sections and earlier sections, every inequality among the scales being written out. "Status: T2" says that the statement is exact and that the route names the library's steps in order with what each takes, the numerical side conditions being the library's. OAI26TSF, the manuscript, is cited by printed number and page.

## Layer 0: Shapes, tables, palettes, wallets and books

This layer states the objects in which the inventory theorem is stated and proved, and the facts about them that Layers 1–5 use: grids, shapes, contexts, tables and catalogs; tokens; the stitching of tests and the laws on tables; blocks, bundles and their prices; scales; rolls, coupons and palettes; the inventory contract; the bookkeeping of slot lists, Same blocks and tapes; wallets, their twelve laws and wallet banks; books, the reduction of the contract to books and the threat of an unsolved book; and the price lemmas at a sound wallet. The ids of its sections are explained in the Conventions, and each section names the layer of SimultaneousFeasibilityOfPrices in which it belongs. Section 0.21 stands after 0.2 because 0.3 is the first section that needs it.

### 0.1 Grids, shapes, contexts, clocks, tables and catalogs

This section belongs in SimultaneousFeasibilityOfPrices, Layer 1 (shapes, tokens, tables and the inventory contract).

- **(a)** *Grids and shapes.* A *grid* is a finite type C of *colours* with *masses* mass(c) ≥ 0, a *modulus* m > 1 and a finite type Rep of *hidden repetitions*; R = ℤ/m, and 𝕜 = (C → ℤ) is a commutative ring under pointwise operations. A *shape* α is a finite type of *slots* with a colour cell(s) for each slot s, an abelian group Sig(α) of *signals* carrying a 𝕜-module structure, and an additive bijection `coord : Sig(α) → (slots → R)` with `coord(r·x)(s) = r(cell s)·coord(x)(s)` for r ∈ 𝕜. Its *labels* are Label(α) = (Rep → Sig(α)). Hom(α, β) is the set of 𝕜-linear maps Sig(α) → Sig(β) and Iso(α, β) the set of 𝕜-linear bijections. The *standard shape* of a finite coloured type S has signals Π_(s∈S) R, on which r ∈ 𝕜 acts at s through multiplication by r(cell s); the *empty shape* is the standard shape of the empty type. Shapes have products α × β (slots the disjoint union, signals the pairs) and indexed products Π_i α_i over a finite index type (slots the dependent sum, signals the families). The *volume* is `vol(α) = Σ_s mass(cell s)`. A *code* is a natural number n with a colouring of Fin n, and its shape is the standard shape of that coloured type.
  - The volume is nonnegative and additive: `vol(α × β) = vol(α) + vol(β)`, `vol(Π_i α_i) = Σ_i vol(α_i)`, and the empty shape has volume 0.
  - A bijection of slots from α to β that preserves colours gives an isomorphism α → β (transport of coordinates), and then vol(α) = vol(β). Conversely, isomorphic shapes have, for each colour, the same number of slots of that colour, and hence the same volume.
  - Every shape is isomorphic to the shape of its code (an enumeration of its slots with their colours), which has the same volume.
- **(b)** *Slot lists and contexts.* A *slot list* l over a type W is a finite index type I with a map I → W; size(l) = #I, and All(l, φ) says that φ holds at every slot of l. Slot lists are mapped along maps W → W′; single(w) has the one slot w and nil has none; the juxtaposition l ⊔ l′ has the indices I ⊔ I′, and the indexed juxtaposition of a finite family has the dependent sum of the index types. For a family of types α(w), w ∈ W (the *alphabets*), a *context* c is a slot list together with a type Ω_c of *symbols* and a bijection of Ω_c with Π_i α(slot i); sym_i is the i-th coordinate, and for starts s : I → ℝ the test `reveals(s) = Σ_i ex(s_i, sym_i)` on Ω_c reads each coordinate exactly at its start. Single, juxtaposed (symbols the product) and indexed contexts (symbols the product over the index) are contexts. A *renaming* from alphabets α over W to alphabets β over W′ is a map ρ : W → W′ with bijections α(w) ≃ β(ρ(w)); it transports contexts (the slots renamed, the symbols kept) and queries.
- **(c)** *Clocks, queries and tables.* A *clock* K is a finite type V of *places* with real *weights* wt(v) and ports at each place. A *query* (c, v, s, t) is a context c, a mode v, starts s and a test t on Ω_c at the ports of v. A *table* p, for alphabets α and a clock K, is any real function on queries; no law is assumed of it. Put `ent_p(c, f) = p(c, none, 0, ex(1, f))` for a map f on Ω_c, and `rate_p(w) = ent_p(single w, id)`.
- **(d)** *Catalogs.* A *catalog* over a grid has a type of *keys*, with a shape shape(k) for each key k, and a type of *auxiliaries* a, each with a finite nonempty alphabet. Its slots are key(k), with the alphabet Label(shape k), and aux(a), with the alphabet of a. For a slot list l of keys, the *bundle shape* of l is Π_i shape(l(i)), and the *lot* of l is the context with the slots key(l(i)) whose symbols are the labels of the bundle shape, the i-th symbol of x being r ↦ x(r)(i).

Route. The facts of (a) are finite sums over the slots: the volume of an indexed product is a sum over a dependent sum, and transport of coordinates along a colour-preserving bijection is 𝕜-linear. For the converse, the indicator of a colour c, an element of 𝕜, acts on Sig(α) as the projection onto the coordinates of the slots of colour c, a group of order m^n when α has n such slots; a 𝕜-linear bijection maps these images onto each other, and m > 1.

Status: definitions; the facts of (a) T1. Locator: OAI26lib, EllipticRank/Gems/Shape.lean (Grid, Shape, Shape.Label, Shape.Hom, Shape.Iso, Shape.of, Shape.empty, Shape.prod, Shape.pi, Shape.vol, Shape.vol_nonneg, Shape.vol_prod, Shape.vol_pi, Shape.vol_eq, Shape.relabel_of_iso, Shape.vol_eq_of_iso, Shape.iso, Shape.Code, Shape.codeIso) and EllipticRank/Gems/Catalog.lean (SlotList, Ctx, Ctx.sym, Ctx.reveals, Ctx.single, Ctx.prod, Ctx.pi, Clock, Query, Db, Db.ent, Db.rate, Rename, Catalog, SlotList.bundle, SlotList.lot).

*Needs:* PressureLawsAndTaggedPackets §1.6; Mathlib `ZMod`.

**Checks.**

- *Volume of a code.* With mass(c) = 1 and mass(c′) = 2, the code of length 2 coloured (c, c′) has volume 3, as has every shape with one slot of each colour; the flip of two slots of one colour is an isomorphism of a shape with itself, of the same volume.

### 0.2 Tokens and forks

This section belongs in SimultaneousFeasibilityOfPrices, Layer 1. Let C be a catalog.

- **(a)** *Tokens* are finite trees. Each key k gives a token seed(k), of shape shape(k). A *fork* f consists of a natural number n, tokens a_1, …, a_n (its *arguments*), codes K and I, and an isomorphism e from the bundle shape of (a_1, …, a_n) onto K × I; it has two tokens child(f, b), b ∈ {kernel, image}: the *kernel* f.k, of shape K, and the *image* f.i, of shape I. Sending seed(k) to k and child(f, b) to (f, b) is a bijection from the tokens onto the disjoint union of the keys and the pairs (fork, b); so child(f, b) = child(f′, b′) forces f = f′ and b = b′, and no child is a seed. Tokens admit induction and recursion: a property of every seed that passes from the arguments of a fork to its children holds for every token.
- **(b)** depth(seed k) = 0 and `depth(child(f, b)) = 1 + max_j depth(a_j)`, the maximum over the empty family being 0. The *depth of a fork* is `depth(f) = 1 + max_j depth(a_j)`, the depth of both its children, one more than the largest depth of its arguments. Fits_m(seed k) means vol(shape k) ≤ m; Fits_m(child(f, b)) means n ≤ m, that the bundle shape of f has volume at most m, and Fits_m(a_j) for every j; a fork fits when its children do. Then Fits_m(t) gives vol(t) ≤ m, and the bundle shape of f has volume vol(K) + vol(I), at least the volume of each child.
- **(c)** The *token catalog* C^tok has the tokens as keys, each with its shape, and the auxiliaries of C. The renaming *offer* from C to C^tok sends key(k) to key(seed k) and aux(a) to aux(a), with identity alphabets. For a fork f, proj_f ∈ Hom(bundle shape of f, I) is the second projection after e, and inc_f ∈ Hom(K, bundle shape of f) is e⁻¹ after the first inclusion.

Route. The volume of the bundle shape is vol(K) + vol(I) through e (0.1(a)); Fits_m(t) gives vol(t) ≤ m by induction on tokens, a seed directly and a child through the volume of the bundle shape.

Status: definitions; the facts of (b) T1. Locator: OAI26lib, EllipticRank/Gems/Token.lean (Catalog.Tok, Catalog.Tok.seed, Catalog.Fork, Catalog.Fork.child, Catalog.Tok.induction, Catalog.Tok.fold, Catalog.Tok.depth, Catalog.Fork.depth, Catalog.Fork.depth_child, Catalog.Tok.Fits, Catalog.Fork.Fits, Catalog.Fork.vol, Catalog.Fork.vol_child_le, Catalog.Tok.Fits.vol, Catalog.tokens, Catalog.offer, Catalog.Fork.proj, Catalog.Fork.inc).

*Needs:* §0.1.

**Checks.**

- *Depth is a maximum.* A fork whose two arguments are children of depth 1 has children of depth 2; the variant `1 + Σ_j depth(a_j)` would give 3. That fork itself has depth 2, not the largest depth 1 of its arguments; with the latter reading, precision(depth f) in 2.6 would be smaller by the factor M^4. A fork with no argument has K × I isomorphic to the empty shape, and its children have depth 1 and volume 0.

### 0.21 Stitching of tests

This section belongs in SimultaneousFeasibilityOfPrices, Layer 1. Let Ω be a type, X a test on Ω at ports P (probe reads allowed) and Y a test on Ω at ports Q. The tests *stitched from X and Y* form the least family of tests on Ω at the ports P that contains the one-read test (d + e, ℓ, f) whenever Can(X, (d, ℓ, f)) holds and ex(e, f) ≤ Y (a read of the map f made by X, exact or with probe label ℓ, its depth raised by a depth e at which Y determines f), contains 0, and is closed under sums and under passing from a member T to every test U ≤ T.

- **(a)** If T is stitched from X and Y, X ≤ X′ and Y ≤ Y′, then T is stitched from X′ and Y′.
- **(b)** If T is stitched from X and Y and g : Ω′ → Ω is a map, then the pull-back T∘g is stitched from X∘g and Y∘g.
- **(c)** If T is stitched from X and Y, then T shifted by d + e is stitched from X shifted by d and Y shifted by e.
- **(d)** If ex(d, f) ≤ X, ex(e, f) ≤ Y and s ≤ d + e, then ex(s, f) is stitched from X and Y.
- **(e)** A finite sum of tests stitched from X and Y is stitched from them, and so is a test each of whose reads, as a one-read test, is stitched from them.
- **(f)** If T ≤ X and ex(0, f_r) ≤ Y for every read r of T, f_r being the map of r, then T is stitched from X and Y.

Route. Each clause by induction on the family. (a) Can(X, r) says {r} ≤ X, so X ≤ X′ gives Can(X′, r) by transitivity, and ex(e, f) ≤ Y ≤ Y′. (b) Pull-backs preserve Can and ≤. (c) Shifts preserve Can and ≤, and depths add. (d) The generator (d + e, exact, f) lies above ex(s, f) for s ≤ d + e. (e) Closure under sums, a test being the sum of its one-read tests. (f) Each read r of T gives the generator of depth depth(r) + 0; then (e).

Status: definitions; (a)–(f) T1. Locator: OAI26lib, EllipticRank/LEX/Stitch.lean (Test.Stitch, Test.Stitch.up, Test.Stitch.pull, Test.Stitch.shift, Test.Stitch.tap, Test.Stitch.sum, Test.Stitch.of_mem, Test.Stitch.left).

*Needs:* PressureLawsAndTaggedPackets §1.6; PressureLawsAndTaggedPacketsPartIV §1.1.

**Checks.**

- *Depths add, and no more.* On Ω = {0, 1} with dry ports, ex(a + b, id) is stitched from ex(a, id) and ex(b, id) by (d), but ex(a + b + 1, id) is not: a generator whose map separates 0 from 1 has depth at most a + b, so at depths beyond a + b a stitched test reads constant maps only.

### 0.3 Laws on tables

This section belongs in SimultaneousFeasibilityOfPrices, Layer 1. Let p be a table for alphabets α and a clock K.

- **(a)** A *reindexing* of a context c to a context d is a pair of bijections a : I_c → I_d and b : Ω_c → Ω_d with `slot_c(i) = slot_d(a(i))` and `sym_(a(i))(b(x)) = sym_i(x)` for all i and x.
- **(b)** *Invariant(p)*: if `reveals(s) + t ≤ reveals(s′) + t′` then `p(c, v, s, t) ≤ p(c, v, s′, t′)`; and `p(c, v, s∘a, t∘b) = p(d, v, s, t)` for every reindexing (a, b) of c to d.
- **(c)** *LocalCore(p, c)*: `p(c, v, 0, 0) = 0` at every mode v; if reveals(s) + t is stitched (0.21) from reveals(u) + a, a test at the mode v, and reveals(r) + b, a cold test, then `p(c, v, s, t) ≤ p(c, v, u, a) + p(c, none, r, b)`; and `p(c, none, k·s, t retimed by k) = k·p(c, none, s, t)` for k ≥ 0 and a cold test t, retiming by k multiplying every depth by k.
- **(d)** *Local(p, c, err)*: LocalCore(p, c), and `p(c, none, s, 0) ≤ Σ_i s_i·rate_p(slot i) + err` whenever |s_i| ≤ 1 for every i.

Status: definitions. Locator: OAI26lib, EllipticRank/Gems/Laws.lean (Ctx.Reindex, Db.Invariant, Db.LocalCore, Db.Local).

*Needs:* §§0.1 and 0.21; PressureLawsAndTaggedPackets §1.6.

**Checks.**

- *The zero law.* The zero table is Invariant and satisfies LocalCore at every context and Local(p, c, err) for every err ≥ 0; the constant table 1 is Invariant but violates `p(c, v, 0, 0) = 0`.

### 0.4 Blocks, bundles and their prices

This section belongs in SimultaneousFeasibilityOfPrices, Layer 1.

- **(a)** *Blocks.* A *block* A is a context A.c with starts A.s and a test A.t (a query without its mode); for a table p and a block at the ports of v, `cost_p(v, A) = p(A.c, v, A.s, A.t)`. Blocks are renamed with their contexts. A ⊔ B has the juxtaposed context, the joined starts and the test `A.t∘pr₁ + B.t∘pr₂`; Π_i A_i over a finite index has the indexed context, the joined starts and the test `Σ_i A_i.t∘pr_i`; noop(c) = (c, 0, 0); nil is the noop of the empty context; copies(A, n) is the product of A over Fin n.
- **(b)** *Bundles.* A *bundle* x of a catalog on a shape α is a slot list x.l of keys with an isomorphism coords from α onto the bundle shape of x.l; vol(α) is the sum of the volumes of the shapes of its keys. Its context x.ctx has the slots key(x.l(j)) and the symbols Label(α), the j-th symbol of u being r ↦ coords(u(r))(j). Operations: the turn by an isomorphism e : α → β (same list, coordinates through e⁻¹); single(k) on shape(k); x ⊔ y on α × β; Π_i x_i on Π_i α_i; nil on the empty shape; the *fusion* fuse(b) on (Π_j K_j) × (Π_j I_j) of bundles b_j on K_j × I_j; and the *stub* stub(a) on α × (empty shape) of a bundle a on α, the signal x going to (x, 0). For f on Label(α), `read(x, d, f) = (x.ctx, 0, ex(d, f))`; for x on K × I, proj(x, s, d) is the block on x.ctx with every start s and the exact read at depth d of the I-component of the label. The *input* of a fork f is the bundle of its arguments on K × I through e.
- **(c)** *Prices from a table p.* For bundles x, y on α: `full_p(x) = ent_p(x.ctx, id)`; `diff_p(x, y) = ent_p((x ⊔ y).ctx, label of x minus label of y)`, the slots occurring twice, separately, even when x = y. For x on K × I, k on K and i on I: `proj_p(x) = cost_p(none, proj(x, 0, 1))`; `rebate_p(B, x) = Σ_v wt(v)·(cost_p(none, proj(x, 0, B)) − cost_p(v, proj(x, 0, B)))`; `minusK_p(x, k) = ent_p((x ⊔ k).ctx, u_x − (u_k, 0))`; and `minusI_p(i, x) = ent_p((i ⊔ x).ctx, u_i − (I-component of u_x))`, where u_x is the label of x.

Status: definitions. Locator: OAI26lib, Block.lean (Block, Db.cost, Block.map, Block.prod, Block.pi, Block.noop, Block.nil), Bundle.lean (Bundle, Bundle.vol, Bundle.ctx, Bundle.turn, Bundle.single, Bundle.prod, Bundle.pi, Bundle.nil, Bundle.read, Bundle.proj, Db.full, Db.diff, Db.proj, Db.rebate, Db.minusK, Db.minusI), Bank.lean (Bundle.fuse, Block.copies), API/Empty.lean (Bundle.stub) and Contract.lean (Catalog.Fork.input).

*Needs:* §§0.1, 0.2 and 0.3; PressureLawsAndTaggedPackets §1.6.

**Checks.**

- *Two occurrences in diff.* The context of diff(x, x) has 2·size(x.l) slots, and its read is the difference of the labels of two separate copies. Reading u − u on one copy gives a constant map, of cost 0 for an Invariant table with the zero law (0.9(d), a later section that only this Check uses), while at a sound wallet `diff(x, y) ≥ wr(y) − we(y)` (0.19(b), likewise used by this Check only); the one-copy variant violates this as soon as the rate of y exceeds its error.

### 0.5 The tower of scales

This section belongs in SimultaneousFeasibilityOfPrices, Layer 1.

- **(a)** A *scale* consists of natural numbers J, l, G, M and reals B, L with `10^6 ≤ J ≤ l`, `l^32 ≤ L`, `L^32 ≤ G`, `G^64 ≤ M ≤ 2^J` and `1 ≤ B ≤ l`. Put disc = 1/l, `slack(v) = 1/M + v/G`, `H = M^(J^4)`, dust = 1/H, `fee(v) = dust + v/G^64`, `T = M^J`, `F = T^J` and `R = F^J`, so that H = R^J.
- **(b)** *Consequences.* `1 ≤ B ≤ l ≤ L ≤ G ≤ G^3 ≤ M`; each of l, L, G, M is at least 10^6; `T ≥ M^(10^6)`, `F ≥ T^(10^6)`, `R ≥ F^(10^6)` and `H ≥ R^(10^6)`; H, M, L and B are positive; dust ≥ 0 and fee(v) ≥ 0 for v ≥ 0.

Route. l ≥ J ≥ 10^6, so L ≥ l^32 ≥ l, G ≥ L^32 ≥ L and M ≥ G^64 ≥ G^3; a base at least 1 raised to an exponent J ≥ 10^6 is at least its 10^6-th power; `H = M^(J^4) = (((M^J)^J)^J)^J = R^J`.

Status: definitions; (b) T1. Locator: OAI26lib, Scale.lean (Scale, Scale.disc, Scale.slack, Scale.H, Scale.dust, Scale.fee) and Spacing.lean (Scale.T, Scale.F, Scale.R, Scale.H_eq, Scale.H_pos, Scale.M_pos, Scale.L_pos, Scale.B_pos).

*Needs:* Mathlib `pow_le_pow_right₀`.

**Checks.**

- *No scale for J = 10^6.* `M ≥ G^64 ≥ L^2048 ≥ l^65536 ≥ J^65536`, and `65536·log₂(10^6) > 10^6`, so M > 2^J: the lower bound on J does not by itself give a scale, while J = l = 2^30 does (the witness of the Conventions).
- *H = R^J.* For M = 2 and J = 2 (outside a scale, as a check of the exponents): T = 4, F = 16, R = 256 and `R^J = 65536 = 2^16 = M^(J^4)`.

### 0.6 Rolls, coupons and palettes

This section belongs in SimultaneousFeasibilityOfPrices, Layer 1.

- **(a)** A *roll* is a finite nonempty type Ω_r with a *fair bit* β : Ω_r → {0, 1}: `2·E_t f(β(t)) = f(0) + f(1)` for every f : {0, 1} → ℝ, E_t being the uniform average over Ω_r.
- **(b)** A *coupon* d for a catalog C and a roll consists of shapes src and fog, a bundle noise of C on fog, for each t ∈ Ω_r a shape dst(t) and test_t ∈ Hom(src × fog, dst(t)), and a real S. Products of coupons are taken coordinatewise, with S summed. The *padding coupon* pad(α) has src = dst = α, the empty fog with the empty noise, test_t the first projection when β(t) = 1 and 0 otherwise, and S = 0. For a renaming ρ of C into a catalog W, a table p on W and a bundle x of W on src, `ask(d, ρ, p, x) = E_t ent_p(x.ctx ⊔ ρ(noise context), u ↦ (r ↦ test_t(u_x(r), u_noise(r))))`.
- **(c)** A *palette* P consists of a grid, a catalog C, a clock K, a scale, a primitive rate(a) and cost(a) for each slot a of C, a roll and a predicate *accept* on coupons, such that: pad(α) is accepted whenever vol(α) ≤ M; wt(v) ≥ 0 at every place and Σ_v wt(v) ≤ l; vol(shape k) ≤ M for every key; `0 ≤ rate(a) ≤ M^4` and `0 ≤ cost(a) ≤ M^4`; for every shape α with vol(α) ≤ M some key k has shape(k) isomorphic to α and rate = cost = 0 at key(k); and an accepted coupon has vol(src) ≤ M, at most M noise keys and |S| ≤ M^5.

Status: definitions. Locator: OAI26lib, Palette.lean (Roll, Coupon, Coupon.pi, Coupon.pad, Coupon.ask, Palette).

*Needs:* §§0.1, 0.4 and 0.5; Mathlib `Finset.expect`.

**Checks.**

- *The fair bit.* The roll {0, 1} with β the identity is fair. The roll {0, 1, 2} with β(0) = 1 and β = 0 elsewhere is not: for f the indicator of 1 the left side is 2/3 and the right side 1. Under a fair bit the padding coupon reads the whole label half the time on average and nothing otherwise.

### 0.7 The inventory contract

This section belongs in SimultaneousFeasibilityOfPrices, Layer 1. Fix a palette P. Here a *table* is a table on C^tok with the clock K, *heights* are real functions on tokens, and `rkey_p(t) = rate_p(key t)`.

- **(a)** A token t is *good* if Fits_M(t) and depth(t) ≤ J, and a fork is good likewise. A *good lot* is a slot list of at most M good tokens; a *menu* is a finite set of at most M good tokens; an *extra* E assigns to each menu a set of tables. A slot list of slots of C^tok *fits* a menu m if it has at most M^5 slots and each of its key slots is a token of m or a seed. Clamp(A, d) says that every start of the block A has absolute value at most d and every read of its test has depth at most d.
- **(b)** *Blanket(p)*: Invariant(p); `|cost_p(v, A)| ≤ d·M^20` for every mode v, block A and d ≥ 0 with Clamp(A, d); and `|rate_p(offer(a)) − rate(a)| ≤ 1/M` for every slot a of C.
- **(c)** *Prices(E, m, p)*, for a menu m: Local(p, c, 1/M) for every context c whose slot list fits m; `rkey_p(t) ≤ vol(t)` and `diff_p(single t, single t) ≤ rkey_p(t) + slack(vol t)` for t ∈ m; and p ∈ convexHull(E(m)).
- **(d)** *Cut(p, f)*, for a fork f whose bundle shape has volume vol(f): `|proj_p(input f) − rkey_p(f.i)| ≤ 1/M`; `|Σ_j rkey_p(a_j) − rkey_p(f.k) − rkey_p(f.i)| ≤ 1/M`; `minusK_p(input f, single f.k) ≤ Σ_j rkey_p(a_j) + slack(vol f)`; and `minusI_p(single f.i, input f) ≤ rkey_p(f.i) + slack(vol f)`.
- **(e)** *Trades.* reset(x, y), for bundles x, y of tokens on one shape whose lists are good lots; split(f, earn), for a good fork f and earn ∈ {no, yes}; cash(d, x), for an accepted coupon d and a bundle x on d.src whose list is a good lot. Their *inputs* are x.l, the arguments of f, and x.l; their *outputs* are y.l, the list (f.k, f.i), and nothing. The *payout* is 1 − disc for a split with earn = yes and 1 otherwise. The *payoff* at p is `−L·(2·diff_p(x, y) − Σ_x rkey_p − Σ_y rkey_p)` for a reset; 0 for a split without earn and rebate_p(B, input f) with earn; and `(L·Σ_x rkey_p − 2L·ask(d, offer, p, x) − S)/(1 + disc)` for cash. The volume vol(t) of a trade is the sum of the volumes of its input tokens. Honest(p, h, t): `payout(t)·Σ_(output) h + payoff_p(t) ≤ Σ_(input) h + slack(vol t)`.
- **(f)** *Cap(h)*: `0 ≤ h(t) ≤ G^3·vol(t)` for every token t, and `h(seed k) ≤ cost(key k)` for every key.
- **(g)** A *joint* is a mode v and a slot list of at most M blocks of C^tok at the ports of v, each with Clamp(·, M) and good key slots, whose product has at most M^5 slots. Adds(p, j): `|cost_p(v, Π blocks) − Σ_(blocks) cost_p(v, ·)| ≤ 1/M`.
- **(h)** *Tickets* are menu(m) for a menu, cut(f) for a good fork, trade(t) for a trade and add(j) for a joint; Holds(E, p, h, ·) is Prices(E, m, p), Cut(p, f), Honest(p, h, t) and Adds(p, j) respectively. The *contract* of (P, E) holds if for every finite set s of at most M tickets there are a table p and heights h, depending on s, with Blanket(p), Cap(h) and Holds(E, p, h, q) for every q ∈ s.

Status: definitions. Locator: OAI26lib, Contract.lean (Block.Clamp, Db.rkey, Palette.Table, Palette.Good, Palette.GoodFork, Palette.GoodLot, Palette.Menu, Palette.Extra, Palette.Menu.fits, Palette.Blanket, Palette.Prices, Palette.Cut, Palette.Trade, Palette.Trade.input, Palette.Trade.output, Palette.Trade.payout, Palette.Trade.payoff, Palette.Trade.vol, Palette.Trade.Honest, Palette.Cap, Palette.Joint, Palette.Ticket, Palette.Joint.Adds, Palette.Holds, Palette.Contract).

*Needs:* §§0.1, 0.2, 0.3, 0.4, 0.5 and 0.6; PressureLawsAndTaggedPackets §1.6; Mathlib `convexHull`.

**Checks.**

- *The empty set of tickets.* For s = ∅ the contract asks for a blanket table and capped heights only; h = 0 is capped, primitive costs being nonnegative, and the zero table is blanket exactly when |rate(a)| ≤ 1/M for every slot a of C.
- *The idle trade.* reset(nil, nil) has payout 1, no inputs or outputs and volume 0, and is honest at (p, h) exactly when `−2L·diff_p(nil, nil) ≤ 1/M`.

### 0.8 Slot lists, bags and sums

This section belongs in SimultaneousFeasibilityOfPrices, Layer 2 (bookkeeping). Σ_l f is the sum of f over the slots of a slot list l.

- **(a)** size(l) and Σ_l are additive over ⊔ and over indexed juxtapositions; Σ over l mapped by f of g is Σ_l (g∘f); size(single w) = 1 and Σ over single(w) of g is g(w); nil gives 0; All splits over ⊔ and indexed juxtapositions likewise. The *bag* of l is the multiset of its slots: it is additive, of cardinality size(l); Σ_l f is the sum of f over the bag; bag(l) = bag(l′) if and only if some bijection of indices preserves the slots; and every multiset is the bag of some slot list. All and size pass to smaller bags.
- **(b)** For f : W → ℝ and a multiset b, dot(f)(b) = Σ_(w∈b) f(w). It is additive in b, with dot(f)(bag l) = Σ_l f; additive and linear in f; equal to card(b)·a for the constant a; monotone in f; nonnegative for f ≥ 0; and monotone in b for f ≥ 0.
- **(c)** Over a finite index type ι: if f_i ≤ r for all i then Σ_i f_i ≤ #ι·r; if |f_i| ≤ r then |Σ_i f_i| ≤ #ι·r; if |f_i − g_i| ≤ r then |Σ f_i − Σ g_i| ≤ #ι·r; if f_i ≤ g_i + r then Σ f_i ≤ Σ g_i + #ι·r. The same holds over a slot list, with size(l) for #ι.
- **(d)** Seeds are good; child(f, b) is good if and only if f is; a good fork has at most M arguments, all good, and a bundle shape of volume at most M; a good lot has total volume at most M^2; the inputs and outputs of trades are good lots (the output of a split has 2 ≤ M slots); `0 ≤ vol(t) ≤ M^2` for every trade t; the *idle trade* is reset(nil, nil); and each block of a joint has at most M^5 slots.

Route. (a)–(c) unfold to finite sums over index types and multisets (Mathlib `Finset.sum_le_card_nsmul`, `Finset.abs_sum_le_sum_abs`). (d) A good token has volume at most M by 0.2(b), so a good lot has total volume at most M·M; a block of a joint has at most as many slots as the product of the joint's blocks.

Status: (a)–(d) T1. Locator: OAI26lib, API/Slots.lean (SlotList.size_prod, SlotList.total_prod, SlotList.bag, SlotList.bag_eq_iff, SlotList.ofBag, SlotList.total_bound), API/Spine.lean, API/Dot.lean (dot, dot_add, dot_const, dot_bag, dot_le, dot_nn, dot_mono), API/Sums.lean (sum_bound, abs_sum_bound, sum_err, sum_add_err, abs_total_bound, total_err) and API/Good.lean (good_seed, good_child, GoodFork.n, GoodFork.vol, GoodLot.vol, Trade.in_good, Trade.out_good, Trade.vol_le, Trade.idle).

*Needs:* §§0.1, 0.2, 0.6 and 0.7; Mathlib `Multiset`, `Finset.sum_le_card_nsmul`, `Finset.abs_sum_le_sum_abs`.

**Checks.**

- *When the volume bound is attained.* If some colour has mass 1, the standard shape on M slots of that colour has volume M, 0.6(c) gives a key whose shape is isomorphic to it, hence of volume M (0.1(a)), and a good lot of M copies of that key's seed has total volume M^2. If every colour has mass 0, every shape has volume 0 and so has every good lot: the bound M^2 is sharp for some palettes, not for all.

### 0.9 Same blocks, piles and reindexings

This section belongs in SimultaneousFeasibilityOfPrices, Layer 2.

- **(a)** Reindexings (0.3(a)) compose, invert, form products and indexed products, are transported by renamings, and preserve bags of slots. There are reindexings c ⊔ d → d ⊔ c, (c ⊔ d) ⊔ e → c ⊔ (d ⊔ e), (Π_i c_i) ⊔ (Π_i d_i) → Π_i (c_i ⊔ d_i), and from the renaming of Π_i c_i to the product of the renamed contexts. For bundles, the context of x ⊔ y is reindexed to x.ctx ⊔ y.ctx, that of Π_i x_i to Π_i x_i.ctx, that of a turn to the original context, and that of fuse(b) to Π_j b_j.ctx.
- **(b)** *Same.* A ~ B means that some reindexing (a, b) of A.c to B.c has `A.s_i = B.s_(a(i))` for every i, with A.t ≤ B.t∘b and B.t∘b ≤ A.t. ~ is an equivalence relation, compatible with ⊔, Π and renamings, and preserves bags and sizes; for an Invariant table p, A ~ B gives cost_p(v, A) = cost_p(v, B). Moreover A ⊔ B ~ B ⊔ A, (A ⊔ B) ⊔ C ~ A ⊔ (B ⊔ C), A ⊔ nil ~ A ~ nil ⊔ A, an empty product is ~ nil, and Π_i A_i ~ A_j ⊔ Π_(i≠j) A_i.
- **(c)** *Piles.* Blocks modulo ~ form a commutative monoid, the *piles*, with 0 the class of nil and the sum induced by ⊔, in which the class of Π_i A_i is the sum of the classes of the A_i. The bag and renamings induce additive maps on piles, and Π_i A_i ~ Π_i B_i when A_i ~ B_i for every i.
- **(d)** *Taps.* For a context c, a depth a and a map f on Ω_c, `c.tap(a, f) = (c, 0, ex(a, f))`. If a reindexing of c to d has symbol bijection b, and f(u) = f(u′) exactly when g(b(u)) = g(b(u′)), then c.tap(a, f) ~ d.tap(a, g) for every depth a. (c ⊔ d).tap(a, f∘pr₁) ~ c.tap(a, f) ⊔ noop(d), and likewise with pr₂; c.tap(a, f) ~ noop(c) for a constant f; the tap of (f∘pr₁, g∘pr₂) on c ⊔ d is ~ c.tap(a, f) ⊔ d.tap(a, g); and the tap of a family on Π_i c_i is ~ the product of the taps.
- **(e)** *Blocks of bundles.* diff(x, y) is also the block that reads the label difference on x ⊔ y at depth 1, and minusK(b, k), minusI(i, b) are the blocks of 0.4(c), each on the slots of its two bundles. diff(x, y) ~ (x.ctx ⊔ y.ctx).tap(1, Δ) with Δ(u, u′) = u − u′; diff(x, y) ~ diff(y, x), so diff_p is symmetric for Invariant p; diff(Π_j a_j, Π_j a′_j) ~ Π_j diff(a_j, a′_j); proj(fuse b, 0, d) ~ Π_j proj(b_j, 0, d); minusK(fuse b, Π_j k_j) ~ Π_j minusK(b_j, k_j); proj(x, 0, d) ~ noop(x.ctx) for x on α × (empty shape); and minusK(stub(a), b) ~ diff(a, b).
- **(f)** *Rewiring.* If bag(a.l) = bag(b.l) for bundles a on α and b on β, there are e ∈ Iso(α, β) and a reindexing of a.ctx to b.ctx acting on labels through e. Hence, for a, b on α and y on β with bag(b.l) = bag(y.l), some bundle x on β with x.l = a.l has diff(x, y) ~ diff(a, b).

Route. Unfold the definitions. The cost is invariant under ~ by both laws of Invariant (reindex, then monotonicity in both directions); the class of Π_i A_i is the sum of the classes by induction on #ι, splitting off one index.

Status: (a)–(f) T1. Locator: OAI26lib, API/Reindex.lean, API/Same.lean (Block.Same, Block.Same.cost, Block.Same.prod_comm, Block.Same.prod_assoc, Block.Same.prod_nil, Block.Same.nil_prod), API/Pile.lean (Pile, Block.pile, Block.Same.pi), API/Functor.lean, API/Tap.lean (Ctx.tap, Block.Same.tap, Block.Same.tap_fst, Block.Same.tap_snd, Block.Same.tap_noop, Block.Same.tap_prod, Block.Same.tap_pi), API/Mix.lean (Bundle.Delta, Bundle.diff_tap, Bundle.diff_comm, Db.Invariant.diff_comm), API/Distribute.lean, API/Fusion.lean (Bundle.diff_pi, Bundle.proj_fuse, Bundle.minusK_fuse), API/Empty.lean (Bundle.proj_empty, Bundle.minusK_stub) and API/Wiring.lean (Bundle.rewire, Bundle.relocate).

*Needs:* §§0.1, 0.3, 0.4 and 0.8; PressureLawsAndTaggedPackets §1.6; PressureLawsAndTaggedPacketsPartIV §1.1; Mathlib `Quotient`.

**Checks.**

- *Same distinguishes depths.* On a context of one slot with alphabet {0, 1}, the blocks (c, 0, ex(1, sym)) and (c, 0, ex(2, sym)) are not ~, since ex(1, sym) does not determine sym at depth 2; each is ~ itself, and (c, 0, ex(1, sym)) ⊔ nil ~ (c, 0, ex(1, sym)).

### 0.10 Tapes, scenes, clamps and data processing

This section belongs in SimultaneousFeasibilityOfPrices, Layer 2.

- **(a)** A *tape* x on a context c, at ports P, is starts x.s with a test x.t at P; its block is (c, x.s, x.t), its *scene* is reveals(x.s) + x.t, and `fare_p(v, x) = cost_p(v, block of x)`. blank(s) has the starts s and no test; step(a) is blank with every start a; 0 = step(0); play(t) has zero starts and the test t; tap(a, f) = play(ex(a, f)). For tapes x on c and y on d, x ⊔ y on c ⊔ d has the scene `scene(x)∘pr₁ + scene(y)∘pr₂`; ⊔ is monotone in the scenes, and stitching passes to ⊔ componentwise.
- **(b)** *Order.* reveals is monotone in the starts; ex(a, id) and reveals(a, …, a) are each ≤ the other; `ex(a, f) ≤ scene(step a) ≤ ex(a, id)`; ex(a, f) ≤ scene(tap(a, f)); scene(0) ≤ scene(tap(a, f)); and Clamp(x, a) gives `scene(step(−a)) ≤ scene(x) ≤ scene(step a)`.
- **(c)** *Stitching (0.21).* step(a) and step(b) stitch to step(e) when e ≤ a + b; x and 0 stitch to x; 0, as a cold tape, and a cold y stitch to y; 0 and tap(a, f) stitch to tap(a, f); tap(a, f) and tap(a, g) stitch to tap(a, (f, g)). *Unmixing:* on c ⊔ d, for a ≥ 0, f on Ω_c × Ω_d and h on Ω_c such that f(u) = f(u′) implies h(u₁) = h(u′₁), and f(u) = f(u′) with u₁ = u′₁ implies u₂ = u′₂, the tapes tap(a, f) and 0_c ⊔ step_d(−a) stitch to tap_c(a, h) ⊔ 0_d.
- **(d)** *Fares.* Under LocalCore(p, c): `fare(v, z) ≤ fare(v, x) + fare(none, y)` whenever x and the cold y stitch to z; fare(v, 0) = 0; and `fare(none, step(a·b)) = a·fare(none, step b)` and `fare(none, tap(a, f)) = a·ent_p(c, f)` for a ≥ 0. Under Invariant(p), fare is monotone in the scene.
- **(e)** *Data processing.* Under LocalCore(p, c ⊔ d), for a mode v, z on Ω_c and f, g on Ω_c × Ω_d such that (f(u), g(u)) = (f(u′), g(u′)) implies z(u₁) = z(u′₁), and g(u) = g(u′) with u₁ = u′₁ implies u₂ = u′₂, and for a ≥ 0: `fare(v, tap_c(a, z) ⊔ 0_d) ≤ fare(v, tap(a, f)) + fare(none, tap(a, g)) + fare(none, 0_c ⊔ step_d(−a))`.
- **(f)** *Clamps.* nil is clamped by every d; clamps pass to ⊔, Π, renamings and larger d; c.tap(a, f), read(x, a, f) and proj(x, s, a) are clamped by d when 0 ≤ d, a ≤ d and |s| ≤ d; and diff(x, y) is clamped by every d ≥ 1.

Route. (b) and (c) from the order on tests and from 0.21(d)–(f): reveals(0) determines every map at depth 0, and for tap(a, f) and tap(a, g) the read of f comes from the depths a + 0 and that of g from 0 + a. Unmixing: the left tape determines h∘pr₁ at depth a, the right one reveals c at depth 0 and d at depth −a, and f with pr₁ at depth 0 determines pr₂; the sum of these generators lies above the target scene. (d) From 0.3(c): the stitching law, the zero law and cold scaling (retiming ex(1, f) by a gives ex(a, f)); monotonicity from the first law of Invariant. (e) Stitch tap(a, f) with the cold tap(a, g) to tap(a, (f, g)), unmix with (f, g) in place of f and z in place of h, and apply (d) twice. (f) Unfold Clamp; the label difference is read at depth 1 with starts 0.

Status: (a)–(f) T1. Locator: OAI26lib, API/Tape.lean (Tape, Tape.scene, Tape.blank, Tape.step, Tape.play, Tape.tap, Tape.fare, Invariant.fare_mono, LocalCore.merge, LocalCore.fare_zero, LocalCore.fare_step, LocalCore.fare_tap), API/Scene.lean (reveals_mono, step_le, prod_stitch, step_stitch, stitch_zero, zero_stitch, tap_stitch, clamp_lower, clamp_upper), API/DPI.lean (tap_pair, unmix, LocalCore.dpi), API/Clamp.lean and Price/Marginal.lean (Clamp.mono, Clamp.map).

*Needs:* §§0.21, 0.3, 0.4, 0.7 and 0.9; PressureLawsAndTaggedPackets §1.6; PressureLawsAndTaggedPacketsPartIV §1.1.

**Checks.**

- *Unmixing needs its second condition.* With c and d one-slot contexts of alphabet {0, 1}, a > 0, f(u) = u₁ and h the identity of Ω_c, the first condition holds and the second fails, and tap(a, f) with 0_c ⊔ step_d(−a) does not stitch to tap_c(a, h) ⊔ 0_d: a stitched generator that separates two points with the same u₁ has depth at most 0 + (−a) < 0, so no stitched test determines u₂ at depth 0, which the target scene reads.

### 0.11 Stamps, ports, wallets, availability and moves

This section belongs in SimultaneousFeasibilityOfPrices, Layer 3 (wallets and wallet banks). Fix a palette P.

- **(a)** A *stamp* is an identifier in ℕ, an optional *source* key of C, a *hero* flag, a real *rate* and a real *error* err ≥ 0. A *port* is a shape with a stamp. The *wallet catalog* W has the ports as keys and the auxiliaries of C. The stamp of a key k is (0, source k, not hero, rate(key k), dust), and its *supplier* port is (shape k, that stamp); the *native* ports are the suppliers; *supply* is the renaming C → W sending key k to its supplier. On the slots of W: wrate is the rate of the stamp (rate(aux a) on an auxiliary), werr its error (dust on an auxiliary), and toll the cost of its source key (0 without a source, cost(aux a) on an auxiliary); bill(l) = Σ_l toll; for a bundle x of W, wr(x) and we(x) are the sums of wrate and of werr over its slots; one(s, α) is the bundle with the single port (α, s). A *mask* μ assigns a stamp to every token, the stamp of k to seed(k); port_μ(t) = (shape t, μ(t)); μ renames C^tok into W, and portfolio_μ(x) carries the keys of a bundle x of tokens to their ports.
- **(b)** A *wallet* w consists of shelf counts shelf(k) ∈ ℕ for the ports, reals ink and spent, a table q on W with the clock K, and a real wire(b, i) for every bundle b of W on K × I and i on I. A *bill* is a slot list of accepted coupons with a target bundle of W on the source of their product; `fee(bill) = Σ fee(vol src)` over its coupons. needs(l, k) is the number of slots of l equal to key k; Has(w, l) (*l is available*) means needs(l, k) ≤ shelf(k) for every non-native port k. A *cold block* is a block of W at the dry ports, and `cold_w(A) = cost_q(none, A)`.
- **(c)** Move(w, l, w′): `shelf(k) ≤ shelf′(k) + needs(l, k)` for every port k; `ink′ ≤ ink + size(l)`; `spent′ ≤ spent + bill(l)`; `cold_w′(A) ≤ cold_w(A)` for every cold A with Has(w, l ⊔ slots A); and `wire′(b, i) ≤ wire(b, i)` whenever Has(w, l ⊔ slots b ⊔ slots i). Mint(w, w′, t, hero, n): the port t has no source and the given hero flag, shelf_w(t) = 0 and shelf_w′(t) ≥ n. A *warm-up* ws is a block at each place; back(ws, none) = nil and back(ws, v) = ws(v); `quotes(w, ws, μ, v, A) = cost_q(v, back(ws, v) ⊔ μ(A)) − cost_q(v, back(ws, v))` for a block A of C^tok at the ports of v.
- **(d)** *Availability.* needs is additive over ⊔ and Π, equals the multiplicity of key k in the bag, and is at most the size. Has passes to smaller bags, to both factors of l ⊔ l′ and to l′ ⊔ l. Has(l) and Has(l′), when no non-native port is needed by both, give Has(l ⊔ l′). Lists all of whose key slots are native ports, supplied lists among them, are always available and may be adjoined to an available list. Has(l) gives Has(single(l(i))). Move(w, l, w′) and Has(w, l ⊔ l′) give Has(w′, l′). Native ports are not heroes; a port without source is not native; port_μ(seed k) is the supplier of k.

Route. Count occurrences: needs(l ⊔ l′, k) = needs(l, k) + needs(l′, k) by 0.8(a); a native port is a supplier, which has a source and is not a hero; after a move, shelf′(k) ≥ shelf(k) − needs(l, k) ≥ needs(l′, k).

Status: definitions; (d) T1. Locator: OAI26lib, Wallet.lean (Palette.Stamp, Palette.Port, Palette.W, Palette.supplier, Palette.supply, Palette.Port.Native, Palette.wrate, Palette.werr, Palette.toll, Palette.Lot.bill, Palette.wr, Palette.we, Palette.Stamp.one, Palette.Mask, Palette.Mask.play, Palette.Mask.portfolio, Palette.Wallet, Palette.Bill, Palette.Bill.fee, Palette.Wallet.needs, Palette.Wallet.Has, Palette.Wallet.cold, Palette.Wallet.Move, Palette.Wallet.Mint, Palette.Wallet.back, Palette.Wallet.quotes) and API/WalletSlots.lean (needs_prod, needs_pi, needs_count, needs_le_size, Has.sub, Has.of_bag, Has.left, Has.right, Has.swap, Has.combine, has_native, Has.fresh, Has.slot, Move.survive, Port.Native.hero, Port.not_native_of_source, Mask.port_seed).

*Needs:* §§0.2, 0.4, 0.5, 0.6, 0.7 and 0.8.

**Checks.**

- *A shared port.* With shelf(k) = 1 for a non-native port k and l = l′ = single(key k), Has(l) and Has(l′) hold but `needs(l ⊔ l′, k) = 2 > 1`: availability is not closed under ⊔ when a port is needed by both.
- *Native ports are free.* For a supplier port k, the list of n copies of key k is available in every wallet, also when shelf(k) = 0.

### 0.12 Production, execution, the wallet laws and wallet banks

This section belongs in SimultaneousFeasibilityOfPrices, Layer 3. Let w, w′, alt be wallets, x, a, b bundles of W on K × I, k a bundle on K, i a bundle on I, and img ∈ {kernel, image}.

- **(a)** blueprint(x, image) = proj(x, −1, 0) and blueprint(x, kernel) = proj(x, 0, 1), cold blocks. `loss(w, A, n) = max(0, cold(copies(A, n − 2)) + 2·cold(A) − cold(copies(A, n)))`, used for n ≥ 2 (n − 2 is the subtraction of natural numbers); `fines(w, x, img, n) = G·(loss(w, blueprint(x, img), n) + we(x) + dust)`.
- **(b)** Production(w, x, img, n, w′, s): Move(w, slots of copies(blueprint(x, img), n), w′); Mint(w, w′, (I or K, s), not hero, n), the port of shape I for the image and K for the kernel; `s.rate = proj_q(x)` for the image and `wr(x) − proj_q(x)` for the kernel, at the prices of w; `s.err ≤ fines(w, x, img, n)`; for the kernel, `minusK_q′(x, one(s, K)) ≤ wr(x) + fines + G·fee(vol(K × I))`; for the image, `minusI_q′(one(s, I), x)` and `wire′(x, one(s, I))` are at most `s.rate + fines + G·fee(vol(K × I))`.
- **(c)** Execution(w, a, b, k, i, w′, alt, s), with vol = vol(K × I): Move(w, slots a, w′); Mint(w, w′, (K × I, s), hero, 1); s.rate = wr(a); `s.err ≤ we(a) + G·fee(vol)`; `spent′ ≤ spent + bill(a) − rebate_q(B, a) + G·fee(vol)`; Move(w, slots of a ⊔ (k ⊔ i), alt); and `diff_q′(one(s, K × I), k ⊔ i) ≤ diff_q(a, b) + (minusK_q(b, k) − wr(b)) + wire(b, i) − proj_q_alt(b) + G·(we(a) + we(b) + we(k) + we(i) + fee(vol))`.
- **(d)** Sound(E, w), the twelve laws:
  - *spent*: spent ≥ 0; *ink*: ink ≥ 0; *invariant*: Invariant(q); *core*: LocalCore(q, c) for every available context c;
  - *noop*: `cost_q(v, A ⊔ noop(c)) = cost_q(v, A)` when A ⊔ noop(c) is available;
  - *rate*: `cold(single σ with start t and no test) ≤ t·wrate(σ) + werr(σ)` for an available slot σ and |t| ≤ 1;
  - *cap*: rkey_q(t) ≤ vol(t) for an available port t;
  - *diag*: for a non-hero port t with vol(t) ≤ M and three copies of key t available, `diff_q(one t, one t) ≤ r + G·(ε + fee(vol t))`, r and ε being the rate and error of the stamp of t;
  - *wire_nil*: wire(b, nil) ≤ 0 for an available b on K × (empty shape); *wire_pi*: `wire(fuse b, Π_j i_j) ≤ Σ_j wire(b_j, i_j)` when fuse(b) ⊔ Π_j i_j is available;
  - *cash*: for every bill with at most H coupons, if ink ≤ H and the target is available and has no native port, then `L·full_q(target) − 2L·ask(product coupon, supply, q, target) − S(product) − fee(bill) ≤ spent`;
  - *honors*: for a menu m, a mask μ, a warm-up ws and a table p on C^tok: if ink ≤ H, every block of ws has at most H slots, back(ws, v) ⊔ μ(l) is available for every mode v and every slot list l fitting m, and `cost_p(v, A) = quotes(w, ws, μ, v, A)` for every mode v and every block A whose slots fit m, then p ∈ E(m).
- **(e)** A *wallet bank* for (P, E) is a predicate good on wallets with:
  - *start*: some good wallet has ink = spent = 0;
  - *sound*: Sound(E, w) for every good w;
  - *peel*: for good w and cold blocks A, B with A ⊔ B available, some good w′ has Move(w, slots A, w′) and `cold_w(A) + cold_w′(B) ≤ cold_w(A ⊔ B)`;
  - *produce*: for good w, x on K × I, img and n ≥ 2 with vol(K × I) ≤ M, no hero port in x and copies(blueprint(x, img), n + 2) available, some good w′ and stamp s have Production(w, x, img, n, w′, s);
  - *execute*: for good w and a, b, k, i with vol(K × I) ≤ H/4 and (a ⊔ (k ⊔ i)) ⊔ b available, some good wallets w′, alt and a stamp s have Execution(w, a, b, k, i, w′, alt, s).

Status: definitions. Locator: OAI26lib, Bank.lean (Palette.Wallet.blueprint, Palette.Wallet.loss, Palette.Wallet.fines, Palette.Wallet.Production, Palette.Wallet.Execution, Palette.Wallet.Sound, Palette.Bank).

*Needs:* §§0.4, 0.5, 0.6, 0.7 and 0.11.

**Checks.**

- *loss vanishes on additive tables.* If cold(copies(A, n)) = n·cold(A) for every n, then `loss(w, A, n) = max(0, (n − 2)·cold(A) + 2·cold(A) − n·cold(A)) = 0` for every n ≥ 2: loss measures the failure of additivity on the last two copies.
- *The kernel rate is the complement.* For the kernel, s.rate + proj_q(x) = wr(x): the rates minted for the kernel and for the image at the same w add up to the rate of x, the counterpart of the second clause of Cut.

### 0.14 Cabinets, books and the reduction to books

This section belongs in SimultaneousFeasibilityOfPrices, Layer 4 (books and threats). Fix a palette P and an extra E.

- **(a)** A *cabinet* is a finite set of at most T^3 good tokens, closed downward: if child(f, b) lies in it, so do both children of f and all arguments of f. A *book* consists of a cabinet, a finite set of at most M joints whose blocks have all their key slots in the cabinet, and a nonempty finite set of at most M^2 trades whose inputs and outputs lie in the cabinet. The cabinet *knows* a fork f if f.k lies in it; then both children and the arguments of f lie in it, and f is good. A token is *visible* if it lies in the cabinet or is a seed; a visible token is good, and a visible child has a known fork. A slot list *fits* the cabinet if all its key slots are visible. The fork of a split of a book is known.
- **(b)** Quoted(E, p), for a book: Blanket(p); Prices(E, m, p) for every menu m whose tokens lie in the cabinet; Cut(p, f) for every known fork f; and Adds(p, j) for every joint j of the book. The book is *solved* (Solved(E)) if some table p and heights h have Quoted(E, p), Cap(h) and Honest(p, h, t) for every trade t of the book.
- **(c)** Every good token of depth at most d lies in a downward closed set of at most (M^2)^d good tokens; every set of at most T good tokens lies in a cabinet.
- **(d)** *Reduction to books.* If every book is solved, the contract of (P, E) holds.

Route. (a) A child in the cabinet brings its fork's children and arguments; a child is good exactly when its fork is (0.8(d)); a seed is no child (0.2(a)). (c) Induction on tokens: for child(f, b) of depth at most d + 1, the union of the sets of the n ≤ M arguments with both children of f has at most `n·(M^2)^d + 2 ≤ (M^2)^(d+1)` elements and is closed downward, a child equal to child(f, b) having fork f; for at most T good tokens of depth at most J, at most `T·(M^2)^J = T^3` tokens. (d) For each ticket choose at most M^5 good tokens whose presence licenses it (the tokens of a menu, f.k for a cut, the input and output tokens of a trade, the token keys of the blocks of a joint); for at most M tickets the union has at most `M^6 ≤ T` tokens; take a cabinet containing it (c), the joints of the tickets, and their trades with the idle trade (at most M + 1 ≤ M^2, a nonempty set); a solution of this book gives Blanket, Cap and every ticket.

Status: definitions; (c), (d) T1. Locator: OAI26lib, Book.lean (Palette.Cabinet, Palette.Book, Palette.Cabinet.Knows, Palette.Cabinet.Visible, Palette.Cabinet.Fits, Palette.Book.split, Palette.Book.Quoted, Palette.Book.Solved), Filing.lean (Filing.Closed, Filing.one, Filing.cabinet) and BookReduction.lean (Filing.Licensed, Palette.of_books).

*Needs:* §§0.2, 0.5, 0.7 and 0.8; Mathlib `Finset.card_biUnion_le`.

**Checks.**

- *The book of the empty set of tickets* has an empty cabinet, no joint and the idle trade alone; a solution of it is a quoted table, capped heights and `−2L·diff_p(nil, nil) ≤ 1/M`.

### 0.15 Probes and atoms

This section belongs in SimultaneousFeasibilityOfPrices, Layer 4. Fix a cabinet.

- **(a)** Small(l) means size(l) ≤ M^5 and l fits the cabinet; a *probe* is a block whose slots are small and which has Clamp(·, M). Small passes to smaller bags; a slot list fitting a menu whose tokens lie in the cabinet is small; a single visible slot is small; the input of a known fork is small; offered slots are visible; nil and indexed juxtapositions of fitting lists fit; each block of a joint of a book is a probe, and the product of its blocks is small.
- **(b)** The *atom* of a trade at a mode: diff(x, y) for reset(x, y), proj(input f, 0, B) for a split of f, and nil for cash. The *part* (i, v) of a joint is its i-th block if v is its mode and nil otherwise. atoms(v) of a book consists of the atoms of its trades and the parts of its joints at v. Then #atoms(v) ≤ M^3; the trade atoms and the blocks of the joints (at their mode) are atoms; every atom is a probe; and for atoms A_i, i ∈ ι, Π_i A_i fits and has at most #ι·M^5 slots.

Route. `#trades + #joints·M ≤ M^2 + M·M ≤ M^3`. The atom of a reset has at most 2M ≤ M^5 slots and is clamped by 1 ≤ M (0.10(f)); that of a split has at most M slots, start 0 and depth B ≤ l ≤ M.

Status: definitions; (a), (b) T1. Locator: OAI26lib, Probe.lean (Palette.Small, Palette.Probe, Small.sub, small_of_menu, small_single, Knows.small, visible_offer, fits_nil, fits_pi, Book.probe, Book.small) and Atom.lean (Trade.atom, Joint.part, atoms, atoms_card, trade_atom, joint_atom, trade_probe, pi_fits, pi_size).

*Needs:* §§0.7, 0.8, 0.9, 0.10 and 0.14.

**Checks.**

- *The atom of cash is empty, the parts of joints count.* A book with no joint whose only trade is cash(d, x) has atoms(v) = {nil} at every mode, and the product of its atoms is ~ nil. With one joint of mode v whose single block A is not nil, atoms(v) = {nil, A} and the product of the atoms is ~ A.

### 0.17 Excess, blending and the threat of an unsolved book

This section belongs in SimultaneousFeasibilityOfPrices, Layer 4. Fix a book.

- **(a)** *Excess.* For a trade t, `debt(t, h) = Σ_(input) h − payout(t)·Σ_(output) h` and `excess(p, h, t) = payoff_p(t) − debt(t, h) − slack(vol t)`; Honest(p, h, t) holds exactly when excess(p, h, t) ≤ 0, and payout(t) ≥ 0. Under Blanket(p): |ent_p(c, f)|, |rkey_p(t)|, |diff_p(x, y)| and |ask(d, offer, p, x)| are at most M^20; |Σ_l rkey_p| ≤ M^21 for a good lot l; |rebate_p(B, x)| ≤ M^24 and |payoff_p(t)| ≤ M^24. Under Cap(h): Σ_l h ≤ M^4 for a good lot l. Under both: excess(p, h, t) ≥ −M^30. For f on the places with |f(v)| ≤ r and r ≥ 0: |Σ_v wt(v)·f(v)| ≤ l·r.
- **(b)** *Blending.* For a, b ≥ 0 with a + b = 1, the conditions Blanket, Local, Prices, Cut, Adds, Cap and Quoted pass from (p, h) and (q, k) to (a·p + b·q, a·h + b·k), and `excess(a·p + b·q, a·h + b·k, t) = a·excess(p, h, t) + b·excess(q, k, t)`. Averages over finite index types: |E f| ≤ r when |f| ≤ r and the index type is nonempty; the average over a product is the iterated average; resampling one coordinate of a family leaves the average unchanged; `n·E_(i<n)(f(i + 1) − f(i)) = f(n) − f(0)`; and an average, over a nonempty index type, of points of a convex set lies in the set.
- **(c)** *Baskets and plays.* The trades of the book are *slow jobs* (resets and splits without earn), *fast jobs* (splits with earn) or *sales* (cash). A *basket* is a slot list of trades of each kind; every multiset of trades of the book is the multiset of trades of some basket. Its count is the number of its trades, total(f) the sum of f over them, and `bulk = total(vol) + count/M`. A *play* is a basket with T ≤ count ≤ 2T. For a play: its pools have at most 2T trades; total(vol) ≤ bulk; T/M ≤ bulk, so 1 ≤ bulk; bulk ≤ T^2; total(f) ≤ count·r when f ≤ r. debts(h) = total(debt(·, h)) and earnings(p) = total(payoff_p). The play is a *threat* if `debts(h) + bulk/G^2 ≤ earnings(p)` for every p with Quoted(E, p) and every h with Cap(h).
- **(d)** *The threat of an unsolved book.* If the book is not Solved(E), then: (i) some weights w_t ≥ 0 on its trades with Σ_t w_t = 1 have `Σ_t w_t·excess(p, h, t) ≥ 0` for every p with Quoted(E, p) and every h with Cap(h); (ii) some multiset b of its trades with T ≤ #b ≤ 2T has `Σ_(t∈b) excess(p, h, t) ≥ −M^32` for all such p and h; (iii) some play is a threat.

Route. (a) Blanket's bound with d = 1 for the taps at depth 1 (ent, rkey, diff, ask) and with d = M for the reads of the rebate at depth B ≤ M; a good lot has at most M slots; each difference of the rebate is at most 2M^21 and Σ_v wt(v) ≤ l ≤ M; reset payoffs are at most `L·(2M^20 + 2M^21) ≤ M^24` and cash payoffs at most `L·M^21 + 2L·M^20 + M^5 ≤ M^24`; a capped h has h(t) ≤ G^3·M ≤ M^2 on a good token; so `excess ≥ −M^24 − M^3 − 1/M − M^2/G ≥ −M^30`. (b) Each law is an equality, an inequality between values at fixed arguments, a bound on the absolute value of an affine expression, or membership in a convex hull, and is kept by convex combinations; payoffs are affine in p, debts linear in h, slack constant (Mathlib `Finset.abs_expect_le`, `Finset.expect_product`, `Finset.sum_range_sub`, `Convex.sum_mem`). (c) Partition by induction on the multiset; `T/M = M^(J−1) ≥ 1`; `bulk ≤ 2T·M^2 + 2T ≤ T^2`. (d)(i) By (b) the excess vectors (excess(p, h, t))_t over quoted p and capped h form a convex subset of ℝ^(trades), with no point all of whose coordinates are negative, since such a point would solve the book; the set of trades is nonempty; apply ConvexAnalysisAndDuality §1.5. (ii) Put m_t = ⌈T·w_t⌉ (Mathlib `Nat.ceil`) and let b have m_t copies of t: `T ≤ Σ_t m_t ≤ T + M^2 ≤ 2T`, and `T·w_t·excess_t ≤ m_t·excess_t + M^30` since `0 ≤ m_t − T·w_t < 1` (Mathlib `Nat.ceil_lt_add_one`) and excess_t ≥ −M^30; summing, `0 ≤ Σ_(t∈b) excess_t + M^32`. (iii) For a basket with multiset b, `Σ_(t∈b) excess = earnings − debts − (count/M + total(vol)/G)`, so `earnings − debts ≥ count/M + total(vol)/G − M^32 ≥ bulk/G^2`, as `(count/M)·(1 − 1/G^2) ≥ T/(2M) = M^(J−1)/2 ≥ M^32`.

Status: definitions; (a)–(d) T1. Locator: OAI26lib, Game/Excess.lean (Palette.weighted_bound, Blanket.ent, Blanket.rkey, Blanket.rate, Blanket.diff, Blanket.ask, Blanket.rebate, Blanket.payoff, Cap.bound, Trade.excess, Trade.honest, Trade.payout_nn, Trade.excess_low, Trade.excess_blend), Quote/Mix.lean (Blend), Quote/Convex.lean (Blanket.blend, local_blend, Prices.blend, Cut.blend, Joint.Adds.blend, Cap.blend, Book.Quoted.blend, Trade.payoff_blend), Quote/Expect.lean (abs_expect_bound, expect_prod, expect_update, expect_delta, expect_mem), Game/Basket.lean (Book.Job, Book.Sale, Book.Basket, Basket.partition, Basket.count, Basket.total, Basket.bulk), Game/Play.lean (Trade.debt, Book.Play, Play.bulk_low, Play.bulk_one, Play.bulk_high, Play.debts, Play.earnings, Play.Threat), Game/Sep.lean (Palette.frequencies) and Game/Draft.lean (Book.dual, Book.round_dual, Book.excess_eq, Book.threat).

*Needs:* §§0.5, 0.7, 0.8, 0.14 and 0.15; ConvexAnalysisAndDuality §1.5; Mathlib `Finset.expect`, `Finset.abs_expect_le`, `Finset.expect_product`, `Finset.sum_range_sub`, `convexHull`, `Convex.sum_mem`, `Nat.ceil`, `Nat.ceil_lt_add_one`.

**Checks.**

- *Rounding.* Two trades with weights (1/3, 2/3) and T = 3 give multiplicities (1, 2), of total 3 ∈ [T, 2T]; weights (1/2, 1/2) give (2, 2), of total 4 ≤ T + 2.
- *Excess is affine.* A trade with excess −1 at (p, h) and 3 at (q, k) has excess 1 at ((p + q)/2, (h + k)/2), the average: the excess vectors form a convex set, which is what (d)(i) separates.
- *The margin needs count ≥ T.* A basket of count M^32, fewer than T, has `(count/M)·(1 − 1/G^2) < M^31`, below the rounding loss M^32 of (d)(ii).

### 0.18 Subadditivity, starts, rates and marginal bounds

This section belongs in SimultaneousFeasibilityOfPrices, Layer 5 (price lemmas at a sound wallet). In this section and the next two, fix a palette P, an extra E and a wallet w with Sound(E, w); prices are those of its table q. Every bound assumes the blocks, contexts and bundles named in it to be jointly available (Has(w, l) for the juxtaposition l of their slot lists), except that the equality of costs under ~ in (a), the comparison principle of (b), clause (f), the symmetry of delta in 0.20(b) and 0.20(d) need no availability, and the last bound of 0.20(c) needs only that of a.

- **(a)** cost(v, nil) = 0; blocks A ~ B have equal cost; `fare(v, x ⊔ 0) = fare(v, x) = fare(v, 0 ⊔ x)`.
- **(b)** *Cold subadditivity:* `cold(A ⊔ B) ≤ cold(A) + cold(B)` and `cold(Π_i A_i) ≤ Σ_i cold(A_i)`. *Comparison:* for blocks A_i and a function f on blocks with f(A) = f(B) whenever A ~ B, if `f(X ⊔ A_i) ≤ f(X) + g_i` for every X whose bag together with that of A_i lies in the bag of Π_i A_i, then `f(Π_i A_i) ≤ f(nil) + Σ_i g_i`; likewise with ≥.
- **(c)** *Starts:* `fare(none, blank(s)) ≤ Σ_i (s_i·wrate_i + werr_i)` when |s_i| ≤ 1 for all i; `fare(none, step a) ≤ a·Σ wrate + |a|·Σ werr`; and `|fare(none, step a) − a·Σ wrate| ≤ |a|·Σ werr`, for every real a.
- **(d)** *Taps:* `0 ≤ fare(v, tap(a, f)) ≤ fare(none, tap(a, f))` for every real a, and `fare(none, tap(a, f)) ≤ a·(Σ wrate + Σ werr)` for a ≥ 0; `0 ≤ ent(c, f) ≤ Σ wrate + Σ werr`; `|ent(c, id) − Σ wrate| ≤ Σ werr`; `|full(x) − wr(x)| ≤ we(x)`; `|rate_q(σ) − wrate(σ)| ≤ werr(σ)` and rate_q(σ) ≥ 0; cost(v, c.tap(a, f)) = 0 for a constant f.
- **(e)** *Marginal bounds:* for blocks A, B at a mode v, a ≥ 0 and Clamp(B, a): `|cost(v, A ⊔ B) − cost(v, A)| ≤ a·(Σ_B wrate + Σ_B werr)`; hence `|cost(v, B)| ≤ a·(Σ_B wrate + Σ_B werr)`.
- **(f)** werr, toll, bill and we are nonnegative; toll ≤ M^4 and bill(l) ≤ size(l)·M^4; wr and we are additive over ⊔ and Π, unchanged by turns, 0 on nil, and equal to the rate and the error of the stamp on one(s, α).

Route. (a) The zero law of LocalCore on the empty context; 0.9(b); the noop law. (b) LocalCore on A.c ⊔ B.c: the scene of A with 0 and the cold 0 with the scene of B stitch to the scene of A ⊔ B (0.10(c)); drop the zeros by (a); for products, induction over subsets with piles (0.9(c)), which is also the comparison principle. (c) A blank tape is ~ the product of its one-slot tapes; then (b) and the rate law; for step(a) write a = |a|·d with |d| ≤ 1 and use cold scaling (0.10(d)); the lower bound because step(a) and step(−a) stitch to step(0), of fare 0. (d) Monotonicity from scene(0) ≤ scene(tap); the zero tape at v and the cold tap stitch to the tap; scene(tap(a, f)) ≤ scene(step a); `ent(c, id) ≥ fare(none, step 1) ≥ Σ wrate − Σ werr` by (c). (e) Upper bound: step(0) and the cold step(a) stitch to step(a), above scene(B); lower bound: scene(step(−a)) ≤ scene(B), and step(−a), step(a) stitch to step(0); in both, stitch with the scene of A and drop the zeros. (f) Stamps have err ≥ 0, dust ≥ 0, and the primitive costs lie in [0, M^4] (0.6(c)); sums over slot lists (0.8).

Status: (a)–(f) T1. Locator: OAI26lib, Price/Bounds.lean (zero_right, zero_left, cost_nil, cold_nil, cold_same, cold_sub, sum_compare, sum_lower, cold_pi), Price/Blank.lean (blank_bound, step_unit, step_upper, step_range, tap_nn, tap_cool, tap_upper, ent_nn, ent_upper, ent_full, full_range, rate_range, rate_nn), Price/Marginal.lean (marginal, bound) and Price/Rate.lean (werr_nn, toll_nn, toll_le, Lot.bill_nn, Lot.bill_le, we_nn, wr_turn, wr_one, wr_prod, wr_pi, wr_nil, we_turn, we_one, we_prod, we_pi, we_nil).

*Needs:* §§0.6, 0.7, 0.8, 0.9, 0.10, 0.11 and 0.12.

**Checks.**

- *One slot, and the sign of a.* For a single available slot σ with wrate r and werr ε, (c) gives `a·r − |a|·ε ≤ fare(none, step a) ≤ a·r + |a|·ε` for every real a; at a = 0 both ends are 0, and at a = −1 the upper bound is −r + ε, not −r − ε: the error enters with |a|.

### 0.19 Substitution

This section belongs in SimultaneousFeasibilityOfPrices, Layer 5. The standing data and the availability convention are those of 0.18.

- **(a)** *Exchange.* For a context c, a bundle y, a mode v, z on Ω_c and f, g on Ω_c × Label(y) such that (f, g) determines z(u₁) and (g(u), u₁) determines u₂, and for a ≥ 0: `cost(v, c.tap(a, z)) ≤ cost(v, (c ⊔ y.ctx).tap(a, f)) + a·(ent(c ⊔ y.ctx, g) − wr(y) + we(y))`.
- **(b)** *Contamination.* For bundles x, y on α, f on Label(α) such that f(y₁) = f(y₂) and x₁ − y₁ = x₂ − y₂ imply f(x₁) = f(x₂), and a ≥ 0: `cost(v, read(x, a, f)) ≤ cost(v, read(y, a, f)) + a·(diff(x, y) − wr(y) + we(y))`. Hence `wr(y) − we(y) ≤ diff(x, y)`, and for x, y on K × I, `cost(v, proj(x, 0, a)) ≤ cost(v, proj(y, 0, a)) + a·(diff(x, y) − wr(y) + we(y))`.
- **(c)** *Fog.* For bundles x, y on α, a context d and f on Label(α) × Ω_d such that f(a′, u₂) = f(b′, v₂) and u₁ − a′ = v₁ − b′ imply f(u) = f(v): `ent(x.ctx ⊔ d, f) ≤ ent(y.ctx ⊔ d, f) + diff(x, y) − wr(y) + we(y)`.
- **(d)** *Asks.* For a coupon d and bundles x, y on d.src: `ask(d, supply, q, x) ≤ ask(d, supply, q, y) + diff(x, y) − wr(y) + we(y)`; and `ask(Π_i d_i, supply, q, Π_i x_i) ≤ Σ_i ask(d_i, supply, q, x_i)`.

Route. (a) Data processing (0.10(e)) on c ⊔ y.ctx; drop the zeros (0.18(a)); `fare(none, tap(a, g)) = a·ent(g)` (0.10(d)); `fare(none, step(−a)) ≤ −a·wr(y) + a·we(y)` on y.ctx (0.18(c)). (b) (a) with c = x.ctx, the read of f at the second factor and g = Δ: that read is ~ read(y, a, f) ⊔ noop, and the ent of Δ is diff (0.9(d)–(e)); for f constant both costs vanish (0.18(d)), and a = 1 gives the lower bound on diff; for proj take f the I-component, which is additive. (c) (a) with c = x.ctx ⊔ d, z = f, a = 1, and g = Δ(u_x, u_y); reindexings (0.9) identify the costs. (d) For each t of the roll, (c) with d the supplied noise context (native, so available) and f = test_t, whose additivity gives the condition; then average. For products, the read of Π_i d_i is ~ the product of the reads; 0.18(b); average.

Status: (a)–(d) T1. Locator: OAI26lib, Price/Exchange.lean (Sound.tap_const, Sound.ent_diff, Sound.exchange, Sound.contaminate, Sound.diff_lower), Price/Fog.lean (Sound.fog, Coupon.ask_eq, Sound.ask), Price/BatchAsk.lean (Coupon.saw_pi, Sound.ask_pi) and Price/Discrepancy.lean (Sound.proj_exchange).

*Needs:* §§0.9, 0.10, 0.12 and 0.18.

**Checks.**

- *diff of one port against itself.* For y = one(s, α) with stamp rate r and error ε, (b) gives diff(x, y) ≥ r − ε; for a non-hero port t with vol(t) ≤ M and three copies available, the diag law (0.12(d)) then pins diff(one t, one t) between r − ε and r + G·(ε + fee(vol t)).

### 0.20 Discrepancy and risk

This section belongs in SimultaneousFeasibilityOfPrices, Layer 5. The standing data and the availability convention are those of 0.18.

- **(a)** For bundles x, y on α, `delta(x, y) = 2·diff(x, y) − wr(x) − wr(y) + 10·(we(x) + we(y))`. For b on K × I, k on K and i on I, `risk(b, k, i) = 2·minusK(b, k) + 2·wire(b, i) − wr(b) − wr(k) − wr(i)`.
- **(b)** delta(x, y) ≥ 0; `diff(x, y) − wr(y) + we(y) ≤ delta(x, y)`; delta(x, y) = delta(y, x). *Rebates:* rebate_q(a, x) ≥ 0 for every real a; `rebate_q(B, y) ≤ rebate_q(B, x) + l^2·delta(x, y)`.
- **(c)** `delta(Π_j a_j, Π_j b_j) ≤ Σ_j delta(a_j, b_j)`; `risk(fuse b, Π_j k_j, Π_j i_j) ≤ Σ_j risk(b_j, k_j, i_j)`; proj_q(a) = 0 for a on α × (empty shape); `risk(stub a, b, nil) ≤ delta(a, b)`.
- **(d)** *Execution.* For any wallets w, w′, alt (no soundness is needed) and a stamp s, Execution(w, a, b, k, i, w′, alt, s) gives `delta_w′(one(s, K × I), k ⊔ i) ≤ delta_w(a, b) + (risk_w(b, k, i) − 2·proj_alt(b)) + G^2·(we(a) + we(b) + we(k ⊔ i) + fee(vol(K × I)))`.

Route. (b) diff(x, y) ≥ wr(y) − we(y) and diff(x, y) = diff(y, x) ≥ wr(x) − we(x) (0.19(b), 0.9(e)) give delta(x, y) ≥ 9·(we(x) + we(y)) ≥ 0 and the second bound. Rebates: the cost at a place is at most the cold cost for taps (0.18(d)) and wt ≥ 0; the projection bound of 0.19(b) at depth B, at each place with x for y and cold with y for x, summed with weights, gives `rebate(B, y) − rebate(B, x) ≤ (Σ_v wt(v))·B·delta(x, y) ≤ l·l·delta(x, y)`, as 0 < B ≤ l. (c) Cold subadditivity through the ~ of 0.9(e); additivity of wr and we (0.18(f)); the law wire_pi; the projection of an empty image is the cost of a noop; the law wire_nil with minusK(stub a, b) ~ diff(a, b). (d) Substitute s.rate = wr(a), s.err ≤ we(a) + G·fee and the bound on diff′ of 0.12(c) into delta_w′; with fee = fee(vol(K × I)) the right side minus the left side is at least `(G^2 − 2G)·we(a) + (G^2 − 2G + 10)·we(b) + (G^2 − 2G − 10)·(we(k) + we(i)) + (G^2 − 12G)·fee ≥ 0`, as G ≥ 12 and every we and fee is nonnegative (0.18(f), 0.5(b)).

Status: definitions; (b)–(d) T1. Locator: OAI26lib, Price/Discrepancy.lean (Wallet.delta, Sound.delta_nn, Sound.delta_ge, Sound.delta_comm, Sound.proj_exchange, Sound.rebate_nn, Sound.rebate_exchange) and Price/Risk.lean (Wallet.risk, Execution.delta, Sound.proj_empty, Sound.risk_stub, Sound.delta_pi, Sound.risk_pi).

*Needs:* §§0.5, 0.9, 0.12, 0.18 and 0.19.

**Checks.**

- *The execution bound needs G ≥ 12.* The coefficient of fee in the route of (d) is G^2 − 12G: 0 at G = 12 and −11 at G = 11; every scale has G ≥ 10^6.
- *A buffered lower bound.* For x = y = one(s, α) with stamp error ε, delta(x, x) ≥ 18ε, while the unbuffered 2·diff − wr(x) − wr(y) is only ≥ −2ε.

### Examples

A code of volume 3 (0.1); a fork without arguments and children of depth 1 (0.2); stitching on a two-point type (0.21); the zero table (0.3); no scale for J = 10^6 (0.5); fair and unfair rolls (0.6); the empty set of tickets and the idle trade (0.7); a shared non-native port and a free native one (0.11); a table additive on copies, with loss 0 (0.12); the atoms of a cash trade with and without a joint (0.15); rounding with T = 3 (0.17); the coefficients of the execution bound at G = 11 and G = 12 (0.20).

### Dependencies

0.1 needs PressureLawsAndTaggedPackets §1.6. 0.2 needs 0.1. 0.21 needs PressureLawsAndTaggedPackets §1.6 and PressureLawsAndTaggedPacketsPartIV §1.1. 0.3 needs 0.1 and 0.21 and PressureLawsAndTaggedPackets §1.6. 0.4 needs 0.1, 0.2 and 0.3 and PressureLawsAndTaggedPackets §1.6. 0.5 needs only the libraries. 0.6 needs 0.1, 0.4 and 0.5. 0.7 needs 0.1–0.6 and PressureLawsAndTaggedPackets §1.6. 0.8 needs 0.1, 0.2, 0.6 and 0.7. 0.9 needs 0.1, 0.3, 0.4 and 0.8, PressureLawsAndTaggedPackets §1.6 and PressureLawsAndTaggedPacketsPartIV §1.1. 0.10 needs 0.21, 0.3, 0.4, 0.7 and 0.9, PressureLawsAndTaggedPackets §1.6 and PressureLawsAndTaggedPacketsPartIV §1.1. 0.11 needs 0.2, 0.4, 0.5, 0.6, 0.7 and 0.8. 0.12 needs 0.4, 0.5, 0.6, 0.7 and 0.11. 0.14 needs 0.2, 0.5, 0.7 and 0.8. 0.15 needs 0.7, 0.8, 0.9, 0.10 and 0.14. 0.17 needs 0.5, 0.7, 0.8, 0.14 and 0.15 and ConvexAnalysisAndDuality §1.5. 0.18 needs 0.6, 0.7, 0.8, 0.9, 0.10, 0.11 and 0.12. 0.19 needs 0.9, 0.10, 0.12 and 0.18. 0.20 needs 0.5, 0.9, 0.12, 0.18 and 0.19.

## Layer 1: States of a wallet bank and their geometry

This layer measures how far one wallet is from another by gaps of preservation, attaches to a wallet a dormant bill and a potential, and proves the two tools the later layers run on: a bounded score settles inside a forward ball, and the bank's peel operation gives lower bounds for cold values at the centre of a ball.

### 1.1 Plenty ports, preservation and gaps

Let w, w′, w″ be wallets and s, t, d, e reals.

- *Definition.* A port k is *s-plenty in w* if k is not a hero port and, unless k is native, `s ≤ shelf_w(k)`. A lot is *s-rich in w* if every port among its slots is s-plenty in w (auxiliary slots impose nothing). A lot is *special* if every port among its slots is native or a hero port.
- *Definition.* w′ *preserves w from radius s to radius t* if t ≤ s; every port s-plenty in w is t-plenty in w′; `cold_w′(A) ≤ cold_w(A)` for every cold block A whose slots are s-rich in w and number at most t; and `wire_w′(x, i) ≤ wire_w(x, i)` for all bundles x of the wallet catalog on K × I and i on I whose joint slots (those of x followed by those of i) are s-rich in w and number at most t.
- *Definition.* A *gap of size d from w to w′* is a real d ≥ 0 such that w′ preserves w from s to t for all reals s, t with t + d ≤ s.

Statements.

- **(a)** An s-rich lot with at most s slots is available in w.
- **(b)** There is a gap of size 0 from w to w. A gap of size d from w to w′ and a gap of size e from w′ to w″ give a gap of size d + e from w to w″. A gap of size d is a gap of every size e ≥ d.
- **(c)** If a lot l is available in w and Move(w, l, w′) holds, there is a gap of size #l from w to w′, and a gap of size 0 if l is special.
- **(d)** If moreover l is s-rich in w and t + #l ≤ s, then w′ preserves w from t to t.

Route. (a) A non-native port k used by l is s-plenty, so `needs(l, k) ≤ #l ≤ s ≤ shelf_w(k)`; native ports are always available (§0.11(d)). (b) w preserves itself from s to t when t ≤ s, since plenty passes to smaller radii. Preservation composes: if w′ preserves w from s to t and w″ preserves w′ from t to u, then w″ preserves w from s to u, because a lot s-rich in w is t-rich in w′ and a block with at most u slots has at most t. For t + d + e ≤ s, preserve from s to t + e by the first gap and from t + e to t by the second. If d ≤ e, then t + e ≤ s implies t + d ≤ s. (c) The move law gives `shelf_w(k) ≤ shelf_w′(k) + needs(l, k)` for every port and lowers cold values and wires of blocks that are available together with l (§0.11(c)). Hence w′ preserves w from s to t as soon as t ≤ s and `t + needs(l, k) ≤ shelf_w(k)` for every s-plenty non-native port k: such a k keeps `shelf_w′(k) ≥ t`, and for an s-rich block A with at most t slots, l followed by A is available, since a non-native port it uses needs at most `needs(l, k) + t ≤ shelf_w(k)` copies (§§0.8(a) and 0.11(d)); wires likewise. If t + #l ≤ s, this criterion holds because `needs(l, k) ≤ #l`. If l is special, it uses no non-native port that is not a hero port, so `needs(l, k) = 0` for every s-plenty non-native k, and t ≤ s suffices. (d) The criterion with s replaced by t: for a t-plenty non-native port k, either l does not use k and `shelf_w(k) ≥ t`, or k occurs in l, is then s-plenty, and `shelf_w(k) ≥ s ≥ t + #l ≥ t + needs(l, k)`.

Status: definitions; (a)–(d) T1. Locator: OAI26lib, Lock/Plenty.lean (Plenty, Rich, Special, Rich.has) and Lock/Geometry.lean (Preserves, Preserves.trans, Move.preserves, Move.preserves_rich, Gap, gap_refl, Gap.trans, Gap.mono, Move.gap, Move.gap_special).

*Needs:* §§0.8 and 0.11.

**Checks.**

- *A move costs its size, and no less.* Let k be a port that is neither native nor a hero port with `shelf_w(k) = 5`, let l be the lot of two copies of k (available, as `needs(l, k) = 2 ≤ 5`), and let w′ agree with w except `shelf_w′(k) = 3`, the least shelf the move law allows; Move(w, l, w′) holds. Then k is 5-plenty in w and only 3-plenty in w′. For d < 2 the radii s = 5 and t = 5 − d satisfy t + d ≤ s, while k is not t-plenty in w′: no gap of size less than #l = 2 leads from w to w′, so the size in (c) is attained. If k is a hero port instead, l is special, k is plenty at no radius, and (c) gives a gap of size 0; a rule giving every move a gap of size 0 is refuted by the first case.

### 1.2 Claims, states and the potential

- *Definition.* For a bill b with target t (§0.11(b)) and a wallet w, the *claim* of b at w is `claim_w(b) = (L·(wr t − we t) − 2L·ask_w(b) − S(b) − fee(b))/(1 + disc)`, where ask_w(b) is the ask (§0.6(b)) of the product of b's coupons at t, through the supply renaming, under the table of w; S(b) is the sum of the coupons' S; and fee(b) is the sum over the coupons of fee(vol of the source). The *bid* of one accepted coupon d on a bundle x on its source is the same expression for d alone: `(L·(wr x − we x) − 2L·ask_w(d, x) − S_d − fee(vol src_d))/(1 + disc)`.
- *Definition.* A bill is *owned* if every port of its target is a hero port.
- *Definition.* A *state* x of W is a good wallet w_x with `ink(w_x) ≤ H` together with an owned bill b_x, the *dormant bill*, of at most H coupons whose target is available in w_x. Its *potential* is `pot(x) = spent(w_x) − claim_(w_x)(b_x) + (ink(w_x) + #coupons(b_x))/T^300`.
- *Definition.* For a real d, y lies in the *forward ball* of radius d of x, written x ≤_d y, if there is a gap of size d from w_x to w_y and `pot(y) ≤ pot(x) + d`. x is *safe* if `pot(x) ≤ R^100`.
- *Definition.* A *walk* from x on a lot l to y: Move(w_x, l, w_y) holds, l followed by the slots of the dormant target is available in w_x, and b_y = b_x.
- *Definition.* *Filing* a finite family of bills gives the bill whose coupons are theirs, concatenated, and whose target is the product of their targets. For accepted coupons d_i and bundles x_i on their sources, i in a finite type, the *batch* is the bill with these coupons and the product of the x_i as target; the *void bill* is the batch over the empty type.

Statements.

- **(a)** If `ask_w′(b) ≤ ask_w(b)`, then `claim_w(b) ≤ claim_w′(b)`.
- **(b)** `claim_(w_x)(b_x) ≤ spent(w_x)` for every state x; hence `ink(w_x) + #coupons(b_x) ≤ pot(x)·T^300` and pot(x) ≥ 0.
- **(c)** If x is safe, then `ink(w_x) ≤ H/2` and `#coupons(b_x) ≤ H/2`, and every good wallet w′ with Move(w_x, l, w′), for a lot l of at most H/2 slots such that l followed by the dormant target is available in w_x, is w_y for a walk from x on l to some state y.
- **(d)** Along a walk from x on l to y the claim of the dormant bill does not decrease, `pot(y) ≤ pot(x) + bill(l) + #l/T^300`, and x ≤_d y whenever `#l·M^5 ≤ d`.
- **(e)** For every state x there is a state y with x ≤_0 y and `pot(y) ≤ pot(z) + 1` for every state z such that a gap of size 0 leads from w_y to w_z.
- **(f)** Let w be a sound wallet. If the target of a batch is available in w, its claim at w is at least the sum of the bids of its coupons on their bundles. If the target of a filed family is available in w, the claim of the filed bill is at least the sum of their claims. The void bill is owned, its target is available in every wallet, and its claim at w is ≥ 0.
- **(g)** W has a state of potential at most 0.
- **(h)** Let x be safe and c an owned bill of at most H/2 coupons such that c's target followed by the dormant target is available in w_x. Then some state y with w_y = w_x, whose dormant bill is c filed with b_x, has `pot(y) ≤ pot(x) − claim_(w_x)(c) + #coupons(c)/T^300`.
- **(i)** x ≤_0 x; x ≤_d y implies d ≥ 0; x ≤_d y and y ≤_e z give x ≤_(d+e) z; and x ≤_d y with d ≤ e gives x ≤_e y.

Route. (a) L > 0 and 1 + disc > 0. (b) The cash law of the sound wallet w_x (§0.12(d)) applies to b_x, which has at most H coupons, ink at most H, and an available target without native port (a hero port is not native, §0.11(d)): `N = L·full(t) − 2L·ask − S − fee ≤ spent`. As `full(t) ≥ wr t − we t` (§0.18(d)), the numerator of the claim is at most N, and `N/(1 + disc) ≤ spent` both when N ≥ 0 and when N < 0, as spent ≥ 0. Then `pot(x)·T^300 ≥ ink + #coupons ≥ 0`, as ink ≥ 0 at a sound wallet. (c) By (b), `ink + #coupons ≤ R^100·T^300 ≤ H/2`. After the move the ink is at most `H/2 + #l ≤ H`, the dormant bill is unchanged, and its target stays available, having been available together with l (§0.11(d)). (d) The ask is an average over the roll of cold values of blocks on the target and the supplied noise (§0.6(b)); these blocks are available together with l, so the move law does not raise them, and (a) applies. Spent rises by at most bill(l) and ink by at most #l, and the coupons are unchanged. As `bill(l) ≤ #l·M^4` (§0.18(f)) and `#l·M^4 + #l/T^300 ≤ #l·M^5 ≤ d`, and §1.1(c) with §1.1(b) gives a gap of size d, x ≤_d y. (e) The potentials of the states y with x ≤_0 y form a nonempty set (it contains pot(x), by (i)) bounded below by 0 (b); choose y with pot(y) below its infimum plus 1 (Mathlib `exists_lt_of_csInf_lt`). If `pot(z) + 1 < pot(y)` for a state z with a gap of size 0 from w_y to w_z, then gaps compose (§1.1(b)) and `pot(z) < pot(y) ≤ pot(x)`, so x ≤_0 z and pot(z) lies below the infimum, against Mathlib `csInf_le`. (f) Asks are subadditive over products of coupons (§0.19(d)); wr, we, S and the fees add over products (§0.18(f)); the block of a filed bill is a reindexing of the product block, which keeps its cost (§0.18(a)). The void bill has no port at all; its claim is at least the empty sum of bids. (g) The start wallet of W is good with ink = spent = 0 (§0.12(e)); with the void bill it is a state of potential `−claim ≤ 0` by (f). (h) The filed bill of c and b_x is owned, has at most `H/2 + H/2` coupons by (c), and has an available target; by (f) its claim is at least `claim(c) + claim(b_x)`. (i) From §1.1(b), adding the bounds on the potential.

Status: definitions; (a)–(i) T1. Locator: OAI26lib, Lock/State.lean (Bill.claim, Bill.claim_mono, Bill.Owned, State, State.pot, State.Below, below_refl, Below.nn, Below.trans, Below.mono, covered, pot_low, Safe, Safe.walk, Walk, Walk.claim, Walk.pot_bill, Walk.below, mini), Lock/ClaimBatch.lean (Wallet.bid, Bill.batch, bid_batch, Bill.void, void_claim, Bank.begin) and Execute/File.lean (Bill.file, file_claim, Bill.fuse, State.Safe.file).

*Needs:* §§0.4, 0.5, 0.6, 0.11, 0.12, 0.18, 0.19 and 1.1; Mathlib `exists_lt_of_csInf_lt`, `csInf_le`.

**Checks.**

- *The start state.* At the state of (g), (b) gives pot ≥ 0, so its potential is exactly 0; since ink = spent = 0 there and the void bill has no coupon, (b) and (f) pin the void bill's claim at the start wallet to exactly 0.

### 1.3 Settling a bounded score

- **(a)** Let x be a state, d ≥ 0 and f a real function on states with `|f(y)| ≤ T^20` whenever x ≤_d y. Then some y with x ≤_(d/4) y has `f(y) ≤ f(z) + 1/F` for every z with y ≤_(d/F^3) z.
- **(b)** *General form.* Let S be a set and, for each real r, ≼_r a relation on S such that a ≼_0 a for every a; a ≼_r b and b ≼_s c give a ≼_(r+s) c; and a ≼_r b with r ≤ s gives a ≼_s b. Let x ∈ S, D ≥ 0, δ ≥ 0 and ε, C reals, N a natural number with `N·δ ≤ D` and `N·ε > 2C`, and f : S → ℝ with `|f(y)| ≤ C` whenever x ≼_D y. Then some y with x ≼_D y has `f(y) ≤ f(z) + ε` for every z with y ≼_δ z.

(a) is the case of (b) where ≼_r is the forward ball of radius r, which has the three properties by §1.2(i), with D = d/4, δ = d/F^3, N = F^2, ε = 1/F and C = T^20: the bound on the ball of radius d holds on the smaller ball of radius d/4, `N·δ = d/F ≤ d/4` as F ≥ 4, and `N·ε = F > 2T^20`.

Route of (b). Suppose that every y with x ≼_D y has some z with y ≼_δ z and `f(z) < f(y) − ε`. Put y_0 = x. While n < N and x ≼_(nδ) y_n, also x ≼_D y_n (as nδ ≤ Nδ ≤ D), so there is y_(n+1) with y_n ≼_δ y_(n+1) and `f(y_(n+1)) < f(y_n) − ε`, and then x ≼_((n+1)δ) y_(n+1). After N steps `f(y_N) ≤ f(x) − N·ε`, while x ≼_D x and x ≼_D y_N give `|f(x)|, |f(y_N)| ≤ C`; so `N·ε ≤ 2C`, a contradiction. This is the elementary fact that a function bounded by C cannot fall by more than ε at N successive steps once N·ε > 2C. §1.2(e) is the same principle at radius 0, with an infimum in place of the descent.

Status: (a), (b) T1. Locator: OAI26lib, Lock/Score.lean (State.settle), which proves (a) by the route of (b).

*Needs:* §§0.5 and 1.2.

**Checks.**

- *A function that never settles.* On S = ℕ with m ≼_r n iff `m ≤ n ≤ m + r`, the function f(n) = −n and the point x = 0, every y has z = y + 1 with y ≼_1 z and f(z) = f(y) − 1, so with δ = 1 the conclusion of (b) fails for every ε < 1. The hypotheses fail as they must: `N·δ ≤ D` forces N ≤ D; if D < 1 then N = 0 and `0 > 2C` contradicts `|f(0)| ≤ C`; if D ≥ 1, the bound at y = ⌊D⌋ forces `C ≥ ⌊D⌋ ≥ D/2`, so `N·ε > 2C` would force N ≥ 1 and `ε > 2C/N ≥ D/N ≥ 1`.

Tau Ceti's Ekeland principle `LowerSemicontinuous.exists_add_mul_dist_le_and_lt_add_mul_dist` is the metric form of a near-minimiser principle, for a lower semicontinuous function bounded below on a complete metric space. (b) asks for no topology, is approximate, and runs on asymmetric relations; it is compared, not applied.

### 1.4 Peeling inside a ball

Let x be a safe state and d, r reals with `d·M^5 ≤ r ≤ H`.

- **(a)** For cold blocks A, A′ whose juxtaposition A·A′ is d-rich in w_x with at most d slots, some y with x ≤_r y has `cold_(w_x)(A) + cold_(w_y)(A′) ≤ cold_(w_x)(A·A′)`.
- **(b)** For cold blocks A_i, i in a finite type, whose product Π A_i is d-rich in w_x with at most d slots, and reals f_i with `f_i ≤ cold_(w_y)(A_i)` whenever x ≤_r y: `Σ_i f_i ≤ cold_(w_x)(Π A_i)`.
- **(c)** Let A be a cold block whose slots are d-rich in w_x and n ≥ 2 with `n·#A ≤ d`. If `cold_(w_x)(A) ≤ cold_(w_y)(A) + 1/F` whenever x ≤_r y, then `loss_(w_x)(A, n) ≤ 2/F`, where `loss_w(A, n) = max(0, cold_w(A^(n−2)) + 2·cold_w(A) − cold_w(A^n))` (§0.12(a)).

Route. (a) A·A′ is available (§1.1(a)), so the peel operation of W at the good wallet w_x (§0.12(e)) gives a good w′ with Move(w_x, slots of A, w′) and `cold_(w_x)(A) + cold_(w′)(A′) ≤ cold_(w_x)(A·A′)`. The slots of A followed by the dormant target are available: each is, and no non-native port is needed by both, since the target's ports are hero ports and d-plenty ports are not (§0.11(d)). As `#A ≤ d ≤ H/M^5 ≤ H/2`, §1.2(c) lifts the move to a walk to y with w_y = w′, and §1.2(d) gives x ≤_r y, as `#A·M^5 ≤ d·M^5 ≤ r`. (b) For each i and each juxtaposition X of the other blocks whose bag with that of A_i lies in the bag of Π A_i, (a) with X and A_i gives `cold_(w_x)(X) + f_i ≤ cold_(w_x)(X·A_i)`. The comparison principle of §0.18(b), in its lower form, sums these increments from the empty block, whose cold value is 0, using that Same blocks have equal cold values (§0.18(a)). (c) For m + 1 ≤ n, A^m·A is d-rich with `(m + 1)·#A ≤ d` slots and is Same as A^(m+1); (a) and the hypothesis give `cold(A^m) + cold(A) ≤ cold(A^(m+1)) + 1/F` at w_x. Add the cases m = n − 2 and m = n − 1.

Status: (a)–(c) T1. Locator: OAI26lib, Lock/Peel.lean (State.Safe.peel, State.Safe.peel_pi, State.Safe.loss).

*Needs:* §§0.4, 0.5, 0.11, 0.12, 0.18, 1.1 and 1.2.

**Checks.**

- *Two copies.* For n = 2, A^0 is the empty block, of cold value 0 (§0.18(a)), so `loss(A, 2) = max(0, 2·cold(A) − cold(A·A))`, and cold subadditivity (§0.18(b)) makes the inner term nonnegative: the loss is exactly the failure of additivity on two copies, and (c) bounds it by 2/F when the value of A is calm.

### Examples

A move of two copies of a plentiful port, which costs a gap of exactly 2; the start state, of potential 0, whose void bill has claim exactly 0; a strictly decreasing function on ℕ, which never settles and violates the hypotheses of 1.3(b); the loss on two copies.

### Dependencies

1.1 uses §§0.8 and 0.11. 1.2 uses §§0.4, 0.5, 0.6, 0.11, 0.12, 0.18, 0.19 and 1.1. 1.3 uses §§0.5 and 1.2; its clause (b) uses nothing beyond the definitions it states. 1.4 uses §§0.4, 0.5, 0.11, 0.12, 0.18, 1.1 and 1.2.

## Layer 2: Readiness, towers and the seal

This layer realises the tokens of a cabinet by ports of the wallet, one layer of token depth at a time: the production operation of the bank mints a stamp for each child of a known fork, the settling of 1.3 keeps the cold values of the probes steady while it does so, and the result, stabilised once more and pushed to near-minimal potential, is a seal. Throughout, C is a cabinet and μ a mask (§§0.11(a) and 0.14(a)); visible tokens, known forks, small slot lists and probes are those of C (§§0.14(a) and 0.15(a)).

### 2.5 Witnesses, readiness, calm probes and towers

- *Definition.* `precision(n) = M^(4n)/F` for n ∈ ℕ.
- *Definition.* Let w be a wallet, x a bundle of the wallet catalog on K × I, s a stamp and side ∈ {kernel, image}. s is a *witness* for x on that side at w if `|rate(s) − ρ| ≤ 1/T^400`, where ρ = proj_w(x) for the image and ρ = wr(x) − proj_w(x) for the kernel, and moreover, for the kernel, `minusK_w(x, one(s, K)) ≤ wr(x) + vol(K × I)/G^60 + 1/T^400`, and, for the image, both `minusI_w(one(s, I), x)` and `wire_w(x, one(s, I))` are at most `rate(s) + vol(K × I)/G^60 + 1/T^400`.
- *Definition.* For a state x and a real d, x is *d-ready* for (C, μ) if `T^300 ≤ d`; for every visible token t the port μ(t) is d-plenty in w_x and the error of μ's stamp at t is at most precision(depth t); and for every fork f known to C and each side, μ's stamp at the child of f on that side is a witness for μ(input f) on that side at w_x.
- *Definition.* For a cold block A on tokens, `value_x(A) = cold_(w_x)(μA)`. A is *calm* at (μ, x, d) if `value_y(A) ≤ value_z(A) + 1/F` whenever x ≤_d y and x ≤_d z.
- *Definition.* (C, μ, x, d) is a *tower* if d ≥ 0 and every y with x ≤_d y is d-ready for (C, μ).

Statements. Let x be d-ready for (C, μ).

- **(a)** For every visible token t: μ(t) is available in w_x; the error of μ's stamp at t is at most 1/T^500; the rate of the table of w_x at μ(t) is within 1/T^500 of the stamp's rate; `−1/T^500 ≤ rate(μ t) ≤ vol(t) + 1/T^500` for the stamp's rate; and `diff_(w_x)(μ t, μ t) ≤ rate(μ t) + vol(t)/G^60 + 1/T^400` for two single-port bundles of μ(t). For a C-small slot list l, the masked slots are d-rich and available in w_x, and the sum of wrate + werr over them is at most `#l·M^5`.
- **(b)** `|value_x(A)| ≤ M^12` for every probe A of C, and `value_y(A) ≤ value_x(A)` for every cold block A on tokens with C-small slots and every y with x ≤_e y, `e ≤ d/2`.
- **(c)** If (C, μ, x, d) is a tower and S is a set of at most T^10 probes of C, some y with x ≤_(d/4) y makes every A ∈ S calm at (μ, y, d/F^3).
- **(d)** For any state x: if A is calm at (μ, x, d) and x ≤_e y with `e + r ≤ d`, then A is calm at (μ, y, r).
- **(e)** A d-ready state is e-ready for (C, μ) for every e with `T^300 ≤ e ≤ d`.

Route. (a) The laws rate, cap and diag of soundness and the rate range of §§0.12(d) and 0.18(d). Good tokens have depth at most J, so `precision(depth t) ≤ precision(J) = T^4/F ≤ 1/T^500`. μ(t) is available by §1.1(a), as d ≥ 1. For diag, three copies of μ(t) are available (3 ≤ d), vol(t) ≤ M, and `G·(err + fee(vol t)) ≤ G/T^500 + G/H + vol(t)/G^63 ≤ vol(t)/G^60 + 1/T^400`. A visible token has vol ≤ M and the palette's rates are at most M^4, so a masked slot has `wrate + werr ≤ M + 2/T^500` (a key) or `≤ M^4 + dust` (an auxiliary slot), in both cases at most M^5; a small list has at most `M^5 ≤ d` slots. (b) The bound law of §0.18(e) for a block clamped by M gives `|value| ≤ M·(M^5·M^5) ≤ M^12`. A gap of size e ≤ d/2 preserves from d to d/2 (§1.1), and a small block has at most `M^5 ≤ d/2` slots, d-rich by (a), so its cold value does not increase. (c) Apply §1.3(a) to `f = Σ_(A∈S) value`: every state of the ball of radius d is d-ready, so `|f| ≤ T^10·M^12 ≤ T^20` there. It gives y with x ≤_(d/4) y, which is d-ready; as `d/F^3 ≤ d/2`, by (b) each value only decreases from y to any y′ with y ≤_(d/F^3) y′. The decreases `value_y(A) − value_y′(A)` are therefore nonnegative with sum `f(y) − f(y′) ≤ 1/F`, so each is at most 1/F, and for y′, y″ in the ball `value_y′(A) ≤ value_y(A) ≤ value_y″(A) + 1/F`. (d) Forward balls compose (§1.2(i)): x ≤_(e+r) y′ and x ≤_(e+r) y″ for y′, y″ in the ball of radius r around y, and `e + r ≤ d`. (e) Plenty passes to smaller radii; the other clauses of readiness do not involve d.

Status: definitions; (a)–(e) T1. Locator: OAI26lib, Lock/Ready.lean (precision, prec_high, Witness, Ready, Ready.mono, Ready.rich, Ready.has, Ready.err, Ready.rate, Ready.rate_low, Ready.rate_high, Ready.total_le, Ready.diag) and Lock/Score.lean (State.value, Ready.bound, Ready.decreases, Tower, Calm, Calm.sub, Tower.stabilize).

*Needs:* §§0.4, 0.5, 0.11, 0.12, 0.14, 0.15, 0.18, 1.1, 1.2 and 1.3; Mathlib `Finset.abs_sum_le_sum_abs`, `Finset.sum_le_card_nsmul`.

**Checks.**

- *Precision across depths.* precision(0) = 1/F and `precision(n + 1) = M^4·precision(n)`; at the largest depth of a good token, `precision(J) = T^4/F ≤ 1/T^500`. Without the factor 1/F the precision at depth J would be T^4, and no witness bound of size 1/T^400 could follow from it.

### 2.6 Minting one layer

- *Definition.* A *task* is a fork with a side. A fork f is *fed* by C if f is good and its input fits C.
- *Definition.* The *print block* of (f, side) is the block on tokens that reads the image component of f's input exactly: proj(input f, −1, 0), with all starts −1 and depth 0, for the image side, and proj(input f, 0, 1), with starts 0 and depth 1, for the kernel side. Carried by μ it is the blueprint of μ(input f) on that side (§0.12(a)), and the value of the kernel print block at x is `proj_(w_x)(μ(input f))`.
- *Definition.* A stamp s is *certified* (μ, f, side, x, d) if the port (shape of that child of f, s) is d-plenty in w_x, `err(s) ≤ precision(depth f)`, and s is a witness for μ(input f) on that side at w_x.

Statements.

- **(a)** Let x be safe and d-ready for (C, μ), f fed by C, u ∈ ℕ with `T ≤ u`, `u·T ≤ d` and `u·T ≤ H`, and let the print block of (f, side) be calm at (μ, x, u·T). Then there are a state y with x ≤_(uT) y such that w_y preserves w_x from 2u to 2u, and a stamp s, such that s is certified (μ, f, side, z, u) for every state z for which w_z preserves w_y from 2u to u and the value of the kernel print block of f at z is within 1/F of its value at x.
- **(b)** Let (C, μ, x, d) be a tower, S a set of at most T^4 tasks fed by C that contains the kernel task of each of its forks, `pot(x) + d ≤ R^100`, and u ∈ ℕ with `u ≥ T^300` and `u·F^5 ≤ d`. Then some z with x ≤_(d/2) z has, for every task (f, side) ∈ S, a stamp certified (μ, f, side, v, u) for every v with z ≤_u v.

Route. (a) Let A be the masked print block, the blueprint of μ(input f): it is d-rich in w_x by §2.5(a), with at most M slots, as a good fork has at most M arguments (§0.8(d)). §1.4(c) with radius `d′ = u·M^2`, n = 2u and r = u·T applies: `2u·M ≤ u·M^2 ≤ d`, `u·M^2·M^5 ≤ u·T ≤ H`, and the calmness gives its hypothesis, as x ≤_(uT) x. So `loss_(w_x)(A, 2u) ≤ 2/F`. The arguments of f are visible and of smaller depth, so `we(μ(input f)) ≤ M·π` with `π = precision(depth f − 1) ≥ 1/F ≥ dust`, and the fines of §0.12(a) are `G·(loss + we + dust) ≤ G·(M + 3)·π ≤ M^4·π = precision(depth f)`. The produce operation of W at n = 2u (§0.12(e)) applies, since vol(K × I) ≤ M, rich ports are not hero ports, and 2u + 2 copies of A have at most `(2u + 2)·M ≤ u·M^2 ≤ d` slots and so are available (§1.1(a)); it gives a good w′ and a stamp s with Production. Its move is on 2u copies of A, at most `u·M^2 ≤ H/2` slots, available together with the dormant target as in §1.4(a); §1.2(c) gives y with w_y = w′, §1.2(d) gives x ≤_(uT) y (as `u·M^2·M^5 ≤ u·T`), and §1.1(d) gives the preservation from 2u to 2u (the lot is d-rich and `2u + u·M^2 ≤ u·T ≤ d`). Let z be as stated. The port (shape of the child, s) is minted, not hero, with shelf at least 2u in w_y: it is 2u-plenty there and u-plenty in w_z; and `err(s) ≤ fines ≤ precision(depth f)`. Production gives `rate(s) = proj` (image) or `wr − proj` (kernel) of μ(input f) at w_x, and that proj is the value of the kernel print block at x; this is within 1/F ≤ 1/T^400 of its value at z, which gives the rate clause of the witness at w_z. The blocks of minusK and minusI and the slots of the wire consist of μ(input f) and the new port, 2u-rich in w_y (plenty is preserved, and 2u ≤ d) with at most `M + 1 ≤ T ≤ u` slots: their values at w_z are at most those at w_y, which Production bounds by wr or rate(s) plus `fines + G·fee(vol) ≤ precision(depth f) + G/H + vol/G^63 ≤ vol/G^60 + 1/T^400`, as precision(depth f) ≤ 1/T^500 (§2.5(a)). (b) The print blocks of S are probes of C (at most M visible slots, starts and depths among −1, 0, 1), at most `T^4 ≤ T^10` of them, so §2.5(c) gives y with x ≤_(d/4) y at which all are calm with radius `r = d/F^3`. From `u·F^5 ≤ d`: `T^4·u·T ≤ r/2` and `r ≤ d/8`. Mint the tasks one by one from z_0 = y, keeping after n tasks: y ≤_(n·uT) z_n, and each task already minted has a stamp certified at every v with y ≤_r v such that w_v preserves w_(z_n) from 2u to u. Then x ≤_d z_n (as `d/4 + r/2 ≤ d`), so z_n is d-ready (the tower) and safe (`pot(z_n) ≤ pot(x) + d ≤ R^100`), and (a) applies at z_n: `T ≤ u`; `u·T ≤ r/2 ≤ d ≤ R^100 ≤ H`, as pot(x) ≥ 0; and the print block is calm at (μ, z_n, uT) by §2.5(d), since `r/2 + u·T ≤ r`. It gives z_(n+1) with z_n ≤_(uT) z_(n+1) and a stamp. For v with y ≤_r v such that w_v preserves w_(z_(n+1)) from 2u to u, the kernel print values at z_n and at v are within 1/F, both states lying in the ball of radius r around y and S containing the kernel task; so the new stamp is certified at v. Earlier stamps stay certified, since w_(z_(n+1)) preserves w_(z_n) from 2u to 2u and preservations compose (§1.1(b)). Take z = z_N with N = #S: x ≤_(d/4 + r/2) z, within d/2; and for z ≤_u v, y ≤_(r/2 + u) v, within r, while a gap of size u preserves from 2u to u.

Status: definitions; (a), (b) T1. Locator: OAI26lib, Lock/Mint.lean (Task, Feed, printBlock, Certified, Ready.batch_fines, Wallet.Production.certify, Ready.mint) and Lock/Round.lean (Tower.round).

*Needs:* §§0.2, 0.4, 0.5, 0.8, 0.11, 0.12, 0.14, 0.15, 1.1, 1.2, 1.4 and 2.5.

### 2.7 The tower of a cabinet and the seal

- *Definition.* trim(C, n) is the cabinet of the tokens of C of depth at most n. The *tasks* of C are the two sides of every fork known to C; there are at most T^3 of them, as the children of distinct known forks are distinct tokens of C.
- *Definition.* The *basic mask* puts on each seed the stamp of its key (§0.11(a)) and on every other token the stamp with identifier 0, no source, not hero, rate 0 and error 0. For masks μ, ν and n ∈ ℕ, splice(μ, ν, n) is μ on tokens of depth at most n and ν on the others.
- *Definition.* A *seal* of W for a book B is a mask μ with a *base state* x_0 such that (B, μ, x_0, T^300) is a tower (for the cabinet of B), `pot(x_0) ≤ R^30`, every cold atom of B (§0.15(b)) is calm at (μ, x_0, T^300), and `pot(x_0) ≤ pot(x) + 1` for every state x with a gap of size 0 from w_(x_0) to w_x. A state x is *near* the seal if x_0 ≤_(T^200) x.

Statements.

- **(a)** If C has no token of positive depth, (C, basic mask, x, d) is a tower for every state x and every d ≥ T^300.
- **(b)** Let (trim(C, n), μ, x, d) be a tower, every token of C of depth at most n + 1, `pot(x) + d ≤ R^100`, and u ∈ ℕ with `u ≥ T^300` and `u·F^5 ≤ d`. Then some z with x ≤_(d/2) z and some mask ν make (C, ν, z, u) a tower.
- **(c)** For every cabinet C, some state x of potential at most R^20 and some mask μ make (C, μ, x, F^5) a tower.
- **(d)** For every cabinet C and every set S of at most T^10 probes of C, some mask μ and state x satisfy: (C, μ, x, T^300) is a tower, `pot(x) ≤ R^30`, every A ∈ S is calm at (μ, x, T^300), and `pot(x) ≤ pot(z) + 1` for every state z with a gap of size 0 from w_x to w_z.
- **(e)** Every wallet bank has a seal for every book.
- **(f)** Let (μ, x_0) be a seal of W for B and x a state near it. Then x is safe and T^300-ready for (B, μ); `value_x(A) ≤ value_y(A) + 1/F` for every cold atom A of B and every state y near the seal; for cold blocks A_i, i in a finite type, whose product is T^300-rich in w_x with at most T^170 slots, and reals f_i with `f_i ≤ cold_(w_y)(A_i)` whenever x_0 ≤_(T^300) y, `Σ_i f_i ≤ cold_(w_x)(Π A_i)`; and for at most T^150 cold atoms A_i of B, `|value_x(Π A_i) − Σ_i value_x(A_i)| ≤ 1/T^400`.

Route. (a) A fork has depth at least 1, so no fork is known to C and every visible token is a seed. The basic mask carries seed k to the supplier port of k, which is native, hence d-plenty for every d, with error dust ≤ 1/F = precision(0). (b) §2.6(b) with S the tasks of C: at most `T^3 ≤ T^4` of them, both sides of each known fork, fed by trim(C, n), since the arguments of a fork whose children have depth at most n + 1 have depth at most n. It gives z and stamps; let ν = splice(μ, the chosen stamps, n). For z ≤_u v: x ≤_(d/2 + u) v, within d, so v is d-ready for (trim(C, n), μ) and hence u-ready by §2.5(e) (`T^300 ≤ u ≤ d`). For (C, ν) at v: seed ports are native with error dust ≤ precision(0); a child of depth at most n keeps μ's stamp and its readiness; a child of depth n + 1 carries the chosen stamp, certified at v; and ν(input f) = μ(input f) for every known fork f. (c) Induction over the J layers of depth (every token of a cabinet has depth at most J) from the state of §1.2(g), with radius `d_n = F^5·(F^5)^(J−n)` at stage n, keeping `pot + d_n ≤ R^20`: a stage moves within d_n/2 and `d_(n+1) = d_n/F^5 ≤ d_n/2`; at the start `(F^5)^J = R^5` and `F^5·R^5 ≤ R^20`. Stage 0 is (a) for trim(C, 0); each step is (b) with d = d_n and u = d_(n+1). (d) (c), then §2.5(c) at radius F^5, which makes the probes calm at radius `F^5/F^3 = F^2`, then §1.2(e); here `T^300 + F^5/4 ≤ F^5`, `T^300 ≤ F^2` and `R^20 + F^5/4 ≤ R^30`. (e) (d) for the cabinet of B with S its cold atoms, at most `M^3 ≤ T^10` probes (§0.15(b)). (f) `R^30 + T^200 ≤ R^100` gives safety; the tower gives readiness; calmness at x_0 gives the comparison of values. The peel bound is §1.4(b) at x with d = T^170 and r = T^180 (`T^170·M^5 ≤ T^180 ≤ H`; a y with x ≤_(T^180) y has x_0 ≤_(T^300) y, as `T^200 + T^180 ≤ T^300`). For the atoms, the masked product of at most T^150 atoms has at most `T^150·M^5 ≤ T^170` slots and is T^300-rich by §2.5(a), its atoms fitting the cabinet (§0.15(b)); the peel bound with `f_i = value_x(A_i) − 1/F`, valid by calmness, and cold subadditivity (§0.18(b)) give `Σ value − n/F ≤ value(Π) ≤ Σ value`, and `T^150/F ≤ 1/T^400`.

Status: definitions; (a)–(f) T1. Locator: OAI26lib, Lock/Layer.lean (Cabinet.trim, Cabinet.tasks, Cabinet.task_card, Mask.basic, Mask.splice, Tower.zero, Tower.layer), Lock/Tower.lean (Bank.build, Bank.stabilize), Lock/Seal.lean (Seal, Seal.Near, Near.safe, Near.ready, Near.value_le, Near.peel, Near.atoms) and Lock.lean (Bank.seal).

*Needs:* §§0.2, 0.5, 0.11, 0.14, 0.15, 0.18, 1.1, 1.2, 1.4, 2.5 and 2.6.

**Checks.**

- *A cabinet of seeds.* For C = {seed(k)}, no fork is known, and the basic mask carries seed(k) to the supplier port of k, which is native and so plenty at every radius, with error dust = 1/H below precision(0) = 1/F: (a) holds at every state. Native supplier ports are what makes the depth-0 tower free of any shelf condition; the zero stamp, used by the basic mask off the seeds, has no source and is therefore not native.
- *The radii of (c).* At the last stage `d_J = F^5 = T^(5J) ≥ T^300`, as J ≥ 60, and at the first `d_0 = F^5·R^5 = F^(5 + 5J) ≤ F^(20J) = R^20`. One radius for all stages is impossible: (b) asks the next radius u to satisfy `u·F^5 ≤ d`, so the radii shrink by a factor of at least F^5 per stage, and J stages ending at radius F^5 (which (d) needs, to keep calmness on radius `F^2 ≥ T^300`) start from radius `F^5·R^5 ≥ R^5`. The route bounds the final potential by this first radius, and `F^5·R^5 ≤ R^6` as `F^5 ≤ R`; this is why the bound of (c) is a power of R: R^6 would do, and R^20 is the bound of the source.

### Examples

The depth-0 tower of a cabinet of seeds under the basic mask; the precision at depths 0 and J; the radii F^5·(F^5)^(J−n) of the layered construction.

### Dependencies

2.5 uses §§0.4, 0.5, 0.11, 0.12, 0.14, 0.15, 0.18, 1.1, 1.2 and 1.3. 2.6 uses §§0.2, 0.4, 0.5, 0.8, 0.11, 0.12, 0.14, 0.15, 1.1, 1.2, 1.4 and 2.5. 2.7 uses §§0.2, 0.5, 0.11, 0.14, 0.15, 0.18, 1.1, 1.2, 1.4, 2.5 and 2.6.

## Layer 3: Quoted tables near a seal

At a state near a seal, the wallet's own marginal quotes, read through the mask on small blocks, give tables that satisfy every clause of being quoted for the book except additivity on hot joints. Averaging them over random warm-ups of box-uniform multiplicities restores that additivity. Throughout, (μ, x_0) is a seal of W for a book B (2.7); small, probes, atoms and joints are those of B, and "near" refers to the seal.

### 3.8 Alignment and pre-quotes

- *Definition.* A table p is *aligned* with a state x if `cost_p(none, A) = value_x(A)` for every cold block A on tokens whose slots are B-small.
- *Definition.* A *warm-up family* ws is a block ws_v of wallet slots at each hot place v, with the empty block at the cold mode. For a state x, the *pre-table* pre_(x,ws) is the table whose value at a query with B-small slot list, at a mode v, is the masked marginal quote `cost_v(ws_v·μA) − cost_v(ws_v)` under the table of w_x (§0.11(c)), A being the block of the query, and whose value at every other query is 0.
- *Definition.* A table p is a *pre-quote* at x if it is aligned with x, satisfies Blanket (§0.7(b)), and satisfies Prices(E, m) for every menu m whose keys lie among the tokens of B (§0.7(c)).
- *Definition.* A block of wallet slots is a *warm-up at x* if it has at most T^100 slots and they are T^300-rich in w_x.

Statements. Let x be near the seal.

- **(a)** Let p be aligned with x. Then:
  - p's diff, proj, minusK and minusI and the asks of coupons equal those of w_x on the masked bundles whenever the slots involved form a B-small list (for diff, minusK and minusI, the slots of both bundles together; for an ask, those of the bundle and the coupon's offered noise slots);
  - `|rate_p(u) − wrate(μu)| ≤ 1/T^500` for every visible slot u, and `|Σ_(t∈a) rkey_p(t) − wr(μa)| ≤ 1/T^400` for every bundle a of tokens with B-small slots;
  - p satisfies the clause of Blanket on offered slots, `|rate_p(offer a) − rate(a)| ≤ 1/M` for every slot a of the catalog of P;
  - at every visible token t, `rkey_p(t) ≤ vol(t)` and `diff_p(t, t) ≤ rkey_p(t) + slack(vol t)`;
  - Cut(p, f) for every fork f known to B, and Adds(p, j) for every cold joint j of B;
  - `p(c, none, r, 0) ≤ Σ_i r_i·rate_p(c_i) + 1/M` for every context c with B-small slots and all starts r with `|r_i| ≤ 1`.
- **(b)** The pre-quotes at x form a convex set.
- **(c)** If every ws_v is a warm-up at x, pre_(x,ws) is a pre-quote at x.
- **(d)** A pre-quote at x under which every hot joint of B adds is quoted for B (§0.14(b)).

Route, in the library's steps. (a) Alignment, the compatibility of masks with products and reindexings, and equal values of reindexed blocks turn each price of p on a small block into the cold value of the masked block. The rate bounds come from §§2.5(a) and 2.7(f). Cut comes from the witnesses of the known forks at x (§2.5), with the stamp errors of §2.5(a) and the bound on sums of rkey above: its two rate clauses hold with error at most `1/T^300 ≤ 1/M`, since the rate clause of a witness carries no volume term, and its two absorption clauses (minusK and minusI) hold with error at most `1/T^300 + vol/G^60`, below `slack(vol) = 1/M + vol/G`. Adds on cold joints comes from the bound on atoms of §2.7(f). The last bound is the blank law of §0.18(c). (b) Each clause is kept by blends of tables (§0.17(b)). (c) The soundness laws noop, core and invariant of w_x, with the warm-up kept idle, give the laws of a table on small contexts; Blanket's bound comes from the marginal law (§0.18(e)) with §2.5(a); Prices comes from (a), and its convex-hull clause from the law honors of w_x (§0.12(d)): ink ≤ H, warm-ups of at most H slots, and agreement of p with the masked quotes on blocks fitting the menu. (d) (a) supplies Cut and Adds on cold joints; the remaining clauses of Quoted are those of a pre-quote.

Status: definitions; (a)–(d) T2: the statements are exact, the routes give the library's steps in order, and the numerical side conditions are the library's. Locator: OAI26lib, Quote/Aligned.lean (Seal.Aligned, Aligned.rate, Aligned.rkey, Aligned.cut, Aligned.joint, Aligned.upper), Quote/Masking.lean (Wallet.spread, Sound.spread_cold, Sound.spread_core), Quote/Mapped.lean (map_diff, map_minusK, map_minusI, map_proj) and Quote/Pre.lean (Seal.Pre, pre_convex, Pre.quote, Seal.pre, Warming, Near.blanket, Near.prices, Near.pre).

*Needs:* §§0.4, 0.7, 0.9, 0.11, 0.12, 0.14, 0.15, 0.17, 0.18, 2.5 and 2.7.

**Checks.**

- *Why the cold warm-up is empty.* At the cold mode the warm-up of every family is the empty block, so the value of pre_(x,ws) at a B-small cold block A is `cold(nil·μA) − cold(nil) = value_x(A)` (§0.18(a)), whatever the hot warm-ups: pre_(x,ws) is aligned with x. A nonempty cold warm-up would shift cold values by a marginal and break alignment, and with it the transfer of Cut from the witnesses.

### 3.9 Smoothing windows

- *Definition.* A *window* over a finite type ι with `#ι ≤ M^3` consists of a real function c on finite multisets of ι with c(0) = 0 and `|c(s + {i}) − c(s)| ≤ M^24` whenever `#s ≤ T^60`, a multiset ρ of ι (the *ray*) with `#ρ ≤ 2T`, and an integer k with `T^12 ≤ k ≤ T^30`.
- *Definition.* A *spin* is a pair (m, β) with m ∈ {0, …, k − 1} and β : ι → {0, …, T^7 − 1}. Put `back(m, β) = Σ_i β(i)·{i} + m·ρ` and `marg(s) = 𝔼_(m,β) [c(back(m, β) + s) − c(back(m, β))]`, the uniform average over spins (Mathlib `Finset.expect`).

Statements. Sums over a multiset count multiplicity.

- **(a)** `|marg(s) − Σ_(i∈s) marg({i})| ≤ 2/T^3` whenever `#s ≤ 2T`.
- **(b)** `|k·Σ_(i∈ρ) marg({i}) − c(k·ρ)| ≤ k/T^2`.
- **(c)** *General form.* Let ι be a finite type with decidable equality, K a real, N ≥ 1, k ≥ 1 and Z natural numbers, ρ a multiset of ι and c a real function on multisets of ι with `|c(s + {i}) − c(s)| ≤ K` whenever `#s ≤ Z`. Define spins (m, β) with m < k and β : ι → {0, …, N − 1}, the background `back(m, β) = Σ_i β(i)·{i} + m·ρ` (`spinBackground`) and the smoothed marginal `marg(s) = 𝔼_(m,β) [c(back(m, β) + s) − c(back(m, β))]` (`smoothedMarginal`) as above, and put `D = #ι·(N − 1) + (k − 1)·#ρ`, which bounds #back.
  - (i) If `D + #s ≤ Z + 1`, then `|marg(s) − Σ_(i∈s) marg({i})| ≤ K·#s·(#s − 1)/N` (`abs_smoothedMarginal_sub_sum_le`).
  - (ii) If c(0) = 0 and `#ι·(N − 1) + k·#ρ ≤ Z`, then `|k·Σ_(i∈ρ) marg({i}) − c(k·ρ)| ≤ k·K·#ρ·(#ρ − 1)/N + 2·#ι·(N − 1)·K` (`abs_nsmul_sum_smoothedMarginal_sub_le`).

(a) and (b) are the case K = M^24, N = T^7, Z = T^60 of (c): there `D ≤ M^3·T^7 + T^30·2T ≤ T^34`; for #s ≤ 2T, (i) applies and gives at most `4M^24/T^5 ≤ 2/T^3`; (ii) applies, as `M^3·T^7 + 2T^31 ≤ T^60`, and gives at most `4k·M^24/T^5 + 2M^27·T^7 ≤ k/(2T^2) + k/(2T^2)`, using `8M^24 ≤ T^3` and `4M^27·T^9 ≤ T^12 ≤ k`.

Route of (c). *Shift.* Let g be a function on multisets with `|g(r)| ≤ K` whenever `#r ≤ D + 1`, and j ∈ ι. Fix m and β off j; with s the background at β(j) = 0 (so `#s ≤ D − (N − 1)`), the average over β(j) of `g(s + (β(j) + 1)·{j}) − g(s + β(j)·{j})` telescopes to `(g(s + N·{j}) − g(s))/N` (Mathlib `Finset.sum_range_sub`). Hence `|𝔼 [g(back + {j}) − g(back)]| ≤ 2K/N`. *Step.* For #s = n with `D + n ≤ Z`, `|marg(s + {i}) − marg(s) − marg({i})| ≤ n·2K/N`, by induction on s (Mathlib `Multiset.induction`): passing from a bag s′ of size n′ < n to s′ + {j} changes the left side by the shift of `g(r) = c(r + s′ + {i}) − c(r + s′)`, and `|g(r)| ≤ K` whenever `#r ≤ D + 1`, as then `#(r + s′) ≤ D + 1 + n′ ≤ D + n ≤ Z`. *Linearise.* Summing the steps along s, `|marg(s) − Σ_(i∈s) marg({i})| ≤ Σ_(n<#s) n·2K/N = K·#s·(#s − 1)/N`, the largest step taken at size #s − 1, which needs `D + #s − 1 ≤ Z`; this is (i). *Telescope.* `k·marg(ρ) = 𝔼_β [c(noise(β) + k·ρ) − c(noise(β))]`, with `noise(β) = Σ_i β(i)·{i}`, since the sum over m telescopes; and `|c(r + t) − c(t)| ≤ #r·K` whenever `#r + #t ≤ Z + 1` (adding the members of r one at a time), so both `|c(noise + k·ρ) − c(k·ρ)|` and `|c(noise) − c(0)|` are at most `#ι·(N − 1)·K`, as `#noise(β) ≤ #ι·(N − 1)` and `#ι·(N − 1) + k·#ρ ≤ Z`; with c(0) = 0 the average is within `2·#ι·(N − 1)·K` of c(k·ρ). Since `D + #ρ = #ι·(N − 1) + k·#ρ ≤ Z`, (i) applies at s = ρ, and multiplying it by k gives (ii).

This is the elementary fact that averaging a function with bounded increments over backgrounds of independent, box-uniform multiplicities makes its marginal nearly additive and its marginal along a ray nearly linear; it is stated here, with its proof, in the generality its uses need.

Status: definitions; (a)–(c) T1. Locator: OAI26lib, Quote/Smooth.lean (Window, Window.back, Window.shift, Window.marg, Window.step, Window.linearize, Window.additive, Window.lip_many, Window.telescope, Window.batch), which proves (a) and (b) by the route of (c) with the constants of the instance.

*Needs:* §0.5 (for the window and (a), (b)); Mathlib `Finset.expect`, `Finset.expect_product`, `Finset.abs_expect_le`, `Finset.expect_sub_distrib`, `Finset.sum_range_sub`, `Multiset.induction`, `Multiset.card_nsmul`.

**Checks.**

- *The empty type.* If ι is empty, the only multiset is 0, so ρ = 0, back = 0 and marg = 0, while c(0) = 0: both sides of (a) and of (b) are 0.
- *Additive functions.* If `c(s) = Σ_(i∈s) γ_i` with `|γ_i| ≤ K`, then `marg(s) = Σ_(i∈s) γ_i` for every s, and both bounds of (c) hold with error 0. One-element bags are exact in general: for #s = 1 the bound of (i) is 0.
- *Smoothing is needed.* Let ι = {i}, ρ = {i} and `c(s) = K·min(#s, 1)`, which has c(0) = 0 and increments at most K. The raw increment `c(s) − c(0)` is not nearly additive: for s = {i, i}, `c(s) − 2·c({i}) = −K`, whose absolute value K is far above the bound 2K/N of (i) once N > 2. The smoothed marginal is: the background is empty with probability 1/(N·k) and nonempty otherwise, so `marg({i}) = marg({i, i}) = K/(N·k)` and `marg(s) − 2·marg({i}) = −K/(N·k)`, within 2K/N.

### 3.10 The heated quote

- *Definition.* For a mode v, the *generators* at v are the atoms of B at v; there are at most M^3 of them (§0.15(b)). For a multiset b of generators at v, its *scene* is the juxtaposition of its members, a block on tokens; `fare_x(b)` is the cost at mode v, under the table of w_x, of the masked scene; and heat(b) is the masked scene as a block of wallet slots.
- *Definition.* A *ray* is a list row_v of at most 2T generators at each mode v, together with one integer k with `T^12 ≤ k ≤ T^30`.
- *Definition.* At a state x near the seal, (fare_x, the multiset of row_v, k) is a window over the generators at v (3.9): fare_x(0) = 0; a bag of at most T^60 generators has a scene of at most `T^60·M^5 ≤ T^100` slots, T^300-rich in w_x, so heat(b) is a warm-up at x; and the marginal law (§0.18(e)) with §2.5(a) bounds each increment of fare_x by `M·(M^5·M^5) ≤ M^24`. For a spin t_v of the window at each hot place v, ws(t) is the warm-up family (heat(back(t_v)))_v, and the *heated table* is `hot = 𝔼_t pre_(x, ws(t))`, the average over the spins of all hot places.

Statements. Let x be near the seal and fix a ray.

- **(a)** hot is a pre-quote at x.
- **(b)** For a hot place v and a block A on tokens at v with B-small slots whose juxtaposition class (§0.9(c)) is that of the scene of a bag b of generators at v, `cost_hot(v, A) = marg_v(b)`, the marginal of the window at v.
- **(c)** Every hot joint of B adds under hot; hence hot is quoted for B.
- **(d)** For every mode v, `|k·Σ_(i∈row_v) cost_hot(v, i) − fare_x(k·row_v)| ≤ k/T^2`.
- **(e)** For a table p aligned with x and a bag b of at most T^150 generators at the cold mode, `|fare_x(b) − Σ_(i∈b) cost_p(none, i)| ≤ 1/T^400`.

Route. (a) §3.8(b) and (c): back(t_v) has at most T^34 generators, so its heat has at most `T^34·M^5 ≤ T^100` slots and is a warm-up at x; an average of points of a convex set lies in it. (b) Linearity of the average, the summand depending on the spin at v alone; at a small A the pre-table's cost is the quote `fare_x(back + b) − fare_x(back)`, as juxtaposition classes add and Same blocks have equal costs. (c) A joint has at most `M ≤ 2T` blocks, and its blocks are generators at its mode; (b) and §3.9(a) bound the failure of additivity by `2/T^3 ≤ 1/M`; then §3.8(d). (d) At the cold mode, (e) applies to hot, which is aligned by (a), and to the bag k·row (at most `2T·T^30 ≤ T^150` generators), with error `1/T^400 ≤ k/T^2`; at a hot place, (b) and §3.9(b). (e) Alignment, and the bound on atoms of §2.7(f).

Status: definitions; (a)–(e) T1. Locator: OAI26lib, Quote/Window.lean (Book.Gen, Book.scene, Seal.heat, Seal.fare, Ray, Near.window) and Quote/Heat.lean (Near.ws, Near.hot, hot_pre, hot_marg, hot_quote, Aligned.fare, hot_batch).

*Needs:* §§0.9, 0.11, 0.14, 0.15, 0.18, 2.5, 2.7, 3.8 and 3.9; Mathlib `Finset.expect`.

**Checks.**

- *Averaging does not move cold values.* Every warm-up family has the empty block at the cold mode, so each pre_(x, ws(t)) has the cold values value_x on small blocks (3.8), and so has their average: hot is aligned with x for every ray, which is what lets (d) use (e) at the cold mode.

### Examples

The empty and the additive window; the concave increment K·min(#s, 1), where smoothing turns an additivity defect K into one of size K/(N·k); the empty cold warm-up, which keeps every pre-table and the heated table aligned.

### Dependencies

3.8 uses §§0.4, 0.7, 0.9, 0.11, 0.12, 0.14, 0.15, 0.17, 0.18, 2.5 and 2.7. 3.9(c) uses Mathlib alone; the window and (a), (b) use §0.5. 3.10 uses §§0.9, 0.11, 0.14, 0.15, 0.18, 2.5, 2.7, 3.8 and 3.9.

## Layer 4: Cargo routes and doubling schedules

This layer is pure bookkeeping of multisets of tokens: a play is run as a sequence of batched steps on a cargo, slow steps one unit at a time and fast steps many units at once, and a doubling argument reaches G^8 units of each kind with at most l^2 fast steps. Nothing here uses the bank. Throughout, B is a book and r a play of B (§0.17(c)).

### 4.11 Cargo, cargo routes and the deficit

- *Definition.* A *cargo* is a finite multiset of tokens; `volume(a) = Σ_(t∈a) vol(t)`; a cargo is *on* B if all its tokens lie in the cabinet of B.
- *Definition.* The jobs of r form two *pools*: the slow pool (its resets and its splits without rebate) and the fast pool (its splits with rebate); its sales are its cash trades. For a pool p, load_p and unload_p are the multiset sums of the inputs and of the outputs of its jobs; lots is the multiset sum of the inputs of the sales; `demand = load_slow + load_fast + lots`; and `stride = T^12·l`.
- *Definition.* *Cargo routes* a → c with *counters* (s, f, i) ∈ ℕ³ are generated by two rules: the empty route a → a has counters (0, 0, 0); and a route a → c′ + (k·stride)·load_p with counters (s, f, i), for a pool p and k > 0 with k = 1 if p is slow, is followed by a *step* of p to c′ + (k·stride)·unload_p, which adds (1, 0, 0) to the counters if p is slow and (0, k, 1) if p is fast. A cargo a *delivers* b with (s, f, i) if some cargo route a → c with these counters has b ≤ c.
- *Definition.* `credit(t) = G^3·vol(t)` for a token t that is not a seed, and `credit(seed k) = min(G^3·vol(seed k), cost(key k))`.
- *Definition.* `out = l·unload_slow + (l − 1)·unload_fast`, `deficit = l·demand ∸ out` (truncated subtraction of multisets), and `burden = (Σ_(t∈deficit) credit(t))/l`.

Statements.

- **(a)** Cargo routes compose, adding their counters, and adding one cargo to both ends of a route gives a route with the same counters. Delivery is reflexive with (0, 0, 0), monotone (a larger source, a smaller target), and transitive, adding counters. *Catalyst:* if c + a delivers c + b with (s, f, i), then c + n·a delivers c + n·b with (n·s, n·f, n·i), for every n ∈ ℕ.
- **(b)** Cargo routes preserve volume and the property of being on B, and the end of a route from a with counters (s, f, i) has at most `#a + (s + f)·stride·T^2` tokens.
- **(c)** credit satisfies Cap (§0.7(f)).
- **(d)** Some height function h satisfying Cap has `debts_r(h) = burden`.
- **(e)** `l·demand ≤ deficit + out` and `deficit ≤ l·demand`; burden ≥ 0; `volume(demand) ≤ bulk`; `volume(unload_p) = volume(load_p)` for each pool; load_p, unload_p, lots and demand are on B; load_p, unload_p and lots have at most T^2 tokens, and demand at most T^3.
- **(f)** *General form of the catalyst.* Let A and Λ be commutative monoids, written additively, and for each κ ∈ Λ let ⇒_κ be a relation on A such that c ⇒_0 c for every c; c ⇒_κ d gives c + e ⇒_κ d + e; and c ⇒_κ d and d ⇒_λ e give c ⇒_(κ+λ) e. If c + a ⇒_κ c + b, then c + n·a ⇒_(n·κ) c + n·b for every n ∈ ℕ.

The catalyst of (a) is the case of (f) where A is the monoid of cargos, Λ = ℕ³, and ⇒ is delivery, which has the three properties by the first part of (a).

Route. (a), (b) Induction on the generation of routes. Delivery is monotone in the target by definition and in the source because a route from a carries over to a + e with the same counters. The tokens of a step's outputs: a split's kernel and image have together the volume of its input, through the isomorphism of its fork (§0.2), and a reset's two bundles share a shape; a pool has at most 2T jobs of at most M tokens each (§§0.8(d) and 0.17(c)), so a step adds at most `k·stride·2T·M ≤ k·stride·T^2` tokens. (c) `0 ≤ credit ≤ G^3·vol`, as cost ≥ 0 (§0.6(c)), and `credit(seed k) ≤ cost(key k)`. (d) With a = l·demand, b = out and h(t) = credit(t) for t in a ∸ b and 0 otherwise, h satisfies Cap by (c). As `a ∸ b + b = b ∸ a + a` (Mathlib `Multiset.count_sub`) and no member of b ∸ a lies in a ∸ b, `Σ_a h − Σ_b h = Σ_(a∸b) credit = l·burden`. And `l·debts(h) = Σ_a h − Σ_b h`, since `debts(h) = Σ_demand h − Σ_(unload_slow) h − (1 − 1/l)·Σ_(unload_fast) h`: sales have no outputs, and only fast splits pay out `1 − disc` (§§0.7(e) and 0.17(a)). (e) Truncated subtraction (Mathlib `le_tsub_add`, `tsub_le_self`); credit ≥ 0; volume(demand) is the total input volume of the play, at most bulk (§0.17(c)); a book's trades have their inputs and outputs in its cabinet (§0.14(a)); the counts as in (b), with `3T^2 ≤ T^3`. (f) Induction on n: n = 0 is reflexivity; c + (n + 1)·a = (c + n·a) + a ⇒_(n·κ) (c + n·b) + a by the induction hypothesis translated by a, and (c + a) + n·b ⇒_κ (c + b) + n·b by the hypothesis translated by n·b; compose, using commutativity of A.

Status: definitions; (a)–(f) T1. Locator: OAI26lib, Route/Cargo.lean (volume, On, Play.load, Play.unload, Play.lots, Play.demand, demand_vol, unload_eq, debts_eq), Route/Route.lean (stride, Play.Route, Play.Can, Route.trans, Route.carry, Can.up, Can.down, Can.trans, Can.repeat_catalyst, Route.vol, Route.on, Route.card) and Route/Deficit.lean (credit, cap, Play.out, Play.deficit, covered, deficit_le, Play.burden, priced, burden_nn); (f) is the general form of Can.repeat_catalyst, proved by the same induction.

*Needs:* §§0.2, 0.6, 0.7, 0.8, 0.14 and 0.17; Mathlib `Multiset.count_sub`, `le_tsub_add`, `tsub_le_self`.

**Checks.**

- *The deficit is truncated.* Let m = ⌈T/3⌉, so that `T ≤ 3m ≤ T + 2 ≤ 2T`, and suppose the slow pool consists of the reset from s to t taken 2m times and the reset from t to u taken m times, on one-token bundles of one shape, with no other jobs and no sales: a play of 3m trades. Then `demand = 2m·{s} + m·{t}` and `out = l·(2m·{t} + m·{u})`, so `deficit = 2ml·{s}` and `burden = 2m·credit(s)`: the surplus of t and the outputs u earn nothing. A signed difference would give `2m·credit(s) − m·credit(t) − m·credit(u)`, which is negative when credit(s) is small, against (e); and the height function of (d), which is credit on the deficit and 0 elsewhere, vanishes at t and u.
- *The seed clause of credit binds.* Every palette has, for each shape of volume at most M, a key of rate 0 and cost 0 (§0.6(c)); for such a key k, `credit(seed k) = 0`, while `G^3·vol(seed k)` may be positive. A credit of G^3·vol on seeds as well would violate the seed clause of Cap.
- *The catalyst at n = 2.* From c + a ⇒_κ c + b: c + 2a = (c + a) + a ⇒_κ (c + b) + a = (c + a) + b ⇒_κ (c + b) + b = c + 2b, with label 2κ; one copy of c serves both steps.

### 4.12 Doubling and the schedule

- *Definition.* `seed_p = stride·unload_p` for each pool p, `gain = T^12·unload_fast`, `injection = T^12·deficit`, `due = stride·lots`, and `start(u) = seed_slow + seed_fast + u·injection` for u ∈ ℕ.
- *Definition.* A *schedule* of r consists of a natural number u (the units) with `G^8 ≤ u ≤ G^9`, a natural number runs ≤ l^2, a cargo last, and a cargo route start(u) → last with counters (u, u, runs) such that `u·due ≤ last`. Its *mass* is u·stride and its *tank* is mass·bulk.

Statements.

- **(a)** `gain + stride·demand ≤ seed_slow + injection + seed_fast`.
- **(b)** `seed_slow + injection + seed_fast` delivers `seed_slow + due + gain + stride·load_fast` with (1, 0, 0).
- **(c)** For q ≥ 1, `seed_slow + q·seed_fast + q·injection` delivers `seed_slow + q·seed_fast + q·(due + gain)` with (q, q, 1).
- **(d)** For q ≥ 1, `seed_slow + q·seed_fast + l·q·injection` delivers `seed_slow + 2q·seed_fast + l·q·due` with (l·q, l·q, l).
- **(e)** For every n ∈ ℕ, some u with `u + l = l·2^n` has start(u) deliver `seed_slow + 2^n·seed_fast + u·due` with (u, u, n·l).
- **(f)** Every play has a schedule. For every schedule: `T^12 ≤ mass ≤ T^15`; `T^12 ≤ tank ≤ T^20`; `mass·lots ≤ last`; start(u) is on B; `#start(u) ≤ T^25`; the end of a cargo route from start(u) with at most u slow and u fast units has at most T^30 tokens; `volume(seed_slow + seed_fast) ≤ tank/G^8`; `volume(start(u)) ≤ 2·tank`; and `Σ_(t∈start(u)) credit(t) ≤ mass·burden + tank/G^5`.

Route. (a) Divided by T^12 it reads `unload_fast + l·demand ≤ deficit + l·unload_slow + l·unload_fast`, which is §4.11(e) plus unload_fast. (b) One slow step from `a + stride·load_slow` with `a = due + gain + stride·load_fast`: as `a + stride·load_slow = gain + stride·demand`, (a) and monotonicity of delivery apply, and the step returns `a + seed_slow`. (c) The catalyst (§4.11(a)) with c = seed_slow over q copies of (b), then one fast step with k = q, which turns `q·stride·load_fast` into `q·seed_fast`. (d) The catalyst with `c = seed_slow + q·seed_fast` over l copies of (c), and `l·q·gain = q·seed_fast`, as `l·gain = seed_fast`. (e) Induction on n from u = 0 (the empty route): put `u′ = u + l·2^n`, carry `l·2^n` injections through stage n, then apply (d) with q = 2^n, carrying u·due. (f) Some n ≤ J has `G^8 ≤ 2^n ≤ 2G^8`, since `G^8 ≤ M ≤ 2^J` (take the least n with G^8 ≤ 2^n); then n ≥ 1, the u of (e) is `l·(2^n − 1) ≥ 2^n ≥ G^8` (as l ≥ 2), `u ≤ 2l·G^8 ≤ G^9`, and `runs = n·l ≤ J·l ≤ l^2`. `mass ≤ G^9·l·T^12 ≤ T^15` and `mass ≥ T^12`; `1 ≤ bulk ≤ T^2` (§0.17(c)). `u·injection ≤ mass·demand` by §4.11(e), so `#start(u) ≤ 2·stride·T^2 + mass·T^3 ≤ T^25`, and a route end has at most `T^25 + 2u·stride·T^2 ≤ T^30` tokens (§4.11(b)). `volume(seeds) = stride·volume(load_slow + load_fast) ≤ stride·bulk ≤ tank/G^8`, as u ≥ G^8; `volume(start(u)) ≤ tank/G^8 + mass·volume(demand) ≤ 2·tank`. The credit of u·injection is `u·T^12·l·burden = mass·burden`, and that of the seeds is at most `G^3·tank/G^8`.

Status: definitions; (a)–(f) T1. Locator: OAI26lib, Route/Grow.lean (Play.seed, Play.gain, Play.injection, Play.due, gain_full, liquid, line, period, doubling, Play.start, stages) and Route/Schedule.lean (Play.Schedule, schedule, Schedule.mass, Schedule.tank, mass_le, mass_ge, tank_ge, tank_le, dues, on, card, route_card, seed_vol, vol, budget).

*Needs:* §§0.5, 0.17 and 4.11.

**Checks.**

- *A schedule at the witness scale.* For J = l = 2^30, L = 2^960, G = 2^30720 and M = 2^1966080, `G^8 = 2^245760`, so n = 245760 ≤ J; `u = 2^30·(2^245760 − 1)` lies between `G^8 = 2^245760` and `G^9 = 2^276480`; and `runs = 245760·2^30 < 2^48 ≤ l^2 = 2^60`.
- *Stage zero.* For n = 0, (e) holds with u = 0: `start(0) = seed_slow + seed_fast` delivers itself with (0, 0, 0), and `0 + l = l·2^0`.

### Examples

The truncated deficit of a play of two resets, taken 2m and m times; seeds of cost 0; the catalyst at n = 2; the schedule at the witness scale.

### Dependencies

4.11 uses §§0.2, 0.6, 0.7, 0.8, 0.14 and 0.17; its clause (f) uses nothing beyond the definitions it states. 4.12 uses §§0.5, 0.17 and 4.11.

## Layer 5: Execution and the inventory theorem

The schedule of a threatening play is executed from the seal: each step of the cargo route becomes one execution of the bank on a fused instruction, the holdings are tracked by an equity that may grow only by an allowance, and at the end the redemption of the final cargo would push the potential of the wallet more than 1 below that of the seal, which its near-minimality forbids. Throughout, (μ, x_0) is a seal of W for a book B, "near" refers to it, and r is a play of B.

### 5.13 Instructions and net risk

- *Definition.* An *instruction* is a pair of shapes K, I with bundles of wallet ports b on K × I (its *input*), k on K and i on I; its *result* is k·i. For bundles a and b′ on one shape α, stub(a, b′) is the instruction with input a, read on α × (empty shape), kernel b′ and empty image. A finite family of instructions is *fused* into one, with the fused input (§0.4(b)), the product of the kernels and the product of the images.
- *Definition.* An instruction *acts* on the cargos (a, c) through μ if the ports of its input are the μ-image of a and those of its result the μ-image of c, as multisets. Its input and result are *in frame* if each has at most T^40 ports, each the port μ(t) of a visible token t.
- *Definition.* With risk as in §0.20(a), `risk_x(b, k, i) = 2·minusK(b, k) + 2·wire(b, i) − wr b − wr k − wr i` at w_x. An instruction (b, k, i) is *f-priced* if `risk_x(b, k, i) − 2·proj_z(b) ≤ f + vol(K × I)/G^58 + 1/T^300` for every state x near the seal and every state z that is T^300-ready for (B, μ). It is *f-covered* if, whenever its input and result are in frame, `risk_x(b, k, i) − 2·proj_y(b) ≤ f + vol(K × I)/G^58 + 1/T^200` for all states x, y near the seal.
- *Definition.* port(t) is the one-port bundle on μ(t), and carry(t) = stub(port t, port t). The instruction of a fork f is (μ(input f), port(f.k), port(f.i)). A reset job of r with input a and output b′ gives stub(μa, μb′), and a split job gives the instruction of its fork. `charge(a, b′) = delta_(w_(x_0))(μa, μb′)` (§0.20(a)); a reset job costs its charge and a split costs 0; resets(r) is the sum of the costs of the slow pool.
- *Definition.* For a pool p, N ∈ ℕ and a cargo pad, batch(r, p, N, pad) is the fusion of the instructions of N copies of the jobs of p and of the carries of the tokens of pad.

Statements.

- **(a)** A family of at most T^50 instructions, the j-th f_j-priced, fuses to a (Σ_j f_j)-covered instruction.
- **(b)** carry(t) is 0-priced for every visible token t; the instruction of a fork known to B is 0-priced; and the instruction of a job of r is priced by its cost.
- **(c)** At every state x near the seal, `|delta_(w_x)(μa, μb′) − charge(a, b′)| ≤ 1/T^400` for every reset trade of B with input a and output b′, and charge ≥ 0.
- **(d)** batch(r, p, N, pad) acts on (N·load_p + pad, N·unload_p + pad). If N ≤ T^30 and pad is a cargo on B with at most T^40 tokens, it is f-covered with f = N·resets(r) for the slow pool and f = 0 for the fast pool.

Route. (a) risk is subadditive over fusion (§0.20(c)); in frame, input and result are T^300-rich at a near state with at most 2T^40 slots, hence available (§§1.1(a), 2.7(f)). Each `(risk_j − f_j − vol_j/G^58 − 1/T^300)/2` is at most `proj_z(b_j)` for every T^300-ready z; the frame makes the fused input T^300-rich with at most T^170 slots, so the peel bound of §2.7(f), applied to the projection blocks of the b_j (whose product is Same as the projection block of the fused input, §0.9(e)), bounds the sum of these terms by proj_y of the fused input. Finally `T^50/T^300 ≤ 1/T^200`. (b) *Fork:* the witnesses at x (§2.5) give `minusK ≤ wr b + vol/G^60 + 1/T^400` and `wire ≤ rate_i + vol/G^60 + 1/T^400`, and those at z give `rate_k ≥ wr b − proj_z(b) − 1/T^400` and `rate_i ≤ proj_z(b) + 1/T^400`, where rate_k and rate_i are the rates of the stamps at f.k and f.i, which are wr of their ports; so `risk − 2·proj_z ≤ 4·vol/G^60 + 6/T^400`. *Stub:* proj of an empty image is 0 and the wire to an empty image is at most 0, so `risk(stub(a, b′)) ≤ delta(a, b′)` (§0.20(c)). For a carry, `delta(port t, port t) ≤ 2·vol(t)/G^60 + 2/T^400 + 20/T^500 ≤ vol(t)/G^59 + 1/T^350` by §2.5(a). For a reset, (c). (c) The difference block of a reset is a cold atom of B (§0.15(b)), calm at x_0, and wr and we do not depend on the wallet, so `|delta_x − delta_(x_0)| ≤ 2/F ≤ 1/T^400`; delta ≥ 0 (§0.20(b)). (d) Actions add over fusion; then (a) and (b), the family having at most `N·2T + T^40 ≤ T^50` instructions, as a pool has at most 2T jobs.

Status: definitions; (a)–(d) T1. Locator: OAI26lib, Execute/Represents.lean (Represents, Frame), Execute/Split.lean (Op, Action, Priced, Covered, fusion), Execute/Piece.lean (priced_stub, priced_carry, priced_fork, priced_job), Execute/Resets.lean (charge, resets, Near.charge, charge_nn), Execute/Batch.lean (batch, batch_act, batch_cover) and Execute/Deck.lean (SlotList.deck).

*Needs:* §§0.4, 0.9, 0.11, 0.14, 0.15, 0.17, 0.19, 0.20, 1.1, 2.5, 2.7 and 4.11.

**Checks.**

- *Carrying a token costs nothing.* For a visible t, the port μ(t) has wr = rate(μ t) and we ≤ 1/T^500, and §2.5(a) gives `diff(port t, port t) ≤ rate(μ t) + vol(t)/G^60 + 1/T^400`; so `delta(port t, port t) = 2·diff − 2·wr + 20·we ≤ 2·vol(t)/G^60 + 2/T^400 + 20/T^500`, well inside `vol(t)/G^58 + 1/T^300`. Pricing a carry by 2·diff alone, without the terms −wr of delta, would leave at least `2·rate(μ t) − 2/T^500`, since `diff(x, y) ≥ wr(y) − we(y)` (§0.19(b)); §2.5(a) bounds rate(μ t) only by `vol(t) + 1/T^500`, so this remainder can be as large as 2·vol(t), and carries would not be 0-priced.

### 5.14 Sales, targets and rebates

- *Definition.* The *face* of an accepted coupon d on a bundle a of W at a wallet w is `(L·(wr a − we a) − 2L·ask_w(d, a) − S_d)/(1 + disc)`, the bid of 1.2 without its fee. For a sale j of r, a cash trade with coupon d on a bundle x_j of tokens, `sale_x(j)` is the face of d on μ(x_j) at w_x, and `proceeds_x(r)` is the sum of sale_x(j) over the sales of r.
- *Definition.* `target_x(r) = burden + bulk/(2G^2) + L·resets(r) − proceeds_x(r)`.
- *Definition.* For a mode v, row_v lists the rebate atoms of the fast jobs at v: for each fast job, a split of a fork f with rebate, the block proj(input f, 0, B) at mode v. For a table p, fast_r(p) is the total payoff under p of the fast jobs of r.

Statements. Let x be near the seal.

- **(a)** Let p be aligned with x. The payoff under p of a slow job is at most `−L·cost + 1/T^300`, and the total over the slow pool at most `−L·resets(r) + 1/T^200`; the payoff under p of a sale j is at most `sale_x(j) + 1/T^300`, and the total over the sales at most `proceeds_x(r) + 1/T^200`.
- **(b)** If a gap of size 0 leads from w_x to w_y, then `proceeds_x(r) ≤ proceeds_y(r)` and `target_y(r) ≤ target_x(r)`.
- **(c)** If p is aligned with x and quoted for B and r is a threat, then `target_x(r) + 1/T ≤ fast_r(p)`.
- **(d)** Let r be a threat, `T^12 ≤ k ≤ T^30`, and b a bundle of W on K × I whose rebate read at each mode v, the block proj(b, 0, B) at v, has cost `fare_x(k·row_v)` under the table of w_x. Then `k·target_x(r) ≤ rebate_x(b)`.
- **(e)** Let r be a threat, `T^12 ≤ N ≤ T^30`, pad a cargo, and the input of batch(r, p, N, pad) in frame. Then `N·target_x(r) ≤ rebate_x(input)` if p is the fast pool, and `0 ≤ rebate_x(input)` if p is the slow pool.

Route. (a) Alignment turns the payoffs into wallet values, with sums of rkey within 1/T^400 of wr and errors we at most 1/T^400 (§3.8(a)), and §5.13(c): a reset's payoff exceeds `−L·charge` by at most `23L/T^400 ≤ 1/T^300`; a sale's payoff exceeds its face by at most `2L/T^400 ≤ 1/T^300`; a pool or the sales number at most 2T trades, and `2T/T^300 ≤ 1/T^200`. Asks decrease along a gap of size 0, their blocks being T^300-rich with at most M^5 slots (§1.1); hence (b). (c) §4.11(d) gives a capped h with debts(h) = burden; the threat gives `burden + bulk/G^2 ≤` the total payoff of the slow pool, the fast pool and the sales; by (a), `fast_r(p) ≥ target_x(r) + bulk/(2G^2) − 2/T^200 ≥ target_x(r) + 1/T`, as bulk ≥ 1 (§0.17(c)). (d) Let p be the heated table of §3.10 for the ray (row, k): it is aligned and quoted (§3.10(a), (c)). `fast_r(p) = Σ_v wt(v)·(Q_none − Q_v)`, where Q_v is the sum of p's costs over row_v, and §3.10(d) gives `|k·Q_v − cost_v(b's read)| ≤ k/T^2` at every mode, so `|k·fast_r(p) − rebate_x(b)| ≤ 2l·k/T^2 ≤ k/T`, as Σ wt ≤ l. With (c), `k·target + k/T ≤ k·fast_r(p) ≤ rebate_x(b) + k/T`. (e) For the fast pool, the rebate read of the batch input is Same as heat(N·row_v) followed by idle padding, whose cost is that of the heat by the noop law (§0.12(d)), so (d) applies with k = N; for the slow pool, rebates are nonnegative (§0.20(b)).

Status: definitions; (a)–(e) T1. Locator: OAI26lib, Execute/Proceeds.lean (Wallet.face, sale, proceeds, Aligned.sale, Aligned.proceeds, Near.proceeds_mono), Execute/Resets.lean (Aligned.slow, Aligned.resets), Execute/Target.lean (row, fast, target, Near.target_anti, Aligned.target, Near.target_batch) and Execute/Rebate.lean (Near.rebate).

*Needs:* §§0.7, 0.12, 0.17, 0.18, 0.20, 1.1, 1.2, 2.7, 3.8, 3.10, 4.11 and 5.13.

### 5.15 Holdings, equity and one act

- *Definition.* A bundle a of W is *free* at a state x if its slots are special, number at most T^40, and a followed by the dormant target is available in w_x.
- *Definition.* `weight(n) = L − n·l^2` for n ∈ ℕ. For bundles a, b of W on one shape, `equity_x(n, a, b) = pot(x) + bill(a) + weight(n)·delta_(w_x)(a, b)`, bill(a) being the sum of the tolls of a's slots.
- *Definition.* For n ∈ ℕ, reals q and e and a proposition h, x *holds* the cargo c at (n, q, e, h) if for every bundle b whose ports are the μ-image of c, some bundle a free at x, on b's shape, has `equity_x(n, a, b) ≤ q`, `we(a) ≤ e`, and, if h holds, only hero ports.
- *Definition.* An *act* of an instruction (b, k, i) on an actual input a from x consists of a walk from x on the slots of a to a state y, with a free at x, a state z near the seal and a stamp t such that Execution(w_x, a, b, k, i, w_y, w_z, t) holds (§0.12(c)).

Statements.

- **(a)** *One presentation suffices.* If g is a bundle whose ports are the μ-image of c and some a free at x satisfies the three clauses against g, then x holds c.
- **(b)** `weight(n) ≤ L` for every n, and `weight(n) ≥ L/(1 + disc)` for n ≤ l^2.
- **(c)** If x_0 ≤_(T^100) x, a is free at x, the input and result of an instruction (b, k, i) are in frame and `vol(K × I) ≤ H/4`, then an act of (b, k, i) on a from x exists.
- **(d)** Consider an act from x to y with z and the stamp t, and let one(t) = one(t, K × I). There is a gap of size 0 from w_x to w_y; x ≤_(T^45) y; and one(t) is free at y, has only hero ports, and has bill 0. For a real tank ≥ T^12 with `vol(K × I) ≤ 2·tank`: `we(one t) ≤ we(a) + tank/G^60` and `pot(y) ≤ pot(x) + bill(a) − rebate_x(a) + tank/G^60`. If moreover x is near the seal, input and result are in frame, `we(a) ≤ tank/G^48` and the instruction is f-covered, then `delta_(w_y)(one t, k·i) ≤ delta_(w_x)(a, b) + f + tank/G^44`; and for n′ ≤ l^2, f ≥ 0, and either n′ = n with earned = 0 or n′ = n + 1 with `earned ≤ rebate_x(b)`: `equity_y(n′, one t, k·i) ≤ equity_x(n, a, b) + L·f − earned + tank/G^40`.

Route. (a) g and any presentation b of c have the same ports up to order; rewiring (§0.9(f)) gives a′ on the shape of b with the slots of a and `diff(a′, b) = diff(a, g)` at w_x; wr, we, tolls, freeness and the hero clause depend only on the slots, so the equity is unchanged. (b) `weight(n) ≥ L − l^4 ≥ L − L/(l + 1) = L/(1 + disc)`, as `l^4·(l + 1) ≤ l^32 ≤ L`. (c) x is near the seal, as `T^100 ≤ T^200`. Result and input are T^300-rich in w_x (in frame, §2.7(f)) with at most `2T^40 ≤ T^300` slots, so available (§1.1(a)), also together with a and the dormant target: special and rich slots need no common non-native port (§0.11(d)). The execute operation of W (§0.12(e)) gives good wallets w′, alt and a stamp t with Execution. §1.2(c) lifts the move on a (at most `T^40 ≤ H/2` slots) to a walk to y, and the move on a with the result (at most `T^41 ≤ H/2` slots) to a walk to z; by §1.2(d), x ≤_(T^45) z, as `T^41·M^5 ≤ T^45`, so z is near (`T^100 + T^45 ≤ T^200`). (d) The slots of a are special, so §1.1(c) gives the gap of size 0, and §1.2(d) gives x ≤_(T^45) y. The minted port is a hero port without source (toll 0, not native) with shelf 0 in w_x, so the dormant target, available in w_x, does not use it, and one(t) with the target is available in w_y. Put `φ = G·fee(vol) ≤ G/H + 2·tank/G^63`. Execution gives `we(one t) = err(t) ≤ we(a) + φ` and `spent(w_y) − spent(w_x) ≤ bill(a) − rebate_x(a) + φ`; along the walk the claim does not decrease and the ink rises by at most T^40, so `pot(y) − pot(x) ≤ spent(w_y) − spent(w_x) + T^40/T^300`; the two bounds follow, as `φ + 1/T^260 ≤ tank/G^60`. The bound on delta of an execution (§0.20(d)), the covered risk at x and the near state z, and `we ≤ T^40/T^500 ≤ 1/T^400` in frame (§2.5(a)) give `delta_(w_y)(one t, k·i) ≤ delta_(w_x)(a, b) + f + 2·tank/G^58 + 1/T^200 + G^2·(tank/G^48 + 2/T^400 + 1/H + 2·tank/G^64) ≤ delta_(w_x)(a, b) + f + tank/G^44`. Next, `earned ≤ rebate_x(a) + (weight(n) − weight(n′))·delta_(w_x)(a, b)`: for n′ = n because rebates are nonnegative, and for n′ = n + 1 by rebate exchange (§0.20(b)), `weight(n) − weight(n + 1)` being l^2. As `0 ≤ weight(n′) ≤ L ≤ G^2` and f ≥ 0, `weight(n′)·delta_(w_y)(one t, k·i) ≤ weight(n′)·delta_(w_x)(a, b) + L·f + tank/G^42`. Add the bound on pot(y), bill(one t) = 0, and `tank/G^60 + tank/G^42 ≤ tank/G^40`.

Status: definitions; (a)–(d) T1. Locator: OAI26lib, Execute/Represents.lean (Represents, Frame), Execute/Hold.lean (State.Free, Free.available, weight, weight_le, weight_low, State.equity, Seal.Holds, Seal.holds), Execute/Move.lean (Act, act) and Execute/Equity.lean (we_step, post_pot, delta_step, Act.equity).

*Needs:* §§0.5, 0.9, 0.11, 0.12, 0.20, 1.1, 1.2, 2.5, 2.7 and 5.13.

**Checks.**

- *The decrement of the weight.* weight(0) = L and `weight(l^2) = L − l^4 ≥ L·l/(l + 1)`. The decrement l^2 per fast step is exactly the constant of rebate exchange, `rebate(B, y) ≤ rebate(B, x) + l^2·delta(x, y)`: with a decrement of l instead, the step n′ = n + 1 of (d) would need `rebate_x(b) ≤ rebate_x(a) + l·delta_(w_x)(a, b)`, which rebate exchange does not give when delta > 0. Beyond l^2 steps the weight is no longer bounded below by L/(1 + disc): weight(l^30) = L − l^32 ≤ 0 at the smallest L.

### 5.16 Waypoints and the run

Fix a schedule of r (4.12) with units u, runs, last cargo last, mass and tank.

- *Definition.* `capital = pot(x_0) + mass·burden + tank/G^4`. For naturals i, j, k and a state x, `allowance_x(i, j, k) = capital + i·stride·L·resets(r) − j·stride·target_x(r) + (i + k)·tank/G^40`, and `haze(i, k) = (1 + i + k)·tank/G^60`.
- *Definition.* A *waypoint* (i, j, k, x, c), for naturals i, j, k, a state x and a cargo c: x_0 ≤_((i+k)·T^45) x, a gap of size 0 leads from w_(x_0) to w_x, and x holds c at (k, allowance_x(i, j, k), haze(i, k), i > 0). Here i counts slow units, j fast units and k fast steps.

Statements.

- **(a)** For a cargo c on B with at most T^40 tokens there are a bundle b presenting c through μ (its ports the μ-image of c) and a bundle a free at x_0, of native ports, with `we(a) ≤ 1/T^400` and `equity_(x_0)(0, a, b) ≤ pot(x_0) + Σ_(t∈c) credit(t) + volume(c)/G^57 + 1/T^200`.
- **(b)** (0, 0, 0, x_0, start(u)) is a waypoint.
- **(c)** Let r be a threat. Let (i, j, k, x, c′ + (m·stride)·load_p) be a waypoint with i ≤ u, 0 < m ≤ u (m = 1 if p is slow) and k + (1 if p is fast, 0 if slow) ≤ l^2, and let the cargos before and after the step of p be on B with at most T^40 tokens and volume at most 2·tank. Then some state y gives a waypoint at c′ + (m·stride)·unload_p with the counters after the step: (i + 1, j, k) if p is slow and (i, j + m, k + 1) if p is fast.
- **(d)** If r is a threat, every cargo route start(u) → c with counters (i, j, k), i, j ≤ u and k ≤ l^2, ends at a waypoint (i, j, k, x, c) for some state x.
- **(e)** `allowance_x(u, u, runs) ≤ pot(x_0) + mass·proceeds_x(r) − tank/G^3` for every state x.

Route. (a) Token by token, then subadditivity of delta (§0.20(c)). If `credit(t) = G^3·vol(t)`, use the palette's key of rate 0 and cost 0 for t's shape (§0.6(c)) through its native supplier port: toll 0, wr 0 and we = dust, and `delta ≤ wr + wr′ + 12·(we + we′)` (as `diff(a, b) ≤ wr a + wr b + we a + we b` for a and b jointly available, the entropy bound of §0.18(d)), at most `vol(t) + 13/T^500 + 12·dust` by §2.5(a), times L ≤ G^3. If t = seed(k) with credit cost(key k), use port(t), native with toll cost(key k), and `L·delta(port, port) ≤ L·(vol/G^59 + 1/T^350) ≤ vol/G^57 + 1/T^300`. At most T^40 tokens: `T^40/T^300 ≤ 1/T^200`. (b) (a) at start(u) with §4.12(f) and §5.15(a): the equity is at most `pot(x_0) + mass·burden + tank/G^5 + 2·tank/G^57 + 1/T^200 ≤ capital`, and `1/T^400 ≤ haze(0, 0)`. (c) x is near, as `(i + k)·T^45 ≤ (G^9 + l^2)·T^45 ≤ T^100`. Batch `N = m·stride` copies of the pool p with c′ as padding, where `T^12 ≤ N ≤ G^9·T^12·l ≤ T^30`: by §5.13(d) it acts on the cargos before and after the step, so input and result are in frame, its volume is that of the cargo, at most `2·tank ≤ H/4`, and it is f-covered with `f = N·resets(r) ≥ 0` (slow) or f = 0 (fast). The waypoint gives a free a for the input with `equity_x(k, a, input) ≤ allowance_x(i, j, k)` and `we(a) ≤ haze(i, k) ≤ (1 + G^9 + l^2)·tank/G^60 ≤ tank/G^48`. Act (§5.15(c)) to y, minting t. By §5.15(d): x_0 ≤_((i+k+1)·T^45) y, with a gap of size 0 from w_(x_0) to w_y; one(t) is free at y, of hero ports, with `we(one t) ≤ haze(i, k) + tank/G^60`, the new haze; and with earned = 0 at index k (slow) or `earned = N·target_x(r) ≤ rebate_x(input)` at index k + 1 ≤ l^2 (fast, §5.14(e)), the equity of (one t, result) at y is at most `allowance_x(i, j, k) + L·f − earned + tank/G^40`, which is the allowance at x with the counters after the step (N = stride if p is slow), and that is at most the allowance at y, as `target_y ≤ target_x` (§5.14(b)). §5.15(a) gives the waypoint. (d) Induction on the route, from (b), with (c): a prefix has no larger counters, a fast step has m ≤ u, and every cargo on the way is on B with at most T^30 tokens and volume at most 2·tank (§§4.11(b) and 4.12(f)). (e) Expanding target: `allowance = pot(x_0) + mass·proceeds + tank·(1/G^4 − 1/(2G^2)) + (u + runs)·tank/G^40`, with `u + runs ≤ G^9 + l^2 ≤ G^10` and `1/G^4 + 1/G^30 + 1/G^3 ≤ 1/(2G^2)`.

Status: definitions; (a)–(e) T1. Locator: OAI26lib, Execute/Stock.lean (Wallet.Sound.delta_le, Seal.stock); the file of Execute named after the source's checkpoints, which holds the structure of waypoints with Seal.capital, Seal.allowance, Seal.haze, Seal.allowance_zero, Seal.allowance_mono, Seal.allowance_step, Seal.haze_step, Seal.shortfall and Seal.haze_le; Execute/Run.lean (Seal.run, with the one-step lemma of the run) and Execute/Close.lean (Seal.seed).

*Needs:* §§0.6, 0.11, 0.17, 0.18, 0.20, 1.2, 2.5, 2.7, 4.11, 4.12, 5.13, 5.14 and 5.15.

**Checks.**

- *One fast step on the counters.* `allowance_x(i, j + m, k + 1) = allowance_x(i, j, k) − m·stride·target_x(r) + tank/G^40` and `haze(i, k + 1) = haze(i, k) + tank/G^60`: the allowance pays exactly the earned amount `N·target_x(r)` of §5.15(d), with N = m·stride, plus the fee tank/G^40, and a slow step adds `stride·L·resets(r) + tank/G^40`, which is L·f with f = stride·resets(r) plus the same fee.
- *The start.* `allowance_x(0, 0, 0) = capital` for every x, and `haze(0, 0) = tank/G^60 ≥ T^12/G^60 ≥ 1/T^400`, so the stocked bundle of (a) fits the haze of (b).

### 5.17 Redemption, the contradiction and the inventory theorem

Statements.

- **(a)** Let w be a sound wallet, b a bill, a a bundle of W on the source of the product of b's coupons such that a followed by b's target is available in w, and n ≤ l^2. Then `claim_w(b) ≤ claim_w(b retargeted at a) + weight(n)·delta_w(a, target b)`.
- **(b)** Let x be near the seal, with a gap of size 0 from w_(x_0) to w_x, holding c at (n, q, e, true) with n ≤ l^2, and let b be a bill of at most T^50 coupons whose target is in frame with ports the μ-image of c. Then `pot(x_0) + claim_(w_x)(b) − 2 ≤ q`.
- **(c)** Let x be near the seal, N ≤ T^30, and c a cargo on B with at most T^40 tokens and `N·lots ≤ c`. Some bill b of at most T^50 coupons whose target presents c has `N·proceeds_x(r) ≤ claim_(w_x)(b) + volume(c)/G^64 + 1`.
- **(d)** A seal of W for a book B and a threatening play of B cannot both exist.
- **(e)** *The inventory theorem.* For every palette P, every extra E for P and every wallet bank W for (P, E), the contract of (P, E) holds (§0.7(h)): for every finite set s of at most M tickets there are a table p and a height function h with Blanket(p), Cap(h) and Holds(E, p, h, q) for every ticket q ∈ s.

Route. (a) Ask substitution (§0.19(d)): `ask(a) ≤ ask(t) + diff(a, t) − wr(t) + we(t)` for the target t; so the numerators of the two claims differ by at most `L·(2·diff(a, t) − wr a − wr t + we a + we t) ≤ L·delta(a, t)`, and `L/(1 + disc) ≤ weight(n)` (§5.15(b)), delta ≥ 0. (b) As c is held with the hero clause, the target g of b has a free hero bundle a with `equity_x(n, a, g) ≤ q`. §1.2(h) files b retargeted at a (owned, at most `T^50 ≤ H/2` coupons, available with the dormant target): a state y with w_y = w_x and `pot(y) ≤ pot(x) − claim(b at a) + T^50/T^300`. The seal gives `pot(x_0) ≤ pot(y) + 1`. With (a) and bill(a) ≥ 0, `pot(x_0) + claim(b) ≤ equity_x(n, a, g) + 1 + T^50/T^300 ≤ q + 2`. (c) The batch bill of N copies of the sales of r and of the pad coupon of each token of `c ∸ N·lots` at its masked port (the palette accepts pads of volume at most M, §0.6(c)), with at most `N·2T + T^40 ≤ T^50` coupons. §1.2(f), with the fees: `claim ≥ Σ faces − (#coupons·dust + volume(c)/G^64)`. A pad coupon's ask is half the full value, its test reading the whole label or nothing according to the fair bit of the roll (§0.6(a)–(b)), so its face is at least `−2L·we ≥ −1/T^400` (§0.18(d)); and `T^50·dust + T^40/T^400 ≤ 1`. (d) Take a schedule (§4.12(f)) and run it to a waypoint (u, u, runs, x, last) (§5.16(b), (d)). x is near, as `(u + runs)·T^45 ≤ (G^9 + l^2)·T^45 ≤ T^200`, and holds last with the hero clause in force, as u > 0. (c) with N = mass ≤ T^15 and c = last (on B by §4.11(b), with at most T^30 tokens and `mass·lots ≤ last` by §4.12(f)), and (b) at the index runs ≤ l^2, give `pot(x_0) + mass·proceeds − volume(last)/G^64 − 3 ≤ allowance_x(u, u, runs) ≤ pot(x_0) + mass·proceeds − tank/G^3` (§5.16(e)). As `volume(last) = volume(start(u)) ≤ 2·tank`, this says `tank/G^3 ≤ 3 + 2·tank/G^64`, which is false for tank ≥ T^12. (e) By the reduction to books (§0.14(d)) it suffices that every book B is solved. If B is not, §0.17(d) gives a threatening play of B, and §2.7(e) a seal of W for B; (d) excludes both.

Status: (a)–(e) T1. Locator: OAI26lib, Execute/Face.lean (ask_pad, face_pad, Bill.recover, Wallet.Sound.batch, Near.collect), Execute/Redeem.lean (Near.redeem), Execute/Close.lean (Seal.deny) and Theorem.lean (Palette.inventory).

*Needs:* §§0.6, 0.7, 0.12, 0.14, 0.17, 0.18, 0.19, 0.20, 1.2, 2.5, 2.7, 4.11, 4.12, 5.13, 5.14, 5.15 and 5.16.

**Checks.**

- *An empty extra.* If E(m) is empty for some menu m, the one-ticket set {menu(m)} has no table, since Prices(E, m, p) asks `p ∈ convexHull(E(m)) = ∅`; so the contract of (P, E) fails, and (e) says that no wallet bank for (P, E) exists. The hypothesis of (e) is therefore not automatic; wallet banks are built in SimultaneousFeasibilityOfPricesPartIV from ready expeditions.
- *The final inequality.* At the witness scale, `tank ≥ T^12` with `T = M^J` and `G^3 = 2^92160`, so `tank/G^3 − 2·tank/G^64 ≥ tank/(2G^3)` exceeds 3 by an enormous margin; the contradiction of (d) needs only `tank > 6·G^3`.

**Comparison.** The first fundamental theorem of asset pricing (DiscreteTimeFinance §1.4: on a finite probability space, no arbitrage holds iff an equivalent martingale measure exists, through Stiemke's lemma) has a step of the same shape as the threat of an unsolved book (§0.17(d)), which (e) refutes, but (e) is not an instance of it: there is no probability space, filtration or martingale measure; the prices are tables on formal queries; the separation is that of ConvexAnalysisAndDuality §1.5, of a convex set from the open negative orthant; and the absence of a profitable play is derived from the bank through 1.1–5.16, not assumed. It is compared, not applied.

### Examples

A carry, which costs nothing; the decrement l^2 of the weight against rebate exchange; one fast step on the allowance; an empty extra, which admits no wallet bank.

### Dependencies

5.13 uses §§0.4, 0.9, 0.11, 0.14, 0.15, 0.17, 0.19, 0.20, 1.1, 2.5, 2.7 and 4.11. 5.14 uses §§0.7, 0.12, 0.17, 0.18, 0.20, 1.1, 1.2, 2.7, 3.8, 3.10, 4.11 and 5.13. 5.15 uses §§0.5, 0.9, 0.11, 0.12, 0.20, 1.1, 1.2, 2.5, 2.7 and 5.13. 5.16 uses §§0.6, 0.11, 0.17, 0.18, 0.20, 1.2, 2.5, 2.7, 4.11, 4.12, 5.13, 5.14 and 5.15. 5.17 uses §§0.6, 0.7, 0.12, 0.14, 0.17, 0.18, 0.19, 0.20, 1.2, 2.5, 2.7, 4.11, 4.12, 5.13, 5.14, 5.15 and 5.16.

## Comparison with the manuscript

OAI26TSF states Theorem 9.9 "Simultaneous feasibility" (p. 238, in Section 9.2) and proves it in Section 9.3 (pp. 242–260). The route above differs from that proof in these respects.

1. Theorem 9.9 holds once d is large enough, under hypotheses stated in prose; 5.17(e) holds for every scale and has one hypothesis, a wallet bank, which SimultaneousFeasibilityOfPricesPartIV builds from a ready expedition, in the section that family numbers 20.
2. The manuscript eliminates the heights by a minimax theorem over balanced weights (Definitions 9.17 and 9.18, pp. 242–243) and Farkas' lemma; here the argument starts from one threatening play (§0.17(d)).
3. The manuscript runs periods of geometrically increasing sizes, with ratio 1/(1 − δ); here the fast seed doubles, in at most J stages and at most l^2 fast batches (4.12).
4. Scores (Definition 9.25, p. 249) are kept stable there by a stack of levels and repeated successful openings; here bounded scores settle layer by layer (1.3, 2.5–2.7) into one seal of nearly minimal potential.
5. Marginal values (Definition 9.26, p. 257) are there increments over a random preliminary list (uniform multiplicities of the query types and a random sublist of the rebate batch), averaged over tiers and periods; here pre-quotes are averaged over random warm-ups (3.9, 3.10), with no tier or period.
6. The manuscript closes by its bound for several demands on one input (a hypothesis of Theorem 9.9, p. 241) and by one application of Theorem 8.40 "Successive tests" (p. 196) to the whole history (the conclusion of the proof, pp. 259–260); here the cash law of the bank (§0.12(d)) enters only in 1.2(b), and the proof closes by the near-minimality of the seal (5.17(b), (d)).
7. The loss on replacing actual tuples by targets (the discrepancy of Definition 9.23, p. 248) is 5.17(a); the manuscript's count of the coefficient against the discount δ becomes the weight `L − n·l^2 ≥ L/(1 + 1/l)` for n ≤ l^2 (5.15(b)).
8. Tiers and systems are averaged there; here a state has one wallet, and no tier or system occurs in Layers 1–5.
9. Missing copies are zero vectors charged by entropy there; here the start cargo, the deficit included, is stocked at credit G^3·vol, or at the primitive cost of a seed when that is smaller (4.11, 5.16(a)).

## Downstream consumers

- SimultaneousArithmeticRealizationPartV composes the inventory theorem (5.17(e)) with the wallet bank of a ready expedition built by SimultaneousFeasibilityOfPricesPartIV (in the section that family numbers 20); the result is the realization theorem through which the end goals named in the Summary are reached. In the source collection this is the one application of the inventory theorem (OAI26lib, lean/OAI/NumberTheory/EllipticRank/Gate/Curtain.lean and Gate/Audience.lean).

## Scope and ownership

This roadmap owns, in Layer 0 (sections whose home is the base part SimultaneousFeasibilityOfPrices, each naming the layer of that roadmap in which it belongs): grids, shapes, slot lists, contexts, clocks, queries, tables and catalogs (0.1); tokens, forks and the token catalog (0.2); the stitching of tests (0.21); the laws Invariant, LocalCore and Local (0.3); blocks, bundles and the prices full, diff, proj, rebate, minusK and minusI (0.4); scales (0.5); rolls, coupons, ask and palettes (0.6); the inventory contract (0.7); slot lists, bags and sums (0.8); Same blocks, piles, taps and rewiring (0.9); tapes, scenes, clamps and data processing (0.10); stamps, ports, wallets, availability and moves (0.11); production, execution, the twelve wallet laws and wallet banks (0.12); cabinets, books and the reduction to books (0.14); probes and atoms (0.15); excess, blending, baskets, plays, threats and the threat of an unsolved book (0.17); and the price lemmas at a sound wallet (0.18–0.20).

In Layers 1–5 it owns: plenty ports, preservation and gaps between wallets (1.1); claims, bids, owned bills, states of a wallet bank, their potential, forward balls, walks, filing, batches and the void bill (1.2); settling of a bounded score, with its general form on graded relations (1.3); peeling inside a ball (1.4); witnesses, readiness, values, calm probes and towers (2.5); tasks, feeding, print blocks, certified stamps and the minting of one layer (2.6); trimmed cabinets, the basic mask, splicing, seals and near states, with the theorem that every wallet bank has a seal for every book (2.7); alignment, pre-tables, pre-quotes and warm-ups (3.8); smoothing windows, with their general form (3.9); generators, scenes, fares, rays and the heated table (3.10); cargos, cargo routes, delivery, credit, the deficit and the burden, with the catalyst in its general form (4.11); seeds, gains, injections, dues and schedules (4.12); instructions, fusion, priced and covered instructions, carries, charges and batches (5.13); faces, proceeds, targets, rows and fast payoffs (5.14); free bundles, weights, equity, holdings and acts (5.15); waypoints and the run of a schedule (5.16); and redemption, the theorem that a seal and a threat exclude each other, and the inventory theorem (5.17).

It leaves to named roadmaps:

- reads, tests, Can, determination and the order on tests to PressureLawsAndTaggedPackets §1.6, and the calculus of that order to PressureLawsAndTaggedPacketsPartIV §1.1(o);
- the separation of a convex set from the open negative orthant by a probability vector to ConvexAnalysisAndDuality §1.5, alternatives for convex sets, in that roadmap's Layer 1;
- to SimultaneousFeasibilityOfPricesPartIII the expeditions, their stages and laws, and readiness of an expedition; to SimultaneousFeasibilityOfPricesPartIV the construction of the wallet bank of a ready expedition, in the section that family numbers 20;
- to SimultaneousArithmeticRealizationPartV the composition of the inventory theorem with that construction.

The contexts and tables of 0.1 are kept beside the flows of PressureLawsAndTaggedPackets §1.7, which have contexts and the same test reveals(s): a flow bundles its costs with its desks and obeys the flow laws of that roadmap's §1.8, while a table here is a bare real function on the queries of a catalog, carried along renamings between catalogs, with the laws of 0.3 stated apart from it.

The bank of a ready expedition is stated for an expedition in an environment, and an environment carries a number field (ActivationOfProjectedProducts, in the section that family numbers 1, clause (a)); no statement of this roadmap involves a number field, a height of a point or an L-function, and the inventory theorem holds for every palette, extra and wallet bank, whatever their origin.

The manuscript's own route to Theorem 9.9 (minimax over balanced weights with Farkas' lemma, periods of geometric sizes, scores kept by stacks of levels, averages over tiers) is compared above and not treated. The first fundamental theorem of asset pricing is DiscreteTimeFinance's, compared after 5.17 and not used.

## Exact supplier contracts

### From Mathlib

- `ZMod` (the residues R = ℤ/m of a grid), in 0.1.
- `pow_le_pow_right₀` (monotonicity of powers of a base at least 1), in 0.5.
- `Finset.expect` (the uniform average 𝔼 over a finite type, Mathlib/Algebra/BigOperators/Expect.lean), with `Finset.expect_product`, `Finset.abs_expect_le` and `Finset.expect_sub_distrib`, in 0.6, 0.17, 3.9 and 3.10; the ask of a coupon and the smoothed marginal of 3.9(c) are defined with it.
- `Finset.sum_range_sub` (telescoping sums), in 0.17(b) and in the shift and telescope steps of 3.9.
- `Finset.sum_le_card_nsmul` and `Finset.abs_sum_le_sum_abs`, in 0.8(c) and 2.5(c).
- `Multiset` and `Quotient` (bags of slots and piles), in 0.8 and 0.9; `Finset.card_biUnion_le` (the size of a finite union), in 0.14(c)–(d).
- `Convex.sum_mem` (convex combinations stay in a convex set), `Nat.ceil` and `Nat.ceil_lt_add_one` (rounding weights to multiplicities), in 0.17.
- `exists_lt_of_csInf_lt` and `csInf_le` (infima of sets of reals bounded below), in 1.2(e).
- Multisets with their truncated subtraction: `Multiset.count_sub`, `Multiset.card_nsmul`, `Multiset.induction`, `le_tsub_add` and `tsub_le_self`, in 3.9, 4.11 and 4.12.
- `convexHull`, in the clause of Prices (0.7(c)), in 0.17 and in the Check of 5.17.

### From Tau Ceti

Nothing is used from the pinned Tau Ceti. `LowerSemicontinuous.exists_add_mul_dist_le_and_lt_add_mul_dist` (TauCeti/Topology/MetricSpace/Ekeland.lean, Ekeland's variational principle) is compared with 1.3(b).

### From TauCetiRoadmap.PressureLawsAndTaggedPackets

- §1.6: ports with abelian groups of values; reads (a depth with an exact map or a probe label); tests as finite multisets of reads; pull-back, retiming and shifting of reads; "T determines f at depth d"; Can(T, r) and the order S ≤ T, with reflexivity, S ≤ S + T, the preservation of ≤ by pull-backs and the determination of a map by an exact read at every lower depth. Used in 0.1, 0.21, 0.3, 0.4, 0.7, 0.9 and 0.10, and assumed exactly as stated there.

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIV

- §1.1(o), the calculus of the order on tests: ≤ is transitive; 0 ≤ T; T ≤ S + T; S + T ≤ U if and only if S ≤ U and T ≤ U; shifts preserve ≤; ex(d, f) ≤ T if and only if T determines f at depth d, so ex(d, f) ≤ ex(e, f) for d ≤ e. Used in 0.21, 0.9 and 0.10.

### From TauCetiRoadmap.ConvexAnalysisAndDuality

- §1.5, *Alternatives for convex sets*, in that roadmap's Layer 1 on convex sets and cones: for a finite nonempty type ι and a convex set s ⊆ ι → ℝ containing no point all of whose coordinates are negative, some probability vector p (every p_i ≥ 0, Σ_i p_i = 1) has Σ_i p_i·x_i ≥ 0 for every x ∈ s; its route is from Mathlib `geometric_hahn_banach_open`. Used in 0.17(d)(i), with ι the trades of a book and s the set of excess vectors. The section also states the strict form for a compact convex set that avoids the closed negative orthant (from Mathlib `geometric_hahn_banach_compact_closed`), which no section here uses.

## References

- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, December 19, 2026 edition (repository openai/math, commit 25d68c0; machine-written, not refereed). Cited: Theorem 8.40 (p. 196); Section 9.2 with Theorem 9.9 (pp. 237–238) and the hypothesis on several demands on one input (p. 241); Section 9.3 (pp. 242–260) with Definitions 9.17 (p. 242), 9.18 (p. 243), 9.23 (p. 248), 9.25 (p. 249) and 9.26 (p. 257); Definition 8.3 (p. 168), in the Conventions.
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints (repository openai/math, commit 25d68c0, folders lean/OAI/NumberTheory/EllipticRank/Gems, EllipticRank/LEX and EllipticRank/Inv; machine-written, not refereed). Restated: Gems/Shape, Catalog, Token and Laws, LEX/Stitch, and Inv/Block, Bundle, Scale, Spacing, Palette, Contract, Wallet, Bank, Book, Filing, BookReduction, Probe and Atom with the files of Inv/API, Inv/Game, Inv/Price and Quote/Mix, Convex and Expect (Layer 0); Lock.lean and the files of Lock (Layers 1–2), Quote/Aligned, Masking, Mapped, Pre, Smooth, Window and Heat (Layer 3), the files of Route (Layer 4), the files of Execute (1.2 and Layer 5) and Theorem.lean (5.17(e)).
