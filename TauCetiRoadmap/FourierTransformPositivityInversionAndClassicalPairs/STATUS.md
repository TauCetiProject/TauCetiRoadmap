<!--tauceti-status:v1 {"roadmap":"FourierTransformPositivityInversionAndClassicalPairs","to_sha":"c7483bbfab1e53caab482e0efec3939a7ed90ee5","ts":"2026-12-26T12:17:55Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Bochner–Riesz transform for ξ ≠ 0 and the ball; n-dimensional exponential, Poisson kernel and semigroup law; triangle in TauCeti form; ratio pair","state":"partial"},{"id":"Layer 3","remaining":"3.2: the equality case of Heisenberg's inequality (modulated Gaussians)","state":"partial"},{"id":"Layer 4","state":"done"}],"readme_sha":"d9c6afc8640bbf56a10fc5f4e3e6c4020182b53a855cc1e40774ef70ee62a45a","roadmap":"FourierTransformPositivityInversionAndClassicalPairs","to_sha":"c7483bbfab1e53caab482e0efec3939a7ed90ee5"}-->
# Status: FourierTransformPositivityInversionAndClassicalPairs

This file documents the status of the FourierTransformPositivityInversionAndClassicalPairs roadmap up until `c7483bb` (2026-12-26T12:17:55Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (the transform on `L¹`) and Layer 4 (periodization under decay) are done. Layer 3 lacks only the equality case of Heisenberg's inequality. Layer 2, the classical pairs, is the main open part: so far it has only the Bochner–Riesz functions with their integral and their transform at the origin.

### Named results

- **Nonnegative transforms are integrable** — if `f` is integrable, continuous at `0` and `𝓕 f ≥ 0`, then `𝓕 f` is integrable with `∫ 𝓕 f = f(0)` ([`integrable_fourier_of_nonneg`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/PositiveTransform.html#TauCeti.integrable_fourier_of_nonneg), [`Integrable.integral_fourier_of_nonneg`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/PositiveTransform.html#MeasureTheory.Integrable.integral_fourier_of_nonneg)), and inversion then holds at every point where `f` is continuous ([`Integrable.fourierInv_fourier_eq_of_nonneg`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/PositiveTransform.html#MeasureTheory.Integrable.fourierInv_fourier_eq_of_nonneg)).
- **Periodization under decay** — for continuous Banach-valued `f` with `‖f(x)‖ ≤ C(1 + ‖x‖)^{−n−δ}` and any discrete subgroup `L`, the series `Σ_ℓ f(v + ℓ)` converges absolutely and is continuous in `v` ([`ZLattice.summable_and_continuous_periodization`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ZLattice/Periodization.html#ZLattice.summable_and_continuous_periodization)). These are the hypotheses the lattice Poisson formula needs.
- **Heisenberg's uncertainty inequality** — for a Hilbert-valued Schwartz function in dimension `n ≥ 1` and any centres `y`, `z`, `(∫ ‖f‖²)² ≤ (4π/n)² (∫ ‖x − y‖² ‖f‖²)(∫ ‖ξ − z‖² ‖𝓕 f‖²)` ([`SchwartzMap.sq_integral_norm_sq_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Heisenberg.html#SchwartzMap.sq_integral_norm_sq_le)).
- **`f` and `𝓕 f` are not both compactly supported** — on a space of positive dimension, an integrable function whose transform also has compact support vanishes almost everywhere ([`ae_eq_zero_of_hasCompactSupport_fourier`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/CompactSupport.html#TauCeti.ae_eq_zero_of_hasCompactSupport_fourier)). It is proved through the entire extension of the transform ([`exists_differentiable_fourier_of_hasCompactSupport`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/CompactSupport.html#TauCeti.exists_differentiable_fourier_of_hasCompactSupport)).
- **`L²` convergence of truncations** — for `f ∈ L²`, the Fourier integrals of the ball truncations and of the Abel-damped functions `e^{−ε‖x‖} f` converge in `L²` to the `L²` transform ([`MemLp.tendsto_eLpNorm_fourier_indicator_ball_sub`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/LpSpace/Truncation.html#MeasureTheory.MemLp.tendsto_eLpNorm_fourier_indicator_ball_sub), [`MemLp.tendsto_eLpNorm_fourier_exp_neg_mul_norm_sub`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/LpSpace/Truncation.html#MeasureTheory.MemLp.tendsto_eLpNorm_fourier_exp_neg_mul_norm_sub)).

### Notable definitions and infrastructure

- **The operator `L¹ → C₀`** ([`fourierL1ToC0`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/ZeroAtInfty.html#TauCeti.fourierL1ToC0)): the Riemann–Lebesgue lemma as a continuous linear map, of [norm exactly one](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/ZeroAtInfty.html#TauCeti.norm_fourierL1ToC0). It gives the uniform continuity of `𝓕 f` and `𝓕⁻ f`.
- **The Bochner–Riesz functions** ([`bochnerRiesz`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BochnerRiesz.html#TauCeti.bochnerRiesz)): `(1 − ‖x‖²)₊^a` for complex `a`. For `Re a > −1` they are integrable, with integral `π^{n/2} Γ(a + 1)/Γ(n/2 + a + 1)` ([`fourier_bochnerRiesz_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BochnerRiesz.html#TauCeti.fourier_bochnerRiesz_zero)). This is the starting point for the Bessel formula of 2.1.
- **Gaussian damping** ([`tendsto_fourierInv_fourier_mul_gaussian`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gaussian/FourierTransform.html#TauCeti.tendsto_fourierInv_fourier_mul_gaussian)): the inverse transform of `𝓕 f · e^{−‖w‖²/c}` recovers `f` at its continuity points as `c → ∞`. It drives the nonnegative-transform theorem and Tau Ceti's Bochner development.

### Roadmap coverage

Layers 1 and 4 are done. Sections 1.1, 1.2 and 4.1 are proved, and 1.3 and 4.2 are consumed from other roadmaps. Layer 3 is partial. Sections 3.1 and 3.3 are done, and so is the inequality of 3.2 with arbitrary centres. Earlier reports listed 3.1 and 3.2 as absent, but the index holds both. Only the equality case of Heisenberg's inequality is missing. Layer 2 is partial.
- **2.1:** integrability and the value at `0` are proved; the transform for `ξ ≠ 0`, and with it the ball, is not.
- **2.2:** in one dimension the index has the transform of the upper-half-plane Poisson kernel ([`fourier_upperHalfPlanePoissonKernel_mul_I`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Poisson/Fourier.html#TauCeti.fourier_upperHalfPlanePoissonKernel_mul_I)) and of `e^{−a|x|}`. The `n`-dimensional exponential, the kernel `poissonKernel` and its semigroup law are absent.
- **2.3:** the triangle exists only as a scaled lemma in the Tauberian development ([`HigherPoleTauberian.fourier_triangle`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/HigherPole/SquaredSinc.html#TauCeti.HigherPoleTauberian.fourier_triangle)).
- **2.4:** neither the ratio pair nor the self-duality of `sech(πx)` was found.

## The frontier

- **The Bochner–Riesz transform (2.1)**: prove `𝓕 m_a(ξ) = Γ(a + 1) π^{−a} J_{n/2+a}(2π‖ξ‖) ‖ξ‖^{−n/2−a}` for `ξ ≠ 0`, through the radial formula and Sonine's first finite integral from SpecialFunctionsBessel §11.1. The ball is then the case `a = 0`.
- **The triangle (2.3)**: state `𝓕(max(1 − |x|, 0)) = sinc(πξ)²` in the `TauCeti` namespace, either by the README's convolution of two indicators or by specializing the existing Tauberian lemma at `λ = 1/2`.
- **The equality case of Heisenberg's inequality (3.2)**: show that equality holds exactly for modulated Gaussians `A e^{2πi⟨x, z⟩} e^{−B‖x − y‖²}`. The hard half is solving `∇f = −2Bxf` along rays.
- **The exponential, the Poisson kernel and the semigroup law (2.2)**: in dimension `n`, by subordination to Gaussians. This needs the subordination identity from SpecialFunctionsBessel §5.1 and RealVariableHarmonicAnalysis's `poissonKernel` as the definition.
- **The ratio pair (2.4)**: the transform of `sin(πa)/(2(cosh πx + cos πa))` for `|a| < 1`, by the residue theorem on the rectangles of AnalyticNumberTheoryPartIII §8.1.
