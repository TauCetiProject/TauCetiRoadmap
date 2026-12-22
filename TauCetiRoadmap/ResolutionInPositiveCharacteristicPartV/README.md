# Roadmap: resolution in positive characteristic, part V

**Summary.** This roadmap serves two end goals that DivisorClassesOnSurfacesOverFiniteFields states given named inputs: line-bundle classes span the Frobenius-fixed part of ℓ-adic H²(1) for smooth projective schemes of dimension at most two over a finite field, and the Tate–Shafarevich group of an abelian variety over a global function field is finite, with the rank and leading-coefficient formula. It reaches them through ResolutionInPositiveCharacteristicPartII, which derives the graded affine statement of ResolutionInPositiveCharacteristic from two named inputs, and through ResolutionInPositiveCharacteristic, where that statement implies the log resolution statement named as an input of the second goal; this part proves the second of Part II's inputs.

The setting is a field K over a field k; Cartier frames and regularity need k perfect of prime characteristic p. A *marked algebra* is a finitely generated k-subalgebra A of K, with fraction field K, carrying a real-valued weight, finitely many homogeneous generators and a nonempty set of them called marks, with A smooth off the *boundary* the marks span. A *centred valuation* is a valuation of K with infinitesimal hyperreal values whose valuation ring contains A. A *valuation family* attaches to each centred valuation a valuation between its tilt and the weight; a *finite cover* gives its values by common-maximum formulas and provides finitely many Cartier frames, p-bases of K inside A with a denominator, that serve every centred valuation.

The headline theorems:

- *Resolving centres.* If k is perfect of prime characteristic p, K is essentially of finite type over k and a valuation family over a marked algebra has a finite cover, then for some finite set S of homogeneous elements of A the nonzero span A·S resolves the boundary: the two are units for the same local algebras containing A, and every blow-up point of A·S is formally smooth over k with monomial boundary ideal.
- *The ample refinement.* With values in any linearly ordered ℚ-vector space, an anchored frame of integer characters with bounds has, for every finite set of comparisons, a refinement with bounds that respects them and has an ample degree.
- *Regular centres.* If k is perfect of characteristic p, a presentation of a marked algebra with a compatible frame that has an ample degree θ and vector bounds gives a resolving centre: the span of the monomials of character θ resolves the boundary.
- *Bounded Cartier expansions.* If k is perfect of characteristic p, a Cartier frame of A and a generating space V give, for each N, finitely many monomials that span each element of Vᴺ by monomials of no larger value, for every valuation trivial on k for which the frame is orthogonal.

Neighbours. ResolutionInPositiveCharacteristicPartII consumes the resolving-centre theorem and shares the vocabulary of the first two layers. ResolutionInPositiveCharacteristic supplies spans, localisations, blow-up points and resolving. DerivedDeRhamCohomology supplies p-bases of fields and of local rings, with regularity over a perfect field; PurityForFlatCohomology supplies semilinear systems over a field with finite fixed field.

## How to read the build

Layers 1 and 2 state the shared vocabulary, from weights to ideal values. Layer 3 expands elements along a Cartier frame by monomials of bounded value. Layer 4 is the combinatorics of frames of characters, ending in the ample refinement. Layer 5 builds an anchored presentation from a finite cover and makes it ample. Layer 6 shows that the blow-up points of the centre are saturated, and Layer 7 shows that they are regular with monomial boundary and assembles the resolving centre.

## Conventions

- **Fields and universes.** k is a field and K a field over k. k, K and every index set lie in one universe.
  - p is a prime. Where a statement says "of characteristic p", it means that K has characteristic p (Mathlib `CharP K p`); then so does its subfield k.
  - k is perfect wherever a statement says so (Mathlib `PerfectField`).
  - n = trdeg(K/k) is Mathlib `Algebra.trdeg`, read as a natural number. It is finite whenever it is used.
- **The value field.** 𝕍 is Mathlib's hyperreal field ℝ* (`Hyperreal`), an ordered field containing ℝ. It is the ultrapower of ℝ along a nonprincipal ultrafilter on ℕ.
  - a ∈ 𝕍 is *infinitesimal* when 0 < mk(a) for Mathlib's Archimedean class `ArchimedeanClass.mk`, the way Mathlib measures infinitesimals, as in `Hyperreal.archimedeanClassMk_epsilon_pos`. The class of 1 is 0, so this says that n·|a| < 1 for every natural number n, that is, |a| < r for every real r > 0.
  - ε is Mathlib `Hyperreal.epsilon`, a positive infinitesimal.
- **Log valuations.** Let Γ be a linearly ordered abelian group. A log valuation of a ring R with values in Γ is a map v : R → Γ ∪ {⊥} with v(0) = ⊥, v(1) = 0, v(xy) = v(x) + v(y) and v(x + y) ≤ max(v(x), v(y)).
  - It is the negative of an additive valuation. Its carrier is Mathlib `Valuation R (WithZero (Multiplicative Γ))`: the log value of a nonzero element f is `WithZero.log` of the valuation of f, and `WithZero.exp` goes back. Its valuation ring is {v ≤ 0}.
  - In that multiplicative reading, sums of log values are products, v(f) ≤ 0 is "the valuation of f is at most 1", and v(f) < 0 is "below 1".
  - On a field, v(x) = ⊥ only for x = 0.
  - v ≤ w on A means v(f) ≤ w(f) for every f ∈ A.
  - v is trivial on k when v(c) = 0 for every nonzero c ∈ k (as in Mathlib `Valuation.IsTrivialOn`).
- **Monomials and characters.** For a family z = (z_i)_(i ∈ I) of nonzero elements of K and a ∈ ℤ^I with finite support, the Laurent monomial is z^a = ∏ z_i^(a_i).
  - ⟨a, w⟩ = Σ a_i w_i.
  - e_i is the i-th unit vector.
  - a ≥ 0 means every entry is ≥ 0. "a is supported on S" means a_i = 0 for i ∉ S.
  - When each index i carries a character char_i ∈ ℤ^T, char(a) = Σ_i a_i char_i.
- **The language of ResolutionInPositiveCharacteristic.** Algebras are k-subalgebras of K and subspaces are k-subspaces of K. Spans R·M, "a unit for R", "principal over R" and the ideal of A cut by M are those of ResolutionInPositiveCharacteristic §3.1. Localisations and domination are those of ResolutionInPositiveCharacteristic §3.2. "Smooth off", blow-up points, charts and "resolves" are those of ResolutionInPositiveCharacteristic §3.3, *smoothness off a subspace, resolving, and regularity*.
  - Its blow-up points are the section *points of the blow-up of a submodule of a field* that ResolutionInPositiveCharacteristic adds at the end of LocalUniformization Layer 2, as LocalUniformization §2.6.
  - Its monomial ideals and "part of a regular system of parameters" are the section *ideal sheaves monomial along a strict normal crossings support* that it adds at the end of SchemeAndStackFoundations Layer 4, as SchemeAndStackFoundations §4.26.
  - Formal smoothness is Mathlib `Algebra.FormallySmooth`.
- **Sections of suppliers written for this part.** Two general statements this part needs are sections at the ends of layers of suppliers, listed under *Exact supplier contracts* (below):
  - *semilinear systems over a field with finite fixed field*, PurityForFlatCohomology §5.11, at the end of its Layer 5;
  - *p-bases of local rings and regularity over a perfect field*, DerivedDeRhamCohomology §0.27, at the end of its Layer 0.
- **Vocabulary shared with ResolutionInPositiveCharacteristicPartII.** Layers 1 and 2 state the objects that this part and ResolutionInPositiveCharacteristicPartII both use: weights, marked algebras, centred valuations, tilts, Cartier frames, valuation families, finite covers and ideal values. Each is stated once, here.
- **Formal statements.** The companion Lean file states, in the namespace `TauCetiRoadmap.ResolutionInPositiveCharacteristicPartV`, the headline theorems 1.3(c), 2.4(b), 3.3, 4.7, 5.4, 5.5, 7.3 and 7.4, with the definitions of Layers 1–6 that they need. Log valuations are read multiplicatively there, as above, and Cartier frames rest on Tau Ceti's p-bases `TauCeti.IsPBasis` (2.1). Because a roadmap file cannot import another, the supplier notions the statements use are restated there under their names in this roadmap: `IsUnitFor`, `IsPrincipalOver` and `cutIdeal` (ResolutionInPositiveCharacteristic §3.1), `IsLocalizationOf` and `IsDominatedBy` (ResolutionInPositiveCharacteristic §3.2), `IsSmoothOff` and `Resolves` (ResolutionInPositiveCharacteristic §3.3), `IsBlowupPoint` (LocalUniformization §2.6) and `IsMonomialIdeal` (SchemeAndStackFoundations §4.26, *ideal sheaves monomial along a strict normal crossings support*).
- **Reading the library.** OAI26lib is the formal library of the repository openai/math at commit 25d68c0. Module paths are under lean/OAI, with these short names:
  - G = AlgebraicGeometry/Resolution/Graded and S = AlgebraicGeometry/Resolution/Simultaneous;
  - FR = RingTheory/Frobenius, LV = RingTheory/LogValuation and VF = RingTheory/ValueField;
  - LA = LinearAlgebra.

  The library is machine-written and unrefereed. It was read as text, and nothing in it was built. Its value field is its own fixed ultrapower of ℝ, while this roadmap uses Mathlib's ℝ*; the routes below use only that 𝕍 is an ordered field containing ℝ and ε. Locators name the file and its declarations.
- **Statuses.** Each section carries a status saying how complete its route is. *T1* means the route is complete along OAI26lib. *T2* means the statement is exact and its route is an outline; the OAI26lib files the section cites prove it (for 3.2 and 3.3, in the form with Γ fixed), and a section whose route here completes the outline says so. "T1 given …" means complete given the named statements. The sections of Layers 1 and 2 carry the statuses that ResolutionInPositiveCharacteristicPartII gives the same statements.

## Layer 1: Weights, marked algebras and centred valuations

This layer fixes the graded and valuative data of a marked algebra. It contains no characteristic hypothesis.

### 1.1 Weights

Define `Weight`. A *weight* of a k-subalgebra A ⊆ K consists of three pieces of data:

- a log valuation W of K with values in 𝕍, trivial on k, whose values at nonzero elements are real;
- a multiplicative map lead : K → K with lead 0 = 0, lead 1 = 1 and lead c = c for c ∈ k;
- k-linear components f ↦ f_d of K, one for each d ∈ 𝕍.

These are subject to the following conditions, for f ≠ 0 in the first four:

- f_(W(f)) = lead f;
- f_d = 0 when d > W(f);
- (lead f)_d is lead f when d = W(f), and 0 otherwise;
- (lead f · g)_d = lead f · g_(d − W(f)) for every g ∈ K;
- for f ∈ A: every f_d lies in A; (f_e)_d is f_e when d = e and 0 otherwise; and f is the sum of its finitely many nonzero components.

f is *homogeneous* when lead f = f (`Weight.IsHomogeneous`). (OAI26lib, G/Weight/Basic.lean: Weight, Homogeneous.)

Prove:

- (a) For f ≠ 0, lead f ≠ 0 and W(lead f) = W(f). The largest d with f_d ≠ 0 is W(f).
- (b) Products of homogeneous elements are homogeneous. A nonzero component f_d of f ∈ A is homogeneous with W(f_d) = d.
- (c) For f ≠ 0, W(f − lead f) < W(f), or f = lead f.

*Needs:* Mathlib `Valuation`, `Hyperreal`.

*API.*
- Homogeneous elements are closed under products and powers; 1 and the nonzero constants are homogeneous.
- lead is idempotent.

Route:

1. *(a)* lead f · lead f⁻¹ = lead 1 = 1. f_(W(f)) is nonzero and f_d = 0 above W(f).
2. *(b)* lead is multiplicative. For f ∈ A, (f_d)_e vanishes for e ≠ d, so by (a), W(f_d) = d and lead f_d = (f_d)_d = f_d.
3. *(c)* The components of f − lead f vanish at W(f) and above.

**Checks.**

- *The trivial weight.* W = 0 on K^×, lead the identity, f_0 = f and f_d = 0 for d ≠ 0. This is a weight of every A, and every element is homogeneous.
- *The degree weight.* For A = k[t] ⊆ k(t), take:
  - W(f) = deg f, the degree of the numerator minus that of the denominator;
  - lead f the ratio of leading terms;
  - f_d the term of degree d of the expansion of f in powers of t⁻¹.

  The homogeneous elements of A are the c·t^m. For f = 1 + t, f_1 = t = lead f and f_0 = 1, and W(f − lead f) = 0 < 1. For f = t and g = 1 + t, (t·g)_2 = t² = t·g_1, as the fourth condition asks.

*Status:* definitions T1.

### 1.2 Marked algebras and resolving centres

Define `MarkedAlgebra`. A *marked algebra* (A, W, G, M) consists of:

- a finitely generated k-subalgebra A ⊆ K with fraction field K;
- a weight W of A;
- a finite set G of nonzero homogeneous elements generating A as a k-algebra, with 1 ∈ G;
- a nonempty set M ⊆ G of *marks*.

A must be smooth off the *boundary* A·span(M) (ResolutionInPositiveCharacteristic §3.3). The marked algebra *has a resolving centre* (`MarkedAlgebra.HasResolvingCenter`) when, for some finite set S of homogeneous elements of A, A·span(S) ≠ 0 resolves the boundary over A. (OAI26lib, G/MarkedAlgebra/Basic.lean: MarkedAlgebra, boundary, HasResolvingCenter.)

Prove:

- (a) A is Noetherian.
- (b) K is essentially of finite type over k, and n = trdeg(K/k) is finite.

*Needs:* 1.1; ResolutionInPositiveCharacteristic §3.1 (units for R, principal spans over a local algebra); ResolutionInPositiveCharacteristic §3.3 (smoothness off a subspace, blow-up points, resolving); Mathlib `Algebra.FiniteType.isNoetherianRing`, `Algebra.EssFiniteType`, `Algebra.trdeg`.

*API.*
- The boundary is an ideal of A. It is the unit ideal when some mark is a unit of A. The converse can fail when A is not local (Checks).
- For a local algebra R ⊇ A, the boundary is a unit for R exactly when some mark is a unit of R. If R·span(M) = R, write 1 = Σ_i r_i·g_i with marks g_i and r_i ∈ R. As R is local, some r_i·g_i is a unit of R, and then so is g_i: this is the argument of ResolutionInPositiveCharacteristic §3.1(a), applied to the marks as generators.

Route: (a) is Mathlib's Hilbert basis theorem for finitely generated algebras. (b) K is the localisation of A at its nonzero elements, and a transcendence basis can be taken among the generators.

**Checks.**

- *Marks {1}.* The boundary is A, and S = {1} is a resolving centre:
  - A smooth off A means that every local localisation of A is formally smooth;
  - the blow-up points of A over A are these localisations;
  - the ideal they cut is the unit ideal, which is monomial with no parameters.
- *The line.* Let k be perfect, A = k[t] ⊆ k(t) with the trivial weight, G = {1, t} and M = {t}. Then:
  - the local localisations of k[t] at which t is a unit are regular, so A is smooth off (t);
  - S = {t} is a resolving centre, since the blow-up points of (t) are the local localisations of k[t];
  - the ideal cut by (t) at the origin is generated by the parameter t.
- *A unit boundary with no unit mark.* Let A = k[t] ⊆ k(t) with the trivial weight, G = {1, t, 1 − t} and M = {t, 1 − t}. The boundary (t, 1 − t) is A, since t + (1 − t) = 1, but neither mark is a unit of k[t]. At each local localisation R of k[t], the two marks are not both in the maximal ideal, since their sum is 1, so one of them is a unit of R. The local criterion holds; the global one does not.

*Status:* definitions T1.

### 1.3 Centred valuations and domination

Fix a marked algebra. A *centred valuation* (`MarkedAlgebra.IsCentred`; their set is `MarkedAlgebra.Centred`) is a log valuation x of K with values in 𝕍 that satisfies two conditions:

- its values at nonzero elements are infinitesimal;
- x ≤ 0 on A.

Its *depth* is depth(x) = −max_(f ∈ M) x(f) (`MarkedAlgebra.depth`). The *parameters* (`MarkedAlgebra.parameters`) are the function x ↦ depth(x) and the constant functions x ↦ W(f), for f ∈ K nonzero. (OAI26lib, G/MarkedAlgebra/Basic.lean: CenteredValuation, depth, exists_depth_eq_zero, exists_dominating, parameters; LV/Center.lean: exists_dominating.)

The *centre* of x on A is the ideal {f ∈ A : x(f) < 0}. In the multiplicative carrier of the Conventions it is Tau Ceti `Valuation.centerIdeal` of x on A: x ≤ 0 on A is the bound by 1 on A that it takes, and x(f) < 0 is a value below 1. It is prime by Tau Ceti `Valuation.isPrime_centerIdeal`.

Prove:

- (a) A centred valuation is trivial on k, and its depth is infinitesimal and ≥ 0.
- (b) The valuation that is 0 on K^× is centred, of depth 0.
- (c) *Domination* (`exists_dominating_valuation`). Let k ⊆ K be fields with trdeg(K/k) finite, and R a local k-subalgebra of K. Then some log valuation x of K with values in 𝕍 and infinitesimal values satisfies two conditions:
  - x ≤ 0 on R;
  - f⁻¹ ∈ R whenever f ∈ R and x(f) = 0.

  For R ⊇ A of a marked algebra, x is centred.

*Needs:* 1.2; LocalFieldsRamificationPartII §5.3 (the Abhyankar inequality); Mathlib `LocalSubring.exists_le_valuationSubring`, `ValuationSubring.valuation`, `FiniteArchimedeanClass`, `hahnEmbedding_isOrderedAddMonoid`, `Hyperreal.epsilon`, `Hyperreal.archimedeanClassMk_epsilon_pos`; Tau Ceti `Valuation.centerIdeal`, `Valuation.mem_centerIdeal`, `Valuation.isPrime_centerIdeal`.

*API.*
- depth(x) = 0 exactly when some mark has value 0 at x.

Route:

1. *(a)* c and c⁻¹ lie in A for c ∈ k nonzero. Each x(f), f ∈ M, is infinitesimal and ≤ 0.
2. *(c), the valuation ring.* Mathlib `LocalSubring.exists_le_valuationSubring` gives a valuation subring O of K dominating R. Its valuation is trivial on the field k ⊆ R.
3. *(c), finite rank.* By the Abhyankar inequality of LocalFieldsRamificationPartII §5.3, over the trivially valued k, the value group Γ of O has rational rank at most n. In Mathlib's order on Archimedean classes, a smaller class holds elements infinitely larger in absolute value, and 0 alone has the top class. Nonzero elements of distinct classes are ℤ-linearly independent, because in a relation the term of the smallest class dominates. So the classes of nonzero elements of Γ are finitely many, c₁ < ⋯ < c_s, with s ≤ n.
4. *(c), embedding into 𝕍.* Mathlib's Hahn embedding sends Γ, strictly monotonically and additively, into lexicographic Hahn series with real coefficients on these classes. The map Σ_i a_i·t^(c_i) ↦ Σ_i a_i·ε^i into 𝕍 is additive and strictly monotone, because ε^(i+1)/ε^i = ε is infinitesimal, and its values are infinitesimal.
5. *(c), the valuation x.* Let x be this composite applied to the valuation of O written additively, which is ≤ 0 on O ⊇ R. If f ∈ R and x(f) = 0, then f is a unit of O, so f ∉ m_O ∩ R = m_R, and f is a unit of R.

**Checks.**

- *A curve.* For K = k(t) and R = k[t] localised at (t), x = −ε·ord_t dominates R. It has x(t) = −ε < 0, and x = 0 at the units of R. On A = k[t] its centre is (t), whereas the valuation 0 on K^× of (b) has centre (0); the wrong sign, {f : x(f) > 0}, would contain no element of A.
- *Rank two needs two infinitesimal scales.* Take K = k(s, t), R = k[s, t] localised at (s, t), and O the ring of the lexicographic valuation with values (1, 0) at s and (0, 1) at t.
  - The route gives x(s) = −ε and x(t) = −ε².
  - Every s/tᵐ lies in O, and x(s/tᵐ) = −ε + m·ε² < 0.
  - No order-embedding of ℤ² with the lexicographic order lands in ℝ·ε, which is Archimedean.
- *Algebraic extensions.* If K is algebraic over k, (c) gives the valuation 0 on K^×, and the second condition says that R is a field: a local k-subalgebra of an algebraic extension is integral over k, hence a field.

*Status:* definitions T1; (b) and (c) T1. OAI26lib proves (c) another way (LV/Center.lean: exists_infinitesimal_of_subring, exists_dominating): the value group, countable by its finite rational rank, embeds into the library's own value field by countable saturation (VF/Embedding.lean: realizes_countable_cut, exists_infinitesimal_embedding). The route above replaces that embedding by Mathlib's Hahn embedding into ℝ*. The form of (c) for marked algebras in OAI26lib (G/MarkedAlgebra/Basic.lean: exists_dominating) assumes K essentially of finite type over k. The form here, like LV/Center.lean: exists_dominating, assumes only finite transcendence degree.

### 1.4 Tilts

For a centred valuation x, the *tilt* is tilt_x(f) = W(f) + x(lead f) for f ≠ 0 (`MarkedAlgebra.tilt`). (OAI26lib, G/MarkedAlgebra/Tilt.lean: tilt, le_weight.)

Prove:

- (a) tilt_x is a log valuation of K with values in 𝕍, trivial on k.
- (b) tilt_x ≤ W on A.
- (c) If W(f) < W(g), then W(f) < tilt_x(g).
- (d) A log valuation v of K, trivial on k, with v ≤ W on G, satisfies v ≤ W on A.

*Needs:* 1.1, 1.2, 1.3.

*API.*
- tilt_x(f) − W(f) = x(lead f) is infinitesimal.
- tilt_x(f) = W(f) when f is homogeneous and x(f) = 0.

Route:

1. *(a)* lead and W are multiplicative. Put d = W(f + g). If W(f) or W(g) exceeds d, the gap is a positive real and dominates the infinitesimal corrections. Otherwise lead(f + g) = (f + g)_d is the sum of the leading parts of those of f and g whose weight is d, and x is ultrametric.
2. *(b)* lead f = f_(W(f)) lies in A, where x ≤ 0.
3. *(c)* W(g) − W(f) is a positive real.
4. *(d)* Let f ∈ A and d with f_d ≠ 0.
   - f_d is a k-combination of monomials in G. Taking the d-component, which fixes homogeneous monomials of weight d and kills the others, makes f_d a k-combination of monomials in G of weight d.
   - So v(f_d) ≤ d, by multiplicativity.
   - Hence v(f) ≤ max_d v(f_d) ≤ W(f), by 1.1(a).

**Checks.**

- *Degree weight on the line.* For A = k[t] with the degree weight and x(t) = −δ, tilt_x = (1 − δ)·deg. It is ≤ W on A, and deg f < deg g implies deg f < (1 − δ)·deg g.
- *(b) needs A.* For f = 1/t, tilt_x(f) = −(1 − δ) > −1 = W(f).

*Status:* (a)–(c) T2; (d) T1.

### Examples

- The line k[t] with the trivial weight and marks {t}.
- The degree weight of k[t].
- The valuations −ε·ord_t, and the rank-two valuation of k(s, t) with values −ε and −ε².

### Dependencies

1.1 uses Mathlib valuations and ℝ*. 1.2 uses 1.1, ResolutionInPositiveCharacteristic §§3.1 and 3.3, and Mathlib's finiteness results for finitely generated algebras. 1.3 uses 1.2, the Abhyankar inequality of LocalFieldsRamificationPartII §5.3, Mathlib's valuation subrings, Hahn embedding and ℝ*, and Tau Ceti's centres of valuations. 1.4 uses 1.1–1.3.

## Layer 2: Cartier frames, valuation families and ideal values

This layer fixes the data that a finite cover provides, and proves that common-maximum formulas give ideal values. p-bases occur only in 2.1.

### 2.1 Cartier frames

Let K have characteristic p.

- For a tuple x = (x_1, …, x_r) in K, the *p-monomials* are x^e = ∏ x_i^(e_i) with 0 ≤ e_i < p.
- x is a *p-basis* of K when its p-monomials form a basis of K over K^p (DerivedDeRhamCohomology §0.23): this is Tau Ceti `TauCeti.IsPBasis`, in the form `TauCeti.isPBasis_iff_fintype` for the finite tuple x. As c ↦ c^p is a bijection from K onto K^p, Frobenius being injective on a field, it says that the map (c_e) ↦ Σ_e c_e^p·x^e (`pSum`) is a bijection from K^(p^r) to K.
- The *Cartier coefficients* C_e(f) (`cartierCoeff`) are the components of the inverse: C_e(f) is the p-th root of the coordinate of f at x^e in the basis of K over K^p formed by the p-monomials (`TauCeti.IsPBasis.fintypeBasis`), so that f = Σ_e C_e(f)^p·x^e.

Let A ⊆ K be a k-subalgebra with fraction field K, and n = trdeg(K/k) finite. Define `CartierFrame`. A *Cartier frame* of A is:

- x_1, …, x_n ∈ A forming a p-basis of K, with n = trdeg(K/k);
- a nonzero *denominator* d ∈ A with d·C_e(f) ∈ A for every f ∈ A and every e.

The frame is *orthogonal* for a log valuation g of K (`CartierFrame.IsOrthogonal`) when g(c_e^p·x^e) ≤ g(Σ_e′ c_e′^p·x^e′) for every family (c_e) and every e. A pair (m, g), with m a function on K and g a log valuation, is *adapted* to the frame (`CartierFrame.IsAdapted`) when the frame is orthogonal for g and m(d) = g(d). (OAI26lib, FR/PBasis.lean: pSum, IsPBasis, coeff; S/CartierFrame/Basic.lean; S/CartierFrame/Denominators.lean: IsDenominator; LV/OrthogonalPMonomials.lean.)

Prove:

- (a) Each C_e is additive, with:
  - C_e(a^p·f) = a·C_e(f);
  - f = Σ_e C_e(f)^p·x^e;
  - C_e(x^e′) = 1 if e = e′, and 0 otherwise.
- (b) If k is perfect, each C_e is σ-semilinear over k for the inverse Frobenius σ of k: C_e(c·f) = c^(1/p)·C_e(f). The fixed field of σ is finite.
- (c) The frame is orthogonal for g exactly when g(f) = max_e (p·g(C_e(f)) + g(x^e)) for every f ∈ K.
- (d) If d is a denominator and d²·f ∈ A, then d²·C_e(f) ∈ A.

*Needs:* DerivedDeRhamCohomology §0.23; Mathlib `frobenius`, `RingHom.rangeRestrictFieldEquiv`, `frobeniusEquiv`, `PerfectField`, `Polynomial.card_roots'`; Tau Ceti `TauCeti.IsPBasis`, `TauCeti.isPBasis_iff_fintype`, `TauCeti.IsPBasis.fintypeBasis`.

*API.*
- C_e(c^p) is c if e = 0, and 0 otherwise.
- A denominator stays a denominator when multiplied by a nonzero element of A.

Route:

1. *(a)* This is uniqueness in the bijection.
2. *(b)* Write c = (c^(1/p))^p. The fixed points of σ are the roots of X^p − X.
3. *(c)* Rewrite f through (a).
4. *(d)* Write d²·C_e(f) = C_e(d^(2p)·f) = d·C_e(d^(p−2)·(d²·f)) and apply the denominator property.

**Checks.** Let k be perfect: over an imperfect k, such as 𝔽_p(s), k(t) has degree p² over its p-th powers, so no single element is a p-basis of k(t).

- *The line.* For A = k[t], (t) with d = 1 is a Cartier frame. C_e(t^m) is t^⌊m/p⌋ when e ≡ m mod p, and 0 otherwise.
- *A denominator is needed.* Take A = k[t², t³] and p = 3.
  - t² is a p-basis of k(t), since 3 ∤ 2.
  - C_0(t³) = t ∉ A, so 1 is not a denominator.
  - t² is a denominator: C_e(t^m) = t^((m − 2e)/3) with e ≡ 2m mod 3, and t²·t^j ∈ A for every j ≥ 0.
- *Orthogonality.*
  - The frame (t) of k[t] is orthogonal for −ε·ord_t and for the degree weight, because the p-monomials have values in distinct classes modulo p.
  - It is not orthogonal for −ord_(t−1): g(1 − t) = −1 < 0 = max(g(1), g(t)).

*Status:* definitions T1.

### 2.2 Common-maximum formulas

Let X be a set, Y ⊆ X, and Γ a linearly ordered ℚ-vector space. Fix a set P of functions X → Γ (the *parameters*) and pairs (m_i, g_i) of functions X → Γ (the *entries*).

The *tropical bound pairs* on Y (`TropicalBound`) form the least relation on pairs of functions X → Γ that:

- contains (0, 0), (q, q) for q ∈ P, and every (m_i, g_i);
- is closed under pointwise sums and maxima of pairs;
- is closed under multiplication by nonnegative rationals;
- sends a coincident pair (f, f) to (−f, −f);
- is closed under *weakening*: (f, f′) gives (h, h′) whenever h ≤ f and f′ ≤ h′ on Y.

A function f has a *common-maximum formula* when (f, f) is a tropical bound pair. (OAI26lib, S/CommonMax.lean: TropicalBounds, CommonMax.)

Prove:

- (a) Induction: a property of pairs that contains the generators and is closed under the five operations holds for every tropical bound pair.
- (b) If m_i ≤ g_i on Y for every entry, then f ≤ f′ on Y for every tropical bound pair (f, f′).

*Needs:* Mathlib `Module ℚ`, `IsOrderedModule`.

*API.*
- Scalar multiples of parameters, a·q with a ∈ ℚ and q ∈ P, have common-maximum formulas.
- Common-maximum formulas are closed under sums, maxima, ℚ-linear combinations and negation.

Route: (a) is the induction principle of the least relation. For (b), every operation preserves f ≤ f′; negation is applied only to coincident pairs.

**Checks.**

- *Scaled depth.* With parameters {depth}, the function −m·depth has a common-maximum formula for every m ∈ ℕ: negate the coincident pair (depth, depth), then multiply by m.

*Status:* definitions T1.

### 2.3 Valuation families and finite covers

Fix a marked algebra. A *valuation family* (`ValuationFamily`) assigns to each centred x a log valuation g(x) of K with values in 𝕍, trivial on k, such that:

- tilt_x ≤ g(x) ≤ W on A;
- g(x) = W on A when depth(x) = 0;
- g(x)(f) − W(f) ≤ −depth(x) for f ∈ M.

The *residual value* is r_x(f) = g(x)(f) − W(f), for f ≠ 0.

A *finite cover* of a valuation family (`ValuationFamily.HasFiniteCover`) consists of two pieces of data:

- (i) for every nonzero f ∈ A, a common-maximum formula for x ↦ g(x)(f) on the set of centred valuations (2.2). Its parameters are those of 1.3, and its entries (`ValuationFamily.entries`) are the pairs (x ↦ tilt_x(h), x ↦ g(x)(h)) for h ∈ A nonzero. Call this clause *common-maximum formulas* (`ValuationFamily.HasCommonMaxFormulas`);
- (ii) a finite set of Cartier frames of A (2.1) containing, for each centred x, one adapted to (tilt_x, g(x)).

(OAI26lib, G/ValuationFamily/Basic.lean: ValuationFamily, residualValue, value_lt_of_lt, valuation_lead, lead_mem_span, ValuationFamily.HasFiniteCover.)

Prove:

- (a) r_x is additive on products. On nonzero f ∈ A it is infinitesimal and ≤ 0, it is 0 at depth 0, and x(lead f) ≤ r_x(f). On K^× it is infinitesimal.
- (b) If W(f) < W(h), then g(x)(f) < g(x)(h). Also g(x)(lead f) = g(x)(f) and r_x(lead f) = r_x(f).
- (c) Let f lie in the k-span of a set S with g(x)(t) ≤ g(x)(f) for every t ∈ S. Then lead f lies in the k-span of {lead t : t ∈ S, r_x(t) ≤ r_x(f)}.

*Needs:* 1.1, 1.2, 1.3, 1.4, 2.1, 2.2.

*API.*
- r_x(fⁿ) = n·r_x(f).
- r_x of a Laurent monomial in nonzero homogeneous elements is the corresponding combination of their r_x.

Route:

1. *(a)* tilt_x ≤ g(x) ≤ W on A, and tilt_x − W = x(lead) is infinitesimal (1.4). On K = Frac(A), use quotients.
2. *(b)* The gap W(h) − W(f) is a positive real while r_x is infinitesimal. For the second claim, W(f − lead f) < W(f) (1.1(c)).
3. *(c)* By (b), members of S of weight above W(f) cannot occur with nonzero coefficient in the top component. Take the W(f)-component of the combination: it is a combination of the lead t with W(t) = W(f), and among those g(x)(t) ≤ g(x)(f) means r_x(t) ≤ r_x(f).

**Checks.**

- *The line.* On the line of 1.2 with x(t) = −δ, g(x)(Σ a_i tⁱ) = −δ·min{i : a_i ≠ 0} is a valuation family:
  - tilt_x = x ≤ g(x) ≤ 0;
  - g(x)(t) = −δ = −depth(x).

  It has a finite cover:
  - x ↦ g(x)(f) = −ord_t(f)·depth(x) has a common-maximum formula (2.2, Checks);
  - the frame (t) with d = 1 is adapted to (tilt_x, g(x)) for every x, being orthogonal for −δ·ord_t.
- *Why depth-0 valuations restrict the family.* g(x) = x fails at a valuation centred at t = 1: there x(t − 1) < 0 = W(t − 1) at depth 0.

*Status:* definitions T1.

### 2.4 Shared maxima and ideal values

Let g be a valuation family over a marked algebra.

- A *list* (`MarkedAlgebra.IsList`) is a finite nonempty set b of nonzero homogeneous elements of A, with b(x) = max_(f ∈ b) x(f).
- The *product* of two lists is the set of products of their members, and their *union* is the union.
- A list *has a shared maximum* (`ValuationFamily.HasSharedMaximum`) when max_(f ∈ b) r_x(f) = b(x) for every centred x.
- The family *has ideal values* (`ValuationFamily.HasIdealValues`) when, for every nonzero f ∈ A, there are an integer N ≥ 1 and lists b, b′ with shared maxima such that N·r_x(f) = b(x) − b′(x) for every centred x.

(OAI26lib, G/HomogeneousGenerators.lean; G/ValuationFamily/Basic.lean: HasSharedMaximum, HasIdealValues; G/ValuationFamily/IdealValues.lean: hasIdealValues_of_commonMax.)

Prove:

- (a) b(x) ≤ max_(f ∈ b) r_x(f) for every list. The list M has a shared maximum, with value −depth(x). A list with a shared maximum has b(x) = 0 when depth(x) = 0.
- (b) *Statement* (`ValuationFamily.hasIdealValues_of_hasCommonMaxFormulas`). If x ↦ g(x)(f) has a common-maximum formula as in 2.3(i) for every nonzero f ∈ A, the family has ideal values.

*Needs:* 1.3, 2.2, 2.3.

*API.*
- (bc)(x) = b(x) + c(x).
- (b ∪ c)(x) = max(b(x), c(x)).
- Products and unions of lists with shared maxima have shared maxima.

Route:

1. *(a)* x(f) ≤ r_x(f) for homogeneous f (2.3(a)). For M, the mark gap gives max r_x ≤ −depth = max x. At depth 0, r_x = 0 on A.
2. *Boundable pairs.* Call a pair (f, f′) of functions *boundable* when, for a real a and a list b, f ≤ a + b and a + max_b r ≤ f′ at every centred valuation. The following pairs are boundable:
   - (0, 0) and real constants, with b = {1};
   - (−depth, −depth), with b = M;
   - each entry (tilt_x(h), g(x)(h)), with a = W(h) and b = {lead h}, by 2.3(b).

   Boundable pairs are closed under three operations:
   - sums, using products of lists;
   - maxima: a larger real offset wins against infinitesimals, and equal offsets take the union;
   - weakening.
3. *Scaled pairs.* Call (f, f′) *scaled* when, for an integer N ≥ 1 and a boundable coincident pair (d, d), the pair (N·f + d, N·f′ + d) is boundable.
   - Scaled pairs contain the generators. For depth, take N = 1 and d = −2·depth.
   - They are closed under sums, maxima and weakening, using common N and d.
   - They are closed under multiplication by u/v ∈ ℚ≥0: replace N by N·v and d by u·d.
   - They are closed under negation of coincident pairs: replace d by N·f + 2d.
4. *Induction.* By 2.2(a), (g(·)(f), g(·)(f)) is scaled. A coincident boundable pair (u, u) has u = a + b(x) and b(x) = max_b r_x, so its list has a shared maximum. This gives N·g(x)(f) + a′ + b′(x) = a + b(x).
5. *Normalisation.* At the zero valuation (1.3(b)), b and b′ vanish and g = W, so a = N·W(f) + a′. Subtracting gives N·r_x(f) = b(x) − b′(x).

**Checks.**

- *The line.* For the family of 2.3, Checks: f with ord_t f = m has N = 1, b = {t^m} and b′ = {1}. Both have shared maxima: r_x(t^m) = −m·δ = x(t^m) and r_x(1) = 0.

*Status:* T2. The route here completes it.

### Examples

- The line with the family −depth(x)·ord_t and the frame (t).
- The cusp k[t², t³] with the frame (t²) and denominator t² in characteristic 3.

### Dependencies

2.1 uses DerivedDeRhamCohomology §0.23, Tau Ceti's p-bases of fields and Mathlib's Frobenius. 2.2 uses Mathlib's ordered ℚ-vector spaces. 2.3 uses 1.1, 1.2, 1.3, 1.4, 2.1 and 2.2. 2.4 uses 1.3, 2.2 and 2.3.

## Layer 3: Cartier expansions of bounded value

In this layer k is perfect of characteristic p. It expands elements of A along a Cartier frame by monomials whose values are bounded by the value of the element, uniformly over all valuations for which the frame is orthogonal.

### 3.1 Degree filtrations and the Cartier filtration

A *generating space* of a k-subalgebra A ⊆ K (`IsGeneratingSpace`) is a finite-dimensional k-subspace V ⊆ A with 1 ∈ V that generates A. Its levels are the powers Vᴺ, with V⁰ = k. (OAI26lib, S/DegreeFiltration.lean: Generators, level, exists_level_subset, exists_degree_bound_of_frobenius; S/CartierFrame/Filtration.lean: Filtration, IsDenominator.exists_filtration.)

Prove:

- (a) Every finite subset of A lies in some Vᴺ.
- (b) *Degree bound.* Let q ≥ 1 with c ↦ c^q surjective on k, and let φ_i (i in a finite set) be additive maps K → K with φ_i(a^q·f) = a·φ_i(f) and φ_i(A) ⊆ A. Then for some C, φ_i(Vᴺ) ⊆ V^(⌊N/q⌋ + C) for every N and i.
- (c) *The Cartier filtration.* Let (x, d) be a Cartier frame of A, V a generating space, and s ⊆ K finite with d²·s ⊆ A. There are finite-dimensional subspaces S_0 ⊆ S_1 ⊆ ⋯ of K with:
  - s ⊆ S_0;
  - V^(p^l) ⊆ S_l;
  - C_e(S_(l+1)) ⊆ S_l;
  - d³·S_0 ⊆ A.

  In particular, S_0 is a C_e-stable finite-dimensional subspace containing s.

*Needs:* 2.1; Mathlib `Submodule.span`, `Module.Finite`, `Submodule.pow_succ`.

*API.*
- Levels are monotone, V^N ⊆ V^M for N ≤ M, since 1 ∈ V; and they multiply, V^N·V^M = V^(N+M).
- A level of a level is a level: (V^N)^M = V^(NM).

Route:

1. *(b), digits.* Fix a basis s′ of V. Every monomial of degree ≤ N in s′ is a^q·m, where a has degree ≤ ⌊N/q⌋ and m runs over the finitely many monomials with exponents < q.
2. *(b), the bound.* The finitely many φ_i(m) lie in A, hence in some V^C by (a). Then φ_i(a^q·m) = a·φ_i(m), and surjectivity of c ↦ c^q handles scalars.
3. *(c), the maps.* Apply (b) with q = p to f ↦ d²·C_e(f/d²), which preserves A by 2.1(d). This gives a constant C. Choose D and E with d² ∈ V^D and d²·s ⊆ V^E.
4. *(c), the filtration.* Put B = 2C + D + E and S_l = {f : d²·f ∈ V^(B + p^l)}. Then:
   - (B + p^(l+1))/p + C ≤ B + p^l, which gives C_e(S_(l+1)) ⊆ S_l;
   - d³·S_0 ⊆ d·V^(B+1) ⊆ A;
   - S_l is finite-dimensional, being d⁻²·V^(B + p^l).
   - Monotonicity gives C_e(S_0) ⊆ C_e(S_1) ⊆ S_0.

**Checks.**

- *The line.* For A = k[t], the frame (t) with d = 1 and V = span{1, t}, S_l = polynomials of degree ≤ p^l + B is a Cartier filtration: C_e lowers degree from m to ⌊m/p⌋.
- *S_0 may leave A.* For A = k[t², t³], p = 3, the frame (t²) with denominator d = t² (2.1, Checks) and s = {t}, d²·s = {t⁵} ⊆ A. So t ∈ S_0 although t ∉ A, and d³·t = t⁷ ∈ A, as (c) asserts.

*Status:* T2 (outlined with 3.3). The route here completes it.

### 3.2 Uniform spanning sets

**Statement.** Let σ be an automorphism of k with finite fixed field, V ⊆ K a finite-dimensional k-subspace, and C_i (i in a finite nonempty set ι) σ-semilinear endomorphisms of V. Then there is a finite set t ⊆ V ∖ {0}, depending only on σ, V and the C_i, with the following property.

Let Γ be a linearly ordered abelian group, h a log valuation of K with values in Γ, trivial on k, and φ_i monotone maps of Γ ∪ {⊥} with h(f) = max_i φ_i(h(C_i f)) for f ∈ V. Then every f ∈ V lies in the k-span of {y ∈ t : h(y) ≤ h(f)}.

In particular, take k perfect, a Cartier frame of A, and a finite-dimensional subspace U ⊆ K with C_e(U) ⊆ U. Then a finite t ⊆ U ∖ {0}, chosen before any value group, spans every f ∈ U by members of value ≤ h(f), for every log valuation h trivial on k for which the frame is orthogonal. (OAI26lib, S/CartierFrame/Adaptation.lean: exists_spanning_set_of_semilinear, exists_adapted_spanning_set.)

**The form with Γ fixed.** Let k be perfect of characteristic p and fix a linearly ordered abelian group Γ. For a Cartier frame of A and a finite-dimensional subspace U ⊆ K with C_e(U) ⊆ U for every e, there is a finite set t ⊆ U ∖ {0} such that every f ∈ U lies in the k-span of {y ∈ t : h(y) ≤ h(f)}, for every log valuation h of K with values in Γ, trivial on k, for which the frame is orthogonal. Here Γ is fixed before t is chosen, as in OAI26lib, S/CartierFrame/Adaptation.lean: exists_adapted_spanning_set. It follows from the frame case above: the t chosen there before any value group serves Γ.

*Needs:* 2.1; PurityForFlatCohomology §5.11 (semilinear systems over a field with finite fixed field); Mathlib `Module.Free`, `Module.finBasis`.

*API.*
- The sublevel sets {f ∈ V : h(f) ∈ s}, for s a lower set containing ⊥, are k-subspaces.
- φ_i(⊥) = ⊥.

Route:

1. *Pieces.* For a lower set s ∋ ⊥ of Γ ∪ {⊥}, the piece {f ∈ V : h(f) ∈ s} is a subspace, since h is ultrametric and trivial on k. It equals {f : C_i f ∈ piece(φ_i⁻¹(s)) for all i}, because the φ_i are monotone and s is a lower set.
2. *A chain.* The pieces form a chain of subspaces, each defined from members of the chain in this way.
3. *Finiteness.* By the chain clause (c) of PurityForFlatCohomology §5.11, every piece lies in one finite set of subspaces, depending only on σ and the C_i. Let t be the union of bases of its members.
4. *Conclusion.* f lies in the piece of {γ ≤ h(f)}.
5. *The frame case.* Take σ the inverse Frobenius and C_e as in 2.1(b), with φ_e(γ) = p·γ + h(x^e) as in 2.1(c).

**Checks.**

- *The line.* For U = span{1, t} and the frame (t), t = {1, t} works: for orthogonal h, h(a + bt) = max(h(a), h(bt)).
- *Orthogonality is needed.* Let k be infinite and h_c = −ord_(t−c) for c ∈ k^×. The only members of U of h_c-value ≤ −1 are the multiples of t − c. So a set t serving every h_c would need a multiple of every t − c, c ∈ k^×, and no finite set does, since k^× is infinite. The frame (t) is orthogonal for none of them: h_c(t − c) = −1 < 0 = max(h_c(t), h_c(c)). At c = 0 it is orthogonal, as for −ε·ord_t in 2.1, Checks: h_0(1 + t) = 0 = max(h_0(1), h_0(t)).

*Status:* T2, for the form with Γ fixed. The statement above takes t before Γ, h and the φ_i, and the form with Γ fixed follows from it.

### 3.3 Monomial expansions of bounded value

**Statement** (`CartierFrame.exists_monomial_expansion`). Let k be perfect of characteristic p, (x, d) a Cartier frame of A and V a generating space of A. There is a finite set Y_F of nonzero elements of A with the following property. For every N there is a finite set of monomials m = (y/d³)^q·∏_i x_i^(e_i), with y ∈ Y_F, p | q ≤ p(N + 1) and e_i < q, such that every f ∈ Vᴺ lies in the k-span of {m : h(m) ≤ h(f)}. This holds for every linearly ordered abelian group Γ and every log valuation h of K with values in Γ, trivial on k, for which the frame is orthogonal. Y_F is chosen before Γ. (OAI26lib, S/CartierFrame/Expansion.lean: exists_monomial_expansion.)

**The form with Γ fixed.** Under the same hypotheses, fix a linearly ordered abelian group Γ. There is a finite set Y_F of nonzero elements of A such that for every N some finite set of monomials (y/d³)^q·∏_i x_i^(e_i), with y ∈ Y_F, p | q ≤ p(N + 1) and e_i < q, spans every f ∈ Vᴺ over k by monomials m with h(m) ≤ h(f), for every log valuation h of K with values in Γ, trivial on k, for which the frame is orthogonal. Here Γ is fixed before Y_F is chosen, as in OAI26lib, S/CartierFrame/Expansion.lean: exists_monomial_expansion. It follows from the statement above: the Y_F and the monomials chosen there before any value group serve Γ.

*Needs:* 2.1, 3.1, 3.2.

*API.*
- *Stitching.* If m is a monomial of exponent q, then m^p·x^e is a monomial of exponent q·p.

Route:

1. *Level 0.* Take the Cartier filtration of 3.1(c) with s = ∅, and t from 3.2 for S_0. Put Y_F = d³·t ⊆ A.
2. *Induction on l.* Every f ∈ S_l lies in the span of the monomials (y/d³)^(p^l)·x^e, e_i < p^l, of value ≤ h(f).
   - Write f = Σ_e C_e(f)^p·x^e with C_e(f) ∈ S_(l−1), and expand each C_e(f) by induction.
   - A p-th power of a k-combination is the combination of p-th powers with p-th power coefficients, since K has characteristic p.
   - Orthogonality gives h(C_e(f)^p·x^e) ≤ h(f).
3. *Choice of l.* Take l ≥ 1 least with p^l > N. Then N < p^l ≤ p(N + 1), since p^(l−1) ≤ N when l ≥ 2, and Vᴺ ⊆ V^(p^l) ⊆ S_l.

**Checks.**

- *The line.* For A = k[t], the frame (t) with d = 1 and V = span{1, t}, Y_F = {1} works. With q = p^l, l ≥ 1 least with p^l > N, q ≤ p(N + 1) and t^m = 1^q·t^m for m ≤ N. Orthogonality gives h(Σ a_m t^m) = max h(a_m t^m), by iterating 2.1(c).
- *The exponent bound at small N.* For p = 2 and N = 0, 1, 2 the route takes q = 2, 2, 4, within the bounds p(N + 1) = 2, 4, 6; for p = 3 it takes q = 3 for N = 0, 1, 2, within 3, 6, 9. In every case q > N, so the monomials t^m, m ≤ N, have exponents e < q. A choice of q ≤ N would miss t^N, and the bound p(N + 1) is attained at N = 0.

*Status:* T2, for the form with Γ fixed, which follows from the statement above. The route here completes it.

### Examples

The line k[t] with the frame (t): its Cartier filtration by degree, and the expansion with Y_F = {1}.

### Dependencies

3.1 uses 2.1 and Mathlib spans and powers of submodules. 3.2 uses 2.1 and the semilinear systems of PurityForFlatCohomology §5.11. 3.3 uses 2.1, 3.1 and 3.2.

## Layer 4: Frames of characters

This layer is combinatorics of integer characters and has no valuation in it. Throughout:

- X is a set of points, J a finite set of indices, and Γ a linearly ordered ℚ-vector space;
- v : X → J → Γ is a value function, and T is a finite set of axes;
- in Layers 5–7, X is the set of centred valuations, Γ = 𝕍 and v(x, j) = x(z_j).

(OAI26lib, G/Cox/Frame.lean, G/Cox/Dot.lean, G/Cox/Ray.lean, G/Cox/Subdivision.lean, G/Cox/Ampleness.lean, G/Cox/LatticeIndex.lean, G/Cox/Refinement.lean.)

### 4.1 Frames, weights and active sets

Define `Frame`. A *frame* F with axes T consists of:

- an integer character deg_j ∈ ℤ^T for each j ∈ J;
- radii ρ(x) ∈ Γ^T for each x ∈ X.

The weight is w(x, j) = ⟨deg_j, ρ(x)⟩ (`Frame.weight`). On I = J ⊔ T, the axis t has character e_t (`Frame.char`), value 0 and weight ρ(x)_t.

- i ∈ I is *active* at x (`Frame.IsActive`) when its value equals its weight. For an axis t this means ρ(x)_t = 0. I_x is the active set.
- F has *bounds* (`Frame.HasBounds`) when ρ ≥ 0 and v(x, j) ≤ w(x, j) everywhere.
- F is *anchored* (`Frame.IsAnchored`) when, for some integer m > 0, every x and t have an active j with deg_j = −m·e_t.

*Needs:* Mathlib `Finsupp`, `Module ℚ`.

*API.*
- w is additive in the character: ⟨a + b, ρ⟩ = ⟨a, ρ⟩ + ⟨b, ρ⟩.
- With bounds, every value is ≤ its weight, with equality exactly on I_x.

**Checks.**

- *An anchored frame.* Take X = {x}, T = {τ}, J = {j₀, m}, deg_(j₀) = 0, deg_m = −e_τ and ρ(x)_τ = δ > 0, with v(x, j₀) = 0 and v(x, m) = −δ. Then the frame has bounds, I_x = {j₀, m}, and it is anchored with m = 1.

*Status:* definitions T1.

### 4.2 Refinement and comparisons

A frame F′ with axes T′ *refines* F (`Frame.Refines`) when four conditions hold:

- its weights w′(x, j), for j ∈ J, are ≤ those of F (axis radii are not compared, T′ being in general another set than T);
- ρ(x) = 0 implies ρ′(x) = 0;
- equal characters of F stay equal in F′;
- zero characters stay zero, and nonpositive characters stay nonpositive.

A *comparison* d ∈ ℤ^J is *admissible* at x (`Frame.IsAdmissible`) when, for some j, d_i ≤ (e_j)_i at every i ∈ J inactive at x.

F′ *refines the comparisons* of a set D over F (`Frame.RefinesComparisons`) when the following holds for every x and every d ∈ D admissible at x for F with ⟨d, w(x)⟩ ≥ 0: (Σ_i d_i·deg′_i)_t ≥ 0 for every t with ρ′(x)_t ≠ 0. (OAI26lib, G/Cox/Frame.lean: Refines, AdmissibleComparison, RefinesComparisons.)

Prove:

- (a) Refinement is reflexive and transitive.
- (b) If F′ has bounds and refines F, every j ∈ J active at x for F is active for F′.

*Needs:* 4.1.

*API.*
- If F′ has bounds and refines F, every j ∈ J inactive at x for F′ is inactive for F (the contrapositive of (b)). Axes are not covered: an axis active for F may be inactive for F′ (Checks).

Route: (a) is immediate. For (b), v ≤ w′ ≤ w, so v = w forces v = w′.

**Checks.**

- *Weights must not grow.* For deg_a = (−1, −1) and ρ(x) = (1, 1), halving the radii raises the weight of a from −2 to −1. So the halved frame does not refine the original, although it keeps zero radii and every character.
- *Axes need not stay active.* Take X = {x}, J = {j}, T = T′ = {1, 2}, v(x, j) = 0 and deg_j = deg′_j = (0, 0), with radii ρ(x) = (1, 0) for F and ρ′(x) = (0, 1) for F′. Both frames have bounds, and F′ refines F: both weights of j are 0, ρ(x) ≠ 0, and the only character is zero in both. The active sets are {j, 2} for F and {j, 1} for F′. So j stays active, as (b) says, but axis 2 is active for F and inactive for F′: (b) and its contrapositive hold on J only.

*Status:* definitions T1.

### 4.3 Rays and subdivisions

A *ray* is r ∈ ℤ^T with r ≥ 0 and r ≠ 0, together with an integer q > 0.

- The *remainder* of j ∈ J is ⟨deg_j, r⟩ mod q, and that of an axis t is r_t.
- For c ∈ ℤ^(T ⊔ {∗}), the *height* is ⟨c|_T, r⟩ − q·c_∗.

A *subdivision* of F along the ray is a frame F′ with axes T ⊔ {∗}. Its indices are J ⊔ (T ⊔ {∗}), and the *old indices* are the images of J ⊔ T under the inclusion J ⊔ T → J ⊔ (T ⊔ {∗}). It satisfies:

- old characters are the projections to ℤ^T of the new ones;
- the height of the new character of each old index is its remainder;
- indices active for F stay active for F′;
- at each x, some old index of positive remainder is active for F′;
- ∗ is active at x if some index active for F has positive remainder;
- when ∗ is active at x, every old index active for F′ was active for F.

(OAI26lib, G/Cox/Ray.lean: Ray, remainder, height, Subdivision; G/Cox/Subdivision.lean: exists_subdivision, refinesComparisons.)

Prove:

- (a) *Statement.* A frame with bounds has, along every ray, a subdivision with bounds that refines it. When q = 1, the weights are unchanged.
- (b) *Statement.* Suppose F has bounds, refines F₀, and refines the comparisons of D over F₀. Then every subdivision of F along a ray refines these comparisons.

*Needs:* 4.1, 4.2.

*API.*
- The new weight of an old index is w − s(x)·remainder, for the s(x) of the route.
- In ℤ^(T ⊔ {∗}), a vector is determined by its projection and its height.

Route:

1. *(a), the construction.* The new characters are (deg_j, ⌊⟨deg_j, r⟩/q⌋). The new radii are (ρ(x) − s(x)·r, q·s(x)), where s(x) ≥ 0 is the largest element such that each weight minus remainder·s(x) stays above the value, axes having value 0. It exists because r ≠ 0 bounds s(x) through some axis.
2. *(a), the new weights.* The weight of j becomes w(x, j) − rem(j)·s(x). So an active index keeps its weight, and an index made tight with positive remainder becomes active.
3. *(a), the clauses.* An active index of positive remainder forces s(x) = 0, which makes ∗ active. Where ρ(x) = 0, an axis with r_t > 0 is active, so the new radii vanish. s(x) = 0 keeps the active set. Floors keep equal, zero and nonpositive characters so. For q = 1, every remainder of J vanishes.
4. *(b), setup.* Let d ∈ D be admissible at x for F₀ through j, with ⟨d, w₀(x)⟩ ≥ 0. Let δ = Σ_i d_i·deg_i for F and δ′ the same for the subdivision. Indices of J inactive for F are inactive for F₀ (4.2(b)), so d_i ≤ (e_j)_i there.
5. *(b), old axes.* At an old axis of nonzero new radius, the old radius is nonzero, and δ′_t = δ_t ≥ 0.
6. *(b), the new axis.* If ∗ has nonzero radius, it is inactive, so the indices active for F have remainder 0. Then q·δ′_∗ = ⟨δ, r⟩ − Σ_i d_i·rem_i, with:
   - ⟨δ, r⟩ ≥ 0, since r_t = 0 wherever ρ(x)_t = 0;
   - Σ_i d_i·rem_i ≤ rem_j < q.

   So δ′_∗ ≥ 0.

**Checks.**

- *A rational subdivision with zero coordinate remainders.* Take X = {x}, T = {1, 2}, J = {a, b}, deg_a = (−1, −1), deg_b = (1, −1), ρ(x) = (1, 1) and v = w. Along r = (1, 1), q = 2:
  - the remainders of a and b are 0, and those of the axes are 1;
  - s(x) = 1, so the new radii are (0, 0, 2);
  - the new characters are (−1, −1, −1) and (1, −1, 0), with weights −2 and 0, unchanged because the remainders vanish.

  The axes 1 and 2, of remainder 1, become active.
- *The last clause reads only old indices.* Take X = {x}, J = ∅, T = {τ}, ρ(x) = 0, r = 1 and q = 1. The axis τ is active with remainder 1, so ∗ must be active. The construction gives s(x) = 0 and new radii (0, 0): τ and ∗ are both active, and τ was active for F. A last clause read over all indices would ask that ∗ was active for F, which has no ∗, so this frame would have no subdivision, against (a). The remainder of τ is r_τ = 1, not reduced modulo q: reduced, it would be 0, no old index would have positive remainder, and the fourth clause could not hold.

*Status:* (a) and (b) T1.

### 4.4 The conflict count

For d ∈ ℤ^J, let δ = Σ_i d_i·deg_i. The *conflict count* of d is the number of pairs (t, t′) of axes with δ_t < 0 < δ_t′ such that ρ(x)_t ≠ 0 and ρ(x)_t′ ≠ 0 for some x. (OAI26lib, G/Cox/Subdivision.lean: conflictCount, exists_ray_of_degree_neg.)

**Statement.** Let F have bounds, and suppose ⟨d, w(x)⟩ ≥ 0 and δ_t < 0 for some x and some t with ρ(x)_t ≠ 0. Then some ray with q = 1 lowers the conflict count of d along every subdivision.

*Needs:* 4.1, 4.3.

*API.*
- Along a ray with q = 1, new characters have ∗-entry ⟨deg_j, r⟩.

Route:

1. *A positive coordinate.* ⟨δ, ρ(x)⟩ = ⟨d, w(x)⟩ ≥ 0 and δ_t·ρ(x)_t < 0, so some t′ with ρ(x)_t′ ≠ 0 has δ_t′ > 0.
2. *The ray.* Take r = δ_t′·e_t − δ_t·e_t′ and q = 1. Then ⟨δ, r⟩ = 0, so the new character of d has ∗-entry 0.
3. *The count drops.* At every x, t or t′ is active after subdivision, since these are the indices of positive remainder. No radius becomes nonzero. So the pair (t, t′) is gone and no pair is added.

**Checks.**

- *One conflict cleared.* Take T = {1, 2}, ρ(x) = (1, 1) and δ = (−1, 2), so ⟨δ, ρ⟩ = 1 ≥ 0 and the count is 1. The ray r = (2, 1), q = 1, gives s(x) = min(1/2, 1) = 1/2 and new radii (0, 1/2, 1/2). The new character of d has ∗-entry ⟨δ, r⟩ = 0, and the count is 0.

*Status:* T2. The route here completes it.

### 4.5 Ample frames

- An *ample monomial of degree θ ∈ ℤ^T* at x (`Frame.IsAmpleMonomial`) consists of:
  - a pivot π ∈ ℤ^I with π ≥ 0, supported on I_x, of character θ;
  - lifts λ_t ∈ ℤ^I supported on I_x, of character e_t;

  such that π + e_i − Σ_t (char_i)_t·λ_t ≥ 0 for every i ∈ I.
- An *ample degree* (`Frame.IsAmpleDegree`; `Frame.HasAmpleDegree` says that one exists) is a θ with all entries < 0 and an ample monomial of degree θ at every x.
- The *active lattice* L_x ⊆ ℤ^T is generated by the characters of I_x, and the *active monoid* by the same characters with nonnegative coefficients.
- F is *ample* when, for every finite E ⊆ ℤ^T, there are θ ∈ ℤ^T with all entries < 0 and an integer N > 0 such that θ − N·a lies in the active monoid at every x, for every a ∈ E.

(OAI26lib, G/Cox/Frame.lean: AmpleMonomial, HasAmpleDegree, activeLattice; G/Cox/Ampleness.lean: Ample, Anchored.ample, Ample.subdivide, Ample.fullRank, Ample.hasAmpleDegree.)

Prove:

- (a) Anchored frames are ample.
- (b) Subdivisions of ample frames are ample.
- (c) The active lattices of an ample frame have finite index in ℤ^T.
- (d) An ample frame all of whose active lattices are ℤ^T has an ample degree.

*Needs:* 4.1, 4.3; Mathlib `AddSubmonoid.closure`, `AddSubgroup.closure`, `AddSubgroup.index`.

*API.*
- The active monoid lies in the active lattice.
- θ − N·a in the active monoid for a ∈ {0, a} gives N·a ∈ L_x.

Route:

1. *(a)* Let F be anchored with m. Choose M ≥ 1 with M ≥ −a_t for every a ∈ E and t. Put θ = −m·(M, …, M). Then θ − m·a = Σ_t (M + a_t)·(−m·e_t), and each −m·e_t is the character of an active index.
2. *(b), the graph lift.* Let L(a) = (q·a, ⟨a, r⟩), which has height 0. Then L(char_i) = q·char′_i + rem_i·e_∗. So L maps the old active monoid into the new one, because ∗ is active when an active index has positive remainder. L(θ) has all entries < 0 when θ does.
3. *(b), retraction.* Let E′ ⊆ ℤ^(T ⊔ {∗}) be finite and a′ ∈ E′. Shift a′ by k·e_∗, with one k ≥ 0 for all of E′, until its height is ≤ 0 (e_∗ has height −q). The shift is undone at the end: if θ′ and N′ serve the shifted set, then θ′ − N′·k·e_∗ and N′ serve E′, and every entry of θ′ − N′·k·e_∗ is still negative. Retract the shifted a′ to height 0 along an index active for F′ of positive height (one exists at every x), after multiplying by the product of all positive heights of old indices.
4. *(b), absorption.* Absorb the projections by the old ampleness, and lift with L.
5. *(c)* Absorb E = {0, a}: then θ and θ − N·a lie in the active monoid, so N·a ∈ L_x.
6. *(d)* There are finitely many active sets. For each, choose lifts of the e_t and a reserve R bounding the entries of e_i − Σ_t (char_i)_t·λ_t. Absorb the characters R·Σ_(i ∈ S) char_i over the active sets S. With θ and N from ampleness, the pivot N·R·𝟙_S plus a monoid element of character θ − N·R·char(𝟙_S) works at every x with active set S.

**Checks.**

- *Ample without an ample degree.* The frame of 4.3, Checks, before subdivision, has L_x = {(u, v) : u + v even}, of index 2. It is ample:
  - for finite E take N = 2 and θ = (−2, −2M) with M large;
  - θ − 2a lies in the monoid generated by (−1, −1) and (1, −1), which consists of the (u, v) with u + v even and |u| ≤ −v.

  It has no ample degree, since e_1 ∉ L_x and no lift of e_1 exists. So (d) needs full lattices.
- *Anchored.* The frame of 4.1, Checks, has ample degree θ = (−1): take π = e_m and λ_τ = −e_m. Then π + e_i − (char_i)_τ·λ_τ is e_m + e_(j₀), e_m and 2e_m + e_τ for i = j₀, m and τ.

*Status:* (a)–(d) T2. The route here completes them.

### 4.6 The index of the active lattices

Write the *index pair* of a frame whose active lattices have finite index as two numbers:

- the largest index of an active lattice;
- the number of active sets attaining it.

When X is empty there is no active lattice, and the pair is (0, 0), the supremum of the empty set of natural numbers being 0. Order index pairs lexicographically. (OAI26lib, G/Cox/LatticeIndex.lean: indexPair, FullRank.exists_ray_decreasing_indexPair.)

**Statement.** Suppose every active lattice of a frame has finite index, and one of them is not ℤ^T. Then some ray lowers the index pair along every subdivision.

*Needs:* 4.3, 4.5; Mathlib `AddCommGroup.equiv_directSum_zmod_of_finite'`, `AddSubgroup.index`.

*API.*
- The index of L_x depends only on I_x.
- A homomorphism ℤ^T → ℤ/q is a ↦ ⟨a, r⟩ mod q for some r ∈ [0, q)^T.

Route:

1. *The ray.* Let x have the largest index. A nonzero element of ℤ^T/L_x gives a nonzero homomorphism ℤ^T/L_x → ℤ/q, by the structure of finite abelian groups. It is the pairing with some r ∈ [0, q)^T, r ≠ 0. Indices active at x have remainder 0.
2. *Key fact.* Let c′ be a vector whose projection lies in the old active lattice at y and whose height has absolute value < q. Then c′ lies in the new active lattice at y, and its height is 0 unless ∗ is active at y.
   - Write the projection as a combination of old active characters. Let ℓ be the same combination of the new characters of those indices, which are active.
   - Then c′ = ℓ + ν·e_∗ for an integer ν. If ∗ is active, e_∗ lies in the new lattice.
   - If ∗ is not active, the old active indices have remainder 0, so ℓ has height 0 and c′ has height −q·ν, of absolute value < q. Hence ν = 0.
3. *The index does not grow.* At every y, some index b active for the new frame has height in (0, q). Representatives modulo the new lattice of height in [0, height b) project injectively to the old quotient.
4. *Equality forces ∗.* If the index at y is unchanged, the class of the projection of b's character is hit, and the key fact makes ∗ active at y.
5. *At x's active set.* Wherever the old active set is that of x, ∗ is inactive. There the old active indices have remainder 0, so the active index of positive remainder was not active before, which ∗ being active would require.
6. *The count drops.* If the largest index is unchanged, every new active set attaining it is an old one attaining it, other than x's, with ∗ added. So there are fewer of them.

*Comparison (not used).* Suppose the unit vectors are primitive in the lattice N dual to L_x. Then the index of L_x is the multiplicity of ℝ_(≥0)^T in N (ConeComplexesAndSubdivisions §3.1), and r/q is a nonzero box point. ConeComplexesAndSubdivisions §3.2 gives the index r_t/q times the multiplicity when e_t, with r_t > 0, is replaced by r/q. Only an inequality of indices is stated here.

**Checks.**

- *Index 2 to 1.* For the frame of 4.3, Checks:
  - L_x = {u + v even} has index 2, and the pair is (2, 1);
  - (u, v) ↦ u + v mod 2 is ⟨·, r⟩ mod q with r = (1, 1) and q = 2;
  - after subdivision, the active set is {a, b, 1, 2}, whose characters generate ℤ³, so the pair becomes (1, 1).
- *Beside the cone complex.* In the basis (½, ½), (0, 1) of the dual lattice N = ℤ² + ℤ(½, ½), the positive quadrant is the cone ⟨(2, −1), (0, 1)⟩, which [[1, 1], [1, 0]] ∈ GL₂(ℤ) carries to ⟨(1, 0), (1, 2)⟩, of multiplicity 2. The box point r/q = (½, ½) goes to (1, 1), the box point of ConeComplexesAndSubdivisions §3.1, Checks. Replacing e_1 by it gives index ½·2 = 1, as in ConeComplexesAndSubdivisions §3.2.

*Status:* T1.

### 4.7 The ample refinement

**Statement** (`Frame.exists_ample_refinement`). Let F₀ be a frame with finitely many axes that has bounds and is anchored, and let D ⊆ ℤ^J be finite. There is a frame F with three properties:

- F has bounds;
- F refines F₀ and refines the comparisons of D over F₀;
- F has an ample degree.

(OAI26lib, G/Cox/Refinement.lean: Frame.exists_ample_refinement.)

*Needs:* 4.2, 4.3, 4.4, 4.5, 4.6.

*API.*
- The frames with bounds that refine F₀ and the comparisons of a set over F₀ are closed under subdivision along rays with q = 1 (4.3).

Route:

1. *First, the comparisons.* Proceed by induction on D. Among ample frames with bounds that have F₀'s weights, refine F₀ and refine the comparisons already treated, take one of least conflict count for the next d.
   - A failing comparison gives, by 4.4, a ray with q = 1 that lowers the count.
   - Subdivision along it (4.3(a)) keeps the weights, the bounds and the refinement. It keeps ampleness (4.5(b)) and the comparisons treated (4.3(b)).
   - So the minimum has no failing comparison.

   F₀ itself is ample (4.5(a)).
2. *Then, the lattices.* Among all ample frames with bounds that refine F₀ and the comparisons of D, take one of least index pair, the indices being finite by 4.5(c). A subdivision of one is again one, by 4.2(a), 4.3 and 4.5(b). So 4.6 forces every active lattice to be ℤ^T, and 4.5(d) gives the ample degree.

**Checks.**

- *Already ample.* The anchored frame of 4.1, Checks, with D = ∅, is its own ample refinement, with θ = (−1) (4.5, Checks).
- *No axes.* With T = ∅, every weight is 0, the only character is the empty one, and θ = () is an ample degree with pivot 0 and no lifts: the inequalities read e_i ≥ 0. So a frame with bounds and no axes is its own ample refinement.

*Status:* T1 given 4.3–4.6.

### Examples

- The anchored one-axis frame of 4.1.
- The index-2 frame of 4.3, its ray (1, 1) with q = 2, and the comparison with the cone ⟨(1, 0), (1, 2)⟩.
- The conflict cleared in 4.4.

### Dependencies

4.1 uses Mathlib's finitely supported functions and ℚ-vector spaces. 4.2 uses 4.1. 4.3 uses 4.1 and 4.2. 4.4 uses 4.1 and 4.3. 4.5 uses 4.1, 4.3 and Mathlib's submonoid and subgroup closures and index. 4.6 uses 4.3, 4.5 and Mathlib's finite abelian groups, and is compared with ConeComplexesAndSubdivisions §§3.1–3.2. 4.7 uses 4.2–4.6.

## Layer 5: Presentations of a marked algebra

Fix a marked algebra with a valuation family g. X is the set of centred valuations and Γ = 𝕍.

### 5.1 Presentations and compatible frames

Define `Presentation`. A *presentation* consists of:

- a finite family (z_j)_(j ∈ J) of nonzero homogeneous elements of A;
- subsets base, mark ⊆ J with z(base) = G and z(mark) = M.

Its values are v(x, j) = x(z_j) (`Presentation.value`), and its Laurent monomials z^a, a ∈ ℤ^J, are `Presentation.monomial`.

A frame of the presentation is *compatible* (`Presentation.IsCompatible`) when:

- it has bounds;
- deg_j = 0 for j ∈ base;
- some β ∈ ℤ^T with β ≤ 0 is the character of every mark;
- some mark is active at every x;
- ρ(x) = 0 when depth(x) = 0.

(OAI26lib, G/Presentation.lean: Presentation, Compatible.)

Prove: for a compatible frame, w(x, j) = −depth(x) for every mark j, and ρ(x) = 0 exactly when depth(x) = 0.

*Needs:* 1.2, 1.3, 4.1.

*API.*
- Base indices have weight 0, and their values x(z_j) ≤ 0.

Route:

1. All marks have weight ⟨β, ρ(x)⟩.
2. An active mark has weight equal to its value, which is ≤ −depth(x). A mark of value −depth(x) gives the reverse inequality by bounds.
3. If ρ(x) = 0, this weight is 0. The converse is compatibility.

**Checks.**

- *The line.* For k[t] with marks {t}, take J = {j₀, j₁, m}, z = (1, t, t), base = {j₀, j₁} and mark = {m}. Take T = {τ}, deg = (0, 0, −e_τ) and ρ(x)_τ = depth(x). This frame is compatible:
  - x(t) ≤ 0 = w for j₁;
  - x(t) = −depth(x) = w for m.

  It is anchored with m = 1. The mark must be an index of its own: as a base index its character would be 0, forcing depth 0.

*Status:* definitions T1; the claim T1.

### 5.2 Cartier expansions and bounds

Let p be a natural number (in every use, the characteristic of the perfect field k), and fix a presentation with a frame. A *Cartier expansion* at x under a condition on (j, a) (`Presentation.HasCartierExpansion`) is a set Y ⊆ J with at most n elements such that every z_j is a k-combination of Laurent monomials z^a (a ∈ ℤ^J) with:

- a_i ≥ 0 at every i inactive at x;
- p | a_i for i ∉ Y;
- the condition.

The presentation and frame have:

- *scalar bounds* (`Presentation.HasScalarBounds`) when, for some finite D ⊆ ℤ^J, every x has a Cartier expansion under a ∈ D and ⟨a, w(x)⟩ ≤ w(x, j);
- *vector bounds* (`Presentation.HasVectorBounds`) when every x has a Cartier expansion under (Σ_i a_i·deg_i)_t ≤ (deg_j)_t for every t with ρ(x)_t ≠ 0.

A presentation *admits an anchored frame* (`Presentation.AdmitsAnchoredFrame`) when some compatible anchored frame has scalar bounds.

The presentation and frame *cover* a list Z when:

- r_x(z_j) ≤ w(x, j) for all x and j;
- every f ∈ Z is some z_j with r_x(f) = w(x, j) for all x.

The family *admits scalar bounds* when, for some list Z, every presentation with a frame covering Z has scalar bounds. (OAI26lib, G/Presentation.lean: CartierExpansion, ScalarBounds, VectorBounds, AdmitsAnchoredFrame; G/ValuationFamily/Basic.lean: CoversGenerators, AdmitsScalarBounds.)

*Needs:* 2.3, 2.4, 4.1, 5.1.

*API.*
- Expansions under a condition persist under any weaker condition.
- Exponents may be extended by zero to a larger index set.

**Checks.**

- *The line.* For the presentation of 5.1, Checks, with n = 1, Y = {m} and D = {0, e_m} give scalar bounds:
  - z_(j₀) = z^0;
  - z_(j₁) = z^(e_m), with ⟨e_m, w⟩ = −depth ≤ 0;
  - z_m = z^(e_m).

  The same expansions give vector bounds: (deg_m)_τ = −1 ≤ 0 and −1 ≤ −1. The choice Y = {j₁} fails, since ⟨e_(j₁), w⟩ = 0 exceeds w(x, m) = −depth(x) at positive depth.

*Status:* definitions T1.

### 5.3 Scalar bounds of a finitely covered family

**Statement.** Let k be perfect of characteristic p. A valuation family with a finite cover admits scalar bounds. (OAI26lib, G/ValuationFamily/CartierExpansion.lean: admitsScalarBounds_of_frames.)

*Needs:* 2.1, 2.3, 3.3, 5.2.

*API.*
- lead is multiplicative on monomials: lead((y/d³)^q·x^e) = (lead y/(lead d)³)^q·(lead x)^e.

Route:

1. *The list.* Z is the list of the leading parts of the coordinates, the denominators and the sets Y_F (3.3, with V = span(G)) of the finitely many frames of the cover.
2. *An active denominator.* Given a presentation and frame covering Z, and x, take the frame F of the cover adapted to (tilt_x, g(x)). The leading part of its denominator is an active coordinate, since its value x(lead d) = tilt_x(d) − W(d) = r_x(d) equals its weight.
3. *Expansion.* Expand each z_j by 3.3 for h = g(x), and take leading parts by 2.3(c). Terms with g(x)(t) ≤ g(x)(z_j) have W(t) ≤ W(z_j), and those of weight W(z_j) have r_x(t) ≤ r_x(z_j).
4. *The surviving monomials.* Each is a Laurent monomial z^a in coordinates covering Z, and:
   - a ≥ 0 except at the denominator, which is active;
   - p | a_i off the at most n coordinate indices of the frame;
   - a lies in a finite candidate set, with q ≤ p(N + 1) and e_i < q;
   - ⟨a, w(x)⟩ = r_x of the monomial ≤ r_x(z_j) ≤ w(x, j).

**Checks.**

- *The line.* For the family of 2.3, Checks, with the frame (t) and d = 1, the list Z is {1, t}: the denominator 1 has value 0 = tilt_x(1) = g(x)(1), so it is active, and the coefficient exponents 0 and e_m of 5.2, Checks, form the finite candidate set.

*Status:* T1 given 3.3.

### 5.4 The anchored presentation

**Statement** (`ValuationFamily.exists_presentation_admitsAnchoredFrame`). Let k be perfect of characteristic p. If a valuation family over a marked algebra has a finite cover, some presentation admits an anchored frame. (OAI26lib, G/ValuationFamily/ScalarPresentation.lean: exists_anchored_presentation_of_idealValues, exists_anchored_presentation.)

*Needs:* 2.4, 5.1, 5.2, 5.3.

*API.*
- A list with a shared maximum has b(x) ≤ 0, with equality at depth 0.

Route:

1. *Ideal values.* Let Z be the list of 5.3. By 2.4(b), N_f·r_x(f) = b_f(x) − b′_f(x) for f ∈ Z, with lists of shared maxima.
2. *Axes and radii.* The axes are the lists M, b_f and b′_f, one per role: one for M and two for each f ∈ Z, kept apart even when two of these lists are equal. Put N = ∏_f N_f and ρ(x)_b = −b(x)/N ≥ 0.
3. *Coordinates.* There are three kinds:
   - G, with character 0;
   - the members of Z: f has character (N/N_f)·(e_(b′_f) − e_(b_f)), with weight r_x(f);
   - the members of each list b, with character −N·e_b and weight b(x).

   The marks are the members of the list M.
4. *Verification.* The frame is compatible and anchored:
   - lists attain their maxima, so the frame is anchored with m = N, and a mark is active;
   - ρ = 0 at depth 0, by 2.4(a);
   - bounds hold because x ≤ r_x ≤ weight on coordinates.

   It covers Z, since shared maxima give r_x ≤ weight on list members. So 5.3 gives scalar bounds.

**Checks.**

- *The line.* For the family of 2.3, Checks, the list of 5.3 is Z = {1, t}. Its ideal values are b_t = {t}, b′_t = {1} and b_1 = b′_1 = {1}, all with N = 1.
  - There are five axes, M, b_t, b′_t, b_1 and b′_1, although M and b_t are the same list. The radii are depth(x) on M and b_t, and 0 on the three axes whose list is {1}.
  - The coordinate t ∈ Z has character e_(b′_t) − e_(b_t) and weight 0 − depth(x) = r_x(t).

  The smaller frame of 5.1, Checks, with the single axis M, is also compatible and anchored with scalar bounds (5.2, Checks).

*Status:* T1 given 2.4 and 5.3.

### 5.5 Ample presentations

An *ample presentation* consists of:

- a presentation;
- a compatible frame with axes T;
- θ ∈ ℤ^T with all entries < 0;
- an ample monomial of degree θ at every centred x.

(OAI26lib, G/Center/AmplePresentation.lean: AmplePresentation, exists_of_anchored.)

**Statement** (`Presentation.exists_ample_of_admitsAnchoredFrame`). If a presentation admits an anchored frame, there is an ample presentation with vector bounds on the same presentation. No hypothesis on k or on p is used.

*Needs:* 4.2, 4.5, 4.7, 5.1, 5.2.

*API.*
- A compatible frame refined with bounds stays compatible.

Route:

1. *The refinement.* Apply 4.7 to the anchored frame and to D′ = {e_j − a : j ∈ J, a ∈ D}.
2. *Compatibility.* Values ≤ new weights ≤ old weights, so active indices of J stay active; in particular an active mark stays active. Base characters stay 0, mark characters stay equal and ≤ 0, and zero radii stay zero.
3. *Vector bounds.* Take a scalar expansion at x for the anchored frame F₀, with a ∈ D, and write w₀ for the weights of F₀ and deg′ for the characters of the new frame:
   - a ≥ 0 at the indices of J inactive for F₀. The indices of J inactive for the new frame are among them (4.2(b)), so the expansion is a Cartier expansion at x for the new frame;
   - e_j − a is admissible at x for F₀, and ⟨e_j − a, w₀(x)⟩ = w₀(x, j) − ⟨a, w₀(x)⟩ ≥ 0 by the scalar bound;
   - so, as the new frame refines the comparisons of D′ over F₀, (deg′_j − Σ_i a_i·deg′_i)_t ≥ 0 wherever the new ρ(x)_t ≠ 0.

**Checks.**

- *The line.* The frame of 5.1, Checks, with θ = (−1), π = e_m and λ_τ = −e_m (4.5, Checks), is an ample presentation with vector bounds (5.2, Checks).

*Status:* T1 given 4.3–4.6, through 4.7.

### Examples

The line k[t] with marks {t}:

- the presentation (1, t, t) with one axis;
- radius depth(x);
- scalar and vector bounds with Y = {m};
- ample degree −1.

### Dependencies

5.1 uses 1.2, 1.3 and 4.1. 5.2 uses 2.3, 2.4, 4.1 and 5.1. 5.3 uses 2.1, 2.3, 3.3 and 5.2. 5.4 uses 2.4 and 5.1–5.3. 5.5 uses 4.2, 4.5, 4.7, 5.1 and 5.2.

## Layer 6: The centre and its blow-up points

Fix an ample presentation of a marked algebra. On I = J ⊔ T:

- the coordinates are z_j for j ∈ J and z_t = 1 for axes;
- the characters are deg_j and e_t.

The *centre* (`Presentation.centre`, the set of its generating monomials) is C = A·span{z^a : a ∈ ℕ^I of character θ}. At a centred x, let (π, λ) be the ample monomial. The *normalised coordinates* u_i = z^(e_i − Σ_t (char_i)_t·λ_t) have character 0. No characteristic hypothesis is used in this layer.

### 6.1 Values of monomials

**Statement.** Let a ∈ ℤ^I with a ≥ 0 off I_x. Then x(z^a) ≤ ⟨char(a), ρ(x)⟩, with equality exactly when a is supported on I_x. Hence:

- x(z^π) = ⟨θ, ρ(x)⟩ is the largest x-value of the monomials z^a with a ≥ 0 and char(a) = θ;
- this value is 0 exactly when depth(x) = 0.

(OAI26lib, G/Center/AmplePresentation.lean: value_monomial_le, value_monomial_eq_iff, dot_zero_iff.)

*Needs:* 4.1, 4.5, 5.1, 5.5.

*API.*
- x(u_i) ≤ 0, with equality for i ∈ I_x.

Route:

1. Each x(z_i) is ≤ its weight, with equality exactly on I_x; for axes, 0 ≤ ρ_t. Pair with a.
2. ⟨θ, ρ⟩ = 0 exactly when ρ = 0, since θ < 0 ≤ ρ. That holds exactly at depth 0 (5.1).

**Checks.**

- *The line.* z^π = t has x(t) = −depth(x) = ⟨θ, ρ(x)⟩ with θ = (−1). The monomial t² = z^(e_(j₁) + e_m) has value −2·depth(x) < −depth(x) at positive depth, since j₁ is inactive there.

*Status:* T1.

### 6.2 The centre and saturated blow-up points

A local subalgebra R ⊇ A of K is *saturated* for a centred x when three conditions hold:

- (i) z^a ∈ R for every a of character 0 with a ≥ 0 off I_x;
- (ii) such a z^a has its inverse in R only if a is supported on I_x;
- (iii) R ⊆ U for every subalgebra U ⊆ R that contains all these z^a and contains the inverse in R of each of its own elements that has one.

(OAI26lib, G/Center/CharacterLift.lean: Coordinates, CharacterLift, Saturated; G/Center/Blowup.lean: exists_saturated_blowup.)

**Statement.** There is a finite set S of homogeneous elements of A such that:

- A·span(S) = C ≠ 0;
- for every local subalgebra R ⊇ A of K, the boundary is a unit for R exactly when C is;
- every blow-up point R of C over A is saturated for some centred x.

*Needs:* 1.2, 1.3, 4.5, 5.1, 5.5, 6.1; ResolutionInPositiveCharacteristic §3.1 (spans and principal spans); ResolutionInPositiveCharacteristic §3.2 (domination); ResolutionInPositiveCharacteristic §3.3 (blow-up points); LocalUniformization Layer 2 (its section on points of the blow-up of a submodule of a field).

*API.*
- For a finite set t ⊆ A of nonzero elements and x dominating a local R ⊇ A, if A·span(t) is principal over R, then it is R·f for any f ∈ t of largest x-value.

Route:

1. *S.* A is Noetherian (1.2), so C is generated by finitely many of its generating monomials. Let S be these monomials, which are homogeneous. C ≠ 0, since z^π ∈ C at the zero valuation.
2. *Principal spans.* For a local R ⊇ A, take x dominating R (1.3(c)). Let t ⊆ A be finite with nonzero members, and f ∈ t of largest x-value.
   - If A·span(t) is principal over R, it is R·g for a generator g ∈ t: R·span(t) ≠ 0, as the members of t are nonzero, and the argument of ResolutionInPositiveCharacteristic §3.1(a), applied to the members of t as generators, gives g.
   - Then f/g ∈ R has value ≥ 0, so it is a unit, and the span is R·f.
   - Hence A·span(t) is a unit for R exactly when x(f) = 0.
3. *Support.* For C, use 6.1. For the boundary, use a mark of value −depth(x). Both conditions say depth(x) = 0.
4. *Saturation.* Let R be a blow-up point, and x dominate it.
   - R·C = R·z^π, by step 2 and 6.1.
   - z^π·u_i is a generator of C, because π + e_i − Σ_t (char_i)_t·λ_t ≥ 0. So u_i ∈ R.
   - z^a = ∏ u_i^(a_i) for a of character 0, and u_i is a unit when i ∈ I_x (value 0 by 6.1). This gives (i).
   - (ii) follows from 6.1 and domination.
5. *(iii).* Such a U contains A, since generators have character 0. It is local and dominated by R, and z^π divides every generator of C in U, so C is principal over U. Minimality of blow-up points (LocalUniformization §2.6) gives R ⊆ U.

**Checks.**

- *The line.* The centre of the ample presentation of 5.5, Checks, is C = A·span{t^(a_(j₁) + a_m) : a_m = a_τ + 1} = (t). Its blow-up points are the local localisations of k[t].
  - At the origin, u_(j₁) = t, u_m = 1 and u_τ = t, all of character 0.
  - The saturated z^a are the monomials in t.

*Status:* T1 given 6.1. The form in OAI26lib (G/Center/Blowup.lean: exists_saturated_blowup) assumes K essentially of finite type over k. Here this follows from 1.2(b) and is not assumed.

### Examples

For the line k[t]:

- the centre (t);
- the normalised coordinates at the origin;
- the support clause: C and the boundary are units for exactly the local rings at which depth(x) = 0.

### Dependencies

6.1 uses 4.1, 4.5, 5.1 and 5.5. 6.2 uses 1.2, 1.3, 4.5, 5.1, 5.5, 6.1, ResolutionInPositiveCharacteristic §§3.1–3.3, and the blow-up points of LocalUniformization §2.6.

## Layer 7: Regularity and the resolving centre

In this layer k is perfect of characteristic p. Fix an ample presentation with vector bounds.

### 7.1 Cartier expansions with characters

**Statement.** At each centred x there is P ⊆ I, containing T, with at most n + |T| elements, such that every coordinate z_i is a k-combination of monomials z^a with:

- char(a) = char_i;
- a ≥ 0 off I_x;
- p | a_l for l ∉ P.

(OAI26lib, G/Center/AmplePresentation.lean: exists_cartierExpansion.)

*Needs:* 5.2, 5.5, 6.1.

*API.*
- Axis exponents do not change z^a, since z_t = 1.

Route:

1. Take the vector-bound expansion of z_j at x, with its set Y, and put P = Y ∪ T.
2. Add axis exponents a_t = (deg_j − Σ_i a_i·deg_i)_t. These correct the character, and they are nonnegative at inactive axes, where ρ(x)_t ≠ 0.
3. An axis coordinate is z^(e_t).

**Checks.**

- *The line.* At the origin, P = {m, τ}, with |P| = 2 = n + |T|. Then z_(j₁) = z^(e_m + e_τ), with character −1 + 1 = 0.

*Status:* T1.

### 7.2 Frobenius generators at a saturated point

**Statement.** Let R be a local subalgebra of K saturated for x (6.2), and P as in 7.1. There are lifts λ′ of the e_t, with normalised coordinates u′, and a set Q ⊆ I with these properties:

- P ∖ I_x ⊆ Q;
- |Q| + |T| ≤ |P|;
- every subalgebra of R containing all p-th powers of R and the u′_i, i ∈ Q, is R.

(OAI26lib, G/Center/FrobeniusGenerators.lean: exists_frobenius_generators.)

*Needs:* 4.5, 6.1, 6.2, 7.1.

*API.*
- A subalgebra U ⊆ R containing R^p contains the inverse in R of each of its elements, via y⁻¹ = (y⁻¹)^p·y^(p−1).

Route:

1. *Active exponents.* Let j be an active index. Dividing the expansion of z_j by z_j writes 1 as a k-combination of admissible character-0 monomials z^(a − e_j), which lie in R by (i). One of them is a unit, since R is local. By (ii), a is supported on I_x.
2. *The set B.* With the lifts, every character is char(a′) for some a′ supported on I_x with p | a′_l off P ∩ I_x. Take B ⊆ P ∩ I_x minimal with this property.
   - Characters modulo p are determined by the exponents at B, so |B| ≥ |T|.
   - By minimality, a character-0 exponent supported on I_x, with entries divisible by p off B, is divisible by p.
3. *p-th powers.* Choose lifts λ′_t of e_t with p | entries off B. Then the u′_j, j ∈ B, are p-th powers of elements of R.
4. *Q.* Put Q = P ∖ B, and let U ⊆ R contain R^p and the u′_i, i ∈ Q.
   - U contains the inverses in R of its elements, and the u′_i for i ∈ P.
   - For i ∉ P, u′_i = z_i/z^(λ′(char_i)) is, by 7.1, a k-combination of ∏_l u′_l^(b_l), with p | b_l for l ∉ P and b_l < 0 only at active l. So u′_i ∈ U.
5. *Conclusion.* Every admissible character-0 monomial is ∏_l u′_l^(a_l), so it lies in U, and (iii) gives R ⊆ U.

**Checks.**

- *The line at the origin.* Here I_x = {j₀, m} and P = {m, τ}.
  - B = {m}, since char(e_m) = −1 generates ℤ, and |B| = 1 = |T|.
  - Q = {τ}, with λ′_τ = −e_m and u′_τ = z^(e_τ + e_m) = t.
  - Every subalgebra of k[t]_(t) containing its p-th powers and t is k[t]_(t), as k is perfect.
- *The inverse identity.* For y = 1 + t in k[t]_(t), (y⁻¹)^p·y^(p−1) = y^(−1) for p = 2 and p = 3 alike, so the subalgebra generated by R^p and t contains y⁻¹.

*Status:* T1.

### 7.3 The resolving centre of an ample presentation

**Statement** (`Presentation.resolves_centre`). Let k be perfect of characteristic p. An ample presentation with vector bounds gives a resolving centre: A·span(S), for the set S of 6.2, is nonzero, equals the centre C, and resolves the boundary over A. (OAI26lib, G/Center/Resolution.lean: formallySmooth_and_isMonomial, resolves_boundary; FR/RegularLocalRing.lean: isPBasis_of_isPSpanning, regular_of_isPSpanning, IsPBasis.partialParameters; FR/Etale.lean: IsPBasis.formallySmooth.)

*Needs:* 5.1, 6.1, 6.2, 7.1, 7.2; ResolutionInPositiveCharacteristic §3.3 (resolving); LocalUniformization Layer 2 (its section on points of the blow-up of a submodule of a field); SchemeAndStackFoundations Layer 4 (its section on ideal sheaves monomial along a strict normal crossings support); DerivedDeRhamCohomology §0.27 (p-bases of local rings and regularity over a perfect field).

*API.*
- A family p-spans R exactly when R is generated by R^p and the family, as a ring.

Route:

1. *Support.* This is 6.2.
2. *The point.* Let R be a blow-up point of C, saturated for x by 6.2. It is a local domain essentially of finite type over k (LocalUniformization §2.6(d)) containing A. So trdeg_k R = n ≥ |Q|.
3. *Formal smoothness.* The u′_i, i ∈ Q, p-span R, by 7.2: k lies in the p-th powers, being perfect. So they form a p-basis and R is regular (DerivedDeRhamCohomology §0.27(c)), and R is formally smooth over k (DerivedDeRhamCohomology §0.27(a)).
4. *Marks.* Let β be the common mark character. Each mark is z_j = u′_j·∏_t u′_t^(−β_t), and some active mark has u′_j a unit. So the ideal of R cut by the boundary is generated by ∏_t u′_t^(−β_t).
5. *Monomiality.* u′_t is a unit for active t. Inactive axes lie in P ∖ I_x ⊆ Q, and those u′_t have negative value, by 6.1. So they are p-basis members in the maximal ideal, hence part of a regular system of parameters (DerivedDeRhamCohomology §0.27(b)). So the ideal is monomial (SchemeAndStackFoundations §4.26, *ideal sheaves monomial along a strict normal crossings support*).

**Checks.**

- *The line.* At the origin, u′_τ = t is a p-basis of k[t]_(t) lying in the maximal ideal. The boundary ideal is (u′_τ^(−β_τ)) = (t), since β = −e_τ.
- *Perfectness is needed.* For k = 𝔽_p(s) and R = k[t]_(t), t does not p-span R. The subring generated by R^p and t lies in 𝔽_p(s^p)(t), which does not contain s.

*Status:* T1.

### 7.4 Resolving centres from a finite cover

**Statement** (`hasResolvingCenter_of_hasFiniteCover`). Let k be a perfect field of prime characteristic p, and K essentially of finite type over k. If some valuation family over a marked algebra has a finite cover (2.3), the marked algebra has a resolving centre (1.2). That is, for some finite set S of homogeneous elements of A, A·span(S) ≠ 0 resolves the boundary A·span(M) over A (ResolutionInPositiveCharacteristic §3.3).

This is the second named input of ResolutionInPositiveCharacteristicPartII. (OAI26lib, G/AffineResolution.lean, where the proof of affine_resolution applies the declarations of 5.4, 5.5 and 7.3 in turn; no single declaration states it.)

*Needs:* 1.2, 2.3, 5.4, 5.5, 7.3; ResolutionInPositiveCharacteristic §3.3 (resolving).

*API.*
- The hypothesis "K essentially of finite type over k" follows from the others (1.2(b)).

Route: 5.4 gives a presentation admitting an anchored frame, and 5.5 an ample presentation with vector bounds. Then 7.3 gives a resolving centre A·span(S) = C ≠ 0, with S the finite set of homogeneous elements of 6.2.

**Checks.**

- *The line.* The line k[t] with marks {t} and the family of 2.3, Checks, has the resolving centre S = {t}, as computed through 5.4–7.3.
- *Marks {1}.* Every centred valuation has depth 0, so every radius vanishes. The boundary is the unit ideal, and C is a unit at every local R ⊇ A. So the blow-up points are the local localisations of A, as in 1.2, Checks.
- *Dimension zero.* For A = K = k with G = M = {1}, so n = 0, every centred valuation is 0 on K^× and has depth 0. The presentation (1) with no axes is compatible and anchored, its centre is C = A, and P = Q = ∅. The only blow-up point is k, which is its own ring of p-th powers as k is perfect, and the boundary ideal is the unit ideal, monomial with no parameters.

*Status:* T1 given 5.4, 5.5 and 7.3.

### Examples

The line k[t] with marks {t}, from the valuation family −depth(x)·ord_t to its resolving centre (t): P = {m, τ}, B = {m}, Q = {τ} and u′_τ = t.

### Dependencies

7.1 uses 5.2, 5.5 and 6.1. 7.2 uses 4.5, 6.1, 6.2 and 7.1. 7.3 uses 5.1, 6.1, 6.2, 7.1, 7.2, ResolutionInPositiveCharacteristic §3.3, the blow-up points of LocalUniformization §2.6, the monomial ideals of SchemeAndStackFoundations §4.26 (*ideal sheaves monomial along a strict normal crossings support*), and the p-bases of local rings of DerivedDeRhamCohomology §0.27. 7.4 uses 1.2, 2.3, 5.4, 5.5, 7.3 and ResolutionInPositiveCharacteristic §3.3.

## Downstream consumers

- **ResolutionInPositiveCharacteristicPartII** derives the graded affine statement of ResolutionInPositiveCharacteristic from two named inputs. 7.4 is the second input. Its vocabulary is that of Layers 1 and 2: weights, marked algebras, centred valuations, tilts, Cartier frames, valuation families, finite covers and ideal values.
- **ResolutionInPositiveCharacteristicPartIII**: its simultaneous refinement needs Cartier frames, which 2.1 states, common-maximum formulas, which 2.2 states, and a C_e-stable finite-dimensional subspace, which 3.1(c) states.

## Scope and ownership

This roadmap owns six things:

- the route of the resolving-centre statement, 7.4, from a finitely covered valuation family;
- presentations, Cox frames, their subdivisions along rays, and the ample refinement;
- the ample centre and its saturated blow-up points;
- regularity at blow-up points through Frobenius generators;
- Cartier expansions of bounded value, including the Cartier filtration;
- the vocabulary of Layers 1 and 2, which it shares with ResolutionInPositiveCharacteristicPartII.

Elsewhere:

- *ResolutionInPositiveCharacteristic.* Spans, localisations, domination, "smooth off", resolving and blow-up points belong to ResolutionInPositiveCharacteristic §§3.1–3.3. It adds blow-up points of a submodule of a field as LocalUniformization §2.6 and monomial ideals along a strict normal crossings support as SchemeAndStackFoundations §4.26. The graded affine statement and its consequences are its own.
- *ResolutionInPositiveCharacteristicPartII.* It owns:
  - the existence of weights from multigradings and of homogeneous generating sets;
  - homogeneous frames off the boundary;
  - shifts, graded motions and orbits, and the existence of a finitely covered valuation family;
  - the deduction of the graded affine theorem;
  - the further clauses of its addition on p-bases of rings.
- *Parts III and IV.* ResolutionInPositiveCharacteristicPartIII and ResolutionInPositiveCharacteristicPartIV own the statement of the simultaneous refinement, the first named input of Part II, and the first layers of the argument behind it. The rest of that argument is outside this roadmap.
- *p-bases of fields* belong to DerivedDeRhamCohomology §0.23 and are already in the library as Tau Ceti `TauCeti.IsPBasis`, with the basis of p-monomials `TauCeti.IsPBasis.fintypeBasis`; 2.1 builds Cartier frames and Cartier coefficients on them rather than on a p-basis notion of its own. *p-bases of local rings* belong to DerivedDeRhamCohomology §0.27, a section written for this roadmap at the end of that roadmap's Layer 0.
- *Semilinear systems over a field with finite fixed field* belong to PurityForFlatCohomology §5.11, a section written for this roadmap at the end of that roadmap's Layer 5. Katz's fixed basis, PurityForFlatCohomology §5.6, is a different statement.
- *Multiplicities and star subdivisions of cones* belong to ConeComplexesAndSubdivisions §§3.1–3.3. Here they are compared, not used: a frame's rays subdivide a family of lattices of characters over a set of points, with radii, not a fan.
- *The Abhyankar inequality* belongs to LocalFieldsRamificationPartII §5.3.
- *Centres of valuations on a subring*, the prime ideal of the elements of value below 1, are already in the library: Tau Ceti `Valuation.centerIdeal` and `Valuation.isPrime_centerIdeal`. 1.3 names the centre of a centred valuation through them.
- *Valuation subrings, Hahn embeddings, the hyperreals and valuations trivial on a subring* belong to Mathlib. So does the notion of an infinitesimal hyperreal, measured by Mathlib's Archimedean classes as 0 < `ArchimedeanClass.mk` a: this roadmap uses that measure and states no infinitesimality predicate of its own.

## Exact supplier contracts

### From Mathlib

- *Fields and Frobenius.* `PerfectField`, `CharP`, `ExpChar`, `frobenius`, `frobeniusEquiv`, `RingHom.rangeRestrictFieldEquiv` (a field homomorphism is an isomorphism onto its image, used to take the p-th root of an element of K^p), `Polynomial.card_roots'`, `Algebra.trdeg`.
- *Finiteness of algebras.* `Algebra.FiniteType.isNoetherianRing`, `Algebra.EssFiniteType`.
- *Smoothness and regularity.* `Algebra.FormallySmooth`, `IsRegularLocalRing`, `IsLocalRing`.
- *Valuations and their rings.* `Valuation`, `Valuation.IsTrivialOn`, `ValuationSubring.valuation`, `LocalSubring`, `LocalSubring.exists_le_valuationSubring`, and the logarithm and exponential `WithZero.log` and `WithZero.exp` of the multiplicative carrier.
- *Archimedean classes and the hyperreals.* `ArchimedeanClass.mk` (an element is infinitesimal when its class is positive), `FiniteArchimedeanClass`, `hahnEmbedding_isOrderedAddMonoid`, `Hyperreal`, `Hyperreal.epsilon`, `Hyperreal.archimedeanClassMk_epsilon_pos`.
- *Groups and lattices.* `AddSubmonoid.closure`, `AddSubgroup.closure`, `AddSubgroup.index`, `AddCommGroup.equiv_directSum_zmod_of_finite'`, `Finsupp`.
- *Linear algebra.* `Submodule.span`, `Submodule.pow_succ`, `Module.Finite`, `Module.Free`, `Module.finBasis`, semilinear maps.
- *Ordered ℚ-vector spaces.* `Module ℚ`, `IsOrderedModule`.

### From Tau Ceti

- `Valuation.centerIdeal`, `Valuation.mem_centerIdeal` and `Valuation.isPrime_centerIdeal`. For a commutative ring R, an R-algebra K and a valuation w of K with values in a linearly ordered commutative group with zero, bounded by 1 on the image of R: the ideal of the elements of R of value below 1, its membership criterion, and its primality, with no nontriviality hypothesis. 1.3 takes R = A and w the multiplicative form of a centred valuation x, whose bound is x ≤ 0 on A.
- `TauCeti.IsPBasis`, `TauCeti.pMonomial`, `TauCeti.isPBasis_iff_fintype` and `TauCeti.IsPBasis.fintypeBasis`. For a field K of prime characteristic p and a family x in K: the p-monomials of x, the statement that they form a basis of K over the subfield K^p of p-th powers, its form for a finite family through linear independence and spanning over K^p, and, for a finite p-basis, that basis of K over K^p indexed by the exponents with entries below p. A Cartier frame of 2.1 carries `TauCeti.IsPBasis` for its tuple, and its Cartier coefficients are the p-th roots of the coordinates in `TauCeti.IsPBasis.fintypeBasis`. Because c ↦ c^p is a bijection from K onto K^p, this is bijectivity of `pSum`. The same files give the differentials of a p-basis as a basis of the differentials of K and the free prescription of derivations on a p-basis (`TauCeti.IsPBasis.kaehlerBasis`, `TauCeti.IsPBasis.derivationEquiv`), for a base whose image lies in K^p.
- `TauCeti.formallySmooth_of_isRegularLocalRing` and `TauCeti.IsRegularLocalRing.of_formallySmooth`. These are reached through ResolutionInPositiveCharacteristic §3.3, which identifies regular and formally smooth local algebras essentially of finite type over a perfect field.

### From TauCetiRoadmap.ResolutionInPositiveCharacteristic

- §3.1: spans, units for R, principal spans, the ideal cut by a subspace, and clause (a).
- §3.2: localisations and domination.
- §3.3: "smooth off", blow-up points, charts and "resolves", with regular ⇔ formally smooth.
- Through the sections it adds to other roadmaps:
  - LocalUniformization §2.6, *points of the blow-up of a submodule of a field*: clause (a), clause (d) (essentially of finite type) and the minimality in the definition;
  - SchemeAndStackFoundations §4.26, *ideal sheaves monomial along a strict normal crossings support*: part of a regular system of parameters, and monomial ideals.

### From TauCetiRoadmap.LocalFieldsRamificationPartII

- §5.3: the Abhyankar inequality, rr(Γ_L/Γ_K) + trdeg(κ_L/κ_K) ≤ trdeg(L/K). It is used over a trivially valued base field.

### From TauCetiRoadmap.ConeComplexesAndSubdivisions

- §§3.1–3.2: multiplicity, box points and the index formula. They are compared in 4.6, not used.

### From TauCetiRoadmap.DerivedDeRhamCohomology

- §0.23: p-bases of fields, used in 2.1 and in §0.27 for the residue field.
- §0.27, *p-bases of local rings and regularity over a perfect field*, the section written for this roadmap at the end of Layer 0 (André–Quillen criteria and local differential algebra). Used in 7.3: for a commutative ring with p = 0, p-independent, p-spanning and p-basis families and their Cartier coefficients; (a) a ring with a p-basis is formally smooth over every perfect ring of characteristic p of which it is an algebra; (b) in a local ring with a p-basis, the members of the p-basis in the maximal ideal are part of a regular system of parameters; (c) for a local algebra R essentially of finite type over a perfect field k of characteristic p, a finite p-spanning family with at most trdeg_k R members is a p-basis, and R is regular. The statements are those of OAI26lib, FR/PBasis.lean (IsPIndependent, IsPSpanning, IsPBasis, coeff), FR/Etale.lean (IsPBasis.formallySmooth) and FR/RegularLocalRing.lean (finrank_absoluteDerivation_eq_embeddingDim_add_trdeg, regular_iff_finrank_absoluteDerivation_le, isPBasis_of_isPSpanning_local, regular_of_isPSpanning, IsPBasis.partialParameters).

### From TauCetiRoadmap.PurityForFlatCohomology

- §5.11, *semilinear systems over a field with finite fixed field*, the section written for this roadmap at the end of Layer 5 (perfectoid rings: Dieudonné modules and the key formula). Used in 3.2, through its chain clause (c): for an automorphism σ of a field k with finite fixed field and finitely many σ-semilinear endomorphisms C_i of a finite-dimensional k-space E, one finite set of subspaces of E contains every chain S of subspaces each of whose members is {v : C_i v ∈ r(i) for all i} for members r(i) of S. The section also proves the finiteness of the equivariant maps to a system with joint kernel 0 and of the saturated subspaces; the statements are those of OAI26lib, LA/Semilinear.lean (finite_equivariant_maps, finite_saturated_subspaces, exists_finite_cover_of_chains).

## References

- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean, commit 25d68c0 (update of December 19, 2026), Lean 4 with Mathlib. Files read are listed by short name under Conventions and by section. Machine-written and unrefereed; read as text.
