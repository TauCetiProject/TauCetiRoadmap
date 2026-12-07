<!--tauceti-status:v1 {"roadmap":"PolynomialMethodInCombinatorics","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4","ts":"2026-12-06T04:36:03Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"polySumset and the Alon–Nathanson–Ruzsa theorem, the Vandermonde coefficient formula, and Dias da Silva–Hamidoune","state":"untouched"},{"id":"Layer 2","remaining":"the Alon–Füredi grid-cover bound and the Alon–Friedland–Kalai regular-subgraph theorem","state":"untouched"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"4.2, Dvir's bound for sets meeting many lines in many points (choose_le_card_of_many_rich_lines)","state":"partial"},{"id":"Layer 5","remaining":"define IsJoint and prove the joints theorem over every field","state":"untouched"}],"readme_sha":"2d42390405b5790c0740b7e961db21209ff1610dbbb7f82819335abb514137bd","roadmap":"PolynomialMethodInCombinatorics","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4"}-->
# Status: PolynomialMethodInCombinatorics

This file documents the status of the PolynomialMethodInCombinatorics roadmap up until `c84fe6f` (2026-12-06T04:36:03Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The low-degree polynomial toolkit (Layer 3) is complete, and Dvir's Kakeya bound, the first of the five headline theorems, is proved. The Kakeya layer still lacks Dvir's bound for sets meeting many lines. The restricted-sum, grid-cover and regular-subgraph, and joints layers have not started: the published documentation has no declarations under any of their target names.

### Named results

- **Dvir's theorem on Kakeya sets** ([`Finset.choose_le_card_of_isKakeya`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Kakeya.html#Finset.choose_le_card_of_isKakeya)) — over a field with `q` elements, a set of points of `Fⁿ` containing a full line in every direction has at least `(q + n − 1 choose n)` points. This is the form with Alon and Tao's improvement, and the corollary `|K| ≥ qⁿ / n!` is [`Finset.pow_le_factorial_mul_card_of_isKakeya`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Kakeya.html#Finset.pow_le_factorial_mul_card_of_isKakeya).
- **Polynomials through few points** ([`Finset.exists_ne_zero_totalDegree_le_eval_eq_zero`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/VanishingOnFinset.html#Finset.exists_ne_zero_totalDegree_le_eval_eq_zero)) — fewer than `(b + n choose n)` points of `Kⁿ` lie on a nonzero polynomial of total degree at most `b`. This is the step that starts every vanishing-polynomial argument in the roadmap.
- **Homogeneous polynomials through few points** ([`TauCeti.exists_isHomogeneous_ne_zero_eval_eq_zero`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/VanishingOnFinset.html#TauCeti.exists_isHomogeneous_ne_zero_eval_eq_zero)) — for `n ≥ 1`, fewer than `(b + n − 1 choose n − 1)` points lie on a nonzero homogeneous polynomial of degree `b`. It is the input to Dvir's second bound.
- **Vanishing along a line** ([`MvPolynomial.eval_eq_zero_of_eval_eq_zero_on_line`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/LineRestriction.html#MvPolynomial.eval_eq_zero_of_eval_eq_zero_on_line)) — over a domain, a polynomial that vanishes at more points of an affine line than its total degree vanishes on the whole line.

### Notable definitions and infrastructure

- **Dimension forces a vanishing polynomial** ([`Submodule.exists_ne_zero_mem_eval_eq_zero`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/VanishingOnFinset.html#Submodule.exists_ne_zero_mem_eval_eq_zero)) — any space of polynomials whose dimension exceeds the size of a finite set contains a nonzero member vanishing on that set. Both counting results above are instances, and the joints argument can reuse it directly.
- **Restriction to a line** ([`MvPolynomial.aeval_C_add_C_mul_X_eq_zero_of_eval_eq_zero`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/LineRestriction.html#MvPolynomial.aeval_C_add_C_mul_X_eq_zero_of_eval_eq_zero)) — the same vanishing statement at the level of the one-variable polynomial `t ↦ P(z + t • y)`. The joints proof needs this form, because it reads partial derivatives off the coefficient of `t`.

### Roadmap coverage

Layer 3 (3.1–3.3) is done. Layer 4 is partial: 4.1, Dvir's theorem, is proved, but 4.2 (`choose_le_card_of_many_rich_lines`) is not. Layers 1, 2 and 5 are untouched. None of `polySumset`, `restrictedSumset`, `coeff_sum_pow_mul_vandermonde`, `sum_card_sub_one_le_card_of_covers`, `exists_regular_subgraph`, `IsJoint` or `card_pow_le_of_isJoint` appears in the published documentation.

## The frontier

- **Dvir's bound for rich lines (4.2)** — `|K| ≥ (d + n − 1 choose n − 1)` when more than `d q^(n−1)` directions each have a line carrying `d + 2` points of `K`. All of its Tau Ceti inputs (3.2, 3.3) are now in place, and the remaining step is the Schwartz–Zippel lemma from Mathlib. Finishing it completes Layer 4.
- **The joints theorem (5.1)** — define `IsJoint` and prove `|J|^(d−1) ≤ 4ᵈ d! |L|ᵈ` over every field. Its prerequisites 3.1 and 3.3 are done. The hard part is positive characteristic, where a polynomial of least degree with all partial derivatives zero must be shown constant through a `p`-th root over a perfect or algebraic closure.
- **The polynomial restricted-sum theorem and the Vandermonde coefficient (1.1, 1.2)** — these are independent of everything proved so far and rest only on Mathlib's Combinatorial Nullstellensatz. 1.2, a determinant computation, is probably the most work in Layer 1.
- **Dias da Silva–Hamidoune and Erdős–Heilbronn (1.3, 1.4)** — these follow from 1.1 and 1.2 by choosing nested subsets of distinct sizes.
- **Alon–Füredi grid covers and Alon–Friedland–Kalai regular subgraphs (2.1, 2.2)** — these are untouched and independent of the other layers. 2.2 additionally needs Lucas's theorem applied to elementary symmetric polynomials.
