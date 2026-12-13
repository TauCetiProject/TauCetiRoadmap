<!--tauceti-status:v1 {"roadmap":"EllipticCurveModularityImaginaryQuadratic","to_sha":"73bedd1e65d124ebe1d7c604c8c39b36bbcce7d1","ts":"2026-12-12T21:15:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"CN/AKT lifting inputs, fixed-pairing twists, discriminant coupling, solvable preparation, the elliptic seed and switching outputs","state":"partial"},{"id":"Layer 1","remaining":"the parameter open and marked twist family (1.1), the smooth proper relative cover family over U, and quotient maps C_m to C_d","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"zeta5 not in K(mu_3p), Serre's large-image theorem, unrestricted lifting and switch_lifting_hypotheses","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"geometric identification of the switch words, Galois side of original_endpoint_generic, simultaneous specialization","state":"partial"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"5fdc9e7ad11ce4644f0d6e3ba7ca58864ab688da83244c6a0ea9fcc8bea60cd2","roadmap":"EllipticCurveModularityImaginaryQuadratic","to_sha":"73bedd1e65d124ebe1d7c604c8c39b36bbcce7d1"}-->
# Status: EllipticCurveModularityImaginaryQuadratic

This file documents the status of the EllipticCurveModularityImaginaryQuadratic roadmap up until `73bedd1` (2026-12-12T21:15:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The summit, modularity of every elliptic curve over an imaginary quadratic field, is far off. What stands is the CM discriminant descent (Layer 0), Layer 1's cyclic covers at the level of one curve's function field, general results on the Layer 5 switch field, and the algebra behind Layer 7's residual conditions. The relative geometry, degenerations, integral homology, congruences, lifting, specialization and descent have not begun.

### Named results

- **Discriminant descent for CM fields** — For a CM field K, a ∈ Kˣ and n ≠ 0, a becomes a totally real element times an n-th power in the splitting field of Xⁿ − a/ā. This is AKT Corollary 9.4 ([`exists_mem_maximalRealSubfield_algebraMap_div_eq_pow`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMField/RadicalExtension.html#NumberField.IsCMField.exists_mem_maximalRealSubfield_algebraMap_div_eq_pow)).
- **Genus of the cyclic cover** — On an elliptic curve with S = n·R, suppose m is invertible and divides n, and S avoids −S, R and −R. Adjoining an m-th root of the normalized cover function gives a geometrically connected extension of degree m and genus m, totally ramified exactly above ±S ([`genus_eq_of_pow_eq_coverFunction`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/ModularityImaginaryQuadratic/Cover/Genus.html#WeierstrassCurve.Affine.genus_eq_of_pow_eq_coverFunction)).
- **Regularity criterion for switch monodromy words** — The word built from two opposite unipotents with entries σc and τc has distinct eigenvalues exactly when στkc² is neither 0 nor −4 ([`separable_charpoly_switchMonodromyWord_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/SwitchMonodromy.html#TauCeti.separable_charpoly_switchMonodromyWord_iff)).
- **A common regular element for several SL₂ quotients** — Finitely many surjections Γ → SL₂(𝔽_q), with no independence assumed, have a common element whose images all have distinct eigenvalues. This is the counting core of `original_endpoint_generic` ([`exists_forall_separable_charpoly_of_surjective`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SpecialLinearGroup/TraceCount.html#TauCeti.exists_forall_separable_charpoly_of_surjective)).
- **Cyclotomic extensions of CM fields are CM** — Together with [abelianness of cyclotomic extensions of abelian extensions](https://taucetiproject.org/docs/TauCeti/NumberTheory/Cyclotomic/Basic.html#IsCyclotomicExtension.isAbelianGalois_of_isAbelianGalois), this makes F = K(μₙ) abelian over ℚ and CM for imaginary quadratic K ([`of_isCyclotomicExtension`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMField/Extension.html#NumberField.IsCMField.of_isCyclotomicExtension)).

### Notable definitions and infrastructure

- **The normalized cover function** is the function with divisor (S) − (−S) − n(R) + n(−R) and value one at the origin. Uniqueness, inversion under negation and compatibility with field change let one choice serve the whole tower ([`coverFunction`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/ModularityImaginaryQuadratic/Cover/Function.html#WeierstrassCurve.Affine.coverFunction)).
- **The dihedral symmetry of the cover** consists of the rotations u_ζ and the reflection w(P, Y) = (−P, Y⁻¹), acting on the cover's function field. They satisfy w² = 1 and wu_ζw = u_ζ⁻¹, and the rotations are all the automorphisms over F(W) once μ_m ⊂ F. This deck action is what splits H¹ into character pieces later ([`coverReflection_mul_coverRotation_mul_coverReflection`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/ModularityImaginaryQuadratic/Cover/Symmetry.html#WeierstrassCurve.Affine.coverReflection_mul_coverRotation_mul_coverReflection)).
- **The switch monodromy word** is defined over any commutative ring and commutes with ring maps. Layer 3's monodromy must be identified with it ([`switchMonodromyWord`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/SwitchMonodromy.html#TauCeti.switchMonodromyWord)).

### Roadmap coverage

Four layers are partial:

- **Layer 0** has only `cm_discriminant_descent`. The CN and AKT lifting inputs, the fixed-pairing twists, discriminant coupling and the §0.3 preparation, seed and switching outputs are not in the tree.
- **Layer 1** has §1.2 and the function-field content of §1.3: the formal cover divisor with its Abel sum, the normalized function, and the cover's degree, branching, genus, connectedness and dihedral automorphisms. Still missing are §1.1 (`switchParameterOpen`, `markedTwistFamily`, `parameter_open_nonempty`), the smooth proper family over U and the quotient maps C_m → C_d.
- **Layer 5** has K(μₙ) abelian over ℚ and CM through general results. Still missing are ζ₅ ∉ F, Serre's theorem and the lifting interface.
- **Layer 7** has the matrix half of §7.1 and the group-theoretic half of §7.2. Still missing are their geometric and Galois realizations and the simultaneous specialization.

Layers 2, 3, 4, 6 and 8 are untouched.

## The frontier

- **The Layer 1 family** — Define the parameter open and the marked twist family and prove the open nonempty. Then spread the function-field covers to a smooth proper family over it, with the quotient maps between covers. Layer 2's degenerations wait on this.
- **`cyclotomic_switch_field`** — Abelianness and the CM property of F = K(μ₃ₚ) are available in general. What remains is ζ₅ ∉ F, from ramification index at most two at five.
- **`original_endpoint_generic`** — The counting is done. What remains is to apply it to the images of E[p] and its conjugates and to realize the good class by a split rational prime. This needs Serre's theorem and Chebotarev.
- **Serre's large residual image theorem** (`nonCM_elliptic_large_residual_primes`) — It is stated in `Suggested.lean` and nothing for it is in the tree. It fixes the auxiliary prime p > 100.
- **`discriminant_coupling`** — Its prerequisite `mixed_fixed_pairing_twist_six`, and the fixed-pairing twists beneath it, have not started.
