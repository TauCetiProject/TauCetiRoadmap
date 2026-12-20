<!--tauceti-status:v1 {"roadmap":"StiefelPolarRetraction","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the polar factor of X + Z (1.1) and the distance bounds norm_polar_sub_le, norm_polar_sub_sub_le","state":"untouched"},{"id":"Layer 2","remaining":"Li's bounds 2.1–2.4 for unitarily invariant seminorms and the Stiefel instance 2.5","state":"untouched"},{"id":"Layer 3","remaining":"the pullback constant polar_pullback_le and the rate sum_sq_norm_rgrad_le","state":"untouched"},{"id":"Layer 4","remaining":"nsStep as oddStep cubicCoeffs, its spectral behaviour at X + Z (4.1), and ns_pullback_le (4.2)","state":"untouched"},{"id":"Layer 5","remaining":"ns_defect_le and the rest of 5.1, feasibility 5.2, the rate 5.3, the stationarity comparison 5.4","state":"partial"}],"readme_sha":"8b20dcc7d0d5d3fb8899c8f5b34256a06f2b57f135425733511c37e83c2da706","roadmap":"StiefelPolarRetraction","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: StiefelPolarRetraction

This file documents the status of the StiefelPolarRetraction roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has just started. Its only result so far is the algebra of one cubic Newton–Schulz step on rectangular matrices, the first half of target 5.1. None of the three headline theorems has begun: the pullback constant `L + G`, the rate of polar gradient descent, and the rate of the one-step Newton–Schulz iteration. Layers 1–3 have nothing landed.

### Named results

- **The Gram-defect recursion of the Newton–Schulz step**: for `E = 1 − Aᵀ A`, the defect `1 − (Ψ A)ᵀ (Ψ A)` after one step is divisible by `E²`, the exact identity behind the quadratic decay of the defect along the Layer 5 iteration ([`Matrix.one_sub_transpose_newtonSchulz_mul_self`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/NewtonSchulz.html#Matrix.one_sub_transpose_newtonSchulz_mul_self)).
- **The step as a defect correction**: `Ψ A = A + ½ A E`, so the step moves `A` only by a multiple of its own defect ([`Matrix.newtonSchulz_eq_add_half_defect`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/NewtonSchulz.html#Matrix.newtonSchulz_eq_add_half_defect)). In particular, matrices with orthonormal columns, the points of the Stiefel manifold, are [fixed](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/NewtonSchulz.html#Matrix.newtonSchulz_eq_self).

### Notable definitions and infrastructure

- **The rectangular Newton–Schulz step** `Ψ A = ½ A (3 − Aᵀ A)`, using only matrix products, is defined as [`Matrix.newtonSchulz`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/NewtonSchulz.html#Matrix.newtonSchulz) (TauCeti#55141). It is a direct matrix formula. The roadmap's `nsStep` is instead SpectralSteepestDescent's `oddStep` with the cubic coefficients, carried over to matrices. Until the two are shown equal, the spectral description of the iterates (singular values `g^[m](tᵢ)`, polar factor unchanged) does not apply to this definition.

### Roadmap coverage

Layers 1, 2 and 3 are untouched. This includes the polar factor of `X + Z` and its distances from `X` and from `X + Z` (1.1–1.3), Li's perturbation bounds and their Stiefel instance (2.1–2.5), and the pullback constant and the rate (3.1, 3.2). Layer 4 is also untouched. The step it needs now exists, but neither its spectral behaviour at `X + Z` (4.1) nor the Newton–Schulz pullback bound (4.2) has been proved. Layer 5 is partial. The algebraic identities of 5.1 are in place: `Ψ A = A + ½ A E` and the factorisation of the new defect through `E²`. Still missing are the tangency and pairing identities of 5.1, the defect bound `ns_defect_le`, feasibility of the iterates (5.2), the rate (5.3) and the stationarity comparison (5.4).

## The frontier

- **Finish 5.1 (`ns_defect_le`)**: show that `‖Ψ A‖_op ≤ 1` and `‖1 − (Ψ A)ᵀ (Ψ A)‖_F ≤ (D + ‖Z‖_F²)²` when `‖Y‖_op ≤ 1` and `‖Z‖_F² ≤ 1/4`. The algebra is done. What remains is the eigenvalue localisation of `E` in `[−‖Z‖_F², 1]` and the norm estimates. Also needed are the tangency identity `Aᵀ A = Yᵀ Y + Zᵀ Z` for `Z = W Y` and the pairing `⟪∇f(Y), W Y⟫ = ⟪skew(∇f(Y) Yᵀ), W⟫`.
- **The stationarity measure (5.4)**: `½ ‖grad‖_F² ≤ ‖skew(G₀ Xᵀ)‖_F² ≤ ‖grad‖_F²` at a point. It depends on no other target and could be done at any time.
- **The polar factor of `X + Z` (1.1)**: the identity `(X + Z)ᵀ (X + Z) = 1 + Zᵀ Z` and `R = (X + Z)(1 + Zᵀ Z)^(-1/2)`. This opens 1.2 and 1.3, and through them the pullback constant (3.1), which is the roadmap's first headline theorem.
- **Identify `Matrix.newtonSchulz` with `oddStep cubicCoeffs`**: transported along `Matrix.toEuclideanLin`, the two should agree. This is the bridge Layer 4 needs to use SpectralSteepestDescent 3.2–4.1 at `X + Z`.
- **Li's square-case bound (2.1)**: this needs the Sylvester bound for unitarily invariant seminorms, which the roadmap names as an existing Tau Ceti declaration. Nothing here has started.
