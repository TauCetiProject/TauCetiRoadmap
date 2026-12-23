<!--tauceti-status:v1 {"roadmap":"SpectrallyPositiveLevyProcesses","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772","ts":"2026-12-13T22:06:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.1–1.3 (IsSpectrallyPositive, logLaplace, right inverse Φ); in 1.4 the process-level iff, scaling, map_eq_withDensity and uniqueness on D","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"894ab89ed2f3c75dd8ebbe67cf7bcde902522ca384759e66af3286caa934f31a","roadmap":"SpectrallyPositiveLevyProcesses","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772"}-->
# Status: SpectrallyPositiveLevyProcesses

This file documents the status of the SpectrallyPositiveLevyProcesses roadmap up until `ef762a2` (2026-12-13T22:06:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only one piece of Layer 1 exists, the law-level part of its stable case (1.4): the explicit spectrally positive stable law, its Laplace exponent `λ^α` and its density at the origin. The general theory of Layer 1 (spectral positivity, the Laplace exponent `ψ`, its right inverse `Φ`) has not begun, and neither has anything in Layers 2–6.

### Named results

- **The Laplace exponent of the spectrally positive stable law** — for `1 < α ≤ 2`, the law `S₀(α, 1, s_α, m_α)` satisfies `log E e^{−λX} = λ^α` for `λ ≥ 0`, which pins it down as the time-one marginal that the roadmap's stable process must have ([`cgf_id_stableMeasure_stableScale`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Stable/SpectrallyPositive.html#TauCeti.Probability.cgf_id_stableMeasure_stableScale)).
- **Its characteristic function** — for `t ≥ 0`, `E e^{itX} = exp((−it)^α)`, the form that Fourier inversion uses ([`charFun_stableMeasure_stableScale`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Stable/SpectrallyPositive.html#TauCeti.Probability.charFun_stableMeasure_stableScale)).
- **The density at the origin** — `p₁(0) = 1/(αΓ(1 − 1/α)) = Γ(1 + 1/α) sin(π/α)/π`. This constant later normalizes the prefix density `q_{1−t}(X_t)/p₁(0)` of the normalized excursion ([`stableDensity_one_zero`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Stable/SpectrallyPositive.html#TauCeti.Probability.stableDensity_one_zero), [`stablePDFReal_stableScale_stableLocation_zero`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Stable/SpectrallyPositive.html#TauCeti.Probability.stablePDFReal_stableScale_stableLocation_zero)).

### Notable definitions and infrastructure

- **The stable scale and location** — `s_α = (−cos(πα/2))^{1/α}` ([`stableScale`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Stable/SpectrallyPositive.html#TauCeti.Probability.stableScale)) and `m_α = s_α tan(πα/2)` ([`stableLocation`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Stable/SpectrallyPositive.html#TauCeti.Probability.stableLocation)). Their `S₁` location is zero, and they reduce to the Gaussian `N(0, 2)` parameters at `α = 2`.
- **The stable density at time `t`** — [`stableDensity`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Stable/SpectrallyPositive.html#TauCeti.Probability.stableDensity), defined by `p_t(y) = t^{−1/α} p₁(t^{−1/α} y)`. It is the `p_t` of Kendall's identity and of the first-passage density `q_t`, though no theorem yet ties it to a process.
- **A complex-rate Gamma integral** — `∫₀^∞ e^{−bt^p} dt = b^{−1/p} Γ(1/p + 1)` for `Re b > 0` ([`integral_exp_neg_mul_rpow_Ioi_of_re_pos`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/IntegralComplexRate.html#Complex.integral_exp_neg_mul_rpow_Ioi_of_re_pos)). This is the contour rotation behind `p₁(0)`.

### Roadmap coverage

Layer 1 is partial. In 1.4, the definitions `stableScale`, `stableLocation` and `stableDensity` and the target `stableDensity_one_zero` are proved, along with step 1 of its route (the exponent `λ^α`). Still missing from 1.4 are the predicate `IsStableSpectrallyPositive`, the characterization `isStableSpectrallyPositive_iff`, scaling `map_scale`, the density statement `map_eq_withDensity` and the uniqueness of the law on `D`. Items 1.1–1.3 have nothing in the tree index: no `IsSpectrallyPositive`, `logLaplace` or `logLaplaceRightInv`. Layers 2 (first passage, Kendall's identity), 3 (the reflected process and its local time), 4 (Itô's excursion theorem), 5 (the normalized stable excursion) and 6 (the stable bridge and Vervaat's theorem) are untouched. A search for their named declarations found none. The only Vervaat material in the tree is the discrete transform on words and plane trees.

## The frontier

- **1.1 Spectrally positive processes** — define `IsSpectrallyPositive` and prove the triplet criterion `isSpectrallyPositive_iff` (`ν(−∞, 0) = 0` and not a subordinator). Everything downstream depends on it, and it needs LevyProcesses 1.1, 2.1–2.2 and 3.1.
- **1.2 The Laplace exponent** — define `logLaplace` and `tripletLogLaplace`, and prove `E e^{−λX_t} = e^{tψ(λ)}` and the convexity of `ψ`, with `ψ → ∞`. The route goes through truncating the Lévy measure and analytic continuation of `complexMGF`.
- **1.4, process level** — `isStableSpectrallyPositive_iff`, scaling, and `map_eq_withDensity`. The exponent `λ^α` for `S₀(α, 1, s_α, m_α)` is already proved. What remains is the uniqueness of laws from their values of `E e^{−λY}` (step 2 of the route) and the triplet identification of step 3, and both need 1.1–1.2 for the process side.
- **1.3 The right inverse** — `logLaplaceRightInv` and `Φ(ψ(λ)) = λ` beyond `Φ(0)`. This follows once 1.2 provides convexity and analyticity.
- **2.1–2.2 First passage** — `firstPassageBelow` and `E[e^{−qT_x}; T_x < ∞] = e^{−xΦ(q)}`. This is the first theorem beyond Layer 1, and it needs 1.3 and SkorokhodSpace's first passage.
