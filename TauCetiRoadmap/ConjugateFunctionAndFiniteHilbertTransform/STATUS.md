<!--tauceti-status:v1 {"roadmap":"ConjugateFunctionAndFiniteHilbertTransform","to_sha":"b31dc62b2a489c8c1f7904e3002eea3556927c88","ts":"2026-12-17T16:45:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the conjugate function: Hölder points, characters, a.e. existence, Abel means, the L² multiplier and Pichorides' bound","state":"untouched"},{"id":"Layer 2","remaining":"pointwise indicator, sinc and rational pairs of 2.1; all special-function pairs of 2.2","state":"partial"},{"id":"Layer 3","remaining":"finiteHilbertTransform, the cosine substitution, Chebyshev relations and Neumann's formula","state":"untouched"},{"id":"Layer 4","remaining":"Tricomi's inversion, the Lᵖ solution theory and the Kutta forms","state":"untouched"}],"readme_sha":"5289ab50f0f4a645a26b079b0da8b547fff1c54f6c52a2a9c51f1782fc7a6cf3","roadmap":"ConjugateFunctionAndFiniteHilbertTransform","to_sha":"b31dc62b2a489c8c1f7904e3002eea3556927c88"}-->
# Status: ConjugateFunctionAndFiniteHilbertTransform

This file documents the status of the ConjugateFunctionAndFiniteHilbertTransform roadmap up until `b31dc62` (2026-12-17T16:45:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap is at its very beginning. The trigonometric pairs of Layer 2 are proved, so its table of pairs on the line is partial. Layers 1, 3 and 4 have not begun: none of the conjugate function on the circle, the finite Hilbert transform or the airfoil equation has landed.

### Named results

- **The trigonometric Hilbert pairs.** The doubly truncated Hilbert integrals of `cos (a·)`, `sin (a·)` and `e^{ia·}` converge to `sign a · sin (a·)`, `−sign a · cos (a·)` and `−i sign a · e^{ia·}`. The two cutoffs tend independently to zero and infinity, and `a` can be any real number. The three statements are [`tendsto_integral_hilbertKernel_smul_cos`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszTransform/Hilbert/Trigonometric.html#TauCeti.tendsto_integral_hilbertKernel_smul_cos), [`tendsto_integral_hilbertKernel_smul_sin`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszTransform/Hilbert/Trigonometric.html#TauCeti.tendsto_integral_hilbertKernel_smul_sin) and [`tendsto_integral_hilbertKernel_smul_exp`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszTransform/Hilbert/Trigonometric.html#TauCeti.tendsto_integral_hilbertKernel_smul_exp).
- **Exponentials are eigenfunctions of every truncation.** For any pair of cutoffs, the truncated transform multiplies `e^{ia·}` by the Fourier transform of the truncated kernel at `a/(2π)`. This is the exact identity behind the pairs ([`integral_hilbertKernel_smul_exp`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszTransform/Hilbert/Trigonometric.html#TauCeti.integral_hilbertKernel_smul_exp)).
- **The transform of a constant vanishes.** The doubly truncated integral of a constant is zero for all cutoffs. This is the README's prose target `H 1 = 0`, stated in the form that avoids the junk value of single truncations ([`integral_hilbertKernel_smul_const`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszTransform/Hilbert/Trigonometric.html#TauCeti.integral_hilbertKernel_smul_const)).

### Notable definitions and infrastructure

- **The annular Hilbert kernel and its symbols.** Tau Ceti's [`truncatedHilbertKernel`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszTransform/Hilbert/Truncation.html#TauCeti.truncatedHilbertKernel) cuts `1/(π t)` off to `ε ≤ |t| ≤ R`, and its Fourier transforms tend to `−i sign ξ` as the cutoffs separate ([`tendsto_fourier_truncatedHilbertKernel`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszTransform/Hilbert/Truncation.html#TauCeti.tendsto_fourier_truncatedHilbertKernel)). The landed pairs use this kernel. The README's own `truncatedH` and `truncationLimit` do not appear.
- **The periodic Hilbert multiplier.** The supplier roadmap's periodic transform is in the tree, which is what Layer 1.3 consumes. It is bounded on `L²` ([`Real.exists_periodicHilbertTransform_L2`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszTransform/Hilbert/Periodic/Algebra.html#Real.exists_periodicHilbertTransform_L2)), and its boundedness on `Lᵖ` is equivalent to norm convergence of symmetric Fourier partial sums ([`exists_periodicHilbertTransform_iff_tendsto_fourierPartialSumCLM`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszTransform/Hilbert/Periodic/Extension.html#TauCeti.exists_periodicHilbertTransform_iff_tendsto_fourierPartialSumCLM)).

### Roadmap coverage

Layer 2 is partial. Of 2.1, the trigonometric pairs and `H 1 = 0` are done. The pointwise indicator pair, the sinc pair and the rational pairs remain, and none of the special-function pairs of 2.2 has started. Layers 1, 3 and 4 are untouched. The index has no conjugate truncations, no conjugate Poisson kernel, no `finiteHilbertTransform` and no airfoil or Kutta solutions.

## The frontier

- **The sinc pair (2.1).** Integrate the trigonometric pairs over the frequency `s ∈ [0, 1]`, using a bound on the truncations that is uniform in `s`. The doubly truncated limits it needs are now in place.
- **The indicator pair (2.1).** The roadmap wants the pointwise principal value `π⁻¹ log (|x − a|/|x − b|)` at every `x ∉ {a, b}`, which Layer 3 needs. Tau Ceti has the formula only almost everywhere off `[a, b]`, for its `L²` operator ([`ae_rieszTransform_indicatorConstLp_eq_log_smul`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszTransform/Hilbert/Basic.html#TauCeti.ae_rieszTransform_indicatorConstLp_eq_log_smul)). The line predicate `HasHilbertTransformAt` it would be stated with does not appear in the index.
- **The conjugate function on the circle (1.1).** Define the truncations, `HasCircleConjugateAt` and `circleConjugate`, then prove existence at Hölder points and the values `−i sign m · e_m` on characters. This is independent of Layer 2 and unblocks 1.2 and 1.3.
- **Special-function pairs (2.2).** The Gaussian–Dawson, Bessel–Struve and exponential-integral pairs have not started. The Bessel routes go through the trigonometric pairs that now exist.
- **The finite Hilbert transform (3.1).** It waits on almost-everywhere existence and Abel means (1.2) for the cosine substitution, and on the indicator pair. Layer 4 waits in turn on the Chebyshev relations of 3.2.
