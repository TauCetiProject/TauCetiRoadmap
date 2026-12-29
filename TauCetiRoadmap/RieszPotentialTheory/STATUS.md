<!--tauceti-status:v1 {"roadmap":"RieszPotentialTheory","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189","ts":"2026-12-28T18:21:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"smooth potentials, uniqueness; continuity principle, approximation, spatial means, monotone limits; descent for energies; Kelvin temperedness, continuity","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"e7d3c51d520a6a9f98e6ab5ec87b440421fb9f06adaed1d0825dce7d1942403f","roadmap":"RieszPotentialTheory","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189"}-->
# Status: RieszPotentialTheory

This file documents the status of the RieszPotentialTheory roadmap up until `1473730` (2026-12-28T18:21:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** §1.2's two headline computations are done: the Fourier transform of the Riesz kernel and the composition formula `k_α ∗ k_β = k_{α+β}`. Several §1.1 and §1.4 results are also proved: the tail condition, descent, the bound off the support and the Kelvin transform of measures. Layer 1 is still partial, because potentials of smooth functions, the uniqueness theorem and most fine properties of potentials are missing. Layers 2–4 have not begun.

### Named results

- **The composition formula** — for `α, β > 0` with `α + β < n`, `∫ ‖x − y‖^{α−n}‖y‖^{β−n} dy = (A(n, α+β)/(A(n, α)A(n, β)))‖x‖^{α+β−n}` for every `x` ([L, (1.1.3)]). Its potential form says that the order-`α` potential of `I_β f` is a constant times `I_{α+β} f`. [`TauCeti.integral_rpow_mul_rpow`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/RieszPotential/Composition.html#TauCeti.integral_rpow_mul_rpow), [`TauCeti.rieszPotential_rieszPotential`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/RieszPotential/Composition.html#TauCeti.rieszPotential_rieszPotential)
- **The Fourier transform of the Riesz kernel** — for `0 < α < n` and a Schwartz function `φ`, `∫ ‖x‖^{α−n} φ = A(n, α)⁻¹ ∫ ‖ξ‖^{−α} 𝓕φ` ([L, (1.1.1)–(1.1.2)]). [`TauCeti.integral_rpow_mul_eq_integral_fourier`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/RieszPotential/Fourier.html#TauCeti.integral_rpow_mul_eq_integral_fourier)
- **Potentials under the Kelvin transform** — take a measure that does not charge the centre `x₀`. Its Kelvin transform has potential `‖x − x₀‖^{n−α} U^ν_α(x)` at the inverse point and total mass `U^ν_α(x₀)`. The transform is an involution and preserves energies and mutual energies ([L, (4.5.2)–(4.5.4)]). [`Real.rieszPotential_rieszKelvin`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/RieszPotential/Kelvin.html#Real.rieszPotential_rieszKelvin), [`TauCeti.energy_rieszKelvin`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/RieszPotential/Invariance.html#TauCeti.energy_rieszKelvin)
- **The tail condition** — for `0 < α ≤ n` and a locally finite measure, these are equivalent: the potential is finite almost everywhere, it is finite at one point, it is locally integrable, and the measure is α-tempered ([L, (1.3.10)]). [`TauCeti.tfae_rieszPotential_lt_top`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/RieszPotential/Tempered.html#TauCeti.tfae_rieszPotential_lt_top)
- **The principle of descent** — under vague convergence of measures and convergence of points, the potential at the limit is at most the lower limit of the potentials ([L, Theorem 1.3]). [`TauCeti.rieszPotential_le_liminf`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/RieszPotential/Descent.html#TauCeti.rieszPotential_le_liminf)

### Notable definitions and infrastructure

- **Mutual Riesz energy** — the double integral `I_α(μ, ν)`, which is additive, monotone and symmetric, and agrees with Tau Ceti's `energy (n − α)` on the diagonal. Layer 2 is built on it. [`TauCeti.rieszMutualEnergy`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/RieszPotential/Energy.html#TauCeti.rieszMutualEnergy)
- **The Riesz kernel as an average of heat kernels** — `∫₀^∞ τ^{α/2−1} K_τ(z) dτ` is an explicit constant times `‖z‖^{α−n}`. With the heat semigroup and a Beta convolution integral, it reduces kernel identities to Gaussian ones. Composition was proved this way. [`TauCeti.lintegral_rpow_mul_heatKernel`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/RieszPotential/Composition.html#TauCeti.lintegral_rpow_mul_heatKernel)
- **Fatou's lemma for vague convergence with a moving parameter** — for lower semicontinuous integrands on a product. Descent rests on it. [`TauCeti.le_liminf_lintegral_prodMk_of_tendsto_integral_compactlySupported`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Vague.html#TauCeti.le_liminf_lintegral_prodMk_of_tendsto_integral_compactlySupported)

### Roadmap coverage

Layer 1 is partial.

- **§1.1:** the tail condition, descent for potentials and Landkof's bound off the support ([`rieszPotential_le_two_pow_mul`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/RieszPotential/OffSupport.html#TauCeti.rieszPotential_le_two_pow_mul)) are proved. Lower semicontinuity exists only in a general `s`-potential form, without the punctured `liminf`. Searches found nothing for descent for mutual energies, Vasilesco's continuity principle, approximation from below, spatial means or monotone limits.
- **§1.2:** the Fourier transform and composition are done. Potentials of smooth functions are not.
- **§1.3:** uniqueness is open.
- **§1.4:** the potential identity, total mass, involution and energy invariance are done. The temperedness and local finiteness of `ν*` and its vague continuity are not.

Layers 2 (energy principle, Cartan's theorem), 3 (equilibrium, outer capacity, capacitability, balls) and 4 (maximum and domination principles, α-superharmonic functions) are untouched. Searches found no `rieszEnergyDiff`, `IsRieszEquilibrium`, `rieszOuterCapacity`, `rieszSweep` or `IsAlphaSuperharmonic`.

## The frontier

- **Square form of the energy (§2.1)** — the formula `I_α(ν) = (A(n, α/2)²/A(n, α)) ∫ (U^ν_{α/2})²`. Composition with `α/2 + α/2 = α`, now proved, is its main input; Tonelli then gives the positive case. The difference energy `rieszEnergyDiff` still has to be defined, and the finiteness of `I_α(μ₁, μ₂)` proved by Cauchy–Schwarz.
- **Potentials of smooth functions and uniqueness (§§1.2–1.3)** — writing `f ∈ C_c^∞` as `U^ψ_α` with a decay bound on `ψ`. Uniqueness then follows by Fubini and the proved tail condition. It is the last prerequisite of the energy principle's equality case.
- **Fourier form of the energy (§2.1)** — `I_α(ν) = A(n, α)⁻¹ ∫ |ν̂|²|ξ|^{−α}` for finite measures. It needs only the subordination integrals and the mutual energy, both available.
- **Descent for mutual energies and the punctured `liminf` (§1.1)** — `I_α(μ, ν) ≤ liminf I_α(μᵢ, νᵢ)` under vague convergence, plus lower semicontinuity stated for `rieszPotential`. The product Fatou lemma is the tool, and Layer 3's existence proof needs the result.
- **Continuity principle, approximation from below, spatial means, monotone limits (§1.1)** — not begun. Vasilesco's theorem can reuse the comparison behind the bound off the support, and approximation from below feeds Layer 4's first maximum principle.
