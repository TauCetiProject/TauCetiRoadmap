<!--tauceti-status:v1 {"roadmap":"TuttePolynomialAndArrangements","to_sha":"1bdd5e16ef6a897e8ad9b7de873fcd610f6d9515","ts":"2026-12-22T04:43:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"only the worked checks of 1.1: the Tutte polynomials of U(1,3), U(2,3), U(2,4) and K4","state":"partial"},{"id":"Layer 2","remaining":"χ_M = (−1)^r T_M(1 − q, 0), the loop and deletion–contraction recurrences for χ_M, and the broken circuit theorem (2.2)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"the graphic arrangement (4.3), Stanley's acyclic-orientation count (4.4) and nowhere-zero flows (4.5)","state":"partial"}],"readme_sha":"7425208f56c1c3b647bd02a2696d73ac64a40a5e62c39434b4d1ebf474fc829b","roadmap":"TuttePolynomialAndArrangements","to_sha":"1bdd5e16ef6a897e8ad9b7de873fcd610f6d9515"}-->
# Status: TuttePolynomialAndArrangements

This file documents the status of the TuttePolynomialAndArrangements roadmap up until `1bdd5e1` (2026-12-22T04:43:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All the main theorems of Layer 1 are proved, including universality; only its worked checks are still to come. Layer 4 has the cycle matroid and the chromatic polynomial as a Tutte evaluation, but none of the graphic arrangement, acyclic orientations or flows. Layer 2 has the characteristic polynomial and its expansion over flats, but not yet the broken circuit theorem. Layer 3, hyperplane arrangements, has not begun.

### Named results

- **Brylawski's universality theorem** — every Tutte–Grothendieck invariant on the matroids of a finite type is an explicit subset sum built from the rank function, with no division by the weights ([`Matroid.eq_sum_of_tutteGrothendieck`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/TuttePolynomial.html#Matroid.eq_sum_of_tutteGrothendieck)). When the weights are units it is a rescaled evaluation of `T_M` ([`Matroid.eq_mul_aeval_tuttePolynomial_of_tutteGrothendieck`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/TuttePolynomial.html#Matroid.eq_mul_aeval_tuttePolynomial_of_tutteGrothendieck)).
- **Deletion–contraction for the Tutte polynomial** — `T_M = T_(M∖e) + T_(M/e)` for an element that is neither a loop nor a coloop. A loop contributes a factor `y` and a coloop a factor `x` ([`Matroid.tuttePolynomial_eq_delete_add_contract`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/TuttePolynomial.html#Matroid.tuttePolynomial_eq_delete_add_contract)).
- **Tutte duality** — the dual matroid's Tutte polynomial is obtained by exchanging the variables, `T_(M✶)(x, y) = T_M(y, x)` ([`Matroid.tuttePolynomial_dual`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/TuttePolynomial.html#Matroid.tuttePolynomial_dual)). The evaluations that count bases, independent sets and spanning sets are proved too ([`Matroid.eval_tuttePolynomial_one_one`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/TuttePolynomial.html#Matroid.eval_tuttePolynomial_one_one)).
- **The chromatic polynomial as a Tutte evaluation** — for a finite simple graph with cycle matroid `M`, `P_G(q) = (−1)^(n − c) q^c T_M(1 − q, 0)` ([`Matroid.IsGraphicMatroid.chromaticPolynomial_eq_tuttePolynomial`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Coloring/ChromaticPolynomial/Tutte.html#Matroid.IsGraphicMatroid.chromaticPolynomial_eq_tuttePolynomial)). Whitney's expansion of `P_G` counts proper colourings ([`SimpleGraph.eval_chromaticPolynomial`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Coloring/ChromaticPolynomial/Basic.html#SimpleGraph.eval_chromaticPolynomial)).
- **The characteristic polynomial over flats** — for a loopless finite matroid, Whitney's subset sum equals the sum over flats weighted by the Möbius function from the bottom flat ([`Matroid.characteristicPolynomial_eq_sum_flats`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/CharacteristicPolynomial/Flats.html#Matroid.characteristicPolynomial_eq_sum_flats)).

### Notable definitions and infrastructure

- **The cycle matroid of a simple graph** ([`SimpleGraph.cycleMatroid`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Graphic.html#SimpleGraph.cycleMatroid)) is defined on any vertex type, with forests as its independent sets. It is pinned down by [`Matroid.IsGraphicMatroid`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Graphic.html#Matroid.IsGraphicMatroid) and has the rank formula `r(A) + c(A) = n` ([`Matroid.IsGraphicMatroid.eRk_add_numComponents`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Graphic.html#Matroid.IsGraphicMatroid.eRk_add_numComponents)). Every graph statement of Layer 4 that involves `T_M` goes through this object.
- **The Möbius value of a flat as a subset sum** ([`Matroid.Flat.mu_bot_eq_sum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Flat/Mobius.html#Matroid.Flat.mu_bot_eq_sum)). In a loopless matroid, `μ(0̂, F)` is the alternating sum over the sets whose closure is `F`. This links the subset form and the lattice form of `χ_M`.
- **Flats of the braid matroid are partitions** ([`Matroid.Flat.braidOrderIso`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Graphic/Partition.html#Matroid.Flat.braidOrderIso)). This order isomorphism takes the flats of the complete graph's cycle matroid to the vertex partitions ordered by refinement. It is matroid-side preparation for the braid arrangement, not the arrangement itself.

### Roadmap coverage

**Layer 1** is partial. Milestones 1.1 to 1.5 are proved, but the worked checks of 1.1 for `U_(1,3)`, `U_(2,3)`, `U_(2,4)` and `K₄` are not in the tree.

**Layer 2** is partial. The definition of 2.1, its subset expansion and its expansion over flats are done. Three parts are still open: the identity `χ_M = (−1)^r T_M(1 − q, 0)`, the vanishing for a loop together with the deletion–contraction recurrences, and the broken circuit theorem of 2.2.

**Layer 3** is untouched. The index has no `Arrangement` structure, intersection poset, arrangement characteristic polynomial, region count, or braid or Shi arrangement.

**Layer 4** is partial. 4.1 and 4.2 are done. The graphic arrangement (4.3), Stanley's count of acyclic orientations (4.4) and nowhere-zero flows (4.5) are open.

## The frontier

- **The characteristic polynomial and the Tutte polynomial (2.1)**: prove `χ_M(q) = (−1)^r(E) T_M(1 − q, 0)` by comparing terms, then derive the loop and deletion–contraction recurrences from 1.2. Both polynomials exist already.
- **Whitney's broken circuit theorem (2.2)**: define broken circuits and prove the expansion over sets with no broken circuit, by induction on the smallest element. This needs only the recurrences above.
- **Nowhere-zero flows (4.5)**: define `IsNowhereZeroFlow` and prove the count `(−1)^(|E| − n + c) T_M(0, 1 − k)`. It needs only 4.1 and 1.1, so it is not blocked by the arrangements.
- **The Layer 1 checks**: compute `T` for `U_(1,3)`, `U_(2,3)`, `U_(2,4)` and the cycle matroid of `K₄`. With the cycle matroid now built, the `K₄` check can be stated.
- **Hyperplane arrangements (Layer 3)**: build `Arrangement`, its intersection poset and Möbius function, then prove Whitney's formula and Zaslavsky's theorem. This is the prerequisite for the graphic arrangement (4.3) and the acyclic-orientation count (4.4).
