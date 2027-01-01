<!--tauceti-status:v1 {"roadmap":"AlgebraicModuliForArithmeticGeometry","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db","ts":"2026-12-30T07:02:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Grassmannian tangent sheaf, scheme-level Plücker relations, twist multiplication on P(E), coherent Serre generation, very-ampleness criteria, Hilbert polynomials, Chow, §1.7 loci","state":"partial"},{"id":"Layer 2","remaining":"Hilb = Quot, Hom and Isom schemes, automorphism group schemes, the Grassmannian embedding of Quot, dévissage via Chow","state":"partial"},{"id":"Layer 3","remaining":"§3.3 chosen-pullback comparison, algebraic-space descent, sheaf property and algebraicity of relative Hom and Weil restriction","state":"partial"},{"id":"Layer 4","remaining":"the lifting gerbe as a banded gerbe, the H2 classification, neutral self-equivalences, root and finite-stage gerbes, affine normal quotients","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"the G-ring approximation theorems and common etale neighbourhoods of section 6.1","state":"partial"},{"id":"Layer 7","remaining":"everything on algebraic spaces: Artin's criteria, perfect-complex rank loci, Picard stacks and sheaves, analytification","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"the log de Rham complex and its tensor and Frobenius-splitting results, algebraic vanishing, numerical boundedness, the resolution comparisons","state":"partial"}],"readme_sha":"cdb378729714ea67345e467076f57ab0ad2e158c706ebbfb152771daa9b84fcd","roadmap":"AlgebraicModuliForArithmeticGeometry","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db"}-->
# Status: AlgebraicModuliForArithmeticGeometry

This file documents the status of the AlgebraicModuliForArithmeticGeometry roadmap up until `454fb9b` (2026-12-30T07:02:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete. Layer 1's parameter spaces and Layer 4's gerbe theory are the most developed. Grassmannians now represent their functor, embed by Plücker, and with flag bundles are smooth for vector bundles. Layer 3 has started on relative Hom and Weil restriction. Layers 2, 6, 7 and 9 have first pieces, and Layers 5 and 8 have not begun.

### Named results

- **Representability of the Grassmannian**: for quasi-coherent E on X, morphisms `T → G(k, E)` over X are, naturally in the X-scheme T, the finite locally free rank-k quotients of the pullback of E up to isomorphism ([`grassmannianRepresentableBy`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Grassmannian/Relative/Representable.html#AlgebraicGeometry.Scheme.Modules.grassmannianRepresentableBy)).
- **The Plücker embedding**: for every quasi-coherent E on every scheme, `G(k, E) → P(⋀ᵏ E)` is a closed immersion pulling `O(1)` back to the determinant of the universal quotient ([`isClosedImmersion_pluckerEmbedding`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Grassmannian/Relative/Plucker/ProjectiveBundle.html#AlgebraicGeometry.Scheme.Modules.isClosedImmersion_pluckerEmbedding)).
- **Smoothness of Grassmannians and flag bundles**: the Grassmannian of a vector bundle of constant rank n is smooth of relative dimension k(n−k) ([`smoothOfRelativeDimension_grassmannianToBase`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Grassmannian/Relative/Smooth.html#TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.smoothOfRelativeDimension_grassmannianToBase)), and flag bundles of vector bundles [are smooth too](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Schubert/RelativeFlag/Smooth.html#TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.smoothOfRelativeDimension_flagBundleToBase).
- **The functor of points of a rank locus**: a morphism factors through the locus where φ has rank at most r exactly when the pulled-back `(r+1)`-minors vanish. ([`existsUnique_comp_rankLocusι_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/VectorBundle/MinorsIdeal.html#AlgebraicGeometry.Scheme.Modules.Hom.existsUnique_comp_rankLocusι_iff)).
- **The neutralization equivalence**: an object x of an A-gerbe over the terminal object makes `y ↦ Isom(x|U, y)` a band-preserving equivalence with the stack of A-torsors ([`neutralizationTorsorEquivalence`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/IsomTorsor/Neutralization.html#CategoryTheory.Pseudofunctor.AbelianBanding.neutralizationTorsorEquivalence)).

### Notable definitions and infrastructure

- **Gerbes, bandings and lifts of torsors**: the [gerbe predicate](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/IsGerbe.html#CategoryTheory.Pseudofunctor.IsGerbe) and [abelian bandings](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/Banding.html#CategoryTheory.Pseudofunctor.AbelianBanding) support Isom torsors, change of band with its coherences, and contracted sums. So does the [stack of lifts](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/NonabelianCohomology/LiftingGerbe/Pseudofunctor.html#CategoryTheory.Sheaf.Torsor.isStack_liftingPseudofunctor), which is meant to carry §4.3's lifting gerbe.
- **Relative Hom and Weil restriction**: for a representable `Z → B`, the presheaves `Mor_B(Z, X)` and `Res_{Z/B}(X)` come with their universal properties, [base change](https://taucetiproject.org/docs/TauCeti/CategoryTheory/MorphismProperty/Representable/WeilRestriction.html#CategoryTheory.Functor.relativelyRepresentable.isPullback_weilRestriction) and the cartesian square relating them.
- **Castelnuovo–Mumford regularity on `P(E)`**: [m-regularity](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/HigherDirectImage/Projective/Regularity/Basic.html#TauCeti.AlgebraicGeometry.ProjectiveBundles.projectiveBundle.isMumfordRegular) on a projective bundle is defined by vanishing of higher direct images. It is stable under raising m and gives vanishing and relative global generation in high twists, the input to §1.5's regularity bounds.

### Roadmap coverage

- **Layer 1** is partial.
  - Done: `P(E)` and its twists, Hilbert–Serre, and basic relative very ampleness. The coherent Grassmannian with its functor of points, `Gr_1(E) ≅ P(E)`, smoothness of Grassmannians and flag bundles, and the Plücker embedding are done. So are the rank locus and Mumford regularity on `P(E)`.
  - Missing: the tangent sheaf `Hom(K, Q)`; only the algebra-level tangent space exists.
  - Missing: the scheme-theoretic description of the Plücker image. The Plücker ideal of the generic matrix [is generated by the quadrics](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Plucker/Groebner.html#TauCeti.pluckerIdeal_eq_span_pluckerQuadrics), but only for polynomials.
  - Also missing: twist multiplication on `P(E)`, Serre generation for coherent sheaves, the very-ampleness criteria, Hilbert polynomials of families, Chow parameters, and the incidence and Frobenius-stable loci.
- **Layer 4** is partial.
  - Done: gerbes, bands, change of band, contracted sums, BA, neutralization, and the stack of lifts.
  - Missing: the lifting gerbe as a kernel-banded gerbe, the `H²` classification, self-equivalences of neutral gerbes, root gerbes as gerbes, and §§4.4–4.5.
- **Layer 3** is partial.
  - Done: the coalgebra comparison, affine fpqc descent, descent of finiteness and polarizations, and §3.4's presheaves.
  - Missing: the §3.3 chosen-pullback comparison, descent for algebraic spaces, and §3.4's sheaf property and algebraicity.
- **Layers 2, 6, 7 and 9** have first pieces only. These are dévissage and a degree-d Hilbert functor (2), the Artin approximation predicate (6), a scheme Picard presheaf (7) and relative SNC divisors (9).
- **Layers 5 and 8** are untouched.

## The frontier

- **The lifting gerbe** (§4.3): the lifts form a stack, exist locally and have the kernel as automorphisms. It remains to show this stack is a gerbe banded by the kernel. Root gerbes and the `H²` classification wait on it.
- **The Grassmannian tangent sheaf** (§1.3): globalize the algebra-level identification of the tangent space with `Hom(N, Q)` to `T = Hom(K, Q)` on `Gr_d(E)`, compatibly with base change.
- **Plücker relations on the scheme** (§1.3): show that the quadratic relations cut out the image of `G(k, E)` in `P(⋀ᵏ E)`. The polynomial presentation of the Plücker ideal is available for the charts.
- **Incidence and Frobenius-stable loci** (§1.7): both are defined in the README through `rankLocus`, which exists for a quasi-coherent source and a finite locally free target.
- **Weil restriction as an algebraic space** (§3.4): the fppf sheaf property, finite-source étale sections and algebraicity of `Mor_B(Z, X)` and `Res_{Z/B}(X)`. These need SchemeAndStackFoundations' algebraic spaces.
