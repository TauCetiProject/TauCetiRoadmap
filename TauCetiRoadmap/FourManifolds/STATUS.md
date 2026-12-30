<!--tauceti-status:v1 {"roadmap":"FourManifolds","to_sha":"70bbc0d8454159067760de92e60a35c90023abea","ts":"2026-12-26T06:26:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"CP2 generators, S2xS2's form via the four-manifold intersection form, the nontrivial sphere bundle, connected sums, framed-link handlebodies, E8 plumbing","state":"partial"},{"id":"Layer 2","remaining":"the punctured mapping cone, pi_3 of the wedge and the homotopy classification by the intersection form","state":"untouched"},{"id":"Layer 3","remaining":"disk embedding, controlled topology, smoothing, surgery, realization, classification, annulus and slice theorems, topological Poincare in dim 4","state":"untouched"},{"id":"Layer 4","remaining":"existence iff W3 = 0, c1 mod 2 = w2, boundary restriction, integral lifts of w2, the torsor on CW bases; all of 4.2 and 4.3","state":"partial"},{"id":"Layer 5","remaining":"Yang-Mills energy calculus, ASD moduli spaces, BPST instanton, compactification and Donaldson's definite-form theorem","state":"untouched"},{"id":"Layer 6","remaining":"general blowups and discriminant comparisons, local node monodromy, the cubic pencil and E(1)'s monodromy factorization","state":"partial"},{"id":"Layer 7","remaining":"Enriques quotient atlas, H1 and w2; E(n) and the quartic Lefschetz fibration; E(2) diffeomorphic to K3; 7.1 index comparisons","state":"partial"},{"id":"Layer 8","remaining":"presentation realization and nonrecognition, the KS characteristic-sublink formula and classification, the exotic R4, the 8.4 converses via 3.10","state":"partial"}],"readme_sha":"fb4b5fc0950be7c85c8daa78a295f904749ab9c8ea4aeb4bf7cba0048264b99e","roadmap":"FourManifolds","to_sha":"70bbc0d8454159067760de92e60a35c90023abea"}-->
# Status: FourManifolds

This file documents the status of the FourManifolds roadmap up until `70bbc0d` (2026-12-26T06:26:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Five of the eight layers have started, and none is finished. Layer 4's Spinᶜ theory is the deepest. It has the lifts, c₁, twisting, direct sums and the H²(M; ℤ)-torsor on smooth manifolds, but not the existence criterion. Layers 1, 6, 7 and 8 have algebraic or formal pieces. Layers 2, 3 and 5, the homotopy classification, topological surgery and gauge theory, have not begun.

### Named results

- **The H²(M; ℤ)-torsor of Spinᶜ structures**: on a Hausdorff, second countable, finite-dimensional manifold without boundary, the isomorphism classes of Spinᶜ structures inducing a fixed orientation form a torsor under H²(M; ℤ), acting by twisting, when one exists ([`isoClassAddTorsor`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/SpinC/Torsor.html#TauCeti.SpinCStructure.isoClassAddTorsor)). The action is free even on torsion classes.
- **The twisting formula for c₁**: twisting a Spinᶜ structure by a circle bundle changes c₁ by twice the line class ([`firstChernClass_twist`](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/SpinStructure/Twist/FirstChernClass.html#TauCeti.SpinCStructure.firstChernClass_twist)).
- **Positive factorizations of the identity in SL(2, ℤ)**: n conjugates of T have product 1 exactly when 12 divides n ([`exists_list_isConj_T_prod_eq_one_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/SpecialLinearPresentation.html#TauCeti.ModularGroup.exists_list_isConj_T_prod_eq_one_iff)). The proof goes through the abelianization ℤ/12. The [amalgam presentation ⟨s, v | s⁴ = 1, s² = v³⟩](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/Amalgam.html#TauCeti.ModularGroup.sl2zPresentationEquiv) is also available in the README's generators S and AB.
- **The column bound for definite isometries**: if PᵀQP = Q′ over ℤ with Q positive definite, each column of P satisfies ‖vᵢ‖² ≤ Q′ᵢᵢ tr(Q⁻¹) ([`Matrix.PosDef.intCast_dotProduct_col_self_le_mul_trace_inv`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/PosDef/CoordinateBound.html#Matrix.PosDef.intCast_dotProduct_col_self_le_mul_trace_inv)).
- **An exotic sphere refutes the smooth Poincaré conjecture** in its dimension ([`not_forall_nonemptyDiffeomorphSphere_of_exists_isExoticSphere`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/ExoticSphere.html#TauCeti.not_forall_nonemptyDiffeomorphSphere_of_exists_isExoticSphere)). [Exotic spheres](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/ExoticSphere.html#TauCeti.IsExoticSphere) are defined in every dimension.

### Notable definitions and infrastructure

- **Spinᶜ structures** ([`SpinCStructure`](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/SpinStructure/Basic.html#TauCeti.SpinCStructure)) are principal lifts of the oriented frame bundle of a fixed bundle, as the README asks. Their [first Chern class](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/SpinStructure/FirstChernClass.html#TauCeti.SpinCStructure.firstChernClass) is natural and vanishes on structures that come from Spin. A complex structure has a [canonical Spinᶜ structure](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/SpinStructure/AlmostComplex/Basic.html#TauCeti.OrthonormalFrameBundle.canonicalSpinCStructure).
- **The transition class of a circle bundle** classifies topological principal circle bundles by H²(M; ℤ) ([`circleBundleTransitionClass_eq_iff_nonempty_equiv`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/SmoothGoodCover/CircleBundle/Smoothing.html#TauCeti.circleBundleTransitionClass_eq_iff_nonempty_equiv)). Every class is realized, and every topological circle bundle can be smoothed. This is what makes twisting an H²-action.
- **Direct sums of Spinᶜ structures** ([`SpinCStructure.directSum`](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/SpinStructure/DirectSum.html#TauCeti.SpinCStructure.directSum)) go through the block sum Spinᶜ(m) × Spinᶜ(n) → Spinᶜ(m + n). They commute with pullback and satisfy [c₁(s ⊕ t) = c₁(s) + c₁(t)](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/SpinStructure/DirectSum.html#TauCeti.SpinCStructure.firstChernClass_directSum).

### Roadmap coverage

- **Layer 4: partial.** §4.1 has the following:
  - the group, the lifts and the canonical structure;
  - c₁, with naturality and Spin compatibility;
  - the twisting formula;
  - direct sums;
  - the torsor, over smooth manifolds.

  §4.1 still lacks existence iff W₃ = 0, c₁ mod 2 = w₂, boundary restriction, integral lifts of w₂ and the torsor over CW-type bases. §4.2 and §4.3 are untouched.
- **Layer 8: partial.** §8.2's trace bound is done. §8.4 has the exotic-sphere definition and the forward directions of both equivalences. Still missing: §8.1, the Kirby–Siebenmann formula with its classification, §8.3 and §8.4's converses.
- **Layer 6: partial.** Only §6.3's group theory is done. Blowups, discriminants, node monodromy and E(1)'s factorization remain.
- **Layer 1: partial.** The [middle cup pairing of S² × S² is the hyperbolic plane](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cohomology/Sphere/SelfProduct.html#TauCeti.toMatrix_singularCupPairing_sphereSelfProd_of_even) in singular cohomology. The tree has an [intersection form of a closed oriented four-manifold](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cohomology/CompactSupport/Duality/IntersectionForm.html#TauCeti.HomologicalOrientation.intersectionForm), but no model has been computed with it. CP², the sphere bundle, connected-sum comparisons, handlebodies and the E₈ plumbing remain.
- **Layer 7: partial.** Only the polynomial facts are done: the elliptic quartic is regular, and the Enriques cover is smooth with a free involution.
- **Layers 2, 3 and 5: untouched.** Freedman's slice theorem appears only as a pinned statement.

## The frontier

- **Existence of Spinᶜ structures**: what remains is existence iff β(w₂) = 0 and c₁ mod 2 = w₂. These need AlgebraicTopology Stage 8's obstruction theory and Stiefel–Whitney classes of vector bundles. The index has no such classes yet.
- **Boundary restriction of Spinᶜ structures**: the adapted points already form a principal Spinᶜ(n)-bundle. What remains is to package them as a lift of the boundary frame bundle and compare c₁.
- **Layer 1's models as intersection forms**: the form exists. What remains is to evaluate it on CP², whose line has square +1, and on S² × S², whose form is H.
- **E(1)'s monodromy factorization**: the SL(2, ℤ) side is complete. What remains is the cubic pencil's twelve nodal fibres, their node monodromy and the comparison with (AB)⁶. This depends on §6.1–§6.2.
- **The converses in §8.4**: these need §3.10's topological Poincaré conjecture, so they wait on Layer 3.
