<!--tauceti-status:v1 {"roadmap":"LogPluricanonicalForms","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31","ts":"2026-12-23T15:06:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.1 packaged iff with AlgebraicSmoothPair (chart-level directions done); §1.2 log-form identification, local generators, unit changes","state":"partial"},{"id":"Layer 2","remaining":"§2.1 rational-pluriform embedding and t^m membership criterion; unit-change invariance of boundary equations","state":"partial"},{"id":"Layer 3","remaining":"§3.2 basis trivialisation of the base factor and its independence; open-restriction/gluing compatibility; §3.1 local wedge agreement unclear","state":"partial"},{"id":"Layer 4","remaining":"§4.1 stated for specialised pluriforms (line-bundle form exists); negLogKodaira_of_general_fiber (§4.2)","state":"partial"}],"readme_sha":"1a92571682e77c2d6848ada10719300488c289cb0c88eca07259442b7919328c","roadmap":"LogPluricanonicalForms","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31"}-->
# Status: LogPluricanonicalForms

This file documents the status of the LogPluricanonicalForms roadmap up until `ab545a0` (2026-12-23T15:06:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Fiber adjunction now exists, and with it restriction of pluriforms to a smooth fiber. Layer 3's construction is therefore in place, and Layer 4 has its key line-bundle lemma. Layers 1 and 2 are still partial: the logarithmic identification, the rational-pluriform criterion and the packaged chart equivalence are missing. Neither Layer 4 milestone is stated yet, including the headline `negLogKodaira_of_general_fiber`.

### Named results

- **The adjunction formula for the twisted canonical line** — for smooth `f : X → Y` and the fiber `F` over an `R`-point `y`, with effective Cartier pulled-back boundary, it gives `i^*ω_X(E) ≅ (y^* det Ω_Y)|_F ⊗ ω_F(E_F)`, base factor first ([`fiberLogCanonicalIso`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Differentials/FiberAdjunction.html#TauCeti.AlgebraicGeometry.fiberLogCanonicalIso)).
- **Relative differentials commute with base change** — for a cartesian square `X' = X ×_Y Y'`, the map `g^*Ω_{X/Y} → Ω_{X'/Y'}` is an isomorphism, which is what identifies `Ω_{X/Y}` restricted to a fiber with `Ω_F` ([`isIso_cotangentCokernelPullbackHom`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Differentials/Cotangent/CokernelPullback.html#TauCeti.AlgebraicGeometry.isIso_cotangentCokernelPullbackHom)).
- **Determinant adjunction for a smooth morphism** — the short exact cotangent sequence gives `det Ω_X ≅ f^* det Ω_Y ⊗ det Ω_{X/Y}` ([`determinantCotangentIso`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Differentials/Cotangent/Sequence.html#TauCeti.AlgebraicGeometry.determinantCotangentIso)). A form in locally constant rank, [`detCotangentIso`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Differentials/Cotangent/Sequence.html#TauCeti.AlgebraicGeometry.detCotangentIso), feeds the fiber formula.
- **Generic nonvanishing of a section under base change** — over an open `V` where `f` is open, a nonzero section of a line bundle on an integral scheme stays nonzero on every base change meeting some nonempty open `U ⊆ V` ([`exists_open_pullbackSections_ne_zero`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LineBundle/NonvanishingLocus.html#AlgebraicGeometry.Scheme.Hom.exists_open_pullbackSections_ne_zero)).
- **Strict normal-crossings divisors have algebraic charts** — over a perfect field, every point has an affine open on which the divisor is a product of étale coordinates ([`exists_algebraicChart_of_perfectField`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/NormalCrossings/AlgebraicChart.html#AlgebraicGeometry.Scheme.IdealSheafData.IsStrictNormalCrossings.exists_algebraicChart_of_perfectField)). Conversely, [chart boundaries are strict normal crossings](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/SmoothPair/AlgebraicChart/StrictNormalCrossings.html#TauCeti.SmoothPair.AlgebraicChart.isStrictNormalCrossings).

### Notable definitions and infrastructure

- **The twisted canonical line** — [`logCanonical`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Differentials/LogCanonical.html#TauCeti.AlgebraicGeometry.logCanonical) is `det Ω_X ⊗ 𝒪_X(E)`, with the pole twist taken as the dual of the invertible ideal. It pulls back along any given identification of canonical lines, which is how the fiber formula is assembled.
- **Pluriforms and the negative condition** — [`pluriformSections`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Differentials/Pluriforms.html#TauCeti.AlgebraicGeometry.pluriformSections) carry a degree-adding product without zero divisors and nonvanishing loci that behave well under pullback. [`NegLogKodaira`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Differentials/Pluriforms.html#TauCeti.AlgebraicGeometry.NegLogKodaira) has the §2.2 API, including the rule that one nonzero positive pluriform excludes it.
- **Restriction of pluriforms to a fiber** — [`fiberPluriformRestriction`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Differentials/FiberAdjunction.html#TauCeti.AlgebraicGeometry.fiberPluriformRestriction) sends a pluriform on `X` to a section on `F` twisted by the base factor. On a reduced fiber, the restriction [vanishes exactly when the fiber misses the nonvanishing locus](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Differentials/FiberAdjunction.html#TauCeti.AlgebraicGeometry.fiberPluriformRestriction_eq_zero_iff). This is the bridge Layer 4's argument crosses.

### Roadmap coverage

**Layers 1 and 2** are partial and did not change in this window. In §1.1, both directions hold chart by chart, but there is no packaged equivalence with `AlgebraicSmoothPair`, a name the tree does not contain. In §1.2, the top-logarithmic-form identification, local generators and unit changes are missing. In Layer 2, pluriforms and all of §2.2 are done, but the §2.1 rational-pluriform embedding and its `t^m` membership criterion are not.

**Layer 3** is partial. §3.1's global comparison is done, though agreement with the local wedge formula is not clearly established. The §3.2 isomorphism and degree-`m` restriction are done over any `R`-point. Two parts remain open: trivialising the base factor by a chosen basis, with independence from that choice, and compatibility with open restriction, gluing and the rational comparison.

**Layer 4** is partial. The line-bundle generic-nonvanishing lemma and the fiber vanishing criterion exist, but neither §4.1 nor §4.2 is stated.

## The frontier

- **Generic nonvanishing for pluriforms (§4.1)** — apply [`exists_open_pullbackSections_ne_zero`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LineBundle/NonvanishingLocus.html#AlgebraicGeometry.Scheme.Hom.exists_open_pullbackSections_ne_zero) to a nonzero positive pluriform over the smooth locus `V`. Then read off nonzero specialisation from the fiber criterion on reduced fibers. What remains is mainly assembly, together with openness of `f` restricted over `V`.
- **The negative-fiber implication (§4.2)** — state and prove `negLogKodaira_of_general_fiber` by case analysis on `NegLogKodaira X hE`, taking `U = V` in the negative case. It depends only on §4.1.
- **Rational pluriforms (§2.1)** — embed pluriform sections into tensor powers of `∧ⁿ Ω_{K(X)/ℂ}` for integral `X`, and characterise the image by regularity after multiplying by `t^m`.
- **Logarithmic identification (§1.2)** — chart-level generators `(dx₁ ∧ ⋯ ∧ dx_n)/(x₁⋯x_a)` of `ω_X(E)` and unit changes of the boundary equation.
- **Packaging §1.1** — combine the chart-level results into the equivalence with `AlgebraicSmoothPair`. This is blocked on that structure from AdicSpacesPartIV R4.7, which the tree does not show.
