<!--tauceti-status:v1 {"roadmap":"LevyProcesses","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772","ts":"2026-12-13T22:06:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.4: existence in law of a Lévy process with a given triplet on the path space ℝ≥0 → ℝ","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"3.1 nondecreasing-paths criterion and 3.2 Laplace transform formula; only laplaceExponent is defined","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"1e3868bda462d71d065f923d84545b5fa5b8c204dfea7b336922200a45ad55db","roadmap":"LevyProcesses","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772"}-->
# Status: LevyProcesses

This file documents the status of the LevyProcesses roadmap up until `ef762a2` (2026-12-13T22:06:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done except for existence in law (1.4). Layer 4, the martingales of a Lévy process, is done. Layer 3 has only its Laplace exponent defined, and Layers 2 and 5 have not begun.

### Named results

- **The law at time t** ([`IsLevyProcessInLaw.charFun_map`](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/Triplet.html#TauCeti.IsLevyProcessInLaw.charFun_map)) — if the law of `X_1` has triplet `T` with exponent `ψ`, then `E e^{iuX_t} = exp(tψ(u))`. Equivalently, [`X_t` has triplet `t·T`](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/Triplet.html#TauCeti.IsLevyProcessInLaw.hasLevyTriplet_map). This is 1.2 in the roadmap's own form.
- **Uniqueness in law** ([`IsLevyProcessInLaw.map_path_eq`](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/PathLaw.html#TauCeti.IsLevyProcessInLaw.map_path_eq)) — two Lévy processes in law, on any two spaces, whose values at time 1 agree in law have the same law on the path space `ℝ≥0 → ℝ`. This is 1.3.
- **The martingales of a Lévy process** ([`IsLevyProcessInLaw.martingale_sub_mul_integral`](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/Martingale.html#TauCeti.IsLevyProcessInLaw.martingale_sub_mul_integral)) — for a filtration whose past is independent of later increments, three processes are martingales: the compensated process `X_t − tE X_1`, its [compensated square](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/Martingale.html#TauCeti.IsLevyProcessInLaw.martingale_sq_sub_mul_variance), and the [exponential martingale](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/Martingale.html#TauCeti.IsLevyProcessInLaw.martingale_cexp_div_charFun) `exp(iuX_t)/E exp(iuX_t)`. This is all of 4.1.
- **The Poisson process is a Lévy process** ([`IsFilteredPoissonProcess.exists_isLevyProcess_version`](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/Poisson/Regularization.html#TauCeti.Probability.IsFilteredPoissonProcess.exists_isLevyProcess_version)) — the regularized Poisson process has càdlàg counting paths and is a Lévy process. The unregularized one is [a Lévy process in law](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/Poisson/Basic.html#TauCeti.Probability.IsFilteredPoissonProcess.isLevyProcessInLaw).
- **A Lévy process in law need not be càdlàg** ([`exists_isLevyProcessInLaw_forall_not_isRightContinuous`](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/Modification.html#TauCeti.exists_isLevyProcessInLaw_forall_not_isRightContinuous)) — under the uniform law on `[0, 1]`, the process `1{u = t}` is a Lévy process in law with no right-continuous path. This separates the two notions.

### Notable definitions and infrastructure

- **Lévy process in law and Lévy process** ([`IsLevyProcessInLaw`](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/Basic.html#TauCeti.IsLevyProcessInLaw), [`IsLevyProcess`](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/Basic.html#TauCeti.IsLevyProcess)) — Sato's notion with no condition on paths, and its strengthening with almost surely càdlàg paths. Both are now closed under modifications and affine maps.
- **Scaling of triplets** ([`LevyTriplet.instSMulNNReal`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/LevyTriplet.html#TauCeti.LevyTriplet.instSMulNNReal)) — the triplet `t·T`, whose [exponent is `t` times that of `T`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/Exponent.html#TauCeti.LevyTriplet.exponent_smul). Together with [uniqueness of the law with a given triplet](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/Exponent.html#TauCeti.HasLevyTriplet.measure_eq), it is what most later statements are phrased through.
- **The Laplace exponent** ([`laplaceExponent`](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/LaplaceExponent.html#TauCeti.laplaceExponent)) — the 3.2 definition of `Φ`. It has already been [identified with the Bernstein Lévy–Khintchine exponent](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/LaplaceExponent.html#TauCeti.laplaceExponent_eq_bernsteinLevyKhintchineExponent) when the jumps are nonnegative, which is the Example of 3.2.

### Roadmap coverage

Layer 1 is partial. 1.1 has all its Checks, though the non-càdlàg Check uses a different witness from the README's modified Poisson process. 1.2 and 1.3 are proved in full. 1.4, existence in law on the path space, has not landed. Layer 4 is done. Its exponential martingale divides by `E exp(iuX_t)`, which equals `exp(tψ(u))` by 1.2. Layer 3 is partial: the Laplace exponent is defined, but neither the nondecreasing-paths criterion (3.1) nor the Laplace transform formula (3.2) has landed. Layers 2 and 5 are untouched. Tau Ceti's strong Markov property is proved only for Brownian motion.

## The frontier

- **Existence in law (1.4)** — build, for every triplet, a law on `ℝ≥0 → ℝ` under which the coordinate process is a Lévy process in law with that triplet at time 1. The ingredients the route names are in place: [a law with any given triplet](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/Existence.html#TauCeti.LevyTriplet.exists_hasLevyTriplet) and the [countable Kolmogorov extension](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/ProjectiveLimit/Countable.html#TauCeti.Measure.exists_isProjectiveLimit_of_countable). What remains is the extension from rational to real times.
- **The Laplace transform of a subordinator (3.2)** — `E e^{−sX_t} = exp(−t laplaceExponent T s)` when `X_1 ≥ 0`. The exponent and 1.2 are available. It still needs the half-line laws of InfinitelyDivisibleLawsAndTriangularArrays §3.6 and an approximation by compound Poisson laws.
- **Small-time behaviour (2.1)** — `t⁻¹ E f(X_t) → ∫ f dν` for `f` vanishing near `0`. Nothing has landed. It is the entry point to Layer 2.
- **Continuous paths and nondecreasing paths (2.2, 3.1)** — the criteria `ν = 0` and the four subordinator conditions for Lévy processes. Both are path theorems and depend on 2.1.
- **Strong Markov property and generator (Layer 5)** — not begun.
