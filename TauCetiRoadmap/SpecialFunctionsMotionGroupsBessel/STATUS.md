<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsMotionGroupsBessel","to_sha":"a95df791fb4503b05fe4d06415952ec2dc2634cf","ts":"2026-12-25T13:38:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"agreement with the sphere model (circleAction_eq_motionAction), waiting on SpecialFunctionsGroupModels' motionAction","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"circle identity and direct integral (5.1); Hankel inversion, Plancherel, unitary extension and Laguerre eigenfunctions (5.2)","state":"partial"},{"id":"Layer 6","remaining":"classification of spherical functions, spherical transform, zonal matrix element (6.2); plane-wave expansion in R^3 (6.3)","state":"partial"},{"id":"Layer 7","remaining":"the normalized Gegenbauer limit C_l^p(cos(r/l))/C_l^p(1) → Ω_{2p+1}(1, r) for general p, proved only at p = (n−1)/2","state":"partial"}],"readme_sha":"c6a626743374749648f648cae7e807c02d03dd981e95b0de1e0c09e10a15e151","roadmap":"SpecialFunctionsMotionGroupsBessel","to_sha":"a95df791fb4503b05fe4d06415952ec2dc2634cf"}-->
# Status: SpecialFunctionsMotionGroupsBessel

This file documents the status of the SpecialFunctionsMotionGroupsBessel roadmap up until `a95df79` (2026-12-25T13:38:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0, 2 and 3 are done. Layer 1 is done except the agreement with the sphere model, and Layer 7 is done except one generalization. The Hankel transform (Layer 5) and the Gel'fand pair (Layer 6) are partial. The pseudo-Euclidean group `ISO(1,1)` (Layer 4) has not begun.

### Named results

- **Equivalence classes of the circle models** — for nonzero complex `R, R'`, realizations of `T_R` and `T_{R'}` are intertwined by a bounded operator with bounded inverse exactly when `R'² = R²`. It sits beside their [irreducibility](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/MotionGroup/Irreducible.html#TauCeti.MotionGroup.IsCircleRealization.irreducible) for every `R ≠ 0`, unitary or not. [`TauCeti.MotionGroup.IsCircleRealization.exists_continuousLinearEquiv_intertwines_iff`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/MotionGroup/Intertwiner.html#TauCeti.MotionGroup.IsCircleRealization.exists_continuousLinearEquiv_intertwines_iff)
- **Matrix elements of `T_R`** — for every realization, `D_{mn}(g(r, φ; α)) = i^{n−m} e^{i(n−m)φ} e^{−inα} J_{n−m}(Rr)`, with the [Lie derivative](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/MotionGroup/MatrixElement.html#TauCeti.MotionGroup.IsCircleRealization.hasDerivAt_matrixElement_mul_translation) along translations. [`TauCeti.MotionGroup.IsCircleRealization.matrixElement_planePolar`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/MotionGroup/MatrixElement.html#TauCeti.MotionGroup.IsCircleRealization.matrixElement_planePolar)
- **Graf's addition theorem in polar form** — if `r e^{iφ} = r₁ + r₂ e^{iφ₂}`, then `e^{i(n−m)φ} J_{n−m}(Rr) = Σ_k J_{k−m}(Rr₁) J_{n−k}(Rr₂) e^{i(n−k)φ₂}` for every complex `R`. It is proved analytically, not through the circle models. [`Complex.hasSum_besselJ_polar_addition`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/PolarAddition.html#Complex.hasSum_besselJ_polar_addition)
- **Miller's addition formula for `₀F₁`** — his (3.16), the addition theorem for the matrix elements of `T₃` written with the regularized `₀F₁`. It closes Layer 3. [`Complex.hasSum_regularizedHGFun_zero_addition`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/T3/Addition.html#Complex.hasSum_regularizedHGFun_zero_addition)
- **The contraction of Gegenbauer polynomials** — `(l!/Γ(2p + l)) C_l^p(cos(r/l)) → √π J_{p−1/2}(r) / ((2r)^{p−1/2} Γ(p))` for `Re p > 0`. With the [contraction of Wigner's `d`-functions](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/WignerSmallD/Contraction.html#TauCeti.SU2.tendsto_wignerSmallD_besselJ), it gives both limits of Layer 7. [`Polynomial.tendsto_gegenbauer_besselJ`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/GegenbauerContraction.html#Polynomial.tendsto_gegenbauer_besselJ)

### Notable definitions and infrastructure

- **Realizations of the circle model** — a representation on `L²` of the circle that agrees almost everywhere with `f ↦ e^{iR⟨a, e(ψ)⟩} f(ψ − α)` and has continuous orbits. One exists for every complex `R`, it is unique, and it [is unitary exactly when `R` is real](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/MotionGroup/Realization.html#TauCeti.MotionGroup.IsCircleRealization.isUnitary_iff). [`TauCeti.MotionGroup.IsCircleRealization`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/MotionGroup/Realization.html#TauCeti.MotionGroup.IsCircleRealization)
- **The zonal Bessel function `Ω_n(λ, r)`** — the sphere mean of `e^{iλ⟨a, ξ⟩}`. It carries the radial functions `φ_λ` on `M(n)`, whose [bounded members are exactly the positive-definite ones](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/MotionGroup/Spherical.html#TauCeti.posSemidef_motionSphericalFunction_iff_isBounded). [`TauCeti.besselZonal`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Zonal/Basic.html#TauCeti.besselZonal)
- **The Hankel transform** `(H_ν φ)(R) = ∫₀^∞ φ(r) J_ν(Rr) r dr`. For compactly supported data it now has the [Bessel operator rule](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/HankelTransform/Operational.html#Complex.hankelTransform_besselOperator_of_hasCompactSupport) `H_ν(Bf) = −k² H_ν f` and [rapid decay at infinity](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/HankelTransform/Decay.html#Complex.isBigO_hankelTransform_atTop), the first step towards inversion. [`TauCeti.hankelTransform`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/HankelTransform.html#TauCeti.hankelTransform)

### Roadmap coverage

- **Done:** Layers 0, 2 and 3.
- **Layer 1** is done except one target, the agreement with the sphere model (`circleAction_eq_motionAction`). A search found neither that statement nor SpecialFunctionsGroupModels' `motionAction` in the tree.
- **Layer 7** is done except the normalized limit `C_l^p(cos(r/l))/C_l^p(1) → Ω_{2p+1}(1, r)`. That limit is proved only at `p = (n − 1)/2`, `n ≥ 2`.
- **Layer 5** is partial, and 5.3 is done. 5.1 has the Fourier rule for moved functions and the cylindrical waves. It lacks the circle identity `fourier_comp_motionApply_circle` and the direct-integral decomposition. 5.2 has the definition, the angular-mode identity, the Bessel operator rule and the decay estimates. It lacks inversion, Plancherel, the unitary extension and the Laguerre eigenfunctions.
- **Layer 6** is partial, and 6.1 is done. 6.2 has boundedness, the parameter up to sign, and positive-definiteness among the `φ_λ`. It lacks the classification of spherical functions, the spherical transform and the zonal matrix element. 6.3, the plane-wave expansion in `ℝ³`, is untouched.
- **Layer 4** is untouched. A search found no hyperbola model.

## The frontier

- **The zonal matrix element** (6.2): `D_{00}(g) = J₀(R|a|)` for a realization of `T_R`. It is the case `m = n = 0` of the closed form already proved, so only the statement remains.
- **The circle identity** (5.1): on `|ξ| = ρ`, the Fourier transform carries the quasi-regular representation to `T_{−2πρ}`. The Fourier rule and the realizations it needs are in place.
- **Hankel inversion and Plancherel** (5.2) for real `ν > −1`. The decay step is done. What remains is the Gaussian regularization through Weber's second exponential integral and the approximate-identity limit, which need SpecialFunctionsBessel 6.2 and 11.2.
- **Spherical functions of `(M(n), SO(n))`** (6.2): every spherical function is some `φ_λ`. This needs SpecialFunctionsGroupModels §5.2.
- **Agreement with the sphere model** (1.1): this is blocked until SpecialFunctionsGroupModels' sphere model `motionAction` exists to compare with.
