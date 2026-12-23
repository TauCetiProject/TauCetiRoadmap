<!--tauceti-status:v1 {"roadmap":"GenusOneCurvesAndJacobians","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a","ts":"2026-12-17T03:03:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"geometric invariants of a curve with a differential (§0.2); the iso criterion and twist identification stated for E⟨c₄, c₆⟩ (§0.3)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","remaining":"only the degree-one coefficient identity exists; twisting lemma, Jacobian theorem in degrees 2–5, a-invariants, Weil's formula and Fisher's Ω remain","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"72c00784aadfd36f45b62cb51fc95014b79c531e4d70e775e8407105686eff3a","roadmap":"GenusOneCurvesAndJacobians","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a"}-->
# Status: GenusOneCurvesAndJacobians

This file documents the status of the GenusOneCurvesAndJacobians roadmap up until `c30a3a6` (2026-12-17T03:03:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the Weierstrass side has begun. The Jacobian curve E⟨c₄, c₆⟩ and its binary-quartic form E_{I,J} are in place, with every invariant identity of §0.1. Layer 2 holds only the degree-one change of variables. Genus-one models of degrees 2 to 5 have not been started, and so neither have their invariants, the Jacobian theorem proper, covering maps, descent, families or minimisation.

### Named results

- **The Jacobian theorem in degree one** — over a field with 6 ≠ 0, the scaling u = 1/6 carries every Weierstrass equation W onto E⟨c₄(W), c₆(W)⟩ : Y² = X³ − 27c₄X − 54c₆ ([`exists_smul_eq_jacobianCurve`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/JacobianCurve.html#WeierstrassCurve.exists_smul_eq_jacobianCurve)). This is the coefficient identity behind the n = 1 case of §2.4.
- **The ellipticity criterion for E⟨c₄, c₆⟩** — outside characteristics 2 and 3 the curve is elliptic exactly when c₄³ ≠ c₆², and more generally exactly when c₄³ − c₆² is a unit wherever 2 and 3 are ([`isElliptic_jacobianCurve_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/JacobianCurve.html#WeierstrassCurve.isElliptic_jacobianCurve_iff)).
- **The discriminant of the Jacobian of a binary quartic** — at the invariants of g, E_{I(g),J(g)} has discriminant 2⁴3¹²Δ(g) over every commutative ring ([`curveIJ_invI_invJ_Δ`](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuartic/CurveIJ.html#TauCeti.BinaryQuartic.curveIJ_invI_invJ_Δ)). Outside characteristics 2 and 3 it is therefore elliptic exactly when Δ(g) ≠ 0.
- **The j-invariant of the Jacobian of a binary quartic** — j = 256I³/Δ(g) and j − 1728 = 64J²/Δ(g) ([`curveIJ_invI_invJ_j`](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuartic/CurveIJ.html#TauCeti.BinaryQuartic.curveIJ_invI_invJ_j)). These are Weil's formulas, but for now they describe E_{I,J}. Its identification with the Jacobian of z² = g(x, y) is not yet proved.

### Notable definitions and infrastructure

- **The Jacobian curve E⟨c₄, c₆⟩** ([`jacobianCurve`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/JacobianCurve.html#WeierstrassCurve.jacobianCurve)) is the target of every Jacobian theorem in the roadmap. Its scaling law ([`smul_jacobianCurve`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/JacobianCurve.html#WeierstrassCurve.smul_jacobianCurve)) is the isomorphism β_u that later layers use to transport torsor structures under a change of model. Its comparison with the canonical equation `ofCInvariants` links it to the existing c-invariant API.
- **The curve E_{I,J}** ([`curveIJ`](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuartic/CurveIJ.html#TauCeti.BinaryQuartic.curveIJ)) carries the characteristic-not-2 normal-form instance. The existing 2-descent API therefore applies to it directly.

### Roadmap coverage

Layer 0 is partial. §0.1 is done: the invariant identities over every ring, ellipticity, the j formulas, base change and the comparison with `ofCInvariants`. Most of §0.3 is available through general facts about short normal forms: [`eq_mk_u_of_isShortNF`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/NormalForms.html#WeierstrassCurve.VariableChange.eq_mk_u_of_isShortNF) shows that every change of variables between short forms is a scaling, and the scaling law gives β_u. The isomorphism criterion and the twist identification are not stated for E⟨c₄, c₆⟩ itself. §0.2, the geometric invariants of a genus-one curve with a differential, is absent from the tree. Layer 2 is partial only in the sense of the degree-one coefficient identity above: the twisting lemma, the theorem for models of degrees 2 to 5, the `a`-invariants, Weil's formula and Fisher's matrix Ω all remain. Layers 1 and 3–7 are untouched. The upstream carriers exist: the binary-quartic invariants I, J and Δ, and the genus-one double-cover models of the HyperellipticCurves roadmap ([`HyperellipticCurve.Model`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/Model.html#TauCeti.HyperellipticCurve.Model)). But none of the model spaces X_n, the groups 𝒢_n or the invariants c₄, c₆, Δ in degrees 3 to 5 has been built.

## The frontier

- **Geometric invariants of a curve with a differential (§0.2).** Everything remains: the existence and independence of a Weierstrass equation for (C, ω) over K̄, Galois descent of c₄ and c₆, and the scaling law. It needs the Weierstrass form of an elliptic function field from AlgebraicCurves §§10.1–10.3, and it is the input to §2.3.
- **The isomorphism criterion for short curves (§0.3).** The pieces are in the tree. What remains is to state that E⟨c₄, c₆⟩ ≅ E⟨c₄′, c₆′⟩ exactly when (c₄′, c₆′) = (u⁴c₄, u⁶c₆), and to identify E⟨λ²c₄, λ³c₆⟩ as a quadratic twist.
- **Spaces of models and their groups (§1.1).** X_n, 𝒢_n and the determinant character for n = 2 to 5 are all still to be defined, along with the trivial action of scalars. Every later layer depends on these.
- **Weil's formula for binary quartics (§2.6).** The target curve, its discriminant and its j-invariant are ready. The isomorphism jacobian C_g ≅ E_{I,J} needs the invariant differential and geometric invariants of the model (§§1.5–1.6) and the twisting lemma (§2.2).
- **The j-map degree of a family (§§5.3–5.4).** The degree `ratFuncMapDegree` is supposed to come from the EllipticSurfacesAndUniruledness roadmap, but a search of the tree found no such declaration. Until that supplier lands, Layer 5 has to start from its degree bounds (§5.1).
