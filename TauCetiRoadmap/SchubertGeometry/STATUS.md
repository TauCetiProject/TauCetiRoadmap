<!--tauceti-status:v1 {"roadmap":"SchubertGeometry","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"S1.0 Par_t(G), S1.2 root cells; S1.1 det pullbacks, global annihilator flags, C-comparison; S1.5 radical, dimension; S1.6 beyond one affine step","state":"partial"},{"id":"Layer 2","remaining":"cranks and word schemes; needs S1.0's flag carrier","state":"untouched"},{"id":"Layer 3","remaining":"associated lines L(lambda), sections, and the geometric reading of the supplied Demazure operators","state":"untouched"},{"id":"Layer 4","remaining":"S4.4's isomorphism and crystal tensor-component theorems and the nabla(lambda) and L(lambda) comparisons; S4.6-7","state":"partial"},{"id":"Layer 5","remaining":"Frobenius trace and compatible splitting on the flag's root charts; everything from S5.3 on","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"62580b434c1c44850faaf20a1d733e0a49ae0efd32b6ca9c2a2f31f8e92966ed","roadmap":"SchubertGeometry","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: SchubertGeometry

This file documents the status of the SchubertGeometry roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Littelmann's path model is built through the crystal B(λ), with its character and decomposition formulas and [char B(λ) = D_{w₀}(e^λ)](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LSPath/Crystal/Demazure.html#TauCeti.LSPath.formalCharacter_crystal_eq_prod_map_demazureOperator_single). Relative flag bundles exist over any base. They are smooth and proper, cut out by incidence equations, and refine as products of flag bundles of the successive quotients. Root cells, word schemes, line bundles L(λ), standard monomials, Chevalley divisors and flag K-rings have not begun.

### Named results

- **Littelmann's path-model theorem**: for dominant λ the Lakshmibai–Seshadri paths form a [connected](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LSPath/Crystal/Normal.html#TauCeti.LSPath.connected_crystal_graph) normal crystal B(λ). In any faithful realization, B(λ) is [strictly isomorphic](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LSPath/Crystal/Normal.html#TauCeti.LSPath.toPLPathComponentIso) to the component of the straight path in the crystal of integral paths.
- **Littelmann's character formula**: [Δ·char B(λ) = J(e^λ)](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LSPath/Crystal/Character.html#TauCeti.LSPath.weylDenominator_mul_formalCharacter_crystal) holds in the group ring of the character lattice, with no ρ-shift.
- **Littelmann's decomposition formula**: char B(λ)·char B(μ) is the sum of char B(λ+η(1)) over the paths η in B(μ) for which λ+η stays dominant. It is proved [on realized endpoints](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LSPath/Crystal/Decomposition.html#TauCeti.LSPath.finsum_mul_finsum_eq_finsum_finsum_of_minHeight), not as a crystal isomorphism.
- **Refinement is a flag bundle of the successive quotients**: for a finite locally free sheaf, forgetting some steps of a flag gives [the product, over the retained flag bundle, of the flag bundles of the successive quotients](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Schubert/FlagRefinement/Product.html#TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.flagBundleForgetIsoPi). For complete flags, the fibres are [products of complete flag bundles](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Schubert/FlagRefinement/Complete.html#TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.completeFlagBundleForgetIsoPi).
- **Smoothness of flag bundles**: for E of constant rank N, the bundle of flags of quotient ranks q₀, …, qₙ₋₁ is [smooth of relative dimension ∑ (qⱼ − qⱼ₊₁)(N − qⱼ)](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Schubert/RelativeFlag/Smooth.html#TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.smoothOfRelativeDimension_flagBundleToBase). Its forgetful maps are [smooth as well](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Schubert/RelativeFlag/Smooth.html#TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.smooth_flagBundleForget).

### Notable definitions and infrastructure

- The [flag bundle](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Schubert/RelativeFlag/Basic.html#AlgebraicGeometry.Scheme.Modules.flagBundle) of a quasi-coherent module over any scheme is glued from affine flag schemes. Inside the product of relative Grassmannians, [the morphisms into it are those killing the universal incidence maps](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Schubert/RelativeFlag/Incidence.html#AlgebraicGeometry.Scheme.Hom.existsUnique_comp_flagBundleToGrassmannianProduct_eq_iff). It carries nested [tautological quotients](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Schubert/RelativeFlag/Classified.html#AlgebraicGeometry.Scheme.Modules.flagQuotient), [exact sequences on its gaps](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Schubert/FlagRefinement/BundleGaps.html#TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.shortExact_flagGapShortComplex), and is functorial in epimorphisms of the module.
- [Parabolic subgroups over a ring](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Parabolic/Over.html#TauCeti.HopfIdeal.IsParabolicOver) are smooth closed subgroups with parabolic geometric fibres. Every set of simple roots also has a [standard coweight](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/StandardCoweight.html#RootPairing.Base.exists_isStandardCoweight).
- A homogeneous fppf quotient is [represented by a scheme once translates of an open cell cover the group](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Fppf/Quotient/Homogeneous/Scheme/Charts.html#CommHopfAlgCat.exists_fppfHomogeneousQuotient_iso_pointsSheaf_of_isOpenImmersion_of_translates), with charts that pull back to the group.

### Roadmap coverage

**Layer 4 is partial.** S4.1–4.3 and S4.5 are done. S4.4 has the character formula, char B(λ) = D_{w₀}(e^λ), the decomposition formula in endpoint form, and the highest elements of B(λ)⊗B(μ). It lacks Littelmann's isomorphism theorem, the crystal-level tensor-component theorem, and the comparisons with ∇(λ) and L(λ). S4.6–7 are untouched.

**Layer 1 is partial.**

- S1.1 has:
  - the glued flag bundle with its incidence equations, base change, properness and smoothness;
  - projectivity over affine opens;
  - forgetful maps, refinement, tautological quotients and the gap exact sequences.

  Annihilator flags exist [over an affine base](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Schubert/AffineFlag/AnnihilatorDual.html#TauCeti.AlgebraicGeometry.flagSchemeDualIso) only. S1.1 still lacks tensor, exterior and determinant pullbacks, the matrix form of the incidence equations, and the comparison over ℂ.
- S1.3 has type-A cells over any ring, not yet identified with root cells.
- S1.4 has only the Grassmannian's Schubert rank loci relative to a basis flag.
- S1.5 has the Levi decomposition on matrix points. It lacks the unipotent radical, base change of the block maps and the dimension formula.
- S1.6 has only the one-step alternating case over an affine base.
- S1.0 and S1.2 are missing.

**Layer 5 is partial.** It has ring-level Frobenius splittings and a [split-pushforward vanishing criterion](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/SplitVanishing.html#TauCeti.AlgebraicGeometry.InvertibleSheaf.subsingleton_cohomology_of_split_pushforward_of_isAmple), but no splitting on flag varieties.

**Layers 2, 3 and 6–9 are untouched.**

## The frontier

- **Annihilator flags over any base (S1.1)**: the affine duality commutes with base change. What remains is to glue it to an isomorphism between the flag bundles of E and E*.
- **Determinant pullbacks (S1.1)**: the tautological quotients now exist on the flag bundle. Their tensor, exterior and determinant pullbacks, and the matrix form of the incidence equations, are not yet stated.
- **Isomorphism and tensor-component theorems (S4.4)**: prove that the component of any dominant path ending at λ is B(λ), and that B(λ)⊗B(μ) is the direct sum of the B(λ+η(1)).
- **Comparison with L(λ) (S4.4)**: carry Δ·char B(λ) = J(e^λ) to a Cartan subalgebra and match it with the native [Weyl character formula](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/HighestWeight/Weyl/Character.html#TauCeti.formalCharacter_mul_weylDenominator_eq_weylNumerator).
- **Par_t(G) and root cells (S1.0, S1.2)**: parabolics over a ring, standard coweights and open-cell charts for homogeneous quotients now exist. The scheme of parabolics and the integral root cells still need ReductiveGroups Layers 7–9. They block S1.3's root-cell comparison, the word schemes, the line bundles and splitting on G/P−.
