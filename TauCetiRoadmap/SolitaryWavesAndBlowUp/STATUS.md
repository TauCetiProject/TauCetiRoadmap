<!--tauceti-status:v1 {"roadmap":"SolitaryWavesAndBlowUp","to_sha":"c7483bbfab1e53caab482e0efec3939a7ed90ee5","ts":"2026-12-26T12:17:55Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Strauss's lemma and radial compactness, vanishing/nonvanishing, concentration-compactness, C² functionals on H¹, H¹ solutions (§1.1, §1.3–§1.6)","state":"partial"},{"id":"Layer 2","remaining":"§2.1 bound states, regularity, decay; power-nonlinearity Pohozaev identities and nonexistence; Pohozaev beyond C²; §2.3 classification; §2.4","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"everything but the §5.5 lemma: L₊ and L₋, ground-state substitution, negative eigenvalue, kernel, coercivity of L₊, generalized kernel","state":"partial"},{"id":"Layer 6","remaining":"§6.2 for solutions of u′ = J𝓔′(u) with global existence, and its radial check; §6.1 Cazenave–Lions; §6.3; §6.4","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"cef6703a65a3b09a0759a51dcb196b5b1a203f6d115f18d02361b92ecfeb811f","roadmap":"SolitaryWavesAndBlowUp","to_sha":"c7483bbfab1e53caab482e0efec3939a7ed90ee5"}-->
# Status: SolitaryWavesAndBlowUp

This file documents the status of the SolitaryWavesAndBlowUp roadmap up until `c7483bb` (2026-12-26T12:17:55Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The abstract stability theory of §6.2 is proved through its conclusion, for curves that conserve the charge and do not increase the energy. Its restatement for solutions of the abstract equation, and its application to NLS, remain. Layer 2 has begun, with the Pohozaev identity for `C²` solutions and the explicit one-dimensional soliton. Ground states, the sharp inequality, the linearized operators, blow-up, Klein–Gordon standing waves and excited states have not begun.

### Named results

- **Orbital stability of a bound state** — if `J` generates a periodic group leaving `𝓔` invariant and the second variation of the action at `φ` is coercive off `φ` and `Jφ`, every continuous curve that starts near `φ`, conserves the charge and does not increase `𝓔` stays near the orbit `{e^{sJ}φ}` ([`exists_pos_infDist_lt_of_isPreconnected`](https://taucetiproject.org/docs/TauCeti/Analysis/OrbitalStability/Stability.html#TauCeti.exists_pos_infDist_lt_of_isPreconnected)).
- **The Lyapunov bound near the orbit** — every `u` with the charge of `φ` close to the orbit satisfies `𝓔(u) − 𝓔(φ) ≥ c′ dist(u, orbit)²`. This is step 2 of §6.2 ([`exists_pos_mul_infDist_sq_le_sub`](https://taucetiproject.org/docs/TauCeti/Analysis/OrbitalStability/Lyapunov.html#TauCeti.exists_pos_mul_infDist_sq_le_sub)).
- **The Pohozaev identity** — a `C²` solution of `−Δu = g(u)` with `|∇u|²` and `G(u)` integrable satisfies `(d − 2)∫|∇u|² = 2d∫G(u)`, in every dimension ([`finrank_sub_two_mul_integral_norm_gradient_sq_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Semilinear/Pohozaev.html#ContDiff.finrank_sub_two_mul_integral_norm_gradient_sq_eq)).
- **The one-dimensional soliton and its mass** — `Q_ω = (ω(α + 2)/2)^{1/α} sech^{2/α}(α√ω x/2)` solves `−Q″ + ωQ = Q^{α+1}`, and `∫Q_ω² = ω^{2/α−1/2}(2/α)((α + 2)/2)^{2/α}Β(1/2, 2/α)` ([`sechProfile`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Schrodinger/Semilinear/SechProfile.html#TauCeti.NLS.sechProfile), [`integral_sechProfile_sq`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Schrodinger/Semilinear/SechProfile.html#TauCeti.NLS.integral_sechProfile_sq)).
- **The Brezis–Lieb lemma** — for `0 < p`, a sequence bounded in `Lᵖ` converging almost everywhere to `f` satisfies `∫ ||f_n|^p − |f_n − f|^p − |f|^p| → 0` ([`tendsto_integral_abs_norm_rpow_sub_sub`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/BrezisLieb.html#TauCeti.tendsto_integral_abs_norm_rpow_sub_sub)).

### Notable definitions and infrastructure

- **Constrained positivity of symmetric forms** — the algebraic lemma of §5.5, which decides the sign of a form on `ker B(h, ·)` from the signs of `B(h, h)` and `B(e, e)`. Step 1 of §6.2 uses it, and so will the application to `L₊` ([`apply_self_eq_zero_iff_mem_ker_of_apply_self_neg`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/ConstrainedPositivity.html#LinearMap.BilinForm.apply_self_eq_zero_iff_mem_ker_of_apply_self_neg)).
- **Coercivity of the second variation** — under Ohta's (B2a) and (B3) and `𝔞″ > 0`, the second variation is bounded below by `c‖p‖_X²` off `φ` and `Jφ`. This is step 1 of §6.2, and it supplies exactly the hypothesis of the stability theorem above ([`exists_pos_mul_norm_sq_le_apply_self_of_inner_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/OrbitalStability/BoundState.html#TauCeti.exists_pos_mul_norm_sq_le_apply_self_of_inner_eq_zero)).
- **The localized Pohozaev identity** — the cutoff form of the identity, with nothing assumed about `u` off the support of the cutoff. It is the tool for the power-nonlinearity identities of §2.2 once §2.1 supplies regularity ([`integral_mul_norm_gradient_sq_add_finrank_mul_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Semilinear/Pohozaev.html#TauCeti.integral_mul_norm_gradient_sq_add_finrank_mul_eq)).

### Roadmap coverage

Layer 1 is partial: only the Brezis–Lieb lemma (§1.2) is done. Strauss's lemma (§1.1), vanishing (§1.3), concentration-compactness (§1.4), the functionals on `H¹` (§1.5) and `H¹` solutions (§1.6) are not found in the tree. Layer 2 is partial. The general Pohozaev identity is proved for `C²` solutions, and the profile, equation and mass of §2.3 are done. Missing are §2.1 (no bound-state notion `IsNLSBoundState`, regularity or decay), the power-nonlinearity identities and nonexistence of §2.2, the classification in §2.3, and §2.4. Layer 5 is partial only through the §5.5 lemma. Layer 6 is partial. Steps 1–3 of §6.2 are proved, but only for curves, and §6.1, §6.3 and §6.4 are not started. Layers 3, 4, 7, 8, 9 and 10 are untouched. Searches for ground states, Klein–Gordon standing waves, virial identities and the genus in this roadmap's sense found nothing.

## The frontier

- **§6.2 for solutions of the abstract equation.** Combine step 1 and step 3 into the README's statement, with (B1), (B2a), (B3) and `𝔞″(ω₀) > 0` as the hypotheses. Use the uniform local existence time to get global existence for solutions that stay near the orbit. The radial NLS check then waits on Layers 4 and 5.
- **Stability of invariant sets (§6.4).** Nothing named `IsLyapunovStableSet` is in the tree. The section is self-contained, and §6.2's stability is a case of it.
- **The abstract instability theorem (§7.4).** It uses the third case of the §5.5 lemma and the setting of §6.2, and needs no PDE layer.
- **Bound states and the rest of Layer 2.** Defining bound states and proving the regularity of §2.1 would let the Pohozaev identity apply to `H¹` solutions and give the power-nonlinearity identities. It would also make the uniqueness half of §2.3 statable.
- **Vanishing and the functionals on `H¹` (§1.3, §1.5).** Together with Brezis–Lieb, these are the inputs to optimizers (§3.2) and to applying §6.2 to NLS.
