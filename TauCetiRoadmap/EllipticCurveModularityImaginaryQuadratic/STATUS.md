<!--tauceti-status:v1 {"roadmap":"EllipticCurveModularityImaginaryQuadratic","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"CN/AKT lifting inputs, fixed-pairing twists, discriminant coupling, solvable preparation, the elliptic seed and switching outputs","state":"partial"},{"id":"Layer 1","remaining":"the parameter open and marked twist family (1.1), and the smooth proper relative cover family over U","state":"partial"},{"id":"Layer 2","remaining":"boundary_regular_model, compactTypeModel, compact_type_jacobian and nodalModel; only the exceptional function's rational identities exist","state":"partial"},{"id":"Layer 3","remaining":"slit_marking, integral_regular_module(_etale), vanishing_cycles_adjacent and the geometric common_basis_monodromy","state":"partial"},{"id":"Layer 4","remaining":"characterSystem, character_order_quotient, auxiliaryEllipticCurve, realization of the lattices on étale H¹, prime_switch_congruences","state":"partial"},{"id":"Layer 5","remaining":"zeta5 not in K(mu_3p), Serre's large-image theorem, unrestricted lifting and switch_lifting_hypotheses","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"geometric identification of the switch words, Galois side of original_endpoint_generic, simultaneous specialization","state":"partial"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"88a025ce5908de4abfb1739b908c44467d77d434f023d411265952da7e689740","roadmap":"EllipticCurveModularityImaginaryQuadratic","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: EllipticCurveModularityImaginaryQuadratic

This file documents the status of the EllipticCurveModularityImaginaryQuadratic roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The summit, modularity of every elliptic curve over an imaginary quadratic field, is far off. What exists is the algebra around the geometry: the CM discriminant descent, Layer 1's covers over one curve's function field, and the algebraic halves of Layers 2, 3, 4 and 7. No family over the parameter open, degenerate model or integral homology exists yet. Serre's theorem, the lifting inputs and Layers 6 and 8 have not begun.

### Named results

- **Discriminant descent for CM fields.** For a CM field K, a ∈ Kˣ and n ≠ 0, a becomes a totally real element times an n-th power in the splitting field of Xⁿ − a/ā (AKT Corollary 9.4; [`exists_mem_maximalRealSubfield_algebraMap_div_eq_pow`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMField/RadicalExtension.html#NumberField.IsCMField.exists_mem_maximalRealSubfield_algebraMap_div_eq_pow)).
- **Genus of the cyclic cover.** If S = n·R avoids −S, R and −R, and m is invertible and divides n, adjoining an m-th root of the normalized cover function gives a geometrically connected extension of degree m and genus m, totally ramified exactly above ±S ([`genus_eq_of_pow_eq_coverFunction`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/ModularityImaginaryQuadratic/Cover/Genus.html#WeierstrassCurve.Affine.genus_eq_of_pow_eq_coverFunction)).
- **The two multitwists in cyclic-Laplacian block form.** In a symplectic basis, the multitwists along the adjacent differences of each half have matrices [[1, cL], [0, 1]] and [[1, 0], [−dL, 1]], the shape of §3.3's monodromies ([`toMatrix_multitwist_apply_sub_apply_add_one_inl_mul_inr_pow`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Isometry/Transvection/CyclicLaplacian.html#LinearMap.BilinForm.toMatrix_multitwist_apply_sub_apply_add_one_inl_mul_inr_pow)).
- **A factor of p-power order disappears modulo p.** If ψ has p-power order, the θψ- and θ-coinvariants become isomorphic representations modulo p. This drives the congruences of §4.4 ([`charCoinvariantsResidualEquivOfPowEqOne`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LinearCharacter/Coinvariants.html#Representation.charCoinvariantsResidualEquivOfPowEqOne)).
- **A common regular element for several SL₂ quotients.** Given finitely many surjections Γ → SL₂(𝔽_q), with no independence assumed, some element of Γ has images that all have distinct eigenvalues ([`exists_forall_separable_charpoly_of_surjective`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SpecialLinearGroup/TraceCount.html#TauCeti.exists_forall_separable_charpoly_of_surjective)).

### Notable definitions and infrastructure

- **The normalized cover function** has divisor (S) − (−S) − n(R) + n(−R) and value one at the origin. Uniqueness, inversion under negation and field-change compatibility let one choice serve the whole tower of covers ([`coverFunction`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/ModularityImaginaryQuadratic/Cover/Function.html#WeierstrassCurve.Affine.coverFunction)).
- **The θ-coinvariants** M ⊗_{R[A],θ} O replace eigenspaces where the group order is not invertible. They keep rank and compare residually for characters with equal reductions. Once Layer 3 supplies its lattice, they are the `characterLattice` of §4.3 ([`CharCoinvariants`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LinearCharacter/Coinvariants.html#Representation.CharCoinvariants)).
- **The cyclic Laplacian** is the circulant matrix of 2 − u − u⁻¹ on ℤ[ℤ/m]. Its character eigenvectors turn the block words into the [switch monodromy word](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/SwitchMonodromy.html#TauCeti.switchMonodromyWord), which links §3.3 to §7.1 ([`cyclicLaplacian`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/CyclicLaplacian.html#TauCeti.cyclicLaplacian)).

### Roadmap coverage

Seven layers are partial.

- **Layer 0** has `cm_discriminant_descent` and the algebraic core of the cyclotomic branch of `cm_lifting_preparation_dichotomy`. Under the trace identity, [decomposed-generic witnesses are 1 mod p](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/Genericity/TraceIdentity.html#MonoidHom.IsDecomposedGenericPrime.modEq_one_of_trace_sq_eq). The CN and AKT lifting inputs, fixed-pairing twists, discriminant coupling and the §0.3 outputs are absent.
- **Layer 1** has the formal [`coverDivisor`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/ModularityImaginaryQuadratic/Cover/Divisor.html#TauCeti.AlgebraicGeometry.WeilDivisor.coverDivisor) and the function-field content of §§1.2–1.3: covers, dihedral symmetry, quotient maps and [reflection twists](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/ModularityImaginaryQuadratic/Cover/ReflectionTwist.html#WeierstrassCurve.Affine.coverReflectionTwist) of genus m. §1.1 and the smooth proper family over U are missing.
- **Layer 2** has the rational identities of the exceptional function in §2.2. `boundary_regular_model`, `compactTypeModel`, `compact_type_jacobian` and `nodalModel` are absent.
- **Layer 3** has the cyclic Laplacian and the multitwist block form. The slit marking, `integral_regular_module(_etale)`, `vanishing_cycles_adjacent` and the geometric `common_basis_monodromy` are absent.
- **Layer 4** has the tensor-quotient lattices and their residual comparisons in the abstract. The character systems, the quotient realizations, the auxiliary elliptic curve and `prime_switch_congruences` are absent.
- **Layer 5** has K(μₙ) CM and abelian over ℚ. Missing are ζ₅ ∉ F, Serre's large-image theorem and the lifting interface.
- **Layer 7** has the matrix half of §7.1 and the group-theoretic half of §7.2. Their geometric and Galois realizations and the simultaneous specialization are missing.

Layers 6 and 8 are untouched.

## The frontier

- **`integral_regular_module`.** The integral H¹ of the cover as a free rank-two module over ℤ[μ_m], with its étale version for every ℓ. Both Layer 3's monodromy matrices and Layer 4's lattices wait on it; it needs the slit marking first.
- **The Layer 1 family.** Define the parameter open and marked twist family, prove nonemptiness, and spread the covers over it. Layer 2's regular models wait on this.
- **`common_basis_monodromy`.** The matrix shape is proved. What remains is `vanishing_cycles_adjacent`, which identifies the adjacent differences with the vanishing cycles, plus a Picard–Lefschetz supplier and Layer 2's node charts.
- **`cyclotomic_switch_field`.** F = K(μ₃ₚ) is abelian and CM; what remains is ζ₅ ∉ F, from ramification index at most two at five.
- **Serre's large residual image theorem** (`nonCM_elliptic_large_residual_primes`). Stated in `Suggested.lean`, with nothing in the tree; it fixes p > 100, and with Chebotarev it lets `original_endpoint_generic` use the counting already done.
