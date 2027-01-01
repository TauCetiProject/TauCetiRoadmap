<!--tauceti-status:v1 {"roadmap":"GenusOneCurvesAndJacobians","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.2: geometric invariants of a genus-one curve with a differential, their Galois descent and scaling law","state":"partial"},{"id":"Layer 1","remaining":"curve of a model (§1.2); invariants for n = 4, 5; π₅; §1.1 weights, kernel, quotients; §§1.5–1.6; Res(g, g₆) = Δ(g)³","state":"partial"},{"id":"Layer 2","remaining":"only degree one and the n = 3 a-invariants exist; twisting lemma, Jacobian theorem in degrees 2–5, Weil's formula and Fisher's Ω remain","state":"partial"},{"id":"Layer 3","remaining":"only the n = 3 Hessian and Hesse pencil identity; covering maps, covariant module structure, 2-covering and stabilizers remain","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"9e402eebf7734c0c7f6103051923988ce7a539c3b59445aba7bb085b0edf1c1d","roadmap":"GenusOneCurvesAndJacobians","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: GenusOneCurvesAndJacobians

This file documents the status of the GenusOneCurvesAndJacobians roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done apart from the geometric invariants of §0.2. Layer 1 has models, groups and determinant characters in every degree, invariants in degrees one to three, Weierstrass models in degrees two to four, and the binary-quartic covariants. Nothing defines the curve of a model yet, so there is no Jacobian theorem above degree one, and nothing on covering maps, descent, families or minimisation.

### Named results

- **The invariants of a plane cubic** — c₄, c₆ and Δ are primitive integral polynomials of weights 4, 6 and 12 under 𝒢₃ that agree with Mathlib's on Weierstrass cubics and satisfy c₄³ − c₆² = 1728Δ over every commutative ring ([`c_relation`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GenusOneModel/TernaryCubic/Invariants.html#TauCeti.GenusOneModel.TernaryCubic.c_relation)).
- **The Hesse pencil identity** — for a ternary cubic U with Hessian H, H(rU + sH) = 3(c₄r²s + 2c₆rs² + c₄²s³)U + (r³ − 3c₄rs² − 2c₆s³)H over every ring ([`hessian_smul_add_smul_hessian`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GenusOneModel/TernaryCubic/Hessian.html#TauCeti.GenusOneModel.TernaryCubic.hessian_smul_add_smul_hessian)).
- **The syzygy of binary-quartic covariants** — 27g₆² = g₄³ − 48Ig²g₄ − 64Jg³ as an identity of forms of degree twelve ([`syzygy`](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuartic/Covariant.html#TauCeti.BinaryQuartic.syzygy)).
- **The isomorphism criterion for Jacobian curves** — where 2 and 3 are non-zero-divisors, E⟨c₄, c₆⟩ ≅ E⟨c₄′, c₆′⟩ exactly when (c₄, c₆) = (u⁴c₄′, u⁶c₆′) for a unit u ([`exists_smul_jacobianCurve_eq_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/JacobianCurve.html#WeierstrassCurve.exists_smul_jacobianCurve_eq_iff)).
- **The Jacobian theorem in degree one** — over a field with 6 ≠ 0, the scaling u = 1/6 carries every Weierstrass equation W onto E⟨c₄(W), c₆(W)⟩ ([`exists_smul_eq_jacobianCurve`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/JacobianCurve.html#WeierstrassCurve.exists_smul_eq_jacobianCurve)).

### Notable definitions and infrastructure

- **The curve of a-invariants of a ternary cubic** ([`aCurve`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GenusOneModel/TernaryCubic/ACurve.html#TauCeti.GenusOneModel.TernaryCubic.aCurve)), given by the Artin–Rodriguez-Villegas–Tate formulas. It is the intended Jacobian for n = 3 in every characteristic, and already moves by a variable change of scale (det g)⁻¹ under g ∈ 𝒢₃.
- **Genus-one models of every degree with their characters**: ternary cubics ([`TernaryCubic.rep`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GenusOneModel/TernaryCubic/Basic.html#TauCeti.GenusOneModel.TernaryCubic.rep)), quadric pairs ([`QuadricPair.models`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GenusOneModel/QuadricPair/Basic.html#TauCeti.GenusOneModel.QuadricPair.models)) and 5 × 5 alternating matrices, each with its determinant character and central torus. Degree two uses the genus-one coordinate changes of HyperellipticCurves, which now carry the character e⁻¹ det M ([`CoordChange.det`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GenusOneModel/GeneralizedBinaryQuartic.html#TauCeti.HyperellipticCurve.CoordChange.det)).
- **Fisher's homomorphisms γ₃ and γ₄** ([`ternaryCubicHom`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GenusOneModel/TernaryCubic/Weierstrass.html#WeierstrassCurve.VariableChange.ternaryCubicHom), [`quadricPairHom`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GenusOneModel/QuadricPair/Weierstrass.html#WeierstrassCurve.VariableChange.quadricPairHom)) make the Weierstrass cubic and quadric pair of a Weierstrass equation equivariant. They also pull the determinant characters back to u⁻¹.

### Roadmap coverage

- **Layer 0** is done except §0.2. §0.1 and §0.3 are proved, the latter also for E_{I,J}. The geometric invariants of a curve with a differential are absent.
- **Layer 1** is partial.
  - §1.1 lacks the general weight formula, the kernel of the action over a field and the proper-equivalence quotients.
  - §1.3 has c₄, c₆ and Δ for n = 1, 2, 3 with weights and syzygy, primitivity for n = 3, and nothing for n = 4, 5. The smoothness criterion and the ring of invariants are also missing.
  - §1.4 has π₂, π₃ and π₄, but not π₅ or the normal-form theorem.
  - §1.7 is done except the resultant identity Res(g, g₆) = Δ(g)³. Its consequence, that g₆ does not vanish at a root of g, is proved ([`eval_g₆_ne_zero`](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuartic/Covariant.html#TauCeti.BinaryQuartic.eval_g₆_ne_zero)).
  - §§1.2, 1.5 and 1.6 are untouched.
- **Layer 2** is partial. It has only the degree-one theorem and the n = 3 a-invariants.
- **Layer 3** is partial. It has only the n = 3 Hessian covariant and Hesse pencil identity of §3.2.
- **Layers 4–7** are untouched.

## The frontier

- **Invariants of quadric pairs (§1.3, n = 4).** What remains is to define c₄(Q) = I(F_Q), c₆(Q) = J(F_Q)/2 and Δ(Q) = 2⁻⁸Δ(F_Q) from F_Q(λ, μ) = det(λA₁ + μA₂), and to prove the weights and the syzygy. The binary-quartic invariants, the Hessian chain rule ([`hessian_linearSubst`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Hessian.html#MvPolynomial.hessian_linearSubst)) and γ₄ are all in place.
- **The curve of a model (§1.2).** No C_Φ exists yet, and it blocks the smoothness criterion Δ(Φ) ≠ 0, the invariant differential and every Jacobian statement in degrees two to five. It needs HyperellipticCurves at genus one and SchemeAndStackFoundations §§3.2–3.3.
- **Finishing §1.1.** What remains is the weight k = (6 − n)d/n of a degree-d invariant, the fact that over a field the central torus is the kernel of the action, and the proper-equivalence quotients, including PGL₃ for cubics.
- **Degree five.** The Weierstrass model π₅ with its γ₅ is missing, and so are the invariants. The roadmap builds those from the geometric invariants of §0.2, which need AlgebraicCurves §§10.1–10.3.
- **The j-map degree of a family (§§5.3–5.4).** The supplier degree `ratFuncMapDegree` from EllipticSurfacesAndUniruledness is still not in the tree. Until it lands, Layer 5 has to start from its degree bounds (§5.1).
