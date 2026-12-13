<!--tauceti-status:v1 {"roadmap":"JacobianChallenge","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer A","remaining":"confirm every A.3 result on the standing curve; the squaring-map pullback check on P^1","state":"partial"},{"id":"Layer B","remaining":"B.2's universal property for every quasi-coherent sheaf with naturality; duality, B.3 and B.4 on curves that are not geometrically connected","state":"partial"},{"id":"Layer C","remaining":"semicontinuity, Grauert and base change for R^q f_* over a non-affine base; Hilb^d of a curve smooth and proper of dimension d","state":"partial"},{"id":"Layer D","remaining":"named Picard scheme, Hilbert quotients, representability, smoothness and properness of Pic0, the Jacobian over any field","state":"partial"},{"id":"Layer E","remaining":"theorem of the cube, projectivity, dual abelian variety, polarizations and theta, autoduality, the rest of E.7 for nonzero n","state":"partial"},{"id":"Layer F","remaining":"Abel-Jacobi as a morphism with the Albanese property, closed immersion in positive genus, base change","state":"partial"}],"readme_sha":"57042c8c09e0d651682823b6518c522fc0512807e2317e64f14c1fd4407b0d0f","roadmap":"JacobianChallenge","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: JacobianChallenge

This file documents the status of the JacobianChallenge roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Coherent cohomology is nearly finished: finiteness and coherence along proper maps, Riemann–Roch, and trace-based Serre duality for line bundles on geometrically connected curves are proved, and semicontinuity and Grauert hold over an affine base. The first representability result has landed: the Hilbert scheme of points of a smooth proper curve. Nothing beyond it is representable yet. There is no Picard scheme, no Jacobian and no Abel–Jacobi morphism, and the cube, projectivity and dual of Layer E are unproved.

### Named results

- **Coherence of higher direct images.** Along a proper morphism to a locally Noetherian scheme, every `R^q f_*` of a coherent sheaf is coherent ([`isFinitePresentation_higherDirectImage_of_isProper`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/HigherDirectImage/Proper.html#AlgebraicGeometry.Scheme.Hom.isFinitePresentation_higherDirectImage_of_isProper)).
- **Serre duality through the residue trace.** On a smooth proper geometrically connected curve, the cup product followed by the residue trace identifies `H¹(X, L)^∨` with `H⁰(X, Ω ⊗ L⁻¹)` for every line bundle `L` ([`residueTraceCupEquivOfSmooth`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/Differentials.html#TauCeti.AlgebraicGeometry.InvertibleSheaf.residueTraceCupEquivOfSmooth)).
- **Riemann–Roch with the sheaf of differentials.** On the same curves, with no rational point assumed, `h⁰(L) − h⁰(Ω ⊗ L⁻¹) = deg L + 1 − g` ([`finrank_cohomology_zero_sub_finrank_cohomology_zero_differentials_tensor_dual_of_smooth`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/Differentials.html#TauCeti.AlgebraicGeometry.finrank_cohomology_zero_sub_finrank_cohomology_zero_differentials_tensor_dual_of_smooth)).
- **The semicontinuity theorem.** Over a Noetherian ring, for a flat quasi-coherent sheaf with finitely generated cohomology, the fibre dimension of each `Hⁿ` is upper semicontinuous ([`upperSemicontinuous_finrank_cohomology_fiber`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/Semicontinuity.html#TauCeti.AlgebraicGeometry.upperSemicontinuous_finrank_cohomology_fiber)). [Grauert's theorem](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/Grauert.html#TauCeti.AlgebraicGeometry.projective_cohomology_of_isLocallyConstant_finrank_cohomology_fiber) follows over a reduced base.
- **The Hilbert scheme of points of a curve.** For a smooth proper curve over a field, the functor of finite locally free degree-`d` subschemes is representable in every degree ([`isRepresentable_hilbertFunctor_of_smoothOfRelativeDimension_one_of_isProper`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Hilbert/Curve.html#TauCeti.AlgebraicGeometry.Hilbert.isRepresentable_hilbertFunctor_of_smoothOfRelativeDimension_one_of_isProper)).

### Notable definitions and infrastructure

- [`relativePicardDegreeZeroFunctor`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/PicardFunctor/PicZero/Basic.html#TauCeti.AlgebraicGeometry.relativePicardDegreeZeroFunctor) is `Pic⁰_{X/S}`, the functor the Jacobian must represent. It has an fppf sheaf and receives the Abel–Jacobi map.
- The [ground-field residue trace](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/Cohomology/Trace/Basic.html#TauCeti.AlgebraicGeometry.relativeDifferentialsResidueTraceOverGroundField) is B.2's `tr_{X/k}` for every smooth proper curve, including curves that are disconnected or not geometrically connected. It goes through each component's finite separable field of constants and is surjective.
- A proper scheme over an affine base [is projective](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EffectiveCartierDivisor/AffineCoverProjectivity.html#TauCeti.AlgebraicGeometry.InvertibleSheaf.isProjectiveOver_of_isAffineOpen_support_compl) once it has an affine cover by complements of effective Cartier divisors whose line bundles share one class., a likely route to E.2.

### Roadmap coverage

Every layer is partial.
- **Layer A** has the smooth-curve forms of the degree results. Not established here: whether every A.3 result has its standing-curve form, and the squaring-map check on `ℙ¹`.
- **Layer B** has B.1, and has B.3 and B.4 on smooth proper geometrically connected curves. B.2's trace now exists on every smooth proper curve, but the universal property for every quasi-coherent `F` with naturality is missing, and so is duality on curves that are not geometrically connected.
- **Layer C** has C.1 and flat base change. Semicontinuity, Grauert and base change hold only over an affine base, for cohomology modules rather than `R^q f_*`. C.4's Hilbert scheme is representable, and the degree-zero and degree-one cases are identified. Not yet proved: that it is smooth and proper of dimension `d` with the expected field points.
- **Layer D** has the Picard sheaf, `Pic⁰_{X/S}`, the Abel maps on functors and fpqc descent of invertible sheaves. It lacks representability and the Jacobian.
- **Layer E** has the definition, rigidity and elliptic curves. For E.7, multiplication by `n` [is not formally unramified](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/End/Ramification.html#TauCeti.AlgebraicGeometry.AbelianVariety.not_formallyUnramified_mulBy_of_intCast_eq_zero) when `n` vanishes in `k`, which is one direction of the étaleness criterion. The cube, projectivity, the dual, polarizations and autoduality are unproved.
- **Layer F** has point separation in positive genus, the `ℙ¹` case of the Albanese property, and the evaluation map on differentials that F.2 needs. It lacks the morphism, the general universal property, the closed immersion and base change.

## The frontier

- **The geometry of `Hilbᵈ` (C.4).** Prove that the representing scheme is smooth and proper of dimension `d` with the expected field points. Then state it for the divisor functor Layer D consumes.
- **Cohomology and base change for `R^q f_*` (C.2).** Extend semicontinuity, Grauert and the base-change criterion from an affine base to a locally Noetherian one.
- **Serre duality's universal property (B.2).** Pass from line bundles to every quasi-coherent `F` with naturality, so that each linear form on `H¹(X, F)` is `tr ∘ H¹(φ)` for a unique `φ : F ⟶ Ω`. Prove it on all smooth proper curves.
- **Projectivity and the cube (E.1–E.2).** The projectivity criterion, finite flat affine charts on group schemes, and [closedness of the locus where a line bundle is trivial](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LineBundle/TrivialLocus.html#TauCeti.AlgebraicGeometry.isClosed_setOf_pullback_mk_eq_one) are in place. The theorems themselves remain, and the dual and `isAlbanese_abelJacobi` wait on them.
- **Picard representability (D.2–D.4).** Hilbert quotients and projective representability remain; the curve's Hilbert schemes are now available.
