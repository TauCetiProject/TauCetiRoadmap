# Roadmap: obstruction to mixing

**Summary.** The results this roadmap ultimately serves are arithmetic, and the source collection's formal assemblies reach them from named inputs: for elliptic curves over ℚ, every zero of the completed L-function lies on the central line Re s = 1 (ZerosOfEllipticLFunctions) and the rank equals the order of vanishing of the L-function at s = 1 (RankAndOrderOfVanishing); abelian varieties over number fields have finite Tate–Shafarevich groups (TateShafarevichFiniteness). It serves them through ObstructionToMixingPartII and ObstructionToMixingPartIII, whose veto shows, from a sampling property alone, that for every large hyperreal L some internal stock fitting the environment of L admits no expanding net of the stated sizes for any active action on an object of length 1 without 2-torsion; those assemblies take that conclusion as a hypothesis. This first part builds the finite design the veto runs, and the obstruction it ends in.

Layers 1 and 3–5 are about real numbers, natural numbers and finite sets. A *stage* is a power of two n ≥ 2^40 with a real L between n^(5·10^6) and e^n; it fixes d = n^200, s = exp(−n^40) and the capacities of four hues, red, blue, mark and fog. A *shape* is a vector of counts below those capacities; its *price* is 2^(bits + 4cat)·B^d/P^(d+8), the dials P and B being sums of exponentials of the counts. The *one-bit step*, raising one count by one, is realised as a convolution of boxes in [−1/2, 1/2]^d, through a two-register coder, tiles, a sampled suite of designs, a decoder and lexicographic scores; *media* are finite sets of tapes with commuting reads and writes, built from idempotent splittings of abelian groups. Layer 2 works in every length category C at every scale G: a *cube* is a family of subobjects of an object V, indexed by the internal boards of an internal stage and joined by edge maps, whose dimensions follow the prices of Layer 1 up to an error small against the signal.

Its headline theorems:

- *The cube obstruction.* For every scale G, every signature, every length category C at G, every object V of C and every internal stage, there is no cube. Behind it stands the stencil inequality, a packing bound for subobjects indexed by the 4096 glyphs whose leakage is large on the diagonal and small between orthogonal glyphs.
- *Exact price reciprocity.* For every move s → t of a shape along a hue i by k, P(t)B(s) − q(k)P(s)B(t) = x(k)·defect(erase_i s), with q(k) = 2^(k/d), x(k) = q(k) − 1 and defect = 1 − (P − 1)(B − 1). Hence price(t)/price(s) = (1 − toll)^d(1 − tax)^8 with toll and tax in [0, 1], and filling the fog costs the third-order signal: |1 − price/unit − signal·count| ≤ n^(−43) for every shape with a full fog.
- *The one-bit step is injective.* For every rise, the tile assignment and the final register state of the two-register coder together determine the pass and the tile index, and there are at most s^80000·2^(cat + bit) final states.
- *Lanes.* For every medium of a stage and every board s, the lanes of s, the tapes whose reads stay below the widths of the pending hues, number exactly 2^(bits(s) + 4cat).

HyperfiniteLengthCategories and its Parts II and III supply the internal types, the scales with their residue fields R_G, and the length categories with their products and iterated composites on which the cubes are built. ApproximateNashEquilibria supplies the sampling theorem that yields regular suites, ActivationOfProjectedProductsPartII the knots of a uniform grid, and ContinuousRankLatticesAndFiltrationsPartIII the laws of relative rank, read with values in an ordered abelian group.

## How to read the build

Below, Layer 0 states two general tools: environments with the logarithmic comparisons Up and Close, and a packing inequality for relative ranks in a lattice valued in an ordered abelian group. Layer 1 defines stages, shapes, the dials P and B, prices with their exact reciprocity, the leading interaction and the signal of the fog, and the frequencies and grid counts used later. Layer 2 defines boards and cubes in a length category, completes them along hues by iterated composites, legal in their data (2.30), and proves the cube obstruction through a 49-slot code. Layer 3 builds the one-bit step: rises, boxes, the palette, the two-register coder, the assignment of tiles and the tiles themselves. Layer 4 proves retention under random translations, constructs regular suites by sampling, and states the decoding automaton and the selection by scores. Layer 5 splits abelian groups by idempotents, builds the tape space and media, and counts lanes and fibres of steps.

## Conventions

- **Numbering.** The other parts of the family cite this roadmap by short references §1–§27 with clause letters. Section k of that numbering is section L.k here, L being its layer, and the clause letters are kept: §12(c) is §2.12(c), §21(a) is §4.21(a).

  | Cited as | Here | Subject |
  | --- | --- | --- |
  | §§1–7 | 1.1–1.7 | stages; shapes; dials and reciprocity; the leading interaction; prices; unit, signal and count; frequencies and grid counts |
  | §§8–12 | 2.8–2.12 | boards; cubes; completions and drops; faces and inks; the cube obstruction |
  | §§13–18 | 3.13–3.18 | rises; boxes; the palette; the two-register coder; the assignment of tiles; tiles |
  | §§19–22 | 4.19–4.22 | retention; regular suites; clearance and the decoding automaton; tones and scores |
  | §§23–27 | 5.23–5.27 | idempotent splittings; blocks and steps; the tape space; media and lanes; diamonds and fibres |
  | — | 0.28, 0.29, 2.30 | environments and logarithmic comparison; packing by relative rank; iterated composites legal in their data |

  The clauses 2.12(d), 4.22(d), 5.26(e) and 5.27(d) have no counterpart in that numbering.
- **Sources and statuses.** OAI26TSF is the manuscript, cited by printed numbers and pages, and compared only: no route takes an input from it. OAI26lib is its formal library at commit 25d68c0; a Locators line names files under lean/OAI/NumberTheory/EllipticRank (Geo/…, FW/…, HX/…, Housing/…, XTR/…), or gives a file's full path, and declarations in plain type, the library's names and not Lean names of this roadmap. Both texts are machine-written and unrefereed.
  - Every section carries a status. *T1*: the route written is complete from Mathlib, the cited sections of the named roadmaps and earlier sections. *T2*: the statement is exact and the route names the library's steps in order. A section that only defines has status *definition*; 5.23 has status *T1 (algebra)*.
  - Every statement of 1.1–5.27 taken from the collection, and 0.28 and 2.30, has a declaration with a closed term at its locator and is proved in the collection's Lean development; none of the files named contains `sorry` or an axiom. Nothing is built here. The general forms 0.29, 2.12(d), 4.22(d), 5.26(e) and 5.27(d), the Checks and the worked values are written here, each with its own route.
- **The stage and its constants.** From 1.1 on, p is a stage with its natural n and real L (1.1), and every constant is p's: N = n as a real, A = n^500, d = n^200, s = exp(−n^40), w = n^100, marker = n^120, spec = n^140, cat = n^90, and the environment e(p) with zmin = e^L, M = exp(L^20) and ε = exp(−L^30). In every estimate, d is n^200 and a power of s is a power of exp(−n^40); e(p) is always this environment, and e^x the exponential. The letter s also names a shape, a board or a scene, and e the shape erase_i s in a route, the tolerance of the packing (0.29, 2.12(a)) and the extra register of 3.16; n also names the number of indices in 0.29, the number of cells or the grid size in the Knots item, 1.7(c) and 4.19–4.21 (whose estimates write the stage's natural as N) and the length in 2.30, and w the width of a grid in the Knots item, 1.7(c) and 4.19 and the score in the route of 2.30; each such use is named where it is introduced. The widths and tolerances of the general statements of 1.7 are named ρ and η.
- **Hues.** The hues are red, blue, mark and fog, with capacities full(red) = w, full(blue) = 47w, full(mark) = marker and full(fog) = spec. "Non-fog" means red, blue or mark.
- **Citing the length-category roadmaps.** On the *Needs:* lines and in the Dependencies paragraphs, a section of HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII or HyperfiniteLengthCategoriesPartIII is written as the roadmap's full name followed by the id of the section's heading there, one id per item (`HyperfiniteLengthCategoriesPartIII 3.12`); everywhere else it carries the section sign. Every such id is that roadmap's, never this roadmap's section of the same number.
- **Knots.** For n ≥ 1, w ∈ ℝ and i < n, knot_n(w, i) = (i + 1/2)·w/n − w/2, the centres of n equal cells of [−w/2, w/2] (ActivationOfProjectedProductsPartII §4.14(e)). The subscript n names the number of cells, and each use below names it.
- **Frequencies.** For a finite type α and a predicate P on it, freq_α P (or freq_(x∈α) P(x)) is the number of points satisfying P divided by #α, as a real number: Mathlib's `Finset.dens` of the set of those points, cast to ℝ. On an empty type it is 0.
- **Junk values.** ⌊x⌋ and ⌈x⌉ of a real are the integer floor and ceiling, and a floor that defines a natural number is taken of a nonnegative argument. Natural subtraction truncates at 0 only where the difference is known to be nonnegative (bits, 1.2); the count of 1.6 and every quotient of counts are computed in ℝ. Division by zero gives 0. Nat.card of an infinite type is 0 (5.23). In R_G, res sends every element that is not moderate to 0 (HyperfiniteLengthCategoriesPartII §2.6(b)).
- **Conventions with a witness.**
  - *Up and Close.* Up(a, x, y) bounds x above by e^a·y and asks x ≥ 0: Up(0, x, y) is 0 ≤ x ≤ y, Up(0, 2, 1) fails and Up(log 2, 2, 1) holds; Close(0, x, y) is x = y ≥ 0 (0.28).
  - *Moves raise counts.* A move along i by k adds k to the count at i, so it adds k to bits and does not raise the price (1.5(a)); q(k) = 2^(k/d), so q(d) = 2.
  - *Reciprocity.* The identity of 1.3(d) is a polynomial identity in P(e), B(e), q(s_i) and q(k), e = erase_i s; at P(e) = 21/10, B(e) = 19/10, q(s_i) = 3/2 and q(k) = 5/4 both sides equal 1/400, while the same expression without the factor q(k) is 1121/1200 (1.3, Checks).
  - *Glyphs.* cross((0, 0, 0), (0, 0, 1)) = 2, so these glyphs are orthogonal; cross((0, 0, 0), (0, 1, 1)) = 1, so these are not; and no glyph is orthogonal to itself, cross(x, x) = 3 (2.8).
  - *Count.* count = 1 + ((n_red + n_blue − w)/w)·(n_mark/marker) in ℝ; it is 48 at the terminal board and 0 when n_red = n_blue = 0 and n_mark = marker (2.8(c)).
- **Words with other meanings.** An *idempotent* of an abelian group X here is an additive P : X → X with P∘P = P (Mathlib's `IsIdempotentElem` for the endomorphism ring); the collection calls it a prism, and it is not a prism of PressureLawsAndTaggedPacketsPartIII or ActivationOfProjectedProductsPartIV, nor a prism of prismatic cohomology. *Mixing* is not the mixing of Markov chains of PerfectSamplingAndMixingTimes. A *cube* (2.9) is not a cube of flags of ExtractionOfGaussianFlags. A *stage* (1.1) is not a stage of SimultaneousArithmeticRealization, of PressureLawsAndTaggedPacketsPartV, of HyperfiniteLengthCategories §0.14 or of ActivationOfProjectedProductsPartIV §2.4, and a *shape* (1.2) is not a shape of SimultaneousFeasibilityOfPrices. The *stencil inequality* (2.12(d)) is about no stencil of ActivationOfProjectedProductsPartIV §1.1, and the *tapes* of a medium (5.26) are not the tapes that a stage of ActivationOfProjectedProductsPartIV §2.4 prices. The *pack* of a cube (2.9) is not a packed piece of ObstructionToMixingPartII, and the *decoding automaton* (4.21) is not the decoder of ControlledPermutationNetworks. *Length category* is the collection's term of HyperfiniteLengthCategoriesPartIII §2.4, not an abelian category of finite length. *lanes* (1.5) is a number, 2^(bits + 4cat); *Lanes(s)* (5.26) is a set of tapes, and 5.26(d) says the two agree. An *environment* (0.28(a)) is a tuple (d, s, zmin, M, ε) of numbers; it is not an environment of ActivationOfProjectedProducts §1.1(a), which is a number field with a scene, costs, a kit and units of depth and price.
- **Formal statements.** `Suggested.lean` states, against the pinned Mathlib, the packing inequality 0.29 (`packing_by_relative_rank`), the reciprocity 1.3(d) (`CountShape.IsMove.dial_reciprocity`), the factorisation of the price ratio in 1.5(a) with its bounds (`CountShape.IsMove.price_ratio_eq`), the fog drop 1.6(c) (`CountShape.fog_drop`), the injectivity of the one-bit step with its count of final states 3.17(c) (`OneBitRise.assign_tail_injective`, `OneBitRise.ncard_tails_le`), and the lane count 5.26(d) for every medium of a stage, as 5.26(e) says (`TapeMedium.card_lanes`), with only the definitions these statements need; each section below names the declarations of its own objects on a line opening with "Lean:". The medium of the lane count is a parameter, never a chosen one, so no definition there rests on a theorem left open. Layer 2 needs internal types, transfer, legality, the residue fields R_G and length categories at a scale, which the pinned libraries do not have; its statements, the headline 2.12(c) and the stencil inequality 2.12(d) among them, are stated in this README only. The other sections of Layers 0, 1 and 3–5 (the calculus 0.28, the injectivity 3.16(d), the regular suites 4.20, the selection 4.22, the splittings 5.23 and the fibres 5.27 among them) are the steps toward those theorems and are stated in this README with their Checks.

## Layer 0: Logarithmic comparison and packing by relative rank

This layer states two general tools that the later layers apply: environments with the comparison of two nonnegative reals up to a factor e^a, and a packing inequality for relative ranks of an isotone valuation with values in a linearly ordered abelian group.

### 0.28 Environments and logarithmic comparison

(a) An *environment* is a natural number d with real numbers s, zmin, M and ε. It is *valid* if 1000 ≤ d, s > 0, d²·s ≤ 1, s^(−1000) ≤ zmin ≤ M, ε > 0 and ε·M^10 ≤ 1.

(b) For real a, x and y, *Up(a, x, y)* means 0 ≤ x ≤ e^a·y, and *Close(a, x, y)* means Up(a, x, y) and Up(a, y, x).

Prove:

- (c) *Up.* Up(a, x, y) gives y ≥ 0 and (1 − a)·x ≤ y, and x ≤ (1 + b)·y whenever 0 ≤ b ≤ 1 and a ≤ b/2. Up(a, x, y) and a ≤ a′ give Up(a′, x, y); 0 ≤ x ≤ y gives Up(0, x, y); x, y ≥ 0 and x ≤ (1 + a)·y give Up(a, x, y). Up(a, x, y) and Up(b, y, z) give Up(a + b, x, z); Up(a, x, y) and Up(b, x′, y′) give Up(a + b, x·x′, y·y′); Up(a, x_i, y_i) for every i of a finite family gives Up(a, Σx_i, Σy_i); Up(a, x, y) gives Up(n·a, x^n, y^n) for every natural n; and Up(a, x, y) with x > 0 gives y > 0 and Up(a, 1/y, 1/x).
- (d) *Close.* Close(0, x, x) for x ≥ 0; Close is symmetric; Close(a, x, y) and Close(b, y, z) give Close(a + b, x, z); Close widens in a; Close(a, x, y) and Close(b, x′, y′) give Close(a + b, x·x′, y·y′) and Close(a + b, x/x′, y/y′); Close(a, x, y) gives Close(n·a, x^n, y^n) and Close(a, 1/x, 1/y), with 1/0 = 0; and Close(a, x_i, y_i) for every i of a finite family gives Close(a, Σx_i, Σy_i).
- (e) *From and to absolute errors.* If y ≥ 0, 0 ≤ a ≤ 1 and |x − y| ≤ (a/2)·y, then Close(a, x, y). If Close(a, x, y), 0 ≤ b ≤ 1 and a ≤ b/2, then |x − y| ≤ b·y.

Route (T1). e^a ≥ 1 + a and e^(−a) ≥ 1 − a for every real a (Mathlib `Real.add_one_le_exp`). (c): y ≥ e^(−a)·x ≥ (1 − a)·x; e^a ≤ e^(b/2) ≤ 1 + b on 0 ≤ b ≤ 1, by convexity of b ↦ e^(b/2) and the values at 0 and 1 (e^(1/2) < 2); the rest multiplies, adds or composes the defining inequalities, all of whose terms are nonnegative, and e^(na) = (e^a)^n. If x > 0 then y ≥ e^(−a)·x > 0, and x ≤ e^a·y gives 1/y ≤ e^a/x. (d): Close(a, x, y) with x = 0 forces y ≤ e^a·0 = 0, so both inverses are 0; otherwise (c). (e): from |x − y| ≤ (a/2)·y, x ≥ y/2 ≥ 0, x ≤ (1 + a)·y and y ≤ x + (a/2)·y, so (1 − a/2)·y ≤ x and y ≤ (1 + a)·x, as (1 + a)(1 − a/2) ≥ 1 for 0 ≤ a ≤ 1; then (c). The converse: x ≤ (1 + b)·y by (c), and x ≥ e^(−a)·y ≥ (1 − b)·y.

*Needs:* Mathlib `Real.exp`, `Real.add_one_le_exp`, `Real.exp_le_exp`.

Locators: OAI26lib Housing/Basic.lean (Env, Env.Valid); Housing/Ratio.lean (Up, Close, and in the namespaces Up and Close: right, lower, upper, widen, of_le, of_linear, refl, trans, mul, add, pow, pos, inv, sum, symm, of_abs, abs, div).

This section belongs with the environments and the logarithmic comparison that SimultaneousArithmeticRealization plans; it is stated here because Layers 1, 3 and 4 use it.

*Status:* definitions; (c)–(e) T1.

**Checks.**

- *The degenerate width.* Up(0, x, y) is 0 ≤ x ≤ y and Close(0, x, y) is x = y ≥ 0; Up(0, 2, 1) fails while Up(log 2, 2, 1) holds, 2 ≤ 2·1.
- *Negative widths.* Close(a, 1, 1) fails for every a < 0, since 1 ≤ e^a·1 fails; reflexivity is stated at width 0 and widening, not at every width.
- *The constant of (e).* With a = 1, y = 1 and x = 1/2, |x − y| = a/2·y and Close(1, 1/2, 1) holds (1 ≤ e·1/2); with x = 0, |x − y| = 1 > a/2·y, and Close(1, 0, 1) fails, since 1 ≤ e·0 fails.
- *A valid environment.* d = 1000, s = 10^(−6), zmin = M = 10^6000 and ε = 10^(−60000) satisfy every clause of (a): d²s = 1 and εM^10 = 1, both with equality.

### 0.29 Packing by relative rank

Let L be a lattice with a least element ⊥, Γ a linearly ordered abelian group and v : L → Γ an isotone valuation: v(a ⊔ b) + v(a ⊓ b) = v(a) + v(b), and a ≤ b implies v(a) ≤ v(b) (the conditions (V1) and (V2) of ContinuousRankLatticesAndFiltrationsPartIII, read in Γ by HyperfiniteLengthCategoriesPartIII §0.21). Put rel(a, b) = v(a) − v(a ⊓ b). Natural multiples in Γ are repeated sums.

Prove: let ι be a finite type with n elements, D ∈ L, and X, Y : ι → L with X_i ≤ D for every i; let r, e ∈ Γ with e ≥ 0, rel(X_i, Y_i) ≥ r for every i, and rel(X_j, Y_i) ≤ e whenever i ≠ j. Then n·r − (n(n − 1)/2)·e ≤ v(D) − v(⊥), and hence n·(r − n·e) ≤ v(D) − v(⊥).

Lean: `packing_by_relative_rank` states both inequalities, with (V1) and (V2) as hypotheses on v and (n(n − 1)/2) written as n choose 2.

Route (T1). List ι as i_1, …, i_n and let U_j be the join of X_(i_1), …, X_(i_j), with U_0 = ⊥. By ContinuousRankLatticesAndFiltrationsPartIII §2.1(b), read in Γ, rel(a, b) = v(a ⊔ b) − v(b), so rel(a ⊔ b, c) = rel(a, b ⊔ c) + rel(b, c). For an index i not among i_1, …, i_j, induction on j with §2.1(e) there (rel decreasing in its second argument) gives rel(U_j, Y_i) ≤ j·e, starting from rel(⊥, Y_i) = 0. The triangle inequality §2.1(d) there gives r ≤ rel(X_i, Y_i) ≤ rel(X_i, U_j) + rel(U_j, Y_i), and rel(X_i, U_j) = v(U_j ⊔ X_i) − v(U_j); so v(U_(j+1)) − v(U_j) ≥ r − j·e. Summing over j = 0, …, n − 1 gives v(U_n) − v(⊥) ≥ n·r − (n(n − 1)/2)·e, and U_n ≤ D with (V2) gives the claim. The second form follows since (n(n − 1)/2)·e ≤ n²·e for e ≥ 0. Only (V1), (V2) and the laws of an ordered abelian group are used: neither v(⊥) = 0 nor modularity of L.

*Needs:* HyperfiniteLengthCategoriesPartIII 0.21; ContinuousRankLatticesAndFiltrationsPartIII §2.1; Mathlib `Lattice`, `OrderBot`, `LinearOrder`, `IsOrderedAddMonoid`, `Finset.sum_range_id_mul_two`.

Locators: written here, as the general form of OAI26lib FW/Stencil.lean finite_peel, which proves the case of subobjects of an object of a length category with v = dim (2.12(a)).

This section belongs with ContinuousRankLatticesAndFiltrationsPartIII §2.3, whose laws of relative rank it extends to finite configurations, read in Γ as HyperfiniteLengthCategoriesPartIII §0.21 reads them; it is stated here because 2.12 applies it.

*Status:* T1.

**Checks.**

- *Coordinate lines attain it.* In the subspaces of Kⁿ with v = dim, let X_i be the i-th coordinate line and Y_i the span of the other coordinate lines. Then rel(X_i, Y_i) = 1 and rel(X_j, Y_i) = 0 for j ≠ i, so r = 1, e = 0, and the bound n ≤ dim Kⁿ = n is an equality.
- *Off-diagonal leakage must be paid for.* In K² take three distinct lines X_1, X_2, X_3, Y_i = 0 and D = K². Then rel(X_i, Y_i) = 1 = r and rel(X_j, Y_i) = 1 = e. The bound reads 3 − 3 = 0 ≤ 2, and the weaker form 3·(1 − 3) = −6 ≤ 2; the same bound without the e-term, 3 ≤ 2, is false.
- *n = 0 and n = 1.* For n = 0 the claim is 0 ≤ v(D) − v(⊥), which is (V2). For n = 1 it is r ≤ v(D) − v(⊥), and indeed rel(X, Y) = v(X) − v(X ⊓ Y) ≤ v(X) − v(⊥) ≤ v(D) − v(⊥).
- *Values that are not archimedean.* On the chain ⊥ < a < b with v = (0, 0), (0, 1), (1, 0) in ℤ × ℤ ordered lexicographically, X_1 = b, Y_1 = a, D = b: rel(b, a) = (1, −1) = r and the bound (1, −1) ≤ (1, 0) holds; no real-valued argument applies to these values.

### Examples

The subspaces of a finite-dimensional vector space with the dimension, as a lattice with an isotone valuation in ℤ; chains valued in ℤ × ℤ ordered lexicographically; the subobjects of an object of a length category at a scale with the dimension in R_G (HyperfiniteLengthCategoriesPartIII §3.9(c)). The environment e(p) of a stage (1.1(b)).

### Dependencies

0.28 uses Mathlib's real exponential only. 0.29 uses HyperfiniteLengthCategoriesPartIII 0.21 and ContinuousRankLatticesAndFiltrationsPartIII §2.1, read in Γ, and Mathlib's lattices and ordered groups.

## Layer 1: Stages, shapes and prices

This layer fixes a stage and its constants, defines shapes of four hues and their moves, the dials P and B with the defect and its exact reciprocity, the leading interaction, prices with their tolls and taxes, the unit, signal and count, and the frequencies, grid counts and coarse comparisons that Layers 3 and 4 use.

### 1.1 Stages and their envelope

A *stage* p consists of natural numbers n and half and a real number L with 2^40 ≤ n, n a power of two, (n^500)^10000 ≤ L ≤ e^n and 1 ≤ half ≤ L. Its constants are N = n as a real, A = n^500, w = n^100, marker = n^120, spec = n^140 and cat = n^90. For a natural q and a real L, the *envelope* of (q, L) is the environment (0.28(a)) with d = q^200, s = exp(−q^40), zmin = e^L, M = exp(L^20) and ε = exp(−L^30); e(p) is the envelope of (n, L), and margin = s^100.

Lean: `MixingStage`, with `MixingStage.realN`, `MixingStage.bigA`, `MixingStage.dim`, `MixingStage.wUnit`, `MixingStage.markCap`, `MixingStage.fogCap`, `MixingStage.catWidth` and `MixingStage.sEnv` for N, A, d, w, marker, spec, cat and s.

Prove, for every stage:

- (a) s ≤ L^(−100000); s^(−100000) ≤ zmin; zmin^100000 ≤ M; and ε ≤ M^(−100000).
- (b) e(p) is valid (0.28(a)).
- (c) (s^(−10000))^d ≤ zmin; s^(−100000) ≤ 2^cat; and 2^d ≤ zmin.

Route (T1). Throughout, N ≥ 2^40 and N^(5·10^6) ≤ L ≤ e^N. (a) L ≤ e^N gives L^100000 ≤ exp(10^5·N) ≤ exp(N^40) = 1/s; 10^5·N^40 ≤ N^(5·10^6) ≤ L gives the second; 10^5·L ≤ L^20 and 10^5·L^20 ≤ L^30 the last two. (b) d = N^200 ≥ 1000; d²·s = N^400·exp(−N^40) ≤ 1 because 400·log N ≤ N^40; s^(−1000) ≤ s^(−100000) ≤ zmin ≤ zmin^100000 ≤ M by (a); and ε·M^10 = exp(10·L^20 − L^30) ≤ 1. (c) 10^4·N^240 ≤ L; 10^5·N^40 ≤ N^90·log 2; and N^200·log 2 ≤ L.

*Needs:* 0.28; Mathlib `Real.exp`, `Real.log`, `Real.exp_le_exp`, `Real.exp_log`.

Locators: OAI26lib Geo/Envelope.lean (envelope); Geo/Stage.lean (Stage, e, A, w, marker, spec, cat, N and their casts); Geo/Hierarchy.lean (s_rule, zmin_rule, M_rule, eps_rule, valid, grid_budget, cat_reserve, lane_budget).

*Status:* T1.

**Checks.**

- *The least stage.* At n = 2^40 and L = A^10000, the second budget of (c) compares log(10^5·N^40) ≈ 1120.5 with log(N^90·log 2) ≈ 2495.0 (natural logarithms of the two exponents), and the first clause of (a) compares log(N^40) ≈ 1109.0 with log(10^5·log L) ≈ 30.3.
- *The lower bound on L is used.* The value L = N satisfies L ≤ e^N but not N^(5·10^6) ≤ L, and for it the last budget of (c), N^200·log 2 ≤ L, fails.

### 1.2 Hues, shapes and moves

The capacities satisfy w ≤ full_i ≤ spec for every hue i, and full_i ≤ marker for every non-fog hue i. A *shape* is a count n_i ∈ ℕ with n_i ≤ full_i for each hue i, such that some non-fog hue is full (n_i = full_i). Its bits are bits = Σ_i n_i − w, a natural number since a full non-fog hue has count at least w. For a hue i, finish_i sets n_i to full_i; erase_i sets n_i to 0 if the result is a shape and changes nothing otherwise. A *move* s → t along i by k ∈ ℕ is a pair of shapes with t_j = s_j for j ≠ i and t_i = s_i + k.

Lean: `MixingHue`, `MixingStage.capacity`, `CountShape`, `CountShape.bitCount`, `CountShape.eraseAt` and `CountShape.IsMove`.

Prove:

- (a) A move s → t along i by k has bits(t) = bits(s) + k, s_i + k ≤ full_i, k ≤ spec, s_i < full_i if k > 0, and t = s if k = 0.
- (b) s → finish_i s is a move along i by full_i − s_i; erase_fog s → s is a move along fog by s_fog; and if s_i < full_i, then erase_i sets the count at i to 0 and erase_i s → s is a move along i by s_i.

Route (T1). The capacities: w ≤ 47w ≤ n^20·w = marker ≤ spec, since 47 ≤ n^20 for n ≥ 2^40. Sums over the four hues. erase_i keeps a full non-fog hue j ≠ i of s; such a j exists because either i = fog, or s_i < full_i and i is not the full hue.

*Needs:* 1.1; Mathlib `Finset.sum`.

Locators: OAI26lib Geo/Shape.lean (Hue, full, full_lo, full_hi, full_mark, Shape, bits, finish, erase, Move, Move.bits, Move.le, Move.lt, Move.k_le, Move.zero, finish_move, fog_move, erase_move in Geo/Pitch.lean).

*Status:* T1.

**Checks.**

- *Base.* The count with n_red = w and 0 elsewhere is a shape with bits 0. The zero count is not a shape: no non-fog hue is full.
- *An erase that does nothing.* At the base shape, red is the only full non-fog hue, so setting it to 0 leaves no shape and erase_red returns the base unchanged; (b) excludes this case by its hypothesis s_red < full_red.

### 1.3 Chips, the two dials and reciprocity

Put chip = log 2/d, path(k) = k·chip, q(k) = e^(path k), x(k) = q(k) − 1 and y(k) = 1 − e^(−path k) for k ∈ ℕ; ox = path(w) − 20·path(cat), bias = 2·path(w)·path(marker) + N^(−186) and oy = ox − bias. For a shape with counts n_i, the two *dials* are P = 2 + (Σ_i x(n_i) − ox) and B = 2 − (Σ_i y(n_i) − oy), and defect = 1 − (P − 1)(B − 1).

Lean: `MixingStage.chipLen`, `MixingStage.pathLen`, `MixingStage.qFactor`, `MixingStage.xRise`, `MixingStage.yFall`, `MixingStage.xOffset`, `MixingStage.biasTerm`, `MixingStage.yOffset`, `CountShape.dialP`, `CountShape.dialB` and `CountShape.defectOf`; the reciprocity of (d) is `CountShape.IsMove.dial_reciprocity`.

Prove:

- (a) q(k)^d = 2^k; q(k + l) = q(k)q(l); x(k + l) = x(k) + q(k)·x(l); y(k + l) = y(k) + y(l)/q(k); q(k)·y(k) = x(k); and x(k) − y(k) = x(k)·y(k).
- (b) path(k) ≤ x(k) and y(k) ≤ path(k). For k ≤ spec: |x(k) − path(k)| ≤ path(k)², |y(k) − path(k)| ≤ path(k)², x(k) ≤ 2·path(k) and path(k)/2 ≤ y(k). Moreover 0 < ox ≤ path(w), 0 < oy ≤ path(w), |ox − path(w)| ≤ 30·path(cat) and |oy − path(w)| ≤ 30·path(cat).
- (c) For every shape |P − 2| ≤ N^(−59) and |B − 2| ≤ N^(−59), so P, B ∈ [3/2, 5/2]; 2 + 20·path(cat) ≤ P; and B ≤ 2.
- (d) For a move s → t along i by k: P(t) = P(s) + q(s_i)·x(k) and B(t) = B(s) − y(k)/q(s_i). If s_i = 0, then defect(t) = defect(s) + y(k)(P(s) − 2) + x(k)(2 − B(s)). *Reciprocity:* P(t)·B(s) − q(k)·P(s)·B(t) = x(k)·defect(erase_i s).

Route (T1).
- (a) Laws of the exponential; q(k)^d = exp(k·log 2).
- (b) e^a ≥ 1 + a, and |e^a − 1 − a| ≤ a² for |a| ≤ 1 (Mathlib `Real.abs_exp_sub_one_sub_id_le`), with path(spec) = log 2·N^(−60) ≤ 1; bias ≤ 2(log 2)²·N^(−180) + N^(−186) ≤ 10·path(cat) = 10·log 2·N^(−110).
- (c) Σ_i x(n_i) ≤ 2·path(Σ_i n_i) ≤ 8·log 2·N^(−60) (each n_i ≤ full_i ≤ spec, 1.2) and ox ≤ log 2·N^(−100), so |Σ_i x(n_i) − ox| ≤ 8·log 2·N^(−60) + log 2·N^(−100) ≤ N^(−59), and likewise for B. A full non-fog hue i has x(n_i) ≥ path(w), so P ≥ 2 + path(w) − ox = 2 + 20·path(cat); it also has y(n_i) ≥ path(n_i) − path(n_i)² ≥ path(w) − path(cat) ≥ ox ≥ oy, since path(spec)² ≤ path(cat); so B ≤ 2.
- (d) (a) at the hue i. For the defect, expand and use x(k) − y(k) = x(k)y(k). For reciprocity: if k = 0, then t = s and x(0) = 0, and both sides vanish. If k > 0, then s_i < full_i (1.2(a)), so e = erase_i s has count 0 at i (1.2(b)); with Q = q(s_i), P(s) = P(e) + x(s_i), B(s) = B(e) − y(s_i), P(t) = P(e) + x(s_i + k) and B(t) = B(e) − y(s_i + k), and expanding with 1/Q = 1 − y(s_i), the left side is (q(k) − 1)(1 − (P(e) − 1)(B(e) − 1)).

*Needs:* 1.1; 1.2; Mathlib `Real.exp`, `Real.add_one_le_exp`, `Real.abs_exp_sub_one_sub_id_le`.

Locators: OAI26lib Geo/Chip.lean (chip, path, q, x, y, ox, bias, oy, q_add, q_pow, x_add, y_add, qy, collision, x_lo, y_hi, x_close, y_close, x_rule, y_rule, ox_le, oy_le, ox_rule, oy_rule); Geo/Pitch.lean (P, B, defect, P_tight, B_tight, P_rule, B_rule, P_ge, B_le, Move.P_eq, Move.B_eq, Move.defect_eq, Move.reciprocity). OAI26TSF §12.4.2, the paragraph on widths and volumes of the boxes (p. 342), defines its two dials as sums of e^(w/d) − 1 and e^(−w/d) − 1 over a signed list of widths, with negative full widths and a dummy width; here a count k has width k·log 2, and the offsets ox and oy take the place of the negative and dummy widths.

*Status:* T1.

**Checks.**

- *Reciprocity is exact, and q(k) cannot be dropped.* At P(e) = 21/10, B(e) = 19/10, q(s_i) = 3/2 and q(k) = 5/4, both sides of the reciprocity are 1/400; the expression P(t)B(s) − P(s)B(t), without q(k), is 1121/1200.
- *A full doubling.* At k = d: q(d) = 2, x(d) = 1 and y(d) = 1/2, and x − y = 1/2 = x·y, as (a) says.
- *The lower bound on P is sharp.* At the base shape (n_red = w, every other count 0), P − 2 = x(w) − ox = 20·path(cat) + (x(w) − path(w)), and 0 ≤ x(w) − path(w) ≤ path(w)² = (log 2)²·N^(−200): the bound 2 + 20·path(cat) ≤ P of (c) is attained there up to (log 2)²·N^(−200), while 2 − B = y(w) − oy = 20·path(cat) + bias − (path(w) − y(w)) ≥ 0.

### 1.4 The leading interaction

Put drift = path(n_red) + path(n_blue) − path(w) and pair = 2·path(w)·path(marker) + 2·drift·path(n_mark) for a shape.

Prove:

- (a) 0 ≤ pair ≤ 1000·N^(−180).
- (b) If n_fog = 0: |defect − (pair + N^(−186))| ≤ N^(−187); hence |defect − pair| ≤ 2·N^(−186), pair ≤ defect, 0 ≤ defect ≤ 2000·N^(−180), and |P − 2| ≤ 1000·N^(−80), |2 − B| ≤ 1000·N^(−80).
- (c) For every shape, 0 ≤ defect ≤ N^(−139).

Route (T1).
- (a) Since n_mark ≤ marker, pair ≥ 2·path(n_mark)·(path(w) + drift) = 2·path(n_mark)·(path(n_red) + path(n_blue)) ≥ 0; and |drift| ≤ 47·path(w), so pair ≤ 96·(log 2)²·N^(−180).
- (b) With dx = x(n_red) + x(n_blue) − ox and dy = y(n_red) + y(n_blue) − oy, the collision identity of 1.3(a) gives defect − pair − N^(−186) = (dx·dy − x(n_red)y(n_red) − x(n_blue)y(n_blue)) + (dx·y(n_mark) − drift·path(n_mark)) + (dy·x(n_mark) − drift·path(n_mark)). Here |dx|, |dy| ≤ 97·log 2·N^(−100), so the first term is at most N^(−198); |drift| ≤ 48·log 2·N^(−100) ≤ N^(−99) and |dx − drift|, |dy − drift| ≤ 2(48·log 2)²·N^(−200) + 30·log 2·N^(−110) ≤ N^(−109) (1.3(b)), so each other term is at most log 2·N^(−189) + (log 2)²·N^(−259) ≤ N^(−188); and N^(−198) + 2·N^(−188) ≤ N^(−187). The bounds on P and B: P − 2 = dx + x(n_mark) and 2 − B = dy + y(n_mark), with x(n_mark) ≤ 2·path(marker).
- (c) Apply 1.3(d) to the move e → s along fog by s_fog, e = erase_fog s, which has count 0 at fog: defect(s) = defect(e) + y(k)(P(e) − 2) + x(k)(2 − B(e)) ≥ 0 by 1.3(c) and (b); and it is at most 2000·N^(−180) + 3000·log 2·N^(−140) ≤ N^(−139) by (b), k ≤ spec and 1.3(b).

*Needs:* 1.2; 1.3.

Locators: OAI26lib Geo/Defect.lean (drift, pair, pair_nonneg, pair_hi, dx, dy, identity, estimate, nonneg, defect_rule).

*Status:* T1.

**Checks.**

- *The lower bound of (a) is attained.* At n_red = n_blue = 0 and n_mark = marker, drift = −path(w) and pair = 2·path(w)·path(marker) − 2·path(w)·path(marker) = 0.
- *The upper end.* At the counts of the terminal board, n_red = w, n_blue = 47w, n_mark = marker: drift = 47·path(w) and pair = 96·path(w)·path(marker) = 96·(log 2)²·N^(−180) ≈ 46.1·N^(−180) ≤ 1000·N^(−180).

### 1.5 Prices, tolls and taxes

For a shape put lanes = 2^(bits + 4cat) (a number; see the Conventions) and price = lanes·B^d/P^(d+8). For a move s → t along i by k put toll = x(k)·defect(erase_i s)/(P(t)·B(s)), tax = q(s_i)·x(k)/P(t) and loss = 1 − price(t)/price(s).

Lean: `CountShape.laneCount`, `CountShape.priceOf`, `CountShape.tollOf` and `CountShape.taxOf`; the factorisation of the price ratio in (a), the bounds on toll and tax and price(t) ≤ price(s) are `CountShape.IsMove.price_ratio_eq`.

Prove:

- (a) lanes(t) = 2^k·lanes(s); price(t)/price(s) = 2^k·(B(t)/B(s))^d·(P(s)/P(t))^(d+8) = (1 − toll)^d·(1 − tax)^8; toll, tax ∈ [0, 1]; and price(t) ≤ price(s).
- (b) d·toll − (d·toll)² ≤ loss ≤ d·toll + 8·tax.
- (c) If k = 1, then loss ≤ N^(−138). If i ≠ fog and s_fog = 0, then loss ≤ N^(−59). If i = fog, then loss ≤ 10^5·N^(−40) and |loss − d·path(k)·pair(erase_fog s)/4| ≤ N^(−44).

Route (T1).
- (a) 1 − toll = q(k)·(B(t)/B(s))·(P(s)/P(t)) by reciprocity (1.3(d)), 1 − tax = P(s)/P(t) by 1.3(d), and q(k)^d = 2^k; the signs by 1.3(c) and 1.4(c).
- (b) For a, b ∈ [0, 1] and n, m ∈ ℕ: Bernoulli's inequality (1 − a)^n ≥ 1 − n·a gives loss = 1 − (1 − a)^n(1 − b)^m ≤ n·a + m·b; and (1 − a)^n(1 + n·a) ≤ ((1 − a)(1 + a))^n ≤ 1 gives (1 − a)^n ≤ 1 − n·a + (n·a)², so loss ≥ 1 − (1 − a)^n ≥ n·a − (n·a)².
- (c) With P, B ∈ [3/2, 5/2], q(k) ≤ 1 + 2·path(spec) ≤ 101/100 and d·path(1) = log 2: for k = 1, (2·log 2/2.25)·N^(−139) + 7.5·N^(−200) ≤ N^(−138); for a non-fog move from a fog-free shape (k ≤ full_i ≤ marker by 1.2, and 1.4(b)), 1233·N^(−60) + 7.5·N^(−80) ≤ N^(−59); for a fog move (k ≤ spec), 1233·N^(−40) + 7.5·N^(−60) ≤ 10^5·N^(−40). The fog lead: |loss − d·toll| ≤ (d·toll)² + 8·tax ≤ N^(−58); |4 − P(t)B(s)| ≤ 4.5·N^(−59); |x(k)·defect − path(k)·pair| ≤ 2000(log 2)²·N^(−300) + 2·log 2·N^(−246) ≤ 20·N^(−246) by 1.4(b); so |toll − path(k)·pair/4| ≤ N^(−245), and the error is at most N^(−58) + N^(200−245) ≤ N^(−44).

*Needs:* 1.2; 1.3; 1.4; Mathlib `one_add_mul_le_pow`.

Locators: OAI26lib Geo/Price.lean (lanes, price, toll, tax, ratio, one_toll, one_tax, ratio_toll, toll_01, tax_01, price_le, loss, path_loss, one_loss, clear_loss, fog_loss, fog_lead). OAI26TSF §12.4.2 (p. 342) gives the mass of a lane as a constant times (√d·PQ)^(−p−2)·ε^g·(BR)^d, where p = d + g and g is the number of tag coordinates: the box width BR enters with exponent d and the radius √d·PQ with exponent −(p + 2). The exponents d of B and d + 8 of P in the price are these two at six tag coordinates, where p + 2 = d + 8.

*Status:* T1.

**Checks.**

- *The empty move.* For k = 0, t = s, x(0) = 0, toll = tax = 0 and loss = 0: the ratio of (a) is 1 and both sides of (b) vanish.
- *The two sides of (b).* At d·toll = 1/10 and tax = 0, (b) reads 9/100 ≤ loss ≤ 1/10; with (1 − a)^n in place of the exact ratio, at a = 1/1000 and n = 100, loss = 1 − 0.999^100 ≈ 0.0952 lies in [0.09, 0.1].

### 1.6 Unit, signal and count

Let clear be the shape with every non-fog hue full and n_fog = 0, unit = price(clear), signal = (log 2)³/(2·N^40), base the shape with n_red = w and every other count 0, and, for a shape, count = 1 + ((n_red + n_blue − w)/w)·(n_mark/marker), computed in ℝ.

Lean: `MixingStage.clearShape`, `MixingStage.unitPrice`, `MixingStage.signalLevel` and `CountShape.countRatio`; (c) is `CountShape.fog_drop`.

Prove:

- (a) If n_fog = 0, then Close(N^(−58), price, unit). For every shape, Close(10^6·N^(−40), price, unit), price ≤ 2 and lanes·(B/P)^d ≤ 10^5.
- (b) d·path(spec)·pair/4 = signal·count, and count(erase_fog s) = count(s).
- (c) If n_fog = spec, then |1 − price/unit − signal·count| ≤ N^(−43).

Route (T1). A move whose price ratio is at least 1 − a with 2a ≤ 1 gives Close(2a, price(t), price(s)) (0.28(e)).
- (a) clear = finish_mark(finish_blue(finish_red s)) for a fog-free s, three moves of loss ≤ N^(−59) each (1.5(c)), so 6·N^(−59) ≤ N^(−58) and 0.28(d); then the fog move from erase_fog s, of loss ≤ 10^5·N^(−40): 2·10^5·N^(−40) + N^(−58) ≤ 10^6·N^(−40). price(base) ≤ 1: lanes(base) = 2^(4cat) = q(4cat)^d, 2·q(4cat) ≤ 2 + 16·path(cat) ≤ P(base) and B(base) ≤ 2 (1.3(c)), so price(base) ≤ P^d/P^(d+8) ≤ 1. Composing the comparisons of price and of price(base) with unit gives Close(2·10^6·N^(−40), price, price(base)), and as 2·10^6·N^(−40) ≤ 1/2, price ≤ 2·price(base) ≤ 2 (1.7(b)). Finally lanes·(B/P)^d = price·P^8 ≤ 2·(5/2)^8 ≤ 10^5.
- (b) Both sides equal ((log 2)³/2)·(N^(−40) + (n_red + n_blue − w)·n_mark·N^(−260)), as w·marker = N^220; count does not read the fog.
- (c) With e = erase_fog s, 1.5(c) and (b) give |1 − price(s)/price(e) − signal·count| ≤ N^(−44); |price(e)/unit − 1| ≤ N^(−57) by (a); and writing price/unit = r·(price(e)/unit) with r = price(s)/price(e) ∈ (0, 1], the error is at most N^(−44) + N^(−57) ≤ N^(−43).

*Needs:* 0.28; 1.2; 1.3; 1.4; 1.5; 1.7.

Locators: OAI26lib Geo/Tuning.lean (clear, unit, signal, base, near_clear, near_unit, base_price, price_le, lanes_load, count, count_erase, signal_eq, lead_fog). OAI26TSF §12.4.2, the paragraph on the volume lost on completing the spectator block (pp. 342–343), states a drop of jh/2 + o(h) with j = 3 at the terminal node; here the fog plays the spectator and the drop is signal·count, with count = 48 at the terminal board (2.8(c)).

*Status:* T1.

**Checks.**

- *Three values of count.* At the terminal counts (n_red = w, n_blue = 47w, n_mark = marker) count = 1 + 47·1 = 48; at n_mark = 0 count = 1; at n_red = n_blue = 0 and n_mark = marker count = 1 − 1 = 0.
- *Truncated subtraction is the wrong count.* With n_red + n_blue − w computed in ℕ, the last value would be 1 + 0 = 1 instead of 0; 2.11(d)–(e) need count 0 at that board.
- *(b) at n_mark = 0.* pair = 2·path(w)·path(marker) = 2(log 2)²·N^(−180) and d·path(spec) = log 2·N^140, so the left side is (log 2)³·N^(−40)/2 = signal = signal·count.

### 1.7 Frequencies, grid counts and coarse comparisons

Prove:

- (a) For a finite type α, freq is monotone, lies in [0, 1], is subadditive over ∨ and over ∃ (for b in a finite set B, freq(∃b ∈ B, P_b) ≤ Σ_(b∈B) freq(P_b), with equality when the P_b are pairwise disjoint), satisfies freq(¬P) = 1 − freq(P) when α is nonempty, is invariant under bijections, and #α·freq(P) = #{x : P(x)}. These are Mathlib's laws of `Finset.dens`: `Finset.dens_le_dens`, `Finset.dens_le_one`, `Finset.dens_union_le`, `Finset.dens_biUnion_le`, `Finset.dens_biUnion`, `Finset.dens_filter_add_dens_filter_not_eq_dens` with `Finset.dens_univ`, `Finset.dens_map_equiv` and `Finset.card_mul_dens`. Prove the product formula, which Mathlib lacks: for a finite index type ι, finite types α_i and predicates P_i on α_i, the frequency over the functions f : ∀ i, α_i of "P_i(f_i) for every i" is Π_i freq(P_i).
- (b) Close(a, x, y) with a ≤ 1/2 gives y/2 ≤ x ≤ 2y. For z ≥ 0, Close(a, x, y) gives Close(a, z/x, z/y) and Close(a, x/z, y/z). If x ≥ 0, a ≤ 1 and 1 ≤ (a/2)·x, then Close(a, ⌊x⌋, x) and Close(a, ⌈x⌉, x).
- (c) *Grid counts.* For reals l ≤ u and n ∈ ℕ, the number of i ∈ [0, n) with l ≤ i ≤ u is at most u − l + 1, and at least u − l − 1 when −1 < l and u < n. Hence, for n > 0, w > 0, ρ ≥ 0 and x ∈ ℝ: freq_(i<n)(|knot_n(w, i) − x| ≤ ρ/2) ≤ ρ/w + 1/n, and ≥ ρ/w − 1/n when |x| + ρ/2 ≤ w/2. Over the grid [n]^m, for η with 1/n ≤ η·(ρ/w): Up(m·η, freq_(g∈[n]^m)(|knot_n(w, g_j) − x_j| ≤ ρ/2 for every j < m), (ρ/w)^m); and Close(m·η, the same frequency, (ρ/w)^m) when moreover 0 ≤ η ≤ 1, 1/n ≤ (η/2)·(ρ/w) and |x_j| + ρ/2 ≤ w/2 for every j.

Route (T1).
- (a) On an empty type freq is 0. On a nonempty type freq(True) = 1 gives the upper bound and the complement. The product formula: the set of such f is the product of the sets {P_i} (Mathlib `Fintype.card_piFinset`), and #(∀ i, α_i) = Π_i #α_i (Mathlib `Fintype.card_pi`).
- (b) e^(1/2) < 2 and 0.28(c); the quotients by 0.28(d); and |⌊x⌋ − x| ≤ 1 ≤ (a/2)·x with 0.28(e).
- (c) The integers of [l, u] are ⌈l⌉, …, ⌊u⌋, and Mathlib `Int.card_Icc` counts them as ⌊u⌋ + 1 − ⌈l⌉ truncated at 0. Their number differs from the length u − l by at most 1: SieveMethodsAndPrimePatterns §0.11a, Davenport's lattice-point estimate in dimension 1 with H = 1, applied to the closed interval [l, u]. Restricting to [0, n) only lowers the upper count, and loses no integer when −1 < l and u < n. |knot_n(w, i) − x| ≤ ρ/2 holds exactly when l ≤ i ≤ u with l = (x − ρ/2 + w/2)·n/w − 1/2 and u − l = ρ·n/w, and |x| + ρ/2 ≤ w/2 gives l ≥ −1/2 and u ≤ n − 1/2. The m-fold grid by the product formula of (a); then (1 + η)^m ≤ e^(m·η), 0.28(c) for the m-th power, and (1 − η/2)^(−1) ≤ 1 + η ≤ e^η for 0 ≤ η ≤ 1.

*Needs:* 0.28; SieveMethodsAndPrimePatterns §0.11a; ActivationOfProjectedProductsPartII §4.14(e); Mathlib `Finset.dens`, `Finset.dens_le_dens`, `Finset.dens_le_one`, `Finset.dens_union_le`, `Finset.dens_biUnion_le`, `Finset.dens_biUnion`, `Finset.dens_filter_add_dens_filter_not_eq_dens`, `Finset.dens_univ`, `Finset.dens_map_equiv`, `Finset.card_mul_dens`, `Fintype.card_piFinset`, `Fintype.card_pi`, `Int.floor`, `Int.ceil`, `Int.card_Icc`.

Locators: OAI26lib Geo/Freq.lean (freq, freq_mono, freq_nonneg, freq_le_one, freq_or, freq_not, freq_exists_le, freq_exists_eq, freq_equiv, card_mul_freq, freq_pi); Housing/Rate.lean (coarse, div_left, div_right, floor, ceil); Geo/Occupancy.lean (fin_occ, knot_occ, knotOccUp, knotOccClose).

*Status:* T1.

**Checks.**

- *Nonemptiness in the complement law.* On an empty type freq(P) = freq(¬P) = 0, while 1 − freq(P) = 1.
- *The empty product.* For ι empty the function type has one point, the condition is empty, and both sides of the product formula are 1.
- *The lower grid count needs −1 < l.* For n = 3, l = −5/2 and u = 1/2 only i = 0 is counted, while u − l − 1 = 2.
- *Two knots.* For n = 2, w = 2 the knots are ±1/2; for ρ = 1 and x = 0, both knots satisfy |knot − x| ≤ 1/2, the frequency is 1, and the bounds read 1/2 − 1/2 ≤ 1 ≤ 1/2 + 1/2.

### Examples

The least stage n = 2^40 with L = A^10000. The base shape, the clear shape and a shape with a full fog, with their dials and prices; the move from erase_fog s to s, whose loss is the signal times the count up to N^(−44). Frequencies over the grid [n]^m of knots.

### Dependencies

1.1 uses 0.28. 1.2 uses 1.1. 1.3 uses 1.1 and 1.2. 1.4 uses 1.2 and 1.3. 1.5 uses 1.2–1.4. 1.6 uses 0.28, 1.2–1.5 and 1.7(b). 1.7 uses 0.28, SieveMethodsAndPrimePatterns §0.11a (Davenport's estimate in dimension 1) and ActivationOfProjectedProductsPartII §4.14(e) (the knots).

## Layer 2: Boards, cubes and the cube obstruction

This layer adds glyphs to shapes, defines cubes in a length category at a scale, completes a cube along each hue by iterated composites, measures what each completion drops, reads off the faces and inks of the terminal board, and proves through a 49-slot code that no cube exists. Every statement holds for every scale G, every signature kx, every length category C at G with signature kx (HyperfiniteLengthCategoriesPartIII §2.4), every object V of C and every internal stage.

### 2.8 Glyphs and boards

A *glyph* is an element of (Fin 16)³. For glyphs a and b, cross(a, b) ∈ {0, 1, 2, 3} is the number of coordinates at which they agree, and a, b are *orthogonal* if cross(a, b) ∈ {0, 2}. For hues i, j and glyphs a, b, *Compat(i, a, j, b)* holds when {i, j} = {red, blue} or {blue, mark} and a = b; when {i, j} = {red, mark} and a, b are orthogonal; and when exactly one of i, j is fog; in every other case (i = j, or both fog) it fails. A hue i is *pending* at a shape if n_i < full_i. A *board* is a shape with a glyph g_i for each hue, equal to a fixed default glyph wherever n_i = full_i and at fog, such that Compat(i, g_i, j, g_j) for any two distinct pending hues i and j. For a hue i and k ∈ ℕ, push(i, k) sets n_i to min(n_i + k, full_i), keeps the glyphs of the hues still pending and puts the default glyph at the others. The default glyph is (0, 0, 0).

Lean: `GlyphTriple`, `GlyphTriple.agreement` (cross), `GlyphTriple.IsOrthogonal`, `HueCompat` and `GlyphBoard`, which the lane count of 5.26 uses.

Prove:

- (a) push(i, 0) is the identity; push(i, k) followed by push(i, l) is push(i, k + l); pushes along any two hues commute; a push along a hue that is not pending is the identity; pushing i changes neither whether a hue j ≠ i is pending nor its glyph; and if n_i + k ≤ full_i, the push along i by k is a move by k (1.2).
- (b) The *terminal* board has n_fog = 0 and every other hue full. For a hue i and a glyph a, one(i, a) has n_i = n_fog = 0, every other hue full, the glyph a at i if i ≠ fog and the default glyph elsewhere; so one(fog, a) is the terminal board. For compatible non-fog hues i ≠ j with glyphs a, b, pair(i, a, j, b) has n_i = n_j = n_fog = 0, the third non-fog hue full, and the glyphs a at i and b at j. For a non-fog i, one(i, a) pushed by full_i along i is terminal; pair(i, a, j, b) pushed fully along i is one(j, b), and pushed fully along j is one(i, a).
- (c) count(terminal) = 48; count = 1 whenever n_mark = 0; and count = 0 whenever n_red = n_blue = 0 and n_mark = marker.

Route (T1). Case analysis on the hues; two boards are equal when their counts agree and their glyphs agree at the pending hues. (c): 1 + ((w + 47w − w)/w)·1 = 48, and 1 + (−w/w)·1 = 0.

*Needs:* 1.2; 1.6.

Locators: OAI26lib FW/Board.lean (Glyph, Glyph.cross, Glyph.Orthogonal, Compat, Board, push, push_zero, push_add, push_comm, push_off, push_glyph, push_glyph_off, push_self, push_move); FW/Vertex.lean (terminal, one, one_push, pair, pair_push, count_terminal, count_mark, count_rb). OAI26TSF Definition 12.10 (p. 339) indexes its diagram by tagged direct-sum decompositions of 𝔽₂³ with three tags; here there are four hues and glyphs in (Fin 16)³.

*Status:* T1.

**Checks.**

- *Orthogonality.* From a fixed glyph, 3375 glyphs have cross 0, 675 cross 1, 45 cross 2 and one (itself) cross 3: it has 3420 orthogonal partners, and no glyph is orthogonal to itself.
- *Which pairs are boards.* pair(red, (0, 0, 0), mark, (0, 0, 1)) is a board (cross 2), while pair(red, (0, 0, 0), mark, (0, 1, 1)) is not (cross 1); pair(red, a, blue, b) is a board exactly when a = b.

### 2.9 Cubes

Let G be a scale, C a length category at G with signature kx, V an object of C and p an internal stage, an element of the internal type ★Stage of stages (HyperfiniteLengthCategories §§2.4–2.5). The *scenes* are the internal boards of p and the *colours* the internal hues; push, "pending", fill and count on scenes are the transfers of 2.8 and 1.6 (HyperfiniteLengthCategories §2.5). Put pop = res(★N) ∈ R_G (HyperfiniteLengthCategoriesPartII §2.6), ★N the internal real N of p, and write [m] for the internal type of the naturals below m ∈ ℕˢ (HyperfiniteLengthCategories §3.6).

A *skeleton* consists of store : scenes → Sub V, edge : scenes × colours → End V (HyperfiniteLengthCategoriesPartIII §§3.9 and 3.13(c)) and elements unit and signal of R_G.

A *pack* of a skeleton at a scene s consists of a legal family toss : [★(n^130)] × ℕˢ → End V, a family read : [★(n^130)] → End V and clip ∈ End V such that toss(i, 0)(store s) ≤ store s; read_i∘toss(i, 0) = clip and read_i∘toss(j, 0) = 0 for i ≠ j; dim(store s ⊓ ker edge(s, red) ⊓ ker clip) ≤ signal/pop^200; and, for k < ★full(blue) and f = edge(push(s, blue, k), blue), f∘toss(i, k) = toss(i, k + 1)∘f.

A *cube* is a skeleton such that:

- (moderate) ★N is G-moderate and infinite, 1 ≺ ★N (HyperfiniteLengthCategoriesPartII §1.2(d) and its Conventions);
- (separated) id + id has kernel ⊥ on V;
- (positive) signal > 0;
- (legal) store and edge are legal (HyperfiniteLengthCategories §4.9);
- (fixed) edge(s, i) = id whenever i is not pending at s;
- (sends) edge(s, i)(store s) ≤ store(push(s, i, 1)) for pending i;
- (short) dim store(push(s, i, 1)) − dim edge(s, i)(store s) ≤ signal/pop^200 for pending i;
- (square) edge(push(s, i, 1), j)∘edge(s, i) = edge(push(s, j, 1), i)∘edge(s, j) for distinct pending i and j;
- (rough) |dim store s − unit| ≤ signal·pop² for every scene s;
- (clear) |dim store s − unit| ≤ signal/pop when n_fog(s) = 0;
- (mist) |dim store s − (unit − signal·res(★count(s)))| ≤ signal/pop when n_fog(s) = spec;
- (pack) there is a pack at s whenever red is pending at s, n_blue(s) = 0 and n_fog(s) = spec.

*Needs:* 1.1; 1.6; 2.8; HyperfiniteLengthCategories 2.4; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategories 3.6; HyperfiniteLengthCategories 3.7; HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategories 4.10; HyperfiniteLengthCategories 4.11; HyperfiniteLengthCategoriesPartII 1.1; HyperfiniteLengthCategoriesPartII 1.2; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartIII 1.2; HyperfiniteLengthCategoriesPartIII 2.4; HyperfiniteLengthCategoriesPartIII 3.9; HyperfiniteLengthCategoriesPartIII 3.12; HyperfiniteLengthCategoriesPartIII 3.13.

Locators: OAI26lib FW/Cube.lean (Scene, Color, Scene.push, Scene.Pending, pop, Skeleton, Pack, Cube with the fields mod_n, big, sep, signal_pos, legal_store, legal_edge, fixed, sends, short, square, rough, clear, mist, pack).

*Status:* definition.

**Checks.**

- *Nothing at the least scale.* At G = ⊥ moderate means finite (HyperfiniteLengthCategoriesPartII §1.2, Checks), so (moderate) cannot hold: no cube has G = ⊥, and the content of 2.12(c) is at the scales G > ⊥.
- *The zero object.* For V = 0 every store has dimension 0. At the terminal scene (fresh) (clear) gives |unit| ≤ signal/pop, and at the terminal scene filled along fog (count 48) (mist) gives |unit − 48·signal| ≤ signal/pop; so 48·signal ≤ 2·signal/pop and pop ≤ 1/24, against (moderate). The mist condition is what makes cubes rigid.

### 2.10 Completions, drops and the joint kernel

Let a be a cube, δ = signal/pop and fill(s, i) = push(s, i, ★full_i).

Prove:

- (a) pop is positive and infinite in R_G; ★full_i is G-moderate and res(★full_i) ≤ pop^141; and (sends), (short) and (square) hold for all colours, pending or not.
- (b) ride(s, i) = advance(★full_i, k ↦ edge(push(s, i, k), i), ★full_i), the iterated composite of HyperfiniteLengthCategoriesPartIII §5.20(a) in the form of 2.30, is legal in (s, i); ride(s, i)(store s) ≤ store(fill(s, i)) and dim store(fill(s, i)) − dim ride(s, i)(store s) ≤ δ; and for i ≠ j, edge(fill(s, i), j)∘ride(s, i) = ride(push(s, j, 1), i)∘edge(s, j) and ride(fill(s, i), j)∘ride(s, i) = ride(fill(s, j), i)∘ride(s, j).
- (c) drop(s, i) = store s ⊓ ker ride(s, i). With loss = dim store s − dim store(fill(s, i)): loss ≤ dim drop(s, i) ≤ loss + δ and dim drop(s, i) ≤ signal·pop³. If f, g ∈ End V have f(store s) ≤ store t and g∘ride(s, i) = ride(t, i)∘f, then f(drop(s, i)) ≤ drop(t, i). Hence, for i ≠ j, edge(s, i) carries drop(s, j) into drop(push(s, i, 1), j), and ride(s, i) carries drop(s, j) into drop(fill(s, i), j).
- (d) For a G-small internal type I (HyperfiniteLengthCategoriesPartII §2.7(d)), subobjects H and D of V, families f, g : I → End V with f legal, and clip ∈ End V with f_i(H) ≤ D, g_i∘f_i = clip and g_i∘f_j = 0 for i ≠ j: res|I|ₕ·dim clip(H) ≤ dim D.
- (e) If n_red(s) = n_blue(s) = 0 and n_fog(s) = spec, then dim(drop(s, blue) ⊓ ker ride(s, red)) ≤ δ.

Route (T1).
- (a) pop = res(★N) is positive and infinite because ★N is moderate and infinite (HyperfiniteLengthCategoriesPartII §2.6(a)–(b)). ★full_i ≤ ★N^140 by transfer of full_i ≤ spec (1.2), and res is monotone and multiplicative on moderate elements. When i is not pending, push(s, i, 1) = s and edge(s, i) = id, and pushing does not change which other hues are pending (2.8(a)), so the three conditions hold trivially.
- (b) Legality in (s, i) is 2.30(b), since ★full_i is G-moderate by (a) and push and edge are legal (2.9). HyperfiniteLengthCategoriesPartIII §5.20(a)–(c) with p = signal/pop^200 and n = ★full_i, whose residue is at most pop^141 by (a): res(n)·p ≤ signal/pop^59 ≤ δ. The two squares from §5.20(b), with the squares of (a) at the scenes push(s, i, k) as hypothesis, the family a_k = ride(push(s, i, k), j) of the second square being legal in k by 2.30(b), and the commutation of pushes (2.8(a)).
- (c) Rank–nullity (HyperfiniteLengthCategoriesPartIII §3.12(c)) and (b); dim drop ≤ 2·signal·pop² + δ ≤ signal·pop³ by (rough). An element of drop(s, i) is sent by f into store t, and ride(t, i)∘f = g∘ride(s, i) kills it. The carriages by the squares of (b).
- (d) HyperfiniteLengthCategoriesPartIII §5.19(b) with a constant score, U_i = f_i(H) and the maps g_i: U_j ≤ ker g_i for j ≠ i, dim g_i(U_i) = dim clip(H), and the join of the U_i lies in D, as each U_i does and the family U is legal with f (§4.16(d) there); the residue sum of a constant is res|I|ₕ times it (HyperfiniteLengthCategoriesPartII §4.12(b)).
- (e) At a scene s′ = push(s, red, k) with k < ★w, red is pending, n_blue = 0 and n_fog = spec, so (pack) gives a pack. Its tosses preserve drop(s′, blue), by (c) and their commutation with the edges along blue (HyperfiniteLengthCategoriesPartIII §5.20(b)). For H = drop(s′, blue) ⊓ ker edge(s′, red), (d) with I = [★(n^130)], res|I|ₕ = pop^130, gives dim clip(H) ≤ signal·pop³/pop^130; H ⊓ ker clip has dimension at most signal/pop^200; so dim H ≤ signal/pop^120 by rank–nullity. Then HyperfiniteLengthCategoriesPartIII §5.20(c), its third bound, with U_k = drop(push(s, red, k), blue), the edges along red and n = ★w, res(★w) = pop^100: dim(drop(s, blue) ⊓ ker ride(s, red)) ≤ pop^100·signal/pop^120 ≤ δ.

*Needs:* 1.2; 2.8; 2.9; 2.30; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategories 4.10; HyperfiniteLengthCategories 4.11; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartII 2.7; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartIII 3.9; HyperfiniteLengthCategoriesPartIII 3.12; HyperfiniteLengthCategoriesPartIII 4.16; HyperfiniteLengthCategoriesPartIII 5.19; HyperfiniteLengthCategoriesPartIII 5.20.

Locators: OAI26lib FW/Ride.lean (fill, size, δ, sends_all, short_all, square_all, ride, legal_ride, ride_in, ride_short, ride_natural, ride_edge, ride_comm, drop, drop_bill, drop_bound, edge_drop, ride_drop); FW/Joint.lean (packed, pack_in, small_pack, joint_paid, joint).

*Status:* T1.

**Checks.**

- *The exponents.* In (b) the cost of a ride is res(★full_i)·signal/pop^200 ≤ pop^141·signal/pop^200 = signal/pop^59, which is at most δ = signal/pop because pop ≥ 1; in (e) the final bound pop^100·signal/pop^120 = signal/pop^20 is again at most δ. With the short cost signal/pop^100 in place of signal/pop^200 the first bound would be signal·pop^41, not small.
- *(d) with one index.* For I a single point, res|I|ₕ = 1 and (d) reads dim clip(H) ≤ dim D, which holds as clip(H) = g(f(H)) has dimension at most dim f(H) ≤ dim D.

### 2.11 Faces and inks

A scene is *fresh* if n_fog = 0. Put arm(s, i) = ride(s, i)(drop(s, fog)), pull(s, i) = store s ⊓ ride(s, i)⁻¹(drop(fill(s, i), fog)), sheet = drop(terminal, fog), ink(i, x) = arm(one(i, x), i) for a non-fog hue i and a glyph x, and point(x) = ink(mark, x) ⊓ ink(blue, x); the boards are the transfers of those of 2.8(b).

Prove, for a cube and a fresh scene s:

- (a) signal·res(count(s)) − 2δ ≤ dim drop(s, fog) ≤ signal·res(count(s)) + 3δ.
- (b) For a non-fog i and U ≤ store s: dim U − 3δ ≤ dim ride(s, i)(U). Hence signal·count − 5δ ≤ dim arm(s, i) ≤ signal·count + 3δ.
- (c) For distinct non-fog i, j: signal·count(s) − 8δ ≤ dim(arm(fill(s, i), j) ⊓ arm(fill(s, j), i)) ≤ dim(pull(s, i) ⊓ pull(s, j)) + 8δ.
- (d) If n_red(s) = n_blue(s) = 0: dim(arm(fill(s, red), blue) ⊓ arm(fill(s, blue), red)) ≤ signal·count(s) + 12δ.
- (e) ink(i, x) ≤ sheet; dim sheet ≤ 48·signal + 3δ; dim ink(mark, x) ≤ signal + 3δ; if Compat(i, y, mark, x) for a non-fog i, then signal − 8δ ≤ dim(ink(mark, x) ⊓ ink(i, y)); dim(ink(blue, x) ⊓ ink(red, x)) ≤ 12δ; point(x) ≤ sheet; D(point(x), ink(red, x)) ≥ signal − 20δ; and D(point(y), ink(red, x)) ≤ 11δ for orthogonal x and y.

Route (T1).
- (a) (clear) at s and (mist) at fill(s, fog), whose count equals count(s) because count does not read the fog (1.6(b)), bound the loss along fog by signal·count ± 2δ; then 2.10(c).
- (b) fill(s, i) is fresh, so the loss along i is at most 2δ and dim(U ⊓ ker ride(s, i)) ≤ dim drop(s, i) ≤ 3δ; rank–nullity (HyperfiniteLengthCategoriesPartIII §3.12(c)); the arm by (a).
- (c) The double ride ride(fill(s, i), j)∘ride(s, i) = ride(fill(s, j), i)∘ride(s, j) (2.10(b)) loses at most 6δ on subobjects of store s, by (b) twice, and carries drop(s, fog) into both arms (2.10(c)). Upper bound: ride(s, i)(pull(s, i)) = X ⊓ K with X = ride(s, i)(store s) and K = drop(fill(s, i), fog) (HyperfiniteLengthCategoriesPartIII §3.12(b)); modularity and dim store(fill(s, i)) − dim X ≤ δ give dim arm(fill(s, i), j) − δ ≤ dim pull(s, i); the double ride carries pull(s, i) ⊔ pull(s, j) into the join of the two arms; then the modular law for dim (HyperfiniteLengthCategoriesPartIII §3.9(c)) twice.
- (d) For J = pull(s, red) ⊓ pull(s, blue): ride(s, fog)(J) ≤ drop(fill(s, fog), blue) ⊓ ker ride(fill(s, fog), red), because the rides commute (2.10(b)), and that has dimension at most δ by 2.10(e) at fill(s, fog); J ⊓ ker ride(s, fog) ≤ drop(s, fog); so dim J ≤ signal·count + 4δ by (a), and (c) gives the claim.
- (e) one(i, x) is fresh with count 1 when i = mark and fills along i to the terminal board (2.8(b)), whose count is 48 (2.8(c)); this gives the first three clauses by 2.10(c), (a) and (b). s = pair(i, y, mark, x) is fresh with count 1 and fills to one(mark, x) and one(i, y): (c). s = pair(red, x, blue, x) has count 0: (d). D(point(x), ink(red, x)) = dim point(x) − dim(point(x) ⊓ ink(red, x)) ≥ (signal − 8δ) − 12δ, by Compat(blue, x, mark, x). For the last clause, D is increasing in its first argument (HyperfiniteLengthCategoriesPartIII §§2.8(a) and 3.14(b)), point(y) ≤ ink(mark, y), and Compat(red, x, mark, y) is the orthogonality of x and y, so D(ink(mark, y), ink(red, x)) ≤ (signal + 3δ) − (signal − 8δ).

*Needs:* 1.6; 2.8; 2.9; 2.10; HyperfiniteLengthCategoriesPartIII 2.7; HyperfiniteLengthCategoriesPartIII 2.8; HyperfiniteLengthCategoriesPartIII 3.9; HyperfiniteLengthCategoriesPartIII 3.12; HyperfiniteLengthCategoriesPartIII 3.14.

Locators: OAI26lib FW/Face.lean (Fresh, count_fog, fog_bill, arm, arm_bill, double, double_comm, common_lower, pull, common_paid, common_upper); FW/Ink.lean (sheet, ink, point, ink_in, sheet_bound, mark_bound, mark_incident, contrast, point_in, diagonal, off).

*Status:* T1.

**Checks.**

- *The counts used in (e).* one(mark, x) has n_mark = 0, so count 1; pair(red, y, mark, x) has n_red = 0, n_blue = 47w and n_mark = 0, so count 1; pair(blue, y, mark, x) has n_red = w, n_blue = 0, n_mark = 0, so count 1; pair(red, x, blue, x) has n_red = n_blue = 0 and n_mark = marker, so count 0.
- *The two leakage estimates.* D(point(x), ink(red, x)) ≥ (signal − 8δ) − 12δ = signal − 20δ, and D(point(y), ink(red, x)) ≤ (signal + 3δ) − (signal − 8δ) = 11δ: these are the r and e of the packing in 2.12.

### 2.12 The 49-slot code and the cube obstruction

The *slots* are row(c), col(c) and size(c) for c ∈ Fin 16, and base: 49 in all. Book V = Π over the slots of V, the product of the constant family (HyperfiniteLengthCategoriesPartIII §4.15(b)), with single and eval (§4.15(c) there). For a glyph x = (x₁, x₂, x₃), encode(x) = single_(row(x₁)) + single_(col(x₂)) + single_(size(x₃)) + single_base : V → Book V and decode(x) = eval_(row(x₁)) + eval_(col(x₂)) + eval_(size(x₃)) − eval_base : Book V → V; for X ∈ Sub V, pages(X) = Π over the slots of X.

Prove:

- (a) *Packing by leakage.* For a finite type ι, a subobject D of V, X, Y : ι → Sub V with X_i ≤ D, and r, e ∈ R_G with e ≥ 0, D(X_i, Y_i) ≥ r for every i and D(X_j, Y_i) ≤ e for j ≠ i: #ι·(r − #ι·e) ≤ dim D.
- (b) *The code.* dim pages(X) = 49·dim X; encode(x)(X) ≤ pages(X); decode(x)∘encode(y) = (cross(x, y) − 1)·id; decode(x)(encode(y)(X)) ≤ X; if id + id has kernel ⊥ on V, then decode(x)(encode(x)(X)) = X; and if x ≠ y are not orthogonal, then decode(x)(encode(y)(X)) = ⊥.
- (c) **Theorem (the cube obstruction).** For every scale G, every signature, every length category C at G, every object V and every internal stage p, there is no cube.
- (d) *The stencil inequality.* Let V have id + id with kernel ⊥, let σ, δ ∈ R_G with δ ≥ 0, S a subobject of V, and P_x ≤ S and Q_x subobjects of V for each glyph x, with dim S ≤ 48σ + 3δ, D(P_x, Q_x) ≥ σ − 20δ for every x, and D(P_y, Q_x) ≤ 11δ for distinct orthogonal x and y. Then 1744·σ ≤ 184631443·δ.

Route (T1).
- (a) 0.29 for the lattice Sub V, the valuation dim (isotone and modular by HyperfiniteLengthCategoriesPartIII §3.9(c)) with values in R_G and dim ⊥ = 0, whose relative rank is the leakage D.
- (b) HyperfiniteLengthCategoriesPartIII §4.17(c) for the dimension of a product over the 49 slots; single_i(X) ≤ pages(X) since its evaluations are X and ⊥. Evaluating singles, eval_i∘single_j = id or 0 (§4.15(c) there), gives the coefficient cross(x, y) − 1. An integer multiple of the identity carries every subobject into itself. On the diagonal the coefficient is 2, and when id + id has kernel ⊥, rank–nullity gives dim (2·id)(X) = dim X, so (2·id)(X) = X by strict increase of the dimension (§§3.9(c), 3.12(c) and 3.13(a) there). If x ≠ y are not orthogonal, cross(x, y) = 1 and the composite is 0.
- (d) (a) for the object Book V, with ι the 4096 glyphs, D = pages(S), X_x = encode(x)(P_x), Y_x = decode(x)⁻¹(Q_x), r = σ − 20δ and e = 11δ. X_x ≤ pages(S) by (b). D(X_x, Y_x) = D(decode(x)(encode(x)(P_x)), Q_x) = D(P_x, Q_x) by HyperfiniteLengthCategoriesPartIII §3.12(d) and (b). For y ≠ x, D(X_y, Y_x) = D(decode(x)(encode(y)(P_y)), Q_x), which is at most D(P_y, Q_x) ≤ 11δ when x and y are orthogonal (D increasing in its first argument, §3.14(b) there) and 0 otherwise. So 4096·(σ − 20δ − 4096·11δ) ≤ 49·(48σ + 3δ), that is 1744·σ ≤ 184631443·δ.
- (c) For a cube, (d) applies with S = sheet, P_x = point(x), Q_x = ink(red, x), σ = signal and δ = signal/pop, by (separated) and 2.11(e). With signal > 0 it gives pop ≤ 184631443/1744 < 10^6, while pop is infinite (2.10(a)).

*Needs:* 0.29; 2.8; 2.9; 2.10; 2.11; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartIII 2.8; HyperfiniteLengthCategoriesPartIII 3.9; HyperfiniteLengthCategoriesPartIII 3.12; HyperfiniteLengthCategoriesPartIII 3.13; HyperfiniteLengthCategoriesPartIII 3.14; HyperfiniteLengthCategoriesPartIII 4.15; HyperfiniteLengthCategoriesPartIII 4.17.

Locators: OAI26lib FW/Stencil.lean (finite_peel for (a); in the namespace Pattern: Slot, Book, slot, look, encode, decode, pages, pages_dim, fits, select, read, closed, diagonal, away; Cube.absurd for (c)). (d) is written here: the library proves it inside Cube.absurd, after the cube has supplied its hypotheses. OAI26TSF Theorem 12.9 (p. 338) states an obstruction to mixing, and its Lemma 12.12 (p. 340) states, for a ℚ-linear abelian category with a faithful length valued in an ordered abelian group, that no diagram of epimorphisms indexed by tagged decompositions of 𝔽₂³ has the prescribed kernel lengths, proved through frames of idempotents (its Definition 12.13, p. 340) and a function on pairs of a vector and a covector that is constant. The library proves instead the theorem (c) on cubes, with lengths in R_G known up to δ, four hues and glyphs in (Fin 16)³.

*Status:* T1; (d) written here, T1.

**Checks.**

- *The constant.* 4096·(σ − 45076·δ) ≤ 2352·σ + 147·δ is 1744·σ ≤ (4096·45076 + 147)·δ = 184631443·δ, and 184631443/1744 ≈ 105866.65 < 10^6.
- *The hypothesis on 2-torsion is needed.* decode(x)∘encode(x) = 2·id; if id + id = 0 on V, as for vector spaces over 𝔽₂, it is 0 and decode(x)(encode(x)(X)) = ⊥ ≠ X for X ≠ ⊥, so the diagonal clause of (b) and the bound D(X_x, Y_x) ≥ r fail.
- *The pairs the code does not separate.* For x = (0, 0, 0) and y = (0, 0, 1), cross = 2 and decode(x)∘encode(y) = id; for y = (1, 1, 1), cross = 0 and the composite is −id; for y = (0, 1, 1), cross = 1 and it is 0. So the code separates exactly the non-orthogonal pairs, and the cube has to bound D(point(y), ink(red, x)) for the orthogonal ones, which it does through the boards pair(red, x, mark, y) that Compat admits for those pairs.
- *(a) for one subobject.* For #ι = 1, (a) reads r − e ≤ dim D, and the hypotheses give the stronger bound r ≤ dim D: r ≤ D(X, Y) ≤ dim X ≤ dim D (HyperfiniteLengthCategoriesPartIII §2.8(a)). At r = e = dim D = 1 the first reads 0 ≤ 1 and the second 1 ≤ 1.

### 2.30 Iterated composites, legal in their data

Let G be a scale and C a length category at G with signature kx (HyperfiniteLengthCategoriesPartIII §2.4). For an object V of C, a G-moderate n ∈ ℕˢ and a legal f : ℕˢ → End V, let Span = [n + 1], which is G-small (HyperfiniteLengthCategoriesPartII §4.12(a)), and for k ∈ ℕˢ let ⟨k⟩ be the element of Span of value min(k, n) (HyperfiniteLengthCategories §3.6(c)). Let T(n, f) be the endomorphism of Π_Span V, the product of the constant family (HyperfiniteLengthCategoriesPartIII §4.15(b)), whose evaluation at the element of value 0 is eval_⟨0⟩ and whose evaluation at the element i of value m ≥ 1 is eval_i − f_(m−1)∘eval_⟨m−1⟩ (§4.15(c) there). Put advance(n, f, k) = eval_⟨k⟩∘T(n, f)⁻¹∘single_⟨0⟩ ∈ End V.

Prove:

- (a) T(n, f) is bijective, advance(n, f, 0) = id, and advance(n, f, k + 1) = f_k∘advance(n, f, k) for k < n. So advance is a family as HyperfiniteLengthCategoriesPartIII §5.20(a) asks, and §5.20(b)–(c) there hold for it.
- (b) advance is legal as a function of V, n, f and k together, and of the proofs that n is G-moderate and that f is legal: for data that depend legally on a parameter, their iterated composites are legal in the parameter.

Route (T1).
- (a) The route of HyperfiniteLengthCategoriesPartIII §5.20(a). With the score w(i) = the value of i, eval_i∘T∘single_i = id, and eval_i∘T∘single_j = 0 for j ≠ i with w(i) ≤ w(j), because the one term below the diagonal joins i to the element of value w(i) − 1. So T is bijective by §5.19(d) there. Then T(T⁻¹ single_⟨0⟩ x) = single_⟨0⟩ x, read at ⟨0⟩ and at ⟨k + 1⟩ for k < n, gives the two identities, maps being equal when they agree on the elements at ⊤ (§3.12(a) there). The statements and routes of §5.20(b)–(c) there use of the family only these two identities and its legality in k, which (b) contains.
- (b) T(n, f) is assembled from the product of the constant family, evaluations and singles as functions of their index type, composition and subtraction of maps, and a definition by cases on the internal predicate "of value 0" (HyperfiniteLengthCategoriesPartIII §§1.2(b), 3.12(a) and 4.15(b)–(c); HyperfiniteLengthCategories §4.11(b)), all legal in all their arguments. T has an inverse T⁻¹ because it is bijective (HyperfiniteLengthCategoriesPartIII §3.13(b)). T⁻¹ sends y to x exactly when T sends x to y, so T⁻¹ and the inverse relation (graph T)⁻¹ have the same elements at ⊤, and a map is coded by its graph (§3.12(a) there); inverses and composites of relations are legal (§3.11(a) there), so T⁻¹ is legal in the data of T. Proofs are legal (HyperfiniteLengthCategories §4.9(c)), and composites of legal maps are legal.

*Needs:* HyperfiniteLengthCategories 3.6; HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategories 4.11; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartIII 1.2; HyperfiniteLengthCategoriesPartIII 2.4; HyperfiniteLengthCategoriesPartIII 3.11; HyperfiniteLengthCategoriesPartIII 3.12; HyperfiniteLengthCategoriesPartIII 3.13; HyperfiniteLengthCategoriesPartIII 4.15; HyperfiniteLengthCategoriesPartIII 5.19; HyperfiniteLengthCategoriesPartIII 5.20.

Locators: OAI26lib HX/Advance.lean (in the namespace Hom.Advance: Span, point, drive, legal_drive, bij, path, legal_path, path_zero, path_succ; and advance, legal_advance, advance_zero, advance_succ); the file lean/OAI/NumberTheory/RankCircuits/HX/Factor.lean of the same library (inv, legal_inv).

This section belongs with the iterated composites of HyperfiniteLengthCategoriesPartIII §5.20(a), whose family it makes legal in n and f as well as in k; it is stated here because 2.10 applies it to the rides of a cube, whose length and steps vary with the scene and the colour.

*Status:* T1.

**Checks.**

- *The block inverse and the order of composition.* In matrix terms, for V = K² over a field, n = 2 and f_0 = F₀, f_1 = F₁, T is the block matrix with identities on the diagonal and −F₀, −F₁ just below it, and the first block column of T⁻¹ is (I, F₀, F₁F₀). With F₀ = [[0, 1], [0, 0]] and F₁ = [[0, 0], [1, 0]] acting on columns, advance(2, f, 2) = F₁F₀ = [[0, 0], [0, 1]], not F₀F₁ = [[1, 0], [0, 0]].
- *n = 0.* Span has one element, T is the identity, and advance(0, f, k) = id for every k; the recursion asks nothing, as no k is below 0.

### Examples

The terminal board, one(i, x) and pair(i, x, j, y), with their counts 48, 1, 1 and 0. The 49-slot book of an object and the composites decode(x)∘encode(y) = (cross(x, y) − 1)·id. Since no cube exists, a cube has no example: the zero object shows how the mist condition fails (2.9, Checks), and 2.12(d) applies to any configuration of subobjects with the stated leakage, cube or not.

### Dependencies

2.8 uses 1.2 and 1.6. 2.9 uses 1.1, 1.6 and 2.8, with internal types, transfer, [m], ℕˢ, ℝˢ and legality (HyperfiniteLengthCategories 2.4; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategories 3.6; HyperfiniteLengthCategories 3.7; HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategories 4.10; HyperfiniteLengthCategories 4.11), the relations ≺, moderate elements, R_G and res (HyperfiniteLengthCategoriesPartII 1.1; HyperfiniteLengthCategoriesPartII 1.2; HyperfiniteLengthCategoriesPartII 2.6), and signatures, length categories, objects, maps and endomorphisms (HyperfiniteLengthCategoriesPartIII 1.2; HyperfiniteLengthCategoriesPartIII 2.4; HyperfiniteLengthCategoriesPartIII 3.9; HyperfiniteLengthCategoriesPartIII 3.12; HyperfiniteLengthCategoriesPartIII 3.13). 2.10 uses 1.2, 2.8, 2.9 and 2.30, with HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategories 4.10; HyperfiniteLengthCategories 4.11; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartII 2.7; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartIII 3.9; HyperfiniteLengthCategoriesPartIII 3.12; HyperfiniteLengthCategoriesPartIII 4.16; HyperfiniteLengthCategoriesPartIII 5.19; HyperfiniteLengthCategoriesPartIII 5.20. 2.11 uses 1.6 and 2.8–2.10, with HyperfiniteLengthCategoriesPartIII 2.7; HyperfiniteLengthCategoriesPartIII 2.8; HyperfiniteLengthCategoriesPartIII 3.9; HyperfiniteLengthCategoriesPartIII 3.12; HyperfiniteLengthCategoriesPartIII 3.14. 2.12 uses 0.29 and 2.8–2.11, with HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartIII 2.8; HyperfiniteLengthCategoriesPartIII 3.9; HyperfiniteLengthCategoriesPartIII 3.12; HyperfiniteLengthCategoriesPartIII 3.13; HyperfiniteLengthCategoriesPartIII 3.14; HyperfiniteLengthCategoriesPartIII 4.15; HyperfiniteLengthCategoriesPartIII 4.17. 2.30 uses the internal types [m] (HyperfiniteLengthCategories 3.6), legality and its closure rules (HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategories 4.11), G-small types (HyperfiniteLengthCategoriesPartII 4.12), and signatures, length categories, relations, maps, bijections, hyperfinite products, peeling and iterated composites (HyperfiniteLengthCategoriesPartIII 1.2; HyperfiniteLengthCategoriesPartIII 2.4; HyperfiniteLengthCategoriesPartIII 3.11; HyperfiniteLengthCategoriesPartIII 3.12; HyperfiniteLengthCategoriesPartIII 3.13; HyperfiniteLengthCategoriesPartIII 4.15; HyperfiniteLengthCategoriesPartIII 5.19; HyperfiniteLengthCategoriesPartIII 5.20).

## Layer 3: The one-bit step as a convolution of boxes

This layer realises a move by one bit as a convolution of boxes: it measures the rise of the two dials, fixes the boxes and their counts, splits the alphabet into a head of good columns and a packed tail, encodes the column index injectively with a two-register coder, assigns tiles to passes and tile indices, and places the tiles in [−1/2, 1/2]^d.

### 3.13 Rises

A *rise* r is a move src → dst along a hue by 1 (1.2). Put bit = src_hue, the count of src at that hue; t = q(bit)·x(1)/P(src); u = y(1)/(q(bit)·B(src)); h = 1 − u; width(b) = 2^(cat + b) for b ∈ ℕ; I = width(bit); and α = (h/(1 + t))^d.

Lean: `OneBitRise`, `OneBitRise.bitIdx`, `OneBitRise.relRise`, `OneBitRise.relFall`, `MixingStage.laneWidth` and `OneBitRise.palette` (t, u, width and I).

Prove:

- (a) 1/(100d) ≤ t ≤ 100/d and 1/(100d) ≤ u ≤ 100/d; 1/2 ≤ h ≤ 1; (1 + t)·P(src) = P(dst) and h·B(src) = B(dst); price(dst)/price(src) = 2α/(1 + t)^8 ∈ [1 − N^(−138), 1]; and 1/4 ≤ α ≤ 1.
- (b) t/u = (B/P)(src)·q(1)·q(bit)², and 3/5 ≤ t/u ≤ 11/10.
- (c) s^(−100000) ≤ I ≤ zmin; lanes ≤ zmin for every shape; and (lanes(src)/I)·(t/u)^d ≤ s^90000·I.

Route (T1).
- (a) 1.3(b)–(d) and 1.5: x(1) and y(1) lie between path(1)/2 and 2·path(1) with path(1) = log 2/d, q(bit) ∈ [1, 101/100] and P, B ∈ [3/2, 5/2]; the ratio is the case k = 1 of 1.5(a), with 1 − tax = 1/(1 + t) and 1 − toll = q(1)·h/(1 + t); and α ≥ (1 + t)^8/4 from 2α/(1 + t)^8 ≥ 1/2.
- (b) x(1) = q(1)·y(1); B/P ≥ 3/5; B ≤ 2 ≤ P; q ≤ 101/100.
- (c) 1.1(c); cat + bit ≤ cat + spec ≤ d (bit ≤ full_i ≤ spec, 1.2), and bits + 4cat ≤ 48w + marker + spec + 4cat ≤ d. Then lanes·(t/u)^d/I = lanes·(B/P)^d·2·4^bit/I ≤ 2·10^5·2^(bit − cat) (1.6(a)), which is at most s^90000·2^(cat + bit) because s^(−90000) ≤ 2^(0.9·cat) (1.1(c)).

*Needs:* 1.1; 1.2; 1.3; 1.5; 1.6.

Locators: OAI26lib Geo/Rise.lean (Rise, Stage.width, bit, t, u, h, I, alpha, t_rule, u_rule, h_rule, P_mul, B_mul, price_ratio, alpha_rule, aspect, aspect_lo, aspect_hi, I_bound, reserve, lanes_bound). OAI26TSF §12.4.2, the paragraph on the convolution for a single bit (p. 343), has 1 + t = P′/P, 1 − u = B′/B and an active alphabet of size exp(c + w).

*Status:* T1.

**Checks.**

- *The size of t and u.* With the bounds of 1.3, t ∈ [0.277/d, 0.934/d] and u ∈ [0.137/d, 0.463/d], well inside [1/(100d), 100/d].
- *The ratio of (a) from 1.5(a).* (1 − toll)^d·(1 − tax)^8 = (q(1)·h/(1 + t))^d·(1 + t)^(−8) = 2·h^d/(1 + t)^(d+8) = 2α/(1 + t)^8, using q(1)^d = 2.

### 3.14 The boxes of a step

Put K = A^500, tests = A^400, samples = A^1000, cut = A^(−200), band = 1 − cut, swing = cut/5 and retained = band^d. For a rise put bypass = ⌊lanes(src)/I⌋, zone = band·h, row = zone/K, side = row/(1 + t), span = t·side, target = band·u/span, T = ⌊target⌋, field = T·span and rate = K/T.

Lean: `MixingStage.zCount`, `MixingStage.bandFactor`, `OneBitRise.ySpan`, `OneBitRise.yCount`, `OneBitRise.rateOf` and `OneBitRise.bypassCount` (K, band, span, T, rate and bypass; zone, row and side enter through span).

Prove:

- (a) band ∈ [1/2, 1]; Close(2·cut, band, 1); Close(A^(−195), retained, 1); and retained ≥ 1 − A^(−195).
- (b) row = side + span; side·K = band·h/(1 + t); (side·K)^d = retained·α; target/2 ≤ T ≤ target and T ≥ 1; field/T = span; |band·u − field| ≤ span and field ≤ band·u; zone + field ≤ band; K/target = (t/u)·h/(1 + t); rate + 3/A ≤ t/u; 11/20 ≤ rate ≤ 11/10; and bypass ≤ lanes(src)/I.

Route (T1).
- (a) 0.28(d) for powers, with 2d·cut = 2·N^200·A^(−200) ≤ A^(−195).
- (b) From the definitions; target = K·(u/t)·(1 + t)/h ≥ 2, so T ≥ 1 and T ≥ target − 1 ≥ target/2. rate − K/target ≤ K/(T·target) ≤ 2K/target² ≤ 2.42/K, while t/u − K/target = (t/u)·(t + u)/(1 + t) ≥ 0.011/d ≥ 3/A + 2.42/K; and rate ≥ K/target ≥ (3/5)·(11/12), as t + u ≤ 1/100.

*Needs:* 0.28; 1.5; 3.13.

Locators: OAI26lib Geo/Laser.lean (K, tests, samples, cut, band, swing, retained, band_rule, band_close, retained_close, retained_ge, bypass, zone, row, side, span, target, T, field, rate, row_split, side_K, side_volume, T_rule, field_div, field_width, joint_width, rate_le, rate_rule, bypass_rule).

*Status:* T1.

**Checks.**

- *No division by zero in rate.* target ≥ K·(10/11) ≥ 2, so T ≥ 1 and rate = K/T is a genuine quotient, not the junk value K/0 = 0.
- *The boxes fill the band.* zone + band·u = band·(h + u) = band, and field differs from band·u by less than span: the z-box and the y-box together have width band up to one span.

### 3.15 Head and tail of the palette

Put rows = A^64, pack = n^130, β = α − A^(−40), cols = ⌊β·rows⌋, R = ⌊2I/rows⌋, C = ⌊R/(1 + t)^8⌋ and good = cols·C.

Prove: 1/8 ≤ β ≤ α; Close(A^(−39), cols, α·rows); Close(s^500, R, 2I/rows); Close(s^500, C, R/(1 + t)^8); C·(1 + t)^8 ≤ R; rows·R ≤ 2I; cols, R, C > 0; Close(A^(−38), good, (price(dst)/price(src))·I) and good ≤ (price(dst)/price(src))·I ≤ I; Close(A^(−38), (good/I)·price(src), price(dst)); and pack·(I − good) ≤ I.

Route (T1). 1.7(b) for the floors, since β·rows ≥ A^63/8 and 2I/rows ≥ s^(−90000) are large; Close(8·A^(−40), β, α); products of Close (0.28(d)); α·rows·(2I/rows)/(1 + t)^8 = (price(dst)/price(src))·I by 3.13(a). The tail: good ≥ (1 − A^(−38))·(price(dst)/price(src))·I ≥ (1 − A^(−38))(1 − N^(−138))·I ≥ (1 − 1/pack)·I.

*Needs:* 0.28; 1.5; 1.7; 3.13; 3.14.

Locators: OAI26lib Geo/Fraction.lean (rows, pack, beta, cols, R, C, good, beta_rule, cols_close, R_close, C_close, rows_fit, good_close, good_fit, good_price, pack). OAI26TSF §12.4.2, the paragraph on the convolution for a single bit (p. 343), enlarges the rows to J = ⌈I(1 + t)^(p+2)/(1 − u)^d⌉ with J − 2I overflow rows; here a head of good columns is kept and the tail is packed pack times into the alphabet.

*Status:* T1.

**Checks.**

- *The head misses at most a 1/pack fraction.* pack·(I − good) ≤ I is (I − good)/I ≤ n^(−130); the loss A^(−38) + N^(−138) of the two comparisons is far below n^(−130).

### 3.16 The two-register coder

A *turn* is take, keep or emit. For a rise and m ∈ ℕ put buckets(m) = ⌈rate·m⌉, and turn(m) = take if buckets(m) < A, emit if buckets(m) > 4A, keep otherwise. Put main(take, m) = 2m, main(keep, m) = m, main(emit, m) = ⌊(m + 1)/2⌋, extra(take, e) = ⌊(e + 1)/2⌋, extra(keep, e) = e and extra(emit, e) = 2e. The *schedule* is width(0) = A, width(i + 1) = main(turn(width i), buckets(width i)), depth(0) = bypass, depth(i + 1) = extra(turn(width i), depth i), mode(i) = turn(width i) and capacity(i) = width(i)·depth(i).

The *register step* of a turn: the next main register is 2g + b for take, g for keep and ⌊g/2⌋ for emit, given a main value g and a bit b; the next extra register is ⌊a/2⌋ for take, a for keep and 2a + (g mod 2) for emit, given an extra value a and a main value g; and pair(τ, a, g) = (next main(τ, g, a mod 2), next extra(τ, a, g)). Put divby(i) = rate·width(i); ticket(i, σ, k) = k·width(i) + σ for k < K; stamp = ⌊ticket/divby⌋; digit = ticket mod buckets(width i); send(i, σ, k) = min(stamp, T − 1); and step(i, (m, e), k) = pair(mode i, e, digit(i, m, k)). A pair (m, e) is *live* at i if m < width(i) and e < depth(i).

Lean: `RegisterTurn`, `OneBitRise.bucketCount`, `OneBitRise.turnAt`, `RegisterTurn.mainSize`, `OneBitRise.mainWidth`, `OneBitRise.modeAt`, `RegisterTurn.nextMain`, `RegisterTurn.nextExtra`, `RegisterTurn.regPair`, `OneBitRise.ticketOf`, `OneBitRise.sendOf`, `OneBitRise.digitOf` and `OneBitRise.regStep` (divby and stamp enter through send).

Prove:

- (a) A ≤ width(i) ≤ 4A; buckets(width i) + 1 ≤ (t/u)·width(i); if rate ≤ 1 no mode is emit, and if rate ≥ 1 none is take; capacity(i) ≤ A·bypass·(t/u)^i + 4iA; and capacity(d) ≤ s^80000·I.
- (b) pair(τ, ·, ·) is injective; for a < e and g < m, pair(τ, a, g) is below (main(τ, m), extra(τ, e)) in both coordinates; and step preserves liveness.
- (c) For σ < width(i): send = stamp; send is monotone in k; send·divby ≤ ticket < (send + 1)·divby; and |rate·send − k| ≤ 2.
- (d) For v, v′ live at i with send(i, v₁, k) = send(i, v′₁, k′) and step(i, v, k) = step(i, v′, k′): v = v′ and k = k′.

Route (T1).
- (a) Induction: rate ∈ [11/20, 11/10] (3.14(b)) gives A ≤ 2·buckets and buckets ≤ 8A, and each turn lands in [A, 4A]; buckets + 1 < rate·width + 2 ≤ (t/u − 3/A)·width + 2 ≤ (t/u)·width. The rate is fixed for the rise, so one of two cases holds at every i. If rate ≥ 1, capacity(i + 1) ≤ (buckets + 1)·depth ≤ (t/u)·capacity(i). If rate ≤ 1, capacity(i + 1) ≤ buckets·(depth + 1) ≤ g·capacity(i) + 4A with g = buckets/width ≤ min(1, t/u). Then bypass·(t/u)^d ≤ s^90000·I (3.13(c)), and A·s^90000·I + 4dA ≤ s^80000·I: the first summand is at most half the right side as 2A·s^10000 ≤ 1, and the second too, as I ≥ s^(−100000) and 8dA·s^20000 ≤ 1.
- (b) Case analysis on the turn.
- (c) T·divby = K·width and ticket < K·width; integer division.
- (d) Equal steps give equal extras and equal digits by (b). The two tickets lie in one half-open interval of length divby ≤ buckets, since their sends agree, and they are congruent modulo buckets, since their digits agree; so they are equal (Mathlib `Nat.ModEq.eq_of_abs_lt`), and reducing modulo width(i) gives σ and k.

*Needs:* 3.13; 3.14; 3.15; Mathlib `Nat.ModEq.eq_of_abs_lt`, `Nat.floor`, `Nat.ceil`.

Locators: OAI26lib Geo/Funnels.lean (Turn, buckets, turn, Turn.main, Turn.extra, width, depth, mode, width_range, buckets_le, no_emit, no_take, capacity, capacity_bound); Geo/Engine.lean (mainNext, extraNext, pair, pair_inj, pair_ok, divby, ticket, stamp, digit, send, live, step, step_live, send_stamp, send_mono, send_range, track, step_inj). OAI26TSF §12.4.2 (p. 341) realises each step by the design rule of its Theorem 11.23 (p. 315) and that theorem's proof, whose outline reverses the relation between output and input intervals one axis at a time (§11.3.1, p. 317); the coder, the tiles and the automaton of 3.16–4.22 are the library's.

*Status:* T1.

**Checks.**

- *Buckets must round up.* With buckets(m) = ⌊rate·m⌋ instead, at K = 7, T = 9 (rate 7/9) and width 4 there are 3 buckets and divby = 28/9 > 3: the tickets 0 and 3 have the same stamp 0 and the same digit 0, so (d) fails. With ⌈rate·m⌉ = 4 buckets the four tickets have distinct digits.
- *Small schedules, exhaustively.* For A ∈ {3, 4, 5}, K ∈ {5, …, 9}, every T with K/T ∈ [11/20, 11/10], bypass ∈ {1, 3, 5} and at most three coordinates, the widths stay in [A, 4A], the modes avoid emit when rate ≤ 1 and take when rate ≥ 1, and (send, step) is injective on live pairs and k, as (a)–(d) say.

### 3.17 The assignment of fuel tiles

Put Pass = [0, bypass), RID = [0, K)^d and YID = [0, T)^d. For a ∈ Pass and j ∈ RID let reg(a, j, 0) = (0, a) and reg(a, j, i + 1) = step(i, reg(a, j, i), j_i), with j_i = 0 for i ≥ d; state(a, j, i) is the first entry of reg(a, j, i); assign(a, j)_i = send(i, state(a, j, i), j_i); probe(a, i) = (the second entry of reg(a, 0, i)) mod 2; advance(i, σ, k, b) = next main(mode i, digit(i, σ, k), b); and tail(a, j) = reg(a, j, d).

Lean: `OneBitRise.regAt`, `OneBitRise.assignTile` and `OneBitRise.tailOf`; (c) is `OneBitRise.assign_tail_injective` with `OneBitRise.ncard_tails_le`.

Prove:

- (a) reg(a, j, i) is live at i; state(a, j, 0) = 0; and state(a, j, i + 1) = advance(i, state(a, j, i), j_i, probe(a, i)) < width(i + 1).
- (b) state(a, j, i) depends only on the j_k with k < i; and among j with the same entries below i, assign(a, j)_i is monotone in j_i.
- (c) assign(a, j) = assign(b, j′) and tail(a, j) = tail(b, j′) imply a = b and j = j′; and there are at most s^80000·I tails.

Route (T1).
- (a) Liveness by 3.16(b). If rate ≤ 1 there is no emit (3.16(a)), so the extra register never reads the main one and does not depend on j; if rate ≥ 1 there is no take, and the next main register ignores the bit. In both cases the bit read at i is probe(a, i).
- (b) Induction on i; 3.16(c).
- (c) 3.16(d) backwards from i = d to i = 0, where reg(a, j, 0) = (0, a); the tails are live at d, so there are at most capacity(d) ≤ s^80000·I of them (3.16(a)).

*Needs:* 3.13; 3.14; 3.16.

Locators: OAI26lib Geo/Assign.lean (Pass, RID, YID, reg, state, assign, advance, probe, reg_live, state_zero, state_succ, state_prefix, assign_mono, assign_inj, Tail, tail, tail_inj, card_tail).

*Status:* T1.

**Checks.**

- *Exhaustive small cases.* For the parameters of the second Check of 3.16, (assign, tail) is injective on Pass × RID, the recursion of (a) holds with the probe, and the number of tails is at most width(d)·depth(d).
- *Why the probe may read j = 0.* When rate ≤ 1 there is no emit, so the extra register never absorbs a digit and its parity at i is probe(a, i) for every j; when rate ≥ 1 there is no take and the bit is not read. A schedule with both a take and an emit would let the extra register absorb digits of j before its parity is read, and the formula of (a) with probe(a, i) would fail; 3.16(a) excludes such schedules.

### 3.18 Tiles

Put Designs = [0, samples)^d. For σ ∈ Designs, i < d, m ∈ ℕ, k < K and τ < T: shift(σ)_i = knot_samples(swing, σ_i); zmid(σ, i, k) = shift(σ)_i + knot_K(zone, k); ymid(τ) = knot_T(field, τ); and xmid(σ, i, m, k) = zmid(σ, i, k) + ymid(send(i, m, k)). For j ∈ RID, v ∈ YID and a ∈ Pass: cz(σ, j)_i = zmid(σ, i, j_i), cy(v)_i = ymid(v_i) and cx(σ, a, j)_i = xmid(σ, i, state(a, j, i), j_i). Inside(w, c, x) means |x_i − c_i| ≤ w/2 for every i < d; keepX(σ, a, x) means Inside(side, cx(σ, a, j), x) for some j ∈ RID; keepZ(σ, z) means Inside(zone, shift(σ), z).

Prove:

- (a) cx(σ, a, j) = cz(σ, j) + cy(assign(a, j)); |shift(σ)_i| + zone/2 ≤ h/2; |zmid| + row/2 ≤ h/2; |ymid| + span/2 ≤ field/2 ≤ (1 − cut)·u/2; and |xmid| + side/2 ≤ 1/2.
- (b) For k < l, xmid(σ, i, m, k) + side < xmid(σ, i, m, l); and a point lies in the x-tile Inside(side, cx(σ, a, j), ·) of at most one j, for given σ and a.
- (c) keepZ(σ, z) holds if and only if Inside(row, cz(σ, j), z) for some j ∈ RID.
- (d) |ymid(send(i, m, k)) − knot_K(field, k)| ≤ 4·field/K for m < width(i); and |cx(σ, a, j)_i − shift(σ)_i − knot_K(band, j_i)| ≤ A^(−495).

Route (T1).
- (a) The bounds of ActivationOfProjectedProductsPartII §4.14(e) for the three grids, with h + u = 1 and row = side + span.
- (b) Knots of the zone are row apart and send is monotone (3.16(c)), so consecutive centres are at least row = side + span > side apart; then induction on the coordinates with 3.17(b), the states agreeing below the first coordinate where two indices differ.
- (c) The cover and the bound of ActivationOfProjectedProductsPartII §4.14(e) for the K knots of width zone, whose cells have width row.
- (d) ymid(τ) − knot_K(field, k) = ((rate·τ − k) + (rate − 1)/2)·field/K, and |rate·send − k| ≤ 2 (3.16(c)). knot_K is linear in the width, and zone + field − band = field − band·u has size at most span (3.14(b)); span + 4·field/K ≤ 500/(dK) ≤ A^(−495).

*Needs:* 3.13; 3.14; 3.16; 3.17; ActivationOfProjectedProductsPartII §4.14(e).

Locators: OAI26lib Geo/Tiles.lean (Design, shift, zmid, ymid, xmid, cz, cy, cx, Inside, keepX, keepZ, cx_eq, zone_bound, zmid_bound, ymid_bound, xmid_bound, xmid_gap, xmid_unique, cx_unique, keepZ_iff, ymid_track, cx_track, cx_shift).

*Status:* T1.

**Checks.**

- *Rate one.* When T = K, rate = 1 and the identity of the route reads ymid(τ) − knot_K(field, k) = (τ − k)·field/K; with send = k the y-centre is the k-th knot of the field exactly.
- *Tiles fit in the unit cube.* |xmid| + side/2 ≤ (h/2 − row/2) + (field/2 − span/2) + side/2 = h/2 + field/2 − span ≤ h/2 + u/2 = 1/2, using row = side + span.

### Examples

A rise along fog from a fog-free shape; its boxes zone, row, side, span and field; the palette of good columns; the schedule of the coder at rate < 1 (takes and keeps only) and at rate > 1 (keeps and emits only); the x-tiles cx(σ, a, j) for a fixed design σ.

### Dependencies

3.13 uses 1.1, 1.2, 1.3, 1.5 and 1.6. 3.14 uses 0.28, 1.5 and 3.13. 3.15 uses 0.28, 1.5, 1.7, 3.13 and 3.14. 3.16 uses 3.13–3.15 and Mathlib `Nat.ModEq.eq_of_abs_lt`. 3.17 uses 3.13, 3.14 and 3.16. 3.18 uses 3.13, 3.14, 3.16 and 3.17, with ActivationOfProjectedProductsPartII §4.14(e).

## Layer 4: Retention, regular suites, the decoding automaton and scores

This layer measures how much of a uniform grid the tiles keep under a random translation, samples a regular suite of designs from the sampling theorem, bounds the points the suite leaves uncovered or unclear, decodes the tile index of a point coordinate by coordinate, and selects the tile index and the assignment by lexicographic scores.

### 4.19 Retention under random translations

For a grid size n ≥ 1, w ∈ ℝ and g ∈ [0, n)^d, put knots(w, g)_i = knot_n(w, g_i). Call n *fine* if n ≥ s^(−450).

Prove, for a rise, a ∈ Pass and σ ∈ Designs:

- (a) For fine n: Close(s^300, freq_g keepZ(σ, knots(h, g)), retained); Close(s^300, freq_g Inside(side, cx(σ, a, j), knots(1, g)), side^d) for every j ∈ RID; Close(s^300, freq_g keepX(σ, a, knots(1, g)), retained·α); and α − A^(−185) ≤ freq_g keepX(σ, a, knots(1, g)).
- (b) For every point x ∈ ℝ^d: freq_(σ∈Designs) keepX(σ, a, x) ≤ α + A^(−185).

Route (T1).
- (a) 1.7(c) with η = s^350: d·η ≤ s^300, and 1/n ≤ s^450 ≤ (η/2)·band and ≤ (η/2)·side; the centres satisfy the bounds of 3.18(a). The x-tiles of distinct j are disjoint (3.18(b)), so 1.7(a) and 0.28(d) sum K^d comparisons, and K^d·side^d = retained·α (3.14(b)); then Close(A^(−195), retained·α, α).
- (b) If x lies in the tile of j for σ, then |x_i − knot_K(band, j_i)| ≤ side/2 + A^(−495) + swing/2 ≤ swing·(1 + A^(−250))/2 (3.18(d)). Such j number at most e^(A^(−210))·(K·swing/band)^d (1.7(c) with η = A^(−240)), and for each, the frequency over σ is at most e^(A^(−210))·(side/swing)^d (1.7(c) over shift(σ), with 1/samples ≤ A^(−240)·side/swing). As K·side/band = h/(1 + t), the product is Up(2·A^(−210), ·, α); since 2·A^(−210) ≤ A^(−190)/2 and A^(−190) ≤ 1, 0.28(e) gives at most α·(1 + A^(−190)) ≤ α + A^(−185), using α ≤ 1.

*Needs:* 0.28; 1.7; 3.13; 3.14; 3.17; 3.18.

Locators: OAI26lib Geo/Retention.lean (knots, Fine, z_retention, tile_retention, x_retention, x_retention_ge, window, candidate, candidate_sum, tile_upper, shift_retention_le).

*Status:* T1.

**Checks.**

- *Retention of the z-tiles is band^d.* keepZ asks every coordinate of z to lie in a window of width zone = band·h inside a grid of width h, so the fraction kept is (zone/h)^d = band^d = retained up to s^300, and retained ≥ 1 − A^(−195): almost every point is kept.
- *Averaging (a) against (b).* Averaging (b) over the grid points x = knots(1, g) and exchanging the two averages gives the average of freq_g keepX(σ, a, ·) over σ, which (a) puts at least at α − A^(−185): the two bounds put the average between α − A^(−185) and α + A^(−185), within A^(−185) of α.

### 4.20 Regular suites

A *suite* is a list S of tests designs, S_τ for τ < tests. For a rise and a grid size n, S is *regular*, Regular(n, S), if for every a ∈ Pass and g ∈ [0, n)^d: |freq_(τ<tests) keepX(S_τ, a, knots(1, g)) − freq_(σ∈Designs) keepX(σ, a, knots(1, g))| ≤ A^(−47). S *covers* x for a, Covered(S, a, x), if β ≤ freq_(τ<tests) keepX(S_τ, a, x).

Prove:

- (a) If n is fine and n ≤ s^(−10000), a regular suite exists.
- (b) If n is fine and S is regular, then freq_g ¬Covered(S, a, knots(1, g)) ≤ A^(−130) for every a ∈ Pass.

Route (T1).
- (a) log(bypass·n^d) ≤ (bits + 4cat)·log 2 + 10^4·d·N^40 ≤ A^47. Apply ApproximateNashEquilibria §3.1 (the sampling theorem) to the 2·#(Pass × [0, n)^d) functions f and 1 − f on Designs, f(σ) the indicator of keepX(σ, a, knots(1, g)), with x the uniform distribution on Designs, ε = A^(−47) and k = tests: log #J ≤ log 2 + A^47 < 2·A^400·A^(−94). The k-uniform x′ it gives is the law of a list S of k designs, and the one-sided bounds for f and for 1 − f give the two-sided bound.
- (b) Put v(g) = freq_σ keepX(σ, a, knots(1, g)). Then v(g) ≤ α + A^(−185) (4.19(b)) and the average of v over g is at least α − A^(−185) (4.19(a), exchanging the averages). An uncovered g has v(g) < β + A^(−47), so α + A^(−185) − v(g) ≥ A^(−44), as A^(−44) + A^(−47) ≤ A^(−40). Averaging, A^(−44)·freq_g ¬Covered ≤ 2·A^(−185).

*Needs:* 1.2; 1.5; 1.7; 3.13; 3.14; 3.15; 3.17; 3.18; 4.19; ApproximateNashEquilibria §3.1.

Locators: OAI26lib Geo/Sample.lean (Atlas, log_card, Suite, Regular, regular, Covered, uncovered). The library proves (a) with its own two-sided sampling lemma, XTR/Empirical.lean empirical, proved by an exponential potential under other hypotheses; the route above cites the sampling theorem where ApproximateNashEquilibria states it.

*Status:* T1.

**Checks.**

- *The sampling hypothesis holds with room.* 2kε² = 2·A^400·A^(−94) = 2·A^306, while log #J ≤ log 2 + A^47.
- *Both directions are needed.* The sampling theorem bounds the suite's frequency only from below; applied to f alone it gives freq_S ≥ freq − A^(−47), and the bound from above comes from 1 − f, whose suite frequency is 1 − freq_S because a list of k ≥ 1 designs has frequencies summing to 1.

### 4.21 Clearance and the decoding automaton

Put precision = A^4000, states = [0, 4A) and stamps = states ⊔ {none}. The *faces* of a suite S are the tuples (τ, i, m, k, ±) in [0, tests) × [0, d) × states × [0, K) × {+, −}, the face (τ, i, m, k, ±) being located at xmid(S_τ, i, m, k) ± side/2. Clear(S, x) means that no face has |x_i − location| ≤ 1/precision; Good(S, a, x) means |x_i| ≤ 1/2 for every i, Clear(S, x) and Covered(S, a, x); and boosted(a, x)_i = x_i + 4·probe(a, i). For σ ∈ Designs, m ≤ d, a ∈ Pass and x ∈ ℝ^d, scan(σ, m, a, x) is state(a, j, m) for a j ∈ RID with |x_i − cx(σ, a, j)_i| ≤ side/2 for every i < m, if such a j exists, and none otherwise.

Prove, for a rise:

- (a) #stamps ≤ precision; #faces ≤ A^950; for fine n, freq_g ¬Clear(S, knots(1, g)) ≤ A^(−130); and if moreover S is regular, freq_g ¬Good(S, a, knots(1, g)) ≤ A^(−120).
- (b) For every pass a, coordinate i < d and point x with |x_i| ≤ 1: |boosted(a, x)_i| ≤ 5, since probe(a, i) is 0 or 1. If Good(S, a, x), Good(S, b, y) and |boosted(a, x)_i − boosted(b, y)_i| ≤ 1/precision, then probe(a, i) = probe(b, i) and |x_i − y_i| ≤ 1/precision. If Clear(S, x), m < 4A, |x_i − y_i| ≤ 1/precision and |x_i − xmid(S_τ, i, m, k)| ≤ side/2, then |y_i − xmid(S_τ, i, m, k)| ≤ side/2.
- (c) scan(σ, 0, a, x) does not depend on (a, x); keepX(σ, a, x) holds if and only if scan(σ, d, a, x) ≠ none; and for τ < tests and i < d, if Good(S, a, x), Good(S, b, y), scan(S_τ, i, a, x) = scan(S_τ, i, b, y) and |boosted(a, x)_i − boosted(b, y)_i| ≤ 1/precision, then scan(S_τ, i + 1, a, x) = scan(S_τ, i + 1, b, y).

Route (T1).
- (a) #stamps = 4A + 1 ≤ A^4000; there are 8·tests·d·A·K = 8·A^901·N^200 ≤ A^950 faces. For each face, 1.7(c) with a window of width 2/precision bounds the frequency of grid points within 1/precision of it by 2·A^(−4000) + s^450 ≤ A^(−2000); the union bound gives A^950·A^(−2000) ≤ A^(−130); adding the uncovered frequency of 4.20(b) gives 2·A^(−130) ≤ A^(−120).
- (b) |4(probe(a, i) − probe(b, i))| ≤ |x_i − y_i| + 1/precision ≤ 1 + 1/precision < 4; Clear keeps x_i more than 1/precision away from both faces of the tile, so y_i is on the same side of each.
- (c) The indices j of a partial scan agree below m (3.18(b)); a scan at i extends by the tile index of x_i, which y_i shares by (b), and the next state is advance with the common probe (3.17(a)).

*Needs:* 1.7; 3.13; 3.14; 3.16; 3.17; 3.18; 4.19; 4.20.

Locators: OAI26lib Geo/Clarity.lean (precision, StateSpace, Stamp, stamp_bound, Face, face_bound, faceLoc, Clear, Good, boosted, unclear, loss, boosted_bound, boosted_probe, robust); Geo/Decoder.lean (code, Partial, scan, partial_unique, scan_start, scan_final, extend, scan_next).

*Status:* T1.

**Checks.**

- *The boost separates the probes.* For x_i, y_i ∈ [−1/2, 1/2] and probes 0 and 1, the boosted coordinates lie in [−1/2, 1/2] and [7/2, 9/2], at distance at least 3 > 1/precision: one coordinate carries both the point and the probe bit.
- *The count of faces.* 2·tests·d·#states·K = 2·A^400·N^200·4A·A^500 = 8·A^901·N^200, and N^200 = A^(2/5), so the count is A^(901.4 + log_A 8) ≤ A^950.

### 4.22 Tones and scores

Put ysep(τ) = ymid(τ) + span/2 and gap = margin·span/2. A *separator* for a design σ is a function zsep assigning to i < d, m ∈ ℕ and τ < T a real b with |b| ≤ 1 such that b ≤ zmid(σ, i, k) − row/2 for every k < K with τ < send(i, m, k), and zmid(σ, i, k) + row/2 ≤ b for every other k < K. For a separator, the *tones* are yTone(v, τ, y) = [τ < v]·(y − ysep(τ)), zTone(σ, i, m, k, τ, z) = [τ < send(i, m, k)]·(z − zsep(i, m, τ)) and xTone(σ, i, m, k, τ, x) = [τ < send(i, m, k)]·(x − ysep(τ) − zsep(i, m, τ)), where [·] is 1 or 0. With volume(i) = (s^500)^i, the *scores* are yScore(v, y) = Σ_(i<d) Σ_(τ<T) volume(i)·yTone(v_i, τ, y_i), and zScore(σ, a, j, z) and xScore(σ, a, j, x), the same sums with the tones taken at (state(a, j, i), j_i).

Prove:

- (a) A separator exists; fix one, zsep. Then xScore(σ, a, j, y + z) = yScore(assign(a, j), y) + zScore(σ, a, j, z), and the three scores are continuous in their last argument.
- (b) If j and l agree below i and z lies in Inside(row, cz(σ, l), ·), then zScore(σ, a, j, z) < zScore(σ, a, l, z) + volume(i)·gap. If v_i ≠ v′_i and y lies in Inside((1 − margin)·span, cy(v), ·), then volume(i)·gap ≤ yScore(v, y) − yScore(v′, y).
- (c) *Selection.* If x lies in Inside((1 − margin)·side, cx(σ, a, j), ·), y in Inside((1 − margin)·span, cy(v), ·) and z in Inside(row, cz(σ, l), ·), with x = y + z and yScore(v, y) + zScore(σ, a, l, z) ≤ xScore(σ, a, j, x), then j = l and assign(a, j) = v.
- (d) Every statement of (a)–(c) holds for every separator in place of the fixed one.

Route (T1).
- (a) If no k has send(i, m, k) ≤ τ, take b = −1, which lies below every left end of a z-cell by 3.18(a); otherwise take the right end zmid(σ, i, k) + row/2 of the cell of the largest such k. Monotonicity of send (3.16(c)) and the spacing row of the z-cells give both inequalities and |b| ≤ 1. The tones add because the indicators agree, assign(a, j)_i being send at (state(a, j, i), j_i); each score is a finite sum of continuous functions.
- (b) For coordinates m ≤ i the states agree and the z-tone of j is dominated by that of l; for m > i each term is at most 2·volume(m) ≤ 2·volume(i)·s^500 in size. As T ≤ u/span and 4du·s^400 < span², 2d·T·s^500 < margin·span/2: indeed side = band·h/(K(1 + t)) ≥ 1/(4.04·K), t ≥ 1/(100d) gives span ≥ 1/(404·dK), du ≤ 100, and 400·404²·N^500400·exp(−400·N^40) < 1. For y: one threshold τ separates v_i from v′_i, and the knots of the field are span apart.
- (c) Induction on i: assign(a, j)_i ≠ v_i contradicts (b); then |z_i − cz(σ, j)_i| < row/2, and the uniqueness of ActivationOfProjectedProductsPartII §4.14(e) gives j_i = l_i.
- (d) The routes of (a)–(c) use of the separator only |b| ≤ 1 and its two inequalities.

*Needs:* 1.1; 3.13; 3.14; 3.16; 3.17; 3.18; ActivationOfProjectedProductsPartII §4.14(e).

Locators: OAI26lib Geo/Tone.lean (ysep, zsep_exists, zsep, gap, yTone, zTone, xTone, xTone_add, zTone_dom, zTone_cost, yTone_gap, yTone_dom); Geo/Score.lean (volume, yScore, zScore, xScore, xScore_add, xScore_cont, yScore_cont, zScore_cont, zScore_dom, yScore_gap, select). (d) is written here: the library chooses one separator, and its proofs use only the properties listed.

*Status:* T1; (d) written here, T1.

**Checks.**

- *Lexicographic weights.* volume(i + 1)/volume(i) = s^500, and the total weight of all later coordinates, Σ_(m>i) volume(m)·2T ≤ 4T·s^500·volume(i), is below volume(i)·gap: a difference at coordinate i outweighs every later one, as the route of (b) computes.
- *Two separators.* The z-cells of consecutive k abut: their centres zmid(σ, i, k) are row apart and each cell has width row, so the right end of the cell of k is the left end of the cell of k + 1. When some but not all k < K have send(i, m, k) ≤ τ, the two inequalities therefore force b to the common end of the cell of the last such k and the next cell. The freedom is at the two ends: when no k has send(i, m, k) ≤ τ, every b with −1 ≤ b ≤ zmid(σ, i, 0) − row/2 is a separator, and when every k has (always at τ = T − 1, as send ≤ T − 1), every b with zmid(σ, i, K − 1) + row/2 ≤ b ≤ 1 is; both are intervals of positive length, as |zmid| + row/2 ≤ h/2 ≤ 1/2 (3.18(a) and 3.13(a)). So separators are not unique, and (d) says the selection does not depend on the choice.

### Examples

For a fine grid knots(1, g): the fraction kept by the x-tiles, close to α; a regular suite and the grid points it covers; the scan of a good point, coordinate by coordinate; the scores of a decomposition x = y + z and the selection of j and assign(a, j).

### Dependencies

4.19 uses 0.28, 1.7, 3.13, 3.14, 3.17 and 3.18. 4.20 uses 1.2, 1.5, 1.7, 3.13–3.15, 3.17, 3.18 and 4.19, with ApproximateNashEquilibria §3.1. 4.21 uses 1.7, 3.13, 3.14, 3.16–3.18, 4.19 and 4.20. 4.22 uses 1.1, 3.13, 3.14 and 3.16–3.18, with ActivationOfProjectedProductsPartII §4.14(e).

## Layer 5: Idempotent splittings, tapes, lanes and steps

This layer splits abelian groups by idempotents with their write maps and masses, counts boards and steps, builds the tape space with the lights of the blocks, defines media and the lanes of a board, proves that the lanes of a board number 2^(bits + 4cat), and describes the fibres of a step.

### 5.23 Idempotent splittings of abelian groups

For an abelian group X, an *idempotent* (the collection's prism) is an additive map P : X → X with P∘P = P. Its *mass* is Nat.card {x : P x = x}, the natural cardinality, which is 0 for an infinite set. For a fixed point f of P, write(f, x) = x − P x + f. Idempotents P and P′ are *apart* if P∘P′ = 0.

Prove:

- (a) P(write(f, x)) = f; write(P x, x) = x; write(f, write(g, x)) = write(f, x); if P is apart from P′ and g is a fixed point of P′, then P(write′(g, x)) = P x, write′ being the write of P′; and the writes of two mutually apart idempotents commute.
- (b) The zero idempotent has mass 1 and the identity has mass #X (natural cardinality); the product of idempotents on X × X′ has the product of the masses; for a finite type ι, the idempotent acting coordinatewise on X^ι has mass mass(P)^#ι; id − P is an idempotent apart from P on both sides, with mass(P)·mass(id − P) = #X; and if P = lift∘read with read∘lift = id for maps read : X → Z and lift : Z → X, then mass(P) = #Z.

Route (T1 (algebra)). (a) Additivity and P∘P = P give the write identities; expanding the two writes gives commutation under the two apartness hypotheses. (b) Over ℤ, X is a module and P a linear idempotent (Mathlib `AddMonoidHom.toIntLinearMap`). Mathlib's decomposition of a module by an idempotent: for every ring R, R-module M and R-linear P with P∘P = P, the range and the kernel of P are complementary (Mathlib `LinearMap.IsIdempotentElem.isCompl`), and M ≅ range P × ker P (Mathlib `Submodule.prodEquivOfIsCompl`, `LinearAlgebra/Projection.lean`). With R = ℤ, range P is the set of fixed points of P and ker P the set of fixed points of id − P; Nat.card of a product and of a function space (Mathlib `Nat.card_prod`, `Nat.card_pi`) gives the product formulas; read and lift restrict to inverse bijections between the fixed points of P and Z (Mathlib `Nat.card_congr`).

*Needs:* Mathlib `IsIdempotentElem`, `LinearMap.IsIdempotentElem.isCompl`, `Submodule.prodEquivOfIsCompl`, `AddMonoidHom.toIntLinearMap`, `Nat.card_prod`, `Nat.card_pi`, `Nat.card_congr`.

Locators: OAI26lib Geo/Prism.lean (Prism, Fix, mass, write, Apart, write_comm, black, mass_black, full, mass_full, prod, mass_prod, repeatOn, mass_repeatOn, other, apart_other, mass_other, mass_of).

*Status:* T1 (algebra).

**Checks.**

- *Masses on 𝔽₂².* For P(a, b) = (a, 0) on 𝔽₂², the fixed points are (0, 0) and (1, 0), mass 2; id − P(a, b) = (0, b) has mass 2; and 2·2 = 4 = #𝔽₂².
- *Writes overwrite.* With P as above, f = (1, 0) and x = (0, 1): write(f, x) = (0, 1) − (0, 0) + (1, 0) = (1, 1), and P(1, 1) = (1, 0) = f; writing again with f′ = (0, 0) gives (0, 1), the same as write(f′, x).
- *Infinite groups.* For X = ℤ and P = id the mass is Nat.card ℤ = 0, and mass(id)·mass(0) = 0·1 = 0 = Nat.card ℤ: the junk value keeps the product formula true.

### 5.24 Blocks and steps

A *block* is a pair (i, a) of a hue and a glyph; blocks (i, a) and (j, b) are compatible if Compat(i, a, j, b) (2.8), and the *rank* of (i, a) is width(full_i) = 2^(cat + full_i). For a board s and a hue i, block(s, i) = (i, g_i(s)). A *step* f is a board s with a pending hue i; its target is t = push(s, i, 1), its rise is the move s → t (3.13), and id(f) = (block(s, i), s_i). For j ≠ i, slide(f, j) is the step (push(s, j, 1), i).

Lean: `HueBlock`, `MixingStage.blockRank` and `GlyphBoard.blockAt`.

Prove: the blocks of distinct pending hues of a board are compatible; boards and steps form finite types with 1 ≤ #boards ≤ A² and #steps ≤ A³; slide(f, j) is a step with id(slide(f, j)) = id(f) and target push(t, j, 1); and pushing j ≠ i keeps i pending and keeps block(·, i).

Route (T1). The board with every hue full gives #boards ≥ 1. Boards embed in (counts ≤ spec, glyph)^4 (full_i ≤ spec, 1.2), so #boards ≤ ((N^140 + 1)·4096)^4 ≤ 2^52·N^560 ≤ N^1000 = A², as 2^52 ≤ N^440; a step is a board with one of four hues, so #steps ≤ 4A² ≤ A³. The slides by 2.8(a).

*Needs:* 1.1; 1.2; 2.8; 3.13.

Locators: OAI26lib Geo/Folio.lean (Block, Block.Compat, Block.rank, block, Pending, compat, Stage.blank, card_board, Step, card_step, push_pending, push_block, slide, slide_id, slide_t).

*Status:* T1.

**Checks.**

- *The count of boards.* log₂ of the bound ((N^140 + 1)·4096)^4 is at most 4·(140·40 + 1) + 48 = 22452 at N = 2^40, against log₂ A² = 40000.

### 5.25 The tape space

Put Bit = ZMod 2. A *tape factor* is (𝔽₂^16)³, with 2^48 elements. For a glyph g and a bit b, spread(g)(b) puts b at the coordinates g₁, g₂ and g₃ of the three factors and 0 elsewhere; detect(g)(x) = x₁(g₁) + x₂(g₂) + x₃(g₃); and red(g) = spread(g)∘detect(g). The *tape light* of a block (i, g) is red(g) if i is red or mark, id − red(g) if i is blue, and 0 if i is fog. The *tape space* is Space = (hues → 𝔽₂^cat) × (tape factor)^w × 𝔽₂^(marker − w) × 𝔽₂^spec, and the *light* of a block a = (i, g) is the idempotent lights(a) on Space that keeps the row of i in the first factor and kills the other rows, applies the tape light of a in each of the w tape factors, is the identity on 𝔽₂^(marker − w) if i is mark and 0 otherwise, and is the identity on 𝔽₂^spec if i is fog and 0 otherwise.

Lean: `MixingStage.blankBoard`, the board blank with every hue full and the default glyph at every hue.

Prove: detect(g)(spread(h)(b)) = cross(g, h)·b; red(g) is an idempotent of mass 2 and id − red(g) one of mass 2^47; red(g) and red(h) are apart for orthogonal g and h; the lights of compatible blocks are apart; mass(lights(a)) = rank(a) = 2^(cat + full_i); and #Space = lanes(blank) = 2^(4cat + 47w + marker + spec), blank being the board with every hue full.

Route (T1). Evaluate detect on the three coordinates; cross(g, h) ≡ 0 mod 2 for orthogonal glyphs, so red(g)∘red(h) = spread(g)∘(cross(g, h)·detect(h)) = 0; red(g)∘red(g) = 3·red(g) = red(g) in ZMod 2. Compatible blocks: same glyph for red and blue or blue and mark, where red(g)∘(id − red(g)) = 0; orthogonal glyphs for red and mark; and distinct hues act on distinct rows and on the last two factors for at most one of them. The masses by 5.23(b): 2^cat for the row, then 2^w, (2^47)^w, 2^w·2^(marker − w) or 2^spec for red, blue, mark and fog. #Space = 2^(4cat)·2^(48w)·2^(marker − w)·2^spec, and bits(blank) = 47w + marker + spec.

*Needs:* 1.1; 1.2; 1.5; 2.8; 3.13; 5.23; 5.24; Mathlib `ZMod`.

Locators: OAI26lib Geo/Frames.lean (Bit, Strip, Tape, spot, spread, detect, cross, detect_self, redLight, mass_redLight, card_tape, mass_other, orth, tapeLight, tape_apart, Row, Extras, Space, lights, lights_apart, lights_mass, space_card). OAI26TSF Definition 12.14 (p. 342) indexes lanes by the prefix bits and four catalyst registers of width d^0.59; here cat = d^0.45 and the blocks act by binary projections.

*Status:* T1.

**Checks.**

- *detect∘spread is cross mod 2.* For g = (0, 0, 0) and h = (0, 0, 1), detect(g)(spread(h)(1)) = 1 + 1 + 0 = 0 = 2 mod 2, so red(g)∘red(h) = 0; for h = (0, 1, 1) it is 1 = cross, and red(g)∘red(h) = spread(g)∘detect(h) ≠ 0: non-orthogonal glyphs do not give apart lights.
- *The masses add up.* mass(red(g))·mass(id − red(g)) = 2·2^47 = 2^48 = #(tape factor), as 5.23(b) requires.

### 5.26 Media and lanes

A *medium* of the stage p is a finite type of tapes of cardinality lanes(blank), with for every block a a read map x ↦ read(a, x) ∈ ℕ and write maps (k, x) ↦ write(a, k, x), such that read(a, x) < rank(a); read(a, write(a, k, x)) = k for k < rank(a); write(a, read(a, x), x) = x; write(a, k, write(a, l, x)) = write(a, k, x); and, for compatible blocks a and b, read(a, write(b, l, x)) = read(a, x) and write(a, k, write(b, l, x)) = write(b, l, write(a, k, x)). Put wipe(a, x) = write(a, 0, x). For a board s, On(s, x) means read(block(s, i), x) < width(n_i) for every pending hue i, and Lanes(s) is the set of tapes x with On(s, x). A *cylinder* (s, a, m, pool) is a board s, a block a, m ≤ rank(a) and a predicate pool on tapes such that pool(x) implies wipe(a, x) = x and On(s, x) holds exactly when pool(wipe(a, x)) and read(a, x) < m. For a board s and a hue i, pool(s, i)(x) means wipe(block(s, i), x) = x and read(block(s, j), x) < width(n_j) for every pending j ≠ i.

Lean: `TapeMedium` and `TapeMedium.IsOn`; (d) for every medium, as (e) says, is `TapeMedium.card_lanes`.

Prove:

- (a) A medium exists: number the fixed points of each light of 5.25 by [0, rank(a)); read(a, x) is the number of lights(a)(x), and write(a, k, x) is the write (5.23) of the fixed point numbered k mod rank(a). The ranks are positive, so this defines a write for every natural k, and 5.23 and 5.25 give every axiom. Choose such a medium.
- (b) A cylinder (s, a, m, pool) gives a bijection Lanes(s) ≅ {pool} × [0, m).
- (c) For a pending hue i and every k, (push(s, i, k), block(s, i), width(n_i(push(s, i, k))), pool(s, i)) is a cylinder; for a step, the source (s, I) and the target (t, 2I) give cylinders with the same pool, and #Lanes(t) = 2·#Lanes(s).
- (d) #Lanes(s) = lanes(s) = 2^(bits(s) + 4cat) for every board s.
- (e) (b)–(d) hold for every medium of p, not only the chosen one.

Route (T1). (a) 5.23(a)–(b) and 5.25: mass(lights(a)) = rank(a), and compatible blocks have apart lights. (b)–(c) From the axioms. (d) Among boards with #Lanes(s) ≠ lanes(s), one with the most bits is not blank, because Lanes(blank) is every tape and #tapes = lanes(blank); it has a pending hue, and the step along it doubles both sides ((c) and 1.5(a)), against the maximality. (e) The routes of (b)–(d) use only the axioms of a medium and its cardinality.

*Needs:* 1.2; 1.5; 2.8; 3.13; 5.23; 5.24; 5.25.

Locators: OAI26lib Geo/Medium.lean (Medium, hasMedium, medium, Celluloid, read, put, wipe, bound, put_read, put_put, read_put, wipe_eq_iff, Compat.apart, Compat.swap, Compat.read); Geo/Lanes.lean (On, Lane, Cylinder, split, pool, source, target, card_dbl, lanes_dbl, blank_card, card_lane). (e) is written here: the library chooses its medium from hasMedium, and its proofs of (b)–(d) use only the axioms.

*Status:* T1; (e) written here, T1.

**Checks.**

- *The blank board.* blank has no pending hue, so On(blank, x) holds for every tape and #Lanes(blank) = #tapes = lanes(blank), the base of the induction of (d).
- *A step doubles.* At a step along i the source cylinder has m = I = 2^(cat + s_i) and the target cylinder m = 2^(cat + s_i + 1) = 2I with the same pool, so #Lanes(t) = 2·#Lanes(s), matching lanes(t) = 2·lanes(s) (1.5(a), k = 1).

### 5.27 Diamonds and fibres

For blocks a, b and tapes x, z put mix(a, x, z) = write(a, read(a, z), x), and Link(a, b, x, z) when mix(b, mix(a, x, z), z) = z. A *diamond* is four steps f, g, f′, g′ with f.s = g.s, g′.t = f′.t, f.t = g′.s, g.t = f′.s, id(f′) = id(f), id(g′) = id(g), and the blocks of f and g compatible.

Prove:

- (a) For compatible blocks a and b: Link(a, b, x, z) if and only if Link(b, a, x, z); and wipe(a, x) = wipe(a, y) and wipe(b, y) = wipe(b, z) if and only if Link(a, b, x, z) and y = mix(a, x, z).
- (b) Two steps from one board along distinct hues, with their slides (5.24), form a diamond; the four steps of a diamond, taken as (g, f, g′, f′), form a diamond; and On(f.s, x) and On(g′.t, z) give On(f.t, mix(a, x, z)), a the block of f.
- (c) For a step with block a: #pool(s, i) = bypass, bypass·I = lanes(s) and bypass·2I = lanes(t); a cylinder for a with this pool gives a bijection of its lanes with Pass × [0, m), with coordinates pass(x) and read(a, x); and for On(s, x) and On(t, y), pass(x) = pass(y) if and only if wipe(a, x) = wipe(a, y).
- (d) (a)–(c) hold for every medium of p, not only the chosen one.

Route (T1). The axioms of 5.26 and 5.26(d); (d) as in 5.26(e).

*Needs:* 1.5; 3.13; 3.14; 3.17; 5.24; 5.26.

Locators: OAI26lib Geo/Swap.lean (mix, read_mix, wipe_mix, Link, Compat.link, Compat.bridge, Diamond, make, flip, on_mix); Geo/Fibers.lean (Rest, card_rest, bypass_src, bypass_dst, number, chart, pass, pass_eq). (d) is written here.

*Status:* T1; (d) written here, T1.

**Checks.**

- *The fibre count is exact.* lanes(s)/I = 2^(bits + 4cat − cat − s_i) is a power of two, since a full non-fog hue other than the pending hue i gives bits ≥ s_i; so bypass = ⌊lanes(s)/I⌋ (3.14) has no rounding here, and bypass·I = lanes(s).
- *mix reads one block and keeps the rest.* read(a, mix(a, x, z)) = read(a, z) by the second axiom, and for b compatible with a, read(b, mix(a, x, z)) = read(b, x) by the fifth: mix takes the a-coordinate from z and every compatible coordinate from x.

### Examples

The idempotents red(g) and id − red(g) on (𝔽₂^16)³; the tape space of a stage with the lights of the four hues; the medium of 5.26(a); the lanes of the blank board (every tape) and of a board one step below it (half of them); a diamond of two steps from one board along red and mark.

### Dependencies

5.23 uses Mathlib's idempotent decomposition of modules and natural cardinality. 5.24 uses 1.1, 1.2, 2.8 and 3.13. 5.25 uses 1.1, 1.2, 1.5, 2.8, 3.13, 5.23 and 5.24. 5.26 uses 1.2, 1.5, 2.8, 3.13 and 5.23–5.25. 5.27 uses 1.5, 3.13, 3.14, 3.17, 5.24 and 5.26.

## Downstream consumers

A citation §k or §k(x) of this roadmap in the roadmaps below means section L.k (Conventions, Numbering).

- *ObstructionToMixingPartII* (panel activation, the finite stock of a stage, ready gates and stakes) is planned to build on 1.1–1.3, 1.5–1.7, 2.8, 3.13–3.15, 3.17, 3.18, 4.19–4.21, 5.24, 5.26 and 5.27, among them 1.1(a), (c), 1.3(c), 1.6(a), (c), 1.7(a), (b), 2.8(a), 3.13(a), (c), 3.18(a), 4.19(a), 4.20(a), 4.21(a), 5.26(c), (d) and 5.27(c).
- *ObstructionToMixingPartIII* (recipes, the realisation and the veto) is planned to build a cube of a running recipe, to apply 2.12(c) to it and to use 1.1, 1.6, 2.8, 2.9, 3.13–3.15, 3.17–3.18, 4.19–4.22, 5.24, 5.26 and 5.27, among them 2.8(a), 3.17(c), 4.19(a), 4.21(a)–(c), 4.22(c), 5.26(c) and 5.27(b)–(c). Its planned headline, in the section the family numbers 21, is the veto, proved in the collection's Lean development (OAI26lib Geo/Relative.lean, relative, applied in Production.lean, production). It derives the goal, its clause (d): for every large hyperreal L there is an internal stock fitting the environment of L such that no active action of the stock on an object of length 1 (dimension 1) without 2-torsion, in a length category at any scale at least EjS_2 of HyperfiniteLengthCategoriesPartII §5.14(e), admits an expanding net of the stated sizes. It derives it from one hypothesis, the sampling property for every scale, signature, length category, clock and object, its clause (e), which SamplingFromExpandingNetsPartII §4.19(b) proves. The veto is conditional on the activity of the action, the injectivity of every gate at a table ready at tolerance 1/L, its clause (a), which the roadmap applying the veto supplies. The collection's formal assemblies toward the results of ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness take the goal as a hypothesis.
- The stencil inequality 2.12(d) and the packing 0.29 apply to any configuration of subobjects, or of elements of a lattice with an isotone valuation, with bounded leakage, independently of cubes.

## Scope and ownership

This roadmap owns:

- environments and the logarithmic comparisons Up and Close with their calculus (0.28), and the packing inequality for relative ranks with values in a linearly ordered abelian group (0.29);
- stages, shapes and moves, the dials P and B with the defect and its reciprocity, the leading interaction, prices with tolls and taxes, the unit, signal and count, and the product formula for frequencies with the grid counts of knots (Layer 1);
- glyphs and boards, cubes in a length category at a scale, their completions, drops, faces and inks, the 49-slot code, the stencil inequality and the cube obstruction, and the legality of iterated composites in their data (Layer 2);
- rises, the boxes of a step, the palette, the two-register coder, the assignment of tiles and the tiles (Layer 3);
- retention under random translations, regular suites, clearance and the decoding automaton, tones, scores and the selection (Layer 4);
- idempotent splittings of abelian groups with their writes and masses, blocks and steps, the tape space, media, lanes, diamonds and fibres (Layer 5).

Section 0.28 belongs with the environments and the logarithmic comparison that SimultaneousArithmeticRealization plans, section 0.29 with the laws of relative rank of ContinuousRankLatticesAndFiltrationsPartIII §2.3, read in an ordered abelian group as HyperfiniteLengthCategoriesPartIII §0.21 reads them, and section 2.30 with the iterated composites of HyperfiniteLengthCategoriesPartIII §5.20(a); this roadmap states them as its own sections.

It leaves to named roadmaps, and states none of:

- internal types, the standard internal types ℕˢ and ℝˢ, transfer and the quotation ★, internal maps, [m] and the internal cardinality |I|ₕ, and legality: stated by HyperfiniteLengthCategories §§2.4, 2.5, 3.6, 3.7 and 4.9–4.11;
- the relations ≼ and ≺, scales and moderate elements, the residue field R_G with res, G-small types and residue sums: stated by HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 2.7 and 4.12;
- signatures, length categories at a scale, the relative-rank laws read in an ordered abelian group, leakage, objects, subobjects with their dimension, relations and their inverses, maps with images, preimages and kernels, rank–nullity, endomorphisms and inverses of bijective maps, hyperfinite products with single and eval, joins, the dimension of a product, peeling, block-triangular maps, and the squares and costs of iterated composites: stated by HyperfiniteLengthCategoriesPartIII §§0.21, 1.2, 2.4, 2.7, 2.8, 3.9, 3.11–3.14, 4.15–4.17, 5.19 and 5.20(b)–(c);
- the laws of relative rank of an isotone valuation: stated by ContinuousRankLatticesAndFiltrationsPartIII §2.1;
- knots of a uniform grid with their bound, cover, gap and uniqueness: stated by ActivationOfProjectedProductsPartII §4.14(e);
- the sampling theorem for k-uniform strategies: stated by ApproximateNashEquilibria §3.1;
- Davenport's lattice-point estimate: stated by SieveMethodsAndPrimePatterns §0.11a;
- densities of finite sets, Bernoulli's inequality, the exponential inequalities, the idempotent decomposition of a module, natural cardinality and congruences of natural numbers: already in the library (Mathlib, Exact supplier contracts below).

Section 2.30(a) builds the iterated composites of HyperfiniteLengthCategoriesPartIII §5.20(a) again, with their recursion, by the route of that section: §5.20(a) there asserts that such a family exists for fixed V, n and f, and legality in n and f as well (2.30(b)) can only be said of one explicit family. The squares and the costs of §5.20(b)–(c) there are cited, not restated.

This roadmap constructs no length category at a scale; the cube obstruction holds in every one. It does not treat the recipes, the realisation or the veto, which ObstructionToMixingPartIII plans, nor panel activation and stakes, which ObstructionToMixingPartII plans, nor the sampling property that the veto assumes. OAI26TSF Lemma 12.12 and Theorem 12.9 are compared, not stated. The lemma is a statement about exact lengths in ℚ-linear abelian categories, and the cube obstruction 2.12 takes its place in the collection. The theorem, the manuscript's obstruction to mixing, which it proves through the lemma, is a statement of another kind: a rule giving internal boxes, a mass unit and primitive stacks, under which some graph violates the graph inequality. The collection's statement on its subject is the goal of the third part of the family (Downstream consumers above), not a statement of this roadmap.

## Exact supplier contracts

### From Mathlib

- `Real.exp`, `Real.log`, `Real.exp_le_exp`, `Real.exp_log`, `Real.add_one_le_exp`, `Real.abs_exp_sub_one_sub_id_le` (|e^a − 1 − a| ≤ a² for |a| ≤ 1), `one_add_mul_le_pow` (Bernoulli's inequality, 1 + n·a ≤ (1 + a)^n for a ≥ −2): 0.28, 1.1, 1.3, 1.5.
- `Finset.dens` and its laws `Finset.dens_le_dens`, `Finset.dens_le_one`, `Finset.dens_union_le`, `Finset.dens_biUnion_le`, `Finset.dens_biUnion`, `Finset.dens_filter_add_dens_filter_not_eq_dens`, `Finset.dens_univ` (on a nonempty type), `Finset.dens_map_equiv`, `Finset.card_mul_dens`; `Fintype.card_piFinset`, `Fintype.card_pi`; `Int.floor`, `Int.ceil`, `Int.card_Icc` (the number of integers in [a, b] is b + 1 − a truncated at 0), `Nat.floor`, `Nat.ceil`: 1.7, 3.14–3.16.
- `Lattice`, `OrderBot`, `LinearOrder`, `IsOrderedAddMonoid`, `Finset.sum_range_id_mul_two`: 0.29.
- `Nat.ModEq.eq_of_abs_lt` (congruent natural numbers whose difference is less than the modulus in absolute value are equal): 3.16(d).
- `Real.exp`, `Real.log`, `Nat.floor`, `Nat.ceil`, `Nat.choose`, `Nat.card`, `Set.ncard`, `Fintype`, `Function.update`, `Monotone`, `Lattice`, `OrderBot`, `LinearOrder`, `IsOrderedAddMonoid`: the carriers of the statements of `Suggested.lean`.
- `IsIdempotentElem`, `LinearMap.IsIdempotentElem.isCompl` (range and kernel of a linear idempotent are complementary), `Submodule.prodEquivOfIsCompl` (a module is the product of complementary submodules), `AddMonoidHom.toIntLinearMap`, `Nat.card_prod`, `Nat.card_pi`, `Nat.card_congr`, `ZMod`: 5.23, 5.25.

### From Tau Ceti

No declaration of the pinned Tau Ceti is used.

### From TauCetiRoadmap.HyperfiniteLengthCategories

- §2.4: internal types, among them the internal type ★Stage of stages and the standard internal types (2.9).
- §2.5: transfer and the quotation ★, by which push, pending, fill and count act on scenes (2.9, 2.10).
- §3.6: internal maps and predicates, internal finiteness and cardinality |I|ₕ, and [m] with the values of its elements (2.9, 2.30).
- §3.7: ℕˢ and ℝˢ with their arithmetic (2.9).
- §§4.9–4.11: spaces, plots and legal families, legality on internal types and the closure rules, among them the legality of proofs (§4.9(c)) and of definitions by cases (§4.11(b)), so that store, edge, toss, rides and drops are legal (2.9, 2.10, 2.30).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartII

- §1.1 and its Conventions: the relations ≼ and ≺, with 1 ≺ x meaning that x is infinite (2.9).
- §1.2: scales and G-moderate elements (2.9, 2.10).
- §2.6: the residue field R_G and res, positive and infinite on moderate infinite elements (2.9, 2.10).
- §2.7(d): G-small internal types (2.10(d)).
- §4.12(a): [m] is G-small for G-moderate m (2.30).
- §4.12(b): residue sums, with the sum of a constant c over I equal to res|I|ₕ·c (2.10(d), 2.12).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartIII

- §0.21: the laws of relative rank of ContinuousRankLatticesAndFiltrationsPartIII read in a linearly ordered abelian group (0.29).
- §1.2 and §2.4: signatures and length categories at a scale, with Π, eval and single legal as functions of the index type (§1.2(b)) (2.9, 2.30).
- §§2.7–2.8: modularity of the dimension and the laws of leakage, D increasing in its first argument (2.11, 2.12).
- §3.9: objects and subobjects with their dimension, a bounded modular lattice on which dim is strictly increasing and modular (2.9, 2.11, 2.12).
- §3.11(a): relations, with their inverses and composites legal (2.30).
- §3.12: maps, coded by their graphs and equal when they agree at ⊤, with composition and subtraction legal; images, preimages and kernels, rank–nullity dim(U ⊓ ker f) + dim f(U) = dim U and D(f(U), V) = D(U, f⁻¹V) (2.10–2.12, 2.30).
- §3.13: injective maps, the existence of the inverse of a bijective map (§3.13(b)), and the ring End V (2.9, 2.12, 2.30).
- §3.14(b): the leakage of subobjects (2.11, 2.12).
- §4.15: hyperfinite products with single and eval, and maps into a product given by their evaluations (§4.15(b)–(c)) (2.12, 2.30).
- §4.16(d): joins ⋁U of a legal family, with ⋁U ≤ W when every U_i ≤ W (2.10(d)).
- §4.17(c): the dimension of a product of subobjects is the residue sum of their dimensions (2.12).
- §5.19(b): peeling (2.10(d)); §5.19(d): a map of a product whose diagonal blocks are injective and whose blocks vanish against the score is bijective (2.30).
- §5.20: iterated composites advance(n, f, k) of a legal sequence f with G-moderate length n, legal in k, with their squares (b) and their costs (c) (2.10); 2.30 builds the family by the route of §5.20(a) and makes it legal in n and f as well (2.10(b)).

### From TauCetiRoadmap.ContinuousRankLatticesAndFiltrationsPartIII

- Conventions: (V1), (V2), isotone valuations and the relative rank rel(a, b) = val(a) − val(a ⊓ b).
- §2.1(b), (d), (e): rel(a, b) = val(a ⊔ b) − val(b), the triangle inequality, and monotonicity in each argument, read in Γ by HyperfiniteLengthCategoriesPartIII §0.21 (0.29).

### From TauCetiRoadmap.ActivationOfProjectedProductsPartII

- §4.14(e): knot_n(w, i) = (i + 1/2)·w/n − w/2 for i < n; for w > 0, |knot_n(w, i)| + w/(2n) ≤ w/2 and every z with |z| ≤ w/2 is within w/(2n) of a knot; distinct knots are at least w/n apart; and |z − knot_i| < w/(2n) with |z − knot_j| ≤ w/(2n) forces i = j (1.7, 3.18, 4.22).

### From TauCetiRoadmap.ApproximateNashEquilibria

- §3.1, the sampling theorem: for a finite family J of functions with values in [0, 1] on a finite set, a mixed strategy x, ε > 0 and a natural k with log #J < 2kε², some k-uniform x′ supported in the support of x has x·f − ε ≤ x′·f for every f ∈ J (4.20(a)).

### From TauCetiRoadmap.SieveMethodsAndPrimePatterns

- §0.11a, Davenport's lattice-point estimate, used in dimension 1 with H = 1: a closed bounded interval contains a number of integers differing from its length by at most 1 (1.7(c)).

## References

- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, preprint, 2026, in the authors' repository openai/math at commit 25d68c0. Machine-written and not refereed. Theorem 11.23 (p. 315) and §11.3.1 (pp. 316–317); Theorem 12.9 (p. 338); Definition 12.10 (p. 339); Lemma 12.12 and Definition 12.13 (p. 340); §12.4.2 (pp. 341–343), with Definition 12.14 and the paragraph on the widths and volumes of the boxes (p. 342), the paragraph on the volume lost on completing the spectator block (pp. 342–343), and the paragraph on the convolution for a single bit (p. 343).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, folder lean/OAI of openai/math at commit 25d68c0. Machine-written and not refereed. The files under lean/OAI/NumberTheory/EllipticRank named at each section: Geo/Envelope, Stage, Hierarchy, Shape, Chip, Pitch, Defect, Price, Tuning, Freq, Occupancy, Rise, Laser, Fraction, Funnels, Engine, Assign, Tiles, Retention, Sample, Clarity, Decoder, Tone, Score, Prism, Folio, Frames, Medium, Lanes, Swap and Fibers; FW/Board, Vertex, Cube, Ride, Joint, Face, Ink and Stencil; HX/Advance; Housing/Basic, Ratio and Rate; XTR/Empirical; and, for the headline of ObstructionToMixingPartIII, Geo/Relative and Production; with lean/OAI/NumberTheory/RankCircuits/HX/Factor (2.30).
