<!--tauceti-status:v1 {"roadmap":"ComplexHessianEquations","to_sha":"b31dc62b2a489c8c1f7904e3002eea3556927c88","ts":"2026-12-17T16:45:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"integration identity for i∂∂̄u ∧ Θ, Kähler invariance, the Kähler formulas for c, the energy E_t","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"Kähler Laplacian under dω = 0 with integration by parts, Hölder invertibility, Poincaré and Sobolev, L¹ bounds","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"a48702ccf02e1b4a7f48f27a1017c6b4efc4663eff68ad636d8979271ac9d5ee","roadmap":"ComplexHessianEquations","to_sha":"b31dc62b2a489c8c1f7904e3002eea3556927c88"}-->
# Status: ComplexHessianEquations

This file documents the status of the ComplexHessianEquations roadmap up until `b31dc62` (2026-12-17T16:45:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The finite-dimensional theory (Layers 1–2) is done, and so is uniqueness of solutions (Layer 4). The equation on a compact Hermitian manifold (Layer 3) is stated, and both its Monge–Ampère and Hessian instances are proved. Its integration identities, the Kähler formulas for the constant and the energy are still missing. Linear analysis (Layer 5) has only a pointwise start. Yau's theorem, exponential integrability and the `L^∞` estimates (Layers 6–8) have not begun.

### Named results

- **Uniqueness of normalized solutions** — on a compact connected complex manifold with a Hermitian metric, two normalized solutions of `f(λ[χ + i∂∂̄φ]) = c·e^F` for an admissible pair with convex cone coincide, constant and potential alike ([`IsNormalizedSolution.unique`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/HessianEquation/Uniqueness.html#TauCeti.IsNormalizedSolution.unique)).
- **The Monge–Ampère and `σ_k`-Hessian equations in wedge form** — for `1 ≤ k ≤ n`, `(c, φ)` solves the `(σ_k^{1/k}, Γ_k)` equation exactly when two things hold: `χ_φ^j ∧ ω^{n−j} > 0` for `j ≤ k`, and `χ_φ^k ∧ ω^{n−k} = binom(n, k)⁻¹ c^k e^{kF} ω^n` ([`isNormalizedSolution_esymm_rpow_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/HessianEquation/Hessian.html#TauCeti.isNormalizedSolution_esymm_rpow_iff)). The case `k = n` is the complex Monge–Ampère equation `χ_φ^n = c^n e^{nF} ω^n` ([`isNormalizedSolution_prod_rpow_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/HessianEquation/MongeAmpere.html#TauCeti.isNormalizedSolution_prod_rpow_iff)).
- **Gårding's theorem** — for a hyperbolic polynomial of degree `m`, the Gårding cone is convex and independent of the direction, and `p^{1/m}` is concave on it ([`concaveOn_rpow`](https://taucetiproject.org/docs/TauCeti/Analysis/MvPolynomial/Hyperbolic/Concave.html#MvPolynomial.IsHyperbolic.concaveOn_rpow)). For `σ_k` the cone is `Γ_k` ([`gardingCone_esymm_eq_hessianCone`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/FullyNonlinear/HessianCone.html#TauCeti.gardingCone_esymm_eq_hessianCone)).
- **Lewis's theorem** — for symmetric `f`, the spectral function `A ↦ f(λ(A))` is differentiable, or `C¹` on a spectral domain, exactly when `f` is ([`differentiableAt_spectralFunction_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/SpectralFunction/Basic.html#Matrix.differentiableAt_spectralFunction_iff), [`contDiffOn_spectralFunction_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Eigenvalues/SpectralFunction/ContDiff.html#Matrix.contDiffOn_spectralFunction_iff)).
- **The structural constant of the Hessian pair** — `(σ_k^{1/k}, Γ_k)` is an admissible pair. The product of its partial derivatives is at least `(binom(n, k)^{1/k}/n)^n`, with equality at `(1, …, 1)` ([`hasStructuralConstant_esymm_rpow`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/FullyNonlinear/HessianCone/Pair.html#TauCeti.hasStructuralConstant_esymm_rpow)).

### Notable definitions and infrastructure

- **Admissible pairs and the structural condition.** [`IsAdmissiblePair`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/FullyNonlinear/AdmissiblePair.html#TauCeti.IsAdmissiblePair) gives the Monge–Ampère, Laplace, Hessian and quotient pairs one interface, so each global theorem is proved once for all of them.
- **Normalized solutions** ([`IsNormalizedSolution`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/HessianEquation.html#TauCeti.IsNormalizedSolution)), together with the integral [`formPowIntegral`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/FormPowIntegral.html#TauCeti.formPowIntegral) and the formula for `c^n` as a volume average. Layers 4–8 are stated in these terms.
- **The eigenvalue function** [`relEigenvalueFunction`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/EigenvalueFunction.html#TauCeti.relEigenvalueFunction) lets the matrix theory of Layer 1 act on the manifold. Through the form identity `α^k ∧ ω^{n−k} = (k!(n−k)!/n!)·σ_k(λ_ω[α])·ω^n`, now proved for forms on the manifold ([`pairedWedge_wedgePow_wedgePow_eq_esymm_relEigenvalueFunction_mul`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/EigenvalueFunction/MixedPower.html#TauCeti.SmoothTwoForm.Compatible.pairedWedge_wedgePow_wedgePow_eq_esymm_relEigenvalueFunction_mul)), statements about eigenvalues become statements about wedge powers.

### Roadmap coverage

Layers 1, 2 and 4 are done: the spectral calculus with the trace–determinant inequality; Newton–Maclaurin, Gårding's theorem, Hessian-quotient concavity and the §2.5 pairs; the comparison principle and uniqueness.

Layer 3 is partial:

- **§3.1** is done.
- **§3.2:** the pure and mixed form identities, Gårding's mixed inequality and the Maclaurin form inequality are proved on a single inner product space. On the manifold, `ω^n = n!·dvol_g` and the identities for `α^n` and `α^k ∧ ω^{n−k}` are in. Two pieces are missing: the integration identity `∫ i∂∂̄u ∧ Θ = ∫ u·i∂∂̄Θ` and Kähler invariance.
- **§3.3** has the definitions, the formula for `c^n`, `Δ_ω φ > −tr_ω χ`, and both the Monge–Ampère and Hessian instances. It does not have the Kähler formulas for the constant.
- **§3.4** has the degenerating backgrounds, their volumes and the entropy bounds, but not the energy `E_t`.

Layer 5 is partial only in the weakest sense: `2Δ_ω = Δ_g` is proved at points where the complex structure is parallel. Layers 6–8 are untouched: no Yau theorem, exponential integrability estimate or `L^∞` bound appears in the tree.

## The frontier

- **Integration identities on the manifold** (§3.2): `∫ i∂∂̄u ∧ Θ = ∫ u·i∂∂̄Θ` for `C²` functions `u`, and Kähler invariance of `∫ χ_φ^k ∧ ω^{n−k}`. Both go through Stokes' theorem on smooth approximations.
- **The Kähler formulas for the constant and the energy** (§§3.3–3.4): `c^n = ∫ χ^n / ∫ e^{nF} ω^n`, its Hessian analogue, and `E_t`. The constant formulas wait on Kähler invariance; the form identities they need are in place.
- **The Kähler Laplacian** (§5.1): `2Δ_ω = Δ_g` under `dω = 0` rather than pointwise parallelism, integration by parts, and constancy of harmonic functions. These open Layer 5 and, through it, Layer 7.
- **Hölder invertibility, Poincaré and Sobolev** (§§5.2–5.3): these depend on PseudodifferentialOperators and RiemannianGeometry R5c, and gate Yau's theorem.
- **Exponential integrability** (Layer 7): the local estimate is about plurisubharmonic functions on a ball in `ℂⁿ`, so it does not have to wait for Layer 5. The global estimate does.
