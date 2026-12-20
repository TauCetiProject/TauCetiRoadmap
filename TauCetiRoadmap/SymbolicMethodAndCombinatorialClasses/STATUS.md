<!--tauceti-status:v1 {"roadmap":"SymbolicMethodAndCombinatorialClasses","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"classification by fixed points n! = ∑ C(n, k) D_k (1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"MSET, PSET and dilation sums (3.3), unordered pairs MSET₂ (3.4), and cycles with the necklace count (3.5)","state":"partial"},{"id":"Layer 4","remaining":"labelled sets counted by block products and SET = exp A (4.3), labelled cycles (4.4), and the compositional formula (4.5)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"standard tableaux of shape (n, n) (6.3), and Narayana numbers with peaks and their generating function (6.4)","state":"partial"}],"readme_sha":"1ef5a9352022d67018bf59948204395f4d9e7c24c3ac7b5c0c77e2c120a0be32","roadmap":"SymbolicMethodAndCombinatorialClasses","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: SymbolicMethodAndCombinatorialClasses

This file documents the status of the SymbolicMethodAndCombinatorialClasses roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Four of the six layers have started. Inversion formulas lack only the classification by fixed points. Unlabelled and labelled classes both have sums, products and sequences, but not sets, multisets or cycles. The Catalan layer covers triangulations and pattern avoidance. Rational generating functions and unlabelled trees have not begun.

### Named results

- **231-avoiding permutations are Catalan** — exactly Cₙ permutations of n points avoid the pattern 231 ([`card_avoids_231`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Catalan/PatternAvoidance.html#TauCeti.card_avoids_231)). Reversal, complement and inversion give the same count for [132](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Catalan/PatternAvoidance.html#TauCeti.card_avoids_132), 213 and 312.
- **Möbius inversion with finite principal ideals** — in a partial order whose principal ideals are finite, with no bottom element assumed, g(x) = ∑_{y ≤ x} f(y) for all x if and only if f(x) = ∑_{y ≤ x} μ(y, x) g(y) for all x ([`IncidenceAlgebra.sum_Iic_eq_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/Inversion.html#IncidenceAlgebra.sum_Iic_eq_iff)). On the divisor poset, the Möbius function is [μ(m, n) = μ(n/m)](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/DivisorPoset.html#TauCeti.RamificationIndex.mu_apply).
- **The labelled sequence construction** — if a labelled class A has finite sizes and no object on the empty label set, then (1 − A(x))·SEQ(A)(x) = 1 for exponential generating functions ([`LabelledClass.egf_seq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/LabelledClass/Basic.html#TauCeti.LabelledClass.egf_seq)).
- **The unlabelled sum, product and sequence rules** — the ordinary generating functions of A + B and A × B are A(x) + B(x) and A(x)·B(x) ([`CombinatorialClass.ogf_sum_and_ogf_prod`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/CombinatorialClass/Basic.html#TauCeti.CombinatorialClass.ogf_sum_and_ogf_prod)). Without objects of size 0, (1 − A(x))·SEQ(A)(x) = 1 ([`ogf_seq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/CombinatorialClass/Basic.html#TauCeti.CombinatorialClass.ogf_seq)).
- **Triangulations are Catalan** — the convex (n + 2)-gon has Cₙ triangulations ([`card_triangulations`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Catalan/Triangulation.html#TauCeti.card_triangulations)).

### Notable definitions and infrastructure

- **Labelled classes** ([`LabelledClass`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/LabelledClass/Basic.html#TauCeti.LabelledClass)) have objects on each label set Fin n, with a labelled product that splits the labels into a subset and its complement. The set and cycle constructions of Layer 4 will be built on them, with the [exponential formula](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula.html#TauCeti.egf_blockProductSum) already available.
- **Pattern containment** ([`Equiv.Perm.ContainsPattern`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/PermutationPattern.html#Equiv.Perm.ContainsPattern)) asks for increasing positions whose values sit in the pattern's relative order. It is transitive and invariant under the symmetries of the square, so a count for one pattern transfers to its whole symmetry class.
- **Combinatorial classes** ([`CombinatorialClass`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/CombinatorialClass/Basic.html#TauCeti.CombinatorialClass)) are types with a size function, counted by `Nat.card`, with a separate finiteness predicate. Multisets, powersets, cycles and the tree classes of Layer 5 are meant to be built as classes of this kind.

### Roadmap coverage

- **Layer 1 is partial.** Subset, binomial and Möbius inversion (1.1, 1.2, 1.4) and the divisor poset (1.5) are done. Classification by fixed points (1.3), n! = ∑ C(n, k) D_k, was not found as a stated result. Its input, [the count of permutations with j fixed points](https://taucetiproject.org/docs/TauCeti/Combinatorics/Derangements/FixedPoints.html#TauCeti.card_filter_card_fixedPoints_eq), is present.
- **Layer 3 is partial.** Sums, products and sequences (3.1, 3.2) are done. Multisets, powersets and dilation sums (3.3), unordered pairs (3.4), and cycles and necklaces (3.5) are absent.
- **Layer 4 is partial.** Labelled sums, products and sequences (4.1, 4.2) are done. Labelled sets, cycles and the compositional formula (4.3–4.5) are absent.
- **Layer 6 is partial.** Triangulations (6.1) and pattern avoidance (6.2) are done. The index has no count of tableaux of shape (n, n) (6.3), and no Narayana numbers or peaks of Dyck words (6.4).
- **Layers 2 and 5 are untouched.** The index has no rational-series criterion, no polynomial case and no unlabelled tree classes.

## The frontier

- **Tableaux of shape (n, n)** — show that the two-row rectangle has Cₙ standard tableaux. The [hook lengths of a rectangle](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Rect/Basic.html#YoungDiagram.hookLength_rect), [their product](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Rect/Basic.html#YoungDiagram.prod_hookLength_rect) and the [hook-length formula](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/HookLength/Formula.html#TauCeti.standardCount_mul_prod_hookLength) are all in place, so only the computation remains.
- **Classification by fixed points** — derive n! = ∑ C(n, k) D_k by summing the count of permutations with j fixed points over j. This is the last piece of Layer 1.
- **Labelled sets and cycles** — define SET(A) and CYC(A), count SET(A) by block products, and prove SET(A) = exp A and CYC(A) = log (1/(1 − A)). The exponential formula and its k-block form are already in the tree, so sets follow from it directly and cycles need the (k − 1)! cyclic orders on k blocks.
- **Multisets and powersets** — define the dilation sums, MSET and PSET, and prove their product and exponential forms. Pólya's equation and Otter's formula in Layer 5 cannot start without them.
- **Rational generating functions** — prove that Q·∑ f(n)xⁿ is a polynomial of degree below deg Q exactly when f satisfies the recurrence read off from Q, then the polynomial case. The [closed form for linear recurrences](https://taucetiproject.org/docs/TauCeti/Algebra/LinearRecurrence/ClosedForm.html#LinearRecurrence.isSolution_iff_exists_eq_sum_eval_mul_pow) is available for 2.2.
