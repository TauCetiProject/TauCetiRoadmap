<!--tauceti-status:v1 {"roadmap":"HilbertTransformAndLittlewoodPaleyTheory","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f","ts":"2026-12-13T02:42:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Rademacher bounds and full Clément–Prüss; multiplier completeness, real/bidual/p=1 cases; random dyadic shifts and the principal-value Hilbert transform","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"b7347fe55acb2c16622bc717de682ca19af28424534cbb4dacdbf18bbe522839","roadmap":"HilbertTransformAndLittlewoodPaleyTheory","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f"}-->
# Status: HilbertTransformAndLittlewoodPaleyTheory

This file documents the status of the HilbertTransformAndLittlewoodPaleyTheory roadmap up until `7b8485a` (2026-12-13T02:42:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 1 has started. Most of the deterministic theory of operator-valued Fourier multipliers on Bochner `Lᵖ` (§1.1) is in place, and the Petermichl kernel computation behind the dyadic route to the Hilbert transform (§1.2) is done. Nothing that uses the UMD property has landed yet. Layers 2–4 (transference, the Banach-valued Hilbert and Riesz transforms, Littlewood–Paley, Mihlin, Sobolev and Schatten applications) have not begun.

### Named results

- **Unique extension of multipliers** — a multiplier bound on inverse Fourier transforms of integrable data extends uniquely to a bounded operator on Bochner `Lᵖ`, `1 ≤ p < ∞`, with the same bound ([`exists_fourierMultiplier_extension`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Multiplier/Extension.html#TauCeti.exists_fourierMultiplier_extension)).
- **The adjoint multiplier theorem** — the reflected adjoint `m(−ξ)*` of an operator-norm measurable, essentially bounded symbol satisfies the same estimate at the conjugate exponent ([`eLpNorm_fourierInv_precomp_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Multiplier/Duality.html#TauCeti.eLpNorm_fourierInv_precomp_le)).
- **Lower semicontinuity under symbol limits** — under strong a.e. convergence of symbols with a common essential bound, the output norm is at most the liminf ([`eLpNorm_fourierInv_clm_apply_le_liminf`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Multiplier/Limit.html#TauCeti.eLpNorm_fourierInv_clm_apply_le_liminf)). This is the limiting tool that §2.3 and §3.3 rely on.
- **Symbol bounded by multiplier norm at Lebesgue points** — at every operator-norm Lebesgue point, the norm of a locally integrable symbol is at most any multiplier bound ([`norm_symbol_le_of_fourierInv_bound_of_tendsto_average_norm_sub`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Multiplier/SymbolLowerBound.html#TauCeti.norm_symbol_le_of_fourierInv_bound_of_tendsto_average_norm_sub)). This is the singleton case of the Clément–Prüss condition.
- **The Petermichl normalization** — multiplying the continuous dilation average of the odd Petermichl correlation by `−8/π` gives the Hilbert kernel ([`integral_Ioi_dilate_petermichlCorrelation_normalized`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Haar/Petermichl.html#TauCeti.integral_Ioi_dilate_petermichlCorrelation_normalized)).

### Notable definitions and infrastructure

- **The multiplier norm** [`fourierMultiplierNorm`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Multiplier/Norm.html#TauCeti.fourierMultiplierNorm) is the optimal bound, allowed to be `∞`. It has the sum, composition and a.e.-congruence rules. Exact invariance under frequency translation, dilation and [invertible linear changes of variables](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Multiplier/LinearChangeOfVariables.html#TauCeti.eLpNorm_fourierInv_symbol_comp_continuousLinearEquiv_le_iff) makes it the quantity in which the later Hilbert, Riesz and Mihlin norms can be stated.
- **The Fourier–Stieltjes transform of a finite complex measure** [`ComplexMeasure.fourier`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/ComplexMeasure.html#MeasureTheory.ComplexMeasure.fourier) gives the [total-variation bound for measure convolution](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Multiplier/Measure.html#MeasureTheory.ComplexMeasure.eLpNorm_fourierInv_smul_le) for `1 ≤ p ≤ ∞`.
- **Haar step and Petermichl generator** ([`petermichlCorrelation`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Haar/Petermichl.html#TauCeti.petermichlCorrelation)) give the explicit kernel that the randomized dyadic shifts of §1.2 average.

### Roadmap coverage

Layer 1 is partial. In §1.1 the multiplier calculus, extension, change-of-variables invariance, lower semicontinuity, adjoint and measure-convolution bound are proved. Several pieces were searched for and not found: completeness of the multiplier space, the scalar-norm identification with the Schatten §9.2 level-one norm and the bidual identity, real symbols via Gaussian complexification, and the `p = 1` measure-algebra isometry. Rademacher `p`-bounds are absent too, and so is the Clément–Prüss theorem beyond the singleton case. In §1.2 only the Petermichl kernel identities are present: Haar shifts, random grids and the principal-value convergence are not. Layers 2, 3 and 4 are untouched. The tree's existing scalar and Hilbert-valued results (the `L²` Hilbert and Riesz transforms, the Hilbert-valued Mihlin theorem, the periodic `L²` square functions) are the inputs the README cites. They are not the roadmap's Banach-valued targets.

## The frontier

- **Rademacher `p`-bounds** — define them with the singleton, sum, product and closed-absolutely-convex-hull rules. Then upgrade the Lebesgue-point symbol bound to the full Clément–Prüss family estimate. This needs the phase-contraction results of BanachValuedMartingales §7.2.
- **Remaining §1.1 calculus** — completeness of the multiplier space, real symbols under Gaussian complexification, the bidual identification of scalar norms on `Lᵖ(X)` and `Lᵖ′(X*)`, and the `p = 1` isometry with the measure algebra.
- **Random dyadic shifts (§1.2)** — Haar shifts on a UMD space, randomized grids, and the averaging identity that turns them into convolution with dilates of the Petermichl correlation. With the `−8/π` normalization, this yields the principal-value Hilbert transform with norm at most `2βₓ⁻βₓ⁺`. It depends on UMDSpaces §§1.1–1.2.
- **Transference (§2.1)** — restricting Euclidean multipliers to the torus and the reverse liminf bound. The Euclidean side is ready; the periodic multiplier norm on Bochner spaces is not yet set up.
- **The UMD characterization (§2.2)** — the line, periodic and mean-zero Hilbert norms coincide, and boundedness is equivalent to UMD. This is the first summit and needs all of §1.2 and §2.1.
