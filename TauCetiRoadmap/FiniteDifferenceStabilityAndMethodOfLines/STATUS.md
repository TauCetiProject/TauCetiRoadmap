<!--tauceti-status:v1 {"roadmap":"FiniteDifferenceStabilityAndMethodOfLines","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"smallest-singular-value form, Bauer–Fike inclusion for pseudospectra, normality as equality with ε-neighbourhoods of the spectrum","state":"partial"},{"id":"Layer 3","remaining":"converse of the power-bounded characterisation, Spijker's lemma, the hard half with eN, the half-plane version for exponentials","state":"partial"},{"id":"Layer 4","remaining":"§4.2 exponential and resolvent characterisations, §4.3 the ℓ², ℓ¹ and maximum-norm formulas","state":"partial"},{"id":"Layer 5","remaining":"§5.2 von Neumann's criterion on ℓ²(ℤ), §5.3 θ-method with Dirichlet boundary conditions","state":"partial"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","remaining":"viscosity solutions on a set, half-relaxed limits, the Barles–Souganidis theorem","state":"untouched"}],"readme_sha":"7877a3a6cbcdb641d18ee00126aca64f4e8e63cf448b883fc1c5429a2abca9a5","roadmap":"FiniteDifferenceStabilityAndMethodOfLines","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: FiniteDifferenceStabilityAndMethodOfLines

This file documents the status of the FiniteDifferenceStabilityAndMethodOfLines roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three layers are done: Layer 1 (the five-point scheme, through its `h²/96` convergence bound), Layer 6 (the CFL condition) and Layer 7 (positivity and strong stability preservation). Layers 2–5 are partial. Layer 8 (Barles–Souganidis) has not begun.

### Named results

- **Convergence of the five-point scheme** — if the grid-line sections of `u` are `C⁴` with fourth derivatives bounded by `Mx` and `My`, the discrete Dirichlet solution is within `h²(Mx + My)/96` of `u` at every grid point, and so is the scaled Euclidean norm of the error ([`abs_sub_le_of_fivePoint`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteDifference/FivePoint/Basic.html#TauCeti.abs_sub_le_of_fivePoint)).
- **Conditioning of the five-point matrix** — for `N ≥ 2` the matrix of `−Δ_h` is positive definite, with spectral norm `8h⁻² cos²(πh/2)` and condition number `cot²(πh/2)` ([`fivePointMatrix_posDef_and_norm`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteDifference/FivePoint/Matrix.html#TauCeti.fivePointMatrix_posDef_and_norm)).
- **The easy half of the Kreiss matrix theorem** — in any complex Banach algebra the Kreiss constant is at most the power bound: bounded powers force `‖(z − a)⁻¹‖ ≤ C/(|z| − 1)` for `|z| > 1` ([`kreissConstant_le_powerBound`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Algebra/Kreiss.html#TauCeti.kreissConstant_le_powerBound)).
- **The CFL condition is necessary for convergence** — suppose local schemes of radius `r`, linear or not, converge to the solution of `u_t + a u_x = 0` for every smooth initial datum. Then `|a|μ ≤ r` ([`abs_mul_le_of_tendsto`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteDifference/CFL.html#TauCeti.abs_mul_le_of_tendsto)).
- **Strong stability preservation of explicit Shu–Osher forms** — if forward Euler steps do not increase a convex functional, then neither do the stages under `ατ q_ij ≤ p_ij`. This holds for time-dependent fields and for `α ≤ 0` ([`shuOsher_explicit_le`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/TimeStepping/StrongStability.html#TauCeti.shuOsher_explicit_le)).

### Notable definitions and infrastructure

- **Irreducible diagonal dominance gives a positive inverse** ([`isUnit_and_inv_pos_of_isIrreduciblyDiagDominant`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/IrreduciblyDiagDominant.html#Matrix.isUnit_and_inv_pos_of_isIrreduciblyDiagDominant)): this is the general M-matrix theorem of §1.3. It needs only a nonnegative diagonal, and gives the five-point matrix its positive inverse.
- **The pseudospectrum** ([`pseudospectrum`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/Pseudospectrum/Basic.html#ContinuousLinearMap.pseudospectrum)): its perturbation and resolvent descriptions now hold on Banach spaces, and in finite dimension every component meets the spectrum.
- **The Kreiss constant and power bound** ([`kreissConstant`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Algebra/Kreiss.html#TauCeti.kreissConstant)): both take values in `ℝ≥0∞`, and a spectral point counts as `⊤`. A finite Kreiss constant puts the spectrum in the closed unit disc.

### Roadmap coverage

- **Done.** Layer 1 is done. Its five sections run from the tridiagonal eigenpairs to the [maximum principle](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteDifference/FivePoint/Basic.html#TauCeti.le_of_fivePointLaplacian_nonneg) and the `h²/96` bound. The M-matrix property is stated as separate facts (symmetry, sign pattern, irreducible dominance iff `N ≥ 2`, positive inverse), not as one bundled theorem. Layers 6 and 7 are done. Layer 7's SSPRK worked checks are not in the index.
- **Layer 2 is partial.** The three definitions are done except for the smallest-singular-value form, and so are the neighbourhood inclusion and the shape theorems. The Bauer–Fike inclusion for pseudospectra and the characterisation of normality by equality are missing.
- **Layer 3 is partial.** The definitions, the easy half, the spectral bound from a finite Kreiss constant, and semisimplicity of unimodular eigenvalues of power-bounded operators are done. Missing are the converse of the power-bounded characterisation, Spijker's lemma, the hard half with `eN`, and the half-plane version for exponentials.
- **Layer 4 is partial.** §4.1 is done. §4.2 (exponentials and resolvents) and §4.3 (the `ℓ²`, `ℓ¹`, `ℓ^∞` formulas) are not.
- **Layer 5 is partial.** §5.1 is done, for normal elements of a C⋆-algebra. Von Neumann's criterion on `ℓ²(ℤ)` and the θ-method with Dirichlet conditions are not.
- **Layer 8 is untouched.** The index has no viscosity predicate on a set, no half-relaxed limit and no Barles–Souganidis theorem.

## The frontier

- **Power-bounded operators** (§3.1): it remains to show the converse, that a spectrum in the closed disc with semisimple unimodular eigenvalues gives bounded powers. The forward direction is [`maxGenEigenspace_eq_eigenspace_of_norm_pow_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/PowerBounded.html#ContinuousLinearMap.maxGenEigenspace_eq_eigenspace_of_norm_pow_le) together with the Kreiss spectral bound.
- **The θ-method with Dirichlet boundary conditions** (§5.3): the tridiagonal eigenpairs and the normal-matrix power bound are in place. It also needs the θ-method's stability function from OneStepMethodsForODEs. An energy-stability result for the [θ-scheme for `θ ≥ 1/2`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Parabolic/ThetaScheme.html#TauCeti.IsThetaSchemeSolution.norm_succ_le) exists elsewhere in the library, but not in the matrix-power form §5.3 states.
- **Logarithmic norms by exponentials and resolvents** (§§4.2–4.3): `μ(T) ≤ w` if and only if `‖e^{tT}‖ ≤ e^{tw}`, the matching resolvent bound, and the three `ℓ^p` formulas.
- **Euclidean pseudospectra** (§2.1 third form, §2.2): this covers the smallest-singular-value description, the Bauer–Fike inclusion and normality as equality. The residual form of Bauer–Fike that these rely on is [`exists_norm_sub_mul_norm_le_cond_mul_norm_apply_sub_smul`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/BauerFike.html#ContinuousLinearMap.exists_norm_sub_mul_norm_le_cond_mul_norm_apply_sub_smul).
- **The hard half of the Kreiss theorem with constant `eN`** (§§3.2–3.4): this waits on Spijker's arc-length lemma for rational functions, and the exponential version needs the half-plane Kreiss constant.
