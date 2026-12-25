<!--tauceti-status:v1 {"roadmap":"GeneralTheoryOfProcesses","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"denseSet, meshes and Finset.ceil (§0.1), jumps with the predecessor convention (§0.2), remaining general-index restatements (§0.4)","state":"partial"},{"id":"Layer 1","remaining":"strict past and predictable times, left-limit process, measurable section and section theorems, accessible times, exhaustion of jumps","state":"partial"},{"id":"Layer 2","remaining":"IsQuasimartingale and càdlàg modifications (§2.4 targets 4–8), IsLocalMartingale, class D stability and supremum criteria","state":"partial"},{"id":"Layer 3","remaining":"the Doob–Meyer theorem for class D, uniqueness (§3.3 targets 4–5), class DL and local submartingale versions","state":"partial"},{"id":"Layer 4","remaining":"finite-variation classes, pathwise Stieltjes integral at general index, projections, compensators, local martingale decomposition","state":"partial"}],"readme_sha":"dec6e6e8ba36bf2323368a592e3e29d9466cedd32b08f50bc5c66a9270c9ca5a","roadmap":"GeneralTheoryOfProcesses","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: GeneralTheoryOfProcesses

This file documents the status of the GeneralTheoryOfProcesses roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All layers have begun; none is finished. Layer 1 now has Choquet's theorem and the hitting-time theorem, but not the section theorems. Layer 2's core martingale theory holds at the general index. Layer 3 has the Komlós lemmas, the grid compensators and the Doléans measure, but neither the Doob–Meyer decomposition nor its uniqueness. Layer 4 has the variation process and single jumps, not its classes or projections.

### Named results

- **Choquet's capacitability theorem**: for a paving that contains ∅ and is closed under binary unions and intersections, every analytic set is capacitable for every capacity. Analytic sets for the measurable sets are then universally measurable ([`IsPavingAnalytic.isCapacitable`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Capacity/Basic.html#TauCeti.IsPavingAnalytic.isCapacitable), [`IsPavingAnalytic.nullMeasurableSet`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Capacity/Measure.html#TauCeti.IsPavingAnalytic.nullMeasurableSet)).
- **Hitting times are stopping times**: under the usual conditions for an s-finite measure, the first entrance of a strongly progressive process into a measurable set is a stopping time ([`isStoppingTime_hittingAfter`](https://taucetiproject.org/docs/TauCeti/Probability/Process/HittingTime/Progressive.html#MeasureTheory.IsStronglyProgressive.isStoppingTime_hittingAfter)).
- **Optional sampling at the general index**: for a strongly progressive martingale with almost surely right-continuous paths, a bounded stopping time τ and any stopping time σ, `M_{τ∧σ} = E[M_τ | 𝓕_σ]` ([`stoppedValue_min_ae_eq_condExp'`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/ContinuousStopping.html#MeasureTheory.Martingale.stoppedValue_min_ae_eq_condExp')).
- **Closure of uniformly integrable martingales**: in a space with the Radon–Nikodým property, a uniformly integrable martingale is `E[Z | 𝓕_i]` for one integrable `Z` ([`exists_ae_eq_condExp_of_uniformIntegrable`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/Convergence/UniformIntegrable.html#MeasureTheory.Martingale.exists_ae_eq_condExp_of_uniformIntegrable)).
- **The Komlós lemma in `L¹`**: the Beiglböck–Schachermayer–Veliyev lemma: a uniformly integrable Hilbert-valued sequence has forward convex combinations converging in `L¹` ([`komlos_L1`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Komlos.html#MeasureTheory.UniformIntegrable.komlos_L1)).

### Notable definitions and infrastructure

- **The Doléans measure** ([`doleansMeasureOfMono`](https://taucetiproject.org/docs/TauCeti/Probability/Process/Stieltjes/Doleans.html#MeasureTheory.Measure.doleansMeasureOfMono)): the measure `C ↦ E[∫ 1_C dA]` of an increasing process. It is unchanged on the predictable σ-algebra when a martingale is added, the input the roadmap's uniqueness argument starts from.
- **Stieltjes measures without density** ([`StieltjesFunction.toMeasure`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Stieltjes/Gaps.html#StieltjesFunction.toMeasure), [`BoundedVariationOn.stieltjesMeasure`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/VectorMeasure/BoundedVariation/Gaps.html#BoundedVariationOn.stieltjesMeasure)): scalar and vector Stieltjes measures with atoms at gaps `a ⋖ b`, so they exist on ℕ and on finite chains.
- **Successive débuts** ([`nthDebut`](https://taucetiproject.org/docs/TauCeti/Probability/Process/NthDebut.html#TauCeti.nthDebut)): they exhaust a progressive set with locally finite sections by disjoint stopping-time graphs, the tool for exhausting jumps.

### Roadmap coverage

All five layers are partial.
- **Layer 0** has its Stieltjes measures, §0.3 targets 1–5, scalar and vector. Not found: `denseSet`, the meshes and `Finset.ceil` of §0.1, jumps with the predecessor convention (§0.2), the rest of §0.4.
- **Layer 1** has §1.1, §1.4 and §1.12. §1.6 is in place except the Polish-space comparison (target 3). §1.7 has hitting times, but débuts are null-measurable only for measurable sets and the measurable section theorem is absent. §1.11 has the exhaustion of thin sets; its predictable version gives stopping times with predictable graphs, not predictable times. §1.2 has `leftStep` and left-continuous predictability but no left-limit process. The strict past (§1.3), the section theorems, accessible times and the exhaustion of jumps were not found.
- **Layer 2** has optional sampling and Doob's inequalities, closed martingales, localization with gluing, and class DL for right-continuous martingales. From §2.4 it has the upcrossing and maximal inequalities and regularity along countable sets (targets 2–3), stated through bounded mean gains. Absent: an `IsQuasimartingale` predicate, càdlàg modifications, `IsLocalMartingale`, and the class D stability and supremum criteria.
- **Layer 3** has §3.1, §3.2 targets 1–2 in grid form, and §3.3 targets 1–3. Doob–Meyer, its uniqueness and the class DL version are not established.
- **Layer 4** has the variation process of §4.2 (targets 1–3 and parts of 4 and 6), most of §4.5 target 3 (lacking the jump and finite-variation lemmas) with a single-jump martingale criterion, and the random-vector-measure lemmas of §4.3 and §4.7. The finite-variation classes, the pathwise Stieltjes integral, projections and compensators are absent.

## The frontier

- **Doob–Meyer for class D (§3.2 target 3)**: the Komlós lemma, the uniformly integrable grid compensators and the Doléans measure are in place. What remains is the limit argument along the §0.1 meshes, which also needs a càdlàg modification.
- **Càdlàg modifications (§2.4 targets 4–8)**: regularity along countable sets is proved; the modifications themselves, their criteria and the quasimartingale predicate remain.
- **Uniqueness in Doob–Meyer (§3.3 targets 4–5)**: Doléans measures of processes differing by a martingale already agree on predictable sets. What remains is the restriction to `[⊥, b]` and the indistinguishability argument along the meshes, which needs §0.1.
- **The measurable section theorem (§1.7 targets 1 and 4)**: Choquet's theorem and the projected capacity are in place; next come null-measurable débuts of analytic sets and the iterated section construction.
- **Jumps and predictable times (§0.2, §1.3, §1.11)**: define jumps with the predecessor convention, the strict past `𝓕_{τ−}` and predictable times through `[[τ, ∞[[`; the exhaustion of thin sets then yields that of jumps.
