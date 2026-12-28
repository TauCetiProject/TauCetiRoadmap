<!--tauceti-status:v1 {"roadmap":"NewtonianPotentialAndKelvinTransform","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Bôcher's theorem (2.2) beyond its spherical-mean and Harnack lemmas, and positive harmonic functions on the punctured space (2.3)","state":"partial"},{"id":"Layer 3","remaining":"the limit at infinity of harmonic functions bounded on one side (3.1), which needs Bôcher's theorem","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"a12d0cee83b44627cb30ed8b6f89ad5255b595dc7a6a2ed8efc593abdb5cbc48","roadmap":"NewtonianPotentialAndKelvinTransform","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: NewtonianPotentialAndKelvinTransform

This file documents the status of the NewtonianPotentialAndKelvinTransform roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three layers are done: the Kelvin transform (Layer 1), Newton's theorems and Gauss's law (Layer 4) and the multipole expansion (Layer 5). So are removable singularities and the exterior Dirichlet problem. Bôcher's theorem is still missing, though its spherical-mean and Harnack lemmas are now proved, and so are the two results that depend on it: positive harmonic functions on `ℝⁿ ∖ {0}` and the limit at infinity.

### Named results

- **The Laplacian of the Kelvin transform** — away from the origin, `Δ K[f](x) = ‖x‖^(−n−2) Δf(x*)` in every dimension ([`laplacian_kelvinTransform`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Harmonic/Kelvin.html#TauCeti.laplacian_kelvinTransform)). So `K[f]` is harmonic at `x` exactly when `f` is harmonic at the inverse point ([`harmonicAt_kelvinTransform_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Harmonic/Kelvin.html#TauCeti.harmonicAt_kelvinTransform_iff)).
- **Newton's shell theorem** — for every `x` and `R ≥ 0`, the integral of `Gₙ(x − Rθ)` over the unit sphere is `max(‖x‖, R)^(2−n)/(n−2)`. A uniform shell therefore acts outside as a point mass at its centre and has constant potential inside ([`integral_newtonianKernel_sub_smul_sphere`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/FundamentalSolution/Euclidean/ShellPotential.html#TauCeti.integral_newtonianKernel_sub_smul_sphere)).
- **Gauss's law on spheres** — for `n ≥ 3` and a `C¹` compactly supported density, the outward flux of the gradient of its potential through any sphere is minus the enclosed mass, even when the sphere meets the support ([`flux_newtonianKernel_convolution_sphere`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/FundamentalSolution/Euclidean/GaussLaw.html#TauCeti.flux_newtonianKernel_convolution_sphere)). An [integrated form](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/FundamentalSolution/Euclidean/GaussLaw.html#TauCeti.hasDerivAt_integral_toSphere_newtonianKernel_convolution_add_smul) holds for every integrable density.
- **The exterior Dirichlet problem** — in dimension at least three, continuous data on the unit sphere has a harmonic extension to the exterior that vanishes at infinity, and that extension is unique on `‖x‖ ≥ 1` ([`exteriorDirichlet`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Harmonic/ExteriorDirichlet.html#TauCeti.exteriorDirichlet)).
- **The exterior multipole expansion** — outside the support of a density in `ℝ³`, its potential is the convergent sum of `‖x‖^(−(l+1))` times its Legendre moments ([`hasSum_multipole`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/FundamentalSolution/Euclidean/Multipole/Legendre.html#TauCeti.hasSum_multipole)).

### Notable definitions and infrastructure

- [`kelvinTransform`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Harmonic/Kelvin.html#TauCeti.kelvinTransform) is an involution and preserves positivity. It is the bridge that will carry Bôcher's theorem from a punctured ball to a neighbourhood of infinity.
- [Conservation of flux on a punctured ball](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/DivergenceTheorem/Ball.html#TauCeti.flux_sphere_eq_of_trace_fderiv_eq_zero): a `C¹` divergence-free field on `ball c R ∖ {c}` has the same flux through every sphere about `c`. This is the divergence-theorem step the README expected to lack, and it gives [the spherical-mean lemma](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Harmonic/Bocher.html#InnerProductSpace.HarmonicOnNhd.exists_integral_toSphere_eq_add_mul_rpow) for harmonic functions on a punctured ball.
- [The radial derivative of sphere integrals](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Constructions/HaarToSphere.html#ContDiff.hasDerivAt_integral_toSphere_add_smul): for a `C¹` function, the integral over the sphere of radius `r` has derivative `∫ Du(c + Rθ) θ dθ`. Gauss's law uses it, and so will any later argument that differentiates spherical means.

### Roadmap coverage

Layers 1, 4 and 5 are done. Layer 2 is partial. Removability under subfundamental growth (2.1, [`exists_harmonicOnNhd_eqOn_of_tendsto`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Harmonic/RemovableSingularity.html#TauCeti.exists_harmonicOnNhd_eqOn_of_tendsto)) is proved. Of Bôcher's theorem (2.2), the spherical-mean lemma (the source's 3.10) and [Harnack's inequality on spheres about a puncture](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Harmonic/Bocher.html#TauCeti.harnack_inequality_sphere_of_harmonicOnNhd_ball_sdiff_singleton) (3.11) are proved. The theorem itself, its 3.12 step and the classification of positive harmonic functions on `ℝⁿ ∖ {0}` (2.3) are not. Layer 3 is partial: the exterior Dirichlet problem (3.2) is proved, and the limit at infinity (3.1) is not. A search of the current declarations finds nothing for Bôcher's theorem, positive harmonic functions on the punctured space or the limit at infinity.

## The frontier

- **Bôcher's theorem (2.2)** — the spherical-mean and Harnack lemmas are in place. Two pieces remain. The first is the source's Lemma 3.12: a positive harmonic function on the punctured ball that tends to `0` at the sphere is `b(‖x‖^(2−n) − 1)`, proved by iterating the minimum principle. The second is the assembly through the Poisson solution on the ball and the rescaling back to `Ω`.
- **The limit at infinity (3.1)** — short once Bôcher's theorem exists: compose it with the Kelvin transform, which is done.
- **Positive harmonic functions on the punctured space (2.3)** — also waits only on Bôcher's theorem, plus a Liouville step from the pinned Harnack inequality.
