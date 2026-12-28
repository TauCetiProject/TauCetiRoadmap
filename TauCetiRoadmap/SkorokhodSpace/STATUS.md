<!--tauceti-status:v1 {"roadmap":"SkorokhodSpace","to_sha":"017645e1e702a05c75900a92601120c608b8fde3","ts":"2026-12-26T21:52:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"vector-valued form of Ethier–Kurtz Theorem 9.4 (2.10): tightness of (f_1, …, f_k) ∘ X in D([0,∞);ℝ^k) and ℝ^∞","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"assembled tendstoInDistribution_stepPath_levy (4.3); domain-of-attraction limit (4.5); assembled tendstoInDistribution_stepPath_martingale (4.6)","state":"partial"}],"readme_sha":"40f28af4598ce5ed239cc30429b15cca06a22b5aeb5758872158db5f5cda31cc","roadmap":"SkorokhodSpace","to_sha":"017645e1e702a05c75900a92601120c608b8fde3"}-->
# Status: SkorokhodSpace

This file documents the status of the SkorokhodSpace roadmap up until `017645e` (2026-12-26T21:52:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 3 are done. Layer 2 is done except for the vector-valued form of the martingale-approximation theorem. In Layer 4, Donsker's theorem in `D` and the Lévy laws on `D` are proved. Skorokhod's random-walk theorem and the functional martingale CLT have all their ingredients but neither is assembled, and the domain-of-attraction limit has not begun.

### Named results

- **Donsker's theorem in `D`**: a random walk has independent identically distributed square-integrable steps, centred at their mean. Its rescaled step paths [converge in law](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Donsker.html#ProbabilityTheory.iIndepFun.tendstoInDistribution_stepPath_brownian) to `σB` in `D([0,∞);ℝ)`. The Erdős–Kac theorem for the maximum and the convergence of first-passage times follow from it.
- **Polishness of the Skorokhod space**: for a Polish state space, the half-line J1 space is [Polish](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Complete.html#TauCeti.Cadlag.polishSpace) (Ethier–Kurtz, Theorem 5.6).
- **Aldous's criterion**: take adapted random paths whose increments after bounded stopping times vanish in probability and whose values at a dense set of times are tight. Their laws are [tight](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Aldous.html#TauCeti.Cadlag.isTightMeasureSet_of_aldous). For a continuous limit, this condition together with finite-dimensional convergence [is equivalent to convergence in law](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Aldous.html#TauCeti.Cadlag.tendstoInDistribution_iff_aldous).
- **Kurtz's criterion**: conditional bounds on the product of a forward and a backward increment [give tightness](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Kurtz.html#TauCeti.Cadlag.isTightMeasureSet_of_kurtz). The one-sided form and the converse for tight laws are proved too (Ethier–Kurtz, Theorem 8.6).
- **Lévy processes as laws on `D`**: every infinitely divisible law on `ℝ` is the time-one law of [exactly one law on `D([0,∞);ℝ)`](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/CadlagLaw.html#TauCeti.IsInfinitelyDivisible.existsUnique_levyLaw) under which the coordinate process is Lévy (Sato, Theorem 11.5, for the càdlàg modification).

### Notable definitions and infrastructure

- **The Ethier–Kurtz J1 metric** [`Cadlag.j1EDist`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/J1EDist.html#TauCeti.Cadlag.j1EDist). Its convergence is characterised by time changes, and every continuity statement of Layer 3 goes through that characterisation.
- **The càdlàg modulus `w'`** [`cadlagModulus`](https://taucetiproject.org/docs/TauCeti/Topology/Order/Cadlag/Modulus.html#TauCeti.cadlagModulus) is the quantity that the compactness theorem, the [tightness criterion](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Tight.html#TauCeti.Cadlag.isTightMeasureSet_iff) and the criteria of Aldous and Kurtz all control.
- **Martingale approximability** [`IsMartingaleApproximable`](https://taucetiproject.org/docs/TauCeti/Probability/Process/MartingaleApproximation.html#TauCeti.IsMartingaleApproximable): a family of real processes is uniformly close to processes `Y` such that `Y − ∫Z` is a martingale, with drifts `Z` bounded in `L^p`, `p > 1`. Through Kurtz's criterion, it is the hypothesis that gives [tightness of `f ∘ X`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/MartingaleApproximation.html#TauCeti.Cadlag.isTightMeasureSet_map_of_isMartingaleApproximable).

### Roadmap coverage

- **Layers 1 and 3 are done.**
- **Layer 2 is done except for one part of 2.10.**
  - Items 2.1–2.8 are done.
  - Item 2.9 is done:
    - [tightness through test functions](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Map/Tight.html#TauCeti.Cadlag.isTightMeasureSet_iff_map) (Theorem 9.1);
    - embeddings of path spaces along embeddings of state spaces, which are measurable embeddings for Polish `E`;
    - both parts of Corollary 9.3 in the [one-point compactification](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Map/OnePoint.html#Dense.cadlag_tendstoInDistribution_of_isTight_map).
  - Item 2.10 has Theorem 9.4 only for a single real `f`. Tightness of `(f₁, …, f_k) ∘ X` in `D([0,∞);ℝ^k)`, and in `ℝ^∞`, is missing.
- **Layer 4 is partial.**
  - Items 4.1, 4.2 and 4.4 are done.
  - Item 4.3 has the tightness of the step paths, the convergence of their finite-dimensional laws and the Lévy limit. It lacks the assembled `tendstoInDistribution_stepPath_levy`.
  - Item 4.6 has the [finite-dimensional convergence](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/MartingaleArray.html#TauCeti.Cadlag.tendstoInDistribution_stepPath_eval_of_sum_sq) and Aldous's condition for martingale difference arrays. It lacks `tendstoInDistribution_stepPath_martingale`.
  - Item 4.5 is untouched.
  - Of the examples, the first-passage and running-maximum limits are done.

## The frontier

- **Skorokhod's theorem for random walks (4.3)**: combine [tightness](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/RandomWalk/Tight.html#MeasureTheory.TendstoInDistribution.isTightMeasureSet_map_stepPath) and [finite-dimensional convergence](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/RandomWalk.html#MeasureTheory.TendstoInDistribution.stepPath_eval_levy) through [convergence from tightness and finite-dimensional laws](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/FiniteDimensional.html#TauCeti.Cadlag.tendstoInDistribution_of_isTight). Every input is in the tree.
- **The functional martingale CLT (4.6)**: Aldous's condition and finite-dimensional convergence for the step paths are both proved. The limit `σB` is continuous, so the Aldous equivalence should close the argument.
- **Random walks in a domain of attraction (4.5)**: this reduces to 4.3 after centring, and 4.3 is its only blocker.
- **Vector-valued martingale approximations (2.10)**: extend Theorem 9.4 from `f ∘ X` to `(f₁, …, f_k) ∘ X`, by summing the one-sided Kurtz bounds. The case `k = ∞` follows from tightness of the finite projections.
- **The stable-domain example of Layer 4**: the largest centred step of a walk in a stable domain of attraction converges to the largest jump of the stable process. This waits on 4.5.
