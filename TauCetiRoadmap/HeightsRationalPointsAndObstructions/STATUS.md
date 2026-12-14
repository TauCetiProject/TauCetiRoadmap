<!--tauceti-status:v1 {"roadmap":"HeightsRationalPointsAndObstructions","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"extend in 0.9; 0.10-0.12; normalized-height forms of 0.14-0.15; 0.14a; Weil machine 0.16-0.17; Neron-Tate heights and 0.19-0.35","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"bc880b0b342f6d2ed602409320e666589c38f9ee34e8dfdc933cce0c53887bc0","roadmap":"HeightsRationalPointsAndObstructions","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: HeightsRationalPointsAndObstructions

This file documents the status of the HeightsRationalPointsAndObstructions roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work has started only in Layer 0. Height classes (§§0.1–0.8), the heights of algebraic tuples (§0.13) and Tate's limit (§0.18) are done. The estimates for linear coordinate changes (§0.14) and for morphisms given by forms (§0.15) hold for the height relative to the base field. Normalized projective heights, Weil's height machine and the Néron–Tate height have not been started, and nothing has landed in Layers 1–6.

### Named results

- **Heights under morphisms given by forms** — if forms of degree d have no common nonzero zero over the algebraic closure, the map they define multiplies the logarithmic height of projective points by d, up to a bounded error ([`exists_abs_logHeight_projectiveFormsMap_sub_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/ProjectiveForms.html#Height.exists_abs_logHeight_projectiveFormsMap_sub_le)).
- **Bounded change under linear coordinate changes** — a matrix with a left inverse changes the logarithmic height of a tuple by at most an explicit bound in the entry heights of the matrix and its inverse ([`Matrix.abs_logHeight_mulVec_sub_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/Matrix.html#Matrix.abs_logHeight_mulVec_sub_le)). An injective linear map moves projective heights boundedly, so the height class of projective space does not depend on the linear coordinates ([`HeightClass.pullback_map_mk_logHeight`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/CoordinateChange.html#TauCeti.HeightClass.pullback_map_mk_logHeight)).
- **The local norm formula** — take a nonarchimedean v with K_v ⊗ L reduced. Then the extensions of v to L, each raised to its local degree, multiply to v of the norm ([`prod_extension_pow_finrank`](https://taucetiproject.org/docs/TauCeti/Analysis/AbsoluteValue/Extension.html#AbsoluteValue.prod_extension_pow_finrank)).
- **Uniqueness of Tate's limit** — suppose f scales by d > 1 along a self-map up to a bounded error. Then its Tate limit is the only function at bounded distance from f that scales exactly by d ([`tateLimit_eq_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/TateLimit.html#TauCeti.tateLimit_eq_iff)).
- **The elliptic canonical height as a Tate limit** — on a Weierstrass curve, the existing canonical height is Tate's limit of the naïve height along multiplication by any m ≥ 2, with scaling factor m² ([`canonicalHeight_eq_tateLimit`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/CanonicalHeight/Limit.html#WeierstrassCurve.Affine.Point.canonicalHeight_eq_tateLimit)).

### Notable definitions and infrastructure

- **Height classes** ([`HeightClass`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/Class.html#TauCeti.HeightClass)) are real functions modulo uniformly bounded ones, with pullback. Whether a function is Northcott depends only on its class. Weil's height machine is meant to take values here.
- **Tate's limit** ([`tateLimit`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/TateLimit.html#TauCeti.tateLimit)) is defined for an abstract self-map and scaling factor. With it, the Néron–Tate height (§0.19) needs only a Weil height and its scaling input.
- **Extensions of a nonarchimedean absolute value** ([`AbsoluteValue.extension`](https://taucetiproject.org/docs/TauCeti/Analysis/AbsoluteValue/Extension.html#AbsoluteValue.extension)) come from the maximal ideals of K_v ⊗ L. This is the local description that extending a generalized global field needs.

### Roadmap coverage

Layer 0 is partial.

- **Done:** §§0.1–0.8, §0.13 and §0.18. Both tuple bounds of §0.13 are in place in absolute form: [each coordinate's height is at most the tuple's](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/ProjectiveTuple.html#TauCeti.absLogHeight₁_le_absoluteLogHeightAff), and [the tuple's height is at most the sum of the coordinates' heights](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/ScalarSum.html#TauCeti.absoluteLogHeightAff_le_scalarSumHeight). The real and imaginary part bounds are in place too; the upper bound, earlier reported missing, is in the tree.
- **§§0.14–0.15:** done for the relative height over the base field. The forms of these estimates for the normalized height h_K are missing, and so is §0.15's comparison of two morphisms whose O(1) pullbacks are isomorphic.
- **§0.9:** [generalized global fields](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/GeneralizedGlobalField.html#Height.GeneralizedGlobalField) and the number-field instance exist, and so do the local norm facts. `extend` and its laws do not.
- **§0.14a:** untouched apart from the projective Nullstellensatz certificate.
- **Untouched:** §§0.10–0.12, 0.16–0.17 and 0.19–0.35.

Layers 1–6 are untouched. For Layer 2, the tree already has [adelic points of affine group schemes](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/AdelicPoints/Basic.html#TauCeti.AdelicPoints); §2.1 asks for arbitrary finite-type algebras.

## The frontier

- **Extension of generalized global fields (§0.9)** — define `extend` from the factors of K′ ⊗ K_v and their local degrees, and prove `extend_restrict`, `extend_trans` and `extend_numberField`. The local norm formulas are ready. The nonarchimedean formula assumes K_v ⊗ L is reduced, which excellence must provide.
- **Normalized projective heights (§§0.11–0.12)** — the field-independent height h_K over the algebraic closure and its scaling under base extension. The relative estimates of §§0.14–0.15 then only need transferring. Both wait on §0.9.
- **Uniform local comparison (§0.14a) and the rest of §0.15** — generated difference presentations with place-by-place bounds that vanish almost everywhere. They give bounded height difference for morphisms with isomorphic O(1) pullbacks.
- **Weil's height machine (§§0.16–0.17)** — the homomorphism from Pic(X) to `HeightClass`, built on §§0.11–0.15 and on the number-field machine from ArakelovGeometryAndAbelianHeights §1.13. The new fact that the class of the projective height does not depend on the coordinates is its first, projective-space case.
- **Néron–Tate heights (§§0.19–0.21)** — Tate's limit is ready. What remains is the Weil height of a symmetric bundle and the scaling [2]*L ≅ L⁴ from AbelianSchemesAndArithmeticModuli A1.4–A1.5. Then positivity, the torsion kernel and the bilinear form.
