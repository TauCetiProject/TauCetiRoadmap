# Roadmap: restriction spaces of stations

**Summary.** The programme this roadmap serves ends in three results that the source collection's formal assemblies reach from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the line Re s = 1 (ZerosOfEllipticLFunctions); the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing); and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). One step of each assembly uses this family's headline, stated in RestrictionSpacesOfStationsPartVI: for every fair boat, some printing of its sheets gives hoisted plates satisfying the nine pages and the gauge law of RestrictionSpacesOfStationsPartII and carrying an air that satisfies its air page. This first part states the vocabulary that Parts II–VI and other roadmaps of the family apply.

Over a number field it measures matrices by their row heights and their clearing prices, the cost of a common algebraic-integer denominator; it bounds real matrices by guards and rounds them; and it defines kits, integral bases with a bounded Hartley matrix. In the collection's universe of internal types it defines station fields, slots and station parameters. On a length category at a scale G, a modular lattice of subobjects with dimensions in the residue field R_G, it defines rolling actions (endomorphisms ρ_t, t ∈ R_G, trivial for t ≤ 0 and additive in t ≥ 0), free bars and radial views. For the decks of a flow it defines gaps, kernels and a regularised height, and it defines gauges, heights graded against reductions into a hot category.

The headline theorems:

- *Sizes and prices.* For matrices over a number field, rowHt(AB) ≤ rowHt A + rowHt B and rowHt(A + B) ≤ max(rowHt A, rowHt B) + 1; a finite nonempty family of matrices has a common clearing denominator, and common prices are subadditive on termwise products.
- *Free bars.* For every subobject U of an object of a length category with a rolling action, the depth t ↦ dim(U ⊓ ker ρ_t) is concave on [0, ∞). If moreover ρ_B(U) = 0 and dim U = Bm, then U is a free bar of length B and mass m (dim ρ_t(U) = (B − t)m on [0, B]) as soon as dim ρ_s(U) ≥ (B − s)m at one s ∈ (0, B).
- *Heights of decks.* In a good flow every deck x and homomorphism f have a kernel k, and for full x, m ≥ 1, S ≥ 0 and a request r, b_m^S(k) + b_m^S(map(x, f)) + charge_r(x, f) ≤ b_2m^(S + mass r)(x) + 2S·δ(x).
- *Grading on pairs.* Every weight w of a length category satisfies w(where(U, f, V)) + w(f(U) ⊔ V) ≤ w(U) + w(V); the height of a gauge satisfies this with the factor 1 + δ and rebate terms D·leak(f(U), V) − leak(f(red_p U), red_p V) at each label p.

HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII supply internal types, scales with their residue fields, and length categories with their weights; PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartV and SimultaneousArithmeticRealizationPartII supply flows, decks with their entropy, packets and good flows; ClassicalArithmeticCompletion supplies the structure theorem over a principal ideal domain and the torsion lengths of modules of type (B^m), the classical model of free bars.

Below, Layer 1 treats numbers, matrices, kits, station fields, slots and station parameters; Layer 2 rolling actions and free bars; Layer 3 projectors, radial and sized views and lucid objects; Layer 4 gaps, kernels and heights of decks; Layer 5 gauges.

## Conventions

- **Numbering.** The other parts of the family and the roadmaps that use this one cite its sections as §1–§19 with their clause letters; here the minor id is that number, and every clause letter is kept. A citation "§n" or "§n(x)" of this roadmap means the section with minor id n and its clause (x).

  | Cited as | Here | Subject |
  | --- | --- | --- |
  | §§1–7 | 1.1–1.7 | sizes; clearing prices; guards and rounding; kits; station fields and internal primes; stamps, slots and cells; roofs and station parameters |
  | §§8–10 | 2.8–2.10 | rolls; depth and free bars; exactness of free bars |
  | §§11–13 | 3.11–3.13 | projectors and radial views; approximate inclusion, split subobjects, sized views; lucid and whole objects |
  | §§14–16 | 4.14–4.16 | charges, kernels and gaps; quotes and the height b; domination as a marginal |
  | §§17–19 | 5.17–5.19 | reduction data and gauges; reduction operations; heights of a gauge |

  Two sections have no counterpart in the family's numbering and take the next free minor ids, at the end of Layer 1: 1.20 (the row-sum size of a matrix over a number field) and 1.21 (coordinates in a basis against conjugates, and the regular representation), the classical halves of 1.1 and 1.4, which the clauses 1.1(c) and 1.4(b) recall so that a citation of §1 or §4 reaches them. Two clauses have no counterpart either and take the next free letter of their section: 3.11(d) (resolutions of the identity in a ring) and 5.19(d) (the grading on pairs for every weight).
- **The family's suppliers.** HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII are cited at the ids of their own sections, the section L.n of each being the one the family cites by the short number §n, L its layer: HyperfiniteLengthCategories §§2.4, 2.5, 3.6, 3.7, 4.9–4.11 (internal types, ★ and ℝˢ; transfer; internal maps, finiteness and cardinality |A|ₕ; hyper arithmetic and hlog, the ★ of the logarithm; legal families and their closure rules); HyperfiniteLengthCategoriesPartII §§1.1, 1.2 (the relations ≼_g, ≺_g, ≤ₐ_g, =ₐ_g; scales G with value v(G), least scale ⊥ with v(⊥) = 2, moderate and tiny elements), §§2.6, 2.7 (the residue field R_G with val and res; small types), §3.9 (maxima of legal maps on intervals), §4.12 (light sets and residue sums Σ); HyperfiniteLengthCategoriesPartIII §§1.1, 1.2 (precisions, signatures), §§2.4, 2.6–2.8 (length categories, pins, zones, where(U, f, V), dim, the leakage), §§3.9, 3.10, 3.12–3.14 (objects, subobjects, descending maps and products, maps with images, preimages, kernels, ranges and rank, endomorphism rings, subobjects as objects and quotients), §§4.15, 4.17 (hyperfinite products, weights). On the *Needs:* lines and in the Dependencies paragraphs these three roadmaps are written without the section sign, one id per item and the name repeated before each id (`HyperfiniteLengthCategoriesPartIII 3.12`); elsewhere with it. PressureLawsAndTaggedPackets (its Conventions, §1.7 flows, contexts, Q, ent, Dom, requests and rebates, §1.8 the flow laws, §1.10 batches and excess, whose first bullet identifies K ⊗ ℝ with ℝ^(Arch K) by the Hartley coordinates and gives the sum of squares at σ and σ̄), PressureLawsAndTaggedPacketsPartV (§1.1 decks, §1.2 rank, entropy, data processing, the Ruzsa inequality and the defect) and SimultaneousArithmeticRealizationPartII (§1.1 budgets, the entropy preorder, packets, good flows, packing and grading; §1.2 independent products, blocks and rows) are cited at their README ids with the section sign everywhere.
- **Standing notation.** log⁺u = log max(1, u) and x⁺ = max(x, 0). For a number field K, Arch K is the set of ring maps K → ℂ, n_K = [K : ℚ] = #Arch K, d_K is the discriminant and R_K = log|d_K|/n_K; har_σ(x) = Re σ(x) + Im σ(x) is the Hartley coordinate at σ ∈ Arch K (PressureLawsAndTaggedPackets, Conventions and §1.10). H(x) = max_σ |σ(x)| is the house of x ∈ K (Mathlib `NumberField.house`), and logHouse(x) = log⁺ H(x). A matrix over K is *integral* if its entries are algebraic integers. ⌊y⌉ is the nearest integer to a real y, halves rounded up (Mathlib `round`). A band (a, b) has 0 < a < b (PressureLawsAndTaggedPackets, Conventions). Internal objects, ★, ℝˢ and ℕˢ, hlog and |A|ₕ are those of HyperfiniteLengthCategories; scales, R_G, val, res, light sets and residue sums are those of HyperfiniteLengthCategoriesPartII; for a length category, leak(U, V) = dim U − dim(U ⊓ V) is the leakage that HyperfiniteLengthCategoriesPartIII writes D(U, V). Flows, contexts, Dom, requests and the flow laws are those of PressureLawsAndTaggedPackets; decks with push, map, flip, prod, retime, rank, ent, Full and the defect δ(x) = ent(x + x) − ent(x) are those of PressureLawsAndTaggedPacketsPartV; budgets, the preorder x ≤ y on decks, packets p with their decks p̄, good flows, block(x, I) and rows(f, I) are those of SimultaneousArithmeticRealizationPartII. m·y is the independent sum of m copies of the deck y.
- **Sources and status.** OAI26TSF (M2) is the manuscript *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields* and OAI26BSD (M1) the manuscript *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, both cited by printed number and page. OAI26lib is the collection's formal library at commit 25d68c0, cited by path and declaration name in plain type, with RC = lean/OAI/NumberTheory/RankCircuits and ER = lean/OAI/NumberTheory/EllipticRank; these are the library's names, not names of this roadmap. All three are machine-written and unrefereed and serve as comparisons and locators. Every section carries a status. *T1*: the route written is complete from Mathlib, the cited sections and earlier sections. *Definitions*: a part of a section without a theorem. "Proved in the collection's Lean development" means that the library has a declaration with a closed term for the statement; nothing is built here. A statement only a manuscript makes is one the manuscript states. The library closes inequalities by tactics that display no steps; each inequality a route uses is written out.
- **Words with other meanings.** H(x) is Mathlib's house, the maximum itself; logHouse is its log⁺ (the other parts of the family call it house), and Tau Ceti's `TauCeti.house` is the house of an algebraic number through the roots of its minimal polynomial. The rounding ⌊dA⌉ of 1.3(c) and the restriction s|(l, r) of a slot to a cell (1.6(d)) are two objects that the library calls trim. A *kit* (1.4) is an integral basis, not a kit of a flow of PressureLawsAndTaggedPacketsPartIV; a *station* field or station parameter is not a station of PressureLawsAndTaggedPacketsPartV; a *gauge* (5.17) is not a gauge of PressureLawsAndTaggedPacketsPartX; a *quote* (4.15) is not a quote of a trip, nor a quote of a reel of PressureLawsAndTaggedPacketsPartIV §2.2; the *packets* of SimultaneousArithmeticRealizationPartII are not the Packets of PressureLawsAndTaggedPackets §2.12. PressureLawsAndTaggedPackets writes μ_b = 1/a − 1/b for a band; here μ is the fine length tℓ of a slot and ν = t(1/a − 1/b) its slope. *Rolls* ρ_t are endomorphisms (2.8), not shifts of starts of decks (retime) and not the rolls of reels of PressureLawsAndTaggedPacketsPartIV §2.2. The *gap* gap_m(x, y) of decks (4.14) is not the gap(A, v) of a foot of ActivationOfProjectedProducts §4.10, and a *kernel* of a deck along a homomorphism (4.14) is not the kernel into which a packet is graded in SimultaneousArithmeticRealizationPartIV §2.4.
- **Conventions with witnesses.**
  - *log⁺ clips at 1.* logHouse(1/2) = log max(1, 1/2) = 0, not log(1/2) = −log 2; and logHouse(3) = log 3.
  - *Rows, not entries.* Over ℚ(i), the 1 × 2 matrix (1, i) has rowHt = log(|1| + |±i|) = log 2, while log⁺ of its largest entry is 0.
  - *Rounding halves up.* ⌊1/2⌉ = 1 and ⌊−1/2⌉ = 0 (Mathlib `round_two_inv`, `round_neg_two_inv`).
  - *The Hartley coordinate.* For ℚ(i) and its two embeddings, har(i) = 0 + 1 = 1 under the identity and 0 − 1 = −1 under conjugation; for x = 1 + i, har = 2 under the identity, larger than |x| = √2.
  - *Rolls do nothing at nonpositive times.* ρ_t = id for t ≤ 0, so Ker_t = 0 and Im_t = ⊤ for t ≤ 0, and depth_U(t) = 0 for t ≤ 0.
  - *The direction of the leakage.* leak(U, V) = dim U − dim(U ⊓ V) measures the part of U outside V: leak(⊤, 0) = dim X and leak(0, ⊤) = 0.
  - *The order of a stamp rounds up.* At t = 1/2 and n = 3, m(3) = ⌈3/2⌉ = 2.
- **Formal statements.** `Suggested.lean` states the headline on sizes and prices against the pinned Mathlib, with a matrix over K a Mathlib `Matrix m n K` on finite index types, Arch K the type `K →+* ℂ` and integrality `IsIntegral ℤ`: it defines the row-sum size `rowSumSize` (1.20), `logHouse` and `rowHt` (1.1), the predicate `Clears` and the price `commonPrice` (1.2), and states `rowHt_mul_le`, `rowHt_add_le` (1.1(b)), `exists_clears_of_commonPrice_lt` and `commonPrice_mul_le` (1.2(c)). The other three headlines are about rolling actions on length categories at a scale, about decks of flows, and about weights and gauges; their carriers (internal types, scales and the residue fields R_G, length categories, flows, decks and packets) come from HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII, PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartV and SimultaneousArithmeticRealizationPartII and are in neither the pinned Mathlib nor the pinned Tau Ceti, so the file names them in its docstring and does not state them.

## Layer 1: numbers, fields and parameters

Sizes of numbers and of matrices over a number field, the clearing prices of matrices, guards with the rounding of real matrices, and kits, the integral bases with a bounded Hartley matrix; then, in the collection's universe, station fields, slots and the parameters of a station; and, at its end, the classical row-sum size of a matrix and the comparison of coordinates with conjugates that 1.1 and 1.4 use. The standing hypothesis of 1.1–1.4, 1.20 and 1.21 is that K is a number field and that matrices have finite index sets.

### 1.1 Sizes of numbers and matrices

For a matrix A over K with row set I and column set J, N(A) is the row-sum size of 1.20: the largest, over σ ∈ Arch K and i ∈ I, of the row sums Σ_j |σ(A_ij)|, and 0 when I is empty. Define the row height rowHt(A) = log⁺ N(A) (`rowHt`) and logHouse(x) = log⁺ H(x) for x ∈ K (`logHouse`).

**Statement.**

(a) logHouse and rowHt are ≥ 0. logHouse(x) ≤ r holds exactly when r ≥ 0 and |σ(x)| ≤ e^r for every σ; rowHt(A) ≤ r holds exactly when r ≥ 0 and every row of every σ(A) has ℓ¹ norm at most e^r. logHouse(0) = logHouse(1) = 0, and logHouse(xy) ≤ logHouse(x) + logHouse(y).

(b) rowHt(AB) ≤ rowHt(A) + rowHt(B) (`rowHt_mul_le`); rowHt(0) = rowHt(1) = 0; rowHt(−A) = rowHt(A); rowHt(A + B) ≤ max(rowHt A, rowHt B) + 1 (`rowHt_add_le`); rowHt(xA) ≤ logHouse(x) + rowHt(A) for x ∈ K. Integral matrices contain 0 and 1 and are closed under sums, differences, products and multiplication by algebraic integers.

(c) *The classical half: the row-sum size.* N and its laws are stated in 1.20.

Route (T1).
- (a) log max(1, M) ≤ r exactly when 1 ≤ e^r and M ≤ e^r. For logHouse(xy): H(xy) ≤ H(x)H(y) (Mathlib `NumberField.house_mul_le`) and log⁺(uv) ≤ log⁺u + log⁺v for u, v ≥ 0, since max(1, uv) ≤ max(1, u)·max(1, v).
- (b) log⁺ is monotone on [0, ∞) with log⁺(uv) ≤ log⁺u + log⁺v and log⁺(u + v) ≤ log⁺(2·max(u, v)) ≤ max(log⁺u, log⁺v) + log 2; apply these to the laws of 1.20. As log 2 ≤ 1, the sum law holds with the constant 1, where 1.20 gives log 2. Integrality by the ring operations on algebraic integers.

*Needs:* §1.20; PressureLawsAndTaggedPackets Conventions; Mathlib `NumberField.house`, `NumberField.house_mul_le`, `Real.log`.

Locators: OAI26lib RC/Square/RowHt.lean (logMax, logMax_nonneg, logMax_le, house, Integral, rowHt, house_nonneg, rowHt_nonneg, house_le, house_zero, house_one, house_mul, rowHt_le, rowHt_mul, rowHt_one, rowHt_zero, rowHt_neg, rowHt_add, rowHt_smul, and the closure lemmas of Integral); proved in the collection's Lean development. Comparison: M2 Definition 16.2 (p. 437) and M1 Definition 3.29 (pp. 50–51) take the cost n⁻¹ log⁺ max_τ ‖τ(M)‖_∞ of an integral matrix; rowHt has no factor 1/n (RestrictionSpacesOfStationsPartII divides by n) and no integrality.

*Status:* definitions; T1.

**Checks.**
- *A row sum, not an entry.* Over ℚ(i), A = (1, i) has N(A) = 2 and rowHt(A) = log 2 ≈ 0.6931; a size taken entrywise would give 0.
- *The constant of the sum law is needed.* For A = B = (1) over ℚ, rowHt(A + B) = log 2 > 0 = max(rowHt A, rowHt B), and log 2 ≤ 0 + 1; a sum law without an additive constant fails.
- *The product law is sharp on scalars.* For x = 2 and A = (1) over ℚ, rowHt(xA) = log 2 = logHouse(2) + rowHt(A).
- *No rows.* For A with empty row set, N(A) = 0 and rowHt(A) = 0, which the bound rowHt(AB) ≤ rowHt A + rowHt B respects.

### 1.2 Clearing prices

For a matrix A over K, b ∈ K and r ∈ ℝ, say that *b clears A at r* (`Clears`) if b ≠ 0, b is an algebraic integer, bA is integral, logHouse(b) ≤ r and rowHt(bA) ≤ r. For a family (A_i) of matrices of one shape indexed by a type α, commonPrice(A) (`commonPrice`) is the infimum (in ℝ, `sInf`) of the r for which one b clears every A_i at r; rowPrice(A) is the commonPrice of the family whose only member is A.

**Statement.**

(a) The definitions above.

(b) If b clears A at r, then r ≥ 0 and b clears A at every s ≥ r. For α nonempty, commonPrice(A) ≤ r whenever one b clears every A_i at r. An integral A is cleared by 1 at rowHt(A), so rowPrice(A) ≤ rowHt(A). If a clears A at r and b clears B at s, then ab clears AB at r + s and A + B at r + s + 1, and b clears −B at s.

(c) Let α be finite and nonempty. The set of r of (a) is nonempty and bounded below by 0; commonPrice(A) ≥ 0, and commonPrice(A) < r gives one b clearing every A_i at r (`exists_clears_of_commonPrice_lt`). Termwise, commonPrice(A + B) ≤ commonPrice(A) + commonPrice(B) + 1, commonPrice(−A) = commonPrice(A) and commonPrice(AB) ≤ commonPrice(A) + commonPrice(B) (`commonPrice_mul_le`). Of these statements only the lower bound by 0 needs α nonempty: for α empty the set is all of ℝ, commonPrice(A) = 0, the condition on b is vacuous, and the termwise laws read 0 ≤ 1, 0 = 0 and 0 ≤ 0. A constant family over any nonempty index type has commonPrice equal to the rowPrice of its member. rowPrice(0) = rowPrice(1) = 0, rowPrice(AB) ≤ rowPrice(A) + rowPrice(B), rowPrice(A + B) ≤ rowPrice(A) + rowPrice(B) + 1 and rowPrice(−A) = rowPrice(A).

Route (T1).
- (b) logHouse(b) ≥ 0 gives r ≥ 0. (ab)(AB) = (aA)(bB) and 1.1 give the product. (ab)(A + B) = b(aA) + a(bB) has rowHt at most max(logHouse(b) + r, logHouse(a) + s) + 1 ≤ r + s + 1 by 1.1(b), and logHouse(ab) ≤ r + s.
- (c) The finitely many entries of the A_i have a common denominator: some nonzero b ∈ O_K makes every b·(A_i)_jk integral (Mathlib `IsLocalization.exist_integer_multiples_of_finite`, for O_K → K), and b clears every A_i at max(logHouse(b), max_i rowHt(bA_i)). For sums and products, for ε > 0 clear the two families at their prices plus ε/2 and apply (b); let ε → 0. A constant family has the same set of r as its member. rowPrice(0), rowPrice(1) ≤ rowHt = 0.

*Needs:* §1.1; Mathlib `IsLocalization.exist_integer_multiples_of_finite`, `Real.sInf_of_not_bddBelow`.

Locators: OAI26lib RC/Square/RowPrice.lean (Clear, commonPrice, rowPrice, Clear.nonneg, Clear.mono, commonPrice_le, Integral.clear, Integral.rowPrice_le, Clear.mul, Clear.neg, Clear.add, commonClear_nonempty, commonPrice_exists, commonPrice_nonneg, commonPrice_add, commonPrice_neg, commonPrice_const, commonPrice_mul, and the rowPrice laws); proved in the collection's Lean development. Comparison: M1 Definition 3.29 (pp. 50–51) asks a moderate cost of integral matrices; the scalar denominator b is the library's.

*Status:* definitions; T1.

**Checks.**
- *Integrality is needed for rowPrice ≤ rowHt.* Over ℚ, A = (1/2) has rowHt(A) = log⁺(1/2) = 0, but b clears A only if b ∈ ℤ ∖ {0} with b/2 ∈ ℤ, so |b| ≥ 2 and logHouse(b) ≥ log 2; b = 2 clears A at log 2, and rowPrice(A) = log 2 > rowHt(A).
- *The empty family.* For α empty every r ∈ ℝ qualifies (the condition on b is vacuous), the set is not bounded below and commonPrice = 0 by Mathlib's convention (`Real.sInf_of_not_bddBelow`); this is why the lower bound of (c) asks α nonempty.
- *Prices of units.* rowPrice((1)) = 0 over every K, attained by b = 1.
- *b ≠ 0 is needed.* Without it, b = 0 would clear every matrix at r = 0 (0 is an algebraic integer, logHouse(0) = 0 and rowHt(0) = 0), so every commonPrice of a nonempty family would be 0; with it, rowPrice((1/2)) = log 2 ≈ 0.6931 over ℚ, as in the first Check.
- *Termwise products can be sharp.* Over ℚ, rowPrice((1/2)) = log 2 and rowPrice((1/4)) = log 4, since b clears (1/4) only if 4 divides b; so the product law of (c) holds with equality for (1/2)·(1/2).

### 1.3 Guards and rounding

For a normed ring R put weight(a) = 0 if a = 0 and weight(a) = max(1, ‖a‖) otherwise. A matrix A over R with finite column set is *u-guarded* (u ∈ ℝ) if Σ_j weight(A_ij) ≤ e^u for every row i.

**Statement.**

(a) weight ≥ 0; ‖a‖ ≤ weight(a); weight(a) ≥ 1 for a ≠ 0; weight(a + b) ≤ weight(a) + weight(b); the weight of a finite sum is at most the sum of the weights; weight(ab) ≤ weight(a)·weight(b).

(b) With finite column sets: a u-guarded matrix is v-guarded for v ≥ u; 0 is u-guarded; if A is u-guarded and B is v-guarded, then −A is u-guarded, A + B and A − B are (max(u, v) + 1)-guarded, and AC is (u + v)-guarded for C v-guarded. A row of a u-guarded matrix has Σ_j ‖A_ij‖ ≤ e^u, entries of norm at most e^u and at most e^u nonzero entries. If every ‖A_ij‖ ≤ e^u with u ≥ 0 and the number of columns is at most e^v, A is (u + v)-guarded. A matrix each of whose entries is 0 or the corresponding entry of a u-guarded A is u-guarded. diag(a) with every ‖a_i‖ ≤ e^u and u ≥ 0 is u-guarded. If ‖1‖ = 1, the identity is 0-guarded and a u-guarded square A has Aⁿ nu-guarded. A matrix C whose row i vanishes off the range of an injection f_i, with Σ_j weight(C_(i, f_i(j))) ≤ e^u, is u-guarded.

(c) For a real square matrix A over a finite index set and d ∈ ℕ, the rounding ⌊dA⌉ = (⌊d·A_ij⌉) is an integer matrix; ⌊dM⌉ = dM for an integer matrix M, and ⌊dA⌉ = 0 when every d|A_ij| < 1/2. Let A be u-guarded, B v-guarded and d ≥ 1 (for d = 0 the first and the fourth matrix below are 0, hence guarded). Then dA − ⌊dA⌉ is u-guarded; dA is (log d + u)-guarded; ⌊dA⌉ is (log d + u + 1)-guarded; ⌊d(A + B)⌉ − ⌊dA⌉ − ⌊dB⌉ is (max(u, v) + 2)-guarded; and ⌊dA⌉⌊dB⌉ − d·⌊d(AB)⌉ is (log d + u + v + 3)-guarded. For a u-guarded integer matrix M and an integer vector x with every |x_j| ≤ e^v, every |(Mx)_i| ≤ e^(u + v).

Route (T1).
- (a) By cases on vanishing, with ‖a + b‖ ≤ ‖a‖ + ‖b‖ and ‖ab‖ ≤ ‖a‖‖b‖; a nonzero product has nonzero factors.
- (b) e^u + e^v ≤ 2e^max(u, v) ≤ e^(max(u, v) + 1); Σ_j weight(Σ_l A_il C_lj) ≤ Σ_l weight(A_il)·Σ_j weight(C_lj); nonzero entries weigh at least 1; powers by induction from A⁰ = 1; the injection by reindexing the row sum.
- (c) An entry of dA − ⌊dA⌉ is 0 where A_ij = 0 and has absolute value at most 1/2 elsewhere (Mathlib `abs_sub_round`), so its weight is at most 1 ≤ weight(A_ij). dA = diag(d)·A with diag(d) (log d)-guarded. ⌊dA⌉ = dA − (dA − ⌊dA⌉), guarded by max(log d + u, u) + 1. The sum: ⌊d(A + B)⌉ − ⌊dA⌉ − ⌊dB⌉ = (dA − ⌊dA⌉) + (dB − ⌊dB⌉) − (d(A + B) − ⌊d(A + B)⌉), the first two summands giving max(u, v) + 1, the third, A + B being (max(u, v) + 1)-guarded, giving max(u, v) + 1, and the difference max(u, v) + 2. The product: ⌊dA⌉⌊dB⌉ − d⌊d(AB)⌉ = d(d·AB − ⌊d(AB)⌉) − [(dA − ⌊dA⌉)⌊dB⌉ + dA(dB − ⌊dB⌉)]; the bracket is guarded by max(u + log d + v + 1, log d + u + v) + 1 = log d + u + v + 2, the first term by log d + u + v (AB being (u + v)-guarded), the whole by log d + u + v + 3. The box: |Σ_j M_ij x_j| ≤ e^v·Σ_j |M_ij| ≤ e^(u + v).

*Needs:* Mathlib `round`, `abs_sub_round`, `round_eq_zero_iff`.

Locators: OAI26lib RC/Glaze/Guard.lean (weight, weight_nn, norm_weight, weight_ne, weight_add, weight_sum, weight_mul, Guard and its lemmas mono, zero, neg, add, sub, mul, row, entry, dense, mask, diagonal, one, pow, support, viaRows) and RC/Glaze/Trim.lean (trim, trim_int, trim_zero, err, scaled, snap, err_add, Guard.err_mul, Guard.box); proved in the collection's Lean development. A guard is a row-sum bound in which each nonzero entry weighs at least 1, so that it also counts supports: the collection's variant of the row-sum size of 1.20.

*Status:* definitions; T1.

**Checks.**
- *A guard counts supports.* The 1 × n real row (1/n, …, 1/n) has ℓ¹ norm 1 but weight sum n, so it is (log n)-guarded and, for n ≥ 2, not 0-guarded; a guard defined by the ℓ¹ row norm would call it 0-guarded.
- *Rounding is not additive.* For d = 1 and A = B = (1/2), ⌊A + B⌉ − ⌊A⌉ − ⌊B⌉ = 1 − 1 − 1 = −1, of weight 1, within the guard e^(0 + 2) of (c) (A and B are 0-guarded).
- *Negative guards.* For u < 0, e^u < 1, so a u-guarded matrix is 0: every nonzero entry weighs at least 1.

### 1.4 Kits

Let K be a number field and har_σ (σ ∈ Arch K) its Hartley coordinates. A *kit* of K consists of a ℤ-basis (b_τ)_(τ ∈ Arch K) of O_K, indexed by Arch K, the real matrix H = (har_σ(b_τ))_(σ, τ), a real matrix H′ over Arch K × Arch K with H′H = 1, and a real cost ≥ 0 with every |H_στ| ≤ e^cost and every |H′_στ| ≤ e^cost. Put scaleCost(K) = 2 + log n_K + R_K. *Calibrates* is the statement that some d ∈ ℕ has, for every Galois number field K, a kit of K of cost at most scaleCost(K)^d.

**Statement.**

(a) For a kit: HH′ = 1, and |σ(b_τ)| ≤ e^cost for all σ, τ. For x ∈ O_K with coordinates c (x = Σ_τ c_τ b_τ), Hc = (har_σ x)_σ and H′(har_σ x)_σ = c. If every |c_τ| ≤ B, then every |har_σ x| ≤ n_K e^cost B and every |σ(x)| ≤ n_K e^cost B; if every |har_σ x| ≤ B, then every |c_τ| ≤ n_K e^cost B; if every |σ(x)| ≤ B, then every |c_τ| ≤ n_K e^cost·2B.

(b) *The classical half: coordinates in a basis against conjugates.* The comparison of coordinates in a ℚ-basis of K with the sizes of the conjugates, its form for an ℝ-linear coordinate system on K ⊗_ℚ ℝ, and the bounds on the regular representation are stated in 1.21.

Route (T1).
- (a) H′H = 1 for square real matrices gives HH′ = 1. For y ∈ K, |σ(y)|² = (har_σ(y)² + har_σ̄(y)²)/2, σ̄ the conjugate embedding (for real σ, σ̄ = σ and |σ(y)| = |har_σ(y)|), so |har| ≤ r at σ and σ̄ gives |σ(y)| ≤ r; and |har_σ(y)| ≤ |Re σ(y)| + |Im σ(y)| ≤ 2|σ(y)|. har_σ is additive, so Hc = (har_σ x)_σ and H′Hc = c. Each bound sums n_K = #Arch K terms (Mathlib `NumberField.Embeddings.card`). These are the bounds of 1.21 for φ = (har_σ) and Φ = H, the rows of H and of H′ = Φ⁻¹ having ℓ¹ norms at most n_K e^cost.

*Needs:* §1.21; PressureLawsAndTaggedPackets Conventions; PressureLawsAndTaggedPackets §1.10; Mathlib `NumberField.Embeddings.card`.

Locators: OAI26lib RC/Square/Kit.lean (scaleCost, harMat, Kit, Calibrates, fwd, mul_inv, arch_bound, fwd_mulVec, inv_mulVec, har_size, arch_size, coord_size, repr_size) and RC/Analytic/Hartley.lean (the Hartley coordinate and rdLog, the R_K of scaleCost); proved in the collection's Lean development. The collection's Lean development proves Calibrates with d = 6 (RC/Place/Calibrate.lean, calibrates, through its kit, which exists for every number field, has cost 10(1 + log n_K)² + R_K ≤ 11·scaleCost(K)² ≤ scaleCost(K)^6 and is built from a reduced basis in RC/Place/Frame.lean); that proof is not a target of this roadmap. Comparison: M2 Definition 16.2 and the paragraph after it (pp. 437–438) compare costs through B = (τ(ω_i)) and ‖B‖_∞‖B⁻¹‖_∞, and M1 Definition 3.29 (pp. 50–51) asks moderation of log⁺ max_ij |B_ij| and log⁺ max_ij |(B⁻¹)_ij|; the kit bounds the entries of the Hartley matrix and of an inverse by e^cost, and 1.7(d) asks the cost to be moderate.

*Status:* definitions (Calibrates is a definition); T1.

**Checks.**
- *The kit of ℚ.* Arch ℚ = {id}, b = (1), H = H′ = (1), and cost 0 is allowed; scaleCost(ℚ) = 2 + log 1 + log 1 = 2.
- *The kit of ℚ(i).* With b = (1, i) indexed by (id, conjugation), H = [[1, 1], [1, −1]] and H′ = H/2, all entries of absolute value at most 1, so cost 0 is allowed; scaleCost(ℚ(i)) = 2 + log 2 + (log 4)/2 = 2 + 2 log 2 ≈ 3.386.
- *A constant 1 fails in the Hartley step.* For x = 1 + i ∈ ℤ[i], |σ(x)| = √2 for both σ, while har_id(x) = 2 > √2: a bound of |har_σ x| by max_σ |σ(x)| with constant 1 is false. The route's constant 2 covers it, and √2 would do, since (Re z + Im z)² ≤ 2|z|².

### 1.5 Station fields and internal primes

A *station field* is a Galois number field. An *internal station field* k (HyperfiniteLengthCategories §2.4) carries by ★ its field K_k, its ring of integers, the matrices mat(I, J) over K_k on internal types I, J, the group Gal(K_k/ℚ), the set Arch K_k and, for an internal prime p, the embeddings of K_k into ℂ_p (these three hyperfinite, the Galois group nonempty), with the field and matrix operations (products over hyperfinite J), scalar matrices, integrality of elements and matrices, home(x) = ★logHouse(x), ht(A) = ★rowHt(A), price(A) = ★rowPrice(A), total(f) = ★commonPrice(f) for an internal family f, Full(A) when x ↦ Ax is injective (I hyperfinite), and the casts of internal integers and naturals. Further kits(k) (the ★ of the kits of 1.4), kitCost (the ★ of their cost), dg = ★n_K, rd = ★R_K, and Ram(p) when p divides the discriminant (★). An *internal prime* p is an internal element of the ★ of the set of primes, with nat(p) ∈ ℕˢ, num(p) ∈ ℝˢ its value and log p = hlog num(p).

**Statement.**

(a) The definitions above; price ≥ 0 and price(AB) ≤ price(A) + price(B) for hyperfinite I, J, L; kitCost ≥ 0, dg ≥ 1 and rd ≥ 0.

(b) For an internal prime p: 2 ≤ num(p), 1/2 ≤ log p ≤ num(p) and log p > 0.

Route (T1). Transfer (HyperfiniteLengthCategories §2.5) of 1.2(c), of 2 ≤ p, log 2 ≥ 1/2 (Mathlib `Real.log_two_gt_d9`), log x ≤ x (Mathlib `Real.log_le_self`), n_K ≥ 1 and |d_K| ≥ 1.

*Needs:* §§1.1, 1.2 and 1.4; HyperfiniteLengthCategories 2.4; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategories 3.6; HyperfiniteLengthCategories 3.7; Mathlib `Real.log_two_gt_d9`, `Real.log_le_self`.

Locators: OAI26lib RC/Square/Fields.lean (StationField, NF, HPri, K, O, mat, Gal, arch, fin, scalar, home, ht, price, total, Full, price_nonneg, price_mul), RC/Square/HPrime.lean (hPrimes, HPrime, nat, num, log, num_two_le, log_bounds, log_pos) and RC/Square/Station.lean (kits, kitCost, dg, rd, Ram, dg_ge, rd_nonneg, cost_nonneg); proved in the collection's Lean development.

*Status:* definitions; T1.

**Checks.**
- *Standard values.* For the ★ of ℚ(i): dg = 2, rd = (log 4)/2 = log 2, and Ram(p) holds exactly for p = 2, since d = −4.
- *The prime 2 is the extreme case.* At num(p) = 2, log p = log 2 ≈ 0.6931, between 1/2 and 2.

### 1.6 Stamps, slots and cells

A *stamp* is a band (a, b) with a thickness t > 0 and b ≤ 2a; its *order* at n ∈ ℕ is m(n) = ⌈nt⌉, and s ≤ s′ when a′ ≤ a, b ≤ b′ and t ≤ t′. A *slot* is an internal stamp: a, b, t ∈ ℝˢ with the same conditions. For a slot, ℓ = hlog(b/a), the *fine length* is μ = tℓ, the *slope* is ν = t(1/a − 1/b), the order is m(n) = ★⌈nt⌉ for n ∈ ℕˢ, and self = tν·hlog(2/ℓ); slots s, s′ are *apart* if b ≤ a′ or b′ ≤ a. At a scale g, Mod_g(s) means that a, 1/a and t are moderate at g, and Good_g(s) means Mod_g(s) with 1/t and 1/ℓ moderate at g. A *cell* of s is a pair (l, r) with a ≤ l ≤ r ≤ b; clip(x) = min(b, max(a, x)); for all l, r, μ_s(l, r) = t(hlog clip r − hlog clip l) and ν_s(l, r) = t(1/clip l − 1/clip r). The *restriction* s|(l, r) is the slot with band (l, r) and thickness t when a ≤ l < r ≤ b, and s otherwise.

**Statement.**

(a) The definitions above; the restriction is a slot, since then r ≤ b ≤ 2a ≤ 2l.

(b) 0 < ℓ < 1; μ > 0 and ν > 0; μ/b ≤ ν ≤ μ/a; tν/2 ≤ self ≤ 2t²/a and self > 0; nt ≤ m(n) < nt + 1.

(c) The definitions above of cells, clip, μ_s and ν_s. On a cell, μ_s(l, r) = t·hlog(r/l) and ν_s(l, r) = t(1/l − 1/r); μ_s(a, b) = μ and ν_s(a, b) = ν; μ_s(l, m) + μ_s(m, r) = μ_s(l, r) for all l, m, r, and likewise ν_s; both vanish at l = r and are ≥ 0 for l ≤ r; |μ_s| ≤ μ and |ν_s| ≤ ν. On a cell, t(r − l) ≤ r·μ_s(l, r), l·μ_s(l, r) ≤ t(r − l), l·ν_s ≤ μ_s ≤ r·ν_s and μ_s(l, r) ≤ (t/a)(r − l).

(d) The definition above of the restriction s|(l, r). The thickness of s|(l, r) is t, s|(l, r) ≤ s, its fine length and slope are μ_s(l, r) and ν_s(l, r) on a cell with l < r, and it satisfies Mod_g when s does.

Route (T1).
- (b) 1 < b/a ≤ 2 gives 0 < ℓ ≤ log 2 < 1. ν = t(b − a)/(ab), and 1 − 1/x ≤ log x ≤ x − 1 at x = b/a (Mathlib `Real.one_sub_inv_le_log_of_pos`, `Real.log_le_sub_one_of_pos`) give μ/b ≤ ν ≤ μ/a. 2/ℓ > 2 gives hlog(2/ℓ) ≥ log 2 ≥ 1/2, so self ≥ tν/2; hlog(2/ℓ) ≤ 2/ℓ with ν ≤ tℓ/a gives self ≤ 2t²/a. The ceiling for m(n).
- (c) clip is monotone into [a, b] and fixes the points of a cell; telescoping; 1 − l/r ≤ log(r/l) ≤ r/l − 1; μ_s ≤ (t/l)(r − l) ≤ (t/a)(r − l).
- (d) Transfer of the case split; a ≤ l ≤ r ≤ b ≤ 2a, so l and 1/l are moderate when a and 1/a are.

*Needs:* PressureLawsAndTaggedPackets Conventions; HyperfiniteLengthCategories 2.4; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategories 3.6; HyperfiniteLengthCategories 3.7; HyperfiniteLengthCategoriesPartII 1.2; Mathlib `Real.one_sub_inv_le_log_of_pos`, `Real.log_le_sub_one_of_pos`, `Nat.ceil`.

Locators: OAI26lib RC/Square/Stamp.lean (Stamp, Stamp.m, HB, Slot, ell, mu, nu, m, Apart, Mod, Good, self, ell_lt, mu_pos, nu_pos, nu_bounds, self_bounds, self_pos, m_bounds) and RC/Lens/Cell.lean (Cell, clip, muOn, nuOn, clip_bounds, clip_fix, muOn_full, nuOn_full, muOn_add, nuOn_add, muOn_self, nuOn_self, muOn_nonneg, nuOn_nonneg, Cell.ratio, Cell.mu_le, abs_muOn, abs_nuOn, trim, trim_t, trim_le, Cell.trim_mu, Cell.trim_nu, Mod.trim); proved in the collection's Lean development. Comparison: M2 Definition 16.3 (p. 438) and M1 Definition 3.30 (p. 51) have μ = tλ and ν = t∫ s⁻¹ dlog s = t(1/a − 1/b) over the band, as here; they cap λ at a constant in [0.54, 0.58] where the library asks b ≤ 2a, and take nt integral where the library has ⌈nt⌉; self is the scale of their bound Ctν·log(2/λ).

*Status:* definitions; T1.

**Checks.**
- *A computed stamp.* a = 1, b = 2, t = 1: ℓ = log 2 ≈ 0.6931 = μ, ν = 1/2, and self = (1/2)·log(2/log 2) ≈ (1/2)(1.0597) ≈ 0.5298; the bounds read μ/b ≈ 0.3466 ≤ 1/2 ≤ 0.6931 ≈ μ/a and 0.25 ≤ 0.5298 ≤ 2.
- *The cap.* The band (1, 3) with any thickness is not a stamp (3 > 2·1); its ℓ = log 3 > 1 would violate (b).
- *The sign of the slope.* ν_s(l, r) = t(1/l − 1/r) > 0 for a ≤ l < r ≤ b; the reversed difference t(1/r − 1/l) would be negative and break μ_s ≤ r·ν_s.
- *Clipping outside the band.* For s = ((1, 2), t = 1), μ_s(0, 3) = log 2 − log 1 = μ, so the clipped fine length of a pair containing the band is the whole fine length.

### 1.7 Roofs and the parameters of a station

**Statement.**

(a) A *roof* over a scale G consists of scales ⊥ < r < h < G, an element bar ∈ ℝˢ with bar > 0 moderate at r, a hyperfinite set primes of internal primes, light at r, and a subset pays ⊆ primes. Then 1 ≺ v(r), 1 ≺_v(r) v(h) and 1 ≺_v(h) v(G); primes is light at G, and pays is light at r and at G.

(b) *Ambient data*: an internal station field k, internally totally complex, with an internal kit, and K0 ∈ ℝˢ with 1 ≤ K0 ≼ 1.

(c) *Settings*: scales G ≤ sharp, h, r and u, and bar ∈ ℝˢ, with ⊥ < u, 1 ≺_v(u) bar, bar > 0, bar moderate at r and r < h < G; n, T ∈ ℕˢ with 1 ≺_v(sharp) T and T⁴ ≺_v(sharp) n; a hyperfinite nonempty internal type L of lanes, of any size; a hyperfinite set primes of internal primes, light at u, with log p moderate at u for every p ∈ primes; a marked q ∈ primes; and a flag roomy (false unless stated). Then u < r, so ⊥ < u < r < h < G ≤ sharp; primes is light at r and at G; n > 0; |L|ₕ ≥ 1; and (h, r, bar, primes, primes) is a roof over G.

(d) Ambient data and settings *fit* when log dg, rd and the cost of the kit are moderate at u and every p with Ram(p) lies in primes. *Station parameters* z are ambient data and settings that fit. Put mat = mat(L, L), ent(z) = dg·|L|ₕ·n and area(z) = ent(z)·n.

Route (T1).
- (a) The three relations unfold ⊥ < r < h < G (HyperfiniteLengthCategoriesPartII §1.2(c), with v(⊥) = 2). A set light at r has a cardinality moderate at r (HyperfiniteLengthCategoriesPartII §4.12(a)), hence at G (HyperfiniteLengthCategoriesPartII §1.2(d)), and subsets of light sets are light.
- (c) bar is moderate at r and, as 1 ≺_v(u) bar, not moderate at u. If r ≤ u held, bar would be moderate at u (HyperfiniteLengthCategoriesPartII §1.2(d)); the order of scales being linear (HyperfiniteLengthCategoriesPartII §1.2(c)), u < r. A set light at u is light at r and at G as in (a). T⁴ ≺_v(sharp) n gives |n| > |T|⁴ ≥ 0 (HyperfiniteLengthCategoriesPartII §1.1(b)), so n > 0. |L|ₕ ≥ 1 by transfer of Nat.card ≥ 1 for a finite nonempty type (HyperfiniteLengthCategories §2.5).

*Needs:* §§1.5 and 1.6; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategories 3.6; HyperfiniteLengthCategoriesPartII 1.1; HyperfiniteLengthCategoriesPartII 1.2; HyperfiniteLengthCategoriesPartII 4.12.

Locators: OAI26lib RC/Square/Roof.lean (Roof, gaps_r, gaps_h, primes_light, pays_subset, pays_light) and RC/Square/Station.lean (Ambient, Settings, roof, r_small, g_small, n_pos, Fits, Params, mat, ent, area); proved in the collection's Lean development. Comparison: M2 16.1.2 (p. 437) takes K standard, while M1 Definition 3.29 (pp. 50–51) and the library take an internal Galois field with log n_K, R_K and the basis bounds moderate (the library: at u, with k totally complex); M2's prime menu contains 2 and the ramified primes, the library's the ramified primes and q; M2 asks 1/n and (log N)/n negligible at the fine scale for N lanes, the library T⁴ ≺ n at sharp with L unbounded.

*Status:* definitions; T1.

**Checks.**
- *u < r is forced.* No settings have r ≤ u: bar would be moderate at u by HyperfiniteLengthCategoriesPartII §1.2(d), against 1 ≺_v(u) bar.
- *Computed sizes.* For dg = 2, |L|ₕ = 1 and n = N: ent(z) = 2N and area(z) = 2N².

### 1.20 The row-sum size of a matrix over a number field

Let K be a number field. For a matrix A over K with finite row set I and finite column set J, the *row-sum size* N(A) (`rowSumSize`) is the largest, over σ ∈ Arch K and i ∈ I, of the row sums Σ_j |σ(A_ij)|, and N(A) = 0 when I is empty: N(A) is the largest ℓ^∞ operator norm of the complex matrices σ(A) (Mathlib `Matrix.linfty_opNorm_def`).

**Statement.** N(A) ≥ 0, N(AB) ≤ N(A)·N(B), N(A + B) ≤ N(A) + N(B), N(xA) ≤ H(x)·N(A) for x ∈ K, N(−A) = N(A), N(0) = 0, N(1) = 1 on a nonempty index set, and N of the 1 × 1 matrix (x) is H(x).

Route (T1). At each σ the row-sum norm of complex matrices is submultiplicative (for each row, Σ_j |Σ_l a_il b_lj| ≤ Σ_l |a_il| Σ_j |b_lj|; Mathlib `Matrix.linfty_opNNNorm_mul`), subadditive, and scales by |σ(x)| under multiplication by x, since σ is a ring map; take the maximum over σ. The 1 × 1 case is the definition of H.

*Needs:* Mathlib `NumberField.house`, `Matrix.linfty_opNorm_def`, `Matrix.linfty_opNNNorm_mul`.

This is the general row-sum size of a matrix over a number field. It belongs with the sizes of algebraic numbers (the house and its laws) of the roadmap on linear forms in logarithms; this roadmap states it in a section of its own, which 1.1(c) recalls (Scope and ownership).

*Status:* definitions; T1.

**Checks.**
- *Rows, not columns.* Over ℚ(i), the 2 × 1 column with entries 1 and i has row sums 1 and 1, so N = 1, while its transpose (1, i) has N = 2; a size taken by column sums (the ℓ¹ operator norm) would exchange the two values.
- *The identity needs a nonempty index set.* On I = J = ∅ the identity matrix has no rows and N(1) = 0; on a nonempty index set every row of every σ(1) has one entry 1, so N(1) = 1.

### 1.21 Coordinates in a basis against conjugates; the regular representation

Let K be a number field of degree d with embeddings σ_1, …, σ_d into ℂ, extended ℝ-linearly to K ⊗_ℚ ℝ, let ω_1, …, ω_d be a ℚ-basis of K, Ω = (σ_i(ω_j)) ∈ M_d(ℂ), and ‖M‖_∞ = max_i Σ_j |M_ij|.

**Statement.**
- Ω is invertible, and for c ∈ ℝ^d and x = Σ_j c_j ω_j: max_i |σ_i x| ≤ ‖Ω‖_∞·max_j |c_j| and max_j |c_j| ≤ ‖Ω⁻¹‖_∞·max_i |σ_i x|.
- The same holds for an ℝ-linear isomorphism φ : K ⊗_ℚ ℝ → ℝ^d, with the matrix Φ = (φ_i(ω_j)), which is invertible, in place of (σ_i) and Ω.
- For a D × L matrix A over K (finite index sets) and x ∈ K^L all of whose coordinates in ω have absolute value at most C, every coordinate in ω of every entry of Ax has absolute value at most ‖Ω⁻¹‖_∞·‖Ω‖_∞·N(A)·C, N the row-sum size of 1.20.
- The regular representation R of K in the basis ω is Mathlib's `Algebra.leftMulMatrix`, an injective homomorphism of ℚ-algebras K → M_d(ℚ) whose entry R(a)_jk is the j-th coordinate of a·ω_k (Mathlib `Algebra.leftMulMatrix_eq_repr_mul`, `Algebra.leftMulMatrix_injective`). Its entries satisfy |R(a)_jk| ≤ ‖Ω⁻¹‖_∞·‖Ω‖_∞·max_i |σ_i a|. R(a) has integer entries exactly when a·Λ ⊆ Λ for Λ = ℤω_1 + ⋯ + ℤω_d, so R restricts to an injective ring homomorphism O → M_d(ℤ) when ω is a ℤ-basis of an order O of K, in particular of O_K.

Route (T1). (σ_i x)_i = Ωc. The transpose of Ω times Ω is the trace matrix (Tr(ω_j ω_k)), whose determinant, the discriminant of ω, is nonzero since K/ℚ is separable (Mathlib `Algebra.discr_not_zero_of_basis`, `Algebra.discr_eq_det_embeddingsMatrixReindex_pow_two`); so Ω is invertible. φ(x) = Φc, and Φ is invertible because ω is an ℝ-basis of K ⊗_ℚ ℝ. |(Mv)_i| ≤ (Σ_j |M_ij|)·max_j |v_j| for M = Ω, Ω⁻¹, Φ, Φ⁻¹ (Mathlib `Matrix.linfty_opNorm_mulVec`). σ_i((Ax)_r) = Σ_l σ_i(A_rl)·σ_i(x_l), each row of σ_i(A) having ℓ¹ norm at most N(A). The k-th column of R(a) holds the coordinates of a·ω_k, and |σ_i(a·ω_k)| ≤ |σ_i a|·‖Ω‖_∞; the k-th column is integral exactly when a·ω_k ∈ Λ.

*Needs:* §1.20; Mathlib `Algebra.discr_not_zero_of_basis`, `Algebra.discr_eq_det_embeddingsMatrixReindex_pow_two`, `Algebra.leftMulMatrix`, `Algebra.leftMulMatrix_eq_repr_mul`, `Algebra.leftMulMatrix_injective`, `Matrix.linfty_opNorm_mulVec`.

This is the general comparison of coordinates in a basis with the sizes of the conjugates. It belongs, after the row-sum size of 1.20, with the sizes of algebraic numbers of the roadmap on linear forms in logarithms; this roadmap states it in a section of its own, which 1.4(b) recalls (Scope and ownership). Mathlib has the regular representation and, for its chosen integral basis, the second inequality with a constant depending on K (`NumberField.house.basis_repr_norm_le_const_mul_house`, through `NumberField.basisMatrix` and `NumberField.inverse_basisMatrix_mulVec_eq_repr`); 1.21 is the statement for every ℚ-basis and every ℝ-linear coordinate system, with explicit constants, and the bounds on the entries of R.

*Status:* T1.

**Checks.**
- *The regular representation of i.* In the basis (1, i) of ℚ(i), R(i) = [[0, −1], [1, 0]]; Ω = [[1, i], [1, −i]] has ‖Ω‖_∞ = 2 and Ω⁻¹ = [[1/2, 1/2], [−i/2, i/2]] has ‖Ω⁻¹‖_∞ = 1, so 1.21 bounds the entries of R(i) by 1·2·max_σ |σ(i)| = 2, and they are at most 1.

### Examples

The kits of ℚ and ℚ(i) with cost 0 (1.4); the stamp ((1, 2), t = 1) with ℓ = μ = log 2, ν = 1/2 and self ≈ 0.5298 (1.6); rowPrice((1/2)) = log 2 over ℚ (1.2); the row (1, i) and its transpose, of row-sum sizes 2 and 1 (1.20); the regular representation of i in the basis (1, i) (1.21).

### Dependencies

1.1 needs 1.20 and PressureLawsAndTaggedPackets Conventions. 1.2 needs 1.1. 1.3 needs Mathlib only. 1.4 needs 1.21, PressureLawsAndTaggedPackets Conventions and PressureLawsAndTaggedPackets §1.10. 1.5 needs 1.1, 1.2, 1.4, HyperfiniteLengthCategories 2.4, HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategories 3.6 and HyperfiniteLengthCategories 3.7. 1.6 needs PressureLawsAndTaggedPackets Conventions, HyperfiniteLengthCategories 2.4, HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategories 3.6, HyperfiniteLengthCategories 3.7 and HyperfiniteLengthCategoriesPartII 1.2. 1.7 needs 1.5, 1.6, HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategories 3.6, HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 1.2 and HyperfiniteLengthCategoriesPartII 4.12. 1.20 needs Mathlib only. 1.21 needs 1.20.

## Layer 2: rolling actions and free bars

A rolling action lets the nonnegative times of the residue field act on a length category by endomorphisms that preserve every zone. Images and preimages under the rolls form a Galois connection, and the dimension of the rolled image of a subobject defines its depth, a concave function of time. Free bars are the subobjects whose depth grows linearly up to a length B and then stops: the counterpart, with times in R_G, of the modules of type (B^m) over a discrete valuation ring with the rolls acting as powers of a uniformiser. Throughout, C is a length category at a scale G with signature kx (HyperfiniteLengthCategoriesPartIII §2.4), and 0 denotes the least subobject ⊥ of an object.

### 2.8 Rolls

**Statement.**

(a) A *rolling action* on C gives, for each precision s, wire A and t ∈ R_G, a map x ↦ ρ_t(x) on the pins of A at s; for a zone U of A, a zone push(U, t); and for zones U, V of A, a zone pull(U, t, V); such that: ρ_t(x) = x for t ≤ 0; ρ_u(ρ_t x) = ρ_(t + u)(x) for t, u ≥ 0; ρ_t is additive; f(ρ_t x) = ρ_t(f x) for every arrow f; every zone containing x contains ρ_t(x); x ∈ push(U, t) exactly when x = ρ_t(y) for some y ∈ U, and x ∈ pull(U, t, V) exactly when x ∈ U and ρ_t(x) ∈ V (memberships at every precision); dim pull(U, t, V) = dim U − leak(push(U, t), V); and ρ_t (for each s and t, as a family over the wires), push and pull are legal.

(b) For an object X, ρ_t acts on the elements of X at each precision, legally and additively, with ρ_t = id for t ≤ 0, ρ_u ρ_t = ρ_(t + u) for t, u ≥ 0 and ρ_t ρ_u = ρ_u ρ_t. For a subobject U: ρ_t(U) = push(U, t) ⊔ den is the subobject of the ρ_t(y), y ∈ U, and ρ_t⁻¹(U) = pull(num, t, U) the subobject of the x with ρ_t(x) ∈ U; Ker_t(X) = ρ_t⁻¹(0) and Im_t(X) = ρ_t(⊤). All are legal.

(c) ρ_t(U) ≤ V exactly when U ≤ ρ_t⁻¹(V), also at each precision: a Galois connection, so both are monotone, ρ_t(0) = 0, ρ_t⁻¹(⊤) = ⊤, ρ_t preserves ⊔ and ρ_t⁻¹ preserves ⊓. U ≤ ρ_t⁻¹(U) and ρ_t(U) ≤ U; ρ_t(U ⊓ ρ_t⁻¹V) = ρ_t(U) ⊓ V; ρ_t⁻¹(U ⊔ ρ_t V) = ρ_t⁻¹(U) ⊔ V. Both are the identity for t ≤ 0 and compose additively for t, u ≥ 0; ρ_u(U) ≤ ρ_t(U) and ρ_t⁻¹(U) ≤ ρ_u⁻¹(U) for t ≤ u. leak(ρ_t U, V) = leak(U, ρ_t⁻¹V); leak(ρ_t U, ρ_t V) ≤ leak(U, V) and leak(ρ_t⁻¹U, ρ_t⁻¹V) ≤ leak(U, V).

(d) Im_t is antitone and Ker_t monotone in t, with Im_0 = ⊤ and Ker_0 = 0; ρ_t(ρ_t⁻¹U) = Im_t ⊓ U and ρ_t⁻¹(ρ_t U) = Ker_t ⊔ U; dim ρ_t(U) = dim U − dim(U ⊓ Ker_t); dim ρ_t⁻¹(U) = dim X − leak(Im_t, U); dim Ker_t + dim Im_t = dim X.

(e) A map f : X → Y commutes with ρ_t on elements; f(ρ_t U) = ρ_t(f U) and f⁻¹(ρ_t⁻¹V) = ρ_t⁻¹(f⁻¹V); f(Im_t X) = ρ_t(range f) and f⁻¹(Ker_t Y) = ρ_t⁻¹(ker f); f maps Ker_t into Ker_t and Im_t into Im_t. Descending wire maps and the projections of X × Y commute with ρ_t.

Route (T1).
- (b) num and den are stable under ρ_t, since every zone containing a pin contains its roll; view(p) ↦ view(ρ_t p) is well defined, since p − q ∈ den gives ρ_t(p − q) ∈ den.
- (c) Memberships at every precision. Through zones, leak(ρ_t U, V) = dim U − dim(U ⊓ ρ_t⁻¹V) by the dimension axiom of pull; the two inequalities from the monotonicity of the leakage (HyperfiniteLengthCategoriesPartIII §2.8(a)) through the Galois connection, or from the inequality for images and preimages of relations (HyperfiniteLengthCategoriesPartIII §3.14(b)).
- (d) Elementwise; dim ρ_t(U) = leak(ρ_t U, 0) = leak(U, Ker_t), and leak(Im_t, U) = leak(⊤, ρ_t⁻¹U).
- (e) The graph of f is a subobject of X × Y (HyperfiniteLengthCategoriesPartIII §3.12(a)), hence stable under ρ_t: with (x, f x) it contains (ρ_t x, ρ_t f x), so f(ρ_t x) = ρ_t(f x).

*Needs:* HyperfiniteLengthCategoriesPartIII 2.4; HyperfiniteLengthCategoriesPartIII 2.6; HyperfiniteLengthCategoriesPartIII 2.7; HyperfiniteLengthCategoriesPartIII 2.8; HyperfiniteLengthCategoriesPartIII 3.9; HyperfiniteLengthCategoriesPartIII 3.10; HyperfiniteLengthCategoriesPartIII 3.12; HyperfiniteLengthCategoriesPartIII 3.14; Mathlib `GaloisConnection`.

Locators: OAI26lib RC/HX/Roll.lean (Rolls, roll, rollPre, roll_nonpos, roll_roll, add_roll, act_roll, roll_mem, mem_roll, mem_rollPre, dim_rollPre, roll_comm, back, zone_roll, zone_back, leak_roll, and the legality lemmas) and RC/HX/RollOps.lean (roll_gc, roll_mono, back_mono, roll_bot, back_top, le_back, roll_le_self, roll_sup, back_inf, roll_inf_back, back_sup_roll, roll_roll, back_back, roll_anti, back_mono_time, leak_roll_le, leak_back_le, rollKer, rollIm, rollIm_anti, rollKer_mono, roll_back, back_roll, dim_roll, dim_back, dim_rollKer_add_rollIm, image_roll, preimage_back, image_rollIm, preimage_rollKer, fst_roll, snd_roll); proved in the collection's Lean development. (c) is the Galois connection of image and preimage under the additive ρ_t, as for submodules and a linear map (Mathlib `Submodule.gc_map_comap`); the action itself, with times in R_G, is the collection's. Comparison: M2 §7.5.5 (p. 160) gives each place an action T_t by length-preserving equivalences with transitions T_t → id and towers on bars; the library has one action by endomorphisms, with images and preimages for the transitions.

*Status:* definitions; T1.

**Checks.**
- *The classical model at integer times.* For X = ℤ/p³ over ℤ_p with ρ_t multiplication by p^t (t ∈ ℕ) and dim the length, Ker_1 = p²ℤ/p³ℤ of length 1 and Im_1 = pℤ/p³ℤ of length 2, so dim Ker_1 + dim Im_1 = 3 = dim X; every submodule is stable under ρ_t, as (a) asks of zones.
- *Zones must be stable.* On k² over a field, with every subspace a zone, the shift (x, y) ↦ (0, x) is additive and nilpotent but is not a roll: the zone k·(1, 0) contains (1, 0) and not its image (0, 1). In the classical model above every submodule is stable, because ρ_t is multiplication by a scalar of the ring.

### 2.9 Depth and free bars

In C with a rolling action, for a subobject U of an object X and t ∈ R_G, the *depth* is depth_U(t) = dim U − dim ρ_t(U), which equals dim(U ⊓ Ker_t) by 2.8(d); depth_X = depth_⊤. U is a *free bar* of length B and mass m, written Free(U, B, m), if B ≥ 0 and dim ρ_t(U) = (B − t⁺)⁺·m for every t ∈ R_G; X is free if ⊤ is.

**Statement.**

(a) Free(U, B, m) gives: dim U = Bm; m ≥ 0 if B > 0; depth_U(t) = min(t⁺, B)·m; ρ_B(U) = 0; U ⊓ Ker_t = ρ_(B − t)(U); and Free(ρ_t U, (B − t⁺)⁺, m). If X is free of length B, then Ker_t = Im_(B − t) and Im_t = Ker_(B − t); if U is free (B, m) in X free (B, k), then U ⊓ Im_t = ρ_t(U) and leak(U, Im_t) = min(t⁺, B)·m.

(b) depth is monotone in U and in t, 0 ≤ depth_U ≤ dim U and depth_U(0) = 0; depth_(ρ_s U)(t) = depth_U(s + t) − depth_U(s) for s, t ≥ 0. *Concavity:* for 0 ≤ a ≤ x ≤ b, (b − x)·depth(a) + (x − a)·depth(b) ≤ (b − a)·depth(x); hence s·depth(t) ≤ t·depth(s) for 0 ≤ s ≤ t. depth_(f(U)) ≤ depth_U for every map f.

(c) *Nakayama.* If ρ_B(U) = 0, s > 0 and U ≤ ρ_s(U), then U = 0. If ρ_B(U) ≤ V, s > 0 and U ≤ ρ_s(U) ⊔ V, then U ≤ V.

(d) *Criteria.* If B ≥ 0 and dim ρ_t(U) = (B − t)m for 0 ≤ t ≤ B, then Free(U, B, m). If ρ_B(U) = 0 and dim U = Bm, then dim ρ_t(U) ≤ (B − t)m for 0 ≤ t ≤ B (the chord), and U is free (B, m) as soon as one of the following holds: B ≥ 0 and dim ρ_t(U) ≥ (B − t)m on [0, B]; (B − s)m ≤ dim ρ_s(U) for one s with 0 < s < B; U ⊓ Ker_s ≤ ρ_(B − s)(U) for one s with 0 < s < B. The same holds for objects.

Route (T1).
- (a) t = 0 gives dim U = Bm. ρ_B(U) has dimension 0, hence is 0 (HyperfiniteLengthCategoriesPartIII §3.9(c)). For U ⊓ Ker_t: if t ≤ 0 both sides are 0; if t ≥ B both are U; for 0 ≤ t ≤ B, ρ_(B − t)(U) ≤ U ⊓ Ker_t because ρ_t ρ_(B − t) = ρ_B kills U, and both have dimension t·m, so they are equal (HyperfiniteLengthCategoriesPartIII §3.9(c)). Rolls compose, which gives the rolled bar. In X free (B, k): Ker_t = ⊤ ⊓ Ker_t = Im_(B − t), and U ⊓ Im_t = U ⊓ Ker_(B − t) = ρ_t(U).
- (b) Monotonicity through dim(U ⊓ Ker_t). *Midpoint inequality:* for 0 ≤ a ≤ x and b = 2x − a, ρ_x(U) ≤ ρ_a(U) and monotonicity in U at time x − a give depth(b) − depth(x) ≤ depth(x) − depth(a). *Concavity:* φ(y) = (b − a)depth(y) − (b − y)depth(a) − (y − a)depth(b) is a legal map on [a, b] with φ(a) = φ(b) = 0; let y minimise it there (HyperfiniteLengthCategoriesPartII §3.9(c), applied to −φ). If 2y ≤ a + b, the midpoint inequality at (a, y, 2y − a) gives φ(2y − a) + φ(a) ≤ 2φ(y), the affine terms cancelling, so φ(y) ≤ φ(2y − a) ≤ 2φ(y) and φ(y) ≥ 0; if 2y ≥ a + b, the same at (2y − b, y, b). So φ(x) ≥ 0. The ratio form is the case a = 0. Images: depth_(f(U))(t) = leak(fU, ρ_t fU) = leak(fU, f(ρ_t U)) ≤ leak(U, ρ_t U) (HyperfiniteLengthCategoriesPartIII §3.14(b)).
- (c) If B ≤ s, U ≤ ρ_s(U) ≤ ρ_B(U) = 0. Otherwise 0 < s < B, and s·depth(B) ≤ B·depth(s) with depth(B) = dim U and depth(s) = 0 gives dim U = 0. Modulo V, apply this to the image of U in X/V (HyperfiniteLengthCategoriesPartIII §3.14(a)).
- (d) The first by cases on t ≤ 0, 0 ≤ t ≤ B, t ≥ B. The chord: t·depth(B) ≤ B·depth(t), that is tBm ≤ B(Bm − dim ρ_t(U)), divided by B > 0 (for B = 0, U = ρ_0(U) = 0). One time: for s ≤ t ≤ B, depth(t) ≤ (t/s)·depth(s) ≤ tm; for 0 ≤ t ≤ s, concavity at (t, s, B) gives (B − s)·depth(t) ≤ (B − t)sm − (s − t)Bm = t(B − s)m. The kernel form: dim ρ_s(U) = dim U − dim(U ⊓ Ker_s) ≥ Bm − dim ρ_(B − s)(U) ≥ (B − s)m by the chord.

*Needs:* §2.8; HyperfiniteLengthCategoriesPartII 3.9; HyperfiniteLengthCategoriesPartIII 3.9; HyperfiniteLengthCategoriesPartIII 3.12; HyperfiniteLengthCategoriesPartIII 3.14; ClassicalArithmeticCompletion §§3.4, 3.41 and 3.68.

*The classical half.* With ρ_t multiplication by π^t (t ∈ ℕ) on a finitely generated module M killed by a power of π, over a principal ideal domain R with prime π, and dim the length, depth_M is t ↦ ℓ(M/π^tM) and the free bars of length B and mass m are the modules of type (B^m), M ≅ (R/π^B)^m; the increments of depth_M are the numbers of cyclic summands of order at least π^t, which the proof of Con25PID Theorem 5.7 (p. 16) counts as dimensions of π^(t−1)M/π^tM over R/(π); the first increment, depth_M(1), is the number of cyclic summands, an invariant of M by Con25PID Example 5.32 (p. 23). That classical statement, with its concavity, Nakayama and the criterion for type (B^m) at one time, is ClassicalArithmeticCompletion §3.68, which rests on the structure theorem ClassicalArithmeticCompletion §3.41 and the count of invariant factors of ClassicalArithmeticCompletion §3.4; (a)–(d) are the collection's form for an action with times in R_G, concavity coming from the midpoint inequality and a minimum of a legal map. The routes of (a)–(d) use none of these three sections, which serve this comparison and the Checks below.

Locators: OAI26lib RC/HX/Bar.lean (Sub.depth, Sub.depth_ker, Sub.Free, Free, mass_nonneg, kill, inf_ker, roll, dim_rollIm, inf_rollIm, leak_rollIm) and RC/HX/BarDepth.lean (exists_min, depth_mono, depth_mono_time, depth_nonneg, depth_le, depth_zero, depth_roll, half, depth_concave, depth_ratio, depth_image_le, eq_bot_of_full_roll, le_of_full_roll, free_of_interval, roll_chord, free_of_lower, free_of_one, free_of_ker); proved in the collection's Lean development. Comparison: M1 Definition 3.29 (pp. 50–51) and M2 §7.5.5 (p. 160), where lengths scale by the width of a bar under reduction and splitting a bar at an interior point yields a short exact sequence whose subobject is the later part; here the later part is ρ_t(U).

*Status:* definitions; T1.

**Checks.**
- *A computed free bar.* X = (ℤ/p³)² with ρ_t = p^t (t ∈ ℕ): dim ρ_t(X) = 2(3 − t) for 0 ≤ t ≤ 3, so X is free of length 3 and mass 2, and depth(1) = ℓ(X[p]) = 2 = min(1, 3)·2.
- *ρ_B(U) = 0 is needed in the criteria.* M = ℤ/p ⊕ ℤ/p⁵ has ℓ(M) = 6 = 3·2 and ℓ(pM) = ℓ(ℤ/p⁴) = 4 ≥ (3 − 1)·2, so the one-time inequality holds at s = 1, yet M is not of type (3²): p³M ≠ 0.
- *Nakayama needs ρ_B(U) = 0.* Over ℤ with ρ_t multiplication by p^t (t ∈ ℕ) and dim the length, M = ℤ/q for a prime q ≠ p has length 1 and p·M = M ≠ 0, so M ≤ ρ_s(M) for every s > 0, yet M ≠ 0 and no B has p^B M = 0. The same module shows why the classical half asks M killed by a power of π: here depth_M(1) = ℓ(M/pM) = 0, while M has one cyclic summand.
- *Concavity in the classical model.* For ℤ/p ⊕ ℤ/p³, depth(t) for t = 0, 1, 2, 3, 4 is 0, 2, 3, 4, 4, with increments 2, 1, 1, 0, nonincreasing.

### 2.10 Exactness of free bars

Let f : X → Y be a map and U, V subobjects of X.

**Statement.**

(a) depth_(f(U))(t) = leak(U, ker f ⊔ ρ_t U) and dim ρ_t(f U) = leak(ρ_t U, ker f).

(b) If U ≤ V are free (B, m) and (B, k), then U ⊓ ρ_t(V) = ρ_t(U).

(c) Free(U ⊓ ker f, B, m), Free(f U, B, k) and ρ_B(U) = 0 give Free(U, B, m + k). Free(U, B, m) and Free(U ⊓ ker f, B, k) give Free(f U, B, m − k). Free(U, B, m) and Free(f U, B, k) give ρ_t(U) ⊓ ker f = ρ_t(U ⊓ ker f) and Free(U ⊓ ker f, B, m − k).

(d) For f injective, f(U) is free (B, m) exactly when U is. U as an object is free (B, m) exactly when U is, with the same depth. depth_(X/U)(t) = leak(⊤, U ⊔ Im_t). If U is free (B, m) in X free (B, k), then X/U is free (B, k − m).

(e) Free(U, B, m) and dim U = Bk give Free(U, B, k), and Free(U, B, dim U/B) holds (with x/0 = 0). Free(U ⊔ V, B, k), U ⊓ V = 0 and dim U = Bm give Free(U, B, m).

(f) Free(U, B, m), 0 ≤ t ≤ B and U ⊓ ker f = ρ_t(U) give Free(f U, t, m). For U free (B, m) in X free (B, k) and 0 ≤ t ≤ B, the image of U in X/Im_t is free (t, m); X free (B, m) gives X/Im_t free (t, m) for 0 ≤ t ≤ B.

Route (T1).
- (a) f(ρ_t U) = ρ_t(f U) (2.8(e)), and leak(f U, f(ρ_t U)) = leak(U, f⁻¹f(ρ_t U)) = leak(U, ker f ⊔ ρ_t U) (HyperfiniteLengthCategoriesPartIII §3.12(b), (d)); dim f(W) = leak(W, ker f) by rank–nullity.
- (b) Both sides are U ⊓ Ker_(B − t), by 2.9(a) for U and for V.
- (c) First: ρ_t(U ⊓ ker f) ≤ ρ_t(U) ⊓ ker f and rank–nullity give dim ρ_t(U) ≥ (B − t)(m + k) on [0, B], with dim U = B(m + k); then 2.9(d). Second: ρ_t(U ⊓ ker f) = ρ_t(U) ⊓ ker f by (b) inside U, then (a). Third: if x = ρ_t(y) ∈ ker f with y ∈ U, then f(y) ∈ f U ⊓ Ker_t = ρ_(B − t)(f U) = f(ρ_(B − t) U) = f(U ⊓ Ker_t), so f(y) = f(z) with z ∈ U and ρ_t z = 0, and x = ρ_t(y − z) with y − z ∈ U ⊓ ker f; the masses by rank–nullity.
- (d) dim f(W) = dim W for injective f; the inclusion of U and the projection X → X/U, whose kernel is U (HyperfiniteLengthCategoriesPartIII §3.14(a)); the quotient by the second clause of (c) with U = ⊤.
- (e) Bm = dim U = Bk gives m = k if B > 0, and for B = 0 both conditions say dim ρ_t(U) = 0; the mass dim U/B is the case k = dim U/B (for B = 0, dim U = 0). For summands: ρ_B(U) ≤ ρ_B(U ⊔ V) = 0 and likewise for V, dim V = B(k − m), dim ρ_t(U) + dim ρ_t(V) ≥ dim ρ_t(U ⊔ V) = (B − t)k, and the chord for V.
- (f) For 0 ≤ r ≤ t, ρ_r(U) ⊓ ker f = ρ_t(U), so dim ρ_r(f U) = (B − r)m − (B − t)m = (t − r)m; 2.9(d). The quotient forms take f the projection to X/Im_t, using U ⊓ Im_t = ρ_t(U) (2.9(a)).

*Needs:* §§2.8 and 2.9; HyperfiniteLengthCategoriesPartIII 3.12; HyperfiniteLengthCategoriesPartIII 3.13; HyperfiniteLengthCategoriesPartIII 3.14.

Locators: OAI26lib RC/HX/BarExact.lean (depth_image, dim_roll_image, Free.inf_roll, free_of_ker_image, Free.image, Free.roll_inf_ker, Free.kernel, free_image_iff, free_obj, depth_obj, depth_quo, Free.quo, Free.mass_eq, Free.div, free_of_summand, Free.image_prefix, Free.proj_prefix, Obj.Free.quo_prefix); proved in the collection's Lean development. These are the real-time form of clause (iv) of ClassicalArithmeticCompletion §3.68.

*Status:* T1.

**Checks.**
- *Kernels of a projection.* f : (ℤ/p²)² → ℤ/p², (x, y) ↦ x, with ρ_t = p^t: X is free (2, 2) and X ⊓ ker f = 0 ⊕ ℤ/p² is free (2, 1), so f(X) = ℤ/p² is free (2, 1), as the second clause of (c) says.
- *The kernel hypothesis is needed.* f = multiplication by p on X = ℤ/p², free (2, 1): ker f = pℤ/p²ℤ has length 1 and is not a free bar of length 2, and f(X) = pℤ/p²ℤ is not free of length 2 either; (c) does not apply.
- *Masses at B = 0.* Free(U, 0, m) holds for every m when dim U = 0, and (e) returns the mass dim U/0 = 0.

### Examples

The modules (ℤ/p^B)^m with ρ_t = p^t at integer times, free of length B and mass m (2.9); ℤ/p ⊕ ℤ/p⁵, of length 3·2 and not free (2.9); the projection (ℤ/p²)² → ℤ/p² (2.10).

### Dependencies

2.8 needs HyperfiniteLengthCategoriesPartIII 2.4, HyperfiniteLengthCategoriesPartIII 2.6, HyperfiniteLengthCategoriesPartIII 2.7, HyperfiniteLengthCategoriesPartIII 2.8, HyperfiniteLengthCategoriesPartIII 3.9, HyperfiniteLengthCategoriesPartIII 3.10, HyperfiniteLengthCategoriesPartIII 3.12 and HyperfiniteLengthCategoriesPartIII 3.14. 2.9 needs 2.8, HyperfiniteLengthCategoriesPartII 3.9, HyperfiniteLengthCategoriesPartIII 3.9, HyperfiniteLengthCategoriesPartIII 3.12, HyperfiniteLengthCategoriesPartIII 3.14, ClassicalArithmeticCompletion §§3.4, 3.41 and 3.68. 2.10 needs 2.8, 2.9, HyperfiniteLengthCategoriesPartIII 3.12, HyperfiniteLengthCategoriesPartIII 3.13 and HyperfiniteLengthCategoriesPartIII 3.14.

## Layer 3: projectors, radial views and lucid objects

Projectors and radial views of an object, a family of commuting projectors indexed by ℝˢ that resolves the identity on an interval; the subobjects that a view splits up to a leakage tiny at a scale, and views whose slices have the ranks prescribed by the fine length of a slot; and lucid and whole objects, on which elements are pins and every wire arrow is a map. The identities among projectors are identities of idempotents in the ring of endomorphisms, which 3.11(d) states for every ring.

### 3.11 Projectors and radial views

Let X be an object of a length category at G.

**Statement.**

(a) A map p : X → X is a *projector* if p ∘ p = p. Then p(px) = px; x ∈ range p exactly when px = x; p fixes p(U); U ⊓ range p ≤ p(U); U ⊓ p(U) = U ⊓ range p; p(U) = U if U ≤ range p; 1 − p is a projector with range ker p and kernel range p; leak(p(U), U) = dim p(U) + dim (1 − p)(U) − dim U; U ≤ p(U) ⊔ (1 − p)(U); and p(U) ⊓ (1 − p)(V) = 0.

(b) A *radial view* of X is a family P : ℝˢ → End(X); slice(l, r) = P(r) − P(l); the product view on X × Y is x ↦ P(x) × Q(x). P is a *radial view on [a, b]* if P is legal, P(x) ∘ P(y) = P(min(x, y)) for all x, y, P(a) = 0 and P(b) = id.

(c) For P a radial view on [a, b]: each P(x) is a projector; P(l) = 0 for l ≤ a and P(r) = id for r ≥ b; the P(x) commute; P(x) ∘ slice(l, r) = slice(min(x, l), min(x, r)) = slice(l, r) ∘ P(x); slice(l, r) is a projector for l ≤ r; for l ≤ m ≤ r, P(m) ∘ slice(l, r) = slice(l, m) and (1 − P(m)) ∘ slice(l, r) = slice(m, r); slice(a, x) = P(x) and slice(a, b) = id; P(x) ∘ slice(l, r) is 0 if x ≤ l, r and slice(l, r) if x ≥ l, r; range slice(l, r) = ker P(l) ⊓ range P(r) for l ≤ r, hence rank slice(l, r) = rank P(r) − rank P(l); products of radial views on [a, b] are radial views on [a, b].

(d) *Resolutions of the identity in a ring.* Let R be a ring, T a linear order, a, b ∈ T and e : T → R with e_x e_y = e_(min(x, y)) for all x, y, e_a = 0 and e_b = 1. Then each e_x is idempotent, the e_x commute, e_r − e_l is idempotent for l ≤ r, and e_m(e_r − e_l) = e_m − e_l for l ≤ m ≤ r. For a = x_0 ≤ x_1 ≤ ⋯ ≤ x_n = b, the differences e_(x_i) − e_(x_(i − 1)), 1 ≤ i ≤ n, form a complete family of orthogonal idempotents (Mathlib `CompleteOrthogonalIdempotents`).

Route (T1).
- (d) e_x e_x = e_x; e_x e_y = e_(min(x, y)) = e_y e_x; (e_r − e_l)² = e_r − 2e_l + e_l for l ≤ r; e_m e_r = e_m and e_m e_l = e_l. For i < j, x_i ≤ x_(j − 1), so (e_(x_i) − e_(x_(i − 1)))(e_(x_j) − e_(x_(j − 1))) = e_(x_i) − e_(x_i) − e_(x_(i − 1)) + e_(x_(i − 1)) = 0, and the case j < i by commutativity; the sum telescopes to e_b − e_a = 1.
- (a) and (c): maps agreeing on elements are equal (HyperfiniteLengthCategoriesPartIII §3.12(a)) and the endomorphisms of X form a ring (HyperfiniteLengthCategoriesPartIII §3.13(c)), so the identities among maps are (d) and the complement law (Mathlib `IsIdempotentElem.one_sub`) in R = End(X), with P(l) = P(min(l, a)) = P(l)P(a) = 0 for l ≤ a and P(r) = P(r)P(b) = P(min(r, b)) = P(b) = id for r ≥ b. The leak formula: p(U) ⊓ U = U ⊓ range p = U ⊓ ker(1 − p), and rank–nullity for 1 − p on U (HyperfiniteLengthCategoriesPartIII §3.12(c)). The range: z = slice(l, r)z gives P(l)z = 0 and P(r)z = z, and conversely; the rank by rank–nullity for P(l) on range P(r), whose image is range P(l).

*Needs:* HyperfiniteLengthCategoriesPartIII 3.9; HyperfiniteLengthCategoriesPartIII 3.12; HyperfiniteLengthCategoriesPartIII 3.13; Mathlib `IsIdempotentElem.one_sub`, `CompleteOrthogonalIdempotents`.

Locators: OAI26lib RC/Lens/Projector.lean (Projector, twice, mem_range, fixed, inf_range, inf_image, image_of_le, compl, range_compl, ker_compl, leak, le_sup_compl, inf_compl) and RC/Lens/Radial.lean (RadialView, slice, prod, On, proj, of_le, of_ge, comm, prefix_slice, comm_slice, slice_proj, split_left, split_right, slice_left, slice_all, prefix_before, prefix_after, range_slice); proved in the collection's Lean development. A radial view on [a, b] is a resolution of the identity in algebraic form; the spectral families of orthogonal projections on a Hilbert space (UnboundedOperators §1.5) are its counterpart in analysis. The statements on subobjects (images, leakage, and the approximate additivity of 3.12(b)) are the collection's. Comparison: M2 Definition 16.3 (p. 438), where a radial partition gives a direct sum decomposition.

*Status:* definitions; T1.

**Checks.**
- *A computed view.* On k³ over a field, P(x) = diag([x ≥ 1], [x ≥ 2], [x ≥ 3]) is a radial view on [0, 3]; slice(1, 2) projects onto the second coordinate, its range is ker P(1) ⊓ range P(2), and rank slice(1, 2) = 2 − 1 = 1.
- *min, not max.* A family with P(x)P(y) = P(max(x, y)), P(a) = 0 and P(b) = id has id = P(b) = P(a)P(b) = 0, so X = 0: the convention min is the one with nonzero examples.
- *The leak formula.* For p the projection of k² onto the first coordinate and U = k·(1, 1): p(U) = k·(1, 0) and (1 − p)(U) = k·(0, 1), so dim p(U) + dim (1 − p)(U) − dim U = 1, and indeed p(U) ⊓ U = 0 gives leak(p(U), U) = 1.
- *(d) in ℝ³.* With e_x = ([1 ≤ x], [2 ≤ x], [3 ≤ x]) on T = ℝ, a = 0, b = 3 and the points 0 ≤ 1 ≤ 3, the differences (1, 0, 0) and (0, 1, 1) are orthogonal idempotents with sum 1.

### 3.12 Approximate inclusion, split subobjects, sized views

For a scale g, eye(g) is the precision (min(g, G), 1) (HyperfiniteLengthCategoriesPartIII §1.1). For subobjects U, V, U ⊆ₐ[g] V means U ⊆[eye(g)] V, that is, val leak(U, V) is tiny at min(g, G), equivalently (route) at g; U ≡ₐ[g] V means both ways. For a radial view P, U is *split* for P at g if P(x)(U) ⊆ₐ[g] U for every x. For a slot s (1.6) and k ∈ R_G (1 unless stated), P is *sized* on (s, k) if P is a radial view on [s.a, s.b], k ≥ 0, val k ≼ 1, and rank slice(l, r) = k·res μ_s(l, r) for every cell (l, r) of s.

**Statement.**

(a) U ⊆ₐ[g] V gives U ⊆ₐ[h] V for h ≤ g. U ⊆ₐ[g] V gives val dim U ≤ₐ_v(g) val dim V, and U ≡ₐ[g] V gives val dim U =ₐ_v(g) val dim V. U ⊆ₐ[g] V together with val dim V ≤ₐ_v(g) val dim U gives U ≡ₐ[g] V.

(b) The definition above of split subobjects. Split passes to h ≤ g and to every V ≡ₐ[g] U. 0 and ⊤ are split; so are U ⊓ V and U ⊔ V for split U, V. f(U) is split for Q if Q(x) ∘ f = f ∘ P(x) for all x, and f⁻¹(U) is split for Q if P(x) ∘ f = f ∘ Q(x) for all x; U × T is split for the product view when U and T are split. For P a radial view on [a, b] and U split: P(x)(U) and slice(l, r)(U) are split, slice(l, r)(U) ⊆ₐ[g] U, and for l ≤ m ≤ r, val dim slice(l, m)(U) + val dim slice(m, r)(U) =ₐ_v(g) val dim slice(l, r)(U).

(c) The definition above of sized views. Products of views sized on (s, k) and on (s, j) are sized on (s, k + j). For P sized on (s, k): dim X = k·res μ; dim slice(l, r)(U) ≤ k·res μ_s(l, r) on cells; and if Mod_g(s), val dim U is moderate at g for every subobject U.

Route (T1).
- (a) Vanishing at eye(g) is tininess at min(g, G) (HyperfiniteLengthCategoriesPartIII §1.1(a)). For g > G this and tininess at g both say that the leakage is 0: an element of R_G whose value is tiny at G is 0 (HyperfiniteLengthCategoriesPartII §2.6(a)), and tiny at g implies tiny at G. dim U ≤ dim V + leak(U, V) (HyperfiniteLengthCategoriesPartIII §2.8(a)); leak(V, U) = (dim V − dim U) + leak(U, V).
- (b) Memberships; P(x)(u + v) = P(x)u + P(x)v; slice(l, r)u = P(r)u − P(l)u; the leakage laws of HyperfiniteLengthCategoriesPartIII §2.8(b) and §3.14(b). Additivity: W = slice(l, r)(U) is split, its pieces are P(m)(W) = slice(l, m)(U) and (1 − P(m))(W) = slice(m, r)(U) (3.11(c)), and leak(P(m)W, W) = dim P(m)W + dim(1 − P(m))W − dim W (3.11(a)) is tiny at g.
- (c) Slices of products are products and dimensions add (HyperfiniteLengthCategoriesPartIII §3.10(b)); the full cell has slice id and μ_s(a, b) = μ; an image lies in the range. For moderation: 0 ≤ dim U ≤ k·res μ with val k ≼ 1; if g ≤ G, t is G-moderate and val res μ ≤ μ + 1 ≤ t + 1, since ℓ < 1; if g ≥ G, values of R_G are G-moderate, hence moderate at g (HyperfiniteLengthCategoriesPartII §1.2(d)).

*Needs:* §§1.6 and 3.11; HyperfiniteLengthCategoriesPartII 1.1; HyperfiniteLengthCategoriesPartII 1.2; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartIII 1.1; HyperfiniteLengthCategoriesPartIII 2.8; HyperfiniteLengthCategoriesPartIII 3.10; HyperfiniteLengthCategoriesPartIII 3.12; HyperfiniteLengthCategoriesPartIII 3.14.

Locators: OAI26lib RC/Lens/Eye.lean (NSA.Scale.eye, Obs.eye_vanish, Obj.Sub.leAt_eye, LeAt.tiny, LeAt.weaken_eye, EqAt.weaken_eye, LeAt.approx_dim, EqAt.approx_dim, LeAt.eq_of_approx_dim), RC/Lens/Split.lean (Split, weaken, congr, bot, top, inf, sup, image, preimage, prod, cut, slice_le, slice, dim_slice_add) and RC/Lens/Sized.lean (Sized, slice_prod, prod, dim, dim_slice_le, dim_mod); proved in the collection's Lean development. Comparison: M2 Definition 16.3 (p. 438), the fine rank on a slot and the radial decomposition.

*Status:* definitions; T1.

**Checks.**
- *Above the scale the relation is exact.* For g > G, U ⊆ₐ[g] V holds only when leak(U, V) = 0, that is U ≤ V: the approximate inclusion becomes inclusion.
- *Sized views have non-integral dimensions.* For the slot ((1, 2), t = 1) and k = 1, a sized view has dim X = res(log 2) ≈ 0.6931, so it lives in a length category at G and not on a finite-dimensional vector space, where ranks are integers.
- *Additivity is exact for an exact split.* If P(x)(U) ≤ U for all x, the three dimensions of (b) satisfy val dim slice(l, m)(U) + val dim slice(m, r)(U) = val dim slice(l, r)(U) exactly, since the leakage of (b)'s route is then 0.

### 3.13 Lucid and whole objects; zone images

**Statement.**

(a) An object X is *lucid* if den = 0, and *whole* if it is lucid and every zone of its wire lies below num. Products of lucid (whole) objects are lucid (whole). For lucid X, dim X = dim num and dim U is the dimension of its zone; an element x has an underlying pin raw(x) ∈ num, legal, injective, additive and compatible with projections, pairs and descending maps, with x ∈ U exactly when raw(x) ∈ U.

(b) For whole X and Y: a zone U of the wire of X is a subobject of dimension dim U; every wire arrow f descends and gives a map byMap(f) with raw(byMap(f)x) = f(raw x), carrying a subobject to the subobject of the image zone; byMap is legal and additive, byMap(id) = id, byMap(0) = 0 and byMap(g ∘ f) = byMap(g) ∘ byMap(f).

(c) For zones: (g ∘ f)(U) = g(f(U)); id(U) = U; (f × g)(U × V) = f(U) × g(V); for a weight w (HyperfiniteLengthCategoriesPartIII §4.17), w(f(U)) = w(U) when some arrow g has g ∘ f = id; and for a G-small I and legal families, ker(ΠU, block f) = Π_i ker(U_i, f_i) and (block f)(ΠU) = Π_i f_i(U_i).

Route (T1). Memberships at every precision. For the weight, w(f(U)) ≤ w(U) = w(g(f(U))) ≤ w(f(U)) (HyperfiniteLengthCategoriesPartIII §4.17(a)). The block image is ≤ by memberships and has the larger dimension: rank–nullity for block f with the kernel formula, the dimension of products (HyperfiniteLengthCategoriesPartIII §4.17(c)), and rank–nullity for each i with the linearity of residue sums (HyperfiniteLengthCategoriesPartII §4.12(b)).

*Needs:* HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartIII 2.6; HyperfiniteLengthCategoriesPartIII 2.7; HyperfiniteLengthCategoriesPartIII 3.9; HyperfiniteLengthCategoriesPartIII 3.10; HyperfiniteLengthCategoriesPartIII 3.12; HyperfiniteLengthCategoriesPartIII 4.15; HyperfiniteLengthCategoriesPartIII 4.17.

Locators: OAI26lib ER/HX/Lucid.lean (Lucid, Whole, Lucid.dim, Sub.dim_zone, raw, raw_view, raw_inj, raw_add, raw_fst, raw_snd, raw_pair, raw_hom, subzone, dim_subzone, descends, byMap, raw_byMap, zone_byMap_image, byMap_comp, byMap_id, byMap_zero, byMap_add) and ER/HX/ZoneImage.lean (image_comp, image_id, image_prod, IsWeight.image_retract, ker_block, image_block); proved in the collection's Lean development. HyperfiniteLengthCategoriesPartIII §4.15(c) states the block formulas for maps of objects; (c) states them for zones and arrows.

*Status:* definitions; T1.

**Checks.**
- *Lucid but not whole.* For zones U < V of a wire A, the object (A, num = U, den = 0) is lucid and not whole, since the zone V of A does not lie below num. A wire need not have a greatest zone (the zones form a lattice with least element ⊥, HyperfiniteLengthCategoriesPartIII §2.6(a)), so the Check uses a second zone V rather than a top zone.
- *The retraction is needed.* For the zero arrow f and w = dim, w(f(U)) = dim 0 = 0 < dim U when U ≠ 0, and no g has g ∘ 0 = id on a nonzero wire.

### Examples

The view diag([x ≥ 1], [x ≥ 2], [x ≥ 3]) on k³ and the projection of k² onto a coordinate (3.11); a sized view of dimension res(log 2) on the slot ((1, 2), 1) (3.12); the object (A, U, 0) for zones U < V of a wire A (3.13).

### Dependencies

3.11 needs HyperfiniteLengthCategoriesPartIII 3.9, HyperfiniteLengthCategoriesPartIII 3.12 and HyperfiniteLengthCategoriesPartIII 3.13. 3.12 needs 1.6, 3.11, HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 1.2, HyperfiniteLengthCategoriesPartII 2.6, HyperfiniteLengthCategoriesPartIII 1.1, HyperfiniteLengthCategoriesPartIII 2.8, HyperfiniteLengthCategoriesPartIII 3.10, HyperfiniteLengthCategoriesPartIII 3.12 and HyperfiniteLengthCategoriesPartIII 3.14. 3.13 needs HyperfiniteLengthCategoriesPartII 4.12, HyperfiniteLengthCategoriesPartIII 2.6, HyperfiniteLengthCategoriesPartIII 2.7, HyperfiniteLengthCategoriesPartIII 3.9, HyperfiniteLengthCategoriesPartIII 3.10, HyperfiniteLengthCategoriesPartIII 3.12, HyperfiniteLengthCategoriesPartIII 4.15 and HyperfiniteLengthCategoriesPartIII 4.17.

## Layer 4: gaps, kernels and heights of decks

For the decks of a flow: the charge of a request, kernels of a deck along a homomorphism, and the gap gap_m(x, y) = 2·ent(x + m·y) − ent x − ent y; then quotes and the regularised height b_m^S, an infimum of budgets plus S times gaps, with its inequality for kernels in a good flow; and domination as a marginal. Throughout, F is a flow (PressureLawsAndTaggedPackets §1.7), A and B are abelian groups, f : A → B is a homomorphism, and x, y, z are decks over A (PressureLawsAndTaggedPacketsPartV §1.1); "under the flow laws" means that F satisfies them (PressureLawsAndTaggedPackets §1.8). retime(x, 0) resets every start of x to 0.

### 4.14 Charges, kernels and gaps

**Statement.**

(a) Here rank and ent are those of PressureLawsAndTaggedPacketsPartV §1.2, which defines them, and proves every law of them used below, for a flow that satisfies the flow laws. For a request r, with places v of weight wt(v) and depths d_v ≥ 0 (PressureLawsAndTaggedPackets §1.7): mass(r) = Σ_v wt(v)·d_v; nil is the empty request; charge_r(x, f) = Σ_v wt(v)·(d_v·ent map(x, f) − rank(retime(x, 0), v, exact(d_v, f))). A *kernel* of (x, f) is a deck k with k ≤ x (SimultaneousArithmeticRealizationPartII §1.1(b)), ent map(k, f) = 0 and ent x ≤ ent k + ent map(x, f). For m ∈ ℕ, gap_m(x, y) = 2·ent(x + m·y) − ent x − ent y.

(b) Under the flow laws: mass ≥ 0; charge_nil = 0; charge_r(mk(c, s, g), f) is the rebate of r on (c, f ∘ g); charge ≥ 0; charge_r(block(x, I), rows(f, I)) = #I·charge_r(x, f); kernels pass to blocks; ent map(k, f) = 0 gives ent k + ent map(x, f) ≤ ent(k + x); and a kernel has ent k + ent map(x, f) ≤ ent x + δ(x).

(c) Under the flow laws: gap_m(x, 0) = ent x; gap_m is monotone in m; gap_m ≥ 0 for m ≥ 1; gap_m(x, y) ≤ gap_m(x, z) when y ≤ z and ent z ≤ ent y (the proof of this comparison uses none of the laws of rank and ent of PressureLawsAndTaggedPacketsPartV §1.2(b)–(f), only the definition of ent and the preorder of SimultaneousArithmeticRealizationPartII §1.1(b), in which y ≤ z gives ent y ≤ ent z and w + y ≤ w + z for every deck w); gap_m(prod(x, x′), prod(y, y′)) = gap_m(x, y) + gap_m(x′, y′); the gap of blocks over I is #I times the gap; gap_m is invariant under injective homomorphisms; and gap_m(z, y) ≤ gap_m(x, y) + gap_1(z, flip x).

(d) Under the flow laws, for x full and m ≥ 1: charge_r(x, f) ≤ charge_r(y, f) + mass(r)·gap_m(x, y). For x full, k a kernel of (x, f) and l a kernel of (y, f): gap_m(k, l) + gap_m(map(x, f), map(y, f)) ≤ gap_2m(x, y) + 2δ(x).

(e) If F is good (SimultaneousArithmeticRealizationPartII §1.1(d)), every (x, f) has a kernel.

Route (T1).
- (b) Weights and depths are ≥ 0, and Q(v, 0, exact(d, f)) ≤ d·ent(f) (PressureLawsAndTaggedPackets §1.8). Blocks: SimultaneousArithmeticRealizationPartII §1.2(d). The triangular inequality ent k + ent map(x, f) ≤ ent(k + x) + ent map(k, f) is the last form of PressureLawsAndTaggedPacketsPartV §1.2(e); k ≤ x gives ent(k + x) ≤ ent(x + x) = ent x + δ(x).
- (c) 0 ≤ y in the preorder; ent x, ent y ≤ ent(x + y) (PressureLawsAndTaggedPacketsPartV §1.2(d)); y ≤ z gives x + m·y ≤ x + m·z. Products and blocks by additivity of ent on prod and blocks. The last inequality is equivalent to ent x + ent(z + m·y) ≤ ent(x + m·y) + ent(z + flip x), which is the second form of PressureLawsAndTaggedPacketsPartV §1.2(e) applied to (flip x, z, m·y), with flip(flip x) = x and ent(flip x) = ent x.
- (d) At each place, with d = d_v ≥ 0: exact(d, f) is additive, since f(a − b) = f(a) − f(b) is determined by f(a) and f(b), and bounded by d. The rank form of data processing (PressureLawsAndTaggedPacketsPartV §1.2(c), first statement of its third bullet, which follows from the second), with retime(x, 0) full at 0 and retime(y, 0) starting at 0, gives rank_y ≤ rank_x + d(ent(x + y) − ent x), where rank_x = rank(retime(x, 0), v, exact(d, f)). Add d times ent y + ent map(x, f) ≤ ent(y + x) + ent map(y, f): d·ent map(x, f) − rank_x ≤ d·ent map(y, f) − rank_y + d·gap_1(x, y). Weight, sum, and use gap_1 ≤ gap_m. Second: ent(k + m·l) + ent(map(x, f) + m·map(y, f)) ≤ ent((k + m·l) + (x + m·y)) by (b), since ent map(k + m·l, f) = 0; ≤ ent((x + m·y) + (x + m·y)) since k + m·l ≤ x + m·y; ≤ ent(x + 2m·y) + δ(x) by the entropy form of data processing for the full x with b = 2m·y (PressureLawsAndTaggedPacketsPartV §1.2(c), second statement of its third bullet). Then ent x ≤ ent k + ent map(x, f) and ent y ≤ ent l + ent map(y, f).
- (e) Pack x into a packet p with p̄ ≤ x and ent p̄ = ent x (SimultaneousArithmeticRealizationPartII §1.1(e)). Grade (SimultaneousArithmeticRealizationPartII §1.1(d)) the desk d_p with the map f ∘ σ_p, the request nil and η = 1: this gives a packet q on the symbols of d_p with Dom(single d_q, σ_q; single d_p, id), ent(f ∘ σ_p ∘ σ_q) = 0 and e(d_q) = e(d_p) − ent(f ∘ σ_p). Then k′ = push(q̄, σ_p) is a kernel of (p̄, f) with ent p̄ = ent k′ + ent map(p̄, f): Dom(q; d_p, id), applied to the maps h(σ_p(·), ·), is Dom(d_q, σ_p ∘ σ_q; d_p, σ_p), so k′ ≤ p̄ (SimultaneousArithmeticRealizationPartII §1.1(b)), and ent k′ = e(d_q), σ_p being injective. Hence k′ is a kernel of (x, f): k′ ≤ p̄ ≤ x, and ent x = ent p̄ ≤ ent k′ + ent map(x, f), map and ent being monotone (SimultaneousArithmeticRealizationPartII §1.1(b)).

*Needs:* PressureLawsAndTaggedPackets §§1.7 and 1.8; PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2; SimultaneousArithmeticRealizationPartII §§1.1 and 1.2.

Locators: OAI26lib RC/Flow/Rebate.lean (mass, mass_nonneg, nil, mass_nil, charge, charge_nil, Kernel, gap, charge_mk, charge_nonneg, charge_block, Kernel.block, zero_entropy_add, ent_kernel, Kernel.estimate, gap_zero, gap_mono, gap_nonneg, gap_le_of_dom, gap_prod, gap_block, gap_map_inj, gap_change, charge_change, gap_grade, kDeck, k_kernel, exists_kernel); proved in the collection's Lean development. The last inequality of (c) is Ruzsa's triangle inequality for decks (PressureLawsAndTaggedPacketsPartV §1.2(e), which compares it with the Shannon form that it adds to EntropyAndSourceCoding), and gap_1(x, flip y) = 2·ent(x + flip y) − ent x − ent y is the counterpart of 2H(X − Y) − H(X) − H(Y) for independent labels X and Y; deck entropy is a cost of a flow, so the Shannon forms are counterparts and are not applied. Comparison: M2 §10.2.1 (p. 277) requires, after Definition 10.13 (p. 279), a first height inequality in the quantity 2e(x − y) − e(x) − e(y).

*Status:* definitions; T1.

**Checks.**
- *Point decks.* Under the flow laws, for x = point(a): ent x = 0, charge_r(point a, f) = 0 for every request (rank of a point deck is 0), point(a) is a kernel of (point a, f), and gap_m(point a, point b) = 2·ent(point(a + mb)) = 0.
- *m ≥ 1 is needed for gap ≥ 0.* gap_0(x, y) = ent x − ent y; in a good flow, the deck y of the fresh packet on two points has ent y = log 2, so gap_0(point 0, y) = −log 2 < 0.
- *The gap at zero.* Under the flow laws, gap_m(x, 0) = 2·ent x − ent x − 0 = ent x (ent(x + 0) = ent x and ent 0 = 0), so by (d) charge_r(x, f) ≤ charge_r(0, f) + mass(r)·ent x = mass(r)·ent x for full x.

### 4.15 Quotes and the height b

**Statement.**

(a) For m ∈ ℕ, the *quotes* Quote_m(x, h, d) are generated by two rules: if a deck y over A has budget h (SimultaneousArithmeticRealizationPartII §1.1(a)) and gap_m(x, y) ≤ d, then Quote_m(x, h, d); and if Quote_m(block(x, I), #I·h, #I·d) for a finite nonempty I, then Quote_m(x, h, d). Put b_m^S(x) = sInf{h + S·d : Quote_m(x, h, d)}.

(b) Let m ≥ 1 and S ≥ 0, under the flow laws. Quotes have h, d ≥ 0, and pass to injective homomorphisms, to blocks (with the factors #I) and to products (adding the h and the d); Quote_m(x, h, d) gives Quote_m(z, h, d + gap_1(z, flip x)). b ≥ 0; b(x) ≤ h + S·gap_m(x, y) for y of budget h; b(x) ≤ S·ent x; b(map(x, f)) ≤ b(x) for f injective; b is monotone in S and concave: a·b^S + a′·b^T ≤ b^(aS + a′T) for a, a′ ≥ 0 with a + a′ = 1 and T ≥ 0; b(z) ≤ b(x) + S·gap_1(z, flip x); b(prod(x, y)) ≤ b(x) + b(y); b(block(x, I)) = #I·b(x).

(c) If F is good, m ≥ 1, S ≥ 0, r is a request, x is full and k is a kernel of (x, f), then b_m^S(k) + b_m^S(map(x, f)) + charge_r(x, f) ≤ b_2m^(S + mass(r))(x) + 2S·δ(x).

Route (T1).
- (b) Induction on quotes. Budgets are ≥ 0; blocks of blocks and of products go to blocks by injective homomorphisms (SimultaneousArithmeticRealizationPartII §1.2(d)), which keep gaps (4.14(c)); the change of deck by 4.14(c), blockwise. y = 0, of budget 0, with gap_m(x, 0) = ent x gives b ≤ S·ent x. Concavity and monotonicity termwise, as d ≥ 0. A quote of block(x, I) at (h, d) is one of x at (h/#I, d/#I) by the second rule.
- (c) First, for a packet p (SimultaneousArithmeticRealizationPartII §1.1(c)) and ε > 0: grading (SimultaneousArithmeticRealizationPartII §1.1(d)) of (d_p, f ∘ σ_p, r, ε) gives packets k′ and y (y on I → B) with ht k′ + ht y/#I + rebate ≤ ht d_p + ε, the rebate being charge_r(p̄, f). Then b(k) ≤ ht k′ + S·gap_m(k, k″) with k″ = push(k̄′, σ_p), a kernel of (p̄, f); b(map(x, f)) ≤ ht y/#I + S·gap_m(map(x, f), map(p̄, f)), since ȳ ≤ block(map(p̄, f), I) with equal entropy and 4.14(c); S times 4.14(d) for (k, k″); and 4.14(d) gives charge_r(x, f) ≤ rebate + mass(r)·gap_2m(x, p̄). Summing, LHS − 2S·δ(x) ≤ ht d_p + (S + mass(r))·gap_2m(x, p̄) + ε. Then for each quote Quote_2m(x, h, d), LHS − 2S·δ(x) ≤ h + (S + mass(r))·d: for the first rule, pack y into p with p̄ ≤ y, ent p̄ = ent y and ht ≤ h (SimultaneousArithmeticRealizationPartII §1.1(e)), so gap_2m(x, p̄) ≤ gap_2m(x, y) ≤ d; for the second, the claim for blocks with 4.14(b) and (b), divided by #I.

*Needs:* §4.14; SimultaneousArithmeticRealizationPartII §§1.1 and 1.2.

Locators: OAI26lib RC/Flow/Height.lean (Quote, b, Quote.nonneg, Quote.map, Quote.block, Quote.prod, Quote.change, le_b, Quote.bound, b_nonneg, b_le_budget, b_le, b_map_le, b_mono, b_concave, b_change, b_prod_le, b_block, image_bound, packet_bound, b_grade); proved in the collection's Lean development. b is the collection's own regularised height. Comparison: (b) and (c) are the counterparts of the height requirements that M2 states after Definition 10.13 (p. 279), h(x) − h(y) ≤ e₁₆(2e(x − y) − e(x) − e(y)) and h(x) ≥ (1 − e₁₅⁻¹)(h(y) + h(z)) + ∫(Q_glob − Q_loc), with 2m witnesses and the defect for flatness.

*Status:* definitions; T1.

**Checks.**
- *S = 0 gives the zero height.* Under the flow laws, b_m^0(x) = 0 for every deck: the quote (x, 0, ent x) through y = 0 gives 0, and every quote has h ≥ 0.
- *Point decks.* Under the flow laws, b_m^S(point a) = 0, from the quote (0, gap_m(point a, 0)) = (0, 0); (c) at x = k = point(a) reads 0 ≤ 0.

### 4.16 Domination as a marginal

**Statement.**

(a) A deck x is *under* a deck y (both over A) if support x ⊆ support y and, for every context z and every map h : A × Ω_z → B into a type B, ent push(prod(x, mk(z, 0, id)), h) ≤ ent push(prod(y, mk(z, 0, id)), h). The relation is reflexive and transitive.

(b) Under the flow laws, mk(c, s, f) is under mk(c′, s′, g) exactly when Dom(c, f; c′, g) (PressureLawsAndTaggedPackets §1.7); being under gives x ≤ y, and passes to push and to map. If F is good, every deck x has a packet p with p̄ under x and ent p̄ = ent x, and every (x, f) has a kernel under x.

Route (T1). On representatives (PressureLawsAndTaggedPacketsPartV §1.1(a)): prod with mk(z, 0, id) and push give the spectator clause of Dom, and ent does not depend on the starts; Dom gives ≤ (SimultaneousArithmeticRealizationPartII §1.1(b)); pack and grade as in 4.14(e), Dom(k; d, id) giving "under".

*Needs:* §4.14; PressureLawsAndTaggedPackets §1.7; PressureLawsAndTaggedPacketsPartV §1.1; SimultaneousArithmeticRealizationPartII §1.1.

Locators: OAI26lib RC/Flow/Marginal.lean (Under, Under.refl, Under.trans, under_mk, Under.le, Under.push, Under.map, k_under, pack_under, kernel_under); proved in the collection's Lean development.

*Status:* definitions; T1.

**Checks.**
- *Under is stronger than ≤.* Under the flow laws point(5) ≤ x for every deck x over ℤ, but point(5) is under x only if 5 ∈ support x; for the deck x of the fresh packet on {0, 1} in a good flow, point(5) ≤ x and point(5) is not under x.

### Examples

Point decks under the flow laws, with zero charge, gap and height (4.14, 4.15); the deck of a fresh packet on two points, with gap_0(point 0, y) = −log 2 (4.14); point(5) and a deck supported on {0, 1} (4.16).

### Dependencies

4.14 needs PressureLawsAndTaggedPackets §§1.7 and 1.8, PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2 and SimultaneousArithmeticRealizationPartII §§1.1 and 1.2. 4.15 needs 4.14 and SimultaneousArithmeticRealizationPartII §§1.1 and 1.2. 4.16 needs 4.14, PressureLawsAndTaggedPackets §1.7, PressureLawsAndTaggedPacketsPartV §1.1 and SimultaneousArithmeticRealizationPartII §1.1.

## Layer 5: gauges

Reduction data compare a cold length category with a hot one carrying a rolling action: each zone of the cold category has, at each label, a reduction in the hot one that is a free bar of a fixed depth D. A gauge is a height on the cold zones, a weight with a Lipschitz bound in the leakage, whose grading along every arrow is improved by a rebate measuring how far the image of a reduction falls short of the reduction of the image. Grading along the shear (x, y) ↦ f(x) + y turns it into an inequality on pairs. Throughout, G is a scale, P an internal type, labels a hyperfinite subset of P, D ∈ R_G and sig a signature at G.

### 5.17 Reduction data and gauges

**Statement.**

(a) *Reduction data* at labels with depth D consist of length categories C (cold) and H (hot) at G with signature sig, a rolling action on H (2.8), and, for p ∈ P and a zone U of a wire A of C, a zone red_p(U) of A in H, such that: red is legal in (p, A, U); D ≥ 0; for p ∈ labels, red_p(U) as an object (HyperfiniteLengthCategoriesPartIII §3.14(a)) is a free bar of length D and mass dim U (2.9); for p ∉ labels, red_p(U) = 0; and for an arrow f : A → B and zones U of A and V of B with f(U) ≤ V, f(red_p U) ≤ red_p(V).

(b) A *gauge*, for labels light at G, adds to reduction data elements δ ≥ 0 and lip ≥ 0 of R_G and a height ht on the zones of C with values in R_G such that: ht is a weight (HyperfiniteLengthCategoriesPartIII §4.17); ht(U) ≤ ht(V) + lip·(leak(U, V) + leak(V, U)) for zones of one wire; and, for every zone U of A and arrow f : A → B, the *grading with rebate*

    ht(ker(U, f)) + ht(f(U)) + Σ_(p ∈ labels) (D·dim f(U) − dim f(red_p U)) ≤ (1 + δ)·ht(U),

with Σ the residue sum over the light set labels (HyperfiniteLengthCategoriesPartII §4.12(b)). ht is legal.

Route (T1 for legality). A weight is legal (HyperfiniteLengthCategoriesPartIII §4.17).

*Needs:* §§2.8 and 2.9; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartIII 2.4; HyperfiniteLengthCategoriesPartIII 3.14; HyperfiniteLengthCategoriesPartIII 4.17.

Locators: OAI26lib ER/QBar/Base.lean (QBar, QGauge, QGauge.legal_ht); the legality of ht is proved in the collection's Lean development. Comparison: M2 §7.5.5 (p. 160) imposes separation with rebate, d(X) + ∫δ ≤ d(X ∩ A) + d(fX), with δ = uℓ(fX) − ℓ(f X̄) the projection deficit (Definitions 10.19, p. 282, and 10.20, p. 283); the library has one hot category with a rolling action for the local categories at weighted places, one depth D, unit weights on the labels, heights for degrees, the factor 1 + δ on the whole height where M2 §10.2.1 (after Definition 10.13, p. 279) has 1 − e₁₅⁻¹ on the parts, and a Lipschitz bound in the leakage. M1 Definition 3.29 (pp. 50–51).

*Status:* definitions; legality T1.

**Checks.**
- *The trivial gauge.* With labels = ∅, red_p = 0 for every p, the hot category any length category with the rolling action ρ_t = id (push(U, t) = U and pull(U, t, V) = U ⊓ V satisfy the dimension law), ht = dim, δ = 0 and lip = 1: dim is a weight (HyperfiniteLengthCategoriesPartIII §4.17(c)), dim U ≤ dim V + leak(U, V) gives the Lipschitz bound, and the grading is rank–nullity, dim ker(U, f) + dim f(U) = dim U, with an empty residue sum.
- *Depth 0 kills the reductions.* For D = 0 and p ∈ labels, a free bar of length 0 has dimension 0, so red_p(U) = 0 and every rebate term D·dim f(U) − dim f(red_p U) is 0.

### 5.18 Reduction operations

For reduction data, active(p) = D if p ∈ labels and 0 otherwise; active is legal and ≥ 0.

**Statement.**

(a) dim red_p(U) = active(p)·dim U; red_p(0) = 0; f(red_p U) ≤ red_p(f U); red_p is monotone; red_p(where(U, f, V)) ≤ where(red_p U, f, red_p V).

(b) leak(red_p U, red_p V) ≤ active(p)·leak(U, V) and leak(f(red_p U), red_p V) ≤ active(p)·leak(f U, V).

(c) red_p(U × V) = red_p U × red_p V, and for a G-small I and legal families, red_p(ΠU) = Π_i red_p(U_i).

Route (T1).
- (a) The dimension of a free bar (2.9(a)); carrying with V = f(U), with f = id, and with where(U, f, V) ≤ U and f(where(U, f, V)) ≤ V.
- (b) red_p(U ⊓ V) ≤ red_p U ⊓ red_p V, so leak(red_p U, red_p V) ≤ dim red_p U − dim red_p(U ⊓ V) = active(p)·leak(U, V); then f(red_p U) ≤ red_p(f U) and the monotonicity of the leakage (HyperfiniteLengthCategoriesPartIII §2.8(a)).
- (c) ≤ by carrying along fst and snd (along eval_i), then equality of dimensions (HyperfiniteLengthCategoriesPartIII §§2.7(c) and 4.17(c); HyperfiniteLengthCategoriesPartII §4.12(b)).

*Needs:* §§2.9 and 5.17; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartIII 2.6; HyperfiniteLengthCategoriesPartIII 2.7; HyperfiniteLengthCategoriesPartIII 2.8; HyperfiniteLengthCategoriesPartIII 4.15; HyperfiniteLengthCategoriesPartIII 4.17.

Locators: OAI26lib ER/QBar/Reduction.lean (dim_red_pos, active, legal_active, active_nonneg, dim_red, red_bot, image_red_le, red_mono, red_whereIn_le, leak_red_le, leak_image_red_le, red_prod, red_pi); proved in the collection's Lean development.

*Status:* T1.

**Checks.**
- *Off the labels.* For p ∉ labels, active(p) = 0 and both sides of (a) and (b) are 0.
- *The rebate terms are nonnegative.* By (a), dim f(red_p U) ≤ dim red_p(f U) = D·dim f(U), so each term of the residue sum in 5.17(b) is ≥ 0 and a gauge satisfies the weight's own grading with room to spare.

### 5.19 Heights of a gauge: grading on pairs and flat zones

Let q be a gauge.

**Statement.**

(a) ht(0) = 0; ht ≥ 0; ht(f(U)) ≤ ht(U); ht(U × V) = ht U + ht V; ht(ΠU) = Σ_i ht(U_i) (HyperfiniteLengthCategoriesPartIII §4.17).

(b) For zones U of A and V of B and an arrow f : A → B:

    ht(where(U, f, V)) + ht(f(U) ⊔ V) + Σ_(p ∈ labels) (D·leak(f U, V) − leak(f(red_p U), red_p V)) ≤ (1 + δ)(ht U + ht V);

the plain form ht(where(U, f, V)) + ht(f(U) ⊔ V) ≤ ht U + ht V (stated by the library for the height of a gauge; its proof uses only the axioms of a weight, and (d) states it for every weight); and, for p ∈ labels, 0 ≤ D·leak(f U, V) − leak(f(red_p U), red_p V) ≤ (1 + δ)(ht U + ht V). With f = id (where(U, id, V) = U ⊓ V and id(U) = U): ht(U ⊓ V) + ht(U ⊔ V) ≤ ht U + ht V.

(c) If ht U = ht V = 0, then ht(where(U, f, V)) = ht(f(U) ⊔ V) = 0, and for p ∈ labels: leak(f(red_p U), red_p V) = D·leak(f U, V), red_p(where(U, f, V)) = where(red_p U, f, red_p V) and red_p(f(U) ⊔ V) = f(red_p U) ⊔ red_p V. With f = id: ht(U ⊓ V) = ht(U ⊔ V) = 0, red_p(U ⊓ V) = red_p U ⊓ red_p V and red_p(U ⊔ V) = red_p U ⊔ red_p V.

(d) *Grading on pairs for every weight.* For every weight w of a length category (HyperfiniteLengthCategoriesPartIII §4.17), zones U of A and V of B and an arrow f : A → B: w(where(U, f, V)) + w(f(U) ⊔ V) ≤ w(U) + w(V); in particular w(U ⊓ V) + w(U ⊔ V) ≤ w(U) + w(V).

Route (T1).
- (d) Grade along g = f ∘ fst + snd : A × B → B on U × V: g(U × V) = f(U) ⊔ V; fst maps ker(U × V, g) onto where(U, f, V) (x ∈ U with f x ∈ V gives (x, −f x) in the kernel), so w(where(U, f, V)) ≤ w(ker(U × V, g)); with w(U × V) = w(U) + w(V) (HyperfiniteLengthCategoriesPartIII §4.17(a)) the grading axiom of a weight gives the claim.
- (b) The grading with rebate on U × V along the same g: red_p(U × V) = red_p U × red_p V (5.18(c)) and g(red_p U × red_p V) = f(red_p U) ⊔ red_p V; dim(W ⊔ V′) = leak(W, V′) + dim V′ (HyperfiniteLengthCategoriesPartIII §2.7(d)) and dim red_p V = D·dim V turn each rebate term into D·leak(f U, V) − leak(f(red_p U), red_p V); ht(U × V) = ht U + ht V. The plain form is (d). The terms are ≥ 0 by 5.18(b), and one term is at most the residue sum of nonnegative terms (HyperfiniteLengthCategoriesPartII §4.12(b)).
- (c) The plain form with ht ≥ 0; each rebate term lies between 0 and (1 + δ)·0. Then dim where(red_p U, f, red_p V) = D·dim U − D·leak(f U, V) = D·dim where(U, f, V) (HyperfiniteLengthCategoriesPartIII §2.7(e)), which with 5.18(a) gives equality; the same for the join; and where(U, id, V) = U ⊓ V, id(U) = U.

*Needs:* §§5.17 and 5.18; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartIII 2.7; HyperfiniteLengthCategoriesPartIII 4.17.

Locators: OAI26lib ER/QBar/Rebate.lean (ht_bot, ht_nonneg, ht_image_le, ht_prod, ht_pi, joint_image, joint_kernel, ht_whereIn, ht_whereIn_plain) and ER/QBar/Flat.lean (whereIn_id, image_knob_id, gap_one_nonneg, rebate_one, ht_zero_whereIn, ht_zero_image_sup, red_leak, red_whereIn, red_image_sup, ht_zero_inf, ht_zero_sup, red_inf, red_sup); (a)–(c) are proved in the collection's Lean development. By (d) a weight is submodular along arrows, and on the zones of one wire in the sense of GraphConnectivityAndFlows §4.1; the counterpart in Arakelov geometry is the supermodularity of the degree of Hermitian bundles (SlopesOfHermitianVectorBundles §1.5, through SlopesOfHermitianVectorBundles §1.4), here following from the axioms of a weight by grading along the shear. Comparison: M2 §7.5.5 (p. 160), after the separation axiom, uses that axiom through the shear, where kernels and images become ⊓ and ⊔ and the rebate becomes a correction to supermodularity: summed over the places of a test with their weights, the dimension of red_p U ⊓ red_p V minus that of red_p(U ⊓ V); for f = id this is the term of (b) at p.

*Status:* T1.

**Checks.**
- *The product axiom is what (d) needs.* On finite-dimensional vector spaces, w = dim² is ≥ 0 and satisfies w(ker(U, f)) + w(f(U)) ≤ w(U), since a² + b² ≤ (a + b)² for a, b ≥ 0, but it violates w(U × V) ≤ w(U) + w(V); and the conclusion of (d) fails for it: for two distinct lines U, V of a plane, w(U ⊓ V) + w(U ⊔ V) = 0 + 4 > 2 = w(U) + w(V).
- *Equality for dim.* For w = dim, (d) with f = id is the modular law, an equality.

### Examples

The trivial gauge (labels = ∅, ht = dim, δ = 0, lip = 1) (5.17); dim² on a plane, which is not a weight (5.19).

### Dependencies

5.17 needs 2.8, 2.9, HyperfiniteLengthCategoriesPartII 2.6, HyperfiniteLengthCategoriesPartII 4.12, HyperfiniteLengthCategoriesPartIII 2.4, HyperfiniteLengthCategoriesPartIII 3.14 and HyperfiniteLengthCategoriesPartIII 4.17. 5.18 needs 2.9, 5.17, HyperfiniteLengthCategoriesPartII 4.12, HyperfiniteLengthCategoriesPartIII 2.6, HyperfiniteLengthCategoriesPartIII 2.7, HyperfiniteLengthCategoriesPartIII 2.8, HyperfiniteLengthCategoriesPartIII 4.15 and HyperfiniteLengthCategoriesPartIII 4.17. 5.19 needs 5.17, 5.18, HyperfiniteLengthCategoriesPartII 4.12, HyperfiniteLengthCategoriesPartIII 2.7 and HyperfiniteLengthCategoriesPartIII 4.17; its clause (d) alone needs only HyperfiniteLengthCategoriesPartIII 4.17.

## Downstream consumers

- RestrictionSpacesOfStationsPartII to RestrictionSpacesOfStationsPartVI, the later parts of this family: station plates and their nine pages, the gauge law and the air page (Part II, which divides the row height of 1.1 by n); consequences of the pages and the contracts of rebasing (Part III); lattices in a prism ring (Part IV); lands, volumes and berths (Part V); colours, drawing and the pages on a fair boat, with the family's headline (Part VI). They use every layer.
- GlobalAndLocalRegisters and its Parts II, IV and V use rolling actions (2.8(a)) and gauges (5.17); GlobalAndLocalRegistersPartII constructs a rolling action in the sense of 2.8(a).
- InterpolationAtRetainedPlaces and its Parts II–V use sizes, prices, guards and rounding, kits, slots, station parameters, radial and sized views, lucid objects, gaps, quotes, domination and reduction data (1.1–1.7, 3.11–3.13, 4.14–4.16, 5.17–5.19), and the classical half 1.21, which 1.4(b) recalls.
- VerticalFluxReductionPartII and VerticalFluxReductionPartIII use gauges (5.17(b)) and whole objects with byMap (3.13(b)).
- RestrictionToSynchronizedIntervals and its Parts II–VIII use station fields and parameters, rolls, free bars with their exactness, radial views, reduction data and the heights of a gauge, including the plain form of 5.19(b) and the classical half of 2.9 (ClassicalArithmeticCompletion §3.68); RestrictionToSynchronizedIntervalsPartII takes Calibrates (1.4) as a hypothesis.
- InternalWeakCurves and InternalWeakCurvesPartII use roofs and settings (1.7), rolls and free bars (2.8, 2.9) and the reduction operations and heights of a gauge (5.17–5.19).

Through these, the three results named in the Summary consume this roadmap; none of them cites it directly.

## Scope and ownership

This roadmap owns:
- the row height, the clearing prices, guards and the rounding of real matrices, kits, scaleCost and the predicate Calibrates, station fields and internal primes, stamps, slots and cells, roofs and station parameters (Layer 1), with the two classical halves 1.20 (the row-sum size of a matrix over a number field) and 1.21 (coordinates in a basis against conjugates, and the bounds on the regular representation), which 1.1(c) and 1.4(b) recall;
- rolling actions, depth, free bars, their Nakayama lemma, criteria and exactness (Layer 2);
- projectors and radial views with the ring statement 3.11(d), approximate inclusion, split subobjects, sized views, lucid and whole objects and zone images (Layer 3);
- charges, kernels and gaps of decks, quotes and the regularised height b_m^S, and domination as a marginal (Layer 4);
- reduction data, gauges, the reduction operations and the heights of a gauge, with the grading on pairs for every weight 5.19(d) (Layer 5).

The two classical halves 1.20 and 1.21 are the general statements on sizes of matrices and of coordinates over a number field that belong with the sizes of algebraic numbers of the roadmap on linear forms in logarithms; this roadmap states them in sections of their own, and the clauses 1.1(c) and 1.4(b) recall them, so that the consumers that cite them through 1.1 and 1.4 reach them. The grading on pairs 5.19(d) is a statement about the weights of HyperfiniteLengthCategoriesPartIII §4.17, stated here.

It leaves:
- the universe of internal types, transfer, internal maps and cardinalities, hlog and legality to HyperfiniteLengthCategories §§2.4, 2.5, 3.6, 3.7 and 4.9–4.11;
- the growth relations, scales, moderate and tiny elements, the residue field R_G with val and res, small types, maxima of legal maps on intervals, light sets and residue sums to HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 2.7, 3.9 and 4.12;
- precisions, signatures, length categories, zones, where, dimension and leakage, objects, subobjects, maps, images, preimages, kernels and ranks, endomorphism rings, subobjects as objects and quotients, hyperfinite products and weights to HyperfiniteLengthCategoriesPartIII §§1.1, 1.2, 2.4, 2.6–2.8, 3.9, 3.10, 3.12–3.14, 4.15 and 4.17;
- bands, Arch K, R_K and the Hartley coordinates, flows, contexts, Dom, requests, rebates and the flow laws, and the identification of K ⊗ ℝ with ℝ^(Arch K) by the Hartley coordinates, to PressureLawsAndTaggedPackets (Conventions, §§1.7 and 1.8, and §1.10 (batches and excess), its first bullet);
- decks, their operations, rank, entropy, data processing, the Ruzsa inequality and the defect to PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2;
- budgets, the entropy preorder on decks, packets, good flows with packing and grading, and blocks and rows to SimultaneousArithmeticRealizationPartII §§1.1 and 1.2;
- the structure theorem over a principal ideal domain and the uniqueness of its invariant factors to ClassicalArithmeticCompletion §§3.41 and 3.4, and the torsion lengths of modules of type (B^m), the classical model of free bars, to ClassicalArithmeticCompletion §3.68;
- the prism statement PrismAPI, which the family's headline takes as its one instance argument, to PressureLawsAndTaggedPacketsPartIII §3.7 (proved in its §3.8); no section of this part uses it;
- station plates, the pages, rebasing, lattices in a prism ring, lands, volumes, berths, colours, drawing and the pages on a fair boat, with the family's headline, to RestrictionSpacesOfStationsPartII to RestrictionSpacesOfStationsPartVI.

This roadmap does not treat the proof of Calibrates: it defines the predicate, and the collection's Lean development proves it (RC/Place/Calibrate.lean) through a simultaneous reduction of a basis and its dual and lower bounds for the nonzero vectors of the lattice of an Arakelov divisor.

Already in the library and cited, not restated: the house H(x) and its submultiplicativity (Mathlib `NumberField.house`, `NumberField.house_mul_le`); the row-sum norm of complex matrices and its submultiplicativity (Mathlib `Matrix.linfty_opNorm_def`, `Matrix.linfty_opNNNorm_mul`, `Matrix.linfty_opNorm_mulVec`); the regular representation (Mathlib `Algebra.leftMulMatrix`, `Algebra.leftMulMatrix_injective`) and the nonvanishing of the discriminant of a basis (Mathlib `Algebra.discr_not_zero_of_basis`); rounding (Mathlib `round`, `abs_sub_round`); complete orthogonal idempotents (Mathlib `CompleteOrthogonalIdempotents`) and the Galois connection of image and preimage (Mathlib `GaloisConnection`, `Submodule.gc_map_comap`). Tau Ceti's `TauCeti.house` (the house through the roots of the minimal polynomial, equal to Mathlib's for an element of a number field by `TauCeti.house_eq_numberField_house`) and `Matrix.mulHeight` (the projective height of a matrix over all places) are other objects than logHouse and rowHt.

Compared only: UnboundedOperators §1.5 (spectral families), in 3.11; GraphConnectivityAndFlows §4.1 (submodular functions) and SlopesOfHermitianVectorBundles §§1.4 and 1.5 (degrees along a linear map, supermodularity of the degree), in 5.19; EntropyAndSourceCoding (the Shannon forms of the deck inequalities), in 4.14.

## Exact supplier contracts

### From Mathlib

- `NumberField.house` (the maximum of |σ(x)| over the embeddings, as the norm of the canonical embedding) and `NumberField.house_mul_le`: H(xy) ≤ H(x)H(y). `NumberField.Embeddings.card`: #Arch K = [K : ℚ].
- `Matrix.linfty_opNorm_def`: the operator norm on ℓ^∞ of a matrix over a normed group is its largest row sum of norms; `Matrix.linfty_opNNNorm_mul`: it is submultiplicative; `Matrix.linfty_opNorm_mulVec`: ‖Av‖ ≤ ‖A‖·‖v‖.
- `IsLocalization.exist_integer_multiples_of_finite`: a finite family of elements of a localization has a common integral multiple by an element of the submonoid; used for O_K → K.
- `Real.sInf_of_not_bddBelow`: sInf of a set of reals that is not bounded below is 0.
- `round`, `abs_sub_round`, `round_eq_zero_iff`, `round_two_inv`, `round_neg_two_inv`: the nearest integer, halves rounded up, with |x − ⌊x⌉| ≤ 1/2 and ⌊x⌉ = 0 exactly for x ∈ [−1/2, 1/2).
- `Algebra.discr_not_zero_of_basis` (a basis of a separable extension has nonzero discriminant) and `Algebra.discr_eq_det_embeddingsMatrixReindex_pow_two` (the discriminant is the square of the determinant of the embedding matrix); `Algebra.leftMulMatrix`, `Algebra.leftMulMatrix_eq_repr_mul` and `Algebra.leftMulMatrix_injective` (the regular representation in a basis, whose (j, k) entry at a is the j-th coordinate of a times the k-th basis vector, an injective algebra map; used in 1.21); `NumberField.basisMatrix`, `NumberField.inverse_basisMatrix_mulVec_eq_repr` and `NumberField.house.basis_repr_norm_le_const_mul_house` (Mathlib's chosen integral basis, compared in 1.21).
- `Real.log_le_sub_one_of_pos`, `Real.one_sub_inv_le_log_of_pos`, `Real.log_le_self`, `Real.log_two_gt_d9`, `Nat.ceil`: the elementary inequalities of 1.5 and 1.6.
- `IsIdempotentElem.one_sub` (1 − e is idempotent with e) and `CompleteOrthogonalIdempotents` (idempotents, pairwise orthogonal, with sum 1).
- `GaloisConnection` and `Submodule.gc_map_comap` (image and preimage under a linear map), compared with 2.8(c).

### From TauCetiRoadmap.HyperfiniteLengthCategories

§2.4 internal types, ★ and the standard internal types; §2.5 transfer; §3.6 internal maps, internal finiteness and cardinality |A|ₕ; §3.7 hyper arithmetic and the internal analytic functions, hlog among them; §§4.9–4.11 legal families and their closure rules. Assumed: transfer of first-order statements about finite structures and number fields at a stage, as 1.5 and 1.7 use it.

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartII

§1.1 the relations ≼_g, ≺_g, ≤ₐ_g, =ₐ_g and their laws (x ≺_g y gives |x| < |y|); §1.2 scales, v(G) with v(⊥) = 2, the linear order of scales with G < G′ exactly when 1 ≺_v(G) v(G′), and moderate and tiny elements, moderate at G giving moderate at every larger scale; §2.6 the residue field R_G, val and res, with x = y exactly when val x =ₐ_G val y; §2.7 small types; §3.9(c) a legal map R_G → R_G attains its maximum on [a, b]; §4.12 light sets (subsets of light sets are light, a light set has moderate cardinality) and residue sums Σ with their linearity, monotonicity and f(i) ≤ Σ f for f ≥ 0.

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartIII

§1.1 precisions and vanishing at a precision; §1.2 signatures; §2.4 length categories at a scale (pins, zones, the action of arrows); §2.6 the zone lattice, where(U, f, V) and dim; §2.7 rank–nullity, the modular law, dim(U × V) = dim U + dim V, leak(U, V) = dim(U ⊔ V) − dim V and dim where(U, f, V) = dim U − leak(f(U), V); §2.8 the laws of the leakage; §3.9 objects, subobjects and dim, with U ≤ V and dim V ≤ dim U giving U = V; §3.10 descending wire maps and binary products; §3.12 maps, images, preimages, kernels, ranges, rank–nullity and leak(f(U), V) = leak(U, f⁻¹V); §3.13 endomorphism rings; §3.14 subobjects as objects, quotients and the leakage of images; §4.15 hyperfinite products; §4.17 weights (w ≥ 0, w(ker(U, f)) + w(f(U)) ≤ w(U), w(U × V) = w(U) + w(V), w(ΠU) = Σ_i w(U_i), dim a weight).

### From TauCetiRoadmap.PressureLawsAndTaggedPackets

The Conventions (number fields, Arch K, R_K = log|d_K|/n_K, bands (a, b) with 0 < a < b, the Hartley coordinate har_σ(x) = Re σ(x) + Im σ(x)); §1.7 flows, contexts, Q_c, ent_c, Dom, requests and rebates; §1.8 the flow laws, among them Q(v, 0, exact(d, f)) ≤ d·ent(f) for d ≥ 0, so that rebates are nonnegative; §1.10 (batches and excess), whose first bullet identifies K ⊗ ℝ with ℝ^(Arch K) by the Hartley coordinates and gives the sum of squares at σ and σ̄, 2|σ(y)|².

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartV

§1.1 decks, push, map, flip, prod, retime, point, support, the independent sum and its laws; §1.2 rank, ent, FullAt, StartsGE and Full, the laws of rank and ent, the triangular law and data processing (with the entropy form ent(b + map(y, φ) + map(x, φ)) ≤ ent(b + map(y, φ)) + ent(y + x) − ent(y) for full y), the entropy of sums, the Ruzsa inequality in its three forms, and the defect δ(x) = ent(x + x) − ent(x).

### From TauCetiRoadmap.SimultaneousArithmeticRealizationPartII

§1.1 budgets, the entropy preorder x ≤ y (with 0 ≤ x, Dom giving ≤, monotonicity of map, prod and sums), packets and their decks, good flows with the clauses fresh, pack and grade, and packing (a packet p with p̄ ≤ x, ent p̄ = ent x and height at most a budget of x); §1.2 independent products, block(x, I) and rows(f, I), with ent, rank and budgets of blocks #I times those of x.

### From TauCetiRoadmap.ClassicalArithmeticCompletion

§3.41 the structure theorem in invariant-factor form over a principal ideal domain; §3.4 the uniqueness of the invariant factors, through the dimensions of π^(s−1)T/π^sT over R/(π); §3.68 torsion lengths and modules of type (B^m) over a principal ideal domain R with a prime π, for a finitely generated M killed by a power of π: (i) d_M(t) = ℓ(M/π^tM) = ℓ(M[π^t]) is the sum of the first t parts of the conjugate partition of the type, hence 0 at 0, nondecreasing and concave, with s·d_M(t) ≤ t·d_M(s) for 0 ≤ s ≤ t; (ii) M = πM forces M = 0; (iii) M ≅ (R/(π^B))^m exactly when d_M(t) = min(t, B)·m for all t, and for B ≥ 2 already when π^B M = 0, ℓ(M) = Bm and ℓ(π^s M) ≥ (B − s)m at one integer 0 < s < B; (iv) for B ≥ 1 and π^B M = 0, types (B^k) are exact under kernels, images, direct summands and the quotients M/π^tM, t ≤ B. Assumed: the statements hold for every principal ideal domain and prime element, as the classical half of 2.9 and the Checks of 2.9 and 2.10 use them; with ρ_t multiplication by π^t and dim = ℓ, depth is d_M and the free bars of length B are the modules of type (B^m).

## References

- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, December 19, 2026 edition (machine-written, not refereed): §7.5.5 and Definition 7.52, p. 160 (2.8, 2.9, 5.17, 5.19); §10.2.1, p. 277, Definition 10.13 and the height requirements after it, p. 279 (4.14, 4.15, 5.17); Definitions 10.19, p. 282, and 10.20, p. 283 (5.17); §16.1, p. 436, 16.1.2 and Definitions 16.1–16.2, pp. 437–438 (1.1, 1.4, 1.7); Definition 16.3, p. 438 (1.6, 3.11, 3.12); Definitions 16.4–16.6 and Example 16.7, p. 439, Definition 16.8, p. 440, Definition 16.9, p. 441, Definition 16.11, p. 442, §16.3, p. 446, and Definition 16.14, p. 447 (the family's scope).
- [OAI26BSD] OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q*, OpenAI Math Release preprint, December 19, 2026 edition (machine-written, not refereed): §3.4.1 and Definitions 3.28–3.29, pp. 50–51 (1.1, 1.2, 1.4, 1.7, 2.9, 5.17); Definition 3.30, p. 51 (1.6); Definitions 3.31–3.33, p. 52, and Definition 3.81, p. 104 (the family's scope).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math at commit 25d68c0, folders lean/OAI/NumberTheory/RankCircuits (Square, Glaze, HX, Lens, Flow, Place, Analytic) and lean/OAI/NumberTheory/EllipticRank (HX, QBar), consulted as text; each section names its files and declarations.
- [Con25PID] K. Conrad, *Modules over a PID*, expository notes on the author's page: Theorem 5.7 and its proof, p. 16; Example 5.32, p. 23 (2.9; ClassicalArithmeticCompletion §3.68).
