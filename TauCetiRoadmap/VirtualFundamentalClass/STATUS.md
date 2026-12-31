<!--tauceti-status:v1 {"roadmap":"VirtualFundamentalClass","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db","ts":"2026-12-30T07:02:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"stack dimension via smooth atlases, its atlas independence, and dim [U/G] = dim U − dim G","state":"partial"},{"id":"Layer 1","remaining":"site comparisons, locally free sheaves and relative Spec over stacks, global deformation to the normal cone, stack descent of normal cones, §1.6","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"base change of [C/E], cone stacks and exactness (§4.2), derived h1/h0 and resolution independence, abelian cone stack, Props. 2.5-2.7","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"1af99576ae13b89938fce9bb7724baeacc6bac48d88160d0bdf673d92d86c0a2","roadmap":"VirtualFundamentalClass","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db"}-->
# Status: VirtualFundamentalClass

This file documents the status of the VirtualFundamentalClass roadmap up until `454fb9b` (2026-12-30T07:02:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The cone-stack lane is furthest along. The quotient `[C/E]` of a cone by a vector bundle now exists with its vertex, its `𝔸¹`-action and the Prop. 1.7 equivalence criterion. Deligne's `h¹/h⁰` is a Picard stack for two-term complexes of abelian presheaves, with its `H⁰` and `H¹` identified. Normal cones are done for immersions of schemes but not for stacks. Searches of the tree find nothing yet for stack dimension, Chow groups of Deligne–Mumford stacks, cotangent complexes on stacks, cone stacks, obstruction theories, the intrinsic normal cone or the virtual class.

### Named results

- **The equivalence criterion for cone presentations.** A map of presentations `[C/E] → [C′/E′]` over a scheme is an equivalence when the square of `E × C → C × C` over `E′ × C′ → C′ × C′` is cartesian and the action map `E′ × C → C′` is flat, surjective and locally of finite presentation. This is Behrend–Fantechi Prop. 1.7 in its cartesian-square form ([`isEquivalence_map_app_of_isPullback`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Stack/ActionQuotient.html#CategoryTheory.Over.addActionQuotient.isEquivalence_map_app_of_isPullback); the action-groupoid version is an [if and only if](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/GroupoidObject/AddAction.html#TauCeti.CategoryTheory.AddModObj.actionGroupoid.isLocalEquivalence_hom_iff)).
- **`h¹/h⁰(K)` is a strictly commutative Picard stack.** For a presheaf of two-term complexes of abelian groups, `[E¹/E⁰]` has an addition making every fibre a Picard groupoid with trivial self-braiding, and maps of complexes act additively ([`strictlyCommPicard`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/TwoTermComplex/Picard.html#TauCeti.Stack.quotientGroupoidStack.strictlyCommPicard)).
- **`h¹/h⁰(K)` is a gerbe over `H¹` banded by `H⁰`.** Its sheaf of isomorphism classes is `H¹ = coker d` ([`moduliSheafIso`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/TwoTermComplex/Cohomology/IsoClasses.html#TauCeti.Stack.quotientGroupoidStack.moduliSheafIso)). Every object's automorphisms are translations by `H⁰ = ker d` ([`banding`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/TwoTermComplex/Cohomology/Automorphism.html#TauCeti.Stack.quotientGroupoidStack.banding)).
- **Quasi-isomorphism invariance of `h¹/h⁰`.** A local quasi-isomorphism of two-term complexes induces an equivalence of stacks. This is Behrend–Fantechi Prop. 2.1 for abelian presheaves ([`IsLocalQuasiIso.isEquivalence_quotientGroupoidStackMap_app`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/TwoTermComplex/Stack.html#TauCeti.TwoTermComplex.IsLocalQuasiIso.isEquivalence_quotientGroupoidStackMap_app)).
- **The normal cone embeds in the normal sheaf.** For an immersion of schemes, `C_X Y` is a closed subscheme of `Spec_X Sym(I/I²)` ([`isClosedImmersion_normalConeToNormalSheaf`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/NormalCone/NormalSheaf.html#AlgebraicGeometry.Scheme.Hom.isClosedImmersion_normalConeToNormalSheaf)). The embedding is [an isomorphism for regular immersions](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/NormalCone/Regular/NormalBundle.html#AlgebraicGeometry.Scheme.Hom.IsRegularImmersion.isIso_normalConeToNormalSheaf).

### Notable definitions and infrastructure

- **The cone quotient `[C/E]`** ([`coneQuotient`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cone/Quotient.html#TauCeti.AlgebraicGeometry.coneQuotient)) is the fppf quotient of a cone by a linear scheme. It comes with a [vertex](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cone/Quotient.html#TauCeti.AlgebraicGeometry.coneQuotient.vertex) and an [`𝔸¹` scaling action](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cone/Quotient.html#TauCeti.AlgebraicGeometry.coneQuotient.lineAction) contracting to it. It is the local model for the cone stacks of §4.2.
- **Deligne's stack `h¹/h⁰(K)`** ([`quotientGroupoidStack`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/TwoTermComplex/Stack.html#CategoryTheory.Pseudofunctor.quotientGroupoidStack)) is the stackification of the quotient groupoids of a presheaf of complexes. It is the carrier for every later `h¹/h⁰(E∨)`.
- **Cone algebras** ([`IsConeAlgebra`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cone/Basic.html#TauCeti.AlgebraicGeometry.GradedQuasicoherentAlgebra.IsConeAlgebra)) are the roadmap's cones over a scheme, with their vertex, contraction and compatible vector-bundle actions.

### Roadmap coverage

**Layer 4 is partial.** §4.1 is done except two parts: comparing the pullback of `[C/E]` with the quotient of the pulled-back action, and identifying the quotient of a point with `B𝔾_a` (it is only shown to be a gerbe). §4.3 is done for complexes of abelian presheaves, including the zero-differential and invertible-differential checks, but it has no derived version and no independence of resolutions. §§4.2, 4.4 and 4.5 have not begun.

**Layer 1 is partial.** Graded and abelian cones and the scheme case of §1.5 are in place. On the algebra side, the extended Rees algebra has [special fibre `gr_I R`](https://taucetiproject.org/docs/TauCeti/RingTheory/ReesAlgebra/Extended.html#Ideal.extendedReesAlgebra.quotientEquivAssociatedGraded) and fibre `R` over one, but no global deformation space was found. Missing are the site comparisons, locally free sheaves and relative Spec over stacks, descent of normal cones to stacks, and §1.6.

**Layer 0 is partial.** The §0.1 carriers are in the tree: [algebraic stacks](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Stack/Algebraic.html#TauCeti.AlgebraicGeometry.IsAlgebraicStack), [Deligne–Mumford stacks](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Stack/DeligneMumford.html#TauCeti.AlgebraicGeometry.IsDeligneMumford) and fppf quotient stacks. Stack dimension (§§0.2–0.3) was not found.

**Layers 2, 3 and 5–9 are untouched.** The tree has Chow groups and a cotangent complex for schemes and rings, but nothing for Deligne–Mumford stacks. Searches for obstruction theories, the intrinsic normal cone and the virtual class found nothing.

## The frontier

- **Cone stacks and exactness (§4.2).** With `[C/E]` and its equivalence criterion in place, the next step is to define cone stacks as local quotients and prove closure under fibre products and vector-bundle quotients, locality of exactness and the rank formula for `[F₁/F₀]`.
- **Finish §4.1.** What remains is the base-change comparison for `[C/E]` and the `B𝔾_a` check. The new restriction of stacks to slices ([`isStack_overMap`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/Over.html#CategoryTheory.Pseudofunctor.isStack_overMap)) is the natural input.
- **Derived `h¹/h⁰` (rest of §4.3, §4.4).** Truncation, independence of resolutions and the abelian cone stack `h¹/h⁰((E_fl)∨)` wait on perfect complexes on stack sites from Layer 3.
- **Normal cones over stacks (§§1.1–1.5).** This needs a global deformation to the normal cone built from the affine Rees charts, then smooth descent of `C ↪ N` to stacks.
- **Stack dimension (Layer 0).** It is independent of the above, and purity of the intrinsic normal cone needs it.
