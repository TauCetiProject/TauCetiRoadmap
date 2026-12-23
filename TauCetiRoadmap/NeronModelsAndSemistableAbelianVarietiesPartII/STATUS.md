<!--tauceti-status:v1 {"roadmap":"NeronModelsAndSemistableAbelianVarietiesPartII","to_sha":"e615ac61a44bf1f2784c9f056ba69b98363710c5","ts":"2026-12-15T10:12:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"global Ferrand (1.5), flat base change (1.6), line bundles (1.8), algebraic spaces (1.9-1.11), conductor pushout (1.18-1.19, 1.28-1.34), subscheme base change (1.35-1.42)","state":"partial"},{"id":"Layer 2","remaining":"fibre divisors and Kodaira geometry (2.2-2.14), Lang-based points and five-class theorem (2.15-2.22), full 2.25, pinched curves (2.26-2.62)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"7634ad7e8f54b91f02e8c4bbd4762e56f57e464a50f711c02db0084d812bd57c","roadmap":"NeronModelsAndSemistableAbelianVarietiesPartII","to_sha":"e615ac61a44bf1f2784c9f056ba69b98363710c5"}-->
# Status: NeronModelsAndSemistableAbelianVarietiesPartII

This file documents the status of the NeronModelsAndSemistableAbelianVarietiesPartII roadmap up until `e615ac6` (2026-12-15T10:12:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work has reached only Layers 1 and 2, and both are partial. Layer 1 has the affine theory: Ferrand's affine pinch as a geometric and categorical pushout of schemes, plus a conductor ideal sheaf that is reconstructed and well behaved on affine opens. The global Ferrand theorem, pinching of algebraic spaces and the global conductor pushout are still open. Layer 2 has the equation-level classification over F₂, the matrix core of Kodaira's classification and a definition of genus-one fibrations, but none of the fibre geometry. Layers 3–7 have not begun.

### Named results

- **The affine Ferrand pushout** — for a surjective ring map B → C and any ring map D → C, Spec(B ×_C D) is the geometric pushout of Spec B ← Spec C → Spec D: its space is the topological pushout and its structure sheaf the fibre product of direct images. Hence it is a pushout in all schemes ([`RingHom.isGeometricPushout_SpecMap_pullback`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Gluing/AffinePushout/UniversalProperty.html#RingHom.isGeometricPushout_SpecMap_pullback), [`RingHom.isPushout_SpecMap_pullback`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Gluing/AffinePushout/UniversalProperty.html#RingHom.isPushout_SpecMap_pullback)).
- **Dominance through the conductor square** — a finite morphism is scheme-theoretically dominant exactly when, over every affine open of the target, its section rings and those of the two conductor subschemes form a pullback ([`AlgebraicGeometry.Scheme.Hom.isSchemeTheoreticallyDominant_iff_isPullback_conductorSubschemeMap_appLE`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/IdealSheaf/Conductor/Sections.html#AlgebraicGeometry.Scheme.Hom.isSchemeTheoreticallyDominant_iff_isPullback_conductorSubschemeMap_appLE)).
- **The conductor as an annihilator** — the conductor of a finite morphism is the annihilator of the cokernel of 𝒪_Y → f_*𝒪_X ([`AlgebraicGeometry.Scheme.Hom.annihilator_cokernel_unitToPushforwardObjUnit`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/IdealSheaf/Conductor/Cokernel.html#AlgebraicGeometry.Scheme.Hom.annihilator_cokernel_unitToPushforwardObjUnit), [`TauCeti.Algebra.conductor_eq_annihilator`](https://taucetiproject.org/docs/TauCeti/RingTheory/Conductor.html#TauCeti.Algebra.conductor_eq_annihilator)).
- **The affine matrix classification** — a connected symmetric integer matrix with diagonal −2 and nonnegative off-diagonal entries, killing a positive vector of gcd one, is the negative Cartan matrix of an affine simply-laced diagram, with that vector as its marks ([`Matrix.exists_affineDynkinType_of_mulVec_eq_zero`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/AffineDynkinType/Classification.html#Matrix.exists_affineDynkinType_of_mulVec_eq_zero)).
- **Point counts classify elliptic equations over F₂** — every elliptic Weierstrass equation over F₂ is carried by a change of variables onto exactly one of five models, the one with the same number of points ([`WeierstrassCurve.existsUnique_variableChange_smul_eq_F2Model`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/BinaryModels.html#WeierstrassCurve.existsUnique_variableChange_smul_eq_F2Model)).

### Notable definitions and infrastructure

- The [geometric pushout](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Limits/GeometricPushout.html#TauCeti.AlgebraicGeometry.IsGeometricPushout) of schemes is the roadmap's §1.1 predicate. It implies the categorical pushout, restricts to opens and [is local on the target](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Limits/GeometricPushout.html#TauCeti.AlgebraicGeometry.IsGeometricPushout.of_iSup_eq_top). So global Ferrand existence can be checked chart by chart.
- The [conductor ideal sheaf](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/IdealSheaf/Conductor/Basic.html#AlgebraicGeometry.Scheme.Hom.conductor) of a finite morphism [commutes with flat base change](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/IdealSheaf/Conductor/BaseChange.html#AlgebraicGeometry.Scheme.Hom.conductor_eq_comap_of_isPullback). Its ring-level counterpart commutes with [localization](https://taucetiproject.org/docs/TauCeti/RingTheory/Conductor.html#TauCeti.Algebra.conductor_eq_map) and [flat scalar extension](https://taucetiproject.org/docs/TauCeti/RingTheory/Conductor.html#TauCeti.Algebra.conductor_eq_map_of_flat).
- A [genus-one fibration](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GenusOneFibration/Basic.html#TauCeti.GenusOneFibration) over a curve, with elliptic, quasielliptic and relatively minimal predicates, is the object of Kodaira's fibre theory in Layer 2.

### Roadmap coverage

**Layer 1** is partial. In the tree are:
- §1.1 for schemes; the algebraic-space version is not;
- §1.2 and §1.4;
- §1.3 as a geometric and categorical pushout;
- §1.12–1.17 and §1.21;
- §1.26 and §1.27;
- the ideal-sheaf equality in §1.20.

For §1.3, the flat-module patching equivalence was not found. [Milnor patching](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FiniteProjective/Patching.html#RingHom.patchingEquivalence) for finitely generated projective modules is in the tree.

Still open after searching:
- global Ferrand existence (§1.5);
- flat base change of geometric squares (§1.6);
- line-bundle patching (§1.8);
- algebraic-space pinching (§1.9–1.11);
- the conductor square as a pushout (§1.18–1.19, §1.28–1.34);
- the conductor-subscheme base-change isomorphisms (§1.35–1.42).

**Layer 2** is partial. In the tree are:
- §2.23 and §2.24;
- the four-point case of §2.25;
- the matrix classification inside §2.5;
- the definition in §2.1. It is not clear whether its localization to the existing DVR model is established.

Fibre divisors and the Kodaira geometry (§2.2–2.14), rational points and the five-class theorem (§2.15–2.22), and the pinched-curve constructions (§2.26–2.62) are open.

**Layers 3–7** are untouched.

## The frontier

- **Global Ferrand existence** — glue affine pinches over compatible neighbourhoods into P, with Y → P finite, Z′ → P closed and the square cartesian (§1.5). The affine geometric pushout, the neighbourhoods and locality of geometric pushouts are all in place.
- **The conductor square as a pushout of schemes** — the affine section pullbacks exist, and the new [basis criterion](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Scheme/Opens.html#CategoryTheory.CommSq.isPullback_app_of_isBasis) should carry them to every open. What remains is the topological pushout under finite surjectivity (§1.18) and descent of morphisms (§1.32–1.34, §1.19).
- **Cyclic groups of the five binary models** — §2.25 asks for Z/iZ for each model. Only the order-four case is done.
- **The five-class theorem for genus-one curves over F₂** — [Lang's theorem for commutative group schemes](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Lang/Surjective.html#TauCeti.GroupScheme.surjective_langMap) is in the tree. Still needed:
  - its application to the Jacobian torsor of a genus-one curve (§2.15), which needs the torsor/Picard comparison;
  - a Weierstrass presentation of the pointed curve.
- **Kodaira classification of canonical fibres** — the genus-one fibration and the matrix classification exist. Fibre divisors (§2.2–2.3), negative semidefiniteness and adjunction are missing.
