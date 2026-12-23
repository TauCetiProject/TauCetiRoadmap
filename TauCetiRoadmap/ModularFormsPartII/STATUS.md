<!--tauceti-status:v1 {"roadmap":"ModularFormsPartII","to_sha":"59c6e4584d9d4582b7963d3556b436844110024f","ts":"2026-12-21T12:28:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"comparison with the weakly holomorphic space of QSeriesPartitionsAndMockModularForms §8.1, and integral inverses of unit series (§1.2)","state":"partial"},{"id":"Layer 2","remaining":"the covering theorem (2.2), integral inverse of x (2.3), level-two ring (2.4), Jacobi's identity (2.6), uniformizations (2.7)","state":"partial"},{"id":"Layer 3","remaining":"M2N and M2N ⊆ R2N, the field structure of both spans, holonomy embedding and finiteness, normal stabilizer, rank bound (3.1, 3.3-3.8)","state":"partial"},{"id":"Layer 4","remaining":"nonabelian Ihara surjectivity and the generation identity","state":"untouched"},{"id":"Layer 5","remaining":"linear disjointness, p-scaling separation, degree doubling and the congruence degree (5.1-5.4); only the abstract counting lemma of 5.5 exists","state":"partial"},{"id":"Layer 6","remaining":"R2N = M2N, reduction to weight zero, the theorem and its variants, Galois conjugates on noncongruence groups, the λ(1−λ)/16 and Fermat tests","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"d5a31669a3c8bcf4aced98b1b696f7fe7eee86e29dbe6a21f464bfb9f0cff109","roadmap":"ModularFormsPartII","to_sha":"59c6e4584d9d4582b7963d3556b436844110024f"}-->
# Status: ModularFormsPartII

This file documents the status of the ModularFormsPartII roadmap up until `59c6e45` (2026-12-21T12:28:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is essentially complete. It has weak forms, bounded denominators, the geometric level and Wohlfahrt's theorem with signs. Layer 2 has λ but not its covering theorem. Layer 3 has the field ℚ(λ) and the span R₂N, but not M₂N, not the field structure and not the holonomy rank bound. Layer 5 has only its final counting step. Layer 6 has one of its closing tests, the integral cube root of j, but nothing toward R₂N = M₂N or the unbounded denominators theorem itself. Layers 4, 7, 8 and 9 have not begun.

### Named results

- **Wohlfahrt's theorem with signs**: if every SL₂(ℤ)-conjugate of T^N lies in ±Γ for a congruence subgroup Γ, then Γ(N) ≤ ±Γ ([`Gamma_le_adjoinNegOne_of_forall_conj_T_pow_mem`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/GeometricLevel.html#CongruenceSubgroup.IsCongruenceSubgroup.Gamma_le_adjoinNegOne_of_forall_conj_T_pow_mem)).
- **Weak forms as quotients by powers of Δ**: on a finite-index subgroup, f is a weak form of weight k exactly when f·Δᵐ is a modular form of weight k + 12m for some m ([`isWeakForm_iff_exists_modularForm_coe_eq_mul_discriminant_pow`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/WeakForm/Basic.html#TauCeti.isWeakForm_iff_exists_modularForm_coe_eq_mul_discriminant_pow)).
- **λ as a theta quotient**: the η quotient λ = 16(η(τ/2)η(2τ)²/η(τ)³)⁸ equals (θ₂/θ₃)⁴, and 1 − λ = (θ₄/θ₃)⁴ ([`modularLambda_eq_jacobiThetaTwo_div_jacobiThetaThree_pow_four`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ModularLambda/Theta.html#TauCeti.ModularForm.modularLambda_eq_jacobiThetaTwo_div_jacobiThetaThree_pow_four)).
- **Integrality of the Kummer coordinate**: the normalized N-th root x_N of x(t^N), where x = λ/16, has coefficients in ℤ[1/N]. They are integers exactly when N divides 8 ([`forall_coeff_modularLambdaKummerCoordinate_mem_range_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ModularLambda/Kummer.html#TauCeti.ModularForm.forall_coeff_modularLambdaKummerCoordinate_mem_range_iff)).
- **The integral cube root of j**: E₄/η⁸ cubes to j and is a weak form of weight zero on Γ(3). Its expansion q₃⁻¹(1 + 248q + 4124q² + ⋯) has positive integer coefficients ([`isWeakForm_cubeRootJ`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/LevelOne/CubeRootJ.html#TauCeti.ModularForm.isWeakForm_cubeRootJ), [`cubeRootJCoeff_pos`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/LevelOne/CubeRootJ.html#TauCeti.ModularForm.cubeRootJCoeff_pos)).

### Notable definitions and infrastructure

- **The geometric level** ([`geometricLevel`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/GeometricLevel.html#Subgroup.geometricLevel)) is the least common multiple of the signed cusp widths. It behaves well under intersections, normal cores and conjugation, and it supplies the "level dividing 2N" condition in R₂N.
- **The field ℚ(λ) at level 2N** ([`lambdaField`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/UnboundedDenominators/LambdaField.html#TauCeti.ModularForm.lambdaField)) is a rational function field over ℚ whose only constants are the rationals. Its levels are linked by t ↦ t^d. Both spans of Layer 3 are taken over this field.
- **The bounded-denominator span R₂N** ([`boundedDenominatorSpan`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/UnboundedDenominators/BoundedDenominatorSpan.html#TauCeti.ModularForm.boundedDenominatorSpan)) contains ℚ(λ). It is closed under multiplication and compatible with raising the level, and λ is one of its generators. These are the inputs §3.6 needs to prove that R₂N is a field.

### Roadmap coverage

Layer 1 is done apart from two side items. One is the comparison with the weakly holomorphic space of QSeriesPartitionsAndMockModularForms §8.1. The other is the integral inverse of a unit series (§1.2). No declaration realising either was found.

Layer 2 is partial. §2.1 and §2.5 are done, and λ is also a weak form on Γ(2). The covering theorem (§2.2), the integral inverse (§2.3), the level-two ring (§2.4), Jacobi's identity (§2.6) and the uniformizations (§2.7) are absent.

Layer 3 is partial. §3.0 is done, and §3.2 is defined with its basic API. M₂N (§3.1), M₂N ⊆ R₂N (§3.3), the holonomy embedding and finiteness (§§3.4–3.5), the field structure (§3.6), the normal stabilizer (§3.7) and the rank bound (§3.8) are absent.

Layer 5 is partial: only the abstract counting lemma behind §5.5 exists.

Layer 6 is partial. The cube root of j (§6.7) is done. Galois conjugation of weak forms (§6.5) exists only for [weak forms on Γ(N)](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/FunctionField/GaloisConjugate.html#TauCeti.IsWeakForm.exists_laurentQExpansion_eq_mapRingHom), not for the finite-index subgroups the roadmap asks for. Everything else in Layer 6 is absent.

Layers 4, 7, 8 and 9 are untouched.

## The frontier

- **M₂N and the field structure** (§§3.1, 3.3, 3.6, 3.7): this means defining the congruence span, proving M₂N ⊆ R₂N, proving that both spans are fields, and building a normal stabilizer of exact level 2N. The inclusion needs the all-prime bounded denominators of AlgebraicModularFormsAndSerreWeights §2.9.
- **The λ covering** (§2.2): this means proving that λ is the universal covering of ℂ ∖ {0, 1} with fibres the Γ(2)-orbits. It depends on SpecialFunctionsTheta §6.2, FuchsianOrbifolds and UniversalCovers, and the level-two function ring (§2.4) follows from it.
- **Integral inverses** (§§1.2, 2.3): this means inverting unit series over ℤ, and inverting x = λ/16 compositionally to get q = x + 8x² + ⋯ in ℤ[[x]].
- **The holonomy rank bound** (§§3.4–3.5, 3.8): this means bounding [R₂N : ℚ(λ)] by C N³ log(2N). It waits on DiophantineApproximationAndTranscendencePartII and ConformalMappingPartII.
- **The nonabelian Ihara lemma and degree doubling** (Layer 4, §§5.1–5.4): these turn the abstract counting step into R₂N = M₂N. They rest on ModularCurvesPartII Layer 15.
