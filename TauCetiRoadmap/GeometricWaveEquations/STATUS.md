<!--tauceti-status:v1 {"roadmap":"GeometricWaveEquations","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Q_{αβ}, Lorentz invariance and the plane-wave check in §1.1; the Foschi–Klainerman theorem, the Klainerman–Machedon estimate, its failure for ∂ₜ(φψ), forcing terms","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"the II, d²Π and chart forms, variational characterization and examples of §3.1; constraint propagation, energy and local theory (§§3.2–3.5)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"everything; generic sequence-level frequency envelopes (frequencyEnvelopeOf) exist and await application to data","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"Higgs field, gauge invariance, reduction to A₀ = 0 and energy in §9.1; local existence, Cronström gauge and global existence (§§9.2–9.4)","state":"partial"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"}],"readme_sha":"e446bd192a83e5f1dc0f41d17b2c7ebecbf1db51a821111f26d9e095aa904785","roadmap":"GeometricWaveEquations","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: GeometricWaveEquations

This file documents the status of the GeometricWaveEquations roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three layers have begun, all at the algebraic level. Layer 1 has the null form `Q₀` with its identities and Nirenberg's transformation. Layer 3 has the wave-map equation and its sphere and hypersurface forms. Layer 9 has the coordinate Yang–Mills equation in the temporal gauge with propagation of the constraint. No analysis has started: there are no bilinear estimates, no `H^{s,θ}` spaces and no existence theorems. Layers 2, 4–8 and 10–12 are untouched.

### Named results

- **The Leibniz rule for the wave operator.** For `C²` functions, `2Q₀(φ, ψ) = P(φψ) − φPψ − ψPφ`, so on free waves `Q₀ = ½P(φψ)`. This is the route to the null-form estimates ([`two_mul_nullFormQ₀`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/NullForm.html#TauCeti.two_mul_nullFormQ₀)).
- **The angle bounds for `|η ∧ ζ|²`.** The Gram defect `|η|²|ζ|² − (η·ζ)²` is at most `4|η||ζ||η + ζ|(|η| + |ζ| − |η + ζ|)`, with a companion bound at constant `2`. These rest on the symbol identities on the cone ([`norm_sq_mul_norm_sq_sub_inner_sq_le_four_mul_norm_add_norm_sub_norm_add`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/CauchySchwarzDefect.html#TauCeti.norm_sq_mul_norm_sq_sub_inner_sq_le_four_mul_norm_add_norm_sub_norm_add)).
- **Nirenberg's transformation.** `Pu = Q₀(u, u)` holds exactly when `P(e^{−u}) = 0`. In Cauchy-problem form, a `C²` solution with data `(f, g)` exists exactly when a positive free wave with data `(e^{−f}, −e^{−f}g)` does ([`exists_waveOp_eq_nullFormQ₀_iff_exists_pos_freeWave`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Nirenberg.html#TauCeti.exists_waveOp_eq_nullFormQ₀_iff_exists_pos_freeWave)).
- **Wave maps into the sphere.** A smooth map into the unit sphere is a wave map exactly when `Pu = (|∇u|² − |∂ₜu|²)u`. The same proof gives the general version for regular level sets `{g = 0}` ([`isWaveMapOn_sphere_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/WaveMap/Sphere.html#TauCeti.isWaveMapOn_sphere_iff), [`isWaveMapOn_setOf_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/WaveMap/Basic.html#TauCeti.isWaveMapOn_setOf_eq_zero_iff)).
- **Propagation of the Yang–Mills constraint.** Take a `C³` potential on a preconnected time interval that solves the temporal-gauge evolution system `∂_t²A_k = Σ_j D_jF_{jk}`. If it satisfies `Σ_j D_j∂_tA_j = 0` at one time, it satisfies it at all times. The proof uses the compatibility identity `Σ_k D_k(Σ_j D_jF_{jk}) = 0` ([`sum_covDeriv_deriv_eq_zero_of_evolution`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/YangMills/TemporalGauge.html#TauCeti.GeometricWaveEquations.sum_covDeriv_deriv_eq_zero_of_evolution)).

### Notable definitions and infrastructure

- **The wave operator and the null form.** [`waveOp`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Operator.html#TauCeti.waveOp) is `P = ∂ₜ² − Δ` and [`nullFormQ₀`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/NullForm.html#TauCeti.nullFormQ₀) is `Q₀` on `ℝ × E`. Every equation of the roadmap is stated through them.
- **Wave maps.** [`IsWaveMapOn`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/WaveMap/Basic.html#TauCeti.IsWaveMapOn) is the roadmap's definition through the tangent cone, which works for any target set. The global theorems of Layers 4–8 are stated in terms of it.
- **Coordinate Yang–Mills.** [`IsTemporalYangMills`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/YangMills/TemporalGauge.html#TauCeti.GeometricWaveEquations.IsTemporalYangMills) packages a skew-Hermitian potential with the evolution system and the constraint. Elsewhere in Tau Ceti, gauge covariance of curvature for general connections already exists ([`connectionCurvature_gaugeAction`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/YangMills/GaugeIdentities.html#TauCeti.connectionCurvature_gaugeAction)).

### Roadmap coverage

Three layers are partial.

- **Layer 1.** §1.1 has `Q₀`, the identity, the symbol identities, the angle bounds and the Nirenberg check. It lacks the forms `Q_{αβ}`, Lorentz invariance and the plane-wave check. §§1.2–1.4 have not started.
- **Layer 3.** §3.1 has the definition and the sphere and hypersurface forms. It lacks the second-fundamental-form, extension and chart forms of the equation, the variational characterization and the examples. §§3.2–3.5 have not started.
- **Layer 9.** §9.1 has the pure Yang–Mills compatibility identity and constraint propagation. It lacks the Higgs field, the Euler–Lagrange equations, gauge invariance of the system, reduction to the temporal gauge and the energy. §§9.2–9.4 have not started.

Layers 2, 4–8 and 10–12 are untouched. A search of the tree index finds no `IsFreeWave`, `IsSmoothRetract`, `IsWaveMapData` or `waveSobolevSq`, and no Maxwell–Klein–Gordon or Zakharov definitions.

## The frontier

- **Finish §1.1.** Remaining are the forms `Q_{αβ}`, the Lorentz invariance of `Q₀` and of the span of the `Q_{αβ}`, and the plane-wave check. All are algebra on top of what exists.
- **The rest of §3.1.** Remaining are the forms of the wave-map equation through `II` and through the extension `d²Π`. Tau Ceti already has a second fundamental form of an immersion ([`secondFundamentalForm`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/SecondFundamentalForm.html#TauCeti.secondFundamentalForm)). The `d²Π` form also needs `IsSmoothRetract` and the retraction of SobolevMapsBetweenManifolds.
- **The one-dimensional Klainerman–Machedon estimate (§1.3, `d = 1`).** In null coordinates `Q₀` pairs only `F′G′`, so this needs no Fourier analysis. d'Alembert's formula is in Tau Ceti, but the free-wave predicate `IsFreeWave` is not yet defined.
- **The rest of §9.1.** Remaining are the Higgs field and current, gauge invariance of (YMH) and the reduction of any smooth solution to `A₀ = 0`. The energy identity on backward cones is also missing.
- **The Foschi–Klainerman bilinear theorem (§1.2) and `H^{s,θ}` (Layer 2).** This is the analytic core of the roadmap and nothing of it exists yet. It needs half-wave decompositions, cone–cone intersection measures and Plancherel on `ℝ × E`.
