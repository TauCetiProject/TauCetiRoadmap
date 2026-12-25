<!--tauceti-status:v1 {"roadmap":"SchubertGeometry","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6","ts":"2026-12-25T02:19:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Par_t(G) and root cells (S1.0, S1.2); S1.1 smoothness, tautological sequences, annihilator flags, comparison over C; S1.3 root-cell comparison; S1.4; S1.5 radical, dimension","state":"partial"},{"id":"Layer 2","remaining":"cranks and word schemes; needs S1.0's flag carrier","state":"untouched"},{"id":"Layer 3","remaining":"associated lines L(lambda), sections, and the geometric reading of the supplied Demazure operators","state":"untouched"},{"id":"Layer 4","remaining":"S4.4's isomorphism and crystal tensor-component theorems and the nabla(lambda) and L(lambda) comparisons; S4.6-7","state":"partial"},{"id":"Layer 5","remaining":"Frobenius trace and compatible splitting on the flag's root charts; everything from S5.3 on","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"59584a1990b1a8fea6c93045af644a6a9cfd4c0e54627fda0d63dcce65637524","roadmap":"SchubertGeometry","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6"}-->
# Status: SchubertGeometry

This file documents the status of the SchubertGeometry roadmap up until `5d07c80` (2026-12-25T02:19:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Littelmann's path model is built through the crystal B(λ), with its chain simplices, its character and decomposition formulas, and the identity char B(λ) = D_{w₀}(e^λ). Still open in S4.4 are the crystal isomorphism and tensor-component theorems, and the comparisons with ∇(λ) and L(λ). Relative flag bundles exist over any base, and refinement is a product of flag bundles of the successive quotients. There are no root cells, word schemes, line bundles L(λ), standard monomials, Chevalley divisors or flag K-rings.

### Named results

- **Littelmann's path-model theorem** — for dominant λ the Lakshmibai–Seshadri paths form a [connected](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LSPath/Crystal/Normal.html#TauCeti.LSPath.connected_crystal_graph) normal crystal B(λ). In any faithful realization it is [strictly isomorphic](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LSPath/Crystal/Normal.html#TauCeti.LSPath.toPLPathComponentIso) to the component of the straight path in the crystal of integral paths.
- **Littelmann's character formula** — [Δ·char B(λ) = J(e^λ)](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LSPath/Crystal/Character.html#TauCeti.LSPath.weylDenominator_mul_formalCharacter_crystal), in the group ring of the character lattice, with no ρ-shift.
- **The longest Demazure character** — [char B(λ) = D_{w₀}(e^λ)](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LSPath/Crystal/Demazure.html#TauCeti.LSPath.formalCharacter_crystal_eq_prod_map_demazureOperator_single) for any reduced word of w₀, so LS paths count the weight multiplicities of D_{w₀}(e^λ).
- **Littelmann's decomposition formula** — char B(λ)·char B(μ) is the sum of char B(λ+η(1)) over the paths η in B(μ) for which λ+η stays dominant. It is proved [on realized endpoints](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LSPath/Crystal/Decomposition.html#TauCeti.LSPath.finsum_mul_finsum_eq_finsum_finsum_of_minHeight), not as a crystal isomorphism.
- **Refinement is a flag bundle of the successive quotients** — for a finite locally free sheaf, the morphism forgetting some steps of a flag is [the product, over the retained flag bundle, of the flag bundles of the successive quotients](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Schubert/FlagRefinement/Product.html#TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.flagBundleForgetIsoPi). For complete flags the fibres are [products of complete flag bundles](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Schubert/FlagRefinement/Complete.html#TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.completeFlagBundleForgetIsoPi).

### Notable definitions and infrastructure

- The [flag bundle](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Schubert/RelativeFlag/Basic.html#AlgebraicGeometry.Scheme.Modules.flagBundle) of a quasi-coherent module over any scheme is glued from affine flag schemes. It is a [closed subscheme of the product of relative Grassmannians](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Schubert/RelativeFlag/Product.html#AlgebraicGeometry.Scheme.Modules.isClosedImmersion_flagBundleToGrassmannianProduct) and [commutes with arbitrary base change](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Schubert/RelativeFlag/BaseChange.html#AlgebraicGeometry.Scheme.Hom.isPullback_pullbackFlagBundleHom). For a finite-type sheaf it is [proper](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Schubert/RelativeFlag/Proper.html#AlgebraicGeometry.Scheme.Modules.isProper_flagBundleToBase). Forgetting one step gives [a relative Grassmannian of a successive quotient](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Schubert/FlagRefinement/SingleStep.html#TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.flagBundleForgetStepIso).
- The [Levi decomposition of the isotropic parabolic](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SymplecticGroup/IsotropicParabolic/Levi.html#TauCeti.IsotropicParabolic.leviDecompositionMulEquiv) writes the units of the stabilizer of an isotropic subspace as a semidirect product of the unipotent kernel and GL × Sp(J₀).
- The [split-pushforward vanishing criterion](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/SplitVanishing.html#TauCeti.AlgebraicGeometry.InvertibleSheaf.subsingleton_cohomology_of_split_pushforward_of_isAmple) transfers cohomology vanishing along a morphism whose pushforward splits off the structure sheaf. S5.5's splitting-to-vanishing argument has this shape.

### Roadmap coverage

**Layer 4 is partial.** S4.1–4.3 and S4.5 are done. S4.4 has the character formula, char B(λ) = D_{w₀}(e^λ), the decomposition formula in endpoint form and the highest elements of B(λ)⊗B(μ). It still lacks Littelmann's isomorphism theorem, the crystal-level tensor-component theorem, and the comparisons with ∇(λ) and L(λ). S4.6–7 are untouched.

**Layer 1 is partial.**

- S1.1 has the glued flag bundle with its incidence embedding, the empty and single-rank comparisons, base change, properness, forgetful maps and refinement as a flag bundle of successive quotients. It lacks smoothness, the tautological exact sequences, tensor and determinant pullbacks, annihilator flags in E*, and the comparison over ℂ.
- S1.3 has type-A cells over any ring, not yet identified with root cells. S1.4 has only the Grassmannian's Schubert rank loci relative to a basis flag.
- S1.5 has the Levi decomposition on matrix points. It lacks the unipotent-radical identification, base change of the block maps and the dimension formula.
- S1.0 and S1.2 are missing.

**Layer 5 is partial.** It has ring-level Frobenius splittings and the abstract split-pushforward vanishing criterion, but no splitting on flag varieties.

**Layers 2, 3 and 6–9 are untouched.**

## The frontier

- **Smoothness of flag bundles (S1.1)** — forgetting one step is a relative Grassmannian, and [Grassmannians of vector bundles are smooth](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Grassmannian/Relative/Smooth.html#TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.smooth_grassmannianToBase). Smoothness should follow by induction on the steps, but is not yet stated. The tautological exact sequences and the annihilator flags in E* remain after it.
- **Isomorphism and tensor-component theorems (S4.4)** — prove that the component of any dominant path ending at λ is B(λ), and that B(λ)⊗B(μ) is the direct sum of the B(λ+η(1)). The highest elements of the tensor product are already in place.
- **Comparison with L(λ) (S4.4)** — carry Δ·char B(λ) = J(e^λ) to a Cartan subalgebra and match it with the native [Weyl character formula](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/HighestWeight/Weyl/Character.html#TauCeti.formalCharacter_mul_weylDenominator_eq_weylNumerator). The comparison with ∇(λ) needs ReductiveGroups' rational representations.
- **Finishing the symplectic parabolic (S1.5)** — identify the kernel as the unipotent radical, carry the block maps through base change, and prove the dimension r(2m−r) − r(r−1)/2.
- **Root cells and Par_t(G) (S1.0, S1.2)** — these need ReductiveGroups Layers 7–9. They block S1.3's root-cell comparison, the word schemes, the line bundles and splitting on G/P−.
