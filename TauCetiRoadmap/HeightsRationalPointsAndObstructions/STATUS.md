<!--tauceti-status:v1 {"roadmap":"HeightsRationalPointsAndObstructions","to_sha":"6aee8e6b5fa1e9e5eb743d6010cc6623ef6370a8","ts":"2026-12-10T06:51:49Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"extend in 0.9; 0.10-0.12; tuple upper bound in 0.13; 0.14-0.14a; normalized and O(1) parts of 0.15; Weil machine 0.16-0.17; Neron-Tate heights and 0.19-0.35","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"7e9853f313c4188235ea8c4d7b3b50a08f5a2b2854315a912bde2b9ce195cdde","roadmap":"HeightsRationalPointsAndObstructions","to_sha":"6aee8e6b5fa1e9e5eb743d6010cc6623ef6370a8"}-->
# Status: HeightsRationalPointsAndObstructions

This file documents the status of the HeightsRationalPointsAndObstructions roadmap up until `6aee8e6` (2026-12-10T06:51:49Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work has started only in Layer 0. Height classes (§§0.1–0.8) and Tate's limit (§0.18) are done. The height estimate for morphisms given by forms (§0.15), most of §0.13 and the local inputs for extending places (§0.9) have landed, but normalized projective heights, Weil's height machine and the Néron–Tate height have not been started. Nothing has landed in Layers 1–6.

### Named results

- **Heights under morphisms given by forms** — if forms of degree d have no common nonzero zero over the algebraic closure, the map they define multiplies the logarithmic height of projective points by d up to a bounded error. This is also proved on an algebraic set cut out by homogeneous equations ([`exists_abs_logHeight_projectiveFormsMap_sub_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/ProjectiveForms.html#Height.exists_abs_logHeight_projectiveFormsMap_sub_le), [`exists_abs_logHeight_eval_sub_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/ProjectiveForms.html#Height.exists_abs_logHeight_eval_sub_le)).
- **The local norm formula** — over a nonarchimedean v with K_v ⊗ L reduced, the extensions of v to L, each raised to its local degree, multiply to v of the norm ([`prod_extension_pow_finrank`](https://taucetiproject.org/docs/TauCeti/Analysis/AbsoluteValue/Extension.html#AbsoluteValue.prod_extension_pow_finrank)). The archimedean form holds for arbitrary fields, with complex places counted twice ([`prod_placesOver_pow_mult_eq_apply_norm`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/InfinitePlace/Mult.html#NumberField.InfinitePlace.prod_placesOver_pow_mult_eq_apply_norm)).
- **Heights of real and imaginary parts** — for algebraic x, both Re x and Im x have height at most 2h(x) + 2 log 2 ([`absLogHeight₁_re_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/RealImaginaryPart.html#Complex.absLogHeight₁_re_le), [`absLogHeight₁_im_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/RealImaginaryPart.html#Complex.absLogHeight₁_im_le)) and degree at most the square of the degree of x.
- **Uniqueness of Tate's limit** — when f scales by d > 1 along a self-map up to a bounded error, its Tate limit is the only function at bounded distance from f that scales exactly by d ([`tateLimit_eq_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/TateLimit.html#TauCeti.tateLimit_eq_iff)).
- **The elliptic canonical height as a Tate limit** — on a Weierstrass curve, the existing canonical height is Tate's limit of the naïve height along multiplication by any m ≥ 2, with scaling factor m² ([`canonicalHeight_eq_tateLimit`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/CanonicalHeight/Limit.html#WeierstrassCurve.Affine.Point.canonicalHeight_eq_tateLimit)).

### Notable definitions and infrastructure

- **Height classes** ([`HeightClass`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/Class.html#TauCeti.HeightClass)) are real functions modulo uniformly bounded ones, with pullback. Whether a function is Northcott depends only on its class. Weil's height machine and the Néron–Tate heights are meant to take values here.
- **Tate's limit** ([`tateLimit`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/TateLimit.html#TauCeti.tateLimit)) is defined for an abstract self-map and scaling factor. The Néron–Tate height (§0.19) then needs only a Weil height and its scaling input.
- **Extensions of a nonarchimedean absolute value** ([`AbsoluteValue.extension`](https://taucetiproject.org/docs/TauCeti/Analysis/AbsoluteValue/Extension.html#AbsoluteValue.extension)) come from the maximal ideals of K_v ⊗ L, via the spectral norm of the residue field. This gives a [bijection](https://taucetiproject.org/docs/TauCeti/Analysis/AbsoluteValue/Extension.html#AbsoluteValue.maximalSpectrumEquivLiesOver) with all extensions, and weak approximation is proved. This is the local description that extending a generalized global field to a finite extension needs.

### Roadmap coverage

Layer 0 is partial:

- **Done:** §§0.1–0.8 and §0.18.
- **§0.9:** [generalized global fields](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/GeneralizedGlobalField.html#Height.GeneralizedGlobalField) and their number-field instance exist, and the local norm and finiteness facts for both kinds of place have landed. `extend` and its transitivity have not.
- **§0.13:** most of it is done in absolute-height form, namely the coordinate lower bound and the real and imaginary part bounds. The upper bound h([1:x₁:…:xₘ]) ≤ Σ h(xᵢ) is missing.
- **§0.15:** the degree-d estimate for forms is done for points over the base field, with the relative height.
- **§0.14a:** untouched apart from the projective Nullstellensatz certificate.
- **Untouched:** §§0.10–0.12, 0.14, 0.16–0.17 and 0.19–0.35.

Layers 1 (Mordell–Weil and the trace), 2 (adelic points and Brauer evaluation), 3 (torsor descent), 4 (curves and integral points), 5 (cosets, Manin–Mumford, Mordell–Lang, Bogomolov) and 6 (rational points by genus) are untouched.

## The frontier

- **Extension of generalized global fields (§0.9)** — define `extend` from the factors of K′ ⊗ K_v and their local degrees, and prove `extend_restrict`, `extend_trans` and `extend_numberField`. The local norm formulas are ready. The nonarchimedean one assumes K_v ⊗ L is reduced, so the excellence hypothesis has to supply that.
- **Normalized projective heights (§§0.11–0.12)** — the field-independent height h_K over the algebraic closure and its scaling under base extension. These wait on §0.9.
- **Completing §§0.13–0.15** — the tuple upper bound, bounded change under linear coordinate changes, and the uniform local comparison of §0.14a. Then transfer the forms estimate to h_K and compare morphisms whose O(1) pullbacks are isomorphic.
- **Weil's height machine (§§0.16–0.17)** — the homomorphism from Pic(X) to `HeightClass`, built on §§0.11–0.15 and on the number-field machine from ArakelovGeometryAndAbelianHeights §1.13.
- **Néron–Tate heights (§§0.19–0.21)** — Tate's limit is ready. What remains is the Weil height of a symmetric bundle and the scaling [2]*L ≅ L⁴ from AbelianSchemesAndArithmeticModuli A1.4–A1.5, followed by positivity, the torsion kernel and the bilinear form.
