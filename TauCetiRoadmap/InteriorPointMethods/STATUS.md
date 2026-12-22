<!--tauceti-status:v1 {"roadmap":"InteriorPointMethods","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe","ts":"2026-12-15T06:40:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the self-concordant polyhedral barrier with its frontier blow-up (2.4), and the log-determinant along lines (2.5)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"47f3e935de3d2c29b7281a5f2938a387593e0d0153db0dd12e1259aa188b8eaa","roadmap":"InteriorPointMethods","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe"}-->
# Status: InteriorPointMethods

This file documents the status of the InteriorPointMethods roadmap up until `46823f4` (2026-12-15T06:40:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (the barrier and the central points, using convexity alone) is done. Layer 2 (self-concordance) is partial: the definition, the basic examples, affine substitution and weighted sums are in, but the polyhedral barrier and the log-determinant are not. The local theory, the damped Newton method and the Newton-step count (Layers 3–5) have not begun.

### Named results

- **Central points are `m/t`-optimal** — [`centralPath_sub_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/InteriorPoint/CentralPath.html#TauCeti.centralPath_sub_le): if the objective and the `m` constraints are convex and `t > 0`, a strictly feasible minimizer `x` of `t f₀ + φ` satisfies `f₀(x) − m/t ≤ f₀(z)` for every feasible `z`. No differentiability or constraint qualification is assumed. The count of outer iterations follows from it: the central point for `μᵏ t₀` is `ε`-optimal once `k ≥ log(m/(ε t₀))/log μ`, which is [`centralPath_sub_le_of_log_div_log_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/InteriorPoint/CentralPath.html#TauCeti.centralPath_sub_le_of_log_div_log_le).
- **The centering gap** — [`centering_gap`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/InteriorPoint/CentralPath.html#TauCeti.centering_gap): at such a central point, `μ t f₀ + φ` exceeds its value at any strictly feasible point by at most `m(μ − 1 − log μ)`. This is the lower bound that Layer 5 will feed into the damped Newton analysis.
- **Self-concordance of `−log`** — [`selfConcordantOn_neg_log`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/InteriorPoint/SelfConcordant/Basic.html#TauCeti.selfConcordantOn_neg_log): `−log` is self-concordant on `(0, ∞)`, with equality in the defining inequality. It is proved through the one-variable criterion `|f‴| ≤ 2 f″^(3/2)`.
- **Affine substitution** — [`SelfConcordantOn.comp_affine`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/InteriorPoint/SelfConcordant/Affine.html#TauCeti.SelfConcordantOn.comp_affine): `y ↦ f(A y + b)` is self-concordant on the preimage of the domain of `f`.
- **Weighted sums** — [`SelfConcordantOn.sum`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/InteriorPoint/SelfConcordant/Sum.html#TauCeti.SelfConcordantOn.sum): if each `fᵢ` is self-concordant on `Uᵢ` and `αᵢ ≥ 1`, then `∑ αᵢ fᵢ` is self-concordant on `⋂ Uᵢ`. This is exactly the roadmap's 2.3.

### Notable definitions and infrastructure

- **The logarithmic barrier and the strictly feasible set** — [`logBarrier`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/InteriorPoint/CentralPath.html#TauCeti.logBarrier) and [`strictFeasibleSet`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/InteriorPoint/CentralPath.html#TauCeti.strictFeasibleSet) follow the roadmap's conventions, and every later layer is stated in terms of them.
- **Self-concordance** — [`SelfConcordantOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/InteriorPoint/SelfConcordant/Basic.html#TauCeti.SelfConcordantOn): an open domain, `C³` and convex, with `|D³f(x)[v, v, v]| ≤ 2 (D²f(x)[v, v])^(3/2)`. As the roadmap asks, it leaves out the barrier property.
- **Nonnegativity of the second derivative** — [`SelfConcordantOn.fderiv_fderiv_self_nonneg`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/InteriorPoint/SelfConcordant/Basic.html#TauCeti.SelfConcordantOn.fderiv_fderiv_self_nonneg) and its iterated-derivative form. These make the local norm `|h|ₓ` of Layer 3 well defined.

### Roadmap coverage

Layer 1 is done: 1.1 through 1.4 are all proved. In Layer 2, 2.1 (the definition, with `−log`, affine functions and functions with vanishing third derivative as examples), 2.2 (affine substitution) and 2.3 (weighted sums) are done. A search of the tree finds no declaration for 2.4 (the polyhedral barrier, with its frontier blow-up) or for 2.5 (the log-determinant along lines). Layers 3, 4 and 5 are untouched. There is no local norm, and the only third-derivative bound is the defining inequality in a single direction, [`abs_fderiv_fderiv_fderiv_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/InteriorPoint/SelfConcordant/Basic.html#TauCeti.SelfConcordantOn.abs_fderiv_fderiv_fderiv_le). The tree also holds a notion of `ν`-self-concordant barrier, [`IsSelfConcordantBarrier`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/InteriorPoint/SelfConcordant/Barrier.html#TauCeti.IsSelfConcordantBarrier). The README places barriers with a complexity parameter outside this roadmap's scope, and none of its targets uses that notion.

## The frontier

- **The polyhedral barrier (2.4)** — this is now the nearest target, since its three inputs (`−log`, affine substitution and weighted sums) are all in place. What remains is to prove that `−∑ log(bᵢ − aᵢ x)` is self-concordant on the open polyhedron and tends to infinity at every point of its frontier. This supplies the examples that Layers 3–5 assume.
- **The basic inequality (3.1)** — define the local norm, then extend the single-direction bound to `|D³f(x)[h₁, h₂, h₃]| ≤ 2 |h₁|ₓ |h₂|ₓ |h₃|ₓ`, using the fact that a symmetric trilinear form attains its maximum at a diagonal triple. This opens Layer 3.
- **The rest of the local theory (3.2–3.5)** — Hessian comparison, the two-sided bounds on the function, the Dikin ellipsoid, and the Newton decrement with its suboptimality bound. Each builds on 3.1, and the Dikin ellipsoid also needs the barrier property.
- **The log-determinant (2.5)** — self-concordance of `t ↦ −log det(X + t V)` along lines, via eigenvalues and 2.2–2.3. Nothing else in the roadmap depends on it.
- **The damped Newton method and centering (Layers 4–5)** — the Newton map these layers borrow is already in the tree as [`newtonMap`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Newton.html#TauCeti.newtonMap). What blocks them is all of Layer 3. Once the two-phase theorem 4.3 is proved, Layer 5 is short, because its other input, the centering gap, is already proved.
