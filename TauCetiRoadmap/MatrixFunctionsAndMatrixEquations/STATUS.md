<!--tauceti-status:v1 {"roadmap":"MatrixFunctionsAndMatrixEquations","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8","ts":"2026-12-29T08:54:21Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"power series of matrices (§2.1): the series jet, the convergence criteria and the sum as a primary function","state":"partial"},{"id":"Layer 3","remaining":"the Fréchet derivative of A ↦ f(A), holomorphic and real-variable cases with the block formula (§3.1)","state":"partial"},{"id":"Layer 4","remaining":"the zero radius ν_m (padeRadius) and the backward error bound norm_padeBackwardError_le (§4.2)","state":"partial"},{"id":"Layer 5","remaining":"the contour solution over general cycles (§5.2)","state":"partial"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","remaining":"Keldysh's theorem for arbitrary Jordan chains, local and global, and its matrix form V(zI − J)⁻¹Wᴴ (§7.2)","state":"partial"}],"readme_sha":"6cead6d06fabb696d3df0c320d760f29037aa16940ef0da91a15f74978f0cdd4","roadmap":"MatrixFunctionsAndMatrixEquations","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8"}-->
# Status: MatrixFunctionsAndMatrixEquations

This file documents the status of the MatrixFunctionsAndMatrixEquations roadmap up until `6eb5ff9` (2026-12-29T08:54:21Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (primary matrix functions) and Layer 6 (the Lyapunov equation and the reachability Gramian) are done. Each of the other five layers lacks exactly one item: power series of matrices, the Fréchet derivative, the backward error bound for scaling and squaring, the general-cycle Sylvester solution, and Keldysh's theorem beyond simple eigenvalues. No layer is untouched.

### Named results

- **The Cauchy integral formula for matrix functions** — for f holomorphic on an open set U, f(A) is (2πi)⁻¹ ∮ f(ζ)(ζI − A)⁻¹ dζ over any cycle that is null-homologous in U and winds once around every eigenvalue ([`Matrix.matrixFunction_eq_integral`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/MatrixFunction/HolomorphicCalculus.html#Matrix.matrixFunction_eq_integral)).
- **The jet formula** — over a field of characteristic zero in which the generalized eigenspaces of A span, such as ℂ, f(A) = Σ_μ Σ_(j<r_μ) f⁽ʲ⁾(μ)/j! (A − μ)ʲ P_μ, with P_μ the generalized-eigenspace projection and r_μ the index ([`TauCeti.matrixFunction_eq_sum_smul_mul_scalarOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/MatrixFunction.html#TauCeti.matrixFunction_eq_sum_smul_mul_scalarOn)).
- **Keldysh's theorem for simple eigenvalues** — if F is holomorphic near Ω and det F has only simple zeros there, F(z)⁻¹ is Σ v_λ w_λᴴ/(z − λ) plus a holomorphic remainder, with w_λᴴ F′(λ) v_λ = 1 ([`Matrix.exists_inv_eq_sum_smul_vecMulVec_star_add`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Keldysh.html#Matrix.exists_inv_eq_sum_smul_vecMulVec_star_add)).
- **Unique solvability of the Sylvester equation** — AX − XB = C is uniquely solvable for every C exactly when A and B share no eigenvalue ([`Matrix.bijective_sylvesterMap_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SylvesterMap/Basic.html#Matrix.bijective_sylvesterMap_iff)).
- **The Gramian criterion for controllability** — for stable A, the reachability Gramian ∫₀^∞ e^(tA) BBᴴ e^(tAᴴ) dt is positive definite exactly when (A, B) is controllable ([`Matrix.posDef_reachabilityGramian_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Exponential/ReachabilityGramian.html#Matrix.posDef_reachabilityGramian_iff)).

### Notable definitions and infrastructure

- **The matrix function** ([`TauCeti.matrixFunction`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/MatrixFunction.html#TauCeti.matrixFunction)) — f(A) as the primary function of the jet of iterated derivatives. It is identified with Hermite interpolation, the jet formula, the holomorphic calculus and the Cauchy integral.
- **The Jordan canonical form** ([`Matrix.exists_jordanForm`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/JordanBlock/JordanForm.html#Matrix.exists_jordanForm)) — every matrix over an algebraically closed field is Z J Z⁻¹ with J block diagonal in Jordan blocks. The Cauchy formula was proved through it, and the README routes power series (§2.1) the same way.
- **Complete systems of Jordan chains** ([`TauCeti.IsCompleteJordanSystem`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/NonlinearEigenvalue/JordanChain.html#TauCeti.IsCompleteJordanSystem)) — for analytic matrix functions they [exist whenever det F vanishes to finite order](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/NonlinearEigenvalue/JordanChain.html#TauCeti.exists_isCompleteJordanSystem), and their lengths, the partial multiplicities, are well defined. The general Keldysh theorem is stated in terms of them.

### Roadmap coverage

Layers 1 and 6 are done. Layer 2 has the Cauchy integral (§2.2) and the approximation bounds (§2.3), namely the resolvent bound on a circle, the diagonalizable bound with κ₂(Z) and the normal case. The tree index has nothing for power series of matrices (§2.1): no series jet, convergence criteria or sum formula. Layer 3 has the condition number (§3.2) and power series in a Banach algebra (§3.3), but not the Fréchet derivative of A ↦ f(A) (§3.1). Layer 4 has the Padé approximants (§4.1) and, from §4.2, the approximant r_m, the vanishing of its residual coefficients and [exactness for a perturbed argument](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Algebra/Exponential/ScalingSquaring.html#TauCeti.padeApprox_pow_eq_exp). The zero radius ν_m and the backward error bound are missing. Layer 5 has §5.1, §5.3 and the circle form of §5.2, but not the general-cycle form. Layer 7 has Jordan chains (§7.1), the linearization (§7.3) and the simple-eigenvalue case of §7.2. The local and global Keldysh theorems for arbitrary chains and the matrix form V(zI − J)⁻¹Wᴴ are not in the index.

## The frontier

- **The backward error bound for scaling and squaring** (§4.2): define ν_m, the least modulus of a zero of q_mm, and prove ‖ΔA‖/‖A‖ ≤ −log(1 − F)/θ when F = Σ|c_i|θⁱ < 1. Exactness is already proved.
- **Keldysh's theorem for arbitrary Jordan chains** (§7.2): the local principal part at one eigenvalue built from a complete system and normalized left chains, the global form over a finite singular set, and the matrix form V(zI − J)⁻¹Wᴴ. Complete systems and the simple case are in place. The README's route goes through the local Smith form.
- **The Fréchet derivative of A ↦ f(A)** (§3.1): differentiability for holomorphic f with the block formula at [[A, E], [0, A]], and the real-variable case for C^(2N−1) functions. The README's route also needs upper semicontinuity of the spectrum.
- **Power series of matrices** (§2.1): the series jet, the summability and partial-sum convergence criteria including the equality case on the circle of convergence, and the sum as a primary function.
- **The general-cycle Sylvester solution** (§5.2): the contour formula for a cycle that winds once around the spectrum of A and zero times around that of B. The circle form is proved.
