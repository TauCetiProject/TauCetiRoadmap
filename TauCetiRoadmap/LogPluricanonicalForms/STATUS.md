<!--tauceti-status:v1 {"roadmap":"LogPluricanonicalForms","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.1 SNC/AlgebraicSmoothPair comparison and complements; §1.2 log-differential identification, local generators, unit changes","state":"partial"},{"id":"Layer 2","remaining":"pluriformSections, the rational-pluriform membership criterion, and NegLogKodaira","state":"untouched"},{"id":"Layer 3","remaining":"determinant adjunction on smooth charts and specialization to a supplied fiber","state":"untouched"},{"id":"Layer 4","remaining":"generic nonvanishing and negLogKodaira_of_general_fiber","state":"untouched"}],"readme_sha":"1a92571682e77c2d6848ada10719300488c289cb0c88eca07259442b7919328c","roadmap":"LogPluricanonicalForms","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: LogPluricanonicalForms

This file documents the status of the LogPluricanonicalForms roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work has begun at the bottom of Layer 1. The twisted canonical line is defined, along with its empty-boundary and pullback comparisons. The logarithmic interpretation, the strict normal-crossing chart comparison and all of Layers 2–4 have not begun, so none of the headline results (generic nonvanishing, `negLogKodaira_of_general_fiber`) are close yet.

### Notable definitions and infrastructure

- **The twisted canonical line** — [`logCanonical`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Differentials/LogCanonical.html#TauCeti.AlgebraicGeometry.logCanonical) is `det Ω_{X/R} ⊗ 𝒪_X(E)` for a smooth scheme and an effective Cartier boundary, with the pole twist taken as the dual of the invertible ideal. Every later layer is built from its tensor powers. For the [empty boundary](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Differentials/LogCanonical.html#TauCeti.AlgebraicGeometry.logCanonicalTopIso) it is the ordinary canonical line.
- **Pullback of the twisted canonical line** — [`pullbackLogCanonicalIso`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Differentials/LogCanonical.html#TauCeti.AlgebraicGeometry.pullbackLogCanonicalIso) identifies `f^* ω_Y(E)` with `ω_X(f⁻¹E)` when the cotangent map of `f` is an isomorphism, as for open immersions and isomorphisms, and `f⁻¹E` is effective Cartier. This gives the restriction-to-opens and isomorphism-invariance items of §1.2. It does not cover the fiber restriction of Layer 3, where the cotangent map is not an isomorphism.
- **Pullback comparisons for the ingredients** — pullback commutes with [duals of line bundles](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LineBundle/Pullback/Dual.html#TauCeti.AlgebraicGeometry.InvertibleSheaf.pullbackDualIso), with the [invertible ideal of an effective Cartier divisor](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EffectiveCartierDivisor/Pullback.html#AlgebraicGeometry.Scheme.IdealSheafData.IsEffectiveCartier.pullbackToInvertibleSheafIso) and, along maps with invertible cotangent map, with the [canonical line](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Differentials/Forms/Pullback.html#TauCeti.AlgebraicGeometry.pullbackDetRelativeDifferentialsIso).

### Roadmap coverage

Layer 1 is partial. In §1.2 the definition, its Picard class, the empty-boundary identification and compatibility with open restriction and isomorphisms are in place. What remains of §1.2 is the identification with top logarithmic differentials for reduced strict normal crossings, local generators and unit changes of a boundary equation, and the `𝔸¹`/`ℙ¹` checks. §1.1, which compares `IsStrictNormalCrossings` with `AlgebraicSmoothPair` and treats boundary complements, is untouched. Layers 2, 3 and 4 are untouched. Pluriform sections, the negative condition, fiber adjunction and generic nonvanishing all depend on the twisted canonical line, which was only just defined.

## The frontier

- **Finish the §1.2 API** — local generators of `ω_X(E)` from a boundary equation, invariance under a unit change of that equation, and the `ℙ¹` checks (`𝒪(−2)` for empty boundary, trivial with generator `dz/z` for `{0, ∞}`).
- **Pluriform sections (§2.1)** — define `pluriformSections` as global sections of tensor powers of the line that now exists. Then prove the rational-pluriform membership criterion ("regular after multiplying by `t^m`") for integral `X`.
- **The negative condition (§2.2)** — `NegLogKodaira` as vanishing in every positive degree, with its basic API. Once §2.1's definition is in place, this is a short step.
- **The strict normal-crossing chart comparison (§1.1)** — the equivalence of `IsStrictNormalCrossings` with `AlgebraicSmoothPair` over `ℂ`. It depends on the supplier contracts from SchemeAndStackFoundations §4.17 and AdicSpacesPartIV R4.7. Only the logarithmic interpretation needs it; the Cartier-form headline does not.
- **Determinant adjunction (§3.1)** — the canonical-line comparison for a smooth transitivity sequence. It depends on the determinant of an extension from AlgebraicVectorBundles §§3.2–3.3, and it is the prerequisite for fiber restriction and both Layer 4 headlines.
