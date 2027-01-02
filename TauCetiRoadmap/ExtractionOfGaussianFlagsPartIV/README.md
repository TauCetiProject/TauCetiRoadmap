# Roadmap: extraction of Gaussian flags, part IV

**Summary.** This roadmap serves three arithmetic results, which the source collection's formal proofs reach from named inputs: for elliptic curves over ℚ, every zero of the completed L-function lies on the central line Re s = 1 (ZerosOfEllipticLFunctions) and the rank equals the order of vanishing of the L-function at s = 1 (RankAndOrderOfVanishing); and abelian varieties over number fields have finite Tate–Shafarevich groups (TateShafarevichFiniteness). All three pass through one refinement step, the vertical flux reduction of VerticalFluxReductionPartIII, which takes the extraction theorem for Gaussian flags as an input; ExtractionOfGaussianFlags states that theorem, ExtractionOfGaussianFlagsPartVI proves it by composing two halves, and this roadmap proves the first half.

It works at a scale G, in a length category at G with residue field R_G, and its objects are families of flags of one object indexed by masks (internal finite sets of columns) and by tapes (bit matrices with those columns). ExtractionOfGaussianFlagsPartIII produces a *raw cube*: such a family within [0, 1] with a definite signal on singletons, linear growth in the mask, and small energies, permutation defects and rectangle gaps. This roadmap turns it into a *located cube*, whose existence ExtractionOfGaussianFlags calls Produces. Its headline theorems:

- *Producing located cubes.* If ledgerD ≤ G, an object V has the gossip property of ExtractionOfGaussianFlagsPartII and V has no port (dim V = 1, id + id injective on V, and a clock at G of size equivalent to v(ledgerD) at which no net of the port's sizes expands on V), then for every type U small at locTier and every menu of permutations on U of locTier-moderate size, some stack of V carries a located cube on U with rows of size at most rowCap.
- *The first half of the extraction theorem.* An object equipped for a recipient and without a port has the three fields of ExtractionOfGaussianFlags: Produces, Writes and Carries.
- *The lattice form of Fano's theorem, read through a quotient.* For an object V on which id + id is injective, the lattice of subobjects satisfies the Fano inequality and its dual; so does the modular quotient of the arrays of cuts of a family of flags by negligible mean leakage, which is the quotient of a lattice by an isotone valuation with values in an ordered abelian group modulo a convex subgroup.
- *A stop lemma.* Let L be a modular lattice with ⊥ satisfying the Fano inequality for all quadruples, and Φ(w, t) ∈ L, for maps w : Bool³ → Bool and t in a linearly ordered field, antitone in t. If Φ(x ⊕ y, t) ≤ Φ(x, s) ⊔ Φ(y, s) whenever (x, y, z) is injective on Bool³, s ≥ 1/10 and t ≥ 2s + 1/20, and Φ(x, 1/10) ⊓ (Φ(y, 1/10) ⊔ Φ(z, 1/10)) = ⊥ for every such (x, y, z), then Φ(a ⊕ b ⊕ c, 8/10) = ⊥, a, b, c being the coordinates.

HyperfiniteLengthCategories and its Parts II, III, IV and VI supply the framework, from internal types to flags, sectors and shifted bins. ExtractionOfGaussianFlagsPartIII supplies the raw cube theorem; ExtractionOfGaussianFlags supplies stacks, equipment, located cubes and the fields; ExtractionOfGaussianFlagsPartII supplies gossip, Writes and Carries. ProjectiveConfigurationTheorems states the lattice form of Fano's theorem, of which the Fano inequality for subobjects is a case, and the quotient of a lattice by a valuation extends the real case that ContinuousRankLatticesAndFiltrationsPartIII treats.

## How to read the build

Below, Layer 0 states two general facts that need no hyperfinite framework: the quotient of a lattice by an isotone valuation with values in a linearly ordered abelian group modulo a convex subgroup, and the stop lemma over a linearly ordered field. Layer 1 measures the cost of grading two flags by the shifted bins of a third. Layer 2 defines boards and their surface, smoothness, loudness and grounding conditions, chooses a mask and a radius from a raw cube by maximising a weighted echo, rescales the cube at that radius, and bundles columns by grids into a board on a stack (the bundle theorem). Layer 3 grades a board by the flag of its empty mask and proves the grounding theorem. Layer 4 proves that doubling passes to stacks and quotients, that subobject lattices then satisfy the Fano inequality, builds the modular quotient of cut arrays and its marks, proves the stop lemma for the Boolean forms on three bits, and derives the pivot theorem: on a grounded loud board two overlapping columns cannot be quiet. Layer 5 chooses a sector at a pivot cut, samples and stacks the sectors, resets the empty mask and locates the cube, and proves Produces. Layer 6 assembles the first half.

## Conventions

- **Numbering.** The family numbers the sections of this roadmap §1–§20, with clause letters, and some of the roadmaps that use it cite it in that numbering. Section k of that numbering is section L.k here, L being its layer, and every clause letter is kept: §12(a) is 4.12(a), §19(b) is 5.19(b).

  | Cited as | Here | Subject |
  | --- | --- | --- |
  | §1 | 1.1 | bends; the grading bill and the averaged loss of shifted bins |
  | §§2–7 | 2.2–2.7 | boards; a fast power; the choice of a mask and a radius; the zoom; grids and dragged families; the bundle theorem |
  | §§8–10 | 3.8–3.10 | the grading bill of a board, the brake and the choice of bins; floats and nests; the grounding theorem |
  | §§11–14 | 4.11–4.14 | doubling and the Fano inequality; cut arrays up to small leakage; the stop lemma for forms on three bits; the pivot theorem |
  | §§15–19 | 5.15–5.19 | sides, splices and rolls; the pivot sector; sampling and stacking; the reset and locating; producing located cubes |
  | §20 | 6.20 | the first half of the extraction theorem |
  | — | 0.21, 0.22 | the quotient of a lattice by an isotone valuation modulo a convex subgroup; the stop lemma over an ordered field |

  "The addition written in §12", as the family cites the quotient of cut arrays, is 0.21, of which 4.12(a) is a case.
- **The other parts.** The suppliers of the family are cited in the same form: a citation L.k(x) means the section their short reference numbers k, with its clause, L being the layer that holds it. The sections cited here lie as follows. For HyperfiniteLengthCategories, Layer 1 holds §§1–3, Layer 2 §§4–5, Layer 3 §§6–8 and Layer 4 §§9–13; for HyperfiniteLengthCategoriesPartII, Layer 1 holds §§1, 2 and 4, Layer 2 §§5–7, Layer 3 §§8–9, Layer 4 §§10–13 and Layer 5 §14; for HyperfiniteLengthCategoriesPartIII, Layer 2 holds §§4–8, Layer 3 §§9–14 and Layer 4 §§15–17, and its section 0.21 of Layer 0 is the reading in an ordered abelian group of the relative-rank laws of ContinuousRankLatticesAndFiltrationsPartIII; for HyperfiniteLengthCategoriesPartIV, Layer 1 holds §§1–4, Layer 2 §§5–7 and Layer 3 §§8–11; for HyperfiniteLengthCategoriesPartVI, Layer 2 holds §§5–7, Layer 3 §§8–10 and Layer 4 §§11–16; for SamplingFromExpandingNets, Layer 1 holds §§1–7; for ExtractionOfGaussianFlags, Layer 1 holds §§1–2, Layer 2 §§3–9 and Layer 3 §§10–14; for ExtractionOfGaussianFlagsPartII, Layer 1 holds §§1–2, Layer 2 §§3–8, Layer 3 §§9–11, Layer 4 §§12–15 and Layer 5 §§16–26; for ExtractionOfGaussianFlagsPartIII, Layer 1 holds §§1–8 and Layer 2 §§9–17. So the raw cube theorem, §17(c) of the third part, is ExtractionOfGaussianFlagsPartIII §2.17(c), and the statements of the halves, §7 of the first part, are ExtractionOfGaussianFlags §2.7.
- **Standing data.** G is a scale with residue field R_G, val : R_G → ℝˢ and res : ℝˢ → R_G (HyperfiniteLengthCategoriesPartII §2.6); C is a length category at G (HyperfiniteLengthCategoriesPartIII §2.4) and O, V, W are objects of C. Families of flags, of subobjects and of sectors are legal, and averages avg are residue averages over testable nonempty types (HyperfiniteLengthCategoriesPartII §4.12(d)), unless said. For subobjects U, W of V, lk(U, W) = dim U − dim(U ⊓ W) is the leakage of subobjects of HyperfiniteLengthCategoriesPartIII §3.9(c), equal to that of their zones (HyperfiniteLengthCategoriesPartIII §2.7), which that roadmap writes D; the letter D is kept for the mean square of ExtractionOfGaussianFlagsPartIII.
- **Mean squares.** For families x, y, z, w of flags of V over a testable nonempty type: D(x, y) = avg_i d(x_i, y_i)²; the energy of a permutation h of the index type is E_x(h) = D(x, x∘h); Γ(x, y, z, w) = avg_i quadGap(x_i, y_i, z_i, w_i) ≥ 0. These and the inequalities D(x, z) ≤ 2D(x, y) + 2D(y, z) and, for t > 0, |D(x, y) − D(z, w)| ≤ (D(x, y) + D(z, w))/t + t(D(x, z) + D(y, w)) are those of ExtractionOfGaussianFlagsPartIII (its Conventions and §2.10). For averaged excess, ex(X, Y, r) = avg_i excess(X_i, Y_i, r).
- **Smallness against a reference.** For m > 0 in R_G and a scale T, x ∈ R_G is *T-small against m* if val(x/m) is T-tiny, and *T-mild against m* if val(x/m) is T-moderate. The library allows m = 0, with x/0 = 0, so that every x is then small; the statements here keep m > 0 where it is a hypothesis.
- **Sizes.** The constants are those of HyperfiniteLengthCategoriesPartII §5.14 (Q_i, QS_i = of(Q_i), Slack_i, SlackS_i, idx) and of the Conventions of ExtractionOfGaussianFlags and ExtractionOfGaussianFlagsPartIII:

  | Name | Value |
  | --- | --- |
  | pebble, locPrice, locTier | QS_5, QS_100, QS_509999900 |
  | beach, wave, water, ledgerD | QS_509999930, QS_509999960, QS_509999990, QS_510000000 |
  | grain, strip | 1/Q_509999970, 1/1000 |
  | β, cols, short | Slack_700000000 ∈ ℕˢ, β^100, β³ |
  | extent, Sheet, Reed | Slack_700000001·β² ∈ ℕˢ, [extent], Row × Sheet |
  | rowCap | Slack_695000000 |

  Row is the row type of ExtractionOfGaussianFlagsPartIII §1.1, with |Row|ₕ = 2^60·cols^15. Three facts are used throughout, with the clause of HyperfiniteLengthCategoriesPartII §5.14 behind each.
  - (S1) For standard i < j, Q_j exceeds every standard power of Q_i, and v(QS_i) is equivalent to Q_i (HyperfiniteLengthCategoriesPartII §5.14(b)–(c)). Hence pebble < locPrice < locTier < beach < wave < water < ledgerD; a QS_j-tiny element is QS_i-tiny, a QS_i-moderate one is QS_j-moderate, and 1/Q_j is QS_i-tiny.
  - (S2) Q_509999999^n < Slack_i ≤ Slack_0 = Q_510000000, and Slack_j^n < Slack_i for i < j, n standard (HyperfiniteLengthCategoriesPartII §5.14(d)). Hence β and Slack_700000001 are ledgerD-moderate and exceed every water-moderate quantity, and Slack_700000001·q ≤ β for every locTier-moderate q.
  - (S3) A type small at locTier (HyperfiniteLengthCategoriesPartII §2.7(d): an internally finite type I with |I|ₕ locTier-moderate) is small at SlackS_700000000, hence at G whenever ledgerD ≤ G, and its masks have locTier-moderate cardinality.
- **Notation.** One symbol names one object here. Where the collection's library uses one word for several objects, this roadmap writes:

  | Library | Here |
  | --- | --- |
  | Fish.loss (mean leakage of two cut arrays) | Lk(a, b) |
  | the pier's two-point set pair | duo |
  | gain (§4), mass (§4) | κ = 1/amp, ϖ = κ_R²·echo(S, n) with κ_R = res κ |
  | the forms a, b, c, d, e, f, g on three bits | e₁, e₂, e₃, e₂₃, e₁₃, e₁₂, e₁₂₃ |
  | the antitone family C(w, t) of the stop lemma; the constant C of §4 | Φ(w, t); c₀ = 1.28·10^14 |
  | the row bijection of a grid | ι |
  | the value group Γ of the relative-rank laws (HyperfiniteLengthCategoriesPartIII §0.21), in 0.21 | Λ |

  Letters, in every section: g is a system of bins, f a menu of permutations of packets on columns, φ a file, σ a permutation of packets, π an internal permutation of a column type, p a shift of bins, q an internal permutation of tapes, ψ a pier, s a mask, t a sector or a real threshold, T a scale.

  Between numbers, ≼ without a subscript is the comparison ≼_2 of HyperfiniteLengthCategoriesPartII §1.1: x ≼ y when |x| ≤ 2ⁿ·|y| for a standard n, so that a standard constant factor is absorbed (2.4(c), 2.5(a)); with a subscript, ≼_v(T) is the same comparison at v(T) (2.2). Between elements of a lattice, ≼ is the preorder defined in 0.21, and between cut arrays the one defined in 4.12.
- **Words with other meanings.** The constant grain = 1/Q_509999970 is a number, not a grain of HyperfiniteLengthCategoriesPartIV §1.1. A board here (2.2) is a family of flags, not the column layout of ExtractionOfGaussianFlagsPartIII §2.11. mark(X, t) (4.12) is an element of a lattice, not the marking of a subobject by a frame in HyperfiniteLengthCategoriesPartIV §3.8, nor the marks of SamplingFromExpandingNets §2.12 (antitone families of subobjects indexed by ℕˢ, with a denominator). A sector (HyperfiniteLengthCategoriesPartVI §4.14) is a pair lo ≤ hi of subobjects; the manuscript's "sector" (OAI26TSF Definition 13.13, p. 365) is an interval with parameters and a weight. pair(X, Y) is always the pairing of flags (HyperfiniteLengthCategoriesPartIV §3.10).
- **Conventions with witnesses.**
  - *Excess decreases in its radius and is the squared distance at 0.* For flags X = const_1 and Y = 0 on an object of dimension 1, at an atom u = 1: ex(X, Y, 1/2) = max(1 − 1/2, 0)² + max(−1 − 1/2, 0)² = 1/4, ex(X, Y, −1/2) = (3/2)² = 9/4 and ex(X, Y, 0) = 1 = d(X, Y)². Defined with tail(·, ·, r) in place of tail(·, ·, −r), the two values would be exchanged and the function would increase with r.
  - *A mark lies below ⊥ when the flags are mostly inside (−t, t).* For dim V = 1, m = 1 and the constant family X = const_(1/2), mark(X, 1) ≤ ⊥ (the cut at 1 is ⊥ and the cut at −1 is ⊤), while mark(X, 1/4) is not ≤ ⊥ (the cut at 1/4 is ⊤, of dimension 1).
  - *Radii are normalised by Q_0.* toe(r) = min(1, val r)/Q_0, so for r > 0, as in a raw cube, radius(r, 1) = toe(r) ≤ 1/Q_0 is infinitesimal, and radius(r, n) = 1 as soon as toe(r)·flex(n) ≥ 1.
- **Sources and statuses.** OAI26TSF is the manuscript, cited by printed number, paragraph title and page. OAI26lib is its formal library at commit 25d68c0; its locators are files under lean/OAI/NumberTheory/EllipticRank/XTR with declaration names in plain type, which are the library's names, not Lean names of this roadmap. Both texts are machine-written and unrefereed. Every section 1.1–6.20 is T1: the route written is complete from Mathlib, the cited sections and earlier sections, its numerical inequalities included; the library closes its size conditions by growth tactics and transfer that display no inequality, and the routes here write each inequality out with its constants through (S1)–(S3). Every numbered statement of 1.1–6.20 has a declaration with a closed term at its locator: it is proved in the collection's Lean development. The general statements 0.21 and 0.22, and the lattice form of Fano's theorem that 4.11 takes from ProjectiveConfigurationTheorems §1.4, have their own routes, written out; the library has only the cases stated in 4.11(b), 4.12(a) and 4.13(b).
- **Formal statements.** The carriers of 1.1–6.20 (internal types and legality, scales and R_G, length categories, flags, sectors and bins) are those of HyperfiniteLengthCategories and its Parts II, III, IV and VI and are in neither pinned library, and the located cubes, stacks, equipment and fields are those of ExtractionOfGaussianFlags. The headlines that need none of them are 0.21 and 0.22: the companion Lean file states them against the pinned Mathlib and Tau Ceti, as `exists_valuationQuotient` and `stop_of_fano` (with the cube `Trio` of three bits and the predicate `IsFormBasis`), and the lattice form of Fano's theorem, ProjectiveConfigurationTheorems §1.4, has its signature in the companion file of that roadmap. 4.13(a) and the finite forms behind 2.2(c), 2.3, 2.6(a), 4.13(c) and 5.15(b) follow from the libraries by short computations and are targets of this README only. The module docstring names 5.19(b) and 6.20 as the headlines that are not statable at the pins, their carriers being those of the suppliers named above.

## Layer 0: Valuation quotients of lattices and a stop lemma over an ordered field

Two general statements, about lattices alone, that the hyperfinite sections of Layer 4 read in special cases.

### 0.21 The quotient of a lattice by an isotone valuation modulo a convex subgroup

Let L be a lattice, Λ a linearly ordered abelian group (Mathlib `LinearOrder`, `AddCommGroup`, `IsOrderedAddMonoid`), N a convex subgroup of Λ (a subgroup containing every x with 0 ≤ x ≤ n for some n ∈ N, equivalently an additive subgroup whose carrier is order-connected, Mathlib `AddSubgroup` and `Set.OrdConnected`, of which Tau Ceti `TauCeti.ConvexSubgroup` is the multiplicative form; N = 0 is allowed) and val : L → Λ a function with the modular law (V1) val(a ⊔ b) + val(a ⊓ b) = val(a) + val(b) and monotonicity (V2). Put rel(a, b) = val(a) − val(a ⊓ b) and write a ≼ b when rel(a, b) ∈ N.

- (i) ≼ is a preorder containing ≤; if a ≼ a′ and b ≼ b′, then a ⊔ b ≼ a′ ⊔ b′ and a ⊓ b ≼ a′ ⊓ b′.
- (ii) Let L_N be the quotient of L by the equivalence a ≼ b ≼ a, ordered by ≼ (Mathlib `Antisymmetrization` of the preorder ≼), and q : L → L_N the quotient map. Then L_N is a lattice whose join and meet are the classes of ⊔ and ⊓, and q is a surjective lattice homomorphism. Hence every inequality between lattice terms that holds in L for all arguments holds in L_N, and q carries a least or greatest element of L to one of L_N. Moreover q(a) ≤ q(b) if and only if rel(a, b) ∈ N, and q(a) = q(b) if and only if val(a ⊔ b) − val(a ⊓ b) ∈ N.
- (iii) Λ/N is a linearly ordered abelian group, and val induces v̄ : L_N → Λ/N with v̄∘q equal to val followed by the quotient map. v̄ satisfies (V1) and is strictly increasing, and L_N is a modular lattice. Read in Λ, strict increase says: if q(a) < q(b), then val(b) − val(a) is positive and does not lie in N.

Lean: `exists_valuationQuotient` states (ii), the strict increase of (iii) read in Λ, and the modularity of L_N, as the existence of a modular lattice Q with a surjective lattice homomorphism q : L → Q with these properties; such a pair is L_N with its quotient map, up to a unique isomorphism.

For Λ = ℝ and N = 0 this is ContinuousRankLatticesAndFiltrationsPartIII §3.3(a)–(c) without its clauses on the metric and on completeness. This section belongs in ContinuousRankLatticesAndFiltrationsPartIII Layer 3 (positive valuations and metric lattices), after ContinuousRankLatticesAndFiltrationsPartIII §3.3, which treats the metric lattice of an isotone valuation.

Route. Read in Λ (HyperfiniteLengthCategoriesPartIII §0.21), ContinuousRankLatticesAndFiltrationsPartIII §2.1(b), (c), (d) and (h) give rel ≥ 0, rel(a, b) = 0 for a ≤ b, val(a) − val(b) = rel(a, b) − rel(b, a), rel(a, c) ≤ rel(a, b) + rel(b, c), and rel(a ⊓ a′, b ⊓ b′) + rel(a ⊔ a′, b ⊔ b′) ≤ rel(a, b) + rel(a′, b′). (i) Reflexivity and ≤ ⊆ ≼ from rel(a, b) = 0 for a ≤ b; transitivity, because 0 ≤ rel(a, c) ≤ rel(a, b) + rel(b, c) ∈ N and N is convex; monotonicity of ⊔ and ⊓, because each of the two terms on the left of the last inequality is ≥ 0 and at most the right side, which lies in N. (ii) a ≼ a ⊔ b and b ≼ a ⊔ b, and a ≼ c, b ≼ c give a ⊔ b ≼ c ⊔ c = c by (i): the class of a ⊔ b is the least upper bound of the classes; dually for ⊓. q preserves ⊔ and ⊓ by construction, so it carries terms to terms and preserves inequalities. val(a ⊔ b) − val(a ⊓ b) = rel(a, b) + rel(b, a) by (V1), and a sum of two elements ≥ 0 lies in the convex N exactly when both do. (iii) Λ/N is linearly ordered because N is convex (Tau Ceti `TauCeti.ConvexSubgroup.quotientLinearOrder` and `TauCeti.ConvexSubgroup.quotientIsOrderedMonoid`, through Mathlib `Multiplicative`). If q(a) = q(b), then val(a) − val(b) = rel(a, b) − rel(b, a) ∈ N, so v̄ is well defined; (V1) passes to classes through q. If q(a) ≤ q(b), then val(a) ≤ val(b) + rel(a, b), so v̄ is increasing. If moreover v̄(q b) ≤ v̄(q a), say val(b) ≤ val(a) + n with n ∈ N, then 0 ≤ rel(b, a) = rel(a, b) + val(b) − val(a) ≤ rel(a, b) + n ∈ N, so rel(b, a) ∈ N and q(a) = q(b): v̄ is strictly increasing. ContinuousRankLatticesAndFiltrationsPartIII §3.2, read in Λ/N by HyperfiniteLengthCategoriesPartIII §0.21, makes L_N modular.

*Needs:* ContinuousRankLatticesAndFiltrationsPartIII §§2.1, 3.1 and 3.2; Tau Ceti `TauCeti.ConvexSubgroup`, `TauCeti.ConvexSubgroup.quotientLinearOrder`, `TauCeti.ConvexSubgroup.quotientIsOrderedMonoid`; Mathlib `Multiplicative`, `Lattice`, `IsModularLattice`, `Antisymmetrization`, `AddSubgroup`, `Set.OrdConnected`, `LatticeHom`; the sections of HyperfiniteLengthCategoriesPartIII that the Dependencies of this layer list for this section.

Locators: written here with its route. OAI26lib Reef/Shoal.lean proves the case of 4.12(a) directly (Fish, Fish.loss, the Preorder instance, Fish.plus_mono, Fish.meet_mono, Shoal with its Lattice, BoundedOrder and IsModularLattice instances).

*Status:* T1.

**Checks.**

- *A non-archimedean quotient.* Take Λ = ℝ × ℝ ordered lexicographically, N = 0 × ℝ (convex: 0 ≤ (x, y) ≤ (0, n) forces x = 0), and the chain 0 < a < b with val = (0, 0), (0, 1), (1, 0). Then rel(a, 0) = (0, 1) ∈ N, so q(a) = q(0), while rel(b, a) = (1, −1) ∉ N, so q(b) ≠ q(a). L_N is the two-element chain, with v̄ = 0 and 1 in Λ/N ≅ ℝ, strictly increasing.
- *Convexity is needed for transitivity.* Take Λ = ℤ, the subgroup N = 2ℤ (not convex) and the chain 0 < a < b < c with val = 0, 1, 2, 3. Then rel(c, a) = 2 ∈ N and rel(a, b) = 0, so c ≼ a ≼ b, while rel(c, b) = 1 ∉ N: the relation is not transitive.
- *Not the comparison of values.* In the subspaces of K² with the dimension (Λ = ℤ, N = 0), two distinct lines ℓ₁, ℓ₂ have equal val but rel(ℓ₁, ℓ₂) = 1 ∉ N, so q(ℓ₁) ≠ q(ℓ₂). Identifying elements whose values differ by an element of N is not even compatible with ⊓: ℓ₁ ⊓ ℓ₁ = ℓ₁ while ℓ₁ ⊓ ℓ₂ = 0.

### 0.22 The stop lemma over an ordered field

Let Trio = Bool³ and call a map Trio → Bool a *form*. Forms x, y, z are a *basis* if p ↦ (x(p), y(p), z(p)) is injective on Trio. Write e₁, e₂, e₃ for the coordinate forms and e_S = ⊕_(i∈S) e_i for a nonempty S ⊆ {1, 2, 3}. In a lattice, Fano(X, A, B, D) is the inequality X ⊓ (A ⊔ B ⊔ D) ≤ ((X ⊔ A) ⊓ (B ⊔ D)) ⊔ ((X ⊔ B) ⊓ (D ⊔ A)) ⊔ ((X ⊔ D) ⊓ (A ⊔ B)).

Let K be a linearly ordered field (Mathlib `LinearOrder`, `Field`, `IsStrictOrderedRing`), L a modular lattice with a least element ⊥ (Mathlib `IsModularLattice`, `OrderBot`) in which Fano(X, A, B, D) holds for all X, A, B, D, and Φ : (forms) × K → L antitone in its second argument (Mathlib `Antitone`). Assume:

- (xor) Φ(w, t) ≤ Φ(x, s) ⊔ Φ(y, s) for every basis (x, y, z), w = x ⊕ y, s ≥ 1/10 and t ≥ 2s + 1/20;
- (ind) Φ(x, 1/10) ⊓ (Φ(y, 1/10) ⊔ Φ(z, 1/10)) ≤ ⊥ for every basis (x, y, z).

Then Φ(e₁₂₃, 8/10) ≤ ⊥.

Lean: `stop_of_fano`, with Trio written `Trio`, bases `IsFormBasis` and ⊕ the exclusive or of Booleans; the Fano inequality is a hypothesis on all quadruples.

Route. First, in a modular lattice with ⊥: if X ≤ A ⊔ D, D ≤ S and A ⊓ S ≤ ⊥, then (X ⊔ A) ⊓ S ≤ (D ⊔ A) ⊓ S ≤ D ⊔ (A ⊓ S) ≤ D (Mathlib `IsModularLattice.sup_inf_le_assoc_of_le`). Put l = 1/10, μ = 3/10, h = 8/10; then 2μ + 1/20 = 13/20 ≤ h and 2l + 1/20 = 1/4 ≤ μ, in every linearly ordered field. By (xor) and antitonicity, Φ(e₁₂₃, h) ≤ Φ(x, l) ⊔ Φ(y, μ) for every basis (x, y, z) with e₁₂₃ = x ⊕ y, and Φ(w, μ) ≤ Φ(x, l) ⊔ Φ(y, l) for every basis with w = x ⊕ y. The bases (e₁, e₂₃, e₂), (e₂, e₁₃, e₃), (e₃, e₁₂, e₁) give Φ(e₁₂₃, h) ≤ Φ(e₁, l) ⊔ Φ(e₂₃, μ), ≤ Φ(e₂, l) ⊔ Φ(e₁₃, μ) and ≤ Φ(e₃, l) ⊔ Φ(e₁₂, μ); the bases (e₂, e₃, e₁), (e₃, e₁, e₂), (e₁, e₂, e₃) give Φ(e₂₃, μ) ≤ Φ(e₂, l) ⊔ Φ(e₃, l) and its two rotations. So Φ(e₁₂₃, h) ≤ Φ(e₁, l) ⊔ Φ(e₂, l) ⊔ Φ(e₃, l). Fano at X = Φ(e₁₂₃, h), A, B, D = Φ(e₁, l), Φ(e₂, l), Φ(e₃, l), and the first step three times, with (ind) for (e₁, e₂, e₃), (e₂, e₃, e₁) and (e₃, e₁, e₂), give Φ(e₁₂₃, h) ≤ Φ(e₂₃, μ) ⊔ Φ(e₁₃, μ) ⊔ Φ(e₁₂, μ) ≤ Φ(e₂₃, l) ⊔ Φ(e₁₃, l), because e₁₂ = e₂₃ ⊕ e₁₃ along the basis (e₂₃, e₁₃, e₁₂₃). With Φ(e₁₂₃, h) ≤ Φ(e₁₂₃, l), (ind) for (e₁₂₃, e₂₃, e₁₃) ends the proof. Each basis named is one by a 3 × 3 determinant over 𝔽₂ equal to 1.

*Needs:* Mathlib `IsModularLattice`, `IsModularLattice.sup_inf_le_assoc_of_le`, `OrderBot`, `Antitone`, `LinearOrder`, `Field`, `IsStrictOrderedRing`.

Locators: written here. OAI26lib Reef/Trio.lean (Trio, Form, basis, slice, stop) proves the case K = ℝˢ, which is 4.13(b).

*Status:* T1.

**Checks.**

- *The Fano hypothesis cannot be dropped.* In the lattice of 𝔽₂-subspaces of the space 𝔽₂^Trio of all forms (modular, with ⊥ = 0), put Φ(w, t) = 𝔽₂·w for every form w and every t (constant in t, so antitone). (xor) holds: x ⊕ y lies in the span of x and y. (ind) holds: for a basis (x, y, z), every nonzero 𝔽₂-combination of x, y, z is the composite of a nonzero linear form on Bool³ with a bijection, hence nonzero, so 𝔽₂x meets 𝔽₂y + 𝔽₂z in 0. Yet Φ(e₁₂₃, 8/10) = 𝔽₂·e₁₂₃ ≠ 0. Fano fails in this lattice, since 2 = 0 in 𝔽₂ (4.11, Checks).
- *Which triples are bases.* (e₂₃, e₁₃, e₁₂₃) is a basis (determinant 1 over 𝔽₂), while (e₁₂, e₁₃, e₂₃) is not: e₁₂ ⊕ e₁₃ ⊕ e₂₃ = 0, so the three forms take only four values on Trio. There are 8! = 40320 bases, one for each bijection Trio → Bool³.
- *The hypotheses have models with Φ ≠ ⊥.* In the subspaces of ℚ^256, a modular lattice in which Fano holds (ProjectiveConfigurationTheorems §1.4, 2 ≠ 0 in ℚ), choose linearly independent vectors u_w, one for each of the 256 forms w, and put Φ(w, t) = ℚ·u_w for t < 1/4 and Φ(w, t) = 0 for t ≥ 1/4, an antitone family. (xor) only concerns t ≥ 2s + 1/20 ≥ 1/4, where its left side is 0; (ind) holds because the three forms of a basis are distinct, so their lines are independent. Here Φ(e₁, 1/10) ≠ 0, and the conclusion Φ(e₁₂₃, 8/10) = 0 holds, as it must.

### Examples

Subspace lattices over a field of characteristic ≠ 2 with Φ built from cuts of flags (4.14); the lexicographic chains of 0.21, Checks; the Boolean forms on three bits with the seven nonzero linear forms as the points of the Fano plane.

### Dependencies

0.21 uses HyperfiniteLengthCategoriesPartIII §0.21, ContinuousRankLatticesAndFiltrationsPartIII §§2.1, 3.1 and 3.2, Tau Ceti `TauCeti.ConvexSubgroup` and Mathlib. 0.22 uses Mathlib only.

## Layer 1: The cost of grading by shifted bins

Throughout, V is an object of C and X, Y, Z, W, U are flags of V; d, pair, d₁, mid, quadGap, excess, fat, moment and tr are those of HyperfiniteLengthCategoriesPartIV §§2.7 and 3.10 and HyperfiniteLengthCategoriesPartVI §§3.10, 4.13 and 4.14; bins g at G, with n, k, a, h, ht = res h, err, center, line, part(p, Z, i) and trim Z = clamp(Z, a, a + nh), are those of HyperfiniteLengthCategoriesPartVI §4.16, p ranging over the shifts [k] and i over the rows [n + 1].

### 1.1 Bends of a midpoint; the grading bill and the averaged loss of shifted bins

Define the *bend* bend(X, Y, Z) = pair(mid(X, Y), Z) − (pair(X, Z) + pair(Y, Z))/2.

- (a) bend(X, Y, Z) ≥ 0 (the last inequality of HyperfiniteLengthCategoriesPartVI §4.13(b), written with the bend); d(mid(X, Y), Z)² + 2·bend(X, Y, Z) = (d(X, Z)² + d(Y, Z)²)/2 − d(X, Y)²/4; 4·bend(X, Y, Z) ≤ quadGap(X, Z, Y, W); bend(X, Y, clamp(Z, a, b)) ≤ bend(X, Y, Z) for G-moderate a, b (the library states the case trim Z of (b)); and d₁(mid(X, Y), 0) ≤ (d₁(X, 0) + d₁(Y, 0))/2.
- (b) For bins g at G, the *grading bill* is bill_g(X, Y, Z, W) = quadGap(X, Z, Y, W)/4 + err·(d₁(X, 0) + d₁(Y, 0)). Then ht·avg_p Σ_i fat(X, Y, lo(part(p, Z, i))) ≤ bill_g(X, Y, Z, W); and for every shift p and every r ∈ R_G, Σ_i excess(see_(part(p,Z,i)) X, const_(center(i)), r + ht) ≤ excess(X, trim Z, r).
- (c) The *averaged loss* loss_g(X, Y, Z) is avg_p of the loss of X, Y for the slicing whose slices are part(p, Z, ·) (HyperfiniteLengthCategoriesPartVI §4.15(c)); it is ≥ 0. If ht > 0 and r ≥ 0: loss_g(X, Y, Z) ≤ 16r·bill_g(X, Y, Z, W)/ht + 2·excess(X, 0, r) + 2·excess(Y, 0, r), and loss_g(X, Y, Z) ≤ 16(r + ht)·bill_g(X, Y, Z, W)/ht + 2·excess(X, trim Z, r) + 2·excess(Y, trim Z, r). For every flag U, loss_g(X, Y, U) ≤ quadGap(X, Y, Z, W) + loss_g(X, Z, U) + loss_g(Y, W, U).

Route.
- (a) bend ≥ 0 is the last clause of HyperfiniteLengthCategoriesPartVI §4.13(b). The identity: d² = pair + pair − 2·pair (HyperfiniteLengthCategoriesPartVI §3.10(b)) and norm(mid(X, Y))² = (norm(X)² + norm(Y)²)/2 − d(X, Y)²/4 (HyperfiniteLengthCategoriesPartVI §4.14(d)). With M = mid(X, Y): 0 ≤ d(mid(Z, W), M)² ≤ (d(Z, M)² + d(W, M)²)/2 − d(Z, W)²/4 (the CN inequality, HyperfiniteLengthCategoriesPartVI §4.13(b)); the identity for d(Z, M)² and the CN inequality for d(W, M)² give 4·bend ≤ d(X, Z)² + d(Y, Z)² + d(X, W)² + d(Y, W)² − d(X, Y)² − d(Z, W)² = quadGap(X, Z, Y, W). Clamp: pair is symmetric and pair(A, Z) = lift(Z, u ↦ moment(A, u)) (HyperfiniteLengthCategoriesPartIV §3.10(c)), so by the linearity of lifts in the function (HyperfiniteLengthCategoriesPartIV §2.6(b)) bend(X, Y, Z) = lift(Z, u ↦ fat(X, Y, u)), with fat(X, Y, ⊥) = fat(X, Y, ⊤) = 0 and fat ≥ 0 (HyperfiniteLengthCategoriesPartVI §4.14(c)); the cuts of clamp(Z, a, b) are ⊤, ⊥ or Z_t (HyperfiniteLengthCategoriesPartIV §1.4(d)), where fat takes the values 0, 0 or the same, and the levelwise comparison (HyperfiniteLengthCategoriesPartIV §2.5(f)) concludes. d₁: in a joint frame of X and Y (HyperfiniteLengthCategoriesPartIV §3.9), mid(X, Y) has the code (x + y)/2, and |x + y|/2 ≤ (|x| + |y|)/2 atom by atom (HyperfiniteLengthCategoriesPartIV §3.10(d)).
- (b) fat(X, Y, ·) = moment(mid(X, Y), ·) − (moment(X, ·) + moment(Y, ·))/2. The moment estimate of HyperfiniteLengthCategoriesPartVI §4.16(c), as an upper bound for mid(X, Y) and as lower bounds for X and Y, together with tr mid(X, Y) = (tr X + tr Y)/2 (HyperfiniteLengthCategoriesPartVI §4.14(c)), bounds the left side by bend(X, Y, trim Z) + err·(d₁(mid(X, Y), 0) + (d₁(X, 0) + d₁(Y, 0))/2), which is ≤ bill_g by (a) (err ≥ 0). Second: cut maps commute with clamp, so see_i(trim Z) = trim(see_i Z), which is within [c − h, c + h] for c = center(i) (HyperfiniteLengthCategoriesPartVI §4.16(a)); at an atom of a joint frame where the second flag has the value y ∈ [c − h, c + h], max(x − r − ht − c, 0) ≤ max(x − r − y, 0) and max(c − r − ht − x, 0) ≤ max(y − r − x, 0), so excess(see_i X, const_c, r + ht) ≤ excess(see_i X, see_i(trim Z), r); and Σ_i excess(see_i X, see_i(trim Z), r) ≤ excess(X, trim Z, r) (HyperfiniteLengthCategoriesPartVI §4.15(b)).
- (c) For each shift, HyperfiniteLengthCategoriesPartVI §4.15(d) with c = 0, respectively with c(i) = center(i) (nondecreasing, G-moderate) at r + ht ≥ 0; average over p; avg_p 16r·Σ_i fat(X, Y, lo_i) ≤ 16r·bill_g/ht by (b), and the charges by the second part of (b). The edge bound is HyperfiniteLengthCategoriesPartVI §4.15(c), averaged over p.

Classification: (a) is the CN inequality (CATZeroSpaces §1.1, through HyperfiniteLengthCategoriesPartVI §4.13(b)); the rest is the collection's own. ExtractionOfGaussianFlagsPartVI §2.4 applies (b) and (c) to grade the stock of a located cube.

*Needs:* the sections of HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIV and HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

Locators: OAI26lib Grade/Pay.lean (Flag.bend, bend_nonneg, cat_mid, bend_le, bend_trim, d₁_mid_le; Bins.bill, sum_fat, excess_center, loss, loss_nonneg, loss_zero_bound, loss_center_bound, loss_edge).

*Status:* T1.

**Checks.** Let dim V = 2 and ℓ₁, ℓ₂, ℓ₃ be subobjects of dimension 1 with pairwise meets ⊥ and pairwise joins ⊤ (three lines in a plane), X = 1_ℓ₁, Y = 1_ℓ₂, Z = W = 1_ℓ₃, so that mid(X, Y) = const_(1/2) (HyperfiniteLengthCategoriesPartVI §4.13, Checks).

- *The bend and the identity.* pair(const_(1/2), Z) = (1/2)·tr Z = 1/2 and pair(X, Z) = pair(Y, Z) = dim(ℓ₁ ⊓ ℓ₃) = 0, so bend(X, Y, Z) = 1/2, which is also lift(Z, fat(X, Y, ·)) = fat(X, Y, ℓ₃) = 1/2. The identity reads d(mid(X, Y), Z)² + 1 = 1/2 + 1 = 3/2 = (2 + 2)/2 − 2/4. The reversed difference (pair(X, Z) + pair(Y, Z))/2 − pair(mid(X, Y), Z) would be −1/2 < 0.
- *The quadrilateral bound.* quadGap(X, Z, Y, Z) = 2 + 2 + 2 + 2 − d(X, Y)² − d(Z, Z)² = 8 − 2 − 0 = 6 ≥ 4·bend = 2.
- *One row.* For bins with n = 0 the single slice is (⊥, ⊤), every lo(part(p, Z, 0)) is ⊥ and fat(X, Y, ⊥) = 0, so the left side of the first bound of (b) is 0; trim Z = const_a, and loss_g(X, Y, Z) = 0, as seeing along (⊥, ⊤) loses nothing.

### Examples

The three lines in a plane above; constant flags, for which bend(const_a, const_b, Z) = 0 because mid(const_a, const_b) = const_((a+b)/2) and pair(const_c, Z) = res(c)·tr Z; bins with one row or one shift.

### Dependencies

1.1 uses HyperfiniteLengthCategoriesPartII §4.12; HyperfiniteLengthCategoriesPartIV §§1.4, 2.5, 2.6, 2.7, 3.9 and 3.10; HyperfiniteLengthCategoriesPartVI §§3.10, 4.13, 4.14, 4.15 and 4.16.

## Layer 2: Boards, the choice of a radius, rescaling and bundled columns

A raw cube is a family of flags indexed by masks of the columns Col and by bit matrices with rows Row. This layer defines boards, the families the rest of the roadmap works with, and turns a raw cube into a board with a definite signal: it chooses a mask and a radius at which a weighted echo is largest (2.4), rescales the cube so that this radius becomes 1 (2.5), and bundles columns into the labels of a smaller type by grids (2.6, 2.7).

### 2.2 Boards on masks and tapes; the surface, smoothness, loudness and grounding conditions

Let A be a type small at locTier. A *board* X on V assigns a flag X(S, x) of V to each mask S of A (an internal finite subset) and each tape x ∈ Tape(A, Reed) (an internal map from Reed to the packets on A, HyperfiniteLengthCategoriesPartVI §4.13(e)); X(S) is the family x ↦ X(S, x) over tapes, and mean squares and averaged excesses of boards are averages over tapes. Let f be a menu on A, T a scale and m ∈ R_G.

- (a) Surf(T, f, X, m) holds if: ledgerD ≤ G; val dim V is ledgerD-moderate; m > 0 and val m is ledgerD-moderate and not ledgerD-tiny; X is legal; some ledgerD-moderate b ≥ 1 has every X(S, x) within [−b, b]; X(S, x) = X(S, x′) whenever x and x′ agree at every row on the positions of S; and
  - (escape) (val(ex(X(S), X(∅), 1/10^6)/m))² ≼_v(pebble) (|S|ₕ + 1)³ for every mask S;
  - (tail) ex(X(S), X(∅), res(Q_(i+2))/2) is QS_i-small against m for every standard i ≤ 509999990 and every mask S with |S|ₕ QS_i-moderate;
  - (gate) E_X(S)(align σ) is T-small against m for every σ ∈ f pure on S;
  - (perm) D(X(S), x ↦ X(π(S), align(sew π)x)) is T-small against m for every internal permutation π of A.
- (b) Smooth(T, X, m) holds if Γ(X(a), X(b), X(c), X(d)) is T-small against m whenever Rect(a, b, c, d) (HyperfiniteLengthCategoriesPartVI §4.13(d)). Loud(X, m) holds if for no i ∈ A is ex(X({i}), X(∅), 1) QS_0-small against m. Ground(X) holds if every X(∅, x) is within [−grain, grain].
- (c) For families X, Y, Z of flags of V over a testable nonempty type and a, b, r, s ∈ R_G: ex(X, Y, 0) = D(X, Y); ex ≥ 0; s ≤ r gives ex(X, Y, r) ≤ ex(X, Y, s); ex(X, Z, a + b) ≤ 2ex(X, Y, a) + 2ex(Y, Z, b); D(X, Y) ≤ 2ex(X, Y, r) + 2r²·dim V; and ex(X, Y, r) + ex(X, Y, −r) = 2(D(X, Y) + r²·dim V).
- (d) |Reed|ₕ ≤ rowCap.

Here ≼_v(pebble) is the comparison of HyperfiniteLengthCategoriesPartII §1.1 at v(pebble): x ≼_v(pebble) y when |x| ≤ v(pebble)^n·|y| for a standard n.

Route.
- (c) excess(X, Y, 0) = tail(X, Y, 0)² + tail(Y, X, 0)² = d(X, Y)² (HyperfiniteLengthCategoriesPartVI §2.5(d) at 0, read for flags through HyperfiniteLengthCategoriesPartVI §3.10); ex ≥ 0 and the monotonicity in r from those of tail; the triangle inequality of tail (HyperfiniteLengthCategoriesPartVI §2.7(a)) with (u + v)² ≤ 2u² + 2v². The last two at the atoms of a joint frame (HyperfiniteLengthCategoriesPartIV §3.9), with u = x − y the difference of the values: u² ≤ 2(max(u − r, 0)² + max(−u − r, 0)²) + 2r², and max(u − r, 0)² + max(−u − r, 0)² + max(u + r, 0)² + max(r − u, 0)² = 2(u² + r²), the masses of the atoms summing to dim V; then average.
- (d) |Reed|ₕ = |Row|ₕ·extent = 2^60·β^1500·Slack_700000001·β² = 2^60·β^1502·Slack_700000001 ≤ β^1504 ≤ Slack_695000000 = rowCap, by (S2): β exceeds every standard power of Slack_700000001, and Slack_695000000 every standard power of β.

*Needs:* ExtractionOfGaussianFlags §2.7; the sections of HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIV, HyperfiniteLengthCategoriesPartVI and ExtractionOfGaussianFlagsPartIII that the Dependencies of this layer list for this section.

Locators: OAI26lib Reef/Surf.lean (the sizes, reed_card, Board, ex, Small, Mild, Surf, Smooth, Loud, Ground), Reef/Ex.lean and Reef/Drop.lean (twins).

*Status:* T1; (a) and (b) are definitions.

**Checks.**

- *The two identities of (c) at one atom.* On an object of dimension 1, X = const_1 and Y = 0 have u = 1. At r = 1/2: ex(X, Y, 1/2) + ex(X, Y, −1/2) = 1/4 + 9/4 = 5/2 = 2(1 + 1/4), and D(X, Y) = 1 ≤ 2·(1/4) + 2·(1/4) = 1, with equality.
- *The size of the rows.* |Reed|ₕ = 2^60·β^1502·Slack_700000001; the bound rowCap = Slack_695000000 leaves room for every standard power of β, while Slack_700000002 (a larger index, a smaller number) would not bound even β.

### 2.3 A power with an infinite exponent

Let wind = idx^800000000 ∈ ℕˢ and flex(n) = n^wind for n ∈ ℕˢ. Then n ≤ flex(n); flex(0) = 0 and flex(1) = 1; flex(mn) = flex(m)·flex(n); flex is monotone; 10^6·flex(⌊n/4⌋) ≤ flex(n); flex(β) exceeds every standard power of v(ledgerD); and flex(Q_i) ≤ Q_(i+1)/2 for every standard i.

Route. The laws of powers, transferred (HyperfiniteLengthCategories §2.5), with wind ≥ 10 as idx is infinite; for n ≥ 4, flex(n)/flex(⌊n/4⌋) ≥ 4^wind ≥ 4^10 ≥ 10^6, and for n < 4 the left side is 0. log flex(β) = wind·Slackbits_700000000·log 2 ≥ idx^800000000·(Qbits_510000000/idx^700000000 − 1)·log 2 ≥ idx^99999999·log Q_510000000, and v(ledgerD) is equivalent to Q_510000000 (HyperfiniteLengthCategoriesPartII §5.14(c)–(d)). log flex(Q_i) = wind·Qbits_i·log 2 ≤ Qbits_(i+1)·log 2/4 ≤ log Q_(i+1) − log 2, as Qbits_(i+1)/Qbits_i = 2^(idx^(i+2) − idx^(i+1)) ≥ 4·idx^800000000 (HyperfiniteLengthCategoriesPartII §5.14(b)).

*Needs:* the sections of HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII that the Dependencies of this layer list for this section.

Locators: OAI26lib Reef/Ramp.lean.

*Status:* T1.

**Checks.**

- *A standard exponent fails the quarter bound.* With n ↦ n² in place of flex, n = 4 gives 10^6·1² > 4² = 16; the bound 10^6·flex(⌊n/4⌋) ≤ flex(n) needs an exponent w with 4^w ≥ 10^6, that is w ≥ 10.
- *The growth of flex(β) comes from β.* log₂ flex(2) = wind = idx^800000000 is far below log₂ Q_510000000 = Qbits_510000000 = 2^(idx^510000001), so flex(2) is below v(ledgerD); log₂ β = Slackbits_700000000 is Qbits_510000000/idx^700000000 up to rounding, and wind exceeds idx^700000000 by the infinite factor idx^100000000. With the exponent idx^600000000 in place of wind, log₂ flex(β) would be about Qbits_510000000/idx^100000000, below log₂ Q_510000000, and flex(β) would not exceed v(ledgerD).

### 2.4 Choosing a mask and a radius by maximising a weighted echo

Let Z be a cube on V (ExtractionOfGaussianFlagsPartIII §2.17: flags Z(S, x) of V for masks S of Col and vertices x) and r ∈ R_G. Put toe(r) = min(1, val r)/Q_0; radius(r, n) = min(1, max(0, toe(r)·flex(n))); share(S, n) = (n + 1/Q_0)²/(|S|ₕ + 1)³; echo(S, n) = ex(Z(S), Z(∅), res radius(r, n)); prize(S, n) = res share(S, n)·echo(S, n)².

- (a) If ledgerD ≤ G and Z is legal, prize has a maximiser (S, n) over the masks S ⊆ deck and the n ≤ β.
- (b) A *winner* for a file φ is (Z, r, S, n) with ledgerD ≤ G, Z raw for (φ, r) (ExtractionOfGaussianFlagsPartIII §2.17) and (S, n) a maximiser as in (a). If ledgerD ≤ G, Gossip(V) (ExtractionOfGaussianFlagsPartII §4.15(c)) and V has no port (NoPort(V), ExtractionOfGaussianFlags §2.5(c)), then every file has a winner on some stack W of V (ExtractionOfGaussianFlags §2.4).
- (c) For a winner, with amp = radius(r, n), κ = 1/amp, κ_R = res κ and ϖ = κ_R²·echo(S, n):
  - 0 ≤ echo(S′, n′) ≤ D(Z(S′), Z(∅)) ≤ dim V for all S′, n′;
  - (val r·val dim V)² ≼ share(S, n)·(val echo(S, n))²;
  - echo(S, n) > 0, and val echo(S, n) is ledgerD-moderate and not ledgerD-tiny;
  - n ≥ 1 and |S|ₕ ≤ extent;
  - echo(S′, n′) = 0 whenever radius(r, n′) = 1;
  - share(S′, n′)·(val echo(S′, n′))² ≼ share(S, n)·(val echo(S, n))² for every S′ ⊆ deck and every n′;
  - amp = toe(r)·flex(n), 0 < amp < 1, and amp is not ledgerD-tiny;
  - 1 ≤ κ_R, and κ is ledgerD-moderate;
  - ϖ > 0, and val ϖ is ledgerD-moderate and not ledgerD-tiny;
  - if 0 ≤ x and x/dim V ≤ μ = r/res(β)^37, then κ_R²·x is water-small against ϖ.

Route.
- (a) The pairs (S, k) with S a mask and k ∈ [β + 1] form a testable type (ExtractionOfGaussianFlagsPartIII §1.1(a)); share is G-moderate there, at most (β + 1)², by (S2); the legal function (S, k) ↦ prize(S if S ⊆ deck, else ∅, k) attains its maximum (HyperfiniteLengthCategoriesPartII §3.8(e)).
- (b) ExtractionOfGaussianFlagsPartIII §2.17(c), then (a).
- (c) 2.2(c), and d² ≤ dim V for flags within [0, 1]. For i ∈ deck, prize({i}, 1) ≤ prize(S, n). radius(r, 1) = toe(r), with toe(r)² ≤ val r/Q_0²; 2.2(c) and the raw signal D(Z({i}), Z(∅)) ≥ r·dim V/10^6 give echo({i}, 1) ≥ r·dim V/(2·10^6) − toe(r)²·dim V ≥ r·dim V/(4·10^6), and share({i}, 1) ≥ 1/8: this is the second claim with the constant c₀ = 8·(4·10^6)² = 1.28·10^14. As share(S, n) ≤ (β + 1)², echo(S, n)² ≥ (r·dim V)²/(c₀(β + 1)²), which is not ledgerD-tiny (dim V ≥ 1, val r not ledgerD-tiny). The raw growth bound echo(S, n) ≤ D(Z(S), Z(∅)) ≤ 2^100·r·(|S|ₕ + 1)·dim V then gives |S|ₕ + 1 ≤ c₀·2^200·(n + 1/Q_0)², impossible for n = 0, and |S|ₕ ≤ c₀·2^200·(β + 1)² ≤ extent. Radius 1: max(x − 1 − y, 0) = 0 for x, y ∈ [0, 1]. The comparison: maximality for n′ ≤ β (prize(S, n) is not tiny, so the residues compare the values up to a finite factor); for n′ > β, toe(r)·flex(n′) ≥ toe(r)·flex(β) ≥ 1 (2.3, toe(r) not ledgerD-tiny), so the echo is 0. amp ≠ 1 because echo(S, n) > 0; flex(n) ≥ 1 gives amp ≥ toe(r). Last: κ_R²·x/ϖ = x/echo(S, n) ≤ μ·√c₀·(β + 1)/r ≤ res(β)^(−35), which is water-tiny by (S2).

Comparison: OAI26TSF §13.2.5, paragraph "Finding a scale with positive mass away from zero" (p. 361), maximises, over the number of columns in the list that defines a score, the weak L^p norm of that score (Definition 13.11 "Weak norm of a score", p. 361) divided by a power of that number, for a weak exponent p ∈ (2, 3); the library maximises the prize, has no weak norm, and fixes the radius at toe(r)·flex(n).

*Needs:* 2.2; 2.3; ExtractionOfGaussianFlags §§2.4 and 2.5; ExtractionOfGaussianFlagsPartII §4.15; the sections of HyperfiniteLengthCategoriesPartII and ExtractionOfGaussianFlagsPartIII that the Dependencies of this layer list for this section.

Locators: OAI26lib Reef/Contest.lean (toe, radius, share, echo, prize, contest, Winner, winner) and Reef/Winner.lean (bang, shock, fits, saturated, best', tuning, ampR, mass, size, damp).

*Status:* T1.

**Checks.**

- *The offset 1/Q_0 keeps the shares positive.* share(S′, 0) = 1/(Q_0²(|S′|ₕ + 1)³) > 0, and 2.5(b) divides by share(S′, ⌊n/4⌋), where ⌊n/4⌋ = 0 for n ≤ 3. Without the offset that share would be 0 and the escape bound of 2.5(b) would have no finite right side; with it the quotient is at most (4 + 3Q_0)²(k + 1)³. The offset does not let n = 0 win: by the raw growth bound, prize(S, 0) ≤ 2^200·(r·dim V)²/(Q_0²(|S|ₕ + 1)), which is below (r·dim V)²/c₀ ≤ prize({i}, 1) because Q_0 is infinite.
- *Radius 1 kills the echo.* For flags within [0, 1], ex(Z(S′), Z(∅), 1) = 0: every atom has |x − y| ≤ 1. So the n′ > β excluded from the maximisation contribute nothing.
- *The constant.* c₀ = 8·16·10^12 = 1.28·10^14, and √c₀ ≈ 1.13·10^7 ≤ β, so μ·√c₀·(β + 1)/r = √c₀·(β + 1)/res(β)^37 ≤ res(β)^(−35).

### 2.5 Rescaling the cube at the chosen radius

For a winner, the *zoom* is zoom(S, x) = scale(Z(S, x), κ), a cube on V.

- (a) ex(zoom(S′), zoom(∅), κ_R·res radius(r, n′)) = κ_R²·echo(S′, n′); ex(zoom(S), zoom(∅), 1) = ϖ; and if b ≥ κ_R·res radius(r, n′), then (val(ex(zoom(S′), zoom(∅), b)/ϖ))² ≼ (val echo(S′, n′)/val echo(S, n))².
- (b) For S′ ⊆ deck with |S′|ₕ = k·|S|ₕ: (val(ex(zoom(S′), zoom(∅), 1/10^6)/ϖ))² ≼_v(pebble) (k + 1)³; and ex(zoom(S′), zoom(∅), res(Q_(i+2))/2) is QS_i-small against ϖ for every standard i ≤ 509999990 when k is QS_i-moderate.
- (c) zoom(S, x) is within [−κ, κ] and depends on x only through the columns of S; D(zoom(S), x ↦ zoom(S′, π x)) = κ_R²·D(Z(S), x ↦ Z(S′, π x)) for every legal map π of vertices. For masks inside the deck, against ϖ: D(zoom(S′), x ↦ zoom(π(S′), ren(π)x)) is water-small if π is local to the deck; E_zoom(S′)(align φ(c)) is water-small if φ(c) is focused on S′; Γ(zoom(a), zoom(b), zoom(c), zoom(d)) is water-small if Rect(a, b, c, d); and if |S′|ₕ = |S|ₕ, then ex(zoom(S′), zoom(∅), 1) is not QS_0-small.

Here ren(π) = align(sew π) (ExtractionOfGaussianFlagsPartIII §1.4), and "focused" and "local" are those of ExtractionOfGaussianFlagsPartIII §2.17.

Route.
- (a) tail(scale(X, t), scale(Y, t), t·a) = t·tail(X, Y, a) for t ≥ 0 (HyperfiniteLengthCategoriesPartVI §§2.7(a) and 3.10(a)); κ_R·res(amp) = 1; 2.2(c) for the monotonicity in the radius, and the comparison of 2.4(c).
- (b) radius(r, ⌊n/4⌋) ≤ amp/10^6 (2.3), so κ_R·res radius(r, ⌊n/4⌋) ≤ 1/10^6, and (a) at n′ = ⌊n/4⌋ with the comparison of 2.4(c) bound the square by share(S, n)/share(S′, ⌊n/4⌋) ≤ (4 + 3Q_0)²(k + 1)³, using n ≤ 4⌊n/4⌋ + 3, k|S|ₕ + 1 ≤ (k + 1)(|S|ₕ + 1) and Q_0 ≼_v(pebble) 1. Tails: κ·radius(r, n·Q_(i+1)) ≤ flex(Q_(i+1)) ≤ Q_(i+2)/2 (2.3), so (a) at n′ = n·Q_(i+1) applies, and share(S, n)/share(S′, n·Q_(i+1)) ≤ 4(k + 1)³/Q_(i+1)², which is QS_i-tiny by (S1).
- (c) Scaling (HyperfiniteLengthCategoriesPartIV §1.4(d), HyperfiniteLengthCategoriesPartVI §4.13(a)); each zoomed quantity is κ_R² times a raw one that is at most μ·dim V (ExtractionOfGaussianFlagsPartIII §2.17), and the last clause of 2.4(c). Loud: ExtractionOfGaussianFlagsPartIII §2.15(a) gives π with π(S) = S′ fixing every point outside S ∪ S′ ⊆ deck; zoom(∅) does not depend on the vertex; 2.2(c) at the radii (0, 1), and reindexing by ren(π), give ϖ ≤ 2D(zoom(S), x ↦ zoom(S′, ren(π)x)) + 2ex(zoom(S′), zoom(∅), 1), whose first term is water-small.

*Needs:* 2.2; 2.3; 2.4; the sections of HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIV, HyperfiniteLengthCategoriesPartVI and ExtractionOfGaussianFlagsPartIII that the Dependencies of this layer list for this section.

Locators: OAI26lib Reef/Zoom.lean (zoom, zoom_ex, zoom_win, zoom_fee, zoom_escape, zoom_tail) and Reef/Wake.lean (zoom_d2, zoom_perm, zoom_gate, zoom_rect, zoom_loud).

*Status:* T1.

**Checks.**

- *The zoom sends the chosen radius to 1.* κ_R·res(amp) = 1, so (a) at n′ = n reads ex(zoom(S), zoom(∅), 1) = κ_R²·echo(S, n) = ϖ: at the chosen mask, the rescaled cube has its echo at radius exactly 1.
- *The quarter of n.* For n = 5, ⌊n/4⌋ = 1 and (n + 1/Q_0)/(1 + 1/Q_0) ≤ 5 ≤ 4 + 3Q_0; for n = 3, ⌊n/4⌋ = 0 and (3 + 1/Q_0)/(1/Q_0) = 3Q_0 + 1 ≤ 4 + 3Q_0, the case that forces the factor Q_0.

### 2.6 Grids: blocks of columns, pushed and moved permutations, dragged families

For internal types A, K, B, R and I, a *grid* w (★ of standard data) consists of an injection site : K × A → B, an internal finite set on ⊆ K and a bijection ι : R × K → I. Put block(S) = site(on × S) for masks S of A. For a permutation σ of the packets on A, push(σ) applies σ to the packet i ↦ x(site(k, i)) for each k ∈ on and keeps the other bits; for an internal permutation π of A, move(π) sends site(k, i) to site(k, π(i)) and fixes the rest of B. The *grid reading* read : Tape(B, R) → Tape(A, I) is read(x)(ι(r, k))(i) = x(r)(site(k, i)); the *grid writing* write(x) has the bit x(ι(r, k))(i) at (r, site(k, i)) and 0 elsewhere.

- (a) read is balanced (SamplingFromExpandingNets §1.2(a)) and read(write x) = x; |block S|ₕ = |S|ₕ·|on|ₕ and block ∅ = ∅; block preserves Rect; move(π)(block S) = block(π(S)); move(π) is local to every set containing all sites; read(align(sew(move π))x) = align(sew π)(read x); for k ∈ on, align(push σ)(x)(r)(site(k, i)) = align(σ)(read x)(ι(r, k))(i); and push(σ) is focused on block S if σ is focused on S.
- (b) In (b) and (c), X is any family of flags X(S, x) of V indexed by the internal finite subsets S of a column type and the tapes x on it over a row type (boards and cubes are cases; in (c) the columns are B and the rows R). X *reads its masks* if X(S, x) = X(S, y) whenever x and y agree at every row on S. If X reads its masks, σ is pure on S, and E_X(S)(align σ) is T-small against m in case σ is focused on S, then E_X(S)(align σ) is T-small against m: the hypothesis concerns σ alone, not the other permutations focused on S.
- (c) drag(X)(S, x) = X(block S, write x). If X is legal and reads its masks, so does drag(X); drag(X)(S, read x) = X(block S, x); ex, D and Γ of drag(X) at masks are those of X at their blocks; D(drag(X)(S), x ↦ drag(X)(π(S), align(sew π)x)) = D(X(block S), x ↦ X(move(π)(block S), align(sew(move π))x)); and E_drag(X)(S)(align σ) = E_X(block S)(align(push σ)).

Route.
- (a) Identities of injections, extensions and Mathlib `Equiv.Perm.extendDomain`, stated for finite types and transferred (HyperfiniteLengthCategories §2.5). read is balanced because x ↦ (read x, the bits off the range of site) is a bijection: its inverse fills the sites by write of the first component and restores the second component off the sites.
- (b) A pure σ either preserves S and fixes the coordinates in S, and then X(S, align(σ)x) = X(S, x) and the energy is 0, or fixes those outside S, and is then focused on S.
- (c) The positions of block S are the sites site(k, i), i ∈ S, read at the rows ι(r, k); averages over Tape(B, R) pass through the balanced read (SamplingFromExpandingNets §1.2(a)); then (a).

*Needs:* SamplingFromExpandingNets §1.2; Mathlib `Equiv.Perm.extendDomain`; the sections of HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartVI and ExtractionOfGaussianFlagsPartIII that the Dependencies of this layer list for this section.

Locators: OAI26lib Reef/Route.lean, Reef/Grid.lean and Reef/Drag.lean (gate_of_focus, drag, drag_ex, drag_perm, drag_gate).

*Status:* T1.

**Checks.**

- *Writing after reading loses the bits off the sites.* With A = K = on = {1}, B = {1, 2}, R = {1}, site(1, 1) = 1 and the tape x with the bit 1 at position 2, write(read x) has 0 at position 2, so write∘read ≠ id, while read∘write = id always.
- *Blocks of the empty mask and of singletons.* block ∅ = ∅ and |block {i}|ₕ = |on|ₕ; with |on|ₕ = 1, a block of a singleton is a singleton, as 5.18(c) uses.

### 2.7 The bundle theorem

- (a) Let f be a menu on A with |f|ₕ locTier-moderate. Some file φ has, for every n ≤ extent, a grid u with sites Sheet × A → Col inside the deck, on ⊆ Sheet with |on|ₕ = n and rows Row × Sheet → Reed, such that push(u, σ) = φ(c) for some column c, for every σ ∈ f.
- (b) *Bundle theorem.* If ledgerD ≤ G, Gossip(V), V has no port and f is as in (a), then there are a stack W of V, a board X on W and m with Surf(water, f, X, m), Smooth(water, X, m) and Loud(X, m).

Route.
- (a) extent·|A|ₕ ≤ short and (extent + 1)·|f|ₕ ≤ cols, by (S2) and (S3). The finite form, transferred: injections s : [extent] × A → deck and t : [extent + 1] × f → Col, subsets c_n ⊆ [extent] of size n, u_n = (s, c_n, the identity of Row × Sheet), and φ(t(n, σ)) = push(u_n, σ), the identity elsewhere.
- (b) φ by (a); a winner on a stack W (2.4(b)); u with |on|ₕ = |S|ₕ ≤ extent (2.4(c)); X = drag(u)(zoom) and m = ϖ. Blocks lie in the deck, with |block S′|ₕ = |S′|ₕ·|S|ₕ. Surf: 2.4(c); the bound κ; escape and tails by 2.5(b) with k = |S′|ₕ; gate by 2.6(b), 2.6(a), 2.6(c) and 2.5(c), as push(u, σ) = φ(c) is focused on block S′ when σ is focused on S′, the one case 2.6(b) asks about; perm by 2.6(c) and 2.5(c), as move(π) is local to the deck. Smooth and Loud by 2.6(c) and 2.5(c).

Comparison: OAI26TSF §13.2.5, paragraph "Finding a scale with positive mass away from zero" (pp. 361–362), rescales scores by 1/a and masses by 1/m after merging r columns into a unit; the library groups the |S|ₕ columns of a sheet into one label and multiplies scores by κ.

*Needs:* 2.2; 2.4; 2.5; 2.6; ExtractionOfGaussianFlags §§2.4 and 2.5; ExtractionOfGaussianFlagsPartII §4.15; the sections of HyperfiniteLengthCategoriesPartII and ExtractionOfGaussianFlagsPartIII that the Dependencies of this layer list for this section.

Locators: OAI26lib Reef/Bundle.lean (furnish, bundle).

*Status:* T1.

**Checks.**

- *The sizes fit.* extent·|A|ₕ = Slack_700000001·β²·|A|ₕ ≤ β³ = short because Slack_700000001·|A|ₕ ≤ β for locTier-moderate |A|ₕ (S2); and (extent + 1)·|f|ₕ ≤ 2β³ ≤ β^100 = cols.

### Examples

A cube within [0, 1] whose flags are constants on an object of dimension 1, where echo(S, n) = ex(const_(z(S)), const_(z(∅)), radius) is computed from max(|z(S) − z(∅)| − radius, 0)²; the grid with one sheet, one point of on and the identity rows, for which drag(X) is X itself.

### Dependencies

2.2 uses HyperfiniteLengthCategories §§3.6, 3.8 and 4.9; HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 2.7, 4.12 and 5.14; HyperfiniteLengthCategoriesPartIV §§1.2 and 3.9; HyperfiniteLengthCategoriesPartVI §§2.5, 2.7, 3.10 and 4.13; ExtractionOfGaussianFlagsPartIII §§1.1 and 2.9; ExtractionOfGaussianFlags §2.7. 2.3 uses HyperfiniteLengthCategories §2.5 and HyperfiniteLengthCategoriesPartII §5.14. 2.4 uses 2.2, 2.3, HyperfiniteLengthCategoriesPartII §§1.1, 3.8, 4.12 and 5.14; ExtractionOfGaussianFlagsPartIII §§1.1, 2.11 and 2.17; ExtractionOfGaussianFlagsPartII §4.15; ExtractionOfGaussianFlags §§2.4 and 2.5. 2.5 uses 2.2–2.4, HyperfiniteLengthCategoriesPartII §1.1; HyperfiniteLengthCategoriesPartIV §1.4; HyperfiniteLengthCategoriesPartVI §§2.7, 3.10 and 4.13; ExtractionOfGaussianFlagsPartIII §§1.4, 2.15 and 2.17. 2.6 uses HyperfiniteLengthCategories §§2.5 and 3.6; HyperfiniteLengthCategoriesPartII §4.12; HyperfiniteLengthCategoriesPartVI §4.13; SamplingFromExpandingNets §1.2; ExtractionOfGaussianFlagsPartIII §2.17; Mathlib. 2.7 uses 2.2 and 2.4–2.6, HyperfiniteLengthCategoriesPartII §2.7; ExtractionOfGaussianFlagsPartIII §§1.1, 1.8, 2.11 and 2.17; ExtractionOfGaussianFlagsPartII §4.15; ExtractionOfGaussianFlags §§2.4 and 2.5.

## Layer 3: Grounding the flag of the empty mask

The board of the bundle theorem has a flag X(∅, x) of the empty mask that may be far from 0. This layer grades every flag of the board by shifted bins of that flag, at a fine height, and stacks the graded pieces recentred at their bins: the result is a board whose empty mask reads flags within [−grain, grain]. Layer 1 bounds the cost of the grading; 3.8 chooses bins for which the cost is small; 3.9 shows that the stacking keeps the surface conditions.

### 3.8 The grading bill of a board; bounding it; choosing bins

Let X be a board on V and g bins at G. For masks s, u, v put B_g(s; u, v) = avg_x loss_g(X(u, x), X(v, x), X(s, x)) ≥ 0 (1.1(c)), the cost of grading by the flag of s, and dragFee(u) = avg_x d₁(X(u, x), 0). X is *near* s if excess(X(∅, x), trim X(s, x), 2) = 0 for every tape x. Write ū for the complement of a mask u.

- (a) B_g(s; u, v) ≤ Γ(X(u), X(v), X(ū), X(v̄)) + B_g(s; u, ū) + B_g(s; v, v̄). If Surf(T, f, X, m), some c ≥ 0 with val c ledgerD-moderate bounds every dragFee(u). If X is near s, ht > 0 and r ≥ 0, then B_g(s; u, v) ≤ 16(r + 2 + ht)·(Γ(X(u), X(s), X(v), X(s̄))/4 + err·(dragFee(u) + dragFee(v)))/ht + 4ex(X(u), X(∅), r) + 4ex(X(v), X(∅), r).
- (b) For a scale T and a standard j, Ridge(T, j) holds if j ≤ 509999990, locTier ≤ QS_j, Q_(j+2) is T-moderate and T < ledgerD. *Brake:* if Surf(T, f, X, m), Smooth(T, X, m), Ridge(T, j), ht > 0 with val ht not T-tiny, every err·dragFee(u) is T-small against m, and X is near s, then every B_g(s; u, v) is QS_j-small against m.
- (c) Weir(g, L, X, m) holds if n, k, a and h are ledgerD-moderate and B_g(s; u, v) is L-small against m for all u, v whenever X is near s. *Choice of bins:* if Surf(T, f, X, m), Smooth(T, X, m), Ridge(T, j), n ∈ ℕˢ and a ∈ ℝˢ are ledgerD-moderate, and b > 0 is T-moderate and not T-tiny, then some bins g with n_g = n, a_g = a and h_g = b have Weir(g, QS_j, X, m).

Route.
- (a) The edge bound of 1.1(c) with Z = X(ū, x), W = X(v̄, x) and U = X(s, x), averaged over tapes. c = res(b)·dim V for the bound b of Surf (HyperfiniteLengthCategoriesPartIV §3.11(c)). The second bound of 1.1(c) at r + 2, with W = X(s̄, x), averaged; and ex(X(u), trim X(s), r + 2) ≤ 2ex(X(u), X(∅), r) + 2ex(X(∅), trim X(s), 2) (2.2(c)), whose last term is 0 because X is near s.
- (b) Q_(j+2) T-moderate gives QS_j < QS_(j+2) ≤ T, so a T-tiny element is QS_j-tiny (S1). For the pair (u, ū): Rect(u, s, ū, s̄) (HyperfiniteLengthCategoriesPartVI §4.13(d)) makes Γ(X(u), X(s), X(ū), X(s̄)) T-small; (r + 2 + ht)/ht is T-moderate for r = res(Q_(j+2))/2; |u|ₕ is QS_j-moderate (S3), so the tail clause of Surf at j makes 4ex(X(u), X(∅), r) QS_j-small; so (a) bounds B_g(s; u, ū). Then the edge bound with Rect(u, v, ū, v̄).
- (c) Put c₁ = v(ledgerD)·(1 + val c)·(1 + 1/val m) ≥ 1, k = ⌈c₁⌉ ≤ c₁ + 1, which is ledgerD-moderate because val m is not ledgerD-tiny, and g = (n, k, a, b). The brake with ht = res b: the choice of k and the residue laws (HyperfiniteLengthCategoriesPartII §2.6(b)), with val c ≤ (1 + val c)(1 + val m), give err·dragFee(u)/m ≤ res(b/v(ledgerD)). Put q₁ = b/v(ledgerD): q₁ > 0 is ledgerD-moderate and not ledgerD-tiny, hence not G-tiny, and the residue approximation gives val(err·dragFee(u)/m) ≤ 2q₁, which is T-tiny because b is T-moderate and T < ledgerD.

*Needs:* 1.1; 2.2; the sections of HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIV and HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

Locators: OAI26lib Reef/Brake.lean (bill, bill_edge, dragFee, Near, bill_bound, Ridge, brake, Weir, arch).

*Status:* T1.

**Checks.**

- *Ridge needs two steps below the scale.* Ridge(water, 509999960) holds: Q_509999962 ≤ Q_509999990 is water-moderate, and locTier = QS_509999900 ≤ QS_509999960. Ridge(water, 509999990) fails: Q_509999992 exceeds every standard power of Q_509999990, so it is not water-moderate.
- *Nearness at the empty mask.* X is near ∅ exactly when every X(∅, x) has excess(X(∅, x), trim X(∅, x), 2) = 0; for the bins of 3.10, trim leaves X(∅, x) unchanged, so this holds.

### 3.9 Maps of flags with bounded excess; nests of graded pieces

- (a) For a map F from flags of V to flags of W and c ∈ R_G, Float(F, c) holds if: F is legal; val c is ledgerD-moderate; 1 ≤ c; dim W ≤ c·dim V; excess(F Y, F Z, r) ≤ c·excess(Y, Z, r) for all flags Y, Z and all r ∈ R_G; and for every ledgerD-moderate a ≥ 1 some ledgerD-moderate b ≥ 1 has F(Y) within [−b, b] for every Y within [−a, a]. If Float(F, c), Surf(T, f, X, m) and L ≤ T, then Surf(L, f, F∘X, c·m).
- (b) For bins g and a flag Z of V, the *nest* is Nest(g, Z) = Π_(p,i) obj(part(p, Z, i)) over shifts × rows; sewBox(X) = pi_(p,i) shift(see_(part(p,Z,i)) X, −center(i)); prints = res k. Then dim Nest(g, Z) = prints·dim V; excess(sewBox X, sewBox Y, r) = prints·avg_p Σ_i excess(see_(part(p,Z,i)) X, see_(part(p,Z,i)) Y, r); d(sewBox X, sewBox Y)² = prints·(d(X, Y)² − loss_g(X, Y, Z)); and if trim Z = Z, then sewBox(Z) is within [−h, h].
- (c) If Weir(g, T, X, m) and V is a stack of O, then Nest(g, Z) is a stack of O and Float(sewBox, prints) holds.

Route.
- (a) ex and D (the excess at 0) of F∘X are at most c times those of X, and quotients by c·m are at most those by m; a T-tiny element is L-tiny for L ≤ T.
- (b) HyperfiniteLengthCategoriesPartIII §4.17 for the dimension, with HyperfiniteLengthCategoriesPartVI §4.15(a) for each shift and the sum over shifts equal to res(k)·avg_p; HyperfiniteLengthCategoriesPartVI §§4.11 and 4.13(d) with the invariance of excess and d under a common shift; at r = 0 with HyperfiniteLengthCategoriesPartVI §4.15(c); HyperfiniteLengthCategoriesPartVI §4.16(a), shifted by −center(i).
- (c) Shifts × rows is small at ledgerD and at G, so ExtractionOfGaussianFlags §2.4(b) applies; HyperfiniteLengthCategoriesPartVI §4.15(b) for excess; b = a + |a_g| + n·h, as center(i) ∈ [a_g, a_g + nh].

*Needs:* 1.1; 2.2; 3.8; ExtractionOfGaussianFlags §2.4; the sections of HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII, HyperfiniteLengthCategoriesPartIV and HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

Locators: OAI26lib Reef/Float.lean and Reef/Center.lean (Nest, sewBox, prints, nest_dim, nest_ex, nest_d, nest_pivot, Weir.stack, Weir.float).

*Status:* T1.

**Checks.**

- *One row.* For n = 0 the single slice is (⊥, ⊤), Nest(g, Z) = Π_p V has dimension res(k)·dim V, and sewBox(X) = pi_p shift(X, −a); then d(sewBox X, sewBox Y)² = res(k)·d(X, Y)², in agreement with (b), since loss_g(X, Y, Z) = 0 for one slice.
- *The factor is needed.* For k = 2 shifts and n = 0, excess(sewBox X, sewBox Y, r) = 2·excess(X, Y, r), so Float(sewBox, c) fails for c = 1 as soon as excess(X, Y, r) > 0, and holds for c = prints = 2.

### 3.10 The grounding theorem

If V is a stack of O and Surf(water, f, X, m), Smooth(water, X, m) and Loud(X, m) hold, then there are a stack W of O, a board Y on W and m′ ∈ R_G with Surf(wave, f, Y, m′), Smooth(wave, Y, m′), Loud(Y, m′) and Ground(Y).

Route. Let b be the bound of Surf and n ∈ ℕˢ with 2b/grain ≤ n ≤ 2b/grain + 1 (ledgerD-moderate). Ridge(water, 509999960) holds (S1); the choice of bins of 3.8(c) with a = −b and h = grain (water-moderate and not water-tiny) gives g with Weir(g, wave, X, m), as QS_509999960 = wave. The flag Z = X(∅, x) does not depend on x, and trim Z = Z because −b + n·grain ≥ b; so X is near ∅, and B_g(∅; u, v) is wave-small against m. Put Y(S, x) = sewBox(X(S, x)), W = Nest(g, Z) and m′ = prints·m: Stack and Surf by 3.9, as wave ≤ water. D(Y(S), Y(S′)) = prints·(D(X(S), X(S′)) − B_g(∅; S, S′)) by 3.9(b), so Γ(Y(a), Y(b), Y(c), Y(d)) is prints times Γ(X(a), X(b), X(c), X(d)) minus four and plus two bills: Smooth. Loud: the last identity of 2.2(c) for Y and for X, with the bound of 3.9(b) at the radius −1, gives ex(Y({i}), Y(∅), 1) ≥ prints·(ex(X({i}), X(∅), 1) − 2B_g(∅; {i}, ∅)). Ground: 3.9(b) with h = grain.

Comparison: OAI26TSF §13.2.5, paragraph "Grading by the scores at one vertex" (pp. 362–363), grades by the empty reading on equal bins with a uniform offset on a number of equally spaced points fixed by a parameter of the manuscript, and bounds the loss by a midpoint concavity gap; the library uses k = ⌈c₁⌉ shifts and the bill of 1.1.

*Needs:* 2.2; 3.8; 3.9; ExtractionOfGaussianFlags §2.4.

Locators: OAI26lib Reef/Drop.lean (drop).

*Status:* T1.

**Checks.**

- *The number of rows covers the bound.* With b = 1 and grain = 1/Q_509999970, n is about 2Q_509999970 and the bins cover [−1, −1 + n·grain] ⊇ [−1, 1], so trim Z = Z. With n = 0 instead, the single slice is (⊥, ⊤), center(0) = −1 and sewBox(Z) = pi_p shift(Z, 1), which is within [0, 2] but not within [−grain, grain] unless Z is within grain of const_(−1): grounding needs bins that cover the range of Z.

### Examples

A board whose empty mask reads const_c for a G-moderate c: the bins of 3.10 then grade by a constant flag, every part(p, const_c, i) is (⊥, ⊤) or (⊥, ⊥) or (⊤, ⊤) according to the side of c, and the grounded board reads const_(c − center(i)) on the one slice that carries it.

### Dependencies

3.8 uses 1.1, 2.2, HyperfiniteLengthCategoriesPartII §§1.2, 2.6, 2.7 and 5.14; HyperfiniteLengthCategoriesPartIV §§2.7 and 3.11; HyperfiniteLengthCategoriesPartVI §§4.13 and 4.16. 3.9 uses 1.1, 2.2, 3.8, HyperfiniteLengthCategoriesPartII §2.7; HyperfiniteLengthCategoriesPartIII §4.17; HyperfiniteLengthCategoriesPartIV §1.4; HyperfiniteLengthCategoriesPartVI §§4.11, 4.13, 4.15 and 4.16; ExtractionOfGaussianFlags §2.4. 3.10 uses 2.2, 3.8, 3.9 and ExtractionOfGaussianFlags §2.4.

## Layer 4: Injective doubling, Fano inequalities and the pivot theorem

On a grounded loud board, this layer shows that two overlapping columns cannot all be quiet. The cuts of the flags at ±t, read up to negligible mean leakage, form a modular lattice (4.12); when doubling is injective on V it satisfies the Fano inequality (4.11, 4.12); the marks of the flags read through Boolean forms on three columns satisfy the hypotheses of the stop lemma (4.13, 4.14); and the conclusion of the stop lemma contradicts loudness (4.14).

### 4.11 Injective doubling; the Fano inequality for subobjects

Two(V) holds if the map id + id of V is injective. In a lattice, Fano(X, A, B, D) is the inequality of 0.22, and its *dual* is Fano(X, A, B, D) read in the order dual: ((X ⊓ A) ⊔ (B ⊓ D)) ⊓ ((X ⊓ B) ⊔ (D ⊓ A)) ⊓ ((X ⊓ D) ⊔ (A ⊓ B)) ≤ X ⊔ (A ⊓ B ⊓ D).

- (a) If Two(V), then Two(W) for every object W with an injective map into V, every W onto which V maps surjectively, and every stack W of V; and for every a ∈ Sub V and every element x of V at ⊤, x + x ∈ a implies x ∈ a.
- (b) If Two(V), Fano and its dual hold in Sub V for all quadruples.

Route.
- (a) Injective maps: transport along the injection. Surjective maps: an injective or surjective endomorphism is bijective (HyperfiniteLengthCategoriesPartIII §3.13(a)), and (id + id)∘f = f∘(id + id) makes (id + id)_W surjective, hence injective. Stacks: componentwise for Π_I V, then the inclusion of s.hi, the quotient onto obj(s) and the isomorphism with W (HyperfiniteLengthCategoriesPartIII §§3.14(a) and 4.15; ExtractionOfGaussianFlags §2.4). Halving: Two(V/a) by the surjective projection, and the class of x has double 0.
- (b) Sub V is a lattice of subgroups of the group of elements of V at ⊤, ordered by inclusion, with ⊓ = ∩ and ⊔ = + (HyperfiniteLengthCategoriesPartIII §3.9(b)), and closed under halving by (a); the lattice form of Fano's theorem, ProjectiveConfigurationTheorems §1.4, applies with M the group of elements of V at ⊤ and 𝓛 the set of subgroups that the subobjects of V give. The library's two proofs are the two halves of that route, elementwise, each ending with the halving of (a).

Classification: Fano's theorem on diagonal points (ProjectiveConfigurationTheorems §1.3), in lattice form (ProjectiveConfigurationTheorems §1.4).

Comparison: OAI26TSF §13.2.5, paragraph "Overlap forced by the Fano plane" (pp. 364–365), uses that multiplication by two stays invertible in a Serre quotient; the library uses only the injectivity of id + id on the coarse object, which is part of having no port (ExtractionOfGaussianFlags §2.5(c)), passed to stacks by (a).

*Needs:* ProjectiveConfigurationTheorems §1.4; ExtractionOfGaussianFlags §2.4; the sections of HyperfiniteLengthCategoriesPartIII that the Dependencies of this layer list for this section.

Locators: OAI26lib Reef/Two.lean (Two, Two.mono, Two.epi, Two.stack, Two.half, Fano, Two.fano, Two.dual).

*Status:* T1.

**Checks.** Let A, B, D be the coordinate lines of a free module of rank 3 and X the line spanned by (1, 1, 1).

- *Over 𝔽₂ and over ℤ the first inequality fails.* X ⊓ (A + B + D) = X, while (X + A) ⊓ (B + D), (X + B) ⊓ (D + A) and (X + D) ⊓ (A + B) are spanned by (0, 1, 1), (1, 0, 1) and (1, 1, 0), whose sum is the subgroup of vectors with even coordinate sum; (1, 1, 1) has coordinate sum 3. In 𝔽₂³ doubling is 0; in ℤ³ doubling is injective but the sum, of index 2, is not closed under halving: it contains 2·(1, 1, 1) and not (1, 1, 1).
- *The dual fails over 𝔽₂ at the dual configuration.* For the coordinate planes A = {x₁ = 0}, B = {x₂ = 0}, D = {x₃ = 0} and X = {x₁ + x₂ + x₃ = 0} in 𝔽₂³, the three joins on the left are the planes x₂ = x₃, x₁ = x₃ and x₁ = x₂, which meet in the line of (1, 1, 1), not contained in X ⊔ (A ⊓ B ⊓ D) = X. Over ℚ the same joins are the planes x₂ + x₃ = 0, x₁ + x₃ = 0 and x₁ + x₂ = 0, which meet in 0.
- *Agreement with diagonal points.* Over a division ring with 2 ≠ 0, for four points X, A, B, D of a projective plane in general position, the three meets on the right of the first inequality are the diagonal points of the quadrangle, which are not collinear (ProjectiveConfigurationTheorems §1.3); their span is the whole space, so the inequality holds, as the lattice form of Fano's theorem says for the subspaces over such a division ring. Over 𝔽₂ the diagonal points are collinear and the first check is the resulting failure.

### 4.12 Cut arrays up to small leakage: the modular quotient; marks of families of flags

Let I be testable and nonempty and m > 0 in R_G (the library allows every m, with x/0 = 0). A *cut array* is a legal family a : I → Sub V; its *mean leakage* into b is Lk(a, b) = avg_i lk(a_i, b_i). Write a ≼ b if Lk(a, b) is pebble-small against m (between cut arrays ≼ is this relation, not the comparison of HyperfiniteLengthCategoriesPartII §1.1).

- (a) ≼ is a preorder containing the cutwise order, and cutwise ⊔ and ⊓ are monotone for it. Its quotient Shoal(V, I, m) by the equivalence a ≼ b ≼ a, with emit(a) the class of a, is a bounded modular lattice whose join, meet, ⊥ and ⊤ are the classes of the cutwise ⊔, ⊓, ⊥ and ⊤; if Two(V), Fano and its dual hold in it. Pool = Shoal × (order dual of Shoal) is a modular lattice and, if Two(V), satisfies Fano.
- (b) For a family of flags X_i and t ∈ ℝˢ, mark(X, t) = (emit(i ↦ (X_i)_t), emit(i ↦ (X_i)_(−t))) ∈ Pool; it is antitone in t. With "pebble-small" meaning pebble-small against m: mark(X, t) ≤ mark(Y, s) if and only if avg_i lk((X_i)_t, (Y_i)_s) and avg_i lk((Y_i)_(−s), (X_i)_(−t)) are pebble-small; mark(X, t) ⊓ mark(Y, s) ≤ ⊥ if and only if avg_i dim((X_i)_t ⊓ (Y_i)_s) and avg_i lk(⊤, (X_i)_(−t) ⊔ (Y_i)_(−s)) are pebble-small; mark(X, t) ≤ ⊥ if and only if avg_i dim (X_i)_t and avg_i lk(⊤, (X_i)_(−t)) are pebble-small. If s + strip ≤ t and D(X, Y) is pebble-small, then mark(X, t) ≤ mark(Y, s). If 2s ≤ t, then mark(X + Y, t) ≤ mark(X, s) ⊔ mark(Y, s). If s + strip ≤ t, strip ≤ t and mark(X, strip) ≤ mark(Y, −strip), then mark(X, t) ≤ mark(X + Y, s). If s + strip ≤ t and every Y_i is within [−strip, strip], then mark(X, t) ≤ mark(X + Y, s) and mark(X + Y, t) ≤ mark(X, s).
- (c) For flags X, Y of V put topHit(X, Y) = dim(X_strip ⊓ Y_strip) + lk(Y_strip, X_(−strip)) and bottomHit(X, Y) = lk(X_strip, Y_(−strip)) + lk(⊤, X_(−strip) ⊔ Y_(−strip)). Quiet(X, Y), for families over I, holds if avg_i topHit(X_i, Y_i) and avg_i bottomHit(X_i, Y_i) are pebble-small against m. Quiet is invariant under reindexing by internal permutations of I, and gives mark(X, strip) ≤ mark(Y, −strip) and mark(X, strip) ⊓ mark(Y, strip) ≤ ⊥.

Route.
- (a) 0.21 with L the lattice of cut arrays under cutwise ⊔ and ⊓ (it has ⊥ and ⊤), Λ = R_G, val(a) = avg_i dim a_i, which has (V1) and (V2) because dim has them cutwise (HyperfiniteLengthCategoriesPartIII §3.9(c)) and avg is additive and monotone (HyperfiniteLengthCategoriesPartII §4.12(d)), so that rel = Lk, and N the set of elements of R_G that are pebble-small against m: a convex subgroup, since val is an embedding of ordered fields (HyperfiniteLengthCategoriesPartII §2.6(a)) and the tiny elements are closed under sums and negation and contain every element of smaller absolute value (HyperfiniteLengthCategoriesPartII §1.2(d)). Then ≼ is the preorder of 0.21(i) and Shoal = L_N. Fano and its dual hold in L cutwise by 4.11(b), hence in Shoal by 0.21(ii). A product of two modular lattices (Mathlib `Prod.instLattice`) is modular, componentwise, and so is the order dual of one (Mathlib's `IsModularLattice` instance on `OrderDual`); Fano in the order dual of Shoal is the dual in Shoal. The library proves this case directly: lk ≥ 0, the triangle inequality, the leakage of joins and of meets bounded by sums, lk(U, W) = 0 for U ≤ W (HyperfiniteLengthCategoriesPartIII §§2.8(a)–(b) and 3.14(b)), and, for the modular law, x ⊓ z in place of x when x ≼ z, with the modular law cutwise.
- (b) In a joint frame of X_i and Y_i (HyperfiniteLengthCategoriesPartIV §3.9), lk((X_i)_t, (Y_i)_s) is the mass of the atoms with x ≥ t and y < s, where (x − y)² ≥ strip² if s + strip ≤ t, so avg_i lk ≤ 10^6·D(X, Y). An atom with x + y ≥ t ≥ 2s has x ≥ s or y ≥ s, and dually at −t. An atom with x ≥ t and x + y < s has x ≥ strip and y < −strip; one with x + y ≥ −s and x < −t has x < −strip and y ≥ strip; both are counted by the hypothesis. The light case holds cutwise.
- (c) The leakages of (b) are bounded termwise by the hits; reindexing preserves averages (HyperfiniteLengthCategoriesPartII §4.12(d)).

Classification: (a) is the quotient of a lattice by an isotone valuation (0.21), which ContinuousRankLatticesAndFiltrationsPartIII §3.3(a)–(c) states for real values with N = 0. Marks, hits and Quiet are the collection's own.

*Needs:* 0.21; 4.11; Mathlib `IsModularLattice`, `Prod.instLattice`, `OrderDual`; the sections of HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII and HyperfiniteLengthCategoriesPartIV that the Dependencies of this layer list for this section.

Locators: OAI26lib Reef/Shoal.lean (Fish, Fish.loss, Shoal, fano, dual, emit), Reef/Mark.lean (Pool, mark, mark_antitone, mark_le, mark_disjoint, mark_bot, strip, mark_near, mark_join, mark_absorb, mark_light) and Reef/Overlap.lean.

*Status:* T1.

**Checks.** Let dim V = 1, I a one-point type and m = 1, so that pebble-small against 1 means pebble-tiny; the flags below are constants, whose cuts are ⊥ or ⊤.

- *⊥ and ⊤ stay apart.* Lk(⊤, ⊥) = dim ⊤ − dim ⊥ = 1 is not pebble-tiny, so emit(⊥) < emit(⊤) in Shoal, while Lk(⊥, ⊤) = 0 gives emit(⊥) ≤ emit(⊤).
- *A mark below ⊥.* For X = const_(1/2): mark(X, 1) ≤ ⊥, since the cut at 1 is ⊥ and the cut at −1 is ⊤; mark(X, 1/4) is not ≤ ⊥, since the cut at 1/4 is ⊤ and dim ⊤ = 1.
- *The hypothesis 2s ≤ t of the join bound is needed.* For X = Y = const_(3/8), X + Y = const_(3/4) has the cut ⊤ at t = 3/4. At s = 3/8 (2s ≤ t) the cuts of X and Y are ⊤ and the bound holds; at s = 1/2 (2s > t) both cuts are ⊥, and mark(X + Y, 3/4) ≤ mark(X, 1/2) ⊔ mark(Y, 1/2) fails in the first component, since Lk(⊤, ⊥) = 1.

### 4.13 A stop lemma for antitone families indexed by the forms on three bits

Forms, bases and e_S are those of 0.22.

- (a) In a modular lattice with ⊥, X ≤ A ⊔ D, D ≤ S and A ⊓ S ≤ ⊥ give (X ⊔ A) ⊓ S ≤ D.
- (b) *Stop lemma.* Let L be a modular lattice with ⊥ satisfying Fano for all quadruples, and Φ(w, t) ∈ L, for forms w and t ∈ ℝˢ, antitone in t, with (xor) Φ(w, t) ≤ Φ(x, s) ⊔ Φ(y, s) for every basis (x, y, z), w = x ⊕ y, s ≥ 1/10 and t ≥ 2s + 1/20, and (ind) Φ(x, 1/10) ⊓ (Φ(y, 1/10) ⊔ Φ(z, 1/10)) ≤ ⊥ for every basis (x, y, z). Then Φ(e₁₂₃, 8/10) ≤ ⊥.
- (c) A *pier* ψ of A is ★ of three distinct points fst, snd, thd of A; its *duo* is {fst, snd} (|duo|ₕ = 2, thd ∉ duo). For a packet u on A, key(u) = (u(fst), u(snd), u(thd)) ∈ Trio; braid replaces u(fst) by u(fst) ⊕ u(snd), an involution of the packets pure on duo; castForm(w)(x) is the tape whose row r is the constant packet with value w(key(x(r))). For an internal permutation q of tapes, a form w and i ∈ A, At(w, q, i) holds if q(x)(r)(i) = w(key(x(r))) for every tape x and row r. For every basis (x, y, z) some q has At(x, q, fst), At(y, q, snd) and At(z, q, thd); and At(x, q, fst) with At(y, q, snd) gives At(x ⊕ y, align(braid)∘q, fst).

Route.
- (a) The first step of the route of 0.22.
- (b) 0.22 with K = ℝˢ, a linearly ordered field (HyperfiniteLengthCategories §3.7).
- (c) The finite statements, for finite A and tapes over a finite row type, transferred (HyperfiniteLengthCategories §2.5): q writes (x, y, z)(key(x(r))) at (fst, snd, thd) in each row r and keeps every other bit, a bijection because (x, y, z) is a bijection of Trio; after align(braid), the bit at fst is x(key) ⊕ y(key).

Classification: the incidences of the Fano plane on the seven nonzero linear forms, used through the lattice inequality of 4.11; the collection's own.

*Needs:* 0.22; the sections of HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

Locators: OAI26lib Reef/Trio.lean (Trio, Form, basis, slice, stop) and Reef/Beam.lean (Pier, pure, castForm, At, beam, xor).

*Status:* T1.

**Checks.**

- *braid is an involution and keeps keys linear.* For u with (u(fst), u(snd)) = (1, 1), braid gives (0, 1) and braid again gives (1, 1). key(braid u) = (u₁ ⊕ u₂, u₂, u₃), so a form w read after braid is the form p ↦ w(p₁ ⊕ p₂, p₂, p₃), which is linear when w is.
- *The basis hypothesis is needed for the permutation q.* For the non-basis (e₁₂, e₁₃, e₂₃), the map p ↦ (e₁₂(p), e₁₃(p), e₂₃(p)) takes only the four values of even weight. A q with At for all three forms would map every tape to a tape whose rows carry one of these four triples at (fst, snd, thd); over a finite row type R there are 4^|R| such patterns against 8^|R| for all tapes, so q would not be onto.

### 4.14 The pivot theorem

Let ψ be a pier of A. Silent(ψ, f, X, m) holds if Surf(wave, f, X, m), Smooth(wave, X, m), Ground(X), braid ∈ f, and Quiet holds for the pairs (X({fst}), X({snd})), (X({snd}), X({fst})) and (X({thd}), X(duo)), as families over tapes.

- (a) Let Silent(ψ, f, X, m) hold, and in Pool(V, tapes, m) put traceCut(S, q, t) = mark(x ↦ X(S, q x), t) and note(w, t) = mark(x ↦ X({fst}, castForm(w)x), t); let upcost = 3·strip. Then: every X(∅, x) is within [−strip, strip]; d(a + c, b + d)² ≤ quadGap(a, b, c, d) for all flags a, b, c, d; for t ≥ strip and S ∈ {{fst}, {snd}}, traceCut(S, q, t) ≤ traceCut(duo, q, t − upcost); traceCut(duo, q, t) ≤ traceCut({fst}, q, s) ⊔ traceCut({snd}, q, s) if 2s + 2·strip ≤ t; traceCut(duo, align(braid)∘q, t) ≤ traceCut(duo, q, t − strip); and At(w, q, i) gives traceCut({i}, q, t) ≤ note(w, t − strip) and note(w, t) ≤ traceCut({i}, q, t − strip).
- (b) If Silent(ψ, f, X, m) and Two(V), then note(e₁₂₃, 8/10) ≤ ⊥, and Loud(X, m) fails.
- (c) If Surf(wave, f, X, m), Smooth(wave, X, m), Ground(X), Loud(X, m), Two(V) and braid ∈ f, then some i ∈ A and s ⊆ duo with i ∉ s have not Quiet(X({i}), X(s)).

Route.
- (a) grain ≤ strip. d(mid(a, c), mid(b, d))² ≤ quadGap(a, b, c, d)/4 (HyperfiniteLengthCategoriesPartVI §4.13(c)), and doubling multiplies d by 2. For Rect(S, duo, S′, ∅): D(X(S)∘q + X(S′)∘q, X(duo)∘q + X(∅)∘q) ≤ Γ(X(S), X(duo), X(S′), X(∅)), which is wave-small, hence pebble-small. The first chain: absorption (4.12(b), with Quiet reindexed by q) to X(S) + X(S′) at t − strip, nearness to X(duo) + X(∅) at t − 2·strip, the light case at t − 3·strip, with Rect({fst}, duo, {snd}, ∅) and its swap. The second: the light case, nearness, sums at 2s. Braid: E_X(duo)(align braid) is wave-small (gate). At: with the transposition π of i and fst, (perm) and X({fst}, align(sew π)(q x)) = X({fst}, castForm(w)x); nearness.
- (b) 4.13(b) in Pool with Φ = note (Fano by 4.12(a)). (xor): take q with At(x, q, fst) and At(y, q, snd) (4.13(c)); then note(w, t) ≤ traceCut({fst}, align(braid)∘q, t − strip) ≤ traceCut(duo, align(braid)∘q, t − strip − upcost) ≤ traceCut(duo, q, t − 2·strip − upcost) ≤ traceCut({fst}, q, s + strip) ⊔ traceCut({snd}, q, s + strip) ≤ note(x, s) ⊔ note(y, s), as 2s + 9·strip ≤ t. (ind): take q with At(y, q, fst), At(z, q, snd) and At(x, q, thd); then note(x, 1/10) ≤ traceCut({thd}, q, strip) and note(y, 1/10) ⊔ note(z, 1/10) ≤ traceCut(duo, q, strip) (1/10 − strip − upcost ≥ strip), and Quiet for (X({thd}), X(duo)) concludes. Loud fails: take q with At(e₁₂₃, q, fst); traceCut({fst}, q, 9/10) ≤ note(e₁₂₃, 8/10) ≤ ⊥, so avg dim X({fst}, ·)_(9/10) and avg lk(⊤, X({fst}, ·)_(−9/10)) are pebble-small (4.12(b)). At an atom, for y within strip and r = res(Q_2)/2 ≥ 1, max(x − 1 − y, 0)² ≤ 2r² + 2max(x − r − y, 0)², and the left side is 0 unless |x| > 9/10; so ex(X({fst}), X(∅), 1) ≤ 2r²·(the two averages) + 2ex(X({fst}), X(∅), r), where r² is pebble-moderate and the tail clause of Surf at i = 0 applies: the excess is QS_0-small, against Loud.
- (c) Otherwise Silent(ψ, f, X, m) holds, against (b).

Comparison: OAI26TSF §13.2.5, paragraph "Overlap forced by the Fano plane" (pp. 364–365), takes threshold cuts at some θ ∈ (0.3, 0.7) without atoms, passes to a Serre quotient by objects of infinitesimal length, and contradicts the invertibility of 2 through the map (x, y, z) ↦ x + y − z; the library keeps cut arrays up to pebble-small leakage, adds three columns and braid to the menu (5.19), and applies the stop lemma at 1/10, 3/10 and 8/10.

*Needs:* 2.2; 4.11; 4.12; 4.13; the sections of HyperfiniteLengthCategoriesPartIV and HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

Locators: OAI26lib Reef/Span.lean (Silent, traceCut, addGap, link, below, over, braided) and Reef/Chime.lean (note, tone, hush, loud_bound, impossible, ring_pivot).

*Status:* T1.

**Checks.**

- *The thresholds of the xor step.* At s = 1/10 and t = 2s + 1/20 = 1/4, the chain needs 2s + 9·strip = 0.209 ≤ 0.25; at the threshold 1/10 of (ind), 1/10 − strip − upcost = 0.096 ≥ strip.
- *The loud contradiction at one atom.* With y = 0, r = 2 and x = 3/2, max(x − 1 − y, 0)² = 1/4 ≤ 2·4 + 0; with x = 1/2 the left side is 0, as |x| ≤ 9/10 forces.

### Examples

The subobject lattice of an object on which id + id is injective, as in a length category of vector spaces over a field of characteristic ≠ 2 (HyperfiniteLengthCategoriesPartIII §2.22); the constant families of 4.12, Checks; the bases of forms on three bits and the permutations of tapes that realise them.

### Dependencies

4.11 uses HyperfiniteLengthCategoriesPartIII §§3.9, 3.13, 3.14 and 4.15; ExtractionOfGaussianFlags §2.4; ProjectiveConfigurationTheorems §1.4. 4.12 uses 0.21, 4.11, HyperfiniteLengthCategoriesPartII §§1.2, 2.6 and 4.12; HyperfiniteLengthCategoriesPartIII §§2.8, 3.9 and 3.14; HyperfiniteLengthCategoriesPartIV §§1.2, 1.4 and 3.9; Mathlib. 4.13 uses 0.22, HyperfiniteLengthCategories §§2.5 and 3.7; HyperfiniteLengthCategoriesPartVI §4.13. 4.14 uses 2.2, 4.11, 4.12, 4.13, HyperfiniteLengthCategoriesPartIV §1.4 and HyperfiniteLengthCategoriesPartVI §4.13.

## Layer 5: From a pivot column to a located cube

The pivot theorem gives a column i and a mask s ⊆ duo, i ∉ s, at which the hits of X({i}) against X(s) are not negligible. This layer grades by one cut of the flag of s near ±1/10000 (5.15, 5.16), keeps the family of sectors that cut retains, samples finitely many of them and stacks the sample into one product (5.17), sets the empty reading to 0 and reads the result through a grid as a located cube (5.18). 5.19 assembles Produces.

### 5.15 Sides of a cut; splicing tapes; tight sectors and rolls

- (a) There are two *sides*: plus, with hit = topHit, start = 1/10000 and label 1; and minus, with hit = bottomHit, start = −2/10000 and label 0. For a side ω, bins g and a row i, Pick(ω, g, i) holds if n_g = 1, a_g = start(ω), h_g = 1/10000 and i = label(ω). Then part(p, y, i) is (⊥, y_l) for plus and (y_l, ⊤) for minus, where l = line(p, 0) ∈ [start, start + 1/10000]; and for every flag z within [−grain, grain], seeing along part(p, y, i): hit_ω(x, y) ≤ 10^8·d(see x, see z)²; hit_ω(x, y) ≤ dim obj(part(p, y, i)) ≤ 10^10·excess(y, z, 1/10^6); and excess(z, trim y, 2) = 0.
- (b) For a mask s, splice(s, y, x) is the tape that takes the columns in s from y and the others from x. If F is legal and F(y, x) = F(splice(s, y, x), splice(s, y, x)) for all tapes y, x, then avg_y avg_x F(y, x) = avg_x F(x, x). If Surf(T, f, X, m), then X(s, splice(s, y, x)) = X(s, y), and X(a, splice(s, y, x)) = X(a, x) for every mask a with a ∩ s = ∅.
- (c) A sector t of V is *tight* if excess(see_t x, see_t y, r) ≤ excess(x, y, r) for all flags x, y and all r. The slices part(p, Z, i) are tight; for a fixed row i, avg_p quadGap(see a, see b, see c, see d) ≤ quadGap(a, b, c, d) + loss_g(a, c, Z) + loss_g(b, d, Z), seeing along part(p, Z, i); and dim obj(t) ≤ dim V. Put wt(t) = dim obj(t), tick(X, i, t) = avg_x d(see_t X({i}, x), see_t X(∅, x))², and rock(X, a, b, c, d, t) = avg_x quadGap(see_t X(a, x), see_t X(b, x), see_t X(c, x), see_t X(d, x)) ≥ 0. Away(s, a, b, c, d) holds if Rect(a, b, c, d) and a, b, c, d are disjoint from s.
- (d) For a legal family t of sectors over a testable nonempty J, Roll(X, m, s, i, t) holds if every t_j is tight; avg_j wt(t_j) is pebble-mild and not pebble-small against m; avg_j tick(X, i, t_j) is not pebble-small against m; and avg_j rock(X, a, b, c, d, t_j) is beach-small against m whenever Away(s, a, b, c, d).

Route.
- (a) For n = 1 the posts are ⊤, y_l and ⊥ (HyperfiniteLengthCategoriesPartVI §4.16). In a joint frame (HyperfiniteLengthCategoriesPartIV §3.9): for plus, the right side of the first bound counts the atoms with y ≥ l and |x| ≥ strip, which contain those of topHit (l ≤ 2/10000 ≤ strip); for minus, those with y < l, which contain those of bottomHit (l ≥ −strip); there |x − z| ≥ strip − grain and (strip − grain)² ≥ 10^(−8). The mass: the retained atoms have |y| ≥ 1/10000 while |z| ≤ grain, so (|y − z| − 10^(−6))² ≥ 10^(−10). trim y lies within [−2/10000, 2/10000].
- (b) (y, x) ↦ (splice(s, y, x), splice(s, x, y)) is an involution of pairs of tapes (transferred, HyperfiniteLengthCategories §2.5), so the average of F(y, x) = F(splice(s, y, x), splice(s, y, x)) over pairs is the average of x ↦ F(x, x); the readings by the clause of Surf on masks.
- (c) HyperfiniteLengthCategoriesPartVI §4.15(b)–(c) (the losses are ≥ 0 and quadGap ≥ 0 on each slice), averaged over shifts; HyperfiniteLengthCategoriesPartVI §4.14(a).

*Needs:* 1.1; 2.2; 4.12; the sections of HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartIV and HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

Locators: OAI26lib Reef/Side.lean (Pick, hit_le, detect, signal, mass_low, mass_high, near), Reef/Splice.lean and Reef/Roll.lean (Tight, row_tight, row_bill, wt, tick, rock, Away, Roll).

*Status:* T1; the sides, Pick, tightness, wt, tick, rock, Away and Roll are definitions.

**Checks.**

- *The constants of (a).* strip − grain ≥ 0.000999, whose square exceeds 10^(−8) by a factor near 100; 1/10000 − grain − 10^(−6) ≥ 0.000098, whose square is about 9.6·10^(−9) ≥ 10^(−10). With start = 0 for plus, an atom with y just above 0 and z = 0 would be retained with |y − z| − 10^(−6) < 0, and the mass bound would fail.
- *The splice of a mask with itself.* splice(s, x, x) = x, and splice(∅, y, x) = x, so for s = ∅ the averaging identity is avg_y avg_x F(x, x) = avg_x F(x, x).

### 5.16 Choosing the pivot sector

Let Surf(wave, f, X, m) and Ground(X) hold, g be bins, j a row, and rotor(p, x) = part(p, X(s, x), j), a family of sectors over shifts × tapes.

- (a) If Away(s, a, b, c, d), then avg rock(X, a, b, c, d, rotor) ≤ Γ(X(a), X(b), X(c), X(d)) + B_g(s; a, c) + B_g(s; b, d).
- (b) If Pick(ω, g, j) and i ∉ s, then avg_x hit_ω(X({i}, x), X(s, x)) ≤ 10^8·avg tick(X, i, rotor), and avg_x hit_ω(X({i}, x), X(s, x)) ≤ avg wt(rotor) ≤ 10^10·ex(X(s), X(∅), 1/10^6).
- (c) If moreover Smooth(wave, X, m), i ∉ s, |s|ₕ is pebble-moderate and Quiet(X({i}), X(s)) fails, then there are J and t with Roll(X, m, s, i, t).

Route.
- (a) For each shift, 5.15(b) (a, b, c, d are disjoint from s) puts the grading tape equal to the observed one; exchange the averages; 5.15(c).
- (b) The same with {i} and ∅; 5.15(a) with z = X(∅, x), within [−grain, grain] by Ground.
- (c) Some side ω has avg hit_ω not pebble-small against m. Ridge(wave, 509999930) holds (S1); the choice of bins of 3.8(c) with n = 1, a = start(ω) and b = 1/10000 gives Weir(g, beach, X, m), as QS_509999930 = beach, and Pick(ω, g, label ω). Take t = rotor: it is tight (5.15(c)); its weight is pebble-mild by (b) and the escape clause of Surf; it is heavy and has a signal by (b); and its rock is beach-small by (a), Smooth and Weir, X being near s by 5.15(a) and Ground.

Comparison: OAI26TSF §13.2.5, paragraph "Retaining a positive second moment on the interval" (p. 365), grades at a uniform threshold of the pivot score in [c/3, 2c/3] or [−2c/3, −c/3]; the library takes one cut in [1/10000, 2/10000] or [−2/10000, −1/10000] over k shifts and keeps the family of sectors.

*Needs:* 2.2; 3.8; 4.12; 5.15; the sections of HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

Locators: OAI26lib Reef/Pivot.lean (rotor, rotor_bound, rotor_tick, rotor_mass, pivot).

*Status:* T1.

### 5.17 Sampling and stacking a family of sectors

- (a) If Surf(T, f, X, m), then val wt(t), val tick(X, i, t) and val rock(X, a, b, c, d, t) are ledgerD-moderate for every sector t. If Surf(T, f, X, m) and Roll(X, m, s, i, t) over J, there are a nonempty K small at ledgerD and at G and v : K → sectors with Roll(X, m, s, i, v).
- (b) Dock(f, X, m, s) holds if: Surf(beach, f, X, m); Ground(X); dim V is pebble-mild and not pebble-small against m; some i has D(X({i}), X(∅)) not pebble-small against m; and Γ(X(a), X(b), X(c), X(d)) is beach-small against m whenever Away(s, a, b, c, d). If V is a stack of O, Surf(wave, f, X, m), Ground(X) and Roll(X, m, s, i, t) over K as in (a), then some stack W of O, board Y on W and n have Dock(f, Y, n, s).

Route.
- (a) wt ≤ dim V; the seen flags stay within [−b, b], so their D is at most (2·res b)²·dim obj(t); rock is a signed sum of six such terms. ExtractionOfGaussianFlagsPartIII §2.16(a) with g = ledgerD, I = (masks)⁶ (a type with air, ExtractionOfGaussianFlagsPartIII §1.1(a)), P uniform on J, F(S₁, …, S₆; j) = wt(t_j) if S₁ = ∅, else tick(X, i, t_j) if S₂ = ∅, else rock(X, S₃, …, S₆, t_j), and η = m/res v(ledgerD); v_k = t_(x_k). η/m is beach-tiny and pebble-tiny (S1).
- (b) W = Π_k obj(v_k), F(x) = pi_k see_(v_k) x, Y = F∘X, p = res|K|ₕ and n = p·m. dim W = p·avg wt (HyperfiniteLengthCategoriesPartIII §4.17); Float(F, p) by tightness and HyperfiniteLengthCategoriesPartVI §4.13(d); W is a stack of O by ExtractionOfGaussianFlags §2.4(b); Surf by 3.9(a), as beach ≤ wave; Ground, as see and pi keep "within [−grain, grain]" (HyperfiniteLengthCategoriesPartVI §§4.11 and 4.14(b)); D(Y({i}), Y(∅)) = p·avg tick and Γ(Y(a), Y(b), Y(c), Y(d)) = p·avg rock (HyperfiniteLengthCategoriesPartVI §§4.11 and 4.13(c)).

*Needs:* 2.2; 3.9; 5.15; ExtractionOfGaussianFlags §2.4; the sections of HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII, HyperfiniteLengthCategoriesPartVI and ExtractionOfGaussianFlagsPartIII that the Dependencies of this layer list for this section.

Locators: OAI26lib Reef/Cool.lean (observer_mod, Roll.cool) and Reef/Dock.lean (Dock, Roll.dock).

*Status:* T1.

**Checks.**

- *One sampled sector.* For K a point and v = (t), W = obj(t), p = 1 and n = m: dim W = wt(t), D(Y({i}), Y(∅)) = tick(X, i, t) and Γ of Y = rock along t, so a dock is a single tight sector whose weight, tick and rock already have the sizes of a roll.

### 5.18 Resetting the empty mask; locating the cube

For a board X put reset(X)(a) = X(a) for a ≠ ∅, and reset(X)(∅) = the zero family; write reset a for reset(X)(a). Let Dock(f, X, m, s) hold. Smallness below is against dim V.

- (a) val dim V is not ledgerD-tiny and dim V > 0; (val(D(X(a), X(∅))/dim V))² ≼_v(pebble) (|a|ₕ + 1)³; D(X(∅), 0) is wave-small; and D(X(a), X(b)) − D(reset a, reset b) is beach-small.
- (b) Γ(reset a, reset b, reset c, reset d) is locTier-small if Away(s, a, b, c, d); (val(D(reset a, reset ∅)/dim V))² ≼_v(locPrice) (|a|ₕ + 1)³; ex(reset a, reset ∅, res ν) is T-small whenever LocStep(T, ν) (ExtractionOfGaussianFlags §2.7(a)) and |a|ₕ is T-moderate; E_(reset a)(align σ) is locTier-small for σ ∈ f pure on a; D(reset a, x ↦ reset(π a)(align(sew π)x)) is locTier-small for every internal permutation π; and D(reset {i}, reset ∅) is not locPrice-small for any i.
- (c) *Locating.* Let U be small at locTier, w a grid with sites K × U → A and rows Reed × K → Reed, and l a menu on U with push(w, σ) ∈ f for every σ ∈ l, such that block(a) ∩ s = ∅ and |block a|ₕ = |a|ₕ for every mask a of U. Then (V, drag(w)(reset X)) is a located cube for (ledgerD, locPrice, locTier, LocStep, l) (ExtractionOfGaussianFlags §2.7(a)).

Route.
- (a) val dim V = val(dim V/m)·val m. Throughout, for pebble ≤ T, what is T-small against m is T-small against dim V, val(m/dim V) being pebble-moderate because dim V is not pebble-small against m. Growth: 2.2(c) at 1/10^6, the escape clause, and m/dim V pebble-moderate. The error: D(X(∅), 0) ≤ grain²·dim V. The change: ExtractionOfGaussianFlagsPartIII §2.10 with t = res v(wave), and D(X(a), 0) ≤ 2D(X(a), X(∅)) + 2D(X(∅), 0): the change is at most 3D(X(a), X(∅))/t + (2/t + t)·D(X(∅), 0); D(X(a), X(∅))/dim V is beach-moderate, 1/v(wave) is beach-tiny, and t times a value of size grain² is wave-tiny.
- (b) Γ of resets is Γ of X minus four and plus two changes, and a beach-tiny element is locTier-tiny. Growth: (a), and pebble < locPrice. Tails (T = QS_i, ν = Q_(i+2), 100 ≤ i ≤ 509999900): for a ≠ ∅, ex(X(a), 0, res ν) ≤ 2ex(X(a), X(∅), res(ν)/2) + 2D(X(∅), 0), QS_i-small by the tail clause of Surf (pebble ≤ QS_i) and (a) (QS_i < wave). Gate and perm: π(a) = ∅ if and only if a = ∅; otherwise the clauses of Surf. The signal: take j with D(X({j}), X(∅)) not pebble-small against m (m/dim V is not pebble-tiny), and the transposition π of j and i: D(reset {j}, 0) ≤ 2D(reset {j}, reset {i}∘align(sew π)) + 2D(reset {i}, 0), whose first term is locTier-small.
- (c) Through 2.6: block ∅ = ∅ gives X(∅) = 0; the gate by 2.6(b), as for σ ∈ l focused on a, push(w, σ) ∈ f is focused, hence pure, on block a and the gate of (b) applies; perm with move(π); flatness through the Rect of blocks and Away; the signal because block {i} is a singleton; growth and tails with |block a|ₕ = |a|ₕ.

Comparison: OAI26TSF Definition 13.13 "Sector" (p. 365) calls each retained interval, with its parameters and its weight in the average, a sector, and then normalises the total mass to one; the library samples the family of sectors (5.17(a)), stacks the sample into one product (5.17(b)), sets the empty reading to 0 and normalises by dim V.

*Needs:* 2.2; 2.6; 5.15; 5.17; ExtractionOfGaussianFlags §2.7; the sections of HyperfiniteLengthCategoriesPartII and ExtractionOfGaussianFlagsPartIII that the Dependencies of this layer list for this section.

Locators: OAI26lib Reef/Reset.lean (reset, growth_old, error, change_base, smooth, growth, tail, gate, perm, active) and Reef/Locate.lean.

*Status:* T1.

**Checks.**

- *The reset changes only pairs with the empty mask.* For a, b ≠ ∅, D(reset a, reset b) = D(X(a), X(b)) exactly; for b = ∅ and a ≠ ∅ the change is D(X(a), X(∅)) − D(X(a), 0); for a = b = ∅ it is D(X(∅), X(∅)) − D(0, 0) = 0, both families being reset there.
- *The range of the tails.* LocStep(T, ν) asks for 100 ≤ i ≤ 509999900, where pebble = QS_5 ≤ QS_i makes the transfer from m to dim V possible and QS_i ≤ locTier < wave makes D(X(∅), 0) negligible at QS_i; at i = 509999990 the route would stop, its bound grain² on D(X(∅), 0)/dim V being wave-tiny but not water-tiny.

### 5.19 Producing located cubes

- (a) For U small at locTier and a menu l on U with |l|ₕ locTier-moderate, there are A = ★(U ⊔ three points), small at locTier, a grid w with sites (one point) × U → A and rows Reed × (one point) → Reed, a pier ψ (the three new points) and a menu f = {braid} ∪ push(w, l) on A, with |block a|ₕ = |a|ₕ, block(a) ∩ duo = ∅ and |f|ₕ ≤ |l|ₕ + 1 (the library states that |f|ₕ is locTier-moderate and that f contains braid and push(w, σ) for every σ ∈ l; its proof builds this f).
- (b) If ledgerD ≤ G, Gossip(V) and V has no port, then Produces(V) (ExtractionOfGaussianFlags §2.7(b)).

Route.
- (a) Standard data, transferred (HyperfiniteLengthCategories §2.5).
- (b) (a); the bundle theorem (2.7(b)) for the menu f; grounding (3.10); Two on the grounded stack, from the injectivity of id + id that having no port includes (ExtractionOfGaussianFlags §2.5(c)) and 4.11(a); the pivot theorem (4.14(c)) gives i ∉ s ⊆ duo with |s|ₕ ≤ 2; 5.16(c), 5.17(a) and 5.17(b) give a dock on a stack W of V; 5.18(c) gives the located cube, with rows Reed and |Reed|ₕ ≤ rowCap (2.2(d)).

*Needs:* 2.2; 2.6; 2.7; 3.10; 4.11; 4.13; 4.14; 5.16; 5.17; 5.18; ExtractionOfGaussianFlags §§2.5 and 2.7; ExtractionOfGaussianFlagsPartII §4.15; the sections of HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII that the Dependencies of this layer list for this section.

Locators: OAI26lib Reef/Produce.lean (augment, produces).

*Status:* T1.

**Checks.**

- *The augmented type.* |A|ₕ = |U|ₕ + 3, which is locTier-moderate; the block of a mask a of U is a itself inside U ⊔ three points, disjoint from duo, and |f|ₕ ≤ |l|ₕ + 1. Equality holds, for two reasons: σ ↦ push(w, σ) is injective on l, because on is one point and site is injective, so push(w, σ) restricted to the sites is σ; and braid is not of the form push(w, σ), as push(w, σ) fixes the bits at the three new points. Only the inequality enters 5.19(b).

### Examples

A located cube whose flags are constants on an object of dimension 1, on a type U with |U|ₕ locPrice-moderate: X(S, x) = const_(λ·|S|ₕ) for a standard real λ ≠ 0. The gate and perm clauses hold with value 0, X(S, x) depending on |S|ₕ alone; flatness holds with value 0, since the quadrilateral gap of four constants x, y, z, w is (x − y + z − w)² and |a|ₕ − |b|ₕ + |c|ₕ − |e|ₕ = 0 whenever Rect(a, b, c, e); the signal is λ², not locPrice-tiny; and the tails vanish, as |λ|·|S|ₕ < Q_102 ≤ Q_(i+2) for 100 ≤ i by (S1). The growth clause at S = U asks λ⁴·|U|ₕ⁴ ≼_v(locPrice) (|U|ₕ + 1)³, which holds exactly when |U|ₕ is locPrice-moderate: on a larger U this family is not a located cube.

### Dependencies

5.15 uses 1.1, 2.2, 4.12, HyperfiniteLengthCategories §2.5; HyperfiniteLengthCategoriesPartIV §3.9; HyperfiniteLengthCategoriesPartVI §§4.13, 4.14, 4.15 and 4.16. 5.16 uses 2.2, 3.8, 4.12, 5.15 and HyperfiniteLengthCategoriesPartVI §4.16. 5.17 uses 2.2, 3.9, 5.15, HyperfiniteLengthCategoriesPartII §2.7; ExtractionOfGaussianFlagsPartIII §§1.1 and 2.16; HyperfiniteLengthCategoriesPartIII §4.17; HyperfiniteLengthCategoriesPartVI §§4.11, 4.13 and 4.14; ExtractionOfGaussianFlags §2.4. 5.18 uses 2.2, 2.6, 5.15, 5.17, HyperfiniteLengthCategoriesPartII §2.7; ExtractionOfGaussianFlagsPartIII §2.10; ExtractionOfGaussianFlags §2.7. 5.19 uses 2.2, 2.6, 2.7, 3.10, 4.11, 4.13, 4.14, 5.16–5.18, HyperfiniteLengthCategories §2.5; HyperfiniteLengthCategoriesPartII §2.7; ExtractionOfGaussianFlags §§2.5 and 2.7; ExtractionOfGaussianFlagsPartII §4.15.

## Layer 6: The first half of the extraction theorem

### 6.20 The first half of the extraction theorem

Let G and H be scales, C a length category at G, E one at H, O an object of C and P a recipient on E (ExtractionOfGaussianFlags §2.5(a)). If O is equipped for P (ExtractionOfGaussianFlags §2.5(b)) and O has no port (ExtractionOfGaussianFlags §2.5(c)), then Fields(O, P) holds (ExtractionOfGaussianFlags §2.7(f)): ledgerD ≤ G, G ≤ H, Produces(O), Writes(O) and Carries(O, P).

Route. ledgerD ≤ G and G < H come from equipment; Gossip(O) from ExtractionOfGaussianFlagsPartII §4.15(d), O being a stack of itself (ExtractionOfGaussianFlags §2.4(b)); Produces(O) from 5.19(b); Writes(O) from ExtractionOfGaussianFlagsPartII §3.11(b); Carries(O, P) from ExtractionOfGaussianFlagsPartII §5.26(c). The injectivity of id + id is used only in 5.19(b).

ExtractionOfGaussianFlagsPartVI composes this half with its second half, which turns Fields(O, P) into Output(P) (ExtractionOfGaussianFlagsPartVI §5.16(c)), into the extraction theorem that ExtractionOfGaussianFlags §2.8 states; the composition is ExtractionOfGaussianFlagsPartVI §5.17.

Comparison: OAI26TSF §13.2 (p. 352) outlines the proof of Theorem 13.5 (p. 350) in five steps: steps (1)–(2) correspond to Produces (ExtractionOfGaussianFlagsPartIII and Layers 2–5 here) and the opening of step (5) to Carries; the manuscript does not state the halves.

*Needs:* 5.19; ExtractionOfGaussianFlags §§2.4, 2.5 and 2.7; ExtractionOfGaussianFlagsPartII §§3.11, 4.15 and 5.26.

Locators: OAI26lib Fields.lean (Equipped.fields).

*Status:* T1.

### Examples

Every object equipped for a recipient and without a port; the theorem is the statement those hypotheses were made for, and its instances are those of ExtractionOfGaussianFlags §2.8.

### Dependencies

6.20 uses 5.19, ExtractionOfGaussianFlags §§2.4, 2.5 and 2.7; ExtractionOfGaussianFlagsPartII §§3.11, 4.15 and 5.26.

## Downstream consumers

- ExtractionOfGaussianFlagsPartVI uses 1.1(b) and 1.1(c) in its §2.4, to grade the stock of a located cube by shifted bins, and in its §5.17 composes 6.20 with its second half (its §5.16(c)) into the extraction theorem.
- ExtractionOfGaussianFlagsPartV uses 0.21, the general form of the quotient of 4.12(a); VerticalFluxReduction compares the quotient its strictifications induce with 0.21 at N = 0.
- ExtractionOfGaussianFlags names 5.19(b) and 6.20 as the proofs of Produces and of the first half; ExtractionOfGaussianFlagsPartII and ExtractionOfGaussianFlagsPartIII name 6.20 as the place where their results are combined.
- Through the extraction theorem: VerticalFluxReduction, VerticalFluxReductionPartII, VerticalFluxReductionPartIII and RestrictionToSynchronizedIntervalsPartVIII, and the assemblies of ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness.

## Scope and ownership

This roadmap owns the twenty sections 1.1–6.20 (the family's §§1–20, with their clause letters), and the two general statements 0.21 and 0.22. Boards, winners, zooms, grids and dragged families, nests and floats, marks, hits and quiet pairs, piers, rolls, docks, the reset, and the proofs of Produces and of the first half are its own.

- 0.21, the quotient of a lattice by an isotone valuation modulo a convex subgroup, belongs in ContinuousRankLatticesAndFiltrationsPartIII Layer 3, after ContinuousRankLatticesAndFiltrationsPartIII §3.3; it is stated here, at the generality that roadmap would state it, and ExtractionOfGaussianFlagsPartV cites it here.
- 0.22 is the stop lemma of 4.13(b) over any linearly ordered field; 4.13(b) is its case K = ℝˢ.
- The lattice form of Fano's theorem and its dual, for lattices of subgroups closed under sums, intersections and halving, is ProjectiveConfigurationTheorems §1.4, at the end of that roadmap's Layer 1, after Fano's theorem on diagonal points; 4.11(b) is its case Sub V.

Stated by other roadmaps and not restated here:

- the statements of stacks, recipients, equipment, having no port, located cubes, LocStep, Produces, Writes, Carries and Fields, and of the extraction theorem: ExtractionOfGaussianFlags §§2.4, 2.5, 2.7 and 2.8;
- gossip, Writes and Carries: ExtractionOfGaussianFlagsPartII §§3.11, 4.15 and 5.26;
- cubes, raw cubes and the raw cube theorem, masks, files, the deck, ren, the mean-square inequalities, moving blocks and freezing a sample on a stack: ExtractionOfGaussianFlagsPartIII §§1.1, 1.4, 1.8, 2.9–2.11 and 2.15–2.17;
- the second half and the composition into the extraction theorem: ExtractionOfGaussianFlagsPartVI §§5.16(c) and 5.17;
- internal types, transfer, testable types and legality: HyperfiniteLengthCategories; scales, R_G, small types, residue averages and sums, maxima and the constants Q_i, QS_i, Slack_i: HyperfiniteLengthCategoriesPartII; length categories, subobjects, dim, leakage, maps, quotients and hyperfinite products: HyperfiniteLengthCategoriesPartIII; flags, their operations, lifts, joint frames, moments and pairings: HyperfiniteLengthCategoriesPartIV; d, tail, excess, midpoints, quadGap, Rect, packets, tapes and menus, sectors and fat, slicings and their loss, and bins: HyperfiniteLengthCategoriesPartVI;
- balanced maps: SamplingFromExpandingNets §1.2;
- the real case of 0.21 and the relative-rank laws it reads in an ordered group: ContinuousRankLatticesAndFiltrationsPartIII §§2.1, 3.1–3.3 and HyperfiniteLengthCategoriesPartIII §0.21.

Compared, not stated: the manuscript's weak norm (2.4), its grouping of columns (2.7), its grading at one vertex (3.10), its Serre quotient and invertibility of two (4.11, 4.14), its uniform threshold (5.16), its normalised sectors (5.18) and its five-step outline (6.20).

## Exact supplier contracts

### From Mathlib

- `IsModularLattice` and `IsModularLattice.sup_inf_le_assoc_of_le` (`Mathlib/Order/ModularLattice.lean`): the modular law, and (x ⊔ y) ⊓ z ≤ x ⊔ (y ⊓ z) for x ≤ z; the instance on `OrderDual` (same file).
- `Prod.instLattice` (`Mathlib/Order/Lattice.lean`): the componentwise lattice on a product; Mathlib has no modular-lattice instance on products, and 4.12(a) proves modularity componentwise.
- `Equiv.Perm.extendDomain` (`Mathlib/Logic/Equiv/Basic.lean`): extension of a permutation along an embedding, used in 2.6(a) before transfer.
- `Antitone`, `Lattice`, `OrderBot`, `LinearOrder`, `Field`, `IsStrictOrderedRing`, `AddCommGroup`, `IsOrderedAddMonoid`, `Multiplicative`: the order and algebraic classes of 0.21 and 0.22.
- `AddSubgroup` and `Set.OrdConnected` (`Mathlib/Algebra/Group/Subgroup/Defs.lean`, `Mathlib/Order/Interval/Set/OrdConnected.lean`): a convex subgroup N of 0.21 is an additive subgroup whose carrier is order-connected; `LatticeHom` (`Mathlib/Order/Hom/Lattice.lean`): the quotient map of 0.21(ii) is a lattice homomorphism.
- `Antisymmetrization` and `toAntisymmetrization` (`Mathlib/Order/Antisymmetrization.lean`): the quotient of a type by the equivalence of a preorder r (a r b and b r a), with its quotient map; it carries L_N of 0.21, r being the preorder ≼ of 0.21(i) and not the order of L, and the partial order on it is the one 0.21(ii) defines.

### From Tau Ceti

- `TauCeti.ConvexSubgroup` (`TauCeti/Algebra/Order/Group/ConvexSubgroup.lean`): a subgroup of a partially ordered group that is order-convex; multiplicative, so an additive Λ is read through `Multiplicative`.
- `TauCeti.ConvexSubgroup.quotientLinearOrder` and `TauCeti.ConvexSubgroup.quotientIsOrderedMonoid` (same file): for a commutative linearly ordered group, the quotient by a convex subgroup is linearly ordered, compatibly with the group law; used in 0.21(iii).

### From TauCetiRoadmap.HyperfiniteLengthCategories

§2.5 (transfer and the quotation ★), §3.6 (internal types and maps), §3.7 (hyper arithmetic: ℝˢ is a linearly ordered field), §3.8 (testable types), §4.9 (legal elements and families). Assumed: the closure rules of legality used tacitly in every route.

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartII

§1.1 (≼_g and ≺_g), §1.2 (scales, their order, G-moderate and G-tiny elements, with §1.2(d)), §2.6 (R_G, val and res, with §2.6(a)–(b)), §2.7 (small types, §2.7(d)), §3.8 (maxima of legal families, §3.8(e)), §4.12 (residue sums and averages, §4.12(d)), §5.14 (Q_i, QS_i, Slack_i, SlackS_i, idx, with §5.14(b)–(d)).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartIII

§0.21 (the relative-rank laws read in an ordered abelian group), §2.4 (length categories at a scale), §2.7 (the leakage D(U, W) = dim U − dim(U ⊓ W) of zones), §2.8 (leakage of zones), §3.9 (subobjects, Sub V a bounded modular lattice of subgroups with ⊓ = ∩ and ⊔ = +, dim with (V1) and strict increase, and the leakage of subobjects, written lk here, §3.9(c)), §3.13 (injective, surjective and bijective maps), §3.14 (subobjects as objects, quotients, leakage of subobjects), §4.15 (hyperfinite products), §4.17 (dim Π = Σ dim).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartIV

§1.2 (flags, within [a, b], boxes), §1.4 (+, shift, scale, clamp, with §1.4(d)), §2.5 (layer integrals and the levelwise comparison, §2.5(f)), §2.6 (lifts, linear in the function), §2.7 (the trace tr, over and d₁), §3.9 (the joint frame of two flags), §3.10 (moment and pair, and their formulas in a frame, §3.10(c)–(d)), §3.11 (bounds by boxes, §3.11(c)).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartVI

§2.5 (tail at 0, §2.5(d)), §2.7 (monotonicity, triangle inequality and scaling of tail, §2.7(a)), §3.10 (d, tail and pair of flags, d² = pair + pair − 2pair, §3.10(a)–(b)), §4.11 (products pi of flags), §4.13 (mid, the CN inequality, quadGap, excess, Rect, packets, tapes, menus, sew, align and pure, §4.13(a)–(e)), §4.14 (sectors, obj, see, fat, norm of a midpoint, §4.14(a)–(d)), §4.15 (slicings and their loss, §4.15(a)–(d)), §4.16 (bins, trim and the moment estimate, §4.16(a) and (c)).

### From TauCetiRoadmap.SamplingFromExpandingNets

§1.2(a): balanced internal maps and the invariance of averages along them.

### From TauCetiRoadmap.ContinuousRankLatticesAndFiltrationsPartIII

§2.1 (relative ranks: rel ≥ 0, rel(a, b) = 0 for a ≤ b, val(a) − val(b) = rel(a, b) − rel(b, a), the triangle inequality and the inequality for ⊓ and ⊔, §2.1(b)–(d), (h)), §3.1 (metric lattices and strict increase), §3.2 (a lattice with a positive valuation is modular), each read in an ordered abelian group through HyperfiniteLengthCategoriesPartIII §0.21; §3.3 is the real case of 0.21.

### From TauCetiRoadmap.ProjectiveConfigurationTheorems

§1.3 (Fano's theorem on diagonal points), in the Checks and the classification of 4.11. §1.4 (the lattice form of Fano's theorem, at the end of its Layer 1, configuration theorems over a division ring), used in 4.11(b): let M be an abelian group and L a set of subgroups of M closed under ∩ and +, such that 2x ∈ S implies x ∈ S for S ∈ L and x ∈ M (for instance the submodules of a module over a ring in which 2 is a unit, in particular the subspaces of a left vector space over a division ring in which 2 ≠ 0, or the subgroups of a finite abelian group of odd order). Then for X, A, B, D ∈ L: X ∩ (A + B + D) ⊆ (X + A) ∩ (B + D) + (X + B) ∩ (D + A) + (X + D) ∩ (A + B), and (X ∩ A + B ∩ D) ∩ (X ∩ B + D ∩ A) ∩ (X ∩ D + A ∩ B) ⊆ X + A ∩ B ∩ D. Its Lean statement, in the companion file of that roadmap, takes an additive commutative group M and a set of `AddSubgroup M` closed under ⊓, ⊔ and halving.

### From TauCetiRoadmap.ExtractionOfGaussianFlags

Its Conventions (the constants ledgerD, locPrice, locTier, rowCap), §2.4 (stacks, and their closure under injections, surjections, isomorphisms, sectors, powers and products, §2.4(b)), §2.5 (recipients, equipment, having no port, §2.5(a)–(c)), §2.7 (LocStep, located cubes, Produces, Writes, Carries and Fields, §2.7(a)–(c), (e), (f)), and §2.8 (the statement of the extraction theorem), named in prose.

### From TauCetiRoadmap.ExtractionOfGaussianFlagsPartII

§3.11 (Writes(O) for an equipped O, §3.11(b)), §4.15 (Gossip, §4.15(c), and gossip on every stack of an equipped object, §4.15(d)), §5.26 (Carries(O, P) for an equipped O, §5.26(c)).

### From TauCetiRoadmap.ExtractionOfGaussianFlagsPartIII

Its Conventions (β, cols, short, D, E, Γ), §1.1 (types with air, Col, Row, vertices, §1.1(a)–(b)), §1.4 (ren), §1.8 (files), §2.9 (masks), §2.10 (the mean-square inequalities), §2.11 (the deck), §2.15 (moving blocks, §2.15(a)), §2.16 (freezing a sample, §2.16(a)), §2.17 (cubes, focused and local permutations, μ, raw cubes, and the raw cube theorem, §2.17(c)).

## References

- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, December 19, 2026 edition; repository openai/math, folder preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026. Machine-written, not refereed. Theorem 13.5 (p. 350); §13.2 (p. 352); §13.2.5 (pp. 361–365) with its paragraphs "Finding a scale with positive mass away from zero" (pp. 361–362), "Grading by the scores at one vertex" (pp. 362–363), "Overlap forced by the Fano plane" (pp. 364–365) and "Retaining a positive second moment on the interval" (p. 365); Definition 13.11 (p. 361); Definition 13.13 (p. 365).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI, commit 25d68c0; files under lean/OAI/NumberTheory/EllipticRank/XTR named at each section. Machine-written, not refereed; read as text.
