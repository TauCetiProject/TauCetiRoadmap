<!--tauceti-status:v1 {"roadmap":"FourierRestrictionSpacesAndKdV","to_sha":"8794d864a7faca36e5107626fa42b9d16d70154c","ts":"2026-12-10T06:04:47Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2 density, space translations, U_h(t), BesselPotentialSpace comparison; §1.1; §1.4 short cut-offs; §1.3 and §§1.5–1.7","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"6b2cb062d61661cdc0aa781ead163bc5a6a2db273cd979ed1dfe97031b02e8d9","roadmap":"FourierRestrictionSpacesAndKdV","to_sha":"8794d864a7faca36e5107626fa42b9d16d70154c"}-->
# Status: FourierRestrictionSpacesAndKdV

This file documents the status of the FourierRestrictionSpacesAndKdV roadmap up until `8794d86` (2026-12-10T06:04:47Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 1 has begun. The abstract Fourier restriction spaces `X^{w,b}_h` are defined, and they now have interpolation, duality, their basic symmetries and a Fourier-side form of the fixed time cut-off bound. The Sobolev spaces on `𝕋_λ`, continuity in time, Duhamel's formula and all of Layers 2–11 have not started, so no bilinear estimate and no well-posedness, ill-posedness or attractor theorem is in place.

### Named results

- **Duality of Fourier restriction spaces.** If `w` vanishes only on a null set, the unweighted pairing `∫∫ ⟪G, F⟫ dτ dm` identifies `X^{1/w,−b}_h` isometrically and conjugate-linearly with the continuous dual of `X^{w,b}_h` ([`FourierRestrictionSpace.dualEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/FourierRestriction/Duality.html#TauCeti.FourierRestrictionSpace.dualEquiv)).
- **Interpolation of Fourier restriction norms.** If `|w| = |w₀|^{1−θ}|w₁|^θ` and `b = (1−θ)b₀ + θb₁`, then `‖F‖_{X^{w,b}} ≤ ‖F‖_{X^{w₀,b₀}}^{1−θ}‖F‖_{X^{w₁,b₁}}^θ`. This is what the short cut-off estimates of §1.4 will interpolate with ([`eLpNorm_fourierRestrictionMeasure_le_rpow_mul_rpow`](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/FourierRestriction/Basic.html#TauCeti.eLpNorm_fourierRestrictionMeasure_le_rpow_mul_rpow)).
- **Fixed time cut-offs, on the Fourier side.** For every real `b`, convolution in `τ` with a kernel `g` has norm at most `2^{|b|/2} ∫ ⟨ρ⟩^{|b|}|g(ρ)| dρ` on `X^{w,b}_h` ([`FourierRestrictionSpace.norm_convolutionFst_le`](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/FourierRestriction/Convolution.html#TauCeti.FourierRestrictionSpace.norm_convolutionFst_le)). It has not yet been restated as multiplication by a cut-off `η(t)`.
- **Changing the dispersion relation.** The shear `F ↦ F(τ + h₂(ξ) − h₁(ξ), ξ)` is a linear isometry of `X^{w,b}_{h₂}` onto `X^{w,b}_{h₁}`. With `h₁ = 0` it is the first half of the comparison with `H^b(ℝ; H)` ([`FourierRestrictionSpace.shearEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/FourierRestriction/Basic.html#TauCeti.FourierRestrictionSpace.shearEquiv)).
- **Complex conjugation.** The map `F ↦ conj F(−τ, −ξ)` is a conjugate-linear isometry onto the space for `h*(ξ) = −h(−ξ)` with the reflected weight, so for the Airy relation it is an isometry of the space itself ([`FourierRestrictionSpace.conjEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/FourierRestriction/Basic.html#TauCeti.FourierRestrictionSpace.conjEquiv)).

### Notable definitions and infrastructure

- **The Fourier restriction norm space** [`FourierRestrictionSpace`](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/FourierRestriction/Basic.html#TauCeti.FourierRestrictionSpace) is the `L²` space of a weighted measure on `ℝ × Ξ`. It allows any frequency measure space, measurable dispersion relation and weight, so the line, the circles `𝕋_λ`, and the Airy and Schrödinger relations are all special cases. None of these special cases has been written down yet.
- **The restriction measure** [`fourierRestrictionMeasure`](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/FourierRestriction/Basic.html#TauCeti.fourierRestrictionMeasure) is `w(ξ)²⟨τ − h(ξ)⟩^{2b} dτ dm(ξ)`. When `w` vanishes only on a null set it is mutually absolutely continuous with `dτ dm`. The log-convexity of its weight in `(|w|, b)` drives interpolation, and the identity between the weights of `(w, b)` and `(1/w, −b)` drives duality.
- **Weighted `L²` isometries.** When `w′w = 1` almost everywhere, multiplication by `w′` is a linear isometric equivalence `L²(w′μ) ≃ L²(wμ)` ([`weightL2MulIsometry`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/WeightL2Isometry.html#TauCeti.weightL2MulIsometry)). It reduces the duality theorem to the self-duality of a Hilbert space.

### Roadmap coverage

Layer 1 is partial. §1.2 has the definition, monotonicity, interpolation, duality, conjugation, modulation in time and the shear isometry. It still lacks density of nice functions (and of `𝓢(ℝ²)` for polynomial `h`), translations in space, the `U_h(t)` isometry, and the identification of `X^{w,b}_0` with `BesselPotentialSpace ℝ H b 2`. §1.4 has the fixed cut-off bound in Fourier-side form only, and no short cut-off bound. §1.1 (Sobolev spaces on `𝕋_λ`), §1.3 (continuity in time and transfer) and §§1.5–1.7 (Duhamel's formula, the endpoint `b = 1/2`, time intervals) are untouched. Layers 2–11 are all untouched, from the bilinear estimates through well-posedness, the I-method, ill-posedness, normal forms and the global attractor.

## The frontier

- **Fixed cut-offs as multiplication.** The bound `‖ηu‖_{X^{w,b}} ≲ ‖u‖_{X^{w,b}}` follows once multiplication by `η ∈ 𝓢(ℝ)` in time is identified with convolution by `η̂` in `τ`. A Schwartz `η̂` makes the weighted `L¹` hypothesis hold.
- **Short cut-offs (§1.4).** The bound `‖η_T u‖_{X^{w,b′}} ≲ T^{b−b′}‖u‖_{X^{w,b}}` for `−1/2 < b′ ≤ b < 1/2` is still open. The README's route splits at frequency `1/T`, handles `b′ = b` and `b′ = 0` directly, interpolates with the proved inequality in between, and uses the new duality for negative exponents.
- **Finish §1.2.** Density of bounded, finitely supported functions is still missing, and the limit at infinity in §1.3 needs it. The identification of `X^{w,b}_0` with `BesselPotentialSpace ℝ H b 2` through the shear needs the Hilbert-space-valued Fourier transform on `L²`.
- **Continuity in time and transfer (§1.3).** For `b > 1/2`, elements of `X^{w,b}` should define continuous `H`-valued functions of time, and Strichartz-type bounds should transfer from free solutions. The README points to Tau Ceti's Minkowski integral inequality for this.
- **Specialise to `X^{s,b}` on `𝕋_λ`.** The roadmap's `restrictionNormSq` and the Airy relation still have to be connected to the general space. This depends on the §1.1 Sobolev spaces on `𝕋_λ`, and Layer 2's `L⁴` estimates need them too.
