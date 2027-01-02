# Roadmap: extraction of Gaussian flags, part II — tight sectors, lattice iteration and the vertical channel

**Summary.** This roadmap serves three arithmetic results that a machine-written source collection proves from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (ZerosOfEllipticLFunctions), the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing), and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). Their proofs pass through VerticalFluxReduction and its Parts II and III, the last of which derives the flux theorem of VerticalFluxReductionPartII from the strictification theorem of VerticalFluxReduction and the extraction theorem for Gaussian flags stated in ExtractionOfGaussianFlags; ExtractionOfGaussianFlagsPartIV proves the first half of the extraction theorem from the three properties established here and the raw cube of ExtractionOfGaussianFlagsPartIII, and ExtractionOfGaussianFlagsPartVI proves the second half and the theorem.

The setting is a vertical arrow v from an object V of a length category at a scale H to an object O of one at a smaller scale G: a submodular slack on the sectors of V, a lattice map pass from the tight sectors onto the subobjects of O, and two axioms bounding actual lengths. It reads integral flags of O by lists of tight sectors, adds them by merging lists, iterates list programs and finds a plateau of a logarithmic cost over a forest of lattice moves. Its headline theorems:

- *Exact prefix sums.* If V is depth complete at d, then for every testable I, all G-moderate l ≤ d and r ≥ 0, and every legal family F(i, t) of integral flags of O on [−r, r], some legal family X(i, t) on [−lr, lr] has X(i, 0) = 0 and X(i, t + 1) = X(i, t) + F(i, t) for t < l; so every equipped object has the property Writes.
- *Midpoint iteration to any precision.* If ledgerD ≤ G and V is depth complete at iterCap, then for every n ≤ iterCap, testable I, legal maps a, b from ℕˢ × I to I, legal family X of flags of O within [0, 1] and ε > 0, some legal family Y within [0, 1] has Y(0) = X and d(Y(t + 1, i), mid(Y(t, a(t, i)), Y(t, b(t, i)))) ≤ ε for t < n: the property Gossip, which every stack of an equipped object has too.
- *Carrying flags.* If O is equipped for a recipient P, W is a stack of O of dimension not ledgerD-tiny, I is testable with |I|ₕ ≤ Cloud_685000000 and r ≥ 0 is ledgerD-moderate, then every legal family X over I of integral flags of W on [−r, r] has a flag transfer with factor Q_0, at every scale from QS_100 to QS_509999900, to a legal family of flags on [−r, r] with ok cuts of an object V′ of positive dimension with P(V′, ok): the property Carries.
- *Choosing seeds for consensus.* Let d be a pseudometric on a set M with values in a linearly ordered field, and μ a midpoint map with d(μ(x, y), μ(a, b)) ≤ (d(x, a) + d(y, b))/2. If points Y(t, i, s), indexed by times t, vertices i and the seeds s of a finite nonempty type, start at x₀(i) and, for parent maps a and b of the vertices and every t < n, have midpoint errors d(Y(t + 1, i, s), μ(Y(t, a(t, i), s), Y(t, b(t, i), s))) whose average over the seeds is at most r, then one seed per time and vertex gives a family whose midpoint errors for t < n are all at most (1 + 4n)·r. Its residue form, with the same route, is the consensus step of Gossip.

ExtractionOfGaussianFlags supplies the arrows, stacks, recipients, equipment, constants and the statements of Writes and Carries; HyperfiniteLengthCategories and its Parts II, III, IV and VI supply internal types, scales, residue fields and sums, length categories, flags and sectors; GlobalAndLocalRegisters supplies depth completeness.

## How to read the build

Layer 1 records the comparisons of the named sizes and the descent of tiny errors over moderate ranges. Layer 2 builds tolls and joins of tight sectors, lists and their bills, the reading of integral flags by lists and flag addition by merges. Layer 3 runs list programs and proves exact prefix sums. Layer 4 rounds midpoints with one coin per round and proves Gossip, and closes with the consensus theorem for any pseudometric space with midpoints. Layer 5 builds the vertical channel, from the mass and flow of sectors through the forest, the guard and the plateau to the window that carries flags.

## Conventions

- **Numbering.** The other parts of the family cite this roadmap by the numbers §1–§26 with clause letters. Section N is section k.N here, k its layer, and every clause letter is kept: §2(d) is §1.2(d), §15(c) is §4.15(c) and §26(c) is §5.26(c).

  | Cited as | Here | Subject |
  | --- | --- | --- |
  | §§1–2 | 1.1–1.2 | named sizes; descent over moderate ranges |
  | §§3–8 | 2.3–2.8 | tolls and joins; focus onto stacks; lists and bills; reading integral flags; merges; the bill of a merge |
  | §§9–11 | 3.9–3.11 | braided maps and execution; accumulation; exact prefix sums |
  | §§12–15 | 4.12–4.15 | rounded merges; coins and trails; typical seeds and the ensemble; consensus and Gossip |
  | §§16–26 | 5.16–5.26 | mass and flow; the forest; the guard; load, tariff and plateaus; existence of a plateau; near pairs and the energy; the three-cell protocol; the drop of capacity; the window; length and cut-logic rules; carrying flags |

  Two units have no counterpart in that numbering: the clause 3.11(a) (prefix sums along any vertical arrow, of which the family's §11 is 3.11(b)) and the section 4.27 (consensus in a pseudometric space with midpoints).
- **The family's suppliers.** HyperfiniteLengthCategories and its Parts II, III, IV and VI are cited at the ids of their layers: in each, the section with minor id N is the one the family cites as §N, so that the family's short reference 14(d) to the second part is HyperfiniteLengthCategoriesPartII §5.14(d). ExtractionOfGaussianFlags is cited at its own ids: the family's Part I §§3, 4, 5 and 7 are its §§2.3, 2.4, 2.5 and 2.7, and its constants are those of its Conventions. GlobalAndLocalRegisters §4.11 is the family's GLR §11.
- **Needs lines and Dependencies.** The *Needs:* lines cite the sections of this roadmap, GlobalAndLocalRegisters §4.11 and Mathlib declarations directly. The sections of ExtractionOfGaussianFlags and of HyperfiniteLengthCategories and its Parts II, III, IV and VI that a section needs are listed, signed, section by section in the `### Dependencies` of its layer, and its *Needs:* line names those roadmaps in a closing clause that points there.
- **Notation from the suppliers.** Internal types, the quotation ★ and transfer, ℕˢ, ℤˢ, ℝˢ, internal cardinality |A|ₕ, [n] = {0, …, n − 1}, testable types and probes, plots, legal families and the closure rules are those of HyperfiniteLengthCategories §§2.5, 3.6–3.8 and 4.9–4.11. The relations ≼_g, ≺_g, ≤ₐ_g and =ₐ_g, scales G with value v(G) and of(x), G-moderate and G-tiny elements, R_G with val and res_G, √, types small at G, ε_G and legal extrema and selections, internal means and residue integrals, residue sums Σ and averages avg, telescoping, and the sequences Q_i, QS_i, Slack_i and Cloud_i with K = 510000000 are those of HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 2.7, 3.8, 4.10–4.13 and 5.14. Length categories at a scale, objects, Sub X with dim, the leakage D(U, V) = dim U − dim(U ⊓ V), isomorphisms, subobjects as objects and quotients, products Π and joins ⋁ are those of HyperfiniteLengthCategoriesPartIII §§2.4, 2.7, 2.8, 3.9, 3.13, 3.14, 4.15 and 4.16. Flags with cuts X_t, "within [a, b]", +, shift and scale, frames and codes are those of HyperfiniteLengthCategoriesPartIV §§1.2–1.4, 3.8 and 3.9. ZSeg(a, b), integral flags "on [a, b]", step families and floors, the distance d of flags and mid(X, Y) = scale(X + Y, 1/2), and sectors with obj, up, down and through(a, b) = (a.hi, b.lo ⊔ a.hi) are those of HyperfiniteLengthCategoriesPartVI §§4.12–4.14.
- **The standing arrow.** v is a vertical arrow (ExtractionOfGaussianFlags §2.3(b)) from an object V of a length category E at the scale H to an object O of a length category C at the scale G, at the control scale D with D ≤ G ≤ H; its band is slack with the sectors south ≤ north, its map pass and its unit. *Sectors* are sectors of V, ordered and combined componentwise; *tight* is ExtractionOfGaussianFlags §2.3(a). The axiom on the unit is called *bound* here: val(D(north.lo, south.hi)/unit) is D-moderate; the last axiom is called *width*: for tight a ≤ b, dim pass(b) − dim pass(a) ≲ D(b.lo, a.hi)/unit. The leakage is written in both forms D(a, b) = dim a − dim(a ⊓ b) = dim(a ⊔ b) − dim b (HyperfiniteLengthCategoriesPartIII §3.9(c)).
- **Comparisons up to tiny errors.** For x, y ∈ R_H, x ≲ y means that val max(x − y, 0) is G-tiny, the relation ≤ₐ of HyperfiniteLengthCategoriesPartII §1.1 at res_H(v(G)) read through values (HyperfiniteLengthCategoriesPartII §2.6(a)); for x, y ∈ R_G, x ≲ y means x ≤ y. ≤ₐ_T and =ₐ_T without further words are those relations at v(T) in ℝˢ. A comparison of an element of R_G with one of R_H is made through values.
- **Sizes and constants.** A *size at G* is an n ∈ ℤˢ with n ≥ 0 and n G-moderate; ZSeg(0, n) is then G-small and nonempty. stamp_n(t) = min(t, n). ledgerD = QS_510000000 = QS_K and iterCap = Slack_680000000 are the constants of ExtractionOfGaussianFlags (its Conventions), and so are locPrice = QS_100 and locTier = QS_509999900, written out here. shelf = of(Cloud_685000000).
- **Junk values.** Division is total with x/0 = 0, so a statement that divides by dim O assumes dim O > 0 where it matters (5.16(a)). The join ⋁ of an illegal family is ⊤ and a residue sum of an illegal family has a fixed value (HyperfiniteLengthCategoriesPartIII §4.16(d), HyperfiniteLengthCategoriesPartII §4.11(c)); every statement that needs legality says so.
- **Words with other meanings.** The *bill of a list* bill(x, i) (2.5) and the *bill of a node* nodeBill(i) (5.19(c)) are different objects. The *toll* toll(x) = max(slack x, 0) of a sector (2.3(a)) is neither the toll_y(p) of a predicate in SamplingFromExpandingNetsPartII §1.4(c) nor the toll of a move of shapes in ObstructionToMixing §1.5. The *excess of a pair of sectors* pexcess(x) (5.21(c)) is not the excess(X, Y, r) of two flags (HyperfiniteLengthCategoriesPartVI §4.13(d)). The *arrow mass* mass(h) = dim pass(h)/dim O of a sector (5.16) is not the mass(i) of an atom of a frame (HyperfiniteLengthCategoriesPartIV §3.8). The fee Qfee = low(κ, ·) (5.21(c)) is written so to keep it apart from the scales Q_i. The *sector pair* pair(l, r) (2.3(c)) is not the pairing of two flags (HyperfiniteLengthCategoriesPartIV §3.10). *Moves of depth d* (5.17) are lattice words, not the moves of flags along isomorphisms (HyperfiniteLengthCategoriesPartIV §1.4(e)). span, jam and extra (5.22) are pairs of sectors, not the span of HyperfiniteLengthCategoriesPartIV §1.4(a). The *charge* κ of a guard or a plateau (5.18, 5.19(b)) is not the charge of HyperfiniteLengthCategoriesPartVI §4.14(d), and is written κ to keep the letter c free for the third label of 5.22. image(x) and loss(x) (5.24) are not the image of a map nor the loss of a grading (HyperfiniteLengthCategoriesPartVI §4.15). A *ready* list (2.5) has nothing to do with the proposition ready of HyperfiniteLengthCategoriesPartV. Gossip(O) (4.15(c)) is a property of an object, not a gossip run of SamplingFromExpandingNets §2.15(a). The *guard* κ of a forest (5.18) is not a u-guarded matrix of RestrictionSpacesOfStations §1.3, and stamp_n(t) = min(t, n) (Sizes and constants, above) is not a stamp of RestrictionSpacesOfStations §1.6. The leakage D(·, ·) and the control scale D are different objects, and so are the midpoint map μ of a midpoint pseudometric (4.27) and the legal map μ on the nodes of a forest (5.18(c)). The names of the collection's objects (toll, list, bill, gate, form, weave, merge, braided, fetch, trail, forest, guard, plateau, label, window, image) are defined where they first appear.
- **Statuses and the collection's proofs.** Every section carries a status. *T1*: the route written is complete from Mathlib, the cited sections of the named roadmaps and earlier sections, with every inequality written out. Every statement of 1.1–5.26 is proved in the collection's Lean development (OAI26lib, folder lean/OAI/NumberTheory at commit 25d68c0, files with no sorry, axiom or native_decide), with its declaration located at the section; the files and declarations are named in plain type, as the library's names and not as Lean names of this roadmap, with X = EllipticRank/XTR (namespace OAI.NumberTheory.RankCircuits.XTR). The clause 3.11(a), the section 4.27 and the Checks are written here and are not the collection's; 3.11(a) is proved in that development inside the proof of 3.11(b). OAI26TSF, the manuscript on Tate–Shafarevich groups, is cited by printed number and page and is compared, never used. Both texts are machine-written and unrefereed.
- **Formal statements.** The headlines prefix sums (3.11), Gossip (4.15(c)–(d)) and the carrying of flags (5.26) are about length categories at a scale, flags, legal families, vertical arrows and depth completeness, whose carriers are targets of HyperfiniteLengthCategories and its Parts II, III, IV and VI, ExtractionOfGaussianFlags and GlobalAndLocalRegisters and are in neither pinned library; the roadmap's Lean file names them in its module docstring as not statable at the pins, with the carriers they need. The fourth headline, the consensus theorem 4.27, lives in a pseudometric space with values in a linearly ordered field and a finite nonempty seed type, and the Lean file states it against the pinned Mathlib, with the one structure it needs, `MidpointPseudometric`, which extends Mathlib's bundled pseudometric `PseudoMetric` by the midpoint map, as `MidpointPseudometric.exists_seeds_consensus`.

## Layer 1: Named sizes and descent over moderate ranges

Every later route compares a handful of fixed quantities (ledgerD, iterCap, shelf and the Q_i, Slack_i and Cloud_i) and carries tiny errors along a moderate number of steps. This layer records those comparisons once, and proves the descent and selection lemmas that replace an induction on an external predicate.

### 1.1 Named sizes

For every standard n:

(a) iterCap ≤ Q_K and Q_0 ≤ Q_K; these numbers and every Q_K^n are ledgerD-moderate, hence G-moderate when ledgerD ≤ G.

(b) Q_K^n + 1 ≤ Cloud_685000000. So ledgerD-moderate quantities are shelf-moderate, and an internally finite type I with |I|ₕ ≤ Cloud_685000000 is small at shelf.

(c) A type K small at shelf has |K|ₕ ≤ Cloud_680000000 = exp(iterCap); iterCap·Slack_680000000 ≤ Slack_600000000; and an internally finite type I with |I|ₕ ≤ Cloud_600000000 or |I|ₕ ≤ Cloud_680000000 is testable.

(d) Q_0·Q_509999900^n < Slack_680000000.

(e) log(1 + Q_K^n) ≤ log Q_(K+1), and 2^n·log Q_(K+1) < Q_0.

(f) If QS_100 ≤ T ≤ QS_509999900 and ledgerD ≤ G, then T < G, Q_0 is T-moderate, and every G-tiny element is T-tiny.

(g) If G < H, then 1/v(H) is G-tiny.

*Proof route.* All of it is HyperfiniteLengthCategoriesPartII §5.14 at the named indices, with HyperfiniteLengthCategoriesPartII §1.2 for the order of scales. (a) Slack_i ≤ Slack_0 = Q_K and Q_i increases with i (HyperfiniteLengthCategoriesPartII §5.14(b), (d)); v(ledgerD) is equivalent to Q_K (HyperfiniteLengthCategoriesPartII §5.14(c)), so the powers of Q_K are ledgerD-moderate, and moderate at a scale is moderate at every larger one (HyperfiniteLengthCategoriesPartII §1.2(d)). (b) 1 ≺_(Q_K) Cloud_i for every i, and v(shelf) is equivalent to Cloud_685000000 (HyperfiniteLengthCategoriesPartII §1.2(b)). (c) |K|ₕ ≤ Cloud_685000000^c for a standard c, and Cloud_685000000^c < Cloud_680000000 since 1 ≺_(Cloud_j) Cloud_i for i < j; log Slack_680000000 ≺ log Slack_600000000 gives 2·log Slack_680000000 < log Slack_600000000; Cloud_i lies below the horizon for i > 0, so a type of internal cardinality at most Cloud_i is testable (HyperfiniteLengthCategoriesPartII §2.7(d)). The comparison (d) and the last clause of (c) are the facts (C2) and (C4) that ExtractionOfGaussianFlags records in its Conventions, at these indices. (d) 1 ≺_(Q_(K−1)) Slack_i, and Q_0, Q_509999900 ≤ Q_(K−1). (e) 1 ≺_(Q_K) Q_(K+1) gives Q_(K+1) > Q_K^(n+1) ≥ 1 + Q_K^n; 1 ≺_(log Q_(K+1)) Q_0 gives Q_0 > (log Q_(K+1))² ≥ 2^n·log Q_(K+1), log Q_(K+1) being infinite. (f) QS is strictly increasing, so T ≤ QS_509999900 < QS_K = ledgerD ≤ G; Q_0 ≤ Q_100 ≼ v(T); tiny at G is tiny at every T ≤ G (HyperfiniteLengthCategoriesPartII §1.2(d)). (g) G < H says 1 ≺_(v(G)) v(H) (HyperfiniteLengthCategoriesPartII §1.2(c)), which is the statement.

*Needs:* the sections of ExtractionOfGaussianFlags and HyperfiniteLengthCategoriesPartII that the Dependencies of this layer list for this section.

**Checks.**

- *The two families run in opposite directions.* Q_i increases with i while Slack_i and Cloud_i decrease: 1 ≺_(Q_0) Q_1, but 1 ≺_(Cloud_685000000) Cloud_680000000, since Slack_680000000 exceeds every standard multiple of Slack_685000000. Reading Cloud_i as increasing in i, as Q_i is, would make (c) false: a type small at shelf could then be as large as a power of Cloud_685000000 > Cloud_680000000.
- *The horizon bounds the index from below.* Cloud_0 = exp(Q_K) lies above the horizon (HyperfiniteLengthCategoriesPartII §5.14, Checks), so the last clause of (c) has no analogue at index 0: an internally finite type of internal cardinality ⌈Cloud_0⌉ is not testable.

Status: T1. Locator: OAI26lib, X/DAG/Writes.lean (iter_mod); X/DAG/Coins.lean (testable); X/Transport/Paths.lean (shelf, shelf_cmp, script_bound); X/Transport/Potential.lean (iter_props, rent_dust); X/Transport/Log.lean (logF_small, load_small); X/Transport/Descent.lean (budget); X/Transport/Cargo.lean (the size comparisons inside chart and carry); proved in the collection's Lean development.

### 1.2 Descent over moderate ranges

For a size n at G, ZSeg(0, n) is small at G and nonempty; sizes are closed under sums, under passing to n′ with 0 ≤ n′ ≤ n, and under raising the scale.

(a) Let G ≤ H, n ∈ ℕˢ G-moderate and f : ℕˢ → R_H legal with f(i + 1) ≲ f(i) for every i < n. Then f(n) ≲ f(0). The same holds for f : ℤˢ → R_H between 0 and a size n.

(b) For G-moderate n, [n + 1] is testable. For a nonempty testable I and a legal f : ℕˢ → I → R_H, some legal i : ℕˢ → I has f(t, j) ≤ f(t, i(t)) for every t ≤ n and every j.

(c) Let G ≤ H, I testable, n G-moderate and f : ℕˢ → I → R_H legal with f(0, j) ≲ 0 for every j. Suppose that for every t < n and every p ∈ R_H, if f(t, j) ≤ p for every j then f(t + 1, j) ≲ p for every j. Then f(t, j) ≲ 0 for every t ≤ n and every j.

(d) Let I be testable, f : ℕˢ → I → R_G legal, a, r ∈ R_G and n G-moderate, with f(0, j) ≤ a for every j; suppose that for every t < n and every p ∈ R_G, if f(t, j) ≤ p for every j then f(t + 1, j) ≤ p + r for every j. Then f(t, j) ≤ a + res_G(t)·r for every t ≤ n and every j.

*Proof route.* (a) Σ_(i∈[n]) (f(i + 1) − f(i)) = f(n) − f(0) over [n], which is small at G (HyperfiniteLengthCategoriesPartII §§4.12(a) and 4.13(e), at the scale H); every term has a G-tiny positive part, so the sum has one too (HyperfiniteLengthCategoriesPartII §4.13(b), at the ambient scale H with the smaller scale G). On ℤˢ, compose with the shift by 0. (b) [n + 1] is small at G, hence testable (HyperfiniteLengthCategoriesPartII §2.7(d)); a legal selection of maximisers on [n + 1] × I (HyperfiniteLengthCategoriesPartII §3.8(f)) composed with stamp_n. (c) With i from (b), p = f(t, i(t)) bounds f(t, ·), so the legal g(t) = f(t, i(t)) has g(t + 1) ≲ g(t) for t < n, and (a) gives g(t) ≲ g(0) ≲ 0. (d) (c) at the scale G, where ≲ is ≤, for f(t, j) − a − res_G(min(t, n))·r, using res_G(t + 1) = res_G(t) + 1.

*Needs:* 1.1 (for the second Check only); the sections of HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

**Checks.**

- *Legality is needed in (a).* Let G > ⊥, n = ⌈v(G)⌉ (infinite and G-moderate) and f(i) = 0 for standard i and 1 otherwise, in R_G. Every step is 0, since i and i + 1 are standard together, yet f(n) = 1 and f(0) = 0. The family is not legal: by overspill the standard naturals form no internal predicate (HyperfiniteLengthCategories §4.13).
- *Moderateness is needed in (a).* For G < H, n = ⌈v(H)⌉ and f(i) = res_H(min(i, n)/n), every step below n is res_H(1/n), whose value is G-tiny by 1.1(g); but f(n) − f(0) = 1. Here n is not G-moderate.
- *The rate in (d).* For f(t, j) = res_G(min(t, n))·r with r ≥ 0 and a = 0, the hypotheses hold with equality, and so does the conclusion: the factor res_G(t) cannot be replaced by a constant.

Status: T1. Locator: OAI26lib, X/DAG/Step.lean (FitsZ, zero, add, subsize, mono, seg, ne, descendNat, descendZ); X/DAG/Writes.lean (stamp, stamp_val); X/DAG/Time.lean (stamp_test, time_max, descend_max, propagate); proved in the collection's Lean development.

### Examples

The constant families satisfy every clause of 1.2 with equality; at the least scale ⊥, where G-tiny means infinitesimal, (a) says that a legal sequence whose increments are infinitesimal along a finite number of steps moves by an infinitesimal, which is classical, and the content of (a) is the case of an infinite but G-moderate number of steps.

### Dependencies

1.1 uses ExtractionOfGaussianFlags §2.5 (the constants ledgerD and iterCap and the facts (C2) and (C4) of its Conventions) and HyperfiniteLengthCategoriesPartII §§1.2, 2.7 and 5.14; 1.2 uses HyperfiniteLengthCategoriesPartII §§2.7, 3.8, 4.12 and 4.13 and HyperfiniteLengthCategoriesPartVI §4.12. The second Check of 1.2 alone uses 1.1(g). The first Check of 1.2 alone uses HyperfiniteLengthCategories §4.13.

## Layer 2: Tight sectors, lists and flag addition

A list of tight sectors indexed by ℤˢ reads an integral flag of O through pass. This layer makes tight sectors usable (tolls, joins over small types, legality of pass), moves an arrow onto a stack, defines lists and their bill, reads and encodes integral flags by lists, and adds flags by merging lists, with a bill that is subadditive up to tiny errors.

### 2.3 Tolls, tight sectors and joins

(a) *Tolls.* toll(x) = max(slack x, 0) is legal and ≥ 0, and toll(x ⊓ y) + toll(x ⊔ y) ≲ toll x + toll y for all sectors x, y. A sector x is tight if and only if south ≤ x ≤ north and toll x ≲ 0. South, north, and meets and joins of tight sectors are tight (ExtractionOfGaussianFlags §2.3(d)).

(b) *pass on tight sectors.* pass is monotone on tight sectors; every a ∈ Sub O is pass(x) for some tight x; pass(south) = ⊥ and pass(north) = ⊤. The map sending a tight sector x, with the proof that it is tight, to pass(x) is legal: i ↦ pass(x_i) is a plot for every plot x of tight sectors over a probe, and p ↦ pass(x(p)) is legal for every legal family x of tight sectors, whatever its index type (in (d), the internal predicates of a small type).

(c) *Joins of sectors.* In a length category at a scale K, put pair(l, r) = (l ⊓ r, r) for subobjects l, r, so that pair(x.lo, x.hi) = x. For I small at K and x : I → sectors, join(x) = pair(⋁_i x_i.lo, ⋁_i x_i.hi) satisfies x_i ≤ join(x) for every i, and, for legal x, join(x) ≤ w if and only if x_i ≤ w for every i.

(d) *Joins of tight sectors.* For a nonempty I small at G (hence at H) and a legal z : I → sectors with every z_i tight, join(z) is tight, and pass(join z) ≤ w whenever pass(z_i) ≤ w for every i.

*Proof route.* (a) Put n(a) = max(−slack a, 0), whose value is G-tiny by the first band axiom, so that slack = toll − n. By submodularity of slack, toll(x ⊓ y) + toll(x ⊔ y) = slack(x ⊓ y) + slack(x ⊔ y) + n(x ⊓ y) + n(x ⊔ y) ≤ toll x + toll y + n(x ⊓ y) + n(x ⊔ y). Tightness asks val slack x G-tiny, which is toll x ≲ 0 as n(x) is G-tiny. (b) For tight x ≤ y, pass x = pass(x ⊓ y) = pass x ⊓ pass y. Ontoness is the axiom of pass on a one-point index type. A tight lift x of ⊥ has south ≤ x, so pass(south) ≤ ⊥; likewise for north and ⊤. Legality: a plot x of tight sectors over a probe I is carried along an internal bijection of I with [|I|ₕ] (transfer of the bijection of a finite type with an initial segment, HyperfiniteLengthCategories §2.5; [|I|ₕ] is testable), where the legality axiom of pass applies, and back; a family over a probe is a plot if and only if it is legal (HyperfiniteLengthCategories §4.10(b)). (c) HyperfiniteLengthCategoriesPartIII §4.16(d): every x_i.lo lies below ⋁ lo and below x_i.hi ≤ ⋁ hi, and for legal families ⋁ U ≤ W exactly when every U_i ≤ W. (d) For internal predicates p on I put partials(p) = south ⊔ join(i ↦ z_i if i ∈ p, else ⊥); then partials(empty) = south, partials(full) = join z (south ≤ z_i and I is nonempty) and partials(p + i) = partials(p) ⊔ z_i. Since toll(y ⊔ z_i) ≤ toll(y ⊓ z_i) + toll(y ⊔ z_i) ≲ toll y + toll z_i ≲ toll y, telescoping over internal predicates (HyperfiniteLengthCategoriesPartII §4.13(c), at the scale H with the smaller scale G) gives toll(join z) ≲ toll(south) ≲ 0. Each partials(p) = south ⊔ join(i ↦ z_i or south) is tight, and D(a ⊔ b, w) = D(a, b ⊔ w) + D(b, w) = D(a, w) for b ≤ w (HyperfiniteLengthCategoriesPartIII §2.8(b), read for subobjects by HyperfiniteLengthCategoriesPartIII §3.14(b)); as pass commutes with ⊔ on tight sectors, D(pass partials(p + i), w) = D(pass partials(p), w) when pass z_i ≤ w. The map p ↦ D(pass partials(p), w) is legal by (b), so the exact form of HyperfiniteLengthCategoriesPartII §4.13(c) at the scale G gives D(pass(join z), w) ≤ D(pass(south), w) = D(⊥, w) = 0, and pass(join z) ≤ w (HyperfiniteLengthCategoriesPartIII §§2.7(a) and 3.9(c)).

*Needs:* the sections of ExtractionOfGaussianFlags, HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII that the Dependencies of this layer list for this section.

**Checks.**

- *The identity arrow.* For the identity arrow of ExtractionOfGaussianFlags §2.3 (Checks), slack(a) = dim a.hi − dim a.lo ≥ 0, so toll = slack, and the tight sectors are the (u, u); for a legal family of them over a small type, join(u_i, u_i) = (⋁ u_i, ⋁ u_i), which is tight, with pass equal to ⋁ u_i.
- *Nonemptiness in (d).* For empty I the join is pair(⊥, ⊥) = (⊥, ⊥), and (⊥, ⊥) lies above south only if south = (⊥, ⊥); so for every arrow with south ≠ (⊥, ⊥), the join of the empty family is not tight. The route adds south to every partial join for this reason.
- *pair normalises.* pair(⊤, ⊥) = (⊥, ⊥): a pair of subobjects that is not a sector is sent to a sector, which is why join is defined through pair; for legal x, ⋁ x_i.lo ≤ ⋁ x_i.hi already, and pair changes nothing.

Comparison: slack is submodular in the sense of GraphConnectivityAndFlows §4.1, and the closure of tight sectors under ⊓ and ⊔ is the statement there (`TauCeti.IsSubmodular.isSublattice_minimizers`) that the minimisers of a submodular function on a sublattice form a sublattice, read on [south, north] for the class of slack modulo the G-tiny elements of R_H, an ordered abelian group in which that class is ≥ 0 and vanishes at south. R_H and its G-tiny elements are carriers of HyperfiniteLengthCategoriesPartII, not of the pinned Tau Ceti, so the declaration is compared and not applied; tolls, pass and (b)–(d) are the collection's own.

Status: T1. Locator: OAI26lib, X/DAG/Tight.lean (toll, legal_toll, toll_nonneg, toll_comp, tight_iff, tight_south, tight_north, toll_tight, tight_inf, tight_sup, pass_mono, lift_one, pass_south, pass_north, send, legal_send, partials, legal_partials, tight_join, pass_join_le); X/DAG/Join.lean (pair, legal_pair, pair_eta, join, legal_join, le_join, join_le, join_le_iff); proved in the collection's Lean development.

### 2.4 Focus onto stacks

(a) If south ≤ a and b ≤ north, then val(D(b.lo, a.hi)/unit) is D-moderate.

(b) Let s be a sector of O, e : obj(s) → W an isomorphism onto an object W of C, and P a recipient on E with P(obj w, live_w) for every window w of v. Then there is a vertical arrow v′ from V to W at the control scale D with P(obj w, live_w) for every window w of v′.

(c) If O is equipped for a recipient P and W is a stack of O, there are an object V of E, depth complete at iterCap, and a vertical arrow from V to W at the control scale ledgerD with P(obj w, live_w) for every window w.

*Proof route.* (a) 0 ≤ D(b.lo, a.hi) ≤ D(north.lo, south.hi), the leakage increasing in its first and decreasing in its second argument (HyperfiniteLengthCategoriesPartIII §2.8(a)), and bound. (b) Take tight l and u′ with pass l = s.lo and pass u′ = s.hi (2.3(b)) and u = l ⊔ u′. The arrow v′ keeps the slack and the unit of v, at the same D ≤ G ≤ H, with south l, north u and pass′(x) = e(down_s(pass x)). For tight x with l ≤ x ≤ u, s.lo ≤ pass x ≤ s.hi, so up_s(down_s(pass x)) = pass x and dim pass′(y) − dim pass′(x) = dim pass y − dim pass x (HyperfiniteLengthCategoriesPartVI §4.14(a); e keeps dim, HyperfiniteLengthCategoriesPartIII §3.13(c)): width; bound by (a); down_s and e commute with ⊓ and ⊔ on [s.lo, s.hi]; ontoness: lift up_s(e⁻¹(y_i)) to tight x_i and take (x_i ⊓ u) ⊔ l. A window of v′ is a window of v with the same object and the same live cuts. (c) A stack is obj(s) ≅ W for an internal type I small at ledgerD and at G and a sector s of O^I (ExtractionOfGaussianFlags §2.4); equipment gives V, depth complete at iterCap, and an arrow at ledgerD onto O^I whose windows satisfy P (ExtractionOfGaussianFlags §2.5(b)); then (b).

*Needs:* §2.3; GlobalAndLocalRegisters §4.11; the sections of ExtractionOfGaussianFlags, HyperfiniteLengthCategoriesPartIII and HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

Status: T1. Locator: OAI26lib, X/DAG/Focus.lean (width_mod, focus, Equipped.focus); proved in the collection's Lean development.

### 2.5 Lists and their bill

A *list* is a map x : ℤˢ → sectors. It is *ready of size n* (n ∈ ℤˢ) if it is legal and antitone, x(i) = north for i ≤ 0 and x(i) = south for i > n; it is *clean* if every x(i) is tight. The list *nil* is north at i ≤ 0 and south at i > 0. For a size N at G, the *bill* of a list is bill(x, i) = Σ_(j∈ZSeg(0,N)) [toll x(j) if 0 < j ≤ i, else 0] ∈ R_H, a residue sum at the scale H over the G-small, hence H-small, type ZSeg(0, N).

(a) nil is ready of size 0 and clean. A list ready of size n is ready of every size m ≥ n, and has south ≤ x(i) ≤ north for every i.

(b) For legal x: bill(x, 0) = 0; bill(x, i) ≥ 0; bill(x, i) is monotone in i; and bill(x, i + 1) = bill(x, i) + toll x(i + 1) for 0 ≤ i < N.

(c) If x is ready of size n with n ≤ N and bill(x, n) ≲ 0, then x is clean. If x is legal and clean, then bill(x, i) ≲ 0 for every i.

*Proof route.* (a) x(max(n + 1, i)) ≤ x(i) ≤ x(min(0, i)). (b) The laws of residue sums, termwise (HyperfiniteLengthCategoriesPartII §4.12(b)). (c) For 0 < i ≤ n, toll x(i) = bill(x, i) − bill(x, i − 1) ≤ bill(x, n) by (b), and 2.3(a); outside (0, n] the list is north or south, which are tight. Conversely each term of the bill of a clean list has a G-tiny value, and a residue sum over the G-small ZSeg(0, N) of such terms has one too (HyperfiniteLengthCategoriesPartII §4.13(b)).

*Needs:* §§1.2 and 2.3; the sections of HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

**Checks.**

- *The bill of nil.* For 0 ≤ i, nil(j) = south for 0 < j ≤ i, so bill(nil, i) = res_H(min(i, N))·toll(south), whose value is G-tiny since N is G-moderate and toll(south) ≲ 0.
- *The size bound in (c) is needed.* For the identity arrow of ExtractionOfGaussianFlags §2.3 (Checks) with val dim V not G-tiny, the list x with x(i) = (⊤, ⊤) = north for i ≤ N, x(N + 1) = (⊥, ⊤) and x(i) = (⊥, ⊥) = south for i > N + 1 is ready of size N + 1, and bill(x, N + 1) = Σ_(0<j≤N) toll(north) = 0; but x(N + 1) has slack dim V and is not tight. The bill sees only the indices up to N.

Status: T1. Locator: OAI26lib, X/DAG/List.lean (Ready, clean, nil, legal_nil, ready_nil, clean_nil, Ready.mono, Ready.lower, Ready.upper, Ready.clean_of, clean.bill); X/DAG/Bill.lean (bill, legal_bill, bill_zero, bill_nonneg, bill_mono, bill_step); proved in the collection's Lean development.

### 2.6 Reading and encoding integral flags

Fix a size N at G. For n, i, j ∈ ℤˢ and a sector a, the *gate* gate(n, i, j, a) is north if i ≤ 0, (a ⊓ north) ⊔ south if 0 < i ≤ j ≤ n, and south otherwise; for z : ℤˢ → sectors the *form* is the list form(n, z)(i) = join_(j∈ZSeg(0,N)) gate(n, i, j, z_j). A list x *reads* a flag X of O at (n, a) (n, a ∈ ℤˢ) if x is ready of size n and clean, X is on [a, a + n] (HyperfiniteLengthCategoriesPartVI §4.12) and pass x(i) = X_(a+i) for every i.

(a) For n ≥ 0 and legal z, form(n, z) is ready of size n; form(n, x) = x for every list x ready of size n with 0 ≤ n ≤ N; and gates of tight sectors are tight.

(b) A list reads at most one flag at a given offset a, whatever the sizes: if x reads X at (m, a) and Y at (n, a), then X = Y. nil reads the zero flag 0 at (0, 0).

(c) If x is ready of size n and clean, n is a size and a is G-moderate, then i ↦ pass x(i − a) is a step family on [a, a + n], and x reads its flag, called decode(x, a), at (n, a); decode is legal in (x, a).

(d) For a size n, a legal z : ZSeg(0, n) → sectors with every z_j tight, and a flag X on [a, a + n] with pass z_j = X_(a+j) for every j, the list form(n, z), formed with N = n, reads X at (n, a).

(e) For a size n, a testable I and a legal family X : I → flags of O on [a, a + n], some legal family of lists x_u reads X_u at (n, a) for every u ∈ I.

*Proof route.* (a) Gates are antitone in i, north for i ≤ 0 and south for i > n. For a ready x and 0 < i ≤ n the gates are x(j) (i ≤ j ≤ n) or south, all below x(i), with x(i) at j = i; 2.3(c) and 2.3(a). (b) Integral flags with equal integer cuts are equal (HyperfiniteLengthCategoriesPartVI §4.12(a)); 0 has the cuts ⊤ at 0 and ⊥ at 1 (HyperfiniteLengthCategoriesPartVI §4.12(b)). (c) pass is monotone on tight sectors with pass(north) = ⊤ and pass(south) = ⊥ (2.3(b)), and a legal step family on [a, a + n] is the integer cut family of a flag on [a, a + n] (HyperfiniteLengthCategoriesPartVI §4.12(a)). (d) Clean by 2.3(d); for 0 < i ≤ n each gate passes to some X_(a+j) with j ≥ i or to ⊥, and j = i gives equality (2.3(d)). (e) Ontoness of pass on the testable I × ZSeg(0, n) for (u, j) ↦ (X_u)_(a+j) (ExtractionOfGaussianFlags §2.3(b)), then (d).

*Needs:* §§1.2, 2.3 and 2.5; the sections of ExtractionOfGaussianFlags and HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

**Checks.**

- *The offset of a reading.* nil reads 0 at (0, 0): pass nil(0) = ⊤ = 0_0 and pass nil(1) = ⊥ = 0_1. Under the shifted convention pass x(i) = X_(a+i−1), the cuts of nil at a = 0 would be X_(−1) = pass nil(0) = ⊤ and X_0 = pass nil(1) = ⊥, so nil would read const_(−1) instead.
- *A form computed.* For n = N = 1, form(1, z)(0) = north, form(1, z)(2) = south, and at i = 1 the gate at j = 0 is south (i ≤ j fails) while the gate at j = 1 is (z_1 ⊓ north) ⊔ south; so form(1, z)(1) = (z_1 ⊓ north) ⊔ south, the trimmed z_1, which is tight when z_1 is.

Status: T1. Locator: OAI26lib, X/DAG/Form.lean (gate, form, legal_gate, legal_form, ready_gate, le_form, ready_form, gate_of, Ready.form_eq, tight_gate); X/DAG/Decode.lean (Reads, Reads.unique, pass_steps, decode, legal_decode, reads, reads_nil); X/DAG/Encode.lean (form_reads, encode); proved in the collection's Lean development.

### 2.7 Weaves, merges and flag addition

Let m be a size at G, x a list ready of size m and y a list ready of size n. For 0 ≤ j ≤ m the *weave* is weave_j(k) = join_(i∈ZSeg(0,m)) x(min(i, j)) ⊓ y(k − min(i, j)), and the *merge* is merge(x, y) = weave_m.

(a) weave_j(k) ≤ w if and only if x(i) ⊓ y(k − i) ≤ w for 0 ≤ i ≤ j; y(k) ≤ weave_j(k) ≤ y(k − j); weave_j is ready of size j + n; weave_0 = y; and for j < m and c(k) = x(j + 1) ⊓ y(k − j − 1): weave_j(k) ⊔ c(k) = weave_(j+1)(k) and weave_j(k) ⊓ c(k) = c(k + 1).

(b) If x reads X at (m, a) and y reads Y at (n, b), then merge(x, y) reads X + Y at (m + n, a + b).

*Proof route.* (a) 2.3(c); the term i = 0 is y(k); every term is below y(k − j); south ≤ y(k) ≤ weave_j(k) ≤ y(k − j) = south for k > j + n. Step: the terms of weave_(j+1) are those of weave_j and c(k); weave_j(k) ⊓ c(k) ≤ x(j + 1) ⊓ y(k − j) = c(k + 1) ≤ (x(j) ⊓ y(k − j)) ⊓ c(k) ≤ weave_j(k) ⊓ c(k), using only that x and y are antitone. (b) Clean by 2.3(d); X + Y is on [a + b, a + b + m + n] (HyperfiniteLengthCategoriesPartVI §4.12(b)). Each term passes to X_(a+i) ⊓ Y_(b+k−i) ≤ (X + Y)_(a+b+k) (HyperfiniteLengthCategoriesPartIV §1.4(d)), then 2.3(d); conversely (X + Y)_(a+b+k) = ⋁_(i∈ZSeg(a,a+m)) X_i ⊓ Y_(a+b+k−i) (HyperfiniteLengthCategoriesPartVI §4.12(b)), each term being the pass of a term of merge(x, y)(k).

*Needs:* §§2.3, 2.5 and 2.6; the sections of HyperfiniteLengthCategoriesPartIV and HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

**Checks.**

- *1 + 1 = 2.* Let x be north at i ≤ 1 and south at i ≥ 2; it reads const_1 at (1, 0). Then merge(x, x)(k) = x(k) ⊔ x(k − 1) = x(k − 1), north at k ≤ 2 and south at k ≥ 3, which reads const_2 = const_1 + const_1 at (2, 0).
- *The empty weave.* For m = 0 the list x is nil and merge(nil, y) = weave_0 = y, matching 0 + Y = Y (HyperfiniteLengthCategoriesPartIV §3.11(a)).

Comparison: OAI26TSF Definition 13.6 "Comparator rule" (p. 351) executes flag addition as a gate whose slack is counted gate by gate. Here flag addition is a join of meets of tight sectors, which is clean by 2.3(d) whenever its inputs are; what 2.8 adds is the bound that keeps a merge of G-moderately many lists clean (3.10), since cleanliness says that a quantity is G-tiny, an external property that no internal induction carries.

Status: T1. Locator: OAI26lib, X/DAG/Merge.lean (weave, merge, legal_weave, legal_merge, weave_le, le_weave, weave_lower, weave_upper, ready_weave, ready_merge, weave_zero, weave_step); X/DAG/Decode.lean (Reads.merge); proved in the collection's Lean development.

### 2.8 The bill of a merge

For sizes m, n and N ≥ m + n at G, a list x ready of size m and a list y ready of size n:

bill(merge(x, y), m + n) ≲ bill(x, m) + bill(y, n).

*Proof route.* For 0 ≤ j < m let a = weave_j, b = weave_(j+1), c as in 2.7(a), k = j + 1 + n and F(t) = bill(b, t) − bill(a, t) + toll c(t + 1). Then F(t + 1) − F(t) = toll(a ⊔ c) + toll(a ⊓ c) − toll a − toll c at t + 1 (2.5(b) and 2.7(a)), which is ≲ 0 by 2.3(a), so 1.2(a) gives F(k) ≲ F(0) = toll x(j + 1), as y(−j) = north. With bill(a, k) = bill(a, j + n) + toll(south), toll(south) ≲ 0 and toll ≥ 0, this gives bill(b, j + 1 + n) ≲ bill(a, j + n) + toll x(j + 1). Then 1.2(a) for j ↦ bill(weave_j, j + n) − bill(x, j), with weave_0 = y.

*Needs:* §§1.2, 2.3, 2.5 and 2.7.

**Checks.**

- *The degenerate merge.* For m = 0, x = nil, merge(nil, y) = y and bill(nil, 0) = 0, so the bound reads bill(y, n) ≲ bill(y, n).

Comparison: 2.8 is, at integral step maps, the hyperfinite residue-valued analogue of the submodular case of the Lovász extension along chains of a lattice, the section that HyperfiniteLengthCategoriesPartIV adds at the end of MatroidOptimization Layer 4; by HyperfiniteLengthCategoriesPartVI §4.12(b) merge(x, y) is the X + Y of that section. That section has finite step sets and values in a linearly ordered field, while here the step sets are hyperfinite, the families legal and the sums residue sums, so it is compared and not applied.

Status: T1. Locator: OAI26lib, X/DAG/MergeBill.lean (bill_weave, bill_merge); proved in the collection's Lean development.

### Examples

The identity arrow of an object to itself at one scale (ExtractionOfGaussianFlags §2.3, Checks), where tight sectors are the diagonal pairs (u, u), lists of tight sectors are decreasing sequences of subobjects, reading an integral flag is listing its integer cuts, and the merge of two lists lists the cuts of the sum of their flags; the list reading const_1 merged with itself reading const_2.

### Dependencies

2.3 uses ExtractionOfGaussianFlags §2.3, HyperfiniteLengthCategories §§2.5 and 4.10, HyperfiniteLengthCategoriesPartII §4.13 and HyperfiniteLengthCategoriesPartIII §§2.7, 2.8, 3.9, 3.14 and 4.16; 2.4 uses 2.3, ExtractionOfGaussianFlags §§2.3, 2.4 and 2.5, GlobalAndLocalRegisters §4.11, HyperfiniteLengthCategoriesPartIII §§2.8 and 3.13 and HyperfiniteLengthCategoriesPartVI §4.14; 2.5 uses 1.2, 2.3, HyperfiniteLengthCategoriesPartII §§4.12 and 4.13 and HyperfiniteLengthCategoriesPartVI §4.12; 2.6 uses 1.2, 2.3, 2.5, ExtractionOfGaussianFlags §2.3 and HyperfiniteLengthCategoriesPartVI §4.12; 2.7 uses 2.3, 2.5, 2.6, HyperfiniteLengthCategoriesPartIV §1.4 and HyperfiniteLengthCategoriesPartVI §4.12; 2.8 uses 1.2, 2.3, 2.5 and 2.7. The second Check of 2.5 alone uses ExtractionOfGaussianFlags §2.3, for its identity arrow. The second Check of 2.7 alone uses HyperfiniteLengthCategoriesPartIV §3.11.

## Layer 3: Iteration and exact prefix sums

Depth completeness (GlobalAndLocalRegisters §4.11) solves layered recursions of lattice programs on subobjects. This layer lifts it to sectors (a sector is read from a table of two subobjects), then to lists of sectors, and uses it to accumulate merges: the running sums of a legal family of integral flags are computed exactly, along any vertical arrow whose source is depth complete.

### 3.9 Braided maps; execution of list programs

Let W be an object of a length category at a scale K, Bit = ★(Bool) with the elements off and on, and, for w : I × Bit → Sub W, gath(w)(i) = pair(w(i, off), w(i, on)). A map f : P → (I → sectors of W) → sectors of W is *braided* if (p, w) ↦ f(p, gath w).lo and (p, w) ↦ f(p, gath w).hi are programs indexed by P with tables over I × Bit (GlobalAndLocalRegisters §4.11).

(a) Reads x ↦ x(r(p)) along legal r, legal constants, reindexings along legal maps, ⊓ and ⊔, definitions by cases on legal decidable predicates, and joins over types small at K of braided maps are braided.

(b) If W is depth complete at d ∈ ℕˢ, I is testable, x : I → sectors of W is legal and ((t, i), x) ↦ f(t, i, x) is braided, then some legal y : ℕˢ → (I → sectors) has y(0) = x and y(t + 1)(i) = f(t, i, y(t)) for every t < d and every i.

(c) *List programs.* Let N be a size at G. For w : I × ZSeg(0, N) → sectors of V put fetch(n, w)(i) = form(n, w(i, ·)) (2.6); then (p, w) ↦ fetch(n(p), w)(r(p))(k(p)) is braided for legal n, r and k. Let V be depth complete at d, len ≤ d, I testable, n : ℕˢ → ZSeg(0, N) legal, x : I → lists legal with every x(i) ready of size n(0), and f : ℕˢ → I → (I → lists) → lists such that ((t, i, k), w) ↦ f(t, i, fetch(n(t), w))(k) is braided (k ∈ ZSeg(0, N), read in ℤˢ) and f(t, i, z) is ready of size n(t + 1) whenever t < len and every z(j) is ready of size n(t). Then some legal y : ℕˢ → I → lists has every y(t, i) ready of size n(t), y(0) = x and y(t + 1, i) = f(t, i, y(t)) for every t < len and every i.

*Proof route.* (a) A read has lo = w(r(p), off) ⊓ w(r(p), on) and hi = w(r(p), on), both programs; constants, ⊓, ⊔, reindexing and cases are the statement of GlobalAndLocalRegisters §4.11; a join has lo = ⋁ lo ⊓ ⋁ hi and hi = ⋁ hi. (b) Depth completeness on the testable I × Bit, from (i, b) ↦ x_i.lo or x_i.hi as b is off or on, with the program taking the lo or the hi part of f by cases on b; y is gath of the run, and pair(x.lo, x.hi) = x (2.3(c)). (c) form is a join of cases of north, south and (read ⊓ north) ⊔ south, so (a) applies; run (b) on I × ZSeg(0, N) with fetch, and read off the lists with 2.6(a): fetch(n(t), ·) is ready of size n(t), and it returns a list ready of size n(t) unchanged.

*Needs:* §§2.3, 2.5 and 2.6; GlobalAndLocalRegisters §4.11; the sections of HyperfiniteLengthCategoriesPartIII and HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

**Checks.**

- *Depth zero.* Every object is depth complete at d = 0 (GlobalAndLocalRegisters §4.11, Checks), and then (b) asks only y(0) = x.
- *The table of a sector.* The run of (b) starts from the table (i, off) ↦ x_i.lo, (i, on) ↦ x_i.hi, which gath returns to x; the table with ⊤ at off and ⊥ at on is sent to pair(⊤, ⊥) = (⊥, ⊥), so gath is onto the sectors but not injective, and the lo part of a braided map is computed from both entries of the table.

Comparison: OAI26TSF Definition 13.6 (p. 351) also executes unary relational images by positive primitive relations; depth completeness has reads, constants, meets, joins and joins over small types only, and the lists of this roadmap use nothing more.

Status: T1. Locator: OAI26lib, X/DAG/Braid.lean (Bit, off, on, gath, pick, legal_gath, legal_pick, Braid, read, const, reindex, inf, sup, ite, join, IDC.braid); X/DAG/Execute.lean (fetch, legal_fetch, fetch_braid, execute); proved in the collection's Lean development.

### 3.10 Accumulation

Let V be depth complete at d, I testable, len ≤ d G-moderate, N and m sizes at G, n : ℕˢ → ZSeg(0, N) legal with n(0) = 0 and n(t + 1) = m + n(t) for t < len, and x : ℕˢ → I → lists legal with every x(t, i) ready of size m and clean. Then some legal y : ℕˢ → I → lists has every y(t, i) ready of size n(t), clean for t ≤ len, y(0, i) = nil and y(t + 1, i) = merge(x(t, i), y(t, i)) for t < len.

*Proof route.* 3.9(c) from nil with f(t, i, z) = merge(x(t, i), z(i)), a join of constants ⊓ fetches, ready of size m + n(t) by 2.7(a). Clean: bill(y(a + 1, i), n(a + 1)) ≲ bill(x(a, i), m) + bill(y(a, i), n(a)) ≲ bill(y(a, i), n(a)) by 2.8 and 2.5(c); 1.2(a) up to t ≤ len gives bill(y(t, i), n(t)) ≲ bill(nil, 0) = 0, and 2.5(c) gives cleanliness. The induction runs over the residue sum of 1.2(a), not over the external predicate "clean".

*Needs:* §§1.2, 2.5, 2.7, 2.8 and 3.9; GlobalAndLocalRegisters §4.11; the sections of HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

**Checks.**

- *Lists of size zero.* For m = 0 every x(t, i) is nil, merge(nil, z) = z (2.7, Checks), and y(t, i) = nil for every t ≤ len.

Status: T1. Locator: OAI26lib, X/DAG/Prefix.lean (accum); proved in the collection's Lean development.

### 3.11 Exact prefix sums

(a) *Along any vertical arrow.* Let V be depth complete at d ∈ ℕˢ. For every testable I, every G-moderate l ∈ ℕˢ with l ≤ d, every G-moderate r ∈ ℤˢ with 0 ≤ r and every legal F : I → ℕˢ → flags of O on [−r, r], some legal X : I → ℕˢ → flags of O has every X(i, t) on [−lr, lr], X(i, 0) = 0 and X(i, t + 1) = X(i, t) + F(i, t) for every t < l. The control scale D plays no part.

(b) *Writes.* If O is equipped for a recipient P (ExtractionOfGaussianFlags §2.5(b)), then Writes(O) holds (ExtractionOfGaussianFlags §2.7(c)): for every stack W of O, every testable I, every l ∈ ℕˢ with l ≤ iterCap, every G-moderate r ∈ ℤˢ with 0 ≤ r and every legal F : I → ℕˢ → flags of W on [−r, r], some legal X has every X(i, t) on [−lr, lr], X(i, 0) = 0 and X(i, t + 1) = X(i, t) + F(i, t) for t < l.

*Proof route.* (a) Put a(t) = min(t, l)·r and n(t) = 2a(t). 2.6(e), for the size 2r, the offset −r and the index type I × [l + 1] (testable by 1.2(b)), gives lists z(i, s) reading F(i, s) at (2r, −r); put x(t, i) = z(i, stamp_l(t)). 3.10, with len = l, m = 2r and N = 2lr, gives y. Then X(i, t) = decode(y(min(t, l), i), −a(min(t, l))) (2.6(c)) is read by y(t, i) at (n(t), −a(t)) for t ≤ l, and is on [−lr, lr]; X(i, 0) = 0 by 2.6(b), as y(0, i) = nil; by 2.7(b), y(t + 1, i) reads F(i, t) + X(i, t) at (n(t + 1), −a(t + 1)), so X(i, t + 1) = F(i, t) + X(i, t) = X(i, t) + F(i, t) by 2.6(b) and HyperfiniteLengthCategoriesPartIV §3.11(a). (b) For a stack W, 2.4(c) gives an object depth complete at iterCap with a vertical arrow onto W at ledgerD; iterCap is G-moderate as ledgerD ≤ G (1.1(a)); then (a) with d = iterCap.

*Needs:* §§1.1, 1.2, 2.4, 2.6, 2.7 and 3.10; GlobalAndLocalRegisters §4.11; the sections of ExtractionOfGaussianFlags, HyperfiniteLengthCategoriesPartIV and HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

**Checks.**

- *The box is attained.* For F(i, t) = const_r, which is on [r, r] ⊆ [−r, r], X(i, t) = const_(tr) for t ≤ l; at t = l it is const_(lr), on [−lr, lr] and, when dim O > 0, within no [c, e] with e < lr.
- *Length zero.* For l = 0 the statement asks only X(i, 0) = 0.

Comparison: the collection's Lean proves (a) inside the proof of (b), after 2.4(c), and names no separate declaration; (a) places prefix sums in the generality in which 4.15(d) and 5.26(b) are stated, for any vertical arrow from a depth complete object.

Status: T1. Locator: OAI26lib, X/DAG/Writes.lean (Equipped.writes); proved in the collection's Lean development.

### Examples

For the identity arrow of an object O to itself at one scale with O depth complete at d (ExtractionOfGaussianFlags §2.3, Checks), lists are decreasing sequences of subobjects, a list program is a layered recursion of lattice programs on Sub O, and 3.11(a) computes the running sums of a legal family of integral flags of O by repeated merging; the constant family const_r gives the running sums const_(tr).

### Dependencies

3.9 uses 2.3, 2.5, 2.6, GlobalAndLocalRegisters §4.11, HyperfiniteLengthCategoriesPartIII §4.16 and HyperfiniteLengthCategoriesPartVI §4.12; 3.10 uses 1.2, 2.5, 2.7, 2.8, 3.9, GlobalAndLocalRegisters §4.11 and HyperfiniteLengthCategoriesPartVI §4.12; 3.11 uses 1.1, 1.2, 2.4, 2.6, 2.7, 3.10, ExtractionOfGaussianFlags §§2.4, 2.5 and 2.7, GlobalAndLocalRegisters §4.11, HyperfiniteLengthCategoriesPartIV §§1.4 and 3.11 and HyperfiniteLengthCategoriesPartVI §4.12.

## Layer 4: Midpoints to any precision

A merge of two lists reads the sum of their flags; reading every other index halves it, rounding down or up by one coin. This layer rounds midpoints with one fair coin per round, runs the rounded recursion for every coin sequence on a depth complete source, keeps the bills small on almost every coin sequence, chooses one coin sequence per time and vertex, and rescales to reach any precision: Gossip. A last section states the choice of seeds for any pseudometric space with midpoints.

### 4.12 Rounded midpoint merges

For a size m at G, lists x and y ready of size m and b ∈ {0, 1}, the *rounded merge* is roundMerge(x, y, b)(k) = merge(x, y)(2k − b).

(a) roundMerge(x, y, b) is ready of size m.

(b) With N = 2m: bill(roundMerge(x, y, b), m) + bill(roundMerge(x, y, 1 − b), m) ≲ bill(x, m) + bill(y, m).

(c) If x, y and roundMerge(x, y, b) read X, Y and Z at (m, a), then d(Z, mid(X, Y)) ≤ √(dim O).

*Proof route.* (a) 2k − b ≤ 0 if and only if k ≤ 0, and 2k − b > 2m if and only if k > m; 2.7(a). (b) {2j + 2 − b, 2j + 1 + b} = {2j + 1, 2j + 2}, so the steps of the two bills at j + 1 add up to the steps of bill(merge(x, y), ·) at 2j + 1 and 2j + 2 (2.5(b)); 1.2(a) and 2.8. (c) merge(x, y) reads X + Y at (2m, 2a) (2.7(b)); at integers t, Z_t = (X + Y)_(2t−b) = mid(X, Y)_(t−b/2), so Z is the floor of shift(mid(X, Y), b/2) (HyperfiniteLengthCategoriesPartIV §1.4(d); HyperfiniteLengthCategoriesPartVI §4.12(a) and (c)). On a frame with a code u of mid(X, Y) (HyperfiniteLengthCategoriesPartIV §§3.8(d) and 3.9), Z has the code ⌊u + b/2⌋, which differs from u by at most 1 as 0 ≤ b/2 ≤ 1/2, so d(Z, mid(X, Y))² ≤ dim O (HyperfiniteLengthCategoriesPartVI §4.12(d)).

*Needs:* §§1.2, 2.5, 2.6, 2.7 and 2.8; the sections of HyperfiniteLengthCategoriesPartIV and HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

**Checks.**

- *The coin rounds down or up.* Take m = 1, a = 0, x = nil (reading 0 = const_0 at (1, 0)) and y north at i ≤ 1 and south after (reading const_1). Then merge(x, y) = y reads const_1, and mid(const_0, const_1) = const_(1/2). roundMerge(x, y, 0)(k) = y(2k) is north exactly for k ≤ 0 and reads const_0; roundMerge(x, y, 1)(k) = y(2k − 1) is north exactly for k ≤ 1 and reads const_1. Both are at distance (1/2)·√(dim O) from const_(1/2) (HyperfiniteLengthCategoriesPartVI §4.12(d)), within the bound of (c).

Comparison: OAI26TSF §13.2.3, its paragraph "Controlling the errors in repeated midpoint averages" (p. 358), halves an expected slack over the coin; (b) is the exact form for bills.

Status: T1. Locator: OAI26lib, X/DAG/Split.lean (roundMerge, legal_roundMerge, ready_round, bill_round, near_round); proved in the collection's Lean development.

### 4.13 Coins and trails

For n ∈ ℕˢ, Coins(n) = ★(maps [n] → Bool); bit(s, t) = s(t) ∈ {0, 1} for t < n and 0 otherwise; flip_t toggles the coordinate t; keep_t sets every coordinate ≥ t to false.

(a) flip_t is an involution; bit(flip_t s, t) = 1 − bit(s, t) for t < n; keep_t ∘ flip_t = keep_t; bit(keep_(t+1) s, t) = bit(s, t); keep_t ∘ keep_(t+1) = keep_t; and Coins(n) is testable for n ≤ iterCap.

(b) For a size m, maps a, b : ℕˢ → I → I and x : I → lists with every x(i) ready of size m, a *trail* is a legal y : ℕˢ → I → Coins(n) → lists, every y(t, i, s) ready of size m, with y(0, i, s) = x(i), y(t, i, flip_t s) = y(t, i, s) for t ≤ n, and y(t + 1, i, s) = roundMerge(y(t, a(t, i), s), y(t, b(t, i), s), bit(s, t)) for t < n.

(c) If V is depth complete at iterCap, n ≤ iterCap, I is testable and a, b and x are legal, a trail exists.

*Proof route.* (a) Transfer of the finite statements (HyperfiniteLengthCategories §2.5); |Coins(n)|ₕ = 2^n ≤ exp(iterCap) = Cloud_680000000 (1.1(c)). (c) 3.9(c) on I × Coins(n) with the constant size m and f(t, (i, s), z) = roundMerge(z(a(t, i), keep_t s), z(b(t, i), keep_t s), bit(s, t)), ready by 4.12(a); y(t, i, s) = run(t)(i, keep_t s), and the laws of (a) give the flip invariance and the recursion.

*Needs:* §§1.1, 2.5, 3.9 and 4.12; GlobalAndLocalRegisters §4.11; the sections of HyperfiniteLengthCategories that the Dependencies of this layer list for this section.

**Checks.**

- *keep and flip at n = 2.* keep_1(1, 1) = (1, 0); flip_0(1, 0) = (0, 0) and keep_0(0, 0) = (0, 0) = keep_0(1, 0), as keep_0 ∘ flip_0 = keep_0 says.
- *No coin.* For n = 0, Coins(0) has the one element of the empty map, every bit is 0, and a trail constrains only y(0) = x: the constant family y(t) = x is a trail.

Comparison: OAI26TSF §13.2.3 (p. 356) also uses one common fair coin per round for all vertices.

Status: T1. Locator: OAI26lib, X/DAG/Coins.lean (Coins, testable, bit, flip, keep, choices, flip_bij, bit_flip, keep_flip, bit_keep, keep_keep); X/DAG/Run.lean (Trail, trail); proved in the collection's Lean development.

### 4.14 Typical seeds, safe trails and the ensemble

(a) *Typical seeds.* Let I and S be testable with S nonempty, G ≤ H, and f : I → S → R_H legal with f ≥ 0 and avg_s f(i, s) ≲ 0 for every i. Some legal predicate ok on I × S has f(i, s) ≲ 0 whenever ok(i, s), and avg_s [0 if ok(i, s), else 1] = 0 in R_G for every i.

(b) *Safe trails.* For a trail over a testable I from clean lists, with n G-moderate, Coins(n) testable and N = 2m: avg_s bill(y(t, i, s), m) ≲ 0 for every t ≤ n and every i, and some legal predicate ok on ℕˢ × I × Coins(n) has avg_s [0 if ok(t, i, s), else 1] = 0 for all t, i, and y(min(t, n), i, s) clean whenever ok(t, i, s).

(c) *The ensemble.* Let V be depth complete at iterCap, n ≤ iterCap G-moderate, Coins(n) testable, m a size, o G-moderate, I testable, a, b legal and X : I → flags of O legal with every X(i) on [o, o + m]. Some legal Y : ℕˢ → I → Coins(n) → flags of O on [o, o + m] has Y(0, i, s) = X(i) and avg_s d(Y(t + 1, i, s), mid(Y(t, a(t, i), s), Y(t, b(t, i), s))) ≤ √(dim O) for every t < n and every i.

*Proof route.* (a) Take an internal g with g =ₐ_(v(H)) val f (HyperfiniteLengthCategoriesPartII §3.8(f)), z = max(g, 0) and β(i) = ∫z(i, ·) d unif(S), the internal mean under the uniform probability of S (HyperfiniteLengthCategoriesPartII §4.10(b)), legal in i (HyperfiniteLengthCategoriesPartII §4.10(d)); β ≥ 0 and β(i) =ₐ_(v(H)) val avg_s f(i, s) (HyperfiniteLengthCategoriesPartII §§4.11(d) and 4.12(d)), so β(i) is G-tiny; c(i) = √(β(i) + ε_G) (HyperfiniteLengthCategoriesPartII §3.8(a)) is positive and G-tiny with β ≤ c²; ok(i, s) holds when z(i, s) ≤ c(i). The pointwise inequality c·[z > c] ≤ z, with the monotonicity and homogeneity of the internal mean (HyperfiniteLengthCategoriesPartII §4.10(d)), bounds the internal mean π(i) of [z(i, ·) > c(i)] by c·π ≤ β ≤ c², so π ≤ c is G-tiny, and the average, whose value is π up to a G-tiny error (HyperfiniteLengthCategoriesPartII §4.11(d)), is 0; on ok, f ≲ z ≤ c ≲ 0. (b) 1.2(c) for f(t, i) = avg_s bill(y(t, i, s), m): clean at t = 0 (2.5(c)); 4.12(b) with the flip law gives bill(y(t + 1, i, s), m) + bill(y(t + 1, i, flip_t s), m) ≲ bill(y(t, a(t, i), s), m) + bill(y(t, b(t, i), s), m); average (the maximum over s of the left side minus the right side is attained, HyperfiniteLengthCategoriesPartII §3.8(e), and is ≲ 0, so averaging keeps ≲) and reindex by the bijection flip_t (HyperfiniteLengthCategoriesPartII §4.12(d)). Then (a) on [n + 1] × I with stamp_n, and 2.5(c). (c) Encode X (2.6(e)); take a trail (4.13(c)) and ok from (b); put z(t, i, s) = y(min(t, n), i, s) if ok(t, i, s), else x(i), and Y = decode(z, o) (2.6(c)), with Y(0) = X by 2.6(b). With r(s) = [not ok(t, a(t, i), s)] + [not ok(t, b(t, i), s)] + [not ok(t + 1, i, s)], avg r = 0; where r < 1, 4.12(c) applies; with M the maximal distance over s (HyperfiniteLengthCategoriesPartII §3.8(e)), avg d ≤ √(dim O) + max(M − √(dim O), 0)·avg r.

*Needs:* §§1.2, 2.5, 2.6, 4.12 and 4.13; GlobalAndLocalRegisters §4.11; the sections of HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

**Checks.**

- *Nonnegativity in (a).* For S = [2] and f(i, 0) = 1, f(i, 1) = −1, avg_s f(i, s) = 0. On the small type [2] an average of [not ok] equal to 0 forces ok everywhere, and f(i, 0) = 1 is not ≲ 0: without f ≥ 0 the conclusion fails.
- *A deterministic family.* If f(i, s) does not depend on s, avg_s f(i, s) = f(i, s) ≲ 0 and ok can be taken true everywhere.

Comparison: OAI26TSF §13.2.3, "Controlling the errors in repeated midpoint averages" (p. 358), replaces an entry of large slack by the zero-score flag; the collection's Lean replaces it by the initial list.

Status: T1. Locator: OAI26lib, X/DAG/Trim.lean (typical); X/DAG/Safe.lean (trail_bill, safe); X/DAG/Mean.lean (ae, ensemble); proved in the collection's Lean development.

### 4.15 Consensus and Gossip

(a) For flags X, Y, A, B of one object: d(mid(X, Y), mid(A, B)) ≤ (d(X, A) + d(Y, B))/2, and d(X, Y) ≤ d(X, A) + d(A, B) + d(Y, B).

(b) *Consensus.* Let n be G-moderate, 0 ≤ r ∈ R_G, I and S testable with S nonempty, a, b : ℕˢ → I → I, and Y : ℕˢ → I → S → flags legal with Y(0, i, s) = X(i) and avg_s d(Y(t + 1, i, s), mid(Y(t, a(t, i), s), Y(t, b(t, i), s))) ≤ r for every t < n and every i. Some legal σ : ℕˢ → I → S makes Z(t, i) = Y(t, i, σ(t, i)) satisfy d(Z(t + 1, i), mid(Z(t, a(t, i)), Z(t, b(t, i)))) ≤ (1 + 4·res_G(n))·r for every t < n and every i.

(c) *Gossip.* Gossip(O) holds if for every n ∈ ℕˢ with n ≤ iterCap, every testable I, all legal a, b : ℕˢ → I → I, every legal X : I → flags of O within [0, 1] and every ε > 0 in R_G, some legal Y : ℕˢ → I → flags of O within [0, 1] has Y(0) = X and d(Y(t + 1, i), mid(Y(t, a(t, i)), Y(t, b(t, i)))) ≤ ε for every t < n and every i.

(d) If ledgerD ≤ G and V is depth complete at iterCap, then Gossip(O) holds. If O is equipped for a recipient P, then Gossip(W) holds for every stack W of O.

*Proof route.* (a) d(X + Y, A + B) ≤ d(X, A) + d(Y, B) and d(scale(X, 1/2), scale(A, 1/2)) = d(X, A)/2 (HyperfiniteLengthCategoriesPartVI §4.13(a)); the triangle inequality. (b) Let g(t, i, s) = avg_u d(Y(t, i, s), Y(t, i, u)). By (a) through the midpoints of the parents at s and at u, avg_s g(t + 1, i, s) ≤ 2r + (avg_s g(t, a(t, i), s) + avg_s g(t, b(t, i), s))/2, so avg_s g(t, i, s) ≤ 2·res_G(t)·r for t ≤ n (1.2(d)). Let σ(t, i) minimise g(t, i, ·) (HyperfiniteLengthCategoriesPartII §3.8(f) over [n + 1] × I, with stamp_n); averaging (a) through the flags at s gives the bound 2·res_G(n)·r + r + 2·res_G(n)·r. (d) n is G-moderate (1.1(a)). Put s = √(dim O), r = (1 + 4·res_G(n))·s and m = ⌈val(1 + (r + s)/ε)⌉, a size with m ≥ 1 and res_G(1/m)·(r + s) ≤ ε. W(i) = scale(X(i), m) is within [0, m], and its floor is on [0, m] (HyperfiniteLengthCategoriesPartVI §4.12(c)); 4.14(c) with o = 0, applied to the floors, and (b) with s in place of r give Z; U(0, i) = W(i) and U(t, i) = Z(t, i) for t > 0 have d(Z, U) ≤ s (HyperfiniteLengthCategoriesPartVI §4.12(d)); scale(U, 1/m) is within [0, 1], equals X at t = 0, and its steps are at most res_G(1/m)·(r + (s + s)/2) ≤ ε, scale commuting with mid. Stacks: 2.4(c), with ledgerD ≤ G from equipment.

*Needs:* §§1.1, 1.2, 2.4, 4.13 and 4.14; GlobalAndLocalRegisters §4.11; the sections of ExtractionOfGaussianFlags, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIV and HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

**Checks.**

- *(a) is sharp.* For X = A = B = const_0 and Y = const_2: mid(X, Y) = const_1 and mid(A, B) = const_0, at distance √(dim O), and (d(X, A) + d(Y, B))/2 = (0 + 2·√(dim O))/2 = √(dim O).
- *One seed.* If S has one element, σ is constant, Z = Y, and (b) holds with the factor 1 in place of 1 + 4·res_G(n).
- *n = 0 in Gossip.* For n = 0 the constant family Y(t) = X satisfies (c), whatever ε.

Comparison: OAI26TSF §13.2.3 (p. 356) keeps the random array and its expectations along one history; the collection's Lean fixes one seed per time and vertex and rescales to any precision. The first inequality of (a) is Busemann convexity at midpoints (CATZeroSpaces §2.1, `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace` at t = 1/2), which HyperfiniteLengthCategoriesPartVI §2.6(d) states for segments of points of an arena; it is derived here for flags from HyperfiniteLengthCategoriesPartVI §4.13(a). (b) and (d) use only (a) and the triangle inequality: neither the CN inequality nor the quadrilateral inequality (HyperfiniteLengthCategoriesPartVI §4.13(b)–(c)) nor an inequality of Jensen type enters. SamplingFromExpandingNets §2.14(a) runs exact midpoint recursions of length at most t at a fast clock with dim V moderate, where (d) runs approximate ones of length at most iterCap from depth completeness; SamplingFromExpandingNets §2.15(d) and MetricPoincareInequalities §2.7(d) bound the cost of consensus along a lazy walk, where (b) chooses one seed per time and vertex. 4.27 is the form of (b) for finite averages in any pseudometric space with midpoints.

Status: T1. Locator: OAI26lib, X/DAG/Consensus.lean (mid_dist, d_via, consensus); X/DAG/Gossip.lean (Gossip, mesh, scale_mid, Vertical.gossip, Equipped.gossip); proved in the collection's Lean development.

### 4.27 Consensus in a pseudometric space with midpoints

Let K be a linearly ordered field and M a type. A *midpoint pseudometric* on M with values in K, `MidpointPseudometric`, is a pseudometric d on M with values in K, in the sense of Mathlib's bundled `PseudoMetric M K` (a function d : M × M → K with d(x, x) = 0, d(x, y) = d(y, x) and d(x, z) ≤ d(x, y) + d(y, z)), together with a map μ : M × M → M, the midpoint map, such that d(μ(x, y), μ(a, b)) ≤ (d(x, a) + d(y, b))/2 for all x, y, a, b.

*Consensus* (`MidpointPseudometric.exists_seeds_consensus`). Let (d, μ) be a midpoint pseudometric on M with values in K, S a finite nonempty type, with avg the uniform average over S, I any type, n ∈ ℕ, r ∈ K, a, b : ℕ → I → I and x₀ : I → M. Let Y : ℕ → I → S → M satisfy Y(0, i, s) = x₀(i) and avg_s d(Y(t + 1, i, s), μ(Y(t, a(t, i), s), Y(t, b(t, i), s))) ≤ r for every t < n and every i. Then some σ : ℕ → I → S makes Z(t, i) = Y(t, i, σ(t, i)) satisfy d(Z(t + 1, i), μ(Z(t, a(t, i)), Z(t, b(t, i)))) ≤ (1 + 4n)·r for every t < n and every i.

*Proof route.* d ≥ 0 (Mathlib `PseudoMetric.nonneg`). No sign condition on r is assumed: the hypothesis at any t < n and any i makes r an upper bound of an average of nonnegative terms, so r ≥ 0 whenever the conclusion asks anything, and for n = 0 or I empty it asks nothing. Z(0, i) = x₀(i) holds for every σ, by the hypothesis on Y(0). Put g(t, i, s) = avg_u d(Y(t, i, s), Y(t, i, u)). By the midpoint inequality and the triangle inequality through μ(Y(t, a(t, i), s), Y(t, b(t, i), s)) and the same at u, avg_s g(t + 1, i, s) ≤ 2r + (avg_s g(t, a(t, i), s) + avg_s g(t, b(t, i), s))/2, the double averages being exchanged (Mathlib `Finset.sum_comm`); so avg_s g(t, i, s) ≤ 2t·r for t ≤ n by induction on t, for all i at once, as g(0, i, s) = 0; I need not be finite. Choose σ(t, i) minimising g(t, i, ·) (Mathlib `Finite.exists_min`), so g(t, i, σ(t, i)) ≤ 2t·r. Averaging over s the triangle inequality from Z(t + 1, i) through Y(t + 1, i, s) and μ(Y(t, a(t, i), s), Y(t, b(t, i), s)) to μ(Z(t, a(t, i)), Z(t, b(t, i))), with the midpoint inequality for the last step, bounds the error at (t, i) by g(t + 1, i, σ(t + 1, i)) + r + (g(t, a(t, i), σ(t, a(t, i))) + g(t, b(t, i), σ(t, b(t, i))))/2 ≤ 2(t + 1)·r + r + 2t·r = (4t + 3)·r, which is at most (1 + 4n)·r for t < n.

*Needs:* Mathlib `PseudoMetric`, `PseudoMetric.nonneg`, `Finite.exists_min` and `Finset.sum_comm`.

**Checks.**

- *Normed spaces and CAT(0) spaces.* A normed space over ℝ with μ(x, y) = (x + y)/2 is an instance: the midpoint inequality is Mathlib `dist_midpoint_midpoint_le`, which holds in every seminormed space over ℝ. So is a CAT(0) space with μ(x, y) the point at time 1/2 of a geodesic segment from x to y: the midpoint inequality is `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace` at t = 1/2.
- *A common seed is no substitute.* In ℝ with μ(x, y) = (x + y)/2, take S = I = {1, …, 10}, n = 1, a = b = id, x₀ = 0, and Y(1, i, s) = 10 for s = i and 0 otherwise. The hypothesis holds with r = 1, each average being 10/10. One seed s₀ for every time and vertex has error 10 > 5 = (1 + 4n)·r at the vertex i = s₀. The route's choice avoids it: g(1, i, i) = 9 and g(1, i, s) = 1 for s ≠ i, so σ(1, i) ≠ i, with error 0 at every vertex.
- *One seed.* For S a point, σ is constant and the bound holds with the factor 1.
- *The factor 1/2 of the midpoint inequality.* On ℝ the sum μ(x, y) = x + y satisfies |μ(x, y) − μ(a, b)| ≤ |x − a| + |y − b| but not the midpoint inequality: at x = 1 and y = a = b = 0 the left side is 1 and (d(x, a) + d(y, b))/2 = 1/2. With the factor 1 in place of 1/2, the induction of the route gives, for a = b = id, only avg_s g(t, i, s) ≤ (2^(t+1) − 2)·r, against 2t·r.
- *μ need not be a metric midpoint.* A constant map μ ≡ c satisfies the midpoint inequality, its left side being d(c, c) = 0, although d(x, c) ≠ d(x, y)/2 in general. The structure admits it on purpose: the route uses the midpoint inequality alone, so the theorem holds for it as well, and in the applications μ is a metric midpoint (normed spaces, CAT(0) spaces).

Comparison: 4.15(b) is the residue form of this statement, over testable seed types and legal families of flags, with a legal σ; it is not an instance, since its averages are residue averages over types that need not be finite in the ordinary sense, and it keeps its own route, which is this one. MetricPoincareInequalities §2.4 has CN spaces, real-valued pseudometric spaces with a midpoint map m satisfying the CN inequality, along which it runs midpoint rounds. Every CN space is a midpoint pseudometric with values in ℝ: the CN inequality at the point m(x, y) for the pair (x, b), with its right side bounded by the CN inequality at x for the pair (x, y) and at b for the pair (x, y), gives d(m(x, y), m(x, b)) ≤ d(y, b)/2; the same with the two arguments exchanged gives d(m(x, b), m(a, b)) ≤ d(x, a)/2; and the triangle inequality through m(x, b) adds them. The converse fails: ℝ² with the ℓ¹ norm and μ(x, y) = (x + y)/2 is a midpoint pseudometric, but at a = (1, 0), b = (0, 1) and the point 0 the CN inequality for μ would read 1 ≤ 0. So a midpoint pseudometric is the weaker notion, asking only the midpoint inequality of Busemann convexity, with values in any linearly ordered field; a CAT(0) space is an instance of both (MetricPoincareInequalities §2.4(a) and the first Check above).

Status: T1, written here; not a statement of the collection's Lean development. Route: that of OAI26lib, X/DAG/Consensus.lean (consensus), the collection's proof of the residue form 4.15(b).

### Examples

Flags of an object whose only subobjects are ⊥ and ⊤ (as a line is among the vector spaces of HyperfiniteLengthCategoriesPartIII §2.22(c)), where a flag on [0, m] is determined by one integer cut position: the rounded merge of the lists of const_0 and const_1 reads const_0 or const_1 as the coin is 0 or 1, and a trail is a random rounding of iterated midpoints of integers; on the real line, 4.27 picks seeds that turn an averaged midpoint recursion into one with pointwise errors.

### Dependencies

4.12 uses 1.2, 2.5, 2.6, 2.7, 2.8, HyperfiniteLengthCategoriesPartIV §§1.4, 3.8 and 3.9 and HyperfiniteLengthCategoriesPartVI §§4.12 and 4.13; 4.13 uses 1.1, 2.5, 3.9, 4.12, GlobalAndLocalRegisters §4.11 and HyperfiniteLengthCategories §2.5; 4.14 uses 1.2, 2.5, 2.6, 4.12, 4.13, GlobalAndLocalRegisters §4.11, HyperfiniteLengthCategoriesPartII §§3.8, 4.10, 4.11 and 4.12 and HyperfiniteLengthCategoriesPartVI §§4.12 and 4.13; 4.15 uses 1.1, 1.2, 2.4, 4.13, 4.14, ExtractionOfGaussianFlags §§2.4 and 2.5, GlobalAndLocalRegisters §4.11, HyperfiniteLengthCategoriesPartII §3.8, HyperfiniteLengthCategoriesPartIV §1.4 and HyperfiniteLengthCategoriesPartVI §§4.12 and 4.13; 4.27 uses only Mathlib.

## Layer 5: The vertical channel

A legal family of integral flags of O is read by lists of tight sectors (Layer 2). To carry it to an object of the actual side with lengths controlled by a factor Q_0 and with the lattice relations of its cuts kept up to tiny errors, the channel chooses two tight sectors l and h whose window (l, h ⊔ l) reads every cut faithfully. They are found as a plateau: an approximate minimum of a logarithmic cost over a forest of shallow lattice moves, protected by a guard that keeps every visited sector tight. The plateau's energy is submodular on near pairs, a three-cell protocol bounds the loss of the window on the cut relations, and the window's image of a sector carries both the lengths and the relations. Throughout, D = ledgerD from 5.18(c) on, and the charge of a guard or a plateau is written κ.

### 5.16 Mass and flow

The *arrow mass* of a sector is mass(h) = dim pass(h)/dim O ∈ R_G; the *raw flow* is raw(h, l) = D(h.lo, l.hi)/unit ∈ R_H; the *flow* is flow(h, l) = res_G(val raw(h, l))/dim O ∈ R_G; and h is *bounded* if south ≤ h ≤ north.

(a) 0 ≤ mass(h) ≤ 1; mass(south) = 0, and mass(north) = 1 if dim O > 0. On tight sectors mass is monotone and mass(h ⊓ l) + mass(h ⊔ l) = mass h + mass l.

(b) raw ≥ 0; raw(h, l) = D((h ⊔ l).lo, l.hi)/unit; val raw(h, l) is G-moderate for bounded h, l; and raw(h ⊓ h′, l ⊓ l′) + raw(h ⊔ h′, l ⊔ l′) ≤ raw(h, l) + raw(h′, l′).

(c) flow ≥ 0 on bounded sectors; flow(h, h) = 0; flow is submodular in the sense of (b) on tight sectors; mass h − mass l ≤ flow(h, l) for tight h, l; (i, j) ↦ flow(x_i, y_j) is legal for legal families of bounded sectors over testable types; and if val dim O is not D-tiny, then dim O > 0 and val flow(north, south) is D-moderate.

*Proof route.* (a) pass commutes with ⊓ and ⊔ on tight sectors, and dim is modular (HyperfiniteLengthCategoriesPartIII §§2.7(d) and 3.9(c)). (b) D(a, b) = dim(a ⊔ b) − dim b; D(h.lo ⊔ l.lo, l.hi) = D(h.lo, l.lo ⊔ l.hi) + D(l.lo, l.hi) = D(h.lo, l.hi) (HyperfiniteLengthCategoriesPartIII §2.8(b)); moderate by 2.4(a); with A = h.lo ⊔ l.hi, B = h′.lo ⊔ l′.hi and (h.lo ⊓ h′.lo) ⊔ (l.hi ⊓ l′.hi) ≤ A ⊓ B, unit times the left side is at most dim(A ⊓ B) + dim(A ⊔ B) − dim(l.hi ⊓ l′.hi) − dim(l.hi ⊔ l′.hi), and unit times the right side equals this by the modular law twice. (c) res_G is monotone and additive on G-moderate values (HyperfiniteLengthCategoriesPartII §2.6(b)); width for the tight pair l ≤ h ⊔ l gives dim pass(h ⊔ l) − dim pass l ≤ res_G(val raw(h, l)), and mass h ≤ mass(h ⊔ l); legality from the lift of a legal family with moderate values (HyperfiniteLengthCategoriesPartII §2.7(b)); the last clause from bound, with 1/dim O D-moderate.

*Needs:* §§2.3 and 2.4; the sections of ExtractionOfGaussianFlags, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII that the Dependencies of this layer list for this section.

**Checks.**

- *The flow bound on the identity arrow.* For the identity arrow of ExtractionOfGaussianFlags §2.3 (Checks), with unit 1, h = (u, u) and l = (w, w): raw(h, l) = D(u, w) = dim u − dim(u ⊓ w), so flow(h, l) = D(u, w)/dim O, and mass h − mass l = (dim u − dim w)/dim O ≤ flow(h, l), with equality exactly when w ≤ u.
- *The direction of raw.* With the arguments exchanged, D(l.hi, h.lo)/unit, the same arrow would give D(w, u) = 0 for w < u while mass h − mass l = (dim u − dim w)/dim O > 0: the flow bound of (c) needs the leakage of h.lo into l.hi.
- *The convention x/0 = 0.* For dim O = 0 every mass is 0, so mass(north) = 1 needs dim O > 0.

Comparison: OAI26TSF §13.2.8 "Passing from flux to actual length" (p. 375) calls the coarse length of the selected sector the ambient flux, writes µ for coarse length divided by it and R for the actual length of the image at a state; the arrow mass and the raw flow are their forms here.

Status: T1. Locator: OAI26lib, X/Transport/Through.lean (mass, mass_nn, mass_le, mass_south, mass_north, mass_mono, mass_balance, raw, raw_eq, raw_nn, raw_mod, raw_submod, flow, flow_nn, flow_self, flow_submod, flow_ge, flow_leg, flow_bound, dim_pos); proved in the collection's Lean development.

### 5.17 Shallow moves and the forest

For a predicate T on sectors (the *tokens*), the *moves of depth 0* from a sector x are x and the tokens; meets and joins of two moves of depth d are moves of depth d + 1; and a move of depth d is a move of every larger depth (d standard). For an internal type K with a letter k₀, Script(K, n) = ★(maps [n] → K); keep(t, w) replaces the letters of w at positions ≥ t by k₀, and read(t, w) is the letter at t (k₀ if t ≥ n). trim(x) = (x ⊓ north) ⊔ south.

(a) For a scale q, a q-small nonempty J, a legal tile : J → sectors and a standard d, there are a q-small nonempty K and f : K → (sectors → sectors) such that every move of depth d from x with the tiles as tokens is f(k)(x) for some k, and (p, w) ↦ f(r(p))(g(p, w)) is braided (3.9) for legal r and braided g.

(b) For t < n, j ∈ K and w, some u has keep(t, keep(t + 1, u)) = keep(t, w) and read(t, keep(t + 1, u)) = j; and Script(K, iterCap) is testable for K small at shelf.

(c) A *forest* for tile, a family of bounded sectors, is a testable type of *nodes* with a legal time ≤ iterCap and legal bounded values y, such that every tile is the value of a node of time 0 and, for every node i with time(i) < iterCap and every move a of depth 5 from y(i) with the tiles as tokens, some node has time time(i) + 1 and value a.

(d) If V is depth complete at iterCap, J is small at shelf and nonempty, and tile is legal with bounded values, a forest exists.

*Proof route.* (a) Induction on d: K₀ = Bit × J with f(off, j)(x) = x and f(on, j)(x) = tile(j); K_(d+1) = Bit × K_d × K_d with f(off, k, k′)(x) = f(k)(x) ⊓ f(k′)(x) and ⊔ at on; 3.9(a) and HyperfiniteLengthCategoriesPartII §4.12(a). (b) Transfer (HyperfiniteLengthCategories §2.5); |Script(K, iterCap)|ₕ = |K|ₕ^iterCap ≤ exp(iterCap·Slack_680000000) ≤ Cloud_600000000 (1.1(c)). (d) (a) with q = shelf and d = 5; W = J × Script(K, iterCap); 3.9(b) from (j, w) ↦ tile(j) with the step (t, (j, w), p) ↦ f(read(t, w))(trim(p(j, keep(t, w)))) gives z; nodes [iterCap + 1] × W (1.1(b)), time the first coordinate, y(t, (j, w)) = trim(z(t, (j, keep(t, w)))); roots at t = 0; for a = f(c)(y(t, (j, w))), (b) gives u with y(t + 1, (j, u)) = trim(a) = a, moves of bounded sectors with bounded tokens being bounded.

*Needs:* §§1.1, 3.9 and 5.16; GlobalAndLocalRegisters §4.11; the sections of HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII that the Dependencies of this layer list for this section.

**Checks.**

- *Counting codes.* |K_0| = 2|J| and |K_(d+1)| = 2|K_d|², so |K_d| = 2^(2^(d+1) − 1)·|J|^(2^d): for |J| = 1, |K_1| = 8 codes (x, the tile, and the meets and joins of two of them, with repetitions), and |K_5| = 2^63·|J|^32, a standard power of |J|, which is why K stays small at shelf.
- *One token.* With one token t, the moves of depth 1 from x are x, t, x ⊓ t and x ⊔ t (with t ⊓ t = t and x ⊔ x = x).

Comparison: OAI26TSF §13.2.8, its paragraph "Varying the two endpoints of the interval" (pp. 375–376), grows a tree of depth T₁₂ whose children add a diagram cut to the lower endpoint or split along sign changes; here the children are all meets and joins of depth at most 5 with the tokens, iterated iterCap times.

Status: T1. Locator: OAI26lib, X/Transport/Spell.lean (Move, Move.mono, move_codes); X/Transport/Paths.lean (shelf, Script, constant, keep, read, extend, script_bound, fit); X/Transport/Forest.lean (Bound, bound_tight, Move.bound, trim, legal_trim, bound_trim, trim_of, Forest, forest); proved in the collection's Lean development.

### 5.18 The guard

Let f be a forest for tile.

(a) A *guard* is a map κ from sectors to R_G, legal on node values (i ↦ κ(y(i)) legal), with 0 ≤ κ ≤ 1 on node values, κ = 0 on tiles, every node value with κ < 1 tight, and κ(x ⊓ y) + κ(x ⊔ y) ≤ κ(x) + κ(y) whenever x, y, x ⊓ y and x ⊔ y are node values with κ(x) < 1 and κ(y) < 1.

(b) If J is testable and nonempty, G < H, and the tiles are legal and tight, a guard exists.

(c) Let D = ledgerD. Call a sector *warm* if it is a node value with κ ≤ 1/4. If time(i) < iterCap and κ(y(i)) ≤ 1/1000, every move of depth 5 from y(i) is warm. Warm sectors are tight, κ is submodular on quadruples of warm sectors, and some legal μ on the nodes has 0 ≤ μ ≤ 1 and μ(i) = mass y(i) whenever κ(y(i)) ≤ 1/4.

*Proof route.* (b) Let i₀ and j₀ minimise and maximise slack over the nodes and the tiles (HyperfiniteLengthCategoriesPartII §3.8(e)). u = max(res_H(1/v(H)), slack tile(j₀), −slack y(i₀)) > 0 has a G-tiny value (1.1(g)), and so has η = √u > 0; slack ≤ η² on the tiles and ≥ −η² on the nodes. Put cut(x) = min(slack(x)/η, 1) ∈ [−η, 1] and κ(x) = res_G(val cut(x)) ∈ [0, 1]. On tiles cut ≤ η, so κ = 0; κ(x) < 1 gives slack x = η·cut(x), whose value is G-tiny, and node values are bounded, so x is tight; when κ(x), κ(y) < 1, cut(x ⊓ y) + cut(x ⊔ y) ≤ (slack(x ⊓ y) + slack(x ⊔ y))/η ≤ cut(x) + cut(y), and res_G is monotone and additive (HyperfiniteLengthCategoriesPartII §2.6(b)). (c) By induction on d ≤ 5, a move of depth d from y(i) is a node value with κ ≤ 2^d/1000 (submodularity, κ ≥ 0, 2^4/1000 < 1), and 2^5/1000 ≤ 1/4. μ(i) = mass x(i) with x(i) = y(i) if κ′(i) < 1/2 and south otherwise, κ′ an internal approximation of i ↦ κ(y(i)) (HyperfiniteLengthCategoriesPartII §2.7(b); 2.3(b)).

*Needs:* §§1.1, 2.3, 5.16 and 5.17; the sections of HyperfiniteLengthCategoriesPartII that the Dependencies of this layer list for this section.

**Checks.**

- *Why depth 5 and the threshold 1/4.* The induction gives κ ≤ 2^d/1000 at depth d: 32/1000 ≤ 1/4 at d = 5, while 256/1000 > 1/4 at d = 8; and every step uses submodularity at two sectors of κ < 1, which 2^4/1000 < 1 secures at depth 4.
- *Clipping.* Without the clip at 1, κ would be res_G(val(slack/η)), which is 0 when slack/η is not G-moderate; the clip keeps κ = 1 on every node of large slack, so that κ < 1 certifies that a node value is tight.

Comparison: OAI26TSF §13.2.8, its paragraph "Choosing the endpoints by a potential function" (p. 376), amplifies slacks by an inverse square root of a negligible bound and keeps amplified slack at most 100; the guard divides by such a root and clips at 1.

Status: T1. Locator: OAI26lib, X/Transport/Guard.lean (lowerLeg, Guard, guard); X/Transport/Cheap.lean (warm, safe, move, warm_tight, warm_compare, mass_est); proved in the collection's Lean development.

### 5.19 Load, tariff and plateaus

For x ∈ ℝˢ put logF(x) = log(1 + max(x, 0)); for x ∈ R_G, load(x) = res_G(logF(val x)); fineRate = res_G(Q_0)/100; tariff(x) = fineRate·(5x − x²); rent = fineRate/res_G(iterCap). Let D = ledgerD ≤ G, and for a map κ from sectors to R_G put high(κ, a) = κ(a) + 1 − mass a, low(κ, a) = κ(a) + mass a and cost(κ, h, l) = load(flow(h, l)) + tariff(high(κ, h)) + tariff(low(κ, l)).

(a) 0 ≤ logF(x) ≤ max(x, 0); (logF y − logF x)·(1 + max(x, 0)) ≤ max(y, 0) − max(x, 0); logF y − logF x ≤ |y − x|; load ≥ 0 is legal, and load(y) − load(x) ≤ (y − x)/(1 + x) for x, y ≥ 0; fineRate ≥ 1; fineRate·x ≤ tariff(x) for 0 ≤ x ≤ 2; iterCap is G-moderate with res_G(iterCap) > 0; rent ≥ 0 and val rent is QS_509999900-tiny; and load(x) < fineRate/10000 when val x is ledgerD-moderate.

(b) A *plateau* for tokens T consists of: the fact that val dim O is not ledgerD-tiny; sectors h and l; a map κ from sectors to R_G (the charge); and a predicate Z containing the moves of depth 5 from h and from l, whose members are tight with κ ≥ 0, κ being submodular on quadruples a, b, a ⊓ b, a ⊔ b in Z; such that high(κ, h) ≤ 1/1000, low(κ, l) ≤ 1/1000, κ = 0 on tokens, and cost(κ, h, l) ≤ cost(κ, a, b) + 2·rent for every move a of depth 5 from h and every move b of depth 5 from l.

(c) On a forest, the *bill of a node*, nodeBill(i) = res_G(time(i))·rent, is legal and ≥ 0, grows by rent per unit of time (nodeBill(j) = nodeBill(i) + rent when time(j) = time(i) + 1), and nodeBill(i) < fineRate forces time(i) < iterCap.

*Proof route.* (a) log t ≤ t − 1 (Mathlib `Real.log_le_sub_one_of_pos`, transferred, HyperfiniteLengthCategories §2.5) at 1 + max(x, 0) and at the ratio (1 + max(y, 0))/(1 + max(x, 0)); res_G laws (HyperfiniteLengthCategoriesPartII §§2.6(b) and 2.7(b)); Q_0 ≥ 100 is G-moderate (1.1(a)); 5x − x² − x = x(4 − x) ≥ 0 on [0, 2]; val rent = Q_0/(100·iterCap) up to a G-tiny error, which is below Q_509999900^(−n) for every standard n (1.1(d) and (f)); 10^6·logF(val x) ≤ 10^6·log Q_(K+1) < Q_0/2 (1.1(e)), so res_G(Q_0) − 10^6·load(x) ≥ res_G(Q_0/2) > 0. (c) time is G-moderate (1.1(a)); at time iterCap the bill of a node is fineRate.

*Needs:* §§1.1, 5.16 and 5.17; Mathlib `Real.log_le_sub_one_of_pos`; the sections of HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII that the Dependencies of this layer list for this section.

**Checks.**

- *The tariff on [0, 2].* tariff(0) = 0, tariff(1/1000) = (4999/10^6)·fineRate and tariff(2) = 6·fineRate ≥ 2·fineRate; since tariff(x) − fineRate·x = fineRate·x(4 − x), the bound fineRate·x ≤ tariff(x) holds exactly on [0, 4], which contains the range [0, 2] where 5.20 uses it, and fails above: tariff(5) = 0 < 5·fineRate.
- *logF on negative arguments.* logF(−3) = log 1 = 0, where log(1 + x) is undefined at x = −3; the truncation max(x, 0) is what makes load total and legal.
- *The bill of a node at the cap.* At time iterCap, nodeBill = res_G(iterCap)·fineRate/res_G(iterCap) = fineRate, so nodeBill < fineRate excludes exactly the nodes at the cap.

Comparison: OAI26TSF §13.2.8, "Choosing the endpoints by a potential function" (p. 376), uses the potential log(R + ρ) + C·log d·(log(1 + p) + log(1 + q)); the collection's Lean uses log(1 + flow), a quadratic tariff and a rent per unit of depth.

Status: T1. Locator: OAI26lib, X/Transport/Log.lean (logF, legal_logF, logF_bounds, logF_tangent, logF_lip, load, load_nn, load_tangent, legal_load, logF_small, fineRate, costly, load_small); X/Transport/Potential.lean (high, low, tariff, legal_tariff, cost, rent, Plateau, tariff_floor, iter_props, rent_nn, rent_dust); X/Transport/Cheap.lean (Forest.bill, speed, bill_leg, bill_nn, bill_pay, early); proved in the collection's Lean development.

### 5.20 Existence of a plateau

If D = ledgerD, V is depth complete at iterCap, G < H, val dim O is not ledgerD-tiny, J is small at shelf, and tile : J → sectors is legal with tight values, among which north and south, then there is a plateau for the tokens T = the values of tile.

*Proof route.* Forest, guard and μ (5.17(d), 5.18(b)–(c)); nodes n₀ and d₀ of time 0 with values north and south. score(i, j) = load(flow(y(i), y(j))) + tariff(p_i) + tariff(q_j) + nodeBill(i) + nodeBill(j), with p_i = κ(y(i)) + 1 − μ(i) and q_j = κ(y(j)) + μ(j); let (i, j) minimise it over the testable type of pairs of nodes (HyperfiniteLengthCategoriesPartII §3.8(e)). score(n₀, d₀) = load(flow(north, south)) < fineRate/10000 (5.16(c), 5.19(a)). As p_i, q_j ∈ [0, 2] and every term is ≥ 0, fineRate·p_i < fineRate/10000: so p_i, q_j ≤ 1/1000 and nodeBill(i), nodeBill(j) < fineRate, the times are below iterCap, and κ(y(i)), κ(y(j)) ≤ 1/1000. The plateau: h = y(i), l = y(j), the guard's κ, Z = warm; high(κ, h) = p_i and low(κ, l) = q_j; for moves a, b the forest gives nodes u, r one time step later with values a, b; on warm pairs score = cost + bills, score(i, j) ≤ score(u, r), and the bills grow by rent.

*Needs:* §§5.16, 5.17, 5.18 and 5.19; GlobalAndLocalRegisters §4.11; the sections of HyperfiniteLengthCategoriesPartII that the Dependencies of this layer list for this section.

**Checks.**

- *The roots score the load alone.* At (n₀, d₀): p = κ(north) + 1 − μ(n₀) = 0 + 1 − mass(north) = 0 and q = κ(south) + μ(d₀) = mass(south) = 0 (κ = 0 on tiles, dim O > 0), tariff(0) = 0, and the bills of nodes of time 0 vanish; so score(n₀, d₀) = load(flow(north, south)).

Comparison: OAI26TSF §13.2.8, "Choosing the endpoints by a potential function" (p. 376), takes the running minimum of the potential over depths; the collection's Lean takes one minimum of cost plus rent over the forest.

Status: T1. Locator: OAI26lib, X/Transport/Minimum.lean (identify, plateau); proved in the collection's Lean development.

### 5.21 Near pairs, labels and the energy

Fix a plateau (h, l, κ, Z) for tokens T, with D = ledgerD; put F = flow(h, l) and s = (h, l). Pairs x = (x₁, x₂) of sectors are ordered and combined componentwise.

(a) h, l ∈ Z; mass h − mass l ≥ 1/2; F ≥ 1/2.

(b) x is *near at depth d* if x₁ is a move of depth d from h and x₂ one from l. Near pairs are closed under ⊓ and ⊔ (raising the depth by one), under raising the depth, and under mixing (x₁, y₂) of two near pairs x and y; at depth ≤ 5 their components lie in Z. A *label of depth d* is a tight a with (a, a) near at depth d and κ(a) = 0; tokens are labels of every depth, and meets of labels of depth d < 5 are labels of depth d + 1.

(c) Put P = high(κ, ·), Qfee = low(κ, ·), slope(x) = fineRate·(5 − 2x), A = slope(P h) and B = slope(Qfee l), both in [0, 5·fineRate]; volume(x) = flow(x₁, x₂)/(1 + F); energy(x) = volume(x) + A·P(x₁) + B·Qfee(x₂); and the *excess of a pair* pexcess(x) = (P x₁ − P h)² + (Qfee x₂ − Qfee l)². For x near at depth 5: energy(s) + pexcess(x) ≤ energy(x) + 2·rent; A·(1 − mass a) ≤ energy(x) for every tight a ≥ x₁; and B·mass a ≤ energy(x) for every tight a ≤ x₂. For a label a, energy(a, a) = A·(1 − mass a) + B·mass a. P and Qfee are submodular on Z, and energy(x ⊓ y) + energy(x ⊔ y) ≤ energy(x) + energy(y) for x, y near at depth d < 5.

*Proof route.* (a) κ ≥ 0 on Z gives mass h ≥ 999/1000 and mass l ≤ 1/1000; 5.16(c). (b) κ(a ⊓ b) + κ(a ⊔ b) ≤ κ(a) + κ(b) = 0 with both terms ≥ 0. (c) tariff(y) − tariff(x) + fineRate·(y − x)² = slope(x)·(y − x), with fineRate ≥ 1, the plateau's cost bound and load(flow x) − load(F) ≤ volume(x) − volume(s) (5.19(a)) give the first bound; flow(a, a) = 0 (5.16(c)); 1 − mass a ≤ P(x₁) and mass a ≤ Qfee(x₂) by κ ≥ 0 and the monotonicity of mass; κ submodular on Z, mass modular and flow submodular (5.16).

*Needs:* §§5.16, 5.17 and 5.19.

**Checks.**

- *The numbers of (a).* high(κ, h) ≤ 1/1000 and κ ≥ 0 give mass h ≥ 0.999; low(κ, l) ≤ 1/1000 gives mass l ≤ 0.001; so mass h − mass l ≥ 0.998 and F ≥ 0.998 ≥ 1/2.
- *The tariff identity.* With tariff(x) = fineRate·(5x − x²): tariff(y) − tariff(x) = fineRate·(y − x)(5 − x − y) and slope(x)·(y − x) = fineRate·(y − x)(5 − 2x), whose difference is fineRate·(y − x)²; so the identity in the route is exact, and the first bound of (c) gains the square pexcess(x).

Status: T1. Locator: OAI26lib, X/Transport/Orbit.lean (s, F, width, flow_big, Near, idle, Near.mono, Near.inf, Near.sup, Near.mix, Label, label, Label.inf); X/Transport/Energy.lean (P, Qfee, slope, A, B, slope_range, volume, energy, vol_nn, strong, excess, excess_nn, tangent, tangent_weak, diagonal, discard_left, discard_right, price_comp, comp); proved in the collection's Lean development.

### 5.22 The three-cell protocol

For labels a, b, c of depth 2 put narrow(a) = s ⊓ (a, a), wide(a) = s ⊔ (a, a), span = narrow a ⊔ narrow b ⊔ narrow c, jam = wide a ⊓ wide b, extra = (wide a ⊔ wide b) ⊓ wide c and tf(a) = A·(1 − mass a) + B·mass a. Then

pexcess(span) + pexcess(jam) ≤ A·(1 − mass(a ⊔ b ⊔ c)) + B·mass(a ⊓ b) + B·mass((a ⊔ b) ⊓ c) + 6·rent.

*Proof route.* narrow and wide are near at depth 3; span, jam and extra at depth 5. (i) energy(narrow a) + energy(wide a) ≤ energy(s) + tf(a). (ii) energy(span) + A·(1 − mass(a ⊓ b)) + A·(1 − mass((a ⊔ b) ⊓ c)) ≤ Σ energy(narrow ·), by submodularity at (narrow a, narrow b) and at (narrow a ⊔ narrow b, narrow c) and the bounds of 5.21(c) with a ⊓ b and (a ⊔ b) ⊓ c for the meets. (iii) energy(jam) + energy(extra) + B·mass(a ⊔ b ⊔ c) ≤ Σ energy(wide ·), likewise. (iv) tf(a ⊓ b) + tf((a ⊔ b) ⊓ c) + tf(a ⊔ b ⊔ c) = tf(a) + tf(b) + tf(c), mass being modular on tight sectors. Add the first bound of 5.21(c) for span and for jam, energy(s) ≤ energy(extra) + 2·rent, (ii), (iii) and the three instances of (i), and subtract (iv).

*Needs:* §§5.16, 5.19 and 5.21.

**Checks.**

- *The modular identity (iv) on three lines.* If pass a, pass b and pass c are three distinct lines of a plane O, the masses are 1/2 each, a ⊓ b has mass 0, (a ⊔ b) ⊓ c has mass 1/2 and a ⊔ b ⊔ c mass 1: both sides of (iv) carry the masses 3/2 and the same three constants A. The right side of the protocol is then B/2 + 6·rent, not small: the protocol says something only when the three masses on its right are tiny, as in 5.23(b).

Comparison: OAI26TSF §13.2.8 tests direct partitions (its paragraph "Testing inclusions by direct decompositions", p. 375) and makes the two cuts of a state split along them by meets and joins with their conjugates under sign changes, using that 2 is invertible ("Varying the two endpoints of the interval", pp. 375–376); the protocol uses meets and joins of labels only.

Status: T1. Locator: OAI26lib, X/Transport/Network.lean (narrow, wide, span, jam, extra, tollFree, narrow_near, wide_near, launch, jam_near, span_near, extra_near, narrow_bill, wide_bill, rebate, protocol); proved in the collection's Lean development.

### 5.23 The drop of capacity

Put drop(x) = 1 − flow(x₁, x₂)/F, coef = (1 + F)/F ∈ [0, 3], strict(a, b, c) = (span₁, jam₂) (the first component of span and the second of jam) and trimBy(a) = (h, l ⊔ a). Let QS_100 ≤ T ≤ QS_509999900.

(a) For x near at depth 5, drop(x) ≤ coef·(A·(P x₁ − P h) + B·(Qfee x₂ − Qfee l) + 2·rent); if moreover val pexcess(x) is T-tiny, then val drop(x) ≤ₐ_T 0.

(b) For labels a, b, c of depth 2 such that the values of 1 − mass(a ⊔ b ⊔ c), mass(a ⊓ b) and mass((a ⊔ b) ⊓ c) are T-tiny, val drop(strict(a, b, c)) ≤ₐ_T 0.

(c) For a label a of depth 2, drop(trimBy a) ≤ res_G(Q_0)·mass a + 6·rent, and val drop(trimBy a) ≤ₐ_T Q_0·val mass a.

*Proof route.* (a) drop(x) = coef·(volume(s) − volume(x)) and energy(s) ≤ energy(x) + 2·rent (5.21(c)); T ≤ G, val rent is T-tiny and A, B ≤ res_G(Q_0)/20 have T-moderate values (1.1(d) and (f), 5.19(a)); a T-tiny square has a T-tiny root. (b) pexcess(strict) ≤ pexcess(span) + pexcess(jam), and 5.22. (c) In (a) with x₁ = h: Qfee(l ⊔ a) − Qfee(l) ≤ Qfee(a) − Qfee(l ⊓ a) ≤ mass a (5.21(c), Qfee ≥ 0 on Z, κ(a) = 0); coef·B ≤ 15·fineRate ≤ res_G(Q_0); coef·2·rent ≤ 6·rent; val res_G(Q_0) =ₐ_T Q_0.

*Needs:* §§1.1, 5.16, 5.19, 5.21 and 5.22.

**Checks.**

- *The range of coef.* coef = 1 + 1/F decreases in F; at F = 1/2 it is 3, and with F ≥ 0.998 (5.21, Checks) it is at most 1 + 1/0.998 < 2.003.

Status: T1. Locator: OAI26lib, X/Transport/Descent.lean (drop, coef, flow_pos, coef_range, pay, budget, fair, strict, channel, trimBy, charge_len, len_price); proved in the collection's Lean development.

### 5.24 The window of a plateau; reading tokens

(a) (l, h ⊔ l) is a window of v (ExtractionOfGaussianFlags §2.3(c)); its sector is through(l, h ⊔ l) = (l.hi, h.lo ⊔ l.hi), and its object, called space, has dim space = D(h.lo, l.hi) > 0.

(b) image(x) = down((h ⊓ x).lo) ∈ Sub space, down taken for the sector of the window, is monotone and legal; up(image x) = (h ⊓ x).lo ⊔ l.hi ≤ (l ⊔ x).hi; image(south) = ⊥ and image(north) = ⊤; and image(x) is a live cut of the window for every tight x.

(c) For y ∈ Sub space and sectors k, u: up(y) ≤ k.hi implies dim y + D(h.lo, k.hi) ≤ dim space; u.lo ≤ up(y) implies D(u.lo, l.hi) ≤ dim y.

(d) With loss(x) = dim space − D(x₁.lo, x₂.hi): dim image(a) ≤ loss(trimBy a); dim space − dim(image a ⊔ image b ⊔ image c) ≤ loss(strict(a, b, c)) and dim(image a ⊓ image b) ≤ loss(strict(a, b, c)); and val(loss(x)/dim space) =ₐ_G val drop(x) for x near at depth 5.

*Proof route.* (a) mass(h ⊔ l) − mass l ≥ 1/2 (5.21(a)), so the dimension gap of pass is at least dim O/2, not D-tiny; HyperfiniteLengthCategoriesPartVI §4.14(a); D(h.lo, l.hi) = unit·raw(h, l) and res_G(val raw(h, l)) = F·dim O > 0. (b) up(down U) = (U ⊓ hi) ⊔ lo (HyperfiniteLengthCategoriesPartVI §4.14(a)), with U = (h ⊓ x).lo ≤ h.lo; the witness of liveness is the tight sector (h ⊓ x) ⊔ l. (c) D(h.lo, k.hi) ≤ D(up ⊤, up y) = D(⊤, y) and D(u.lo, l.hi) ≤ D(up y, up ⊥) = dim y (HyperfiniteLengthCategoriesPartIII §2.8(a), HyperfiniteLengthCategoriesPartVI §4.14(a)). (d) (c) with k = l ⊔ a; with u = span₁, as span₁.lo ≤ up(image a ⊔ image b ⊔ image c) and l ≤ jam₂; with y = image a ⊓ image b, k = jam₂ and span₁ ≤ h. loss(x)/dim space = 1 − raw(x)/raw(h, l) and drop(x) = 1 − res_G(val raw(x))/res_G(val raw(h, l)), raw(h, l) having a G-moderate value that is not G-tiny (HyperfiniteLengthCategoriesPartII §2.6(b)).

*Needs:* §§2.3, 5.16, 5.21, 5.22 and 5.23; the sections of ExtractionOfGaussianFlags, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII and HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

**Checks.**

- *The ends of the window.* image(south) = down(south.lo), and south.lo ≤ l.hi gives up(down(south.lo)) = l.hi = up(⊥); image(north) = down(h.lo), with up(down(h.lo)) = h.lo ⊔ l.hi = up(⊤). A plausible variant down((h ⊔ x).lo) would send south to down(h.lo) = ⊤.

Comparison: OAI26TSF Definition 13.15 "States of the vertical arrow" (p. 375) interprets a cut at a state (H, L) in the target modulo L; image is the collection's form on the object of the window (l, h ⊔ l).

Status: T1. Locator: OAI26lib, X/Transport/Reading.lean (window, sector, space, peak, room, image, legal_image, image_mono, read, image_live, image_south, image_north, leaf, payLow, payHigh); X/Transport/Capacity.lean (loss, len_loss, span_tighten, jam_weaken, cover_loss, intersection_loss, rawBase, rawLarge, space_pos, loss_ratio); proved in the collection's Lean development.

### 5.25 Length and cut-logic rules

Let QS_100 ≤ T ≤ QS_509999900; apart and bad are those of ExtractionOfGaussianFlags §2.7(d).

(a) For a token a, val(dim image(a)/dim space) ≤ₐ_T Q_0·val mass(a).

(b) For labels a, b, c as in 5.23(b), the values of (dim space − dim(image a ⊔ image b ⊔ image c))/dim space and of dim(image a ⊓ image b)/dim space are T-tiny.

(c) For x, y, z ≥ 0 in R_G, val((x + y)/z) is T-tiny if and only if val(x/z) and val(y/z) are. Hence apart(a, a′)/dim O has a T-tiny value if and only if dim(a ⊓ a′)/dim O and (dim O − dim(a ⊔ a′))/dim O have; bad(a, a′, b, b′, c)/dim O has one if and only if apart(a, a′)/dim O, apart(b, b′)/dim O and (dim O − dim((a ⊓ b′) ⊔ (a ⊓ b ⊓ c) ⊔ a′))/dim O have; and, for tight x, y and dim O > 0, apart(pass x, pass y)/dim O has one if and only if mass(x ⊓ y) and 1 − mass(x ⊔ y) have.

(d) If south and a, a′, b, b′, c are tokens and val(bad(pass a, pass a′, pass b, pass b′, pass c)/dim O) is T-tiny, then val(bad(image a, image a′, image b, image b′, image c)/dim space) is T-tiny.

*Proof route.* (a) 5.23(c) and 5.24(d); G-tiny is T-tiny (1.1(f)). (b) 5.23(b) and 5.24(d). (c) Sums of nonnegative elements; pass commutes with ⊓ and ⊔ on tight sectors. (d) The apart parts by (c) and (b) for a, a′, south (image(south) = ⊥). The third part: k₁ = a ⊓ b′, k₂ = a ⊓ b ⊓ c and a′ are labels of depth 2 (5.21(b)); 1 − mass(k₁ ⊔ k₂ ⊔ a′) is the third part of the hypothesis, mass(k₁ ⊓ k₂) ≤ mass(b ⊓ b′) and mass((k₁ ⊔ k₂) ⊓ a′) ≤ mass(a ⊓ a′); then (b), with image k₁ ≤ image a ⊓ image b′ and image k₂ ≤ image a ⊓ image b ⊓ image c.

*Needs:* §§1.1, 5.16, 5.21, 5.23 and 5.24; the sections of ExtractionOfGaussianFlags that the Dependencies of this layer list for this section.

**Checks.**

- *Nonnegativity in (c).* For x = 1, y = −1 and z = 1, (x + y)/z = 0 is tiny while x/z = 1 is not.
- *apart on two lines of a plane.* For complementary lines ℓ₁, ℓ₂ of an object of dimension 2, apart(ℓ₁, ℓ₂) = 0 + 2 − 2 = 0 (ExtractionOfGaussianFlags §2.7, Checks), and both parts in (c), dim(ℓ₁ ⊓ ℓ₂)/2 and (2 − dim(ℓ₁ ⊔ ℓ₂))/2, are 0; for ℓ₁ with itself, apart = 2 and the first part is 1/2.

Comparison: OAI26TSF §13.2.8, its paragraph "Comparing costs for the two lengths" (p. 377), bounds the length of an interpretation divided by R by 2C·log d times µ of the cut; the collection's factor is Q_0, at every tier T between QS_100 and QS_509999900.

Status: T1. Locator: OAI26lib, X/Transport/Capacity.lean (len_rule, direct_rule); X/Transport/Tiny.lean (tiny_weaker, tiny_div_weaker, tiny_fork, apart_nn, tiny_apart, tiny_bad, tiny_apart_pass); X/Transport/Clean.lean (apart_rule, bad_rule); proved in the collection's Lean development.

### 5.26 Carrying flags

Let D = ledgerD, V depth complete at iterCap, G < H, val dim O not ledgerD-tiny, I small at shelf and n a size at ledgerD.

(a) For a legal x : I → lists with every x(i) ready of size n and clean, some predicate T on sectors has south and every x(i)(j) among its tokens and admits a plateau.

(b) For a legal X : I → flags of O with every X(i) on [a, a + n], a ∈ ℤˢ H-moderate, there are a window w of v and a legal Y : I → flags of obj(w) on [a, a + n] with dim obj(w) > 0, every cut of every Y(i) live in w, and Y a flag transfer of X with factor Q_0 at every scale T with QS_100 ≤ T ≤ QS_509999900 (ExtractionOfGaussianFlags §2.7(d)).

(c) *Carries.* If O is equipped for a recipient P, then Carries(O, P) holds (ExtractionOfGaussianFlags §2.7(e)): for every stack W of O with val dim W not ledgerD-tiny, every testable I with |I|ₕ ≤ Cloud_685000000, every ledgerD-moderate r ∈ ℤˢ with 0 ≤ r and every legal X : I → flags of W on [−r, r], there are an object V′ of E, a predicate ok on Sub V′ with P(V′, ok) and dim V′ > 0, and a legal Y : I → flags of V′ on [−r, r], all of whose cuts are ok, such that Y is a flag transfer of X with factor Q_0 at every scale T with QS_100 ≤ T ≤ QS_509999900.

*Proof route.* (a) The tiles (i, j) ↦ x(i)(j) on I × ZSeg(0, n + 1), small at shelf (1.1(b)), among them north = x(i)(0) and south = x(i)(n + 1); 5.20; for empty I, the tiles south and north. (b) 2.6(e) and (a); w the plateau's window (5.24(a)); Y(i) the flag on [a, a + n] of the step family j ↦ image(x(i)(j − a)) (5.24(b) and HyperfiniteLengthCategoriesPartVI §4.12(a)), whose cuts are images of tight sectors, hence live. A literal (i, t) has lit X = pass z and lit Y = image z for z = x(i)(⌈t⌉ − a), so the normalised length of lit X is mass z: 5.25(a) for lengths and 5.25(d) for bad. (c) 1.1(b), 2.4(c), G < H (ExtractionOfGaussianFlags §2.5(b)), and (b) with n = 2r and a = −r, which is H-moderate as ledgerD ≤ G ≤ H; V′ = obj(w) and ok = live in w.

*Needs:* §§1.1, 2.4, 2.5, 2.6, 5.19, 5.20, 5.24 and 5.25; GlobalAndLocalRegisters §4.11; the sections of ExtractionOfGaussianFlags and HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

**Checks.**

- *No flags.* For empty I the tiles are south and north, 5.20 still gives a plateau, and (b) gives a window of positive dimension with the empty family: the channel exists before any flag is carried.

Comparison: OAI26TSF §13.2.8 (p. 375) does this for one sector; the collection's Lean does it for every legal family of integral flags on a stack, at every tier.

Status: T1. Locator: OAI26lib, X/Transport/Cargo.lean (chart, carry, Equipped.carries); proved in the collection's Lean development.

### Examples

For the identity arrow of an object to itself at one scale (ExtractionOfGaussianFlags §2.3, Checks), the arrow mass is the normalised dimension of a subobject and the flow of a pair of diagonal sectors is their normalised leakage (5.16, Checks); the guard, the plateau and the window need G < H and an arrow that equips, as in ExtractionOfGaussianFlags §2.5(b). For three lines of a plane, the modular identity of the three-cell protocol is the count 3/2 = 3/2 of 5.22.

### Dependencies

5.16 uses 2.3, 2.4, ExtractionOfGaussianFlags §2.3, HyperfiniteLengthCategoriesPartII §§2.6 and 2.7 and HyperfiniteLengthCategoriesPartIII §§2.7, 2.8 and 3.9; 5.17 uses 1.1, 3.9, 5.16, GlobalAndLocalRegisters §4.11, HyperfiniteLengthCategories §2.5 and HyperfiniteLengthCategoriesPartII §4.12; 5.18 uses 1.1, 2.3, 5.16, 5.17 and HyperfiniteLengthCategoriesPartII §§2.6, 2.7 and 3.8; 5.19 uses 1.1, 5.16, 5.17, HyperfiniteLengthCategories §2.5, HyperfiniteLengthCategoriesPartII §§2.6 and 2.7 and Mathlib `Real.log_le_sub_one_of_pos`; 5.20 uses 5.16, 5.17, 5.18, 5.19, GlobalAndLocalRegisters §4.11 and HyperfiniteLengthCategoriesPartII §3.8; 5.21 uses 5.16, 5.17 and 5.19; 5.22 uses 5.16, 5.19 and 5.21; 5.23 uses 1.1, 5.16, 5.19, 5.21 and 5.22; 5.24 uses 2.3, 5.16, 5.21, 5.22, 5.23, ExtractionOfGaussianFlags §2.3, HyperfiniteLengthCategoriesPartII §2.6, HyperfiniteLengthCategoriesPartIII §2.8 and HyperfiniteLengthCategoriesPartVI §4.14; 5.25 uses 1.1, 5.16, 5.21, 5.23, 5.24 and ExtractionOfGaussianFlags §2.7; 5.26 uses 1.1, 2.4, 2.5, 2.6, 5.19, 5.20, 5.24, 5.25, ExtractionOfGaussianFlags §§2.3, 2.4, 2.5 and 2.7, GlobalAndLocalRegisters §4.11 and HyperfiniteLengthCategoriesPartVI §4.12.

## Downstream consumers

- *ExtractionOfGaussianFlagsPartIII* uses Gossip (4.15(c)) and the propagation of bounds over a G-moderate range (1.2(d)) on its way from a failed Poincaré inequality to a raw cube.
- *ExtractionOfGaussianFlagsPartIV* uses the prefix sums (3.11), Gossip and its proof for stacks of an equipped object (4.15(c)–(d)) and the carrying of flags (5.26(c)) to derive the fields of the first half of the extraction theorem (ExtractionOfGaussianFlags §2.7(f)) from equipment and the absence of a port.
- *ExtractionOfGaussianFlags* names, in prose, 2.7(b) as the place where flag addition is derived and 3.11 and 5.26(c) as the places where Writes and Carries are proved; it needs nothing from this roadmap.
- *ExtractionOfGaussianFlagsPartVI* takes Writes and Carries as hypotheses where it builds decks of rays, and Fields(O, P), of which they are two conditions (ExtractionOfGaussianFlags §2.7(f)), as the hypothesis of the second half of the extraction theorem; the roadmaps that apply that theorem reach this one through it.

## Scope and ownership

This roadmap owns: tolls, the joins of tight sectors over small types and the legality of pass on tight sectors over any index type (2.3); the transport of an arrow onto a stack (2.4); lists of sectors, their bills, the reading and encoding of integral flags by lists, weaves and merges and the bill of a merge (2.5–2.8); braided maps, the execution of list programs and the accumulation of merges (3.9–3.10); exact prefix sums along any vertical arrow from a depth complete object, and Writes for equipped objects (3.11); rounded merges, coins and trails, typical seeds, safe trails and the ensemble, consensus and Gossip (4.12–4.15); midpoint pseudometrics and consensus in them (4.27); and the vertical channel, from the mass and flow of sectors through the forest, the guard, plateaus, near pairs and the three-cell protocol to the window of a plateau, the length and cut-logic rules and Carries for equipped objects (5.16–5.26).

It leaves to ExtractionOfGaussianFlags the definitions it works with: bands and tight sectors, with the closure of tight sectors under ⊓ and ⊔, which 2.3(a) cites (its §2.3(a) and (d)); vertical arrows with the axioms bound and width (its §2.3(b)); windows and live cuts (its §2.3(c)); stacks (its §2.4); recipients and equipment (its §2.5(a)–(b)); the constants ledgerD, iterCap, locPrice and locTier (its Conventions); and the statements of Writes, of apart, bad, literals and flag transfer, and of Carries (its §2.7(c)–(e)). This roadmap proves Writes and Carries for every equipped object and defines and proves Gossip. It leaves to HyperfiniteLengthCategories and its Parts II, III, IV and VI the internal universe and legality, scales, residue fields, extrema, internal means, residue sums and telescoping, the named sequences of scales, length categories, flags, integral flags, midpoints and sectors, at the sections listed in the supplier contracts below; and to GlobalAndLocalRegisters lattice programs and depth completeness (its §4.11).

Compared only, never used: the submodular minimisers of GraphConnectivityAndFlows §4.1, in 2.3; the Lovász extension along chains of a lattice, the section that HyperfiniteLengthCategoriesPartIV adds at the end of MatroidOptimization Layer 4, in 2.8; Busemann convexity in CATZeroSpaces §2.1 and in HyperfiniteLengthCategoriesPartVI §2.6(d), and the CN and quadrilateral inequalities of HyperfiniteLengthCategoriesPartVI §4.13(b)–(c), in 4.15; the exact midpoint runs of SamplingFromExpandingNets §2.14(a), and the cost of consensus in SamplingFromExpandingNets §2.15(d) and MetricPoincareInequalities §2.7(d), in 4.15; the CN spaces of MetricPoincareInequalities §2.4, in 4.27. Statements this roadmap and those roadmaps share in vocabulary (midpoints of flags, consensus) differ in their hypotheses and conclusions as 4.15 says.

## Exact supplier contracts

### From Mathlib

- `PseudoMetric` (`Mathlib/Topology/MetricSpace/BundledFun.lean`): a pseudometric as a bundled function X → X → R, zero on the diagonal, symmetric and with the triangle inequality, for any R with a zero, an addition and an order; `MidpointPseudometric` extends it by the midpoint map, in 4.27.
- `PseudoMetric.nonneg` (`Mathlib/Topology/MetricSpace/BundledFun.lean`): a pseudometric with values in a linearly ordered additive commutative monoid whose addition is strictly monotone is nonnegative; used in 4.27.
- `Finite.exists_min` (`Mathlib/Data/Fintype/Lattice.lean`): a function from a finite nonempty type to a linear order attains its minimum; used in 4.27.
- `Finset.sum_comm` (`Mathlib/Algebra/BigOperators/Group/Finset/Sigma.lean`): exchange of two finite sums; used in 4.27.
- `Real.log_le_sub_one_of_pos` (`Mathlib/Analysis/SpecialFunctions/Log/Basic.lean`): log x ≤ x − 1 for x > 0; transferred to ℝˢ in 5.19(a).
- `dist_midpoint_midpoint_le` (`Mathlib/Analysis/Normed/Affine/AddTorsor.lean`): in a seminormed space over ℝ, the distance between the midpoints of (p₁, p₂) and (p₃, p₄) is at most (d(p₁, p₃) + d(p₂, p₄))/2; named in a Check of 4.27, not used by its route.

### From Tau Ceti

Compared, not applied: `TauCeti.IsSubmodular.isSublattice_minimizers` (`TauCeti/Order/Lattice/Submodular.lean`, minimisers of a submodular function on a sublattice form a sublattice, over an additive structure that preserves and reflects order on both sides), in 2.3; `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace` (`TauCeti/Topology/MetricSpace/CATZero/Geodesic.lean`, Busemann convexity of geodesic segments in a CAT(0) space for t ∈ [0, 1]), in 4.15 and in a Check of 4.27.

### From TauCetiRoadmap.ExtractionOfGaussianFlags

- §2.3(a)–(b): bands at G on V (a legal submodular slack into R_H with a G-tiny negative part and G-tiny values at south ≤ north), tight sectors, and vertical arrows at a control scale D ≤ G ≤ H with pass legal on legal families of tight sectors over testable types, a lattice map on tight sectors, onto legal families of subobjects over testable types, a unit with val(D(north.lo, south.hi)/unit) D-moderate, and the width bound for tight a ≤ b. Used throughout, in the forms recalled in the Conventions.
- §2.3(c): windows (L, L′) of tight sectors with a gap of pass not D-tiny, their objects obj(through(L, L′)) and live cuts; used in 2.4 and 5.24–5.26.
- §2.3(d): south and north are tight and tight sectors are closed under ⊓ and ⊔; cited in 2.3(a).
- §2.4: stacks, obj(s) ≅ W for a sector s of O^I with I small at ledgerD and at G; used in 2.4(c), 3.11(b), 4.15(d) and 5.26(c).
- §2.5(a)–(b): recipients and equipment (ledgerD ≤ G, G < H, and for every I small at ledgerD and G an arrow at ledgerD onto O^I from an object depth complete at iterCap, all of whose windows satisfy P); its Conventions fix ledgerD = QS_510000000 and iterCap = Slack_680000000 and record the comparisons (C2) and (C4) used in 1.1.
- §2.7(c)–(e): Writes(O), apart, bad, literals and flag transfer with factor L at a scale T, and Carries(O, P) with locPrice = QS_100 and locTier = QS_509999900; proved for equipped objects in 3.11(b) and 5.26(c), used in 5.25 and 5.26.

### From TauCetiRoadmap.GlobalAndLocalRegisters

- §4.11: lattice programs on Sub V (reads, legal constants, ⊓, ⊔ and joins over types small at the scale), depth completeness at D ∈ ℕˢ (a legal solution of every layered recursion of programs over a testable table type for t < D), and its statement that programs are legal and closed under reindexing, cases on legal decidable predicates and substitution; used in 3.9, in the sections whose statements assume depth completeness (3.10, 3.11, 4.13–4.15, 5.17, 5.20 and 5.26), and through equipment in 2.4.

### From TauCetiRoadmap.HyperfiniteLengthCategories

- §2.5: transfer, used for internal bijections (2.3), coins (4.13), scripts (5.17) and the logarithm (5.19).
- §§3.6 and 3.7: internal maps and finiteness, ℕˢ, ℤˢ and ℝˢ with internal cardinality |A|ₕ and [n] (Conventions, and everywhere).
- §§3.8, 4.9 and 4.11: testable types and probes, spaces, plots and legality, and the closure rules, used throughout; §4.10(b): a family over a probe is a plot exactly when it is legal (2.3(b)). §4.13 (overspill) is cited in a Check of 1.2.

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartII

- §1.1 and §1.2: the comparison relations, scales, their order, moderate and tiny elements (1.1, and everywhere).
- §2.6 and §2.7: R_G, val and res with their laws, √, legal residue families, lifts and small types (1.1, 5.16, 5.18, 5.19, 5.24).
- §3.8: ε_G, attained extrema and legal selections over testable types (1.2, 4.14, 4.15, 5.18, 5.20).
- §§4.10–4.12: internal means, residue integrals and sums, averages (2.5, 4.14).
- §4.13: telescoping, exact and up to a smaller scale (1.2, 2.3, 2.5).
- §5.14: the sequences Q_i, QS_i, Slack_i and Cloud_i with K = 510000000 and their gaps (1.1).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartIII

- §§2.4, 2.7, 2.8 and 3.9: length categories at a scale, dim, the leakage and its identities, objects and the modular lattice Sub X (2.3, 2.4, 5.16, 5.24).
- §§3.13 and 3.14: isomorphisms and subobjects as objects, with the leakage of subobjects (2.3, 2.4).
- §§4.15 and 4.16: hyperfinite products and joins, ⋁ U ≤ W exactly when every U_i ≤ W for legal families (2.3, 3.9).
- §2.22: the algebraic length categories of vector spaces, named in the Examples of Layer 4.

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartIV

- §§1.2–1.4: flags, cuts, "within [a, b]", +, shift and scale, with (X + Y)_t ≤ c exactly when X_a ⊓ Y_b ≤ c for t ≤ a + b (2.7, 3.11, 4.12, 4.15).
- §§3.8 and 3.9: frames and codes, the codes of shifts, and the joint frame of two flags (4.12).
- §3.11(a): X + Y = Y + X and 0 + X = X (2.7, 3.11).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartVI

- §4.12: ZSeg(a, b), integral flags on [a, b], step families, the formula (X + Y)_z = ⋁_i X_i ⊓ Y_(z−i), floors, and d through codes, with d(floor X, X)² ≤ dim V (1.2, 2.5, 2.6, 2.7, 3.9, 3.10, 3.11, 4.12, 4.14, 4.15, 5.26).
- §4.13(a)–(b): d is a pseudometric with d(X + Z, Y + W) ≤ d(X, Y) + d(Z, W) and d(scale(X, a), scale(Y, a)) = max(res a, 0)·d(X, Y) (its (a)); mid(X, Y) = scale(X + Y, 1/2) (its (b)) (4.12, 4.14, 4.15).
- §4.14(a): sectors, obj, up, down, through(a, b) = (a.hi, b.lo ⊔ a.hi) with dim obj(through(a, b)) = D(b.lo, a.hi) and up(down U) = (U ⊓ hi) ⊔ lo (2.4, 5.24).

## References

- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, December 19, 2026 edition, in the authors' repository openai/math at commit 25d68c0; machine-written, not peer reviewed. Cited: §13 (p. 348), whose Theorem 13.5 (p. 350) is the manuscript's form of the extraction theorem; Definition 13.6 "Comparator rule" (p. 351); §13.2.3 (p. 356) with its paragraph "Controlling the errors in repeated midpoint averages" (p. 358); §13.2.8 "Passing from flux to actual length" (p. 375), with Definition 13.15 and the paragraphs "Testing inclusions by direct decompositions" (p. 375), "Varying the two endpoints of the interval" (pp. 375–376), "Choosing the endpoints by a potential function" (p. 376) and "Comparing costs for the two lengths" (p. 377). Compared, never used.
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math at commit 25d68c0, folder lean/OAI/NumberTheory/EllipticRank/XTR: the files of DAG (1.1–4.15) and of Transport (1.1, 5.16–5.26), with Vertical.lean, BaseSpec.lean, Stack.lean, FirstSpec.lean, Bad.lean and FlagTransfer.lean for the definitions of ExtractionOfGaussianFlags; machine-written, not refereed; each section names its files and declarations.
