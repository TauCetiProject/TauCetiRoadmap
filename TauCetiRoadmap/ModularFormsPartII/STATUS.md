<!--tauceti-status:v1 {"roadmap":"ModularFormsPartII","to_sha":"faa3720d842aacee29abc9b1d9d9d9ac8f365267","ts":"2026-12-25T09:01:30Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"comparison with the weakly holomorphic space of QSeriesPartitionsAndMockModularForms §8.1","state":"partial"},{"id":"Layer 2","remaining":"the λ covering (2.2), integral inverse of x (2.3), Jacobi's identity (2.6), the two uniformizations (2.7)","state":"partial"},{"id":"Layer 3","remaining":"holonomy embedding and finiteness, R₂N a field, normal stabilizer, rank bound (3.4-3.8; M₂N is already a field)","state":"partial"},{"id":"Layer 4","remaining":"nonabelian Ihara surjectivity, triple surjectivity and the generation identity","state":"untouched"},{"id":"Layer 5","remaining":"linear disjointness (5.1), p-scaling separation (5.2) and degree doubling (5.3)","state":"partial"},{"id":"Layer 6","remaining":"R₂N = M₂N, the theorem and its variants, Galois conjugates on finite-index groups, the λ(1−λ)/16 test, congruence half of 6.9","state":"partial"},{"id":"Layer 7","remaining":"everything except the continuation space of §7.7, starting with vector-valued forms (7.3)","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"d5a31669a3c8bcf4aced98b1b696f7fe7eee86e29dbe6a21f464bfb9f0cff109","roadmap":"ModularFormsPartII","to_sha":"faa3720d842aacee29abc9b1d9d9d9ac8f365267"}-->
# Status: ModularFormsPartII

This file documents the status of the ModularFormsPartII roadmap up until `faa3720` (2026-12-25T09:01:30Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is complete apart from one comparison. Both spans of Layer 3 are now defined, and M₂N ⊆ R₂N is proved. M₂N is known to be a field and its degree is computed, but R₂N has neither a field structure nor the holonomy rank bound. Layers 2, 5, 6 and 7 are partial. Layers 4, 8 and 9, and the unbounded denominators theorem itself, have not begun.

### Named results

- **Wohlfahrt's theorem with signs**: if every SL₂(ℤ)-conjugate of T^N lies in ±Γ for a congruence subgroup Γ, then Γ(N) ≤ ±Γ ([`Gamma_le_adjoinNegOne_of_forall_conj_T_pow_mem`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/GeometricLevel.html#CongruenceSubgroup.IsCongruenceSubgroup.Gamma_le_adjoinNegOne_of_forall_conj_T_pow_mem)).
- **Congruence functions have bounded denominators**: the ℚ(λ)-span M₂N of rational weight-zero weak forms on Γ(2N) lies in the bounded-denominator span R₂N ([`congruenceSpan_le_boundedDenominatorSpan`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/UnboundedDenominators/CongruenceSpan/Basic.html#TauCeti.ModularForm.congruenceSpan_le_boundedDenominatorSpan)).
- **The congruence degree**: for N > 1, [M₂N : ℚ(λ)] = (2N)³/12 · ∏_{p∣2N}(1 − p⁻²), and it exceeds 4N³/π² for every N. This is the lower bound that degree doubling plays against ([`finrank_congruenceField_eq_mul_prod`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/UnboundedDenominators/CongruenceSpan/Degree.html#TauCeti.ModularForm.finrank_congruenceField_eq_mul_prod), [`four_mul_pow_div_pi_sq_lt_finrank_congruenceField`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/UnboundedDenominators/CongruenceSpan/Degree.html#TauCeti.ModularForm.four_mul_pow_div_pi_sq_lt_finrank_congruenceField)).
- **The level-two function ring**: the weight-zero weak forms on Γ(2) are exactly ℂ[λ, λ⁻¹, (1 − λ)⁻¹]. An integral version holds in x = λ/16 ([`isWeakForm_Gamma_two_iff_mem_adjoin`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ModularLambda/FunctionRing.html#TauCeti.ModularForm.isWeakForm_Gamma_two_iff_mem_adjoin), [`mem_adjoin_modularLambda_div_sixteen_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ModularLambda/FunctionRing.html#TauCeti.ModularForm.mem_adjoin_modularLambda_div_sixteen_iff)).
- **The integral cube root of j**: E₄/η⁸ cubes to j and is a weak form of weight zero on Γ(3), with positive integer coefficients ([`cubeRootJ`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/LevelOne/CubeRootJ.html#TauCeti.ModularForm.cubeRootJ)).

### Notable definitions and infrastructure

- **The two spans**: R₂N ([`boundedDenominatorSpan`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/UnboundedDenominators/BoundedDenominatorSpan.html#TauCeti.ModularForm.boundedDenominatorSpan)) and M₂N ([`congruenceSpan`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/UnboundedDenominators/CongruenceSpan/Basic.html#TauCeti.ModularForm.congruenceSpan)) both sit over ℚ(λ) in one Laurent field and are compatible with raising the level. M₂N is identified with [the rational function field of X(2N)](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/UnboundedDenominators/CongruenceSpan/Basic.html#TauCeti.ModularForm.mem_congruenceSpan_iff). This setting is where R₂N = M₂N is to be proved.
- **The weight-reduction form** h₀ = λ/(16η(τ/2)²) ([`weightReductionForm`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/UnboundedDenominators/WeightReduction.html#TauCeti.ModularForm.weightReductionForm)) is a weak form of weight −1 on Γ(24). Its powers carry bounded-denominator weak forms of any weight to generators of R₂N, so the unbounded denominators theorem reduces to weight zero.
- **The continuation space of a component** ([`ObservableQuotient`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/UnboundedDenominators/ObservableComponentContinuation/CyclicDual.html#Representation.ObservableQuotient)) is the cyclic dual modulo the functionals that vanish on F. It is matched with the germ space and shown to be spanned by continuations along loops of a quotient covering such as Y(2). This is the input to the minimal operator of §7.8.

### Roadmap coverage

- **Layer 1** is done apart from the comparison with the weakly holomorphic space of QSeriesPartitionsAndMockModularForms §8.1, which was searched for and not found. The integral inverse of a unit series (§1.2) is the general [power-series inverse](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/Inverse.html#PowerSeries.val_inv_eq_invOfUnit).
- **Layer 2** is partial. §§2.1, 2.4 and 2.5 are done. The level-two curve Y(2) exists, with Γ(2)/±I acting freely on it, but the covering theorem (§2.2) does not. Also absent are the integral inverse q = x + 8x² + ⋯ (§2.3), Jacobi's identity (§2.6) and the uniformizations (§2.7).
- **Layer 3** is partial. §§3.0–3.3 are done, and M₂N is a finite field extension of ℚ(λ). The holonomy embedding and finiteness (§§3.4–3.5), the field structure of R₂N (§3.6), the normal stabilizer (§3.7) and the rank bound (§3.8) are absent.
- **Layer 5** is partial. §5.4 is done, §5.5 is done in its abstract counting form, and the half of §5.2 placing f(dτ) in R₂dN is done. §5.1, the separation in §5.2 and §5.3 are absent.
- **Layer 6** is partial. §6.2 and §6.7 are done. The bounded-denominator half of the Fermat test (§6.9) is done. Galois conjugation (§6.5) holds only on Γ(N). §6.1, §§6.3–6.4, §6.6 and §6.8 are absent.
- **Layer 7** is partial: only the continuation space (§7.7) exists, in abstract form.
- **Layers 4, 8 and 9** are untouched.

## The frontier

- **The integral inverse of x** (§2.3): what remains is inverting x = λ/16 compositionally in ℤ[[x]]. A [formal inverse function theorem](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/InverseFunction.html#MvPowerSeries.existsUnique_subst_inverse_iff) is already in the tree.
- **The λ covering** (§2.2): what remains is showing that λ is a covering of ℂ ∖ {0, 1} whose fibres are the Γ(2)-orbits. The quotient Y(2) is in place. The proof needs SpecialFunctionsTheta §6.2 and FuchsianOrbifolds.
- **Vector-valued forms and their local system** (§§7.3–7.6): defining them would let the continuation space be applied, and so open the minimal operator (§7.8).
- **The holonomy rank bound** (§§3.4–3.5, 3.8), followed by the field structure of R₂N and the normal stabilizer (§§3.6–3.7). These wait on DiophantineApproximationAndTranscendencePartII and ConformalMappingPartII.
- **The nonabelian Ihara lemma and degree doubling** (Layer 4, §§5.1–5.3): these are the last inputs to R₂N = M₂N, since the cubic lower bound and the counting step are already proved. They rest on ModularCurvesPartII Layer 15.
