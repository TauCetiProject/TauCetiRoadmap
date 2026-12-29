<!--tauceti-status:v1 {"roadmap":"SymbolicMethodAndCombinatorialClasses","to_sha":"70bbc0d8454159067760de92e60a35c90023abea","ts":"2026-12-26T06:26:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"classification by fixed points n! = ∑ C(n, k) D_k (1.3)","state":"partial"},{"id":"Layer 2","remaining":"rational series with deg P \u003c deg Q (2.1), closed form (2.2), x ↦ 1/x (2.4), 2.6, reciprocity (2.7), quasipolynomial degree and GFs (2.8–2.9), 2.10","state":"partial"},{"id":"Layer 3","remaining":"MSET, PSET and dilation sums (3.3), and cycles with the necklace count (3.5)","state":"partial"},{"id":"Layer 4","remaining":"labelled cycles CYC(A) = log (1/(1 − A)) (4.4) and the compositional formula (4.5)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"done"}],"readme_sha":"fe2928936d236a6ee483e1b4ee8a571d7834861726afc573973647578dd52222","roadmap":"SymbolicMethodAndCombinatorialClasses","to_sha":"70bbc0d8454159067760de92e60a35c90023abea"}-->
# Status: SymbolicMethodAndCombinatorialClasses

This file documents the status of the SymbolicMethodAndCombinatorialClasses roadmap up until `70bbc0d` (2026-12-26T06:26:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The convergence layer (0) and the Catalan layer (6) are done. Inversion formulas, rational generating functions, unlabelled classes and labelled classes are partial: each still lacks one or more named constructions or theorems. Unlabelled trees (Layer 5) have not begun.

### Named results

- **Convergence of sums and products of power series** — over a discrete coefficient ring, a family of power series is summable exactly when the orders tend to ⊤ ([`summable_iff_tendsto_order`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/PiTopology/Order.html#PowerSeries.summable_iff_tendsto_order)). A family 1 + Gⱼ with constant coefficients 0 is multipliable exactly when the orders of the Gⱼ tend to ⊤ ([`multipliable_one_add_iff_tendsto_order`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/PiTopology/Order.html#PowerSeries.multipliable_one_add_iff_tendsto_order)). These are Stanley's Propositions 1.1.8 and 1.1.9.
- **Two-row tableaux are Dyck words** — recording the row of each label is an equivalence between standard tableaux of shape (n, n) and Dyck words of semilength n ([`dyckWordEquiv`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Rect/DyckWord.html#TauCeti.StandardYoungTableau.dyckWordEquiv)). Under it, the peaks are the changes from the top row to the bottom row ([`numPeaks_toDyckWord_eq_card_top_to_bottom`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Rect/DyckWord.html#TauCeti.StandardYoungTableau.numPeaks_toDyckWord_eq_card_top_to_bottom)).
- **Narayana numbers count Dyck words by peaks** — the Dyck words of semilength n with k peaks number N(n, k), where n·N(n, k) = C(n, k)·C(n, k − 1) ([`card_dyckWord_numPeaks`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Catalan/Narayana.html#TauCeti.card_dyckWord_numPeaks)).
- **The labelled set construction** — if A has finite sizes and no object on the empty label set, then SET(A)(x) = exp A(x) ([`LabelledClass.egf_set`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/LabelledClass/Set.html#TauCeti.LabelledClass.egf_set)).
- **Polynomial sequences** — over a ℚ-algebra, f is a polynomial of degree at most d iff (1 − x)^{d+1}·∑ f(n)xⁿ is a polynomial of degree at most d iff Δ^{d+1} f = 0 ([`PowerSeries.exists_eq_eval_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/PolynomialSequence.html#PowerSeries.exists_eq_eval_iff)).

### Notable definitions and infrastructure

- **Quasipolynomials** ([`quasipolynomials`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Quasipolynomial.html#TauCeti.quasipolynomials)) are functions on ℤ whose constituents are indexed by ZMod N. Over a domain of characteristic zero the constituents are unique and every quasiperiod is a multiple of [the least one](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Quasipolynomial.html#TauCeti.leastQuasiperiod).
- **Shift-annihilated sequences on ℤ.** A sequence on ℕ annihilated by a polynomial in the shift [extends uniquely to ℤ](https://taucetiproject.org/docs/TauCeti/Algebra/LinearRecurrence/IntExtension.html#TauCeti.existsUnique_int_extension) when the constant coefficient is a unit, and exponential polynomials are annihilated on all of ℤ.
- **Combinatorial and labelled classes** ([`CombinatorialClass`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/CombinatorialClass/Basic.html#TauCeti.CombinatorialClass), [`LabelledClass`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/LabelledClass/Basic.html#TauCeti.LabelledClass)) are types sized by a natural number, or by label sets Fin n. Sums, products, sequences, labelled sets and unordered pairs ([2·MSET₂(A) = A(x)² + A(x²)](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/CombinatorialClass/Sym2.html#TauCeti.CombinatorialClass.two_mul_ogf_sym2)) are built on them.

### Roadmap coverage

- **Layers 0 and 6 are done.** Layer 0 has both convergence criteria. Layer 6 has triangulations, 231-avoiding permutations, tableaux of shape (n, n), the Narayana numbers and the bijection with Dyck words.
- **Layer 1 is partial.** Subset, binomial and Möbius inversion and the divisor poset are done. The classification by fixed points n! = ∑ C(n, k) D_k (1.3) is not in the index, though [the count of permutations with j fixed points](https://taucetiproject.org/docs/TauCeti/Combinatorics/Derangements/FixedPoints.html#TauCeti.card_filter_card_fixedPoints_eq) is.
- **Layer 2 is partial.** The polynomial case (2.3) and shift-annihilated sequences (2.5) are done. Quasipolynomials (2.8) are done except for their degree. No result in the index realises the exact rational-series criterion with deg P < deg Q (2.1), the closed form (2.2), the involution x ↦ 1/x (2.4), exceptional prefixes and minimal recurrences (2.6), reciprocity (2.7), quasipolynomial generating functions (2.9) or finite differences on ℤ (2.10). A qualitative [rational-iff-recurrence statement](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Rational.html#PowerSeries.isRational_iff_exists_isSolution) exists elsewhere in the tree.
- **Layer 3 is partial.** Sums, products, sequences and unordered pairs (3.1, 3.2, 3.4) are done. Multisets, powersets and dilation sums (3.3), and cycles and necklaces (3.5), are absent.
- **Layer 4 is partial.** Sums, products, sequences and sets (4.1–4.3) are done. Labelled cycles (4.4) and the compositional formula (4.5) are absent.
- **Layer 5 is untouched.** The index has no tree classes, Pólya's equation, dissymmetry theorem or Otter's formula.

## The frontier

- **Rational series and recurrences.** Prove that Q·∑ f(n)xⁿ = P with deg P < deg Q iff f solves the reversed recurrence, and the version for arbitrary Q. Then the closed form 2.2 follows from Tau Ceti's exponential-polynomial solution.
- **Multisets and powersets.** Define the dilation sums, MSET and PSET, and prove their product and exponential forms. Pólya's equation and Otter's formula in Layer 5 cannot start without them.
- **Labelled cycles.** Define CYC(A) and prove CYC(A) = log (1/(1 − A)). The compositional formula (4.5) then follows by summing [the k-block exponential formula](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ExponentialFormula.html#TauCeti.factorial_mul_coeff_egf_pow) over k.
- **Classification by fixed points.** Sum the count of permutations with j fixed points over j. This closes Layer 1.
- **Quasipolynomials, continued.** Define the degree and prove that it does not depend on the quasiperiod. Then prove the denominator criterion (1 − x^N)^{d+1} of 2.9 and the finite-difference characterisation of 2.10.
