<!--tauceti-status:v1 {"roadmap":"JacobianChallenge","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer A","state":"done"},{"id":"Layer B","state":"done"},{"id":"Layer C","state":"done"},{"id":"Layer D","remaining":"Picard scheme over a non-separably-closed field in genus \u003e= 1, obstruction sequence, D.3 and general D.4, Abel-map smoothness and birationality, T0 Pic0 = H^1(O)","state":"partial"},{"id":"Layer E","remaining":"dual abelian variety, duality API, polarizations, autoduality (E.3-E.6); degree of [n] beyond dimension one","state":"partial"},{"id":"Layer F","remaining":"closed immersion for g \u003e= 1, Albanese property after base change (F.3), and F.1 over fields where the Jacobian is not yet known to exist","state":"partial"}],"readme_sha":"57042c8c09e0d651682823b6518c522fc0512807e2317e64f14c1fd4407b0d0f","roadmap":"JacobianChallenge","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: JacobianChallenge

This file documents the status of the JacobianChallenge roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers A, B and C are done. So are the theorem of the cube and projectivity of abelian varieties, and the Albanese property of Abel–Jacobi holds in every genus against a representing abelian variety. A Picard scheme is still known to exist only over separably closed fields and in genus zero, so the Jacobian exists only there. The dual abelian variety has not begun, and neither has the closed immersion of F.2.

### Named results

- **The theorem of the cube** — over a field, a line bundle on `U × V × W` that is trivial on the three faces through the base point [is trivial](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LineBundle/Cube/Theorem.html#TauCeti.AlgebraicGeometry.LineBundleClass.eq_one_of_pullback_slices_eq_one), for `U` and `V` proper and geometrically integral and `W` connected.
- **Abelian varieties are projective** — over any field, every abelian variety [is projective](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Projectivity.html#TauCeti.AlgebraicGeometry.AbelianVariety.isProjectiveOver), and multiplication by any nonzero integer, the characteristic included, [is an isogeny](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Isogeny/Ample.html#TauCeti.AlgebraicGeometry.AbelianVariety.isIsogeny_mulBy).
- **The Albanese property of Abel–Jacobi** — for a pointed smooth proper geometrically connected curve, Abel–Jacobi into an abelian variety representing `Pic⁰` compatibly with tensor product [is universal](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/Picard/Albanese.html#TauCeti.AlgebraicGeometry.isAlbanese_abelJacobi) among pointed maps to abelian varieties.
- **The Picard scheme of a curve over a separably closed field** — it exists in every genus and is [smooth of relative dimension `g`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/PicardFunctor/Abel/Nonspecial/PicardScheme.html#TauCeti.AlgebraicGeometry.smoothOfRelativeDimension_picardScheme_of_isSepClosed).
- **Cohomology and base change** — for `f` proper over a locally Noetherian base and `M` coherent and flat, a surjective base-change map `φᵠ(s)` [is an isomorphism near `s`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/HigherDirectImage/Proper/BaseChange.html#AlgebraicGeometry.Scheme.Hom.exists_isIso_higherDirectImageBaseChange_app_of_surjective).

### Notable definitions and infrastructure

- [The Jacobian](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/PicardFunctor/PicZero/Jacobian.html#TauCeti.AlgebraicGeometry.jacobian) of a curve over a field, with or without a rational point, is defined as an abelian variety whenever `Pic⁰` is represented. It has dimension the genus and commutes with field extension. So it is unconditional over separably closed fields and in genus zero, and each further existence theorem extends it.
- The [Picard scheme](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/PicardFunctor/Scheme.html#TauCeti.AlgebraicGeometry.picardScheme) is a named representing object. It has base change, a group law, a [Poincaré bundle](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/PicardFunctor/Poincare.html#TauCeti.AlgebraicGeometry.poincareLineBundle), and degree components that are `Pic⁰`-torsors.
- The degree-`d` divisors on a curve [form a representable functor](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Hilbert/RelativeDivisor.html#TauCeti.AlgebraicGeometry.isRepresentable_relativeEffectiveCartierDegreeSubfunctor). The representing scheme, the `d`-th symmetric power, is the source of the Abel maps behind both the Picard scheme and the Albanese property.

### Roadmap coverage

- **Layers A, B and C** are done. C.3's theorem on formal functions, which is meant to come from SchemeAndStackFoundations, is not in the tree.
- **Layer D** is partial. D.1's rigidified side and D.2 are done, and representability is proved over separably closed fields, for `ℙ¹`, for finite morphisms and for genus-zero curves. There, `Pic⁰` is proper and smooth of dimension `g`, and D.8's Jacobian is an abelian variety, hence projective, with field base change. Still missing are existence over a general field, the obstruction sequence, D.3 and the general case of D.4, smoothness and birationality of the Abel maps, and `T₀ Pic⁰ ≅ H¹(X, 𝒪_X)`.
- **Layer E** is partial. E.1 and E.2 are done: the cube theorem, the theorem of the square on test points, the Mumford homomorphism, and unconditional projectivity. Of E.7, `[n]` is an isogeny and is étale exactly when `n ≠ 0` in `k`, but its degree is known only in dimension one. E.3–E.6 are missing: the dual, the duality API, polarizations and autoduality.
- **Layer F** is partial. F.1 holds against any tensor-compatible abelian variety representing `Pic⁰`, which includes the Jacobian wherever it exists. Genus zero and the genus-one isomorphism are proved. Missing are the closed immersion for `g ≥ 1` and F.3's Albanese property after base change.

## The frontier

- **The Picard scheme over an arbitrary field (D.4, D.8).** What remains is descent from the separable closure in genus at least one. A quasi-compact representative already [descends to a finite subextension](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Limits/FieldExtension/Representability.html#AlgebraicGeometry.exists_finiteSubextension_representableBy). The Jacobian and the Albanese property over every field follow.
- **The dual abelian variety (E.3).** The cube theorem no longer blocks it. The Mumford morphism of an ample bundle is [finite](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/PicardFunctor/PicZero/Mumford/Finite.html#CategoryTheory.Functor.RepresentableBy.isFinite_mumfordPicardZeroMorphism) once a separated `Pic⁰` representative exists. Representability of `Pic⁰` for an abelian variety is what remains, and E.4–E.6 follow it.
- **The degree of `[n]` (E.7).** `|n|^{2 dim A}` is proved only in dimension one.
- **The tangent space of `Pic⁰` (D.6).** The identification `T₀ Pic⁰ ≅ H¹(X, 𝒪_X)` remains, and the [dual-number map to `H¹`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LineBundle/Zariski/Infinitesimal.html#TauCeti.AlgebraicGeometry.LineBundleClass.infinitesimalH1) is its first piece. F.2 needs it.
- **The closed immersion (F.2).** For `g ≥ 1`, Abel–Jacobi should be a closed immersion. Injectivity on points is proved, and injectivity on tangent spaces waits on D.6.
