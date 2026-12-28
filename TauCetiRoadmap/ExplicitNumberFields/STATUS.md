<!--tauceti-status:v1 {"roadmap":"ExplicitNumberFields","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Π_K(S), Λ_S, the inert criterion at 2 and the Euler-factor identification; 0.4, 0.4a, 0.5, 0.6 and Serre's bound 0.7","state":"partial"},{"id":"Layer 1","remaining":"Rademacher's convexity bound for ζ_K and the explicit digamma and trigamma series remainder bounds","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"Bordellès' first, second and fifth forms (need Piltz bounds), 5.1, 5.4, 5.5 and 5.7","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"4b951b729944f5d928a7c7347a7b3d6a2dfe6fcac4f0a07754b5bfea27aebf18","roadmap":"ExplicitNumberFields","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: ExplicitNumberFields

This file documents the status of the ExplicitNumberFields roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap now has its first end theorem, Bordellès' regulator-free bound for the class number. In Layer 0, the Minkowski constant (0.1) and the class-number lemma with the Nicolas–Tenenbaum bound (0.3) are done, along with most of the single-prime Euler-factor statements (0.2). Everything from 0.4 onward is still missing. Layer 1 has only its series identities, Layer 5 has only two of the forms in 5.3, and searches of the documentation find none of the named targets of Layers 2–4, 6 and 7.

### Named results

- **Bordellès' regulator-free class-number bound** — h_K ≤ (2^{n−1}/(n−1)!) √d (log d)^{n−1} for every number field of degree n and absolute discriminant d ([`classNumber_le_bordelles`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EffectiveBounds/ClassNumber/Bordelles.html#TauCeti.NumberField.classNumber_le_bordelles)). Its general form allows any a with 2(n − 1) ≤ a log d in place of a = 3 ([`classNumber_le_bordelles_of_two_mul_le_mul_log`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EffectiveBounds/ClassNumber/Bordelles.html#TauCeti.NumberField.classNumber_le_bordelles_of_two_mul_le_mul_log)).
- **The class-number lemma** — if every ideal class contains a nonzero integral ideal of norm at most b, then h_K ≤ Σ_{m ≤ b} τ_n(m) ([`classNumber_le_sum_Ioc_zeta_pow_of_forall_exists_absNorm_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EffectiveBounds/ClassNumber/Bordelles.html#TauCeti.NumberField.classNumber_le_sum_Ioc_zeta_pow_of_forall_exists_absNorm_le)). This is 0.3 in full generality.
- **The Nicolas–Tenenbaum bound** — for real x ≥ 1, Σ_{m ≤ x} τ_{k+1}(m) ≤ (x/k!)(log x + k)^k ([`sum_Ioc_zeta_pow_le_div_factorial_mul_log_add_pow`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticFunction/DivisorBounds.html#ArithmeticFunction.sum_Ioc_zeta_pow_le_div_factorial_mul_log_add_pow)).
- **Minkowski's bound for ideal classes** — every ideal class contains a nonzero integral ideal of norm at most b_K = μ_K √d ([`exists_ideal_of_absNorm_le_minkowskiClassBound`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ClassNumber/Minkowski.html#ClassGroup.exists_ideal_of_absNorm_le_minkowskiClassBound)). Since b_K ≤ √d, √d is an admissible bound.
- **The local Euler-factor bound** — at a rational prime, Π_K(p) ≤ (p/(p−1))ⁿ ([`localEulerFactorAtOne_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/LocalEulerFactor/Bounds.html#TauCeti.NumberField.localEulerFactorAtOne_le)), with equality exactly at completely split primes.

### Notable definitions and infrastructure

- **The Minkowski constant and the real Minkowski bound** — μ_K = (4/π)^{r₂} n!/nⁿ ([`minkowskiConstant`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ClassNumber/Minkowski.html#TauCeti.NumberField.minkowskiConstant)) and b_K = μ_K √d ([`minkowskiClassBound`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ClassNumber/Minkowski.html#TauCeti.NumberField.minkowskiClassBound)). Because μ_K ≤ 1, the bounds of Layer 5 can work at √d.
- **The sharp coefficient bound** — the number of ideals of norm m is at most τ_n(m) ([`dedekindZetaCoeff_le_zeta_pow`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EffectiveBounds/IdealCount/NormFiber.html#TauCeti.dedekindZetaCoeff_le_zeta_pow)). It is the input 0.3 consumes and the coefficient majorant Rademacher's bound in 1.1 needs.
- **The local Euler factor at s = 1** — Π_K(p), the product of (1 − N𝔭⁻¹)⁻¹ over the height-one primes above p ([`localEulerFactorAtOne`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/LocalEulerFactor/Basic.html#TauCeti.NumberField.localEulerFactorAtOne)). It has its lower bound 1, its values over ℚ and at split and inert primes, and the 2-adic normalisation Π_K(2)/2ⁿ ≤ 1.

### Roadmap coverage

Layer 0 is partial. Sub-layers 0.1 and 0.3 are done. Sub-layer 0.2 is done for single primes, except for the inert criterion at 2. It still lacks the products Π_K(S) and Λ_S and the identification of Π_K(p) with ζ_K's Euler factor. Nothing was found for the CM character and relative class number (0.4), the continued Euler product (0.4a), the predicates of 0.5, the least primitive roots of 0.6, or Serre's relative-discriminant bound in 0.7, new to the README. Layer 1 is partial: Gauss's series for ψ and ψ′ are there ([`hasSum_gaussSeries`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/GaussSeries.html#Complex.hasSum_gaussSeries)). The explicit remainder bounds and Rademacher's bound are not. Layer 5 is partial: 5.3's third and fourth forms are done, but its first, second and fifth forms are not, and neither are 5.1, 5.4, 5.5 and 5.7. Layers 2, 3, 4, 6 and 7 are untouched. Searches for Widmer's and Debaene's counts, Friedman's and Stark's residue bounds, least primitive roots and the Garcia–Lee Mertens theorem found nothing.

## The frontier

- **Bordellès' remaining forms and the cubic and quartic bounds** — h_K ≤ b(log b + γ + 1/b)^{n−1}, h_K ≤ 2b(log b)^{n−1}, the fifth form of 5.3, and 5.4. The class-number lemma is in place, so each needs only its Piltz divisor-sum bound from ExplicitMultiplicativeFunctions §§7.5 and 7.9. A search for those bounds found nothing in the tree.
- **The rest of the local Euler factors** — the inert criterion Π_K(2)/2ⁿ = 1/(2ⁿ − 1), the products Π_K(S) and Λ_S with their lower bound 1, and the identification with ζ_K's Euler factor at s = 1. The last one needs the Euler product of LFunctions Layer 3.
- **The digamma and trigamma remainders** — |ψ(z) − D_N(z)| ≤ |z − 1|/(N − 1 + a) and |ψ′(z) − T_N(z)| ≤ 1/(N − 1 + a), as tail estimates of the Gauss series already in the tree.
- **Rademacher's convexity bound** — the instance of ExplicitZetaBounds §3.2 at `dedekindZetaData K`. The coefficient majorant it needs is now available.
- **Serre's bound for relative discriminants (0.7)** — the relative discriminant and its tower formula are in the tree ([`relDiscr_tower`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Discriminant/Relative.html#TauCeti.NumberField.relDiscr_tower)). The bound itself, and the different estimate v_P(𝔇) ≤ e − 1 + v_P(e) it rests on, were not found.
