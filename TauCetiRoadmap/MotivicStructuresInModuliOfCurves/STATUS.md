<!--tauceti-status:v1 {"roadmap":"MotivicStructuresInModuliOfCurves","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2","ts":"2026-12-27T11:34:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"tautological rings, kappa classes, boundary exact sequences, cusp realizations and the Chow comparison (§§0.1–0.2, 0.4–0.6)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"stack presentation of H_g (§8.1), char-2 counts (§8.3), char-2 cone stabilizer and PGL₄-induced automorphisms (§8.4), the sieve §§8.5–8.14","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"}],"readme_sha":"8ffb0ea3113add2d95204f6bd7dc3fee612fca5b2fc0c88f7b08af6dc867cc6d","roadmap":"MotivicStructuresInModuliOfCurves","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2"}-->
# Status: MotivicStructuresInModuliOfCurves

This file documents the status of the MotivicStructuresInModuliOfCurves roadmap up until `28c6021` (2026-12-27T11:34:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two layers are partly built. In Layer 0, the stable-pair order (§0.3) is complete. In Layer 8, the hyperelliptic moments and marked counts (§§8.2–8.3) are proved for binary forms. The quadric surfaces of §8.4 are classified in every characteristic, and their stabilizer orders are proved everywhere except for the cone in characteristic two. Nothing yet passes from forms to hyperelliptic curves. No other layer has begun: the tree has no stack of stable curves, tautological rings or genus-four counts.

### Named results

- **Stabilizers of the smooth quadric surfaces** — in `PGL₄(𝔽_q)`, the split quadric `ℙ¹ × ℙ¹` has a stabilizer of order `2(q³ − q)²` and the non-split quadric one of order `2(q⁶ − q²)`, for every `q`. The proofs go through the discriminant for odd `q` ([`…_of_isSquare`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/IsometryMatrices/Similitude.html#Matrix.natCard_projSimilitudeGroup_of_card_eq_four_of_isSquare), [`…_of_not_isSquare`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/IsometryMatrices/Similitude.html#Matrix.natCard_projSimilitudeGroup_of_card_eq_four_of_not_isSquare)) and through the Arf invariant for even `q` ([`natCard_projSimilitudeGroup_of_card_eq_four_of_charTwo`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/ProjSimilitude.html#QuadraticMap.natCard_projSimilitudeGroup_of_card_eq_four_of_charTwo)). For odd `q`, the cone over a conic has a stabilizer of order `q⁷ − q⁶ − q⁵ + q⁴` ([`natCard_projSimilitudeGroup_of_card_eq_four_of_rank_eq_three`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/IsometryMatrices/Similitude.html#Matrix.natCard_projSimilitudeGroup_of_card_eq_four_of_rank_eq_three)).
- **The three orbits of quadric surfaces** — over any finite field, quaternary forms whose radical is at most a line are similar exactly when they have the same type: cone, split or non-split ([`exists_units_smul_equivalent_iff_of_finrank_eq_four`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Quaternary/FiniteField.html#QuadraticForm.exists_units_smul_equivalent_iff_of_finrank_eq_four)).
- **Orders of orthogonal groups in characteristic two** — over `𝔽_q` with `q` even, a form with nondegenerate polar form in dimension `2m + 2` has `#O(Q) = 2q^{m(m+1)}(q^{m+1} − ε)∏_{i ≤ m}(q^{2i} − 1)`, where `ε = (−1)^{Arf(Q)}` ([`natCard_orthogonalGroup_of_finrank_eq_two_mul_add_two`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/OrthogonalGroup/FiniteField/CharTwo.html#TauCeti.QuadraticMap.natCard_orthogonalGroup_of_finrank_eq_two_mul_add_two)).
- **Hyperelliptic counts with three markings, over forms** — summing `#C(#C − 1)(#C − 2)` over the curves `y² = F`, with `F` squarefree of degree `2g + 2`, gives `#GL₂(𝔽_q) · ((q² + 3q − 1)q^{2g} − 3q)`. This is the roadmap's `#H_{g,3}` times `#GL₂(𝔽_q)` ([`sum_descFactorial_three_hyperellipticPointCount`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/Point/Count.html#TauCeti.sum_descFactorial_three_hyperellipticPointCount)). The counts with one and two markings are proved alongside it.
- **The first hyperelliptic Frobenius moments, over forms** — odd powers of the trace sum to zero, and the squares sum to `(q² − 1)(q² − q)(q^{2g} − 1)` ([`sum_hyperellipticTrace_pow_of_odd`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/FrobeniusMoments.html#TauCeti.sum_hyperellipticTrace_pow_of_odd), [`sum_hyperellipticTrace_sq`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/FrobeniusMoments.html#TauCeti.sum_hyperellipticTrace_sq)).

### Notable definitions and infrastructure

- **The projective similitude group of a quadratic form** ([`projSimilitudeGroup`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/ProjSimilitude.html#QuadraticMap.projSimilitudeGroup)) is the stabilizer of a quadric in `PGL(n)`. It is defined from the form itself, so it works in characteristic two, and it agrees with the [Gram-matrix version](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/IsometryMatrices/Similitude.html#Matrix.projSimilitudeGroup) when 2 is invertible. It supplies the denominators of §8.6.
- **The hyperelliptic point count** ([`hyperellipticPointCount`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/Point/Count.html#TauCeti.hyperellipticPointCount)) counts the points of `y² = F(x, z)` in `ℙ(1, g + 1, 1)`. In odd characteristic it equals `q + 1` minus the [Frobenius trace](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/FrobeniusMoments.html#TauCeti.hyperellipticTrace), which turns the moments into marked counts.
- **The stable-pair order** ([`StablePairPrecedes`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/DualGraph/StablePair.html#TauCeti.StablePairPrecedes)) is well founded, and every vertex of a stable graph with an edge [precedes the total pair](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/DualGraph/StablePair.html#TauCeti.DualGraph.IsStable.stablePairPrecedes). The boundary inductions of later layers run along it.

### Roadmap coverage

Layer 0 is partial. §0.3 is done, but §§0.1–0.2 and 0.4–0.6 have not landed: tautological rings, kappa classes, boundary sequences, cusp realizations and the Chow comparison. Layer 8 is partial:

- §8.2 is proved for binary forms.
- §8.3 is proved for binary forms in odd characteristic.
- §8.4 has its classification in every characteristic and its stabilizer orders in every case except the cone in characteristic two. That every automorphism comes from `PGL₄` is not proved.
- Of §8.1, only the count of forms exists.
- §§8.5–8.14 have not landed.

Layers 1–7 and 9–12 are untouched: their milestones live on moduli stacks the tree does not have.

## The frontier

- **Finishing §8.4**: compute the stabilizer of the quadric cone in characteristic two, and prove that every automorphism of each quadric surface is induced by `PGL₄`.
- **Hyperelliptic curves from binary forms (§8.1)**: present `H_g` over `ℤ[1/2]` as the quotient of forms by `GL₂/μ_{g+1}`, and show that this group is connected. Lang's theorem then divides the form-level counts by `#G(𝔽_q)`, which gives §§8.1–8.3 for odd `q`. This needs EquivariantIntersectionTheory §3.3 and WeilConjectures WC.1. The tree does already identify the isomorphism classes of smooth models with the orbits of the coordinate changes, away from characteristic two ([`nonempty_algEquiv_functionField_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/Isomorphism.html#TauCeti.HyperellipticCurve.Model.nonempty_algEquiv_functionField_iff)).
- **Characteristic two in §8.3**: here the form model gives [`q + 1` points for every curve](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/HyperellipticCurve/Point/Count.html#TauCeti.hyperellipticPointCount_of_ringChar_eq_two), so Bergström's separate computation is needed.
- **Canonical genus-four incidences (§8.5)**: build the equation spaces `V^•_n` over the three quadric types. This needs CanonicalModelsAndGonality §§3.4, 3.9 and 9.1.
- **The rest of Layer 0**: tautological rings, kappa classes and boundary sequences live on `M̄_{g,n}`, and are blocked on the moduli stacks.
