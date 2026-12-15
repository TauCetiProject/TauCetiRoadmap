<!--tauceti-status:v1 {"roadmap":"InfiniteVolumeGibbsPointProcesses","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1","ts":"2026-12-10T22:04:01Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"localConfig, cube and lawIntensity, the topology of local convergence, cube entropies and compactness of their bounded sets, specific entropy","state":"untouched"},{"id":"Layer 2","remaining":"ergodic theorems for counts over cubes and convex windows, the ergodic limit, Palm sums","state":"untouched"},{"id":"Layer 3","remaining":"infLocalEnergy and locality of the DLR weight (3.1); IsInfiniteGibbs, existence, the GNZ equation, hard-core intensity, J-function (3.2-3.5)","state":"partial"},{"id":"Layer 4","remaining":"percolation zero-one law and threshold scaling, bounds on the critical intensity","state":"untouched"},{"id":"Layer 5","remaining":"Poisson domination, uniqueness by disagreement percolation, Widom-Rowlinson phase transition","state":"untouched"},{"id":"Layer 6","remaining":"Takacs-Fiksel contrast and its ergodic limit, consistency of both estimators","state":"untouched"}],"readme_sha":"c17fd481353159ab7a988b55e073c77a7010c1f821281305541316b50e79465c","roadmap":"InfiniteVolumeGibbsPointProcesses","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1"}-->
# Status: InfiniteVolumeGibbsPointProcesses

This file documents the status of the InfiniteVolumeGibbsPointProcesses roadmap up until `fd6b18a` (2026-12-10T22:04:01Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the opening of Layer 3 has started. The finite-configuration vocabulary of §3.1 (local energy, Boltzmann factor, finite range and translation invariance) is in place, but none of the roadmap's headline theorems has landed. Layers 1, 2, 4, 5 and 6 have not begun.

### Notable definitions and infrastructure

- **Local energy** — [`localEnergy`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Gibbs/LocalEnergy.html#TauCeti.Probability.localEnergy) is the cost `H(x ∪ {ξ}) − H(x)` of adding a point, in `(−∞, ∞]` with `∞ − ∞ = 0`. It is the quantity that the DLR weight, the GNZ equation, the intensity bounds and the estimators of Layer 6 are all phrased in. Its value for pair interactions [is already computed](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Gibbs/LocalEnergy.html#TauCeti.Probability.localEnergy_sum_offDiag).
- **Boltzmann factor** — [`boltzmann`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Gibbs/LocalEnergy.html#TauCeti.Probability.boltzmann) is `e^{−βe}` with the convention that `β = 0` gives `1` even at infinite energy, which keeps the Poisson process Gibbs at `β = 0`. It is linked to the finite-volume theory by the identity that the Papangelou intensity of the Gibbs weight [is the Boltzmann factor of the local energy](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Gibbs/LocalEnergy.html#TauCeti.Probability.papangelou_boltzmann).
- **Finite range** — [`IsFiniteRange`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Gibbs/LocalEnergy.html#TauCeti.Probability.IsFiniteRange) says the local energy at a configuration of finite energy sees only the points within distance `R`. Because it is imposed only at configurations of finite energy, hard cores qualify. This is the hypothesis that will make the DLR weight local and cluster points Gibbs. Pair interactions supported in `[0, R]` [satisfy it](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Gibbs/LocalEnergy.html#TauCeti.Probability.isFiniteRange_sum_offDiag). Its companion, [translation invariance](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Gibbs/LocalEnergy.html#TauCeti.Probability.IsTranslationInvariant), has also landed.

### Roadmap coverage

Layer 3 is partial and confined to §3.1. Its finite-configuration definitions are done, but two items are not there: `infLocalEnergy`, the local energy of a point in an infinite configuration, and the theorem `dlrWeight_filter_cthickening` that the DLR weight is local. Sections 3.2–3.5 have not been started: infinite-volume Gibbs measures, existence, the GNZ equation with the hard-core intensity, and the `J`-function. Nothing has landed for Layer 1 (configurations in a window, local convergence, specific entropy), Layer 2 (ergodic theorems), Layer 4 (Boolean percolation), Layer 5 (uniqueness and Widom–Rowlinson) or Layer 6 (Takacs–Fiksel and pseudolikelihood).

## The frontier

- **The rest of §3.1** — define `infLocalEnergy`, which reads the atoms of a measure in the closed ball of radius `R`, and prove that the DLR weight depends on the outer configuration only through the closed `R`-thickening of the window. The second needs FiniteGibbsPointProcesses' `dlrWeight`, and `infLocalEnergy` needs `localConfig` from Layer 1.
- **Layer 1 vocabulary** — `localConfig`, `cube`, `lawIntensity` and the measurability of `γ ↦ localConfig γ Δ`. After them come the topology of local convergence and the cube entropies, whose compactness theorem drives existence in §3.3.
- **Ergodic theorem for counts** — Layer 2 depends only on suppliers. It needs the pointwise ergodic theorem for tempered Følner averages from GeometryOfNumbersAndQuadraticArithmetic §4.2, together with a proof that translation acts jointly continuously for the vague topology.
- **Boolean percolation zero-one law** — Layer 4 is also independent of this roadmap's earlier layers. It rests on SpatialPointProcessFoundations and on Peierls's argument from BernoulliPercolation.
- **Infinite-volume Gibbs measures** — `IsInfiniteGibbs` and the simplicity theorem of §3.2 come once §3.1 and `localConfig` are in place.
