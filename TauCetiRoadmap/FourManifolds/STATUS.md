<!--tauceti-status:v1 {"roadmap":"FourManifolds","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"CP2 generators, S2xS2 as a closed manifold's form, the nontrivial sphere bundle, connected sums, framed-link handlebodies and the E8 plumbing","state":"partial"},{"id":"Layer 2","remaining":"the punctured mapping cone, pi_3 of the wedge and the homotopy classification by the intersection form","state":"untouched"},{"id":"Layer 3","remaining":"disk embedding, controlled topology, smoothing, surgery, realization, classification, annulus and slice theorems, topological Poincare in dim 4","state":"untouched"},{"id":"Layer 4","remaining":"existence iff W3 = 0, c1 mod 2 = w2, sums, boundary restriction, integral lifts of w2; all of 4.2 and 4.3","state":"partial"},{"id":"Layer 5","remaining":"Yang-Mills energy calculus, ASD moduli spaces, BPST instanton, compactification and Donaldson's definite-form theorem","state":"untouched"},{"id":"Layer 6","remaining":"general blowups and discriminant comparisons, local node monodromy, the cubic pencil and E(1)'s monodromy factorization","state":"partial"},{"id":"Layer 7","remaining":"Enriques quotient atlas, H1 and w2; E(n) and the quartic Lefschetz fibration; E(2) diffeomorphic to K3; 7.1 index comparisons","state":"partial"},{"id":"Layer 8","remaining":"presentation realization and nonrecognition, the KS characteristic-sublink formula and classification, the exotic R4, the 8.4 converses via 3.10","state":"partial"}],"readme_sha":"fb4b5fc0950be7c85c8daa78a295f904749ab9c8ea4aeb4bf7cba0048264b99e","roadmap":"FourManifolds","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: FourManifolds

This file documents the status of the FourManifolds roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Five of the eight layers have started, and none is finished. Layer 4's Spinᶜ theory is the deepest: the lifts, their first Chern class, twisting and the action of circle bundles are in place, but not the existence criterion. Layers 1, 6, 7 and 8 have algebraic or formal pieces. Layers 2, 3 and 5, the homotopy classification, topological surgery and gauge theory, have not begun.

### Named results

- **Positive factorizations of the identity in SL(2, ℤ)**: n conjugates of the translation T have product 1 exactly when 12 divides n. This is proved through the [abelianization of SL(2, ℤ), cyclic of order twelve](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/SpecialLinearPresentation.html#TauCeti.ModularGroup.slAbelianizationMulEquiv) ([`exists_list_isConj_T_prod_eq_one_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/SpecialLinearPresentation.html#TauCeti.ModularGroup.exists_list_isConj_T_prod_eq_one_iff)).
- **The column bound for definite isometries**: if integer matrices satisfy PᵀQP = Q′ with Q positive definite, each column of P satisfies ‖vᵢ‖² ≤ Q′ᵢᵢ tr(Q⁻¹) ([`Matrix.PosDef.intCast_dotProduct_col_self_le_mul_trace_inv`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/PosDef/CoordinateBound.html#Matrix.PosDef.intCast_dotProduct_col_self_le_mul_trace_inv)).
- **The twisting formula for c₁**: twisting a Spinᶜ structure by a circle bundle with line E tensors its determinant line with E², so c₁ changes by twice the line class ([`SpinCStructure.firstChernClass_twist`](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/SpinStructure/Twist/FirstChernClass.html#TauCeti.SpinCStructure.firstChernClass_twist)).
- **Circle bundles act freely and transitively on Spinᶜ structures**: two Spinᶜ structures inducing the same orientation differ by a twist ([`exists_twist_equiv_iff_fiberOrientation_eq`](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/SpinStructure/Twist/Transitive.html#TauCeti.SpinCStructure.exists_twist_equiv_iff_fiberOrientation_eq)). A twist fixes a structure only when the bundle is trivial ([`nonempty_twist_equiv_self_iff`](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/SpinStructure/Twist/Basic.html#TauCeti.SpinCStructure.nonempty_twist_equiv_self_iff)).
- **An exotic sphere refutes the smooth Poincaré conjecture**: if an exotic n-sphere exists, the smooth Poincaré statement fails in dimension n ([`not_forall_nonemptyDiffeomorphSphere_of_exists_isExoticSphere`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/ExoticSphere.html#TauCeti.not_forall_nonemptyDiffeomorphSphere_of_exists_isExoticSphere)).

### Notable definitions and infrastructure

- **Spinᶜ structures** ([`SpinCStructure`](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/SpinStructure/Basic.html#TauCeti.SpinCStructure)) are principal lifts of the oriented frame bundle of a fixed bundle, as the README asks. Their [first Chern class](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/SpinStructure/FirstChernClass.html#TauCeti.SpinCStructure.firstChernClass) is natural and vanishes on structures coming from Spin.
- **The canonical Spinᶜ structure of a complex structure** ([`canonicalSpinCStructure`](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/SpinStructure/AlmostComplex.html#TauCeti.OrthonormalFrameBundle.canonicalSpinCStructure)) is defined on a rank-four bundle. Its first Chern class is that of the complex determinant line of the unitary frames.
- **Exotic spheres** ([`IsExoticSphere`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/ExoticSphere.html#TauCeti.IsExoticSphere)) are smooth n-manifolds homeomorphic but not diffeomorphic to the standard Sⁿ. The README asks for dimension four, but the definition covers every dimension. Compactness, simple connectivity for n ≥ 2 and the Euler characteristic 1 + (−1)ⁿ come with it.

### Roadmap coverage

- **Layer 4: partial.** §4.1 has the group, the lifts, the first Chern class with naturality and Spin compatibility, the canonical structure, the twisting formula and the free and transitive action of circle bundles. Still missing from §4.1: existence iff W₃ = 0, c₁ mod 2 = w₂, sums, boundary restriction and integral lifts of w₂. §4.2 and §4.3 are untouched.
- **Layer 8: partial.** §8.2's trace bound is done. In §8.4 the exotic-sphere definition and the forward directions of both equivalences are done. The converses need §3.10. Not yet done: §8.1, the Kirby–Siebenmann formula for characteristic sublinks with the classification that follows from it, and §8.3.
- **Layer 6: partial.** Only §6.3's group theory is done. Blowups, discriminants, local node monodromy and E(1)'s monodromy factorization remain.
- **Layer 1: partial.** The [middle cup pairing of S² × S² is the hyperbolic plane](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cohomology/Sphere/SelfProduct.html#TauCeti.toMatrix_singularCupPairing_sphereSelfProd_of_even) in singular cohomology, but it is not yet the form of a closed oriented manifold. CP², the sphere bundle, connected sums, handlebodies and the E₈ plumbing remain.
- **Layer 7: partial.** Only the polynomial facts are done: the elliptic quartic is regular, and the Enriques cover is smooth with a free involution.
- **Layers 2, 3 and 5: untouched.**

## The frontier

- **Existence of Spinᶜ structures**: twisting and the circle-bundle action are complete. What remains is existence iff β(w₂) = 0 and c₁ mod 2 = w₂, which need AlgebraicTopology Stage 8's obstruction theory and the Stiefel–Whitney classes of CharacteristicClasses.
- **Boundary restriction of Spinᶜ structures**: the adapted points already form a principal Spinᶜ(n)-bundle. What remains is to package them as a lift of the boundary frame bundle and compare first Chern classes.
- **E(1)'s monodromy factorization**: the SL(2, ℤ) side is complete. What remains is the cubic pencil's twelve nodal fibres, their local node monodromy and the comparison with (AB)⁶, through §6.1–§6.2.
- **Layer 1's models as intersection forms**: CP² with its line of square +1, and S² × S² as a closed oriented manifold whose form is H through its fundamental class. This needs AlgebraicTopology Stage 6.
- **The converses in §8.4**: to show that a smooth homotopy four-sphere, or a closed simply connected smooth four-manifold with χ = 2, that is not diffeomorphic to S⁴ is exotic. Both need §3.10's topological Poincaré conjecture, which rests on §3.8's classification. They wait on Layer 3.
