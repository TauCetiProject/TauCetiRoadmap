<!--tauceti-status:v1 {"roadmap":"EllipticCurves","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf","ts":"2026-12-22T12:04:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 0.5","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"invariance of the order-p characters φ_C, ψ_C under K-isomorphisms of (E, C), and their restriction along base change","state":"partial"},{"id":"Layer 3","remaining":"supersingular invariants over F_(p²): j^(p²) = j, scalar Frobenius [p] ∘ u, and the count s_p","state":"partial"},{"id":"Layer 4","remaining":"a Galois-stable subgroup of order p at a good odd prime: the connected-or-étale dichotomy and its character exclusion","state":"partial"},{"id":"Layer 4.5a","state":"done"},{"id":"Layer 4.5b","state":"done"},{"id":"Layer 5","remaining":"supersingular twist classes over F_(p²), and quadratic twists of an order-p subgroup at a good odd prime","state":"partial"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","remaining":"Cassels' theorem over Q: the Selmer-ratio formula for an isogeny and its dual, and equal orders of the images of Sha","state":"partial"},{"id":"Layer 8","state":"done"}],"readme_sha":"726086511e5e3a597c2cc9d1f99159a701e00941833adfa20d2263d957ae3cd9","roadmap":"EllipticCurves","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
# Status: EllipticCurves

This file documents the status of the EllipticCurves roadmap up until `4439b07` (2026-12-22T12:04:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The following are proved: Mordell–Weil, the Hasse bound with the zeta function, Nagell–Lutz in its sharp form, Néron–Ogg–Shafarevich, isogeny invariance of the `L`-function, and the Szpiro-to-asymptotic-Fermat implication. Layers 0, 0.5, 1, 4.5a, 4.5b, 6 and 8 are complete. Layer 2 lacks only two functoriality properties of its new characters, and Layer 7 lacks only Cassels' theorem. Layers 3, 4 and 5 each still lack one group of milestones taken from Burungale–Kobayashi–Ota: supersingular curves over `𝔽_(p²)`, and the connected-or-étale analysis of an order-`p` subgroup.

### Named results

- **The Mordell–Weil theorem** — the points of an elliptic curve over a number field form a [finitely generated group](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/MordellWeil/FinitelyGenerated.html#WeierstrassCurve.Affine.fg_point_of_numberField).
- **The Hasse bound** — over a field with `q` elements the Frobenius trace satisfies [`a_q² ≤ 4q`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/HasseBound.html#WeierstrassCurve.frobeniusTrace_sq_le_four_mul_card). The zeta function is [rational](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/Frobenius/Zeta.html#WeierstrassCurve.zetaFunction_eq_mul_inv) and satisfies its Riemann hypothesis.
- **Isogeny invariance of the `L`-function** — isogenous curves over a number field have [the same `L`-function](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/LFunction/Isogeny.html#TauCeti.Isogeny.LFunction_eq), bad Euler factors included.
- **The characters of an order-`p` subgroup** — for a Galois-stable subgroup `C` of `E[p]` of order `p`, the characters by which Galois acts on `C` and on `E[p]/C` [multiply to the mod-`p` cyclotomic character](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/GaloisCohomology/SubgroupCharacter.html#WeierstrassCurve.kernelCharacter_mul_quotientCharacter). For an isogeny of degree `p` the [dual isogeny exchanges them](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/GaloisCohomology/Isogeny/Character.html#TauCeti.Isogeny.kernelCharacter_dual).
- **Szpiro implies asymptotic Fermat** — if [Szpiro's conjecture](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Szpiro.html#TauCeti.AlgorithmicSzpiroConjecture) holds for the algorithmic conductor, then [`aⁿ + bⁿ = cⁿ` has no positive solutions for all large `n`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/FreyCurve/Szpiro.html#TauCeti.AlgorithmicSzpiroConjecture.asymptoticFermat). The result is conditional, and Fermat's Last Theorem itself is not claimed.

### Notable definitions and infrastructure

- **The dual isogeny and Vélu quotients.** The dual satisfies the laws of Silverman III.6.2 for every isogeny, among them [`(ψ ∘ φ)^ = φ̂ ∘ ψ̂`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/Dual/Basic.html#TauCeti.Isogeny.dual_comp_dual). The [Vélu isogeny](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/Velu/Isogeny.html#WeierstrassCurve.Affine.veluIsogeny) realises any finite subgroup as a kernel, in every characteristic.
- **Tate's algorithm and the conductor.** The algorithm [terminates](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/TateAlgorithm/Terminal.html#WeierstrassCurve.exists_isTateTerminal) and its output is an invariant of the curve. Its Ogg exponents assemble into the [algorithmic conductor](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/TateAlgorithm/Reduction/Conductor.html#WeierstrassCurve.algorithmicConductor), which has not been identified with the ramification-theoretic conductor.
- **Global duality for an isogeny.** The [global Tate pairing](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/GaloisCohomology/Selmer/Isogeny/GlobalDuality.html#TauCeti.Isogeny.restrictedTateKerWeilPairing) between `φ` and `φ̂` is nondegenerate, and the local conditions on each side are the [exact annihilator](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/GaloisCohomology/Selmer/Isogeny/GlobalDuality.html#TauCeti.Isogeny.integralAddSubgroup_dual_eq_ker_compl₂_restrictedTateKerWeilPairing_flip_subtype) of those on the other. Over `ℚ`, the [product formula for local Kummer ratios](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Affine/Point/Index/Isogeny/ProductFormula.html#TauCeti.Isogeny.minimalRealPeriod_mul_tamagawaProduct_mul_kummerRatioProduct) is the other input to Cassels' theorem.

### Roadmap coverage

**Done:** Layers 0, 0.5, 1, 4.5a, 4.5b, 6 and 8.

**Partial** (the tree index holds nothing realising the gaps below):

- **Layer 2** has the kernel and quotient characters with continuity, triviality on `Gal(Kˢ/K(E[p]))`, `φ_C · ψ_C = ω_p`, and the exchange under the dual isogeny. It lacks their invariance under `K`-isomorphisms of `(E, C)` and their restriction along a field extension.
- **Layer 3** lacks `j^(p²) = j`, Frobenius of the form `[p] ∘ u` over `𝔽_(p²)`, and the count `s_p`. The [supersingular `j`-locus](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Supersingular/JInvariant.html#TauCeti.supersingularJInvariants) is known only to be finite and bounded.
- **Layer 4** lacks the connected-or-étale analysis of an order-`p` subgroup at a good odd prime.
- **Layer 5** lacks the supersingular twist classes over `𝔽_(p²)` and the quadratic twists of an order-`p` subgroup.
- **Layer 7** lacks only Cassels' theorem. [Equality of BSD quotients along an isogeny](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/BirchSwinnertonDyer/Isogeny.html#TauCeti.Isogeny.bsdQuotient_eq_of_card_selmerGroup_and_card_range_shaMap) is still derived from two unproved hypotheses.

## The frontier

- **Functoriality of the order-`p` characters.** Two properties of `φ_C` and `ψ_C` remain: they are unchanged under a `K`-isomorphism of `(E, C)`, and they restrict along `G_L → G_K` under base change.
- **The connected-or-étale dichotomy.** At a good odd prime, a Galois-stable subgroup `C` of order `p` either equals `W[p]⁰` or meets it trivially. The characters now exist; the remaining work is local (Layer 4). The quadratic-twist analysis at `p = 3` (Layer 5) depends on it.
- **Cassels' Selmer-ratio formula.** What remains is `#Sel_φ · #E₂(ℚ)[φ̂] = #Sel_φ̂ · #E₁(ℚ)[φ] · ∏_v (local Kummer ratio)`. Global duality now has exact annihilators on both sides, and the [two halves of Poitou–Tate exactness](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/GaloisCohomology/Selmer/Isogeny/GlobalDuality.html#TauCeti.Isogeny.range_restrictedKerLocalization_eq_ker_compl₂_iff) are known to be equivalent. Neither half is proved, and the counting argument has not been written.
- **Equal images on `Ш`.** Cassels' reduction also needs `#φ(Ш(E₁)) = #φ̂(Ш(E₂))` when `Ш` is finite. Classically this comes from the Cassels–Tate pairing, absent from the tree index. With the Selmer-ratio formula it gives `BSD(E₁) = BSD(E₂)`.
- **Supersingular curves over `𝔽_(p²)`.** The targets are `j^(p²) = j`, Frobenius of the form `[p] ∘ u`, and the formula for `s_p` (Layer 3). Layer 5's count of supersingular twist classes depends on them.
