<!--tauceti-status:v1 {"roadmap":"PopulationDynamics","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the martingale Z_n/m^n, the extinction-or-infinity dichotomy, the supercritical L2 limit and the geometric offspring law","state":"partial"},{"id":"Layer 2","remaining":"logistic, Lotka-Volterra, competition and SIS models; the SIR threshold, peak and existence from the closed quadrant","state":"partial"},{"id":"Layer 3","remaining":"everything: Hardy-Weinberg, Wright-Fisher fixation, birth-death and Moran fixation, coalescent times","state":"untouched"}],"readme_sha":"fec649eedd23d879602c81a1f389ab0c3535830698a0de42d4339847f2b2cad2","roadmap":"PopulationDynamics","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: PopulationDynamics

This file documents the status of the PopulationDynamics roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of the four headline theorems are proved: Galton–Watson extinction and the final size of an SIR epidemic. Layer 1 lacks its martingale and `L²` limit; Layer 2 has its existence theorem and most of the SIR model but no other model. Layer 3, population genetics, has not begun.

### Named results

- **The extinction criterion** — for every offspring law, the Galton–Watson process dies out almost surely exactly when the mean number of offspring is at most `1` and the law is not the point mass at `1` ([`extinctionProb_eq_one_iff`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Extinction.html#MeasureTheory.Measure.extinctionProb_eq_one_iff)).
- **Extinction probability as a least fixed point** — the probability of extinction is the least fixed point in `[0, 1]` of the offspring generating function, and a population started from `j` individuals dies out with its `j`th power ([`isLeast_extinctionProb`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Extinction.html#MeasureTheory.Measure.isLeast_extinctionProb)).
- **Generations as iterates** — on `[−1, 1]` the generating function of generation `n` is the `n`-fold iterate of the offspring generating function. The mean is `m^n` in `[0, ∞]` for every law, and the variance is `σ² (m^(n−1) + ⋯ + m^(2n−2))` under a second moment ([`IsGaltonWatson.pgf_eq_iterate`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Process.html#MeasureTheory.Measure.IsGaltonWatson.pgf_eq_iterate), [`IsGaltonWatson.variance_eq`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Process.html#MeasureTheory.Measure.IsGaltonWatson.variance_eq)).
- **The final size of an epidemic** — for `β, γ > 0` and an SIR solution with `S(0), I(0) > 0`, the infectives tend to `0`. The susceptibles tend to the unique `s ∈ (0, γ/β)` with `s − (γ/β) log s = S(0) + I(0) − (γ/β) log S(0)` ([`sir_finalSize`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Epidemic/SIR.html#TauCeti.sir_finalSize)).
- **Existence on a half-line from an a priori bound** — a `C¹` vector field on a Banach space whose solutions from `x₀` on bounded intervals `[0, T)` stay in a fixed compact set has a solution on `[0, ∞)`. Backward and two-sided versions and uniqueness come with it ([`ContDiff.exists_isIntegralCurveOn_Ici_of_isCompact`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/APrioriBound.html#ContDiff.exists_isIntegralCurveOn_Ici_of_isCompact)).

### Notable definitions and infrastructure

- **The generation kernel** — the Markov kernel on `ℕ` that sends `n` individuals to the `n`-fold convolution power of the offspring law. Its branching property, for every power and for whole path laws, makes extinction from `j` individuals a `j`th power ([`gwKernel`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Kernel.html#MeasureTheory.Measure.gwKernel)).
- **The Galton–Watson predicate** — a process on any probability space whose path has the law of the chain with this kernel started at `1`. Every Layer 1 statement is phrased for such a process ([`IsGaltonWatson`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Process.html#MeasureTheory.Measure.IsGaltonWatson)).
- **The SIR conserved quantity** — `I + S − (γ/β) log S` is constant along solutions. With positivity and monotonicity, it is the input for the missing threshold and peak statements ([`sir_conserved`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Epidemic/SIR.html#TauCeti.sir_conserved)).

### Roadmap coverage

- **Layer 1** is partial. Sections 1.1 (the kernel and the generating function's convexity and derivative) and 1.2 (generating functions, mean and variance) are done. Section 1.4 is done except for the almost-sure dichotomy between extinction and growth to infinity. Sections 1.3 (the martingale `Z_n / m^n` and the martingales `r^(Z n)`), 1.5 (the supercritical `L²` limit) and 1.6 (the geometric offspring law) are untouched.
- **Layer 2** is partial. Section 2.1 is done in both time directions, with uniqueness. Section 2.5 has positivity, the conserved quantity, monotonicity and the final size. It lacks the threshold, the peak and the existence and uniqueness of solutions from the closed quadrant. Sections 2.2 (logistic), 2.3 (Lotka–Volterra), 2.4 (competition) and 2.6 (SIS) are untouched.
- **Layer 3** (Hardy–Weinberg, Wright–Fisher, birth–death chains and Moran, the coalescent) is untouched.

## The frontier

- **SIR threshold and peak** — the monotonicity of `I` on either side of the time when `S = γ/β`, and the peak value `I(0) + S(0) − ρ − ρ log(S(0)/ρ)` (`sir_peak`). Their inputs are in place, and 2.1 supplies existence from the closed quadrant.
- **The other deterministic models** — logistic growth (2.2) and SIS (2.6, which reduces to 2.2), the Lotka–Volterra first integral, global existence, periodicity and Volterra's averages (2.3), and the competition system (2.4). Each needs only 2.1, which has landed.
- **Extinction or explosion and the geometric law** — `IsGaltonWatson.ae_extinct_or_tendsto_atTop` remains in 1.4. Section 1.6, the closed form `P(Z n = 0) = S_n / S_(n+1)` and the extinction probability `p / max p (1 − p)`, needs only 1.2 and 1.4.
- **The martingale and the `L²` limit** — 1.3 and 1.5. The README routes both through the Markov property on an arbitrary probability space supplied by MarkovChainsAndRenewal 0.3 and 1.1. Whether that supplier is available is not established here.
- **Population genetics** — nothing has landed. Hardy–Weinberg (3.1) needs nothing beyond real arithmetic and is the natural entry point. Sections 3.2–3.4 are independent of one another.
