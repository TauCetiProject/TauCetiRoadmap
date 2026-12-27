<!--tauceti-status:v1 {"roadmap":"EllipticCurveModularityImaginaryQuadratic","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac","ts":"2026-12-26T16:54:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"CN/AKT lifting inputs, fixed-pairing twists, discriminant coupling, solvable preparation, the elliptic seed and switching outputs","state":"partial"},{"id":"Layer 1","remaining":"the relative cover function and the smooth proper family of covers C_m over the switch parameter open","state":"partial"},{"id":"Layer 2","remaining":"boundary_regular_model, compactTypeModel, compact_type_jacobian and nodalModel; only the exceptional function's identities exist","state":"partial"},{"id":"Layer 3","remaining":"slit_marking, comparison of the free regular-module model with H1(C_m), the etale version, vanishing_cycles_adjacent, common_basis_monodromy","state":"partial"},{"id":"Layer 4","remaining":"characterSystem, character_order_quotient, auxiliaryEllipticCurve, realization of the lattices on etale H1, prime_switch_congruences","state":"partial"},{"id":"Layer 5","remaining":"zeta5 not in K(mu_3p), Serre's large-image theorem, unrestricted lifting and switch_lifting_hypotheses","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"geometric identification of the switch words, assembly of original_endpoint_generic for B_t, simultaneous specialization","state":"partial"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"88a025ce5908de4abfb1739b908c44467d77d434f023d411265952da7e689740","roadmap":"EllipticCurveModularityImaginaryQuadratic","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac"}-->
# Status: EllipticCurveModularityImaginaryQuadratic

This file documents the status of the EllipticCurveModularityImaginaryQuadratic roadmap up until `7e5df54` (2026-12-26T16:54:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The summit, modularity over imaginary quadratic fields, is far off. Layer 1 now has its parameter open, its marked twist family and the covers with their full dihedral symmetry over one curve's function field. Layers 0, 2, 3, 4, 5 and 7 have their algebraic or group-theoretic halves. No smooth family of covers, degenerate model, integral homology of an actual curve or Serre large-image theorem exists yet, and Layers 6 and 8 have not begun.

### Named results

- **Discriminant descent for CM fields.** For a CM field K, a ∈ Kˣ and n ≠ 0, a becomes a totally real element times an n-th power in the splitting field of Xⁿ − a/ā (AKT Corollary 9.4; [`exists_mem_maximalRealSubfield_algebraMap_div_eq_pow`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMField/RadicalExtension.html#NumberField.IsCMField.exists_mem_maximalRealSubfield_algebraMap_div_eq_pow)).
- **Genus of the cyclic cover.** Adjoining an m-th root of the normalized cover function gives a geometrically connected extension of degree m and genus m, totally ramified exactly above ±S ([`genus_eq_of_pow_eq_coverFunction`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/ModularityImaginaryQuadratic/Cover/Genus.html#WeierstrassCurve.Affine.genus_eq_of_pow_eq_coverFunction)). The dihedral, rotation and reflection quotients have genus 0, 1 and (m − 1)/2 ([`two_mul_genus_fixedField_zpowers_coverReflection`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/ModularityImaginaryQuadratic/Cover/Dihedral.html#WeierstrassCurve.Affine.two_mul_genus_fixedField_zpowers_coverReflection)).
- **Large image implies decomposed genericity.** Let K be Galois over ℚ and q > 2[K:ℚ]. A representation Gal(L/K) → GL₂(𝔽_q) whose image contains SL₂ is decomposed generic, and it remains so on abelian extensions of K ([`isDecomposedGeneric_of_range_toGL_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/Genericity/LargeImage.html#MonoidHom.isDecomposedGeneric_of_range_toGL_le)).
- **The two multitwists in cyclic-Laplacian block form.** The multitwists along the adjacent differences of each half have block matrices [[1, cL], [0, 1]] and [[1, 0], [−dL, 1]], the shape of §3.3's monodromies ([`toMatrix_multitwist_apply_sub_apply_add_one_inl_mul_inr_pow`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Isometry/Transvection/CyclicLaplacian.html#LinearMap.BilinForm.toMatrix_multitwist_apply_sub_apply_add_one_inl_mul_inr_pow)).
- **A factor of p-power order disappears modulo p.** If ψ has p-power order, the θψ- and θ-coinvariants become isomorphic modulo p. This drives the congruences of §4.4 ([`charCoinvariantsResidualEquivOfPowEqOne`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LinearCharacter/Coinvariants.html#Representation.charCoinvariantsResidualEquivOfPowEqOne)).

### Notable definitions and infrastructure

- **The switch parameter open and the marked twist family.** The [open of the affine line](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Modularity/SwitchParameter/Open.html#WeierstrassCurve.switchParameterOpen) where the five sections stay distinct is [nonempty](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Modularity/SwitchParameter/Open.html#WeierstrassCurve.nonempty_switchParameterOpen), and over it the [marked twist family](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Modularity/SwitchParameter/Family.html#WeierstrassCurve.markedTwistFamily) is the base over which the covers must be spread.
- **The normalized cover function** has divisor (S) − (−S) − n(R) + n(−R) and value one at the origin. It is unique, inverted by negation, and compatible with field change and with the constant-curve identification ([`coverFunction`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/ModularityImaginaryQuadratic/Cover/Function.html#WeierstrassCurve.Affine.coverFunction)).
- **The θ-coinvariants** M ⊗_{R[A],θ} O replace eigenspaces where the group order is not invertible. They keep rank and compare residually, so they become §4.3's character lattices once Layer 3 supplies its lattice ([`CharCoinvariants`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LinearCharacter/Coinvariants.html#Representation.CharCoinvariants)).

### Roadmap coverage

Seven layers are partial; Layers 6 and 8 are untouched.

- **Layer 0** has `cm_discriminant_descent` and the algebraic core of the cyclotomic preparation branch. The lifting inputs, fixed-pairing twists, coupling and §0.3 outputs are absent.
- **Layer 1** has all of §1.1, the cover divisor and function of §1.2 over one curve, and the function-field content of §1.3: covers, quotient maps, dihedral group and quotient genera. Still missing are the relative cover function and the smooth proper family C_m → U.
- **Layer 2** has only the exceptional function's rational identities; the degenerate models are absent.
- **Layer 3** has the cyclic Laplacian, the multitwist block form, and a [free R[G]-module model](https://taucetiproject.org/docs/TauCeti/GroupTheory/SurfaceGroup/Prym/Regular.html#TauCeti.SurfaceGroup.Orientable.compactPrymAsModuleBasis) of compact cohomology of surface-group covers. The slit marking, the comparison with H¹(C_m), its étale version, and `vanishing_cycles_adjacent` are absent.
- **Layer 4** has the coinvariant lattices and their residual comparisons abstractly. The character systems, the auxiliary elliptic curve and `prime_switch_congruences` are absent.
- **Layer 5** has K(μₙ) CM and abelian over ℚ, and decomposed genericity from large image. Missing are ζ₅ ∉ F, Serre's theorem and the lifting interface.
- **Layer 7** has the matrix half of §7.1 and the group theory and Chebotarev step of §7.2, including twist invariance of large image. Missing are the geometric switch words, the assembled `original_endpoint_generic`, and §7.3.

## The frontier

- **The smooth family of covers.** The parameter open and the marked family exist. What remains is to spread the cover function and the covers C_m over U, with the branch charts of §1.3.
- **`original_endpoint_generic`.** The Galois-side ingredients are proved. What remains is to apply them to B_t, which needs Serre's theorem for the large-image hypothesis.
- **Serre's large residual image theorem** (`nonCM_elliptic_large_residual_primes`). It is stated in `Suggested.lean`, and nothing in the tree proves it.
- **`integral_regular_module`.** The free regular-module model and the unimodularity tools exist. What remains is the slit marking, which identifies H₁(C_m, ℤ) with this model, and the étale comparison.
- **`cyclotomic_switch_field`.** F = K(μ₃ₚ) is abelian and CM. What remains is ζ₅ ∉ F, from ramification index at most two at five.
