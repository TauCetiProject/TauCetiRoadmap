<!--tauceti-status:v1 {"roadmap":"SplinesAndMultiresolution","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"§5.3 orthonormality of the mother wavelet's translates in V₁ ⊖ V₀; §5.4 the wavelet Hilbert bases of L²(ℝ)","state":"partial"},{"id":"Layer 6","remaining":"Daubechies masks and their existence (§6.1), the Daubechies scaling function (§6.2), decay and Hölder bounds for Daubechies masks (§6.3), uniqueness of the Haar mask","state":"partial"},{"id":"Layer 7","remaining":"the interpolation description of the n-term spaces A^γ_q (§7.4); Bernstein's inequality on Σ_N as stated in §7.2","state":"partial"}],"readme_sha":"42d8d683a7fc33610616b08ec4e96114e5d73406e17e7f3905ee13fb69d90eea","roadmap":"SplinesAndMultiresolution","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: SplinesAndMultiresolution

This file documents the status of the SplinesAndMultiresolution roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The univariate spline theory (Layers 1–4) is done. Layer 7, n-term approximation, has its main characterization but lacks the interpolation description. Multiresolution analysis and Daubechies wavelets (Layers 5–6) are partial: the analytic estimates are in place, but there are no Daubechies masks, no orthonormal mother wavelet and no wavelet bases.

### Named results

- **The Curry–Schoenberg theorem** — on an extended partition with strictly increasing breakpoints and multiplicities `mᵢ ≤ n + 1`, the `n + 1 + ∑ mᵢ` B-splines of degree `n` form a basis of the spline space. This holds for the pieces ([`curry_schoenberg`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/CurrySchoenberg.html#TauCeti.curry_schoenberg)) and for functions on the interval ([`bSplineBasis`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/Basis.html#TauCeti.bSplineBasis)).
- **The Schoenberg–Whitney theorem** — at strictly increasing sites, the B-spline collocation matrix is invertible exactly when every diagonal value `N_{r,k}(τ_r)` is nonzero ([`det_bSpline_collocation_ne_zero_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/TotalPositivity.html#TauCeti.det_bSpline_collocation_ne_zero_iff)).
- **The error bounds of Hall and Meyer** — the complete cubic interpolant of a `C⁴` function with `|f⁽⁴⁾| ≤ L` has error at most `c_k L h^{4−k}` with `c = 5/384, 1/24, 3/8`, and the first two constants are optimal ([`completeSpline_error_le_hallMeyer`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/Cubic/HallMeyer/Basic.html#TauCeti.completeSpline_error_le_hallMeyer)). Stoer–Bulirsch's cruder bound with constant two is also stated ([`completeSpline_error_le_two`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/Cubic/HallMeyer/Basic.html#TauCeti.completeSpline_error_le_two)).
- **The `ℓ_τ` coefficient space as an approximation space** — for an unconditional basis of a Banach space with Temlyakov's `p`-property and `0 < τ < p`, the `ℓ_τ` quasi-norm of the coefficients is equivalent to the dyadic quasi-norm of `n`-term approximation of order `1/τ − 1/p` ([`exists_rpow_tsum_coord_le_and_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/Bases/ApproximationSpace.html#UnconditionalSchauderBasis.exists_rpow_tsum_coord_le_and_le)).
- **The characterization of scaling functions** — an integrable `φ` is the scaling function of an orthonormal multiresolution analysis exactly when its integer translates are orthonormal and it satisfies a refinement equation ([`exists_isOrthonormalMRA_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Wavelet/ScalingFunction.html#TauCeti.exists_isOrthonormalMRA_iff)).

### Notable definitions and infrastructure

- **Orthonormal multiresolution analyses** ([`IsOrthonormalMRA`](https://taucetiproject.org/docs/TauCeti/Analysis/Wavelet/Multiresolution.html#TauCeti.IsOrthonormalMRA)) of `L²(ℝ)` are built on the wavelet atoms and come with their refinement masks and orthogonality relations. The [scaling spaces](https://taucetiproject.org/docs/TauCeti/Analysis/Wavelet/ScalingFunction.html#TauCeti.scalingSpace) of a function let one build such an analysis from `φ` alone.
- **Refinable functions of a finite mask** ([`IsRefinable`](https://taucetiproject.org/docs/TauCeti/Analysis/Multiresolution/RefinableFunction.html#TauCeti.IsRefinable)) satisfy the [product formula](https://taucetiproject.org/docs/TauCeti/Analysis/Multiresolution/RefinableFunction.html#TauCeti.IsRefinable.fourier_eq_tprod_smul_integral) `φ̂ = ∏ₖ m(·/2ᵏ) ∫ φ`. Uniqueness, support bounds and Fourier decay, which §6 needs, all follow from it.
- **The `n`-term approximation scheme** ([`nTermScheme`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/ApproximationScheme/NTerm.html#TauCeti.nTermScheme)) puts `Σ_N` into the approximation-scheme framework of ApproximationSpaces.

### Roadmap coverage

- **Layers 1–4 are done.** The last two gaps closed in this window: the function form of Curry–Schoenberg (§3.2) and the constant-two bound (§4.3).
- **Layer 5** is partial. §§5.1–5.2 are done, together with the scaling-function characterization and the Haar analysis. The wavelet `ψ` appears only as an expression with bounded support and moments; nothing realises the orthonormality of its translates (§5.3) or the wavelet Hilbert bases (§5.4).
- **Layer 6** is partial. The support and vanishing moments of §6.2 are proved for any finite mask whose symbol is divisible by `(1 + z)^N`. The Haar function of §6.4 is done ([`ae_eq_indicator_Ico_of_integral_eq_one`](https://taucetiproject.org/docs/TauCeti/Analysis/Multiresolution/RefinableFunction.html#TauCeti.ae_eq_indicator_Ico_of_integral_eq_one)). For §6.3, the ingredients are proved separately: Cohen's estimate, the decay of refinable functions, and Hölder continuity from Fourier decay. They are not yet combined for Daubechies masks. The tree has no Daubechies mask, no existence result for one, no Daubechies scaling function and no uniqueness of the Haar mask.
- **Layer 7** is partial. §§7.1 and 7.3 are done: Temlyakov's property enters as a hypothesis, and thresholding is shown to be near-best together with the lower estimate. The characterization in §7.4 is done. Jackson's inequality appears in the dyadic form of the direct estimate. Bernstein's inequality on `Σ_N` is not stated in its own form, and neither is the interpolation description of `A^γ_q`.

## The frontier

- **Mother wavelet (§5.3)** — prove that the integer translates of `ψ` are an orthonormal basis of `V₁ ⊖ V₀`. The mask and its orthogonality relations are in place.
- **Wavelet bases (§5.4)** — the Hilbert bases `{ψ_{j,k}}` and the level-`j₀` bases. The density of the scaling spaces is already proved ([`tendsto_starProjection_scalingSpace`](https://taucetiproject.org/docs/TauCeti/Analysis/Wavelet/ScalingFunction.html#TauCeti.tendsto_starProjection_scalingSpace)), so what remains is §5.3 and the orthogonal decomposition.
- **Daubechies masks (§6.1)** — define the masks and prove they exist for every `N`. The spectral factorization needed is available as the [Fejér–Riesz theorem](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/FejerRiesz.html#TauCeti.existsUnique_polynomial_fejerRiesz). After that, §6.3 and the Haar mask of §6.4 mostly combine proved results.
- **Daubechies scaling function (§6.2)** — existence of an orthonormal refinable `φ` for a Daubechies mask, by Cohen's criterion. The support bound and `∫ φ = 1` for the function defined by the product are already proved.
- **Interpolation description (§7.4)** — identify `A^γ_q` with `(E, ℓ_τ(E))_{γ/α, q}` using ApproximationSpaces' representation theorem, and state Bernstein's inequality on `Σ_N` in the form of §7.2.
