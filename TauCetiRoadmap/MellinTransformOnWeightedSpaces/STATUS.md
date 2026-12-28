<!--tauceti-status:v1 {"roadmap":"MellinTransformOnWeightedSpaces","to_sha":"c7483bbfab1e53caab482e0efec3939a7ed90ee5","ts":"2026-12-26T12:17:55Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"weighted norm X_c and its criterion, logarithm rule, uniform Riemann–Lebesgue lemma, sectorial decay","state":"untouched"},{"id":"Layer 2","remaining":"derivative rules for locally absolutely continuous f, integral rule, Mellin derivative on Mellin–Sobolev spaces","state":"untouched"},{"id":"Layer 3","remaining":"uniqueness from a set with an accumulation point in the strip","state":"partial"},{"id":"Layer 4","remaining":"4.2 transform and inverse on X²_c as limits in mean; 4.3 X²_c ⋆ X_c convolution theorem and norm bound","state":"partial"},{"id":"Layer 5","remaining":"one-sided Hilbert transform on X²_σ with multiplier π cot(πs); the three 5.2 pairs","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"b1f265b5100ad4fba8ea904ced2952a464eabf7208013743579ba1e4ef05d54c","roadmap":"MellinTransformOnWeightedSpaces","to_sha":"c7483bbfab1e53caab482e0efec3939a7ed90ee5"}-->
# Status: MellinTransformOnWeightedSpaces

This file documents the status of the MellinTransformOnWeightedSpaces roadmap up until `c7483bb` (2026-12-26T12:17:55Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three layers are partial. Layer 3 has both inversion theorems but lacks uniqueness from an accumulation point. Layer 4 has Plancherel's identity but not the transform on all of `X²_c`. Layer 5 has the product-kernel theorem but not the Hilbert transform or its pairs. Layers 1 and 2, the foundations, have not begun, and neither have Layers 6–8 (Müntz's formula, Ramanujan's master theorem, singular expansions).

### Named results

- **Mellin inversion almost everywhere**: if the transform of `f` converges absolutely on `Re s = c` and is integrable along that line, the inverse transform on that line recovers `f` at almost every point of `(0, ∞)`, with no continuity assumed ([`MellinConvergent.mellinInv_mellin_ae_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/MellinTransform/AEInversion.html#MellinConvergent.mellinInv_mellin_ae_eq)).
- **Transform-side inversion on a strip**: take `F` holomorphic on `a < Re s < b`, integrable on vertical lines and decaying uniformly on closed substrips. Its inverse transform is independent of the line, and that inverse has `F` as its absolutely convergent Mellin transform on the whole strip ([`TauCeti.hasMellin_mellinInv`](https://taucetiproject.org/docs/TauCeti/Analysis/MellinTransform/TransformSideInversion.html#TauCeti.hasMellin_mellinInv)).
- **Plancherel's identity on a line**: if the transform of `f` converges absolutely at `c` and `f ∈ X²_c`, then `∫₀^∞ ‖f(x)‖² x^{2c−1} dx = (2π)⁻¹ ∫ ‖mellin f (c + τi)‖² dτ`. The polarized Parseval form comes with it ([`MellinConvergent.integral_norm_sq_mul_rpow_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/MellinTransform/WeightedPlancherel.html#MellinConvergent.integral_norm_sq_mul_rpow_eq), [`MellinConvergent.integral_rpow_smul_inner_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/MellinTransform/WeightedPlancherel.html#MellinConvergent.integral_rpow_smul_inner_eq)).
- **Improper product kernels**: suppose the partial integrals `∫₀^R y^{s−1} h(y) dy` tend to `H`, `f ∈ X_{1−Re s}`, and `x^{Re s−1} ‖h(xt) f(t)‖` is integrable on each `(0, R] × (0, ∞)`. Then the truncated transforms of `∫₀^∞ h(xt) f(t) dt` tend to `H · mellin f (1 − s)`. This is the general form behind the cosine, sine and Hankel transforms ([`TauCeti.tendsto_mellin_integral_kernel_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/MellinTransform/ProductKernel.html#TauCeti.tendsto_mellin_integral_kernel_mul)).

### Notable definitions and infrastructure

- **The measure of `X²_c`**: `x^{2c−1} dx` on `(0, ∞)`, which makes `X²_c` literally an `L²` space. It comes with the lemma turning its norm into the unweighted norm of `x^{c−1/2} f`, which the limit-in-mean arguments of §4.2 will need ([`TauCeti.mellinL2Measure`](https://taucetiproject.org/docs/TauCeti/Analysis/MellinTransform/WeightedPlancherel.html#TauCeti.mellinL2Measure)).
- **Polarization for integrals of inner products**: this upgrades any norm identity here to its inner-product form ([`MeasureTheory.MemLp.integral_inner_eq_sum_integral_norm_sq_div_four`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/L2Space/Integral.html#MeasureTheory.MemLp.integral_inner_eq_sum_integral_norm_sq_div_four)).

### Roadmap coverage

- **Layer 3 is partial.** §3.2 is done, and so is inversion almost everywhere from §3.1. Uniqueness from a set with an accumulation point is missing: the index has nothing like it beyond the one-line uniqueness supplier.
- **Layer 4 is partial.** §4.1 is done. §4.2 (the transform and its inverse on `X²_c` as limits in mean) and §4.3 (the `X²_c ⋆ X_c` convolution theorem) are missing.
- **Layer 5 is partial.** The improper product-kernel theorem of §5.1 is done. The one-sided Hilbert transform with multiplier `π cot(πs)` and the three §5.2 pairs (principal value of `(1 − x)⁻¹`, `log(1 + x)`, `log|1 − x|`) are missing.
- **Layers 1, 2, 6, 7 and 8 are untouched.** Searches for the weighted norm, the logarithm rule, the uniform Riemann–Lebesgue lemma, sectorial decay, the absolutely continuous derivative rule, Mellin–Sobolev spaces, Müntz's formula, the Bose and Fermi pairs, the master theorem and continuation with logarithms found nothing that realises them. Tau Ceti's existing suppliers (strip bounds, the compactly supported `C¹` derivative rule, continuation without logarithms, contour shifts for an integrable far line) do not count towards these layers.

## The frontier

- **Uniqueness from an accumulation point (§3.1)**: this is the last piece of Layer 3. It needs holomorphy of the transform on the strip `X_(a,b)`, which the README takes from ProbabilisticAndMetricNumberTheoryPartII §2.5, together with the identity theorem and the existing one-line uniqueness.
- **The transform on `X²_c` (§4.2)**: neither the limit-in-mean transform nor its inverse is in the index. Tau Ceti's limit of truncated Mellin transforms under a Fourier bound ([`TauCeti.FourierBound.exists_tendsto_eLpNorm_mellin_indicator_Icc`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/FourierType/Mellin/Truncation.html#TauCeti.FourierBound.exists_tendsto_eLpNorm_mellin_indicator_Icc)) may give the existence half. Whether it does is not established here.
- **Convolution on `X²_c` (§4.3) and the Hilbert transform (§5.1)**: both wait on §4.2. The Hilbert transform also needs the principal-value pair of §5.2.
- **Layer 1 foundations**: the weighted norm `‖f‖_{X_c}` and its convergence criterion, the logarithm rule for all derivatives, the uniform Riemann–Lebesgue lemma and sectorial decay are all absent. Layer 2 and Layers 6–8 depend on them.
- **Operational rules (Layer 2)**: the derivative rule for locally absolutely continuous `f`, the rule of order `n`, the integral rule and the Mellin derivative on Mellin–Sobolev spaces are all absent. Only the compactly supported `C¹` case exists.
