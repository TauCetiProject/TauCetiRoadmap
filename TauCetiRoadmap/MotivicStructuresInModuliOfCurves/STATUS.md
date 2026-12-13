<!--tauceti-status:v1 {"roadmap":"MotivicStructuresInModuliOfCurves","to_sha":"73bedd1e65d124ebe1d7c604c8c39b36bbcce7d1","ts":"2026-12-12T21:15:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"tautological rings, kappa classes, boundary exact sequences, cusp realizations and the Chow comparison (§§0.1–0.2, 0.4–0.6)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"stack presentation of H_g (§8.1), curve-level and char-2 counts (§8.3), char-2 quadric stabilizers (§8.4), the sieve §§8.5–8.14","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"}],"readme_sha":"b49a165fd482b9156f20ba9669026bca0575cca4814270fb77867d9838aa47a8","roadmap":"MotivicStructuresInModuliOfCurves","to_sha":"73bedd1e65d124ebe1d7c604c8c39b36bbcce7d1"}-->
# Status: MotivicStructuresInModuliOfCurves

This file documents the status of the MotivicStructuresInModuliOfCurves roadmap up until `73bedd1` (2026-12-12T21:15:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two layers are partly built. In Layer 0, the stable-pair order (§0.3) is complete. In Layer 8, the hyperelliptic moments and marked counts (§§8.2–8.3) are proved for binary forms, and the quadric surfaces of §8.4 are classified, with stabilizer orders in odd characteristic. Nothing passes from forms to hyperelliptic curves yet. No other layer has begun: the README notes that Mathlib and Tau Ceti have no stack of stable curves, and a search of the tree finds no tautological rings, kappa classes, Chow–Künneth generation or genus-four counts.

### Named results

- **Stabilizers of the smooth quadric surfaces**: for odd `q`, the split quadric `ℙ¹ × ℙ¹` has a stabilizer of order `2(q³ − q)²` in `PGL₄(𝔽_q)`, and the non-split quadric has one of order `2(q⁶ − q²)` ([`natCard_projSimilitudeGroup_of_card_eq_four_of_isSquare`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/IsometryMatrices/Similitude.html#Matrix.natCard_projSimilitudeGroup_of_card_eq_four_of_isSquare), [`…_of_not_isSquare`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/IsometryMatrices/Similitude.html#Matrix.natCard_projSimilitudeGroup_of_card_eq_four_of_not_isSquare)). The cone over a conic has a stabilizer of order `q⁷ − q⁶ − q⁵ + q⁴` ([`natCard_projSimilitudeGroup_of_card_eq_four_of_rank_eq_three`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/IsometryMatrices/Similitude.html#Matrix.natCard_projSimilitudeGroup_of_card_eq_four_of_rank_eq_three)).
- **The three orbits of quadric surfaces**: over any finite field, including characteristic two, quaternary forms whose radical is at most a line are similar exactly when they have the same type: cone, split or non-split. The proof uses the discriminant in odd characteristic and Arf's theorem in characteristic two ([`exists_units_smul_equivalent_iff_of_finrank_eq_four`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Quaternary/FiniteField.html#QuadraticForm.exists_units_smul_equivalent_iff_of_finrank_eq_four)).
- **Hyperelliptic counts with three markings, over forms**: summing `#C(#C − 1)(#C − 2)` over the curves `y² = F` with `F` squarefree of degree `2g + 2` gives `#GL₂(𝔽_q) · ((q² + 3q − 1)q^{2g} − 3q)`. This is the roadmap's `#H_{g,3}` multiplied by `#GL₂(𝔽_q)` ([`sum_descFactorial_three_hyperellipticPointCount`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/Point/Count.html#TauCeti.sum_descFactorial_three_hyperellipticPointCount)). The counts with one and two markings are proved alongside it.
- **The first hyperelliptic Frobenius moments, over forms**: odd powers of the trace sum to zero, and the squares sum to `(q² − 1)(q² − q)(q^{2g} − 1)` ([`sum_hyperellipticTrace_pow_of_odd`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/FrobeniusMoments.html#TauCeti.sum_hyperellipticTrace_pow_of_odd), [`sum_hyperellipticTrace_sq`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/FrobeniusMoments.html#TauCeti.sum_hyperellipticTrace_sq)).
- **Vertices of a stable graph precede the whole**: in a stable graph with at least one edge, each vertex's pair lies strictly below the total pair ([`DualGraph.IsStable.stablePairPrecedes`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/DualGraph/StablePair.html#TauCeti.DualGraph.IsStable.stablePairPrecedes)).

### Notable definitions and infrastructure

- **The projective similitude group** ([`projSimilitudeGroup`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/IsometryMatrices/Similitude.html#Matrix.projSimilitudeGroup)) is the stabilizer of a quadric in `PGL(n)`. It is invariant under congruence and has order formulas in odd and even rank, so it gives the `#Aut(Q^•)` denominators of §8.6.
- **The hyperelliptic point count** ([`hyperellipticPointCount`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/Point/Count.html#TauCeti.hyperellipticPointCount)) counts the points of `y² = F(x, z)` in `ℙ(1, g + 1, 1)`. In odd characteristic it equals `q + 1` minus the [Frobenius trace](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/FrobeniusMoments.html#TauCeti.hyperellipticTrace), which turns the moments into marked counts.
- **The stable-pair order** ([`StablePairPrecedes`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/DualGraph/StablePair.html#TauCeti.StablePairPrecedes)) is well founded, so the boundary inductions of Layers 2, 4 and 9 have an order to run along.

### Roadmap coverage

Layer 0 is partial. §0.3 is done, but §§0.1–0.2 and 0.4–0.6 have not landed: tautological rings, kappa classes, boundary sequences, cusp realizations and the Chow comparison. Layer 8 is partial:

- §8.2 is proved for binary forms.
- §8.3 is proved for binary forms in odd characteristic.
- §8.4 is done for quadratic forms in every characteristic, and its stabilizer orders are proved for odd `q`.
- Of §8.1, only the count of forms exists.
- §§8.5–8.14 have not landed.

Layers 1–7 and 9–12 are untouched. Their milestones live on the moduli stacks, the Mukai model and the tetragonal Hurwitz stack, and the tree has none of these.

## The frontier

- **The rest of §8.4**: prove the stabilizer orders in characteristic two, and prove that every automorphism of each quadric surface comes from `PGL₄`. The classification of forms is already in place for characteristic two.
- **Hyperelliptic curves from binary forms (§8.1)**: present `H_g` over `ℤ[1/2]` as the quotient of forms by `GL₂/μ_{g+1}`, and show this group is connected. Lang's theorem then divides the form-level counts by `#G(𝔽_q)`, which gives §§8.1–8.3 for odd `q`. This needs EquivariantIntersectionTheory §3.3 and WeilConjectures WC.1.
- **Characteristic two in §8.3**: here the form model gives `q + 1` points for every curve, so Bergström's separate computation is needed.
- **Canonical genus-four incidences (§8.5)**: build the equation spaces `V^•_n` over the three quadric types. This needs CanonicalModelsAndGonality §§3.4, 3.9 and 9.1.
- **The rest of Layer 0**: tautological rings, kappa classes and boundary sequences live on `M̄_{g,n}`. They are blocked on the moduli stacks themselves.
