# Roadmap: resolution in positive characteristic, part III

**Summary.** The end goals this roadmap serves are two theorems that DivisorClassesOnSurfacesOverFiniteFields states given named inputs: for smooth projective schemes of dimension at most two over a finite field, line-bundle classes span the Frobenius-fixed part of ℓ-adic H²(1); and for abelian varieties over global function fields, the Tate–Shafarevich group is finite and the rank and leading-coefficient formula holds. The second takes as an input the log resolution statement of ResolutionInPositiveCharacteristic, which that roadmap reduces to a graded affine statement; ResolutionInPositiveCharacteristicPartII derives the graded affine statement from two named inputs, and this roadmap proves the first of them, simultaneous refinement.

Valuations are written as *log valuations*, the negatives of Krull valuations, here trivial on a field k and with values in Mathlib's hyperreal field ℝ* unless a statement allows any value group. A log valuation of a field K over k is *Abhyankar* when the transcendence degree of its graded ring over k equals trdeg(K/k). In the first three headline theorems, k is perfect of characteristic p > 0, A ⊆ K is a finitely generated k-subalgebra with fraction field K, and n = trdeg(K/k). The first two hold given one named statement of this roadmap, *Abhyankar equality from the coarsening*, which is defined here and never asserted; its route begins in ResolutionInPositiveCharacteristicPartIV, and ResolutionInPositiveCharacteristicPartVII proves it.

- **Simultaneous refinement.** Let log valuations v_x of K, trivial on k, be indexed by any set X, let finitely many algebraic Hasse–Schmidt motions σ_i of A contract every v_x at costs c_(x,i) and have cutoffs, and fix a finite set M ⊆ A of marks. Then there are log valuations g_x such that:
  - g_x ≥ v_x on A, and g_x = v_x on M;
  - every σ_i contracts g_x at the same costs;
  - the values of g_x are common-maximum formulas in the costs and the values of v and g;
  - one finite set of Cartier frames of A contains, for every x, a frame orthogonal for g_x whose denominator has the same value at v_x and at g_x.
- **The finite orthogonality test.** For every finite M ⊆ K there are finitely many capped motions and finitely many Cartier frames of A such that every log valuation trivial on k that those motions contract at their costs has one of those frames as an orthogonal p-basis.
- **Abhyankar valuations are those with an orthogonal p-basis.** A log valuation of K trivial on k, with values in any linearly ordered abelian group, is Abhyankar exactly when some p-basis of K has valuation-orthogonal p-monomials. Such a p-basis can then be found in A, with n elements.
- **Ultralimits.** Log valuations of a field essentially of finite type over k have ultralimits along every ultrafilter, and every comparison of piecewise-linear expressions in their values transfers to the limit.

Five suppliers carry it:

- LocalFieldsRamificationPartII: the Abhyankar inequality, and graded rings of valuations with Gauss valuations of a given weight;
- DerivedDeRhamCohomology and Tau Ceti: p-bases of fields, their Jacobians, Hasse–Schmidt lifts and transcendence bases;
- DefectOfValuedFields: function fields without transcendence defect and their valuation p-bases;
- JetSchemesAndArcSpaces: the Hasse–Schmidt derivations that formal motions are;
- ResolutionInPositiveCharacteristicPartV: domination by valuations with infinitesimal values, Cartier frames, and tropical bound pairs.

## How to read the build

- **Layer 1** fixes log valuations with values in ℝ*. It covers their graded rings and the Abhyankar condition, the realisation of valuation rings by infinitesimal values, the scales α_R and β_R of ℝ*, piecewise-linear formulas and their place among common-maximum formulas, and ultralimits.
- **Layer 2** covers orthogonal p-monomials, denominators and their existence for the Cartier frames of ResolutionInPositiveCharacteristicPartV, the criterion "Abhyankar ⇔ orthogonal p-basis", and log volume.
- **Layer 3** covers formal motions with costs: shifts along a p-basis, their contraction, words and orbit valuations, the symbol height, and chains of valuations.
- **Layer 4** covers capped motions, the named statement, the rank induction that turns it into "contracted by every capped motion ⇒ Abhyankar", and the finite orthogonality test.
- **Layer 5** covers uniform cutoffs and adjusted costs, frames carried back along orbits, and the refinement theorem.

The characteristic enters only in Layers 2 and 4, in 3.2–3.3, and in 5.2 and 5.4 (Conventions).

## Conventions

- **Fields, algebras and universes.**
  - k is a field and K a field over k.
  - A ⊆ K is a k-subalgebra. Where a statement says so, A is finitely generated over k with fraction field K (Mathlib `Algebra.FiniteType`, `IsFractionRing`).
  - n = trdeg(K/k) (Mathlib `Algebra.trdeg`). It is finite whenever A is finitely generated with fraction field K.
  - "k of characteristic p > 0" means that `ringChar k` is a prime p. Then K has characteristic p.
  - Fields, algebras, letter sets and index sets lie in one universe where a statement quantifies over them: F, S and R in 3.6(i); k and K in 4.1, 4.2, 4.3(iii) and 4.4; k, K, the letter set ι and the index set X in 5.1, 5.3 and 5.4.
- **The value field.** 𝕍 is Mathlib's ℝ* (`Hyperreal`), the germs of real sequences along the nonprincipal ultrafilter `Filter.hyperfilter` on ℕ. It is an ordered field containing ℝ, and [x_m] ≤ [y_m] holds exactly when x_m ≤ y_m for all m in a member of the ultrafilter.
  - a ∈ 𝕍 is *infinitesimal* when |a| < r for every real r > 0.
  - ε is Mathlib `Hyperreal.epsilon`, a positive infinitesimal.
- **Log valuations.** Let Γ be a linearly ordered abelian group. A *log valuation* of a commutative ring B with values in Γ is a map v : B → Γ ∪ {−∞} with v(0) = −∞, v(1) = 0, v(xy) = v(x) + v(y) and v(x + y) ≤ max(v(x), v(y)).
  - Its carrier is a Mathlib `Valuation` with values in `WithZero` (`Multiplicative` Γ), read additively. Mathlib's multiplicative valuations already have the log order, in which larger values go with larger elements.
  - A Krull valuation written additively, with min, is −v.
  - Witness: ord_t on k(t) is not a log valuation. At x = 1 and y = t − 1 it gives ord_t(x + y) = 1 > 0 = max(ord_t(x), ord_t(y)). Its negative −ord_t is a log valuation, with −ord_t(t) = −1.
- **Costs.** A cost c ∈ Γ is the log radius of the formal variable T. Contraction at a larger cost is the stronger condition.
  - Witness: on k(t) with m = −ord_t, the Taylor shift f(t) ↦ f(t + T) contracts m exactly at the costs c ≤ −1.
  - The shift f(t) ↦ f(t + t·T) contracts m exactly at the costs c ≤ 0.
- **Statuses.** Each section carries a status.
  - *T1*: the route is complete.
  - *T2*: the statement is exact and its route is an outline, some of whose steps are taken by statement from OAI26lib.
  - "Given (AC)": the route is complete given the named statement of 4.2.
- **Where the characteristic and perfectness enter.**
  - *Assumed.* Perfectness of k and a prime `ringChar k` are hypotheses of 2.2(i), 2.3, 3.2, 4.1(o)–(ii), 4.2, 4.3(iii), 4.4 and 5.4. A prime characteristic p of K is assumed in 2.1, 2.2 (its definitions and (ii)), 2.4, 3.3 and 5.2, with p = char k in 2.2 and 5.2. Layer 1, 3.1, 3.4–3.6, the definition of capped motions in 4.1, 4.3(i)–(ii), 5.1 and 5.3 assume nothing on the characteristic.
  - *In the Checks and Examples.* Wherever a Check or an Example takes a p-basis or a Cartier frame, k is perfect of characteristic p unless it says otherwise. On the line this is needed: (t) is a p-basis of k(t) exactly when k is perfect, since [k(t) : k(t)^p] = p·[k : k^p].
  - *Used.*
    - Cartier coefficients exist only in characteristic p (2.1).
    - A frame has n elements because, over the perfect k, a p-basis of K is a separating transcendence basis (clause (c) of DerivedDeRhamCohomology §0.27).
    - Denominators exist because k = k^p (2.2).
    - Shifts are k-linear because k is perfect (3.2).
    - Contraction is tested on an orthogonal p-basis through σ(a^p) = σ(a)^p (3.3).
    - Log volume uses the derivations dual to a p-basis (2.4).
    - The finite tests run the Cartier recurrence (4.1).
    - Abhyankar valuations are those with an orthogonal p-basis over a perfect k (2.3).
  - *Not used.* The refinement scheme itself (3.4–3.6, 5.1) uses no characteristic. It meets p only through the orthogonality test (4.4), the frames (2.2, 5.2) and the shift caps (4.1(ii)).
  - *No dimension bound.* No section bounds the dimension. Four inductions are used: the rounds against the symbol height, bounded by n (3.5, 5.4); the rational rank (4.3); the chain length (3.6); and the words in a determinant expansion (5.2).
- **Three sections of suppliers.** Three general statements this roadmap needs are sections of its suppliers, listed under *Exact supplier contracts* (below):
  - *the graded ring of a valuation and Gauss valuations*, LocalFieldsRamificationPartII §5.7, in its Layer 5;
  - *p-bases of fields: Jacobians, Hasse–Schmidt lifts and transcendence bases*, DerivedDeRhamCohomology §0.27, in its Layer 0;
  - *valuation p-bases of function fields over a perfect field*, DefectOfValuedFields §8.5, in its Layer 8.

  The section of DerivedDeRhamCohomology Layer 0 on p-bases of local rings and regularity over a perfect field is a different section, cited by its title.
- **Formal statements.** The companion Lean file states, in the namespace `TauCetiRoadmap.ResolutionInPositiveCharacteristicPartIII`, the headline theorems 1.6, 2.3, 4.4 and 5.4, with the definitions they need.
  - A log valuation with values in Γ is read there multiplicatively, as a Mathlib `Valuation` with values in `WithZero (Multiplicative Γ)`, written `Γᵐ⁰`: the log value of a nonzero f is `WithZero.log` of its valuation, sums of log values are products, and −∞ is 0. A statement for log valuations with values in any linearly ordered abelian group is stated for Mathlib valuations with values in any linearly ordered commutative group with zero, which is the same generality.
  - The Abhyankar condition is stated through 1.2(d), without constructing the graded ring.
  - Because a roadmap file cannot import another, the Cartier coefficients, Cartier frames with their orthogonality and adapted pairs, and the tropical bound pairs of ResolutionInPositiveCharacteristicPartV §§2.1–2.2 are restated there under their names in this roadmap.
- **Reading the library.** OAI26lib is the formal library of the repository openai/math at commit 25d68c0. Module paths are under lean/OAI, with these short names:
  - S = AlgebraicGeometry/Resolution/Simultaneous;
  - LV = RingTheory/LogValuation, FR = RingTheory/Frobenius and VF = RingTheory/ValueField.

  The library is machine-written and unrefereed. It was read as text, and nothing in it was built. Its value field is its own fixed ultrapower of ℝ along `Filter.hyperfilter` on ℕ, which is Mathlib's ℝ* with the same order. Locators name a file and its declarations.

## Layer 1: Log valuations with values in the hyperreals

This layer fixes the values: log valuations, their graded rings, the realisation of valuation rings in ℝ*, the scales of ℝ*, piecewise-linear formulas, and ultralimits. Nothing in it uses the characteristic.

### 1.1 Log valuations

Let B be a commutative ring and Γ a linearly ordered abelian group. Log valuations are those of the Conventions.

- The *value* of v at x is value_v(x) = v(x) if v(x) ≠ −∞, and 0 otherwise (`value`).
- v is *trivial on* a subfield k ⊆ B when v(c) = 0 for every nonzero c ∈ k.
- For a subset A ⊆ B, *v ≤ w on A* means v(x) ≤ w(x) for every x ∈ A.
- For an order-preserving additive map φ : Γ → Δ, the composite φ∘v (with φ(−∞) = −∞) is a log valuation. It is a *coarsening* of v when φ is not injective.

(OAI26lib, LV/Basic.lean: LogValuation, value, Trivial, map; LV/Subalgebra.lean: LeOn; LV/Residue.lean: ring.)

Mathlib gives (a) and (b), read through the carrier of the Conventions:

- (a) On a field K, v(x) = −∞ only at x = 0 (`Valuation.zero_iff`), and O_v = {x : v(x) ≤ 0} is a valuation ring of K (`Valuation.valuationSubring`, `Valuation.mem_valuationSubring_iff`). Its maximal ideal is {v < 0} (`Valuation.mem_maximalIdeal_iff`).
- (b) Every valuation subring O of K is O_v for some log valuation v, namely its own valuation in the log convention (`ValuationSubring.valuation`, `ValuationSubring.valuationSubring_valuation`). That valuation takes values in Mathlib's `ValuationSubring.ValueGroup` of O, a linearly ordered commutative group with zero; here Γ is its group of units, read additively.

Prove:

- (c) If v ≤ w on a k-subalgebra A of a field K, and v is trivial on k, then w is trivial on k.
- (d) If A ⊆ K has fraction field K and v = w on A, then v = w on K.

*Needs:* Mathlib `Valuation`, `Valuation.zero_iff`, `Valuation.valuationSubring`, `Valuation.mem_valuationSubring_iff`, `Valuation.mem_maximalIdeal_iff`, `ValuationSubring`, `ValuationSubring.valuation`, `ValuationSubring.valuationSubring_valuation`, `IsFractionRing`.

*API.*
- value_v(xy) = value_v(x) + value_v(y) when v(x), v(y) ≠ −∞. On a field, value_v(x/y) = value_v(x) − value_v(y) for x, y ≠ 0.
- value_(φ∘v)(x) = φ(value_v(x)).
- v ≤ w on A is reflexive and transitive, and it passes to coarsenings: φ∘v ≤ φ∘w on A.
- Integers have value ≤ 0: v(m·1) ≤ 0 for m ∈ ℤ.

Route:

1. *(c)* For c ∈ k nonzero, 0 = v(c) ≤ w(c) and 0 = v(c⁻¹) ≤ w(c⁻¹) = −w(c).
2. *(d)* v(a/b) = v(a) − v(b) for a, b ∈ A, b ≠ 0.

**Checks.**

- *The convention.* −ord_t on k(t) has value −1 at t and 0 at 1 + t, consistent with max(0, −1) = 0. The min-convention ord_t fails the axiom at (1, t − 1), as in the Conventions.
- *Coarsening.* For the lexicographic valuation of k(s, t) with values (−1, 0) at s and (0, −1) at t in ℤ², the projection to the first coordinate is a coarsening. It is a log valuation whose valuation ring is k(t)[s]_(s), the localisation of k(t)[s] at the prime ideal (s), strictly larger than O_v, since 1/t lies in it and not in O_v.

*Status:* definitions T1; (c), (d) T1.

### 1.2 The graded ring and Abhyankar valuations

Let k be a field, B a commutative k-algebra and v a log valuation of B trivial on k. The graded ring gr_v B, the initial forms in_γ(x), the principal symbols sym(x) and the inequality trdeg_k gr_v B ≤ trdeg_k B are those of LocalFieldsRamificationPartII §5.7, *the graded ring of a valuation and Gauss valuations*, read in the log convention through the carrier of the Conventions:

- gr_v B = ⊕_γ {v ≤ γ}/{v < γ}, a graded k-algebra and a domain;
- in_γ(x) is the class of x in degree γ, for v(x) ≤ γ;
- sym(x) = in_(v(x))(x), and sym(x) = 0 when v(x) = −∞.

v is *Abhyankar* (`IsAbhyankar`) when trdeg_k gr_v B = trdeg_k B in ℕ ∪ {∞}. (OAI26lib, LV/AssociatedGraded.lean: AssociatedGraded, initialForm, principalSymbol; LV/Abhyankar.lean: IsAbhyankar, enatTrdeg_graded_le.)

Prove, for a field K over k with n = trdeg(K/k) finite and a log valuation v of K trivial on k:

- (a) v is Abhyankar exactly when the extension (K, O_v)/(k, trivial) is without transcendence defect (DefectOfValuedFields §8.1): rr(Γ_v) + trdeg_k(κ_v) = n.
- (b) If v is Abhyankar and φ is an order-preserving additive map, then φ∘v is Abhyankar. If φ is injective on the value group of v, then v is Abhyankar exactly when φ∘v is.
- (c) The valuation that is 0 on K^× is Abhyankar.

And, for every commutative k-algebra B and every log valuation v of B trivial on k:

- (d) *Independent symbols.* Elements x_1, …, x_r ∈ B with v(x_i) ≠ −∞ have algebraically independent principal symbols over k (`HasIndependentSymbols`) exactly when v(x^α) ≤ v(P(x)) for every nonzero P ∈ k[X_1, …, X_r] and every exponent α in the support of P. So trdeg_k gr_v B is the supremum in ℕ ∪ {∞} of the r for which such x_1, …, x_r exist (`symbolTrdeg`), and v is Abhyankar exactly when that supremum is trdeg_k B.

*Needs:* §1.1; LocalFieldsRamificationPartII §5.7; DefectOfValuedFields §8.1; Mathlib `Algebra.trdeg`, `MvPolynomial.aeval`, `Cardinal.toENat`.

*API.*
- sym(xy) = sym(x)·sym(y).
- sym(x + y) = sym(x) + sym(y) when v(x) = v(y) = v(x + y).
- sym(x) = sym(y), for x, y with v(x) ≠ −∞ and v(y) ≠ −∞, exactly when v(x − y) < v(x).

Route:

1. *(a)* Clause (c) of LocalFieldsRamificationPartII §5.7 gives trdeg_k gr_v K = rr(Γ_v) + trdeg_k κ_v.
2. *(b)* Clause (d) there: coarsening does not lower trdeg_k gr, and the inequality of clause (b) caps it at n. An injective φ identifies the graded rings up to regrading.
3. *(c)* gr_v K = K, in degree 0.
4. *(d), the criterion.* For P = Σ_α c_α·X^α, P(sym(x)) = Σ_α c_α·sym(x^α) by clause (a) of LocalFieldsRamificationPartII §5.7, and its component of degree γ is in_γ of the sum of the c_α·x^α with v(x^α) = γ, since v is trivial on k. So P(sym(x)) = 0 exactly when every such partial sum has value below its degree, and then v(P(x)) is below the largest v(x^α) on the support of P. Conversely, if the symbols are independent, the part of P of largest degree γ has a nonzero image, hence value γ, and the rest of P has value below γ, so v(P(x)) = γ.
5. *(d), the supremum.* gr_v B is a domain generated over k by its homogeneous elements, which are the symbols (clause (a) there), so a transcendence basis of it over k can be chosen among symbols.

**Checks.**

- *A curve.* For K = k(t) and v = −ord_t, gr_v K = k[τ, τ⁻¹] with τ = sym(t) in degree −1. Its transcendence degree 1 equals trdeg(K/k), so v is Abhyankar.
- *A valuation that is not Abhyankar.* Let K = k(s, t), and let φ = t + a₂t² + … ∈ k[[t]] be transcendental over k(t). Let v(f) = −ord_t f(φ, t). Then v has value group ℤ and residue field k, and gr_v K = k[τ, τ⁻¹]. Its transcendence degree is 1 < 2, so v is not Abhyankar.
- *The trivial valuation* is Abhyankar, since gr_v K = K.
- *Independent symbols must be tested on every polynomial.* For the valuation v of the second Check, x = (s, t) has v(s) = v(t) = −1, but P = X_1 − X_2 gives v(s − t) ≤ −2 < −1 = v(s): the symbols of s and t coincide. For K = k(t), v = −ord_t and x = (t), every nonzero P = Σ a_i·X^i has v(P(t)) = −min{i : a_i ≠ 0} = max_i v(t^i) over its support, so sym(t) is transcendental.
- *The value −∞ is excluded.* The family x = (0) satisfies v(x^α) ≤ v(P(x)) for every nonzero P: x^α is 0 for α ≠ 0, and for α = 0 both sides are v(1) = v(c_0) = 0. But its symbol is 0, and the condition v(x_i) ≠ −∞ excludes it.

*Status:* definitions T1, with LocalFieldsRamificationPartII §5.7; (d) T1 from its clause (a).

### 1.3 Infinitesimal realisation of valuation rings

Prove: let k ⊆ K be fields with n = trdeg(K/k) finite, and O ⊆ K a valuation ring containing k. There is a log valuation v : K → 𝕍, trivial on k, with O_v = O and whose values at nonzero elements are infinitesimal.

This is the case R = O of the domination theorem, clause (c) of ResolutionInPositiveCharacteristicPartV §1.3, which states and proves it for every local k-subalgebra R of K; this section derives the case. (OAI26lib, LV/Center.lean: exists_infinitesimal_of_subring, exists_infinitesimal_with_center; VF/Ultrapower.lean: UltrapowerSpec.)

*Needs:* §1.1; ResolutionInPositiveCharacteristicPartV §1.3; Mathlib `ValuationSubring`.

Route:

1. *Domination.* O is a local k-subalgebra of K. Clause (c) of ResolutionInPositiveCharacteristicPartV §1.3 for R = O gives a log valuation v : K → 𝕍 whose values at nonzero elements are infinitesimal, with v ≤ 0 on O and f⁻¹ ∈ O whenever f ∈ O and v(f) = 0. For a field K over k, as in 1.6, it is applied to the image of k in K, which has the same transcendence degree.
2. *Trivial on k.* For c ∈ k nonzero, c and c⁻¹ lie in O, so v(c) ≤ 0 and −v(c) = v(c⁻¹) ≤ 0.
3. *O_v = O.* O ⊆ O_v, since v ≤ 0 on O. If some f ∈ O_v lay outside O, then f ≠ 0 and f⁻¹ ∈ O, as O is a valuation ring. So 0 ≤ −v(f) = v(f⁻¹) ≤ 0, and the second condition, applied to f⁻¹, puts f in O: a contradiction.

ResolutionInPositiveCharacteristicPartV builds v from Mathlib's Hahn embedding of the value group of a valuation ring dominating R, whose rational rank is at most n by LocalFieldsRamificationPartII §5.3. The embedding of that countable group into the infinitesimals of ℝ* also follows from the ℵ₁-saturation of ℝ* (SaturationAndQuantifierElimination §0.4) and the completeness of the theory of divisible ordered abelian groups (SaturationAndQuantifierElimination §3.2). The Hahn route needs neither.

**Checks.**

- *Domination carries the equality.* The valuation 0 on K^× is ≤ 0 on every O, but for K = k(t) and O = k[t]_(t) its ring is K ≠ O. It fails the second condition of domination at f = t, which has value 0 while t⁻¹ ∉ O. So the step O_v ⊆ O uses that condition.
- *A curve.* For K = k(t) and O = k[t]_(t), v = −ε·ord_t realises O. Its values are infinitesimal.
- *Rank two needs two infinitesimal scales.* Take K = k(s, t) and the lexicographic valuation ring O with Krull values (1, 0) at s and (0, 1) at t.
  - One realisation is v(s) = −ε and v(t) = −ε².
  - Every s/t^m lies in O, and indeed v(s/t^m) = −ε + m·ε² < 0.
  - No order embedding of lexicographic ℤ² lands in the Archimedean group ℝ·ε.
- *The trivial ring.* For O = K, v = 0 on K^×. Its graded ring is K in degree 0, and v is Abhyankar (1.2(c)). Only this Check uses 1.2; the statement and the route of 1.3 do not.

*Status:* T1.

### 1.4 Scales

For R ∈ 𝕍 let:

- O(R) = {x : |x| ≤ m·|R| for some m ∈ ℕ};
- o(R) = {x : m·|x| < |R| for all m ∈ ℕ} ∪ {0}.

Both are {0} for R = 0. Make ℝ* an ℝ-vector space through the inclusion ℝ ⊆ ℝ* (Mathlib `Hyperreal.coeRingHom`); multiplication by a nonnegative real is then monotone. For R ≠ 0, O(R) and o(R) are Mathlib's ℝ-submodules `FiniteArchimedeanClass.closedBall` and `FiniteArchimedeanClass.ball` at the finite Archimedean class of R (`FiniteArchimedeanClass.mk`), which exists because R ≠ 0. The Lean file writes O(R) as `bigO`.

- O(R) is an ℝ-subspace. Fix an ℝ-linear complement C of O(R), which exists by Mathlib `Submodule.exists_isCompl`, and let α_R : 𝕍 → 𝕍 be the projection onto C along O(R) (`aboveScale`). α_R, s_R and β_R depend on C, and every statement about them below holds for each choice of C.
- For R ≠ 0, let s_R(x) be the standard part of (x − α_R(x))/R, which is a bounded element (Mathlib `ArchimedeanClass.stdPart`). Let s_0 = 0 (`scaleCoefficient`).
- Put β_R(x) = α_R(x) + s_R(x)·R (`atScale`).

(OAI26lib, VF/Scale.lean: BigO, SmallO, aboveScale (α_R), scaleCoefficient (s_R), atScale (β_R).)

Prove:

- (a) α_R and β_R are ℝ-linear, order-preserving and idempotent.
- (b) α_R(x) = 0 iff x ∈ O(R), and β_R(x) = 0 iff x ∈ o(R).
- (c) x − β_R(x) ∈ o(R), α_R∘β_R = α_R, and β_R(R) = R.
- (d) For R > 0:
  - α_R(x) ≤ α_R(y) iff x ≤ y + m·R for some m ∈ ℕ;
  - β_R(x) < β_R(y) iff x + q·R < y for some rational q > 0.

So α_R∘v is a coarsening of a log valuation v that forgets O(R), and β_R∘v one that forgets o(R).

*Needs:* §1.1; Mathlib `Hyperreal.coeRingHom`, `FiniteArchimedeanClass.closedBall`, `FiniteArchimedeanClass.ball`, `FiniteArchimedeanClass.mk`, `ArchimedeanClass.stdPart`, `Submodule.exists_isCompl`, `Submodule.projectionOnto`.

*API.*
- β_R(q·R) = q·R for q ∈ ℝ, and α_R(R) = 0.
- O(R) ⊇ o(R) are convex subgroups of 𝕍. For every ordered field, ValuationsOfOrderedFields §2.3(b) identifies them with the closed and open balls of the natural valuation at the Archimedean class of R, and, for a field containing ℝ as an ordered subfield, with the same Mathlib submodules; this section is compared with it. The coarsenings α_R∘v and β_R∘v are, up to the chosen splittings, the coarsenings by these convex subgroups of LocalFieldsRamificationPartII §§5.1–5.2, with which they are compared. The splittings are this section's choice.

Route:

1. *Order of α_R.* O(R) is convex and closed under real multiples. If x ≥ 0 and α_R(x) < 0, then 0 ≤ x ≤ x − α_R(x) ∈ O(R). So x ∈ O(R) and α_R(x) = 0, a contradiction.
2. *Order of β_R.* The same argument works with o(R), because x − β_R(x) ∈ o(R): s_R reads the real coefficient of x − α_R(x) at R.
3. *(d), forward directions.* The comparisons follow from α_R(R) = 0, β_R(q·R) = q·R and monotonicity.
4. *(d), the converse for β.* If α_R(x) < α_R(y), then y − x ∉ O(R) and y − x > 0, so x + R < y. Otherwise α_R(x) = α_R(y) and s_R(x) < s_R(y). Then y − x is (s_R(y) − s_R(x))·R plus an element of o(R), so any rational q with 0 < q < s_R(y) − s_R(x) has x + q·R < y.

**Checks.**

- *Values do not depend on the complement where they are determined.* At R = ε, β_ε(3ε + ε²) = 3ε and β_ε(ε²) = 0, whatever complement is chosen. Both arguments lie in O(ε), so α_ε vanishes on them, and s_ε reads 3 and 0.
- *A scale below.* At R = ε², ε ∉ O(ε²). Since ε > 0, α_(ε²)(ε) > 0. Consistently with (d), there is no m with ε ≤ m·ε².
- *Convexity carries the order.* A projection along a subspace that is not convex fails (a). Projecting along the line ℝ·(1 + ε) onto a complement containing ε sends 1 > 0 to −ε < 0.

*Status:* T1.

### 1.5 Piecewise-linear and common-maximum formulas

Let X be a set, s ⊆ X, and P a set of functions X → 𝕍 (the *parameters*).

- *PL functions.* The PL functions in P on s form the least set of functions X → 𝕍 with four properties. It contains 0 and P. It is closed under pointwise sums, maxima and rational multiples. It contains every g that agrees on s with one of its members. Each PL function uses finitely many members of P (`IsPL`).
- *Value functions.* On the set of log valuations K → 𝕍, P_K is the set of the maps v ↦ value_v(f), f ∈ K (`valueFunctions`).
- *Tropical bound pairs.* Fix also entry pairs (m_h, g_h)_(h ∈ H) of functions X → 𝕍. The tropical bound pairs TB on s, and the functions f with a *common-maximum formula* (those with TB(f, f)), are those of ResolutionInPositiveCharacteristicPartV §2.2, taken with values in 𝕍 and with Y = s. TB is the least relation on pairs of functions X → 𝕍 that contains (0, 0), (q, q) for q ∈ P and every (m_h, g_h), and is closed under sums and maxima of pairs, under multiplication by rationals r ≥ 0, under (f, f) ↦ (−f, −f) on coincident pairs, and under *weakening* from (f, f′) to (h, h′) whenever h ≤ f and f′ ≤ h′ on s. That roadmap takes values in any linearly ordered ℚ-vector space, and the ordered field 𝕍 is one. The Lean file restates the relation as `TropicalBound`.
- For families m_x, g_x (x ∈ X) of log valuations of K and a subalgebra A, the *entries of (m, g) on A* are the pairs (x ↦ value_(m_x)(h), x ↦ value_(g_x)(h)), h ∈ A (`entries`).

(OAI26lib, S/PiecewiseLinear.lean: PiecewiseLinear; S/CommonMax.lean: TropicalBounds, CommonMax, rebase; S/FieldValues.lean: valuationFunctions, piecewiseLinear_of_valueOn, PiecewiseLinear.valuationFunctions_map.)

Prove:

- (a) Let c be PL in P_K on all log valuations K → 𝕍, and φ : 𝕍 → 𝕍 order-preserving and additive. Then c(φ∘v) = φ(c(v)).
- (b) Let A ⊆ K have fraction field K, and let v_x be log valuations of K. If every x ↦ value_(v_x)(a), a ∈ A, is PL in P on s, then so is every x ↦ value_(v_x)(f), f ∈ K.
- (c) PL functions in P are common-maximum formulas. Common-maximum formulas are closed under minima.
- (d) *Substitution.* Consider a tropical bound pair for parameters P′ and entries (m′_h, g′_h). It is a tropical bound pair for parameters P and entries (m_h, g_h), on the same s, as soon as two things hold for P and (m_h, g_h): every member of P′ has a common-maximum formula, and every (m′_h, g′_h) is a tropical bound pair.

The induction principle for tropical bound pairs, and the bound f ≤ f′ on s for every tropical bound pair (f, f′) when m_h ≤ g_h on s for every entry, are clauses (a) and (b) of ResolutionInPositiveCharacteristicPartV §2.2.

*Needs:* §1.1; ResolutionInPositiveCharacteristicPartV §2.2; Mathlib `Hyperreal`, `Set.EqOn`.

*API.*
- Tropical bound pairs pass to subsets of s, to larger parameter sets and to pullbacks along maps Y → X.
- Finite sums and finite nonempty maxima of tropical bound pairs are tropical bound pairs.

Route:

1. *(a)* By induction on the formula. φ is ℚ-linear, being additive on a ℚ-vector space, and order-preserving maps commute with max.
2. *(b)* value_v(a/b) = value_v(a) − value_v(b) for a, b ≠ 0, and value_v(0) = 0.
3. *(c)* By induction on the formula, with the closure of common-maximum formulas under sums, maxima, rational multiples and negation (ResolutionInPositiveCharacteristicPartV §2.2). Minima are −max(−f, −h).
4. *(d)* By induction on the given pair (clause (a) of ResolutionInPositiveCharacteristicPartV §2.2). The new generators are given as tropical bound pairs.

**Checks.**

- *Negation must be restricted to coincident pairs.* Allowing (f, f′) ↦ (−f, −f′) would contradict the bound f ≤ f′ of clause (b) of ResolutionInPositiveCharacteristicPartV §2.2. With one entry (m, g), m < g on s, it gives (−m, −g), and −m > −g.
- *Minimum.* min(f, h) = −max(−f, −h) has a common-maximum formula whenever f and h do.
- *Transfer.* For φ = 2·id, the PL function v ↦ max(value_v(t), 0) satisfies c(2v) = 2c(v).

*Status:* definitions T1; (a)–(d) T1, by induction on the formula.

### 1.6 Ultralimits of log valuations

Let K be a field over k that is essentially of finite type over k (Mathlib `Algebra.EssFiniteType`). Let I be a set, (v_i)_(i ∈ I) log valuations K → 𝕍 trivial on k, and U an ultrafilter on I.

Prove `exists_ultralimit`: there is a log valuation w : K → 𝕍, trivial on k, with this property. For all a, b PL in P_K on all log valuations K → 𝕍, a(w) ≤ b(w) holds iff a(v_i) ≤ b(v_i) holds for U-almost all i. (OAI26lib, S/FieldValues.lean: exists_ultralimit.)

*Needs:* §§1.1, 1.3, 1.5; Mathlib `Ultrafilter`, `Algebra.EssFiniteType`.

Route:

1. *The limit ring.* O = {x : x ∈ O_(v_i) for U-almost all i} is a valuation ring containing k: for each i, x or 1/x lies in O_(v_i), and U is an ultrafilter. It is the limit along U of the O_(v_i) in the constructible topology of the valuation spectrum, whose compactness is AdicSpaces §1.2; here it is written directly, and AdicSpaces §1.2 is a comparison.
2. *The limit valuation.* n is finite, as K is essentially of finite type. 1.3 gives w with O_w = O.
3. *Almost all.* Say "F-almost all u" for "u = w, and u = v_i for U-almost all i". For every x, membership of x in O_u holds for F-almost all u, or fails for F-almost all u.
4. *Representation.* By induction on the formula, every PL a has m·a(u) = value_u(x) for F-almost all u, with m ≥ 1 and x ≠ 0:
   - the value of f ≠ 0: x = f and m = 1;
   - the value of 0, and the function 0: x = 1 and m = 1;
   - a sum, from (x, m) and (y, m′): x^(m′)·y^m and m·m′;
   - a multiple by r/t: x^r and m·t;
   - a maximum: by comparability, max(a, b) is a for F-almost all u, or b for F-almost all u.
5. *Comparability.* If m·(a − b)(u) = value_u(x), then a(u) ≤ b(u) exactly when x ∈ O_u. So a ≤ b holds F-almost always or fails F-almost always, which is the claim.

**Checks.**

- *A principal ultrafilter.* At i₀, w = v_(i₀) satisfies the statement.
- *One ring, many scales.* Take v_i = −(1/(i + 1))·ord_t on k(t) and U nonprincipal on ℕ. Every v_i has the ring k[t]_(t), so O_w = k[t]_(t) and w(t) < 0.
  - The PL comparison value(t) ≤ 0 transfers.
  - A comparison with a real constant, such as value(t) ≤ −1/2, is not PL in P_K and is not claimed to transfer.

*Status:* T1; the transfer of PL comparisons is due to OAI26lib.

### Examples

The line k(t) with v = −ε·ord_t: Abhyankar (1.2), realised with infinitesimal values (1.3), β_ε fixing its values (1.4). The value function v ↦ value_v(t) is PL in P_K and has a common-maximum formula (1.5).

### Dependencies

1.1 needs Mathlib only. 1.2 needs 1.1, LocalFieldsRamificationPartII §5.7, and DefectOfValuedFields §8.1. 1.3 needs 1.1 and ResolutionInPositiveCharacteristicPartV §1.3; its Check on the trivial ring also uses 1.2(c). 1.4 needs 1.1 and Mathlib's Archimedean balls, standard part and complements of subspaces. 1.5 needs 1.1, ResolutionInPositiveCharacteristicPartV §2.2 and Mathlib. 1.6 needs 1.1, 1.3 and 1.5.

## Layer 2: p-bases, Cartier frames and log volume

This layer states orthogonality of p-monomials, denominators for the Cartier frames of ResolutionInPositiveCharacteristicPartV, the criterion for Abhyankar valuations, and the log-volume calculus that measures orthogonality.

### 2.1 Cartier coefficients and orthogonal p-monomials

Let p be a prime and K a field of characteristic p.

- *p-bases and Cartier coefficients.* A finite family x = (x_1, …, x_N) of K is a *p-basis* when its *p-monomials* x^e = ∏ x_i^(e_i), for the exponent vectors e with 0 ≤ e_i < p, form a basis of K over K^p (DerivedDeRhamCohomology §0.23, Tau Ceti `TauCeti.IsPBasis`). The *Cartier coefficients* C_e(f) of f ∈ K, with f = Σ_e C_e(f)^p·x^e, are those of ResolutionInPositiveCharacteristicPartV §2.1, restated in the Lean file as `cartierCoeff`. Its clause (a) proves that each C_e is additive, that C_e(a^p·f) = a·C_e(f), and that C_e(x^(e′)) is 1 if e = e′ and 0 otherwise. For a commutative ring with p·1 = 0, p-bases and their Cartier coefficients are those of the section of DerivedDeRhamCohomology Layer 0 on p-bases of local rings and regularity over a perfect field; this roadmap uses them for fields only.
- *Orthogonality.* For a log valuation v of K, a finite family x of K has *orthogonal p-monomials* for v (`HasOrthogonalPMonomials`) when v(c_e^p·x^e) ≤ v(Σ_(e′) c_(e′)^p·x^(e′)) for every family (c_(e′)) and every e; the sum is `pSum`. For the p-basis of a Cartier frame this is the orthogonality of the frame in ResolutionInPositiveCharacteristicPartV §2.1; here x is any finite family.

For a p-basis x of a field K, orthogonality for v is the condition of a valuation p-basis for −v in the sense of DefectOfValuedFields §8.5, *valuation p-bases of function fields over a perfect field*. In height one it is that of PadicDifferentialEquationsAndRigidCohomology §RD.0.48. For a family of nonzero elements it says that the p-monomials are valuation independent over K^p (DefectOfValuedFields §0.3). These three are comparisons; nothing in this section uses them. (OAI26lib, FR/PBasis.lean: IsPBasis, coeff; LV/OrthogonalPMonomials.lean: OrthogonalPMonomials, coeff, of_coeff.)

Prove, for a finite p-basis x of K and a log valuation v of K with values in any Γ:

- (a) x is orthogonal for v exactly when v(C_e(f)^p·x^e) ≤ v(f) for all f and e. Equivalently, v(f) = max_e (p·v(C_e(f)) + v(x^e)) for every f. For the p-basis of a Cartier frame the second form is clause (c) of ResolutionInPositiveCharacteristicPartV §2.1; here x is any finite p-basis.
- (b) If x is orthogonal for v, so is (a_1^p·x_1, …, a_N^p·x_N) for nonzero a_i ∈ K. So is x for φ∘v, for every order-preserving additive φ.

*Needs:* DerivedDeRhamCohomology §0.23; ResolutionInPositiveCharacteristicPartV §2.1; Tau Ceti `TauCeti.IsPBasis`, `TauCeti.IsPBasis.fintypeBasis`.

*API.*
- The members of a p-basis are nonzero.

Route:

1. *(a)* Apply the definition to the family (C_e(f)), which expands f. Conversely, the family (c_e) of a sum Σ_e c_e^p·x^e is its family of Cartier coefficients, by clause (a) of ResolutionInPositiveCharacteristicPartV §2.1. The form with the maximum adds v(f) ≤ max_e v(C_e(f)^p·x^e), the ultrametric inequality.
2. *(b)* The p-monomials of the new family are those of x multiplied by p-th powers, which the families (c_e) absorb. Monotone maps preserve the inequalities.

**Checks.**

- *The line.* For K = k(t) and x = (t), C_e(t^m) = t^(⌊m/p⌋) when e ≡ m mod p, and 0 otherwise.
- *Orthogonal.* (t) is orthogonal for −ord_t and for the degree valuation −ord_(1/t), because the values of the terms c_e^p·t^e lie in distinct classes mod p.
- *Not orthogonal.* For g = −ord_(t−1), the family c_0 = 1, c_1 = −1 gives g(1 − t) = −1 < 0 = g(1). So (t) is not orthogonal for g, while (t − 1) is.

*Status:* definitions T1.

### 2.2 Cartier frames and denominators

Let k be a field with p = `ringChar k` prime, K a field over k, and A ⊆ K a k-subalgebra.

- A *denominator* for (A, x), for a finite p-basis x of K, is d ∈ K with d·C_e(f) ∈ A for every f ∈ A and every e.
- *Cartier frames* of A, their *orthogonality* for a log valuation g of K, and the pairs (m, g) *adapted* to them are those of ResolutionInPositiveCharacteristicPartV §2.1. A Cartier frame F consists of a p-basis x_1, …, x_n of K with every x_i ∈ A and n = trdeg(K/k), and of a nonzero denominator d_F ∈ A for (A, x). F is orthogonal for g when x has orthogonal p-monomials for g (2.1). It is adapted to (m, g) when it is orthogonal for g and m(d_F) = g(d_F); here m is a log valuation, where that roadmap allows any function on K. The Lean file restates them as `CartierFrame`, `CartierFrame.IsOrthogonal` and `CartierFrame.IsAdapted`.
- That roadmap fixes A with fraction field K and n finite. No clause of its definition uses the fraction field, and frames are read here by the same clauses for every k-subalgebra A ⊆ K, as in 5.2. When trdeg(K/k) is infinite there is no frame; OAI26lib reads n as 0 there.

(OAI26lib, S/CartierFrame/Basic.lean: CartierFrame, Orthogonal, IsAdaptedPair; S/CartierFrame/Denominators.lean: IsDenominator, exists_denominator, isPSpanning_of_adjoin.)

Prove:

- (i) Let k be perfect and A finitely generated with fraction field K. Every finite p-basis of K has a nonzero denominator in A.
- (ii) A denominator stays a denominator after multiplication by an element of A. For the denominator of a frame this is an API bullet of ResolutionInPositiveCharacteristicPartV §2.1; here the p-basis need not lie in A.

*Needs:* §2.1; ResolutionInPositiveCharacteristicPartV §2.1; Mathlib `PerfectField`, `IsFractionRing`, `Algebra.FiniteType`.

Route:

1. *(i)* Let a_1, …, a_r generate A over k. They p-span A over A^p, because k = k^p ⊆ A^p. So every f ∈ A is Σ_(e′) c_(e′)^p·a^(e′) with c_(e′) ∈ A and exponents below p.
2. *(i), the denominator.* Take d ∈ A a common denominator of the finitely many C_e(a^(e′)) ∈ K = Frac A. Then d·C_e(f) = Σ c_(e′)·d·C_e(a^(e′)) ∈ A, by C_e(c^p·g) = c·C_e(g).
3. *(ii)* a·d·C_e(f) ∈ A for a ∈ A.

**Checks.**

- *The line.* For A = k[t], (t) with d = 1 is a Cartier frame.
- *A denominator is needed.* Take A = k[t², t³] and p = 3, with k perfect.
  - (t²) is a p-basis of k(t), since 3 ∤ 2.
  - C_0(t³) = t ∉ A, so 1 is not a denominator.
  - t² is one. C_e(t^m) = t^j when m = 3j + 2e, and t²·t^j ∈ A for every j ≥ 0.
- *Transcendence degree zero.* Let k be perfect. If n = 0 and A is finitely generated with fraction field K, then A = K, since a domain finite over k is a field. K is finite over the perfect k, hence perfect, so the empty family is a p-basis of K, and (∅, 1) is a Cartier frame, orthogonal for every v. Perfectness is needed: over k = 𝔽_p(s), A = K = k has no Cartier frame, since [K : K^p] = p and a frame has n = 0 elements.

*Status:* definitions T1; (i) T1.

### 2.3 Abhyankar valuations and orthogonal p-bases

Let k be perfect of characteristic p > 0, and A ⊆ K finitely generated over k with fraction field K.

Prove:

- (ii′) `isAbhyankar_iff_exists_orthogonal_pBasis`: let v be a log valuation of K, trivial on k, with values in any linearly ordered abelian group. Then v is Abhyankar exactly when some finite p-basis of K has orthogonal p-monomials for v. In that case some such p-basis of length n lies in A.
- (ii) A log valuation v : K → 𝕍 trivial on k is Abhyankar iff some finite p-basis of K has orthogonal p-monomials for v. Then one of length n lies in A, and with a denominator from 2.2(i) it is the p-basis of a Cartier frame orthogonal for v.

(ii) follows from (ii′) and 2.2(i). (OAI26lib, LV/OrthogonalPBasis.lean: OrthogonalPMonomials.isAbhyankar, IsAbhyankar.exists_orthogonal_pBasis.)

*Needs:* §§1.2, 2.1, 2.2; ResolutionInPositiveCharacteristicPartV §2.1; DefectOfValuedFields §§8.1 and 8.5.

Route:

1. *Translation.* "Abhyankar" is "without transcendence defect" (1.2(a)). "Orthogonal p-monomials for v" is "valuation p-basis for −v" (2.1).
2. *The criterion.* Clause (b) of DefectOfValuedFields §8.5, for the valuation ring O_v ⊇ k, gives the equivalence and the length n.
3. *In A.* Clause (c) there puts the basis in A, through 2.1(b).

Only these clauses of that section are used.

**Checks.**

- *Orthogonal and Abhyankar.* On k(t), (t) is orthogonal for −ord_t, which is Abhyankar.
- *Neither.* For the valuation v of 1.2, Checks, on k(s, t): v(s) = v(t) = −1, while v(s − t) = −ord_t(φ − t) ≤ −2. So (s, t) is not orthogonal. Since v is not Abhyankar, (ii) says that no p-basis of K is orthogonal for v.
- *n = 0.* The empty p-basis is orthogonal for every v, and every v is Abhyankar, since gr_v K and K are algebraic over k.

*Status:* T1 with DefectOfValuedFields §8.5.

### 2.4 Log volume

Let K be a field of characteristic p > 0, and x a p-basis of K of length N. Let ∂_1, …, ∂_N be the derivations of K with ∂_i(x_j) = δ_ij (Tau Ceti `TauCeti.IsPBasis.coordDerivation`), and v : K → Γ ∪ {−∞} a log valuation.

- For a p-basis y of length N, J_x(y) = det(∂_j y_i) is nonzero, by the Jacobian criterion of DerivedDeRhamCohomology §0.27.
- The *log-volume change* is λ_v(x, y) = v(J_x(y)) + Σ_i v(x_i) − Σ_i v(y_i).
- x has *volume bound* b ∈ Γ when λ_v(x, y) ≤ b for every p-basis y of length N. Then b ≥ 0, since λ_v(x, x) = 0.

(OAI26lib, S/CartierFrame/Jacobian.lean: logVolumeChange, LogVolumeBound, logVolumeBound_of_jacobianDet, cartierTerm_le, logVolumeBound_zero_iff; FR/Jacobian.lean.)

Prove:

- (o) λ_v(x, y) + λ_v(y, z) = λ_v(x, z) for p-bases x, y, z of length N.
- (i) Let derivations D_1, …, D_N of K and c_j, w_i ∈ Γ satisfy three conditions:
  - v(D_j f) + c_j ≤ v(f) for every f;
  - v(x_i) ≤ w_i;
  - v(det(D_j x_i)) ≥ Σ w_i − Σ c_j − b.

  Then x has volume bound b.
- (ii) If x has volume bound b, then v(C_e(f)^p·x^e) ≤ v(f) + N(p − 1)·b for all f and e.
- (iii) x has volume bound 0 iff x has orthogonal p-monomials for v.

*Needs:* §2.1; ResolutionInPositiveCharacteristicPartV §2.1; DerivedDeRhamCohomology §0.27; Tau Ceti `TauCeti.IsPBasis.coordDerivation`, `TauCeti.IsPBasis.derivationEquiv`; Mathlib `Matrix.det`, `Derivation`.

*API.*
- ∂_i(x^e) = e_i·x^(e − 1_i), and ∂_i vanishes on K^p.
- ∂_i f = Σ_e e_i·C_e(f)^p·x^(e − 1_i), so C_(e − 1_i)(∂_i f) = e_i·C_e(f).
- Replacing x_i by f with ∂_i f ≠ 0 gives a p-basis y with J_x(y) = ∂_i f.

Route:

1. *(o)* The chain rule J_x(z) = J_x(y)·J_y(z), from D = Σ_k D(y_k)·∂^y_k for every derivation D (Tau Ceti `TauCeti.IsPBasis.derivationEquiv`).
2. *(i)* For a p-basis y, D_j = Σ_k D_j(x_k)·∂_k, so det(D_j y_i) = J_x(y)·det(D_j x_k). Every term of det(D_j y_i) has value ≤ Σ v(y_i) − Σ c_j. Hence λ_v(x, y) ≤ Σ v(x_i) − Σ w_i + b ≤ b.
3. *(ii), one coordinate.* If ∂_i f ≠ 0, replacing x_i by f gives v(∂_i f) + v(x_i) ≤ v(f) + b.
4. *(ii), induction.* Let deg f be the largest |e| with C_e(f) ≠ 0, which is at most N(p − 1). By induction on it, v(C_e(f)^p·x^e) ≤ v(f) + deg(f)·b for every e.
   - For e_i ≥ 1, C_(e−1_i)(∂_i f) = e_i·C_e(f) with e_i ∈ 𝔽_p^×, and ∂_i f has smaller degree.
   - So C_e(f)^p·x^e = e_i^(−p)·C_(e−1_i)(∂_i f)^p·x^(e−1_i)·x_i has value ≤ v(∂_i f) + (deg(f) − 1)·b + v(x_i) ≤ v(f) + deg(f)·b.
   - The term e = 0 is f minus the others.
5. *(iii), ⇒.* This is (ii) for b = 0.
6. *(iii), ⇐.* ∂_i f·x_i = Σ_e e_i·C_e(f)^p·x^e has value ≤ v(f) by orthogonality, and det(∂_j x_i) = 1. So (i) applies with D = ∂, c_j = w_j = v(x_j) and b = 0.

**Checks.**

- *Orthogonal, volume 0.* On k(t) with x = (t) and v = −ord_t: for y = (t + t^p), J_x(y) = 1 and λ_v(x, y) = 0 + (−1) − (−1) = 0.
- *Not orthogonal.* For g = −ord_(t−1) and y = (t − 1): J_x(y) = 1 and λ_g(x, y) = 0 + 0 − (−1) = 1 > 0. So (t) has no volume bound 0 for g, in agreement with 2.1's Check.
- *p-th powers cost nothing.* For y = (t^(p+1)), J_x(y) = t^p and λ_v(x, y) = v(t^p) + v(t) − v(t^(p+1)) = 0 for every v.

*Status:* T1 with DerivedDeRhamCohomology §0.27. (ii) follows the induction on the degree, and the criterion (iii) is due to OAI26lib.

### Examples

On k(t) with v = −ord_t, the frame (t, 1) of k[t] is orthogonal, has volume bound 0, and witnesses that v is Abhyankar (2.1–2.4). On k[t², t³] with p = 3, the frame (t², t²) needs its denominator (2.2).

### Dependencies

2.1 needs DerivedDeRhamCohomology §0.23, ResolutionInPositiveCharacteristicPartV §2.1 and Tau Ceti's p-bases. 2.2 needs 2.1 and ResolutionInPositiveCharacteristicPartV §2.1. 2.3 needs 1.2, 2.1, 2.2, ResolutionInPositiveCharacteristicPartV §2.1, and DefectOfValuedFields §§8.1 and 8.5. 2.4 needs 2.1, ResolutionInPositiveCharacteristicPartV §2.1 and DerivedDeRhamCohomology §0.27.

## Layer 3: Formal motions, orbits and symbols

This layer gives Hasse–Schmidt motions costs and studies the valuations they contract: shifts along a p-basis, orbit valuations as least contracted valuations, the symbol height they raise, and chains of valuations.

### 3.1 Formal motions, contraction and cutoffs

Let k be a field, K a field over k, and A ⊆ K a k-subalgebra.

- *Formal motions.* A formal motion of A (`FormalMotion`) is a k-algebra map σ : K → K⟦T⟧, σ(f) = Σ_j σ_j(f)·T^j, with σ_0 = id and σ_j(A) ⊆ A for all j; σ_j is `FormalMotion.coeffMap`. It is an infinite-order Hasse–Schmidt derivation of K over k (JetSchemesAndArcSpaces §0.2) whose components preserve A. Its carrier is a Mathlib `AlgHom` over k from K to `PowerSeries` K, with constant coefficient the identity.
- *Shifts.* For a family x of K, σ is a *shift of x_i by d* when σ(x_i) = x_i + d·T and σ(x_l) = x_l for l ≠ i.
- *Algebraic motions.* σ is *algebraic* (`FormalMotion.IsAlgebraic`) when K is algebraic over the k-subalgebra generated by the f with σ_j(f) = 0 for all large j.
- *Contraction.* For a log valuation m : K → Γ ∪ {−∞} and a cost c ∈ Γ, σ *contracts m at c* (`FormalMotion.Contracts`) when m(σ_j f) + j·c ≤ m(f) for all j and f.
- *Cutoffs.* Let X be a set, s ⊆ X, m_x log valuations of K with values in Γ, c_x ∈ Γ (x ∈ X), and L ⊆ K. Then σ *has a cutoff on s at (m, c) for L* (`FormalMotion.HasCutoff`) when the following holds. For every finite tuple f_1, …, f_r of A there is N such that, for every x ∈ s, every log valuation u with m_x ≤ u on A and u = m_x on L, and every j > N, there are b_0, …, b_N ∈ K with:
  - u(b_t) + j·c_x ≤ t·c_x for every t;
  - σ_j(f_l) = Σ_t b_t·σ_t(f_l) for every l.

(OAI26lib, S/FormalMotion/Basic.lean: FormalMotion, taylor, IsShift, Contracts; S/FormalMotion/Cutoff.lean: IsAlgebraic, HasCutoff, HasCutoff.mono, HasCutoff.pullback; S/FormalMotion/FractionField.lean: contracts_of_frac.)

Prove:

- (a) σ_1 is a k-derivation of K. Each σ_j is k-linear and kills k for j > 0, with the Leibniz rule σ_j(fg) = Σ_(a+b=j) σ_a(f)·σ_b(g). If σ shifts x_i by d and x_i ∈ A, then d ∈ A.
- (b) If σ contracts m at c, it contracts m at every c′ ≤ c, and it contracts φ∘m at φ(c) for every order-preserving additive φ.
- (c) If A has fraction field K and m(σ_j a) + j·c ≤ m(a) for every a ∈ A and every j, then σ contracts m at c.
- (d) Cutoffs pass to smaller costs, to larger L, to subsets of s, to pullbacks along maps Y → X, and to families μ_x with m_x ≤ μ_x on A and μ_x = m_x on L.

*Needs:* §1.1; JetSchemesAndArcSpaces §0.2; Mathlib `PowerSeries`, `Derivation`, `Algebra.IsAlgebraic`, `Algebra.adjoin`.

Route:

1. *(a)* Compare coefficients in σ(fg) = σ(f)σ(g). Constants of k map to constants.
2. *(b)* j·c′ ≤ j·c for j ≥ 0, and φ is monotone and additive.
3. *(c)* Write f = a/b. Induct on j in σ_j(f)·b = σ_j(a) − Σ_(t<j) σ_t(f)·σ_(j−t)(b), using m(f) + m(b) = m(a).
4. *(d)* The tests u of the smaller family are among those of the larger. The bound u(b_t) + j·c ≤ t·c gets weaker as c decreases, since t ≤ j.

**Checks.**

- *The Taylor shift.* On k(t) with m = −ord_t, the shift f(t) ↦ f(t + T) has σ_1(t) = 1. It contracts m exactly at the costs c ≤ −1, since m(σ_1 t) + c = c must be ≤ m(t) = −1.
- *A polynomial motion has a cutoff.* If σ_j(f_l) = 0 for all j > N₀ and all l, then N = N₀ and b = 0 work, since u(0) = −∞.
- *No condition on the empty set.* Every motion has a cutoff on s = ∅.

*Status:* definitions T1.

### 3.2 Shifts along a p-basis

Let K have characteristic p and x be a finite p-basis of K. Let k be perfect.

Prove:

- (i) If every x_i ∈ A and d ∈ A is a denominator for (A, x), then each x_i has a shift by d^(2p) that is a formal motion of A. Here A is any k-subalgebra of K.
- (ii) If A is finitely generated over k with fraction field K, then for any finite p-basis x, each x_i has a shift by some d ≠ 0 that is a formal motion of A.
- (iii) If A is finitely generated over k with fraction field K, every formal motion σ of A with σ_j(x_i) = 0 for all i and all large j is algebraic. In particular the shifts of (i) and (ii) are algebraic.

(OAI26lib, S/FormalMotion/Rescaling.lean: exists_rescaling, exists_shift_of_denominator, exists_shift, isAlgebraic_of_cutoff; S/CartierFrame/Contraction.lean: shift, isShift.)

*Needs:* §§2.1, 2.2, 3.1; DerivedDeRhamCohomology §0.27.

Route (outline, along OAI26lib):

1. *The lift.* Clause (b) of DerivedDeRhamCohomology §0.27 gives a unique k-algebra map τ : K → K⟦T⟧ with constant term the identity, τ(x_i) = x_i + T and τ(x_l) = x_l for l ≠ i.
2. *Rescaling.* Replacing T by q·T keeps a shift, now by q. In S/FormalMotion/Rescaling.lean, exists_rescaling, taken by statement, gives a scaling q = (b·d²)^p that makes every coefficient map A into A. Here d is a denominator, and b^(p−1) clears the coefficients of τ on the p-monomials in x.
3. *The two cases.* For x in A one may take b = 1 and q = d^(2p). This case uses neither finite generation nor the fraction field. In general 2.2(i) gives the denominator.
4. *(iii)* x is a transcendence basis of K over k (clause (c) of DerivedDeRhamCohomology §0.27). So K is algebraic over the k-algebra generated by the x_i, which σ kills in large orders.

**Checks.**

- *The line.* For K = k(t), A = k[t] and x = (t), d = 1 is a denominator. The Taylor shift f(t) ↦ f(t + T) is a shift of t by 1 that preserves k[t], and it is algebraic.
- *The rescaling is needed.* Take A = k[t², t³], p = 3 and x = (t²), with the denominator d = t² of 2.2, Checks.
  - The lift τ with τ(t²) = t² + T has τ(t) = t·(1 + T/t²)^(1/2) = t − T/t + T²/t³ + T³/t⁵ + … in characteristic 3.
  - So τ(t³) = τ(t)³ = t³ − T³/t³ + …, and τ_3(t³) = −t^(−3) ∉ A: τ is not a formal motion of A.
  - After rescaling by q = d^(2p) = t^(12), the coefficient q³·τ_3(t³) = −t^(33) lies in A, as (i) asserts for every coefficient.

*Status:* T2 (the rescaling, S/FormalMotion/Rescaling.lean, exists_rescaling, taken by statement).

### 3.3 Contraction of shifts and volume bounds

Let K have characteristic p, x a p-basis of K of length N, and m a log valuation of K with values in Γ.

Prove:

- (ii) If x has orthogonal p-monomials for m, and σ is a shift of x_i by d with m(d) + c ≤ m(x_i), then σ contracts m at c.
- (iii) Let σ_i be shifts of x_i by d_i contracting m at c_i, with m(x_i) ≤ m(d_i) + c_i + b for every i. Then x has volume bound N·b.

(OAI26lib, S/CartierFrame/Contraction.lean: contracts_shift_of_orthogonalPMonomials, logVolumeBound_of_shift.)

*Needs:* §§2.1, 2.4, 3.1.

Route:

1. *(ii), Frobenius.* Write f = Σ_e a_e^p·x^e. In characteristic p, σ(a^p) = σ(a)^p, so σ_j(a^p·x^e) = Σ_(pr+t=j) σ_r(a)^p·σ_t(x^e).
2. *(ii), the monomials.* By Leibniz and m(d) + c ≤ m(x_i), m(σ_t(x^e)) + t·c ≤ m(x^e). Integers have value ≤ 0.
3. *(ii), induction.* By strong induction on j, m(σ_r(a)) + r·c ≤ m(a); here r ≥ 1 forces r < j. So every term of σ_j(f) has m + j·c ≤ m(a_e^p·x^e) ≤ m(f), by orthogonality.
4. *(iii)* Apply 2.4(i) with D_i = (σ_i)_1. Then D_i(x_l) = δ_il·d_i, m(D_i f) + c_i ≤ m(f), det(D_j x_i) = ∏ d_i and w_i = m(x_i).

**Checks.**

- *Two costs on the line.* On k(t) with m = −ord_t and x = (t):
  - the shift by 1 contracts m at −1 = m(t) − m(1);
  - the shift by t (f(t) ↦ f(t + t·T)) contracts m at 0 = m(t) − m(t).

  On f = t² the second has σ_1(t²) = 2t² and σ_2(t²) = t², and both satisfy m(σ_j f) + 0 ≤ m(f) = −2.
- *Orthogonality is needed in (ii).* For g = −ord_(t−1) and the shift of t by 1, g(1) + c ≤ g(t) = 0 allows c = 0. But σ_1(t − 1) = 1 has g(1) + 0 = 0 > −1 = g(t − 1), so σ does not contract g at 0.

*Status:* T1.

### 3.4 Words and orbit valuations

Fix formal motions σ_i (i ∈ ι) of A, a log valuation m : K → Γ ∪ {−∞} and costs c_i ∈ Γ.

- *Words.* A word w is a finite sequence of pairs (i, j) with j ≥ 1. σ_w is the composite of the σ_(i,j), the rightmost acting first. Its cost is Σ j·c_i and its degree Σ j. The *weighted value* of f along w is m(σ_w f) + cost(w).
- *Orbit valuations.* μ is an *orbit valuation* of (σ, m, c) when, for every f ∈ A, μ(f) is the maximum of the weighted values of f over all words, and some word attains it.
- *Uniform orbits.* Let X be a set, s ⊆ X, and m_x, c_x, μ_x given for x ∈ X. Then (σ, m, c, μ) is a *uniform orbit on s* when two conditions hold:
  - for x ∈ s and f ∈ A, every weighted value of f at (m_x, c_x) is ≤ μ_x(f);
  - for every f ∈ A there is N such that, for every x ∈ s, some word of degree ≤ N attains μ_x(f).

(OAI26lib, S/FormalMotion/Word.lean: weightedValue, cost, degree; S/FormalMotion/Orbit.lean: IsOrbit, orbit, IsOrbit.least, IsOrbit.unique, isOrbit_orbit; S/FormalMotion/OrbitFamily.lean: OrbitOn, orbitOn_of_cutoff, tropicalBounds.)

Prove:

- (a) If every σ_i contracts m at c_i, every weighted value of f is ≤ m(f).
- (i) Let μ be an orbit valuation.
  - m ≤ μ on A.
  - μ ≤ g on A for every log valuation g with m ≤ g on A that every σ_i contracts at c_i.
  - If A has fraction field K, every σ_i contracts μ at c_i, and μ is unique.
- (ii) Let A have fraction field K. If for every f ∈ A the maximum of the weighted values is attained, an orbit valuation exists.
- (iii) Let ι be finite and A have fraction field K. Suppose that for every f ∈ A there is N with this property: for every x ∈ s and every word w, some word of degree ≤ N has weighted value of f at (m_x, c_x) at least that of w. Then the orbit valuations μ_x of (σ, m_x, c_x) form a uniform orbit on s.
- (iv) Let ι be finite and Γ = 𝕍. Let (σ, m, c, μ) be a uniform orbit on s, and g_x log valuations of K such that, for x ∈ s, every σ_i contracts g_x at c_(x,i). Suppose every x ↦ c_(x,i) is a common-maximum formula on s, with parameters P and the entries of (m, g) on A (1.5). Then for every f ∈ A, the pair (x ↦ value_(μ_x)(f), x ↦ value_(g_x)(f)) is a tropical bound pair for the same data.

*Needs:* §§1.5, 3.1; ResolutionInPositiveCharacteristicPartV §2.2.

Route:

1. *(i), the inequalities.* The empty word gives m ≤ μ. Each weighted value at m is at most the one at g, since σ_w f ∈ A, and that is ≤ g(f) by (a).
2. *(i), contraction.* For f ∈ A and a word w, a word u attaining μ(σ_w f) gives the word uw, of weighted value μ(σ_w f) + cost(w) ≤ μ(f). So the σ_i contract μ on A, hence on K = Frac A (3.1(c)).
3. *(i), uniqueness.* Values on A determine a log valuation of Frac A.
4. *(ii), the valuation axioms* (outline, along OAI26lib). Let M(f) be the maximum. M(f + h) ≤ max(M(f), M(h)) is immediate, and M(fh) = M(f) + M(h) holds by a Gauss-type argument (S/FormalMotion/Orbit.lean, taken by statement).
   - For a window W, a list of letters, and a cap r, call f *low* if every word whose letters occur in order in W has weighted value < r at f.
   - For f with all weighted values ≤ r and h with all ≤ t, fh is low at r + t in W exactly when f is low at r or h is low at t. This is an induction on W: at a new letter, take the least orders at which f and h fail, and look at the Leibniz sum of their total order.
   - Hence the weighted values of fh are ≤ M(f) + M(h), and this bound is attained.
   - M(f) = −∞ only for f = 0, and M(1) = 0, since nonempty words kill constants. A log valuation of A extends to K.
5. *(iii)* For each x, (ii) applies: there are finitely many words of degree ≤ N, as ι is finite. The same N serves every x.
6. *(iv)* For f ≠ 0, the finitely many words w of degree ≤ N with σ_w f ≠ 0 cover. value_(μ_x)(f) is the largest value_(m_x)(σ_w f) + cost_x(w).
   - Each of these is an entry (σ_w f ∈ A) plus a common-maximum formula.
   - Its g-side value_(g_x)(σ_w f) + cost_x(w) is ≤ value_(g_x)(f), by (a).
   - Weakening and maxima give the tropical bound pair. For f = 0, take the entry of 0.

**Checks.**

- *An orbit computed by hand.* Let K = k(t), A = k[t], σ the Taylor shift f(t) ↦ f(t + T), m = −ord_t and a cost c. Then σ_j is the j-th Hasse derivative.
  - The orbit valuation is the Gauss valuation μ(Σ a_i t^i) = max{i·max(c, −1) : a_i ≠ 0}.
  - For c ≥ −1, the word of order i* attains it, where i* is the exponent realising the maximum: σ_(i*)(f) has constant term a_(i*) ≠ 0.
  - For c < −1, the empty word attains it, since −i + j·(1 + c) ≤ −i.
- *The orbit is larger than m.* With c = 0 and f = t + t², μ(f) = 0, attained by the one-letter word of order 1 (σ_1 f = 1 + 2t), while m(f) = −1.
- *No letters.* For ι empty, μ = m is the orbit valuation.

*Status:* definitions T1; (ii) T2 (S/FormalMotion/Orbit.lean, the multiplicativity of the maximum, taken by statement); (i), (iii), (iv) T1 from (ii).

### 3.5 The symbol height

Let v : K → Γ ∪ {−∞} be a log valuation trivial on k, and M ⊆ K. The *symbol height* h_v(M) is the transcendence degree over k of the k-subalgebra of gr_v K generated by the principal symbols of the elements of M, in ℕ ∪ {∞}. (OAI26lib, S/SymbolHeight.lean: symbolHeight, symbolHeight_le, symbolHeight_mono, symbolHeight_add_one_le.)

Prove:

- (i) h_v is monotone in M, and h_v(M) ≤ n.
- (ii) Let M ⊆ N ⊆ K and σ a formal motion of A contracting v at c. Let C > c satisfy v(σ_j f) + j·C ≤ v(f) for all f ∈ M and all j. Suppose some f ∈ N, f ≠ 0, and some j > 0 have v(f) ≤ v(σ_j f) + j·c. Then h_v(M) + 1 ≤ h_v(N).

*Needs:* §§1.2, 3.1; LocalFieldsRamificationPartII §5.7.

Route:

1. *(i)* A k-subalgebra of gr_v K has trdeg ≤ trdeg_k gr_v K ≤ n (1.2).
2. *(ii), the graded motion.* By contraction, in_γ(y) ↦ Σ_j in_(γ − jc)(σ_j y)·T^j, for v(y) ≤ γ, is a well-defined ring map σ̄ : gr_v K → gr_v K⟦T⟧. It has constant term the identity and is constant on k. It is additive since v(σ_j y) ≤ γ − j·c, and multiplicative by Leibniz.
3. *(ii), fixed symbols.* σ̄ fixes sym(y), y ≠ 0, iff v(σ_j y) + j·c < v(y) for all j > 0. So it fixes the symbols of M, as c < C, and hence the algebra B they generate. It moves sym(f), which lies in the algebra D generated by the symbols of N.
4. *(ii), transcendence.* Suppose D were algebraic over B. Then so would be z = sym(f) and the nonzero z′ = σ̄(z) − z in the domain gr_v K⟦T⟧, since σ̄ and the constants agree on B. A minimal relation of z′ over B has a nonzero constant coefficient b ∈ B, which is a multiple of z′ and so has constant term 0: a contradiction.

**Checks.**

- *M = ∅.* h_v(∅) = 0.
- *The line.* For K = k(t), v = −ord_t and the Taylor shift at c = −1: M = ∅ ⊆ N = {t}, f = t and j = 1 give v(t) = −1 ≤ v(1) + (−1). The conclusion 1 ≤ h_v({t}) = 1 holds, since sym(t) is transcendental.

*Status:* T1, with LocalFieldsRamificationPartII §5.7.

### 3.6 Chains of valuations and agreement on symbols

Prove:

- (i) Let F be a field, S an F-algebra, and ν_0 ≤ ν_1 ≤ … ≤ ν_r log valuations of S, compared pointwise. Let t_i ∈ S satisfy ν_i(t_i) < ν_(i+1)(t_i) = ν_r(t_i) for each i < r. Let ψ : S → R be an F-algebra map with ν_r(t) = −∞ whenever ψ(t) = 0. Then r ≤ trdeg_F R.
- (ii) Let B be a commutative k-algebra that is the total ring of fractions of a k-subalgebra S, and v, u log valuations of B, trivial on k, with v ≤ u on S. Let x_1, …, x_r ∈ S satisfy three conditions:
  - v(x_i) = u(x_i);
  - their v-symbols are algebraically independent over k;
  - trdeg_k gr_u B ≤ r.

  Then v = u.

(OAI26lib, LV/Chain.lean: chain_length_le_trdeg; LV/AbhyankarExtension.lean: eq_of_independent_symbols_on.)

*Needs:* §1.2; LocalFieldsRamificationPartII §5.7; Mathlib `AlgebraicIndependent`, `Algebra.trdeg`, `IsFractionRing`.

Route:

1. *(i), the polynomial maps.* Build F-algebra maps P_i = F[X_1, …, X_i] → S, X_l ↦ t_(l−1), with ν_i = ν_r on the image, and with ν_r(Q(t)) = −∞ only for Q = 0. On F, ν_0 ≤ ν_r forces equality: apply it to a and 1/a.
2. *(i), the step.* Write Q ∈ P_(i+1) by Horner's scheme as Q = X_(i+1)·Q′ + a, with Q′ ∈ P_(i+1) of smaller degree in X_(i+1) and a ∈ P_i. Put t = t_i and b = Q′(t), and identify a with its image. If ν_i(t) < ν_(i+1)(t) and ν_i(a) = ν_(i+1)(a), then ν_(i+1)(t·b + a) = max(ν_(i+1)(t) + ν_(i+1)(b), ν_(i+1)(a)); in a tie, ν_i(t·b) < ν_i(a) = ν_(i+1)(a). The same holds at ν_r.
3. *(i), conclusion.* So ψ is injective on P_r, and trdeg_F R ≥ r.
4. *(ii), the graded map.* As v ≤ u on S, the identity induces a graded k-algebra map gr_u S → gr_v S, from {u ≤ γ}/{u < γ} to {v ≤ γ}/{v < γ}. It sends the u-symbols of the x_i to their v-symbols.
5. *(ii), injectivity.* Those are independent, so the u-symbols are independent and, as r ≥ trdeg, a transcendence basis of the domain gr_u S ⊆ gr_u B. A k-algebra map of a domain that sends a transcendence basis to independent elements is injective: a nonzero kernel element has a minimal relation over the basis with nonzero constant term.
6. *(ii), conclusion.* Injectivity says u = v on S, hence on B.

**Checks.**

- *One step.* On S = k[t], let ν_0 = 0 on k[t] ∖ 0 and ν_1 = deg, with t_0 = t. With ψ the identity, r = 1 ≤ trdeg = 1.
- *The kernel hypothesis is needed.* For ψ : k[t] → k evaluation at 0, ψ(t) = 0 but ν_1(t) = 1 ≠ −∞. And indeed r = 1 > 0 = trdeg_k k.
- *Agreement on the line.* Take v = −ord_t on S = k[t] and x = (t). Every u ≥ v on S with u(t) = −1 equals v, since u(Σ a_i t^i) ≤ max_i(−i) = v(f). Here trdeg gr_u ≤ 1 holds automatically.

*Status:* T1, with LocalFieldsRamificationPartII §5.7.

### Examples

On k(t) with m = −ord_t and the Taylor shift at cost c, the orbit valuation is the Gauss valuation of weight max(c, −1) (3.4), the shift contracts it at c (3.1, 3.3), and the symbol height of {t} is 1 (3.5).

### Dependencies

3.1 needs 1.1 and JetSchemesAndArcSpaces §0.2. 3.2 needs 2.1, 2.2, 3.1 and DerivedDeRhamCohomology §0.27. 3.3 needs 2.1, 2.4 and 3.1. 3.4 needs 1.5, 3.1 and ResolutionInPositiveCharacteristicPartV §2.2. 3.5 needs 1.2, 3.1 and LocalFieldsRamificationPartII §5.7. 3.6 needs 1.2 and LocalFieldsRamificationPartII §5.7.

## Layer 4: The finite orthogonality test

This layer defines capped motions, states the named statement, derives "contracted by every capped motion ⇒ Abhyankar" from it by induction on the rational rank, and proves the finite orthogonality test by an ultralimit argument.

### 4.1 Capped motions and finite tests

Let k and K lie in one universe, A ⊆ K be a k-subalgebra, and M ⊆ K.

A *capped motion for M* (`CappedMotion`) is a formal motion σ of A together with a *cost function* c from the log valuations K → 𝕍 to 𝕍. The cost function is PL in P_K on all log valuations (1.5). Three conditions hold:

- σ is algebraic;
- σ has a cutoff on {v trivial on k} at (v ↦ v, c) for L = K (3.1). With L = K, the u there is v itself;
- v(σ_j f) + j·c(v) ≤ v(f) for every v trivial on k, every f ∈ M and every j.

(OAI26lib, S/CappedMotion/Basic.lean: CappedMotion, CappedMotion.cost_map.)

Prove, for k perfect of characteristic p > 0, A finitely generated with fraction field K, M finite, v : K → 𝕍 trivial on k, and y a finite p-basis of K of length N:

- (o) The cost of a capped motion satisfies c(φ∘v) = φ(c(v)) for every order-preserving additive φ : 𝕍 → 𝕍.
- (i) Let B ≥ 0 satisfy v(C_e(f)^p·y^e) ≤ v(f) + B for all f and e. There are a finite H ⊆ K and J : ℕ → ℕ with the following property. Let σ be a formal motion of A, D ∈ ℕ and c ∈ 𝕍, such that:
  - σ_j(f) ≠ 0 for some f ∈ K and some j > 0;
  - σ_j(y_i) = 0 for every i and every j > D;
  - v(σ_j f) + j·c ≤ v(f) for f ∈ H and j ≤ J(D);
  - v(σ_j f) + j·c + B ≤ v(f) for f ∈ H and D < j ≤ J(D).

  Then σ is the motion of a capped motion for M whose cost at v is ≥ c.
- (ii) If y has orthogonal p-monomials for v, each y_i has a capped motion for M that is a shift of y_i by some d ≠ 0 with v(y_i) − v(d) ≤ cost(v).

(OAI26lib, S/CappedMotion/FiniteTests.lean: exists_of_finite_tests; S/CappedMotion/Abhyankar.lean: exists_shift_of_orthogonal.)

*Needs:* §§1.5, 2.1, 2.2, 3.1, 3.2, 3.3; ResolutionInPositiveCharacteristicPartV §2.1; LocalFieldsRamificationPartII §5.7; DerivedDeRhamCohomology §0.27; Mathlib `IsNoetherianRing`, `Algebra.FiniteType.isNoetherianRing`.

Route:

1. *(o)* This is 1.5(a).
2. *(i), the stable subspace* (outline, along OAI26lib). Let a ∈ A be a denominator for (A, y) that clears finitely many given elements (2.2). Filter a^(−2)·A by degree in generators. The C_e take degree m to degree at most m/p plus a constant. Level 0 is a finite-dimensional k-subspace W ⊆ K containing M, generators of A, the y_i and the y^e, and stable under every C_e (S/CartierFrame/Filtration.lean, S/DegreeFiltration.lean; taken by statement). For the p-basis of a Cartier frame, such a subspace is the last clause of ResolutionInPositiveCharacteristicPartV §3.1(c), with which this step is compared; here y need not lie in A.
3. *(i), an adapted basis.* There is a finite E ⊆ W such that every f ∈ W is a k-combination of the g ∈ E with v(g) ≤ v(f). Take a k-basis of W compatible with the flag of the subspaces {v ≤ γ} ∩ W; this uses that v is trivial on k (LV/AdaptedBasis.lean).
4. *(i), the seed.* H = M ∪ {generators} ∪ {y_i} ∪ {y^e} ∪ E generates A. It is closed under the Cartier recurrence with loss ≤ B at v: every f ∈ H is a k-combination of terms g^p·y^e, g ∈ H, of value ≤ v(f) + B. Expand each C_e(f) ∈ W in E and take p-th powers. Put J(D) = p·D + D·N·(p − 1).
5. *(i), the cost.* Take the finitely many normalised coefficients b·σ_j(f)/f, for 0 < j ≤ J(D), f ∈ H and b in a finite set of ratios of value ≤ B, with b = 1 unless j > D.
   - One of them is nonzero: a formal motion with some σ_j(f) ≠ 0, j > 0, has σ_j(y_i) ≠ 0 for some i and some 0 < j ≤ D (S/FormalMotion/Rescaling.lean).
   - Let R ⊆ K[X] be the k-algebra generated by the monomials (b·σ_j(f)/f)·X^j. By the Cartier recurrence, every (σ_j(f)/f)·X^j, f ∈ H, lies in R.
   - The cost of u is the largest t for which the Gauss valuation of u with weight t on X (clause (e) of LocalFieldsRamificationPartII §5.7, read in the log convention) is ≤ 0 on the generators of R. This is a minimum of rational multiples of values, hence PL.
6. *(i), the three conditions.*
   - The cutoff comes from R being Noetherian.
   - The bound on the marks is the same inequality on (σ_j(f)/f)·X^j, f ∈ M.
   - The tests say that t = c satisfies it at v, so cost(v) ≥ c.
   - σ is algebraic, being polynomial on y, a separating transcendence basis (clause (c) of DerivedDeRhamCohomology §0.27; 3.2(iii)).
7. *(ii)* 3.2(ii) gives a shift σ of y_i by d ≠ 0. By 3.3(ii) it contracts v at v(y_i) − v(d). Moreover σ_1(y_i) = d, and σ_j(y_l) = 0 for j > 1. Part (i) applies with B = 0 (orthogonality, 2.1(a)) and D = 1, the tests holding by contraction.

**Checks.**

- *The cost of a shift on the line.* On k(t), with v = −ord_t, y = (t) and A = k[t], the Taylor shift satisfies the tests at c = −1 = v(t) − v(1). (ii) produces a capped motion with cost(v) ≥ −1.
- *The bound on the marks.* With M = {t} and the shift of t by t (f(t) ↦ f(t + t·T)), v(σ_1 t) + c ≤ v(t) reads −1 + c ≤ −1. So no cost above 0 is allowed at v.

*Status:* definition T1; (i) T2 (the seed, the recurrence and the cutoff, S/CappedMotion/FiniteTests.lean, taken by statement); (ii) T1 from (i).

### 4.2 Abhyankar equality from the coarsening: the named statement

For a perfect field k of characteristic p > 0, the statement **(AC)_k** is the following. Let K be a field over k in the universe of k, and A ⊆ K finitely generated over k with fraction field K. Let M ⊆ K be finite. Let v : K → 𝕍 be a log valuation trivial on k that every capped motion for M (4.1) contracts at its cost. Let R ∈ 𝕍, R > 0, satisfy β_R(value_v(f)) = value_v(f) for every f ∈ K, so that no value of v has a part in o(R) (1.4). Suppose α_R∘v is Abhyankar. Then v is Abhyankar.

(AC)_k is a proposition defined here and never asserted (`AbhyankarFromCoarsening`). It is made for every choice of the complement C of O(R) in 1.4, on which α_R and β_R depend; by (a) below it holds for every complement as soon as it holds, for each R > 0, for one complement of O(R). Every theorem that uses it says "given (AC)". The coarsening α_R∘v is the log valuation u with u(f) = α_R(v(f)), which exists by 1.4(a); the Lean file quantifies over such u. (OAI26lib, S/CappedMotion/Abhyankar.lean: isAbhyankar_of_coarsening, a closed term of the library at that declaration, in the import closure of its affine resolution theorem; VF/Scale.lean: aboveScale, the projection along O(R) onto one complement fixed for each R.)

Prove:

- (a) *Independence of the complement.* Let k, K, A and M be as above, R > 0, and C₀ and C complements of O(R), with scales α₀, β₀ for C₀ and α, β for C. If every log valuation that satisfies the hypotheses of (AC)_k for R and C₀ is Abhyankar, then so is every log valuation that satisfies them for R and C.

Route of (a). n is finite, as A is finitely generated. Let v satisfy the hypotheses for R and C, and put v′ = β₀∘v.

1. v′ is a log valuation trivial on k (1.1, 1.4(a)). Every capped motion σ for M contracts v at cost(v), hence v′ at β₀(cost(v)) (3.1(b)), which is cost(v′) (4.1(o)).
2. value_(v′) = β₀∘value_v (1.1), so β₀ fixes every value of v′, being idempotent (1.4(a)).
3. α₀∘v′ = α₀∘v, since α₀∘β₀ = α₀ (1.4(c)). Moreover α₀ = α₀∘α, since x − α(x) lies in O(R), the kernel of α₀ (1.4(b)); and α₀ is injective on C, since C ∩ O(R) = 0. The values of α∘v lie in C, so α₀∘v is Abhyankar because α∘v is (1.2(b)).
4. The statement for C₀ makes v′ Abhyankar.
5. The values of v are fixed by β, so they lie in the subspace C + ℝ·R. It meets o(R), the kernel of β₀ (1.4(b)), only in 0: if c + s·R ∈ o(R) with c ∈ C and s ∈ ℝ, then c ∈ O(R) ∩ C = 0, and s·R ∈ o(R) forces s = 0, as R > 0. So β₀ is injective on the value group of v, and v is Abhyankar because v′ = β₀∘v is (1.2(b)).

*Needs:* §§1.1, 1.2, 1.4, 3.1, 4.1.

The library's own route, for orientation only:

- Were v not Abhyankar, a statement of the library's approximation part gives a p-basis orthogonal for α_R∘v. For any finite tests, it also gives a motion passing them that does not contract v.
- The shift caps of 4.1(ii) for α_R∘v bound the Cartier loss of v by a multiple of R.
- After a rescaling into A, 4.1(i) makes that motion a capped motion, which contracts v: a contradiction.

The route begins in ResolutionInPositiveCharacteristicPartIV; ResolutionInPositiveCharacteristicPartVII proves the statement in its §7.3, with statements of ResolutionInPositiveCharacteristicPartVI.

**Checks.**

- *Rank one at the scale R.* Suppose all values of v lie in O(R) and are fixed by β_R, so that they are real multiples of R. Then α_R∘v is trivial on K, hence Abhyankar (1.2(c)). In this case (AC)_k says that such a v, contracted by every capped motion for M, is Abhyankar.
- *The contraction hypothesis carries the content.* Without it the statement is false. The valuation v of 1.2, Checks, rescaled by ε, has values in ℤ·ε, fixed by β_ε, and α_ε∘v is trivial. Yet v is not Abhyankar.
- *The hypothesis on R depends on the complement.* At R = ε, let C contain 1 and C₀ contain 1 + ε². Each lies outside O(ε), and no complement contains both, since their difference ε² lies in O(ε). Then β(1) = 1. But 1 = (1 + ε²) − ε² gives α₀(1) = 1 + ε² and s₀(1) = st(−ε) = 0, so β₀(1) = 1 + ε² ≠ 1. So −ord_t on k(t), whose value at 1/t is 1, meets the condition on R = ε for C and not for C₀. In the route of (a), v′ = β₀∘v has the value 1 + ε² at 1/t, and β₀ is injective on ℤ·1.
- *Step 5 of (a) uses the hypothesis on R.* At R = ε the value ε² lies in o(ε), so β(ε²) = 0 ≠ ε², and β₀(ε²) = 0 for every complement C₀ (1.4(b)). The valuation of k(s, t) with v(s) = −ε and v(t) = −ε², which the hypothesis excludes at R = ε, gives v′ = β₀∘v with v′(s) = −ε and v′(t) = 0: β₀ is not injective on its value group ℤ·ε + ℤ·ε².

*Status:* a named statement. The collection's formal development, OAI26lib, proves it, at the declaration above, for the scales of the one complement of O(R) that it fixes for each R (VF/Scale.lean); by (a), T1, that gives the statement as made here, for every complement. Its route begins in ResolutionInPositiveCharacteristicPartIV, and the later parts of the family complete it: ResolutionInPositiveCharacteristicPartVII states it again in its §7.3 and proves it there.

### 4.3 Abhyankar from contraction

Prove:

- (i) Let v : K → 𝕍 be a log valuation of finite rational rank that is not trivial on K. There is R > 0 such that β_R is injective on the value group of v and α_R∘β_R∘v has smaller rational rank.
- (ii) Let k ⊆ K with n finite, and let Π be a property of log valuations K → 𝕍 with Π(v) ⇒ Π(φ∘v) for every order-preserving additive φ : 𝕍 → 𝕍. Suppose v is Abhyankar whenever four conditions hold: v is trivial on k, Π(v), β_R fixes every value of v for some R > 0, and α_R∘v is Abhyankar. Then every v trivial on k with Π(v) is Abhyankar.
- (iii) *Given (AC).* Let k be perfect of characteristic p > 0, A ⊆ K finitely generated over k with fraction field K, and M ⊆ K finite. Assume (AC)_k. Then every log valuation v : K → 𝕍 trivial on k that every capped motion for M contracts at its cost is Abhyankar.

(OAI26lib, LV/FiniteRankInduction.lean: exists_last_scale, isAbhyankar_of_trivial, isAbhyankar_last_induction; S/CappedMotion/Orthogonality.lean.)

*Needs:* §§1.2, 1.4, 1.5, 3.1, 4.1, 4.2.

Route:

1. *(i), the scale.* In the ℚ-span W of the value group, which is finite-dimensional, choose x ≠ 0 minimising dim(W ∩ O(x)). Put R = |x|.
2. *(i), injectivity.* If β_R(a) = β_R(b) for values a ≠ b, then y = a − b ∈ o(R). So W ∩ O(y) ⊆ W ∩ O(x) with equal dimension, hence equal, while x ∈ O(x) ∖ O(y): impossible.
3. *(i), the drop.* α_R(x) = 0 with x ≠ 0, and α_R∘β_R = α_R. So the image of W loses dimension. The underlying facts, that finite rational rank gives finite height and that coarsening by a nonzero convex subgroup lowers the rational rank, are LocalUniformization §0.2, with which this step is compared.
4. *(ii), the base case.* Induct on the rational rank, which is finite: it is ≤ trdeg_k gr_v K ≤ n. If v is trivial on K, it is Abhyankar (1.2(c)).
5. *(ii), the step.* Otherwise take R from (i), and put v′ = β_R∘v.
   - v′ has Π, and v is Abhyankar iff v′ is (1.2(b): β_R is injective on values).
   - α_R∘v′ = α_R∘β_R∘v has Π and smaller rank, hence is Abhyankar.
   - β_R fixes the values of v′, by idempotence.
   - The hypothesis gives v′ Abhyankar.
6. *(iii)* Π(v) = "every capped motion for M contracts v at its cost" passes to φ∘v, since cost(φ∘v) = φ(cost(v)) (4.1(o)) and by 3.1(b). The hypothesis of (ii) is (AC)_k. n is finite because A is finitely generated.

**Checks.**

- *Rank two.* For v(s) = −ε and v(t) = −ε² on k(s, t), W = ℚ·ε + ℚ·ε². W ∩ O(ε²) = ℚ·ε² has dimension 1, and W ∩ O(ε) = W has dimension 2, so R = ε². β_(ε²) is injective on ℤ·ε + ℤ·ε², and α_(ε²)∘v has values in ℤ·α_(ε²)(ε), of rank 1.
- *Π cannot be dropped.* For Π ≡ true the hypothesis of (ii) fails, by the second Check of 4.2.

*Status:* (i), (ii) T1; (iii) T1 given (AC).

### 4.4 The finite orthogonality test

*Given (AC).* Let k be perfect of characteristic p > 0, A ⊆ K finitely generated over k with fraction field K, and M ⊆ K finite. Assume (AC)_k.

Prove `exists_finite_orthogonality_test`: there are a finite set S of capped motions for M and a finite set Z of Cartier frames of A with this property. Every log valuation v : K → 𝕍 trivial on k that every member of S contracts at its cost has a frame in Z orthogonal for v. (OAI26lib, S/CappedMotion/Orthogonality.lean: exists_finite_orthogonality_test.)

*Needs:* §§1.5, 1.6, 2.2, 2.3, 2.4, 3.3, 4.1, 4.3; ResolutionInPositiveCharacteristicPartV §2.1.

Route:

1. *(a), the limit.* Let U be an ultrafilter on a set I and v_i log valuations trivial on k. Suppose each capped motion for M contracts v_i at its cost for U-almost all i. Take w from 1.6.
2. *(a), the limit is contracted.* Every capped motion contracts w. Where σ_j f ≠ 0, value(σ_j f) + j·c(·) ≤ value(f) compares PL functions, and it holds U-almost always.
3. *(a), a frame.* By 4.3(iii), w is Abhyankar. 2.3(ii) gives a p-basis x of length n in A, orthogonal for w, and a frame F = (x, d).
4. *(a), the caps.* By 4.1(ii), each x_i has a cap c_i that shifts x_i by some d_i ≠ 0 with value_w(x_i) − value_w(d_i) ≤ c_i(w). This is a PL comparison, so it holds for U-almost all v_i. So does the contraction of v_i by the n caps c_i.
5. *(a), transfer.* For such i, 3.3(iii) with b = 0 and 2.4(iii) make F orthogonal for v_i.
6. *(b), compactness.* Suppose the statement failed. Then each pair J = (S_J, Z_J) of finite sets would have a v_J trivial on k, contracted by all of S_J, with no frame of Z_J orthogonal for it.
   - Order the pairs by inclusion, and take an ultrafilter U containing every {J′ : J′ ≥ J}.
   - Each capped motion lies in S_J for U-almost all J, so (a) gives F orthogonal for U-almost all v_J.
   - F ∈ Z_J for U-almost all J, so one J has both: a contradiction.

**Checks.**

- *n = 0.* S = ∅ and Z = {(∅, 1)} (2.2, Checks).
- *The test must exclude valuations.* Let k be infinite and A = k[t].
  - A p-basis (y) of k(t) is orthogonal for −ord_(t−a) exactly when ord_(t−a)(y) is prime to p: the residue field k is perfect, so the p-monomials must have values in distinct classes mod p.
  - A fixed y has that property at finitely many a only. So no finite Z serves all the valuations −ord_(t−a), a ∈ k.
  - Hence, for every M, the finite S of the statement fails to contract −ord_(t−a) for all but finitely many a. For instance, the Taylor shift contracts −ord_(t−a) only at costs ≤ −1, and a cap whose cost function is v ↦ v(t) − v(1) charges cost 0 at every a ≠ 0.

*Status:* T1 given (AC).

### Examples

On k(t) with A = k[t] and v = −ord_t, the shift of t by 1, with the cost function u ↦ value_u(t), is a capped motion for M = {t} (4.1): it is polynomial on k[t], so it has a cutoff and is algebraic, and u(σ_1 t) + value_u(t) = u(t). v is Abhyankar, rank one at the scale R = 1 (4.2–4.3), and (t, 1) is the orthogonal frame (4.4).

### Dependencies

4.1 needs 1.5, 2.1, 2.2, 3.1–3.3, ResolutionInPositiveCharacteristicPartV §2.1, LocalFieldsRamificationPartII §5.7 and DerivedDeRhamCohomology §0.27. 4.2 needs 1.1, 1.2, 1.4, 3.1 and 4.1. 4.3 needs 1.2, 1.4, 1.5, 3.1, 4.1 and 4.2. 4.4 needs 1.5, 1.6, 2.2–2.4, 3.3, 4.1, 4.3 and ResolutionInPositiveCharacteristicPartV §2.1.

## Layer 5: Simultaneous refinement

This layer makes the orbits of finitely many motions uniform over an arbitrary family, carries orthogonal frames back along them, and assembles the refinement theorem by rounds bounded by the symbol height.

### 5.1 Uniform cutoff and adjusted costs

Let A be finitely generated over k with fraction field K, and ι finite. Let σ_i (i ∈ ι) be algebraic formal motions of A, and X a set, with k, K, ι and X in one universe. Let m_x be log valuations of K, c_(x,i) costs, and L ⊆ A finite.

For M ⊆ K and D ∈ ℕ, (σ, m_x, c_x) *respects (M, D)* when every word of degree ≤ D has weighted value ≤ m_x(f) on every f ∈ M.

(OAI26lib, S/OrbitCutoff/Stabilization.lean: uniform_cutoff; S/OrbitCutoff/Tensor.lean; S/Costs.lean: AdjustedCosts, exists_adjustedCosts.)

Prove:

- (i) *(values in any linearly ordered abelian group.)* Suppose each σ_i has a cutoff on s ⊆ X at (m, c_(·,i)) for L. There are a finite M with L ⊆ M ⊆ A and D ∈ ℕ with this property. On t = {x ∈ s : (σ, m_x, c_x) respects (M, D)}, some μ_x form a uniform orbit (σ, m, c, μ) with μ_x = m_x on M.
- (ii) *(values in 𝕍.)* Let ι′ ⊆ ι be the *new* letters. Suppose every old letter contracts every m_x at its cost, and every σ_i has a cutoff on X at (m, c_(·,i)) for L. There are costs d_(x,i) ≤ c_(x,i), equal for old letters, log valuations μ_x, and a finite N with L ⊆ N ⊆ A, with four properties:
  - *uniformity:* (σ, m, d, μ) is a uniform orbit on X;
  - *agreement:* μ_x = m_x on L;
  - *progress:* let x ∈ X and u be a log valuation with μ_x ≤ u on A, u = μ_x on N, and every σ_i contracting u at d_(x,i). Then either d_x = c_x, or some new i has d_(x,i) < c_(x,i) together with some f ∈ N, f ≠ 0, and j > 0 with u(f) ≤ u(σ_(i,j) f) + j·d_(x,i);
  - *formulas:* let g_x be log valuations with g_x = μ_x on N and every σ_i contracting g_x at d_(x,i), and P a set of parameters. If every x ↦ c_(x,i) is a common-maximum formula on X with parameters P and the entries of (m, g) on A, then so is every x ↦ d_(x,i).

*Needs:* §§1.5, 3.1, 3.4, 3.6; ResolutionInPositiveCharacteristicPartV §2.2; Mathlib `TensorProduct`, `Algebra.FiniteType`.

Route:

1. *(i), windows* (outline, along OAI26lib). A window is a list of letter slots. On K ⊗_k A, for each window, a valuation computes the largest weighted value of the words fitting it. The cutoffs make it attained in bounded degree.
2. *(i), shortening and realisation.* On a sum of r simple tensors, words of length ≤ r dominate, by Leibniz shortening. The coefficients of the words fitting a window vanish on the kernel of a K-algebra map from K ⊗_k A to an algebra of transcendence degree at most the length of the window, because the letters are algebraic. (S/OrbitCutoff/Window.lean, Shortening.lean and WindowRealization.lean, taken by statement.)
3. *(i), stabilisation.* Among windows of length ≤ H, with H > trdeg_K(K ⊗_k A), take a longest one whose valuation ends a chain of persistent strict increases of window valuations, as long as the window.
   - It has length < H, by 3.6(i) with ψ the identity.
   - A slot added to it cannot shrink the common kernel of its coefficients, since shortening would give a further persistent increase. So it cannot raise its valuation, by 3.6(i) with ψ the map above.
   - A window stable under adding a slot bounds all words.
4. *(i), conclusion.* Each step holds for all x ∈ s that pass finitely many tests, a filter on X, and finitely many steps are used. This yields (M, D), and 3.4(iii) gives the orbit.
5. *(ii), discounts.* Apply (i) to s′ = {(x, t) : t ≥ 0} with costs c_(x,i) − t on the new letters; cutoffs pass to smaller costs. At x, let t(x) be the largest of 0 and the *bids*. A bid is (value_(m_x)(σ_w f) + cost_x(w) − value_(m_x)(f)) divided by the degree of w in new letters, for f ∈ M and words w of degree ≤ D that contain a new letter and have σ_w f ≠ 0. There are finitely many.
6. *(ii), the data.* At discount t(x) every test holds; words of old letters pass by contraction. Put:
   - d_(x,i) = c_(x,i) − t(x) for new i;
   - μ_x the orbit of (i) at (x, t(x));
   - N = {σ_w f : f ∈ M, degree w ≤ D}, which contains M ⊇ L.
7. *(ii), progress.* If t(x) > 0, a bid is tight. Its word has weighted value m_x(f) at (m_x, d_x), hence ≥ u(f) at u, because m_x ≤ μ_x ≤ u on A and u = m_x on M. Contraction makes this an equality. Then every letter of the word, a new one among them, has equality at positive order on a nonzero coefficient σ_(w′) f, where w′ is a suffix of w; that coefficient lies in N.
8. *(ii), formulas.* Each bid has a tropical bound pair with the same expression in g: an entry plus common-maximum costs, minus value(f), on which m and g agree, over an integer. That expression is ≤ t(x) by contraction, and t is the largest of 0 and the bids. So t and d = c − t are common-maximum formulas.

**Checks.**

- *No letters.* For ι = ∅, μ = m, M = L and D = 0 satisfy (i).
- *No new letters.* If ι′ = ∅, every letter contracts every m_x. Then μ_x = m_x is its own orbit (3.4(a)), d = c, and progress holds by its first alternative.

*Status:* (i) T2 (windows, shortening and realisation, taken by statement); (ii) T1 from (i).

### 5.2 Frames carried back along uniform orbits

Let p = `ringChar k` be prime, ι finite, and (σ, m, c, μ) a uniform orbit on s (3.4). Let g_x be log valuations, for x ∈ s, with μ_x ≤ g_x on A and every σ_i contracting g_x at c_(x,i).

Prove: if a finite set of Cartier frames of A contains, for each x ∈ s, one adapted to (μ_x, g_x), then a finite set of Cartier frames of A contains, for each x ∈ s, one adapted to (m_x, g_x). (OAI26lib, S/CartierFrame/OrbitTransfer.lean: exists_finite_adaptedPairs_of_orbitOn.)

*Needs:* §§2.1, 2.2, 2.4, 3.1, 3.4; ResolutionInPositiveCharacteristicPartV §2.1.

Route (outline, along OAI26lib):

1. *The determinant.* Fix F = (x, d) adapted to (μ, g). The derivations δ_j = d^p·∂_j preserve A, and det(δ_j x_i) = d^(p·n). Orthogonality gives g(∂_j f) + g(x_j) ≤ g(f) (2.4). So this determinant attains its bound at g, and also at μ, since μ(d) = g(d).
2. *Words.* The values μ(d) and μ(det) are attained from m by words of degree at most the uniform bounds.
3. *Expansion.* A Taylor coefficient of a determinant expands with rows moved by Taylor coefficients of the motions and columns by derivations conjugated through them, and some term attains the bound (S/CartierFrame/OrbitTransfer.lean, taken by statement).
4. *Induction along the word.* It reaches the empty word. There, a tuple y whose Jacobian determinant attains the bound at m is a p-basis orthogonal for g (2.4(i), (iii)).
5. *The denominator.* Let e be a conductor for p-th roots with m(e) = g(e), obtained from the word on d. Then e·det^(n(p−1)) is a denominator in A with the same value at m and g.
6. *Finiteness.* Finitely many words of bounded degree give finitely many frames, for all x at once.

**Checks.**

- *The trivial orbit.* For ι = ∅, μ = m, and the conclusion is the hypothesis.
- *n = 0, k perfect.* Every frame is (∅, d). A is algebraic over the perfect k, hence a perfect field, and so is K. So the empty family is a p-basis of K, 1 is a denominator, and the frame (∅, 1) is adapted to every pair, as m(1) = g(1) = 0. Perfectness of K alone is not enough: for k = A = 𝔽_p(s) inside its perfect closure K, a denominator d ∈ A needs d·s^(1/p) ∈ k, so d = 0, and A has no frame.

*Status:* T2 (the conjugated derivations and the expansion of the determinant, S/CartierFrame/OrbitTransfer.lean, taken by statement).

### 5.3 Extension data and refinements

Let k, K, ι and X be in one universe, A ⊆ K a k-subalgebra, ι and X sets.

- *Extension data* (`ExtensionData`). These are log valuations v_x : K → 𝕍 trivial on k (x ∈ X), a finite set M ⊆ A of *marks*, formal motions σ_i of A (i ∈ ι) and costs c_(x,i) ∈ 𝕍. Every σ_i contracts every v_x at c_(x,i), is algebraic, and has a cutoff on X at (v, c_(·,i)) for M (3.1).
- *Refinements.* Log valuations g_x : K → 𝕍 (x ∈ X) *refine* the data (`ExtensionData.Refines`) when:
  - v_x ≤ g_x on A and v_x = g_x on M;
  - every σ_i contracts g_x at c_(x,i);
  - for every f ∈ A, the function x ↦ value_(g_x)(f) has a common-maximum formula on X (1.5), with parameters the functions x ↦ c_(x,i) (i ∈ ι) and the entries of (v, g) on A.

(OAI26lib, S/Extension.lean: ExtensionData, Refines.)

Prove:

- (a) The data refine themselves (g = v).
- (b) Refinements are trivial on k.
- (c) *Composition.* Let q = (μ, N, σ′, d) be extension data with letters ι⁺ ⊇ ι, the old letters unchanged, d_(x,i) = c_(x,i) for i ∈ ι, N ⊇ M, v_x ≤ μ_x on A and v_x = μ_x on M. Let g refine q. Suppose that every x ↦ d_(x,i) (i ∈ ι⁺) has a common-maximum formula, and every entry pair of (μ, g) on A is a tropical bound pair, with parameters the x ↦ c_(x,i) (i ∈ ι) and the entries of (v, g) on A. Then g refines the given data.

*Needs:* §§1.1, 1.5, 3.1; ResolutionInPositiveCharacteristicPartV §2.2.

Route:

1. *(a)* (x ↦ value_(v_x)(f), x ↦ value_(v_x)(f)) is an entry pair of (v, v), so it is a tropical bound pair whose two members coincide.
2. *(b)* 1.1(c).
3. *(c)* v_x ≤ μ_x ≤ g_x on A, and v_x = μ_x = g_x on M ⊆ N. The letters of ι contract g_x at d_(x,i) = c_(x,i). The formulas of g over q become formulas over the given data by substitution, 1.5(d).

**Checks.**

- *X empty.* Every family refines the data, vacuously.

*Status:* definitions T1.

### 5.4 Simultaneous refinement

*Given (AC).* Let k be a perfect field of characteristic p > 0 and K a field over k, essentially of finite type over k. Let A ⊆ K be a finitely generated k-algebra with fraction field K, ι finite and X any set, all in one universe. Assume (AC)_k, and let extension data (v, M, σ, c) be given (5.3).

Prove `exists_refinement`: there are log valuations g_x refining the data and a finite set Z of Cartier frames of A such that, for every x, some F ∈ Z is adapted to (v_x, g_x). That is, F is orthogonal for g_x and v_x(d_F) = g_x(d_F).

This is the statement that ResolutionInPositiveCharacteristicPartII takes as the first of its two named inputs. There, the valuations are m(x), the marks L, the costs c(x, i) and the value field 𝕍. Its tropical bound pairs and common-maximum formulas are those of 1.5. (OAI26lib, S/Extension.lean: refinement_step, exists_refinement.)

*Needs:* §§1.1, 1.5, 2.2, 3.1, 3.4, 3.5, 4.1, 4.4, 5.1, 5.2, 5.3; ResolutionInPositiveCharacteristicPartV §§2.1 and 2.2.

Route:

1. *One round, the new letters.* 4.4 for M gives S and Z. Choose L finite with M ∪ {d_F : F ∈ Z} ⊆ L ⊆ A such that every cost of S is PL in the values on L (1.5(b)). The letters are ι ⊔ S, with costs c_(x,i) on ι and c(v_x) on S.
2. *One round, cutoffs.* The S-letters have cutoffs on X at these costs for L. A test u ≥ v_x on A with u = v_x on L is trivial on k (1.1(c)). So the cap's cutoff at u applies, and its cost at u equals its cost at v_x.
3. *One round, the new data.* 5.1(ii) with S new gives d, μ and N. The data q = (μ_x, N, ι ⊔ S, d) are extension data: the orbit is contracted (3.4(i)), and cutoffs pass to μ_x (3.1(d)).
4. *One round, refinement.* Let g refine q. Then g refines the given data:
   - v_x ≤ μ_x ≤ g_x on A, and v_x = μ_x = g_x on L ⊇ M;
   - d = c on ι;
   - the S-costs are common-maximum formulas in (v, g), being PL in values on L, where v_x = g_x; d is one too, by 5.1(ii);
   - substitution (5.3(c)) with the tropical bound pairs of 3.4(iv) gives formulas over the given data.
5. *One round, the dichotomy.* For each x, one of two things holds.
   - d_x = c_x on S. Then every member of S contracts g_x at its cost, since cost(g_x) = cost(v_x). Some F ∈ Z is orthogonal for g_x, and adapted to (μ_x, g_x), as d_F ∈ L ⊆ N.
   - Some cap s ∈ S has d_(x,s) < cost_s(g_x) and contracts g_x at d_(x,s). It bounds the marks M at its cost (4.1), and it has equality at positive order on a nonzero f ∈ N. So 3.5(ii) gives h_(g_x)(M) + 1 ≤ h_(g_x)(N).
6. *Induction on r.* Any data have a refining g and a finite Z such that, for each x, h_(g_x)(M) + r ≤ n or some F ∈ Z is adapted to (v_x, g_x).
   - For r = 0, take g = v and Z = ∅ (3.5(i)).
   - Step: the round gives q and Z, the induction for q gives g and W, and g refines the data.
   - For each x, either the heights add up, h(M) + 1 + r ≤ h(N) + r ≤ n, or a frame of Z ∪ W is adapted to (μ_x, g_x).
   - In the second case, 5.2 carries the frames of Z ∪ W to a finite set adapted to (v_x, g_x). Its hypotheses are the uniform orbit (σ, v, d, μ) of 5.1(ii), μ_x ≤ g_x on A, and the letters contracting g_x at d.
7. *Conclusion.* n is finite, and r = n + 1 excludes the first alternative.

**Checks.**

- *X empty.* Nothing is to be refined, and Z = ∅.
- *n = 0.* g = v and Z = {(∅, 1)} (2.2, Checks).
- *An assumed hypothesis.* "K essentially of finite type over k" follows from the others: K is a localisation of the finitely generated A. "K of characteristic p" follows from k ⊆ K.

*Status:* T1 from the statements of 3.4, 4.1, 5.1 and 5.2, given (AC).

### Examples

For the line, A = k[t], with one valuation v = −ord_t, no motions and M = {t}: g = v refines, and Z = {(t, 1)} (5.3–5.4).

### Dependencies

5.1 needs 1.5, 3.1, 3.4, 3.6 and ResolutionInPositiveCharacteristicPartV §2.2. 5.2 needs 2.1, 2.2, 2.4, 3.1, 3.4 and ResolutionInPositiveCharacteristicPartV §2.1. 5.3 needs 1.1, 1.5, 3.1 and ResolutionInPositiveCharacteristicPartV §2.2. 5.4 needs 1.1, 1.5, 2.2, 3.1, 3.4, 3.5, 4.1, 4.4, 5.1, 5.2, 5.3 and ResolutionInPositiveCharacteristicPartV §§2.1 and 2.2.

## Downstream consumers

- **ResolutionInPositiveCharacteristicPartII** takes 5.4 as the first of its two named inputs for the graded affine statement of ResolutionInPositiveCharacteristic. Its own argument uses the cases it needs of seven statements here:
  - 3.2 (a shift exists and is algebraic);
  - 3.3(ii) (shifts contract);
  - 3.4(i)–(iii) (orbit valuations and uniform orbits);
  - 3.3(iii) with 2.4(iii) (contracting shifts give orthogonal frames);
  - 3.6(ii) (agreement on independent symbols);
  - 5.2 (frames carried back along orbits);
  - 3.4(iv) (tropical bounds for orbits).

  They are owned here, at the generality stated here and with the routes and statuses given here. The log valuations, formal motions and extension data its argument works with are those of 1.1, 3.1 and 5.3.
- **ResolutionInPositiveCharacteristicPartIV** begins the route of the named statement (AC)_k of 4.2, and **ResolutionInPositiveCharacteristicPartVII** completes it: its §7.3 proves (AC)_k for every perfect field of prime characteristic. By 4.2(a), the statement for one complement of O(R), for each R > 0, gives it for every complement. ResolutionInPositiveCharacteristicPartVII uses the value field, log valuations, graded rings and Abhyankar valuations (1.1, 1.2), the scales (1.4), orthogonal p-monomials and Cartier coefficients (2.1), formal motions and contraction (3.1) and capped motions (4.1).
- **DivisorClassesOnSurfacesOverFiniteFields** is reached through ResolutionInPositiveCharacteristicPartII and ResolutionInPositiveCharacteristic, as in the Summary.

## Scope and ownership

This roadmap owns:

- the scales α_R and β_R of ℝ*, piecewise-linear formulas, the substitution of tropical bound pairs, and ultralimits of log valuations with transfer of PL comparisons (Layer 1);
- orthogonal p-monomials of finite families, denominators for finite p-bases and their existence, the criterion "Abhyankar ⇔ orthogonal p-basis", and the log-volume calculus (Layer 2);
- formal motions with costs, contraction, cutoffs and algebraicity; shifts along a p-basis; words, orbit valuations and uniform orbits; the symbol height; chains of valuations and agreement on symbols (Layer 3);
- capped motions, the named statement (AC)_k, the rank induction and the finite orthogonality test (Layer 4);
- uniform cutoffs, adjusted costs, frames carried back along orbits, extension data and the simultaneous refinement theorem given (AC) (Layer 5).

Log valuations (1.1), log volume (2.4), formal motions (3.1), words and orbit valuations (3.4) and extension data (5.3) have one owner, this roadmap, at the generality stated above: ResolutionInPositiveCharacteristicPartII, a consumer, works with them and cites them from here. Graded rings of valuations with weighted Gauss valuations, Jacobians and lifts along p-bases of fields, and valuation p-bases of function fields are owned, for this roadmap and its consumers alike, by the three supplier sections of the Conventions, LocalFieldsRamificationPartII §5.7, DerivedDeRhamCohomology §0.27 and DefectOfValuedFields §8.5.

Elsewhere:

- *The route of (AC)_k*, and any unconditional form of 4.3(iii), 4.4 or 5.4, are outside this roadmap. The route begins in ResolutionInPositiveCharacteristicPartIV, and ResolutionInPositiveCharacteristicPartVII proves (AC)_k.
- *ResolutionInPositiveCharacteristicPartII* owns weights, marked algebras, valuation families, ideal values and the deduction of the graded affine statement. *ResolutionInPositiveCharacteristic* owns that statement and the log resolution statement.
- *The realisation of valuation rings by infinitesimal hyperreal values* is the case R = O of the domination theorem of ResolutionInPositiveCharacteristicPartV §1.3, which proves it through Mathlib's Hahn embedding. 1.3 states that case and derives it.
- *Cartier coefficients, Cartier frames, their orthogonality and adapted pairs* belong to ResolutionInPositiveCharacteristicPartV §2.1, and *tropical bound pairs and common-maximum formulas*, with their induction principle and the bound f ≤ f′, to ResolutionInPositiveCharacteristicPartV §2.2. Here frames are read for every k-subalgebra, orthogonality for every finite family and denominators for every finite p-basis (2.1, 2.2).
- *p-bases of commutative rings with p·1 = 0* belong to the section of DerivedDeRhamCohomology Layer 0 on p-bases of local rings and regularity over a perfect field.
- *The expansion lemmas* of the library's Cartier frames and the Cartier filtration belong to ResolutionInPositiveCharacteristicPartV (its §3.1 for the filtration). The route of 4.1(i) takes the stable subspace it needs, for a p-basis that need not lie in A, by statement from OAI26lib, and compares it with ResolutionInPositiveCharacteristicPartV §3.1(c).
- *The finite-test corollaries* of LV/AbhyankarExtension.lean that no step here uses are not treated in this roadmap.
- *p-bases of fields* belong to DerivedDeRhamCohomology §0.23 and Tau Ceti. *Jacobians, Hasse–Schmidt lifts and transcendence bases* belong to DerivedDeRhamCohomology §0.27 (Exact supplier contracts, below).
- *The graded ring of a valuation and Gauss valuations with a weight* belong to LocalFieldsRamificationPartII §5.7 (Exact supplier contracts, below). *The Gauss valuation of weight 1*, with its value group and its residue field, is ClassicalAdicEtaleCohomology §5.3, which that section cites for t = 1. *The Abhyankar inequality* is LocalFieldsRamificationPartII §5.3.
- *Function fields without transcendence defect* belong to DefectOfValuedFields §8.1. *Valuation p-bases of function fields* belong to DefectOfValuedFields §8.5 (Exact supplier contracts, below).
- *Hasse–Schmidt derivations* belong to JetSchemesAndArcSpaces §0.2.
- *Hyperreals, Archimedean classes, standard parts and the Hahn embedding* are Mathlib's.
- *The valuation ring of a valuation of a field and its maximal ideal, and the realisation of a valuation subring by its own valuation*, 1.1(a) and (b), are Mathlib's; 1.1 cites them.
- *Compared, not used:*
  - coarsenings by convex subgroups (LocalFieldsRamificationPartII §§5.1–5.2), in 1.4;
  - the balls O(R) ⊇ o(R) of an ordered field as balls of its natural valuation (ValuationsOfOrderedFields §2.3(b)), in 1.4;
  - ℵ₁-saturation and divisible ordered abelian groups (SaturationAndQuantifierElimination §§0.4, 3.2), a second route to the embedding behind 1.3;
  - compactness of valuation spectra (AdicSpaces §1.2), in 1.6;
  - valuation bases (DefectOfValuedFields §0.3) and valuation p-bases in height one (PadicDifferentialEquationsAndRigidCohomology §RD.0.48), in 2.1;
  - height and rational rank (LocalUniformization §0.2), in 4.3.

## Exact supplier contracts

### From Mathlib

- *The value field.* `Hyperreal`, `Hyperreal.epsilon`, `Hyperreal.archimedeanClassMk_epsilon_pos`, `Hyperreal.coeRingHom` (the inclusion ℝ ⊆ ℝ*, through which ℝ* is an ℝ-vector space in 1.4), `Filter.hyperfilter`, `Ultrafilter`.
- *Archimedean classes and subspaces.* `FiniteArchimedeanClass`, `FiniteArchimedeanClass.mk`, `FiniteArchimedeanClass.closedBall`, `FiniteArchimedeanClass.ball`, `ArchimedeanClass.stdPart`, `Submodule.exists_isCompl`, `Submodule.projectionOnto`.
- *Valuations.* `Valuation`, `Valuation.IsTrivialOn`, `Valuation.zero_iff`, `Valuation.valuationSubring`, `Valuation.mem_valuationSubring_iff`, `Valuation.mem_maximalIdeal_iff` (1.1(a)), `ValuationSubring`, `ValuationSubring.valuation`, `ValuationSubring.valuationSubring_valuation` (1.1(b)), `ValuationSubring.ValueGroup`, and the logarithm and exponential `WithZero.log` and `WithZero.exp` of the multiplicative carrier.
- *Fields and algebras.* `PerfectField`, `Algebra.trdeg`, `Cardinal.toENat`, `AlgebraicIndependent`, `IsTranscendenceBasis`, `MvPolynomial.aeval`, `Algebra.FiniteType`, `Algebra.FiniteType.isNoetherianRing`, `Algebra.EssFiniteType`, `Algebra.IsAlgebraic`, `Algebra.adjoin`, `IsFractionRing`, `IsNoetherianRing`, `TensorProduct`.
- *Series and derivations.* `PowerSeries`, `Derivation`, `Matrix.det`.
- *Functions.* `Set.EqOn`.

### From Tau Ceti

- `TauCeti.IsPBasis` and `TauCeti.IsPBasis.fintypeBasis`: p-bases of fields and the basis of K over K^p they give, through which ResolutionInPositiveCharacteristicPartV §2.1 defines the Cartier coefficients (2.1).
- `TauCeti.IsPBasis.coordDerivation` and `TauCeti.IsPBasis.derivationEquiv`: the derivations dual to a p-basis, and the evaluation isomorphism of derivations (2.4).
- `TauCeti.isPBasis_iff_linearIndependent_and_span_D`: a family is a p-basis exactly when its differentials form a basis. DerivedDeRhamCohomology §0.27 uses it.

### From TauCetiRoadmap.LocalFieldsRamificationPartII

- §5.3: the Abhyankar inequality rr(Γ_L/Γ_K) + trdeg(κ_L/κ_K) ≤ trdeg(L/K). It is used over a trivially valued base field in the routes of LocalFieldsRamificationPartII §5.7 and DefectOfValuedFields §8.5, and in the route of ResolutionInPositiveCharacteristicPartV §1.3, cited in 1.3.
- §5.7, *the graded ring of a valuation and Gauss valuations*, a section of Layer 5 (composition and finite height). For a valuation v of a commutative ring B with values in a linearly ordered commutative group with zero, it defines the graded ring gr_v B = ⊕_γ {v ≤ γ}/{v < γ}, initial forms and principal symbols, and proves:
  - (a) gr_v B is a graded domain whose nonzero homogeneous elements are the symbols, with sym(xy) = sym(x)·sym(y), and a graded k-algebra when v is trivial on a field k ⊆ B;
  - (b) for v trivial on k, elements with algebraically independent symbols are algebraically independent, so trdeg_k gr_v B ≤ trdeg_k B;
  - (c) for a field K over k, trdeg_k gr_v K = rr(Γ_v) + trdeg_k κ_v;
  - (d) for a field, coarsening along an order-preserving homomorphism does not lower trdeg_k gr, and a homomorphism injective on the value group only regrades;
  - (e) for a valuation u of a field K and a nonzero weight t, u_t(Σ_j a_j·X^j) = max_j u(a_j)·t^j is a valuation of K[X] and K(X), with value group generated by that of u and t.

  Used in 1.2, 3.5, 3.6 and 4.1, read in the log convention through the carrier of the Conventions. Its clause (e) at t = 1 is the Gauss valuation of ClassicalAdicEtaleCohomology §5.3.

### From TauCetiRoadmap.ClassicalAdicEtaleCohomology

- §5.3: the Gauss valuation of a valuation ring on K(X), max_i |a_i| on polynomials, its multiplicativity, its value group and its residue field κ(X̄). LocalFieldsRamificationPartII §5.7 cites it for the weight t = 1 in its clause (e); it is used nowhere else here.

### From TauCetiRoadmap.DerivedDeRhamCohomology

- §0.23: p-bases of fields, and their characterisation by differentials (2.1).
- §0.27, *p-bases of fields: Jacobians, Hasse–Schmidt lifts and transcendence bases*, a section of Layer 0 (André–Quillen criteria and local differential algebra). For a field K of characteristic p with a finite p-basis x and dual derivations ∂_1, …, ∂_N:
  - (a) an N-tuple y is a p-basis exactly when det(∂_j y_i) ≠ 0, with the chain rule for these Jacobians;
  - (b) for a perfect subfield k, every k-algebra map from K to B/I, for a k-algebra B of characteristic p complete and separated for an ideal I, lifts uniquely to K → B with prescribed lifts of the images of the x_i; in particular the shift τ : K → K⟦T⟧, τ(x_i) = x_i + T, τ(x_l) = x_l for l ≠ i, exists and is unique;
  - (c) for k perfect and K/k finitely generated, a finite family is a p-basis exactly when it is a separating transcendence basis, and every p-basis has trdeg(K/k) elements.

  Used in 2.4 ((a)), 3.2 ((b), (c)), 4.1 ((c)) and DefectOfValuedFields §8.5 ((c)).

### From TauCetiRoadmap.DefectOfValuedFields

- §8.1: function fields without transcendence defect, the equality case of the Abhyankar inequality (1.2, 2.3).
- §8.5, *valuation p-bases of function fields over a perfect field*, a section of Layer 8 (valued function fields without transcendence defect). For a valued field K of characteristic p, a *valuation p-basis* is a p-basis of K whose p-monomials form a valuation basis of K over K^p (§0.3); when [K : K^p] is finite, one exists exactly when K is inseparably defectless (§2.5). For k perfect of characteristic p, K/k finitely generated with n = trdeg(K/k) and a valuation ring V ⊇ k of K:
  - (a) [K : K^p] = p^n ≥ (Γ_K : pΓ_K)·[κ_K : κ_K^p];
  - (b) K has a valuation p-basis for V exactly when (K, V)/(k, trivial) is without transcendence defect, and then every valuation p-basis has n elements;
  - (c) multiplying the members of a valuation p-basis by nonzero p-th powers gives one, so one can be chosen in any subring of K with fraction field K.

  Used in 2.3, through (b) and (c).

### From TauCetiRoadmap.JetSchemesAndArcSpaces

- §0.2: Hasse–Schmidt derivations of infinite order as algebra maps into power series. A formal motion is one with D_0 = id whose components preserve A (3.1).

### From TauCetiRoadmap.ResolutionInPositiveCharacteristicPartV

- §1.3, its clause (c), *domination*: for fields k ⊆ K with trdeg(K/k) finite and a local k-subalgebra R of K, a log valuation x of K with values in 𝕍, infinitesimal at nonzero elements, with x ≤ 0 on R and f⁻¹ ∈ R whenever f ∈ R and x(f) = 0. Used for R a valuation ring containing k in 1.3, and through it in 1.6. That roadmap takes k and K in one universe; 1.3 applies it to the image of k in K.
- §2.1: for a field K of characteristic p and a finite p-basis x of K (Tau Ceti `TauCeti.IsPBasis`), the Cartier coefficients C_e with f = Σ_e C_e(f)^p·x^e, additive, with C_e(a^p·f) = a·C_e(f) and C_e(x^(e′)) = δ_(e,e′) (its clause (a)); Cartier frames of a k-subalgebra A (a p-basis x_1, …, x_n ∈ A of K with n = trdeg(K/k), and a nonzero denominator d ∈ A with d·C_e(f) ∈ A for f ∈ A); their orthogonality for a log valuation; adapted pairs; and, for frames, the form of orthogonality with the maximum (its clause (c)). Used in 2.1, 2.2, 2.3, 2.4, 4.1, 4.4, 5.2 and 5.4. That roadmap fixes A with fraction field K and n finite; its definition uses neither beyond the length n, and frames are read here for every k-subalgebra A (2.2). It allows adapted pairs (m, g) with m any function on K; here m is a log valuation.
- §2.2: tropical bound pairs on a subset, for parameters and entries with values in a linearly ordered ℚ-vector space, and common-maximum formulas; the induction principle (its clause (a)); the bound f ≤ f′ when every entry has m ≤ g (its clause (b)); and closure of common-maximum formulas under sums, maxima, ℚ-linear combinations and negation. Used with values in 𝕍 in 1.5, 3.4, 5.1, 5.3 and 5.4.

## References

- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean, commit 25d68c0 (the update of December 19, 2026), Lean 4 with Mathlib. Files are cited by short name and declaration in each section. Machine-written and unrefereed; read as text.
