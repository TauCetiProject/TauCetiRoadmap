<!--tauceti-status:v1 {"roadmap":"RungeKuttaOrderTheoryAndBSeries","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf","ts":"2026-12-22T12:04:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"comparison with Mathlib's finite rooted trees (2.1); the sums (n − 1)! and n^(n−1) over trees of order n (2.4)","state":"partial"},{"id":"Layer 3","remaining":"B-series and the exact-flow expansion (3.2); the B-series of a Runge–Kutta step (3.4)","state":"partial"},{"id":"Layer 4","remaining":"Butcher's theorem (4.2); HasOrder vs TreeConditions for explicit tableaux and the eight conditions for p ≤ 4 (4.4)","state":"partial"},{"id":"Layer 5","remaining":"D(ζ), the simplifying-assumption order theorem 5.1, the Butcher barriers and methods attaining them","state":"partial"},{"id":"Layer 6","remaining":"superconvergence (6.4), Gauss/Radau IIA/Lobatto IIIA orders (6.5), uniqueness of the Gauss method at order 2s (6.6)","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"d7ea9da5d7eff1ea32c4cdc62ecc9588922f5fb91cd834aff7239c724f9a2039","roadmap":"RungeKuttaOrderTheoryAndBSeries","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
# Status: RungeKuttaOrderTheoryAndBSeries

This file documents the status of the RungeKuttaOrderTheoryAndBSeries roadmap up until `4439b07` (2026-12-22T12:04:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the convergence of Euler polygons, is done, and the rooted-tree combinatorics of Layer 2 is nearly complete. The order theory has its vocabulary, the stage branch and the collocation polynomial, but none of the theorems that need B-series yet: the exact-flow expansion, Butcher's theorem, `D(ζ)` and the barriers are missing. The Butcher group (Layer 7) and Gragg's error expansion (Layer 8) have not begun.

### Named results

**Uniform convergence of Euler polygons** — on a rectangle where `f` is bounded, Lipschitz in the state and continuous, over a complete space, a solution exists, and every Euler polygon on a fine enough variable mesh is uniformly close to it ([`exists_eulerPolygon_uniform_limit`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/OneStep/EulerPolygon.html#TauCeti.exists_eulerPolygon_uniform_limit)).

**Cayley's generating function** — the numbers `θₙ` of rooted trees satisfy `∑ θₙ₊₁ Xⁿ = ∏ (1 − Xⁿ)^(−θₙ)` modulo every power of `X`, and their values `1, 1, 2, 4, 9, …, 719` through order ten are checked ([`trunc_treeCount_generatingFunction`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ButcherTree/Counting.html#TauCeti.ButcherTree.trunc_treeCount_generatingFunction), [`treeCount_values`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ButcherTree/Counting.html#TauCeti.ButcherTree.treeCount_values)).

**The stage branch** — for a `C^r` field and any tableau, explicit or implicit, the stage equations have a locally unique `C^r` solution branch through `h = 0`. This is what makes the order of an implicit method meaningful ([`exists_stageBranch`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/StageBranch.html#TauCeti.ButcherTableau.exists_stageBranch)).

**The collocation polynomial** — for distinct nodes and a field Lipschitz in the state, the collocation polynomial exists and is unique for small nonzero steps, and it reproduces the step of the collocation tableau ([`existsUnique_collocationPolynomial`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Collocation/Polynomial.html#TauCeti.existsUnique_collocationPolynomial)).

**The order bound `p ≤ 2s`** — an `s`-stage tableau satisfying the tree conditions through `p` has `p ≤ 2s`, because its weights and row sums form a quadrature rule of that degree ([`le_two_mul_of_treeConditions`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Order/Bound.html#TauCeti.ButcherTableau.le_two_mul_of_treeConditions)).

### Notable definitions and infrastructure

- **Rooted trees.** [`ButcherTree`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ButcherTree/Basic.html#TauCeti.ButcherTree) is the type of ordered trees up to reordering of children, with order, density and symmetry. It is now known to have finitely many trees of each order, so it can index truncated B-series.
- **Elementary differentials and weights.** The [elementary differential](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/ElementaryDifferentials.html#TauCeti.ButcherTree.differential) of a vector field and the [elementary weight](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/ElementaryWeights.html#TauCeti.ButcherTree.weight) of a tableau are the two ingredients of the Runge–Kutta B-series.
- **Tree conditions.** [`TreeConditions`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/TreeConditions.html#TauCeti.ButcherTableau.TreeConditions) states `Φ(t) = 1/γ(t)` for all trees through order `p`. It is the right-hand side of Butcher's theorem, and it already yields the quadrature conditions and the bound `p ≤ 2s`.

### Roadmap coverage

- **Layer 1** is done.
- **Layer 2** is partial. Trees, orderings (2.2) and counting (2.3) are done. Still missing are the comparison with Mathlib's rooted trees (2.1) and the sums `(n − 1)!` and `n^(n−1)` of 2.4. The divisibility `σγ ∣ |t|!` is proved, with its quotient `α(t)`.
- **Layer 3** is partial. Elementary differentials (3.1), elementary weights (3.3) and the stage branch (3.4) are done. B-series with the exact-flow expansion (3.2) and the B-series of a step (3.4) are missing.
- **Layer 4** is partial. It has the definitions (4.1), the [equivalence of local and autonomous order](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Order/Basic.html#TauCeti.ButcherTableau.hasLocalOrder_iff_hasAutonomousOrder) under `c = A𝟙` (4.3) and the quadrature part of 4.4. It lacks Butcher's theorem (4.2) and the other two comparisons of 4.4.
- **Layer 5** is partial. `B` and `C` are defined, but `D(ζ)`, theorem 5.1 and the barriers are missing.
- **Layer 6** is partial. 6.1–6.3 are done, including the [characterization by `C(s)`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Collocation/Basic.html#TauCeti.ButcherTableau.eq_collocationTableau_iff), and so is the bound of 6.6. Superconvergence (6.4), the Gauss, Radau IIA and Lobatto IIIA orders (6.5) and the uniqueness of the Gauss method (6.6) are missing.
- **Layers 7 and 8** are untouched.

## The frontier

- **B-series of the exact flow and of a step (3.2, 3.4)** — `bSeries` and `exactCoeff` are not defined. The exact-flow expansion needs the derivative formula through `α(t)`, which now exists. The step expansion can build on the stage branch, which is in place.
- **Butcher's theorem (4.2)** — this needs both expansions for sufficiency and the independence of elementary differentials for necessity. The comparisons of 4.4 follow from it.
- **`D(ζ)` and the simplifying-assumption theorem (5.1)** — this unlocks superconvergence (6.4) and the Gauss, Radau IIA and Lobatto IIIA orders (6.5), and together with 4.2 the barriers of 5.2.
- **The Gauss method is the only one with order `2s` (6.6)** — the bound is proved, but the statement that equality forces the shifted Legendre nodes and the collocation tableau is not.
- **Remaining tree combinatorics (2.1, 2.4)** — the bijection with Mathlib's finite rooted trees, and the sums `(n − 1)!` and `n^(n−1)`. Layer 8 needs only one-step infrastructure and could proceed independently of everything above.
