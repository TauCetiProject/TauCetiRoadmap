<!--tauceti-status:v1 {"roadmap":"SkorokhodSpace","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5","ts":"2026-12-26T00:27:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Kurtz's criterion (2.8); Theorem 9.1 and the one-point compactification (2.9); martingale approximations (2.10)","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"assembled functional limit of 4.3 (tendstoInDistribution_stepPath_levy); Donsker in D (4.2); domain of attraction (4.5); martingale FCLT (4.6)","state":"partial"}],"readme_sha":"40f28af4598ce5ed239cc30429b15cca06a22b5aeb5758872158db5f5cda31cc","roadmap":"SkorokhodSpace","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5"}-->
# Status: SkorokhodSpace

This file documents the status of the SkorokhodSpace roadmap up until `f5dcd9f` (2026-12-26T00:27:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 3 are done: the Skorokhod spaces themselves, and the continuity of extrema, first passage, composition, the Vervaat transform and continuous limits. Layer 2 is done through Aldous's criterion, but Kurtz's criterion, most of the test-function theory and the martingale approximations are missing. Layer 4 has Lévy laws on `D` and every ingredient of Skorokhod's random-walk theorem except the final assembly. Donsker's theorem, the domain-of-attraction limit and the martingale functional CLT have not begun.

### Named results

- **Polishness of the Skorokhod space**: for a Polish state space, the half-line J1 space is [Polish](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Complete.html#TauCeti.Cadlag.polishSpace) (Ethier–Kurtz, Theorem 5.6).
- **The tightness criterion**: a set of laws on `D([0,∞);E)` is [tight](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Tight.html#TauCeti.Cadlag.isTightMeasureSet_iff) exactly when it satisfies compact containment on bounded horizons and its modulus `w'` is uniformly small in probability. Compact containment may be replaced by tightness at the times of a dense set (Ethier–Kurtz, Theorem 7.2).
- **Aldous's criterion**: if the increments of adapted random paths after bounded stopping times vanish in probability, and the values at a dense set of times are tight, then the laws are [tight](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Aldous.html#TauCeti.Cadlag.isTightMeasureSet_of_aldous). For a continuous limit, this condition together with convergence of the finite-dimensional laws is equivalent to convergence in law (Aldous, Corollary 1).
- **Lévy processes as laws on `D`**: every infinitely divisible law on `ℝ` is the time-one law of [exactly one law on `D([0,∞);ℝ)`](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/CadlagLaw.html#TauCeti.IsInfinitelyDivisible.existsUnique_levyLaw) under which the coordinate process is Lévy. Every Lévy process in law has a càdlàg modification (Sato, Theorem 11.5).
- **Continuous limits in law**: a limit in law [has almost surely continuous paths exactly when the jump functionals tend to zero](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Jump/Functional.html#MeasureTheory.TendstoInDistribution.ae_continuous_iff_tendstoInDistribution_jumpFunctional). At such limits, every Borel functional that is continuous for locally uniform convergence passes to the limit (Ethier–Kurtz, Theorem 10.2).

### Notable definitions and infrastructure

- **The Ethier–Kurtz J1 metric** [`Cadlag.j1EDist`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/J1EDist.html#TauCeti.Cadlag.j1EDist), whose convergence is characterised by [time changes with vanishing displacement](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Convergence.html#TauCeti.Cadlag.tendsto_iff_exists_orderIso). Every continuity statement in Layer 3 is proved through this characterisation.
- **The càdlàg modulus `w'`** [`cadlagModulus`](https://taucetiproject.org/docs/TauCeti/Topology/Order/Cadlag/Modulus.html#TauCeti.cadlagModulus) is upper semicontinuous and Borel. It is the quantity controlled by the compactness theorem, the tightness criterion and Aldous's condition.
- **The unit-interval space** [`CadlagUnit`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Unit/Basic.html#TauCeti.CadlagUnit) with its rescaled restrictions from the half-line. Laws on the half-line [converge exactly when their restrictions do](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Unit/WeakConvergence.html#TauCeti.Cadlag.tendsto_iff_tendsto_map_restrictUnit) (Billingsley, Theorem 16.7). This is how the `[0,1]` results of Layers 3 and 4 reach the half-line.

### Roadmap coverage

- **Layer 1 is done.**
- **Layer 3 is done.** It covers:
  - the `[0,1]` extrema and the Borel largest jump (3.1);
  - Borel and continuous [first-passage times](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/FirstPassage.html#TauCeti.Cadlag.continuousAt_firstPassage) (3.2);
  - the [composition with clocks](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Composition.html#TauCeti.Cadlag.continuousWithinAt_comp), with its measurability and its mapping theorem (3.3);
  - the [Vervaat transform](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Unit/Vervaat.html#TauCeti.CadlagUnit.continuousAt_vervaat), which is continuous at paths with a unique minimum time at which they are continuous, is Borel, and rotates the increments of step paths (3.4);
  - continuous limits (3.5).
- **Layer 2 is partial.**
  - Items 2.1–2.7 are done.
  - Item 2.9 has two pieces. One is the [J1 continuity of `x ↦ f ∘ x`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Map/Basic.html#Continuous.cadlagMap). The other is the transfer of convergence in law from tightness in a larger state space along inducing maps (the second part of Ethier–Kurtz, Corollary 9.3). Theorem 9.1 and the one-point compactification embedding are missing.
  - Items 2.8 and 2.10 are untouched.
- **Layer 4 is partial.**
  - Items 4.1 and 4.4 are done.
  - Item 4.3 has the tightness of the step paths, the convergence of their finite-dimensional laws, infinite divisibility and infinitesimality of the limit, and the existence of a Lévy process in law with a given time-one law. It lacks `tendstoInDistribution_stepPath_levy`.
  - Items 4.2, 4.5 and 4.6 are untouched.

## The frontier

- **Skorokhod's theorem for random walks (4.3)**: assemble [tightness](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/RandomWalk/Tight.html#MeasureTheory.TendstoInDistribution.isTightMeasureSet_map_stepPath) and [finite-dimensional convergence](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/RandomWalk.html#MeasureTheory.TendstoInDistribution.stepPath_eval_levy) through [convergence from tightness and finite-dimensional laws](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/FiniteDimensional.html#TauCeti.Cadlag.tendstoInDistribution_of_isTight), with 4.4 identifying the limit. Every input is in the tree.
- **Random walks in a domain of attraction (4.5)**: this reduces to 4.3 after centring. The supplier notion `IsInDomainOfAttraction` is available, so 4.3 is the only blocker.
- **Donsker's theorem in `D` (4.2)**: this has not started. Besides the step-path comparison of 4.1, the README's route needs StochasticCalculus §1.5's convergence of polygonal paths, which the tree search did not find.
- **Kurtz's criterion (2.8)**: this has not started. It is the remaining input of 2.9's Theorem 9.1, which in turn leads to the one-point compactification statements and to 2.10's martingale approximations.
- **The functional martingale CLT (4.6)**: this has not started. Aldous's criterion and the supplier's martingale difference arrays are both in the tree.
