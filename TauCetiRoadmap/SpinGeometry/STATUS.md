<!--tauceti-status:v1 {"roadmap":"SpinGeometry","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db","ts":"2026-12-30T07:02:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the tensor-product computations attached to the geometric convention (G1.2)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"Clifford algebra bundles (G3.1), Hermitian Clifford modules (G3.2), compatibility with tensor/dual/pullback connections (G3.3), exterior connection (G3.4)","state":"partial"},{"id":"Layer 4","remaining":"descent and smooth lifts (G4.2); Čech obstruction class and its converse (G4.3); H¹ bijection and associative direct sums (G4.4); rank-two criterion (G4.4a)","state":"partial"},{"id":"Layer 5","remaining":"half-spin subbundles and spin connection for Spin structures (G5.1); bundle products (G5.2); square-root equivalence (G5.3); G5.0 bundle","state":"partial"},{"id":"Layer 6","remaining":"closed-manifold domains and chiral blocks (G6.1); real index G6.0; nonnegative-curvature kernel (G6.3); G6.4-G6.7","state":"partial"}],"readme_sha":"af71d99f408d37e67296bb2a1b550a9300918d299f638bd36d6e302808bdb078","roadmap":"SpinGeometry","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db"}-->
# Status: SpinGeometry

This file documents the status of the SpinGeometry roadmap up until `454fb9b` (2026-12-30T07:02:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The fibrewise algebra is essentially complete, and the local theory of Dirac operators reaches the Weitzenböck and Lichnerowicz formulas. Spin structures now have spinor bundles with Clifford multiplication, direct sums, and transitive twisting on a fixed orientation. Clifford algebra bundles, the Čech obstruction class, the spin connection and all closed-manifold analysis have not begun.

### Named results

- **The Lichnerowicz formula** — for a Clifford multiplication compatible with ∇ and the Levi-Civita connection, [D² = ∇*∇ + Scal/4 + a twisting-curvature term](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Dirac/Lichnerowicz.html#CovariantDerivative.diracOperator_diracOperator_eq_roughLaplacian_add_scalarCurvature_add)., with [Lichnerowicz's vanishing theorem](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Dirac/Lichnerowicz.html#CovariantDerivative.IsMetricCompatible.eq_zero_of_diracOperator_eq_zero_of_scalarCurvature_pos) in positive scalar curvature. Both are stated for general Clifford-module bundles, not yet the spin connection.
- **The Weitzenböck formula** — for a Clifford-compatible connection and a metric tangent connection that is torsion-free at the point, [D² = ∇*∇ + Σ_(i<j) c(eᵢ)c(eⱼ)R(eᵢ, eⱼ)](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Dirac/Weitzenbock.html#CovariantDerivative.diracOperator_diracOperator_eq_roughLaplacian_add_sum_lt).
- **The torsor of Spin structures** — two Spin structures [differ by a twist by a double cover exactly when they induce the same orientation](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/SpinStructure/Twist/Transitive.html#TauCeti.SpinStructure.exists_twist_equiv_iff_fiberOrientation_eq), and a twist [fixes a structure only when the cover is trivial](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/SpinStructure/Twist/Sign.html#TauCeti.SpinStructure.nonempty_twist_equiv_self_iff).
- **Spinors of a twisted structure** — twisting by a double cover L [tensors the spinor bundle with the flat line L_ℂ](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/SpinStructure/Twist/CliffordModule.html#TauCeti.SpinStructure.spinorBundleTwistEquiv), compatibly with Clifford multiplication and norms.
- **Spin(2) is the circle** — for an oriented Euclidean plane, z ↦ Re z + Im z·ω [is an isomorphism onto the Spin group](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CliffordAlgebra/Spin/OrientedPlane.html#Orientation.spinCircleEquiv). Under it z acts by z² on the plane, z⁻¹ on S⁺ and z on S⁻.

### Notable definitions and infrastructure

- The [spinor bundle](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/SpinStructure/CliffordModule.html#TauCeti.SpinStructure.spinorBundle) P ×_{Spin(n)} W of a Spin structure has skew-adjoint Clifford multiplication with c(v)² = −‖v‖², natural under pullback and isometries: the carrier for a spin connection and the spin Dirac operator.
- A [Spin structure](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/SpinStructure/Basic.html#TauCeti.SpinStructure) has pullback, an induced orientation, metric change, twists and [direct sums](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/SpinStructure/DirectSum/Basic.html#TauCeti.SpinStructure.directSum) along Spin(m) × Spin(n) → Spin(m + n), which commute with pullback and twisting.
- [Clifford compatibility](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/CliffordCompatible.html#CovariantDerivative.IsCliffordCompatible) of a connection is equivalent to c being parallel, and compatible connections form an affine space.

### Roadmap coverage

- **Layer 2** is done.
- **Layer 1** is done except for the tensor-product computations that G1.2 attaches to the geometric convention.
- **Layer 3** is partial. G3.3 has the equivalence with ∇c = 0, the affine description and curvature compatibility, but not tensor, dual and pullback connections. G3.1, G3.2 and G3.4 are absent.
- **Layer 4** is partial:
  - G4.1 is done.
  - G4.2 lacks descent, smooth structures on lifts and smooth dependence on the metric.
  - G4.3 has the necessity half over compact Hausdorff bases: [a bundle with a Spin structure has w₂ = 0](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/SpinStructure/StiefelWhitney.html#TauCeti.SpinStructure.stiefelWhitneyClass_two_eq_zero). The Čech obstruction class and the converse are missing.
  - G4.4 has transitive twisting, the fixed-point statement and Spin direct sums with pullback. It lacks the H¹(X; ℤ/2) bijection, and for direct sums it lacks associativity, metric transport and the rank-zero unit.
  - G4.4a has a stabilization of lifts, but not the skeletal comparison or the rank-two criterion.
- **Layer 5** is partial. G5.1 has the spinor bundle, its Clifford multiplication, its rank, its naturality and its twisting by flat lines. It lacks half-spin subbundles for Spin structures, orientation reversal, the odd faithful module and the spin connection. G5.3 has only the fibrewise characters, and G5.0 only its regular fibre metric. G5.2 has not started.
- **Layer 6** is partial. G6.1's local theory, G6.2, and G6.3's formula and positive-curvature vanishing are in place. Closed-manifold domains, chiral blocks, G6.0, G6.3's nonnegative-curvature parallel kernel and G6.4–G6.7 are missing.

## The frontier

- **Spin connection (G5.1)**: lift the Levi-Civita connection to the principal Spin bundle and induce a Clifford-compatible connection on the new spinor bundle, with Γ parallel. This needs the spinor bundle to be smooth, which waits on G4.2's smooth lifts; G6.3 then specializes to the spin Dirac operator.
- **Half-spinors of Spin structures (G5.1)**: split S into S^± in even rank, as already done for rank-four Spinᶜ structures, and add orientation reversal and the odd module S_odd^+ ⊕ S_odd^-.
- **Finish the torsor (G4.4)**: turn transitivity and the fixed-point statement into a bijection with H¹(X; ℤ/2). Give direct sums associativity, metric transport and the rank-zero unit. G5.2's bundle products need both.
- **Clifford bundles (G3.1–G3.2)**: build Cl(V, −g) and Hermitian Clifford modules on SmoothBundlesConnections B1–B5. G3.4 and G6.4's exterior Dirac identification depend on them.
- **Closed-manifold Dirac theory (G6.1)**: identify the minimal and maximal domains with H¹ and split D into D^±. This needs the PDO contracts P1.0 and P4–P6 and ComplexKahlerGeometry K5a.
