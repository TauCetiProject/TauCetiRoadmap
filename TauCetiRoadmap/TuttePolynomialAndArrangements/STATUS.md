<!--tauceti-status:v1 {"roadmap":"TuttePolynomialAndArrangements","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772","ts":"2026-12-13T22:06:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"universality (1.4), and the U(1,3), U(2,3), U(2,4) and K4 checks of 1.1","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"the cycle matroid and its rank (4.1), P_G as a Tutte evaluation (4.2), the graphic arrangement, acyclic orientations and flows","state":"partial"}],"readme_sha":"a425c2fcafafd0db67fce075cbc4e18b703909251f9bb72d4f0ebb4d312e632e","roadmap":"TuttePolynomialAndArrangements","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772"}-->
# Status: TuttePolynomialAndArrangements

This file documents the status of the TuttePolynomialAndArrangements roadmap up until `ef762a2` (2026-12-13T22:06:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done except for universality and the worked checks. The Tutte polynomial of a finite matroid is defined and has deletion–contraction, duality and the counts of bases and independent sets. Layer 4 has its first pieces: the chromatic polynomial in Whitney's form counts colourings, and the component count is defined. However, the cycle matroid that would connect the chromatic polynomial to the Tutte polynomial is not there yet. Layers 2 and 3, the matroid characteristic polynomial with broken circuits and the real hyperplane arrangements with Zaslavsky's theorem, have not begun.

### Named results

- **Deletion–contraction for the Tutte polynomial**: if `e` is neither a loop nor a coloop, then `T_M = T_(M∖e) + T_(M/e)`. A loop contributes a factor `y` and a coloop a factor `x` ([`Matroid.tuttePolynomial_eq_delete_add_contract`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/TuttePolynomial.html#Matroid.tuttePolynomial_eq_delete_add_contract)).
- **Tutte duality**: the Tutte polynomial of the dual matroid is obtained by exchanging the variables, `T_(M✶)(x, y) = T_M(y, x)` ([`Matroid.tuttePolynomial_dual`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/TuttePolynomial.html#Matroid.tuttePolynomial_dual)). The same identity holds after evaluation in any commutative ring.
- **Bases and independent sets**: `T_M(1, 1)` is the number of bases ([`Matroid.eval_tuttePolynomial_one_one`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/TuttePolynomial.html#Matroid.eval_tuttePolynomial_one_one)) and `T_M(2, 1)` is the number of independent sets ([`Matroid.eval_tuttePolynomial_two_one`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/TuttePolynomial.html#Matroid.eval_tuttePolynomial_two_one)). Two further evaluations are proved as well: `T(1, 2)` counts spanning sets, and `T(2, 2) = 2^|E|`.
- **Whitney's expansion counts colourings**: for every natural number `k`, the value at `k` of `P_G(q) = ∑_A (−1)^|A| q^c(A)` is the number of proper `k`-colourings of `G` ([`SimpleGraph.eval_chromaticPolynomial`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Coloring/ChromaticPolynomial/Basic.html#SimpleGraph.eval_chromaticPolynomial)). This is the first half of milestone 4.2.

### Notable definitions and infrastructure

- **The Tutte polynomial of a finite matroid**: the rank generating function in `MvPolynomial (Fin 2) ℤ`, using the roadmap's exponent convention ([`Matroid.tuttePolynomial`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/TuttePolynomial.html#Matroid.tuttePolynomial)). There is also a formula for its value at any point of a commutative ring ([`Matroid.aeval_tuttePolynomial`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/TuttePolynomial.html#Matroid.aeval_tuttePolynomial)), and the future universality proof can specialise from it.
- **The component count of an edge set**: `c(A)` is the number of components of the graph on all of `V` with edge set `A` ([`SimpleGraph.numComponents`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Connectivity/Connected.html#SimpleGraph.numComponents)). The functions constant along the edges are identified with the functions on the components ([`SimpleGraph.ConnectedComponent.funEquiv`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Connectivity/Connected.html#SimpleGraph.ConnectedComponent.funEquiv)). This is the `c(A)` that the rank formula of 4.1 and the Tutte form of 4.2 are stated in.
- **Rank in minors and duals**: rank in a contraction ([`Matroid.eRk_contract_add_eRk`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Minor/Rank.html#Matroid.eRk_contract_add_eRk)) and a natural-number dual-rank formula ([`Matroid.toNat_eRk_dual_add_toNat_eRank`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Rank/ENat.html#Matroid.toNat_eRk_dual_add_toNat_eRank)). These are the subset-splitting tools that universality will reuse.

### Roadmap coverage

**Layer 1** is partial.
- Done: the definition (1.1), deletion–contraction (1.2), duality (1.3) and the evaluations of 1.5, together with the base cases for the empty matroid, a loop and a coloop.
- Open: universality (1.4), which is Brylawski's formula for Tutte–Grothendieck invariants. The 1.1 checks for `U_(1,3)`, `U_(2,3)`, `U_(2,4)` and `K₄` have not landed either.

**Layer 2** and **Layer 3** are untouched. A search finds no matroid characteristic polynomial, broken circuits, `Arrangement` structure, intersection poset, Whitney formula or region count.

**Layer 4** is partial.
- Done: `numComponents` (part of 4.1) and the first bullet of 4.2, the chromatic polynomial with its count of colourings. That bullet also has the empty-graph, complete-graph, tree and cycle evaluations.
- Open: the cycle matroid and its rank formula, the Tutte form of `P_G`, the graphic arrangement, Stanley's count of acyclic orientations, and the flow polynomial.

## The frontier

- **Universality (1.4)**: prove Brylawski's formula for any Tutte–Grothendieck invariant on the matroids of a finite type, with no division by `a` or `b`. The splitting tools and deletion–contraction are in place. What remains is the weighted splitting argument and an induction on `|E|`.
- **The cycle matroid and its rank (4.1)**: prove `IsGraphicMatroid`, its existence through `IndepMatroid.ofFinitaryCardAugment`, and `r(A) + c(A) = n`. Now that `numComponents` is defined, this is the one missing link between the graph and matroid sides.
- **The chromatic polynomial as a Tutte evaluation (4.2)**: prove `P_G(q) = (−1)^(n − c(E)) q^c(E) T_M(1 − q, 0)` for the cycle matroid `M`. This needs only 4.1, since both polynomials exist.
- **The characteristic polynomial and broken circuits (Layer 2)**: define `χ_M`, relate it to `T_M(1 − q, 0)`, and prove Whitney's broken circuit theorem by induction on the smallest element. This needs only 1.1 and 1.2.
- **Real arrangements (Layer 3)**: build the intersection poset with its Möbius function, then prove Whitney's formula and Zaslavsky's theorem. This layer is independent of the matroid layers. It is also the prerequisite for the graphic arrangement and for the acyclic-orientation count of Layer 4.
