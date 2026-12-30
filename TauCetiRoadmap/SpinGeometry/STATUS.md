<!--tauceti-status:v1 {"roadmap":"SpinGeometry","to_sha":"4cd3b42a25e85719b5cd4cc31e3d3e82a40dfc91","ts":"2026-12-23T19:49:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the tensor-product computations attached to the geometric convention (G1.2)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"Clifford algebra bundles (G3.1), Hermitian Clifford modules (G3.2), compatibility with tensor/dual/pullback connections (G3.3), exterior connection (G3.4)","state":"partial"},{"id":"Layer 4","remaining":"descent and smooth lifts (G4.2); spin obstruction class (G4.3); H¹ bijection and Spin direct-sum lifts (G4.4); rank-two criterion (G4.4a)","state":"partial"},{"id":"Layer 5","remaining":"spinor bundles S(V) of Spin structures and spin connection (G5.1); bundle products (G5.2); square-root equivalence (G5.3); G5.0 bundle","state":"partial"},{"id":"Layer 6","remaining":"closed-manifold domains and chiral blocks (G6.1); real index G6.0; nonnegative-curvature kernel (G6.3); G6.4-G6.7","state":"partial"}],"readme_sha":"5d5dc85486691bfe1b76313878a9c143e0a7b69edd2aeb510910c5a3a33c774e","roadmap":"SpinGeometry","to_sha":"4cd3b42a25e85719b5cd4cc31e3d3e82a40dfc91"}-->
# Status: SpinGeometry

This file documents the status of the SpinGeometry roadmap up until `4cd3b42` (2026-12-23T19:49:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The fibrewise algebra is essentially complete. On manifolds, the local theory of Dirac operators is in place through the Weitzenböck and Lichnerowicz formulas, and double covers act transitively on the Spin structures of a fixed orientation. Clifford algebra bundles, the spin obstruction class, spinor bundles of Spin structures and all closed-manifold analysis have not begun.

### Named results

- **The Lichnerowicz formula** — for a Clifford multiplication compatible with ∇ and the Levi-Civita connection, [D² = ∇*∇ + Scal/4 + a twisting-curvature term](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Dirac/Lichnerowicz.html#CovariantDerivative.diracOperator_diracOperator_eq_roughLaplacian_add_scalarCurvature_add), with [Lichnerowicz's vanishing theorem](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Dirac/Lichnerowicz.html#CovariantDerivative.IsMetricCompatible.eq_zero_of_diracOperator_eq_zero_of_scalarCurvature_pos) on compact boundaryless manifolds of positive scalar curvature. Both hold for general Clifford-module bundles, not yet a G5.1 spinor bundle.
- **The Weitzenböck formula** — for a Clifford-compatible connection and a metric tangent connection torsion-free at the point, [D² = ∇*∇ + Σ_(i<j) c(eᵢ)c(eⱼ)R(eᵢ, eⱼ)](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Dirac/Weitzenbock.html#CovariantDerivative.diracOperator_diracOperator_eq_roughLaplacian_add_sum_lt), the general square formula of G6.2.
- **The torsor of Spin structures** — two Spin structures [differ by a twist by a double cover exactly when they induce the same orientation](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/SpinStructure/Twist/Transitive.html#TauCeti.SpinStructure.exists_twist_equiv_iff_fiberOrientation_eq), and a twist [fixes a structure only when the cover is trivial](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/SpinStructure/Twist/Sign.html#TauCeti.SpinStructure.nonempty_twist_equiv_self_iff).
- **Spin(2) is the circle** — for an oriented Euclidean plane, z ↦ Re z + Im z·ω [is an isomorphism onto the Spin group](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CliffordAlgebra/Spin/OrientedPlane.html#Orientation.spinCircleEquiv), under which z acts by z² on the plane, by z⁻¹ on S⁺ and by z on S⁻: the characters G5.3 requires.
- **Forms as spinor endomorphisms, isometrically** — complexified forms are End(S), and the exterior Gram metric becomes the [normalized Hilbert–Schmidt metric](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CliffordAlgebra/SpinorForms/Metric.html#AlgEquiv.inv_two_pow_mul_trace_adjoint_cliffordFormsEquivEnd_mul) 2^(−ℓ)tr(A†B).

### Notable definitions and infrastructure

- A [Spin structure](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/SpinStructure/Basic.html#TauCeti.SpinStructure) carries equivalences, pullback, an induced orientation, a [metric change](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/OrthonormalFrame/Lift/MetricChange.html#TauCeti.OrthonormalFrameLift.metricChange) through B^(−1/2), and a [twist](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/OrthonormalFrame/Twist.html#TauCeti.OrthonormalFrameLift.twist) by principal bundles.
- [Clifford compatibility](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/CliffordCompatible.html#CovariantDerivative.IsCliffordCompatible) of a connection is equivalent to c being parallel, and compatible connections form an affine space.
- The [graded tensor product of spinor modules](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CliffordAlgebra/VolumeElement/Prod/Basic.html#CliffordAlgebra.complexProdTensor) is associative, Koszul-symmetric, unital and compatible with duality, with the [half-spin decomposition](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CliffordAlgebra/VolumeElement/Prod/HalfSpin.html#CliffordAlgebra.complexProdTensorComplexVolumeEigenspaceEquiv).

### Roadmap coverage

- **Layer 2** is done.
- **Layer 1** is done except for the tensor-product computations that G1.2 attaches to the geometric convention. The Pauli comparisons of G1.1 are now complete, including the Hadamard check that [no conjugation exchanging X and Z fixes Y](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Pauli/Conjugation.html#TauCeti.exists_pauli_swap_intertwiner_iff).
- **Layer 3** is partial. G3.3 has the equivalence with ∇c = 0, the affine description and curvature compatibility, but not compatibility with induced tensor, dual and pullback connections. G3.1, G3.2 and G3.4 are absent.
- **Layer 4** is partial:
  - G4.1 is done.
  - G4.2 lacks descent, smooth structures on lifts and smooth dependence on the metric.
  - G4.4 has transitive twisting on a fixed orientation and the fixed-point statement, but not the H¹(X; ℤ/2) bijection. Direct sums exist for [Spinᶜ structures](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/SpinStructure/DirectSum.html#TauCeti.SpinCStructure.directSum), not for Spin structures.
  - G4.3 has only the fact that [Spin(n+2) → SO(n+2) has no continuous section](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/CliffordAlgebra/Spin/Covering/Obstruction.html#TauCeti.not_exists_continuous_section_realCliffordSpin).
  - G4.4a has a [stabilization of lifts](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/OrthonormalFrame/Stabilization.html#TauCeti.OrthonormalFrameLift.stabilize), but not the skeletal comparison, the groupoid equivalence or the rank-two criterion.
- **Layer 5** is partial, at the level of ingredients: G5.3's fibrewise characters, G5.0's regular fibre metric, and [half-spinor bundles](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/SpinStructure/Spinor.html#TauCeti.SpinCStructure.halfSpinorBundle) for rank-four Spinᶜ structures. There is no spinor bundle S(V) of a Spin structure and no spin connection.
- **Layer 6** is partial. G6.1's local theory, G6.2, and G6.3's formula and positive-curvature vanishing are in place. Closed-manifold domains, chiral blocks, G6.0, G6.3's nonnegative-curvature parallel kernel and G6.4–G6.7 are missing.

## The frontier

- **Package the torsor (G4.4)**: turn transitivity and the fixed-point statement into a bijection with H¹(X; ℤ/2) on the classes of a fixed orientation, and build Spin direct-sum lifts through (Spin(m)×Spin(n))/{±(1,1)}, along the lines of the existing Spinᶜ direct sum.
- **Closed-manifold Dirac theory (G6.1)**: identify the minimal and maximal domains with H¹, then split D into D^± using a parallel volume element. This needs the PDO contracts P1.0 and P4–P6 and ComplexKahlerGeometry K5a.
- **Clifford bundles (G3.1–G3.2)**: build Cl(V, −g) and Hermitian Clifford modules on SmoothBundlesConnections B1–B5. G3.4, the exterior Dirac identification of G6.4 (the [de Rham operator d + d*](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DifferentialOperator/DeRhamOperator.html#TauCeti.mextDerivCoprodCodifferentialSection) already exists) and G5.1 depend on these.
- **Finish G4.2**: descent, smooth structure on lifts and smooth metric change, which wait on CharacteristicClasses C1.0 and TopologicalKTheory T6.4.
- **Spinor bundles and square roots (G5.1, G5.3)**: associate S to a Spin structure with its lifted Levi-Civita connection. G5.3 can then promote the fibrewise characters to the square-root equivalence and curvature halving, and G6.3's formula can be specialised to the spin connection.
