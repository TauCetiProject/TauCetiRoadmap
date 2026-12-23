<!--tauceti-status:v1 {"roadmap":"HilbertTransformOnTheLine","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"define the truncations, principal value and maximal truncation; Hölder-point existence, affine rules, a.e. existence, the bridge to rieszTransform","state":"untouched"},{"id":"Layer 2","remaining":"conjugatePoissonKernel, Im of the Cauchy integral, H P_y = Q_y, 𝓕 Q_y, conjugate Poisson limits, boundary values, semigroup","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"4f807948d56d8ac8593e9d4495d265d93602a5c935ebea13d013cc64b29ff0be","roadmap":"HilbertTransformOnTheLine","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: HilbertTransformOnTheLine

This file documents the status of the HilbertTransformOnTheLine roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has barely begun. The only part in place is the pair of `L²` convolution theorems from Layer 2's section 2.1. None of the definitions the roadmap owns exists yet: the truncated and principal-value Hilbert transform, the maximal truncation, Pichorides' constant and the conjugate Poisson kernel. So Layers 1, 3, 4 and 5 have not been started.

### Named results

- **The convolution theorem on `L²`**: for `f, g ∈ L²`, `f ∗ g` is at every point the inverse Fourier integral of `𝓕 f · 𝓕 g`, with `𝓕` the unitary transform on `L²`. Unlike Mathlib's version, neither factor needs to be integrable ([`convolution_eq_integral_fourier_mul_fourier`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/LpSpace/Convolution.html#MeasureTheory.MemLp.convolution_eq_integral_fourier_mul_fourier)).
- **The Fourier transform of a product of `L²` functions**: the Fourier integral of the integrable `f g` is, at every frequency, the convolution of the `L²` transforms of `f` and `g`. This is the identity the roadmap's proofs of Bedrosian's and Tricomi's theorems rely on ([`fourier_mul_eq_integral_fourier_mul_fourier`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/LpSpace/Convolution.html#MeasureTheory.MemLp.fourier_mul_eq_integral_fourier_mul_fourier)).

### Notable definitions and infrastructure

- **The reflection rule for the `L²` Fourier transform**: applying `𝓕` twice on `L²` reflects the variable almost everywhere ([`coeFn_fourier_fourier`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/LpSpace.html#MeasureTheory.Lp.coeFn_fourier_fourier)). It is a step in moving inner products to the Fourier side in the convolution theorems.

### Roadmap coverage

- **Layer 1 (the principal value): untouched.** The index has no `hilbertTruncated`, `HasHilbertTransformAt`, `hilbertTransform` or `maximalHilbertTransform`, so the Hölder-point existence, the affine and parity rules, the maximal truncation and the bridge to `TauCeti.rieszTransform` are all open. The tree does contain an unrelated Cauchy principal value along contours.
- **Layer 2 (Cauchy integral and conjugate Poisson kernel): partial.** Only the two convolution theorems on `L²` have landed. Still open: `conjugatePoissonKernel`, the imaginary part of the normalized Schwarz integral, `H P_y = Q_y`, `𝓕 Q_y`, convergence of the conjugate Poisson integrals to the truncations, boundary values, and the semigroup law.
- **Layers 3, 4 and 5: untouched.** The index contains nothing for any of their milestones: Pichorides' constant, duality and inversion, the distribution of `H 1_E`, Kober's theorem, conjugate pairs, the Cayley eigenbasis and the spectrum, uniqueness under translations and dilations, moments, and the Bedrosian, Tricomi and Cotlar identities.

## The frontier

- **Truncations and the principal value (1.1).** Define `hilbertTruncated`, `HasHilbertTransformAt`, `hilbertTransform` and `maximalHilbertTransform`. Then prove absolute convergence of the truncated integrals on `Lᵖ` and existence of the principal value at Hölder points. This uses only Mathlib, and everything else depends on it.
- **Affine rules and parity (1.2).** The translation, dilation and reflection rule and the even and odd folding formulas. These follow directly from 1.1 by changes of variable.
- **The conjugate Poisson kernel and its semigroup (2.1).** Define `conjugatePoissonKernel`. `Q_y ∗ P_s = Q_{y+s}` and `Q_y ∗ Q_s = −P_{y+s}` follow from the new convolution theorem once `𝓕 Q_y = −i sign ξ e^{−2πy|ξ|}` is known. That formula comes through `H P_y = Q_y` and the bridge 1.4, which do not exist yet.
- **Maximal truncation and almost everywhere existence (1.3).** The weak type `(1, 1)` bound for `H^*` and almost everywhere existence on `L¹`. These need Cotlar's inequality and the Calderón–Zygmund decomposition from RealVariableHarmonicAnalysis, and M. Riesz's theorem is to come from HilbertTransformAndLittlewoodPaleyTheory.
- **The bridge to the `L²` operator (1.4).** `H f = TauCeti.rieszTransform ℂ 1 f` almost everywhere for `f ∈ L²`. This needs 1.3 and the principal-value identification of HilbertTransformAndLittlewoodPaleyTheory §2.2. Layers 3–5 mostly depend on it.
