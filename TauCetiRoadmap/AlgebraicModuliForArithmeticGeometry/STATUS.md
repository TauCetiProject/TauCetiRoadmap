<!--tauceti-status:v1 {"roadmap":"AlgebraicModuliForArithmeticGeometry","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760","ts":"2026-12-14T02:32:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"classifying-map uniqueness, twist cohomology and Serre theorems, coherent Grassmannians and flags, very-ample criteria, Hilbert polynomials, regularity, Chow, determinantal loci","state":"partial"},{"id":"Layer 2","remaining":"Hilbert functors, Hom and Isom schemes, automorphism group schemes, the Grassmannian embedding of Quot, dévissage via Chow","state":"partial"},{"id":"Layer 3","remaining":"canonical overlap comparison, §3.3 chosen-pullback descent, fpqc finite-locally-free descent, algebraic-space descent, relative Hom, Weil restriction, polarized descent","state":"partial"},{"id":"Layer 4","remaining":"stackified change of band, lifting gerbes and the H2 classification, root gerbes, finite-stage gerbes, affine normal quotients and gerbe images","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"the G-ring approximation theorems and common etale neighbourhoods of section 6.1","state":"partial"},{"id":"Layer 7","remaining":"everything on algebraic spaces: Artin's criteria, rank loci, Picard stacks and sheaves, analytification","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"1c8733ad6d09f41533ea1dd1ff671a2996bcd9fecf41df990c08aad4ad684c87","roadmap":"AlgebraicModuliForArithmeticGeometry","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760"}-->
# Status: AlgebraicModuliForArithmeticGeometry

This file documents the status of the AlgebraicModuliForArithmeticGeometry roadmap up until `2255146` (2026-12-14T02:32:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete. The most developed parts are the gerbe theory of Layer 4 and the projective bundle of Layer 1. Layer 3 now has its affine overlap–coalgebra comparison together with several finiteness-descent results. Rigidification (Layer 5), framed deformations (Layer 8) and resolution (Layer 9) have not begun.

### Named results

- **Faithful flatness of Hopf inclusions** — over any field, an injective map of commutative Hopf algebras is faithfully flat, with no finite-type, reducedness or characteristic hypothesis. The full §4.22 target ([`faithfullyFlat_of_injective`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/CommHopfAlgCat/Injective.html#CommHopfAlgCat.Hom.faithfullyFlat_of_injective)).
- **Band-preserving morphisms of gerbes are equivalences** — Olsson's Lemma 31.3, proved on an arbitrary site ([`BandedMorphism.equivalence`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/Gerbe/Equivalence.html#CategoryTheory.Pseudofunctor.BandedMorphism.equivalence)).
- **Coherent dévissage** — on a Noetherian scheme, a property of coherent modules that holds for zero, satisfies two-out-of-three in short exact sequences and is witnessed on each irreducible closed subset holds for all of them ([`induction_isFinitePresentation`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/FinitePresentation/Devissage.html#AlgebraicGeometry.Scheme.Modules.induction_isFinitePresentation)).
- **Overlap descent data are scalar-extension coalgebras** — for any R-algebra S, with no flatness hypothesis, modules with a cocycle-satisfying isomorphism `N ⊗_R S ≃ S ⊗_R N` form a category equivalent to the coalgebras for the comonad `S ⊗_R –`, with the coaction `n ↦ θ(n ⊗ 1)` ([`coalgebraEquivalence`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/TensorOverlap.html#TauCeti.ModuleOverlapDatum.coalgebraEquivalence)).
- **The Hilbert–Serre theorem over Artinian coefficients** — a finitely generated graded module over a polynomial ring over an Artinian ring has Hilbert series `h(T)/(1−T)^e` with integral numerator ([`hilbertSerre`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/GradedModule/HilbertSerre.html#TauCeti.GradedModule.hilbertSerre)).

### Notable definitions and infrastructure

- **Gerbes, bandings and change of band** — the [gerbe predicate](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/IsGerbe.html#CategoryTheory.Pseudofunctor.IsGerbe) and [abelian bandings](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/Banding.html#CategoryTheory.Pseudofunctor.AbelianBanding) come with Isom torsors, Hom sheaves and the intrinsic band. They support a [change-of-band prestack](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/ChangeBand/Prestack.html#CategoryTheory.Pseudofunctor.AbelianBanding.changeBandPrestack), on which the `H²` classification would be built.
- **The projective bundle with all integer twists** — [`projectiveBundle`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ProjectiveBundle/Basic.html#TauCeti.AlgebraicGeometry.ProjectiveBundles.projectiveBundle) builds `P(E) = Proj Sym(E)` and comes with:
  - base change, both the [cartesian square](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ProjectiveBundle/BaseChange.html#TauCeti.AlgebraicGeometry.ProjectiveBundles.projectiveBundle.isPullback) and the compatibility of the twists;
  - a [classifying map](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ProjectiveBundle/Classifying.html#TauCeti.AlgebraicGeometry.ProjectiveBundles.projectiveBundle.classifyingMap) for invertible quotients;
  - `O(m) ⊗ O(n) ≅ O(m + n)`.
- **Relative very ampleness** — [`IsRelativelyVeryAmple`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ProjectiveBundle/VeryAmple.html#TauCeti.AlgebraicGeometry.ProjectiveBundles.IsRelativelyVeryAmple) says that L is `i*O(1)` for an immersion i into some `P(E)`. It is stable under base change, and for proper maps the immersion can be taken closed.

### Roadmap coverage

**Layer 1** is partial.
- Done: the projective bundle with its base change and classifying map, the coherence of its twists, the basics of relative very ampleness, and Hilbert–Serre.
- Missing: uniqueness of the classifying map; the cohomology of twists and Serre's theorems (§1.2); coherent Grassmannians and flags (§1.3); the very-ampleness criteria; Hilbert polynomials and regularity; Chow parameters; determinantal loci.

**Layer 3** is partial.
- Done: the §3.2 overlap–coalgebra equivalence and descent of finite presentation along faithfully flat maps ([`of_finitePresentation_tensorProduct_of_faithfullyFlat`](https://taucetiproject.org/docs/TauCeti/RingTheory/Finiteness/Descent.html#Module.FinitePresentation.of_finitePresentation_tensorProduct_of_faithfullyFlat)).
- Partly done: finite local freeness descends along faithfully flat affine maps, but invertibility is the only case that descends along fpqc covers ([fpqc descent of invertible sheaves](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Descent/FiniteLocallyFreeSheaf/Fpqc.html#TauCeti.AlgebraicGeometry.Descent.exists_invertibleSheaf_nonempty_iso_of_mem_fpqcTopology)).
- Missing: the canonical overlap comparison, the §3.3 chosen-pullback comparisons, algebraic-space descent, relative Hom, Weil restriction and polarized descent.

**Layer 4** is partial.
- Done: gerbes, neutralizations, relative gerbes, the intrinsic band, the equivalence theorem and the Hopf theorem.
- Groundwork: the groupoid of lifts of a torsor, with its automorphisms identified with sections of the kernel.
- Missing: the stackified change of band, lifting gerbes as gerbes, the `H²` classification, root gerbes, finite-stage gerbes and affine normal quotients.

**Layers 2, 6 and 7** have only first pieces:
- Layer 2 has dévissage.
- Layer 6 has the Artin approximation predicate.
- Layer 7 has a scheme-level Picard presheaf.

**Layers 5, 8 and 9** are untouched.

## The frontier

- **The canonical overlap and the chosen-pullback comparison** (§§3.2–3.3): build the canonical overlap on `S ⊗_R M` and match it with Mathlib's comparison functor, then identify overlap data with Mathlib's singleton descent data. Faithfully flat module descent already exists in another formulation ([`moduleFamily_isEquivalence_toDescentData_of_faithfullyFlat`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FunctorOfPoints/Module/FaithfullyFlatDescent.html#TauCeti.CommAlgCat.moduleFamily_isEquivalence_toDescentData_of_faithfullyFlat)), but the roadmap's `affineModuleDescentEquivalence` with the explicit equalizer inverse waits on these comparisons.
- **Uniqueness of the classifying map** (§1.1): prove that a map over S is the classifying map of q exactly when it pulls the tautological quotient back to q.
- **Change of band and lifting gerbes** (§4.3): stackify the change-of-band prestack, then prove that it is a B-gerbe with the expected universal property. Promote the groupoid of lifts to an A-gerbe.
- **Affine normal quotients** (§4.22): `affineNormalQuotient` and `affineGerbeImage` are unblocked, because Hopf inclusions are now known to be faithfully flat.
- **Very-ampleness criteria** (§1.4): the evaluation criterion and `amplePowersAndFixedTwists`. The second needs `relativeSerre` from §1.2, which has not started.
