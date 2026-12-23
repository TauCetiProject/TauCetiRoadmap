<!--tauceti-status:v1 {"roadmap":"CoulombAndRieszGases","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175","ts":"2026-12-15T13:40:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"all of §1.1 beyond the kernel lower bounds (energy, positive definiteness, Laplacians), then §§1.2–1.7 from the equilibrium measure on","state":"partial"},{"id":"Layer 2","state":"untouched"}],"readme_sha":"7460979746b2f2c0d6fa142a7d32e5846c4b3006c8a82c7f7a0cdbb7e7d03ba9","roadmap":"CoulombAndRieszGases","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175"}-->
# Status: CoulombAndRieszGases

This file documents the status of the CoulombAndRieszGases roadmap up until `414a5ac` (2026-12-15T13:40:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the foundation of Layer 1 exists so far: the kernel family `g` in every dimension, with the two pointwise lower bounds of §1.1. None of the macroscopic problems has begun. There is no equilibrium measure, thermal problem, electric formulation, radial theory or obstacle problem in this roadmap's normalization, and nothing from Layer 2 (Γ-convergence, the large deviation principle, exact laws or functional inequalities) has landed.

### Notable definitions and infrastructure

- **The Riesz–Coulomb gas kernel**: [`gasKernel`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RieszGasKernel.html#TauCeti.gasKernel) is `|x|^{−s}/s` for `s ≠ 0` and `−log|x|` for `s = 0`, extended-real valued with `g(0) = +∞` for `s ≥ 0`. The roadmap's convention covers the whole family, logarithmic case included, so every later energy, potential and Gibbs measure can be stated once for all `s`.
- **The confinement constant**: [`gasKernel.kappa`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RieszGasKernel.html#TauCeti.gasKernel.kappa) is `κ_s = max(1, 2^{−s−1})`, equal to `1` for `s ≥ −1`. This is the factor in hypothesis (A2), and it explains why the leading-order range `−1 ≤ s < d` needs no correction.
- **The kernel lower bounds**: for `s < 0`, [`κ_s(g(x) + g(y)) ≤ g(x − y)`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RieszGasKernel.html#TauCeti.kappa_mul_gasKernel_add_le_gasKernel_sub), and for `s = 0`, [`min(g(x), g(y)) − log 2 ≤ g(x − y)`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RieszGasKernel.html#TauCeti.min_gasKernel_sub_log_two_le) ([S, Remark 2.3]). These are the inputs that will make the symmetrized kernel `g(x − y) + V(x) + V(y)` bounded below, and hence give the energy `E` a meaning on all probability measures.

The one-dimensional log gas in the random-matrix normalization does exist elsewhere in Tau Ceti. Examples are the β-gas measure, [existence and uniqueness of its logarithmic equilibrium measure](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/BetaGas/EquilibriumUniqueness.html#TauCeti.Probability.existsUnique_isMinOn_logarithmicEnergy), and a Gaussian-superposition formula for logarithmic energy defects on `ℝ`. The README assigns that material to RandomMatrices, where this roadmap is a consumer that only states agreements with it. It does not discharge any milestone here, all of which are stated in `ℝ^d` for the whole kernel family.

### Roadmap coverage

**Layer 1** is partial. Of §1.1 only the lower bounds are proved. Local integrability, conditional strict positive definiteness, scaling, annulus means, the Coulomb Laplacian, spatial means, superharmonicity and the maximum principle all remain. A search of the documentation for their proposed names and for the main definitions (`gasMutualInteraction`, `gasEnergy`, `IsRieszExponent`, `IsGasEquilibrium`, `thermalEnergy`) finds nothing. §§1.2–1.7, from the equilibrium measure through the thermal approximation, have not begun. **Layer 2** is untouched: neither the Hamiltonian nor the Gibbs measure (`gasHamiltonian`, `gasMeasure`) exists yet. The Tau Ceti suppliers it relies on, Γ-convergence ([`TendstoGamma`](https://taucetiproject.org/docs/TauCeti/Topology/Semicontinuity/GammaConvergence.html#TauCeti.TendstoGamma)), [`HasLDP`](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/Basic.html#TauCeti.Probability.HasLDP) and the [finite de Finetti bound](https://taucetiproject.org/docs/TauCeti/Probability/Exchangeability/FiniteDeFinetti.html#TauCeti.Probability.ExchangeableAt.tvDist_prefixLaw_sampleWithReplacement_le), are all in place.

## The frontier

- **Interactions and the energy functional**: define the exponent ranges (`IsRieszExponent`, `IsLeadingExponent`), the mutual interaction and `gasInteractionDiff`, and the energy `E` by truncation from below on `P_s(ℝ^d)`. The new lower bounds are exactly what the truncation needs.
- **Conditional strict positive definiteness for `−2 < s ≤ 0`**: in every dimension, by Gaussian subordination and Frullani's integral, as the README's proof route describes. The existing one-dimensional [Gaussian superposition of the logarithmic energy defect](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Kernel/Logarithmic.html#MeasureTheory.two_mul_integral_log_abs_sub_sub_sub) covers only `d = 1`, `s = 0`, but it is a working template. The case `s > 0` is supplied by RieszPotentialTheory.
- **The rest of §1.1's kernel analysis**: local integrability of `g` and continuity of potentials with `L^p` densities, and the Coulomb identity `−Δg = |S^{d−1}|δ₀`. Superharmonicity and the maximum principle draw on CapacityAndFinePotentialTheory.
- **The equilibrium measure (§1.2)**: existence, uniqueness and the Frostman characterization for `−2 < s < d`. This waits on the energy functional and positive definiteness above.
- **The Gibbs measure and the bridge to β-ensembles**: define `gasHamiltonian` and `gasMeasure` and prove `gasMeasure_eq_betaGasMeasure`. This would open Layer 2, and the β-gas side it identifies with already exists.
