<!--tauceti-status:v1 {"roadmap":"TuttePolynomialAndArrangements","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"duality (1.3), universality (1.4), the counts T(1,1) and T(2,1) (1.5), and the uniform-matroid and K4 checks","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"a425c2fcafafd0db67fce075cbc4e18b703909251f9bb72d4f0ebb4d312e632e","roadmap":"TuttePolynomialAndArrangements","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: TuttePolynomialAndArrangements

This file documents the status of the TuttePolynomialAndArrangements roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 has started. The Tutte polynomial of a finite matroid is defined, and its deletion–contraction recursion is proved, including the loop and coloop cases. Duality, universality and the counts of bases and independent sets are still to come. Nothing from Layers 2–4 has landed: the characteristic polynomial and broken circuits, real hyperplane arrangements and Zaslavsky's theorem, and the graph applications.

### Named results

- **Deletion–contraction for the Tutte polynomial** — if `e` is neither a loop nor a coloop, `T_M = T_(M∖e) + T_(M/e)` ([`Matroid.tuttePolynomial_eq_delete_add_contract`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/TuttePolynomial.html#Matroid.tuttePolynomial_eq_delete_add_contract)). A loop gives `T_M = y · T_(M∖e)` ([`Matroid.tuttePolynomial_eq_X_one_mul_of_isLoop`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/TuttePolynomial.html#Matroid.tuttePolynomial_eq_X_one_mul_of_isLoop)) and a coloop gives `T_M = x · T_(M/e)` ([`Matroid.tuttePolynomial_eq_X_zero_mul_of_isColoop`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/TuttePolynomial.html#Matroid.tuttePolynomial_eq_X_zero_mul_of_isColoop)). This is the roadmap's milestone 1.2.

### Notable definitions and infrastructure

- **The Tutte polynomial of a finite matroid** — the rank generating function `∑_{A ⊆ E} (x − 1)^(r(E) − r(A)) (y − 1)^(|A| − r(A))` in `MvPolynomial (Fin 2) ℤ`, in the roadmap's exponent convention ([`Matroid.tuttePolynomial`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/TuttePolynomial.html#Matroid.tuttePolynomial)). It takes the value `1` on the empty matroid, `y` on a single loop and `x` on a single coloop. Every later Tutte evaluation in the roadmap is a value of this polynomial.
- **Rank in a contraction** — for a set `C`, the rank of `X` in `M ／ C` plus the rank of `C` equals the rank of `X ∪ C` in `M` ([`Matroid.eRk_contract_add_eRk`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Minor/Rank.html#Matroid.eRk_contract_add_eRk)). Its specialisations cover a single nonloop and the deletion of a non-coloop. These are the subset-splitting tools that duality and universality will reuse.

### Roadmap coverage

Layer 1 is partial. The definition (1.1) and deletion–contraction (1.2) are done, including the three small base cases. The other 1.1 checks, for `U_(1,3)`, `U_(2,3)`, `U_(2,4)` and `K₄`, have not landed. Duality (1.3), universality (1.4) and the evaluations `T(1, 1)` and `T(2, 1)` (1.5) are still open. Layers 2, 3 and 4 are untouched: nothing for the matroid characteristic polynomial, arrangements, the cycle matroid, or chromatic and flow polynomials has landed.

## The frontier

- **Duality (1.3)** — `T_(M✶)(x, y) = T_M(y, x)`. This is the nearest target, since it needs only the definition and Mathlib's dual-rank formula, applied under the complement bijection `A ↦ E ∖ A`.
- **Universality (1.4)** — the Brylawski formula for any Tutte–Grothendieck invariant on the matroids of a finite type, with no division by `a` or `b`. Deletion–contraction is in place. What remains is the weighted version of the same splitting argument and an induction on `|E|`.
- **Bases and independent sets (1.5)** — `T(1, 1)` counts bases and `T(2, 1)` counts independent sets. The README routes these through duality as well as the definition.
- **The characteristic polynomial and broken circuits (Layer 2)** — define `χ_M`, relate it to `T_M(1 − q, 0)`, and prove Whitney's broken circuit theorem by induction on the smallest element. This needs only 1.1 and 1.2, both now in place.
- **Real arrangements (Layer 3)** — the intersection poset, Whitney's formula and Zaslavsky's theorem do not depend on the matroid layers and can start at any time.
