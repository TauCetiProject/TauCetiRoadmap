<!--tauceti-status:v1 {"roadmap":"GenusOneCurvesAndJacobians","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e","ts":"2026-12-22T14:26:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"geometric invariants of a curve with a differential (§0.2); the iso criterion and twist identification stated for E⟨c₄, c₆⟩ (§0.3)","state":"partial"},{"id":"Layer 1","remaining":"§1.1 for n = 1, 2, weights, kernel and proper-equivalence quotients; curves, invariants, Weierstrass models and differentials (§§1.2–1.7)","state":"partial"},{"id":"Layer 2","remaining":"only the degree-one coefficient identity exists; twisting lemma, Jacobian theorem in degrees 2–5, a-invariants, Weil's formula and Fisher's Ω remain","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"9e402eebf7734c0c7f6103051923988ce7a539c3b59445aba7bb085b0edf1c1d","roadmap":"GenusOneCurvesAndJacobians","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e"}-->
# Status: GenusOneCurvesAndJacobians

This file documents the status of the GenusOneCurvesAndJacobians roadmap up until `205ff03` (2026-12-22T14:26:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Weierstrass side is the most advanced part. The Jacobian curve E⟨c₄, c₆⟩ and its binary-quartic form E_{I,J} are in place, with every invariant identity of §0.1. Layer 1 has started: the model spaces, groups, determinant characters and central tori now exist for degrees three to five. Layer 2 holds only the degree-one change of variables. There is still no curve of a model, no invariant of a model, no Jacobian theorem in degrees two to five, and nothing on covering maps, descent, families or minimisation.

### Named results

- **The Jacobian theorem in degree one**: over a field with 6 ≠ 0, the scaling u = 1/6 carries every Weierstrass equation W onto E⟨c₄(W), c₆(W)⟩ : Y² = X³ − 27c₄X − 54c₆ ([`exists_smul_eq_jacobianCurve`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/JacobianCurve.html#WeierstrassCurve.exists_smul_eq_jacobianCurve)).
- **The ellipticity criterion for E⟨c₄, c₆⟩**: outside characteristics 2 and 3 the curve is elliptic exactly when c₄³ ≠ c₆², and over any ring exactly when c₄³ − c₆² is a unit wherever 2 and 3 are ([`isElliptic_jacobianCurve_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/JacobianCurve.html#WeierstrassCurve.isElliptic_jacobianCurve_iff)).
- **The discriminant of the Jacobian of a binary quartic**: at the invariants of a quartic g, E_{I(g),J(g)} has discriminant 2⁴3¹²Δ(g) over every commutative ring ([`curveIJ_invI_invJ_Δ`](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuartic/CurveIJ.html#TauCeti.BinaryQuartic.curveIJ_invI_invJ_Δ)).
- **Weil's j-invariant formulas, on the target side**: j = 256I³/Δ(g) and j − 1728 = 64J²/Δ(g) ([`curveIJ_invI_invJ_j`](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuartic/CurveIJ.html#TauCeti.BinaryQuartic.curveIJ_invI_invJ_j)). For now these describe E_{I,J}. That it is the Jacobian of z² = g(x, y) is not yet proved.

### Notable definitions and infrastructure

- **The Jacobian curve E⟨c₄, c₆⟩** ([`jacobianCurve`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/JacobianCurve.html#WeierstrassCurve.jacobianCurve)) is the target of every Jacobian theorem in the roadmap. Its scaling law ([`smul_jacobianCurve`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/JacobianCurve.html#WeierstrassCurve.smul_jacobianCurve)) is the isomorphism β_u that later layers need for transporting structure under a change of model.
- **Genus-one models of degrees three, four and five**: the ternary cubics under 𝒢₃ = Rˣ × GL₃ ([`TernaryCubic.rep`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GenusOneModel/TernaryCubic.html#TauCeti.GenusOneModel.TernaryCubic.rep)), the quadric pairs under GL₂ × GL₄ ([`QuadricPair.models`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GenusOneModel/QuadricPair.html#TauCeti.GenusOneModel.QuadricPair.models)) and the 5 × 5 alternating matrices of linear forms under GL₅ × GL₅ ([`AlternatingMatrix.models`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GenusOneModel/AlternatingMatrix.html#TauCeti.GenusOneModel.AlternatingMatrix.models)). They are defined over every commutative ring and commute with base change.
- **Determinant characters and central tori**: each 𝒢_n has its character, such as (det A)² det B for n = 5 ([`AlternatingMatrix.det`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GenusOneModel/AlternatingMatrix.html#TauCeti.GenusOneModel.AlternatingMatrix.det)). Each also has a central copy of Rˣ that fixes every model and has determinant one ([`QuadricPair.rep_scalar_apply`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GenusOneModel/QuadricPair.html#TauCeti.GenusOneModel.QuadricPair.rep_scalar_apply)).

### Roadmap coverage

Layer 0 is partial. §0.1 is done. Most of §0.3 follows from general facts about short normal forms ([`eq_mk_u_of_isShortNF`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/NormalForms.html#WeierstrassCurve.VariableChange.eq_mk_u_of_isShortNF) and the scaling law), but the isomorphism criterion and the twist identification are not stated for E⟨c₄, c₆⟩. §0.2 is absent from the tree.

Layer 1 is partial. In §1.1 the spaces, groups, characters and tori for n = 3, 4, 5 are done. Still to come in §1.1:

- the model space and group for degree two, and the determinant u⁻¹ on Weierstrass variable changes for degree one;
- the weight formula;
- the kernel of the action over a field;
- the proper-equivalence quotients.

§§1.2–1.7 are untouched. Layer 2 is partial only through the degree-one coefficient identity. Layers 3–7 are untouched.

## The frontier

- **Finishing §1.1.** Several pieces remain:
  - X₂ and 𝒢₂ for generalized binary quartics (P, Q), with their character;
  - the character u⁻¹ on 𝒢₁;
  - that over a field the central torus is exactly the kernel of the action;
  - the weight k = (6 − n)d/n of a degree-d invariant;
  - the proper-equivalence quotients, including PGL₃ for cubics.

  The genus-one double-cover models of HyperellipticCurves ([`HyperellipticCurve.Model`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/Model.html#TauCeti.HyperellipticCurve.Model)) are the natural starting point for n = 2.
- **Invariants of ternary cubics (§1.3, n = 3).** The action now exists, so c₄ and c₆ can be built as integral polynomials from the Hessian identity, with the weight laws c_i(U ∘ M) = (det M)^i c_i(U).
- **The isomorphism criterion for short curves (§0.3).** The pieces are in the tree. What remains is to state that E⟨c₄, c₆⟩ ≅ E⟨c₄′, c₆′⟩ exactly when (c₄′, c₆′) = (u⁴c₄, u⁶c₆), and to identify E⟨λ²c₄, λ³c₆⟩ as a quadratic twist.
- **Geometric invariants of a curve with a differential (§0.2).** All of it remains: existence and independence of a Weierstrass equation for (C, ω) over K̄, Galois descent of c₄ and c₆, and the scaling law. It needs AlgebraicCurves §§10.1–10.3.
- **The j-map degree of a family (§§5.3–5.4).** The supplier degree `ratFuncMapDegree` from EllipticSurfacesAndUniruledness is still not in the tree. Until it lands, Layer 5 has to start from its degree bounds (§5.1).
