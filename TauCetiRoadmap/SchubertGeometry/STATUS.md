<!--tauceti-status:v1 {"roadmap":"SchubertGeometry","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871","ts":"2026-12-06T19:17:05Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Par_t(G) and root cells (S1.0, S1.2), relative flags over a general base (S1.1), root-cell comparison (S1.3), S1.5's group structure and dimension","state":"partial"},{"id":"Layer 2","remaining":"cranks and word schemes; needs S1.0's flag carrier","state":"untouched"},{"id":"Layer 3","remaining":"associated lines L(lambda), sections, and the geometric reading of the supplied Demazure operators","state":"untouched"},{"id":"Layer 4","remaining":"S4.4's isomorphism and crystal tensor-component theorems and character comparisons; S4.6-7","state":"partial"},{"id":"Layer 5","remaining":"Frobenius trace and compatible splitting on the flag's root charts; everything from S5.3 on","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"2d25c995512c68e0a1173189c9fee692cc3c9831e5e08fb5f6ba893a2042597c","roadmap":"SchubertGeometry","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871"}-->
# Status: SchubertGeometry

This file documents the status of the SchubertGeometry roadmap up until `c1b405a` (2026-12-06T19:17:05Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Littelmann's path model is built through B(λ), its chain simplices, and now its character formula and decomposition formula. The crystal-level isomorphism and tensor-component theorems of S4.4 are still open. Geometry is early: there are flag schemes over affine bases, type-A Schubert cells, isotropic Grassmannians with their stabilizers, and ring-level Frobenius splittings. There are no root cells, word schemes, line bundles, standard monomials, Chevalley divisors or flag K-rings.

### Named results

- **Littelmann's character formula** — for dominant λ, the Weyl denominator times the character of B(λ) is the dot alternatization of e^λ, [Δ·char B(λ) = J(e^λ)](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LSPath/Crystal/Character.html#TauCeti.LSPath.weylDenominator_mul_formalCharacter_crystal). It holds in the group ring of the character lattice and is proved by cancelling non-highest elements in pairs with [dot string reflections](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Crystal/StringReflection.html#TauCeti.NormalCrystal.dotStringReflection).
- **Littelmann's decomposition formula** — char B(λ)·char B(μ) is the sum of char B(λ+η(1)) over the paths η in B(μ) for which λ+η stays dominant. It is proved [on realized endpoints](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LSPath/Crystal/Decomposition.html#TauCeti.LSPath.finsum_mul_finsum_eq_finsum_finsum_of_minHeight), not as a crystal isomorphism.
- **Littelmann's path-model theorem** — for dominant λ the Lakshmibai–Seshadri paths form a [connected](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LSPath/Crystal/Normal.html#TauCeti.LSPath.connected_crystal_graph) normal crystal B(λ). In any faithful realization it is [strictly isomorphic](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LSPath/Crystal/Normal.html#TauCeti.LSPath.toPLPathComponentIso) to the component of the straight path in the crystal of integral paths.
- **The integral break test** — a saturated a-chain between comparable ends of W/W_λ exists exactly when the denominator of a divides the interval bond gcd d_λ ([`exists_isAChain_iff_den_dvd_intervalBondGcd`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Weyl/IntervalBondGcd.html#TauCeti.exists_isAChain_iff_den_dvd_intervalBondGcd)). On a chain simplex this picks out the LS points.
- **Type-A Schubert closures** — over any ring, the Zariski closure of a Schubert cell in the Grassmannian is the determinantal Schubert rank locus ([`closure_range_schubertCellι`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Grassmannian/Schubert.html#Module.Grassmannian.closure_range_schubertCellι)).

### Notable definitions and infrastructure

- The [flag scheme](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Schubert/AffineFlag/Basic.html#TauCeti.AlgebraicGeometry.flagScheme) of a finite module over an affine base is cut out of a product of Grassmannians by incidence equations. It is proper, has base change, and is the affine case of S1.1's relative flags.
- The [category of normal crystals](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Crystal/Category/Basic.html#TauCeti.NormalCrystalCat) is monoidal under Kashiwara's tensor product and has coproducts, and [every crystal is the coproduct of its components](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Crystal/Category/Components.html#TauCeti.NormalCrystalCat.isColimitComponentCofan). The direct-sum form of the tensor-component theorem will be stated here.
- The Kashiwara–Littelmann [similarity morphism B(λ) → B(nλ)](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LSPath/Similarity.html#TauCeti.LSPath.stretchSimilarityHom) is induced by stretching paths and is automatically injective. It is the stretching device of Littelmann's isomorphism theorem.

### Roadmap coverage

Layer 4 is partial. S4.1–4.3 and S4.5 are done. S4.4 has the character formula, the decomposition formula in endpoint form and the highest elements of B(λ)⊗B(μ). It lacks the isomorphism theorem (Littelmann's Theorem 7.1), the crystal-level tensor-component theorem, and the comparisons with D_{w₀}(e^λ), ∇(λ) and L(λ). S4.6–7 are untouched. Layer 1 is partial. S1.1 has flag schemes only over affine bases. S1.3 has type-A cells over any ring, not yet identified with root cells. S1.5 has transitivity on isotropic subspaces, the Levi decomposition of their stabilizers and the nonemptiness range of the isotropic Grassmannian, but not the split group structure or the dimension formula. S1.0 and S1.2 are missing. Layer 5 is partial, at ring level only. Layers 2, 3 and 6–9 are untouched. The README counts the Coxeter combinatorics and Demazure operators as supplied input.

## The frontier

- **Isomorphism and tensor-component theorems (S4.4)** — prove that the component of any dominant path ending at λ is B(λ), and that B(λ)⊗B(μ) is the direct sum of the B(λ+η(1)). The highest elements of the tensor product, similarity morphisms and the categorical coproduct are in place.
- **Character comparisons (S4.4)** — deduce char B(λ) = D_{w₀}(e^λ) from the character formula and S3.4's longest-element formula, then compare with ∇(λ). In characteristic 0, compare with L(λ) and read off tensor multiplicities through Racah–Speiser. The ∇(λ) and L(λ) comparisons need ReductiveGroups' rational representations.
- **The symplectic parabolic as a group (S1.5)** — the split projection to GL_r × Sp_2s with its section and semidirect product, base change of the block maps, and the dimension r(2m−r) − r(r−1)/2.
- **Relative flags over any base (S1.1)** — glue the affine flag schemes, and add tautological sequences, refinement bundles and the comparison with the classical flag variety.
- **Root cells and Par_t(G) (S1.0, S1.2)** — they need ReductiveGroups Layers 7–9. They block S1.3's root-cell comparison, word schemes, line bundles and splitting on G/P−.
