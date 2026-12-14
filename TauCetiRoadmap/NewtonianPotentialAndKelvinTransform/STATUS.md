<!--tauceti-status:v1 {"roadmap":"NewtonianPotentialAndKelvinTransform","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Bôcher's theorem (2.2) and positive harmonic functions on the punctured space (2.3)","state":"partial"},{"id":"Layer 3","remaining":"the limit at infinity of harmonic functions bounded on one side (3.1), which needs Bôcher's theorem","state":"partial"},{"id":"Layer 4","remaining":"the shell theorem on the shell and in max form, Newton's theorem for general radial densities, Gauss's law on spheres","state":"partial"},{"id":"Layer 5","state":"done"}],"readme_sha":"5963198ae83d26fdfd607454f43b4a06369a506804d1807c53b538d4d05f0813","roadmap":"NewtonianPotentialAndKelvinTransform","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: NewtonianPotentialAndKelvinTransform

This file documents the status of the NewtonianPotentialAndKelvinTransform roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Kelvin transform (Layer 1) and the multipole expansion (Layer 5) are done, and so is the exterior Dirichlet problem. Removable singularities and Newton's shell theorem off the shell are also done. Still missing: Bôcher's theorem and everything that depends on it, Gauss's law, the general radial form of Newton's theorem, and the shell theorem on the shell itself.

### Named results

- **The Laplacian of the Kelvin transform** — away from the origin, `Δ K[f](x) = ‖x‖^(−n−2) Δf(x*)`, in every dimension ([`laplacian_kelvinTransform`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Harmonic/Kelvin.html#TauCeti.laplacian_kelvinTransform)), so `K[f]` is harmonic at `x` exactly when `f` is harmonic at the inverse point ([`harmonicAt_kelvinTransform_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Harmonic/Kelvin.html#TauCeti.harmonicAt_kelvinTransform_iff)).
- **Removable singularities under subfundamental growth** — in dimension at least three, a function harmonic near `a` except at `a`, with `‖x − a‖^(n−2) u(x) → 0`, extends harmonically across `a` ([`exists_harmonicOnNhd_eqOn_of_tendsto`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Harmonic/RemovableSingularity.html#TauCeti.exists_harmonicOnNhd_eqOn_of_tendsto)).
- **The exterior Dirichlet problem** — in dimension at least three, continuous data on the unit sphere has a harmonic extension to the exterior that vanishes at infinity, and that extension is unique on `‖x‖ ≥ 1` ([`exteriorDirichlet`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Harmonic/ExteriorDirichlet.html#TauCeti.exteriorDirichlet)).
- **Newton's shell theorem, off the shell** — a uniform spherical shell acts outside as a point mass at its centre ([`integral_toSphere_newtonianKernel_sub_smul_of_lt_norm`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/FundamentalSolution/Euclidean/BallPotential.html#TauCeti.integral_toSphere_newtonianKernel_sub_smul_of_lt_norm)), and its potential is constant inside ([`integral_toSphere_newtonianKernel_sub_smul_of_norm_lt`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/FundamentalSolution/Euclidean/BallPotential.html#TauCeti.integral_toSphere_newtonianKernel_sub_smul_of_norm_lt)).
- **The exterior multipole expansion** — outside the support of a density, its potential is the convergent sum of `‖x‖^(−(l+1))` times its Legendre moments ([`hasSum_multipole`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/FundamentalSolution/Euclidean/Multipole/Legendre.html#TauCeti.hasSum_multipole)). It rests on the Legendre expansion of the inverse distance ([`hasSum_inv_norm_sub_legP`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/FundamentalSolution/Euclidean/Multipole/Legendre.html#TauCeti.hasSum_inv_norm_sub_legP)).

### Notable definitions and infrastructure

- [`kelvinTransform`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Harmonic/Kelvin.html#TauCeti.kelvinTransform), together with the fact that it is an involution and preserves positivity, is the bridge that will carry Bôcher's theorem from a punctured ball to a neighbourhood of infinity. Already present is the step that [closes off a harmonic end](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Harmonic/Kelvin.html#TauCeti.harmonicOnNhd_update_kelvinTransform) when `‖x‖^(n−2) f(x)` has a limit at infinity.
- [`IsExteriorDirichletSolution`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Harmonic/ExteriorDirichlet.html#TauCeti.IsExteriorDirichletSolution) packages the exterior problem. Its decay condition at infinity is exactly what rules out the non-uniqueness example `1 − ‖x‖^(2−n)`.
- [The bound `|Pₙ(x)| ≤ 1`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Legendre/SchlafliLaplace.html#Real.abs_legP_le_one) gives the domination that justifies integrating the multipole series term by term. The Legendre roadmap had listed it without a Lean statement.

### Roadmap coverage

Layers 1 and 5 are done. Layer 2 is partial: removability (2.1) is proved, while Bôcher's theorem (2.2) and the classification of positive harmonic functions on `ℝⁿ ∖ {0}` (2.3) are not. Layer 3 is partial: the exterior Dirichlet problem (3.2) is proved, but the limit at infinity (3.1) is not. Layer 4 is partial. The shell theorem is proved for `‖x‖ ≠ R` but not on the shell `‖x‖ = R`, nor in the single `max(‖x‖, R)^(2−n)/(n−2)` form. For radial densities only the uniform ball is present, [outside](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/FundamentalSolution/Euclidean/BallPotential.html#TauCeti.setIntegral_ball_newtonianKernel_sub_of_le_norm_sub) and [inside](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/FundamentalSolution/Euclidean/BallPotential.html#TauCeti.setIntegral_ball_newtonianKernel_sub_of_norm_sub_le), and Gauss's law on spheres (4.3) is missing.

## The frontier

- **Bôcher's theorem (2.2)** — still missing entirely. The hard step is the spherical-mean lemma, which the README routes through radial test functions and the polar decomposition of Lebesgue measure because the divergence theorem on an annulus is not available. Harnack's inequality and the Poisson solution on balls are already pinned.
- **Newton's shell theorem on the shell (4.1)** — the case `‖x‖ = R`, by Fatou and dominated convergence from the inside case, plus the statement as one `max` formula. This is what 4.2 and 4.3 need.
- **Newton's theorem for radial densities (4.2)** — the general radial density. This needs the full 4.1 and the polar decomposition; only the uniform ball is proved.
- **Gauss's law on spheres (4.3)** — the flux of the potential of a `C¹` compactly supported density through any sphere equals minus the enclosed mass. This needs the full 4.1 for the Fubini bound.
- **The limit at infinity (3.1) and positive harmonic functions on the punctured space (2.3)** — both are short once Bôcher's theorem exists. 3.1 composes it with the Kelvin transform, and 2.3 adds a Liouville step from the pinned Harnack inequality.
