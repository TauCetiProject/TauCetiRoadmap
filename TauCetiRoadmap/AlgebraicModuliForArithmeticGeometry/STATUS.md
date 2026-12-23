<!--tauceti-status:v1 {"roadmap":"AlgebraicModuliForArithmeticGeometry","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf","ts":"2026-12-22T12:04:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Grassmannian and flag smoothness, Gr_1(E) ≅ P(E), twist cohomology on P(E), Serre generation, very-ampleness criteria, Hilbert polynomials, Chow, rank and Frobenius loci","state":"partial"},{"id":"Layer 2","remaining":"Hilbert functors, Hom and Isom schemes, automorphism group schemes, the Grassmannian embedding of Quot, dévissage via Chow","state":"partial"},{"id":"Layer 3","remaining":"§3.3 chosen-pullback comparison, fpqc finite-locally-free descent, algebraic-space descent, relative Hom, Weil restriction, polarized descent","state":"partial"},{"id":"Layer 4","remaining":"the lifting gerbe as a stack, the H2 classification, change-of-band coherence, root and finite-stage gerbes, affine normal quotients","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"the G-ring approximation theorems and common etale neighbourhoods of section 6.1","state":"partial"},{"id":"Layer 7","remaining":"everything on algebraic spaces: Artin's criteria, rank loci, Picard stacks and sheaves, analytification","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"the log de Rham complex and its tensor and Frobenius-splitting results, algebraic vanishing, numerical boundedness, the resolution comparisons","state":"partial"}],"readme_sha":"7218bd488b99bf21ddb4c37e98077d8500ebf4f87504c3a5148de0a9ef10036e","roadmap":"AlgebraicModuliForArithmeticGeometry","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
# Status: AlgebraicModuliForArithmeticGeometry

This file documents the status of the AlgebraicModuliForArithmeticGeometry roadmap up until `4439b07` (2026-12-22T12:04:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete. Layer 4's gerbe theory is the most developed, now with the neutralization equivalence; Layer 1's Grassmannians and flag bundles are further along than earlier reports said. Layers 2, 3, 6, 7 and 9 are partial; Layers 5 and 8 have not begun.

### Named results

- **The neutralization equivalence**: an object x of an A-gerbe over the terminal object makes `y ↦ Isom(x|U, y)` a band-preserving equivalence with the stack of A-torsors, sending x to the trivial torsor (Olsson, Remark 31.5; [`neutralizationTorsorEquivalence`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/IsomTorsor/Neutralization.html#CategoryTheory.Pseudofunctor.AbelianBanding.neutralizationTorsorEquivalence)).
- **The universal property of change of band**: for `φ : A → B` and an A-gerbe F, precomposition with `F → φ_* F` is an equivalence from band-preserving morphisms `φ_* F → G` to φ-compatible morphisms `F → G` (Olsson, Theorem 31.7; [`changeBandUniversal`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/ChangeBand/Stackification.html#CategoryTheory.Pseudofunctor.AbelianBanding.changeBandUniversal)).
- **Faithful flatness of Hopf inclusions**: over any field, an injective map of commutative Hopf algebras is faithfully flat, with no further hypothesis ([`faithfullyFlat_of_injective`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/CommHopfAlgCat/Injective.html#CommHopfAlgCat.Hom.faithfullyFlat_of_injective)).
- **Coherent dévissage**: on a Noetherian scheme, a property of coherent modules holds for all of them if it is closed under two-out-of-three and witnessed on each irreducible closed subset ([`induction_isFinitePresentation`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/FinitePresentation/Devissage.html#AlgebraicGeometry.Scheme.Modules.induction_isFinitePresentation)).
- **The Hilbert–Serre theorem over Artinian coefficients**: a finitely generated graded module over a polynomial ring over an Artinian ring has Hilbert series `h(T)/(1−T)^e` with integral numerator ([`hilbertSerre`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/GradedModule/HilbertSerre.html#TauCeti.GradedModule.hilbertSerre)).

### Notable definitions and infrastructure

- **Gerbes, bandings and the classifying gerbe**: the [gerbe predicate](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/IsGerbe.html#CategoryTheory.Pseudofunctor.IsGerbe) and [abelian bandings](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/Banding.html#CategoryTheory.Pseudofunctor.AbelianBanding) support Isom torsors and the stackified change of band. The stack of A-torsors carries its [canonical banding by translation](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/NonabelianCohomology/Abelian/Banding.html#CategoryTheory.Sheaf.torsorPseudofunctorAbelianBanding).
- **Relative Grassmannians and flag bundles**: the [relative Grassmannian](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Grassmannian/Relative/Basic.html#AlgebraicGeometry.Scheme.Modules.grassmannian) of a quasi-coherent sheaf has a universal quotient. A morphism [classifies a rank-k quotient exactly when it pulls the universal quotient back to it](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Grassmannian/Relative/Classified.html#AlgebraicGeometry.Scheme.Modules.Hom.eq_grassmannianClassifyingHom_iff). It is [proper for finite-type sheaves](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Grassmannian/Relative/Properties.html#AlgebraicGeometry.Scheme.Modules.isProper_grassmannianToBase) and commutes with base change. The flag bundle is [a closed subscheme of the product of these Grassmannians](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Schubert/RelativeFlag/Product.html#AlgebraicGeometry.Scheme.Modules.isClosedImmersion_flagBundleToGrassmannianProduct), so most of §1.3's representability is in place.
- **The projective bundle**: [`projectiveBundle`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ProjectiveBundle/Basic.html#TauCeti.AlgebraicGeometry.ProjectiveBundles.projectiveBundle) builds `P(E) = Proj Sym(E)`, with integer twists and base change. A morphism [is the classifying map of an invertible quotient exactly when it pulls the tautological quotient back to it](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ProjectiveBundle/UniversalProperty.html#TauCeti.AlgebraicGeometry.ProjectiveBundles.projectiveBundle.eq_classifyingMap_iff).

### Roadmap coverage

- **Layer 4** is partial.
  - Done: gerbes, the intrinsic band, the equivalence theorem, change of band, BA with its band, and the neutralization equivalence. Lifts of torsors exist locally and have the kernel as automorphisms.
  - Missing: the lifting gerbe as a stack, the `H²` classification, self-equivalences of neutral gerbes, the change-of-band coherences, root and finite-stage gerbes, and affine normal quotients.
- **Layer 1** is partial.
  - Done: the projective bundle, basic relative very ampleness, Hilbert–Serre, representable coherent Grassmannians, and flag bundles closed in products of Grassmannians and projective over affine opens.
  - Partly done: Serre vanishing for twists is present [along closed immersions into projective space](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/HigherDirectImage/Projective.html#AlgebraicGeometry.Scheme.Hom.exists_isZero_higherDirectImage_tensor_pullback_twistingSheaf).
  - Missing: smoothness of Grassmannians and flags, `Gr_1(E) ≅ P(E)`, cohomology of twists on `P(E)`, Serre generation, the very-ampleness criteria, Hilbert polynomials, regularity, Chow parameters, and the rank, incidence and Frobenius loci. Of §1.7, only the coefficient transport of §1.7a is done.
- **Layer 3** is partial. Done: §3.2 and faithfully flat descent of finite presentation. Missing: the §3.3 chosen-pullback comparison, fpqc descent of finite local freeness, and §§3.4–3.5.
- **Layer 9** is partial. Done: relative SNC divisors and Cartier separation. Missing: the log de Rham complex, the vanishing results and numerical boundedness.
- **Layers 2, 6 and 7** each have one first piece: dévissage, the Artin approximation predicate and a scheme-level Picard presheaf.
- **Layers 5 and 8** are untouched.

## The frontier

- **The lifting gerbe** (§4.3): assemble the groupoids of lifts into a stack. Local existence, local isomorphism, the kernel band and the neutrality criterion are proved.
- **The `H²` classification** (§4.3): after the lifting gerbe, the injective boundary bijection and the class of a gerbe; torsors under injectives are already known to be trivial.
- **The chosen-pullback comparison** (§3.3): match tensor-overlap data with Mathlib's descent data on chosen affine pullbacks. `affineModuleDescentEquivalence` waits on this.
- **Root gerbes** (§4.3): the groupoids of n-th roots already form a pseudofunctor. What remains is to identify them with the Kummer lifting gerbe, so this waits on the lifting gerbe.
- **Smoothness of Grassmannians and flag bundles** (§1.3): prove `grassmannSmoothness` and the relative dimension of flag bundles for finite locally free E.
