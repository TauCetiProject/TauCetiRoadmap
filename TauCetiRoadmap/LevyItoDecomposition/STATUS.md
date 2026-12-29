<!--tauceti-status:v1 {"roadmap":"LevyItoDecomposition","to_sha":"c564c6809e20ce0e993ffd41f1f2b6197a11b1ac","ts":"2026-12-27T03:40:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"§2.2: jumps in a set bounded away from 0 split off independently (indepFun_restrict_levyJumpMeasure)","state":"partial"},{"id":"Layer 3","remaining":"§3.2 a.s. uniform convergence of shell sums with càdlàg limit; §3.3 the compensated small-jump sum is a Lévy process","state":"partial"},{"id":"Layer 4","remaining":"the Gaussian part and levyIto (§4.1); synthesis from a triplet (§4.2); the large-jump sum is already a Lévy process","state":"untouched"},{"id":"Layer 5","remaining":"drift plus jumps, the bounded-variation criterion and the compound Poisson criterion (§§5.1–5.3)","state":"untouched"}],"readme_sha":"91b3cff8b2bb700564e1fb56addea3b3edcf9aa0a9490b034e1ddbaac239bcce","roadmap":"LevyItoDecomposition","to_sha":"c564c6809e20ce0e993ffd41f1f2b6197a11b1ac"}-->
# Status: LevyItoDecomposition

This file documents the status of the LevyItoDecomposition roadmap up until `c564c68` (2026-12-27T03:40:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The first half of the Lévy–Itô decomposition is proved: the jumps of a Lévy process form a Poisson random measure. Layer 1 is done. Layers 2 and 3 are partial, missing the independent splitting of jumps (§2.2) and the convergence and Lévy property of the compensated small-jump sum (§§3.2–3.3). The decomposition itself, the synthesis from a triplet and the finite-variation criteria (Layers 4 and 5) have not begun.

### Named results

- **The jumps of a Lévy process form a Poisson random measure** — if every path is càdlàg and the law at time one has Lévy measure `ν`, the jump measure `∑ δ_{(s, ΔX_s)}` is a Poisson random measure of intensity `ds ⊗ ν`. The proof avoids §2.2 and identifies the law through a joint exponential formula for an increment and its jumps. ([`IsLevyProcess.isPoissonRandomMeasure_levyJumpMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/Jump/Poisson.html#TauCeti.IsLevyProcess.isPoissonRandomMeasure_levyJumpMeasure), TauCeti#71452)
- **Covariation along uniform grids** — for càdlàg `f, g` with `f` of bounded variation on `[s, t]`, the grid sums `∑ Δ_k f Δ_k g` tend to the sum of the products of the jumps `∑ Δf_u Δg_u`. ([`BoundedVariationOn.tendsto_sum_mul_grid`](https://taucetiproject.org/docs/TauCeti/Analysis/QuadraticSums/Covariation.html#BoundedVariationOn.tendsto_sum_mul_grid))
- **Counting processes with unit jumps are Poisson** — an ℕ-valued process with independent stationary increments and nondecreasing right-continuous paths with jumps at most one has Poisson increments of mean `r(t − s)`. ([`HasIndepIncrements.exists_hasLaw_sub_poissonMeasure_of_jump_le_one`](https://taucetiproject.org/docs/TauCeti/Probability/Process/Poisson/UnitJump.html#ProbabilityTheory.HasIndepIncrements.exists_hasLaw_sub_poissonMeasure_of_jump_le_one))
- **The large-jump sum is a Lévy process** — for any Poisson random measure of intensity `ds ⊗ ν` with `ν{|r| > 1} < ∞`, the sum of the marks larger than one up to time `t` is a Lévy process. ([`IsPoissonRandomMeasure.isLevyProcess_largeJumpSum`](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/LargeJumpSum.html#TauCeti.Probability.IsPoissonRandomMeasure.isLevyProcess_largeJumpSum))

### Notable definitions and infrastructure

- **The jump measure of a process** — it is measurable when the coordinates are and every path is càdlàg (§1.1), and integrals against it are sums over the jumps. ([`measurable_levyJumpMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/Jump/Measure.html#TauCeti.measurable_levyJumpMeasure))
- **The compensated small-jump sum** — defined as the limit of the shell sums where that limit exists and `0` elsewhere, following the README's convention. It is measurable whenever the random measure is. ([`compensatedSmallJumps`](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/ShellSum.html#TauCeti.Probability.compensatedSmallJumps))
- **Doob's inequality in two parameters** — this is a maximal inequality for a family that is a martingale both in time and in its index. With it comes a criterion that makes such a sequence almost surely uniformly Cauchy on `[0, T]`: exactly the tool §3.2's route needs. ([`Martingale.eLpNorm_biSup_iSup_eNorm_sub_le`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/MaximalInequality/TwoParameter.html#MeasureTheory.Martingale.eLpNorm_biSup_iSup_eNorm_sub_le), [`ae_uniformCauchySeqOn_Iic_of_tendsto_eLpNorm`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/MaximalInequality/TwoParameter.html#TauCeti.ae_uniformCauchySeqOn_Iic_of_tendsto_eLpNorm))

### Roadmap coverage

Layer 1 is done: §1.1 and §1.2 are both in the tree. Layer 2 is partial: §2.1 is proved, but §2.2 is not. I found no declaration for it. Layer 3 is partial: §3.1 is proved. The shell sums and the compensated sum are defined, and the shell sums' characteristic functions converge to the right limit, but neither the almost sure uniform convergence with càdlàg limit (§3.2) nor `isLevyProcess_compensatedSmallJumps` (§3.3) is there. Layers 4 and 5 are untouched. I searched for a Gaussian part, `levyIto`, the synthesis theorem and the three finite-variation criteria, and found none. The large-jump sum, which both §4.1 and §4.2 use, is already a Lévy process with almost surely càdlàg paths.

## The frontier

- **Uniform convergence of the shell sums (§3.2)** — what remains is to show that the shell sums are martingales in time and in `n`, and then apply the two-parameter Doob criterion to get almost sure uniform convergence on bounded intervals and a càdlàg limit.
- **The compensated sum is a Lévy process (§3.3)** — the limiting characteristic function is already proved. What remains is to pass it to the almost sure limit, to prove independent and stationary increments for the limit, and to get the second moment `t ∫_{|r| ≤ 1} r² dν`. This depends on §3.2.
- **Independent splitting of jumps away from zero (§2.2)** — §3.1 no longer needs it. The decomposition still does, because step 4 of §4.1, which makes the Gaussian part independent of the jumps, rests on it. The inputs from Layer 1 and the window independence are now available.
- **The Lévy–Itô decomposition (§4.1)** — the Gaussian part `X − M − L` has yet to be defined. Proving that it is a continuous Lévy process with law `N(bt, σ²t)`, independent of the jumps, waits on §2.2 and §§3.2–3.3.
- **Synthesis from a triplet (§4.2), then Layer 5** — §4.2 waits only on §§3.2–3.3. Drift plus jumps, the bounded-variation criterion and the compound Poisson criterion all wait on §4.1.
