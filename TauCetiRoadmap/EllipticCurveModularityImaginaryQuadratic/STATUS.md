<!--tauceti-status:v1 {"roadmap":"EllipticCurveModularityImaginaryQuadratic","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"CN/AKT lifting inputs, fixed-pairing twists, discriminant coupling, solvable preparation, the elliptic seed and switching outputs","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"CM and zeta5 exclusion for K(mu_3p), Serre's large-image theorem, unrestricted lifting and switch_lifting_hypotheses","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"geometric identification of the switch words, original_endpoint_generic, simultaneous specialization","state":"partial"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"34d48e0bce4d71cb6537282e05f48d5896fe5548a39c5986c955971f3ad51d99","roadmap":"EllipticCurveModularityImaginaryQuadratic","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: EllipticCurveModularityImaginaryQuadratic

This file documents the status of the EllipticCurveModularityImaginaryQuadratic roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The summit is modularity of every elliptic curve over an imaginary quadratic field, and it is far off. Three algebraic pieces stand so far. The first is the discriminant descent for CM fields from Layer 0. The second is the matrix algebra behind the regular monodromy words of Layer 7. The third is some cyclotomic abelianness toward the Layer 5 switch field. None of the geometry has begun: the cyclic covers, the degenerations, integral homology and the congruence chain. Neither has the lifting machinery, the specialization or the final descent.

### Named results

- **Discriminant descent for CM fields** — For a CM field K, a ∈ Kˣ and n ≠ 0, a becomes a totally real element times an n-th power in the splitting field of Xⁿ − a/ā. This is AKT's Corollary 9.4 and the roadmap's `cm_discriminant_descent` ([`exists_mem_maximalRealSubfield_algebraMap_div_eq_pow`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMField/RadicalExtension.html#NumberField.IsCMField.exists_mem_maximalRealSubfield_algebraMap_div_eq_pow)).
- **Radical extensions with unit-modulus radicand stay CM** — If K is CM and u·ū = 1, the splitting field of Xⁿ − u over K is CM. Together with the [solvability of its automorphism group](https://taucetiproject.org/docs/TauCeti/FieldTheory/Kummer/Solvable.html#TauCeti.isSolvable_of_isSplittingField_X_pow_sub_C), this makes the descent field a soluble CM extension ([`of_isSplittingField_X_pow_sub_C`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMField/RadicalExtension.html#NumberField.IsCMField.of_isSplittingField_X_pow_sub_C)).
- **Regularity criterion for switch monodromy words** — The word built from two opposite unipotents with entries σc and τc has distinct eigenvalues exactly when στkc² is neither 0 nor −4. The two words §7.1 needs are proved regular: length two at a cube root of unity in characteristic 5 or above 11, and length one in characteristic three when u²⁰ ≠ 1 ([`separable_charpoly_switchMonodromyWord_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/SwitchMonodromy.html#TauCeti.separable_charpoly_switchMonodromyWord_iff), [`separable_charpoly_switchMonodromyWord_one_of_charP_three`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/SwitchMonodromy.html#TauCeti.separable_charpoly_switchMonodromyWord_one_of_charP_three)).
- **Opposite transvections fix no common line** — With a, b ≠ 0, the only subspaces of K² stable under both [[1,a],[0,1]] and [[1,0],[b,1]] are 0 and K². This is the linear-algebra core of `character_geometric_irreducibility` ([`eq_bot_or_eq_top_of_transvection_mulVec_mem`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Transvection/Invariant.html#Matrix.eq_bot_or_eq_top_of_transvection_mulVec_mem)).
- **Cyclotomic extensions of abelian extensions are abelian** — If K/k is abelian and F/K is cyclotomic, then F/k is abelian. Combined with [abelianness of quadratic extensions](https://taucetiproject.org/docs/TauCeti/FieldTheory/Galois/Abelian/Basic.html#Algebra.IsQuadraticExtension.isAbelianGalois), this shows K(μₙ) is abelian over ℚ for imaginary quadratic K ([`isAbelianGalois_of_isAbelianGalois`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Cyclotomic/Basic.html#IsCyclotomicExtension.isAbelianGalois_of_isAbelianGalois)).

### Notable definitions and infrastructure

- **The switch coefficient** c(u) = 2 − u − u⁻¹ is the value of the cyclic Laplacian at a character. Its factorization −(u − 1)²/u and its compatibility with field maps let one statement serve every coefficient prime by reduction ([`switchCoefficient`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/SwitchMonodromy.html#TauCeti.switchCoefficient)).
- **The switch monodromy word** is defined over any commutative ring and commutes with ring maps. It is the object Layer 3's common-basis monodromy must be identified with ([`switchMonodromyWord`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/SwitchMonodromy.html#TauCeti.switchMonodromyWord)).

### Roadmap coverage

Three layers are partial:

- **Layer 0** has the content of `cm_discriminant_descent` from §0.2. The rest of the layer has not started: the CN and AKT lifting inputs of §0.1, the fixed-pairing twists and discriminant coupling of §0.2, and the preparation, seed and switching outputs of §0.3.
- **Layer 5** has only general abelianness lemmas and totient degree bounds toward `cyclotomic_switch_field`. The field's CM property and ζ₅ ∉ F are not established. Neither are Serre's large-image theorem nor the lifting interface.
- **Layer 7** has the matrix half of `character_regular_word` and `character_geometric_irreducibility`. It lacks their geometric identification, `original_endpoint_generic` and the simultaneous specialization.

Layers 1, 2, 3, 4, 6 and 8 are untouched: the covers, the degenerations, the integral homology, the character systems and congruences, local reduction prescription, and the three lifts with descent.

## The frontier

- **`cyclotomic_switch_field`** — Specialize the landed abelianness results to F = K(μ₃ₚ). Then prove F is CM and that ζ₅ ∉ F, using the ramification index at five, which is at most two.
- **`character_regular_word` and `character_geometric_irreducibility`** — The algebra is done. What remains is to evaluate Layer 3's `common_basis_monodromy` at characters and to quote the landed criteria. That is blocked on Layers 1–3 and the Picard–Lefschetz supplier.
- **`discriminant_coupling`** — Prove the coupling of A and E through C. Its stated prerequisite, `mixed_fixed_pairing_twist_six`, and the fixed-pairing twists beneath it have not started.
- **Serre's large residual image theorem** (`nonCM_elliptic_large_residual_primes`) — It is stated in `Suggested.lean`, and nothing for it has landed. It fixes the auxiliary prime p > 100.
- **Layer 1 cyclic covers** — The geometric core of the route, with the parameter open, the normalized principal function and the covers of the twists, has not begun.
