<!--tauceti-status:v1 {"roadmap":"PolynomialMethodInCombinatorics","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8","ts":"2026-12-29T08:54:21Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"18ec9b014259fb3b1888e3a406e3e56fd5cb0c0f23f377f6d9b58ca49810880d","roadmap":"PolynomialMethodInCombinatorics","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8"}-->
# Status: PolynomialMethodInCombinatorics

This file documents the status of the PolynomialMethodInCombinatorics roadmap up until `6eb5ff9` (2026-12-29T08:54:21Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All five layers are done, and every headline theorem of the roadmap is proved: restricted sums (Layer 1), grid covers and regular subgraphs (Layer 2), the toolkit of low-degree vanishing polynomials (Layer 3), Dvir's Kakeya bounds (Layer 4) and the joints theorem over every field (Layer 5). The Alon–Füredi bound now also has its cube case and a proof that it is sharp.

### Named results

- **The joints theorem** ([`Finset.card_pow_le_of_isJoint`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Joints.html#Finset.card_pow_le_of_isJoint)): over an arbitrary field, a finite family `L` of lines in `Kᵈ` has few joints, with the roadmap's bound `|J|^(d−1) ≤ 4ᵈ d! |L|ᵈ`. Positive characteristic is included.
- **The theorem of Dias da Silva and Hamidoune** ([`Finset.min_le_card_restrictedSumset_const`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/Polynomial/RestrictedSumset.html#Finset.min_le_card_restrictedSumset_const)): modulo a prime `p`, the sums of `s` distinct elements of `A` take at least `min(p, s|A| − s² + 1)` values. The case `s = 2` is the Erdős–Heilbronn conjecture.
- **Dvir's theorem on Kakeya sets** ([`Finset.choose_le_card_of_isKakeya`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Kakeya.html#Finset.choose_le_card_of_isKakeya)): over a field with `q` elements, a set of points of `Fⁿ` that contains a line in every direction has at least `(q + n − 1 choose n)` points.
- **The theorem of Alon, Friedland and Kalai** ([`TauCeti.exists_regular_subgraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Graph/Regular/Subgraph.html#TauCeti.exists_regular_subgraph)): for a prime power `q`, a finite multigraph with more than `(q − 1)|V|` edges and all degrees at most `2q − 1` has a nonempty `q`-regular subgraph. Loops and parallel edges are allowed.
- **The theorem of Alon and Füredi** ([`TauCeti.sum_card_sub_one_le_card_of_covers`](https://taucetiproject.org/docs/TauCeti/Combinatorics/AlonFuredi.html#TauCeti.sum_card_sub_one_le_card_of_covers)): over any field, affine hyperplanes that cover a grid `∏ Sᵢ` except one grid point, which none of them contains, number at least `∑ (|Sᵢ| − 1)`. This least number is attained exactly ([`TauCeti.isLeast_card_covers`](https://taucetiproject.org/docs/TauCeti/Combinatorics/AlonFuredi.html#TauCeti.isLeast_card_covers)), and for the cube `{0, 1}ⁿ` it is `n` ([`TauCeti.isLeast_card_covers_cube`](https://taucetiproject.org/docs/TauCeti/Combinatorics/AlonFuredi.html#TauCeti.isLeast_card_covers_cube)).

### Notable definitions and infrastructure

- **Polynomials through few points** ([`Finset.exists_ne_zero_totalDegree_le_eval_eq_zero`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/VanishingOnFinset.html#Finset.exists_ne_zero_totalDegree_le_eval_eq_zero)): fewer than `(b + n choose n)` points always lie on a nonzero polynomial of degree at most `b`. Together with vanishing along a line ([`MvPolynomial.eval_eq_zero_of_eval_eq_zero_on_line`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/LineRestriction.html#MvPolynomial.eval_eq_zero_of_eval_eq_zero_on_line)), this drives both the Kakeya and the joints arguments.
- **Polynomials with vanishing derivatives** ([`MvPolynomial.mem_range_expand_of_forall_pderiv_eq_zero`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/PDeriv.html#MvPolynomial.mem_range_expand_of_forall_pderiv_eq_zero)): in characteristic `p`, such a polynomial is a polynomial in the `Xᵢ^p`. This is what lets the joints argument run over every field, not only in characteristic zero.
- **The Vandermonde coefficient formula** ([`MvPolynomial.coeff_sum_X_pow_mul_vandermonde_mul_prod_factorial`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Vandermonde.html#MvPolynomial.coeff_sum_X_pow_mul_vandermonde_mul_prod_factorial)): Alon's Lemma 4.4. It makes the Alon–Nathanson–Ruzsa theorem ([`MvPolynomial.le_card_polySumset`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/Polynomial/RestrictedSumset.html#MvPolynomial.le_card_polySumset)) apply to sums of distinct elements.

### Roadmap coverage

All five layers are done. Layer 1 covers 1.1–1.4; target 1.3 appears as [`TauCeti.le_card_restrictedSumset_of_injective`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/Polynomial/RestrictedSumset.html#TauCeti.le_card_restrictedSumset_of_injective) rather than under the README's name. Layer 2 has 2.1 with the cube case ([`TauCeti.card_le_card_of_covers_cube`](https://taucetiproject.org/docs/TauCeti/Combinatorics/AlonFuredi.html#TauCeti.card_le_card_of_covers_cube)) and sharpness, and 2.2 with `subDegree` and a divisibility form that needs no degree bound. Layer 3 covers 3.1–3.3. Layer 4 has both of Dvir's bounds. Layer 5 has `IsJoint` and the joints theorem.

## The frontier

- **No roadmap target remains.** Every numbered target of the README is in the tree index, and the cube corollary the previous snapshot flagged has now landed. The README explicitly leaves its further directions out of scope, among them Kakeya sets with multiplicities, joints of curves, the Alon–Tarsi theorem and regular subgraphs for integers that are not prime powers. Any of them would need a new roadmap.
