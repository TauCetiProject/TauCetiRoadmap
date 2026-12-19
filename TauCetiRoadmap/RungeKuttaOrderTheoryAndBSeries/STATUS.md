<!--tauceti-status:v1 {"roadmap":"RungeKuttaOrderTheoryAndBSeries","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696","ts":"2026-12-13T16:46:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"comparison with Mathlib rooted trees; tree counts and Cayley's generating function (2.3); labellings σγ ∣ |t|! and the two sums (2.4)","state":"partial"},{"id":"Layer 3","remaining":"B-series and the exact-flow expansion (3.2); the stage branch and the B-series of a step (3.4)","state":"partial"},{"id":"Layer 4","remaining":"Butcher's theorem (4.2); HasOrder vs TreeConditions for explicit tableaux and the eight conditions for p ≤ 4 (4.4)","state":"partial"},{"id":"Layer 5","remaining":"D(ζ), the simplifying-assumption order theorem 5.1, the Butcher barriers and methods attaining them","state":"partial"},{"id":"Layer 6","remaining":"collocation polynomial (6.2), superconvergence (6.4), Gauss/Radau IIA/Lobatto IIIA orders (6.5), the bound p ≤ 2s (6.6)","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"d7ea9da5d7eff1ea32c4cdc62ecc9588922f5fb91cd834aff7239c724f9a2039","roadmap":"RungeKuttaOrderTheoryAndBSeries","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696"}-->
# Status: RungeKuttaOrderTheoryAndBSeries

This file documents the status of the RungeKuttaOrderTheoryAndBSeries roadmap up until `2e5ce2b` (2026-12-13T16:46:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the convergence of Euler polygons, is done. The order theory now has its full vocabulary: rooted trees with their orderings, elementary differentials, elementary weights and the tree conditions. The theorems connecting that vocabulary to the order of a method are still missing: B-series, Butcher's theorem, `D(ζ)` and the barriers. The Butcher group and Gragg's error expansion have not begun.

### Named results

**Uniform convergence of Euler polygons** — on a rectangle where `f` is bounded, Lipschitz in the state and continuous, over a complete space, a solution exists, and every Euler polygon on a fine enough variable mesh is uniformly close to it ([`exists_eulerPolygon_uniform_limit`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/OneStep/EulerPolygon.html#TauCeti.exists_eulerPolygon_uniform_limit)).

**Local and autonomous order agree** — under the row-sum condition `c = A𝟙`, a tableau has order `p` on non-autonomous problems exactly when it has order `p` on autonomous ones ([`hasLocalOrder_iff_hasAutonomousOrder`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Order.html#TauCeti.ButcherTableau.hasLocalOrder_iff_hasAutonomousOrder)).

**Symmetry times orderings** — for every rooted tree, the symmetry `σ(t)` times the number of orderings `ν(t)` is the ordered weight `∏ (number of children)!`. This identity converts sums over ordered trees into sums over rooted trees weighted by `1/σ` ([`symmetry_mul_orderingCount`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ButcherTree/Ordering.html#TauCeti.ButcherTree.symmetry_mul_orderingCount)).

**Quadrature from the tree conditions** — under `c = A𝟙`, the tree conditions through `p` give `B(p)` from the bushy trees and `bᵀA^(k−1)𝟙 = 1/k!` from the tall trees ([`quadrature_of_treeConditions`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/TreeConditions.html#TauCeti.ButcherTableau.quadrature_of_treeConditions)).

**Characterization of collocation methods** — a tableau with distinct nodes satisfying `B(s)` is the collocation tableau of its nodes exactly when it satisfies `C(s)` ([`eq_collocationTableau_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Collocation.html#TauCeti.ButcherTableau.eq_collocationTableau_iff)).

### Notable definitions and infrastructure

- **Rooted trees.** [`ButcherTree`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ButcherTree/Basic.html#TauCeti.ButcherTree) is the type of ordered trees up to reordering of children. It carries order, density and symmetry, and its value does not depend on the chosen representative. It is the index set for every tree condition and B-series.
- **Elementary differentials and weights.** The [elementary differential](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/ElementaryDifferentials.html#TauCeti.ButcherTree.differential) of a vector field is well defined on rooted trees once `f` is `C^(|t|−1)` over `ℝ` or `ℂ`. The [elementary weight](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/ElementaryWeights.html#TauCeti.ButcherTree.weight) of a tableau, packaged as the [step coefficients](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/ElementaryWeights.html#TauCeti.ButcherTableau.rkCoeff), supplies the two ingredients of the Runge–Kutta B-series.
- **Tree conditions.** [`TreeConditions`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/TreeConditions.html#TauCeti.ButcherTableau.TreeConditions) states `Φ(t) = 1/γ(t)` for all trees through order `p`. It is antitone in `p`, depends on `A` and `b` only, and is unfolded explicitly at orders one and two. It is the right-hand side of Butcher's theorem.

### Roadmap coverage

- **Layer 1** is done.
- **Layer 2** is partial. Trees with order, density and symmetry (2.1) and orderings (2.2) are in place, but the comparison with Mathlib's rooted trees is not. Counting with Cayley's generating function (2.3) and labellings (2.4) are absent; so far only `γ(t) ∣ |t|!` is proved.
- **Layer 3** is partial. Elementary differentials (3.1) and elementary weights (3.3) are done. B-series with the exact flow (3.2) and the stage branch (3.4) are absent.
- **Layer 4** is partial. It has the definitions (4.1), the non-autonomous comparison (4.3) and the quadrature consequences of 4.4. It lacks Butcher's theorem (4.2), the comparison with the uniform order of explicit tableaux, and the identification with the eight classical conditions for `p ≤ 4`.
- **Layer 5** is partial: only `B` and `C` are defined. `D(ζ)`, theorem 5.1 and the barriers are missing.
- **Layer 6** is partial. 6.1 and 6.3 are done; 6.2 and 6.4–6.6 are not.
- **Layers 7 and 8** are untouched.

## The frontier

- **Labellings and tree counts (2.3–2.4)** — what remains is the divisibility `σγ ∣ |t|!`, the sums `(n − 1)!` and `n^(n−1)`, finiteness of the trees of each order, and Cayley's generating function with the values `1, 1, 2, 4, 9, …, 719`.
- **The exact-flow B-series (3.2)** — `bSeries` and `exactCoeff` are not defined. The expansion `u(h) − B_N(e, u(0)) = O(h^(N+1))` needs the derivative formula through the labelling count of 2.4.
- **The stage branch and the B-series of a step (3.4)** — what is missing is a smooth, locally unique stage branch for implicit tableaux via the implicit function theorem, together with the step's expansion with coefficients `rkCoeff`.
- **Butcher's theorem (4.2)** — the tree conditions are now available. The proof needs 3.2 and 3.4 for sufficiency and the independence of elementary differentials for necessity. The comparisons of 4.4 follow from it.
- **`D(ζ)` and the simplifying-assumption theorem (5.1)** — this unlocks the superconvergence of collocation (6.4), the Gauss, Radau IIA and Lobatto IIIA orders (6.5) and, together with 4.2, the barriers. Layer 8 depends only on one-step-method infrastructure, so it could proceed independently of all of this.
