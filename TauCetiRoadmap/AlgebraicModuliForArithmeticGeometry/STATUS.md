<!--tauceti-status:v1 {"roadmap":"AlgebraicModuliForArithmeticGeometry","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c","ts":"2026-12-28T10:20:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Grassmannian tangent sheaf, Plücker relations, twist cohomology on P(E), coherent Serre generation, very-ampleness criteria, Hilbert polynomials, Chow, incidence and Frobenius loci","state":"partial"},{"id":"Layer 2","remaining":"Hilb = Quot, Hom and Isom schemes, automorphism group schemes, the Grassmannian embedding of Quot, dévissage via Chow","state":"partial"},{"id":"Layer 3","remaining":"§3.3 chosen-pullback comparison, algebraic-space descent, sheaf property and algebraicity of relative Hom and Weil restriction","state":"partial"},{"id":"Layer 4","remaining":"the lifting gerbe as a banded gerbe, the H2 classification, neutral self-equivalences, root and finite-stage gerbes, affine normal quotients","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"the G-ring approximation theorems and common etale neighbourhoods of section 6.1","state":"partial"},{"id":"Layer 7","remaining":"everything on algebraic spaces: Artin's criteria, perfect-complex rank loci, Picard stacks and sheaves, analytification","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"the log de Rham complex and its tensor and Frobenius-splitting results, algebraic vanishing, numerical boundedness, the resolution comparisons","state":"partial"}],"readme_sha":"134357ee0c2bd4aab81d988cb6e7123a3cae999c6cda93639c7ac8b2ff064734","roadmap":"AlgebraicModuliForArithmeticGeometry","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c"}-->
# Status: AlgebraicModuliForArithmeticGeometry

This file documents the status of the AlgebraicModuliForArithmeticGeometry roadmap up until `aa5dd2c` (2026-12-28T10:20:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete. Layer 4's gerbe theory and Layer 1's parameter spaces are the most developed: Grassmannians and flag bundles are smooth, and the Plücker embedding and rank loci now exist. Layer 3 has started on relative Hom and Weil restriction. Layers 2, 6, 7 and 9 have first pieces, and Layers 5 and 8 have not begun.

### Named results

- **The Plücker embedding**: for every quasi-coherent E on every scheme, `G(k, E) → P(⋀ᵏ E)` is a closed immersion pulling `O(1)` back to the determinant of the universal quotient ([`isClosedImmersion_pluckerEmbedding`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Grassmannian/Relative/Plucker/ProjectiveBundle.html#AlgebraicGeometry.Scheme.Modules.isClosedImmersion_pluckerEmbedding)).
- **The functor of points of a rank locus**: a morphism factors through the locus where φ has rank at most r exactly when the pulled-back `(r+1)`-minors vanish, a scheme-theoretic and not a pointwise condition ([`existsUnique_comp_rankLocusι_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/VectorBundle/MinorsIdeal.html#AlgebraicGeometry.Scheme.Modules.Hom.existsUnique_comp_rankLocusι_iff)).
- **Smoothness of Grassmannians and flag bundles**: the Grassmannian of a vector bundle of constant rank n is smooth of relative dimension k(n−k) ([`smoothOfRelativeDimension_grassmannianToBase`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Grassmannian/Relative/Smooth.html#TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.smoothOfRelativeDimension_grassmannianToBase)), and flag bundles of vector bundles [are smooth too](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Schubert/RelativeFlag/Smooth.html#TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.smoothOfRelativeDimension_flagBundleToBase).
- **The neutralization equivalence**: an object x of an A-gerbe over the terminal object makes `y ↦ Isom(x|U, y)` a band-preserving equivalence with the stack of A-torsors (Olsson, Remark 31.5; [`neutralizationTorsorEquivalence`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/IsomTorsor/Neutralization.html#CategoryTheory.Pseudofunctor.AbelianBanding.neutralizationTorsorEquivalence)).
- **Faithful flatness of Hopf inclusions**: over any field, an injective map of commutative Hopf algebras is faithfully flat ([`faithfullyFlat_of_injective`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/CommHopfAlgCat/Injective.html#CommHopfAlgCat.Hom.faithfullyFlat_of_injective)).

### Notable definitions and infrastructure

- **Gerbes, bandings and lifts of torsors**: the [gerbe predicate](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/IsGerbe.html#CategoryTheory.Pseudofunctor.IsGerbe) and [abelian bandings](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/Banding.html#CategoryTheory.Pseudofunctor.AbelianBanding) support Isom torsors, change of band with its coherences, contracted sums, and the [stack of lifts](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/NonabelianCohomology/LiftingGerbe/Pseudofunctor.html#CategoryTheory.Sheaf.Torsor.isStack_liftingPseudofunctor) that carries §4.3's lifting gerbe.
- **Relative Hom and Weil restriction**: for a representable `Z → B`, the presheaves `Mor_B(Z, X)` and `Res_{Z/B}(X)` come with their universal properties, [base change](https://taucetiproject.org/docs/TauCeti/CategoryTheory/MorphismProperty/Representable/WeilRestriction.html#CategoryTheory.Functor.relativelyRepresentable.isPullback_weilRestriction) and the [cartesian square](https://taucetiproject.org/docs/TauCeti/CategoryTheory/MorphismProperty/Representable/WeilRestriction.html#CategoryTheory.Functor.relativelyRepresentable.isPullback_weilRestrictionToRelativeHom) relating them. These are the objects whose algebraicity §3.4 asks for.
- **Relative Grassmannians and projective bundles**: the [relative Grassmannian](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Grassmannian/Relative/Basic.html#AlgebraicGeometry.Scheme.Modules.grassmannian) of a quasi-coherent sheaf is proper and commutes with base change, and its rank-one case [is `P(E)`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Grassmannian/Relative/RankOne.html#AlgebraicGeometry.Scheme.Modules.grassmannianOneIso). Its [tangent space](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FunctorOfPoints/Infinitesimal/Tangent/Grassmannian.html#Module.Grassmannian.tangentSpaceLinearEquiv) at a point N is `Hom(N, Q)`, computed on the functor on algebras.

### Roadmap coverage

- **Layer 1** is partial.
  - Done: `P(E)` and its twists, Hilbert–Serre, basic relative very ampleness, coherent Grassmannians and `Gr_1(E) ≅ P(E)`, smoothness of Grassmannians and flag bundles, the Plücker embedding, and the rank locus.
  - Missing: the tangent sheaf `Hom(K, Q)` (only the algebra-level tangent space exists), the Plücker-relation description of the image, the cohomology of twists on `P(E)` (only vanishing statements are present), Serre generation for coherent sheaves (proved only for line bundles), the very-ampleness criteria, Hilbert polynomials of families, Chow parameters, and the incidence and Frobenius-stable loci.
- **Layer 4** is partial.
  - Done: gerbes, bands, change of band, contracted sums, BA, neutralization, and the stack of lifts.
  - Missing: the lifting gerbe as a kernel-banded gerbe, the `H²` classification, self-equivalences of neutral gerbes, root gerbes as gerbes, and §§4.4–4.5.
- **Layer 3** is partial.
  - Done: §3.2's coalgebra comparison, affine fpqc descent, and descent of finite presentation, finite local freeness and polarizations. The presheaf half of §3.4 is also done.
  - Missing: the §3.3 chosen-pullback comparison, descent for algebraic spaces, and §3.4's sheaf property, finite-source étale sections and algebraicity.
- **Layers 2, 6, 7 and 9** each have first pieces:
  - Layer 2: dévissage and a degree-d Hilbert functor.
  - Layer 6: the Artin approximation predicate.
  - Layer 7: a scheme Picard presheaf.
  - Layer 9: relative SNC divisors and Cartier separation.
- **Layers 5 and 8** are untouched.

## The frontier

- **The lifting gerbe** (§4.3): the lifts form a stack, exist locally and have the kernel as automorphisms. What remains is to show that this stack is a gerbe banded by the kernel. Root gerbes and the `H²` classification wait on it.
- **The Grassmannian tangent sheaf** (§1.3): the tangent space of the functor on algebras is `Hom(N, Q)`. What remains is to globalize this to `T = Hom(K, Q)` on `Gr_d(E)` with base change.
- **Incidence and Frobenius-stable loci** (§1.7): both are defined in the README through `rankLocus`, which has now landed. Note that `rankLocus` is stated for a quasi-coherent source and a finite locally free target.
- **Weil restriction as an algebraic space** (§3.4): the fppf sheaf property, finite-source étale sections and the algebraicity of `Mor_B(Z, X)` and `Res_{Z/B}(X)`. These need algebraic spaces from SchemeAndStackFoundations.
- **The chosen-pullback comparison** (§3.3): match tensor-overlap data with Mathlib's descent data on chosen affine pullbacks.
