# Roadmap: resolution in positive characteristic, part II: the graded affine theorem from simultaneous refinement and resolving centres

**Summary.** This roadmap serves two end goals that the roadmap DivisorClassesOnSurfacesOverFiniteFields states given named inputs: for smooth projective schemes of dimension at most two over a finite field, line-bundle classes span the Frobenius-fixed part of ℓ-adic H²(1); for abelian varieties over a global function field, Ш is finite and the rank and leading-coefficient formula holds. It reaches them through ResolutionInPositiveCharacteristic, which reduces log resolution by one blow-up over a perfect field k of positive characteristic, the input that DivisorClassesOnSurfacesOverFiniteFields names for the second goal, to one graded affine statement GAR_k about finitely generated algebras inside a field. This roadmap derives GAR_k, for every perfect field k of prime characteristic p, from two named statements: simultaneous refinement SR_k and resolving centres RC_k. It never asserts either of them, and no statement bounds the dimension or uses schemes.

The objects live inside one field K over k. Those this roadmap shares with ResolutionInPositiveCharacteristicPartV are stated there, and the formal motions, orbit valuations and extension data it shares with ResolutionInPositiveCharacteristicPartIII are stated in that roadmap. A *weight* of a k-subalgebra A ⊆ K is a log valuation of K with real values together with a leading-part map and homogeneous components, the real shadow of a multigrading. A *marked algebra* is a finitely generated A with fraction field K, a weight, finitely many homogeneous generators and a nonempty set of marks, smooth off the ideal the marks generate. Its *centred valuations* are log valuations x of K with values in the infinitesimals of the hyperreal field 𝕍 and x ≤ 0 on A; the weight *tilted* by x is f ↦ W(f) + x(lead f). A *valuation family* assigns to every centred x a log valuation between the tilt and the weight, equal to the weight at depth zero.

The headline theorems:

- *The graded affine theorem* (9.2). For every perfect field k of prime characteristic, SR_k and RC_k together imply GAR_k: if A ⊆ K is a finitely generated k-algebra with fraction field K, (P_d) an ℕ^J-grading of A with J finite, and a a nonzero finite homogeneous span such that A is smooth off a, then some nonzero finite homogeneous span resolves a over A.
- *The finite frame cover* (8.3). Given SR_k, every marked algebra over a perfect field k of prime characteristic has a valuation family whose values are common maxima of finitely many tilted and refined values and which finitely many Cartier frames cover.
- *Weights of multigradings* (2.2). For J finite and A ⊆ K with fraction field K, every ℕ^J-grading (P_d) of A has a weight W of A such that the elements of the P_d are exactly the elements of A homogeneous for W.

Neighbours. ResolutionInPositiveCharacteristic supplies GAR_k, smoothness off a subspace and resolving. LocalFieldsRamificationPartII, DerivedDeRhamCohomology, DefectOfValuedFields and SaturationAndQuantifierElimination receive general sections this roadmap uses: the independence of symbols and Gauss valuations on monoid algebras for graded rings of valuations, p-bases of rings, valuation-independent p-monomials, and embeddings of countable ordered groups into saturated divisible ones. They go on from the graded ring of a valuation, the p-bases of fields and the valuation p-bases that ResolutionInPositiveCharacteristicPartIII adds to the first three. ResolutionInPositiveCharacteristicPartV supplies weights, tropical bound pairs, Cartier frames, marked algebras, centred valuations, tilts, valuation families, finite covers and ideal values, and proves RC_k. ResolutionInPositiveCharacteristicPartIII supplies log valuations, orthogonal p-monomials, log volume, formal motions with their shifts, contraction and cutoffs, words, orbit valuations, frames carried back along orbits and extension data, and proves SR_k given its own named statement.

Layer guide. Layer 1 fixes log valuations, the value field 𝕍 with its countable cuts, and the tropical bound pairs used below. Layer 2 builds weights from gradings. Layer 3 treats Cartier frames, orthogonality, principal symbols and homogeneous denominators. Layer 4 makes shifts of frame coordinates algebraic, grades shifts by a weight and bounds words of graded motions, and Layer 5 recalls the orbit valuations of ResolutionInPositiveCharacteristicPartIII in the form the cover uses. Layer 6 states SR_k. Layer 7 adds to the marked algebras, centred valuations and tilts of ResolutionInPositiveCharacteristicPartV what the cover needs, Layer 8 proves the finite cover of a valuation family given SR_k, and Layer 9 states RC_k and proves the graded affine theorem.

## Conventions

- **Fields and universes.** k is a field and K a field over k. Algebras are k-subalgebras of K (Mathlib `Subalgebra k K`) and subspaces are k-subspaces (Mathlib `Submodule k K`). k, K, the algebras and every index set of a statement lie in one universe. n = trdeg(K/k) (Mathlib `Algebra.trdeg`). p is the characteristic of k, assumed prime where a statement says so.
- **Log valuations.** For a commutative ring R and a linearly ordered abelian group Γ written additively, a *log valuation* of R with values in Γ is a map v : R → Γ ∪ {⊥} with v(0) = ⊥, v(1) = 0, v(xy) = v(x) + v(y) and v(x + y) ≤ max(v(x), v(y)). It is the negative of an additive valuation, and it is exactly a Mathlib `Valuation R (WithZero (Multiplicative Γ))`; no new carrier is introduced. These are the log valuations of ResolutionInPositiveCharacteristicPartIII §1.1, which writes ⊥ as −∞. Larger values mean larger absolute values. Witness: on ℚ with Γ = ℤ the p-adic log valuation is v(x) = −ord_p(x), so v(p) = −1 < 0 = v(1) and v(1 + p) = 0 = max(v(1), v(p)), while the additive valuation has ord_p(p) = 1. On a field v(x) = ⊥ only for x = 0.
- **Comparisons.** v is *trivial on k* when v(c) = 0 for every nonzero c ∈ k. For a subset S, v ≤ w *on S* means v(f) ≤ w(f) for every f ∈ S, and v = w on S likewise.
- **The value field.** 𝕍 is Mathlib's `Hyperreal`: the germs of real sequences along the ultrafilter `hyperfilter ℕ`, an ordered field containing ℝ. An element a ∈ 𝕍 is *infinitesimal* when |a| < r for every real r > 0, equivalently when its archimedean class `ArchimedeanClass.mk a` is positive. A log valuation has infinitesimal values when its values at nonzero elements are infinitesimal.
- **Monomials.** 1_i is the i-th unit vector. For a finite tuple x = (x_1, …, x_r) of K the *p-monomials* are x^e = ∏ x_i^(e_i) with 0 ≤ e_i < p.
- **Characteristic.** Where p enters, it enters through p-bases. Statements of Layers 1, 2 and 7 and of 4.1, 4.6, 4.7, 5.1, 5.2, 6.1 and 8.4 assume nothing on the characteristic; 3.1, 3.2, 3.4–3.6, the first clause of 3.3, 4.3–4.5 and 5.3, and the Cartier frames of the finite covers of 8.1, assume only p prime and char K = p; perfectness of k enters in the second clause of 3.3 and in 4.2, 6.2, 8.2, 8.3 and 9. The generators of a marked algebra p-span it because k = k^p, a p-basis chosen among them at a smooth point has n entries, being a separating transcendence basis over the perfect k (8.2), shifts lift through a p-basis and P-th powers have no Taylor coefficients below order P (4.2, 4.5). The inductions behind these statements, here or in the sections of ResolutionInPositiveCharacteristicPartIII they recall, are on formulas (1.5), on words and on the Taylor order (4.3, 4.6, 5.1); none is on the dimension or on an order of vanishing.
- **Vocabulary from ResolutionInPositiveCharacteristicPartV.** Weights and homogeneous elements, tropical bound pairs and common-maximum formulas, Cartier coefficients, Cartier frames with their orthogonality and adapted pairs, marked algebras, centred valuations with their depth and parameters, tilts, valuation families with residual values and finite covers, and lists with shared maxima and ideal values are those of ResolutionInPositiveCharacteristicPartV §§1.1–1.4 and 2.1–2.4. The sections below that use them cite them and add what this roadmap proves beyond them.
- **Vocabulary from ResolutionInPositiveCharacteristicPartIII.** Log valuations, the substitution rule for tropical bound pairs, orthogonal p-monomials of finite families, denominators of finite p-bases, log volume, formal motions with shifts, contraction, cutoffs and algebraicity, words with their weighted values, orbit valuations and uniform orbits, agreement on independent symbols, frames carried back along orbits, and extension data with their refinements are those of ResolutionInPositiveCharacteristicPartIII §§1.1, 1.5, 2.1, 2.2, 2.4, 3.1–3.4, 3.6, 5.2 and 5.3. Sections 1.4, 1.5, 3.4, 4.3, 4.4, 5.1–5.3 and 6.1 recall in the form used here the statements of that roadmap that the finite cover (8.3) applies; the other sections that use them cite them and add what this roadmap proves beyond them.
- **Checks in characteristic p.** In the Checks and the worked example, a p-basis of k(t) or of k(s, t) with one or two entries, and a Cartier frame built on one, are taken over a perfect field k of characteristic p: over an imperfect k, such as k = 𝔽₂(u), the field k(t) has degree 4 over its squares, so neither t nor 1 + t is a p-basis of it.
- **Named statements and routes.** SR_k (6.2) and RC_k (9.1) are named statements, defined here and never asserted; a statement made "given SR_k" is an implication. A route is complete from what is stated unless it is marked *outline*: an outline names its steps and their inputs, and the formal library OAI26lib carries the remaining detail.
- **Reading the library.** OAI26lib is the formal library of the repository openai/math at commit 25d68c0, read as text; nothing in it was built. Module paths are under lean/OAI, with these short names: G = AlgebraicGeometry/Resolution/Graded; S = AlgebraicGeometry/Resolution/Simultaneous; LV = RingTheory/LogValuation; FR = RingTheory/Frobenius; VF = RingTheory/ValueField. Its value field is an opaque copy of the germ ring of real sequences along `hyperfilter ℕ` with the same order, which is Mathlib's `Hyperreal`.
- **Sections added to suppliers.** Five general sections used here are sections at the ends of layers of this roadmap's suppliers, listed under Exact supplier contracts (below):
  - LocalFieldsRamificationPartII §5.7, *graded rings of valuations*: initial forms and the independence of symbols, Gauss valuations on monoid algebras, and transcendence degrees of graded rings under ring maps, under coarsenings and in the equality case, clauses (a)–(c). It goes on from the section *The graded ring of a valuation and Gauss valuations* that ResolutionInPositiveCharacteristicPartIII adds to the same layer, which owns the graded ring of a valuation, its principal symbols, the transfer of algebraic independence from symbols to elements and the graded inequality;
  - SaturationAndQuantifierElimination §3.5, *countable ordered groups in saturated divisible groups*, clauses (i)–(iii);
  - DerivedDeRhamCohomology §0.28, *p-bases of rings*, clauses (a)–(g). They go on from the p-bases of rings, their Cartier coefficients and the regularity statements of the section *p-bases of local rings and regularity over a perfect field* of the same layer. For fields, the Jacobian criterion, lifts along complete ideals and the identification of p-bases with separating transcendence bases over a perfect field are the section *p-bases of fields: Jacobians, Hasse–Schmidt lifts and transcendence bases* that ResolutionInPositiveCharacteristicPartIII adds to that layer;
  - DefectOfValuedFields §2.7, *valuation p-bases*, clauses (a)–(d). Valuation p-bases themselves, and the criterion for their existence, are the section *Valuation p-bases of function fields over a perfect field* that ResolutionInPositiveCharacteristicPartIII adds to DefectOfValuedFields Layer 8;
  - DefectOfValuedFields §8.5, *transcendence defect and the graded ring*.

  The three sections of ResolutionInPositiveCharacteristicPartIII named here are cited by their titles.
- **Formal statements.** The companion Lean file states, in the namespace `TauCetiRoadmap.ResolutionInPositiveCharacteristicPartII`, the headline theorems 2.2(b) (`Weight.exists_of_grading`), 8.3 (`exists_valuationFamily_hasFiniteCover`) and 9.2 (`gar_of_simultaneousRefinement_of_resolvingCentres`), with the definitions they need. Log valuations are read multiplicatively there, as Mathlib valuations with values in `WithZero (Multiplicative Γ)`, so that x(f) ≤ 0 reads "the valuation of f is at most 1". Because a roadmap file cannot import another, the supplier notions the statements use are restated there under their names in this roadmap:
  - from ResolutionInPositiveCharacteristic §§3.1–3.3, `IsUnitFor`, `IsPrincipalOver`, `cutIdeal`, `IsLocalizationOf`, `IsDominatedBy`, `IsSmoothOff`, `IsBlowupPoint`, `IsMonomialIdeal` and `Resolves`, where the blow-up points and the monomial ideals its §3.3 uses are those of LocalUniformization §2.6 and SchemeAndStackFoundations §4.26; from its §§4.1 and 4.2, `IsGrading`, `IsFiniteHomogeneousSpan` and `GAR`;
  - from ResolutionInPositiveCharacteristicPartV §§1.1–1.4 and 2.1–2.3, `Weight`, `Weight.IsHomogeneous`, `MarkedAlgebra`, `MarkedAlgebra.HasResolvingCenter`, `MarkedAlgebra.IsCentred`, `MarkedAlgebra.Centred`, `MarkedAlgebra.depth`, `MarkedAlgebra.parameters`, `MarkedAlgebra.tilt`, `pSum`, `cartierCoeff`, `CartierFrame`, `CartierFrame.IsOrthogonal`, `TropicalBound`, `ValuationFamily`, `ValuationFamily.entries`, `ValuationFamily.HasCommonMaxFormulas` and `ValuationFamily.HasFiniteCover`;
  - from ResolutionInPositiveCharacteristicPartIII §§3.1 and 5.3, `FormalMotion`, `FormalMotion.Contracts`, `FormalMotion.IsAlgebraic`, `FormalMotion.HasCutoff`, `ExtensionData` and `ExtensionData.Refines`.

  The file declares this roadmap's own notions that the statements need: `CartierFrame.IsAdapted` (3.2), and the named statements `SimultaneousRefinement` (6.2) and `ResolvingCentres` (9.1).

## Layer 1: Log valuations with hyperreal values

Log valuations, the hyperreal value field and its countable cuts, the realisation of valuation rings with countable value group by infinitesimal log valuations, and the agreement on independent symbols and the substitution rule for tropical bound pairs that the finite cover applies.

### 1.1 Log valuations

Log valuations, triviality on k and comparison on a subset are those of ResolutionInPositiveCharacteristicPartIII §1.1, recalled in the Conventions. For a k-subalgebra A ⊆ K and log valuations v, w of K with values in Γ, that section proves (OAI26lib, LV/Basic.lean: LogValuation; LV/Subalgebra.lean: LeOn):

- (a) if A has fraction field K and v = w on A, then v = w on K (its (d)).

Prove:

- (b) if v ≤ 0 on A, then v is trivial on k;
- (c) if v ≤ w on A and w is trivial on k, then v is trivial on k.

*Needs:* ResolutionInPositiveCharacteristicPartIII §1.1; Mathlib `Valuation`.

Route: (b) For nonzero c ∈ k both c and c⁻¹ lie in A, so v(c) ≤ 0 and −v(c) = v(c⁻¹) ≤ 0. (c) v(c) ≤ w(c) = 0 and v(c⁻¹) ≤ w(c⁻¹) = 0, so v(c) = 0. ResolutionInPositiveCharacteristicPartIII §1.1(c) is the opposite transfer, from v trivial on k to w.

**Checks.**

- *Sign.* The log valuation −ε·ord_t on k(t), for a positive infinitesimal ε ∈ 𝕍, takes the value −ε at t and ε at 1/t, and it is ≤ 0 on k[t]; the additive t-adic valuation ord_t is ≥ 0 there instead.
- *(b) needs k ⊆ A.* On K = ℚ(t) with k = ℚ, the p-adic log valuation is ≤ 0 on ℤ[t], which does not contain 1/p, and it is not trivial on ℚ: v(p) = −1.

### 1.2 The value field 𝕍 and countable cuts

Prove (OAI26lib, VF/Ultrapower.lean: UltrapowerSpec, ValueField; VF/Embedding.lean: realizes_countable_cut, exists_embedding, exists_infinitesimal_embedding):

- (a) The ordered additive group of 𝕍, as a structure in the language of ordered groups (SaturationAndQuantifierElimination §3.1), is the ultrapower of the ordered group ℝ along `hyperfilter ℕ`, and it is ℵ₁-saturated.
- (b) For countable subsets L and U of 𝕍 with every element of L below every element of U, some a ∈ 𝕍 satisfies L < a < U.
- (c) Every countable linearly ordered abelian group has an injective order-preserving homomorphism into 𝕍 all of whose values are infinitesimal.

*Needs:* SaturationAndQuantifierElimination §§0.4, 3.1 and 3.5; Mathlib `Hyperreal`, `Filter.Germ`, `hyperfilter`.

Route: (a) Mathlib defines `Hyperreal` as the germ ring of real sequences along `hyperfilter ℕ`, with the order of germs; as an ordered group this is the ultraproduct structure of SaturationAndQuantifierElimination §0.4 for the constant family ℝ, after identifying the operations and the order germ by germ. The language of ordered groups is countable and `hyperfilter ℕ` is nonprincipal, so SaturationAndQuantifierElimination §0.4 gives ℵ₁-saturation. (b) and (c) are clauses (i) and (iii) of SaturationAndQuantifierElimination §3.5 for the nontrivial divisible ordered abelian group 𝕍, which is the additive group of an ordered field.

**Checks.**

- *A countable cut.* For L = {0} and U = {1/m : m ≥ 1}, the germ ε of the sequence (1/m) is a positive infinitesimal and satisfies L < ε < U. No real number does, so (b) fails for ℝ.
- *A non-archimedean group.* ℤ² ordered lexicographically embeds by (a, b) ↦ a·ε + b·ε², with values infinitesimal: a·ε + b·ε² > 0 exactly when a > 0, or a = 0 and b > 0, because |b·ε²| < ε. It has no order-preserving embedding into ℝ, whose subgroups are archimedean.

### 1.3 Valuation rings as infinitesimal log valuations

Prove (OAI26lib, LV/Center.lean: LogValuation.exists_dominating, exists_infinitesimal_of_subring): let O be a valuation ring of K whose value group is countable. Then there is a log valuation x of K with values in 𝕍, infinitesimal values and O = {f ∈ K : x(f) ≤ 0}: x is minus the composite of the valuation of O with an embedding of its value group as in 1.2(c). If O contains k, x is trivial on k.

*Needs:* 1.1, 1.2; LocalFieldsRamificationPartII §5.3; Mathlib `ValuationSubring`, `ValuationSubring.valuation`.

Route: The value group Γ_O, written additively, embeds into the infinitesimals of 𝕍 by an injective order-preserving ι (1.2(c)); put x(f) = −ι(ν(f)) for the additive valuation ν of O and x(0) = ⊥. Then x(f) ≤ 0 exactly when ν(f) ≥ 0, that is f ∈ O. If k ⊆ O, then x ≤ 0 on k, so x is trivial on k by 1.1(b).

When trdeg(K/k) is finite, the value group of a valuation ring O ⊇ k of K has rational rank at most trdeg(K/k), by the Abhyankar inequality of LocalFieldsRamificationPartII §5.3, so it embeds into ℚ^r and is countable, and the statement applies to every such O. That case is ResolutionInPositiveCharacteristicPartIII §1.3, which obtains it from the domination statement of ResolutionInPositiveCharacteristicPartV §1.3; the statement here asks only for a countable value group, with no bound on the transcendence degree.

**Checks.**

- *The t-adic ring.* For K = k(t) and O = k[t] localised at (t), x(f) = −ε·ord_t(f) works: x(t) = −ε ≤ 0 and x(1/t) = ε > 0. The real-valued −ord_t has the same valuation ring but is not infinitesimal: its value at t is −1.
- *Rank two.* On k(s, t) the composite valuation with values (1, 0) at s and (0, 1) at t in ℤ² lexicographic becomes x(s) = −ε and x(t) = −ε², by the embedding of 1.2's Checks; a real-valued x cannot have this valuation ring.

### 1.4 Agreement on independent symbols

For a log valuation v of a commutative ring with values in Γ, gr_v and the principal symbols are those of the section *The graded ring of a valuation and Gauss valuations* of LocalFieldsRamificationPartII Layer 5 (its clause (a)), in the log convention: the degree-γ piece is {v ≤ γ}/{v < γ}. Agreement on independent symbols is ResolutionInPositiveCharacteristicPartIII §3.6(ii) (OAI26lib, LV/AbhyankarExtension.lean: eq_of_independent_symbols_on): let B be a commutative k-algebra that is the total ring of fractions of a k-subalgebra S, and v, u log valuations of B trivial on k with v ≤ u on S. If x_1, …, x_r ∈ S have v(x_i) = u(x_i), their v-symbols are algebraically independent over k, and trdeg_k gr_u B ≤ r, then v = u on B.

For B = K and S = A this is the case used in 8.3: if m ≤ u on A, u is trivial on k, and m = u at y_1, …, y_r ∈ A whose principal symbols in gr_m K are algebraically independent over k, with r ≥ trdeg_k gr_u K, then m = u (m is trivial on k by 1.1(c)).

*Needs:* 1.1; ResolutionInPositiveCharacteristicPartIII §3.6; LocalFieldsRamificationPartII Layer 5 (its section *The graded ring of a valuation and Gauss valuations*).

**Checks.**

- *The bound r ≥ trdeg is needed.* On A = k[s, t] let u be the degree log valuation, u(s) = u(t) = 1, and v the monomial log valuation with v(s) = 1 and v(t) = 1/2, v(Σ a_ij s^i t^j) = max{i + j/2 : a_ij ≠ 0}. Then v ≤ u on A and v(s) = u(s) with v-symbol of s transcendental, so r = 1, but trdeg_k gr_u k(s, t) = 2 and indeed v(t) = 1/2 ≠ 1 = u(t).
- *Independent symbols are needed.* On A = k[s, t] with the same u, let τ = t − s and v the monomial log valuation in the coordinates (s, τ) with v(s) = 1 and v(τ) = 0, v(Σ b_ij s^i τ^j) = max{i : b_ij ≠ 0}. The linear change of coordinates keeps the total degree, so v ≤ u on A; v(s) = 1 = u(s), v(t) = max(1, 0) = 1 = u(t), and r = 2 = trdeg_k gr_u k(s, t). But v(t − s) = 0 < 1, so the v-symbols of s and t coincide and are not independent, and indeed v(t − s) = 0 ≠ 1 = u(t − s).

### 1.5 Tropical bound pairs and common-maximum formulas

Let E be a linearly ordered ℚ-vector space (for instance 𝕍), X a set, Y ⊆ X, P a set of functions X → E (the *parameters*) and (m_i, g_i)_(i ∈ I) pairs of functions X → E (the *entries*). The *tropical bound pairs* on Y for P and the entries, and *common-maximum formulas*, are those of ResolutionInPositiveCharacteristicPartV §2.2 (OAI26lib, S/CommonMax.lean: TropicalBounds, CommonMax): the least relation on pairs of functions X → E that contains (0, 0), (q, q) for q ∈ P and every entry and is closed under sums and maxima of pairs, nonnegative rational multiples, negation of coincident pairs and weakening on Y ((f, f′) gives (h, h′) whenever h ≤ f and f′ ≤ h′ on Y); f has a common-maximum formula when (f, f) is a tropical bound pair; in the Lean file the relation is `TropicalBound`. That section gives the induction principle of the relation, the inequality f ≤ f′ on Y for every pair when every entry has m_i ≤ g_i on Y, and the closure of common-maximum formulas under sums, maxima, negation and rational linear combinations. Every use below has E = 𝕍, and for E = 𝕍 ResolutionInPositiveCharacteristicPartIII §1.5 gives (OAI26lib, S/CommonMax.lean: TropicalBounds.rebase):

- (a) *Substitution* (its (d)). Let P′ and (m′_j, g′_j) be other parameters and entries. If every q ∈ P has a common-maximum formula and every (m_i, g_i) is a tropical bound pair for P′ and the (m′_j, g′_j), then every tropical bound pair for P and the (m_i, g_i) is one for P′ and the (m′_j, g′_j).
- (b) *Closure* (its (c) and its API). Common-maximum formulas are closed under minima, and tropical bound pairs pass to subsets of Y and to pullbacks along maps into X.

*Needs:* ResolutionInPositiveCharacteristicPartV §2.2; ResolutionInPositiveCharacteristicPartIII §1.5.

**Checks.**

- *Absolute values.* With X = E = 𝕍 and P = {identity}, |x| = max(x, −x) and max(x, 0) have common-maximum formulas.
- *Products are not formulas.* With the same data and no entries, x ↦ x² has none. By induction on the rules, every derived pair (f, f′) has between it on Y a function φ, f ≤ φ ≤ f′, built from 0 and x by sums, maxima, rational multiples and negation; such a φ is positively homogeneous, φ(2x) = 2·φ(x). A formula for x² on Y = 𝕍 would give 4 = φ(2) = 2·φ(1) = 2.
- *Negation is only for coincident pairs.* For Y nonempty, with no parameters and the single entry (0, 1) of constant functions, every derived pair (f, f′) has f ≤ f′ on Y, so (0, −1), the negation of the entry, is never derived; (−1, 0) is, by weakening (0, 0).

### Examples

The t-adic log valuation with infinitesimal values and its real-valued counterpart; ℤ² lexicographic inside the infinitesimals of 𝕍; the monomial valuations with weights (1, 1/2), and in the coordinates (s, t − s), below the degree valuation; |x| as a common maximum.

### Dependencies

1.1 uses ResolutionInPositiveCharacteristicPartIII §1.1 and Mathlib valuations. 1.2 uses SaturationAndQuantifierElimination §§0.4, 3.1 and 3.5. 1.3 uses 1.1, 1.2 and LocalFieldsRamificationPartII §5.3. 1.4 uses 1.1, ResolutionInPositiveCharacteristicPartIII §3.6 and the section *The graded ring of a valuation and Gauss valuations* of LocalFieldsRamificationPartII Layer 5. 1.5 uses ResolutionInPositiveCharacteristicPartV §2.2 and ResolutionInPositiveCharacteristicPartIII §1.5.

## Layer 2: Weights of multigradings

A weight replaces a multigrading by one real degree, with leading parts and homogeneous components extended to the whole fraction field.

### 2.1 Weights

Weights and homogeneous elements are those of ResolutionInPositiveCharacteristicPartV §1.1 (OAI26lib, G/Weight/Basic.lean: Weight, Weight.Homogeneous), restated in the Lean file as `Weight` and `Weight.IsHomogeneous`. A weight of a k-subalgebra A ⊆ K is a log valuation W of K with values in 𝕍, trivial on k, whose values at nonzero elements are real, together with a multiplicative map lead : K → K fixing k and k-linear components f ↦ f_d of K (d ∈ 𝕍), subject to the conditions there: for f ≠ 0, f_(W(f)) = lead f, f_d = 0 when W(f) < d, (lead f)_d is lead f if d = W(f) and 0 otherwise, and (lead f · g)_d = lead f · g_(d − W(f)); and for f ∈ A, every f_d lies in A, (f_e)_d is f_e if e = d and 0 otherwise, and f is the sum of finitely many of its components. An element f is homogeneous when lead f = f. That section proves that for f ≠ 0, lead f ≠ 0, W(lead f) = W(f), W(f) is the largest d with f_d ≠ 0 and W(f − lead f) < W(f) unless f = lead f; that lead is idempotent; and that 1, the elements of k, products and powers of homogeneous elements, and the nonzero components f_d of elements f ∈ A, which have W(f_d) = d, are homogeneous.

API:

- 0 and the inverses of nonzero homogeneous elements are homogeneous; a nonzero homogeneous f ∈ A is its own component of degree W(f).
- Homogeneous elements of one degree d, with 0, form a k-subspace of K.
- *Leading part of a sum.* If W(y_l) ≤ W(Σ y_l) for every l, then lead(Σ y_l) is the sum of the lead y_l over the l with W(y_l) = W(Σ y_l).
- *Uniqueness above negatively infinite degrees.* Let A have fraction field K. Two weights of A with the same components on A have the same W and the same lead, and the same component g_d for every g ∈ K and every d ∈ 𝕍 that is not negatively infinite (d ≥ r for some real r). On A, W and lead are read off the components; on K = Frac A they follow by multiplicativity. For g ∈ K take b ∈ A nonzero with a = b·g ∈ A and E = W(b). The rule for (lead f · g)_d, applied to the homogeneous components b_e of b, gives a_d = Σ_e b_e·g_(d − e), so b_E·g_(d − E) is fixed by components of a and by components of g in degrees larger by the finitely many positive reals E − e. From a degree that is not negatively infinite, finitely many such steps pass W(g), above which every component vanishes. At negatively infinite degrees the components on K are not determined (Checks).

*Needs:* 1.1; ResolutionInPositiveCharacteristicPartV §1.1; Mathlib `Hyperreal`, `Subalgebra`, `MonoidWithZeroHom`.

**Checks.**

- *Largest degree leads.* For A = k[t] and its degree weight (ResolutionInPositiveCharacteristicPartV §1.1, Checks: W(f) = deg f, components from the expansion in powers of t⁻¹), W(t + t²) = 2 and lead(t + t²) = t². The reading by the lowest degree would give 1 and t, and would contradict f_d = 0 for W(f) < d at d = 2.
- *Components on K are infinite.* In the same weight, 1/(1 + t) has W = −1, lead = 1/t and components (−1)^(m−1)·t^(−m) in every degree −m, m ≥ 1: finiteness of the components holds on A only.
- *The trivial weight.* W = 0 on K^×, lead the identity, f_0 = f and f_d = 0 for d ≠ 0 satisfy every axiom, for every A; every element is homogeneous.
- *Uniqueness stops at negatively infinite degrees.* In the degree weight of k[t], fix a positive infinite ω ∈ 𝕍 and a k-linear map λ : k(t) → k(t) that vanishes on k[t, t⁻¹] and sends 1/(1 + t) to 1. Replacing each component f_(−ω+r), r ∈ ℤ, by f_(−ω+r) + t^r·λ(t^(−r)·f), and keeping the others, gives a second weight of k[t]: the new terms vanish on k[t] and on the leading parts c·tⁿ, never occur at the real degree W(f), and satisfy the product rule, as tⁿ·t^(r−n)·λ(t^(n−r)·g) = t^r·λ(t^(n−r)·g). It has the same W, the same lead and the same components on k[t], but 1/(1 + t) has the component 1 in degree −ω instead of 0. A uniqueness statement that ignored the degrees would identify the two.

### 2.2 Weights from gradings

For a commutative monoid M, an *M-grading* of A is a family (P_m)_(m ∈ M) of k-subspaces of K with 1 ∈ P_0, P_m·P_n ⊆ P_(m+n) and A the direct sum of the P_m; for M = ℕ^J this is ResolutionInPositiveCharacteristic §4.1. Prove (OAI26lib, G/Weight/HahnEmbedding.lean: Weight.exists_of_multigrading):

- (a) Let M have an injective additive map χ : M → ℝ, and A ⊆ K have fraction field K and an M-grading (P_m). There is a weight W of A with W(f) = χ(m) for nonzero f ∈ P_m, whose homogeneous elements of A are exactly the elements of the P_m: f lies in some P_m if and only if f ∈ A and f is homogeneous.
- (b) For J finite, A ⊆ K with fraction field K and an ℕ^J-grading (P_d) of A, there is a weight W of A such that f lies in some P_d exactly when f ∈ A and f is homogeneous (`Weight.exists_of_grading`). This is (a) for M = ℕ^J and χ(d) = Σ d_j·r_j, with reals r_j linearly independent over ℚ.
- (c) A commutative monoid M has an injective additive map to ℝ if and only if it is cancellative, n·a = n·b implies a = b for n ≥ 1, and M has at most the cardinality of ℝ. So (a) covers ℤ^J for J finite and the finitely supported functions J → ℕ or J → ℤ for |J| ≤ |ℝ|.

*Needs:* 2.1; ResolutionInPositiveCharacteristic §4.1; LocalFieldsRamificationPartII §5.7; Mathlib `HahnSeries`, `HahnSeries.orderTop`, `HahnSeries.leadingCoeff`, `OrderDual`, `Module.Free.exists_linearMap_injective_of_lift_rank_lt`, `Module.Free.exists_linearMap_injective_of_linearIndependent_of_lift_rank_le`, `Real.rank_rat_real`.

Route (outline): (a) Let H be the field of Hahn series with coefficients in K and exponents in the order dual of 𝕍, so that the largest exponent leads. Send f ∈ P_m to f·t^(χ(m)) and extend additively. This is k-linear on A, the P_m being independent; multiplicative, as P_m·P_n ⊆ P_(m+n) and χ is additive; and injective, as χ is. It extends to a k-algebra map φ : K → H. Put W(f) = the leading exponent of φ(f), lead f = its leading coefficient and f_d = the coefficient of φ(f) at d. On A, φ(f) = Σ_m f_m·t^(χ(m)) with f_m the pieces, so the elements of the P_m are homogeneous, and an f ∈ A with lead f = f is its own leading piece. This is the graded-domain clause of LocalFieldsRamificationPartII §5.7(b), in the log convention (W is minus the valuation there), extended to K by φ. (b) ℝ has dimension the continuum over ℚ (`Real.rank_rat_real`), so ℚ^J, of finite dimension, embeds ℚ-linearly into ℝ (`Module.Free.exists_linearMap_injective_of_lift_rank_lt`): finitely many ℚ-independent reals exist and χ is injective. (c) If χ is injective and additive, M is cancellative, torsion-free and of cardinality at most |ℝ|. Conversely, its group of differences is torsion-free, its divisible hull is a ℚ-vector space of dimension at most |ℝ| = dim_ℚ ℝ, and it embeds ℚ-linearly into ℝ by `Module.Free.exists_linearMap_injective_of_linearIndependent_of_lift_rank_le` applied to a ℚ-basis of ℝ. The strict inequality of ranks that the lemma of (b) asks fails here when the dimension is the continuum, as for the finitely supported functions ℝ → ℕ.

**Checks.**

- *Two variables.* For A = k[s, t] graded by bidegree and χ(a, b) = a + b·√2, W(s + t) = √2 and lead(s + t) = t, so s + t is not homogeneous, as it lies in no P_d.
- *Injectivity is needed.* With χ(a, b) = a + b, the same recipe gives W(s) = W(t) = 1 and lead(s + t) = s + t: s + t is homogeneous for that weight but lies in no P_d, so the equivalence of (b) fails.
- *J empty.* ℕ^∅ = {0}, the grading is P_0 = A, and the weight is the trivial weight of 2.1.

### 2.3 Homogeneous generators

Prove: if A is finitely generated over k, W is a weight of A and m is a finite set of nonzero homogeneous elements of A, then some finite set G ⊇ m ∪ {1} of nonzero homogeneous elements of A generates A as a k-algebra (OAI26lib, G/Weight/HahnEmbedding.lean: Weight.exists_homogeneous_generators).

*Needs:* 2.1; Mathlib `Algebra.FiniteType`, `Algebra.adjoin`.

Route (outline): take the nonzero components of finitely many algebra generators, together with 1 and m. Each generator is the sum of its finitely many components, which lie in A.

**Checks.**

- *A component that is needed.* For A = k[t] with the degree weight and m = {t²}, the generator 1 + t has components 1 and t, and G = {1, t, t²} generates A; G = {1, t²} does not, as k[t²] ≠ k[t].

### Examples

The degree weight on k[t], the bidegree weight on k[s, t] with an irrational ratio, the trivial weight, and generators by components.

### Dependencies

2.1 uses 1.1 and ResolutionInPositiveCharacteristicPartV §1.1. 2.2 uses 2.1, ResolutionInPositiveCharacteristic §4.1, the graded-domain clause of LocalFieldsRamificationPartII §5.7(b), and Mathlib's Hahn series. 2.3 uses 2.1.

## Layer 3: Cartier frames, orthogonality and log volume

Throughout, p is prime and K has characteristic p. p-bases of K are Tau Ceti's `TauCeti.IsPBasis`: families whose p-monomials form a basis of K over the subfield K^p. Orthogonal p-monomials and log volume are those of ResolutionInPositiveCharacteristicPartIII Layer 2; this layer adds the principal symbols of orthogonal tuples and the homogeneous frames of a weight.

### 3.1 Cartier coefficients and Cartier frames

For a finite p-basis x = (x_1, …, x_r) of K, every f ∈ K is uniquely Σ_e c_e^p·x^e over the exponents e with 0 ≤ e_i < p, and the *Cartier coefficients* C_e(f) = c_e are those of ResolutionInPositiveCharacteristicPartV §2.1: the p-th roots of the coordinates of f in `TauCeti.IsPBasis.fintypeBasis` (in the Lean file `cartierCoeff`, inverse to the map `pSum` of families (c_e) to Σ_e c_e^p·x^e). That section proves that each C_e is additive, that C_e(a^p·f) = a·C_e(f), and that C_e(x^(e′)) is 1 for e = e′ and 0 otherwise (OAI26lib, FR/PBasis.lean: IsPBasis, IsPBasis.coeff). For rings they are the Cartier coefficients of DerivedDeRhamCohomology §0.28.

For a k-subalgebra A ⊆ K and a finite p-basis x of K, a *denominator* for (A, x) is that of ResolutionInPositiveCharacteristicPartIII §2.2: d ∈ K with d·C_e(f) ∈ A for all f ∈ A and all e (OAI26lib, S/CartierFrame/Denominators.lean: CartierFrame.IsDenominator). Cartier frames are those of ResolutionInPositiveCharacteristicPartV §2.1: for K of finite transcendence degree n over k and a k-subalgebra A ⊆ K with fraction field K, a *Cartier frame* of A is a p-basis x = (x_1, …, x_n) of K with every x_i ∈ A, together with a nonzero denominator d ∈ A for (A, x) (OAI26lib, S/CartierFrame/Basic.lean: CartierFrame; in the Lean file `CartierFrame`). That section proves that d·a is again a denominator for every nonzero a ∈ A, and that d²·f ∈ A implies d²·C_e(f) ∈ A for every e.

API, for a Cartier frame (x, d) of A:

- if f^p ∈ A, then d·f ∈ A (f = C_0(f^p));
- the x_i are nonzero.

*Needs:* ResolutionInPositiveCharacteristicPartV §2.1; ResolutionInPositiveCharacteristicPartIII §2.2; Tau Ceti `TauCeti.IsPBasis`, `TauCeti.IsPBasis.fintypeBasis`, `TauCeti.IsPIndependent.ne_zero`, `TauCeti.pMonomial`; Mathlib `frobenius`, `Algebra.trdeg`.

**Checks.**

- *n = 0.* If K is algebraic over a perfect k and A = K, the empty family is a p-basis (K is perfect), C_∅(f) = f^(1/p), and (∅, 1) is a Cartier frame.
- *A polynomial ring.* For A = k[t] with k perfect, x = (t) and f = Σ a_i t^i, C_e(f) = Σ_(i ≡ e mod p) a_i^(1/p)·t^((i−e)/p) ∈ A, so d = 1 is a denominator.
- *A denominator is needed.* For p = 2, A = k[t², t³] and x = (t³), a p-basis of k(t) in A: C_0(t²) = t ∉ A, so d = 1 fails, while every C_e(t^m), m ≠ 1, is a power of t and d = t² works.

### 3.2 Orthogonality and adapted pairs

For a log valuation g of K with values in Γ, a finite tuple x of K is *orthogonal for g* when it has orthogonal p-monomials for g in the sense of ResolutionInPositiveCharacteristicPartIII §2.1: g(c_e^p·x^e) ≤ g(Σ_(e′) c_(e′)^p·x^(e′)) for every family (c_e) of K and every e (OAI26lib, LV/OrthogonalPMonomials.lean: OrthogonalPMonomials). For the tuple of a Cartier frame (x, d) this is the orthogonality of the frame in ResolutionInPositiveCharacteristicPartV §2.1 (`CartierFrame.IsOrthogonal`). For a p-basis x, ResolutionInPositiveCharacteristicPartIII §2.1 proves that orthogonality for g says g(f) = max_e g(C_e(f)^p·x^e) for every f (its (a)), and that it is kept when an entry is multiplied by a nonzero p-th power and when g is composed with an order-preserving homomorphism (its (b)).

Define: a pair (m, g), with m a function on K and g a log valuation of K, both with values in Γ, is *adapted* to a Cartier frame (x, d) when the frame is orthogonal for g and m(d) = g(d) (OAI26lib, S/CartierFrame/Basic.lean: CartierFrame.Orthogonal, CartierFrame.IsAdaptedPair; `CartierFrame.IsAdapted`). For values in 𝕍 this is the adapted pair of ResolutionInPositiveCharacteristicPartV §2.1.

API:

- For a p-basis x, orthogonality for g says that the p-monomials of x form a valuation basis of K over K^p (DefectOfValuedFields §0.3) for the valuation −g, that is, that x is a valuation p-basis of K for −g in the sense of the section *Valuation p-bases of function fields over a perfect field* of DefectOfValuedFields Layer 8. In height one it is the valuation p-basis of PadicDifferentialEquationsAndRigidCohomology §RD.0.48.
- Orthogonality is invariant under reindexing.

*Needs:* 3.1; ResolutionInPositiveCharacteristicPartIII §2.1; ResolutionInPositiveCharacteristicPartV §2.1; DefectOfValuedFields §0.3 and DefectOfValuedFields Layer 8 (its section *Valuation p-bases of function fields over a perfect field*).

**Checks.**

- *A coordinate and its translate.* For K = k(t), p = 2 and the t-adic log valuation g = −ord_t, x = (t) is orthogonal: the values −2·ord_t(c_0) and −2·ord_t(c_1) − 1 of the two terms differ in parity, so they never cancel. x = (1 + t) is not: 1 + (1 + t) = t has value −1, below the value 0 of both terms.

### 3.3 Principal symbols of orthogonal tuples

Prove: let m be a log valuation of K trivial on k. A tuple of nonzero elements of K orthogonal for m has p-independent principal symbols in gr_m K, and if k is perfect these symbols are algebraically independent over k (OAI26lib, LV/GradedPRank.lean: OrthogonalPMonomials.independent_principalSymbol, OrthogonalPMonomials.algebraicIndependent).

*Needs:* 3.2; DefectOfValuedFields §2.7; DerivedDeRhamCohomology §0.28; LocalFieldsRamificationPartII Layer 5 (its section *The graded ring of a valuation and Gauss valuations*).

Route: orthogonality says that the p-monomials are valuation independent over K^p for −m, which by DefectOfValuedFields §2.7(a) is p-independence of the principal symbols in gr_m K. gr_m K is a domain of characteristic p containing k in degree 0, since m is trivial on k (clause (a) of the section *The graded ring of a valuation and Gauss valuations* of LocalFieldsRamificationPartII Layer 5); a p-independent family of a ring is algebraically independent over every perfect subfield (DerivedDeRhamCohomology §0.28(a)).

**Checks.**

- *The t-adic symbol.* For K = k(t) and m = −ord_t, gr_m K = k[τ, τ⁻¹] with τ the symbol of t, of degree −1. The symbol τ of the orthogonal x = (t) is p-independent and transcendental; for the non-orthogonal pair (t, 1 + t) the symbol of 1 + t is 1, a p-th power, and the pair of symbols is not p-independent.

### 3.4 Log volume of a change of p-basis

Let x be a p-basis of K of length N, ∂_1, …, ∂_N the derivations of K with ∂_i(x_j) = δ_ij (Tau Ceti `TauCeti.IsPBasis.coordDerivation`), and v a log valuation of K with values in Γ. The Jacobian J_x(y) = det(∂_j y_i) of a p-basis y of length N, the *log-volume change* λ_v(x, y) = v(J_x(y)) + Σ_i v(x_i) − Σ_i v(y_i), and *volume bounds* b ∈ Γ, with λ_v(x, y) ≤ b for every p-basis y of length N, are those of ResolutionInPositiveCharacteristicPartIII §2.4 (OAI26lib, S/CartierFrame/Jacobian.lean: logVolumeChange, LogVolumeBound). That section proves:

- (o) λ_v(x, x) = 0 and λ_v(x, y) + λ_v(y, z) = λ_v(x, z), so a volume bound is ≥ 0;
- (i) if derivations D_1, …, D_N of K and c_j, w_i ∈ Γ satisfy v(D_j f) + c_j ≤ v(f) for all f, v(x_i) ≤ w_i, and v(det(D_j x_i)) ≥ Σ_i w_i − Σ_j c_j − b, then x has volume bound b;
- (ii) if x has volume bound b, then v(C_e(f)^p·x^e) ≤ v(f) + N(p − 1)·b for all f and e;
- (iii) x has volume bound 0 if and only if x is orthogonal for v.

The orthogonality criterion of 4.4 applies them.

*Needs:* 3.2; ResolutionInPositiveCharacteristicPartIII §2.4.

**Checks.**

- *The t-adic line.* For K = k(t), v = −ord_t and x = (t): y = (1 + t) gives J = 1 and λ = 0 + (−1) − 0 = −1; y = (t^(p+1)) gives J = t^p and λ = −p − 1 + (p + 1) = 0. For x = (1 + t) and y = (t), J = 1 and λ = 0 + 0 − (−1) = 1 > 0, so (1 + t) has no volume bound 0, as (iii) and 3.2's Check require.

### 3.5 Homogeneous tuples are orthogonal for the weight

Prove: let W be a weight of a k-subalgebra A ⊆ K. A p-independent tuple of homogeneous elements of K is orthogonal for W; likewise, for a power P of p, a tuple of homogeneous elements whose P-monomials (exponents below P) are independent over K^P has no cancellation among the terms c_e^P·x^e (OAI26lib, G/Weight/BasisShift.lean: orthogonalPMonomials_of_homogeneous).

*Needs:* 2.1, 3.2; Tau Ceti `TauCeti.IsPIndependent`.

Route: let D be the largest W(c_e^p·x^e) and E the set of e attaining it. The degree-D component of Σ c_e^p·x^e is Σ_(e ∈ E) lead(c_e)^p·x^e (2.1: f_D = lead f when W(f) = D and 0 when W(f) < D), which is nonzero by p-independence. So W(Σ c_e^p·x^e) ≥ D. The same argument with P in place of p gives the second clause.

**Checks.**

- *Homogeneity is needed.* For K = k(s, t), p = 2 and the degree weight, (s, t) is orthogonal. The p-basis (s + t², t) is not: (s + t²) + t²·1 = s has weight 1, below the weight 2 of both terms.

### 3.6 Homogeneous denominators

Prove, for a weight W of A and a p-basis x of K with homogeneous entries (OAI26lib, G/Weight/BasisShift.lean: exists_homogeneous_denominator):

- (a) the Cartier coefficients of a homogeneous element are homogeneous;
- (b) if a ∈ A is a denominator for (A, x) and a ∉ q for an ideal q of A, then some homogeneous a′ ∈ A ∖ q is a denominator for (A, x).

*Needs:* 2.1, 3.1, 3.5.

Route: (a) For f homogeneous, the terms of f = Σ C_e(f)^p·x^e of largest weight have degree-W(f) component Σ_(e ∈ E) lead(C_e(f))^p·x^e (3.5), which is f; uniqueness of the expansion gives C_e(f) = lead(C_e(f)) for e ∈ E and C_e(f) = 0 otherwise. (b) For homogeneous f ∈ A, C_e(f) is homogeneous by (a), so the components of a·C_e(f) ∈ A are the a_D·C_e(f), and they lie in A. By additivity a_D·C_e(f) ∈ A for every f ∈ A, the components of f lying in A. Some component a_D of a = Σ a_D is not in q.

**Checks.**

- *The cusp.* For p = 2, A = k[t², t³] with the degree weight and x = (t³), the denominator t² + t³ is not homogeneous; its components t² and t³ are both homogeneous denominators, and for q = (t³)·k[t] ∩ A, which contains t³ but not t², the component t² lies outside q.

### Examples

The Cartier expansion over k[t] and over the cusp with p = 2; t and 1 + t for the t-adic valuation, as orthogonality, as symbols and as log volume; (s, t) and (s + t², t) for the degree weight.

### Dependencies

3.1 uses ResolutionInPositiveCharacteristicPartV §2.1, ResolutionInPositiveCharacteristicPartIII §2.2 and Tau Ceti's p-bases of fields. 3.2 uses 3.1, ResolutionInPositiveCharacteristicPartIII §2.1, ResolutionInPositiveCharacteristicPartV §2.1, DefectOfValuedFields §0.3 and the section *Valuation p-bases of function fields over a perfect field* of DefectOfValuedFields Layer 8. 3.3 uses 3.2, DefectOfValuedFields §2.7, DerivedDeRhamCohomology §0.28 and the section *The graded ring of a valuation and Gauss valuations* of LocalFieldsRamificationPartII Layer 5. 3.4 uses 3.2 and ResolutionInPositiveCharacteristicPartIII §2.4. 3.5 uses 2.1 and 3.2. 3.6 uses 2.1, 3.1 and 3.5.

## Layer 4: Formal motions

Formal motions, the infinite-order Hasse–Schmidt derivations of K whose components preserve A, are those of ResolutionInPositiveCharacteristicPartIII §3.1. This layer recalls the shifts, their contraction and the words that the finite cover uses, makes the shifts of frame coordinates algebraic, grades shifts by a weight, and bounds words of graded motions.

### 4.1 Formal motions, shifts, contraction and cutoffs

For a k-subalgebra A ⊆ K, formal motions, shifts, contraction, algebraic motions and cutoffs are those of ResolutionInPositiveCharacteristicPartIII §3.1 (OAI26lib, S/FormalMotion/Basic.lean: FormalMotion, FormalMotion.taylor, FormalMotion.IsShift, FormalMotion.Contracts; S/FormalMotion/Cutoff.lean: FormalMotion.IsAlgebraic, FormalMotion.HasCutoff), restated in the Lean file under the names below:

- A *formal motion* of A is a k-algebra map σ : K → K[[T]], σ(f) = Σ_j σ_j(f)·T^j, with σ_0 the identity and σ_j(A) ⊆ A for every j: an infinite-order Hasse–Schmidt derivation of K over k (JetSchemesAndArcSpaces §0.2) whose components preserve A (`FormalMotion`).
- For a family x of K, σ is a *shift of x_i by q* when σ(x_i) = x_i + q·T and σ(x_l) = x_l for l ≠ i.
- For a log valuation m of K with values in Γ and c ∈ Γ, σ *contracts m at cost c* when m(σ_j f) + j·c ≤ m(f) for every j and every f ∈ K (`FormalMotion.Contracts`).
- σ is *algebraic* when K is algebraic over the k-subalgebra generated by the f ∈ K with σ_j(f) = 0 for all large j (`FormalMotion.IsAlgebraic`).
- For a set X, s ⊆ X, log valuations m(x) of K and costs c(x) ∈ Γ (x ∈ X) and L ⊆ K, σ has a *cutoff on s for (m, c, L)* when for every finite tuple (f_t) of elements of A there is N such that for every x ∈ s, every log valuation v of K with m(x) ≤ v on A and v = m(x) on L, and every j > N, there are b_0, …, b_N ∈ K with v(b_r) + j·c(x) ≤ r·c(x) and σ_j(f_t) = Σ_r b_r·σ_r(f_t) for every t (`FormalMotion.HasCutoff`).

That section proves: σ_1 is a k-derivation of K, the σ_j are k-linear with σ_j(fg) = Σ_(a+b=j) σ_a(f)·σ_b(g) and vanish on k for j ≥ 1, and a shift of x_i ∈ A by q has q = σ_1(x_i) ∈ A (its (a)); contraction at c gives contraction at every c′ ≤ c, and of φ∘m at φ(c) for every order-preserving homomorphism φ (its (b)); contraction is tested on A when A has fraction field K (its (c); OAI26lib, S/FormalMotion/FractionField.lean: contracts_of_frac); and cutoffs pass to smaller costs, to larger L, to subsets of s and to families μ(x) with m(x) ≤ μ(x) on A and μ(x) = m(x) on L (its (d)).

Prove: in characteristic p, σ(a^p) = σ(a)^p for a formal motion σ, so σ_j(a^p) is σ_(j/p)(a)^p when p divides j and 0 otherwise.

*Needs:* ResolutionInPositiveCharacteristicPartIII §3.1; JetSchemesAndArcSpaces §0.2; Mathlib `PowerSeries`, `AlgHom`, `frobenius`.

Route: σ is a ring map into K[[T]], a ring of characteristic p, so σ(a^p) = σ(a)^p = Σ_r σ_r(a)^p·T^(pr).

**Checks.**

- *The Taylor shift.* On K = k(t) with A = k[t], σ(f) = f(t + T) is a formal motion of A and the shift of t by 1; σ_j is the j-th Hasse derivative, σ_j(t^m) = C(m, j)·t^(m−j). It contracts the degree log valuation at cost 1, as deg σ_j(f) ≤ deg f − j, and not at cost 2: σ_1(t) = 1 and 0 + 2 > 1 = deg t.
- *Frobenius.* In characteristic p the same σ has σ(t^p) = t^p + T^p, so σ_j(t^p) = 0 for 0 < j < p: the coefficients of order below p vanish on p-th powers.
- *Algebraic.* σ_j(t) = 0 for j ≥ 2, so t lies in the generating set and k(t) is algebraic over k[t]: the Taylor shift is algebraic.

### 4.2 Shifts of frame coordinates

Let k be perfect, K of characteristic p and x a finite p-basis of K. ResolutionInPositiveCharacteristicPartIII §3.2(i) gives (OAI26lib, S/CartierFrame/Contraction.lean: CartierFrame.shift, CartierFrame.isShift; S/FormalMotion/Rescaling.lean: exists_shift_of_denominator):

- (a) if every x_l lies in a k-subalgebra A ⊆ K and d ∈ A is a nonzero denominator for (A, x), each x_i has a shift by d^(2p) that is a formal motion of A.

Prove (OAI26lib, S/FormalMotion/Rescaling.lean: isAlgebraic_of_cutoff, there for A finitely generated over k with fraction field K):

- (b) If K is finitely generated over k, every formal motion σ of a k-subalgebra A with σ_j(x_l) = 0 for every l and all large j is algebraic. ResolutionInPositiveCharacteristicPartIII §3.2(iii) states this for A finitely generated over k with fraction field K; here A is any k-subalgebra.
- (c) So, for K finitely generated over k, every coordinate x_i of a Cartier frame (x, d) of A has a shift by d^(2p) that is an algebraic formal motion of A.

*Needs:* 3.1, 4.1; ResolutionInPositiveCharacteristicPartIII §3.2; DerivedDeRhamCohomology Layer 0 (its section *p-bases of fields: Jacobians, Hasse–Schmidt lifts and transcendence bases*).

Route: (b) The x_l lie in the generating set, and x is a separating transcendence basis of K over the perfect k (clause (c) of the section *p-bases of fields: Jacobians, Hasse–Schmidt lifts and transcendence bases* of DerivedDeRhamCohomology Layer 0), so K is algebraic over k[x]. (c) The shift of (a) has σ_j(x_l) = 0 for j ≥ 2 and every l, so (b) applies.

**Checks.**

- *The cusp needs the denominator.* For p = 2, A = k[t², t³] and x = (t³), with the denominator t² of 3.1's Checks. The shift of t³ by 1 has σ(t)³ = t³ + T, so σ(t) = t·(1 + t^(−3)T)^(1/3) and σ(t²) = t²·(1 + t^(−6)T²)^(1/3) in characteristic 2; its coefficient of T² is t^(−4) ∉ A. The shift by (t²)^4 = t^8 has σ(t³) = t³ + t^8·T and σ(t²) = t²·(1 + t^10·T²)^(1/3), whose coefficients are multiples of t^(2+10m) and lie in A.
- *d = 1 on a polynomial ring.* For A = k[t], x = (t) and d = 1, the shift by 1 of (a) is the Taylor shift of 4.1's Checks.

### 4.3 Contraction by shifts of an orthogonal p-basis

Contraction by shifts of an orthogonal p-basis is ResolutionInPositiveCharacteristicPartIII §3.3(ii) (OAI26lib, S/CartierFrame/Contraction.lean: contracts_shift_of_orthogonalPMonomials): let K have characteristic p, x a finite p-basis of K orthogonal for a log valuation m of K with values in Γ, c ∈ Γ, and σ a formal motion of A that is a shift of x_i by q with m(q) + c ≤ m(x_i). Then σ contracts m at c. Its route expands f along x and uses the Frobenius rule of 4.1.

*Needs:* 3.2, 4.1; ResolutionInPositiveCharacteristicPartIII §3.3.

**Checks.**

- *Equality.* For K = k(t), the t-adic log valuation m = −ord_t and x = (t), orthogonal by 3.2's Checks, the shift σ(t) = t + t²·T has m(t²) + 1 = m(t), so it contracts m at 1. It does not at any c > 1: σ_1(t) = t² and −2 + c > −1.
- *Orthogonality is needed.* For p = 2 and x = (1 + t), not orthogonal for m, the shift of 1 + t by t has m(t) + 1 ≤ 0 = m(1 + t) but σ(t) = t·(1 + T), so m(σ_1 t) + 1 = 0 > −1 = m(t): it does not contract m at 1.

### 4.4 Orthogonality from contracting shifts

Orthogonality from contracting shifts is ResolutionInPositiveCharacteristicPartIII §3.3(iii) with §2.4(iii) (OAI26lib, S/CartierFrame/Contraction.lean: logVolumeBound_of_shift; S/CartierFrame/Jacobian.lean: logVolumeBound_zero_iff): let K have characteristic p, x a p-basis of K of length N, v a log valuation of K with values in Γ, b ∈ Γ, and for each i let σ_i be a formal motion of A that is a shift of x_i by q_i contracting v at c_i, with v(x_i) ≤ v(q_i) + c_i + b. Then x has volume bound N·b (3.4). In particular, for b = 0, x is orthogonal for v; so a Cartier frame whose coordinates have shifts by q_i contracting g at c_i with g(x_i) ≤ g(q_i) + c_i is orthogonal for g.

*Needs:* 3.4, 4.1; ResolutionInPositiveCharacteristicPartIII §§2.4 and 3.3; 3.2 and 4.3 (for the Checks only).

**Checks.**

- *Agreement with 4.3.* The shift of t by t² contracts −ord_t at 1 with −1 ≤ −2 + 1 + 0, so (t) is orthogonal, as 3.2's Checks found.
- *The obstruction for 1 + t.* For p = 2 the shift of 1 + t by t contracts −ord_t only at costs c ≤ 0, since σ_1(t) = t, while 4.4 with b = 0 would need c ≥ 1. No such shift exists, as (1 + t) is not orthogonal.

### 4.5 Graded shifts

Define, for a weight W of A: a formal motion σ of A is *graded of degree c* ∈ 𝕍 when for every homogeneous f ∈ K and every j with σ_j(f) ≠ 0, σ_j(f) is homogeneous and W(σ_j f) = W(f) − j·c (OAI26lib, G/Weight/Motion.lean: Weight.GradedMotion). Prove: let K have characteristic p, W a weight of A, x a finite p-basis of K with homogeneous entries and q homogeneous. Every formal motion σ of A that is a shift of x_i by q is graded of degree W(x_i) − W(q), with W(0) read as 0 (OAI26lib, G/Weight/BasisShift.lean: Weight.gradedMotion_of_shift).

*Needs:* 2.1, 3.5, 4.1; DerivedDeRhamCohomology §0.28.

Route: fix j and a power P of p with P > j. Call y *good* when, for every j′ < P, σ_j′(lead y) is zero or homogeneous of degree W(y) − j′·c, with c = W(x_i) − W(q). The x_l are good (σ_1(x_i) = q), P-th powers are good (σ(y^P) = σ(y)^P has no coefficients in orders 0 < j′ < P), and products of good elements are good: lead is multiplicative, the Leibniz rule applies, and homogeneous elements of one degree form a subspace (2.1). x is a P-basis (DerivedDeRhamCohomology §0.28(a)), orthogonal for W in the sense of P by 3.5. So a homogeneous f is the sum of the leading parts lead(c_e)^P·x^e of the top terms of its P-expansion (2.1, leading part of a sum), each the leading part of a good element of value W(f).

**Checks.**

- *The Taylor shift is graded.* For the degree weight on k[t], x = (t) and q = 1, σ_j(t^m) = C(m, j)·t^(m−j) is homogeneous of degree m − j: degree 1 = W(t) − W(1).
- *Homogeneous q is needed.* The shift of t by 1 + t has σ_1(t) = 1 + t, which is not homogeneous.
- *q = 0.* A shift of x_i by 0 fixes every x_l, so by the uniqueness of lifts through a p-basis (DerivedDeRhamCohomology §0.28(d)) it is the constant map f ↦ f, with σ_j = 0 for j ≥ 1. It is graded of every degree, in particular of degree W(x_i) − 0.
- *A homogeneous p-basis is needed.* For k perfect and p odd, take the degree weight of k(t) as a weight of the subalgebra A = k (the components of a constant are itself in degree 0), of which every k-algebra map k(t) → k(t)[[T]] with constant term the identity is a formal motion. u = t + t² is a p-basis of k(t), as du = (1 + 2t)·dt ≠ 0, and the shift of u by 1, a formal motion of A = k, has σ_1(t) = 1/(1 + 2t), which is not homogeneous, though t is. (It is no formal motion of k[t], as 1/(1 + 2t) ∉ k[t].)

### 4.6 Words and weighted values

For formal motions σ_i (i ∈ ι) of A, costs c_i ∈ Γ and a log valuation m of K with values in Γ, words and weighted values are those of ResolutionInPositiveCharacteristicPartIII §3.4 (OAI26lib, S/FormalMotion/Word.lean: Word, Word.taylor, Word.degree, Word.cost, Word.weightedValue): a *word* w is a finite sequence of pairs (i, j) with j ≥ 1; σ_w is the composite of the (σ_i)_j along w, the rightmost acting first; deg w = Σ j and cost_c(w) = Σ j·c_i; the *weighted value* of f ∈ K at w is m(σ_w f) + cost_c(w). That section proves that if every σ_i contracts m at c_i, every weighted value of f is at most m(f) (its (a)).

Prove (OAI26lib, S/FormalMotion/Word.lean: Word.weightedValue_le_of_contracts):

- σ_w maps A into A and vanishes on k for w nonempty; the weighted value of 0 is ⊥, and f and −f have the same weighted values.
- Degree and cost are additive under concatenation, cost_(c + b)(w) = cost_c(w) + deg(w)·b for a constant b, and cost is monotone in c.
- For ι finite and every N, there are finitely many words of degree at most N.
- If m ≤ g on A and f ∈ A, each weighted value of f at m is at most the one at g.

*Needs:* 4.1; ResolutionInPositiveCharacteristicPartIII §3.4.

Route: induction along the word. For the comparison of m and g, σ_w f lies in A.

**Checks.**

- *Higher orders matter in characteristic p.* For the Taylor shift on k[t] with m = deg and c = 1, the word (1, 2) gives σ_2(t²) = 1 and weighted value 0 + 2 = 2 = deg t². For p = 2, the word (1, 1)(1, 1) gives σ_1(σ_1 t²) = σ_1(2t) = 0 and weighted value ⊥, while (1, 2) still attains 2.

### 4.7 Word bounds for graded letters

Prove, for A finitely generated over k, a weight W of A and formal motions σ_i (i ∈ ι, ι finite) of A graded of degrees c_i (OAI26lib, G/Weight/Motion.lean: Weight.word_cutoff, Weight.GradedMotion.coefficient_cutoff):

- (a) for every f ∈ A there is N such that, for every log valuation m of K with values in 𝕍 and m ≤ W on A, every R ≥ 0 in 𝕍 and every word w, some word of degree at most N has weighted value of f, for m and the costs c_i − R, at least that of w;
- (b) for one letter σ graded of degree c and finitely many f_t ∈ A there is N such that, for every such m and R and every j, σ_j(f_t) = Σ_(r ≤ N) b_r·σ_r(f_t) for all t, with b_r ∈ K and m(b_r) + j·(c − R) ≤ r·(c − R).

*Needs:* 2.1, 4.5, 4.6; Mathlib `IsNoetherianRing`, `Algebra.FiniteType`.

Route: (a) Let f_d be the finitely many nonzero components of f, D their number, and M_N ⊆ A^D the A-submodule spanned by the vectors (σ_w f_d)_d over the words of degree at most N. A is Noetherian, so M_N is constant for N ≥ N_0. For deg w > N_0, (σ_w f_d)_d = Σ_u a_u·(σ_u f_d)_d over words u of degree ≤ N_0. Each σ_w f_d is zero or homogeneous of degree d − cost_c(w) and each σ_u f_d of degree d − cost_c(u). Taking components of degree d − cost_c(w) (2.1), a_u may be replaced by its component a′_u of degree cost_c(u) − cost_c(w), the same for every d. Then m(a′_u) ≤ W(a′_u) ≤ cost_c(u) − cost_c(w), and σ_w f = Σ_u a′_u·σ_u f gives m(σ_w f) + cost_c(w) ≤ max_u (m(σ_u f) + cost_c(u)). Subtracting R·deg w ≥ R·deg u gives the claim with N = N_0. (b) Use the same argument on the vectors (σ_r (f_t)_d)_(t,d): for j > N, b_r is the component of degree (r − j)·c of the coefficient, with m(b_r) ≤ (r − j)·c ≤ (r − j)·(c − R), as r − j < 0. For j ≤ N take b_r = 1 for r = j and 0 otherwise.

**Checks.**

- *A single letter.* For the Taylor shift on k[t], graded of degree 1 for the degree weight, and f = t^a, every word of degree above a kills f, so N = a works in (a).
- *R enters through the degree.* For the degree valuation, R = 1 and costs c − R = 0, the weighted values of t^a are a − deg w for the words w with σ_w t^a ≠ 0, maximal at the empty word.

### Examples

The Taylor shift on k[t]: contraction of the degree valuation, gradedness, words and Frobenius. The shift of t by t² for −ord_t, and the failed shifts of 1 + t in characteristic 2. Shifts of the cusp coordinate t³ by t^8.

### Dependencies

4.1 uses ResolutionInPositiveCharacteristicPartIII §3.1 and JetSchemesAndArcSpaces §0.2. 4.2 uses 3.1, 4.1, ResolutionInPositiveCharacteristicPartIII §3.2 and clause (c) of the section *p-bases of fields: Jacobians, Hasse–Schmidt lifts and transcendence bases* of DerivedDeRhamCohomology Layer 0. 4.3 uses 3.2, 4.1 and ResolutionInPositiveCharacteristicPartIII §3.3. 4.4 uses 3.4, 4.1 and ResolutionInPositiveCharacteristicPartIII §§2.4 and 3.3, and its Checks use 3.2 and 4.3. 4.5 uses 2.1, 3.5, 4.1 and DerivedDeRhamCohomology §0.28 (its clauses (a) and (d)). 4.6 uses 4.1 and ResolutionInPositiveCharacteristicPartIII §3.4. 4.7 uses 2.1, 4.5 and 4.6.

## Layer 5: Orbit valuations

The orbit valuation of a valuation m under finitely many motions with costs is the least valuation above m that they contract. Its values are maxima of weighted values over words, so they are common-maximum formulas, and frames adapted to orbits come back to m. These are statements of ResolutionInPositiveCharacteristicPartIII §§3.4 and 5.2; this layer recalls them in the form the finite cover (8.3) applies.

### 5.1 Orbit valuations and orbit families

Fix formal motions σ_i (i ∈ ι) of A, a log valuation m of K with values in Γ and costs c_i ∈ Γ. Orbit valuations and orbit families are the orbit valuations and uniform orbits of ResolutionInPositiveCharacteristicPartIII §3.4 (OAI26lib, S/FormalMotion/Orbit.lean: IsOrbit; S/FormalMotion/OrbitFamily.lean: OrbitOn):

- a log valuation μ of K is an *orbit valuation* of (σ, m, c) when for every f ∈ A, μ(f) is the maximum of the weighted values of f over all words, attained by some word;
- for a set X, s ⊆ X and log valuations m(x), μ(x) and costs c(x, i) (x ∈ X), μ is an *orbit family on s* when for x ∈ s and f ∈ A every weighted value of f at (m(x), c(x, ·)) is at most μ(x)(f), and for every f ∈ A there is N such that for every x ∈ s some word of degree at most N attains μ(x)(f).

That section proves (OAI26lib, S/FormalMotion/Orbit.lean: isOrbit_orbit, IsOrbit.leOn, IsOrbit.contracts, IsOrbit.least, IsOrbit.unique; S/FormalMotion/OrbitFamily.lean: orbitOn_of_cutoff):

- (i) An orbit valuation μ has m ≤ μ on A and μ ≤ g on A for every log valuation g with m ≤ g on A that every σ_i contracts at c_i. If A has fraction field K, every σ_i contracts μ at c_i and μ is unique.
- (ii) Let A have fraction field K. If for every f ∈ A the maximum of the weighted values of f is attained, an orbit valuation exists.
- (iii) Let A have fraction field K and ι be finite. If for every f ∈ A there is N such that, for every x ∈ s and every word w, some word of degree at most N has weighted value of f at (m(x), c(x, ·)) at least that of w, then the orbit valuations μ(x) of (σ, m(x), c(x, ·)) form an orbit family on s.

That section's route of (ii), the multiplicativity of the maximum, is an outline. Two consequences used in 8.3 follow from the definitions (OAI26lib, S/FormalMotion/OrbitFamily.lean: OrbitOn.isOrbit): an orbit valuation μ is trivial on k when m is, by m ≤ μ on A and ResolutionInPositiveCharacteristicPartIII §1.1(c); and the members of an orbit family are orbit valuations, each μ(x)(f) being attained and bounding every weighted value.

*Needs:* 4.6; ResolutionInPositiveCharacteristicPartIII §§1.1 and 3.4.

**Checks.**

- *The Taylor shift.* For σ the Taylor shift on k[t], m = deg and a real cost c, the orbit valuation is max(1, c)·deg. At t^a, the word (1, a) gives σ_a(t^a) = 1 and weighted value a·c, the empty word gives a, and every word w gives at most a − deg w + c·deg w ≤ a·max(1, c). So M(t) = max(1, c) and M(t²) = 2·M(t).
- *Least.* Any g ≥ deg on k[t] contracted by σ at c has g(t) ≥ g(σ_1 t) + c = c and g(t) ≥ 1, so g ≥ max(1, c)·deg on k[t].
- *No letters.* For ι empty, the only word is the empty one and the orbit valuation is m.

### 5.2 Tropical bounds for orbit families

Tropical bounds for orbit families are ResolutionInPositiveCharacteristicPartIII §3.4(iv) (OAI26lib, S/FormalMotion/OrbitFamily.lean: OrbitOn.tropicalBounds): let ι be finite, Γ = 𝕍, μ an orbit family on s of (σ, m, c), and g(x) log valuations of K such that every σ_i contracts g(x) at c(x, i) for x ∈ s, and every x ↦ c(x, i) has a common-maximum formula on s with parameters P and entries (x ↦ m(x)(h), x ↦ g(x)(h)), h ∈ A (the value ⊥ at h = 0 read as 0). Then, for every f ∈ A, (x ↦ μ(x)(f), x ↦ g(x)(f)) is a tropical bound pair on s for the same parameters and entries.

*Needs:* 1.5, 5.1; ResolutionInPositiveCharacteristicPartIII §3.4.

**Checks.**

- *The Taylor shift.* Take X = s = {x ∈ ℝ : x ≥ 0}, one letter with cost c(x) = x, P = {x ↦ x}, m(x) = deg and g(x) = μ(x) = max(1, x)·deg. The orbit value at t is max(1, x): the maximum of the entry (1, max(1, x)) of h = t and the pair (x, x), the entry of h = 1 plus the parameter, which the word (1, 1) contributes. The orbit value at t² is max(2, 2x).

### 5.3 Frames carried back along orbits

Frames carried back along orbits are ResolutionInPositiveCharacteristicPartIII §5.2 (OAI26lib, S/CartierFrame/OrbitTransfer.lean: exists_finite_adaptedPairs_of_orbitOn, exists_adaptedPair_of_isOrbit): let k have prime characteristic p, ι be finite, μ an orbit family on s of (σ, m, c), and g(x) log valuations of K with μ(x) ≤ g(x) on A and every σ_i contracting g(x) at c(x, i), for x ∈ s. If a finite set of Cartier frames of A contains, for each x ∈ s, one adapted to (μ(x), g(x)), then a finite set of Cartier frames of A contains, for each x ∈ s, one adapted to (m(x), g(x)). Its route there is an outline: the expansion of a Taylor coefficient of the Jacobian determinant along a word is taken by statement from OAI26lib.

*Needs:* 3.1, 3.2, 5.1; ResolutionInPositiveCharacteristicPartIII §5.2.

**Checks.**

- *No letters.* For ι empty, μ = m and the statement is its hypothesis.
- *Frames change.* For the Taylor shift on k[t] with c = 2, m = deg and μ = g = 2·deg, the frame (t, t) is adapted to (μ, g), as μ(t) = g(t) = 2, but not to (m, g), as m(t) = 1. The frame (t, 1) is adapted to both.

### Examples

The Taylor shift on k[t] with cost c: orbit valuation max(1, c)·deg as a common maximum of an entry and a parameter, and the frames (t, t) and (t, 1).

### Dependencies

5.1 uses 4.6 and ResolutionInPositiveCharacteristicPartIII §§1.1 and 3.4. 5.2 uses 1.5, 5.1 and ResolutionInPositiveCharacteristicPartIII §3.4. 5.3 uses 3.1, 3.2, 5.1 and ResolutionInPositiveCharacteristicPartIII §5.2.

## Layer 6: Simultaneous refinement

The first named input: a family of valuations contracted by finitely many motions is raised, on a model, to a family whose values are common maxima and which finitely many Cartier frames cover. Its data are the extension data of ResolutionInPositiveCharacteristicPartIII §5.3.

### 6.1 Extension data and refining families

For a k-subalgebra A ⊆ K and a set X, extension data and refining families are those of ResolutionInPositiveCharacteristicPartIII §5.3, whose marks are written M there and L here (OAI26lib, S/Extension.lean: ExtensionData, Refines; S/FieldValues.lean):

- *Extension data* on A over X consist of log valuations m(x) of K with values in 𝕍, trivial on k (x ∈ X); a finite set L ⊆ A of *marks*; formal motions σ_i of A (i ∈ ι); and costs c(x, i) ∈ 𝕍. Every σ_i contracts every m(x) at c(x, i), is algebraic, and has a cutoff on X for (m, c(·, i), L) (`ExtensionData`).
- A family g(x) (x ∈ X) of log valuations of K *refines* the data when m(x) ≤ g(x) on A, m(x) = g(x) on L, every σ_i contracts g(x) at c(x, i), and for every f ∈ A the function x ↦ g(x)(f) has a common-maximum formula on X. The formula has as parameters the functions x ↦ c(x, i), and as entries the pairs (x ↦ m(x)(h), x ↦ g(x)(h)), h ∈ A, the value ⊥ at h = 0 read as 0 (`ExtensionData.Refines`).

That section proves that g = m refines the data (its (a); OAI26lib, S/Extension.lean: ExtensionData.refines_self) and that a refining family is trivial on k (its (b)).

Prove: a family that refines the data on X refines their restriction to every Y ⊆ X.

*Needs:* 1.5, 4.1; ResolutionInPositiveCharacteristicPartIII §5.3.

Route: the inequalities and the contraction are pointwise; cutoffs pass to subsets (4.1); tropical bound pairs pass to the pullback along Y ⊆ X (1.5(b)).

**Checks.**

- *Marks fix values.* For A = k[t], L = {t}, the Taylor shift with cost 0 and m(x) = deg for every x, the family g(x) = 2·deg is above m and contracted at 0, but it is not a refinement, since g(x)(t) = 2 ≠ 1 = m(x)(t).

### 6.2 The statement SR_k

Define: for a perfect field k and a prime p, *SR_k* is the statement of ResolutionInPositiveCharacteristicPartIII §5.4 for k and p (OAI26lib, S/Extension.lean: exists_refinement). Let K be a field over k of characteristic p, essentially of finite type over k, A ⊆ K a finitely generated k-subalgebra with fraction field K, ι finite and X a set (k, K, ι and X in one universe), and take extension data on A over X. Then some family g refines them, and some finite set Z of Cartier frames of A contains, for every x ∈ X, a frame adapted to (m(x), g(x)) (`SimultaneousRefinement`).

Since g = m always refines the data (6.1), the content of SR_k is the finite set Z of frames adapted to the pairs (m(x), g(x)).

SR_k is a named statement and is never asserted here. It is proved in OAI26lib. Its route lies outside this roadmap: ResolutionInPositiveCharacteristicPartIII §5.4 proves it given that roadmap's named statement (AC)_k.

*Needs:* 3.1, 3.2, 6.1; ResolutionInPositiveCharacteristicPartIII §5.4; DerivedDeRhamCohomology Layer 0 (its section *p-bases of fields: Jacobians, Hasse–Schmidt lifts and transcendence bases*, for the second Check only).

**Checks.**

- *X empty.* Every family refines empty data and Z = ∅ works, so this instance holds outright.
- *One trivial valuation.* For X a point, ι empty and m the log valuation that is 0 on K^×, g = m refines the data, and every Cartier frame of A is adapted to (m, m): m is 0 on the nonzero sums of p-monomials, which are nonzero by p-independence. Cartier frames of A exist, k being perfect: a separating transcendence basis of K over k chosen among generators of A is a p-basis of K (clause (c) of the section *p-bases of fields: Jacobians, Hasse–Schmidt lifts and transcendence bases* of DerivedDeRhamCohomology Layer 0), and a denominator clears the Cartier coefficients of the finitely many products of generators with exponents below p.
- *Perfectness is needed.* Over the imperfect k = 𝔽_p(u), take K = A = k, X a point, ι empty, no marks and m the log valuation that is 0 on K^×: these are extension data, K is essentially of finite type over k, and A is finitely generated with fraction field K. A Cartier frame of A would have trdeg(K/k) = 0 coordinates, so the empty family would be a p-basis of K, that is K = K^p; but u is not a p-th power in K. So A has no Cartier frame, no finite set of frames contains one for the point, and the statement of SR_k fails for this k.

### Examples

Marks fixing the values of a refinement, the instance of SR_k at the trivial valuation, and its failure over 𝔽_p(u).

### Dependencies

6.1 uses 1.5, 4.1 and ResolutionInPositiveCharacteristicPartIII §5.3. 6.2 uses 3.1, 3.2, 6.1 and ResolutionInPositiveCharacteristicPartIII §5.4, and its second Check uses clause (c) of the section *p-bases of fields: Jacobians, Hasse–Schmidt lifts and transcendence bases* of DerivedDeRhamCohomology Layer 0.

## Layer 7: Marked algebras, centred valuations and tilts

A marked algebra fixes the boundary to be resolved. Its centred valuations are the infinitesimal valuations of K centred on A, and tilting the weight by them gives the lower bound of the valuation families of Layer 8. All three are those of ResolutionInPositiveCharacteristicPartV Layer 1; this layer recalls them and adds what the finite cover of Layer 8 uses beyond that layer.

### 7.1 Marked algebras and resolving centres

Marked algebras, their boundary and resolving centres are those of ResolutionInPositiveCharacteristicPartV §1.2 (OAI26lib, G/MarkedAlgebra/Basic.lean: MarkedAlgebra, MarkedAlgebra.boundary, MarkedAlgebra.HasResolvingCenter). A *marked algebra* consists of a finitely generated k-subalgebra A ⊆ K with fraction field K, a weight W of A, a finite set G of nonzero homogeneous elements generating A as a k-algebra with 1 ∈ G, and a nonempty set M ⊆ G of *marks*, such that A is smooth off the *boundary* A·span(M) (ResolutionInPositiveCharacteristic §3.3). It *has a resolving centre* when A·span(S) ≠ 0 resolves the boundary over A (ResolutionInPositiveCharacteristic §3.3) for some finite set S of homogeneous elements of A. In the Lean file these are `MarkedAlgebra` and `MarkedAlgebra.HasResolvingCenter`. That section also proves that A is Noetherian and that K is essentially of finite type over k, of finite transcendence degree.

*Needs:* ResolutionInPositiveCharacteristicPartV §1.2; ResolutionInPositiveCharacteristic §3.3; ResolutionInPositiveCharacteristic §4.2 (for the second Check only).

**Checks.**

- *The cusp.* A = k[t², t³] with the degree weight, G = {1, t², t³} and M = {t², t³} is a marked algebra, as A is smooth off (t², t³). Over a perfect k it has the resolving centre S = M (ResolutionInPositiveCharacteristic §3.3, Checks).
- *Unit boundary.* With M = {1} the boundary is A, a marked algebra is one with A smooth, and S = {1} is a resolving centre (ResolutionInPositiveCharacteristic §4.2, Checks).

### 7.2 Centred valuations, depth and parameters

Centred valuations of a marked algebra, their depth and the parameters are those of ResolutionInPositiveCharacteristicPartV §1.3 (OAI26lib, G/MarkedAlgebra/Basic.lean: MarkedAlgebra.CenteredValuation, CenteredValuation.depth, MarkedAlgebra.parameters; LV/Center.lean: LogValuation.exists_dominating):

- a *centred valuation* is a log valuation x of K with values in 𝕍, infinitesimal values, and x ≤ 0 on A (`MarkedAlgebra.IsCentred`; their type is `MarkedAlgebra.Centred`);
- its *depth* is depth(x) = −max_(f ∈ M) x(f) (`MarkedAlgebra.depth`);
- the *parameters* are the function x ↦ depth(x) on centred valuations and the constant functions x ↦ W(f), f ∈ K nonzero (`MarkedAlgebra.parameters`).

That section proves: (a) a centred valuation is trivial on k, and its depth is infinitesimal and nonnegative; (b) the log valuation that is 0 on K^× is centred, of depth 0; (c) *domination*: if trdeg(K/k) is finite, every local k-subalgebra R of K has a log valuation x of K with values in 𝕍 and infinitesimal values such that x ≤ 0 on R and f⁻¹ ∈ R whenever f ∈ R and x(f) = 0, and x is centred when R ⊇ A. A remark, by unfolding the definition: since M is finite and nonempty, the maximum defining the depth is attained, so the depth of a centred x equals −x(f) for some mark f.

*Needs:* ResolutionInPositiveCharacteristicPartV §1.3.

**Checks.**

- *Sign and size.* On A = k[t] with M = {t}, x = −ε·ord_t (ε a positive infinitesimal) is centred of depth ε. Neither +ε·ord_t (positive at t) nor −ord_t (not infinitesimal) is centred.
- *Domination at the origin.* For R = k[t] localised at (t), the same x dominates R: x(f) = 0 means ord_t(f) = 0, and then f is a unit of R.

### 7.3 Tilts

The *tilt* of a centred x is that of ResolutionInPositiveCharacteristicPartV §1.4: tilt_x(f) = W(f) + x(lead f) for f ≠ 0, and tilt_x(0) = ⊥ (OAI26lib, G/MarkedAlgebra/Tilt.lean: MarkedAlgebra.tilt, tilt_le, lt_tilt; in the Lean file `MarkedAlgebra.tilt`). That section proves (a) tilt_x is a log valuation of K, trivial on k, (b) tilt_x ≤ W on A, and (c) if W(f) < W(g) with g ≠ 0, then W(f) < tilt_x(g); its (d) is the bound from generators of 7.4. Prove (OAI26lib, G/MarkedAlgebra/Tilt.lean: valuation_lead_of_bounds):

- *Leading parts between the tilt and the weight.* If a log valuation g has tilt_x ≤ g ≤ W on A, then g(lead f) = g(f) for every f ∈ A.

*Needs:* 2.1, 7.2; ResolutionInPositiveCharacteristicPartV §§1.1 and 1.4.

Route: for f ∈ A with f ≠ lead f, W(f − lead f) < W(f) (ResolutionInPositiveCharacteristicPartV §1.1), so g(f − lead f) ≤ W(f − lead f) < tilt_x(f) ≤ g(f) by ResolutionInPositiveCharacteristicPartV §1.4(c), and g(lead f) = g(f).

**Checks.**

- *A tilt.* On k[t] with the degree weight and x = −ε·ord_t, tilt_x(1 + t) = 1 + x(t) = 1 − ε.
- *Leading parts are needed.* The sum W + x is not ultrametric: at 1 + t it is 1 + x(1 + t) = 1, while max(W(1) + x(1), W(t) + x(t)) = max(0, 1 − ε) = 1 − ε.

### 7.4 Bounds from generators

The bound from generators is ResolutionInPositiveCharacteristicPartV §1.4(d): for a marked algebra, a log valuation v of K trivial on k with v ≤ W on G has v ≤ W on A (OAI26lib, G/MarkedAlgebra/Tilt.lean: le_weight). In the log convention it is the minimality clause for graded domains of LocalFieldsRamificationPartII §5.7(b).

*Needs:* ResolutionInPositiveCharacteristicPartV §1.4.

**Checks.**

- *A test on generators.* On k[t] with G = {1, t}, (1/2)·deg is ≤ W at 1 and t, hence on A.
- *Marks alone do not suffice.* On k[s, t] with the degree weight, G = {1, s, t} and M = {s}, the monomial log valuation with v(s) = 1 and v(t) = 2 is ≤ W on M but not at the generator t.

### Examples

The cusp as a marked algebra with its resolving centre; −ε·ord_t as a centred valuation of depth ε and its tilt on k[t].

### Dependencies

7.1 uses ResolutionInPositiveCharacteristicPartV §1.2 and ResolutionInPositiveCharacteristic §3.3, and its second Check uses ResolutionInPositiveCharacteristic §4.2. 7.2 uses ResolutionInPositiveCharacteristicPartV §1.3. 7.3 uses 2.1, 7.2 and ResolutionInPositiveCharacteristicPartV §§1.1 and 1.4. 7.4 uses ResolutionInPositiveCharacteristicPartV §1.4.

## Layer 8: Valuation families and their finite cover

A valuation family interpolates between the tilts and the weight. Given SR_k, some valuation family has values that are common maxima and is covered by finitely many Cartier frames; such formulas make every residual value a difference of maxima over lists. Valuation families, finite covers and ideal values are those of ResolutionInPositiveCharacteristicPartV Layer 2.

### 8.1 Valuation families, residual values and finite covers

Valuation families over a marked algebra, residual values and finite covers are those of ResolutionInPositiveCharacteristicPartV §2.3 (OAI26lib, G/ValuationFamily/Basic.lean: ValuationFamily, ValuationFamily.residualValue, ValuationFamily.HasFiniteCover):

- A *valuation family* g assigns to each centred x a log valuation g(x) of K with values in 𝕍, trivial on k. It satisfies tilt_x ≤ g(x) ≤ W on A, g(x) = W on A when depth(x) = 0, and the *mark gap* g(x)(f) − W(f) ≤ −depth(x) for f ∈ M (`ValuationFamily`).
- The *residual value* of a nonzero f ∈ K at x is r_x(f) = g(x)(f) − W(f) ∈ 𝕍.
- A *finite cover* of g consists of: (i) for every nonzero f ∈ A, a common-maximum formula for x ↦ g(x)(f) on the set of all centred x, with the parameters of 7.2 and the entries (x ↦ tilt_x(h), x ↦ g(x)(h)), h ∈ A nonzero (`ValuationFamily.entries`; this clause is `ValuationFamily.HasCommonMaxFormulas`); (ii) a finite set of Cartier frames of A containing, for each x, one adapted to (tilt_x, g(x)). The two together are `ValuationFamily.HasFiniteCover`.

That section proves that r_x ≤ 0 on the nonzero elements of A, with r_x = 0 there at depth 0, that x(lead f) ≤ r_x(f) for nonzero f ∈ A, and that g(x)(lead f) = g(x)(f) for f ∈ A.

*Needs:* 7.2; ResolutionInPositiveCharacteristicPartV §2.3.

**Checks.**

- *The tilt family on a line.* For A = k[t] with the degree weight, G = {1, t} and M = {t}, g(x) = tilt_x is a valuation family. At depth 0, x(t) = 0 and tilt_x = W on A, and the mark gap holds with equality: g(x)(t) − 1 = x(t) = −depth(x). Its residual value is r_x(f) = x(lead f) = −deg f·depth(x) for f ∈ A.
- *Covered.* On k[t], tilt_x = (1 − depth(x))·deg, a positive multiple of deg. So the frame (t, 1) is adapted to every (tilt_x, g(x)), and x ↦ g(x)(f) is the entry of f: the tilt family has a finite cover.

### 8.2 Homogeneous frames off the boundary

Prove: let k be perfect of prime characteristic p and K of characteristic p. For every marked algebra there is a finite set S of Cartier frames of A, with homogeneous coordinates and denominator and orthogonal for W, such that every centred x of depth 0 has some F ∈ S with tilt_x(d_F) = W(d_F) (OAI26lib, G/MarkedAlgebra/FrameCover.lean: exists_frame_cover_off_boundary).

*Needs:* 2.1, 3.1, 3.5, 3.6, 7.1, 7.2, 7.3; 6.2 (for the second Check only); ResolutionInPositiveCharacteristic §3.3; ResolutionInPositiveCharacteristicPartV §1.3; DerivedDeRhamCohomology §0.28; Tau Ceti `Valuation.centerIdeal`, `Valuation.isPrime_centerIdeal`.

Route: A is Noetherian. Let q be a prime of A avoiding a mark z.

1. *A regular localisation.* The boundary is a unit for A_q, so A_q is formally smooth over k, and regular (ResolutionInPositiveCharacteristic §3.3).
2. *A p-basis among the generators.* G generates A and k = k^p, so G p-spans A, hence A_q (DerivedDeRhamCohomology §0.28(a)). It contains a p-basis y of A_q (DerivedDeRhamCohomology §0.28(g)), which is a p-basis of K (by localisation, DerivedDeRhamCohomology §0.28(a)) with n entries (DerivedDeRhamCohomology §0.28(f)).
3. *A homogeneous denominator.* One a ∈ A ∖ q clears the Cartier coefficients of the finitely many products of generators with exponents below p, which lie in A_q; hence a clears those of all of A, as C_e(b^p·y′) = b·C_e(y′). 3.6(b) makes a homogeneous, and 3.5 makes y orthogonal for W.
4. *Finitely many frames.* The ideal of A generated by the denominators of all homogeneous W-orthogonal Cartier frames is finitely generated. So finitely many of these frames, S, have denominators generating it, and for every q as above some F ∈ S has d_F ∉ q.
5. *Depth zero.* For x centred of depth 0, q = {f ∈ A : x(f) < 0} is the centre of x on A, Tau Ceti `Valuation.centerIdeal` for the multiplicative form of x, which is bounded by 1 on A; it is prime (`Valuation.isPrime_centerIdeal`) and avoids a mark, since depth(x) = 0 exactly when some mark has value 0 at x (ResolutionInPositiveCharacteristicPartV §1.3). F ∈ S with d_F ∉ q has x(d_F) = 0, and tilt_x(d_F) = W(d_F) + x(d_F) = W(d_F), as d_F is homogeneous.

**Checks.**

- *The cusp, p = 2.* For the marked cusp of 7.1, S = {((t³), t²)} works: the frame is homogeneous and W-orthogonal (3.5, 3.6's Checks), and depth 0 forces x(t) = 0, so tilt_x(t²) = 2 = W(t²).
- *Depth 0 is needed.* At x = −ε·ord_t, of depth 2ε, every nonzero homogeneous denominator d for (A, (t³)) is c·t^a with c ≠ 0 and a ≥ 2: d = d·C_0(1) lies in A, and a = 0 fails as C_0(t²) = t ∉ A. So x(d) = −a·ε < 0 and tilt_x(d) = a − a·ε < a = W(d). (The zero denominator has tilt_x(0) = W(0) = ⊥.) Off depth 0 the frames come from SR_k (6.2).

### 8.3 The finite frame cover, given SR_k

Prove: let k be perfect of prime characteristic p, and K of characteristic p, essentially of finite type over k. Given SR_k, every marked algebra has a valuation family with a finite cover (OAI26lib, G/MarkedAlgebra/Orbit.lean: exists_finite_frame_cover; `exists_valuationFamily_hasFiniteCover`).

*Needs:* 1.1, 1.4, 1.5, 3.3, 4.1, 4.2, 4.3, 4.4, 4.5, 4.6, 4.7, 5.1, 5.2, 5.3, 6.1, 6.2, 7.2, 7.3, 7.4, 8.1, 8.2; LocalFieldsRamificationPartII Layer 5 (its section *The graded ring of a valuation and Gauss valuations*).

Route:

1. *Alphabet.* Take S from 8.2. The letters are the shifts σ_(F,i) of the coordinates of F ∈ S by d_F^(2p) (4.2), with costs c_(F,i) = W(x_i) − W(d_F^(2p)), constant parameters. Each is graded of degree c_(F,i) (4.5), contracts W at c_(F,i) with equality (4.3, F being orthogonal for W), and is algebraic (4.2).
2. *Orbits.* For centred x use the costs c − depth(x). 4.7(a) with R = depth(x) ≥ 0, and tilt_x ≤ W on A, gives the uniform bound. 5.1(iii) then gives an orbit family m(x) of tilt_x. W is contracted at c ≥ c − depth(x) (4.1), so m(x) ≤ W on A (5.1(i)); m(x) lies between tilt_x and W on A, so it is trivial on k (1.1(c)). *Mark gap:* for f ∈ M, an attaining word is either empty, giving m(x)(f) = W(f) + x(f) ≤ W(f) − depth(x), or of degree at least 1, with weighted value at most W(f) − deg(w)·depth(x).
3. *Rigidity at depth 0.* Take F ∈ S with tilt_x(d_F) = W(d_F) (8.2); then m(x)(d_F) = W(d_F). The shifts of F contract m(x) at full cost, so at order one m(x)(x_i) ≥ m(x)(d_F^(2p)) + c_(F,i) = W(x_i), hence m(x)(x_i) = W(x_i). 4.4 makes F orthogonal for m(x). 3.3 makes the symbols of x_1, …, x_n in gr_(m(x)) K algebraically independent over k, and trdeg_k gr_W K ≤ n (clause (b) of the section *The graded ring of a valuation and Gauss valuations* of LocalFieldsRamificationPartII Layer 5). So m(x) = W (1.4).
4. *Refinement.* SR_k applies to the valuations m(x) over all centred x, the marks G, these letters and the costs c − depth(x). Contraction holds by 2. For the cutoff: a log valuation v with v ≥ m(x) on A and v = m(x) on G is trivial on k and ≤ W on G, hence on A (7.4), so 4.7(b) applies. SR_k gives a refining family g and a finite set Z of frames.
5. *A valuation family.* tilt_x ≤ m(x) ≤ g(x) on A. g(x) ≤ W on A by 7.4, as g(x) = m(x) ≤ W on G. At depth 0, W = m(x) ≤ g(x) ≤ W on A. The mark gap passes from m(x), since M ⊆ G.
6. *Formulas.* SR_k gives a formula for g(x)(f) in the entries (m, g), with the costs as parameters, which are differences of parameters of 7.2. By 5.2 the entries (m(x)(h), g(x)(h)) are tropical bound pairs in the entries (tilt_x, g(x)). Substitution (1.5(a)) gives 8.1(i).
7. *Frames.* Z covers the pairs (m(x), g(x)), and 5.3 carries the cover back to (tilt_x, g(x)).

**Checks.**

- *A line.* For k[t] with M = {t}, step 3 is visible directly: at depth 0, tilt_x = W on A. The tilt family of 8.1's Checks is a valuation family with a finite cover, as the theorem asserts.

### 8.4 Shared maxima and ideal values

Lists, shared maxima and ideal values of a valuation family g over a marked algebra are those of ResolutionInPositiveCharacteristicPartV §2.4 (OAI26lib, G/HomogeneousGenerators.lean: HomogeneousGenerators; G/ValuationFamily/Basic.lean: ValuationFamily.HasSharedMaximum, ValuationFamily.HasIdealValues, ValuationFamily.mark_shared):

- a *list* is a finite nonempty set b of nonzero homogeneous elements of A, with b(x) = max_(f ∈ b) x(f);
- b has a *shared maximum* when max_(f ∈ b) r_x(f) = b(x) for every centred x;
- g has *ideal values* when for every nonzero f ∈ A there are an integer N ≥ 1 and lists b, b′ with shared maxima such that N·r_x(f) = b(x) − b′(x) for every centred x.

That section proves that b(x) ≤ max_(f ∈ b) r_x(f) for every list, that the marks form a list with shared maximum −depth(x), that a list with a shared maximum has b(x) = 0 at depth 0, and that if for every nonzero f ∈ A the function x ↦ g(x)(f) has a common-maximum formula as in 8.1(i), the family has ideal values (ResolutionInPositiveCharacteristicPartV §2.4(b); OAI26lib, G/ValuationFamily/IdealValues.lean: hasIdealValues_of_commonMax).

*Needs:* 8.1; ResolutionInPositiveCharacteristicPartV §2.4.

**Checks.**

- *A line.* For the tilt family on k[t] and f of degree a, r_x(f) = −a·depth(x) = b(x) − b′(x) with N = 1, b = {t^a} and b′ = {1}. Both lists have shared maxima: r_x(t^a) = a·x(t) = b(x), and r_x(1) = 0 = b′(x).

### Examples

The tilt family on k[t], its cover by the frame (t, 1), and its residual values as differences of lists; the homogeneous frame of the cusp at depth 0.

### Dependencies

8.1 uses 7.2 and ResolutionInPositiveCharacteristicPartV §2.3. 8.2 uses 2.1, 3.1, 3.5, 3.6, 7.1–7.3, ResolutionInPositiveCharacteristic §3.3, ResolutionInPositiveCharacteristicPartV §1.3, DerivedDeRhamCohomology §0.28 (its clauses (a), (f) and (g)) and Tau Ceti's centres of valuations. The second Check of 8.2 uses 6.2. 8.3 uses 1.1, 1.4, 1.5, 3.3, 4.1–4.7, 5.1–5.3, 6.1, 6.2, 7.2–7.4, 8.1, 8.2 and clause (b) of the section *The graded ring of a valuation and Gauss valuations* of LocalFieldsRamificationPartII Layer 5. 8.4 uses 8.1 and ResolutionInPositiveCharacteristicPartV §2.4.

## Layer 9: Resolving centres and the graded affine theorem

The second named input turns a finite cover into a resolving centre, and the two inputs together give GAR_k.

### 9.1 The statement RC_k

Define: for a perfect field k and a prime p, *RC_k* is the statement of ResolutionInPositiveCharacteristicPartV §7.4, which that section proves. Let K be a field over k of characteristic p, essentially of finite type over k (k and K in one universe). If some valuation family over a marked algebra has a finite cover (8.1), the marked algebra has a resolving centre (7.1): A·span(S) ≠ 0 resolves the boundary A·span(M) over A for some finite set S of homogeneous elements of A (`ResolvingCentres`).

RC_k is a named statement, and this roadmap uses it only as a hypothesis: 9.2 is an implication, and nothing here asserts RC_k. ResolutionInPositiveCharacteristicPartV §7.4 proves it. OAI26lib proves it as the composite of three declarations (G/ValuationFamily/ScalarPresentation.lean: ValuationFamily.exists_anchored_presentation; G/Center/AmplePresentation.lean: AmplePresentation.exists_of_anchored; G/Center/Resolution.lean: AmplePresentation.resolves_boundary), applied in turn in G/AffineResolution.lean.

*Needs:* 7.1, 8.1; ResolutionInPositiveCharacteristicPartV §§1.2, 2.3 and 7.4.

**Checks.**

- *Unit boundary.* For a marked algebra with M = {1}, S = {1} is a resolving centre whether or not a cover exists, so these instances of RC_k hold outright.

### 9.2 The graded affine theorem

Prove: for every perfect field k of prime characteristic p, SR_k and RC_k imply GAR_k (ResolutionInPositiveCharacteristic §4.2). Let K be a field over k, J a finite set (k, K and J in one universe), A ⊆ K a finitely generated k-algebra with fraction field K, (P_d) an ℕ^J-grading of A (ResolutionInPositiveCharacteristic §4.1), and a a nonzero finite homogeneous span such that A is smooth off a (ResolutionInPositiveCharacteristic §3.3). Given SR_k and RC_k, some nonzero finite homogeneous span I resolves a over A (OAI26lib, G/AffineResolution.lean: affine_resolution). In the Lean file GAR_k is `GAR` and the theorem is `gar_of_simultaneousRefinement_of_resolvingCentres`.

*Needs:* 2.2, 2.3, 7.1, 8.3, 9.1; ResolutionInPositiveCharacteristic §§3.3, 4.1 and 4.2.

Route, given SR_k and RC_k:

1. *A weight.* 2.2(b) gives a weight W whose homogeneous elements of A are the elements of the P_d.
2. *A marked algebra.* a = A·span(m) with m its finitely many nonzero homogeneous generators, nonempty as a ≠ 0. 2.3 gives generators G ⊇ m ∪ {1}, and A, W, G and the marks m form a marked algebra with boundary a.
3. *The inputs.* K is a localisation of A, so it is essentially of finite type over k, and it has characteristic p. 8.3 gives a valuation family with a finite cover, and RC_k gives a finite set S of homogeneous elements of A with I = A·span(S) ≠ 0 resolving a.
4. *Homogeneity.* Each element of S lies in some P_d (2.2(b)), so I is a finite homogeneous span.

**Checks.**

- *J empty.* The grading is P_0 = A, the weight is trivial, every element of A is homogeneous, and the theorem is the affine case of resolution inside K (ResolutionInPositiveCharacteristic §4.2).
- *The cusp.* For A = k[t², t³] graded by degree and a = (t², t³), step 2 gives the marked cusp of 7.1, and I = a is a resolving span, as the conclusion requires.

### Examples

The cusp from grading to resolving span; the unit boundary.

### Dependencies

9.1 uses 7.1, 8.1 and ResolutionInPositiveCharacteristicPartV §§1.2, 2.3 and 7.4. 9.2 uses 2.2, 2.3, 7.1, 8.3, 9.1 and ResolutionInPositiveCharacteristic §§3.3, 4.1 and 4.2.

## Worked examples

**The cusp, end to end.** Let p = 2, A = k[t², t³] ⊆ k(t) graded by degree, and a = (t², t³).

- *Weight and marking.* 2.2 gives the degree weight. The marked algebra has G = {1, t², t³} and M = {t², t³}.
- *Centred valuations.* A centred x has x(t) ≤ 0 and depth(x) = −2·x(t).
- *A valuation family.* On A, tilt_x = (1 + x(t))·deg, a positive multiple of deg. So g(x) = tilt_x is a valuation family: the mark gap reads 2·x(t) = −depth(x) at t² and 3·x(t) ≤ −depth(x) at t³, and depth 0 forces x(t) = 0.
- *A finite cover.* The single frame ((t³), t²) is orthogonal for every positive multiple of deg (3.2, 3.5) and so is adapted to every (tilt_x, g(x)), and each x ↦ g(x)(f) is an entry. The family has a finite cover.
- *Ideal values.* No element of A has degree 1, so for f ∈ A of degree a the list {t^a} lies in A, and r_x(f) = a·x(t) is the difference of the lists {t^a} and {1} (8.4).
- *The resolving centre.* {t², t³} is a resolving centre (7.1), as RC_k promises for this cover, and I = a resolves a (9.2).

## Downstream consumers

- **ResolutionInPositiveCharacteristic** takes GAR_k as a named input. With 9.2, GAR_k holds wherever SR_k and RC_k do, and through it the log resolution statement of that roadmap reaches DivisorClassesOnSurfacesOverFiniteFields.
- **ResolutionInPositiveCharacteristicPartVII** proves the named statement (AC)_k of ResolutionInPositiveCharacteristicPartIII, from which that roadmap's §5.4 gives SR_k (6.2). It uses the sections on p-bases of rings, valuation p-bases and graded rings of valuations that this roadmap adds to DerivedDeRhamCohomology, DefectOfValuedFields and LocalFieldsRamificationPartII.

## Scope and ownership

This roadmap owns weights of multigradings and homogeneous generating sets; the uniqueness of a weight above negatively infinite degrees; countable cuts of 𝕍 and the realisation of valuation rings with countable value group by infinitesimal log valuations; adapted pairs with values in any linearly ordered abelian group; principal symbols of orthogonal tuples; homogeneous orthogonality and homogeneous denominators; the algebraicity of formal motions of any subalgebra that vanish in large orders on a p-basis; graded shifts and word bounds for graded letters; the name SR_k for the statement of ResolutionInPositiveCharacteristicPartIII §5.4; homogeneous frames off the boundary and the finite frame cover of a valuation family given SR_k; the name RC_k for the statement of ResolutionInPositiveCharacteristicPartV §7.4; and the implication from SR_k and RC_k to GAR_k.

Boundaries:

- **ResolutionInPositiveCharacteristic** owns spans, smoothness off a subspace, resolving, gradings and finite homogeneous spans, the statement GAR_k and its use for log resolution. The blow-up points inside K and the monomial ideals that its §3.3 uses are those of LocalUniformization §2.6 and SchemeAndStackFoundations §4.26.
- **ResolutionInPositiveCharacteristicPartIII** owns log valuations (its §1.1), the realisation of the valuation rings of a field of finite transcendence degree by infinitesimal log valuations (its §1.3), the substitution rule and the closure properties of tropical bound pairs with values in 𝕍 (its §1.5), orthogonal p-monomials (its §2.1), denominators of finite p-bases (its §2.2), log volume (its §2.4), formal motions with their shifts, contraction, cutoffs and algebraicity (its §3.1), shifts along a p-basis (its §3.2), contraction of shifts and volume bounds (its §3.3), words, orbit valuations, uniform orbits and their tropical bounds (its §3.4), agreement on independent symbols (its §3.6(ii)), frames carried back along uniform orbits (its §5.2), extension data and refinements (its §5.3), and the route of SR_k: its §5.4 proves the statement given its named statement (AC)_k, through symbol heights, chains of valuations, capped motions, the finite orthogonality test and rounds of refinement. Sections 1.1, 1.4, 1.5, 3.1, 3.2, 3.4, 4.1–4.4, 4.6, 5.1–5.3, 6.1 and 6.2 above cite those sections and state only what that roadmap does not: 1.1(b) and (c), the Frobenius rule of 4.1, 4.2(b) for every subalgebra A, the word rules of 4.6, the triviality on k of orbit valuations (5.1), the restriction of refinements (6.1), and adapted pairs with values in any group (3.2). 1.3 asks only for a countable value group, where its §1.3 assumes finite transcendence degree.
- **ResolutionInPositiveCharacteristicPartV** owns weights (its §1.1), marked algebras and resolving centres (its §1.2), centred valuations with depth, parameters and domination (its §1.3), tilts and the bound from generators (its §1.4), Cartier coefficients, Cartier frames, their orthogonality and adapted pairs with values in 𝕍 (its §2.1), tropical bound pairs and common-maximum formulas (its §2.2), valuation families, residual values and finite covers (its §2.3), lists, shared maxima and the theorem that common-maximum formulas give ideal values (its §2.4), and the resolving-centre statement with its route (its §7.4): presentations, ample centres and their blow-ups. Sections 1.5, 2.1, 3.1, 3.2, 7.1–7.4, 8.1, 8.4 and 9.1 above cite those sections and state only what that roadmap does not; 3.2 extends adapted pairs to any value group. The Cartier filtration by C_e-stable subspaces is used by ResolutionInPositiveCharacteristicPartV and by the route of SR_k, and by no statement here.
- **LocalFieldsRamificationPartII** owns the Abhyankar inequality (its §5.3); the graded ring of a valuation, its principal symbols, the graded inequality and Gauss valuations with a weight (the section *The graded ring of a valuation and Gauss valuations* of its Layer 5); and the independence of symbols, Gauss valuations on monoid algebras and transcendence degrees of graded rings under ring maps and coarsenings (its §5.7). The minimality of Gauss valuations compares with that of the monomial valuations of a regular local ring (LocalUniformization §1.2).
- **DerivedDeRhamCohomology** owns p-bases of fields (its §0.23) with their Jacobian criterion, lifts and identification with separating transcendence bases over a perfect field (the section *p-bases of fields: Jacobians, Hasse–Schmidt lifts and transcendence bases* of its Layer 0), and p-bases of rings: their definition, formal smoothness and the regularity criteria in the section *p-bases of local rings and regularity over a perfect field* of its Layer 0, and the further clauses of its §0.28. For fields they are Tau Ceti's `TauCeti.IsPBasis`, and they compare with the p-monomial operators and Frobenius bases of NashBlowups §§5.1–5.3 and with the perfect 𝔽_p-algebras of EnhancedDerivedSheaves §E1.6.
- **DefectOfValuedFields** owns valuation bases (its §0.3), the inseparable defect (its §2.5), valued function fields without transcendence defect (its §8.1), valuation p-bases and the criterion for their existence (the section *Valuation p-bases of function fields over a perfect field* of its Layer 8), valuation-independent p-monomials (its §2.7), and the comparison of transcendence defect with the graded ring (its §8.5). In height one a valuation p-basis is that of PadicDifferentialEquationsAndRigidCohomology §RD.0.48.
- **SaturationAndQuantifierElimination** owns saturation and Keisler's theorem (its §§0.1 and 0.4), the language of ordered groups (its §3.1), and the embedding of countable ordered groups into saturated divisible ones (its §3.5).
- **ValuationsOfOrderedFields** states in its §4.2 the sequence form of 1.2(b) for `Hyperreal`: an increasing and a decreasing sequence a_n < b_m have an element strictly between. 1.2(b) is the form for two countable sets, equivalent to it through running maxima and minima, and is obtained here from SaturationAndQuantifierElimination §3.5.
- **LocalUniformization** owns domination of local rings by valuation rings (its §0.1), which the domination statement of ResolutionInPositiveCharacteristicPartV §1.3 rests on through Mathlib `LocalSubring.exists_le_valuationSubring`, and **JetSchemesAndArcSpaces** owns Hasse–Schmidt derivations (its §0.2).
- **Mathlib** owns valuations, valuation subrings, the hyperreals, Hahn series and power series. **Tau Ceti** owns p-bases of fields, their coordinate derivations, the comparison of regular and formally smooth local algebras, centres of valuations on a subring, and the one-variable Gauss valuation `Valuation.gauss` with its maximality (at radius 1 over a valued field, the Gauss valuation of ClassicalAdicEtaleCohomology §5.3), which LocalFieldsRamificationPartII §5.7(b) extends to monoid algebras.
- LogVolumesOfLabelledMatricesAndTheirModels concerns a different notion of log volume. The log-volume change of 3.4 is a valuation of a Jacobian determinant of a change of p-basis.

## Exact supplier contracts

### From Mathlib

- `Valuation`, `ValuationSubring`, `ValuationSubring.valuation`, `IsFractionRing`, `WithZero.log`, `WithZero.exp`.
- `Hyperreal`, `Filter.Germ`, `hyperfilter`, `ArchimedeanClass.mk`.
- `HahnSeries`, `HahnSeries.orderTop`, `HahnSeries.leadingCoeff`, `OrderDual`, `Module.Free.exists_linearMap_injective_of_lift_rank_lt`, `Module.Free.exists_linearMap_injective_of_linearIndependent_of_lift_rank_le`, `Real.rank_rat_real`.
- `Subalgebra`, `Subalgebra.FG`, `Algebra.adjoin`, `Algebra.FiniteType`, `Algebra.EssFiniteType`, `Algebra.trdeg`, `IsNoetherianRing`, `MonoidWithZeroHom`, `AlgHom`, `iSupIndep`.
- `PowerSeries`, `PowerSeries.coeff`, `PowerSeries.constantCoeff`, `frobenius`, `RingHom.rangeRestrictFieldEquiv`, `PerfectField`, `CharP`, `ExpChar`, `LinearOrder`, `IsOrderedAddMonoid`, `Module`.
- `Algebra.FormallySmooth`, `IsLocalRing`, `Ideal.toCotangent`, for the notions of ResolutionInPositiveCharacteristic §3.3 restated in the Lean file.

### From Tau Ceti

- `TauCeti.IsPIndependent`, `TauCeti.IsPIndependent.ne_zero`, `TauCeti.pMonomial`, `TauCeti.IsPBasis`, `TauCeti.IsPBasis.fintypeBasis` (TauCeti/FieldTheory/Frobenius): p-independence and p-bases of a field over its subfield of p-th powers, and, for a finite p-basis, the basis of p-monomials indexed by the exponents with entries below p.
- `TauCeti.IsPBasis.coordDerivation` (TauCeti/RingTheory/Derivation/PBasis.lean): the derivations dual to a p-basis, through which 3.4 writes the Jacobian of a change of p-basis.
- `Valuation.centerIdeal` and `Valuation.isPrime_centerIdeal` (TauCeti/RingTheory/Valuation/Center.lean): for a valuation of K bounded by 1 on the image of a ring R, the ideal of the elements of R of value below 1, and its primality. 8.2 uses them for R = A and the multiplicative form of a centred valuation.

### From TauCetiRoadmap.ResolutionInPositiveCharacteristic

§3.3 (smoothness off a subspace, resolving a subspace, and over a perfect field the equivalence of regular and formally smooth for local algebras essentially of finite type); §4.1 (ℕ^J-gradings and finite homogeneous spans); §4.2 (the statement GAR_k). The Lean file restates the notions of §§3.1–3.3, 4.1 and 4.2 that GAR_k and RC_k need, as the Conventions list.

### From TauCetiRoadmap.ResolutionInPositiveCharacteristicPartV

- §1.1: weights of a k-subalgebra of K, homogeneous elements, and their first properties (leading parts, largest degree, products, components on A, W(f − lead f) < W(f)). Used in 2.1, which adds the API above, and through 2.1 everywhere.
- §1.2: marked algebras, the boundary and resolving centres, with A Noetherian and K essentially of finite type over k. Used in 7.1 and 9.1, and through 7.1 in Layers 8 and 9.
- §1.3: centred valuations, depth and parameters, with the zero valuation of depth 0, domination of local subalgebras for finite transcendence degree, and the criterion that depth(x) = 0 exactly when some mark has value 0 at x. Used in 7.2 and 8.2, and through 7.2 in Layer 8.
- §1.4: tilts with their ultrametric and gap properties, and the bound from generators (§1.4(d)). Used in 7.3 and 7.4.
- §2.1: Cartier coefficients of a finite p-basis of a field of characteristic p, Cartier frames of a k-subalgebra with fraction field K, orthogonal frames with the description of orthogonality by Cartier coefficients (§2.1(c)) and adapted pairs, with the denominator properties. Used in 3.1 and 3.2, and through them in Layers 4–8.
- §2.2: tropical bound pairs and common-maximum formulas with values in a linearly ordered ℚ-vector space, their induction principle and closure properties. Used in 1.5.
- §2.3: valuation families, residual values and finite covers, with the properties of residual values. Used in 8.1 and 9.1, and through 8.1 in 8.3.
- §2.4: lists, shared maxima, ideal values, and the theorem that common-maximum formulas give ideal values. Cited in 8.4.
- §7.4: the resolving-centre statement, named RC_k in 9.1 and used only as a hypothesis of 9.2.

### From TauCetiRoadmap.ResolutionInPositiveCharacteristicPartIII

- §1.1: log valuations with values in a linearly ordered abelian group, triviality on k and comparison on a subset; its (d), that log valuations equal on a k-subalgebra with fraction field K are equal on K, and its (c), that triviality on k passes from v to w when v ≤ w on a k-subalgebra. Used in 1.1 and 5.1.
- §1.3: for K of finite transcendence degree over k, every valuation ring O ⊇ k of K is {v ≤ 0} for a log valuation v of K with infinitesimal values in 𝕍, trivial on k. Compared in 1.3.
- §1.5: for tropical bound pairs with values in 𝕍, the substitution rule (its (d)), closure of common-maximum formulas under minima (its (c)), and the passage of tropical bound pairs to subsets and pullbacks. Used in 1.5, and through it in 5.2, 6.1 and 8.3.
- §2.1: orthogonal p-monomials of a finite family of K for a log valuation with values in any linearly ordered abelian group; for a p-basis, the form g(f) = max_e g(C_e(f)^p·x^e) (its (a)) and the invariance under p-th power multiples of the entries and under order-preserving homomorphisms of values (its (b)). Used in 3.2.
- §2.2: denominators for a k-subalgebra and a finite p-basis. Used in 3.1.
- §2.4: the log-volume change of two p-bases of the same length and volume bounds, with the cocycle rule (o), the bound from derivations (i), the coefficient bound (ii) and the equivalence of volume bound 0 with orthogonality (iii). Used in 3.4 and 4.4.
- §3.1: formal motions of a k-subalgebra, shifts, contraction at a cost, algebraic motions and cutoffs, with the Leibniz rule and the rule for shifts (its (a)), contraction at smaller costs and under order-preserving maps (its (b)), contraction tested on A (its (c)) and the passages of cutoffs (its (d)). Used in 4.1, and through it in Layers 4–6 and 8.
- §3.2: its (i), shifts by d^(2p) of the coordinates of a finite p-basis inside A with a nonzero denominator d, over a perfect k; its (iii) is compared with 4.2(b). Used in 4.2.
- §3.3: its (ii), contraction by shifts of an orthogonal p-basis, and its (iii), volume bounds from contracting shifts. Used in 4.3 and 4.4.
- §3.4: words, cost, degree and weighted values, with the bound by m under contraction (its (a)); orbit valuations and uniform orbits, with their comparison, contraction and uniqueness (its (i)), existence (its (ii)) and uniformity (its (iii)); and tropical bounds for uniform orbits (its (iv)). Used in 4.6, 5.1 and 5.2.
- §3.6: its (ii), agreement of comparable log valuations on independent symbols. Used in 1.4.
- §5.2: frames carried back along uniform orbits. Used in 5.3.
- §5.3: extension data and refinements, with self-refinement (its (a)) and triviality on k of refinements (its (b)). Used in 6.1.
- §5.4: the statement of simultaneous refinement, named SR_k in 6.2 and used only as a hypothesis of 8.3 and 9.2.

### From TauCetiRoadmap.LocalFieldsRamificationPartII

- §5.3: algebraic independence from valuation independence, and the Abhyankar inequality. Used in 1.3.
- *The graded ring of a valuation and Gauss valuations*, the section ResolutionInPositiveCharacteristicPartIII adds at the end of Layer 5: (a) the graded ring of a valuation of a commutative ring is a graded domain whose nonzero homogeneous elements are the principal symbols, and a graded k-algebra when the valuation is trivial on a field k; (b) elements whose symbols are algebraically independent over k are algebraically independent, so trdeg_k gr_v B ≤ trdeg_k B; (c) trdeg_k gr_v K = rr(Γ_v) + trdeg_k κ_v for a field K over k. 1.4 and 3.3 use (a), and 8.3 uses (b) for trdeg_k gr_W K ≤ trdeg_k K.
- §5.7, *graded rings of valuations*, a section at the end of Layer 5 that goes on from the section of the previous item. For a valuation of a commutative ring, support allowed: (a) initial forms; symbols are linearly independent over a trivially valued subfield k exactly when the elements are valuation independent; polynomials in elements with algebraically independent symbols take the least value of their monomials; for a field, gr_v K is graded over κ_v with lines as pieces, and symbols are algebraically independent over κ_v exactly when their values are ℤ-independent. (b) Gauss valuations on monoid algebras with unique sums, with their minimality, monotonicity and functoriality; for a domain graded by a monoid with an injective additive χ, the valuation by the least χ-degree, with multiplicative leading components and its minimality. (c) Transcendence degrees of graded rings under ring maps and coarsenings, and finiteness in the equality case. 2.2 uses the graded-domain clause of (b), with whose minimality 7.4 compares, and 3.3 uses (a) through DefectOfValuedFields §2.7.

### From TauCetiRoadmap.SaturationAndQuantifierElimination

- §0.4 (Keisler's theorem: ultraproducts along countably incomplete ultrafilters are ℵ₁-saturated for countable languages) and §3.1 (the language of ordered groups). Used in 1.2(a).
- §3.5, *countable ordered groups in saturated divisible groups*, a section at the end of Layer 3. For an ℵ₁-saturated nontrivial divisible ordered abelian group D: (i) countable sets L < U have an element strictly between them; (ii) every countable ordered abelian group embeds into D, extending any embedding of a subgroup; (iii) when D is the additive group of an ordered field, every countable ordered abelian group embeds into D with infinitesimal values. 1.2(b) and (c) are (i) and (iii) for D = 𝕍.

### From TauCetiRoadmap.DerivedDeRhamCohomology

- *p-bases of fields: Jacobians, Hasse–Schmidt lifts and transcendence bases*, the section ResolutionInPositiveCharacteristicPartIII adds at the end of Layer 0: its clause (c), that for K finitely generated over a perfect subfield k a finite family is a p-basis of K exactly when it is a separating transcendence basis of K/k, every p-basis having trdeg(K/k) members. 4.2 and the second Check of 6.2 use it.
- §0.28, *p-bases of rings*, a section at the end of Layer 0. It goes on from the p-independent, p-spanning and p-basis families of a ring in which p = 0, their Cartier coefficients and the regularity statements of the section *p-bases of local rings and regularity over a perfect field* of the same layer. Its clauses: (a) reducedness, localisation and the local test, p^r-bases, algebraic independence over perfect subfields, clearing denominators; (b) differentials, derivations and the Jacobian criterion; (c) Frobenius-twisted maps; (d) lifting along surjections whose kernel is killed by Frobenius, nilpotent or complete, and maps into power series; (e) relative formal smoothness; (f) p-degrees of field extensions, the separability criterion and the p-rank of a finitely generated extension; (g) derivations, finite p-bases and p-spanning families of local rings essentially of finite type over a perfect field. Over a field, (b) and (d) contain the Jacobian criterion and the lifts of the section of the previous item. 3.3 uses (a), 4.5 uses (a) and (d), and 8.2 uses (a), (f) and (g).

### From TauCetiRoadmap.DefectOfValuedFields

- §0.3: valuation bases and valuation independence. Used in 3.2.
- *Valuation p-bases of function fields over a perfect field*, the section ResolutionInPositiveCharacteristicPartIII adds at the end of Layer 8: valuation p-bases of a valued field of characteristic p, and, when [K : K^p] is finite, their existence exactly when K is inseparably defectless. 3.2 uses the notion.
- §2.7, *valuation p-bases*, a section at the end of Layer 2: (a) valuation-independent p-monomials exactly when the principal symbols are p-independent in gr_v K; (b) the standard p-independent family from a basis of Γ/pΓ and units whose residues are a p-basis of κ; (c) a valuation p-basis, when one exists, with entries in any subring with fraction field K; (d) composites. 3.3 uses (a).
- §8.5, *transcendence defect and the graded ring*, a section at the end of Layer 8: a field of finite transcendence degree over a trivially valued k is without transcendence defect exactly when trdeg_k gr_v F = trdeg_k F. No section above needs it; it relates the transcendence defect of §8.1 to the graded ring of a valuation.

### From TauCetiRoadmap.JetSchemesAndArcSpaces

§0.2: Hasse–Schmidt derivations, and the description of those of infinite order as algebra maps into power series with constant term the identity.

## References

- **OAI26lib.** OpenAI, the formal library of the repository openai/math, folder lean/OAI, at commit 25d68c0 (the update of December 19, 2026), Apache-2.0. Machine-written and not refereed; consulted as text for definitions, statements and proof routes, with nothing built or run. Modules are cited by the short names of the Conventions, with declaration names.
- **Tei03.** B. Teissier, *Valuations, deformations, and toric geometry*, arXiv:math/0303200v1, 2003: §2.3 (the graded ring of a valuation) and Proposition 3.5 (its transcendence degree), for LocalFieldsRamificationPartII §5.7(a) and (c).
