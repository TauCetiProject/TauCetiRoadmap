<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsMotionGroupsBessel","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"rotAngle and its homomorphism property, exists_rotation_eq, the complex coordinate toComplex, and exists_polar","state":"partial"},{"id":"Layer 1","remaining":"the circle models T_R: representation law, realization, irreducibility, matrix elements, infinitesimal operators","state":"untouched"},{"id":"Layer 2","remaining":"Graf's addition theorem in polar form and the multiplication formulas of 2.2; only Neumann's special case has landed","state":"partial"},{"id":"Layer 3","remaining":"the Bessel form millerMatrix_eq_besselJ (3.2), Weisner's generating function (3.3), and the 0F1 addition formula (3.16)","state":"partial"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","remaining":"the Fourier picture of the quasi-regular representation, the Hankel transform with inversion and Plancherel, and fourier_radial","state":"untouched"},{"id":"Layer 6","remaining":"the spherical functions of (M(n), SO(n)) and their boundedness (6.2), and the plane-wave expansion in R^3 (6.3)","state":"partial"},{"id":"Layer 7","state":"unassessed"}],"readme_sha":"189303f56e81269e139053b60e32bea59db153a4118de8e8a013095bdf5de52b","roadmap":"SpecialFunctionsMotionGroupsBessel","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: SpecialFunctionsMotionGroupsBessel

This file documents the status of the SpecialFunctionsMotionGroupsBessel roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The first block of zonal Bessel results (6.1) is done, and so is most of Miller's `T₃` model (3.1). The polar coordinates of the plane motion group (0.1) are partial, and the only piece of Layer 2 is Neumann's addition theorem, proved analytically. Nothing has landed for the circle models of `M(2)` (Layer 1) or the Hankel transform (Layer 5), and this report cannot say whether anything landed for the hyperbola model or the contraction limits (Layers 4 and 7).

### Named results

- **Neumann's addition theorem**: `J_n(x + y) = Σ_k J_{n−k}(x) J_k(y)` over all integer `k`. It is proved through the Laurent coefficients of `exp(u z + v/z)`, not from the group law as Layer 2 intends. [`Complex.hasSum_besselJ_addition`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Generating.html#Complex.hasSum_besselJ_addition)
- **The Bessel generating function**: for integer `n`, `J_n(z)` is the degree-`n` Laurent coefficient of `exp((z/2)(t − 1/t))` on the punctured plane (DLMF 10.12.1). [`Complex.besselJ_int_eq_expLaurentCoeff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Generating.html#Complex.besselJ_int_eq_expLaurentCoeff)
- **The zonal Bessel function as a sphere mean**: `Ω_n(λ, |a|)` is the mean of `e^{iλ⟨a, ξ⟩}` over the unit sphere of `ℝⁿ`, for every complex `λ`. [`TauCeti.besselZonal_eq_integral_sphere`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Zonal/Sphere.html#TauCeti.besselZonal_eq_integral_sphere)
- **The Bessel form of the zonal function**: for `λ` in the slit plane and `r > 0`, `Ω_n(λ, r) = Γ(n/2)(2/(λr))^{n/2−1} J_{n/2−1}(λr)`. [`TauCeti.besselZonal_eq_gamma_mul_cpow_mul_besselJ_of_mem_slitPlane_of_pos`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Zonal/Basic.html#TauCeti.besselZonal_eq_gamma_mul_cpow_mul_besselJ_of_mem_slitPlane_of_pos)
- **The addition theorem for Miller's matrix elements**: `A_{lk}(gh) = Σ_j A_{lj}(g) A_{jk}(h)` on `T₃` (Miller (3.10)). [`TauCeti.T3.hasSum_millerMatrix_mul`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/T3.html#TauCeti.T3.hasSum_millerMatrix_mul)

### Notable definitions and infrastructure

- **Laurent coefficients of `exp(u z + v/z)`**: the coefficients come with absolute summability, the Laurent expansion on `ℂ \ {0}`, their `₀F₁` form, and the convolution identity for sums of parameters. Both the Bessel generating function and Miller's matrix elements are stated through them. [`TauCeti.expLaurentCoeff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Exp/Laurent.html#TauCeti.expLaurentCoeff)
- **Miller's group `T₃` and its multiplier representation**: the group law on `ℂ³` and the action `A(g)`, which satisfies the representation law. These are the setting for the Bessel form (3.2) and Weisner's identity (3.3). [`TauCeti.T3`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/T3.html#TauCeti.T3), [`TauCeti.T3.millerAction`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/T3.html#TauCeti.T3.millerAction)
- **The zonal Bessel function `Ω_n(λ, r)`**: it is entire in `λ` and analytic in `r`, and it satisfies the radial equation `Ω″ + ((n − 1)/r) Ω′ = −λ² Ω`. It is the input for the spherical functions of 6.2, the radial Fourier transform of 5.3 and the Gegenbauer limit of 7.2. [`TauCeti.besselZonal`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Zonal/Basic.html#TauCeti.besselZonal)

### Roadmap coverage

This is the first report on this roadmap, and its evidence covers only the latest window.

- **Layer 6** is partial. 6.1 is done: the Bessel form, the sphere integral, analyticity and the radial equation. Nothing has landed for 6.2 (the spherical functions of `(M(n), SO(n))` and the boundedness criteria) or 6.3 (the plane-wave expansion in `ℝ³`).
- **Layer 3** is partial. 3.1 is done except the explicit statement of Miller's `₀F₁` addition formula (3.16). 3.2's Bessel form and 3.3's Weisner identity are open.
- **Layer 0** is partial. The polar motion [`planePolar`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/MotionGroup/Polar.html#TauCeti.MotionGroup.planePolar) and both halves of the product law have landed, in vector rather than complex form. Still missing: `rotAngle` and its homomorphism property, the claim that every rotation is some `k_α`, the complex coordinate, and the claim that every motion has a polar form.
- **Layer 2** is partial only through Neumann's theorem, one of the special cases in 2.1. Graf's polar addition theorem and the multiplication formulas of 2.2 are open.
- **Layers 1 and 5** are untouched. Both build on material that first appears in this window.
- **Layers 4 and 7** are unassessed. Nothing for them appears in the evidence, but this report cannot rule out earlier work.

## The frontier

- **Bessel form of Miller's matrix elements** (`millerMatrix_eq_besselJ`, 3.2): rewrite `A_{lk}` at `b = rv/2`, `c = −r/(2v)` as `e^{(m₀+k)τ}(−v)^{l−k} J_{l−k}(−ωr)`. The rescaling lemma for the Laurent coefficients and the Bessel generating function are both in place.
- **Finish the polar coordinates** (0.1): add the angle map `rotAngle`, the complex coordinate `toComplex`, the claim that every rotation is some `k_α`, and `exists_polar`.
- **The circle models `T_R`** (1.1–1.2): `circleAction` with its representation law, Bessel's integral on the circle for complex `R`, and the closed form of the matrix elements. These need 0.1 and SpecialFunctionsGroupModels §§1.3, 2.6 and 3.1–3.2. Irreducibility for complex `R` is the hard part.
- **Radial Fourier transform on `ℝⁿ`** (`fourier_radial`, 5.3): now reachable by integrating 6.1's sphere mean over spheres in polar coordinates.
- **Weisner's generating function** (3.3): it needs SpecialFunctionsBessel 1.1 (every solution of Bessel's equation is a combination of `J` and `Y`) and 2.2 (`Y_n` is unbounded at `0`), together with 3.2.
