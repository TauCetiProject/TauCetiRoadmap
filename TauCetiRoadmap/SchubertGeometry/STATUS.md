<!--tauceti-status:v1 {"roadmap":"SchubertGeometry","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Par_t(G) and root cells (S1.0, S1.2); S1.1's tautological sequences, smoothness, annihilators; S1.3 root-cell comparison; S1.5 radical, dimension","state":"partial"},{"id":"Layer 2","remaining":"cranks and word schemes; needs S1.0's flag carrier","state":"untouched"},{"id":"Layer 3","remaining":"associated lines L(lambda), sections, and the geometric reading of the supplied Demazure operators","state":"untouched"},{"id":"Layer 4","remaining":"S4.4's isomorphism and crystal tensor-component theorems and the nabla(lambda) and L(lambda) comparisons; S4.6-7","state":"partial"},{"id":"Layer 5","remaining":"Frobenius trace and compatible splitting on the flag's root charts; everything from S5.3 on","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"59584a1990b1a8fea6c93045af644a6a9cfd4c0e54627fda0d63dcce65637524","roadmap":"SchubertGeometry","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: SchubertGeometry

This file documents the status of the SchubertGeometry roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Littelmann's path model is built through the crystal B(λ), its chain simplices, its character and decomposition formulas, and the identity char B(λ) = D_{w₀}(e^λ). S4.4's crystal isomorphism and tensor-component theorems, and its comparisons with ∇(λ) and L(λ), are still open. Relative flag bundles now exist over any base, with arbitrary base change, properness and a global product decomposition of refinements. There are also type-A Schubert cells, the Levi decomposition of isotropic parabolics and ring-level Frobenius splittings. There are no root cells, word schemes, line bundles L(λ), standard monomials, Chevalley divisors or flag K-rings.

### Named results

- **Littelmann's path-model theorem**: for dominant λ the Lakshmibai–Seshadri paths form a [connected](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LSPath/Crystal/Normal.html#TauCeti.LSPath.connected_crystal_graph) normal crystal B(λ). In any faithful realization it is [strictly isomorphic](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LSPath/Crystal/Normal.html#TauCeti.LSPath.toPLPathComponentIso) to the component of the straight path in the crystal of integral paths.
- **Littelmann's character formula**: [Δ·char B(λ) = J(e^λ)](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LSPath/Crystal/Character.html#TauCeti.LSPath.weylDenominator_mul_formalCharacter_crystal), in the group ring of the character lattice, with no ρ-shift.
- **The longest Demazure character**: [char B(λ) = D_{w₀}(e^λ)](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LSPath/Crystal/Demazure.html#TauCeti.LSPath.formalCharacter_crystal_eq_prod_map_demazureOperator_single) for any reduced word of w₀, so the weight multiplicities of D_{w₀}(e^λ) count LS paths.
- **Littelmann's decomposition formula**: char B(λ)·char B(μ) is the sum of char B(λ+η(1)) over the paths η in B(μ) with λ+η dominant. It is proved [on realized endpoints](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LSPath/Crystal/Decomposition.html#TauCeti.LSPath.finsum_mul_finsum_eq_finsum_finsum_of_minHeight), not as a crystal isomorphism.
- **Refinement as a product of gap flag bundles**: for a quasi-coherent sheaf on any scheme, the flag bundle is [the fibre product, over the retained flag bundle, of the flag bundles filling each gap](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Schubert/FlagRefinement/ChartProduct.html#AlgebraicGeometry.Scheme.Modules.flagBundleRefinementFanIsLimit). Locally, each gap U ≤ V is classified by [flags in V/U](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Schubert/FlagRefinement/Intrinsic.html#TauCeti.AlgebraicGeometry.FlagRefinement.Gap.intrinsicFamilyEquiv).

### Notable definitions and infrastructure

- The [flag bundle](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Schubert/RelativeFlag/Basic.html#AlgebraicGeometry.Scheme.Modules.flagBundle) of a quasi-coherent module over any scheme is glued from affine flag schemes. It is a [closed subscheme of the product of relative Grassmannians](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Schubert/RelativeFlag/Product.html#AlgebraicGeometry.Scheme.Modules.isClosedImmersion_flagBundleToGrassmannianProduct) and [commutes with arbitrary base change](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Schubert/RelativeFlag/BaseChange.html#AlgebraicGeometry.Scheme.Hom.isPullback_pullbackFlagBundleHom). Its sections are the [compatible flags on affine opens](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Schubert/RelativeFlag/CompatibleFlags.html#AlgebraicGeometry.Scheme.Modules.flagBundleSectionEquiv), and for a finite-type sheaf it is [proper](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Schubert/RelativeFlag/Proper.html#AlgebraicGeometry.Scheme.Modules.isProper_flagBundleToBase).
- The [Levi decomposition of the isotropic parabolic](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SymplecticGroup/IsotropicParabolic/Levi.html#TauCeti.IsotropicParabolic.leviDecompositionMulEquiv) writes the units of the stabilizer of an isotropic subspace as a semidirect product of the unipotent kernel and GL × Sp(J₀).
- The [split-pushforward vanishing criterion](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/SplitVanishing.html#TauCeti.AlgebraicGeometry.InvertibleSheaf.subsingleton_cohomology_of_split_pushforward_of_isAmple) transfers cohomology vanishing along a morphism whose pushforward splits off the structure sheaf. It has the shape S5.5's splitting-to-vanishing argument will use.

### Roadmap coverage

**Layer 4 is partial.** S4.1–4.3 and S4.5 are done. S4.4 has the character formula, char B(λ) = D_{w₀}(e^λ), the decomposition formula in endpoint form and the highest elements of B(λ)⊗B(μ). It lacks Littelmann's isomorphism theorem, the crystal-level tensor-component theorem, and the comparisons with ∇(λ) and L(λ). S4.6–7 are untouched.

**Layer 1 is partial.**

- S1.1 has the glued flag bundle with its incidence embedding, arbitrary base change, sections, properness, forgetful maps, a splitting square, interval bundles and the product decomposition of refinements. It lacks tautological exact sequences, annihilator and determinant pullbacks, smoothness, the identification of each gap factor with the flag bundle of its interval bundle, and the comparison over ℂ.
- S1.3 has type-A cells over any ring, not yet identified with root cells.
- S1.5 has the Levi decomposition on matrix points. It lacks the unipotent-radical identification, base change of the block maps and the dimension formula.
- S1.0 and S1.2 are missing.

**Layer 5 is partial.** It has ring-level Frobenius splittings and the abstract split-pushforward vanishing criterion, but no splitting on flag varieties.

**Layers 2, 3 and 6–9 are untouched.**

## The frontier

- **Isomorphism and tensor-component theorems (S4.4)**: prove that the component of any dominant path ending at λ is B(λ), and that B(λ)⊗B(μ) is the direct sum of the B(λ+η(1)). The similarity morphisms, the highest elements of the tensor product and the categorical coproduct are in place.
- **Comparison with L(λ) (S4.4)**: carry Δ·char B(λ) = J(e^λ) to a Cartan subalgebra and match it with the native [Weyl character formula](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/HighestWeight/Weyl/Character.html#TauCeti.formalCharacter_mul_weylDenominator_eq_weylNumerator). The comparison with ∇(λ) needs ReductiveGroups' rational representations.
- **Finishing relative flags (S1.1)**: identify each gap factor with the flag bundle of its [interval bundle](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Schubert/FlagRefinement/IntervalSheaf.html#AlgebraicGeometry.Scheme.Modules.flagIntervalBundle). Then prove smoothness, the tautological exact sequences and the annihilator flags in E*.
- **Finishing the symplectic parabolic (S1.5)**: identify the kernel as the unipotent radical, carry the block maps through base change, and prove the dimension r(2m−r) − r(r−1)/2.
- **Root cells and Par_t(G) (S1.0, S1.2)**: these need ReductiveGroups Layers 7–9. They block S1.3's root-cell comparison, word schemes, line bundles and splitting on G/P−.
