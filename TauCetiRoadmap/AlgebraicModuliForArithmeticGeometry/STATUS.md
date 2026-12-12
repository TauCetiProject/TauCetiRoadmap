<!--tauceti-status:v1 {"roadmap":"AlgebraicModuliForArithmeticGeometry","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871","ts":"2026-12-06T19:17:05Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"classifying-map uniqueness and base change of P(E), twist coherence, coherent Grassmannians and flags, cohomology, regularity, Chow parameters, determinantal loci","state":"partial"},{"id":"Layer 2","remaining":"Hilbert functors, Hom and Isom schemes, automorphism group schemes, the Grassmannian embedding of Quot, dévissage via Chow","state":"partial"},{"id":"Layer 3","remaining":"the roadmap's overlap and chosen-pullback comparisons, algebraic-space descent, relative Hom and Weil restriction, polarized descent","state":"partial"},{"id":"Layer 4","remaining":"stackified change of band, lifting gerbes and the H2 classification, root gerbes; Hopf flatness without char 0 or reducedness; finite-stage gerbes","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"the G-ring approximation theorems and common etale neighbourhoods of section 6.1","state":"partial"},{"id":"Layer 7","remaining":"everything on algebraic spaces: Artin's criteria, rank loci, Picard stacks and sheaves, analytification","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"56b73b7f961289372189450789ec251214d3c493d5defba429b241db39c0b55f","roadmap":"AlgebraicModuliForArithmeticGeometry","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871"}-->
# Status: AlgebraicModuliForArithmeticGeometry

This file documents the status of the AlgebraicModuliForArithmeticGeometry roadmap up until `c1b405a` (2026-12-06T19:17:05Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete. The gerbe theory of Layer 4 is the most developed. Layers 1, 2, 3, 6 and 7 each have their first pieces, with Layer 2 starting through coherent dévissage. Rigidification (Layer 5), framed deformations (Layer 8) and the resolution and boundedness inputs of Layer 9 have not begun.

### Named results

- **Coherent dévissage** — on a Noetherian scheme, a property of finitely presented modules holds for every coherent module if it holds for zero, satisfies two-out-of-three in short exact sequences, and on each irreducible closed subset holds for some module supported exactly there with length one at the generic point ([`induction_isFinitePresentation`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/FinitePresentation/Devissage.html#AlgebraicGeometry.Scheme.Modules.induction_isFinitePresentation)) (§2.3).
- **The Hilbert–Serre theorem over Artinian coefficients** — a finitely generated graded module over a polynomial ring over an Artinian ring has finite-length graded pieces, Hilbert series `h(T)/(1−T)^e` with integral numerator, and lengths eventually given by a rational polynomial ([`GradedModule.hilbertSerre`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/GradedModule/HilbertSerre.html#TauCeti.GradedModule.hilbertSerre)) (§1.5).
- **Faithful flatness of Hopf inclusions, in characteristic zero** — over a field of characteristic zero every injective map of commutative Hopf algebras is faithfully flat, with no finite-type hypothesis ([`faithfullyFlat_of_injective_of_charZero`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/CommHopfAlgCat/Injective.html#TauCeti.CommHopfAlgCat.faithfullyFlat_of_injective_of_charZero)); the same holds in any characteristic when the source is [geometrically reduced](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/CommHopfAlgCat/Injective.html#TauCeti.CommHopfAlgCat.faithfullyFlat_of_injective_of_isGeometricallyReduced).
- **Band-preserving morphisms of gerbes are equivalences** — Olsson's Lemma 31.3, on an arbitrary site, for gerbes as `Cat`-valued pseudofunctors ([`BandedMorphism.equivalence`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/Gerbe/Equivalence.html#CategoryTheory.Pseudofunctor.BandedMorphism.equivalence)).
- **The intrinsic band** — a gerbe whose automorphism groups are abelian is banded by the sheaf of its intrinsic central sections ([`IntrinsicBandSections.banding`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/BandCenter/IntrinsicBand.html#CategoryTheory.Pseudofunctor.IntrinsicBandSections.banding)).

### Notable definitions and infrastructure

- **Gerbes, bandings and change of band** — the [gerbe predicate](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/IsGerbe.html#CategoryTheory.Pseudofunctor.IsGerbe) and [abelian bandings](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/Banding.html#CategoryTheory.Pseudofunctor.AbelianBanding), together with Isom torsors and Hom sheaves, now support a [change-of-band prestack](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/ChangeBand/Prestack.html#CategoryTheory.Pseudofunctor.AbelianBanding.changeBandPrestack) with its induced banding. Bandings also [pass to stackification](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/Banding/Stackification.html#CategoryTheory.Pseudofunctor.AbelianBanding.stackification).
- **The projective bundle and its classifying map** — [`projectiveBundle`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ProjectiveBundle/Basic.html#TauCeti.AlgebraicGeometry.ProjectiveBundles.projectiveBundle) builds `P(E) = Proj Sym(E)` in the quotient convention, with integer twists and a surjective tautological quotient. The [classifying map](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ProjectiveBundle/Classifying.html#TauCeti.AlgebraicGeometry.ProjectiveBundles.projectiveBundle.classifyingMap) of an invertible quotient `f*E → L` lies over f. Along the corresponding section, the tautological quotient pulls back to the given one.
- **The contracted product of torsors** — torsors under a sheaf of commutative groups form a [symmetric monoidal category](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/NonabelianCohomology/Abelian/ContractedProduct.html#CategoryTheory.Sheaf.Torsor.instSymmetricCategory), and their classes a [commutative monoid](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/NonabelianCohomology/Abelian/ContractedProduct.html#CategoryTheory.Sheaf.NonabelianH1.instCommMonoid). Change of band and the additivity of torsor classes are built on it.

### Roadmap coverage

**Layer 4** is partial. Gerbes, bandings, neutralizations, relative gerbes, the intrinsic band, the equivalence theorem and much of the Isom and Hom sheaf machinery are in place. Change of band exists only at the prestack stage. The Hopf faithful-flatness theorem of §4.22 holds only in characteristic zero or for a geometrically reduced source. Still missing are the stackified change of band, lifting gerbes, the `H²` classification, root gerbes and the cofiltered finite-stage material.

**Layer 1** is partial. The projective bundle, its classifying map and the Hilbert–Serre theorem are done. Still missing are uniqueness of classifying maps, base change of `P(E)`, twist coherence, coherent Grassmannians and flags, cohomology of projective space, regularity, Chow parameters and determinantal loci.

**Layer 2** is partial: of its targets, only coherent dévissage (§2.3) is proved.

**Layer 6** is partial: the approximation predicate of §6.0 is done, but none of the §6.1 theorems.

**Layers 3 and 7** are partial only through library work under other names: fpqc descent of quasi-coherent and invertible modules on schemes, and a scheme-level relative Picard presheaf. Nothing on algebraic spaces or Artin's criteria exists.

**Layers 5, 8 and 9** are untouched.

## The frontier

- **Change of band** (§4.3) — stackify the change-of-band prestack, using the stackified banding that already exists. Then prove that it is a B-gerbe, that it is universal for band-compatible morphisms, and that `v_*(u_*F) ≃ (v∘u)_*F`. Lifting gerbes and the `H²` classification follow, needing contracted product to match addition in derived `H¹`.
- **The projective bundle's universal property** (§1.1) — prove that a map over S is the classifying map exactly when it pulls back the tautological quotient correctly. Also prove `P_T(f*E) ≅ P(E) ×_S T` and the base-change and tensor coherence of the integer twists. `rankOneGrassmannComparison` additionally needs `coherentGrassmannian`.
- **Dévissage via Chow and the Hom schemes** (§§2.1–2.3) — `devissageViaChow` needs Chow's lemma and relative Serre vanishing from SchemeAndStackFoundations §§4.12 and 2.6. The Hilbert functor and `homAndIsomSchemes` rest on that roadmap's §4.14 Hilbert and Quot schemes.
- **Hopf inclusions in positive characteristic** (§4.22) — remove the characteristic-zero or geometric-reducedness hypothesis; the reduction to finitely generated Hopf subalgebras is proved.
- **Hilbert polynomials in families** (§1.5) — `hilbertPolynomial`, `familyHilbertPolynomials` and Castelnuovo–Mumford regularity, building on Hilbert–Serre.
