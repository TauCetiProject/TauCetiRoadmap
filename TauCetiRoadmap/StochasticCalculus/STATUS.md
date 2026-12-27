<!--tauceti-status:v1 {"roadmap":"StochasticCalculus","to_sha":"017645e1e702a05c75900a92601120c608b8fde3","ts":"2026-12-26T21:52:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the predictable section theorem","state":"partial"},{"id":"Layer 1","remaining":"metric-parameter Chentsov and Wiener laws with general initial distributions","state":"partial"},{"id":"Layer 2","remaining":"predictability of the Doob-Meyer compensator; uniqueness and the cadlag martingale-plus-increasing split are done","state":"partial"},{"id":"Layer 3","remaining":"the integral against general cadlag L2 martingales and finite-variation integration","state":"partial"},{"id":"Layer 4","remaining":"brackets of general continuous local martingales and BDG","state":"partial"},{"id":"Layer 5","remaining":"the multidimensional semimartingale Ito formula, the semimartingale Stratonovich integral, stochastic exponentials and Levy's characterization","state":"partial"},{"id":"Layer 6","remaining":"Levy's exact uniform modulus, martingale representation, harmonic measure and local time","state":"partial"},{"id":"Layer 7","remaining":"stochastic exponentials, Novikov, Girsanov for predictable drifts and Dambis-Dubins-Schwarz","state":"partial"},{"id":"Layer 8","remaining":"the 8.1 Gaussian Banach-space supplier and the assembled 8.3 dyadic-grid density construction","state":"partial"},{"id":"Layer 9","remaining":"local and maximal solutions, the weak theory, vector-valued coefficients, Euler convergence rates and Bessel processes","state":"partial"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"3d2108262220cebb75854a134a14ba8f575343b49a9562836d8ff6912e1f5971","roadmap":"StochasticCalculus","to_sha":"017645e1e702a05c75900a92601120c608b8fde3"}-->
# Status: StochasticCalculus

This file documents the status of the StochasticCalculus roadmap up until `017645e` (2026-12-26T21:52:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Scalar Brownian calculus is largely in place, now including strong existence and uniqueness for SDEs with Lipschitz coefficients. No layer is complete: Layers 0–9 are partial and Layer 10 has not begun. The main missing pieces are a predictable Doob–Meyer compensator, integrals against general martingales, stochastic exponentials and Novikov, and local time.

### Named results

- **Strong existence and uniqueness for SDEs** — when b and σ are Lipschitz in space on each finite horizon and bounded at 0, dX = b(t, X)dt + σ(t, X)dW has a [strong solution](https://taucetiproject.org/docs/TauCeti/Probability/SDE/StrongSolution/Existence.html#TauCeti.Probability.exists_isStrongSolution) that is [pathwise unique](https://taucetiproject.org/docs/TauCeti/Probability/SDE/StrongSolution/Uniqueness.html#TauCeti.Probability.IsStrongSolution.indist_of_lipschitz). This is the scalar form of §9.1 (TauCeti#70268).
- **Itô's formula for Brownian motion** — for C² f, [f(W_t) splits](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/Integral/Ito/Formula.html#TauCeti.Probability.IsItoIntegral.ito_formula) into f(W₀), the Itô integral of f′(W) and half the time integral of f″(W). Only the scalar Brownian case exists.
- **The Cameron–Martin theorem** — on [0, T], the laws of B + h and B are [mutually absolutely continuous](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/CameronMartin.html#ProbabilityTheory.IsPreBrownianReal.map_add_equiv_iff) exactly when h = ∫u with u ∈ L², and mutually singular otherwise.
- **The law of the iterated logarithm** — B_t/√(2t log log t) has [limsup 1](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/LawOfTheIteratedLogarithm.html#ProbabilityTheory.IsBrownianReal.ae_limsup_div_sqrt_mul_log_log_eq_one) at infinity, and the local version at a fixed time holds as well.
- **Donsker's theorem** — polygonal random-walk paths [converge in law to Brownian motion](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/Donsker.html#ProbabilityTheory.iIndepFun.tendstoInDistribution_interpolate_brownian) in C([0, 1]).

### Notable definitions and infrastructure

- **The local Itô integral.** A predictable integrand with almost surely finite square energy has an integral that [exists as a continuous local martingale](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/Integral/Ito/Local.html#TauCeti.LocallyBrownianIntegrable.exists_isItoIntegral). Itô's formula, the Cameron–Martin density and the SDE theory all rest on it.
- **Wiener measure, one- and two-sided.** Wiener measure [exists uniquely](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/WienerMeasure.html#TauCeti.exists_wienerMeasure) on C(ℝ≥0, ℝ) with full support. [Two-sided Wiener measure](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/TwoSided.html#TauCeti.twoSidedWienerMeasure) carries an increment shift that is measure-preserving and mixing, which is the noise for random dynamical systems.
- **Change of measure for local martingales.** For a positive càdlàg density process ρ, X is [local under Q exactly when ρX is local under P](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/Local/ChangeOfMeasure.html#ProbabilityTheory.isLocalMartingale_iff_isLocalMartingale_smul_of_forall_setLIntegral_eq). General Girsanov will need this.

### Roadmap coverage

Layers 0–9 are partial and Layer 10 is untouched.

- **Layers 0–2, the foundations.** In place: the optional section theorem, Wiener measure, Donsker's theorem, Poisson processes and optional stopping. For Doob–Meyer, the class-DL submartingale splits as a càdlàg martingale plus a [nondecreasing process](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/DoobMeyer/Grid/Cadlag.html#TauCeti.IsClassDL.exists_isCadlag_martingale_monotoneOn_sub), and the decomposition is [unique](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/DoobMeyer/Uniqueness.html#MeasureTheory.doob_meyer_unique). Missing: predictability of that compensator, the predictable section theorem, Chentsov with a metric parameter, and Wiener laws from general initial distributions.
- **Layers 3–5, the calculus.** Done for Brownian integrators, including both Stratonovich limits. Missing: general càdlàg L² integrators, brackets of general continuous local martingales, BDG, the multidimensional semimartingale Itô formula, the semimartingale Stratonovich integral, stochastic exponentials and Lévy's characterization.
- **Layer 6.** In place: the strong Markov property, nowhere differentiability, reflection, both laws of the iterated logarithm, the §6.7 two-sided Wiener shift and the one-sided Skorokhod reflection map. Missing: Lévy's exact modulus, martingale representation, harmonic measure and local time.
- **Layers 7–8, changes of measure.** §7.1's inverse-clock tools are done, apart from constancy of continuous local martingales on bracket plateaus. The §7.3 local-martingale criterion is in place. Girsanov covers only a constant drift. For Layer 8, Cameron–Martin and full support are done. §8.3 has its finite-grid formula, polygonal interpolation and Wick-exponential projections, but not the assembled dyadic density. The §8.1 Banach-space supplier is missing.
- **Layer 9, SDEs.** Scalar strong existence and uniqueness are done, with the Ornstein–Uhlenbeck and geometric Brownian solutions. The Milstein and θ-schemes are defined, but there are no convergence rates.

## The frontier

- **Doob–Meyer (S2.5)**: existence of a càdlàg martingale plus nondecreasing part and uniqueness are proved. What remains is to show that the limit compensator is predictable. General integrators and brackets wait on it.
- **Local and maximal solutions (S9.2)**: exit-ball localization, the explosion time and Khasminskii's Lyapunov criterion. Strong existence on finite horizons is the input. Vector-valued coefficients, moment estimates and stability from §9.1 are also still open.
- **Novikov and Girsanov for predictable drifts (S7.3–S7.4)**: the stochastic exponential, `novikov_expectation` and `girsanov_on_horizon`. The local-martingale change-of-measure criterion is now in place.
- **The dyadic Wiener density (S8.3)**: combine the [finite-grid Cameron–Martin formula](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/GridExponential/Translation.html#ProbabilityTheory.IsPreBrownianReal.map_add_eq_map_withDensity_gridExponential) with the Wick-exponential martingale along grid projections, then extend by a monotone-class argument.
- **Lévy's exact modulus (S6.3)**: `brownian_exact_uniform_modulus`, the last S6.3 item.
