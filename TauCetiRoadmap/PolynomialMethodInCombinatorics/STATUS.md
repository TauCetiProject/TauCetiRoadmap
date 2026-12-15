<!--tauceti-status:v1 {"roadmap":"PolynomialMethodInCombinatorics","to_sha":"844a816956a453f61f7275f80c1c70fd396a822f","ts":"2026-12-14T00:41:32Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the Alon–Füredi grid-cover bound (2.1) and subDegree with the Alon–Friedland–Kalai regular-subgraph theorem (2.2)","state":"untouched"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"define IsJoint and prove the joints theorem card_pow_le_of_isJoint over every field","state":"untouched"}],"readme_sha":"2d42390405b5790c0740b7e961db21209ff1610dbbb7f82819335abb514137bd","roadmap":"PolynomialMethodInCombinatorics","to_sha":"844a816956a453f61f7275f80c1c70fd396a822f"}-->
# Status: PolynomialMethodInCombinatorics

This file documents the status of the PolynomialMethodInCombinatorics roadmap up until `844a816` (2026-12-14T00:41:32Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three of the five layers are done: the restricted-sum theorems (Layer 1), the low-degree polynomial toolkit (Layer 3), and both of Dvir's Kakeya bounds (Layer 4). The grid-cover and regular-subgraph layer (Layer 2) and the joints layer (Layer 5) have not begun. The tree index holds nothing under any of their target names.

### Named results

- **The theorem of Dias da Silva and Hamidoune** ([`Finset.min_le_card_restrictedSumset_const`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/Polynomial/RestrictedSumset.html#Finset.min_le_card_restrictedSumset_const)) — for a prime `p` and a set `A` of residues modulo `p`, the sums of `s` distinct elements of `A` take at least `min(p, s|A| − s² + 1)` values. The case `s = 2` is the Erdős–Heilbronn conjecture.
- **The Alon–Nathanson–Ruzsa theorem** ([`MvPolynomial.le_card_polySumset`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/Polynomial/RestrictedSumset.html#MvPolynomial.le_card_polySumset)) — if the coefficient of `∏ xᵢ^cᵢ` in `(∑ xᵢ)^m · h` is nonzero, the sums over grid points where `h` does not vanish take at least `m + 1` values. It is proved over any integral domain, which is more general than the roadmap's fields.
- **Dvir's theorem on Kakeya sets** ([`Finset.choose_le_card_of_isKakeya`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Kakeya.html#Finset.choose_le_card_of_isKakeya)) — over a field with `q` elements, a set of points of `Fⁿ` containing a full line in every direction has at least `(q + n − 1 choose n)` points, and so at least `qⁿ / n!`.
- **Dvir's bound for rich lines** ([`Finset.choose_le_card_of_many_rich_lines`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Kakeya.html#Finset.choose_le_card_of_many_rich_lines)) — if more than `d q^(n−1)` directions each have a line carrying `d + 2` points of `K`, then `|K| ≥ (d + n − 1 choose n − 1)`.
- **Polynomials through few points** ([`Finset.exists_ne_zero_totalDegree_le_eval_eq_zero`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/VanishingOnFinset.html#Finset.exists_ne_zero_totalDegree_le_eval_eq_zero)) — fewer than `(b + n choose n)` points of `Kⁿ` always lie on a nonzero polynomial of total degree at most `b`. This step starts every vanishing-polynomial argument in the roadmap.

### Notable definitions and infrastructure

- **The Vandermonde coefficient formula** ([`MvPolynomial.coeff_sum_X_pow_mul_vandermonde_mul_prod_factorial`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Vandermonde.html#MvPolynomial.coeff_sum_X_pow_mul_vandermonde_mul_prod_factorial)) — Alon's Lemma 4.4, which computes the coefficient of a monomial in a power of the sum of the variables times the Vandermonde product. It is what makes the Alon–Nathanson–Ruzsa hypothesis checkable for sums of distinct elements.
- **Restricted sumsets** ([`TauCeti.restrictedSumset`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/RestrictedSumset.html#TauCeti.restrictedSumset)) — sums of pairwise distinct representatives of a family of finite sets. The Vandermonde product cuts out exactly this restriction ([`TauCeti.polySumset_vandermonde`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/Polynomial/RestrictedSumset.html#TauCeti.polySumset_vandermonde)), which links the combinatorial statement to the polynomial one.
- **Vanishing along a line** ([`MvPolynomial.eval_eq_zero_of_eval_eq_zero_on_line`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/LineRestriction.html#MvPolynomial.eval_eq_zero_of_eval_eq_zero_on_line)) — a polynomial that vanishes at more points of a line than its degree vanishes on the whole line. Together with its one-variable form, it is the input the joints argument will need.

### Roadmap coverage

Layers 1, 3 and 4 are done. Layer 1 covers 1.1–1.4; 1.3 appears as [`TauCeti.le_card_restrictedSumset_of_injective`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/Polynomial/RestrictedSumset.html#TauCeti.le_card_restrictedSumset_of_injective) rather than under the README's name. Layer 3 covers 3.1–3.3, and Layer 4 covers 4.1 and 4.2. Layers 2 and 5 are untouched. The tree index has no `sum_card_sub_one_le_card_of_covers`, `subDegree`, `exists_regular_subgraph`, `IsJoint` or `card_pow_le_of_isJoint`, and nothing whose docstring mentions Alon–Füredi, regular subgraphs or joints of lines.

## The frontier

- **The joints theorem (5.1)** — define `IsJoint` and prove `|J|^(d−1) ≤ 4ᵈ d! |L|ᵈ` for lines in `Kᵈ` over every field. Its Layer 3 inputs are in place. The hard part is positive characteristic, where a polynomial of least degree whose partial derivatives all vanish must be shown constant by taking a `p`-th root over a perfect or algebraic closure.
- **Covering all but one point of a grid (2.1)** — the Alon–Füredi bound: at least `∑ (|Sᵢ| − 1)` affine hyperplanes are needed. It depends on no other layer and rests on Mathlib's Combinatorial Nullstellensatz alone.
- **Regular subgraphs (2.2)** — define `subDegree` and prove that a multigraph with more than `(q − 1)|V|` edges and maximum degree at most `2q − 1` has a `q`-regular subgraph when `q` is a prime power. Beyond the Nullstellensatz, it needs Lucas's theorem applied to elementary symmetric polynomials.
