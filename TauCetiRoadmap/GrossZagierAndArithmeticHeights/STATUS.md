<!--tauceti-status:v1 {"roadmap":"GrossZagierAndArithmeticHeights","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0a","state":"unassessed"},{"id":"Layer 0","remaining":"the height dictionary 0.1, the centre shift 0.3, and conventions 0.5 to 0.12 (Artin map, periods, signs, genus characters, trace vs average)","state":"partial"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"},{"id":"Layer 8","state":"unassessed"},{"id":"Layer 9","state":"unassessed"}],"readme_sha":"e30279b5153e815692512bf4b4b76774191687ac1be898568bbfbe34d1db14a2","roadmap":"GrossZagierAndArithmeticHeights","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: GrossZagierAndArithmeticHeights

This file documents the status of the GrossZagierAndArithmeticHeights roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two normalization targets in Layer 0 are proved: the rational extension of the elliptic canonical height (§0.2), which is the one headline in the roadmap's target file, and the unit index u (§0.4). The rest of Layer 0 is open. This is the first report for the roadmap and the evidence covers only recent work, so the state of Layers 0a and 1–9 is not established here. When the roadmap was written, its target file recorded that their prerequisites were missing: arithmetic models, CM moduli points, toric periods and theta kernels.

### Named results

- **Uniqueness of the rational canonical height**: there is exactly one ℚ-quadratic form on ℚ ⊗ E(K) that restricts to Tau Ceti's x-height along P ↦ 1 ⊗ P ([`canonicalHeightRat_exists_unique`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/CanonicalHeight/Rational.html#WeierstrassCurve.Affine.canonicalHeightRat_exists_unique)). Torsion becomes zero in this space automatically.
- **Positive definiteness of the rational height**: the extended height is positive definite, but only under the Northcott finiteness hypothesis ([`posDef_canonicalHeightRat`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/CanonicalHeight/Rational.html#WeierstrassCurve.Affine.posDef_canonicalHeightRat)). Nonnegativity needs no hypothesis.
- **The rational Néron–Tate pairing**: the pairing is symmetric, equals the height on the diagonal, and is the bilinear form associated with the extended height ([`neronTatePairingRat_eq_associated`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/CanonicalHeight/Rational.html#WeierstrassCurve.Affine.neronTatePairingRat_eq_associated)). Over ℤ, the existing pairing likewise [agrees with the associated form](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/CanonicalHeight/Basic.html#WeierstrassCurve.Affine.neronTatePairing_eq_associated).
- **The unit index of a quadratic field**: u = w/2 is 2 at discriminant −4, 3 at −3 and 1 otherwise ([`halfTorsionOrder_eq_of_finrank_eq_two`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Quadratic/Units.html#TauCeti.NumberField.Units.halfTorsionOrder_eq_of_finrank_eq_two)). In any number field, u is the index of {±1} among the roots of unity and [differs from w](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Units/Torsion.html#TauCeti.NumberField.Units.halfTorsionOrder_ne_torsionOrder).

### Notable definitions and infrastructure

- **The rational Mordell–Weil height** [`canonicalHeightRat`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/CanonicalHeight/Rational.html#WeierstrassCurve.Affine.canonicalHeightRat) is where normalised averages of Galois orbits and Heegner-point combinations will live in later layers. It is what makes the trace-versus-average comparison (§0.9) and rational Galois descent (§1.5) statable.
- **Scalar extension of quadratic maps** [`QuadraticMap.liftBaseChange`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/LiftBaseChange.html#QuadraticMap.liftBaseChange) extends an R-quadratic map to A ⊗ M with value a²·Q(m) at a ⊗ m. Over a localization the extension is unique. This general tool should also serve the coefficient-valued heights of Layer 1.
- **The unit index** [`halfTorsionOrder`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Units/Torsion.html#TauCeti.NumberField.Units.halfTorsionOrder) fixes the stabilizer normalization w/2 that appears as u² in the Gross–Zagier constant.

### Roadmap coverage

Layer 0 is partial. §0.2 and §0.4 are done. The height dictionary (§0.1), the centre shift (§0.3), and §§0.5–0.12 have not been established: the Artin-map convention, periods, signs, genus characters, trace versus average, rescaling, relative fields and CM actions. Layers 0a and 1–9 are unassessed. Nothing in the evidence touches them, and no earlier report exists to say whether anything landed for them before.

## The frontier

- **Trace versus normalised average (§0.9)**: prove that the height of a Galois-orbit average is the height of the trace divided by h². With §0.2 in place this is a direct computation.
- **The height dictionary (§0.1)**: show that the Gram determinant of the half polar form of h_(O) is 2^(−r) times the regulator. This imports h_x = 2h_(O) from HeightsRationalPointsAndObstructions §§0.19 and 0.21. Their status is not established here.
- **The motivic and unitary centres (§0.3)**: prove the product-rule comparison λ′(1) = √N·L′(1)/π at a central zero. It needs only Mathlib's Γ_ℂ and differentiation.
- **Rational Galois descent of Mordell–Weil spaces (§1.5)**: prove A(K) ⊗ ℚ ≅ (A(H) ⊗ ℚ)^G with averaging as the inverse. It needs §0.9 and the Mordell–Weil theorem from HeightsRationalPointsAndObstructions §1.7.
- **The remaining Layer 0 conventions (§§0.5–0.12)**: these are mostly bookkeeping identities that must be fixed before any Layer 8 constant can be stated.
