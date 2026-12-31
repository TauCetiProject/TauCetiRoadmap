<!--tauceti-status:v1 {"roadmap":"SolitaryWavesAndBlowUp","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Strauss's lemma and radial compactness, vanishing/nonvanishing, concentration-compactness, C² functionals on H¹, H¹ solutions (§1.1, §1.3–§1.6)","state":"partial"},{"id":"Layer 2","remaining":"§2.1 bound states, regularity, decay; power-nonlinearity Pohozaev identities and nonexistence; Pohozaev beyond C²; §2.3 classification; §2.4","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"everything but the §5.5 lemma: L₊ and L₋, ground-state substitution, negative eigenvalue, kernel, coercivity of L₊, generalized kernel","state":"partial"},{"id":"Layer 6","remaining":"§6.2 for solutions of u′ = J𝓔′(u) with global existence, as §6.4 stability, and its radial check; §6.1 Cazenave–Lions; §6.3","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"6dc7905f912e4d69769bebc7d70de77479a062943b1911f3498a535d7d709a99","roadmap":"SolitaryWavesAndBlowUp","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: SolitaryWavesAndBlowUp

This file documents the status of the SolitaryWavesAndBlowUp roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 6 has its general theory of stability of invariant sets (§6.4) complete, and the abstract stability theorem of §6.2 proved through its conclusion for curves that conserve the charge and do not increase the energy. Its restatement for solutions of the abstract equation, and every application to NLS, remain. Layers 1, 2 and 5 have isolated pieces, and Layers 3, 4 and 7–10 have not begun.

### Named results

- **Orbital stability of a bound state** — if `J` generates a periodic group leaving `𝓔` invariant and the second variation of the action at `φ` is coercive off `φ` and `Jφ`, every continuous curve that starts near `φ`, conserves the charge and does not increase `𝓔` stays near the orbit `{e^{sJ}φ}` ([`exists_pos_infDist_lt_of_isPreconnected`](https://taucetiproject.org/docs/TauCeti/Analysis/OrbitalStability/Stability.html#TauCeti.exists_pos_infDist_lt_of_isPreconnected)).
- **The orbital stability criterion** — for a group acting by isometries that preserve the admissible data and map solutions to solutions, the orbit of `φ` is stable exactly when solutions starting near `φ` itself stay near the orbit ([`isLyapunovStableSet_orbit_iff`](https://taucetiproject.org/docs/TauCeti/Dynamics/LyapunovStableSet.html#TauCeti.isLyapunovStableSet_orbit_iff)).
- **The Pohozaev identity** — a `C²` solution of `−Δu = g(u)` with `|∇u|²` and `G(u)` integrable satisfies `(d − 2)∫|∇u|² = 2d∫G(u)`, in every dimension ([`finrank_sub_two_mul_integral_norm_gradient_sq_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Semilinear/Pohozaev.html#ContDiff.finrank_sub_two_mul_integral_norm_gradient_sq_eq)).
- **The one-dimensional soliton and its mass** — `Q_ω = (ω(α + 2)/2)^{1/α} sech^{2/α}(α√ω x/2)` solves `−Q″ + ωQ = Q^{α+1}`, and its mass is given in terms of Euler's beta function ([`integral_sechProfile_sq`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Schrodinger/Semilinear/SechProfile.html#TauCeti.NLS.integral_sechProfile_sq)).
- **The Brezis–Lieb lemma** — for `0 < p`, a sequence bounded in `Lᵖ` converging almost everywhere to `f` satisfies `∫ ||f_n|^p − |f_n − f|^p − |f|^p| → 0` ([`tendsto_integral_abs_norm_rpow_sub_sub`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/BrezisLieb.html#TauCeti.tendsto_integral_abs_norm_rpow_sub_sub)).

### Notable definitions and infrastructure

- **Stability of a set for an abstract evolution** — stability, Lipschitz stability and stability with comparison solutions, for any predicate of solutions on time intervals, with admissible data and distances that need not be metrics. It is the language in which §6.1–§6.3 and §9.3 are to be stated ([`IsLyapunovStableSet`](https://taucetiproject.org/docs/TauCeti/Dynamics/LyapunovStableSet.html#TauCeti.IsLyapunovStableSet)).
- **Coercivity of the second variation** — under Ohta's (B2a) and (B3) and `𝔞″ > 0`, the second variation is bounded below by `c‖p‖_X²` off `φ` and `Jφ`. This is step 1 of §6.2, and it supplies the hypothesis of the stability theorem above ([`exists_pos_mul_norm_sq_le_apply_self_of_inner_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/OrbitalStability/BoundState.html#TauCeti.exists_pos_mul_norm_sq_le_apply_self_of_inner_eq_zero)).
- **Constrained positivity of symmetric forms** — the algebraic lemma of §5.5, which decides the sign of a form on `ker B(h, ·)` from the signs of `B(h, h)` and `B(e, e)`. Step 1 of §6.2 uses it ([`apply_self_eq_zero_iff_mem_ker_of_apply_self_neg`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/ConstrainedPositivity.html#LinearMap.BilinForm.apply_self_eq_zero_iff_mem_ker_of_apply_self_neg)).

### Roadmap coverage

Layer 6 is partial. §6.4 is done, with all its statements and Checks. Steps 1–3 of §6.2 are proved, but only for curves, and not yet stated as the §6.4 stability of the orbit. §6.1 and §6.3 have not started. Layer 1 is partial: only the Brezis–Lieb lemma (§1.2) is done. Searches for Strauss's lemma (§1.1), vanishing (§1.3), concentration-compactness (§1.4), the functionals on `H¹` (§1.5) and `H¹` solutions (§1.6) found nothing. Layer 2 is partial. The general Pohozaev identity is proved for `C²` solutions, and the profile, equation and mass of §2.3 are done. Missing are §2.1, the power-nonlinearity identities and nonexistence of §2.2, the classification in §2.3, and §2.4. Layer 5 is partial only through the §5.5 lemma. Layers 3, 4, 7, 8, 9 and 10 are untouched. Searches for ground states, linearized operators, Klein–Gordon standing waves and the abstract instability theorem found nothing.

## The frontier

- **§6.2 for solutions of the abstract equation.** Combine step 1 and step 3 into the README's statement, now expressible as the §6.4 stability of the orbit with `𝕋 = [0, ∞)`, through the orbital stability criterion. The uniform local existence time gives global existence for solutions that stay near the orbit. The radial NLS check then waits on Layers 4 and 5.
- **The abstract instability theorem (§7.4).** It uses the third case of the §5.5 lemma and the setting of §6.2, and needs no PDE layer.
- **Bound states and the rest of Layer 2.** Defining bound states and proving the regularity of §2.1 would let the Pohozaev identity apply to `H¹` solutions and give the power-nonlinearity identities.
- **Vanishing and the functionals on `H¹` (§1.3, §1.5).** Together with Brezis–Lieb, these are the inputs to optimizers (§3.2) and to applying §6.2 to NLS.
- **Lipschitz stability in §6.3.** Its second statement is the Lipschitz stability of `𝒪_ω` in §6.4's sense, and it needs §1.5, §4.5 and §5.5 applied to `L₊` and `L₋`.
