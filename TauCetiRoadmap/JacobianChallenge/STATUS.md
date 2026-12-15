<!--tauceti-status:v1 {"roadmap":"JacobianChallenge","to_sha":"36c3a6a1a733119b5df3dc6028e26d69ecca6a8c","ts":"2026-12-14T11:04:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer A","remaining":"confirm every A.3 result on the standing curve","state":"partial"},{"id":"Layer B","state":"done"},{"id":"Layer C","remaining":"semicontinuity, Grauert and base change for R^q f_* over a non-affine base; the assembled C.4 statement, Hilb^d smooth and proper of dimension d","state":"partial"},{"id":"Layer D","remaining":"Hilbert quotients, projective Picard representability beyond P^1, the obstruction sequence, Pic0 of the curve, the Jacobian scheme over any field","state":"partial"},{"id":"Layer E","remaining":"theorem of the cube, projectivity, dual abelian variety, polarizations, autoduality; degree of [n] beyond dimension one","state":"partial"},{"id":"Layer F","remaining":"tangent injectivity of Abel-Jacobi for the closed immersion; the Jacobian, the Albanese property in positive genus, base change","state":"partial"}],"readme_sha":"57042c8c09e0d651682823b6518c522fc0512807e2317e64f14c1fd4407b0d0f","roadmap":"JacobianChallenge","to_sha":"36c3a6a1a733119b5df3dc6028e26d69ecca6a8c"}-->
# Status: JacobianChallenge

This file documents the status of the JacobianChallenge roadmap up until `36c3a6a` (2026-12-14T11:04:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer B, coherent cohomology over a field, is done: Serre duality now holds on every smooth proper curve. Relative cohomology stops at an affine base. The Picard scheme machinery is in place: rigidified classes, a Poincaré bundle and the degree decomposition. But a curve's Picard scheme is known to exist only for `ℙ¹`, so there is no Jacobian, no theorem of the cube and no dual abelian variety.

### Named results

- **Serre duality on smooth proper curves.** Through the ground-field residue trace, every linear form on `H¹(X, F)` comes from a unique morphism `F → Ω`, for every quasi-coherent `F` and every smooth proper curve, connected or not ([`groundFieldResidueDualityEquiv`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/Cohomology/Trace/Duality/Basic.html#TauCeti.AlgebraicGeometry.groundFieldResidueDualityEquiv)).
- **Riemann–Roch with the sheaf of differentials.** On a smooth proper geometrically connected curve, with no rational point assumed, `h⁰(L) − h⁰(Ω ⊗ L⁻¹) = deg L + 1 − g` ([`finrank_cohomology_zero_sub_finrank_cohomology_zero_differentials_tensor_dual_of_smooth`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/Differentials.html#TauCeti.AlgebraicGeometry.finrank_cohomology_zero_sub_finrank_cohomology_zero_differentials_tensor_dual_of_smooth)).
- **The Hilbert scheme of points of a curve.** For a smooth proper curve over a field, the degree-`d` Hilbert functor is representable in every degree ([`isRepresentable_hilbertFunctor_of_smoothOfRelativeDimension_one_of_isProper`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Hilbert/Curve.html#TauCeti.AlgebraicGeometry.Hilbert.isRepresentable_hilbertFunctor_of_smoothOfRelativeDimension_one_of_isProper)). Any representing scheme is smooth of relative dimension `d` and universally closed.
- **The Picard scheme of the projective line.** Over a field, `Pic_{ℙ¹/k}` [is representable](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/PicardFunctor/ProjectiveLine/Representability.html#TauCeti.AlgebraicGeometry.projectiveLine.instHasPicardSchemeOverSchemeSpecOfInferInstanceOverClass) by a disjoint union of copies of `Spec k`, one for each degree.
- **The dual-number criterion for closed immersions.** Over an algebraically closed field, a proper morphism is a closed immersion exactly when it is injective on rational points and on tangent vectors ([`isClosedImmersion_iff_injective_rationalPoints_and_tangent`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Morphisms/ClosedImmersion/DualNumber.html#AlgebraicGeometry.isClosedImmersion_iff_injective_rationalPoints_and_tangent)). F.2 calls for this criterion.

### Notable definitions and infrastructure

- The [Picard scheme](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/PicardFunctor/Scheme.html#TauCeti.AlgebraicGeometry.picardScheme) is a named representing object with base change and a group law. When rigidified automorphisms are trivial, it represents rigidified line-bundle classes and carries a universal [Poincaré bundle](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/PicardFunctor/Poincare.html#TauCeti.AlgebraicGeometry.poincareLineBundle). This holds, for instance, on a proper integral scheme with a rational point.
- For smooth proper curves over a locally Noetherian base, the degree is locally constant. Any Picard scheme therefore splits into open and closed loci that [represent each degree component](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/PicardFunctor/Degree/Decomposition.html#TauCeti.AlgebraicGeometry.instHasPicardComponent). This is D.5's decomposition, conditional on existence.
- The [Abel–Jacobi morphism](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/PicardFunctor/Abel/Represented.html#TauCeti.AlgebraicGeometry.abelJacobi) is defined into any scheme that represents `Pic⁰`. It commutes with base change, extends to sums over ordered powers, and in positive genus is [finite](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/PicardFunctor/Abel/Finite.html#TauCeti.AlgebraicGeometry.isFinite_abelJacobi) and universally injective.

### Roadmap coverage

- **Layer B** is done: B.2, its last open piece, now has quasi-coherent duality, naturality and the perfect cup pairing on every smooth proper curve.
- **Layer A** is partial only in that whether every A.3 result has its standing-curve form is not established here.
- **Layer C** has C.1, [coherence of higher direct images](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/HigherDirectImage/Proper.html#AlgebraicGeometry.Scheme.Hom.isFinitePresentation_higherDirectImage_of_isProper), and flat base change. It also has the representable Hilbert scheme with smoothness and universal closedness. Semicontinuity, Grauert and cohomology and base change hold only over an affine base, and C.4's assembled statement is not stated.
- **Layer D** has D.2, and D.1's rigidified comparison for proper integral schemes with a rational point. D.5's degree decomposition holds conditionally. Representability is known only for `ℙ¹` and finite morphisms. D.3, D.4 in general, D.6–D.8 and D.1's obstruction sequence have not landed.
- **Layer E** has the definition, rigidity, the seesaw principle, Mumford's `Pic⁰` and the étaleness criterion for `[n]`. Given an ample class of trivial cube, every nonzero `[n]` [is an isogeny](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Isogeny/Ample.html#TauCeti.AlgebraicGeometry.AbelianVariety.isIsogeny_mulBy_of_isAmple), and in dimension one it has degree `n²`. The cube theorem, projectivity, the dual, polarizations and autoduality are missing.
- **Layer F** has point separation, the genus-zero Albanese case and the conditional Abel–Jacobi morphism. It lacks the Jacobian, the universal property, the closed immersion and base change.

## The frontier

- **The theorem of the cube (E.1).** Projectivity is reduced to it. The isogeny property of `[n]` and its degree in dimension one hold given an ample class of trivial cube. The theorem itself remains, and E.2–E.6 wait on it.
- **The closed immersion (F.2).** The dual-number criterion is in place, and Abel–Jacobi is finite and universally injective in positive genus. Tangent injectivity for Abel–Jacobi remains, after base change to an algebraic closure. So does a Jacobian to map into.
- **Picard representability beyond `ℙ¹` (D.3–D.4).** Hilbert quotients and projective representability remain. The degree decomposition, Poincaré bundle and base change of `Pic⁰` would then apply to curves and give the Jacobian scheme.
- **Assembling `Hilbᵈ` (C.4).** Combine representability, smoothness and universal closedness into one statement: smooth and proper of dimension `d`.
- **Cohomology and base change for `R^q f_*` (C.2).** Extend semicontinuity, Grauert and the base-change criterion from an affine base to a locally Noetherian one.
