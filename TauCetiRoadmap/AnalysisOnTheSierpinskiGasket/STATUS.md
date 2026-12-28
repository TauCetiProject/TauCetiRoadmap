<!--tauceti-status:v1 {"roadmap":"AnalysisOnTheSierpinskiGasket","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2","ts":"2026-12-27T11:34:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"776c562b38cd97d02f1665c5a6eca92fba411c2ee46e53379a4dd9ab2fa18a66","roadmap":"AnalysisOnTheSierpinskiGasket","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2"}-->
# Status: AnalysisOnTheSierpinskiGasket

This file documents the status of the AnalysisOnTheSierpinskiGasket roadmap up until `28c6021` (2026-12-27T11:34:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap is complete, and all five layers are done. Its summit is Kigami's Laplacian on the gasket, with normal derivatives, the Gauss–Green formula, the Dirichlet problem for Poisson's equation and the identification of the harmonic functions as the solutions of `Δf = 0`. It rests on a finished theory of harmonic functions and of the resistance metric.

### Named results

- **The Dirichlet problem for Poisson's equation** — on an attractor `K`, for every `φ` continuous on `K` and all corner values there is an `f` with `Δf = φ` and those corner values, and [two such functions agree on `K`](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/GaussGreen.html#TauCeti.SierpinskiGasket.IsLaplacianOn.eqOn_of_forall_corner_eq) ([`exists_isLaplacianOn`](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/PoissonEquation.html#TauCeti.SierpinskiGasket.exists_isLaplacianOn)).
- **The Gauss–Green formula** — if `Δu = ψ` and `Δv = φ`, then `∫ (u φ − v ψ) dμ = ∑ᵢ (u(pᵢ) ∂ₙv(pᵢ) − v(pᵢ) ∂ₙu(pᵢ))`, with the [normal derivatives existing](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/NormalDerivative.html#TauCeti.SierpinskiGasket.IsLaplacianOn.tendsto_normalDerivative) as limits of the level Laplacians at the corners ([`IsLaplacianOn.integral_mul_sub_mul_eq_sum_normalDerivative`](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/GaussGreen.html#TauCeti.SierpinskiGasket.IsLaplacianOn.integral_mul_sub_mul_eq_sum_normalDerivative)).
- **The harmonic boundary value problem with Hölder regularity** — every choice of corner values has a [harmonic extension continuous on the gasket](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/Dirichlet.html#TauCeti.SierpinskiGasket.exists_isHarmonic), and that extension is unique. It is Hölder of exponent `log(5/3)/log 2`, and [no larger exponent works](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/Dirichlet.html#TauCeti.SierpinskiGasket.IsHarmonic.le_log_div_log_of_single) ([`exists_abs_sub_le_of_isHarmonic`](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/Dirichlet.html#TauCeti.SierpinskiGasket.exists_abs_sub_le_of_isHarmonic)).
- **Consistency of effective resistances** — the resistance between two vertices is their effective resistance in every level network containing both, so that effective resistance does not depend on the level ([`resistance_eq_effResistance`](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/Metric.html#TauCeti.SierpinskiGasket.resistance_eq_effResistance)). With the bound `R(x, y) ≤ C |x − y|^β`, it follows that every function of finite energy [extends continuously to the gasket](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/Energy/Continuity.html#TauCeti.SierpinskiGasket.exists_continuousOn_eqOn_of_energyLimit_ne_top).
- **The renormalisation theorem** — among the functions equal to `f` on `V_m`, the least level-`(m+1)` energy is `E_m(f)`, attained exactly by the (2/5, 2/5, 1/5) rule. Taking suprema then gives the [self-similarity of the limit energy](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/Energy/Trace.html#TauCeti.SierpinskiGasket.energyLimit_eq_sum) ([`isLeast_energy_succ`](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/Renormalisation.html#TauCeti.SierpinskiGasket.isLeast_energy_succ)).

### Notable definitions and infrastructure

- **Tent functions** — [`tentFunction`](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/TentFunction.html#TauCeti.SierpinskiGasket.tentFunction) is the piecewise harmonic extension of the indicator of a vertex. The tent functions of a level [sum to `1`](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/TentFunction.html#TauCeti.SierpinskiGasket.sum_tentFunction) on the gasket, and [their integrals](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/TentFunction.html#TauCeti.SierpinskiGasket.integral_tentFunction_of_notMem_vertices_zero) give the Laplacian its constant `3/2`. They carry the passage between the level systems and integrals against `μ` that Gauss–Green and Poisson's equation need.
- **The energy form** — [`energyFormLimit`](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/Energy/Form.html#TauCeti.SierpinskiGasket.energyFormLimit) is `E(u, v) = lim E_m(u, v)` on the space of functions of finite energy. It is symmetric and positive semidefinite, and it is the bilinear form behind the Gauss–Green identities.
- **The Laplacian and the resistance** — [`IsLaplacianOn`](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/Laplacian.html#TauCeti.SierpinskiGasket.IsLaplacianOn) is the uniform limit of `(3/2) 5^m` times the level graph Laplacians. [`resistance`](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/Resistance.html#TauCeti.SierpinskiGasket.resistance) is the reciprocal of the least energy separating two points, and it satisfies the triangle inequality.

### Roadmap coverage

All five layers are done.

- **Layer 1:** the system, the vertices and edges with their counts, the cell geometry, the density of `V_*` (1.2) and the connected level networks (1.3) are all proved.
- **Layer 2:** 2.1–2.4 are proved, through the self-similarity of the limit energy.
- **Layer 3:** 3.1–3.6 are proved. The boundary value problem of 3.3 appears as separate existence and uniqueness theorems rather than as one `existsUnique_isHarmonic`.
- **Layer 4:** 4.1–4.4 are proved.
- **Layer 5:** 5.1–5.4 are proved. As in Layer 3, 5.3 is split into existence and uniqueness. The limit statement of 5.2 is split between the existence of normal derivatives and the weak Gauss–Green formula [`IsLaplacianOn.tendsto_energyForm`](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/GaussGreen.html#TauCeti.SierpinskiGasket.IsLaplacianOn.tendsto_energyForm).

## The frontier

- **No roadmap target remains open.** The tree holds a declaration realising each of the README's targets 1.1–5.4.
- **Combined existence-and-uniqueness statements** — the README names `existsUnique_isHarmonic` (3.3) and `existsUnique_isLaplacianOn` (5.3). No declarations with those names exist, but both halves of each are proved, so only packaging remains.
