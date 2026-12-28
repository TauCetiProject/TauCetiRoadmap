<!--tauceti-status:v1 {"roadmap":"EllipticSystemsAndElasticity","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"change of variables (§1.1); Gårding for uniformly continuous and Legendre coefficients (§1.3); coercive Dirichlet problem and Fredholm alternative (§1.4)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"Kolosov stress formulas and Kolosov–Muskhelishvili completeness (§5.3); Cosserat elasticity (§5.1); plane strain, plane stress, Airy (§5.2)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"1c94267568ccaed9824edbc66875af9fd93c6795f15973adf2aa9b462d90c7e8","roadmap":"EllipticSystemsAndElasticity","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: EllipticSystemsAndElasticity

This file documents the status of the EllipticSystemsAndElasticity roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is mostly built. The algebra of ellipticity, the null Lagrangians, Hadamard's necessary condition and Gårding's inequality for constant coefficients are all proved. Still open there are the change of variables, Gårding's inequality for variable coefficients and the weak Dirichlet problem. Layer 5 has Kolosov's formulas. Layers 2–4 and 6–10 have not begun.

### Named results

- **Gårding's inequality for constant coefficients** ([`garding_of_constant`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/EllipticSystem/Garding.html#TauCeti.PDE.garding_of_constant), [`legendreHadamard_of_garding`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/EllipticSystem/Garding.html#TauCeti.PDE.legendreHadamard_of_garding)) — a constant tensor satisfying the Legendre–Hadamard condition with constant `λ` gives `∫_Ω A∇u : ∇u ≥ λ‖∇u‖²` on `H¹₀(Ω)^N` for every open `Ω`, and on a nonempty `Ω` the constant `λ` is optimal.
- **Hadamard's necessary condition** ([`IsOpen.hadamard_legendreHadamard`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/EllipticSystem/Hadamard.html#IsOpen.hadamard_legendreHadamard)) — at a minimizer of `∫F(∇u)` the Hessian `D²F(∇u(x))` satisfies the Legendre–Hadamard inequality with `λ = 0`. It is proved from a general [second-variation inequality](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Variational/SecondVariation.html#IsLocalMin.integral_fderiv_fderiv_self_nonneg).
- **Null Lagrangians** ([`systemEnergyForm_const_eq_zero_of_antisymm`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/EllipticSystem/NullLagrangian.html#TauCeti.PDE.systemEnergyForm_const_eq_zero_of_antisymm), [`systemEnergyForm_eq_drift_of_antisymm`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/EllipticSystem/NullLagrangian.html#TauCeti.PDE.systemEnergyForm_eq_drift_of_antisymm)) — a constant tensor antisymmetric in the spatial indices gives the zero form on `H¹ × H¹₀`, and a `W^{1,∞}` one acts as a pure drift. So the Legendre–Hadamard condition belongs to the operator, while the Legendre condition belongs to the tensor that represents it.
- **Strong ellipticity of the isotropic tensor** ([`isotropicTensor_legendreHadamard_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/EllipticSystem/Legendre.html#TauCeti.PDE.isotropicTensor_legendreHadamard_iff)) — for `d ≥ 2` the best Legendre–Hadamard constant is `min(μ, λ + 2μ)`, while [no positive Legendre constant exists](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/EllipticSystem/Legendre.html#TauCeti.PDE.isotropicTensor_legendre_nonpos).
- **Kolosov's formulas** ([`planeLameOperator_kolosov`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Elasticity/Kolosov.html#TauCeti.planeLameOperator_kolosov)) — for holomorphic `φ, ψ`, `2μ(u₁ + iu₂) = κφ(z) − z conj φ′(z) − conj ψ(z)` solves the homogeneous plane Lamé system.

### Notable definitions and infrastructure

- **The energy form of a system** ([`systemEnergyForm`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/EllipticSystem/EnergyForm.html#TauCeti.PDE.systemEnergyForm)) — `B(u, v) = ∫_Ω (A∇u : ∇v + b ∂u · v + c u · v)` on `H¹(Ω)^N`, read through the weak [gradient matrix](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/EllipticSystem/EnergyForm.html#TauCeti.PDE.gradMatrix). It is [bundled](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/EllipticSystem/EnergyForm.html#TauCeti.PDE.systemEnergyFormL) as a continuous bilinear map, which is the boundedness that §1.4 opens with. Every later energy argument for systems will be stated with it.
- **The symbol of a coefficient tensor** ([`Matrix.systemSymbol`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/EllipticSystem/Legendre.html#Matrix.systemSymbol)) — `A(η)_{ij} = A^{αβ}_{ij} η_α η_β`. Through it the Legendre–Hadamard condition becomes a matrix lower bound, which then [extends to complex rank-one matrices](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/EllipticSystem/Legendre.html#TauCeti.PDE.legendreHadamard_complex) for the Fourier-side proof of Gårding.
- **The plane Lamé operator** ([`planeLameOperator`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Elasticity/Kolosov.html#TauCeti.planeLameOperator)) — `μΔu + (λ + μ)∇ div u` for `u : ℂ → ℂ`, with a Wirtinger-form computation that the completeness theorem of §5.3 can reuse.

### Roadmap coverage

Layer 1 is partial:

- **§1.1** is done except for the change of variables under a `C¹` diffeomorphism and the `Q_t` worked check. The null Lagrangians and the comparison of the two isotropic forms are proved.
- **§1.2** (Hadamard's condition) is done.
- **§1.3** has the constant-coefficient inequality and the optimality of its constant. Gårding for uniformly continuous coefficients (`exists_garding_of_uniformContinuousOn`) and under the Legendre condition (`exists_garding_of_legendre`) are absent.
- **§1.4** has only the boundedness of the form. The coercive case and the Fredholm alternative for systems are absent.

Layer 5 is partial: §5.3's Kolosov formulas are proved for the displacement. Its stress formulas, the Kolosov–Muskhelishvili completeness theorem, Cosserat elasticity (§5.1) and plane strain, plane stress and Airy's function (§5.2) are not there.

A search of the tree finds nothing for Layers 2, 3, 4 and 6–10: no Bogovskiĭ operator, Nečas or Korn inequality, strain or rigid-motion API, elasticity problems, Kelvin matrix, system regularity, De Giorgi counterexample or Stokes theory.

## The frontier

- **The coercive Dirichlet problem for constant coefficients** (§1.4) — `garding_of_constant`, the bounded bilinear form and the project's zero-boundary Poincaré inequality and Lax–Milgram are all in place. What remains is assembling them on `H¹₀(Ω)^N` for `b = 0` and `c` positive semidefinite.
- **Gårding's inequality for variable coefficients** (§1.3) — the Legendre case is PDE §4.1's absorption computation run for systems. The uniformly continuous case freezes coefficients on a partition of unity and applies the constant-coefficient inequality now proved. Either one unlocks the Fredholm alternative (`fredholm_compatibility_system`).
- **Change of variables of the ellipticity conditions** (§1.1) — the transformed tensor and its Legendre–Hadamard constant `λ σ_min(DΦ)² / |det DΦ|`. Layer 7's boundary flattening needs it.
- **Completeness of the Kolosov–Muskhelishvili representation** (§5.3) — the stress formulas and `kolosov_muskhelishvili`, via the holomorphy of `(λ + 2μ) div u + iμ curl u`. This needs primitives of holomorphic functions on discs.
- **Bogovskiĭ's formula on star-shaped domains** (§2.1) — independent of Layer 1, and the entry point to Nečas, de Rham, Korn and Stokes. Nothing exists yet.
