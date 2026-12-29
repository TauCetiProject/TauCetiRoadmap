<!--tauceti-status:v1 {"roadmap":"SpectrallyPositiveLevyProcesses","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.1 (IsSpectrallyPositive and its triplet criterion); restating 1.2–1.3 under it; 1.4 process level: iff, map_scale, map_eq_withDensity, uniqueness on D","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"894ab89ed2f3c75dd8ebbe67cf7bcde902522ca384759e66af3286caa934f31a","roadmap":"SpectrallyPositiveLevyProcesses","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: SpectrallyPositiveLevyProcesses

This file documents the status of the SpectrallyPositiveLevyProcesses roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is well under way. The Laplace exponent `ψ` and its right inverse `Φ` (1.2–1.3) are proved for laws and Lévy processes without negative jumps in their Lévy measure, and the explicit stable law of 1.4 is in place. Spectral positivity of paths (1.1) and the process-level stable statements have not begun, and neither has anything in Layers 2–6.

### Named results

- **The Laplace transform of a Lévy process without negative jumps** — if the Lévy measure of `X_1` is carried by `[0, ∞)`, then `E e^{−sX_t} = exp(tψ_T(s))` for all `s, t ≥ 0`, with `ψ_T` read off the triplet ([`IsLevyProcessInLaw.mgf_neg`](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/LogLaplace.html#TauCeti.IsLevyProcessInLaw.mgf_neg); the law-level form is [`HasLevyTriplet.logLaplace_eq`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/LogLaplace/Basic.html#TauCeti.HasLevyTriplet.logLaplace_eq)).
- **Growth of the Laplace exponent** — for a law integrating every `e^{−sx}`, `s ≥ 0`, the exponent `ψ` is convex on `[0, ∞)` and tends to `+∞` exactly when the law charges `(−∞, 0)` ([`convexOn_logLaplace`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/LogLaplace/RightInverse.html#TauCeti.convexOn_logLaplace), [`tendsto_logLaplace_atTop_iff`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/LogLaplace/RightInverse.html#TauCeti.tendsto_logLaplace_atTop_iff)).
- **The right inverse as largest root** — `ψ(Φ(q)) = q` for `q ≥ 0`, `Φ` is continuous and strictly increasing, `Φ(ψ(λ)) = λ` beyond `Φ(0)`, and `Φ(0) > 0` exactly when `ψ` takes a negative value. This is the quantity in the first-passage law `e^{−xΦ(q)}` ([`logLaplace_logLaplaceRightInv`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/LogLaplace/RightInverse.html#TauCeti.logLaplace_logLaplaceRightInv), [`logLaplaceRightInv_zero_pos_iff`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/LogLaplace/RightInverse.html#TauCeti.logLaplaceRightInv_zero_pos_iff)).
- **The Laplace exponent of the spectrally positive stable law** — for `1 < α ≤ 2`, `S₀(α, 1, s_α, m_α)` has `log E e^{−λX} = λ^α` ([`cgf_id_stableMeasure_stableScale`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Stable/SpectrallyPositive.html#TauCeti.Probability.cgf_id_stableMeasure_stableScale)).
- **The stable density at the origin** — `p₁(0) = 1/(αΓ(1 − 1/α)) = Γ(1 + 1/α) sin(π/α)/π`, the constant that later normalizes the excursion's prefix density ([`stableDensity_one_zero`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Stable/SpectrallyPositive.html#TauCeti.Probability.stableDensity_one_zero)).

### Notable definitions and infrastructure

- **The triplet exponent** — [`tripletLogLaplace`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/LogLaplace/Basic.html#TauCeti.tripletLogLaplace), `ψ_T(s) = −bs + σ²s²/2 + ∫ (e^{−sx} − 1 + sx1{|x|≤1}) dν`, with its simplified forms for finite and for bounded-variation Lévy measures. Explicit exponents such as `cλ + r(e^{−λ} − 1)` become computations against these forms.
- **Convergence of exponential moments** — along weakly convergent finite measures, a uniform bound on `∫ e^{2tx}` makes `∫ e^{tx}` converge ([`tendsto_lintegral_ofReal_exp_mul_of_bound`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/FiniteMeasure/UniformIntegrable.html#TauCeti.tendsto_lintegral_ofReal_exp_mul_of_bound)). Together with truncation of the Lévy measure, this replaced the roadmap's analytic-continuation route to 1.2.
- **The stable scale, location and time-`t` density** — [`stableScale`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Stable/SpectrallyPositive.html#TauCeti.Probability.stableScale), [`stableLocation`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Stable/SpectrallyPositive.html#TauCeti.Probability.stableLocation) and [`stableDensity`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Stable/SpectrallyPositive.html#TauCeti.Probability.stableDensity). The last is defined by scaling, and no theorem yet makes it the density of `X_t`.

### Roadmap coverage

Layer 1 is partial. 1.1 has nothing in the tree index: no `IsSpectrallyPositive` and no triplet criterion. 1.2 and 1.3 are proved in substance, but under the hypothesis "Lévy measure carried by `[0, ∞)`" rather than the roadmap's predicate. The step from "not a subordinator" to "`X_1` charges `(−∞, 0)`", which gives `ψ → ∞`, therefore waits on 1.1. The prose items (analyticity of `ψ`, the limit of `ψ(λ)/λ`, `Φ'` and `Φ(q)/q`) have not been formalized. In 1.4 the definitions and `stableDensity_one_zero` are proved. `IsStableSpectrallyPositive`, its characterization, scaling, `map_eq_withDensity` and uniqueness of the law on `D` are missing. Layers 2–6 are untouched: the tree index has no `firstPassageBelow`, `runningInf`, excursion space, stable excursion measure or stable Vervaat theorem. The Brownian normalized excursion that exists elsewhere in the tree is not this roadmap's object.

## The frontier

- **1.1 Spectrally positive processes** — define `IsSpectrallyPositive` and prove `isSpectrallyPositive_iff` (`ν(−∞, 0) = 0` and not a subordinator). This would turn the existing 1.2–1.3 results into the roadmap's `IsSpectrallyPositive.*` statements, and it needs LevyProcesses 2.1–2.2 and 3.1.
- **1.2–1.3 wrap-up** — `IsSpectrallyPositive.convexOn_logLaplace` with `ψ → ∞` needs `P(X_1 < 0) > 0` for non-subordinators. Given 1.1, the measure-level criterion `tendsto_logLaplace_atTop_iff` already does the rest.
- **1.4, process level** — `isStableSpectrallyPositive_iff`, `map_scale` and `map_eq_withDensity`. Now that the general `ψ_T` exists, what remains is uniqueness of laws from `E e^{−λY}` and identifying the stable triplet.
- **2.1–2.2 First passage** — `firstPassageBelow` and `E[e^{−qT_x}; T_x < ∞] = e^{−xΦ(q)}`. `Φ` is ready. The rest needs 1.1 and SkorokhodSpace's first passage.
