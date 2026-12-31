<!--tauceti-status:v1 {"roadmap":"FiniteVolumeSchemesAndHyperbolicSystems","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db","ts":"2026-12-30T07:02:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"grid cell averages, finite volume reconstructions, their variation identities and the projection error of 1.1","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"limits are entropy solutions and convergence of monotone schemes (4.3–4.4), which wait on Layer 2","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","remaining":"hyperbolicity and elementary waves, fans as weak solutions, Hugoniot and wave curves, Lax's theorem; the scalar Check of 8.1","state":"partial"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"bf6eaa8b0f1b6d181993a5856757775b9e9cd5989da010291105230ca0bfd320","roadmap":"FiniteVolumeSchemesAndHyperbolicSystems","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db"}-->
# Status: FiniteVolumeSchemesAndHyperbolicSystems

This file documents the status of the FiniteVolumeSchemesAndHyperbolicSystems roadmap up until `454fb9b` (2026-12-30T07:02:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three layers are done: Layer 3 on monotone and TVD schemes, Layer 5 on order barriers, and Layer 7 on Tadmor's entropy-stable fluxes. Layers 1, 4 and 8 are partial. Layer 4 has its discrete estimates and its compactness theorem, but not entropy limits or convergence. The Lax–Wendroff theorem, the error estimates and the small-variation theory (Layers 2, 6 and 9) have not begun.

### Named results

- **The Harten–Hyman–Lax theorem**: take a `C³` consistent flux and a `C³` classical solution. The one-step defect of the scheme is then `−(Δx²/2)∂ₓ(β(u)∂ₓu) + O(Δx³)`, where `β ≥ 0` for monotone schemes and `β` vanishes only for exact translations. So monotone schemes are at most first-order accurate ([`isBigO_hhl_defect`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/LocalTruncationError.html#TauCeti.isBigO_hhl_defect), with [`hhlBeta_nonneg`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/OrderBarrier.html#TauCeti.hhlBeta_nonneg)).
- **Godunov's theorem**: a linear scheme that preserves monotonicity and has the first three moments of a translation by `ν` cells is that translation, so `ν` is an integer. The proof goes through the fact that [monotonicity-preserving linear schemes have nonnegative coefficients](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/LinearScheme.html#TauCeti.nonneg_of_isMonotonicityPreservingOn_linearScheme) ([`exists_int_linearScheme_apply_eq_of_isMonotonicityPreservingOn`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/OrderBarrier.html#TauCeti.exists_int_linearScheme_apply_eq_of_isMonotonicityPreservingOn)). A [semi-discrete form](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/OrderBarrier.html#TauCeti.one_le_abs_sum_sq_mul) is also proved.
- **Compactness in `C([0, T]; L¹_loc)`**: take uniformly bounded space-time functions on the line with slice variation at most `V` that are `L¹`-equicontinuous in time up to vanishing errors. They have a subsequence that converges in `L¹(K)` uniformly in `t ∈ [0, T]`, for every compact `K` ([`exists_subseq_tendsto_iSup_lintegral`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/Compactness.html#TauCeti.exists_subseq_tendsto_iSup_lintegral)).
- **The cell entropy inequality of Crandall and Majda**: a conservative update that is monotone on data with values in `I` satisfies the discrete Kružkov entropy inequality for every `k ∈ I`. This is the input Layer 4's entropy-limit step needs ([`monotoneUpdate_entropy_inequality`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/MonotoneScheme.html#TauCeti.monotoneUpdate_entropy_inequality)).
- **Tadmor's characterization of entropy-stable fluxes**: a consistent two-point flux is entropy stable exactly when some consistent numerical entropy flux satisfies the cell inequality, and Tadmor's flux is such a witness ([`entropyStable_iff`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/EntropyStableFlux.html#TauCeti.entropyStable_iff)).

### Notable definitions and infrastructure

- **The conservative update** ([`conservativeUpdate`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/ConservativeScheme.html#TauCeti.conservativeUpdate)) takes a numerical flux with a general stencil `(p, q)`, commutes with translation and conserves the sum of summable data. Every scheme theorem in Layers 3–5 is stated for it.
- **The grid variation** ([`gridTV`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/Grid/Basic.html#TauCeti.gridTV)) takes values in `ℝ≥0∞` and is identified with the [pointwise variation on ℤ](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/Grid/Variation.html#TauCeti.gridTV_eq_eVariationOn). Harten's lemma, the TVD property and the discrete estimates are all stated in terms of it.
- **Weak solutions of a system** ([`IsWeakConservationLaw`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/RankineHugoniot.html#TauCeti.IsWeakConservationLaw)) are the setting for the [Rankine–Hugoniot condition](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/RankineHugoniot.html#TauCeti.isWeakConservationLaw_singleJump_iff) and for the rest of Layer 8.

### Roadmap coverage

**Done:** Layer 3, which has the Crandall–Tartar chain, Lax–Friedrichs under the CFL condition, Harten's lemma and the Crandall–Majda inequality. Layer 5, which has the Harten–Hyman–Lax coefficient, its translation case and the defect expansion, and all three bullets of Godunov's barrier. Its symbolic Lax–Friedrichs Check is not in the index. Layer 7, Tadmor's fluxes, whose worked Checks are not in the index.

**Partial:**
- Layer 4: 4.1 and 4.2 are done, and 4.3–4.4 are not.
- Layer 1: 1.2 and the grid-variation identity of 1.1 are done. The index has no `cellAverage`, `finiteVolumeReconstruction`, cell-average variation bound or projection error on the grid. It does have [interval cell averages](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/IntervalStep/CellAverage.html#MeasureTheory.intervalCellAverage) on a bounded interval.
- Layer 8: §8.1 is done apart from the scalar Check `isWeakConservationLaw_iff_isIntegralSolution`, and §§8.2–8.5 are not in the index.

**Untouched:** Layers 2, 6 and 9.

## The frontier

- **Cell averages and reconstructions (1.1)**: the grid `cellAverage` and `finiteVolumeReconstruction`, `essVar` of the reconstruction, the cell-average variation bound and the projection error. The index now compares [distributional and pointwise variation](https://taucetiproject.org/docs/TauCeti/Analysis/BoundedVariation/OneDimensional/Comparison.html#BoundedVariationOn.totalVariationOn_Ioo_eq_eVariationOn_rightLim) for functions of bounded variation, which looks like it supplies the finite-variation case of the reconstruction identity. The infinite case needs the separate argument at cell midpoints.
- **The Lax–Wendroff theorem (2.1–2.2)**: this needs `schemeApprox`, the cell averages above, and the roadmap's copies of `IsIntegralSolution` and `IsEntropySolution`. None of these is in the index.
- **Entropy limits and convergence (4.3–4.4)**: with the discrete estimates, the compactness theorem and the Crandall–Majda inequality in place, what remains is Layer 2's theorem and uniqueness of entropy solutions from HamiltonJacobiAndConservationLaws.
- **The scalar Check of §8.1**: the identification of `IsWeakConservationLaw` with scalar integral solutions waits on the same copied `IsIntegralSolution`.
- **Fans are weak solutions (8.2)**: this needs strict hyperbolicity, Lax shocks, contacts and rarefaction fans, and then a proof that `W(x/t)` is a weak solution, gluing the pieces along jumps by the Rankine–Hugoniot condition.
