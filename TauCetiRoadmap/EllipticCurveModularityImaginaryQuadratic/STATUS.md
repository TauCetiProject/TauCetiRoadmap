<!--tauceti-status:v1 {"roadmap":"EllipticCurveModularityImaginaryQuadratic","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe","ts":"2026-12-15T06:40:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"CN/AKT lifting inputs, fixed-pairing twists, discriminant coupling, solvable preparation, the elliptic seed and switching outputs","state":"partial"},{"id":"Layer 1","remaining":"the parameter open and marked twist family (1.1), and the smooth proper relative cover family over U with its quotient maps","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"slit_marking, integral_regular_module(_etale), vanishing_cycles_adjacent and common_basis_monodromy; only the cyclic Laplacian exists","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"zeta5 not in K(mu_3p), Serre's large-image theorem, unrestricted lifting and switch_lifting_hypotheses","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"geometric identification of the switch words, Galois side of original_endpoint_generic, simultaneous specialization","state":"partial"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"88a025ce5908de4abfb1739b908c44467d77d434f023d411265952da7e689740","roadmap":"EllipticCurveModularityImaginaryQuadratic","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe"}-->
# Status: EllipticCurveModularityImaginaryQuadratic

This file documents the status of the EllipticCurveModularityImaginaryQuadratic roadmap up until `46823f4` (2026-12-15T06:40:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The summit, modularity of every elliptic curve over an imaginary quadratic field, is far off. What exists is the CM discriminant descent (Layer 0), Layer 1's cyclic covers and their quotient maps over one curve's function field, the cyclic Laplacian of Layer 3, general results on the Layer 5 switch field and the algebra behind Layer 7's residual conditions. The relative geometry, degenerations, integral homology, congruences, lifting, specialization and descent have not begun.

### Named results

- **Discriminant descent for CM fields.** For a CM field K, a ∈ Kˣ and n ≠ 0, in the splitting field of Xⁿ − a/ā, a becomes a totally real element times an n-th power, as in AKT Corollary 9.4 ([`exists_mem_maximalRealSubfield_algebraMap_div_eq_pow`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMField/RadicalExtension.html#NumberField.IsCMField.exists_mem_maximalRealSubfield_algebraMap_div_eq_pow)).
- **Genus of the cyclic cover.** If S = n·R avoids −S, R and −R, and m is invertible and divides n, adjoining an m-th root of the normalized cover function gives a geometrically connected extension of degree m and genus m. It is totally ramified exactly above ±S ([`genus_eq_of_pow_eq_coverFunction`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/ModularityImaginaryQuadratic/Cover/Genus.html#WeierstrassCurve.Affine.genus_eq_of_pow_eq_coverFunction)).
- **Smaller covers are quotients by rotations.** Let d divide m and let ζ be a primitive (m/d)-th root of unity. The cover Y^d = f, embedded by z ↦ y^(m/d), is the fixed field of the rotation u_ζ of Y^m = f, and the embedding has degree m/d ([`fieldRange_coverQuotient_eq_fixedField`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/ModularityImaginaryQuadratic/Cover/Quotient.html#WeierstrassCurve.Affine.fieldRange_coverQuotient_eq_fixedField)).
- **Regularity criterion for switch monodromy words.** The word built from opposite unipotents with entries σc and τc has distinct eigenvalues exactly when στkc² is neither 0 nor −4 ([`separable_charpoly_switchMonodromyWord_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/SwitchMonodromy.html#TauCeti.separable_charpoly_switchMonodromyWord_iff)).
- **A common regular element for several SL₂ quotients.** Given finitely many surjections Γ → SL₂(𝔽_q), with no independence assumed, some element of Γ has images that all have distinct eigenvalues ([`exists_forall_separable_charpoly_of_surjective`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SpecialLinearGroup/TraceCount.html#TauCeti.exists_forall_separable_charpoly_of_surjective)).

### Notable definitions and infrastructure

- **The normalized cover function** has divisor (S) − (−S) − n(R) + n(−R) and value one at the origin. Uniqueness, inversion under negation and field-change compatibility let one choice serve the whole tower ([`coverFunction`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/ModularityImaginaryQuadratic/Cover/Function.html#WeierstrassCurve.Affine.coverFunction)).
- **The dihedral symmetry of the cover** consists of the rotations u_ζ and the reflection w(P, Y) = (−P, Y⁻¹). They satisfy w² = 1 and wu_ζw = u_ζ⁻¹, and the quotient maps between covers respect both. This deck action later splits H¹ into character pieces ([`coverReflection_mul_coverRotation_mul_coverReflection`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/ModularityImaginaryQuadratic/Cover/Symmetry.html#WeierstrassCurve.Affine.coverReflection_mul_coverRotation_mul_coverReflection)).
- **The cyclic Laplacian** is the circulant matrix of 2 − u − u⁻¹ on ℤ[ℤ/m]. Additive characters are its eigenvectors, and a block word in it acts on each character plane as the [switch monodromy word](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/SwitchMonodromy.html#TauCeti.switchMonodromyWord), which ties §3.3 to §7.1 on the matrix side ([`cyclicLaplacian`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/CyclicLaplacian.html#TauCeti.cyclicLaplacian)).

### Roadmap coverage

Five layers are partial:

- **Layer 0** has only `cm_discriminant_descent`; the CN and AKT lifting inputs, fixed-pairing twists, discriminant coupling and the §0.3 outputs are absent.
- **Layer 1** has §1.2 and the function-field content of §1.3: the cover's degree, branching, genus, connectedness, dihedral automorphisms and quotient maps. Missing are §1.1 (`switchParameterOpen`, `markedTwistFamily`, `parameter_open_nonempty`) and the smooth proper family over U.
- **Layer 3** has only the cyclic Laplacian and its API. The slit marking, the integral regular module, the adjacent vanishing cycles and `common_basis_monodromy` are absent.
- **Layer 5** has [K(μₙ) CM](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMField/Extension.html#NumberField.IsCMField.of_isCyclotomicExtension) and abelian over ℚ by general results. Missing are ζ₅ ∉ F, Serre's theorem and the lifting interface.
- **Layer 7** has the matrix half of §7.1, including the block word's character evaluation, and the group-theoretic half of §7.2. Their geometric and Galois realizations and the simultaneous specialization are missing.

Layers 2, 4, 6 and 8 are untouched.

## The frontier

- **The Layer 1 family.** Define the parameter open and the marked twist family, and prove that the open is nonempty. Then spread the covers and their quotient maps to a smooth proper family over it; Layer 2 waits on this.
- **`common_basis_monodromy`.** The matrix side is done; what remains is showing that the covers' two monodromies have the cyclic-Laplacian block form in one integral basis. That needs the slit marking, the integral regular module, the adjacent vanishing cycles, Layer 2's node charts and a Picard–Lefschetz supplier.
- **`cyclotomic_switch_field`.** F = K(μ₃ₚ) is abelian and CM. What remains is ζ₅ ∉ F, from ramification index at most two at five.
- **`original_endpoint_generic`.** The counting is done. What remains is applying it to the images of E[p] and its conjugates and realizing the good class by a split rational prime, which needs Serre's theorem and Chebotarev.
- **Serre's large residual image theorem** (`nonCM_elliptic_large_residual_primes`). Stated in `Suggested.lean`, with nothing for it in the tree; it fixes the auxiliary prime p > 100.
