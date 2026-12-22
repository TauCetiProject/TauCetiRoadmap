<!--tauceti-status:v1 {"roadmap":"MatrixFunctionsAndMatrixEquations","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the jet formula Σ f⁽ʲ⁾(λ)/j! (A − λ)ʲ P_λ of BanachAlgebras §2.2 for matrixFunction (§1.2)","state":"partial"},{"id":"Layer 2","remaining":"power series of matrices (§2.1) and the approximation bounds (§2.3)","state":"partial"},{"id":"Layer 3","remaining":"the Fréchet derivative of A ↦ f(A), holomorphic and real-variable cases with the block formula (§3.1)","state":"partial"},{"id":"Layer 4","remaining":"the zero radius ν_m (padeRadius) and the backward error bound norm_padeBackwardError_le (§4.2)","state":"partial"},{"id":"Layer 5","remaining":"the contour solution over general cycles (§5.2)","state":"partial"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","remaining":"Jordan chains and complete systems (§7.1) and Keldysh's theorem (§7.2)","state":"partial"}],"readme_sha":"6cead6d06fabb696d3df0c320d760f29037aa16940ef0da91a15f74978f0cdd4","roadmap":"MatrixFunctionsAndMatrixEquations","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: MatrixFunctionsAndMatrixEquations

This file documents the status of the MatrixFunctionsAndMatrixEquations roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 6, the Lyapunov equation and the reachability Gramian, is done. Layer 1 lacks only the jet formula, and Layer 2 now has the Cauchy integral but not power series or approximation bounds. Layers 3, 4, 5 and 7 each miss one or two subsections: the Fréchet derivative, the backward error bound for scaling and squaring, the general-cycle contour solution, and Jordan chains with Keldysh's theorem.

### Named results

- **The Cauchy integral formula for matrix functions** — for f holomorphic on an open set U, f(A) is (2πi)⁻¹ ∮ f(ζ)(ζI − A)⁻¹ dζ over any cycle in U that is null-homologous there and winds once around every eigenvalue ([`Matrix.matrixFunction_eq_integral`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/MatrixFunction/HolomorphicCalculus.html#Matrix.matrixFunction_eq_integral)).
- **Agreement with the holomorphic functional calculus** — every unital algebra homomorphism from holomorphic germs near the spectrum that sends the coordinate to A sends the germ of f to the matrix function f(A) ([`AlgHom.map_holomorphicGermsOfFun_eq_matrixFunction`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/MatrixFunction/HolomorphicCalculus.html#AlgHom.map_holomorphicGermsOfFun_eq_matrixFunction)).
- **Unique solvability of the Sylvester equation** — AX − XB = C is uniquely solvable for every C exactly when A and B share no eigenvalue, because the spectrum of X ↦ AX − XB is the set of differences of their eigenvalues ([`Matrix.bijective_sylvesterMap_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SylvesterMap.html#Matrix.bijective_sylvesterMap_iff)).
- **The Gramian criterion for controllability** — for stable A, the reachability Gramian, the Lyapunov integral of e^(tA) BBᴴ e^(tAᴴ), is positive definite exactly when (A, B) is controllable ([`Matrix.posDef_reachabilityGramian_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Exponential/ReachabilityGramian.html#Matrix.posDef_reachabilityGramian_iff)).
- **Exactness of scaling and squaring for a perturbed argument** — the squared diagonal Padé approximant r_m(2⁻ˢA)^(2ˢ) is exactly e^(A + ΔA), where ΔA commutes with A and comes from the logarithm of the residual e^(−X) r_m(X) − 1 ([`TauCeti.padeApprox_pow_eq_exp`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Algebra/Exponential/ScalingSquaring.html#TauCeti.padeApprox_pow_eq_exp)).

### Notable definitions and infrastructure

- **The matrix function** ([`TauCeti.matrixFunction`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/MatrixFunction.html#TauCeti.matrixFunction)) — f(A) as the primary function of the jet of iterated derivatives. It is now identified with the holomorphic calculus and the Cauchy integral, which is the route the README gives for the Fréchet derivative (§3.1).
- **The Jordan canonical form** ([`Matrix.exists_jordanForm`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/JordanBlock/JordanForm.html#Matrix.exists_jordanForm)) — over an algebraically closed field, every matrix is Z J Z⁻¹ with J block diagonal in Jordan blocks. The Cauchy formula was proved through it, and power series (§2.1) are meant to go the same way.
- **The logarithm under a spectral-radius condition** ([`NormedSpace.exp_log_of_spectralRadius_sub_one_lt_one`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Algebra/Logarithm/SpectralRadius.html#NormedSpace.exp_log_of_spectralRadius_sub_one_lt_one)) — in a complex Banach algebra, exp(log x) = x as soon as x − 1 has spectral radius below one, with no bound on its norm. The exactness statement rests on it.

### Roadmap coverage

Layer 6 is done. Layer 1 is done except for one part of the §1.2 agreement headline: the jet formula of BanachAlgebras §2.2, Σ f⁽ʲ⁾(λ)/j! (A − λ)ʲ P_λ, has no matrix-function counterpart in the tree index. Layer 2 has §2.2 complete, both the circle and general-cycle forms. The index contains nothing for §2.1 (the series jet and the convergence criteria) or §2.3 (the resolvent, diagonalizable and normal bounds). Layer 3 has §3.2 and §3.3 but not §3.1. Layer 4 has §4.1 and most of §4.2: the approximant, the vanishing of the residual coefficients and exactness for a perturbed argument. The zero radius ν_m (`padeRadius`) and the backward error bound are not in the index. Layer 5 has §5.1, §5.3 and the circle form of §5.2, but not the general-cycle form. Layer 7 has the block companion linearization of §7.3, but not Jordan chains and complete systems (§7.1) or Keldysh's theorem (§7.2).

## The frontier

- **The backward error bound for scaling and squaring** (§4.2): define ν_m, the least modulus of a zero of q_mm, and prove ‖ΔA‖/‖A‖ ≤ −log(1 − F)/θ when F = Σ|c_i|θⁱ < 1. The approximant, its residual coefficients and the exactness statement are in place.
- **The Fréchet derivative of A ↦ f(A)** (§3.1): differentiability for holomorphic f, with the block formula from the Cauchy integral at [[A, E], [0, A]], and the real-variable case for C^(2N−1) functions. The Cauchy integral it was waiting on has landed. The README's route also needs upper semicontinuity of the spectrum.
- **Approximation bounds** (§2.3): the resolvent bound on a circle follows from the circle formula. The diagonalizable and normal-matrix bounds use the condition number κ₂(Z).
- **Power series of matrices** (§2.1): the series jet, the summability and partial-sum convergence criteria including the equality case on the circle of convergence, and the sum as a primary function.
- **Jordan chains, complete systems and Keldysh's theorem** (§§7.1–7.2): the remaining nonlinear eigenvalue theory.
