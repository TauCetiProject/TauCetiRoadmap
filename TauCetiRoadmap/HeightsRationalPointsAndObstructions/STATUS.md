<!--tauceti-status:v1 {"roadmap":"HeightsRationalPointsAndObstructions","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf","ts":"2026-12-22T12:04:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"0.9 extended family as a generalized global field; 0.10; normalized 0.12, 0.14-0.15; 0.14a; Weil machine 0.16-0.17; Neron-Tate heights and 0.19-0.35","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"bc880b0b342f6d2ed602409320e666589c38f9ee34e8dfdc933cce0c53887bc0","roadmap":"HeightsRationalPointsAndObstructions","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
# Status: HeightsRationalPointsAndObstructions

This file documents the status of the HeightsRationalPointsAndObstructions roadmap up until `4439b07` (2026-12-22T12:04:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work so far is confined to Layer 0. Done there: height classes (§§0.1–0.8), the normalized height h_K over the algebraic closure (§0.11), heights of algebraic tuples (§0.13) and Tate's limit (§0.18). Partial: extension of places (§0.9), base change (§0.12), and the estimates of §§0.14–0.15, which hold only for the relative height. Weil's height machine and the general Néron–Tate height have not been started, and nothing has landed in Layers 1–6.

### Named results

- **Field independence and Galois invariance of the normalized height** — h_K of a tuple can be computed in any finite extension containing its coordinates ([`normalizedHeight_algHom_comp`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/GeneralizedGlobalField/NormalizedHeight.html#Height.GeneralizedGlobalField.normalizedHeight_algHom_comp)), and it is unchanged by every K-embedding of algebraic extensions ([`normalizedHeight_algHom_comp_eq_normalizedHeight`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/GeneralizedGlobalField/NormalizedHeight.html#Height.GeneralizedGlobalField.normalizedHeight_algHom_comp_eq_normalizedHeight)).
- **Ostrowski's theorem for archimedean absolute values** — every archimedean real absolute value of a field is a positive real power of an infinite place ([`exists_infinitePlace_rpow_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/InfinitePlace/Archimedean.html#AbsoluteValue.exists_infinitePlace_rpow_eq)).
- **Heights in a tower** — for L′/L/K with places extended from K, the height in L′ of a tuple from L is [L′:L] times its height in L ([`logHeight_algebraMap_of_isScalarTower`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/GeneralizedGlobalField/Tower.html#Height.GeneralizedGlobalField.logHeight_algebraMap_of_isScalarTower)).
- **Heights under morphisms given by forms** — if forms of degree d have no common nonzero zero over the algebraic closure, the map they define multiplies the relative logarithmic height of projective points by d, up to a bounded error ([`exists_abs_logHeight_projectiveFormsMap_sub_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/ProjectiveForms.html#Height.exists_abs_logHeight_projectiveFormsMap_sub_le)).
- **The elliptic canonical height as a Tate limit** — on a Weierstrass curve, the canonical height is Tate's limit of the naïve height along multiplication by any m ≥ 2 ([`canonicalHeight_eq_tateLimit`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/CanonicalHeight/Limit.html#WeierstrassCurve.Affine.Point.canonicalHeight_eq_tateLimit)).

### Notable definitions and infrastructure

- **The places of a finite extension** ([`extendAbsValues`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/GeneralizedGlobalField/Extension.html#Height.GeneralizedGlobalField.extendAbsValues)) form an admissible family on L/K that satisfies the norm formula. Every base-change and field-independence statement about heights goes through it.
- **Height classes** ([`HeightClass`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/Class.html#TauCeti.HeightClass)) are real functions modulo bounded ones. The class of the projective height does not depend on the linear coordinates, and Weil's height machine is meant to take values here.
- **Tate's limit** ([`tateLimit`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/TateLimit.html#TauCeti.tateLimit)) is defined for any self-map and scaling factor, so the Néron–Tate height needs only a Weil height and its scaling input.

### Roadmap coverage

Layer 0 is partial.

- **Done:** §§0.1–0.8, §0.13 and §0.18. §0.11 is done too: [the normalized height](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/GeneralizedGlobalField/NormalizedHeight.html#Height.GeneralizedGlobalField.normalizedHeight) and its projective version come with the of_mem, algebraMap, nonneg and Galois laws. A search found no comparison with the absolute height of a number field (`absHeight_eq_absLogHeight₁`).
- **§0.9:** extension of places is defined. It restricts correctly to K and satisfies the norm formula. Missing: proof that the extended family is a generalized global field, transitivity as an equality of families, and `extend_numberField`.
- **§0.12:** done for relative heights, including towers. The normalized form h_K′ = [K′:K]·h_K waits on the §0.9 gap.
- **§§0.14–0.15:** done for the relative height over the base field. Missing: the versions for h_K, and §0.15's comparison of morphisms with isomorphic O(1) pullbacks.
- **Untouched:** §0.10, §0.14a (apart from the projective Nullstellensatz certificate), §§0.16–0.17 and §§0.19–0.35.

Layers 1–6 are untouched. A search found nothing for Mordell–Weil for abelian varieties, Brauer–Manin pairings, descent obstruction sets, Chevalley–Weil, Siegel finiteness or Manin–Mumford. The tree has only elliptic-curve inputs from other roadmaps.

## The frontier

- **The extended family as a generalized global field (§0.9)** — show that [`extendAbsValues`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/GeneralizedGlobalField/Extension.html#Height.GeneralizedGlobalField.extendAbsValues) satisfies the remaining axioms (inequivalence, discreteness, excellence) and agrees with the number-field instance for number fields. This unlocks the normalized form of §0.12.
- **Normalized forms of §§0.14–0.15** — transfer the linear-change and forms estimates from relative heights to h_K. [Computing h_K in any field containing the coordinates](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/GeneralizedGlobalField/NormalizedHeight.html#Height.GeneralizedGlobalField.normalizedHeight_eq_of_forall_mem) should reduce this to the existing relative results.
- **Uniform local comparison (§0.14a) and the rest of §0.15** — generated difference presentations with place-by-place bounds that vanish almost everywhere. These give bounded height difference for morphisms with isomorphic O(1) pullbacks.
- **Weil's height machine (§§0.16–0.17)** — the homomorphism from Pic(X) to `HeightClass`, built on §§0.11–0.15 and on ArakelovGeometryAndAbelianHeights §1.13.
- **Néron–Tate heights (§§0.19–0.21)** — Tate's limit is ready, and the elliptic [Néron–Tate pairing](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/CanonicalHeight/Basic.html#WeierstrassCurve.Affine.neronTatePairing) exists. The general case still needs the Weil height of a symmetric bundle and the scaling [2]*L ≅ L⁴ from AbelianSchemesAndArithmeticModuli A1.4–A1.5.
