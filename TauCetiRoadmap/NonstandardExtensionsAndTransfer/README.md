# Roadmap: nonstandard extensions and transfer

**Summary.** The results this roadmap ultimately serves are arithmetic and are stated given named inputs: for elliptic curves over ℚ, that all zeros of the completed L-function lie on the central line Re s = 1 (ZerosOfEllipticLFunctions) and that the rank equals the order of vanishing of the L-function at s = 1 (RankAndOrderOfVanishing), and that abelian varieties over number fields have finite Tate–Shafarevich groups (TateShafarevichFiniteness). They are reached through the planned HyperfiniteLengthCategories and SimultaneousNearMinimizers roadmaps, which argue with hyperfinite objects in ultrapowers and take their nonstandard analysis from here; this roadmap is general mathematics in its own right and proves no arithmetic.

The roadmap builds the ultrapower model of a nonstandard extension along an ultrafilter U on an arbitrary nonempty set I, with the tools of nonstandard analysis that rest on transfer and saturation. Its objects are ultrapowers of many-sorted structures; the nonstandard extension *𝔉 of the full structure 𝔉, with a symbol for every relation, map and element, of a standard universe of nonempty sets containing ℕ and ℝ and closed under products and power sets; internal sets {[x] : x(i) ∈ S(i) for U-most i} and internal maps; hyperfinite sets, their internal cardinalities and hyperfinite sums; and the finite, infinitesimal and infinite elements of *ℝ with the standard part. Countable incompleteness and goodness of U are assumed exactly where a statement says so, and a result proved by transfer alone is also stated for every nonstandard extension, an elementary embedding of 𝔉 into another structure.

The headline theorems:

- *Łoś's theorem.* If M is a many-sorted structure with nonempty carriers and U an ultrafilter on I, a first-order formula holds in the ultrapower at the classes of families x_1, …, x_n exactly when it holds in M at x_1(i), …, x_n(i) for U-most i; so the diagonal maps form an elementary embedding of M into its ultrapower.
- *Properness and countable saturation.* The extension *ℕ of ℕ is larger than ℕ exactly when U is countably incomplete; then every countable family of internal subsets of one *A with the finite intersection property has a common element, and along a countably complete U this fails already for *ℕ.
- *Overspill.* If U is countably incomplete and an internal set B ⊆ *ℕ contains every natural number, then B contains {0, …, N} for some infinite N.
- *Standard parts of hyperfinite sums.* If X is a nonempty hyperfinite set, w ≥ 0 an internal weight of finite mass and F, G : X → *ℝ internal and bounded by a real constant, then st Σ_X wF is linear in F, depends only and monotonically on x ↦ st F(x), and (st Σ_X wFG)² ≤ st Σ_X wF² · st Σ_X wG². At a convex subring A of *ℝ, with mass and values in A, the residue map of A obeys the same laws, and monotonicity needs the inequality only outside an internal null set.

It rests on Mathlib's germs along an ultrafilter with their ordered field structure, its one-sorted Łoś theorem and its standard part on an ordered field. MetricUltraproductsOfNormedRings provides the diagonal choice along a countably incomplete filter, from which countable saturation follows, and limits along an ultrafilter, which compute standard parts; LengthSpacesAndPointedLimitsDictionary characterises countable incompleteness. Keisler's theorem on the saturation of ultraproducts in SaturationAndQuantifierElimination and the ultrapower of the set-theoretic universe in MeasurableCardinalsAndUltrapowers are compared with the results here, not used.

## How to read the build

Layer 0 states the facts about convex subrings of an ordered field and their ordered residue fields that the residue laws of Layer 5 use. Layer 1 builds ultrapowers of many-sorted structures with Łoś's theorem, image ultrafilters, directed unions and products of ultrafilters along a well-order, then the nonstandard extension of a standard universe with transfer and properness, and nonstandard extensions in general. Layer 2 introduces internal and external sets and maps and the internal definition principle. Layer 3 gives overspill and internal induction, hyperfinite sets with their internal cardinality and extrema, and hyperfinite sums with their finite laws. Layer 4 treats countable saturation, saturation along good ultrafilters, comprehension and hyperfinite approximation. Layer 5 treats the standard part on *ℝ, the standard parts and residues of hyperfinite weighted sums, densities, and the results of Layers 2–5 that hold in every nonstandard extension. Each layer uses the earlier ones; Layer 0 uses only Mathlib and is used only by Layer 5.

## Conventions

- **Section numbers.** Sections are numbered k.n, where k is the layer and n runs once through the whole roadmap, so that n alone names one section: 1.1, 1.2, 2.3, 3.4, 3.5, 3.6, 4.7, 4.8, 4.9, 5.10, 5.11 and 5.12 carry the numbers 1–12, and the sections 0.13, 1.14 and 5.15 the numbers 13–15. A clause (x) of section k.n is cited as §k.n(x).
- **Ultrafilters.** I is a nonempty set and U an ultrafilter on I (Mathlib `Ultrafilter`). A statement holds *for U-most i* if the set of the i at which it holds lies in U. U is *countably incomplete* if some sequence of members of U has empty intersection; equivalently some n : I → ℕ tends to infinity along U (`Filter.Tendsto n U Filter.atTop`); equivalently U is not closed under countable intersections, that is, not a `CountableInterFilter` (LengthSpacesAndPointedLimitsDictionary §1.7). Otherwise U is *countably complete*. A principal ultrafilter is countably complete and every other ultrafilter on a countable set is countably incomplete (ibid.).
- **Classes.** For x : I → A, [x] is its class in A^I/U, the germ of x along U (Mathlib `Filter.Germ`). For a family S = (S(i))_(i∈I) of subsets of A, [S] = {[x] : x(i) ∈ S(i) for U-most i}.
- **Numbers and sets.** ℕ = {0, 1, 2, …}; {a, …, b} = {n : a ≤ n ≤ b} in ℕ or in *ℕ, empty if b < a; #S is the cardinality of S; 𝔠 = #ℝ; X ∖ Y is the set difference; 1_N is the indicator of N.
- **Standard notation.** From 1.2 on, *a, *A, *R and *f are the images and interpretations in the nonstandard extension, and where no confusion arises a stands for *a, A for d(A) ⊆ *A, and *ℕ ⊆ *ℝ as in §1.2(e).
- **Finite and infinitesimal elements.** In an ordered field K, x is *finite* if |x| ≤ n for some n ∈ ℕ (Mathlib `ArchimedeanClass.mk x ≥ 0`), *infinitesimal* if n·|x| < 1 for every n ∈ ℕ (`ArchimedeanClass.mk x > 0`, 0 included) and *infinite* if it is not finite. The finite elements form Mathlib's valuation ring `ArchimedeanClass.FiniteElement K`, whose non-units are the infinitesimals, with residue field `ArchimedeanClass.FiniteResidueField K`. The standard part st = `ArchimedeanClass.stdPart` : K → ℝ is Mathlib's: at a finite element x it is the real number sup{q ∈ ℚ : q < x}, which is the only real number infinitely close to x when ℝ embeds in K, and it is 0 at every infinite element. Witness: along an ultrafilter on ℕ that is not principal, st[i ↦ 2 + 1/(i + 1)] = 2 and st[i ↦ i] = 0.
- **Many-sorted structures.** A many-sorted language L with set of sorts Σ has relation, function and constant symbols, each with its sorts, and equality at every sort; formulas are built with variables of each sort. Formally a many-sorted structure is presented through Mathlib's one-sorted first-order logic (`FirstOrder.Language`): its carrier is the disjoint union of the carriers M_s, with one unary relation symbol for each sort (the sort predicates), the relations of L, the functions of L extended off their sorts by a fixed value of the value sort (the carriers being nonempty) and the constants; a many-sorted formula is the one-sorted formula whose quantifiers are relativised to the sort predicates. Satisfaction agrees on both sides, formula by formula. No first-order syntax beyond Mathlib's is used.
- **Hyperfinite sums.** For a hyperfinite X and an internal F : X → *ℝ, Σ_(x∈X) F(x) is the hyperfinite sum (3.6), Σ_X F for short; for X ≠ ∅, E_(x∈X) F(x) = |X|⁻¹·Σ_X F is the average; for an internal weight w ≥ 0, m(w) = Σ_X w is its mass.
- **Routes.** Every route is complete from Mathlib, the cited Tau Ceti declarations, the cited sections of MetricUltraproductsOfNormedRings and LengthSpacesAndPointedLimitsDictionary, and earlier sections. A route that a section names as transfer uses only §1.2(a) or §1.14(a) applied to a sentence true in the full structure.
- **Formal statements.** For a type A, *A is Mathlib's `Filter.Germ (U : Filter I) A`, the standard embedding is `Filter.Germ.const`, the hyper-extension of a map is `Filter.Germ.map` and that of a relation `Filter.Germ.LiftPred` or `Filter.Germ.LiftRel`; *ℝ carries the instances `Filter.Germ.instField`, `Filter.Germ.instLinearOrder` and `Filter.Germ.instIsStrictOrderedRing`. An element of *P(A) is a germ of sets of A, and the internal set it defines is `internalSet`; a hyperfinite set comes from a germ of finite sets (Mathlib `Finset A`) as `hyperfiniteSet`, and its internal cardinality is the germ of `Finset.card`; an internal map into *B, for B nonempty, is given by a germ of maps A → B defined everywhere (an internal map on [S] given by maps S(i) → B extends by a fixed value of B off S(i)), with values `internalApply`; and a hyperfinite sum is the germ of the finite sums, `hsum`. These are definitions with bodies, so the statements of Layers 2–5 need no data without a definition. U is countably incomplete exactly when it is not a `CountableInterFilter`, the form the formal statements use. A convex subring of *ℝ is a valuation subring (§0.13(a)), so the formal statements take it as a Mathlib `ValuationSubring` whose carrier is `Set.OrdConnected`, with m_A its `ValuationSubring.nonunits`. First-order formulas enter only 1.1, §§1.2(a), 2.3(b), 2.3(d), 1.14 and 5.15, through the presentation of many-sorted structures above.
- **Sources.** GN is Goldbring's lecture notes and DGL is Di Nasso, Goldbring and Lupini, with the numbering and printed pages of the versions named under References; ADH is Aschenbrenner, van den Dries and van der Hoeven, cited in its arXiv version. Where no printed source states a result, its section says so and the route is this roadmap's. OAI26lib is a formal library, machine-written and not refereed, whose nonstandard development (folder `lean/OAI/NumberTheory/RankCircuits/NSA`) works in its own universe: inside the ultrapower along one ultrafilter, a directed union of ultrapowers along image ultrafilters (to each of which 1.1 applies), with germs of types as internal types and results for its "legal" families (its files Boot.lean, declaration G, and Hull.lean, declaration Stage.sequence_bound). Where it proves a form of a statement, the section names the file and the declarations, with the form they have; those forms are analogues in that universe and no route here rests on them.

## Layer 0: Convex subrings of ordered fields

The residue laws of §5.11(e)–(g), and their form in every nonstandard extension (5.15), need, for a convex subring of an ordered field, that it is a valuation ring with a convex maximal ideal and an ordered residue field onto which the residue map is monotone. This layer states those facts. They belong to the valuation theory of ordered fields, in the planned roadmap ValuationsOfOrderedFields and its layer on convex valuation rings, and are stated here at that generality.

### 0.13 Convex subrings and their ordered residue fields

Let K be an ordered field (Mathlib `Field`, `LinearOrder`, `IsOrderedRing`). A subring A of K is *convex* if every x ∈ K with a ≤ x ≤ b for some a, b ∈ A lies in A. Write m_A for the set of non-units of A, k_A = A/m_A for the residue ring and π_A : A → k_A for the residue map. Prove:

(a) A subring A is convex exactly when [0, 1] ⊆ A. A convex subring contains every finite element of K (Mathlib `ArchimedeanClass.FiniteElement K`) and is a valuation ring of K: for x ∈ K ∖ A, x⁻¹ ∈ A and |x⁻¹| < 1. The convex hull of a subring is a subring (ADH, Lemma 3.5.10, p. 148).

(b) m_A is the maximal ideal of the local ring A; it is convex and contained in the interval (−1, 1). Hence |a| < |u| for every a ∈ m_A and every unit u of A (ADH, Lemma 3.5.11, p. 148, (i) ⇔ (ii) ⇔ (iii)).

(c) k_A carries exactly one linear order for which π_A is monotone. With it k_A is an ordered field, and for x, y ∈ A: π_A(x) ≤ π_A(y) exactly when x ≤ y or x − y ∈ m_A, and π_A(x) > 0 exactly when x > 0 and x ∉ m_A. For A the ring of finite elements this is Mathlib's ordered field `ArchimedeanClass.FiniteResidueField K` with residue map `ArchimedeanClass.FiniteResidueField.mk` (ADH, p. 149, for the ordered residue field of a convex valuation).

(d) If A ⊆ A′ are convex subrings of K, then m_(A′) ⊆ m_A (by (a), Mathlib `ValuationSubring.nonunits_le_nonunits`).

(e) If j : ℝ → K is an ordered ring embedding (Mathlib `ℝ →+*o K`), then `ArchimedeanClass.FiniteResidueField.ofArchimedean` j is an isomorphism of ordered fields from ℝ onto the residue field of the finite elements, and its inverse sends the residue of a finite x to st x.

Examples of convex subrings: K itself, with m_K = {0} and k_K = K; the finite elements; and, for g ∈ K with |g| ≥ 2, the *ring at the scale g*, P_g = {x ∈ K : |x| ≤ |g|^n for some n ∈ ℕ}, which is the ring of finite elements when g is finite.

Route. (a) If [0, 1] ⊆ A and a ≤ x ≤ b with a < b in A, then t = (x − a)/(b − a) ∈ [0, 1] ⊆ A and x = a + (b − a)t ∈ A. Since ℤ ⊆ A, convexity puts [−n, n] in A, hence every finite element. If x ∉ A then |x| > 1, so |x⁻¹| < 1 and x⁻¹ ∈ [−1, 1] ⊆ A. The convex hull of a subring A is the set of x with |x| ≤ a for some a ∈ A, closed under sums and products. (b) Let 0 < x < a with a ∈ m_A: then x ∈ A, and if x were a unit, a⁻¹ ∈ (0, x⁻¹) ⊆ A would make a a unit; so x ∈ m_A, and m_A = −m_A. If a ∈ m_A had |a| ≥ 1, then |a|⁻¹ ∈ [0, 1] ⊆ A. For a ∈ m_A and a unit u, a/u ∈ m_A ⊆ (−1, 1). (c) By (b) every class x + m_A is convex, so the order of A induces a linear order on k_A with π_A monotone; the compatibility with sums and with products by elements ≥ 0 is checked on representatives, as in Mathlib's instances on `ArchimedeanClass.FiniteResidueField` with m_A for the infinitesimals. For uniqueness, if π_A is monotone for some linear order, π_A(x) ≠ π_A(y) and x < y force π_A(x) < π_A(y). The two characterisations follow. For the finite elements both orders make the residue map monotone, so they agree. (d) By (a), A ⊆ A′ are valuation subrings of K (Mathlib `ValuationSubring`), whose sets of non-units are their `ValuationSubring.nonunits` (`ValuationSubring.mem_nonunits_iff_exists_mem_maximalIdeal`); `ValuationSubring.nonunits_le_nonunits` gives m_(A′) ⊆ m_A. (e) `ArchimedeanClass.FiniteResidueField.ofArchimedean_injective` gives injectivity, and `ArchimedeanClass.ofArchimedean_stdPart` says that the residue of a finite x is the image of st x, so the map is onto. For P_g: |x + y| ≤ 2|g|^(max(n, m)) ≤ |g|^(max(n, m) + 1), |xy| ≤ |g|^(n + m), and a ≤ x ≤ b gives |x| ≤ max(|a|, |b|); if g is finite so is every |g|^n, and a finite x has |x| ≤ 2^n ≤ |g|^n for some n.

*Needs:* Mathlib `ArchimedeanClass.FiniteElement`, `ArchimedeanClass.FiniteResidueField`, `ArchimedeanClass.FiniteResidueField.mk`, `ArchimedeanClass.FiniteResidueField.ofArchimedean`, `ArchimedeanClass.FiniteResidueField.ofArchimedean_injective`, `ArchimedeanClass.ofArchimedean_stdPart`, `ArchimedeanClass.stdPart`, `ValuationRing`, `IsLocalRing.ResidueField`, `ValuationSubring`, `ValuationSubring.nonunits`, `ValuationSubring.mem_nonunits_iff_exists_mem_maximalIdeal`, `ValuationSubring.nonunits_le_nonunits`.

**Checks.**

- *Archimedean fields and a valuation ring that is not convex.* In ℚ every element is finite, so ℚ is its only convex subring. The valuation ring ℤ_(p) of ℚ is not convex: its maximal ideal contains p ≥ 1, against (b).
- *The order of the residue field is not the sign.* Order ℝ(t) so that 0 < t < r for every real r > 0, and let A be its finite elements. The rule "π_A(x) ≥ 0 exactly when x ≥ 0" fails at x = −t, where π_A(x) = 0 but x < 0; the rule of (c) gives π_A(−t) = π_A(0), as −t ≤ 0 and 0 − (−t) = t ∈ m_A.
- *Nesting reverses the ideals.* In the same field, A = finite elements ⊆ A′ = ℝ(t): m_(A′) = {0} ⊆ m_A = the infinitesimals, as (d) says, and not the other way.

### Examples

- In ℝ(t) ordered with t above every real, the ring at the scale t is ℝ(t) itself, since every element is bounded by a power of t, and the finite elements are a convex subring that is not ℝ(t).
- In K = ℚ, P_2 = ℚ: every rational is bounded by a power of 2.

### Dependencies

0.13 needs Mathlib only (its *Needs:* line).

## Layer 1: Ultrapowers and transfer

This layer builds the ultrapower of a many-sorted structure, proves Łoś's theorem and its consequences for image ultrafilters, directed unions and products of ultrafilters, specialises to the full structure of a standard universe, and defines nonstandard extensions in general.

### 1.1 Ultrapowers of many-sorted structures; Łoś's theorem

Let L be a many-sorted language with set of sorts Σ, M an L-structure whose carriers M_s (s ∈ Σ) are nonempty, and U an ultrafilter on I. The *ultrapower* M^U has carriers M_s^I/U, the germs along U of maps I → M_s (Mathlib `Filter.Germ`). A function symbol acts coordinatewise, f([x_1], …, [x_k]) = [i ↦ f(x_1(i), …, x_k(i))]; a constant c is the class of the constant family; a relation symbol R holds at ([x_1], …, [x_k]) when R(x_1(i), …, x_k(i)) holds for U-most i. The diagonal map of the sort s is d_s(a) = [i ↦ a]. Prove:

(a) *Łoś's theorem.* For every formula φ(v_1, …, v_n), v_k of sort s_k, and all x_k : I → M_(s_k): M^U ⊨ φ([x_1], …, [x_n]) exactly when M ⊨ φ(x_1(i), …, x_n(i)) for U-most i.

(b) The maps d_s are injective and together form an elementary embedding: M ⊨ φ(a_1, …, a_n) exactly when M^U ⊨ φ(d a_1, …, d a_n).

(c) If U is principal at i₀, every d_s is a bijection, with inverse [x] ↦ x(i₀).

(d) *Image ultrafilters and directed unions.* For a map p : I → I′, the sets K ⊆ I′ with p⁻¹(K) ∈ U form an ultrafilter p_*U on I′ (Mathlib `Ultrafilter.map`), and [y] ↦ [y ∘ p] is a well-defined elementary embedding M^(p_*U) → M^U, on each carrier Mathlib's `Filter.Germ.compTendsto`, which commutes with the diagonal maps. An *elementary substructure* of an L-structure P is a family N of nonempty subsets of its carriers, closed under the functions and containing the constants, with the restricted relations and functions, such that N ⊨ φ(a) exactly when P ⊨ φ(a), for every formula φ and all a in N. The union of a nonempty family of elementary substructures of P that is directed under inclusion is an elementary substructure of P. Consequently, if 𝒫 is a nonempty family of maps p : I → I_p in which any two members p, q have a member h and maps r, r′ with p = r ∘ h and q = r′ ∘ h on a set of U, then the classes [y ∘ p], for p ∈ 𝒫 and y : I_p → M_s, form an elementary substructure of M^U that contains the diagonal image of M.

(e) *Products of ultrafilters along a well-order.* Let (C, <) be a well-ordered set and, for each c ∈ C, W_c an ultrafilter on a set X_c. There is an ultrafilter V on ∏_(c∈C) X_c with the following property: for every c ∈ C and every property p(a, x) of a ∈ X_c and x ∈ ∏ X_c that, for each a, depends only on the coordinates x(c′) with c′ < c, the property p(x(c), x) holds for V-most x exactly when, for W_c-most a, p(a, x) holds for V-most x. In particular, for c_1 < … < c_n in C, a property P of (x(c_1), …, x(c_n)) holds for V-most x exactly when, for W_(c_n)-most a_n, …, for W_(c_1)-most a_1, P(a_1, …, a_n) holds: the latest coordinate is the outermost quantifier. In `Suggested.lean` this is `exists_ultrafilter_wellOrderedProduct`, for a linearly ordered type C whose order is well-founded.

Route. The interpretations are well defined, since two representatives of a class agree for U-most i and U is closed under finite intersections; by induction on terms, t([x]) = [i ↦ t(x(i))]. (a) Through the one-sorted presentation (Conventions): the sort predicates single out, in Mathlib's ultraproduct of the constant family of presentations, a substructure isomorphic to the presentation of M^U, on which the relativised formulas have the same truth as in the whole ultraproduct; so (a) is Mathlib's `FirstOrder.Language.Ultraproduct.boundedFormula_realize_cast` applied to the relativised formula. The direct induction is the same: ¬ because exactly one of a set and its complement lies in U, ∧ because U is closed under finite intersections, and ∃ of sort s by choosing a witness y(i) ∈ M_s at the indices of a member of U where one exists and any element of M_s elsewhere. (b) (a) for constant families; d a = d b means {i : a = b} ∈ U, so a = b. (c) Every member of U contains i₀, so [x] = d(x(i₀)). (d) Preimages under p preserve complements, finite intersections and inclusions, so p_*U is an ultrafilter. For y, y′ : I′ → M_s, {i : y(p(i)) = y′(p(i))} = p⁻¹{j : y(j) = y′(j)}, so the map is well defined and injective, and (a) on both sides gives M^(p_*U) ⊨ φ([y]) iff {j : M ⊨ φ(y(j))} ∈ p_*U iff M^U ⊨ φ([y ∘ p]). For a directed union N of elementary substructures N_k, finitely many elements of N lie in one N_k, so N is closed under the functions, and N ⊨ φ(a) iff P ⊨ φ(a) by induction on φ, the step ∃ taking a witness in the N_k that contains the parameters, which is the Tarski–Vaught test (Mathlib `FirstOrder.Language.Substructure.isElementary_of_exists` for one sort). For one sort the union statement is Tau Ceti's `FirstOrder.Language.aElementary_iSup` for the fragment `FirstOrder.Language.Fragment.firstOrder`, which `FirstOrder.Language.aElementary_firstOrder_iff` identifies with elementarity. The images N_p of M^(p_*U) are elementary substructures of M^U, and N_p ⊆ N_h when p = r ∘ h on a set of U, because [y ∘ p] = [(y ∘ r) ∘ h]; they contain the classes of constant families. (e) Choose a point x⁰ of the product. By recursion along C define ultrafilters before(c) and through(c) on the product: before(c) is the principal ultrafilter at x⁰ if c is least, and otherwise the limit (Mathlib `Ultrafilter.bind`) of the through(c′), c′ < c, along an ultrafilter on {c′ < c} finer than its filter of tails (Mathlib `Ultrafilter.of`, `Filter.atTop`); a property holds for through(c)-most x when, for W_c-most a, it holds at x with x(c) replaced by a for before(c)-most x; V is the limit of all through(c) along an ultrafilter on C finer than its filter of tails (C nonempty; otherwise the product is a point). Three facts give the property. (i) If a property holds for through(c)-most x exactly when Q, for all c ≥ c₀, it holds for the limit exactly when Q. (ii) A property that depends only on coordinates below c holds through(c)-most exactly when before(c)-most. (iii) A property that depends only on coordinates up to c holds through(c′)-most, for every c′ ≥ c, exactly when through(c)-most, by induction on c′ with (ii) and (i); so it holds V-most exactly when through(c)-most. Apply (ii) and (iii) to x ↦ p(x(c), x). The iterated form follows by applying the property at c_n, then c_(n−1), and so on.

GN states (a) for one sort, the reals with all their relations and functions, along an ultrafilter on ℕ, and leaves the proof as an exercise (GN, Theorem 2.19, p. 16); GN, §8.1, pp. 47–48, sets up many-sorted structures with a symbol for every relation, function and element; DGL states (a) for the bounded ultrapower of a superstructure, whose finite levels play the part of sorts, for bounded formulas, without proof (DGL, Theorem A.12 and Corollary A.13, p. 110). Clauses (c)–(e) and the routes are this roadmap's. OAI26lib proves, for its own germs, one transfer rule for each of equality, the connectives and the quantifiers over its internal types (Runtime.lean: tr_eq, tr_and, tr_or, tr_not, tr_ex, tr_all).

*Needs:* Mathlib `Ultrafilter`, `Ultrafilter.map`, `Ultrafilter.bind`, `Ultrafilter.of`, `Filter.atTop`, `Filter.Germ`, `Filter.Germ.compTendsto`, `FirstOrder.Language`, `FirstOrder.Language.Ultraproduct.boundedFormula_realize_cast`, `FirstOrder.Language.Substructure.isElementary_of_exists`; Tau Ceti `FirstOrder.Language.aElementary_iSup`, `FirstOrder.Language.aElementary_firstOrder_iff`, `FirstOrder.Language.Fragment.firstOrder`.

**Checks.**

- *Degenerate index sets.* Over a one-point I the ultrapower is M. If I′ is a point, p_*U is principal, M^(p_*U) is M and the embedding of (d) is the diagonal map.
- *An ultrafilter is needed.* Take the reduced power of (ℕ, the even numbers) along the cofinite filter of ℕ, defined in the same way. The class of i ↦ i is not even there, since the even i form no member of the filter; but the odd i form none either, so (a) fails for the formula "v is not even".
- *Where nonempty carriers enter.* For the ultrapower, (a) holds with an empty carrier as well: if M_s is empty, so is M_s^I/U, and a formula ∃v ψ with v of sort s is false in M^U and in M at every index. The hypothesis is used by the route, whose one-sorted presentation extends each function off its sorts by a value of its value sort. For an ultraproduct of factors that may differ it is needed: if the carrier of sort s is empty at some index, and the set of such indices is not in U, then ∃v (v = v), v of sort s, holds in the factors for U-most i, but there is no family at all and the sort s of the ultraproduct is empty.
- *The direction of the product in (e).* Let C = {0 < 1}, X_0 = X_1 = ℕ and W_0 = W_1 = W, an ultrafilter on ℕ that is not principal. By the iterated form, x(0) > x(1) holds for V-most x, since for every a_2 the a_1 > a_2 form a member of W; x(0) < x(1) holds for V-most x of the product taken with the earlier coordinate outermost.

### 1.2 The nonstandard extension of a standard universe

A *standard universe* is a set 𝒮 of nonempty sets with ℕ, ℝ ∈ 𝒮 and A × B, P(A) ∈ 𝒮 for all A, B ∈ 𝒮; the closure of {ℕ, ℝ} under products and power sets is one, and it is countable. Its *full structure* 𝔉 has one sort for each A ∈ 𝒮, with carrier A, a relation symbol for every relation R ⊆ A_1 × … × A_k (k ≥ 1, A_j ∈ 𝒮), a function symbol for every map A_1 × … × A_k → B and a constant for every element of every A ∈ 𝒮. Fix U on I and let *𝔉 = 𝔉^U (1.1): *A = A^I/U, *a = d(a) for a ∈ A (the *standard embedding*), and *R, *f the interpretations of R and f; for S ⊆ A, read as a unary relation, *S ⊆ *A. Let E_A = {(a, S) ∈ A × P(A) : a ∈ S}, and for σ ∈ *P(A) let ext σ = {x ∈ *A : (x, σ) ∈ *E_A}. Prove:

(a) *Transfer.* A formula of 𝔉 holds at a_1, …, a_n in 𝔉 exactly when it holds at *a_1, …, *a_n in *𝔉.

(b) *S = {[x] : x(i) ∈ S for U-most i}, *f([x_1], …, [x_k]) = [i ↦ f(x_1(i), …, x_k(i))], and z ↦ (*π_1 z, *π_2 z) is a bijection *(A × B) → *A × *B, where π_1, π_2 are the projections; through it *R ⊆ *A × *B for R ⊆ A × B, whether R is read as a binary relation or as a unary relation on the sort A × B.

(c) ext[S] = [S] for every family S : I → P(A); ext : *P(A) → P(*A) is injective; and ext(*S) = *S for S ⊆ A, S read as an element of P(A) on the left and as a unary relation on the right. An element of *P(A) is the germ [S] along U of a family S of subsets of A, and by the first claim ext[S] is the set `internalSet` of the germs [x] with x(i) ∈ S(i) for U-most i.

(d) *Properness.* d_ℕ is onto exactly when U is countably complete (`const_surjective_nat_iff`). If U is countably incomplete, d_A is not onto for any infinite A ∈ 𝒮, and some N ∈ *ℕ has N > *n for every n ∈ ℕ. For every U, an element of *ℕ that is ≤ *n for some n ∈ ℕ equals *m for some m ≤ n; so every element of *ℕ outside d(ℕ) exceeds every *n, and is called *infinite*.

(e) *ℝ with *+, *· and *≤ is an ordered field and d_ℝ an embedding of ordered fields: this is Mathlib's `Filter.Germ` of ℝ along U with `Filter.Germ.instField`, `Filter.Germ.instLinearOrder` and `Filter.Germ.instIsStrictOrderedRing`, d_ℝ being `Filter.Germ.const`; for I = ℕ and U = `Filter.hyperfilter ℕ` it is Mathlib's `Hyperreal`. For ℤ, ℚ ⊆ ℝ read as unary relations, *ℤ and *ℚ are a subring and a subfield of *ℝ, and the hyper-extension of the inclusion ℕ → ℝ is injective with image {x ∈ *ℤ : x ≥ 0}.

Route. (a) §1.1(b). (b) The definitions of 1.1; the inverse of the bijection is ([x], [y]) ↦ [i ↦ (x(i), y(i))]. (c) The first claim is the definition of *E_A. If [S] ≠ [T] in *P(A), then S(i) ≠ T(i) for U-most i (§1.1(a)); choose x(i) in their symmetric difference there; one of {i : x(i) ∈ S(i) ∖ T(i)} and {i : x(i) ∈ T(i) ∖ S(i)} lies in U, and [x] lies in exactly one of ext[S], ext[T]. The last claim compares (b) with the first. (d) If U is countably complete and x : I → ℕ, the sets {i : x(i) = n} cannot all lie outside U, since their complements would then be members of U with empty intersection; so [x] = *n for some n. If U is countably incomplete, take n : I → ℕ tending to infinity along U (LengthSpacesAndPointedLimitsDictionary §1.7): N = [n] > *m for every m; for infinite A and an injection ι : ℕ → A, [ι ∘ n] ≠ *a for every a ∈ A, since ι(n(i)) = a for at most one value of n(i). The last claim is transfer of "every m ≤ n is one of 0, …, n" with the linear order of *ℕ. (e) Transfer of the axioms of ordered rings and fields; the coordinatewise operations and the order "for U-most i" are those of Mathlib's instances, and `Hyperreal` is defined as that germ type.

The many-sorted nonstandard extensions with power-set sorts are GN, §§8.1–8.2, pp. 47–51, with the normalisation that makes *P(X) a set of subsets of *X (GN, Lemma 8.6, p. 49) and the last claim of (c) (GN, Lemma 8.7, p. 49); the ultrapower of ℝ and the hyper-extensions of sets and functions are DGL, Definitions 2.32, 2.34, 2.36 and 2.37 and Proposition 2.33, pp. 11–12, and (d) for ℕ is DGL, Proposition 2.41, p. 14.

*Needs:* §1.1; LengthSpacesAndPointedLimitsDictionary §1.7; Mathlib `Filter.Germ`, `Filter.Germ.const`, `Filter.Germ.const_lt_iff`, `Filter.Germ.instField`, `Filter.Germ.instLinearOrder`, `Filter.Germ.instIsStrictOrderedRing`, `Filter.hyperfilter`, `Hyperreal`, `CountableInterFilter`.

**Checks.**

- *Principal ultrafilters.* For U principal, *A = d(A) for every A (§1.1(c)); countable incompleteness cannot be dropped in the second sentence of (d).
- *Finite sets are not enlarged.* For finite A = {a_1, …, a_k}, d_A is onto for every U: one of the k sets {i : x(i) = a_j} lies in U.
- *An infinite element and an internal initial segment.* For U on ℕ not principal, N = [i ↦ i] exceeds every *n, and ext of the family i ↦ {0, …, i} is {M ∈ *ℕ : M ≤ N}.

### 1.14 Nonstandard extensions in general

A *nonstandard extension* of the standard universe 𝒮 is a structure 𝔐 in the language of 𝔉, with nonempty carriers, together with an elementary embedding e : 𝔉 → 𝔐 (GN, §8.1, pp. 47–48; the embedding is elementary as GN's transfer principle asks, p. 4, after (NS4)). Write *A for the carrier of the sort A, *a = e(a), *R and *f for the interpretations, ext σ = {x ∈ *A : (x, σ) ∈ *E_A} for σ ∈ *P(A), and call X ⊆ *A *internal* if X = ext σ for some σ ∈ *P(A), and *hyperfinite* if moreover σ ∈ *Fin(A), where Fin(A) ⊆ P(A) is the set of finite subsets. The *internal cardinality* of such X is |X| = *card(σ), for the map card : Fin(A) → ℕ (extended by 0 to P(A)); a map F : X → *B between internal sets is *internal* if its graph is internal in *A × *B; and for hyperfinite X and internal F : X → *M, M ∈ 𝒮 with a commutative monoid structure, Σ_X F is the value at σ and the graph of F of the hyper-extension of the map that sends a finite T ⊆ A and a map f : T → M to Σ_(a∈T) f(a) (0 on pairs of another form). The extension is *proper* if *ℕ ≠ e(ℕ), and *λ-saturated*, for an uncountable cardinal λ, if every family of fewer than λ internal subsets of one *A with the finite intersection property has a common element. Prove:

(a) Transfer holds for 𝔐 as in §1.2(a); z ↦ (*π_1 z, *π_2 z) is a bijection *(A × B) → *A × *B; ext is injective and ext(*S) = *S for S ⊆ A; *ℝ is an ordered field and e_ℝ an embedding of ordered fields; an element of *ℕ that is ≤ e(n) equals e(m) for some m ≤ n. So |X|, internality of maps and Σ_X F depend only on X and F.

(b) If e is proper, every element of *ℕ ∖ e(ℕ) exceeds every e(n), and for every infinite S ⊆ A ∈ 𝒮 the set *S has an element outside e(S).

(c) The ultrapower (*𝔉, d) of 1.2 is a nonstandard extension, and its ext is that of 1.2; it is proper exactly when U is countably incomplete (§1.2(d)).

(d) If (𝔐, e) is a nonstandard extension and N an elementary substructure of 𝔐 containing e(𝔉), then (N, e) is a nonstandard extension; in particular the elementary substructures of *𝔉 that §1.1(d) constructs are nonstandard extensions. Properness is not inherited: the diagonal image of a proper ultrapower is an elementary substructure that is not proper (Examples below).

Route. (a) Transfer is the elementarity of e. The other claims are transfer of sentences true in 𝔉: that (π_1, π_2) is a bijection, extensionality of E_A, "for all a ∈ A, (a, S) ∈ E_A exactly when S(a)", the axioms of ordered fields, and "every m ≤ n is one of 0, …, n". The claim on |X| and Σ uses injectivity of ext. (b) The first claim by (a). For an infinite S ⊆ A take an injection ι : ℕ → S and N ∈ *ℕ ∖ e(ℕ); *ι(N) ∈ *S by transfer, and if *ι(N) = e(a) then either a = ι(m), and transfer of "ι(k) = ι(m) implies k = m" gives N = e(m), or a ∉ ι(ℕ), and transfer of "ι(k) ≠ a for every k" is contradicted. (c) §1.2(a), (c) and (d). (d) The composite of e with the inclusion is elementary, as N is an elementary substructure of 𝔐 containing e(𝔉). The diagonal image d(𝔉) is an elementary substructure of *𝔉 by §1.1(b), and its sort ℕ is d(ℕ), while *𝔉 is proper for U countably incomplete (§1.2(d)).

*Needs:* §§1.1 and 1.2.

**Checks.**

- *The trivial extension.* The identity of 𝔉 is a nonstandard extension that is not proper; its internal subsets of A are all subsets of A, its hyperfinite sets the finite ones, its internal cardinality the number of elements and its hyperfinite sums the finite sums.
- *Properness in GN's sense.* GN calls an extension proper when every infinite S ⊆ A gets a nonstandard element of *S (GN, §8.1, p. 48); (b) shows that for an elementary embedding this follows from *ℕ ≠ e(ℕ).

### Examples

- Along an ultrafilter on ℕ that is not principal, *ℝ is Mathlib's `Hyperreal` when U = `Filter.hyperfilter ℕ`, and the class of i ↦ 1/(i + 1) is a positive element below every *(1/n).
- The image of the diagonal is an elementary substructure of *𝔉 containing d(𝔉); it is the trivial extension, not proper.

### Dependencies

1.1 needs Mathlib only. 1.2 needs 1.1 and LengthSpacesAndPointedLimitsDictionary §1.7. 1.14 needs 1.1 and 1.2.

## Layer 2: Internal objects

This layer introduces the internal sets and maps of *𝔉, proves the internal definition principle and its closure properties, and exhibits the standard external sets.

### 2.3 Internal sets and maps; the internal definition principle; external sets

Let U be any ultrafilter. A set X ⊆ *A (A ∈ 𝒮) is *internal* if X = ext σ for some σ ∈ *P(A) (`IsInternal`), *standard* if X = *S for some S ⊆ A, and *external* if it is not internal. For internal X ⊆ *A and Y ⊆ *B, a map F : X → Y is *internal* if its graph is internal in *A × *B, identified with *(A × B) by §1.2(b). By §1.2(c) the internal subsets of *A correspond one-to-one to the elements of *P(A), and the quantifiers over the sort P(A) in *𝔉 range over them. Prove:

(a) X ⊆ *A is internal exactly when X = [S] for a family S of subsets of A; [S] = [T] exactly when S(i) = T(i) for U-most i; [S] ≠ ∅ exactly when S(i) ≠ ∅ for U-most i. A map F : [S] → [T] is internal exactly when there are maps F_i : S(i) → T(i), for the i of a member of U, with F([x]) = [i ↦ F_i(x(i))] for all [x] ∈ [S], the right side being defined for U-most i. When the T(i) are subsets of a nonempty B ∈ 𝒮, the F_i extend to maps A → B by a fixed value of B, and F([x]) is the value `internalApply` of their germ at [x].

(b) *Internal definition principle.* Let φ(v, w_1, …, w_m) be a formula of 𝔉 with v of sort A and w_k of sort B_k, and b_k = [y_k] ∈ *B_k. Then {x ∈ *A : *𝔉 ⊨ φ(x, b_1, …, b_m)} = [S] with S(i) = {a ∈ A : 𝔉 ⊨ φ(a, y_1(i), …, y_m(i))}; in particular it is internal.

(c) Finite unions, intersections, differences and products of internal sets, finite subsets of *A, images and preimages of internal sets under internal maps, composites of internal maps, their restrictions to internal sets and the inverse of an internal bijection are internal. For internal X ⊆ *A, the set of internal subsets of X is an internal subset of *P(A). *Internal choice:* if R ⊆ X × Y is internal and every x ∈ X has some y ∈ Y with (x, y) ∈ R, then some internal F : X → Y has (x, F(x)) ∈ R for all x ∈ X.

(d) *Transfer for internal objects.* A property of all subsets of A, or of all maps between subsets of A and of B, written as a formula of 𝔉 that quantifies over P(A) or P(A × B), holds for all internal subsets of *A, or all internal maps. So every nonempty internal subset of *ℕ has a least element, and a greatest one if it is bounded above in *ℕ, and every nonempty internal subset of *ℝ that is bounded above in *ℝ has a least upper bound in *ℝ.

(e) *External sets.* Let U be countably incomplete. Then ℕ and *ℕ ∖ ℕ are external subsets of *ℕ; the finite elements of *ℝ and its infinitesimals form external sets; and for every infinite A ∈ 𝒮, d(A) ⊆ *A is external, so *A has external subsets.

Route. (a) §1.2(c), with §1.1(a) for "σ has an element" and for the formula, in the sort P(A × B) with parameters for X and Y, saying that a set is the graph of a map from X to Y: for U-most i the i-th coordinate of the graph is the graph of a map S(i) → T(i). (b) For each i, 𝔉 ⊨ ∀v ((v, S(i)) ∈ E_A ↔ φ(v, y(i))); by §1.1(a), *𝔉 ⊨ ∀v ((v, [S]) ∈ *E_A ↔ φ(v, b)), and ext[S] = [S] by §1.2(c). (c) Each set is defined as in (b) by a formula with finitely many internal parameters (x ∈ X ∨ x ∈ Y; x = c_1 ∨ … ∨ x = c_k; ∃u (u ∈ X ∧ (u, x) ∈ graph F); and so on). Internal choice: for U-most i the coordinate R(i) ⊆ S(i) × T(i) satisfies the hypothesis (§1.1(a)), so it contains the graph of a map F_i : S(i) → T(i) by the axiom of choice; then (a). (d) §1.1(a) with internal parameters; the instances transfer the well-ordering of ℕ, the greatest element of a nonempty bounded subset of ℕ and the completeness of ℝ. (e) If ℕ were internal it would be bounded above by the N of §1.2(d) and have a greatest element m by (d), yet m + 1 ∈ ℕ; so *ℕ ∖ ℕ is external too, by (c). The finite elements meet *ℕ in ℕ (§1.2(d)), so they are external by (c). If the infinitesimals formed an internal set it would have a least upper bound s, as it contains 0 and is bounded by 1; s > 0 since 1/N is a positive infinitesimal, and s/2 would be a smaller upper bound, since ε infinitesimal makes 2ε infinitesimal and so 2ε ≤ s. For infinite A take a surjection ψ : A → ℕ: *ψ is internal and maps d(A) onto d(ℕ) = ℕ, which is external; so d(A) is external by (c).

The notions and (b)–(e) for the ultrapower model are DGL, Definition 2.44 and Theorem 2.46, p. 15, Proposition 2.47(1)–(2), Definition 2.48, Example 2.49 and Proposition 2.50, p. 16, and the description of its internal sets and maps in DGL, Chapter 2, §5.1, with Definitions 2.51–2.52, pp. 16–17; in a nonstandard extension of (X, P(X)), GN, Definition 8.8, p. 49, Example 8.9 and Theorem 8.11, p. 50, and Definition 8.14, p. 51. Internal choice is this roadmap's. OAI26lib takes internal predicates to be internal maps into its internal propositions, with extensionality (Internal.lean: IPred, ipred_ext).

*Needs:* §§1.1 and 1.2.

**Checks.**

- *Principal ultrafilters.* For U principal every subset of *A = d(A) is internal (§1.1(c)): countable incompleteness cannot be dropped in (e). The empty set and *A are internal for every U.
- *Internal but not standard.* Along an ultrafilter on ℕ that is not principal, with N = [i ↦ i], the set {0, …, N} = [i ↦ {0, …, i}] is internal. It is not standard: *S = {0, …, N} would force S = {0, …, N} ∩ ℕ = ℕ, and then N + 1 ∈ *S.

### Examples

- Along an ultrafilter on ℕ that is not principal, the internal set [i ↦ {0, 2, 4, …, 2i}] consists of the even M ≤ 2N, N = [i ↦ i]; it differs from the standard set of even elements of *ℕ.

### Dependencies

2.3 needs 1.1 and 1.2.

## Layer 3: Overspill, hyperfinite sets and hyperfinite sums

This layer proves overspill, underspill and internal induction, develops hyperfinite sets with their internal cardinality and extrema, and defines hyperfinite sums with their finite laws.

### 3.4 Overspill, underspill and internal induction

Let U be countably incomplete, so that the set *ℕ ∖ ℕ of infinite elements is nonempty and each of its elements exceeds every n ∈ ℕ (§1.2(d)), and let B ⊆ *ℕ be internal. Prove:

(a) *Overspill.* If B ∩ ℕ is infinite, B has an infinite element. If ℕ ⊆ B, then {0, …, N} ⊆ B for some infinite N; this second claim is `overspill`.

(b) *Underspill.* If every infinite N has an infinite M ≤ N in B, then B ∩ ℕ ≠ ∅. If every infinite element lies in B, then for some n ∈ ℕ every M ≥ n of *ℕ lies in B.

(c) *Internal induction, for every U.* If 0 ∈ B and n + 1 ∈ B for every n ∈ B, then B = *ℕ.

(d) *In *ℝ.* Let A ⊆ *ℝ be internal. If every n ∈ ℕ has some a ∈ A with a > n, some a ∈ A is positive infinite. If A ⊆ {x : x > 0} and every infinite N has some a ∈ A with a < N, then A has a finite element. *Infinitesimal prolongation:* if s : *ℕ → *ℝ is internal and s(n) is infinitesimal for every n ∈ ℕ, then for some infinite N, s(n) is infinitesimal for every n ≤ N.

(e) *Uniform bounds.* If X is internal and F : X → *ℝ is internal with every F(x) finite, then there is n ∈ ℕ with |F(x)| ≤ n for all x ∈ X.

Route. Internal subsets of *ℕ have least elements, and greatest ones when bounded (§2.3(d)). (a) Without infinite elements, B is bounded by any infinite N and has a greatest element, which lies in ℕ (§1.2(d)), against B ∩ ℕ infinite. For the second claim apply the first to C = {N ∈ *ℕ : {0, …, N} ⊆ B}, internal by §2.3(b), which contains ℕ. (b) If B ∩ ℕ = ∅ and B ≠ ∅, then min B and min B − 1 are infinite and no element of B is ≤ min B − 1, against the hypothesis. For the second claim apply the first to C = {N ∈ *ℕ : every M ≥ N lies in B}. (c) Otherwise m = min(*ℕ ∖ B) > 0 and m − 1 ∈ B, so m ∈ B. (d) Apply (a) to {n ∈ *ℕ : some a ∈ A has a > n}, and (b) to {N ∈ *ℕ : some a ∈ A has a < N}, which contains every infinite N. For prolongation apply (a) to {n ∈ *ℕ : m·|s(m)| < 1 for all m ≤ n}, which contains ℕ; for m ≤ N, either m ∈ ℕ, or m is infinite and |s(m)| < 1/m. (e) C = {n ∈ *ℕ : |F(x)| ≤ n for all x ∈ X} is internal (§2.3(b)) and contains every infinite n, so by (b) it contains some n ∈ ℕ.

(a) and (b) are DGL, Propositions 2.66(2)–(3) and 2.67, p. 19; (c) and (d) are GN, Theorems 8.24–8.27, pp. 53–54 (internal induction 8.26, overflow and underflow in *ℝ 8.24–8.25, infinitesimal prolongation 8.27); (e) is this roadmap's. OAI26lib proves overspill for its legal predicates on its hypernaturals (Saturation.lean: overspill), and, by saturation, a bound moderate at a scale for a legal family moderate at that scale at every point, the scale form of (e) (Extrema.lean: Legal.exists_mod_bound).

*Needs:* §§1.2 and 2.3.

**Checks.**

- *Internality is needed in (c).* ℕ ⊆ *ℕ contains 0 and is closed under n ↦ n + 1, yet ℕ ≠ *ℕ when U is countably incomplete.
- *Internality is needed in (e).* On X = *ℕ, the map equal to n at n ∈ ℕ and to 0 elsewhere has finite values and no bound in ℕ.
- *Countable incompleteness is needed in (a).* For U principal, *ℕ = ℕ and (a) fails for B = ℕ.

### 3.5 Hyperfinite sets, internal cardinality, extrema

Let U be any ultrafilter. X ⊆ *A is *hyperfinite* if X = [S] with S(i) finite for U-most i, that is, X = ext σ with σ ∈ *Fin(A), Fin(A) ⊆ P(A) the set of finite subsets; the hyperfinite set of a germ of finite sets is `hyperfiniteSet`; its *internal cardinality* is |X| = [i ↦ #S(i)] ∈ *ℕ, with any value where S(i) is infinite. Prove:

(a) |X| does not depend on S. Finite subsets of *A are hyperfinite; internal subsets, images under internal maps, finite unions and finite products of hyperfinite sets are hyperfinite; *S is hyperfinite exactly when S is finite; an internal subset of *ℕ is hyperfinite exactly when it is bounded above; and |{N, …, M}| = M − N + 1 for N ≤ M in *ℕ.

(b) For ν ∈ *ℕ, |X| = ν exactly when there is an internal bijection {1, …, ν} → X. For hyperfinite X, Y ⊆ *A and Z ⊆ *B: |X ∪ Y| + |X ∩ Y| = |X| + |Y| and |X × Z| = |X|·|Z|; if X ⊆ Y, then |X| ≤ |Y|, with equality only if X = Y; an internal injection X → Y gives |X| ≤ |Y|.

(c) X is finite exactly when |X| ∈ ℕ, and then |X| = #X. If U is countably incomplete, {0, …, N} with N infinite is hyperfinite and infinite.

(d) *Extrema.* If ≤ is a linear order on A ∈ 𝒮, then *≤ is a linear order on *A and every nonempty hyperfinite X ⊆ *A has a least and a greatest element. An internal F : X → *ℝ on a nonempty hyperfinite X attains a greatest and a least value.

(e) *Near-maxima.* If X is internal and nonempty and F : X → *ℝ is internal and bounded above in *ℝ, then s = sup F(X) exists in *ℝ and, for every ε > 0 in *ℝ, F(x) > s − ε for some x ∈ X.

Route. Each claim holds for finite sets and passes to hyperfinite sets by transfer (§1.1(a)), the hyperfinite sets being the [S] with S(i) finite and the internal maps those of §2.3(a). Thus X ∪ Y = [S(i) ∪ T(i)] and #(S(i) ∪ T(i)) + #(S(i) ∩ T(i)) = #S(i) + #T(i) (Mathlib `Finset.card_union_add_card_inter`, and `Finset.card_product` for products); an internal bijection {1, …, [n]} → [S] is given by bijections {1, …, n(i)} → S(i) for U-most i, which exist exactly when n(i) = #S(i) for U-most i; X ⊆ Y = [T] means S(i) ⊆ T(i) for U-most i, and with #S(i) = #T(i) these sets are equal. (c) If |X| = n ∈ ℕ, then #S(i) = n for U-most i, while n + 1 distinct elements of X would give n + 1 distinct elements of S(i) for U-most i (§1.1(a)); the converse is (a). The last sentence by §1.2(d). (d) Transfer of the corresponding facts on finite sets (§2.3(d)); F(X) is hyperfinite by (a). (e) F(X) is internal (§2.3(c)) and bounded, so it has a least upper bound s (§2.3(d)), and s − ε is not an upper bound.

The notions and (a)–(d) are DGL, Definition 2.53 and Proposition 2.55, p. 17, Example 2.56, Definitions 2.57–2.58 and Propositions 2.59–2.60, p. 18, and GN, Definition 8.15 and Exercise 8.16, p. 51; (e) is this roadmap's. OAI26lib defines internal finiteness and internal cardinality as transfers (Internal.lean: IsHFinite, hcard) and proves near-maxima of an internal map from a nonempty internal type into its hyperreals that is bounded above (Extrema.lean: nearMax_exists).

*Needs:* §§1.1, 1.2 and 2.3; Mathlib `Finset.card_union_add_card_inter`, `Finset.card_product`.

**Checks.**

- *Degenerate cases.* |∅| = 0 and {1, …, 0} = ∅; (d) and (e) say nothing for X = ∅. For U principal every hyperfinite set is finite.
- *Internal cardinality is not the number of elements.* Along an ultrafilter on ℕ that is not principal, X = [i ↦ {1, …, i}] has |X| = [i ↦ i], an infinite element of *ℕ, while #X is an infinite cardinal and no element of *ℕ.

### 3.6 Hyperfinite sums and averages

Let U be any ultrafilter, X = [S] ⊆ *A hyperfinite and F : X → *ℝ internal, given by maps F_i : S(i) → ℝ (§2.3(a)). The *hyperfinite sum* is Σ_(x∈X) F(x) = [i ↦ Σ_(a∈S(i)) F_i(a)], the i-th term being 0 where S(i) is infinite or F_i is undefined; for S a germ of finite sets and F given by a germ of maps A → ℝ it is `hsum`, which is defined with any commutative monoid in place of ℝ (as in (d)); for X ≠ ∅ the *average* is E_(x∈X) F(x) = |X|⁻¹·Σ_(x∈X) F(x). For an internal w : X → *ℝ with w ≥ 0, a *weight*, the weighted sum is Σ_X wF and the *mass* of w is m(w) = Σ_X w. Prove:

(a) The sum does not depend on the representatives; it is the value at (X, F) of the hyper-extension of the map (T, f) ↦ Σ_(a∈T) f(a) on pairs of a finite T ⊆ A and a map f : T → ℝ; for finite X it is the ordinary sum; and for a : ℕ → ℝ and N ∈ *ℕ, Σ_(n∈{1,…,N}) *a(n) = *s(N) with s(n) = a(1) + … + a(n).

(b) *The finite laws.* For internal F, G : X → *ℝ and c ∈ *ℝ: Σ(F + G) = ΣF + ΣG, Σ cF = c·ΣF and Σ_X c = c·|X|; F ≤ G implies ΣF ≤ ΣG; |ΣF| ≤ Σ|F|, and Σ|F| ≤ |X|·max|F| for X ≠ ∅; (Σ wFG)² ≤ (Σ wF²)·(Σ wG²) for every weight w, w = 1 included; Σ_(X∪Y) F + Σ_(X∩Y) F = Σ_X F + Σ_Y F for hyperfinite X, Y ⊆ *A and F internal on X ∪ Y; Σ_(X′) F∘τ = Σ_X F for an internal bijection τ : X′ → X; Σ_(n∈*ℕ, n<N) (g(n + 1) − g(n)) = g(N) − g(0) for internal g : *ℕ → *ℝ and N ∈ *ℕ, the empty sum 0 for N = 0; and min F ≤ E_X F ≤ max F for X ≠ ∅.

(c) *Exchange.* For hyperfinite X ⊆ *A and Y ⊆ *B and internal F : X × Y → *ℝ, the maps x ↦ Σ_(y∈Y) F(x, y) and y ↦ Σ_(x∈X) F(x, y) are internal and Σ_(X×Y) F = Σ_(x∈X) Σ_(y∈Y) F(x, y) = Σ_(y∈Y) Σ_(x∈X) F(x, y); so E_(X×Y) F = E_X E_Y F for nonempty X and Y, and likewise with product weights w(x)·v(y).

(d) *Coefficients in a commutative monoid.* Let M ∈ 𝒮 carry a commutative monoid structure (+, 0), whose operation is a map of 𝔉, and define Σ_X F ∈ *M for internal F : X → *M as in (a), with M in place of ℝ. The laws of (b) and (c) that use only the monoid hold in *M: additivity, Σ_X c = |X|·c (the hyper-extension of the multiple ℕ × M → M), the union–intersection law, reindexing and exchange. Σ cF = c·ΣF holds when M is a commutative semiring, the telescoping law when M is a commutative group, monotonicity when M is a commutative monoid with a compatible partial order, and the triangle inequality and the weighted Cauchy–Schwarz inequality when M is a linearly ordered commutative ring. (a)–(c) are the case M = ℝ, and |X| = Σ_X 1 in *ℕ.

Route. (a) Representatives agree for U-most i; the hyper-extension acts coordinatewise (§1.2(b)); a finite X = {[x_1], …, [x_k]} has S(i) = {x_1(i), …, x_k(i)} with distinct entries for U-most i; the last claim is §1.1(a) for the formula defining s. (b)–(d) Each law holds for finite sums and passes to hyperfinite sums by transfer (§1.1(a)), the internal maps being those of §2.3(a): Mathlib `Finset.sum_add_distrib`, `Finset.mul_sum`, `Finset.sum_const`, `Finset.sum_le_sum`, `Finset.abs_sum_le_sum_abs`, `Finset.sum_sq_le_sum_mul_sum_of_sq_le_mul` (with r = wFG, f = wF² and g = wG², so that r² = fg and f, g ≥ 0), `Finset.sum_union_inter`, `Finset.sum_bij`, `Finset.sum_range_sub`, `Finset.sum_product` and `Finset.sum_comm`, each at the generality of its class; x ↦ Σ_y F(x, y) is given by the maps a ↦ Σ_(b∈T(i)) F_i(a, b) for Y = [T].

The sum as the value of the hyper-extension of the finite sum, for standard and for internal summands, is DGL, Definition 2.64 and Remark 2.65, p. 19; the laws and (d) are this roadmap's. OAI26lib proves, against its internal finitely supported measures and for its legal integrands, the laws of constants, monotonicity, additivity, Cauchy–Schwarz, products and exchange (HMeasure.lean: heval_const, heval_mono, heval_add, heval_cs, heval_prod, heval_comm).

*Needs:* §§1.1, 1.2, 2.3 and 3.5; Mathlib `Finset.sum_add_distrib`, `Finset.mul_sum`, `Finset.sum_const`, `Finset.sum_le_sum`, `Finset.abs_sum_le_sum_abs`, `Finset.sum_sq_le_sum_mul_sum_of_sq_le_mul`, `Finset.sum_union_inter`, `Finset.sum_bij`, `Finset.sum_range_sub`, `Finset.sum_product`, `Finset.sum_comm`.

**Checks.**

- *Degenerate cases.* The sum over ∅ is 0. For U principal at i₀ every hyperfinite sum is the finite sum at i₀.
- *Telescoping, computed.* For g(n) = n², Σ_(n<N) (2n + 1) = N² for every N ∈ *ℕ; for N = 3 both sides are 9.
- *Counting.* Σ_(x∈X) 1 = |X|; for X = [i ↦ {1, …, i}] along an ultrafilter on ℕ that is not principal both sides are [i ↦ i].

### Examples

- Along an ultrafilter on ℕ that is not principal, with N = [i ↦ i], the hyperfinite sum Σ_(n∈{1,…,N}) 1/n is the class of the harmonic numbers [i ↦ 1 + 1/2 + … + 1/i], an infinite element of *ℝ, by §3.6(a) applied to a(n) = 1/n.
- E_(n∈{1,…,N}) n/N = (N + 1)/(2N), whose standard part is 1/2 when N is infinite.

### Dependencies

3.4 needs 1.2 and 2.3. 3.5 needs 1.1, 1.2 and 2.3. 3.6 needs 1.1, 1.2, 2.3 and 3.5.

## Layer 4: Saturation

This layer proves countable saturation along every countably incomplete ultrafilter, saturation for larger families along good ultrafilters, and comprehension and hyperfinite approximation in saturated extensions.

### 4.7 Countable saturation

Let U be countably incomplete. Prove:

(a) If X_0, X_1, … are internal subsets of one *A with X_0 ∩ … ∩ X_n ≠ ∅ for every n ∈ ℕ, then ⋂_n X_n ≠ ∅ (`countable_saturation`). So every countable family of internal subsets of *A with the finite intersection property has a common element, the empty family having intersection *A.

(b) If U is countably complete, then *ℕ = d(ℕ) (§1.2(d)) and the internal sets {m ∈ *ℕ : m ≥ n}, n ∈ ℕ, have the finite intersection property and empty intersection: (a) holds for every A ∈ 𝒮 exactly when U is countably incomplete.

(c) *Comparisons.* In the two-sorted structure (A, P(A), E_A), made one-sorted with a unary relation for each sort, (a) says that the type {(v, σ_n) ∈ E_A : n ∈ ℕ} over the countably many parameters σ_n, finitely satisfiable by hypothesis, is realised; this is a case of Keisler's theorem on the ℵ₁-saturation of ultraproducts in a countable language, proved here directly for the internal sets of the full structure. Countable saturation for norm conditions in metric ultraproducts is another notion, resting on the same diagonal choice. For an ordered field K ∈ 𝒮, (a) applies to the sets {x ∈ *K : p(x) > 0}, p a polynomial with coefficients in *K, which are internal by §2.3(b): countably many strict polynomial sign conditions with coefficients in *K that are satisfiable finitely many at a time in *K are satisfiable all at once.

Route. (a) Write X_n = [S_n] (§2.3(a)) and P_n(i) = S_0(i) ∩ … ∩ S_n(i), decreasing in n; X_0 ∩ … ∩ X_n = [P_n] is nonempty, so P_n(i) ≠ ∅ for U-most i (§2.3(a)). Take ν : I → ℕ tending to infinity along U (LengthSpacesAndPointedLimitsDictionary §1.7). The diagonal choice MetricUltraproductsOfNormedRings §5.1, for the filter U, the map ν, the sets A at every index and the sets P_m(i), gives x : I → A with x(i) ∈ P_m(i) for U-most i, for every m; so [x] ∈ [P_m] ⊆ X_m for every m. A finite family is handled by its intersection, a countably infinite one by an enumeration. (b) §1.2(d): the sets are {*m : m ≥ n}.

Keisler's theorem is SaturationAndQuantifierElimination §0.4, and countable saturation for norm conditions is MetricUltraproductsOfNormedRings §5.3; (c) compares and uses neither. The notion of countable saturation is GN, Definition 8.17, p. 52, and DGL, Definitions 2.71 and 2.73, p. 20. For an ultrafilter on ℕ that is not principal, (a) is DGL, Theorem 2.78, p. 21, proved there by a diagonal choice of the same kind, with the remark after its proof that it extends to every countably incomplete ultrafilter; the route for an arbitrary countably incomplete U is this roadmap's. OAI26lib proves that a sequence of internal predicates on an internal type whose finite initial parts are jointly satisfiable has a common point, and the same for its legal predicates, both through overspill in its own model (Saturation.lean: saturation_ipred, saturation).

*Needs:* §§1.2 and 2.3; MetricUltraproductsOfNormedRings §5.1; LengthSpacesAndPointedLimitsDictionary §1.7.

**Checks.**

- *Two countable families of internal conditions.* Along an ultrafilter on ℕ that is not principal, the sets {N ∈ *ℕ : N ≥ n} give an infinite element and the sets {x ∈ *ℝ : 0 < x < 1/n}, n ≥ 1, a positive infinitesimal.
- *Countable incompleteness is needed.* For U principal, the sets {m ∈ *ℕ : m ≥ n} = {m ∈ ℕ : m ≥ n} have the finite intersection property and empty intersection.

### 4.8 Saturation for larger families; good ultrafilters

For an uncountable cardinal λ, the extension *𝔉 is *λ-saturated* if every family of fewer than λ internal subsets of one *A with the finite intersection property has a common element; by 4.7 it is ℵ₁-saturated exactly when U is countably incomplete. For an infinite cardinal κ, U is *κ⁺-good* if for every map f from the finite subsets of κ to U with f(t) ⊆ f(s) whenever s ⊆ t there are G_α ∈ U, α < κ, with G_(α_1) ∩ … ∩ G_(α_k) ⊆ f({α_1, …, α_k}) for all k ≥ 1 and α_1, …, α_k < κ. The condition depends on κ only through its cardinality; `IsGood` states it for the finite subsets of any set K of cardinality κ. Prove:

(a) If U is countably incomplete and κ⁺-good, the extension is κ⁺-saturated: every family of at most κ internal subsets of *A with the finite intersection property has a common element. For families indexed by a set K of cardinality κ, repetitions allowed, this is `nonempty_iInter_of_isGood`.

(b) If the extension is κ⁺-saturated, every infinite internal set has more than κ elements. So along an ultrafilter on ℕ that is not principal, where #*ℕ ≤ #ℕ^ℕ = 𝔠, the extension is not 𝔠⁺-saturated, and by (a) the ultrafilter is not 𝔠⁺-good.

Route. (a) Index the family as (X_α)_(α<κ), with repetitions (the empty family has intersection *A), X_α = [S_α], and take J_0 = I ⊇ J_1 ⊇ … in U with empty intersection (LengthSpacesAndPointedLimitsDictionary §1.7). For finite s ⊆ κ let f(s) = J_(#s) ∩ {i : ⋂_(α∈s) S_α(i) ≠ ∅}; it lies in U by the finite intersection property and §2.3(a), as ⋂_(α∈s) X_α = [⋂_(α∈s) S_α]; f(∅) = I and f(t) ⊆ f(s) for s ⊆ t. Take the G_α that goodness gives and put s_i = {α : i ∈ G_α}. If s ⊆ s_i has k elements, then i ∈ ⋂_(α∈s) G_α ⊆ f(s) ⊆ J_k; as i ∉ J_k for some k, s_i is finite, and i ∈ f(s_i), so some x(i) ∈ A lies in S_α(i) for all α ∈ s_i (any x(i) if s_i = ∅). For each α, G_α ⊆ {i : α ∈ s_i} ⊆ {i : x(i) ∈ S_α(i)}, so [x] ∈ X_α. (b) If X is internal and infinite with #X ≤ κ, the sets X ∖ {x}, x ∈ X, are internal (§2.3(c)), at most κ many, have the finite intersection property and no common element. In the example, *ℕ itself is internal and infinite, and so is {0, …, N} for N infinite (§3.5(c)).

The definitions of κ-saturation are DGL, Definition 2.73, p. 20, and GN, Definition 8.17, p. 52. DGL, Theorem 2.80, p. 22, names the κ⁺-good ultrafilters and states that for every infinite κ some ultrafilters on κ give κ⁺-saturated ultrapower models, referring its proof to another text; that existence statement is not stated or used here. The form of goodness above, a refinement of f by the intersections of the sets G_α, the route of (a) for internal sets and (b) are this roadmap's. OAI26lib proves, in its own universe and through its fresh coordinates, that internal predicates indexed by the maps ℕ → ℕ on an internally finite type of internal cardinality at most one fixed hypernatural, with the finite intersection property, have a common point (StrongSat.lean: strong_sat); (a) with κ = 𝔠 gives the corresponding statement for every internal set along a countably incomplete 𝔠⁺-good ultrafilter.

*Needs:* §§2.3, 3.5 and 4.7; LengthSpacesAndPointedLimitsDictionary §1.7.

**Checks.**

- *Goodness is monotone in κ.* For κ ≤ κ′, a κ′⁺-good ultrafilter is κ⁺-good: apply goodness to f extended by f(s) = f(s ∩ κ).
- *Countable incompleteness alone does not give 𝔠⁺-saturation.* Along an ultrafilter on ℕ that is not principal, the internal sets *ℕ ∖ {x}, x ∈ *ℕ, at most 𝔠 of them, have the finite intersection property and no common element.

### 4.9 Comprehension and hyperfinite approximation

Let λ be an uncountable cardinal and let the extension be λ-saturated: λ = ℵ₁ whenever U is countably incomplete (4.7), and λ = κ⁺ under §4.8(a). Prove:

(a) *Comprehension.* Let X ⊆ *A and Y ⊆ *B be internal, X_0 ⊆ X with #X_0 < λ and f_0 : X_0 → Y any map, and let Y ≠ ∅ or X = ∅. Then some internal F : X → Y agrees with f_0 on X_0.

(b) *Countable comprehension (λ = ℵ₁).* Every sequence (y_n)_(n∈ℕ) in an internal Y ⊆ *B extends to an internal map *ℕ → Y; with P(B) in place of B, every sequence of internal subsets of *B extends to an internal sequence indexed by *ℕ.

(c) *Hyperfinite approximation.* If X ⊆ *A is internal and X_0 ⊆ X has #X_0 < λ, some hyperfinite H has X_0 ⊆ H ⊆ X.

(d) *(λ = ℵ₁.)* For every sequence (N_m)_(m∈ℕ) of infinite elements of *ℕ, some infinite N has N ≤ N_m for every m.

Route. (a) If X_0 = ∅, take a constant map, or the empty map if X = ∅ (internal by §2.3(c)). Otherwise, for x ∈ X_0 let D_x be the set of the internal graphs of maps X → Y that contain (x, f_0(x)), an internal subset of *P(A × B) by §2.3(a)–(b). For x_1, …, x_k ∈ X_0 the map equal to f_0(x_j) at x_j and to f_0(x_1) elsewhere is internal (§2.3(c)), so the D_x have the finite intersection property, and λ-saturation gives a graph in all of them. (b) (a) with A = ℕ, X = *ℕ and X_0 = ℕ. (c) For x ∈ X_0 let D_x = {σ ∈ *Fin(A) : x ∈ ext σ ⊆ X}, internal by §2.3(b); {x_1, …, x_k} lies in D_(x_1) ∩ … ∩ D_(x_k) (§3.5(a)); a common σ gives H = ext σ; for X_0 = ∅ take H = ∅. (d) The internal sets {N ∈ *ℕ : m ≤ N ≤ N_m}, m ∈ ℕ, have the finite intersection property, as the least of finitely many N_m is infinite; ℵ₁-saturation gives N in all of them.

(a) with its proof is GN, Theorem 8.21, p. 52, printed without the condition "Y ≠ ∅ or X = ∅"; (b) is GN, Definition 8.22 and Corollary 8.23, p. 53, and, for sequences of internal elements, DGL, Exercise 2.72, p. 20; (c) is GN, Theorem 8.28, p. 54, and, for standard sets under an enlarging property, DGL, Proposition 2.75, p. 21; (d) is GN, Exercise 8.19, p. 52. OAI26lib proves that every map from ℕ into an internal type extends to an internal map on its hypernaturals (Saturation.lean: extend_seq).

*Needs:* §§2.3, 3.5, 4.7 and 4.8.

**Checks.**

- *The condition on Y.* It matters only for X_0 = ∅: if X ≠ ∅ = Y there is no map X → Y at all.
- *Hyperfinite approximation of ℕ.* Along an ultrafilter on ℕ that is not principal, (c) with X = *ℕ and X_0 = ℕ gives a hyperfinite H ⊇ ℕ, for instance {0, …, N} with N infinite; H is not ℕ, which is not internal (§2.3(e)).

### Examples

- Along an ultrafilter on ℕ that is not principal, countable comprehension extends the sequence n ↦ 1/(n + 1) of reals to an internal sequence on *ℕ, for instance the hyper-extension n ↦ *(1/(n + 1)).

### Dependencies

4.7 needs 1.2, 2.3, MetricUltraproductsOfNormedRings §5.1 and LengthSpacesAndPointedLimitsDictionary §1.7. 4.8 needs 2.3, 3.5, 4.7 and LengthSpacesAndPointedLimitsDictionary §1.7. 4.9 needs 2.3, 3.5, 4.7 and 4.8.

## Layer 5: Standard parts

This layer applies Mathlib's standard part to *ℝ, proves the laws of standard parts and residues of hyperfinite weighted sums, studies densities, and states which results of Layers 2–5 hold in every nonstandard extension.

### 5.10 Finite, infinitesimal and infinite elements; the standard part

Let U be any ultrafilter, K = *ℝ and j = d_ℝ : ℝ → *ℝ, an injective ordered ring homomorphism (§1.2(e)). The finite elements, the infinitesimals, the valuation ring of finite elements with its residue field and the standard part st are Mathlib's (Conventions). Prove:

(a) For finite x ∈ *ℝ, x − j(st x) is infinitesimal and st x is the only real with this property; st is additive, multiplicative and monotone on the finite elements and st(j r) = r; for every x ∈ *ℝ, st x = 0 exactly when x is infinitesimal or infinite; so st is an ordered ring map from the finite elements onto ℝ with kernel the infinitesimals. For finite x and r ∈ ℝ, x ≤ j(r) implies st x ≤ r, and st x < r implies x < j(r). If U is countably incomplete, st x ≤ st y does not imply x ≤ y.

(b) U is countably complete exactly when j is onto, and exactly when *ℝ has neither nonzero infinitesimals nor infinite elements. An element of *ℕ is finite exactly when it lies in ℕ.

(c) If x : I → ℝ is bounded for U-most i, then st[x] = lim_U x(i), the limit along U (MetricUltraproductsOfNormedRings §3.1).

(d) Let U be countably incomplete, X internal and nonempty, and F : X → *ℝ internal with every F(x) finite. Then s = sup F(X) (§3.5(e)) is finite, st F(x) ≤ st s for all x ∈ X, and st F(x_0) = st s for some x_0 ∈ X: x ↦ st F(x) attains its supremum. If X is hyperfinite and every F(x) is infinitesimal, then max_X |F| is infinitesimal.

Route. (a) Mathlib with f = j: `ArchimedeanClass.mk_sub_stdPart_pos` and `ArchimedeanClass.mk_sub_pos_iff` (infinitely close and unique), `ArchimedeanClass.stdPart_add`, `ArchimedeanClass.stdPart_mul`, `ArchimedeanClass.stdPart_monotoneOn`, `ArchimedeanClass.stdPart_map_real` and `ArchimedeanClass.stdPart_eq_zero`; the two implications are `ArchimedeanClass.stdPart_le_of_le` and `ArchimedeanClass.lt_of_stdPart_lt`; for a positive infinitesimal ε, st ε = st 0 although ε > 0. (b) If U is countably complete, every x : I → ℝ is bounded for U-most i and a family tending to 0 along U vanishes for U-most i (MetricUltraproductsOfNormedRings §3.5, for ℝ at every index); so *ℝ has no infinite element and no nonzero infinitesimal, and every element, finite and infinitely close to j of its standard part, equals it. If U is countably incomplete, the N of §1.2(d) is infinite and 1/N a nonzero infinitesimal. The last claim is §1.2(d). (c) If |x(i)| ≤ C for U-most i, the limit L along U exists (MetricUltraproductsOfNormedRings §3.1), and for each real ε > 0, |x(i) − L| < ε for U-most i, so [x] − j(L) is infinitesimal and st[x] = L by (a). (d) §3.4(e) bounds |F| by some n ∈ ℕ on X, so |s| ≤ n. For a positive infinitesimal ε, §3.5(e) gives x_0 with F(x_0) > s − ε, so st F(x_0) ≥ st(s − ε) = st s; and F(x) ≤ s gives st F(x) ≤ st s. For hyperfinite X, |F| attains its maximum (§3.5(d)) at a point where it is infinitesimal.

The standard part of a finite hyperreal is DGL, Definition 2.1, p. 4, and Theorem 2.6, p. 5, and GN, Theorem 1.9, p. 6, Exercise 1.10, pp. 6–7, and Theorem 1.11, p. 7; for Mathlib's `Hyperreal` it is `Hyperreal.stdPart_coe` on standard elements. (b)–(d) are this roadmap's. MetricUltraproductsOfNormedRings §3.6 identifies, for every ultrafilter, the finite elements modulo the infinitesimals of the algebraic ultrapower with the metric ultrapower, and checks for `Filter.hyperfilter ℕ` that the residue map is `ArchimedeanClass.stdPart`; (c) states that agreement for every ultrafilter. OAI26lib proves, in an ordered field with an embedding of ℝ, the uniqueness and the ring and order laws of the standard part of an element bounded by a natural number (StdPart.lean: HasSt and its lemmas unique, add, mul, le), and maxima of its residue-valued legal families on testable index types (Extrema.lean: Legal.exists_max, Legal.exists_min).

*Needs:* §§1.2, 2.3, 3.4 and 3.5; MetricUltraproductsOfNormedRings §§3.1 and 3.5; Mathlib `ArchimedeanClass.mk`, `ArchimedeanClass.FiniteElement`, `ArchimedeanClass.stdPart`, `ArchimedeanClass.mk_sub_stdPart_pos`, `ArchimedeanClass.mk_sub_pos_iff`, `ArchimedeanClass.stdPart_add`, `ArchimedeanClass.stdPart_mul`, `ArchimedeanClass.stdPart_monotoneOn`, `ArchimedeanClass.stdPart_map_real`, `ArchimedeanClass.stdPart_eq_zero`, `ArchimedeanClass.stdPart_le_of_le`, `ArchimedeanClass.lt_of_stdPart_lt`, `Filter.Germ.const`.

**Checks.**

- *Computed standard parts.* Along an ultrafilter on ℕ that is not principal: st[i ↦ (−1)^i/(i + 1)] = 0, st[i ↦ 2 + 1/(i + 1)] = 2, and Mathlib's st is 0 at the infinite element [i ↦ i] by convention, so "st x = 0" does not say that x is infinitesimal.
- *An attained supremum.* On X = {1, …, N}, N infinite, F(n) = n/N has finite values and st F attains its supremum 1 at n = N.
- *Countable incompleteness is needed in (d).* For U principal, *ℝ = ℝ; on X = ℕ, which is internal, F(n) = −1/(n + 1) has supremum 0, which no st F(n) = F(n) attains.

### 5.11 Standard parts of hyperfinite weighted sums and averages

Let U be any ultrafilter, X a nonempty hyperfinite set, w : X → *ℝ an internal weight (w ≥ 0) of finite mass m(w) = Σ_X w, and F, G : X → *ℝ internal with |F(x)|, |G(x)| ≤ C for all x ∈ X and a real C. For every U such C exists as soon as all the values F(x), G(x) are finite, since |F| and |G| attain their maxima on X (§3.5(d)). Write I(F) = Σ_X wF (3.6); the average E_X is the case w = 1/|X|, of mass 1. Prove:

(a) *Linearity.* I(F) is finite with |I(F)| ≤ C·m(w); st I(aF + bG) = st a · st I(F) + st b · st I(G) for finite a, b ∈ *ℝ; and st I(j c) = c · st m(w) for c ∈ ℝ. The bound and the linearity are `stdPart_hsum_linear`.

(b) *Monotonicity.* If st F(x) ≤ st G(x) for every x ∈ X, then st I(F) ≤ st I(G) (`stdPart_hsum_mono`). Hence st I(F) depends only on the function x ↦ st F(x), and c ≤ st F(x) ≤ c′ for all x ∈ X gives c · st m(w) ≤ st I(F) ≤ c′ · st m(w).

(c) *Cauchy–Schwarz.* (st I(FG))² ≤ st I(F²) · st I(G²) (`stdPart_hsum_sq_le`).

(d) *Exchange of two sums.* Let Y ⊆ *B be nonempty and hyperfinite, v an internal weight on Y of finite mass and H : X × Y → *ℝ internal with |H| ≤ C. Then x ↦ Σ_(y∈Y) v(y)H(x, y) and y ↦ Σ_(x∈X) w(x)H(x, y) are internal and bounded by C·m(v) and C·m(w), and Σ_x w(x) Σ_y v(y)H(x, y) = Σ_y v(y) Σ_x w(x)H(x, y); so the two iterated sums have the same standard part, which by (b) depends only on (x, y) ↦ st H(x, y).

(e) *At a convex subring.* Let A be a convex subring of *ℝ (0.13), for instance the ring at a scale of §0.13, with maximal ideal m_A, ordered residue field k_A and residue map π_A : A → k_A, monotone (§0.13(c)). In place of the finiteness of m(w) and of the real bound, let m(w) ∈ A and F(x), G(x) ∈ A for all x ∈ X, so that |F|, |G| ≤ C on X for one C ∈ A, their maxima (§3.5(d)). Then I(F) ∈ A and |I(F)| ≤ C·m(w); π_A I(aF + bG) = π_A(a)·π_A I(F) + π_A(b)·π_A I(G) for a, b ∈ A; if π_A F(x) ≤ π_A G(x) for every x ∈ X, then π_A I(F) ≤ π_A I(G), so π_A I(F) depends only on x ↦ π_A F(x); (π_A I(FG))² ≤ π_A I(F²)·π_A I(G²); and, for a nonempty hyperfinite Y ⊆ *B, an internal weight v on Y with m(v) ∈ A and an internal H : X × Y → *ℝ with all its values in A, the two iterated sums lie in A and have the same residue, which depends only on (x, y) ↦ π_A H(x, y). For A the ring of finite elements, π_A followed by the isomorphism of the residue field with ℝ (§0.13(e)) is st, and these are (a)–(d).

(f) *Null sets at a convex subring.* In the setting of (e), an internal N ⊆ X is *null* if I(1_N) ∈ m_A, where 1_N is the internal indicator of N; I(1_N) ∈ A, as 0 ≤ I(1_N) ≤ m(w). Internal subsets and finite unions of null sets are null. Let F, G : X → *ℝ be internal with all their values in A. (1) If π_A F(x) ≤ π_A G(x) for every x outside a null set, then π_A I(F) ≤ π_A I(G); so π_A I(F) depends only on the values of π_A F outside a null set. (2) If F ≥ 0 and I(F) ∈ m_A, then F(x) ∈ m_A for every x outside a null set. (3) If π_A F(x) ≤ π_A G(x) for every x outside a null set and π_A I(G) ≤ π_A I(F), then π_A F(x) = π_A G(x) for every x outside a null set. (4) If A′ ⊇ A is a convex subring of *ℝ, every set that is null at A′ is null at A. In `Suggested.lean`, (1) is `residue_hsum_le_of_null` and (2) is `exists_null_of_hsum_mem_nonunits`, with π_A x ≤ π_A y written, for x, y ∈ A, as x ≤ y or x − y ∈ m_A (§0.13(c)).

(g) *Other ordered fields.* Let K ∈ 𝒮 be an ordered field, with hyperfinite sums in *K as in §3.6(d). Then (e) without its last sentence, and (f) without (2) and (3), hold for every convex subring of *K, with *K in place of *ℝ; the last sentence of (e) holds, with (a)–(d) read in *K, when there is an ordered ring embedding ι : ℝ → K, with j = d_K ∘ ι in §0.13(e); and (f)(2)–(3) hold when every positive element of K is a square, for instance when K is real closed.

Route. (a) −C·w ≤ wF ≤ C·w termwise, so §3.6(b) gives |I(F)| ≤ C·m(w), finite since m(w) is; then the linearity of §3.6(b) and Mathlib `ArchimedeanClass.stdPart_add`, `ArchimedeanClass.stdPart_mul` on finite elements. (b) For a real ε > 0 and x ∈ X, F(x) − G(x) is finite with standard part ≤ 0 < ε, so F(x) − G(x) < ε (`ArchimedeanClass.lt_of_stdPart_lt`); by §3.6(b), I(F) ≤ I(G) + ε·m(w), so st I(F) ≤ st I(G) + ε · st m(w) by (a) and `ArchimedeanClass.stdPart_monotoneOn`, for every ε > 0. Apply this both ways, and with G constant. (c) The weighted inequality of §3.6(b), all three sums finite by (a), with st monotone and multiplicative on finite elements. (d) §3.6(c) for the weights w(x)v(y), with (a) and (b). (e) By convexity, −C·m(w) ≤ I(F) ≤ C·m(w) puts I(F) in A. π_A is a monotone ring homomorphism onto an ordered field (§0.13(c)); applied to the identities and inequalities of §3.6(b)–(c) it gives the linearity, the Cauchy–Schwarz inequality and the equality of the iterated sums. Monotonicity: let ε ∈ A with π_A(ε) > 0; then ε > 0 (§0.13(c)), and F(x) − G(x) ≥ ε would give π_A F(x) − π_A G(x) ≥ π_A(ε) > 0; so F − G < ε on X, I(F) ≤ I(G) + ε·m(w) by §3.6(b), and π_A I(F) ≤ π_A I(G) + π_A(ε)·π_A m(w). As π_A is onto, π_A(ε) runs through all positive elements of k_A, whence π_A I(F) ≤ π_A I(G). Apply this both ways, and to H with the weight w(x)v(y) on X × Y, of mass m(w)·m(v) ∈ A. The last sentence is §0.13(e). (f) m_A is convex (§0.13(b)); for internal N′ ⊆ N, I(1_(N′)) ≤ I(1_N), and I(1_(N∪N′)) ≤ I(1_N) + I(1_(N′)) (§3.6(b)). (1) Let N be the null set, C ∈ A a bound of |F| and |G| on X, and F′ = G on N, F′ = F on X ∖ N, internal (§2.3(b)). Then |I(F′) − I(F)| ≤ 2C·I(1_N) ∈ m_A, so π_A I(F′) = π_A I(F), and π_A F′(x) ≤ π_A G(x) for every x ∈ X: apply (e). (2) Let c = I(F) ≥ 0. If c = 0, then 0 ≤ w(x)F(x) ≤ c for every x (§3.6(a)–(b)), so w = 0 on N = {x ∈ X : F(x) > 0}, which is internal (§2.3(b)) with I(1_N) = 0, and F = 0 outside N. If c > 0, then c < 1 (m_A ⊆ (−1, 1), §0.13(b)); let b > 0 in *ℝ with b² = c (transfer, §1.2(a)), so 0 < b < 1 and b ∈ A; b ∈ m_A, since b² ∈ m_A and the square of a unit is a unit. N = {x ∈ X : F(x) > b} is internal, and b·1_N ≤ F gives b·I(1_N) ≤ c = b², so 0 ≤ I(1_N) ≤ b and N is null; outside N, 0 ≤ F(x) ≤ b, so F(x) ∈ m_A. (3) Let N be the null set of the hypothesis and H = max(G − F, 0), internal with values in A and H ≥ 0. As π_A is monotone it commutes with max, so π_A H(x) = π_A G(x) − π_A F(x) outside N; by (1) both ways and the linearity of (e), π_A I(H) = π_A I(G) − π_A I(F) ≤ 0, while I(H) ≥ 0: I(H) ∈ m_A. By (2), H(x) ∈ m_A outside a null set N′; outside N ∪ N′, π_A G(x) − π_A F(x) = π_A H(x) = 0. (4) m(w) ∈ A ⊆ A′, and m_(A′) ⊆ m_A (§0.13(d)). (g) The routes of (e) and (f) use of *ℝ only that it is an ordered field with the hyperfinite sums of §3.6(d) and their laws, and that π_A is a monotone surjective ring map onto an ordered field (0.13), except the square root in (2), which exists in *K by transfer of "every positive element is a square" (§1.2(a)), and the last sentence of (e), which uses the embedding j of ℝ: d_K is an ordered ring embedding (§1.2(b)), so j = d_K ∘ ι is one, and §0.13(e) applies to *K with it.

For the counting weight w = 1/|X|, (a)–(c) follow from DGL, Lemma 6.17, p. 34, which identifies st E_X F, for an internal F with finite values, with the integral of x ↦ st F(x) against the Loeb measure of X; the forms of (a)–(c) for other weights, and (d)–(g), are this roadmap's. OAI26lib proves, for a residue-valued integral at a scale against an internal finitely supported measure of moderate mass and for legal integrands, the dependence on residues only, monotonicity, additivity, Cauchy–Schwarz and exchange (REval.lean: reval, reval_res, reval_mono, reval_add, reval_cs, reval_comm); these are the analogues, in its universe, of (e) for the ring at a scale and, at the scale of the finite elements, of (a)–(d).

*Needs:* §§0.13, 1.2, 2.3, 3.5, 3.6 and 5.10; Mathlib `ArchimedeanClass.stdPart_add`, `ArchimedeanClass.stdPart_mul`, `ArchimedeanClass.stdPart_monotoneOn`, `ArchimedeanClass.lt_of_stdPart_lt`.

**Checks.**

- *Finite mass is needed.* On X = {1, …, N}, N infinite, with w = 1 and F = 1/N, st F(x) = 0 for every x while I(F) = 1, against (b) with G = 0.
- *The real bound is needed.* With w = 1/N on the same X, F(1) = N and F = 0 elsewhere, st F = st 0 everywhere (Mathlib's st is 0 at the infinite value N) while I(F) = 1.
- *Nullity depends on the ring, in one direction.* Let N be infinite, X = {1, …, N} and w = 1/N, of mass 1. At the ring A of finite elements the point {1} is null, since the weighted sum of its indicator is 1/N, an infinitesimal. At the ring A′ = P_N ⊇ A at the scale N (0.13) it is not, since 1/N is a unit of P_N. So the converse of (f)(4) fails.
- *The standard part in (g) needs an embedding of ℝ.* For K = ℚ, in a standard universe that contains it, and U principal, d_ℚ : ℚ → *ℚ is onto (§1.1(c)): every element is finite, m_A = {0}, π_A is the identity and the laws of (e) hold trivially, but the residue field ℚ of the finite elements is not ℝ. For every U, no element of *ℚ squares to 2 (transfer), so no ordered ring embedding ℝ → *ℚ exists and §0.13(e) does not apply; this is why (g) carries the last sentence of (e) only when ℝ embeds in K.

### 5.12 Densities of internal subsets of hyperfinite sets

Let X be a nonempty hyperfinite set. For internal A, δ(A, X) = |A ∩ X|/|X| and d_X(A) = st δ(A, X) ∈ [0, 1]. Prove:

(a) d_X(∅) = 0 and d_X(X) = 1; A ⊆ B implies d_X(A) ≤ d_X(B); d_X(A ∪ B) + d_X(A ∩ B) = d_X(A) + d_X(B); d_X(X ∖ A) = 1 − d_X(A). So d_X is a finitely additive probability on the internal subsets of X.

(b) δ(A, X) = E_X 1_A, with 1_A the internal indicator. For a nonempty hyperfinite Y and internal A ⊆ X, B ⊆ Y, δ(A × B, X × Y) = δ(A, X)·δ(B, Y); for internal C ⊆ X × Y, δ(C, X × Y) = E_(x∈X) δ(C_x, Y) with C_x = {y : (x, y) ∈ C}, so d_(X×Y)(C) = st E_(x∈X) δ(C_x, Y), which depends only on x ↦ d_Y(C_x).

(c) If |X| is infinite: for every real r ∈ [0, 1] some internal A ⊆ X has d_X(A) = r; d_X(A) > 0 implies that A ∩ X is infinite; and every finite A has d_X(A) = 0.

Route. (a) §3.5(b) divided by |X|, and §5.10(a). (b) 1_A and 1_C are internal (§2.3(b)); §3.6(c) with 1_(A×B)(x, y) = 1_A(x)·1_B(y) and with 1_C; §5.11(b) for the average of x ↦ δ(C_x, Y) ∈ [0, 1], internal by §3.6(c). (c) With an internal bijection e : {1, …, |X|} → X (§3.5(b)) and M the value at r·|X| of the hyper-extension of the floor map ⌊·⌋ (Mathlib `Nat.floor`), A = e({1, …, M}) has δ(A, X) = M/|X| ∈ (r − 1/|X|, r], and 1/|X| is infinitesimal. If A ∩ X is finite, |A ∩ X| = #(A ∩ X) ∈ ℕ (§3.5(c)), so δ(A, X) is infinitesimal.

The notation δ(A, I) for a hyperfinite I and an internal A is DGL, Notation and Conventions, p. iv; the statements are this roadmap's.

*Needs:* §§2.3, 3.5, 3.6, 5.10 and 5.11; Mathlib `Nat.floor`.

**Checks.**

- *Finite X.* For finite X, d_X(A) = #(A ∩ X)/#X.
- *Computed densities.* On X = {1, …, N}, N infinite, the even elements have density 1/2, since |*(2ℕ) ∩ X| = ⌊N/2⌋ and ⌊N/2⌋/N lies within 1/N of 1/2, and every single point has density 0.

### 5.15 Nonstandard extensions in general

Let (𝔐, e) be a nonstandard extension of 𝒮 (1.14), with its internal and hyperfinite sets, internal cardinality, internal maps and hyperfinite sums. Prove:

(a) The following hold for (𝔐, e), with *𝔉 replaced by 𝔐 and the standard embedding by e: §2.3(b)–(d), with {x ∈ *A : 𝔐 ⊨ φ(x, b)} internal in (b); §3.4(c); §3.5(a)–(e), except the second sentence of (c), with |X| = *card(σ) in place of the coordinatewise formula; §3.6(a)–(d), with Σ_X F as defined in 1.14 in place of the coordinatewise formula; §5.10(a), except its last sentence; §5.11(a)–(g); and §5.12(a)–(c).

(b) If e is proper, moreover: §2.3(e); §3.4(a), (b), (d) and (e); the second sentence of §3.5(c); the last sentence of §5.10(a); and §5.10(d).

(c) If e is λ-saturated for an uncountable cardinal λ: the first sentence of §4.8(b) for λ = κ⁺, and §4.9(a)–(d), with (b) and (d) for λ = ℵ₁.

(d) The ultrapower is the case 𝔐 = *𝔉, e = d (§1.14(c)): it is proper exactly when U is countably incomplete (§1.2(d)), it is then ℵ₁-saturated (4.7), and along a countably incomplete κ⁺-good U it is κ⁺-saturated (§4.8(a)). Every elementary substructure of *𝔉 containing d(𝔉), among them those of §1.1(d), is a nonstandard extension (§1.14(d)), which need not be proper: the diagonal image d(𝔉) is the trivial extension.

Route. Each clause listed in (a)–(c) has a route that uses only transfer (§1.14(a)), the internal definition principle, properness through §1.14(b) in place of countable incompleteness, and saturation where (c) assumes it; none uses the coordinatewise descriptions of §2.3(a), of the internal cardinality or of the sum, or the choice of 4.7. Where the route above is written coordinatewise, a finite-set statement "passes coordinatewise by §1.1(a)": in 𝔐 the same statement passes by transfer of the corresponding sentence of 𝔉, for instance "every finite T ⊆ A and maps f, g : T → ℝ have Σ_T (f + g) = Σ_T f + Σ_T g". The definition principle in 𝔐 is transfer of "for all parameters some σ ∈ P(A) has, for all v ∈ A, (v, σ) ∈ E_A exactly when φ(v, parameters)" (GN, Theorem 8.11, p. 50). (d) §§1.14(c)–(d), 1.2(d), 4.7 and 4.8(a).

GN, §8, works in this generality: its Theorems 8.11, 8.21 and 8.24–8.28 (pp. 50–54) assume an elementary embedding, properness and, where stated, saturation. The arrangement of (a)–(c) is this roadmap's.

*Needs:* §§0.13, 1.1, 1.2, 1.14, 2.3, 3.4, 3.5, 3.6, 4.7, 4.8, 4.9, 5.10, 5.11 and 5.12; Mathlib `ArchimedeanClass.stdPart`, `ArchimedeanClass.stdPart_add`, `ArchimedeanClass.stdPart_mul`, `ArchimedeanClass.stdPart_monotoneOn`, `ArchimedeanClass.lt_of_stdPart_lt`, `Finset.card_union_add_card_inter`, `Finset.sum_add_distrib`.

**Checks.**

- *Properness cannot be dropped in (b).* For the trivial extension (the identity of 𝔉), §3.4(a) fails for B = ℕ and ℕ is internal, against §2.3(e); the clauses of (a) hold there as statements on finite sets.
- *Saturation is a hypothesis, not a consequence of properness.* Let W be an ultrafilter on ℕ that is not principal, V the ultrafilter on ℕ^ℕ that §1.1(e) gives for C = ℕ and W_c = W for every c, and 𝔐 the elementary substructure of *𝔉 along V that §1.1(d) forms from the restrictions π_k : ℕ^ℕ → ℕ^k to the first k coordinates: its elements are the classes [y ∘ π_k]. It is a nonstandard extension (§1.14(d)). For each k the class a_k of x ↦ x(k) lies in 𝔐 and is infinite: by §1.1(e) at c = k, a_k ≤ n would need W-most a to be ≤ n. So 𝔐 is proper. An infinite N = [y ∘ π_k] of 𝔐 exceeds a_k: by §1.1(e) at c = k, applied to the property y(x(0), …, x(k − 1)) ≤ a, which depends only on coordinates below k, N ≤ a_k would need, for W-most a ∈ ℕ, N ≤ *a, and no a has this. So no infinite element of 𝔐 lies below every a_k, §4.9(d) fails in 𝔐, and 𝔐 is proper but not ℵ₁-saturated; this is why §4.9 is listed under (c) and not under (b).

### Examples

- For A the finite elements of *ℝ and the counting weight w = 1/N on X = {1, …, N}, N infinite, the internal set {1, …, M} with M infinite and M/N infinitesimal is null, and changing F on it does not change st E_X F (§5.11(f)(1)).
- Along an ultrafilter on ℕ that is not principal and with N = [i ↦ i], the ring at the scale N (0.13) is a convex subring of *ℝ strictly between the finite elements and *ℝ: it contains N, which is not finite, and not N^N, which exceeds N^n for every n ∈ ℕ by transfer.

### Dependencies

5.10 needs 1.2, 2.3, 3.4, 3.5 and MetricUltraproductsOfNormedRings §§3.1 and 3.5. 5.11 needs 0.13, 1.2, 2.3, 3.5, 3.6 and 5.10. 5.12 needs 2.3, 3.5, 3.6, 5.10 and 5.11. 5.15 needs 0.13, 1.1, 1.2, 1.14, 2.3, 3.4, 3.5, 3.6, 4.7, 4.8, 4.9, 5.10, 5.11 and 5.12.

## Downstream consumers

The planned roadmaps HyperfiniteLengthCategories (Parts I–III, V and VI), SimultaneousNearMinimizers and VerticalFluxReductionPartII cite this roadmap by section number and clause letter. A short reference §n(x), with n from 1 to 12, is section k.n(x) here, k being its layer: §1(a) is §1.1(a), §5(e) is §3.5(e), §7(a) is §4.7(a), §8 is 4.8 and §11(f) is §5.11(f).

- HyperfiniteLengthCategories works in a directed union, inside one ultrapower, of ultrapowers along image ultrafilters; it uses §§1.1(a), 1.1(d) and 1.1(e), and its universe is a nonstandard extension in the sense of §1.14(d), to which 5.15 applies.
- HyperfiniteLengthCategoriesPartII, PartIII, PartV and PartVI state counterparts, in that universe, of §§2.3(c), 3.4–3.6, 4.7, 4.9, 5.10(d) and 5.11, among them near-maxima (§3.5(e)) and null sets (§5.11(f)).
- SimultaneousNearMinimizers compares with countable saturation (§4.7(a)), and VerticalFluxReductionPartII with saturation along good ultrafilters (4.8).

## Scope and ownership

This roadmap owns the ultrapower model of a nonstandard extension along an arbitrary ultrafilter: ultrapowers of many-sorted structures with Łoś's theorem, image ultrafilters, directed unions of elementary substructures and products of ultrafilters along a well-order (1.1); the nonstandard extension of a standard universe, its transfer and properness (1.2), and nonstandard extensions in general (1.14, 5.15); internal and external sets and maps (2.3); overspill, hyperfinite sets, internal cardinality and hyperfinite sums (3.4–3.6); countable saturation, saturation along good ultrafilters, comprehension and hyperfinite approximation (4.7–4.9); and standard parts and residues of hyperfinite sums and densities (5.10–5.12). It also states, in a section of its own, the facts on convex subrings of an ordered field that 5.11 and 5.15 use (0.13); they belong to the valuation theory of ordered fields, in the planned roadmap ValuationsOfOrderedFields and its layer on convex valuation rings.

Already in the library and cited, not restated:

- Mathlib: ultrafilters with their images and limits, the hyperfilter and countably complete filters; germs along a filter with the ordered field structure along an ultrafilter, and `Hyperreal`; the one-sorted Łoś theorem; elementary substructures and the Tarski–Vaught test; the archimedean classes, the finite elements and their residue field, and the standard part with its lemmas; the finite sum and cardinality lemmas named above.
- MetricUltraproductsOfNormedRings: limits along an ultrafilter (§3.1), countably complete ultrafilters (§3.5) and the diagonal choice along a countably incomplete filter (§5.1); its identification of the finite part of an algebraic ultraproduct (§3.6) and its countable saturation for norm conditions (§5.3) are compared above.
- LengthSpacesAndPointedLimitsDictionary: countable incompleteness and its equivalent forms (§1.7).
- Tau Ceti: for one sort, the union of a nonempty directed family of elementary substructures is elementary (`FirstOrder.Language.aElementary_iSup` for the first-order fragment); §1.1(d) keeps the statement for many-sorted structures, of which this is the case of one sort.

Compared and not used: Keisler's theorem on the ℵ₁-saturation of ultraproducts in a countable language and the κ-saturated elementary extensions built by elementary chains (SaturationAndQuantifierElimination §§0.3–0.4), of which §4.7(c) describes countable saturation as a case and which give another construction of nonstandard extensions; the ultrapower of the universe of sets with Łoś's theorem and well-foundedness of its membership exactly for countably complete ultrafilters (MeasurableCardinalsAndUltrapowers §2.1), of which §1.2(d) is the analogue for ℕ, and its iterated ultrapowers (MeasurableCardinalsAndUltrapowers Layer 4).

Not treated here: Loeb measures; the existence of countably incomplete κ⁺-good ultrafilters; iterated ultrapowers and iterated nonstandard extensions (the products of ultrafilters of §1.1(e) are treated above); the superstructure presentation of nonstandard extensions and its collapse, of which 1.1–1.2 are the many-sorted counterpart; many-sorted first-order syntax as a subject of its own, which enters only through the one-sorted presentation of the Conventions; and, of the convex valuation rings of an ordered field, everything beyond 0.13: their classification by convex subgroups of the value group, their composites, henselianity, fields of representatives and saturation properties of ordered fields.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Order/Filter/Ultrafilter/Defs.lean` and `Mathlib/Order/Filter/Ultrafilter/Basic.lean`: `Ultrafilter`, `Ultrafilter.map` (image ultrafilters), `Ultrafilter.bind` (limits of ultrafilters along an ultrafilter), `Ultrafilter.of` (an ultrafilter finer than a proper filter), `Filter.hyperfilter`.
- `Mathlib/Order/Filter/CountableInter.lean`: `CountableInterFilter`.
- `Mathlib/Order/Filter/Germ/Basic.lean`: `Filter.Germ`, `Filter.Germ.const`, `Filter.Germ.map`, `Filter.Germ.LiftPred`, `Filter.Germ.LiftRel`, `Filter.Germ.map₂`, `Filter.Germ.compTendsto` (precomposition with a map tending to the filter).
- `Mathlib/Order/Filter/FilterProduct.lean`: `Filter.Germ.instField`, `Filter.Germ.instLinearOrder`, `Filter.Germ.instIsStrictOrderedRing`, `Filter.Germ.const_lt_iff`, along an ultrafilter.
- `Mathlib/Analysis/Real/Hyperreal.lean`: `Hyperreal`, the germs of real sequences along `Filter.hyperfilter ℕ`, and `Hyperreal.stdPart_coe`.
- `Mathlib/ModelTheory/Ultraproducts.lean`: `FirstOrder.Language.Ultraproduct.boundedFormula_realize_cast`, Łoś's theorem for one-sorted structures with nonempty factors.
- `Mathlib/ModelTheory/ElementarySubstructures.lean`: `FirstOrder.Language.Substructure.isElementary_of_exists`, the Tarski–Vaught test.
- `Mathlib/Algebra/Order/Ring/StandardPart.lean`: `ArchimedeanClass.FiniteElement`, `ArchimedeanClass.FiniteResidueField` with its linear order, `ArchimedeanClass.FiniteResidueField.mk`, `ArchimedeanClass.FiniteResidueField.ofArchimedean`, `ArchimedeanClass.FiniteResidueField.ofArchimedean_injective`, `ArchimedeanClass.stdPart` (0 at infinite elements), `ArchimedeanClass.mk_sub_stdPart_pos`, `ArchimedeanClass.mk_sub_pos_iff`, `ArchimedeanClass.stdPart_add`, `ArchimedeanClass.stdPart_mul`, `ArchimedeanClass.stdPart_monotoneOn`, `ArchimedeanClass.stdPart_map_real`, `ArchimedeanClass.stdPart_eq_zero`, `ArchimedeanClass.stdPart_le_of_le`, `ArchimedeanClass.lt_of_stdPart_lt`, `ArchimedeanClass.ofArchimedean_stdPart`; `ArchimedeanClass.mk` is in `Mathlib/Algebra/Order/Archimedean/Class.lean`.
- `Mathlib/RingTheory/Valuation/ValuationRing.lean` and `Mathlib/RingTheory/LocalRing/ResidueField/Defs.lean`: `ValuationRing`, `IsLocalRing.ResidueField`; `Mathlib/RingTheory/Valuation/ValuationSubring.lean`: `ValuationSubring` and its `ValuationSubring.nonunits`, the carrier of the convex subrings of *ℝ and of their maximal ideals in the formal statements of 5.11, with `ValuationSubring.mem_nonunits_iff_exists_mem_maximalIdeal` (the non-units are the maximal ideal) and `ValuationSubring.nonunits_le_nonunits` (a larger valuation subring has fewer non-units), which give §0.13(d).
- `Mathlib/Order/Interval/Set/Defs.lean`: `Set.OrdConnected` (convexity of a subset of an ordered set); `Mathlib/Algebra/Notation/Indicator.lean`: `Set.indicator`.
- Finite sums and cardinalities: `Finset.sum_add_distrib`, `Finset.mul_sum`, `Finset.sum_const`, `Finset.sum_le_sum`, `Finset.abs_sum_le_sum_abs`, `Finset.sum_sq_le_sum_mul_sum_of_sq_le_mul` (`Mathlib/Algebra/Order/BigOperators/Ring/Finset.lean`), `Finset.sum_union_inter`, `Finset.sum_bij`, `Finset.sum_range_sub`, `Finset.sum_product`, `Finset.sum_comm`, `Finset.card_union_add_card_inter` (`Mathlib/Data/Finset/Card.lean`), `Finset.card_product` (`Mathlib/Data/Finset/Prod.lean`), and `Nat.floor`.

### From Tau Ceti

- `TauCeti/ModelTheory/ModelExistence/DirectedUnion.lean`: `FirstOrder.Language.aElementary_iSup`, the union of a nonempty directed family of substructures, each elementary for a fragment, is elementary for it; with `FirstOrder.Language.aElementary_firstOrder_iff` (`TauCeti/ModelTheory/ModelExistence/ElementaryEmbedding.lean`) for the first-order fragment `FirstOrder.Language.Fragment.firstOrder` (`TauCeti/ModelTheory/Infinitary/FirstOrderImage.lean`), this is the one-sorted case of the directed-union statement of §1.1(d), used in its route.

### From TauCetiRoadmap.MetricUltraproductsOfNormedRings

- §3.1: a real family bounded for U-most i has exactly one limit lim_U along U; used in §5.10(c).
- §3.5: along a countably complete ultrafilter every family is bounded for U-most i and the norm is attained, so a family tending to 0 along U vanishes for U-most i; used in §5.10(b).
- §5.1: for a filter l, a map n : I → ℕ tending to infinity along l, nonempty sets X_i and subsets P_m(i) ⊆ X_i decreasing in m and nonempty for l-most i for each m, some family x has x_i ∈ P_m(i) for l-most i, for every m; used in §4.7(a).

### From TauCetiRoadmap.LengthSpacesAndPointedLimitsDictionary

- §1.7: an ultrafilter is countably incomplete exactly when some sequence of its members has empty intersection, exactly when some n : I → ℕ tends to infinity along it, exactly when it is not a `CountableInterFilter`; principal ultrafilters are not countably incomplete and the others on a countable set are. Used in §§1.2(d), 4.7(a) and 4.8(a), and in the Conventions.

## References

- [GN] Isaac Goldbring, *Lecture notes on nonstandard analysis*, UCLA Summer School in Logic, lecture notes dated November 10, 2014, from the author's page: Theorem 1.9 (p. 6), Exercise 1.10 (pp. 6–7), Theorem 1.11 (p. 7), Theorem 2.19 (p. 16), §8.1 (pp. 47–48), §8.2 with Lemmas 8.6–8.7 and Definition 8.8 (pp. 48–49), Example 8.9 and Theorem 8.11 (p. 50), Definitions 8.14–8.15 and Exercise 8.16 (p. 51), Definition 8.17, Exercise 8.19 and Theorem 8.21 (p. 52), Definition 8.22, Corollary 8.23 and Theorems 8.24–8.27 (pp. 53–54), Theorem 8.28 (p. 54); the transfer principle as an elementary extension (p. 4, after (NS4)).
- [DGL] Mauro Di Nasso, Isaac Goldbring and Martino Lupini, *Nonstandard Methods in Ramsey Theory and Combinatorial Number Theory*, arXiv:1709.04076v2 (2018), with the page numbers printed in that version: Notation and Conventions (p. iv), Definition 2.1 (p. 4), Theorem 2.6 (p. 5), Definitions 2.32, 2.34, 2.36, 2.37 and Proposition 2.33 (pp. 11–12), Proposition 2.41 (p. 14), Definition 2.44 and Theorem 2.46 (p. 15), Proposition 2.47, Definition 2.48, Example 2.49, Proposition 2.50 and Chapter 2, §5.1 (p. 16), Definitions 2.51–2.53 and Proposition 2.55 (p. 17), Example 2.56, Definitions 2.57–2.58 and Propositions 2.59–2.60 (p. 18), Definition 2.64, Remark 2.65 and Propositions 2.66–2.67 (p. 19), Definition 2.71, Exercise 2.72 and Definition 2.73 (p. 20), Proposition 2.75 and Theorem 2.78 (p. 21), Theorem 2.80 (p. 22), Lemma 6.17 (p. 34), Theorem A.12 and Corollary A.13 (p. 110).
- [ADH] Matthias Aschenbrenner, Lou van den Dries and Joris van der Hoeven, *Asymptotic Differential Algebra and Model Theory of Transseries*, Annals of Mathematics Studies 195, Princeton University Press, 2017; cited in arXiv:1509.02588v7 with the numbers and pages printed there: Lemmas 3.5.10 and 3.5.11 (p. 148) and the ordered residue field of a convex valuation (p. 149).
- [OAI26lib] OpenAI, formal library of the repository openai/math, folder `lean/OAI/NumberTheory/RankCircuits/NSA`, at commit 25d68c0 (Apache License 2.0), machine-written and not refereed, consulted as text: Boot.lean, Hull.lean, Runtime.lean, Internal.lean, Saturation.lean, StrongSat.lean, Extrema.lean, HMeasure.lean, REval.lean and StdPart.lean, cited by declaration.
- Mathlib and Tau Ceti, at the pinned commits: the files named under Exact supplier contracts.
