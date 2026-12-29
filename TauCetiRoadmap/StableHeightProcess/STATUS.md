<!--tauceti-status:v1 {"roadmap":"StableHeightProcess","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§§1.2–1.9: the height at a fixed time, the exploration process and its Markov property, the continuous height, scaling, Hölder regularity, zero set","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"965aa906394bdc8d9671cbabcd627ca71764c459b473de1333059d48cafb3823","roadmap":"StableHeightProcess","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: StableHeightProcess

This file documents the status of the StableHeightProcess roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the pathwise starting point exists: the occupation approximation of the height and its elementary properties (§1.1). Every probabilistic statement is still to come. That covers the height at a fixed time, the exploration process, the continuous height, the excursion height, the level local times with the Ray–Knight theorem, and the ancestral line. Layers 2–4 have not begun.

### Notable definitions and infrastructure

- **The occupation approximation**: [`heightApprox`](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/HeightProcess/Approximation.html#TauCeti.heightApprox) is `ε⁻¹ Leb{s ≤ t | x(s) < inf_{[s,t]} x + ε}`, defined on every càdlàg path. It reads only the path before `t` and is Borel in the path, so it is ready to serve as the approximating sequence for the height at a fixed time.
- **Exact scaling of the approximation**: [`heightApprox_mul_of_forall_apply_eq`](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/HeightProcess/Approximation.html#TauCeti.heightApprox_mul_of_forall_apply_eq) says that if `y(r) = a x(r/c)` with `a > 0`, then `heightApprox ε y (ct) = (c/a) heightApprox (ε/a) x t`. With `a = c^{1/α}` this is the README's self-similarity identity with exponent `1 − 1/α`, and it will drive the scaling statements of §§1.7 and 2.3.
- **The path infimum over an interval**: [`pathInf`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/PathInf.html#TauCeti.Cadlag.pathInf) has monotonicity in both endpoints, locality under stopping, and [joint measurability](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/PathInf.html#TauCeti.Cadlag.measurable_pathInf₂) in the path and the starting time. The exploration measure of §1.3 is built from this infimum.

### Roadmap coverage

Layer 1 is partial. §1.1 is done except that the scaling is stated for a general affine rescaling of the path, not as `heightApprox_scale` against the stable rescaling `scale α c`. The tree index holds nothing for §§1.2–1.9: no `rawHeight`, `explorationProcess`, `topHeight`, `IsHeightProcess`, Hölder regularity or zero-set statement. Layers 2, 3 and 4 are untouched. The index has no `IsExcursionHeight`, `IsLevelLocalTime`, `csbpExponent`, Ray–Knight statement, `dualExploration` or `IsAncestralPairLaw`.

## The frontier

- **The height at a fixed time (§1.2)**: convergence in measure of `heightApprox ε · t` to the reversed local time at the supremum, and `rawHeight` along a good sequence. This is blocked on StableSupremumLadder §3.2 (`supApprox`, `IsSupLocalTime`, `IsGoodSequence`), none of which is in the tree. The time reversal [`reverseAt`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Reversal.html#TauCeti.Cadlag.reverseAt) is already available.
- **The scaling identity against the stable rescaling**: restating the general scaling as `heightApprox_scale` needs SpectrallyPositiveLevyProcesses §5.1's `scale α c`. That rescaling has not landed, but once it does this should be a one-line consequence.
- **The exploration process (§1.3)**: `ancestorSet`, `exploration` and `topHeight` are pathwise definitions that `pathInf` already supports, so they could be set up before the supplier lands. `ae_explorationProcess` needs the stable law (`IsStableSpectrallyPositive`) and the ladder results of StableSupremumLadder, which the tree does not yet hold.
- **The continuous height and its regularity (§§1.6–1.9)**: this waits on §§1.2–1.5. The continuous-modification theorem it will use is already in the tree, as [`IsKolmogorovProcess.exists_continuous_modification`](https://taucetiproject.org/docs/TauCeti/Probability/Process/Kolmogorov/Chentsov.html#ProbabilityTheory.IsKolmogorovProcess.exists_continuous_modification).
