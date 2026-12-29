<!--tauceti-status:v1 {"roadmap":"GeneralTheoryOfProcesses","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"denseSet, meshes and Finset.ceil (§0.1), jumps with the predecessor convention (§0.2), remaining general-index restatements (§0.4)","state":"partial"},{"id":"Layer 1","remaining":"predictable section theorem (§1.8), predictable times are foretellable (§1.9 targets 4–5), §1.5 on ℕ, exhaustion of jumps (§1.11)","state":"partial"},{"id":"Layer 2","remaining":"càdlàg modification of real quasimartingales (§2.4 target 7), local martingale sums, stopping and locally square-integrable class (§2.6), class D criteria (§2.7)","state":"partial"},{"id":"Layer 3","remaining":"Doob–Meyer existence for class D (§3.2 target 3), local uniqueness (§3.3 target 6), class DL and local submartingale versions (§3.4)","state":"partial"},{"id":"Layer 4","remaining":"classes 𝒜 and 𝒜_loc, pathwise Stieltjes integral process, predictable projections and continuous-time existence, compensators (§§4.6–4.8)","state":"partial"}],"readme_sha":"dec6e6e8ba36bf2323368a592e3e29d9466cedd32b08f50bc5c66a9270c9ca5a","roadmap":"GeneralTheoryOfProcesses","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: GeneralTheoryOfProcesses

This file documents the status of the GeneralTheoryOfProcesses roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer has begun, and none is finished. Layer 3 now has uniqueness of the Doob–Meyer decomposition but not its existence. Layer 1 has the measurable and optional section theorems and the accessible/totally inaccessible decomposition, but not the predictable section theorem. Layer 4 has the finite-variation class and the projection framework, but no predictable projections and no compensators.

### Named results

- **Uniqueness of the Doob–Meyer decomposition**: if `M + A = M' + A'` with martingales `M`, `M'` and predictable `A`, `A'` with nondecreasing right-continuous paths, integrable increments and the same start, the two decompositions are indistinguishable ([`doob_meyer_unique`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/DoobMeyer/Uniqueness.html#MeasureTheory.doob_meyer_unique)).
- **The measurable section theorem**: a measurable or analytic subset of `𝓨 × Ω`, with `𝓨` standard Borel and an s-finite measure, has a measurable section over a set almost everywhere equal to its projection ([`exists_measurable_section_left`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/MeasurableSpace/PavingAnalytic/Section.html#MeasurableSet.exists_measurable_section_left)).
- **The optional section theorem**: given a finite measure, an optional set `A` and `ε > 0`, some stopping time has its graph in `A` and is finite on the projection of `A`, outside a set of measure at most `ε` ([`exists_isStoppingTime_section`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SectionTheorem/Optional.html#MeasureTheory.Measure.exists_isStoppingTime_section)).
- **Càdlàg modification of a martingale**: under the usual conditions, every Banach-valued martingale on a second-countable linear order has a càdlàg modification that is again a martingale ([`exists_isCadlag_modification`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/RightLimit.html#MeasureTheory.Martingale.exists_isCadlag_modification)).
- **Accessible and totally inaccessible parts of a stopping time**: every stopping time splits along an event known at the time into an accessible part and a totally inaccessible part, uniquely up to null sets ([`exists_isAccessibleTime_isTotallyInaccessibleTime`](https://taucetiproject.org/docs/TauCeti/Probability/Process/Predictable/Accessible.html#MeasureTheory.IsStoppingTime.exists_isAccessibleTime_isTotallyInaccessibleTime)).

### Notable definitions and infrastructure

- **Local martingales** ([`IsLocalMartingale`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/Local/Basic.html#ProbabilityTheory.IsLocalMartingale)): a process that is locally a martingale with càdlàg paths, with a matching submartingale notion. Doob–Meyer decompositions with a local martingale part are [local](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/Local/Decomposition.html#TauCeti.exists_doob_meyer_iff_locally).
- **The Doléans measure** ([`doleansMeasureOfMono`](https://taucetiproject.org/docs/TauCeti/Probability/Process/Stieltjes/Doleans.html#MeasureTheory.Measure.doleansMeasureOfMono)): the measure `C ↦ E[∫ 1_C dA]` of an increasing process. Uniqueness is built on it.
- **Processes of finite variation** ([`HasFiniteVariation`](https://taucetiproject.org/docs/TauCeti/Probability/Process/FiniteVariation.html#TauCeti.HasFiniteVariation)): a stable class, with [positive and negative variations](https://taucetiproject.org/docs/TauCeti/Probability/Process/Variation.html#TauCeti.posVariationProcess) ready for compensators.

### Roadmap coverage

All five layers are partial.
- **Layer 0** has its Stieltjes measures (§0.3). Not found: `denseSet`, the meshes and `Finset.ceil` of §0.1, jumps with the predecessor convention (§0.2), and the rest of §0.4.
- **Layer 1** has §1.1, §1.3, §1.4, §1.10 and §1.12. It also has the [left-limit process](https://taucetiproject.org/docs/TauCeti/Probability/Process/LeftLimProcess.html#MeasureTheory.leftLimProcess) of §1.2, §1.5 targets 1–3, and §1.6 except the Polish-space comparison. §1.7 has hitting times, null-measurable débuts of analytic sets and the measurable section theorem. §1.9 has targets 1–3. Missing: the predictable section theorem (§1.8), the theorem that predictable times are foretellable (§1.9 targets 4–5), §1.5 on ℕ with the general-index replacement, and the exhaustion of jumps (§1.11).
- **Layer 2** has §§2.1–2.3 and §2.5. §2.4 has the unconditional Banach càdlàg modification (target 8), and for real quasimartingales it has regularity along countable sets and Rao's characterization, but no càdlàg modification (target 7). §2.6 has the local martingale predicate and square-integrable martingales, but no sums, no stability under `stopIndicator` and no locally square-integrable class. §2.7 is as before: targets 1 and 3, part of 2, one direction of 4.
- **Layer 3** has §3.1, §3.2 targets 1–2 with a càdlàg martingale part on finite horizons, and §3.3 targets 1–5. Missing: the theorem for class D (§3.2 target 3), local uniqueness (§3.3 target 6) and §3.4.
- **Layer 4** has the class `𝒱`, the variation process and the positive and negative variations (§4.2), but not `𝒜` or `𝒜_loc`. It has §4.4's abstract projections with the optional setting. Not found: the pathwise Stieltjes integral process, predictable projections, existence of projections in continuous time, and compensators (§§4.6–4.8).

## The frontier

- **Doob–Meyer for class D (§3.2 target 3, §3.4)**: on finite horizons the grid limit already gives a càdlàg martingale plus a nondecreasing process. What remains is to show the increasing part is predictable and to glue the horizons.
- **Local uniqueness (§3.3 target 6)**: the martingale case is done, and Doléans measures already characterise local martingale differences. The local-martingale case remains.
- **Predictable section and foretellability (§1.8, §1.9 targets 4–5)**: the abstract pre-section theorem and the foretellable-time API are in place. The two theorems themselves are missing.
- **Local martingale classes (§2.6)**: sums, stability under `stopIndicator`, and the locally square-integrable class.
- **Projections and compensators (§4.4, §4.6)**: the predictable setting and existence of projections in continuous time. The README routes existence through §2.4's càdlàg modification, which is now unconditional. After that come the classes `𝒜` and `𝒜_loc` and the compensator.
