<!--tauceti-status:v1 {"roadmap":"MellinTransformOnWeightedSpaces","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"weighted norm X_c and its criterion, logarithm rule, uniform Riemann–Lebesgue lemma, sectorial decay","state":"untouched"},{"id":"Layer 2","remaining":"derivative rules for locally absolutely continuous f, integral rule, Mellin derivative on Mellin–Sobolev spaces","state":"untouched"},{"id":"Layer 3","remaining":"a.e. inversion, uniqueness from an accumulation point, transform-side inversion on a strip","state":"untouched"},{"id":"Layer 4","remaining":"4.2 transform and inverse on X²_c as limits in mean; 4.3 X²_c ⋆ X_c convolution theorem and norm bound","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"b1f265b5100ad4fba8ea904ced2952a464eabf7208013743579ba1e4ef05d54c","roadmap":"MellinTransformOnWeightedSpaces","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: MellinTransformOnWeightedSpaces

This file documents the status of the MellinTransformOnWeightedSpaces roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the first section of the `L²` layer has landed: Plancherel's identity on `X_c ∩ X²_c` and its polarized form, on a named weighted measure. The rest of Layer 4 is open. Layers 1–3 and 5–8 have not begun: searching the tree index for their named targets and for their content (weighted norm, logarithm rule, Mellin–Sobolev spaces, Müntz's formula, Ramanujan's master theorem, logarithmic continuation) found nothing that realises them.

### Named results

- **Plancherel's identity for the Mellin transform on a line**: if the transform of `f` converges absolutely at `c` and `f` is square integrable for `x^{2c−1} dx`, then `τ ↦ mellin f (c + τi)` is square integrable and `∫₀^∞ ‖f(x)‖² x^{2c−1} dx = (2π)⁻¹ ∫ ‖mellin f (c + τi)‖² dτ`, with the transform a Lebesgue integral ([`MellinConvergent.integral_norm_sq_mul_rpow_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/MellinTransform/WeightedPlancherel.html#MellinConvergent.integral_norm_sq_mul_rpow_eq)).
- **The Mellin–Parseval identity on a line**: under the same hypotheses on `f` and `g`, the weighted integral of `⟪f, g⟫` equals `(2π)⁻¹` times the line integral of the inner product of their transforms. This is the polarized form that FourierCosineSineAndHankelTransforms consumes ([`MellinConvergent.integral_rpow_smul_inner_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/MellinTransform/WeightedPlancherel.html#MellinConvergent.integral_rpow_smul_inner_eq)).

### Notable definitions and infrastructure

- **The measure of `X²_c`**: `x^{2c−1} dx` on `(0, ∞)` as a measure on `ℝ`, so that `X²_c` is literally an `L²` space. It comes with σ-finiteness, the Lebesgue null sets, and a lemma turning its `L²` norm into the unweighted norm of `x^{c−1/2} f`, which is what later limit-in-mean arguments need ([`TauCeti.mellinL2Measure`](https://taucetiproject.org/docs/TauCeti/Analysis/MellinTransform/WeightedPlancherel.html#TauCeti.mellinL2Measure)).
- **Polarization for integrals of inner products**: for `f, g ∈ L²`, `∫ ⟪f, g⟫` is the usual combination of `∫ ‖f ± g‖²` and `∫ ‖f ± I • g‖²`. This lets any norm identity in this roadmap be upgraded to its inner-product form ([`MeasureTheory.MemLp.integral_inner_eq_sum_integral_norm_sq_div_four`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/L2Space/Integral.html#MeasureTheory.MemLp.integral_inner_eq_sum_integral_norm_sq_div_four)).

### Roadmap coverage

Layer 4 is partial: §4.1 is done, and §4.2 (the transform and its inverse on `X²_c` as limits in mean of truncations) and §4.3 (the `X²_c ⋆ X_c` convolution theorem and norm bound) are missing. Layers 1, 2, 3, 5, 6, 7 and 8 are untouched. Tau Ceti already has several results the README lists as consumed suppliers rather than milestones. These include the strip bound, uniqueness on one line ([`MellinConvergent.ae_eq_of_mellin_eq_on_verticalLine`](https://taucetiproject.org/docs/TauCeti/Analysis/MellinTransform/Uniqueness.html#MellinConvergent.ae_eq_of_mellin_eq_on_verticalLine)), the line case of transform-side inversion ([`TauCeti.mellin_mellinInv_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/MellinInversion.html#TauCeti.mellin_mellinInv_eq)), the derivative rule for compactly supported `C¹` functions ([`TauCeti.mellin_mul_deriv`](https://taucetiproject.org/docs/TauCeti/Analysis/MellinTransform/Deriv.html#TauCeti.mellin_mul_deriv)) and continuation without logarithms. None of them counts towards a layer here.

## The frontier

- **The transform on `X²_c` (§4.2)**: neither the limit-in-mean transform nor its inverse is in the index. The route through §4.1 and the unitary map of SpecialFunctionsAffineHeisenbergGroups §1.1 is now open. Tau Ceti's Fourier-type library also has a limit of truncated Mellin transforms under a Fourier bound ([`TauCeti.FourierBound.exists_tendsto_eLpNorm_mellin_indicator_Icc`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/FourierType/Mellin/Truncation.html#TauCeti.FourierBound.exists_tendsto_eLpNorm_mellin_indicator_Icc)), and Hilbert spaces have that bound at `(2, 2)` ([`TauCeti.fourierBound_two_two`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/FourierType/Basic.html#TauCeti.fourierBound_two_two)). Together they may give the existence half; whether they do is not established here.
- **Convolution on `X²_c` (§4.3)**: the Young-type bound `‖f ⋆ g‖_{X²_c} ≤ ‖f‖_{X²_c} ‖g‖_{X_c}` and the multiplier identity remain. They wait on §4.2.
- **Layer 1 foundations**: the weighted norm `‖f‖_{X_c}` with its convergence criterion, the logarithm rule for all derivatives, the uniform Riemann–Lebesgue lemma and sectorial decay are all absent. Every layer from 2 to 8 depends on Layer 1.
- **Inversion and uniqueness (Layer 3)**: inversion almost everywhere, uniqueness from an accumulation point and transform-side inversion on a strip remain. The one-line suppliers above are in place, and Layers 6–8 wait on this layer.
- **Operational rules (Layer 2)**: the derivative rule for locally absolutely continuous `f`, the rule of order `n`, the integral rule and the Mellin derivative on Mellin–Sobolev spaces are all absent. Only the compactly supported `C¹` special case exists.
