<!--tauceti-status:v1 {"roadmap":"PopulationDynamics","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760","ts":"2026-12-14T02:32:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the martingale Z_n/m^n, the extinction-or-infinity dichotomy, the supercritical L2 limit and the geometric offspring law","state":"partial"},{"id":"Layer 2","remaining":"Lotka-Volterra, competition and SIS models; the SIR threshold, peak and existence from the closed quadrant","state":"partial"},{"id":"Layer 3","remaining":"Wright-Fisher fixation and heterozygosity, birth-death and Moran fixation, coalescence times and segregating sites","state":"partial"}],"readme_sha":"fec649eedd23d879602c81a1f389ab0c3535830698a0de42d4339847f2b2cad2","roadmap":"PopulationDynamics","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760"}-->
# Status: PopulationDynamics

This file documents the status of the PopulationDynamics roadmap up until `2255146` (2026-12-14T02:32:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of the four headline theorems are proved: Galton–Watson extinction and the final size of an SIR epidemic. Logistic growth and the Hardy–Weinberg law are also complete. All three layers are partial: the Galton–Watson martingale and `L²` limit, Lotka–Volterra, competition, SIS and both fixation theorems have not begun.

### Named results

- **The Galton–Watson extinction theorem** — for every offspring law, the extinction probability is the least fixed point in `[0, 1]` of the generating function. It equals `1` exactly when the mean is at most `1` and the law is not the point mass at `1` ([`isLeast_extinctionProb`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Extinction.html#MeasureTheory.Measure.isLeast_extinctionProb), [`extinctionProb_eq_one_iff`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Extinction.html#MeasureTheory.Measure.extinctionProb_eq_one_iff)).
- **Generations as iterates** — on `[−1, 1]` the generating function of generation `n` is the `n`-fold iterate of the offspring generating function. This gives mean `m^n` in `[0, ∞]` for every law, and the classical variance formula under a second moment ([`IsGaltonWatson.pgf_eq_iterate`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Process.html#MeasureTheory.Measure.IsGaltonWatson.pgf_eq_iterate), [`IsGaltonWatson.variance_eq`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Process.html#MeasureTheory.Measure.IsGaltonWatson.variance_eq)).
- **The final size of an epidemic** — for `β, γ > 0` and an SIR solution with `S(0), I(0) > 0`, the infectives tend to `0`. The susceptibles tend to the unique `s ∈ (0, γ/β)` with `s − (γ/β) log s = S(0) + I(0) − (γ/β) log S(0)` ([`sir_finalSize`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Epidemic/SIR.html#TauCeti.sir_finalSize)).
- **Solutions of the logistic equation** — for `r ≥ 0`, `K > 0` and `x(0) ≥ 0`, the solutions on `[0, ∞)` are exactly the closed form `K x₀ / (x₀ + (K − x₀) e^(−rt))`. From any positive start they converge monotonically to `K` ([`isIntegralCurveOn_logisticField_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Logistic.html#TauCeti.isIntegralCurveOn_logisticField_iff), [`tendsto_atTop_of_isIntegralCurveOn_logisticField`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Logistic.html#TauCeti.tendsto_atTop_of_isIntegralCurveOn_logisticField)).
- **The Hardy–Weinberg law** — random mating sends any genotype distribution to the proportions `(p², 2p(1 − p), (1 − p)²)` and preserves the allele frequency. A second round changes nothing ([`weights_randomMating_apply`](https://taucetiproject.org/docs/TauCeti/Probability/PopulationGenetics/HardyWeinberg.html#TauCeti.GenotypeDistribution.weights_randomMating_apply), [`randomMating_idempotent`](https://taucetiproject.org/docs/TauCeti/Probability/PopulationGenetics/HardyWeinberg.html#TauCeti.GenotypeDistribution.randomMating_idempotent)).

### Notable definitions and infrastructure

- **Existence on a half-line from an a priori bound** — a `C¹` field whose solutions from `x₀` on bounded intervals stay in a fixed compact set has a solution on `[0, ∞)`. Backward, two-sided and uniqueness versions come with it. Every remaining deterministic model relies on it ([`ContDiff.exists_isIntegralCurveOn_Ici_of_isCompact`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/APrioriBound.html#ContDiff.exists_isIntegralCurveOn_Ici_of_isCompact)).
- **The generation kernel** — the Markov kernel on `ℕ` that sends `n` individuals to the `n`-fold convolution power of the offspring law. Its branching property is what makes extinction from `j` individuals a `j`th power ([`gwKernel`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Kernel.html#MeasureTheory.Measure.gwKernel)).
- **The SIR conserved quantity** — `I + S − (γ/β) log S` is constant along solutions. With positivity and the strict decrease of `S`, it is the input for the threshold and peak ([`sir_conserved`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Epidemic/SIR.html#TauCeti.sir_conserved)).

### Roadmap coverage

- **Layer 1** is partial. Sections 1.1 and 1.2 are done. Section 1.4 is done except for the almost-sure dichotomy between extinction and growth to infinity. Sections 1.3, 1.5 and 1.6 (martingales, `L²` limit, geometric law) are untouched. Beyond the roadmap there is [Kolmogorov's estimate](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Survival/Basic.html#MeasureTheory.Measure.IsGaltonWatson.tendsto_mul_measure_pos) for critical processes, total progeny and processes with immigration.
- **Layer 2** is partial. Sections 2.1 and 2.2 are done. Section 2.5 has positivity, the conserved quantity, monotonicity and the final size, but lacks the threshold, the peak, and existence from the closed quadrant. Sections 2.3 (Lotka–Volterra), 2.4 (competition) and 2.6 (SIS) are untouched.
- **Layer 3** is partial. Section 3.1, Hardy–Weinberg, is done; earlier reports listed it as missing. Sections 3.2–3.4 (Wright–Fisher, Moran, the coalescent) are untouched.

## The frontier

- **The SIS model** — the convergence of the infective fraction to `max 0 (1 − γ/β)`. For `β ≠ γ` it reduces to the logistic results; the version for arbitrary real parameters covers the negative ones needed when `β < γ`. The case `β = γ` needs the explicit solution `i(0)/(1 + β i(0) t)`.
- **SIR threshold and peak** — the monotonicity of `I` on either side of the time when `S = γ/β`, and the peak value `I(0) + S(0) − ρ − ρ log(S(0)/ρ)`. Existence and uniqueness from the closed quadrant also remain; 2.1 supplies the existence.
- **Lotka–Volterra and competition** — the first integral, periodicity and Volterra's averages (2.3), and exclusion, coexistence and bistability (2.4). Each needs only 2.1.
- **The rest of Layer 1** — the dichotomy between extinction and explosion and the geometric law in closed form (1.6) need nothing new. The martingale `Z_n / m^n` and the `L²` limit (1.3, 1.5) go through the Markov property supplied by MarkovChainsAndRenewal 0.3 and 1.1. Whether that supplier is available is not established here.
- **Fixation** — the neutral Wright–Fisher chain (3.2) and Moran fixation (3.3) are the remaining headline theorem. Neither depends on the other or on the coalescent (3.4).
