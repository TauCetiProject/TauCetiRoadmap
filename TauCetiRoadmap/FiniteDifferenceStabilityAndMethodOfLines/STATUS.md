<!--tauceti-status:v1 {"roadmap":"FiniteDifferenceStabilityAndMethodOfLines","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c","ts":"2026-12-30T13:39:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"Spijker's arc-length lemma, the hard half with constant eN, the half-plane Kreiss constant and the version for exponentials","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","remaining":"viscosity solutions of degenerate elliptic equations on a set, half-relaxed limits, the Barles–Souganidis theorem","state":"untouched"}],"readme_sha":"5c80bb851b88dd986f37cd0bcf93cabc9a08fe9eb67f0c80590de9e3a5abf6cf","roadmap":"FiniteDifferenceStabilityAndMethodOfLines","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c"}-->
# Status: FiniteDifferenceStabilityAndMethodOfLines

This file documents the status of the FiniteDifferenceStabilityAndMethodOfLines roadmap up until `addc90d` (2026-12-30T13:39:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Six of the eight layers are done: the five-point scheme, pseudospectra, logarithmic norms, Fourier and normal-matrix stability, the CFL condition, and positivity with strong stability preservation. The Kreiss matrix theorem (Layer 3) is partial: only §3.1 is done. The Barles–Souganidis theorem (Layer 8) has not begun.

### Named results

- **Convergence of the five-point scheme** — suppose the grid-line sections of `u` are `C⁴`, with fourth derivatives bounded by `Mx` and `My`. Then the discrete Dirichlet solution is within `h²(Mx + My)/96` of `u` at every grid point ([`abs_sub_le_of_fivePoint`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteDifference/FivePoint/Basic.html#TauCeti.abs_sub_le_of_fivePoint)).
- **Von Neumann's criterion on `ℓ²(ℤ)`** — take a two-level scheme `b uᵏ⁺¹ = a uᵏ` whose implicit symbol has no zero on the circle. It is uniquely solvable in `ℓ²`, and it is `ℓ²`-stable exactly when `|ρ_a| ≤ |ρ_b|` everywhere ([`exists_forall_tsum_le_iff`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteDifference/VonNeumann/Line.html#TauCeti.exists_forall_tsum_le_iff)).
- **Normality is equality** — the Euclidean `ε`-pseudospectra of a complex matrix are the `ε`-neighbourhoods of its spectrum for every `ε > 0` exactly when the matrix is normal ([`pseudospectrum_toEuclideanCLM_eq_iUnion_ball_iff_isStarNormal`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/Pseudospectrum/Normal.html#Matrix.pseudospectrum_toEuclideanCLM_eq_iUnion_ball_iff_isStarNormal)).
- **The spectral characterisation of power-bounded operators** — on a finite-dimensional complex normed space, `T` has bounded powers exactly when its spectrum lies in the closed unit disc and every unimodular eigenvalue is semisimple ([`exists_forall_norm_pow_le_iff_spectrum`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/PowerBounded.html#ContinuousLinearMap.exists_forall_norm_pow_le_iff_spectrum)).
- **The CFL condition is necessary for convergence** — suppose local schemes of radius `r`, linear or not, converge to the solution of `u_t + a u_x = 0` for every smooth initial datum. Then `|a|μ ≤ r` ([`abs_mul_le_of_tendsto`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteDifference/CFL.html#TauCeti.abs_mul_le_of_tendsto)).

### Notable definitions and infrastructure

- **The logarithmic norm** ([`logNorm`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Algebra/LogarithmicNorm/Basic.html#TauCeti.logNorm)) is defined in any normed algebra over `ℝ` or `ℂ`. Its exponential and resolvent characterisations make it a ready-made tool for semi-discrete stability, and its `ℓ²`, `ℓ¹` and `ℓ^∞` formulas make it computable for matrices.
- **Multiplication operators on `Lᵖ`** have operator norm exactly the `L^∞` norm of the multiplier ([`norm_multiplicationOperator`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Multiplication/Basic.html#MeasureTheory.Lp.norm_multiplicationOperator)) on a σ-finite space, for `1 ≤ p ≤ ∞`. With the [circle symbol](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteDifference/VonNeumann/Line.html#TauCeti.stencilSymbolCircle) of a stencil, this turns stability questions on `ℓ²(ℤ)` into sup-norm bounds on the circle.
- **The Kreiss constant and power bound** ([`kreissConstant`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Algebra/Kreiss.html#TauCeti.kreissConstant)) take values in `ℝ≥0∞`. They come with the [easy half of the Kreiss theorem](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Algebra/Kreiss.html#TauCeti.kreissConstant_le_powerBound) in every complex Banach algebra, which is the starting point for the hard half.

### Roadmap coverage

- **Done.** Layers 1, 2, 4, 5, 6 and 7 are complete.
  - Layer 1 runs from the tridiagonal eigenpairs and the M-matrix theorem to the `h²/96` bound.
  - Layer 2 covers all three descriptions of the pseudospectrum, its shape, Bauer–Fike and normality.
  - Layer 4 covers the limit and calculus, the exponential and resolvent bounds, and the `ℓ^p` formulas.
  - Layer 5 has normal step matrices, von Neumann's criterion on `ℓ²(ℤ)`, and the [θ-method with Dirichlet conditions](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteDifference/ThetaMethod.html#TauCeti.norm_thetaStep_pow_le_one), proved stable by an energy argument.
  - Layer 7 ends in [strong stability preservation of Shu–Osher forms](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/TimeStepping/StrongStability.html#TauCeti.shuOsher_explicit_le).
- **Layer 3 is partial.** §3.1 is done: the easy half and the power-bounded characterisation. Still missing are Spijker's lemma (§3.2), the hard half with `eN` (§3.3) and the exponential version (§3.4). The index has no arc-length bound for rational functions on the circle and no half-plane Kreiss constant.
- **Layer 8 is untouched.** Viscosity solutions exist elsewhere in the index, for Hamilton–Jacobi and Monge–Ampère equations. There is no viscosity predicate for degenerate elliptic equations on a set, no half-relaxed limit and no Barles–Souganidis theorem.

## The frontier

- **Spijker's lemma** (§3.2): it remains to prove that the image of the unit circle under a rational function of order `N` has length at most `2πN max |r|`. The roadmap suggests the argument principle and a Crofton formula. The quotient rule for rational functions is available ([`hasDerivAt_eval_div_eval`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Deriv/Polynomial.html#Polynomial.hasDerivAt_eval_div_eval)).
- **The hard half of the Kreiss theorem** (§3.3): `sup_k ‖Tᵏ‖ ≤ e N 𝒦(T)` in dimension `N`. It is blocked on Spijker's lemma. The resolvent bound [`ofReal_mul_norm_resolvent_le_kreissConstant`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Algebra/Kreiss.html#TauCeti.ofReal_mul_norm_resolvent_le_kreissConstant) it needs is in place.
- **The Kreiss theorem for exponentials** (§3.4): this needs the half-plane Kreiss constant, which does not exist yet, and a Laplace-transform easy half. The hard half waits on Spijker's lemma transported to a line.
- **Viscosity solutions on a set and half-relaxed limits** (§8.1–8.2): this needs the second-order sub- and supersolution predicates relative to `K`, the upper and lower relaxed limits, and the theorem that a monotone, stable and consistent scheme has a subsolution as its upper limit.
- **The Barles–Souganidis theorem** (§8.3): uniform convergence to the viscosity solution under comparison. It is blocked on §8.2.
