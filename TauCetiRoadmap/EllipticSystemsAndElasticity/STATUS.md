<!--tauceti-status:v1 {"roadmap":"EllipticSystemsAndElasticity","to_sha":"c3634970602cfda496efbee292a0eebe0784534c","ts":"2026-12-15T19:26:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.1 null Lagrangians and change of variables; Hadamard's condition (§1.2); Gårding for systems (§1.3); weak Dirichlet problem and Fredholm alternative (§1.4)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"1c94267568ccaed9824edbc66875af9fd93c6795f15973adf2aa9b462d90c7e8","roadmap":"EllipticSystemsAndElasticity","to_sha":"c3634970602cfda496efbee292a0eebe0784534c"}-->
# Status: EllipticSystemsAndElasticity

This file documents the status of the EllipticSystemsAndElasticity roadmap up until `c363497` (2026-12-15T19:26:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the opening section of Layer 1 has been built: the Legendre and Legendre–Hadamard conditions, the symbol and the isotropic tensor, in `TauCeti/Analysis/PDE/EllipticSystem/Legendre`. Nothing analytic has landed yet. There is no Gårding inequality for systems, no Bogovskiĭ operator, no Korn inequality and no elasticity problem, so Layers 2–10 have not begun.

### Named results

- **Invertibility of the symbol** ([`isUnit_det_systemSymbol`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/EllipticSystem/Legendre.html#TauCeti.PDE.isUnit_det_systemSymbol), [`l2_opNorm_inv_systemSymbol_le`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/EllipticSystem/Legendre.html#TauCeti.PDE.l2_opNorm_inv_systemSymbol_le)) — under the Legendre–Hadamard condition with constant `λ > 0`, the symbol `A(η)` is invertible for `η ≠ 0` with `‖A(η)⁻¹‖ ≤ (λ|η|²)⁻¹`.
- **The Legendre–Hadamard condition as a condition on the symbol** ([`legendreHadamard_iff_systemSymbol`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/EllipticSystem/Legendre.html#TauCeti.PDE.legendreHadamard_iff_systemSymbol)) — the condition says exactly that `ζ · A(η)ζ ≥ λ|ζ|²|η|²`. A companion result shows it depends only on the symmetric part `(A + Aᵀ)/2`.
- **Strong ellipticity of the isotropic tensor** ([`isotropicTensor_legendreHadamard_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/EllipticSystem/Legendre.html#TauCeti.PDE.isotropicTensor_legendreHadamard_iff)) — for `d ≥ 2` the Lamé tensor satisfies the Legendre–Hadamard condition with constant `c` exactly when `c ≤ min(μ, λ + 2μ)`, so `min(μ, λ + 2μ)` is the best constant.
- **Failure of the Legendre condition for the isotropic tensor** ([`isotropicTensor_legendre_nonpos`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/EllipticSystem/Legendre.html#TauCeti.PDE.isotropicTensor_legendre_nonpos)) — for `d ≥ 2` no positive Legendre constant exists, because the quadratic form vanishes on antisymmetric matrices. In dimension one the two conditions agree and both reduce to `c ≤ λ + 2μ`.
- **Legendre versus Legendre–Hadamard** ([`legendreHadamard_of_legendre`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/EllipticSystem/Legendre.html#TauCeti.PDE.legendreHadamard_of_legendre)) — the Legendre condition implies the Legendre–Hadamard condition with the same constant. The converse holds when every `N × d` matrix has rank at most one, which covers `N = 1` and `d = 1`.

### Notable definitions and infrastructure

- **The symbol of a coefficient tensor** ([`Matrix.systemSymbol`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/EllipticSystem/Legendre.html#Matrix.systemSymbol)) — the `N × N` matrix `A(η)_{ij} = A^{αβ}_{ij} η_α η_β`. Its entries are the tensor's bilinear form on rank-one matrices, which is how the Legendre–Hadamard condition is turned into matrix statements. The constant-coefficient Gårding inequality will need it.
- **The isotropic tensor** ([`isotropicTensor`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/EllipticSystem/Legendre.html#TauCeti.PDE.isotropicTensor)) — `Cξ = λ(tr ξ)I + μ(ξ + ξᵀ)`, with its symbol `μ|η|² I + (λ + μ)ηηᵀ` and the eigenvalues `μ|η|²` and `(λ + 2μ)|η|²` computed. This is the tensor that Layer 4's Lamé system and Kelvin's solution will use.

### Roadmap coverage

Layer 1 is partial. §1.1 is done except for two items. The first is the null Lagrangians: antisymmetric tensors `T` give zero form on `H¹ × H¹₀`. The second is the change of variables of the conditions under a `C¹` diffeomorphism. §1.1's worked checks (the forms `Q_t`, and the null-Lagrangian comparison of the two isotropic forms) are also absent. §1.2 (Hadamard's necessary condition), §1.3 (Gårding's inequality for systems) and §1.4 (the weak Dirichlet problem and the Fredholm alternative for systems) are not begun. The project has Gårding and Fredholm machinery for scalar equations and abstract bilinear forms, but none of it is stated for systems. A search of the tree finds nothing for Layers 2–10: no Bogovskiĭ operator, Nečas inequality, Korn inequality, elasticity tensor, Lamé operator, Kelvin matrix, Cosserat or plane elasticity, system regularity, De Giorgi counterexample, or Stokes well-posedness or Stokeslet.

## The frontier

- **Constant-coefficient Gårding inequality for systems** (`garding_of_constant`) — `∫ A∇u : ∇u ≥ λ‖∇u‖²` on `H¹₀(Ω)^N` via Plancherel. The symbol bound it needs is now proved. It still needs a system energy form on `κ → W1p0`, which does not exist yet.
- **Null Lagrangians** — the remaining core item of §1.1. The pointwise identity `T(ζ⊗η) : (ζ⊗η) = 0` is algebra of the kind just landed. The integral identity needs the density of test functions in `W1p0`.
- **Hadamard's necessary condition** (`hadamard_legendreHadamard`) — the rank-one test-map argument. It depends only on §1.1 and on Mathlib's Riemann–Lebesgue lemma.
- **Change of variables of the Legendre–Hadamard condition** — the transformed constant `λ σ_min(DΦ)² / |det DΦ|`. This is a matrix computation once the transformed tensor is defined.
- **Bogovskiĭ's formula on star-shaped domains** (§2.1) — independent of Layer 1, and the entry point to Nečas, de Rham, Korn and Stokes. Nothing exists yet.
