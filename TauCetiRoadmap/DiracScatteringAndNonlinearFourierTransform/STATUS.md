<!--tauceti-status:v1 {"roadmap":"DiracScatteringAndNonlinearFourierTransform","to_sha":"c3634970602cfda496efbee292a0eebe0784534c","ts":"2026-12-15T19:26:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"H2 logarithmic and maximal bounds, product law and weak convergence of 2.6; the outer-multiplier theorem of 2.8","state":"partial"},{"id":"Layer 3","remaining":"the packaged existsUnique_diracFundamentalSystem statement; the mathematics is proved for the fundamental matrix","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"convergence of truncations and exists_nonlinearFourier_plancherel (5.5); q^ determines a(inf), b(inf) and vanishes only for q = 0 (5.4)","state":"partial"},{"id":"Layer 6","remaining":"de Branges kernel, Dirac chain and isometric embedding (6.1-6.3, 6.6); weak convergence of truncated spectral measures; entropy and Szego (6.7-6.8)","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"trigonometric evaluation, resonance estimates and pointwise convergence (9.2-9.6)","state":"partial"}],"readme_sha":"0fe1b4d58b82237fc94cd891f04044ba2ffa31844f495db8f8adfa8cc62d7a53","roadmap":"DiracScatteringAndNonlinearFourierTransform","to_sha":"c3634970602cfda496efbee292a0eebe0784534c"}-->
# Status: DiracScatteringAndNonlinearFourierTransform

This file documents the status of the DiracScatteringAndNonlinearFourierTransform roadmap up until `c363497` (2026-12-15T19:26:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 4 are done. Layer 3 is done in substance. Layer 5 now has the non-linear Plancherel identity at infinity and the outerness of `a(∞, ·)`, but convergence of truncations has not started. Layer 6 has the Weyl function and spectral measures but almost none of the de Branges space theory. Layers 2 and 9 are partial, and Layers 7 and 8 have not begun.

### Named results

- **The non-linear Plancherel identity at infinity**: for `q` square-integrable on `[0, ∞)`, `∫_ℝ log|a(∞, x)| dx = (π/2)‖q‖²` ([`integral_log_norm_diracScatteringABoundary`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/DiracSystem/Scattering/Plancherel/Equality.html#TauCeti.integral_log_norm_diracScatteringABoundary)). Equivalently, `∫ −log(1 − |q⌃*|²) dx = π‖q‖²` ([`integral_neg_log_one_sub_norm_diracNonlinearFourierBoundary_sq`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/DiracSystem/Scattering/Plancherel/Equality.html#TauCeti.integral_neg_log_one_sub_norm_diracNonlinearFourierBoundary_sq)). The finite-interval version is [`integral_log_norm_diracScatteringA`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/DiracSystem/Scattering/Plancherel.html#TauCeti.integral_log_norm_diracScatteringA).
- **Outerness of the transmission coefficient**: `log|a(∞, ·)|` has no singular part, so `a(∞, ·)` equals the outer function of its boundary log-modulus normalised at `i∞` ([`eqOn_diracScatteringALimit_upperHalfPlaneOuterNormalized`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/DiracSystem/Scattering/Plancherel/Equality.html#TauCeti.eqOn_diracScatteringALimit_upperHalfPlaneOuterNormalized)). On the boundary, `|a(∞, x)|²(1 − |q⌃*(x)|²) = 1` almost everywhere.
- **The limit-point property of the Dirac system**: in the upper half-plane the nested Weyl discs meet in the single point `m(z)` ([`iInter₂_diracWeylDisc_eq_singleton`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/DiracSystem/WeylFunction.html#TauCeti.iInter₂_diracWeylDisc_eq_singleton)), and `m(z)` is the only `w` for which `Φ + wΘ` is square-integrable.
- **Spectral measures and their densities**: every potential has unique Neumann and Dirichlet spectral measures representing `Im m` and `Im(−1/m)`, and their densities satisfy `w w̃ ≤ 1` almost everywhere ([`ae_rnDeriv_diracSpectralMeasure_mul_rnDeriv_diracDirichletSpectralMeasure_le_one`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/DiracSystem/WeylFunction/SpectralMeasure/Density.html#TauCeti.ae_rnDeriv_diracSpectralMeasure_mul_rnDeriv_diracDirichletSpectralMeasure_le_one)). For a potential supported in `[0, T]`, the Neumann measure is `dx/|E(T, x)|²`.
- **Fatou's theorem for the half-plane**: at almost every point, the Poisson integral of a Poisson-finite measure converges nontangentially to the density of the measure's absolutely continuous part ([`ae_tendsto_nontangentialFilter_upperHalfPlanePoissonIntegral`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Nontangential/Fatou/Measure.html#TauCeti.ae_tendsto_nontangentialFilter_upperHalfPlanePoissonIntegral)).

### Notable definitions and infrastructure

- **The non-linear Fourier transform and its boundary function**: `q⌃ = ρ(∞, ·)` on `ℂ₊` ([`diracScatteringRhoLimit`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/DiracSystem/Scattering/Reflection/Limit.html#TauCeti.diracScatteringRhoLimit)) is the Poisson integral of its nontangential boundary values `q⌃*` ([`diracNonlinearFourierBoundary`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/DiracSystem/Scattering/NonlinearFourier/Basic.html#TauCeti.diracNonlinearFourierBoundary)). Both the boundary concatenation law and the Plancherel identity are stated through `q⌃*`.
- **Spectral measure of a family** ([`IsSpectralMeasureOf`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Poisson/SpectralMeasure.html#TauCeti.IsSpectralMeasureOf)): it identifies the measure whose Poisson integral represents the limiting imaginary part of a family of approximants, and it comes with general existence and uniqueness theorems.
- **Outer functions** `O_h = exp S[h]` ([`upperHalfPlaneOuter`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Outer/Basic.html#TauCeti.upperHalfPlaneOuter)), with their uniqueness and boundedness theorems. They carry the outerness statements of §4.4 and §5.4.

### Roadmap coverage

**Layers 1 and 4** are done. **Layer 3** is done in substance: every listed property of `M`, `E` and `Ẽ` is proved, but the packaged `existsUnique_diracFundamentalSystem` statement does not exist. **Layer 5** is partial:

- §5.1, §5.2, §5.3 and §5.6 are done. §5.3 includes the boundary concatenation law ([`ae_diracNonlinearFourierBoundary_eq_add_div`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/DiracSystem/Scattering/Concatenation/Boundary.html#TauCeti.ae_diracNonlinearFourierBoundary_eq_add_div)).
- §5.4 has the identity, `|q⌃*| < 1`, outerness and positivity on the imaginary axis for real `q`. It lacks only the statements that `q⌃` determines `a(∞, ·)` and `b(∞, ·)` and vanishes only for `q = 0`.
- §5.5 has not started.

**Layer 2** is partial. §2.1–§2.5 are done. §2.6 has the boundary theory of `H^p` for `1 < p < ∞`, the Cauchy formula and the point bound, but not the logarithmic bound, the maximal bound, the product law or weak convergence. §2.8 lacks only the outer-multiplier theorem.

**Layer 6** is partial. §6.4 is done. §6.5 is done except for the weak convergence of truncated spectral measures. Of §6.1–§6.3 and §6.6–§6.8, only the definition of `B(E)` and its norm exist.

**Layer 9** has §9.1 and nothing beyond it. **Layers 7 and 8** are untouched.

## The frontier

- **Convergence of truncations (§5.5)**: the bound `‖q⌃* − (q_T)⌃*‖² ≤ 4π‖q‖²_{L²(T,∞)}`, `L¹` convergence of `log|a(T, ·)|`, and `exists_nonlinearFourier_plancherel`. Its prerequisites, the boundary concatenation law and the Plancherel identity at infinity, are now in place.
- **Uniqueness corollaries of §5.4**: that `q⌃` determines `a(∞, ·)` and `b(∞, ·)`, and that `q⌃ = 0` forces `q = 0` almost everywhere. Both should follow directly from outerness and the identity.
- **The reproducing kernel of `B(E)` (§6.1)**: its stated route goes through the `H²` Cauchy formulas, which exist. The isometric chain of §6.3 also needs the `H²` product law of §2.6, which is still missing.
- **Isometry, uniqueness and Szegő (§6.5–§6.8)**: this needs weak convergence of the Cayley images of truncated spectral measures, then the isometric embedding `spectralMeasure_isometry`, the relative entropy, and the Szegő bound for square-integrable potentials.
- **Pointwise convergence (Layer 9)**: §9.2–§9.6 depend on the resonance and universality machinery of Layers 7–8, none of which exists yet.
