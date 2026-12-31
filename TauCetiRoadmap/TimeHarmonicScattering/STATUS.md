<!--tauceti-status:v1 {"roadmap":"TimeHarmonicScattering","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c","ts":"2026-12-28T10:20:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Newtonian comparison; Green identities and representations on C² domains; y-derivatives of the kernel; farField and its theorems (§1.4)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"5c482d81ab5f8088437ecf093bdf52a960aea72b39ed6a707caea567568f9320","roadmap":"TimeHarmonicScattering","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c"}-->
# Status: TimeHarmonicScattering

This file documents the status of the TimeHarmonicScattering roadmap up until `aa5dd2c` (2026-12-28T10:20:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is well advanced but still partial. The fundamental solution, its distributional equation, the Sommerfeld condition, the mean-square identities, analyticity, the kernel's radiation and far-field asymptotics, and Green's representation outside a sphere are all done. What remains is Green's identities on `C²` domains and the representations built on them, the far-field pattern, and the Newtonian comparison. Layers 2–11 have not begun.

### Named results

- **The distributional equation for the fundamental solution** — for `d ≥ 2` and `k > 0`, `∫ Φ_k (Δφ + k²φ) = −φ(0)` for every compactly supported `C²` function `φ`, so `(Δ + k²)Φ_k = −δ₀` ([`integral_helmholtzKernel_mul_helmholtz`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Helmholtz/Distribution.html#TauCeti.integral_helmholtzKernel_mul_helmholtz)).
- **Green's representation outside a sphere** — a radiating solution on `|y| > R₀` equals, at every `x` beyond a sphere `S_r` with `r > R₀`, the boundary integral of `u ∂_n Φ_k(x − ·) − ∂_n u Φ_k(x − ·)` over that sphere. Consequently [a radiating solution on the whole space vanishes](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Helmholtz/Representation.html#TauCeti.IsHelmholtzOn.eq_zero_of_isRadiating) ([`eq_integral_sphere_helmholtzKernel`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Helmholtz/Representation.html#TauCeti.IsHelmholtzOn.eq_integral_sphere_helmholtzKernel)).
- **Far-field asymptotics of the kernel** — uniformly for `y` in a bounded set, `Φ_k(x − y) = γ_d e^(ik|x|) |x|^(−(d−1)/2) (e^(−ik x̂·y) + O(1/|x|))`, and the Sommerfeld residual of `Φ_k(x − y)` is `O(|x|^(−(d+1)/2))` ([`isBigO_helmholtzKernel_sub_sub_farFieldConst_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Helmholtz/Infinity.html#TauCeti.isBigO_helmholtzKernel_sub_sub_farFieldConst_mul), [`isBigO_radialDeriv_helmholtzKernel_sub_sub`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Helmholtz/Infinity.html#TauCeti.isBigO_radialDeriv_helmholtzKernel_sub_sub)).
- **The limiting mean square of a radiating solution** — for `k ≠ 0`, `∫_(S_r) |u|²` tends to the imaginary flux divided by `k`, which is the analytic input to Rellich's lemma ([`tendsto_integral_norm_sq`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Helmholtz/Radiation.html#TauCeti.IsHelmholtzOn.tendsto_integral_norm_sq)).
- **Analyticity of Helmholtz solutions** — every classical solution on an open set is real analytic. The proof lifts `u` to a harmonic function one dimension up instead of going through the integral representation ([`analyticOnNhd`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Helmholtz/Analytic.html#TauCeti.IsHelmholtzOn.analyticOnNhd)).

### Notable definitions and infrastructure

- **The fundamental solution** [`helmholtzKernel`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Helmholtz/Kernel.html#TauCeti.helmholtzKernel), `(i/4)(k/(2π|x|))^ν H⁽¹⁾_ν(k|x|)`. It now also has an explicit derivative, and it is shown to be even and radial.
- **The Sommerfeld radiation condition** [`IsRadiating`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Helmholtz/Radiation.html#TauCeti.IsRadiating). With the solution predicate [`IsHelmholtzOn`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Helmholtz/Basic.html#TauCeti.IsHelmholtzOn), it is the language of every later statement.
- **The far-field constant** [`farFieldConst`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Helmholtz/Infinity.html#TauCeti.farFieldConst) `γ_d`, which is nonzero for `k > 0`, `1/(4π)` in space and `e^(iπ/4)/√(8πk)` in the plane. Beside it sit the uniform far-field expansions of `|x − y|` in [FarFieldDistance](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/FarFieldDistance.html#TauCeti.isBigO_norm_sub_sub_norm_sub_inner). Together they are what the far-field pattern of §1.4 needs.

### Roadmap coverage

Layer 1 is partial.
- §1.1 lacks only two items. The comparison with the Newtonian kernel is missing, and the index has no `newtonKernel`. Local integrability of `Φ_k` and `∇Φ_k` has no lemma of its own, although the distributional equation is proved.
- §1.2 has analyticity and the boundary measure of a ball. It does not have the rescaling formula `R^(d−1)∫f(Rω)dσ`, Green's identities on `C²` domains, or the interior representation. The only Green identity is the one on spherical shells.
- §1.3 is done for radiation, the mean square and the radiation of the translated kernel. The `y`-derivatives of the kernel up to order two are missing, and the exterior representation exists only with a sphere as boundary.
- §1.4 has the constant `γ_d` and the kernel asymptotics without `y`-derivatives. The index has no `farField` and no far-field theorem for a general radiating solution.

Layers 2–11 are untouched. Searches found nothing for solid harmonics, spherical or regular waves, Rellich's lemma in this sense, Helmholtz layer potentials, Brakhage–Werner or Burton–Miller, the Lippmann–Schwinger equation, Herglotz wave functions, or time-harmonic Maxwell.

## The frontier

- **The far-field pattern (§1.4)**: define `farField` and prove that a radiating solution outside a ball has one. It should be given by `γ_d ∫_(S_R)(u ∂_r e^(−ik x̂·y) − ∂_r u e^(−ik x̂·y))`. The sphere representation and the kernel asymptotics are in place, so what remains is to insert one into the other.
- **Derivatives of the kernel in the pole (§§1.3–1.4)**: radiation and far-field asymptotics of `∂^β_y Φ_k(x − y)` for `|β| ≤ 2`. These are needed for the far field of `∂_v u`. The large-argument Hankel bounds for consecutive orders are the starting point.
- **Green's identities on `C²` domains (§1.2)**: the interior and exterior identities. Then come the interior representation and the exterior representation with `∂D` in place of a sphere. The parallel-set approximation and the divergence theorem from BoundaryIntegralEquationsAndBoundaryElements remain.
- **Comparison with the Newtonian kernel (§1.1)**: derivative bounds on `Φ_k − Φ_N` for `j ≤ 3`. Layer 4 needs them for weak singularity. They require a Newtonian kernel in every dimension and the Bessel series expansions.
- **Rellich's lemma (§3.1)**: its mean-square input exists. It still needs solid harmonics and the spherical-wave functions of Layer 2.1.
