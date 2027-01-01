<!--tauceti-status:v1 {"roadmap":"StableHeightProcess","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2 convergence in measure and rawHeight; explorationProcess and its a.s. properties; strong Markov (1.13); occupation law under N; §§1.6–1.9","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"965aa906394bdc8d9671cbabcd627ca71764c459b473de1333059d48cafb3823","roadmap":"StableHeightProcess","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: StableHeightProcess

This file documents the status of the StableHeightProcess roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 has its pathwise foundations and its first law. The occupation approximation, the exploration measure, the erasure and concatenation of measures, the reversal identity for the approximation, and the ancestral pair laws are all in place. None of the almost-sure statements about the stable process has been proved yet: the height at a fixed time, the exploration process, the continuous height. Layers 2–4 have not begun.

### Named results

- **Existence and uniqueness of the ancestral pair laws** — for `1 < α < 2` and `a ≥ 0`, the Poisson construction [`ancestralPairLaw`](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/HeightProcess/AncestralPairLaw.html#TauCeti.ancestralPairLaw) is the law `M_a` whose Laplace functional is `exp(−∫_0^a ancestralExponent α (f, g))`, and the Laplace functional [determines it](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/HeightProcess/AncestralPairLaw.html#TauCeti.IsAncestralPairLaw.unique). This is the existence half of §1.5 ([`exists_isAncestralPairLaw`](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/HeightProcess/AncestralPairLaw.html#TauCeti.exists_isAncestralPairLaw)).
- **Swap invariance of the ancestral pair law** — `M_a` is [unchanged by exchanging the two measures](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/HeightProcess/AncestralPairLaw.html#TauCeti.IsAncestralPairLaw.map_swap), because the ancestral exponent is symmetric. This is the symmetry that the time reversal of §4.2 rests on.
- **The reversal identity for the height approximation** — on a path with no downward jump at `t`, the height approximation at `t` [equals](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/HeightProcess/Reversal.html#TauCeti.heightApprox_eq_supApprox_reverseAt) the occupation approximation `supApprox` of the local time at the supremum for the path reversed at `t`. For a Lévy process in law it holds [almost surely](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/HeightProcess/Reversal.html#TauCeti.IsLevyProcessInLaw.ae_heightApprox_eq_supApprox_reverseAt), and the two approximations are [identically distributed](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/HeightProcess/Reversal.html#TauCeti.IsLevyProcessInLaw.identDistrib_heightApprox_supApprox).
- **The erasure rule** — erasing mass `m ≤ ν(ℝ)` from a concatenation [takes it from the upper measure](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/HeightProcess/Erasure.html#MeasureTheory.Measure.killTop_concatMeasure_of_le): `k_m [μ, ν] = [μ, k_m ν]`. Together with its companion for `m ≥ ν(ℝ)` and the [associativity of concatenation](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/HeightProcess/Erasure.html#MeasureTheory.Measure.concatMeasure_assoc), this is the measure algebra that the Markov identity (1.13) is stated in.

### Notable definitions and infrastructure

- **The occupation approximation** [`heightApprox`](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/HeightProcess/Approximation.html#TauCeti.heightApprox) is defined on every càdlàg path. It reads only the path before `t`, it is Borel, and it scales exactly under affine rescalings of the path. It is the approximating sequence for the height at a fixed time.
- **The exploration measure** [`exploration`](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/HeightProcess/Exploration.html#TauCeti.exploration) is built over the [ancestral times](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/HeightProcess/Exploration.html#TauCeti.Cadlag.ancestorSet) of a path and comes with its [top](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/HeightProcess/Exploration.html#MeasureTheory.Measure.topHeight). The ancestral times are countable upward jump times, and the measure is local in time. Its total mass is [at most](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/HeightProcess/Exploration.html#TauCeti.exploration_apply_univ_le) `x_t − inf_{[0,t]} x`. These are the pathwise definitions of §1.3, ready to be evaluated at the raw heights once those exist.
- **Erasure and concatenation** [`killTop`](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/HeightProcess/Erasure.html#MeasureTheory.Measure.killTop) and [`concatMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/HeightProcess/Erasure.html#MeasureTheory.Measure.concatMeasure) are the operations `k_a` and `[μ, ν]` of §1.4. They come with the distribution function of the erasure, additivity of successive erasures, and the top of a concatenation.

### Roadmap coverage

Layer 1 is partial:

- **Done.** §1.1 is done, except that the scaling is stated for a general affine rescaling rather than as `heightApprox_scale` against the stable `scale α c`. In §1.3, the definitions and their pathwise properties have landed. §1.4 has its definitions and the erasure rules. §1.5 has the ancestral pair laws.
- **Partly done.** §1.2 has the pathwise reversal identity, but not the convergence in measure or `rawHeight`.
- **Not begun.** The tree index has nothing for `ae_explorationProcess`, `explorationProcess_strongMarkov`, `lintegral_explorationProcess`, `IsHeightProcess`, or any statement of §§1.6–1.9.

Layers 2, 3 and 4 are untouched. The index has no `IsExcursionHeight`, `IsLevelLocalTime`, Ray–Knight statement, `dualExploration` or `killedHeight`.

## The frontier

- **The height at a fixed time (§1.2)** — `tendstoInMeasure_heightApprox` and `rawHeight`. The reversal identity that reduces them to the supremum local time has landed, along with [`supApprox`](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/SupremumLocalTime/Approximation.html#TauCeti.supApprox) itself. What is missing is StableSupremumLadder §3.2's `IsSupLocalTime` and `IsGoodSequence`, neither of which is in the tree.
- **The exploration process (§1.3)** — `explorationProcess` and `ae_explorationProcess` (the mass is `X_t − I_t`, the heights are finite, the support is `[0, H(ρ_t)]`). The pathwise measure is ready. This waits on §1.2 and on StableSupremumLadder's ladder and excursion results.
- **The Markov property of the exploration (§1.4)** — `explorationProcess_strongMarkov` and the càdlàg property in variation. The erasure and concatenation algebra is done. The identity needs §1.3 and the restart of SpectrallyPositiveLevyProcesses §3.2.
- **The occupation law under `N` (§1.5)** — `lintegral_explorationProcess`, `N(∫_0^ζ Φ(ρ_t) dt) = ∫_0^∞ da ∫ Φ dM_a`. The right-hand side now exists. The left-hand side needs §1.3 and StableSupremumLadder §4.3's `lintegral_reverseAt_excursion`, which is not in the tree.
- **Scaling against the stable rescaling** — restating §1.1's general scaling as `heightApprox_scale`. The tree now has a self-similar path scaling, [`Cadlag.scale`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Scaling.html#TauCeti.Cadlag.scale). It is unclear from the supplied material whether that is the `scale α c` that SpectrallyPositiveLevyProcesses §5.1 names.
