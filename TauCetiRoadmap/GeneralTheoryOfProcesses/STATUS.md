<!--tauceti-status:v1 {"roadmap":"GeneralTheoryOfProcesses","to_sha":"a95df791fb4503b05fe4d06415952ec2dc2634cf","ts":"2026-12-25T13:38:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"denseSet, meshes and Finset.ceil (§0.1), jumps with the predecessor convention (§0.2), remaining general-index restatements (§0.4)","state":"partial"},{"id":"Layer 1","remaining":"left-limit process, measurable and predictable section theorems, foretellability, accessible times, exhaustion of jumps","state":"partial"},{"id":"Layer 2","remaining":"unconditional càdlàg modifications (§2.4 targets 7–8), IsLocalMartingale, remaining class D supremum criteria (§2.7 targets 4–8)","state":"partial"},{"id":"Layer 3","remaining":"the Doob–Meyer theorem for class D, uniqueness (§3.3 targets 4–5), class DL and local submartingale versions (§3.4)","state":"partial"},{"id":"Layer 4","remaining":"finite-variation classes, pathwise Stieltjes integral at general index, projections, compensators, local martingale decomposition","state":"partial"}],"readme_sha":"dec6e6e8ba36bf2323368a592e3e29d9466cedd32b08f50bc5c66a9270c9ca5a","roadmap":"GeneralTheoryOfProcesses","to_sha":"a95df791fb4503b05fe4d06415952ec2dc2634cf"}-->
# Status: GeneralTheoryOfProcesses

This file documents the status of the GeneralTheoryOfProcesses roadmap up until `a95df79` (2026-12-25T13:38:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer has begun; none is finished. Layer 1 now has predictable times, the strict past and the optional section theorem, but not the measurable or predictable section theorems. Layer 2 has càdlàg modifications of martingales, still assuming one-sided limits along a countable set. Layer 3 has the limit of discrete compensators on a countable set of times, but neither the Doob–Meyer decomposition nor its uniqueness. Layer 4 has its variation process but not its classes or projections.

### Named results

- **The optional section theorem**: for a finite measure, an optional set `A` and `ε > 0`, some stopping time has its graph in `A` and is finite on the projection of `A` up to measure `ε`. So optional processes agreeing at every stopping time are indistinguishable ([`exists_isStoppingTime_section`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SectionTheorem/Optional.html#MeasureTheory.Measure.exists_isStoppingTime_section)).
- **Choquet's capacitability theorem**: for a paving containing ∅ and closed under binary unions and intersections, every analytic set is capacitable for every capacity ([`IsPavingAnalytic.isCapacitable`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Capacity/Basic.html#TauCeti.IsPavingAnalytic.isCapacitable)).
- **Càdlàg modification of a martingale**: under the usual conditions, a Banach-valued martingale whose paths almost surely have one-sided limits along a countable dense set has a càdlàg modification that is again a martingale ([`Martingale.exists_isCadlag_ae_eq`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/RightLimit.html#MeasureTheory.Martingale.exists_isCadlag_ae_eq)).
- **Optional sampling at the general index**: for a strongly progressive martingale with almost surely right-continuous paths, a bounded stopping time τ and any stopping time σ, `M_{τ∧σ} = E[M_τ | 𝓕_σ]` ([`stoppedValue_min_ae_eq_condExp'`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/ContinuousStopping.html#MeasureTheory.Martingale.stoppedValue_min_ae_eq_condExp')).
- **The Komlós lemma in `L¹`**, after Beiglböck–Schachermayer–Veliyev: a uniformly integrable Hilbert-valued sequence has forward convex combinations converging in `L¹` ([`komlos_L1`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Komlos.html#MeasureTheory.UniformIntegrable.komlos_L1)).

### Notable definitions and infrastructure

- **Predictable times and the strict past** ([`IsPredictableTime`](https://taucetiproject.org/docs/TauCeti/Probability/Process/Predictable/Time.html#MeasureTheory.IsPredictableTime), [`leftMeasurableSpace`](https://taucetiproject.org/docs/TauCeti/Probability/Process/Predictable/StrictPast.html#MeasureTheory.Filtration.leftMeasurableSpace)): `[[τ, ∞[[` predictable, at the general index, replacing the announcing-sequence definition on ℝ≥0. The predictable section theorem and the exhaustion of jumps build on them.
- **The Doléans measure** ([`doleansMeasureOfMono`](https://taucetiproject.org/docs/TauCeti/Probability/Process/Stieltjes/Doleans.html#MeasureTheory.Measure.doleansMeasureOfMono)): the measure `C ↦ E[∫ 1_C dA]` of an increasing process. Adding a martingale does not change it on predictable sets, which is where the uniqueness argument starts.

### Roadmap coverage

All five layers are partial.
- **Layer 0** has its scalar and vector Stieltjes measures (§0.3). Not found: `denseSet`, the meshes and `Finset.ceil` of §0.1, the jump function with the predecessor convention (§0.2), and the rest of §0.4.
- **Layer 1** has §1.1, §1.3 (all targets), §1.4 and §1.12, and §1.6 except the Polish-space comparison. §1.7 has hitting times but no measurable section theorem. §1.8 has the abstract and optional section theorems with their consequences, but not the predictable ones. §1.11 has the exhaustion of thin sets. Not found: §1.2's left-limit process, most of §1.5, foretellability (§1.9), accessible times (§1.10) and the exhaustion of jumps.
- **Layer 2** has §§2.1–2.3, localization, and martingale stability under stopping. §2.4 has the [quasimartingale predicate](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/Quasimartingale/Basic.html#TauCeti.IsQuasimartingale), regularity along countable sets and the martingale modification above, with its one-sided-limit hypothesis. There is no unconditional Banach version (target 8) and no real quasimartingale or submartingale version (target 7). §2.7 has targets 1 and 3, part of target 2, and the integrable-supremum direction of target 4. Not found: an `IsLocalMartingale` predicate (local martingales are `Locally Martingale`), the converse criteria and the local-submartingale and bounded-jump criteria.
- **Layer 3** has §3.1, §3.2 targets 1–2 in grid form plus the countable-set limit, and §3.3 targets 1–3. Doob–Meyer, uniqueness and §3.4 are not established.
- **Layer 4** has the variation process (§4.2), most of §4.5 target 3, and vector-measure lemmas for §4.3 and §4.7. The finite-variation classes, the pathwise Stieltjes integral, projections and compensators are absent.

## The frontier

- **Doob–Meyer for class D (§3.2 target 3)**: the [limit of discrete compensators](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/DoobMeyer/Grid/Limit.html#TauCeti.IsClassDL.exists_stdSimplex_ae_tendsto_predictablePart) gives the decomposition on a countable set of times, and decompositions are [local in time](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/DoobMeyer/RestrictIcc.html#TauCeti.exists_doob_meyer_iff_forall_restrictIcc). What remains is to extend the increasing part to a càdlàg, predictable process at all times.
- **Càdlàg modifications (§2.4 targets 7–8)**: prove that Banach-valued martingale paths almost surely have one-sided limits along countable sets. Totally bounded sampled paths and a weak maximal inequality are in place. Real quasimartingale and submartingale versions are also needed.
- **The predictable section theorem (§1.8 targets 5–7)**: the abstract theorem and predictable times are in place. What remains is to show that predictable times form a section class whose intervals generate the predictable σ-algebra.
- **Uniqueness in Doob–Meyer (§3.3 targets 4–5)**: Doléans measures agree on predictable sets, and restricting filtrations and predictable processes to `[⊥, b]` now works. The indistinguishability argument remains.
- **The measurable section theorem and jumps (§1.7, §0.2, §1.10–1.11)**: null-measurable débuts of analytic sets, the jump function, accessible and totally inaccessible times, and the exhaustion of jumps.
