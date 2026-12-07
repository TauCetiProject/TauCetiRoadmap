<!--tauceti-status:v1 {"roadmap":"StochasticCalculus","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the capacity and section engine, the predictable section theorem, and independent exponential Poisson waiting times","state":"partial"},{"id":"Layer 1","remaining":"metric-parameter Chentsov, Wiener laws with initial distributions, time inversion, the Gaussian Volterra image and Donsker's theorem","state":"partial"},{"id":"Layer 2","remaining":"the Doob-Meyer decomposition and full continuous-time Doob theory","state":"partial"},{"id":"Layer 3","remaining":"the integral against general cadlag L2 martingales and finite-variation integration","state":"partial"},{"id":"Layer 4","remaining":"brackets of general continuous local martingales, covariation and BDG","state":"partial"},{"id":"Layer 5","remaining":"the multidimensional semimartingale Ito formula, Stratonovich calculus, stochastic exponentials and Levy's characterization","state":"partial"},{"id":"Layer 6","remaining":"martingale representation, the LIL and exact modulus, harmonic measure and local time","state":"partial"},{"id":"Layer 7","remaining":"Girsanov for predictable drifts, Novikov, Dambis-Dubins-Schwarz and density martingales","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"3459f6f4eb8d020ff97cd5624a302418729399d7e856bcd732728df6b85117c7","roadmap":"StochasticCalculus","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: StochasticCalculus

This file documents the status of the StochasticCalculus roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete, but the core of the scalar Brownian calculus is in place. Wiener measure is constructed, and the Itô integral exists as a process in both its L² and local forms. Itô's formula holds for C² functions of Brownian motion. Layers 0–7 are partial. Doob–Meyer, general brackets, Cameron–Martin, SDEs and diffusions are still missing.

### Named results

- **Itô's formula for Brownian motion**: for C² f, [f(W_t) splits](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/Integral/Ito/Formula.html#TauCeti.Probability.IsItoIntegral.ito_formula) into f(W₀), the Itô integral of f′(W), and half the time integral of f″(W). This is the roadmap's `brownian_ito_C2`. Only the scalar Brownian case exists.
- **Existence of the local Itô integral**: if a predictable integrand has almost surely finite square energy on every finite horizon, its integral against a continuous Brownian motion [exists as a continuous local martingale](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/Integral/Ito/Local.html#TauCeti.LocallyBrownianIntegrable.exists_isItoIntegral). The integral is [unique up to indistinguishability](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/Integral/Ito/Basic.html#TauCeti.Probability.isItoIntegral_unique). Under finite expected energy it is a martingale with the [Itô isometry](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/Integral/Ito/Isometry.html#TauCeti.Probability.IsItoIntegral.integral_sq).
- **Existence of Wiener measure**: a Borel probability measure on C(ℝ≥0, ℝ) [makes the coordinate process a Brownian motion](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/WienerMeasure.html#TauCeti.exists_wienerMeasure), and it is the only one. It is obtained from the countable-time laws by a [Kolmogorov–Chentsov theorem](https://taucetiproject.org/docs/TauCeti/Probability/Process/Kolmogorov/Chentsov.html#ProbabilityTheory.IsKolmogorovProcess.exists_continuous_modification) on ℝ≥0.
- **The reflection principle**: for a > 0, [P(max_{s≤t} B_s ≥ a) = 2P(B_t ≥ a)](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/Reflection.html#ProbabilityTheory.IsBrownianReal.measure_exists_le_ge). From it follow the Lévy law of level-hitting times, gambler's-ruin exit probabilities and the mean exit time (x − a)(b − x).
- **The strong Markov property of Brownian motion**: at an almost surely finite stopping time, the restarted path [is a Brownian motion](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/StrongMarkov.html#TauCeti.Probability.IsFilteredPreBrownianReal.isBrownianReal_stoppedValue_shift) [independent of the stopped σ-algebra](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/StrongMarkov.html#TauCeti.Probability.IsFilteredPreBrownianReal.indep_stoppedValue_shift).

### Notable definitions and infrastructure

- [Vector Brownian motion](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/Vector/InnerProduct.html#TauCeti.Probability.IsBrownian) in a finite-dimensional inner-product space is characterised by independent coordinates in an orthonormal basis and is preserved by linear isometries. Vector SDEs will need this noise.
- The [optional σ-algebra](https://taucetiproject.org/docs/TauCeti/Probability/Process/Filtration/Optional.html#MeasureTheory.Filtration.optional_eq_rayMeasurableSpace) equals the σ-algebra generated by stopping-time rays, and [adapted càdlàg processes are optional](https://taucetiproject.org/docs/TauCeti/Probability/Process/Filtration/Optional.html#MeasureTheory.Adapted.measurable_optional_of_isCadlag). These are inputs to the section theorems.
- The [L⁰ wrapper](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/L0/Basic.html#TauCeti.L0) carries the complete metric of convergence in measure, and it is now an algebra. Integrals defined as limits in probability live there.

### Roadmap coverage

Layers 0–7 are partial; Layers 8, 9 and 10 are untouched.

- **Layer 0** has the progressive and optional σ-algebras, debut, null augmentation, and Poisson existence, regularization and gamma arrival laws. It lacks the capacity and section engine, the predictable section theorem, and independent exponential waiting times.
- **Layer 1** has Wiener measure, Kolmogorov–Chentsov on ℝ≥0, Hölder paths below ½, vector Brownian motion, scaling and shift invariance, the standard bridge and the deterministic Volterra transform. It lacks the metric-parameter Chentsov theorem, Wiener laws with initial distributions, time inversion, the Gaussian law of the Volterra image, and Donsker's theorem.
- **Layer 2** has optional stopping for right-continuous and continuous martingales, maximal inequalities and the class-D/DL machinery. It lacks Doob–Meyer.
- **Layer 3** is done for Brownian integrators, in both the L² and the local theory. It lacks the integrator for general càdlàg L² martingales and finite-variation integration.
- **Layer 4** has Brownian quadratic variation and the bracket of an Itô integral, the martingale I² − ∫H². It lacks general brackets, covariation and BDG.
- **Layer 5** has only the Brownian C² Itô formula.
- **Layer 6** has strong Markov, nowhere differentiability and the one-dimensional reflection and exit theory.
- **Layer 7** has only Girsanov's theorem for a constant drift.

## The frontier

- **Doob–Meyer (S2.5)**: the discrete compensators are uniformly integrable. The limit, a predictable càdlàg compensator and its uniqueness remain. General martingale integrators, continuous brackets and the semimartingale Itô formula all depend on it.
- **Girsanov for predictable drifts (S7.4)**: the local integral now gives `∫θ dB`. Still needed are the stochastic exponential as a local martingale (S5.4), Novikov's criterion, and the change of measure itself.
- **Strong SDEs (S9.1)**: with a local Itô integral, the integral equation can now be stated. What remains is existence under Lipschitz and linear-growth coefficients and pathwise uniqueness.
- **The multidimensional Itô formula and Lévy's characterization (S5.1, S5.5)**: these need brackets of continuous local martingales from Layer 4, and so wait on Doob–Meyer or a direct continuous construction.
- **Brownian path growth (S6.3)**: the law of the iterated logarithm and Lévy's exact modulus. The reflection principle and the local Hölder bounds that feed them are in place.
