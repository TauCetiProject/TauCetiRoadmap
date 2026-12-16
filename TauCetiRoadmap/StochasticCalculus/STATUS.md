<!--tauceti-status:v1 {"roadmap":"StochasticCalculus","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175","ts":"2026-12-15T13:40:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the capacity and section engine, the predictable section theorem, and independent exponential waits for the filtered Poisson process","state":"partial"},{"id":"Layer 1","remaining":"metric-parameter Chentsov, Wiener laws with initial distributions, the Gaussian Volterra image and Donsker's theorem","state":"partial"},{"id":"Layer 2","remaining":"the Doob-Meyer decomposition and full continuous-time Doob theory","state":"partial"},{"id":"Layer 3","remaining":"the integral against general cadlag L2 martingales and finite-variation integration","state":"partial"},{"id":"Layer 4","remaining":"brackets of general continuous local martingales, covariation and BDG","state":"partial"},{"id":"Layer 5","remaining":"the multidimensional semimartingale Ito formula, Stratonovich calculus, stochastic exponentials and Levy's characterization","state":"partial"},{"id":"Layer 6","remaining":"the local LIL, Levy's exact modulus, martingale representation, harmonic measure and local time","state":"partial"},{"id":"Layer 7","remaining":"Girsanov for general predictable drifts, Novikov, Dambis-Dubins-Schwarz and density martingales","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"3459f6f4eb8d020ff97cd5624a302418729399d7e856bcd732728df6b85117c7","roadmap":"StochasticCalculus","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175"}-->
# Status: StochasticCalculus

This file documents the status of the StochasticCalculus roadmap up until `414a5ac` (2026-12-15T13:40:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete, but the core of scalar Brownian calculus is in place: Wiener measure, the L² and local Itô integrals, Itô's formula for C² functions of Brownian motion, and now the law of the iterated logarithm at infinity. Layers 0–7 are partial. Doob–Meyer, general brackets, Cameron–Martin, SDEs and diffusions have not begun.

### Named results

- **Itô's formula for Brownian motion**: for C² f, [f(W_t) splits](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/Integral/Ito/Formula.html#TauCeti.Probability.IsItoIntegral.ito_formula) into f(W₀), the Itô integral of f′(W), and half the time integral of f″(W). Only the scalar Brownian case exists.
- **Existence of the local Itô integral**: a predictable integrand with almost surely finite square energy on finite horizons has an integral against continuous Brownian motion that [exists as a continuous local martingale](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/Integral/Ito/Local.html#TauCeti.LocallyBrownianIntegrable.exists_isItoIntegral). It is [unique up to indistinguishability](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/Integral/Ito/Basic.html#TauCeti.Probability.isItoIntegral_unique), and under finite expected energy it satisfies the [Itô isometry](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/Integral/Ito/Isometry.html#TauCeti.Probability.IsItoIntegral.integral_sq).
- **Existence of Wiener measure**: exactly one Borel probability measure on C(ℝ≥0, ℝ) [makes the coordinate process a Brownian motion](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/WienerMeasure.html#TauCeti.exists_wienerMeasure). It is obtained by a one-dimensional [Kolmogorov–Chentsov theorem](https://taucetiproject.org/docs/TauCeti/Probability/Process/Kolmogorov/Chentsov.html#ProbabilityTheory.IsKolmogorovProcess.exists_continuous_modification).
- **The law of the iterated logarithm**: almost surely B_t/√(2t log log t) has [limsup 1](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/LawOfTheIteratedLogarithm.html#ProbabilityTheory.IsBrownianReal.ae_limsup_div_sqrt_mul_log_log_eq_one) and [liminf −1](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/LawOfTheIteratedLogarithm.html#ProbabilityTheory.IsBrownianReal.ae_liminf_div_sqrt_mul_log_log_eq_neg_one) as t → ∞. This is the global half of `brownian_lil`.
- **The strong Markov property of Brownian motion**: at an almost surely finite stopping time, the restarted path [is a Brownian motion](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/StrongMarkov.html#TauCeti.Probability.IsFilteredPreBrownianReal.isBrownianReal_stoppedValue_shift) [independent of the stopped σ-algebra](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/StrongMarkov.html#TauCeti.Probability.IsFilteredPreBrownianReal.indep_stoppedValue_shift).

### Notable definitions and infrastructure

- [Vector Brownian motion](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/Vector/InnerProduct.html#TauCeti.Probability.IsBrownian) in a finite-dimensional inner-product space is characterised by independent orthonormal coordinates and preserved by linear isometries. Vector SDEs will need it as their noise.
- The [optional σ-algebra](https://taucetiproject.org/docs/TauCeti/Probability/Process/Filtration/Optional.html#MeasureTheory.Filtration.optional_eq_rayMeasurableSpace) is generated by stopping-time rays, and [adapted càdlàg processes are optional](https://taucetiproject.org/docs/TauCeti/Probability/Process/Filtration/Optional.html#MeasureTheory.Adapted.measurable_optional_of_isCadlag).
- The [L⁰ wrapper](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/L0/Basic.html#TauCeti.L0) is a complete metric algebra for convergence in measure.

### Roadmap coverage

Layers 0–7 are partial, and Layers 8, 9 and 10 are untouched.

- **Layer 0** has the progressive and optional σ-algebras, debut, null augmentation, and Poisson existence and gamma arrival laws. It lacks the capacity and section engine, the predictable section theorem, and independent exponential waits for the filtered Poisson process. That gap law is proved elsewhere in the tree, but for Poisson random measures.
- **Layer 1** has Wiener measure, Hölder paths below ½, vector Brownian motion, scaling, the bridge and [time inversion](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/TimeInversion.html#ProbabilityTheory.IsBrownianReal.inv), which gives B_t/t → 0. Earlier reports listed time inversion as missing, but it is in the tree. The layer still lacks a metric-parameter Chentsov theorem, Wiener laws with initial distributions, the Gaussian law of the Volterra image, and Donsker's theorem.
- **Layer 2** has optional stopping, maximal inequalities and the class-D/DL machinery, with uniformly integrable discrete compensators. It lacks Doob–Meyer.
- **Layer 3** is done for Brownian integrators. It lacks general càdlàg L² martingale integrators and finite-variation integration.
- **Layer 4** has Brownian quadratic variation and the bracket of an Itô integral. It lacks general brackets, covariation and BDG.
- **Layer 5** has only the Brownian C² Itô formula, plus the constant-parameter Brownian exponential solving its integral equation.
- **Layer 6** has strong Markov, nowhere differentiability, reflection and exit theory, and the LIL at infinity.
- **Layer 7** has Girsanov for a constant drift and a [finite-grid Girsanov identity](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/GridExponential/Girsanov.html#TauCeti.Probability.IsFilteredPreBrownianReal.withDensity_gridExponential_inter_preimage) for predictable step heights.

## The frontier

- **Brownian path growth (S6.3)**: the local LIL remains, where for each fixed t the increments (B_{t+h} − B_t)/√(2h log log(1/h)) have limsup 1 and liminf −1 as h ↓ 0. Lévy's exact uniform modulus `brownian_exact_uniform_modulus` also remains. The maximal tail bound and Gaussian tail estimates behind the global LIL should serve both.
- **Doob–Meyer (S2.5)**: the discrete compensators are uniformly integrable. What remains is the limit, a predictable càdlàg compensator, and its uniqueness. General integrators and brackets depend on it.
- **Girsanov for predictable drifts (S7.4)**: the finite-grid identity and the uniform integrability of grid likelihoods are in place. Still needed are the stochastic exponential of ∫θ dB as a local martingale (S5.4), Novikov's criterion, and the passage to the change of measure itself.
- **Strong SDEs (S9.1)**: the local Itô integral lets the integral equation be stated. What remains is existence under Lipschitz and linear-growth coefficients, together with pathwise uniqueness.
- **The multidimensional Itô formula and Lévy's characterization (S5.1, S5.5)**: these need brackets of continuous local martingales from Layer 4. They wait on Doob–Meyer or on a direct continuous construction.
