<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsMotionGroupsBessel","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"rotAngle and its homomorphism property, exists_rotation_eq, the complex coordinate toComplex, and exists_polar","state":"partial"},{"id":"Layer 1","remaining":"the circle models T_R: representation law, realization, irreducibility, matrix elements, infinitesimal operators","state":"untouched"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the explicit statement of Miller's 0F1 addition formula (3.16) and its special cases","state":"partial"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","remaining":"the circle identity and direct-integral decomposition of 5.1, and the Hankel transform with inversion, Plancherel and Laguerre eigenfunctions (5.2)","state":"partial"},{"id":"Layer 6","remaining":"the spherical functions of (M(n), SO(n)) and their boundedness (6.2), and the plane-wave expansion in R^3 (6.3)","state":"partial"},{"id":"Layer 7","remaining":"the Gegenbauer contraction tendsto_gegenbauer_besselJ (7.2)","state":"partial"}],"readme_sha":"189303f56e81269e139053b60e32bea59db153a4118de8e8a013095bdf5de52b","roadmap":"SpecialFunctionsMotionGroupsBessel","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: SpecialFunctionsMotionGroupsBessel

This file documents the status of the SpecialFunctionsMotionGroupsBessel roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The group-law identities of Layer 2 are done. Miller's `T₃` (Layer 3) is done except one explicitly stated formula. The zonal Bessel functions (6.1), the radial Fourier transform (5.3) and the contraction of Wigner's `d`-functions (7.1) are in place. The polar coordinates of `M(2)` (Layer 0) are partial. The circle models of `M(2)` (Layer 1), the Hankel transform (5.2) and the spherical functions (6.2) have not begun.

### Named results

- **Graf's addition theorem in polar form** — if `r e^{iφ} = r₁ + r₂ e^{iφ₂}`, then `e^{i(n−m)φ} J_{n−m}(Rr) = Σ_k J_{k−m}(Rr₁) J_{n−k}(Rr₂) e^{i(n−k)φ₂}` for every complex `R`. It is proved analytically, not through the circle models that Layer 1 would supply. [`Complex.hasSum_besselJ_polar_addition`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/PolarAddition.html#Complex.hasSum_besselJ_polar_addition)
- **The multiplication formula** — `J_{n−m}(Rr₁) J_m(Rr₂)` is a mean over the circle `w = r₁ + r₂ e^{iφ₂}`. In the [radial form](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/PolarAddition.html#Complex.besselJ_mul_besselJ_eq_integral) it becomes an integral over `|r₁ − r₂| ≤ r ≤ r₁ + r₂`. [`Complex.integral_besselJ_circleMean`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/PolarAddition.html#Complex.integral_besselJ_circleMean)
- **Weisner's generating function** — `Σ_n Jₙ(x) tⁿ / Γ(m − n + 1) = (2 + xt)^m E_m(x² + 2x/t)` for complex `m` and `|xt| < 2`. Here `E_m` is the [entire Bessel function](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/J.html#Complex.besselJEntire), with `J_m(u) = u^m E_m(u²)`. [`Complex.hasSum_besselJ_weisner`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Weisner.html#Complex.hasSum_besselJ_weisner)
- **Contraction of Wigner's `d`-functions** — `d^l_{pq}(x/l) → J_{p−q}(x)` as `l → ∞`, with the [Mehler–Heine limit](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/WignerSmallD/Contraction.html#Polynomial.tendsto_eval_jacobi_zero_zero_cos_besselJ) `P_l(cos(x/l)) → J₀(x)` as the case `p = q = 0`. [`TauCeti.SU2.tendsto_wignerSmallD_besselJ`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/WignerSmallD/Contraction.html#TauCeti.SU2.tendsto_wignerSmallD_besselJ)
- **The Fourier transform of a radial function on `ℝⁿ`** — if `∫₀^∞ |φ(r)| r^{n−1} dr < ∞` and `ξ ≠ 0`, then `𝓕f(ξ) = 2π|ξ|^{1−n/2} ∫₀^∞ φ(r) J_{n/2−1}(2π|ξ|r) r^{n/2} dr`. It is obtained by integrating the zonal sphere mean. [`TauCeti.fourier_radial`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Zonal/Fourier.html#TauCeti.fourier_radial)

### Notable definitions and infrastructure

- **Laurent coefficients of `exp(u z + v/z)`** — Neumann's addition theorem, the Bessel generating function and Miller's matrix elements are all stated through these coefficients and their convolution identity. [`TauCeti.expLaurentCoeff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Exp/Laurent.html#TauCeti.expLaurentCoeff)
- **Miller's group `T₃` and its multiplier representation** — the matrix elements satisfy the addition theorem, and their [Bessel form](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/T3/Bessel.html#TauCeti.T3.millerMatrix_eq_besselJ) turns that theorem into Graf's and Neumann's addition theorems for integer order. [`TauCeti.T3`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/T3.html#TauCeti.T3)
- **The zonal Bessel function `Ω_n(λ, r)`** — the mean of `e^{iλ⟨a, ξ⟩}` over the unit sphere, with its Bessel form and radial equation. It feeds the radial Fourier transform now, and later the spherical functions of 6.2 and the Gegenbauer limit of 7.2. [`TauCeti.besselZonal`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Zonal/Basic.html#TauCeti.besselZonal)

### Roadmap coverage

- **Layer 2** is done, by the analytic route rather than through `T_R`. It includes the polar addition theorem and all its special cases, the multiplication formula, its radial form, and the agreement with Graf's theorem for integer order.
- **Layer 3** is done except one formula. 3.2's Bessel form and 3.3's Weisner identity have landed. What remains is the explicit statement of Miller's `₀F₁` addition formula (3.16).
- **Layers 0, 5, 6 and 7** are partial:
  - Layer 0 still lacks `rotAngle`, the complex coordinate and `exists_polar`.
  - In Layer 5, 5.3 is done. 5.1 has the Fourier rule for moved functions and the cylindrical waves, but not the circle identity or the direct-integral decomposition. 5.2 is untouched.
  - In Layer 6, 6.1 is done, while 6.2 and 6.3 are untouched.
  - In Layer 7, 7.1 is done. Nothing has been established here for the Gegenbauer contraction (7.2).
- **Layer 1** is untouched.
- **Layer 4** is unassessed. Nothing for the hyperbola model appears in the evidence, but earlier work cannot be ruled out.

## The frontier

- **Miller's `₀F₁` addition formula** (3.16): state the addition theorem at `τ = 0` in `₀F₁` form, with its special cases. The addition theorem and the `₀F₁` form of the elements are already proved, and this closes Layer 3.
- **Finish the polar coordinates** (0.1): add `rotAngle` and its homomorphism property, the claim that every rotation is some `k_α`, `toComplex`, and `exists_polar`. Layer 1 builds on these.
- **The circle models `T_R`** (1.1–1.3): the representation law, the `L²` realization, Bessel's integral on the circle, the closed-form matrix elements, and irreducibility for complex `R ≠ 0`. These need 0.1 and SpecialFunctionsGroupModels §§1.3, 2.6 and 3.1–3.2. They are also what the circle identity of 5.1 and the zonal matrix element of 6.2 wait on.
- **The Gegenbauer contraction** (7.2): `(l!/Γ(2p + l)) C_l^p(cos(r/l)) → √π J_{p−1/2}(r) / ((2r)^{p−1/2} Γ(p))`. It needs LaguerreJacobi's `gegenbauer` (§6.2), and 6.1 is already in place.
- **The Hankel transform** (5.2): inversion and Plancherel for every real `ν > −1`, and the Laguerre eigenfunctions. These need SpecialFunctionsBessel 6.2 and 11.2 and LaguerreJacobi §§1.1 and 2.4.
