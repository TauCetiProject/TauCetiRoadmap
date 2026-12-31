<!--tauceti-status:v1 {"roadmap":"SymbolicMethodAndCombinatorialClasses","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db","ts":"2026-12-30T07:02:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"classification by fixed points n! = ∑ C(n, k) D_k (1.3)","state":"partial"},{"id":"Layer 2","remaining":"quasipolynomial degree (2.8) and generating functions (2.9); intDegree under x ↦ 1/x and multivariate values (2.4); improper fractions and first nonzero values (2.7)","state":"partial"},{"id":"Layer 3","remaining":"cycles CYC(A) and the necklace count (3.5)","state":"partial"},{"id":"Layer 4","remaining":"labelled cycles CYC(A) = log (1/(1 − A)) (4.4)","state":"partial"},{"id":"Layer 5","remaining":"Pólya's equation (5.2) and Otter's formula (5.4)","state":"partial"},{"id":"Layer 6","state":"done"}],"readme_sha":"fe2928936d236a6ee483e1b4ee8a571d7834861726afc573973647578dd52222","roadmap":"SymbolicMethodAndCombinatorialClasses","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db"}-->
# Status: SymbolicMethodAndCombinatorialClasses

This file documents the status of the SymbolicMethodAndCombinatorialClasses roadmap up until `454fb9b` (2026-12-30T07:02:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The convergence layer (0) and the Catalan layer (6) are done. Every other layer is partial. Rational generating functions lack chiefly the generating functions of quasipolynomials. Unlabelled and labelled classes lack cycles. Unlabelled trees lack Pólya's equation and Otter's formula. Inversion lacks the classification of permutations by fixed points.

### Named results

- **The multiset and powerset constructions** — if A has finite sizes and no object of size 0, then MSET(A)(x) = ∏ₙ (1 − xⁿ)^{−Aₙ}, and over a ℚ-algebra it equals exp ∑ₖ A(xᵏ)/k ([`ogf_mset`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/CombinatorialClass/Multiset.html#TauCeti.CombinatorialClass.ogf_mset)). Powersets have the analogous forms with (1 + xⁿ)^{Aₙ} and the signed exponent ([`ogf_pset`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/CombinatorialClass/Powerset.html#TauCeti.CombinatorialClass.ogf_pset)).
- **The dissymmetry theorem for trees** — in each size, the rooted and edge-rooted trees together are as many as the free and arc-rooted trees ([`count_rootedTrees_add_count_edgeRootedTrees`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/CombinatorialClass/Tree.html#TauCeti.CombinatorialClass.count_rootedTrees_add_count_edgeRootedTrees)).
- **Popoviciu's reciprocity** — for a sequence f on ℤ satisfying the recurrence of a fraction F = P/Q, the series ∑_{n ≥ 1} f(−n)xⁿ is −F(1/x) as a rational function ([`ratFunc_negSeries`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Rational/Reciprocity.html#TauCeti.ratFunc_negSeries)).
- **Minimal recurrences** — when (∑ f(n)xⁿ)·Q = P with P ≠ 0 and P, Q coprime, the polynomials annihilating a tail of f are determined by the reduced denominator Q ([`aeval_funLeft_succ_tail_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Rational/MinimalRecurrence.html#IsCoprime.aeval_funLeft_succ_tail_eq_zero_iff)). Over a field, this reduced form [is unique](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Rational/LowestTerms.html#PowerSeries.IsRational.existsUnique_reduced).
- **Narayana numbers count Dyck words by peaks** — the Dyck words of semilength n with k peaks number N(n, k), where n·N(n, k) = C(n, k)·C(n, k − 1) ([`card_dyckWord_numPeaks`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Catalan/Narayana.html#TauCeti.card_dyckWord_numPeaks)). This sits beside [the bijection between two-row tableaux and Dyck words](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Rect/DyckWord.html#TauCeti.StandardYoungTableau.dyckWordEquiv).

### Notable definitions and infrastructure

- **Combinatorial and labelled classes** ([`CombinatorialClass`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/CombinatorialClass/Basic.html#TauCeti.CombinatorialClass), [`LabelledClass`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/LabelledClass/Basic.html#TauCeti.LabelledClass)) are types sized by a natural number, or by label sets Fin n. Layers 3–5 are stated on them.
- **Dilation sums** ([`dilationSum`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/DilationSum.html#PowerSeries.dilationSum)) are ∑ w(k) f(xᵏ). [Pólya's exponent](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/DilationSum.html#PowerSeries.polyaExponent) is the case with weights 1/k, and the signed exponent the case with weights (−1)^{k−1}/k. The cycle construction uses weights φ(k)/k.
- **Quasipolynomials and finite differences on ℤ** ([`quasipolynomials`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Quasipolynomial/Basic.html#TauCeti.quasipolynomials)). Over a ℚ-algebra, a function on ℤ is a quasipolynomial of quasiperiod N with constituents of degree at most d exactly when Δ_N^{d+1} kills it ([`exists_quasipolynomial_iff_fwdDiff`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Quasipolynomial/ForwardDiff.html#TauCeti.exists_quasipolynomial_iff_fwdDiff)).

### Roadmap coverage

- **Layers 0 and 6 are done.**
- **Layer 1 is partial.** Subset, binomial and Möbius inversion and the divisor poset are done. The classification by fixed points n! = ∑ C(n, k) D_k (1.3) is not in the index, although [the count of permutations with j fixed points](https://taucetiproject.org/docs/TauCeti/Combinatorics/Derangements/FixedPoints.html#TauCeti.card_filter_card_fixedPoints_eq) is.
- **Layer 2 is partial.** The following are done: 2.1, 2.3, 2.5, 2.6 and 2.10; the one-variable part of 2.4, meaning the value of a rational series, x ↦ 1/x on polynomials and polynomial reciprocity; and the cleared and rational forms of reciprocity in 2.7. [`invVars`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/Laurent/InvVars.html#MvPolynomial.invVars) exists in several variables. Several pieces remain:
  - the degree statement under x ↦ 1/x and the value of a multivariate rational series (2.4);
  - improper fractions and the first nonzero values (2.7);
  - the degree of a quasipolynomial (2.8);
  - all of 2.9.

  The closed form 2.2 is a prose corollary and has no separate statement.
- **Layer 3 is partial.** 3.1–3.4 are done. Cycles and the necklace count (3.5) are absent.
- **Layer 4 is partial.** 4.1–4.3 are done, and so is [the compositional formula](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula.html#TauCeti.egf_sum_finpartition_eq_subst) of 4.5. Labelled cycles (4.4) are absent.
- **Layer 5 is partial.** The tree classes (5.1) and the dissymmetry theorem (5.3) are done. Pólya's equation (5.2) and Otter's formula (5.4) are absent.

## The frontier

- **Pólya's equation and Otter's formula.** Pólya's equation needs the identification of rooted trees on n + 1 vertices with MSET(rootedTrees) in size n, which then gives T = x exp ∑ T(xᵏ)/k by `ogf_mset`. Otter's formula needs arc-rooted trees identified with pairs of rooted trees and edge-rooted trees with unordered pairs. Dissymmetry and `two_mul_ogf_sym2` then give 2t = 2T − T² + T(x²).
- **Unlabelled cycles and necklaces.** Define CYC(A). Prove the necklace count n·#cycles = ∑_{d ∣ n} φ(d) k^{n/d} by Burnside's lemma, then CYC(A) as the dilation sum with weights φ(k)/k of −log(1 − A).
- **Labelled cycles.** Define CYC(A) and prove CYC(A) = log (1/(1 − A)) by summing A(x)ᵏ/k over k. Use [the k-block exponential formula](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula.html#TauCeti.factorial_mul_coeff_egf_pow).
- **Generating functions of quasipolynomials.** Define the degree of a quasipolynomial (2.8), then prove the denominator criterion (1 − x^N)^{d+1}, the product forms, the root-of-unity criterion and quasipolynomial reciprocity (2.9).
- **Classification by fixed points.** Sum the count of permutations with j fixed points over j. This closes Layer 1.
