<!--tauceti-status:v1 {"roadmap":"SeibergWittenTheory","to_sha":"4cd3b42a25e85719b5cd4cc31e3d3e82a40dfc91","ts":"2026-12-23T19:49:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the normalization c1(L) = [iF_A/2π] of §1.4; pullback and isometry naturality of the spinor bundles in §1.2","state":"partial"},{"id":"Layer 2","remaining":"the Sobolev H^s bounds for q and its polarization (§2.3)","state":"partial"},{"id":"Layer 3","remaining":"the Spinc Weitzenbock formula (§3.2), the Dirac index (§3.3), §3.3a beyond the torus character, T on Sobolev spaces, §3.5","state":"partial"},{"id":"Layer 4","remaining":"Sobolev gauges, the harmonic integral lattice, global Coulomb gauge, slices and properness","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"universal cokernel elimination, the reducible locus and chambers of §6.2, Sard-Smale regularity","state":"partial"},{"id":"Layer 7","remaining":"the determinant-line orientation of the family L, the universal line of §7.2 and the comparisons of §7.3","state":"partial"},{"id":"Layer 8","remaining":"the relative parameter theorem, the full insertion invariant and its invariance","state":"partial"},{"id":"Layer 9","remaining":"the Picard torus, Poincare line, stabilized family index and its index theorem","state":"partial"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","remaining":"the dimension formula d = e² − κe and κ² = 2χ + 3σ, the symbol comparison of §11.2, the symplectic interface","state":"partial"}],"readme_sha":"e08f7333385f2a5f54169b68e2eb42055b4fb9eded5cd3a680fb7c5cc4e841e0","roadmap":"SeibergWittenTheory","to_sha":"4cd3b42a25e85719b5cd4cc31e3d3e82a40dfc91"}-->
# Status: SeibergWittenTheory

This file documents the status of the SeibergWittenTheory roadmap up until `4cd3b42` (2026-12-23T19:49:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebra of Layers 1 and 2 is done on a four-space and on bundles. So are most of the Spinᶜ connections of §1.3, now with their uniqueness, and the smooth bundle maps C and τ. The Spinᶜ Dirac operator on a manifold exists with its first properties. Layers 1–4, 6–9 and 11 are partial. Nothing on compactness or wall-crossing exists, and neither the Seiberg–Witten Weitzenböck formula, a Sobolev gauge quotient nor an invariant has been found.

### Named results

- **The Clifford isomorphism** — when W⁺ has complex dimension two, C(iα) = i c₂(α) identifies the self-dual two-forms with the trace-free self-adjoint endomorphisms of W⁺ ([`cliffordRestrictionEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/CliffordRestriction.html#TauCeti.SeibergWitten.cliffordRestrictionEquiv)). It also holds [fibrewise](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/Bundle/CliffordIsomorphism.html#TauCeti.SpinCStructure.cliffordRestrictionEquiv) on the spinor bundles.
- **The curvature of a Spinᶜ connection** — on spinors it is ρ_*(R) + (F_A/2)·Id ([`curvatureOperator_covariantDerivative_spinCConnectionForm`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/SpinC/Curvature.html#Orientation.curvatureOperator_covariantDerivative_spinCConnectionForm)).
- **Formal adjointness of the chiral Dirac operators** — for compactly supported sections, D_A⁺ and D_A⁻ are L² adjoints of each other ([`integral_re_inner_halfSpinorDiracOperator_left_eq_right`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/Bundle/Spinor/Dirac/Adjoint.html#TauCeti.SpinCStructure.integral_re_inner_halfSpinorDiracOperator_left_eq_right)).
- **The index of the abelian deformation operator** — on a closed connected oriented four-manifold, T = (−2d*, d⁺) on smooth forms has index b₁ − 1 − b₂⁺ ([`index_abelianDeformationOperator_of_connectedSpace`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/ASDDeformation/Hodge/Index.html#TauCeti.SeibergWitten.index_abelianDeformationOperator_of_connectedSpace)).
- **The Chern–Weil energy identity** — a compactly supported middle-degree form has ∫α ∧ α = ‖α⁺‖² − ‖α⁻‖² ([`integralTopForm_wedge_self`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/SelfDual/Energy.html#TauCeti.SmoothForm.integralTopForm_wedge_self)).

### Notable definitions and infrastructure

- **The Spinᶜ connection form** of a frame connection and a determinant-line connection ([`connectionForm`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/SpinC/Connection/Form.html#TauCeti.SpinCStructure.connectionForm)). It is Clifford compatible, and it is [the only form compatible with both connections](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/SpinC/Connection/Uniqueness.html#TauCeti.SpinCStructure.eq_connectionForm_iff).
- **The Spinᶜ Dirac operator** D_A^± = Σ c(eᵢ)∇_(A,eᵢ) ([`halfSpinorDiracOperator`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/Bundle/Spinor/Dirac/Basic.html#TauCeti.SpinCStructure.halfSpinorDiracOperator)). It comes with the shift by imaginary one-forms, [gauge covariance](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/Bundle/Spinor/Dirac/Basic.html#TauCeti.SpinCStructure.halfSpinorDiracOperator_add_mpullback_proj_circleLogDeriv_smul), the Leibniz rule and smoothness. This is the input for §3.2 and Layer 5.
- **A Sobolev Fredholm realization of the Atiyah–Hitchin–Singer operator.** On a closed manifold, the realizations H^s → H^(s−1) of the homotopy from δ₀ to Taubes's complex-linear operator [are Fredholm](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/ComplexDeformation/CanonicalOrientation.html#TauCeti.SeibergWitten.isFredholm_deformationHomotopyRealSobolev) and elliptically regular. They carry a canonical orientation of det δ₀.

### Roadmap coverage

- **Layer 1** is partial. §1.1 is done. §1.3 has the connection, its uniqueness, the half-shift, the curvature formula, Clifford compatibility and gauge covariance. §1.2 lacks pullback and isometry naturality of the spinor bundles. §1.4's normalization c₁(L) = [iF_A/2π] has not been found, although real Chern–Weil classes exist.
- **Layer 2** is partial. §§2.1 and 2.2 are done, now including a smooth τ. §2.3 lacks the Hˢ bounds for q.
- **Layer 3** is partial.
  - §3.1 has D_A with its frame formula, shift, gauge covariance, Leibniz rule, formal adjointness and the symbol homotopy.
  - §3.2 has only a general [Lichnerowicz formula with twisting curvature](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Dirac/Lichnerowicz.html#CovariantDerivative.diracOperator_diracOperator_eq_roughLaplacian_add_scalarCurvature_add) and a flat-space Seiberg–Witten version.
  - §3.4 has T elliptic with its smooth-form index, and a Sobolev Fredholm realization of δ₀.
  - §3.3a has only the torus character. §§3.3 and 3.5 are open.
- **Layers 4, 6, 8 and 9** are partial, with isolated pieces. Layer 4 has the de Rham lattice and the orbit-space metric. Layer 6 has the pointwise isomorphism and the wall coordinate. Layers 8 and 9 have cohomological algebra.
- **Layer 7** is partial. It has the harmonic orientation of T under rescaling and the canonical orientation of δ₀.
- **Layer 11** is partial. It has W⁺ ≃ 1 ⊕ K⁻¹ with L ≃ K⁻¹, the twists W⁺_E ≃ E ⊕ K⁻¹E, and Taubes's identity D⁺u₀ = 0 for the canonical spinor.
- **Layers 5 and 10** are untouched.

## The frontier

- **The Spinᶜ Weitzenböck formula (§3.2).** What remains is D_A⁻D_A⁺ = ∇*∇ + Scal/4 + C(F_A⁺)/2 and its pointwise and integrated forms. The operator and the general Lichnerowicz formula are both there, so the main work is identifying the twisting curvature with F_A/2.
- **Curvature normalization (§1.4).** What remains is c₁(L)_ℝ = [iF_A/2π]. With the energy identity it gives ‖F_A‖² = 2‖F_A⁺‖² − 4π²⟨l², [X]⟩ for §5.2. It needs SmoothBundlesConnections §§B6.2–B6.3.
- **T on Sobolev spaces (§3.4).** What remains is the realization of T itself, H^(s+1) → Hˢ with kernel iH¹ and cokernel iH⁰ ⊕ iH⁺, transferred from the δ₀ realization and the smooth-form index.
- **Sobolev bounds for q (§2.3).** What remains is the bounded Hˢ instantiation of q and its polarization for s ≥ 3. It needs ComplexKahlerGeometry §5.4 and PseudodifferentialOperators Layer 5.
- **The Dirac index (§3.3).** What remains is ind D_A⁺ = (⟨l², [X]⟩ − σ)/8. It waits on §3.3a and IndexTheory Layers 6–7.
