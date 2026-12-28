<!--tauceti-status:v1 {"roadmap":"RieszPotentialTheory","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5","ts":"2026-12-26T00:27:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"composition, smooth potentials, uniqueness; continuity principle, spatial means, monotone limits; descent for energies; Kelvin temperedness and vague continuity","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"2c76f3fe6383777355d2d8ba2246695bc3742c5e5ce3ed350777159eb6db5637","roadmap":"RieszPotentialTheory","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5"}-->
# Status: RieszPotentialTheory

This file documents the status of the RieszPotentialTheory roadmap up until `f5dcd9f` (2026-12-26T00:27:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Several Layer 1 headline results now exist: the Fourier transform of the kernel, the Kelvin transform of measures, the tail condition, the principle of descent and the bound off the support. Layer 1 is still partial: the composition formula, the uniqueness theorem and most of the fine properties of potentials are missing. Layers 2–4 have not begun, although the mutual energy they are built on is now defined.

### Named results

- **The Fourier transform of the Riesz kernel** — for `0 < α < n` and a Schwartz function `φ`, `∫ ‖x‖^{α−n} φ = A(n, α)⁻¹ ∫ ‖ξ‖^{−α} 𝓕φ` ([L, (1.1.1)–(1.1.2)]). It is proved by Gaussian subordination. [`TauCeti.integral_rpow_mul_eq_integral_fourier`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/RieszPotential/Fourier.html#TauCeti.integral_rpow_mul_eq_integral_fourier)
- **Potentials under the Kelvin transform** — take a measure `ν` that does not charge the centre `x₀`. Then its Kelvin transform has potential `‖x − x₀‖^{n−α} U^ν_α(x)` at the inverse point, and total mass `U^ν_α(x₀)`. The transform is an involution, and it preserves energies and mutual energies ([L, (4.5.2)–(4.5.4)]). [`Real.rieszPotential_rieszKelvin`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/RieszPotential/Kelvin.html#Real.rieszPotential_rieszKelvin), [`TauCeti.energy_rieszKelvin`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/RieszPotential/Invariance.html#TauCeti.energy_rieszKelvin)
- **The tail condition** — fix `0 < α ≤ n` and a locally finite measure. Its Riesz potential is finite almost everywhere iff it is finite at one point iff it is locally integrable iff the measure is α-tempered ([L, (1.3.10)]). [`TauCeti.tfae_rieszPotential_lt_top`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/RieszPotential/Tempered.html#TauCeti.tfae_rieszPotential_lt_top)
- **The principle of descent** — the potential of a limit measure at a limit point is at most the lower limit of the potentials ([L, Theorem 1.3]). [`TauCeti.rieszPotential_le_liminf`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/RieszPotential/Descent.html#TauCeti.rieszPotential_le_liminf)
- **Landkof's bound off the support** — if `U^μ_α ≤ M` on `supp μ`, then `U^μ_α ≤ 2^{n−α} M` everywhere ([L, Theorem 1.5]). [`TauCeti.rieszPotential_le_two_pow_mul`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/RieszPotential/OffSupport.html#TauCeti.rieszPotential_le_two_pow_mul)

### Notable definitions and infrastructure

- **Mutual Riesz energy** — the double integral `I_α(μ, ν)`. It is additive, monotone and symmetric, and on the diagonal it agrees with Tau Ceti's `energy (n − α)`. Layer 2 is built on it. [`TauCeti.rieszMutualEnergy`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/RieszPotential/Energy.html#TauCeti.rieszMutualEnergy)
- **Fatou's lemma for vague convergence with a moving parameter** — for lower semicontinuous integrands on a product. Descent rests on it, as can its mutual-energy version. [`TauCeti.le_liminf_lintegral_prodMk_of_tendsto_integral_compactlySupported`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Vague.html#TauCeti.le_liminf_lintegral_prodMk_of_tendsto_integral_compactlySupported)
- **Gaussian subordination** — this is the Gamma integral `∫₀^∞ t^{s/2−1} e^{−πr²t} dt = π^{−s/2} Γ(s/2) r^{−s}` together with a Fubini lemma for half-line averages. It is the computational core the composition formula and the Fourier form of the energy also need. [`TauCeti.integral_rpow_mul_exp_neg_pi_mul_Ioi`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/RpowLaplace.html#TauCeti.integral_rpow_mul_exp_neg_pi_mul_Ioi)

### Roadmap coverage

Layer 1 is partial. In §1.1, the tail condition, the descent principle for potentials and the bound off the support are proved. Lower semicontinuity holds only in a general `s`-potential form ([`lowerSemicontinuous_lintegral_edist_rpow_neg`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Hausdorff/Energy.html#TauCeti.lowerSemicontinuous_lintegral_edist_rpow_neg)), without the punctured `liminf`. Searches found nothing for the following §1.1 items:

- descent for mutual energies;
- Vasilesco's continuity principle;
- approximation from below;
- spatial means;
- monotone limits.

In §1.2 the Fourier transform is proved, but composition and potentials of smooth functions are not. §1.3 (uniqueness) is open. In §1.4 the potential identity, total mass, involution and energy invariance are proved. Still missing there are the temperedness and local finiteness of `ν*`, and its continuity under vague convergence. Layers 2 (energy principle, Cartan's theorem), 3 (equilibrium, outer capacity, capacitability, balls) and 4 (maximum and domination principles, α-superharmonic functions) are untouched. Searches found no `rieszEnergyDiff`, `IsRieszEquilibrium`, `rieszOuterCapacity`, `rieszSweep` or `IsAlphaSuperharmonic`.

## The frontier

- **Composition formula (§1.2)** — this is `∫ |x − y|^{α−n}|y|^{β−n} dy = (A(n, α+β)/(A(n, α)A(n, β)))|x|^{α+β−n}`. The subordination integrals and the Gaussian Fourier transform are in place. What remains is the Gaussian convolution identity and a Beta integral. It feeds the square form of the energy.
- **Potentials of smooth functions and uniqueness (§§1.2–1.3)** — this means writing `f ∈ C_c^∞` as `U^ψ_α` with a decay bound on `ψ`. Uniqueness then follows by Fubini, using the tail condition, which is already proved. It is the last prerequisite of the energy principle.
- **Descent for mutual energies and the punctured `liminf` (§1.1)** — this is `I_α(μ, ν) ≤ liminf I_α(μᵢ, νᵢ)` under vague convergence, plus a restatement of lower semicontinuity for `rieszPotential`. The product Fatou lemma above is the tool. Layer 3's existence proof needs it.
- **Continuity principle, approximation from below, spatial means, monotone limits (§1.1)** — not begun. Vasilesco's theorem can reuse the comparison behind the bound off the support, and approximation from below feeds Layer 4's first maximum principle.
- **The energy principle (§2.1)** — the Fourier form `I_α(ν) = A(n, α)⁻¹ ∫ |ν̂|²|ξ|^{−α}` needs only subordination and the mutual energy, both available. Positivity with equality only at `μ₁ = μ₂` waits on composition and uniqueness.
