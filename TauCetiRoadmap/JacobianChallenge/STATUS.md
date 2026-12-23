<!--tauceti-status:v1 {"roadmap":"JacobianChallenge","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer A","state":"done"},{"id":"Layer B","state":"done"},{"id":"Layer C","state":"done"},{"id":"Layer D","remaining":"Picard scheme over a non-separably-closed field, D.3-D.4 in general, obstruction sequence, Abel-map smoothness and birationality, T0 Pic0 = H^1(O), the Jacobian","state":"partial"},{"id":"Layer E","remaining":"theorem of the cube, unconditional projectivity, dual abelian variety, polarizations, autoduality; degree of [n] beyond dimension one","state":"partial"},{"id":"Layer F","remaining":"the Jacobian itself, the closed immersion for g \u003e= 1, the Albanese property in positive genus, base change","state":"partial"}],"readme_sha":"57042c8c09e0d651682823b6518c522fc0512807e2317e64f14c1fd4407b0d0f","roadmap":"JacobianChallenge","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: JacobianChallenge

This file documents the status of the JacobianChallenge roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers A, B and C are done: line bundles, coherent cohomology and Riemann–Roch over a field, and relative cohomology with cohomology and base change. A curve now has a Picard scheme over any separably closed field, smooth of dimension `g`. Nothing descends it to a general field, so there is no Jacobian yet. The theorem of the cube, on which most of Layer E rests, is unproved.

### Named results

- **The Picard scheme of a curve over a separably closed field.** A smooth proper geometrically connected curve over a separably closed field has a Picard scheme in every genus, and it is [smooth of relative dimension `g`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/PicardFunctor/Abel/Nonspecial/PicardScheme.html#TauCeti.AlgebraicGeometry.smoothOfRelativeDimension_picardScheme_of_isSepClosed). Its charts are open copies of the scheme of nonspecial divisors of degree `g` (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/18710).
- **Cohomology and base change.** Take `f` proper over a locally Noetherian base and `M` coherent and flat. A surjective `φᵠ(s)` is [an isomorphism near `s`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/HigherDirectImage/Proper/BaseChange.html#AlgebraicGeometry.Scheme.Hom.exists_isIso_higherDirectImageBaseChange_app_of_surjective), and `φᵠ⁻¹(s)` is then surjective exactly when `Rᵠ f_* M` is locally free near `s`. Over a reduced base, Grauert's theorem makes [`Rᵠ f_* M` finite locally free](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/Fiber/Grauert.html#AlgebraicGeometry.Scheme.Hom.isFiniteLocallyFree_higherDirectImage_of_isLocallyConstant_fiberCohomologyFinrank) when the fibre dimensions are locally constant.
- **Abel–Jacobi in genus one.** For a pointed genus-one curve, the Abel–Jacobi morphism to any degree-zero Picard representative that is normal or locally of finite type is [an isomorphism](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/PicardFunctor/Abel/GenusOne/Represented.html#TauCeti.AlgebraicGeometry.isIso_abelJacobi_of_genus_eq_one).
- **The Hilbert scheme of points of a curve.** Degree-`d` relative divisors on a proper smooth curve [form a representable functor](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Hilbert/RelativeDivisor.html#TauCeti.AlgebraicGeometry.isRepresentable_relativeEffectiveCartierDegreeSubfunctor). The representing scheme is proper and smooth of dimension `d`, and it is [the `d`-th symmetric power](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EffectiveCartierDivisor/Degree/Ordered/SymmetricPower.html#TauCeti.AlgebraicGeometry.symmetricPowerIsoDivisorScheme) of the curve.

### Notable definitions and infrastructure

- The [Picard scheme](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/PicardFunctor/Scheme.html#TauCeti.AlgebraicGeometry.picardScheme) is a named representing object with base change, a group law and a [Poincaré bundle](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/PicardFunctor/Poincare.html#TauCeti.AlgebraicGeometry.poincareLineBundle). Over a field it is [locally of finite presentation](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/PicardFunctor/FinitePresentation.html#TauCeti.AlgebraicGeometry.locallyOfFinitePresentation_picardScheme) whenever it exists. So the earlier properness and smoothness results, which assumed finiteness, apply wherever a Picard scheme exists.
- The [scheme of nonspecial divisors](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/PicardFunctor/Abel/Nonspecial/Representability.html#TauCeti.AlgebraicGeometry.nonspecialDivisorScheme) of degree `g` is the open part of the Hilbert scheme where `h⁰ = 1` and `h¹ = 0`. It represents the everywhere-nonspecial Picard classes. It is the chart from which the Picard scheme is built.

### Roadmap coverage

- **Layers A, B and C** are done. C.3's theorem on formal functions, which is meant to come from SchemeAndStackFoundations, is not in the tree. The construction of the Picard scheme has not needed it.
- **Layer D** is partial. D.2 is done, and so is the rigidified side of D.1. Representability is proved for curves over separably closed fields, `ℙ¹`, finite morphisms and genus-zero degree components. Over separably closed fields, `Pic⁰` is smooth of dimension `g` and proper. Several pieces are missing: the obstruction sequence, D.3 and the general projective case of D.4, and descent to an arbitrary field. So are smoothness and birationality of the Abel maps, the identification `T₀ Pic⁰ ≅ H¹(X, 𝒪_X)`, projectivity of `Pic⁰`, and D.8's Jacobian.
- **Layer E** is partial. It has the definition, rigidity, the seesaw principle (now over a connected base), Mumford's `Pic⁰` and relative Frobenius as an isogeny. Projectivity and `[n]` in dimension one are reduced to the cube. The cube theorem, the dual, polarizations and autoduality are missing.
- **Layer F** is partial. It has point separation, the genus-zero Albanese case, and the genus-one isomorphism stated against a Picard representative. Missing are the Jacobian itself, the closed immersion for `g ≥ 1`, the Albanese property in positive genus, and base change.

## The frontier

- **The Picard scheme over an arbitrary field (D.4, D.8).** It exists over separably closed fields. What remains is descent from the separable closure. A quasi-compact representative already [descends to a finite subextension](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Limits/FieldExtension/Representability.html#AlgebraicGeometry.exists_finiteSubextension_representableBy), and the step from there down to `k` is what remains. The Jacobian of D.8 follows.
- **The theorem of the cube (E.1).** Projectivity and the Mumford homomorphism are reduced to it. E.2–E.6 depend on it.
- **The tangent space of `Pic⁰` (D.6).** The dimension is known over separably closed fields. The identification `T₀ Pic⁰ ≅ H¹(X, 𝒪_X)` remains, and F.2 needs it. The [dual-number map to `H¹`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LineBundle/Zariski/Infinitesimal.html#TauCeti.AlgebraicGeometry.LineBundleClass.infinitesimalH1) is its first piece.
- **Abel maps out of `Hilbᵈ` (D.5).** Surjectivity is proved. Smoothness for `d ≥ 2g − 1` and birationality for `d = g` have not been stated.
- **The closed immersion (F.2).** For `g ≥ 1`, Abel–Jacobi should be a closed immersion. This waits on the tangent identification and on the Jacobian.
