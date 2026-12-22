<!--tauceti-status:v1 {"roadmap":"RieszPotentialTheory","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239","ts":"2026-12-21T15:16:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"descent, tail condition, continuity principle, spatial means (§1.1); Fourier transform and composition (§1.2); uniqueness (§1.3); Kelvin transform (§1.4)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"2c76f3fe6383777355d2d8ba2246695bc3742c5e5ce3ed350777159eb6db5637","roadmap":"RieszPotentialTheory","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239"}-->
# Status: RieszPotentialTheory

This file documents the status of the RieszPotentialTheory roadmap up until `08f33bc` (2026-12-21T15:16:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has barely started. One item of Layer 1 (kernels and potentials) is proved: Landkof's bound off the support. There is also a lower semicontinuity result for general `s`-potentials, which comes from outside the roadmap. Nothing has landed yet for the energy principle, Cartan's theorem, equilibrium measures, capacitability or the Robin case.

### Named results

- **Landkof's bound off the support** — if the Riesz potential `U^μ_α` is at most `M` on `supp μ`, then it is at most `2^{n−α} M` on all of `ℝⁿ` ([L, Theorem 1.5]). [`TauCeti.rieszPotential_le_two_pow_mul`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/RieszPotential/OffSupport.html#TauCeti.rieszPotential_le_two_pow_mul)

### Notable definitions and infrastructure

- **Riesz energy and capacity** — the `s`-energy and the `s`-capacity of a set are already in Tau Ceti. So is their inner regularity: the capacity of a set is the supremum over its compact subsets. Layer 3 will build its equilibrium theory and capacitability on these. [`TauCeti.energy`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/RieszCapacity.html#TauCeti.energy), [`TauCeti.capacity`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/RieszCapacity.html#TauCeti.capacity), [`TauCeti.capacity_eq_iSup_isCompact`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/RieszCapacity.html#TauCeti.capacity_eq_iSup_isCompact)
- **Lower semicontinuity of `s`-potentials** — for any measure, `x ↦ ∫ d(x, y)^{−s} dμ(y)` is lower semicontinuous. This is the first half of §1.1's semicontinuity item. It is stated with `edist` on a general space rather than for `rieszPotential`, and it does not give the punctured `liminf`. [`TauCeti.lowerSemicontinuous_lintegral_edist_rpow_neg`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Hausdorff/Energy.html#TauCeti.lowerSemicontinuous_lintegral_edist_rpow_neg)

### Roadmap coverage

Layer 1 is partial. In §1.1, the bound off the support is proved and lower semicontinuity holds in its general-potential form. The tail condition, the principle of descent, Vasilesco's continuity principle, approximation from below, spatial means and monotone limits are all still open. So are §1.2 (Fourier transform of the kernel, composition, potentials of smooth functions), §1.3 (uniqueness) and §1.4 (Kelvin transform of measures). Searches for the roadmap's named declarations found none of them. Layers 2 (energy principle, Cartan's theorem), 3 (equilibrium measures, outer capacity, capacitability, balls) and 4 (maximum and domination principles, α-superharmonic functions) are untouched. None of their defining objects exists yet: `rieszMutualEnergy`, `rieszEnergyDiff`, `IsRieszEquilibrium`, `rieszOuterCapacity`, `rieszSweep`, `IsAlphaSuperharmonic`.

## The frontier

- **Fourier transform of the kernel and composition (§1.2)** — `∫ |x|^{α−n} φ = A(n, α)⁻¹ ∫ |ξ|^{−α} 𝓕φ` and `k_α ∗ k_β = k_{α+β}`, by Gaussian subordination. This depends only on Mathlib's Gaussian Fourier transform and Gamma integrals. It unlocks uniqueness (§1.3) and the whole energy layer.
- **Semicontinuity and descent for `rieszPotential` (§1.1)** — restate the existing `s`-potential lower semicontinuity for `rieszPotential μ α 1` and add the punctured `liminf`. Then prove the principle of descent under vague convergence for potentials and mutual energies, which Layer 3's existence proof needs.
- **The continuity principle and approximation from below (§1.1)** — Vasilesco's theorem can reuse the nearest-point comparison behind the bound off the support. Approximation from below then follows from Lusin's theorem, which Tau Ceti already supplies, and feeds the first maximum principle of Layer 4.
- **Kelvin transform of measures (§1.4)** — independent of §1.2. It needs only §1.1 and Mathlib's inversion distance identity.
- **The energy principle (§2.1)** — blocked on §§1.2–1.3. It is the gateway to Cartan's theorem and everything in Layers 3–4.
