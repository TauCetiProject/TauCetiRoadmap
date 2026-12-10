<!--tauceti-status:v1 {"roadmap":"LefschetzPencilsAndVanishingCyclesPartII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"optional API: base change of the marked component along a field extension, and a packaged residue-field identity at the marks","state":"done"}],"readme_sha":"543aed96a7eb0cd8e90be6869acccd27ee6a9be0e3c625f474b775ab0a48e4e7","roadmap":"LefschetzPencilsAndVanishingCyclesPartII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: LefschetzPencilsAndVanishingCyclesPartII

This file documents the status of the LefschetzPencilsAndVanishingCyclesPartII roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The summit is proved: over any field, a smooth rational point has a curve through it over the same field that meets a prescribed dense open set. Both layers are done. Two secondary items from the README do not appear among the landed declarations: the marked component's compatibility with extension of the base field, and a packaged residue-field statement at the marks.

### Named results

- **The same-field curve through a smooth rational point** ([`exists_same_field_curve`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Morphisms/Smooth/SameFieldCurve.html#AlgebraicGeometry.Scheme.Hom.exists_same_field_curve)) — if a `k`-rational point `y` of `Y` has a smooth open neighbourhood `V` with `U ∩ V` dense in `V`, there is an affine, geometrically integral curve, smooth of relative dimension one over `k`, mapping a `k`-point to `y`, in which the preimage of `U` is nonempty and dense. No projectivity is assumed, and over `𝔽_q` no power of Frobenius arises (TauCeti#49783).
- **The marked étale curve** ([`exists_marked_etale_curve`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineSpace/PolynomialGraph/MarkedComponent.html#AlgebraicGeometry.Scheme.Hom.exists_marked_etale_curve)) — the same conclusion for an étale chart `V → 𝔸^m_k` with `y` over the origin. The curve is étale over the line, and `g` is compatible with a Kronecker graph.
- **The boundary polynomial** ([`exists_ne_zero_image_subset_zeroLocus`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Morphisms/LocallyQuasiFinite.html#AlgebraicGeometry.Scheme.Hom.exists_ne_zero_image_subset_zeroLocus)) — under a locally quasi-finite morphism from an integral affine scheme, a proper closed subset maps into the zero locus of a nonzero element. This is more general than the étale-chart statement the README asked for.
- **The avoiding Kronecker graph** ([`exists_avoiding_graph`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineSpace/PolynomialGraph/Basic.html#AlgebraicGeometry.exists_avoiding_graph)) — any nonzero polynomial in `m` variables pulls back to a nonzero polynomial along some graph `T ↦ (T, T^B, …, T^(B^(m−1)))` with `B ≥ 2`, over any commutative ring. Over `𝔽_2` there is a polynomial vanishing on every rational line through the origin, so straight lines alone would not be enough.
- **Coefficients survive bounded Kronecker substitution** ([`coeff_polynomialGraph`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/PolynomialGraph.html#MvPolynomial.coeff_polynomialGraph)) — when every exponent is below `B`, each coefficient of `h` reappears in the image. The proof goes through [uniqueness of base-`B` digits](https://taucetiproject.org/docs/TauCeti/Data/Finsupp/Weight.html#Finsupp.injOn_weight_pow).

### Notable definitions and infrastructure

- [The base-`B` Kronecker substitution](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/PolynomialGraph.html#MvPolynomial.polynomialGraph). It is identified with Tau Ceti's weighted substitution, which makes the general coefficient and injectivity theorems apply directly. It is surjective for `m > 0`, so its spectrum is a closed immersion of the line.
- [The marked component](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineSpace/PolynomialGraph/MarkedComponent.html#AlgebraicGeometry.Scheme.Hom.markedComponent) is the connected component through `(y, 0)` of the pullback of the graph along the chart. Instances show it is affine, smooth of relative dimension one and geometrically integral. With these, the curve is chosen correctly even when the pullback is disconnected.
- [An étale chart centred at a rational point](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Morphisms/Smooth/RationalPoint.html#AlgebraicGeometry.Smooth.exists_etale_chart_of_section) reduces a general smooth rational point to the chart case. It works together with an integral affine neighbourhood and translation of a rational point to the origin.

### Roadmap coverage

Layer 1 is done: the substitution and its API, the coefficient theorem, surjectivity, the closed-immersion graph and the avoiding graph. Layer 2 is done for its theorems: the boundary polynomial (§2.1, in greater generality), the marked component and its API (§2.2), the marked étale curve (§2.3) and the same-field curve (§2.4). Two README items are absent from the landed declarations. The first is the §2.2 bullet on extension of the base field. The second is a packaged form of the residue-field identity at the marks. The README presents that identity as a direct application of existing Tau Ceti lemmas on sections.

## The frontier

- **Base change of the marked component.** For a field extension `K/k`, `C_K` should be the marked component of `W_K`, with projections the base changes of `g` and `q` and a dense good open. This has not been stated.
- **Residue fields at the marks.** A corollary of `exists_same_field_curve` could record that `κ(c) = κ(y) = k` with the identity map, so that geometric Frobenius at `c` maps to the one at `y`. The ingredients are existing Tau Ceti lemmas on sections, and no new mathematics is needed.
- **Downstream consumers.** The curve step in Kisin–Zhou's independence-of-ℓ arguments (§§5.2–5.3) can now cite `exists_same_field_curve`. Lisse sheaves, Frobenius classes and the Shimura-variety setting belong to the consuming roadmaps.
