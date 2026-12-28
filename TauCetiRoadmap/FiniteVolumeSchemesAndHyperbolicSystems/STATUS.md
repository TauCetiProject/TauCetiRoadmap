<!--tauceti-status:v1 {"roadmap":"FiniteVolumeSchemesAndHyperbolicSystems","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"cell averages, finite volume reconstructions, their variation identities and the projection error of 1.1","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"compactness in C([0,T]; L¹_loc), limits are entropy solutions, and convergence of monotone schemes (4.2–4.4)","state":"partial"},{"id":"Layer 5","remaining":"the Harten–Hyman–Lax defect expansion isBigO_hhl_defect","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","remaining":"hyperbolicity and elementary waves, fans as weak solutions, Hugoniot and wave curves, Lax's theorem; the scalar Check of 8.1","state":"partial"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"1915d584d0746d93e4b8bb2baf4fdc5778816a6b8bea39c0eb3abf0768688802","roadmap":"FiniteVolumeSchemesAndHyperbolicSystems","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: FiniteVolumeSchemesAndHyperbolicSystems

This file documents the status of the FiniteVolumeSchemesAndHyperbolicSystems roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two layers are done: Layer 3 on monotone and TVD schemes, and Layer 7 on Tadmor's entropy-stable fluxes. Layer 5 on order barriers lacks only the Harten–Hyman–Lax defect expansion. Layers 1, 4 and 8 are partial. Layer 4 has its discrete estimates but not compactness or convergence. The Lax–Wendroff theorem, the error estimates and the small-variation theory (Layers 2, 6 and 9) have not begun.

### Named results

- **Godunov's theorem**: a linear scheme that preserves monotonicity and has the first three moments of a translation by `ν` cells is that translation, so `ν` is an integer. This is the combined form, which goes through the fact that [monotonicity preserving linear schemes have nonnegative coefficients](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/LinearScheme.html#TauCeti.nonneg_of_isMonotonicityPreservingOn_linearScheme) ([`exists_int_linearScheme_apply_eq_of_isMonotonicityPreservingOn`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/OrderBarrier.html#TauCeti.exists_int_linearScheme_apply_eq_of_isMonotonicityPreservingOn)). A [semi-discrete form](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/OrderBarrier.html#TauCeti.one_le_abs_sum_sq_mul) is also proved.
- **The cell entropy inequality of Crandall and Majda**: a conservative update that is monotone on data with values in `I` satisfies the discrete Kružkov entropy inequality for every `k ∈ I`. It is the input Layer 4's entropy-limit step needs ([`monotoneUpdate_entropy_inequality`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/MonotoneScheme.html#TauCeti.monotoneUpdate_entropy_inequality)).
- **Discrete estimates for monotone schemes**: if the flux is `L`-Lipschitz on the stencil box over `[m, M]`, the iterates of a monotone update stay in `[m, M]` and do not increase the grid variation. Each step also moves them in `ℓ¹` by at most `|μ|L(p + q + 1)` times that variation ([`iterate_conservativeUpdate_bounds`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/DiscreteEstimates.html#TauCeti.iterate_conservativeUpdate_bounds)).
- **Tadmor's characterization of entropy-stable fluxes**: a consistent two-point flux is entropy stable exactly when some consistent numerical entropy flux satisfies the cell inequality, and Tadmor's flux is a witness ([`entropyStable_iff`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/EntropyStableFlux.html#TauCeti.entropyStable_iff)).
- **The Rankine–Hugoniot condition**: a single jump from `a` to `b` with speed `s` is a weak solution with Riemann data exactly when `f b − f a = s(b − a)` ([`isWeakConservationLaw_singleJump_iff`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/RankineHugoniot.html#TauCeti.isWeakConservationLaw_singleJump_iff)). For Burgers' equation this gives the [shock speed `(a + b)/2`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/BurgersJump.html#TauCeti.isWeakConservationLaw_burgers_singleJump_iff).

### Notable definitions and infrastructure

- **The conservative update** ([`conservativeUpdate`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/ConservativeScheme.html#TauCeti.conservativeUpdate)) takes a numerical flux with a general stencil `(p, q)`, commutes with translation and conserves the sum of summable data. Every scheme theorem in Layers 3–5 is stated for it.
- **The grid variation** ([`gridTV`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/Grid/Basic.html#TauCeti.gridTV)) takes values in `ℝ≥0∞` and is identified with the [pointwise variation on ℤ](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/Grid/Variation.html#TauCeti.gridTV_eq_eVariationOn). Harten's lemma, the TVD property and the discrete estimates are all stated in it.
- **The Harten–Hyman–Lax coefficient** ([`hhlBeta`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/OrderBarrier.html#TauCeti.hhlBeta)) is read off the derivative of the scheme map at a constant state. It is nonnegative for monotone schemes and is the leading term of the defect expansion that is still missing.

### Roadmap coverage

**Done:**
- Layer 3: the Crandall–Tartar chain from monotone to `ℓ¹`-contractive to TVD to monotonicity preserving, Lax–Friedrichs under the CFL condition, Harten's lemma and the Crandall–Majda inequality.
- Layer 7: Tadmor's fluxes. Its worked Checks are not in the index.

**Partial:**
- Layer 5: it has the Harten–Hyman–Lax coefficient and its translation case, and all three bullets of 5.2. It lacks the defect estimate `isBigO_hhl_defect`.
- Layer 1: 1.2 and the grid-variation identity of 1.1 are done. Reconstructions, cell-average variation and the projection error are not in the index.
- Layer 4: only 4.1 is done.
- Layer 8: §8.1 is done apart from its scalar Check, and §§8.2–8.5 are not in the index.

**Untouched:** Layers 2, 6 and 9.

## The frontier

- **The Harten–Hyman–Lax defect (5.1)**: the `O(Δx³)` expansion of the one-step defect, with `−(Δx²/2)∂ₓ(β ∂ₓu)` as leading term. It is the last item in Layer 5, and it needs only Taylor expansion and the existing scheme map.
- **Cell averages and reconstructions (1.1)**: `finiteVolumeReconstruction`, `cellAverage`, their variation identities and the projection error. They need the essential variation of GeometricMeasureTheory §3.3, which the index does not contain under that name.
- **Compactness (4.2)**: the subsequence theorem in `C([0, T]; L¹_loc)`. It can build on the existing [compactness theorem for bounded variation](https://taucetiproject.org/docs/TauCeti/Analysis/BoundedVariation/Compactness.html#TauCeti.exists_subseq_tendsto_setLIntegral_enorm_sub_of_totalVariationOn_le), but it is stated in essential variation, so it waits on the same prerequisite as 1.1.
- **The Lax–Wendroff theorem (2.1–2.2)**: this needs `schemeApprox`, the cell averages above, and the roadmap's copies of `IsIntegralSolution` and `IsEntropySolution`. None of these is in the index. Layer 4's entropy-limit and convergence steps (4.3–4.4) build on it.
- **Fans are weak solutions (8.2)**: this needs strict hyperbolicity, Lax shocks, contacts and rarefaction fans, and then a proof that `W(x/t)` is a weak solution, gluing the pieces along jumps by the Rankine–Hugoniot condition.
