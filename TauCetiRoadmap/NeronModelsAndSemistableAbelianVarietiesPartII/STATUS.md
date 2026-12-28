<!--tauceti-status:v1 {"roadmap":"NeronModelsAndSemistableAbelianVarietiesPartII","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"global Ferrand (1.5), flat base change (1.6), line-bundle existence (1.8), algebraic spaces (1.9-1.11), conductor sheaf sequence (1.30-1.31), base change (1.35-1.42)","state":"partial"},{"id":"Layer 2","remaining":"fibre divisors and Kodaira geometry (2.2-2.14), torsors and five-class theorem (2.15-2.22), rest of 2.26 and pinched curves 2.27-2.62","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"7634ad7e8f54b91f02e8c4bbd4762e56f57e464a50f711c02db0084d812bd57c","roadmap":"NeronModelsAndSemistableAbelianVarietiesPartII","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: NeronModelsAndSemistableAbelianVarietiesPartII

This file documents the status of the NeronModelsAndSemistableAbelianVarietiesPartII roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layers 1 and 2 have work in them, and both are partial. In Layer 1, Ferrand's affine pinch and the conductor square of a finite scheme-theoretically dominant morphism are both geometric pushouts of schemes. Global Ferrand existence and algebraic-space pinching are still open. Layer 2 has the full equation-level theory of the five binary curves over F₂, the matrix core of Kodaira's classification and the affine polynomial pinch, but no fibre geometry. Layers 3–7 have not begun.

### Named results

- **The affine Ferrand pushout** — for a surjective ring map B → C and any ring map D → C, Spec(B ×_C D) is the geometric pushout of Spec B ← Spec C → Spec D, and hence a pushout in all schemes ([`RingHom.isGeometricPushout_SpecMap_pullback`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Gluing/AffinePushout/UniversalProperty.html#RingHom.isGeometricPushout_SpecMap_pullback)).
- **The conductor square is a pushout** — a finite scheme-theoretically dominant morphism Y → P makes P the geometric pushout of Y and the target conductor subscheme over the source conductor subscheme, and so a pushout in schemes ([`AlgebraicGeometry.Scheme.Hom.isGeometricPushout_conductorSubschemeMap`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/IdealSheaf/Conductor/GeometricPushout.html#AlgebraicGeometry.Scheme.Hom.isGeometricPushout_conductorSubschemeMap), [`AlgebraicGeometry.Scheme.Hom.isPushout_conductorSubschemeMap`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/IdealSheaf/Conductor/GeometricPushout.html#AlgebraicGeometry.Scheme.Hom.isPushout_conductorSubschemeMap)).
- **The affine matrix classification** — a connected symmetric integer matrix with diagonal −2 and nonnegative off-diagonal entries that kills a positive vector of gcd one is the negative Cartan matrix of an affine simply-laced diagram, and that vector gives its marks ([`Matrix.exists_affineDynkinType_of_mulVec_eq_zero`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/AffineDynkinType/Classification.html#Matrix.exists_affineDynkinType_of_mulVec_eq_zero)).
- **Point counts classify elliptic equations over F₂** — every elliptic Weierstrass equation over F₂ is carried by a change of variables onto exactly one of five models, namely the one with the same number of points ([`WeierstrassCurve.existsUnique_variableChange_smul_eq_F2Model`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/BinaryModels.html#WeierstrassCurve.existsUnique_variableChange_smul_eq_F2Model)).
- **Cyclic point groups of the binary models** — the i-th model has point group ℤ/(i+1), with an explicit generator ([`TauCeti.F2Model.pointAddEquiv`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/BinaryModels.html#TauCeti.F2Model.pointAddEquiv)).

### Notable definitions and infrastructure

- The [geometric pushout](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Limits/GeometricPushout.html#TauCeti.AlgebraicGeometry.IsGeometricPushout) of schemes asks for a pushout of spaces and a pullback of section rings over every open. It [is local on the target](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Limits/GeometricPushout.html#TauCeti.AlgebraicGeometry.IsGeometricPushout.of_iSup_eq_top), and an [affine recognition criterion](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Gluing/AffinePushout/Recognition.html#CategoryTheory.CommSq.isGeometricPushout_of_isPullback_affineOpens) reduces it to affine opens. Together these are how pushouts get proved chart by chart.
- The [conductor ideal sheaf](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/IdealSheaf/Conductor/Basic.html#AlgebraicGeometry.Scheme.Hom.conductor) of a finite morphism is the annihilator of the cokernel of 𝒪_P → f_*𝒪_Y, and it [commutes with flat base change](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/IdealSheaf/Conductor/BaseChange.html#AlgebraicGeometry.Scheme.Hom.conductor_eq_comap_of_isPullback).
- The [polynomial pinch](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Pinch.html#Polynomial.pinch) R + qR[X] is [a fibre product](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Pinch.html#Polynomial.isPullback_pinchResidue) whose conductor is (q). It is the affine model for the pinched curves of §2.26–2.62.

### Roadmap coverage

**Layer 1** is partial. The tree has:
- §1.1 for schemes, and §1.2–1.4;
- §1.12–1.19 and §1.21;
- §1.26–1.27, and the ideal-sheaf equality in §1.20.

The geometric and categorical conductor pushout covers the content of §1.28–1.29 and §1.32–1.34, though not as the separately named constructions. Line-bundle patching (§1.8) has only its uniqueness half: [compatible gluings on a geometric pushout are isomorphic](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LineBundle/GeometricPushout.html#TauCeti.AlgebraicGeometry.IsGeometricPushout.nonempty_iso_of_isCompatibleGluing). Searches found nothing for:
- global Ferrand existence (§1.5);
- flat base change of geometric squares (§1.6);
- algebraic-space pinching (§1.9–1.11);
- the additive short exact conductor sheaf sequence (§1.30–1.31);
- the conductor-subscheme base-change comparisons (§1.35–1.42).

**Layer 2** is partial. The tree has:
- the definition in §2.1 and the matrix classification inside §2.5;
- §2.23–2.25 and §2.32;
- the ring-level part of §2.26.

Open are the fibre divisors and Kodaira geometry (§2.2–2.14), the torsor and five-class theorem (§2.15–2.22), and the pinched-curve constructions beyond the affine algebra (§2.27–2.62, apart from §2.32).

**Layers 3–7** are untouched.

## The frontier

- **The rest of the affine polynomial pinch** — the pinch, its residue, its conductor and the quadratic normal form are in place. §2.26 still needs the cubic relation V² + aUV + bU² = U³ presenting A_q as a hypersurface, the basis 1, qⁱ, Xqʲ, and the scheme-level statements. These feed the quadratic pinching cubic (§2.40) and the rank-two basis (§2.52).
- **Global Ferrand existence** — glue affine pinches into P with Y → P finite and the square cartesian (§1.5). The affine geometric pushout, compatible affine neighbourhoods and the locality of geometric pushouts are all available.
- **Line-bundle patching over the conductor square** — §1.8 needs the existence half: build an invertible sheaf from a compatible pair, prove it locally free of rank one, and assemble the equivalence. Uniqueness is done, and the conductor square is now known to be a geometric pushout.
- **Conductor subscheme base change** — the scalar-extension and carrier comparisons of §1.35–1.42, along with the additive sheaf sequence of §1.30–1.31.
- **The five-class theorem for genus-one curves over F₂** — [Lang's theorem for commutative group schemes](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Lang/Surjective.html#TauCeti.GroupScheme.surjective_langMap) is in the tree. Still needed are its application to genus-one torsors (§2.15) and a Weierstrass presentation of the pointed curve.
