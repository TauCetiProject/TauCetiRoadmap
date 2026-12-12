<!--tauceti-status:v1 {"roadmap":"ComplexHessianEquations","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30","ts":"2026-12-09T14:54:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"integration identity for i∂∂̄u ∧ Θ, Kähler invariance, the Hessian instance, Kähler formulas for c, the energy E_t","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"Kähler Laplacian under dω = 0 with integration by parts, Hölder invertibility, Poincaré and Sobolev, L¹ bounds","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"a48702ccf02e1b4a7f48f27a1017c6b4efc4663eff68ad636d8979271ac9d5ee","roadmap":"ComplexHessianEquations","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30"}-->
# Status: ComplexHessianEquations

This file documents the status of the ComplexHessianEquations roadmap up until `03c4c88` (2026-12-09T14:54:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The finite-dimensional theory (Layers 1–2) is done, and so is uniqueness of solutions (Layer 4). The equation on a compact Hermitian manifold (Layer 3) is stated, and its Monge–Ampère instance is now proved, but its integration identities, Hessian instance and energy are missing. Linear analysis (Layer 5) has only a pointwise start. Yau's theorem, exponential integrability and the `L^∞` estimates (Layers 6–8) have not begun.

### Named results

- **Uniqueness of normalized solutions** — on a compact connected complex manifold with a Hermitian metric, two normalized solutions `(c, φ)` and `(c', ψ)` of `f(λ[χ + i∂∂̄φ]) = c·e^F` for an admissible pair with convex cone satisfy `c = c'` and `φ = ψ` ([`IsNormalizedSolution.unique`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/HessianEquation/Uniqueness.html#TauCeti.IsNormalizedSolution.unique)).
- **Gårding's theorem** — for a polynomial hyperbolic of degree `m` in a direction `a`, the Gårding cone is convex and the same for every direction inside it, and `p^{1/m}` is concave on it ([`concaveOn_rpow`](https://taucetiproject.org/docs/TauCeti/Analysis/MvPolynomial/Hyperbolic/Concave.html#MvPolynomial.IsHyperbolic.concaveOn_rpow)). For `σ_k` the cone is `Γ_k` ([`gardingCone_esymm_eq_hessianCone`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/FullyNonlinear/HessianCone.html#TauCeti.gardingCone_esymm_eq_hessianCone)).
- **Lewis's theorem** — a spectral function `A ↦ f(λ(A))` of a symmetric `f` is differentiable at a Hermitian matrix exactly when `f` is differentiable at `λ(A)`, and `C¹` on a spectral domain exactly when `f` is ([`differentiableAt_spectralFunction_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/SpectralFunction/Basic.html#Matrix.differentiableAt_spectralFunction_iff), [`contDiffOn_spectralFunction_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/SpectralFunction/ContDiff.html#Matrix.contDiffOn_spectralFunction_iff)).
- **The complex Monge–Ampère equation as a Hessian equation** — on a Hermitian manifold of positive dimension `n`, `(c, φ)` is a normalized solution for the geometric-mean pair on `Γ_n` exactly when `χ_φ > 0`, `χ_φ^n = c^n e^{nF} ω^n` and `sup φ = 0` ([`isNormalizedSolution_prod_rpow_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/HessianEquation/MongeAmpere.html#TauCeti.isNormalizedSolution_prod_rpow_iff)).
- **The structural constant of the Hessian pair** — `(σ_k^{1/k}, Γ_k)` is an admissible pair whose partial derivatives have product at least `(binom(n, k)^{1/k}/n)^n`, with equality at `(1, …, 1)` ([`hasStructuralConstant_esymm_rpow`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/FullyNonlinear/HessianCone/Pair.html#TauCeti.hasStructuralConstant_esymm_rpow)).

### Notable definitions and infrastructure

- **Admissible pairs and the structural condition** [`IsAdmissiblePair`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/FullyNonlinear/AdmissiblePair.html#TauCeti.IsAdmissiblePair) give one interface for the Monge–Ampère, Laplace, Hessian and quotient pairs, so every global theorem is proved once for all of them.
- **Normalized solutions** [`IsNormalizedSolution`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/HessianEquation.html#TauCeti.IsNormalizedSolution), with the integral [`formPowIntegral`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/FormPowIntegral.html#TauCeti.formPowIntegral) and the formula for `c^n` as a volume average. Layers 4–8 are stated in these terms.
- **The eigenvalue function** [`relEigenvalueFunction`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/EigenvalueFunction.html#TauCeti.relEigenvalueFunction), the sorted vector `λ_ω[χ + i∂∂̄φ](x)`, lets the matrix theory of Layer 1 act on the manifold. It is now tied to wedge powers: `χ_φ^n` is the product of these eigenvalues times `ω^n` ([`wedgePow_add_ddbarForm_eq_prod_smul`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/EigenvalueFunction/TopPower.html#TauCeti.SmoothTwoForm.Compatible.wedgePow_add_ddbarForm_eq_prod_smul)).

### Roadmap coverage

Layers 1, 2 and 4 are done: the spectral calculus with Lewis's `C¹` clause and the trace–determinant inequality; Newton–Maclaurin, Gårding's theorem, Hessian-quotient concavity and the §2.5 pairs with their constants; and the pointwise comparison with uniqueness. Layer 3 is partial. §3.1 is done. In §3.2 the form identities, their mixed versions, Gårding's mixed inequality and the Maclaurin form inequality are proved on a single inner product space; on the manifold only `ω^n = n!·dvol_g` and the top-power identity are in, and the integration identity `∫ i∂∂̄u ∧ Θ = ∫ u·i∂∂̄Θ` and Kähler invariance are not. §3.3 has the definitions, the formula for `c^n`, `Δ_ω φ > −tr_ω χ` and the Monge–Ampère instance, but not the Hessian instance or the Kähler formulas for the constant. §3.4 has the degenerating backgrounds, volumes and entropy bounds, but not the energy `E_t`. Layer 5 is partial only in the weakest sense: `2Δ_ω = Δ_g` at points where the complex structure is parallel. Layers 6–8 are untouched.

## The frontier

- **The Hessian instance** (§3.3) — `(σ_k^{1/k}, Γ_k)` solutions as `χ_φ^k ∧ ω^{n−k} = binom(n, k)⁻¹·c^k e^{kF} ω^n` with the positivity conditions for `j ≤ k`. This needs the intermediate form identities `χ_φ^k ∧ ω^{n−k}` carried over to manifold forms, as the top power now has been.
- **Integration identities on the manifold** (§3.2) — `∫ i∂∂̄u ∧ Θ = ∫ u·i∂∂̄Θ` for `C²` `u` and Kähler invariance of `∫ χ_φ^k ∧ ω^{n−k}`, by Stokes applied to smooth approximations. The Kähler formulas for `c` and the energy `E_t` (§3.4) wait on these.
- **The Kähler Laplacian** (§5.1) — `2Δ_ω = Δ_g` under `dω = 0` rather than pointwise parallelism, integration by parts, and constancy of harmonic functions. These open Layer 5 and, through it, Layer 7.
- **Hölder invertibility, Poincaré and Sobolev** (§§5.2–5.3) — these depend on external suppliers (PseudodifferentialOperators, RiemannianGeometry R5c), and they gate the estimates for Yau's theorem.
- **Exponential integrability** (Layer 7) — the local estimate concerns plurisubharmonic functions on a ball in `ℂⁿ`, so it does not wait on Layer 5. The global estimate does.
