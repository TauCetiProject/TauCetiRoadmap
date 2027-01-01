<!--tauceti-status:v1 {"roadmap":"FourierCosineSineAndHankelTransforms","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8","ts":"2026-12-29T08:54:21Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"pointwise inversion (1.2), the L² agreement and Parseval forms (1.3), and the Cauchy, improper sine and Gaussian pairs (1.5)","state":"partial"},{"id":"Layer 2","remaining":"pointwise Hankel inversion at points of bounded variation (2.2)","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"the translation and convolution (5.1), the product formula (5.2), and the translation rules, convolution theorem and Young's inequality (5.3)","state":"partial"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"2d270eed9be58b38c3359545b04645ab7a11401e171757deaedc772dd5c1e357","roadmap":"FourierCosineSineAndHankelTransforms","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8"}-->
# Status: FourierCosineSineAndHankelTransforms

This file documents the status of the FourierCosineSineAndHankelTransforms roadmap up until `6eb5ff9` (2026-12-29T08:54:21Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The operational calculus (Layer 3) is done. The Hankel transform on `r^{1/2} L¹` (Layer 2) is done except for pointwise inversion. The cosine and sine transforms (Layer 1) still lack inversion, the `L²` theory and several pairs. The Hankel translation (Layer 5) has its kernel, measure and normalized transform but nothing beyond them, and the two integrals (Layer 4) and the finite transform (Layer 6) have not begun.

### Named results

- **The Hankel Parseval relation**: for complex `ν` with `Re ν ≥ −1/2` and `r^{1/2} f`, `k^{1/2} g` integrable on `(0, ∞)`, `∫₀^∞ f(r) H_ν g(r) r dr = ∫₀^∞ H_ν f(k) g(k) k dk`. The roadmap asked for this only at real orders ([`integral_mul_hankelTransform_eq_integral_hankelTransform_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/HankelTransform/Parseval.html#TauCeti.integral_mul_hankelTransform_eq_integral_hankelTransform_mul)).
- **The kernel bound and absolute convergence**: `x^{1/2} |J_ν(x)|` is bounded on `(0, ∞)` for `Re ν ≥ −1/2` (Sneddon (5-2-8)). As a consequence `|H_ν f(k)| ≤ A k^{−1/2} ∫₀^∞ r^{1/2} |f|` and `H_ν f` is continuous on `(0, ∞)` ([`exists_sqrt_mul_norm_besselJ_le`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/HankelTransform/Bound.html#TauCeti.exists_sqrt_mul_norm_besselJ_le), [`norm_hankelTransform_le`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/HankelTransform/Bound.html#TauCeti.norm_hankelTransform_le)).
- **The half-order bridge**: `H_{∓1/2}(r^{−1/2} f)(k) = (2/(πk))^{1/2} · fourierCos f (k/(2π))/2`, with `fourierSin` in place of `fourierCos` at order `1/2`. This identifies the Hankel transforms of orders `∓1/2` with the cosine and sine transforms ([`hankelTransform_neg_one_half`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/HankelTransform/HalfOrder.html#TauCeti.hankelTransform_neg_one_half)).
- **The Bessel operator rule**: `H_ν(f″ + r⁻¹f′ − ν²r⁻²f)(k) = −k² H_ν f(k)`, under an explicit boundary-term hypothesis (Sneddon (5-4-8); [`hankelTransform_besselOperator`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/HankelTransform/Operational.html#TauCeti.hankelTransform_besselOperator)).
- **The cosine convolution theorem**: the cosine transform of `∫₀^∞ f(y)(g(x + y) + g(|x − y|)) dy` is the product of the two cosine transforms ([`fourierCos_cosineConvolution`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/CosineSine.html#TauCeti.fourierCos_cosineConvolution)).

### Notable definitions and infrastructure

- **The cosine and sine transforms and their bridge to `𝓕`**: these are [`fourierCos`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/CosineSine.html#TauCeti.fourierCos) and [`fourierSin`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/CosineSine.html#TauCeti.fourierSin), with the self-inverse normalization. Through [`fourierCos_eq_fourier`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/CosineSine.html#TauCeti.fourierCos_eq_fourier), every remaining Layer 1 target can be pulled back from the Fourier transform of an even or odd extension.
- **The objects of the Hankel translation**: [the normalized Bessel function](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/J/Normalized.html#TauCeti.besselJNormalized) `𝔧_ν` is entire with `𝔧_ν(0) = 1`. With it come [the Hankel measure](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/HankelTransform/Normalized.html#TauCeti.hankelMeasure), [the triangle kernel](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/HankelTransform/Normalized.html#TauCeti.hankelTriangleKernel) with its symmetry and positivity, and [the normalized transform](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/HankelTransform/Normalized.html#TauCeti.hankelTransformNormalized) with its bridge `f̃(k) = k^{−ν} H_ν(r^ν f)(k)`. These are what the product formula and the convolution theorem are stated in.
- **Vanishing of boundary terms from integrability** ([`IntegrableOn.tendsto_id_smul_zero_of_hasDerivAt_of_integrableOn`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/IntegralEqImproper.html#MeasureTheory.IntegrableOn.tendsto_id_smul_zero_of_hasDerivAt_of_integrableOn)): this is why the derivative rule needs no boundary hypothesis.

### Roadmap coverage

- **Layer 3: done.** Scaling, the recurrence, the derivative rule and the Bessel operator rule are all in the tree.
- **Layer 2: done except for inversion.** The kernel bound, absolute convergence, continuity and the half-order closed forms (2.1) and the Parseval relation (2.3) are all in. A search for Hankel inversion (2.2) found nothing.
- **Layer 1: partial.** Done are 1.1, 1.4 and the exponential pairs of 1.5. A search found no pointwise inversion (1.2), no `L²` agreement or Parseval forms (1.3), and no Cauchy, improper-sine or Gaussian pairs.
- **Layer 5: partial.** Of 5.1 there are the normalized Bessel function, the measure, the triangle kernel and the normalized transform with its bridge. The translation and the convolution are missing, and so are the product formula (5.2) and everything in 5.3.
- **Layers 4 and 6: untouched.** Searches for the Ferrers form, the Weber–Schafheitlin integral and the finite Hankel transform found nothing.

## The frontier

- **The Parseval forms and Gaussian pairs of Layer 1 (1.3, 1.5)**: each is the bridge applied to something already in Tau Ceti. For the Parseval forms that is the Parseval identity on the line, [`Integrable.integral_inner_fourier_fourier`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/LpSpace.html#MeasureTheory.Integrable.integral_inner_fourier_fourier); for the Gaussian pairs it is Mathlib's Gaussian transform.
- **The Hankel translation and convolution (5.1–5.2)**: the remaining definitions of 5.1, then the product formula `∫ 𝔧_ν(zt) D_ν(x, y, z) dm_ν(z) = 𝔧_ν(xt) 𝔧_ν(yt)`. The product formula rests on Gegenbauer's addition theorem from SpecialFunctionsBessel §4.3, and it opens all of 5.3.
- **Cosine, sine and Hankel inversion (1.2, 2.2)**: all three need the bounded-variation Dirichlet–Jordan inversion of AnalyticNumberTheoryPartIII §7.3. Hankel inversion also needs Lommel's integral (SpecialFunctionsBessel §11.1). The kernel bound it needs is now in. The Cauchy and improper-sine pairs follow from 1.2.
- **The unitary agreement on `L¹ ∩ L²` (1.3)**: the half-order closed forms it needed are now proved. What remains is the unitary extension of the Hankel transform owned by SpecialFunctionsMotionGroupsBessel §5.2.
- **The two integrals and the finite transform (Layers 4, 6)**: not started. 4.1 and 4.2 need hypergeometric transformations and a Mellin–Barnes evaluation from their supplier roadmaps. 6.1 needs only Layer 3's method on `(0, a]`.
