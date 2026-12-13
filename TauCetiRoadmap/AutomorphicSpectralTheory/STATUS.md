<!--tauceti-status:v1 {"roadmap":"AutomorphicSpectralTheory","to_sha":"73bedd1e65d124ebe1d7c604c8c39b36bbcce7d1","ts":"2026-12-12T21:15:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"direct integrals, spectral realizations, vector-valued analysis, W asymptotics and symmetry, Whittaker–Bessel, cycle integral, V_s, cycle covers, representation foundations","state":"partial"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"}],"readme_sha":"5992af12ee972012c21441dab0d86a1b003ea32e4b08d549b9eacfc0765294a6","roadmap":"AutomorphicSpectralTheory","to_sha":"73bedd1e65d124ebe1d7c604c8c39b36bbcce7d1"}-->
# Status: AutomorphicSpectralTheory

This file documents the status of the AutomorphicSpectralTheory roadmap up until `73bedd1` (2026-12-12T21:15:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All of the work on record is in Layer 0. The Herglotz representation, the Hilbert–Schmidt kernel and trace sections, the modified Bessel function `I_ν`, and the whole block on Legendre functions of the second kind and point-pair invariants (§§0.35–0.38) are proved there. The Whittaker functions are half done, and the direct integrals, spectral realizations and vector-valued analysis have not begun. The supplied material does not let me assess Layers 1–7.

### Named results

- **The Herglotz representation theorem**: a holomorphic function on the upper half-plane with nonnegative imaginary part is uniquely `a + bz + ∫ ((t − z)⁻¹ − t/(1 + t²)) dν(t)`, with `b ≥ 0` and `ν` of finite weighted mass ([`existsUnique_eq_subtractedResolventKernel_add`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pick/Herglotz/Basic.html#TauCeti.existsUnique_eq_subtractedResolventKernel_add)).
- **The diagonal trace formula**: for `L²` kernels, `tr(T_{K₁}T_{K₂}) = ∫ K₁(x,y) K₂(y,x)`, which becomes an integral over the diagonal once representatives are fixed ([`trace_integralOperatorL2_comp_eq_integral_diag`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/Integral/Trace.html#TauCeti.trace_integralOperatorL2_comp_eq_integral_diag)).
- **The point-pair invariant is a Laplace eigenfunction**: off the diagonal, the Gross–Zagier kernel `g_s(z, w) = −2 Q_{s−1}(cosh d(z, w))` satisfies `Δ g_s = s(1 − s) g_s` in each variable for `Re s > 0` ([`hyperbolicLaplacian_pointPairInvariant_left`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Laplacian/PointPair.html#TauCeti.UpperHalfPlane.hyperbolicLaplacian_pointPairInvariant_left)).
- **The constant term of `Q_ν` at `t = 1`**: `Q_ν(t) = ½ log((t + 1)/(t − 1)) − (ψ(ν + 1) − ψ(1)) + o(1)` for `Re ν > −1`, which is more than the roadmap's "`s` near 1" ([`tendsto_legendreQ_sub_half_log_div_nhdsGT_one`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Legendre/SecondKind.html#Complex.tendsto_legendreQ_sub_half_log_div_nhdsGT_one)).
- **Whittaker's equation**: both `M_{κ,μ}` and `W_{κ,μ}` satisfy `w'' + (−1/4 + κ/z + (1/4 − μ²)/z²) w = 0` on the slit plane for all complex parameters ([`whittakerM_ode`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Whittaker/M.html#Complex.whittakerM_ode), [`whittakerW_ode`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Whittaker/W.html#Complex.whittakerW_ode)).

### Notable definitions and infrastructure

- **The Legendre function of the second kind** ([`legendreQ`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Legendre/SecondKind.html#Complex.legendreQ)) is defined by Heine's integral for `Re ν > −1`. It is identified with its [hypergeometric form](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Legendre/SecondKind.html#Complex.legendreQ_eq_regularizedGaussHGFun) and has its decay `O(t^{−(Re ν + 1)})` at infinity. It supplies the radial profile of the point-pair invariant.
- **Whittaker's `W`** ([`whittakerW`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Whittaker/W.html#Complex.whittakerW)) is defined through Tricomi's `U`, not through the roadmap's tail integral. It is holomorphic on the slit plane and entire in its parameters, and so needs no separate continuation.
- **The `L²` integral operator** ([`integralOperatorL2`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/Integral/L2.html#TauCeti.integralOperatorL2)) has the conjugate-transpose adjoint and lies in the Hilbert–Schmidt ideal. These properties give the trace-class products that the Layer 6 trace distributions need.

### Roadmap coverage

Layer 0 is partial. Done: §0.5 (Herglotz), §§0.8–0.10 (kernels, traces and their examples) and §0.25. For §0.25, [`I_ν`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/I.html#Real.besselI) has its series, equation, [recurrence](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/I.html#Real.besselI_sub_besselI), [integer-order symmetry](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/ComplexI.html#Complex.besselI_neg_int) and half-order value. Also done: §§0.35–0.38, covering `Q_{s−1}`, both its asymptotics, and the point-pair invariant with its invariance, symmetry, value at `s = 1` and eigen-equation. Partial:

- §§0.26 and 0.28: `M` is complete near zero, and `W` has its equation. Neither the decaying normalization, nor the order symmetry, nor the large-argument asymptotics are in the tree.
- §0.29: the sine-power integral is proved only for natural exponents.

I found nothing in the tree index for the direct integrals (§§0.1–0.4), the spectral realizations (§§0.6–0.7), the Whittaker–Bessel comparison (§0.27), the cycle integral (§§0.30–0.34), the archimedean integral `V_s` (§§0.39–0.45), the spectral cover (§§0.19–0.24) or most of the representation foundations (§§0.46–0.51). The vector-valued analysis of §§0.11–0.18 is also absent, apart from scalar Phragmén–Lindelöf results. Layers 1–7 are unassessed. The weight-zero hyperbolic Laplacian of §1.16 [exists](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Laplacian/Basic.html#TauCeti.UpperHalfPlane.hyperbolicLaplacian), but I did not check the rest of those layers.

## The frontier

- **The Whittaker function `W` (§§0.26, 0.28)**: still needed are the decaying normalization `W ~ y^κ e^{−y/2}`, the order symmetry `W_{κ,−μ} = W_{κ,μ}`, agreement with the tail integral, and the large-argument asymptotics of `M`. Tricomi's `U` is in place to carry them.
- **The Whittaker–Bessel comparison (§0.27)**: express `I_ν` through `M_{0,ν}` and `K_ν` through `W_{0,ν}`. Both sides now exist, so this is direct.
- **The sine-power integral (§0.29)**: extend the natural-exponent moments to `sin^{ν−1}θ` with `Re ν > 0`. Together with §0.27, this opens the Whittaker cycle integral (§§0.30–0.34).
- **The archimedean integral `V_s(t)` (§§0.39–0.45)**: nothing is in the tree yet. Its `K`-Bessel form waits on `W`.
- **Self-adjoint spectral realizations and direct integrals (§§0.1–0.4, 0.6–0.7)**: the Herglotz input is ready. The measurable Hilbert fields and the UO-A01–UO-A02 domain theorem are still missing.
