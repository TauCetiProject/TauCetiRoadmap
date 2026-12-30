# Roadmap: effective counts of number fields and class-group torsion

**Summary.** This roadmap builds the arithmetic of log tangent vectors at a point with coordinates in a number field, and uses it to count rigid rational points: points with no small first-order deformation. It is the base of a development whose final statements count the number fields of bounded degree inside a fixed algebraic closure of ℚ and bound torsion in their class groups. Those statements, and the passage from fields to rigid points, lie outside this roadmap and are planned for its continuation; this roadmap supplies the objects they count and the count of rigid points they rest on.

The objects are of two kinds. The counted objects are the number fields K embedded in an algebraically closed field A of characteristic 0, the index of an automorphism of A on the embeddings of K (the invariant of Malle's conjecture), the fields of degree at most d unramified outside an integer m, and two tower constants. The vocabulary of the count works over any number field F: places normalised to extend the absolute values of ℚ; integer polynomials of size g (total degree at most g, and coefficients whose absolute values have sum at most 2^g) and relations of size g among coordinates; the tangent space 𝒯_g(y; S) to the relations of size g of a point y; and the log tangent norm at x, whose unit ball at a prime consists of the vectors ξ = u/x that are integral up to one simple pole along the vector of orders of the coordinates of x.

The hypothesis 𝒮 and the two headline theorems:

- *The short-tangent statement, a hypothesis.* A proposition 𝒮, stated exactly: for a point x over a number field and chosen coordinates of x, under explicit bounds on the number of coordinates, their heights, the size g, a degree κ and a ratio Q ≥ 2, either the chosen coordinates satisfy a nonzero polynomial of degree at most κ whose coefficients have height at most ℓ/Q, or 𝒯_g(x; C) contains as many vectors as there are chosen coordinates, with linearly independent quotients u/x, short at every place, whose log lengths add up to at most ℓ. The source development proves 𝒮; here it is stated and taken as a hypothesis, and no target proves it.
- *Small hypersurfaces cover no large grid.* Let k and κ be natural numbers and H ≥ 1, and let U ⊆ ℚ be such that each k-tuple of elements of U is a zero of some nonzero polynomial in k variables, of total degree at most κ, each of whose coefficients has height at most H. Then U is finite and #U ≤ exp(49·(κ+1)^k·H).
- *Rigid points are few.* Assume 𝒮. Let σ be a growth scale, s a level with #ι ≤ σ(s) and g ≤ σ(s), C a set of rational numbers, η ∈ ℝ^ι with every η_l ≥ 0, and H ≥ 0. Then at most T₄(σ(s+26))·e^(H/σ(s))·e^(Σ_l η_l) points y ∈ ℚ^ι of height at most H are rigid: their coordinates include C, and the only vector v of the tangent space 𝒯_g(y; C) with v/y in the lattice of the log tangent norm and abs(v_l) ≤ e^(−η_l)·abs(y_l) for every l, is v = 0.

How it sits in Tau Ceti. ArithmeticStatisticsPartI supplies the embedded number fields, ArithmeticStatisticsPartV the index of a permutation, ArithmeticGaloisDuality the fields unramified outside a set of primes with Hermite's finiteness theorem, and ArithmeticStatisticsPartIV the torsion counts of class groups that the continuation bounds. Mathlib supplies heights, discriminants, valuations and the vanishing of a polynomial on a grid; Tau Ceti supplies the type of places of a number field, the absolute value at a prime normalised to restrict to the p-adic absolute value on ℚ, the order of a discrete valuation, the extension of automorphisms to an algebraically closed field, and towers of twos.

## How to read the build

The layers below are in build order.

- Layer 1 defines the counted objects: the index of an automorphism on the embeddings of a number field and the condition Ind(a); fields unramified outside m, the sets U(d, m); and the constants A(d, n) and B(d, l, n).
- Layer 2 is the vocabulary: places with the step normalisation, sizes and relations, tangent spaces to relations, relations of bounded degree and height, the log tangent norm and its lattice, short vectors and short families, slow vectors and rigid points over ℚ, the explicit sequence σ_X, and growth scales.
- Layer 3 states the short-tangent statement 𝒮 and its elementary properties.
- Layer 4 proves two counting lemmas: rational points on small hypersurfaces, and classes of nearly equal real numbers.
- Layer 5 proves, given 𝒮, that a slow vector can hold chosen coordinates fixed, and that close rigid points lie on small hypersurfaces.
- Layer 6 proves, given 𝒮, that close rigid points are few, that rigid points of height at most σ(s)·L are few for large L, and the headline count of rigid points of height at most H.

## Conventions

- **Fields.** A is an algebraically closed field of characteristic 0 and γ ranges over Aut(A/ℚ). An embedded field is an intermediate field ℚ ⊆ K ⊆ A of finite degree [K:ℚ] (ArithmeticStatisticsPartI §0.7); it is a number field, and two distinct conjugate subfields of A are two embedded fields. Hom(K, A) is the set of ℚ-algebra embeddings of K in A. disc K ∈ ℤ is Mathlib's `NumberField.discr`, nonzero, with disc ℚ = 1 (Mathlib `Rat.numberField_discr`). The case A = AlgebraicClosure ℚ is the one the continuation counts in.
- **Class-group torsion.** For a number field K and l ≥ 1, #Cl(K)[l] is h_l(K) = #{c ∈ Cl(K) : c^l = 1} of ArithmeticStatisticsPartIV §3.1, with 1 ≤ h_l(K) and h₁(K) = 1. No section here uses it: it names the class-group torsion of the title, which the continuation bounds.
- **Counts.** "U has at most y elements", for a real y, means that U is finite and #U ≤ y. This holds if and only if every finite subset of U has at most y elements.
- **Numbers.** log is the natural logarithm, with Mathlib's values log 0 = 0 and log x = log abs(x) (`Real.log_zero`, `Real.log_abs`); e^x = exp(x). For real x ≥ 0, x^y is the real power. T₀(x) = x and T_(k+1)(x) = 2^(T_k(x)) for naturals k and x, Tau Ceti's `Nat.tower` at k and x; powers associate to the right, so 2^2^x = 2^(2^x).
- **Heights.** h is Mathlib's absolute logarithmic height `NumberField.absLogHeight₁`, which is at least 0 (Tau Ceti `NumberField.zero_le_absLogHeight₁`). On ℚ it is Mathlib's height of the field ℚ (Tau Ceti `NumberField.absLogHeight₁_ratCast`), so h(a/b) = log max(abs(a), b) for a/b in lowest terms (Mathlib `Rat.logHeight₁_eq_log_max`), and h(y − z) ≤ h(y) + h(z) + log 2 for rationals y, z (Mathlib `Height.logHeight₁_sub_le`, the total weight of ℚ being 1 by `NumberField.totalWeight_eq_finrank`). Witness: h(12) = log 12, h(−3/4) = log 4.
- **Tuples.** ι, ι′, τ and α are finite sets, and #ι is the number of elements of ι. A tuple x ∈ F^ι has coordinates x_l. Quotients u/x of tuples are taken coordinatewise, with the value 0 where x_l = 0.
- **Letters.** o_l is the order of a coordinate at a place (2.5), η ∈ ℝ^ι the exponents of a box (2.7), j an injection of chosen coordinates (Layers 3 and 5), λ ≥ 0 a bound for houses (Layer 3), σ a growth scale (2.9), and 𝒯_g(y; S) a tangent space (2.3), while T_k is a tower. The letter e denotes Euler's number, and e(𝔭 | p) a ramification index; no other object is named e.
- **Names.** A *rigid point* here is a rational point with no small first-order deformation (2.7), not a classical point of a rigid analytic space. The *index* of an automorphism (1.1) is Malle's index, not the index of a subgroup. *Size*, *short* and *slow* have the meanings given in 2.2, 2.6 and 2.7.
- **Routes.** Every route below is complete from Mathlib, Tau Ceti, the cited sections of other roadmaps and earlier sections of this one. The one statement of the roadmap without a route is the proposition 𝒮 of 3.1, which is stated as a definition: the theorems of Layers 5 and 6 assume it, and say so in their statements. The source proves 𝒮 by its Witt-vanishing argument; this roadmap plans no proof of it.
- **Generality.** Layer 1 holds for every algebraically closed A of characteristic 0. Layer 2 holds over every number field, except that slow vectors and rigid points (2.7) are defined over ℚ, where they are counted. 𝒮 quantifies over every number field. Layers 5 and 6 hold for every growth scale; σ_X is one, and the forms for σ_X are Checks.
- **Lettered statements.** Within each layer the principal subjects carry the letters (a), (b), … in order, and each letter stands in the heading of the section that treats it, so 1(c) is 1.2 and 2(h) is 2.8; item (b) of Layer 1, class-group torsion, is the convention above. Sections without a letter, such as 2.9, stand next to the lettered ones. The items of 2.8 are numbered (i)–(v), so 2.8(v) is a tower inequality. The four properties of 3.1 are the one exception: they carry the letters (a)–(d), because (i) and (ii) there name the two alternatives of 𝒮, so 3.1(c) is the value 1 of the bracket at F = ℚ and λ = 0.
- **Formal statements.** `Suggested.lean` states the short-tangent statement as the proposition `ShortTangentStatement` (3.1) and the two headline theorems `finite_and_ncard_le_of_small_hypersurfaces` (4.1) and `finite_and_ncard_rigidPoints_le` (6.3), with the definitions of 2.1–2.7 and 2.9 that these statements need. It quantifies over number fields and finite index sets in the lowest universe, which loses nothing, since every number field and every finite set is isomorphic to one there. The other targets, their API and the Checks are stated in this README only.
- **Sources.** LSABC26 is a Lean development at a fixed commit. It is cited by the path of a file below its folder src/ (Statements.lean at its root) and the name of a declaration in that file. Its definitions are hand-made and it has not been refereed; it is cited for definitions, statements and proof routes, and the statements here are self-contained.

## Layer 1: Embedded fields, the index on embeddings, fields unramified outside m, and the tower constants

This layer defines what the continuation counts. Nothing later in this roadmap uses it; it is the lowest rung, next to ArithmeticStatisticsPartI and Mathlib.

### 1.1 (a) The index of an automorphism on the embeddings of a number field

Let A be algebraically closed of characteristic 0 and K an embedded field. The set Hom(K, A) has exactly [K:ℚ] elements (Mathlib `AlgHom.card`), and each γ ∈ Aut(A/ℚ) permutes it by τ ↦ γ∘τ. Define the index ind(K, γ) as the index of this permutation in the sense of ArithmeticStatisticsPartV §3.9: [K:ℚ] minus the number of its orbits on Hom(K, A), equivalently the sum over its cycles of (length − 1). It does not depend on how Hom(K, A) is numbered: with n = [K:ℚ], a change of numbering conjugates the permutation by an arbitrary element of S_n, and ArithmeticStatisticsPartV §3.9 gives ind(g) = #support(g) − #cycles(g) (nontrivial cycles) for every g ∈ S_n, a function of the cycle type, which conjugation in S_n preserves (Mathlib `Equiv.Perm.cycleType_conj`). For a ∈ ℕ, say that K satisfies Ind(a) if every γ ∈ Aut(A/ℚ) has ind(K, γ) = 0 or ind(K, γ) ≥ a.

Prove:

- (i) 0 ≤ ind(K, γ) ≤ [K:ℚ] − 1, and ind(K, γ) = 0 if and only if γ∘τ = τ for every τ ∈ Hom(K, A).
- (ii) The index depends only on the isomorphism class of K: if K′ is an embedded field isomorphic to K over ℚ, then ind(K′, γ) = ind(K, γ) for every γ.
- (iii) Ind(a) implies Ind(a′) for a′ ≤ a. Every K satisfies Ind(1); ℚ satisfies Ind(a) for every a; and if [K:ℚ] ≥ 2, then K satisfies Ind(a) for no a ≥ [K:ℚ].

(LSABC26: Definitions/NumberField/Subfield.lean, NumberSubfield and NumberSubfield.index, for A the algebraic closure of ℚ; Lib/Group/PermutationIndex.lean, Equiv.Perm.sum_cycleType_sub_one_eq_zero.)

Route.

- (i) Write π for the permutation and n = [K:ℚ] ≥ 1. By the formula of ArithmeticStatisticsPartV §3.9 recalled above, the index is #support(π) − #cycles(π), counting nontrivial cycles. Each nontrivial cycle has length at least 2, so the index is at least the number of nontrivial cycles, which is at least 1 unless π is the identity; and for π ≠ 1 the index is at most n − 1, as there is at least one nontrivial cycle. The identity has index 0 ≤ n − 1.
- (ii) An isomorphism φ : K → K′ gives the bijection τ ↦ τ∘φ⁻¹ from Hom(K, A) to Hom(K′, A), which commutes with composition by γ on the left. So, once both sets are numbered, the two permutations are conjugate in S_n and have the same cycle type, hence the same index.
- (iii) The first claim is the definition, and the second holds because an index is either 0 or at least 1. Hom(ℚ, A) has one element, so every index of ℚ is 0. If n ≥ 2, take τ ≠ τ′ in Hom(K, A). Both images lie in the relative algebraic closure A₀ of ℚ in A (Mathlib `algebraicClosure`), which is an algebraic closure of ℚ (Mathlib `algebraicClosure.isAlgClosure`) and hence normal over ℚ (Mathlib `IsAlgClosure.normal`). So the ℚ-isomorphism τ′∘τ⁻¹ from τ(K) onto τ′(K) extends to an automorphism γ₀ of A₀ (Mathlib `AlgHom.liftNormal`), and γ₀ extends to some γ ∈ Aut(A/ℚ) (Tau Ceti `AlgEquiv.restrictNormalHom_surjective_of_isAlgClosed`). Then γ∘τ = τ′ ≠ τ, so 1 ≤ ind(K, γ) ≤ n − 1 < a by (i).

*Needs:* ArithmeticStatisticsPartI §0.7 and ArithmeticStatisticsPartV §3.9; Mathlib `AlgHom.card`, `algebraicClosure`, `algebraicClosure.isAlgClosure`, `IsAlgClosure.normal`, `AlgHom.liftNormal`, `Equiv.Perm.cycleType`, `Equiv.Perm.cycleType_conj`; Tau Ceti `AlgEquiv.restrictNormalHom_surjective_of_isAlgClosed`.

**Checks.**

- For K = ℚ(∛2) the automorphisms of A act on the three embeddings through the full symmetric group S₃: a transposition has index 1 and a 3-cycle index 2. So K satisfies Ind(1) and not Ind(2).
- For the cyclic cubic field K = ℚ(ζ₇ + ζ₇⁻¹) the nontrivial actions are 3-cycles, of index 2 = [K:ℚ] − 1, the largest value (i) allows. So K satisfies Ind(2) and not Ind(3). Counting moved points instead would give the 3-cycle index 3 and make K satisfy Ind(3), against (iii); counting nontrivial cycles would give it index 1, so that K would fail Ind(2).
- For K = ℚ(√2), an automorphism with γ(√2) = −√2 is a transposition of the two embeddings, of index 1; so K satisfies Ind(1) and not Ind(2), as (iii) requires of a field of degree 2.

### 1.2 (c) Fields unramified outside m, and the constants

For m ∈ ℕ, a number field K is *unramified outside m* if for every prime number p not dividing m, every prime of 𝓞_K above p is unramified over ℤ: Mathlib's `Algebra.IsUnramifiedIn` for the ideal (p) of ℤ. This is the convention of ArithmeticGaloisDuality §R02.3.1 over the base ℚ, with S the set of primes dividing m. Let U(d, m) be the set of embedded fields K ⊆ A with [K:ℚ] ≤ d that are unramified outside m. For naturals d, l and n put A(d, n) = T₄((n+1)^(2^((d+40)²))) and B(d, l, n) = T₄((n+1)^(2^((d·l+41)²))).

Prove:

- (i) For m ≥ 1, K is unramified outside m if and only if every prime dividing disc K divides m. Every K is unramified outside abs(disc K), and every K is unramified outside 0. If m divides m′, a field unramified outside m is unramified outside m′. Isomorphic number fields are unramified outside the same integers.
- (ii) U(d, m) ⊆ U(d′, m′) when d ≤ d′ and m divides m′. U(0, m) is empty and U(1, m) = {ℚ}. For d ≥ 1, U(d, 1) = {ℚ}. For m ≥ 1, U(d, m) is finite.
- (iii) B(d, l, n) = A(d·l + 1, n), A(d, n) is nondecreasing in d and in n, and A(d, 0) = T₄(1) = 65536 for every d.

(LSABC26: Lib/NumberField/Discriminant/FieldCounts.lean, NumberField.unramifiedOutside; Lib/NumberField/Discriminant/Bounds.lean, NumberField.IsUnramifiedOutside; Statements.lean, the constants of the five statements on number fields.)

Route.

- (i) For a prime p, p ∤ disc K if and only if (p) is unramified in 𝓞_K (Mathlib `NumberField.not_dvd_discr_iff_isUnramifiedIn`). For m ≥ 1 this gives the criterion; abs(disc K) ≥ 1 (Mathlib `NumberField.discr_ne_zero`) is divisible by every prime dividing disc K. For m = 0 every prime divides m and the condition is empty. Divisibility m ∣ m′ shrinks the set of primes not dividing the modulus. Isomorphic fields have equal discriminants (Mathlib `NumberField.discr_eq_discr_of_algEquiv`).
- (ii) Monotonicity in m is (i), and in d it is the definition. Every embedded field has degree at least 1, and the only one of degree 1 is ℚ, which is unramified outside every m since disc ℚ = 1. A number field other than ℚ has a ramified prime p (Mathlib `NumberField.exists_not_isUnramifiedIn`), and p does not divide 1; so U(d, 1) = {ℚ}. Finiteness for m ≥ 1: Hermite's theorem of ArithmeticGaloisDuality §R02.3.1, in the form Tau Ceti proves for the intermediate fields of an arbitrary extension Ω of a number field (`TauCeti.RestrictedRamification.finite_unramifiedOutside_of_finrank_le`), applied with the base ℚ, Ω = A, the degree bound d and the set S of primes of 𝓞_ℚ that lie over the primes dividing m, which is finite as m ≥ 1. The primes of 𝓞_ℚ are those of ℤ under Mathlib's `Rat.ringOfIntegersEquiv`, and unramifiedness at a prime of 𝓞_ℚ is unramifiedness at the corresponding prime number, so the finite set that theorem gives is U(d, m).
- (iii) (d·l + 1) + 40 = d·l + 41. The inner power is nondecreasing in d and in n, and the tower is monotone (Tau Ceti `Nat.monotone_tower`). For n = 0 the inner power is 1, and T₄(1) = 2^16.

*Needs:* ArithmeticStatisticsPartI §0.7 and ArithmeticGaloisDuality §R02.3.1; Mathlib `Algebra.IsUnramifiedIn`, `Rat.ringOfIntegersEquiv`, `NumberField.not_dvd_discr_iff_isUnramifiedIn`, `NumberField.discr_ne_zero`, `NumberField.discr_eq_discr_of_algEquiv`, `Rat.numberField_discr`, `NumberField.exists_not_isUnramifiedIn`; Tau Ceti `TauCeti.RestrictedRamification.finite_unramifiedOutside_of_finrank_le`, `Nat.tower`, `Nat.monotone_tower`.

**Checks.**

- U(2, 2) has four elements: ℚ, ℚ(i), ℚ(√2) and ℚ(√−2), of discriminants 1, −4, 8 and −8, the quadratic fields being Galois with one embedded copy each. Reading "unramified outside m" as "disc K divides m" would keep only ℚ, since −4, 8 and −8 do not divide 2.
- U(2, 1) = {ℚ}, while U(2, 0) contains every quadratic subfield of A and is infinite: the finiteness in (ii) needs m ≥ 1.
- A(0, 1) = T₄(2^(2^1600)) and B(0, l, 1) = A(1, 1) = T₄(2^(2^1681)): the torsion constant is the field constant one degree higher.

### Examples

- The field ℚ(i) lies in U(2, 2) and satisfies Ind(1); every γ that moves i acts on its two embeddings as a transposition, of index 1.

### Dependencies

1.1 needs ArithmeticStatisticsPartI §0.7 for embedded fields and ArithmeticStatisticsPartV §3.9 for the index of a permutation; 1.2 needs ArithmeticStatisticsPartI §0.7 and ArithmeticGaloisDuality §R02.3.1 for Hermite's theorem. Both use Mathlib and Tau Ceti; neither needs the other.

## Layer 2: Places, sizes, tangent spaces to relations, the log tangent norm, rigid points and growth scales

Throughout this layer F is a number field. Sections 2.1–2.6 hold over every F; 2.7 is over ℚ; 2.8 and 2.9 are about integers alone.

### 2.1 (a) Places with the step normalisation

A place of F is an element of Tau Ceti's `TauCeti.GlobalNumberFields.Place` of F: a nonzero prime 𝔭 of 𝓞_F (Mathlib `IsDedekindDomain.HeightOneSpectrum`) or an infinite place (Mathlib `NumberField.InfinitePlace`). For a place w define an order ord_w : F → ℤ, a step step_w ≥ 0 and an absolute value abs_w = |·|_w as follows.

- At a prime 𝔭 above the prime number p, the characteristic of the residue field 𝓞_F/𝔭 (Mathlib's `ringChar`), with ramification index e(𝔭 | p) (Mathlib's `Ideal.ramificationIdx` of 𝔭 over ℤ) and residue degree f(𝔭 | p) (Mathlib's `Ideal.inertiaDeg`): ord_𝔭 is Tau Ceti's order `Valuation.ord` of Mathlib's valuation `IsDedekindDomain.HeightOneSpectrum.valuation` at 𝔭: for x ≠ 0 it is the 𝔭-adic order of x, the integer n with the valuation of x equal to the n-th power of the inverse of the generator, that is minus Mathlib's `WithZero.log` of the valuation (Tau Ceti `Valuation.ord_def`), and ord_𝔭(0) = 0 (Tau Ceti `Valuation.ord_zero`); step_𝔭 = (log p)/e(𝔭 | p); and |·|_𝔭 is Tau Ceti's `NumberField.FinitePlace.relativeAbsValue` over ℚ of Mathlib's finite place `NumberField.FinitePlace.mk` of 𝔭, the root of that finite place of order its local degree over ℚ, e(𝔭 | p)·f(𝔭 | p) (Tau Ceti `NumberField.FinitePlace.localDegree`).
- At an infinite place w: |x|_w = w(x) = abs(φ(x)) for an embedding φ : F → ℂ defining w, with no square at a complex place; ord_w = 0 and step_w = 0.

This normalisation extends the usual absolute values of ℚ, so it is compatible with every extension of number fields. It belongs with the places of a number field, which the completed roadmap GlobalNumberFields treats in its Layer 0, on places, completions and the product formula, where the normalised absolute value is a power of it. The absolute value at a prime, with its comparison and restriction laws, is Tau Ceti's, and so is the order at a prime; the step, the order and the step as functions on all places, the formula |x|_𝔭 = exp(−ord_𝔭(x)·step_𝔭), the value group, integrality and the scaling of order and step under restriction are planned here.

API:

- |·|_w is an absolute value on F, nonarchimedean at every prime (Tau Ceti `NumberField.FinitePlace.isNonarchimedean_toPlace`).
- The formula at a prime: |x|_𝔭 = exp(−ord_𝔭(x)·step_𝔭) = p^(−ord_𝔭(x)/e(𝔭 | p)) for x ≠ 0, and |0|_𝔭 = 0. Indeed Mathlib's finite place of 𝔭 takes x ≠ 0 to N(𝔭)^(−ord_𝔭(x)) (Mathlib `NumberField.FinitePlace.mk_apply`, `NumberField.FinitePlace.norm_embedding`), N(𝔭) = p^(f(𝔭 | p)) (Mathlib `Ideal.natAbs_pow_inertiaDeg`), and |x|_𝔭 is its root of order e(𝔭 | p)·f(𝔭 | p) (Tau Ceti `NumberField.FinitePlace.relativeAbsValue_apply`, `NumberField.FinitePlace.localDegree_def`), the ramification index and residue degree over 𝓞_ℚ being those over ℤ (Mathlib `Rat.ringOfIntegersEquiv`).
- At a prime 𝔭, |·|_𝔭 is Mathlib's `IsDedekindDomain.HeightOneSpectrum.adicAbv` of 𝔭 with base exp(step_𝔭) = p^(1/e(𝔭 | p)), which is greater than 1.
- At a prime the nonzero values form the group exp(step_𝔭·ℤ): for x ≠ 0, |x|_𝔭 ≤ exp(step_𝔭) if and only if ord_𝔭(x) ≥ −1, and |x|_𝔭 < 1 implies |x|_𝔭 ≤ exp(−step_𝔭). An integer n has |n|_𝔭 ≤ 1, with equality if and only if p ∤ n.
- x ∈ F is an algebraic integer if and only if |x|_𝔭 ≤ 1 at every prime 𝔭: |x|_𝔭 ≤ 1 exactly when its power N(𝔭)^(−ord_𝔭(x)) is, and that is Tau Ceti's `TauCeti.GlobalNumberFields.forall_normalizedAbsValue_inl_le_one_iff`, which rests on Mathlib's `IsDedekindDomain.HeightOneSpectrum.mem_integers_of_valuation_le_one`.
- Comparison with the normalisation of the product formula: at a prime of residue degree f(𝔭 | p), |x|_𝔭^(e(𝔭 | p)·f(𝔭 | p)) is Mathlib's finite place of 𝔭 (Tau Ceti `NumberField.FinitePlace.relativeAbsValue_pow_localDegree`), that is Mathlib's `NumberField.HeightOneSpectrum.adicAbv`, N(𝔭)^(−ord_𝔭(x)), which is Tau Ceti's `TauCeti.GlobalNumberFields.normalizedAbsValue` at 𝔭; at an infinite place w, `TauCeti.GlobalNumberFields.normalizedAbsValue` is |x|_w^(mult w).
- Restriction: let k ⊆ F be number fields, w a place of F and q the place of k below it (the restriction of an infinite place, or 𝔭 ∩ 𝓞_k). Then |x|_w = |x|_q for x ∈ k. At primes, the restriction of |·|_w to k is a place of k in Tau Ceti's sense (`AbsoluteValue.Place.under` of `NumberField.FinitePlace.toPlace`); it is equivalent to Mathlib's finite place of q, because Mathlib's finite place of w restricts on k to a positive power of that of q (Tau Ceti `NumberField.FinitePlace.apply_algebraMap`), hence to |·|_q (Tau Ceti `NumberField.FinitePlace.isEquiv_toPlace`), and two equivalent places are equal (Tau Ceti `AbsoluteValue.Place.eq_of_isEquiv`). Moreover ord_w(x) = e(w | q)·ord_q(x), because at primes the valuation of w restricts on k to the e(w | q)-th power of that of q (Mathlib `IsDedekindDomain.HeightOneSpectrum.valuation_liesOver`, with Tau Ceti `Valuation.ord_def` and Mathlib `WithZero.log_pow`); and step_q = e(w | q)·step_w, as ramification indices multiply in towers (Mathlib `Ideal.ramificationIdx_tower`).
- On ℚ, the absolute value |r|_p at the place of the prime p is Mathlib's `padicNorm` of r at p (Tau Ceti `NumberField.FinitePlace.relativeAbsValue_algebraMap` and `NumberField.FinitePlace.apply_eq_padicNorm`), and the infinite place gives the ordinary absolute value. So on every F, |·|_𝔭 restricts on ℚ to the p-adic absolute value (Tau Ceti `NumberField.FinitePlace.isStandard_under_relativeAbsValue`): it is the place `NumberField.FinitePlace.toPlace` of 𝔭 in Tau Ceti's type `AbsoluteValue.Place` of ℚ-normalised absolute values.

(LSABC26: Definitions/NumberField/Place.lean, NumberField.Place; Lib/NumberField/Place/Basic.lean, NumberField.Place.abs, NumberField.Place.valueGroupStep, NumberField.Place.abs_algebraMap, NumberField.Place.isIntegral_iff_abs_finite_le_one; Lib/NumberField/Place/TorusLocalHeight.lean, NumberField.Place.ord.)

Lean: `placeOrd`, `placeStep` and `placeAbs`, on Tau Ceti's `TauCeti.GlobalNumberFields.Place`; at a prime, `placeOrd` is Tau Ceti's `Valuation.ord` of the valuation at the prime and `placeAbs` is Tau Ceti's `NumberField.FinitePlace.relativeAbsValue` over ℚ.

*Needs:* Mathlib `IsDedekindDomain.HeightOneSpectrum`, `IsDedekindDomain.HeightOneSpectrum.valuation`, `IsDedekindDomain.HeightOneSpectrum.valuation_liesOver`, `WithZero.log`, `WithZero.log_pow`, `ringChar`, `Ideal.ramificationIdx`, `Ideal.inertiaDeg`, `Ideal.natAbs_pow_inertiaDeg`, `Rat.ringOfIntegersEquiv`, `IsDedekindDomain.HeightOneSpectrum.adicAbv`, `IsDedekindDomain.HeightOneSpectrum.mem_integers_of_valuation_le_one`, `NumberField.HeightOneSpectrum.adicAbv`, `NumberField.FinitePlace.mk`, `NumberField.FinitePlace.mk_apply`, `NumberField.FinitePlace.norm_embedding`, `NumberField.InfinitePlace`, `Ideal.ramificationIdx_tower`, `padicNorm`; Tau Ceti `TauCeti.GlobalNumberFields.Place`, `Valuation.ord`, `Valuation.ord_def`, `Valuation.ord_zero`, `TauCeti.GlobalNumberFields.normalizedAbsValue`, `TauCeti.GlobalNumberFields.forall_normalizedAbsValue_inl_le_one_iff`, `NumberField.FinitePlace.relativeAbsValue`, `NumberField.FinitePlace.relativeAbsValue_apply`, `NumberField.FinitePlace.relativeAbsValue_pow_localDegree`, `NumberField.FinitePlace.relativeAbsValue_algebraMap`, `NumberField.FinitePlace.localDegree`, `NumberField.FinitePlace.localDegree_def`, `NumberField.FinitePlace.apply_algebraMap`, `NumberField.FinitePlace.toPlace`, `NumberField.FinitePlace.isStandard_under_relativeAbsValue`, `NumberField.FinitePlace.isEquiv_toPlace`, `NumberField.FinitePlace.isNonarchimedean_toPlace`, `NumberField.FinitePlace.apply_eq_padicNorm`, `AbsoluteValue.Place`, `AbsoluteValue.Place.under`, `AbsoluteValue.Place.eq_of_isEquiv`.

**Checks.**

- In ℚ(i), the prime 𝔭 = (1 + i) above 2 has e(𝔭 | 2) = 2, f(𝔭 | 2) = 1 and step (log 2)/2. Mathlib's finite place of 𝔭 gives 1 + i the value N(𝔭)^(−1) = 1/2 and 2 the value N(𝔭)^(−2) = 1/4; their square roots are |1 + i|_𝔭 = 2^(−1/2) = exp(−(log 2)/2) and |2|_𝔭 = 1/2 = |2|_2. The product-formula normalisation, 1/4 at 2, does not restrict to |·|_2: this tells the two normalisations apart.
- In ℚ(i), the prime 3 is inert: e = 1 and f = 2, so N((3)) = 9. Mathlib's finite place gives 3 the value 1/9, and the root of order e·f = 2 gives |3|_(3) = 1/3 = exp(−log 3) = |3|_3, as the formula says. A root of order e alone would leave 1/9.
- On ℚ, |12|_2 = 1/4, |12|_3 = 1/3, |12|_p = 1 for p ≥ 5 and |12|_∞ = 12, whose product is 1.

### 2.2 (b) Sizes and relations of size g

Let g ∈ ℕ. An integer polynomial, in any set of variables, *has size g* when two bounds hold together: its total degree is at most g, and Σ abs(c) ≤ 2^g, the sum running over its coefficients c. Size is a bound and not an exact value, so a polynomial of size g has size g′ for every g′ ≥ g. For a subset S of a commutative ring R, an element of R *has size g over S* when it equals P(s₁, …, s_k) for some integer polynomial P of size g and some elements s₁, …, s_k of S; equivalently, it can be written ε₁·m₁ + … + ε_N·m_N with N ≤ 2^g, signs ε_i ∈ {1, −1} and each m_i a product of at most g members of S, repetitions allowed and the empty product being 1. For S ⊆ F and y ∈ F^ι, a *relation of size g over S* of y is a polynomial in F[X_l : l ∈ ι] that has size g over the set of the constants of S and the variables X_l, and vanishes at y. For S = ∅ these are the integer polynomials of size g that vanish at y. The point y *has a relation of size g over S* if it has a nonzero one.

API:

- Size is monotone: when g ≤ g′ and S ⊆ S′, the elements of size g over S are among those of size g′ over S′, and the relations of size g over S among the relations of size g′ over S′.
- The elements of size g over ∅ are the integers n with abs(n) ≤ 2^g. For g ≥ 1 the members of S have size g over S. If a and b have sizes g and g′ over S, then a·b has size g + g′ and a + b has size max(g, g′) + 1 over S.
- A ring homomorphism φ maps the elements of size g over S onto those of size g over φ(S).
- In the polynomial ring, the elements of size g over the set of variables are exactly the integer polynomials of size g; renaming variables (substituting variables for variables, not necessarily injectively) keeps size g.
- Over a finite set of variables, the integer polynomials of size g form a finite set.

(LSABC26: Definitions/Size/Polynomial.lean, Size.PolySizeLE; Lib/Elimination/Ball.lean, Size.smallPolyValues, Size.smallPolysOver, Size.HasSmallRelation, Size.mem_smallPolyValues_range; Lib/Elimination/Polynomial/Combination.lean.)

Route. The two descriptions agree: expanding P(s) gives abs(c) copies of ±s^m for each coefficient c of a monomial m, and conversely a signed sum is the value of the integer polynomial obtained by collecting terms, whose coefficients have absolute values adding up to at most the number of terms. The rules follow from the triangle inequality for the sum of the absolute values of coefficients, its multiplicativity bound under products, and additivity of degrees.

Lean: `HasSizeOver`, for any commutative ring, with the polynomial taken in variables indexed by the members of S (which loses nothing, by the renaming rule of the API), and `IsRelationOfSize`.

*Needs:* Mathlib `MvPolynomial`, `MvPolynomial.totalDegree`, `MvPolynomial.aeval`.

**Checks.**

- 2X² + 2X + 2 has size 3 and not size 2, as its coefficients add up to 6 > 4. Bounding the largest coefficient by 2^g instead would give it size 2.
- X − 12 has size 4 and not size 3 (13 > 8); X² − 2, of which √2 is a root, has size 2.
- 3a² − b has size 2 over {a, b}.

### 2.3 (c) Tangent spaces to relations of size g

For y ∈ F^ι, S ⊆ F and g ∈ ℕ, let 𝒯_g(y; S) be the set of u ∈ F^ι with Σ_l u_l·(∂P/∂X_l)(y) = 0 for every relation P of size g over S of y (Mathlib `MvPolynomial.pderiv`), and 𝒯_g(y) = 𝒯_g(y; ∅). It is an F-subspace of F^ι, namely the Zariski tangent space at y of the variety cut out by these relations.

Prove:

- (i) 𝒯_(g′)(y; S′) ⊆ 𝒯_g(y; S) for g ≤ g′ and S ⊆ S′.
- (ii) If g ≥ 1, then u_l = 0 for every u ∈ 𝒯_g(y; S) and every l with y_l = 0 or y_l ∈ S.
- (iii) 𝒯_g(y; S) = F^ι whenever y has no nonzero relation of size g over S.
- (iv) Differences. If x ∈ F^ι has coordinates with x_d = x_a − x_b and g ≥ 2, then u_d = u_a − u_b for every u ∈ 𝒯_g(x).
- (v) Coordinates at rest become constants. Let x ∈ F^ι, φ : ι′ → ι and c : α → ι be maps, S ⊆ {x_(c(a)) : a ∈ α} and g ≤ g′. If u ∈ 𝒯_(g′)(x) has u_(c(a)) = 0 for every a, then u∘φ ∈ 𝒯_g(x∘φ; S).

(LSABC26: Lib/Elimination/Derivation/Tangent.lean, Size.relationTangentSpace, Size.relationTangentSpace_anti, Size.apply_eq_zero_of_eq_zero, Size.relationTangentSpace_eq_top, Size.pointsAndDifferences, Size.eq_pointsAndDifferences; Lib/Polynomial/Derivative/Jacobian.lean, MvPolynomial.zariskiTangentSpace.)

Route.

- (i) There are more relations for larger g and S (2.2).
- (ii) For g ≥ 1, X_l and X_l − c with c ∈ S have size 1 over S, and they vanish at y when y_l = 0 or y_l = c; the derivative of each along u is u_l.
- (iii) The zero polynomial imposes no condition.
- (iv) X_d − X_a + X_b has size 2 (degree 1, coefficients adding up to 3 ≤ 4) and vanishes at x; its derivative along u is u_d − u_a + u_b.
- (v) A relation P of size g over S of x∘φ is the value of an integer polynomial Q of size g at constants s ∈ S and variables X_k (k ∈ ι′). Replace each constant s, which is a coordinate x_(c(a)), by the variable X_(c(a)), and each X_k by X_(φ(k)). The result P′ has size g ≤ g′ (2.2, renaming variables) and P′(x) = P(x∘φ) = 0. By the chain rule the derivative of P′ along u at x is Σ_k u_(φ(k))·(∂P/∂X_k)(x∘φ) plus terms carrying a factor u_(c(a)) = 0, and it vanishes as u ∈ 𝒯_(g′)(x).

Lean: `tangentSpaceOfRelations`.

*Needs:* §2.2; Mathlib `MvPolynomial.pderiv`.

**Checks.**

- The point 12 of ℚ¹ has no nonzero relation of size at most 3: a nonzero integer polynomial with root 12 is X^i·(X − 12)·q with q ∈ ℤ[X] and q(0) ≠ 0, whose lowest coefficient −12·q(0) already exceeds 2³ in absolute value. So 𝒯_g(12) = ℚ for g ≤ 3, while X − 12 has size 4 and 𝒯_g(12) = 0 for g ≥ 4.
- At y = (12, 144) ∈ ℚ²: 𝒯₁(y) = ℚ²; for g = 2 and g = 3, 𝒯_g(y) is the line spanned by (1, 24); for g ≥ 4 it is 0. For g ≤ 3 every relation is a multiple of X₂ − X₁², because P(X₁, X₁²) is an integer polynomial whose coefficients add up to at most 8 and which vanishes at 12. The direction (1, 24) = (1, 2·12) fixes the convention: the derivative of X₂ − X₁² along u is −24·u₁ + u₂.

### 2.4 (d) Relations of bounded degree and height

A point t ∈ F^τ *has a relation of degree κ and height H* (κ ∈ ℕ, H real) if some nonzero polynomial in F[X_s : s ∈ τ] of total degree at most κ, all of whose coefficients have height at most H, vanishes at t.

API:

- A relation of degree κ and height H is one of degree κ′ and height H′ for κ ≤ κ′ and H ≤ H′.
- If t∘φ has a relation of degree κ and height H for an injective map φ : τ′ → τ, then so does t: substituting X_(φ(s′)) for X_(s′) keeps the polynomial nonzero, its degree and its coefficients.
- The empty tuple has no relation, and no tuple has a relation of negative height, since heights are at least 0.

(LSABC26: Lib/Height/Hypersurface.lean, NumberField.HasBoundedHeightRelation and NumberField.HasBoundedHeightRelation.mono.)

Lean: `HasRelationOfDegreeHeight`.

*Needs:* Mathlib `NumberField.absLogHeight₁`, `MvPolynomial.totalDegree`; Tau Ceti `NumberField.zero_le_absLogHeight₁`.

**Checks.**

- (t, t²) has the relation X₂ − X₁² of degree 2 and height 0, for every t ∈ F.
- 12 ∈ ℚ¹ has the relation X/4 − 3 of degree 1 and height log 4, whose coefficients have heights log 4 and log 3.

### 2.5 (e) The log tangent norm and its lattice

For x ∈ F^ι and a place w, write o_l = ord_w(x_l), an integer read in F. For ξ ∈ F^ι, let N_(x,w)(ξ) be the largest of the numbers

- exp(−s_l)·|ξ_l|_w for l ∈ ι, where s_l = step_w if |o_l|_w = 1 and s_l = 0 otherwise, and
- |o_m·ξ_l − o_l·ξ_m|_w for l, m ∈ ι,

with N_(x,w)(ξ) = 0 when ι is empty. At an infinite place, and at a prime where no x_l has a zero or a pole, it is max_l |ξ_l|_w. Let Λ_x be the set of ξ with N_(x,𝔭)(ξ) ≤ 1 at every prime 𝔭: the lattice of the log tangent norm.

Prove:

- (i) Simple poles. For ρ ≥ 0, N_(x,w)(ξ) ≤ ρ if and only if some c ∈ F has |c|_w ≤ exp(step_w)·ρ and |ξ_l − c·o_l|_w ≤ ρ for every l. So at a prime, ξ differs from an integral vector by c·o, where o is the vector of orders of x and c has a pole of order at most one.
- (ii) N_(x,w) is a norm on F^ι: it vanishes only at 0, N_(x,w)(a·ξ) = |a|_w·N_(x,w)(ξ), and N_(x,w)(ξ + ξ′) is at most the maximum of the two norms at a prime and at most their sum at an infinite place.
- (iii) Λ_x is an additive subgroup of F^ι containing 𝓞_F^ι. For ξ ∈ Λ_x and every l and 𝔭, |ξ_l|_𝔭 ≤ exp(step_𝔭), and |ξ_l|_𝔭 ≤ 1 unless o_l is a nonzero 𝔭-adic unit.
- (iv) Forgetting coordinates does not raise the norm: N_(x∘φ,w)(ξ∘φ) ≤ N_(x,w)(ξ) for every map φ : ι′ → ι. So ξ ∈ Λ_x implies ξ∘φ ∈ Λ_(x∘φ).
- (v) Over ℚ, for one coordinate x ∈ ℚ, Λ_x = (1/r)·ℤ, with r the product of those primes p for which ord_p(x) is nonzero and prime to p.

(LSABC26: New/Vojta/TangentVectors/Defs.lean, LogTangent.logTangentNorm, LogTangent.logTangentNorm_le_iff, LogTangent.logTangentNorm_comp_le; Lib/NumberField/Adelic/Norm.lean, NumberField.AdelicNorm and NumberField.AdelicNorm.localNorm; Lib/NumberField/Adelic/Duality.lean, NumberField.AdelicNorm.lattice.)

Route.

- (i) Suppose c exists. At a prime, |o_l|_w ≤ 1, and the ultrametric inequality gives |o_m·ξ_l − o_l·ξ_m|_w = |o_m·(ξ_l − c·o_l) − o_l·(ξ_m − c·o_m)|_w ≤ ρ and |ξ_l|_w ≤ max(ρ, |c|_w·|o_l|_w); this is at most exp(step_w)·ρ, and at most ρ when |o_l|_w < 1, as then |o_l|_w ≤ exp(−step_w) (2.1). At an infinite place o = 0 and step_w = 0. Conversely take c = 0 if no |o_l|_w equals 1, and c = ξ_(l₀)/o_(l₀) if |o_(l₀)|_w = 1; then |c|_w ≤ exp(step_w)·ρ and |ξ_l − c·o_l|_w = |o_(l₀)·ξ_l − o_l·ξ_(l₀)|_w ≤ ρ.
- (ii) N_(x,w) is the maximum of the absolute values of finitely many linear forms, each multiplied by a positive factor, and the coordinates are among the forms.
- (iii) At each prime the condition is a family of ultrametric bounds on linear forms, satisfied by integral vectors since the o_l are integers. The bounds on ξ_l are (i) with ρ = 1 and the definition of s_l.
- (iv) The c of (i) for ξ serves for ξ∘φ.
- (v) With one coordinate the minors vanish, and the condition at p is |ξ|_p ≤ p when ord_p(x) is nonzero and prime to p, and |ξ|_p ≤ 1 otherwise.

Lean: `logTangentNorm`; the lattice Λ_x is the set of ξ whose `logTangentNorm` at every prime is at most 1.

*Needs:* §2.1; Mathlib `IsNonarchimedean`.

**Checks.**

- At x = (3, 9) ∈ ℚ² and the prime 3, o = (1, 2) consists of 3-adic units. The vector ξ = (1/3, 2/3) = (1/3)·o has norm 1, but ξ = (1/3, 0) has norm 3, because of the minor 2·(1/3) − 1·0. A norm allowing an independent simple pole in each coordinate would give both norm 1.
- At x = (2, 4) and the prime 2, o = (1, 2) and only o₁ is a 2-adic unit, so the condition at 2 is ξ₁ ∈ (1/2)·ℤ₂ and ξ₂ ∈ ℤ₂.
- Λ_12 = (1/3)·ℤ: ord₂(12) = 2 is divisible by 2 and ord₃(12) = 1 is prime to 3.

### 2.6 (f) Short vectors and short families

Let x ∈ F^ι. A vector u ∈ F^ι is *short of log length t* at x (t real) if N_(x,𝔭)(u/x) ≤ 1 at every prime 𝔭 and N_(x,w)(u/x) ≤ e^t at every infinite place w. For a subspace T of F^ι and a finite set τ, T *has a short family at x indexed by τ of total length ℓ* if there are u_t ∈ T and reals ℓ_t (t ∈ τ; they may be negative) such that each u_t is short of log length ℓ_t at x, the quotients u_t/x are linearly independent over F, and Σ_t ℓ_t ≤ ℓ.

API:

- A vector short of log length t is short of log length t′ for t ≤ t′, and its quotient by x lies in Λ_x.
- A short family indexed by τ of total length ℓ is one of total length ℓ′ ≥ ℓ, and one in every subspace containing T. Its members u_t are linearly independent, so #τ ≤ dim T. T has a short family indexed by the empty set of total length ℓ if and only if ℓ ≥ 0.
- Over ℚ, u is short of log length t at x if and only if u/x ∈ Λ_x and abs(u_l) ≤ e^t·abs(x_l) for every l with x_l ≠ 0.

(LSABC26: New/Vojta/TangentVectors/Defs.lean, LogTangent.IsShort, LogTangent.HasShortFamily, LogTangent.HasShortFamily.mono; Lib/NumberField/Adelic/Norm.lean, NumberField.AdelicNorm.IsShort.)

Lean: `IsShortAt` and `HasShortFamily`.

*Needs:* §2.5; Mathlib `LinearIndependent`.

**Checks.**

- If no coordinate of x vanishes, the vectors x_l·b_l, with (b_l) the standard basis of F^ι, form a short family of F^ι indexed by ι, of total length 0: each quotient is the basis vector b_l, of norm at most 1 at every prime and 1 at infinity.
- At x = 12 ∈ ℚ¹ with T = 𝒯₃(12) = ℚ, the vector u = 4 is short of log length −log 3 (u/x = 1/3 ∈ Λ_12), and T has a short family indexed by one point of total length ℓ if and only if ℓ ≥ −log 3. Negative lengths occur.

### 2.7 (g) Slow log tangent vectors and rigid points

Let F = ℚ, y ∈ ℚ^ι, C ⊆ ℚ, g ∈ ℕ and η ∈ ℝ^ι. A vector v ∈ ℚ^ι is a *slow log tangent vector for (g, C, η) at y* if v ∈ 𝒯_g(y; C), v/y ∈ Λ_y and abs(v_l) ≤ e^(−η_l)·abs(y_l) for every l. For a real H, the set R(g, C, η, H) of *rigid points* consists of the y ∈ ℚ^ι such that every member of C is a coordinate of y, h(y_l) ≤ H for every l, and 0 is the only slow log tangent vector for (g, C, η) at y. For a real L, a point y is *(η, L)-close to* a point z if e^(η_l + L)·abs(y_l − z_l) ≤ abs(y_l) for every l; the condition measures the difference against y, so it is not symmetric.

Prove:

- (i) A slow vector for η is slow for every η′ ≤ η. R(g, C, η, H) ⊆ R(g′, C, η′, H′) for g ≤ g′, η ≤ η′ (coordinatewise) and H ≤ H′.
- (ii) Short vectors are slow. If g ≥ 1 and u ∈ 𝒯_g(y; C) is short of log length L at y, then u is a slow log tangent vector for (g, C, (−L)_l) at y.
- (iii) Restriction. Let v be a slow log tangent vector for (g′, ∅, η) at y with v_(c(a)) = 0 for a map c : α → ι, let g ≤ g′ and C ⊆ {y_(c(a)) : a ∈ α}. Then for every map φ : ι′ → ι, v∘φ is a slow log tangent vector for (g, C, η∘φ) at y∘φ.

(LSABC26: New/Corollaries/FieldCount/RigidPoints.lean, FieldCount.IsSlowLogTangent, FieldCount.rigidPoints, FieldCount.rigidPoints_mono, LogTangent.IsShort.isSlowLogTangent, FieldCount.IsSlowLogTangent.comp.)

Route.

- (i) The box grows as η decreases; 𝒯_(g′) ⊆ 𝒯_g (2.3(i)), so a slow vector for g′ is slow for g, and a point rigid for g is rigid for g′.
- (ii) u/y ∈ Λ_y by 2.6. Where y_l ≠ 0 the bound at infinity gives abs(u_l) ≤ e^L·abs(y_l); where y_l = 0, u_l = 0 by 2.3(ii).
- (iii) Tangency is 2.3(v), the lattice condition is 2.5(iv) applied to v/y, since (v/y)∘φ = (v∘φ)/(y∘φ), and the box is read coordinatewise.

Lean: `IsSlowVector` and `rigidPoints`.

*Needs:* §§2.3, 2.5 and 2.6; Mathlib `NumberField.absLogHeight₁`.

**Checks.**

- y = 12 ∈ ℚ¹, C = ∅ and H ≥ log 12. For g ≤ 3, 𝒯_g(12) = ℚ and Λ_12 = (1/3)·ℤ, so v is slow for (g, ∅, η) exactly when v ∈ 4ℤ and abs(v) ≤ 12·e^(−η): 12 is rigid exactly when e^η > 3. For g ≥ 4, 𝒯_g(12) = 0 and 12 is rigid for every η.
- y = 0 ∈ ℚ¹ lies in R(g, ∅, η, H) for every g, every η and every H ≥ 0: the box abs(v) ≤ e^(−η)·0 forces v = 0.
- For ι empty, R(g, ∅, η, H) has the one element () for every H, and R(g, C, η, H) is empty for C ≠ ∅.

### 2.8 (h) The sequence σ_X

For X, s ∈ ℕ put σ_X(s) = (X + 2)^(2^(s(s+1))). Prove:

- (i) σ_X(0) = X + 2, and σ_X(s) ≥ 2.
- (ii) σ_X(s + 1) = σ_X(s)^(2^(2s+2)), so σ_X(s + k) ≥ σ_X(s)^(2^k) ≥ σ_X(s) + k.
- (iii) For X ≥ 2, σ_X(s) ≤ X^(2^((s+1)²)).
- (iv) For k, x ∈ ℕ with x ≤ 2^(σ_X(s)), x·T_(k+1)(σ_X(s)) ≤ T_(k+1)(σ_X(s + 1)).
- (v) For k, y, t ∈ ℕ, 2^t·T_(k+1)(y) ≤ T_(k+1)(y + t).

Item (v) is a fact about towers alone, which belongs beside Tau Ceti's `Nat.tower`.

(LSABC26: Lib/Growth/Scale.lean, GrowthScale.slowest and GrowthScale.polySameDim, σ_X being slowest.polySameDim X; Lib/Growth/Ackermann.lean, Growth.two_pow_mul_tower_le.)

Route.

- (ii) (s+1)(s+2) − s(s+1) = 2s + 2, and a^(2^k) ≥ a + k for a ≥ 2.
- (iii) X + 2 ≤ X² for X ≥ 2, and s(s+1) + 1 ≤ (s+1)².
- (v) First T_j(y + t) ≥ T_j(y) + t for every j, by induction on j, since 2^t·a ≥ a + t for a ≥ 1. Then 2^t·T_(k+1)(y) = 2^(T_k(y) + t) ≤ 2^(T_k(y+t)) = T_(k+1)(y + t).
- (iv) By (v) with y = t = σ_X(s), x·T_(k+1)(σ_X(s)) ≤ T_(k+1)(2σ_X(s)), and 2σ_X(s) ≤ σ_X(s)² ≤ σ_X(s + 1); the tower is monotone (Tau Ceti `Nat.monotone_tower`).

*Needs:* Tau Ceti `Nat.tower`, `Nat.tower_succ`, `Nat.monotone_tower`.

**Checks.**

- σ₀(0) = 2, σ₀(1) = 2⁴ = 16 and σ₀(2) = 2^64; σ_X(1) = (X + 2)⁴.
- (iii) needs X ≥ 2: σ₁(0) = 3 exceeds 1^2 = 1.
- (v) is an equality for k = 0, and for k = 1, y = 0, t = 1 it reads 2·2 ≤ T₂(1) = 4.

### 2.9 Growth scales

A *growth scale* is a pair of sequences of naturals dim and σ with 2 ≤ dim(s) ≤ σ(s), 2·dim(s) ≤ dim(s + 1) and σ(s)^(dim(s)) ≤ σ(s + 1) for every s. Write σ for the scale and σ(s) for its size at the level s. Prove:

- (i) σ(s) ≥ 2, σ(s)² ≤ σ(s + 1) and 2σ(s) ≤ σ(s + 1).
- (ii) σ(s + k) ≥ σ(s)^(2^k) ≥ σ(s) + k, so σ is strictly increasing; and dim(s) ≥ 2^(s+1).
- (iii) The tower step. For k, x ∈ ℕ with x ≤ 2^(σ(s)), x·T_(k+1)(σ(s)) ≤ T_(k+1)(σ(s + 1)).
- (iv) For every X ∈ ℕ, the sequences dim(s) = 2^(s+1) and σ_X form a growth scale.

(LSABC26: Lib/Growth/Scale.lean, GrowthScale, GrowthScale.two_le, GrowthScale.mul_self_le, GrowthScale.strictMono, GrowthScale.two_pow_le_dim; Lib/Growth/Ackermann.lean, GrowthScale.mul_tower_le.)

Route.

- (i) σ(s) ≥ dim(s) ≥ 2, and σ(s)² ≤ σ(s)^(dim(s)) ≤ σ(s + 1); 2σ(s) ≤ σ(s)².
- (ii) Iterate (i), and dim(s) ≥ 2^s·dim(0) ≥ 2^(s+1).
- (iii) As in 2.8(iv), from 2.8(v) and 2σ(s) ≤ σ(s + 1).
- (iv) 2^(s+1) ≤ (X + 2)^(2^(s(s+1))), doubling is equality, and σ_X(s)^(2^(s+1)) = (X + 2)^(2^(s(s+1) + s + 1)) ≤ σ_X(s + 1) since s(s+1) + s + 1 ≤ (s+1)(s+2).

Lean: `GrowthScale`, whose fields are the sequences `GrowthScale.dimension` (dim) and `GrowthScale.size` (σ) and the four inequalities `GrowthScale.two_le_dimension`, `GrowthScale.dimension_le_size`, `GrowthScale.two_mul_dimension_le` and `GrowthScale.size_pow_dimension_le`.

*Needs:* §2.8.

**Checks.**

- The numbers used by the routes of Layers 5 and 6 hold in every scale: (8σ(s))^20·(σ(s) + 1) ≤ σ(s)^82 ≤ σ(s)^256 ≤ σ(s + 8), and 3σ(s)² ≤ σ(s)⁴ ≤ σ(s + 2).
- The sequence s ↦ 2^(s+1) is the size of no growth scale: its square at s = 1 is 16 > 8.
- For σ = σ_X the tower step (iii) is 2.8(iv).

### Examples

- At y = (12, 144) and g ∈ {2, 3}, every slow vector for (g, ∅, η) at y is a multiple v = q·(1, 24) (2.3), with v/y = (q/12, q/6). The orders are o = (2, 4) at 2, neither a 2-adic unit, and o = (1, 2) at 3, both 3-adic units, so Λ_y is cut out at 2 by ξ₁, ξ₂ ∈ ℤ₂ and at 3 by 3ξ₁ ∈ ℤ₃ and 2ξ₁ − ξ₂ ∈ ℤ₃. Hence v/y ∈ Λ_y exactly when q ∈ 4ℤ, and the box asks abs(q) ≤ 12·e^(−η₁) and abs(q) ≤ 6·e^(−η₂). So for H ≥ log 144, y ∈ R(g, ∅, η, H) exactly when min(12·e^(−η₁), 6·e^(−η₂)) < 4.

### Dependencies

2.1 needs Mathlib and Tau Ceti; 2.2 needs Mathlib; 2.3 needs §2.2; 2.4 needs Mathlib and Tau Ceti; 2.5 needs §2.1; 2.6 needs §2.5; 2.7 needs §§2.3, 2.5 and 2.6; 2.8 needs Tau Ceti; 2.9 needs §2.8.

## Layer 3: The short-tangent statement

A number field has no nonzero derivations, so the tangent vectors of a point of F^ι are measured instead by the log tangent norm. The statement of this layer says that a point either has chosen coordinates on a hypersurface of small height, or has as many short tangent vectors as chosen coordinates. It is stated as a proposition.

### 3.1 The short-tangent statement 𝒮

Define 𝒮 to be the following proposition. For every number field F, all finite sets ι and τ, every x ∈ F^ι, every injective map j : τ → ι, all naturals g, r, B, Q and κ, all reals λ ≥ 0 and ℓ, and every set C of algebraic integers of F whose houses are at most e^λ (Mathlib `NumberField.house`), if

1. #ι ≤ B,
2. h(x_l) ≤ B·ℓ for every l,
3. 0 < g ≤ 2^(2^r),
4. κ ≥ 2^(2^((8B)^20·(r+1))),
5. Q ≥ 2, and
6. Q^κ·(λ + (1 + log [F:ℚ])^κ + log abs(disc F)/[F:ℚ]) ≤ B·ℓ,

then (i) the point (x_(j(t)))_(t∈τ) has a relation of degree κ and height ℓ/Q (2.4), or (ii) 𝒯_g(x; C) has a short family at x indexed by τ of total length ℓ (2.6).

The source development proves 𝒮 for every number field by its Witt-vanishing argument; its statement carries in addition a class hypothesis on F for which it supplies an instance for every number field, so 𝒮 is its theorem (LSABC26: New/Vojta/TangentVectors/Main.lean, LogTangent.hasBoundedHeightRelation_or_hasShortFamily, with the standing hypotheses of that file; New/WittVanishing/Range.lean, WittVanishing.HasSmallInterpolants and its instance; the bracket of 6 is λ plus NumberField.degreeDiscrError of Lib/NumberField/Discriminant/Basic.lean). This roadmap plans no proof of 𝒮; the theorems of Layers 5 and 6 assume it.

Prove the following properties of the statement.

- (a) Hypotheses 5 and 6 force B ≥ 1 and ℓ > 0.
- (b) If τ is empty, conclusion (ii) holds whenever ℓ ≥ 0; so 𝒮 restricted to empty τ is a theorem.
- (c) At F = ℚ, C = ∅ and λ = 0 the bracket of 6 equals 1, so 6 reads Q^κ ≤ B·ℓ.
- (d) Conclusion (ii) for (g, C) implies conclusion (ii) for every (g′, C′) with g′ ≤ g and C′ ⊆ C, and conclusion (i) for (κ, ℓ/Q) implies it for every larger degree and height.

Route.

- (a) The bracket is at least 1, since λ ≥ 0, (1 + log [F:ℚ])^κ ≥ 1 and log abs(disc F) ≥ 0 (disc F is a nonzero integer, Mathlib `NumberField.discr_ne_zero`); and Q^κ ≥ 1. So B·ℓ ≥ 1, which forces B ≥ 1, as B is a natural number, and then ℓ > 0.
- (b) The empty family has total length 0.
- (c) [ℚ:ℚ] = 1 and disc ℚ = 1 (Mathlib `Rat.numberField_discr`), and log 1 = 0.
- (d) 2.3(i), 2.6 and 2.4.

Lean: `ShortTangentStatement`.

*Needs:* §§2.3, 2.4 and 2.6; Mathlib `NumberField.house`, `NumberField.discr`, `NumberField.discr_ne_zero`, `Rat.numberField_discr`, `Real.log_one`, `NumberField.absLogHeight₁`.

**Checks.**

- For F = ℚ(i) the bracket of 6 is λ + (1 + log 2)^κ + log 2, the last term being log abs(−4)/2: the discriminant enters through log abs(disc F)/[F:ℚ], the logarithm of the root discriminant, not through log abs(disc F).
- For ι = τ = ∅ hypotheses 1 and 2 hold for every B and ℓ, and the instance of 𝒮 is true: by (a) ℓ > 0, and the empty family gives (ii). For F = ℚ, C = ∅, λ = 0, B = 1 and r = 0, hypothesis 4 asks κ ≥ 2^(2^(8^20)) and hypothesis 6 asks Q^κ ≤ ℓ.

### Examples

- At F = ℚ, x = (2) and τ = ι, alternative (i) holds as soon as ℓ/Q ≥ log 2, through the relation X − 2, whose coefficients have heights 0 and log 2.

### Dependencies

3.1 needs §2.3 for the tangent spaces, §2.4 for relations of bounded height and §2.6 for short families.

## Layer 4: Points on small hypersurfaces and classes of nearly equal numbers

### 4.1 (a) Small hypersurfaces cover no large grid

Let k and κ be naturals, H ≥ 1 a real number and U ⊆ ℚ. If every t ∈ U^k has a relation of degree κ and height H (2.4, F = ℚ), then U is finite, of cardinality at most exp(49·(κ+1)^k·H). For k = 0 the hypothesis fails at the empty tuple, which has no relation (2.4), so the statement holds vacuously; the source assumes k ≠ 0. (LSABC26: Lib/Height/Hypersurface.lean, NumberField.cardLE_of_forall_hasBoundedHeightRelation.)

Route. Let k ≥ 1, the case k = 0 being vacuous.

- A rational number of height at most H is a/b with abs(a) ≤ e^H and 1 ≤ b ≤ e^H (Conventions), so there are at most (2e^H + 1)·e^H ≤ 3e^(2H) of them.
- A polynomial in k variables of total degree at most κ has at most T = (κ+1)^k monomials, so the set S of the nonzero such polynomials over ℚ whose coefficients have height at most H has #S ≤ (3e^(2H))^T elements.
- The product P of the members of S is nonzero, of total degree at most #S·κ, and vanishes on U^k, since each point of U^k is a zero of some member of S.
- If U had a finite subset V with #V > #S·κ, then P would vanish on V^k while its degree in each variable is less than #V, so P = 0 (Mathlib `MvPolynomial.eq_zero_of_eval_zero_at_prod_finset`), which is false. So U has at most #S·κ elements.
- Finally #S·κ ≤ exp(T·(2H + log 3))·κ, and κ < T ≤ e^(T·H) and log 3 < 2H give #S·κ ≤ exp(5·T·H) ≤ exp(49·T·H).

The route is the source's, except that the polynomials are counted directly over ℚ instead of by the source's Northcott bound; this gives the constant 5, and the statement keeps the source's 49, which is what Layer 6 uses.

Lean: `finite_and_ncard_le_of_small_hypersurfaces`.

*Needs:* §2.4; Mathlib `MvPolynomial.eq_zero_of_eval_zero_at_prod_finset`, `Rat.logHeight₁_eq_log_max`; Tau Ceti `NumberField.absLogHeight₁_ratCast`.

**Checks.**

- κ = 0 and k ≥ 1: a relation of degree 0 is a nonzero constant, which vanishes nowhere, so the hypothesis forces U = ∅ (a member u of U would give the tuple (u, …, u) without a relation), in agreement with the bound #S·κ = 0 of the route.
- k = κ = 1: each t ∈ U is a zero of a·X + b with h(a), h(b) ≤ H, so U consists of rationals of height at most 2H, at most 3e^(4H) of them, within exp(98H).
- For k = 0 the hypothesis never holds, whatever U is: the only point of U⁰ is the empty tuple, which has no relation (2.4). So the theorem says nothing at k = 0, and the bound exp(49·H) is not tested there; reading a relation as allowed to be the zero polynomial would make the hypothesis hold for every U and the statement false.
- The hypothesis H ≥ 1 cannot be weakened to H ≥ 0, nor to H > 0. Take k = κ = 1 and 0 ≤ H < log 2: the only nonzero rationals of height at most H are 1 and −1, so U = {0, 1, −1} satisfies the hypothesis through X, X − 1 and X + 1. It has 3 elements, more than exp(98H), which is 1 at H = 0 and e^0.98 ≈ 2.66 at H = 1/100.

### 4.2 (b) Classes of nearly equal real numbers

For reals R ≥ 1 and Y ≥ 1 there is a map f : ℝ → {−1, 0, 1} × ℤ that takes at most 18·Y·R values on the set of r with abs(log r) ≤ Y, and such that f(r) = f(s) implies R·abs(r − s) ≤ abs(r). (LSABC26: Lib/Combinatorics/CardBound.lean, Real.exists_classes_mul_abs_sub_le.)

Route. Put f(r) = (sign r, ⌊2R·log r⌋). For abs(log r) ≤ Y the integer part lies in [−2RY − 1, 2RY], so f takes at most 2·(4RY + 2) + 1 ≤ 13RY ≤ 18RY values there, including (0, 0) at r = 0 (log 0 = 0). If f(r) = f(s) and r ≠ 0, then r and s have the same sign and abs(log abs(r) − log abs(s)) < 1/(2R), so abs(r − s) = abs(abs(r) − abs(s)) ≤ abs(r)·(e^(1/(2R)) − 1) ≤ abs(r)/R, as e^y − 1 ≤ 2y for 0 ≤ y ≤ 1/2 (Mathlib `Real.abs_exp_sub_one_le`). If r = 0, then s = 0.

*Needs:* Mathlib `Real.log`, `Real.log_zero`, `Real.log_abs`, `Real.add_one_le_exp`, `Real.abs_exp_sub_one_le`, `Int.floor`, `SignType.sign`.

**Checks.**

- R = Y = 1: f(r) = (sign r, ⌊2 log r⌋) takes the values (±1, n) with n ∈ {−2, …, 2} and (0, 0) on abs(log r) ≤ 1, eleven in all, within 18. Two numbers in one class differ by less than (e^(1/2) − 1)·abs(r) ≈ 0.65·abs(r).
- The sign is needed: r = 2 and s = −2 have the same integer part ⌊2R·log 2⌋, and R·abs(r − s) = 4R > abs(r).

### Examples

- At R = 4 and Y = 1, the numbers 1 and 1.1 lie in one class (⌊8 log 1.1⌋ = 0 = ⌊8 log 1⌋) and 4·0.1 ≤ 1, while 1 and 1.2 do not (⌊8 log 1.2⌋ = 1).

### Dependencies

4.1 needs §2.4, with Mathlib and Tau Ceti; 4.2 needs Mathlib only.

## Layer 5: Slow vectors that fix chosen coordinates, and close rigid points

Throughout this layer σ is a growth scale (2.9) and s ∈ ℕ. Both theorems assume 𝒮 (3.1), which is applied once, over ℚ, in 5.1.

### 5.1 (a) A slow vector that holds chosen coordinates fixed

Assume 𝒮. Let x ∈ ℚ^ι with #ι ≤ σ(s), let L be a real number with h(x_l) ≤ σ(s)·L for every l, and let κ and Q be naturals with κ ≥ T₂(σ(s+8)), Q ≥ 2 and Q^κ ≤ L. Let j : τ → ι be injective such that (x_(j(t)))_(t∈τ) has no relation of degree κ and height L/Q, and let c : α → ι be a map and b ∈ ℕ with h(x_(c(a))) ≤ b·L for every a and #α·(2b + 1) + 2 < #τ. Then some w ≠ 0 is a slow log tangent vector for (σ(s), ∅, (−L)_l) at x with w_(c(a)) = 0 for every a; in particular abs(w_l) ≤ e^L·abs(x_l) for every l. (LSABC26: New/Corollaries/FieldCount/RigidPoints.lean, FieldCount.exists_isSlowLogTangent_of_not_hasBoundedHeightRelation.)

Route. The steps are the source's: 𝒮 gives a short family, a nonzero combination of its quotients that is small at infinity vanishes at the fixed coordinates, and multiplying it by x gives the tangent vector. The vanishing combination is found here by a direct pigeonhole argument, in place of the source's lemma on short vectors with prescribed zeros for adelic norms.

- Apply 𝒮 with F = ℚ, C = ∅, λ = 0, B = g = r = σ(s), the given κ and Q, and ℓ = L. Hypotheses 1, 2 and 5 are assumptions; 3 holds as σ(s) ≤ 2^(2^(σ(s))); 4 holds as (8σ(s))^20·(σ(s) + 1) ≤ σ(s + 8) (2.9) and the tower is monotone; 6 reads Q^κ ≤ σ(s)·L by 3.1(c), which follows from Q^κ ≤ L. Alternative (i) is excluded, so 𝒯 = 𝒯_(σ(s))(x) has a short family (u_t, ℓ_t)_(t∈τ) at x of total length L.
- Put n = #τ ≥ 3 and ξ_t = u_t/x. Then ξ_t ∈ Λ_x, abs(ξ_(t,l)) ≤ e^(ℓ_t) for every l, and u_t = ξ_t·x coordinatewise, as u_(t,l) = 0 where x_l = 0 (2.3(ii)).
- For a ∈ α, the coordinate ξ ↦ ξ_(c(a)) takes values in (1/q_a)·ℤ on Λ_x, where q_a is the product of the primes p with ord_p(x_(c(a))) ≠ 0 (2.5(iii)). Such primes divide the numerator or the denominator of x_(c(a)), so q_a ≤ e^(2h(x_(c(a)))) ≤ e^(2bL), and q_a = 1 if x_(c(a)) = 0.
- Put θ_t = e^(L − ℓ_t)/n and let M be the set of m ∈ ℤ^τ with 0 ≤ m_t ≤ θ_t/2. Then #M ≥ ∏_t max(1, θ_t/2) ≥ e^(nL − Σ_t ℓ_t)·(2n)^(−n) ≥ e^((n−1)L)·(2n)^(−n).
- For m ∈ M, each q_a·Σ_t m_t·ξ_(t,c(a)) is an integer of absolute value at most q_a·e^L/2. So these #α integers take at most ∏_a 2q_a·e^L ≤ (2e^((2b+1)L))^(#α) values.
- Since n − 1 − #α·(2b+1) ≥ 2 and n·log(4n) ≤ σ(s)·log(4σ(s)) < 2L (L ≥ Q^κ ≥ 2^κ), #M exceeds that number, and two distinct m, m′ ∈ M give the same integers.
- Then v = Σ_t (m_t − m′_t)·ξ_t is nonzero (the ξ_t are independent), lies in Λ_x, has v_(c(a)) = 0, and abs(v_l) ≤ Σ_t (θ_t/2)·e^(ℓ_t) = e^L/2. So w = Σ_t (m_t − m′_t)·u_t = v·x lies in 𝒯, w/x = v, abs(w_l) ≤ e^L·abs(x_l) and w_(c(a)) = 0; and w ≠ 0, since v vanishes where x does.

*Needs:* §§2.3, 2.4, 2.5, 2.6, 2.7, 2.9 and 3.1; Mathlib `Rat.logHeight₁_eq_log_max`; Tau Ceti `NumberField.absLogHeight₁_ratCast`, `Nat.monotone_tower`.

**Checks.**

- With σ = σ_X (2.9(iv)) the theorem asks #ι ≤ (X + 2)^(2^(s(s+1))) and κ ≥ T₂((X + 2)^(2^((s+8)(s+9)))).
- Without fixed coordinates (α empty) the hypothesis on τ is #τ ≥ 3, and the conclusion is a nonzero slow vector for (σ(s), ∅, (−L)_l) at x.
- For x_(c(a)) = 12, 2.5(iii) puts the coordinate ξ_(c(a)) of every ξ ∈ Λ_x in (1/3)·ℤ, since only ord₃(12) is a nonzero unit; the route uses the cruder q_a = 2·3 = 6 ≤ e^(2h(12)) = 144.

### 5.2 (b) Close rigid points lie on small hypersurfaces

Assume 𝒮. Let #ι ≤ σ(s), g ≤ σ(s), C ⊆ ℚ and η ∈ ℝ^ι; let κ and Q be naturals and L a real number with κ ≥ T₂(σ(s+16)), Q ≥ 2 and Q^κ ≤ L; and let k = σ(s+4). Let y_0, …, y_k be points of R(g, C, η, σ(s)·L) such that y_j is (η, L)-close to y_0 for every j: e^(η_l + L)·abs(y_(j,l) − y_(0,l)) ≤ abs(y_(j,l)) for all j and l. Then for every i ∈ ι the point (y_(j,i))_(0≤j≤k) of ℚ^(k+1) has a relation of degree κ and height L/Q. (LSABC26: New/Corollaries/FieldCount/RigidPoints.lean, FieldCount.hasBoundedHeightRelation_of_close.)

Route. The source's.

- Suppose the coordinates number i have no such relation. Let x list the y_(j,l) and all differences y_(j,l) − y_(j′,l′). It has M₀ + M₀² coordinates with M₀ = (k + 1)·#ι ≤ σ(s+4)², so at most σ(s+8), of heights at most (2σ(s) + 1)·L ≤ σ(s+8)·L (Conventions: h(y − z) ≤ h(y) + h(z) + log 2, and L ≥ Q^κ ≥ 2).
- Apply 5.1 at the level s + 8, with the injection sending j to the coordinate (j, i), c sending l to the coordinate (0, l), and b = σ(s): indeed #ι·(2σ(s) + 1) + 2 < k + 1 (2.9). It gives w ≠ 0, slow at x for (σ(s+8), ∅, (−L)), with w_(0,l) = 0 for every l.
- By 2.3(iv), w at the difference of (j, l) and (j′, l′) is v_(j,l) − v_(j′,l′), where v_(j,l) = w_(j,l). As v_(0,l) = 0, the bound of w at the difference of (j, l) and (0, l) gives abs(v_(j,l)) ≤ e^L·abs(y_(j,l) − y_(0,l)) ≤ e^(−η_l)·abs(y_(j,l)).
- Every member of C is a coordinate of y_0, since y_0 is rigid. So 2.7(iii), applied to w with the coordinates (0, l) at rest and the map l ↦ (j, l), makes the vector v_j = (v_(j,l))_l tangent to the relations of size g over C at y_j, with v_j/y_j ∈ Λ_(y_j); with the box just shown, v_j is a slow log tangent vector for (g, C, η) at the rigid point y_j.
- Hence v_j = 0 for every j, so w vanishes at every coordinate: a contradiction.

*Needs:* §§2.3, 2.4, 2.7, 2.9 and 5.1; Mathlib `Height.logHeight₁_sub_le`, `NumberField.totalWeight_eq_finrank`; Tau Ceti `NumberField.absLogHeight₁_ratCast`, `Nat.tower`.

**Checks.**

- With σ = σ_X, k + 1 = σ_X(s+4) + 1 points are compared, and the relation has degree κ ≥ T₂(σ_X(s+16)).
- Closeness is not symmetric: with η = 0 and L = log 2, the point 2 is close to 1, as 2·abs(2 − 1) ≤ 2, but 1 is not close to 2, as 2·abs(1 − 2) > 1. The theorem measures each y_j against y_0.

### Examples

- For ι = {i}, C = ∅ and k + 1 points, all equal to one rigid point y, the hypothesis of 5.2 holds (all differences vanish), and the conclusion holds directly: the point (y, …, y) is a zero of X₀ − X₁, of degree 1 and height 0.

### Dependencies

5.1 needs §3.1 and §§2.3–2.7 and 2.9; 5.2 needs §5.1, §2.3 for differences, §2.4 for relations of bounded degree and height, §2.7 for restriction and §2.9 for the level arithmetic.

## Layer 6: Rigid points are few

Throughout this layer σ is a growth scale (2.9), s ∈ ℕ, #ι ≤ σ(s), g ≤ σ(s), C ⊆ ℚ and η ∈ ℝ^ι. All three theorems assume 𝒮 (3.1).

### 6.1 (a) Close rigid points are few

Assume 𝒮. If L ≥ T₃(σ(s+22)) and U ⊆ R(g, C, η, σ(s)·L) is a set any point of which is (η, L)-close to any other, then U has at most e^(#ι·L) elements. (LSABC26: New/Corollaries/FieldCount/RigidPoints.lean, FieldCount.cardLE_of_close.)

Route. The source's, with its numerical step written out.

- Let k = σ(s+4) as in 5.2, which compares the k + 1 points y_0, …, y_k; let κ = T₂(σ(s+16)) and Q = 49·(κ+1)^(k+1) ≥ 2. As k + 1 ≤ κ, κ ≥ 16 and log₂(κ+1) ≤ κ, log₂(Q^κ) ≤ κ·(6 + (k+1)·log₂(κ+1)) ≤ κ·(6 + κ²) ≤ κ⁴ = T₂(σ(s+16) + 2). So Q^κ ≤ T₃(σ(s+16) + 2) ≤ T₃(σ(s+22)) ≤ L (2.9(ii)), and L/Q ≥ 1.
- For i ∈ ι let U_i be the set of the i-th coordinates of the points of U. Every t ∈ U_i^(k+1) is (y_(j,i))_(0≤j≤k) for points y_j of U, each close to y_0; 5.2 gives t a relation of degree κ and height L/Q, and 4.1, in k + 1 variables, gives U_i at most exp(49·(κ+1)^(k+1)·L/Q) = e^L elements.
- U lies in the product of the U_i.

*Needs:* §§2.7, 2.9, 4.1 and 5.2; Tau Ceti `Nat.monotone_tower`.

**Checks.**

- A single rigid point is a set U of the kind allowed, and e^(#ι·L) ≥ 1.
- With σ = σ_X the threshold is L ≥ T₃((X + 2)^(2^((s+22)(s+23)))).

### 6.2 (b) Rigid points of height at most σ(s)·L

Assume 𝒮. If η_l ≥ 0 for every l and L ≥ T₃(σ(s+22)), then R(g, C, η, σ(s)·L) has at most e^(3·#ι·L)·e^(Σ_l η_l) elements. (LSABC26: New/Corollaries/FieldCount/RigidPoints.lean, FieldCount.cardLE_rigid_of_height_le_mul.)

Route. The source's. For each l take f_l from 4.2 with R = e^(η_l + L) ≥ 1 and Y = σ(s)·L ≥ 1. For y in the set, abs(log abs(y_l)) ≤ h(y_l) ≤ σ(s)·L (for y_l = a/b in lowest terms, log abs(y_l) lies between −log b and log abs(a)). So the class (f_l(y_l))_l takes at most ∏_l 18·σ(s)·L·e^(η_l + L) ≤ ∏_l e^(η_l + 2L) values, since 18σ(s)·L ≤ L²/2 ≤ e^L when L ≥ 36σ(s). The points of one class are close to one another as in 6.1, so each class has at most e^(#ι·L) points, and the product is e^(3·#ι·L)·e^(Σ_l η_l).

*Needs:* §§2.7, 2.9, 4.2 and 6.1; Mathlib `Rat.logHeight₁_eq_log_max`; Tau Ceti `NumberField.absLogHeight₁_ratCast`, `Nat.tower`.

**Checks.**

- For ι empty the bound is 1, and the set is {()} when C = ∅ and empty otherwise (the empty tuple has no coordinates to contain a member of C).
- The classes of 4.2 are taken with Y = σ(s)·L, the height bound, and not with Y = L: a coordinate of height σ(s)·L can have abs(log abs(y_l)) = σ(s)·L, outside the range of the classes for Y = L.

### 6.3 (c) Rigid points are few

Assume 𝒮. If η_l ≥ 0 for every l and H ≥ 0, then R(g, C, η, H) has at most T₄(σ(s+26))·e^(H/σ(s))·e^(Σ_l η_l) elements. So for every ε = 1/σ(s) the number of rigid points of height at most H grows at most like e^(ε·H), with the factor T₄(σ(s+26))·e^(Σ_l η_l) in front, which does not depend on H. (LSABC26: New/Corollaries/FieldCount/RigidPoints.lean, FieldCount.cardLE_rigid.)

Route. The source's, with its numerical steps written out. Let B₀ = 3σ(s)², L₀ = T₃(σ(s+25)) and L = L₀ + H/B₀. Then B₀ ≤ σ(s+3) (2.9), so H ≤ σ(s+3)·L and R(g, C, η, H) ⊆ R(g, C, η, σ(s+3)·L) (2.7(i)). 6.2 at the level s + 3, whose hypotheses hold since σ(s) ≤ σ(s+3) and L ≥ L₀ = T₃(σ((s+3)+22)), bounds this set by e^(3·#ι·L)·e^(Σ_l η_l) ≤ e^(3σ(s)·L)·e^(Σ_l η_l) = e^(3σ(s)·L₀)·e^(H/σ(s))·e^(Σ_l η_l). Finally e^(3σ(s)·L₀) ≤ 2^(6σ(s)·T₃(σ(s+25))) ≤ 2^(T₃(σ(s+26))) = T₄(σ(s+26)), by the tower step 2.9(iii) with x = 6σ(s) ≤ 2^(σ(s+25)).

Lean: `finite_and_ncard_rigidPoints_le`, which takes 𝒮 as the hypothesis `ShortTangentStatement`.

*Needs:* §§2.7, 2.9 and 6.2; Tau Ceti `Nat.tower`, `Nat.monotone_tower`.

**Checks.**

- For σ = σ_X: if #ι ≤ σ_X(s) and g ≤ σ_X(s), then at most T₄(σ_X(s+26))·e^(H/σ_X(s))·e^(Σ_l η_l) points are rigid; this is the form in which the continuation applies the count.
- The hypothesis η ≥ 0 cannot be dropped: y = 0 ∈ ℚ¹ lies in R(g, ∅, η, H) for every η (2.7), and the bound T₄(σ(s+26))·e^(H/σ(s))·e^(η) is less than 1 once η < −log T₄(σ(s+26)) − H/σ(s).
- For ι empty and C = ∅ the set has one element, and the bound is at least T₄(σ(s+26)) ≥ 1.

### Examples

- For ι = {1}, C = ∅, g ≤ 3 and η > log 3, the rational 12 lies in R(g, ∅, (η), H) for every H ≥ log 12 (2.7), and 6.3 counts it among at most T₄(σ(s+26))·e^(H/σ(s))·e^η rigid rationals, for every level s with g ≤ σ(s).

### Dependencies

6.1 needs §§4.1 and 5.2 with §§2.7 and 2.9; 6.2 needs §§4.2 and 6.1 with §§2.7 and 2.9; 6.3 needs §6.2 with §§2.7 and 2.9.

## Downstream consumers

- Its Part II, planned as the continuation of this roadmap, counts the number fields of degree at most d unramified outside m, and deduces from that count bounds for the number of fields of given or bounded discriminant, for the fields satisfying Ind(a), and for the torsion of class groups. It uses the counted objects of Layer 1, the vocabulary of Layer 2 (places, sizes, tangent spaces, the log tangent norm and the sequence σ_X with its items), the statement 𝒮 and the count 6.3 with σ = σ_X.
- A third part, also planned, compares the resulting statements with the counts of number fields and the bounds for class groups already in the library.

## Scope and ownership

This roadmap owns:

- the index of an automorphism on the embeddings of an embedded field and the conditions Ind(a) (1.1), resting on the index of a permutation; the sets U(d, m) and the constants A(d, n) and B(d, l, n) (1.2);
- the step at the places of a number field, the order and the step as functions on all places, the formula |x|_𝔭 = exp(−ord_𝔭(x)·step_𝔭), the value group, integrality and the scaling of order and step under restriction (2.1), which belong with the places of a number field in the completed roadmap GlobalNumberFields and are planned here;
- sizes of integer polynomials and of ring elements over a set, relations of size g, and the tangent spaces 𝒯_g(y; S) (2.2, 2.3); relations of bounded degree and height (2.4);
- the log tangent norm and its lattice, short vectors and short families, slow log tangent vectors and rigid points (2.5–2.7);
- the sequence σ_X, the tower inequality 2.8(v) and growth scales (2.8, 2.9);
- the statement 𝒮 and its elementary properties (3.1); the counting lemmas 4.1 and 4.2; the theorems of Layers 5 and 6, which assume 𝒮.

It leaves to other roadmaps and to the libraries:

- embedded number fields and their families ordered by discriminant: stated by ArithmeticStatisticsPartI §0.7;
- the torsion counts h_l(K) = #Cl(K)[l]: stated by ArithmeticStatisticsPartIV §3.1;
- the index of a permutation and the other Malle invariants, and Malle's conjecture: stated by ArithmeticStatisticsPartV §3.9;
- unramifiedness outside a set of primes and Hermite's finiteness theorem: stated by ArithmeticGaloisDuality §R02.3.1, and already in Tau Ceti for the intermediate fields of an arbitrary extension;
- the absolute value at a prime normalised on ℚ, the root of Mathlib's finite place of order its local degree, with its comparison with Mathlib's finite place and its restriction to subfields: already in Tau Ceti (`NumberField.FinitePlace.relativeAbsValue`, `AbsoluteValue.Place`), and 2.1 uses it as the absolute value at a prime;
- the order at a prime, the order of a ℤ-valued discrete valuation applied to Mathlib's adic valuation, with its value 0 at 0: already in Tau Ceti (`Valuation.ord`), and 2.1 uses it as ord_𝔭; its multiplication by the ramification index under restriction follows from Mathlib's `IsDedekindDomain.HeightOneSpectrum.valuation_liesOver`. GlobalFields §§0.1 and 0.4 state the order at a discrete place and the same law for places taken as classes of absolute values; 2.1 works with the prime ideals of the ring of integers instead;
- heights, discriminants, valuations, the unramified locus and the vanishing of a polynomial on a grid: already in Mathlib; towers of twos, the type of places and the extension of automorphisms to an algebraically closed field: already in Tau Ceti.

It does not plan the proof of 𝒮, which in the source occupies its Witt-vanishing theory, and no other roadmap plans it: the theorems of Layers 5 and 6, and every count of number fields or of class-group torsion deduced from them, hold under 𝒮 as a hypothesis. Derivative minors, relative minima, discriminant bounds, the passage from number fields to rigid points, the count of fields unramified outside m and the final statements lie outside this roadmap and are planned for its Part II; the comparison with the library's counts is planned for a third part. Layer 1 is used only by that continuation.

## Exact supplier contracts

### From Mathlib

- Fields and embeddings: `AlgHom.card` (Hom(K, A) has [K:ℚ] elements for A algebraically closed), `algebraicClosure` with the instance `algebraicClosure.isAlgClosure`, `IsAlgClosure.normal`, `AlgHom.liftNormal`, `Equiv.Perm.cycleType` with `Equiv.Perm.cycleType_conj` (conjugate permutations have the same cycle type).
- Number fields: `Rat.ringOfIntegersEquiv` (the ring of integers of ℚ is ℤ), `NumberField.discr`, `NumberField.discr_ne_zero`, `NumberField.discr_eq_discr_of_algEquiv`, `Rat.numberField_discr`, `Algebra.IsUnramifiedIn`, `NumberField.not_dvd_discr_iff_isUnramifiedIn`, `NumberField.exists_not_isUnramifiedIn`, `NumberField.house`, `NumberField.InfinitePlace`, `NumberField.HeightOneSpectrum.adicAbv`.
- Primes and valuations: `IsDedekindDomain.HeightOneSpectrum`, `IsDedekindDomain.HeightOneSpectrum.valuation` with `WithZero.log` (the exponent of a value of the valuation, 0 at 0) and `WithZero.log_pow`, `IsDedekindDomain.HeightOneSpectrum.valuation_liesOver` (for a prime w above v, the valuation of w restricts to the valuation of v raised to the ramification index), `ringChar` (the residue characteristic), `Ideal.ramificationIdx` (the ramification index of a prime over ℤ), `Ideal.inertiaDeg` (the residue degree) with `Ideal.natAbs_pow_inertiaDeg` (the norm of a prime above p is p to the residue degree), `NumberField.FinitePlace.mk` with `NumberField.FinitePlace.mk_apply` and `NumberField.FinitePlace.norm_embedding` (the finite place of a prime takes x to N(𝔭)^(−ord_𝔭(x))), `IsDedekindDomain.HeightOneSpectrum.adicAbv` (an absolute value for every base greater than 1), `IsDedekindDomain.HeightOneSpectrum.mem_integers_of_valuation_le_one`, `Ideal.ramificationIdx_tower`, `padicNorm`, `IsNonarchimedean`.
- Heights: `NumberField.absLogHeight₁` (defined on every field of characteristic 0), `Rat.logHeight₁_eq_log_max`, `Height.logHeight₁_sub_le`, `NumberField.totalWeight_eq_finrank`.
- Polynomials: `MvPolynomial`, `MvPolynomial.totalDegree`, `MvPolynomial.pderiv`, `MvPolynomial.aeval`, `MvPolynomial.eq_zero_of_eval_zero_at_prod_finset` (a polynomial over a domain whose degree in each variable is less than the size of a finite set vanishes if it vanishes on the product grid).
- Analysis: `Real.log` with `Real.log_zero`, `Real.log_one` and `Real.log_abs`, `Real.add_one_le_exp`, `Real.abs_exp_sub_one_le` (abs(e^y − 1) ≤ 2·abs(y) for abs(y) ≤ 1), `Int.floor`, `SignType.sign`, `LinearIndependent`.

### From Tau Ceti

- `TauCeti.GlobalNumberFields.Place` (the places of a number field: the nonzero primes of the ring of integers and the infinite places), `TauCeti.GlobalNumberFields.normalizedAbsValue` (the normalisation of the product formula) and `TauCeti.GlobalNumberFields.forall_normalizedAbsValue_inl_le_one_iff` (integrality is a bound by 1 at every prime), in TauCeti/NumberTheory/NumberField/Global/Places/Basic.lean.
- `NumberField.FinitePlace.relativeAbsValue` (the root of a finite place of order its local degree over a subfield, an absolute value) with `NumberField.FinitePlace.relativeAbsValue_apply`, `NumberField.FinitePlace.relativeAbsValue_pow_localDegree` (its power of order the local degree is the finite place) and `NumberField.FinitePlace.relativeAbsValue_algebraMap` (it restricts to the finite place below without a power), in TauCeti/NumberTheory/NumberField/PlacesOver/Relative.lean; `NumberField.FinitePlace.localDegree` with `NumberField.FinitePlace.localDegree_def` (ramification index times residue degree) and `NumberField.FinitePlace.apply_algebraMap` (a finite place restricts to the place below raised to the local degree), in TauCeti/NumberTheory/NumberField/PlacesOver/Ramification.lean; `NumberField.FinitePlace.toPlace` with `NumberField.FinitePlace.isStandard_under_relativeAbsValue` (the root over ℚ restricts on ℚ to a p-adic absolute value), `NumberField.FinitePlace.isEquiv_toPlace` and `NumberField.FinitePlace.isNonarchimedean_toPlace`, in TauCeti/NumberTheory/NumberField/PlacesOver/Place.lean; `AbsoluteValue.Place` (the ℚ-normalised absolute values of a field of characteristic 0), `AbsoluteValue.Place.under` (restriction to a subfield) and `AbsoluteValue.Place.eq_of_isEquiv` (equivalent places are equal), in TauCeti/Analysis/AbsoluteValue/Place.lean; `NumberField.FinitePlace.apply_eq_padicNorm` (a finite place of ℚ is the p-adic norm), in TauCeti/NumberTheory/NumberField/Global/Places/Rat.lean.
- `Valuation.ord` (the order ord_v(x) = −log v(x) of a ℤ-valued discrete valuation, 0 where the valuation vanishes) with `Valuation.ord_def` and `Valuation.ord_zero`, in TauCeti/RingTheory/Valuation/Discrete/Order.lean.
- `NumberField.absLogHeight₁_ratCast` and `NumberField.zero_le_absLogHeight₁`, in TauCeti/NumberTheory/Height/NumberField.lean.
- `Nat.tower`, `Nat.tower_succ` and `Nat.monotone_tower`, in TauCeti/Data/Nat/Tower.lean.
- `AlgEquiv.restrictNormalHom_surjective_of_isAlgClosed` (restriction from the automorphisms of an algebraically closed field onto a normal subfield is surjective), in TauCeti/FieldTheory/IsAlgClosed/Automorphism.lean.
- `TauCeti.RestrictedRamification.finite_unramifiedOutside_of_finrank_le` (Hermite's theorem: for a number field K, any field Ω with an algebra structure over K, a finite set S of finite places of K and n ∈ ℕ, the intermediate fields of Ω/K of finite degree at most n over K that are unramified at every finite place outside S are finitely many), in TauCeti/NumberTheory/NumberField/RestrictedRamification/Basic.lean.

### From TauCetiRoadmap.ArithmeticStatisticsPartI

- §0.7, *Number fields ordered by discriminant*: embedded number fields, the finite-dimensional intermediate fields ℚ ⊆ K ⊆ A of a field A of characteristic 0. Assumed: they are number fields, distinct conjugate subfields are distinct embedded fields, and for A algebraically closed each isomorphism class of degree n has n/#Aut(K/ℚ) embedded representatives.

### From TauCetiRoadmap.ArithmeticStatisticsPartIV

- §3.1, *Torsion count of class groups*: h_m(K) = #{c ∈ Cl(K) : c^m = 1} for a number field K and m ≥ 1, with 1 ≤ h_m(K) and h₁(K) = 1, invariant under isomorphism. Used only in the conventions, to name the class-group torsion of the title; no section here needs it.

### From TauCetiRoadmap.ArithmeticStatisticsPartV

- §3.9, *Malle invariants of a permutation group*: the index of a permutation, defined there for g in a nontrivial transitive G ≤ S_n as n minus the number of orbits of ⟨g⟩. Used here through the formula ind(g) = #support(g) − #cycles(g), the cycles being the nontrivial ones, which that section states for every g ∈ S_n (for n = 1, where S_1 is trivial, the formula gives 0); it makes the index a function of the cycle type, so invariant under conjugation by every element of S_n.

### From TauCetiRoadmap.ArithmeticGaloisDuality

- §R02.3.1, the convention that a finite extension is unramified outside S when Mathlib's `Algebra.IsUnramifiedIn` holds at every finite place outside S, and *Hermite: finitely many extensions of bounded degree unramified outside a finite set*: for a number field K with a fixed separable closure K^s, a finite set S of places of K and n ≥ 1, only finitely many subfields L ⊆ K^s with K ⊆ L and [L:K] ≤ n are unramified at every finite place outside S. Used over K = ℚ with S the primes dividing m, through its realisation in Tau Ceti, which is stated for the intermediate fields of an arbitrary extension Ω of K, here Ω = A.

## References

- [LSABC26] Luke Sernau, with Claude (a rewriting, with the proofs credited to Levent Alpöge et al., with Claude), *abc-lean: abc, Riemann, Vojta and related theorems, in Lean 4*, GitHub repository lsernau/abc-lean, commit 6b1a33c1a32933e35fb9584b09ac00f74f4eea16, 2026. https://github.com/lsernau/abc-lean/tree/6b1a33c1a32933e35fb9584b09ac00f74f4eea16. Files cited: Statements.lean; src/Definitions/NumberField/Place.lean and Subfield.lean; src/Definitions/Size/Polynomial.lean; src/Lib/Group/PermutationIndex.lean; src/Lib/NumberField/Discriminant/FieldCounts.lean, Bounds.lean and Basic.lean; src/Lib/NumberField/Place/Basic.lean and TorusLocalHeight.lean; src/Lib/NumberField/Adelic/Norm.lean and Duality.lean; src/Lib/Elimination/Ball.lean, Polynomial/Combination.lean and Derivation/Tangent.lean; src/Lib/Polynomial/Derivative/Jacobian.lean; src/Lib/Height/Hypersurface.lean; src/Lib/Combinatorics/CardBound.lean; src/Lib/Growth/Scale.lean and Ackermann.lean; src/New/Vojta/TangentVectors/Defs.lean and Main.lean; src/New/WittVanishing/Range.lean; src/New/Corollaries/FieldCount/RigidPoints.lean.
