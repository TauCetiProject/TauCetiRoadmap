<!--tauceti-status:v1 {"roadmap":"DiracScatteringAndNonlinearFourierTransform","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189","ts":"2026-12-28T18:21:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"the isometric chain (6.3) and the isometric embedding with uniqueness of the spectral measure (6.6)","state":"partial"},{"id":"Layer 7","remaining":"the factorisation θ = α e^{icz} B of meromorphic inner functions (7.1), zeros near phase variation (7.2), Dirac inner functions (7.3)","state":"partial"},{"id":"Layer 8","remaining":"universality, kernel proximity and approximation of E near and away from resonances (8.2-8.8)","state":"partial"},{"id":"Layer 9","remaining":"resonance time estimate (9.3), asymptotics and pointwise convergence at resonance-free points (9.5-9.6)","state":"partial"}],"readme_sha":"83dca06725dfcd3fb5ad3cdef33ffc5e786c6891ac4058877468ca6b853333ff","roadmap":"DiracScatteringAndNonlinearFourierTransform","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189"}-->
# Status: DiracScatteringAndNonlinearFourierTransform

This file documents the status of the DiracScatteringAndNonlinearFourierTransform roadmap up until `1473730` (2026-12-28T18:21:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1–5 are done, from propagators through the non-linear Plancherel theorem, and Layer 6 now has the Szegő condition. What remains of Layer 6 is the isometric chain and the isometric embedding. Layers 7–9 are partial. Layer 7 lacks the factorisation of meromorphic inner functions. Layer 8 has its first section and the matching lemma, but not universality and the kernel estimates. Layer 9 lacks the resonance-time estimate and the pointwise convergence theorem.

### Named results

- **The non-linear Plancherel theorem**: for `q` square-integrable on `[0, ∞)` there is `F` with `|F| < 1` almost everywhere, `‖F − b(T, ·)/a(T, ·)‖² ≤ 4π‖q‖²_{L²(T,∞)}` for every `T ≥ 0`, and `∫ −log(1 − |F|²) dx = π‖q‖²` ([`exists_diracNonlinearFourier_plancherel`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/DiracSystem/Scattering/NonlinearFourier/Truncation.html#TauCeti.exists_diracNonlinearFourier_plancherel)).
- **The Szegő condition**: for square-integrable `q`, the densities of the Neumann and Dirichlet spectral measures are positive almost everywhere, with `log w` integrable against `dx/(1 + x²)` ([`integrable_upperHalfPlanePoissonMeasure_log_rnDeriv_diracSpectralMeasure`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/DiracSystem/WeylFunction/SpectralMeasure/Szego.html#TauCeti.integrable_upperHalfPlanePoissonMeasure_log_rnDeriv_diracSpectralMeasure)). It also has the quantitative form `∫ log w dΠ ≥ −2π log 2 − π‖q‖²` ([`le_integral_upperHalfPlanePoissonMeasure_log_rnDeriv_diracSpectralMeasure`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/DiracSystem/WeylFunction/SpectralMeasure/Szego.html#TauCeti.le_integral_upperHalfPlanePoissonMeasure_log_rnDeriv_diracSpectralMeasure)). A constant potential shows that square-integrability is needed.
- **Recovery of the transmission coefficient**: `a(∞, z) = exp(−(2πi)⁻¹ ∫ log(1 − |q⌃*(x)|²)/(x − z) dx)` ([`diracScatteringALimit_eq_exp_integral_log_one_sub`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/DiracSystem/Scattering/NonlinearFourier/ScatteringData.html#TauCeti.diracScatteringALimit_eq_exp_integral_log_one_sub)). So `q⌃` determines the scattering data at infinity, and `q⌃* = 0` only for `q = 0`.
- **The de Branges spaces of a Dirac system**: for `t > 0`, `B(E(t, ·))` and `B(Ẽ(t, ·))` are the Paley–Wiener space `PW_t`, with norms within a factor `e^{∫₀ᵗ|q|}` of the `L²` norm ([`memDeBranges_diracHermiteBiehler_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/DiracSystem/DeBranges.html#TauCeti.memDeBranges_diracHermiteBiehler_iff)).
- **The entropy formula**: it expresses the divergence of normalised arc length from the Cayley image of a spectral measure through `∫ log w dΠ`, and this divergence is infinite exactly when the Szegő condition fails ([`klDiv_normalizedCircleArcLength_cayleyCircleMeasure`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Poisson/Entropy.html#TauCeti.klDiv_normalizedCircleArcLength_cayleyCircleMeasure)).

### Notable definitions and infrastructure

- **The de Branges space `B(E)`** ([`DeBrangesSpace`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/DeBranges/Space.html#TauCeti.DeBrangesSpace)) is a reproducing kernel Hilbert space with an explicit kernel. It is the setting for the isometric chain, the spectral isometry and all of Layer 8's kernel estimates.
- **Meromorphic inner functions** ([`IsMeromorphicInner`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Inner/Meromorphic.html#TauCeti.IsMeromorphicInner)): every `E#/E` with `E` Hermite–Biehler is one, and its phase has derivative `πK(x, x)/|E(x)|² > 0`. Together with half-plane Blaschke products, they are what the resonance analysis of Layers 7–9 rests on.
- **Resonance-free points** ([`IsDiracResonanceFree`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/DiracSystem/Resonance/Basic.html#TauCeti.IsDiracResonanceFree)) are the points where, for every `C > 0`, the boxes `Q(s, C/t)` eventually contain no zero of `E(t, ·)` or `Ẽ(t, ·)`. They are the hypothesis of the pointwise convergence theorem.

### Roadmap coverage

**Layers 1–5** are done.
- Layer 3's packaged uniqueness statement for fundamental systems exists ([`existsUnique_diracFundamentalSystem`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/DiracSystem/FundamentalSystem.html#TauCeti.existsUnique_diracFundamentalSystem)).
- Layer 5's last clause, convergence of `a(T, ·)` and `b(T, ·)` in `Π`-measure, is now proved ([`tendstoInMeasure_diracScatteringA`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/DiracSystem/Scattering/NonlinearFourier/Truncation.html#TauCeti.tendstoInMeasure_diracScatteringA)).

**Layer 6** is partial. §6.1, §6.2, §6.4, §6.5, §6.7 and §6.8 are done. The isometric chain (§6.3) and the isometric embedding with uniqueness of `μ_q` (§6.6) are not.

**Layer 7** is partial. §7.1 has everything except the factorisation `θ = αe^{icz}B` and the resulting formula for `|θ′|`, and §7.2–§7.3 have not begun.

**Layer 8** is partial. It has §8.1 and the matching lemma of §8.9 ([`exists_forall_eq_resonanceFactor_mul_sin_and_cos`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/DiracSystem/Resonance/Matching.html#TauCeti.exists_forall_eq_resonanceFactor_mul_sin_and_cos)), which is stated for values at the real point. Nothing from §8.2–§8.8 exists.

**Layer 9** is partial: it has §9.1, §9.2 and §9.4, but nothing from §9.3, §9.5 or §9.6.

## The frontier

- **The isometric chain (§6.3)**: `‖F‖_{B(E(t,·))} = ‖F‖_{B(E(s,·))}` for `F ∈ PW_s`, and the same for `Ẽ`. §6.2 and the `H²` product law are in place. This is the critical bottleneck: §6.6 needs it, and through §6.6 so does all of Layer 8 from §8.2 on.
- **The isometric embedding and uniqueness of the spectral measure (§6.6)**: `∫ |F|² dμ_q = ‖F‖²_{B(E(t,·))}` for `F ∈ PW_t`, with `μ_q` the only such measure. The weak convergence of truncated spectral measures it uses already exists. Once §6.6 is proved, universality of kernel norms (§8.2) has all of its inputs, since the Szegő condition is now proved.
- **The factorisation of meromorphic inner functions (§7.1)**: Blaschke products and their logarithmic derivatives exist, but `θ = αe^{icz}B` does not. Both the zero-location lemma of §7.2 and the motion of resonances in §7.3 depend on it, and §8.6–§8.7 need those in turn.
- **Kernel proximity and approximation (§8.3–§8.8)**: these form a chain from §8.2. With §8.9 now proved, §8.8 is the last missing input of the resonance-time estimate (§9.3).
- **Pointwise convergence at resonance-free points (§9.5–§9.6)**: this is the summit. It needs §8.7 and §9.3, and so waits on all of the above.
