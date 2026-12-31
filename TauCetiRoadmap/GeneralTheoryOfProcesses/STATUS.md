<!--tauceti-status:v1 {"roadmap":"GeneralTheoryOfProcesses","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db","ts":"2026-12-30T07:02:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"denseSet, meshes and Finset.ceil (§0.1), Function.jump with the predecessor convention (§0.2), remaining general-index restatements (§0.4)","state":"partial"},{"id":"Layer 1","remaining":"exhaustion of jumps (§1.11 target 6), predictable débuts, §1.5 target 5 restatement, Polish comparison in §1.6","state":"partial"},{"id":"Layer 2","remaining":"local martingale sums, stopIndicator stability and locally square-integrable class (§2.6), class D criteria (§2.7)","state":"partial"},{"id":"Layer 3","remaining":"Doob–Meyer existence for class D (§3.2 target 3), local uniqueness (§3.3 target 6), class DL and local submartingale versions (§3.4)","state":"partial"},{"id":"Layer 4","remaining":"Stieltjes integral process (§4.3), continuous-time predictable projections (§4.4), compensators and their jumps (§§4.6–4.9)","state":"partial"}],"readme_sha":"ccff1c7e3e6934c124b1a13ea2ed96cba42b669a11816dc16f0d9d5335ab12cf","roadmap":"GeneralTheoryOfProcesses","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db"}-->
# Status: GeneralTheoryOfProcesses

This file documents the status of the GeneralTheoryOfProcesses roadmap up until `454fb9b` (2026-12-30T07:02:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer has begun and none is finished. Layer 1 now has all its section theorems and the equivalence of predictable and foretellable times. What it lacks is the exhaustion of jumps. Layer 3 has uniqueness of the Doob–Meyer decomposition but not its existence. Layer 4 has projections, martingales at foretellable times and the finite-variation classes, but compensators have not begun.

### Named results

- **The predictable section theorem**: for a finite measure, a predictable set `A` and `ε > 0`, some predictable time has its graph in `A` and is finite on the projection of `A` outside a set of measure at most `ε` ([`exists_isPredictableTime_section`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SectionTheorem/Predictable.html#MeasureTheory.Measure.exists_isPredictableTime_section)).
- **Predictable times are foretellable**: under the usual conditions, a random time is predictable exactly when it is almost surely announced by stopping times ([`isPredictableTime_iff_isForetellable`](https://taucetiproject.org/docs/TauCeti/Probability/Process/Foretellable/Predictable.html#MeasureTheory.isPredictableTime_iff_isForetellable)).
- **Uniqueness of the Doob–Meyer decomposition**: two decompositions into a martingale and a predictable nondecreasing right-continuous process with integrable increments and the same start are indistinguishable ([`doob_meyer_unique`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/DoobMeyer/Uniqueness.html#MeasureTheory.doob_meyer_unique)).
- **Càdlàg modifications**: under the usual conditions every Banach-valued martingale has a càdlàg martingale modification ([`exists_isCadlag_modification`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/RightLimit.html#MeasureTheory.Martingale.exists_isCadlag_modification)). So does every real quasimartingale that is right-continuous in probability ([`exists_isCadlag_ae_eq`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/Quasimartingale/Cadlag.html#TauCeti.IsQuasimartingale.exists_isCadlag_ae_eq)).
- **The left value of a martingale at a foretellable time** (Métivier 13.6): it is the conditional expectation given the strict past, so jumps there have zero conditional mean ([`indicator_stoppedValue_leftLimProcess_ae_eq_condExp`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/PredictableTime.html#MeasureTheory.Martingale.indicator_stoppedValue_leftLimProcess_ae_eq_condExp)).

### Notable definitions and infrastructure

- **Optional and predictable projections** ([`IsPredictableProjection`](https://taucetiproject.org/docs/TauCeti/Probability/Process/Projection/Predictable.html#MeasureTheory.IsPredictableProjection)): both are unique up to indistinguishability and monotone. [Optional projections exist](https://taucetiproject.org/docs/TauCeti/Probability/Process/Projection/Existence.html#MeasureTheory.exists_isOptionalProjection) in continuous time under the usual conditions.
- **The pathwise Stieltjes integral** ([`stieltjesIntegral`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/VectorMeasure/BoundedVariation/Integral.html#TauCeti.stieltjesIntegral)): Banach-valued and paired by a bilinear map, with dominated convergence. On ℕ it reduces to the discrete sum.
- **Locally integrable variation** ([`HasLocallyIntegrableVariation`](https://taucetiproject.org/docs/TauCeti/Probability/Process/IntegrableVariation.html#TauCeti.HasLocallyIntegrableVariation)): the class `𝒜_loc` on which compensators are defined. It is a stable class, and for adapted finite-variation processes it is [equivalent to a locally integrable supremum](https://taucetiproject.org/docs/TauCeti/Probability/Process/IntegrableSup/Variation.html#MeasureTheory.StronglyAdapted.hasLocallyIntegrableSup_iff_locally_lintegral_eVariationOn_lt_top).

### Roadmap coverage

All five layers are partial.
- **Layer 0** has its Stieltjes measures (§0.3). Not found: `denseSet`, the meshes and `Finset.ceil` of §0.1, `Function.jump` with the predecessor convention (§0.2), and the rest of §0.4.
- **Layer 1** has §1.1, §1.3, §1.4, §1.8, §1.9, §1.10 and §1.12, and §1.5 except the general-index restatement of the ℝ≥0 announcing-sequence API (target 5). It has the left-limit process of §1.2 and §1.7 as before, and §1.6 lacks the Polish-space comparison. §1.11 has the exhaustion of thin progressive sets and progressivity of the jump process. The exhaustion of jumps (target 6) and the predictability of débuts of predictable sets were not found.
- **Layer 2** has §§2.1–2.3 and §2.5, and both càdlàg modifications of §2.4 (targets 7–8). §2.6 still lacks sums of local martingales, stability under `stopIndicator` and the locally square-integrable class. §2.7 has targets 1 and 3, part of 2 and one direction of 4.
- **Layer 3** has §3.1, §3.2 targets 1–2 and §3.3 targets 1–5. Missing: the theorem for class D (§3.2 target 3), local uniqueness (§3.3 target 6) and §3.4.
- **Layer 4** has the pathwise Stieltjes integral (§4.1), the classes `𝒱`, `𝒜` and `𝒜_loc` (§4.2), and §4.4 except the continuous-time existence of predictable projections and the projection of a martingale as its left-limit process. §4.5 has the left value and zero-mean jumps of martingales at foretellable times, and no jump of a predictable martingale there; `jumpAt` and the local-martingale version (target 7) were not found. Not found: the Stieltjes integral process (§4.3) and §§4.6–4.9.

## The frontier

- **Doob–Meyer for class D (§3.2 target 3, §3.4)**: on finite horizons the grid limit gives a càdlàg martingale plus a nondecreasing process, and [convex combinations of grid compensators are predictable](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/DoobMeyer/Grid/Basic.html#TauCeti.isStronglyPredictable_sum_smul_gridPredictablePart). What remains is to pass predictability to the limit and to glue the horizons.
- **Predictable projections in continuous time (§4.4 targets 9–10)**: the optional case exists and the predictable setting is compatible, with uniqueness proved. Existence, and `ᵖ(M 1_{[⊥, t]}) = M₋ 1_{[⊥, t]}`, remain.
- **Exhaustion of jumps (§1.11 target 6)**: the stopping-time covering by predictable and totally inaccessible graphs and the progressive jump process are in place. The theorems for the jump set itself remain, and so does predictability of the débuts of predictable sets.
- **Compensators (§§4.3, 4.6)**: `𝒜_loc` is now defined, so the Stieltjes integral process and the dual predictable projection are next. The compensator itself is the step after that.
- **Local martingale classes (§2.6) and local uniqueness (§3.3 target 6)**: sums, stability under `stopIndicator`, and the locally square-integrable class.
