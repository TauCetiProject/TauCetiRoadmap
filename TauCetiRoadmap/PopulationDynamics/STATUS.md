<!--tauceti-status:v1 {"roadmap":"PopulationDynamics","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf","ts":"2026-12-22T12:04:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the martingale Z_n/m^n, the extinction-or-infinity dichotomy, the supercritical L2 limit and the geometric offspring law","state":"partial"},{"id":"Layer 2","remaining":"Lotka-Volterra periodicity and convexity of the first integral; competition; the SIR threshold, peak and existence from the closed quadrant","state":"partial"},{"id":"Layer 3","remaining":"Wright-Fisher fixation and heterozygosity, birth-death and Moran fixation, coalescence times and segregating sites","state":"partial"}],"readme_sha":"fec649eedd23d879602c81a1f389ab0c3535830698a0de42d4339847f2b2cad2","roadmap":"PopulationDynamics","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
# Status: PopulationDynamics

This file documents the status of the PopulationDynamics roadmap up until `4439b07` (2026-12-22T12:04:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of the four headline theorems are proved: Galton–Watson extinction and the final size of an SIR epidemic. The predator–prey theorem is proved except for periodicity, and the fixation theorems of population genetics have not begun. Logistic growth, the SIS model and the Hardy–Weinberg law are complete; all three layers are partial.

### Named results

- **The Galton–Watson extinction theorem** — for every offspring law, the extinction probability is the least fixed point in `[0, 1]` of the generating function, and it equals `1` exactly when the mean is at most `1` and the law is not the point mass at `1` ([`isLeast_extinctionProb`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Extinction.html#MeasureTheory.Measure.isLeast_extinctionProb), [`extinctionProb_eq_one_iff`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Extinction.html#MeasureTheory.Measure.extinctionProb_eq_one_iff)).
- **The final size of an epidemic** — for `β, γ > 0` and an SIR solution with `S(0), I(0) > 0`, the infectives tend to `0`. The susceptibles tend to the unique `s ∈ (0, γ/β)` with `s − (γ/β) log s = S(0) + I(0) − (γ/β) log S(0)` ([`sir_finalSize`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Epidemic/SIR.html#TauCeti.sir_finalSize)).
- **Global solutions of the Lotka–Volterra system** — for positive parameters, there is exactly one solution defined for all times from every point of the open quadrant, and it stays on a level set of `δ x − γ log x + β y − α log y` ([`existsUnique_isIntegralCurve_lotkaVolterraField`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LotkaVolterra.html#TauCeti.existsUnique_isIntegralCurve_lotkaVolterraField), [`lotkaVolterraIntegral_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LotkaVolterra.html#TauCeti.lotkaVolterraIntegral_eq)). [Volterra's principle](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LotkaVolterra.html#TauCeti.integral_lotkaVolterra_of_eq) gives the averages `γ/δ` and `α/β` over a period, assuming that the solution returns to its starting point.
- **The limit of the SIS model** — for `β > 0`, the infective fraction from any positive start tends to `max 0 (1 − γ/β)`, including the borderline case `β = γ` ([`tendsto_sis`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Epidemic/SIS.html#TauCeti.tendsto_sis)).
- **The Hardy–Weinberg law** — random mating sends any genotype distribution to the proportions `(p², 2p(1 − p), (1 − p)²)`, preserves the allele frequency, and a second round changes nothing ([`weights_randomMating_apply`](https://taucetiproject.org/docs/TauCeti/Probability/PopulationGenetics/HardyWeinberg.html#TauCeti.GenotypeDistribution.weights_randomMating_apply), [`randomMating_idempotent`](https://taucetiproject.org/docs/TauCeti/Probability/PopulationGenetics/HardyWeinberg.html#TauCeti.GenotypeDistribution.randomMating_idempotent)).

### Notable definitions and infrastructure

- **Existence on a half-line from an a priori bound** — a `C¹` field whose solutions from `x₀` on bounded intervals stay in a fixed compact set has a solution on `[0, ∞)`. With its backward, two-sided and uniqueness versions, it produces every solution in Layer 2 ([`ContDiff.exists_isIntegralCurveOn_Ici_of_isCompact`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/APrioriBound.html#ContDiff.exists_isIntegralCurveOn_Ici_of_isCompact)).
- **The generation kernel** — the Markov kernel on `ℕ` that sends `n` individuals to the `n`-fold convolution power of the offspring law. Its branching property is what makes extinction from `j` individuals a `j`th power ([`gwKernel`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Kernel.html#MeasureTheory.Measure.gwKernel)).
- **Compact level sets of the Lotka–Volterra integral** — every sublevel set of the first integral in the open quadrant is compact. This is the a priori bound behind global existence, and the compactness periodicity needs ([`isCompact_setOf_lotkaVolterraIntegral_le`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/LotkaVolterra.html#TauCeti.isCompact_setOf_lotkaVolterraIntegral_le)).

### Roadmap coverage

- **Layer 1** is partial. Sections 1.1 and 1.2 are done. Section 1.4 is done except for the almost-sure dichotomy between extinction and growth to infinity. Sections 1.3, 1.5 and 1.6 (the martingale `Z_n/m^n`, the `L²` limit, the geometric law) are untouched. Beyond the roadmap there is [Kolmogorov's estimate](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Survival/Basic.html#MeasureTheory.Measure.IsGaltonWatson.tendsto_mul_measure_pos) for critical processes, total progeny, and processes with immigration with [Seneta's theorem](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Seneta.html#MeasureTheory.Measure.IsGaltonWatsonImmigration.seneta).
- **Layer 2** is partial. Sections 2.1, 2.2 and 2.6 are done. Section 2.3 is done except for periodicity (`exists_periodic_lotkaVolterra`), the strict convexity of the first integral, and its increase along rays from the equilibrium. Section 2.5 lacks the threshold, the peak, and existence from the closed quadrant. Section 2.4 (competition) is untouched.
- **Layer 3** is partial. Section 3.1, Hardy–Weinberg, is done. Sections 3.2–3.4 (Wright–Fisher, Moran, the coalescent) are untouched.

## The frontier

- **Lotka–Volterra periodicity** — every solution in the open quadrant other than the equilibrium is periodic. Compact level sets and global uniqueness, the inputs to the README's winding argument, are in place; this would make Volterra's principle unconditional.
- **SIR threshold and peak** — `I` is monotone on either side of the time at which `S = γ/β`, and its peak value is `I(0) + S(0) − ρ − ρ log(S(0)/ρ)`. Existence and uniqueness from the closed quadrant also remain; 2.1 supplies the existence.
- **Two competing species** — exclusion, coexistence and bistability (2.4) need only 2.1.
- **The rest of Layer 1** — the dichotomy between extinction and explosion, and the geometric law in closed form (1.6), need nothing new. The martingale `Z_n/m^n` and the `L²` limit (1.3, 1.5) go through the Markov property supplied by MarkovChainsAndRenewal 0.3 and 1.1. Whether that supplier is available is not established here.
- **Fixation** — the neutral Wright–Fisher chain (3.2) and Moran fixation (3.3) make up the remaining headline theorem. Neither needs the other or the coalescent (3.4).
