<!--tauceti-status:v1 {"roadmap":"ExplicitNumberFields","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"class-number lemma as h at most a divisor sum for every admissible b; Euler-factor bounds; eta_K and relative class number; 0.4a, 0.5, 0.6","state":"partial"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"}],"readme_sha":"755889ba4cf8271909a2b4341c9489a1d191f5af801d6c3f6ceaa00a4eb03cf1","roadmap":"ExplicitNumberFields","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: ExplicitNumberFields

This file documents the status of the ExplicitNumberFields roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work so far is all in Layer 0. The Minkowski constant and the real Minkowski bound (0.1) are done, and so is the Nicolas–Tenenbaum divisor-sum bound of 0.3. The class-number lemma and the local Euler factors are only partly there, and the rest of Layer 0 has not appeared. For Layers 1–7 the supplied material shows nothing, and their state is not established here.

### Named results

- **Minkowski's bound for ideal classes** — every ideal class of a number field contains a nonzero integral ideal of norm at most b_K = μ_K √d ([`exists_ideal_of_absNorm_le_minkowskiClassBound`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ClassNumber/Minkowski.html#ClassGroup.exists_ideal_of_absNorm_le_minkowskiClassBound)). Together with 1 ≤ b_K ≤ √d ([`minkowskiClassBound_le_sqrt_abs_discr`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ClassNumber/Minkowski.html#TauCeti.NumberField.minkowskiClassBound_le_sqrt_abs_discr)), this makes √d an admissible bound.
- **Minkowski's bound as an ideal count** — the class number is at most the number of nonzero integral ideals of norm at most x, for every x ≥ b_K ([`classNumber_le_card_idealsLE`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ClassNumber/Minkowski.html#TauCeti.NumberField.classNumber_le_card_idealsLE)).
- **The Nicolas–Tenenbaum bound** — for real x ≥ 1, Σ_{m ≤ x} τ_{k+1}(m) ≤ (x/k!)(log x + k)^k, exactly the form 0.3 asks for ([`sum_Ioc_zeta_pow_le_div_factorial_mul_log_add_pow`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticFunction/DivisorBounds.html#ArithmeticFunction.sum_Ioc_zeta_pow_le_div_factorial_mul_log_add_pow)).
- **Minkowski's generation theorem** — the classes of prime ideals of norm at most any B ≥ b_K generate the class group ([`closure_classGroupMk_image_absNorm_le_eq_top`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ClassNumber/Minkowski.html#TauCeti.NumberField.closure_classGroupMk_image_absNorm_le_eq_top)).
- **Minkowski's class-number bound for quadratic fields** — 2h ≤ B(B + 1) with B = ⌊(4/π)^{r₂} √|D| / 2⌋ ([`two_mul_classNumber_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Quadratic/MinkowskiBound.html#TauCeti.NumberField.two_mul_classNumber_le)).

### Notable definitions and infrastructure

- **The Minkowski constant and the real Minkowski bound** — μ_K = (4/π)^{r₂} n!/nⁿ ([`minkowskiConstant`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ClassNumber/Minkowski.html#TauCeti.NumberField.minkowskiConstant)) and b_K = μ_K √d ([`minkowskiClassBound`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ClassNumber/Minkowski.html#TauCeti.NumberField.minkowskiClassBound)). The inequality 0 < μ_K ≤ 1 ([`minkowskiConstant_le_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ClassNumber/Minkowski.html#TauCeti.NumberField.minkowskiConstant_le_one)) is what lets Layer 5 replace b_K by √d.
- **The local Euler factor at s = 1** — Π_K(p), the product of (1 − N𝔭⁻¹)⁻¹ over the height-one primes containing p ([`localEulerFactorAtOne`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/LocalEulerFactor.html#TauCeti.NumberField.localEulerFactorAtOne)). So far it has only its product formula and its value at 1.
- **Sum–integral comparison for decreasing functions** — the right-endpoint sum is at most the integral ([`AntitoneOn.sum_Ioc_le_integral`](https://taucetiproject.org/docs/TauCeti/Analysis/SumIntegralComparisons.html#AntitoneOn.sum_Ioc_le_integral)). Together with the closed-form integral of (log(x/t) + a)^k/t, it drives the Nicolas–Tenenbaum induction.

### Roadmap coverage

Layer 0 is partial. In 0.1, everything is done except a separate statement that every ideal class has a representative of norm at most b_K; this follows from Minkowski's theorem, which is in place. In 0.3, the Nicolas–Tenenbaum bound is done. The class-number lemma exists only in its ideal-count form at b ≥ b_K, not as h ≤ Σ_{m ≤ b} τ_n(m) for every admissible b. In 0.2 the local Euler factor is only a definition. Nothing has appeared for the CM-field character and relative class number (0.4), the continued Euler product of an abelian field (0.4a), the conjectural and gap predicates (0.5), or the least primitive roots (0.6). Layers 1–7 (convexity and digamma remainders, ideal counts, the residue, zeros of ζ_K, class numbers, primitive roots and prime ideals) are unassessed. Nothing for them is in the supplied material, and no earlier report records their state.

## The frontier

- **The class-number lemma in divisor-sum form** — h_K ≤ Σ_{m ≤ b} τ_n(m) for every admissible b. The injection into ideals of norm at most b is essentially done, but it needs to be stated for an arbitrary admissible b rather than only for b ≥ b_K. The remaining step is the coefficient bound a_K(m) ≤ τ_n(m), which the roadmap takes from AnalyticNumberTheoryPartI §2.15a.
- **Bordellès' regulator-free bound** — h_K ≤ (2^{n−1}/(n−1)!) √d (log d)^{n−1} in 5.3. With the lemma above at b = √d, every other ingredient is now in place: the Nicolas–Tenenbaum bound, b_K ≤ √d, and Mathlib's `abs_discr_ge'`. No finite verification is needed.
- **The local Euler factor API** — the bounds 1 ≤ Π_K(p) ≤ (p/(p−1))ⁿ at primes, the products Π_K(S) and Λ_S over finite sets, and the identification of Π_K(p) with the Euler factor of ζ_K at s = 1 (from LFunctions Layer 3).
- **The rest of Layer 0** — the quadratic Hecke character η_K, `relativeClassNumber` with h_{K⁺} ∣ h_K, and the relative class-number formula. These need ClassFieldTheory Layer 13's Hilbert class field and the gap predicate for Artin-map norm compatibility. The predicates of 0.5 and the least primitive roots of 0.6 are also missing; they have no prerequisites beyond definitions.
- **Layer 1** — Rademacher's convexity bound and the digamma and trigamma remainders, which Layers 4 and 7 and ComputationalNumberTheory consume. Their state should be established in the next report.
