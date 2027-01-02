<!--tauceti-status:v1 {"roadmap":"AnalysisOnTheSierpinskiGasket","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"6.3 joint law of skeleton and durations, 6.5 nesting, 6.7 scaling limit, 6.8 Laplace functional equation, and the random-sum law in 6.9","state":"partial"}],"readme_sha":"41865aa68f824d33dbebcfc900b0540f9ab75d69101f7b1ddc1afbe54664ca85","roadmap":"AnalysisOnTheSierpinskiGasket","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: AnalysisOnTheSierpinskiGasket

This file documents the status of the AnalysisOnTheSierpinskiGasket roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Kigami's calculus on the gasket is complete. Layers 1 to 5 are done, up to the Laplacian with normal derivatives, the Gauss–Green formula and the Dirichlet problem for Poisson's equation. Layer 6, on random walks on the level graphs, is partial. Its central theorem is proved: crossing times are Galton–Watson generations, with their mean and variance. The full decimation and nesting laws and the scaling limit are not.

### Named results

- **The crossing time is a Galton–Watson generation** — the time the simple random walk on the level-`n` graph takes to go from `p₀` to `p₁` or `p₂` has the law of generation `n` of a Galton–Watson process with offspring law `ν = 2 + Geom(1/4)` ([`map_crossingTime`](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/RandomWalk/Crossing/Time.html#TauCeti.SierpinskiGasket.map_crossingTime)). Consequences: [mean `5^n`](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/RandomWalk/Crossing/Time.html#TauCeti.SierpinskiGasket.integral_crossingTime), [variance `(3/5)(25^n − 5^n)`](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/RandomWalk/Crossing/Time.html#TauCeti.SierpinskiGasket.variance_crossingTime), and a [mean time `2 · 5^n` between two given corners](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/RandomWalk/HittingTime.html#TauCeti.SierpinskiGasket.meanHittingTime_cornerVertex).
- **The Dirichlet problem for Poisson's equation** — on an attractor `K`, for every `φ` continuous on `K` and all corner values there is an `f` with `Δf = φ` and those corner values, and [two such functions agree on `K`](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/GaussGreen.html#TauCeti.SierpinskiGasket.IsLaplacianOn.eqOn_of_forall_corner_eq) ([`exists_isLaplacianOn`](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/PoissonEquation.html#TauCeti.SierpinskiGasket.exists_isLaplacianOn)).
- **The Gauss–Green formula** — if `Δu = ψ` and `Δv = φ`, then `∫ (u φ − v ψ) dμ = ∑ᵢ (u(pᵢ) ∂ₙv(pᵢ) − v(pᵢ) ∂ₙu(pᵢ))` ([`IsLaplacianOn.integral_mul_sub_mul_eq_sum_normalDerivative`](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/GaussGreen.html#TauCeti.SierpinskiGasket.IsLaplacianOn.integral_mul_sub_mul_eq_sum_normalDerivative)).
- **Harmonic functions are their corner values** — evaluation at the three corners is a linear isometry from the harmonic functions continuous on the gasket onto `ℝ³` ([`harmonicCornerEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/CornerValues.html#TauCeti.SierpinskiGasket.harmonicCornerEquiv)).
- **The renormalisation theorem** — among the functions equal to `f` on `V_m`, the least level-`(m+1)` energy is `E_m(f)`, and it is attained exactly by the (2/5, 2/5, 1/5) rule ([`isLeast_energy_succ`](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/Renormalisation.html#TauCeti.SierpinskiGasket.isLeast_energy_succ)). Resistances are consistent across levels as a result, and every function of finite energy [extends continuously to the gasket](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/Energy/Continuity.html#TauCeti.SierpinskiGasket.exists_continuousOn_eqOn_of_energyLimit_ne_top).

### Notable definitions and infrastructure

- **The Laplacian** — [`IsLaplacianOn`](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/Laplacian.html#TauCeti.SierpinskiGasket.IsLaplacianOn) is the uniform limit of `(3/2) 5^m` times the level graph Laplacians. Worked examples show that both constants are forced.
- **The energy form** — [`energyFormLimit`](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/Energy/Form.html#TauCeti.SierpinskiGasket.energyFormLimit) is `E(u, v) = lim E_m(u, v)` on the functions of finite energy. Both Gauss–Green identities rest on it.
- **Successive disjoint hits** — [`disjointHits`](https://taucetiproject.org/docs/TauCeti/Probability/Process/HittingTime/Disjoint.html#TauCeti.Probability.disjointHits), with its skeleton and durations, watches a path on a set, counting a visit only when the point differs from the last one counted. The path lemma, which reads first hits of a subset off the skeleton, and the stopping-time property are proved for it.

### Roadmap coverage

Layers 1 to 5 are done: each of the targets 1.1–5.4 is realised in the tree. Layer 6 is partial. Done in Layer 6:

- 6.1: the walk law, disjoint hits, the path lemma, stopping times, and the offspring law `ν` with `Ψ(s) = s²/(4 − 3s)`.
- 6.2: the level-one crossing, together with the independence of its exit corner.
- 6.4: crossing times as Galton–Watson generations, reached through hitting-time generating functions on consecutive levels.
- 6.6: the mean and variance of the crossing time.
- 6.9: the mean corner-to-corner time and the commute time `4 · 5^n`.

Still missing:

- 6.3: only the single-excursion law is in. The joint law of skeleton and durations is not.
- 6.5, 6.7 and 6.8: a tree search finds nothing for them.
- 6.9: the random-sum description of corner-to-corner hitting times.

## The frontier

- **Decimation (6.3)** — prove that the skeleton and durations on `V_n` of the walk on `G_(n+1)` have the law of the walk on `G_n` times i.i.d. copies of `ν`. In the tree: the [law of one excursion](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/RandomWalk/Excursion.html#TauCeti.SierpinskiGasket.markovChainLaw_hittingAfter_vertices_sdiff_singleton_eq_add_two_and_mem), its exit uniform over neighbours, and the strong Markov property [at the iterates of a stopping time](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/StrongMarkov/Iterate.html#MeasureTheory.Measure.markovChainLaw_map_prodMk_iterate_stoppedValue_eq_prod).
- **Nesting across levels (6.5)** — the same statement for `V_m ⊆ V_n` with durations of law `ν_(n−m)`, by induction from 6.3.
- **The scaling limit (6.7)** — prove that `5^(−n) τ_n` converges in law to a `ρ` with mean `1`, second moment `8/5` and no atom at `0`. The [Kesten–Stigum theorem](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/KestenStigum.html#MeasureTheory.Measure.IsGaltonWatson.kestenStigum) is now in the tree, and with `map_crossingTime` it should give the convergence and the mean. The second moment needs the `L²` convergence of PopulationDynamics 1.5, which a search of the tree did not find.
- **The Laplace functional equation (6.8)** — `Φ(5u) = Ψ(Φ(u))` with `Φ′(0⁺) = −1`, once 6.7 is proved.
- **Corner hitting times as random sums (6.9)** — the hitting time of `pⱼ` from `pᵢ` is a sum of a geometric number of independent copies of `τ_n`. This needs 6.5.
