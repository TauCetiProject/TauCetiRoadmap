<!--tauceti-status:v1 {"roadmap":"RungeKuttaOrderTheoryAndBSeries","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20","ts":"2026-12-29T21:58:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"comparison with Mathlib's finite rooted trees (2.1); the sums (n − 1)! and n^(n−1) over trees of order n (2.4)","state":"partial"},{"id":"Layer 3","remaining":"B-series and the exact-flow expansion (3.2); the B-series of a Runge–Kutta step (3.4)","state":"partial"},{"id":"Layer 4","remaining":"sufficiency in Butcher's theorem (4.2); the equivalences hasOrder_iff_treeConditions_of_isExplicit and treeConditions_iff_orderConditions (4.4)","state":"partial"},{"id":"Layer 5","remaining":"the order form of 5.1 (needs 4.2); the barriers for p ≥ 7 and p ≥ 8; explicit methods of orders 6, 7, 8","state":"partial"},{"id":"Layer 6","remaining":"superconvergence (6.4), Gauss/Radau IIA/Lobatto IIIA orders (6.5), uniqueness of the Gauss method at order 2s (6.6)","state":"partial"},{"id":"Layer 7","remaining":"the composition law (7.2), composition of tableaux (7.3), the Butcher group (7.4)","state":"partial"},{"id":"Layer 8","remaining":"Gragg's expansion (8.1), its even form for symmetric methods (8.2), the order of extrapolation isBigO_extrapolation (8.3)","state":"partial"}],"readme_sha":"d7ea9da5d7eff1ea32c4cdc62ecc9588922f5fb91cd834aff7239c724f9a2039","roadmap":"RungeKuttaOrderTheoryAndBSeries","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
# Status: RungeKuttaOrderTheoryAndBSeries

This file documents the status of the RungeKuttaOrderTheoryAndBSeries roadmap up until `e2c8ac2` (2026-12-29T21:58:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the convergence of Euler polygons, is done, and the rooted-tree combinatorics of Layer 2 is nearly complete. On the side of the tree conditions the order theory has the necessity half of Butcher's theorem, the simplifying-assumptions theorem, the first barrier and `p ≤ 2s`. B-series are missing, and with them sufficiency. Layers 7 and 8 have only their first pieces.

### Named results

**The first Butcher barrier** — an explicit tableau satisfying the tree conditions through `p ≥ 5` has at least `p + 1` stages ([`add_one_le_of_treeConditions_of_isExplicit`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Order/Barrier.html#TauCeti.ButcherTableau.add_one_le_of_treeConditions_of_isExplicit)). Butcher's six-stage method of order five shows that the bound is attained ([`isLeast_stages_treeConditions_five`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/ButcherRK5.html#TauCeti.ButcherTableau.isLeast_stages_treeConditions_five)).

**Necessity in Butcher's theorem** — a tableau of autonomous order `p`, explicit or implicit, satisfies `Φ(t) = 1/γ(t)` for every rooted tree with `|t| ≤ p` ([`HasAutonomousOrder.treeConditions`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Order/Necessity.html#TauCeti.ButcherTableau.HasAutonomousOrder.treeConditions)).

**Butcher's simplifying-assumptions theorem** — `B(p)`, `C(η)` and `D(ζ)` with `p ≤ η + ζ + 1` and `p ≤ 2η + 2` imply every tree condition through `p` ([`treeConditions_of_simplifying`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Order/Simplifying.html#TauCeti.ButcherTableau.treeConditions_of_simplifying)). The form of the theorem that concludes an order still needs sufficiency.

**Cayley's generating function** — the numbers `θₙ` of rooted trees satisfy `∑ θₙ₊₁ Xⁿ = ∏ (1 − Xⁿ)^(−θₙ)` modulo every power of `X` ([`trunc_treeCount_generatingFunction`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ButcherTree/Counting.html#TauCeti.ButcherTree.trunc_treeCount_generatingFunction)).

**Uniform convergence of Euler polygons** — on a Lipschitz rectangle a solution exists and fine Euler polygons approximate it uniformly ([`exists_eulerPolygon_uniform_limit`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/OneStep/EulerPolygon.html#TauCeti.exists_eulerPolygon_uniform_limit)).

### Notable definitions and infrastructure

- **Tree conditions and elementary weights.** [`TreeConditions`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/TreeConditions.html#TauCeti.ButcherTableau.TreeConditions) is built on the [elementary weights](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/ElementaryWeights.html#TauCeti.ButcherTree.weight). The barrier, the order bound and the simplifying-assumptions theorem are all proved about it.
- **The stage branch.** [`exists_stageBranch`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/StageBranch.html#TauCeti.ButcherTableau.exists_stageBranch) gives a locally unique `C^r` solution of the stage equations for any tableau. It makes the order of implicit methods meaningful.
- **The composition product.** [`butcherProduct`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ButcherTree/Product.html#TauCeti.butcherProduct) is defined through cuts of ordered trees and does not depend on the representative. It will be the multiplication of the Butcher group.

### Roadmap coverage

- **Layer 1** is done.
- **Layer 2** is partial. Trees, orderings, counting and `σγ ∣ |t|!` are done. The bijection with Mathlib's finite rooted trees (2.1) and the sums `(n − 1)!` and `n^(n−1)` (2.4) are missing.
- **Layer 3** is partial. Elementary differentials, elementary weights and the stage branch are done. B-series, the exact-flow expansion (3.2) and the B-series of a step (3.4) are missing.
- **Layer 4** is partial. 4.1 and 4.3 are done, and so is the necessity half of 4.2. For 4.4, the quadrature conditions, [necessity for the uniform order of explicit tableaux](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Order/Defect.html#TauCeti.ButcherTableau.HasOrder.treeConditions) and [the eight conditions as consequences of the tree conditions](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Order/Conditions.html#TauCeti.ButcherTableau.TreeConditions.orderConditions) are in place. Sufficiency in 4.2 and the two equivalences of 4.4 are missing.
- **Layer 5** is partial. `D(ζ)` and the tree-condition form of 5.1 are done, as are the first barrier and a method of order five attaining it. Still missing are the order form of 5.1, the barriers for `p ≥ 7` and `p ≥ 8`, and the methods of orders 6, 7 and 8.
- **Layer 6** is partial. 6.1–6.3 and the bound `p ≤ 2s` of 6.6 are done. Superconvergence (6.4), the orders of the Gauss, Radau IIA and Lobatto IIIA methods (6.5) and the uniqueness of the Gauss method (6.6) are missing.
- **Layer 7** is partial: 7.1 is done, and 7.2–7.4 are missing.
- **Layer 8** is partial. The extrapolation weights of 8.3 are done. Gragg's expansion (8.1), its even form (8.2) and the order of extrapolation are missing.

## The frontier

- **B-series and sufficiency in Butcher's theorem (3.2, 3.4, 4.2)** — `bSeries` and `exactCoeff` are not defined. Once they are, sufficiency gives the order form of 5.1 and the equivalences of 4.4, and it opens 6.4–6.5.
- **The Butcher group (7.4)** — the product exists, so associativity when `b(∅) = 1`, the unit and inverses, and non-commutativity are purely combinatorial. The composition law (7.2) and the composition of tableaux (7.3) need B-series.
- **Gragg's expansion and the order of extrapolation (8.1–8.3)** — these need only one-step infrastructure, not B-series. The weights the extrapolation theorem uses are in place.
- **The Gauss method is the only one of order `2s` (6.6)** — a statement about tree conditions alone, so it need not wait for B-series. The [Gauss node polynomial](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Collocation/Gauss.html#TauCeti.gaussNodePoly) and `B(2s)` for the Gauss methods are available.
- **The higher barriers and the explicit methods of orders 6–8 (5.2)**, and the remaining tree combinatorics (2.1, 2.4). The README sources the second and third barriers to Butcher's papers.
