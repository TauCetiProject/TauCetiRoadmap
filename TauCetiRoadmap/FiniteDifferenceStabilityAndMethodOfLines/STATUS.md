<!--tauceti-status:v1 {"roadmap":"FiniteDifferenceStabilityAndMethodOfLines","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"Spijker's arc-length lemma, the hard half with constant eN, the half-plane Kreiss constant and the version for exponentials","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"§5.2 von Neumann's criterion on ℓ²(ℤ) for two-level schemes","state":"partial"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","remaining":"viscosity solutions of degenerate elliptic equations on a set, half-relaxed limits, the Barles–Souganidis theorem","state":"untouched"}],"readme_sha":"aac3d082ba8a136a41ab18e6d37f74b98d780e2469e33b837d1cbe73192b05c3","roadmap":"FiniteDifferenceStabilityAndMethodOfLines","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: FiniteDifferenceStabilityAndMethodOfLines

This file documents the status of the FiniteDifferenceStabilityAndMethodOfLines roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Five layers are done:
- the five-point scheme (Layer 1);
- pseudospectra (Layer 2);
- logarithmic norms (Layer 4);
- the CFL condition (Layer 6);
- positivity and strong stability preservation (Layer 7).

The Kreiss matrix theorem (Layer 3) and Fourier and normal-matrix stability (Layer 5) are partial. In Layer 3 only §3.1 is done; in Layer 5, §5.1 and §5.3 are done. The Barles–Souganidis theorem (Layer 8) has not begun.

### Named results

- **Convergence of the five-point scheme** — suppose the grid-line sections of `u` are `C⁴`, with fourth derivatives bounded by `Mx` and `My`. Then the discrete Dirichlet solution is within `h²(Mx + My)/96` of `u` at every grid point ([`abs_sub_le_of_fivePoint`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteDifference/FivePoint/Basic.html#TauCeti.abs_sub_le_of_fivePoint)).
- **Normality is equality** — the Euclidean `ε`-pseudospectra of a complex matrix are the `ε`-neighbourhoods of its spectrum for every `ε > 0` exactly when the matrix is normal ([`pseudospectrum_toEuclideanCLM_eq_iUnion_ball_iff_isStarNormal`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/Pseudospectrum/Normal.html#Matrix.pseudospectrum_toEuclideanCLM_eq_iUnion_ball_iff_isStarNormal)).
- **The spectral characterisation of power-bounded operators** — on a finite-dimensional complex normed space, `T` has bounded powers exactly when its spectrum lies in the closed unit disc and every unimodular eigenvalue is semisimple ([`exists_forall_norm_pow_le_iff_spectrum`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/PowerBounded.html#ContinuousLinearMap.exists_forall_norm_pow_le_iff_spectrum)).
- **Stability of the θ-method with Dirichlet conditions** — every power of the θ-method step matrix for `(d/h²) tridiag(1, −2, 1)` has spectral norm at most `1`. The proof uses an energy argument rather than eigenvalues ([`norm_thetaStep_pow_le_one`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteDifference/ThetaMethod.html#TauCeti.norm_thetaStep_pow_le_one)).
- **The CFL condition is necessary for convergence** — suppose local schemes of radius `r`, linear or not, converge to the solution of `u_t + a u_x = 0` for every smooth initial datum. Then `|a|μ ≤ r` ([`abs_mul_le_of_tendsto`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteDifference/CFL.html#TauCeti.abs_mul_le_of_tendsto)).

### Notable definitions and infrastructure

- **The logarithmic norm** ([`logNorm`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Algebra/LogarithmicNorm/Basic.html#TauCeti.logNorm)) is defined in any normed algebra over `ℝ` or `ℂ`. Its exponential and resolvent characterisations make it a ready-made tool for semi-discrete stability. For example, [`μ(a) ≤ w` exactly when `‖exp(ta)‖ ≤ e^{tw}`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Algebra/LogarithmicNorm/Bounds.html#TauCeti.logNorm_le_iff_norm_exp_le). The `ℓ²`, `ℓ¹` and `ℓ^∞` formulas make it computable for matrices.
- **The pseudospectrum** ([`pseudospectrum`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/Pseudospectrum/Basic.html#ContinuousLinearMap.pseudospectrum)) has its perturbation and resolvent descriptions on Banach spaces. In Euclidean space it also has its singular-value description, and it satisfies the [Bauer–Fike inclusion](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/Pseudospectrum/BauerFike.html#Matrix.pseudospectrum_toEuclideanCLM_subset_iUnion_ball_conditionNumber) in discs of radius `ε κ₂(V)`.
- **The Kreiss constant and power bound** ([`kreissConstant`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Algebra/Kreiss.html#TauCeti.kreissConstant)) take values in `ℝ≥0∞`. They come with the [easy half of the Kreiss theorem](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Algebra/Kreiss.html#TauCeti.kreissConstant_le_powerBound) in every complex Banach algebra, which is the starting point for the hard half.

### Roadmap coverage

- **Done.** Layers 1, 2, 4, 6 and 7 are complete. Layer 1 runs from the tridiagonal eigenpairs and the [M-matrix theorem](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/IrreduciblyDiagDominant.html#Matrix.isUnit_and_inv_pos_of_isIrreduciblyDiagDominant) to the `h²/96` bound. Layer 2 covers all three descriptions of the pseudospectrum, its shape, Bauer–Fike and normality. Layer 4 covers the limit and calculus, the exponential and resolvent bounds and the `ℓ^p` formulas. Layer 7 ends in [strong stability preservation of Shu–Osher forms](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/TimeStepping/StrongStability.html#TauCeti.shuOsher_explicit_le).
- **Layer 3 is partial.** §3.1 is done: the easy half and the power-bounded characterisation. Spijker's lemma (§3.2), the hard half with `eN` (§3.3) and the exponential version (§3.4) are missing. The index has no arc-length bound for rational functions and no half-plane Kreiss constant.
- **Layer 5 is partial.** §5.1 (normal step matrices) and §5.3 (the θ-method) are done. §5.2, von Neumann's criterion on `ℓ²(ℤ)`, is missing. The index has only the [periodic criterion on `ZMod N`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteDifference/VonNeumann.html#TauCeti.exists_forall_norm_stencilMatrix_pow_le_iff) of LaxEquivalenceAndFiniteDifferenceSchemes.
- **Layer 8 is untouched.** Viscosity solutions exist elsewhere, for Hamilton–Jacobi and Monge–Ampère equations, but there is no viscosity predicate for degenerate elliptic equations on a set, no half-relaxed limit and no Barles–Souganidis theorem.

## The frontier

- **Spijker's lemma** (§3.2): it remains to prove that the image of the unit circle under a rational function of order `N` has length at most `2πN max |r|`. The roadmap suggests the argument principle and a Crofton formula.
- **The hard half of the Kreiss theorem** (§3.3): `sup_k ‖Tᵏ‖ ≤ e N 𝒦(T)` in dimension `N`. It is blocked on Spijker's lemma. The Kreiss constant, the easy half and the resolvent bound [`ofReal_mul_norm_resolvent_le_kreissConstant`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Algebra/Kreiss.html#TauCeti.ofReal_mul_norm_resolvent_le_kreissConstant) are in place.
- **Von Neumann's criterion on `ℓ²(ℤ)`** (§5.2): this is the two-level criterion `|ρ_a| ≤ |ρ_b|` through the Fourier isometry `ℓ²(ℤ) ≅ L²(0, 2π)`. The [`stencilSymbol`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteDifference/Stencil.html#TauCeti.stencilSymbol) it needs exists, as does the periodic criterion.
- **The Kreiss theorem for exponentials** (§3.4): this needs the half-plane Kreiss constant, which does not exist yet, and a Laplace-transform easy half. The hard half waits on Spijker's lemma transported to a line.
- **The Barles–Souganidis theorem** (Layer 8): nothing has been done yet. The first steps are viscosity sub- and supersolutions of a degenerate elliptic equation on a set, and half-relaxed limits.
