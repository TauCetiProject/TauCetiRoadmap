<!--tauceti-status:v1 {"roadmap":"SymbolicMethodAndCombinatorialClasses","to_sha":"51781f97055ac92adb859626970950eefba37125","ts":"2026-12-13T05:56:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"classification by fixed points n! = ∑ C(n,k) D_k, the forward Möbius inversion with finite principal ideals, and the divisor poset's intervals and Möbius function","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"MSET, PSET and dilation sums (3.3), unordered pairs MSET₂ (3.4), and cycles with the necklace count (3.5)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"231-avoidance with pattern containment, tableaux of shape (n, n), and Narayana numbers with peaks and their generating function","state":"partial"}],"readme_sha":"1ef5a9352022d67018bf59948204395f4d9e7c24c3ac7b5c0c77e2c120a0be32","roadmap":"SymbolicMethodAndCombinatorialClasses","to_sha":"51781f97055ac92adb859626970950eefba37125"}-->
# Status: SymbolicMethodAndCombinatorialClasses

This file documents the status of the SymbolicMethodAndCombinatorialClasses roadmap up until `51781f9` (2026-12-13T05:56:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three layers have started, each from its first section. Unlabelled classes have sum, product and sequence constructions. The inversion layer has subset inversion, binomial inversion and its exponential form. The Catalan layer has triangulations. Rational generating functions, labelled classes and unlabelled trees have not begun.

### Named results

- **The sum and product rules** — for classes with finitely many objects of each size, the disjoint union and the Cartesian product again have finite sizes, and their generating functions are A(x) + B(x) and A(x)·B(x) ([`CombinatorialClass.ogf_sum_and_ogf_prod`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/CombinatorialClass/Basic.html#TauCeti.CombinatorialClass.ogf_sum_and_ogf_prod)).
- **The sequence construction** — if A has finite sizes and no object of size 0, then SEQ(A) has finite sizes and (1 − A(x))·SEQ(A)(x) = 1 ([`CombinatorialClass.ogf_seq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/CombinatorialClass/Basic.html#TauCeti.CombinatorialClass.ogf_seq)). Over a semiring it holds as SEQ(A) = 1 + A·SEQ(A) ([`ogf_seq_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/CombinatorialClass/Basic.html#TauCeti.CombinatorialClass.ogf_seq_eq)).
- **Triangulations are Catalan** — the convex (n + 2)-gon has Cₙ triangulations ([`card_triangulations`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Catalan/Triangulation.html#TauCeti.card_triangulations)).
- **Subset inversion** — g(T) = ∑_{U ⊆ T} f(U) for all T if and only if f(T) = ∑_{U ⊆ T} (−1)^{|T \ U|} g(U) for all T ([`Finset.sum_subset_eq_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Inversion.html#Finset.sum_subset_eq_iff)). The superset form also holds ([`Finset.sum_superset_eq_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Inversion.html#Finset.sum_superset_eq_iff)).
- **Binomial inversion** — b(n) = ∑ C(n, k) a(k) inverts with alternating signs ([`sum_choose_eq_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Inversion.html#TauCeti.sum_choose_eq_iff)), and in exponential form it reads B(x) = A(x)eˣ ([`egf_eq_egf_mul_exp_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula.html#TauCeti.egf_eq_egf_mul_exp_iff)).

### Notable definitions and infrastructure

- **Combinatorial classes** ([`CombinatorialClass`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/CombinatorialClass/Basic.html#TauCeti.CombinatorialClass)) are types with a size function. Counts use `Nat.card`, and a separate predicate, `FiniteSizes`, records that each size class is finite. The multiset, powerset and cycle constructions and the tree classes of Layer 5 will be built as classes of this kind.
- **Exponential generating functions** already exist in the tree, together with [products of exponential generating functions](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula.html#TauCeti.egf_mul_egf) and [the exponential formula](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula.html#TauCeti.egf_blockProductSum). These are what the labelled set construction of Layer 4 consumes.
- **Polygon triangulations** ([`Polygon.IsTriangulation`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Catalan/Triangulation.html#TauCeti.Polygon.IsTriangulation)) are maximal sets of non-crossing diagonals, with decidable predicates. This makes small cases computable.

### Roadmap coverage

- **Layer 1 is partial.**
  - Done: subset inversion (1.1), and binomial inversion with the product of exponential generating functions and the exponential form (1.2).
  - Classification by fixed points (1.3): n! = ∑ C(n, k) D_k was not found as a stated result. Its input, the count of permutations with j fixed points ([`card_filter_card_fixedPoints_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Derangements/FixedPoints.html#TauCeti.card_filter_card_fixedPoints_eq)), is present.
  - Möbius inversion (1.4): only the converse exists ([`IncidenceAlgebra.sum_Iic_sum_Iic_mu_mul`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra.html#IncidenceAlgebra.sum_Iic_sum_Iic_mu_mul)).
  - Divisor poset (1.5): [`RamificationIndex`](https://taucetiproject.org/docs/TauCeti/RingTheory/LaurentSeries/RamificationIndex.html#TauCeti.RamificationIndex) has no intervals or Möbius function yet.
- **Layer 3 is partial.** 3.1 and 3.2 are done. Multisets, powersets, dilation sums, unordered pairs, cycles and necklaces (3.3–3.5) are absent.
- **Layer 6 is partial.** Triangulations (6.1) are done. The rectangular diagram [`YoungDiagram.rect`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Rect/Basic.html#YoungDiagram.rect) exists, but the count of tableaux of shape (n, n) does not. Pattern containment and 231-avoidance, and Narayana numbers with peaks, are also absent.
- **Layers 2, 4 and 5 are untouched.** The index has no rational-series criterion, no polynomial case, no `LabelledClass` and no unlabelled tree classes.

## The frontier

- **Tableaux of shape (n, n)** — prove that the two-row rectangle has Cₙ standard tableaux. The [hook lengths of a rectangle](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Rect/Basic.html#YoungDiagram.hookLength_rect) and the [hook-length formula](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/HookLength/Formula.html#TauCeti.standardCount_mul_prod_hookLength) are both in place, so only the computation remains.
- **Möbius inversion with finite principal ideals** — the forward direction and the equivalence, without a bottom element. The converse is already proved. After that, the divisor poset (1.5) needs a locally finite order on `RamificationIndex` and the formula μ(m, n) = μ(n/m).
- **Multisets and powersets** — define MSET, PSET and the dilation sums, then prove the product and exponential forms. Pólya's equation and Otter's formula in Layer 5 depend on this.
- **Labelled classes** — define them and prove the sum and labelled product rules. The exponential generating function, its product rule and the exponential formula are already in the tree, so the labelled set construction can follow directly.
- **Rational generating functions** — the criterion that Q·∑ f(n)xⁿ is a polynomial of degree below deg Q exactly when f satisfies the recurrence read off from Q, and the polynomial case. The closed form for linear recurrences ([`LinearRecurrence.isSolution_iff_exists_eq_sum_eval_mul_pow`](https://taucetiproject.org/docs/TauCeti/Algebra/LinearRecurrence/ClosedForm.html#LinearRecurrence.isSolution_iff_exists_eq_sum_eval_mul_pow)) is available for 2.2.
