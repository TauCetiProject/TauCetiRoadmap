<!--tauceti-status:v1 {"roadmap":"StiefelPolarRetraction","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the formula R = (X+Z)(1+ZᵀZ)^(-1/2), singular values and nearest point in 1.1; norm_polar_sub_le (1.2) and norm_polar_sub_sub_le (1.3)","state":"partial"},{"id":"Layer 2","remaining":"Li's bounds 2.1–2.4 for unitarily invariant seminorms and the Stiefel instance 2.5","state":"untouched"},{"id":"Layer 3","remaining":"the pullback constant polar_pullback_le and the rate sum_sq_norm_rgrad_le","state":"untouched"},{"id":"Layer 4","remaining":"nsStep as oddStep cubicCoeffs, its spectral behaviour at X + Z (4.1), and ns_pullback_le (4.2)","state":"untouched"},{"id":"Layer 5","remaining":"ns_defect_le and the rest of 5.1, feasibility 5.2, the rate 5.3, the stationarity comparison 5.4","state":"partial"}],"readme_sha":"8b20dcc7d0d5d3fb8899c8f5b34256a06f2b57f135425733511c37e83c2da706","roadmap":"StiefelPolarRetraction","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: StiefelPolarRetraction

This file documents the status of the StiefelPolarRetraction roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two foundations are in place. The first is the polar retraction at matrix level, with the fact that it lands on the Stiefel manifold. The second is the exact algebra of one cubic Newton–Schulz step. Layers 1 and 5 are partial. None of the three headline theorems has begun, and Layers 2, 3 and 4 have nothing landed.

### Named results

- **The polar retraction stays on the manifold**: if `X` has orthonormal columns and `Z` is tangent at `X`, the polar factor `R` of `X + Z` has orthonormal columns, and it [preserves Euclidean length](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Polar/Stiefel.html#Matrix.norm_toEuclideanLin_polarFactor_add_apply_of_tangent) ([`Matrix.transpose_polarFactor_add_mul_self_eq_one_of_tangent`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Polar/Stiefel.html#Matrix.transpose_polarFactor_add_mul_self_eq_one_of_tangent)).
- **The Gram identity at a tangent step**: `(X + Z)ᵀ (X + Z) = 1 + Zᵀ Z`, so `X + Z` [is injective](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Gram/Stiefel.html#Matrix.add_mulVec_injective_of_tangent). Every later constant of Layers 1 and 4 starts from this identity ([`Matrix.transpose_add_mul_self_of_tangent`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Gram/Stiefel.html#Matrix.transpose_add_mul_self_of_tangent)).
- **The Gram-defect recursion of the Newton–Schulz step**: for `E = 1 − Aᵀ A`, the defect after one step is divisible by `E²`. This exact identity is what makes the defect shrink quadratically along the Layer 5 iteration ([`Matrix.one_sub_transpose_newtonSchulz_mul_self`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/NewtonSchulz.html#Matrix.one_sub_transpose_newtonSchulz_mul_self)). The step [adds `½ A E`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/NewtonSchulz.html#Matrix.newtonSchulz_eq_add_half_defect) and fixes points of the manifold.

### Notable definitions and infrastructure

- **The matrix polar factor** [`Matrix.polarFactor`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Polar/Rectangular.html#Matrix.polarFactor) is Tau Ceti's canonical polar factor transported along `Matrix.toEuclideanLin`, and it vanishes on the kernel. It plays the role of the roadmap's `matrixPolarFactor`. For any matrix of full column rank it [has orthonormal columns](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Polar/Rectangular.html#Matrix.conjTranspose_polarFactor_mul_self_eq_one_of_mulVec_injective).
- **The rectangular Newton–Schulz step** [`Matrix.newtonSchulz`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/NewtonSchulz.html#Matrix.newtonSchulz), `Ψ A = ½ A (3 − Aᵀ A)`, is a direct matrix formula. The roadmap's `nsStep` is instead SpectralSteepestDescent's `oddStep cubicCoeffs` carried over to matrices. Those two definitions exist in the tree, but no result yet identifies them with this step. Until one does, the spectral description of the iterates does not apply here.

### Roadmap coverage

Layer 1 is partial. Target 1.1 has its Gram identity, injectivity and orthonormality of `R`. Still open are the formula `R = (X + Z)(1 + Zᵀ Z)^(-1/2)`, the singular values `√(1 + sᵢ²)`, and the nearest-point property, together with the distance bounds 1.2 and 1.3. Layer 5 is partial: only the algebraic identities of 5.1 are in place. Layers 2, 3 and 4 are untouched. The tree index has no perturbation bound for two polar factors, no `SmoothOnOpBall` or pullback statement, and no Newton–Schulz result at `X + Z`.

## The frontier

- **The distance bounds 1.2 and 1.3**: prove `‖R − X‖_F ≤ ‖Z‖_F` and `‖R − X − Z‖_F ≤ ½ ‖Z‖_F²` (with the operator-norm form of the second). First finish 1.1 by writing `R` through `(1 + Zᵀ Z)^(-1/2)` in the matrix functional calculus. These two bounds are all that the pullback constant needs from Layer 1.
- **The pullback constant (3.1)**: define `opUnitBall` and `SmoothOnOpBall` and prove `f(R) ≤ f(X) + ⟪∇f(X), Z⟫ + ((L + G)/2) ‖Z‖_F²`, using 1.2, 1.3 and the descent lemma. The rate 3.2 follows from it by telescoping.
- **Finish 5.1 (`ns_defect_le`)**: show `‖Ψ A‖_op ≤ 1` and `‖1 − (Ψ A)ᵀ (Ψ A)‖_F ≤ (D + ‖Z‖_F²)²`. This also needs the tangency and pairing identities for `Z = W Y`. The algebra is done, and what remains are the eigenvalue localisation of `E` and the norm estimates.
- **The stationarity measure (5.4)**: `½ ‖grad‖_F² ≤ ‖skew(G₀ Xᵀ)‖_F² ≤ ‖grad‖_F²` at a point. It depends on no other target.
- **Bridge `Matrix.newtonSchulz` to `oddStep cubicCoeffs`**: Layer 4 needs this to use the existing spectral theory of odd steps at `X + Z`.
