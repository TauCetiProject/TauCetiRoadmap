<!--tauceti-status:v1 {"roadmap":"EllipticCurves","to_sha":"1bfa714619a14c26388c4b015dc9b5aa33a54288","ts":"2026-12-12T15:57:41Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 0.5","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the kernel and quotient characters of a Galois-stable subgroup of order p, with φ_C · ψ_C = ω_p","state":"partial"},{"id":"Layer 3","remaining":"supersingular invariants over F_(p²): j^(p²) = j, scalar Frobenius [p] ∘ u, and the count s_p","state":"partial"},{"id":"Layer 4","remaining":"a Galois-stable subgroup of order p at a good odd prime: the connected-or-étale dichotomy and its character exclusion","state":"partial"},{"id":"Layer 4.5a","state":"done"},{"id":"Layer 4.5b","state":"done"},{"id":"Layer 5","remaining":"supersingular twist classes over F_(p²), and quadratic twists of an order-p subgroup at a good odd prime","state":"partial"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","remaining":"Cassels' theorem over Q: the Selmer-ratio formula for an isogeny and its dual, and equal orders of the images of Sha","state":"partial"},{"id":"Layer 8","state":"done"}],"readme_sha":"7450c93a0fb8de0b897794de4657e25940afe408b9b65a66d92d21430d87d6ea","roadmap":"EllipticCurves","to_sha":"1bfa714619a14c26388c4b015dc9b5aa33a54288"}-->
# Status: EllipticCurves

This file documents the status of the EllipticCurves roadmap up until `1bfa714` (2026-12-12T15:57:41Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Mordell–Weil, the Hasse bound with the zeta function, Nagell–Lutz in its sharp form, Néron–Ogg–Shafarevich and the isogeny invariance of the `L`-function are all proved. Layers 0, 0.5, 1, 4.5a, 4.5b, 6 and 8 are complete. Layer 7 still lacks Cassels' theorem. Layers 2 through 5 are each missing one group of milestones that the roadmap now lists, all taken from Burungale–Kobayashi–Ota: characters of a Galois-stable subgroup of order `p`, and supersingular curves over `𝔽_(p²)`.

### Named results

- **The Mordell–Weil theorem**: the points of an elliptic curve over a number field form a [finitely generated group](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/MordellWeil/FinitelyGenerated.html#WeierstrassCurve.Affine.fg_point_of_numberField).
- **The Hasse bound**: over a field with `q` elements, the Frobenius trace satisfies [`a_q² ≤ 4q`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/HasseBound.html#WeierstrassCurve.frobeniusTrace_sq_le_four_mul_card).
- **Rationality of the zeta function**: `Z(E/𝔽_q, T)` [equals `(1 − a_q T + q T²)/((1 − T)(1 − qT))`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/Frobenius/Zeta.html#WeierstrassCurve.zetaFunction_eq_mul_inv). Its functional equation and the [Riemann hypothesis](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/Frobenius/Zeta.html#WeierstrassCurve.norm_eq_inv_sqrt_card_of_one_sub_frobeniusTrace_mul_add_card_mul_sq_eq_zero) are proved as well.
- **The Nagell–Lutz theorem**: on `y² = x³ + Ax + B` with integer coefficients, a nonzero rational torsion point [has integral coordinates](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/DivisionPolynomial/ShortNagellLutz.html#WeierstrassCurve.lutz_nagell_sharp) and either `y = 0` or `y² ∣ 4A³ + 27B²`. For integral long models, [points of order two need only have `4x, 8y ∈ ℤ`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/DivisionPolynomial/NagellLutz.html#WeierstrassCurve.isInteger_or_order_two_of_torsion_rat).
- **Isogeny invariance of the `L`-function**: isogenous curves over a number field have [the same `L`-function](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/LFunction/Isogeny.html#TauCeti.Isogeny.LFunction_eq), bad Euler factors included. Over `ℚ`, [weak BSD therefore holds for both curves or for neither](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/BirchSwinnertonDyer/Isogeny.html#TauCeti.Isogeny.weakBirchSwinnertonDyer_iff).

### Notable definitions and infrastructure

- **The BSD quotient over `ℚ`.** The [quotient](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/BirchSwinnertonDyer/Quotient.html#WeierstrassCurve.bsdQuotient) is defined when `Ш` is finite. It uses the real period of a global minimal equation, and it is the object Cassels' theorem is about.
- **Global duality for an isogeny and its dual.** A [nondegenerate pairing](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/GaloisCohomology/Selmer/Isogeny/GlobalDuality.html#TauCeti.Isogeny.restrictedTateKerWeilPairing) on restricted products of local cohomology is in place. So is the [product formula for local Kummer ratios](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Affine/Point/Index/Isogeny/ProductFormula.html#TauCeti.Isogeny.minimalRealPeriod_mul_tamagawaProduct_mul_kummerRatioProduct), through which periods and Tamagawa numbers enter. Together they are the inputs to Cassels' counting argument.
- **Complex multiplication and the endomorphism order.** CM is recorded as a [faithful ring action by endomorphisms](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/Hom/ComplexMultiplication.html#TauCeti.CMAction). For an ordinary curve over `𝔽_q`, the geometric endomorphism ring is [the same order in `ℚ(π_q)`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/Frobenius/Endomorphism/GeometricOrder.html#WeierstrassCurve.geometricEndOrderEquivOfIsOrdinary) as the rational one.

### Roadmap coverage

**Done:** Layers 0, 0.5, 1, 4.5a, 4.5b and 8. Layer 6 is now done too: the sharp short-model Nagell–Lutz and the long-model statement with its order-two branch, the two gaps named in the last report, are both in the tree.

**Partial, with one missing group of milestones each:**

- **Layer 2** lacks the kernel and quotient characters of a Galois-stable subgroup of order `p`.
- **Layer 3** lacks the supersingular-invariants milestone: `j^(p²) = j`, scalar Frobenius over `𝔽_(p²)`, and the count `s_p`. Only the [locus of supersingular `j`-invariants](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Supersingular/JInvariant.html#TauCeti.supersingularJInvariants) is defined so far.
- **Layer 4** lacks the connected-or-étale analysis of such a subgroup at a good odd prime.
- **Layer 5** lacks the supersingular twist classes over `𝔽_(p²)` and the quadratic twists of an order-`p` subgroup.

**Layer 7** has everything except Cassels' theorem. [Equality of BSD quotients along an isogeny](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/BirchSwinnertonDyer/Isogeny.html#TauCeti.Isogeny.bsdQuotient_eq_of_card_selmerGroup_and_card_range_shaMap) is derived from two hypotheses, and neither has been proved.

## The frontier

- **Cassels' Selmer-ratio formula.** What remains is `#Sel_φ · #E₂(ℚ)[φ̂] = #Sel_φ̂ · #E₁(ℚ)[φ] · ∏_v (local Kummer ratio)`. The local and global duality inputs are in place. The missing piece is the counting argument that turns them into an equality of orders.
- **Equal images on `Ш`.** Cassels' reduction also needs `#φ(Ш(E₁)) = #φ̂(Ш(E₂))` when `Ш` is finite. Classically this comes from the Cassels–Tate pairing, and the tree has no such pairing.
- **Characters of a subgroup of order `p`.** The first step is to define the kernel and quotient characters and prove `φ_C · ψ_C = ω_p` from the Weil pairing (Layer 2). These unlock the connected-or-étale dichotomy at a good odd prime (Layer 4) and the quadratic-twist analysis at `p = 3` (Layer 5).
- **Supersingular curves over `𝔽_(p²)`.** The targets are `j^(p²) = j`, Frobenius of the form `[p] ∘ u`, and the formula for `s_p` (Layer 3). Layer 5's count of supersingular twist classes depends on them.
- **Cassels' isogeny invariance over `ℚ`.** Once both identities above are proved, `BSD(E₁) = BSD(E₂)` follows at once.
