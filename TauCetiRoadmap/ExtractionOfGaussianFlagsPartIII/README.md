# Roadmap: extraction of Gaussian flags, part III: from a failed Poincaré inequality for flags to a raw cube

**Summary.** The results this roadmap ultimately serves are arithmetic, stated given named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the line Re s = 1 (ZerosOfEllipticLFunctions), the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing), and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). Their formal proofs pass through the vertical flux reduction of VerticalFluxReductionPartIII, one of whose two inputs is the extraction theorem for Gaussian flags, stated in ExtractionOfGaussianFlags and proved in ExtractionOfGaussianFlagsPartVI from the first half of ExtractionOfGaussianFlagsPartIV, which starts from the raw cube theorem proved here.

The setting is the hyperreal universe of HyperfiniteLengthCategories: a scale G with residue field R_G and an object V of a length category at G, whose flags carry an L² distance and midpoints. A *net*, an internal family of permutations of a vertex type indexed by seeds, expands on V if every family of flags within [0, 1] has variance at most 100 times its edge energy, up to an error negligible at a clock. V has *no port* if dim V = 1, id + id is injective and, at a clock of the size of the scale ledgerD, no net of the port's sizes expands on V; it has the *gossip property* if midpoint recursions of its flags run to any precision for up to iterCap steps.

The headline theorems:

- *The power law.* If no net of the port's sizes expands on V at a clock c and V has the gossip property, then for every n moderate at G with 1 ≤ n ≤ iterCap, every net g on testable nonempty types (its draws and tosses of length n testable) whose n-step lazy walk fits the room of c has a family X of flags within [0, 1], of variance not negligible at the clock, with res(n)·edge(g, X) ≤ 100·variance(X).
- *The charge theorem.* If ledgerD ≤ G and V has no port and the gossip property, then every file f (one permutation of bit strings per column) has flags X within [0, 1] indexed by bit matrices and a price r > 0, not ledgerD-tiny, with variance(X) = cols·r, energy at most r/cols⁸ under every renaming of columns and every gate of the file, and at most 2⁸⁰·r under every flip of one column.
- *The raw cube theorem.* Under the same hypotheses every file f has a stack W of V (built from V by powers and sectors), a cube Z of flags of W indexed by sets of columns and bit matrices, and such a price r with, normalised by dim W and for sets among the first β³ columns: each singleton at mean squared distance at least r/10⁶ from the empty set, each set S at most 2¹⁰⁰·r·(|S| + 1), and gate, renaming and rectangle errors at most r/β³⁷.
- *Two-sided sampling.* For a finite set I and a real b ≥ 10 with log|I| ≤ b, and functions f(i, ·) bounded by b on the support of a finitely supported probability P, every n ≥ b⁸ admits n points of the support whose empirical means are within 1/b of every E_P f(i, ·). Its residue form freezes the statistics of a run on a power of V.

HyperfiniteLengthCategories and its Parts supply the universe, residue sums, length categories and flags; SamplingFromExpandingNets clocks, nets and ports; ExtractionOfGaussianFlags stacks and the absence of a port; ExtractionOfGaussianFlagsPartII the gossip property; CATZeroSpaces the averaged quadrilateral inequality for commuting permutations, whose form for flags controls the energies here.

Below, Layer 1 turns a failed port into a charge by smoothing a non-expanding witness along a lazy walk; Layer 2 turns a charge into a raw cube by midpoint runs over masks of columns, a drift argument and sampling.

## Conventions

- **Numbering.** The family's short references number this roadmap's sections §1–§17, with clause letters, and the other parts cite them at the ids of this roadmap's layers. Section N is section k.N here, k its layer: §§1–8 are 1.1–1.8 and §§9–17 are 2.9–2.17, and every clause letter is kept, so §17(c) is 2.17(c) and §10(a) is 2.10(a). The clauses 1.3(f), 1.6(e), 1.7(a), 2.10(c) and 2.16(c) have no counterpart in that numbering: the first four state for every object the estimates that the clauses beside them state for dim V = 1, the first, second and fourth with constants that grow with dim V and the third with the constants of 1.7, and 2.16(c) is the standard two-sided sampling lemma behind 2.16(a).
- **The suppliers' sections.** HyperfiniteLengthCategories and its Parts II, III, IV and VI, ExtractionOfGaussianFlags and ExtractionOfGaussianFlagsPartII are cited at the ids of their layers: in each, the section with minor id N is the one the family's short references number §N, so the family's short reference §12(d) to the second part is HyperfiniteLengthCategoriesPartII §4.12(d), the absence of a port is ExtractionOfGaussianFlags §2.5(c) and the gossip property is ExtractionOfGaussianFlagsPartII §4.15(c). The *Needs:* lines cite the sections of this roadmap, of SamplingFromExpandingNets, of ApproximateNashEquilibria and of CATZeroSpaces and the Mathlib declarations directly; the sections of HyperfiniteLengthCategories and its Parts, of ExtractionOfGaussianFlags and of ExtractionOfGaussianFlagsPartII that a section needs are listed, signed, section by section in the `### Dependencies` of its layer, and its *Needs:* line names those roadmaps in a closing clause that points there.
- **Notation from the other roadmaps.** Internal types and maps, the quotation ★ and transfer, [n], the internal cardinality |A|ₕ, ℕˢ, ℝˢ, testable types and legal families are those of HyperfiniteLengthCategories §§2.5, 3.6, 3.8 and 4.9–4.12. The relations ≼_g, ≺_g and ≤ₐ_g, scales with value v(G), moderate and tiny elements, testability as |I|ₕ ≼_H 1, R_G with val and res, small types and internal approximation of legal families, legal extrema, internal probabilities and residue expectations E^R_P, residue sums Σ and averages avg, exact telescoping, the sequences Q_i, QS_i, Slack_i, SlackS_i and Cloud_i, and the group HPerm(I) of internal permutations are those of HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 2.7, 3.8, 4.10–4.13 and 5.14. Length categories at G (signatures suppressed), objects, Sub, dim and hyperfinite products Π with their dimension are those of HyperfiniteLengthCategoriesPartIII §§2.4, 3.9 and 4.15–4.17. Flags, "within [a, b]", const_a, + and scale are those of HyperfiniteLengthCategoriesPartIV §§1.2–1.4. The distance d of flags, mid(X, Y) = scale(X + Y, 1/2) with the CN inequality and the two-pair bound, quadGap, Rect, hyperproducts pi of flags, and bits, packets on U (internal maps U → Bit), tapes (internal maps from rows to packets), sew, align, "preserves", "pure" and himage are those of HyperfiniteLengthCategoriesPartVI §§3.10, 4.11 and 4.13. Clocks c with q = 2^L and d = res q, balanced maps, decks with write and cap, nets with variance and edge, expansion and Port(c, V), and the gap of two families are those of SamplingFromExpandingNets §§1.1, 1.2, 1.6 and 2.8. The constants ledgerD = QS_510000000 and iterCap = Slack_680000000, stacks Stack(V, W) and NoPort(V) are those of ExtractionOfGaussianFlags, Conventions and §§2.4–2.5; Gossip(V) and the propagation of bounds are those of ExtractionOfGaussianFlagsPartII §§4.15(c) and 1.2(d).
- **Standing data.** G is a scale, C a length category at G, and V, W are objects of C. Families are legal and averages are residue averages over testable nonempty internal types unless a sentence says otherwise. Division in R_G is total, with x/0 = 0; the statements that divide by dim W assume 1 ≤ dim W. ε, δ, φ, μ, r and the bounds b, p, c are elements of R_G.
- **Energies, mean squares and gaps.** For flags x, y of V, e(x, y) = d(x, y)². For families x, y, z, w : I → flags of V:
  - D(x, y) = avg_i e(x_i, y_i), the gap of SamplingFromExpandingNets §2.8;
  - for g ∈ HPerm(I), E_x(g) = D(x, x∘g) = avg_i e(x_i, x_(g i)), the *energy* of g;
  - variance(x) = avg_i avg_i′ e(x_i, x_i′) and, for a net p with seeds J, edge(p, x) = avg_j E_x(p(j)) (SamplingFromExpandingNets §1.6(a));
  - Γ(x, y, z, w) = D(x, y) + D(y, z) + D(z, w) + D(w, x) − D(x, z) − D(y, w) = avg_i quadGap(x_i, y_i, z_i, w_i) ≥ 0 (HyperfiniteLengthCategoriesPartVI §4.13(c)).

  Witness of the cyclic order in Γ: Γ(x, y, y, x) = 0 for all x, y, while Γ(x, y, x, y) = 4D(x, y); for dim V = 1 and constant families x = const_0, y = const_1 the second is 4.
- **Sizes.** They are elements of ℕˢ built from the base β; δ, φ and μ depend on a price r.

  | Size | Value | Role |
  | --- | --- | --- |
  | β | Slack_700000000 | the base; ρ = SlackS_700000000 is its scale |
  | cols | β^100 | columns of a bit matrix |
  | height | cols⁵ | rows of a piece |
  | chunks | 2^60·cols^10 | pieces of rows |
  | ℓ | cols^11 | length of the lazy walk of the charge (the library's steps) |
  | short | β³ | columns of the deck |
  | rounds | β^50 | rounds of a run |
  | φ, δ, μ | r/res(cols)^10, r/res(cols)⁸ = r/res(β)^800, r/res(β)^37 | midpoint error of a run, unit of stability, error of a raw cube |

  The comparisons use three facts, written (S1)–(S3). (S1) β is infinite, and Q_510000000, which is equivalent to v(ledgerD), and Slack_680000000 = iterCap exceed every standard power of β (HyperfiniteLengthCategoriesPartII §5.14(c)–(d): Slack_0 = Q_510000000 and 1 ≺_(Slack_j) Slack_i for i < j); so ρ ≤ ledgerD, every size of the table is ledgerD-moderate, and ℓ, rounds ≤ iterCap. (S2) Slack_1 exceeds every standard power of β, Cloud_1 = exp(Slack_1) lies below the horizon, and log 2 ≤ 1 (HyperfiniteLengthCategoriesPartII §5.14(a), (d)). (S3) For G ≥ ρ every size of the table is G-moderate, res is multiplicative on them (HyperfiniteLengthCategoriesPartII §2.6(b)) and res(β) exceeds every standard number; so a comparison of residues of the sizes with standard coefficients is a comparison of exponents of res(β). Witness: cols·chunks = 2^60·ℓ, as β^100·2^60·β^1000 = 2^60·β^1100.
- **Directions.** ren(p) moves column i to column p(i): ren(p)(x)(r, p(i)) = x(r, i). Witness: for three columns, p the cycle 0 ↦ 1 ↦ 2 ↦ 0 and x with a single 1, in column 0 of a row r, ren(p)x has its 1 in column 1 = p(0); the other reading ren(p)(x)(r, i) = x(r, p(i)) would put it in column 2 = p⁻¹(0). The right walk of 1.5 composes each new step on the right: rw(t + 1) = rw(t)∘σ_t, so the latest step acts first on a vertex (witness in 1.5, Checks).
- **Words with two meanings.** Each object has its own name in prose. The *draws* Draw_n(J) are the decks of SamplingFromExpandingNets §1.2(b); *the deck* is the set of the first short columns (2.11), as the other parts of the family cite it. The *right walk* rw of 1.5 is not the walk of SamplingFromExpandingNets §2.9, which composes each new step on the left; the two agree in law. A *smoothing* (1.6, the library's trail) is a family of flags, not a trail of SamplingFromExpandingNets §2.9, which is a deck of seeds and bits. Seeds_n(J) is the type of seeds of the right-walk net (the library's Route). The *column flip* cflip(i, u) (the library's single) is not the injection single of HyperfiniteLengthCategoriesPartIII §4.15, and the *piece flip* pflip(i, j, u) (the library's grain) is not a grain of HyperfiniteLengthCategoriesPartIV §1.1. The column interval Col[a, b) (the library's span) is not the flag span of HyperfiniteLengthCategoriesPartIV §1.4, and the type Lengths = [short + 1]² (the library's Pair) is not the pairing of HyperfiniteLengthCategoriesPartIV §3.10. The potential pot(t) of 2.13 (the library's weight) is not the weight of a chart. D is the mean square above, not the leakage of HyperfiniteLengthCategoriesPartIII, which this roadmap does not use. A *charge* (1.8) is not the charge of a trial in ExtractionOfGaussianFlags §3.12, the *road reading* Y♭ of 2.17 is not the reading of a concert by a template (ExtractionOfGaussianFlags §2.9(d)), and the *fare* of 2.13 (the library's toll) is not the toll of a sector in ExtractionOfGaussianFlagsPartII. ℓ is the walk length; d alone is res q, and with two flags d(X, Y) is the distance.
- **Statuses and sources.** Every section carries a status. *T1*: the route written is complete from Mathlib, the cited sections of the named roadmaps and earlier sections; the routes include the comparisons of constants. Every statement of 1.1–2.17 except the clauses written here (1.3(f), 1.6(e), 1.7(a) and 2.10(c)) has a declaration with a closed term in the collection's Lean development (OAI26lib, folder lean/OAI/NumberTheory/EllipticRank/XTR at commit 25d68c0) and is proved there; its files and declarations are named at the section in plain type, as the library's names and not as Lean names of this roadmap. The manuscript OAI26TSF is cited by printed number and page and is compared, never used. Both texts are machine-written and unrefereed.
- **Formal statements.** The power law (1.7), the charge theorem (1.8(b)), the raw cube theorem (2.17(c)) and the residue form 2.16(a) of two-sided sampling are about length categories at a scale, flags, nets, ports, stacks, residue averages and the gossip property, whose carriers are planned in HyperfiniteLengthCategories and its Parts, SamplingFromExpandingNets and ExtractionOfGaussianFlags and its Part II, and are in neither pinned library; the module docstring of the roadmap's Lean file names them as not statable at the pins, with the carriers they need. The standard form 2.16(c) of two-sided sampling lives over finite types and real numbers, and the Lean file states it against the pinned Mathlib as `exists_sample_abs_sub_tsum_le`. The finite permutation facts behind 2.9(b) and 2.15(a) are README statements only, being extensions of injections that Mathlib `Equiv.Perm.exists_extending_pair` provides. The file declares no sorry'd data and sets no option.

## Layer 1: From a failed port to a charge

This layer sizes the bit matrices on which the charge lives and the seeds of its generator, turns the failure of a port into a family of flags that one net of the right sizes does not smooth, smooths that family by midpoint steps with errors along a lazy walk, proves that the result has small edge energy relative to its variance (the power law), and splits the edge energy of a mixed generator into the energies of column renamings, row gates and column flips (the charge).

### 1.1 Types with air; bit matrices and their generators; the room of a clock

(a) *Air.* An internal type I has *air* if it is internally finite with |I|ₕ ≤ 2^n for some ρ-moderate n ∈ ℕˢ. Prove: types small at ρ have air; the product of two types with air has air; the internal maps from a type small at ρ into a type with air, and the internal finite subsets and the internal permutations of a type small at ρ, form types with air; a type with air is testable, and log|I|ₕ is ρ-moderate. Call G *breezy* if ρ ≤ G; then every type small at ρ is small at G.

(b) *Bit matrices.* Put Col = [cols], Depth = [height], Piece = [chunks] and Row = Piece × Depth; they are small at ρ and nonempty, and |Row|ₕ = chunks·height = 2^60·cols^15. A *vertex* is a tape with positions Col and rows Row, that is, a bit matrix with rows Row and columns Col; Vertex is their type. Gen = Bit × (HPerm(Col) × (Bit × (Col × (Piece × packets on Depth)))) is the type of seeds of the mixed generator of 1.8. For an internal type J, Draw_n(J) is the type of *draws* of length n over J (internal maps [n] → J, the decks of SamplingFromExpandingNets §1.2(b)), Toss_n = Draw_n(Bit), and Seeds_n(J) = Draw_n(J) × Toss_n. Prove: |Vertex|ₕ = 2^(cols·chunks·height), |Gen|ₕ ≤ 2^(3·height) and |Seeds_ℓ(Gen)|ₕ ≤ 2^((3·height + 1)·ℓ).

(c) *The room of a clock.* For a clock c at G and internal types I, J, Room(c, I, J) says: there are h, s ∈ ℕˢ with 2^50 ≤ h ≤ q, 2^40·s ≤ h, |I|ₕ = 2^h and |J|ₕ ≤ 2^s. Prove: if v(ledgerD) ≼_q 1, then Room(c, Vertex, Seeds_ℓ(Gen)).

*Proof route.* (a) If |I|ₕ ≤ 2^n with n ρ-moderate, then n ≤ β^k for a standard k and β^k ≤ Slack_1 (S2), so |I|ₕ ≤ 2^n ≤ exp(n) ≤ Cloud_1, which is below the horizon; hence |I|ₕ ≼_H 1 and I is testable (HyperfiniteLengthCategoriesPartII §1.2(e)), and log|I|ₕ ≤ n·log 2 ≤ n. A type small at ρ has |I|ₕ ≤ v(ρ)^k ≤ 2^n with n = k·⌈log₂ v(ρ)⌉. Exponents add for products and multiply by |I|ₕ for maps; the subsets give 2^(|I|ₕ) and the permutations |I|ₕ! ≤ 2^(|I|ₕ²): transfer (HyperfiniteLengthCategories §2.5) of Mathlib `Nat.card_prod`, `Nat.card_fun`, `Fintype.card_finset`, `Nat.card_perm` and `Nat.factorial_le_pow` (n! ≤ nⁿ ≤ 2^(n²)). Breezy: small at ρ implies small at every G ≥ ρ (HyperfiniteLengthCategoriesPartII §4.12(a)). (b) Transfer of the cardinality of products and of maps: |Vertex|ₕ = (2^cols)^(chunks·height); |Gen|ₕ = 2·cols!·2·cols·chunks·2^height ≤ 2^(2 + cols² + cols + 2·height) ≤ 2^(3·height), using cols! ≤ 2^(cols²), cols ≤ 2^cols, chunks ≤ 2^height and 2 + cols² + cols ≤ height = cols⁵ (S1); |Seeds_ℓ(Gen)|ₕ = |Gen|ₕ^ℓ·2^ℓ. (c) Take h = cols·chunks·height = 2^60·β^1600 and s = (3·height + 1)·ℓ. Then 2^50 ≤ h; cols·chunks = 2^60·ℓ gives h = 2^60·ℓ·height ≥ 2^40·4·height·ℓ ≥ 2^40·s. For h ≤ q: v(ledgerD) ≤ q^k for a standard k by hypothesis, and Q_510000000 ≤ v(ledgerD)^m for a standard m (the two are equivalent, HyperfiniteLengthCategoriesPartII §5.14(c)); h^(km) = 2^(60km)·β^(1600km) < Q_510000000 by (S1), so h^(km) < q^(km) and h < q.

*Needs:* SamplingFromExpandingNets §§1.1 and 1.2; Mathlib `Nat.card_prod`, `Nat.card_fun`, `Fintype.card_finset`, `Nat.card_perm`, `Nat.factorial_le_pow`; the sections of HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

**Checks.**

- *Air is stronger than testability.* An internally finite type of internal cardinality 2^(Slack_1) is testable, since 2^(Slack_1) ≤ Cloud_1 lies below the horizon (S2), but it has no air: every ρ-moderate n is below a standard power of β, which Slack_1 exceeds.
- *The walk cannot be much longer.* At n = ℓ, h = 2^60·β^1600 and s ≤ 4·height·ℓ = 4·β^1600, so 2^40·s ≤ 2^42·β^1600 ≤ h with a factor 2^18 to spare. For the seeds Seeds_n(Gen) with n = 2^20·ℓ, every admissible s has 2^s ≥ |Seeds_n(Gen)|ₕ ≥ 2^((height + 1)·n), as Gen contains the packets on Depth; so s > 2^20·β^1600, 2^40·s > h, and Room(c, Vertex, Seeds_n(Gen)) fails.

Status: T1. Locator: OAI26lib, Current/Air.lean (base, root, Air, Air.log, the Air instances, pen, Breeze, lift_small); Current/Kit.lean (cols, height, chunks, steps, Col, Depth, Piece, Row, Vertex, SumSeed, Gen, vertex_size, gen_size, route_size, room); Current/Room.lean (Room); Current/Mask.lean (Draw); Current/Cycle.lean (Toss, Route); proved in the collection's Lean development.

### 1.2 A non-expanding witness for every net in the room

Let c be a clock at G, I and J testable nonempty internal types with Room(c, I, J), V an object with Port(c, V) false, and g a net with vertices I and seeds J. Then some legal F : I → flags of V, every F(i) within [0, 1], has variance(F) ≤ₐ_d 50·edge(g, F) false.

*Proof route.* Let h, s be as in Room, and t = min(s, ⌊log₂|J|ₕ⌋ + 1); then t ≤ s and |J|ₕ ≤ 2^t ≤ 2|J|ₕ (transfer, HyperfiniteLengthCategories §2.5). K = [2^t] is testable and nonempty and has an internal surjection π : K → J (transfer). The net g∘π has vertices I and seeds K with |I|ₕ = 2^h, |K|ₕ = 2^t and 2^40·t ≤ h, so it does not expand on V at d (SamplingFromExpandingNets §1.6(c)): some F within [0, 1] has variance(F) ≤ₐ_d 100·edge(g∘π, F) false. For f ≥ 0 on J, the hyperfinite sum of f∘π over K is at least that of f over J (a section of π) and |K|ₕ ≤ 2|J|ₕ, so avg_J f ≤ 2·avg_K f∘π, by transfer for an internal approximation of f (HyperfiniteLengthCategoriesPartII §§2.7(b) and 4.12(b), (d)). Hence 50·edge(g, F) ≤ 100·edge(g∘π, F), and variance(F) ≤ₐ_d 50·edge(g, F) would give variance(F) ≤ₐ_d 100·edge(g∘π, F) (HyperfiniteLengthCategoriesPartII §1.1(b)).

*Needs:* §1.1; SamplingFromExpandingNets §§1.1 and 1.6; the sections of HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII and HyperfiniteLengthCategoriesPartIV that the Dependencies of this layer list for this section.

**Checks.**

- *The factor 2 of the padding.* For J = {a, b, c} and π : [4] → J sending 0, 3 to a, 1 to b and 2 to c, the indicator f of b has avg_J f = 1/3 and avg_K f∘π = 1/4: the bound avg_J f ≤ 2·avg_K f∘π = 1/2 holds and would fail without the factor 2; this is why the witness has the constant 50 where the port has 100.

Comparison: this is the definition of SamplingFromExpandingNets §1.6(c) unfolded, with the seeds padded to a power of 2.

Status: T1. Locator: OAI26lib, Current/Room.lean (avg_lift, dyad, surj, Room.witness); proved in the collection's Lean development.

### 1.3 Energies of permutations: perturbation, one noisy midpoint step, commuting involutions

Let I be a testable nonempty internal type, X : I → flags of V, and g, h ∈ HPerm(I).

(a) For flags x, y, z, w of V: e(x, z) ≤ 2e(x, y) + 2e(y, z), and e(x, y) ≤ 1 if dim V = 1 and x, y are within [0, 1] (SamplingFromExpandingNets §2.8, its display and (d)). Prove: if dim V = 1, x and y are within [0, 1] and d(x, z) + d(y, w) ≤ ε, then e(x, y) ≤ e(z, w) + 2ε; and if dim V = 1, x and w are within [0, 1] and d(x, mid(y, z)) ≤ ε, then e(x, w) ≤ (e(y, w) + e(z, w))/2 − e(y, z)/4 + 2ε.

(b) For every Y : I → flags of V, variance(X) ≤ 4·variance(Y) + 6·avg_i e(Y_i, X_i). If dim V = 1, every X_i and Y_i is within [0, 1] and d(Y_i, mid(X_i, X_(g i))) ≤ ε for every i, then variance(Y) ≤ variance(X) − E_X(g)/2 + 4ε.

(c) E_X(1) = 0 ≤ E_X(g) = E_X(g⁻¹); E_X(gh) ≤ 2E_X(g) + 2E_X(h); and if h∘h = 1 and hg = gh, then E_X(gh) ≤ E_X(g) + E_X(h).

(d) Let J be small at G, γ a legal map from the internal predicates on J to HPerm(I), and η_j (j ∈ J) a legal family of involutions of I, with γ(∅) = 1 and γ(s + j) = γ(s)∘η_j = η_j∘γ(s) whenever j ∉ s. Then E_X(γ(J)) ≤ Σ_j E_X(η_j).

(e) Let J be testable and nonempty, γ : J → HPerm(I) legal and π ∈ HPerm(J) with γ(π j) = g∘γ(j) for every j. Then E_X(g) ≤ 4·avg_j E_X(γ(j)).

(f) *Every object.* Without the hypothesis dim V = 1, the third and fourth claims of (a) and the second claim of (b) hold with (1 + dim V)·ε in place of 2ε and 2(1 + dim V)·ε in place of 4ε. At dim V = 1 these are those claims of (a) and (b). The second claim of (a) keeps its hypothesis dim V = 1; for every object, flags within [0, 1] have e(x, y) ≤ dim V instead (SamplingFromExpandingNets §2.8(d)).

*Proof route.* (a) The first two claims are SamplingFromExpandingNets §2.8. For the third, a = d(x, y) ≤ 1 and b = d(z, w) satisfy a − b ≤ ε (triangle inequality, HyperfiniteLengthCategoriesPartVI §4.13(a)), and a² − b² = 2a(a − b) − (a − b)² ≤ 2a·max(a − b, 0) ≤ 2ε. For the fourth, apply the third to the pairs (x, w) and (mid(y, z), w), then the CN inequality (HyperfiniteLengthCategoriesPartVI §4.13(b)). (b) e(X_i, X_j) ≤ 2e(X_i, Y_i) + 4e(Y_i, Y_j) + 4e(Y_j, X_j) by (a), averaged over i and j. For the step, put c = E_X(g)/4 − 2ε: every w within [0, 1] has avg_i e(w, Y_i) ≤ avg_i e(X_i, w) − c, by the fourth claim of (a) and avg_i e(X_(g i), w) = avg_i e(X_i, w) (reindexing, HyperfiniteLengthCategoriesPartII §4.12(d)); apply this at w = Y_i, exchange the averages, and apply it at w = X_j. (c) Termwise and by reindexing along g and h. For the third claim, average quadGap(X_i, X_(g i), X_(gh i), X_(h i)) ≥ 0 (HyperfiniteLengthCategoriesPartVI §4.13(c)) over i: by hh = 1, hg = gh and reindexing, the four sides average to E(g), E(h), E(g), E(h) and both diagonals to E(gh). (d) μ(s) = E_X(γ(s)) has μ(∅) = 0 and μ(s + j) ≤ μ(s) + E_X(η_j) by (c); exact additive telescoping over internal predicates (HyperfiniteLengthCategoriesPartII §4.13(d)). (e) g = γ(π j)∘γ(j)⁻¹, so E_X(g) ≤ 2E_X(γ(π j)) + 2E_X(γ(j)) by (c); average over j and reindex along π. (f) e(x, y) ≤ dim V within [0, 1] (SamplingFromExpandingNets §2.8(d)), so a ≤ √(dim V) and 2a·max(a − b, 0) ≤ 2√(dim V)·ε ≤ (1 + dim V)·ε, as (1 − √(dim V))² ≥ 0 (square roots in R_G, HyperfiniteLengthCategoriesPartII §2.6(c)); the rest as for (a) and (b), with c = E_X(g)/4 − (1 + dim V)·ε.

*Needs:* SamplingFromExpandingNets §2.8; CATZeroSpaces §1.4; the sections of HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII, HyperfiniteLengthCategoriesPartIV and HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

**Checks.**

- *Commutation is needed in (c).* Let dim V = 1, I = {0, 1, 2}, X = (const_0, const_1, const_2), g the transposition of 0 and 1 and h that of 1 and 2, two involutions that do not commute. E_X(g) = E_X(h) = 2/3, and gh is the 3-cycle 0 ↦ 1 ↦ 2 ↦ 0 with E_X(gh) = (1 + 1 + 4)/3 = 2 > 4/3 = E_X(g) + E_X(h); the second claim, 2 ≤ 8/3, holds.
- *One exact step on two points.* For dim V = 1, I = {0, 1}, X = (const_0, const_1), g the swap and Y_i = mid(X_i, X_(g i)) = const_(1/2) (ε = 0): variance(X) = 1/2, E_X(g) = 1 and variance(Y) = 0 = 1/2 − 1/2, so the second claim of (b) is an equality.
- *The constant grows with dim V.* Let dim V = 4, x = z = const_0, y = const_1 and w = const_(1−t) for a standard 0 < t < 1, so that ε = d(y, w) = 2t. Then e(x, y) − e(z, w) = 4 − 4(1 − t)² = 8t − 4t², which exceeds 2ε = 4t: the third claim of (a) fails at dim V = 4, while (f) allows (1 + 4)·2t = 10t. Here also e(x, y) = 4 > 1, so the second claim of (a) fails without its hypothesis dim V = 1, while e(x, y) ≤ dim V holds with equality.
- *The empty index.* In (d) with J empty, γ(J) = γ(∅) = 1 and both sides are 0.

Comparison: SamplingFromExpandingNets §2.8(c) is the second claim of (b) for exact midpoints (Y_i = mid(X_i, X_(g i)), any V), and MetricPoincareInequalities §2.5(b) is its form for finite state spaces; (b) allows a midpoint error ε. The third claim of (c) is the case h² = 1 of the averaged quadrilateral inequality for two commuting permutations, CATZeroSpaces §1.4(iii), read with residue averages over a testable type in place of finite averages and quadGap ≥ 0 in place of the quadrilateral inequality; (d) iterates it. ArithmeticTensorProductFormulaPartV §4.1(a) uses the case of two translations of a finite abelian group of exponent 2, citing the section on the averaged quadrilateral inequality for translations, with real values, that ArithmeticTensorProductFormulaPartV adds at the end of CATZeroSpaces Layer 1; clause (iv) of CATZeroSpaces §1.4 is that inequality over any linearly ordered field.

Status: T1; (f) written here. Locator: OAI26lib, Current/Energy.lean (e, e_via, e_unit, perturb, step_one, cost, variance_via, variance_step); Current/Action.lean (cost_one, cost_nonneg, cost_inv, cost_comp, cost_enflo, cost_sections, cost_shift); (a)–(e) proved in the collection's Lean development.

### 1.4 Energies of column flips and column renamings

Let U and R be internal types with Tape(U, R) testable, and X : Tape(U, R) → flags of V. For tapes a and x, flip(a)(x) = x ⊕ a (entrywise exclusive or), an involution; the *column flip* cflip(i, u) flips column i by the packet u on R; column(i, x) is column i of x; for p ∈ HPerm(U), ren(p) = align(sew p), so that ren(p)(x)(r, p(i)) = x(r, i), ren(pq) = ren(p)∘ren(q) and cflip(p(i), u) = ren(p)∘cflip(i, u)∘ren(p)⁻¹; flip_S(a) flips by a on the columns of an internal finite subset S of U, and flip_s(a) does so for an internal predicate s.

(a) E_X(cflip(p(i), u)) ≤ 6E_X(ren p) + 4E_X(cflip(i, u)).

(b) If U is small at G, then E_X(flip a) ≤ Σ_i E_X(cflip(i, column(i, a))); and if E_X(cflip(i, u)) ≤ b for every i ∈ S and every u, then E_X(flip_S a) ≤ res(|S|ₕ)·b.

(c) If S = U, then variance(X) = avg_a E_X(flip_S a).

(d) On vertices, the *piece flip* pflip(i, j, u) (i ∈ Col, j ∈ Piece, u a packet on Depth) flips column i on the rows (j, k) by u(k). Then E_X(pflip(i, j, u)) ≤ 4·avg_u′ E_X(pflip(i, j, u′)); and if Piece is small at G, E_X(cflip(i, u)) ≤ 4·res(chunks)·avg_j avg_u′ E_X(pflip(i, j, u′)).

*Proof route.* (a) 1.3(c) twice: E(ABA⁻¹) ≤ 2E(AB) + 2E(A⁻¹) ≤ 6E(A) + 4E(B), with A = ren(p) and B = cflip(i, u). (b) 1.3(d) with γ(s) = flip_s(a) and η_i = cflip(i, column(i, a)), commuting involutions; for flip_S take η_i = 1 off S, and the sum over S of b is res(|S|ₕ)·b (HyperfiniteLengthCategoriesPartII §4.12(b)–(c)). (c) For fixed x, a ↦ x ⊕ a is a bijection of tapes (transfer), so avg_a e(X_x, X_(x⊕a)) = avg_y e(X_x, X_y); average over x. (d) pflip(i, j, u ⊕ u′) = pflip(i, j, u)∘pflip(i, j, u′), and 1.3(e) with γ = pflip(i, j, ·) and π the translation by u. cflip(i, u) flips column i on the rows of every piece, so 1.3(d) over Piece with η_j = pflip(i, j, u(j, ·)) gives Σ_j E(η_j) ≤ 4Σ_j avg_u′ E(pflip(i, j, u′)) = 4·res(chunks)·avg_j avg_u′ E(pflip(i, j, u′)) (HyperfiniteLengthCategoriesPartII §4.12(d)).

*Needs:* §1.3; the sections of HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

**Checks.**

- *The empty set of columns.* S = ∅ gives flip_S(a) = 1, and (b) gives the bound res(0)·b = 0 = E_X(1).
- *One bit.* For |U|ₕ = |R|ₕ = 1 the tapes are the two bits 0, 1; variance(X) = e(X_0, X_1)/2, and avg_a E_X(flip a) = (E_X(1) + E_X(swap))/2 = e(X_0, X_1)/2, as (c) says.
- *Columns or rows need not be finite.* If R is nonempty, u ↦ (the tape with every row u) embeds the packets on U into Tape(U, R), and i ↦ (the packet that is 1 exactly at i) embeds U into the packets, so testability of Tape(U, R) makes U internally finite; symmetrically, if U is nonempty it makes R internally finite. What the statement admits beyond internally finite U and R is the case of R empty or U empty: for U = ℕˢ and R empty, or U empty and R = ℕˢ, Tape(U, R) has one element and every energy is 0: in the first, (a) reads 0 ≤ 0; in the second, U is small at G, (b) reads 0 ≤ 0 and (c), with S = ∅ = U, reads 0 = 0.

Status: T1. Locator: OAI26lib, Current/Flip.lean (flip, single, column, ren, ren_column, ren_mul, single_rename, mask, flipIn, flipIn_apply, flipPart, cost_single, cost_flip, cost_mask, cost_all); Current/Grain.lean (grain, isolate, strip, grain_mean, flatten, grain_total); proved in the collection's Lean development.

### 1.5 Draws, truncation and the right lazy walk of a net

Let J be a nonempty internal type with a fixed j₀ ∈ J. For a draw x ∈ Draw_n(J), x_t is its entry t (j₀ for t ≥ n), and cap(x, t) is the truncation of SamplingFromExpandingNets §1.2(b) with this j₀: it keeps the entries before t and puts j₀ elsewhere. Then cap(cap(x, t), t) = cap(x, t), cap(cap(x, t + 1), t) = cap(x, t) and cap(x, t + 1)_t = x_t.

(a) Let J and Draw_n(J) be testable, t < n, and f : Draw_n(J) × J → R_G legal with f(cap(x, t), j) = f(x, j) for all x and j. Then avg_x f(x, x_t) = avg_x avg_j f(x, j).

(b) Assume Gossip(V). Let n ≤ iterCap, I testable, m, a, b : ℕˢ × I → I legal with m_t∘m_t = m_t for every t, X : I → flags of V legal with every X(m_0 i) within [0, 1], and ε > 0. There are legal flags Y_t(i) within [0, 1] with Y_0(i) = X(m_0 i), Y_t(m_t i) = Y_t(i), and d(Y_(t+1)(i), mid(Y_t(a_t(m_(t+1) i)), Y_t(b_t(m_(t+1) i)))) ≤ ε for t < n.

(c) For a net g with vertices I and seeds J, x ∈ Draw_n(J) and y ∈ Toss_n, the *right walk* is rw(0, x, y) = 1 and rw(t + 1, x, y) = rw(t, x, y)∘σ_t for t < n, where σ_t = 1 if y_t = false and σ_t = g(x_t) otherwise (and rw(t) = rw(n) for t ≥ n). rw(t, x, ·) depends only on cap(y, t); and if Toss_n is testable, then for t < n and legal f : I → R_G, avg_y f(rw(t + 1, x, y)(i)) = (avg_y f(rw(t, x, y)(i)) + avg_y f(rw(t, x, y)(g(x_t)(i))))/2. The *right-walk net* g^(n) has vertices I and seeds Seeds_n(J), and sends (x, y) to rw(n, x, y).

*Proof route.* (a) The refreshing law of SamplingFromExpandingNets §1.2(b) for F(x) = f(x, x_t): writing j at entry t sets the entry to j and keeps cap(x, t). (b) Gossip(V) (ExtractionOfGaussianFlagsPartII §4.15(c)) with the maps m_t∘a_t, m_t∘b_t and the family X∘m_0 gives Z; put Y_t(i) = Z_t(m_t i). (c) Transfer of the recursion; the mean by (a) for the bit y_t, the average over Bit being (f(false) + f(true))/2 (SamplingFromExpandingNets §1.2(b)).

*Needs:* SamplingFromExpandingNets §1.2; the sections of HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII, HyperfiniteLengthCategoriesPartIV, HyperfiniteLengthCategoriesPartVI, ExtractionOfGaussianFlags and ExtractionOfGaussianFlagsPartII that the Dependencies of this layer list for this section.

**Checks.**

- *The truncation hypothesis of (a) is needed.* For J = Bit, n = 1, t = 0 and f(x, j) = 1 if x_0 = j and 0 otherwise, avg_x f(x, x_0) = 1 while avg_x avg_j f(x, j) = 1/2; here f(cap(x, 0), j) depends on j₀ and not on x_0.
- *The right walk composes on the right.* Let I = {0, 1, 2}, g(x_0) the transposition of 0 and 1, g(x_1) that of 1 and 2, and y_0 = y_1 = true. Then rw(2, x, y) = g(x_0)∘g(x_1) sends 2 to 1 and then to 0, while the walk of SamplingFromExpandingNets §2.9, which applies g(x_0) first, sends 2 to 2 and then to 1.

Status: T1. Locator: OAI26lib, Current/Mask.lean (route, Draw, peek, wipe, wipe_idem, wipe_step, peek_step, refresh); Current/Cycle.lean (Toss, Route, walk, walk_zero, walk_succ, walk_wipe, walk_mean, power, power_eq); proved in the collection's Lean development.

### 1.6 Noisy midpoint smoothing along the right walk

Let g be a net with vertices I and seeds J, with I, J, Draw_n(J) and Toss_n testable and nonempty, X : I → flags of V and ε > 0. A *smoothing* of X along g of length n with error ε (the library's trail) is a map Y : ℕˢ × Draw_n(J) × I → flags of V such that: dim V = 1; X and Y are legal; every Y_t(x, i) is within [0, 1]; Y_t(cap(x, t), ·) = Y_t(x, ·); Y_0(x, ·) = X; and d(Y_(t+1)(x, i), mid(Y_t(x, i), Y_t(x, g(x_t)(i)))) ≤ ε for t < n.

(a) If dim V = 1, Gossip(V), n ≤ iterCap and X is within [0, 1], a smoothing exists.

(b) For t < n: avg_x variance(Y_(t+1)(x)) ≤ avg_x (variance(Y_t(x)) − edge(g, Y_t(x))/2) + 4ε.

(c) For G-moderate n, every x and i, and every flag w within [0, 1]: e(w, Y_n(x, i)) ≤ avg_y e(w, X(rw(n, x, y)(i))) + res(n)·2ε.

(d) For G-moderate n: variance(X) ≤ 4·avg_x variance(Y_n(x)) + 6·(edge(g^(n), X) + res(n)·2ε).

(e) *Every object.* A *wide smoothing* satisfies every clause of a smoothing except dim V = 1. If Gossip(V), n ≤ iterCap and X is within [0, 1], a wide smoothing exists; and for a wide smoothing, (b), (c) and (d) hold with 2(1 + dim V)·ε, res(n)·(1 + dim V)·ε and res(n)·(1 + dim V)·ε in place of 4ε, res(n)·2ε and res(n)·2ε. At dim V = 1 these are (a)–(d).

*Proof route.* (a) 1.5(b) on Draw_n(J) × I with m_t(x, i) = (cap(x, t), i), a_t the identity, b_t(x, i) = (x, g(x_t)(i)) and the initial family X; the identities of cap give the truncation clause and the step. (b) avg_x edge(g, Y_t(x)) = avg_x E_(Y_t(x))(g(x_t)) by 1.5(a), Y_t(x) depending only on cap(x, t); then the second claim of 1.3(b). (c) f(t, j) = e(w, Y_t(x, j)) − avg_y e(w, X(rw(t, x, y)(j))) has f(0, ·) = 0, and f(t + 1, j) ≤ (f(t, j) + f(t, g(x_t)(j)))/2 + 2ε by the fourth claim of 1.3(a) and 1.5(c); propagation (ExtractionOfGaussianFlagsPartII §1.2(d)) with a = 0 and r = 2ε. (d) The first claim of 1.3(b) with Y_n(x), then (c) with w = X_i, averaged over x and i: avg_x avg_i avg_y e(X_i, X(rw(n, x, y)(i))) = edge(g^(n), X). (e) The same routes with 1.3(f) in place of the fourth claim of 1.3(a) and the second claim of 1.3(b).

*Needs:* §§1.3 and 1.5; SamplingFromExpandingNets §1.6; the sections of HyperfiniteLengthCategoriesPartII, ExtractionOfGaussianFlags and ExtractionOfGaussianFlagsPartII that the Dependencies of this layer list for this section.

**Checks.**

- *Identity seeds.* If every g(j) is the identity, then rw = 1, g^(n) is the identity net with edge 0, and Y_t(x, ·) = X is a smoothing with every error 0 (mid(X_i, X_i) is at distance 0 from X_i, HyperfiniteLengthCategoriesPartVI §4.13(b)); (b) reads variance(X) ≤ variance(X) + 4ε and (d) reads variance(X) ≤ 4·variance(X) + 12·res(n)·ε.

Comparison: (b) is the first step of MetricPoincareInequalities §2.6(b) and (c) is MetricPoincareInequalities §2.7(a), Jensen's inequality along the walk, here with midpoint errors; SamplingFromExpandingNets §2.9(b)(i)–(ii) states them for gossip laws of flags, with exact midpoints, averaged over the seeds, along its left-composed walk.

Status: T1; (e) written here. Locator: OAI26lib, Current/Fall.lean (Trail, install, fall, unfold_trail, lag); (a)–(d) proved in the collection's Lean development.

### 1.7 The power law: small edge energy relative to variance

Let c be a clock at G with Port(c, V) false, dim V = 1, Gossip(V), I and J nonempty internal types with I, J, Draw_n(J) and Toss_n testable and Room(c, I, Seeds_n(J)), n G-moderate with 1 ≤ n ≤ iterCap, and g a net with vertices I and seeds J. Then some legal X : I → flags of V within [0, 1] has variance(X) ≤ₐ_d 0 false and res(n)·edge(g, X) ≤ 100·variance(X).

(a) *Every object.* The same holds without the hypothesis dim V = 1.

*Proof route.* 1.2 for the right-walk net g^(n) gives F within [0, 1] with W = variance(F) > 50·edge(g^(n), F) ≥ 0 and W ≤ₐ_d 0 false, so W ≥ d^(−k) for a standard k. Put N = res(n) ≥ 1 and ε = W/(10000N), take a smoothing Y of F along g of length n (1.6(a)), and suppose the claim false. Then variance(Y_t(x)) ≤ N·edge(g, Y_t(x))/100 + W/1000 for all t and x: if variance(Y_t(x)) ≤ₐ_d 0, it is below d^(−k−1) ≤ W/1000, as d ≥ 1000 (SamplingFromExpandingNets §1.1(a)). Put T(t) = avg_x variance(Y_t(x)), E(t) = avg_x edge(g, Y_t(x)) ≥ 0 and u(t) = N + 20·res(min(t, n)). For t < n, u(t + 1) = u(t) + 20 ≤ 21N, and 1.6(b) gives

    u(t+1)·T(t+1) ≤ u(t)·T(t) + 20·T(t) − u(t+1)·E(t)/2 + 4ε·u(t+1)
                  ≤ u(t)·T(t) + N·E(t)/5 + W/50 − N·E(t)/2 + 84W/10000
                  ≤ u(t)·T(t) + W.

Propagation (ExtractionOfGaussianFlagsPartII §1.2(d)) from u(0)·T(0) = N·W gives 21N·T(n) ≤ 2N·W. Then 1.6(d) gives W ≤ 4T(n) + 6·edge(g^(n), F) + 12N·ε ≤ (8/21 + 6/50 + 12/10000)·W = 0.502152…·W < W, a contradiction. (a) The same route with a wide smoothing (1.6(e)) and ε = W/(5000·(1 + dim V)·N): the error terms 2(1 + dim V)·ε·u(t + 1) ≤ 84W/10000 and 6·res(n)·(1 + dim V)·ε = 12W/10000 are those above.

*Needs:* §§1.2, 1.3 and 1.6; SamplingFromExpandingNets §§1.1 and 1.6; the sections of HyperfiniteLengthCategoriesPartII, ExtractionOfGaussianFlags and ExtractionOfGaussianFlagsPartII that the Dependencies of this layer list for this section.

**Checks.**

- *The arithmetic of the potential.* With u(t) = N + 20t, one step adds 20T(t) ≤ N·E(t)/5 + W/50 and removes at least N·E(t)/2, and 1/5 < 1/2 is what makes the step cost at most W; at t = n the weight is 21N, so T(n) ≤ 2W/21 ≈ 0.0952W, and 4·2/21 + 6/50 + 12/10000 = 0.502152 < 1.
- *The weight is needed.* With the constant weight u ≡ N, the steps only give T(n) ≤ T(0) + res(n)·4ε, and 1.6(d) then reads W ≤ 4(W + 0.0004W) + 0.12W + 0.0012W = 4.1228W, which is no contradiction.
- *The smallest walk.* For n = 1, u(0) = N = 1 and u(1) = 21, and the route reads 21·T(1) ≤ 2W.

Comparison: MetricPoincareInequalities §3.9(c)(iv) is the witness form of a Poincaré inequality along a lazy walk for maps from a finite state space into a CN space, with the constants 16 and 3; here the walk is the n-step right lazy walk of a random permutation, the constants are 50 and 100, distances lie in R_G, midpoints carry errors and the variance must not be negligible; the route is a potential argument with the weight N + 20t.

Status: T1; (a) written here. Locator: OAI26lib, Current/Power.lean (edge_nonneg, power_law); the statement before (a) proved in the collection's Lean development.

### 1.8 Files of row gates, the mixed generator, and the charge theorem

A *file* is an internal map f : Col → HPerm(packets on Col). For internal types I, J and maps γ : I → HPerm(Vertex) and η : J → HPerm(Vertex), toss(γ, η) on Bit × (I × J) is γ(ζ) at (false, (ζ, ζ′)) and η(ζ′) at (true, (ζ, ζ′)). For a fixed column i₀, gen_f = toss(ren, toss(align∘f, pflip(i₀, ·, ·))) on Gen: a uniform seed applies, with probabilities 1/2, 1/4 and 1/4, a uniform renaming of columns, the gate align f(c) of a uniform column c of the file on every row, or a uniform flip of column i₀ on a uniform piece.

For X : Vertex → flags of V and r ∈ R_G, (f, X, r) is a *charge* if: ledgerD ≤ G; dim V = 1; X is legal and every X(z) is within [0, 1]; r > 0 and val r is not ledgerD-tiny; variance(X) = res(cols)·r; E_X(ren q) ≤ r/res(cols)⁸ for every q ∈ HPerm(Col); E_X(align f(c)) ≤ r/res(cols)⁸ for every c ∈ Col; and E_X(cflip(j, u)) ≤ 2^80·r for every j ∈ Col and every packet u on Row.

(a) If G is breezy and avg_z E_X(gen_f(z)) ≤ p, then E_X(ren q) ≤ 8p, E_X(align f(c)) ≤ res(cols)·4p and E_X(cflip(j, u)) ≤ res(chunks)·200p.

(b) **The charge theorem.** If ledgerD ≤ G, Gossip(V) and NoPort(V), then every file f has a charge (f, X, r).

*Proof route.* (a) The averages of toss: avg_z E_X(toss(γ, η)(z)) = (avg E_X∘γ + avg E_X∘η)/2 (SamplingFromExpandingNets §1.2(b) over Bit and the product rule, HyperfiniteLengthCategoriesPartII §4.12(d)), so (A_ren + (A_gate + A_flip)/2)/2 ≤ p for the averages of E_X over renamings, gates and piece flips, all ≥ 0. 1.3(e) with left multiplication by q: E_X(ren q) ≤ 4A_ren ≤ 8p. E_X(align f(c)) ≤ Σ_c E_X(align f(c)) = res(cols)·A_gate ≤ res(cols)·4p (HyperfiniteLengthCategoriesPartII §4.12(b)). With q the transposition of i₀ and j, 1.4(a) and 1.4(d): E_X(cflip(j, u)) ≤ 6·8p + 4·4·res(chunks)·4p ≤ 200·res(chunks)·p, as res(chunks) ≥ 1. (b) NoPort(V) (ExtractionOfGaussianFlags §2.5(c)) gives a clock c with v(ledgerD) ≼_q 1, q ledgerD-moderate and Port(c, V) false; ρ ≤ ledgerD ≤ G (S1), so G is breezy and Room(c, Vertex, Seeds_ℓ(Gen)) holds by 1.1(c); ℓ = β^1100 is G-moderate, at least 1 and at most iterCap (S1); Vertex, Gen, Draw_ℓ(Gen) and Toss_ℓ have air (1.1(a)). An internal g equal to gen_f (legal on a testable type, hence internal) is a net, and 1.7 gives X with variance(X) ≤ₐ_d 0 false and res(ℓ)·edge(g, X) ≤ 100·variance(X). Put r = variance(X)/res(cols): variance(X) ≥ d^(−k) for a standard k, and q and cols are ledgerD-moderate, so val r is not ledgerD-tiny. Apply (a) with p = 100r/res(cols)^10, as edge(g, X) = avg_z E_X(gen_f(z)) and res(ℓ) = res(cols)^11: 8p ≤ r/res(cols)⁸ as 800 ≤ res(cols)², res(cols)·4p = 400r/res(cols)⁹ ≤ r/res(cols)⁸, and res(chunks)·200p = 20000·2^60·r ≤ 2^80·r, as res(chunks) = 2^60·res(cols)^10 and 20000 ≤ 2^20 (S3).

*Needs:* §§1.1, 1.3, 1.4 and 1.7; SamplingFromExpandingNets §§1.1, 1.2 and 1.6; the sections of HyperfiniteLengthCategoriesPartII, ExtractionOfGaussianFlags and ExtractionOfGaussianFlagsPartII that the Dependencies of this layer list for this section.

**Checks.**

- *The weights of the generator.* If E_X(ren q) = a, E_X(align f(c)) = b and E_X(pflip(i₀, j, u)) = c for all arguments, then avg_z E_X(gen_f(z)) = a/2 + b/4 + c/4, the probabilities 1/2, 1/4, 1/4.
- *The three bills.* With p = 100r/res(cols)^10: 8p = 800r/res(cols)^10, below r/res(cols)⁸ exactly when res(cols)² ≥ 800; res(cols)·4p = 400r/res(cols)⁹; res(chunks)·200p = 20000·2^60·r, and 20000 ≤ 2^20 = 1048576 gives at most 2^80·r. A walk of length cols^10 in place of ℓ = cols^11 would give p = 100r/res(cols)⁹ and res(cols)·4p = 400r/res(cols)⁸, above the gate bound.

Comparison: OAI26TSF §13.2.2 (pp. 354–356), with Definition 13.10 "Columns, units and replicas" (p. 354), generates its graph by swaps of two columns, additions of columns over the field with two elements and a list of gates, and walks a uniformly random number of steps below k^50 with fresh columns added with small probability, truncating the walk and decomposing it into matchings (p. 356); §13.2.3 (p. 357) bounds the squared cost of each listed generator and of refreshing a column by the variance times k^(−47) and k^(−0.9) respectively, up to constant factors. Here every renaming of columns, the gates of a file and one-column flips on a piece are the generators, the walk is a lazy walk of ℓ steps, there are no column additions, truncation or matchings (the failure of a port concerns every net of the room's sizes, 1.2), and the bounds are r/cols⁸ and 2^80·r with variance cols·r.

Status: T1. Locator: OAI26lib, Current/Split.lean (toss, toss_legal, toss_cost, File, gen, gen_legal, split); Current/Charge.lean (Charge, bills, root_le_ledger, charge); proved in the collection's Lean development.

### Examples

The swap net on two vertices, whose energy is the squared distance of the two flags and twice their variance; the vertex type of 2^(2^60·β^1600) bit matrices and the room h = 2^60·β^1600, s = (3β^500 + 1)·β^1100; the mixed generator with its three kinds of moves; the right walk of two transpositions (1.5, Checks).

### Dependencies

1.1 uses SamplingFromExpandingNets §§1.1 and 1.2, HyperfiniteLengthCategories §§2.5, 3.6 and 3.8, HyperfiniteLengthCategoriesPartII §§1.2, 4.12 and 5.14, and HyperfiniteLengthCategoriesPartVI §4.13, with Mathlib's cardinalities; 1.2 uses 1.1, SamplingFromExpandingNets §§1.1 and 1.6, HyperfiniteLengthCategories §§2.5 and 4.9–4.12, HyperfiniteLengthCategoriesPartII §§1.1, 2.7 and 4.12, HyperfiniteLengthCategoriesPartIII §§2.4 and 3.9 and HyperfiniteLengthCategoriesPartIV §§1.2–1.4; 1.3 uses SamplingFromExpandingNets §2.8, CATZeroSpaces §1.4, HyperfiniteLengthCategories §§3.6 and 4.9–4.12, HyperfiniteLengthCategoriesPartII §§2.6, 4.12 and 4.13, HyperfiniteLengthCategoriesPartIII §§2.4 and 3.9, HyperfiniteLengthCategoriesPartIV §§1.2–1.4, and HyperfiniteLengthCategoriesPartVI §§3.10 and 4.13; 1.4 uses 1.3, HyperfiniteLengthCategories §2.5, HyperfiniteLengthCategoriesPartII §4.12 and HyperfiniteLengthCategoriesPartVI §4.13; 1.5 uses SamplingFromExpandingNets §1.2, HyperfiniteLengthCategories §§2.5, 3.6 and 4.9–4.12, HyperfiniteLengthCategoriesPartII §4.12, HyperfiniteLengthCategoriesPartIII §§2.4 and 3.9, HyperfiniteLengthCategoriesPartIV §§1.2–1.4, HyperfiniteLengthCategoriesPartVI §§3.10 and 4.13, the constant iterCap of the Conventions of ExtractionOfGaussianFlags, and ExtractionOfGaussianFlagsPartII §4.15; 1.6 uses 1.3, 1.5, SamplingFromExpandingNets §1.6, HyperfiniteLengthCategoriesPartII §4.12, the constant iterCap of the Conventions of ExtractionOfGaussianFlags, and ExtractionOfGaussianFlagsPartII §§1.2 and 4.15; 1.7 uses 1.2, 1.3, 1.6, SamplingFromExpandingNets §§1.1 and 1.6, HyperfiniteLengthCategoriesPartII §§1.1 and 2.6, the constant iterCap of the Conventions of ExtractionOfGaussianFlags, and ExtractionOfGaussianFlagsPartII §§1.2 and 4.15; 1.8 uses 1.1, 1.3, 1.4, 1.7, SamplingFromExpandingNets §§1.1, 1.2 and 1.6, HyperfiniteLengthCategoriesPartII §§2.6, 4.12 and 5.14, ExtractionOfGaussianFlags §2.5 and ExtractionOfGaussianFlagsPartII §4.15.

## Layer 2: From a charge to a raw cube

This layer reads a charge on masks of columns: a mask reads its columns from an input bit matrix and the others from a dummy matrix; a run replaces, round by round, the flags at a mask by midpoints of the flags at the mask enlarged by one of two disjoint random blocks of fresh columns; stability under renamings, gates and enlargement, the drift of a mean square along random roads of blocks and a signal on singletons follow; finally the pair statistics of the run are frozen on a power of V by sampling, which gives the raw cube.

### 2.9 Padding an input by a dummy matrix outside a mask

A *mask* is an internal finite subset of Col, and World = Vertex × Vertex, the pairs of an input and a dummy. For each mask S fix a *slot permutation* σ_S ∈ HPerm(Col) with i ∈ S if and only if σ_S(i) < |S|ₕ (one choice for all finite sets, transferred). pad_S : World → Vertex has pad_S(x, y)(r, i) = x(r, i) for i ∈ S and pad_S(x, y)(r, i) = y(r, σ_S(i)) for i ∉ S; and act(g)(x, y) = (g x, y) for g ∈ HPerm(Vertex).

(a) pad_S is balanced (SamplingFromExpandingNets §1.2(a)), and pad_S(x, y) depends on x only through the columns of S.

(b) If p ∈ HPerm(Col) has p(S) ⊆ T, then some q ∈ HPerm(Col) has ren(q)(pad_S z)(r, i) = pad_T(act(ren p) z)(r, i) for every z ∈ World, every row r and every column i ∉ T ∖ p(S).

(c) If a permutation g of the packets on Col is pure on S, then pad_S∘act(align g) = pad_S when g fixes the coordinates in S, and pad_S∘act(align g) = align(g)∘pad_S when g fixes those outside S.

*Proof route.* (a) (x, y) ↦ (x, y∘σ_S), followed by the exchange of the columns outside S between the two matrices, is a bijection World → Vertex × Vertex whose first coordinate is pad_S. (b) The finite form, transferred (HyperfiniteLengthCategories §2.5): with g = σ_S⁻¹∘σ_T, a column i ∉ T has σ_T(i) ≥ |T| ≥ |S|, so g(i) ∉ S. The map equal to p⁻¹ on p(S) and to g off T is injective on p(S) ∪ (Col ∖ T), with images in S and outside S, and extends to a permutation q′ (Mathlib `Equiv.Perm.exists_extending_pair`); with q = q′⁻¹, both sides are x(r, p⁻¹(i)) for i ∈ p(S) and y(r, σ_T(i)) for i ∉ T. (c) A permutation that preserves S and fixes the coordinates outside S changes the S-columns of a row as a function of those columns alone, and one that fixes the coordinates in S does not change them; pad_S reads the input only on S.

*Needs:* §1.4; SamplingFromExpandingNets §1.2; Mathlib `Equiv.Perm.exists_extending_pair`; the sections of HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

**Checks.**

- *The extreme masks.* pad_Col(x, y) = x; for S = ∅ every permutation is a slot permutation and pad_∅(x, y) is y with its columns relabelled.
- *Slot permutations make padding a relabelling.* With four columns, S = {0}, T = {1} and p the transposition of 0 and 1, take σ_S = 1 and σ_T the transposition of 0 and 1. Then pad_S(x, y) has the columns x_0, y_1, y_2, y_3 and pad_T(ren(p)x, y) the columns y_1, x_0, y_2, y_3, so q = p works in (b). With σ_T = 1, which is no slot permutation for T, pad_T(ren(p)x, y) would have the columns y_0, x_0, y_2, y_3, and no renaming of pad_S(x, y) gives it, y_0 being absent there.

Status: T1. Locator: OAI26lib, Kayak/Slot.lean (extend, position, slot, relabel); Kayak/Pad.lean (Mask, World, pad, core_balance, pad_balanced, act, pad_reads, pad_relabel, pad_gate); proved in the collection's Lean development.

### 2.10 Mean squares of families of flags; costs of padding

Let I be testable and nonempty and x, y, z, w, a, b : I → flags of V. Recall D(x, z) ≤ 2D(x, y) + 2D(y, z) and E_x(π) ≤ 4E_y(π) + 6D(x, y) for π ∈ HPerm(I) (SamplingFromExpandingNets §2.8(a)). Prove: D(x∘π, y∘π) = D(x, y); for t > 0, |D(x, y) − D(z, w)| ≤ (D(x, y) + D(z, w))/t + t·(D(x, z) + D(y, w)); and if dim V = 1, every a_i and b_i is within [0, 1], d(a_i, mid(x_i, w_i)) ≤ ε and d(b_i, mid(y_i, z_i)) ≤ ε for every i, then D(a, b) ≤ (D(x, y) + D(w, z))/2 − Γ(x, y, z, w)/4 + 4ε (the *midpoint bound*). Let (f, X, r) be a charge.

(a) If p ∈ HPerm(Col) has p(S) ⊆ T, then D(X∘pad_S, X∘pad_T∘act(ren p)) ≤ 2δ + 8·res(|T ∖ p(S)|ₕ)·2^80·r.

(b) If f(c) is pure on S, then E_(X∘pad_S)(act(align f(c))) ≤ δ.

(c) *Every object.* Without the hypothesis dim V = 1, the midpoint bound holds with 2(1 + dim V)·ε in place of 4ε.

*Proof route.* Reindexing (HyperfiniteLengthCategoriesPartII §4.12(d)). Termwise, with a = d(x_i, y_i), b = d(z_i, w_i), u = d(x_i, z_i) and v = d(y_i, w_i): |a − b| ≤ u + v (triangle inequality), and |a² − b²| = |a − b|·(a + b) ≤ (a² + b²)/t + t·(u² + v²) from 2t|a − b|(a + b) ≤ t²(a − b)² + (a + b)², (a + b)² ≤ 2a² + 2b² and (a − b)² ≤ 2u² + 2v²; average. The midpoint bound: the third claim of 1.3(a) with total error 2ε gives e(a_i, b_i) ≤ e(mid(x_i, w_i), mid(y_i, z_i)) + 4ε, and HyperfiniteLengthCategoriesPartVI §4.13(c) gives e(mid(x_i, w_i), mid(y_i, z_i)) ≤ quadGap(x_i, y_i, w_i, z_i)/4 = (e(x_i, y_i) + e(w_i, z_i))/2 − quadGap(x_i, y_i, z_i, w_i)/4; average. (a) With q of 2.9(b), u(z) = ren(q)(pad_S z) and v(z) = pad_T(act(ren p) z) agree outside Δ = T ∖ p(S). For vertices x, y that agree outside Δ, flip_Δ(a)(x) = flip_Δ(a ⊕ x ⊕ y)(y), so e(X_x, X_y) ≤ 2·avg_a e(X_x, X(flip_Δ(a)x)) + 2·avg_a e(X_y, X(flip_Δ(a)y)); u and v are balanced and avg_a E_X(flip_Δ a) ≤ res(|Δ|ₕ)·2^80·r (1.4(b) with the charge's flip bound); so D(X∘u, X∘v) ≤ 4·res(|Δ|ₕ)·2^80·r, while D(X∘pad_S, X∘u) = E_X(ren q) ≤ δ by the balance of pad_S; the first recalled inequality concludes. (b) By 2.9(c) the energy is 0, or, by the balance of pad_S, it is E_X(align f(c)) ≤ δ. (c) 1.3(f) in place of the third claim of 1.3(a).

*Needs:* §§1.3, 1.4, 1.8 and 2.9; SamplingFromExpandingNets §2.8; the sections of HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

**Checks.**

- *The midpoint bound is sharp.* For dim V = 1, one index, ε = 0, x = z = const_0 and y = w = const_1, a = mid(x, w) = const_(1/2) = mid(y, z) = b, so D(a, b) = 0; the right side is (1 + 1)/2 − Γ(const_0, const_1, const_0, const_1)/4 = 1 − 4/4 = 0. For x = y = const_0 and z = w = const_1 it is (0 + 0)/2 − Γ(const_0, const_0, const_1, const_1)/4 = −(0 + 1 + 0 + 1 − 1 − 1)/4 = 0 as well.
- *Both terms of the soft comparison are needed.* For dim V = 1, one index, x = z = const_0, y = const_1 and w = const_(1+s) with a standard s > 0: |D(x, y) − D(z, w)| = 2s + s². The term t·(D(x, z) + D(y, w)) = t·s² alone is smaller for t ≤ 1, and the term (D(x, y) + D(z, w))/t = (2 + 2s + s²)/t alone is smaller for large t; at t = 1/s the bound is 3s + 2s² + s³ ≥ 2s + s². In 2.15(b), t = res(cols)⁴ divides the first term by res(cols)⁴ and multiplies the second, which is at most 6δ, by it.

Comparison: the two recalled inequalities are SamplingFromExpandingNets §2.8(a), which the collection's library proves again in its own file.

Status: T1; (c) written here. Locator: OAI26lib, Kayak/Means.lean (d2, via, compose, cost_via, young, via_soft, gap, gap_nn, gap_step); Kayak/Initial.lean (cap, flip_link, joint, tariff, pad_compare, pad_file); the statements before (c) proved in the collection's Lean development.

### 2.11 Disjoint column blocks and midpoint runs over masks

For a, b ∈ ℕˢ, Col[a, b) = {i ∈ Col : a ≤ i < b}. The *deck* is Col[0, short); off(t) = short + 2·short·t; past(t) = Col[short, off(t)); the *bulk* is Col ∖ Col[0, off(rounds)), where off(rounds) = β³ + 2β^53 ≤ cols. Time = [rounds] and Lengths = [short + 1]²; a *stream* is a draw w ∈ Draw_rounds(Lengths). For k = (k₁, k₂) ∈ Lengths, left(t, k) = Col[off(t), off(t) + k₁) and right(t, k) = Col[off(t) + short, off(t) + short + k₂). Prove: for t < rounds, left(t, k) and right(t, k) are disjoint subsets of past(t + 1) ∖ past(t) with k₁ and k₂ elements; the deck, past(rounds) and the bulk are pairwise disjoint; and past is increasing.

A *run* Y gives flags Y_t(w, S, z) of V for t ∈ ℕˢ, streams w, masks S and z ∈ World. It is *good* for (f, X, r) if:
- (f, X, r) is a charge;
- Y is legal and every Y_t(w, S, z) is within [0, 1];
- Y_t(w, S, (x, y)) = Y_t(w, S, (x′, y)) whenever x and x′ agree at every column i such that i ∈ deck implies i ∈ S;
- Y_0(w, S, z) = X(pad_S z);
- Y_t(cap(w, t), ·) = Y_t(w, ·);
- for t < rounds, d(Y_(t+1)(w, S, z), mid(Y_t(w, S ∪ left(t, w_t), z), Y_t(w, S ∪ right(t, w_t), z))) ≤ φ.

(a) **The run theorem.** If (f, X, r) is a charge and Gossip(V) holds, a good run exists.

*Proof route.* Transfer for the column intervals (HyperfiniteLengthCategories §2.5) and β³ + 2β^53 ≤ β^100 (S1). (a) rounds = β^50 ≤ iterCap (S1) and φ > 0. Let blank_S(x, y) set the columns of x in deck ∖ S to 0; then blank_S∘blank_S = blank_S, blank_(S∪T) = blank_S when T misses the deck, and pad_S∘blank_S = pad_S. Apply 1.5(b) on streams × masks × World (a type with air, 1.1(a)) with m_t(w, S, z) = (cap(w, t), S, blank_S z), a_t(w, S, z) = (w, S ∪ left(t, w_t), z), b_t(w, S, z) = (w, S ∪ right(t, w_t), z), the initial family X(pad_S z) and ε = φ; put Y = Z. The identities Y_t(cap(w, t), S, blank_S z) = Y_t(w, S, z) give the reading and truncation clauses; in the step the blocks miss the deck, and cap(w, t + 1)_t = w_t.

*Needs:* §§1.1, 1.5, 1.8 and 2.9; the sections of HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, ExtractionOfGaussianFlags and ExtractionOfGaussianFlagsPartII that the Dependencies of this layer list for this section.

**Checks.**

- *The column budget.* past(t + 1) ∖ past(t) = Col[off(t), off(t) + 2·short) has 2·short columns; left(t, k) takes at most short of them from its start and right(t, k) at most short from its middle; all rounds together use off(rounds) − short = 2β^53 columns, and β³ + 2β^53 ≤ β^100.
- *Empty blocks.* At w_t = (0, 0) both blocks are empty and the step reads d(Y_(t+1)(w, S, z), mid(Y_t(w, S, z), Y_t(w, S, z))) ≤ φ: the run stays where it is, up to φ.

Status: T1. Locator: OAI26lib, Kayak/Board.lean (short, rounds, Size, Time, Pair, Stream, span, mem_span, span_card, deck, deck_card, off, off_short, off_room, off_mono, past, past_mono, deck_clear, bulk, bulk_clear, bulk_out, not_bulk, left, rhs, blocks, blocks_card); Kayak/Run.lean (Run, fee, Good, blank, blank_sq, blank_join, play); proved in the collection's Lean development.

### 2.12 Stability of a run under renamings, gates and larger masks

Let Y be good for (f, X, r), t ≤ rounds and w a stream; Y_t(S) is the family z ↦ Y_t(w, S, z) over World.

(a) If π ∈ HPerm(World) and D(X∘pad_(S∪U), X∘pad_(T∪U)∘π) ≤ b for every mask U ⊆ past(t), then D(Y_t(S), Y_t(T)∘π) ≤ b + δ.

(b) If p ∈ HPerm(Col) fixes past(t) pointwise, then D(Y_t(S), Y_t(p(S))∘act(ren p)) ≤ 3δ.

(c) If f(c) is pure on S ∪ U for every mask U ⊆ past(t), then E_(Y_t(S))(act(align f(c))) ≤ 2δ.

(d) If S ⊆ T, then D(Y_t(S), Y_t(T)) ≤ 3δ + 8·res(|T ∖ S|ₕ)·2^80·r.

*Proof route.* (a) F(s, U) = D(Y_s(S ∪ U′), Y_s(T ∪ U′)∘π) with U′ = U ∩ past(t) has F(0, ·) ≤ b. If s < t and F(s, ·) ≤ c, the blocks of round s lie in past(t), so the values at U′ ∪ left and U′ ∪ right are at most c, and the third claim of 1.3(a) with error 2φ and the two-pair bound of HyperfiniteLengthCategoriesPartVI §4.13(b) give F(s + 1, U) ≤ c + 4φ. Propagation (ExtractionOfGaussianFlagsPartII §1.2(d)): D ≤ b + res(t)·4φ ≤ b + 4r/res(β)^950 ≤ b + δ (S3). (b) (a) with b = 2δ: p(S ∪ U) = p(S) ∪ U, and 2.10(a) with an empty difference. (c) (a) with T = S and 2.10(b). (d) (a) with π = 1 and 2.10(a), as |(T ∪ U) ∖ (S ∪ U)|ₕ ≤ |T ∖ S|ₕ.

*Needs:* §§1.3, 2.9, 2.10 and 2.11; the sections of HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartVI and ExtractionOfGaussianFlagsPartII that the Dependencies of this layer list for this section.

**Checks.**

- *The unit δ absorbs the run's errors.* res(rounds)·4φ = 4r·res(β)^50/res(β)^1000 = 4r/res(β)^950 ≤ r/res(β)^800 = δ. Had the run's error been δ itself, the errors would add up to 4·res(β)^50·δ, far above δ: the midpoint error must be smaller than δ by more than the number of rounds.

Status: T1. Locator: OAI26lib, Kayak/Stable.lean (dust, union_assoc, root_le, dust_pos, stability, renamed, gated, mask_cols, nested); proved in the collection's Lean development.

### 2.13 Random roads of blocks and the drift of a mean square

Let Y be good for (f, X, r). For a stream w and coins b ∈ Toss_rounds, the *road* road(t, w, b) is the union of the bulk and, for every j ∈ Time with j ≥ t, of left(j, w_j) if b_j = false and of right(j, w_j) otherwise. Prove: for t ≤ rounds a road misses the deck and past(t); for j ∈ Time, road(j, w, b) = road(j + 1, w, b) ∪ (the block chosen at j); road(j + 1, w, b) does not depend on the entries of w and b before j + 1; and, for legal h on masks, avg_b h(road(j, w, b)) = avg_b (h(road(j + 1, w, b) ∪ left(j, w_j)) + h(road(j + 1, w, b) ∪ right(j, w_j)))/2.

For j ∈ Time, masks C, S, T, L, R and k ∈ Lengths, with Y_j(·) read at the stream w:
- the *bill* bill_j(w; C, S, T, L, R) = Γ(Y_j(S ∪ C ∪ L), Y_j(T ∪ C ∪ L), Y_j(T ∪ C ∪ R), Y_j(S ∪ C ∪ R)) ≥ 0;
- for fixed masks S and T, the *potential* pot(t) = avg_w avg_b D(Y_t(w, S ∪ road(t, w, b)), Y_t(w, T ∪ road(t, w, b)));
- the *fare* fare_j(w, b, k) = bill_j(w; road(j + 1, w, b), S, T, left(j, k), right(j, k)), and A_j = avg_w avg_b avg_k fare_j(w, b, k).

(a) pot(j + 1) ≤ pot(j) − A_j/4 + 4φ for every j ∈ Time.

(b) For t ≤ rounds, a stream w, masks S, T ⊆ Δ and any mask C: D(Y_t(S ∪ C), Y_t(T ∪ C)) ≤ 12δ + 32·res(|Δ|ₕ)·2^80·r; and D(Y_t(S), Y_t(T)) ≤ res(cols)²·r for all masks S, T.

(c) If S, T ⊆ deck, then avg_(j∈Time) A_j ≤ r/res(β)^45.

*Proof route.* Roads: the definitions and transfer. For a testable type of draws and a legal H, SamplingFromExpandingNets §1.2(b) gives avg_x H(x) = avg_x avg_k H(write(x, j, k)); applied to the coins, replacing b_j leaves road(j + 1, w, b) fixed, and the average over the two values of b_j gives the mean identity. (a) With C = road(j + 1, w, b), L = left(j, w_j) and R = right(j, w_j), the midpoint bound of 2.10 and the step of the run give D(Y_(j+1)(S ∪ C), Y_(j+1)(T ∪ C)) ≤ (D at C ∪ L + D at C ∪ R)/2 − bill_j/4 + 4φ; average over b by the mean identity. Writing k at entry j of w leaves Y_j and road(j + 1, w, b) fixed, so SamplingFromExpandingNets §1.2(b) applied to H(w) = fare_j(w, b, w_j) gives avg_w H(w) = avg_w avg_k fare_j(w, b, k); exchange the averages over w, b and k (HyperfiniteLengthCategoriesPartII §4.12(d)) to obtain A_j. (b) The triangle-type inequality for D through Y_t(C), and 2.12(d) twice; the second claim with Δ = Col and C = ∅: 12δ + 32·2^80·res(cols)·r ≤ res(cols)²·r (S3). (c) pot(0) ≤ 12δ + 2^85·res(β)³·r ≤ res(β)⁴·r by (b) with Δ = deck, and pot(rounds) ≥ 0; summing (a) over Time (exact telescoping, HyperfiniteLengthCategoriesPartII §4.13(e)) gives Σ_j A_j ≤ 4·pot(0) + 16·res(rounds)·φ; divide by res(rounds) = res(β)^50: 4r/res(β)^46 + 16r/res(β)^1000 ≤ r/res(β)^45 (S3).

*Needs:* §§1.5, 2.10, 2.11 and 2.12; SamplingFromExpandingNets §1.2; the sections of HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII that the Dependencies of this layer list for this section.

**Checks.**

- *The last road.* road(rounds, w, b) is the bulk, for every w and b, and the mean identity at j = rounds − 1 averages the bulk enlarged by the left and by the right block of the last round.
- *The drift budget.* pot(0) ≤ res(β)⁴·r spread over res(β)^50 rounds leaves at most 4r/res(β)^46 per round, plus 16φ = 16r/res(β)^1000 from the midpoint errors; the sum is at most r/res(β)^45.

Comparison: OAI26TSF §13.2.3 (p. 357) telescopes defects of additivity over the retirements of columns; the roads, bills and fares are the collection's own.

Status: T1. Locator: OAI26lib, Kayak/Road.lean (Flip, choose, getRoad, road, mem_road, bulk_road, clear_road, road_congr, road_step, road_fresh, road_toss, mean_toss); Kayak/Drift.lean (bill, weight, union_assoc, bill_nn, steps, toll, fresh, drift, pair_from, diam, billAvg, drift_avg); proved in the collection's Lean development.

### 2.14 A signal on singletons from the variance of the charge

Let Y be good for (f, X, r), t ≤ rounds, w a stream, and pr₁ : World → Vertex the first projection.

(a) If Col is small at G, b ≥ 0, F : World → flags of V is legal and E_F(act(cflip(i, u))) ≤ b for every i ∈ S and every packet u, then E_F(act(flip_S a)) ≤ res(cols)·b.

(b) e(Y_t(w, Col, z), X(pr₁ z)) ≤ δ for every z ∈ World; and if bulk ⊆ S, then D(X∘pr₁, Y_t(S)) ≤ res(cols)·r/1000.

(c) If bulk ⊆ S, then some i ∈ bulk and some packet u on Row have E_(Y_t(S))(act(cflip(i, u))) > r/100.

(d) **The signal.** If bulk ⊆ S, i ∈ deck, i ∈ S and i ∉ T, then D(Y_t(S), Y_t(T)) ≥ r/100000.

*Proof route.* (a) 1.3(d) over Col; the terms off S vanish, and the sum over S of b is at most res(cols)·b. (b) pad_Col(z) = pr₁(z) and Col ∪ L = Col, so by the fourth claim of 1.3(a) the squared distance to X(pr₁ z) grows by at most 2φ per round; propagation (ExtractionOfGaussianFlagsPartII §1.2(d)) gives at most res(rounds)·2φ ≤ δ. With 2.12(d) (|Col ∖ S|ₕ ≤ off(rounds)) and the first inequality of 2.10: D(X∘pr₁, Y_t(S)) ≤ 8δ + 2^84·res(β³ + 2β^53)·r ≤ res(cols)·r/1000 (S3). (c) Otherwise, for every vertex a, flip_Col(a) = flip_bulk(a)∘flip_(Col∖bulk)(a), and E_X(g) = E_(X∘pr₁)(act g) for g ∈ HPerm(Vertex). By 1.3(c), the inequality E_x(π) ≤ 4E_y(π) + 6D(x, y) of 2.10, (a) with b = r/100, (b) and 1.4(b): E_X(flip_Col a) ≤ 2·(4·res(cols)·r/100 + 6·res(cols)·r/1000) + 2·res(off(rounds))·2^80·r ≤ 0.112·res(cols)·r. Averaging over a (1.4(c)): res(cols)·r = variance(X) ≤ 0.112·res(cols)·r, impossible as r > 0. (d) Take j ∈ bulk and u from (c), and p the transposition of i and j. p fixes past(t) and p(S) = S, so g = act(ren p) has E_(Y_t(S))(g) ≤ 3δ ≤ r/10000 (2.12(b)); act(cflip(j, u)) = g∘q∘g⁻¹ with q = act(cflip(i, u)) (1.4), and Y_t(T)∘q = Y_t(T) since i ∈ deck ∖ T, so E_(Y_t(S))(q) ≤ 6·D(Y_t(S), Y_t(T)) (2.10). By 1.3(c), r/100 < 6E(g) + 4E(q) ≤ 6r/10000 + 24·D(Y_t(S), Y_t(T)), so D(Y_t(S), Y_t(T)) > 0.00039·r.

*Needs:* §§1.3, 1.4, 1.8, 2.9, 2.10, 2.11 and 2.12; the sections of HyperfiniteLengthCategoriesPartII and ExtractionOfGaussianFlagsPartII that the Dependencies of this layer list for this section.

**Checks.**

- *The constants.* In (c), 2·(4/100 + 6/1000) = 0.092 and the flips outside the bulk add 2^81·res(β³ + 2β^53)·r ≤ 0.02·res(cols)·r, so the bound 0.112·res(cols)·r < res(cols)·r = variance(X). In (d), (r/100 − 6r/10000)/24 = 0.0094r/24 = 0.000391…·r ≥ r/100000.
- *i ∉ T is needed.* For T = S the left side of (d) is D(Y_t(S), Y_t(S)) = 0.

Comparison: OAI26TSF §13.2.3 (p. 357) states that one refresh of a column costs at least of order V/k; the signal here is the collection's own.

Status: T1. Locator: OAI26lib, Kayak/Signal.lean (act_cost, all, still, near, loud, signal); proved in the collection's Lean development.

### 2.15 Moving blocks by permutations; the averaged rectangle gap

A *shape* (S, T, A, B) consists of four masks inside the deck with A ∩ B = ∅ and S, T disjoint from A ∪ B.

(a) Over a finite type: if A ∩ B = ∅ = L ∩ R, |A| = |L| and |B| = |R|, some permutation maps A onto L and B onto R and fixes every point outside A ∪ B ∪ L ∪ R; transferred, the same holds for masks. For a shape, j ∈ Time, a stream w, coins b and C = road(j + 1, w, b), some p ∈ HPerm(Col) fixes past(j) pointwise, has p(S ∪ C) = S ∪ C and p(T ∪ C) = T ∪ C, and maps A onto left(j, k) and B onto right(j, k) for some k ∈ Lengths.

For (b) and (c), let Y be good for (f, X, r); in (b), let j ∈ Time and w be a stream, and Y_j(S) the family z ↦ Y_j(w, S, z) over World, as in 2.12.

(b) If p ∈ HPerm(Col) fixes past(j) pointwise, then |D(Y_j(S), Y_j(T)) − D(Y_j(p(S)), Y_j(p(T)))| ≤ r/res(cols) for all masks S, T; hence Γ(Y_j(a), Y_j(b), Y_j(c), Y_j(d)) ≤ Γ(Y_j(p(a)), Y_j(p(b)), Y_j(p(c)), Y_j(p(d))) + 6r/res(cols) for all masks a, b, c, d.

(c) For a shape: avg_j avg_w avg_b bill_j(w; road(j + 1, w, b), S, T, A, B) ≤ r/res(β)^38.

*Proof route.* (a) The bijections A → L and B → R and the identity outside A ∪ B ∪ L ∪ R form an injective map on a finite set, extended to a permutation (Mathlib `Equiv.Perm.exists_extending_pair`), and transferred (HyperfiniteLengthCategories §2.5); for a shape take k = (|A|ₕ, |B|ₕ) ∈ Lengths, A and B lying in the deck, and note that S, T, C and past(j) miss A, B, L and R. (b) The soft comparison of 2.10 with t = res(cols)⁴, 2.13(b) for D(Y_j(S), Y_j(T)) + D(Y_j(p(S)), Y_j(p(T))) ≤ 2·res(cols)²·r and 2.12(b) for the two other terms, after reindexing along act(ren p): at most 2r/res(cols)² + 6r/res(cols)⁴ ≤ r/res(cols). (c) With p from (a), the bill with A and B is at most fare_j(w, b, k) + 6r/res(cols) by (b), which is at most res(|Lengths|ₕ)·avg_k′ fare_j(w, b, k′) + 6r/res(cols), fares being nonnegative (HyperfiniteLengthCategoriesPartII §4.12(b)); with 2.13(c), the average is at most (res(β)³ + 1)²·r/res(β)^45 + 6r/res(β)^100 ≤ r/res(β)^38 (S3).

*Needs:* §§2.10, 2.11, 2.12 and 2.13; Mathlib `Equiv.Perm.exists_extending_pair`; the sections of HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII that the Dependencies of this layer list for this section.

**Checks.**

- *A finite instance of (a).* On {1, 2, 3} with A = {1}, B = ∅, L = {2} and R = ∅, the transposition of 1 and 2 maps A onto L and fixes 3; with B = R = ∅ in general, (a) moves a set S onto a set S′ of the same size and fixes every point outside S ∪ S′.
- *The constants.* 2/res(cols)² + 6/res(cols)⁴ ≤ 1/res(cols), and (x³ + 1)² ≤ 4x⁶ with 4/x^39 + 6/x^100 ≤ 1/x^38 for x = res(β) ≥ 10.
- *The run hypothesis is needed in (b).* Let dim V = 1, u ≠ v two columns of the deck, j = 0 (so past(0) = ∅) and p the transposition of u and v, and let Y_t(w, U, z) = const_1 if U = {u} and const_0 otherwise, a legal family within [0, 1]. Then D(Y_0({u}), Y_0(∅)) = 1 and D(Y_0({v}), Y_0(∅)) = 0, a difference of 1, while a charge has res(cols)·r = variance(X) ≤ 1 and so r/res(cols) < 1. This Y is no good run: a good run has Y_0(S) = X∘pad_S, and 2.10(a) with p({u}) = {v} would bound D(Y_0({u}), Y_0({v})∘act(ren p)) = 1 by 2δ.

Status: T1. Locator: OAI26lib, Kayak/Shift.lean (Core.shift, apart, shift, Shape, Shape.shift); Kayak/Spread.lean (cost_move, gap_move, himage_union, collect, collect_avg); proved in the collection's Lean development.

### 2.16 Two-sided sampling of finitely many averages; freezing pair statistics on a power

(a) Let g ≤ G be scales, I a testable type with log|I|ₕ g-moderate, P an internal probability on a testable type J (HyperfiniteLengthCategoriesPartII §4.10(b)), f : I × J → R_G legal with every val f(i, j) g-moderate, and η > 0 with 1/val η g-moderate. There are a nonempty internally finite type K, small at g and at G, and an internal x : K → J with |avg_k f(i, x_k) − E^R_P f(i, ·)| ≤ η for every i, E^R_P being the residue expectation under P (HyperfiniteLengthCategoriesPartII §4.11(c)).

(b) **Freeze.** Let ledgerD ≤ G, dim V = 1, I a type with air, J testable and nonempty, F : I × J → flags of V legal with every value within [0, 1], and η > 0 with 1/val η ledgerD-moderate. There are an object W and a legal Y : I → flags of W, every Y_i within [0, 1], with Stack(V, W), 1 ≤ dim W, val dim W ledgerD-moderate, Y_i = Y_i′ whenever F(i, ·) = F(i′, ·), and |e(Y_i, Y_i′)/dim W − avg_j e(F(i, j), F(i′, j))| ≤ η for all i and i′.

(c) *Standard two-sided sampling* (`exists_sample_abs_sub_tsum_le`). Let I be a finite type, P a finitely supported probability on a type J, b ≥ 10 a real number, f : I × J → ℝ with |f(i, j)| ≤ b for every i and every j in the support of P, log|I| ≤ b, and n ≥ b⁸ a natural number. Then some x_1, …, x_n in the support of P have |(1/n)·Σ_k f(i, x_k) − E_P f(i, ·)| ≤ 1/b for every i ∈ I, where E_P f(i, ·) = Σ_j P(j)·f(i, j), a finite sum.

*Proof route.* (c) ApproximateNashEquilibria §3.1 with the support of P as the finite set of actions, the mixed strategy P, the 2|I| functions (b ± f(i, ·))/(2b), which take values in [0, 1] there, ε = 1/(2b²) and k = n: log(2|I|) ≤ log 2 + b < b⁴/2 ≤ 2nε². The k-uniform strategy it gives is supported in the support of P, so it is the empirical law of some x_1, …, x_n there, and its one-sided bounds for the two signs, multiplied by 2b, give the two-sided bound. (a) An internal a with a(i, j) =ₐ_G val f(i, j) (HyperfiniteLengthCategoriesPartII §2.7(b)) has a g-moderate bound c (HyperfiniteLengthCategoriesPartII §3.8(c) at g); put b = max(10, c, log|I|ₕ, 1/val η), which is g-moderate, and n = ⌈b⁸⌉; transfer (c) (HyperfiniteLengthCategories §2.5) to I, P and a; K = [n] is small at g and hence at G (HyperfiniteLengthCategoriesPartII §4.12(a)); the residue averages and expectations of f are those of a up to G-tiny errors (HyperfiniteLengthCategoriesPartII §§4.11(d) and 4.12(b)), and 1/b ≤ val η. (b) (a) on I × I with g = ledgerD (log|I × I|ₕ is ρ-moderate by 1.1(a), and ρ ≤ ledgerD), P uniform on J and f((i, i′), j) = e(F(i, j), F(i′, j)) ∈ [0, 1] (SamplingFromExpandingNets §2.8(d)); W = Π_(k∈K) V and Y_i = pi_k F(i, x_k); Stack(V, W) by the closure of stacks under powers (ExtractionOfGaussianFlags §2.4(b)); dim W = res(|K|ₕ) ≥ 1 (HyperfiniteLengthCategoriesPartIII §4.17(d)); and e(Y_i, Y_i′) = Σ_k e(F(i, x_k), F(i′, x_k)) = res(|K|ₕ)·avg_k e(F(i, x_k), F(i′, x_k)) (HyperfiniteLengthCategoriesPartVI §4.11(b), HyperfiniteLengthCategoriesPartII §4.12(d)).

*Needs:* §1.1; SamplingFromExpandingNets §2.8; ApproximateNashEquilibria §3.1; the sections of HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII, HyperfiniteLengthCategoriesPartIV, HyperfiniteLengthCategoriesPartVI and ExtractionOfGaussianFlags that the Dependencies of this layer list for this section.

**Checks.**

- *The numbers of (c) at b = 10.* n ≥ 10⁸ and ε = 1/200 give 2nε² ≥ 2·10⁸/40000 = 5000 = b⁴/2, while log(2|I|) ≤ log 2 + 10 ≈ 10.693.
- *Both signs are needed.* For one index i, P uniform on {0, 1} and f(i, j) = j, the sample x_1 = … = x_n = 1 meets the one-sided bound E_P f − (1/n)Σ_k f(i, x_k) = 1/2 − 1 ≤ 1/b, but (1/n)Σ_k f(i, x_k) − E_P f = 1/2 > 1/b: the functions (b − f(i, ·))/(2b) are what exclude it.

Comparison: (c) is the sampling theorem of ApproximateNashEquilibria §3.1 in two-sided form, and (a) is its transfer to residue averages; the collection's library proves (c) by an exponential potential instead.

Status: T1. Locator: OAI26lib, Empirical.lean (exists_good, greedy, shift, empirical, the standard form, and empirical, the residue form); Kayak/Freeze.lean (freeze); proved in the collection's Lean development.

### 2.17 Empirical cubes and the raw cube theorem

splice_S(x, (y, y′)) = (the vertex with the S-columns of x and the other columns of y, y′), a balanced map Vertex × World → World. A *cube* on an object W is a map Z from masks × vertices to flags of W; Z(S) is the family x ↦ Z(S, x). For a run Y, the *road reading* of a mask S at (j, w, b) is Y♭(S) = Y_j(w, S ∪ road(j + 1, w, b)), a family over World. A permutation π of vertices is *compatible* if splice_deck(π x, z) = act(π)(splice_deck(x, z)) for all x and z. A permutation g of the packets on Col is *focused* on S if it preserves S and fixes every coordinate outside S; then it is pure on S and focused on every T ⊇ S, and if it is focused on the deck, align g is compatible. A permutation p of Col is *local* to S if it fixes every point outside S; then sew p is focused on S.

A *print* of (Y, r) on W is a cube Z on W with: Stack(V, W); 1 ≤ dim W; val dim W ledgerD-moderate; Z legal and every value within [0, 1]; Z(S, x) = Z(S, x′) whenever x and x′ agree on the columns of S; and |D(Z(S), Z(T)∘π)/dim W − avg_j avg_w avg_b D(Y♭(S), Y♭(T)∘act π)| ≤ δ for all masks S, T and every compatible π.

A cube Z on W is *raw* for (f, r) if: val dim W is ledgerD-moderate and 1 ≤ dim W; r > 0 and val r is not ledgerD-tiny; Z is legal, every value is within [0, 1], and Z(S, x) = Z(S, x′) whenever x and x′ agree on the columns of S; and, for masks inside the deck, with μ = r/res(β)^37:
- *signal:* r/10⁶ ≤ D(Z({i}), Z(∅))/dim W for every i in the deck;
- *growth:* D(Z(S), Z(∅))/dim W ≤ 2^100·r·(res(|S|ₕ) + 1);
- *gate:* E_(Z(S))(align f(c))/dim W ≤ μ whenever f(c) is focused on S;
- *renaming:* D(Z(S), Z(p(S))∘ren p)/dim W ≤ μ whenever p is local to the deck;
- *rectangles:* Γ(Z(a), Z(b), Z(c), Z(d))/dim W ≤ μ whenever Rect(a, b, c, d).

(a) A good run for (f, X, r) has a print on some W.

(b) If Y is good for (f, X, r) and Z is a print of (Y, r) on W, then Z is raw for (f, r).

(c) **The raw cube theorem.** If ledgerD ≤ G, Gossip(V) and NoPort(V), then for every file f there are an object W, a cube Z on W and r ∈ R_G with Stack(V, W) and Z raw for (f, r).

*Proof route.* (a) 2.16(b) with I = masks × vertices (a type with air, 1.1(a)), J = Time × streams × Toss_rounds × World, F((S, x), (j, w, b, z)) = Y♭(S)(splice_deck(x, z)) and η = δ (1/val δ is ledgerD-moderate, as val r is not ledgerD-tiny). F depends on x only through the columns of S, since the run reads the deck columns only through S ∪ road and the road misses the deck; average the bound of 2.16(b) over x, and the compatibility of π and the balance of splice_deck give the pair clause. (b) With π = 1, |D(Z(S), Z(T))/dim W − M(S, T)| ≤ δ, where M(S, T) = avg_j avg_w avg_b D(Y♭(S), Y♭(T)). *Signal:* 2.14(d) with the masks {i} ∪ road ⊇ bulk and road gives M({i}, ∅) ≥ r/100000, and r/100000 − δ ≥ r/10⁶. *Growth:* 2.13(b) with Δ = S gives at most 13δ + 2^85·res(|S|ₕ)·r ≤ 2^100·r·(res(|S|ₕ) + 1). *Gate:* f(c) is focused on the deck, so align f(c) is compatible, and pure on S ∪ road ∪ U for every U, so 2.12(c) bounds each term by 2δ; the total is 3δ ≤ μ. *Renaming:* p fixes past(j) and the road, so 2.12(b) gives 4δ ≤ μ. *Rectangles:* masks a, b, c, d inside the deck with Rect(a, b, c, d) are S ∪ A, T ∪ A, T ∪ B, S ∪ B for the shape S = a ∩ d, T = b ∖ (a ∖ d), A = a ∖ d, B = d ∖ a; the six terms of Γ combine to the average bill of 2.15(c), so the bound is r/res(β)^38 + 6δ ≤ μ (S3). (c) 1.8(b), 2.11(a), (a) and (b).

*Needs:* §§1.1, 1.8, 2.9, 2.10, 2.11, 2.12, 2.13, 2.14, 2.15 and 2.16; SamplingFromExpandingNets §1.2; the sections of HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartVI, ExtractionOfGaussianFlags and ExtractionOfGaussianFlagsPartII that the Dependencies of this layer list for this section.

**Checks.**

- *Rectangles and shapes.* For two deck columns u ≠ v, Rect({u, v}, {v}, ∅, {u}) holds (at u through the second alternative of HyperfiniteLengthCategoriesPartVI §4.13(d), at v through the first), and the route's shape is S = {u}, T = ∅, A = {v}, B = ∅, with S ∪ A, T ∪ A, T ∪ B, S ∪ B equal to the four masks. Rect({u}, {v}, {u}, {v}) fails at u.
- *The orthonormal model.* For the cube S ↦ Σ_(i∈S) e_i of an orthonormal family in a Euclidean space, every rectangle has gap 0: for ({u, v}, {v}, ∅, {u}) it is 1 + 1 + 1 + 1 − 2 − 2 = 0, while the quadruple ({u}, {v}, {u}, {v}), which is no rectangle, has gap 2 + 2 + 2 + 2 − 0 − 0 = 8. There a singleton is at squared distance 1 from ∅ and S at |S|; a raw cube asks the same shape of statistics, with the signal r/10⁶, the growth 2^100·r·(|S| + 1) and the rectangle error μ, normalised by dim W.
- *The constants of (b).* r/100000 − r/res(β)^800 ≥ r/10⁶; 13δ ≤ 2^100·r; and 3δ, 4δ and r/res(β)^38 + 6δ are at most μ = r/res(β)^37.

Comparison: OAI26TSF §13.2.4 (pp. 358–359) pads sublists of h variable columns cyclically by fillers, takes approximate barycentres of the h terminal flags and compares squared distances with the size of the symmetric difference, up to a small error, through a Euclidean model (its claims (1)–(2)). Here there are no barycentres and no model: a mask reads its columns from the input and the others from a dummy, midpoints of random blocks drive the rectangle gaps down, the sampling lemma freezes the pair statistics on a stack, and the raw cube has a lower bound on singletons, a linear upper bound and small rectangle gaps.

Status: T1. Locator: OAI26lib, Kayak/Mix.lean (splice, sp_balanced, Cube, shortRead, compatible, Print, vp, Take, render); Kayak/Focus.lean (Focus, Focus.pure, Focus.mono, Local, Local.sewFocus, Focus.compatible); Kayak/Raw.lean (mist, Raw, readPair, print_pair, print_signal, print_growth, print_gate, himage_fix, print_perm, as_shape, print_rect, printed, raw); proved in the collection's Lean development.

### Examples

The slot permutations of a one-column mask in four columns (2.9, Checks); the empty blocks of a round; the road of the last round, which is the bulk; the rectangle ({u, v}, {v}, ∅, {u}) with its shape; the orthonormal model of a cube, whose rectangle gaps vanish.

### Dependencies

2.9 uses 1.4, SamplingFromExpandingNets §1.2, HyperfiniteLengthCategories §2.5, HyperfiniteLengthCategoriesPartVI §4.13 and Mathlib `Equiv.Perm.exists_extending_pair`; 2.10 uses 1.3, 1.4, 1.8, 2.9, SamplingFromExpandingNets §2.8, HyperfiniteLengthCategoriesPartII §4.12 and HyperfiniteLengthCategoriesPartVI §4.13; 2.11 uses 1.1, 1.5, 1.8, 2.9, HyperfiniteLengthCategories §2.5, HyperfiniteLengthCategoriesPartII §§4.12 and 5.14, ExtractionOfGaussianFlags §2.5 and ExtractionOfGaussianFlagsPartII §4.15; 2.12 uses 1.3, 2.9, 2.10, 2.11, HyperfiniteLengthCategoriesPartII §§2.6, 4.12 and 5.14, HyperfiniteLengthCategoriesPartVI §4.13 and ExtractionOfGaussianFlagsPartII §1.2; 2.13 uses 1.5, 2.10, 2.11, 2.12, SamplingFromExpandingNets §1.2, HyperfiniteLengthCategories §2.5 and HyperfiniteLengthCategoriesPartII §§2.6, 4.12, 4.13 and 5.14; 2.14 uses 1.3, 1.4, 1.8, 2.9, 2.10, 2.11, 2.12, HyperfiniteLengthCategoriesPartII §§2.6, 4.12 and 5.14 and ExtractionOfGaussianFlagsPartII §1.2; 2.15 uses 2.10, 2.11, 2.12, 2.13, HyperfiniteLengthCategories §2.5, HyperfiniteLengthCategoriesPartII §§2.6, 4.12 and 5.14 and Mathlib `Equiv.Perm.exists_extending_pair`; 2.16 uses 1.1, SamplingFromExpandingNets §2.8, ApproximateNashEquilibria §3.1, HyperfiniteLengthCategories §§2.5 and 4.9–4.12, HyperfiniteLengthCategoriesPartII §§2.6, 2.7, 3.8, 4.10, 4.11 and 4.12, HyperfiniteLengthCategoriesPartIII §§2.4, 3.9, 4.15 and 4.17, HyperfiniteLengthCategoriesPartIV §§1.2–1.4, HyperfiniteLengthCategoriesPartVI §§3.10 and 4.11 and ExtractionOfGaussianFlags §2.4; 2.17 uses 1.1, 1.8, 2.9–2.16, SamplingFromExpandingNets §1.2, HyperfiniteLengthCategoriesPartII §§2.6, 4.12 and 5.14, HyperfiniteLengthCategoriesPartVI §4.13, ExtractionOfGaussianFlags §§2.4 and 2.5 and ExtractionOfGaussianFlagsPartII §4.15.

## Downstream consumers

- **ExtractionOfGaussianFlagsPartIV** (from a raw cube to a located cube): starts from the raw cube theorem 2.17(c), and uses the Conventions (β, cols, short, D, E_x(g) and Γ), 1.1 with 1.1(a) (types with air, Col, Row and vertices), 1.4 (renamings), 1.8 (files), 2.9 (masks), 2.10 (the two recalled inequalities and the soft comparison), 2.11 (the deck), 2.15 (moving blocks, with 2.15(a)), 2.16 (sampling, with 2.16(a)) and 2.17 (cubes, focused and local permutations, μ and raw cubes). It derives the first half of the extraction theorem.
- Through it, the extraction theorem for Gaussian flags (ExtractionOfGaussianFlags §2.8, proved in ExtractionOfGaussianFlagsPartVI), VerticalFluxReduction, VerticalFluxReductionPartII and VerticalFluxReductionPartIII, and the end goals ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness.

## Scope and ownership

This roadmap owns the sections 1.1–2.17 above: types with air, the bit matrices, their generators and the room of a clock; the non-expanding witness of a failed port; the energy calculus of permutations of a family of flags, with perturbation, noisy midpoint steps and commuting involutions; flips and renamings of columns; draws with truncation, the right walk and the right-walk net; smoothings along the right walk; the power law; files, the mixed generator, charges and the charge theorem; padding by a dummy matrix; mean squares, the soft comparison and the midpoint bound; column blocks, streams and good runs with the run theorem; stability; roads, bills, fares and the drift; the signal; shapes and moving blocks; two-sided sampling in its standard and residue forms and the freeze; splicing, road readings, compatible, focused and local permutations, prints, raw cubes and the raw cube theorem. Bit matrices, files, runs over masks of columns, roads, prints and raw cubes are the source collection's own objects. The family as a whole states and proves the collection's form of OAI26TSF Theorem 13.5, "Extraction of Gaussian flags" (p. 350, in Section 13, p. 348); this roadmap carries the first two steps of the first half of that proof, and the manuscript's own steps are compared at 1.8, 2.13, 2.14 and 2.17.

It does not treat the zoom of a raw cube, grounding by graded bins, the lattice form of Fano's theorem for cuts, located cubes, or the derivation of the fields of ExtractionOfGaussianFlags §2.7(f) from equipment and the absence of a port: ExtractionOfGaussianFlagsPartIV treats them, starting from 2.17(c). The gossip property is a hypothesis here: ExtractionOfGaussianFlagsPartII defines it (its §4.15(c)) and proves it for the stacks of an equipped object (its §4.15(d)).

Stated by other roadmaps and used above, by section:

- transfer, internal types, testable types and legality: HyperfiniteLengthCategories §§2.5, 3.6, 3.8 and 4.9–4.12;
- comparison relations, scales, residue fields, small types and internal approximation, extrema, internal probabilities, residue expectations, sums and averages, telescoping, the sequences of scales and internal permutations: HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 2.7, 3.8, 4.10–4.13 and 5.14;
- length categories, objects, dimension and the dimension of a hyperfinite product: HyperfiniteLengthCategoriesPartIII §§2.4, 3.9, 4.15 and 4.17;
- flags and their operations: HyperfiniteLengthCategoriesPartIV §§1.2–1.4;
- the distance of flags, midpoints with the CN inequality and the two-pair bound, quadrilateral gaps, rectangles, hyperproducts of flags, and bits, packets, tapes, sew, align, purity and himage: HyperfiniteLengthCategoriesPartVI §§3.10, 4.11 and 4.13;
- clocks, balanced maps, decks with write and cap, nets, variance, edge energy, expansion and ports, the gap of two families with its inequalities, and the bound d² ≤ dim V within [0, 1]: SamplingFromExpandingNets §§1.1, 1.2, 1.6 and 2.8;
- the constants ledgerD and iterCap, stacks with their closure under powers, and the absence of a port: ExtractionOfGaussianFlags, Conventions and §§2.4 and 2.5;
- the gossip property and the propagation of bounds over moderate ranges: ExtractionOfGaussianFlagsPartII §§4.15 and 1.2;
- the sampling theorem for k-uniform strategies: ApproximateNashEquilibria §3.1;
- the averaged quadrilateral inequality for commuting permutations of a finite set: CATZeroSpaces §1.4 (the finite form of the third claim of 1.3(c) and of 1.3(d); the routes of 1.3 prove the residue-average forms directly).

Compared only, at the sections named above, and not applied: MetricPoincareInequalities §§2.5(b), 2.6(b), 2.7(a) and 3.9(c)(iv); SamplingFromExpandingNets §§2.8(c) and 2.9(b)(i)–(ii); ArithmeticTensorProductFormulaPartV §4.1(a); and OAI26TSF §§13.2.2–13.2.4.

This roadmap owns the two-sided sampling lemma 2.16(c): ApproximateNashEquilibria §3.1 states the one-sided bound for functions with values in [0, 1], from which 2.16(c) is derived.

Already in the library and cited, not restated: the extension of an injection from a finite type to a permutation (Mathlib `Equiv.Perm.exists_extending_pair`), and the cardinalities of products, maps, finite subsets and permutations with the bound n! ≤ nⁿ (Mathlib `Nat.card_prod`, `Nat.card_fun`, `Fintype.card_finset`, `Nat.card_perm`, `Nat.factorial_le_pow`).

## Exact supplier contracts

### From Mathlib

- `Equiv.Perm.exists_extending_pair` (`Mathlib/Logic/Equiv/Fintype.lean`): for a finite type α and injective f, g : α → β, some permutation σ of β has σ(f a) = g a for every a; in 2.9(b) and 2.15(a).
- `Nat.card_prod` and `Nat.card_fun` (`Mathlib/SetTheory/Cardinal/Finite.lean`), `Fintype.card_finset` (`Mathlib/Data/Fintype/Powerset.lean`), `Nat.card_perm` (`Mathlib/Data/Finite/Perm.lean`) and `Nat.factorial_le_pow` (`Mathlib/Data/Nat/Factorial/Basic.lean`, n! ≤ nⁿ): transferred in 1.1.
- `PMF`, `PMF.support` (`Mathlib/Probability/ProbabilityMassFunction/Basic.lean`), `Real.log` (`Mathlib/Analysis/SpecialFunctions/Log/Basic.lean`) and `tsum`: the carriers of the Lean statement `exists_sample_abs_sub_tsum_le` of 2.16(c), a finitely supported probability being a `PMF` with finite support and E_P f(i, ·) the sum of P(j)·f(i, j) over the support.

### From TauCetiRoadmap.HyperfiniteLengthCategories

HyperfiniteLengthCategories §2.5 (transfer and the quotation ★), §3.6 ([n], internal maps and predicates, internal cardinality), §3.8 (testable types) and §§4.9–4.12 (legal families and the closure rules of legality). Assumed: transfer of first-order facts about finite types and natural numbers to their internal counterparts, and closure of legality under the constructions used above.

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartII

HyperfiniteLengthCategoriesPartII §1.1 (the laws of ≼_g, ≺_g and ≤ₐ_g, (b)); §1.2 (scales, moderate and tiny elements, (d); testable as |I|ₕ ≼_H 1, (e)); §2.6 (R_G, val and res, monotone and multiplicative on moderate elements, with square roots, (a)–(c)); §2.7 (internal approximations of legal residue families, (b); small types are testable, (d)); §3.8 (moderate bounds of legal families, (c)); §4.10 (internal probabilities, (b)); §4.11 (residue integrals and expectations and their approximation, (c)–(d)); §4.12 (small types, (a); residue sums, (b)–(c); averages, reindexing along legal bijections and the product rule, (d)); §4.13 (exact telescoping over internal predicates, (d), and over [n], (e)); §5.14 (log 2 ≤ 1, (a); Q_i and QS_i, (c); Slack_i, SlackS_i and Cloud_i with their gaps, (d); internal permutations, (f)).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartIII

HyperfiniteLengthCategoriesPartIII §2.4 (length categories at a scale), §3.9 (objects, Sub and dim), §4.15 (hyperfinite products) and §4.17 (dim Π_i A_i = Σ_i dim A_i for a small index type, (d)).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartIV

HyperfiniteLengthCategoriesPartIV §§1.2–1.4 (flags, "within [a, b]", const_a, + and scale).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartVI

HyperfiniteLengthCategoriesPartVI §3.10 (the distance d of two flags); §4.11 (hyperproducts pi of flags, with d(pi x, pi y)² = Σ_i d(x_i, y_i)², (b)); §4.13 (d is a pseudometric with the triangle inequality, (a); mid(X, Y) with the CN inequality and d(mid(X, Y), mid(Z, W))² ≤ (d(X, Z)² + d(Y, W)²)/2, (b); quadGap ≥ 0 and d(mid(X, Z), mid(Y, W))² ≤ quadGap(X, Y, Z, W)/4, (c); Rect, (d); bits, packets, tapes, sew, align, "preserves", "pure" and himage, (e)).

### From TauCetiRoadmap.SamplingFromExpandingNets

SamplingFromExpandingNets §1.1 (clocks with q = 2^L and d = res q, and 1 ≺ d, (a)); §1.2 (balanced maps and their averaging laws, (a); decks, write, cap and the refreshing law, with the average over Bit, (b)); §1.6 (nets, variance, edge, expansion and Port(c, V), (a)–(c)); §2.8 (e(X, Z) ≤ 2e(X, Y) + 2e(Y, Z); the gap, with gap(F, A) ≤ 2gap(F, H) + 2gap(H, A) and gap(A, A∘σ) ≤ 6gap(A, B) + 4gap(B, B∘σ), (a); d(X, Y)² ≤ dim V for flags within [0, 1], (d)). Compared: §2.8(c) at 1.3 and §2.9(b)(i)–(ii) at 1.6.

### From TauCetiRoadmap.ExtractionOfGaussianFlags

The Conventions (the constants ledgerD = QS_510000000 and iterCap = Slack_680000000); §2.4 (stacks, with their closure under the powers W^J for J small at ledgerD and at G, (b)); §2.5(c) (NoPort(V): dim V = 1, id + id injective on V, and a clock c at G with q ledgerD-moderate, v(ledgerD) ≼_q 1 and Port(c, V) false). Its sections are cited at the ids of its layers, the section the family numbers N being k.N.

### From TauCetiRoadmap.ExtractionOfGaussianFlagsPartII

ExtractionOfGaussianFlagsPartII §1.2(d) (propagation: for a testable I, legal f : ℕˢ × I → R_G, a, r ∈ R_G and a G-moderate n, if f(0, ·) ≤ a and, for t < n, f(t, ·) ≤ p implies f(t + 1, ·) ≤ p + r, then f(t, i) ≤ a + res(t)·r for t ≤ n); §4.15(c) (Gossip(V): for n ≤ iterCap, a testable I, legal a, b : ℕˢ × I → I, legal X : I → flags of V within [0, 1] and ε > 0, there are legal flags Y_t(i) within [0, 1] with Y_0 = X and d(Y_(t+1)(i), mid(Y_t(a_t i), Y_t(b_t i))) ≤ ε for t < n). Its sections are cited at the ids of its layers, the section the family numbers N being k.N: the family's §2(d) is §1.2(d) and its §15(c) is §4.15(c).

### From TauCetiRoadmap.ApproximateNashEquilibria

ApproximateNashEquilibria §3.1 (the sampling theorem: for a finite type J, f : J → ι → ℝ with values in [0, 1], a mixed strategy x on a finite set of actions ι, ε > 0 and k ∈ ℕ with log|J| < 2kε², some k-uniform strategy x′ with x(a) ≠ 0 whenever x′(a) ≠ 0 has x·f(c) − ε ≤ x′·f(c) for every c ∈ J), in 2.16(c).

### From TauCetiRoadmap.CATZeroSpaces

CATZeroSpaces §1.4 (the averaged quadrilateral inequality for commuting permutations): for a symmetric function D on a finite nonempty set S with values in a linearly ordered field, satisfying D(w, y) + D(x, z) ≤ D(w, x) + D(x, y) + D(y, z) + D(z, w), and with E(σ) = |S|⁻¹·Σ_x D(x, σ(x)) for a permutation σ of S, E(σ⁻¹) = E(σ), E(gh) + E(gh⁻¹) ≤ 2E(g) + 2E(h) for commuting permutations g and h, and E(h_1⋯h_k) ≤ Σ_i E(h_i) for pairwise commuting involutions (k ≥ 1, and k = 0 when D vanishes on the diagonal). Used at 1.3, whose third claim of (c) and whose (d) are its forms with residue averages over a testable type, quadGap ≥ 0 (HyperfiniteLengthCategoriesPartVI §4.13(c)) standing in for the quadrilateral inequality; the route of 1.3 proves those forms directly by the same argument. Compared: CATZeroSpaces §§1.1 and 1.3, the CN and quadrilateral inequalities for real-valued metrics, whose forms for flags are those of HyperfiniteLengthCategoriesPartVI §4.13(b)–(c).

## References

- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, preprint, December 19, 2026 edition, in the authors' repository openai/math at commit 25d68c0. Machine-written and not refereed. Section 13 (p. 348); Theorem 13.5 (p. 350); §13.2.2 with Definition 13.10 (pp. 354–356); §13.2.3 (pp. 356–357); §13.2.4 (pp. 358–359).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, folder lean/OAI of openai/math at commit 25d68c0. Machine-written and not refereed. The files under lean/OAI/NumberTheory/EllipticRank/XTR named at each section.
