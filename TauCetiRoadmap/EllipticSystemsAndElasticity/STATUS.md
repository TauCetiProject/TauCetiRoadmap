<!--tauceti-status:v1 {"roadmap":"EllipticSystemsAndElasticity","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"change of variables (§1.1); Gårding for uniformly continuous coefficients (§1.3); coercive Dirichlet problem and Fredholm alternative (§1.4)","state":"partial"},{"id":"Layer 2","remaining":"Lᵖ and higher-order Bogovskiĭ estimates (§2.2); the W^{k,p} right inverse of the divergence on Lipschitz domains (§2.3)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"elasticity tensors (§4.1); displacement, traction and mixed problems (§4.2); Betti for solutions and Clapeyron (§4.3); Kelvin's matrix (§4.4)","state":"partial"},{"id":"Layer 5","remaining":"Kolosov stress formulas and completeness (§5.3); Cosserat elasticity (§5.1); plane strain, plane stress, Airy (§5.2)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"1c94267568ccaed9824edbc66875af9fd93c6795f15973adf2aa9b462d90c7e8","roadmap":"EllipticSystemsAndElasticity","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: EllipticSystemsAndElasticity

This file documents the status of the EllipticSystemsAndElasticity roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is mostly built: the algebra of ellipticity, the null Lagrangians, Hadamard's condition and Gårding's inequality for constant and for Legendre coefficients are proved. The change of variables, the uniformly continuous case of Gårding and the weak Dirichlet problem are still open. Bogovskiĭ's formula and its `L²` estimate exist (Layer 2), Kolosov's formulas and the plane stress law are in (Layer 5), and Layer 4 has only the symmetry of the energy form. Layers 3 and 6–10 have not begun.

### Named results

- **Gårding's inequality for constant coefficients** ([`garding_of_constant`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/EllipticSystem/Garding.html#TauCeti.PDE.garding_of_constant)). A constant Legendre–Hadamard tensor with constant `λ` gives `∫_Ω A∇u : ∇u ≥ λ‖∇u‖²` on `H¹₀(Ω)^N` for every open `Ω`, and `λ` [is optimal](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/EllipticSystem/Garding.html#TauCeti.PDE.legendreHadamard_of_garding).
- **Gårding's inequality under the Legendre condition** ([`garding_systemEnergyForm_self_of_legendre`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/EllipticSystem/Garding.html#TauCeti.PDE.garding_systemEnergyForm_self_of_legendre)). It holds for measurable coefficients with bounded `A` and `c`, with `β` depending only on `λ`, `M`, `N` and `d` [in the entrywise form](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/EllipticSystem/Garding.html#TauCeti.PDE.exists_garding_of_legendre).
- **Hadamard's necessary condition** ([`IsOpen.hadamard_legendreHadamard`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/EllipticSystem/Hadamard.html#IsOpen.hadamard_legendreHadamard)). At a minimizer of `∫F(∇u)`, the Hessian `D²F(∇u(x))` satisfies the Legendre–Hadamard inequality with `λ = 0`.
- **Bogovskiĭ's formula** ([`trace_fderiv_bogovskiiField_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/FundamentalSolution/Divergence/Bogovskii/Basic.html#TauCeti.trace_fderiv_bogovskiiField_eq)). For a weight of integral one and a datum `f` of integral zero, `div B_w f = f`. The field [stays inside](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/FundamentalSolution/Divergence/Bogovskii/Basic.html#TauCeti.tsupport_bogovskiiField_subset) a domain that is star-shaped about the support of the weight.
- **Kolosov's formulas** ([`planeLameOperator_kolosov`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Elasticity/Kolosov.html#TauCeti.planeLameOperator_kolosov)). For holomorphic `φ, ψ`, `2μ(u₁ + iu₂) = κφ − z conj φ′ − conj ψ` solves the homogeneous plane Lamé system.

### Notable definitions and infrastructure

- **The energy form of a system** ([`systemEnergyForm`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/EllipticSystem/EnergyForm.html#TauCeti.PDE.systemEnergyForm)). This is `∫_Ω (A∇u : ∇v + b ∂u · v + c u · v)` on `H¹(Ω)^N`, [bundled](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/EllipticSystem/EnergyForm.html#TauCeti.PDE.systemEnergyFormL) as a continuous bilinear map. Every Gårding statement is phrased with it, and so will the Dirichlet, displacement and traction problems be.
- **Bogovskiĭ's field and its derivative calculus** ([`bogovskiiField`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/FundamentalSolution/Divergence/Bogovskii/Basic.html#TauCeti.bogovskiiField)). Derivatives [move into the weight](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/FundamentalSolution/Divergence/Bogovskii/Basic.html#TauCeti.fderiv_bogovskiiField_apply), including [to all orders](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/FundamentalSolution/Divergence/Bogovskii/Basic.html#TauCeti.iteratedFDerivAlong_bogovskiiField). That is the commutation the higher-order estimates of §2.2 need.
- **The plane Lamé stress** ([`planeLameStress`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Elasticity/Stress.html#TauCeti.planeLameStress)). The law is symmetric and invariant under rigid motions, and with the [Kolosov displacement](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Elasticity/Kolosov.html#TauCeti.kolosovDisplacement) and its gauge it is what §5.3's stress formulas will be stated about.

### Roadmap coverage

**Layer 1** is partial. §1.2 is done. §1.1 is done except for the change of variables under a `C¹` diffeomorphism. §1.3 lacks only Gårding for uniformly continuous coefficients (`exists_garding_of_uniformContinuousOn`). §1.4 has only the boundedness of the form: the coercive case and the Fredholm alternative (`fredholm_compatibility_system`) are absent.

**Layer 2** is partial. §2.1 is done: the formula, its smoothness and support, the derivative commutation and [the one-dimensional check](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/FundamentalSolution/Divergence/Bogovskii/Basic.html#TauCeti.bogovskiiField_real). §2.2 has only the [`L² → H¹` estimate](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/FundamentalSolution/Divergence/Bogovskii/L2.html#ContDiff.exists_eLpNorm_fderiv_bogovskiiField_le). §2.3 has the cover of a Lipschitz domain by [star-shaped patches with a common `L²` bound](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/FundamentalSolution/Divergence/Bogovskii/TestFunction.html#Set.IsLipschitzDomain.exists_finite_cover_divergenceCLM). The tree also holds the [`L²` inf-sup lifting](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/W1p/Divergence/RightInverse.html#Set.IsLipschitzDomain.exists_divergence_rightInverse), which the README assigns to MixedAndNonconformingFiniteElements. The `Lᵖ` and `W^{k,p}` bounds are missing.

**Layer 4** is partial, but only nominally. The README's named statement for Betti, [`systemEnergyForm_comm`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/EllipticSystem/EnergyForm.html#TauCeti.PDE.systemEnergyForm_comm), is in. There are no elasticity tensors, no displacement, traction or mixed problems, no Clapeyron and no Kelvin matrix.

**Layer 5** is partial. §5.3 has Kolosov's displacement formulas, the gauge and the stress law. Missing are its stress formulas, the completeness theorem, Cosserat elasticity (§5.1) and plane strain, plane stress and Airy (§5.2).

**Layers 3 and 6–10** are untouched. Searches find no Nečas or Korn inequality, Caccioppoli inequality for systems, De Giorgi counterexample or stationary Stokes theory on bounded domains.

## The frontier

- **Gårding for uniformly continuous coefficients** (§1.3). Freeze the coefficients on a partition of unity and apply the constant-coefficient inequality. This finishes §1.3.
- **The coercive Dirichlet problem and the Fredholm alternative** (§1.4). Both Gårding inequalities, the bounded bilinear form, Lax–Milgram and the compact embedding are in place. What remains is assembling them on `H¹₀(Ω)^N`.
- **`Lᵖ` and higher-order Bogovskiĭ estimates** (§2.2–§2.3). The `L²` bound, the derivative commutation and the local patches exist. The `Lᵖ` bound needs PDE §2.3's Calderón–Zygmund theorem. This is the entry point to Nečas, de Rham and Korn in Layer 3, and through them to Layers 4 and 10.
- **Kolosov's stress formulas and completeness** (§5.3). Write `σ₁₁ + σ₂₂ = 4 Re φ′` and `σ₂₂ − σ₁₁ + 2iσ₁₂ = 2(z̄φ″ + ψ′)` for the new stress law. Then prove `kolosov_muskhelishvili`, which needs primitives of holomorphic functions on discs.
- **Change of variables of the ellipticity conditions** (§1.1). This is the transformed tensor with Legendre–Hadamard constant `λ σ_min(DΦ)² / |det DΦ|`, which Layer 7's boundary flattening needs.
