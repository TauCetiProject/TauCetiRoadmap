<!--tauceti-status:v1 {"roadmap":"NewtonianPotentialAndKelvinTransform","to_sha":"ad6103861cb942a2d428fa5809705027a3c65a73","ts":"2026-12-15T01:00:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Bôcher's theorem (2.2) and positive harmonic functions on the punctured space (2.3)","state":"partial"},{"id":"Layer 3","remaining":"the limit at infinity of harmonic functions bounded on one side (3.1), which needs Bôcher's theorem","state":"partial"},{"id":"Layer 4","remaining":"Gauss's law on spheres (4.3)","state":"partial"},{"id":"Layer 5","state":"done"}],"readme_sha":"a12d0cee83b44627cb30ed8b6f89ad5255b595dc7a6a2ed8efc593abdb5cbc48","roadmap":"NewtonianPotentialAndKelvinTransform","to_sha":"ad6103861cb942a2d428fa5809705027a3c65a73"}-->
# Status: NewtonianPotentialAndKelvinTransform

This file documents the status of the NewtonianPotentialAndKelvinTransform roadmap up until `ad61038` (2026-12-15T01:00:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Kelvin transform (Layer 1) and the multipole expansion (Layer 5) are done. So are removable singularities, the exterior Dirichlet problem, Newton's shell theorem in its full `max` form and Newton's theorem for radial densities. Three things are missing: Bôcher's theorem, the two results that depend on it (positive harmonic functions on `ℝⁿ ∖ {0}` and the limit at infinity), and Gauss's law on spheres.

### Named results

- **The Laplacian of the Kelvin transform** — away from the origin, `Δ K[f](x) = ‖x‖^(−n−2) Δf(x*)` in every dimension ([`laplacian_kelvinTransform`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Harmonic/Kelvin.html#TauCeti.laplacian_kelvinTransform)). So `K[f]` is harmonic at `x` exactly when `f` is harmonic at the inverse point ([`harmonicAt_kelvinTransform_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Harmonic/Kelvin.html#TauCeti.harmonicAt_kelvinTransform_iff)).
- **Newton's shell theorem** — for every `x` and `R ≥ 0`, the integral of `Gₙ(x − Rθ)` over the unit sphere is `max(‖x‖, R)^(2−n)/(n−2)`. Outside, a uniform shell acts as a point mass at its centre, and inside, its potential is constant ([`integral_newtonianKernel_sub_smul_sphere`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/FundamentalSolution/Euclidean/ShellPotential.html#TauCeti.integral_newtonianKernel_sub_smul_sphere)).
- **Newton's theorem for radial densities** — for `n ≥ 3` and an integrable radial density, the potential at `x` is the integral of the truncated kernel `(n(n−2)ωₙ)⁻¹ max(‖x‖, ‖y‖)^(2−n)` against the density ([`integral_newtonianKernel_mul_radial`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/FundamentalSolution/Euclidean/RadialPotential.html#TauCeti.integral_newtonianKernel_mul_radial)).
- **The exterior Dirichlet problem** — in dimension at least three, continuous data on the unit sphere has a harmonic extension to the exterior that vanishes at infinity, and the extension is unique on `‖x‖ ≥ 1` ([`exteriorDirichlet`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Harmonic/ExteriorDirichlet.html#TauCeti.exteriorDirichlet)).
- **The exterior multipole expansion** — outside the support of a density in `ℝ³`, its potential is the convergent sum of `‖x‖^(−(l+1))` times its Legendre moments ([`hasSum_multipole`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/FundamentalSolution/Euclidean/Multipole/Legendre.html#TauCeti.hasSum_multipole)).

### Notable definitions and infrastructure

- [`kelvinTransform`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Harmonic/Kelvin.html#TauCeti.kelvinTransform) is an involution and preserves positivity. It is the bridge that will carry Bôcher's theorem from a punctured ball to a neighbourhood of infinity. The step that [closes off a harmonic end](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Harmonic/Kelvin.html#TauCeti.harmonicOnNhd_update_kelvinTransform) when `‖x‖^(n−2) f(x)` has a limit at infinity is already in place.
- [Polar coordinates for integrability](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Constructions/HaarToSphere.html#TauCeti.integrable_iff_integrable_prod_toSphere): a function is integrable exactly when its transport to sphere times radius is. This turns the shell theorem into statements about solid densities, and the Fubini step of Gauss's law needs it too.
- [The bound `|Pₙ(x)| ≤ 1`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Legendre/SchlafliLaplace.html#Real.abs_legP_le_one) gives the domination that justifies integrating the multipole series term by term. The Legendre roadmap had listed it without a Lean statement.

### Roadmap coverage

Layers 1 and 5 are done. Layer 2 is partial: removability under subfundamental growth (2.1, [`exists_harmonicOnNhd_eqOn_of_tendsto`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Harmonic/RemovableSingularity.html#TauCeti.exists_harmonicOnNhd_eqOn_of_tendsto)) is proved. Bôcher's theorem (2.2) and the classification of positive harmonic functions on `ℝⁿ ∖ {0}` (2.3) are not. Layer 3 is partial: the exterior Dirichlet problem (3.2) is proved, but the limit at infinity (3.1) is not. Layer 4 is done except for Gauss's law on spheres (4.3). The shell theorem (4.1) now covers points on the shell and is stated in the single `max` form, and the radial-density theorem (4.2) is proved for general integrable radial densities. A search of the current declarations finds nothing for Bôcher's theorem, positive harmonic functions on the punctured space, the limit at infinity or Gauss's law for densities.

## The frontier

- **Gauss's law on spheres (4.3)** — the outward flux of the gradient of the potential of a `C¹` compactly supported density through any sphere is minus the enclosed mass. The full shell theorem and the integrability of the shell kernel are now in place. What remains is the README's route: Fubini to rewrite the spherical mean of the potential through 4.1, then differentiation under the integral in the radius.
- **Bôcher's theorem (2.2)** — nothing has landed yet. The hard step is the spherical-mean lemma. The divergence theorem on an annulus is not available, so the README routes the lemma through radial test functions and the polar decomposition of Lebesgue measure. Harnack's inequality and the Poisson solution on balls are already pinned.
- **The limit at infinity (3.1) and positive harmonic functions on the punctured space (2.3)** — both are short once Bôcher's theorem exists. 3.1 composes Bôcher's theorem with the Kelvin transform, and 2.3 adds a Liouville step from the pinned Harnack inequality.
