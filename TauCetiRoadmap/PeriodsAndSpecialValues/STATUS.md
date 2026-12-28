<!--tauceti-status:v1 {"roadmap":"PeriodsAndSpecialValues","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239","ts":"2026-12-21T15:16:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer PS.0","state":"unassessed"},{"id":"Layer PS.1","state":"unassessed"},{"id":"Layer PS.2","state":"unassessed"},{"id":"Layer PS.3","state":"unassessed"},{"id":"Layer PS.4","state":"unassessed"},{"id":"Layer PS.5","state":"unassessed"},{"id":"Layer PS.6","state":"unassessed"},{"id":"Layer PS.7","state":"unassessed"},{"id":"Layer PS.8","remaining":"the geometric quartic family, Picard–Fuchs, monodromy, Frobenius log solutions, mirror map and its integrality, and all Dwork quintic sections","state":"partial"},{"id":"Layer PS.9","remaining":"algebra structures on H¹, endpoint limits and shuffle double shuffle, the regularizations, Zagier's evaluation, and the motivic part through the Hoffman basis","state":"partial"}],"readme_sha":"aa8d6ff2e969207a296e24b7f96cb80c046a4d01502e94f0077fd175760b25ff","roadmap":"PeriodsAndSpecialValues","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239"}-->
# Status: PeriodsAndSpecialValues

This file documents the status of the PeriodsAndSpecialValues roadmap up until `08f33bc` (2026-12-21T15:16:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work so far is in the two analytic case studies. In PS.9 the series side of multiple zeta values is well developed and the iterated-integral side has its shuffle formula, but no endpoint limit joins them yet. In PS.8 the Dwork quartic's holomorphic period and its symmetric-square identity are in place, and nothing geometric is. Nothing has been found for the motivic part of PS.9 or for PS.0–PS.7.

### Named results

- **The stuffle relation** — for admissible k and l, ζ(k)ζ(l) is the sum of ζ(w) over the stuffle product k * l, counted with multiplicity ([`multipleZeta_mul_eq_sum_stuffles`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MultipleZeta/Stuffle.html#TauCeti.multipleZeta_mul_eq_sum_stuffles)).
- **The shuffle product formula for iterated integrals** — for kernels continuous on [a, b], the product of the iterated integrals of two words is the sum over their shuffles, with multiplicity ([`iteratedIntegral_mul`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/IntervalIntegral/Iterated.html#TauCeti.iteratedIntegral_mul)). It is specialised to the multiple zeta kernels dt/t and dt/(1 − t).
- **Euler's all-two evaluation** — ζ({2}^m) = π^{2m}/(2m + 1)! for every m ≥ 0, which is the all-two formula of PS.9.17 ([`multipleZeta_replicate_two`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MultipleZeta/AllTwo.html#TauCeti.multipleZeta_replicate_two)).
- **Clausen's formula** — ₂F₁(a, b; a + b + 1/2; z)² = ₃F₂(2a, 2b, a + b; 2a + 2b, a + b + 1/2; z) on the open unit disc when 2a + 2b is not a nonpositive integer ([`ordinaryHypergeometric_sq_eq_regularizedHGFun`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Clausen.html#TauCeti.ordinaryHypergeometric_sq_eq_regularizedHGFun)).
- **The quartic hypergeometric symmetric square** — for |256z| < 1, the holomorphic period w₀(z) = Σ (4n)!/(n!)⁴ zⁿ of the Dwork quartic equals ₂F₁(1/8, 3/8; 1; 256z)² ([`quarticW0_eq_ordinaryHypergeometric_sq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Dwork/QuarticPeriod.html#TauCeti.quarticW0_eq_ordinaryHypergeometric_sq)). This is PS.8.7.

### Notable definitions and infrastructure

- **The comparison operator ρ** ([`comparisonOperator`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MultipleZeta/ComparisonOperator.html#TauCeti.MultipleZeta.comparisonOperator)) — the operator ρ = A(d/dT) of Ihara, Kaneko and Zagier, a linear automorphism of ℝ[T], with A(u) = exp(Σ (−1)ⁿ ζ(n) uⁿ/n). Regularized double shuffle (PS.9.7) will use it to relate the two regularizations.
- **The word encoding of indices** ([`indexWordEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MultipleZeta/Word.html#TauCeti.MultipleZeta.indexWordEquiv)) — a bijection between positive indices and words ending in 1, which restricts to admissible indices and admissible words ([`admissibleWordEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MultipleZeta/Word.html#TauCeti.MultipleZeta.admissibleWordEquiv)).
- **The p-adic determinant criterion** ([`det_ne_zero_of_padicValRat`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Determinant/Valuation.html#Matrix.det_ne_zero_of_padicValRat)) — a rational matrix whose nonzero diagonal entries are p-adically dominant in their columns, strictly so below the diagonal, has nonzero determinant. This is the general half of Brown's argument (PS.9.21).

### Roadmap coverage

Layer PS.9 is partial. PS.9.1, PS.9.6 and PS.9.16 are done; for PS.9.16 the only gap is the explicit swap c_desc(a, b, r) = c_asc(b, a, r). PS.9.2 has the list shuffles, the stuffles and the encode–decode bijection, but not the algebra structures on H¹ or the equivalence with the Coleman word algebra. PS.9.3 has iterated integrals and their shuffle formula, but not the endpoint limit to ζ, the polylogarithm limit or tangential regularization. PS.9.4 is done on the stuffle side only. PS.9.17 has only the all-two formula. PS.9.21 has the general criterion but not its application to the Hoffman matrices. Searches found nothing for PS.9.5, PS.9.7, or the motivic sections PS.9.8–PS.9.15, PS.9.18–PS.9.20 and PS.9.22–PS.9.24.

Layer PS.8 is partial. PS.8.7 is done. For PS.8.6, the coefficients A_n and their recurrence exist, but the logarithmic corrections and the Frobenius basis do not. Nothing was found for the geometric family, Picard–Fuchs, monodromy, the mirror coordinate or the quintic.

Layers PS.0–PS.7 remain unassessed. Searches for comparison determinant lines, Deligne's periods, critical-value predicates and fundamental lines found nothing. Their targets are assembled from other roadmaps' suppliers, so their state cannot be judged from here.

## The frontier

- **Endpoint limits and convergent double shuffle (PS.9.3–PS.9.4)** — show that I_{a,b}(encode k) tends to ζ(k) as a → 0⁺ and b → 1⁻ for admissible k. The shuffle formula and the encoding are both in place, so this would give shuffle multiplicativity of ζ and ζ(3, 1) = ζ(4)/4.
- **The word algebras and regularizations (PS.9.2, PS.9.5, PS.9.7)** — ρ is ready. What is missing is the shuffle and stuffle algebra structures on H¹ and their polynomial decomposition over H⁰, then Z_⧢ = ρ ∘ Z_*, which yields ζ(2, 1) = ζ(3).
- **Zagier's evaluation (PS.9.17)** — the coefficients and the all-two values are in place. What remains is the generating function of the values ζ(2, …, 2, 3, 2, …, 2) and the Phragmén–Lindelöf and Liouville argument.
- **The quartic Frobenius basis and mirror coordinate (PS.8.6, PS.8.9)** — the remaining pieces are g_n, h_n, the three logarithmic solutions, and q = z·exp(g/w₀) with coefficients 1, 104, 15188. These need no geometry.
- **The motivic part of PS.9 and the arithmetic layers PS.0–PS.7** — mixed Tate motives over ℤ, Brown's algebra and the comparison determinant lines all depend on MotivesAndAlgebraicCycles.
