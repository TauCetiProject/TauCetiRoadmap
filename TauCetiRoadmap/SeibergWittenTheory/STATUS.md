<!--tauceti-status:v1 {"roadmap":"SeibergWittenTheory","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"SW1.2 twisting and naturality; the Spinc connection and curvature of SW1.3; the curvature normalization of SW1.4","state":"partial"},{"id":"Layer 2","remaining":"tau and q as smooth bundle maps, the complex-linear C statements, and the Sobolev bounds for q","state":"partial"},{"id":"Layer 3","remaining":"the Dirac operator, Weitzenbock formula, Dirac index, Fredholm theory of T and the expected dimension","state":"partial"},{"id":"Layer 4","remaining":"Sobolev completions and gauges, the harmonic integral lattice, global Coulomb gauge, slices and properness","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"universal cokernel elimination, walls and chambers, Sard-Smale regularity","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"the relative parameter theorem, the full insertion invariant and its invariance","state":"partial"},{"id":"Layer 9","remaining":"the Picard torus, Poincare line, stabilized family index and its index theorem","state":"partial"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","remaining":"the global canonical lift, twists and the dimension formula, the symplectic interface","state":"partial"}],"readme_sha":"8f7a6574e42eaa7cea1dbcd78edaa326f583af1baefa4c416f450ea14d2dee81","roadmap":"SeibergWittenTheory","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: SeibergWittenTheory

This file documents the status of the SeibergWittenTheory roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The representation theory of SW1.1 and the quadratic endomorphism of SW2.2 are done. The spinor bundles of SW1.2 and the bundle form of Layer 2 are now largely built. Layers 3, 4, 6, 8, 9 and 11 have only isolated smooth or cohomological pieces. There are still no Spinᶜ connections, Dirac operators, Sobolev gauge quotients, compactness, orientations, invariants or wall crossing.

### Named results

- **The half-spin representations of Spinᶜ(4)**: [s, z] acts on each chirality eigenspace by zρ(s). This action is unitary and Clifford-equivariant, has determinant z², and is smooth on compact Spinᶜ(4) ([`det_spinCGroupHalfSpinRep`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CliffordAlgebra/Spin/HalfSpin.html#CliffordAlgebra.det_spinCGroupHalfSpinRep), [`realSpinCHalfSpinSmoothHom`](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/CliffordAlgebra/SpinC/HalfSpin.html#Orientation.realSpinCHalfSpinSmoothHom)).
- **The determinant of the half-spinors**: for a rank-four Spinᶜ structure, ⋀²W±_x is identified with the fibre L_x of the determinant line, giving det W⁺ ≃ L ≃ det W⁻ ([`exteriorPowerHalfSpinorEquiv`](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/SpinStructure/Spinor.html#TauCeti.SpinCStructure.exteriorPowerHalfSpinorEquiv)).
- **The Clifford isomorphism on a fibre**: C_x is an isomorphism from iΛ⁺_x onto the trace-free self-adjoint endomorphisms of W⁺_x, with inverse τ_x/4 ([`cliffordRestrictionEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/Bundle/CliffordIsomorphism.html#TauCeti.SpinCStructure.cliffordRestrictionEquiv)).
- **The norm identity for the quadratic two-form**: q = C⁻¹Q₀ satisfies |q(ψ)|² = |ψ|⁴/8. It now holds on each fibre of W⁺ ([`norm_quadraticTwoForm_sq`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/Bundle/QuadraticTwoForm.html#TauCeti.SpinCStructure.norm_quadraticTwoForm_sq)).
- **The integral lattice in H¹**: a de Rham class x is integral exactly when 2πi x is the class of dlog u for a smooth circle-valued u. When H₁(M; ℤ) is finitely generated, these classes form a lattice of full rank dim H¹ ([`mem_integralLattice_iff_exists_circle`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DeRham/IntegralLattice.html#TauCeti.deRhamCohomology.mem_integralLattice_iff_exists_circle), [`finrank_integralLattice`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DeRham/IntegralLattice.html#TauCeti.deRhamCohomology.finrank_integralLattice)).

### Notable definitions and infrastructure

- **The half-spinor bundles** W± = P ×_{Spinᶜ(4)} S±, with the determinant line and Clifford multiplication between them ([`halfSpinorBundle`](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/SpinStructure/Spinor.html#TauCeti.SpinCStructure.halfSpinorBundle)).
- **The self-dual eigenbundles** Λ± ⊂ Λ²T*X, smooth rank-three subbundles with smooth projections (1 ± ⋆)/2 and the splitting Λ⁺ ⊕ Λ⁻ ≃ Λ² ([`selfDualProdAntiSelfDualDiffeomorphTwo`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/SelfDual/Eigenbundle.html#TauCeti.selfDualProdAntiSelfDualDiffeomorphTwo)).
- **The abelian deformation operator** T a = (−2d*a, (da)⁺) on a closed four-manifold. Its kernel and the annihilator of its range are identified. SW3.4's Fredholm theory starts here ([`abelianDeformationOperator`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/AbelianDeformation.html#TauCeti.SeibergWitten.abelianDeformationOperator)).

### Roadmap coverage

**Layer 1** is partial:
- SW1.1 is done. The supplied material does not say whether its Spinᶜ(4) is the FourManifolds §4.1 Lie group.
- SW1.2 has W±, L, det W± ≃ L and Clifford multiplication. It lacks the twisting identities under a line bundle E, pullback and naturality under isometries.
- SW1.3 has only the infinitesimal determinant splitting.
- SW1.4 is untouched.

**Layer 2** is partial:
- SW2.2 is done.
- SW2.1 has the smooth bundles Λ±, the Clifford map as a smooth bundle map, and the fibrewise adjoint τ with C*C = 4. It lacks τ as a smooth bundle map and the complex-linear statements for C_ℂ.
- SW2.3 has q fibrewise with its identities. It lacks smoothness and the Sobolev bounds.

**Partial layers with isolated pieces:**
- Layer 3: the symbol homotopy of SW3.1, the torus characters of SW3.3a, and T with its kernel for SW3.4.
- Layer 4: smooth logarithms and the de Rham integral lattice for SW4.2, plus coercivity and the orbit-space metric for SW4.4–4.5.
- Layer 6: the pointwise isomorphism v ↦ c(v)ψ of SW6.1.
- Layers 8 and 9: cohomological algebra, including half-integrality, vanishing of four-fold pairings, and [divided powers on the even exterior algebra](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorAlgebra/DividedPowers.html#TauCeti.ExteriorAlgebra.evenDividedPowers), unique when torsion free.
- Layer 11: SW11.1 holds pointwise on the Fock model.

**Untouched:** Layers 5, 7 and 10.

## The frontier

- **The Spinᶜ connection (SW1.3).** The bundles W± and L now exist. What remains is the connection ∇_A, the shift ∇_(A+a) = ∇_A + a/2, the curvature formula and active gauge covariance. These need SmoothBundlesConnections §B3.3.
- **Completing the spinor bundles (SW1.2).** What remains is twisting by a Hermitian line, W±(P ⊗ E) ≃ W±(P) ⊗ E and L(P ⊗ E) ≃ L(P) ⊗ E², and pullback and isometry naturality. Then the bundles must be tied to the FourManifolds §4.1 lifts.
- **Smooth τ and q with Sobolev bounds (SW2.1, SW2.3).** τ and q are already defined on each fibre. They must still be proved to be smooth bundle maps, and q must get its H^s bounds for s ≥ 3, which Layer 4 consumes.
- **Fredholm theory of T (SW3.4).** This needs ellipticity, kernel iH¹, cokernel iH⁰ ⊕ iH⁺ and index b₁ − 1 − b₂⁺ on Sobolev completions. The Hodge and Sobolev carriers come from ComplexKahlerGeometry.
- **Sobolev logarithms and global Coulomb gauge (SW4.2–4.3).** The de Rham lattice is in place. What remains is to carry it to integral harmonic forms and to H^(s+1) gauges, identify the component group with H¹(X; ℤ), and solve the Coulomb problem.
