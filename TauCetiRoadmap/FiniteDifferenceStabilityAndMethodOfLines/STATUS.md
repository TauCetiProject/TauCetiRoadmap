<!--tauceti-status:v1 {"roadmap":"FiniteDifferenceStabilityAndMethodOfLines","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2 the five-point matrix and its conditioning, §1.3 M-matrices with positive inverse, §1.5 discrete Dirichlet problem and the h²/96 bound","state":"partial"},{"id":"Layer 2","remaining":"singular-value form of the pseudospectrum, Bauer–Fike inclusion, normality as equality with ε-neighbourhoods","state":"partial"},{"id":"Layer 3","remaining":"Kreiss constants, easy half, power-bounded spectral criterion, Spijker's lemma, hard half with eN, exponentials","state":"untouched"},{"id":"Layer 4","remaining":"§4.2 exponential and resolvent characterisations, §4.3 the ℓ², ℓ¹ and maximum-norm formulas","state":"partial"},{"id":"Layer 5","remaining":"§5.2 von Neumann's criterion on ℓ²(ℤ), §5.3 θ-method with Dirichlet boundary conditions","state":"partial"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","remaining":"viscosity solutions on a set, half-relaxed limits, the Barles–Souganidis theorem","state":"untouched"}],"readme_sha":"7877a3a6cbcdb641d18ee00126aca64f4e8e63cf448b883fc1c5429a2abca9a5","roadmap":"FiniteDifferenceStabilityAndMethodOfLines","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: FiniteDifferenceStabilityAndMethodOfLines

This file documents the status of the FiniteDifferenceStabilityAndMethodOfLines roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 6 (the CFL condition) and Layer 7 (positivity and strong stability preservation) are done. Layers 1, 2, 4 and 5 each have their first sections but lack the Euclidean, matrix-specific or ℓ²(ℤ) halves. Layer 3 (the Kreiss matrix theorem) and Layer 8 (Barles–Souganidis) have not begun.

### Named results

- **The CFL condition is necessary for convergence**: suppose local schemes of radius `r`, with no linearity assumed, converge at a point to the exact solution of `u_t + a u_x = 0` for every smooth initial datum. Then `|a|μ ≤ r` ([`abs_mul_le_of_tendsto`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteDifference/CFL.html#TauCeti.abs_mul_le_of_tendsto)).
- **Strong stability preservation of explicit Shu–Osher forms**: if forward Euler steps do not increase a convex functional `Φ`, the stages of an explicit Shu–Osher form with `ατ q_ij ≤ p_ij` do not increase it either. This covers time-dependent fields and the case `α ≤ 0` ([`shuOsher_explicit_le`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/TimeStepping/StrongStability.html#TauCeti.shuOsher_explicit_le)).
- **Components of the pseudospectrum meet the spectrum**: on a finite-dimensional complex space, every connected component of an `ε`-pseudospectrum contains an eigenvalue, so there are at most `dim E` components ([`connectedComponentIn_pseudospectrum`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/Pseudospectrum/Topology.html#ContinuousLinearMap.connectedComponentIn_pseudospectrum)).
- **Von Neumann's condition is sufficient for normal step operators**: if `a` is normal in a C⋆-algebra and `ρ(a) ≤ 1 + Kτ`, then `‖aᵏ‖ ≤ e^{KT}` whenever `kτ ≤ T` ([`norm_pow_le_exp_of_spectralRadius_le`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Spectrum/Normal.html#TauCeti.norm_pow_le_exp_of_spectralRadius_le)).
- **The discrete maximum principle**: on the grid of the unit square, a grid function whose five-point Laplacian is nonnegative at the interior points and which is at most `M` on the boundary is at most `M` everywhere ([`le_of_fivePointLaplacian_nonneg`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteDifference/FivePoint.html#TauCeti.le_of_fivePointLaplacian_nonneg)).

### Notable definitions and infrastructure

- **The pseudospectrum**: the set of `z` that admit a unit vector with residual `‖zv − Tv‖ < ε` ([`pseudospectrum`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/Pseudospectrum/Basic.html#ContinuousLinearMap.pseudospectrum)). It is shown to agree with the spectra of `ε`-perturbations and with the resolvent description, which the Kreiss constants will consume.
- **The logarithmic norm** in a normed algebra over `ℝ` or `ℂ` ([`logNorm`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Algebra/LogarithmicNorm.html#TauCeti.logNorm)). It comes with its one-sided limit, subadditivity, `1`-Lipschitz dependence and the spectral abscissa bound.
- **Tridiagonal Toeplitz matrices and their sine eigenvectors** ([`tridiagonalToeplitz_mulVec_sineVector`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/TridiagonalToeplitz.html#TauCeti.tridiagonalToeplitz_mulVec_sineVector)). These eigenpairs feed both the five-point matrix (§1.2) and the θ-method (§5.3).

### Roadmap coverage

- **Done.** Layer 6 is done. Layer 7 is done: it contains [unconditional positivity of backward Euler](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/TimeStepping/Positivity.html#TauCeti.backwardEuler_nonneg), positivity of explicit and diagonally implicit Shu–Osher forms, and strong stability preservation for convex functionals. Its SSPRK worked checks do not appear in the documentation index.
- **Layer 1 is partial.** §1.1 (eigenpairs) and §1.4 (second difference, truncation error, maximum principle) are done. §1.2 (the five-point matrix), §1.3 (M-matrices with positive inverse) and §1.5 (discrete Dirichlet problem, `h²/96` bound) are not.
- **Layer 2 is partial.** The residual, perturbation and resolvent definitions, the inclusion of the spectrum's `ε`-neighbourhood, and the shape theorems are done. The smallest-singular-value form, the Bauer–Fike inclusion for pseudospectra and the characterisation of normality by equality are not.
- **Layer 4 is partial.** §4.1 is done. The exponential and resolvent characterisations (§4.2) and the `ℓ²`, `ℓ¹`, `ℓ^∞` formulas (§4.3) are not.
- **Layer 5 is partial.** §5.1 is done, stated for normal elements of a C⋆-algebra. Von Neumann's criterion on `ℓ²(ℤ)` (§5.2) and the θ-method with Dirichlet conditions (§5.3) are not.
- **Untouched.** Layers 3 and 8 are untouched: no Kreiss constant, power bound, Spijker lemma, viscosity predicate on a set or half-relaxed limit appears in the index.

## The frontier

- **The five-point matrix and convergence** (§§1.2, 1.3, 1.5): build `fivePointMatrix` as a Kronecker sum and read off its eigenpairs and condition number `cot²(πh/2)` from §1.1. Then prove existence and uniqueness for the discrete Dirichlet problem and the `h²/96` error bound, using the maximum principle and the barrier `φ`. The M-matrix theorem of §1.3 needs the Jacobi spectral-radius bound from RegularSplittingsAndMMatrices. Irreducible diagonal dominance itself is already present as [`Matrix.IsIrreduciblyDiagDominant`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/IrreduciblyDiagDominant.html#Matrix.IsIrreduciblyDiagDominant).
- **The θ-method with Dirichlet boundary conditions** (§5.3): its inputs, the tridiagonal eigenpairs and the normal-matrix power bound, are both in place. It also needs the θ-method's stability function from OneStepMethodsForODEs §5.1.
- **Logarithmic norms by exponentials and resolvents** (§§4.2–4.3): `μ(T) ≤ w` if and only if `‖e^{tT}‖ ≤ e^{tw}`, the matching resolvent bound, and the three `ℓ^p` formulas.
- **Euclidean pseudospectra** (§2.1 third form, §2.2): the smallest-singular-value description, the Bauer–Fike inclusion and normality as equality. The residual form of Bauer–Fike that the route consumes exists as [`exists_norm_sub_mul_norm_le_cond_mul_norm_apply_sub_smul`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/BauerFike.html#ContinuousLinearMap.exists_norm_sub_mul_norm_le_cond_mul_norm_apply_sub_smul).
- **The Kreiss matrix theorem with constant `eN`** (Layer 3): the easy half and the spectral characterisation of power-bounded operators come first. The hard half waits on Spijker's arc-length lemma for rational functions.
