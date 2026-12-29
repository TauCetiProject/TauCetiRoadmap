<!--tauceti-status:v1 {"roadmap":"AnalysisOnTheSierpinskiGasket","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052","ts":"2026-12-28T05:27:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"all of 6.1–6.9: the level walks, decimation, crossing times as Galton–Watson generations, and their scaling limit","state":"untouched"}],"readme_sha":"41865aa68f824d33dbebcfc900b0540f9ab75d69101f7b1ddc1afbe54664ca85","roadmap":"AnalysisOnTheSierpinskiGasket","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052"}-->
# Status: AnalysisOnTheSierpinskiGasket

This file documents the status of the AnalysisOnTheSierpinskiGasket roadmap up until `889d196` (2026-12-28T05:27:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Kigami's calculus on the gasket is complete: Layers 1 to 5 are done, up to the Laplacian with normal derivatives, the Gauss–Green formula and the Dirichlet problem for Poisson's equation. The README has since added Layer 6, on random walks on the level graphs, and nothing for it has landed.

### Named results

- **The Dirichlet problem for Poisson's equation** — on an attractor `K`, for every `φ` continuous on `K` and all corner values there is an `f` with `Δf = φ` and those corner values, and [two such functions agree on `K`](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/GaussGreen.html#TauCeti.SierpinskiGasket.IsLaplacianOn.eqOn_of_forall_corner_eq) ([`exists_isLaplacianOn`](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/PoissonEquation.html#TauCeti.SierpinskiGasket.exists_isLaplacianOn)).
- **The Gauss–Green formula** — if `Δu = ψ` and `Δv = φ`, then `∫ (u φ − v ψ) dμ = ∑ᵢ (u(pᵢ) ∂ₙv(pᵢ) − v(pᵢ) ∂ₙu(pᵢ))` ([`IsLaplacianOn.integral_mul_sub_mul_eq_sum_normalDerivative`](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/GaussGreen.html#TauCeti.SierpinskiGasket.IsLaplacianOn.integral_mul_sub_mul_eq_sum_normalDerivative)). Its energy-form version `E(u, v) = ∑ᵢ u(pᵢ) ∂ₙv(pᵢ) − ∫ u Δv dμ` is Kigami's Proposition 7.3 ([`IsLaplacianOn.energyFormLimit_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/GaussGreen.html#TauCeti.SierpinskiGasket.IsLaplacianOn.energyFormLimit_eq)).
- **Harmonic functions are their corner values** — evaluation at the three corners is a linear isomorphism from the harmonic functions continuous on the gasket onto `ℝ³`, isometric for the supremum norms ([`harmonicCornerEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/CornerValues.html#TauCeti.SierpinskiGasket.harmonicCornerEquiv)). These functions are Hölder of the sharp exponent `log(5/3)/log 2` ([`exists_abs_sub_le_of_isHarmonic`](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/Dirichlet.html#TauCeti.SierpinskiGasket.exists_abs_sub_le_of_isHarmonic)).
- **Consistency of effective resistances** — the resistance between two vertices is their effective resistance in every level network that contains both, so it does not depend on the level ([`resistance_eq_effResistance`](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/Metric.html#TauCeti.SierpinskiGasket.resistance_eq_effResistance)). As a result, every function of finite energy [extends continuously to the gasket](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/Energy/Continuity.html#TauCeti.SierpinskiGasket.exists_continuousOn_eqOn_of_energyLimit_ne_top).
- **The renormalisation theorem** — among the functions equal to `f` on `V_m`, the least level-`(m+1)` energy is `E_m(f)`, and it is attained exactly by the (2/5, 2/5, 1/5) rule. The [self-similarity of the limit energy](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/Energy/Trace.html#TauCeti.SierpinskiGasket.energyLimit_eq_sum) follows ([`isLeast_energy_succ`](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/Renormalisation.html#TauCeti.SierpinskiGasket.isLeast_energy_succ)).

### Notable definitions and infrastructure

- **Tent functions** — [`tentFunction`](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/TentFunction.html#TauCeti.SierpinskiGasket.tentFunction), the piecewise harmonic extension of the indicator of a vertex, forms a partition of unity. Its integrals fix the Laplacian's constant `3/2`. Tent functions carry the passage between the level systems and integrals against `μ`.
- **The energy form** — [`energyFormLimit`](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/Energy/Form.html#TauCeti.SierpinskiGasket.energyFormLimit) is `E(u, v) = lim E_m(u, v)` on the functions of finite energy. It is the bilinear form behind both Gauss–Green identities.
- **The Laplacian and the resistance** — [`IsLaplacianOn`](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/Laplacian.html#TauCeti.SierpinskiGasket.IsLaplacianOn) is the uniform limit of `(3/2) 5^m` times the level graph Laplacians. Worked examples show that both constants are forced. [`resistance`](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/Resistance.html#TauCeti.SierpinskiGasket.resistance) is the reciprocal of the least energy separating two points.

### Roadmap coverage

Layers 1 to 5 are done. Their targets 1.1–5.4 each have a realising declaration in the tree. 3.3 and 5.3 are proved as separate existence and uniqueness theorems, though for 3.3 the corner-value isomorphism now combines them. The limit statement of 5.2 is split between the existence of normal derivatives and the weak Gauss–Green formula. Layer 6, targets 6.1–6.9, is untouched. A search of the tree for its named declarations (`levelElectricalNetwork`, `disjointHits`, `skeleton`, `crossingTime`, `map_skeleton_durations_succ`, `map_crossingTime`, `meanHittingTime_cornerVertex` and the rest) finds nothing.

## The frontier

- **The walk and its disjoint hits (6.1)** — define the level network as a Tau Ceti electrical network, its walk law, the successive disjoint hits with skeleton and durations, and the offspring law `ν`. Then prove the path lemma and the stopping-time property. The library pieces it names are in the tree: the network walk, Markov chain path laws and their cylinder formula.
- **The level-one crossing (6.2)** — `τ₁` has law `ν`. This is a finite first-step computation on `G₁`.
- **Decimation (6.3)** — the walk on `G_(n+1)`, watched at its disjoint hits of `V_n`, is the walk on `G_n`, with independent durations of law `ν`. Everything from 6.4 to 6.9 rests on this. The strong Markov statement it cites, `markovChainLaw_restrict_map_stoppedValue_shift_iterate`, is in the tree.
- **Crossing times as Galton–Watson generations (6.4–6.6, 6.9)** — `τ_n` has law `ν_n`, with mean `5^n` and variance as stated. The mean time between corners is `2 · 5^n`. These follow from 6.3 and the Galton–Watson generation kernel, which exists.
- **The scaling limit (6.7–6.8)** — `5^(−n) τ_n` converges in law, and its Laplace transform satisfies a functional equation. 6.7 needs PopulationDynamics 1.5, the `L²` limit `Z_n / m^n → W`. No declaration `IsGaltonWatson.exists_tendsto_eLpNorm_two` appears in the tree, so this is a real prerequisite.
