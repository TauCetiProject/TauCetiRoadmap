<!--tauceti-status:v1 {"roadmap":"LevyItoDecomposition","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e","ts":"2026-12-22T14:26:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"levyJumpMeasure and its measurability (§1.1); covariation along uniform grids (§1.2)","state":"untouched"},{"id":"Layer 2","remaining":"§2.2: jumps in a set bounded away from 0 split off independently (indepFun_restrict_levyJumpMeasure)","state":"partial"},{"id":"Layer 3","remaining":"Poisson random measure of jumps (§3.1); uniform convergence of shell sums and the compensated sum as a Lévy process (§§3.2–3.3)","state":"untouched"},{"id":"Layer 4","remaining":"the Lévy–Itô decomposition levyIto (§4.1) and the synthesis from a triplet (§4.2)","state":"untouched"},{"id":"Layer 5","remaining":"drift plus jumps, the bounded-variation criterion and the compound Poisson criterion (§§5.1–5.3)","state":"untouched"}],"readme_sha":"91b3cff8b2bb700564e1fb56addea3b3edcf9aa0a9490b034e1ddbaac239bcce","roadmap":"LevyItoDecomposition","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e"}-->
# Status: LevyItoDecomposition

This file documents the status of the LevyItoDecomposition roadmap up until `205ff03` (2026-12-22T14:26:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap is at its start. Of the five layers, only the first half of Layer 2 has landed: the characterisation of Poisson counting processes by unit jumps. The jump measure of a process, the Poisson random measure of jumps, the compensated small-jump sum, the Lévy–Itô decomposition itself and the finite-variation criteria are all still to be done.

### Named results

- **Counting processes with unit jumps are Poisson** — an ℕ-valued process with independent stationary increments, whose paths are almost surely nondecreasing and right-continuous with jumps of size at most one, has Poisson increments `Y_t − Y_s` of mean `r(t − s)` for some rate `r ≥ 0`. The proof is a binomial approximation rather than the strong Markov property. ([`HasIndepIncrements.exists_hasLaw_sub_poissonMeasure_of_jump_le_one`](https://taucetiproject.org/docs/TauCeti/Probability/Process/Poisson/UnitJump.html#ProbabilityTheory.HasIndepIncrements.exists_hasLaw_sub_poissonMeasure_of_jump_le_one))

### Notable definitions and infrastructure

- **Stationary increments start at zero** — if every increment `X_{s+t} − X_s` has the law of `X_t`, then `X_0 = 0` almost surely. This is the first step of the Poisson argument, and any later layer that works with stationary increments can reuse it. ([`eval_zero_ae_eq_zero_of_identDistrib_sub`](https://taucetiproject.org/docs/TauCeti/Probability/Independence/Process/HasIndepIncrements.html#ProbabilityTheory.eval_zero_ae_eq_zero_of_identDistrib_sub))
- **Uniform separation of jumps** — on a bounded interval, a simple counting path has its jumps separated by a uniform gap. So on fine enough grids each cell holds at most one jump. ([`IsSimpleCountingPath.exists_pos_forall_le_add_one`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SimpleCountingPath.html#TauCeti.Probability.IsSimpleCountingPath.exists_pos_forall_le_add_one))

### Roadmap coverage

Layer 2 is partial: §2.1 is proved, but §2.2 is not. That section shows that the jumps in a set bounded away from `0` split off as a process independent of the rest. Layers 1, 3, 4 and 5 are untouched. I searched the tree index for each of their milestones and found nothing: no jump measure of a process (`levyJumpMeasure`), no grid covariation lemma (`tendsto_sum_mul_grid`), no Poisson random measure of jumps, no shell sums or compensated small-jump sum, no Gaussian part or `levyIto`, no synthesis from a triplet, and none of the finite-variation or compound Poisson criteria. Several suppliers the README names are in the tree: the evaluation generation of the Skorokhod σ-algebra, the Laplace-functional criterion for Poisson random measures, the integrability dichotomy for Poisson integrals and the L² maximal inequality.

## The frontier

- **Measurability of the jump measure (§1.1)** — define `levyJumpMeasure` and prove it is measurable. The README plans to copy StableSupremumLadder's `jumpPointMeasure` here. No declaration of that name appears in the tree index, so the copy, and the proof that it is measurable, have to be written here as well. The Skorokhod-space input, `Cadlag.measurableSpace_eq_iSup_comap_eval`, is already available.
- **Covariation along uniform grids (§1.2)** — this pathwise Stieltjes lemma for càdlàg `f, g`, with `f` of bounded variation, uses Mathlib only. It can be done independently of everything else.
- **Independent splitting of jumps away from zero (§2.2)** — this needs §1.1, §1.2 and the §2.1 theorem now in hand, which supplies the Poisson count bound in step 3 of the route.
- **The compensated sum for any Poisson random measure (§§3.2–3.3)** — this does not depend on Layers 1–2, since it is stated for an arbitrary Poisson random measure of intensity `ds ⊗ ν`. It can proceed in parallel, using the shot-noise mean, covariance and characteristic-functional results that the README takes from ShotNoiseAndCampbellTheorem.
- **The jumps form a Poisson random measure (§3.1), then the Lévy–Itô decomposition (§4.1)** — these wait on §1.1, §2.2 and Layer 3.
