<!--tauceti-status:v1 {"roadmap":"NeronModelsAndSemistableAbelianVarietiesPartII","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"global Ferrand (1.5), flat base change (1.6), line-bundle existence (1.8), algebraic spaces (1.9-1.11), conductor sheaf sequence (1.30-1.31), base change (1.35-1.42)","state":"partial"},{"id":"Layer 2","remaining":"fibre geometry (2.2-2.14), torsors and five classes (2.15-2.22), proper pinch (2.27-2.30), I2 count in 2.31, chart gluing and normalization (2.35, 2.41-2.62)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"7634ad7e8f54b91f02e8c4bbd4762e56f57e464a50f711c02db0084d812bd57c","roadmap":"NeronModelsAndSemistableAbelianVarietiesPartII","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: NeronModelsAndSemistableAbelianVarietiesPartII

This file documents the status of the NeronModelsAndSemistableAbelianVarietiesPartII roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layers 1 and 2 have work in them, and both are partial. Layer 1 has Ferrand's affine pinch and the conductor square as a geometric pushout, but not global Ferrand existence or algebraic-space pinching. Layer 2 has the equation-level theory of the five binary curves over F₂, the matrix core of Kodaira's classification, and now the full affine algebra of the quadratic pinch with its plane cubic, but no fibre geometry and no glued projective pinch. Layers 3–7 have not begun.

### Named results

- **The affine Ferrand pushout** — for a surjective ring map B → C and any ring map D → C, Spec(B ×_C D) is the geometric pushout of Spec B ← Spec C → Spec D, and so a pushout in all schemes ([`RingHom.isGeometricPushout_SpecMap_pullback`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Gluing/AffinePushout/UniversalProperty.html#RingHom.isGeometricPushout_SpecMap_pullback)).
- **The conductor square is a pushout** — a finite scheme-theoretically dominant morphism Y → P makes P the geometric pushout of Y and the target conductor subscheme over the source conductor subscheme ([`AlgebraicGeometry.Scheme.Hom.isGeometricPushout_conductorSubschemeMap`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/IdealSheaf/Conductor/GeometricPushout.html#AlgebraicGeometry.Scheme.Hom.isGeometricPushout_conductorSubschemeMap)).
- **The affine matrix classification** — a connected symmetric integer matrix with diagonal −2 and nonnegative off-diagonal entries, killing a positive vector of gcd one, is the negative Cartan matrix of an affine simply-laced diagram with that vector as its marks ([`Matrix.exists_affineDynkinType_of_mulVec_eq_zero`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/AffineDynkinType/Classification.html#Matrix.exists_affineDynkinType_of_mulVec_eq_zero)).
- **Point counts classify elliptic equations over F₂** — every elliptic Weierstrass equation over F₂ can be changed by a change of variables into exactly one of five models, the one with the same number of points, and the i-th model has point group ℤ/(i+1) ([`WeierstrassCurve.existsUnique_variableChange_smul_eq_F2Model`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/BinaryModels.html#WeierstrassCurve.existsUnique_variableChange_smul_eq_F2Model)).
- **The quadratic pinch is a plane cubic** — for q = X² + aX + b over any commutative ring, the map U ↦ q, V ↦ Xq identifies R[U, V]/(V² + aUV + bU² − U³) with the pinch R + qR[X], in every characteristic ([`TauCeti.quotientPinchRelationAlgEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Pinch/Hypersurface.html#TauCeti.quotientPinchRelationAlgEquiv)).

### Notable definitions and infrastructure

- The [geometric pushout](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Limits/GeometricPushout.html#TauCeti.AlgebraicGeometry.IsGeometricPushout) of schemes asks for a pushout of spaces and a pullback of section rings over every open. It is local on the target, which is how pushouts get proved chart by chart.
- The [polynomial pinch](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Pinch.html#Polynomial.pinch) R + qR[X] is the affine model for the pinched curves. It has conductor (q) and [coordinates](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Pinch/Coordinates.html#Polynomial.pinchCoordinates) P(q) + Xq·Q(q), and R[X] is its [normalization](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Pinch/Normalization.html#Polynomial.isIntegralClosure_pinch).
- The [quadratic pinching cubic](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/PinchCubic.html#TauCeti.pinchCubic) Y²Z + aXYZ + bX²Z = X³ is a singular Weierstrass curve with an explicit normalization map. Its chart at Y ≠ 0 is [R[u] localized away from 1 + au + bu²](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Pinch/InfinityChart.html#TauCeti.isLocalization_away_pinchInfinityPoly), one of the two charts §2.41–2.47 will glue.

### Roadmap coverage

**Layer 1** is partial. The tree has §1.1 for schemes, §1.2–1.4, §1.12–1.19, §1.21, §1.26–1.27 and the ideal-sheaf equality in §1.20. The geometric conductor pushout covers the content of §1.28–1.29 and §1.32–1.34. Line-bundle patching (§1.8) has only its uniqueness half. Searches found nothing for §1.5, §1.6, §1.9–1.11, §1.30–1.31 or §1.35–1.42.

**Layer 2** is partial. The tree has:
- §2.1 and the matrix classification inside §2.5;
- §2.23–2.25;
- the affine quadratic pinch: §2.26, §2.32–2.34, §2.36 and §2.38;
- the equations and chart ring of §2.40;
- the one-component nonsplit count of §2.31, for Weierstrass equations.

Open are the fibre geometry (§2.2–2.14), the torsor and five-class theorem (§2.15–2.22), the proper pinch (§2.27–2.30), the two-component count in §2.31, the solution parametrisation of §2.35, and the chart gluing and normalization comparisons of §2.41–2.62. Of these last, only the coordinates behind §2.52's rank-two basis are in.

**Layers 3–7** are untouched.

## The frontier

- **The reciprocal overlap and the two-chart pinching cubic** — §2.41 needs the equivalence R[t, 1/(t q)] ≃ R[u, 1/(u Q∞)]. Only the identity that Q∞ is the reflection of q is in. Then §2.42–2.43 can glue the pinch to the infinity chart.
- **The affine solution parametrisation** — §2.35 puts the affine solutions of the pinching cubic in bijection with the origin and the t with q(t) ≠ 0. The forward map [is in the tree](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/PinchCubic.html#TauCeti.pinchCubic_toAffine_equation_eval), but the inverse y/x is not.
- **Global Ferrand existence** — glue affine pinches into P, with Y → P finite and the square cartesian (§1.5). Its affine inputs, including compatible affine neighbourhoods, are all in the tree.
- **Line-bundle patching over the conductor square** — §1.8 needs its existence half: build an invertible sheaf from a compatible pair.
- **The five-class theorem over F₂** — [Lang's theorem for torsors](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Lang/Torsor.html#TauCeti.GroupScheme.nonempty_rationalPoint_of_isTorsor) is in the tree. Its application to genus-one curves (§2.15) and a Weierstrass presentation of the pointed curve are not.
