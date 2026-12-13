<!--tauceti-status:v1 {"roadmap":"RungeKuttaOrderTheoryAndBSeries","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"comparison with Mathlib rooted trees; orderings (2.2), tree counts and Cayley's generating function (2.3), labellings (2.4)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"TreeConditions, Butcher's theorem 4.2, and the comparison with OneStepMethodsForODEs (4.4)","state":"partial"},{"id":"Layer 5","remaining":"D(ζ), the simplifying-assumption order theorem 5.1, the Butcher barriers and methods attaining them","state":"partial"},{"id":"Layer 6","remaining":"collocation polynomial (6.2), superconvergence (6.4), Gauss/Radau IIA/Lobatto IIIA orders (6.5), the bound p ≤ 2s (6.6)","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"d7ea9da5d7eff1ea32c4cdc62ecc9588922f5fb91cd834aff7239c724f9a2039","roadmap":"RungeKuttaOrderTheoryAndBSeries","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: RungeKuttaOrderTheoryAndBSeries

This file documents the status of the RungeKuttaOrderTheoryAndBSeries roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, convergence of Euler polygons in a Lipschitz rectangle, is done. The rooted trees, the order notions, the simplifying assumptions and collocation are partly in place. The analytic core has not begun: elementary differentials, B-series, Butcher's order theorem, the barriers, the Butcher group and Gragg's error expansion.

### Named results

**Uniform convergence of Euler polygons** — take a rectangle where `f` is bounded by `A`, Lipschitz in the state and continuous in time, over a complete space. Then there is a solution, and every Euler polygon on a variable mesh with small enough steps is uniformly within `ε` of it ([`exists_eulerPolygon_uniform_limit`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/OneStep/EulerPolygon.html#TauCeti.exists_eulerPolygon_uniform_limit)).

**Euler polygons stay in the rectangle** — under `0 ≤ A` and `A a ≤ b`, the polygons never leave the ball where the bound on `f` holds, and no continuity is needed for this ([`eulerPolygon_mem_closedBall`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/OneStep/EulerPolygon.html#TauCeti.eulerPolygon_mem_closedBall)).

**Local and autonomous order agree** — under the row-sum condition `c = A𝟙`, a tableau has order `p` on non-autonomous problems exactly when it has order `p` on autonomous ones, by appending `t' = 1` ([`hasLocalOrder_iff_hasAutonomousOrder`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Order.html#TauCeti.ButcherTableau.hasLocalOrder_iff_hasAutonomousOrder)).

**Characterization of collocation methods** — a tableau with distinct nodes satisfying `B(s)` is the collocation tableau of its nodes if and only if it satisfies `C(s)` ([`eq_collocationTableau_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Collocation.html#TauCeti.ButcherTableau.eq_collocationTableau_iff)).

### Notable definitions and infrastructure

- **Rooted trees.** [`ButcherTree`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ButcherTree/Basic.html#TauCeti.ButcherTree) is the type of ordered trees up to reordering of children. It carries order, density `γ` and symmetry `σ`, with the multiplicity factors, along with invariance under the choice of representative and the recursions on `[t₁, …, t_m]`. These are the index set for every tree condition and B-series to come.
- **Order along stage branches.** [Autonomous order](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Order.html#TauCeti.ButcherTableau.HasAutonomousOrder) and [local order](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Order.html#TauCeti.ButcherTableau.HasLocalOrder) measure the local error along any stage branch that is continuous at `h = 0`, in every dimension. They therefore cover implicit tableaux without the junk value of the stage solver. These are the statements Butcher's theorem will characterize.
- **Collocation tableaux.** The [collocation tableau](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/RungeKutta/Collocation.html#TauCeti.collocationTableau) of distinct nodes is built from integrals of Lagrange basis polynomials. It satisfies `B(s)`, `C(s)` and the row-sum condition, which is what the superconvergence argument of 6.4 starts from.

### Roadmap coverage

Layer 1 is done: both 1.1 and 1.2 are proved. Four layers are partial:

- **Layer 2:** 2.1 is in place except the comparison with Mathlib's finite rooted trees. Orderings, counting and labellings (2.2–2.4) are absent.
- **Layer 4:** it has the order notions with their basic API and the non-autonomous comparison 4.3. It lacks `TreeConditions`, Butcher's theorem 4.2 and the comparison 4.4.
- **Layer 5:** only the definitions of `B` and `C` exist. `D(ζ)`, the simplifying-assumption order theorem and all three barriers are missing.
- **Layer 6:** 6.1 and 6.3 are done, while 6.2 and 6.4–6.6 are not.

Layers 3, 7 and 8 are untouched.

## The frontier

- **Elementary differentials and the exact-flow B-series (3.1–3.2)** — the analytic layer everything after it depends on. A Taylor estimate for the first-order residual exists, but there are no elementary differentials, no symmetry of `C^m` iterated derivatives, and no B-series. The exact-flow expansion also needs the labelling count of 2.4.
- **Tree counting and labellings (2.2–2.4)** — what remains is the identity that `σ(t)` times the number of orderings of `t` is its ordered weight, Cayley's generating function with the values `1, 1, 2, 4, 9, …, 719`, and the divisibility `σ γ ∣ |t|!` with its two sums. So far only `γ ∣ |t|!` is proved.
- **Superconvergence of collocation (6.4)** — this needs `D(ζ)` and the simplifying-assumption theorem 5.1, which in turn rests on the tree conditions of Layer 4. The collocation side, `B(s)` and `C(s)`, is ready.
- **Butcher's theorem (4.2)** — `TreeConditions` and the stage weights `Φ` (3.3) still have to be defined. The proof also needs the stage-branch B-series (3.4) and the independence of elementary differentials.
- **The Butcher group and Gragg's expansion (Layers 7–8)** — nothing has started. Layer 8 depends only on one-step-method infrastructure from OneStepMethodsForODEs, so it could proceed independently of the tree theory.
