<!--tauceti-status:v1 {"roadmap":"GeneralTheoryOfProcesses","to_sha":"c7483bbfab1e53caab482e0efec3939a7ed90ee5","ts":"2026-12-26T12:17:55Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"denseSet, meshes and Finset.ceil (§0.1), jumps with the predecessor convention (§0.2), remaining general-index restatements (§0.4)","state":"partial"},{"id":"Layer 1","remaining":"left-limit process, measurable and predictable section theorems, foretellability, accessible times, exhaustion of jumps","state":"partial"},{"id":"Layer 2","remaining":"unconditional càdlàg modifications (§2.4 targets 7–8), local martingale sums, stopping and square-integrable classes (§2.6), class D criteria (§2.7)","state":"partial"},{"id":"Layer 3","remaining":"the Doob–Meyer theorem for class D, uniqueness (§3.3 targets 5–6), class DL and local submartingale versions (§3.4)","state":"partial"},{"id":"Layer 4","remaining":"finite-variation classes, pathwise Stieltjes integral, predictable projections and existence in continuous time, compensators, §4.9","state":"partial"}],"readme_sha":"dec6e6e8ba36bf2323368a592e3e29d9466cedd32b08f50bc5c66a9270c9ca5a","roadmap":"GeneralTheoryOfProcesses","to_sha":"c7483bbfab1e53caab482e0efec3939a7ed90ee5"}-->
# Status: GeneralTheoryOfProcesses

This file documents the status of the GeneralTheoryOfProcesses roadmap up until `c7483bb` (2026-12-26T12:17:55Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer has begun, and none is finished. Layer 1 has the optional section theorem but not the measurable or predictable ones. Layer 2 now has local martingales as a class, and càdlàg modifications that still assume one-sided limits along a countable set. Layer 3 has the discrete compensators and the Doléans measure, but neither the Doob–Meyer decomposition nor its uniqueness. Layer 4 has begun projections but has no finite-variation classes or compensators.

### Named results

- **The optional section theorem** — for a finite measure, an optional set `A` and `ε > 0`, some stopping time has its graph in `A` and is finite on the projection of `A` up to measure `ε` ([`exists_isStoppingTime_section`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SectionTheorem/Optional.html#MeasureTheory.Measure.exists_isStoppingTime_section)).
- **Càdlàg modification of a martingale** — under the usual conditions, a Banach-valued martingale whose paths almost surely have one-sided limits along a countable dense set has a càdlàg modification that is again a martingale ([`Martingale.exists_isCadlag_ae_eq`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/RightLimit.html#MeasureTheory.Martingale.exists_isCadlag_ae_eq)).
- **Optional sampling at the general index** — for a strongly progressive martingale with almost surely right-continuous paths, a bounded stopping time τ and any stopping time σ, `M_{τ∧σ} = E[M_τ | 𝓕_σ]` ([`stoppedValue_min_ae_eq_condExp'`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/ContinuousStopping.html#MeasureTheory.Martingale.stoppedValue_min_ae_eq_condExp')).
- **Continuous local martingales of finite variation are constant** — a local martingale whose paths have finite variation and no jumps is indistinguishable from its initial value ([`Locally.indist_initial_of_boundedVariationOn`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/FiniteVariation.html#ProbabilityTheory.Locally.indist_initial_of_boundedVariationOn)).
- **The Komlós lemma in `L¹`**, after Beiglböck–Schachermayer–Veliyev — a uniformly integrable Hilbert-valued sequence has forward convex combinations converging in `L¹` ([`komlos_L1`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Komlos.html#MeasureTheory.UniformIntegrable.komlos_L1)).

### Notable definitions and infrastructure

- **Local martingales** ([`IsLocalMartingale`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/Local/Basic.html#ProbabilityTheory.IsLocalMartingale)) — locally a martingale with càdlàg paths, with a matching submartingale notion. The local Doob–Meyer theorem and compensators are stated for it.
- **Projection settings** ([`ProjectionSetting`](https://taucetiproject.org/docs/TauCeti/Probability/Process/Projection/Basic.html#MeasureTheory.ProjectionSetting), [`IsOptionalProjection`](https://taucetiproject.org/docs/TauCeti/Probability/Process/Projection/Optional.html#MeasureTheory.IsOptionalProjection)) — one abstract framework for the optional and predictable projections.
- **The Doléans measure** ([`doleansMeasureOfMono`](https://taucetiproject.org/docs/TauCeti/Probability/Process/Stieltjes/Doleans.html#MeasureTheory.Measure.doleansMeasureOfMono)) — the measure `C ↦ E[∫ 1_C dA]` of an increasing process. The difference of two increasing processes [is a local martingale exactly when their Doléans measures agree on predictable sets](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/Local/Doleans.html#MeasureTheory.StronglyAdapted.locally_martingale_sub_iff_trim_doleansMeasureOfMono_eq), which is where uniqueness starts.

### Roadmap coverage

All five layers are partial.
- **Layer 0** has its scalar and vector Stieltjes measures, now with finite-horizon versions (§0.3). Not found: `denseSet`, the meshes and `Finset.ceil` of §0.1, jumps with the predecessor convention (§0.2), and the rest of §0.4.
- **Layer 1** has §1.1, §1.3, §1.4 (now with strongly optional processes, including adapted càdlàg ones) and §1.12. It has §1.6 (Choquet's capacitability theorem) except the Polish-space comparison. §1.7 has hitting times and null-measurable débuts of progressive sets, but no measurable section theorem. §1.8 has the abstract and optional section theorems, but not the predictable ones, and §1.11 has the exhaustion of thin sets. Not found: §1.2's left-limit process, most of §1.5, §1.9, §1.10 and the exhaustion of jumps.
- **Layer 2** has §§2.1–2.3, localization, and §2.4's regularity along countable sets, the conditional martingale modification and the limits of càdlàg martingales (target 11). There is no unconditional Banach version (target 8) and no real quasimartingale version (target 7). §2.6 has its predicate with negation, scalar multiples, versions and local uniform integrability. It does not yet have sums, stability under `stopIndicator` or the square-integrable classes. §2.7 has targets 1 and 3, part of 2, and one direction of 4.
- **Layer 3** has §3.1, §3.2 targets 1–2 with the countable-set limit, and §3.3 targets 1–3. Doob–Meyer, uniqueness and §3.4 are not established.
- **Layer 4** has the variation process (§4.2), including predictability for predictable paths, and the vanishing theorem for martingales of finite variation. In §4.4 it has linearity, limits and abstract existence of projections, and the optional setting. The finite-variation classes, the pathwise integral, predictable projections and compensators are absent.

## The frontier

- **Doob–Meyer for class D (§3.2 target 3)**: the [limit of discrete compensators](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/DoobMeyer/Grid/Limit.html#TauCeti.IsClassDL.exists_stdSimplex_ae_tendsto_predictablePart) gives the decomposition on a countable set of times. What remains is to extend the increasing part to a càdlàg, predictable process at all times.
- **Uniqueness in Doob–Meyer (§3.3 targets 5–6)**: Doléans measures characterise martingale and local martingale differences. The indistinguishability argument for predictable increasing processes remains.
- **Projections (§4.4 targets 3, 6–10)**: the predictable setting, uniqueness up to evanescence, and existence of optional and predictable projections in continuous time. Existence needs projections of rectangles, via §2.4's càdlàg modification.
- **Càdlàg modifications (§2.4 targets 7–8)**: prove that Banach-valued martingale paths almost surely have one-sided limits along countable sets, and give the real quasimartingale version.
- **Local martingales (§2.6 targets 1–2, 5)**: sums, stability under `stopIndicator`, and the square-integrable and locally square-integrable classes.
