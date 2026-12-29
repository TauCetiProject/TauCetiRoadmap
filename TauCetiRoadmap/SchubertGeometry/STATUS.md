<!--tauceti-status:v1 {"roadmap":"SchubertGeometry","to_sha":"70bbc0d8454159067760de92e60a35c90023abea","ts":"2026-12-26T06:26:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"S1.0 Par_t(G), S1.2 root cells; S1.1 smoothness, determinant pullbacks, annihilator flags, C-comparison; S1.5 radical, dimension; S1.6 beyond one affine step","state":"partial"},{"id":"Layer 2","remaining":"cranks and word schemes; needs S1.0's flag carrier","state":"untouched"},{"id":"Layer 3","remaining":"associated lines L(lambda), sections, and the geometric reading of the supplied Demazure operators","state":"untouched"},{"id":"Layer 4","remaining":"S4.4's isomorphism and crystal tensor-component theorems and the nabla(lambda) and L(lambda) comparisons; S4.6-7","state":"partial"},{"id":"Layer 5","remaining":"Frobenius trace and compatible splitting on the flag's root charts; everything from S5.3 on","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"62580b434c1c44850faaf20a1d733e0a49ae0efd32b6ca9c2a2f31f8e92966ed","roadmap":"SchubertGeometry","to_sha":"70bbc0d8454159067760de92e60a35c90023abea"}-->
# Status: SchubertGeometry

This file documents the status of the SchubertGeometry roadmap up until `70bbc0d` (2026-12-26T06:26:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Littelmann's path model is built through the crystal B(λ), with its character and decomposition formulas and the identity char B(λ) = D_{w₀}(e^λ). Relative flag bundles exist over any base, cut out by incidence equations, with refinement as a product of flag bundles of the successive quotients. Root cells, word schemes, line bundles L(λ), standard monomials, Chevalley divisors and flag K-rings have not begun.

### Named results

- **Littelmann's path-model theorem**: for dominant λ the Lakshmibai–Seshadri paths form a [connected](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LSPath/Crystal/Normal.html#TauCeti.LSPath.connected_crystal_graph) normal crystal B(λ). In any faithful realization it is [strictly isomorphic](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LSPath/Crystal/Normal.html#TauCeti.LSPath.toPLPathComponentIso) to the component of the straight path in the crystal of integral paths.
- **Littelmann's character formula**: [Δ·char B(λ) = J(e^λ)](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LSPath/Crystal/Character.html#TauCeti.LSPath.weylDenominator_mul_formalCharacter_crystal) holds in the group ring of the character lattice, with no ρ-shift.
- **The longest Demazure character**: [char B(λ) = D_{w₀}(e^λ)](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LSPath/Crystal/Demazure.html#TauCeti.LSPath.formalCharacter_crystal_eq_prod_map_demazureOperator_single) for any reduced word of w₀, so LS paths count the weight multiplicities of D_{w₀}(e^λ).
- **Littelmann's decomposition formula**: char B(λ)·char B(μ) is the sum of char B(λ+η(1)) over the paths η in B(μ) for which λ+η stays dominant. It is proved [on realized endpoints](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LSPath/Crystal/Decomposition.html#TauCeti.LSPath.finsum_mul_finsum_eq_finsum_finsum_of_minHeight), not as a crystal isomorphism.
- **Refinement is a flag bundle of the successive quotients**: for a finite locally free sheaf, forgetting some steps of a flag is [the product, over the retained flag bundle, of the flag bundles of the successive quotients](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Schubert/FlagRefinement/Product.html#TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.flagBundleForgetIsoPi). For complete flags the fibres are [products of complete flag bundles](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Schubert/FlagRefinement/Complete.html#TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.completeFlagBundleForgetIsoPi).

### Notable definitions and infrastructure

- The [flag bundle](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Schubert/RelativeFlag/Basic.html#AlgebraicGeometry.Scheme.Modules.flagBundle) of a quasi-coherent module over any scheme is glued from affine flag schemes. It is a [closed subscheme of the product of relative Grassmannians](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Schubert/RelativeFlag/Product.html#AlgebraicGeometry.Scheme.Modules.isClosedImmersion_flagBundleToGrassmannianProduct), and [the morphisms into it are those killing the universal incidence maps](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Schubert/RelativeFlag/Incidence.html#AlgebraicGeometry.Scheme.Hom.existsUnique_comp_flagBundleToGrassmannianProduct_eq_iff). Its gaps carry [short exact sequences](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Schubert/FlagRefinement/BundleGaps.html#TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.shortExact_flagGapShortComplex), which are stable under pullback.
- [Parabolic subgroups over a ring](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Parabolic/Over.html#TauCeti.HopfIdeal.IsParabolicOver) are smooth closed subgroups with parabolic geometric fibres. This is the fibrewise notion that a scheme Par_t(G) would parametrize.
- The [split-pushforward vanishing criterion](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/SplitVanishing.html#TauCeti.AlgebraicGeometry.InvertibleSheaf.subsingleton_cohomology_of_split_pushforward_of_isAmple) transfers cohomology vanishing along a morphism whose pushforward splits off the structure sheaf. S5.5's splitting-to-vanishing argument has this shape.

### Roadmap coverage

**Layer 4 is partial.** S4.1–4.3 and S4.5 are done. S4.4 has the character formula, char B(λ) = D_{w₀}(e^λ), the decomposition formula in endpoint form and the highest elements of B(λ)⊗B(μ). It still lacks Littelmann's isomorphism theorem, the crystal-level tensor-component theorem, and the comparisons with ∇(λ) and L(λ). S4.6–7 are untouched.

**Layer 1 is partial.**

- S1.1 has the glued flag bundle with its incidence equations on points, base change, properness, and projectivity over affine opens. It also has forgetful maps, refinement and the gap exact sequences in family form. It lacks smoothness, tensor, exterior and determinant pullbacks, annihilator flags in E*, the matrix form of the incidence equations, and the comparison over ℂ.
- S1.3 has type-A cells over any ring, not yet identified with root cells. S1.4 has only the Grassmannian's Schubert rank loci relative to a basis flag.
- S1.5 has the antidiagonal coordinates and the Levi decomposition on matrix points. It lacks the unipotent-radical identification, base change of the block maps and the dimension formula.
- S1.6 has only the one-step alternating case over an affine base, and [smoothness of the Lagrangian Grassmannian](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Grassmannian/Isotropic/Smooth.html#Module.Grassmannian.smoothOfRelativeDimension_schemeIsotropicLocus_of_toMatrix_eq_J) for the standard form.
- S1.0 and S1.2 are missing.

**Layer 5 is partial.** It has ring-level Frobenius splittings and the abstract vanishing criterion, but no splitting on flag varieties.

**Layers 2, 3 and 6–9 are untouched.**

## The frontier

- **Smoothness of flag bundles (S1.1)**: forgetting one step is a relative Grassmannian, and [Grassmannians of vector bundles are smooth](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Grassmannian/Relative/Smooth.html#TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.smooth_grassmannianToBase). Smoothness should follow by induction on the steps, but it is not yet stated.
- **Isomorphism and tensor-component theorems (S4.4)**: prove that the component of any dominant path ending at λ is B(λ), and that B(λ)⊗B(μ) is the direct sum of the B(λ+η(1)).
- **Comparison with L(λ) (S4.4)**: carry Δ·char B(λ) = J(e^λ) to a Cartan subalgebra and match it with the native [Weyl character formula](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/HighestWeight/Weyl/Character.html#TauCeti.formalCharacter_mul_weylDenominator_eq_weylNumerator). The comparison with ∇(λ) needs ReductiveGroups' rational representations.
- **Finishing the symplectic parabolic (S1.5)**: identify the kernel as the unipotent radical, carry the block maps through base change, and prove the dimension r(2m−r) − r(r−1)/2.
- **Par_t(G) and root cells (S1.0, S1.2)**: parabolic subgroups over a ring now exist, but their scheme and the integral root cells need ReductiveGroups Layers 7–9. They block S1.3's root-cell comparison, the word schemes, the line bundles and splitting on G/P−.
