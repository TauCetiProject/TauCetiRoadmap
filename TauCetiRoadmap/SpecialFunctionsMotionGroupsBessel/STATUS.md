<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsMotionGroupsBessel","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"exists_polar (every motion has a polar form) and the polar product law in the complex coordinate toComplex","state":"partial"},{"id":"Layer 1","remaining":"the circle models T_R: representation law, L² realization, irreducibility, equivalence classes, matrix elements of a realization, infinitesimal operators","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the explicit statement of Miller's 0F1 addition formula (3.16) and its special cases","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"the circle identity and direct-integral decomposition of 5.1, and the Hankel transform with inversion, Plancherel and Laguerre eigenfunctions (5.2)","state":"partial"},{"id":"Layer 6","remaining":"the spherical functions of (M(n), SO(n)) and their boundedness (6.2), and the plane-wave expansion in R^3 (6.3)","state":"partial"},{"id":"Layer 7","remaining":"the Gegenbauer contraction tendsto_gegenbauer_besselJ (7.2)","state":"partial"}],"readme_sha":"c6a626743374749648f648cae7e807c02d03dd981e95b0de1e0c09e10a15e151","roadmap":"SpecialFunctionsMotionGroupsBessel","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: SpecialFunctionsMotionGroupsBessel

This file documents the status of the SpecialFunctionsMotionGroupsBessel roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The group-law identities of Layer 2 are done, proved analytically. Miller's `T₃` (Layer 3) is done except one explicitly stated formula. The zonal Bessel functions (6.1), the radial Fourier transform (5.3) and the contraction of Wigner's `d`-functions (7.1) are in place. Layers 0 and 1 are partial: Layer 0 has the rotation angle, and Layer 1 has Bessel's integral but not yet the circle models `T_R`. The Hankel transform (5.2), the spherical functions (6.2) and the pseudo-Euclidean group (Layer 4) have not begun.

### Named results

- **Graf's addition theorem in polar form** — if `r e^{iφ} = r₁ + r₂ e^{iφ₂}`, then `e^{i(n−m)φ} J_{n−m}(Rr) = Σ_k J_{k−m}(Rr₁) J_{n−k}(Rr₂) e^{i(n−k)φ₂}` for every complex `R`. It is proved analytically, not through the circle models. [`Complex.hasSum_besselJ_polar_addition`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/PolarAddition.html#Complex.hasSum_besselJ_polar_addition)
- **The multiplication formula** — `J_{n−m}(Rr₁) J_m(Rr₂)` is a mean over the circle `w = r₁ + r₂ e^{iφ₂}`, with a [radial form](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/PolarAddition.html#Complex.besselJ_mul_besselJ_eq_integral) as an integral over `|r₁ − r₂| ≤ r ≤ r₁ + r₂`. [`Complex.integral_besselJ_circleMean`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/PolarAddition.html#Complex.integral_besselJ_circleMean)
- **Bessel's integral on the circle** — for complex `R`, the circle mean of `e^{iR⟨r e(φ), e(ψ)⟩} e^{inψ}` is `iⁿ e^{inφ} Jₙ(Rr)`. This is the one analytic input to the matrix elements of `T_R`. [`TauCeti.integral_exp_inner_fourier`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/PlaneWave.html#TauCeti.integral_exp_inner_fourier)
- **Weisner's generating function** — `Σ_n Jₙ(x) tⁿ / Γ(m − n + 1) = (2 + xt)^m E_m(x² + 2x/t)` for complex `m` and `|xt| < 2`. [`Complex.hasSum_besselJ_weisner`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Weisner.html#Complex.hasSum_besselJ_weisner)
- **Contraction of Wigner's `d`-functions** — `d^l_{pq}(x/l) → J_{p−q}(x)` as `l → ∞`. Its case `p = q = 0` is the Mehler–Heine limit `P_l(cos(x/l)) → J₀(x)`. [`TauCeti.SU2.tendsto_wignerSmallD_besselJ`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/WignerSmallD/Contraction.html#TauCeti.SU2.tendsto_wignerSmallD_besselJ)

### Notable definitions and infrastructure

- **The angle of a plane rotation** — a homomorphism from `SO(2)` to `ℝ/2πℤ` that determines the rotation. Every element of `SO(2)` is a rotation `k_α`. This is the angle the circle models use to act by `f ↦ f(· − α)`. [`Matrix.SpecialOrthogonalGroup.rotAngle`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SpecialOrthogonalGroup/FinTwo/Angle.html#Matrix.SpecialOrthogonalGroup.rotAngle)
- **Miller's group `T₃` and its multiplier representation** — the matrix elements satisfy the addition theorem. Their [Bessel form](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/T3/Bessel.html#TauCeti.T3.millerMatrix_eq_besselJ) turns that theorem into Graf's and Neumann's theorems for integer order. [`TauCeti.T3`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/T3.html#TauCeti.T3)
- **The zonal Bessel function `Ω_n(λ, r)`** — the mean of `e^{iλ⟨a, ξ⟩}` over the unit sphere, with its Bessel form and radial equation. It gives the [radial Fourier transform](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Zonal/Fourier.html#TauCeti.fourier_radial) and is what 6.2 and 7.2 will use. [`TauCeti.besselZonal`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Zonal/Basic.html#TauCeti.besselZonal)

### Roadmap coverage

- **Layer 2** is done.
- **Layer 3** is done except for the explicit statement of Miller's `₀F₁` addition formula (3.16).
- **Layers 0, 1, 5, 6 and 7** are partial:
  - **Layer 0.** It has the rotation angle with its homomorphism property, the fact that every rotation is some `k_α`, rotation as multiplication by `e^{iα}` in the complex coordinate, and the polar product law in real coordinates. It lacks `exists_polar` and the product law in the complex coordinate `toComplex`.
  - **Layer 1.** It has only Bessel's integral from 1.2. The circle models with their realization, irreducibility and equivalence classes (1.1), the matrix elements as statements about a realization, and the infinitesimal operators (1.3) are all absent.
  - **Layer 5.** 5.3 is done. 5.1 has the Fourier rule for moved functions and the cylindrical waves, but not the circle identity or the direct-integral decomposition. 5.2 is untouched.
  - **Layers 6 and 7.** 6.1 and 7.1 are done. 6.2, 6.3 and 7.2 are untouched.
- **Layer 4** is untouched. A search found no hyperbola model, `ISO(1,1)` realization or Macdonald kernel.

## The frontier

- **The circle models `T_R`** (1.1–1.2): define `circleAction` and prove its representation law and `L²` realization. With Bessel's integral and the rotation angle already proved, the closed-form matrix elements `D_{mn}(g(r, φ; α)) = i^{n−m} e^{i(n−m)φ} e^{−inα} J_{n−m}(Rr)` should follow. This needs SpecialFunctionsGroupModels §§1.3, 2.6 and 3.1. The circle identity of 5.1 and the zonal matrix element of 6.2 wait on it.
- **Finish the polar coordinates** (0.1): the polar form of every motion (`exists_polar`) and the translation part of the product law in the complex coordinate.
- **Miller's `₀F₁` addition formula** (3.16): state the `τ = 0` addition theorem in `₀F₁` form, with its special cases. The ingredients are proved, and this closes Layer 3.
- **The Gegenbauer contraction** (7.2): `(l!/Γ(2p + l)) C_l^p(cos(r/l)) → √π J_{p−1/2}(r) / ((2r)^{p−1/2} Γ(p))`. It needs LaguerreJacobi's `gegenbauer` (§6.2), and 6.1 is in place.
- **The Hankel transform** (5.2): inversion and Plancherel for every real `ν > −1`, and the Laguerre eigenfunctions. It needs SpecialFunctionsBessel 6.2 and 11.2 and LaguerreJacobi §§1.1 and 2.4.
