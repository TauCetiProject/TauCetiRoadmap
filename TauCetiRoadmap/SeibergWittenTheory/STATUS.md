<!--tauceti-status:v1 {"roadmap":"SeibergWittenTheory","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the normalization c1(L) = [iF_A/2π] of §1.4; pullback and isometry naturality of the spinor bundles in §1.2","state":"partial"},{"id":"Layer 2","remaining":"tau as a smooth bundle map and the Sobolev bounds for q","state":"partial"},{"id":"Layer 3","remaining":"the Spinc Dirac operator on X, its Weitzenbock formula and index, §3.3a beyond the torus character, the Sobolev Fredholm realization of T, §3.5","state":"partial"},{"id":"Layer 4","remaining":"Sobolev completions and gauges, the harmonic integral lattice, global Coulomb gauge, slices and properness","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"universal cokernel elimination, the reducible locus and chambers of §6.2, Sard-Smale regularity","state":"partial"},{"id":"Layer 7","remaining":"the determinant-line orientation of the family L, the universal line of §7.2 and the comparisons of §7.3","state":"partial"},{"id":"Layer 8","remaining":"the relative parameter theorem, the full insertion invariant and its invariance","state":"partial"},{"id":"Layer 9","remaining":"the Picard torus, Poincare line, stabilized family index and its index theorem","state":"partial"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","remaining":"the dimension formula d = e² − κe and κ² = 2χ + 3σ, the symbol comparison of §11.2, the symplectic interface","state":"partial"}],"readme_sha":"e08f7333385f2a5f54169b68e2eb42055b4fb9eded5cd3a680fb7c5cc4e841e0","roadmap":"SeibergWittenTheory","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: SeibergWittenTheory

This file documents the status of the SeibergWittenTheory roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebra of Layers 1 and 2 is done on a single four-space and on bundles. So are most of the Spinᶜ connections of §1.3 and the index of the abelian deformation operator on smooth forms. Layers 3, 4, 6, 7, 8, 9 and 11 are partial. No Spinᶜ Dirac operator on X, Sobolev gauge quotient, compactness, invariant or wall-crossing exists yet.

### Named results

- **The Clifford isomorphism** — on a four-space whose positive half-spinors have complex dimension two, C(iα) = i c₂(α) identifies the self-dual two-forms with the trace-free self-adjoint endomorphisms of W⁺ ([`cliffordRestrictionEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/CliffordRestriction.html#TauCeti.SeibergWitten.cliffordRestrictionEquiv)). It also holds [fibrewise](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/Bundle/CliffordIsomorphism.html#TauCeti.SpinCStructure.cliffordRestrictionEquiv) on the spinor bundles.
- **The curvature of a Spinᶜ connection** — on spinors it is ρ_*(R) + (F_A/2)·Id. ([`curvatureOperator_covariantDerivative_spinCConnectionForm`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/SpinC/Curvature.html#Orientation.curvatureOperator_covariantDerivative_spinCConnectionForm)).
- **The index of the abelian deformation operator** — on a closed connected oriented four-manifold, T = (−2d*, d⁺) on smooth forms has kernel of dimension b₁, cokernel of dimension 1 + b₂⁺, and index b₁ − 1 − b₂⁺ ([`index_abelianDeformationOperator_of_connectedSpace`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/ASDDeformation/Hodge/Index.html#TauCeti.SeibergWitten.index_abelianDeformationOperator_of_connectedSpace)).
- **The Chern–Weil energy identity** — a compactly supported middle-degree form has ∫α ∧ α = ‖α⁺‖² − ‖α⁻‖². Without boundary it depends only on the class ([`integralTopForm_wedge_self`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/SelfDual/Energy.html#TauCeti.SmoothForm.integralTopForm_wedge_self)).
- **The integral lattice in H¹** — a class x is integral exactly when 2πi x is the class of dlog u for a smooth circle-valued u ([`mem_integralLattice_iff_exists_circle`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DeRham/IntegralLattice.html#TauCeti.deRhamCohomology.mem_integralLattice_iff_exists_circle)).

### Notable definitions and infrastructure

- **The half-spinor bundles and their twists.** W± and L are associated bundles of the Spinᶜ structure. Twisting by a Hermitian line E gives [W±(P ⊗ E) ≃ W±(P) ⊗ E](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/SpinStructure/Twist/Spinor.html#TauCeti.SpinCStructure.halfSpinorBundleTwistEquiv) and [L(P ⊗ E) ≃ L(P) ⊗ E²](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/SpinStructure/Twist/Spinor.html#TauCeti.SpinCStructure.determinantLineTwistEquiv).
- **The Spinᶜ connection form** of a frame connection and a determinant-line connection ([`connectionForm`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/SpinC/Connection/Form.html#TauCeti.SpinCStructure.connectionForm)). It is Clifford compatible and is the input for a Spinᶜ Dirac operator.
- **The quadratic map on bundles.** q is a smooth, phase-invariant map from W⁺ to the self-dual two-forms ([`quadraticTwoFormSelfDual`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/Bundle/SelfDualQuadraticTwoForm.html#TauCeti.SpinCStructure.quadraticTwoFormSelfDual)).

### Roadmap coverage

- **Layer 1** is partial.
  - §1.1 is done.
  - §1.2 has W±, L, det W± ≃ L, Clifford multiplication and twisting. Pullback and isometry naturality are not in the index.
  - §1.3 has the connection, the half-shift ∇_(A+a) = ∇_A + a/2, the curvature formula, Clifford compatibility and the central gauge action.
  - §1.4's normalization c₁(L) = [iF_A/2π] has not been found.
- **Layer 2** is partial.
  - §2.2 is done.
  - §2.1 now also has the complex-linear statements, [C_ℂ*C_ℂ = 4](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/CliffordRestriction/Complex.html#TauCeti.SeibergWitten.cliffordRestrictionComplexAdjoint_cliffordRestrictionComplex) and C_ℂC_ℂ* = 4 times the trace-free projection. It lacks τ as a smooth bundle map.
  - §2.3 lacks the Hˢ bounds for q.
- **Layer 3** is partial.
  - §3.4 has T elliptic as a section operator, with its smooth-form index. It lacks the Sobolev Fredholm realization.
  - §3.1 has only a generic [Clifford-module Dirac operator](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Dirac/Basic.html#CovariantDerivative.diracOperator) and the symbol homotopy.
  - §3.2 has only a flat-space Weitzenböck formula.
  - §3.3a has only the torus character. §§3.3 and 3.5 are open.
- **Layers 4, 6, 8 and 9** are partial, with isolated pieces:
  - Layer 4: the de Rham lattice, coercivity and the orbit-space metric.
  - Layer 6: the pointwise isomorphism and the wall-coordinate identity.
  - Layers 8 and 9: cohomological algebra and divided powers.
- **Layer 7** is partial through one piece of §7.1: rescaling the target of T [preserves the harmonic orientation](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/ASDDeformation/Orientation.html#TauCeti.SeibergWitten.sameRay_detLineEquivOfIsCompl_asdDeformationDetLineEquiv).
- **Layer 11** is partial.
  - §11.1 has the canonical splitting [W⁺ ≃ 1 ⊕ K⁻¹](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/Bundle/CanonicalSpinor.html#TauCeti.OrthonormalFrameBundle.canonicalHalfSpinorProdHomeomorph) with L ≃ K⁻¹.
  - §11.2 has W⁺_E ≃ E ⊕ K⁻¹E and L_E ≃ K⁻¹E².
- **Layers 5 and 10** are untouched.

## The frontier

- **The Spinᶜ Dirac operator and Weitzenböck formula (§§3.1–3.2).** What remains is D_A on W with its shift, gauge covariance and adjoint, then D⁻D⁺ = ∇*∇ + Scal/4 + C(F_A⁺)/2 on a manifold. This needs SpinGeometry §§6.1–6.3.
- **Curvature normalization (§1.4).** What remains is c₁(L)_ℝ = [iF_A/2π]. With Chern–Weil it gives the energy identity of §5.2. It needs SmoothBundlesConnections §§B6.2–B6.3.
- **Sobolev realization of T (§3.4).** What remains is the Fredholm map H^(s+1) → Hˢ with the same kernel and cokernel. This needs ComplexKahlerGeometry §5.4 and PseudodifferentialOperators Layer 6.
- **A smooth τ and Sobolev bounds for q (§§2.1, 2.3).** What remains is τ as a smooth bundle map and the bounded Hˢ instantiation of q for s ≥ 3.
- **The dimension formula for the canonical twists (§11.2).** What remains is l = −κ + 2e, d = ⟨e² − κe, [X]⟩ and κ² = 2χ + 3σ. This waits on §3.3 and CharacteristicClasses §§3.2–3.3.
