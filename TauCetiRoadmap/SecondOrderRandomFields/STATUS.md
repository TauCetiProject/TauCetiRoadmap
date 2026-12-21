<!--tauceti-status:v1 {"roadmap":"SecondOrderRandomFields","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.5 stationary case: C continuous at 0 iff the field is mean-square continuous, and then continuous everywhere","state":"partial"},{"id":"Layer 2","remaining":"2.1 spectral measure of a field, densities and lattice form; 2.2 conjugate symmetry and converse; all of 2.3","state":"partial"},{"id":"Layer 3","remaining":"Ω_d, classes Φ_d, Schoenberg's theorem on ℝ^d, lower bounds, Gaussian-mixture and CM criteria for Φ_∞, Pólya and truncated powers","state":"partial"},{"id":"Layer 4","remaining":"Φ_∞ membership, the complete monotonicity criterion, and all of 4.2 smoothness","state":"partial"},{"id":"Layer 5","remaining":"the Lévy–Khintchine form (c) of 5.2 and realization of semivariograms as Gaussian fields","state":"partial"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","remaining":"Schoenberg's theorem on spheres (7.1), strict positive definiteness (7.2), Euclidean-to-sphere results (7.4)","state":"partial"}],"readme_sha":"e30fbc7218395c032d4ef87ca0777f9bc551bc142ddcf202eb7fafd98fb2b61c","roadmap":"SecondOrderRandomFields","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: SecondOrderRandomFields

This file documents the status of the SecondOrderRandomFields roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 6, space–time covariances, is done. Layer 1 is done apart from the stationary form of mean-square continuity. Variograms have all of 5.1 and half of the Schoenberg–von Neumann theorem. The Matérn family has its spectral density and Gaussian limit. Spectral theory has its spectral representation, but not yet the spectral measure of a field. Isotropic correlations and spheres have only their first pieces.

### Named results

- **The Cressie–Huang criterion**: a continuous integrable real function on `ℝ^d × ℝ` is positive definite exactly when, for almost every spatial frequency `ω`, its spatial Fourier transform agrees almost everywhere with a continuous positive definite function of the time lag ([`isPositiveDefiniteSub_iff_ae_spatialFourier`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/SpaceTime.html#TauCeti.isPositiveDefiniteSub_iff_ae_spatialFourier)).
- **The Matérn spectral density**: for `ν, θ > 0` and every dimension `d`, the measure with density proportional to `(1 + θ²‖ω‖²)^{−ν−d/2}` is a probability measure whose characteristic function is `φ_{ν,θ}(‖h‖)` ([`charFun_maternSpectralMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/MaternSpectral.html#TauCeti.charFun_maternSpectralMeasure)).
- **The spectral representation**: a centred second-order stationary field with spectral measure `F` is `Z t = I(e^{i⟪t, ·⟫})` almost surely, for a unique linear isometry `I : L²(F) → L²(P)` ([`exists_spectralRepresentation`](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/SpectralRepresentation.html#TauCeti.exists_spectralRepresentation)).
- **Stationary covariances are the positive definite functions**: every real positive definite function on an additive group is the stationary covariance of a centred Gaussian field ([`exists_isGaussianProcess_stationaryCov`](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/Stationary.html#TauCeti.exists_isGaussianProcess_stationaryCov)). Conversely, every stationary covariance is even, bounded by `C(0)` and positive definite.
- **Schoenberg's theorem for conditionally negative definite functions**: an even real `γ` on an additive group is conditionally negative definite exactly when `e^{−tγ}` is positive definite for every `t > 0` ([`isCondNegDef_iff_forall_isPositiveDefiniteSub_exp`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/CondNegDef.html#TauCeti.isCondNegDef_iff_forall_isPositiveDefiniteSub_exp)).

### Notable definitions and infrastructure

- **Stationarity** ([`IsSecondOrderStationary`](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/Stationary.html#TauCeti.IsSecondOrderStationary)): strict, second-order and intrinsic stationarity, with the stationary covariance and the semivariogram. Every later layer can state its results about positive definite functions and read them back as statements about fields.
- **Plane waves in `L²(F)`** ([`expLp`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/L2Space/PlaneWave.html#MeasureTheory.Measure.expLp)): their inner products are the characteristic function and they [span a dense subspace](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/L2Space/PlaneWave.html#MeasureTheory.Measure.span_expLp_closure_eq_top). They are the Hilbert-space side of Layer 2.
- **Correlations on spheres** ([`sphereClass`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Sphere.html#TauCeti.sphereClass)): the classes `Ψ_d`, their strict versions and their intersections over all dimensions.

### Roadmap coverage

- **Layer 6** is done: the Cressie–Huang criterion, the damping criterion, and Gneiting's construction and family.
- **Layer 1** is done except for the stationary form of 1.5. Positive semidefiniteness of the [covariance kernel of any second-order field](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/Basic.html#TauCeti.IsSecondOrderField.posSemidef_covariance) is now in the tree, as is closure under [composition with additive homomorphisms](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/AddGroup.html#TauCeti.IsPositiveDefiniteSub.comp_addMonoidHom). Mean-square continuity is characterised through the covariance, but only for general second-order fields.
- **Layer 5** is partial. All of 5.1 is proved: the properties, continuity and growth of semivariograms. In 5.2, the equivalence (a)⇔(b) and the power variograms are proved, but the Lévy–Khintchine form (c) and realization as a Gaussian field are not.
- **Layer 4** is partial. The Matérn correlation, its half-integer forms, its spectral density and its Gaussian limit are proved. Membership in `Φ_∞`, the complete-monotonicity criterion and all of 4.2 are missing.
- **Layer 2** is partial: only the 2.2 spectral representation, with the spectral measure taken as a hypothesis. The rest of 2.1, conjugate symmetry and the converse in 2.2, and all of 2.3 are missing.
- **Layer 7** is partial: the classes `Ψ_d` and the closure properties of 7.3. Sections 7.1, 7.2 and 7.4 are missing.
- **Layer 3** is partial only in a weak sense. A completely monotone function of `‖x‖²` is positive definite. The classes `Φ_d`, `Ω_d` and Schoenberg's theorem on `ℝ^d` are absent.

## The frontier

- **The spectral measure of a stationary field (2.1)**: this needs the stationary form of 1.5, that `C` is continuous exactly when the field is mean-square continuous. Bochner's theorem then gives `F`, which would make the spectral representation unconditional. Fourier inversion gives the spectral densities, and Herglotz the lattice form.
- **Mean-square differentiability (2.3)**: the equivalence with finite spectral moments, the derivative process and the Cauchy example. It would also settle the Matérn smoothness criterion of 4.2, now that the Matérn spectral density is in place.
- **The rest of the Schoenberg–von Neumann theorem (5.2)**: the Lévy–Khintchine form (c), and realizing semivariograms as Gaussian fields through 1.2 with the kernel `γ(x) + γ(y) − γ(x − y)`.
- **Schoenberg's theorem on `ℝ^d` (3.1)**: `Ω_d` and the classes `Φ_d`. Matérn's membership in `Φ_∞` and the Euclidean-to-sphere results of 7.4 wait on it.
- **Schoenberg's theorem on spheres (7.1)**: the Gegenbauer expansion of `Ψ_d`. It needs the addition theorem and the Funk–Hecke formula from SpecialFunctionsHigherSpheres, and it gates 7.2 and 7.4.
