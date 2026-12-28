<!--tauceti-status:v1 {"roadmap":"SkorokhodSpace","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052","ts":"2026-12-28T05:27:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"worked checks only: Poisson-process and Cauchy-process instances of 4.3 and 4.5","state":"done"}],"readme_sha":"40f28af4598ce5ed239cc30429b15cca06a22b5aeb5758872158db5f5cda31cc","roadmap":"SkorokhodSpace","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052"}-->
# Status: SkorokhodSpace

This file documents the status of the SkorokhodSpace roadmap up until `889d196` (2026-12-28T05:27:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All four layers are done. The Skorokhod space and its Polish J1 topology, the compactness and tightness theory of Ethier and Kurtz, the continuity of the standard path functionals, and the functional limit theorems are all proved. The functional limit theorems are Donsker's theorem, Skorokhod's theorem for random walks, the domain-of-attraction limit and the functional martingale CLT. What remains are a few of the README's worked checks.

### Named results

- **Skorokhod's theorem for random walks**: if the sums of `k_n → ∞` independent draws from `ρ_n` converge in law to `ν`, the rescaled step paths [converge in law](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/RandomWalk.html#MeasureTheory.TendstoInDistribution.stepPath_levy) in `D([0,∞);ℝ)` to the Lévy process with time-one law `ν`. Applied to i.i.d. walks with normalised sums, it gives the [limit in a domain of attraction](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/RandomWalk/DomainOfAttraction.html#TauCeti.IsInDomainOfAttraction.exists_tendstoInDistribution_stepPath).
- **The functional martingale central limit theorem**: a martingale difference array, with row maxima bounded in `L²` and sums of squares growing like `σ²t`, has step paths that [converge in law](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/MartingaleArray.html#TauCeti.Cadlag.tendstoInDistribution_stepPath_of_sum_sq) to `σB` (Aldous, Theorem 3).
- **Donsker's theorem in `D`**: the step paths of a random walk with i.i.d. square-integrable centred steps [converge in law](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Donsker.html#ProbabilityTheory.iIndepFun.tendstoInDistribution_stepPath_brownian) to `σB` for the J1 topology. The Erdős–Kac theorem for the maximum follows from it.
- **Lévy processes as laws on `D`**: every infinitely divisible law on `ℝ` is the time-one law of [exactly one law on `D([0,∞);ℝ)`](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/CadlagLaw.html#TauCeti.IsInfinitelyDivisible.existsUnique_levyLaw) under which the coordinate process is Lévy.
- **Polishness of the Skorokhod space**: for a Polish state space, the half-line J1 space is [Polish](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Complete.html#TauCeti.Cadlag.polishSpace) (Ethier–Kurtz, Theorem 5.6). On `[0,1]`, the space is [Polish exactly when the state space is](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Unit/Polish.html#TauCeti.CadlagUnit.polishSpace_iff).

### Notable definitions and infrastructure

- **The Ethier–Kurtz J1 metric** [`Cadlag.j1EDist`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/J1EDist.html#TauCeti.Cadlag.j1EDist). Its convergence is characterised by time changes, and every continuity statement of Layer 3 uses that characterisation. On `[0,1]`, [Billingsley's metric `d°`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Unit/J1LogEDist.html#TauCeti.CadlagUnit.j1LogEDist) gives the same topology and is complete (Billingsley, Theorems 12.1 and 12.2).
- **The càdlàg modulus `w'`** [`cadlagModulus`](https://taucetiproject.org/docs/TauCeti/Topology/Order/Cadlag/Modulus.html#TauCeti.cadlagModulus). It is the quantity that the compactness theorem, the [tightness criterion](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Tight.html#TauCeti.Cadlag.isTightMeasureSet_iff) and the criteria of Aldous and Kurtz all control.
- **Martingale approximability** [`IsMartingaleApproximable`](https://taucetiproject.org/docs/TauCeti/Probability/Process/MartingaleApproximation.html#TauCeti.IsMartingaleApproximable). It is the hypothesis of Ethier and Kurtz's Theorem 9.4. With it, [joint tightness of `(f₁, …, f_k) ∘ X`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/MartingaleApproximation.html#TauCeti.Cadlag.isTightMeasureSet_map_pi_of_isMartingaleApproximable) follows, for finitely many and for [countably many](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/MartingaleApproximation.html#TauCeti.Cadlag.isTightMeasureSet_map_piCountable_of_isMartingaleApproximable) functions.

### Roadmap coverage

All four layers are done.
- **Layers 1 and 3** were already done.
- **Layer 2** now has the vector-valued and countable forms of Theorem 9.4 (2.10), which completes it. Item 2.8 (Kurtz's criterion), Aldous's criterion (2.7) and its equivalence with convergence in law for continuous limits were already proved.
- **Layer 4** is done:
  - Skorokhod's random-walk theorem (4.3), the domain-of-attraction limit (4.5) and the functional martingale CLT (4.6) are assembled, joining 4.1, 4.2 and 4.4.
  - Both Layer 4 examples are proved. The first-passage times converge, and the [largest step converges to the largest jump](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/RandomWalk/DomainOfAttraction.html#ProbabilityTheory.iIndepFun.tendstoInDistribution_sup_nnnorm_sub_div_levy) of the limiting Lévy process.

## The frontier

- **Poisson and Brownian checks of 4.3**: the README checks Skorokhod's theorem on Bernoulli rows, whose limit is the Poisson process, and on Gaussian rows. Only the Gaussian identity `N(0,1/n)^{*n} = N(0,1)` appears among the examples. The Poisson-process instance was not found in the tree index.
- **The Cauchy-process check of 4.5**: Cauchy steps with `a_n = n` should give the Cauchy process as the limit. No instance was found in the tree index. The centring negative control of 4.5 was not found either.
- **The `p = 1` counterexample of 2.10**: Ethier–Kurtz Remark 9.5(a) uses the two-state chain with rates `1` and `n`. It was not found in the tree index, although a ramp example with `L¹`-bounded drifts is there. It is unclear whether that example is meant to play the same role.
