<!--tauceti-status:v1 {"roadmap":"BallQuotientsAndComplexHyperbolicLattices","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"chart into projective space, G/K homeomorphism, Cartan decomposition, spectrum of Ad, boundary stabilisers and Heisenberg group (1.5), PU(1,1) and PSL(2,R) (1.6)","state":"partial"},{"id":"Layer 2","remaining":"biholomorphism theorem from Cartan linearity; Kahler form, Ricci and curvature, distance formula, Schwarz-Pick","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"}],"readme_sha":"ec3e4e664945a8c072ef2333254b86c4f1671fae543b3527793bee52802068ed","roadmap":"BallQuotientsAndComplexHyperbolicLattices","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: BallQuotientsAndComplexHyperbolicLattices

This file documents the status of the BallQuotientsAndComplexHyperbolicLattices roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The matrix side of Layer 1 is mostly done: the groups U(p, q) and PU(p, q), the action of U(1, n) on the bounded ball, and the Cayley transform to the Siegel domain. Layer 2 has the linearity half of Cartan's theorem. Everything from sub-balls and isometries (Layer 3) through lattices, the quotient, its compactifications and Shimura data (Layer 12) has not begun.

### Named results

- **Transitivity of U(1, n) on the ball** — every point of the open unit ball is the image of the origin under some fractional linear map of U(1, n) ([`exists_ballMap_zero_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IndefiniteUnitaryGroup/Ball.html#TauCeti.Matrix.indefiniteUnitaryGroup.exists_ballMap_zero_eq)). The stabiliser of the origin is the block-diagonal U(1) × U(n) ([`ballMap_zero_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IndefiniteUnitaryGroup/Ball.html#TauCeti.Matrix.indefiniteUnitaryGroup.ballMap_zero_eq_zero_iff)).
- **The kernel of the ball action is the centre** — an element of U(1, n) acts trivially on the ball exactly when it is a unit scalar ([`ker_ballHomeomorph`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IndefiniteUnitaryGroup/Ball.html#TauCeti.Matrix.indefiniteUnitaryGroup.ker_ballHomeomorph)). The centre of U(p, q) is those scalars ([`center_eq_range_scalarHom`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/IndefiniteUnitaryGroup.html#TauCeti.Matrix.indefiniteUnitaryGroup.center_eq_range_scalarHom)), so PU(1, n) acts faithfully.
- **The Cayley transform on the closed ball** — for finite-dimensional E, the Cayley transform is a homeomorphism from the closed unit ball onto the closure of the Siegel domain in the one-point compactification, sending b₀ to ∞ ([`closedBallHomeomorphClosureSiegelDomain`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SiegelDomain.html#TauCeti.closedBallHomeomorphClosureSiegelDomain)).
- **Cartan's linearity theorem for the ball** — a biholomorphism of a ball in a complex normed space that fixes the origin is the restriction of a linear isometry ([`exists_linearIsometryEquiv_eqOn_ball`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/CartanUniqueness.html#AnalyticOnNhd.exists_linearIsometryEquiv_eqOn_ball)).
- **Faithfulness of the conjugation representation** — Ad embeds PU(p, q) as a closed subset of the maps of the matrix algebra with the topology of pointwise convergence ([`isClosedEmbedding_innerAut`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IndefiniteUnitaryGroup/Projective.html#TauCeti.Matrix.ProjectiveIndefiniteUnitaryGroup.isClosedEmbedding_innerAut)). This is the representation through which the roadmap defines neat lattices.

### Notable definitions and infrastructure

- **The projective indefinite unitary group** ([`ProjectiveIndefiniteUnitaryGroup`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/IndefiniteUnitaryGroup/Projective.html#TauCeti.Matrix.ProjectiveIndefiniteUnitaryGroup)) is U(p, q) modulo its centre. It is Hausdorff, and U(p, q) is locally compact and second countable, which is the setting the later lattice layers need.
- **The fractional linear map** ([`ballMap`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IndefiniteUnitaryGroup/Ball.html#Matrix.GeneralLinearGroup.ballMap)) is defined for every invertible matrix. It has a cocycle for its denominator and the transformation rule 1 − ‖g·w‖² = (1 − ‖w‖²)/‖a + bᵀw‖², the identity the invariant Kähler form of Layer 2 will be built on.
- **The Siegel domain and its height** ([`siegelDomain`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SiegelDomain.html#TauCeti.siegelDomain)) have the formula ρ(C(w)) = (1 − ‖w‖²)/‖1 − wₙ‖² relating the height to the ball. This is the model in which Layers 1.5 and 4 describe horoballs and parabolic subgroups.

### Roadmap coverage

Layer 1 is partial. §1.1 (form, inverse, conjugate transpose, unitary determinant, U(p) × U(q), centre) is essentially done. The comparison with the RealSemisimpleLieGroups conventions is not evidenced. In §1.2, PU and a faithful, continuous Ad with closed image exist. The spectrum of Ad and the comparison with the supplier's adjoint representation are missing. In §1.3 the Siegel model and Cayley transform are done, but the chart ι into projective space is not. In §1.4 the bounded-model action, transitivity, kernel and stabiliser are done. G/K ≅ B, the Cartan decomposition and unimodularity are not. §1.5 (boundary stabilisers, Heisenberg group, horoballs) and §1.6 (PU(1,1) ≅ PSL(2,ℝ)) are untouched. Layer 2 is partial: it has Cartan linearity and the transformation law of 1 − ‖w‖², but not the biholomorphism theorem, the Kähler form, its curvature, the distance or Schwarz–Pick. Layers 3–12 are untouched.

## The frontier

- **The biholomorphism group of the ball (§2.1)** — combine Cartan linearity with transitivity and the stabiliser of the origin to prove `biholomorphic_ball_iff`: every biholomorphism of B is `ballMap g` for a g in U(1, n), unique up to a unit scalar. Whether the landed uniqueness statement covers arbitrary bounded domains, as the README asks, is not established here.
- **The projective model and G/K (§§1.3–1.4)** — identify w ↦ [1 : w] with the inverse affine chart of ℙⁿ, and prove that the orbit map G/K → B is a homeomorphism. Both read RealSemisimpleLieGroups §5.7 in the conventions here.
- **The Cartan decomposition and unimodularity (§1.4)** — make LieGroups Layer 9's `kakDecomposition` explicit on the ball, and deduce that G is unimodular.
- **The spectrum of Ad (§1.2)** — show that the eigenvalues of Ad([g]) are the ratios λᵢ/λⱼ. Neatness, and so Selberg's lemma in Layer 6, rests on this.
- **Boundary structure (§1.5)** — define the boundary stabilisers, the Heisenberg group N and the horoballs {ρ > c} in the Siegel model, which is now available. This opens Layer 4.
