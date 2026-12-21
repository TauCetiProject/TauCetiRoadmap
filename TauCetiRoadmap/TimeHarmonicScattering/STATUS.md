<!--tauceti-status:v1 {"roadmap":"TimeHarmonicScattering","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e","ts":"2026-12-16T01:44:11Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"kernel behaviour at the origin, Newtonian comparison, distributional equation; Green's formulas, radiation and far fields (§§1.2–1.4)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"043ed5f0da55e1220566b42d987f66dd2cab9cdd1557dc3f1f52c30516758cec","roadmap":"TimeHarmonicScattering","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e"}-->
# Status: TimeHarmonicScattering

This file documents the status of the TimeHarmonicScattering roadmap up until `ec0b239` (2026-12-16T01:44:11Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has just begun. The fundamental solution of the Helmholtz equation is defined in every dimension, proved to solve the equation away from the origin, and identified with its classical forms in the plane and in space. The rest of §1.1 is still open, and so is everything from Green's formulas onward (Layers 1.2–11). That covers radiation, far fields, Rellich's lemma, the integral equations, Lipschitz obstacles, media and all of the Maxwell layers.

### Named results

- **The Helmholtz equation for the fundamental solution**: for `k > 0`, `ΔΦ_k + k²Φ_k = 0` at every `x ≠ 0`, in every dimension ([`laplacian_helmholtzKernel`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Helmholtz/Kernel.html#TauCeti.laplacian_helmholtzKernel)). It is also real analytic off the origin ([`contDiffAt_helmholtzKernel`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Helmholtz/Kernel.html#TauCeti.contDiffAt_helmholtzKernel)).
- **The fundamental solution in space and in the plane**: `Φ_k(x) = e^{ik|x|}/(4π|x|)` in dimension three ([`helmholtzKernel_of_finrank_eq_three`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Helmholtz/Kernel.html#TauCeti.helmholtzKernel_of_finrank_eq_three)) and `(i/4)H⁽¹⁾_0(k|x|)` in dimension two ([`helmholtzKernel_of_finrank_eq_two`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Helmholtz/Kernel.html#TauCeti.helmholtzKernel_of_finrank_eq_two)).
- **The transformed Bessel equation for Hankel functions**: `w(z) = z^{−ν}H⁽¹⁾_ν(kz)` solves `w″ + ((2ν + 1)/z)w′ + k²w = 0` on the slit plane (DLMF 10.13.4), and this radial ODE is what the kernel equation reduces to ([`cpow_neg_mul_hankelH1_const_mul_ode`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Hankel.html#Complex.cpow_neg_mul_hankelH1_const_mul_ode)).

### Notable definitions and infrastructure

- **The fundamental solution** [`helmholtzKernel`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Helmholtz/Kernel.html#TauCeti.helmholtzKernel) is `(i/4)(k/(2π|x|))^ν H⁽¹⁾_ν(k|x|)` with [`besselIndex`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Helmholtz/Kernel.html#TauCeti.besselIndex) `ν = (d − 2)/2`. Every later layer builds on this kernel: layer potentials, radiation, far fields and the Lippmann–Schwinger equation.
- **The radial Laplacian for vector-valued functions** ([`ContDiffAt.laplacian_comp_norm'`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/NormPow.html#ContDiffAt.laplacian_comp_norm')) gives `Δ(F ∘ |·|) = F″ + ((d − 1)/r)F′`. It should also serve the spherical-wave computations of §2.1 once the solid-harmonic factor is handled.

### Roadmap coverage

Layer 1 is partial. In §1.1, the definition, the equation, smoothness and the two low-dimensional forms are done. Still missing from §1.1 are the limits of `|x|^{d−1}Φ_k` and `|x|^{d−1}∂_rΦ_k` at the origin, local integrability, the comparison with the Newtonian kernel, and the distributional equation. §§1.2–1.4 (Green's identities, the representations, radiation, far fields) have not started. The tree index has none of `IsRadiating`, `farField` or Green-identity declarations for this setting. Layers 2–11 are untouched: searches for spherical and regular waves, the Atkinson–Wilcox and Karp expansions, Rellich's lemma, Helmholtz layer potentials, the Brakhage–Werner and Burton–Miller equations, the exact Dirichlet-to-Neumann multiplier, the Lippmann–Schwinger equation, Herglotz wave functions, Silver–Müller, Stratton–Chu, `H(curl)` proxies and perfect conductors found nothing in this sense.

## The frontier

- **Behaviour at the origin (§1.1)**: the limits `|x|^{d−1}Φ_k → 0` and `|x|^{d−1}∂_rΦ_k → −1/|S^{d−1}|`, plus local integrability of `Φ_k` and `∇Φ_k`. These need the small-argument leading terms of `H⁽¹⁾_ν`, including the logarithmic case `ν = 0`, from SpecialFunctionsBessel.
- **Comparison with the Newtonian kernel (§1.1)**: derivative bounds on `Φ_k − Φ_N` for `j ≤ 3`. These are needed for weak singularity in Layer 4. They require a Newtonian kernel `newtonKernel` in every dimension and the Bessel series expansions.
- **The distributional equation (§1.1)**: `∫Φ_k(Δφ + k²φ) = −φ(0)`, by Green's second identity on an annulus together with the two limits above.
- **Green's identities and the interior representation (§1.2)**: these need the parallel-set approximation of a `C²` domain and the divergence theorem from BoundaryIntegralEquationsAndBoundaryElements. Analyticity of solutions follows from the representation.
- **Radiation and the far field (§§1.3–1.4)**: the Sommerfeld condition and the far-field pattern of a radiating solution. These need Hankel large-argument asymptotics with derivatives (SpecialFunctionsBessel §6.1), and they open the way to Rellich's lemma in Layer 3.
