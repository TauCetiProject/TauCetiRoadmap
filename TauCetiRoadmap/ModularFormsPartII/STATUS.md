<!--tauceti-status:v1 {"roadmap":"ModularFormsPartII","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"comparison with the weakly holomorphic space of QSeriesPartitionsAndMockModularForms §8.1","state":"partial"},{"id":"Layer 2","remaining":"the λ covering (2.2), integral inverse of x (2.3), Jacobi's identity (2.6), the two uniformizations (2.7)","state":"partial"},{"id":"Layer 3","remaining":"finite degree of R₂N (3.5, 3.6), the normal stabilizer (3.7) and the holonomy rank bound (3.8)","state":"partial"},{"id":"Layer 4","remaining":"triple surjectivity with the reduction kernel (4.2) and the generation identity (4.3)","state":"partial"},{"id":"Layer 5","remaining":"p-scaling separation (5.2) and degree doubling (5.3)","state":"partial"},{"id":"Layer 6","remaining":"R₂N = M₂N (6.1), the theorem and its rational and algebraic-integer forms (6.3, 6.4, 6.6), congruence halves of 6.8 and 6.9","state":"partial"},{"id":"Layer 7","remaining":"vector-valued forms (7.3), the local system (7.6), 7.1-7.2 and everything from the minimal operator (7.8) on","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"d5a31669a3c8bcf4aced98b1b696f7fe7eee86e29dbe6a21f464bfb9f0cff109","roadmap":"ModularFormsPartII","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: ModularFormsPartII

This file documents the status of the ModularFormsPartII roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is complete apart from one comparison. Layers 2 through 7 are all partial. Both fields M₂N ⊆ R₂N are in place, along with the holonomy embedding, the linear disjointness of §5.1 and the nonabelian Ihara lemma. Still missing are finite degree of R₂N, the rank bound, the generation identity and degree doubling. Layers 8 and 9 have not begun, and neither has the unbounded denominators theorem itself.

### Named results

- **The nonabelian Ihara lemma** — for p prime to N and a finite-index G containing every conjugate of T^N, any two elements of Γ(N) are matched modulo G by some g in Γ(N) ∩ Γ₀(p) and its conjugate by diag(p, 1) (CDT Lemma 4.4.1; [`prodMap_mk'_comp_prod_gammaAwayEdgeHom_surjective`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/NonabelianIhara.html#TauCeti.prodMap_mk'_comp_prod_gammaAwayEdgeHom_surjective)).
- **Linear disjointness of R₂N from the congruence tower** — for every d ≥ 1, R₂N ∩ M₂dN = M₂N, and base change from M₂N to M₂dN preserves the degree of R₂N ([`map_expand_boundedDenominatorField_inf_congruenceField`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/UnboundedDenominators/LinearDisjoint.html#TauCeti.ModularForm.map_expand_boundedDenominatorField_inf_congruenceField), [`relrank_congruenceField_sup_boundedDenominatorField`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/UnboundedDenominators/LinearDisjoint.html#TauCeti.ModularForm.relrank_congruenceField_sup_boundedDenominatorField)).
- **The modular holonomy embedding** — R₂N lies in the ℚ(λ)-span of integral holonomic series in the Kummer coordinate, which is where the holonomy rank bound is to be applied ([`boundedDenominatorSpan_le_span_integralHolonomicSeries`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/UnboundedDenominators/Holonomy.html#TauCeti.ModularForm.boundedDenominatorSpan_le_span_integralHolonomicSeries)).
- **The congruence degree** — for N > 1, [M₂N : ℚ(λ)] = (2N)³/12 · ∏_{p∣2N}(1 − p⁻²), and it exceeds 4N³/π² for every N. Degree doubling is to be played against this lower bound ([`finrank_congruenceField_eq_mul_prod`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/UnboundedDenominators/CongruenceSpan/Degree.html#TauCeti.ModularForm.finrank_congruenceField_eq_mul_prod)).
- **Galois conjugates of weak forms** — on any finite-index subgroup, applying a field automorphism of ℂ to the coefficients of a weak form's expansion gives the expansion of another weak form. ([`exists_finiteIndex_laurentQExpansion_eq_mapRingHom`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/WeakForm/GaloisConjugate.html#TauCeti.IsWeakForm.exists_finiteIndex_laurentQExpansion_eq_mapRingHom)).

### Notable definitions and infrastructure

- **The two fields.** [R₂N](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/UnboundedDenominators/Algebraic.html#TauCeti.ModularForm.boundedDenominatorField) is an algebraic extension of ℚ(λ), and [M₂N](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/UnboundedDenominators/CongruenceSpan/Basic.html#TauCeti.ModularForm.congruenceField) is a finite one. Both sit in one Laurent field, compatibly with raising the level, and R₂N = M₂N is to be proved there.
- **The weight-reduction form** h₀ = λ/(16η(τ/2)²) ([`weightReductionForm`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/UnboundedDenominators/WeightReduction.html#TauCeti.ModularForm.weightReductionForm)). Its powers carry bounded-denominator weak forms of any weight to generators of R₂N, so the theorem reduces to weight zero.
- **Scalar induction** ([`scalarWeakInductionEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/WeakForm/Induction.html#TauCeti.scalarWeakInductionEquiv)) identifies a scalar weak form with a covariant vector of its slashes under the right-coset representation.

### Roadmap coverage

- **Layer 1** is done apart from the comparison with the weakly holomorphic space of QSeriesPartitionsAndMockModularForms §8.1.
- **Layer 2** is partial. §§2.1, 2.4 and 2.5 are done. The covering theorem (§2.2), the integral inverse of x (§2.3), Jacobi's identity (§2.6) and the uniformizations (§2.7) are absent.
- **Layer 3** is partial. §§3.0–3.4 are done, and R₂N is a field algebraic over ℚ(λ). Finite degree (§3.5, and with it the finite-degree half of §3.6), the normal stabilizer (§3.7) and the rank bound (§3.8) are absent.
- **Layer 4** is partial: §4.1 is done, while §4.2 and §4.3 are absent.
- **Layer 5** is partial. §5.1 and §5.4 are done, §5.5 holds in abstract counting form, and f(dτ) ∈ R₂dN is proved. The separation in §5.2 and §5.3 are absent.
- **Layer 6** is partial. §§6.2, 6.5 and 6.7 are done, as are the bounded-denominator halves of §6.8 (n ∣ 24) and §6.9 (n ∣ 8). §6.1, §§6.3–6.4, §6.6 and the congruence halves of the two tests are absent.
- **Layer 7** is partial. Scalar induction (§7.5, into covariant vector functions) and the continuation space (§7.7) exist. The §7.3 predicate, the local system (§7.6) and everything from §7.8 on are absent, as are §§7.1–7.2.
- **Layers 8 and 9** are untouched.

## The frontier

- **Triple surjectivity and the generation identity** (§§4.2–4.3): these are what remains of Layer 4, now that the nonabelian Ihara lemma and the amalgam of Γ_N(ℤ[1/p]) are in. They rest on ModularCurvesPartII §15.10, the enhanced Ihara kernel bound.
- **p-scaling separation and degree doubling** (§§5.2–5.3): what remains is showing that f(pτ) lies outside the compositum R₂N·M₂Np, and then the tower-law step. §5.1 is done, so the blockers are §4.3 and the normal stabilizer (§3.7).
- **Finite degree of R₂N** (§3.5), followed by the normal stabilizer and the rank bound (§§3.7–3.8). With §3.4 done, these wait on DiophantineApproximationAndTranscendencePartII §4.5 and ConformalMappingPartII.
- **The integral inverse of x and the λ covering** (§§2.2–2.3): what remains is inverting x = λ/16 in ℤ[[x]] and showing that λ is a covering of ℂ ∖ {0, 1} with Γ(2)-orbits as fibres. The covering needs SpecialFunctionsTheta §6.2 and FuchsianOrbifolds.
- **Vector-valued forms and their local system** (§§7.3, 7.6): defining them would connect scalar induction to the continuation space and open the minimal operator (§7.8).
