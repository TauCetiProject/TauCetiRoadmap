<!--tauceti-status:v1 {"roadmap":"PeriodsAndSpecialValues","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052","ts":"2026-12-28T05:27:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer PS.0","remaining":"attach motives' realizations; basis-free determinant element; infinity involution; Deligne's plus/minus periods; Tate and elliptic normalizations","state":"partial"},{"id":"Layer PS.1","state":"unassessed"},{"id":"Layer PS.2","state":"unassessed"},{"id":"Layer PS.3","state":"unassessed"},{"id":"Layer PS.4","state":"unassessed"},{"id":"Layer PS.5","state":"unassessed"},{"id":"Layer PS.6","state":"unassessed"},{"id":"Layer PS.7","state":"unassessed"},{"id":"Layer PS.8","remaining":"the geometric quartic family, Picard–Fuchs, monodromy, Frobenius log solutions, mirror map and its integrality, and all Dwork quintic sections","state":"partial"},{"id":"Layer PS.9","remaining":"algebra structures on H¹, endpoint limits and shuffle double shuffle, the regularizations, Zagier's evaluation, and the motivic part through the Hoffman basis","state":"partial"}],"readme_sha":"8e65fcabb18af78e974a9dad507380d1d47535ef1e805fe5e7bd535687cc1afa","roadmap":"PeriodsAndSpecialValues","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052"}-->
# Status: PeriodsAndSpecialValues

This file documents the status of the PeriodsAndSpecialValues roadmap up until `889d196` (2026-12-28T05:27:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most work is in the analytic case studies. PS.9 has a developed series side for multiple zeta values and the shuffle formula for iterated integrals, but no endpoint limit joining them. PS.8 has the Dwork quartic's holomorphic period and nothing geometric. PS.0 has the linear algebra of period classes, not yet attached to motives. Nothing has been found for the motivic part of PS.9 or for PS.1–PS.7.

### Named results

- **The stuffle relation** — for admissible k and l, ζ(k)ζ(l) is the sum of ζ(w) over the stuffle product k * l, counted with multiplicity ([`multipleZeta_mul_eq_sum_stuffles`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MultipleZeta/Stuffle.html#TauCeti.multipleZeta_mul_eq_sum_stuffles)).
- **The shuffle product formula for iterated integrals** — for kernels continuous on [a, b], the product of the iterated integrals of two words is the sum of the iterated integrals over their shuffles. It is also specialised to the multiple zeta kernels dt/t and dt/(1 − t) ([`iteratedIntegral_mul`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/IntervalIntegral/Iterated.html#TauCeti.iteratedIntegral_mul)).
- **Euler's all-two evaluation** — ζ({2}^m) = π^{2m}/(2m + 1)! for every m ≥ 0, the all-two formula of PS.9.17 ([`multipleZeta_replicate_two`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MultipleZeta/AllTwo.html#TauCeti.multipleZeta_replicate_two)).
- **Clausen's formula** — ₂F₁(a, b; a + b + 1/2; z)² = ₃F₂(2a, 2b, a + b; 2a + 2b, a + b + 1/2; z) on the open unit disc when 2a + 2b is not a nonpositive integer ([`ordinaryHypergeometric_sq_eq_regularizedHGFun`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Clausen.html#TauCeti.ordinaryHypergeometric_sq_eq_regularizedHGFun)).
- **The quartic hypergeometric symmetric square** — for |256z| < 1, the Dwork quartic's holomorphic period w₀(z) = Σ (4n)!/(n!)⁴ zⁿ equals ₂F₁(1/8, 3/8; 1; 256z)², which is PS.8.7 ([`quarticW0_eq_ordinaryHypergeometric_sq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Dwork/QuarticPeriod.html#TauCeti.quarticW0_eq_ordinaryHypergeometric_sq)).

### Notable definitions and infrastructure

- **The period class of a comparison** ([`periodClass`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Periods/ComparisonClass.html#LinearEquiv.periodClass)) — the determinant class of an isomorphism of scalar-extended finite free modules, taken modulo coefficient units. Its simultaneous form over all complex embeddings of a number field is [`ComplexPeriodClass`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Periods/ComparisonClass.html#TauCeti.ComplexPeriodClass). Deligne's period classes will be built on it.
- **The comparison operator ρ** ([`comparisonOperator`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MultipleZeta/ComparisonOperator.html#TauCeti.MultipleZeta.comparisonOperator)) — the operator ρ = A(d/dT) of Ihara, Kaneko and Zagier on ℝ[T]. PS.9.7 will use it to compare the two regularizations.
- **The word encoding of indices** ([`indexWordEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MultipleZeta/Word.html#TauCeti.MultipleZeta.indexWordEquiv)) — a bijection between positive indices and words ending in 1. Restricted to admissible indices, it gives the carriers of H¹ and H⁰.

### Roadmap coverage

Layer PS.0 is partial. PS.0.1 and PS.0.3 are present at the level of classes, for abstract comparisons of scalar extensions. That includes simultaneous classes over all embeddings and their components. Nothing yet takes a motive's Betti and de Rham realizations as input, and there is no basis-free element of Hom(det B, det D) ⊗ ℂ. Searches found nothing for the infinity involution (PS.0.2), Deligne's plus and minus periods (PS.0.4) or the Tate and elliptic normalizations (PS.0.5).

Layer PS.9 is partial. PS.9.1, PS.9.6 and PS.9.16 are done; for PS.9.16 the only gap is the explicit swap c_desc(a, b, r) = c_asc(b, a, r). PS.9.2 has the shuffles, the stuffles and the encoding, but not the algebra structures on H¹. PS.9.3 has iterated integrals and their shuffle formula, but no endpoint limit to ζ and no regularization. PS.9.4 is done on the stuffle side only. PS.9.17 has only the all-two formula. PS.9.21 has the general p-adic determinant criterion ([`det_ne_zero_of_padicValRat`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Determinant/Valuation.html#Matrix.det_ne_zero_of_padicValRat)) but not the Hoffman matrices it applies to. Nothing was found for PS.9.5, PS.9.7 or any of the motivic sections.

Layer PS.8 is partial. PS.8.7 is done, and PS.8.6 has the coefficients A_n and their recurrence but no logarithmic solutions. Nothing was found for the geometric family, Picard–Fuchs, monodromy, the mirror coordinate or the quintic.

Layers PS.1–PS.7 remain unassessed. Searches for critical integers, Deligne's normalized-value predicate and fundamental lines found nothing.

## The frontier

- **Endpoint limits and convergent double shuffle (PS.9.3–PS.9.4)** — show that I_{a,b}(encode k) tends to ζ(k) as a → 0⁺ and b → 1⁻ for admissible k. This gives ζ(3, 1) = ζ(4)/4.
- **The word algebras and regularizations (PS.9.2, PS.9.5, PS.9.7)** — put the shuffle and stuffle algebra structures on H¹, decompose them as polynomial algebras over H⁰, and prove Z_⧢ = ρ ∘ Z_*.
- **The quartic Frobenius basis and mirror coordinate (PS.8.6, PS.8.9)** — g_n, h_n, the three logarithmic solutions and q = z·exp(g/w₀), with coefficients 1, 104, 15188.
- **Zagier's evaluation (PS.9.17)** — the generating function of ζ(2, …, 2, 3, 2, …, 2) and the Phragmén–Lindelöf and Liouville argument.
- **Periods of motives (PS.0.1–PS.0.5)** — feed the Betti–de Rham comparison of a motive into the period class, then build the infinity involution and Deligne's c^±. This needs realizations from MotivesAndAlgebraicCycles and ComplexComparisonPartII.
