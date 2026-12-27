<!--tauceti-status:v1 {"roadmap":"EquivariantIntersectionTheory","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"1.1 tensor, dual, pullback and Pic^G(X); 1.2 tied to linearisations on Spec A; 1.3 exact sequences; 1.4 Pic [X/G], change of group, slices","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"0f546cf00c0536181d7a24db9fce2d1949bd189201e18a3f25e33be481c680f4","roadmap":"EquivariantIntersectionTheory","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: EquivariantIntersectionTheory

This file documents the status of the EquivariantIntersectionTheory roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0, the commutative algebra of graded rings, is done. Layer 1 is partial. Its affine content (1.2) is complete at the level of rings, including the group of linearisations of the trivial bundle. The scheme-level theory of 1.1 has its definitions and categories but not yet `Pic^G(X)`, and 1.3 and 1.4 have not begun. Layers 2 and 3 are untouched.

### Named results

- **Linearisations of the trivial bundle on a connected spectrum** — when `Spec A` is connected, the shift class group is isomorphic, as a group, to the group of `𝔾_m`-linearisations of the trivial line bundle up to isomorphism, written as grading cocycles modulo coboundaries ([`TauCeti.GradedAlgebra.shiftClassGroupEquivGradingCohomology`](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/Homogeneous/Cohomology.html#TauCeti.GradedAlgebra.shiftClassGroupEquivGradingCohomology)). Over any graded ring the shifts still embed [injectively](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/Homogeneous/Cohomology.html#TauCeti.GradedAlgebra.shiftClassToGradingCohomology_injective). This is the ring-level form of 1.2's `Pic^{𝔾_m}(Spec A) ≅ ShiftClassGroup`.
- **The classification of rank-one gradings on a connected spectrum** — every grading of the free module `A` compatible with the ring's grading is a shift `A(d)`, with `d` unique up to the degrees of homogeneous units ([`TauCeti.GradedAlgebra.existsUnique_shiftClass_of_connected`](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/Homogeneous/Generator.html#TauCeti.GradedAlgebra.existsUnique_shiftClass_of_connected)).
- **Relative Hopf modules over a graded algebra are compatible gradings** — over the `𝔾_m`-comodule algebra attached to `(A, 𝒜)`, relative Hopf module structures on an `A`-module are exactly its compatible gradings ([`TauCeti.GradedAlgebra.relativeHopfModuleEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/ComoduleAlgebra/Grading.html#TauCeti.GradedAlgebra.relativeHopfModuleEquiv)).
- **Primality of the generic depressed discriminant** — over a domain where `2 ≠ 0` and `m` is invertible, the discriminant of `Xᵐ + a₂ Xᵐ⁻² + ⋯ + aₘ` is prime ([`TauCeti.depressedDiscr_prime`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Resultant/GenericDepressed/Basic.html#TauCeti.depressedDiscr_prime)), of weight `m(m − 1)`. This is broader than the README's characteristic-`0` statement.
- **The shift class group `ℤ/12` away from the Weierstrass discriminant** — for `a, b` of weights `4, 6`, over a domain with `2 ≠ 0` and `3` invertible, the shift classes of `R[a, b]_Δ` form `ℤ/12` ([`TauCeti.shiftClassGroupAwayGradingDepressedDiscrThreeFourSixEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Resultant/GenericDepressed/Units.html#TauCeti.shiftClassGroupAwayGradingDepressedDiscrThreeFourSixEquiv)). This is the graded input to `Pic M_{1,1} = ℤ/12` in 3.2.

### Notable definitions and infrastructure

- **`G`-linearised sheaves on a scheme** ([`TauCeti.SchemeAction.LinearizedModules`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupAction/Linearization.html#TauCeti.SchemeAction.LinearizedModules)): sheaves of modules with an isomorphism between the pullbacks along the action and the projection that satisfies the cocycle condition. The [linearised invertible sheaves](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupAction/Linearization.html#TauCeti.SchemeAction.LinearizedInvertibleSheaf) are a full subcategory. This is the carrier on which `Pic^G(X)` and everything after it in Layer 1 will be built.
- **The shift class group** ([`TauCeti.ShiftClassGroup`](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/Homogeneous/Units.html#TauCeti.ShiftClassGroup)): the degree group modulo the degrees of homogeneous units. Every computation in Layer 0 is stated through it.
- **The grading of a localisation at a homogeneous element** ([`TauCeti.GradedAlgebra.awayGrading`](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/Localization/Away.html#TauCeti.GradedAlgebra.awayGrading)): this grading keeps the negative degrees. It is what makes the localised weighted rings of 0.4 and 0.5 graded.

### Roadmap coverage

Layer 0 is done: milestones 0.1–0.5 are proved with both examples, and 0.4 and 0.5 hold under weaker hypotheses than the README asks. Layer 1 is partial. In 1.1, the linearisation, the category of linearised sheaves of modules, its invertible subcategory, the trivial object and the forgetful functor to sheaves exist. The tree index has no tensor product, dual, pullback or base change of linearised sheaves, no group `Pic^G(X)`, no map to `LineBundleClass`, and no comparison with equivariant modules for a finite group. 1.2 is complete for rings, both as cocycles and as relative Hopf modules, up to the group isomorphism on a connected spectrum, but it is not yet tied to linearisations of `O` on `Spec A`. The tree index has nothing for 1.3 or 1.4. Layers 2 and 3 are untouched: the index has no equivariant Chow groups, mixed spaces or Picard groups of quotient stacks.

## The frontier

- **Completing 1.1** — tensor product, dual and pullback of linearised invertible sheaves, the group `Pic^G(X)` of isomorphism classes, and the forgetful homomorphism to `LineBundleClass`.
- **1.2 on schemes** — show that a `𝔾_m`-linearisation of `O` on `Spec A` is a grading cocycle. The existing [grading cohomology group](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/Homogeneous/Cohomology.html#TauCeti.GradedAlgebra.GradingCohomology) would then become `ker(Pic^{𝔾_m}(Spec A) → Pic(A))`, which gives `Pic^{𝔾_m}(Spec A) ≅ ShiftClassGroup` when `Spec A` is connected and `Pic(A) = 0`. This needs `Pic^G` from 1.1.
- **Picard groups of quotient stacks (1.4)** — `Pic [X/G] ≅ Pic^G(X)`, change of group and slices. This needs 1.1 and the quotient stacks and descent of SchemeAndStackFoundations.
- **Totaro's approximation (2.1)** — this opens Layer 2. Chow groups of schemes ([`TauCeti.AlgebraicGeometry.Chow.ChowGroup`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/Basic.html#TauCeti.AlgebraicGeometry.Chow.ChowGroup)) exist, but nothing exists toward mixed spaces or equivariant Chow groups.
- **`M_{1,1}` and the model case (3.1, 3.2)** — the graded side is ready, with `ℤ/e` and `ℤ/12`. The Picard computations need 1.2 on schemes and 1.4, and the Chow-theoretic cross-check needs Layer 2.
