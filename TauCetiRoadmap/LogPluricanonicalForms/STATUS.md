<!--tauceti-status:v1 {"roadmap":"LogPluricanonicalForms","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696","ts":"2026-12-13T16:46:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.1 iff with AlgebraicSmoothPair (chart-level directions done); §1.2 log-differential identification, local generators, unit changes","state":"partial"},{"id":"Layer 2","remaining":"§2.1 rational-pluriform embedding and t^m membership criterion; unit-change invariance of boundary equations","state":"partial"},{"id":"Layer 3","remaining":"§3.2 specialization to a supplied fiber; local wedge agreement of the §3.1 comparison unclear","state":"partial"},{"id":"Layer 4","remaining":"generic nonvanishing (§4.1) and negLogKodaira_of_general_fiber (§4.2)","state":"untouched"}],"readme_sha":"1a92571682e77c2d6848ada10719300488c289cb0c88eca07259442b7919328c","roadmap":"LogPluricanonicalForms","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696"}-->
# Status: LogPluricanonicalForms

This file documents the status of the LogPluricanonicalForms roadmap up until `2e5ce2b` (2026-12-13T16:46:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1–3 are each partly built. The twisted canonical line, its pluriform sections and the negative condition exist. So does the canonical-line comparison for a smooth morphism, and both directions of the strict-normal-crossings/chart comparison exist chart by chart. Still missing are the rational-pluriform criterion, the logarithmic identification and specialization to a fiber. Layer 4 has not begun, so generic nonvanishing and `negLogKodaira_of_general_fiber` are not yet in reach.

### Named results

- **Determinant adjunction for a smooth morphism** — for smooth `f : X → Y` between smooth schemes, [`determinantCotangentIso`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Differentials/CotangentSequence.html#TauCeti.AlgebraicGeometry.determinantCotangentIso) identifies `det Ω_X` with `f^* det Ω_Y ⊗ det Ω_{X/Y}`, base factor first. Its Picard-class form is [`mk_determinant_relativeDifferentials`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Differentials/CotangentSequence.html#TauCeti.AlgebraicGeometry.LineBundleClass.mk_determinant_relativeDifferentials).
- **Exactness of the cotangent sequence** — for smooth `f`, `0 → f^*Ω_Y → Ω_X → Ω_{X/Y} → 0` is [short exact](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Differentials/CotangentSequence.html#TauCeti.AlgebraicGeometry.shortExact_cotangentMap), and `Ω_{X/Y}` is finite locally free. Injectivity comes from the vanishing of the cotangent homology, as §3.1 prescribes.
- **Strict normal-crossings divisors have algebraic charts** — over a perfect field, every point of a smooth scheme has an affine open on which the divisor is cut out by a product of étale coordinates ([`exists_algebraicChart_of_perfectField`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/NormalCrossings/AlgebraicChart.html#AlgebraicGeometry.Scheme.IdealSheafData.IsStrictNormalCrossings.exists_algebraicChart_of_perfectField)).
- **Chart boundaries are strict normal crossings** — the coordinate hyperplanes of an algebraic chart are transverse, because their strata are regular of the expected codimension ([`AlgebraicChart.isStrictNormalCrossings`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/SmoothPair/AlgebraicChart/StrictNormalCrossings.html#TauCeti.SmoothPair.AlgebraicChart.isStrictNormalCrossings)).
- **The negative condition descends from a dense open** — if a dominant map with invertible cotangent map has a negative source pair and a reduced target, then the target pair is negative, because pulling back pluriforms is injective ([`NegLogKodaira.of_isDominant`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Differentials/Pluriforms.html#TauCeti.AlgebraicGeometry.NegLogKodaira.of_isDominant)).

### Notable definitions and infrastructure

- **The twisted canonical line** — [`logCanonical`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Differentials/LogCanonical.html#TauCeti.AlgebraicGeometry.logCanonical) is `det Ω_{X/R} ⊗ 𝒪_X(E)`, with the pole twist taken as the dual of the invertible ideal. It pulls back along open immersions and isomorphisms.
- **Pluriforms** — [`pluriformSections`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Differentials/Pluriforms.html#TauCeti.AlgebraicGeometry.pluriformSections) are the global sections of its tensor powers. They have a degree-adding product with no zero divisors on reduced irreducible schemes, degree-zero and degree-one identifications, and nonvanishing loci that behave well under products and pullback. These nonvanishing-locus facts are the tools the proof route of §4.1 uses.
- **The negative condition** — [`NegLogKodaira`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Differentials/Pluriforms.html#TauCeti.AlgebraicGeometry.NegLogKodaira) requires vanishing in every positive degree. It is invariant under isomorphism of pairs, a single nonzero positive pluriform rules it out, and so does a trivial twisted canonical class.

### Roadmap coverage

**Layer 1** is partial. In §1.1, both directions hold one chart at a time, and the [complement of an effective Cartier divisor is dense](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EffectiveCartierDivisor/SchematicDensity.html#AlgebraicGeometry.Scheme.IdealSheafData.IsEffectiveCartier.dense_support_compl). The stated equivalence with `AlgebraicSmoothPair` is not there, and no declaration of that name appears in the tree. In §1.2, the identification with top logarithmic differentials, local generators and unit changes are still missing.

**Layer 2** is partial. Pluriform sections, their product, restriction and degree-zero/one identifications, and all of §2.2's basic API are done. The rational-pluriform embedding and its membership criterion are missing, as is invariance under a unit change of boundary equation.

**Layer 3** is partial. The global determinant comparison of §3.1 is done. Whether its agreement with the local wedge formula and with chart refinement is established is not clear from the supplied material. The fiber specialization of §3.2 is untouched.

**Layer 4** is untouched.

## The frontier

- **Rational pluriforms (§2.1)** — embed `pluriformSections` into tensor powers of `∧ⁿ Ω_{K(X)/ℂ}` for integral `X`, and prove that the image consists of the forms that become regular after multiplication by `t^m`. The supplier `rationalDifferential` exists.
- **Fiber specialization (§3.2)** — construct `i^*ω_X(E) ≅ (det Ω_Y)_y ⊗ ω_F(E_F)` for a supplied fiber square, and with it the degree-m restriction map. The existing pullback comparison covers only maps whose cotangent map is an isomorphism, so this needs the new determinant comparison restricted along the fiber. It is the prerequisite for all of Layer 4.
- **Generic nonvanishing and the headline (§§4.1–4.2)** — the nonvanishing-locus and injectivity tools are in place. Once §3.2 exists, what remains is the open-image argument over `V` and the case split for `negLogKodaira_of_general_fiber`.
- **Logarithmic identification (§1.2)** — local generators `(dx₁ ∧ ⋯ ∧ dx_n)/(x₁⋯x_a)` of `ω_X(E)` from a chart, unit changes of the boundary equation, and the `𝔸¹`/`ℙ¹` checks. The chart regularity results above are the natural input.
- **Packaging §1.1** — glue the chart-level results into the iff with `AlgebraicSmoothPair`. This needs that structure from AdicSpacesPartIV R4.7, which the tree index does not show.
