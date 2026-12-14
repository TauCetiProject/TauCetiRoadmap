<!--tauceti-status:v1 {"roadmap":"EllipticCurves","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760","ts":"2026-12-14T02:32:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 0.5","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the kernel and quotient characters of a Galois-stable subgroup of order p, with φ_C · ψ_C = ω_p","state":"partial"},{"id":"Layer 3","remaining":"supersingular invariants over F_(p²): j^(p²) = j, scalar Frobenius [p] ∘ u, and the count s_p","state":"partial"},{"id":"Layer 4","remaining":"a Galois-stable subgroup of order p at a good odd prime: the connected-or-étale dichotomy and its character exclusion","state":"partial"},{"id":"Layer 4.5a","state":"done"},{"id":"Layer 4.5b","state":"done"},{"id":"Layer 5","remaining":"supersingular twist classes over F_(p²), and quadratic twists of an order-p subgroup at a good odd prime","state":"partial"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","remaining":"Cassels' theorem over Q: the Selmer-ratio formula for an isogeny and its dual, and equal orders of the images of Sha","state":"partial"},{"id":"Layer 8","state":"done"}],"readme_sha":"726086511e5e3a597c2cc9d1f99159a701e00941833adfa20d2263d957ae3cd9","roadmap":"EllipticCurves","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760"}-->
# Status: EllipticCurves

This file documents the status of the EllipticCurves roadmap up until `2255146` (2026-12-14T02:32:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Mordell–Weil, the Hasse bound with the zeta function, Nagell–Lutz in its sharp form, Néron–Ogg–Shafarevich, isogeny invariance of the `L`-function and the Szpiro-to-asymptotic-Fermat implication are all proved, and Tate's algorithm terminates. Layers 0, 0.5, 1, 4.5a, 4.5b, 6 and 8 are complete, and Layer 7 lacks only Cassels' theorem. Layers 2 through 5 each lack one group of milestones taken from Burungale–Kobayashi–Ota: the characters of a Galois-stable subgroup of order `p`, and supersingular curves over `𝔽_(p²)`.

### Named results

- **The Mordell–Weil theorem** — the points of an elliptic curve over a number field form a [finitely generated group](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/MordellWeil/FinitelyGenerated.html#WeierstrassCurve.Affine.fg_point_of_numberField).
- **The Hasse bound** — over a field with `q` elements the Frobenius trace satisfies [`a_q² ≤ 4q`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/HasseBound.html#WeierstrassCurve.frobeniusTrace_sq_le_four_mul_card). Frobenius is [a root of `X² − a_q X + q`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/Frobenius/Charpoly.html#TauCeti.Isogeny.ofIsogeny_frobeniusIsogeny_comp_ofIsogeny_frobeniusIsogeny), and the zeta function is [rational](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/Frobenius/Zeta.html#WeierstrassCurve.zetaFunction_eq_mul_inv) and satisfies its Riemann hypothesis.
- **The endomorphism ring of an ordinary curve** — over a finite field it is commutative, [of rank two](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/Frobenius/Ordinary.html#WeierstrassCurve.finrank_hom_of_isOrdinary), and contains `ℤ[π]` with finite index. Complex multiplication by an integrally closed ring of rank two [is therefore all of it](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/Hom/ComplexMultiplication.html#TauCeti.CMAction.surjective_of_isOrdinary).
- **Isogeny invariance of the `L`-function** — isogenous curves over a number field have [the same `L`-function](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/LFunction/Isogeny.html#TauCeti.Isogeny.LFunction_eq), bad Euler factors included.
- **Szpiro implies asymptotic Fermat** — assuming Szpiro's conjecture against the algorithmic conductor, the Frey curve shows that [`aⁿ + bⁿ = cⁿ` has no positive solutions for all large `n`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/FreyCurve/Szpiro.html#TauCeti.AlgorithmicSzpiroConjecture.asymptoticFermat). The result is conditional, and Fermat's Last Theorem itself is not claimed.

### Notable definitions and infrastructure

- **The dual isogeny in full generality.** The laws of Silverman III.6.2 hold for every isogeny, among them [`(ψ ∘ φ)^ = φ̂ ∘ ψ̂`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/Dual/Basic.html#TauCeti.Isogeny.dual_comp_dual). On morphisms it is additive and adjoint for the Weil pairing.
- **Quotients by finite subgroups.** The [Vélu isogeny](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/Velu/Isogeny.html#WeierstrassCurve.Affine.veluIsogeny) realises any finite subgroup `Φ` as the kernel of a separable isogeny of degree `#Φ`, in every characteristic. It has the [universal property of the quotient](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/Velu/Isogeny.html#WeierstrassCurve.Affine.existsUnique_comp_veluIsogeny_eq_iff_le_ker), and when `Φ` is Galois-stable it [descends to the base field](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/Velu/Descent.html#WeierstrassCurve.exists_baseChange_eq_veluCurve).
- **Tate's algorithm and the reduction symbol.** The algorithm [terminates](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/TateAlgorithm/Terminal.html#WeierstrassCurve.exists_isTateTerminal) over a discrete valuation ring with perfect residue field. Its output, the [reduction symbol](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/TateAlgorithm/Reduction/Curve.html#WeierstrassCurve.reductionSymbol), is an invariant of the curve that reads off the reduction type, semistability and the algorithmic Ogg exponent.

### Roadmap coverage

**Done:** Layers 0, 0.5, 1, 4.5a, 4.5b, 6 and 8.

**Partial**, each missing one group of milestones:

- **Layer 2** lacks the kernel and quotient characters of a Galois-stable subgroup of order `p`.
- **Layer 3** lacks `j^(p²) = j`, Frobenius of the form `[p] ∘ u` over `𝔽_(p²)`, and the count `s_p`. The [supersingular `j`-locus](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Supersingular/JInvariant.html#TauCeti.supersingularJInvariants) exists only as a set, nonempty and equal to `{0}` in characteristics 2 and 3.
- **Layer 4** lacks the connected-or-étale analysis of such a subgroup at a good odd prime. Tate's algorithm, the [`j`-criterion for potential good reduction](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/MinimalModel/PotentialGoodReduction.html#WeierstrassCurve.hasPotentialGoodReduction_iff_isInteger_j), the unramified Tate module at good reduction, the subgroup [`E₀(F)`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Affine/Point/NonsingularReduction.html#WeierstrassCurve.Affine.nonsingularReduction) of points with nonsingular reduction, and the Tate uniformisation are in place.
- **Layer 5** lacks the supersingular twist classes over `𝔽_(p²)` and the quadratic twists of an order-`p` subgroup.
- **Layer 7** lacks only Cassels' theorem. [Equality of BSD quotients along an isogeny](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/BirchSwinnertonDyer/Isogeny.html#TauCeti.Isogeny.bsdQuotient_eq_of_card_selmerGroup_and_card_range_shaMap) is still derived from two hypotheses, neither of them proved.

## The frontier

- **Cassels' Selmer-ratio formula.** What remains is `#Sel_φ · #E₂(ℚ)[φ̂] = #Sel_φ̂ · #E₁(ℚ)[φ] · ∏_v (local Kummer ratio)`. The perfect global duality pairing and the product formula for Kummer ratios exist. The counting argument that combines them does not.
- **Equal images on `Ш`.** Cassels' reduction also needs `#φ(Ш(E₁)) = #φ̂(Ш(E₂))` when `Ш` is finite. Classically this comes from the Cassels–Tate pairing, which is not in the tree.
- **Characters of a subgroup of order `p`.** Define the kernel and quotient characters and prove `φ_C · ψ_C = ω_p` from the Weil pairing (Layer 2). This unlocks the connected-or-étale dichotomy (Layer 4) and the quadratic-twist analysis at `p = 3` (Layer 5).
- **Supersingular curves over `𝔽_(p²)`.** The targets are `j^(p²) = j`, Frobenius of the form `[p] ∘ u`, and the formula for `s_p` (Layer 3). Layer 5's count of supersingular twist classes depends on them.
- **Cassels' isogeny invariance over `ℚ`.** Once both identities above are proved, `BSD(E₁) = BSD(E₂)` follows at once.
