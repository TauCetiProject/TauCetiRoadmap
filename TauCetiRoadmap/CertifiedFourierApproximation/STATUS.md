<!--tauceti-status:v1 {"roadmap":"CertifiedFourierApproximation","to_sha":"a1cd4412025a85f6b77e5ab9b98e126f199a10c2","ts":"2026-12-14T21:30:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2 uniform geometric Taylor tail (and differentiated tail) on a smaller disk; §1.3 shifted tail with finite principal part","state":"partial"},{"id":"Layer 2","remaining":"§2.1 geometric alias-error bound for disk samples, §2.2 perturbed samples, §2.3 shifted sample transport","state":"untouched"},{"id":"Layer 3","remaining":"§3.1 induced ∞-norm realification comparisons, §3.2 perturbation-to-enclosure adapter, §3.3 injectivity from a global contraction","state":"untouched"}],"readme_sha":"1b0659432f5112823b8254337c2b4e9984a5b1e4509825d8ea4475d7c705496d","roadmap":"CertifiedFourierApproximation","to_sha":"a1cd4412025a85f6b77e5ab9b98e126f199a10c2"}-->
# Status: CertifiedFourierApproximation

This file documents the status of the CertifiedFourierApproximation roadmap up until `a1cd441` (2026-12-14T21:30:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only §1.1, the normalized Fourier-coefficient bounds, is done. The rest of Layer 1 is open: the uniform disk Taylor tail and the shifted tail. Layers 2 and 3 have not begun, and none of the four headline targets in `Suggested.lean` is proved yet.

### Named results

- **The L¹ bound for Fourier coefficients on an interval.** Every coefficient of `g` on `[a, b]` is at most the mean `(b - a)⁻¹ ∫_a^b ‖g‖` of its norm ([`TauCeti.norm_fourierCoeffOn_le_integral_norm`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/FourierCoeffOn.html#TauCeti.norm_fourierCoeffOn_le_integral_norm)).
- **The almost-everywhere coefficient bound.** An a.e. bound `‖g‖ ≤ B` on `(a, b]` bounds every coefficient by `B`. It is the roadmap's §1.1 adapter, sitting next to the existing pointwise bound ([`TauCeti.norm_fourierCoeffOn_le_of_ae_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/FourierCoeffOn.html#TauCeti.norm_fourierCoeffOn_le_of_ae_le)).

### Notable definitions and infrastructure

- **The explicit-exponential coefficient formula.** This rewrites `fourierCoeffOn` as `(b - a)⁻¹ ∫_a^b e^{-2πinx/(b-a)} g(x) dx`, the DLMF §1.8 normalization the roadmap fixes as its convention ([`TauCeti.fourierCoeffOn_eq_integral_exp`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/FourierCoeffOn.html#TauCeti.fourierCoeffOn_eq_integral_exp)).
- **The suppliers are already in place.** Later layers will consume these existing declarations, none of them built for this roadmap:
  - the [aliasing identity and alias-sum error](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Aliasing.html#TauCeti.hasSum_sampleDFT_and_norm_sub_le) for sampled DFTs;
  - the [boundary Fourier coefficients of a disk power series](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/PowerSeries/FourierCoeff.html#DiffContOnCl.fourierCoeffOn_circleMap_eq_of_hasSum);
  - [matrix realification](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Realify.html#Matrix.realify) with its algebra laws;
  - the ∞-norm [residual bound](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/ApproximateInverse.html#Matrix.det_ne_zero_and_norm_inv_mulVec_sub_le) for approximate inverses.

### Roadmap coverage

Layer 1 is partial. §1.1 is complete in its L¹, almost-everywhere and explicit-integral forms. §1.2 (the uniform remainder `M t^N/(1-t)` and its differentiated version) and §1.3 (shifted tails with a finite principal part) are not in the tree.

Layers 2 and 3 are untouched:

- No geometric alias bound, perturbed-sample enclosure or shifted-sample transport has been proved.
- The only realification norm result is the ℓ² operator-norm identity, [`Matrix.l2_opNorm_realify`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Realify.html#Matrix.l2_opNorm_realify). The ∞-norm comparisons with their √2 constants are not there.
- Neither the perturbation-to-enclosure adapter of §3.2 nor the contraction-implies-injectivity step of §3.3 appears.

## The frontier

- **Uniform geometric Taylor tail (§1.2).** Prove `‖H(q) - Σ_{n<N} a_n qⁿ‖ ≤ M (r/ρ)^N/(1-r/ρ)` on `|q| ≤ r`, plus the differentiated-series bound. Every ingredient is native: Cauchy's coefficient estimate and `DiffContOnCl.hasFPowerSeriesOnBall`. This is the first headline target and unblocks §1.3 and Layer 2.
- **Geometric alias-error bound (§2.1).** Specialize the existing [aliasing theorem](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Aliasing.html#TauCeti.hasSum_sampleDFT_and_norm_sub_le) to disk samples and sum the Cauchy majorant to get `M (r/ρ)^(k+N)/(1-(r/ρ)^N)`. The prerequisites are the coefficient estimate and the unit-disk rescaling, not §1.2's tail itself.
- **Coefficient enclosure from an approximate system (§3.2).** Derive `η = η₀ + σa` and `δ = δ₀ + σ(β + a‖c̃‖)` from perturbation data by triangle and product bounds. Then feed them to the native residual theorem. This is independent of Layers 1–2.
- **Realification in the induced ∞-norm (§3.1).** Prove the vector and matrix comparisons `‖A‖∞ ≤ ‖Aᴿ‖∞ ≤ √2‖A‖∞`. This is needed only for the optional realified route.
- **Contraction gives injectivity (§3.3).** Prove the global-estimate cancellation argument, then the dimension bound through `LinearMap.finrank_le_finrank_of_injective`.
