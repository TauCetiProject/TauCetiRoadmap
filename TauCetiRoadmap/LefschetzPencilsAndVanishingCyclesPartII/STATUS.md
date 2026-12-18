<!--tauceti-status:v1 {"roadmap":"LefschetzPencilsAndVanishingCyclesPartII","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1","ts":"2026-12-10T22:04:01Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"optional: a corollary of exists_same_field_curve packaging the residue-field identity at the marks","state":"done"}],"readme_sha":"543aed96a7eb0cd8e90be6869acccd27ee6a9be0e3c625f474b775ab0a48e4e7","roadmap":"LefschetzPencilsAndVanishingCyclesPartII","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1"}-->
# Status: LefschetzPencilsAndVanishingCyclesPartII

This file documents the status of the LefschetzPencilsAndVanishingCyclesPartII roadmap up until `fd6b18a` (2026-12-10T22:04:01Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The summit is proved: over any field, a smooth rational point has a curve through it, over the same field, that meets a prescribed dense open set. Both layers are done, and so are the secondary items the previous report listed as missing: base change of the marked component, the residue-field identity in general form, and the cone counterexample. One thing has not been stated: a corollary that packages the residue fields at the marks for the same-field curve itself.

### Named results

- **The same-field curve through a smooth rational point** ([`exists_same_field_curve`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Morphisms/Smooth/SameFieldCurve.html#AlgebraicGeometry.Scheme.Hom.exists_same_field_curve)) — suppose a `k`-rational point `y` of `Y` has a smooth open neighbourhood `V`, and `U ∩ V` is dense in `V`. Then some affine, geometrically integral curve, smooth of relative dimension one over `k`, maps a `k`-point to `y`, and the preimage of `U` in it is nonempty and dense. No projectivity is assumed, and over `𝔽_q` no power of Frobenius arises (TauCeti#49783).
- **The marked étale curve** ([`exists_marked_etale_curve`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineSpace/PolynomialGraph/MarkedComponent.html#AlgebraicGeometry.Scheme.Hom.exists_marked_etale_curve)) — the same conclusion for an étale chart `V → 𝔸^m_k` with `y` over the origin. Here the curve is étale over the line and compatible with a Kronecker graph.
- **The cone counterexample** ([`preimage_basicOpen_sup_basicOpen_eq_bot_of_not_isSquare`](https://taucetiproject.org/docs/TauCeti/Examples/AlgebraicGeometry/Morphisms/Smooth/SameFieldCurve.html#TauCeti.AlgebraicGeometry.preimage_basicOpen_sup_basicOpen_eq_bot_of_not_isSquare)) — for `a` a non-square in `k`, no geometrically integral curve through the vertex of `x² = a w²` meets the punctured cone, so smoothness at `y` cannot be dropped. The proof uses the fact that `k` is algebraically closed in the function field, not the README's Frobenius argument.
- **The boundary polynomial** ([`exists_ne_zero_image_subset_zeroLocus`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Morphisms/LocallyQuasiFinite.html#AlgebraicGeometry.Scheme.Hom.exists_ne_zero_image_subset_zeroLocus)) — under a locally quasi-finite morphism from an integral affine scheme, a proper closed subset maps into the zero locus of a nonzero element. This is more general than the étale-chart statement the README asked for.
- **The avoiding Kronecker graph** ([`exists_avoiding_graph`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineSpace/PolynomialGraph/Basic.html#AlgebraicGeometry.exists_avoiding_graph)) — over any commutative ring, a nonzero polynomial in `m` variables pulls back to a nonzero polynomial along some graph `T ↦ (T, T^B, …, T^(B^(m−1)))` with `B ≥ 2`. The proof rests on [coefficients surviving bounded substitution](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/PolynomialGraph.html#MvPolynomial.coeff_polynomialGraph).

### Notable definitions and infrastructure

- [The marked component](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineSpace/PolynomialGraph/MarkedComponent.html#AlgebraicGeometry.Scheme.Hom.markedComponent) is the connected component through `(y, 0)` of the graph pulled back along the chart. It is affine, smooth of relative dimension one and geometrically integral. It also [survives extension of the base field](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineSpace/PolynomialGraph/MarkedComponent.html#AlgebraicGeometry.Scheme.Hom.coe_pullback_fst_preimage_markedComponent): after base change it is still the component through the mark, and the good open stays dense in it.
- [Residue-field bijectivity along a section](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/RationalPoint/Basic.html#TauCeti.AlgebraicGeometry.residueFieldMap_bijective_of_section_comp) — at a point in the image of a section, a morphism over the base induces a bijection of residue fields. Applied to the marks, this gives `κ(c) = κ(y) = k`, which is what lets Frobenius at `c` map to Frobenius at `y`.
- [The base-`B` Kronecker substitution](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/PolynomialGraph.html#MvPolynomial.polynomialGraph), identified with Tau Ceti's weighted substitution. It is surjective for `m > 0`, so its spectrum is a closed immersion of the line.

### Roadmap coverage

Layer 1 is done: the substitution and its API, the coefficient theorem, surjectivity, the closed-immersion graph and the avoiding graph. Layer 2 is done. That covers the boundary polynomial (§2.1, in greater generality), the marked component with its API, its identity-chart check and its compatibility with extension of the base field (§2.2), the marked étale curve (§2.3), and the same-field curve with its cone counterexample (§2.4). The §2.4 residue-field identity at the marks is available as general lemmas on morphisms over a base with a section. It is not stated as a corollary of the same-field curve theorem.

## The frontier

- **Residue fields at the marks, packaged.** A one-line corollary of `exists_same_field_curve` could record that `κ(c) → κ(y)` is the identity of `k`, so that geometric Frobenius at `c` maps to the one at `y`. The general lemmas are already in place, so no new mathematics is needed.
- **Downstream consumers.** The curve step in Kisin–Zhou's independence-of-ℓ arguments (§§5.2–5.3) can now cite `exists_same_field_curve`. Lisse sheaves, Frobenius classes and the Shimura-variety setting belong to the consuming roadmaps.
