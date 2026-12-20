<!--tauceti-status:v1 {"roadmap":"SchubertGeometry","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Par_t(G) and root cells (S1.0, S1.2); S1.1's tautological sequences and refinement bundles; S1.3's root-cell comparison; S1.5's radical, base change, dimension","state":"partial"},{"id":"Layer 2","remaining":"cranks and word schemes; needs S1.0's flag carrier","state":"untouched"},{"id":"Layer 3","remaining":"associated lines L(lambda), sections, and the geometric reading of the supplied Demazure operators","state":"untouched"},{"id":"Layer 4","remaining":"S4.4's isomorphism and crystal tensor-component theorems and the nabla(lambda) and L(lambda) comparisons; S4.6-7","state":"partial"},{"id":"Layer 5","remaining":"Frobenius trace and compatible splitting on the flag's root charts; everything from S5.3 on","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"59584a1990b1a8fea6c93045af644a6a9cfd4c0e54627fda0d63dcce65637524","roadmap":"SchubertGeometry","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: SchubertGeometry

This file documents the status of the SchubertGeometry roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Littelmann's path model is built through the crystal B(λ), its chain simplices, its character and decomposition formulas, and the identity char B(λ) = D_{w₀}(e^λ). S4.4's crystal isomorphism and tensor-component theorems, and its comparisons with ∇(λ) and L(λ), are still open. The geometry is early but growing:

- relative flag bundles glued over any base, with base change, splitting squares and refinement fibres on the affine pieces;
- type-A Schubert cells;
- isotropic Grassmannians with the Levi decomposition of their stabilizers;
- ring-level Frobenius splittings.

There are no root cells, word schemes, line bundles, standard monomials, Chevalley divisors or flag K-rings.

### Named results

- **Littelmann's path-model theorem**: for dominant λ the Lakshmibai–Seshadri paths form a [connected](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LSPath/Crystal/Normal.html#TauCeti.LSPath.connected_crystal_graph) normal crystal B(λ). In any faithful realization it is [strictly isomorphic](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LSPath/Crystal/Normal.html#TauCeti.LSPath.toPLPathComponentIso) to the component of the straight path in the crystal of integral paths.
- **Littelmann's character formula**: [Δ·char B(λ) = J(e^λ)](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LSPath/Crystal/Character.html#TauCeti.LSPath.weylDenominator_mul_formalCharacter_crystal), in the group ring of the character lattice, with no ρ-shift.
- **The longest Demazure character**: [char B(λ) = D_{w₀}(e^λ)](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LSPath/Crystal/Demazure.html#TauCeti.LSPath.formalCharacter_crystal_eq_prod_map_demazureOperator_single) for any reduced word of w₀, so the weight multiplicities of D_{w₀}(e^λ) count LS paths.
- **Littelmann's decomposition formula**: char B(λ)·char B(μ) is the sum of char B(λ+η(1)) over the paths η in B(μ) with λ+η dominant. It is proved [on realized endpoints](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LSPath/Crystal/Decomposition.html#TauCeti.LSPath.finsum_mul_finsum_eq_finsum_finsum_of_minHeight), not as a crystal isomorphism.
- **Base change of flag schemes**: for a module base change along R → S, the flag scheme over Spec S [is the pullback](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Schubert/AffineFlag/BaseChange.html#IsBaseChange.isPullback_flagSchemeHom) of the one over Spec R.

### Notable definitions and infrastructure

- The [flag bundle](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Schubert/RelativeFlag/Basic.html#AlgebraicGeometry.Scheme.Modules.flagBundle) of a quasi-coherent module over any scheme is glued from the affine flag schemes of its sections. Over each affine open it [is that flag scheme](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Schubert/RelativeFlag/Basic.html#AlgebraicGeometry.Scheme.Modules.isPullback_flagBundleι), and it has [forgetful maps](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Schubert/RelativeFlag/Forget.html#AlgebraicGeometry.Scheme.Modules.flagBundleForget). The empty and single-rank cases give the base and the relative Grassmannian.
- The [Levi decomposition of the isotropic parabolic](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SymplecticGroup/IsotropicParabolic/Levi.html#TauCeti.IsotropicParabolic.leviDecompositionMulEquiv) writes the units of the stabilizer of an isotropic subspace as a semidirect product of the unipotent kernel and GL × Sp(J₀).
- The [category of normal crystals](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Crystal/Category/Basic.html#TauCeti.NormalCrystalCat) is monoidal and has coproducts, and every crystal is the coproduct of its components. The direct-sum form of the tensor-component theorem will be stated here.

### Roadmap coverage

**Layer 4 is partial.**

- S4.1–4.3 and S4.5 are done.
- S4.4 has the character formula, char B(λ) = D_{w₀}(e^λ), the decomposition formula in endpoint form and the highest elements of B(λ)⊗B(μ). It lacks Littelmann's isomorphism theorem, the crystal-level tensor-component theorem, and the comparisons with ∇(λ) and L(λ).
- S4.6–7 are untouched.

**Layer 1 is partial.**

- S1.1 has the glued flag bundle and its forgetful maps. On affine pieces it also has base change as a pullback, the splitting square over an intermediate Grassmannian, and refinement fibres on points. It lacks tautological exact sequences, annihilator and determinant pullbacks, a functor of points over a general base, the flag-bundle structure and smoothness of refinements, and the classical comparison over ℂ.
- S1.3 has type-A cells over any ring, not yet identified with root cells.
- S1.5 has the Levi decomposition on matrix points. It lacks the unipotent-radical identification, base change of the block maps and the dimension formula.
- S1.0 and S1.2 are missing.

**Layer 5 is partial**, at ring level only.

**Layers 2, 3 and 6–9 are untouched.**

## The frontier

- **Isomorphism and tensor-component theorems (S4.4)**: prove that the component of any dominant path ending at λ is B(λ), and that B(λ)⊗B(μ) is the direct sum of the B(λ+η(1)). The similarity morphisms, the highest elements of the tensor product and the categorical coproduct are in place.
- **Comparison with L(λ) (S4.4)**: carry Δ·char B(λ) = J(e^λ) to a Cartan subalgebra and match it with the native [Weyl character formula](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/HighestWeight/Weyl/Character.html#TauCeti.formalCharacter_mul_weylDenominator_eq_weylNumerator). The comparison with ∇(λ) needs ReductiveGroups' rational representations.
- **Finishing relative flags (S1.1)**: give the flag bundle its universal property over a general base and its tautological exact sequences. Globalize the refinement fibres into flag bundles of the successive quotients.
- **Finishing the symplectic parabolic (S1.5)**: identify the kernel as the unipotent radical, carry the block maps through base change, and prove the dimension r(2m−r) − r(r−1)/2.
- **Root cells and Par_t(G) (S1.0, S1.2)**: these need ReductiveGroups Layers 7–9. They block S1.3's root-cell comparison, word schemes, line bundles and splitting on G/P−.
