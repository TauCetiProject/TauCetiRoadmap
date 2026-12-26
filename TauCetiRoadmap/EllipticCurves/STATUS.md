<!--tauceti-status:v1 {"roadmap":"EllipticCurves","to_sha":"a95df791fb4503b05fe4d06415952ec2dc2634cf","ts":"2026-12-25T13:38:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 0.5","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the count s_p = (p + 6 − 4(−3/p) − 3(−1/p))/12 of supersingular j-invariants","state":"partial"},{"id":"Layer 4","remaining":"a Galois-stable subgroup of order p at a good odd prime: the connected-or-étale dichotomy and its character exclusion","state":"partial"},{"id":"Layer 4.5a","state":"done"},{"id":"Layer 4.5b","state":"done"},{"id":"Layer 5","remaining":"supersingular twist classes over F_(p²), and quadratic twists of an order-p subgroup at a good odd prime","state":"partial"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","remaining":"Cassels' theorem over Q: Poitou–Tate exactness for the Selmer-ratio formula, and equal orders of the images of Sha","state":"partial"},{"id":"Layer 8","state":"done"}],"readme_sha":"726086511e5e3a597c2cc9d1f99159a701e00941833adfa20d2263d957ae3cd9","roadmap":"EllipticCurves","to_sha":"a95df791fb4503b05fe4d06415952ec2dc2634cf"}-->
# Status: EllipticCurves

This file documents the status of the EllipticCurves roadmap up until `a95df79` (2026-12-25T13:38:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The following are proved: Mordell–Weil, the Hasse bound with the zeta function, Nagell–Lutz in its sharp form, Néron–Ogg–Shafarevich, isogeny invariance of the `L`-function, and the Szpiro-to-asymptotic-Fermat implication. Layers 0, 0.5, 1, 2, 4.5a, 4.5b, 6 and 8 are complete. Layer 7 lacks only Cassels' theorem. Layer 3 lacks only the count `s_p`. Layers 4 and 5 still lack milestones taken from Burungale–Kobayashi–Ota: the connected-or-étale analysis of an order-`p` subgroup, and the twists that depend on it and on `s_p`.

### Named results

- **The Mordell–Weil theorem** — the points of an elliptic curve over a number field form a [finitely generated group](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/MordellWeil/FinitelyGenerated.html#WeierstrassCurve.Affine.fg_point_of_numberField).
- **The Hasse bound** — over a field with `q` elements the Frobenius trace satisfies [`a_q² ≤ 4q`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/HasseBound.html#WeierstrassCurve.frobeniusTrace_sq_le_four_mul_card). The zeta function is [rational](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/Frobenius/Zeta.html#WeierstrassCurve.zetaFunction_eq_mul_inv) and satisfies its Riemann hypothesis.
- **Isogeny invariance of the `L`-function** — isogenous curves over a number field have [the same `L`-function](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/LFunction/Isogeny.html#TauCeti.Isogeny.LFunction_eq), bad Euler factors included.
- **The characters of an order-`p` subgroup** — for a Galois-stable subgroup `C` of `E[p]` of order `p`, the characters by which Galois acts on `C` and on `E[p]/C` [multiply to the mod-`p` cyclotomic character](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/GaloisCohomology/SubgroupCharacter.html#WeierstrassCurve.kernelCharacter_mul_quotientCharacter). They are [unchanged by isogenies of degree prime to `p`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/GaloisCohomology/Isogeny/Character.html#TauCeti.Isogeny.weierstrassCurveKernelCharacter_eq_of_coprime) and restrict along base change.
- **Szpiro implies asymptotic Fermat** — if [Szpiro's conjecture](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Szpiro.html#TauCeti.AlgorithmicSzpiroConjecture) holds for the algorithmic conductor, then [`aⁿ + bⁿ = cⁿ` has no positive solutions for all large `n`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/FreyCurve/Szpiro.html#TauCeti.AlgorithmicSzpiroConjecture.asymptoticFermat). The result is conditional, and Fermat's Last Theorem itself is not claimed.

### Notable definitions and infrastructure

- **The dual isogeny and Vélu quotients.** The dual satisfies the laws of Silverman III.6.2 for every isogeny, among them [`(ψ ∘ φ)^ = φ̂ ∘ ψ̂`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/Dual/Basic.html#TauCeti.Isogeny.dual_comp_dual). The [Vélu isogeny](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/Velu/Isogeny.html#WeierstrassCurve.Affine.veluIsogeny) realises any finite subgroup as a kernel, in every characteristic.
- **Tate's algorithm and the conductor.** The algorithm [terminates](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/TateAlgorithm/Terminal.html#WeierstrassCurve.exists_isTateTerminal) and its output is an invariant of the curve. Its Ogg exponents assemble into the [algorithmic conductor](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/TateAlgorithm/Reduction/Conductor.html#WeierstrassCurve.algorithmicConductor), which has not been identified with the ramification-theoretic conductor.
- **Global duality for an isogeny.** The [global Tate pairing](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/GaloisCohomology/Selmer/Isogeny/GlobalDuality.html#TauCeti.Isogeny.restrictedTateKerWeilPairing) between `φ` and `φ̂` is nondegenerate, and the local conditions on each side are the exact annihilator of those on the other. Over every number field, the [local Kummer ratios of `φ` and `φ̂` multiply to `1`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/GaloisCohomology/Selmer/Isogeny/ProductFormula.html#TauCeti.Isogeny.finprod_kummerRatio_baseChange_mul_kummerRatio_dual_baseChange_eq_one) over all places. A [Selmer index formula](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/GaloisCohomology/Selmer/Isogeny/Comparison.html#TauCeti.Isogeny.relIndex_selmerGroup_relaxedAt_mul_natCard_map_eq_prod_index) bounds the Selmer groups of `φ` against those of `φ̂`.

### Roadmap coverage

**Done:** Layers 0, 0.5, 1, 2, 4.5a, 4.5b, 6 and 8.

**Partial** (the tree index holds nothing realising the gaps below):

- **Layer 3** has the supersingular invariants and Frobenius over `𝔽_(p²)`. Every supersingular `j` [satisfies `j^(p²) = j`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Supersingular/Frobenius.html#WeierstrassCurve.IsSupersingular.j_pow_pow_two_eq_self). Over `𝔽_(p^(2k))` a supersingular Frobenius [is `[p^k] ∘ u`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/Frobenius/Supersingular.html#WeierstrassCurve.IsSupersingular.existsUnique_ofIsogeny_frobeniusIsogeny_eq_nsmul_val) for an automorphism `u`, with trace in `p^k · {0, ±1, ±2}`, and a scalar Frobenius preserves every subgroup. Only the formula for `s_p` is missing.
- **Layer 4** lacks the connected-or-étale analysis of an order-`p` subgroup at a good odd prime.
- **Layer 5** lacks the supersingular twist classes over `𝔽_(p²)` and the quadratic twists of an order-`p` subgroup.
- **Layer 7** lacks only Cassels' theorem. [Equality of BSD quotients along an isogeny](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/BirchSwinnertonDyer/Isogeny.html#TauCeti.Isogeny.bsdQuotient_eq_of_card_selmerGroup_and_card_range_shaMap) still rests on two unproved hypotheses.

## The frontier

- **Cassels' Selmer-ratio formula.** The index formula counts a subgroup `T` that contains the localisation of `Sel_φ̂`. Poitou–Tate exactness says the two are equal, which would turn the present inequality into the ratio formula. Neither half of that exactness is proved.
- **Equal images on `Ш`.** Cassels' reduction also needs `#φ(Ш(E₁)) = #φ̂(Ш(E₂))` when `Ш` is finite. Classically this comes from the Cassels–Tate pairing, which is not in the tree index.
- **The count `s_p`.** What remains of Layer 3 is `s_p = (p + 6 − 4(−3/p) − 3(−1/p))/12`. The [Legendre-form description of the supersingular locus](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Supersingular/JInvariant.html#TauCeti.supersingularJInvariants_eq_image_legendreHassePolynomial) exists, but there is no root count of the Hasse polynomial and no count of the fibres of `λ ↦ j`.
- **Supersingular twist classes over `𝔽_(p²)`.** The Frobenius factorisation `[p] ∘ u` this milestone uses is now proved. The count `N(±2p) = s_p` still waits on the item above.
- **The connected-or-étale dichotomy.** At a good odd prime, a Galois-stable subgroup `C` of order `p` either equals `W[p]⁰` or meets it trivially (Layer 4). The characters it needs are complete. Layer 5's quadratic-twist analysis at `p = 3` depends on it.
