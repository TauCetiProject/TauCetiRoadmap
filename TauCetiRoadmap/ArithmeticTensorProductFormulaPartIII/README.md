# Roadmap: arithmetic tensor product formula, part III

**Summary.** The family's end goals, stated given named inputs, are: for elliptic curves over ℚ, all zeros of the completed L-function on the central line Re s = 1 (TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions) and rank equal to the order of the L-function at s = 1 (RankAndOrderOfVanishingForRationalEllipticCurves); and finite Ш for abelian varieties over number fields (TorsorPointsAndPairingIncrementsForTateShafarevichClasses). The source collection's formal proofs of all three take its modular prices as a hypothesis, and its arithmetic statements, which this part derives from a *flat over ℚ* (a dual-test price over ℚ on a Euclidean space E whose wire pseudometric is the Euclidean distance), enter the proof of order ≤ rank. This is the third of ten parts restating that collection's tensor library; every statement that uses a flat names it, except the planar corollary, whose flat is the planar dual-test price of ArithmeticTensorPricesPartII.

An *anchor* is an exact price over a number field K that is subadditive in the placement and satisfies an adelic height inequality. A *thermal family* for an exact price H, coefficient fields k at the places of K and a temperature t > 0 gives, at every place, a regular translation-invariant probability on prices at the tariff of k_v at t, carried by prices compatible with H, whose mean gains over H, weighted by local degrees, have a nonnegative sum for every nonzero tensor over K. The chain: a flat gives minimal flats over K that are homogeneous with square devices (Layer 6), hence anchors (Layers 5 and 7); from an anchor, a common eigenvector lemma extracts candidates (Layers 8–10), one separation gives a translation-invariant law on them at all places (Layer 11), and a parity probe fixes its shared-bit rates (Layer 13), so its images are thermal families (Layer 14).

Headline theorems:
- If K is a number field, E finite-dimensional, H an anchor on E over K, k a family of coefficient fields with dense range at every infinite place and t > 0, then a thermal family for (H, k, t) exists.
- Given a flat over ℚ on E with dim E ≥ 1, every number field K has an exact price H on E with thermal families for every such k and every t > 0, in particular for the completions of K; given flats in dimension d (respectively on E, dim E ≥ 2), the collection's statements (AP) and (BAP) hold at d (respectively at E) for every totally complex K. For dim E equal to 1 or 2 the planar dual-test price of ArithmeticTensorPricesPartII supplies the flat, so there the first statement holds with no flat assumed, and (AP) holds at d = 2.
- A function of tensors at any tariff that obeys every law of a price except the direct-sum law, with a crude bound for sums on a nonempty finite set s of sites, splits block families on s at its shared-bit rate ρ and folds sums at width ρ + |s|·c_C.
- If p ≥ 0 on a commutative monoid has p(1) = 1 and p(xy) ≤ C_x·p(y), then for every x₀ some p-dominated monoid homomorphism q to ℝ has q(x₀) ≥ lim sup_n p(x₀^n)^(1/n).

ArithmeticTensorProductFormula (Part I) supplies tariffs, layouts, prices and views; ArithmeticTensorPricesPartII dual-test prices, wire geometry, means and square devices in the plane; PlanarPricesInPositiveCharacteristic minimal dual-test prices with Euclidean wires; ArithmeticTensorPrices heights and local prices; LargeDeviations, ClassicalErgodicTheory and AmenableGroups the count of types, Radon probabilities and the Markov–Kakutani theorem.

Below, Layer 1 holds coefficient fields and thermal families, Layer 2 flats, Layer 3 the recognition of the direct-sum law, Layers 4–7 anchors from flats, Layers 8–14 thermal families from anchors, Layer 15 the arithmetic statements and Layer 16 the manuscripts.

## Conventions

- **Sources and status.**
  - OAI26lib is the collection's Lean library at commit 25d68c0, cited as text; locators are paths under lean/OAI/NumberTheory with declaration names. OAI26RHE is the manuscript on the Riemann hypothesis for elliptic curves and ACT the manuscript on adelic comparison, cited by printed numbers and pages.
  - *T1*: the route written in the section is complete from Mathlib, Tau Ceti, the cited roadmap sections and earlier sections.
  - *T2*: the statement is exact and the route is the library's, its main steps named in order with what each takes; a "Route detail" line names the library files whose proofs the outline follows step by step and the steps it takes from the library by statement; the detailed proof is the library's, at the files named.
  - "General statement, to move to a roadmap of its own": a statement of general mathematics for which no roadmap of the tree has a section, stated in full generality and then applied.
  - "The manuscripts state": a statement only a manuscript makes.
  - A statement "given (F_E)" holds here only as far as (F_E) does. The library takes flats in all dimensions as one class and supplies it by a term of a separate development (HeckeWeil/Flats/Proof.lean), which this roadmap neither states nor uses.
- **Units and values.**
  - Natural logarithms; prices at tariffs are in nats; soft_w(x) = w·ln Σ_i e^(x_i/w), and max_i x_i at w = 0, as in the Conventions of ArithmeticTensorProductFormula ("Units"): entries −∞ contribute nothing, and the empty family gives −∞. For w > 0 and a nonempty finite family of real inputs, soft_w agrees with Tau Ceti `TauCeti.softMaximum` at inverse temperature 1/w: on the family (0, 0) at w = 1 both give ln 2, while on the empty family that declaration gives 0 (`TauCeti.softMaximum_eq_zero_of_isEmpty`), not −∞.
  - Values lie in ℝ ∪ {−∞} (Mathlib `WithBot ℝ`); Q° is the real value of Q, reading −∞ as 0.
  - Dual-test prices (ArithmeticTensorPricesPartII §8.4) are in bits and take the value 0 at the object 0. Read with values in ℝ ∪ {−∞}, they take −∞ there, and "ln 2·p" means ln 2 times p on nonzero objects and −∞ at 0.
- **Spaces, layouts and tensors.**
  - E is a finite-dimensional real inner product space unless said otherwise. Layouts L, M of finite sets X, Y are those of ArithmeticTensorProductFormula §2.2, on E or on any set of sites. For f : I → E and a layout L on I, f_*L moves the points of L by f; (· + e)_*L translates by e ∈ E; L^n and T^⊗n are powers. A tensor over a field F on L is a function T : X → F.
  - Types live in the lowest universe, as in the library.
- **Places.** K is a number field. Its places are Tau Ceti `TauCeti.GlobalNumberFields.Place`: the nonzero primes of the ring of integers and the infinite places.
  - |·|_v extends the usual absolute value of ℝ or of ℚ_p, so |p|_v = 1/p, and n_v = [K_v : ℚ_p]/[K : ℚ], with ℚ_∞ = ℝ.
  - Tau Ceti `TauCeti.GlobalNumberFields.normAbs` is |·|_v^(n_v), so n_v·ln|x|_v = ln of it. The product formula Σ_v n_v·ln|x|_v = 0 for x ∈ K^× is `TauCeti.GlobalNumberFields.finprod_normAbs_eq_one`, which ArithmeticTensorPrices §2.1 states with log₂, together with Σ_(v∈s) n_v·ln|x|_v ≥ 0 for a nonzero algebraic integer x and a finite set s of places containing the infinite ones.
  - ‖T‖_v is the Euclidean norm of the entries of T under an embedding K → ℂ inducing v when v is infinite (conjugate embeddings give the same value), and max_x |T_x|_v when v is finite. T is *integral* when its entries are algebraic integers.
- **Full tariffs.** Part I states the rules of its Layer 4 at full tariffs. The statements and routes here use from Part I only its §§1.1, 1.3, 2.1–2.5, 3.1 and 3.2, and no clause of its Layer 4; 3.3 compares with ArithmeticTensorProductFormula §4.3 and 1.4 with its §4.5 without using them. So no statement here needs fullness, and the real places of K, whose completion ℝ gives a tariff with the flag on that is not full, are covered.
- **The word "flat".** GaussianModelsFromPlanarPrices calls an E-flat a tensor valuation on E whose pair distance is the Euclidean distance. A flat here is a dual-test price (2.1); through PlanarPricesInPositiveCharacteristic §1.2, ln 2 times its price system is such a valuation. The two words name different objects.
- **Clause labels.** Layer k holds the k-th group of statements, under the labels by which the later parts of the family cite them, each label occurring once in its layer. Clauses this roadmap adds, and statements without a label of the family, carry letters not otherwise used in the layer.
- **Formal statements.** Suggested.lean states four headline theorems: the recognition of the direct-sum law 3.2(i) (`split_and_fold_of_crude`), the common eigenvector lemma 8.1 (`exists_isDominated_monoidHom`), thermal families from an anchor 14.1 (`exists_isThermalFamily`) and the planar statement 15.3(d) (`exists_isExactPrice_isThermalFamily_of_finrank_le_two`).
  - To state them it restates, under this roadmap's name, the definitions of Part I it needs: tariffs (`Tariff`, with `Tariff.corr`, `Tariff.charge`, `Tariff.vecNorm` and `Tariff.opNorm` for c_C, the charge, ‖·‖_C and ‖·‖_op, and the cold tariff `coldTariff`), layouts and their products, atoms and local matrices (`IsLayout`, `prodData`, `atomData`, `IsLocalMatrix`), block families (`IsBlockFamily`), soft_w (`soft`), candidate prices (`PriceFn`), prices (`IsPrice`), the Gaussian width (`width`) and exact prices (`IsExactPrice`). Data on an index set X are a family of equivalence relations on X, one for each site, as in Part I, and `mapData` moves data along a map of sites: the site b sees what every point over b sees. So f_*L is `mapData` along f, and translates and dilates are the moves along x ↦ x + e and x ↦ r·x.
  - The places of K are Tau Ceti `TauCeti.GlobalNumberFields.Place`; |·|_v is `placeAbv` (at a finite place the local-degree root `NumberField.FinitePlace.relativeAbsValue` of Mathlib's finite place, at an infinite place the infinite place itself), n_v is `weight` (Tau Ceti `NumberField.FinitePlace.localDegree` over ℚ, or Mathlib `NumberField.InfinitePlace.mult`, divided by [K : ℚ]), and ‖T‖_v is `tensorNorm`.
  - The space of prices at a tariff is `PriceSpace`: a price is recorded by its values at the layouts of finite index sets, with the value −∞ at every other argument, so that it is determined by its real values; the topology is that of pointwise convergence of the real values, with its Borel σ-algebra.
  - Not statable at the pins: the anchors from flats 7.2(b) and the arithmetic statements given flats 15.1 and 15.2. Each takes a flat as a hypothesis, a dual-test price of ArithmeticTensorPricesPartII §8.4, and that carrier is not at the pins: a dual-test price is a function on placed tensors up to relabelling subject to the transaction law, which quantifies over asymptotic spans defined by dual tests at a precision and an entropy, and neither Mathlib, Tau Ceti nor that roadmap's own Lean file defines them. The planar statement 15.3(d) takes no flat as a hypothesis, since ArithmeticTensorPricesPartII §8.4(d) supplies it, so it is stated; its conclusion is quantified over every family dense at infinity, and its clause on (AP) at d = 2 is the case of the ℂ-family of a totally complex K. The other targets are not restated in Lean.

## Layer 1: coefficient fields, compatible prices and thermal families

This layer fixes the coefficient fields at the places of a number field, the prices compatible with an exact price, and the thermal families that the arithmetic statements ask for. It proves that the space of prices at a tariff is compact.

### 1.1 Coefficient fields and three families

(a) Let K be a number field and v a place of K. A *coefficient field* at v is a nontrivially normed field F with a ring map ι : K → F such that ‖ι(x)‖ = |x|_v for x ∈ K, with F ultrametric unless v is infinite. At a temperature t > 0 its tariff C_t (ArithmeticTensorProductFormula §2.1) has the norm of F as absolute value, the flag on exactly when v is infinite, and scale t. So c_(C_t) = t/2 at infinite v and 0 at finite v, and ‖ι∘T‖_(C_t) = ‖T‖_v for T over K. A family k = (F_v, ι_v)_v of coefficient fields at all places is *dense at infinity* if ι_v has dense range at every infinite v. Three families:
- *The completions K_v.* At infinite v, Mathlib `NumberField.InfinitePlace.Completion` with its norm, in which K is dense (`AbsoluteValue.Completion.denseRange_coe` at the absolute value of v). At finite v, the v-adic completion with Mathlib `NumberField.FinitePlace.embedding`, whose norm is |·|_v^(d_v) with d_v = [K_v : ℚ_p] (`NumberField.FinitePlace.norm_embedding`); its power 1/d_v is again an ultrametric absolute value with the same topology, and with it the completion is a coefficient field at v. This family is dense at infinity for every K.
- *The ℂ-family.* At infinite v, ℂ through an embedding inducing v (Mathlib `NumberField.InfinitePlace.embedding`); at finite v, K_v. It is dense at infinity exactly when K is totally complex (Mathlib `NumberField.IsTotallyComplex`): at a complex place the completion maps isometrically onto ℂ (`NumberField.InfinitePlace.Completion.extensionEmbedding`, `NumberField.InfinitePlace.Completion.isometry_extensionEmbedding`, `NumberField.InfinitePlace.Completion.surjective_extensionEmbedding_of_isComplex`), so the image of K is dense; at a real place the image lies in ℝ.
- *The extended family.* The ℂ-family at infinite v, and at finite v an algebraic closure of K_v (Mathlib `AlgebraicClosure`) with the spectral norm over K_v carrying the normalised absolute value |·|_v of the first bullet, a nontrivially normed ultrametric field (`spectralNorm.nontriviallyNormedField`, `isNonarchimedean_spectralNorm`) whose norm extends |·|_v (`spectralNorm_extends`). Over Mathlib's completion, whose norm is |·|_v^(d_v), this is the 1/d_v power of the spectral norm: the spectral norm of a positive power of the norm is that power of the spectral norm, and a positive power of an ultrametric absolute value is again one.

Lean: `CoeffField` (with the ring map ι, the identity ‖ι(x)‖ = |x|_v and ultrametricity at finite places), `CoeffField.tariff` (the tariff C_t), `CoeffFamily` and `CoeffFamily.DenseAtInfinity`.

*Needs:* ArithmeticTensorProductFormula §2.1; Mathlib `NumberField.InfinitePlace.Completion`, `AbsoluteValue.Completion.denseRange_coe`, `NumberField.InfinitePlace.Completion.extensionEmbedding`, `NumberField.InfinitePlace.Completion.isometry_extensionEmbedding`, `NumberField.InfinitePlace.Completion.surjective_extensionEmbedding_of_isComplex`, `NumberField.InfinitePlace.embedding`, `NumberField.IsTotallyComplex`, `NumberField.FinitePlace.embedding`, `NumberField.FinitePlace.norm_embedding`, `AlgebraicClosure`, `spectralNorm.nontriviallyNormedField`, `isNonarchimedean_spectralNorm`, `spectralNorm_extends`, `DenseRange`; Tau Ceti `TauCeti.GlobalNumberFields.Place`, `TauCeti.GlobalNumberFields.normAbs`.

Locators: OAI26lib HeckeWeil/T/Defs.lean (Coeff, Coeff.tariff, completion, big), HeckeWeil/T/Prices.lean (actual, actual_dense, completion_dense, big_dense; total complexity is used only in the density proof), Transcendence/Arith/Place/Defs.lean (the library's places, |·|_v and n_v, a locator only).

*Status:* definitions.

**Checks.**

- *Weights over ℚ(i).* ℚ(i) has one complex place, with n = [ℂ : ℝ]/2 = 1, and one place above 2, at 1 + i, with n = [ℚ₂(i) : ℚ₂]/2 = 1. For T = (1, i): ‖T‖_∞ = √2 ≈ 1.414214 and ‖T‖_v = 1 at every finite v.
- *Normalisation at a finite place.* For K = ℚ(i) and v above 2, d_v = 2. Mathlib's norm gives |1 + i| = 1/2, and its square root gives |1 + i|_v = 2^(−1/2) ≈ 0.707107, the value extending |2|₂ = 1/2, since (1 + i)² = 2i.
- *The extended family is normalised too.* For the same v, the spectral norm over Mathlib's completion extends Mathlib's norm and gives 1/2 at 1 + i, so with it the algebraic closure is no coefficient field at v; its square root gives 2^(−1/2) ≈ 0.707107. At √2, which lies outside ℚ₂(i), the minimal polynomial X² − 2 gives the spectral value 2^(−1/2) for the normalised norm and (1/4)^(1/2) = 1/2 for Mathlib's, again the square.
- *Density fails at a real place.* For K = ℚ the ℂ-family takes ℚ into ℂ, with closure ℝ; so it is not dense at infinity, while the completions (ℝ at the real place) are.
- *Ultrametricity is forced.* No coefficient field at a finite v is archimedean: ‖ι(2)‖ = |2|_v ≤ 1 and ‖ι(n)‖ = |n|_v ≤ 1 for every integer n, and a normed field whose integers are bounded is ultrametric.

### 1.2 Costs and compatible prices

(b) Let Q be a function of tensors on layouts with values in ℝ ∪ {−∞} (a price or a book), A ∈ K^(Y×X) (or a matrix over F) and a ∈ ℝ ∪ {−∞}. A *costs at most a for Q from L to M* if Q(M × N, (A ⊗ 1)T) ≤ Q(L × N, T) + a for every finite Z, layout N of Z and tensor T on L × N.

(c) Let H be an exact price on E over K (ArithmeticTensorProductFormula §2.3), (F, ι) a coefficient field at v and t > 0. A price P on E at C_t is *compatible with H* if:
- (continuity) for each L, T ↦ exp P(L, T) is continuous on F^X, with exp(−∞) = 0;
- (upper bound) P(L, ι∘T) ≤ H(L, T) + t·ln‖T‖_v for every T over K;
- (inherited cost) if A costs at most a for H from L to M, then ι(A) costs at most a + t·ln‖ι(A)‖_op for P, the operator norm at C_t.

Lean: `CostsAtMost` and `IsCompatible`.

*Needs:* §1.1; ArithmeticTensorProductFormula §§2.1, 2.2 and 2.3.

Locators: OAI26lib HeckeWeil/T/Defs.lean (Cost, Compatible).

*Status:* definitions.

**Checks.**

- *Local matrices cost nothing for an exact price.* A nonzero local matrix A over K from L to M gives the local matrix A ⊗ 1 from L × N to M × N, and the cold tariff gives ‖A ⊗ 1‖_op ≤ 1 (it is 1 when Z is nonempty, and 0 when Z is empty, the domain then being empty); so law (4) of ArithmeticTensorProductFormula §2.3 says that A costs at most 0 for H. For such A the inherited cost is law (4) for P; it says more only for matrices that are not local.
- *Costs compose.* If A costs at most a from L to M and B at most b from M to M′, then BA costs at most a + b, since (BA) ⊗ 1 = (B ⊗ 1)(A ⊗ 1).
- *Continuity at zero.* At the one-element layout, P(x) = t·ln‖x‖ by law (3), and exp P(x) = ‖x‖^t → 0 = exp P(0) as x → 0, so continuity holds there for every price.

### 1.3 Thermal families and the two statements

(d) Let H be as in (c), k a family of coefficient fields and t > 0. A *thermal family* for (H, k, t) is, for every place v, a Borel measure μ_v on the space of prices on E at the tariff of k_v at t (pointwise convergence of real values, ArithmeticTensorProductFormula §2.3; compact Hausdorff by 1.4) such that:
1. μ_v is a probability;
2. μ_v is regular (Mathlib `MeasureTheory.Measure.Regular`);
3. every price in the support of μ_v (Mathlib `MeasureTheory.Measure.support`) is compatible with H;
4. (stationarity) for every e ∈ E the translation τ_e, (τ_e P)(L, T) = P((· + e)_*L, T), which maps prices to prices because the Gaussian width is translation invariant, is continuous and preserves μ_v (the library asks for some continuous map with this formula preserving μ_v; the formula determines it);
5. P ↦ P°(L, T) is μ_v-integrable for every L and every T over F_v;
6. (product inequality) for every L and every nonzero T over K, the family v ↦ n_v·(∫ P°(L, ι_v∘T) dμ_v − H°(L, T)) is summable over all places (Mathlib `HasSum`, unconditional), with sum ≥ 0.

(e) The collection's two statements, named here and not asserted (15.2 has them given flats):
- (AP) For every totally complex number field K and every d ≥ 2 there is an exact price H on ℝ^d over K such that for every t > 0 a thermal family for (H, the ℂ-family, t) exists.
- (BAP) For every totally complex K and every finite-dimensional E with dim E ≥ 2 there is an exact price H on E over K such that for every t > 0 a thermal family for (H, the extended family, t) exists.

Clause 5 follows from clause 1 and 1.4: P ↦ P°(L, T) is continuous by the definition of the topology and bounded on the compact space of prices. It is kept as a clause, as the library asks it.

Lean: `PriceSpace` (the space of prices at a tariff, Conventions, "Formal statements") and `IsThermalFamily`, whose clause (4) asks for a continuous map of prices with the formula of τ_e that preserves μ_v.

*Needs:* §§1.1, 1.2, 1.4; ArithmeticTensorProductFormula §§1.3 and 2.3; Mathlib `MeasureTheory.Measure.Regular`, `MeasureTheory.Measure.support`, `MeasureTheory.Integrable`, `HasSum`; Tau Ceti `TauCeti.GlobalNumberFields.finprod_normAbs_eq_one`.

Locators: OAI26lib HeckeWeil/T/Defs.lean (Thermal, ArithmeticPrices, BigArithmeticPrices).

*Status:* definitions.

**Checks.**

- *One element.* For L the layout of a one-element set and T = x ∈ K^×, laws (1)–(4) of ArithmeticTensorProductFormula §2.3 give H(x) = 0 at the cold tariff and P(ι(x)) = t·ln|x|_v for every price P at C_t. The upper bound is an equality, and the family in (6) has sum t·Σ_v n_v·ln|x|_v = 0, the product formula. For K = ℚ(i) and x = 1 + i the terms are t·ln √2 at the complex place and t·(−ln √2) at the place above 2, with sum 0.
- *Stationarity is consistent.* τ_e keeps laws (5) and (6) because w(u + e) = w(u) and w({a + e, b + e}) = ‖a − b‖ (ArithmeticTensorProductFormula §1.3), and τ_e τ_(e′) = τ_(e+e′).

### 1.4 The space of prices is compact

(f) Let C be a tariff with scale λ on a field F, S a set of sites and W a width function on S. For every layout L of a finite X with support u and every nonzero T : X → F, every price P at C on S at W satisfies, for any a₀ ∈ u (and with the sum empty when u is empty),

λ·ln max_x |T_x| ≤ P(L, T) ≤ λ·ln‖T‖_C + Σ_(a∈u, a≠a₀) W({a₀, a})·ln|X/~_a|.

The prices at C on S at W, with the topology of pointwise convergence of real values, form a compact Hausdorff space. In particular so do the prices on E at the tariff of a coefficient field at a temperature.

Route.
- *The unit.* Let pt be the layout of a one-element set. The 1 × 1 identity is a local matrix between pt × pt and pt in both directions, so law (4) and law (2) give P(pt, 1) = 2·P(pt, 1), and P(pt, 1) = 0, a real number by law (1).
- *Lower bound.* For x₀ with T_(x₀) ≠ 0, the covector that reads the class of x₀ at each a ∈ u is a local matrix from L to pt, of operator norm 1 for either norm, which maps T to T_(x₀). Laws (3) and (4) give λ·ln|T_(x₀)| ≤ P(L, T).
- *Upper bound.* Through the gluing bijection, L is the dense layout of its classes, by a permutation local matrix of operator norm 1 in both directions. Law (6) moves the atoms at the points a ≠ a₀ of u to a₀ one at a time, at the cost Σ W({a₀, a})·ln|X/~_a|. At a₀ the product of atoms is atom_(a₀)(X), and T is the image of 1 on pt under the column local matrix T, of operator norm ‖T‖_C; law (4) gives λ·ln‖T‖_C.
- *Compactness.* A price is determined by its real values, being −∞ exactly at the zero tensors. So the map from prices to the product of the compact intervals of the bounds, with {0} at zero tensors, is injective, and by definition it induces the topology. Its image is closed:
  - laws (2), (3), (4) and (6) are inequalities between continuous functions of finitely many coordinates when the tensors are nonzero, and hold trivially otherwise;
  - in law (5) the members of a block family have disjoint supports, so the sum is zero only when every member is, and otherwise soft_w of the real values of the nonzero members is continuous.

  Tychonoff's theorem (Mathlib `isCompact_univ_pi`) gives compactness, and a subspace of a product of Hausdorff spaces is Hausdorff.
- The bounds use laws (1)–(4) and (6) only, so the same holds for books that obey the rules (3.1).

This clause belongs beside ArithmeticTensorProductFormula §2.3. Part I bounds scored prices in ArithmeticTensorProductFormula §4.5 at full tariffs; the route here uses no fullness.

*Needs:* §§1.1, 3.1; ArithmeticTensorProductFormula §§2.1, 2.2 and 2.3; Mathlib `isCompact_univ_pi`, `T2Space`.

Locators: OAI26lib HeckeWeil/T/Core/Compact.lean (the compactness of prices and of the books that obey the rules).

*Status:* T1.

**Checks.**

- *One site, flag off.* On S = {a} the two bounds coincide when the flag is off, so the space is at most the single price λ·ln max_x |T_x|, the entry size of ArithmeticTensorProductFormula §2.3. The absolute value is then nonarchimedean (ArithmeticTensorProductFormula §2.1). Over ℚ with the 2-adic absolute value and λ = 1, T = (3, 4) has value ln max(1, 1/4) = 0; indeed max(|3|, |4|) = 1 at every nonarchimedean absolute value, since |3|, |4| ≤ 1 and 1 = |4 − 3|. T = (3, 1/4) has value ln max(1, 4) = ln 4 ≈ 1.386294.
- *One site, flag on, over ℝ or ℂ.* The bounds are ln 4 and ln 5 at T = (3, 4), λ = 1, and the price is ln 5 ≈ 1.609438: the covector conj(T)/‖T‖ has operator norm 1 and maps T to ‖T‖ = 5. Law (5) agrees: soft_(1/2)(ln 3, ln 4) = (1/2)·ln 25 = ln 5.
- *Zero width function.* With W = 0 and the flag off the two bounds coincide on every S, so the entry size is the only price there; the wire on q letters gets 0. With the flag on the wire lies between 0 and (λ/2)·ln q, the value of the ℓ² size (ArithmeticTensorProductFormula §2.5).

### Examples

The weights and norms over ℚ(i) (1.1, 1.3); the one-site prices (1.4).

### Dependencies

1.1 needs ArithmeticTensorProductFormula §2.1. 1.2 needs 1.1, ArithmeticTensorProductFormula §§2.1, 2.2 and 2.3. 1.3 needs 1.1, 1.2, 1.4, ArithmeticTensorProductFormula §§1.3 and 2.3. 1.4 needs 1.1, 3.1, ArithmeticTensorProductFormula §§2.1, 2.2 and 2.3.

## Layer 2: flats

### 2.1 Flats and their pull-backs

A *flat* over a field K₀ on a metric space of sites E is a dual-test price p on E over K₀ (ArithmeticTensorPricesPartII §8.4) whose wire pseudometric d_p is the distance of E (‖a − b‖ on a normed space).
- (F_E): there is a flat over ℚ on E.
- (F_d) is (F_E) for E = ℝ^d.

(i) If f : E′ → E preserves distances and p is a flat on E, then x ↦ p(f_*x) is a flat on E′. Hence (F_E) ⟺ (F_(dim E)) for finite-dimensional E, and (F_d) ⇒ (F_(d′)) for d′ ≤ d.

Route. By PlanarPricesInPositiveCharacteristic §1.2 (API "Pull-backs and multiples", with c = 1), x ↦ p(f_*x) is a dual-test price on E′ with wire pseudometric d_p(f(a), f(b)) = dist(f(a), f(b)) = dist(a, b). An orthonormal basis (Mathlib `stdOrthonormalBasis`) gives a linear isometry of E onto ℝ^(dim E) and back, and ℝ^(d′) embeds isometrically in ℝ^d by the first coordinates.

Remark (no status here). (F_2) is ArithmeticTensorPricesPartII §8.4(d) at K = ℚ, and by (i) it gives (F_d) for d ≤ 2. The library takes (F_2) as the base of its induction on the dimension (HeckeWeil/Flats/Induction.lean), which a later part of the family states. ArithmeticTensorPricesPartII §8.4(d) rests on the inputs of its §8.1, stated there with locators only. Apart from the planar corollary 15.3, no statement here uses it: in dimension at most 2, as in every other, the statements below take the flat as a hypothesis.

*Needs:* ArithmeticTensorPricesPartII §8.4; PlanarPricesInPositiveCharacteristic §1.2; Mathlib `stdOrthonormalBasis`, `EuclideanSpace`.

Locators: OAI26lib HeckeWeil/Flats/Spec.lean (API, the class of flats in every dimension), HeckeWeil/Flats/Euc/Frame.lean; Transcendence/Schanuel/TensorPrice/Basic.lean (Price.d, the wire pseudometric; Price.pull, the pull-back); HeckeWeil/T/Prices.lean (anchor, which pulls a flat back along an orthonormal frame).

*Status:* definitions; (i) T1.

**Checks.**

- *(F_0) holds.* On a one-point space the zero function is a dual-test price (each law holds with every value 0), and its wire pseudometric is 0, the distance.
- *Distances, not just maps.* Pulling back along the dilation u ↦ 2u gives wire pseudometric 2‖a − b‖, so not a flat; the multiple c = 1/2 of the same API restores ‖a − b‖. Pulling back along a constant map gives the zero price, a flat only on a one-point space.
- *A line in the plane.* Along t ↦ (t, 0), the wire between 0 and 3 on q letters costs 3·log₂ q in the pull-back, as on ℝ.

### Examples

(F_0), dilations and lines (2.1).

### Dependencies

2.1 needs ArithmeticTensorPricesPartII §8.4 and PlanarPricesInPositiveCharacteristic §1.2.

## Layer 3: books and the recognition of the direct-sum law

This layer shows that a function of tensors at a tariff that obeys every law of a price except the direct-sum law, and has a crude bound for sums, obeys the direct-sum law at its shared-bit rate. It is stated at every tariff and on every set of sites.

### 3.1 Books, rules and the shared-bit rate

Let S be a set of sites, W a width function on S, K a field and C a tariff on K.
- A *book* p assigns a value p(L, T) ∈ ℝ ∪ {−∞} to every layout L of a finite X on S and every T : X → K. Views are read through expansions: p(V, T) is p at the dense layout of the classes and the expansion of T (ArithmeticTensorProductFormula §3.2).
- p *obeys the rules at C* (at W) if it satisfies laws (1)–(4) and (6) of ArithmeticTensorProductFormula §2.3, all but the direct-sum law. Law (6) reads W only on pairs; the library's case is a real normed space with W({a, b}) = ‖a − b‖.
- For a nonempty finite s ⊆ S, w ≥ 0 and layouts L with support in s:
  - Crude(s, w): p(L, Σ_(i∈I) T_i) ≤ c + w·ln|I| whenever I is finite and nonempty and p(L, T_i) ≤ c ∈ ℝ ∪ {−∞} for all i;
  - Fold(s, w): p(L, Σ_i T_i) ≤ soft_w(p(L, T_i))_i for every finite family;
  - Split(s, w): equality in Fold for block families on s (law (5) of ArithmeticTensorProductFormula §2.3).
- The *shared-bit rate* is ρ_p(s) = p°(copies_s, 1)/ln 2, the real value of the label with two values seen at every point of s (ArithmeticTensorProductFormula §3.1), in units of ln 2. The expansion of (copies_s, 1) is Σ_(j∈{0,1}) ⊗_(a∈s) e_j on {0, 1}^s.

Lean: `ObeysRules` (laws (1)–(4) and (6), with the two conditions on W), `Crude`, `Fold` and `Split` (on layouts of finite index sets whose support lies in s), and `rate`, read at the dense layout `labelData` of {0, 1}^s and the tensor `sharedLabel`, the expansion above.

*Needs:* ArithmeticTensorProductFormula §§2.2, 2.3, 3.1 and 3.2.

Locators: OAI26lib HeckeWeil/T/Core/Book.lean (Book, Rules, Direct, Rules.price, Price.rules), HeckeWeil/T/Core/Fold.lean (Fold, Crude, Split, Fold.crude, Fold.mono), HeckeWeil/T/Core/Shared.lean (the rate).

*Status:* definitions.

**Checks.**

- *Fold gives Crude.* soft_w(x) ≤ max_i x_i + w·ln m for m entries, so Fold(s, w) implies Crude(s, w).
- *The rate of the ℓ² size.* At one site, with the flag on, the expansion of the label is (1, 1), and the ℓ² size λ·ln‖·‖₂ (ArithmeticTensorProductFormula §2.5) gives λ·ln √2, so ρ = λ/2.

### 3.2 Recognition from a crude bound

(i) Let p obey the rules at C on (S, W) and s ⊆ S be nonempty and finite. If Crude(s, w) holds for some w, then Split(s, ρ_p(s)) and Fold(s, ρ_p(s) + |s|·c_C). In particular this holds for a book on a real normed space E with W({a, b}) = ‖a − b‖, the library's setting.

Lean: `split_and_fold_of_crude`.

Route (outline, the library's steps).
1. *Types.* Expand (Σ_i T_i)^⊗n over words and group the words by type a ∈ ℕ^I.
2. *Block families.* For a block family, the words of one type are, after local reindexing at each point of s, ⊗_i T_i^⊗(a_i) times the label on s with multinomial(a) values, so the rules give their sum the value Σ_i a_i·p(T_i) + ρ_p(s)·ln multinomial(a). Each type class is a restriction of the power, which gives the lower bound. The crude bound over the types gives the upper bound: there are at most (n + 1)^|I| of them, since a type a has Σ_i a_i = n, so a ↦ a injects the types into {0, …, n}^I. This is the count of types that the route of LargeDeviations §6.1 uses (there for samples of size n + 1, at most (n + 2)^|α| types); its stated targets, the bounds on a type class and Sanov's theorem, are not used.
3. *No entropy estimate.* By the multinomial theorem, n·soft_ρ(p(T_i))_i is exactly the soft maximum at width ρ, over the types a, of Σ_i a_i·p(T_i) + ρ·ln multinomial(a). The number of types enters each bound through a term O(ln(n + 1)); divide by n and let n → ∞.
4. *Fold.* Tag each summand by a direct-sum tag seen at every point of s. Erasing the tags of a family indexed by I costs at most |s|·c_C·ln|I|, which gives Crude(s, ρ + |s|·c_C), and the same expansion without the block hypothesis gives Fold from Crude at the same width.

The same route covers both values of the flag: with the flag off, c_C = 0 and local matrices with entries of absolute value at most 1 cost nothing; with the flag on, a local matrix costs the charge of its Euclidean operator norm and erasing tags pays |s|·c_C. For a nonarchimedean C, through the dictionary of ArithmeticTensorProductFormula §2.4, a book that obeys the rules at C and has a crude bound on s is a crude price on s in the sense of ArithmeticTensorProductFormulaPartII, with the flag of crude prices on (kernels with entries of absolute value at most 1, not the flag of a tariff), charge the scale of C and width ρ_p(s); (i) is then the folding and direct-sum law of such prices. This section states the recognition at every tariff, with one route for both flags.

*Needs:* §3.1; ArithmeticTensorProductFormula §§2.3 and 3.2; LargeDeviations §6.1; Tau Ceti `TauCeti.softMaximum`.

Locators: OAI26lib HeckeWeil/T/Core/Direct.lean (the type-class values, the lower and upper bounds and the limit), HeckeWeil/T/Core/Words.lean (the multinomial identity and the count of types), HeckeWeil/T/Core/Fold.lean (Split.tag, Split.crude); ArithmeticTensorPricesPartII §9.0(a), route step 2, has the argument for profiles on ℝ² over ℂ; PlanarPricesInPositiveCharacteristic §1.4 is the direct-sum law of dual-test prices; OAI26RHE Section 3.2.1.2 (p. 126), paragraph "Recognizing the direct sum rule" (p. 127), states the recognition for its tensor functionals, and ACT Section A8 (p. 22) for its admissible functionals.

Route detail: the outline follows the proofs in Book, Fold, Shared, Direct and Words; the tag lemmas are taken by statement.

*Status:* T2.

**Checks.**

- *Nonarchimedean, one point.* For the entry size at a nonarchimedean C and s = {a}, ρ = 0 and c_C = 0, and Fold({a}, 0) says that a sum costs at most its most expensive summand, as for the largest absolute value of the entries.
- *The term |s|·c_C is needed.* For the ℓ² size at one site with λ = 1, ρ = 1/2 and Fold({a}, 1) holds by the triangle inequality: soft_1(ln‖T_i‖) = ln Σ_i ‖T_i‖ ≥ ln‖Σ_i T_i‖. Fold at the rate 1/2 fails: for T₁ = T₂ = (1), p(T₁ + T₂) = ln 2 ≈ 0.693147, while soft_(1/2)(0, 0) = (1/2)·ln 2 ≈ 0.346574.

### 3.3 Prices fold at their rate

(ii) Let P be a price at C on S at W (ArithmeticTensorProductFormula §2.3) and s ⊆ S nonempty and finite. Then ρ_P(s) = W(s) + c_C and Fold(s, W(s) + (|s| + 1)·c_C). For a Euclidean price, W = w.

Route.
- *The rate.* The two members ⊗_(a∈s) e_j (j = 0, 1) of the expansion of (copies_s, 1) form a block family on s. Each has value 0: it is the image of 1 on the one-element layout under a local matrix of operator norm 1, and back under a covector of operator norm 1 (the unit of 1.4). Law (5) gives soft_(W(s)+c_C)(0, 0) = (W(s) + c_C)·ln 2.
- *A crude bound.* For T_i (i ∈ I, |I| = m) on L with support in s, the family T_i ⊗ ⊗_(a∈s) e_i on L × (the dense layout of I^s) is a block family on s, with values P(L, T_i) by law (2), so law (5) gives its sum soft_(W(s)+c_C)(P(L, T_i))_i. Erasing the tags is the local matrix 1 ⊗ ⊗_(a∈s) (1, …, 1), of operator norm at most 1 with the flag off (ultrametric inequality) and at most m^(|s|/2) with it on, so law (4) gives P(L, Σ_i T_i) ≤ soft_(W(s)+c_C)(P(L, T_i))_i + |s|·c_C·ln m, hence Crude(s, W(s) + (|s| + 1)·c_C).
- *Fold.* 3.2(i) gives Fold(s, ρ + |s|·c_C).

Comparison. ArithmeticTensorProductFormula §4.3 gives, at full tariffs and for scored prices, the value of copies_u and the sum bound soft_(W(u)+c_C) + |u|·c_C·ln m. The Fold form here is stronger, since soft_(v+d)(x) ≤ soft_v(x) + d·ln m for m entries; the second step of the route gives that unscored sum bound directly at every tariff.

*Needs:* §§1.4, 3.1, 3.2; ArithmeticTensorProductFormula §§1.3, 2.3, 3.1 and 3.2.

Locators: OAI26lib HeckeWeil/T/Core/Fold.lean (Direct.split, Split.rate, Split.crude), HeckeWeil/T/Core/Direct.lean (the price case).

*Status:* T2.

**Checks.**

- *Two points at the cold tariff.* For s = {a, b} the label is the wire E_ab(2), and ρ = w({a, b}) = ‖a − b‖, as the wire value ‖a − b‖·ln 2 of a Euclidean price requires.
- *Width comparison.* For x = (0, 0) and d = 1: soft_1(0, 0) = ln 2 ≈ 0.693147 ≤ soft_0(0, 0) + 1·ln 2 = 0.693147, equality at equal entries.

### Examples

The entry size and the ℓ² size at one site (3.1, 3.2); the wire (3.3).

### Dependencies

3.1 needs ArithmeticTensorProductFormula §§2.2, 2.3, 3.1 and 3.2. 3.2 needs 3.1, ArithmeticTensorProductFormula §§2.3 and 3.2, and LargeDeviations §6.1. 3.3 needs 1.4, 3.1, 3.2, ArithmeticTensorProductFormula §§1.3, 2.3, 3.1 and 3.2.

## Layer 4: the adelic height inequality and anchors

### 4.1 The adelic height inequality

(a) Let Q be a function of tensors over a number field K on layouts, with values in ℝ ∪ {−∞}. Q has the *adelic height inequality* if, for every L, every nonzero integral T on L, every finite set s of places of K containing all infinite places, all reals a_v (v ∈ s) and every δ > 0, the following holds: if for infinitely many n every v ∈ s has a tensor Z over K on L^n with Q(L^n, Z) ≤ n·(Q(L, T) − δ) and ‖T^⊗n − Z‖_v ≤ e^(n·a_v), then Σ_(v∈s) n_v·a_v ≥ 0. Z may depend on v and n. With 2 in place of e the predicate is the same: a rate a′ in base 2 is the rate a′·ln 2 in base e, since 2^(n·a′) = e^(n·a′·ln 2), and the sign of Σ_(v∈s) n_v·a_v does not change.

Lean: `HasAdelicHeightInequality`, with the power L^n of the layout as `powData` and ‖·‖_v as `tensorNorm`; the inequality Q(L^n, Z) ≤ n·(Q(L, T) − δ) is read in ℝ ∪ {−∞}.

*Needs:* §1.1; ArithmeticTensorProductFormula §2.2; Tau Ceti `TauCeti.GlobalNumberFields.Place`.

Locators: OAI26lib HeckeWeil/T/Exact/Anchor.lean (Anchor, its height field); HeckeWeil/T/Coffer/Discount.lean (Fence, the predicate at one set of places with rates in powers of 2).

*Status:* definition.

**Checks.**

- *Z = 0 is consistent.* If Q(0) = −∞, then Z = 0 is allowed with a_v = ln‖T‖_v, and the conclusion Σ_(v∈s) n_v·ln‖T‖_v ≥ 0 holds for integral T ≠ 0, since ‖T‖_v ≥ |T_x|_v for a nonzero entry T_x and Σ_(v∈s) n_v·ln|T_x|_v ≥ 0 for a nonzero algebraic integer (ArithmeticTensorPrices §2.1).
- *Non-example.* Q ≡ −∞ fails it: Z = T^⊗n is always allowed, with error 0 ≤ e^(−n), so a_v = −1 at every v in s gives Σ_(v∈s) n_v·a_v = −Σ_(v∈s) n_v ≤ −1 < 0, since the weights of the infinite places alone sum to 1 (for K = ℚ and s = {∞, 2} the sum is −2).

### 4.2 Anchors

(b) An exact price H on E over K is an *anchor* if:
- (subadditivity) H°((f + g)_*L, T) ≤ H°(f_*L, T) + H°(g_*L, T) for every layout L of a finite X on a set I, every T : X → K and all f, g : I → E;
- (height) H has the adelic height inequality.

Lean: `IsAnchor`, over `IsExactPrice`; f_*L is `mapData` along f.

*Needs:* §4.1; ArithmeticTensorProductFormula §2.3.

Locators: OAI26lib HeckeWeil/T/Exact/Anchor.lean (Anchor).

*Status:* definition.

**Checks.**

- *Wires.* For the wire E_ab(q), subadditivity is the triangle inequality ‖f(a) + g(a) − f(b) − g(b)‖ ≤ ‖f(a) − f(b)‖ + ‖g(a) − g(b)‖, times ln q.
- *g = 0.* All legs at the origin give H° = 0 at the cold tariff (1.4: both bounds are 0 for the trivial absolute value), and subadditivity becomes an equality. At f = g it is an equality by homogeneity at 2.

### 4.3 Comparisons

Remarks.
- (i) For a flexible price H for the trivial absolute value of K (ArithmeticTensorPrices §8.3), read in nats through the dictionary of ArithmeticTensorProductFormula §2.2, the adelic height inequality at T implies the height inequality of ArithmeticTensorPrices §11.1 at T: given finite places s₀ and rates there, add the infinite places w with Z = 0 and a_w = log₂‖T‖_w (‖T^⊗n‖_w = ‖T‖_w^n), and the conclusion is Σ_(v∈s₀) n_v·a_v + arch(T) ≥ 0. It also implies the archimedean obstruction of ArithmeticTensorPrices §11.1 at T at every rate: if it failed at (α, γ), one Z for all infinite w with a_w = −α and δ = γ would give −α ≥ 0. ArithmeticTensorPrices §11.4 states the predicate for flexible prices, with these two implications. OAI26RHE Definition 3.44 (p. 157) has the shape of the first case: finite places only, a_v > 0, and the conclusion Σ n_v·a_v ≤ h_∞(T).
- (ii) The library states (height) through a coefficient family k and a temperature t: t·ln‖T^⊗n − Z‖_v ≤ n·b_v, with conclusion Σ_(v∈s) n_v·b_v ≥ 0. This is (a) with a_v = b_v/t, for every k and t, since ‖ι(·)‖_(C_t) = ‖·‖_v (1.1).

*Needs:* §§1.1, 4.1, 4.2; ArithmeticTensorPrices §§8.3, 11.1 and 11.4; ArithmeticTensorProductFormula §§2.2 and 2.4.

Locators: OAI26lib HeckeWeil/T/Exact/Anchor.lean (Anchor); OAI26RHE Definition 3.44 (p. 157).

*Status:* T1.

**Checks.**

- *(ii) on one element.* For L one-element and T = 1, ‖1^⊗n − Z‖_v = |1 − z|_v; with Z = 0, b_v = 0 for every v, and the conclusion 0 ≥ 0 holds.
- *(i) over ℚ(√2).* For T = (1, 1) on two sites, ‖T‖_w = √2 at both real places w, each of weight n_w = 1/2. The added rates a_w = log₂ √2 = 1/2 give Σ_w n_w·a_w = 1/2 = arch(T) = Σ_w n_w·log₂‖T‖_w. Rates already multiplied by the weights, n_w·log₂‖T‖_w = 1/4, would give Σ_w n_w·a_w = 1/4, short of arch(T). Over ℚ, whose one infinite place has weight 1, the two readings agree.

### Examples

Z = 0 and Q ≡ −∞ (4.1); wires (4.2).

### Dependencies

4.1 needs 1.1 and ArithmeticTensorProductFormula §2.2. 4.2 needs 4.1 and ArithmeticTensorProductFormula §2.3. 4.3 needs 1.1, 4.1, 4.2, ArithmeticTensorPrices §§8.3, 11.1 and 11.4, and ArithmeticTensorProductFormula §§2.2 and 2.4.

## Layer 5: square devices and the adelic height inequality on a Euclidean space

### 5.1 Square devices on a Euclidean space

For a dual-test price H on a real inner product space E of positive dimension over a field K, *outlines*, *devices*, *good devices* and *square devices* are those of ArithmeticTensorPricesPartII §9.0 ("Square devices") with E in place of ℝ²: the outline's map b : B → E has two points at distance 1, and placements are maps s : S → E.

*Needs:* ArithmeticTensorPricesPartII §§8.4, 9.0.

Locators: OAI26lib HeckeWeil/T/Cube/Spec.lean (Outline, Good, Square), Transcendence/Schanuel/Cube/Basic.lean (Device).

*Status:* definitions.

**Checks.**

- *The plane.* For E = ℝ² these are the definitions of ArithmeticTensorPricesPartII §9.0.
- *Positive dimension is needed.* On E = {0} no outline exists, since b(B) cannot contain two points at distance 1; so no dual-test price on a point has square devices.

### 5.2 Composition of asymptotic spans

(a) Let x be an object and V a live set of objects on a set S of sites over a field K (ArithmeticTensorPricesPartII §8.4). Suppose that for every c > 0 and ε > 0 there are an integer J ≥ 1 and a finite set 𝒜 of pairs (ℓ, a) with ℓ ≥ 1, each a asymptotically spanned by the set of products of ℓ members of V, such that for all large n the tensor x^⊗(Jn) is dual-tested by the words of length Jn over 𝒜 at precision c·Jn and entropy ε·Jn. Then x is asymptotically spanned by V.

Route (the library's).
1. Dual tests at one precision compose, the entropies adding. A product of two dual tests is a dual test of the product, at a precision lowered by a multiple of the lengths of the words, since every object has a nonzero multiple with short entries.
2. V being live, every object has at every precision a dual test of finite entropy by words of any length ℓ ≥ 1 over restrictions of ℓ-th powers of one nonzero member of V.
3. Hence, for large N, every word of length N over 𝒜 is dual-tested at precision c·N and entropy ε·N by the words of length N over a finite set of pairs (ℓ, a), each a a restriction of a product of ℓ members of V: a letter occurring k times is replaced through the span of its k-th power if k is large against N, and through the exact tests of step 2 otherwise.
4. Composing with the hypothesis gives the tests of x^⊗(Jn), and one product with an exact test of x^⊗i, i < J, those of x^⊗(Jn+i).

This statement is on the definitions of ArithmeticTensorPricesPartII §8.4, which does not state it, and belongs beside that section.

*Needs:* ArithmeticTensorPricesPartII §8.4.

Locators: OAI26lib Transcendence/Schanuel/TensorPrice/Composition.lean (the composition of spans, proved there), Transcendence/Schanuel/TensorPrice/Duality.lean; the law class of Transcendence/Schanuel/TensorPrice/Basic.lean has the same statement as a field.

Route detail: the outline follows the proofs in Duality.lean and Composition.lean.

*Status:* T2.

**Checks.**

- *J = 1 and one letter.* With 𝒜 = {(1, x)} for x ∈ V, the words of length n are x^⊗n itself, which dual-tests itself at entropy 0; the conclusion, x spanned by V, holds trivially.
- *Liveness is used by the route only.* If V has no nonzero member, the words over 𝒜 are zero tensors, and a unit vector at a nonzero entry is a 0-short test that annihilates them and pairs nonzero with x^⊗(Jn) unless x = 0; so the hypothesis forces x = 0, which is spanned by every set (the empty test set). The statement keeps the hypothesis that V is live.

### 5.3 Square devices give the adelic height inequality

Let K be a number field and H a dual-test price on E over K with d_H(a, b) = ‖a − b‖ and square devices (5.1). Then H, read with −∞ at the object 0, has the adelic height inequality (4.1).

This is ArithmeticTensorPricesPartII §9.0(c) with three changes: E for ℝ²; any finite set of places containing the infinite ones, with n_v-weighted rates, for the embeddings and the places above 2; approximations for infinitely many n, not for all large n, which is a stronger conclusion. Since H is in bits, the predicate is read for H itself; it is the same for ln 2·H (4.1).

Route (outline, the library's steps).
1. *Finite placements.* It suffices to prove it for x ↦ H(f_*x), f : S → E with S finite and nonempty.
2. *A discounted tile.* A failure at T, with rates a satisfying Σ_v n_v·a_v < 0 and saving δ, makes some power of T a discounted tile: with the pieces at the places of s and the shared bit as tests, every family of dual-test prices bounded on the tests by multiples of H plus errors carries a bond on the tile at mass −1 per copy, with bill (multiple)·(H(tile) − 20) plus twice the errors; words are grouped by histogram. Its arithmetic core: when an integral vector is split at each place into at most 2^b pieces with integer weights and a + b + c + log₂|X| < 0, the pieces of weight ≥ 0 dual-test it at precision c, since for a c-short integral functional f orthogonal to them, ⟨f, T⟩ is an algebraic integer small at every place of s, hence 0 by ArithmeticTensorPrices §2.1.
3. *Amplification.* Square devices for the tile, the outline's unit pair and coupons give finite menus D, Y with a price gap. For N large, (lower) and (upper) of a good device finance them at every map of B, so D is asymptotically below Y, and the transaction law reverses the gap. The inputs are ArithmeticTensorPricesPartII §8.4(a)–(c) and the composition of spans 5.2.

*Needs:* §§4.1, 5.1, 5.2; ArithmeticTensorPrices §2.1; ArithmeticTensorPricesPartII §§8.4, 9.0.

Locators: OAI26lib HeckeWeil/T/Coffer/Close.lean (fence_flat), HeckeWeil/T/Coffer/Short.lean (fence_square), HeckeWeil/T/Coffer/Discount.lean (Fence), HeckeWeil/T/Coffer/Places.lean (ports, weighted means, exit_zero), HeckeWeil/T/Coffer/Local.lean (Fits), HeckeWeil/T/Coffer/Stripe.lean (AtMost, the histogram grouping), HeckeWeil/T/Coffer/Vault.lean (the arithmetic core), HeckeWeil/T/Coffer/Finance.lean, HeckeWeil/T/Coffer/Boiler.lean (the call of 5.2); Transcendence/Schanuel/TensorHeight/Boundary.lean (coupons).

Route detail: the outline follows Close.lean, Places.lean and the end of Short.lean; the bond, vault, cash and finance files are taken by statement.

*Status:* T2.

**Checks.**

- *The plane.* For E = ℝ² and s the infinite places with the places above 2, this is ArithmeticTensorPricesPartII §9.0(c) for approximations along infinitely many n.
- *One site.* For T with all legs at one point, H(T) = 0 and Q(Z) ≤ −nδ forces Z = 0, so the hypothesis gives a_v ≥ ln‖T‖_v and the conclusion follows as in the first Check of 4.1.

### Examples

The plane (5.1, 5.3); one letter (5.2).

### Dependencies

5.1 needs ArithmeticTensorPricesPartII §§8.4 and 9.0. 5.2 needs ArithmeticTensorPricesPartII §8.4. 5.3 needs 4.1, 5.1, 5.2, ArithmeticTensorPrices §2.1 and ArithmeticTensorPricesPartII §§8.4 and 9.0.

## Layer 6: minimal flats over a number field

### 6.1 The CN inequality for classes of wire pseudometrics

(a) Let 𝒞 be a class of pseudometrics on nonempty finite sets with the four properties of ArithmeticTensorPricesPartII §6.2 (closed, stable under pull-back and positive multiples, insertion of points at every fraction of a segment, the two laws of ArithmeticTensorPricesPartII §6.1). Let d ∈ 𝒞 on I, t ∈ [0, 1] and o, x, y ∈ I with d(o, x) = t·d(x, y) and d(o, y) = (1 − t)·d(x, y). Then for every z ∈ I,

d(o, z)² ≤ (1 − t)·d(x, z)² + t·d(y, z)² − t(1 − t)·d(x, y)².

The wire pseudometrics of dual-test prices over a field K on finite sets of sites form such a class (ArithmeticTensorPricesPartII §8.4, route step 5), so they satisfy it.

Route. This is step 2 of the route of ArithmeticTensorPricesPartII §6.2: among the members e ≤ d agreeing with d on the pairs through o and on {x, y}, one of least total is a member whose geodesic segments from o pairwise form sectors (Busemann convexity); sectors are Euclidean (step 1 there: the crossing inequality forces the parallelogram law); and the triangle inequality along the segment from o to z turns the two laws of cosines into the inequality.

This clause belongs with ArithmeticTensorPricesPartII Layer 6, after its §6.2, which derives it inside its route without stating it.

*Needs:* ArithmeticTensorPricesPartII §§6.1, 6.2, 8.4.

Locators: OAI26lib Transcendence/Tensor/WireGeometry/Comparison.lean (Family.cat); Transcendence/Schanuel/Cube/Geodesic.lean (the wire laws, compactness and insertion of dual-test prices as a class, and the geodesic realisation).

Route detail: the route is the outline of ArithmeticTensorPricesPartII §6.2, step 2.

*Status:* T2.

**Checks.**

- *Equality in the Euclidean plane.* For o = (1 − t)x + t·y, the identity ‖(1 − t)x + t·y − z‖² = (1 − t)‖x − z‖² + t‖y − z‖² − t(1 − t)‖x − y‖² is the equality case.
- *ℓ¹ fails it.* On x = (0, 0), y = (1, 1), o = (1, 0) (at fraction 1/2 for ℓ¹) and z = (0, 1): d(o, z)² = 4, while the right side is 1/2 + 1/2 − (1/4)·4 = 0; ℓ¹ also fails the crossing inequality (first Check of ArithmeticTensorPricesPartII §6.1).
- *t = 0.* Then d(o, x) = 0 and the inequality reads d(o, z)² ≤ d(x, z)², which the triangle inequality gives.

### 6.2 Minimal flats are homogeneous

Let E be a real inner product space of positive dimension and K a number field. Given (F_E):
- (i) the dual-test prices on E over K with d = ‖·‖ form a nonempty compact set 𝒫_K;
- (ii) 𝒫_K has pointwise minimal elements, and each is positively homogeneous: H((r·)_*x) = r·H(x) for every object x and r ≥ 0.

Route.
- (i) The change of field of ArithmeticTensorPricesPartII §8.4(c) along ℚ → K keeps the values at objects over ℚ, among them the wires E_ab(2), whose entries are 0 and 1; so it carries a flat over ℚ into 𝒫_K. Compactness is PlanarPricesInPositiveCharacteristic §5.3(a).
- (ii) Minimal elements exist and are homogeneous for r > 0 by PlanarPricesInPositiveCharacteristic §5.3(a) and (c). At r = 0 all legs lie at the origin and the value is 0 (ArithmeticTensorPricesPartII §8.4(a)).

What this section adds to PlanarPricesInPositiveCharacteristic §5.3 is the non-emptiness over K given (F_E).

*Needs:* §2.1; ArithmeticTensorPricesPartII §8.4; PlanarPricesInPositiveCharacteristic §5.3.

Locators: OAI26lib HeckeWeil/T/Cube/Base.lean (Base, Homog, base, Base.homog), HeckeWeil/T/Coffer/Close.lean (exists_fence), Transcendence/Schanuel/TensorPrice/Mask.lean (extend_field, the change of field).

*Status:* (i), (ii) T1.

**Checks.**

- *Homogeneity on a label.* With w_p = V₁ (PlanarPricesInPositiveCharacteristic §5.2), the label Δ(2) at the corners (0, 0), (1, 0), (0, 1) costs (2 + √2)/2 ≈ 1.707107 bits, and at the corners dilated by 3 it costs ≈ 5.121320 = 3·1.707107.
- *r = 0.* The value 0 at the origin is 0·H(x).

### 6.3 Minimal flats have square devices

(iii) In the setting of 6.2, given (F_E), each minimal element of 𝒫_K has square devices (5.1).

Route (outline, the library's steps).
1. *Certification.* A minimal H is certified: for a target placement, compactness and minimality give a finite placement, a finite test list and η ∈ (0, 1/4] such that every dual-test price within η of the distances there and at most H + η on the list is at least H − 1/8 at the target.
2. *A challenge.* For a certified placement, a challenge on a grid indexed by its sites, one direction of E per site, is won: sparse and rough from the scaffold; lower from tile bounds and upper from nets, both through a geodesic realisation of the Euclidean pseudometric carrying the price, whose space satisfies the CN inequality 6.1(a); the chord inequality there; and frames built by repeated midpoints.
3. *Reduction* assembles square devices.

ArithmeticTensorPricesPartII §9.0, route steps 3 and 5, is this route on ℝ² from ArithmeticTensorPricesPartII §8.4(d). The inputs are ArithmeticTensorPricesPartII §8.4(a) and (c), which make the wire pseudometrics of dual-test prices over K a class as in ArithmeticTensorPricesPartII §6.2, and the CN inequality for such classes, 6.1(a).

*Needs:* §§5.1, 6.1, 6.2; ArithmeticTensorPricesPartII §§6.2, 8.4, 9.0.

Locators: OAI26lib HeckeWeil/T/Cube/Base.lean (Base.certified, reduction), HeckeWeil/T/Cube/Proof.lean (square), HeckeWeil/T/Cube/Grid.lean, HeckeWeil/T/Cube/Micro.lean, HeckeWeil/T/Cube/MicroConclusion.lean; Transcendence/Schanuel/Cube/Scaffold.lean, Transcendence/Schanuel/Cube/Geodesic.lean (the chord inequality).

Route detail: Micro, MicroConclusion, Grid and Pins are taken by statement.

*Status:* T2.

**Checks.**

- *The plane.* For E = ℝ², ArithmeticTensorPricesPartII §9.0(b) states square devices for one dual-test price with Euclidean wires, which its route takes minimal (its route steps 3 and 5); (iii) gives them to each minimal element.
- *Positive dimension.* For E = {0}, 𝒫_K is the zero price, minimal and homogeneous, without square devices (5.1, Checks); so (iii) needs dim E ≥ 1 and (i)–(ii) do not.

### Examples

A label in the plane (6.2); the Euclidean equality and ℓ¹ (6.1).

### Dependencies

6.1 needs ArithmeticTensorPricesPartII §§6.1, 6.2 and 8.4. 6.2 needs 2.1, ArithmeticTensorPricesPartII §8.4 and PlanarPricesInPositiveCharacteristic §5.3. 6.3 needs 5.1, 6.1, 6.2 and ArithmeticTensorPricesPartII §§6.2, 8.4 and 9.0.

## Layer 7: exact prices and anchors from flats

### 7.1 Exact prices from homogeneous flats

(a) Let K be a field and p a positively homogeneous dual-test price on E over K with d_p = ‖·‖. Then H(L, T) = ln 2·p(L, T) for T ≠ 0 (p at the object of L and T), with H(L, 0) = −∞, is an exact price on E over K (ArithmeticTensorProductFormula §2.3), and p((f + g)_*x) ≤ p(f_*x) + p(g_*x) for all objects x on a set I and f, g : I → E.

Route.
- *A price.* p with −∞ at 0 is a local price for the trivial absolute value at the width w_p (PlanarPricesInPositiveCharacteristic §1.4), and w_p(S) = V₁(S) = w(S) for finite nonempty S ⊂ E (PlanarPricesInPositiveCharacteristic §5.2 with C = E; ArithmeticTensorProductFormula §1.3). So H is a price at the cold tariff on E at w by ArithmeticTensorProductFormula §2.4 (⇐), law (6) coming from ArithmeticTensorPrices §9.2(c).
- *Exact.* Homogeneity is the hypothesis. Translation invariance is ArithmeticTensorPricesPartII §1.2(a), since w({a, b}) = ‖a − b‖.
- *Subadditivity.* (f + g)/2 lies at fraction 1/2 between f and g for d_p, so PlanarPricesInPositiveCharacteristic §5.1 gives p(((f + g)/2)_*x) ≤ (p(f_*x) + p(g_*x))/2; then homogeneity at 2.

PlanarPricesInPositiveCharacteristic §5.4 obtains geometric prices from minimal planar dual-test prices; this is its form on every E, at the cold tariff, together with subadditivity.

*Needs:* ArithmeticTensorProductFormula §§1.3, 2.3 and 2.4; ArithmeticTensorPrices §9.2; ArithmeticTensorPricesPartII §§1.2, 8.4; PlanarPricesInPositiveCharacteristic §§1.4, 5.1, 5.2.

Locators: OAI26lib HeckeWeil/T/Exact/Convert.lean (price, subadd, exactPrice; the identification of w_p with the Gaussian width comes there from the library's flat-law and correspondence classes).

*Status:* T1.

**Checks.**

- *Wires.* H(E_ab(q)) = ln 2·‖a − b‖·log₂ q = ‖a − b‖·ln q, the value law (5) gives the wire at w({a, b}) = ‖a − b‖.
- *A point.* For E = {0}, p is the zero price and H is 0 on nonzero tensors and −∞ at 0, the exact price on a point.
- *The conversion to a cold price does not use homogeneity.* Without it the same route still gives a price at the cold tariff, translation invariant by ArithmeticTensorPricesPartII §1.2(a), but it does not establish exactness, and its subadditivity step uses homogeneity at 2. Since H = ln 2·p off 0, the dilation law of an exact price at a nonzero T is, after division by ln 2, the equation p((r·)_*x) = r·p(x) for r > 0 at the object x of L and T; so this price is exact exactly when p satisfies that equation at the objects of nonzero tensors. On a point, p = 0 does, and H is the exact price above.

### 7.2 Anchors from flats

(b) Let K be a number field and dim E ≥ 1. Given (F_E), there is an exact price on E over K that is an anchor (4.2).

Route. 6.2 gives a minimal H₀ ∈ 𝒫_K, homogeneous, and 6.3 gives it square devices; 5.3 gives it the adelic height inequality. By 7.1(a), H = ln 2·H₀ is an exact price and subadditive, and the inequality passes to H, δ rescaling by ln 2. In the library the rates are a_v = b_v/(t·ln 2).

The library's proof installs its law class by a term assembled with the planar statement and the diagonal argument; of that class, this route calls only fields that are ArithmeticTensorPricesPartII §8.4(a)–(c), not the planar field, and Layers 8–14 call none; the composition of spans 5.2 is called as a lemma.

*Needs:* §§2.1, 4.1, 4.2, 5.3, 6.2, 6.3, 7.1.

Locators: OAI26lib HeckeWeil/T/Exact/Exists.lean (anchor_exists, proved there: for a number field K and a nontrivial E, a dual-test price over ℚ on E with d = dist gives an exact price that is an anchor), HeckeWeil/T/Exact/Laws.lean (the law class).

*Status:* T1 given 5.3 and 6.3 (both T2).

**Checks.**

- *Rates.* A rate of −1 bit per copy is −ln 2 ≈ −0.693147 nats, and the sign of Σ n_v·a_v does not change.
- *Dimension 0 needs no flat.* On E = {0}, the zero price is exact and has the adelic height inequality (first Check of 4.1 with Q(Z) ≤ −nδ forcing Z = 0), so an anchor exists there trivially; the route needs dim E ≥ 1 only for square devices.

### Examples

Wires and the point (7.1).

### Dependencies

7.1 needs ArithmeticTensorProductFormula §§1.3, 2.3 and 2.4, ArithmeticTensorPrices §9.2, ArithmeticTensorPricesPartII §§1.2 and 8.4, and PlanarPricesInPositiveCharacteristic §§1.4, 5.1 and 5.2. 7.2 needs 2.1, 4.1, 4.2, 5.3, 6.2, 6.3 and 7.1.

## Layer 8: a common eigenvector lemma

### 8.1 Dominated homomorphisms of a commutative monoid

Let M be a commutative monoid and p : M → [0, ∞) with p(1) = 1, such that for every x ∈ M some C_x has p(xy) ≤ C_x·p(y) for all y. Call q : M → ℝ *p-dominated* if a·q(x) ≤ Σ_(i∈I) b_i·q(y_i) whenever I is finite, a, b_i ∈ ℝ, x, y_i ∈ M and a·p(xz) ≤ Σ_i b_i·p(y_i·z) for every z ∈ M. Then for every x₀ ∈ M there is a p-dominated monoid homomorphism q : M → (ℝ, ·) such that p(x₀^n) < b^n for all large n whenever b > q(x₀). So q(x₀) ≥ lim sup_n p(x₀^n)^(1/n).

Lean: `IsDominated` and `exists_isDominated_monoidHom`.

Route (the library's, given in full).
1. *The cone.* The p-dominated functions form a closed convex cone 𝒞 ⊂ ℝ^M containing p, of nonnegative functions, stable under the shifts q ↦ q(y·) (M is commutative), with q(y) ≤ C_y·q(1). So 𝒮 = {q ∈ 𝒞 : q(1) = 1} is compact (Tychonoff).
2. *A step.* For q₀ ∈ 𝒮, x ∈ M and b > 0 put f_n(y) = q₀(x^n·y)/b^n, t_n = f_0 + ⋯ + f_n and g_n = t_n/t_n(1) ∈ 𝒮 (t_n(1) ≥ 1). Every half-test "a·q(z) ≤ c·q(yz) for all z" passed by q₀ is passed by every g_n, the shifts commuting, and t_n(xz) = b·(t_n(z) + f_(n+1)(z) − q₀(z)). A limit q of (g_n) along a free ultrafilter on ℕ lies in 𝒮 and passes the half-tests of q₀. If Σ_n f_n(1) diverges, q(xz) ≥ b·q(z) for all z; if it converges, q(xz) ≤ b·q(z) for all z (f_n(z) ≤ C_z·f_n(1) → 0), and q₀(x^n) ≥ b^n for only finitely many n.
3. *All pairs.* By the finite intersection property in 𝒮, with one step from q₀ = p at the largest of finitely many such b, some q₁ ∈ 𝒮 has q₁(x₀z) ≥ b·q₁(z) for every b > 0 with p(x₀^n) ≥ b^n infinitely often. Adding the dichotomy for every pair (y, b), b > 0, one step at a time (each keeps the earlier half-tests), some q ∈ 𝒮 passes, for every y and b, one of the half-tests q(yz) ≥ b·q(z) for all z, or q(yz) ≤ b·q(z) for all z.
4. *Multiplicativity.* Testing at z = 1 with b just above and just below q(y) gives q(yz) = q(y)·q(z).
5. *The rate.* If q(x₀) < b while p(x₀^n) ≥ b^n infinitely often, then q(x₀) ≥ b·q(1) = b, a contradiction.

Known or new. The statement is a common eigenvector lemma for the commuting shifts on the cone 𝒞, whose slice is compact.
- AmenableGroups §9.2 (Markov–Kakutani) is for commuting continuous affine self-maps of a compact convex set, which the normalised shifts q ↦ q(y·)/q(y) are not.
- ProbabilisticAndMetricNumberTheoryPartII §3.1 is the Schauder–Tychonoff theorem for one map; AsymptoticSpectra §§1.2–1.3 is Strassen's duality, with the asymptotic rank as the largest spectral value, for semirings with a Strassen preorder; ConesOfRankKAndMonotoneFlows names generalised Perron–Frobenius and Krein–Rutman theorems as out of scope.
- ArithmeticTensorPricesPartII §5.2(i) separates compatible preorders with a power unit by tropical prices, max-plus homomorphisms; it gives no multiplicative homomorphism dominated by a linear cone.
- FritzVS2 Theorem 2.4 (p. 10) characterises the asymptotic preorder of a preordered semiring with 1 > 0 and a power universal element by monotone homomorphisms to ℝ₊ and to the tropical reals. Here no semiring order is given, and the domination by p yields none with a power universal element: for p(1) = 1 and p(g^n) = 0 (n ≥ 1) on M = {g^n}, the hypotheses hold, every p-dominated q has q(g) = 0 (from p(gz) ≤ 0·p(z) and the reverse with signs), and no power of g dominates 1.

So no roadmap of the tree states it or a statement it follows from, and its own route stays.

*Needs:* Mathlib `isCompact_univ_pi`, `Ultrafilter`, `IsCompact.elim_finite_subfamily_closed`.

Locators: OAI26lib ExtendedRiemannHypothesis/Price/Envelope/Extract.lean (OrbitCone, the dominated functions; extract), Transcendence/Schanuel/ThermalPrice/Eigenvector.lean (step, the multiplicativity lemma, find), proved there; FritzVS2 Theorem 2.4 (p. 10), compared.

*Status:* general statement, to move to a roadmap of its own; route T1.

**Checks.**

- *Doubling.* M = {g^n : n ∈ ℕ} and p(g^n) = (2^n + 1)/2, so p(1) = 1. Then p(g^n·z) ≤ 2^n·p(z) and ((2^n + 1)/2)·p(z) ≤ p(g^n·z) for all z, the second being (2^n − 1)(2^m − 1) ≥ 0. A p-dominated homomorphism has (2^n + 1)/2 ≤ q(g)^n ≤ 2^n for all n, so q(g) = 2 = lim p(g^n)^(1/n).
- *The growth hypothesis is needed.* For p(g^n) = 2^(n²), p(g·g^m)/p(g^m) = 2^(2m+1) is unbounded, and lim sup p(g^n)^(1/n) = ∞, which no real q(g) bounds.
- *p(1) = 1 is needed.* For p ≡ 0 every inequality a·0 ≤ Σ b_i·0 holds, so a p-dominated q has a·q(x) ≤ Σ b_i·q(y_i) for all reals, hence q ≡ 0, and no homomorphism (q(1) = 1) is dominated.

### Examples

Doubling and its non-examples (8.1).

### Dependencies

8.1 needs only Mathlib.

## Layer 9: fair books and candidates

### 9.1 Fair books and candidates

Let H be an exact price on E over K, (F, ι) a coefficient field at v, t > 0 and C = C_t.

(a) A book p on E over F is *fair* if:
- (upper) p(L, ι∘T) ≤ H(L, T) + t·ln‖T‖_v for T over K;
- (inherited bound) if A costs at most a for H from L to M, then p(M, ι(A)T) ≤ p(L, T) + a + t·ln‖ι(A)‖_op for T over F;
- (burst) if I is finite and nonempty, the maps f_i : Y → X (i ∈ I) are sitewise from M to L (y ~_c y′ under M implies f_i(y) ~_c f_i(y′) under L, at every point c), (i, y) ↦ f_i(y) is injective and T∘f_i = U for every i, then p(M, U) + c_C·ln|I| ≤ p(L, T);
- (scalar) p(L, aT) ≤ p(L, T) + t·ln|a| for a ∈ F.

At finite v, c_C = 0 and (burst) is monotonicity under sitewise injections. A *candidate* is a fair book that obeys the rules at C (3.1) and Fold(s, w(s) + (|s| + 1)·c_C) for every nonempty finite s.

*Needs:* §§1.1, 1.2, 3.1; ArithmeticTensorProductFormula §§2.1 and 2.3.

Locators: OAI26lib HeckeWeil/T/Extract/Fair.lean (Fair), HeckeWeil/T/Cloud/Contract.lean (Candidate).

*Status:* definitions.

**Checks.**

- *Burst at infinity is sharp.* For the ℓ² size P = t·ln‖·‖₂ at one site, two disjoint copies of U inside T = (U, U) give ‖T‖₂ = √2·‖U‖₂, so P(T) = P(U) + (t/2)·ln 2 = P(U) + c_C·ln 2, equality in (burst) with |I| = 2.
- *Prices satisfy the Fold condition.* By 3.3(ii) every price at C on E at w obeys the rules and Fold(s, w(s) + (|s| + 1)·c_C).

### 9.2 Rates, recognition and compactness

- (i) Every candidate has ρ_p(s) ≤ w(s) + c_C for every nonempty finite s.
- (ii) A fair book that obeys the rules and, for every nonempty finite s, some crude bound Crude(s, w_s), is a candidate.
- (iii) The candidates form a compact Hausdorff space in the topology of pointwise convergence of values in ℝ ∪ {−∞}, mapped to itself by every translation of the placements.

Route.
- (i) Apply (upper) to the label on s with two values, read through its expansion. H gives it w(s)·ln 2 (law (5) at the cold tariff), and the expansion has norm ‖(1, 1)‖_v, which is √2 at infinite v and 1 at finite v. So p°(copies_s, 1) ≤ (w(s) + c_C)·ln 2.
- (ii) 3.2(i) gives Fold(s, ρ_p(s) + |s|·c_C), and (i) bounds the width by w(s) + (|s| + 1)·c_C; Fold is monotone in the width.
- (iii) The rules, fairness and the Fold conditions are closed conditions; the books that obey the rules form a compact set (1.4, whose bounds use laws (1)–(4) and (6) only; on such books the two topologies agree, the values being −∞ exactly at zero tensors). H and w are translation invariant, so translations keep (upper), the inherited bound and the Fold widths.

*Needs:* §§1.4, 3.2, 9.1; ArithmeticTensorProductFormula §§1.3, 2.3, 3.1 and 3.2.

Locators: OAI26lib HeckeWeil/T/Cloud/Contract.lean (Fair.rate, candidate, Fair.shift, Candidate.shift, Candidate.of_limit, Candidate.compact), HeckeWeil/T/Core/Compact.lean.

Route detail: the compactness lemma of Core/Compact.lean is taken by statement; 1.4 gives the bounds it needs.

*Status:* (i), (ii) T1; (iii) T2.

**Checks.**

- *(i) is attained by prices.* A price has ρ(s) = w(s) + c_C exactly (3.3).
- *One point.* For s = {a}, w(s) = 0 and (i) reads ρ ≤ c_C: t/2 at infinite v, 0 at finite v.

### Examples

Burst for the ℓ² size (9.1); rates at one point (9.2).

### Dependencies

9.1 needs 1.1, 1.2, 3.1, ArithmeticTensorProductFormula §§2.1 and 2.3. 9.2 needs 1.4, 3.2, 9.1, ArithmeticTensorProductFormula §§1.3, 2.3, 3.1 and 3.2.

## Layer 10: a candidate for every tensor

### 10.1 Extraction of a candidate

Let H be an exact price on E over K, (F, ι) a coefficient field at v with ι of dense range if v is infinite, t > 0, L a layout and T over K. There is a candidate q (9.1) such that for all reals A, B with q(L, ι∘T) < A + B, for all large n some Z over K on L^n has H(L^n, Z) ≤ n·A and t·ln‖T^⊗n − Z‖_v ≤ n·B.

Route (outline, the library's steps). Let s = {0} ∪ supp L and w > w(s) + 2c_C.
1. *The envelope.* p_w(L, T′) is the infimum, over the ways of writing T′ = Σ_i a_i·ι(U_i) with finitely many a_i ∈ F and U_i over K, of soft_w(H(L, U_i) + t·ln‖a_i·ι(U_i)‖_C)_i. It is fair (burst from the Euclidean norm of disjoint copies), at least t·ln‖·‖_C, satisfies Fold at width w on every layout, has value 0 at the unit, does not increase under sitewise bijections and is subadditive on products.
2. *Extraction.* 8.1 on the commutative monoid of objects (tensors up to sitewise reindexing), with p(x) = exp(p_w(x)/w) and x₀ the object of (L, ι∘T), gives a book q = w·ln(homomorphism): additive on products, at most p_w, with Fold at width w, satisfying every inequality p_w(L × N, T₁ ⊗ V) + a ≤ p_w(M × N, U₁ ⊗ V) + b valid for all (N, V), and with p_w(L^n, ι(T)^⊗n) < n·b for large n when q(L, ι∘T) < b.
3. *A candidate.* q is fair and obeys the rules: at infinite v by approximating local matrices over F by local matrices over K and continuity, at finite v by extending local operations through marginal types. With Fold at width w it is a candidate by 9.2(ii).
4. *Descent.* If p_w(L^n, ι(T)^⊗n) < n·A + n·B″ with B″ < B, a soft budget splits a near-optimal decomposition into cheap terms, whose coefficients descend to K, and small terms, forming the error. At infinite v the descent is by density; at finite v it is the descent of max-norm distances, PadicFunctionalAnalysis §1.5.

*Needs:* §§1.1, 3.2, 8.1, 9.1, 9.2; ArithmeticTensorProductFormula §§2.3 and 3.2; PadicFunctionalAnalysis §1.5.

Locators: OAI26lib HeckeWeil/T/Cloud/Feasible.lean (candidate_for), HeckeWeil/T/Extract/Hull.lean (the envelope), HeckeWeil/T/Extract/Minor.lean (Minor, the extraction), HeckeWeil/T/Extract/Fair.lean (Fair.minor), HeckeWeil/T/Extract/Rules.lean, HeckeWeil/T/Extract/Ultra.lean, HeckeWeil/T/Extract/Package.lean, HeckeWeil/T/Extract/Descend.lean; ACT Section A7 (p. 20) and Lemma A.10 (p. 21), compared in 16.1.

Route detail: the outline follows Feasible, Hull (its definitions and the subadditivity lemmas), Minor and the end of Rules; the other files are taken by statement.

*Status:* T2.

**Checks.**

- *T = 0.* q(L, 0) = −∞ < A + B always, and Z = 0 works: H(0) = −∞ and ln 0 = −∞.
- *One element.* For T = x ∈ K^× on a one-element layout, q(ι(x)) = t·ln|x|_v by law (3). If A ≥ 0, Z = x^n has error 0. If A < 0, Z must be 0 (H(Z) = 0 for Z ≠ 0), and the error bound reads t·ln|x|_v ≤ B, which holds since t·ln|x|_v < A + B < B.

### Examples

T = 0 and one element (10.1).

### Dependencies

10.1 needs 1.1, 3.2, 8.1, 9.1, 9.2, ArithmeticTensorProductFormula §§2.3 and 3.2, and PadicFunctionalAnalysis §1.5.

## Layer 11: stationary laws by separation

### 11.1 An invariant probability by separation

(a) Let X be a compact Hausdorff space, E a commutative monoid acting on X by continuous maps τ_e (τ_0 = id, τ_(e+e′) = τ_e∘τ_(e′)), and S an additive submonoid of C(X, ℝ), stable under f ↦ f∘τ_e, whose members are each ≥ 0 at some point. Then some regular Borel probability μ on X has (τ_e)_*μ = μ for every e and ∫ f dμ ≥ 0 for every f ∈ S.

Route.
1. *A mean.* S satisfies the hypotheses of ArithmeticTensorPricesPartII §4.1 on Ω = X: 0 ∈ S, S is closed under sums, and sup f ≥ 0 for f ∈ S. So some mean M on bounded functions has M(f) ≥ 0 on S.
2. *Radon probabilities.* On C(X, ℝ), M is a positive normalised functional, so a Radon probability (ClassicalErgodicTheory §0.6). The Radon probabilities with ∫ f ≥ 0 for all f ∈ S form a nonempty compact convex set (ClassicalErgodicTheory §0.6), closed in the weak-* topology.
3. *Invariance.* The push-forwards (τ_e)_* map this set into itself, since ∫ f d(τ_e)_*μ = ∫ f∘τ_e dμ and f∘τ_e ∈ S; they are continuous, affine and commute. The Markov–Kakutani theorem (AmenableGroups §9.2) gives a common fixed point.

The library proves it directly, under the further hypothesis that S contains every f ≥ 0, which the route above does not need: it separates −1 from the closure of the convex cone of functions with a sum of translates in S (Mathlib `geometric_hahn_banach_point_closed`), represents the functional by the Riesz–Markov–Kakutani theorem (Mathlib `RealRMK.rieszMeasure`), and gets invariance because every coboundary f∘τ_e − f lies in that closure.

This statement is a corollary of ArithmeticTensorPricesPartII §4.1, ClassicalErgodicTheory §0.6 and AmenableGroups §9.2 and belongs beside ArithmeticTensorPricesPartII §4.1.

*Needs:* ArithmeticTensorPricesPartII §4.1; ClassicalErgodicTheory §0.6; AmenableGroups §9.2; Mathlib `MeasureTheory.Measure.map`.

Locators: OAI26lib HeckeWeil/T/Cloud/Mean.lean (Action, Good, stationary).

*Status:* T1.

**Checks.**

- *One point.* X = {∗}: μ is the point mass, and each f ∈ S is a constant ≥ 0.
- *Non-example.* If S contains −1, the third hypothesis fails, and no probability gives it a nonnegative integral.
- *Commutativity is used.* PSL₂(ℤ) acting on the real projective line by Möbius maps has no invariant probability: a probability invariant under a hyperbolic element is carried by its two fixed points, and z ↦ (2z + 1)/(z + 1), fixing (1 ± √5)/2, and its conjugate by z ↦ z + 1, fixing (3 ± √5)/2, have disjoint pairs. The Markov–Kakutani step needs commuting maps.

### 11.2 The cloud and climates

Let H be an exact price on E over K, k a family of coefficient fields and t > 0.
- The *cloud* 𝒦 is the product over all places v of the spaces of candidates at v (9.2(iii)). It is compact Hausdorff with its Borel σ-algebra, and E acts on it by continuous maps τ_e, (τ_e q)_v = q_v translated by e, with τ_0 = id and τ_(e+e′) = τ_e∘τ_(e′).
- For L, T over K and q ∈ 𝒦, surplus_v(L, T; q) = n_v·(q_v°(L, ι_v∘T) − H°(L, T)).
- For a Borel probability μ on 𝒦, gain_v(L, T) = ∫ q_v°(L, ι_v∘T) dμ(q) − H°(L, T).
- A *climate* is a regular Borel probability μ on 𝒦, invariant under every τ_e, such that Σ_(v∈s) n_v·gain_v(L, T) ≥ 0 for every L, every nonzero integral T and every finite set s of places containing the infinite ones.

*Needs:* §§1.1, 4.2, 9.2.

Locators: OAI26lib HeckeWeil/T/Cloud/Feasible.lean (the cloud, surplus, feasible), HeckeWeil/T/Cloud/System.lean (action, tested, tests, surplus_nonpos, enlarge, surplus_prod, gain, Climate).

*Status:* definitions.

**Checks.**

- *Surplus at finite places.* For integral T and finite v, (upper) gives q_v(ι∘T) ≤ H(T) + t·ln‖T‖_v ≤ H(T), so surplus_v ≤ 0; enlarging s lowers the sums.
- *Units.* surplus_v(pt, 1; q) = n_v·(0 − 0) = 0 for the one-element layout.

### 11.3 Climates exist

Let H be an anchor on E over K and k a family dense at infinity.
- (i) For L, nonzero integral T and s as in 11.2, some q ∈ 𝒦 has Σ_(v∈s) surplus_v(L, T; q) ≥ 0.
- (ii) A climate exists.

Route.
- (i) For each v take the candidate q_v of 10.1 for (L, T); for ε > 0 put b_v = q_v°(L, ι_v∘T) − H°(L, T) + ε. With A = H°(L, T) − ε/2 and B = b_v, 10.1 gives, for all large n and every v ∈ s, some Z with H(L^n, Z) ≤ n·(H°(L, T) − ε/2) and ‖T^⊗n − Z‖_v ≤ e^(n·b_v/t). The height inequality of the anchor gives Σ_(v∈s) n_v·b_v ≥ 0; let ε → 0.
- (ii) Let S be the set of continuous f : 𝒦 → ℝ that dominate Σ_(v∈s) surplus_v(L, T; ·) for some L, nonzero integral T and s as above.
  - S is an additive monoid: surpluses add on products (law (2)), and enlarging s only lowers the sums (11.2, Checks).
  - S contains every f ≥ 0 (T = 1), is stable under the τ_e (H is translation invariant), and each member is ≥ 0 somewhere by (i).
  - 11.1(a) gives μ. Each sum Σ_(v∈s) surplus_v(L, T; ·) is continuous on 𝒦, the value of a nonzero tensor being real and continuous on the books that obey the rules, so it lies in S, and integrating it gives the climate's inequality.

*Needs:* §§4.1, 4.2, 9.1, 9.2, 10.1, 11.1, 11.2; ArithmeticTensorPrices §2.1.

Locators: OAI26lib HeckeWeil/T/Cloud/System.lean (good, exists_climate), HeckeWeil/T/Cloud/Mean.lean (stationary).

*Status:* (i), (ii) T1 given 10.1 and 11.1.

**Checks.**

- *One element.* For T = x ∈ 𝒪_K nonzero on a one-element layout, surplus_v = n_v·t·ln|x|_v for every q, and Σ_(v∈s) n_v·t·ln|x|_v ≥ 0 by ArithmeticTensorPrices §2.1: (i) holds for every q.
- *Products.* For f ≥ surplus sums of (L, T, s) and f′ ≥ those of (L′, T′, s′), f + f′ dominates the sum over s ∪ s′ for (L × L′, T ⊗ T′).

### Examples

One point and PSL₂(ℤ) (11.1); units and one element (11.2, 11.3).

### Dependencies

11.1 needs ArithmeticTensorPricesPartII §4.1, ClassicalErgodicTheory §0.6 and AmenableGroups §9.2. 11.2 needs 1.1, 4.2 and 9.2. 11.3 needs 4.1, 4.2, 9.1, 9.2, 10.1, 11.1, 11.2 and ArithmeticTensorPrices §2.1.

## Layer 12: from integral tensors to all tensors

### 12.1 Summability of the gains

For a climate μ (11.2), every L and every nonzero T over K, the family v ↦ n_v·gain_v(L, T) is summable over all places, with sum ≥ 0.

Route.
- For T integral, the partial sums over the infinite places together with a finite set A of finite places are ≥ 0 (the climate) and decrease as A grows (surplus ≤ 0 at finite v), so they converge to their infimum, and the family of nonpositive finite terms is summable.
- In general a·T is integral for some nonzero algebraic integer a ∈ K. Then gain_v(L, aT) = gain_v(L, T) + t·ln|a|_v, since H(aT) = H(T) at the cold tariff and q_v(L, ι(a)·ι∘T) = t·ln|a|_v + q_v(L, ι∘T) by law (3); and Σ_v n_v·ln|a|_v = 0 with finitely many nonzero terms (ArithmeticTensorPrices §2.1).

*Needs:* §§11.2, 11.3; ArithmeticTensorPrices §2.1; ArithmeticTensorProductFormula §2.3.

Locators: OAI26lib HeckeWeil/T/Cloud/Arithmetic.lean.

*Status:* T1.

**Checks.**

- *One element.* For T = x ∈ K^×, gain_v = t·ln|x|_v and the sum is t·Σ_v n_v·ln|x|_v = 0. For K = ℚ(i) and x = (1 + i)/3 the nonzero terms are t·ln(√2/3) ≈ −0.752039·t at the complex place, −t·ln √2 ≈ −0.346574·t at 1 + i, and t·ln 3 ≈ 1.098612·t at the inert prime 3 (weight 1, |x|_3 = 3), with sum 0.
- *Non-integral T.* T = (1/2) over ℚ has gain −t·ln 2 at ∞ and +t·ln 2 at 2.

### Examples

One element (12.1).

### Dependencies

12.1 needs 11.2, 11.3, ArithmeticTensorPrices §2.1 and ArithmeticTensorProductFormula §2.3.

## Layer 13: the parity probe and the exact rates

### 13.1 Grids, boards and the probe

Fix a nonempty finite set I, points x : I → E and n ≥ 0.
- *Origins* are o ∈ {0, …, n}^I, at loc(o) = Σ_i o_i·x_i.
- A *grid* g gives a bit g(o, i) ∈ 𝔽₂ for every origin o and i ∈ I, placed at x_i + loc(o). The layout raw_n has, over each origin, the layout row(x) with one binary leg at each x_i, translated by loc(o).
- For y ∈ {0, …, n − 1}^I the *check* at y is Σ_i g(touch_i(y), i), where touch_i(y) has coordinate y_i at i and y_j + 1 at j ≠ i. Its bits all lie at loc(y + 1), so the *board*, the set of grids whose checks all vanish, carries the restricted layout test_n.
- On row(x), δ is 1 where all bits agree and 0 elsewhere, the label on {x_i} with two values; sync = ⊗_o δ on raw_n; the *probe* is sync on the board.
- For a climate μ, E_v(x) = ∫ q_v°(row(x), δ) dμ.

*Needs:* §11.2; ArithmeticTensorProductFormula §§2.2 and 3.1.

Locators: OAI26lib HeckeWeil/T/Parity/Grid.lean, HeckeWeil/T/Parity/Test.lean (board, test, probe, masks).

*Status:* definitions.

**Checks.**

- *n = 0.* One origin, no checks: the board is every grid, test_0 = raw_0 = row(x) and probe = sync = δ.
- *|I| = 1, n = 1.* Bits g(0) at x₁ and g(1) at 2x₁; the one check is g(0), with its bit at loc(1) = x₁. The board fixes g(0) = 0, δ is (1, 1) on one leg, and the probe is (1, 1) on the leg at 2x₁.

### 13.2 The parity probe

Let H be an anchor on E over K, k a family of coefficient fields, t > 0, μ a climate and s = {x_i : i ∈ I}; (ii) holds for every exact price H, and density at infinity is not used. Write c_v = t/2 at infinite v and 0 at finite v.
- (i) H°(test_n, probe) ≥ (n + 1)^|I|·w(s)·ln 2.
- (ii) Every candidate q at v has q°(test_n, ι∘probe) ≤ q°(raw_n, ι∘sync) − c_v·n^|I|·ln 2.
- (iii) gain_v(test_n, probe)/(n + 1)^|I| ≤ E_v(x) − (w(s) + c_v·(n/(n + 1))^|I|)·ln 2.
- (iv) Every q in the support of μ has ρ_(q_v)(s) = w(s) + c_v at every place v and for every nonempty finite s ⊂ E.

Route.
- (i) (Outline, the library's steps.) For each i the code (the words with zero checks, repeated over i) is parametrised by the bits of the origins that touch no check in direction i. Keeping only these bits, a monotone change at the cold tariff, bounds H(test_n, probe) below by the price of the all-ones tensor read in |I| systems of independent wires, wire (i, o) at x_i + loc(o) for the free o. This price and the shared label are subadditive and homogeneous functions of the placement (the anchor), moving one system only turns the first into a product of shared labels, and the tilt lemma of ConvexAnalysisAndDuality §3.9, in its form for groups of wires, bounds it below by the shared label at the points Σ_(o free in i) (x_i + loc(o)) = (n + 1)^|I|·x_i + u, with u independent of i. That label has value (n + 1)^|I|·w(s)·ln 2 by translation invariance, homogeneity and law (5).
- (ii) For each of the 2^(n^|I|) syndromes σ fix a word b_σ, one bit per origin, whose repetition in every direction has checks σ. One exists: a word is determined by its checks and its bits at the origins that touch no check in one direction i (induction on n − o_i), and the words, 2^((n+1)^|I|) in number, are as many as the pairs of a syndrome and a choice of those bits (in direction i the n^|I| checks are touched by distinct origins), so every syndrome occurs. Adding the repeated b_σ is a sitewise injection of the board into the grids, jointly injective in σ (the sum has checks σ), and carries sync to the probe, since it changes the bits of each origin together. (burst) gives the bonus c_v·ln 2^(n^|I|).
- (iii) raw_n is the product over the origins of translates of row(x), so by stationarity ∫ q_v°(raw_n, sync) dμ = (n + 1)^|I|·E_v(x). Integrate (ii) and subtract (i).
- (iv) Take x an enumeration of s. The probe is integral and nonzero, so the climate and (iii), as n → ∞, give Σ_(v∈s′) n_v·(E_v(x) − (w(s) + c_v)·ln 2) ≥ 0 for every finite s′ containing the infinite places. Each term is ≤ 0, as q_v°(row(x), δ) = ρ_(q_v)(s)·ln 2 ≤ (w(s) + c_v)·ln 2 by 9.2(i). So E_v(x) = (w(s) + c_v)·ln 2 for every v (take s′ the infinite places and v), and the continuous function q ↦ (w(s) + c_v)·ln 2 − q_v°(row(x), δ) ≥ 0, of integral 0, vanishes on the support of μ.

*Needs:* §§3.1, 4.2, 9.1, 9.2, 11.2, 11.3, 13.1; ArithmeticTensorProductFormula §§1.3 and 2.3; ConvexAnalysisAndDuality §3.9.

Locators: OAI26lib HeckeWeil/T/Parity/Grid.lean, HeckeWeil/T/Parity/Test.lean (the lower bound), HeckeWeil/T/Parity/Upper.lean, HeckeWeil/T/Parity/Correction.lean (balance, correct), HeckeWeil/T/Parity/Sublinear.lean, HeckeWeil/T/Parity/Tilt.lean; ACT Lemma A.11 (p. 23), compared in 16.1.

Route detail: in (i), the rotation identity and the restriction to free bits are taken by statement.

*Status:* (ii)–(iv) T1 given 9.2, 11.3 and (i); (i) T2.

**Checks.**

- *n = 0.* (i) is H(row(x), δ) ≥ w(s)·ln 2, an equality by law (5); (ii) is trivial since 0^|I| = 0; (iii) is an equality.
- *|I| = 1, n = 1, infinite v.* For a candidate with the ℓ² value t·ln √2 on (1, 1) at one site, (ii) reads t·ln √2 ≤ 2·t·ln √2 − (t/2)·ln 2, an equality: (t/2)·ln 2 ≈ 0.346574·t on both sides. (i) reads 0 ≥ 2·w({x₁})·ln 2 = 0.

### Examples

n = 0 and |I| = 1 (13.1, 13.2).

### Dependencies

13.1 needs 11.2, ArithmeticTensorProductFormula §§2.2 and 3.1. 13.2 needs 3.1, 4.2, 9.1, 9.2, 11.2, 11.3, 13.1, ArithmeticTensorProductFormula §§1.3 and 2.3, and ConvexAnalysisAndDuality §3.9.

## Layer 14: thermal families from an anchor

### 14.1 Thermal families from an anchor

Let K be a number field, H an exact price on E over K that is an anchor (4.2), k a family of coefficient fields dense at infinity and t > 0. Then a thermal family for (H, k, t) exists (1.3).

Lean: `exists_isThermalFamily`.

Route. 11.3 gives a climate μ and 13.2(iv) the exact rates on its support. For q there, q_v obeys the rules and, having Fold and hence a crude bound on every s, obeys the direct-sum law at the width ρ = w(s) + c_v by 3.2(i); so it is a price at the tariff of k_v at t, and q ↦ q_v is continuous on the support. Let μ_v be the image of μ, restricted to its compact support, under this map.
1. *Probability.* A regular measure is carried by its support (Mathlib `MeasureTheory.Measure.support_mem_ae_of_regular`).
2. *Regular.* The image of a regular finite measure under a continuous map into a Hausdorff space is inner regular for compact sets of finite measure (Mathlib `MeasureTheory.Measure.InnerRegularCompactLTTop.map_of_continuous`), hence regular, being finite on a Hausdorff space.
3. *Compatible.* The image of the support is compact, hence closed and of full measure, so every price in the support of μ_v is some q_v.
   - The upper bound is that of fairness.
   - The inherited cost is the inherited bound of fairness applied to A ⊗ 1: it costs at most a for H when A does, and ι(A) ⊗ 1 has operator norm at most that of ι(A) (equal to it when Z is nonempty, and 0 when Z is empty).
   - Continuity: |e^(P(T)/w) − e^(P(T′)/w)| ≤ e^(P(T − T′)/w) by Fold at a width w > 0, and P(L, U) ≤ max_x (t·ln|U_x| + P(L, e_x)) + w·ln|X| tends to −∞ as U → 0.
4. *Stationary.* The climate and its support are invariant under the τ_e, E being a group, so μ_v is invariant under the translations of prices.
5. *Integrable.* P ↦ P°(L, T) is continuous on a compact space.
6. *Product inequality.* ∫ P° dμ_v = ∫ q_v° dμ, so 12.1 gives it.

Fullness. The route uses 3.2, 9.1, 9.2, 13.2 and the laws of ArithmeticTensorProductFormula §2.3 only, so it holds at the real places of K, where the tariff of the completion ℝ is not full.

The statement does not decide families that are not dense at infinity, such as the ℂ-family of a field with a real place: density enters through 10.1.

*Needs:* §§1.1, 1.2, 1.3, 1.4, 3.2, 4.2, 9.1, 9.2, 11.2, 11.3, 12.1, 13.2; ArithmeticTensorProductFormula §2.3; Mathlib `MeasureTheory.Measure.support`, `MeasureTheory.Measure.support_mem_ae_of_regular`, `MeasureTheory.Measure.Regular`, `MeasureTheory.Measure.InnerRegularCompactLTTop.map_of_continuous`, `MeasureTheory.Measure.map`.

Locators: OAI26lib HeckeWeil/T/Cloud/Close.lean (exact rates, prices on the support, compatibility, stationarity, thermal), HeckeWeil/T/Cloud/Support.lean, HeckeWeil/T/Parity/Correction.lean (Anchor.thermal, proved there, with no hypothesis on K beyond being a number field and none on E beyond finite dimension).

*Status:* T1 given 11.3, 12.1 and 13.2 (13.2(i) T2).

**Checks.**

- *Over ℚ.* For K = ℚ the completions are ℝ and the ℚ_p, dense at infinity, so the statement applies; the ℂ-family of ℚ is not dense there.
- *The continuity bound for the ℓ² size.* For P = t·ln‖·‖₂ at one site and w = t, e^(P(T)/w) = ‖T‖₂, and the bound is the triangle inequality |‖T‖₂ − ‖T′‖₂| ≤ ‖T − T′‖₂; for T = (3, 4) and T′ = (3, 0) it reads 2 ≤ 4.

### Examples

K = ℚ (14.1).

### Dependencies

14.1 needs 1.1, 1.2, 1.3, 1.4, 3.2, 4.2, 9.1, 9.2, 11.2, 11.3, 12.1, 13.2 and ArithmeticTensorProductFormula §2.3.

## Layer 15: the arithmetic statements given flats

### 15.1 Given a flat on E

(a) Let K be a number field and dim E ≥ 1. Given (F_E), there is an exact price H on E over K such that for every family k dense at infinity and every t > 0 a thermal family for (H, k, t) exists; in particular for the completions of K, whatever K.

Route. 7.2 gives an anchor H and 14.1 the families. The completions are dense at infinity for every K (1.1).

The version for every number field with its completions is no declaration of the library; it is written here from HeckeWeil/T/Prices.lean and the lemmas behind 7.2 and 14.1. The library also applies 7.2 and 14.1 over ℚ with the completions of ℚ, for a flat of dimension k (HeckeWeil/Flats/Barrier.lean), using clauses 1–3, 5 and 6 of 1.3(d), not 4.

*Needs:* §§1.1, 1.3, 7.2, 14.1.

Locators: OAI26lib HeckeWeil/T/Prices.lean (actual, actual_dense, anchor), HeckeWeil/Flats/Barrier.lean.

*Status:* T1 given (F_E) (with 3.2, 3.3, 5.2, 5.3, 6.1, 6.3, 9.2(iii), 10.1 and 13.2(i) T2 on the route).

**Checks.**

- *Real places.* K = ℚ(√2) has two real places; (a) gives thermal families for its completions, while the ℂ-family of ℚ(√2) is not dense at infinity and is not claimed.
- *Dimension 1.* For E = ℝ, (F_ℝ) follows from (F_2) by 2.1(i), and (a) applies.

### 15.2 The statements (AP) and (BAP)

- (b) Given (F_d) for every d ≥ 2, the statements (AP) and (BAP) of 1.3(e) hold.
- (c) Dimension by dimension: given (F_d) with d ≥ 2, (AP) holds at d, for every totally complex K; given (F_E) with dim E ≥ 2, (BAP) holds at E, for every totally complex K.

Route. (c) For totally complex K the ℂ-family and the extended family are dense at infinity (1.1), so 15.1(a) applies to E = ℝ^d and to E; dim E ≥ 2 enters only as dim E ≥ 1. (b) is (c) for every d, together with 2.1(i) for E of dimension d.

The two-line deduction is the instance of HeckeWeil/T/Prices.lean (TargetAPI), proved in the library given the class of 2.1. The library's theorems in HeckeWeil/T/Arithmetic.lean state (AP) and (BAP) without hypothesis, supplying that class by the term of HeckeWeil/Flats/Proof.lean, which this roadmap does not state: here (AP) and (BAP) are stated given flats.

*Needs:* §§1.1, 1.3, 2.1, 15.1.

Locators: OAI26lib HeckeWeil/T/Prices.lean (completion_dense, big_dense, TargetAPI), HeckeWeil/T/Arithmetic.lean, HeckeWeil/T/API.lean.

*Status:* T1 given (F_d) for d ≥ 2, respectively given (F_d) or (F_E) at the one dimension (with the T2 sections of 15.1 on the route).

**Checks.**

- *ℚ(i).* Totally complex, so (c) applies to it at every d ≥ 2 given (F_d).
- *d = 1 is not in (AP).* (AP) asks d ≥ 2; 15.1(a) covers d = 1 for the completions.

### 15.3 The plane

(d) For 1 ≤ dim E ≤ 2 and every number field K, the conclusion of 15.1(a) holds with the flat supplied by ArithmeticTensorPricesPartII §8.4(d); in particular (AP) holds at d = 2 for every totally complex K. The status is that of ArithmeticTensorPricesPartII §8.4(d), whose route rests on the inputs of its §8.1 stated there with locators only, together with the T2 sections on the route of 15.1.

Lean: `exists_isExactPrice_isThermalFamily_of_finrank_le_two`, the conclusion of 15.1(a) for 1 ≤ dim E ≤ 2 and every number field K.

Route. ArithmeticTensorPricesPartII §8.4(d) at K = ℚ is (F_2); 2.1(i) gives (F_E) for dim E ≤ 2; then 15.1(a) and 15.2(c). This is the setting of ACT Theorem A.1 (p. 6): the plane and a totally imaginary K (16.1).

*Needs:* §§2.1, 15.1, 15.2; ArithmeticTensorPricesPartII §8.4.

Locators: ACT Theorem A.1 (p. 6), compared in 16.1.

*Status:* T1 given ArithmeticTensorPricesPartII §8.4(d), with its status, and the T2 sections of 15.1.

**Checks.**

- *Where it applies.* For K = ℚ(√−3) and E = ℝ², (d) gives an exact price on the plane with thermal families for the ℂ-family at every t > 0.

### Examples

ℚ(√2), ℚ(i) and ℚ(√−3) (15.1–15.3).

### Dependencies

15.1 needs 1.1, 1.3, 7.2 and 14.1. 15.2 needs 1.1, 1.3, 2.1 and 15.1. 15.3 needs 2.1, 15.1, 15.2 and ArithmeticTensorPricesPartII §8.4.

## Layer 16: what the manuscripts state

### 16.1 Adelic comparison

(a) ACT Theorem A.1 (Adelic comparison theorem for tensors, p. 6) is stated for a totally imaginary number field K and placements in ℝ². It gives a geometric tensor functional H (clause (1): invariant under nonzero scalars, homogeneous of degree one under dilations, additive, monotone under restrictions, with direct sums by soft_(W(S))) and, for each λ > 0 and each place v, a translation-invariant Borel probability distribution on tensor functionals P_v over K_v. Clause (2) asks additivity, λ·log|c|_v on scalars, no increase under maps at one point of operator norm at most one, direct sums by soft_(W(S)+λ/2) at infinite and soft_(W(S)) at finite places, exp P_v continuous in the coefficients, P_v plurisubharmonic at infinity, and a moved leg of dimension q raising the value by at most the distance times log q. Clause (3) asks P_v(T) ≤ H(T) + λ·log F_v(T) and Σ_v n_v·(E P_v(T) − H(T)) ≥ 0 for every nonzero T over K; clause (4), that a uniform increase a under a K-linear operation L for H gives at most a + λ·log‖L‖_v for P_v; the rules hold throughout the supports.
- Clause by clause this is 1.3(d) and 15.1 with ℝ² for E, λ for t and the anchor of 7.2 for H, which is also translation invariant.
- Differences: the library has no plurisubharmonicity; it adds the integrability clause and the choice of coefficient fields; its laws are regular probabilities on the compact Hausdorff space of prices; and 15.1 is stated for every number field.
- ACT Lemma A.6 (Height estimate, p. 12) is 4.1(a) for any nonzero T₀ and a set of places containing those at infinity, those over 2 and those where T₀ is not integral; 4.1(a) asks T integral and any finite set containing the infinite places.
- ACT Section A7 (p. 20: an envelope r and p_v = lim r(T^n)/n) and Lemma A.10 (Additive local functionals for mixed products, p. 21: p_v is the maximum of admissible functionals) correspond to Layers 9–10, where the library extracts one minorant per tensor by 8.1 instead of differentiating in the multiplicities.
- ACT Lemma A.11 (Contribution of shared bits, p. 23: Σ_v n_v·(p_v(T) − H(T)) ≥ (1/2)·kλ·log 2 for k shared binary labels) corresponds to 13.2, where the library has an upper bound by (burst) and a lower bound by subadditivity and the tilt lemma, without its cut formula and random signs.
- Its paragraph "Simultaneous selection" (p. 24) and Section A9 (p. 25) correspond to 11.3: one separation, with the invariance built in.

*Needs:* §§1.3, 4.1, 7.2, 9.1, 10.1, 11.3, 13.2, 15.1.

Locators: ACT Theorem A.1 (p. 6), Lemma A.6 (p. 12), Section A7 (p. 20), Lemma A.10 (p. 21), Section A8 (p. 22), Lemma A.11 (p. 23), "Simultaneous selection" (p. 24), Section A9 (p. 25).

*Status:* the manuscripts state; the comparisons are T1.

**Checks.**

- *Scalars.* At one element, ACT's clause (2) gives P_v(c) = λ·log|c|_v, which is 1.3, Checks, with t = λ.

### 16.2 The Euclidean product formula of the manuscript on the Riemann hypothesis

(b) OAI26RHE Theorem 3.27 (Euclidean product formula, p. 125) is stated on every finite-dimensional Euclidean space, for tensor functionals over ℚ̄ (its Definition 3.25, p. 124): H for the trivial valuation, homogeneous; for each λ > 0 and each rational prime p a Radon law on local functionals, each taking λ·log|·|_v on scalars for a place v over p, the probability of v being its local degree over the global degree; Euclidean distance and Gaussian width as wire and shared-bit values; values jointly convex in the placements; P(T) ≤ H(T) and Σ_p E[H(T) − P(T)] ≤ λ·h_∞(T) for nonzero T with algebraic-integer entries. Differences from 15.1, one line each:
- one H over ℚ̄ for all number fields, against one number field at a time;
- laws per rational prime, against one law per place, archimedean places included, with a sum over all places;
- integral T, against every nonzero T;
- P ≤ H, against the upper bound with t·ln‖T‖_v;
- integral maps, against operator norms;
- widths and distances as conclusions, against the Gaussian width in the definition of a price;
- joint convexity of all values, against subadditivity of H only (4.2);
- binary against natural logarithms;
- stationarity inside its proof, against a clause here;
- its residue functionals and Gauss valuations, absent here;
- every finite-dimensional Euclidean space, against dim E ≥ 1 (and dim E ≥ 2 with K totally complex in (AP) and (BAP));
- functionals over ℚ̄ with a valuation above p, against coefficient fields containing K;
- no clause on continuity in the coefficients, inherited costs or integrability, against 1.2(c) and 1.3(d).

For tensors over K its inequality follows from the product inequality and the upper bound: the infinite terms are at most n_v·t·ln‖T‖_v and the finite ones ≤ 0, mixing the laws above p with weights n_v.

*Needs:* §§1.2, 1.3, 4.2, 15.1.

Locators: OAI26RHE Definition 3.25 (p. 124), Theorem 3.27 (p. 125).

*Status:* the manuscripts state; the comparisons are T1.

**Checks.**

- *Units.* A value λ·log₂|c| in bits is λ·ln|c|/ln 2, so the manuscript's λ in bits is the same temperature t = λ once prices are read in nats.

### Examples

Scalars and units (16.1, 16.2).

### Dependencies

16.1 needs 1.3, 4.1, 7.2, 9.1, 10.1, 11.3, 13.2 and 15.1. 16.2 needs 1.2, 1.3, 4.2 and 15.1.

## Worked examples

- *A product formula over ℚ(i).* At x = 1 + i the complex place has weight 1 and |x| = √2; the place above 2 has weight 1 and |x|_v = 2^(−1/2). A thermal family at the one-element layout gives the gains t·ln √2 and −t·ln √2, summing to 0 (1.3, 12.1).
- *The one-site ℓ² price.* At one site with the flag on, T = (3, 4) has price ln 5 ≈ 1.609438 at λ = 1, between the bounds ln 4 and ln 5 of 1.4; its rate is 1/2, and it folds at width 1 but not at 1/2 (1.4, 3.2).
- *Doubling.* p(g^n) = (2^n + 1)/2 has the dominated eigenvalue 2 (8.1).

## Downstream consumers

The later parts of the family cite this roadmap by layer and clause:
- ArithmeticTensorProductFormulaPartIV uses the flats of Layer 2.
- ArithmeticTensorProductFormulaPartV uses Layer 1 (clauses (a)–(d)), Layer 2, 3.3(ii), 7.2(b) and 14.1.
- ArithmeticTensorProductFormulaPartVIII uses the flats of Layer 2.
- ArithmeticTensorProductFormulaPartIX uses Layers 1 and 2 with 2.1(i), the adelic height inequality of 5.3, 7.2(b) at K = ℚ, 14.1, and Layers 15 and 16.
- ArithmeticTensorProductFormulaPartX uses Layer 2 with 2.1(i), the eigenvector lemma 8.1 and the extraction route of 10.1.

The end-goal roadmaps named in the Summary are context for the collection's aims; none of them cites this family.

## Scope and ownership

Owned here:
- coefficient fields, their three families, compatible prices and thermal families, and the compactness of the space of prices at any tariff (Layer 1);
- flats and their pull-backs (Layer 2);
- books, Crude, Fold, Split, the shared-bit rate and the recognition of the direct-sum law at every tariff (Layer 3);
- the adelic height inequality for functions on layouts, anchors, and stages from a flat to an anchor (Layers 4–7);
- the common eigenvector lemma (Layer 8), fair books, candidates, the extraction, climates, the parity probe and thermal families from an anchor (Layers 9–14);
- the arithmetic statements given flats and their comparison with the manuscripts (Layers 15–16).

Sections owned here that belong beside a section of another roadmap:
- 1.4 beside ArithmeticTensorProductFormula §2.3;
- 3.2 and 3.3 at every tariff; at a nonarchimedean tariff 3.2(i) is, through the dictionary of Part I, the folding and direct-sum law of the crude prices of the later part ArithmeticTensorProductFormulaPartII;
- 5.2, the composition of asymptotic spans, beside ArithmeticTensorPricesPartII §8.4;
- 6.1, the CN inequality, beside ArithmeticTensorPricesPartII §6.2;
- 11.1, the invariant probability by separation, beside ArithmeticTensorPricesPartII §4.1.

8.1 is a general statement for which no roadmap of the tree has a home; it is stated here.

Owned elsewhere and not restated:
- Part I: the Gaussian width (ArithmeticTensorProductFormula §§1.1 and 1.3), tariffs, layouts, prices, exact prices, the nonarchimedean and archimedean dictionaries (ArithmeticTensorProductFormula §§2.1–2.5), views and expansions (ArithmeticTensorProductFormula §§3.1 and 3.2);
- ArithmeticTensorPricesPartII §§1.2, 4.1, 6.1, 6.2, 8.4, 9.0; PlanarPricesInPositiveCharacteristic §§1.2, 1.4, 5.1, 5.2, 5.3; ArithmeticTensorPrices §§2.1, 8.3, 9.2, 11.1; LargeDeviations §6.1; ClassicalErgodicTheory §0.6; AmenableGroups §9.2;
- three general statements the routes here use, each in the layer of its own roadmap: the adelic height inequality for flexible prices (ArithmeticTensorPrices §11.4), the descent of max-norm distances (PadicFunctionalAnalysis §1.5) and a tilt lemma for subadditive homogeneous functions (ConvexAnalysisAndDuality §3.9).

Not here:
- the existence of flats in dimension ≥ 3, which later parts of the family state, and the library's development of them (HeckeWeil/Flats beyond Spec);
- the unconditional (AP) and (BAP), which a later part states;
- thermal families for coefficient families that are not dense at infinity, which this roadmap does not decide.

## Exact supplier contracts

### From Mathlib

- Places and completions: `NumberField.InfinitePlace.Completion`, `AbsoluteValue.Completion.denseRange_coe`, `NumberField.InfinitePlace.Completion.extensionEmbedding`, `NumberField.InfinitePlace.Completion.isometry_extensionEmbedding`, `NumberField.InfinitePlace.Completion.surjective_extensionEmbedding_of_isComplex`, `NumberField.InfinitePlace.embedding`, `NumberField.IsTotallyComplex`, `NumberField.FinitePlace.embedding`, `NumberField.FinitePlace.norm_embedding`, `AlgebraicClosure`, `spectralNorm.nontriviallyNormedField`, `isNonarchimedean_spectralNorm`, `spectralNorm_extends`, `DenseRange` (1.1).
- Topology: `isCompact_univ_pi`, `T2Space` (1.4); `Ultrafilter`, `IsCompact.elim_finite_subfamily_closed` (8.1); `stdOrthonormalBasis`, `EuclideanSpace` (2.1).
- Measures: `MeasureTheory.Measure.Regular`, `MeasureTheory.Measure.support`, `MeasureTheory.Integrable`, `HasSum` (1.3); `MeasureTheory.Measure.map` (11.1, 14.1); `MeasureTheory.Measure.support_mem_ae_of_regular`, `MeasureTheory.Measure.InnerRegularCompactLTTop.map_of_continuous`, with the instances that make a regular measure inner regular for compact sets and a finite such measure on a Hausdorff space regular (14.1).
- Compared only: `geometric_hahn_banach_point_closed`, `RealRMK.rieszMeasure` (11.1, the library's route).
- Formal statements: `AbsoluteValue`, `AbsoluteValue.trivial`, `IsNonarchimedean`, `IsAbsoluteValue.toAbsoluteValue`, `IsUltrametricDist`, `Setoid`, `Matrix.mulVec`, `Matrix.kroneckerMap`, `WithBot`, `ProbabilityTheory.stdGaussian`, `NumberField.FinitePlace.mk`, `NumberField.InfinitePlace.mult`, `MonoidHom`, `MeasureTheory.IsProbabilityMeasure`, `BorelSpace` (Conventions, "Formal statements").

### From Tau Ceti

`TauCeti.GlobalNumberFields.Place`, `TauCeti.GlobalNumberFields.normAbs`, `TauCeti.GlobalNumberFields.finprod_normAbs_eq_one` (Conventions, 1.1, 1.3, 4.1); `NumberField.FinitePlace.relativeAbsValue` and `NumberField.FinitePlace.localDegree` (|·|_v and the local degree at a finite place, Conventions, "Formal statements"); `TauCeti.softMaximum` (Conventions, 3.2), on nonempty finite real families; `TauCeti.softMaximum_eq_zero_of_isEmpty` (Conventions, compared only: its empty-family value 0).

### From TauCetiRoadmap.ArithmeticTensorProductFormula

ArithmeticTensorProductFormula §1.1 (the Gaussian width w); ArithmeticTensorProductFormula §1.3 (the laws of the Gaussian width: w = V₁, w({a, b}) = ‖a − b‖, translation invariance); ArithmeticTensorProductFormula §2.1 (tariffs, c_C, charge, ‖·‖_C, ‖·‖_op); ArithmeticTensorProductFormula §2.2 (layouts, products, atoms, dense layouts, local matrices, the dictionary with placed tensors); ArithmeticTensorProductFormula §2.3 (prices at a tariff with laws (1)–(6), Euclidean and exact prices, the topology); ArithmeticTensorProductFormula §2.4 (the nonarchimedean dictionary, law (6) from the others); ArithmeticTensorProductFormula §2.5 (archimedean local prices, in the Checks); ArithmeticTensorProductFormula §3.1 (views, copies_u); ArithmeticTensorProductFormula §3.2 (expansions and the price of a view). No clause of its Layer 4 is used (Conventions, "Full tariffs").

### From TauCetiRoadmap.ArithmeticTensorPrices

§2.1 (the product formula and the integral sign, used in 5.3, 11.3, 12.1); §8.3 (flexible prices, 4.3); §9.2 (law (6) from the other laws, 7.1); §11.1 (the height inequality and the archimedean obstruction, 4.3).

§11.4 (the adelic height inequality for flexible prices: for a flexible price H for the trivial absolute value of K and a nonzero integral tensor T, the predicate of 4.1 read in bits for H, with approximations at every place of a finite set s containing the infinite places, and its two consequences, the height inequality and the archimedean obstruction of §11.1 at T; 4.3).

### From TauCetiRoadmap.ArithmeticTensorPricesPartII

§1.2(a) (translation invariance of local prices, 7.1); §4.1 (the minimax lemma for means, 11.1); §§6.1 and 6.2 (the wire laws and the tensor-free metric theorem, 6.1, 6.3); §8.4 (dual-test prices: laws, separation, compactness, insertion, change of field and the plane; Layers 2, 5–7, 15.3); §9.0 (profiles, the height property and square devices in the plane, 5.1, 5.3, 6.3).

### From TauCetiRoadmap.PlanarPricesInPositiveCharacteristic

§1.2 (price systems of dual-test prices; pull-backs and multiples, 2.1); §1.4 (dual-test prices as local prices, 7.1); §5.1 (joint convexity, 7.1); §5.2 (the shared-bit price is V₁ on convex sets, 7.1); §5.3 (compactness, minimal elements and homogeneity of dual-test prices with Euclidean wires, 6.2).

### From TauCetiRoadmap.LargeDeviations

§6.1 (the count of types that the route of its method of types and Sanov's theorem uses: at most (n + 1)^|I| types of words of length n over I, by the injection into {0, …, n}^I; 3.2). Its stated bounds on a type class and Sanov's theorem are not used.

### From TauCetiRoadmap.ClassicalErgodicTheory

§0.6 (Radon probabilities on compact Hausdorff spaces: positive normalised functionals, compactness and convexity, 11.1).

### From TauCetiRoadmap.AmenableGroups

§9.2 (the Markov–Kakutani theorem, 11.1).

### From TauCetiRoadmap.PadicFunctionalAnalysis

§1.5 (the descent of max-norm distances: for a field F with a nonarchimedean absolute value, a ring map ι : K → F from a field K, a finite set X and T, U_1, …, U_m ∈ K^X, every a ∈ F^m has some b ∈ K^m with max_x |ι(T − Σ_i b_i·U_i)_x| ≤ max_x |(ι(T) − Σ_i a_i·ι(U_i))_x|; 10.1).

### From TauCetiRoadmap.ConvexAnalysisAndDuality

§3.1 (directional derivatives, compared in §3.9); §3.9 (a tilt lemma for subadditive homogeneous functions: for an abelian group G and f : G → ℝ with f(x + y) ≤ f(x) + f(y) and f(n·x) = n·f(x) for n ∈ ℕ, if x_1, …, x_m ∈ G and b ∈ ℝ satisfy Σ_i (f(z) − f(z − x_i)) ≤ b for every z ∈ G, then f(x_1 + ⋯ + x_m) ≤ b; 13.2).

## References

- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI/NumberTheory, commit 25d68c0. Machine-written, not refereed; cited as text.
- [OAI26RHE] OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, OpenAI Math Release preprint, December 19, 2026 edition, repository openai/math. Not peer reviewed.
- [ACT] OpenAI, *Adelic comparison for tensors and Hodge filtrations*, OpenAI Math Release preprint, December 11, 2026 edition, repository openai/math. Not peer reviewed.
- [FritzVS2] T. Fritz, *Abstract Vergleichsstellensätze for preordered semifields and semirings II*, arXiv:2112.05949v5.
