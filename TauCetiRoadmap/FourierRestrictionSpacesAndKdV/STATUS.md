<!--tauceti-status:v1 {"roadmap":"FourierRestrictionSpacesAndKdV","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2 duality, density and BesselPotentialSpace comparison; §1.1 Sobolev spaces on 𝕋_λ; §§1.3–1.7 time continuity, cut-offs, Duhamel, Y/Z spaces","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"4ee3ced04034be4e9bf273b9001d7217da2fc007397334b3e9b2e7b798174506","roadmap":"FourierRestrictionSpacesAndKdV","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: FourierRestrictionSpacesAndKdV

This file documents the status of the FourierRestrictionSpacesAndKdV roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the first layer has begun. Its abstract Fourier restriction spaces `X^{w,b}_h` are defined, and they have interpolation and their basic symmetries, which covers part of §1.2. The Sobolev spaces on `𝕋_λ`, the time-localisation machinery of Layer 1, and all of Layers 2–8 have not been started. The same holds for the bilinear estimates and every well-posedness and ill-posedness theorem.

### Named results

- **Interpolation of Fourier restriction norms.** If `|w| = |w₀|^{1−θ}|w₁|^θ` and `b = (1−θ)b₀ + θb₁`, then `‖F‖_{X^{w,b}} ≤ ‖F‖_{X^{w₀,b₀}}^{1−θ}‖F‖_{X^{w₁,b₁}}^θ`. This is the input the roadmap's short-time cut-off estimates (§1.4) need ([`eLpNorm_fourierRestrictionMeasure_le_rpow_mul_rpow`](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/FourierRestriction/Basic.html#TauCeti.eLpNorm_fourierRestrictionMeasure_le_rpow_mul_rpow)).
- **Changing the dispersion relation.** The shear `F ↦ F(τ + h₂(ξ) − h₁(ξ), ξ)` is a linear isometry of `X^{w,b}_{h₂}` onto `X^{w,b}_{h₁}`. For `h₁ = 0` it gives the isometry onto `X^{w,b}_0` that starts the comparison with `H^b(ℝ; H)` ([`FourierRestrictionSpace.shearEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/FourierRestriction/Basic.html#TauCeti.FourierRestrictionSpace.shearEquiv)).
- **Complex conjugation.** The map `F ↦ conj F(−τ, −ξ)` is a conjugate-linear isometry of `X^{w,b}_h` onto the space with `h*(ξ) = −h(−ξ)` and the reflected weight. For the Airy relation, `h* = h` ([`FourierRestrictionSpace.conjEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/FourierRestriction/Basic.html#TauCeti.FourierRestrictionSpace.conjEquiv)).
- **Modulation in time.** Multiplying by `e^{2πitτ₀}` has norm at most `2^{|b|/2}⟨τ₀⟩^{|b|}` on `X^{w,b}_h`, which comes from Peetre's inequality for the weight ([`eLpNorm_fourierRestrictionMeasure_comp_sub_le`](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/FourierRestriction/Basic.html#TauCeti.eLpNorm_fourierRestrictionMeasure_comp_sub_le)).

### Notable definitions and infrastructure

- **The Fourier restriction norm space** [`FourierRestrictionSpace`](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/FourierRestriction/Basic.html#TauCeti.FourierRestrictionSpace) is the `L²` space of a weighted measure on `ℝ × Ξ`. Any frequency measure space, measurable dispersion relation and weight are allowed, so the line, the circles `𝕋_λ`, and the Airy and Schrödinger relations all become special cases. The norm is given by an explicit formula (`norm_sq_eq`), and membership is characterised by a finite weighted integral.
- **The restriction measure and weight.** [`fourierRestrictionMeasure`](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/FourierRestriction/Basic.html#TauCeti.fourierRestrictionMeasure) is `w(ξ)²⟨τ − h(ξ)⟩^{2b} dτ dm(ξ)`. It is mutually absolutely continuous with `dτ dm` when `w` vanishes only on a null set, it is `dτ dm` itself for `w = 1, b = 0`, and it is σ-finite. Its weight [`fourierRestrictionWeight`](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/FourierRestriction/Basic.html#TauCeti.fourierRestrictionWeight) is log-convex in `(|w|, b)`, and that log-convexity is what drives the interpolation inequality.

### Roadmap coverage

Layer 1 is partial. §1.2 has its definition, monotonicity in `w` and `b`, interpolation, conjugation, the time-frequency translation bound, and the shear isometry. It still lacks duality, density of nice functions (and of `𝓢(ℝ²)` for polynomial `h`), translations in space, the `U_h(t)` isometry, and the identification of `X^{w,b}_0` with `BesselPotentialSpace ℝ H b 2`. §1.1 (Sobolev spaces on `𝕋_λ`) and §§1.3–1.7 (continuity in time, transfer, cut-offs, Duhamel's formula, the `Y`/`Z` endpoint spaces, time-restricted spaces) are untouched. Layers 2 through 8, which cover the counting bounds and `L⁴`/`L⁶` estimates, the multilinear estimates, local and global well-posedness, Miura's transformation, the I-method and the failure of uniform continuity, are all untouched.

## The frontier

- **Finish §1.2.** What remains is the duality pairing with `X^{1/w,−b}_h`, density of bounded, finitely supported functions, and the identification of `X^{w,b}_0` with `BesselPotentialSpace ℝ H b 2` through the existing shear. That last step needs the Hilbert-space-valued Fourier transform on `L²`.
- **Specialise to `X^{s,b}` on `𝕋_λ`.** The roadmap's `restrictionNormSq` and the Airy relation still have to be connected to the general space. This depends on §1.1's Sobolev spaces on `𝕋_λ` and their comparison with `BesselPotentialSpace` and `TauCeti.CircleSobolev`, none of which has started.
- **Continuity in time and transfer (§1.3).** For `b > 1/2`, elements of `X^{w,b}` should become continuous `H`-valued functions of time, and Strichartz-type bounds should transfer from free solutions. The roadmap points to Tau Ceti's Minkowski integral inequality as the tool.
- **Time cut-offs and Duhamel's formula (§§1.4–1.5).** The short cut-off bound for intermediate exponents comes from the interpolation inequality that is already proved. The remaining inputs are Young's inequality and the endpoint cases `b′ = b` and `b′ = 0`.
- **Layer 2 counting bounds.** These are the first estimates of the bilinear layer and are mostly elementary. Using them in the `L⁴` estimates needs the Layer 1 spaces specialised to `𝕋_λ`.
