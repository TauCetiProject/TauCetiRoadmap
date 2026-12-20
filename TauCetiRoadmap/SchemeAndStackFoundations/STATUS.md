<!--tauceti-status:v1 {"roadmap":"SchemeAndStackFoundations","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"non-affine finite-presentation descent along limits, Néron–Popescu (0.15), Nagata for complete local rings (0.20), excellent schemes (0.21), 0.23a, 0.25–0.26","state":"partial"},{"id":"Layer 1","remaining":"fppf descent of quasi-finite morphisms (1.2), étale quotient theorem (1.6), Artin's bootstrap (1.14a), Keel–Mori and most of 1.19–1.25","state":"partial"},{"id":"Layer 2","remaining":"étale and fppf Hilbert 90 (2.11), perfect generation and Tor-independent base change (2.18), duality from 2.19 on","state":"partial"},{"id":"Layer 3","remaining":"projectivity of proper curves (3.1), det and dual degrees and CM Serre duality (3.3), norms (3.5), 3.7, Omega^1 in 3.8","state":"partial"},{"id":"Layer 4","remaining":"formal smoothness beyond affine maps (4.1), Schlessinger's theorem (4.4), formal functions and Grothendieck existence (4.9–4.10), nc_to_snc (4.17)","state":"partial"},{"id":"Layer 5","remaining":"proper pushforward and flat pullback on Chow groups (5.2), first Chern class (5.3), Gysin maps (5.5) onward, Hodge index","state":"partial"}],"readme_sha":"a41f7af61e378d2977df47337f39d87cd2246e3e1b1c5ada87f97492efbbd14a","roadmap":"SchemeAndStackFoundations","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: SchemeAndStackFoundations

This file documents the status of the SchemeAndStackFoundations roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All six layers are partial, and none of the end theorems has been reached: Keel–Mori, Artin's bootstrap, coherent duality, Schlessinger's theorem, Grothendieck existence, de Jong's alterations and Grothendieck–Riemann–Roch are open. Layer 0 and the descent and Picard strands are the most developed.

### Named results

- **Absolute Noetherian approximation**: [every quasi-compact quasi-separated scheme is a cofiltered limit, with affine transition maps, of Noetherian schemes of finite presentation over `ℤ`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Limits/Noetherian/Absolute.html#AlgebraicGeometry.Scheme.exists_isLimit_noetherian) (§0.9).
- **Fpqc descent of quasi-coherent modules**: quasi-coherent modules [form a stack for the fpqc topology](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Descent/QuasicoherentSheaf/Fpqc.html#TauCeti.AlgebraicGeometry.Descent.qcohPseudofunctor_isStack_fpqcTopology). So do [line bundles and their isomorphisms](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LineBundle/PicardGroupoid/Descent.html#TauCeti.AlgebraicGeometry.picardGroupoidPseudofunctor_isStack_fpqcTopology).
- **The Picard group as Zariski cohomology of the units**: [`Pic(X) ≅ H¹(X_Zar, 𝒪_X^×)` as groups](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LineBundle/Zariski/Cohomology.html#TauCeti.AlgebraicGeometry.LineBundleClass.unitsH1MulEquiv): the Zariski part of Hilbert 90.
- **Curves are affine or proper**: [an integral separated scheme of dimension one, locally of finite type over a field, is affine or proper over it, and not both](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/AffineOrProper.html#AlgebraicGeometry.Scheme.isAffine_or_isProper) (§3.1).
- **Riemann–Roch on a surface, without the canonical class**: [`2χ(a) = 2χ(𝒪) + a · a + λ(a)`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/SurfaceIntersection/EulerCharacteristic.html#TauCeti.AlgebraicGeometry.Chow.two_mul_eulerCharBelow), where an additive form `λ` takes the place of `−K · a`.

### Notable definitions and infrastructure

- **Stacks, torsors and quotients.** Stackification has [its 2-categorical universal property](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/Stackification/Universal.html#TauCeti.Stack.stackificationUniversal). The [classifying stack `BG`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/ClassifyingStack.html#TauCeti.GroupScheme.classifyingStack) of a group scheme affine over the base and the [quotient stack of a groupoid](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/GroupoidObject/Quotient.html#TauCeti.Stack.quotient) are defined.
- **Derived categories of `𝒪_X`-modules.** `Rf_*` [preserves `D_QCoh`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Derived/DQCoh/DirectImage.html#AlgebraicGeometry.Scheme.Hom.totalDirectImage_mem_DQCoh) for qcqs `f`, and `D_QCoh` carries [its standard t-structure](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Derived/DQCoh/Basic.html#TauCeti.AlgebraicGeometry.Coherent.DQCoh.tStructure). Derived extension by zero gives [a distinguished Mayer–Vietoris triangle](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Derived/ExtensionByZero/MayerVietoris.html#AlgebraicGeometry.Scheme.Modules.derivedRestrictExtendByZeroTriangle_distinguished) for two opens.
- **Japanese, Nagata and excellent rings.** These are defined, and [a quasi-excellent ring is Nagata once its completions at maximal ideals are](https://taucetiproject.org/docs/TauCeti/RingTheory/RegularLocalRing/Nagata.html#TauCeti.Excellence.IsQuasiExcellentRing.isNagata_of_isNagata_adicCompletion).

### Roadmap coverage

- **Layer 0 (partial)** has relative Proj with base change (§0.3), Hartogs (§0.6) and linear Noether normalization (§0.7a). From §0.9 it has limits with affine transition maps and absolute Noetherian approximation, and from §0.8 it has [étale quasi-sections of smooth surjections](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Morphisms/Smooth/QuasiSection.html#AlgebraicGeometry.Smooth.exists_etale_surjective_comp_eq). It also has most of the henselization strand and §0.24. Still open:
  - descent of non-affine schemes of finite presentation to a finite stage;
  - Néron–Popescu (§0.15);
  - Nagata for complete local rings (§0.20);
  - G-rings under finite type and excellent schemes (§0.21);
  - §0.23a and §§0.25–0.26.
- **Layer 1 (partial)** has fpqc descent, algebraic-space presentations, [fibre products of algebraic spaces](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AlgebraicSpace/Pullback.html#TauCeti.AlgebraicGeometry.Spaces.isAlgebraicSpace_pullback) (§1.8), frame torsors (§1.15), most of §1.18, and quotient stacks as stackifications. Still open: §1.2, the étale quotient theorem (§1.6), Artin's bootstrap (§1.14a), and Keel–Mori with most of §§1.19–1.25.
- **Layer 2 (partial)** has Leray with [degeneration at `E₂`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/SheafCohomology/Leray/Degeneration.html#CategoryTheory.Functor.leraySpectralSequence_degeneratesAt_two), [Serre vanishing for ample line bundles](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/Ample.html#TauCeti.AlgebraicGeometry.InvertibleSheaf.eventually_subsingleton_cohomology_tensor_tensorPow_of_isAmple) and Kummer and Artin–Schreier exactness. It also has local cohomology (§2.7), Zariski Hilbert 90, and in §2.18 `Rf_*` on `D_QCoh`, its t-structure and derived tensor–Hom. Still open: the étale and fppf parts of Hilbert 90 (§2.11), perfect generation and Tor-independent base change (§2.18), and duality from §2.19 on.
- **Layer 3 (partial)** has genus invariance, the affine-or-proper dichotomy, `Pic(ℙⁿ) ≅ ℤ`, Picard excision and most of the degree API. It has [period and index](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/PicardFunctor/ComponentTorsor/Trivialization.html#TauCeti.AlgebraicGeometry.exists_isModHom_iso_picardComponent_iff) (§3.6), with rational `Picᵈ`-points as degree-`d` classes. Still open:
  - projectivity of non-regular proper curves;
  - degrees of determinants and duals;
  - Serre duality on Cohen–Macaulay curves (§3.3);
  - norms (§3.5), §3.7, and `Ω¹` in §3.8.
- **Layer 4 (partial)** has thickenings, `Spf`, [exactness of completion on affine Noetherian schemes](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicThickeningSystem/CoherentFormalModule/Exact.html#AlgebraicGeometry.Scheme.formalCompletion.shortExact_completionFunctor), regular schemes and normal crossings divisors. It also has Chow's lemma over an affine base and the definitions of §§4.2–4.4. Still open: §4.1 beyond affine maps, Schlessinger's theorem, formal functions, Grothendieck existence and `nc_to_snc`.
- **Layer 5 (partial)** has Chow groups with pushforward along closed immersions, localization, normal cones, Fulton's norm formula, and surface Riemann–Roch and adjunction without `K`. Still open: proper pushforward and flat pullback on Chow groups, Chern classes, Gysin maps, Hodge index.

## The frontier

- **Étale Hilbert 90 (§2.11).** The Zariski case is in. What remains is to identify Zariski, étale and fppf `H¹` with coefficients in `𝔾_m`.
- **Finite-presentation limits (§0.9).** Noetherian approximation is done. What remains is to descend non-affine finitely presented schemes and their properties to a finite stage and spread out.
- **Complete local rings are Nagata (§0.20).** Only [complete discrete valuation rings](https://taucetiproject.org/docs/TauCeti/RingTheory/DiscreteValuationRing/IntegralClosure/Basic.html#TauCeti.Ring.IsNagata.of_isAdicComplete) are done. The general case finishes "quasi-excellent rings are Nagata".
- **Proper pushforward on Chow groups (§5.2).** The norm formula for principal cycles is in place. Proper pushforward must still respect rational equivalence.
- **Schlessinger's theorem (§4.4).** Hulls and (H1), (H2) and (H4) are defined. What remains is (H3), the existence of hulls and the prorepresentability criterion.
