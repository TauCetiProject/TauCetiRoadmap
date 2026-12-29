<!--tauceti-status:v1 {"roadmap":"LefschetzPencilsAndVanishingCyclesPartII","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"}],"readme_sha":"543aed96a7eb0cd8e90be6869acccd27ee6a9be0e3c625f474b775ab0a48e4e7","roadmap":"LefschetzPencilsAndVanishingCyclesPartII","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: LefschetzPencilsAndVanishingCyclesPartII

This file documents the status of the LefschetzPencilsAndVanishingCyclesPartII roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap is complete. Over any field, a smooth rational point has a curve through it, over the same field, that meets a prescribed dense open set, and both layers beneath that theorem are done. The residue-field identity at the marks is not a separate Lean statement. The main theorem's documentation derives it from existing lemmas instead.

### Named results

- **The same-field curve through a smooth rational point** ([`exists_same_field_curve`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Morphisms/Smooth/SameFieldCurve.html#AlgebraicGeometry.Scheme.Hom.exists_same_field_curve)) — suppose a `k`-rational point `y` of `Y` has a smooth open neighbourhood `V`, and `U ∩ V` is dense in `V`. Then some affine, geometrically integral curve, smooth of relative dimension one over `k`, maps a `k`-point `c` to `y`, and the preimage of `U` in it is nonempty and dense. No projectivity is assumed, and over `𝔽_q` no power of Frobenius arises (TauCeti#49783).
- **The marked étale curve** ([`exists_marked_etale_curve`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineSpace/PolynomialGraph/MarkedComponent.html#AlgebraicGeometry.Scheme.Hom.exists_marked_etale_curve)) — the same conclusion for an étale chart `V → 𝔸^m_k` with `y` over the origin. Here the curve is étale over the line and compatible with a Kronecker graph.
- **The cone counterexample** ([`preimage_basicOpen_sup_basicOpen_eq_bot_of_not_isSquare`](https://taucetiproject.org/docs/TauCeti/Examples/AlgebraicGeometry/Morphisms/Smooth/SameFieldCurve.html#TauCeti.AlgebraicGeometry.preimage_basicOpen_sup_basicOpen_eq_bot_of_not_isSquare)) — for `a` a non-square in `k`, no geometrically integral curve through the vertex of `x² = a w²` meets the punctured cone, so smoothness at `y` cannot be dropped. The proof uses the fact that `k` is algebraically closed in the function field, not the README's Frobenius argument.
- **The boundary polynomial** ([`exists_ne_zero_image_subset_zeroLocus`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Morphisms/LocallyQuasiFinite.html#AlgebraicGeometry.Scheme.Hom.exists_ne_zero_image_subset_zeroLocus)) — under a locally quasi-finite morphism from an integral affine scheme, a proper closed subset maps into the zero locus of a nonzero element. This is more general than the étale-chart statement the README asked for.
- **The avoiding Kronecker graph** ([`exists_avoiding_graph`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineSpace/PolynomialGraph/Basic.html#AlgebraicGeometry.exists_avoiding_graph)) — over any commutative ring, a nonzero polynomial in `m` variables pulls back to a nonzero polynomial along some graph `T ↦ (T, T^B, …, T^(B^(m−1)))` with `B ≥ 2`. The proof rests on [coefficients surviving bounded substitution](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/PolynomialGraph.html#MvPolynomial.coeff_polynomialGraph).

### Notable definitions and infrastructure

- [The marked component](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineSpace/PolynomialGraph/MarkedComponent.html#AlgebraicGeometry.Scheme.Hom.markedComponent) is the connected component through `(y, 0)` of the graph pulled back along the chart. It is affine, smooth of relative dimension one and geometrically integral. It also [survives extension of the base field](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineSpace/PolynomialGraph/MarkedComponent.html#AlgebraicGeometry.Scheme.Hom.coe_pullback_fst_preimage_markedComponent): after base change it is still the component through the mark, and the good open stays dense in it.
- [Residue-field bijectivity along a section](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/RationalPoint/Basic.html#TauCeti.AlgebraicGeometry.residueFieldMap_bijective_of_section_comp) — at a point in the image of a section, a morphism over the base induces a bijection of residue fields. This lemma, together with [bijectivity of evaluation at a rational point](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/RationalPoint/Basic.html#TauCeti.AlgebraicGeometry.descResidueField_bijective_of_section), is what the main theorem's documentation cites to show that `g` induces the identity of `k` on residue fields at the marks. That identity is what lets Frobenius at `c` map to Frobenius at `y`.
- [The base-`B` Kronecker substitution](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/PolynomialGraph.html#MvPolynomial.polynomialGraph), identified with Tau Ceti's weighted substitution. It is surjective for `m > 0`, so its spectrum is a closed immersion of the line.

### Roadmap coverage

Layer 1 is done: the substitution and its API, the coefficient theorem, surjectivity, the closed-immersion graph and the avoiding graph. Layer 2 is done. That covers the boundary polynomial (§2.1, in greater generality), the marked component with its API, its identity-chart check and its compatibility with extension of the base field (§2.2), the marked étale curve (§2.3), and the same-field curve with its cone counterexample (§2.4). For the §2.4 residue-field identity at the marks, the theorem's documentation names the three equations in its conclusion and the lemmas they feed into. The project chose this over restating the identity as a separate result.

## The frontier

- **Downstream consumers.** The curve step in Kisin–Zhou's independence-of-ℓ arguments (§§5.2–5.3) can now cite `exists_same_field_curve`. Lisse sheaves, Frobenius classes and the Shimura-variety setting belong to the consuming roadmaps, not to this one.
- **A stated residue-field corollary, if a consumer wants one.** The derivation is written out in the documentation, but a consumer still has to run it. A one-line corollary of `exists_same_field_curve` would save that step. It needs no new mathematics.
