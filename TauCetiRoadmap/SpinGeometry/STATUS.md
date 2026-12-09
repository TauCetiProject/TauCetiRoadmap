<!--tauceti-status:v1 {"roadmap":"SpinGeometry","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the tensor-product computations attached to the geometric convention (G1.2)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"Clifford algebra bundles (G3.1), Hermitian Clifford modules (G3.2), induced connections (G3.3), exterior connection (G3.4)","state":"partial"},{"id":"Layer 4","remaining":"descent and smooth lifts (G4.2); spin obstruction (G4.3); free transitive twisting and direct sums (G4.4); rank-two criterion (G4.4a)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"closed-manifold domains and chiral blocks (G6.1); real index G6.0; Lichnerowicz and later targets G6.3-G6.7","state":"partial"}],"readme_sha":"39692a52cd4e3afb735c7a7b8325de65ccda9a3e18a8f97efec66d4781da5b33","roadmap":"SpinGeometry","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: SpinGeometry

This file documents the status of the SpinGeometry roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The fibrewise algebra is essentially finished: Layer 2 is done and Layer 1 lacks only a minor check. On manifolds, the local theory of the Dirac operator is in place, including its square formula, and Spin structures have orientation, metric-change and twisting theory. Clifford and spinor bundles, the spin obstruction, the torsor of lifts and all closed-manifold analysis have not begun.

### Named results

- **The Weitzenböck formula** — for a connection compatible with Clifford multiplication and a metric tangent connection that is torsion-free at the point, [D² = ∇*∇ + Σ_(i<j) c(eᵢ)c(eⱼ)R(eᵢ, eⱼ)](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Dirac/Weitzenbock.html#CovariantDerivative.diracOperator_diracOperator_eq_roughLaplacian_add_sum_lt), the general square formula of G6.2.
- **Formal self-adjointness of the Dirac operator** — for a metric connection compatible with skew-adjoint Clifford multiplication, D is [formally self-adjoint](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Dirac/DifferentialOperator.html#CovariantDerivative.IsMetricCompatible.isFormalAdjoint_smoothDiracOperator), with [principal symbol](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Dirac/DifferentialOperator.html#CovariantDerivative.sectionPrincipalSymbol_smoothDiracOperator) c(ξ♯) and square of Laplace type.
- **Forms as spinor endomorphisms, isometrically** — complexified forms are End(S), and the exterior Gram metric becomes the [normalized Hilbert–Schmidt metric](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CliffordAlgebra/SpinorForms/Metric.html#AlgEquiv.inv_two_pow_mul_trace_adjoint_cliffordFormsEquivEnd_mul) 2^(−ℓ)tr(A†B).
- **The half-spin decomposition of a product** — for even-dimensional V and W, [S⁺(V⊕W) ≃ S⁺_V⊗S⁺_W ⊕ S⁻_V⊗S⁻_W](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CliffordAlgebra/VolumeElement/Prod/HalfSpin.html#CliffordAlgebra.complexProdTensorComplexVolumeEigenspaceEquiv), and likewise for S⁻.
- **Spin structures orient their bundles** — [every vector bundle with a Spin structure is orientable](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/SpinStructure/Orientation.html#TauCeti.SpinStructure.nonempty_vectorBundleOrientation), and the frame map is a [two-sheeted covering](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/SpinStructure/Orientation.html#TauCeti.SpinStructure.isCoveringMap_toOrientedFrames) of the positively oriented frames.

### Notable definitions and infrastructure

- A [Spin structure](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/SpinStructure.html#TauCeti.SpinStructure) now carries more than its equivalences and pullback. It has a [metric change](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/OrthonormalFrame/Lift/MetricChange.html#TauCeti.OrthonormalFrameLift.metricChange) through B^(−1/2), bijective on classes and orientation-preserving, and a [twist](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/OrthonormalFrame/Twist.html#TauCeti.OrthonormalFrameLift.twist) by principal bundles. For double covers the twist is involutive, which is the setting for the torsor theorem of G4.4.
- [Clifford compatibility](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/CliffordCompatible.html#CovariantDerivative.IsCliffordCompatible) of a connection is the Leibniz identity for c. It is equivalent to c being parallel, and compatible connections form an affine space over the one-forms commuting with c. This is the hypothesis under which the Dirac theorems above hold.
- The [graded tensor product of spinor modules](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CliffordAlgebra/VolumeElement/Prod/Basic.html#CliffordAlgebra.complexProdTensor) is associative, Koszul-symmetric, unital and compatible with duality. G5.2's bundle products will be built on it.

### Roadmap coverage

**Layer 2** is done. **Layer 1** is done except for the tensor-product computations that G1.2 attaches to the geometric convention, which are not evident in the source. G1.2's Gram-determinant formula is now proved. **Layer 3** is partial. G3.3 has the equivalence with ∇c = 0, the affine description and curvature compatibility, but not the induced tensor, dual and pullback connections. G3.1's Clifford algebra bundles, G3.2's Hermitian Clifford modules and G3.4's exterior connection are absent. **Layer 4** is partial. G4.1 is done. G4.2 has its definition, equivalences, pullback, induced orientation and continuous metric change, but no descent, smooth structure on lifts or smooth dependence on the metric. G4.4 has twisting by double covers but neither the free and transitive action nor direct-sum lifts. G4.3 and G4.4a are untouched. **Layer 5** is untouched. **Layer 6** is partial. G6.1's local operator theory and G6.2's square formula are in place. G6.1's closed-manifold domains and chiral blocks, G6.0 and G6.3–G6.7 are not.

## The frontier

- **Closed-manifold Dirac theory (G6.1)**: show that the minimal and maximal domains are H¹ and give D its self-adjoint realization, then prove the volume element parallel and split D into D^±. This needs the PDO contracts P1.0 and P4–P6 and ComplexKahlerGeometry K5a.
- **The torsor of lifts (G4.4)**: prove that twisting by double covers acts freely and transitively on the classes of a fixed orientation, and build direct-sum lifts. The twist and its involutivity are already there.
- **Finish G4.2**: descent, the unique smooth structure on lifts over smooth bases, and smooth dependence of the metric change. This waits on CharacteristicClasses C1.0 and TopologicalKTheory T6.4.
- **Clifford bundles (G3.1–G3.2)**: build Cl(V, −g) over the frame bundle and Hermitian Clifford modules on SmoothBundlesConnections B1–B5. G3.3's induced connections, G3.4 and the spinor bundles of G5.1 all depend on these.
- **Lichnerowicz (G6.3)**: Scal/4 needs G5.1's spin connection, so it sits behind G3.1–G3.2 and the smooth lifts of G4.2.
