<!--tauceti-status:v1 {"roadmap":"SecondOrderRandomFields","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"spectral densities and the Z^d lattice form (2.1); conjugate symmetry and the converse (2.2); all of 2.3","state":"partial"},{"id":"Layer 3","remaining":"Ω_d and Schoenberg's theorem on ℝ^d (3.1), the sharp bound, Gaussian mixtures and properties of Φ_∞, Pólya-type criteria (3.4)","state":"partial"},{"id":"Layer 4","remaining":"Matérn membership in Φ_∞, its complete-monotonicity criterion, and all of 4.2 smoothness","state":"partial"},{"id":"Layer 5","remaining":"the Lévy–Khintchine form (c) of the Schoenberg–von Neumann theorem (5.2)","state":"partial"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","remaining":"Schoenberg's theorem on spheres (7.1), strict positive definiteness (7.2), Euclidean-to-sphere results (7.4)","state":"partial"}],"readme_sha":"e30fbc7218395c032d4ef87ca0777f9bc551bc142ddcf202eb7fafd98fb2b61c","roadmap":"SecondOrderRandomFields","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: SecondOrderRandomFields

This file documents the status of the SecondOrderRandomFields roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (second-order and Gaussian fields) and Layer 6 (space–time covariances) are done. Variograms lack only the Lévy–Khintchine form. Spectral theory has spectral measures and the spectral representation, but no densities and no mean-square differentiability. Isotropic correlations have their classes, lower bounds and the completely monotone criterion, but not Schoenberg's theorem on `ℝ^d`. The Matérn family and spheres are partial.

### Named results

- **The spectral measure of a stationary field** — the covariance of a mean-square continuous second-order stationary field on a finite-dimensional real inner product space is the characteristic function of a unique finite measure ([`existsUnique_spectralMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/Spectral/Measure.html#TauCeti.IsSecondOrderStationary.existsUnique_spectralMeasure)). Conversely, [every finite symmetric measure arises this way](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/Spectral/Measure.html#MeasureTheory.Measure.exists_isGaussianProcess_charFun_eq_stationaryCov) from a Gaussian field.
- **Schoenberg's completely monotone criterion** — `φ` lies in `Φ_∞`, the isotropic correlations valid in every dimension, exactly when `φ(0) = 1` and `t ↦ φ(√t)` is continuous and completely monotone ([`mem_isotropicClassInf_iff_completelyMonotone_sqrt`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Isotropic.html#TauCeti.mem_isotropicClassInf_iff_completelyMonotone_sqrt)).
- **The Cressie–Huang criterion** — a continuous integrable function on `ℝ^d × ℝ` is positive definite exactly when, for almost every spatial frequency, its spatial Fourier transform is almost everywhere a continuous positive definite function of the time lag ([`isPositiveDefiniteSub_iff_ae_spatialFourier`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/SpaceTime.html#TauCeti.isPositiveDefiniteSub_iff_ae_spatialFourier)).
- **The Matérn spectral density** — for `ν, θ > 0` and every `d`, the density proportional to `(1 + θ²‖ω‖²)^{−ν−d/2}` gives a probability measure with characteristic function `φ_{ν,θ}(‖h‖)` ([`charFun_maternSpectralMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/MaternSpectral.html#TauCeti.charFun_maternSpectralMeasure)).
- **Realization of semivariograms** — every even conditionally negative definite `γ` with `γ(0) = 0` on an additive group is the semivariogram of a Gaussian field ([`exists_isGaussianProcess_semivariogram`](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/Semivariogram.html#TauCeti.exists_isGaussianProcess_semivariogram)).

### Notable definitions and infrastructure

- **Stationarity** ([`IsSecondOrderStationary`](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/Stationary.html#TauCeti.IsSecondOrderStationary)): strict, second-order and intrinsic stationarity, with stationary covariances shown to be exactly the positive definite functions. Later layers prove results about positive definite functions and read them as statements about fields.
- **The spectral representation** ([`exists_spectralRepresentation`](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/Spectral/Representation.html#TauCeti.exists_spectralRepresentation)): a centred stationary field with spectral measure `F` is `Z t = I(e^{i⟪t, ·⟫})` for a unique isometry `I : L²(F) → L²(P)`, built on plane waves in `L²(F)`. Together with the spectral measure theorem, it applies to every mean-square continuous stationary field.
- **The correlation classes** [`Φ_d`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Isotropic.html#TauCeti.isotropicClass) on `ℝ^d` and [`Ψ_d`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Sphere.html#TauCeti.sphereClass) on spheres, with their strict versions and intersections over all dimensions.

### Roadmap coverage

- **Done:** Layer 1, now including the stationary case of mean-square continuity, and Layer 6.
- **Layer 5** is partial. All of 5.1, the equivalence (a)⇔(b) of 5.2, power variograms and realization are proved. The Lévy–Khintchine form (c) is missing.
- **Layer 2** is partial. It has the spectral measure and its identification in 2.1 and the spectral representation in 2.2. Spectral densities, the lattice form on `ℤ^d`, conjugate symmetry, the converse of 2.2 and all of 2.3 are missing.
- **Layer 3** is partial. It has `Φ_d` and `Φ_∞`, the simplex bound, rigidity, the completely monotone criterion in both directions, and the powered exponential and generalized Cauchy families. Missing are all of 3.1 (`Ω_d`, Schoenberg's theorem, uniqueness, radial densities, strict nesting, strict positive definiteness), the sharp bound, the Gaussian-mixture characterization, properties and Gaussian limit of `Φ_∞`, and all of 3.4.
- **Layer 4** is partial. It has the Matérn correlation, its half-integer forms, its spectral density and its Gaussian limit. Membership in `Φ_∞`, the complete-monotonicity criterion and all of 4.2 are missing.
- **Layer 7** is partial. It has the classes `Ψ_d` and the closure properties of 7.3, but not 7.1, 7.2 or 7.4.

## The frontier

- **Matérn in `Φ_∞` (4.1)**: the [gamma mixture of Gaussians](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/MaternSpectral.html#TauCeti.maternCorrelation_eq_integral_gammaMeasure) makes `t ↦ φ_{ν,θ}(√t)` a mixture of decaying exponentials, so the completely monotone criterion should apply directly. The criterion for complete monotonicity of `φ_{ν,θ}` itself remains after that.
- **Spectral densities and the lattice form (2.1)**: now that spectral measures exist, Fourier inversion should give the density of an integrable covariance. The tree has [Herglotz's theorem on `ℤ`](https://taucetiproject.org/docs/TauCeti/Analysis/Bochner/Herglotz.html#TauCeti.isPositiveDefiniteSub_iff_exists_isFiniteMeasure_integral_zpow_eq), but not the `ℤ^d` form.
- **Schoenberg's theorem on `ℝ^d` (3.1)**: `Ω_d` and the representation of `Φ_d` as its mixtures. The tree has the [characteristic function of the scaled uniform sphere measure](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Zonal/Sphere.html#TauCeti.charFun_map_smul_uniformSphereMeasure) as a zonal Bessel function. The sharp lower bound, the Gaussian-mixture form of `Φ_∞` and 7.4 depend on it.
- **Mean-square differentiability (2.3)**: the equivalence with finite spectral moments, and the derivative process. With the Matérn spectral density in place, this would also settle the smoothness criterion of 4.2.
- **Schoenberg's theorem on spheres (7.1)**: the Gegenbauer expansion of `Ψ_d`. It needs the addition theorem and the Funk–Hecke formula from SpecialFunctionsHigherSpheres, and it gates 7.2 and 7.4.
