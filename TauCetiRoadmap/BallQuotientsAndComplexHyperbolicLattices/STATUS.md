<!--tauceti-status:v1 {"roadmap":"BallQuotientsAndComplexHyperbolicLattices","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70","ts":"2026-12-16T08:48:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"chart into projective space, G/K homeomorphism, KAK on the ball and unimodularity, Ad vs supplier's Ad, boundary stabilisers and Heisenberg group (1.5)","state":"partial"},{"id":"Layer 2","remaining":"omega as closed (1,1)-form, volume density, Ricci form and curvature (2.3), ballDist as Riemannian distance with geodesics and completeness (2.4)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"}],"readme_sha":"4dba4a38567497b874019c28840a0a2fa998c7003e912d12b83c01e0012a8c6c","roadmap":"BallQuotientsAndComplexHyperbolicLattices","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70"}-->
# Status: BallQuotientsAndComplexHyperbolicLattices

This file documents the status of the BallQuotientsAndComplexHyperbolicLattices roadmap up until `b1f6289` (2026-12-16T08:48:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The biholomorphism group of the ball is identified with PU(1, n). The invariant Kähler metric, the invariant distance and the Schwarz–Pick contraction are proved, and so is the case n = 1, PSL(2, ℝ) ≅ PU(1, 1). Layers 1 and 2 are still partial: the projective model, G/K, the Cartan decomposition on the ball, the boundary structure, curvature and the Riemannian meaning of the distance are open. Layers 3–12 have not begun.

### Named results

- **PU(1, n) is the biholomorphism group of the ball**: a map restricts to a biholomorphism of the open unit ball exactly when it agrees there with the fractional linear map of an element of U(1, n), and that element is unique up to a unit scalar ([`biholomorphic_ball_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IndefiniteUnitaryGroup/Biholomorphism.html#TauCeti.Matrix.indefiniteUnitaryGroup.biholomorphic_ball_iff)).
- **Invariance of the Kähler metric**: the Levi form of −log(1 − |w|²) is preserved by every element of U(1, n), because the potential changes by a pluriharmonic term log‖a + bᵀw‖² ([`leviForm_neg_log_one_sub_norm_sq_ballMap`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IndefiniteUnitaryGroup/KahlerPotential.html#Matrix.GeneralLinearGroup.leviForm_neg_log_one_sub_norm_sq_ballMap)). Its coefficients, its determinant (1 − |w|²)^−(n+1) and its Siegel-model counterpart under the Cayley transform are computed too.
- **The Schwarz–Pick contraction between balls**: no holomorphic map from one complex ball into another, of any dimensions, increases the closed-form distance ([`ballDist_le_ballDist_of_mapsTo_ball`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IndefiniteUnitaryGroup/SchwarzPick.html#TauCeti.ballDist_le_ballDist_of_mapsTo_ball)), and U(1, n) [preserves that distance](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IndefiniteUnitaryGroup/Isometry.html#Matrix.GeneralLinearGroup.ballDist_ballMap).
- **PSL(2, ℝ) ≅ PU(1, 1)**: conjugation by the Cayley matrix is an isomorphism of topological groups, and it intertwines the action on the disc with the Möbius action on the upper half-plane ([`pslEquivProjectiveIndefiniteUnitaryGroup`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IndefiniteUnitaryGroup/PSL2R.html#TauCeti.Matrix.pslEquivProjectiveIndefiniteUnitaryGroup)).
- **The spectrum of the conjugation representation**: when the characteristic polynomial of g in U(p, q) splits, the eigenvalues of Ad([g]) are the ratios λ/μ of eigenvalues of g, counted with multiplicity ([`charpoly_innerAut_mk`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/IndefiniteUnitaryGroup/Projective.html#TauCeti.Matrix.ProjectiveIndefiniteUnitaryGroup.charpoly_innerAut_mk)). The roadmap defines neatness through exactly these eigenvalues.

### Notable definitions and infrastructure

- **The fractional linear map** ([`ballMap`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IndefiniteUnitaryGroup/Ball.html#Matrix.GeneralLinearGroup.ballMap)) is defined for every invertible matrix and is smooth wherever its denominator does not vanish. The action, the biholomorphism theorem and the polarized transformation rule for 1 − ⟪w, w′⟫ are all stated through it.
- **The closed-form distance** ([`ballDist`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Euclidean/BallDist.html#TauCeti.ballDist)) is the README's expression √2·arcosh(|1 − ⟪w, w′⟫|/√((1 − |w|²)(1 − |w′|²))). It is symmetric and nonnegative, and its value at the origin is √2·artanh|w|.
- **The projective indefinite unitary group** ([`ProjectiveIndefiniteUnitaryGroup`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/IndefiniteUnitaryGroup/Projective.html#TauCeti.Matrix.ProjectiveIndefiniteUnitaryGroup)) is U(p, q) modulo the unit scalars. It is Hausdorff, and Ad embeds it as a closed subset.

### Roadmap coverage

**Layer 1 is partial.**
- §1.1 is essentially done.
- §1.2 lacks the comparison of Ad with the supplier's adjoint representation on 𝔰𝔩ₙ₊₁.
- §1.3 has the Siegel model and the Cayley transform, but not the chart into projective space.
- §1.4 has the action, transitivity, the kernel and the stabiliser of the origin. A polar decomposition of U(p, q) is present ([`existsUnique_fromBlocksHom_mul_exp`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IndefiniteUnitaryGroup/Polar.html#TauCeti.Matrix.indefiniteUnitaryGroup.existsUnique_fromBlocksHom_mul_exp)), but G/K ≅ B, the KAK form on the ball and unimodularity are not.
- §1.5 is untouched.
- §1.6 is done.

**Layer 2 is partial.**
- §2.1 is done.
- §2.2 has the Levi-form coefficients, the determinant, invariance and the Siegel form. It lacks ω as a closed real (1,1)-form identified with the supplier's metric, the volume density, and the comparison with the Poincaré metric for n = 1.
- §2.3 is untouched.
- §2.4 has the distance formula and its invariance. It lacks the identification with the Riemannian distance, the geodesics and completeness.
- §2.5 is done in its distance form.

**Layers 3–12 are untouched.**

## The frontier

- **Ricci form and curvature (§2.3)**: Ric(ω) = −(n + 1)ω follows from the determinant formula that is already proved. Holomorphic sectional curvature −2 and the uniqueness of invariant Kähler forms are still to come.
- **ω as a Kähler form and its Riemannian distance (§§2.2, 2.4)**: put the Levi form into ComplexKahlerGeometry's form carrier, prove it closed, and show that `ballDist` is its Riemannian distance. Neither the triangle inequality nor the geodesics through 0 are yet in the tree.
- **Ad versus the supplier's Ad (§1.2)**: on 𝔰𝔩ₙ₊₁(ℂ), show that Ad is the complexification of RealSemisimpleLieGroups' adjoint representation. This is the last open item of §1.2.
- **The projective model, G/K and the Cartan decomposition (§§1.3–1.4)**: identify w ↦ [1 : w] with the inverse affine chart, prove G/K ≅ B, read the KAK decomposition on the ball and deduce unimodularity.
- **Boundary structure (§1.5)**: the boundary stabilisers, the Heisenberg group N and the horoballs {ρ > c} in the Siegel model. These open Layer 4.
