<!--tauceti-status:v1 {"roadmap":"InteriorPointMethods","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3","ts":"2026-12-23T07:35:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the function bounds (3.3), the Dikin ellipsoid (3.4), and the Newton decrement with its suboptimality bound (3.5)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"47f3e935de3d2c29b7281a5f2938a387593e0d0153db0dd12e1259aa188b8eaa","roadmap":"InteriorPointMethods","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3"}-->
# Status: InteriorPointMethods

This file documents the status of the InteriorPointMethods roadmap up until `acc4df3` (2026-12-23T07:35:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (the barrier and the central points, from convexity alone) and Layer 2 (self-concordance, its calculus and its examples) are done. Layer 3 (the local theory) is partial: the basic inequality and Hessian comparison are proved, but the function bounds, the Dikin ellipsoid and the Newton decrement are not. The damped Newton method and the Newton-step count (Layers 4 and 5) have not begun.

### Named results

- **Central points are `m/t`-optimal** — [`centralPath_sub_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/InteriorPoint/CentralPath.html#TauCeti.centralPath_sub_le): if the objective and the `m` constraints are convex and `t > 0`, a strictly feasible minimizer of `t f₀ + φ` is within `m/t` of optimal, with no differentiability or constraint qualification. The count of outer iterations, [`centralPath_sub_le_of_log_div_log_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/InteriorPoint/CentralPath.html#TauCeti.centralPath_sub_le_of_log_div_log_le), follows from it.
- **The centering gap** — [`centering_gap`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/InteriorPoint/CentralPath.html#TauCeti.centering_gap): at such a central point, `μ t f₀ + φ` exceeds its value at any strictly feasible point by at most `m(μ − 1 − log μ)`.
- **The logarithmic barrier of a polyhedron** — [`logBarrier_linear`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/InteriorPoint/SelfConcordant/Barrier/Calculus.html#TauCeti.logBarrier_linear): `−∑ log(bᵢ − aᵢ x)` is self-concordant on the open polyhedron and tends to infinity at every point of its frontier. This is the standing example that Layers 3–5 assume.
- **The basic inequality** — [`SelfConcordantOn.abs_third_le_localNorm`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/InteriorPoint/SelfConcordant/LocalNorm.html#TauCeti.SelfConcordantOn.abs_third_le_localNorm): `|D³f(x)[h₁, h₂, h₃]| ≤ 2 |h₁|ₓ |h₂|ₓ |h₃|ₓ`, so the single-direction defining bound holds for three independent directions with the same constant.
- **Hessian comparison** — [`SelfConcordantOn.hessian_comparison`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/InteriorPoint/SelfConcordant/HessianComparison.html#TauCeti.SelfConcordantOn.hessian_comparison): over a step of local length `r < 1` the Hessian changes by a factor between `(1 − r)²` and `(1 − r)⁻²` (the roadmap's 3.2).

### Notable definitions and infrastructure

- **Self-concordance** — [`SelfConcordantOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/InteriorPoint/SelfConcordant/Basic.html#TauCeti.SelfConcordantOn): `C³` and convex on an open set, with `|D³f(x)[v, v, v]| ≤ 2 (D²f(x)[v, v])^(3/2)`. As the roadmap asks, it leaves out the barrier property. [Affine substitution](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/InteriorPoint/SelfConcordant/Affine.html#TauCeti.SelfConcordantOn.comp_affine) and [weighted sums with weights at least `1`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/InteriorPoint/SelfConcordant/Sum.html#TauCeti.SelfConcordantOn.sum) preserve it.
- **The local norm** — [`localNorm`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/InteriorPoint/SelfConcordant/LocalNorm.html#TauCeti.localNorm), `|h|ₓ = √(D²f(x)[h, h])`, with its triangle inequality and homogeneity. The rest of Layer 3 is measured in it.
- **The local norm along a step** — [`le_localNorm_add_smul`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/InteriorPoint/SelfConcordant/HessianComparison.html#TauCeti.SelfConcordantOn.le_localNorm_add_smul) and [`localNorm_add_smul_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/InteriorPoint/SelfConcordant/HessianComparison.html#TauCeti.SelfConcordantOn.localNorm_add_smul_le): the local norm of `h` at `x + sh` lies between `r/(1 + sr)` and `r/(1 − sr)`. These are the bounds on `φ` that the route to 3.3 integrates.

### Roadmap coverage

Layer 1 (1.1–1.4) is done. Layer 2 is done: 2.4 is the polyhedral-barrier theorem above, and 2.5 is [`selfConcordantOn_neg_log_det`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/InteriorPoint/SelfConcordant/LogDet.html#Matrix.selfConcordantOn_neg_log_det), which says that `t ↦ −log det(X + tV)` with `V` symmetric is self-concordant on the interval where `X + tV` is positive definite. Layer 3 is partial: 3.1 and 3.2 are proved. A search of the tree finds nothing for the function bounds `f(x) + Df(x)[h] + r − log(1 + r) ≤ f(x + h) ≤ …` (3.3), for the Dikin ellipsoid (3.4), or for a Newton decrement (3.5). Layers 4 and 5 are untouched: there is no damped Newton map in the roadmap's sense and no two-phase theorem. The tree also has a `ν`-self-concordant barrier notion, [`IsSelfConcordantBarrier`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/InteriorPoint/SelfConcordant/Barrier/Basic.html#TauCeti.IsSelfConcordantBarrier), but the README puts barriers with a complexity parameter outside this roadmap's scope.

## The frontier

- **Bounds on the function (3.3)** — integrate the step bounds on the local norm twice over `[0, 1]` to get the lower bound `f(x) + Df(x)[h] + r − log(1 + r)` for any `r` and the upper bound `f(x) + Df(x)[h] − r − log(1 − r)` for `r < 1`. All of its inputs are now in the tree.
- **The Dikin ellipsoid (3.4)** — show that `x + h ∈ U` whenever `|h|ₓ < 1`, for functions that tend to infinity at the frontier. It needs 3.3 to keep `f` bounded along the segment.
- **The Newton decrement and suboptimality (3.5)** — in finite dimension, define `λ(x)` through the inverted Hessian and prove `f(x) − f(y) ≤ −λ − log(1 − λ)` for `λ < 1`. It needs the lower bound of 3.3.
- **The damped Newton method (Layer 4)** — the damped map, the one-step estimate `λ₊ ≤ 2λ²` with its decrease `λ − log(1 + λ)`, and the two-phase count. The borrowed [`newtonMap`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Newton.html#TauCeti.newtonMap) is already in the tree. What blocks the layer is 3.3–3.5.
- **Newton steps per centering step (Layer 5)** — once the two-phase theorem 4.3 is in, this is short, because the centering gap already supplies the lower bound it needs.
