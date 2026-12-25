# Roadmap: simultaneous feasibility of prices

**Summary.** The programme this roadmap serves ends in three results that the source collection's formal assemblies reach from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (ZerosOfEllipticLFunctions), the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing), and the Tate–Shafarevich group of an abelian variety over a number field is finite (TateShafarevichFiniteness). They are reached through the realization theorem of the planned roadmap SimultaneousArithmeticRealizationPartV, whose hypothesis is the *inventory theorem* of SimultaneousFeasibilityOfPricesPartII (for every palette, extra and wallet bank, the inventory contract holds), applied to the wallet bank of a ready expedition built in SimultaneousFeasibilityOfPricesPartIV. This roadmap, the first of the four parts, states the objects of both and proves the first steps toward the inventory theorem; no number field occurs in it.

It works over a *grid*: finitely many colours with nonnegative masses, a modulus m > 1 and a finite set of hidden repetitions. A *shape* is a finite set of coloured slots with signals the functions from the slots to ℤ/m; *tokens* are finite trees over a catalog of shapes, built by *forks* (isomorphisms of a product of shapes onto a kernel times an image). A *table* is an arbitrary real function on queries, each carrying a test in the sense of PressureLawsAndTaggedPackets, and *heights* are real functions on tokens. The *inventory contract* asks that every set of at most M *tickets* (laws on a menu of tokens, laws at a fork, honesty of a trade, near-additivity of a joint) be met by one table and one height function. A *wallet bank* is a predicate on wallets whose members obey twelve laws and can always peel, produce and execute.

The headline theorems:
- *Reduction to books.* For every palette P and extra E, if every book of P is solved for E, the contract of (P, E) holds.
- *The threat of an unsolved book.* If a book is not solved, some multiset of between T and 2T of its trades has total payoff exceeding its total height debt by at least its bulk divided by G², for every table that quotes the book and every capped height function.
- *Discrepancy through an execution.* If Execution(w, a, b, k, i, w′, alt, s) holds for wallets w, w′, alt and a stamp s, the discrepancy of the minted port against k ⊔ i at w′ is at most that of a against b at w, plus the risk of (b, k, i) at w, less twice the projection price of b at alt, plus G² times the sum of the errors of a, b, k, i and the fee of the volume of K × I.
- *Counting.* An injective homomorphism of shapes has, colour by colour, at least as many slots in its target as in its source; more generally, so does every injective map of signals that commutes with the colour projections (which keep the coordinates of one colour and set the others to zero), when the signals of each colour take values in a finite set with a marked element 0 and at least two elements.

PressureLawsAndTaggedPackets supplies reads, tests and the order on tests, and PressureLawsAndTaggedPacketsPartIV the calculus of that order. ConvexAnalysisAndDuality supplies the separation of a convex set that avoids the open negative orthant from that orthant by a probability vector, which produces the threat of an unsolved book. SimultaneousFeasibilityOfPricesPartII seals the wallet bank against every threat and so proves the inventory theorem.

## How to read the build

Layer 1 states the vocabulary and the inventory contract, with the stitching of tests; Layer 2 the bookkeeping of slot lists, Same blocks and tapes that every later layer and part calls; Layer 3 wallets, the twelve wallet laws and wallet banks; Layer 4 books, the reduction of the contract to books and the threat of an unsolved book; Layer 5 the price lemmas at a sound wallet. Layers 3 and 4 do not depend on each other, and Layer 5 needs Layers 2 and 3. The layers below number their sections by the family's numbering (Conventions), so their minor ids run from 1 to 21 across the layers.

## Conventions

- **Sources and status.**
  - OAI26TSF is the manuscript on Tate–Shafarevich groups, cited by printed numbers. OAI26lib is the collection's formal library at commit 25d68c0; its locators are paths and declaration names in plain type, abbreviated ER = lean/OAI/NumberTheory/EllipticRank, GM = ER/Gems, IV = ER/Inv, AP = IV/API, PR = IV/Price, GA = IV/Game and QU = IV/Quote. They are the library's names, not Lean names of this roadmap. Both texts are machine-written and unrefereed.
  - Every section carries a status. *T1*: the route written is complete from Mathlib, the cited sections and earlier sections. *T2*: the statement is exact and the route an outline. *definitions*: the section only defines. "Proved in the collection's Lean development" means that OAI26lib has a declaration with a closed term for the statement; nothing is built here. The library closes inequalities among the numbers of a scale by a tactic that displays none; every such inequality a route below uses is written out.
- **Formal statements.** `Suggested.lean` states the counting of slots by colour, 1.1(b) and 1.1(f), with the shapes and colour projections they need (1.1). The other headline theorems, the reduction to books (4.14(d)), the threat of an unsolved book (4.17(d)) and discrepancy through an execution (5.20(d)), are statements about tables, whose queries carry the tests of PressureLawsAndTaggedPackets §1.6; neither pinned library has those tests, and the module docstring of `Suggested.lean` names what each statement lacks. The separation of 4.16 is stated in Lean among the signatures of ConvexAnalysisAndDuality, with its §1.5.
- **Numbering.** The family and the consumers of this roadmap number its sections §1–§20, and here the minor id is that number; SimultaneousFeasibilityOfPricesPartII refers to the sections here that it uses by the ids 0.N of its Layer 0, N the minor id here (0.21 for 1.21; Scope and ownership, below):

  | Cited as | Here | Subject |
  | --- | --- | --- |
  | §§1–7 | 1.1–1.7 | grids, shapes, contexts, tables, catalogs; tokens; laws on tables; blocks and bundles; scales; coupons and palettes; the inventory contract |
  | §§8–10 | 2.8–2.10 | slot lists and sums; Same blocks and piles; tapes, scenes and data processing |
  | §§11–13 | 3.11–3.13 | wallets and availability; production, execution, the wallet laws and banks; the inventory theorem and the manuscript |
  | §§14–17 | 4.14–4.17 | books and the reduction to books; probes and atoms; separation from the negative orthant; the threat of an unsolved book |
  | §§18–20 | 5.18–5.20 | subadditivity and marginal bounds; substitution; discrepancy and risk |
  | — | 1.1(f) | counting with a finite alphabet for each colour |
  | — | 1.21 | stitching of tests |

  A citation "§n" or "§n(x)" of this roadmap, for n from 1 to 20, means the section with minor id n here and its clause (x); the clause letters are those the other parts cite. Section 1.21 stands between 1.2 and 1.3, where it is first used.
- **Tests.** Ports, reads, tests (finite multisets of reads), the relation Can(T, r), "T determines f at depth d", the order S ≤ T, pull-back t∘g along a map g, retiming and shifting are those of PressureLawsAndTaggedPackets §1.6; the calculus of ≤ (transitivity, 0 ≤ T, S + T ≤ U if and only if S ≤ U and T ≤ U, invariance under shifts, ex(d, f) ≤ T if and only if T determines f at depth d) is PressureLawsAndTaggedPacketsPartIV §1.1(o). ex(d, f) is the test with one exact read of f at depth d. A *mode* is none (cold) or a place; at none the ports are the dry ports, with no probe labels, so a cold test has exact reads only.
- **Sums and Same.** Σ_l f is the sum of f over the slots of a slot list l, size(l) its number of slots; A ~ B is the relation Same of 2.9(b).
- **Scales.** J, l, G, M, B, L and the derived numbers disc, slack, H, dust, fee, T, F, R are those of the scale of the palette in use (1.5). Every denominator in the definitions (1/l, 1/M, v/G, 1/H, v/G^64) is a positive number of the scale.
- **Junk values.** In loss (3.12(a)), n − 2 is subtraction of natural numbers; loss is used with n ≥ 2 only. copies(A, 0) is the empty product, ~ nil. The maximum over the empty family of argument depths of a fork is 0.
- **Two banks.** "Bank" is the wallet bank of 3.12(e), a structure carrying data. The bank of an arena of the activation-inequality family of the same collection (the planned roadmap ActivationOfProjectedProducts and its parts) is an unrelated inequality on arenas, and the bank of OAI26TSF Definition 8.3 (p. 168) is a finite set of multiplier labels; neither occurs here.
- **Names used elsewhere.** Stamps, tapes, menus, tickets, books, tolls, bills and the predicate Has are defined here (1.7, 2.10, 3.11, 4.14) and mean only that; PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartII and PressureLawsAndTaggedPacketsPartXI use some of these words for other objects (among them tickets that are exact tests at the archimedean places, tapes of extras or of shots, menus of cards, tolls of inner data and stamps of maps), none of which occurs here.
- **Witnesses of the conventions.**
  - *A scale exists.* J = l = 2^30, L = l^32 = 2^960, G = L^32 = 2^30720, M = G^64 = 2^1966080 and B = 1 satisfy every inequality of 1.5(a), M ≤ 2^J because 1966080 ≤ 2^30 = 1073741824. With J = 10^6 there is no scale, whatever l: M ≥ G^64 ≥ L^2048 ≥ l^65536 ≥ J^65536, and 65536·log₂(10^6) ≈ 1.3·10^6 > 10^6, so M > 2^J.
  - *The fair bit.* The roll Ω = {0, 1} with β the identity has 2·E_t f(β t) = f(0) + f(1). The roll Ω = {0, 1, 2} with β(t) = 1 for t = 0 and 0 otherwise is not fair: for f the indicator of 1 the left side is 2/3 and the right side 1.
  - *Signs.* diff(x, y) reads the label of x minus that of y; it is symmetric for Invariant tables (2.9(e)). rebate is cold minus hot: Σ_v wt(v)·(cold cost − cost at v), nonnegative at a sound wallet (5.20(b)). The image blueprint has starts −1 and its read at depth 0, the kernel blueprint starts 0 and its read at depth 1 (3.12(a)).

## Layer 1: shapes, tokens, tables and the inventory contract

The vocabulary in which the inventory theorem and the bank of a ready expedition are stated: grids and shapes with the counting of slots by colour, contexts and tables, catalogs and tokens, the stitching of tests, the laws on tables, blocks and bundles with their prices, the tower of scales, coupons and palettes, and the inventory contract.

### 1.1 Grids, shapes, contexts, clocks, tables and catalogs

(a) *Grids and shapes.* A *grid* consists of a finite type C of *colours* with *masses* mass(c) ≥ 0, a *modulus* m > 1 and a finite type Rep of *hidden repetitions*; put R = ℤ/m and 𝕜 = (C → ℤ), a commutative ring under pointwise operations. A *shape* α consists of a finite type of *slots*, a colour cell(s) for each slot s, an abelian group Sig(α) of *signals* with a 𝕜-module structure, and an additive bijection coord : Sig(α) → (slots → R) with coord(r·x)(s) = r(cell s)·coord(x)(s) for r ∈ 𝕜. Its *labels* are Label(α) = (Rep → Sig(α)). Hom(α, β) is the set of 𝕜-linear maps Sig(α) → Sig(β) and Iso(α, β) the 𝕜-linear bijections. The *standard shape* of a finite coloured type S has Sig = Π_(s ∈ S) R, r ∈ 𝕜 acting at s by multiplication by r(cell s); the *empty shape* is the standard shape of the empty type. Shapes have products α × β (slots the disjoint union, signals pairs) and, over a finite index type, indexed products Π_i α_i (slots the dependent sum, signals families). The *volume* is vol(α) = Σ_s mass(cell s). A *code* is a natural number n with a colouring of Fin n, and its shape is the standard shape.
- vol(α) ≥ 0; vol(α × β) = vol(α) + vol(β); vol(Π_i α_i) = Σ_i vol(α_i); the empty shape has volume 0.
- A bijection e from the slots of α to those of β with cell(e(s)) = cell(s) for all s gives an isomorphism α → β (the signal whose coordinates are transported along e) and vol(α) = vol(β).
- Every shape is isomorphic to the shape of its code (an enumeration of its slots with their colours), of the same volume.

Lean: `Shape`, a shape over a type of colours C and a modulus m; only the colours and the modulus of the grid enter it.

(b) *Counting.* If f ∈ Hom(α, β) is injective, then for every colour c the number of slots of α of colour c is at most the number of slots of β of colour c. Hence isomorphic shapes have a colour-preserving bijection of slots, and equal volumes. Lean: `Shape.card_cell_le_of_injective`, for any type of colours and any modulus m > 1.

(c) *Slot lists and contexts.* A *slot list* l over a type W is a finite index type I with a map I → W; size(l) = #I; All(l, φ) means that φ holds at every slot of l; l is mapped along maps W → W′; single(w) has one slot w, nil none; the juxtaposition l ⊔ l′ has indices I ⊔ I′, and the indexed juxtaposition of a finite family has the dependent sum as indices. For a family of types α(w), w ∈ W (the *alphabets*), a *context* c is a slot list with a type Ω_c of *symbols* and a bijection Ω_c ≃ Π_i α(slot i); sym_i : Ω_c → α(slot i) is the i-th coordinate, and for starts s : I → ℝ, reveals(s) = Σ_i ex(s_i, sym_i), a test on Ω_c. Single, juxtaposed (symbols the product) and indexed contexts (symbols the product over the index) are contexts. A *renaming* from alphabets α over W to alphabets β over W′ is a map ρ : W → W′ with bijections α(w) ≃ β(ρ(w)); it transports contexts (same symbols, slots renamed) and queries.

(d) *Clocks, queries and tables.* A *clock* K is a finite type V of *places* with real *weights* wt(v) and ports for each place. A *query* (c, v, s, t) is a context c, a mode v, starts s and a test t on Ω_c at the ports of v. A *table* p, for alphabets α and a clock K, is any real function on queries; no law is assumed. Put ent_p(c, f) = p(c, none, 0, ex(1, f)) for a map f on Ω_c, and rate_p(w) = ent_p(single w, id).

(e) *Catalogs.* A *catalog* over a grid consists of a type of *keys* with a shape shape(k) for each key k, and a type of *auxiliaries* a, each with a finite nonempty alphabet. Its slots are key(k), with alphabet Label(shape k), and aux(a), with the alphabet of a. For a slot list l of keys, the *bundle shape* of l is Π_i shape(l(i)), and the *lot* of l is the context with slots key(l(i)) and symbols the labels of the bundle shape, the i-th symbol of x being r ↦ x(r)(i).

(f) *Counting with a finite alphabet for each colour.* Let C be a set of colours and, for each colour c, A_c a finite set with a marked element 0 and at least two elements (a finite abelian group with at least two elements, for instance; no operation on A_c is used). For a finite set S with a colouring put Sig_A(S) = Π_(s ∈ S) A_(colour s), and let e_c : Sig_A(S) → Sig_A(S) keep the coordinates of colour c and set the others to 0. If F : Sig_A(S) → Sig_A(S′) is injective and F∘e_c = e_c∘F for every colour c (F is any map), then S has at most as many elements of colour c as S′, for every c. If F is bijective, S and S′ have a colour-preserving bijection, and hence equal volumes for every choice of masses. Statement (b) is the case A_c = R for every c: for f ∈ Hom(α, β), read through coord, the indicator of c in 𝕜 acts as e_c, so 𝕜-linearity gives f∘e_c = e_c∘f. Lean: `colourProj` (the projection e_c) and `card_colour_le_of_injective`, for any type of colours.

Comparison. A context of a flow in PressureLawsAndTaggedPackets §1.7 is the case where W is the set of desks of the flow and α(w) the symbol set of the desk w, and reveals is then that section's reveals; with a table in the role of the cost of a flow, ent_p is that section's ent. A table is not asked to satisfy the flow laws of PressureLawsAndTaggedPackets §1.8: the laws this roadmap puts on tables are those of 1.3.

Route.
- (a) Finite sums over the slots; the volume of an indexed product is a sum over a dependent sum; transport of coordinates along e is 𝕜-linear because e preserves colours.
- (b) (T1) Let r ∈ 𝕜 be the indicator of c and, for x a function from the colour-c slots of α to R, let input(x) be the signal with these coordinates and 0 elsewhere. Then r·input(x) = input(x), so f(input(x)) = r·f(input(x)) has nonzero coordinates only on colour-c slots of β; x ↦ (those coordinates of f(input x)) is injective because f is. Counting functions into R (Mathlib `Nat.card_fun`), m^a ≤ m^b with m > 1 gives a ≤ b. For an isomorphism apply this to it and to its inverse, choose a bijection colour by colour and assemble them (Mathlib `Equiv.ofFiberEquiv`, `Equiv.ofFiberEquiv_map`).
- (f) (T1) F maps the image of e_c on Sig_A(S), which has |A_c|^a elements (a the number of elements of S of colour c), into the image of e_c on Sig_A(S′), which has |A_c|^b elements, since F(e_c(x)) = e_c(F(x)); injectivity gives |A_c|^a ≤ |A_c|^b, so a ≤ b as |A_c| ≥ 2. A bijective F has an inverse that also commutes with every e_c; conclude as in (b).

*Needs:* PressureLawsAndTaggedPackets §1.6; Mathlib `ZMod`, `finsum`, `Nat.card_fun`, `Equiv.ofFiberEquiv`.

Locators: OAI26lib GM/Shape.lean (Grid, Shape, Shape.Label, Shape.Hom, Shape.Iso, Shape.of, Shape.empty, Shape.prod, Shape.pi, Shape.vol, Shape.vol_nonneg, Shape.vol_prod, Shape.vol_pi, Shape.vol_eq, Shape.iso, Shape.Code, Shape.codeIso, Shape.card_le, Shape.relabel_of_iso, Shape.vol_eq_of_iso); GM/Catalog.lean (SlotList, Ctx, Ctx.sym, Ctx.reveals, Ctx.single, Ctx.prod, Ctx.pi, Clock, Query, Db, Db.ent, Db.rate, Rename, Catalog, SlotList.bundle, SlotList.lot); proved in the collection's Lean development. (f) has no counterpart in OAI26lib; OAI26TSF Definition 9.8 (p. 237) lets the wire symbols of each type lie in a finite module over a finite commutative ring.

*Status:* definitions; (b) T1; (f) and the facts of (a) T1.

**Checks.**
- *Two slots into one.* α with two slots of colour c and β with one: Sig(α) has m² elements and Sig(β) has m, and m² > m for m > 1, so no f ∈ Hom(α, β) is injective; the flip of the two slots of α is an isomorphism α → α of the same volume.
- *(f) needs two elements.* With A_c = {0}, S two elements of colour c and S′ one, the unique map Sig_A(S) → Sig_A(S′) is injective and commutes with e_c, yet 2 > 1.
- *(f) needs the colour projections.* With A_c = A_c′ = ℤ/2, S one element of colour c and S′ one element of colour c′ ≠ c, the identity of ℤ/2 is a bijection Sig_A(S) → Sig_A(S′), but S has one element of colour c and S′ none; it does not commute with e_c, which is the identity on Sig_A(S) and 0 on Sig_A(S′).
- *Volume of a code.* With mass(c) = 1 and mass(c′) = 2, the code (2, (c, c′)) has volume 3, as has every shape with one slot of each colour.
- *(b) needs m > 1.* Outside a grid, for m = 1, every signal group is trivial, so the zero map from a shape with two slots of colour c to the empty shape is injective, and 2 > 0.

### 1.2 Tokens and forks

Let C be a catalog.

(a) *Tokens* are finite trees. For each key k there is a token seed(k), of shape shape(k). A *fork* f consists of a natural number n, tokens a_1, …, a_n (its *arguments*), codes K and I, and an isomorphism e from the bundle shape of (a_1, …, a_n) onto K × I; it has two tokens child(f, b), b ∈ {kernel, image}: the *kernel* f.k, of shape K, and the *image* f.i, of shape I. The map sending seed(k) to k and child(f, b) to (f, b) is a bijection from the tokens onto the disjoint union of the keys and the pairs (fork, b). So child(f, b) = child(f′, b′) forces f = f′ and b = b′, and no child is a seed. Tokens admit induction and recursion: a property of all seeds, inherited by child(f, b) from the arguments of f, holds for every token.

(b) depth(seed(k)) = 0 and depth(child(f, b)) = 1 + max_j depth(a_j). Fits_m(seed(k)) means vol(shape k) ≤ m; Fits_m(child(f, b)) means n ≤ m, vol(bundle shape of f) ≤ m and Fits_m(a_j) for every j; a fork fits when its children do, and its depth is that of its children, 1 + max_j depth(a_j). Facts: Fits_m(t) gives vol(t) ≤ m; the volume of the bundle shape of f is vol(K) + vol(I), at least the volume of each child.

(c) The *token catalog* C^tok has the tokens as keys, each with its shape, and the auxiliaries of C. The renaming *offer* from C to C^tok sends key(k) to key(seed(k)) and aux(a) to aux(a), with identity alphabets. For a fork f, proj_f ∈ Hom(bundle shape of f, I) is the second projection after e, and inc_f ∈ Hom(K, bundle shape of f) is e⁻¹ after the first inclusion.

Route (T1). The volume of the bundle shape is vol(K) + vol(I) by 1.1(a)–(b) through e; Fits_m(t) gives vol(t) ≤ m by induction on tokens, a seed directly and a child through the volume of the bundle shape.

*Needs:* §1.1.

Locators: OAI26lib GM/Token.lean (Catalog.Tok, Catalog.Tok.seed, Catalog.Fork, Catalog.Fork.child, Catalog.Tok.view, Catalog.Tok.unroll, Catalog.Tok.induction, Catalog.Tok.fold, Catalog.Tok.depth, Catalog.Fork.depth, Catalog.Fork.depth_child, Catalog.Tok.Fits, Catalog.Fork.Fits, Catalog.Fork.vol, Catalog.Fork.vol_child_le, Catalog.Tok.Fits.vol, Catalog.tokens, Catalog.offer, Catalog.Fork.proj, Catalog.Fork.inc); proved in the collection's Lean development. OAI26TSF: expressions on wires, Definition 9.11 (p. 238).

*Status:* definitions and T1.

**Checks.**
- *A fork without arguments.* For n = 0 the bundle shape is the empty product, so K × I is isomorphic to the empty shape and K, I are codes of length 0; the two children have depth 1, volume 0 and fit every m ≥ 0.
- *Depth is a maximum.* A fork whose two arguments are children of depth 1 has children of depth 2; the variant 1 + Σ_j depth(a_j) would give 3.

### 1.21 Stitching of tests

This section belongs in ActivationOfProjectedProducts Layer 2: that planned roadmap, the first part of the activation-inequality family of the same collection, states stitching in its 2.3(d) for an exact second test, together with the stitch inequality for the costs of a kit. Here the second test may be any test at any ports; every second test with which 1.3, 2.10(c)–(e) and Layer 5 stitch has exact reads only, and the stitching of ⊔ in 2.10(a), stated for second tapes at any ports, is applied only with cold second tapes, so that section covers every use in this roadmap. Clauses (d) and (f), which it does not state, follow from the definition.

Let Ω be a type, X a test on Ω at ports P (probe reads allowed) and Y a test on Ω at ports Q. The tests *stitched from X and Y* form the least family of tests on Ω at ports P that
- contains the one-read test (d + e, ℓ, f) whenever Can(X, (d, ℓ, f)) holds and ex(e, f) ≤ Y (the read (d, ℓ, f) of the map f, exact or with probe label ℓ, made by X, its depth raised by the depth e at which Y determines f);
- contains 0;
- is closed under sums, and under passing from a member T to every test U ≤ T.

**Statement.**
- (a) If T is stitched from X and Y, X ≤ X′ and Y ≤ Y′, then T is stitched from X′ and Y′.
- (b) If T is stitched from X and Y and g : Ω′ → Ω is a map, then T∘g is stitched from X∘g and Y∘g.
- (c) If T is stitched from X and Y, then T shifted by d + e is stitched from X shifted by d and Y shifted by e.
- (d) If ex(d, f) ≤ X, ex(e, f) ≤ Y and s ≤ d + e, then ex(s, f) is stitched from X and Y.
- (e) A finite sum of tests stitched from X and Y is stitched from them, and a test each of whose reads, as a one-read test, is stitched from them is stitched from them.
- (f) If T ≤ X and ex(0, f_r) ≤ Y for every read r of T, f_r the map of r, then T is stitched from X and Y.

Route (T1). Each clause by induction on the family. (a) Can(X, r) means {r} ≤ X, so X ≤ X′ gives Can(X′, r) by transitivity, and ex(e, f) ≤ Y ≤ Y′. (b) Pull-backs preserve Can and ≤ (PressureLawsAndTaggedPackets §1.6). (c) Shifts preserve Can and ≤, and (d + d′) + (e + e′) = (d + e) + (d′ + e′). (d) The generator (d + e, exact, f) and ex(s, f) ≤ ex(d + e, f) for s ≤ d + e. (e) Closure under sums, and a test is the sum of its one-read tests. (f) Each read r of T gives the generator of depth depth(r) + 0, and (e).

*Needs:* PressureLawsAndTaggedPackets §1.6; PressureLawsAndTaggedPacketsPartIV §1.1.

Locators: OAI26lib ER/LEX/Stitch.lean (Test.Stitch, Test.Stitch.up, Test.Stitch.pull, Test.Stitch.shift, Test.Stitch.tap, Test.Stitch.sum, Test.Stitch.of_mem, Test.Stitch.left); proved in the collection's Lean development.

*Status:* definitions and T1.

**Checks.**
- *Depths add, and no more.* On Ω = {0, 1} with dry ports, X = ex(a, id) and Y = ex(b, id): ex(a + b, id) is stitched from X and Y by (d). ex(a + b + 1, id) is not: X determines a non-constant map only at depths ≤ a and Y only at depths ≤ b, so every generator with a non-constant map has depth ≤ a + b; a finite sum of generators has, at depths ≥ a + b + 1, exact reads of constant maps only, which do not separate 0 from 1, so it is not ≥ ex(a + b + 1, id).

### 1.3 Laws on tables

Let p be a table for alphabets α and a clock K.

(a) A *reindexing* of a context c to a context d is a pair of bijections a : I_c → I_d and b : Ω_c → Ω_d with slot_c(i) = slot_d(a(i)) and sym_(a(i))(b(x)) = sym_i(x) for all i and x.

(b) *Invariant(p)*: if reveals(s) + t ≤ reveals(s′) + t′ then p(c, v, s, t) ≤ p(c, v, s′, t′); and p(c, v, s∘a, t∘b) = p(d, v, s, t) for every reindexing (a, b) of c to d.

(c) *LocalCore(p, c)*: p(c, v, 0, 0) = 0 at every mode v; if reveals(s) + t is stitched (1.21) from reveals(u) + a, a test at the mode v, and reveals(r) + b, a cold test, then p(c, v, s, t) ≤ p(c, v, u, a) + p(c, none, r, b); and for k ≥ 0 and a cold test t, p(c, none, k·s, t retimed by k) = k·p(c, none, s, t), where retiming by k multiplies every depth by k.

(d) *Local(p, c, err)*: LocalCore(p, c), and p(c, none, s, 0) ≤ Σ_i s_i·rate_p(slot i) + err whenever |s_i| ≤ 1 for all i.

*Needs:* §§1.1 and 1.21.

Locators: OAI26lib GM/Laws.lean (Ctx.Reindex, Db.Invariant, Db.LocalCore, Db.Local).

*Status:* definitions.

**Checks.**
- *The zero table.* p = 0 is Invariant, LocalCore at every context, and Local(p, c, err) for every err ≥ 0; the constant table 1 is Invariant but violates p(c, v, 0, 0) = 0.
- *Cold scaling at k = 0.* For Invariant p with the zero law, p(c, none, 0, t retimed by 0) = 0 for every cold test t: the retimed test has exact reads at depth 0 only, which reveals(0) determines, so reveals(0) + (t retimed by 0) and reveals(0) are each ≤ the other. The scaling law at k = 0 therefore adds nothing to the zero law.

### 1.4 Blocks, bundles and their prices

(a) *Blocks.* A *block* A is a context A.c with starts A.s and a test A.t (a query without its mode); for a table p and a block at the ports of v, cost_p(v, A) = p(A.c, v, A.s, A.t). Blocks are renamed with their contexts. A ⊔ B has the juxtaposed context, the joined starts and the test A.t∘pr₁ + B.t∘pr₂; Π_i A_i over a finite index has the indexed context, the joined starts and the test Σ_i A_i.t∘pr_i; noop(c) = (c, 0, 0); nil is the noop of the empty context; copies(A, n) is Π over Fin n of A.

(b) *Bundles.* A *bundle* x of a catalog on a shape α is a slot list x.l of keys with an isomorphism coords from α onto the bundle shape of x.l. Its context x.ctx has the slots key(x.l(j)) and symbols Label(α), the j-th symbol of u being r ↦ coords(u(r))(j). Operations: turn by an isomorphism e : α → β (same list, coordinates through e⁻¹); single(k) on shape(k); x ⊔ y on α × β; Π_i x_i on Π_i α_i; nil on the empty shape; fuse(b) on (Π_j K_j) × (Π_j I_j) for bundles b_j on K_j × I_j; stub(a) on α × (empty shape) for a on α, the signal x going to (x, 0). For f on Label(α), read(x, d, f) = (x.ctx, 0, ex(d, f)); for x on K × I, proj(x, s, d) = (x.ctx, all starts s, ex(d, I-component of the label)). The *input* of a fork f is the bundle of its arguments on K × I through e.
- vol(α) = Σ_j vol(shape(x.l(j))) for a bundle x on α.

(c) *Prices from a table p.* For bundles x, y on α: full_p(x) = ent_p(x.ctx, id); diff_p(x, y) = ent_p((x ⊔ y).ctx, label of x minus label of y), with two separate occurrences of the slots even when x = y. For x on K × I, k on K and i on I: proj_p(x) = cost_p(none, proj(x, 0, 1)); rebate_p(B, x) = Σ_v wt(v)·(cost_p(none, proj(x, 0, B)) − cost_p(v, proj(x, 0, B))); minusK_p(x, k) = ent_p((x ⊔ k).ctx, u_x − (u_k, 0)); minusI_p(i, x) = ent_p((i ⊔ x).ctx, u_i − (I-component of u_x)), where u_x is the label of x.

Comparison. If LocalCore(p, x.ctx) holds and B ≥ 0, cold scaling with k = B gives cost_p(none, proj(x, 0, B)) = B·ent_p(x.ctx, I-component); so rebate_p(B, x) is, with p in the role of the costs, the rebate of PressureLawsAndTaggedPackets §1.7 of the request with depth B at every place, for the map "I-component of the label".

*Needs:* §§1.1, 1.2 and 1.3.

Locators: OAI26lib IV/Block.lean (Block, Db.cost, Block.map, Block.prod, Block.pi, Block.noop, Block.nil); IV/Bundle.lean (Bundle, Bundle.vol, Bundle.ctx, Bundle.turn, Bundle.single, Bundle.prod, Bundle.pi, Bundle.nil, Bundle.read, Bundle.proj, Db.full, Db.diff, Db.proj, Db.rebate, Db.minusK, Db.minusI); IV/Bank.lean (Bundle.fuse, Block.copies); AP/Empty.lean (Bundle.stub); IV/Contract.lean (Catalog.Fork.input).

*Status:* definitions.

**Checks.**
- *Two occurrences in diff.* The context of diff(x, x) has 2·size(x.l) slots, and its read is the difference of the labels of two separate copies. The one-occurrence variant reads u − u = 0, a constant map, whose cost is 0 for an Invariant table with the zero law (2.9(d), used by this Check only); at a sound wallet 5.19(b) (used by this Check only) gives diff(x, y) ≥ wr(y) − we(y), which that variant violates as soon as the rate of y exceeds its error.

### 1.5 The tower of scales

(a) A *scale* consists of natural numbers J, l, G, M and reals B, L with 10^6 ≤ J ≤ l, l^32 ≤ L, L^32 ≤ G, G^64 ≤ M ≤ 2^J and 1 ≤ B ≤ l. Put disc = 1/l; slack(v) = 1/M + v/G; H = M^(J^4); dust = 1/H; fee(v) = dust + v/G^64; T = M^J, F = T^J and R = F^J, so H = R^J. T, F and R are the working scales of SimultaneousFeasibilityOfPricesPartII.

(b) *Consequences.* 1 ≤ B ≤ l ≤ L ≤ G ≤ G^3 ≤ M; each of l, L, G, M is at least 10^6; M ≥ 2; T ≥ M^(10^6), F ≥ T^(10^6), R ≥ F^(10^6) and H ≥ R^(10^6); H, M, L and B are positive; dust ≥ 0, and fee(v) ≥ 0 for v ≥ 0.

Route (T1). l ≥ J ≥ 10^6 ≥ 1, so L ≥ l^32 ≥ l, G ≥ L^32 ≥ L and M ≥ G^64 ≥ G^3, all at least 10^6. A base at least 1 raised to an exponent J ≥ 10^6 is at least its 10^6-th power, which gives the bounds on T, F, R and H. H = M^(J^4) = (((M^J)^J)^J)^J = R^J.

*Needs:* Mathlib `pow_le_pow_right₀`.

Locators: OAI26lib IV/Scale.lean (Scale, Scale.disc, Scale.slack, Scale.H, Scale.dust, Scale.fee); IV/Spacing.lean (Scale.T, Scale.F, Scale.R, Scale.H_eq, Scale.grain, Scale.H_pos, Scale.M_pos, Scale.L_pos, Scale.B_pos); proved in the collection's Lean development. OAI26TSF Section 9.2 (p. 237) fixes M = exp(d^0.001), L = e_16, δ = 1/e_15 and lets d → ∞; a scale replaces that choice (3.13).

*Status:* definitions and T1.

**Checks.**
- *A scale exists, and J = 10^6 admits none:* the witness of the Conventions.
- *H = R^J.* For M = 2 and J = 2 (outside a scale, as a check of the exponents): T = 4, F = 16, R = 256, R^J = 65536 = 2^16 = M^(J^4).

### 1.6 Rolls, coupons and palettes

(a) A *roll* is a finite nonempty type Ω_r with a *fair bit* β : Ω_r → {0, 1}: 2·E_t f(β(t)) = f(0) + f(1) for every f : {0, 1} → ℝ, E_t the uniform average.

(b) A *coupon* d (the manuscript's demand) for a catalog C and a roll consists of shapes src and fog, a bundle noise of C on fog, for each t ∈ Ω_r a shape dst(t) and test_t ∈ Hom(src × fog, dst(t)), and a real S. Products of coupons are taken coordinatewise, with S summed. The *padding coupon* pad(α) has src = dst = α, the empty fog with the empty noise, test_t the first projection when β(t) = 1 and 0 otherwise, and S = 0. For a renaming ρ of C into a catalog W, a table p on W and a bundle x of W on src, ask(d, ρ, p, x) = E_t ent_p(x.ctx ⊔ ρ(noise context), u ↦ (r ↦ test_t(u_x(r), u_noise(r)))).

(c) A *palette* P consists of a grid, a catalog C, a clock K, a scale, a primitive rate(a) and cost(a) for each slot a of C, a roll and a predicate *accept* on coupons, such that: accept(pad(α)) whenever vol(α) ≤ M; wt(v) ≥ 0 for every place and Σ_v wt(v) ≤ l; vol(shape k) ≤ M for every key; 0 ≤ rate(a) ≤ M^4 and 0 ≤ cost(a) ≤ M^4; for every shape α with vol(α) ≤ M some key k has shape(k) isomorphic to α and rate = cost = 0 at key(k); and an accepted coupon has vol(src) ≤ M, at most M noise keys and |S| ≤ M^5.

*Needs:* §§1.1, 1.4 and 1.5; Mathlib `Finset.expect`.

Locators: OAI26lib IV/Palette.lean (Roll, Coupon, Coupon.pi, Coupon.pad, Coupon.ask, Palette).

*Status:* definitions.

**Checks.**
- *Fairness:* the witness of the Conventions.
- *Padding.* For pad(α), test_t is the first projection α × (empty shape) → α when β(t) = 1 and 0 when β(t) = 0; by fairness, 2·E_t g(test_t) = g(first projection) + g(0) for every real function g of the map, so on average the two maps have weight 1/2 each; with S = 0 the padding coupon carries no cash value.

### 1.7 The inventory contract

Fix a palette P. In this section a *table* is a table on C^tok with the clock K, and *heights* are real functions on tokens; rkey_p(t) = rate_p(key t).

(a) A token t is *good* if Fits_M(t) and depth(t) ≤ J; a fork is good likewise (Fits_M and depth ≤ J). A *good lot* is a slot list of at most M good tokens. A *menu* is a finite set of at most M good tokens. An *extra* E assigns to each menu a set of tables. A slot list of slots of C^tok *fits* a menu m if it has at most M^5 slots and each of its key slots is a token of m or a seed. Clamp(A, d) means that every start of the block A has absolute value at most d and every read of its test has depth at most d.

(b) *Blanket(p)*: Invariant(p); |cost_p(v, A)| ≤ d·M^20 for every mode v, block A and d ≥ 0 with Clamp(A, d); and |rate_p(offer(a)) − rate(a)| ≤ 1/M for every slot a of C.

(c) *Prices(E, m, p)*, for a menu m: Local(p, c, 1/M) for every context c whose slot list fits m; for t ∈ m, rkey_p(t) ≤ vol(t) and diff_p(single t, single t) ≤ rkey_p(t) + slack(vol t); and p ∈ convexHull(E(m)).

(d) *Cut(p, f)*, for a fork f with bundle shape of volume vol(f): |proj_p(input f) − rkey_p(f.i)| ≤ 1/M; |Σ_j rkey_p(a_j) − rkey_p(f.k) − rkey_p(f.i)| ≤ 1/M; minusK_p(input f, single f.k) ≤ Σ_j rkey_p(a_j) + slack(vol f); minusI_p(single f.i, input f) ≤ rkey_p(f.i) + slack(vol f).

(e) *Trades.* reset(x, y), for bundles x, y of tokens on one shape whose lists are good lots; split(f, earn), for a good fork f and earn ∈ {no, yes}; cash(d, x), for an accepted coupon d and a bundle x on d.src whose list is a good lot. Their *inputs* are x.l, the arguments of f, and x.l; their *outputs* are y.l, the list (f.k, f.i), and nothing. The *payout* is 1 − disc for a split with earn = yes and 1 otherwise. The *payoff* of a trade at p is −L·(2·diff_p(x, y) − Σ_x rkey_p − Σ_y rkey_p) for a reset; 0 for a split without earn and rebate_p(B, input f) with earn; and (L·Σ_x rkey_p − 2L·ask(d, offer, p, x) − S)/(1 + disc) for cash. The volume vol(t) of a trade is the sum of the volumes of its input tokens. Honest(p, h, t): payout(t)·Σ_(output) h + payoff_p(t) ≤ Σ_(input) h + slack(vol t).

(f) *Cap(h)*: 0 ≤ h(t) ≤ G^3·vol(t) for every token t, and h(seed k) ≤ cost(key k) for every key.

(g) A *joint* is a mode v and a slot list of at most M blocks of C^tok at the ports of v, each with Clamp(·, M) and good key slots, whose product has at most M^5 slots. Adds(p, j): |cost_p(v, Π blocks) − Σ_(blocks) cost_p(v, ·)| ≤ 1/M.

(h) *Tickets* are menu(m) for a menu, cut(f) for a good fork, trade(t) for a trade and add(j) for a joint; Holds(E, p, h, ·) is Prices(E, m, p), Cut(p, f), Honest(p, h, t) and Adds(p, j) respectively. The *contract* of (P, E) holds if for every finite set s of at most M tickets there are a table p and heights h, depending on s, with Blanket(p), Cap(h) and Holds(E, p, h, q) for every q ∈ s.

*Needs:* §§1.1–1.6; Mathlib `convexHull`.

Locators: OAI26lib IV/Contract.lean (Block.Clamp, Db.rkey, Palette.Table, Palette.Good, Palette.GoodFork, Palette.GoodLot, Palette.Menu, Palette.Extra, Palette.Menu.fits, Palette.Blanket, Palette.Prices, Palette.Cut, Palette.Trade, Palette.Trade.input, Palette.Trade.output, Palette.Trade.payout, Palette.Trade.payoff, Palette.Trade.vol, Palette.Trade.Honest, Palette.Cap, Palette.Joint, Palette.Ticket, Palette.Joint.Adds, Palette.Holds, Palette.Contract). OAI26TSF: Theorem 9.9 with conditions Q1–Q7 and H1–H5 (pp. 238–239), compared in 3.13.

*Status:* definitions.

**Checks.**
- *The empty set of tickets.* For s = ∅ the contract asks only for a blanket table and capped heights. h = 0 is capped, primitive costs being ≥ 0. The zero table is blanket exactly when |rate(a)| ≤ 1/M for every slot a of C, by the third clause of Blanket; so even the empty contract asks for a table whose rates on the offered slots (seeds and auxiliaries) are within 1/M of the primitive rates.
- *The idle trade.* reset(nil, nil) has payout 1, no inputs and outputs, volume 0, and is honest at (p, h) exactly when −2L·diff_p(nil, nil) ≤ 1/M.

### Examples

The scale with J = l = 2^30 and the absence of a scale with J = 10^6 (1.5); the fair roll on {0, 1} and the padding coupon (1.6); a fork without arguments and its two children of depth 1 (1.2); the zero table (1.3); stitching on a two-point type (1.21).

### Dependencies

1.1 needs PressureLawsAndTaggedPackets §1.6. 1.2 needs 1.1. 1.21 needs PressureLawsAndTaggedPackets §1.6 and PressureLawsAndTaggedPacketsPartIV §1.1. 1.3 needs 1.1 and 1.21. 1.4 needs 1.1, 1.2 and 1.3. 1.5 needs only the libraries. 1.6 needs 1.1, 1.4 and 1.5. 1.7 needs 1.1–1.6.

## Layer 2: bookkeeping

The calculus of slot lists, bags and finite sums, of reindexings, Same blocks and piles, and of tapes, scenes, stitching and data processing, which Layers 3–5 and the later parts of the family call. Each statement is T1 by unfolding the definitions, with the evident reindexing, unless a route is written.

### 2.8 Slot lists, bags and sums

(a) size(l) and Σ_l are additive over ⊔ and over indexed juxtapositions; Σ_(l mapped by f) g = Σ_l (g∘f); size(single w) = 1 and Σ_(single w) g = g(w); nil gives 0; All splits over ⊔ and indexed juxtapositions likewise. The *bag* of l is the multiset of its slots: it is additive, of cardinality size(l), Σ_l f is the sum of f over the bag, bag(l) = bag(l′) if and only if some bijection of indices preserves the slots, and every multiset b is the bag of a chosen slot list. All and size pass to smaller bags.

(b) For f : W → ℝ and a multiset b, dot(f)(b) = Σ_(w ∈ b) f(w). It is additive in b, with dot(f)(bag l) = Σ_l f; additive and linear in f; dot of a constant a is card(b)·a; monotone in f; nonnegative for f ≥ 0; monotone in b for f ≥ 0.

(c) For a finite index set ι: if f_i ≤ r for all i then Σ_i f_i ≤ #ι·r (Mathlib `Finset.sum_le_card_nsmul`); if |f_i| ≤ r then |Σ_i f_i| ≤ #ι·r (Mathlib `Finset.abs_sum_le_sum_abs` with the former); if |f_i − g_i| ≤ r then |Σ f_i − Σ g_i| ≤ #ι·r; if f_i ≤ g_i + r then Σ f_i ≤ Σ g_i + #ι·r. The same holds over a slot list, with size(l) for #ι.

(d) Seeds are good; child(f, b) is good if and only if f is; a good fork has at most M arguments, all good, and a bundle shape of volume at most M; a good lot has Σ vol ≤ M^2; the inputs and outputs of trades are good lots (the output of a split has 2 ≤ M slots); 0 ≤ vol(t) ≤ M^2 for every trade; the *idle trade* is reset(nil, nil); each block of a joint has at most M^5 slots.

Route (T1). (a)–(c) unfold to finite sums and multisets. (d) A good token has volume at most M by 1.2(b), so a good lot has Σ vol ≤ size·M ≤ M·M; a block of a joint has at most as many slots as their product.

*Needs:* §§1.1, 1.2, 1.5, 1.6 and 1.7; Mathlib `Multiset`, `Finset.sum_le_card_nsmul`, `Finset.abs_sum_le_sum_abs`.

Locators: OAI26lib AP/Slots.lean (SlotList.size_prod, SlotList.total_prod, SlotList.bag, SlotList.bag_eq_iff, SlotList.ofBag, SlotList.total_bound); AP/Spine.lean; AP/Dot.lean (dot, dot_add, dot_const, dot_bag, dot_le, dot_nn, dot_mono); AP/Sums.lean (sum_bound, abs_sum_bound, sum_err, sum_add_err, abs_total_bound, total_err); AP/Good.lean (good_seed, good_child, GoodFork.n, GoodFork.vol, GoodLot.vol, Trade.in_good, Trade.out_good, Trade.vol_le, Trade.idle); proved in the collection's Lean development.

*Status:* T1.

**Checks.**
- *The volume bound is attained when some shape has volume M.* A good lot of M seeds whose shapes have volume M each has Σ vol = M^2. Such seeds exist when, for instance, a colour has mass 1: the standard shape on M slots of that colour has volume M, and some key has a shape isomorphic to it (1.6(c)), of the same volume. With every mass 0 every volume is 0, and the bound is not attained.

### 2.9 Same blocks, piles and reindexings

(a) Reindexings (1.3(a)) compose, invert, form products and indexed products, are transported by renamings and preserve bags of slots. There are reindexings c ⊔ d → d ⊔ c, (c ⊔ d) ⊔ e → c ⊔ (d ⊔ e), (Π_i c_i) ⊔ (Π_i d_i) → Π_i (c_i ⊔ d_i), and from the renaming of Π_i c_i to Π_i of the renamed contexts. For bundles, the context of x ⊔ y is reindexed to x.ctx ⊔ y.ctx, that of Π_i x_i to Π_i x_i.ctx, that of a turn to the original context, and that of fuse(b) to Π_j b_j.ctx.

(b) *Same.* A ~ B means that some reindexing (a, b) of A.c to B.c has A.s_i = B.s_(a(i)) for every i, with A.t ≤ B.t∘b and B.t∘b ≤ A.t. ~ is an equivalence relation, compatible with ⊔, Π and renamings, and preserves bags and sizes; for an Invariant table p, A ~ B gives cost_p(v, A) = cost_p(v, B). A ⊔ B ~ B ⊔ A; (A ⊔ B) ⊔ C ~ A ⊔ (B ⊔ C); A ⊔ nil ~ A ~ nil ⊔ A; an empty product is ~ nil; Π_i A_i ~ A_j ⊔ Π_(i ≠ j) A_i.

(c) *Piles.* Blocks modulo ~ form a commutative monoid, the *piles*, with 0 the class of nil and + induced by ⊔, in which the class of Π_i A_i is the sum of the classes of the A_i. The bag and renamings induce additive maps on piles. Π_i A_i ~ Π_i B_i when A_i ~ B_i for every i.

(d) *Taps.* For a context c, a depth a and a map f on Ω_c, c.tap(a, f) = (c, 0, ex(a, f)). If a reindexing of c to d has symbol bijection b, and f(u) = f(u′) if and only if g(b(u)) = g(b(u′)), then c.tap(a, f) ~ d.tap(a, g) for every depth a. (c ⊔ d).tap(a, f∘pr₁) ~ c.tap(a, f) ⊔ noop(d), and likewise with pr₂. c.tap(a, f) ~ noop(c) for a constant f. The tap of (f∘pr₁, g∘pr₂) on c ⊔ d is ~ c.tap(a, f) ⊔ d.tap(a, g), and the tap of a family on Π_i c_i is ~ Π_i of the taps.

(e) *Blocks of bundles.* diff(x, y) is also the block (read on x ⊔ y of the label difference at depth 1), and minusK(b, k), minusI(i, b) the blocks of 1.4(c), each with the slots of its two bundles. diff(x, y) ~ (x.ctx ⊔ y.ctx).tap(1, Δ) with Δ(u, u′) = u − u′; diff(x, y) ~ diff(y, x), so diff_p is symmetric for Invariant p; diff(Π_j a_j, Π_j a′_j) ~ Π_j diff(a_j, a′_j); proj(fuse b, 0, d) ~ Π_j proj(b_j, 0, d); minusK(fuse b, Π_j k_j) ~ Π_j minusK(b_j, k_j); proj(x, 0, d) ~ noop(x.ctx) for x on α × (empty shape); minusK(stub(a), b) ~ diff(a, b).

(f) *Rewiring.* If bag(a.l) = bag(b.l) for bundles a on α and b on β, there are e ∈ Iso(α, β) and a reindexing of a.ctx to b.ctx acting on labels by e. Hence, for a, b on α and y on β with bag(b.l) = bag(y.l), some bundle x on β with x.l = a.l has diff(x, y) ~ diff(a, b).

Route (T1). Unfold; the cost is invariant under ~ by both laws of Invariant (reindex, then mono in both directions); the class of Π_i A_i is the sum of the classes by induction on #ι, splitting off one index.

*Needs:* §§1.1, 1.3, 1.4 and 2.8; PressureLawsAndTaggedPackets §1.6; PressureLawsAndTaggedPacketsPartIV §1.1; Mathlib `Quotient`.

Locators: OAI26lib AP/Reindex.lean; AP/Same.lean (Block.Same, Block.Same.cost, Block.Same.prod_comm, Block.Same.prod_assoc, Block.Same.prod_nil, Block.Same.nil_prod); AP/Pile.lean (Pile, Block.pile, Block.Same.pi); AP/Functor.lean; AP/Tap.lean (Ctx.tap, Block.Same.tap, Block.Same.tap_fst, Block.Same.tap_snd, Block.Same.tap_noop, Block.Same.tap_prod, Block.Same.tap_pi); AP/Mix.lean (Bundle.Delta, Bundle.diff_tap, Bundle.diff_comm, Db.Invariant.diff_comm); AP/Distribute.lean; AP/Fusion.lean (Bundle.diff_pi, Bundle.proj_fuse, Bundle.minusK_fuse); AP/Empty.lean (Bundle.proj_empty, Bundle.minusK_stub); AP/Wiring.lean (Bundle.rewire, Bundle.relocate); proved in the collection's Lean development.

*Status:* T1.

**Checks.**
- *Same distinguishes depths.* On a context of one slot with alphabet {0, 1}, the blocks (c, 0, ex(1, sym)) and (c, 0, ex(2, sym)) are not ~: ex(2, sym) ≤ ex(1, sym) would need ex(1, sym) to determine sym at depth 2, and its only read has depth 1. Each is ~ itself, and (c, 0, ex(1, sym)) ⊔ nil ~ (c, 0, ex(1, sym)).

### 2.10 Tapes, scenes, clamps and data processing

(a) A *tape* x on a context c, at ports P, is starts x.s and a test x.t at P; its block is (c, x.s, x.t), its *scene* reveals(x.s) + x.t, and fare_p(v, x) = cost_p(v, block of x) at the ports of v. blank(s) has starts s and no test; step(a) is blank with every start a; 0 = step(0); play(t) has zero starts and test t; tap(a, f) = play(ex(a, f)). For tapes x on c and y on d, x ⊔ y on c ⊔ d has scene(x ⊔ y) = scene(x)∘pr₁ + scene(y)∘pr₂; ⊔ is monotone in the scenes, and stitching passes to ⊔ componentwise.

(b) *Order.* reveals is monotone in the starts; ex(a, id) and reveals(a, …, a) are each ≤ the other; ex(a, f) ≤ scene(step a) ≤ ex(a, id); ex(a, f) ≤ scene(tap(a, f)); scene(0) ≤ scene(tap(a, f)); Clamp(x, a) gives scene(step(−a)) ≤ scene(x) ≤ scene(step a).

(c) *Stitching (1.21).* step(a) and step(b) stitch to step(e) when e ≤ a + b; x and 0 stitch to x; 0, as a cold tape, and a cold y stitch to y; 0 and tap(a, f) stitch to tap(a, f); tap(a, f) and tap(a, g) stitch to tap(a, (f, g)). *Unmixing:* on c ⊔ d, for a ≥ 0, f on Ω_c × Ω_d and h on Ω_c such that f(u) = f(u′) implies h(u₁) = h(u′₁), and f(u) = f(u′) with u₁ = u′₁ implies u₂ = u′₂, the tapes tap(a, f) and 0_c ⊔ step_d(−a) stitch to tap_c(a, h) ⊔ 0_d.

(d) *Fares.* Under LocalCore(p, c): fare(v, z) ≤ fare(v, x) + fare(none, y) whenever x and the cold y stitch to z; fare(v, 0) = 0; fare(none, step(a·b)) = a·fare(none, step b) and fare(none, tap(a, f)) = a·ent_p(c, f) for a ≥ 0. Under Invariant(p), fare is monotone in the scene.

(e) *Data processing.* Under LocalCore(p, c ⊔ d), for a mode v, z on Ω_c and f, g on Ω_c × Ω_d such that (f(u), g(u)) = (f(u′), g(u′)) implies z(u₁) = z(u′₁), and g(u) = g(u′) with u₁ = u′₁ implies u₂ = u′₂, and for a ≥ 0:
fare(v, tap_c(a, z) ⊔ 0_d) ≤ fare(v, tap(a, f)) + fare(none, tap(a, g)) + fare(none, 0_c ⊔ step_d(−a)).

(f) *Clamps.* nil is clamped by every d; clamps pass to ⊔, Π, renamings and larger d; c.tap(a, f), read(x, a, f) and proj(x, s, a) are clamped by d when 0 ≤ d, a ≤ d and |s| ≤ d; diff(x, y) is clamped by every d ≥ 1.

Route (T1).
- (b) and (c) from the definitions of ≤ (PressureLawsAndTaggedPackets §1.6, PressureLawsAndTaggedPacketsPartIV §1.1(o)) and of stitching (1.21(d)–(f)): reveals(0) determines every map at depth 0; for tap(a, f) and tap(a, g), the read of f comes from depths a + 0 and that of g from 0 + a, and ex(a, (f, g)) ≤ ex(a, f) + ex(a, g).
- Unmixing. h∘pr₁ at depth a + 0: the left side determines it at a (through f) and the right side reveals c at 0. f at depth a + (−a): the right side reveals c at 0 ≥ −a and d at −a. pr₁ at 0 + 0. f and pr₁ at depth 0 determine pr₂ at 0. The sum of these reads lies above the target scene reveals(0) + ex(a, h∘pr₁).
- (d) from 1.3(c): the stitching law, the zero law and cold scaling (retiming ex(1, f) by a gives ex(a, f)); monotonicity from the first law of Invariant.
- (e) Stitch tap(a, f) at v with the cold tap(a, g) to tap(a, (f, g)) by (c); then unmix with (f, g) in the place of f and z in the place of h, whose hypotheses are those of (e); apply (d) twice.
- (f) Unfold Clamp; the label difference is read at depth 1 with starts 0.

*Needs:* §§1.21, 1.3, 1.4, 1.7 and 2.9; PressureLawsAndTaggedPackets §1.6; PressureLawsAndTaggedPacketsPartIV §1.1.

Locators: OAI26lib AP/Tape.lean (Tape, Tape.scene, Tape.blank, Tape.step, Tape.play, Tape.tap, Tape.fare, Invariant.fare_mono, LocalCore.merge, LocalCore.fare_zero, LocalCore.fare_step, LocalCore.fare_tap); AP/Scene.lean (reveals_mono, step_le, prod_stitch, step_stitch, stitch_zero, zero_stitch, tap_stitch, clamp_lower, clamp_upper); AP/DPI.lean (tap_pair, unmix, LocalCore.dpi); AP/Clamp.lean; PR/Marginal.lean (Clamp.mono, Clamp.map); proved in the collection's Lean development. OAI26TSF: (e) corresponds to (9.2) (p. 247), stated there for sums with a translator.

*Status:* T1.

**Checks.**
- *Unmixing needs the second condition.* Let c and d be one-slot contexts with alphabet {0, 1}, all tests cold, a > 0, f(u) = u₁ and h the identity of Ω_c: the first condition holds and the second fails. Then tap(a, f) and 0_c ⊔ step_d(−a) do not stitch to tap_c(a, h) ⊔ 0_d. A stitched generator whose map separates two points with the same u₁ needs a depth ≤ 0 on the side of tap(a, f) (beyond depth 0 it reads only u₁) and a depth ≤ −a on the side of 0_c ⊔ step_d(−a) (beyond −a it reads only u₁), so it has depth at most −a < 0; hence no stitched test determines u₂ at depth 0, while the target scene reads the symbol of d at depth 0.

### Examples

A good lot of M seeds of volume M (2.8); the blocks ex(1, sym) and ex(2, sym) on one slot, not Same (2.9); unmixing with and without its second condition (2.10).

### Dependencies

2.8 needs 1.1, 1.2, 1.5, 1.6 and 1.7. 2.9 needs 1.1, 1.3, 1.4 and 2.8, PressureLawsAndTaggedPackets §1.6 and PressureLawsAndTaggedPacketsPartIV §1.1. 2.10 needs 1.21, 1.3, 1.4, 1.7 and 2.9, PressureLawsAndTaggedPackets §1.6 and PressureLawsAndTaggedPacketsPartIV §1.1.

## Layer 3: wallets and wallet banks

Fix a palette P. This layer states the wallets on which the inventory theorem is proved, the twelve laws of a sound wallet, and the wallet bank that is the inventory theorem's only hypothesis; it recalls the inventory theorem and compares it with the manuscript's simultaneous feasibility.

### 3.11 Stamps, ports, wallets, availability and moves

(a) A *stamp* consists of an identifier in ℕ, an optional *source* key of C, a *hero* flag, a real *rate* and a real *error* err ≥ 0. A *port* is a shape with a stamp. The *wallet catalog* W has the ports as keys and the auxiliaries of C. The stamp of a key k is (0, source k, not hero, rate(key k), dust), and its *supplier* port is (shape k, that stamp); the *native* ports are the suppliers; *supply* is the renaming C → W sending key k to its supplier. On the slots of W: wrate is the rate of the stamp (rate(aux a) on an auxiliary), werr its error (dust on an auxiliary), and toll the cost of its source key (0 without a source; cost(aux a) on an auxiliary); bill(l) = Σ_l toll; for a bundle x of W, wr(x) = Σ wrate and we(x) = Σ werr over its slots; one(s, α) is the bundle with the single port (α, s). A *mask* μ assigns a stamp to every token, the stamp of k to seed(k); port_μ(t) = (shape t, μ(t)); μ renames C^tok into W, and portfolio_μ(x) maps the keys of a bundle x of tokens by port_μ.

(b) A *wallet* w consists of shelf counts shelf(k) ∈ ℕ for the ports, reals ink and spent, a table q on W with the clock K, and a real wire(b, i) for every bundle b of W on K × I and i on I. A *bill* is a slot list of accepted coupons with a target bundle of W on the source of their product; fee(bill) = Σ fee(vol src) over its coupons. needs(l, k) is the number of slots of l equal to key k; Has(w, l) (*l is available*) means needs(l, k) ≤ shelf(k) for every non-native port k. A *cold block* is a block of W at the dry ports, and cold_w(A) = cost_q(none, A).

(c) Move(w, l, w′): shelf(k) ≤ shelf′(k) + needs(l, k) for every port k; ink′ ≤ ink + size(l); spent′ ≤ spent + bill(l); cold_w′(A) ≤ cold_w(A) for every cold A with Has(w, l ⊔ slots A); wire′(b, i) ≤ wire(b, i) whenever Has(w, l ⊔ slots b ⊔ slots i). Mint(w, w′, t, hero, n): the port t has no source and the given hero flag, shelf_w(t) = 0 and shelf_w′(t) ≥ n. A *warm-up* ws is a block at each place; back(ws, none) = nil and back(ws, v) = ws(v); quotes(w, ws, μ, v, A) = cost_q(v, back(ws, v) ⊔ μ(A)) − cost_q(v, back(ws, v)) for a block A of C^tok at the ports of v.

(d) *Availability.* needs is additive over ⊔ and Π, equals the multiplicity of key k in the bag and is at most the size. Has passes to smaller bags, to both factors of l ⊔ l′ and to l′ ⊔ l. Has(l) and Has(l′), when no non-native port is needed by both, give Has(l ⊔ l′). Lists all of whose key slots are native ports, in particular supplied lists, are always available and may be adjoined to an available list. Has(l) gives Has(single(l(i))). Move(w, l, w′) and Has(w, l ⊔ l′) give Has(w′, l′). Native ports are not heroes; a port without source is not native; port_μ(seed k) is the supplier of k.

Route (T1). Counting occurrences: needs(l ⊔ l′, k) = needs(l, k) + needs(l′, k) by 2.8(a); a native port is a supplier, which has a source and is not a hero; after a move, shelf′(k) ≥ shelf(k) − needs(l, k) ≥ needs(l′, k).

*Needs:* §§1.2, 1.4, 1.5, 1.6, 1.7 and 2.8.

Locators: OAI26lib IV/Wallet.lean (Palette.Stamp, Palette.Port, Palette.W, Palette.supplier, Palette.supply, Palette.Port.Native, Palette.wrate, Palette.werr, Palette.toll, Palette.Lot.bill, Palette.wr, Palette.we, Palette.Stamp.one, Palette.Mask, Palette.Mask.play, Palette.Mask.portfolio, Palette.Wallet, Palette.Bill, Palette.Bill.fee, Palette.Wallet.needs, Palette.Wallet.Has, Palette.Wallet.cold, Palette.Wallet.Move, Palette.Wallet.Mint, Palette.Wallet.back, Palette.Wallet.quotes); AP/WalletSlots.lean (needs_prod, needs_pi, needs_count, needs_le_size, Has.sub, Has.of_bag, Has.left, Has.right, Has.swap, Has.combine, has_native, Has.fresh, Has.slot, Move.survive, Port.Native.hero, Port.not_native_of_source, Mask.port_seed); proved in the collection's Lean development.

*Status:* definitions and T1.

**Checks.**
- *Availability is not closed under ⊔ when a port is shared.* With shelf(k) = 1 for a non-native port k and l = l′ = single(key k), Has(l) and Has(l′) hold but needs(l ⊔ l′, k) = 2 > 1.
- *Native ports are free.* For a supplier port k, Has(w, l) holds for the list of n copies of key k for every n and every wallet, including one with shelf(k) = 0.

### 3.12 Production, execution, the wallet laws and wallet banks

Let w, w′, alt be wallets, x, a, b bundles of W on K × I, k a bundle on K, i a bundle on I, and img ∈ {kernel, image}.

(a) blueprint(x, image) = proj(x, −1, 0) and blueprint(x, kernel) = proj(x, 0, 1), cold blocks. loss(w, A, n) = max(0, cold(copies(A, n − 2)) + 2·cold(A) − cold(copies(A, n))); fines(w, x, img, n) = G·(loss(w, blueprint(x, img), n) + we(x) + dust).

(b) Production(w, x, img, n, w′, s): Move(w, slots of copies(blueprint(x, img), n), w′); Mint(w, w′, (I or K, s), not hero, n), the port of shape I for the image and K for the kernel; s.rate = proj_q(x) for the image and wr(x) − proj_q(x) for the kernel, at the prices of w; s.err ≤ fines(w, x, img, n); for the kernel, minusK_q′(x, one(s, K)) ≤ wr(x) + fines + G·fee(vol(K × I)); for the image, minusI_q′(one(s, I), x) ≤ s.rate + fines + G·fee(vol(K × I)) and wire′(x, one(s, I)) ≤ s.rate + fines + G·fee(vol(K × I)).

(c) Execution(w, a, b, k, i, w′, alt, s), with vol = vol(K × I): Move(w, slots a, w′); Mint(w, w′, (K × I, s), hero, 1); s.rate = wr(a); s.err ≤ we(a) + G·fee(vol); spent′ ≤ spent + bill(a) − rebate_q(B, a) + G·fee(vol); Move(w, slots of a ⊔ (k ⊔ i), alt); and
diff_q′(one(s, K × I), k ⊔ i) ≤ diff_q(a, b) + (minusK_q(b, k) − wr(b)) + wire(b, i) − proj_q_alt(b) + G·(we(a) + we(b) + we(k) + we(i) + fee(vol)).

(d) Sound(E, w), the twelve laws:
- *spent*: spent ≥ 0; *ink*: ink ≥ 0;
- *invariant*: Invariant(q);
- *core*: LocalCore(q, c) for every available context c;
- *noop*: cost_q(v, A ⊔ noop(c)) = cost_q(v, A) when A ⊔ noop(c) is available;
- *rate*: cold(single σ with start t and no test) ≤ t·wrate(σ) + werr(σ) for an available slot σ and |t| ≤ 1;
- *cap*: rkey_q(t) ≤ vol(t) for an available port t;
- *diag*: for a non-hero port t with vol(t) ≤ M and three copies of key t available, diff_q(one t, one t) ≤ r + G·(ε + fee(vol t)), with r and ε the rate and error of the stamp of t;
- *wire_nil*: wire(b, nil) ≤ 0 for an available b on K × (empty shape);
- *wire_pi*: wire(fuse b, Π_j i_j) ≤ Σ_j wire(b_j, i_j) when fuse(b) ⊔ Π_j i_j is available;
- *cash*: for every bill with at most H coupons, ink ≤ H, and a target that is available and has no native port, L·full_q(target) − 2L·ask(product coupon, supply, q, target) − S(product) − fee(bill) ≤ spent;
- *honors*: for a menu m, a mask μ, a warm-up ws and a table p on C^tok: if ink ≤ H, every block of ws has at most H slots, back(ws, v) ⊔ μ(l) is available for every mode v and every slot list l fitting m, and cost_p(v, A) = quotes(w, ws, μ, v, A) for every mode v and every block A whose slots fit m, then p ∈ E(m).

(e) A *wallet bank* for (P, E) is a predicate good on wallets with:
- *start*: some good wallet has ink = spent = 0;
- *sound*: Sound(E, w) for every good w;
- *peel*: for good w and cold blocks A, B with A ⊔ B available, some good w′ has Move(w, slots A, w′) and cold_w(A) + cold_w′(B) ≤ cold_w(A ⊔ B);
- *produce*: for good w, x on K × I, img and n ≥ 2 with vol(K × I) ≤ M, no hero port in x and copies(blueprint(x, img), n + 2) available, some good w′ and stamp s have Production(w, x, img, n, w′, s);
- *execute*: for good w and a, b, k, i with vol(K × I) ≤ H/4 and (a ⊔ (k ⊔ i)) ⊔ b available, some good wallets w′, alt and a stamp s have Execution(w, a, b, k, i, w′, alt, s).

*Needs:* §§1.3, 1.4, 1.5, 1.6, 1.7 and 3.11.

Locators: OAI26lib IV/Bank.lean (Palette.Wallet.blueprint, Palette.Wallet.loss, Palette.Wallet.fines, Palette.Wallet.Production, Palette.Wallet.Execution, Palette.Wallet.Sound, Palette.Bank). OAI26TSF has no wallet and no bank in this sense; peel corresponds to the lower bound of (9.1) (Definition 9.20, p. 246), the rate law to Definition 9.21 (p. 246), diag to the bound of Q6 on the entropy of a difference of two copies (p. 239), and cash to the score bound for several demands on one input (p. 241).

*Status:* definitions.

**Checks.**
- *loss vanishes on additive tables.* If cold(copies(A, n)) = n·cold(A) for every n, then loss(w, A, n) = max(0, (n − 2)·cold(A) + 2·cold(A) − n·cold(A)) = 0 for every n ≥ 2; loss measures the failure of additivity on the last two copies.
- *The kernel rate is the complement.* For the kernel, s.rate + proj_q(x) = wr(x): the rates of the kernel and of the image (by the image production at the same w) add up to the rate of x, the counterpart of the second clause of Cut.

### 3.13 The inventory theorem and simultaneous feasibility

The inventory theorem states: for every palette P, every extra E and every wallet bank for (P, E), the contract of (P, E) (1.7(h)) holds. It is the headline of SimultaneousFeasibilityOfPricesPartII, in the section the family numbers 17, clause (e); its route reduces the contract to books (4.14(d)), takes a threat of an unsolved book (4.17(d)) and contradicts it by a seal of the wallet bank (clauses 7(e) and 17(d) of that roadmap, in the same numbering). This roadmap states its objects and proves neither it nor any of its later steps; its comparison with the first fundamental theorem of asset pricing on a finite space is made in that roadmap.

Comparison with the manuscript. OAI26TSF Theorem 9.9 (p. 238) asserts that, once d is large, every list of at most M instances of its conditions Q1–Q7 and H1–H5 (pp. 238–239) is simultaneously feasible, under hypotheses on successive tests (p. 240) that are stated in prose; here the single hypothesis is a wallet bank, which SimultaneousFeasibilityOfPricesPartIV builds (in the section the family numbers 20) from an expedition ready in the sense of SimultaneousFeasibilityOfPricesPartIII (in the section the family numbers 6). The differences:
- the manuscript's constants M = exp(d^0.001), L = e_16, δ = 1/e_15 with d → ∞ become an arbitrary scale (1.5);
- variables in [−M^10, M^10], a product of compact intervals, become the bound of Blanket and Cap, with no compactness;
- Q1–Q6 become Blanket, Prices, Cut and Adds; Q7, the closed convex hull of joint realizations, becomes p ∈ convexHull(E(m)) with the law honors;
- H1 becomes Cap; H2 (products and isomorphisms) is absorbed in bundles; H3 becomes reset, with h ≤ L·e(X) replaced by h ≤ G^3·vol; H4 becomes split without and with earn; H5 becomes cash, with the sum of key rates in place of e(X);
- expressions on wires (Definition 9.11, p. 238) become good tokens; the height rows of Definition 9.17 (p. 242) also produce from nothing, discard, form products and isomorphisms;
- the hidden repetitions of Definition 9.8 (p. 237) become Rep; the distribution on the tests of a demand in H5, with the equal probabilities of the padding demand, becomes the roll and its fair bit;
- the manuscript's averages over tiers and systems do not occur, the tables being arbitrary functions on queries.

*Needs:* §§1.7 and 3.12.

Locators: OAI26lib IV/Theorem.lean (Palette.inventory).

*Status:* recalled, without a status of its own.

### Examples

Supplier ports, always available, and a shared non-native port, which is not (3.11); a table additive on copies, with loss 0 (3.12).

### Dependencies

3.11 needs 1.2, 1.4, 1.5, 1.6, 1.7 and 2.8. 3.12 needs 1.3, 1.4, 1.5, 1.6, 1.7 and 3.11. 3.13 needs 1.7 and 3.12.

## Layer 4: books and threats

Fix a palette P and an extra E. This layer reduces the contract to finitely many tokens and trades at a time (books), and shows that an unsolved book carries a threat: a play whose payoff beats its height debt by a definite margin for every admissible table and height function. The separation that produces the threat is the first headline of ConvexAnalysisAndDuality §1.5, alternatives for convex sets.

### 4.14 Cabinets, books and the reduction to books

(a) A *cabinet* is a finite set of at most T^3 good tokens, closed downward: if child(f, b) lies in it, so do both children of f and all arguments of f. A *book* consists of a cabinet, a finite set of at most M joints whose blocks have all their key slots in the cabinet, and a nonempty finite set of at most M^2 trades whose inputs and outputs lie in the cabinet. The cabinet *knows* a fork f if f.k lies in it; then both children and the arguments of f lie in it, and f is good. A token is *visible* if it lies in the cabinet or is a seed; a visible token is good, and a visible child has a known fork. A slot list *fits* the cabinet if all its key slots are visible. The fork of a split of a book is known.

(b) Quoted(E, p), for a book: Blanket(p); Prices(E, m, p) for every menu m whose tokens lie in the cabinet; Cut(p, f) for every known fork f; Adds(p, j) for every joint j of the book. The book is *solved* (Solved(E)) if some table p and heights h have Quoted(E, p), Cap(h) and Honest(p, h, t) for every trade t of the book.

(c) Every good token of depth at most d lies in a downward closed set of at most (M^2)^d good tokens; every set of at most T good tokens lies in a cabinet.

(d) *Reduction to books.* If every book is solved, the contract of (P, E) holds.

Route (T1).
- (a) A child in the cabinet brings its fork's children and arguments; a child is good exactly when its fork is (2.8(d)); a seed is no child (1.2(a)).
- (c) Induction on tokens. A seed: the set {seed}. For child(f, b) of depth at most d + 1: the union of the sets for the n ≤ M arguments, each of depth at most d, with both children of f, has at most n·(M^2)^d + 2 ≤ (M^2)^(d+1) elements, as M·X + 2 ≤ M^2·X for X ≥ 1 and M ≥ 2; it is closed downward because a child equal to child(f, b) has fork f (1.2(a)). For at most T good tokens, each of depth at most J: at most T·(M^2)^J = T·T^2 = T^3 tokens.
- (d) For each ticket choose at most M^5 good tokens whose presence in a cabinet licenses it: the tokens of a menu (at most M), f.k for a cut, the tokens of the input and output of a trade (at most M + M), the token keys of the blocks of a joint (at most M^5). For a set s of at most M tickets the union has at most M·M^5 = M^6 ≤ T tokens; take a cabinet containing it (c), the joints of s, and the trades of s together with the idle trade (at most M + 1 ≤ M^2 trades, a nonempty set). A solution of this book gives Blanket, Cap and every ticket of s.

*Needs:* §§1.2, 1.5, 1.7 and 2.8; Mathlib `Finset.card_biUnion_le`.

Locators: OAI26lib IV/Book.lean (Palette.Cabinet, Palette.Book, Palette.Cabinet.Knows, Palette.Cabinet.Visible, Palette.Cabinet.Fits, Palette.Book.split, Palette.Book.Quoted, Palette.Book.Solved); IV/Filing.lean (Filing.Closed, Filing.one, Filing.cabinet); IV/BookReduction.lean (Filing.Licensed, Palette.of_books); proved in the collection's Lean development.

*Status:* definitions and T1.

**Checks.**
- *Depth one.* A child of a fork with n ≤ M seed arguments lies in the closed set of its n arguments and the two children, of n + 2 ≤ M + 2 ≤ M^2 elements, the bound of (c) for d = 1.
- *The book of the empty set of tickets* has an empty cabinet, no joint and the idle trade alone; a solution of it is a quoted table, capped heights and −2L·diff_p(nil, nil) ≤ 1/M (1.7, Checks).

### 4.15 Probes and atoms

Fix a cabinet.

(a) Small(l) means size(l) ≤ M^5 and l fits the cabinet; a *probe* is a block whose slots are small and which has Clamp(·, M). Small passes to smaller bags; a slot list fitting a menu whose tokens lie in the cabinet is small; a single visible slot is small; the input of a known fork is small; offered slots are visible; nil and indexed juxtapositions of fitting lists fit; each block of a joint of a book is a probe, and the product of its blocks is small.

(b) The *atom* of a trade at a mode: diff(x, y) for reset(x, y), proj(input f, 0, B) for a split of f, and nil for cash. The *part* (i, v) of a joint is its i-th block if v is its mode and nil otherwise. The atoms(v) of a book are the atoms of its trades and the parts of its joints at v. Facts: #atoms(v) ≤ M^3; the trade atoms and the blocks of joints (at their mode) are atoms; every atom is a probe; for atoms A_i, i ∈ ι, Π_i A_i fits and has at most #ι·M^5 slots.

Route (T1). #trades + #joints·M ≤ M^2 + M·M ≤ M^3. The atom of a reset has at most 2M ≤ M^5 slots and is clamped by 1 ≤ M (2.10(f)); that of a split has at most M slots, start 0 and depth B ≤ l ≤ M.

*Needs:* §§1.5, 1.7, 2.8, 2.9, 2.10 and 4.14.

Locators: OAI26lib IV/Probe.lean (Palette.Small, Palette.Probe, Small.sub, small_of_menu, small_single, Knows.small, visible_offer, fits_nil, fits_pi, Book.probe, Book.small); IV/Atom.lean (Trade.atom, Joint.part, atoms, atoms_card, trade_atom, joint_atom, trade_probe, pi_fits, pi_size); proved in the collection's Lean development.

*Status:* definitions and T1.

**Checks.**
- *The atom of cash is empty.* A book with no joint whose only trade is cash(d, x) has atoms(v) = {nil} at every mode v, and Π over its atoms ~ nil. The parts of joints count: with one joint of mode v whose single block A is not nil (a tap at depth 1 on the context of one seed of the cabinet, clamped by 1 ≤ M), atoms(v) = {nil, A} and Π over its atoms ~ A.

### 4.16 Separation from the open negative orthant

Let ι be a finite nonempty set and s ⊆ ℝ^ι a convex set with no point all of whose coordinates are negative. Then some p with p_i ≥ 0 and Σ_i p_i = 1 has Σ_i p_i·x_i ≥ 0 for every x ∈ s.

This is the first headline of ConvexAnalysisAndDuality §1.5, *Alternatives for convex sets*, separation from the open negative orthant (Exact supplier contracts, below), for the finite set ι; it is recorded here under the number 16 of the family's numbering (Conventions).

Route (T1). The first headline of ConvexAnalysisAndDuality §1.5, whose route is from Mathlib `geometric_hahn_banach_open`.

*Needs:* ConvexAnalysisAndDuality §1.5.

Locators: OAI26lib GA/Sep.lean (Palette.frequencies); proved in the collection's Lean development. OAI26TSF uses at this point a minimax theorem and Farkas' lemma (Definitions 9.17–9.18, pp. 242–243; see 4.17).

*Status:* T1; the route of ConvexAnalysisAndDuality §1.5 is complete from Mathlib.

**Checks.**
- *A boundary point.* s = {(−1, 0)} ⊂ ℝ²: p = (0, 1) gives Σ p_i x_i = 0, and no probability vector gives a positive value, since Σ p_i x_i = −p_1 ≤ 0.
- *Convexity is needed.* s = {(−2, 1), (1, −2)} has no point with both coordinates negative, but no probability vector p has −2p_1 + p_2 ≥ 0 and p_1 − 2p_2 ≥ 0 (they force p_2 ≥ 2p_1 ≥ 4p_2, so p = 0); its convex hull contains the midpoint (−1/2, −1/2).

### 4.17 Excess, blending and the threat of an unsolved book

Fix a book.

(a) *Excess.* For a trade t, debt(t, h) = Σ_(input) h − payout(t)·Σ_(output) h and excess(p, h, t) = payoff_p(t) − debt(t, h) − slack(vol t); Honest(p, h, t) holds exactly when excess(p, h, t) ≤ 0, and payout(t) ≥ 0. Under Blanket(p): |ent_p(c, f)|, |rkey_p(t)|, |diff_p(x, y)| and |ask(d, offer, p, x)| are at most M^20; |Σ_l rkey_p| ≤ M^21 for a good lot l; |rebate_p(B, x)| ≤ M^24 and |payoff_p(t)| ≤ M^24. Under Cap(h): Σ_l h ≤ M^4 for a good lot l. Under both: excess(p, h, t) ≥ −M^30. For every f on the places with |f(v)| ≤ r, r ≥ 0: |Σ_v wt(v)·f(v)| ≤ l·r.

(b) *Blending.* For a, b ≥ 0 with a + b = 1, the conditions Blanket, Local, Prices, Cut, Adds, Cap and Quoted pass from (p, h) and (q, k) to (a·p + b·q, a·h + b·k), and excess(a·p + b·q, a·h + b·k, t) = a·excess(p, h, t) + b·excess(q, k, t). Averages over finite index types: |E f| ≤ r when |f| ≤ r and the index type is nonempty (Mathlib `Finset.abs_expect_le`, the triangle inequality for averages, with `Finset.expect_le`, the bound of an average over a nonempty index set by a bound of its terms); the average over a product is the iterated average (Mathlib `Finset.expect_product`); resampling one coordinate of a family leaves the average unchanged; n·E_(i<n)(f(i + 1) − f(i)) = f(n) − f(0) (Mathlib `Finset.sum_range_sub`, with `Finset.card_mul_expect` for n·E = Σ); an average, over a nonempty index type, of points of a convex set lies in the set (Mathlib `Convex.sum_mem`, with the equal weights 1/#ι).

(c) *Baskets and plays.* The trades of the book are *slow jobs* (resets and splits without earn), *fast jobs* (splits with earn) or *sales* (cash). A *basket* is a slot list of each; every multiset of trades of the book is the multiset of trades of some basket. Its count is the number of its trades, total(f) the sum of f over them, and bulk = total(vol) + count/M. A *play* is a basket with T ≤ count ≤ 2T. For a play: each of its three slot lists (slow jobs, fast jobs, sales) has at most 2T trades; total(vol) ≤ bulk; T/M ≤ bulk, so 1 ≤ bulk; bulk ≤ T^2; total(f) ≤ count·r when f ≤ r. debts(h) = total(debt(·, h)) and earnings(p) = total(payoff_p). The play is a *threat* if debts(h) + bulk/G^2 ≤ earnings(p) for every p with Quoted(E, p) and every h with Cap(h).

(d) *The threat of an unsolved book.* If the book is not Solved(E):
- (i) some weights w_t ≥ 0 on its trades with Σ_t w_t = 1 have Σ_t w_t·excess(p, h, t) ≥ 0 for every p with Quoted(E, p) and every h with Cap(h);
- (ii) some multiset b of its trades with T ≤ #b ≤ 2T has Σ_(t ∈ b) excess(p, h, t) ≥ −M^32 for all such p and h;
- (iii) some play is a threat.

Route (T1).
- (a) Blanket's bound with d = 1 for the taps at depth 1 (ent, rkey, diff, ask), and with d = M for the reads of the rebate, at depth B ≤ M: |rkey| ≤ M^20 and a good lot has at most M slots, so |Σ_l rkey| ≤ M^21; each difference of the rebate is at most 2M^21 ≤ M^22 and Σ_v wt(v) ≤ l ≤ M, so |rebate| ≤ M^23. Reset payoffs are at most L·(2M^20 + 2M^21) ≤ M^24 and cash payoffs at most L·M^21 + 2L·M^20 + M^5 ≤ M^24 (L ≤ M, |S| ≤ M^5, 1 + disc ≥ 1). h(t) ≤ G^3·vol(t) ≤ G^3·M ≤ M^2 for a good token, so Σ_l h ≤ M·M^2. debt ≤ Σ_(input) h ≤ M^3 and slack(vol t) ≤ 1/M + M^2/G, so excess ≥ −M^24 − M^3 − 1/M − M^2/G ≥ −M^30. The weighted bound: wt ≥ 0 and Σ_v wt(v) ≤ l.
- (b) Each law is an equality, an inequality between values at fixed arguments with fixed constants, a bound on the absolute value of an affine expression, or membership in a convex hull, and each is kept by convex combinations; payoffs are affine in p (ask is an average of values of p), debts linear in h, slack constant.
- (c) The partition by induction on the multiset. T/M = M^(J−1) ≥ 1. total(vol) ≤ 2T·M^2 and count/M ≤ 2T, so bulk ≤ 2T·M^2 + 2T ≤ T^2, as T = M^J ≥ 4M^2.
- (d)(i) By (b) the excess vectors (excess(p, h, t))_t, over Quoted p and capped h, form a convex subset of ℝ^(trades); it has no point with all coordinates negative, since such a point would solve the book; the set of trades is nonempty; apply 4.16.
- (d)(ii) Put m_t = ⌈T·w_t⌉ (Mathlib `Nat.ceil`) and b = Σ_t m_t·{t}. Then T ≤ Σ_t m_t ≤ T + #trades ≤ T + M^2 ≤ 2T. For each t, T·w_t·excess_t ≤ m_t·excess_t + M^30, since 0 ≤ m_t − T·w_t < 1 (Mathlib `Nat.ceil_lt_add_one`) and excess_t ≥ −M^30; summing, 0 ≤ T·Σ_t w_t·excess_t ≤ Σ_(t ∈ b) excess_t + M^2·M^30.
- (d)(iii) Take a basket with multiset b (c). Then Σ_(t ∈ b) excess = earnings − debts − (count/M + total(vol)/G), so earnings − debts ≥ count/M + total(vol)/G − M^32 ≥ bulk/G^2, because total(vol) ≥ 0, G ≥ 1, and (count/M)·(1 − 1/G^2) ≥ T/(2M) = M^(J−1)/2 ≥ M^32.

*Needs:* §§1.5, 1.6, 1.7, 2.8, 4.14, 4.15 and 4.16; Mathlib `Finset.expect`, `Finset.abs_expect_le`, `Finset.expect_le`, `Finset.expect_product`, `Finset.sum_range_sub`, `Finset.card_mul_expect`, `convexHull`, `Convex.sum_mem`, `Nat.ceil`, `Nat.ceil_lt_add_one`.

Locators: OAI26lib GA/Excess.lean (Palette.weighted_bound, Blanket.ent, Blanket.rkey, Blanket.rate, Blanket.diff, Blanket.ask, Blanket.rebate, Blanket.payoff, Cap.bound, Trade.excess, Trade.honest, Trade.payout_nn, Trade.excess_low, Trade.excess_blend); QU/Mix.lean (Blend); QU/Convex.lean (Blanket.blend, local_blend, Prices.blend, Cut.blend, Joint.Adds.blend, Cap.blend, Book.Quoted.blend, Trade.payoff_blend); QU/Expect.lean (abs_expect_bound, expect_prod, expect_update, expect_delta, expect_mem); GA/Basket.lean (Book.Job, Book.Sale, Book.Basket, Basket.partition, Basket.count, Basket.total, Basket.bulk); GA/Play.lean (Trade.debt, Book.Play, Play.bulk_low, Play.bulk_one, Play.bulk_high, Play.debts, Play.earnings, Play.Threat); GA/Draft.lean (Book.dual, Book.round_dual, Book.excess_eq, Book.threat); proved in the collection's Lean development. OAI26TSF: Definitions 9.17–9.18 (pp. 242–243), where a minimax theorem over balanced weights and then Farkas' lemma eliminate the heights; here the excess vectors of prices and heights are separated jointly (4.16) and the weights rounded to a play.

*Status:* definitions and T1.

**Checks.**
- *Rounding.* Two trades with weights (1/3, 2/3) and T = 3: multiplicities (⌈1⌉, ⌈2⌉) = (1, 2), of total 3 ∈ [T, 2T]; with weights (1/2, 1/2) and T = 3, (⌈1.5⌉, ⌈1.5⌉) = (2, 2), total 4 ≤ T + 2.
- *Excess is affine.* For a = b = 1/2, a trade with excess −1 at (p, h) and 3 at (q, k) has excess 1 = (−1 + 3)/2 at ((p + q)/2, (h + k)/2): the average, as (b) asserts. The excess vectors therefore form a convex set, which is what (d)(i) separates.
- *The margin needs count ≥ T.* For a play, (count/M)·(1 − 1/G^2) ≥ T/(2M) = M^(J−1)/2 ≥ M^32, since J − 1 ≥ 33 and M ≥ 2; a basket of count M^32, fewer than T, has (count/M)·(1 − 1/G^2) < M^31, below the rounding loss M^32 of (d)(ii).

### Examples

The closed set of a child of a fork of seeds (4.14); the single cash trade and its empty atom (4.15); the boundary point and the non-convex pair of 4.16; rounding with T = 3 (4.17).

### Dependencies

4.14 needs 1.2, 1.5, 1.7 and 2.8. 4.15 needs 1.5, 1.7, 2.8, 2.9, 2.10 and 4.14. 4.16 needs ConvexAnalysisAndDuality §1.5. 4.17 needs 1.5, 1.6, 1.7, 2.8, 4.14, 4.15 and 4.16.

## Layer 5: price lemmas at a sound wallet

Fix a palette P, an extra E and a wallet w with Sound(E, w); prices are those of its table q. Every bound below assumes the blocks, contexts and bundles named in it to be jointly available (Has(w, l) for the juxtaposition l of their slot lists), except that the equality of costs under ~ in 5.18(a), the comparison principle of 5.18(b), 5.18(f), the symmetry of delta in 5.20(b) and 5.20(d) need no availability, and the last bound of 5.20(c) needs only that of a.

### 5.18 Subadditivity, starts, rates and marginal bounds

(a) cost(v, nil) = 0; blocks A ~ B have equal cost; fare(v, x ⊔ 0) = fare(v, x) = fare(v, 0 ⊔ x).

(b) *Cold subadditivity:* cold(A ⊔ B) ≤ cold(A) + cold(B) and cold(Π_i A_i) ≤ Σ_i cold(A_i). *Comparison:* for blocks A_i and a function f on blocks with f(A) = f(B) whenever A ~ B, if f(X ⊔ A_i) ≤ f(X) + g_i for every X whose bag together with that of A_i lies in the bag of Π_i A_i, then f(Π_i A_i) ≤ f(nil) + Σ_i g_i; likewise with ≥.

(c) *Starts:* fare(none, blank(s)) ≤ Σ_i (s_i·wrate_i + werr_i) when |s_i| ≤ 1 for all i; fare(none, step a) ≤ a·Σ wrate + |a|·Σ werr; and |fare(none, step a) − a·Σ wrate| ≤ |a|·Σ werr, for every real a.

(d) *Taps:* 0 ≤ fare(v, tap(a, f)) ≤ fare(none, tap(a, f)) for every real a, and fare(none, tap(a, f)) ≤ a·(Σ wrate + Σ werr) for a ≥ 0; 0 ≤ ent(c, f) ≤ Σ wrate + Σ werr; |ent(c, id) − Σ wrate| ≤ Σ werr; |full(x) − wr(x)| ≤ we(x); |rate_q(σ) − wrate(σ)| ≤ werr(σ) and rate_q(σ) ≥ 0; cost(v, c.tap(a, f)) = 0 for a constant f.

(e) *Marginal bounds:* for blocks A, B at a mode v, a ≥ 0 and Clamp(B, a): |cost(v, A ⊔ B) − cost(v, A)| ≤ a·(Σ_B wrate + Σ_B werr); so |cost(v, B)| ≤ a·(Σ_B wrate + Σ_B werr).

(f) werr, toll, bill and we are nonnegative; toll ≤ M^4 and bill(l) ≤ size(l)·M^4; wr and we are additive over ⊔ and Π, unchanged by turns, 0 on nil, and equal to the rate and the error of the stamp on one(s, α).

Route (T1).
- (a) The zero law of LocalCore on the empty context; 2.9(b); the noop law, with 2.9(b) for a zero first factor.
- (b) LocalCore on A.c ⊔ B.c: the scene of A with 0 and the cold 0 with the scene of B stitch to the scene of A ⊔ B (2.10(c)); drop the zeros by (a); for products, induction over subsets with piles (2.9(c)), which is also the comparison principle.
- (c) A blank tape is ~ the product of the one-slot tapes with starts s_i; then (b) and the rate law. For step(a) write a = |a|·d with |d| ≤ 1 and use cold scaling (2.10(d)); the lower bound because step(a) and step(−a) stitch to step(0), of fare 0.
- (d) Monotonicity from scene(0) ≤ scene(tap); the zero tape at v and the cold tap stitch to the tap; scene(tap(a, f)) ≤ scene(step a); ent(c, id) ≥ fare(none, step 1) ≥ Σ wrate − Σ werr by (c); full and rate are the cases of a bundle and a single slot.
- (e) Upper: step(0) and the cold step(a) stitch to step(a) ≥ scene(B); lower: scene(step(−a)) ≤ scene(B), and step(−a), step(a) stitch to step(0). In both, stitch with the scene of A and 0 (2.10(a)), drop the zeros, and use fare(none, step a) ≤ a·(Σ wrate + Σ werr).
- (f) Stamps have err ≥ 0, dust ≥ 0, and the primitive costs lie in [0, M^4] (1.6(c)); sums over slot lists (2.8).

*Needs:* §§1.5, 1.6, 2.8, 2.9, 2.10, 3.11 and 3.12.

Locators: OAI26lib PR/Bounds.lean (zero_right, zero_left, cost_nil, cold_nil, cold_same, cold_sub, sum_compare, sum_lower, cold_pi); PR/Blank.lean (blank_bound, step_unit, step_upper, step_range, tap_nn, tap_cool, tap_upper, ent_nn, ent_upper, ent_full, full_range, rate_range, rate_nn); PR/Marginal.lean (marginal, bound); PR/Rate.lean (werr_nn, toll_nn, toll_le, Lot.bill_nn, Lot.bill_le, we_nn, wr_turn, wr_one, wr_prod, wr_pi, wr_nil, we_turn, we_one, we_prod, we_pi, we_nil); proved in the collection's Lean development. OAI26TSF: (b) corresponds to the upper bound of (9.1) (p. 246), (c) to Definitions 9.21–9.22 (pp. 246–247).

*Status:* T1.

**Checks.**
- *One slot.* For a single available slot σ with wrate r and werr ε, (c) gives a·r − |a|·ε ≤ fare(none, step a) ≤ a·r + |a|·ε for every real a; at a = 0 both ends are 0, matching fare(none, step 0) = 0.
- *The sign of a in (c).* For a = −1 the upper bound is −r + ε, not −r − ε: the error enters with |a|.

### 5.19 Substitution

(a) *Exchange.* For a context c, a bundle y, a mode v, z on Ω_c and f, g on Ω_c × Label(y) such that (f, g) determines z(u₁) and (g(u), u₁) determines u₂, and for a ≥ 0:
cost(v, c.tap(a, z)) ≤ cost(v, (c ⊔ y.ctx).tap(a, f)) + a·(ent(c ⊔ y.ctx, g) − wr(y) + we(y)).

(b) *Contamination.* For bundles x, y on α, f on Label(α) such that f(y₁) = f(y₂) and x₁ − y₁ = x₂ − y₂ imply f(x₁) = f(x₂), and a ≥ 0: cost(v, read(x, a, f)) ≤ cost(v, read(y, a, f)) + a·(diff(x, y) − wr(y) + we(y)). Hence wr(y) − we(y) ≤ diff(x, y), and for x, y on K × I: cost(v, proj(x, 0, a)) ≤ cost(v, proj(y, 0, a)) + a·(diff(x, y) − wr(y) + we(y)).

(c) *Fog.* For bundles x, y on α, a context d and f on Label(α) × Ω_d such that f(a′, u₂) = f(b′, v₂) and u₁ − a′ = v₁ − b′ imply f(u) = f(v): ent(x.ctx ⊔ d, f) ≤ ent(y.ctx ⊔ d, f) + diff(x, y) − wr(y) + we(y).

(d) *Asks.* For a coupon d and bundles x, y on d.src: ask(d, supply, q, x) ≤ ask(d, supply, q, y) + diff(x, y) − wr(y) + we(y); and ask(Π_i d_i, supply, q, Π_i x_i) ≤ Σ_i ask(d_i, supply, q, x_i).

Route (T1).
- (a) Data processing (2.10(e)) on c ⊔ y.ctx; drop the zeros (5.18(a)); fare(none, tap(a, g)) = a·ent(g) (2.10(d)); fare(none, step(−a)) on y.ctx ≤ −a·wr(y) + a·we(y) (5.18(c)).
- (b) (a) with c = x.ctx, the read of f at the second factor, and g = Δ: that read is ~ read(y, a, f) ⊔ noop, and the ent of Δ is diff (2.9(d)–(e)); the hypothesis on f gives the first condition of (a) and the injectivity of u₂ ↦ u₁ − u₂ the second. For f constant both costs vanish (5.18(d)), and a = 1 gives the lower bound on diff. For proj take f the I-component, which is additive.
- (c) (a) with c = x.ctx ⊔ d, z = f, a = 1, the read on (x.ctx ⊔ d) ⊔ y.ctx of f(u_y, u_d), and g = Δ(u_x, u_y); reindexings (2.9) identify the costs with ent(y.ctx ⊔ d, f) and diff(x, y).
- (d) For each t of the roll, (c) with d the supplied noise context (native, so available) and f = test_t, whose additivity gives the condition; then average. Products: for each t the read of Π_i d_i is ~ Π_i of the reads; 5.18(b); average.

*Needs:* §§1.6, 2.9, 2.10, 3.11, 3.12 and 5.18.

Locators: OAI26lib PR/Exchange.lean (Sound.tap_const, Sound.ent_diff, Sound.exchange, Sound.contaminate, Sound.diff_lower); PR/Fog.lean (Sound.fog, Coupon.ask_eq, Sound.ask); PR/BatchAsk.lean (Coupon.saw_pi, Sound.ask_pi); PR/Discrepancy.lean (Sound.proj_exchange); proved in the collection's Lean development. OAI26TSF: the comparison after Definition 9.23 and the projection bound after the proof of (9.2) (p. 248).

*Status:* T1.

**Checks.**
- *diff of one port against itself.* For y = one(s, α) with stamp rate r and error ε, (b) gives diff(x, y) ≥ r − ε for every x on α with x ⊔ y available. For a non-hero port t with vol(t) ≤ M and three copies of key t available, the diag law (3.12(d)) then pins diff(one t, one t) between r − ε and r + G·(ε + fee(vol t)).

### 5.20 Discrepancy and risk

(a) For bundles x, y on α, delta(x, y) = 2·diff(x, y) − wr(x) − wr(y) + 10·(we(x) + we(y)). For b on K × I, k on K and i on I, risk(b, k, i) = 2·minusK(b, k) + 2·wire(b, i) − wr(b) − wr(k) − wr(i).

(b) delta(x, y) ≥ 0; diff(x, y) − wr(y) + we(y) ≤ delta(x, y); delta(x, y) = delta(y, x). *Rebates:* rebate_q(a, x) ≥ 0 for every real a; rebate_q(B, y) ≤ rebate_q(B, x) + l^2·delta(x, y).

(c) delta(Π_j a_j, Π_j b_j) ≤ Σ_j delta(a_j, b_j); risk(fuse b, Π_j k_j, Π_j i_j) ≤ Σ_j risk(b_j, k_j, i_j); proj_q(a) = 0 for a on α × (empty shape); risk(stub a, b, nil) ≤ delta(a, b).

(d) *Execution.* For any wallets w, w′, alt (no soundness is needed) and a stamp s, Execution(w, a, b, k, i, w′, alt, s) gives
delta_w′(one(s, K × I), k ⊔ i) ≤ delta_w(a, b) + (risk_w(b, k, i) − 2·proj_alt(b)) + G^2·(we(a) + we(b) + we(k ⊔ i) + fee(vol(K × I))).

Route (T1).
- (b) diff(x, y) ≥ wr(y) − we(y) and diff(x, y) = diff(y, x) ≥ wr(x) − we(x) (5.19(b), 2.9(e)) give delta(x, y) ≥ 9·(we(x) + we(y)) ≥ 0, and delta(x, y) − (diff(x, y) − wr(y) + we(y)) = diff(x, y) − wr(x) + 10·we(x) + 9·we(y) ≥ 9·(we(x) + we(y)). Rebates: the cost at a place is at most the cold cost for taps (5.18(d)) and wt ≥ 0. At each place apply the projection bound of 5.19(b) at depth B, at the place with x for y and cold with y for x, and sum: rebate(B, y) − rebate(B, x) ≤ Σ_v wt(v)·B·(2·diff − wr(x) − wr(y) + we(x) + we(y)) ≤ (Σ_v wt(v))·B·delta(x, y) ≤ l·l·delta(x, y), as delta ≥ 0 and 0 < B ≤ l.
- (c) Cold subadditivity through the ~ of 2.9(e); additivity of wr and we (5.18(f)); the law wire_pi; the projection of an empty image is the cost of a noop; the law wire_nil with minusK(stub a, b) ~ diff(a, b) and 10·we ≥ 0.
- (d) Substitute s.rate = wr(a), s.err ≤ we(a) + G·fee and the bound on diff′ of 3.12(c) into delta_w′; with fee = fee(vol(K × I)), the right side minus the left side is at least (G^2 − 2G)·we(a) + (G^2 − 2G + 10)·we(b) + (G^2 − 2G − 10)·(we(k) + we(i)) + (G^2 − 12G)·fee ≥ 0, as G ≥ 12 and every we and fee is nonnegative (5.18(f), 1.5(b)).

Comparison with Shannon entropy, used by no statement here. OAI26TSF Definition 9.23 (p. 248) puts D(x, y) = 2e(x − y) − r_x − r_y, twice the Ruzsa distance H(X − Y) − H(X)/2 − H(Y)/2 of independent random variables (Tao10, (12), p. 4), which is nonnegative (Tao10, Lemma 2.1, p. 8) and satisfies a triangle inequality (Tao10, Theorem 1.10, (16), p. 5, proved in its Section 2); delta adds error buffers, and (b)–(d) are proved from the wallet laws, with no triangle inequality for delta; the library's counterpart of that triangle inequality is stated in SimultaneousFeasibilityOfPricesPartIII, clauses (c)–(d) of the section the family numbers 13. For independent random variables X, Y with finitely many values in an abelian group and a homomorphism φ, H(φ(X)) + H(Y) ≤ H(φ(Y)) + H(X − Y), the counterpart of 5.19(b); and H(X − Y) ≥ max(H(X), H(Y)), so 2H(X − Y) − H(X) − H(Y) ≥ 0, the counterpart of delta ≥ 0. Route: H(X − Y) ≥ H(X − Y | φ(Y)) = H(φ(X)) + H(X − Y | φ(X), φ(Y)), since φ(X) = φ(X − Y) + φ(Y) and φ(X) is independent of φ(Y); given (φ(X), φ(Y)) the variables X and −Y are conditionally independent, so H(X − Y | φ(X), φ(Y)) ≥ H(Y | φ(X), φ(Y)) = H(Y) − H(φ(Y)) (Tao10, Lemma 2.1, conditional form; conditional entropy and the chain rule as in EntropyAndSourceCoding §1.1). φ = id and φ = 0 give the two halves of the maximum.

*Needs:* §§1.5, 1.6, 2.9, 3.11, 3.12, 5.18 and 5.19.

Locators: OAI26lib PR/Discrepancy.lean (Wallet.delta, Sound.delta_nn, Sound.delta_ge, Sound.delta_comm, Sound.proj_exchange, Sound.rebate_nn, Sound.rebate_exchange); PR/Risk.lean (Wallet.risk, Execution.delta, Sound.proj_empty, Sound.risk_stub, Sound.delta_pi, Sound.risk_pi); proved in the collection's Lean development.

*Status:* definitions and T1.

**Checks.**
- *The execution bound needs G ≥ 12.* The coefficient of fee in the route of (d) is G^2 − 12G: 0 at G = 12, −11 at G = 11; the other coefficients are positive for G ≥ 5. Every scale has G ≥ 10^6.
- *Independence is needed in the Shannon comparison.* For X = Y a fair bit, H(X − Y) = 0 < log 2 = max(H(X), H(Y)).
- *A buffered lower bound.* delta(x, y) ≥ 9·(we(x) + we(y)): for x = y = one(s, α) with stamp error ε, delta(x, x) ≥ 18ε, while the unbuffered 2·diff − wr(x) − wr(y) is only ≥ −2ε.

### Examples

The one-slot bounds of 5.18(c); the supplier bounds on diff (5.19); the coefficients of the execution bound at G = 11 and G = 12, and independent versus equal fair bits (5.20).

### Dependencies

5.18 needs 1.5, 1.6, 2.8, 2.9, 2.10, 3.11 and 3.12. 5.19 needs 1.6, 2.9, 2.10, 3.11, 3.12 and 5.18. 5.20 needs 1.5, 1.6, 2.9, 3.11, 3.12, 5.18 and 5.19.

## Downstream consumers

- *The family.* SimultaneousFeasibilityOfPricesPartII proves the inventory theorem from 1.7, 3.12, 4.14, 4.17 and the price lemmas of Layer 5, and uses the working scales of 1.5 (it refers to the section with minor id N here as its 0.N); SimultaneousFeasibilityOfPricesPartIII states expeditions, their stages and laws on the vocabulary of Layers 1–3; SimultaneousFeasibilityOfPricesPartIV builds the wallet bank of a ready expedition (1.4, 1.5, 3.11, 3.12).
- *Realization.* SimultaneousArithmeticRealizationPartII and SimultaneousArithmeticRealizationPartIV use grids, shapes, scales, rolls and coupons (1.1, 1.5, 1.6), Part II through the Layer 0 of SimultaneousFeasibilityOfPricesPartII; SimultaneousArithmeticRealizationPartIII leaves the wallet bank of 3.12 and the inventory theorem to this family; the planned roadmaps SimultaneousArithmeticRealization and SimultaneousArithmeticRealizationPartV are to use shapes, tokens, scales, coupons, palettes and the contract (1.1–1.7), and Part V is to apply the inventory theorem to the wallet bank of a ready expedition.
- *Registers, retained places and flux.* The planned roadmaps GlobalAndLocalRegisters and its Parts III–V, InterpolationAtRetainedPlaces and its Parts II and III, and VerticalFluxReductionPartII are to use the vocabulary of Layers 1–2 and Same blocks.
- *Separation.* The planned roadmap SimultaneousNearMinimizers is to use 4.16 together with the strict form of the alternatives for convex sets, the second headline of ConvexAnalysisAndDuality §1.5.

## Scope and ownership

This roadmap owns: grids and shapes with the counting of slots by colour, for one modulus and for a finite alphabet for each colour (1.1); slot lists, contexts over arbitrary alphabets, clocks, queries and tables (1.1); catalogs, tokens, forks and the token catalog (1.2); the laws Invariant, LocalCore and Local on tables (1.3); blocks, bundles and the prices full, diff, proj, rebate, minusK and minusI (1.4); scales (1.5); rolls, coupons, ask and palettes (1.6); the inventory contract (1.7); the bookkeeping of Layer 2; stamps, ports, wallets, availability, moves, production, execution, the wallet laws and wallet banks (3.11–3.12); cabinets, books, the reduction to books, probes, atoms, excess, blending, baskets, plays and threats (4.14–4.15, 4.17); and the price lemmas of Layer 5. SimultaneousFeasibilityOfPricesPartII refers to the sections 1.1–1.7, 1.21, 2.8–2.10, 3.11, 3.12, 4.14, 4.15, 4.17 and 5.18–5.20 by the ids 0.N of its Layer 0, N the minor id here; these sections are stated here, all but 1.21 are owned here, and those ids stand for citations of them.

It leaves to named roadmaps:
- reads, tests, Can, determination and the order on tests to PressureLawsAndTaggedPackets §1.6, and the calculus of the order (transitivity, the sum rule, 0 ≤ T, shifts, ex(d, f) ≤ T exactly when T determines f at depth d) to PressureLawsAndTaggedPacketsPartIV §1.1(o);
- the alternatives for convex sets, separation from the open negative orthant and its strict form for compact sets, to ConvexAnalysisAndDuality §1.5, in that roadmap's generality (4.16 records the first under the family's number 16, and SimultaneousFeasibilityOfPricesPartII cites ConvexAnalysisAndDuality §1.5 for it directly);
- the inventory theorem and the seals of a wallet bank to SimultaneousFeasibilityOfPricesPartII; expeditions, stages and readiness to SimultaneousFeasibilityOfPricesPartIII; peeling, production and execution for a ready expedition, and its wallet bank, to SimultaneousFeasibilityOfPricesPartIV;
- Shannon entropy, conditional entropy and submodularity to EntropyAndSourceCoding §1.1, compared in 5.20 only; PressureLawsAndTaggedPacketsPartV states the Shannon inequalities with a homomorphism in the section it adds at the end of EntropyAndSourceCoding Layer 1, which it numbers 1.4 there, and 5.20 states the case it compares with and its route;
- the first fundamental theorem of asset pricing on a finite space (DiscreteTimeFinance §1.4), compared with the inventory theorem by SimultaneousFeasibilityOfPricesPartII.

The stitching of tests belongs in ActivationOfProjectedProducts Layer 2, the planned first part of the activation-inequality family of the same collection, whose 2.3(d) states it for an exact second test together with the price inequality that the costs of a kit satisfy on stitched tests; this roadmap states it in 1.21, for a second test at any ports, where 1.3 first needs it, and leaves that price inequality to ActivationOfProjectedProducts. Contexts here allow arbitrary alphabets, of which the contexts of a flow of PressureLawsAndTaggedPackets §1.7 are the case of desks with their symbol sets (1.1, Comparison). This roadmap does not treat number fields, environments or expeditions.

## Exact supplier contracts

### From Mathlib

- `ZMod` (the residues R = ℤ/m), `finsum` and finite sums, `Nat.card_fun` (Mathlib/SetTheory/Cardinal/Finite.lean: the number of maps between finite types), `Equiv.ofFiberEquiv` and `Equiv.ofFiberEquiv_map` (Mathlib/Logic/Equiv/Basic.lean: assembling bijections fibre by fibre), used in 1.1.
- `pow_le_pow_right₀` (monotonicity of powers of a base at least 1), in 1.5.
- `Multiset`, `Quotient`, `Finset.sum_le_card_nsmul` and `Finset.abs_sum_le_sum_abs` (bounds of finite sums), in 2.8–2.9.
- `Finset.expect` (the uniform average, Mathlib/Algebra/BigOperators/Expect.lean), `Finset.abs_expect_le`, `Finset.expect_le`, `Finset.expect_product`, `Finset.card_mul_expect`, `Finset.sum_range_sub`, `convexHull`, `Convex.sum_mem`, `Nat.ceil`, `Nat.ceil_lt_add_one`, `Finset.card_biUnion_le`, in 1.6, 1.7, 4.14 and 4.17.
- `geometric_hahn_banach_open` (Mathlib/Analysis/LocallyConvex/Separation.lean), named in the route of 4.16 as the input of ConvexAnalysisAndDuality §1.5.
- `LinearMap` and `Nat.card`, with `ZMod`, the carriers of the statements of 1.1(b) and 1.1(f) in `Suggested.lean`.

### From TauCetiRoadmap.PressureLawsAndTaggedPackets

- §1.6: ports with abelian groups of values; reads (a depth with an exact map or a probe label); tests as finite multisets of reads; pull-back, retiming and shifting of reads; "T determines f at depth d"; Can(T, r) and the order S ≤ T, with reflexivity, S ≤ S + T, the preservation of ≤ by pull-backs and the determination of an exact read's map at every lower depth. Assumed exactly as stated there.
- §1.7, compared only (1.1, 1.4): contexts of a flow, ent and rebates of requests.

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIV

- §1.1(o), the calculus of the order on tests: ≤ is transitive; 0 ≤ T; T ≤ S + T; S + T ≤ U if and only if S ≤ U and T ≤ U; shifts preserve ≤; ex(d, f) ≤ T if and only if T determines f at depth d, so ex(d, f) ≤ ex(e, f) for d ≤ e. Used in 1.21, 2.9 and 2.10.

### From TauCetiRoadmap.ConvexAnalysisAndDuality

- §1.5, *Alternatives for convex sets*, the last section of its Layer 1. For a finite nonempty set ι, ⟨p, x⟩ = Σ_i p_i·x_i on ℝ^ι and a *probability vector* p (every p_i ≥ 0, Σ_i p_i = 1), its two headlines: *separation from the open negative orthant*, a convex set s ⊆ ℝ^ι with no point all of whose coordinates are negative has a probability vector p with ⟨p, x⟩ ≥ 0 for every x ∈ s; and *strict separation from the closed negative orthant*, a compact convex set K ⊆ ℝ^ι with no point all of whose coordinates are nonpositive has a probability vector p with ⟨p, x⟩ > 0 for every x ∈ K. Both are routed there from Mathlib `geometric_hahn_banach_open` and `geometric_hahn_banach_compact_closed`. The first is used in 4.16 and 4.17(d)(i), with no hypothesis beyond those stated; the second is not used here.

### Compared only

- TauCetiRoadmap.EntropyAndSourceCoding §1.1 (entropy of finite labels, conditional entropy, conditioning reduces entropy, submodularity), in 5.20.
- TauCetiRoadmap.DiscreteTimeFinance §1.4 (the first fundamental theorem of asset pricing on a finite space), named in 3.13.

## References

- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, December 19, 2026 edition; machine-written, not peer reviewed. Section 9.2 with Definition 9.8 (p. 237), Theorem 9.9 and Definition 9.11 (p. 238), conditions Q1–Q7 and H1–H5 (pp. 238–239), the hypotheses on successive tests (p. 240), the score bound for several demands on one input (p. 241); Section 9.3 with Definition 9.17 (p. 242), Definition 9.18 (p. 243), Definitions 9.20–9.21 with (9.1) (p. 246), (9.2) and Definition 9.22 (p. 247), Definition 9.23 and the proof of (9.2) (p. 248); Definition 8.3 (p. 168).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI/NumberTheory, commit 25d68c0; machine-written, not refereed; consulted as text. Under lean/OAI/NumberTheory/EllipticRank: Gems (Shape, Catalog, Token, Laws), LEX/Stitch, Inv (Block, Bundle, Scale, Spacing, Palette, Contract, Wallet, Bank, Theorem, Book, Filing, BookReduction, Probe, Atom), Inv/API, Inv/Game, Inv/Quote (Mix, Convex, Expect) and Inv/Price, file by file in the Locators.
- [Tao10] T. Tao, *Sumset and inverse sumset theory for Shannon entropy*, Combin. Probab. Comput. 19 (2010), 603–639; cited in the numbering and pages of arXiv:0906.4387v5: the Ruzsa distance, (12), p. 4; Theorem 1.10 with the triangle inequality (16), p. 5; Lemma 2.1, p. 8, and the proof of (16) in Section 2, pp. 8–9.
