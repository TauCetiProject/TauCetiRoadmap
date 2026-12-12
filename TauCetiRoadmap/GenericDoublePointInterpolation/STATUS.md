<!--tauceti-status:v1 {"roadmap":"GenericDoublePointInterpolation","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1","ts":"2026-12-10T22:04:01Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the identification with sections of O(d) and the real coefficient Gram form","state":"partial"},{"id":"Layer 1","remaining":"restriction to projective double points as sections of O(d)","state":"partial"},{"id":"Layer 2","remaining":"tangent-map form of generic smoothness, finite locally free pushforward, restriction ranks, Horace residuals, curvilinear families","state":"partial"},{"id":"Layer 3","remaining":"near-exception integer rank witnesses, plane interpolation, cubic systems, the quartic starting dimension","state":"partial"},{"id":"Layer 4","remaining":"everything after the Horace arithmetic and univariate base: residual filling, moving families, critical counts, the projective endpoint","state":"partial"},{"id":"Layer 5","remaining":"dense affine chart, nonzero maximal minor, generic affine theorem, collinear counterexample","state":"partial"}],"readme_sha":"3af54a5c7bfd7b742c50df89d7766d4319d533111b85a2853b59fb5d6e9838bd","roadmap":"GenericDoublePointInterpolation","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1"}-->
# Status: GenericDoublePointInterpolation

This file documents the status of the GenericDoublePointInterpolation roadmap up until `fd6b18a` (2026-12-10T22:04:01Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The affine algebra is substantially done, from first jets and well-poisedness through the Euler comparison, the affine quadric rank and Couveignes's principal open with bounded integer points. The effective statements still assume a nonzero minor is given. Projective geometry has barely begun: relative generic smoothness is the only geometric tool in place. Twisting sections, restriction ranks, Horace residuals, the plane, cubic and quartic bases and the Alexander–Hirschowitz theorem itself have not landed.

### Named results

- **Univariate Hermite interpolation** — over any field, n distinct points on the line have first-jet rank exactly min(d + 1, 2n) in degree d ([`rank_firstJetMatrix_of_unique_of_injective`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/JetInterpolation.html#TauCeti.rank_firstJetMatrix_of_unique_of_injective)).
- **Double points on quadrics** — over any infinite field, with r ≥ 1, some q distinct points in r variables have degree-two first-jet rank N(r,2) − C(r+2−min(q, r+1), 2), the rank behind the quadratic exception ([`exists_injective_rank_firstJetMatrix_two_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/JetInterpolation/Quadric.html#TauCeti.exists_injective_rank_firstJetMatrix_two_eq)). It is affine and existential; the projective version for general points is not proved.
- **Homogeneous partials versus affine first jets** — at a chart point, the homogeneous partials of a degree-d form are a determinant-d matrix applied to the affine value and gradient, so when d is a unit the two surjectivity conditions agree ([`homogeneousJetMap_surjective_iff_wellPoised`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/JetInterpolation/Homogeneous.html#TauCeti.homogeneousJetMap_surjective_iff_wellPoised)).
- **The principal-open full-jet locus with integer points** — every configuration in the principal open of a selected minor is distinct and well poised, and the open of a nonzero minor contains a configuration with natural coordinates at most n(r+1)d ([`exists_pointToPoint_mem_basicOpen_selectedMinor`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/JetInterpolation/PrincipalOpen.html#TauCeti.exists_pointToPoint_mem_basicOpen_selectedMinor), [`exists_bounded_wellPoised_of_selectedMinor_ne_zero`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/JetInterpolation/UniversalMinor.html#TauCeti.exists_bounded_wellPoised_of_selectedMinor_ne_zero)).
- **Relative generic smoothness** — over a field of characteristic zero, a dominant map between integral schemes locally of finite type is smooth of the expected relative dimension on a dense open of the source ([`exists_dense_smoothOfRelativeDimension_ι_comp`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Morphisms/Smooth/GenericSmoothness.html#AlgebraicGeometry.Scheme.Hom.exists_dense_smoothOfRelativeDimension_ι_comp)).

### Notable definitions and infrastructure

- **Well-poised points and the first-jet matrix** — [`WellPoised`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/JetInterpolation.html#TauCeti.WellPoised) says that every family of values and first partials is attained in degree d. Over a field it is full row rank of [`firstJetMatrix`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/JetInterpolation.html#TauCeti.firstJetMatrix), which turns interpolation into linear algebra on monomials.
- **The double-point quotient comparison** — [`doublePointQuotientEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/DoublePoint.html#TauCeti.doublePointQuotientEquiv) identifies polynomials modulo the squared ideal of n distinct points with a product of first-jet algebras. This lets interpolation be read as restriction to double points.
- **The universal first-jet matrix** — [`universalJetMatrix`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/JetInterpolation/UniversalMinor.html#TauCeti.universalJetMatrix) has integer-polynomial entries and specializes to every configuration; degree bounds on its selected minors drive the integer box argument.

### Roadmap coverage

No layer is done.

- **Layer 0** is partial. Fixed-degree homogenization is done. The identification with sections of O(d) and the real coefficient Gram form are missing.
- **Layer 1** is partial: everything is proved except the restriction to projective double points as sections of O(d).
- **Layer 2** is partial. Relative generic smoothness is proved on a dense source open, but its tangent-map rank form is missing. Finite locally free pushforwards, restriction ranks, residuals, ordinary Horace and curvilinear families are untouched.
- **Layer 3** is partial. Only the affine quadric rank is proved. The integer near-exception witnesses, plane interpolation, cubic systems and the quartic start are untouched.
- **Layer 4** is partial. It has only the §4.1 Horace inequalities and the §4.6 univariate base.
- **Layer 5** is partial. Present: the universal matrix, selected minors with degree bounds, the principal-open full-jet locus, bounded integer specialization and parameter pullback. Missing: the dense affine chart, the nonzero maximal minor, the generic affine theorem and the collinear counterexample.

## The frontier

- **Special collinear configurations fail (§5.4)** — show that seven collinear points in the plane have degree-five first-jet rank 11, not 21. Both ingredients, the first-jet matrix and univariate evaluation, are available.
- **Exact low-degree rank witnesses (§3.1)** — the near-exception cubic and quartic ranks, each from an explicit integer minor nonzero modulo 101; finite linear algebra with no geometric prerequisites.
- **Twisting sections and projective restriction (§§0.2, 1.4)** — identify bounded polynomials with sections of O(d), and restriction to 2P with the first-jet map. This needs AlgebraicModuliForArithmeticGeometry §§1.1–1.2 and SchemeAndStackFoundations.
- **The rest of Layer 2** — the tangent-map rank form of generic smoothness, the finite locally free pushforward of a line bundle, restriction ranks, residual and trace, and curvilinear families. The plane and cubic bases and differential Horace rest on these.
- **Nonzero maximal minor and generic affine interpolation (§§5.1, 5.3)** — blocked on the projective endpoint (§4.8), and therefore on the whole Alexander–Hirschowitz induction.
