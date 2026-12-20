<!--tauceti-status:v1 {"roadmap":"GammaBetaAndLaplaceIntegralsOnMatrixCones","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.1 determinant law of the quadratic representation in a Euclidean Jordan algebra; §1.2 charpoly_sqrtConj_swap","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"d0cca48d1db7fa65dc76b1cee30c129052ffa53a154aa6682a0da5d30d175bdb","roadmap":"GammaBetaAndLaplaceIntegralsOnMatrixCones","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: GammaBetaAndLaplaceIntegralsOnMatrixCones

This file documents the status of the GammaBetaAndLaplaceIntegralsOnMatrixCones roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The triangular coordinates and generalized powers of §1.3 are done for real symmetric and complex Hermitian matrices alike. Their two missing neighbours in Layer 1 are the Jordan-algebraic determinant law and the product-argument check. Layers 2 to 4 have not begun: the measures and Jacobians, the gamma, beta and Dirichlet integrals, and the Laplace transform.

### Named results

- **The triangular decomposition of the cone** — every positive definite matrix over `ℝ` or `ℂ` is `T Tᴴ` for exactly one lower triangular `T` with positive diagonal ([`existsUnique_lowerGram`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GeneralizedPower.html#TauCeti.SelfAdjointMatrix.existsUnique_lowerGram)).
- **Uniqueness of the Cholesky factorization** — over `ℝ` or `ℂ`, an upper triangular matrix with positive diagonal is determined by `Rᴴ R` ([`Matrix.IsUpperTriangular.eq_of_conjTranspose_mul_self_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Triangular.html#Matrix.IsUpperTriangular.eq_of_conjTranspose_mul_self_eq)).
- **Generalized powers of `T Tᴴ`** — `Δ_s(T Tᴴ) = ∏ᵢ |tᵢᵢ|^(2sᵢ)` for lower triangular `T` with nonzero real diagonal ([`vectorPower_lowerGram`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GeneralizedPower.html#TauCeti.SelfAdjointMatrix.vectorPower_lowerGram)).
- **Triangular multiplicativity of generalized powers** — `Δ_s(T Y Tᴴ) = Δ_s(T Tᴴ) Δ_s(Y)`, proved whenever `T` has nonzero real diagonal and `Y` has nonzero leading minors, which is more general than the roadmap's positive definite case. Layer 3 will evaluate the gamma and beta integrals through this identity ([`vectorPower_selfAdjointConjugate_lowerPart`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GeneralizedPower.html#TauCeti.SelfAdjointMatrix.vectorPower_selfAdjointConjugate_lowerPart)).

### Notable definitions and infrastructure

- **Generalized powers** — `Δ_s(X) = ∏ⱼ (Δⱼ X / Δⱼ₋₁ X)^(sⱼ)` through real logarithms. It is additive in the exponent, and for constant exponents it reduces to a power of the determinant, so the vector-exponent gamma and beta integrals can be stated with it ([`vectorPower`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GeneralizedPower.html#TauCeti.SelfAdjointMatrix.vectorPower), built on [`leadingMinor`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GeneralizedPower.html#TauCeti.SelfAdjointMatrix.leadingMinor)).
- **Triangular coding by self-adjoint matrices** — a lower triangular matrix with real diagonal is coded by the self-adjoint matrix with the same lower entries. The chart where the diagonal is positive and the Gram map `A ↦ T Tᴴ` let a single measure serve both sides of the triangular change of variables in §2.3 ([`lowerPart`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GeneralizedPower.html#TauCeti.SelfAdjointMatrix.lowerPart), [`lowerChart`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GeneralizedPower.html#TauCeti.SelfAdjointMatrix.lowerChart), [`lowerGram`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GeneralizedPower.html#TauCeti.SelfAdjointMatrix.lowerGram)).

### Roadmap coverage

Layer 1 is partial. §1.3 is done. §1.1 is open: a search of the tree index finds neither the determinant law `det(P(x) y) = det(x)² det(y)` nor `(Det P(x))^r = (det x)^(2n)` in a Euclidean Jordan algebra. The §1.2 check `charpoly_sqrtConj_swap` is also absent, although its proof is given in `Suggested.lean`. Layers 2, 3 and 4 are untouched. The tree index has none of the following: the coordinate measure, the invariant measure, the congruence and inversion Jacobians, the triangular, spectral or logarithmic changes of variables, the gamma function of the cone, the beta and Dirichlet integrals, polar coordinates, the tube logarithm, the Laplace transform, its inversion, or the convolution theorem. The suppliers' real-symmetric Cholesky change of variables for `symmetricLebesgue` exists, but this roadmap's version for both fields does not.

## The frontier

- **Coordinate and invariant measures (§§2.1–2.2)** — define `coordVolume` and `invMeasure` and move `coordVolume_real` and `coordVolume_complex` from `Suggested.lean`. Then prove the congruence and inversion Jacobians and the invariance of `d_*X`. These rest on existing supplier results only.
- **The triangular change of variables (§2.3)** — `dX = 2^m ∏ᵢ tᵢᵢ^(1 + d(m − i)) dT` on `lowerChart`. The bijection it needs is now in place through the uniqueness of the decomposition; what remains is the block-triangular derivative and the change-of-variables formula.
- **The gamma function of the cone (§3.1)** — `coneGammaVec` and the integral `integral_vectorPower`, with its exact convergence region. It needs §2.3 and now has the triangular multiplicativity it relies on.
- **Product arguments (§1.2)** — `charpoly_sqrtConj_swap`, whose proof is already written in `Suggested.lean` and only needs to be moved.
- **The determinant law (§1.1)** — `det_quadratic_frame` and `det_linearMap_quadratic`. These need EuclideanJordanAlgebras §§2.4, 3.1, 6.1 and 6.2; no later section of this roadmap uses them.
