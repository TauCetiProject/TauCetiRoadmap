<!--tauceti-status:v1 {"roadmap":"EquivariantIntersectionTheory","to_sha":"017645e1e702a05c75900a92601120c608b8fde3","ts":"2026-12-26T21:52:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"1.1 on schemes: tensor, dual, Pic^G(X), map to LineBundleClass; 1.2 on schemes; 1.3 exactness; 1.4 Pic [X/G], change of group, slices","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"0f546cf00c0536181d7a24db9fce2d1949bd189201e18a3f25e33be481c680f4","roadmap":"EquivariantIntersectionTheory","to_sha":"017645e1e702a05c75900a92601120c608b8fde3"}-->
# Status: EquivariantIntersectionTheory

This file documents the status of the EquivariantIntersectionTheory roadmap up until `017645e` (2026-12-26T21:52:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0, the commutative algebra of graded rings, is done. Layer 1 is partial. Its affine side is well advanced: there are linearisations of the trivial bundle as grading cohomology, and an equivariant Picard group of relative Hopf modules. The scheme-level theory has its categories of linearised sheaves but not yet `Pic^G(X)`, and 1.4 has not begun. Layers 2 and 3 are untouched.

### Named results

- **Linearisations of the trivial bundle on a connected spectrum**: when `Spec A` is connected, the shift class group is isomorphic, as a group, to the group of `𝔾_m`-linearisations of the trivial line bundle up to isomorphism, written as grading cocycles modulo coboundaries ([`TauCeti.GradedAlgebra.shiftClassGroupEquivGradingCohomology`](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/Homogeneous/Cohomology.html#TauCeti.GradedAlgebra.shiftClassGroupEquivGradingCohomology)).
- **Character classes in the equivariant Picard group**: twisting `A` by a character `χ` gives the trivial class exactly when `χ` is the weight of a unit of `A` ([`TauCeti.EquivariantPic.ofGroupLike_eq_one_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/RelativeHopfModuleCat/Picard.html#TauCeti.EquivariantPic.ofGroupLike_eq_one_iff)). For `𝔾_m` this is the Hopf-algebraic form of the shift classification.
- **Relative Hopf modules over a graded algebra are compatible gradings**: over the `𝔾_m`-comodule algebra attached to `(A, 𝒜)`, relative Hopf module structures on an `A`-module are exactly its compatible gradings ([`TauCeti.GradedAlgebra.relativeHopfModuleEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/ComoduleAlgebra/Grading.html#TauCeti.GradedAlgebra.relativeHopfModuleEquiv)).
- **Primality of the generic depressed discriminant**: over a domain where `2 ≠ 0` and `m` is invertible, the discriminant of `Xᵐ + a₂ Xᵐ⁻² + ⋯ + aₘ` is prime, of weight `m(m − 1)` ([`TauCeti.depressedDiscr_prime`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Resultant/GenericDepressed/Basic.html#TauCeti.depressedDiscr_prime)).
- **The shift class group `ℤ/12` away from the Weierstrass discriminant**: for `a, b` of weights `4, 6`, over a domain with `2 ≠ 0` and `3` invertible, the shift classes of `R[a, b]_Δ` form `ℤ/12` ([`TauCeti.shiftClassGroupAwayGradingDepressedDiscrThreeFourSixEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Resultant/GenericDepressed/Units.html#TauCeti.shiftClassGroupAwayGradingDepressedDiscrThreeFourSixEquiv)). This is the graded input to 3.2.

### Notable definitions and infrastructure

- **The equivariant Picard group of a comodule algebra** ([`TauCeti.EquivariantPic`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/RelativeHopfModuleCat/Picard.html#TauCeti.EquivariantPic)): the invertible objects of the symmetric monoidal category of relative Hopf modules, up to isomorphism. It comes with a [forgetful map to `Pic(A)`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/RelativeHopfModuleCat/Picard.html#TauCeti.EquivariantPic.toPic) and a monoidal [base change](https://taucetiproject.org/docs/TauCeti/Algebra/Category/RelativeHopfModuleCat/BaseChange.html#TauCeti.RelativeHopfModuleCat.baseChange).
- **`G`-linearised sheaves on a scheme** ([`TauCeti.SchemeAction.LinearizedModules`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupAction/Linearization.html#TauCeti.SchemeAction.LinearizedModules)): these have invertible, quasi-coherent and finite locally free subcategories, a trivial object, and [pullback along `G`-invariant morphisms](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupAction/Linearization/Pullback.html#TauCeti.SchemeAction.LinearizedInvertibleSheaf.invariantPullback) built from descent data. They are the carrier for the scheme-level `Pic^G(X)`.
- **The shift class group** ([`TauCeti.ShiftClassGroup`](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/Homogeneous/Units.html#TauCeti.ShiftClassGroup)): the degree group modulo the degrees of homogeneous units.

### Roadmap coverage

**Layer 0** is done. Milestones 0.1–0.5 are proved with both examples, and 0.4 and 0.5 hold under weaker hypotheses than the README asks.

**Layer 1** is partial:

- **1.1 on schemes.** The linearisation exists, together with its categories, the trivial object, the forgetful functors and pullback along invariant morphisms. The tree index has no tensor product or dual of linearised sheaves on a scheme, no pullback along general equivariant morphisms, no base change, no `Pic^G(X)`, no map to `LineBundleClass`, and no comparison with equivariant modules for a finite group.
- **1.1 for affine schemes.** The relative Hopf module version has tensor product, base change, the group and the forgetful map.
- **1.2.** It is complete for rings, both as cocycles and as relative Hopf modules. It is not yet tied to linearisations of `O` on `Spec A`, and the index has no identification of the equivariant Picard group for `𝔾_m` with the shift class group.
- **1.3.** Only the affine fragment above exists: the character map, its kernel, and the fact that its composite with the forgetful map is trivial. Exactness at `Pic^G` and the `H¹` sequence for finite groups are absent.
- **1.4.** Nothing exists yet.

**Layers 2 and 3** are untouched. The index has no mixed spaces or equivariant Chow groups.

## The frontier

- **Middle exactness of the affine sequence**: prove that the kernel of the [forgetful map](https://taucetiproject.org/docs/TauCeti/Algebra/Category/RelativeHopfModuleCat/Picard.html#TauCeti.EquivariantPic.toPic) is the image of the characters under suitable hypotheses (for `𝔾_m`, `Spec A` connected). Combined with the grading cohomology results, this would give `ker(Pic^{𝔾_m}(Spec A) → Pic(A)) ≅ ShiftClassGroup` in affine form.
- **Completing 1.1 on schemes**: this needs tensor product, dual and equivariant pullback of linearised invertible sheaves, the group `Pic^G(X)`, the forgetful homomorphism to `LineBundleClass`, and a comparison with the affine version.
- **Picard groups of quotient stacks (1.4)**: `Pic [X/G] ≅ Pic^G(X)`, change of group and slices. This needs 1.1.
- **Totaro's approximation (2.1)**: this would open Layer 2. [Chow groups of schemes](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/Basic.html#TauCeti.AlgebraicGeometry.Chow.ChowGroup) exist, but nothing exists toward mixed spaces.
- **`M_{1,1}` and the model case (3.1, 3.2)**: the graded side is ready, with `ℤ/e` and `ℤ/12`. The Picard computations need 1.2 on schemes and 1.4, and the Chow-theoretic cross-check needs Layer 2.
