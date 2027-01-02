# Roadmap: restriction to synchronized intervals

**Summary.** The results this roadmap ultimately serves are arithmetic, and the source collection's formal assemblies reach them from named inputs: for elliptic curves over ℚ, every zero of the completed L-function lies on the central line Re s = 1 (ZerosOfEllipticLFunctions) and the rank equals the order of vanishing of the L-function at s = 1 (RankAndOrderOfVanishing); and abelian varieties over number fields have finite Tate–Shafarevich groups (TateShafarevichFiniteness). The first two apply the arrangement theorem of this family and its closing statement, which compose the family's stages and which RestrictionToSynchronizedIntervalsPartII and RestrictionToSynchronizedIntervalsPartVIII plan; the third assembles a variant from the family's lemmas. This first of the family's eight parts states the vocabulary those parts are written in and one hypothesis of the arrangement theorem, the rendering contract.

It works in the hyperreal universe of the HyperfiniteLengthCategories family, at scales g ≤ G with values in the residue field R_g of a scale. Its first subject is minimisation. In a *pair-law cone* over a linearly ordered field K with square roots (HyperfiniteLengthCategoriesPartVI; the points of an object of an arena form one), a *tariff* is a relation between points and nonnegative prices that is invariant under shifts, convex along segments and submodular, and a point is *best* for a tariff, finitely many inputs X_i and weights w_i ≥ 0 with Σ w_i = 1 when its price plus half the weighted sum of its squared distances to the inputs is least. Headlines:

- *Best points in a pair-law cone.* A best point Y is unique; its trace is the weighted mean of the traces of the inputs; best points Y, Y′ for two families of inputs satisfy d(Y, Y′) ≤ Σ_i w_i d(X_i, X′_i); and X_i ≤ X′_i for every i gives Y ≤ Y′.
- *The proximal point.* If an arena at g has box stock and L is a loss on one of its objects (a legal, convex, shift-invariant, submodular function ≥ 0 vanishing at 0, with penalties as values on rich families), then for three weights and three inputs a best point prox_L(w, X) exists, and prox_L(w, ·) is monotone, contracts distances, and gives the weighted mean of the input traces as its trace.
- *Box stock of views.* If a length category C at G has full stock and g < G is a scale, the views of C at g have box stock; this holds for the cold category of every station.

It then defines stations, portals between length categories at two scales, renders of plates by plates over a smaller scale, asks and outcomes, the rendering contract (every ask at a pocket scale has an outcome whose factory, when it has the price page, is anchored) and albums.

HyperfiniteLengthCategories and its Parts II–VI give the universe, scales, length categories, grains and flags, rich families and arenas; ExtractionOfGaussianFlags gives books and the cells and meshes of a grain; RestrictionSpacesOfStations and its Parts II and III give plates, pages, factories and good cuts; GlobalAndLocalRegisters gives compiler pairings. CATZeroSpaces and GraphConnectivityAndFlows receive one general section each: penalised barycentres with values in an ordered field, and monotone minimisers of a parametrised submodular function.

## How to read the build

Below, Layer 0 states the minimisation geometry over an ordered field: segments and embeddings of pair-law cones, cone losses, tariffs and best points, stable updates, and the comparison of best points of a loss with penalised barycentres and monotone minimisers. Layer 1 proves legality statements over internal types too large for probes (clubs, guards, guarded spaces) and the isomorphisms of arena objects. Layer 2 reads Layer 0 in an arena: three-point weights, losses with their law, tariffs and stable updates, box stock and the proximal point. Layer 3 works with flags on a grain in length categories with full stock: repairs, cut bounds from a mass floor, minted tuples and flags, and box stock of views. Layer 4 rolls hyperfinite products and defines stations. Layer 5 builds the rendering vocabulary: tunes and portals, their products, sub- and quotient portals, renders, asks and outcomes. Layer 6 states the rendering contract and defines albums.

## Conventions

- **Numbering.** The other parts of the family and the planned roadmaps that use stations and portals cite this roadmap by its short references §1–§18 with clause letters. Section N of that numbering is section k.N here, k being its layer, and every clause letter is kept: §5(b) is §2.5(b), §16(d) is §5.16(d). Layer 0 states the general forms that the arena sections follow from.

  | Cited as | Here | Subject |
  | --- | --- | --- |
  | §§1–2 | 1.1–1.2 | clubs, guards and guarded spaces; embeddings and isomorphisms of arena objects |
  | §§3–6 | 2.3–2.6 | three-point weights; losses; tariffs, best points and stable updates; box stock and the proximal point |
  | §§7–10 | 3.7–3.10 | full stock and repairs; cut bounds from a mass floor; minted tuples and flags on a grain; box stock of views |
  | §§11–12 | 4.11–4.12 | rolls and free bars on products; pocket scales, solvent chassis, anchorages and stations |
  | §§13–16 | 5.13–5.16 | tunes and portals; products, sub- and quotient portals; scopes, kit parts and renders; asks and outcomes |
  | §§17–18 | 6.17–6.18 | the rendering contract; albums |
  | — | 0.19–0.23 | best points in pair-law cones over an ordered field: the general forms of §§2(a)–(b), 4(b)–(c), 5 and the two-point clause of §6(c) |

- **The suppliers' ids.** HyperfiniteLengthCategories and its Parts II–VI are cited at the ids of their layers: the section the family cites as §N of a part is the section with minor id N there, so that §13 of the first part is HyperfiniteLengthCategories §4.13 and §6(d) of the sixth part is HyperfiniteLengthCategoriesPartVI §2.6(d). The same holds for the parts of RestrictionSpacesOfStations (§7 of the first part is RestrictionSpacesOfStations §1.7, §19(b) of the second is RestrictionSpacesOfStationsPartII §5.19(b), §11 of the third is RestrictionSpacesOfStationsPartIII §2.11), for ExtractionOfGaussianFlags (§10 is §3.10) and for GlobalAndLocalRegisters (§12 is §4.12).
- **Needs lines and Dependencies.** The *Needs:* lines cite the sections of this roadmap, of ExtractionOfGaussianFlags, RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartII, RestrictionSpacesOfStationsPartIII, GlobalAndLocalRegisters, CATZeroSpaces and GraphConnectivityAndFlows, and the library declarations, directly. The sections of HyperfiniteLengthCategories and its Parts II–VI that a section needs are listed, signed, section by section in the `### Dependencies` of its layer, and its *Needs:* line names those roadmaps in a closing clause that points there.
- **The universe and scales.** Internal types, the quotation ★ and transfer, ℕˢ, ℤˢ, ℝˢ, internal maps A →ᵢ B, internal predicates p with their subtypes ISub(p), testable types, probes and the probes' level (level 3), and spaces, laws, plots and legality are those of HyperfiniteLengthCategories §§2.4, 2.5, 3.6–3.8 and 4.9–4.12. The relations ≼_g, ≺_g, ≤ₐ_g, =ₐ_g, scales G with value v(G), G-moderate and G-tiny elements, the horizon H, the residue field R_G with val : R_G → ℝˢ, res : ℝˢ → R_G and √, and the named sequences Q_i, Slack_i and SlackS_i are those of HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6 and 5.14. Rewards, penalties and two-way families, kernels and petit families, rich spaces and rich families, token mints and minted, stocked and penalty-like families, wealth and full stock, and low scales and thin elements are those of HyperfiniteLengthCategoriesPartV §§1.1(c), 2.5, 3.11–3.14, relative to the master oracle.
- **Notation.** K is a linearly ordered field with a square-root map, P and Q are pair-law cones over K (HyperfiniteLengthCategoriesPartVI §0.17), and their derived operations 0, c(a), tr, box, shift, clip, seg, d, norm, owe, tail and d₁ are those defined there; m is the weight. For a finite type ι, *weights on ι* are w : ι → K with w_i ≥ 0 and Σ_i w_i = 1, and E_w(f) = Σ_i w_i·f(i). An arena at g, its objects V and the points Pt(V) are those of HyperfiniteLengthCategoriesPartVI §1.1; each Pt(V) is a pair-law cone over R_g, so Layer 0 applies to it. Length categories, objects, subobjects Sub V, dim and D(U, V) = dim U − dim(U ⊓ V) are those of HyperfiniteLengthCategoriesPartIII §§2.4 and 3.9; grains, flags, cuts X_t, "on s", "within", span, pulses, cross, lift, over, leak_f and fitting are those of HyperfiniteLengthCategoriesPartIV §§1.1, 1.2, 1.4(a), 2.5–2.7 and 4.12.
- **Renamings.** The family's short references name the points of the three-point type a, b, c; here Pin = {1, 2, 3}, so that the scalars a ∈ R_g keep their letter: the weight unary puts mass 1 on the point 1, and two(t) puts 1 − t on 1 and t on 2. The mass floor of 3.8 is δ, not d, which is the distance of an arena. Tunes (5.13) are written σ, and portals α, β, γ, so that t stays a time and a, b stay scalars or kit parts. The lane wire of plates z (RestrictionSpacesOfStationsPartII §1.4(a)) is written lw(z), as the letter w is used for weights; RestrictionSpacesOfStationsPartII writes it W and RestrictionSpacesOfStationsPartIII w. The restriction operation of cold slots, which the collection's library and the family's short references write res(s, s′), is resX(s, s′), its name in RestrictionSpacesOfStationsPartII §2.7.
- **Words with two meanings.** Each meaning below has its own name. A *club* (1.1) is a predicate on families, not the plates club(p) of InterpolationAtRetainedPlacesPartIV §5.23(b). A *portal* (5.13) joins length categories at two scales. An *album* (6.18) is a book with good cuts, not the album of a label of InterpolationAtRetainedPlacesPartIII §4.17, and a *pocket scale* (4.12) is a scale with 1 ≺_v(G) log H. A *tune* (5.13) is a datum of two scales. A *render* (5.15) relates two plates; it is neither the map render(Φ, X, Y, K, L, P, Q, r) of RestrictionSpacesOfStationsPartVI §2.11(b) nor the query render(code) of GlobalAndLocalRegisters §1.2. A *station* (4.12) is a factory with an anchorage and a grid action, not the station parameters of RestrictionSpacesOfStations §1.7. Span_σ (5.13) is a relation of dimensions, not the span of flags of HyperfiniteLengthCategoriesPartIV §1.4(a) used in 3.7. A *tariff* (0.21(b), 2.5(a)) is a relation between points and prices, not the scalar function tariff(x) = fineRate·(5x − x²) of ExtractionOfGaussianFlagsPartII §5.19, and its relation rate is not the rate(z) of plates (RestrictionSpacesOfStationsPartII §1.4(a)). The printed operation cut(p, x, y) (5.15) is not a cut X_t of a flag nor a good cut.
- **Truncated scalars and junk values.** The action of K on a pair-law cone is truncated at 0 (HyperfiniteLengthCategoriesPartVI §0.17): a•X is represented by max(a, 0)·f, so a•L in 2.4(c) is max(a, 0)·L. Division in R_g is total with x/0 = 0. seg(X, Y, t) clamps t to [0, 1].
- **Statuses and the collection's proofs.** Every section carries a status. *T1*: the route written is complete from Mathlib, Tau Ceti, the cited sections and earlier sections, every inequality written out. *T2*: the statement is exact and the route names the collection's steps in order. *Definitions*: the section only defines; facts proved beside them carry their own status. A statement of Layers 1–6 that has a declaration with a closed term in the collection's Lean development (OAI26lib, folder lean/OAI/NumberTheory at commit 25d68c0, files named per section) is proved there, at the collection's universe levels (index types of the probes' level 3 or of the lowest level 0, as each section says); nothing is built here. Layer 0 is written here, with T1 routes, and so are the two sections this roadmap adds to CATZeroSpaces and GraphConnectivityAndFlows (Scope and ownership), with T1 routes in those sections. 6.17 is a statement: a hypothesis of the family's headlines, proved outside this roadmap, as that section says.
- **Sources.** OAI26BSD (M1) is the manuscript, cited by printed numbers and pages, and OAI26lib its formal library, cited by file (RC = RankCircuits, ER = EllipticRank, under lean/OAI/NumberTheory) and declaration names in plain type; both are machine-written and unrefereed, and every comparison with M1 is a comparison, never an input of a route.
- **Formal statements.** The companion Lean file states the headlines of Layer 0 against the pinned Mathlib. It restates the joint law and the pair-law cone of HyperfiniteLengthCategoriesPartVI §0.17 as the structures `JointLaw` and `PairLawCone`, the square-root map of K given as data with its two laws (which determine it), together with the derived operations `PairLawCone.zero`, `PairLawCone.tr`, `PairLawCone.shift`, `seg`, `PairLawCone.dist` and `PairLawCone.owe`; HyperfiniteLengthCategoriesPartVI owns these, and they are written in this roadmap's namespace because neither pinned library has them and no roadmap's file is imported. It defines weights (`IsWeights`), the fidelity (`PairLawCone.fid`), tariffs (`PairLawCone.IsTariff`), best points (`PairLawCone.IsBest`) and stable updates (`PairLawCone.IsStableUpdate`), and states the clauses (gap), (unique), (trace), (contraction) and (order) of 0.21(c) and the stability, shift and owe laws of 0.22(a). The statements of Layers 1–6 are about legality, arenas, length categories, flags, plates and stations, whose carriers HyperfiniteLengthCategories and its Parts II–VI, ExtractionOfGaussianFlags and the parts of RestrictionSpacesOfStations plan and neither pinned library has; the module docstring names the three headlines among them, the proximal point (2.6(c)), box stock of views (3.10(c)) and the rendering contract (6.17), as not statable at the pins.

## Layer 0: Best points in pair-law cones over an ordered field

Every statement here uses only the laws of a linearly ordered field with square roots and the geometry of a pair-law cone: the joint calculus, the identities and the metric geometry of HyperfiniteLengthCategoriesPartVI §§0.17–0.20. Layers 1 and 2 read them in the points of an object of an arena at g, with K = R_g and three weights.

### 0.19 Segments, the Pythagorean identities and embeddings of pair-law cones

Let P be a pair-law cone over K, X, Y, Z ∈ P and 0 ≤ t ≤ 1.

- (a) If d(X, Z) ≤ t·d(X, Y) and d(Y, Z) ≤ (1 − t)·d(X, Y), then Z = seg(X, Y, t). d(X, X ⊔ Y)² + d(Y, X ⊔ Y)² = d(X, Y)² = d(X ⊓ Y, X)² + d(X ⊓ Y, Y)². If X ≤ Y ≤ Z, then d(X, Y)² + d(Y, Z)² ≤ d(X, Z)².
- (b) Let Q be a second pair-law cone over K. A map f : P → Q is an *embedding* if d(fX, fY) = d(X, Y) for all X, Y, f is monotone and f(c(a)) = c(a) for every a ∈ K. Then f(0) = 0 and m(Q) = m(P); f preserves norm, π, tr, owe, tail, d₁ and boxes; fX ≤ fY holds if and only if X ≤ Y; f is injective; f commutes with +, the action a•, shift, seg, ⊔, ⊓ and clip; a composite of embeddings is an embedding; and if f is an embedding and r : Q → P has f∘r = id, r is an embedding.

Route (T1).
- (a) Write D = d(X, Y) and S = seg(X, Y, t). The CAT(0) inequality (HyperfiniteLengthCategoriesPartVI §0.19(d)) at Z gives d(S, Z)² ≤ (1 − t)d(X, Z)² + t·d(Y, Z)² − t(1 − t)D² ≤ (1 − t)t²D² + t(1 − t)²D² − t(1 − t)D² = t(1 − t)D²(t + (1 − t) − 1) = 0, so d(S, Z) = 0 and Z = S (HyperfiniteLengthCategoriesPartVI §0.18(a)). The identities are pointwise in the joint law of X and Y (HyperfiniteLengthCategoriesPartVI §0.17(b)): (x − max(x, y))² + (y − max(x, y))² = (x − y)², and the same with min. For X ≤ Y ≤ Z, sorting (HyperfiniteLengthCategoriesPartVI §0.19(e)) at (X, Y, Z, Y) gives d(X, Y)² + d(Y, Z)² ≤ d(X, Z)² + d(Y, Y)², as X ⊓ Y = X, Z ⊓ Y = Y, X ⊔ Y = Y and Z ⊔ Y = Z.
- (b) f(0) = f(c(0)) = c(0). norm X = d(X, 0) is preserved; π(X, Y) = (norm(X)² + norm(Y)² − d(X, Y)²)/2 (HyperfiniteLengthCategoriesPartVI §0.18(a)) is preserved; tr X = π(X, c(1)) and m = π(c(1), c(1)) are preserved. *Action.* For a ≥ 0, d(f(a•X), a•fX)² = norm(f(a•X))² + a²norm(fX)² − 2a·π(f(a•X), fX) = a²norm(X)² + a²norm(X)² − 2a·π(a•X, X) = 0 (HyperfiniteLengthCategoriesPartVI §0.18(c)); for a < 0 both sides are 0. *Sums.* norm(fX + fY)² = norm(X)² + norm(Y)² + 2π(X, Y) = norm(f(X + Y))² (HyperfiniteLengthCategoriesPartVI §0.19(a)), and π(f(X + Y), fX + fY) ≥ π(f(X + Y), fX) + π(f(X + Y), fY) = π(X + Y, X) + π(X + Y, Y) = norm(X)² + norm(Y)² + 2π(X, Y) by superadditivity and the joint calculus; so d(f(X + Y), fX + fY)² ≤ 0. shift(X, a) = X + c(a) and seg(X, Y, t) = (1 − τ)•X + τ•Y follow. *Joins.* b = fX ⊔ fY ≤ f(X ⊔ Y) by monotonicity; (a) at fX ≤ b ≤ f(X ⊔ Y) and at fY ≤ b ≤ f(X ⊔ Y), added, with d(fX, b)² + d(fY, b)² = d(X, Y)² = d(X, X ⊔ Y)² + d(Y, X ⊔ Y)² (the identity of (a), twice), gives 2d(b, f(X ⊔ Y))² ≤ 0. Meets dually; clip from ⊔, ⊓ and constants. *Order.* owe(X, Y, 0) = tr(X ⊔ Y) − tr Y is preserved, and it vanishes exactly when X ≤ Y (HyperfiniteLengthCategoriesPartVI §0.18(d)). owe, tail, d₁ and boxes from these. Injectivity: d(X, Y) = 0 gives X = Y. Composites are immediate. For f∘r = id: d(rX, rY) = d(f rX, f rY) = d(X, Y); X ≤ Y gives f(rX) ≤ f(rY), hence rX ≤ rY; f(r c(a)) = c(a) = f(c(a)) and f is injective.

Comparison: (b) is the cone form of the fact that an isometry fixing 0 preserves norms and pairings and hence the linear operations. Mathlib's Mazur–Ulam theorem `IsometryEquiv.toRealLinearIsometryEquivOfMapZero` (Mathlib/Analysis/Normed/Affine/MazurUlam.lean) is the counterpart for surjective isometries of real normed spaces; it does not apply, since P is a cone with a K-valued pairing, f need not be onto, and monotonicity and the constants are hypotheses.

*Needs:* the sections of HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

Locators: OAI26lib RC/Flags/Iso.lean (eq_seg, d_sq_join, d_sq_meet, d_sq_chain, Embeds and its lemmas), read over K.

*Status:* T1.

**Checks.**

- *Both distance bounds are needed in (a).* In the one-point weighted model of HyperfiniteLengthCategoriesPartVI §0.17 (P = K, weight 1), X = 0, Y = 2 and t = 1/2 give seg(X, Y, 1/2) = 1. Z = −1 has d(X, Z) = 1 ≤ 1 but d(Y, Z) = 3 > 1, and Z ≠ 1.
- *The Pythagorean identity, computed.* In the weighted model on {1, 2} with weights (1, 2), X = (1, 0) and Y = (0, 3) have X ⊔ Y = (1, 3) and X ⊓ Y = (0, 0): d(X, X ⊔ Y)² + d(Y, X ⊔ Y)² = 18 + 1 = 19 = d(X, Y)², and d(X ⊓ Y, X)² + d(X ⊓ Y, Y)² = 1 + 18 = 19.
- *The chain needs the order.* In the one-point model, 0 ≤ 1 ≤ 2 gives 1 + 1 ≤ 4; for the unordered triple (0, 2, 1), d(0, 2)² + d(2, 1)² = 5 > 1 = d(0, 1)².
- *Monotonicity is needed in (b).* In the weighted model on {1, 2, 3} with weights 1, the reflection R(x) = x − (⟨x, n⟩/3)·n with n = (1, 1, −2) and ⟨·, ·⟩ the dot product preserves distances and fixes every constant (⟨c(a), n⟩ = 0), but R(0, 0, 1) = (2/3, 2/3, −1/3) is not ≥ 0 = R(0), and R((0, 0, 1) ⊔ 0) = (2/3, 2/3, −1/3) ≠ (2/3, 2/3, 0) = R(0, 0, 1) ⊔ R(0). An isometry fixing constants need not be a lattice map.
- *Fixing the constants is needed.* f(X) = shift(X, 1) is isometric and monotone, and f(0) = c(1): norm is not preserved (norm(f(0))² = m).
- *Embeddings need not be onto.* x ↦ (x, x) from the one-point model into the model on {1, 2} with weights (1/2, 1/2) is an embedding: distances (x − y)² on both sides, weights m = 1 on both sides; it is not onto.

### 0.20 Cone losses

Let P be a pair-law cone over K. A map f : P → K is *convex* if f(seg(X, Y, t)) ≤ (1 − t)f(X) + t·f(Y) for 0 ≤ t ≤ 1. A *cone loss* on P is a convex f with f(shift(X, a)) = f(X) for all X and a, submodular on the lattice P (Tau Ceti `TauCeti.IsSubmodular`: f(X ⊓ Y) + f(X ⊔ Y) ≤ f(X) + f(Y)), f ≥ 0 and f(0) = 0.

- (a) Let f : P → K be invariant under shifts, submodular, ≥ 0 and zero at 0 (convexity is not used). Then f(c(a)) = 0, f(clip(X, a)) ≤ f(X), and f(X ⊓ shift(Y, a)) + f(shift(X, −a) ⊔ Y) ≤ f(X) + f(Y), for all X, Y and a.
- (b) The zero map is a cone loss; L + M and a•L = max(a, 0)·L are cone losses for cone losses L, M and a ∈ K; cone losses form a commutative monoid under +, and (Σ_(i∈s) L_i)(X) = Σ_(i∈s) L_i(X) for a finite set s. For an embedding i : Q → P (0.19(b)) and a cone loss L on P, L∘i is a cone loss on Q. For an embedding i : P → P and a ∈ K, X ↦ owe(i(X), X, min(a, 0)) is a cone loss on P.

Route (T1).
- (a) c(a) = shift(0, a) (HyperfiniteLengthCategoriesPartVI §0.18(b)), so f(c(a)) = f(0) = 0. Clip: clip(X, a) = (X ⊔ c(−a)) ⊓ c(a). Submodularity at (X, c(−a)), with f(c(−a)) = 0 and f(X ⊓ c(−a)) ≥ 0, gives f(X ⊔ c(−a)) ≤ f(X); at (X ⊔ c(−a), c(a)), with f(c(a)) = 0 and f ≥ 0 at the join, it gives f(clip(X, a)) ≤ f(X ⊔ c(−a)). Last: shift(shift(X, −a) ⊔ Y, a) = X ⊔ shift(Y, a), pointwise max(x − a, y) + a = max(x, y + a) in the joint law; so f(shift(X, −a) ⊔ Y) = f(X ⊔ shift(Y, a)), and submodularity at (X, shift(Y, a)) with f(shift(Y, a)) = f(Y) concludes.
- (b) Sums and scalings with a ≥ 0 keep each clause; finite sums by induction. L∘i: an embedding commutes with seg, shift, ⊓ and ⊔ and sends 0 to 0 (0.19(b)). owe(i, a): with b = min(a, 0), the shift rules of owe (HyperfiniteLengthCategoriesPartVI §0.18(d)) and i commuting with shift give invariance; the segment rule and the sorting rule of owe (HyperfiniteLengthCategoriesPartVI §0.20(a)), at the pairs (iX, X), with i commuting with seg, ⊓ and ⊔, give convexity and submodularity; owe ≥ 0, and owe(0, 0, b) = max(b, 0)·m = 0 (HyperfiniteLengthCategoriesPartVI §0.18(d)).

*Needs:* 0.19; Tau Ceti `TauCeti.IsSubmodular`; and the sections of HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

Locators: OAI26lib RC/Flags/Loss.lean (Convex, const, clip, sort_shifted, the monoid instances, sum_apply, pull, owe), read over K.

*Status:* T1.

**Checks.**

- *A cone loss on two points.* In the weighted model on {1, 2} with weights (1/2, 1/2), L(x) = |x₁ − x₂| is a cone loss: shift-invariant, convex as the absolute value of a linear form, zero at 0, and submodular because a convex function of x₁ − x₂ is submodular on K² (at x = (1, 0), y = (0, 1): L(x ⊓ y) + L(x ⊔ y) = 0 + 0 ≤ 2). In the one-point model every cone loss is 0, as shift invariance forces L(x) = L(0).
- *Submodularity is needed for the clip clause.* In the same model, f(x) = φ(x₁ − x₂) with φ(u) = 1 for 0 < |u| ≤ 1 and φ(u) = 0 otherwise is shift-invariant, ≥ 0 and zero at 0, and f(clip((3, 0), 1)) = f((1, 0)) = 1 > 0 = f((3, 0)); so f is not submodular, and the clause fails without it.
- *The scaling is truncated.* (−1)•L = 0 for every cone loss L; the untruncated −L is not ≥ 0 unless L = 0.

### 0.21 Fidelity, tariffs and best points

Let P be a pair-law cone over K, ι a finite type, w weights on ι (`IsWeights`) and X, X′ : ι → P. The *fidelity* is fid(w, X, Y) = E_w(i ↦ d(Y, X_i)²)/2 (`PairLawCone.fid`).

- (a) fid ≥ 0; fid(w, X, seg(Y, Z, t)) ≤ (1 − t)fid(w, X, Y) + t·fid(w, X, Z) − t(1 − t)d(Y, Z)²/2 for 0 ≤ t ≤ 1; fid(w, (i ↦ Z), Y) = d(Y, Z)²/2; for the weights δ_j concentrated at j ∈ ι, fid(δ_j, X, Y) = d(Y, X_j)²/2.
- (b) A *tariff* on P is a relation rate(X, c) between points X ∈ P and prices c ∈ K such that: rate(X, c) gives c ≥ 0; rate(0, 0); rate(X, c) gives rate(shift(X, a), c) for every a; rate(X, c), rate(Y, e) and 0 ≤ t ≤ 1 give rate(seg(X, Y, t), z) for some z ≤ (1 − t)c + t·e; and rate(X, c), rate(Y, e) give rate(X ⊓ Y, z) and rate(X ⊔ Y, z′) for some z, z′ with z + z′ ≤ c + e. A cone loss L gives the tariff "L(X) = c"; the *zero tariff* is "c = 0", the tariff of the zero loss. In Lean a tariff is `PairLawCone.IsTariff`.
- (c) (Y, c) is *best* for (rate, w, X) if rate(Y, c) and c + fid(w, X, Y) ≤ e + fid(w, X, Z) whenever rate(Z, e) (`PairLawCone.IsBest`). Let (Y, c) be best for (rate, w, X). Then:
  - (gap) c + fid(w, X, Y) + d(Y, Z)²/2 ≤ e + fid(w, X, Z) whenever rate(Z, e) (`PairLawCone.IsBest.gap`);
  - (unique) if (Z, e) is best for (rate, w, X), then Z = Y and e = c (`PairLawCone.IsBest.unique`);
  - (trace) tr Y = E_w(i ↦ tr X_i) (`PairLawCone.IsBest.tr_eq`);
  - (contraction) if (Z, e) is best for (rate, w, X′), then d(Y, Z) ≤ E_w(i ↦ d(X_i, X′_i)) (`PairLawCone.IsBest.dist_le`);
  - (order) if moreover X_i ≤ X′_i for every i, then Y ≤ Z (`PairLawCone.IsBest.le_of_forall_le`);
  - (shift) (shift(Y, a), c) is best for (rate, w, (shift(X_i, a))_i) for every a ∈ K;
  - and (0, 0) is best for (rate, w, (i ↦ 0)).

Route (T1). Write F = fid(w, X, ·), F′ = fid(w, X′, ·) and D = d(Y, Z).
- (a) The CAT(0) inequality (HyperfiniteLengthCategoriesPartVI §0.19(d)) at each X_i, averaged with the weights w_i, whose sum is 1, and halved. The two special cases use Σ_i w_i = 1.
- *A lemma.* In an ordered field, if a ≤ b + k·t for every t with 0 < t < 1, then a ≤ b: otherwise t = (a − b)/(a − b + |k| + 1) lies in (0, 1) and a − b ≤ |k|·t < a − b. For k ≥ 0 it is also Mathlib `le_of_forall_pos_le_add` (the additive form of `le_of_forall_one_lt_le_mul`, Mathlib/Algebra/Order/Monoid/Unbundled/ExistsOfLE.lean), with t = min(ε/(k + 1), 1/2).
- (gap) For 0 < t < 1, a price z ≤ (1 − t)c + t·e of seg(Y, Z, t), bestness there and (a) give c + F(Y) ≤ (1 − t)c + t·e + (1 − t)F(Y) + t·F(Z) − t(1 − t)D²/2; divide by t > 0 to get c + F(Y) + D²/2 ≤ e + F(Z) + t·D²/2, and apply the lemma with k = D²/2.
- (unique) (gap) at Z and bestness of Z at Y give D²/2 ≤ 0, so Z = Y (HyperfiniteLengthCategoriesPartVI §0.18(a)); then c ≤ e ≤ c.
- (trace) By HyperfiniteLengthCategoriesPartVI §0.19(a), d(shift(Y, a), X_i)² = d(Y, X_i)² + 2a(tr Y − tr X_i) + a²m and d(Y, shift(Y, a))² = a²m. (gap) at shift(Y, a), whose price is c, gives a²m/2 ≤ a(tr Y − E_w tr X) + a²m/2; at a = 1 and a = −1 this gives equality.
- (contraction) The four-point estimate (HyperfiniteLengthCategoriesPartVI §0.19(b)) d(Y, X′_i)² + d(Z, X_i)² ≤ d(Y, X_i)² + d(Z, X′_i)² + 2D·d(X_i, X′_i), averaged and halved: F′(Y) + F(Z) ≤ F(Y) + F′(Z) + D·E_w d(X_i, X′_i). (gap) for Y at Z and for Z (inputs X′) at Y, added: D² + F(Y) + F′(Z) ≤ F(Z) + F′(Y). So D² ≤ D·E_w d(X_i, X′_i); divide by D when D > 0.
- (order) Prices z of Y ⊓ Z and z′ of Y ⊔ Z with z + z′ ≤ c + e. Sorting (HyperfiniteLengthCategoriesPartVI §0.19(e)) at (Y, Z, X_i, X′_i), with X_i ⊓ X′_i = X_i and X_i ⊔ X′_i = X′_i, averaged: F(Y ⊓ Z) + F′(Y ⊔ Z) ≤ F(Y) + F′(Z). (gap) for Y at Y ⊓ Z and bestness of Z at Y ⊔ Z, added: c + e + F(Y) + F′(Z) + d(Y, Y ⊓ Z)²/2 ≤ z + z′ + F(Y ⊓ Z) + F′(Y ⊔ Z) ≤ c + e + F(Y) + F′(Z). So d(Y, Y ⊓ Z) = 0, Y = Y ⊓ Z and Y ≤ Z.
- (shift) d(shift(Y, a), shift(X_i, a)) = d(Y, X_i) (HyperfiniteLengthCategoriesPartVI §0.19(a)), and rate is invariant under shift(·, a) and shift(·, −a).
- (0, 0): rate(0, 0) and fid(w, 0, 0) = 0 ≤ e + fid(w, 0, Z) as e ≥ 0.

*Needs:* 0.20; Mathlib `le_of_forall_pos_le_add`; and the sections of HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

Locators: OAI26lib RC/Flags/Tariff.lean (fid, fid_nonneg, fid_seg, fid_diag, fid_unary, le_by_small, Tariff, Loss.tariff, Best, gap, unique, tr, d, mono, shift, best_zero), read over K and for finite weights; the library takes the three weights of 2.3.

*Status:* T1.

**Checks.**

- *The barycentre in one dimension.* In the one-point model (P = K, weight 1), the best point of the zero tariff for the weights (1/2, 1/4, 1/4) and inputs (0, 4, 8) is the weighted mean 3: fid(Y) = (Y²/2 + (Y − 4)²/4 + (Y − 8)²/4)/2 is least at Y = 3. Its trace is 3 = E_w(0, 4, 8) (trace). For the inputs (0, 4, 12) it is 4, and d(3, 4) = 1 = (1/4)·4 = E_w d(X_i, X′_i) (contraction, with equality).
- *The weights must sum to 1.* With the unnormalised weights (1, 1) on the inputs (0, 2) in the one-point model, the minimiser of Σ_i w_i d(Y, X_i)²/2 is still 1, but Σ_i w_i tr X_i = 2 ≠ 1 = tr Y: (trace) uses Σ_i w_i = 1.
- *Soft thresholding.* In the weighted model on {1, 2} with weights (1/2, 1/2), let L(x) = |x₁ − x₂|/4, w = δ_1 and X_1 = (1, −1). The best point is Y = (1/2, −1/2), of price 1/4: with s = (y₁ + y₂)/2 and u = (y₁ − y₂)/2, L(Y) + fid = |u|/2 + (s² + (u − 1)²)/2, least at s = 0, u = 1/2, value 3/8, against 1/2 at Y = X_1 and at Y = 0. (gap) at Z = 0 reads 3/8 + 1/8 ≤ 0 + 1/2, an equality; tr Y = 0 = tr X_1.
- *Order, computed.* In the same model with the same L and w, the inputs X_1 = (1, −1) ≤ X′_1 = (1, 0) have best points Y = (1/2, −1/2) and Y′ = (1/2, 1/2): for X′_1 the objective is |u|/2 + (s² − s + u² − u + 1/2)/2, least at s = 1/2 and u = 0. Y ≤ Y′, as (order) says, and d(Y, Y′)² = 1/2 ≤ 1/2 = d(X_1, X′_1)².
- *The zero tariff gives the barycentre, not the median.* In the one-point model with weights (1/3, 1/3, 1/3) and inputs (0, 0, 3), the best point of the zero tariff is 1, the mean; the median 0 has fid = 3/2 > 1 = fid(1), so a reading of fid with distances instead of squared distances is excluded by (a).

### 0.22 Stable updates and the two-point barycentre

Let P be a pair-law cone over K, ι a finite type and w weights on ι. A map U : (ι → P) → P is a *stable update* for w if U(i ↦ 0) = 0, tr U(X) = E_w(i ↦ tr X_i), U is monotone (X_i ≤ X′_i for every i gives U(X) ≤ U(X′)) and d(U(X), U(X′)) ≤ E_w(i ↦ d(X_i, X′_i)) (`PairLawCone.IsStableUpdate`). The four clauses make sense for any w : ι → K, and the shift and owe laws of (a) hold for a stable update for any such w: their routes use neither w_i ≥ 0 nor Σ_i w_i = 1.

- (a) If every X has a best (U(X), c(X)) for a tariff (0.21(c)), U is a stable update (`PairLawCone.isStableUpdate_of_isBest`). A stable update has, for a : ι → K and X, Y : ι → P: U(i ↦ shift(X_i, a_i)) = shift(U(X), E_w a) (`PairLawCone.IsStableUpdate.shift_eq`); U(i ↦ c(a_i)) = c(E_w a), so U(i ↦ c(b)) = c(b) for b ∈ K; if every X_i has box a_i, U(X) has box E_w a; owe(U(X), U(Y), E_w a) ≤ E_w(i ↦ owe(X_i, Y_i, a_i)) (`PairLawCone.IsStableUpdate.owe_le`), and the same for tail; d₁(U(X), U(Y)) ≤ E_w(i ↦ d₁(X_i, Y_i)); norm U(X) ≤ E_w(i ↦ norm X_i).
- (b) *Two points.* Let ι = {1, 2}, 0 ≤ τ ≤ 1 and w = (1 − τ, τ). For every X : ι → P, (seg(X_1, X_2, τ), 0) is best for (the zero tariff, w, X), and fid(w, X, seg(X_1, X_2, τ)) = τ(1 − τ)d(X_1, X_2)²/2.

Route (T1).
- (a) Stability from 0.21(c): (unique) with the best (0, 0) for the zero family, (trace), (order) and (contraction). *Shifts with a_i ≥ 0.* With X″_i = shift(X_i, a_i), d(X_i, X″_i) = a_i·√m (HyperfiniteLengthCategoriesPartVI §0.19(a)), so d(U X, U X″) ≤ (E_w a)·√m, and tr U X″ = E_w(tr X_i + a_i m) = tr U X + (E_w a)m (HyperfiniteLengthCategoriesPartVI §0.18(c)). Then d(shift(U X, E_w a), U X″)² = d(U X, U X″)² + 2(E_w a)(tr U X − tr U X″) + (E_w a)²m = d(U X, U X″)² − (E_w a)²m ≤ 0. *General a.* Apply this to X with the shifts a_i + |a_i| ≥ 0 and to (shift(X_i, a_i))_i with the shifts |a_i|; both give U(i ↦ shift(X_i, a_i + |a_i|)), and shift(·, E_w|a|) is injective. *Constants:* X = 0. *Boxes:* c(−E_w a) = U(i ↦ c(−a_i)) ≤ U X ≤ U(i ↦ c(a_i)) by monotonicity. *owe and tail:* Z₀ = U(i ↦ shift(X_i, a_i) ⊔ Y_i) lies above U(i ↦ shift(X_i, a_i)) = shift(U X, E_w a) and above U Y; so owe(U X, U Y, E_w a) ≤ tr Z₀ − tr U Y = E_w(owe(X_i, Y_i, a_i)) and tail(U X, U Y, E_w a) ≤ d(Z₀, U Y) ≤ E_w(tail(X_i, Y_i, a_i)) (HyperfiniteLengthCategoriesPartVI §0.20(a)). d₁ = owe(·, ·, 0) + owe(·, ·, 0) reversed; norm U X = d(U X, U 0). Of these laws only U(i ↦ c(b)) = c(b) uses Σ_i w_i = 1, E_w of the constant b being b·Σ_i w_i; the others use only the four clauses of a stable update, the linearity of E_w and the calculus of the cone, while the passage from best points to a stable update uses the normalisation through (trace).
- (b) Write S = seg(X_1, X_2, τ) and D = d(X_1, X_2). d(S, X_1) = τD and d(S, X_2) = (1 − τ)D (HyperfiniteLengthCategoriesPartVI §0.19(d)), so 2fid(w, X, S) = (1 − τ)τ²D² + τ(1 − τ)²D² = τ(1 − τ)D². The CAT(0) inequality at any Y gives d(S, Y)² ≤ 2fid(w, X, Y) − τ(1 − τ)D², so fid(w, X, S) + d(S, Y)²/2 ≤ fid(w, X, Y), and S is best.

*Needs:* 0.21; and the sections of HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

Locators: OAI26lib RC/Flags/Tariff.lean (Stable, of_best, shift_var, shift, const_var, const, box_var, box, owe_var, owe, tail_var, tail, d₁, norm) and RC/Flags/Prox.lean (zero_two), read over K.

*Status:* T1.

**Checks.**

- *The averaging update.* In a weighted model, the best point of the zero tariff is the pointwise weighted mean U(X) = Σ_i w_i X_i (fid is then a sum of one-dimensional quadratics with the weights of the model), and U(i ↦ shift(X_i, a_i)) = Σ_i w_i(X_i + a_i) = shift(U(X), E_w a), as (a) says; the plausible variant shift(U(X), max_i a_i) is excluded for a = (0, 2) and w = (1/2, 1/2): it gives 2, not 1.
- *Two points at the ends.* At τ = 0 the best point is X_1 and fid = 0; at τ = 1/2 in the one-point model with X = (0, 2), it is 1 with fid = (1/2)(1/2)·4/2 = 1/2 = ((1/2)·1 + (1/2)·1)/2.

### 0.23 Best points of a cone loss as penalised barycentres and as monotone minimisers

Let P be a pair-law cone over K, ι a finite type, w weights on ι, L a cone loss on P and X, X′ : ι → P. Put G_X(Y) = L(Y) + fid(w, X, Y).

- (a) (Y, c) is best for (the tariff of L, w, X) if and only if c = L(Y) and Y minimises G_X.
- (b) (P, d, seg, L, w) satisfies the hypotheses of the statement on penalised barycentres with values in an ordered field (CATZeroSpaces §3.5): d is a K-valued pseudometric, the points seg(X, Y, t) satisfy the CAT(0) inequality, L is convex along them, and W = Σ_i w_i = 1. Its first statement (the gap inequality of a minimiser, and distance 0 between two minimisers when W > 0) and its second (W·d(b, b′) ≤ Σ_i w_i d(x_i, x′_i) for minimisers b and b′) are, for the tariff of L, the clauses (gap), (unique) and (contraction) of 0.21(c).
- (c) Order the families ι → P pointwise. f(Y, X) = G_X(Y) satisfies the hypothesis of the statement on monotone minimisers (GraphConnectivityAndFlows §4.5): f(Y ⊓ Z, X) + f(Y ⊔ Z, X′) ≤ f(Y, X) + f(Z, X′) whenever X ≤ X′. So if Y minimises G_X, Z minimises G_X′ and X ≤ X′, then Y ⊓ Z minimises G_X and Y ⊔ Z minimises G_X′; as G_X has only one minimiser (0.21(c), (unique)), Y ≤ Z, which is (order) of 0.21(c) for the tariff of L.

Route (T1).
- (a) Unfold best for the relation "L(Y) = c".
- (b) d is a pseudometric with values in K (HyperfiniteLengthCategoriesPartVI §0.19(c)); the CAT(0) inequality is HyperfiniteLengthCategoriesPartVI §0.19(d); convexity is a clause of a cone loss. With W = 1, the inequality of its first statement is (gap) with e = L(Z), its clause on two minimisers gives (unique) as d vanishes only on equal points (HyperfiniteLengthCategoriesPartVI §0.18(a)), and its second statement is (contraction).
- (c) L is submodular, and sorting at (Y, Z, X_i, X′_i) gives fid(w, X, Y ⊓ Z) + fid(w, X′, Y ⊔ Z) ≤ fid(w, X, Y) + fid(w, X′, Z), as in the route of (order) in 0.21; add. K is an ordered cancellative commutative monoid under +.

*Needs:* 0.20; 0.21; CATZeroSpaces Layer 3 (its section 3.5 on penalised barycentres with values in an ordered field, which this roadmap adds at the end of that layer); GraphConnectivityAndFlows Layer 4 (its section 4.5 on monotone minimisers, which this roadmap adds at the end of that layer); and the sections of HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

Comparison. At K = ℝ, ι = {1} and w = 1, the minimisers of G_X are the points of the Moreau–Yosida resolvent of L at X_1 and time 1 (Tau Ceti `TauCeti.moreauYosidaResolvent`, TauCeti/Analysis/GradientFlow/MoreauYosida/Basic.lean, which takes distances in [0, ∞] and values in the extended reals); (gap) is then the inequality `TauCeti.PenalizedConvex.apply_add_le_of_mem_moreauYosidaResolvent` (TauCeti/Analysis/GradientFlow/MoreauYosida/Convex.lean) at convexity parameter 0, and (unique) is `TauCeti.PenalizedConvex.subsingleton_moreauYosidaResolvent`. They are comparisons, not inputs: here distances and values lie in K. CATZeroSpaces §3.2 (the variance inequality for midpoint strongly convex functions) and §3.4 (the Lipschitz bound of barycentres, L = 0) and FirstOrderOptimization §3.2 (proximal maps in Hilbert spaces) are the real counterparts. The Lean of the collection proves (gap), (contraction) and (order) by the direct routes of 0.21, for a tariff relation.

Locators: OAI26lib RC/Flags/Tariff.lean (Loss.tariff, Best); the library states (a)–(c) for no general K, and proves the clauses of 0.21 by their direct routes.

*Status:* T1.

**Checks.**

- *Soft thresholding as a minimiser.* In the example of the Checks of 0.21, G_X(Y) = |u|/2 + (s² + (u − 1)²)/2 has the unique minimiser Y = (1/2, −1/2), and (Y, 1/4) is best, as (a) says; (1/2, −1/2) ⊓ (1/2, 1/2) = (1/2, −1/2) minimises G_X and the join (1/2, 1/2) minimises G_X′ for X′_1 = (1, 0), as (c) says.

### Examples

The weighted models over a finite set with positive weights (HyperfiniteLengthCategoriesPartVI §0.17, Checks), the one-point model K, and the points of one object of an arena at g (Layer 2). The zero tariff, whose best points are weighted barycentres; the tariff of |x₁ − x₂|/4 on two points, whose best points are soft thresholdings.

### Dependencies

0.19 uses HyperfiniteLengthCategoriesPartVI §§0.17, 0.18 and 0.19. 0.20 uses 0.19, Tau Ceti `TauCeti.IsSubmodular` and HyperfiniteLengthCategoriesPartVI §§0.17, 0.18 and 0.20. 0.21 uses 0.20, Mathlib `le_of_forall_pos_le_add` and HyperfiniteLengthCategoriesPartVI §§0.17, 0.18 and 0.19. 0.22 uses 0.21 and HyperfiniteLengthCategoriesPartVI §§0.18, 0.19 and 0.20. 0.23 uses 0.20, 0.21, CATZeroSpaces §3.5 (penalised barycentres with values in an ordered field, which this roadmap adds), GraphConnectivityAndFlows §4.5 (monotone minimisers, which this roadmap adds) and HyperfiniteLengthCategoriesPartVI §§0.18 and 0.19.

## Layer 1: Legality over large index types; embeddings of arena objects

Index types I, J are internal types of the probes' level, not necessarily testable; p is an internal predicate on I with the internal subtypes ISub(p) and ISub(¬p) (HyperfiniteLengthCategoriesPartV §3.11). A is an arena at g.

### 1.1 Clubs, guards and guarded spaces

- (a) A *club* on a type α is a predicate "member" on families x : I → α, over every internal type I of the probes' level, such that: every family over an empty I is a member; x∘r is a member for every member x and internal r : J → I; and x is a member when its restrictions to ISub(p) and to ISub(¬p) are members, for every internal predicate p. Clubs are the rich spaces (HyperfiniteLengthCategoriesPartV §3.12(a)) whose live families include those over empty types: the live families of such a rich space U form a club on its carrier |U|, and a club on α is such a rich space with carrier α. For a club t on β and f : α → β, map(t, f) is the club of the x with f∘x a member; for a rich law mark : α → |U|, map(club of U, mark) is the club on α of the families whose marks are live. A club s gives a space (HyperfiniteLengthCategories §4.9) with carrier α whose plots over probes are the members. *Kernel criterion:* if x(i) = x(j) holds on a kernel (HyperfiniteLengthCategoriesPartV §3.11(a)) and x∘r is a member for every probe P and internal r : P → I, then x is a member.
- (b) Let X(a), a ∈ α, be types, and s, t clubs on the pairs (a, y) with y ∈ X(a). A family x : I → α *preserves s to t* if, for every internal u : J → I and every family y with y(j) ∈ X(x(u(j))), the family j ↦ (x(u(j)), y(j)) is a t-member whenever it is an s-member. guard(s, t) is the club of the families that preserve s to t. The *penalty club* at G is the club on R_G whose members are the penalties (HyperfiniteLengthCategoriesPartV §2.5(c)).
- (c) Let A be an arena at g. Legal families of objects v_i and of points x_i ∈ Pt(v_i) over any internal type I of the probes' level, testable or not, have a common box b ≥ 0. If x is rich, v is petit. For rich x, y and petit t : I → R_g, the families shift(x_i, t_i), clip(x_i, t_i) and seg(x_i, y_i, t_i) are rich, and π(x_i, y_i), tr x_i, owe(x_i, y_i, t_i), d₁(x_i, y_i), d(x_i, y_i)², norm(x_i)² and tail(x_i, y_i, t_i)² are two-way. The *point club* of A is the club on the pairs (object, point) whose members are the rich families.
- (d) For dom : α → objects of A, a club t on β and maps f(a) : Pt(dom a) → β, the *guarded space* guarded(dom, t, f) is the space of the club guard(point club, t∘f): a family a(i) is a plot if and only if, along every internal u : J → I, every rich family y(j) of points of dom(a(u(j))) gives a t-member j ↦ f(a(u(j)))(y(j)).

Route (T1).
- (a) Patching by splitting along p, the restrictions being pullbacks along the internal inclusions. Kernel: x = (x∘r)∘q with r, q internal, through a probe (HyperfiniteLengthCategoriesPartV §3.11(a)).
- (b) Splitting: split J along p∘u, whose pieces map internally into ISub(p) and ISub(¬p).
- (c) *Box.* Otherwise, for every standard n some i_n has no box res(v(g)^n). Extend n ↦ i_n to an internal sequence on ℕˢ (HyperfiniteLengthCategories §4.13) and restrict it to the testable type of hypernaturals below the horizon (HyperfiniteLengthCategories §4.13(b)), where HyperfiniteLengthCategoriesPartVI §1.2(a) gives a box b ∈ R_g of the restricted family. val b is g-moderate, so b ≤ res(v(g)^n) for some standard n, and n lies below the horizon; so x(i_n) has box res(v(g)^n), a contradiction. The rest: the axiom (R) of arenas (HyperfiniteLengthCategoriesPartVI §1.1), the derived operations (HyperfiniteLengthCategoriesPartVI §1.2), and the rules of HyperfiniteLengthCategoriesPartV §§2.5, 2.7, 2.8 and 3.12.
- (d) Unfold guard (b) for the point club (c).

*Needs:* only sections of the family's suppliers: the sections of HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartV and HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

Locators: OAI26lib RC/Rich/Club.lean (Club, map, space, viaKernel, Preserves, guard, penaltyClub), RC/Rich/Plots.lean (bounded_large, rich_shift, rich_clip, rich_seg, the two-way lemmas, ptClub) and RC/Rich/Gates.lean (gates, the guarded space). These are the collection's own; HyperfiniteLengthCategoriesPartVI §1.2(a) has the common box over testable index types only.

*Status:* T1.

**Checks.**

- *The least club.* "I is empty" is a club: it holds over empty types, a type with an internal map into an empty type is empty, and an I whose two pieces ISub(p), ISub(¬p) are empty is empty. Every club contains it.
- *Splitting is not pullback.* "x is constant" is stable under pullback and holds over empty types, but it is not a club: on I = {1, 2} with p true at 1 only, x = (0, 1) is constant on each piece and not on I.

### 1.2 Embeddings and isomorphisms of arena objects

Let V, W, U be objects of arenas A, B, C at g.

- (a) In Pt(V): if 0 ≤ t ≤ 1, d(X, Z) ≤ t·d(X, Y) and d(Y, Z) ≤ (1 − t)d(X, Y), then Z = seg(X, Y, t); d(X, X ⊔ Y)² + d(Y, X ⊔ Y)² = d(X, Y)² = d(X ⊓ Y, X)² + d(X ⊓ Y, Y)²; X ≤ Y ≤ Z gives d(X, Y)² + d(Y, Z)² ≤ d(X, Z)².
- (b) f : Pt(V) → Pt(W) is an *embedding* if d(fX, fY) = d(X, Y), f is monotone and f(c(a)) = c(a) for all a ∈ R_g. Then f(0) = 0 and m(W) = m(V); f preserves norm, π, tr, owe, tail, d₁, boxes and the order (fX ≤ fY if and only if X ≤ Y), is injective, and commutes with +, a•, shift, seg, ⊔, ⊓ and clip; composites of embeddings are embeddings, and a map r with f∘r = id is an embedding.
- (c) An *isomorphism* V ≅ W consists of maps f : Pt(V) → Pt(W) and f⁻¹ : Pt(W) → Pt(V), inverse to each other, f an embedding, both legal and both sending rich families to rich families. Isomorphisms carry the law of the four-tuple (f, f⁻¹, f read in the guarded space of 1.1(d) for the point clubs, f⁻¹ read likewise): a family over a probe is legal if and only if both function families are plots and, along internal maps, both keep richness; every isomorphism is legal. For petit families of objects v_i and w_i and a petit family of isomorphisms v_i ≅ w_i, those isomorphisms keep richness both ways. Identity, inverse and composite are isomorphisms, legal in their arguments; isomorphisms with equal values are equal; the automorphisms of V form a group acting on Pt(V), all its operations legal.

Route (T1).
- (a), (b) are 0.19(a), (b) for the pair-law cones Pt(V), Pt(W) over R_g (HyperfiniteLengthCategoriesPartVI §1.1).
- (c) The law is a product of the laws of HyperfiniteLengthCategories §4.9 and of the guarded spaces (1.1(d)); legality of every isomorphism from 1.1(a), (d); the petit clause by 1.1(c) through a probe (HyperfiniteLengthCategoriesPartV §3.11(a)); the inverse of an embedding that is onto is an embedding (0.19(b), the clause for f∘r = id); extensionality from equality of the underlying maps; the group by composition.

*Needs:* 0.19; 1.1; and the sections of HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartV and HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

Locators: OAI26lib RC/Flags/Iso.lean (eq_seg, d_sq_join, d_sq_meet, d_sq_chain, Embeds and its lemmas, Iso, Aut, space, refl, symm, trans, the group instance).

*Status:* T1.

**Checks.**

- *An object of weight 0.* If m(V) = 0, Pt(V) has exactly one point (HyperfiniteLengthCategoriesPartVI §2.5(f), used by this Check only), so its automorphism group is trivial, and an embedding of Pt(V) into Pt(W) exists only if m(W) = 0, by (b).

### Examples

The point club of an arena; the penalty club at G; the guarded space of losses (2.4(a)). The automorphisms of an object, for instance the permutations of the atoms of a weighted model with equal weights.

### Dependencies

1.1 uses HyperfiniteLengthCategories §§3.8, 4.9 and 4.13; HyperfiniteLengthCategoriesPartII §§1.2 and 2.6; HyperfiniteLengthCategoriesPartV §§2.5, 2.7, 2.8, 3.11 and 3.12; HyperfiniteLengthCategoriesPartVI §§1.1 and 1.2. 1.2 uses 0.19, 1.1, HyperfiniteLengthCategories §4.9; HyperfiniteLengthCategoriesPartV §§3.11 and 3.12; HyperfiniteLengthCategoriesPartVI §§1.1 and 1.2.

## Layer 2: Losses and proximal points in arenas

Throughout, V is an object of an arena A at g (HyperfiniteLengthCategoriesPartVI §1.1), its points form the pair-law cone Pt(V) over R_g, and Layer 0 is read there with ι = Pin and the weights of 2.3.

### 2.3 Three-point weights

Pin = {1, 2, 3}. The *weights* are the internal points w of the transfer of the standard simplex on Pin (HyperfiniteLengthCategories §2.4): Mathlib's `Convexity.StdSimplex ℝ Pin` is the type of finitely supported weights ≥ 0 of total 1, which on Pin are the triples of reals ≥ 0 with sum 1. A weight has components w.1, w.2, w.3 ∈ ℝˢ. For f : Pin → ℝˢ, avg_w(f) = w.1·f(1) + w.2·f(2) + w.3·f(3); for f : Pin → R_g, E_w(f) = res(w.1)f(1) + res(w.2)f(2) + res(w.3)f(3). For t ∈ ℝˢ with 0 ≤ t ≤ 1, two(t) = (1 − t, t, 0), and unary = two(0).

- (a) The residues res(w.1), res(w.2), res(w.3) are ≥ 0 with sum 1, so they are weights on Pin over R_g in the sense of Layer 0, and E_w is the E of Layer 0 for them. avg and E are legal, additive, homogeneous, exact on constants and monotone, and give a strict inequality when the inputs are strictly ordered at every point of Pin; avg keeps ≤ₐ_k and =ₐ_k termwise, for k ∈ ℝˢ; val E_w(f) =ₐ_v(g) avg_w(val∘f); and res avg_w(f) = E_w(res∘f) when every f(p) is g-moderate.
- (b) E_two(t)(f) = (1 − res t)f(1) + res(t)f(2) and avg_two(t)(f) = (1 − t)f(1) + t·f(2); E_unary(f) = avg_unary(f) = f(1).

Route (T1). Transfer (HyperfiniteLengthCategories §2.5) of the laws of the standard simplex; res is additive and multiplicative on moderate elements and monotone (HyperfiniteLengthCategoriesPartII §2.6); the components lie in [0, 1], hence are moderate; ≤ₐ and =ₐ add and are kept by bounded nonnegative factors (HyperfiniteLengthCategoriesPartII §1.1). Strictness: some component has residue > 0, since the residues sum to 1.

*Needs:* Mathlib `Convexity.StdSimplex`; and the sections of HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII that the Dependencies of this layer list for this section.

Locators: OAI26lib RC/Dynamo/Weights.lean (Pin, Distribution, the library's structure of such triples; Weights, avg, E, res_spec, E_approx, res_avg, two, E_two, unary). The instances of the file that serve a summation tactic (RC/Tally) are not targets.

*Status:* T1.

**Checks.**

- *An infinitesimal component.* For w = (ε, 1 − ε, 0) with ε > 0 g-tiny, res(w.1) = 0, so E_w(f) = f(2) exactly, while avg_w(val∘f) = ε·val f(1) + (1 − ε)val f(2) differs from val f(2) by a g-tiny amount when the values are g-moderate: (a) asserts =ₐ_v(g), not equality.
- *Two points.* E_two(1/2)(f) = (f(1) + f(2))/2, and E_unary(f) = f(1); the variant that puts the weight t on the first point would give E_two(1)(f) = f(1), against f(2).

### 2.4 Losses on arena objects

A map f : Pt(V) → R_g is *convex* if f(seg(X, Y, t)) ≤ (1 − t)f(X) + t·f(Y) for 0 ≤ t ≤ 1. A *loss* on V is a legal convex f with f(shift(X, a)) = f(X), f submodular on the lattice Pt(V) (Tau Ceti `TauCeti.IsSubmodular`: f(X ⊓ Y) + f(X ⊔ Y) ≤ f(X) + f(Y)), f ≥ 0, f(0) = 0, and j ↦ f(x_j) a penalty (HyperfiniteLengthCategoriesPartV §2.5(c)) for every internal type J of the probes' level and every rich x : J → Pt(V). So a loss is a cone loss on Pt(V) (0.20) that is legal and has the penalty clause.

- (a) Losses carry the law of the pair (L as a function of points, L read in the guarded space of 1.1(d) for the penalty club); every loss is legal; a family over a probe is legal if and only if the functions form a plot and, along every internal map, rich families of points give penalties. For petit families of objects and of losses, rich families of points give penalties.
- (b) L(c(a)) = 0; L(clip(X, a)) ≤ L(X); L(X ⊓ shift(Y, a)) + L(shift(X, −a) ⊔ Y) ≤ L(X) + L(Y).
- (c) The following are losses, legal in all arguments: the zero loss; L + M; a•L = max(a, 0)·L for a ∈ R_g; losses form a commutative monoid, with (Σ_(i∈s) L_i)(X) = Σ_(i∈s) L_i(X) for finite s; L∘i for an isomorphism i : U ≅ V (1.2(c)); and, for an automorphism i of V and a ∈ R_g, owe(i, a)(X) = owe(i(X), X, min(a, 0)).

Route (T1).
- (a) The law and its plots unfold 1.1(b), (d) for the penalty club; legality of every loss from 1.1(a); the petit clause through a probe (HyperfiniteLengthCategoriesPartV §3.11(a)).
- (b) 0.20(a) for Pt(V).
- (c) The clauses of a cone loss by 0.20(b): the map of an isomorphism is an embedding (1.2(c)), and that of an automorphism an embedding of Pt(V) into itself. Penalties: sums and products with a global a ≥ 0 by HyperfiniteLengthCategoriesPartV §2.8(b); L∘i because i keeps richness (1.2(c)); owe(i, a) because owe of rich families is two-way (1.1(c)). Legality by HyperfiniteLengthCategories §4.11.

Comparison: OAI26BSD Definition 3.58 "Word loss" (p. 74) takes a nonnegative linear combination of word costs, convex along interpolation, invariant under a common translation and Lipschitz for L¹. The loss here is any function with the clauses above, submodularity and the penalty clause among them, with no word costs and no Lipschitz clause.

*Needs:* 0.20; 1.1; 1.2; Tau Ceti `TauCeti.IsSubmodular`; and the sections of HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartV and HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

Locators: OAI26lib RC/Flags/Loss.lean (Convex, Loss, space, const, clip, sort_shifted, pull, owe, the monoid instances, sum_apply).

*Status:* T1.

**Checks.**

- *Why min(a, 0) in owe(i, a).* For the identity automorphism, owe(X, X, min(a, 0)) = max(min(a, 0), 0)·m = 0 (HyperfiniteLengthCategoriesPartVI §2.5(d), used by this Check only): the zero loss. The variant owe(i(X), X, a) at a > 0 is the constant a·m, which is not 0 at X = 0 when m > 0, so it is not a loss.

### 2.5 Tariffs, best points and stable updates on arena objects

Let w be weights (2.3) and X, X′ : Pin → Pt(V). fid(w, X, Y) = E_w(p ↦ d(Y, X_p)²)/2. It is legal and ≥ 0; fid(w, X, seg(Y, Z, t)) ≤ (1 − t)fid(w, X, Y) + t·fid(w, X, Z) − t(1 − t)d(Y, Z)²/2 for 0 ≤ t ≤ 1; fid(w, (p ↦ Z), Y) = d(Y, Z)²/2; and fid(unary, X, Y) = d(Y, X_1)²/2.

- (a) A *tariff* on V is a relation rate(X, c), for X ∈ Pt(V) and c ∈ R_g, with: rate(X, c) gives c ≥ 0; rate(0, 0); rate(X, c) gives rate(shift(X, a), c); rate(X, c), rate(Y, e) and 0 ≤ t ≤ 1 give rate(seg(X, Y, t), z) for some z ≤ (1 − t)c + t·e; rate(X, c) and rate(Y, e) give rate(X ⊓ Y, z) and rate(X ⊔ Y, z′) for some z, z′ with z + z′ ≤ c + e. A loss L gives the tariff "L(X) = c".
- (b) (Y, c) is *best* for (tariff, w, X) if rate(Y, c) and c + fid(w, X, Y) ≤ e + fid(w, X, Z) whenever rate(Z, e). Then: (gap) c + fid(w, X, Y) + d(Y, Z)²/2 ≤ e + fid(w, X, Z) whenever rate(Z, e); (unique) if (Z, e) is best for (tariff, w, X), then Z = Y and e = c; (trace) tr Y = E_w(p ↦ tr X_p); (contraction) if (Z, e) is best for (tariff, w, X′), then d(Y, Z) ≤ E_w(p ↦ d(X_p, X′_p)); (order) if moreover X_p ≤ X′_p for every p, then Y ≤ Z; (shift) (shift(Y, a), c) is best for (tariff, w, (shift(X_p, a))_p); and (0, 0) is best for the constant family 0.
- (c) P : (Pin → Pt(V)) → Pt(V) is a *stable update* for w if P(0) = 0, tr P(X) = E_w(p ↦ tr X_p), P is monotone pointwise and d(P X, P X′) ≤ E_w(p ↦ d(X_p, X′_p)). If every X has a best (P X, c(X)), P is a stable update. A stable update has, for a : Pin → R_g: P(p ↦ shift(X_p, a_p)) = shift(P X, E_w a); P(p ↦ c(a_p)) = c(E_w a), so P(p ↦ c(a)) = c(a); if every X_p has box a_p, P X has box E_w a; owe(P X, P Y, E_w a) ≤ E_w(p ↦ owe(X_p, Y_p, a_p)), and the same for tail; d₁(P X, P Y) ≤ E_w(p ↦ d₁(X_p, Y_p)); norm(P X) ≤ E_w(p ↦ norm X_p).

Route (T1). fid is legal by 2.3(a) and the legality of d (HyperfiniteLengthCategoriesPartVI §1.2). Everything else is 0.21 and 0.22(a) for the pair-law cone Pt(V) over R_g, with ι = Pin and the weights p ↦ res(w.p) (2.3(a)); fid(unary, X, Y) is the case of the weights concentrated at 1.

Comparison. For a loss L, (Y, L(Y)) is best if and only if Y minimises L + fid(w, X, ·) (0.23(a)); for that tariff, (gap) and (contraction) are the penalised barycentres of CATZeroSpaces §3.5 at K = R_g, with the points seg(·, ·, t) and the weights res(w.p), and (order) is the statement on monotone minimisers of GraphConnectivityAndFlows §4.5 for f(Y, X) = L(Y) + fid(w, X, Y), sorting being its exchange inequality (0.23(b), (c)); the collection's Lean runs the direct routes of 0.21 for a tariff relation. The real counterparts are CATZeroSpaces §3.2 (the variance inequality), CATZeroSpaces §3.4 (barycentres, L = 0) and FirstOrderOptimization §3.2 (proximal maps in Hilbert space). For unary weights fid(unary, X, Y) = d(Y, X_1)²/2, so the best Y for a loss L minimises L + d(·, X_1)²/2: the minimisation that defines the Moreau–Yosida resolvent of L at X_1 and time 1 (Tau Ceti `TauCeti.moreauYosidaResolvent`, which takes distances in [0, ∞] and extended real values; here both lie in R_g, so this is a comparison, not an input). OAI26BSD Definition 3.59 "Proximal minimization" (pp. 74–75) states uniqueness, the gap, boxes kept and the contraction under any coupling of the inputs; it takes an internal probability law on a list of inputs, where the collection's Lean takes three weighted inputs coupled by the index p. In the statement on monotone minimisers, at f(a, θ) = θ·μ(a) − w(a) with w supermodular, μ modular and monotone and the scalars ordered downwards, the first clause is the error-free case of the statement on ε-maximisers of w − θ·μ at two tilts that VerticalFluxReductionPartII plans to add at the end of GraphConnectivityAndFlows Layer 4 and applies in VerticalFluxReductionPartII §4.12; that statement keeps its errors, its order clause for strictly monotone μ and its invariant minimisers.

*Needs:* 0.21; 0.22; 2.3; 2.4; and the sections of HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

Locators: OAI26lib RC/Flags/Tariff.lean (fid, legal_fid, fid_nonneg, fid_seg, fid_diag, fid_unary, le_by_small, Tariff, Loss.tariff, Best, gap, unique, tr, d, mono, shift, best_zero, Stable, of_best, shift_var, shift, const_var, const, box_var, box, owe_var, owe, tail_var, tail, d₁, norm).

*Status:* T1.

### 2.6 Box stock and the proximal point

- (a) An arena A has *box stock* if, for every probe P, legal family of objects v over P and b ≥ 0 in R_g, the points of v(i) with box b, with the law and the rich law of their values, form a minted family (HyperfiniteLengthCategoriesPartV §3.13(a)). The collection's Lean also calls this class box compactness; it is one notion. With box stock: for testable I, legal v and legal a with a_i ≥ 0, the points of v_i with box a_i form a minted, hence stocked, family; for petit v and petit a with a_i ≥ 0 over any internal type of the probes' level, a minted family.
- (b) For any internal I and legal v, the points of the v_i are detectable by d (HyperfiniteLengthCategoriesPartVI §1.3(d)). For testable I, legal v and legal X_i : Pin → Pt(v_i), some b ≥ 0 is a box of every X_i(p). For internal w and two-way families f(·, p), the family i ↦ E_(w_i)(f(i, ·)) is two-way; so is i ↦ fid(w_i, X_i, Y_i) for internal w and rich X(·)(p) and Y. fid(w, X, clip(Y, a)) ≤ fid(w, X, Y) when every X_p has box a.
- (c) Let A have box stock, L a loss on V, w weights and X : Pin → Pt(V). Some (Y, L(Y)) is best for (L, w, X); the *proximal point* prox_L(w, X) is a chosen such Y, unique by 2.5(b). So prox_L(w, ·) is a stable update; with Q = prox_L(w, X), L(Q) + fid(w, X, Q) + d(Q, Y)²/2 ≤ L(Y) + fid(w, X, Y) for every Y; Q = Y as soon as L(Y) + fid(w, X, Y) ≤ L(Q) + fid(w, X, Q); (V, L, w, X) ↦ prox_L(w, X) is legal; the proximal point of the constant family c(a) is c(a), and that of 0 is 0; for an isomorphism i : V ≅ U onto an object of an arena with box stock and a loss M on U with M∘i = L, i(prox_L(w, X)) = prox_M(w, i∘X), so an automorphism i with L∘i = L commutes with prox_L(w, ·); and for the zero loss, prox_0(two(t), X) = seg(X_1, X_2, res t).

Route (T1).
- (a) A bound b ≥ a_i (maxima, HyperfiniteLengthCategoriesPartVI §1.3(a), (c)); over a probe, the points of box a_i are a retract of the points of box max(b, 0), by clip(·, a_i) and the inclusion, both keeping richness (1.1(c)), clip fixing the points of box a_i (HyperfiniteLengthCategoriesPartVI §2.5(e)); minted families and their retracts (HyperfiniteLengthCategoriesPartV §3.13(a)); petit families through a probe (HyperfiniteLengthCategoriesPartV §3.11(a)).
- (b) HyperfiniteLengthCategoriesPartVI §§1.2(a) and 2.5(a); two-way families by HyperfiniteLengthCategoriesPartV §§2.7(a) and 2.8(b); clip: d(clip(Y, a), X_p) = d(clip(Y, a), clip(X_p, a)) ≤ d(Y, X_p) (HyperfiniteLengthCategoriesPartVI §§2.5(e) and 2.6(e)).
- (c) Over a testable I: a common box a of the inputs by (b); Y ↦ L_i(Y) + fid(w_i, X_i, Y) is penalty-like (2.4, (b)) on the stocked points of box a ((a)), so HyperfiniteLengthCategoriesPartV §3.13(c) gives a legal minimiser y_i there; for every Z, L_i(clip(Z, a)) ≤ L_i(Z) (2.4(b)) and fid(clip(Z, a)) ≤ fid(Z) ((b)), so y_i is best; one instance by the one-point type. Legality: legal minimisers equal the proximal point, by uniqueness. The rest by 2.5; isomorphisms preserve d and are onto (1.2). The zero loss: the weights of two(t) in Layer 0 are (1 − τ, τ, 0) with τ = res t, which lies in [0, 1] (2.3(b)); a weight 0 removes its term from fid, so fid(two(t), X, ·) is the fidelity of (X_1, X_2) with the weights (1 − τ, τ), and 0.22(b) for (X_1, X_2) gives that (seg(X_1, X_2, τ), 0) is best for the zero tariff.

Comparison: existence over a minted box is the collection's own; CATZeroSpaces §3.2 proves existence of minimisers in complete real CAT(0) spaces. OAI26BSD §3.6.2.5 "Constructing the proximal minimizer by iteration" (p. 81) builds the minimiser by an iterated random update; the collection's Lean minimises once over a minted box, removing the box by clipping as the manuscript does. OAI26BSD Definition 3.59 also states equivariance (here the isomorphism clause of (c) and 2.5(b)(shift)), packing over a fresh index and the mutuality inequality; the last two are statements the manuscript makes, and no section here restates them.

*Needs:* 0.22; 1.1; 1.2; 2.3; 2.4; 2.5; and the sections of HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartV and HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

Locators: OAI26lib RC/Rich/Box.lean (BoxStock, minted_box, minted_box_petit, stocked_box) and RC/Flags/Prox.lean (BoxCompact, detectable_pt, Pt.bounded_pin, twoway_E, twoway_fid, fid_clip, exists_prox, prox, stable, gap, prox_eq, legal_prox, prox_const, prox_zero, map_prox, commute, zero_two).

*Status:* T1.

**Checks.**

- *Clipping lowers fidelity to boxed inputs.* In an object of weight 1, where d(c(x), c(y)) = |x − y|, the inputs X_p = c(0) (box 1) and Y = c(3) give fid(w, X, clip(Y, 1)) = fid(w, X, c(1)) = 1/2 ≤ 9/2 = fid(w, X, Y), as (b) says; for the inputs X_p = c(3), which have no box 1, clipping c(3) to c(1) raises fid from 0 to 2, so the box hypothesis is needed.
- *Constants.* L(c(a)) = 0 (2.4(b)) and fid(w, (p ↦ c(a)), c(a)) = 0, so (c(a), 0) is best and prox_L(w, p ↦ c(a)) = c(a) for every loss.

### Examples

The zero loss, whose proximal point at two(t) is the segment point; the losses owe(i, a) of an automorphism; sums of losses. The arena of views of a length category with full stock at a scale g < G has box stock (3.10(c)), so proximal points exist there.

### Dependencies

2.3 uses Mathlib `Convexity.StdSimplex`, HyperfiniteLengthCategories §§2.4 and 2.5; HyperfiniteLengthCategoriesPartII §§1.1 and 2.6. 2.4 uses 0.20, 1.1, 1.2, Tau Ceti `TauCeti.IsSubmodular`, HyperfiniteLengthCategories §4.11; HyperfiniteLengthCategoriesPartV §§2.5, 2.8 and 3.11; HyperfiniteLengthCategoriesPartVI §1.1. 2.5 uses 0.21, 0.22, 2.3, 2.4 and HyperfiniteLengthCategoriesPartVI §§1.1 and 1.2. 2.6 uses 0.22, 1.1, 1.2, 2.3, 2.4, 2.5, HyperfiniteLengthCategoriesPartII §2.6; HyperfiniteLengthCategoriesPartV §§2.7, 2.8, 3.11 and 3.13; HyperfiniteLengthCategoriesPartVI §§1.2, 1.3, 2.5 and 2.6.

## Layer 3: Flags on a grain in categories with full stock

Throughout, C is a length category at G (HyperfiniteLengthCategoriesPartIII §2.4), V, W, T are objects of length categories at G, and flags, grains, cuts, span, cross, lift, over and leak_f are those of HyperfiniteLengthCategoriesPartIV §§1.1, 1.2, 1.4(a), 2.6 and 2.7; cells, masses, picks, rounding, steps, fine grains and meshes are those of ExtractionOfGaussianFlags §3.10.

### 3.7 Full stock and repairs on a grain

- (a) C is *compact* if it has full stock (HyperfiniteLengthCategoriesPartV §3.14(c)): the collection's class has that one field, so "compact" is the library's word for full stock, and this roadmap writes "C has full stock". For a legal family of objects X_i over any internal type, the subobjects are detectable (HyperfiniteLengthCategoriesPartVI §1.3(d)) by (U, U′) ↦ D(U, U′) + D(U′, U).
- (b) The *arrays* of V are the legal maps ℝˢ → Sub V. For a grain s with its points enumerated by its index type, weight(i) being the point i, repair(s, u) = span(weight, i ↦ ⊤ if weight(i) = lo s, and u(weight(i)) otherwise) (HyperfiniteLengthCategoriesPartIV §1.4(a); the join of the entries is ⊤, as lo s is a point). repair is legal; repair(s, u) lies on s; and for X on s, repair(s, the cut map of X) = X. For a legal u : index(s) → Sub V, slotRepair(s, u) is the same span with u(i) in place of u(weight(i)), a flag on s.

Route (T1).
- (a) D ≥ 0, and D(U, U′) = 0 if and only if U ≤ U′ (HyperfiniteLengthCategoriesPartIII §3.9(c)).
- (b) For X on s: span ≤ X, as each entry lies below X at its point and X_(lo s) = ⊤; X ≤ span by comparison at the points of s (HyperfiniteLengthCategoriesPartIV §§1.2(a) and 1.4(a)).

*Needs:* only sections of the family's suppliers: the sections of HyperfiniteLengthCategoriesPartIII, HyperfiniteLengthCategoriesPartIV, HyperfiniteLengthCategoriesPartV and HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

Locators: OAI26lib RC/HX/Compact.lean (Compact, detectable_sub), RC/Flags/GridCompact.lean (Arrays, repair, legal_repair, repair_on, On.repair) and RC/Rich/Stock.lean (slotRepair).

*Status:* T1.

**Checks.**

- *One leakage does not detect.* D(⊥, ⊤) = 0 while ⊥ ≠ ⊤ in an object of dimension > 0: D alone is not a detecting family; the symmetrised D(U, U′) + D(U′, U) is, by (a).
- *A repair on a two-point grain.* For s = {0, 1} and any array u, repair(s, u) has cut ⊤ for t ≤ 0, u(1) for 0 < t ≤ 1 and ⊥ for t > 1: the value u(0) is never read.

### 3.8 Cut bounds from a mass floor

A grain s at G has *mass floor* δ ∈ R_G if mass(i) ≥ δ for every cell i (ExtractionOfGaussianFlags §3.10(a)); a mesh (a, b, d, e) of s (ExtractionOfGaussianFlags §3.10(d)) with d G-moderate gives the mass floor res d. Let X on V, Y on W and Z on T lie on s, and let s have mass floor δ, of either sign.

- (a) For legal h : Sub V × Sub W → R_G with h(⊤, ⊤) = h(⊥, ⊥) = 0 and h(X_t, Y_t) ≥ 0 for all t: δ·h(X_t, Y_t) ≤ cross(X, Y, h) for every t. So δ·D(X_t, Y_t) ≤ over(X, Y) when Y is on V, and δ·D(f(X_t), Z_t) ≤ leak_f(X, Z) for maps f : V → T.
- (b) For legal h : Sub V → R_G and k ∈ R_G with k ≤ h(X_t) whenever lo s < t ≤ hi s: for such t, δ·(h(X_t) − k) ≤ lift(X, h) − (res(lo s)·h(⊤) − res(hi s)·h(⊥)) − (res hi s − res lo s)·k.
- (c) For any flags X, Y on V and Z on T, a map f : V → T and G-moderate a, b: max(res b − res a, 0)·D(X_b, Y_a) ≤ over(X, Y) and max(res b − res a, 0)·D(f(X_b), Z_a) ≤ leak_f(X, Z).

Route (T1).
- (a) cross(X, Y, h) = Σ_i mass(i)·h(X_(right i), Y_(right i)) (ExtractionOfGaussianFlags §3.10(b)), a sum of terms ≥ 0; outside (lo s, hi s], h(X_t, Y_t) = 0; in the cell i of t, δ·h(X_t, Y_t) ≤ mass(i)·h(X_t, Y_t), one of the terms. over and leak_f: h = D, respectively (u, v) ↦ D(f(u), v).
- (b) HyperfiniteLengthCategoriesPartIV §2.6(a) on [lo s, hi s], and ∫_(lo s, hi s](h(X_u) − k)du = Σ_j mass(j)(h(X_(right j)) − k) ≥ mass(i)(h(X_t) − k) ≥ δ(h(X_t) − k) (HyperfiniteLengthCategoriesPartIV §2.5(e)).
- (c) For a < t ≤ b, D(X_b, Y_a) ≤ D(X_t, Y_t): flags are antitone (HyperfiniteLengthCategoriesPartIV §1.2(a)), and D increases in its first and decreases in its second argument (HyperfiniteLengthCategoriesPartIII §§2.8(a) and 3.14(b)); compare the integrand with the pulse on (a, b] of height D(X_b, Y_a) (HyperfiniteLengthCategoriesPartIV §2.5(c), (e)).

*Needs:* ExtractionOfGaussianFlags §3.10; and the sections of HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII and HyperfiniteLengthCategoriesPartIV that the Dependencies of this layer list for this section.

Locators: OAI26lib RC/Flags/Extract.lean (MassFloor, HasMesh.massFloor, On.mass_le_cross, On.mass_le_over, On.mass_le_leak, On.mass_le_lift, cut_le_over, cut_le_leak). ExtractionOfGaussianFlags §3.10 states cells, masses and meshes, and no mass floor.

*Status:* T1.

**Checks.**

- *(a) is sharp on one cell.* For s = {0, 1}, one cell of mass 1 = δ, X with cut U and Y with cut U′ on the cell: over(X, Y) = D(U, U′) = δ·D(X_t, Y_t) for 0 < t ≤ 1.
- *(c) computed.* For s = {0, 1} and X, Y on V with cuts U, U′ on the cell (0, 1], over(X, Y) = D(U, U′), and (c) at a = 1/2, b = 1 reads (1/2)·D(U, U′) ≤ D(U, U′); at a = 0 the cut Y_0 = ⊤ gives D(X_1, ⊤) = 0, and the bound is empty.

### 3.9 Minting tuples and flags on a grain

- (a) A nonempty internal type T of the probes' level with maps get(i) : T → α_i is a token mint of α (HyperfiniteLengthCategoriesPartV §3.13(a)) if every family over the one-point probe is rich, j ↦ get(r(j))(t(j)) is rich for all internal r : J → I and t : J → T, and every rich family x along an internal r is j ↦ get(r(j))(t(j)) for some internal t.
- (b) *Tuples.* For testable I, a minted α (with rich laws), a legal family D of testable internal types of the lowest level, and if every petit family in each α_i is rich: the legal maps D_i → α_i form a minted family.
- (c) Let C have wealth. For petit families of objects v_i, petit grains s_i, petit picks and rich families, repairs (3.7(b)), steps and roundings (ExtractionOfGaussianFlags §3.10(b), (c)) form rich families. Let C have full stock. For testable I and legal v, s, the flags on s_i of v_i form a minted, hence stocked, family; for petit v, s over an internal type of the probes' level, a minted family; and for testable I, legal v and s, and a penalty-like family f_i on the flags of v_i (HyperfiniteLengthCategoriesPartV §3.13(b)), some legal x with x_i on s_i has f_i(x_i) ≤ f_i(Y) for every Y on s_i.

Route.
- (a) (T1.) The definition of HyperfiniteLengthCategoriesPartV §3.13(a); each get(i) is onto, by lifting one-point families.
- (b) (T2: the collection's steps, in order.) Through probes (HyperfiniteLengthCategoriesPartV §3.13(a)). The tokens are the internal maps from Extend(D) (HyperfiniteLengthCategoriesPartV §3.11(c)) to the tokens of α, with get(i)(τ) = (k ↦ get_α(i)(τ(i, k))). A rich family of tuples along r is lifted by the mint of α, applied to the flattened family over Extend(D∘r), which is rich as the tuple index is petit (HyperfiniteLengthCategoriesPartV §3.12(b)); the token map is then re-indexed along r by cases: s(j)(i, k) = t(j, k) if i = r(j), and a fixed token otherwise.
- (c) (T1.) HyperfiniteLengthCategoriesPartV §§3.12 and 4.16; minted: a retract (HyperfiniteLengthCategoriesPartV §3.13(a)) of the tuples index(s_i) → Sub(v_i) ((b) and HyperfiniteLengthCategoriesPartV §3.14(c)), by slotRepair and X ↦ (k ↦ the cut of X at the point k), using 3.7(b); minimisers: HyperfiniteLengthCategoriesPartV §3.13(c).

*Needs:* 3.7; ExtractionOfGaussianFlags §3.10; and the sections of HyperfiniteLengthCategoriesPartV that the Dependencies of this layer list for this section.

Locators: OAI26lib RC/Rich/TupleMint.lean (Minted.maker, Minted.tuples), RC/Rich/Stock.lean (rich_repair, minted_on, minted_on_petit, stocked_on, min_on_stock) and RC/Rich/Round.lean (rich_steps, rich_round).

*Status:* (a), (c) T1; (b) T2.

### 3.10 Box stock of views

Let C have full stock, g be a scale, V a view of C at g (a chart, HyperfiniteLengthCategoriesPartVI §3.9), s a grain at G and ε ∈ ℝˢ g-tiny with s fine at ε (ExtractionOfGaussianFlags §3.10(c); the family's short references write d for ε).

- (a) For a flag X on the carrier within [lo s, hi s] and fitting g, and a pick u of s with round(X, u) fitting g: project(round(X, u)) = project(X).
- (b) If lo s = −b and hi s = b with b g-moderate, every point with box res_g(b) is project(X) for a flag X on s.
- (c) If g < G, the views of C at g have box stock (2.6(a)).

Route (T1).
- (a) shift(X, −ε) ≤ round(X, u) ≤ shift(X, ε) (ExtractionOfGaussianFlags §3.10(c)); project is monotone and project(shift(X, ±ε)) = shift(project X, res_g(±ε)) = project X (HyperfiniteLengthCategoriesPartVI §3.9(b), (c)).
- (b) A flag with box b projecting to the point (HyperfiniteLengthCategoriesPartVI §3.9(c)), rounded onto s by the pick ends (ExtractionOfGaussianFlags §3.10(c)); then (a).
- (c) For a probe P, legal views v_i and a = res_g(b′) with b′ = max(val a, 0): s = mesh(−b′, b′, 1/v(G)) (ExtractionOfGaussianFlags §3.10(d)) is fine at 1/v(G), which is g-tiny as g < G (HyperfiniteLengthCategoriesPartII §1.2); flags on s have box b′ and fit g (HyperfiniteLengthCategoriesPartIV §4.12(a)) and form a minted family (3.9(c)); its image under project lies in the points of box a (HyperfiniteLengthCategoriesPartVI §3.9(c)) and is minted (HyperfiniteLengthCategoriesPartV §3.13(a), images): onto by (b); a rich family of boxed points lifts to rich flags (HyperfiniteLengthCategoriesPartVI §3.9(a)), moved onto s by clip(·, b′) and the pick ends without changing projections ((a)).

*Needs:* 2.6; 3.9; ExtractionOfGaussianFlags §3.10; and the sections of HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIV, HyperfiniteLengthCategoriesPartV and HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

Locators: OAI26lib RC/Flags/ViewCompact.lean (project_round, exists_project_on, view_stock). These are the collection's own.

*Status:* T1.

### Examples

A length category with full stock and its views at every g < G (3.10(c)); the meshes mesh(−b, b, 1/v(G)) of ExtractionOfGaussianFlags §3.10(d), with mass floor res(min(2b, 1/(2v(G)))); repairs of arrays on a grain.

### Dependencies

3.7 uses HyperfiniteLengthCategoriesPartIII §§2.4 and 3.9; HyperfiniteLengthCategoriesPartIV §§1.1, 1.2 and 1.4; HyperfiniteLengthCategoriesPartV §3.14; HyperfiniteLengthCategoriesPartVI §1.3. 3.8 uses ExtractionOfGaussianFlags §3.10, HyperfiniteLengthCategoriesPartII §2.6; HyperfiniteLengthCategoriesPartIII §§2.8, 3.12 and 3.14; HyperfiniteLengthCategoriesPartIV §§1.2, 2.5, 2.6 and 2.7. 3.9 uses 3.7, ExtractionOfGaussianFlags §3.10 and HyperfiniteLengthCategoriesPartV §§3.11, 3.12, 3.13, 3.14 and 4.16. 3.10 uses 2.6, 3.9, ExtractionOfGaussianFlags §3.10, HyperfiniteLengthCategoriesPartII §§1.2 and 2.6; HyperfiniteLengthCategoriesPartIV §4.12; HyperfiniteLengthCategoriesPartV §3.13; HyperfiniteLengthCategoriesPartVI §3.9.

## Layer 4: Products under rolling actions; stations

### 4.11 Rolls and free bars on products

Let C carry a rolling action (RestrictionSpacesOfStations §2.8), I be a G-small internal type of the lowest level, F a legal family of objects over I and t ∈ R_G. Products Π_i, eval_i and block maps are those of HyperfiniteLengthCategoriesPartIII §§4.15–4.17, and free bars Free(U, B, m) those of RestrictionSpacesOfStations §2.9.

- (a) For an element x of Π_i F_i at a precision s: eval_i(ρ_t x) = ρ_t(eval_i x). For legal elements x_i (I small at the scale of s), Π_i ρ_t(x_i) = ρ_t(Π_i x_i), and the hyperfinite sum of the ρ_t(x_i) is ρ_t of their sum. For a legal family U_i of subobjects of an object X: ρ_t(⋁_i U_i) = ⋁_i ρ_t(U_i) and ρ_t⁻¹(⋀_i U_i) = ⋀_i ρ_t⁻¹(U_i). For legal subobjects V_i of F_i: ρ_t(Π_i V_i) = Π_i ρ_t(V_i) and ρ_t⁻¹(Π_i V_i) = Π_i ρ_t⁻¹(V_i); Im_t(Π_i F_i) = Π_i Im_t(F_i) and Ker_t(Π_i F_i) = Π_i Ker_t(F_i).
- (b) ρ_t(U × V) = ρ_t(U) × ρ_t(V) and Im_t(X × Y) = Im_t(X) × Im_t(Y); Free(U, B, m) and Free(V, B, n) give Free(U × V, B, m + n); for B ≥ 0, legal free bars W_i of length B and legal masses r_i, Π_i W_i is free of length B and mass Σ_i r_i; the same holds for objects.

Route (T1). Maps commute with ρ_t (RestrictionSpacesOfStations §2.8(b), (e)); joins by the Galois connection (RestrictionSpacesOfStations §2.8(c)); products as joins of images of single maps (HyperfiniteLengthCategoriesPartIII §§4.15 and 4.16), elementwise for ρ_t⁻¹; dim is additive on products (HyperfiniteLengthCategoriesPartIII §§3.10(b) and 4.17), which gives dim ρ_t(Π_i W_i) = Σ_i (B − t⁺)⁺·r_i.

Comparison: for multiplication by π^t on modules over a discrete valuation ring, a direct sum of modules of types (B^m) and (B^n) has type (B^(m+n)), the classical half of RestrictionSpacesOfStations §2.9; times in R_G are the collection's.

*Needs:* RestrictionSpacesOfStations §§2.8 and 2.9; and the sections of HyperfiniteLengthCategoriesPartIII that the Dependencies of this layer list for this section.

Locators: OAI26lib RC/HX/RollPi.lean (eval_roll, pi_roll, sum_roll, roll_join, back_meet, roll_pi, back_pi, rollIm_pi, rollKer_pi) and RC/HX/BarProduct.lean (roll_prod, Free.prod, rollIm_prod, Sub.free_pi, free_pi).

*Status:* T1.

**Checks.**

- *A computed product.* In the classical model of RestrictionSpacesOfStations §2.8 (ρ_t multiplication by p^t on ℤ/p³-modules, dim the length), ℤ/p³ is free of length 3 and mass 1, and (ℤ/p³)² has dim ρ_t = 2(3 − t) for 0 ≤ t ≤ 3, free of length 3 and mass 1 + 1, as (b) says.
- *Equal lengths are needed.* ℤ/p ⊕ ℤ/p² has length 3 and dim ρ_1 = 1. For a natural number B, which is the case of the classical half of RestrictionSpacesOfStations §2.9 (free bars of length B and mass m are the modules of type (B^m)), Bm = 3 leaves (B, m) = (3, 1) and (1, 3), with dim ρ_1 = (B − 1)m equal to 2 and 0; so the sum of the free bars ℤ/p and ℤ/p², of lengths 1 and 2, is not a free bar of natural length. Its depth increments are 2, 1, 0, not of the form m, …, m, 0 with equal steps. In this model with times in ℕ, the half-integral pair (B, m) = (3/2, 2) gives (3/2 − t)⁺·2 = 3, 1, 0 at t = 0, 1, 2, which is why the Check fixes B natural.

### 4.12 Pocket scales, solvent chassis, anchorages and stations

- (a) A scale G is a *pocket scale* if 1 ≺_v(G) log H, H being the horizon (HyperfiniteLengthCategoriesPartII §1.2): log H exceeds every standard power of v(G).
- (b) A chassis z (RestrictionSpacesOfStationsPartII §1.4(a)) is *solvent* if: its cold category C has full stock; its hot category has wealth; for an internal type I of the probes' level, a petit family of wires A_i of its signature and a rich family of cold zones U_i of A_i, i ↦ height(U_i) is a penalty; and, with moreover a petit family of internal primes p_i, i ↦ red₂(p_i, U_i) is rich.
- (c) An *anchorage* of a factory z (RestrictionSpacesOfStationsPartII §3.16(a)) consists of the facts that the chassis of z is solvent and the scale G of z is a pocket scale. A *station* is a factory with an anchorage and a grid action (RestrictionSpacesOfStationsPartIII §2.7(c)) on its sheets. So, for a station: G is a pocket scale, C has full stock (it is compact, 3.7(a)), the hot category has wealth, and for every scale g < G the views of C at g have box stock (2.6(a), 3.10(c)).

Route (T1 for (c)). The fields; the views by 3.10(c).

Comparison: OAI26BSD Definition 3.69 "Rewards" (p. 91) and the condition Q of Definition 3.71 (p. 92) give a weak curve's optimisation vocabulary; the station carries full stock, wealth, penalty heights and rich reductions instead.

*Needs:* 2.6; 3.7; 3.10; RestrictionSpacesOfStationsPartII §§1.4 and 3.16; RestrictionSpacesOfStationsPartIII §2.7; and the sections of HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartV that the Dependencies of this layer list for this section.

Locators: OAI26lib RC/NSA/Pocket.lean (Pocket), RC/Rectangle/Solvent.lean (Chassis.Solvent) and RC/Rectangle/Port.lean (Anchorage, Station, Station.pocket, Station.compact, Station.box, Station.warm, penalty_height, rich_red₂).

*Status:* definitions; the consequences in (c) T1.

**Checks.**

- *The pocket condition.* If v(G)³ > log H, as for v(G) ≥ √(log H), G is not a pocket scale; if log H = exp(v(G)), log H exceeds every standard power of v(G), and G is a pocket scale. The weaker reading "1 < log H/v(G)" would admit v(G) = √(log H).

### Examples

Products of copies of an object under a rolling action; stations, whose cold categories carry proximal points at every g < G by 2.6(c) and (c) above.

### Dependencies

4.11 uses RestrictionSpacesOfStations §§2.8 and 2.9; HyperfiniteLengthCategoriesPartIII §§3.10, 4.15, 4.16 and 4.17. 4.12 uses 2.6, 3.7, 3.10, RestrictionSpacesOfStationsPartII §§1.4 and 3.16, RestrictionSpacesOfStationsPartIII §2.7; HyperfiniteLengthCategoriesPartII §§1.1, 1.2 and 5.14; HyperfiniteLengthCategoriesPartV §§2.5, 3.11, 3.12, 3.13 and 3.14.

## Layer 5: Portals between length categories at two scales

Let G, L be scales, C a length category at G and D one at L, with any signatures. Objects of C are X, Y, Z, objects of D are x, y, z, and maps are F : X → Y and f : x → y. In this layer, film(X) is the film of an object (5.13(b)); the film film(x, p) of plates is that of RestrictionSpacesOfStationsPartII §1.4(b).

### 5.13 Tunes and portals

- (a) A *tune* σ from G to L consists of: L ≤ G; a unit ∈ R_G with unit > 0; a total ∈ R_G with total > 0; and a G-small internal type idx of the lowest level. Its precision is obs(σ) = (L, total) (HyperfiniteLengthCategoriesPartIII §1.1). For x ∈ R_G and y ∈ R_L: Span_σ(x, y) if val(x/unit) =ₐ_v(L) val y; Fix(x, y) if val x =ₐ_v(L) val y. Span_σ(0, 0) holds, and Span_σ is closed under + and −.
- (b) For X in C: film(X) = Π_(i∈idx) X; cell(U) = Π_(i∈idx) U for U ∈ Sub X; shot(F) = block(i ↦ F) : film X → film Y for a map F : X → Y (HyperfiniteLengthCategoriesPartIII §4.15). shot respects composition, identities, 0 and +; eval_i(shot(F)p) = F(eval_i p); shot(F)(cell U) = cell(F(U)), shot(F)⁻¹(cell V) = cell(F⁻¹V), ker shot(F) = cell(ker F) and range shot(F) = cell(range F); shot(F) is injective (surjective) when F is.
- (c) A *portal* α from X (in C) to x (in D) along σ is an additive bijection view_α from the elements of film(X) at obs(σ) onto the elements of x at ⊤ (HyperfiniteLengthCategoriesPartIII §3.9(a)) such that Span_σ(dim U, dim u) whenever U ∈ Sub X and u ∈ Sub x have p ∈ cell(U) ⇔ view_α(p) ∈ u for every p; one says that α *matches* U, u. For portals α : X → x and β : Y → y, α, β *map* F : X → Y to f : x → y if view_β(shot(F)p) = f(view_α(p)) for every p.
- (d) α matches ⊤, ⊤ and ⊥, ⊥; if α matches U, u and U′, u′ with U ≤ U′, then u ≤ u′, so u is determined by U; Span_σ(dim U, dim u) for matched pairs, and Span_σ(dim X, dim x); matched pairs are closed under ⊓. If α, β map F to f and to f′, then f = f′; α, α map id to id; any α, β map 0 to 0; mapping is closed under composition, +, − and negation. If α, β map F to f: β matching V, v gives α matching F⁻¹V, f⁻¹v; α matching U, u gives β matching F(U), f(u); α matches ker F, ker f; and β matches range F, range f.

Route (T1 for (a), (b), (d)).
- (a) HyperfiniteLengthCategoriesPartII §1.1, v(L) being G-moderate, and val preserves sums and differences (HyperfiniteLengthCategoriesPartII §2.6(a)).
- (b) Block maps (HyperfiniteLengthCategoriesPartIII §§3.12, 4.15 and 4.16).
- (d) cell is monotone and commutes with ⊓; view is onto; images and preimages through the defining identity and (b).

*Needs:* only sections of the family's suppliers: the sections of HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII that the Dependencies of this layer list for this section.

Locators: OAI26lib ER/Low/Tune.lean (Tune, obs, Span, Fix, Span.add, Span.sub), ER/Low/Portal.lean (film, cell, shot, Portal, Matches, Maps and their lemmas) and ER/Low/Frames.lean (shot_mono, shot_epi). These are the collection's own.

*Status:* definitions; (a), (b), (d) T1.

**Checks.**

- *Span and Fix differ by the unit.* With unit = 2, x = res 4 ∈ R_G and y = res 2 ∈ R_L: Span_σ(x, y) holds, as val(x/2) = 2 = val y, while Fix(x, y) fails, as 4 − 2 is not ≺_v(L) 1. A portal that compared dimensions by Fix would lose the change of unit between the two scales.
- *The trivial matches.* For every portal, cell(⊤) = ⊤ and cell(⊥) = ⊥, and view_α(p) ∈ ⊤ for every p; so α matches ⊤, ⊤, and Span_σ(dim X, dim x) is the statement that the dimensions agree after division by the unit.

### 5.14 Products, subobjects and quotients of portals

- (a) Portals α : X → x and β : Y → y give prod(α, β) : X × Y → x × y with view(p) = (view_α(shot(fst)p), view_β(shot(snd)p)), mapping fst to fst and snd to snd. Pairings, copairings and products of mapped maps are mapped by the product portals. prod(α, β) matches U × V, u × v when α matches U, u and β matches V, v; matched pairs are closed under ⊔. If α, β map F to f, prod(α, β) matches graph F, graph f; if prod(α, β) matches graph F and v, then v is a graph at ⊤, and if v = graph f, then α, β map F to f.
- (b) If α, β map F to f: F injective (surjective, bijective) gives f injective (surjective, bijective); if moreover F is injective and γ, β map F∘H to f∘g, then γ, α map H to g; if F is surjective and α, γ map H∘F to g∘f, then β, γ map H to g.
- (c) For injective F : X → Y, injective f : x → y and a portal β matching range F, range f, some portal α from X to x has α, β mapping F to f; for surjective F, f and a portal α matching ker F, ker f, some portal β from Y to y has α, β mapping F to f. Hence, if α matches U, u, chosen portals obj(U) from U to u and quo(U) from X/U to x/u (HyperfiniteLengthCategoriesPartIII §3.14(a)) map the inclusions, respectively the projections; and if α, β map F to f, α matches U, u, β matches V, v, F(U) ≤ V and f(u) ≤ v, then obj(U), obj(V) map the induced map U → V to u → v, and quo(U), quo(V) map X/U → Y/V to x/u → y/v.

Route (T1).
- (a) shot(fst) and shot(snd) identify film(X × Y) with film X × film Y, with inverse through shot(inl) and shot(inr); dim U = dim inr⁻¹(U) + dim fst(U) (HyperfiniteLengthCategoriesPartIII §3.11(b)) and Span_σ is additive; U × V = fst⁻¹U ⊓ snd⁻¹V; U ⊔ U′ = (fst + snd)(U × U′); graph F = range(id, F); graphs through the bijective views (HyperfiniteLengthCategoriesPartIII §§3.11 and 3.12).
- (b) 5.13(d) and HyperfiniteLengthCategoriesPartIII §3.13; cancel through the injective view, respectively the surjective shot.
- (c) Injective: f(view_α p) = view_β(shot(F)p) defines view_α, as β matches the ranges; Span_σ as injective maps keep dim (HyperfiniteLengthCategoriesPartIII §3.13). Surjective: view_β(shot(F)p) = f(view_α p), well defined as α matches the kernels; dim V = dim F⁻¹V − dim ker F (HyperfiniteLengthCategoriesPartIII §3.12). Then HyperfiniteLengthCategoriesPartIII §3.14(a) and (b) above.

*Needs:* 5.13; and the sections of HyperfiniteLengthCategoriesPartIII that the Dependencies of this layer list for this section.

Locators: OAI26lib ER/Low/Twin.lean (prod, Maps.pair, Maps.copair, Maps.prod, Matches.prod, Matches.sup, Maps.graph, Matches.is_graph, Matches.maps) and ER/Low/Frames.lean (Maps.mono, Maps.epi, Maps.bij, Maps.cancel_mono, Maps.cancel_epi, exists_left, exists_right, Matches.obj, Matches.quo, Maps.subMap, Maps.quoMap).

*Status:* T1.

### 5.15 Scopes, kit parts and renders

- (a) A *scope* of station parameters p (RestrictionSpacesOfStations §1.7) is a scale L with h < L ≤ G; drop(L) is p with G replaced by L and all other data unchanged, so that u < r < h < L ≤ sharp. *Kit parts* b on parameters q are a motor on q (RestrictionSpacesOfStationsPartII §1.4(a)), a plain liner on the chassis so formed and a printing of the resulting sheets (RestrictionSpacesOfStationsPartII §2.7); out(b) are the plain plates they form.
- (b) Let C and D carry rolling actions (RestrictionSpacesOfStations §2.8). A portal α along σ is *gentle* if, whenever α matches U, u and Fix(T, l) (T ∈ R_G, l ∈ R_L), α matches ρ_T(U), ρ_l(u) and ρ_T⁻¹(U), ρ_l⁻¹(u).
- (c) Let z be plates that are not plain (RestrictionSpacesOfStationsPartII §1.4(b)) with parameters p, L a scope of p, b kit parts on drop(L) and z′ = out(b). A *render* of (z, L, b) consists of:
  - a tune σ from G to L with unit(σ) = unit(z), and unit(z′) = 1;
  - for every x ∈ ℝˢ, internal prime p, slots s, s′ and modes m, portals along σ between the like-named objects of z and z′: V(x), V₂(x, p), Vy(x, p), Y₂(s, p), Y(s, p, m) and Lens(s, s′, p), the last five gentle;
  - Y₂(s, p) matches tray(s, p, q, m) of z and of z′ (q ∈ ℕˢ), and V₂(x, p) matches film(x, p) of z and of z′;
  - Span_σ(cost_z(s, p, m), cost_z′(s, p, m)), and permit_z = permit_z′;
  - for all arguments, the portals map each of the following operations of z to the same operation of z′ (all printed, RestrictionSpacesOfStationsPartII §2.7, except the projection of the film, RestrictionSpacesOfStationsPartII §1.4(b)), between the portals of their source and target: vx(x, y, A), vy(p, x, y, A), vy₂(p, x, y, A), ev(s, x), br(s, A), resX(s, s′), rad(s, a) (rad(s) read at a), ey(s, p, x), resY(s, s′, p, m), radY(s, p, m, a), fly(s, p, m, n, A), ey₂(s, p, x), ver₂(s, p, A), res₂(s, s′, p), pour(s, p, q, m) (from the portal obj of the matched tray, 5.14(c)), lo(s, s′, p), hi(s, s′, p), focus(s, s′, s″, s‴, p), beam(s, s′, p, A, B), cut(p, x, y), arc(p, x, a, b) (arc(p, x, a) read at b) and the projection proj(x, p) of the film onto the window (the library's slice; from the portal obj of the matched film);
  - (double) if V(x) matches U, u, then V₂(x, p) matches onDouble(p, U), onDouble(p, u) (RestrictionSpacesOfStationsPartII §5.19(b): the hull in V₂(x, p) of red₂(p, the zone of U));
  - (pair) if prod(V(x), V(y)) matches U, u, then prod(V₂(x, p), V₂(y, p)) matches the hulls in V₂(x, p) × V₂(y, p) of red₂(p, the zone of U) and of red₂(p, the zone of u).

Comparison: OAI26BSD Definitions 3.74 "Roots and constant relations" (p. 95), 3.76 "Path tokens" (p. 97), 3.77 "Token relations" and 3.78 "Presented objects and arrows" (p. 98) build a category of increasing paths with a functor to a coarsened time product. A render records only the comparison: one portal per object family and the mapping of every printed operation.

*Needs:* 5.13; 5.14; RestrictionSpacesOfStations §§1.7 and 2.8; RestrictionSpacesOfStationsPartII §§1.4, 2.7 and 5.19; and the sections of HyperfiniteLengthCategoriesPartIII that the Dependencies of this layer list for this section.

Locators: OAI26lib ER/Low/Render.lean (Scope, Scope.drop, KitParts, KitParts.out, Portal.Gentle, Render); onDouble is in ER/Rebase/Raw.lean, restated by RestrictionSpacesOfStationsPartII §5.19(b).

*Status:* definitions.

**Checks.**

- *drop keeps the parameters.* For a scope L, drop(L) keeps sharp ≥ G ≥ L and h < L, and the fitting conditions (RestrictionSpacesOfStations §1.7(d)) involve u, the kit, the field and the set primes only, so drop(L) is station parameters; with L = G, drop(L) = p.

### 5.16 Asks and outcomes

Let z be plates that are not plain, with parameters p, and L a scope of p. In this section and in 6.18, g and g′ are grid actions, as in RestrictionSpacesOfStationsPartIII, and no scale is called g.

- (a) An *ask* of (z, L) consists of: a grid action g on the sheets of z (RestrictionSpacesOfStationsPartIII §2.7(c)); Pages(z) (RestrictionSpacesOfStationsPartII §3.16(a)); Total(z) (RestrictionSpacesOfStationsPartIII §2.11(b)); an L-moderate W ∈ ℕˢ and a cold zone top of the lane wire lw(z) with Bounded(z, g, W, top) (RestrictionSpacesOfStationsPartIII §2.11(c)); unit(z) > 0; val(rate(z)) ≺_v(h) 1; L < G; v(G) thin and L low (HyperfiniteLengthCategoriesPartV §1.1(c)); a compiler pairing for the cold and hot categories of z, its reductions and its height (GlobalAndLocalRegisters §4.12(f)) whose cold compiler's A has 1 ≺_v(L) A; and an internal type S of the lowest level with a legal menu : S → cold zones of lw(z) such that den(z) ≤ menu(i) ≤ top for every i, den(z) being the den of the sheets of z (RestrictionSpacesOfStationsPartII §1.4(b)).
- (b) An *outcome* of an ask a consists of: kit parts b on drop(L), with z′ = out(b); Pages(z′); a render of (z, L, b) (5.15(c)); val(rate(z′)) ≺_v(h) 1; a grid action g′ on the sheets of z′; a legal menu′ : S → cold zones of lw(z′) such that, for all i and x, V(x) matches restrict_z(menu(i), x), restrict_z′(menu′(i), x) (RestrictionSpacesOfStationsPartIII §2.10), and GoodCut(z, g, menu(i)) gives GoodCut(z′, g′, menu′(i)) (RestrictionSpacesOfStationsPartIII §2.11(a)); a cold zone top′ above every cold zone of lw(z′), with Bounded(z′, g′, W, top′) and Total(z′); for all x, y and integer grid matrices M (RestrictionSpacesOfStationsPartIII §2.7(a)) such that strut_g(M) descends from V_z(x) to V_z(y) (HyperfiniteLengthCategoriesPartIII §3.10(a)), the facts that strut_g′(M) descends from V_z′(x) to V_z′(y) and that V(x), V(y) map the first induced map to the second; and, for all s, x, y and A, val(height_z′(MM_z′(s, x, y, A))) ≤ₐ_v(L) val(height_z(MM_z(s, x, y, A))/unit(z)) (RestrictionSpacesOfStationsPartII §3.13).
- (c) An outcome gives the trial (z′, its pages) and, when z′ satisfies PricePage (RestrictionSpacesOfStationsPartII §3.13(c)), the factory (that trial, unit 1, the bound on the rate, PricePage) (RestrictionSpacesOfStationsPartII §3.16(a)).
- (d) If MeshSale(z, q) holds for a quote sheet q (RestrictionSpacesOfStationsPartIII §§2.9(d) and 2.11(d)) and L = SlackS_600000000, then MeshSale(z′, q).

Route of (d) (T1). z′ has the parameters of z with G replaced by L, and "wide", "bought at c" and limit(c) do not involve G (RestrictionSpacesOfStationsPartII §1.1; RestrictionSpacesOfStationsPartIII §§2.9(b) and 2.11(d)), so they are the same for z and z′. For c = ask(j) with c.x and c.y wide and A bought at c, using unit(z′) = 1: val(height_z′(MM)) ≤ₐ_v(L) val(height_z(MM)/unit(z)) ≤ₐ_(Slack_600000000) limit(c), by (b) and MeshSale(z, q). v(SlackS_600000000) is equivalent to Slack_600000000 (HyperfiniteLengthCategoriesPartII §§1.2(b) and 5.14(d)), so the two relations agree; and ≤ₐ is transitive, as max(a − c, 0) ≤ max(a − b, 0) + max(b − c, 0) and a sum of two elements ≺ 1 is ≺ 1 (HyperfiniteLengthCategoriesPartII §1.1).

*Needs:* 4.12; 5.15; GlobalAndLocalRegisters §4.12; RestrictionSpacesOfStationsPartII §§1.1, 1.4, 3.13 and 3.16; RestrictionSpacesOfStationsPartIII §§2.7, 2.9, 2.10 and 2.11; and the sections of HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII and HyperfiniteLengthCategoriesPartV that the Dependencies of this layer list for this section.

Locators: OAI26lib ER/Low/Result.lean (Ask, Outcome, Outcome.trial, Outcome.factory, Outcome.meshSale).

*Status:* definitions; (d) T1.

**Checks.**

- *The transitivity step, computed.* For a = 3, b = 1 and c = 2, max(a − c, 0) = 1 ≤ 2 + 0 = max(a − b, 0) + max(b − c, 0); the variant with |·| in place of max(·, 0) would also hold, but ≤ₐ is one-sided, and a = 1, b = 3, c = 2 has max(a − c, 0) = 0 while |a − c| = 1: the relation used is the one-sided one.

### Examples

The identity portal of an object along the tune with unit 1, total 1 and idx a one-point type, when L = G and D = C; product portals; the portals obj(U) and quo(U) of a matched pair.

### Dependencies

5.13 uses HyperfiniteLengthCategoriesPartII §§1.1 and 2.6; HyperfiniteLengthCategoriesPartIII §§1.1, 3.9, 3.12, 3.13, 4.15 and 4.16. 5.14 uses 5.13 and HyperfiniteLengthCategoriesPartIII §§3.10, 3.11, 3.12, 3.13 and 3.14. 5.15 uses 5.13, 5.14, RestrictionSpacesOfStations §§1.7 and 2.8, RestrictionSpacesOfStationsPartII §§1.4, 2.7 and 5.19; HyperfiniteLengthCategoriesPartIII §§3.9 and 3.14. 5.16 uses 4.12, 5.15, GlobalAndLocalRegisters §4.12, RestrictionSpacesOfStationsPartII §§1.1, 1.4, 3.13 and 3.16, RestrictionSpacesOfStationsPartIII §§2.7, 2.9, 2.10 and 2.11; HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6 and 5.14; HyperfiniteLengthCategoriesPartIII §3.10; HyperfiniteLengthCategoriesPartV §1.1.

## Layer 6: The rendering contract and albums

### 6.17 The rendering contract

**Statement.** For all plates z that are not plain, every scope L of the parameters of z and every ask a of (z, L): if L is a pocket scale (4.12(a)), there is an outcome o of a (5.16(b)) such that, if out(o.b) satisfies PricePage (RestrictionSpacesOfStationsPartII §3.13(c)), the factory of o (5.16(c)) has an anchorage (4.12(c)).

As that factory's scale is L, a pocket scale by hypothesis, the clause says that the chassis of out(o.b) is solvent (4.12(b)) when out(o.b) satisfies PricePage, and nothing when it does not; the outcome is not required to satisfy PricePage.

The rendering contract is a hypothesis of the family's arrangement theorem and of its closing statement (Downstream consumers). It is a hypothesis here, proved outside this roadmap: its term is the declaration luxury of OAI26lib ER/Desk/Premium.lean. No route is given here.

Comparison: OAI26BSD Theorem 3.75 "Optimization along increasing paths" (p. 96), with Definitions 3.74, 3.76–3.78 (5.15) and 3.79 "Degree envelope" (p. 100). (1) The manuscript gives a weak curve at F satisfying condition Q, its cold category coarsened from the category of presented objects (5.15), which has a faithful exact functor to the coarsened category of time-indexed families; the contract gives new plates over L with pages, a render, a grid action, a matched menu keeping good cuts, boundedness, totality, struts and a solvent chassis. (2) The degree envelope, a maximum over paths of a mean degree less a Lipschitz penalty, has no counterpart; where the manuscript compares the new degrees of subobjects with the old ones (Theorem 3.75(3)), the contract has the clause of 5.16(b) on the heights of MM. (3) The manuscript's hypotheses (token levels, Base predicates, rewards) are replaced by the ask. (4) The manuscript's scales F ≪ G ≪ T ≪ H with power gaps (§3.7.3.2, p. 94), from a curve at H to one at F, stand against h < L < G with L a pocket scale, from plates over G to plates over L.

*Needs:* 4.12; 5.16; RestrictionSpacesOfStationsPartII §3.13.

Locators: OAI26lib ER/Desk/Luxury.lean (Luxury, the statement); its term luxury, ER/Desk/Premium.lean.

*Status:* the statement; proved outside this roadmap (above).

**Checks.**

- *The clause is conditional.* An outcome whose plates fail PricePage satisfies the conclusion with nothing more; the stronger reading "the factory of o exists and is anchored" would need PricePage, which no field of an outcome provides (5.16(c) builds the factory from a proof of PricePage).

### 6.18 Albums

Let z be a station (4.12(c)) with grid action g, and p a concert (ExtractionOfGaussianFlags §2.9(b)) on the internal type I. An *album* of z for p consists of: a book of p on the unit section V(1) of z (ExtractionOfGaussianFlags §2.9(b)); a legal family side(v, l, a) of cold zones of the lane wire lw(z), indexed by the temperatures v on I, the lanes l of lanes slots on I (ExtractionOfGaussianFlags §2.6; lanes = Slack_690000000) and a ∈ ℝˢ; such that every side(v, l, a) is a good cut of z for g (RestrictionSpacesOfStationsPartIII §2.11(a)), and restrict(side(v, l, a), 1) is the cut at a of the book's flag at (v, l) (RestrictionSpacesOfStationsPartIII §2.10).

Comparison: OAI26BSD Definitions 3.63 "Ray certificate on a lane" and 3.64 "Matching on a register" (p. 87): the certificate's tail cuts give degree-zero cuts on every section, of length the width times the mean length of the letters. An album has no register: it has one good cut of the lane wire per (v, l, a), restricting to the cut at width 1, with dim restrict(U, x) = mass(U)·res x.

*Needs:* 4.12; ExtractionOfGaussianFlags §§2.6 and 2.9; RestrictionSpacesOfStationsPartIII §§2.10 and 2.11.

Locators: OAI26lib ER/Desk/Album.lean (Album).

*Status:* definition.

**Checks.**

- *Masses are the book's dimensions.* mass(side(v, l, a)) = dim restrict(side(v, l, a), 1) (RestrictionSpacesOfStationsPartIII §2.10) is the dimension of the book's cut at a; the good-cut clause (5) then gives dim restrict(side(v, l, a), x) = mass·res x for every width x, so a side that agreed with the book at width 1 but had the wrong dimension at width 2 is excluded.

### Examples

The contract applied at L = SlackS_600000000, where an outcome passes mesh sales to its plates (5.16(d)); an album, whose sides are the good cuts the family's later parts plan to read the books through.

### Dependencies

6.17 uses 4.12, 5.16 and RestrictionSpacesOfStationsPartII §3.13. 6.18 uses 4.12, ExtractionOfGaussianFlags §§2.6 and 2.9 and RestrictionSpacesOfStationsPartIII §§2.10 and 2.11.

## Downstream consumers

The later parts of the family are planned roadmaps, each of which plans to cite this roadmap by its short references (Conventions):

- RestrictionToSynchronizedIntervalsPartII plans to use stations (4.12), renders (5.15), the rendering contract (6.17) and albums (6.18), and to state the arrangement theorem with the contract as a hypothesis.
- RestrictionToSynchronizedIntervalsPartIII plans to use pocket scales (4.12(a)); RestrictionToSynchronizedIntervalsPartIV plans to use 4.12 and 4.12(a); RestrictionToSynchronizedIntervalsPartVI plans to use rolls and free bars on products (4.11, 4.11(b)).
- RestrictionToSynchronizedIntervalsPartVIII plans to use 4.12(a), 4.12(c), 5.13(c)–(d), 5.15(a), 5.15(c), 5.16(a), (b), (d), 6.17 and 6.18, and to prove the arrangement theorem and the closing statement from five hypotheses, the rendering contract among them; it also plans the soundness of the rolling, the third of the three statements that head the family.
- Every part of the family, RestrictionToSynchronizedIntervalsPartV and RestrictionToSynchronizedIntervalsPartVII included, names the rendering contract (6.17) as a hypothesis of the family's headlines.
- InternalWeakCurves plans to use 3.7(a); InternalWeakCurvesPartII plans to use 3.7(a), 4.11, 4.11(a), (b), 4.12, 4.12(b) and (c).
- ZerosOfEllipticLFunctions and RankAndOrderOfVanishing apply the family's arrangement theorem and closing statement, and TateShafarevichFiniteness assembles a variant from the family's lemmas; those three are named for the end goal only.

## Scope and ownership

This roadmap owns Layers 0–6 above: best points, stable updates and cone losses over an ordered field; clubs, guards, guarded spaces and isomorphisms of arena objects; three-point weights, losses, tariffs, box stock and proximal points in arenas; repairs, mass floors, minted tuples and flags on a grain, and box stock of views; rolls and free bars on hyperfinite products; pocket scales, solvent chassis, anchorages and stations; tunes, portals, product, sub- and quotient portals, scopes, kit parts, renders, asks and outcomes; the rendering contract as a statement; and albums.

It leaves to named roadmaps, and cites:

- pair-law cones, arenas, covered families, the geometry of an arena and views to HyperfiniteLengthCategoriesPartVI (§§0.17–0.20, 1.1–1.3, 2.5–2.7, 3.9); the universe, legality and extension of sequences to HyperfiniteLengthCategories; scales, residue fields and the named sequences to HyperfiniteLengthCategoriesPartII; length categories, subobjects, maps, quotients and hyperfinite products to HyperfiniteLengthCategoriesPartIII; grains, flags, span, pulses, cross, lift, over, leak and fitting to HyperfiniteLengthCategoriesPartIV; rewards, penalties, rich families, token mints, wealth and full stock to HyperfiniteLengthCategoriesPartV;
- temperatures, lanes, concerts, books, cells, picks, rounding and meshes to ExtractionOfGaussianFlags; station parameters, rolling actions and free bars to RestrictionSpacesOfStations; motors, chassis, sheets, printings, plates, MM, PricePage, pages, trials, factories and onDouble to RestrictionSpacesOfStationsPartII; grid actions, quote sheets, restrict, good cuts, totality, boundedness and mesh sales to RestrictionSpacesOfStationsPartIII; compilers and compiler pairings to GlobalAndLocalRegisters;
- submodularity and the uncrossing of minimisers to Tau Ceti and GraphConnectivityAndFlows §4.1; barycentres and minimisers in real CAT(0) spaces to CATZeroSpaces §§3.2 and 3.4; proximal maps in Hilbert spaces to FirstOrderOptimization §3.2, compared only.

It adds two sections to roadmaps on main, listed under the supplier contracts below: CATZeroSpaces §3.5 (penalised barycentres with values in an ordered field), at the end of its Layer 3, after the section on barycentres; and GraphConnectivityAndFlows §4.5 (monotone minimisers), at the end of its Layer 4. Both are general: the first is stated for every linearly ordered field, pseudometric with CAT(0) points, convex penalty and finite weights, the second for every lattice, preordered parameter set and ordered cancellative commutative monoid. The route of the first derives Reshetnyak's inequality for such pseudometrics from the CAT(0) inequality at their points and the triangle inequality, as the route of CATZeroSpaces §1.3 does with geodesic segments.

The pair-law cone and its joint law are HyperfiniteLengthCategoriesPartVI's (§0.17); the companion Lean file restates them as `PairLawCone` and `JointLaw`, with its derived operations, only to state the headlines of Layer 0, and they keep that owner.

This roadmap does not prove the rendering contract (6.17), and it does not treat the manuscript's presented objects or degree envelope, which 5.15 and 6.17 compare with.

## Exact supplier contracts

### From Mathlib

- `Convexity.StdSimplex` (Mathlib/Geometry/Convex/ConvexSpace/Defs.lean): the finitely supported weights ≥ 0 of total 1 on a type; on Pin, the triples of 2.3.
- `le_of_forall_pos_le_add` (the additive form of `le_of_forall_one_lt_le_mul`, Mathlib/Algebra/Order/Monoid/Unbundled/ExistsOfLE.lean): in a densely and linearly ordered additive monoid with the existence of differences, a ≤ b + ε for every ε > 0 gives a ≤ b; used for the lemma of 0.21.
- `IsometryEquiv.toRealLinearIsometryEquivOfMapZero` (Mathlib/Analysis/Normed/Affine/MazurUlam.lean): compared in 0.19 only.

### From Tau Ceti

- `TauCeti.IsSubmodular` (TauCeti/Order/Lattice/Submodular.lean): f(a ⊔ b) + f(a ⊓ b) ≤ f(a) + f(b) for f : L → K with `[Add K] [LE K]`; the submodular clause of 0.20 and 2.4.
- `TauCeti.IsSubmodular.isMinOn_sup_inf` and `TauCeti.IsSubmodular.isSublattice_minimizers` (same file): uncrossing of minimisers over two constraint sets, and the sublattice of minimisers; the route of GraphConnectivityAndFlows §4.5 below.
- `TauCeti.moreauYosidaResolvent` (TauCeti/Analysis/GradientFlow/MoreauYosida/Basic.lean), `TauCeti.PenalizedConvex.apply_add_le_of_mem_moreauYosidaResolvent` and `TauCeti.PenalizedConvex.subsingleton_moreauYosidaResolvent` (TauCeti/Analysis/GradientFlow/MoreauYosida/Convex.lean): compared in 0.23 and 2.5 only.

### From TauCetiRoadmap.HyperfiniteLengthCategories and its Parts II–VI

Each cited section is used at its own statement, as the layers' Dependencies list it:

- HyperfiniteLengthCategories §§2.4, 2.5, 3.8, 4.9, 4.11 and 4.13: internal types, transfer, testable types and probes, spaces, laws and legality, the closure rules of legality, extension of sequences and the testable type of hypernaturals below the horizon (§4.13(b)).
- HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6 and 5.14: the comparison relations, scales and the horizon, the residue field with val, res and √, and the sequences Slack_i, SlackS_i with the equivalence of v(SlackS_i) and Slack_i (§5.14(d)).
- HyperfiniteLengthCategoriesPartIII §§1.1, 2.4, 2.8, 3.9–3.14 and 4.15–4.17: precisions, length categories, leakage, objects, subobjects, D and hulls, descending maps and binary products, relations and graphs, maps, injective and surjective maps, quotients, hyperfinite products, block maps and the dimension of products.
- HyperfiniteLengthCategoriesPartIV §§1.1, 1.2, 1.4, 2.5, 2.6, 2.7 and 4.12: grains, flags, span, pulses, cross and lift with the formula on [a, b], over and leak_f, and fitting.
- HyperfiniteLengthCategoriesPartV §§1.1, 2.5, 2.7, 2.8, 3.11–3.14 and 4.16: low scales and thin elements, rewards, penalties and two-way families with their arithmetic, kernels and petit families, rich spaces, token mints, minted, stocked and penalty-like families, wealth and full stock, and rich flags.
- HyperfiniteLengthCategoriesPartVI §§0.17–0.20, 1.1–1.3, 2.5, 2.6 and 3.9: pair-law cones over an ordered field with their joint calculus, identities, metric geometry (the four-point estimate, the CAT(0) inequality, sorting) and hinge functionals; arenas, derived operations and covered families; the geometry of an arena; and the arena of views with projection.

### From TauCetiRoadmap.ExtractionOfGaussianFlags

- §2.6: temperatures on I and the lanes of n slots on I, which index ray certificates; the constant lanes = Slack_690000000 of its Conventions.
- §2.9(b): concerts and their books on an object.
- §3.10(a)–(d): cells, masses, cross over cells, steps, picks, rounding and its bounds for grains fine at d, and meshes with mesh(a, b, d).

### From TauCetiRoadmap.RestrictionSpacesOfStations

- §1.7: station parameters, with scales ⊥ < u < r < h < G ≤ sharp and the fitting conditions.
- §2.8(a)–(e): rolling actions ρ_t, ρ_t⁻¹, Im_t and Ker_t, their Galois connection and their commutation with maps.
- §2.9: depth and free bars Free(U, B, m), with the classical half.

### From TauCetiRoadmap.RestrictionSpacesOfStationsPartII

- §1.1: widths and wide elements. §1.4(a)–(b): motors, chassis, height, red₂, rate and unit; liners, sheets, plain sheets, V(x), V₂(x, p), film(x, p), Vy(x, p) and proj(x, p). §2.7: printings and plates, with the operations listed in 5.15(c). §3.13: MM and PricePage. §3.16(a): Pages, trials and factories. §5.19(b): onDouble.

### From TauCetiRoadmap.RestrictionSpacesOfStationsPartIII

- §2.7(a), (c): grid matrices and grid actions. §2.9(b), (d): quotes bought at c and quote sheets. §2.10: restrict and mass. §2.11(a)–(d): GoodCut, Total, Bounded, limit and MeshSale.

### From TauCetiRoadmap.GlobalAndLocalRegisters

- §4.12(d), (f): cold compilers with their element A, and compiler pairings for (C, H, red, ht).

### From TauCetiRoadmap.CATZeroSpaces

- §§3.2 and 3.4: the variance inequality and the Lipschitz bound of barycentres in real CAT(0) spaces, compared in 0.23, 2.5 and 2.6.
- §3.5 *Penalised barycentres with values in an ordered field*, a section this roadmap adds at the end of CATZeroSpaces Layer 3. Used in 0.23(b), for a linearly ordered field K, a K-valued pseudometric d with points p_t(x, y) satisfying d(z, p_t(x, y))² ≤ (1 − t)d(z, x)² + t·d(z, y)² − t(1 − t)d(x, y)² for all z and t ∈ [0, 1], a map L : X → K convex along these points, weights w_1, …, w_n ≥ 0 of sum W and G_x(y) = L(y) + ½Σ_i w_i d(y, x_i)²: by its first statement, a minimiser b of G_x has G_x(b) + (W/2)d(y, b)² ≤ G_x(y) for every y, and for W > 0 two minimisers are at distance 0; by its second, minimisers b of G_x and b′ of G_x′ satisfy W·d(b, b′) ≤ Σ_i w_i d(x_i, x′_i).

### From TauCetiRoadmap.GraphConnectivityAndFlows

- §4.1: submodular functions on lattices (`TauCeti.IsSubmodular`) and the sublattice of minimisers.
- §4.5 *Monotone minimizers*, a section this roadmap adds at the end of GraphConnectivityAndFlows Layer 4. Used in 0.23(c), for a lattice L, a preordered set Θ, an ordered cancellative commutative monoid K and f : L × Θ → K with f(a ⊓ b, θ) + f(a ⊔ b, θ′) ≤ f(a, θ) + f(b, θ′) for all a, b and θ ≤ θ′: if a minimises f(·, θ), b minimises f(·, θ′) and θ ≤ θ′, then a ⊓ b minimises f(·, θ) and a ⊔ b minimises f(·, θ′); if moreover a is the only minimiser of f(·, θ), then a ≤ b.

### From TauCetiRoadmap.FirstOrderOptimization

- §3.2: the proximal map of a convex function on a Hilbert space; compared in 2.5 only.

## References

- [OAI26BSD] OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, OpenAI Math Release preprint, December 19, 2026 edition, repository openai/math at commit 25d68c0 (machine-written, not refereed): Definitions 3.58 and 3.59 (pp. 74–75), §3.6.2.5 (p. 81), Definitions 3.63 and 3.64 (p. 87), 3.69 (p. 91), 3.71 (p. 92), §3.7.3.2 (p. 94), Definition 3.74 (p. 95), Theorem 3.75 (p. 96), Definitions 3.76 (p. 97), 3.77 and 3.78 (p. 98) and 3.79 (p. 100).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI/NumberTheory, commit 25d68c0 (Lean 4 with Mathlib; machine-written, not refereed): the files named in the Locators of each section.
