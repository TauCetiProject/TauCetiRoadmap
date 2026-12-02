<!--tauceti-status:v1 {"roadmap":"DiracScatteringAndNonlinearFourierTransform","to_sha":"263327ec8a2b25d6e31c5ee570a0c0699ec05e3e","ts":"2026-12-01T22:14:25Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Cauchy formula, H2 logarithmic and maximal bounds, product law and weak convergence of 2.6; the outer-multiplier theorem of 2.8","state":"partial"},{"id":"Layer 3","remaining":"the packaged existsUnique_diracFundamentalSystem statement; the mathematics is proved for the fundamental matrix","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"Plancherel inequality and identity at infinity, outerness of a at infinity, boundary concatenation law, convergence of truncations (5.3-5.5)","state":"partial"},{"id":"Layer 6","remaining":"reproducing kernel of B(E), the Dirac chain, Weyl function, spectral measures, entropy and Szego (6.1-6.8)","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"trigonometric evaluation, resonance estimates and pointwise convergence (9.2-9.6)","state":"partial"}],"readme_sha":"0fe1b4d58b82237fc94cd891f04044ba2ffa31844f495db8f8adfa8cc62d7a53","roadmap":"DiracScatteringAndNonlinearFourierTransform","to_sha":"263327ec8a2b25d6e31c5ee570a0c0699ec05e3e"}-->
# Status: DiracScatteringAndNonlinearFourierTransform

This file documents the status of the DiracScatteringAndNonlinearFourierTransform roadmap up until `263327e` (2026-12-01T22:14:25Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 4 are done, and that includes the finite non-linear Plancherel identity, the roadmap's first main theorem. Layer 3 is done in substance. Layer 2 is complete through bounded holomorphic functions but partial on Hardy spaces, and Layer 5 has the scattering limit and the transform but not the Plancherel identity at infinity. Layers 6 and 9 have only their first sections started, and Layers 7 and 8 have not begun.

### Named results

- **The finite non-linear Plancherel identity**: for `q` square-integrable on `[0, t]`, `∫_ℝ log|a(t, x)| dx = (π/2) ∫₀ᵗ |q|²`, with the corrected constant `π/2` ([`integral_log_norm_diracScatteringA`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/DiracSystem/Scattering/Plancherel.html#TauCeti.integral_log_norm_diracScatteringA)). Equivalently, `∫ −log(1 − |b/a|²) dx = π ∫₀ᵗ |q|²`. In addition, `a(t, ·)` is the normalised outer function of its boundary log-modulus ([`eqOn_diracScatteringA_upperHalfPlaneOuterNormalized`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/DiracSystem/Scattering/Outer.html#TauCeti.eqOn_diracScatteringA_upperHalfPlaneOuterNormalized)).
- **Fatou's theorem for the half-plane**: at almost every point, the Poisson integral of a Poisson-finite measure converges nontangentially to the density of the measure's absolutely continuous part ([`ae_tendsto_nontangentialFilter_upperHalfPlanePoissonIntegral`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Nontangential/Fatou/Measure.html#TauCeti.ae_tendsto_nontangentialFilter_upperHalfPlanePoissonIntegral)).
- **Boundary values of bounded holomorphic functions**: a bounded holomorphic `F` on `ℂ₊` is the Poisson integral of its boundary function `F*` ([`eq_upperHalfPlanePoissonIntegralFun_upperHalfPlaneBoundaryFun`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Poisson/Boundary/Function.html#TauCeti.eq_upperHalfPlanePoissonIntegralFun_upperHalfPlaneBoundaryFun)). Moreover, `log|F*|` lies in `L¹(Π)` and bounds `log|F|` through its Poisson integral ([`log_norm_le_re_upperHalfPlanePoissonIntegralFun`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Poisson/Boundary/LogBound.html#TauCeti.log_norm_le_re_upperHalfPlanePoissonIntegralFun)).
- **The Hermite–Biehler property of the Dirac system**: for `t > 0`, both `E(t, ·)` and `Ẽ(t, ·)` satisfy `|H#| < |H|` on `ℂ₊` ([`isHermiteBiehler_diracFundamentalMatrix`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/DiracSystem/ZeroFree.html#TauCeti.isHermiteBiehler_diracFundamentalMatrix)). The proof goes through the Christoffel–Darboux identity ([`diracFundamentalMatrix_christoffelDarboux`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/DiracSystem/ChristoffelDarboux.html#TauCeti.diracFundamentalMatrix_christoffelDarboux)).
- **The half-plane inequality**: `|a(t, z)|² − |b(t, z)|² ≥ 1` on the closed upper half-plane, with equality on `ℝ`, so `a` has no zeros there and `|b/a| < 1` ([`one_le_norm_diracScatteringA_sq_sub_norm_diracScatteringB_sq`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/DiracSystem/Scattering/Bound.html#TauCeti.one_le_norm_diracScatteringA_sq_sub_norm_diracScatteringB_sq)).

### Notable definitions and infrastructure

- **The scattering matrix**: `G_q(t, z)` is the propagator of the phased off-diagonal coefficient ([`diracScatteringMatrix`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/DiracSystem/Scattering.html#TauCeti.diracScatteringMatrix)), and `a` and `b` are its bottom row. Its transformation rules and the Riccati representation make the passage to `t = ∞` possible.
- **The non-linear Fourier transform**: `q⌃(z) = ∫₀^∞ q(s) e^{2isz} a(s, z)^{−2} ds` ([`diracScatteringRhoLimit`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/DiracSystem/Scattering/Reflection/Limit.html#TauCeti.diracScatteringRhoLimit)). It is the locally uniform limit of `b(t, ·)/a(t, ·)` on `ℂ₊`, with an explicit tail bound.
- **Outer functions**: `O_h = exp S[h]`, together with its version normalised at infinity ([`upperHalfPlaneOuter`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Outer/Basic.html#TauCeti.upperHalfPlaneOuter)). These are holomorphic, zero-free, multiplicative and unique up to a unimodular constant, and they carry the outerness statements of §4.4 and §5.4.

### Roadmap coverage

**Done.**
- **Layer 1**, including the parameter derivative, holomorphy into `C(J, E →L E)`, and the ball-local nonlinear theorem.
- **Layer 4**: §4.1–§4.5, from the scattering matrix through the Dyson bounds and decay, the half-plane inequality, outerness with the finite Plancherel identity, and the Riccati representation.

**Done in substance.**
- **Layer 3**: every listed property of `M`, `E` and `Ẽ` is proved for the fundamental matrix. The packaged `DiracFundamentalSystem` existence-and-uniqueness statement is absent.

**Partial.**
- **Layer 2**: §2.1–§2.5 are done. For §2.6, the Hardy norm, the point bound, bounded multipliers, `H²(ℂ₋)` and boundary convergence of slices are in place. §2.7 is nearly complete, including the Paley–Wiener theorem. §2.8 has everything except the outer-multiplier theorem.
- **Layer 5**: §5.1's limits of `a` and `ρ` with their bounds, `q⌃`, nonzero boundary values of `a(∞, ·)` and the first-order approximation are proved. The Plancherel inequality and identity at infinity, outerness of `a(∞, ·)`, the boundary concatenation law and convergence of truncations are not.
- **Layer 6**: only the definition of `B(E)` with its norm ([`MemDeBranges`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/DeBranges/Basic.html#TauCeti.MemDeBranges)).
- **Layer 9**: only the subinterval formulas of §9.1.

**Untouched.**
- **Layers 7 and 8.**

## The frontier

- **The Plancherel identity at infinity (§5.3–§5.4)**: prove the boundary values of `b(∞, ·)`, then the inequality `∫ log|a(∞, x)| dx ≤ (π/2)‖q‖²`, then equality with `∫ −log(1 − |q⌃*|²) = π‖q‖²` and outerness of `a(∞, ·)`. Fatou's theorem, the positive harmonic representation and the boundary values of `1/a(∞, ·)` are already available.
- **Convergence of truncations (§5.5)**: the bound `‖q⌃* − (q_T)⌃*‖² ≤ 4π‖q‖²_{L²(T,∞)}` and the summary statement `exists_nonlinearFourier_plancherel`. This waits on §5.3–§5.4.
- **The rest of the Hardy-space theory (§2.6, §2.8)**: the Cauchy formula, the logarithmic bound for `H²`, the maximal bound, the general product law and weak convergence, then the outer-multiplier theorem. The kernel of the de Branges spaces (§6.1) is routed through the Cauchy formula.
- **de Branges spaces and the Weyl function (Layer 6)**: the reproducing kernel of `B(E)`, the isometric chain of the Dirac system, the Weyl function and spectral measures. Layer 3's kernel identity supplies the Dirac-side input.
- **Pointwise convergence (Layer 9)**: §9.2–§9.6 depend on the resonance and universality machinery of Layers 7–8, none of which exists yet.
