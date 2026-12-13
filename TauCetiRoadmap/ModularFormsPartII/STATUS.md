<!--tauceti-status:v1 {"roadmap":"ModularFormsPartII","to_sha":"de90b9f049eeed48e9df3e674da3180b10db207b","ts":"2026-12-10T01:28:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"comparison with the weakly holomorphic space of QSeriesPartitionsAndMockModularForms §8.1, and integral inverses of unit series (§1.2)","state":"partial"},{"id":"Layer 2","remaining":"the covering theorem (2.2), integral inverse of x (2.3), level-two ring (2.4), Jacobi's identity (2.6), uniformizations (2.7)","state":"partial"},{"id":"Layer 3","remaining":"the spans M2N and R2N, their field structure and finiteness, the normal stabilizer and the holonomy rank bound (3.1-3.8)","state":"partial"},{"id":"Layer 4","remaining":"nonabelian Ihara surjectivity and the generation identity","state":"untouched"},{"id":"Layer 5","remaining":"linear disjointness, p-scaling separation, degree doubling and the congruence degree (5.1-5.4); only the abstract counting lemma of 5.5 exists","state":"partial"},{"id":"Layer 6","remaining":"R2N = M2N, reduction to weight zero and the unbounded denominators theorem with its variants","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"273493e93c11a564728e05094ae28274ccc69455aaf904a72b9213d9f1783af5","roadmap":"ModularFormsPartII","to_sha":"de90b9f049eeed48e9df3e674da3180b10db207b"}-->
# Status: ModularFormsPartII

This file documents the status of the ModularFormsPartII roadmap up until `de90b9f` (2026-12-10T01:28:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is essentially complete: weak forms, bounded denominators, the geometric level and Wohlfahrt's theorem with signs are all proved, with two small side items still open. Layer 2 has λ with its theta-quotient form, cusp values and Kummer coordinates, but not the covering theorem. Layer 3 has only its base field ℚ(λ). Layer 5 has only its final counting step in abstract form. Nothing has started toward the Ihara lemma, the equality R₂N = M₂N or the unbounded denominators theorem itself.

### Named results

- **Wohlfahrt's theorem with signs** — if every SL₂(ℤ)-conjugate of T^N lies in ±Γ for a congruence subgroup Γ, then Γ(N) ≤ ±Γ. Equivalently, Γ(N) ≤ ±Γ exactly when the geometric level divides N ([`Gamma_le_adjoinNegOne_of_forall_conj_T_pow_mem`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/GeometricLevel.html#CongruenceSubgroup.IsCongruenceSubgroup.Gamma_le_adjoinNegOne_of_forall_conj_T_pow_mem), [`Gamma_le_adjoinNegOne_iff_geometricLevel_dvd`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/GeometricLevel.html#CongruenceSubgroup.IsCongruenceSubgroup.Gamma_le_adjoinNegOne_iff_geometricLevel_dvd)).
- **Weak forms as quotients by powers of Δ** — on a finite-index subgroup, f is a weak form of weight k exactly when f·Δᵐ is a modular form of weight k + 12m for some m ([`isWeakForm_iff_exists_modularForm_coe_eq_mul_discriminant_pow`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/WeakForm.html#TauCeti.isWeakForm_iff_exists_modularForm_coe_eq_mul_discriminant_pow)).
- **λ as a theta quotient** — the η quotient λ = 16(η(τ/2)η(2τ)²/η(τ)³)⁸ equals (θ₂/θ₃)⁴ on the upper half-plane, and 1 − λ = (θ₄/θ₃)⁴ ([`modularLambda_eq_jacobiThetaTwo_div_jacobiThetaThree_pow_four`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ModularLambda/Theta.html#TauCeti.ModularForm.modularLambda_eq_jacobiThetaTwo_div_jacobiThetaThree_pow_four)).
- **Γ(2)-invariance of λ** — λ(γτ) = λ(τ) for γ ∈ Γ(2), proved through the generation of Γ(2) by −I, T² and its transpose ([`modularLambda_smul`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ModularLambda/Basic.html#TauCeti.ModularForm.modularLambda_smul)).
- **Integrality of the Kummer coordinate** — the normalized N-th root x_N of x(t^N), with x = λ/16, has coefficients in ℤ[1/N], and they are integers exactly when N divides 8 ([`forall_coeff_modularLambdaKummerCoordinate_mem_range_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ModularLambda/Kummer.html#TauCeti.ModularForm.forall_coeff_modularLambdaKummerCoordinate_mem_range_iff)).

### Notable definitions and infrastructure

- **The geometric level** ([`geometricLevel`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/GeometricLevel.html#Subgroup.geometricLevel)) is the least N for which every conjugate of T^N lies in ±Γ. It is proved to be the least common multiple of the signed cusp widths and to behave well under intersections, normal cores and conjugation. It is the "level dividing 2N" condition in the definition of R₂N.
- **Bounded denominators** ([`HasBoundedDenominators`](https://taucetiproject.org/docs/TauCeti/RingTheory/HahnSeries/BoundedDenominators.html#HahnSeries.HasBoundedDenominators)) means one non-zero-divisor clears every coefficient of a Hahn series. It has the root property over a unique factorization domain and does not depend on the chosen period, which is what R₂N will need.
- **The field ℚ(λ) at level 2N** ([`lambdaField`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/UnboundedDenominators/LambdaField.html#TauCeti.ModularForm.lambdaField)) is the subfield of Laurent series in t = exp(2πiτ/2N) generated by the expansion of λ. It is a rational function field over ℚ with only rational constants, and its levels are linked by t ↦ t^d. It is the base field over which M₂N and R₂N are to be spans.

### Roadmap coverage

Layer 1 is done apart from two side items: the comparison of weak forms with the weakly holomorphic space of QSeriesPartitionsAndMockModularForms §8.1, and integral inverses of unit series (§1.2). Layer 2 is partial. §2.1, including the theta-quotient form and the cusp values, and §2.5 on Kummer coordinates are done. The covering theorem (§2.2), the integral inverse (§2.3), the level-two function ring (§2.4), Jacobi's identity (§2.6) and the uniformizations (§2.7) are untouched. Layer 3 is partial: only §3.0, the field ℚ(λ), is done. Layer 5 is partial: only the abstract counting lemma behind §5.5 exists. Layers 4 and 6–9 are untouched, apart from transformation laws for even powers of η on Γ(N), which are groundwork for §6.2.

## The frontier

- **The spans M₂N ⊆ R₂N** (§§3.1–3.2, 3.6–3.7): define both inside the Laurent field over the new ℚ(λ), prove they are fields, and build a normal stabilizer of exact level 2N. The geometric level and bounded denominators are now in place for this.
- **The λ covering** (§2.2): prove that λ is the universal covering of ℂ ∖ {0, 1} with fibres the Γ(2)-orbits. This depends on SpecialFunctionsTheta §6.2, FuchsianOrbifolds and UniversalCovers. The level-two function ring (§2.4) follows from it.
- **Integral inverses** (§§1.2, 2.3): invert unit series over ℤ, and invert x = λ/16 compositionally to get q = x + 8x² + ⋯ in ℤ[[x]].
- **The holonomy rank bound** (§§3.3–3.5, 3.8): bound [R₂N : ℚ(λ)] by C N³ log(2N). This waits on DiophantineApproximationAndTranscendencePartII and ConformalMappingPartII.
- **The nonabelian Ihara lemma and degree doubling** (Layer 4, §§5.1–5.4): these turn the abstract counting step into R₂N = M₂N. They rest on ModularCurvesPartII Layer 15, together with the Wohlfahrt theorem now available.
