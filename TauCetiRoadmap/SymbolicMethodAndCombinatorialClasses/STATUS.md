<!--tauceti-status:v1 {"roadmap":"SymbolicMethodAndCombinatorialClasses","to_sha":"1bdd5e16ef6a897e8ad9b7de873fcd610f6d9515","ts":"2026-12-22T04:43:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"summability and multipliability of power-series families iff the orders tend to ⊤ (0.1)","state":"untouched"},{"id":"Layer 1","remaining":"classification by fixed points n! = ∑ C(n, k) D_k (1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"MSET, PSET and dilation sums (3.3), unordered pairs MSET₂ (3.4), and cycles with the necklace count (3.5)","state":"partial"},{"id":"Layer 4","remaining":"labelled cycles CYC(A) = log (1/(1 − A)) (4.4) and the compositional formula (4.5)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"the bijection from tableaux of shape (n, n) to Dyck words, with peaks as top-to-bottom row changes (6.5)","state":"partial"}],"readme_sha":"fe2928936d236a6ee483e1b4ee8a571d7834861726afc573973647578dd52222","roadmap":"SymbolicMethodAndCombinatorialClasses","to_sha":"1bdd5e16ef6a897e8ad9b7de873fcd610f6d9515"}-->
# Status: SymbolicMethodAndCombinatorialClasses

This file documents the status of the SymbolicMethodAndCombinatorialClasses roadmap up until `1bdd5e1` (2026-12-22T04:43:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Four of the seven layers have started. The Catalan layer lacks only the bijection from two-row tableaux to Dyck words. Inversion formulas lack only the classification by fixed points. Labelled classes have sums, products, sequences and sets but not cycles. Unlabelled classes stop at sequences. The new convergence layer, rational generating functions and unlabelled trees have not begun.

### Named results

- **Narayana numbers count Dyck words by peaks.** The Dyck words of semilength n with k peaks number N(n, k), where n·N(n, k) = C(n, k)·C(n, k − 1) for k ≥ 1 ([`card_dyckWord_numPeaks`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Catalan/Narayana.html#TauCeti.card_dyckWord_numPeaks)). Their generating function satisfies the quadratic x F² + (xt + x − 1) F + xt = 0 ([`narayana_genFun`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Catalan/Narayana.html#TauCeti.narayana_genFun)).
- **The labelled set construction.** If A has finite sizes and no object on the empty label set, then SET(A)(x) = exp A(x) ([`LabelledClass.egf_set`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/LabelledClass/Set.html#TauCeti.LabelledClass.egf_set)). The sets of k components have series A(x)ᵏ/k!.
- **Tableaux of shape (n, n) are Catalan.** The two-row rectangle has Cₙ standard Young tableaux ([`standardCount_rect_two`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Rect/TwoRow.html#TauCeti.standardCount_rect_two)).
- **231-avoiding permutations are Catalan.** Exactly Cₙ permutations of n points avoid the pattern 231 ([`card_avoids_231`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Catalan/PatternAvoidance.html#TauCeti.card_avoids_231)). [Triangulations of the (n + 2)-gon](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Catalan/Triangulation.html#TauCeti.card_triangulations) are counted by Cₙ as well.
- **Möbius inversion with finite principal ideals.** In a partial order whose principal ideals are finite, with no bottom element assumed, g(x) = ∑_{y ≤ x} f(y) for all x if and only if f(x) = ∑_{y ≤ x} μ(y, x) g(y) for all x ([`IncidenceAlgebra.sum_Iic_eq_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/Inversion.html#IncidenceAlgebra.sum_Iic_eq_iff)).

### Notable definitions and infrastructure

- **Labelled classes** ([`LabelledClass`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/LabelledClass/Basic.html#TauCeti.LabelledClass)) carry objects on each label set Fin n. SET(A) decorates the blocks of a set partition, and CYC(A) is meant to add a cyclic order of the blocks to the same data.
- **Combinatorial classes** ([`CombinatorialClass`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/CombinatorialClass/Basic.html#TauCeti.CombinatorialClass)) are types with a size function and a finiteness predicate. Multisets, powersets, cycles and Layer 5's trees are meant to be built on them.
- **The first-return decomposition of Dyck words** ([`DyckWord.sum_semilength_succ`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/DyckWord.html#DyckWord.sum_semilength_succ)) splits a nonempty Dyck word as U p D q, and the peak count [`DyckWord.numPeaks`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Catalan/Narayana.html#DyckWord.numPeaks) adds along the split, plus one when p is empty. Both will feed the bijection with two-row tableaux.

### Roadmap coverage

- **Layer 6 is partial.** Triangulations, pattern avoidance, tableaux of shape (n, n) and the Narayana numbers (6.1–6.4) are done. The two-row tableaux to Dyck words bijection (6.5) was not found in the index.
- **Layer 4 is partial.** Labelled sums, products, sequences and sets (4.1–4.3) are done. Labelled cycles (4.4) and the compositional formula (4.5) were not found.
- **Layer 1 is partial.** Subset, binomial and Möbius inversion and the divisor poset (1.1, 1.2, 1.4, 1.5) are done. The classification by fixed points, n! = ∑ C(n, k) D_k (1.3), is not stated, although the README treats it as a corollary of [the count of permutations with j fixed points](https://taucetiproject.org/docs/TauCeti/Combinatorics/Derangements/FixedPoints.html#TauCeti.card_filter_card_fixedPoints_eq), which is present.
- **Layer 3 is partial.** Sums, products and sequences (3.1, 3.2) are done. Multisets, powersets and dilation sums (3.3), unordered pairs (3.4), and cycles and necklaces (3.5) are absent.
- **Layers 0, 2 and 5 are untouched.** The index has no converse convergence criteria for power series, no rational-series criterion, reciprocity or quasipolynomials, and no unlabelled tree classes.

## The frontier

- **Two-row tableaux and Dyck words.** Define the word of rows of a tableau of shape (n, n) and prove that it is a bijection onto Dyck words of semilength n, with peaks as the changes from the top row to the bottom row. This is the last piece of Layer 6.
- **Labelled cycles.** Define CYC(A), count the (k − 1)! cyclic orders on k blocks, and prove CYC(A) = log (1/(1 − A)). [The k-block exponential formula](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula.html#TauCeti.factorial_mul_coeff_egf_pow) is in the tree. The compositional formula (4.5) follows from it by summing over k.
- **Classification by fixed points.** Sum the count of permutations with j fixed points over j to get n! = ∑ C(n, k) D_k. This closes Layer 1.
- **Multisets and powersets.** Define the dilation sums, MSET and PSET, and prove their product and exponential forms. Pólya's equation and Otter's formula in Layer 5 cannot start without them.
- **Convergence of sums and products of power series.** Prove the converses of Mathlib's sufficient conditions: summability forces the orders to tend to ⊤, and so does multipliability of 1 + G j. This layer needs only Mathlib.
