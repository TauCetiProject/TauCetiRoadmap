<!--tauceti-status:v1 {"roadmap":"SchemeAndStackFoundations","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf","ts":"2026-12-22T12:04:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"integral-point descent (0.9), Néron–Popescu (0.15), Nagata for complete local rings (0.20), G-ring permanence under finite type (0.21), 0.23a, 0.25–0.26","state":"partial"},{"id":"Layer 1","remaining":"fppf descent of quasi-finite morphisms (1.2), étale quotient theorem (1.6), Artin's bootstrap (1.14a), Keel–Mori and most of 1.19–1.25","state":"partial"},{"id":"Layer 2","remaining":"étale and fppf Hilbert 90 (2.11), perfect generation and Tor-independent base change (2.18), duality from 2.19 on","state":"partial"},{"id":"Layer 3","remaining":"dual degree and Cohen–Macaulay Serre duality (3.3), norms (3.5), 3.7, Omega^1 in 3.8","state":"partial"},{"id":"Layer 4","remaining":"formal smoothness beyond affine maps (4.1), Schlessinger's theorem (4.4), flattening and domination (4.12), Grothendieck existence (4.9–4.10), nc_to_snc","state":"partial"},{"id":"Layer 5","remaining":"flat pullback on Chow groups and the base-change square (5.2), first Chern class (5.3), Gysin maps (5.5) onward, Hodge index","state":"partial"}],"readme_sha":"a41f7af61e378d2977df47337f39d87cd2246e3e1b1c5ada87f97492efbbd14a","roadmap":"SchemeAndStackFoundations","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
# Status: SchemeAndStackFoundations

This file documents the status of the SchemeAndStackFoundations roadmap up until `4439b07` (2026-12-22T12:04:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All six layers are partial. None of the end theorems has been reached: Keel–Mori, Artin's bootstrap, coherent duality, Schlessinger's theorem, Grothendieck existence, de Jong's alterations and Grothendieck–Riemann–Roch are all open.

### Named results

- **Absolute Noetherian approximation**: [every quasi-compact quasi-separated scheme is a cofiltered limit, with affine transition maps, of Noetherian schemes of finite presentation over `ℤ`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Limits/Noetherian/Absolute.html#AlgebraicGeometry.Scheme.exists_isLimit_noetherian) (§0.9).
- **Fpqc descent of quasi-coherent modules**: quasi-coherent modules [form a stack for the fpqc topology](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Descent/QuasicoherentSheaf/Fpqc.html#TauCeti.AlgebraicGeometry.Descent.qcohPseudofunctor_isStack_fpqcTopology).
- **Chow's lemma**: [the general form](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow.html#TauCeti.AlgebraicGeometry.exists_chowModification), following Stacks Lemma 30.18.1. It replaces a version that needed an affine base (§4.12).
- **Proper curves are projective**: [an integral scheme of dimension one, proper over a field and possibly singular, is a closed subscheme of a projective space](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/Projectivity.html#AlgebraicGeometry.Scheme.isProjectiveOver_of_isCurveOver). Together with the affine-or-proper dichotomy, this settles §3.1.
- **Proper pushforward on Chow groups**: over a field, [pushforward of cycles preserves rational equivalence](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/ProperPushforward.html#TauCeti.AlgebraicGeometry.Chow.cyclesMap_mem_ratEquiv). This gives a functorial, degree-preserving [map of Chow groups](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/ProperPushforward.html#TauCeti.AlgebraicGeometry.Chow.ChowGroup.properPushforward) (§5.2).

### Notable definitions and infrastructure

- **Stacks, torsors and quotients.** Stackification of an arbitrary pseudofunctor [has its 2-categorical universal property](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/Stackification/OfPseudofunctor/Universal.html#TauCeti.Stack.stackificationOfPseudofunctorUniversal). It is specialised to [the associated fppf stack](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Stack/Stackification.html#TauCeti.AlgebraicGeometry.StackInGroupoids.stackification) of a groupoid-valued pseudofunctor on schemes. The [classifying stack `BG`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/ClassifyingStack.html#TauCeti.GroupScheme.classifyingStack) and quotient stacks of groupoids are built on this.
- **Derived categories of `𝒪_X`-modules.** `Rf_*` [preserves `D_QCoh`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Derived/DQCoh/DirectImage.html#AlgebraicGeometry.Scheme.Hom.totalDirectImage_mem_DQCoh) for qcqs `f`. On a locally Noetherian scheme, [`D_Coh`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Derived/DCoh.html#TauCeti.AlgebraicGeometry.Coherent.DCoh) and `D^b_Coh` are triangulated subcategories with induced t-structures.
- **Excellence.** Japanese, Nagata, J-2 and excellent rings are defined, and so are [excellent schemes](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Scheme/Excellent.html#TauCeti.AlgebraicGeometry.IsExcellentScheme). J-2 already passes to [algebras essentially of finite type](https://taucetiproject.org/docs/TauCeti/RingTheory/RegularLocalRing/J2.html#TauCeti.Excellence.IsJ2.of_essFiniteType).

### Roadmap coverage

- **Layer 0 (partial)** contains:
  - relative Proj, Hartogs and reflexive extension (§0.6), and linear Noether normalization;
  - Noetherian approximation and spreading out (§0.9);
  - étale quasi-sections, the henselization strand and excellent schemes.

  Still open are integral-point descent (§0.9), Néron–Popescu (§0.15), Nagata for complete local rings (§0.20), G-ring permanence under finite type (§0.21), §0.23a and §§0.25–0.26.
- **Layer 1 (partial)** contains:
  - fpqc descent;
  - fpqc descent of quasi-compactness, quasi-separatedness and finite type;
  - Galois descent of morphisms;
  - algebraic-space presentations, fibre products and étale-local properties;
  - stackification with its universal property, torsor gerbes and quotient stacks.

  Still open are §1.2, the étale quotient theorem (§1.6), Artin's bootstrap (§1.14a), and Keel–Mori with most of §§1.19–1.25.
- **Layer 2 (partial)** contains:
  - Leray, Serre vanishing, Kummer and Artin–Schreier exactness, and Zariski Hilbert 90;
  - cohomology with supports, local cohomology sheaves, and [depth read off from local cohomology](https://taucetiproject.org/docs/TauCeti/RingTheory/Depth/LocalCohomology.html#localCohomology.depth_eq_iff) (§2.7);
  - `D_Coh`.

  Still open are étale and fppf Hilbert 90 (§2.11), perfect generation and Tor-independent base change (§2.18), and duality from §2.19 on.
- **Layer 3 (partial)** contains:
  - §3.1 and `Pic(ℙⁿ) ≅ ℤ`;
  - period and index of genus-zero curves;
  - rational Picard points as Galois invariants over a separable closure;
  - [degree equals degree of the determinant](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/VectorBundle/Determinant/Degree.html#TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree_eq_eulerDegree_determinant_obj).

  Still open are the degree of the dual and Serre duality on Cohen–Macaulay curves (§3.3), norms (§3.5), §3.7, and `Ω¹` in §3.8.
- **Layer 4 (partial)** contains:
  - thickenings, `Spf`, and the definitions of §§4.2–4.4;
  - exact completion into the abelian category of coherent formal modules, for locally Noetherian schemes;
  - generic flatness for morphisms and modules, and Chow's lemma.

  Still open are §4.1 beyond affine maps, the hard direction of Schlessinger's theorem, flattening by blow-up and domination (§4.12), formal functions, Grothendieck existence and `nc_to_snc`.
- **Layer 5 (partial)** contains:
  - Chow groups with proper pushforward and the localization sequence;
  - flat pullback of cycles, including principal cycles;
  - normal cones and surface Riemann–Roch without `K`.

  Still open are flat pullback on Chow groups, Chern classes, Gysin maps and Hodge index.

## The frontier

- **Flat pullback on Chow groups (§5.2).** Cycles and principal cycles pull back along flat maps. What remains is preservation of rational equivalence and the base-change square with proper pushforward.
- **Schlessinger's theorem (§4.4).** Hulls are known to force (H2) and (H3), and prorepresentable functors have hulls. What remains is the converse: (H1)–(H3) give a hull, and the prorepresentability criterion.
- **Étale Hilbert 90 (§2.11).** The Zariski case is proved. What remains is to identify the étale and fppf `H¹` of `𝔾_m` with the Picard group.
- **Flattening and domination (§4.12).** Chow's lemma and generic flatness are proved. Raynaud–Gruson flattening by blow-up and the domination of modifications have not started.
- **Excellence under finite type (§0.21).** J-2 is stable under essentially finite-type algebras. G-rings, and so excellent rings and schemes, still need this permanence.
