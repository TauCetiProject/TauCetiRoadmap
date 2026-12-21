# Roadmap: effective counts of number fields and class-group torsion, part III

**Summary.** This roadmap measures the counting and torsion statements of the second part of its family, and the second part's discriminant bound, against what the library proves and the tree (the other roadmaps of Tau Ceti) states about the same quantities, and proves each comparison. Throughout, A is an algebraically closed field of characteristic 0 and the counted objects are the number fields K ⊆ A of finite degree over ℚ. The second part's ten statements rest on the short-tangent proposition 𝒮 of the family's base; here they are quoted with that hypothesis, and every theorem of this roadmap holds without it except the one that says so.

The headline theorems:

- *A sharp discriminant bound under restricted ramification.* If L/K is an extension of number fields of degree n, unramified outside a finite set S of primes of K, then log rd(L) is at most log rd(K) + ((n − 1)/(n·[K:ℚ]))·Σ log N(v) + Σ ⌊log_p n⌋·log p, the first sum over the primes v in S and the second over the rational primes p below S. The bound is attained by ℚ(√2), ℚ(2^(1/4)), ℚ(3^(1/3)) and ℚ(ζ₇), and it implies both the second part's bound and Serre's bound for an arbitrary extension.
- *The size of the explicit Hermite count.* The library's explicit bound H(N) for the number of number fields K ⊆ A with abs(disc K) ≤ N satisfies 0.32·L³ ≤ log₂ H(N) ≤ 2·(L + 3)³, where L = log₂ N, for every N ≥ 1. Without 𝒮, for every natural d and every natural m ≥ 1, at most 2^(2·(d·log₂(rad(m)·lcm(1, …, d)) + 3)³) fields of degree at most d are unramified outside m.
- *The index condition is a condition on the Galois group.* A field K of degree at least 2 satisfies Malle's index condition Ind(a) exactly when the least index of a non-identity element of its Galois group, acting on the embeddings of K, is at least a. Given 𝒮, the second part's count becomes Malle's upper bound Z(ℚ, G; x) ≤ A(n, n′)·x^(a(G) + 1/n′) for every transitive G ≠ 1 in S_n, every natural n′ ≥ 1 and every real x ≥ 1; unconditionally, the second part's index-condition statement for all degrees is equivalent to the upper half of the weak Malle conjecture for all groups.
- *Low degrees without 𝒮.* For a fundamental discriminant D′ ≠ 1, exactly 3·(#Cl(ℚ(√D′))[3] − 1)/2 cubic fields K ⊆ A have discriminant D′, fewer than 3·abs(D′)^(1/2)·log abs(D′).

How it sits in Tau Ceti. The family's base, EffectiveCountsOfNumberFieldsAndClassGroupTorsion, supplies the index of an automorphism on the embeddings of a field, the index condition, the sets of fields unramified outside m, the tower constants A(d, n) and the proposition 𝒮; its second part, EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII, supplies the statements compared and its discriminant bound. ArithmeticStatisticsPartV supplies Malle's invariants and conjecture and the counts of fields of low degree; ExplicitNumberFields and AnalyticNumberTheoryPartII supply class-number and field-count bounds. Tau Ceti supplies the explicit Hermite count, the discriminant divisibility through the ramified primes and the wild bound for the different.

## How to read the build

The layers below continue the family's numbering after the second part's Layer 13.

- Layer 14 proves the sharp bound for the root discriminant under restricted ramification and compares it with the second part's bound, Serre's bounds and the library's bound through the ramified primes.
- Layer 15 bounds the explicit Hermite count H(N) from both sides, counts the fields unramified outside m without 𝒮, and compares H(N) with the constants A(d, n).
- Layer 16 defines the Galois group of an embedded field as the group of permutations of its embeddings that the automorphisms of A induce, identifies it with the Galois group of the normal closure, with that of a defining polynomial and with the group that the tree's counts of fields with a given group use, and reads the index condition on it.
- Layer 17 states the second part's statements with an arbitrary exponent as propositions, proves Malle's upper bound with an explicit constant given 𝒮, and proves that the index-condition proposition is the upper half of the weak Malle conjecture.
- Layer 18 proves the cases of those propositions that the tree's counts give without 𝒮: degree at most two, fields of given and of bounded discriminant, cubic fields of a fundamental discriminant, the index condition in degree at most three, and class-group torsion. Its Checks compare the tree's bounds, whose constants are not written, with the second part's.

## Conventions

- **The family.** The base is EffectiveCountsOfNumberFieldsAndClassGroupTorsion and the second part is EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII; every section of either is cited with its full name. Every convention of both holds here: A is an algebraically closed field of characteristic 0, an embedded field is an intermediate field ℚ ⊆ K ⊆ A of finite degree (ArithmeticStatisticsPartI §0.7), "a set has at most y elements" means that it is finite with at most y elements, log is the natural logarithm with log 0 = 0, T_k is the tower of twos `Nat.tower` at k, and powers associate to the right.
- **Numbers.** log₂ is the logarithm to base 2, and L = log₂ N for a natural N ≥ 1. For a prime p and n ≥ 1, ⌊log_p n⌋ is the largest k with p^k ≤ n, Mathlib's `Nat.log` p n; it is 0 for n < p. lcm(1, …, n) is Mathlib's `Nat.lcmUpto` n, and log lcm(1, …, n) = Σ_(p ≤ n) ⌊log_p n⌋·log p (Mathlib `Chebyshev.psi_eq_log_lcmUpto`). rad(m) is the product of the primes dividing m (Mathlib `Nat.primeFactors`), ω(m) their number, and D_K = abs(disc K) with disc Mathlib's `NumberField.discr`. Witness: lcm(1, …, 6) = 60 = 2²·3·5, with ⌊log_2 6⌋ = 2 and ⌊log_3 6⌋ = ⌊log_5 6⌋ = 1.
- **The constants.** A(d, n) = T₄((n+1)^(2^((d+40)²))) and B(d, l, n) = A(d·l + 1, n) are the base's (its §1.2), and Y(d, n) = log₂ A(d, n) = T₃((n+1)^(2^((d+40)²))). Witness: A(d, 0) = T₄(1) = 65536 for every d, while Y(0, 1) = T₃(2^(2^1600)).
- **The Hermite count.** For a natural N let D_N = `NumberField.hermiteTheorem.rankOfDiscrBdd` N = max(1, ⌊log(9N/4)/log(3π/4)⌋) and M_N = `NumberField.hermiteTheorem.boundOfDiscBdd` N = √N·2^(D_N) + 1 (Mathlib), C_N = `NumberField.coeffBoundOfDiscrBdd` N = ⌈max(√(1 + M_N²), 1)^(D_N)·binom(D_N, ⌊D_N/2⌋)⌉, and H(N) = `NumberField.hermiteCountBound` D_N C_N = (2·C_N + 1)^(D_N + 1)·D_N (Tau Ceti). For every field A of characteristic 0, at most H(N) embedded fields K ⊆ A have D_K ≤ N: the set of them is finite (Mathlib `NumberField.finite_of_discr_bdd`), and its cardinality is at most H(N) (Tau Ceti `NumberField.ncard_setOf_finiteDimensional_abs_discr_le_le`, a bound for `Set.ncard`). Witness: D_1 = 1, M_1 = 3, C_1 = ⌈√10⌉ = 4 and H(1) = 9²·1 = 81.
- **Restricted ramification.** An extension L/K of number fields is unramified outside a set S of nonzero primes of 𝓞_K when every prime of 𝓞_K outside S is unramified in 𝓞_L (Mathlib `Algebra.IsUnramifiedIn`), the convention of ArithmeticGaloisDuality §R02.3.1; P(S) is the set of rational primes below the primes of S. Over ℚ, "unramified outside m" and U(d, m) are the base's (its §1.2): K is unramified outside m ≥ 1 exactly when every prime dividing disc K divides m.
- **Malle's invariants.** For a transitive subgroup G ≠ 1 of S_n, ind(g) of a permutation g, ind(G), a(G) = 1/ind(G), Z(ℚ, G; x) and the upper clause of MalleWeak(ℚ, G) are those of ArithmeticStatisticsPartV §3.9. The Galois group G_K of an embedded field, acting on its embeddings, is defined in 16.1; at an algebraic closure of ℚ it is the group of ArithmeticStatisticsPartIV §3.1.
- **The statement 𝒮.** 𝒮 is the proposition of EffectiveCountsOfNumberFieldsAndClassGroupTorsion §3.1. Section 17.2 assumes it and says so; the closing paragraph of 15.3, the remark after the API of 17.1 and the consequence in 18.1 quote statements of the second part's Layer 13 with it, and say so; no other statement here uses it.
- **Comparisons.** The tree means the other roadmaps of Tau Ceti's roadmap repository. A comparison between two explicit functions is a theorem. A comparison with a bound of the tree whose constant is not written decides nothing at a given argument; it is stated as a Check that compares exponents as the argument grows, and the tree's section keeps its own status.
- **Sources.** LSABC26 is a Lean development at a fixed commit, cited by the path of a file below its folder src/ (Statements.lean at its root) and the name of a declaration in that file; it has not been refereed and is cited for the forms of the statements compared. The discriminant bounds of Layer 14 are cited from Serre's article, and Malle's invariants from Klüners' note.
- **Routes.** Every route below is complete from Mathlib, Tau Ceti, the cited sections of other roadmaps and earlier sections of this one. This roadmap plans no proof of 𝒮.
- **Generality.** Layer 14 holds for every extension of number fields. 15.1 concerns natural numbers only, and 15.2 holds for every field A of characteristic 0; 15.3 and Layers 16–18 hold for every algebraically closed field A of characteristic 0.
- **Formal statements.** `Suggested.lean` states seven headline theorems: 14.1 as `log_rootDiscr_le_add_mul_sum_log_absNorm_add_sum_log`, 15.1(iii) as `mul_logb_pow_three_le_logb_hermiteCountBound_and_le`, 15.2 as `finite_and_ncard_fieldsUnramifiedOutside_le_hermiteCountBound`, 16.2 as `satisfiesIndexCondition_iff_le_malleIndex`, 17.2 as `malleCount_le_fieldCountConstant_mul_rpow`, 17.3 as `forall_malleCountBound_iff_forall_malleWeakUpper` and 18.3 as `ncard_cubic_embeddedDiscr_eq_discr`. Its definitions are the ones these statements need. A roadmap's file imports no other roadmap's. The base's file declares the proposition 𝒮 as `ShortTangentStatement`, with its vocabulary `placeOrd`, `placeStep`, `placeAbs`, `HasSizeOver`, `IsRelationOfSize`, `tangentSpaceOfRelations`, `HasRelationOfDegreeHeight`, `logTangentNorm`, `IsShortAt` and `HasShortFamily`, and this file repeats these eleven definitions with the base's bodies. The counted objects of the base's §§1.1 and 1.2 are defined in its README and not in its file; this file defines them, as that README does: the embedded fields of degree at most d, `embeddedFields`; the sets U(d, m), `fieldsUnramifiedOutside`; the discriminant of an embedded field, `embeddedDiscr`; the index ind(K, γ), `embeddingIndex`; the condition Ind(a), `SatisfiesIndexCondition`; and the constant A(d, n), `fieldCountConstant`. From ArithmeticStatisticsPartV §3.9 it defines the index of a permutation, `permIndex`, and of a permutation group, `malleIndex`. The condition that G_K be conjugate to a given group, `HasGaloisGroup` (16.1), is the predicate `TauCetiRoadmap.ArithmeticStatisticsPartV.FieldStatistics.HasGaloisType` of ArithmeticStatisticsPartV's file, named in its §3.9, taken here in an arbitrary A instead of an algebraic closure of ℚ, with base field ℚ and the points numbered by {0, …, n − 1}. Its own notions are `discrBoundUnramifiedOutside` (15.2); the Galois group G_K, `galoisGroupOnEmbeddings` (16.1); `MalleCountBound` (17.1); and `malleCount` and `MalleWeakUpper` (17.2). The other statements are made in this README only: the comparisons 14.2 and 15.3, the properties (i)–(vi) of G_K in 16.1, the propositions Ram, Eq, Bdd and Tor of 17.1, and the cases 18.1, 18.2 and 18.4–18.6. Each follows from a headline or from a supplier's statement in a few steps.

## Layer 14: The sharp root-discriminant bound under restricted ramification

The exponent of the different at a prime above v is at most e − 1 + v_P(e), where e is the ramification index. Summing the tame part e − 1 over the primes above v and bounding the wild part by the largest power of p not exceeding the degree gives a bound that is exact on the classical examples, implies the second part's bound term by term, and implies Serre's bound for an arbitrary extension.

### 14.1 The bound with the wild term floored

Let L/K be an extension of number fields of degree n = [L:K], S a finite set of nonzero primes of 𝓞_K such that L/K is unramified outside S, and P(S) the set of rational primes below S. With rd Mathlib's root discriminant `NumberField.rootDiscr` and N(v) the absolute norm of v, prove

    log rd(L) ≤ log rd(K) + ((n − 1)/(n·[K:ℚ]))·Σ_(v∈S) log N(v) + Σ_(p∈P(S)) ⌊log_p n⌋·log p.

Over ℚ: if K is a number field of degree n unramified outside m ≥ 1, then

    abs(disc K) ≤ rad(m)^(n−1)·∏_(p | m) p^(n·⌊log_p n⌋) ≤ rad(m)^(n−1)·n^(n·ω(m)).

(serre1981, §1.2, Proposition 2 and its corollary, pp. 127–128, and §1.3, the inequality (5) in the proof of Proposition 4, p. 129, where the exponent of p in a ramification index is bounded by log n/log p; the floor in the bound for the root discriminant, and the tame term kept as a sum over S, are this roadmap's. LSABC26: Lib/NumberField/Discriminant/Bounds.lean, NumberField.IsUnramifiedOutside.log_rootDiscr_le, the form with 1/[K:ℚ] in place of (n − 1)/(n·[K:ℚ]) and 6n in place of the last sum, and NumberField.differentExponent_le_ramificationIdx_mul, which floors the logarithm only in a bound for the exponent of the different at one prime over ℚ; the form with log lcm(1, …, n) is that of EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §10.1.)

The bound sharpens EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §10.1 by the same route and belongs with it, in that roadmap's Layer 10; it is planned here in a section of its own.

Route.

- rd(L) = rd(K)·N(𝔇)^(1/[L:ℚ]) for the relative different 𝔇 of 𝓞_L over 𝓞_K (Tau Ceti `TauCeti.NumberField.rootDiscr_eq_mul_rpow_absNorm_differentIdeal`), and log N(𝔇) = Σ_P v_P(𝔇)·f(P | v)·log N(v), the sum over the nonzero primes P of 𝓞_L, with v = P ∩ 𝓞_K.
- For v ∉ S every prime P above v is unramified over v, so P does not divide 𝔇 (Mathlib `dvd_differentIdeal_iff`).
- For v ∈ S above p and P above v with e_P = e(P | v): v_P(𝔇) ≤ e_P − 1 + v_P(e_P) (Tau Ceti `IsDedekindDomain.HeightOneSpectrum.multiplicity_differentIdeal_le_ramificationIdx_sub_one_add_multiplicity_span`), and v_P(e_P) = e(P | p)·v_p(e_P) ≤ e(P | p)·⌊log_p n⌋, as p^(v_p(e_P)) ≤ e_P ≤ n.
- Tame part: Σ_(P|v) (e_P − 1)·f(P | v) = n − Σ_(P|v) f(P | v) ≤ n − 1 by the fundamental identity Σ_(P|v) e_P·f(P | v) = n (Mathlib `Ideal.sum_ramification_inertia_eq_finrank`), there being at least one P above v. These terms contribute at most (n − 1)·Σ_(v∈S) log N(v) to log N(𝔇).
- Wild part: for p ∈ P(S), log N(v) = f(v | p)·log p and e(P | p) = e_P·e(v | p), so the terms at the P above the v ∈ S above p contribute at most ⌊log_p n⌋·log p·Σ_(v|p) e(v | p)·f(v | p)·Σ_(P|v) e_P·f(P | v) ≤ ⌊log_p n⌋·log p·[K:ℚ]·n, by the fundamental identity in 𝓞_K over ℤ and in 𝓞_L over 𝓞_K.
- Divide by [L:ℚ] = n·[K:ℚ].
- Over ℚ: rd(ℚ) = 1, S is the set of primes dividing m (EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2(i)), log rd(K) = log abs(disc K)/n and the last sum runs over the primes dividing m; multiply by n and exponentiate. Finally p^(⌊log_p n⌋) ≤ n.

Lean: `log_rootDiscr_le_add_mul_sum_log_absNorm_add_sum_log`, the bound for L/K, with P(S) written as the set of prime factors of the product of the norms N(v), v ∈ S.

*Needs:* EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2; Mathlib `NumberField.rootDiscr`, `Algebra.IsUnramifiedIn`, `dvd_differentIdeal_iff`, `Ideal.sum_ramification_inertia_eq_finrank`, `Nat.log`, `Nat.primeFactors`; Tau Ceti `TauCeti.NumberField.rootDiscr_eq_mul_rpow_absNorm_differentIdeal`, `IsDedekindDomain.HeightOneSpectrum.multiplicity_differentIdeal_le_ramificationIdx_sub_one_add_multiplicity_span`.

**Checks.**

- The bound over ℚ is an equality at ℚ(√2) (m = 2: 2·2² = 8), ℚ(2^(1/4)) (disc −2¹¹: 2³·2^(4·2) = 2¹¹), ℚ(3^(1/3)) (disc −3⁵: 3²·3^(3·1) = 3⁵), ℚ(ζ₇) (n = 6, m = 7: 7⁵·7^(6·0) = 7⁵ = abs(disc)), ℚ(√5) (5·5⁰ = 5) and ℚ(√6) (6·2² = 24). The first three are Serre's examples ℚ(p^(1/p^k)), where log_p n is an integer.
- The floor is needed for the equality at ℚ(ζ₇): with log_p n in place of ⌊log_p n⌋, as in Serre's corollary, the bound over ℚ would carry the extra factor 6^6, since (log 6/log 7)·log 7 = log 6.
- The tame exponent is n − 1, not n: at ℚ(√5) the bound is 5 = abs(disc), while rad(m)^n would give 25.
- Relative form at L = ℚ(ζ₈), K = ℚ(i), S = {(1 + i)}: rd(L) = 4, rd(K) = 2, N(1 + i) = 2 and n = 2, so the bound reads log 4 ≤ log 2 + (1/4)·log 2 + log 2 = 2.25·log 2, against 2.5·log 2 for EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §10.1.
- S = ∅: the bound says rd(L) ≤ rd(K), and Tau Ceti's `TauCeti.NumberField.rootDiscr_le_of_extension` gives the reverse; so an extension unramified at every prime keeps the root discriminant. At L = ℚ(√−5, i) over K = ℚ(√−5), the Hilbert class field: abs(disc L) = 400 = 20², and rd(L) = √20 = rd(K).
- n = 1: L = K, and the bound reads log rd(K) ≤ log rd(K), as ⌊log_p 1⌋ = 0.

### 14.2 Comparison with the other discriminant bounds

Let L/K, n, S and P(S) be as in 14.1. Prove:

- (a) The right side of 14.1 is at most log rd(K) + (1/[K:ℚ])·Σ_(v∈S) log N(v) + log lcm(1, …, n), term by term: (n − 1)/(n·[K:ℚ]) ≤ 1/[K:ℚ], and Σ_(p∈P(S)) ⌊log_p n⌋·log p ≤ log lcm(1, …, n). This is the bound of EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §10.1, so 14.1 implies that bound and its forms over ℚ.
- (b) The right side of 14.1 is at most log rd(K) + (1 − 1/n)·Σ_(p∈P(S)) log p + #P(S)·log n, Serre's bound for an arbitrary extension in the form of root discriminants (serre1981, §1.3, Proposition 4, p. 128); so 14.1 implies it.
- (c) The divisibility of Tau Ceti's `TauCeti.NumberField.natAbs_discr_dvd_absNorm_factorial_mul_prod_ramifiedSupport_mul_natAbs_discr_pow`, abs(disc L) dividing (N(n!·∏ v)·abs(disc K))^n with the product over the primes v of `TauCeti.NumberField.ramifiedSupport`, gives log rd(L) ≤ log rd(K) + (1/[K:ℚ])·Σ_(v∈S) log N(v) + log n!. lcm(1, …, n) divides n!, with equality exactly for n ≤ 3; so the bound of (a) is at most this one, with equality of the last terms exactly when n ≤ 3. The bound of (a) with 6n in place of log lcm(1, …, n), the corollary in EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §10.1, is larger than this bound exactly when n ≤ 1092, since log n! < 6n holds exactly for 1 ≤ n ≤ 1092.
- (d) Over ℚ, for K of degree n unramified outside m ≥ 1 with k = ω(m): abs(disc K) divides rad(m)^n·(n!)^n; and rad(m)^(n−1)·n^(n·k) ≤ rad(m)^n·e^(6n²), the form over ℚ of the 6n corollary, exactly when k·log n ≤ 6n + log rad(m)/n.

(serre1981, §1.3, Propositions 4 and 5, pp. 128–129, and §1.4, Proposition 6 and its example, p. 130. LSABC26: Lib/NumberField/Discriminant/Bounds.lean, NumberField.IsUnramifiedOutside.log_rootDiscr_le, the corollary with 6n compared in (c), and NumberField.IsUnramifiedOutside.natAbs_discr_le, abs(disc K) ≤ (m·3^(6n))^n, weaker than the form over ℚ compared in (d).)

Route.

- (a) Termwise, with Σ_(p ≤ n) ⌊log_p n⌋·log p = log lcm(1, …, n) (Mathlib `Chebyshev.psi_eq_log_lcmUpto`); the primes of P(S) above n contribute 0.
- (b) Σ_(v∈S, v|p) log N(v) ≤ Σ_(v|p) e(v | p)·f(v | p)·log p = [K:ℚ]·log p (Mathlib `Ideal.sum_ramification_inertia_eq_finrank`), and ⌊log_p n⌋·log p ≤ log n.
- (c) The primes of the ramified support are ramified (Tau Ceti `TauCeti.NumberField.mem_ramifiedSupport_iff_exists`), so they lie in S; N(n!·𝓞_K) = (n!)^[K:ℚ]; take logarithms and divide by [L:ℚ]. lcm(1, …, n) divides n! (Mathlib `Nat.lcmUpto_dvd_factorial`). For a prime p ≤ n, the multiplicity of p in n! is Σ_(i≥1) ⌊n/p^i⌋ (Mathlib `Nat.factorization_factorial`), which is at least ⌊log_p n⌋, the multiplicity of p in lcm(1, …, n) (Mathlib `Nat.factorization_lcmUpto`), with equality exactly when n < 2p; so lcm(1, …, n) = n! exactly when every prime p ≤ n has 2p > n, that is n ≤ 3. For the threshold put f(n) = log n! − 6n: f(n+1) − f(n) = log(n+1) − 6, negative exactly for n + 1 ≤ 403 < e⁶ < 404, so f decreases up to n = 403 and increases after; f(1) = −6 < 0; f(1092) < 0 by the upper bound n! ≤ e·√n·(n/e)^n, which follows from the antitony of the Stirling sequence and its value e/√2 at 1 (Mathlib `Stirling.stirlingSeq'_antitone`, `Stirling.stirlingSeq_one`); and f(1093) > 0 by the lower bound √(2πn)·(n/e)^n ≤ n! (Mathlib `Stirling.le_factorial_stirling`).
- (d) The divisibility is (c) at K = ℚ, the ramified primes dividing m. The comparison is (n − 1)·log rad(m) + n·k·log n ≤ n·log rad(m) + 6n², divided by n.

*Needs:* §14.1; Mathlib `Chebyshev.psi_eq_log_lcmUpto`, `Nat.lcmUpto`, `Ideal.sum_ramification_inertia_eq_finrank`, `Nat.lcmUpto_dvd_factorial`, `Nat.factorization_lcmUpto`, `Nat.factorization_factorial`, `Stirling.stirlingSeq'_antitone`, `Stirling.stirlingSeq_one`, `Stirling.le_factorial_stirling`; Tau Ceti `TauCeti.NumberField.natAbs_discr_dvd_absNorm_factorial_mul_prod_ramifiedSupport_mul_natAbs_discr_pow`, `TauCeti.NumberField.ramifiedSupport`, `TauCeti.NumberField.mem_ramifiedSupport_iff_exists`.

**Checks.**

- lcm(1, 2, 3) = 6 = 3!, while lcm(1, …, 4) = 12 < 24 = 4!: at n = 4 the multiplicity of 2 is 3 in 4! and 2 in the lcm.
- f(1092) = −0.206 and f(1093) = 0.790, the least value of f on the naturals being at n = 403; the Stirling bounds leave margins 0.125 at 1092 and 0.79 at 1093.
- At ℚ(√2) over ℚ: 14.1 gives 8 = abs(disc), EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §10.1 gives (2·lcm(1, 2))² = 16, and the Tau Ceti form gives (2·2!)² = 16.
- On Galois extensions 14.1 and Serre's bound for Galois extensions (ExplicitNumberFields §0.7, the wild term log n) imply neither the other. At ℚ(ζ₇), Galois of degree 6 ramified only at 7, 14.1 is an equality (log abs(disc) = 5·log 7 = 9.73), while Serre's Galois bound gives 5·log 7 + 6·log 6 = 20.48. At the splitting field of x³ − 2, Galois of degree 6 with disc −2⁴·3⁷ (log abs(disc) = 10.46), 14.1 gives 5·log 6 + 6·(2·log 2 + log 3) = 23.87, Serre's Galois bound 5·log 6 + 6·log 6 = 19.71: the floored wild term log 12 exceeds log 6.
- (d) at n = 2, m = 6: k·log n = 2·log 2 ≤ 12 + (log 6)/2, and indeed 6·2^(2·2) = 96 ≤ 6²·e^24.

### Examples

- For K = ℚ(√−2): S = {2}, n = 2, and 14.1 gives abs(disc K) ≤ 2·2² = 8, an equality; the second part's bound gives 16 and Serre's bound for an arbitrary extension 2·2² = 8.

### Dependencies

14.1 needs EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 for its form over ℚ, with Mathlib and Tau Ceti. 14.2 needs §14.1, with Mathlib and Tau Ceti.

## Layer 15: The explicit Hermite count

Tau Ceti counts the number fields of discriminant at most N inside any field of characteristic 0 by an explicit natural number H(N), built from Mathlib's bounds in Hermite's theorem. This layer determines its size, log₂ H(N) of the order of (log N)³, deduces an explicit count of the fields unramified outside m that needs no 𝒮, and compares H(N) with the constants A(d, n) of the second part's counts.

### 15.1 The size of the Hermite count

For every natural N ≥ 1, with L = log₂ N and D_N, M_N, C_N, H(N) as in the Conventions, prove:

- (i) 0.8·L − 1 < D_N ≤ L + 1.
- (ii) (D_N + 1)·D_N·L/2 ≤ log₂ H(N) ≤ (D_N + 1)·(D_N·(L/2 + D_N + 2) + 3) + log₂ D_N.
- (iii) 0.32·L³ ≤ log₂ H(N) ≤ 2·(L + 3)³.
- (iv) H is nondecreasing: H(N) ≤ H(N′) for N ≤ N′.

The statement concerns natural numbers only. It belongs with the explicit Hermite count of the completed roadmap EffectiveBounds, in its Layer 2 (effective Hermite–Minkowski), and is planned here in a section of its own.

Route.

- (i) With x = log(9N/4)/log(3π/4), D_N = max(1, ⌊x⌋). As 3 < π < 3.15: (3π/4)^(L+1) ≥ (9/4)·2^L, since 3π/4 ≥ 9/4 and 3π/4 ≥ 2, so x ≤ L + 1; and log(3π/4) < 1.25·log 2 and (3π/4)^(0.9) < 9/4 give x > 0.8·L + 0.9. So D_N ≥ ⌊x⌋ > x − 1 > 0.8·L − 1 and D_N + 1 > x.
- (ii) Lower bound: H(N) ≥ C_N^(D_N + 1) as D_N ≥ 1, and C_N ≥ M_N^(D_N) ≥ (√N)^(D_N). Upper bound: √N·2^(D_N) ≥ 2, so √(1 + M_N²) ≤ M_N + 1 ≤ 2^(L/2 + D_N + 1); binom(D_N, ⌊D_N/2⌋) ≤ 2^(D_N); so C_N ≤ 2^(D_N·(L/2 + D_N + 2) + 1) and 2·C_N + 1 ≤ 3·C_N ≤ 2^(D_N·(L/2 + D_N + 2) + 3).
- (iii) For N = 1 both bounds hold, log₂ H(1) = log₂ 81. For N ≥ 2, L ≥ 1 and x ≥ 1. Lower: (D_N + 1)·D_N ≥ x·(x − 1) ≥ (0.8L + 0.9)(0.8L − 0.1), and (L/2)·(0.64L² + 0.64L − 0.09) ≥ 0.32·L³ for L ≥ 1. Upper: with D_N ≤ L + 1 and log₂ D_N ≤ log₂(L + 1) ≤ L, the right side of (ii) is at most (L + 2)·((L + 1)·(1.5L + 3) + 3) + L = 1.5L³ + 7.5L² + 16L + 12 ≤ 2·(L + 3)³.
- (iv) D_N, M_N and C_N are nondecreasing in N (logarithm, square root, floor and ceiling are monotone), and `NumberField.hermiteCountBound` is monotone in both arguments (Tau Ceti `NumberField.hermiteCountBound_mono`).

Lean: `mul_logb_pow_three_le_logb_hermiteCountBound_and_le`, the two bounds of (iii).

*Needs:* Mathlib `NumberField.hermiteTheorem.rankOfDiscrBdd`, `NumberField.hermiteTheorem.boundOfDiscBdd`, `Real.pi_gt_three`, `Real.pi_lt_d2`, `Nat.choose_le_two_pow`, `Real.logb`; Tau Ceti `NumberField.coeffBoundOfDiscrBdd`, `NumberField.hermiteCountBound`, `NumberField.hermiteCountBound_mono`.

**Checks.**

- N = 1: D_1 = 1, C_1 = 4, H(1) = 81 and log₂ 81 = 6.34, between 0 and 54.
- N = 10⁶: L = 19.93, D_N = 17, log₂ H(N) = 8536, between 0.32·L³ = 2533 and 2·(L + 3)³ = 24117. N = 2^100: D_N = 81 and log₂ H(N) = 876545, between 320000 and 2185454.
- The constants: log 2/log(3π/4) = 0.80876 and log(9/4)/log(3π/4) = 0.94619, so D_N grows like κ·L with κ = 0.809. The lower bound of (ii) keeps only the factor √N of M_N, which gives (κ²/2)·L³ = 0.327·L³ for large N; as M_N^(D_N) ≥ 2^(D_N·(L/2 + D_N)), log₂ H(N) in fact grows like κ²·(1/2 + κ)·L³ = 0.856·L³ (0.877·L³ at N = 2^100, 0.864·L³ at N = 2^400). A computation of log₂ H(N) for every N ≤ 20000 and at N = ⌊2^(k/10)⌋ for 140 ≤ k ≤ 4000 leaves at least 47 bits below the upper bound and 6 bits above the lower one, the least margins being at N = 1 and N = 2.
- The count is not polynomial in N: a bound C·N^c for H(N) would give log₂ H(N) ≤ log₂ C + c·L, against 0.32·L³.

### 15.2 Fields unramified outside m without 𝒮

Let A be a field of characteristic 0. For a natural d and a natural m ≥ 1 put N_d(m) = rad(m)^(d−1)·∏_(p | m) p^(d·⌊log_p d⌋) if d ≥ 1, and N_0(m) = 1. Prove that every K ∈ U(d, m) has abs(disc K) ≤ N_d(m) ≤ (rad(m)·lcm(1, …, d))^d, and hence that U(d, m) is finite with

    #U(d, m) ≤ H(N_d(m)) ≤ 2^(2·(log₂ N_d(m) + 3)³) ≤ 2^(2·(d·log₂(rad(m)·lcm(1, …, d)) + 3)³).

No hypothesis 𝒮 is used. (The count compared: LSABC26, Statements.lean, Statements.card_numberFields_unramified_outside_explicit, which EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §13.1 states given 𝒮; the explicit count without 𝒮 is this roadmap's.)

Route.

- At d = 0, U(0, m) is empty, every embedded field having degree at least 1. For d ≥ 1, a field K ∈ U(d, m) has degree n ≤ d and, by 14.1 over ℚ, abs(disc K) ≤ rad(m)^(n−1)·∏_(p|m) p^(n·⌊log_p n⌋), which is nondecreasing in n; so abs(disc K) ≤ N_d(m). The second inequality: rad(m) ≥ 1 and ∏_(p|m) p^(⌊log_p d⌋) divides lcm(1, …, d), since a natural number divides lcm(1, …, d) exactly when each of its prime-power divisors is at most d (Tau Ceti `Nat.dvd_lcmUpto_iff`), and a prime-power divisor of that product is p^j with p | m and j ≤ ⌊log_p d⌋, so p^j ≤ d.
- So U(d, m) lies in the set of embedded fields with abs(disc K) ≤ N_d(m), which is finite (Mathlib `NumberField.finite_of_discr_bdd`) and has at most H(N_d(m)) elements (Tau Ceti `NumberField.ncard_setOf_finiteDimensional_abs_discr_le_le`, A having characteristic 0). Then 15.1(iii) with 15.1(iv).

Lean: `finite_and_ncard_fieldsUnramifiedOutside_le_hermiteCountBound`, the finiteness with the first and the last bound, with N_d(m) as `discrBoundUnramifiedOutside` and U(d, m) as `fieldsUnramifiedOutside`.

*Needs:* §§14.1 and 15.1; EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2; Mathlib `NumberField.finite_of_discr_bdd`; Tau Ceti `NumberField.ncard_setOf_finiteDimensional_abs_discr_le_le`, `Nat.dvd_lcmUpto_iff`.

**Checks.**

- For algebraically closed A, U(2, 6) has eight elements, of discriminants 1, −3, −4, −8, −24, 8, 12 and 24, and N_2(6) = 6·2² = 24 is the largest absolute discriminant among them; so the discriminant bound is attained. The count gives #U(2, 6) ≤ H(24), with log₂ H(24) = 146.1. The number of elements depends on A, the bound does not: at A = ℝ, U(2, 6) holds ℚ, ℚ(√2), ℚ(√3) and ℚ(√6), of discriminants 1, 8, 12 and 24, and at A = ℚ only ℚ itself.
- d = 1, or m = 1 and d ≥ 1: N_1(m) = N_d(1) = 1, and U(1, m) = U(d, 1) = {ℚ} (EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2(ii)), within H(1) = 81. d = 0: N_0(m) = 1 and U(0, m) is empty, so the count reads 0 ≤ H(1).
- Against the second part's count given 𝒮 (EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §13.1, at most A(d, n′)·m^(1/n′)): log₂ of the bound here grows at most like 2·d³·(log₂ m)³ with m, against Y(d, n′) + (log₂ m)/n′ there. By 15.3(a) at N = N_d(m) the bound here is the smaller whenever 2·(log₂ N_d(m) + 3)³ ≤ Y(d, n′); for d ≥ 2 and m squarefree, N_d(m) ≥ m, and by 15.3(b) with 15.1(iv) the bound there is the smaller once (log₂ m)³ ≥ 8·Y(d, n′). The later section 15.3 is used by this Check only, not by the route.
- The tree's statements on fields unramified outside a finite set count nothing: FaltingsFinitenessAndIsogenyTheorems §R28.1.4 and ArithmeticGaloisDuality §R02.3.1 state finiteness only, over any base field.

### 15.3 The Hermite count against the constants A(d, n)

For naturals d, n′, N with n′, N ≥ 1 and L = log₂ N, prove:

- (a) If 2·(L + 3)³ ≤ Y(d, n′), then H(N) ≤ A(d, n′).
- (b) If L³ ≥ 8·Y(d, n′), then H(N) > A(d, n′)·N^(1 + 1/n′).
- (c) H(N) < A(D_N, n′); and every number field K with abs(disc K) ≤ N has [K:ℚ] ≤ D_N (Mathlib `NumberField.hermiteTheorem.rank_le_rankOfDiscrBdd`).

Two bounds count the embedded fields of degree at most d with abs(disc K) ≤ X: H(⌊X⌋), without 𝒮 (Conventions), and A(d, n′)·X^(1 + 1/n′), which EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §13.3 proves given 𝒮. By (a) the first is the smaller up to X = 2^((Y(d, n′)/2)^(1/3) − 3), and by (b) at N = ⌊X⌋, whose margin is far more than the factor 4 that separates X^(1 + 1/n′) from ⌊X⌋^(1 + 1/n′), the second is the smaller from X = 2^(2·Y(d, n′)^(1/3)) on. By (c), at the degree D_N that every field of discriminant at most N respects, the constant A(D_N, n′) alone exceeds H(N): the second part's counts improve on Hermite's only at a fixed degree as the discriminant grows. The same holds for the bounds of the second part's §§13.1, 13.2 and 13.4, each at least A(d, n′) at arguments at least 1. (The constant compared: LSABC26, Statements.lean, Statements.card_numberFields_discr_le_explicit.)

Route.

- (a) 15.1(iii): log₂ H(N) ≤ 2·(L + 3)³ ≤ Y(d, n′) = log₂ A(d, n′).
- (b) log₂(A(d, n′)·N^(1 + 1/n′)) ≤ Y(d, n′) + 2L ≤ L³/8 + 2L < 0.32·L³ ≤ log₂ H(N) by 15.1(iii), the strict inequality holding for L > 3.3, which follows from L³ ≥ 8·Y(d, n′) ≥ 8·2^(2^1600).
- (c) By 15.1(i), L < 1.25·(D_N + 1), so 2·(L + 3)³ < 2·(1.25·D_N + 4.25)³ < 2^((D_N + 40)²) ≤ Y(D_N, n′), as n′ ≥ 1 and T₃(y) ≥ y; then (a), strictly.

*Needs:* §15.1; EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.2 and 3.1; Mathlib `NumberField.hermiteTheorem.rank_le_rankOfDiscrBdd`; Tau Ceti `Nat.tower`, `Nat.monotone_tower`.

**Checks.**

- n′ ≥ 1 is needed in (c): A(d, 0) = 65536 for every d (EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2(iii)), while log₂ H(10) = 68.5, so H(10) > A(D_10, 0).
- Y(0, 1) = T₃(2^(2^1600)), so (a) holds at d = 0, n′ = 1 for every N with L ≤ 10^100, and (b) needs L ≥ 2·Y(0, 1)^(1/3).
- Between the two thresholds of (a) and (b) the comparison is not decided by these bounds.

### Examples

- For d = 2 and n′ = 1 the explicit count of 15.2 at m = 30 is at most H(N_2(30)) = H(120), with log₂ H(120) = 437.0 by the same computation as in 15.1, while #U(2, 30) = 16 for algebraically closed A (ℚ and the fifteen fields ℚ(√δ), δ ≠ 1 a squarefree divisor of 30 or its negative) and the second part's bound A(2, 1)·30 has logarithm to base 2 about T₃(2^(2^1764)).

### Dependencies

15.1 needs Mathlib and Tau Ceti only. 15.2 needs §§14.1 and 15.1 with EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2, Mathlib and Tau Ceti. 15.3 needs §15.1 with EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.2 and 3.1, Mathlib and Tau Ceti.

## Layer 16: The Galois group of an embedded field and the index condition

The base measures an automorphism γ of A by the index of the permutation it induces on the embeddings of K. Malle's invariants are attached instead to the Galois group of K as a permutation group, which ArithmeticStatisticsPartIV §3.1 pins as the image of the absolute Galois group of ℚ in the permutations of the embeddings of K into an algebraic closure of ℚ. This layer takes that group over an arbitrary A, as the group of permutations of the embeddings that the automorphisms of A induce, identifies it with the Galois group of the normal closure and of a defining polynomial, so that the count Z(ℚ, G; x) of ArithmeticStatisticsPartV §3.9 can be read in A, and reads the index condition on it.

### 16.1 The Galois group on the embeddings

Let K ⊆ A be an embedded field of degree n. The automorphisms γ of A over ℚ act on the n-element set Hom(K, A) (Mathlib `AlgHom.card`) by τ ↦ γ∘τ (Tau Ceti `AlgEquiv.mulActionAlgHom`). Define the Galois group G_K of K as the image of this action, a subgroup of the permutations of Hom(K, A) (Mathlib `MulAction.toPermHom`). It is the group that the Galois-group restriction of ArithmeticStatisticsPartIV §3.1 uses, there with A an algebraic closure of ℚ and here over every algebraically closed A of characteristic 0; the two agree by (ii). Prove:

- (i) G_K acts transitively on Hom(K, A).
- (ii) Let A₀ be the relative algebraic closure of ℚ in A (Mathlib `algebraicClosure`), an algebraic closure of ℚ, and N ⊆ A₀ the normal closure of K in A₀ (Mathlib `IntermediateField.normalClosure`). Every embedding of K into A takes values in N, and restriction to N induces an isomorphism from Gal(N/ℚ) onto G_K, compatible with the actions on Hom(K, A) = Hom(K, N). In particular #G_K = [N:ℚ], and G_K does not change when A is replaced by A₀, where it is the group of ArithmeticStatisticsPartIV §3.1.
- (iii) Let θ be a primitive element of K (Mathlib `Field.exists_primitive_element`) and f its minimal polynomial over ℚ. Then τ ↦ τ(θ) is a bijection from Hom(K, A) onto the roots of f in A that carries G_K onto the image of the Galois group of f in the permutations of its roots (Mathlib `Polynomial.Gal.galActionHom`). So G_K and the Galois group of f are isomorphic as permutation groups. At A = A₀ this is the identification with the permutation Galois group of a defining polynomial that ArithmeticStatisticsPartIV §3.1 states.
- (iv) A numbering of Hom(K, A) by {1, …, n} makes G_K a transitive subgroup of S_n, determined up to conjugation in S_n by K, and conjugate subgroups for isomorphic embedded fields. For a transitive G ≤ S_n, the condition that this subgroup be conjugate to G is the Galois-group restriction of ArithmeticStatisticsPartIV §3.1 at Γ = G, read in the algebraic closure A₀ by (ii); and K is counted in the count Z(ℚ, G; x) of ArithmeticStatisticsPartV §3.9 exactly when it holds and abs(disc K) ≤ x.
- (v) K is Galois over ℚ if and only if #G_K = n, if and only if G_K acts simply transitively on Hom(K, A).
- (vi) For γ ∈ Aut(A/ℚ), the index ind(K, γ) of EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 is the index, in the sense of ArithmeticStatisticsPartV §3.9, of the element of G_K that γ induces, and every element of G_K is induced by some γ. So, for n ≥ 2, G_K is a transitive group other than the identity, and ind(G_K) is the least value of ind(K, γ) over the γ that move some embedding.

(kluners2005, §1, its opening paragraph, p. 1: a finite extension has Galois group G when the Galois group of its normal closure, acting on the cosets of a point stabilizer, is G. LSABC26: Statements.lean, the docstring of Statements.malle_upper_bound, where the Galois group of the normal closure permutes the embeddings.)

The group is that of ArithmeticStatisticsPartIV §3.1, which identifies it with the permutation Galois group of a polynomial that the completed roadmap PolynomialGaloisGroups builds on Mathlib's `Polynomial.Gal.galActionHom`; this section carries that identification, and the restriction of ArithmeticStatisticsPartIV §3.1, to an arbitrary algebraically closed A of characteristic 0. The properties (i), (ii), (v) and (vi) concern only the index on embeddings of EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 and belong with that roadmap's Layer 1; they are stated here in a section of their own.

Route.

- (i) Let τ, τ′ ∈ Hom(K, A). Both take values in A₀, which is an algebraic closure of ℚ (Mathlib `algebraicClosure.isAlgClosure`) and hence normal over ℚ (Mathlib `IsAlgClosure.normal`). Over a normal extension any two embeddings lie in one orbit of the automorphisms (Tau Ceti `AlgEquiv.isPretransitiveAlgHom`, which extends the isomorphism τ′∘τ⁻¹ from τ(K) onto τ′(K) by Mathlib `AlgHom.liftNormal`), and an automorphism of A₀ extends to one of A (Tau Ceti `AlgEquiv.restrictNormalHom_surjective_of_isAlgClosed`), as in the route of EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1(iii).
- (ii) The images τ(K) are algebraic over ℚ, so they lie in A₀, and N is generated by them (Mathlib `IntermediateField.normalClosure`); N is finite and Galois over ℚ (Mathlib `IsGalois.normalClosure`). Every γ maps N onto N, and restriction from Aut(A/ℚ) onto Gal(N/ℚ) is surjective (Tau Ceti `AlgEquiv.restrictNormalHom_surjective_of_isAlgClosed`, N being normal over ℚ). The action of γ on Hom(K, A) = Hom(K, N) depends only on its restriction to N, and Gal(N/ℚ) acts faithfully on Hom(K, N), as the images of K generate N (Tau Ceti `TauCeti.FieldTheory.faithfulSMul_of_normalClosure_eq_top`). Finally #Gal(N/ℚ) = [N:ℚ] (Mathlib `IsGalois.card_aut_eq_finrank`). The same holds with A₀ in place of A, A₀ being algebraically closed with the same N; so at A and at A₀ the group G_K is the image of Gal(N/ℚ) acting on Hom(K, N) = Hom(K, A₀) = Hom(K, A).
- (iii) An embedding of K = ℚ(θ) is determined by the image of θ, a root of f, and every root is reached (Mathlib `AlgHom.card`). N is the normal closure of ℚ(θ) in A₀, and the Galois group of f is isomorphic to Gal(N/ℚ) compatibly with the actions on the roots (Tau Ceti `TauCeti.galEquivNormalClosure` and `TauCeti.galEquivNormalClosure_apply`); the action of the Galois group of f on its roots is faithful (Mathlib `Polynomial.Gal.galActionHom_injective`). Tau Ceti also indexes Hom(ℚ(θ), N) by the cosets of a root stabiliser, compatibly with the actions (`TauCeti.quotientStabilizerEquivAlgHomSimpleField_smul`).
- (iv) The image of G_K under a numbering e is the image of Aut(A/ℚ) in the permutation representation read through e (Tau Ceti `Equiv.permutationRepresentation`). It is transitive because G_K is, by (i) (Tau Ceti `Equiv.isPretransitive_range_permutationRepresentation_iff`), and a change of numbering conjugates it by an element of S_n (Tau Ceti `Equiv.map_permutationRepresentation_range_conj`). An isomorphism φ : K → K′ gives the bijection τ ↦ τ∘φ⁻¹ from Hom(K, A) onto Hom(K′, A), which commutes with composition by γ. By (ii) the subgroup is, up to conjugation, that of ArithmeticStatisticsPartIV §3.1 with A₀ as the algebraic closure. The description of Z is this with the definition of ArithmeticStatisticsPartV §3.9, which counts the subfields of a fixed algebraic closure of ℚ: A₀ is one.
- (v) K ⊆ N, and K is Galois over ℚ exactly when every embedding maps K onto K, that is N = K, that is [N:ℚ] = n; by (ii) this says #G_K = n. A transitive group on n points has order n exactly when its stabilisers are trivial (Mathlib `MulAction.card_orbit_mul_card_stabilizer_eq_card_group`).
- (vi) The first claim is the definition of EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1, and the second the definition of an image. For n ≥ 2, G_K ≠ 1 by (i), and the index of a permutation is 0 exactly for the identity (EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1(i)); so ind(G_K), the least index of an element of G_K other than the identity, is the least ind(K, γ) over the γ that induce such an element.

Lean: `galoisGroupOnEmbeddings`, the range of Mathlib's `MulAction.toPermHom` for Tau Ceti's action `AlgEquiv.mulActionAlgHom`; the condition of (iv), that some numbering of Hom(K, A) carries G_K onto G, is `HasGaloisGroup`, the numberings acting through Mathlib's `Equiv.permCongrHom`. At A an algebraic closure of ℚ it is the predicate `TauCetiRoadmap.ArithmeticStatisticsPartV.FieldStatistics.HasGaloisType` of ArithmeticStatisticsPartV's file at base field ℚ and the point set {0, …, n − 1}: `Equiv.permCongrHom` e sends π to e∘π∘e⁻¹, so the image of G_K is G exactly when the members of G are the σ with e(γ∘τ) = σ(e(τ)) for some γ and every τ.

*Needs:* EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1; ArithmeticStatisticsPartI §0.7; ArithmeticStatisticsPartIV §3.1; ArithmeticStatisticsPartV §3.9; Mathlib `AlgHom.card`, `MulAction.toPermHom`, `Equiv.permCongrHom`, `algebraicClosure`, `algebraicClosure.isAlgClosure`, `IsAlgClosure.normal`, `AlgHom.liftNormal`, `IntermediateField.normalClosure`, `IsGalois.normalClosure`, `IsGalois.card_aut_eq_finrank`, `Field.exists_primitive_element`, `Polynomial.Gal.galActionHom`, `Polynomial.Gal.galActionHom_injective`, `MulAction.card_orbit_mul_card_stabilizer_eq_card_group`; Tau Ceti `AlgEquiv.mulActionAlgHom`, `AlgEquiv.isPretransitiveAlgHom`, `AlgEquiv.restrictNormalHom_surjective_of_isAlgClosed`, `TauCeti.FieldTheory.faithfulSMul_of_normalClosure_eq_top`, `TauCeti.galEquivNormalClosure`, `TauCeti.galEquivNormalClosure_apply`, `TauCeti.quotientStabilizerEquivAlgHomSimpleField_smul`, `Equiv.permutationRepresentation`, `Equiv.isPretransitive_range_permutationRepresentation_iff`, `Equiv.map_permutationRepresentation_range_conj`.

**Checks.**

- K = ℚ(∛2), f = x³ − 2 with roots ∛2, ζ₃·∛2 and ζ₃²·∛2: G_K is the full symmetric group on the three embeddings, of order 6 = [ℚ(∛2, ζ₃):ℚ] ≠ 3, so K is not Galois, as (v) requires. The automorphism group of K itself is trivial: taking it, acting on Hom(K, A) by composition on the right, as "the Galois group" would give index 0 to every element and make K satisfy Ind(a) for every a, against EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1(iii). The conjugates ℚ(ζ₃·∛2) and ℚ(ζ₃²·∛2) are two further embedded fields with the same group, so Z(ℚ, S₃; x) counts all three once x ≥ 108 = abs(disc K), and Z(ℚ, C₃; x) counts none of them.
- K = ℚ(ζ₇ + ζ₇⁻¹), the cyclic cubic field of discriminant 49: G_K is cyclic of order 3 = n and acts simply transitively, as (v) requires of a Galois field; its two elements other than the identity are 3-cycles, of index 2 by (vi), the value in the Checks of EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1.
- K = ℚ(√2, √3), Galois of degree 4: G_K is a Klein four-group acting simply transitively, each of its three elements other than the identity a product of two disjoint transpositions, of index 2; so ind(G_K) = 2. For the primitive element θ = √2 + √3, of minimal polynomial x⁴ − 10x² + 1, (iii) identifies G_K with the Galois group of that polynomial on its four roots ±√2 ± √3; in a numbering of the embeddings it is the regular Klein group {1, (12)(34), (13)(24), (14)(23)}. The Klein group {1, (12), (34), (12)(34)} is isomorphic to it as a group but not transitive, so by (i) no quartic field has it as its Galois group: the condition of (iv) is one of permutation groups, not of abstract groups.
- K = ℚ: θ = 0, f = x, Hom(K, A) has one element and G_K is the trivial group, of order 1 = n, as (v) requires of ℚ; so ℚ is counted in no Z(ℚ, G; x), whose group G ≠ 1 is transitive of degree at least 2.

### 16.2 The index condition read on the Galois group

Let K ⊆ A be an embedded field of degree n, G_K its Galois group (16.1) and a ∈ ℕ. Then K satisfies Ind(a) (EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1) if and only if every element of G_K other than the identity has index at least a. If n ≥ 2, then G_K ≠ 1, and the condition says a ≤ ind(G_K); consequently, if a ≥ 1 and K satisfies Ind(a), then a(G_K) ≤ 1/a. For K = ℚ the group is trivial and the condition holds for every a, as does Ind(a). Prove in addition:

- (i) If n = p is prime, K satisfies Ind(p − 1) if and only if K is Galois over ℚ, that is G_K is cyclic of order p.
- (ii) If K is Galois over ℚ and p is the least prime dividing n, then ind(G_K) = n − n/p: K satisfies Ind(n − n/p) and not Ind(n − n/p + 1).
- (iii) If G_K is isomorphic to the alternating group A₄ in its action on four points, then ind(G_K) = 2.
- (iv) K satisfies Ind(2) if and only if G_K contains no transposition.
- (v) If n = p is prime, K satisfies Ind(2) if and only if G_K is not the full symmetric group of Hom(K, A).

(LSABC26: Statements.lean, the docstring of Statements.malle_upper_bound, where a is chosen as the minimal index of the group's non-identity elements. kluners2005, Definition 1.1, p. 1, for ind(g), ind(G) and a(G).)

Route.

- By 16.1(vi), ind(K, γ) is the index of the element of G_K that γ induces, every element of G_K arises so, and the index is 0 exactly for the identity permutation (EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1(i)); so K satisfies Ind(a) exactly when no non-identity element of G_K has index below a. For n ≥ 2, G_K ≠ 1 as it is transitive on n points (16.1(i)), and the condition is a ≤ ind(G_K).
- (i) The index of a permutation of p points is at most p − 1, with equality exactly for a p-cycle (one orbit). If every element other than the identity is a p-cycle, the group acts freely and transitively, so has order p (Mathlib `MulAction.card_orbit_mul_card_stabilizer_eq_card_group`), and K is Galois by 16.1(v). Conversely a group of order p acting transitively on p points is generated by a p-cycle, whose nontrivial powers are p-cycles.
- (ii) G_K acts simply transitively (16.1(v)). An element of order o > 1 has n/o cycles, all of length o, and index n − n/o. Its order divides n, so o ≥ p, and an element of order p exists (Mathlib `exists_prime_orderOf_dvd_card`).
- (iii) The elements of A₄ other than the identity are eight 3-cycles and three products of two transpositions, each of index 2.
- (iv) A permutation has index 1 exactly when it is a transposition (Mathlib `Equiv.Perm.cycleType`).
- (v) p divides #G_K (transitivity), so G_K contains an element of order p (Mathlib `exists_prime_orderOf_dvd_card`), which is a p-cycle moving every point. A p-cycle and a transposition generate the full symmetric group in prime degree (Mathlib `Equiv.Perm.closure_prime_cycle_swap`). With (iv).

Lean: `satisfiesIndexCondition_iff_le_malleIndex`, the second form, for every embedded field K of degree at least 2, with ind(G_K) as `malleIndex` of `galoisGroupOnEmbeddings` K and the index of a permutation as `permIndex`.

*Needs:* §16.1; EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1; ArithmeticStatisticsPartV §3.9; Mathlib `Equiv.Perm.cycleType`, `Equiv.Perm.closure_prime_cycle_swap`, `exists_prime_orderOf_dvd_card`, `MulAction.card_orbit_mul_card_stabilizer_eq_card_group`.

**Checks.**

- The quartic case in full: the transitive subgroups of S₄ are, up to conjugation, C₄, V₄, D₄, A₄ and S₄, with ind 2, 2, 1, 2 and 1 (D₄ and S₄ contain a transposition; C₄ contains the square of a 4-cycle, of index 2). So a quartic field satisfies Ind(2) exactly when G_K is C₄, V₄ or A₄, and never Ind(3).
- The quintic case: the transitive subgroups of S₅ are, up to conjugation, C₅, D₅, the Frobenius group of order 20, A₅ and S₅, with ind 4, 2, 2, 2 and 1. This agrees with (i) (Ind(4) only for C₅) and (v) (Ind(2) unless S₅).
- (ii) at the regular actions: C₆ and S₃ in degree 6 have ind 3, the quaternion group Q₈, the dihedral group of order 8 and C₂³ in degree 8 have ind 4, C₉ and C₃² in degree 9 have ind 6. A computation over all subgroups of S₃, S₄ and S₅ generated by two elements confirms (i), (iv) and (v) there.
- ℚ(∛2): G_K = S₃ contains a transposition, so K satisfies Ind(1) and not Ind(2); the cyclic cubic field of discriminant 49 satisfies Ind(2), and (i) at p = 3. Both agree with the Checks of EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1.
- Counting moved points instead of the index would give a 3-cycle the value 3 and make the cyclic cubic field satisfy Ind(3), which EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1(iii) excludes in degree 3.

### Examples

- K = ℚ(ζ₅): Galois of degree 4 with G_K ≅ C₄, so by (ii) ind(G_K) = 4 − 2 = 2: K satisfies Ind(2), and a(G_K) = 1/2.

### Dependencies

16.1 needs EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1, ArithmeticStatisticsPartI §0.7, ArithmeticStatisticsPartIV §3.1 and ArithmeticStatisticsPartV §3.9, with Mathlib and Tau Ceti. 16.2 needs §16.1, EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 and ArithmeticStatisticsPartV §3.9, with Mathlib.

## Layer 17: The forms with an arbitrary exponent, and Malle's upper bound

The second part states its counts with an arbitrary exponent given 𝒮. To compare them with the tree's counts, and to prove some of them without 𝒮, they are stated here as propositions on their parameters. Malle's weak conjecture is one of them in disguise: through the Galois group of Layer 16, the index-condition count is equivalent to the upper half of the weak Malle conjecture for all groups, and given 𝒮 its explicit form gives Malle's upper bound with a written constant.

### 17.1 The five forms as propositions

For naturals d and l ≥ 1 and a real ε, define the following propositions; in each, the fields counted are the embedded fields K ⊆ A, C is a real number chosen before the remaining variables, and the bound is read as in the Conventions.

- Ram(d, ε): there is C such that for every m ≥ 1, at most C·m^ε fields of degree at most d have every prime dividing disc K dividing m.
- Eq(d, ε): there is C such that for every D ≥ 1, at most C·D^ε fields of degree at most d have abs(disc K) = D.
- Bdd(d, ε): there is C such that for every real X ≥ 1, at most C·X^(1+ε) fields of degree at most d have abs(disc K) ≤ X.
- Malle(d, ε): there is C such that for every a ≥ 1 and every real X ≥ 1, the fields of degree at most d with abs(disc K) ≤ X that satisfy Ind(a) number at most C·X^(1/a + ε).
- Tor(d, l, ε): there is C such that every number field K with [K:ℚ] ≤ d has #Cl(K)[l] ≤ C·abs(disc K)^ε, with #Cl(K)[l] the torsion count h_l(K) of ArithmeticStatisticsPartIV §3.1.

These are the forms (a′)–(e′) of EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §13.6 at the parameters (d, ε) and (d, l, ε). (LSABC26: Statements.lean, Statements.card_numberFields_unramified_outside, Statements.card_numberFields_discr_eq, Statements.card_numberFields_discr_le, Statements.malle_upper_bound and Statements.classGroup_torsion_le, in whose form of the fourth the constant may depend on a.)

API:

- Monotonicity: if a form holds at (d, ε), it holds at every (d′, ε′) with d′ ≤ d and ε′ ≥ ε, the bases m, D, X and abs(disc K) being at least 1.
- Ram(d, ε) holds if and only if there is a real C such that U(d, m) has at most C·m^ε elements for every m ≥ 1, since for m ≥ 1 the fields counted are the members of U(d, m) (EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2(i)).
- Ram(d, ε) implies Eq(d, ε) with the same C, since a field with abs(disc K) = D ≥ 1 has every prime dividing disc K dividing D; and Malle(d, ε) implies Bdd(d, ε) with the same C, at a = 1, since every field satisfies Ind(1) (EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1).
- Degrees 0 and 1: at d = 0 nothing is counted and every form holds. At d = 1 the only field counted is ℚ, counted once for every m, X and a and at D = 1 only; so Eq(1, ε) and Tor(1, l, ε) hold for every ε (h_l(ℚ) = 1), Ram(1, ε) and Malle(1, ε) exactly for ε ≥ 0, and Bdd(1, ε) exactly for ε ≥ −1.

The second part relates these forms further and proves them given 𝒮; this roadmap quotes those statements and does not restate them. For ε ≥ 0, Ram(d, ε) implies Malle(d, ε) with a constant independent of a (EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §12.2). For l ≥ 1, Ram(d·l, ε) implies Tor(d, l, ε) (EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §12.3). Given 𝒮 (EffectiveCountsOfNumberFieldsAndClassGroupTorsion §3.1), all five hold for every d, every l ≥ 1 and every ε > 0 (EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §13.6).

Lean: `MalleCountBound`, the proposition Malle(d, ε), with Ind(a) as `SatisfiesIndexCondition` and the fields counted in `embeddedFields`.

*Needs:* EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1, 1.2 and 3.1; ArithmeticStatisticsPartI §0.7; ArithmeticStatisticsPartIV §3.1.

**Checks.**

- Ram(2, 0) is false: by 18.1, U(2, m) has 2^(r+2) elements for even m with r odd prime divisors, which is unbounded; while Eq(2, 0), Bdd(2, 0) and Malle(2, 0) hold (18.1). So the exponent cannot be 0 in Ram, and ε > 0 is the right range for the second part's §13.6. The later section 18.1, which needs this one, is used by this Check only.
- The order of the quantifiers matters: with C chosen after m, Ram(d, ε) would say only that U(d, m) is finite for m ≥ 1, which is Hermite's theorem (EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2(ii)) and holds for every ε.
- Bdd(2, ε) is false for ε < 0: the quadratic fields with abs(disc K) < X number about (6/π²)·X (ArithmeticStatisticsPartV §3.3), more than C·X^(1+ε) for large X.
- Tor(d, 1, ε) holds exactly for ε ≥ 0 when d ≥ 2: h_1(K) = 1, and 1 ≤ C·abs(disc K)^ε for all quadratic K forces ε ≥ 0.

### 17.2 Malle's upper bound with an explicit constant

Assume 𝒮. For every n ≥ 2, every transitive subgroup G ≠ 1 of S_n, every n′ ≥ 1 and every real x ≥ 1, prove

    Z(ℚ, G; x) ≤ A(n, n′)·x^(a(G) + 1/n′),

where Z(ℚ, G; x) is the count of ArithmeticStatisticsPartV §3.9: the fields K of degree n with G_K conjugate to G (16.1(iv)) and abs(disc K) ≤ x, taken in the relative algebraic closure of ℚ in A. Hence, for every ε > 0, the upper clause of MalleWeak(ℚ, G) holds with the constant c₂(ε) = A(n, ⌈1/ε⌉). (LSABC26: Statements.lean, Statements.malle_upper_bound_explicit and its docstring, which attributes the form to Malle; kluners2005, Conjecture 1.3, p. 1, Malle's conjecture in its asymptotic form, whose weak form, that of ArithmeticStatisticsPartV §3.9, is meant here.)

Route.

- The algebraic closure of ℚ in A is an algebraic closure of ℚ (Mathlib `algebraicClosure.isAlgClosure`), and any two are isomorphic over ℚ (Mathlib `IsAlgClosure.equiv`), so Z may be computed in A.
- A field K counted in Z(ℚ, G; x) has G_K conjugate to G (16.1(iv)), so ind(G_K) = ind(G) ≥ 1, the index being a function of the cycle type; by 16.2, K satisfies Ind(ind(G)).
- EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §13.4 at the degree bound n, a = ind(G) and n′ bounds the fields of degree at most n with abs(disc K) ≤ x satisfying Ind(ind(G)) by A(n, n′)·x^(1/ind(G) + 1/n′), and 1/ind(G) = a(G).
- For ε > 0 put n′ = ⌈1/ε⌉ ≥ 1; then 1/n′ ≤ ε and x^(a(G) + 1/n′) ≤ x^(a(G) + ε) for x ≥ 1.

Lean: `malleCount_le_fieldCountConstant_mul_rpow`, the bound for Z(ℚ, G; x), with Z(ℚ, G; x) as `malleCount`, A(n, n′) as `fieldCountConstant`, 𝒮 as `ShortTangentStatement` and a(G) = 1/ind(G) with ind(G) as `malleIndex`.

*Needs:* §§16.1 and 16.2; EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1, 1.2 and 3.1; ArithmeticStatisticsPartV §3.9; EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §13.4; Mathlib `algebraicClosure.isAlgClosure`, `IsAlgClosure.equiv`.

**Checks.**

The tree counts the fields of several groups, with constants it does not write. Each comparison below is of exponents as x grows, and the tree's sections keep their own statuses.

- Abelian groups in their regular action (ArithmeticStatisticsPartV §3.9, abelian discriminant series): the count is asymptotic to c·x^(a)·(log x)^(b−1) with a = 1/(#G·(1 − 1/ℓ)), ℓ the least prime dividing #G, which is a(G) by 16.2(ii). The tree's bound has the smaller exponent for every n′.
- Cyclic groups of prime degree p (ArithmeticStatisticsPartV §3.29, cyclic prime field count): O(x^(1/(p−1))), and a(C_p) = 1/(p − 1): the tree is smaller for every n′.
- Galois fields with group of order n > 4 (ArithmeticStatisticsPartV §3.29, Galois field three eighths bound): O(x^(3/8 + ε)) for every ε > 0, while a(G) = p/(n·(p − 1)) by 16.2(ii). The bound here has exponent at most 3/8 exactly when 1/n′ ≤ 3/8 − p/(n·(p − 1)): for S₃ in its regular action (n = 6, p = 2) exactly when n′ ≥ 24, for groups of order 8 when n′ ≥ 8, for C₉ and C₃² when n′ ≥ 5, for C₇ when n′ ≥ 5.
- A₄ in degree 4 (ArithmeticStatisticsPartV §3.29, quartic torsion counting applications): O(x^(1/2 + a₀ + ε)) with a₀ = 1/(6·(1 − β/log 2)) = 0.27843, β = 0.27824; ind(A₄) = 2 by 16.2(iii), so the exponent here, 1/2 + 1/n′, is at most the tree's exactly when 1/n′ ≤ a₀, that is n′ ≥ 4.
- 2-groups without a transposition in degree 2^k (ArithmeticStatisticsPartV §3.26, thin two group torsion): the count is O(x^(1/2 + ε)) for every ε > 0, and these fields satisfy Ind(2) by 16.2(iv); the second part's §13.4 at a = 2 has exponent 1/2 + 1/n′, so the tree is smaller for every n′.
- Quintic fields with group other than S₅ (ArithmeticStatisticsPartV §3.35): o(x). They satisfy Ind(2) by 16.2(v), and the second part's §13.4 at a = 2 gives exponent 1/2 + 1/n′: the tree is smaller for n′ ≤ 2, and o(x) decides nothing against x^(1/2 + 1/n′) for n′ ≥ 3.
- G = S₂ in degree 2 and G = S₃ in degree 3: a(G) = 1, and the counts are asymptotic to constant multiples of x (ArithmeticStatisticsPartV §§3.3 and 3.35), below A(n, n′)·x^(1 + 1/n′).

### 17.3 The index-condition form is the upper half of the weak Malle conjecture

For every natural d prove that the following are equivalent:

- (a) Malle(d, ε) holds for every ε > 0;
- (b) for every m with 2 ≤ m ≤ d and every transitive subgroup G ≠ 1 of S_m, the upper clause of MalleWeak(ℚ, G) of ArithmeticStatisticsPartV §3.9 holds: for every ε > 0 there is c₂ with Z(ℚ, G; x) ≤ c₂·x^(a(G) + ε) for every x ≥ 1.

Hence the form (d′) of EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §13.6, Malle(d, ε) for every d and every ε > 0, is equivalent to the upper clause of MalleWeak(ℚ, G) for every transitive G ≠ 1. No hypothesis 𝒮 is used. (LSABC26: Statements.lean, Statements.malle_upper_bound and its docstring; kluners2005, Definitions 1.1 and 1.2, p. 1, for the invariants, and Conjecture 1.3, p. 1, the asymptotic form of the conjecture whose weak form is meant here.)

Route.

- (a) ⟹ (b): as in 17.2, the fields counted by Z(ℚ, G; x) have degree m ≤ d and satisfy Ind(ind(G)), so Z(ℚ, G; x) ≤ C·x^(1/ind(G) + ε) = C·x^(a(G) + ε).
- (b) ⟹ (a): fix ε > 0. For each m with 2 ≤ m ≤ d choose representatives of the finitely many conjugacy classes of transitive subgroups G ≠ 1 of S_m, with constants c₂(G) ≥ 0 from (b), and put C = 1 + Σ c₂(G). Let a ≥ 1 and X ≥ 1. The field ℚ contributes 1 ≤ X^(1/a + ε). A field K of degree m with 2 ≤ m ≤ d, abs(disc K) ≤ X and Ind(a) has G_K conjugate to exactly one representative G (16.1(iv)), with ind(G) ≥ a by 16.2, so a(G) ≤ 1/a and K is among the Z(ℚ, G; X) ≤ c₂(G)·X^(1/a + ε) fields counted for G. Summing over the representatives gives the bound C·X^(1/a + ε), with C independent of a. The fields counted are finitely many (Mathlib `NumberField.finite_of_discr_bdd`).

Lean: `forall_malleCountBound_iff_forall_malleWeakUpper`, with the upper clause of MalleWeak(ℚ, G), counted in A, as `MalleWeakUpper`.

*Needs:* §§16.1, 16.2 and 17.1; EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1; ArithmeticStatisticsPartI §0.7; ArithmeticStatisticsPartV §3.9; Mathlib `NumberField.finite_of_discr_bdd`.

**Checks.**

- d ≤ 1: Malle(d, ε) holds for every ε > 0 (nothing is counted at d = 0 and only ℚ at d = 1, 17.1), and (b) is empty.
- d ≤ 3: Malle(3, ε) holds for every ε ≥ 0 without 𝒮 (18.5), so (b) gives the upper clauses of MalleWeak(ℚ, G) for S₂, C₃ and S₃, in agreement with ArithmeticStatisticsPartV §3.9, which records MalleWeak(ℚ, S₃). The later section 18.5, which needs this one, is used by this Check only.
- Klüners' counterexample to the strong form, G = C₃ ≀ C₂ in S₆ (ArithmeticStatisticsPartV §3.9): ind(G) = 2 and the count grows like x^(1/2)·log x, which is at most c₂(ε)·x^(1/2 + ε); the counterexample is compatible with (b) and so with Malle(6, ε). The tree's section states the lower bound only; the upper order is in kluners2005, §2, p. 3: the fields counted are towers over a quadratic field, those over a quadratic field other than ℚ(ζ₃) number about c·x^(1/2), and those over ℚ(ζ₃) are counted by Z(ℚ(ζ₃), C₃; x/27), about c·x^(1/2)·log x.
- The constant independent of a is what the summation gives; the form of the source, with C allowed to depend on a, is equivalent to (b) in the same way, one a at a time.

### Examples

- For G = C₃ in S₃, a(G) = 1/2. Given 𝒮, 17.2 at n′ = 2 gives Z(ℚ, C₃; x) ≤ A(3, 2)·x, while the cyclic cubic fields number about c·x^(1/2) (ArithmeticStatisticsPartV §3.29).

### Dependencies

17.1 needs EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1, 1.2 and 3.1, ArithmeticStatisticsPartI §0.7 and ArithmeticStatisticsPartIV §3.1. 17.2 needs §§16.1 and 16.2, EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1, 1.2 and 3.1, ArithmeticStatisticsPartV §3.9 and EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §13.4, with Mathlib. 17.3 needs §§16.1, 16.2 and 17.1, EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1, ArithmeticStatisticsPartI §0.7 and ArithmeticStatisticsPartV §3.9, with Mathlib.

## Layer 18: The cases that follow from the tree's counts without 𝒮

The tree counts number fields of low degree and bounds class numbers without 𝒮. This layer derives from those counts the cases of the propositions of 17.1, and of the second part's explicit statements, that hold unconditionally, and computes the cubic fields of a fundamental discriminant exactly. Each statement is an implication from the cited sections, which keep their own statuses. The Checks compare the second part's bounds with the tree's bounds whose constants are not written, as exponents.

### 18.1 Degree at most two

Prove, for every algebraically closed field A of characteristic 0:

- (i) For every m ≥ 1, U(2, m) has exactly 2^r elements if m is odd and exactly 2^(r+2) if m is even, where r is the number of odd primes dividing m.
- (ii) For every D ≥ 1, at most two embedded fields of degree at most 2 have abs(disc K) = D, and only ℚ when D = 1.
- (iii) For every real X ≥ 1, at most 2X embedded fields of degree at most 2 have abs(disc K) ≤ X.
- (iv) For every a ≥ 2, ℚ is the only embedded field of degree at most 2 that satisfies Ind(a).

Consequently, without 𝒮, for every d ≤ 2 and every n′ ≥ 1, at most A(d, n′)·m^(1/n′) embedded fields of degree at most d have every prime dividing disc K dividing m, for every m ≥ 1; at most A(d, n′)·D^(1/n′) have abs(disc K) = D, for every D ≥ 1; and, for every real X ≥ 1, at most A(d, n′)·X^(1 + 1/n′) have abs(disc K) ≤ X, of which at most A(d, n′)·X^(1/a + 1/n′) satisfy Ind(a), for every a ≥ 1. These are the bounds that EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §§13.1–13.4 prove given 𝒮; at d = 2 the first follows from (i), since 2^(r+2) ≤ 2^(2^(n′) + 2)·m^(1/n′) ≤ A(2, n′)·m^(1/n′). Moreover Ram(2, ε) holds for every ε > 0, while Eq(2, 0), Bdd(2, 0) and Malle(2, 0) hold. (The statements compared: LSABC26, Statements.lean, the explicit forms Statements.card_numberFields_unramified_outside_explicit, Statements.card_numberFields_discr_eq_explicit, Statements.card_numberFields_discr_le_explicit and Statements.malle_upper_bound_explicit at d = 2.)

Route.

- The quadratic fields correspond to the fundamental discriminants D ≠ 1, each with one embedded field (ArithmeticStatisticsPartV §3.3, count of quadratic fields). A fundamental discriminant is d with d ≡ 1 mod 4 squarefree, or 4d with d ≡ 2 or 3 mod 4 squarefree (Mathlib `Int.isFundamentalDiscr_iff_squarefree`).
- (i) By EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2(i), a quadratic field lies in U(2, m) exactly when every prime dividing its discriminant divides m. For a set T of odd primes dividing m, exactly one sign makes ±∏_(p∈T) p ≡ 1 mod 4 and exactly one makes it ≡ 3 mod 4, and both signs make ±2·∏_(p∈T) p ≡ 2 mod 4. So the odd fundamental discriminants with these primes are 2^r in number, ℚ's discriminant 1 among them, and for even m the even ones add 2^r + 2·2^r.
- (ii) The discriminant is D or −D, and abs(disc K) > 2 for a field of degree at least 2 (Mathlib `NumberField.abs_discr_gt_two`).
- (iii) A quadratic field is ℚ(√k) for a squarefree k ∉ {0, 1} with abs(k) ≤ abs(disc K), and there are at most 2·⌊X⌋ − 1 such k with abs(k) ≤ X; with ℚ, at most 2·⌊X⌋.
- (iv) EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1(iii).
- The inequality: the primes p ≥ 2^(n′) dividing m contribute each p^(1/n′) ≥ 2 to m^(1/n′), and fewer than 2^(n′) primes lie below 2^(n′); and 2^(2^(n′) + 2) ≤ A(2, n′) as the tower is monotone (Tau Ceti `Nat.monotone_tower`). The other three bounds: by (ii)–(iv) the counts are at most 2, at most 2X, and at most 1 for a ≥ 2 (at a = 1 every field satisfies Ind(1)), each within the bound as A(d, n′) ≥ T₄(1) = 65536 and X ≥ 1; for d ≤ 1 only ℚ is counted. Ram(2, ε) for ε > 0 follows with n′ ≥ 1/ε; the other three with C = 2.

*Needs:* §17.1; EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1 and 1.2; ArithmeticStatisticsPartV §3.3; Mathlib `Int.IsFundamentalDiscr`, `Int.isFundamentalDiscr_iff_squarefree`, `NumberField.abs_discr_gt_two`; Tau Ceti `Nat.tower`, `Nat.monotone_tower`.

**Checks.**

- #U(2, m) = 1, 4, 2, 8, 16, 32, 64 at m = 1, 2, 3, 6, 30, 210, 2310; at m = 6 the discriminants are 1, −3, −4, −8, −24, 8, 12 and 24.
- (ii) is attained at D = 8 by ℚ(√2) and ℚ(√−2), and at D = 3 only ℚ(√−3) occurs.
- (iii): the quadratic fields with abs(disc K) ≤ 10 have discriminants −3, −4, −7, −8, 5 and 8, so seven fields with ℚ, within 20; with abs(disc K) ≤ 10⁴ there are 6086 quadratic fields, against (6/π²)·10⁴ = 6079.
- The inequality 2^(r+2) ≤ 2^(2^(n′) + 2)·m^(1/n′) holds for every m < 20000 and n′ ≤ 3 by direct computation; at n′ = 1 it is 2^r ≤ 4·m, as 2^r ≤ m.

### 18.2 Fields of given discriminant in degree at most three

Prove that Eq(3, ε) holds for every ε > 1/2: there is C such that for every D ≥ 1, at most C·D^ε embedded fields of degree at most 3 have abs(disc K) = D. (The statement compared: LSABC26, Statements.lean, Statements.card_numberFields_discr_eq.)

Route. AnalyticNumberTheoryPartII §5.7 at the base ℚ, where abs(disc ℚ) = h₂(ℚ) = 1: for every δ > 0 there is C(δ) bounding the isomorphism classes of fields of degree at most 3 with abs(disc K) = D by C(δ)·D^(1/2 + δ). Each class has at most 3 embedded representatives (ArithmeticStatisticsPartI §0.7). Take δ = ε − 1/2.

*Needs:* §17.1; AnalyticNumberTheoryPartII §5.7; ArithmeticStatisticsPartI §0.7.

**Checks.**

- Against EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §13.2 at d = 3 (A(3, n′)·D^(1/n′), given 𝒮): its exponent 1/n′ is the smaller for every n′ ≥ 2, and the tree's for n′ = 1.
- D = 23: the fields of degree at most 3 with abs(disc K) = 23 are ℚ(√−23) and the three embedded copies of the cubic field of x³ − x − 1 (18.3), four in all. The later section 18.3 is used by this Check only, not by the route.

### 18.3 Cubic fields of a fundamental discriminant

Let F be a quadratic field and D′ = disc F, a fundamental discriminant other than 1 (Mathlib `Int.IsFundamentalDiscr`); every fundamental discriminant D′ ≠ 1 is the discriminant of one quadratic field up to isomorphism, ℚ(√D′) (ArithmeticStatisticsPartV §3.3). Let h₃ = #Cl(F)[3] (ArithmeticStatisticsPartIV §3.1). Prove that exactly 3·(h₃ − 1)/2 embedded cubic fields K ⊆ A have disc K = D′, and that this number is less than 3·abs(D′)^(1/2)·log abs(D′). If moreover D′ < 0 and D′ ∉ {−3, −4}, it is at most (3/(2π))·abs(D′)^(1/2)·(1 + log abs(D′)). (The statement compared: LSABC26, Statements.lean, Statements.card_numberFields_discr_eq_explicit, at d = 3.)

Prove also that a number field K of odd degree that is Galois over ℚ has disc K equal to the square of an integer; in particular so does a cubic field that is Galois over ℚ, its Galois group then cyclic of order 3, which is the case the count uses.

Route.

- *The square discriminant.* Let K be Galois over ℚ of odd degree n, so that Gal(K/ℚ) has n elements σ₁, …, σ_n (Mathlib `IsGalois.card_aut_eq_finrank`), and let b₁, …, b_n be an integral basis of 𝓞_K. K being normal over ℚ, the embeddings of K into A are the σ_j followed by the inclusion of K in A, so δ = det(σ_j(b_i)) lies in K, and disc K = δ² (Mathlib `NumberField.coe_discr`, `Algebra.discr_eq_det_embeddingsMatrixReindex_pow_two`). For ρ ∈ Gal(K/ℚ), ρ(δ) is the same determinant with its columns permuted by σ ↦ ρ∘σ (Mathlib `Matrix.det_permute'`). If ρ has order o, this permutation has n/o cycles, each of length o, which is odd as o divides n; so it is a product of cycles of odd length, an even permutation. Hence ρ(δ) = δ, δ ∈ ℚ (Mathlib `IsGalois.mem_bot_iff_fixed`), and δ, an algebraic integer, lies in ℤ (Mathlib `IsIntegrallyClosed.isIntegral_iff`).
- D′ is not a square (Tau Ceti `TauCeti.Multiquadratic.not_isSquare_discr`, for the discriminant of a quadratic field): by Mathlib `Int.isFundamentalDiscr_iff_squarefree`, D′ is either squarefree with D′ ≡ 1 mod 4, or 4·d with d squarefree and d ≡ 2 or 3 mod 4. A square other than 1 is not squarefree, and 4·d = n² forces d = (n/2)², squarefree only for d = 1 ≡ 1 mod 4. So, by the square discriminant, a cubic K with disc K = D′ is not Galois, and its quadratic resolvent is ℚ(√D′), the discriminant of which is D′ (ArithmeticStatisticsPartV §3.3).
- By ArithmeticStatisticsPartV §3.3 (three torsion of quadratic class groups counts cubic fields), the cubic fields with resolvent ℚ(√D′) and the same discriminant form (h₃ − 1)/2 isomorphism classes, and every cubic field of discriminant D′ is of this kind. A non-Galois cubic field has trivial automorphism group, so each class has three embedded representatives (ArithmeticStatisticsPartI §0.7).
- #Cl[3] ≤ h, the class number (Mathlib `NumberField.classNumber`), and h ≤ 2·abs(D′)^(1/2)·log abs(D′) by ExplicitNumberFields §5.3 (Bordellès' bound at degree 2); so 3·(h₃ − 1)/2 < (3/2)·h₃ ≤ 3·abs(D′)^(1/2)·log abs(D′). For D′ < 0 outside {−3, −4}, ImaginaryQuadraticClassNumber §2.3 gives h ≤ abs(D′)^(1/2)·(1 + log abs(D′))/π.

Lean: `ncard_cubic_embeddedDiscr_eq_discr`, the count and the first bound, for a quadratic field F, with disc K as `embeddedDiscr` and h₃ the number of classes c of F with c³ = 1.

*Needs:* ArithmeticStatisticsPartV §3.3; ArithmeticStatisticsPartI §0.7; ArithmeticStatisticsPartIV §3.1; ExplicitNumberFields §5.3; ImaginaryQuadraticClassNumber §2.3; Mathlib `Int.IsFundamentalDiscr`, `Int.isFundamentalDiscr_iff_squarefree`, `NumberField.classNumber`, `IsGalois.card_aut_eq_finrank`, `NumberField.coe_discr`, `Algebra.discr_eq_det_embeddingsMatrixReindex_pow_two`, `Matrix.det_permute'`, `IsGalois.mem_bot_iff_fixed`, `IsIntegrallyClosed.isIntegral_iff`; Tau Ceti `TauCeti.Multiquadratic.not_isSquare_discr`.

**Checks.**

- D′ = −23: Cl(ℚ(√−23)) has order 3, so h₃ = 3 and there are 3 embedded cubic fields, the conjugates of the field of x³ − x − 1; likewise 3 at −31, −59, −83, −107 and 229 (class number 3).
- D′ = −3299: Cl(ℚ(√−3299)) ≅ ℤ/3 × ℤ/9, of order 27, so h₃ = 9 and there are 12 embedded cubic fields, four isomorphism classes; D′ = −4027: Cl ≅ (ℤ/3)², also 12. At −3299 the two bounds are 1396 and 249.6.
- D′ = −3, −4, 5, 8: h₃ = 1 and no cubic field has these discriminants.
- The square discriminant: the cyclic cubic fields of conductors 7, 9 and 13 have discriminants 49 = 7², 81 = 9² and 169 = 13², and the cyclic quintic field ℚ(ζ₁₁ + ζ₁₁⁻¹) has discriminant 11⁴ = 121², while the non-Galois cubic fields of x³ − x − 1 and x³ − 2 have discriminants −23 and −108, not squares. A square is positive, which for a cubic field (at most one pair of complex embeddings) forces it to be totally real, as it must be: a Galois field of odd degree is totally real, since complex conjugation would otherwise act on its embeddings as an involution without fixed points, impossible on an odd number of points. Odd degree is needed: ℚ(√2) and ℚ(ζ₅), Galois of degrees 2 and 4 with cyclic groups whose generators permute the embeddings by a transposition and a 4-cycle, odd permutations, have discriminants 8 and 125, not squares. In even degree the discriminant of a Galois field is a square exactly when every translation of its Galois group is even, which fails exactly when its Sylow 2-subgroups are cyclic and nontrivial: ℚ(√2, √3), with group C₂ × C₂, has discriminant 8·12·24 = 2304 = 48².
- D′ must be fundamental: −108 is not (−108 = 4·(−27) with −27 ≡ 1 mod 4), and ℚ(∛2) has discriminant −108 although ℚ(√−108) = ℚ(√−3) has h₃ = 1, which would give 0; and 49 is not, the cyclic cubic field of discriminant 49 being Galois.
- Counting isomorphism classes instead of embedded fields would give (h₃ − 1)/2, a third of the count: the cubic field of discriminant −23 has three embedded copies in A.
- Against EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §13.2 at d = 3, given 𝒮: A(3, n′)·abs(D′)^(1/n′) has the smaller exponent for n′ ≥ 3; at n′ = 2 the exponents agree and the bound here carries the factor log abs(D′).

### 18.4 Fields of bounded discriminant

Prove that Bdd(d, 0) holds for every d ≤ 5, and that Bdd(d, ε) holds for every d ≥ 2 and every ε ≥ (d − 2)/4. (The statement compared: LSABC26, Statements.lean, Statements.card_numberFields_discr_le.)

Route.

- d ≤ 5: for each n ∈ {2, 3, 4, 5} the isomorphism classes of fields of degree n with abs(disc K) ≤ X are asymptotic to c_n·X (ArithmeticStatisticsPartV §3.35), so at most 2·c_n·X beyond some X_n; below X_n they are finitely many (Mathlib `NumberField.finite_of_discr_bdd`), at most N_n·X for X ≥ 1. Each class has at most n embedded representatives (ArithmeticStatisticsPartI §0.7), and ℚ adds 1 ≤ X.
- d ≥ 2: for each n with 2 ≤ n ≤ d, the classes number O(X^((n+2)/4)) (ArithmeticStatisticsPartV §3.28, Schmidt field count bound), and X^((n+2)/4) ≤ X^(1 + (d−2)/4) for X ≥ 1; then monotonicity in ε (17.1).

*Needs:* §17.1; ArithmeticStatisticsPartV §§3.28 and 3.35; ArithmeticStatisticsPartI §0.7; Mathlib `NumberField.finite_of_discr_bdd`.

**Checks.**

Against EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §13.3, A(d, n′)·X^(1 + 1/n′) given 𝒮, compared through the exponents of the counts in exact degree n:

- For n ≤ 5 the tree's exponent 1 is smaller than 1 + 1/n′ for every n′.
- For n ≥ 6 every exponent of the tree exceeds 1 + 1/n′ when n′ ≥ 2: Schmidt's (n + 2)/4 ≥ 2; Lemke Oliver and Thorne's 1.564·(log n)² ≥ 1.564·(log 6)² = 5.02, their mixed-trace exponent d·r ≥ 6 and their two-generator exponent 2d − d(d−1)(d+4)/(6n) > (4d − 4)/3 ≥ 4, where d ≥ 4 is least with binom(d+2, 2) ≥ 2n + 1, so that d(d+1) ≤ 4n (ArithmeticStatisticsPartV §3.28); and EffectiveBoundsPartII §5.6's Q·(log n)³ ≥ 3·(log 4)³ = 7.99. So for every n ≥ 6 the second part's bound has the smaller exponent.
- At n′ = 1 the comparison is 1 + 1/n′ = 2: Schmidt's exponent ties at n = 6 and exceeds 2 from n = 7. Lemke Oliver and Thorne's asymptotic exponent c·(log n)², valid for n ≥ n₀(c) with c > 1/(4·(log 2)²), is (log₂ n)²/4 = 1.67, 1.97 and 2.25 at c's limit for n = 6, 7, 8: from n = 8 every exponent exceeds 2, while for n = 6, 7 the comparison depends on n₀(c).
- d = 2: Bdd(2, 0) is also 18.1(iii), with the constant 2; the tree's asymptotic constant there is 6/π².

### 18.5 The index condition in degree at most three

Prove that Malle(3, 0) holds: there is C such that for every a ≥ 1 and every real X ≥ 1, at most C·X^(1/a) embedded fields of degree at most 3 with abs(disc K) ≤ X satisfy Ind(a). Hence Malle(3, ε) for every ε ≥ 0, and by 17.3 the upper clauses of MalleWeak(ℚ, G) for G = S₂, C₃ and S₃ hold without 𝒮. (The statement compared: LSABC26, Statements.lean, Statements.malle_upper_bound.)

Route.

- a = 1: Bdd(3, 0) (18.4).
- a = 2: a quadratic field fails Ind(2) (EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1(iii)), and a cubic field satisfies it exactly when it is cyclic (16.2(i)). The cyclic cubic fields with abs(disc K) ≤ X number O(X^(1/2)) (ArithmeticStatisticsPartV §3.29, cyclic prime field count at p = 3), each Galois with one embedded copy (ArithmeticStatisticsPartI §0.7); with ℚ, at most C₂·X^(1/2).
- a ≥ 3: only ℚ (EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1(iii)), and 1 ≤ X^(1/a).
- C is the largest of the three constants.

*Needs:* §§16.2, 17.1, 17.3 and 18.4; EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1; ArithmeticStatisticsPartV §3.29; ArithmeticStatisticsPartI §0.7.

**Checks.**

- Against EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §13.4 at d = 3 and a = 2, A(3, n′)·X^(1/2 + 1/n′) given 𝒮: the tree's exponent 1/2 is the smaller for every n′.
- Degree 4 does not follow this way: the quartic fields satisfying Ind(2) are those with group C₄, V₄ or A₄ (the Checks of 16.2), and the tree's bound for A₄, O(X^(1/2 + a₀ + ε)) with a₀ = 0.27843 (ArithmeticStatisticsPartV §3.29), gives the case a = 2 of Malle(4, ε) only for ε > a₀.

### 18.6 Class-group torsion

For every natural d and every l ≥ 1 prove:

- (i) Every number field K with [K:ℚ] ≤ d has #Cl(K)[l] ≤ h_K ≤ 4^d·abs(disc K) ≤ B(d, l, 1)·abs(disc K), the bound of EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §13.5 at n′ = 1, without 𝒮.
- (ii) Tor(d, l, ε) holds for every ε ≥ 1, and for every ε > 1/2.

(The statements compared: LSABC26, Statements.lean, Statements.classGroup_torsion_le_explicit and Statements.classGroup_torsion_le.)

Route.

- (i) Cl(K)[l] is a subgroup of the class group, of order h_K (Mathlib `NumberField.classNumber`; ArithmeticStatisticsPartIV §3.1); h_K ≤ abs(disc K)·4^[K:ℚ] (Tau Ceti `NumberField.classNumber_le_bound`); and 4^d ≤ B(d, l, 1) = T₄(2^(2^((d·l + 41)²))) as the tower is monotone (Tau Ceti `Nat.monotone_tower`).
- (ii) ε ≥ 1: (i) with C = 4^d. ε > 1/2: h_K ≤ (2^(n−1)/(n−1)!)·abs(disc K)^(1/2)·(log abs(disc K))^(n−1) with n = [K:ℚ] (ExplicitNumberFields §5.3, Bordellès' bound), and (log y)^(n−1) ≤ C(d, δ)·y^δ for y ≥ 1, n ≤ d and δ = ε − 1/2 > 0.

*Needs:* §17.1; ArithmeticStatisticsPartIV §3.1; ExplicitNumberFields §5.3; EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2; Mathlib `NumberField.classNumber`; Tau Ceti `NumberField.classNumber_le_bound`, `Nat.tower`, `Nat.monotone_tower`.

**Checks.**

Against EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §13.5, B(d, l, n′)·D_K^(1/n′) given 𝒮, for K of degree n:

- The bound 4^n·D_K of (i) is at most the second part's exactly when D_K^(1 − 1/n′) ≤ B(d, l, n′)/4^n, and Bordellès' bound exactly when (2^(n−1)/(n−1)!)·D_K^(1/2 − 1/n′)·(log D_K)^(n−1) ≤ B(d, l, n′): explicit inequalities, true for D_K below a tower of four exponentials.
- AnalyticNumberTheoryPartII §5.7 at the base ℚ, h_K ≤ C·D_K^(1/2)·(1 + log D_K)^(n−1): the second part's exponent 1/n′ is the smaller for n′ ≥ 3, equal for n′ = 2, where the tree's bound carries the factor (1 + log D_K)^(n−1), and larger for n′ = 1.
- The block "Arithmetic lattice and torsion inputs" of ArithmeticStatisticsPartV. At l = 2: against its two-torsion power saving, h₂(K) ≪ D_K^(1/2 − 1/(2n) + ε) for n ≥ 3, the second part's exponent 1/n′ is at most the tree's for every ε > 0 exactly when n′ ≥ 3, and against its cubic two-torsion bound, h₂(K) ≪ D_K^(a₀ + ε) with a₀ = 0.27843, exactly when n′ ≥ 4; its genus comparison at the base ℚ, h₂(K) ≪ D_K^ε for quadratic K, is smaller for every n′, and gives Tor(2, 2, ε) for every ε > 0. For every l: its relative small-split-prime bound at the base ℚ, for a field of degree N ≥ 2 and l-torsion (written ℓ there) with M ≥ 1 completely split primes of norm below D^θ, θ < 1/(4l(N − 1)) ≤ 1/4, is at least D^(1/2 − θ + ε), so the second part's exponent is the smaller for n′ ≥ 4, and for n′ = 3 when l(N − 1) ≥ 2, the larger for n′ = 1, while n′ = 2 depends on θ and M.
- Imaginary quadratic data: #Cl(K)[2] = 2^(t−1) with t the number of primes dividing disc K, with values 2, 4, 8, 16 at disc K = −15, −84, −420, −5460; #Cl(K)[3] = 3 at −23 and 9 at −3299.
- l = 1: #Cl(K)[1] = 1, and (i) reads 1 ≤ B(d, 1, 1)·D_K.

### Examples

- K = ℚ(√−5): h_K = 2 = #Cl(K)[2], within 4²·20 = 320 of (i) and within (2/1)·√20·log 20 = 26.8 of Bordellès' bound.

### Dependencies

18.1 needs §17.1, EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1 and 1.2 and ArithmeticStatisticsPartV §3.3, with Mathlib and Tau Ceti. 18.2 needs §17.1, AnalyticNumberTheoryPartII §5.7 and ArithmeticStatisticsPartI §0.7. 18.3 needs ArithmeticStatisticsPartV §3.3, ArithmeticStatisticsPartI §0.7, ArithmeticStatisticsPartIV §3.1, ExplicitNumberFields §5.3 and ImaginaryQuadraticClassNumber §2.3, with Mathlib and Tau Ceti. 18.4 needs §17.1, ArithmeticStatisticsPartV §§3.28 and 3.35 and ArithmeticStatisticsPartI §0.7. 18.5 needs §§16.2, 17.1, 17.3 and 18.4, EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1, ArithmeticStatisticsPartV §3.29 and ArithmeticStatisticsPartI §0.7. 18.6 needs §17.1, ArithmeticStatisticsPartIV §3.1, ExplicitNumberFields §5.3 and EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2, with Mathlib and Tau Ceti.

## Worked examples

- *Generators.* For a number field K of degree n with a real place w₀, EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §9.1, at k = ℚ, generates K by a relative minimum α with h(α) ≤ 1 + log D_K/(2n) whose conjugates other than the one at w₀ are at most e^(−1) in absolute value. For a field with no real place it generates K only over a subfield k whose image under an embedding defining w₀ is not real, and the two conjugates of α at w₀ have absolute value at least 1: at K = ℚ(i) the subfield k = ℚ is excluded, the box of that section containing the minimum α = 1, with ℚ(1) ≠ K. The tree's generators are small at every conjugate instead: a trace-zero integral element of Euclidean length O_n(D_K^(1/(2n−2))), generating K when K has no proper intermediate field (ArithmeticStatisticsPartV §3.28, small trace zero element); Hunter's θ ∉ ℚ with Σ_σ abs(σθ)² ≤ Tr(θ)²/n + Γ·(D_K/n)^(1/(n−1)) (NumberFieldEnumeration §1.3); and ⌊n/2⌋ + 1 independent integers of house at most rd(K) (EffectiveBoundsPartII §0.3). In height, for a field with a real place, the second part's §9.1 has the slope 1/(2n) in log D_K with the constant 1, against 1/(2n − 2) with an unwritten constant for the trace-zero element; what it adds is that its generator is a relative minimum, the property the second part's §8.3 uses. At K = ℚ(√2): that section's α = 3 + 2√2 has h(α) = 0.881 ≤ 1.520, and Hunter's θ = √2 has Σ abs(σθ)² = 4.
- *Fields counted by the Galois group.* The cubic field of x³ − x − 1 has G_K = S₃ (16.1), ind(G_K) = 1 and a(G_K) = 1; it satisfies Ind(1) only, and it is one of the three embedded fields of discriminant −23 of 18.3. Given 𝒮, 17.2 at G = S₃ and n′ = 1 bounds the cubic fields with group S₃ and abs(disc K) ≤ x by A(3, 1)·x².

## Downstream consumers

Its statements serve three kinds of later work:

- a roadmap bounding discriminants under restricted ramification can cite 14.1, sharper than the second part's bound and Serre's bound for an arbitrary extension, and exact on the classical examples;
- a roadmap that proves 𝒮 obtains, through 17.2, Malle's upper bound over ℚ with a written constant for every transitive group;
- a comparison of explicit bounds for varieties with good reduction outside M with the number of fields unramified outside M can use the explicit count of 15.2, which needs no 𝒮.

## Scope and ownership

This roadmap owns:

- the sharp bound for the root discriminant under restricted ramification and its comparison with the other discriminant bounds (14.1, 14.2);
- the two-sided bound for the explicit Hermite count, the explicit count of fields unramified outside m without 𝒮, and the comparison of the Hermite count with the constants A(d, n) (15.1–15.3);
- the Galois group of an embedded field on its embeddings over an arbitrary A, with its transitivity, its isomorphism with the Galois group of the normal closure, its identification with the Galois group of a defining polynomial and with the group of the Galois-group restriction and of the counts Z(ℚ, G; x) of the tree, the characterisation of Galois fields by its order, and the reading of the index condition on it (16.1, 16.2);
- the five forms with an arbitrary exponent as propositions, Malle's upper bound with an explicit constant given 𝒮, and the equivalence of the index-condition form with the upper half of the weak Malle conjecture (17.1–17.3);
- the cases proved without 𝒮: degree at most two, fields of given and of bounded discriminant, cubic fields of a fundamental discriminant with the square discriminant of a Galois cubic field, the index condition in degree at most three, and class-group torsion (18.1–18.6).

Three of these sections hold statements that belong with another roadmap and are stated here in sections of their own. 14.1 sharpens EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §10.1, by the same route, and belongs with it, in that roadmap's Layer 10. 15.1 is a property of the explicit Hermite count of the completed roadmap EffectiveBounds (its Layer 2), realised in Tau Ceti as `NumberField.hermiteCountBound`. The parts (i), (ii), (v) and (vi) of 16.1 concern only the index on embeddings of EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1, and belong with that roadmap's Layer 1.

It leaves to other roadmaps and to the libraries:

- the counted objects, the index on embeddings, the sets U(d, m), the constants and the proposition 𝒮: stated by EffectiveCountsOfNumberFieldsAndClassGroupTorsion (its §§1.1, 1.2 and 3.1); the counts compared, their deductions and the bound compared in 14.2: stated by EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII (its §§10.1, 12.2, 12.3 and 13.1–13.6); the generating relative minimum of the worked examples, and its use: stated by EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §§9.1 and 8.3;
- Malle's invariants, the counts Z(ℚ, G; x) and the weak and strong Malle conjectures: stated by ArithmeticStatisticsPartV §3.9; the counts of quadratic, cubic and quintic fields, Schmidt's bound and the counts of fields with a given group: stated by ArithmeticStatisticsPartV §§3.3, 3.26, 3.28, 3.29 and 3.35; the field count of given discriminant in degree at most three: stated by AnalyticNumberTheoryPartII §5.7;
- embedded fields and their isomorphism classes: stated by ArithmeticStatisticsPartI §0.7; the torsion counts h_l(K), and the Galois group of a number field acting on its embeddings into an algebraic closure of ℚ with its identification with the permutation Galois group of a defining polynomial: stated by ArithmeticStatisticsPartIV §3.1; Bordellès' class-number bound: stated by ExplicitNumberFields §5.3; the class-number bound for imaginary quadratic fields: stated by ImaginaryQuadraticClassNumber §2.3;
- Serre's bound for Galois extensions: stated by ExplicitNumberFields §0.7, which the Checks of 14.2 compare with 14.1 and which this roadmap does not restate;
- the finiteness of fields of bounded degree unramified outside a finite set: stated by ArithmeticGaloisDuality §R02.3.1 and FaltingsFinitenessAndIsogenyTheorems §R28.1.4, which count nothing;
- Hermite's theorem with Mathlib's degree and Minkowski bounds, root discriminants, differents, ramification and inertia, Chebyshev's ψ and lcm(1, …, n), Stirling's bounds, permutation cycle types, the generation of S_p and fundamental discriminants: already in Mathlib; the explicit Hermite count, the class-number bound h_K ≤ 4^n·D_K, the divisibility of the discriminant through the ramified primes, root discriminants in towers, the wild bound for the different, the action of automorphisms on embeddings by composition, its transitivity over a normal extension and its faithfulness when the images generate, permutation representations read through a numbering of the points and their conjugacy under a change of numbering, the extension of automorphisms of a normal subfield to an algebraically closed field, the comparison of the Galois group of a minimal polynomial with that of the normal closure, the fact that the discriminant of a quadratic field is not a square, the divisors of lcm(1, …, n), and towers of twos: already in Tau Ceti.

It does not plan: the proof of 𝒮; counting and torsion statements over a base field other than ℚ; the lower clause of the weak Malle conjecture or its strong form; the comparison of the second part's count of fields unramified outside m with explicit bounds for varieties with good reduction, which belongs with the comparison section of that family; and records of the source development's imports, which are not mathematics. No other roadmap of the tree compares the second part's statements with the tree's counts, states the size of the explicit Hermite count, or states a root-discriminant bound under restricted ramification with the floored wild term; the weak Malle conjecture occurs only in ArithmeticStatisticsPartV §3.9, where it is a hypothesis.

## Exact supplier contracts

### From Mathlib

- Hermite's theorem: `NumberField.hermiteTheorem.rankOfDiscrBdd` (D_N = max(1, ⌊log(9N/4)/log(3π/4)⌋)), `NumberField.hermiteTheorem.boundOfDiscBdd` (√N·2^(D_N) + 1), `NumberField.hermiteTheorem.rank_le_rankOfDiscrBdd` (a field with abs(disc K) ≤ N has degree at most D_N), `NumberField.finite_of_discr_bdd` (inside a field of characteristic 0, the number fields with abs(disc K) ≤ N form a finite set).
- Discriminants and ramification: `NumberField.discr`, `NumberField.rootDiscr` (abs(disc K)^(1/[K:ℚ])), `NumberField.abs_discr_gt_two`, `Algebra.IsUnramifiedIn` (every prime above the given one is unramified), `dvd_differentIdeal_iff` (a prime divides the different exactly when it is ramified, for separable fraction fields), `Ideal.sum_ramification_inertia_eq_finrank` (the fundamental identity for a finite flat extension of domains), `Int.IsFundamentalDiscr`, `Int.isFundamentalDiscr_iff_squarefree`, `NumberField.classNumber`.
- Arithmetic functions and bounds: `Nat.log`, `Nat.lcmUpto`, `Chebyshev.psi_eq_log_lcmUpto`, `Nat.primeFactors`, `Nat.lcmUpto_dvd_factorial` (lcm(1, …, n) divides n!), `Nat.factorization_lcmUpto` (the multiplicity of a prime p in lcm(1, …, n) is ⌊log_p n⌋), `Nat.factorization_factorial` (Legendre's formula), `Nat.choose_le_two_pow`, `Stirling.stirlingSeq'_antitone`, `Stirling.stirlingSeq_one`, `Stirling.le_factorial_stirling` (√(2πn)·(n/e)^n ≤ n!), `Real.pi_gt_three`, `Real.pi_lt_d2`, `Real.logb`.
- Fields and Galois theory: `AlgHom.card`, `algebraicClosure` with `algebraicClosure.isAlgClosure`, `IsAlgClosure.equiv`, `IsAlgClosure.normal` (an algebraic closure is normal), `AlgHom.liftNormal` (an embedding into a normal extension extends to an automorphism), `IntermediateField.normalClosure` (the compositum of the images of the embeddings) with `IsGalois.normalClosure` (it is Galois over a field of characteristic 0), `IsGalois.card_aut_eq_finrank`, `Field.exists_primitive_element`, `Polynomial.Gal.galActionHom` with `Polynomial.Gal.galActionHom_injective`, `IsGalois.mem_bot_iff_fixed` (in a finite Galois extension the elements fixed by every automorphism are those of the base), `IsIntegrallyClosed.isIntegral_iff`, `NumberField.coe_discr` (disc K is the discriminant of an integral basis), `Algebra.discr_eq_det_embeddingsMatrixReindex_pow_two` (a discriminant is the square of the determinant of the embeddings applied to the basis, the embeddings taken into an algebraically closed field), `Matrix.det_permute'`.
- Permutation groups: `MulAction.toPermHom` (the permutation representation of an action), `Equiv.permCongrHom` (a bijection α ≃ β transports permutations of α to permutations of β, as a group isomorphism), `Equiv.Perm.cycleType`, `Equiv.Perm.closure_prime_cycle_swap` (a cycle of full support and a transposition generate S_p in prime degree), `exists_prime_orderOf_dvd_card` (Cauchy), `MulAction.card_orbit_mul_card_stabilizer_eq_card_group`.

### From Tau Ceti

- The explicit Hermite count, in TauCeti/NumberTheory/EffectiveBounds/HermiteCount/Basic.lean: `NumberField.coeffBoundOfDiscrBdd`, `NumberField.hermiteCountBound` ((2C + 1)^(D + 1)·D), `NumberField.hermiteCountBound_mono`, and `NumberField.ncard_setOf_finiteDimensional_abs_discr_le_le` (inside a field of characteristic 0, the set of number fields with abs(disc K) ≤ N has `Set.ncard` at most H(N), its finiteness being Mathlib's `NumberField.finite_of_discr_bdd`).
- `NumberField.classNumber_le_bound` (h_F ≤ abs(disc F)·4^[F:ℚ]), in TauCeti/NumberTheory/EffectiveBounds/ClassNumber/Basic.lean.
- Discriminants: `TauCeti.NumberField.ramifiedSupport`, `TauCeti.NumberField.mem_ramifiedSupport_iff_exists` and `TauCeti.NumberField.natAbs_discr_dvd_absNorm_factorial_mul_prod_ramifiedSupport_mul_natAbs_discr_pow`, in TauCeti/NumberTheory/NumberField/Discriminant/RamifiedSupport/; `TauCeti.NumberField.rootDiscr_eq_mul_rpow_absNorm_differentIdeal` (TauCeti/NumberTheory/NumberField/Discriminant/Tower.lean); `TauCeti.NumberField.rootDiscr_le_of_extension` (TauCeti/NumberTheory/NumberField/Discriminant/Basic.lean); the wild bound `IsDedekindDomain.HeightOneSpectrum.multiplicity_differentIdeal_le_ramificationIdx_sub_one_add_multiplicity_span` (TauCeti/NumberTheory/NumberField/LocalGlobal/Different/Wild.lean), which realises the exact wild exponent bound of the completed roadmap NumberFieldArithmetic.
- `Nat.tower` and `Nat.monotone_tower` (TauCeti/Data/Nat/Tower.lean).
- `Nat.dvd_lcmUpto_iff` (a natural number divides lcm(1, …, n) exactly when each of its prime-power divisors is at most n; TauCeti/NumberTheory/LcmUpto.lean).
- `TauCeti.Multiquadratic.not_isSquare_discr` (the discriminant of a quadratic field is not a square; TauCeti/NumberTheory/Multiquadratic/Quadratic/Discriminant.lean).
- The action of automorphisms on embeddings: `AlgEquiv.mulActionAlgHom` (M ≃ₐ[F] M acts on L →ₐ[F] M by composition; TauCeti/Algebra/GroupAction/AlgHom.lean); `AlgEquiv.isPretransitiveAlgHom` (over a normal M/F any two embeddings lie in one orbit) and `TauCeti.FieldTheory.faithfulSMul_of_normalClosure_eq_top` (the action is faithful when the images of L generate M), in TauCeti/FieldTheory/Normal/Embeddings.lean; `AlgEquiv.restrictNormalHom_surjective_of_isAlgClosed` (restriction from an algebraically closed field onto a normal subfield is surjective; TauCeti/FieldTheory/IsAlgClosed/Automorphism.lean); `Equiv.permutationRepresentation` (the permutation representation of an action read through a numbering e of the points, Mathlib's `Equiv.permCongrHom` e after `MulAction.toPermHom`), with `Equiv.isPretransitive_range_permutationRepresentation_iff` (its image is transitive exactly when the action is) and `Equiv.map_permutationRepresentation_range_conj` (two numberings give images conjugate by the re-indexing permutation), in TauCeti/Algebra/GroupAction/PermutationRepresentation.lean; `TauCeti.galEquivNormalClosure` with `TauCeti.galEquivNormalClosure_apply` (the Galois group of the minimal polynomial of x, when it splits in E, is isomorphic to the automorphism group of the normal closure of F(x) in E, compatibly with the roots; TauCeti/FieldTheory/GaloisGroups/NormalClosure.lean) and `TauCeti.quotientStabilizerEquivAlgHomSimpleField_smul` (the embeddings of F(x) into that normal closure are indexed equivariantly by the cosets of a root stabiliser; TauCeti/FieldTheory/GaloisGroups/Embeddings.lean).

### From TauCetiRoadmap.EffectiveCountsOfNumberFieldsAndClassGroupTorsion

- §1.1: the index ind(K, γ) of an automorphism of A on the embeddings of an embedded field, the index in the sense of ArithmeticStatisticsPartV §3.9 of the permutation τ ↦ γ∘τ of Hom(K, A), 0 exactly when γ fixes every embedding; the condition Ind(a), with Ind(1) for every field and Ind(a) for no a ≥ [K:ℚ] ≥ 2.
- §1.2: unramifiedness outside m, characterised for m ≥ 1 by the primes dividing the discriminant; the sets U(d, m), with U(d, 1) = {ℚ} for d ≥ 1 and finite for m ≥ 1; the constants A(d, n) and B(d, l, n) = A(d·l + 1, n), with A(d, 0) = 65536.
- §3.1: the proposition 𝒮, assumed in 17.2, in the closing paragraph of 15.3 that quotes the second part's §13.3, and in the remark of 17.1 that quotes the second part's §13.6.

### From TauCetiRoadmap.EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII

- §10.1: the bound log rd(L) ≤ log rd(K) + (1/[K:ℚ])·Σ_(v∈S) log N(v) + log lcm(1, …, n), with log lcm(1, …, n) ≤ 6n, and its forms over ℚ; compared in 14.2.
- §12.2: the statement Cnt(d, C, ε) and its three counts; §12.3: h_l(K) ≤ l^l·#U([K:ℚ]·l, l·D_K) and its corollary under Cnt.
- §§13.1–13.3: given 𝒮, for n ≥ 1, at most A(d, n)·m^(1/n) embedded fields of degree at most d have every prime dividing their discriminant dividing m ≥ 1, at most A(d, n)·D^(1/n) have abs(disc K) = D ≥ 1, and at most A(d, n)·X^(1 + 1/n) have abs(disc K) ≤ X for real X ≥ 1; compared with the Hermite count in 15.3, stated for d ≤ 2 without 𝒮 in 18.1, and compared in the Checks of 15.2 and 18.2–18.4.
- §13.4: given 𝒮, for a, n ≥ 1 and real X ≥ 1, at most A(d, n)·X^(1/a + 1/n) embedded fields of degree at most d with abs(disc K) ≤ X satisfy Ind(a), applied in the route of 17.2 with d the degree of the permutation group G, a = ind(G) and n′ in place of n; §13.5: given 𝒮, #Cl(K)[l] ≤ B(d, l, n)·abs(disc K)^(1/n) for [K:ℚ] ≤ d and l, n ≥ 1, named in 18.6(i) and compared in its Checks; §13.6: given 𝒮, the forms (a′)–(e′) for every d and ε > 0, with C independent of a in (d′).

### From TauCetiRoadmap.ArithmeticStatisticsPartI

- §0.7, *Discriminant-ordered fields*: embedded number fields in a field of characteristic 0, and the count of embedded representatives, n/#Aut(K/ℚ) for a class of degree n in an algebraically closed field.

### From TauCetiRoadmap.ArithmeticStatisticsPartIV

- §3.1, *Field counts and class-group statistics*: h_m(K) = #{c ∈ Cl(K) : c^m = 1}, with Mathlib's `ClassGroup`; and the Galois-group restriction: for a transitive Γ ≤ S_n, the image of Gal(ℚ̄/ℚ), acting by composition on the n embeddings K → ℚ̄ (Mathlib `MulAction.toPermHom`), is conjugate to Γ under some numbering of the embeddings, this image being the permutation Galois group of the minimal polynomial of a primitive element; the group G_K of 16.1 at A = ℚ̄.

### From TauCetiRoadmap.ArithmeticStatisticsPartV

- §3.3, *Quadratic resolvents and mean three-torsion*: quadratic fields correspond to the fundamental discriminants D ≠ 1; the quadratic resolvent of a non-Galois cubic field K₃ is ℚ(√Disc(K₃)); the nowhere totally ramified cubic fields with resolvent K₂, equivalently those with Disc(K₃) = Disc(K₂), form (h₃(K₂) − 1)/2 isomorphism classes.
- §3.9, *Malle predictions and their cyclotomic obstruction*: ind(g), ind(G), a(G) for a transitive G ≠ 1 in S_n, with ind(g) = #support(g) − #cycles(g); the count Z(ℚ, G; x) in a fixed algebraic closure; the upper clause of MalleWeak(ℚ, G): for every ε > 0 a constant c₂(ε) with Z(ℚ, G; x) ≤ c₂(ε)·x^(a(G) + ε); and the predicate of its file `TauCetiRoadmap.ArithmeticStatisticsPartV.FieldStatistics.HasGaloisType`, that a numbering of the embeddings into an algebraic closure carries the image of its automorphisms onto a given permutation group, which `HasGaloisGroup` repeats in an arbitrary A.
- §3.28, *Small generators and mixed-trace field bounds*: Schmidt's bound O_n(X^((n+2)/4)) for the classes of degree n ≥ 2 with absolute discriminant at most X.
- §3.29, *Special Galois types and weighted quartic bounds*: the cyclic fields of prime degree p number O(X^(1/(p−1))).
- §3.35, *All fields of degree at most five*: for n ∈ {2, 3, 4, 5}, the classes of degree n with discriminant at most X are asymptotic to c_n·X.

### From TauCetiRoadmap.AnalyticNumberTheoryPartII

- §5.7, *Uniform small-degree field-discriminant count*: at the base ℚ, for every δ > 0, the classes of fields of degree at most 3 with abs(disc K) = n number at most C(δ)·n^(1/2 + δ).

### From TauCetiRoadmap.ExplicitNumberFields

- §5.3, *Regulator-free class-number bounds*: Bordellès' bound h_K ≤ (2^(n−1)/(n−1)!)·D_K^(1/2)·(log D_K)^(n−1) for every number field of degree n ≥ 1.

### From TauCetiRoadmap.ImaginaryQuadraticClassNumber

- §2.3: h(D) ≤ abs(D)^(1/2)·(1 + log abs(D))/π for every negative fundamental discriminant D ≠ −3, −4.

### Used in Checks only

- ExplicitNumberFields §0.7, Serre's bound for Galois extensions; ArithmeticStatisticsPartV §§3.26 and 3.29 (Galois field three eighths bound, quartic torsion counting applications) and §3.9 (abelian discriminant series), and its block "Arithmetic lattice and torsion inputs"; ArithmeticStatisticsPartV §3.28 (Lemke Oliver and Thorne, small trace zero element); EffectiveBoundsPartII §§0.3 and 5.6; EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §§8.3 and 9.1, in the worked examples; NumberFieldEnumeration §1.3; FaltingsFinitenessAndIsogenyTheorems §R28.1.4 and ArithmeticGaloisDuality §R02.3.1.

## References

- [LSABC26] Luke Sernau, with Claude (a rewriting, with the proofs credited to Levent Alpöge et al., with Claude), *abc-lean: abc, Riemann, Vojta and related theorems, in Lean 4*, GitHub repository lsernau/abc-lean, commit 6b1a33c1a32933e35fb9584b09ac00f74f4eea16, 2026. https://github.com/lsernau/abc-lean/tree/6b1a33c1a32933e35fb9584b09ac00f74f4eea16. Files cited: Statements.lean; src/Lib/NumberField/Discriminant/Bounds.lean; src/New/Vojta/TangentVectors/Main.lean.
- [serre1981] Jean-Pierre Serre, *Quelques applications du théorème de densité de Chebotarev*, Publications mathématiques de l'IHÉS 54 (1981), 123–201. [Numdam](https://www.numdam.org/item/PMIHES_1981__54__123_0.pdf).
- [kluners2005] Jürgen Klüners, *A counter example to Malle's conjecture on the asymptotics of discriminants*, Comptes Rendus Mathématique 340 (2005), 411–414; arXiv:math/0411486, cited in its arXiv version.
