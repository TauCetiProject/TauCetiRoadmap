<!--tauceti-status:v1 {"roadmap":"HeightsRationalPointsAndObstructions","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"extension in 0.9, function-field and normalized projective heights, Weil machine (0.10-0.17), Neron-Tate heights and later sections (0.19-0.35)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"7e9853f313c4188235ea8c4d7b3b50a08f5a2b2854315a912bde2b9ce195cdde","roadmap":"HeightsRationalPointsAndObstructions","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: HeightsRationalPointsAndObstructions

This file documents the status of the HeightsRationalPointsAndObstructions roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 0 has been started. Its opening block on height classes (§§0.1–0.8) and Tate's limit (§0.18) have landed, and generalized global fields (§0.9) are defined, but they cannot yet be extended to a finite extension. Normalized projective heights, Weil's height machine and the Néron–Tate height have not been started, and nothing has landed in Layers 1–6.

### Named results

- **Uniqueness of Tate's limit** — when f scales by d > 1 along a self-map up to a bounded error, its Tate limit is exactly the function at bounded distance from f that scales by d ([`tateLimit_eq_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/TateLimit.html#TauCeti.tateLimit_eq_iff)). It is the uniform limit of the normalized iterates ([`tendstoUniformly_tateLimit`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/TateLimit.html#TauCeti.tendstoUniformly_tateLimit)).
- **The elliptic canonical height as a Tate limit** — on a Weierstrass curve, the existing canonical height is Tate's limit of the naïve height along multiplication by any m ≥ 2, with factor m² ([`canonicalHeight_eq_tateLimit`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/CanonicalHeight/Limit.html#WeierstrassCurve.Affine.Point.canonicalHeight_eq_tateLimit)).
- **Northcott depends only on the height class** — two functions at bounded distance are Northcott together ([`northcott_congr`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/Class.html#TauCeti.HeightClass.northcott_congr)).
- **Northcott for boundedly equal pullbacks** — if f has finite fibres, h is Northcott and [g] = f*[h], then g is Northcott ([`northcott_of_pullback_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/Class.html#TauCeti.HeightClass.northcott_of_pullback_eq)).
- **Surjective maps detect height classes** — pullback of classes along a surjection is injective ([`pullback_injective_of_surjective`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/Class.html#TauCeti.HeightClass.pullback_injective_of_surjective)).

### Notable definitions and infrastructure

- **Height classes** ([`HeightClass`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/Class.html#TauCeti.HeightClass)) are real functions modulo uniformly bounded ones, with linear pullback. Weil's height machine and the Néron–Tate heights are meant to take values in this space.
- **Tate's limit** ([`tateLimit`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/TateLimit.html#TauCeti.tateLimit)) is defined for an abstract self-map and scaling factor, and it is additive, homogeneous and invariant under bounded error. Building the Néron–Tate height (§0.19) from a Weil height then needs only the scaling input.
- **Generalized global fields** ([`GeneralizedGlobalField`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/GeneralizedGlobalField.html#Height.GeneralizedGlobalField)) are a common base for number-field and function-field heights. Only the [number-field instance](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/GeneralizedGlobalField.html#Height.GeneralizedGlobalField.ofNumberField) exists so far.

### Roadmap coverage

Layer 0 is partial. Sections 0.1–0.8 and 0.18 are done. Section 0.9 has its class and number-field instance, but extension to finite extensions and its transitivity are missing. Sections 0.10–0.17 (function-field polarizations, normalized projective heights, the Weil machine) and 0.19–0.35 (Néron–Tate heights, point metrics, families, cycle heights) are untouched. Layers 1 (Mordell–Weil and the trace), 2 (adelic points and Brauer evaluation), 3 (torsor descent), 4 (curves and integral points), 5 (cosets, Manin–Mumford, Mordell–Lang, Bogomolov) and 6 (rational points by genus) are untouched.

## The frontier

- **Extension of generalized global fields (§0.9)** — define `extend` to a finite extension using local degrees, with `extend_restrict`, `extend_trans` and `extend_numberField`. Sections 0.11–0.12 need it.
- **Normalized projective heights (§§0.11–0.15)** — the field-independent height h_K on projective tuples over the algebraic closure, its behaviour under base extension, and bounded change under linear maps and morphisms to projective space. All of this depends on §0.9 being finished.
- **Weil's height machine (§0.16)** — the homomorphism from Pic(X) to `HeightClass`, built on §§0.11–0.15 and on the number-field height machine from ArakelovGeometryAndAbelianHeights §1.13.
- **Néron–Tate heights (§§0.19–0.21)** — Tate's limit is ready. What remains is the Weil height of a symmetric bundle and the cube-formula scaling [2]*L ≅ L⁴ from AbelianSchemesAndArithmeticModuli A1.4–A1.5, followed by positivity, the torsion kernel and the bilinear form.
- **Mordell–Weil (§1.7)** — this needs §§0.18–0.21 together with weak Mordell–Weil (§1.6) and its Kummer and Selmer inputs (§§1.1–1.5), none of which have been started.
