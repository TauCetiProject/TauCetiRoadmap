<!--tauceti-status:v1 {"roadmap":"EllipticCurveModularityImaginaryQuadratic","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c","ts":"2026-12-30T13:39:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"CN/AKT lifting inputs, fixed-pairing twists, discriminant coupling, solvable preparation, the elliptic seed and switching outputs","state":"partial"},{"id":"Layer 1","remaining":"the relative cover function and the smooth proper family of covers C_m over the switch parameter open","state":"partial"},{"id":"Layer 2","remaining":"boundary_regular_model, compactTypeModel, compact_type_jacobian and nodalModel; only the exceptional function's identities exist","state":"partial"},{"id":"Layer 3","remaining":"slit_marking, comparison of the free regular-module model with H1(C_m), the etale version, vanishing_cycles_adjacent, common_basis_monodromy","state":"partial"},{"id":"Layer 4","remaining":"characterSystem, character_order_quotient, V_eta = H1(A_t) in cubic_character_elliptic, lattices on etale H1, prime_switch_congruences","state":"partial"},{"id":"Layer 5","remaining":"Serre's theorem beyond the Borel case, zeta5 not in K(mu_3p), unrestricted lifting and switch_lifting_hypotheses","state":"partial"},{"id":"Layer 6","remaining":"full_tate_polynomial_finite, local_reduction_constancy, totally_toric_monodromy_rank, local_type_opens, character_local_types","state":"partial"},{"id":"Layer 7","remaining":"character_geometric_irreducibility for the actual covers, unconditional original_endpoint_generic, simultaneous_specialization","state":"partial"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"88a025ce5908de4abfb1739b908c44467d77d434f023d411265952da7e689740","roadmap":"EllipticCurveModularityImaginaryQuadratic","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c"}-->
# Status: EllipticCurveModularityImaginaryQuadratic

This file documents the status of the EllipticCurveModularityImaginaryQuadratic roadmap up until `addc90d` (2026-12-30T13:39:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The summit is far off and no layer is complete. The covers exist as curves over one base field, the Galois inputs of Layers 5 and 7 are assembled up to Serre's theorem, and Layer 6 has begun. The family of covers, the degenerate models, the covers' integral homology and Layer 8 are missing.

### Named results

- **Discriminant descent for CM fields.** For a CM field K, a ∈ Kˣ and n ≠ 0, a is a totally real element times an n-th power in the splitting field of Xⁿ − a/ā (AKT Corollary 9.4; [`exists_mem_maximalRealSubfield_algebraMap_div_eq_pow`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMField/RadicalExtension.html#NumberField.IsCMField.exists_mem_maximalRealSubfield_algebraMap_div_eq_pow)).
- **Genus of the cyclic cover.** Adjoining an m-th root of the normalized cover function gives a geometrically connected extension of degree m and genus m, totally ramified exactly above ±S ([`genus_eq_of_pow_eq_coverFunction`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/ModularityImaginaryQuadratic/Cover/Genus.html#WeierstrassCurve.Affine.genus_eq_of_pow_eq_coverFunction)). The dihedral, rotation and reflection quotients have genus 0, 1 and (m − 1)/2.
- **Genericity of the original endpoint, given large image.** Let E be over a quadratic field K, p > 3 and F = K(μ₃ₚ). If the Galois image on E[p] contains SL₂, then for every admissible t the dual of B_t[p] is absolutely irreducible on G_F and decomposed generic ([`isAbsolutelyIrreducible_and_isDecomposedGeneric_dual_quadraticTwistAt_of_isCyclotomicExtension`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/ModularityImaginaryQuadratic/OriginalEndpoint.html#WeierstrassCurve.isAbsolutelyIrreducible_and_isDecomposedGeneric_dual_quadraticTwistAt_of_isCyclotomicExtension)). It rests on [large image implying decomposed genericity](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/Genericity/LargeImage.html#MonoidHom.isDecomposedGeneric_of_range_toGL_le).
- **Hilbert specialization with full quotient.** Over a number field, a finite quotient of π₁ of an open of affine space is attained by the specialization at a rational point that meets finitely many local open conditions. The specialization also carries G_D onto the kernel of the constant quotient ([`hilbert_full_quotient`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FiniteEtale/Galois/HilbertIrreducibility.html#TauCeti.FiniteEtaleScheme.hilbert_full_quotient)).
- **Torsion of an abelian scheme is locally constant.** Over a complete normed field, the n-torsion of fibres near x₀ is Galois-equivariantly isomorphic to that at x₀ ([`finite_torsion_locally_constant`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianScheme/TorsionLocallyConstant.html#TauCeti.AlgebraicGeometry.AbelianScheme.finite_torsion_locally_constant)).

### Notable definitions and infrastructure

- **The covers as curves.** Each [cyclic cover C_m](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/ModularityImaginaryQuadratic/Cover/Curve.html#WeierstrassCurve.Affine.coverCurve) is a geometrically integral regular proper curve of genus m with the rational point (O, 1) and its reflection. It has a [Jacobian](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/ModularityImaginaryQuadratic/Cover/Jacobian.html#WeierstrassCurve.Affine.coverJacobian) of dimension m and a reflection twist C_m^δ.
- **The auxiliary elliptic curve.** The reflection quotient C₃/⟨w⟩ is isomorphic to a Weierstrass curve [A](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/ModularityImaginaryQuadratic/AuxiliaryEllipticCurve.html#WeierstrassCurve.Affine.auxiliaryEllipticCurve) whose points are Pic⁰ of the quotient. It is §4.2's second elliptic endpoint.
- **The θ-coinvariants** M ⊗_{R[A],θ} O replace eigenspaces where the group order is not invertible. They keep rank, compare residually, and for continuous representations compute the residual eigenspace ([`CharCoinvariants`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LinearCharacter/Coinvariants.html#Representation.CharCoinvariants)).

### Roadmap coverage

Eight layers are partial and Layer 8 is untouched.

- **Layer 0** has `cm_discriminant_descent`, results on radical extensions of CM fields, and the algebraic core of cyclotomic preparation. The lifting inputs, fixed-pairing twists, coupling and the §0.3 outputs are absent.
- **Layer 1** has §1.1, the cover function, and the covers as curves with their quotient maps, dihedral symmetry and genera, all over one curve. The relative cover function and the smooth proper family C_m → U are missing.
- **Layer 2** has only the exceptional function's identities.
- **Layer 3** has the cyclic Laplacian, the multitwist block form and a free R[G]-module model of Prym cohomology. Nothing compares the model with H¹(C_m).
- **Layer 4** has the coinvariant lattices with their residual comparisons and the auxiliary elliptic curve of genus one. The character systems, `character_order_quotient`, V_η ≅ H¹(A_t) and `prime_switch_congruences` are missing.
- **Layer 5** has F = K(μₙ) abelian and CM, decomposed genericity from large image, and the Borel case of Serre's theorem. Missing are the rest of Serre's theorem, ζ₅ ∉ F and the lifting interface.
- **Layer 6** has `finite_torsion_locally_constant`. Nothing toward §§6.2–6.6 was found in the tree.
- **Layer 7** has the matrix half of §7.1, CM-exclusion criteria, `original_endpoint_generic` under the large-image hypothesis, and `hilbert_full_quotient`. The geometric switch words and `simultaneous_specialization` are missing.

## The frontier

- **The smooth family of covers.** The parameter open, the marked family and the fibrewise curves C_m exist. What remains is to spread the cover function and the covers over U.
- **Serre's large residual image theorem** (`nonCM_elliptic_large_residual_primes`). The Borel case is done: [mod-p irreducibility for almost all p](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/FiniteCyclic.html#WeierstrassCurve.finite_setOf_prime_exists_addSubgroup). The Cartan, normalizer-of-Cartan and exceptional A₄, S₄, A₅ cases remain. Closing it makes `original_endpoint_generic` unconditional.
- **`cubic_character_elliptic`.** The auxiliary curve and its genus are in place. What remains is V_η ≅ H¹(A_t), which needs the character decomposition of étale H¹ of the cover.
- **Local reduction types (§§6.2–6.6).** Torsion constancy is proved. `full_tate_polynomial_finite`, `local_reduction_constancy`, `totally_toric_monodromy_rank` and `local_type_opens` remain.
- **`integral_regular_module`.** The free regular-module model exists. What remains is the slit marking identifying H₁(C_m, ℤ) with it, and the étale comparison.
