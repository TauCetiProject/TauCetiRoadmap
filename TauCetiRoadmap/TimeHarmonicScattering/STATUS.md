<!--tauceti-status:v1 {"roadmap":"TimeHarmonicScattering","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"local integrability, Newtonian comparison, distributional equation; Green identities and representations; kernel radiation; far field (§1.4)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"043ed5f0da55e1220566b42d987f66dd2cab9cdd1557dc3f1f52c30516758cec","roadmap":"TimeHarmonicScattering","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: TimeHarmonicScattering

This file documents the status of the TimeHarmonicScattering roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is partial. The fundamental solution, its equation, its closed forms and its limits at the source are done. So are the Sommerfeld condition, the mean-square identities on spheres and the analyticity of solutions. Green's identities, the representation formulas and the far field are still to come. Layers 2–11 (spherical-wave expansions, Rellich's lemma, layer potentials, existence, Lipschitz obstacles, media, the far-field operator and all of Maxwell) have not begun.

### Named results

- **The Helmholtz equation for the fundamental solution**: for `k > 0`, `ΔΦ_k + k²Φ_k = 0` at every `x ≠ 0`, in every dimension ([`laplacian_helmholtzKernel`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Helmholtz/Kernel.html#TauCeti.laplacian_helmholtzKernel)). It reduces to `e^(ik|x|)/(4π|x|)` in space ([`helmholtzKernel_of_finrank_eq_three`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Helmholtz/Kernel.html#TauCeti.helmholtzKernel_of_finrank_eq_three)) and to `(i/4)H⁽¹⁾_0(k|x|)` in the plane.
- **The point source at the origin**: `|x|^(d−1)Φ_k → 0` and `|x|^(d−1)∂_rΦ_k → −1/|S^(d−1)|` as `x → 0`. These limits feed the distributional equation and the representation formulas ([`tendsto_helmholtzKernel_nhds_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Helmholtz/Origin.html#TauCeti.tendsto_helmholtzKernel_nhds_zero)).
- **The spherical energy identity**: on every sphere, `∫(|∂_r u|² + k²|u|²) = ∫|∂_r u − iku|² + 2k Im∫ū ∂_r u`, and the imaginary flux is the same on every exterior sphere ([`integral_sphere_norm_radialDeriv_sq_add`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Helmholtz/Radiation.html#TauCeti.integral_sphere_norm_radialDeriv_sq_add), [`im_integral_conj_mul_radialDeriv_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Helmholtz/Radiation.html#TauCeti.IsHelmholtzOn.im_integral_conj_mul_radialDeriv_eq)).
- **The limiting mean square of a radiating solution**: for `k ≠ 0`, `∫_(S_r)|u|²` tends to the imaginary flux divided by `k`, and in particular stays bounded ([`tendsto_integral_norm_sq`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Helmholtz/Radiation.html#TauCeti.IsHelmholtzOn.tendsto_integral_norm_sq)). This is the analytic input to Rellich's lemma and to the exterior representation.
- **Analyticity of Helmholtz solutions**: every classical solution on an open set is real analytic ([`analyticOnNhd`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Helmholtz/Analytic.html#TauCeti.IsHelmholtzOn.analyticOnNhd)). The proof lifts `u` to the harmonic function `e^(kt)u(x)` one dimension up, not through the integral representation.

### Notable definitions and infrastructure

- **The fundamental solution** [`helmholtzKernel`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Helmholtz/Kernel.html#TauCeti.helmholtzKernel), `(i/4)(k/(2π|x|))^ν H⁽¹⁾_ν(k|x|)` with `ν = (d − 2)/2`. Every later layer is built on it.
- **The Sommerfeld radiation condition** [`IsRadiating`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Helmholtz/Radiation.html#TauCeti.IsRadiating). It is stable under linear combinations, and it comes with the characterisation [`isRadiating_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Helmholtz/Radiation.html#TauCeti.isRadiating_iff) in terms of the weighted radial residual. Together with the solution predicate [`IsHelmholtzOn`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Helmholtz/Basic.html#TauCeti.IsHelmholtzOn), it is the language in which uniqueness, far fields and expansions are stated.
- **Surface measure of a ball** [`boundaryMeasure_ball`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Fractional/Boundary.html#TauCeti.boundaryMeasure_ball) identifies the boundary measure of `B_R` with Hausdorff measure on `S_R`. This is half of §1.2's sphere formula; the rescaling `R^(d−1)∫f(Rω)dσ` is not yet stated.

### Roadmap coverage

Layer 1 is partial. §1.1 has the definition, the equation, smoothness, the two low-dimensional forms and the limits at the origin. Local integrability of `Φ_k` and `∇Φ_k` is missing: a general criterion landed, but it is not applied to the kernel. Also missing from §1.1 are the comparison with the Newtonian kernel (the index has no `newtonKernel`) and the distributional equation. §1.2 has analyticity and part of the sphere formula, but no Green identities and no interior representation. §1.3 has the definition of radiation and the mean-square results; the radiation of the kernel and the exterior representation are open. §1.4, the far-field pattern, has not started, and the index has no `farField`. Layers 2–11 are untouched. Searches found nothing in this sense for solid harmonics, spherical or regular waves, the Atkinson–Wilcox and Karp expansions, Rellich's lemma, Helmholtz layer potentials, Brakhage–Werner or Burton–Miller, the Dirichlet-to-Neumann multiplier, unique continuation for media, the volume potential, Herglotz wave functions, or anything on time-harmonic Maxwell.

## The frontier

- **Radiation and the far field of the kernel (§§1.3–1.4)**: show that `Φ_k(· − y)` and its `y`-derivatives up to order two radiate uniformly in `y`, and give its far-field asymptotics with constant `γ_d`. This needs Hankel large-argument asymptotics with derivatives (SpecialFunctionsBessel §6.1).
- **Green's identities and the representations (§§1.2–1.3)**: the interior and exterior Green identities on `C²` domains, then the two representation formulas. The limits at the origin and the limiting mean square are now in place for these. What remains is the parallel-set approximation and the divergence theorem from BoundaryIntegralEquationsAndBoundaryElements.
- **The distributional equation and local integrability (§1.1)**: apply the new integrability criterion to `Φ_k` and `∇Φ_k`, then derive `∫Φ_k(Δφ + k²φ) = −φ(0)` from Green's second identity on an annulus.
- **Comparison with the Newtonian kernel (§1.1)**: derivative bounds on `Φ_k − Φ_N` for `j ≤ 3`, needed for weak singularity in Layer 4. This requires a Newtonian kernel in every dimension and the Bessel series expansions.
- **Rellich's lemma (§3.1)**: its spherical-mean input now exists. It still needs solid harmonics and the spherical-wave machinery of Layer 2.1.
