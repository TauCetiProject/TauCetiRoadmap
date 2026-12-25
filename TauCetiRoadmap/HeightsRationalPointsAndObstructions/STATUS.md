<!--tauceti-status:v1 {"roadmap":"HeightsRationalPointsAndObstructions","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"0.10 beyond curves; normalized 0.12 and 0.14-0.15; 0.14a; Weil machine 0.16-0.17; general Neron-Tate heights and 0.19-0.35","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"every named theorem; only group-cohomology inputs to 3.8f and finiteness of nonabelian H1 have landed","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"all but the abstract Boxall displacement lemma of 5.6b, including formal torsion finiteness and Manin-Mumford","state":"partial"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"bc880b0b342f6d2ed602409320e666589c38f9ee34e8dfdc933cce0c53887bc0","roadmap":"HeightsRationalPointsAndObstructions","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: HeightsRationalPointsAndObstructions

This file documents the status of the HeightsRationalPointsAndObstructions roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of the work so far is in Layer 0. Done there: height classes (§§0.1–0.8), generalized global fields and their finite extensions (§0.9), the normalized height h_K (§0.11), heights of algebraic tuples (§0.13) and Tate's limit (§0.18). Partial: §0.10 (curves only), and base change and the estimates of §§0.12–0.15, which hold only for the relative height. Weil's height machine and the general Néron–Tate height have not been started. Layers 3 and 5 have their first algebraic ingredients, and Layers 1, 2, 4 and 6 are untouched.

### Named results

- **Finite extensions of generalized global fields** — a finite extension of a generalized global field is again one. The extension is transitive in towers and gives back the usual family for number fields ([`extend`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/GeneralizedGlobalField/Extension/GeneralizedGlobalField.html#Height.GeneralizedGlobalField.extend), [`extend_numberField`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/GeneralizedGlobalField/Extension/NumberField.html#Height.GeneralizedGlobalField.extend_numberField)).
- **Field independence and Galois invariance of the normalized height** — h_K of a tuple can be computed in any finite extension that contains its coordinates, and every K-embedding leaves it unchanged ([`normalizedHeight_algHom_comp_eq_normalizedHeight`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/GeneralizedGlobalField/NormalizedHeight.html#Height.GeneralizedGlobalField.normalizedHeight_algHom_comp_eq_normalizedHeight)).
- **The product formula for a function field** — the place absolute values exp(−deg P·ord_P f) of a nonzero function multiply to 1 ([`finprod_absVal_eq_one`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Place/AbsoluteValue.html#TauCeti.Place.finprod_absVal_eq_one)).
- **Heights under morphisms given by forms** — suppose forms of degree d have no common nonzero zero over the algebraic closure. Then the map they define multiplies the relative logarithmic height by d, up to a bounded error ([`exists_abs_logHeight_projectiveFormsMap_sub_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/ProjectiveForms.html#Height.exists_abs_logHeight_projectiveFormsMap_sub_le)).
- **The elliptic canonical height as a Tate limit** — on a Weierstrass curve, the canonical height is Tate's limit of the naïve height along multiplication by any m ≥ 2 ([`canonicalHeight_eq_tateLimit`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/CanonicalHeight/Limit.html#WeierstrassCurve.Affine.Point.canonicalHeight_eq_tateLimit)).

### Notable definitions and infrastructure

- **Height classes** ([`HeightClass`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/Class.html#TauCeti.HeightClass)) are real functions modulo bounded ones. Weil's height machine is meant to take values here.
- **The absolute values of a function field of one variable** ([`ofIsFunctionField`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/GeneralizedGlobalField/FunctionField.html#Height.AdmissibleAbsValues.ofIsFunctionField)) form an admissible family whose common unit kernel is the constants. Heights over function fields are built on it.
- **Tate's limit** ([`tateLimit`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/TateLimit.html#TauCeti.tateLimit)) is defined for any self-map and scaling factor. The Néron–Tate height therefore needs only a Weil height and its scaling input.

### Roadmap coverage

Layer 0 is partial.

- **Done:** §§0.1–0.9, §0.11, §0.13 and §0.18. A search found no comparison of h_ℚ with the absolute height (`absHeight_eq_absLogHeight₁`), which is part of §0.11's API.
- **§0.10:** done for curves. This covers the place formula, the unit kernel and the change of constant field, and the README's ℙ¹ and ℚ(i)(t) checks are verified. Missing: the polarized higher-dimensional case, `extend_ofPolarization`, and a generalized global field structure on function fields. For excellence, only [the case of k(X)](https://taucetiproject.org/docs/TauCeti/Analysis/AbsoluteValue/Completion/GeometricallyReduced.html#AbsoluteValue.isGeometricallyReduced_completion_ratFunc) is proved, together with its transfer to finite extensions.
- **§§0.12, 0.14–0.15:** done for the relative height, including towers. Missing: the normalized versions, and §0.15's comparison of morphisms with isomorphic O(1) pullbacks.
- **Untouched:** §0.14a (apart from the projective Nullstellensatz certificate), §§0.16–0.17 and §§0.19–0.35.

**Layer 3 is partial, at the level of inputs only.** For §3.8f there are [permutation resolutions that are surjective on invariants and have H¹-acyclic free kernel](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/Permutation/Resolution.html#Rep.exists_ofMulAction_isZero_H1_kernel), H² = 0 for real tori with sign and exchanged-pair blocks, and inflation–restriction vanishing. There is also [finiteness of nonabelian H¹](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/Finite.html#TauCeti.IsTopologicallyFinitelyGenerated.finite_nonabelianH1) for topologically finitely generated groups. None of the layer's named theorems has landed.

**Layer 5 is partial in the same sense.** [Boxall's lemma](https://taucetiproject.org/docs/TauCeti/GroupTheory/Torsion/Displacement.html#TauCeti.exists_addOrderOf_pow_pow_smul_sub_eq) holds in abstract module form, which is the algebraic core of §5.6b.

**Layers 1, 2, 4 and 6 are untouched.** A search found nothing for Mordell–Weil for abelian varieties, Brauer–Manin pairings, Chevalley–Weil or Siegel finiteness. The tree has only elliptic-curve inputs from other roadmaps.

## The frontier

- **Normalized base change (§0.12)** — prove h_K′ = [K′:K]·h_K for the [extended family](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/GeneralizedGlobalField/Extension/GeneralizedGlobalField.html#Height.GeneralizedGlobalField.extend). Both prerequisites, §0.9 and the tower formula, are now in place.
- **Normalized forms of §§0.14–0.15** — transfer the linear-change and forms estimates from relative heights to h_K. [Computing h_K in any field that contains the coordinates](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/GeneralizedGlobalField/NormalizedHeight.html#Height.GeneralizedGlobalField.normalizedHeight_eq_of_forall_mem) should reduce this to the existing results.
- **Function fields as generalized global fields (§0.10)** — finish excellence for all places of a curve's function field, register the family as a generalized global field, then treat the polarized higher-dimensional case.
- **Weil's height machine (§§0.14a, 0.16–0.17)** — this needs generated difference presentations with uniform local comparison, and then the homomorphism from Pic(X) to height classes. It also depends on ArakelovGeometryAndAbelianHeights §1.13.
- **Néron–Tate heights (§§0.19–0.21)** — Tate's limit and the elliptic [Néron–Tate pairing](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/CanonicalHeight/Basic.html#WeierstrassCurve.Affine.neronTatePairing) exist. The general case still needs the Weil height of a symmetric bundle, and the scaling [2]*L ≅ L⁴ from AbelianSchemesAndArithmeticModuli A1.4–A1.5.
