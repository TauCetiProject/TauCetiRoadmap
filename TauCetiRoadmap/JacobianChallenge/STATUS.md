<!--tauceti-status:v1 {"roadmap":"JacobianChallenge","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4","ts":"2026-12-06T04:36:03Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer A","remaining":"confirm every A.3 result on the standing curve; the squaring-map pullback check on P^1","state":"partial"},{"id":"Layer B","remaining":"B.2's universal property for every quasi-coherent sheaf with naturality; the trace and B.3 on curves that are not geometrically connected","state":"partial"},{"id":"Layer C","remaining":"semicontinuity, Grauert and cohomology and base change for R^q f_* over a non-affine base; gluing Hilb^d of a curve","state":"partial"},{"id":"Layer D","remaining":"named Picard scheme, Hilbert quotients, representability, smoothness and properness of Pic0, the Jacobian over any field","state":"partial"},{"id":"Layer E","remaining":"theorem of the cube, projectivity, dual abelian variety, polarizations and theta, autoduality, multiplication by nonzero n","state":"partial"},{"id":"Layer F","remaining":"Abel-Jacobi as a morphism with the Albanese property, closed immersion in positive genus, base change","state":"partial"}],"readme_sha":"57042c8c09e0d651682823b6518c522fc0512807e2317e64f14c1fd4407b0d0f","roadmap":"JacobianChallenge","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4"}-->
# Status: JacobianChallenge

This file documents the status of the JacobianChallenge roadmap up until `c84fe6f` (2026-12-06T04:36:03Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Coherent cohomology is nearly finished: finiteness on proper schemes, coherence of higher direct images, Riemann–Roch and trace-based Serre duality for line bundles are proved, and semicontinuity and Grauert hold over an affine base. Nothing is representable yet: there is no `Hilbᵈ` of a curve, no Picard scheme, no Jacobian and no Abel–Jacobi morphism, and the main abelian-variety milestones (cube, dual, polarizations) have not begun.

### Named results

- **Coherence of higher direct images** — along a proper morphism to a locally Noetherian scheme, every `R^q f_*` of a coherent sheaf is coherent ([`isFinitePresentation_higherDirectImage_of_isProper`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/HigherDirectImage/Proper.html#AlgebraicGeometry.Scheme.Hom.isFinitePresentation_higherDirectImage_of_isProper)). Over a Noetherian ring, cohomology on a proper scheme [is finitely generated](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/Proper/Basic.html#AlgebraicGeometry.Scheme.Modules.finite_cohomology_of_isProper).
- **Serre duality through the residue trace** — on a smooth proper geometrically connected curve, the cup product followed by the residue trace identifies `H¹(X, L)^∨` with `H⁰(X, Ω ⊗ L⁻¹)` for every line bundle `L` ([`residueTraceCupEquivOfSmooth`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/Differentials.html#TauCeti.AlgebraicGeometry.InvertibleSheaf.residueTraceCupEquivOfSmooth)).
- **Riemann–Roch with the sheaf of differentials** — on the same curves, with no rational point, `h⁰(L) − h⁰(Ω ⊗ L⁻¹) = deg L + 1 − g` ([`finrank_cohomology_zero_sub_finrank_cohomology_zero_differentials_tensor_dual_of_smooth`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/Differentials.html#TauCeti.AlgebraicGeometry.finrank_cohomology_zero_sub_finrank_cohomology_zero_differentials_tensor_dual_of_smooth)).
- **The semicontinuity theorem** — over a Noetherian ring, for a flat quasi-coherent sheaf with finitely generated cohomology on a quasi-compact scheme with affine diagonal, the fibre dimension of `Hⁿ` is upper semicontinuous in every degree ([`upperSemicontinuous_finrank_cohomology_fiber`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/Semicontinuity.html#TauCeti.AlgebraicGeometry.upperSemicontinuous_finrank_cohomology_fiber)). Over a reduced base, [Grauert's theorem](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/Grauert.html#TauCeti.AlgebraicGeometry.projective_cohomology_of_isLocallyConstant_finrank_cohomology_fiber) follows: when the fibre dimension is locally constant, the cohomology is locally free and commutes with base change.
- **Flat base change for higher direct images** — for quasi-compact quasi-separated `f` and flat `g` over any base, `g^* R^q f_* M ≅ R^q f'_* g'^* M` ([`isIso_higherDirectImageBaseChange_app`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/HigherDirectImage/FlatBaseChange.html#CategoryTheory.IsPullback.isIso_higherDirectImageBaseChange_app)).

### Notable definitions and infrastructure

- [`relativePicardDegreeZeroFunctor`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/PicardFunctor/PicZero/Basic.html#TauCeti.AlgebraicGeometry.relativePicardDegreeZeroFunctor) is `Pic⁰_{X/S}`, the functor the Jacobian must represent. It has an fppf sheaf and receives the Abel–Jacobi map.
- The [Hilbert functor](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Hilbert/Basic.html#TauCeti.AlgebraicGeometry.hilbertFunctor) of finite locally free degree-`d` subschemes is a Zariski sheaf. It is [representable for affine schemes over an affine base](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Hilbert/Affine/Representability.html#TauCeti.AlgebraicGeometry.Hilbert.isRepresentable_hilbertFunctor_of_isAffine) and for their closed subschemes, and any representing scheme is separated.
- [A finite projective complex computes the cohomology of every base change](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/Cech/FiniteProjective.html#TauCeti.AlgebraicGeometry.exists_finite_projective_complex_cohomology_pullback): Mumford's complex, built from Čech data, from which semicontinuity and Grauert are read off.

### Roadmap coverage

Every layer is partial.
- **Layer A** has the smooth-curve forms of the degree results, so a line bundle's degree is the degree of its divisor and principal divisors have degree zero. Not established here: whether every A.3 result has its standing-curve form, and the squaring-map check on `ℙ¹`.
- **Layer B** has B.1, and has B.3 and B.4 on smooth proper geometrically connected curves. B.2 has the trace and line-bundle duality on such curves. It lacks the universal property for every quasi-coherent `F` with naturality, and the trace on disconnected curves.
- **Layer C** has C.1 and flat base change. Semicontinuity, Euler characteristic, Grauert and fibre-vanishing base change hold only over an affine base, for cohomology modules rather than `R^q f_*`. `Hilbᵈ` of a curve (C.4) is not yet glued, though its universal divisor and point addition are in place.
- **Layer D** has the Picard sheaf, `Pic⁰_{X/S}`, the Abel maps on functors and fpqc descent of invertible sheaves. It lacks representability and the Jacobian.
- **Layer E** has the definition of an abelian variety, rigidity and elliptic curves. It lacks the cube, the dual, polarizations, autoduality and `[n]`.
- **Layer F** has point separation in positive genus, the `ℙ¹` check of the Albanese property, and the evaluation map on differentials that F.2 needs. It lacks the morphism, the universal property in general, the closed immersion and base change.

## The frontier

- **`Hilbᵈ` of a curve (C.4).** Glue the affine Hilbert schemes along the open-chart equivalence for divisors, then prove the result smooth and proper of dimension `d`.
- **Cohomology and base change for `R^q f_*` (C.2).** Globalize semicontinuity, Grauert and the base-change criterion from an affine base to a locally Noetherian one. For proper `f`, C.1's finiteness can now supply the finite-generation hypotheses.
- **Serre duality's universal property (B.2).** Pass from line bundles to every quasi-coherent `F`, so that each `k`-linear form on `H¹(X, F)` is `tr ∘ H¹(φ)` for a unique `φ : F ⟶ Ω`. Lemmas carrying the pairing through presentations and filtered colimits are in place.
- **Picard representability (D.2–D.4).** Hilbert quotients and projective representability remain. The theorem on formal functions (SchemeAndStackFoundations §4.9) now has its C.1 input.
- **Abelian varieties and the Albanese property.** The cube, projectivity and the dual are unstarted; `isAlbanese_abelJacobi` waits on them and on D.8's Jacobian.
