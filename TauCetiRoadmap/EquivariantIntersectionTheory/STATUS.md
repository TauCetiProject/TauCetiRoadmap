<!--tauceti-status:v1 {"roadmap":"EquivariantIntersectionTheory","to_sha":"51781f97055ac92adb859626970950eefba37125","ts":"2026-12-13T05:56:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"1.1 linearised sheaves and Pic^G(X); scheme-level 1.2, Pic^{G_m}(Spec A) ≅ ShiftClassGroup; 1.3 exact sequences; 1.4 Pic of quotient stacks, change of group, slices","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"da80919a4f2d8e2e62be73613ead8d4389eb3ca4295176d45a84f31cafe2eb69","roadmap":"EquivariantIntersectionTheory","to_sha":"51781f97055ac92adb859626970950eefba37125"}-->
# Status: EquivariantIntersectionTheory

This file documents the status of the EquivariantIntersectionTheory roadmap up until `51781f9` (2026-12-13T05:56:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0, the commutative algebra of graded rings, is done, together with both of its worked examples. Layer 1 has the affine algebra of 1.2, in two forms: cocycles, and comodules with relative Hopf modules. Its scheme-level content has not started. Neither have Layers 2 and 3.

### Named results

- **The classification of rank-one gradings on a connected spectrum** — over a graded ring with connected prime spectrum, every grading of the free module `A` compatible with the ring's grading is a shift `A(d)`, and `d` is unique up to the degrees of homogeneous units ([`TauCeti.GradedAlgebra.existsUnique_shiftClass_of_connected`](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/Homogeneous/Generator.html#TauCeti.GradedAlgebra.existsUnique_shiftClass_of_connected)).
- **Relative Hopf modules over a graded algebra are compatible gradings** — over the comodule algebra of `𝔾_m`-type attached to a graded algebra `(A, 𝒜)`, relative Hopf module structures on an `A`-module are exactly its gradings compatible with `𝒜` ([`TauCeti.GradedAlgebra.relativeHopfModuleEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/ComoduleAlgebra/Grading.html#TauCeti.GradedAlgebra.relativeHopfModuleEquiv)). On a connected spectrum such a structure on `A` itself [has a homogeneous unit](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/ComoduleAlgebra/Grading/Connected.html#TauCeti.GradedAlgebra.exists_isUnit_coact_eq_of_connected), so it is a shift. This is the affine heart of 1.2.
- **Homogeneous units of a localised weighted polynomial ring** — after inverting a regular weighted homogeneous prime of weight `e` over any nontrivial commutative base, the homogeneous units have degrees exactly `eℤ` ([`TauCeti.homogeneousUnitDegrees_awayGrading_weightedHomogeneousSubmodule_of_prime`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/WeightedHomogeneous/HomogeneousUnits.html#TauCeti.homogeneousUnitDegrees_awayGrading_weightedHomogeneousSubmodule_of_prime)).
- **Primality of the generic depressed discriminant** — over a domain where `2 ≠ 0` and `m` is invertible, the discriminant of `Xᵐ + a₂ Xᵐ⁻² + ⋯ + aₘ` is prime ([`TauCeti.depressedDiscr_prime`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Resultant/GenericDepressed/Basic.html#TauCeti.depressedDiscr_prime)), of weight `m(m − 1)`. This is broader than the README's characteristic-`0` statement.
- **The shift class group `ℤ/12` away from the Weierstrass discriminant** — for `a, b` of weights `4, 6`, over a domain with `2 ≠ 0` and `3` invertible, the shift classes of `R[a, b]_Δ` form `ℤ/12` ([`TauCeti.shiftClassGroupAwayGradingDepressedDiscrThreeFourSixEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Resultant/GenericDepressed/Units.html#TauCeti.shiftClassGroupAwayGradingDepressedDiscrThreeFourSixEquiv)). This is the graded input to `Pic M_{1,1} = ℤ/12` in 3.2.

### Notable definitions and infrastructure

- **The shift class group** ([`TauCeti.ShiftClassGroup`](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/Homogeneous/Units.html#TauCeti.ShiftClassGroup)) is the degree group modulo the degrees of homogeneous units. 1.2 is to identify it with `Pic^{𝔾_m}(Spec A)`, and every computation in Layer 0 is stated through it.
- **The grading of a localisation at a homogeneous element** ([`TauCeti.GradedAlgebra.awayGrading`](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/Localization/Away.html#TauCeti.GradedAlgebra.awayGrading)) includes negative degrees. On the affine graded charts it agrees with the sections over basic opens, which ties Layer 0 to graded sheaves.
- **Comodules over `R[ι]` as `ι`-gradings** ([`TauCeti.Comodule.addMonoidAlgebraEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Comodule/MonoidAlgebra/Additive.html#TauCeti.Comodule.addMonoidAlgebraEquiv)), with [comodule algebras as graded algebras](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/ComoduleAlgebra/Grading.html#TauCeti.ComoduleAlgebra.addMonoidAlgebraEquiv). This translates "`𝔾_m` acts on `Spec A`" into Convention 2's grading in the Hopf-algebraic language that a scheme-level 1.1 for affine group schemes would use. The older [grading cocycles](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/Homogeneous/Cocycle.html#TauCeti.GradedAlgebra.IsGradingCocycle) give the same correspondence in `A[T, T⁻¹]`.

### Roadmap coverage

Layer 0 is done. Milestones 0.1–0.5 are proved, along with both examples, and 0.4 and 0.5 hold under weaker hypotheses than the README asks. Layer 1 is partial. In 1.2, the identification of linearisations of `O` on `Spec A` with compatible gradings is proved at the level of rings, both as cocycles and as relative Hopf modules, and so is the connected case. The tree index has nothing for 1.1 (linearised invertible sheaves, `Pic^G(X)`), the `Pic^{𝔾_m}(Spec A) ≅ ShiftClassGroup` statement of 1.2, 1.3 or 1.4. Layers 2 (equivariant Chow groups) and 3 (computations) are untouched: the tree index has no equivariant Chow groups, mixed spaces or Picard groups of quotient stacks.

## The frontier

- **Linearised invertible sheaves (1.1)** — the groupoid of `G`-linearised invertible sheaves and `Pic^G(X)` for a flat group scheme of finite presentation, with tensor, dual, pullback and the forgetful map. It rests on the actions and line-bundle classes of SchemeAndStackFoundations, and everything later in Layers 1–3 waits on it.
- **`𝔾_m` on an affine scheme (1.2)** — the ring-level dictionary is complete in two forms. What remains is to match relative Hopf modules over `A` with linearisations of `O` on `Spec A` once 1.1 exists, and to conclude `Pic^{𝔾_m}(Spec A) ≅ ShiftClassGroup` when `Spec A` is connected and `Pic(A) = 0`.
- **Picard groups of quotient stacks (1.4)** — `Pic [X/G] ≅ Pic^G(X)`, change of group and slices. This needs 1.1 and the quotient stacks and descent of SchemeAndStackFoundations.
- **Totaro's approximation (2.1)** — opens Layer 2. Chow groups of schemes ([`TauCeti.AlgebraicGeometry.Chow.ChowGroup`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/Basic.html#TauCeti.AlgebraicGeometry.Chow.ChowGroup)) exist in the library, but nothing toward mixed spaces or equivariant Chow groups does.
- **`M_{1,1}` and the model case (3.1, 3.2)** — the graded side is ready: `ℤ/e` and `ℤ/12`. The Picard computations need 1.2 and 1.4, and the Chow-theoretic cross-check needs Layer 2.
