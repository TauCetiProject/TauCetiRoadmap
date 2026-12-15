<!--tauceti-status:v1 {"roadmap":"EllipticCurves","to_sha":"36c3a6a1a733119b5df3dc6028e26d69ecca6a8c","ts":"2026-12-14T11:04:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 0.5","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the kernel and quotient characters of a Galois-stable subgroup of order p, with φ_C · ψ_C = ω_p","state":"partial"},{"id":"Layer 3","remaining":"supersingular invariants over F_(p²): j^(p²) = j, scalar Frobenius [p] ∘ u, and the count s_p","state":"partial"},{"id":"Layer 4","remaining":"a Galois-stable subgroup of order p at a good odd prime: the connected-or-étale dichotomy and its character exclusion","state":"partial"},{"id":"Layer 4.5a","state":"done"},{"id":"Layer 4.5b","state":"done"},{"id":"Layer 5","remaining":"supersingular twist classes over F_(p²), and quadratic twists of an order-p subgroup at a good odd prime","state":"partial"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","remaining":"Cassels' theorem over Q: the Selmer-ratio formula for an isogeny and its dual, and equal orders of the images of Sha","state":"partial"},{"id":"Layer 8","state":"done"}],"readme_sha":"726086511e5e3a597c2cc9d1f99159a701e00941833adfa20d2263d957ae3cd9","roadmap":"EllipticCurves","to_sha":"36c3a6a1a733119b5df3dc6028e26d69ecca6a8c"}-->
# Status: EllipticCurves

This file documents the status of the EllipticCurves roadmap up until `36c3a6a` (2026-12-14T11:04:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The following are proved: Mordell–Weil, the Hasse bound together with the zeta function, Nagell–Lutz in its sharp form, Néron–Ogg–Shafarevich, isogeny invariance of the `L`-function, and the Szpiro-to-asymptotic-Fermat implication. Tate's algorithm terminates and yields a global conductor. Layers 0, 0.5, 1, 4.5a, 4.5b, 6 and 8 are complete, and Layer 7 lacks only Cassels' theorem. Layers 2 through 5 each lack one group of milestones taken from Burungale–Kobayashi–Ota: the characters of a Galois-stable subgroup of order `p`, and supersingular curves over `𝔽_(p²)`.

### Named results

- **The Mordell–Weil theorem** — the points of an elliptic curve over a number field form a [finitely generated group](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/MordellWeil/FinitelyGenerated.html#WeierstrassCurve.Affine.fg_point_of_numberField). An explicit [rank bound](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/MordellWeil/RankBound.html#WeierstrassCurve.Affine.pow_rank_add_one_le_prod) in terms of the unit and class groups of the cubic's field factors holds under integrality hypotheses.
- **The Hasse bound** — over a field with `q` elements the Frobenius trace satisfies [`a_q² ≤ 4q`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/HasseBound.html#WeierstrassCurve.frobeniusTrace_sq_le_four_mul_card). The zeta function is [rational](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/Frobenius/Zeta.html#WeierstrassCurve.zetaFunction_eq_mul_inv) and satisfies its Riemann hypothesis.
- **The endomorphism ring of an ordinary curve** — over a finite field it is commutative and [of rank two](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/Frobenius/Ordinary.html#WeierstrassCurve.finrank_hom_of_isOrdinary), so complex multiplication by an integrally closed ring of rank two [is all of it](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/Hom/ComplexMultiplication.html#TauCeti.CMAction.surjective_of_isOrdinary).
- **Isogeny invariance of the `L`-function** — isogenous curves over a number field have [the same `L`-function](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/LFunction/Isogeny.html#TauCeti.Isogeny.LFunction_eq), bad Euler factors included.
- **Szpiro implies asymptotic Fermat** — if [Szpiro's conjecture](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Szpiro.html#TauCeti.AlgorithmicSzpiroConjecture) holds against the algorithmic conductor, then [`aⁿ + bⁿ = cⁿ` has no positive solutions for all large `n`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/FreyCurve/Szpiro.html#TauCeti.AlgorithmicSzpiroConjecture.asymptoticFermat). The proof uses that the Frey curve has conductor `rad(abc)`. The result is conditional, and Fermat's Last Theorem itself is not claimed.

### Notable definitions and infrastructure

- **The dual isogeny and Vélu quotients.** The laws of Silverman III.6.2 hold for every isogeny, among them [`(ψ ∘ φ)^ = φ̂ ∘ ψ̂`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/Dual/Basic.html#TauCeti.Isogeny.dual_comp_dual). The [Vélu isogeny](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/Velu/Isogeny.html#WeierstrassCurve.Affine.veluIsogeny) realises any finite subgroup as a kernel in every characteristic. [Every isogeny is a Frobenius power followed by a Vélu quotient](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/Velu/Exhaustive.html#WeierstrassCurve.Affine.exists_variableChangeIsogeny_comp_veluIsogeny_comp_iterateRelativeFrobeniusIsogeny_eq) and a change of variables.
- **Tate's algorithm and the conductor.** The algorithm [terminates](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/TateAlgorithm/Terminal.html#WeierstrassCurve.exists_isTateTerminal) and decides minimality. Its reduction symbol is an invariant of the curve. Its Ogg exponents assemble into the [algorithmic conductor](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/TateAlgorithm/Reduction/Conductor.html#WeierstrassCurve.algorithmicConductor), which is squarefree exactly at semistable curves. It has not been identified with the ramification-theoretic conductor.
- **Cassels' product formula for Kummer ratios.** Over `ℚ`, the [local Kummer ratios of an isogeny](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Affine/Point/Index/Isogeny/ProductFormula.html#TauCeti.Isogeny.minimalRealPeriod_mul_tamagawaProduct_mul_kummerRatioProduct) multiply to the ratio of periods times Tamagawa products, which is one of the two inputs to Cassels' theorem.

### Roadmap coverage

**Done:** Layers 0, 0.5, 1, 4.5a, 4.5b, 6 and 8.

**Partial**, each missing one group of milestones (the tree index holds no declarations realising any of them):

- **Layer 2** lacks the kernel and quotient characters of a Galois-stable subgroup of order `p`.
- **Layer 3** lacks `j^(p²) = j`, Frobenius of the form `[p] ∘ u` over `𝔽_(p²)`, and the count `s_p`. The [supersingular `j`-locus](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Supersingular/JInvariant.html#TauCeti.supersingularJInvariants) exists only as a set.
- **Layer 4** lacks the connected-or-étale analysis of such a subgroup at a good odd prime. Everything else in the layer is in place: Tate's algorithm, the `j`-criterion for potential good reduction, the subgroup `E₀(F)`, and the Tate uniformisation.
- **Layer 5** lacks the supersingular twist classes over `𝔽_(p²)` and the quadratic twists of an order-`p` subgroup. Away from `j = 0, 1728` every twist is quadratic.
- **Layer 7** lacks only Cassels' theorem. [Equality of BSD quotients along an isogeny](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/BirchSwinnertonDyer/Isogeny.html#TauCeti.Isogeny.bsdQuotient_eq_of_card_selmerGroup_and_card_range_shaMap) is still derived from two hypotheses, neither of them proved.

## The frontier

- **Cassels' Selmer-ratio formula.** What remains is `#Sel_φ · #E₂(ℚ)[φ̂] = #Sel_φ̂ · #E₁(ℚ)[φ] · ∏_v (local Kummer ratio)`. The product formula for Kummer ratios exists, but the counting argument that combines it with global duality does not.
- **Equal images on `Ш`.** Cassels' reduction also needs `#φ(Ш(E₁)) = #φ̂(Ш(E₂))` when `Ш` is finite. Classically this comes from the Cassels–Tate pairing, which the tree index does not contain.
- **Characters of a subgroup of order `p`.** Define the kernel and quotient characters and prove `φ_C · ψ_C = ω_p` from the Weil pairing (Layer 2). This unlocks the connected-or-étale dichotomy (Layer 4) and the quadratic-twist analysis at `p = 3` (Layer 5).
- **Supersingular curves over `𝔽_(p²)`.** The targets are `j^(p²) = j`, Frobenius of the form `[p] ∘ u`, and the formula for `s_p` (Layer 3). Layer 5's count of supersingular twist classes depends on them.
- **Cassels' isogeny invariance over `ℚ`.** Once both identities above are proved, `BSD(E₁) = BSD(E₂)` follows at once.
