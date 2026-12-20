<!--tauceti-status:v1 {"roadmap":"AlgebraicModuliForArithmeticGeometry","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"twist cohomology and Serre theorems, coherent Grassmannian representability, very-ample criteria, Hilbert polynomials, regularity, Chow, determinantal loci","state":"partial"},{"id":"Layer 2","remaining":"Hilbert functors, Hom and Isom schemes, automorphism group schemes, the Grassmannian embedding of Quot, dévissage via Chow","state":"partial"},{"id":"Layer 3","remaining":"§3.3 chosen-pullback comparison, fpqc finite-locally-free descent, algebraic-space descent, relative Hom, Weil restriction, polarized descent","state":"partial"},{"id":"Layer 4","remaining":"change-of-band coherence, the neutralization equivalence, lifting gerbes and the H2 classification, root and finite-stage gerbes, affine normal quotients","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"the G-ring approximation theorems and common etale neighbourhoods of section 6.1","state":"partial"},{"id":"Layer 7","remaining":"everything on algebraic spaces: Artin's criteria, rank loci, Picard stacks and sheaves, analytification","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"the log de Rham complex and its tensor and Frobenius-splitting results, algebraic vanishing, numerical boundedness, the resolution comparisons","state":"partial"}],"readme_sha":"7218bd488b99bf21ddb4c37e98077d8500ebf4f87504c3a5148de0a9ef10036e","roadmap":"AlgebraicModuliForArithmeticGeometry","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: AlgebraicModuliForArithmeticGeometry

This file documents the status of the AlgebraicModuliForArithmeticGeometry roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete. The most developed part is Layer 4's gerbe theory: change of band is in place, and the torsor stack BA now has its canonical band. Layers 1, 2, 3, 6, 7 and 9 each have partial results; in Layer 3 the overlap–coalgebra comparison is finished, including the canonical datum. Rigidification (Layer 5) and framed deformations (Layer 8) have not begun.

### Named results

- **Faithful flatness of Hopf inclusions**: over any field, an injective map of commutative Hopf algebras is faithfully flat, with no finite-type, reducedness or characteristic hypothesis ([`faithfullyFlat_of_injective`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/CommHopfAlgCat/Injective.html#CommHopfAlgCat.Hom.faithfullyFlat_of_injective)).
- **The universal property of change of band**: for `φ : A → B` and an A-gerbe F, precomposition with `F → φ_* F` is an equivalence from band-preserving morphisms `φ_* F → G` to φ-compatible morphisms `F → G`. This is Olsson's Theorem 31.7 ([`changeBandUniversal`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/ChangeBand/Stackification.html#CategoryTheory.Pseudofunctor.AbelianBanding.changeBandUniversal)).
- **Band-preserving morphisms of gerbes are equivalences**: Olsson's Lemma 31.3, on an arbitrary site ([`BandedMorphism.equivalence`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/Gerbe/Equivalence.html#CategoryTheory.Pseudofunctor.BandedMorphism.equivalence)).
- **Coherent dévissage**: on a Noetherian scheme, a property of coherent modules holds for all of them if it holds for zero, satisfies two-out-of-three in short exact sequences and is witnessed on each irreducible closed subset ([`induction_isFinitePresentation`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/FinitePresentation/Devissage.html#AlgebraicGeometry.Scheme.Modules.induction_isFinitePresentation)).
- **The Hilbert–Serre theorem over Artinian coefficients**: a finitely generated graded module over a polynomial ring over an Artinian ring has Hilbert series `h(T)/(1−T)^e` with integral numerator ([`hilbertSerre`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/GradedModule/HilbertSerre.html#TauCeti.GradedModule.hilbertSerre)).

### Notable definitions and infrastructure

- **Gerbes, bandings and the classifying gerbe**: the [gerbe predicate](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/IsGerbe.html#CategoryTheory.Pseudofunctor.IsGerbe) and [abelian bandings](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/Banding.html#CategoryTheory.Pseudofunctor.AbelianBanding) come with Isom torsors, Hom sheaves, neutralizations and the stackified change of band. The stack of A-torsors is a gerbe with its [canonical A-banding by translation](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/NonabelianCohomology/Abelian/Banding.html#CategoryTheory.Sheaf.torsorPseudofunctorAbelianBanding) (Olsson, Lemma 31.4), so the neutralization equivalence now has its target.
- **The projective bundle and its universal property**: [`projectiveBundle`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ProjectiveBundle/Basic.html#TauCeti.AlgebraicGeometry.ProjectiveBundles.projectiveBundle) builds `P(E) = Proj Sym(E)` with all integer twists and base change. A morphism over the base [is the classifying map of an invertible quotient q exactly when it pulls the tautological quotient back to q](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ProjectiveBundle/UniversalProperty.html#TauCeti.AlgebraicGeometry.ProjectiveBundles.projectiveBundle.eq_classifyingMap_iff).
- **Tensor-overlap descent data**: the [overlap–coalgebra equivalence](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/TensorOverlap.html#TauCeti.ModuleOverlapDatum.coalgebraEquivalence) holds for any `R → S`. The [canonical datum](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/TensorOverlap.html#TauCeti.ModuleOverlapDatum.canonical) on `S ⊗_R M` is identified with Mathlib's comparison coalgebra.

### Roadmap coverage

- **Layer 4** is partial. Done:
  - gerbes and relative gerbes, the intrinsic band, the equivalence theorem and the Hopf theorem;
  - change of band with its universal property;
  - BA with its canonical band;
  - neutralizations as objects.

  Lifts of a torsor exist locally, are locally isomorphic and have the kernel as automorphisms, but do not yet form a stack. Missing: the coherences `v_*(u_*F) ≃ (v∘u)_*F`, the neutralization equivalence, lifting gerbes, the `H²` classification, root gerbes, finite-stage gerbes and affine normal quotients.
- **Layer 3** is partial. Done: §3.2 and faithfully flat descent of finite presentation. Missing: the §3.3 chosen-pullback comparison, fpqc descent of finite local freeness, algebraic-space descent, relative Hom, Weil restriction and polarized descent.
- **Layer 1** is partial. Done: the projective bundle with its universal property, the basics of relative very ampleness, and Hilbert–Serre. The library has a [flag-bundle scheme](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Schubert/RelativeFlag/Basic.html#AlgebraicGeometry.Scheme.Modules.flagBundle) from elsewhere, but not the roadmap's representability of coherent Grassmannians and flags. Missing: the cohomology of twists and Serre's theorems, the very-ampleness criteria, Hilbert polynomials, regularity, Chow parameters and determinantal loci.
- **Layer 9** is partial: relative SNC divisors and Cartier separation on blowups are done; the log de Rham complex, vanishing and numerical boundedness have not begun.
- **Layers 2, 6 and 7** have one first piece each: dévissage, the Artin approximation predicate and a scheme-level Picard presheaf. **Layers 5 and 8** are untouched.

## The frontier

- **The neutralization equivalence** (§4.3): for a neutralization x, the map `y ↦ Isom(x|U, y)` should give a band-preserving equivalence F ≃ BA. BA's banding and the equivalence theorem are both in place.
- **The chosen-pullback comparison** (§3.3): match tensor-overlap data with Mathlib's descent data on chosen affine pullbacks. `affineModuleDescentEquivalence` waits on this.
- **Lifting gerbes and the `H²` classification** (§4.3): assemble the groupoids of lifts into a stack, since the local gerbe axioms and the kernel band are proved. Then classify gerbes through change of band into an injective.
- **Change-of-band coherence** (§4.3): the identity comparison exists at the level of Isom torsors, but `v_*(u_*F) ≃ (v∘u)_*F` and `id_*F ≃ F` for the stackified gerbes have not landed.
- **Affine normal quotients** (§4.22) are unblocked by faithful flatness of Hopf inclusions. The **log de Rham complex** (§9.10) has its relative SNC hypothesis in place, but it still needs the logarithmic differentials of CrystallineCohomology §CR.5.
