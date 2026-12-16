<!--tauceti-status:v1 {"roadmap":"SolitaryWavesAndBlowUp","to_sha":"e615ac61a44bf1f2784c9f056ba69b98363710c5","ts":"2026-12-15T10:12:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Strauss's lemma and radial compactness, vanishing/nonvanishing, concentration-compactness, C² functionals, H¹ solutions (§1.1, §1.3–§1.6)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"everything except the algebraic lemma of §5.5: L₊ and L₋, ground-state substitution, negative eigenvalue, kernel, coercivity of L₊, generalized kernel","state":"partial"},{"id":"Layer 6","remaining":"§6.2 steps 2–3 (Lyapunov bound near the orbit, charge correction) and its radial check; §6.1 Cazenave–Lions; §6.3 Lyapunov estimate","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"f4836a4161ef423c3a3cd08a66ef0d3d69f11e55b357aeb59af558cf9958f250","roadmap":"SolitaryWavesAndBlowUp","to_sha":"e615ac61a44bf1f2784c9f056ba69b98363710c5"}-->
# Status: SolitaryWavesAndBlowUp

This file documents the status of the SolitaryWavesAndBlowUp roadmap up until `e615ac6` (2026-12-15T10:12:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three self-contained pieces have landed: the Brezis–Lieb lemma (§1.2), the algebraic constrained-positivity lemma of §5.5, and the first step of the abstract stability theorem of §6.2, which runs from the derivatives of the action to coercivity of the second variation. Everything that needs the nonlinear Schrödinger equation itself has not begun. There is no stationary equation, ground state, sharp inequality, linearized operator, blow-up or Klein–Gordon result, and no excited states.

### Named results

- **The Brezis–Lieb lemma**: for `0 < p`, a sequence bounded in `Lᵖ` that converges almost everywhere to `f` satisfies `∫ ||f_n|^p − |f_n − f|^p − |f|^p| → 0`. This splits the potential energy of a sequence that loses compactness ([`tendsto_integral_abs_norm_rpow_sub_sub`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/BrezisLieb.html#TauCeti.tendsto_integral_abs_norm_rpow_sub_sub)).
- **Constrained positivity of symmetric forms**: let a symmetric form `B` be nonnegative on the orthogonal complement of a vector `e`, and let `ℓ = B(h, ·)`. On `ker ℓ` the form vanishes only on the radical when `B(h, h) < 0`, and only on the radical plus `ℝh` when `B(h, h) = 0`. It takes a negative value there when `B(e, e) < 0 < B(h, h)` ([`apply_self_eq_zero_iff_mem_ker_of_apply_self_neg`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/ConstrainedPositivity.html#LinearMap.BilinForm.apply_self_eq_zero_iff_mem_ker_of_apply_self_neg), [`exists_apply_eq_zero_and_apply_self_neg`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/ConstrainedPositivity.html#LinearMap.BilinForm.exists_apply_eq_zero_and_apply_self_neg)).
- **The derivatives of the action along a branch of bound states**: if `φ_ω` are critical points of `𝓔 − ω𝓠`, then `𝔞(ω) = 𝓔(φ_ω) − ω𝓠(φ_ω)` has derivative `−𝓠(φ_ω)`. For `𝓠 = ½‖·‖_H²` its second derivative is `−(φ_ω, φ_ω′)_H`, the quantity whose sign decides stability ([`hasDerivAt_sub_mul_comp_of_hasFDerivAt_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/OrbitalStability/BoundState.html#TauCeti.hasDerivAt_sub_mul_comp_of_hasFDerivAt_eq_zero), [`hasDerivAt_deriv_sub_mul_half_norm_sq`](https://taucetiproject.org/docs/TauCeti/Analysis/OrbitalStability/BoundState.html#TauCeti.hasDerivAt_deriv_sub_mul_half_norm_sq)).
- **Coercivity of the second variation at a stable bound state**: under Ohta's (B2a), and (B3) along constrained sequences, `⟨𝓢″(φ)p, p⟩ ≥ c‖p‖_X²` for every `p` orthogonal in `H` to `φ` and the phase direction, when `𝔞″ > 0`. This is step 1 of §6.2 ([`exists_pos_mul_norm_sq_le_apply_self_of_inner_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/OrbitalStability/BoundState.html#TauCeti.exists_pos_mul_norm_sq_le_apply_self_of_inner_eq_zero)).

### Notable definitions and infrastructure

- **Coercivity from positivity and weak compactness**: on a reflexive space, a bounded bilinear form that is strictly positive on a closed subspace and satisfies the weak-limit conditions is bounded below there by a multiple of `‖p‖²`. The coercivity of `L₊` in the §5.5 application needs the same compactness step ([`exists_pos_mul_norm_sq_le_apply_self`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/Dual/Reflexive/Coercive.html#TauCeti.exists_pos_mul_norm_sq_le_apply_self)).
- **The elementary Brezis–Lieb inequality**: `‖a + b‖^p` differs from `‖b‖^p` by at most `((1 + δ)^p − 1)‖b‖^p + (1 + δ⁻¹)^p‖a‖^p`. This is the pointwise bound behind the dominated convergence in the lemma ([`abs_norm_add_rpow_sub_norm_rpow_le`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Pow/Bounds.html#TauCeti.abs_norm_add_rpow_sub_norm_rpow_le)).

### Roadmap coverage

Layer 1 is partial. §1.2 is done. Strauss's lemma and radial compactness (§1.1), vanishing and nonvanishing (§1.3), concentration-compactness (§1.4), the `C²` functionals (§1.5) and `H¹` solutions (§1.6) are not started. Layer 5 is partial only in that the algebraic lemma of §5.5 is proved. Its application to `L₊`, and §§5.1–5.4 and §5.6, are untouched. Layer 6 is partial. Step 1 of §6.2 and the formulas for `𝔞′` and `𝔞″` are done. Steps 2–3 of §6.2, the theorem of Cazenave and Lions (§6.1) and the Lyapunov estimate (§6.3) are not. Layers 2, 3, 4, 7, 8, 9 and 10 are untouched. The tree index has no bound states, ground states, sharp Gagliardo–Nirenberg constant, Pohozaev identity, Klein–Gordon solutions, genus or Borsuk–Ulam theorem in the roadmap's sense.

## The frontier

- **The abstract stability theorem (§6.2, steps 2–3).** Step 1 is done. What remains is the Lyapunov bound `𝓔(u) − 𝓔(φ) ≥ c′‖v‖_X²` near the orbit, at fixed charge, after choosing the optimal phase, and then the charge-rescaling argument that keeps solutions near the orbit for all time. Neither needs any NLS-specific layer.
- **The abstract instability theorem (§7.4).** It uses the third case of the §5.5 lemma, now available, and the setting of §6.2. Like §6.2, it is independent of the PDE layers.
- **Vanishing and nonvanishing (§1.3).** With Brezis–Lieb, these are the inputs to the existence of optimizers (§3.2). They need the Gagliardo–Nirenberg inequality without best constant from NonlinearSchrodingerEquations §3.2, and §1.1.
- **Strauss's lemma and radial compactness (§1.1).** These are prerequisites for §1.3 and §1.4, resting on local compactness and weak compactness in `H¹`.
- **The functionals on `H¹` (§1.5).** This is `C²` regularity of the potential energy `N` and its derivative formulas. It is needed before the abstract theorems can be applied to radial NLS solutions, or to `L₊` in §5.5.
