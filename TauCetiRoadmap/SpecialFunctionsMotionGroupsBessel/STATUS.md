<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsMotionGroupsBessel","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"equivalence classes of T_R, agreement with the sphere model, matrix elements of a realization and their Lie derivative","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"circle identity and direct integral (5.1); Hankel inversion, Plancherel and Laguerre eigenfunctions (5.2)","state":"partial"},{"id":"Layer 6","remaining":"classification of spherical functions, spherical transform, zonal matrix element (6.2); plane-wave expansion in R^3 (6.3)","state":"partial"},{"id":"Layer 7","remaining":"the normalized Gegenbauer limit C_l^p(cos(r/l))/C_l^p(1) → Ω_{2p+1}(1, r) for general p, proved only at p = (n−1)/2","state":"partial"}],"readme_sha":"c6a626743374749648f648cae7e807c02d03dd981e95b0de1e0c09e10a15e151","roadmap":"SpecialFunctionsMotionGroupsBessel","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: SpecialFunctionsMotionGroupsBessel

This file documents the status of the SpecialFunctionsMotionGroupsBessel roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0, 2 and 3 are done. Layer 7 is done except one generalization. The circle models `T_R` of Layer 1 now exist, with their irreducibility, but not yet their equivalence classes or their matrix elements as a representation. The Gel'fand pair (Layer 6) and the Hankel transform (Layer 5) are partial. The pseudo-Euclidean group `ISO(1,1)` (Layer 4) has not begun.

### Named results

- **Irreducibility of the circle models** — for every nonzero complex frequency `R`, every closed invariant subspace of a realization of `T_R` on `L²` of the circle is zero or everything. This includes the non-unitary models; a realization [is unitary exactly when `R` is real](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/MotionGroup/Realization.html#TauCeti.MotionGroup.IsCircleRealization.isUnitary_iff). [`TauCeti.MotionGroup.IsCircleRealization.irreducible`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/MotionGroup/Irreducible.html#TauCeti.MotionGroup.IsCircleRealization.irreducible)
- **Graf's addition theorem in polar form** — if `r e^{iφ} = r₁ + r₂ e^{iφ₂}`, then `e^{i(n−m)φ} J_{n−m}(Rr) = Σ_k J_{k−m}(Rr₁) J_{n−k}(Rr₂) e^{i(n−k)φ₂}` for every complex `R`. It is proved analytically, not through the circle models. [`Complex.hasSum_besselJ_polar_addition`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/PolarAddition.html#Complex.hasSum_besselJ_polar_addition)
- **Miller's addition formula for `₀F₁`** — his (3.16): the addition theorem for the matrix elements of `T₃`, written in terms of the regularized `₀F₁` and summed over all integers. It closes Layer 3. [`Complex.hasSum_regularizedHGFun_zero_addition`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/T3/Addition.html#Complex.hasSum_regularizedHGFun_zero_addition)
- **The contraction of Gegenbauer polynomials** — `(l!/Γ(2p + l)) C_l^p(cos(r/l)) → √π J_{p−1/2}(r) / ((2r)^{p−1/2} Γ(p))` for `Re p > 0` and real `r ≠ 0`. With the [contraction of Wigner's `d`-functions](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/WignerSmallD/Contraction.html#TauCeti.SU2.tendsto_wignerSmallD_besselJ), it gives both limits of Layer 7. [`Polynomial.tendsto_gegenbauer_besselJ`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/GegenbauerContraction.html#Polynomial.tendsto_gegenbauer_besselJ)
- **Bounded radial functions on `M(n)` are the positive-definite ones** — among the `φ_λ(a, k) = Ω_n(λ, |a|)`, the [bounded ones are those with real `λ`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/MotionGroup/Spherical.html#TauCeti.isBounded_range_motionSphericalFunction_iff), and these are exactly the positive-definite ones. [`TauCeti.posSemidef_motionSphericalFunction_iff_isBounded`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/MotionGroup/Spherical.html#TauCeti.posSemidef_motionSphericalFunction_iff_isBounded)

### Notable definitions and infrastructure

- **Realizations of the circle model** — a representation on `L²` that agrees almost everywhere with `f ↦ e^{iR⟨a, e(ψ)⟩} f(ψ − α)` and has continuous orbits. One [exists for every complex `R`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/MotionGroup/Realization.html#TauCeti.MotionGroup.exists_circleRealization), and it is unique. The [ladder identity in `L²`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/MotionGroup/Translation.html#TauCeti.MotionGroup.IsCircleRealization.hasDerivAt_translation_fourierLp) is what the equivalence classes will need next. [`TauCeti.MotionGroup.IsCircleRealization`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/MotionGroup/Realization.html#TauCeti.MotionGroup.IsCircleRealization)
- **The zonal Bessel function `Ω_n(λ, r)`** — the sphere mean of `e^{iλ⟨a, ξ⟩}`, now with [the bound `|Ω_n| ≤ 1` for real `λ`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Zonal/Sphere.html#TauCeti.norm_besselZonal_le_one). [`TauCeti.besselZonal`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Zonal/Basic.html#TauCeti.besselZonal)
- **The Hankel transform** `(H_ν φ)(R) = ∫₀^∞ φ(r) J_ν(Rr) r dr`, with the [Fourier transform of an angular mode](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/HankelTransform.html#TauCeti.fourier_angularMode) on the plane. [`TauCeti.hankelTransform`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/HankelTransform.html#TauCeti.hankelTransform)

### Roadmap coverage

- **Done:** Layers 0, 2 and 3.
- **Layer 7** is done except the normalized limit `C_l^p(cos(r/l))/C_l^p(1) → Ω_{2p+1}(1, r)`, which is proved only at `p = (n − 1)/2`, `n ≥ 2`, not for general `p`.
- **Layer 1** is partial. 1.1 has the representation law, the `L²` realization and its uniqueness, the unitarity range, `T_{−R} ≅ T_R` and irreducibility. It lacks the equivalence classes (`nonempty_intertwiner_iff`) and the agreement with the sphere model. 1.2 has Bessel's integral and the rotation weights, but not the closed-form matrix elements of a realization or their sign change. 1.3 has the ladder identity and the Casimir value, but not the Lie derivative of matrix elements.
- **Layer 5** is partial. 5.3 is done. 5.1 lacks the circle identity and the direct-integral decomposition. 5.2 has the definition and the angular-mode identity, but not inversion, Plancherel or the Laguerre eigenfunctions.
- **Layer 6** is partial. 6.1 is done. 6.2 has boundedness, the bound `1`, the parameter up to sign, and positive-definiteness among the `φ_λ`. It lacks the classification of spherical functions, the spherical transform and the zonal matrix element. 6.3, the plane-wave expansion in `ℝ³`, is untouched.
- **Layer 4** is untouched. A search found no hyperbola model and no Macdonald kernel.

## The frontier

- **Equivalence classes of `T_R`** (1.1): realizations of `T_R` and `T_{R'}` are intertwined exactly when `R'² = R²`. The ingredients of the README's route are proved.
- **Matrix elements of a realization** (1.2–1.3): `D_{mn}(g(r, φ; α)) = i^{n−m} e^{i(n−m)φ} e^{−inα} J_{n−m}(Rr)`, from Bessel's integral, then its sign change in `R` and its Lie derivative. The zonal matrix element of 6.2 follows at `m = n = 0`.
- **The circle identity** (5.1): on `|ξ| = ρ`, the Fourier transform intertwines the quasi-regular representation with `T_{−2πρ}`. Its ingredients now exist.
- **Spherical functions of `(M(n), SO(n))`** (6.2): every spherical function is some `φ_λ`, and each `φ_λ` satisfies the functional equation. This needs SpecialFunctionsGroupModels §5.2.
- **Hankel inversion and Plancherel** (5.2) for real `ν > −1`, then the Laguerre eigenfunctions. These need SpecialFunctionsBessel 6.2 and 11.2 and LaguerreJacobi §§1.1 and 2.4.
