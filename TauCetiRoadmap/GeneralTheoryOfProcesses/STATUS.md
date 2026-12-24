<!--tauceti-status:v1 {"roadmap":"GeneralTheoryOfProcesses","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31","ts":"2026-12-23T15:06:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"denseSet and meshes with Finset.ceil API, jumps with predecessor convention, vector-valued Stieltjes measure, general-index restatements","state":"partial"},{"id":"Layer 1","remaining":"strict past, predictable and accessible times, capacities, section theorems, jump exhaustion, left-limit process","state":"partial"},{"id":"Layer 2","remaining":"IsLocalMartingale predicate, quasimartingales and càdlàg modifications, class D stability and supremum criteria","state":"partial"},{"id":"Layer 3","remaining":"the Doob–Meyer theorem for class D, uniqueness and Doléans measure, class DL and local submartingale versions","state":"partial"},{"id":"Layer 4","remaining":"pathwise Stieltjes integral at general index, finite variation, projections, compensators, local martingale decomposition","state":"partial"}],"readme_sha":"dec6e6e8ba36bf2323368a592e3e29d9466cedd32b08f50bc5c66a9270c9ca5a","roadmap":"GeneralTheoryOfProcesses","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31"}-->
# Status: GeneralTheoryOfProcesses

This file documents the status of the GeneralTheoryOfProcesses roadmap up until `ab545a0` (2026-12-23T15:06:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer has begun, and none is finished. The core of Layer 2's martingale theory holds at the general index: optional sampling, closed martingales and Doob's inequalities over all times. Layer 3 has the Komlós lemmas and the grid compensators that feed Doob–Meyer, but not the decomposition itself. Layer 0 has Stieltjes measures with atoms at the gaps, but not its time-set machinery or its jumps. Layer 4 has only two of its random-vector-measure inputs.

### Named results

- **Optional sampling at the general index** — for a strongly progressive martingale with almost surely right-continuous paths, a bounded stopping time τ and any stopping time σ, `M_{τ∧σ} = E[M_τ | 𝓕_σ]`. Stopping such a martingale at any stopping time gives a martingale ([`stoppedValue_min_ae_eq_condExp'`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/ContinuousStopping.html#MeasureTheory.Martingale.stoppedValue_min_ae_eq_condExp'), [`Martingale.stoppedProcess`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/ContinuousStopping.html#MeasureTheory.Martingale.stoppedProcess)).
- **Closure of uniformly integrable martingales** — in a space with the Radon–Nikodým property, a uniformly integrable martingale is `E[Z | 𝓕_i]` for one integrable `Z`. With right-continuous paths it converges to its terminal value almost surely and in `Lᵖ` ([`exists_ae_eq_condExp_of_uniformIntegrable`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/Convergence/UniformIntegrable.html#MeasureTheory.Martingale.exists_ae_eq_condExp_of_uniformIntegrable), [`ae_tendsto_limitProcess`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/Convergence/UniformIntegrable.html#MeasureTheory.Martingale.ae_tendsto_limitProcess)).
- **Doob's `Lᵖ` inequality over all times** — for right-continuous Banach-valued martingales on a second-countable time set, the supremum taken over all times rather than a countable set ([`eLpNorm_iSup_eNorm_le_iSup`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/MaximalInequality/Lp.html#MeasureTheory.Martingale.eLpNorm_iSup_eNorm_le_iSup)).
- **The Komlós lemma in `L¹`** — the Beiglböck–Schachermayer–Veliyev lemma: a uniformly integrable sequence with values in a Hilbert space has forward convex combinations converging in `L¹`. The diagonal Hilbert-space form and the truncated `L²` form are proved too ([`komlos_L1`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Komlos.html#MeasureTheory.UniformIntegrable.komlos_L1), [`komlos_convex_weights_diagonal`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Komlos.html#TauCeti.komlos_convex_weights_diagonal)).
- **Localization through indicator-stopping** — a process has a property locally exactly when every stage `1_{τ_n > ⊥} X^τ_n` of some localizing sequence has it ([`locally_iff_stopIndicator`](https://taucetiproject.org/docs/TauCeti/Probability/Process/StopIndicator.html#ProbabilityTheory.locally_iff_stopIndicator)).

### Notable definitions and infrastructure

- **Stieltjes measures without density** ([`StieltjesFunction.toMeasure`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Stieltjes/Gaps.html#StieltjesFunction.toMeasure), [`stieltjesMeasureOfMono`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Stieltjes/Gaps.html#TauCeti.stieltjesMeasureOfMono)). They charge `f b − f a` at a gap `a ⋖ b` and agree with Mathlib's measure on dense indices. This lets the later Doléans and Stieltjes-integral measures exist on ℕ and on finite chains.
- **The Doob compensator along a grid** ([`gridPredictablePart`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/DoobMeyer/Grid.html#TauCeti.gridPredictablePart)). It extends the discrete compensator to a predictable step process on the whole time set. For class DL its values at stopping times are uniformly integrable, which is the compactness input to Doob–Meyer.
- **Simple processes and the elementary integral** ([`SimpleProcess`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SimpleProcess/Basic.html#TauCeti.SimpleProcess)). They now have a disjoint normal form and an associative integral, which the stochastic integral downstream will start from.

### Roadmap coverage

All five layers are partial.
- **Layer 0** has its Stieltjes measures, §0.3 targets 1–3. It also has, in substance, the rounding of stopping times up to finite sets and the decreasing finite-range approximation of §0.1. The following were not found in the tree: `denseSet` and the meshes, the `Finset.ceil` and `Approximable` API, jumps with the predecessor convention (§0.2), the vector-valued Stieltjes measure, and the restatements at the general index.
- **Layer 1** is unchanged in substance. §1.1, §1.4 and §1.12 are in place, and §1.2 lacks the left-limit process. Still not found: the strict past, predictable times defined through `[[τ, ∞[[` (only an announcing-sequence notion exists), capacities, the section theorems, accessible times and the exhaustion of jumps.
- **Layer 2** has optional sampling and Doob's inequalities from §2.1, closed martingales from §2.2–2.3, the localization of §2.5, and the class DL criterion for right-continuous martingales. Still absent: an `IsLocalMartingale` predicate, quasimartingales and càdlàg modifications (§2.4), and the class D stability and supremum criteria.
- **Layer 3** has §3.1 complete and §3.2 targets 1–2 in grid form. The Doob–Meyer theorem, uniqueness and the Doléans measure, and the class DL version are not established.
- **Layer 4** has only the random-vector-measure lemmas of §4.3 target 3 and §4.7 target 1.

## The frontier

- **Doob–Meyer for class D (§3.2 target 3)**: the Komlós lemma and the uniformly integrable grid compensators are in place. What remains is the limit argument along the meshes. It needs the §0.1 meshes and a càdlàg modification (§2.4).
- **Layer 0 time sets (§0.1–0.2)**: `denseSet`, `mesh` and `Finset.ceil` with its approximation sequences, which is largely packaging now that the rounding of stopping times exists. Jumps with the predecessor convention are also still needed.
- **Càdlàg modifications and quasimartingales (§2.4)**: step 4 of the Doob–Meyer route needs them.
- **Local martingales as a predicate (§2.6)**: `IsLocalMartingale` with its vector-space structure and local square integrability. The stability results it builds on are in place.
- **Predictable times and the strict past (§1.3, §1.5)**: define `𝓕_{τ−}` and predictable times through `[[τ, ∞[[`. They are prerequisites for the section theorems and for Layer 4's projections.
