<!--tauceti-status:v1 {"roadmap":"BallQuotientsAndComplexHyperbolicLattices","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3","ts":"2026-12-23T07:35:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Ad vs supplier's Ad on sl(n+1) (1.2), G/K ≅ B and KAK on the ball (1.4), comparison of P = N⋊(M×A) with the supplier's minimal parabolic (1.5)","state":"partial"},{"id":"Layer 2","remaining":"omega as closed (1,1)-form and volume density (2.2), Ricci form and curvature (2.3), ballDist as Riemannian distance with completeness (2.4)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"specialise lattices to PU(1,n) (5.1), proper discontinuity iff discrete (5.2), covolume equals omega-volume of the quotient (5.3)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"}],"readme_sha":"4dba4a38567497b874019c28840a0a2fa998c7003e912d12b83c01e0012a8c6c","roadmap":"BallQuotientsAndComplexHyperbolicLattices","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3"}-->
# Status: BallQuotientsAndComplexHyperbolicLattices

This file documents the status of the BallQuotientsAndComplexHyperbolicLattices roadmap up until `acc4df3` (2026-12-23T07:35:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The ball, its group and its boundary are mostly in place: PU(1, n) is the biholomorphism group, the boundary stabilisers are the parabolic groups N ⋊ (M × A), G is unimodular, and the invariant Kähler metric, distance and Schwarz–Pick contraction are proved. Layers 1 and 2 are partial, missing G/K ≅ B, the Cartan decomposition on the ball, curvature and the Riemannian meaning of the distance. Layer 5 has only general lattice facts. Layers 3, 4 and 6–12 have not begun.

### Named results

- **PU(1, n) is the biholomorphism group of the ball**: a map restricts to a biholomorphism of the open unit ball exactly when it agrees there with the fractional linear map of an element of U(1, n), unique up to a unit scalar ([`biholomorphic_ball_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IndefiniteUnitaryGroup/Biholomorphism.html#TauCeti.Matrix.indefiniteUnitaryGroup.biholomorphic_ball_iff)).
- **The stabiliser of a boundary point is the parabolic group**: the stabiliser of the pole is the image of N ⋊ (M × A), where N is the group of Heisenberg translations, M the rotations and A the dilations, and the two are isomorphic ([`range_toProjective`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IndefiniteUnitaryGroup/BoundaryStabilizer.html#TauCeti.SiegelParabolic.range_toProjective), [`equivStabilizer`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IndefiniteUnitaryGroup/BoundaryStabilizer.html#TauCeti.SiegelParabolic.equivStabilizer)).
- **Unimodularity of PU(p, q)**: every Haar measure is invariant on both sides ([`modularCharacter_eq_one`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IndefiniteUnitaryGroup/Haar/Unimodular.html#TauCeti.Matrix.ProjectiveIndefiniteUnitaryGroup.modularCharacter_eq_one)). Layer 5 needs this to make left and right covolumes agree.
- **Invariance of the Kähler metric**: the Levi form of −log(1 − |w|²) is preserved by U(1, n), because the potential changes by a pluriharmonic term ([`leviForm_neg_log_one_sub_norm_sq_ballMap`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IndefiniteUnitaryGroup/KahlerPotential.html#Matrix.GeneralLinearGroup.leviForm_neg_log_one_sub_norm_sq_ballMap)).
- **The Schwarz–Pick contraction between balls**: no holomorphic map from one complex ball into another increases the distance ([`ballDist_le_ballDist_of_mapsTo_ball`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IndefiniteUnitaryGroup/SchwarzPick.html#TauCeti.ballDist_le_ballDist_of_mapsTo_ball)).

### Notable definitions and infrastructure

- **The closed-form distance** ([`ballDist`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Euclidean/BallDist.html#TauCeti.ballDist)) is now an invariant metric on the ball. It satisfies [the triangle inequality](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IndefiniteUnitaryGroup/Isometry.html#TauCeti.ballDist_triangle), and any two points lie on a translate of a geodesic line s ↦ tanh(s/√2)·v.
- **Horoballs at every boundary point** ([`horoball`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IndefiniteUnitaryGroup/Horoball.html#TauCeti.horoball)) are defined through the height (1 − ‖w‖²)/‖1 − ⟪b, w⟫‖². They are nested, exhaust the ball and are permuted by G, and under the Cayley transform those at the pole become {ρ > c}. Layers 4 and 6 build on them.
- **The projective model** ([`ballHomeomorphProjectiveBall`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IndefiniteUnitaryGroup/ProjectiveBall.html#TauCeti.ballHomeomorphProjectiveBall)): w ↦ [1 : w] is the inverse of the standard affine chart, analytic and equivariant, and it extends to the closed ball. This is the Borel embedding of Layers 11–12.

### Roadmap coverage

**Layer 1 is partial.**
- §§1.1, 1.3 and 1.6 are done; §1.6 is PSL(2, ℝ) ≅ PU(1, 1).
- §1.2 lacks the comparison of Ad with the supplier's adjoint representation.
- §1.4 has the action, the stabiliser of the origin, a polar decomposition and unimodularity. It lacks G/K ≅ B and the KAK form on the ball.
- §1.5 has transitivity on the sphere, horoballs, the Heisenberg group with its centre and commutators, and P_∞ = N ⋊ (M × A). It lacks the comparison with the supplier's minimal parabolic datum.

**Layer 2 is partial.**
- §§2.1 and 2.5 are done.
- §2.2 lacks ω as a closed (1,1)-form, the volume density and the n = 1 comparison.
- §2.3 is untouched.
- §2.4 has the distance formula, invariance, the metric axioms and the geodesics through 0. It lacks the identification with the Riemannian distance and completeness.

**Layer 5 is partial.** It has §5.1's general facts on finite index, commensurability, covolume scaling and conjugates. It lacks the specialisation to PU(1, n), §5.2 and §5.3.

**Layers 3, 4 and 6–12 are untouched.** The tree index has no sub-balls, no classification of isometries of the ball and no Margulis lemma for PU(1, n).

## The frontier

- **ω as a Kähler form and its Riemannian distance (§§2.2, 2.4)**: prove the Levi form closed, and show that `ballDist` is its Riemannian distance.
- **Ricci form and curvature (§2.3)**: Ric(ω) = −(n + 1)ω should follow from the proved determinant formula. Holomorphic sectional curvature −2 and the uniqueness of invariant Kähler forms remain.
- **G/K ≅ B and the Cartan decomposition (§1.4)**: show that the orbit map from G/K is a homeomorphism, and read KAK on the ball. With the [cocompactness criterion for proper transitive actions](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/GroupAction/Cocompact.html#TauCeti.compactSpace_quotient_iff_compactSpace_orbitRelQuotient), this would give "Γ is cocompact iff Γ\B is compact".
- **Lattices in PU(1, n) (§§5.1–5.3)**: specialise the lattice notion to G, prove that a subgroup acts properly discontinuously exactly when it is discrete, and identify covolume with ω-volume. The last needs §2.2's volume density.
- **Classification of isometries (§4.1)**: define elliptic, parabolic and loxodromic elements through fixed points on the ball and the sphere.
