<!--tauceti-status:v1 {"roadmap":"LevyProcesses","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3","ts":"2026-12-23T07:35:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"3.1 converse (nondecreasing paths ⇒ four conditions) and 3.2 under X_1 ≥ 0; both need the converse half-line theorem HasLevyTriplet.measure_Iio_zero_eq_zero_iff","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"1e3868bda462d71d065f923d84545b5fa5b8c204dfea7b336922200a45ad55db","roadmap":"LevyProcesses","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3"}-->
# Status: LevyProcesses

This file documents the status of the LevyProcesses roadmap up until `acc4df3` (2026-12-23T07:35:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the correspondence between Lévy processes in law and triplets, is now done, and so is Layer 4, the martingales. Layer 3 has the sufficient direction of the subordinator criterion and the subordinator Laplace transform under triplet hypotheses. Layers 2 and 5 have not begun.

### Named results

- **Existence in law** ([`exists_isLevyProcessInLaw`](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/Existence.html#TauCeti.exists_isLevyProcessInLaw)) — for every Lévy–Khintchine triplet `T` there is a law on `ℝ≥0 → ℝ` under which the coordinate process is a Lévy process in law whose time-1 law has triplet `T`. This is 1.4.
- **The law at time t and uniqueness in law** ([`IsLevyProcessInLaw.charFun_map`](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/Triplet.html#TauCeti.IsLevyProcessInLaw.charFun_map)) — if `X_1` has triplet `T` with exponent `ψ`, then `E e^{iuX_t} = exp(tψ(u))`. Consequently [the law of `X_1` determines the whole path law](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/PathLaw.html#TauCeti.IsLevyProcessInLaw.map_path_eq). These are 1.2 and 1.3.
- **The martingales of a Lévy process** ([`IsLevyProcessInLaw.martingale_sub_mul_integral`](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/Martingale.html#TauCeti.IsLevyProcessInLaw.martingale_sub_mul_integral)) — take a filtration whose past is independent of later increments. Then the compensated process, [its compensated square](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/Martingale.html#TauCeti.IsLevyProcessInLaw.martingale_sq_sub_mul_variance) and [the exponential martingale](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/Martingale.html#TauCeti.IsLevyProcessInLaw.martingale_cexp_div_charFun) are all martingales. This is all of 4.1.
- **Subordinators have nondecreasing paths** ([`IsLevyProcess.ae_monotone`](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/Subordinator.html#TauCeti.IsLevyProcess.ae_monotone)) — under `σ² = 0`, `ν` carried by `[0, ∞)`, `∫ min(1, x) dν < ∞` and `b − ∫_{(0,1]} x dν ≥ 0`, almost every path of a Lévy process is nondecreasing. This is the `⇐` half of 3.1.
- **A Lévy process in law need not be càdlàg** ([`exists_isLevyProcessInLaw_forall_not_isRightContinuous`](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/Modification.html#TauCeti.exists_isLevyProcessInLaw_forall_not_isRightContinuous)) — `1{u = t}` under the uniform law on `[0, 1]` has no right-continuous path. This separates the two notions.

### Notable definitions and infrastructure

- **Lévy process in law and Lévy process** ([`IsLevyProcessInLaw`](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/Basic.html#TauCeti.IsLevyProcessInLaw), [`IsLevyProcess`](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/Basic.html#TauCeti.IsLevyProcess)) — the first is Sato's notion with no condition on paths, the second adds almost surely càdlàg paths. Both are closed under modifications and affine maps. The Poisson process is an instance of each: [in law](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/Poisson/Basic.html#TauCeti.Probability.IsFilteredPoissonProcess.isLevyProcessInLaw) as it stands, and as a Lévy process after regularization.
- **Scaling of triplets** ([`LevyTriplet.instSMulNNReal`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/LevyTriplet.html#TauCeti.LevyTriplet.instSMulNNReal)) — the triplet `t·T`. Its exponent is `t` times that of `T`, and most later statements are phrased through it.
- **Laplace exponents** ([`laplaceExponent`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/LaplaceExponent.html#TauCeti.laplaceExponent)) — the roadmap's `Φ`. [For laws without negative jumps the Laplace transform at time t is `exp(tψ_T(s))`](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/LogLaplace.html#TauCeti.IsLevyProcessInLaw.mgf_neg), with `ψ_T` the triplet's own Laplace exponent. When `∫ min(1, x) dν < ∞`, [`ψ_T(s) = σ²s²/2 − Φ(s)`](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/LogLaplace/Basic.html#TauCeti.tripletLogLaplace_eq_of_integrable_min_one). Together these give `E e^{−sX_t} = exp(−tΦ(s))` under the four subordinator conditions.

### Roadmap coverage

Layer 1 is done. 1.1 has its Checks, though the non-càdlàg Check uses a different witness from the README's modified Poisson process; 1.2, 1.3 and 1.4 are proved. Layer 4 is done. Layer 3 is partial. In 3.1, the four conditions imply nondecreasing paths, but nothing yet shows the converse. In 3.2, `Φ` is defined and matched with the Bernstein Lévy–Khintchine exponent, which is the Example, and the transform formula follows from the triplet conditions. No theorem yet derives it from the README's hypothesis `X_1 ≥ 0`. Layers 2 and 5 are untouched: the index holds no small-time limit, no continuous-path criterion, no strong Markov property for Lévy processes and no generator.

## The frontier

- **The converse half-line theorem** — show that a law with triplet `T` that does not charge `(−∞, 0)` forces the four conditions (the README's `HasLevyTriplet.measure_Iio_zero_eq_zero_iff` from InfinitelyDivisibleLawsAndTriangularArrays §3.6). Only [the sufficient direction](https://taucetiproject.org/docs/TauCeti/Probability/InfinitelyDivisible/HalfLine.html#TauCeti.HasLevyTriplet.measure_Iio_zero_eq_zero) is in the index. Both remaining Layer 3 items depend on it.
- **Nondecreasing paths, necessity (3.1 `⇒`)** — from `X_1 ≥ 0` almost surely, deduce the four conditions. Once the converse half-line theorem exists, this is immediate, and with the existing direction it gives `IsLevyProcess.ae_monotone_iff`.
- **The subordinator Laplace transform under `X_1 ≥ 0` (3.2)** — state `E e^{−sX_t} = exp(−tΦ(s))` with the hypothesis `X_1 ≥ 0`. The formula is already available under the triplet conditions; what is missing is the converse half-line theorem and the single statement.
- **Small-time behaviour (2.1)** — `t⁻¹ E f(X_t) → ∫ f dν` for `f` vanishing near `0`. Nothing has landed. It is the entry point to Layer 2 and to the continuous-path criterion 2.2.
- **Strong Markov property and generator (Layer 5)** — not begun.
