<!--tauceti-status:v1 {"roadmap":"AutomorphicSpectralTheory","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"direct integrals, spectral realizations, vector-valued analysis, W asymptotics, Whittaker–Bessel, cycle integral, V_s, cycle covers, representation foundations","state":"partial"},{"id":"Layer 1","remaining":"normalized induction and all adelic Eisenstein theory; modular §1.16a realization, E_N eigen-equation, the weight-zero Poincaré family","state":"partial"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","remaining":"parabolic kernels of §6.4, then truncated kernels, Paley–Wiener, (G,M)-families, orbital integrals and the trace formulas","state":"partial"},{"id":"Layer 7","state":"unassessed"}],"readme_sha":"a1235dea20194bfea88b1a54fddbf36037f9adcdf9afeecd9b9a91c13ef280bd","roadmap":"AutomorphicSpectralTheory","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: AutomorphicSpectralTheory

This file documents the status of the AutomorphicSpectralTheory roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap's analytic foundations in Layer 0 are partly built: the Herglotz theorem, Hilbert–Schmidt kernels and traces, and the whole Legendre and point-pair block are done. Two other layers have their first pieces, the modular branch of Layer 1 and the automorphic convolution kernel of Layer 6. Direct integrals, Eisenstein continuation, truncation and the spectral decomposition itself have not begun.

### Named results

- **The Herglotz representation theorem**: a holomorphic function on the upper half-plane with nonnegative imaginary part is uniquely `a + bz + ∫ ((t − z)⁻¹ − t/(1 + t²)) dν(t)`, with `b ≥ 0` and `ν` of finite weighted mass ([`existsUnique_eq_subtractedResolventKernel_add`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pick/Herglotz/Basic.html#TauCeti.existsUnique_eq_subtractedResolventKernel_add)).
- **The diagonal trace formula**: for `L²` kernels, `tr(T_{K₁}T_{K₂}) = ∫ K₁(x,y) K₂(y,x)`, which becomes an integral over the diagonal once representatives are fixed ([`trace_integralOperatorL2_comp_eq_integral_diag`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/Integral/Trace.html#TauCeti.trace_integralOperatorL2_comp_eq_integral_diag)).
- **The automorphic kernel represents right convolution**: for a discrete subgroup `Γ` and compactly supported continuous `f`, right convolution on `Γ\G` is integration against `K_f(x, y) = Σ_γ f(x⁻¹γy)`. The same holds on the norm-one adelic quotient of an affine group of finite type over a number field ([`integral_mul_eq_integral_automorphicKernel`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Automorphic/Kernel.html#Subgroup.integral_mul_eq_integral_automorphicKernel), [adelic form](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/AdelicPoints/AutomorphicKernel.html#TauCeti.AdelicPoints.integral_mul_eq_integral_automorphicKernel)).
- **The point-pair invariant is a Laplace eigenfunction**: off the diagonal, the Gross–Zagier kernel `g_s(z, w) = −2 Q_{s−1}(cosh d(z, w))` satisfies `Δ g_s = s(1 − s) g_s` in each variable for `Re s > 0` ([`hyperbolicLaplacian_pointPairInvariant_left`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Laplacian/PointPair.html#TauCeti.UpperHalfPlane.hyperbolicLaplacian_pointPairInvariant_left)).
- **The residue of the level-`N` Eisenstein series**: `(s − 1) E_N(z, s) → 3/(π [SL₂(ℤ) : Γ₀(N)])` as `s → 1⁺`, for every `z` ([`tendsto_sub_one_mul_realAnalyticEisenstein`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/EisensteinSeries/RealAnalytic.html#TauCeti.EisensteinSeries.tendsto_sub_one_mul_realAnalyticEisenstein)). This is a one-sided limit of the convergent series, not a statement about its continuation.

### Notable definitions and infrastructure

- **The Legendre function of the second kind** ([`legendreQ`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Legendre/SecondKind.html#Complex.legendreQ)) is defined by Heine's integral for `Re ν > −1`. It has its hypergeometric form, Legendre's equation and both endpoint asymptotics, including the [constant term at `t = 1`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Legendre/SecondKind.html#Complex.tendsto_legendreQ_sub_half_log_div_nhdsGT_one). It supplies the radial profile of the Green kernel.
- **Whittaker's `M` and `W`** ([`whittakerM`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Whittaker/M.html#Complex.whittakerM), [`whittakerW`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Whittaker/W.html#Complex.whittakerW)) both satisfy Whittaker's equation for all complex parameters. `W` comes from Tricomi's `U`, so it needs no separate continuation.
- **Periodization to `Γ\ℍ`** ([`periodize`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/ModularForms/CongruenceSubgroups/Periodization.html#Subgroup.periodize)) commutes with the hyperbolic Laplacian, which is [nonnegative](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/ModularForms/CongruenceSubgroups/Periodization.html#Subgroup.re_integral_periodize_hyperbolicLaplacian_mul_conj_self_nonneg) and symmetric on periodized test functions. This is the starting point of the self-adjoint modular Laplacian of §1.16a.

### Roadmap coverage

**Layer 0** is partial. Done: §0.5, §§0.8–0.10, §0.25 and §§0.35–0.38. Whittaker `M` and `W` (§§0.26, 0.28) have their equations but not the decaying normalization, order symmetry or large-argument asymptotics. The sine-power integral (§0.29) is proved only for natural exponents. I found nothing for the direct integrals, spectral realizations, vector-valued analysis and analytic Fredholm theory (§§0.1–0.4, 0.6–0.7, 0.11–0.18). The same holds for the cycle covers, the Whittaker–Bessel comparison, the cycle integral, `V_s` and the representation foundations.

**Layer 1** is partial, in the modular branch only. §1.16 is essentially in place: the [Kloosterman sum](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/Basic.html#TauCeti.kloostermanSum) exists in a general character form over finite rings, with its symmetry and reality. The weight-`k` Laplacian [commutes with the slash action](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Laplacian/Basic.html#TauCeti.UpperHalfPlane.weightLaplacian_slash) and satisfies the [power law](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Laplacian/Basic.html#TauCeti.UpperHalfPlane.weightLaplacian_im_cpow). In §1.23, `E_N` has its [definition](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/EisensteinSeries/RealAnalytic.html#TauCeti.EisensteinSeries.realAnalyticEisenstein), `Γ₀(N)`-invariance and residue. Its coprime-pair form and eigen-equation are not in the tree. I found no normalized induction or adelic Eisenstein series.

**Layer 6** is partial. §6.4 has its `operator` and `adjoint` statements but not the parabolic kernels `K_{P,f}`. I found nothing for Paley–Wiener theory on groups, `(G,M)`-families or orbital integrals.

**Layers 2–5 and 7** are unassessed. Searches for their headline objects found nothing: intertwining operators, the level-`N` Green sum, Arthur truncation, Maass–Selberg relations, Franke's theorem and base change. Those searches do not cover their many smaller sections.

## The frontier

- **Parabolic kernels (§6.4)**: define `K_{P,f}` by the unipotent integral and the rational Levi sum. This is the last part of §6.4 and the input to the coarse truncated kernel of §6.5.
- **Level-`N` Eisenstein series (§1.23)**: still needed are the coprime-pair expression, agreement with the level-one series and the eigen-equation `Δ_GZ E_N = s(s − 1) E_N`. The residue is already in place.
- **The level-`N` Green sum (§2.25)**: the convergent sum of `−2Q_{s−1}` over `Γ₀(N)`. It needs only Layers 0–1, and its point-pair invariant and periodization machinery are ready.
- **The Whittaker function `W` (§§0.26–0.28)**: the decaying normalization `W ~ y^κ e^{−y/2}`, the order symmetry, the large-argument asymptotics of `M`, and the comparisons with `I_ν` and `K_ν`.
- **Self-adjoint realizations and direct integrals (§§0.1–0.4, 0.6–0.7)**: the Herglotz input is ready. The measurable Hilbert fields and the domain theorem are still missing.
