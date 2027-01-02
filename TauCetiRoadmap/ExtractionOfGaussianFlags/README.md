# Roadmap: extraction of Gaussian flags

**Summary.** This roadmap serves three arithmetic results that the formal proofs of a machine-written source collection reach from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the line Re s = 1 (ZerosOfEllipticLFunctions), the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing), and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). Those proofs reach this roadmap through VerticalFluxReduction, which uses its extraction theorem for Gaussian flags, and RestrictionToSynchronizedIntervals, which uses its stackable test; ExtractionOfGaussianFlagsPartII to ExtractionOfGaussianFlagsPartVI prove the extraction theorem. This first part states both results with all their definitions and constants, and proves the stackable test.

It works in the hyperreal universe of the HyperfiniteLengthCategories family: at a scale G with residue field R_G, objects of a length category have a modular lattice of subobjects with an R_G-valued dimension, and flags of an object, decreasing families of subobjects indexed by hyperreal scores, have a distance d and squared hinges tail(X, Y, a)². A *ray certificate* on an object V is a legal family of flags F(v, l), indexed by temperatures v ∈ (ℝˢ)^I and lanes l, whose lane-averaged squared hinges, divided by dim V, match up to a tiny error those of a centred Gaussian of standard deviation σ(v, w) = √(log 2·Σ_i (v_i − w_i)²), and which is covariant under permutations of I.

The headline theorems:

- *The extraction theorem for Gaussian flags* (stated here). Let O be an object of dimension 1 of a length category at a scale G, with id + id injective on O and a clock at G of size equivalent to v(ledgerD) at which no net of the port's sizes expands on O. Let P be a recipient on a length category at a scale H with ledgerD ≤ G < H such that every power of O over a type small at ledgerD and G receives, at the control scale ledgerD, a vertical arrow from an object depth complete at iterCap all of whose windows satisfy P. Then for every index set of accuracy-moderate size and every menu of accuracy-moderate log-size, some object of positive dimension with a predicate ok satisfying P carries a ray certificate for that index set and menu, at accuracy and of radius certRadius, all of whose cuts are ok.
- *The stackable test* (proved here). For every scale G ≥ receipt, every length category C at G and every concert p (an index set and a menu of precision-moderate size and log-size), some template for C reads p: a table of subobjects of an object V of C with dim V ≥ 1 and penalty at most dim V/100, whose emits are forwarded, keeping intersection lengths through receipt, to an object of dimension 1 at the scale receipt, yields there a ray certificate for p at accuracy precision each of whose cuts is a forwarded emit.
- *Gaussian hinge moments.* For the standard Gaussian γ, tail(σ, a) = (∫max(σx + a, 0)²dγ)^(1/2) satisfies 0 ≤ tail(σ, a) ≤ |σ| + |a|, is 1-Lipschitz for |σ − τ| + |a − b|, positively homogeneous and at most exp(a + σ²); hence, for hyperreals b > 0 and a ≥ 0 with σ/b finite and a/b infinite, its transfer to the hyperreals makes tail(σ, −a)/b infinitesimal.

HyperfiniteLengthCategories and its Parts II, III, IV and VI supply the universe, length categories, flags and the arena of views; SamplingFromExpandingNets supplies clocks and ports, and GlobalAndLocalRegisters depth completeness; StandardDistributions supplies the hinge moments of a real random variable, and StochasticOrders the determination of a law on the line by its stop-loss transforms of one degree.

Below, Layer 1 builds powers and matrices of maps over hyperfinite index types and the Gaussian hinge moments; Layer 2 states the definitions, the extraction theorem and the stackable test; Layer 3 proves the stackable test, encoding flags rounded onto a fixed grid as tables of cuts, testing the certificate clauses with a penalty and reading the certificate back from intersection lengths.

## Conventions

- **Numbering.** The other parts of the family and the roadmaps that use this one cite its sections as §1–§14 with clause letters. Section N is section k.N here, k its layer, and every clause letter is kept: §6(c) is §2.6(c), §14(e) is §3.14(e).

  | Cited as | Here | Subject |
  | --- | --- | --- |
  | §§1–2 | 1.1–1.2 | powers and matrices of maps; Gaussian hinge moments |
  | §§3–9 | 2.3–2.9 | bands and vertical arrows; stacks; recipients and ports; ray certificates; the two halves; the extraction theorem; templates and the stackable test |
  | §§10–14 | 3.10–3.14 | flags on a grain; the grid and transcription; the penalty; perturbation and the lift; reading back and the proof of the stackable test |

  Two clauses have no counterpart in that numbering: 1.2(d) (the real form of 1.2(a), the values and the scaled exponential bound over ℝ) and 2.3(d) (tight sectors form a sublattice).
- **The family's suppliers.** HyperfiniteLengthCategories and its Parts II, III, IV and VI are cited at the ids of their layers: in each, the section with minor id N is the one the family cites as §N, so the family's short reference 14(d) to the second part is HyperfiniteLengthCategoriesPartII §5.14(d). SamplingFromExpandingNets §§1.1 and 1.6, GlobalAndLocalRegisters §4.11 and MetricPoincareInequalities §1.1 (compared only) are cited at their own ids.
- **Needs lines and Dependencies.** The *Needs:* lines cite the sections of this roadmap, of SamplingFromExpandingNets, GlobalAndLocalRegisters, StandardDistributions and StochasticOrders, and the library declarations, directly. The sections of HyperfiniteLengthCategories and its Parts II, III, IV and VI that a section needs are listed, signed, section by section in the `### Dependencies` of its layer, and its *Needs:* line names those roadmaps in a closing clause that points there.
- **Notation from the suppliers.** Internal types and maps A →ᵢ B, the quotation ★ and transfer, ℕˢ, ℤˢ, ℝˢ, internal cardinality |A|ₕ, [n], testable types, legal families and legal selection are those of HyperfiniteLengthCategories §§2.4, 2.5, 3.6–3.8 and 4.9–4.12. The comparison relations ≼_g, ≺_g, ≤ₐ_g, =ₐ_g (≼ and ≺ at g = 2, so that x ≺ y says that x/y is infinitesimal), scales G with value v(G), G-moderate and G-tiny elements, R_G with val and res, types small at G, the tiny positive ε_G and legal extrema, internal measures, residue integrals ∫ᴿ, residue sums Σ and averages avg, the sequences Q_i, QS_i, Slack_i, SlackS_i, Cloud_i and internal permutations are those of HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 2.7, 3.8, 4.10–4.12 and 5.14. Signatures, length categories at G with a signature (suppressed from the notation), objects, Sub X, dim and the leakage D(U, V) = dim U − dim(U ⊓ V), maps, images and kernels, binary products X × Y, isomorphisms ≅, subobjects as objects and quotients, and hyperfinite products Π with eval, single, block, copi, Σ and ⋁ and their dimension are those of HyperfiniteLengthCategoriesPartIII §§1.2, 2.4, 2.7, 3.9, 3.10, 3.12–3.14 and 4.15–4.17. Grains with lo, hi and ceil, flags with cuts X_t, "lies on s", "within [a, b]", "has box b" and 0, ⊓, ⊔ and cut maps, shift, + and moves, ∫_(a,b], cross and lift, trace and distances, frames, codes and masses, the joint frame of two flags and the pairing are those of HyperfiniteLengthCategoriesPartIV §§1.1–1.4, 2.5–2.7 and 3.8–3.10. Arenas and joint laws, d, owe and tail(X, Y, a) for a ∈ R_G, the fine view and fine points of flags, products of flags, integral flags on [a, b], excess and flatness, bits, packets, tapes, lanes, menus, sew, align, relay, "preserves" and "pure", and sectors with obj, up, through and composite sectors are those of HyperfiniteLengthCategoriesPartVI §§1.1, 1.2, 2.5, 2.7, 3.9, 3.10 and 4.11–4.14.
- **Temperatures.** Bit = ★(Bool) with off and on. For an internally finite I, a temperature on I is an internal map I →ᵢ ℝˢ; 0 is the zero temperature; for an internal subset s of I and c ∈ ℝˢ, 1_s^c is c on s and 0 elsewhere, and 1_s = 1_s^1. For an internal permutation g of I, spin(g, v)_i = v_(g⁻¹(i)), so that spin(g, 1_s) = 1_(g(s)). Witness: for I = {1, 2, 3}, g the cycle 1 ↦ 2 ↦ 3 ↦ 1 and v = 1_({1}), spin(g, v) = 1_({2}); the other convention v_(g(i)) would give 1_({3}). sew(g), the permutation of packets that moves the bit at u to g(u), moves the same way, which is why (cov) in 2.6(a) pairs spin(g, v) with relay(sew g).
- **Constants.** They are fixed elements and scales of HyperfiniteLengthCategoriesPartII §5.14; Q_i and Slack_i are read in ℕˢ where a count is meant.

  | Constant | Value | Where it acts |
  | --- | --- | --- |
  | ledgerD | QS_510000000 | control scale of equipment; stacks are taken over types small at ledgerD |
  | iterCap | Slack_680000000 | depth of completeness in equipment; length of iteration in Writes |
  | accuracy | QS_503000000 | scale of the certificates of an output |
  | certRadius | Q_508000000 | box radius of those certificates |
  | lanes | Slack_690000000 | number of slots of a lane |
  | locPrice | QS_100 | least scale of the located cube and of flag transfer |
  | locTier | QS_509999900 | greatest such scale; size bound in Produces |
  | rowCap | Slack_695000000 | bound on the rows of a located cube |
  | precision | QS_502900000 | scale of concerts and books |
  | receipt | SlackS_600000000 | scale through which forwarded lengths agree |

  Layer 3 adds step = 1/Q_508500000, halfGrid = Q_508000000·Q_508500000, limit = Q_502950000, count = 2·Q_502950000·Q_508500000 and price = Q_502925000. The comparisons use four facts of HyperfiniteLengthCategoriesPartII §5.14, written (C1)–(C4) here, clause (b)–(c) of that section for (C1) and clause (d) for the others: (C1) for i < j, Q_j exceeds every standard power of Q_i, so QS_i < QS_j; (C2) every Slack_i exceeds every standard power of Q_509999999; (C3) for i < j, Slack_i exceeds every standard power of Slack_j; (C4) Cloud_i = exp(Slack_i) exceeds every power of every Q_j and, for i > 0, lies below the horizon, so an internally finite type of internal cardinality at most Cloud_i is testable (with HyperfiniteLengthCategoriesPartII §§1.2(e) and 2.7(d)); and log 2 ≤ 1, its clause (a). Witness of the order: locPrice < precision < accuracy < locTier by (C1), as 100 < 502900000 < 503000000 < 509999900; locTier < receipt by (C2), as Slack_600000000 exceeds every power of Q_509999999 ≥ Q_509999900; and receipt < ledgerD by (C3) at i = 0, as Slack_0 = Q_510000000 (clause (d) of HyperfiniteLengthCategoriesPartII §5.14) exceeds every power of Slack_600000000.
- **Words with two meanings.** Each object below has its own name in prose. A *precision* s of a length category (HyperfiniteLengthCategoriesPartIII §1.1, "elements at a precision s") is not the constant precision. The *rounding of a flag* round(X, p) by a pick (3.10(c)) is not the *key rounding* of a temperature, written round(v) (3.11(b)). The constant lanes counts the slots of a lane (HyperfiniteLengthCategoriesPartVI §4.13(e)). The *fine* of a sheet, fine(X) (3.12(a)), is not "s fine at d" (3.10(c)) nor the fine point of a flag (HyperfiniteLengthCategoriesPartVI §3.10). The *step relation* of a located cube (2.7(a)) is not the *step flag* steps(s, v) of 3.10(b). The real function tail(σ, a) of 1.2 is not the hinge statistic tail(X, Y, a) of two flags; 2.6(a) compares them. The leakage D(U, V) is not the control scale D of 2.3(b). line(a, r, n) and mesh(a, b, d) of 3.10(d) are grains, not the line measure line(a, b) and the testable mesh of HyperfiniteLengthCategoriesPartIV §2.5 and HyperfiniteLengthCategoriesPartII §3.9; the constant receipt is not a receipt of HyperfiniteLengthCategoriesPartVI §3.8.
- **Legality and junk values.** Families are legal and averages are over testable nonempty types unless a sentence says otherwise. Division in R_G is total with x/0 = 0, so a statement that divides by dim V assumes dim V > 0 where it matters. decode(u) is 0 for an illegal table u (3.11(c)), and fine(X) is 0 for an illegal sheet X (3.12(a)); the statements that need legality say so.
- **Statuses and the collection's proofs.** Every section carries a status. *T1*: the route written is complete from Mathlib, Tau Ceti, the cited sections of the named roadmaps and earlier sections. *Definitions*: the section only defines. 2.8 is *stated here*: its proof is a section of a later part (Downstream consumers). A statement with a declaration and a closed term in the collection's Lean development (OAI26lib, folder lean/OAI/NumberTheory at commit 25d68c0) is "proved in the collection's Lean development"; its files and declarations are named at the section, in plain type, as the library's names and not as Lean names of this roadmap, with ER = EllipticRank, RC = RankCircuits, X = ER/XTR and M = X/Music. The collection's Lean closes every comparison of constants by one tactic; the routes here write out each comparison and name the fact (C1)–(C4) it uses. The values and the scaled exponential bound of 1.2(d), the clause 2.3(d) and the Checks are written here and are not the collection's, and neither are the statements of StandardDistributions §1.13 and StochasticOrders §4.6 that this roadmap uses. OAI26TSF (M2) and OAI26BSD (M1) are cited by printed number and page and are compared, never used. All three texts are machine-written and unrefereed.
- **Universe levels.** The collection's index types are internal types of universe level 0 (OAI26lib, X/Cert.lean, X/Output.lean and ER/Desk/Concert.lean), and the statements here are made at that level.
- **Formal statements.** The headlines are about length categories at a scale, flags, legal families and residue fields, whose carriers are planned in HyperfiniteLengthCategories and its Parts II–VI and are in neither pinned library. `Suggested.lean` states against the pinned Mathlib the one headline that lives over ℝ, the Gaussian hinge moments: it defines the real functions owe and tail of 1.2 on Mathlib's `ProbabilityTheory.gaussianReal`, as `gaussOwe` and `gaussTail`, and states the real clauses of 1.2(d): the bounds `gaussHinge_bounds`, the Lipschitz estimates `gaussHinge_lipschitz`, the homogeneity `gaussHinge_homogeneous`, the exponential bound `gaussTail_le_exp`, the values `gaussHinge_zero_right` and the scaled exponential bound `gaussTail_neg_le`. These real functions are the Gaussian case, at p = 1 and 2, of the hinge moments of StandardDistributions §1.13; the file defines them itself and imports no module of another roadmap. Its module docstring names as not statable at the pins the extraction theorem (2.8), the stackable test (2.9(e) and 3.14(e)) and the other statements of Layers 1–3, with the carriers they need.

## Layer 1: Powers and matrices over hyperfinite index types; Gaussian hinge moments

This layer builds the two tools the statements and the proof share: the calculus of powers X^I and of matrices of maps between hyperfinite products, with disjoint unions and repetitions of index types; and the hinge moments of a standard Gaussian, transferred to ℝˢ and read in the residue field of a scale.

### 1.1 Powers, disjoint unions and repetitions of index types; matrices of maps

Let C be a length category at G and I, J, K internal types small at G.

(a) *Powers.* For an object X, X^I is the hyperfinite product of the constant family X over I; for U ∈ Sub X, U^I is the product subobject Π_i U; for a map f : X → Y, f^I = block(i ↦ f) : X^I → Y^I. Prove: eval_i(f^I x) = f(eval_i x) and f^I∘single_i = single_i∘f; (g∘f)^I = g^I∘f^I and id^I = id; 0^I = 0, (f + g)^I = f^I + g^I, (f − g)^I = f^I − g^I and (−f)^I = −(f^I); (f^I)⁻¹(V^I) = (f⁻¹V)^I and f^I(U^I) = f(U)^I; ker f^I = (ker f)^I and range f^I = (range f)^I.

(b) *Matrices of maps.* For legal families of objects A over I and B over J and maps m(j, i) : A_i → B_j, matrix(m) = Π_j copi(i ↦ m(j, i)) : ΠA → ΠB, and for f : ΠA → ΠB its entries are entry(f)(j, i) = eval_j∘f∘single_i. Prove, for legal A, B and m:
- eval_j(matrix(m) x) = Σ_i m(j, i)(eval_i x) for every element x at a precision s such that I is small at s.q, and eval_j(matrix(m)(single_i x)) = m(j, i)x;
- entry(matrix m) = m and matrix(entry f) = f; entry is additive; entry(id)(i, i) = id and entry(id)(i′, i) = 0 for i′ ≠ i; two maps with the same entries are equal;
- entry(g∘f)(k, i) = Σ_j entry(g)(k, j)∘entry(f)(j, i), hence matrix(n)∘matrix(m) = matrix((k, i) ↦ Σ_j n(k, j)∘m(j, i));
- with powers and blocks: entry(g^J∘f)(j, i) = g∘entry(f)(j, i), entry(g∘f^I)(j, i) = entry(g)(j, i)∘f, entry(f^I)(i′, i) is f for i′ = i and 0 otherwise, entry(block(g)∘f)(j, i) = g_j∘entry(f)(j, i) and entry(g∘block(f))(j, i) = entry(g)(j, i)∘f_i.

(c) *Disjoint unions and repetitions.* I ⊔ J = ★(I ⊕ J) has the internal injections left and right, the internal case map elim and the case definition fork(l, r), legal in all arguments. Every element is left(i) or right(j); I ⊔ J is internally finite, respectively small at G, when I and J are; |I ⊔ J|ₕ = |I|ₕ + |J|ₕ; and Σ_(I⊔J) f = Σ_I f∘left + Σ_J f∘right for legal f with values in R_G. For an internal k : I →ᵢ ℕˢ, the repetition type Reps(k) = ★(Σ_i [k(i)]) comes with the internal map index : Reps(k) → I. It is internally finite when I is, and small at G when I is small at G and every k(i) is G-moderate. For internal a : I →ᵢ ℝˢ, hsum_p a(index p) = hsum_i k(i)·a(i), hsum the hyperfinite sum in ℝˢ (HyperfiniteLengthCategoriesPartII §4.10(b)); and if every k(i) is G-moderate, Σ_p f(index p) = Σ_i res(k(i))·f(i) for legal f : I → R_G.

(d) *Isomorphisms of powers.* Each of the following is a legal isomorphism, with the evaluation formulas its description gives: X^(I⊔J) ≅ X^I × X^J; X^(I×J) ≅ (X^J)^I; X^(Σ_i J_i) ≅ Π_i X^(J_i) for an internal family of types J_i small at G; (X × Y)^I ≅ X^I × Y^I; X^I ≅ X^J along an internal bijection e : I → J, whose j-th component is the e⁻¹(j)-th component, compatibly with inverses and composites of bijections; the exchange (X^I)^J ≅ (X^J)^I, inverse to the exchange back; and X^pt ≅ X for pt = ★(Unit), given by evaluation, with the diagonal as inverse.

*Proof route.* Maps into a product are equal when their components are, and maps out of a product are equal when their composites with every single_i are (HyperfiniteLengthCategoriesPartIII §§4.15(c) and 4.16(c)). (a) and (b) follow componentwise from the identities of blocks (HyperfiniteLengthCategoriesPartIII §4.15(c): eval_i∘block g = g_i∘eval_i, preimages, images, kernels and ranges of blocks) and the laws of Σ and copi (HyperfiniteLengthCategoriesPartIII §4.16(b)–(c): copi(f)∘single_i = f_i, copi(i ↦ h∘single_i) = h, Σ_i single_i∘eval_i = id for legal A); for the composite, insert Σ_j single_j∘eval_j = id between g and f. (c) Transfer (HyperfiniteLengthCategories §2.5) of the finite facts on sum and sigma types: cardinality, Mathlib `Fintype.sum_sum_type` and `Finset.sum_sigma`, applied to internal approximations of the legal integrands (HyperfiniteLengthCategoriesPartII §§4.11(d) and 4.12(b)). For the residue sum over Reps(k), which is defined because Reps(k) is then small, res(k(i))·f(i) and k(i)·a(i), with a an internal approximation of f, differ by a G-tiny amount for each i, k(i) being G-moderate (HyperfiniteLengthCategoriesPartII §§1.2(d) and 2.6(b)); a legal family of G-tiny values on a testable type has one G-tiny bound (HyperfiniteLengthCategoriesPartII §3.8(d)), and |I|ₕ is G-moderate, so the sums differ by a G-tiny amount. Smallness of Reps(k): its internal cardinality is hsum_i k(i), at most |I|ₕ·max_i k(i), and the maximum is G-moderate (HyperfiniteLengthCategoriesPartII §§3.8(c) and 4.12(a)). (d) Each map has an inverse built from eval, single and Π, and both composites are the identity componentwise; so each is bijective, an isomorphism (HyperfiniteLengthCategoriesPartIII §3.13(b)–(c)). The internal bijections of the fifth item are those of HyperfiniteLengthCategoriesPartII §5.14(f).

*Needs:* the sections of HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII that the Dependencies of this layer list for this section; Mathlib `Fintype.sum_sum_type`, `Finset.sum_sigma`.

**Checks.**

- *A one-point index.* For I = pt, X^pt ≅ X by (d), and a matrix over pt × pt has the single entry m(∗, ∗), with matrix(m) = single∘m∘eval; the composition rule of (b) is then composition of maps.
- *The empty index.* For I empty, X^I is the product over the empty type, whose only subobject is ⊥ = ⊤ (HyperfiniteLengthCategoriesPartIII §4.15, Checks); every map into or out of it is 0, and the sums Σ_j of (b) over an empty J are 0, so matrix(n)∘matrix(m) = 0 when the middle index is empty, as it must be.
- *Repetitions.* For k ≡ 0, Reps(k) is empty and both sides of the sum formula of (c) are 0; for k ≡ 1, index is an internal bijection Reps(k) → I and the formula reads Σ_p f(index p) = Σ_i f(i); for I = {i₀} and k(i₀) = 3, Σ_p f(index p) = res(3)·f(i₀) = 3f(i₀).
- *The counts must be moderate for the residue sum.* At the least scale ⊥, where moderate means finite (HyperfiniteLengthCategoriesPartII §1.2, Checks), take I = pt and k(∗) = idx, which exceeds every standard natural number (HyperfiniteLengthCategories §3.6(e)). Reps(k) has internal cardinality idx, so it is internally finite but not small at ⊥, and the residue sum over it is not defined (residue sums are taken over light sets and small types, HyperfiniteLengthCategoriesPartII §4.12(b)); the right side is res(idx)·f(∗) = 0, res sending elements that are not moderate to 0 (HyperfiniteLengthCategoriesPartII §2.6(b)). The hyperfinite identity still holds and reads hsum_p a(index p) = idx·a(∗).
- *Order of the entries.* entry(f)(j, i) runs from A_i to B_j, so the composite rule puts entry(g)(k, j) on the left and sums over the column index of g and the row index of f. Take an object X of C with dim X > 0, so that id_X ≠ 0 (its range ⊤ is not ⊥, the range of 0, as dim ⊤ = dim X > 0, HyperfiniteLengthCategoriesPartIII §3.9(c)), I = J = K = {1, 2}, all objects X, and f = matrix(m), g = matrix(n) with m(1, 2) = n(2, 1) = id_X and every other entry 0, that is f = [[0, id], [0, 0]] and g = [[0, 0], [id, 0]] (rows indexed first): the rule gives entry(g∘f) = [[0, 0], [0, id]], while summing entry(f)(k, j)∘entry(g)(j, i), the rule with the roles of f and g exchanged, would give [[id, 0], [0, 0]], the entries of f∘g. Reversing only the order of the two factors in each term, Σ_j entry(f)(j, i)∘entry(g)(k, j), changes nothing here, 0 and id_X commuting: it gives [[0, 0], [0, id]] again.

Comparison: (a), (b) and (d) are, for hyperfinite products of a length category and legal families, the calculus of matrices of maps between finite biproducts. matrix and entry are the counterparts of Mathlib's `CategoryTheory.Limits.biproduct.matrix` and `CategoryTheory.Limits.biproduct.components` (finite index types, a category with zero morphisms and finite biproducts), and entry(matrix m) = m and matrix(entry f) = f those of `CategoryTheory.Limits.biproduct.matrix_components` and `CategoryTheory.Limits.biproduct.components_matrix`. No statement of Mathlib applies: the index types are internal and the laws hold for legal families.

Status: T1. Locator: OAI26lib, ER/HX/Matrix.lean (pow, Sub.pow, the map pow, eval_pow, pow_single, pow_comp, pow_id, pow_zero, pow_add, pow_neg, pow_sub, pow_preimage, pow_image, pow_ker, pow_range, matrix, entry, eval_matrix, eval_matrix_single, entry_zero, entry_add, entry_id_self, entry_id_of_ne, entry_ext, entry_matrix, matrix_entry, entry_comp, matrix_comp, entry_pow_comp, entry_comp_pow, entry_pow, entry_block_comp, entry_comp_block); RC/Harp/Arity.lean (UnionObj, left, right, elim, cases, sum, Reps, Reps.index, small_reps, hsum_reps, sum_reps); ER/HX/Biprod.lean (fork, powSum, powProd, powSigma, prodPow, repow, powSwap, powUnit, with their evaluation lemmas); proved in the collection's Lean development.

### 1.2 Gaussian hinge moments and their residues at a scale

Let γ be Mathlib's `ProbabilityTheory.gaussianReal` 0 1, the standard Gaussian. For σ, a ∈ ℝ define the real functions owe(σ, a) = ∫max(σx + a, 0) dγ(x) and tail(σ, a) = (∫max(σx + a, 0)² dγ(x))^(1/2), written `gaussOwe` and `gaussTail`: the hinge moments of order 1 and 2 of a standard Gaussian, the case p = 1, 2 and X of law γ of StandardDistributions §1.13. Their transfers to ℝˢ are howe = ★owe and htail = ★tail. For a scale g and σ, a ∈ R_g, rowe(σ, a) = res howe(val σ, val a) and rtail(σ, a) = res htail(val σ, val a).

(a) For σ, a, τ, b ∈ ℝˢ and t ≥ 0: 0 ≤ howe(σ, a) ≤ htail(σ, a) ≤ |σ| + |a|; |htail(σ, a) − htail(τ, b)| ≤ |σ − τ| + |a − b|; htail(tσ, ta) = t·htail(σ, a); htail(0, a) = max(a, 0); the last three hold for howe as well; and htail(σ, a) ≤ exp(a + σ²).

(b) val rtail(σ, a) − htail(val σ, val a) is g-tiny; for g-moderate σ, a ∈ ℝˢ, res htail(σ, a) = rtail(res σ, res a); rtail is legal; the same holds for rowe and howe; and (a), without the exponential bound, holds in R_g for rowe and rtail.

(c) For b > 0 in ℝˢ, σ ≼ b, a ≥ 0 and b ≺ a: htail(σ, −a) ≺ b. For b > 0 in ℝˢ, σ, a ∈ R_g with val σ ≼ b, a ≥ 0 and b ≺ val a: val rtail(σ, −a) ≺ b.

(d) Over ℝ, for σ, a, τ, b ∈ ℝ and t ≥ 0:
- owe and tail satisfy the real form of every clause of (a): 0 ≤ owe(σ, a) ≤ tail(σ, a) ≤ |σ| + |a| (`gaussHinge_bounds`); |tail(σ, a) − tail(τ, b)| ≤ |σ − τ| + |a − b| and |owe(σ, a) − owe(τ, b)| ≤ |σ − τ| + |a − b| (`gaussHinge_lipschitz`); tail(tσ, ta) = t·tail(σ, a) and owe(tσ, ta) = t·owe(σ, a) (`gaussHinge_homogeneous`); tail(0, a) = owe(0, a) = max(a, 0); and tail(σ, a) ≤ exp(a + σ²) (`gaussTail_le_exp`);
- owe(σ, 0) = |σ|/√(2π) and tail(σ, 0)² = σ²/2 (`gaussHinge_zero_right`);
- for b > 0 and every real a, tail(σ, −a) ≤ b·exp(−a/b + (σ/b)²) (`gaussTail_neg_le`).

*Proof route.* (a) Transfer (HyperfiniteLengthCategories §2.5) of the real form of (d). (b) htail is 1-Lipschitz, so it sends g-moderate arguments to g-moderate values and =ₐ_g-close arguments to =ₐ_g-close values; then the laws of res (HyperfiniteLengthCategoriesPartII §§2.6(a)–(b)) and the legal maps of R_g, a function of two variables being legal when a legal hyperreal function represents it on moderate arguments (HyperfiniteLengthCategoriesPartII §2.7(c)). (d) The real form of (a) is StandardDistributions §1.13 for X of law γ at p = 1 and 2, where ‖X‖₁ = √(2/π) ≤ 1, ‖X‖₂ = 1 and E e^(2σX) = e^(2σ²), together with its value at σ = 0. The values: max(x, 0) = (x + |x|)/2 with ∫x dγ = 0 (`ProbabilityTheory.integral_id_gaussianReal`) and ∫|x| dγ = √(2/π) (`TauCeti.Probability.integral_abs_gaussianReal` at v = 1), then homogeneity; max(x, 0)² = (x² + x|x|)/2 with ∫x² dγ = 1 (`ProbabilityTheory.variance_id_gaussianReal`) and ∫x|x| dγ = 0, γ being invariant under x ↦ −x (`ProbabilityTheory.gaussianReal_map_neg`). The bound: homogeneity at t = 1/b gives tail(σ, −a) = b·tail(σ/b, −a/b), and the exponential bound gives tail(σ/b, −a/b) ≤ exp(−a/b + (σ/b)²). (c) By the transfer of (d), htail(σ, −a)/b ≤ e^x with x = −a/b + (σ/b)²; here a/b is infinite and σ/b finite, so −x is positive and infinite; e^x(1 − x) ≤ e^x·e^(−x) = 1 (Mathlib `Real.add_one_le_exp` at −x), so e^x ≤ 1/(1 − x) is infinitesimal. For rtail: if b is g-tiny, then val σ ≼ b makes val σ g-tiny, so σ = 0 (HyperfiniteLengthCategoriesPartII §2.6(a)) and htail(0, −val a) = max(−val a, 0) = 0, so rtail(σ, −a) = 0 ≺ b; otherwise the g-tiny error of (b) is ≺ b, and so is htail(val σ, −val a) by the first claim.

*Needs:* StandardDistributions §1.13; Mathlib `ProbabilityTheory.gaussianReal`, `ProbabilityTheory.integral_id_gaussianReal`, `ProbabilityTheory.variance_id_gaussianReal`, `ProbabilityTheory.gaussianReal_map_neg`, `Real.add_one_le_exp`; Tau Ceti `TauCeti.Probability.integral_abs_gaussianReal`; the sections of HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII that the Dependencies of this layer list for this section.

**Checks.**

- *Values at σ = 1, a = 0.* owe(1, 0) = 1/√(2π) ≈ 0.39894, the stop-loss value of N(0, 1) at 0 of StochasticOrders §4.5 (Checks), and tail(1, 0) = 1/√2 ≈ 0.70711, so owe ≤ tail ≤ |σ| + |a| = 1 reads 0.39894 ≤ 0.70711 ≤ 1, and the exponential bound reads 0.70711 ≤ e ≈ 2.71828.
- *A computed tail.* tail(1, −1)² = ∫_1^∞ (x − 1)² dγ = 2Φ̄(1) − φ(1) ≈ 0.317311 − 0.241971 = 0.075340, so tail(1, −1) ≈ 0.27448, with Φ̄ the Gaussian survival function and φ the density.
- *b ≺ a is needed in (c).* With σ = b and a = b, htail(b, −b) = b·tail(1, −1) ≈ 0.27448·b by homogeneity, which is not ≺ b: the conclusion of (c) fails when a/b is finite.
- *The square root is part of the definition.* Without it, the second moment s(σ, a) = tail(σ, a)² has s(2σ, 2a) = 4s(σ, a), so it is not positively homogeneous of degree 1, and s(0, a) = max(a, 0)² differs from max(a, 0) at a = 2.
- *The scaled exponential bound at σ = 0.* It reads max(−a, 0) ≤ b·e^(−a/b): for a ≥ 0 the left side is 0 (at a = 0, tail(0, 0) = 0 ≤ b); for a < 0 it is −a, and e^y ≥ 1 + y gives b·e^(−a/b) ≥ b − a > −a. At a = −1, b = 1 it reads 1 ≤ e ≈ 2.71828; the bound needs no sign condition on a.

Comparison: the real functions are OAI26lib's owe and tail. HyperfiniteLengthCategoriesPartVI §2.7 has hinge functionals owe(X, Y, a) and tail(X, Y, a) of two points of an arena, a different object; 2.6(a) compares the two.

Status: T1; in 1.2(d) the values and the scaled exponential bound are written here, and its first clause, the real form of (a), is proved in the collection's Lean development (RC/Leaf/Normal.lean). Locator: OAI26lib, RC/Leaf/Normal.lean (owe, tail, owe_nonneg, tail_nonneg, tail_sq, owe_zero, tail_zero, owe_le_tail, owe_add, tail_add, tail_le, owe_le, tail_lip, tail_mono, owe_lip, owe_mono, owe_scale, tail_scale, tail_exp) and RC/Leaf/NormalResidue.lean (howe, howe_bounds, howe_lip, howe_scale, howe_zero, rowe, val_rowe, res_owe, legal_rowe, rowe_nonneg, rowe_le, rowe_lip, rowe_scale, rowe_zero, htail, htail_bounds, htail_lip, htail_scale, htail_zero, rtail, val_rtail, res_tail, legal_rtail, rtail_nonneg, rtail_le, rtail_lip, rtail_scale, rtail_zero, howe_le_tail, rowe_le_tail, htail_exp, htail_ui, rtail_ui); (a)–(c) proved in the collection's Lean development.

### Examples

The powers O^I of an object over types small at ledgerD, the matrix of the inclusions of a family of subobjects, and the exchange (O^I)^J ≅ (O^J)^I, which 2.4 uses for powers of stacks. The values owe(1, 0) ≈ 0.39894, tail(1, 0) ≈ 0.70711 and tail(1, −1) ≈ 0.27448.

### Dependencies

1.1 uses HyperfiniteLengthCategories §§2.4, 2.5, 3.6, 3.7, 3.8, 4.10 and 4.11, HyperfiniteLengthCategoriesPartII §§1.2, 2.6, 2.7, 3.8, 4.10, 4.11, 4.12 and 5.14, and HyperfiniteLengthCategoriesPartIII §§1.1, 2.4, 3.9, 3.10, 3.12, 3.13, 4.15 and 4.16, with Mathlib's finite sums; 1.2 uses StandardDistributions §1.13, HyperfiniteLengthCategories §§2.5 and 3.7 and HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6 and 2.7, with Mathlib's and Tau Ceti's Gaussian moments. Neither section uses the other.

## Layer 2: The statements: vertical arrows, recipients, ray certificates, the extraction theorem and the stackable test

This layer is the roadmap's contract. It defines bands and vertical arrows between length categories at two scales, stacks, recipients, equipment and the absence of a port, ray certificates and outputs, the statements of the two halves of the extraction theorem, templates, concerts and reading, and states the extraction theorem (2.8) and the stackable test (2.9(e)).

### 2.3 Bands, vertical arrows and windows

Let D, G, H be scales, C a length category at G (the coarse side), E one at H (the actual side), O an object of C and V an object of E. The sectors of V (HyperfiniteLengthCategoriesPartVI §4.14) are ordered componentwise.

(a) *Bands.* A band at G on V is a legal map slack from the sectors of V to R_H, with two sectors south ≤ north, such that: for every sector a, val min(slack(a), 0) is G-tiny; slack is submodular on the bounded lattice of sectors, slack(a ⊓ b) + slack(a ⊔ b) ≤ slack(a) + slack(b) for all sectors a, b (the inequality of Tau Ceti's `TauCeti.IsSubmodular`); and val slack(south) and val slack(north) are G-tiny. A sector a is *tight* if south ≤ a ≤ north and val slack(a) is G-tiny.

(b) *Vertical arrows.* A vertical arrow from V to O at the control scale D is a band at G on V with:
- D ≤ G ≤ H;
- a map pass from the sectors of V to Sub O such that i ↦ pass(x_i) is legal for every legal family x of tight sectors over a testable type; pass(a ⊓ b) = pass(a) ⊓ pass(b) and pass(a ⊔ b) = pass(a) ⊔ pass(b) for tight a, b; and every legal family y of subobjects of O over a testable type is (pass(x_i))_i for some legal family x of tight sectors;
- a unit, an element unit > 0 of R_H, with val(D(north.lo, south.hi)/unit) D-moderate;
- the width bound: for tight a ≤ b, max(0, val(dim pass(b) − dim pass(a)) − val(D(b.lo, a.hi)/unit)) is G-tiny.

Here D(b.lo, a.hi) = dim obj(through(a, b)) (HyperfiniteLengthCategoriesPartVI §4.14(a)) is the actual length of the interval from a to b; the leakage D(·, ·) and the control scale D are different objects.

(c) *Windows.* A window w of a vertical arrow v consists of tight sectors L ≤ L′ with val(dim pass(L′) − dim pass(L)) not D-tiny. Its object obj(w) = obj(through(L, L′)) is an object of E. A subobject x of obj(w) is *live* if some tight a with L ≤ a ≤ L′ has a.lo ⊔ L.hi = up(x), up taken for the sector through(L, L′); live_w is this predicate on Sub obj(w).

(d) *Tight sectors form a sublattice.* For a band, south and north are tight, and a ⊓ b and a ⊔ b are tight whenever a and b are.

*Proof route.* (d) south ≤ a ⊓ b ≤ a ⊔ b ≤ north. By submodularity, val slack(a ⊔ b) ≤ val slack(a) + val slack(b) − val slack(a ⊓ b), and val slack(a ⊓ b) ≥ val min(slack(a ⊓ b), 0), which is G-tiny; so val slack(a ⊔ b) is at most a G-tiny element, and at least the G-tiny val min(slack(a ⊔ b), 0); hence it is G-tiny. The same argument with a ⊓ b and a ⊔ b exchanged. Sums and differences of G-tiny elements are G-tiny (HyperfiniteLengthCategoriesPartII §1.2(d)), and val is additive and monotone (HyperfiniteLengthCategoriesPartII §2.6(a)).

*Needs:* the sections of HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII and HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

**Checks.**

- *The identity arrow.* Let D ≤ G = H, E = C and V = O with val dim O D-moderate. Put slack(a) = dim a.hi − dim a.lo, south = (⊥, ⊥) and north = (⊤, ⊤). slack ≥ 0, and slack(a ⊓ b) + slack(a ⊔ b) = slack(a) + slack(b) by modularity of dim, so slack is a band; the tight sectors are the sectors (u, u), since an element of R_H with G-tiny value is 0 at G = H (HyperfiniteLengthCategoriesPartII §2.6(a)). With pass(a) = a.lo, so that pass(u, u) = u, and unit = 1, the width bound for (u, u) ≤ (w, w) is an equality: dim w − dim u = D(w, u). The windows are the pairs with val(dim w − dim u) not D-tiny, with object w/u, and every subobject of w/u is live. Equipment (2.5(b)) asks G < H, so this arrow never equips O.
- *The width bound uses the lower ends.* In the same setting, with slack ≡ 0 (so every sector is tight) and pass(a) = a.hi, the pair a = (⊥, ⊥) ≤ b = (⊥, ⊤) has dim pass(b) − dim pass(a) = dim V while D(b.lo, a.hi) = D(⊥, ⊥) = 0: the width bound fails whenever val dim V is not G-tiny. The actual length of the interval from a to b is measured from a.hi up to b.lo.
- *Submodularity is what makes (d) true.* In an object V of dimension 3 with two distinct lines U, W inside a plane P, take a = (⊥, U) and b = (⊥, W), so that a ⊓ b = (⊥, ⊥) and a ⊔ b = (⊥, P). Let slack be 1 at (⊥, P) and 0 at every other sector, with south = a ⊓ b and north = (⊤, ⊤), a sector above a ⊔ b at which slack is 0. Then val min(slack, 0) = 0 everywhere and slack(south) = slack(north) = 0, so every condition of (a) except submodularity holds, and submodularity fails, for instance at (a, b), as 0 + 1 ≤ 0 + 0 is false; a and b are tight, and a ⊔ b is not.

Comparison: OAI26TSF Example 13.7 (p. 351) treats the identity arrow, with the diagonal cuts as its tight cuts, as the first Check does. OAI26TSF Theorem 13.5 (p. 350), with its difference (4): for each number of copies from one through e_0.1 the manuscript designates tight cuts of a summed arrow, closed under meets and joins, maps them onto the coarse cuts and bounds the actual length of the image of each interval from below by the interval's coarse length, its flux. Here the slack is submodular, tight sectors lie between south and north with tiny slack, pass is defined on sectors, widths are compared through a unit, and equipment asks for an arrow into every power O^I with I small at ledgerD and G (2.5(b)).

Status: definitions; (d) T1, written here. Locator: OAI26lib, X/Vertical.lean (Band, Band.Tight, Vertical, Window, Window.obj, Window.Live).

### 2.4 Stacks

For objects O, W of C, W is a *stack* of O if obj(s) ≅ W for some internal type I small at ledgerD and at G and some sector s of O^I.

(a) For an injective map f : W → V, the sector (⊥, range f) of V has object isomorphic to W; for a surjective map f : V → W, the sector (ker f, ⊤) has object isomorphic to W. For a sector s of V, the quotient map from the object s.hi (HyperfiniteLengthCategoriesPartIII §3.14(a)) onto obj(s) is surjective and legal in s.

(b) O is a stack of O. If W is a stack of O, then so are: every object with an injective map into W; every object onto which W maps surjectively; every object isomorphic to W; obj(s) for every sector s of W; W^J for every J small at ledgerD and at G; and Π_j obj(s_j) for every legal family of sectors s_j of W over a type J small at ledgerD and at G.

*Proof route.* (a) The corestriction of f to range f is injective onto an object of dimension rank f = dim W, hence bijective (HyperfiniteLengthCategoriesPartIII §3.13(a)); f induces an injective and surjective map V/ker f → W (HyperfiniteLengthCategoriesPartIII §§3.13(a)–(b) and 3.14(a)). (b) O^pt ≅ O (1.1(d)), and pt is small at every scale. If obj(s) ≅ W and W′ → W is injective, the composite W′ → obj(s) is injective, so by (a) some sector t of obj(s) has obj(t) ≅ W′, and the composite sector of s and t (HyperfiniteLengthCategoriesPartVI §4.14) has object obj(t); surjections likewise; obj(s′) for a sector s′ of W through the inclusion of s′.hi and the quotient onto obj(s′). Powers: (O^I)^J ≅ O^(J×I) (1.1(d)), J × I being small at ledgerD and at G (HyperfiniteLengthCategoriesPartII §4.12(a)); the blocks of the inclusions of s.hi are injective (the kernel of a block is the product of the kernels) and the blocks of the quotient maps are surjective (the range of a block is the product of the ranges) (HyperfiniteLengthCategoriesPartIII §4.15(c)); so obj(s)^J is a subquotient of O^(J×I) and (a) applies twice. Π_j obj(s_j) likewise, from W^J.

*Needs:* §1.1; the sections of HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII and HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

**Checks.**

- *The one-point power.* O is a stack of O through I = pt, the full sector (⊥, ⊤) of O^pt and O^pt ≅ O.
- *Stacks have controlled dimension.* dim obj(s) = dim s.hi − dim s.lo ≤ dim O^I = res(|I|ₕ)·dim O (HyperfiniteLengthCategoriesPartIII §4.17(d)); so for dim O = 1 every stack W of O has val dim W ≤ₐ |I|ₕ with I small at ledgerD, a ledgerD-moderate number. An object of dimension 2·res(|I|ₕ) + 1 is no stack through I.

Status: T1. Locator: OAI26lib, X/BaseSpec.lean (Stack); X/Stack.lean (Sector.of_mono, Sector.of_epi, ksub, proj, proj_surjective, mono, epi, refl, iso, sector, power, sectors); proved in the collection's Lean development.

### 2.5 Recipients, equipment and failed expansion

Let C be a length category at G, E one at H and O an object of C.

(a) A *recipient* on E is a predicate P(W, ok) on pairs of an object W of E and a predicate ok on Sub W.

(b) O is *equipped* for a recipient P if ledgerD ≤ G, G < H, and for every internal type I small at ledgerD and at G there are an object V of E and a vertical arrow v from V to O^I at the control scale ledgerD (2.3(b)) such that V is depth complete at iterCap (GlobalAndLocalRegisters §4.11) and P(obj w, live_w) holds for every window w of v (2.3(c)).

(c) O has *no port* if dim O = 1, the map id + id of O is injective, and there is a clock c at G (SamplingFromExpandingNets §1.1) whose q is moderate at ledgerD with v(ledgerD) ≼_q 1, so that q and v(ledgerD) are equivalent, for which Port(c, O) fails (SamplingFromExpandingNets §1.6(c)): no net with vertices I and seeds J, |I|ₕ = 2^h and |J|ₕ = 2^s, 2^50 ≤ h ≤ q and 2^40·s ≤ h, expands on O at res q.

*Needs:* §§1.1 and 2.3; GlobalAndLocalRegisters §4.11; SamplingFromExpandingNets §§1.1 and 1.6; the sections of HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII that the Dependencies of this layer list for this section.

**Checks.**

- *Injectivity of id + id.* In the finite-dimensional vector spaces over 𝔽₂ with their dimension (the algebraic length category of HyperfiniteLengthCategoriesPartIII §2.22(c), in which maps, their sums and injectivity obey the calculus of HyperfiniteLengthCategoriesPartIII §3.23(a)), id + id = 0 on every object, which is injective only on the zero object: the clause excludes every object on which 2 acts as 0, whatever its dimension.
- *The size of the clock.* The q of a clock is 2^L with 2^(q^10) ≤ horizonN (SamplingFromExpandingNets §1.1), and some such q meets the size condition. With K = 510000000, Q_K = 2^(Qbits_K) and horizonN ≥ exp(Q_K^(57/100000)) (HyperfiniteLengthCategoriesPartII §5.14(b)–(c)), take L = ⌊57·Qbits_K/1100000⌋ and q = 2^L, so that Q_K^(57/1100000)/2 ≤ q ≤ Q_K^(57/1100000). Then q^10·log 2 ≤ Q_K^(57/100000), so 2^(q^10) ≤ horizonN; q ≤ Q_K is moderate at ledgerD, v(ledgerD) being equivalent to Q_K (HyperfiniteLengthCategoriesPartII §5.14(c)); and q^20000 ≥ Q_K^(1140/1100)/2^20000 ≥ Q_K, so v(ledgerD) ≼_q 1. A clock at G with this L exists when 2^(L·g³) is moderate at G for some infinite g ≤ L. q = Q_509999999 does not meet the condition, since v(ledgerD), equivalent to Q_510000000, exceeds every standard power of it by (C1), so v(ledgerD) ≼_q 1 fails.
- *Strictness of G < H.* The identity arrow of 2.3 (Checks), with G = H, satisfies every clause of a vertical arrow but cannot be used in equipment.

Comparison: the failure of Port(c, O) denies, for every net of the port's sizes, the inequality variance ≤ 100·edge energy at res q for flags within [0, 1], an inequality of the form of MetricPoincareInequalities §1.1(a), as SamplingFromExpandingNets §1.6 describes it. OAI26TSF Theorem 13.5 (p. 350) and Definition 13.6 "Comparator rule" (p. 351), with these differences: (1) one fixed family of permutation graphs on bit strings up to length ⌈d^α⌉, seeds of at most H/(log d)^10 bits and one violated graph inequality with additive error d^(−C), where here no net of the port's sizes expands; (2) nonzero integers of e_5-moderate bit length are units on the coarse side and 2 is invertible on the actual side, where here id + id is injective on O and nothing is asked on E; (3) strict categories (OAI26TSF Section 7.3, p. 130) and a coarse object of d-moderate length, where here length categories and dim O = 1; (5) executions of comparators, unary positive primitive relational images, flag-addition gates and slack tables, where here depth completeness at iterCap, flag addition being derived in ExtractionOfGaussianFlagsPartII §2.7(b).

Status: definitions. Locator: OAI26lib, X/BaseSpec.lean (ledgerD, iterCap, Recipient, Equipped); X/Input.lean (NoPort).

### 2.6 Ray certificates and outputs

Let C be a length category at G, V an object of C, I an internally finite internal type, f a scale, r ∈ ℝˢ, n ∈ ℕˢ and m a menu on I. For temperatures v, w on I, σ(v, w) = √(log 2·Σ_(i∈I)(v_i − w_i)²), the hyperfinite sum being the transfer of the finite one.

(a) A *ray certificate* on V at accuracy f, with radius r, n slots and menu m, is a legal family F(v, l) of flags of V, indexed by the temperatures v on I and the lanes l of n slots on I, such that, with res, avg and division taken in R_G:
- (zero) F(0, l) = 0 for every lane l;
- (box) every F(v, l) has box r;
- (law) for temperatures v, w with f-moderate coordinates and f-moderate a ∈ ℝˢ, val(avg_l tail(F(v, l), F(w, l), res a)²/dim V) =ₐ_v(f) htail(σ(v, w), a)²;
- (cov) for a temperature v with f-moderate coordinates and every internal permutation g of I, val(avg_l d(F(spin(g, v), relay(sew g) l), F(v, l))²/dim V) is f-tiny;
- (keep+) for every internal subset s of I and every g ∈ m that preserves s, val(avg_l d(F(1_s, relay(g) l), F(1_s, l))²/dim V) is f-tiny;
- (keep−) the same with 1_s^(−1) in place of 1_s, for every g ∈ m that preserves the complement of s.

(b) For a recipient P on a length category E at any scale, *Output(P)* holds if for every internally finite I with |I|ₕ accuracy-moderate and every menu m on I with log(|m|ₕ + 1) accuracy-moderate there are an object W of E and a predicate ok on Sub W with P(W, ok) and dim W > 0, and a ray certificate on W at accuracy, with radius certRadius, lanes slots and menu m, all of whose flags have all their cuts ok.

(c) σ ≥ 0. Either σ(v, w) = 0, or σ(v, w)² ≤ log 2·|I|ₕ·(v_i − w_i)² for some i. Either σ(v, w)² = σ(v′, w′)², or the two differ by at most log 2·|I|ₕ·|(v_i − w_i)² − (v′_i − w′_i)²| for some i. For a scale A such that |I|ₕ and every v_i, w_i are A-moderate, σ(v, w) is A-moderate; if moreover v_i =ₐ_v(A) v′_i and w_i =ₐ_v(A) w′_i for all i, then σ(v, w) =ₐ_v(A) σ(v′, w′).

(d) If |I|ₕ is accuracy-moderate, the type of lanes of lanes slots on I is testable.

*Proof route.* (c) Transfer (HyperfiniteLengthCategories §2.5): a sum of |I| terms is at most |I| times its largest term, which exists (Mathlib `Finite.exists_max`); the same for the sum of differences. For the last claim, α = v_i − w_i and β = v′_i − w′_i are A-moderate with α − β A-tiny, so |α² − β²| = |α − β|·|α + β| is A-tiny for each i, hence σ² − σ′² is A-tiny (the largest term, times the A-moderate |I|ₕ), and (σ − σ′)² ≤ |σ² − σ′²| since σ, σ′ ≥ 0. (d) A lane is an internal map [lanes] → packets × Bit, packets on I being internal maps I → Bit (HyperfiniteLengthCategoriesPartVI §4.13(e)), so the type of lanes has internal cardinality 2^(lanes·(|I|ₕ + 1)) = exp(lanes·(|I|ₕ + 1)·log 2). With |I|ₕ ≤ Q_503000000^k for a standard k and log 2 ≤ 1, the exponent is at most 2·Slack_690000000·Q_503000000^k ≤ Slack_690000000² by (C2), and Slack_690000000² ≤ Slack_689000000 by (C3); so the cardinality is at most Cloud_689000000, and the type is testable by (C4).

*Needs:* §1.2; StochasticOrders §4.6 (for the Remark); Mathlib `Finite.exists_max`; the sections of HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII, HyperfiniteLengthCategoriesPartIV and HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

**Remark.** For temperatures v, w with f-moderate coordinates: at w = 0, (law) says that the lane-averaged squared hinges of the scores of F(v, ·) against the zero flag are those of a centred Gaussian of variance σ(v, 0)². Since tail(X, Y, 0)² + tail(Y, X, 0)² = d(X, Y)² (HyperfiniteLengthCategoriesPartVI §2.5(d)) and htail(σ, 0)² = σ²/2 (the transfer of 1.2(d)), (law) at a = 0 in both orders gives val(avg_l d(F(v, l), F(w, l))²/dim V) =ₐ_v(f) σ(v, w)². On the line, the squared hinges a ↦ ∫max(x + a, 0)² dμ determine a law with finite second moment (StochasticOrders §4.6 at n = 2); a joint law of two flags, with values in R_G and no measure behind it, is not an instance, which is why (law) asks for every shift a.

**Checks.**

- *Normalisation of σ.* For I = {1, 2}, v = (1, 0) and w = (0, 1), σ(v, w) = √(2·log 2) ≈ 1.17741; for I = {1}, σ(1, 0) = √(log 2) ≈ 0.83255, the constant c = √(log 2) of OAI26TSF Definition 13.3.
- *(law) on the diagonal.* At w = v, σ(v, v) = 0 and the right side is htail(0, a)² = max(a, 0)². In a joint law of a flag with itself, tail(X, X, c)² = max(c, 0)²·dim V at the fine view (HyperfiniteLengthCategoriesPartVI §§1.2(b) and 3.9(d)), so the left side is val max(res a, 0)², which is =ₐ_v(f) max(a, 0)² when dim V > 0 and f ≤ G. So (law) holds on the diagonal for every family in that case. If f > G, an f-moderate a that is not G-moderate has res a = 0, and (law) at v = w = 0 fails; if dim V = 0, the left side is 0 by the convention x/0 = 0 and (law) at a = 1 fails. A ray certificate at f on V therefore needs dim V > 0 and f ≤ G.
- *The zero family is no certificate on a nonempty index set.* For r ≥ 0, F ≡ 0 satisfies (zero), (box), (cov), (keep+) and (keep−), but if I has an element i, at v = 1_({i}), w = 0 and a = 0 the left side of (law) is 0 and the right side is htail(√(log 2), 0)² = (log 2)/2 ≈ 0.34657, not tiny. For I empty the only temperature is 0, so (law) is asked only on the diagonal v = w = 0, and F ≡ 0 is a ray certificate whenever r ≥ 0, dim V > 0 and f ≤ G (previous Check).
- *(c) is sharp in its first clause.* For v = 1_I and w = 0, σ² = log 2·|I|ₕ = log 2·|I|ₕ·(v_i − w_i)² for every i.
- *The count of lanes.* For |I|ₕ = 1 and n slots, a lane is a map [n] → (I → Bit) × Bit, so there are 4ⁿ = 2^(n·(1 + 1)) of them.

Comparison: OAI26TSF Definition 13.3 "Ray certificate" (p. 349), with Definition 13.2 (p. 349); OAI26BSD Definition 3.63 "Ray certificate on a lane" (p. 87) restates it with lists of ⌈d^0.000003⌉ packets. The differences: (7) the manuscript asks the W₂ distance of the score law to the centred Gaussian of standard deviation c|v| (c = √(log 2)) and the flag distance c|v − v′| within f^(−8), where here the squared hinges of every pair (v, w) at every moderate shift are compared through accuracy, with σ(v, w) = c|v − w| and no Wasserstein distance; (8) packets of ⌈Q(1.16)⌉·⌈Q(1.17)⌉ bits, Ω of ⌈d^(3α)⌉ items, coordinates in [−f, f], scores in [−f², f²] on the mesh 2^(−⌈20 log₂ f⌉) with f = Q(4), where here any I of accuracy-moderate size, lanes of Slack_690000000 slots, all temperatures (the moderate ones tested) and box certRadius; (9) permutations of description length at most f on a prefix machine, where here any menu of accuracy-moderate log-size.

Status: definitions; (c), (d) T1. Locator: OAI26lib, X/Cert.lean (Temp, tempZero, indicator, spin, sigma, Cert); X/Output.lean (accuracy, certRadius, lanes, Output); X/Sigma.lean (nn, bound, mild, lip_sq, stable); X/Lanes.lean (laneTest); (c), (d) proved in the collection's Lean development.

### 2.7 The statements of the two halves

Let C be a length category at G, E one at H, O an object of C and P a recipient on E.

(a) *Located cubes.* The step relation LocStep(A, b) holds if and only if A = QS_i and b = Q_(i+2) for a standard i with 100 ≤ i ≤ 509999900. Let D, L, T be scales, steps a relation between scales and hyperreals, W an object of C, U and R internally finite, m a menu on U, and X(S, x) flags of W indexed by the internal subsets S of U and the tapes x ∈ Tape(U, R) (internal maps R → packets on U). The pair (W, X) is a *located cube* for (D, L, T, steps, m) if:
- val dim W is D-moderate and not D-tiny, and X is legal;
- X(S, x) = X(S, y) whenever the tapes x and y agree at every row and every position of S, and X(∅, x) = 0;
- for every S and every g ∈ m pure on S, val(avg_x d(X(S, x), X(S, align(g) x))²/dim W) is T-tiny;
- for every S and every internal permutation p of U, val(avg_x d(X(S, x), X(p(S), align(sew p) x))²/dim W) is T-tiny;
- X is flat at T against dim W (HyperfiniteLengthCategoriesPartVI §4.13(d)), averaging over tapes;
- for every i ∈ U, val(avg_x d(X({i}, x), 0)²/dim W) is not L-tiny;
- for every S, (val(avg_x d(X(S, x), 0)²/dim W))² ≼_v(L) (|S|ₕ + 1)³;
- for every S and all A, b with steps(A, b) and |S|ₕ A-moderate, val(avg_x excess(X(S, x), 0, res b)/dim W) is A-tiny.

(b) *Produces(O)* holds if for every internally finite U with |U|ₕ locTier-moderate and every menu m on U with |m|ₕ locTier-moderate there are a stack W of O (2.4), an internally finite R with |R|ₕ ≤ rowCap and flags X such that (W, X) is a located cube for (ledgerD, locPrice, locTier, LocStep, m).

(c) *Writes(O)* holds if for every stack W of O, every testable I, every n ∈ ℕˢ with n ≤ iterCap, every G-moderate r ∈ ℤˢ with 0 ≤ r, and every legal family of flags F(i, t) of W on [−r, r] (integral flags, HyperfiniteLengthCategoriesPartVI §4.12; i ∈ I, t ∈ ℕˢ), there is a legal family X(i, t) on [−nr, nr] with X(i, 0) = 0 and X(i, t + 1) = X(i, t) + F(i, t) for t < n.

(d) *Flag transfer.* For subobjects of V, apart(a, a′) = dim(a ⊓ a′) + (dim V − dim(a ⊔ a′)), and bad(a, a′, b, b′, c) = apart(a, a′) + apart(b, b′) + (dim V − dim(a′ ⊔ (a ⊓ b′) ⊔ (a ⊓ b ⊓ c))); both are legal. For a type I, flags X_i of V (in C) and Y_i of V′ (in a length category at a scale G′), and a literal α = (i, t) ∈ I × ℝˢ, put lit_X(α) = (X_i)_t, len_X(α) = dim lit_X(α)/dim V and bad_X(α₁, …, α₅) = bad(lit_X α₁, …, lit_X α₅)/dim V. Y is a *flag transfer* of X at a scale T with factor L ∈ ℝˢ if val len_Y(α) ≤ₐ_v(T) L·val len_X(α) for every literal α, and, for all five literals, val bad_X(α₁, …, α₅) T-tiny implies val bad_Y(α₁, …, α₅) T-tiny.

(e) *Carries(O, P)* holds if for every stack W of O with val dim W not ledgerD-tiny, every testable I with |I|ₕ ≤ Cloud_685000000, every ledgerD-moderate r ∈ ℤˢ with 0 ≤ r, and every legal family of flags X_i of W on [−r, r], there are an object V of E, a predicate ok on Sub V with P(V, ok) and dim V > 0, and legal flags Y_i of V on [−r, r], all of whose cuts are ok, such that Y is a flag transfer of X with factor Q_0 at every scale T with locPrice ≤ T ≤ locTier.

(f) *Fields(O, P)* holds if ledgerD ≤ G, G ≤ H, Produces(O), Writes(O) and Carries(O, P).

(g) *Residue integrals at two scales.* Let μ be a slim internal finite-support measure on I of moderate mass at G and at H, f : I → R_G and g : I → R_H legal, and s ∈ ℝˢ moderate at G and at H with mass μ ≼_s 1.
- (i) If L ≼_s 1 and val g(i) ≤ₐ_s L·val f(i) for every i, then val ∫ᴿg dμ ≤ₐ_s L·val ∫ᴿf dμ.
- (ii) If f, g ≥ 0, every val g(i) ≼_s 1, val f(i) ≺_s 1 implies val g(i) ≺_s 1 for each i, and val ∫ᴿf dμ ≺_s 1, then val ∫ᴿg dμ ≺_s 1.

*Proof route for (g).* Take internal approximations a of f and b of g on the support (HyperfiniteLengthCategoriesPartII §4.11(d)); they are =ₐ_s the values, since a G-tiny or H-tiny element is ≺_s 1 when s is moderate at G and at H. (i) b_i ≤ₐ_s L·a_i on the support, so ∫b ≤ₐ_s L·∫a (HyperfiniteLengthCategoriesPartII §4.11(b), with mass μ ≼_s 1), and L times a G-tiny element is ≺_s 1. (ii) Put a′ = max(a, 0) and h = ∫a′ dμ, so h ≺_s 1; let ε > 0 be G-tiny (HyperfiniteLengthCategoriesPartII §3.8(a)) and c = (ε + |h|)^(−1/2). Then 1 ≺_s c, c·h ≤ |h|^(1/2) ≺_s 1, and b_i ≤ₐ_s c·a′_i for every i of the support: if val f(i) ≺_s 1, then b_i ≺_s 1; otherwise a′_i is not ≺_s 1 and c·a′_i exceeds every element ≼_s 1, among them b_i. So ∫b ≤ₐ_s c·h ≺_s 1, and val ∫ᴿg dμ ≥ 0 since g ≥ 0.

*Needs:* §§2.4 and 2.5; the sections of HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII, HyperfiniteLengthCategoriesPartIV and HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

**Checks.**

- *The step relation at its ends.* LocStep(QS_100, Q_102) and LocStep(QS_509999900, Q_509999902) hold; LocStep(QS_99, Q_101) fails, and so does LocStep(QS_100, Q_101), the second index being i + 2.
- *apart and bad in a plane.* For an object of dimension 2 and three lines ℓ₁, ℓ₂, ℓ₃ with pairwise meets ⊥ and joins ⊤: apart(ℓ₁, ℓ₂) = 0 + 2 − 2 = 0 (complements), apart(ℓ₁, ℓ₁) = 1 + 2 − 1 = 2; bad(ℓ₁, ℓ₂, ℓ₁, ℓ₃, ⊤) = 0 + 0 + (2 − dim(ℓ₂ ⊔ ⊥ ⊔ ℓ₁)) = 0, while bad(ℓ₁, ℓ₂, ℓ₁, ℓ₃, ⊥) = 2 − dim ℓ₂ = 1.
- *A flag transfer of itself.* For G′ = G and Y = X, len_Y = len_X and bad_Y = bad_X, so Y is a flag transfer of X at every scale with factor 1.
- *The bound on g in (g)(ii) is needed.* Take s = 2, I = {i₀, i₁}, μ with weight ε at i₀ and 1 at i₁, ε infinitesimal and positive, f(i₀) = 1, f(i₁) = 0, g(i₀) = res(1/ε) in R_H for a scale H at which 1/ε is moderate, and g(i₁) = 0. Then ∫f = ε ≺ 1 and the implication holds at i₁ (both 0) and is empty at i₀, but ∫g = 1 is not ≺ 1: the hypothesis val g(i₀) ≼ 1 is what fails.

Comparison: the two halves are the collection's own; Writes and Carries are proved in ExtractionOfGaussianFlagsPartII §§3.11(b) and 5.26(c), Produces in ExtractionOfGaussianFlagsPartIV §5.19(b) from the raw cube of ExtractionOfGaussianFlagsPartIII §2.17(c), and Fields(O, P) is derived in ExtractionOfGaussianFlagsPartIV §6.20 from equipment and the absence of a port (Downstream consumers). OAI26TSF Section 13.2 (p. 352) outlines the proof of its Theorem 13.5 in five steps, with no statement of the halves.

Status: definitions; (g) T1. Locator: OAI26lib, X/FirstSpec.lean (locPrice, locTier, rowCap, LocStep, Produces, Writes, Carries, Fields); X/Located.lean (Located); X/FlagTransfer.lean; X/Bad.lean; X/Cross.lean (reval_cross, reval_imp); (g) proved in the collection's Lean development.

### 2.8 The extraction theorem for Gaussian flags

**Headline.** For all scales G and H, length categories C at G and E at H (with any signatures), objects O of C and recipients P on E: if O has no port (2.5(c)) and O is equipped for P (2.5(b)), then Output(P) (2.6(b)).

Status: stated here. The collection's Lean development proves it by a closed term that applies the second half to the first: the first half gives Fields(O, P) (2.7(f)) from equipment and the absence of a port, and the second half turns Fields(O, P) into Output(P). The first half is ExtractionOfGaussianFlagsPartIV §6.20, the second half ExtractionOfGaussianFlagsPartVI §5.16(c), and the composition ExtractionOfGaussianFlagsPartVI §5.17 (Downstream consumers).

*Needs:* §§2.5, 2.6 and 2.7.

Comparison: OAI26TSF Theorem 13.5 "Extraction of Gaussian flags" (p. 350), with Definition 13.6 (p. 351) and the proof in Sections 13.2.1–13.2.9 (pp. 352–382). Besides the differences (1)–(5) and (7)–(9) recorded at 2.3, 2.5 and 2.6, there is difference (6): the manuscript produces one ray certificate on the vertical image of some interval whose flux is at least d^(−C) for a standard C, where Output(P) asks a certificate for every index set and menu of the stated sizes on an object satisfying P, the interval being carried by P through windows and live cuts (2.3(c), 2.5(b)).

Locator: OAI26lib, ER/Flux/Solver.lean (Solver, the statement); X/Main.lean (solver, the closed term).

### 2.9 Templates, concerts and the statement of the stackable test

Let C be a length category at G.

(a) A *template* for C consists of a testable internal type N and, for every object V of C, maps emit : (N → Sub V) → (N → Sub V) and penalty : (N → Sub V) → R_G, legal in V and in the table, such that:
- (stack) for an internal type I small at G, a legal family of objects X_i, a legal family of tables u_i : N → Sub X_i and an isomorphism α : Π_i X_i ≅ Y, the table w(t) = α(Π_i u_i(t)) has emit(w)(t) = α(Π_i emit(u_i)(t)) for every t and penalty(w) ≤ Σ_i penalty(u_i);
- (lift) for every recipient P on C with Output(P) there are an object V of C, a predicate ok on Sub V with P(V, ok), and a legal table u with every emit(u)(t) ok and penalty(u) ≤ 0.

(b) A *concert* p is an internally finite internal type I with |I|ₕ precision-moderate, with a menu m on I such that log(|m|ₕ + 1) is precision-moderate. A *book* of p on an object V of a length category at any scale is a ray certificate on V at accuracy precision, with radius certRadius, lanes slots and menu m (2.6(a)).

(c) For V in C, W in a length category at a scale G′, and tables x : N → Sub V and y : N → Sub W over any type N, x *forwards* to y if: x(i) = ⊥ implies y(i) = ⊥; x(i) = ⊤ implies y(i) = ⊤; x(i) ≤ x(j) implies y(i) ≤ y(j); and val(dim(y(i) ⊓ y(j))/dim W) =ₐ_v(receipt) val(dim(x(i) ⊓ x(j))/dim V) for all i, j.

(d) A template t *reads* a concert p if: for every object V of C and every legal table u : N → Sub V with 1 ≤ dim V and penalty(u) ≤ dim V/100, every length category C′ at the scale receipt (with any signature), every object W of C′ with dim W = 1, and every legal y : N → Sub W such that emit(u) forwards to y, there are a book F of p on W and a legal map sel from triples (temperature on I, lane, hyperreal) to N with y(sel(v, l, a)) = F(v, l)_a for all v, l, a.

(e) **Headline: the stackable test.** For every scale G with receipt ≤ G, every length category C at G (with any signature) and every concert p, some template for C reads p. It is proved in 3.14(e).

*Needs:* §§2.5 and 2.6; the sections of HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII and HyperfiniteLengthCategoriesPartIV that the Dependencies of this layer list for this section.

**Checks.**

- *Forwarding rescales to dimension 1.* At i = j the last clause reads val dim y(i) =ₐ_v(receipt) val(dim x(i)/dim V) when dim W = 1: forwarding carries normalised lengths. For two lines u ≠ u′ of a plane V and a line ℓ of a plane W, the tables x = (u, u′) and y = (ℓ, ℓ) agree on the normalised lengths of (u, u) and (u′, u′), both 1/2, but not on the meet of the pair, 0 against 1/2: so y is not forwarded from x.
- *At the scale receipt the order clauses follow from the lengths.* If W lies in a length category at receipt itself, the case reading uses, the left sides of the last clause for (i, j) and for (i, i) are values of elements of R_receipt, and when x(i) ≤ x(j) their right sides coincide; so the two left sides are receipt-close, and two elements of R_receipt with receipt-close values are equal (HyperfiniteLengthCategoriesPartII §2.6(a)); hence dim(y(i) ⊓ y(j)) = dim y(i) and y(i) ≤ y(j), dim being strictly increasing; likewise x(i) = ⊥ gives dim y(i) = 0 and, for dim V > 0 (as reading asks), x(i) = ⊤ gives dim y(i) = dim W; for dim V = 0 the convention x/0 = 0 makes the right side 0 at x(i) = ⊤ as well. At a scale G′ above receipt the lengths only agree up to a receipt-tiny amount and the order clauses are needed.

Comparison: OAI26TSF Theorem 13.17 "Joint selection of interval witnesses" (p. 383) chooses interval witnesses with ray certificates jointly, as one legal family; the manuscript states it, and it has no Lean statement in the collection. Difference (10): only the test is here (low penalty and forwarded emits yield a book), not the selection.

Status: definitions; (e) is T1 through 3.14(e). Locator: OAI26lib, ER/Flux/Template.lean (Template); ER/Desk/Concert.lean (precision, Concert, Concert.Book); ER/Desk/Score.lean (receipt, Forwards, Reads, SheetMusic).

### Examples

The identity arrow of an object to itself at one scale (2.3, Checks), which is a vertical arrow and never gives equipment; the one-point power O^pt ≅ O as the least stack; the zero family as a non-certificate on a nonempty index set; the three lines of a plane for apart and bad; and the trivial flag transfer Y = X.

### Dependencies

2.3 uses HyperfiniteLengthCategories §§2.4, 3.8 and 4.9, HyperfiniteLengthCategoriesPartII §§1.1, 1.2 and 2.6, HyperfiniteLengthCategoriesPartIII §§1.2, 2.4, 2.7, 3.9 and 3.14, and HyperfiniteLengthCategoriesPartVI §4.14; 2.4 uses 1.1, HyperfiniteLengthCategoriesPartII §§2.7 and 4.12, HyperfiniteLengthCategoriesPartIII §§3.12, 3.13, 3.14, 4.15 and 4.17, and HyperfiniteLengthCategoriesPartVI §4.14; 2.5 uses 1.1, 2.3, GlobalAndLocalRegisters §4.11, SamplingFromExpandingNets §§1.1 and 1.6, HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.7 and 5.14, and HyperfiniteLengthCategoriesPartIII §§3.9, 3.12 and 3.13, and, in a Check only, HyperfiniteLengthCategoriesPartIII §§2.22 and 3.23; 2.6 uses 1.2, StochasticOrders §4.6 (for the Remark), HyperfiniteLengthCategories §§2.4, 2.5, 3.6, 3.7, 3.8 and 4.9, HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 4.12 and 5.14, HyperfiniteLengthCategoriesPartIII §§2.4 and 3.9, HyperfiniteLengthCategoriesPartIV §1.2, and HyperfiniteLengthCategoriesPartVI §§2.5, 3.9, 3.10 and 4.13, and, in a Check only, HyperfiniteLengthCategoriesPartVI §1.2; 2.7 uses 2.4, 2.5, HyperfiniteLengthCategoriesPartII §§1.1, 3.8, 4.10, 4.11, 4.12 and 5.14, HyperfiniteLengthCategoriesPartIII §3.9, HyperfiniteLengthCategoriesPartIV §§1.2 and 1.4, and HyperfiniteLengthCategoriesPartVI §§3.10, 4.12 and 4.13; 2.8 uses 2.5, 2.6 and 2.7; 2.9 uses 2.5, 2.6, HyperfiniteLengthCategories §3.8, HyperfiniteLengthCategoriesPartII §§1.2, 2.6 and 4.12, HyperfiniteLengthCategoriesPartIII §§1.2, 2.4, 3.13 and 4.15, and HyperfiniteLengthCategoriesPartIV §1.2.

## Layer 3: Tables of cuts on a fixed grid; the proof of the stackable test

The template that proves the stackable test reads a table of subobjects as a family of flags on one fixed grid, tests the certificate clauses with a penalty, and reads the certificate back from intersection lengths. This layer builds rounding onto a grain, the grid and the encoding of lane families of flags, the penalty and its subadditivity, the stability of squared hinges under small shifts, and the reading of a certificate from a table.

### 3.10 Flags on a grain: cells, step flags, rounding and meshes

Let s be a grain at G (HyperfiniteLengthCategoriesPartIV §1.1).

(a) *Cells.* The cells of s are its points r > lo s, an internal type small at G. For a cell i, right(i) is the point and left(i) the largest point of s below it: lo s ≤ left(i) < right(i) ≤ hi s, both G-moderate, no point of s lies strictly between them, and right is injective. width(i) = right(i) − left(i) and mass(i) = res right(i) − res left(i) = res width(i) ≥ 0, legal. t *lies in* cell i if left(i) < t ≤ right(i); then ceil_s t = right(i), the cell is unique, and cells are ordered as their points; for lo s < t ≤ hi s some cell cellAt(t), legal in t, contains t.

(b) *Integrals, cross and step flags over cells.* For legal f : ℝˢ → R_G, ∫_(lo s, hi s] f = Σ_i ∫_(left i, right i] f, and if f(t) = g(i) for t in cell i, then ∫_(lo s, hi s] f = Σ_i mass(i)·g(i); Σ_i mass(i) = res hi s − res lo s. A flag X on s has X_t = X_(right i) for t in cell i, and flags on s with the same cuts at every right(i) are equal. For flags X, Y on s and legal h, cross(X, Y, h) = res(lo s)·h(⊤, ⊤) − res(hi s)·h(⊥, ⊥) + Σ_i mass(i)·h(X_(right i), Y_(right i)), and likewise for lift. For a legal family v of subobjects over the cells that is nested (v(j) ≤ v(i) when right(i) < right(j)), steps(s, v) is the flag on s with cut v(i) on cell i, ⊤ for t ≤ lo s and ⊥ for t > hi s.

(c) *Picks and rounding.* A pick p of s is a legal choice of a point sample(i) in each cell i; snap(t) = sample(cellAt t) for lo s < t ≤ hi s, and snap(t) = t otherwise; the pick ends takes sample(i) = right(i). The rounding of a flag X by p is round(X, p) = steps(s, i ↦ X_(sample i)). Prove:
- round(X, p) = X if X lies on s; for X within [lo s, hi s], round(X, p)_t = X_(snap t);
- for X, Y within [lo s, hi s] and a pick p that minimises t ↦ h(X_t, Y_t) on each cell, cross(round X, round Y, h) ≤ cross(X, Y, h), and likewise for lift;
- if every width is at most a G-moderate d ≥ 0 (s is *fine at d*), then t − d ≤ snap(t) ≤ t + d, and shift(X, −d) ≤ round(X, p) ≤ shift(X, d) for X within [lo s, hi s];
- round(·, p) is monotone, commutes with ⊓, ⊔ and cut maps, and keeps "within [a, b]" for a, b ∈ s;
- for a legal family of grains s_i ⊆ u_i over a testable type and legal f_i with f_i(ceil_(u_i) t) = f_i(t) for lo s_i < t ≤ hi s_i and t ≤ hi u_i, a legal family of picks minimises each f_i on each cell; so some pick minimises t ↦ f(X_t) for a flag X and legal f.

(d) *Meshes.* s has mesh (a, b, d, e) if lo s = a, hi s = b, e ≥ 0 and d ≤ width(i) ≤ e for every cell. For G-moderate a, r ∈ ℝˢ and G-moderate n ∈ ℕˢ, line(a, r, n) is the grain of the points a + k·r, k ≤ n (at most n + 1 of them); it has mesh (a, a + n·r, r, r) if r ≥ 0. For G-moderate a ≤ b and G-moderate n ∈ ℕˢ with n > 0, uniform(a, b, n) = line(a, (b − a)/n, n) has mesh (a, b, (b − a)/n, (b − a)/n). For G-moderate a ≤ b and d > 0 with 1/d G-moderate, mesh(a, b, d) = uniform(a, b, max(⌈(b − a)/d⌉, 1)) has mesh (a, b, min(b − a, d/2), d) and at most (b − a)/d + 2 points.

*Proof route.* (a) Transfer of facts on finite sets of reals (HyperfiniteLengthCategoriesPartIV §1.1(a)). (b) Inside (lo s, hi s] the density of the line measure is the spike of its cell (HyperfiniteLengthCategoriesPartII §4.12(b)); HyperfiniteLengthCategoriesPartIV §§2.5(e) and 2.6(a), the first cell by cell and the second for cross; steps(s, v) is grained by s (HyperfiniteLengthCategoriesPartIV §1.2) by cases and nestedness. (c) From (a)–(b); the minimising inequality levelwise under the integral (HyperfiniteLengthCategoriesPartIV §§2.5(f) and 2.6(a)); existence by legal selection (HyperfiniteLengthCategories §4.12(e)) of a minimiser over the points of u_i (HyperfiniteLengthCategoriesPartII §3.8(f)), moved into the cell; the shift bounds and commutations cutwise (HyperfiniteLengthCategoriesPartIV §§1.3 and 1.4(d)). (d) In a line, the cell with left a + kr has right a + (k + 1)r. Put x = (b − a)/d and n = max(⌈x⌉, 1). If ⌈x⌉ ≤ 1, then n = 1 and b − a ≤ d, so the width b − a lies in [min(b − a, d/2), d]. Otherwise 1 < x ≤ n < x + 1 ≤ 2x, so d/2 < (b − a)/n ≤ d. The points number n + 1 ≤ x + 2.

*Needs:* the sections of HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII and HyperfiniteLengthCategoriesPartIV that the Dependencies of this layer list for this section.

**Checks.**

- *Cells of a three-point grain.* For s = {0, 1/2, 1}: the cells are the points 1/2 and 1, with left 0 and 1/2, widths 1/2 and masses 1/2; Σ mass = 1 = res hi s − res lo s; cellAt(1/4) = 1/2 and cellAt(1/2) = 1/2, the cell (0, 1/2] containing its right end.
- *Rounding is the identity on the grain.* For the indicator 1_u (cuts ⊤ for t ≤ 0, u on (0, 1], ⊥ after) and s = {0, 1/2, 1}, round(1_u, p) = 1_u for every pick, since 1_u lies on s.
- *mesh(a, b, d), computed.* For (a, b, d) = (0, 1, 3/10): x = 10/3, n = 4, width 1/4 ∈ [3/20, 3/10], and 5 ≤ 10/3 + 2 points. For (0, 1/5, 3/10): n = 1, one cell of width 1/5 ∈ [min(1/5, 3/20), 3/10]. For a = b: x = 0 and n = 1; the grain is {a} with no cell. The plausible n = ⌈(b − a)/d⌉ would give n = 0 there, and division by 0.

Status: T1. Locator: OAI26lib, RC/Flags/Cell.lean (cell, right, left, width, mass, mass_nonneg, mass_eq, cellAt, right_cellAt and their bounds); RC/Flags/Steps.lean; RC/Flags/Round.lean; RC/Flags/Mesh.lean; proved in the collection's Lean development.

### 3.11 The grid, keys and the transcription of lane families

In 3.11–3.14, G is a scale with receipt ≤ G, C a length category at G and p a concert on I with menu m (2.9(b)).

(a) *The grid.* grid = line(−certRadius, step, 2·halfGrid), with step = 1/Q_508500000 and halfGrid = Q_508000000·Q_508500000: the points −certRadius + k·step for k ≤ 2·halfGrid, the same grain at every such G. It has mesh (−certRadius, certRadius, step, step) and contains 0. Pitch is its index type, and weight(i) the point of the pitch i.

(b) *Keys.* Key = [count + 1] with count = 2·Q_502950000·Q_508500000; note(k) = −limit + k·step with limit = Q_502950000; and find(x) = min(count, max(0, ⌊(x + limit)/step⌋)), which is 0 for x < −limit. Then |note(k)| ≤ limit; |x − note(find x)| ≤ step for precision-moderate x; and note(find x) = x for x ∈ {0, 1, −1}. Key, I and Pad = I →ᵢ Key are testable, and so is every internally finite type of internal cardinality at most exp(x) with x receipt-moderate. For a pad v, play(v)_i = note(v_i), an accuracy-moderate temperature; for a temperature v, the key rounding is round(v)_i = find(v_i). Then play(round spin(g, v)) = spin(g, play(round v)); v_i =ₐ_v(precision) play(round v)_i for precision-moderate v_i; and play(round v) = v if every v_i ∈ {0, 1, −1}, so play(round 0) = 0 and play(round 1_s^c) = 1_s^c for c = ±1.

(c) *Transcription.* Slot = Pitch × Bit, with level(i, off) = weight(i) and level(i, on) = certRadius + 1; Note = (Pad × lanes) × Slot, the lanes being those of lanes slots on I. set(t) = (ceil_grid t, off) for t ≤ certRadius and (some pitch, on) otherwise; X_(level(set t)) = X_t for every flag X on grid. For a legal table u : Note → Sub V, decode(u)(v, l) is the flag whose cut at t is: the cut of 0 at t if play(v) = 0; ⊤ if t ≤ −certRadius; otherwise ⋁_(i∈Pitch) [u((v, l), (i, off)) if t ≤ weight(i), else ⊥]. decode(u) = 0 for illegal u; decode(u)(v, l) lies on grid. encode(X)(((v, l), σ)) = X(v, l)_(level σ) for a sheet X (flags X(v, l), v ∈ Pad, l a lane), and emit(u) = encode(decode u); all are legal. If X is legal, every X(v, l) lies on grid and X(v, l) = 0 whenever play(v) = 0, then decode(encode X) = X. With choose(v, l, a) = ((v, l), set(a)), legal, emit(u)(choose(v, l, a)) = decode(u)(v, l)_a.

*Proof route.* (a) 3.10(d) with r = step: halfGrid·step = Q_508000000 = certRadius; certRadius, step and 2·halfGrid ≤ 2·Q_508500000² are receipt-moderate by (C2), hence G-moderate. (b) count·step = 2·limit, so note(count) = limit. A precision-moderate x has |x| ≤ Q_502900000^n < limit by (C1), so 0 < (x + limit)/step < count and note(find x) ≤ x < note(find x) + step. For x ∈ {0, 1, −1}, (x + limit)/step = count/2 + x·Q_508500000 ∈ ℕˢ. |Key|ₕ ≤ 2·Q_508500000² + 1 ≤ Cloud_590000000 by (C4); a receipt-moderate x is at most Slack_590000000 by (C3), so exp(x) ≤ Cloud_590000000, testable by (C4); |Pad|ₕ = (count + 1)^(|I|ₕ) ≤ exp(|I|ₕ·(count + 1)), whose exponent is at most 3·Q_502900000^n·Q_508500000², receipt-moderate by (C2); limit ≤ Q_503000000, so play(v) is accuracy-moderate; step is precision-tiny by (C1). (c) Flags on grid (HyperfiniteLengthCategoriesPartIV §1.2(a)); above certRadius both cuts are ⊥; the cuts of decode are grained by grid; at a grid point t the join of X_(weight i) over weight(i) ≥ t is X_t, the join criterion of HyperfiniteLengthCategoriesPartIII §4.16(d), so decode(encode X) = X.

*Needs:* §§2.6, 2.9 and 3.10; the sections of HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII and HyperfiniteLengthCategoriesPartIV that the Dependencies of this layer list for this section.

**Checks.**

- *The ends of the grid.* The top point is −certRadius + 2·halfGrid·step = −Q_508000000 + 2·Q_508000000 = certRadius, and the point with k = halfGrid is 0.
- *The key rounding, computed.* find(0) = count/2 and note(count/2) = 0; find(1) = count/2 + Q_508500000 and its note is 1; for x = 1/3, note(find(1/3)) = ⌊Q_508500000/3⌋·step ≤ 1/3 < note + step. For x < −limit, find(x) = 0 and note(0) = −limit: the clamp, not a negative key.
- *decode(encode X) = X needs X(v, l) = 0 at play(v) = 0.* A sheet with X(round 0, l) = const_1 is changed by decode∘encode into the zero flag there.

Status: T1. Locator: OAI26lib, M/Grid.lean (step, limit, price, halfGrid, grid, mesh, grid_zero, width, count, Key, note, find, note_range, finds, found, test_of_exp, Pad, play, round, play_eq, play_mod, spin_eq, round_eq, round_play, exact_play, play_zero, play_indicator); M/Write.lean (Pitch, weight, Slot, level, Note, set, level_set, decode, decode_grid, decode_cut, decode_zero, Sheet, encode, emit, id_decode, choose, key_emit); proved in the collection's Lean development.

### 3.12 Trials, the penalty and its subadditivity

Notation of 3.11.

(a) *Trials and the penalty.* queue = m ∪ {sew(f) : f an internal permutation of I}, which contains the identity, and Trial = ((Bit × Key) × queue) × (Pad × Pad), a testable type. For b ∈ Bit, g ∈ queue and temperatures v, w, permitted(b, g, v, w) holds if and only if: b = off and g = 1; or b ≠ off, and either g = sew(f) and v = spin(f, w) for some f, or g ∈ m, v = w and, for some s, v = 1_s with g preserving s or v = 1_s^(−1) with g preserving the complement of s. ideal(b, k, v, w) = htail(σ(play v, play w), note k)² if b = off, and 0 otherwise. For flags X, Y of V and c ∈ R_G, hear(b, c, X, Y) = tail(X, Y, c)² if b = off, and d(X, Y)² otherwise. For a sheet X, report(X, b, k, g, v, w) = avg_l hear(b, res note(k), X(v, relay(g) l), X(w, l)); defect = report − res(ideal)·dim V; charge = res(price)·(|defect| if permitted(b, g, play v, play w), else 0) − dim V, with price = Q_502925000; and fine(X), the *penalty maximum*, is the largest charge over all trials for legal X, and 0 otherwise. All are legal; for legal X, every charge is ≤ fine(X), fine(X) ≤ z whenever every charge is ≤ z, and res(price)·|defect| − dim V ≤ fine(X) at every permitted trial.

(b) *Stacking.* For I′ small at G, a legal family of objects A_i, an isomorphism e : Π_i A_i ≅ V and legal tables u_i on A_i, put put(e, u)(j) = e(Π_i u_i(j)). Then decode(put(e, u))(v, l) is the move along e of the product of the flags decode(u_i)(v, l) (HyperfiniteLengthCategoriesPartVI §4.11 and HyperfiniteLengthCategoriesPartIV §1.4(e)); emit(put(e, u))(j) = e(Π_i emit(u_i)(j)); the report and the defect of decode(put(e, u)) are the sums Σ_i of those of decode(u_i); charge(decode put(e, u)) ≤ Σ_i charge(decode u_i) at every trial; and fine(decode put(e, u)) ≤ Σ_i fine(decode u_i).

*Proof route.* (a) |queue| ≤ |m|ₕ + |I|ₕ^(|I|ₕ) ≤ exp(log(|m|ₕ + 1) + |I|ₕ²), since (a + 1)·e^(n²) ≥ a + e^(n²) and nⁿ ≤ e^(n·n); the exponent is precision-moderate, so queue is testable by 3.11(b); products of testable types are testable (HyperfiniteLengthCategories §3.8(c)); ideal ≤ (|σ| + limit)² (1.2(a) and 2.6(c)); fine is a maximum of a legal family over the testable Trial (HyperfiniteLengthCategoriesPartII §3.8(e)); the permitted g lie in queue. (b) Cutwise, products and images commute with joins over Pitch (HyperfiniteLengthCategoriesPartIII §4.16(d)); moves commute with shift and ⊔ and preserve the pairing, hence d and tail (HyperfiniteLengthCategoriesPartIII §3.13(c), HyperfiniteLengthCategoriesPartIV §§1.4(e) and 3.10(e), HyperfiniteLengthCategoriesPartVI §3.10(b)); hear of products is the sum of the hears (HyperfiniteLengthCategoriesPartVI §4.11(b)); avg commutes with Σ_i (HyperfiniteLengthCategoriesPartII §§4.11(e) and 4.12(d)); dim V = Σ_i dim A_i (HyperfiniteLengthCategoriesPartIII §4.17(d)); and |Σ_i δ_i| ≤ Σ_i |δ_i|, so res(price)·|Σ_i δ_i| − Σ_i dim A_i ≤ Σ_i (res(price)·|δ_i| − dim A_i), with equality −dim V = Σ_i (−dim A_i) at the trials that are not permitted.

*Needs:* §§1.2, 2.6 and 3.11; the sections of HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII, HyperfiniteLengthCategoriesPartIV and HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

**Checks.**

- *Which trials are permitted.* (off, 1, v, w) is permitted for all v, w; (off, sew f, v, w) is not for f ≠ id, the law trials using the identity alone; (on, sew f, spin(f, w), w) is; (on, g, 1_s, 1_s) is for every g ∈ m that preserves s; and (on, 1, v, v) is for every v, through f = id.
- *The size of queue.* For |I|ₕ = 2 and m = {1}: queue = {1, sew(swap)} has 2 elements, below |m|ₕ + |I|ₕ^(|I|ₕ) = 5 and exp(log 2 + 4) ≈ 109.2.
- *The empty product.* For I′ empty, V ≅ Π_∅ has dimension 0, every report and defect vanishes, every charge is 0, and fine(decode put(e, u)) = 0 = Σ_∅, so the subadditivity holds with equality.

Status: T1. Locator: OAI26lib, M/Audition.lean (permitted, ideal, hear, report, charge, fine, allowed); M/Stack.lean (put, emit_put, fine_put); proved in the collection's Lean development.

### 3.13 Perturbation of squared hinges; printed certificates and the lift

(a) In an arena at G (HyperfiniteLengthCategoriesPartVI §§1.1–1.2), let X, Y, X′, Y′ be points of an object of weight μ and S, Δ, a, b ∈ R_G, with X and Y of box S, shift(X, −Δ) ≤ X′ ≤ shift(X, Δ), shift(Y, −Δ) ≤ Y′ ≤ shift(Y, Δ), 0 ≤ Δ ≤ S, |a| ≤ S and |a − b| ≤ Δ. Then |tail(X, Y, a)² − tail(X′, Y′, b)²| ≤ 40·S·Δ·μ.

(b) For flags X, Y of V, X is *close* to Y if X has box certRadius and the fine point of Y lies between those of shift(X, −res(step)) and shift(X, res(step)). A flag X with box certRadius is close to X and to round(X, ends) (rounded onto grid). If X is close to X′ and Y to Y′, |c| ≤ res certRadius and |c − c′| ≤ res step, then |hear(β, c, X, Y) − hear(β, c′, X′, Y′)| ≤ 80·res(certRadius)·res(step)·dim V; and for lane families with dim V > 0, val(avg_l hear(β, c, X_l, Y_l)/dim V) =ₐ_v(accuracy) val(avg_l hear(β, c′, X′_l, Y′_l)/dim V).

(c) For a ray certificate F on V at accuracy, with radius certRadius, lanes slots and menu m, the printed sheet is printed(F)(v, l) = round(F(play v, l), ends). Then decode(encode printed F) = printed F; if dim V > 0, val(report(printed F)/dim V) =ₐ_v(accuracy) ideal at every permitted trial, and every charge of printed F is ≤ 0.

(d) *The lift.* If P is a recipient on C with Output(P), there are W, ok and u with P(W, ok), u legal, every emit(u)(j) ok and fine(decode u) ≤ 0.

*Proof route.* (a) In a joint law of X, Y (HyperfiniteLengthCategoriesPartVI §1.2(b)) with values x, y: by monotonicity and the shift rules (HyperfiniteLengthCategoriesPartVI §2.7(a)), tail(X, Y, b − 2Δ) ≤ tail(X′, Y′, b) ≤ tail(X, Y, b + 2Δ). For p ≥ q, max(p, 0)² − max(q, 0)² ≤ (p − q)·(max(p, 0) + max(q, 0)); for p and q among x − y + a and x − y + b ± 2Δ, p − q ≤ 4Δ and max(p, 0) + max(q, 0) ≤ 10S almost everywhere, as |x|, |y|, |a| ≤ S and Δ ≤ S; the constant integrates to μ. (b) round(X, ends) lies between shift(X, −step) and shift(X, step) (3.10(c)); fine points are monotone and commute with shifts (HyperfiniteLengthCategoriesPartVI §3.10(a)); (a) with S = res certRadius, Δ = res step and μ = dim V, the fine view having weight dim V (HyperfiniteLengthCategoriesPartVI §3.9(d)); for β ≠ off, twice, through d² = tail(·, ·, 0)² + tail(·, ·, 0)² in both orders (HyperfiniteLengthCategoriesPartVI §2.5(d)); 80·Q_508000000/Q_508500000 is accuracy-tiny by (C1). (c) 3.11(c) with F(0, l) = 0; at the trial (off, k, 1, v, w), (law) at play v, play w and note k, with relay(1) = id; at the other permitted trials ideal = 0 and the report is the (cov), (keep+) or (keep−) quantity; then (b), with |note k| ≤ limit; for the charge, Q_502925000 times an accuracy-tiny element is < 1 by (C1). (d) Output(P) at I and m, a concert's sizes being accuracy-moderate as precision < accuracy, gives W, ok and F with dim W > 0; u = encode(printed F); emit(u)(j) is a cut F(play v, l)_(snap t) of F (3.10(c)), hence ok; fine(decode u) ≤ 0 by (c).

*Needs:* §§1.2, 2.6, 2.9, 3.10, 3.11 and 3.12; the sections of HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIV and HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

**Checks.**

- *(a) on constant points, computed.* In an object of weight μ, let X = c(S), Y = c(−S), a = S, X′ = shift(X, Δ), Y′ = shift(Y, −Δ) and b = S + Δ. Then tail(X, Y, a)² = (3S)²·μ and tail(X′, Y′, b)² = (3S + 3Δ)²·μ, whose difference (18SΔ + 9Δ²)·μ ≤ 27·S·Δ·μ ≤ 40·S·Δ·μ for Δ ≤ S; at S = Δ = 1 it is 27μ.
- *Δ = 0.* Then X′ = X, Y′ = Y and b = a, and (a) reads 0 ≤ 0.

Status: T1. Locator: OAI26lib, M/Tune.lean (shake_tail, Close, shake_avg); M/Lift.lean (printed, printed_charge, printed_lift); proved in the collection's Lean development.

### 3.14 Hinge statistics from intersection lengths; the stackable test proved

(a) *Price tags and portions.* For a tile i = (r, c) ∈ Pitch², row(i) = weight(r) and col(i) = weight(c); both(X, Y, a, b) = dim(X_a ⊓ Y_b)/dim V; portion(X, Y, i) = both(row, col) − both(row⁺, col) − both(row, col⁺) + both(row⁺, col⁺), with t⁺ the next grid point above t (t + 1 above the top of the grid); priceTag(b, k, i) = ((max(x + res note(k), y) if b = off, else x) − y)² with x = res row(i) and y = res col(i). For flags X, Y on grid: hear(b, res note(k), X, Y)/dim V = Σ_i priceTag(b, k, i)·portion(X, Y, i).

(b) *Agreement through receipt.* Let X, Y lie on grid in V and X′, Y′ on grid in W, an object of a length category at receipt, with val both(X, Y, a, b) =ₐ_v(receipt) val both(X′, Y′, a, b) for all a, b. Then the values of hear(b, res note(k), X, Y)/dim V and of hear(b, res note(k), X′, Y′)/dim W (res taken at G, respectively at receipt) are =ₐ_v(receipt). For sheets on V and W whose flags lie on grid and whose both-statistics agree so for all pairs of entries, the values of report/dim V and report/dim W are =ₐ_v(receipt) at every trial.

(c) *Playing sheets.* A sheet X *plays* if val(report(X)/dim V) =ₐ_v(precision) ideal at every permitted trial. If X is legal, dim V > 0 and fine(X) ≤ dim V/100, X plays. If X plays, is legal with flags of box certRadius, dim V > 0 and X(round 0, l) = 0 for all l, then F(v, l) = X(round v, l) is a book of p on V.

(d) *Reading.* If u is a legal table on V with dim V > 0 and fine(decode u) ≤ dim V/100, and y : Note → Sub W is legal with W in a length category at receipt, dim W = 1 and emit(u) forwarding to y, then some book F of p on W and some legal sel have y(sel(v, l, a)) = F(v, l)_a.

(e) **Headline: the stackable test (2.9(e)) holds**, with the template transcript(C, p) whose tables are indexed by N = Note, with emit as in 3.11(c) and penalty(u) = fine(decode u).

*Proof route.* (a) In the joint frame of X and Y on grid × grid (HyperfiniteLengthCategoriesPartIV §3.9), the tile i has mass dim lo_i − dim(lo_i ⊓ high_i) by the modular law; the corner identity (a ⊓ b) ⊓ (c ⊔ d) = (c ⊓ b) ⊔ (a ⊓ d) for c ≤ a and d ≤ b, with X_(t⁺) = X_(>t), makes mass(i)/dim V the portion; the codes are row and col, and tail(X, Y, c)² = d(shift(X, c) ⊔ Y, Y)² and d² are Σ_i (difference of codes)²·mass(i) (HyperfiniteLengthCategoriesPartIV §3.8(d), HyperfiniteLengthCategoriesPartVI §§3.10(b) and 4.12(d)). (b) The grid points are the same at G and at receipt; the price tags at G and at receipt are the residues of the same receipt-moderate numbers, a G-tiny element being receipt-tiny; products, sums over the tiles (receipt-moderately many) and lane averages keep =ₐ_v(receipt) (HyperfiniteLengthCategoriesPartII §§1.1(b), 4.11(b) and 4.11(d)). (c) By 3.12(a), res(price)·|defect| ≤ (1 + 1/100)·dim V ≤ 2·dim V, so the error is at most 2/Q_502925000 up to a tiny amount, precision-tiny by (C1). The book: (law) from the trial (off, find a, 1, round v, round w), 3.13(b) for X close to itself with |res a − res note(find a)| ≤ res step, and |ideal − htail(σ(v, w), a)²| = |h₁ − h₂|·(h₁ + h₂), where |h₁ − h₂| ≤ |σ(play round v, play round w) − σ(v, w)| + |note(find a) − a| is precision-tiny and h₁ + h₂ precision-moderate (1.2(a), 2.6(c), 3.11(b)); (cov) from the trial (on, ·, sew g, round spin(g, v), round v); (keep+) and (keep−) from (on, ·, g, round 1_s^(±1), round 1_s^(±1)), where ideal = 0 and hear = d². (d) The flags Y(v, l) with cuts a ↦ y(choose(v, l, a)) lie on grid, forwarding keeping the order, ⊤ and ⊥ of the cuts of decode(u)(v, l) (3.11(c)); the dimension clause gives the both-statistics through receipt, so Y plays by (b) and (c); Y(round 0, l) = 0 since decode(u)(round 0, l) = 0; Y has box certRadius; (c) gives the book F(v, l) = Y(round v, l), and sel(v, l, a) = choose(round v, l, a). (e) Note is testable: Pad by 3.11(b), the lanes by 2.6(d), Pitch as a type small at receipt (HyperfiniteLengthCategoriesPartII §2.7(d)), Bit as a finite type, and products by HyperfiniteLengthCategories §3.8(c); emit and the penalty are legal (3.11(c), 3.12(a)); (stack) is 3.12(b); (lift) is 3.13(d); reading is (d) with dim V ≥ 1. The hypothesis receipt ≤ G is what every moderateness claim at G in 3.11–3.13 uses.

*Needs:* §§1.2, 2.6, 2.9, 3.11, 3.12 and 3.13; the sections of HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIV and HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

**Checks.**

- *Constant flags, computed.* In an object of dimension 1, let X = const_x and Y = const_y with grid points x, y. Then both(X, Y, a, b) = [a ≤ x]·[b ≤ y], so portion(X, Y, i) is 1 at the tile (x, y) and 0 elsewhere, and (a) reads hear(off, c, X, Y) = max(x − y + c, 0)² and hear(on, c, X, Y) = (x − y)², the squared hinge and the squared distance of the two constants.
- *The top of the grid.* For a flag on grid the cut at certRadius + 1, the t⁺ of the top point, is ⊥, so the tiles in the top row and column carry the mass of the cuts at certRadius.
- *The threshold 1/100.* fine(X) ≤ dim V/100 gives res(price)·|defect| ≤ (101/100)·dim V at permitted trials, so |defect|/dim V ≤ 1.01/Q_502925000, which is precision-tiny by (C1); the same bound with any standard multiple of dim V in place of dim V/100 would still give a precision-tiny error.

Comparison: the stackable test and the reading of a certificate from intersection lengths are the collection's; the joint selection of interval witnesses of OAI26TSF Theorem 13.17 (p. 383) is compared at 2.9.

Status: T1. Locator: OAI26lib, M/Echo.lean (both, portion, priceTag, hear_calc, cross_report); M/Read.lean (Plays, plays_of_fine, toBook, read); X/Music.lean (transcript, reads, sheet_music, the closed term); proved in the collection's Lean development.

### Examples

The grain {0, 1/2, 1} with its two cells; the uniform meshes mesh(0, 1, 3/10) and mesh(0, 1/5, 3/10); the grid with its ends ±certRadius and its point 0; the key rounding of 0, ±1 and 1/3; constant flags read through their single tile.

### Dependencies

3.10 uses HyperfiniteLengthCategories §§2.4, 2.5, 3.7, 3.8, 4.9 and 4.12, HyperfiniteLengthCategoriesPartII §§1.2, 2.6, 2.7, 3.8 and 4.12, HyperfiniteLengthCategoriesPartIII §3.9, and HyperfiniteLengthCategoriesPartIV §§1.1, 1.2, 1.3, 1.4, 2.5 and 2.6; 3.11 uses 2.6, 2.9, 3.10, HyperfiniteLengthCategoriesPartII §§1.2, 2.7 and 5.14, HyperfiniteLengthCategoriesPartIII §4.16, and HyperfiniteLengthCategoriesPartIV §§1.1 and 1.2; 3.12 uses 1.2, 2.6, 3.11, HyperfiniteLengthCategories §3.8, HyperfiniteLengthCategoriesPartII §§3.8, 4.11, 4.12 and 5.14, HyperfiniteLengthCategoriesPartIII §§3.13, 4.16 and 4.17, HyperfiniteLengthCategoriesPartIV §§1.2, 1.4, 2.7 and 3.10, and HyperfiniteLengthCategoriesPartVI §§3.10, 4.11 and 4.13; 3.13 uses 1.2, 2.6, 2.9, 3.10, 3.11, 3.12, HyperfiniteLengthCategoriesPartII §5.14, HyperfiniteLengthCategoriesPartIV §§1.2 and 1.4, and HyperfiniteLengthCategoriesPartVI §§1.1, 1.2, 2.5, 2.7, 3.9 and 3.10; 3.14 uses 1.2, 2.6, 2.9, 3.11, 3.12, 3.13, HyperfiniteLengthCategories §3.8, HyperfiniteLengthCategoriesPartII §§1.1, 2.7, 4.11, 4.12 and 5.14, HyperfiniteLengthCategoriesPartIV §§1.2, 3.8 and 3.9, and HyperfiniteLengthCategoriesPartVI §§3.10 and 4.12.

## Downstream consumers

- **ExtractionOfGaussianFlagsPartII** (lists of tight sectors and flag addition, lattice iteration, the vertical channel): proves Writes and Carries (2.7(c), (e)) in ExtractionOfGaussianFlagsPartII §§3.11(b) and 5.26(c), and derives flag addition in ExtractionOfGaussianFlagsPartII §2.7(b); uses 2.3–2.5, 2.7(c)–(e), 2.8, 2.9(e) and 3.14(e).
- **ExtractionOfGaussianFlagsPartIII** (from a failed Poincaré inequality for flags to a raw cube, built in ExtractionOfGaussianFlagsPartIII §2.17(c)): uses 2.4, 2.5, 2.7(f), 2.8, 2.9(e) and 3.14(e).
- **ExtractionOfGaussianFlagsPartIV** (from a raw cube to a located cube): proves Produces (2.7(b)) in ExtractionOfGaussianFlagsPartIV §5.19(b) and the first half, Fields(O, P) from equipment and the absence of a port, in ExtractionOfGaussianFlagsPartIV §6.20; uses 2.4, 2.5(b)–(c), 2.7(a), (b), (f), 2.8, 2.9(e) and 3.14(e).
- **ExtractionOfGaussianFlagsPartV** (permutation menus, random 0/1 maps, the calculus of rays): uses 1.2, 2.7(d), 2.7(g)(i), 2.8, 2.9(e) and 3.14(e).
- **ExtractionOfGaussianFlagsPartVI** (from a located cube to the ray certificate): proves the second half in ExtractionOfGaussianFlagsPartVI §5.16(c) and the extraction theorem 2.8 as their composition in ExtractionOfGaussianFlagsPartVI §5.17; uses 1.2, 2.4–2.7, 2.9(e) and 3.14(e).
- **VerticalFluxReduction**, **VerticalFluxReductionPartII**, **VerticalFluxReductionPartIII**: take the extraction theorem (2.8) as an input of the flux theorem, and use 1.1 (integer matrices act on powers through the matrices of maps of 1.1(b), integer wires through 1.1(c)), 2.3, 2.4(a), 2.5, 2.6 and 2.9(a).
- **RestrictionToSynchronizedIntervals**, **RestrictionToSynchronizedIntervalsPartII**, **RestrictionToSynchronizedIntervalsPartIII**, **RestrictionToSynchronizedIntervalsPartVIII**: take the stackable test (2.9(e), 3.14(e)) as a hypothesis, and use 1.1, 2.6, 2.8, 2.9(b)–(c) and 3.10.
- Through them, the end goals ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness.

## Scope and ownership

This roadmap owns the sections 1.1–3.14 above: the calculus of powers, matrices of maps, disjoint unions and repetitions over hyperfinite index types; the Gaussian hinge functions and their residues; bands, vertical arrows, windows, stacks, recipients, equipment and the absence of a port; ray certificates and outputs; located cubes, Produces, Writes, flag transfer, Carries and Fields; residue integrals at two scales; the statement of the extraction theorem; templates, concerts, books, forwarding and reading; and the stackable test with its proof. The tools 1.1, 1.2, 2.7(g), 3.10 and 3.13(a) are general tools of the hyperfinite setting, placed here because their uses outside this roadmap cite them here.

It does not prove the extraction theorem, nor Produces, Writes, Carries and Fields: the later parts of this roadmap named under Downstream consumers above do. It does not treat the joint selection of interval witnesses of OAI26TSF Theorem 13.17, which it compares (2.9).

What it uses of other roadmaps, by section:
- the universe and its internal types, transfer, internal maps and hyperreal arithmetic, testable types and legality: HyperfiniteLengthCategories §§2.4, 2.5, 3.6–3.8 and 4.9–4.12;
- orders of magnitude, scales, residue fields, small types, extrema, internal measures, residue integrals, sums and averages, and the collection's sequences of scales: HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 2.7, 3.8, 4.10–4.12 and 5.14;
- precisions, signatures, length categories, subobjects, leakage, maps, binary products, isomorphisms, quotients and hyperfinite products: HyperfiniteLengthCategoriesPartIII §§1.1, 1.2, 2.4, 2.7, 3.9, 3.10, 3.12–3.14 and 4.15–4.17; the algebraic length category of vector spaces and its calculus of maps, in a Check of 2.5: HyperfiniteLengthCategoriesPartIII §§2.22 and 3.23;
- grains, flags, their operations, layer integrals, frames and the joint frame: HyperfiniteLengthCategoriesPartIV §§1.1–1.4, 2.5–2.7 and 3.8–3.10;
- arenas, hinge functionals of flags, fine points, products of flags, integral flags, excess, flatness, tapes and lanes, and sectors: HyperfiniteLengthCategoriesPartVI §§1.1, 1.2, 2.5, 2.7, 3.9, 3.10 and 4.11–4.14;
- clocks, nets, expansion and ports: SamplingFromExpandingNets §§1.1 and 1.6;
- depth completeness: GlobalAndLocalRegisters §4.11;
- the absolute moments of the real Gaussian and the hinge moments of a real random variable: StandardDistributions §§1.10 and 1.13;
- the determination of a law on the line by its stop-loss transforms of higher degree: StochasticOrders §4.6;
- Poincaré inequalities of a kernel, compared at 2.5 only: MetricPoincareInequalities §1.1.

Already in the library and cited, not restated: the first absolute moment of the real Gaussian (`TauCeti.Probability.integral_abs_gaussianReal`, a statement of StandardDistributions §1.10), and its mean, variance and symmetry under x ↦ −x (Mathlib).

Stated by StandardDistributions §1.13 and kept here as a variant: the first clause of 1.2(d) is the case of that section for X of law γ at p = 1 and 2, written for the functions owe and tail that this roadmap defines, transfers in 1.2(a)–(c) and states in its Lean file; it differs from that section only in being that one instance under these names.

## Exact supplier contracts

### From Mathlib

- `ProbabilityTheory.gaussianReal` (the real Gaussian law `gaussianReal μ v` of mean μ and variance v ∈ ℝ≥0, a Dirac mass when v = 0), on which 1.2 and `Suggested.lean` define owe and tail at μ = 0, v = 1; `ProbabilityTheory.integral_id_gaussianReal` (mean μ); `ProbabilityTheory.variance_id_gaussianReal` (variance v); `ProbabilityTheory.gaussianReal_map_neg` (the image of `gaussianReal μ v` under x ↦ −x is `gaussianReal (−μ) v`); used in 1.2(d).
- `Real.add_one_le_exp` (x + 1 ≤ e^x for real x), used in 1.2(c).
- `Fintype.sum_sum_type`, `Finset.sum_sigma` (sums over sum and sigma types) and `Finite.exists_max` (a function on a finite nonempty type attains a maximum), transferred in 1.1(c) and 2.6(c).
- Compared only: `CategoryTheory.Limits.biproduct.matrix`, `CategoryTheory.Limits.biproduct.components`, `CategoryTheory.Limits.biproduct.matrix_components`, `CategoryTheory.Limits.biproduct.components_matrix` (1.1).

### From Tau Ceti

- `TauCeti.Probability.integral_abs_gaussianReal` (∫|x| d`gaussianReal 0 v` = √(2v/π)), a statement of StandardDistributions §1.10, used at v = 1 in 1.2(d).
- `TauCeti.IsSubmodular` (file `TauCeti/Order/Lattice/Submodular.lean`: f(a ⊔ b) + f(a ⊓ b) ≤ f(a) + f(b) for all a, b of a lattice), named at 2.3(a) as the inequality a band asks of its slack on the lattice of sectors; nothing of it is applied.

### From TauCetiRoadmap.HyperfiniteLengthCategories

- HyperfiniteLengthCategories §2.4 (germs at bounded support and internal types, the index types of every statement here).
- HyperfiniteLengthCategories §2.5 (transfer and the quotation ★, used for every statement transferred from ℝ or from finite types).
- HyperfiniteLengthCategories §3.6 (internal maps A →ᵢ B, internal pairs and dependent pairs, internal finiteness, internal cardinality |A|ₕ and [n]).
- HyperfiniteLengthCategories §3.7 (the arithmetic and order of ℕˢ, ℤˢ and ℝˢ, the internal casts, and √, ⌊·⌋, ⌈·⌉, exp and log on ℝˢ).
- HyperfiniteLengthCategories §3.8 (testable types and their closure under products, subtypes and dependent pairs, (c)).
- HyperfiniteLengthCategories §§4.9, 4.10 and 4.11 (legal families, legality on internal types and the closure rules of legality).
- HyperfiniteLengthCategories §4.12 (packing and legal selection, (e), used in 3.10(c)).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartII

- HyperfiniteLengthCategoriesPartII §1.1 (the relations ≼_g, ≺_g, ≤ₐ_g, =ₐ_g and their laws, (b)).
- HyperfiniteLengthCategoriesPartII §1.2 (scales, moderate and tiny elements and their closure, (d); testable as |I|ₕ ≼_H 1, (e)).
- HyperfiniteLengthCategoriesPartII §2.6 (R_G, val and res, (a)–(c)).
- HyperfiniteLengthCategoriesPartII §2.7 (legal residue families, legal maps of R_G, (c), small types, (d)).
- HyperfiniteLengthCategoriesPartII §3.8 (ε_G, (a); uniform bounds, (c)–(d); legal extrema, (e)–(f)).
- HyperfiniteLengthCategoriesPartII §4.10 (internal measures and hsum, (b)).
- HyperfiniteLengthCategoriesPartII §4.11 (residue integrals: bounds and ≤ₐ_s, (b); approximations, (d); laws, (e)).
- HyperfiniteLengthCategoriesPartII §4.12 (small types and light sets, (a); residue sums, (b); averages, (d)).
- HyperfiniteLengthCategoriesPartII §5.14 (the sequences Q_i, QS_i, Slack_i, SlackS_i, Cloud_i with the facts (C1)–(C4) of the Conventions and log 2 ≤ 1, (a)–(d); internal permutations, (f)).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartIII

- HyperfiniteLengthCategoriesPartIII §1.1 (precisions s at G with their scale s.q, and the elements at a precision, used in 1.1(b)).
- HyperfiniteLengthCategoriesPartIII §1.2 (signatures at G: coherent knobs of wires, arrows, binary and hyperfinite products, in which every G-small index type is an arity, (c)).
- HyperfiniteLengthCategoriesPartIII §2.4 (length categories at a scale with a signature: pins, zones with their elements and lengths, the action of arrows, and the axioms).
- HyperfiniteLengthCategoriesPartIII §2.7 (the leakage D(U, V) = dim U − dim(U ⊓ V) of zones, D(U, V) = 0 exactly when U ≤ V, and the modular identity for dim) and HyperfiniteLengthCategoriesPartIII §3.9 (objects, Sub X with dim and D, (b)–(c)).
- HyperfiniteLengthCategoriesPartIII §2.22 (algebraic length categories; the finite-dimensional vector spaces over a field with their dimension, (c)), used in the Check of 2.5 only.
- HyperfiniteLengthCategoriesPartIII §3.10 (binary products X × Y of objects with fst, snd and pairing, and the dimension of U × V, (b)), used in 1.1(d).
- HyperfiniteLengthCategoriesPartIII §3.12 (maps, images, preimages, kernels; the maps X → Y form an abelian group, (a), which gives id + id in 2.5(c)).
- HyperfiniteLengthCategoriesPartIII §3.13 (injective, surjective and bijective maps; isomorphisms preserve dim, D, ⊓ and ⊔, (a)–(c)).
- HyperfiniteLengthCategoriesPartIII §3.14 (subobjects as objects and quotients, (a)).
- HyperfiniteLengthCategoriesPartIII §3.23 (its calculus of objects, maps, sums of maps and injective maps holds in every algebraic length category, (a)), used in the Check of 2.5 only.
- HyperfiniteLengthCategoriesPartIII §4.15 (products, eval, single, block and the block identities, (c)–(d)).
- HyperfiniteLengthCategoriesPartIII §4.16 (codiagonal sums, copi and joins, (b)–(d)).
- HyperfiniteLengthCategoriesPartIII §4.17 (dim of a product as a residue sum, (c)–(d)).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartIV

- HyperfiniteLengthCategoriesPartIV §1.1 (grains, lo, hi, ceil, (a)).
- HyperfiniteLengthCategoriesPartIV §1.2 (flags, "lies on", "within", box, const, (a)–(c)).
- HyperfiniteLengthCategoriesPartIV §1.3 (⊓, ⊔, cut maps).
- HyperfiniteLengthCategoriesPartIV §1.4 (shift, +, moves, (d)–(e)).
- HyperfiniteLengthCategoriesPartIV §2.5 (the line measure, ∫_(a,b], pulses and the levelwise comparison, (e)–(f)).
- HyperfiniteLengthCategoriesPartIV §2.6 (cross and lift, (a)).
- HyperfiniteLengthCategoriesPartIV §2.7 (trace, overlap and distances, invariance under moves, (e)).
- HyperfiniteLengthCategoriesPartIV §3.8 (frames, codes, masses, (a)–(d)).
- HyperfiniteLengthCategoriesPartIV §3.9 (the joint frame of two flags).
- HyperfiniteLengthCategoriesPartIV §3.10 (the pairing and its invariance under moves, (d)–(e)).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartVI

- HyperfiniteLengthCategoriesPartVI §§1.1–1.2 (arenas, joint laws and the joint calculus, (b)).
- HyperfiniteLengthCategoriesPartVI §2.5 (tail(X, Y, a)² + tail(Y, X, −a)² = d(shift(X, a), Y)², (d)).
- HyperfiniteLengthCategoriesPartVI §2.7 (monotonicity and shift rules of owe and tail, (a)).
- HyperfiniteLengthCategoriesPartVI §3.9 (the arena of views and the fine view of weight dim V, (d)).
- HyperfiniteLengthCategoriesPartVI §3.10 (fine points, d, owe and tail of flags, (a)–(b)).
- HyperfiniteLengthCategoriesPartVI §4.11 (products of flags, tail² and d² additive, (b)).
- HyperfiniteLengthCategoriesPartVI §4.12 (integral flags and d² in a frame, (d)).
- HyperfiniteLengthCategoriesPartVI §4.13 (excess and flatness, (d); bits, packets, tapes, lanes, menus, sew, align, relay, preserves, pure, (e)).
- HyperfiniteLengthCategoriesPartVI §4.14 (sectors, obj, up, through, composite sectors, dim obj(through(a, b)) = D(b.lo, a.hi), (a)).

### From TauCetiRoadmap.SamplingFromExpandingNets

- SamplingFromExpandingNets §1.1 (clocks c at G with q = 2^L and the size conditions).
- SamplingFromExpandingNets §1.6 (nets, expansion at ω, and Port(c, V), (a)–(c)).

### From TauCetiRoadmap.GlobalAndLocalRegisters

- GlobalAndLocalRegisters §4.11 (programs with tables over an index type, and depth completeness of an object at D ∈ ℕˢ).

### From TauCetiRoadmap.MetricPoincareInequalities

- MetricPoincareInequalities §1.1(a) (the Poincaré constant of a kernel), compared with the failure of a port at 2.5; nothing is applied.

### From TauCetiRoadmap.StandardDistributions

- StandardDistributions §1.10 (the absolute moments of the real Gaussian: E|X| = √(2v/π) for X of law `gaussianReal 0 v`), used at v = 1 in 1.2(d).
- StandardDistributions §1.13 (hinge moments of a real random variable): for a real random variable X with E|X|^p < ∞, 1 ≤ p < ∞, the hinge moment h_p(σ, a) = (E max(σX + a, 0)^p)^(1/p) is nonnegative, equal to max(a, 0) at σ = 0, positively homogeneous, subadditive and nondecreasing in a; h_p(σ, a) ≤ |σ|·‖X‖_p + |a|, |h_p(σ, a) − h_p(τ, b)| ≤ |σ − τ|·‖X‖_p + |a − b|, h_1 ≤ h_p, and h_p(σ, a) ≤ e^a·(E e^(pσX))^(1/p) when E e^(pσX) < ∞; for X standard Gaussian, h_1 ≤ h_2 ≤ |σ| + |a|, both are 1-Lipschitz for |σ − τ| + |a − b|, and h_2(σ, a) ≤ e^(a + σ²). Used for X of law γ at p = 1 and 2, where h_1 = owe and h_2 = tail, in 1.2(a) and (d).

### From TauCetiRoadmap.StochasticOrders

- StochasticOrders §4.6 (determination by stop-loss transforms of higher degree): two laws on ℝ with finite n-th moments, n ≥ 1, whose stop-loss transforms t ↦ ∫max(x − t, 0)^n of degree n agree at every t are equal. Used at n = 2, the determination of a law with finite second moment by its squared hinges, in the Remark of 2.6.
- StochasticOrders §4.5, its Checks (the stop-loss value 1/√(2π) ≈ 0.39894 of N(0, 1) at 0), compared in the Checks of 1.2.

## References

- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, preprint, December 19, 2026 edition, in the authors' repository openai/math at commit 25d68c0. Machine-written and not refereed. Section 7.3 (p. 130); Section 13 (p. 348); Definitions 13.2 and 13.3 (p. 349); Theorem 13.5 (p. 350); Definition 13.6 and Example 13.7 (p. 351); Section 13.2 with Sections 13.2.1–13.2.9 (pp. 352–382); Theorem 13.17 (p. 383).
- [OAI26BSD] OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, preprint, December 19, 2026 edition, same repository and commit. Machine-written and not refereed. Definition 3.63 (p. 87).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, folder lean/OAI of openai/math at commit 25d68c0. Machine-written and not refereed. The files under lean/OAI/NumberTheory named at each section.
