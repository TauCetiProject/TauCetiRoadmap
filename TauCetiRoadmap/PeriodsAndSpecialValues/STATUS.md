<!--tauceti-status:v1 {"roadmap":"PeriodsAndSpecialValues","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer PS.0","state":"unassessed"},{"id":"Layer PS.1","state":"unassessed"},{"id":"Layer PS.2","state":"unassessed"},{"id":"Layer PS.3","state":"unassessed"},{"id":"Layer PS.4","state":"unassessed"},{"id":"Layer PS.5","state":"unassessed"},{"id":"Layer PS.6","state":"unassessed"},{"id":"Layer PS.7","state":"unassessed"},{"id":"Layer PS.8","state":"unassessed"},{"id":"Layer PS.9","remaining":"Zagier's evaluation, the shuffle side with iterated integrals and regularizations, and the whole motivic part through the Hoffman basis","state":"partial"}],"readme_sha":"e33e7879763e9972273033db92574f64170843ce3ab9d1f587a51ab4d63aef5b","roadmap":"PeriodsAndSpecialValues","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: PeriodsAndSpecialValues

This file documents the status of the PeriodsAndSpecialValues roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The only work established so far is at the analytic start of the multiple zeta value case study (Layer PS.9). Convergent multiple zeta values, the stuffle relation, Euler's all-two evaluation and Zagier's coefficients are proved. Zagier's evaluation, the shuffle side, the regularizations and the entire motivic part are still open. No report so far records anything landing for the period, L-function or fundamental-line layers PS.0–PS.8.

### Named results

- **Convergence of multiple zeta values** — the nested series Σ_{n₁ > ⋯ > n_r > 0} ∏ n_i^{−k_i} of a positive index converges exactly when the index is admissible, that is, empty or with first entry at least 2 ([`summable_term_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MultipleZeta/Basic.html#TauCeti.MultipleZeta.summable_term_iff)). In depth one the value agrees with Mathlib's Riemann zeta ([`ofReal_multipleZeta_singleton`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MultipleZeta/Basic.html#TauCeti.ofReal_multipleZeta_singleton)).
- **The stuffle relation** — for admissible k and l, ζ(k)ζ(l) is the sum of ζ(w) over the stuffle product k * l, counted with multiplicity ([`multipleZeta_mul_eq_sum_stuffles`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MultipleZeta/Stuffle.html#TauCeti.multipleZeta_mul_eq_sum_stuffles)). It gives ζ(2, 2) = π⁴/120 ([`multipleZeta_two_two`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MultipleZeta/Stuffle.html#TauCeti.multipleZeta_two_two)).
- **Euler's all-two evaluation** — ζ({2}^m) = π^{2m}/(2m + 1)! for every m ≥ 0, which is the formula `mzv_allTwo` of PS.9.17 ([`multipleZeta_replicate_two`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MultipleZeta/AllTwo.html#TauCeti.multipleZeta_replicate_two)). It comes from identifying ∏(1 + y/n²) with the generating function of these values.
- **The dyadic denominators of Zagier's coefficients** — the denominator of c(a, b, r) divides 2^{2r−1} ([`den_zagierCoeff_dvd`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MultipleZeta/ZagierCoeff.html#TauCeti.MultipleZeta.den_zagierCoeff_dvd)). The exact 2-adic valuation and nonvanishing for a < r are also proved. This is the arithmetic input that PS.9.21 needs for Brown's determinant argument.

### Notable definitions and infrastructure

- **Truncated multiple zeta sums** ([`truncatedSum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MultipleZeta/TruncatedSum.html#TauCeti.MultipleZeta.truncatedSum)) — the finite partial sums over n₁ ≤ N. Algebraic identities can be proved for them exactly and then passed to the limit, which is how the stuffle relation was obtained. The same route should serve further series identities.
- **The stuffle product on indices** ([`stuffles`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MultipleZeta/Stuffle.html#TauCeti.MultipleZeta.stuffles)) — the list of terms with multiplicity, shown to preserve weight, positivity and admissibility. For now this is a list presentation, not the algebra structure on H¹ that PS.9.2 asks for.
- **Zagier's coefficients and the one-three index** ([`zagierCoeff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MultipleZeta/ZagierCoeff.html#TauCeti.MultipleZeta.zagierCoeff), [`oneThree`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MultipleZeta/ZagierCoeff.html#TauCeti.MultipleZeta.oneThree)) — the descending-convention data in which Zagier's evaluation (PS.9.17) and its motivic lift (PS.9.18) will be stated.

### Roadmap coverage

Layer PS.9 is partial. PS.9.1 is essentially done, though the ascending dictionary is not recorded as a separate statement. PS.9.4 is done on the stuffle side only: ζ(3, 1) = ζ(4)/4 and shuffle multiplicativity are missing. PS.9.16 is done apart from the explicit swap c_desc(a, b, r) = c_asc(b, a, r). Of PS.9.17, only the all-two formula is proved. PS.9.2 has only the list stuffle product. Nothing has landed for PS.9.3, PS.9.5–PS.9.7, or the motivic sections PS.9.8–PS.9.23. Layers PS.0–PS.8 are unassessed: nothing for them landed in this window, and no earlier report exists to say whether any of their targets were met before it.

## The frontier

- **Zagier's evaluation (PS.9.17)** — the coefficients and the all-two values are in place. What remains is the generating function of the one-three values, the comparison with the binomial candidate at integer points, and the Phragmén–Lindelöf and Liouville argument in the strip.
- **The convergent shuffle relation (PS.9.2–PS.9.4)** — needs the two-letter word algebra, matched with the supplied Coleman word algebra, and the iterated integrals with their endpoint limits. Only then do ζ(3, 1) = ζ(4)/4 and full double shuffle follow.
- **The regularizations and ρ (PS.9.5–PS.9.7)** — wait on the shuffle side and on the polynomial decomposition of H¹ over H⁰.
- **The motivic part of PS.9** — mixed Tate motives over ℤ, the motivic path torsor and Brown's algebra. These depend on MotivesAndAlgebraicCycles and on the formal-period evaluation of PS.2.
- **Comparison determinant lines and Deligne's periods (PS.0)** — the start of the arithmetic route. They need the Betti and de Rham realizations with their comparison from MotivesAndAlgebraicCycles MC.2 and ComplexComparisonPartII C5.
