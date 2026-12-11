<!--tauceti-status:v1 {"roadmap":"BallQuotientsAndComplexHyperbolicLattices","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83","ts":"2026-12-09T12:27:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"chart into projective space, G/K homeomorphism, Cartan decomposition, Ad vs supplier's Ad, boundary stabilisers and Heisenberg group (1.5), PU(1,1) and PSL(2,R) (1.6)","state":"partial"},{"id":"Layer 2","remaining":"Kahler form, Ricci form and curvature, distance formula, Schwarz-Pick (2.2-2.5)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"}],"readme_sha":"4dba4a38567497b874019c28840a0a2fa998c7003e912d12b83c01e0012a8c6c","roadmap":"BallQuotientsAndComplexHyperbolicLattices","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83"}-->
# Status: BallQuotientsAndComplexHyperbolicLattices

This file documents the status of the BallQuotientsAndComplexHyperbolicLattices roadmap up until `e84b508` (2026-12-09T12:27:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap's first headline theorem is proved: every biholomorphism of the ball comes from U(1, n). Layer 1 has the groups, both models of the ball, the action and the spectrum of the conjugation representation, but it lacks G/K, the Cartan decomposition and the boundary structure. Layer 2 has the biholomorphism group but not the Kähler metric. Layers 3–12 have not begun; they run from sub-balls and isometries through lattices, the quotient, its compactifications and Shimura data.

### Named results

- **PU(1, n) is the biholomorphism group of the ball** — a map restricts to a biholomorphism of the open unit ball exactly when it agrees there with the fractional linear map of an element of U(1, n), and that element is unique up to a unit scalar ([`biholomorphic_ball_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IndefiniteUnitaryGroup/Biholomorphism.html#TauCeti.Matrix.indefiniteUnitaryGroup.biholomorphic_ball_iff)).
- **Cartan's linearity theorem for the ball** — a biholomorphism of a ball in a complex normed space that fixes the origin is the restriction of a linear isometry ([`exists_linearIsometryEquiv_eqOn_ball`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/CartanUniqueness.html#AnalyticOnNhd.exists_linearIsometryEquiv_eqOn_ball)).
- **Transitivity of U(1, n) on the ball** — every point of the open unit ball is the image of the origin under some fractional linear map ([`exists_ballMap_zero_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IndefiniteUnitaryGroup/Ball.html#TauCeti.Matrix.indefiniteUnitaryGroup.exists_ballMap_zero_eq)). The stabiliser of the origin is the block-diagonal U(1) × U(n) ([`ballMap_zero_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IndefiniteUnitaryGroup/Ball.html#TauCeti.Matrix.indefiniteUnitaryGroup.ballMap_zero_eq_zero_iff)).
- **The spectrum of the conjugation representation** — when the characteristic polynomial of g in U(p, q) splits, as it always does over ℂ, the eigenvalues of Ad([g]) are the (p + q)² ratios λ/μ of eigenvalues of g, counted with multiplicity ([`charpoly_innerAut_mk`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/IndefiniteUnitaryGroup/Projective.html#TauCeti.Matrix.ProjectiveIndefiniteUnitaryGroup.charpoly_innerAut_mk)). The roadmap defines neatness through these eigenvalues.
- **The Cayley transform on the closed ball** — in finite dimension, the Cayley transform is a homeomorphism from the closed unit ball onto the closure of the Siegel domain in the one-point compactification, and it sends b₀ to ∞ ([`closedBallHomeomorphClosureSiegelDomain`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SiegelDomain.html#TauCeti.closedBallHomeomorphClosureSiegelDomain)).

### Notable definitions and infrastructure

- **The projective indefinite unitary group** ([`ProjectiveIndefiniteUnitaryGroup`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/IndefiniteUnitaryGroup/Projective.html#TauCeti.Matrix.ProjectiveIndefiniteUnitaryGroup)) is U(p, q) modulo its centre, the unit scalars. It is Hausdorff, and Ad [embeds it as a closed subset](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IndefiniteUnitaryGroup/Projective.html#TauCeti.Matrix.ProjectiveIndefiniteUnitaryGroup.isClosedEmbedding_innerAut).
- **The fractional linear map** ([`ballMap`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IndefiniteUnitaryGroup/Ball.html#Matrix.GeneralLinearGroup.ballMap)) is defined for every invertible matrix. It is differentiable on the closed ball for U(1, q), and it satisfies the transformation rule 1 − ‖g·w‖² = (1 − ‖w‖²)/‖a + bᵀw‖². The invariant Kähler form of Layer 2 will be built on that rule.
- **Neatness under conjugation** ([`isNeat_ofLinearEquiv_innerAut`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/InnerAut/Charpoly.html#Matrix.GeneralLinearGroup.isNeat_ofLinearEquiv_innerAut)) says that if g is neat, so is X ↦ gXg⁻¹. This is the step that turns Selberg's lemma in eigenvalue form into neat lattices in §6.4.

### Roadmap coverage

**Layer 1 is partial.**
- §1.1 is essentially done. The comparison with the RealSemisimpleLieGroups conventions is not evidenced.
- §1.2 has PU, a faithful continuous Ad with closed image, and the spectrum of Ad. It lacks the identification of Ad on 𝔰𝔩ₙ₊₁ with the complexified supplier's adjoint representation.
- §1.3 has the Siegel model and the Cayley transform, but not the chart into projective space.
- §1.4 has the action, transitivity, the kernel and the stabiliser. It lacks G/K ≅ B, the Cartan decomposition and unimodularity.
- §1.5 and §1.6 are untouched.

**Layer 2 is partial.** §2.1 is done in the form that the acceptance test asks for. Whether Cartan's uniqueness theorem is proved for arbitrary bounded domains, rather than for balls, is not established here. §§2.2–2.5 are untouched: the Kähler form, Ricci form and curvature, the distance and Schwarz–Pick.

**Layers 3–12 are untouched.**

## The frontier

- **The Kähler form (§2.2)** — define ω = −i∂∂̄ log(1 − |w|²) on the ball and prove that it is U(1, n)-invariant, using the transformation rule for 1 − ‖w‖² that is already proved. Curvature, distance and Schwarz–Pick (§§2.3–2.5) build on it.
- **Ad versus the supplier's Ad (§1.2)** — show that on 𝔰𝔩ₙ₊₁(ℂ), Ad is the complexification of RealSemisimpleLieGroups' adjoint representation, so that the two define the same neat subgroups. This is the last open item of §1.2.
- **The projective model and G/K (§§1.3–1.4)** — identify w ↦ [1 : w] with the inverse affine chart of ℙⁿ, and prove that the orbit map G/K → B is a homeomorphism. Both read RealSemisimpleLieGroups §5.7 in the conventions used here.
- **The Cartan decomposition and unimodularity (§1.4)** — make LieGroups Layer 9's KAK decomposition explicit on the ball, and deduce that G is unimodular.
- **Boundary structure (§1.5)** — define the boundary stabilisers, the Heisenberg group N and the horoballs {ρ > c} in the Siegel model. This opens Layer 4.
