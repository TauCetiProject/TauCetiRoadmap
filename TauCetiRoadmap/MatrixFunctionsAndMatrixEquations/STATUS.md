<!--tauceti-status:v1 {"roadmap":"MatrixFunctionsAndMatrixEquations","to_sha":"36c3a6a1a733119b5df3dc6028e26d69ecca6a8c","ts":"2026-12-14T11:04:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"agreement of matrixFunction with the holomorphic functional calculus and the BanachAlgebras jet formula (§1.2)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"the Fréchet derivative of A ↦ f(A), holomorphic and real-variable cases with the block formula (§3.1)","state":"partial"},{"id":"Layer 4","remaining":"scaling and squaring: residual coefficients, exactness for a perturbed argument, backward error bound (§4.2)","state":"partial"},{"id":"Layer 5","remaining":"the contour (circle-integral) solution of §5.2","state":"partial"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","remaining":"Jordan chains and complete systems (§7.1) and Keldysh's theorem (§7.2)","state":"partial"}],"readme_sha":"6cead6d06fabb696d3df0c320d760f29037aa16940ef0da91a15f74978f0cdd4","roadmap":"MatrixFunctionsAndMatrixEquations","to_sha":"36c3a6a1a733119b5df3dc6028e26d69ecca6a8c"}-->
# Status: MatrixFunctionsAndMatrixEquations

This file documents the status of the MatrixFunctionsAndMatrixEquations roadmap up until `36c3a6a` (2026-12-14T11:04:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 6, the Lyapunov equation and the reachability Gramian, is done. The primary matrix function of Layer 1 is in place except for its agreement with the holomorphic calculus. Layers 3, 4, 5 and 7 are each partial, missing one or two central subsections: the Fréchet derivative, scaling and squaring, the contour solution, and Jordan chains with Keldysh's theorem. Layer 2 has not begun.

### Named results

- **The Jordan-form definition of the primary function** — for every Jordan form A = Z J Z⁻¹, the primary function defined through Hermite interpolants is Z f(J) Z⁻¹, with f acting on each Jordan block as the Toeplitz matrix of the jet ([`TauCeti.primaryFunction_eq_conj_blockDiagonal`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/PrimaryFunction/Block.html#TauCeti.primaryFunction_eq_conj_blockDiagonal)).
- **Unique solvability of the Sylvester equation** — AX − XB = C is uniquely solvable for every C exactly when A and B share no eigenvalue, because the spectrum of X ↦ AX − XB is the set of differences of their eigenvalues ([`Matrix.bijective_sylvesterMap_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SylvesterMap.html#Matrix.bijective_sylvesterMap_iff)).
- **The stable Lyapunov equation** — for A with eigenvalues in the open left half-plane, the integral of e^(tA) C e^(tAᴴ) over (0, ∞) is the unique solution of AX + XAᴴ + C = 0, and it is positive (semi)definite when C is ([`Matrix.lyapunovIntegral_spec`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Exponential/Lyapunov.html#Matrix.lyapunovIntegral_spec)).
- **The Gramian criterion for controllability** — for stable A, the reachability Gramian is positive definite exactly when (A, B) is controllable ([`Matrix.posDef_reachabilityGramian_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Exponential/ReachabilityGramian.html#Matrix.posDef_reachabilityGramian_iff)).
- **Uniqueness of the Padé approximants of the exponential** — the pair (p_km, q_km) is the only pair with deg p ≤ k, deg q ≤ m and q(0) = 1 for which q(z)eᶻ − p(z) vanishes to order k + m + 1 at 0 ([`TauCeti.eq_padeNum_of_le_analyticOrderAt`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Exp/Pade.html#TauCeti.eq_padeNum_of_le_analyticOrderAt)).

### Notable definitions and infrastructure

- **The matrix function** ([`TauCeti.matrixFunction`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/MatrixFunction.html#TauCeti.matrixFunction)) — f(A) for a scalar f, as the primary function of the jet of iterated derivatives. It is the object that power series (§2.1), the Cauchy integral (§2.2) and the Fréchet derivative (§3.1) are stated about.
- **The Jordan canonical form** ([`Matrix.exists_jordanForm`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/JordanBlock/JordanForm.html#Matrix.exists_jordanForm)) — over an algebraically closed field, every matrix is Z J Z⁻¹ with J block diagonal in Jordan blocks. The README routes all of Layer 2 through it, reducing questions to single blocks.
- **The derivative of a power series in a Banach algebra** ([`TauCeti.hasFDerivAt_tsum_smul_pow`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Algebra/PowerSeries.html#TauCeti.hasFDerivAt_tsum_smul_pow)) — below the radius, y ↦ Σ a_k yᵏ has derivative E ↦ Σ a_(k+1) Σ_(j≤k) xʲ E x^(k−j), with the norm bound Σ (k + 1)|a_(k+1)| ‖x‖ᵏ. It holds over any nontrivially normed field, and scaling and squaring needs it.

### Roadmap coverage

Layer 6 is done: unique solvability and Hermitian solutions of the Lyapunov operator (§6.1), the stable Lyapunov integral with positivity (§6.2), and the Gramian and its controllability criterion (§6.3). Layer 1 is done except the agreement of `matrixFunction` with the holomorphic functional calculus and the BanachAlgebras jet formula (§1.2). Layer 3 has §3.2 ([Rice's formula](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/FDeriv/RelativeCondition.html#TauCeti.relativeCondition_eq)) and §3.3, but not §3.1. Layer 4 has §4.1 but not §4.2. Layer 5 has §5.1 and the half-line solution of §5.3, but not the contour solution of §5.2. Layer 7 has the block companion linearization of §7.3, but neither Jordan chains (§7.1) nor Keldysh's theorem (§7.2). Layer 2 is untouched. The tree index contains no series jet, matrix circle-integral formula or approximation bound.

## The frontier

- **Power series of matrices** (§2.1): the convergence criterion for Σ a_k (A − αI)ᵏ, including the equality case on the circle of convergence, and its sum as the primary function of the series jet. The primary function and Jordan form it needs are now in place.
- **Scaling and squaring** (§4.2): the residual coefficients, exactness of r_m(2⁻ˢA)^(2ˢ) as e^(A + ΔA), and the backward error bound. Both prerequisites, §4.1 and §3.3, are done.
- **The Cauchy integral formula for f(A)** (§2.2): f(A) as the circle integral of f(ζ)(ζI − A)⁻¹. It unblocks the contour solution of the Sylvester equation (§5.2) and the Fréchet derivative of A ↦ f(A) (§3.1).
- **Agreement with the holomorphic calculus** (§1.2): identify `matrixFunction` with the BanachAlgebras holomorphic functional calculus and its jet formula. The route goes through BanachAlgebras §2.2.
- **Jordan chains, complete systems and Keldysh's theorem** (§§7.1–7.2): the remaining nonlinear eigenvalue theory, independent of Layers 2–6.
