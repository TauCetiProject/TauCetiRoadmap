<!--tauceti-status:v1 {"roadmap":"SeibergWittenTheory","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2 twisting and naturality; the Spinc connection and curvature of §1.3; the curvature normalization c1(L) = [iF_A/2π] of §1.4","state":"partial"},{"id":"Layer 2","remaining":"tau as a smooth bundle map, the complex-linear C statements, and the Sobolev bounds for q","state":"partial"},{"id":"Layer 3","remaining":"the Dirac operator, Weitzenbock formula, Dirac index, Fredholm realization and index of T, and the expected dimension","state":"partial"},{"id":"Layer 4","remaining":"Sobolev completions and gauges, the harmonic integral lattice, global Coulomb gauge, slices and properness","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"universal cokernel elimination, the reducible locus and chambers of §6.2, Sard-Smale regularity","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"the relative parameter theorem, the full insertion invariant and its invariance","state":"partial"},{"id":"Layer 9","remaining":"the Picard torus, Poincare line, stabilized family index and its index theorem","state":"partial"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","remaining":"the global canonical lift, twists and the dimension formula, the symplectic interface","state":"partial"}],"readme_sha":"cfa62276899249176b9483dafe3b5ccdeaf02e9b6392574e4fc1b00f7d03d6c4","roadmap":"SeibergWittenTheory","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: SeibergWittenTheory

This file documents the status of the SeibergWittenTheory roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The pointwise algebra of Layers 1 and 2 is done and now sits on bundles: the half-spinor bundles, the determinant line, and the quadratic map as a smooth map into self-dual two-forms. Layers 3, 4, 6, 8, 9 and 11 have isolated pieces. Nothing yet exists of Spinᶜ connections, Dirac operators, Sobolev gauge quotients, compactness, orientations, invariants or wall crossing.

### Named results

- **The half-spin representations of Spinᶜ(4)** — [s, z] acts on each chirality eigenspace by zρ(s). It is unitary, Clifford-equivariant, smooth, and has determinant z² ([`det_spinCGroupHalfSpinRep`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CliffordAlgebra/Spin/HalfSpin.html#CliffordAlgebra.det_spinCGroupHalfSpinRep), [`realSpinCHalfSpinSmoothHom`](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/CliffordAlgebra/SpinC/HalfSpin.html#Orientation.realSpinCHalfSpinSmoothHom)).
- **The determinant of the half-spinors** — for a rank-four Spinᶜ structure, det W⁺ ≃ L ≃ det W⁻ ([`exteriorPowerHalfSpinorEquiv`](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/SpinStructure/Spinor.html#TauCeti.SpinCStructure.exteriorPowerHalfSpinorEquiv)).
- **The Clifford isomorphism on a fibre** — C_x is an isomorphism from iΛ⁺_x onto the trace-free self-adjoint endomorphisms of W⁺_x, with inverse τ_x/4 ([`cliffordRestrictionEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/Bundle/CliffordIsomorphism.html#TauCeti.SpinCStructure.cliffordRestrictionEquiv)).
- **The Chern–Weil energy identity** — on an oriented manifold of dimension 2k, a compactly supported k-form has ∫α ∧ α = ‖α⁺‖² − ‖α⁻‖². Without boundary, this integral depends only on the de Rham class ([`integralTopForm_wedge_self`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/SelfDual/Energy.html#TauCeti.SmoothForm.integralTopForm_wedge_self), [`integralTopForm_wedge_self_eq_of_sub_mem_exactForms`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DeRham/PoincarePairing/Basic.html#TauCeti.integralTopForm_wedge_self_eq_of_sub_mem_exactForms)).
- **The integral lattice in H¹** — a de Rham class x is integral exactly when 2πi x is the class of dlog u for a smooth circle-valued u. When H₁(M; ℤ) is finitely generated, these classes form a lattice of full rank ([`mem_integralLattice_iff_exists_circle`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DeRham/IntegralLattice.html#TauCeti.deRhamCohomology.mem_integralLattice_iff_exists_circle), [`finrank_integralLattice`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DeRham/IntegralLattice.html#TauCeti.deRhamCohomology.finrank_integralLattice)).

### Notable definitions and infrastructure

- **The half-spinor bundles** W± = P ×_{Spinᶜ(4)} S± come with the determinant line and with Clifford multiplication between them ([`halfSpinorBundle`](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/SpinStructure/Spinor.html#TauCeti.SpinCStructure.halfSpinorBundle)).
- **The quadratic map on bundles.** q maps W⁺ into the self-dual two-form bundle associated to Spinᶜ(4). It carries smooth sections to smooth sections, is phase invariant, and satisfies |q(ψ)|² = |ψ|⁴/8 on each fibre ([`quadraticTwoFormSelfDual`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/Bundle/SelfDualQuadraticTwoForm.html#TauCeti.SpinCStructure.quadraticTwoFormSelfDual), [`norm_quadraticTwoForm_sq`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/Bundle/QuadraticTwoForm.html#TauCeti.SpinCStructure.norm_quadraticTwoForm_sq)).
- **The abelian deformation operator** T a = (−2d*a, (da)⁺) on a closed four-manifold. Its kernel and the annihilator of its range are identified, and its principal symbol is injective off the zero covector ([`abelianDeformationOperator`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/AbelianDeformation.html#TauCeti.SeibergWitten.abelianDeformationOperator), [`abelianDeformationSymbol_injective`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/DeformationSymbol.html#Orientation.abelianDeformationSymbol_injective)).

### Roadmap coverage

- **Layer 1** is partial.
  - §1.1 is done.
  - §1.2 has W±, L, det W± ≃ L and Clifford multiplication. It lacks twisting and naturality.
  - §1.3 has only the infinitesimal determinant splitting.
  - §1.4's normalization c₁(L) = [iF_A/2π] is unproved, but the form-level Chern–Weil identities it will feed are in place.
- **Layer 2** is partial.
  - §2.2 is done.
  - §2.1 has the smooth bundles Λ± and a smooth Clifford map. It lacks τ as a smooth bundle map and the complex-linear C_ℂ statements.
  - §2.3 now has q as a smooth bundle map. It lacks the Hˢ bounds for s ≥ 3.
- **Layers 3, 4, 6, 8, 9 and 11** are partial, with isolated pieces:
  - Layer 3: the symbol homotopy of §3.1, the torus characters of §3.3a, and T with its kernel, range annihilator and injective symbol for §3.4.
  - Layer 4: smooth logarithms and the de Rham lattice for §4.2, plus coercivity and the orbit-space metric for §§4.4–4.5.
  - Layer 6: the pointwise isomorphism of §6.1, and an [integral identity for the wall coordinate of Taubes's perturbation](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/WallCoordinate.html#TauCeti.SeibergWitten.integralTopForm_inner_selfDualPart_add_smul_add_sub_eq) bearing on §6.2.
  - Layers 8 and 9: cohomological algebra and divided powers on the even exterior algebra.
  - Layer 11: §11.1 pointwise on the Fock model.
- **Layers 5, 7 and 10** are untouched.

## The frontier

- **Spinᶜ connections and curvature normalization (§§1.3–1.4).** What remains is ∇_A, the shift ∇_(A+a) = ∇_A + a/2, the curvature formula and gauge covariance. Then c₁(L)_ℝ = [iF_A/2π], which with the Chern–Weil identities gives ‖F_A‖² = 2‖F_A⁺‖² − 4π²⟨l², [X]⟩. This needs SmoothBundlesConnections §§B3.3 and B6.2–B6.3.
- **Fredholm theory of T (§3.4).** The pointwise ellipticity is done. What remains is the realization H^(s+1) → Hˢ as a Fredholm map with kernel iH¹ and cokernel iH⁰ ⊕ iH⁺, and the index b₁ − 1 − b₂⁺. This needs ComplexKahlerGeometry §§5.4 and 5.7 and PseudodifferentialOperators Layer 6.
- **Sobolev bounds for q and a smooth τ (§§2.1, 2.3).** What remains is q's bounded Hˢ instantiation for s ≥ 3, which Layer 4 consumes, and τ as a smooth bundle map.
- **Completing the spinor bundles (§1.2).** What remains is W±(P ⊗ E) ≃ W±(P) ⊗ E and L(P ⊗ E) ≃ L(P) ⊗ E², plus pullback and isometry naturality.
- **Sobolev logarithms and global Coulomb gauge (§§4.2–4.3).** The de Rham lattice is in place. What remains is the Sobolev and harmonic versions, the component group H¹(X; ℤ) of the gauge group, and the Coulomb problem.
