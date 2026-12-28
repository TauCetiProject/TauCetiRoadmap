<!--tauceti-status:v1 {"roadmap":"MathematicalStatisticsHigherOrderAndResampling","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Esseen's smoothing inequality in characteristic-function form (2.2); Berry–Esseen, its i.i.d. form and sharpness (2.3)","state":"partial"},{"id":"Layer 3","remaining":"Cramér's condition: the nonlattice and nonsingular-covariance corollaries and the moment curve (3.2)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"the saddlepoint density and the saddlepoint approximation with relative error O(1/n) (5.2)","state":"partial"},{"id":"Layer 6","remaining":"consistency for the mean and the empirical process, the bootstrap delta method and its failure (6.2–6.4); the m-out-of-n bootstrap (6.5)","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"uniqueness of the invariant trilinear form: the Amari–Chentsov tensor (9.3)","state":"partial"}],"readme_sha":"13c8d02e8935264612de859678b0e2e1c97c2dbda8dabeab261ec6b6c219b883","roadmap":"MathematicalStatisticsHigherOrderAndResampling","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: MathematicalStatisticsHigherOrderAndResampling

This file documents the status of the MathematicalStatisticsHigherOrderAndResampling roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (distances and conditional laws) is done, and so is Čencov's theorem for invariant bilinear forms. Layers 2, 3, 5, 6 and 9 are partial. Layer 3 now has Hall's exponential bound on atoms, and Layer 6 has the inconsistency of the bootstrap for the maximum, but there is still no Esseen smoothing inequality in Fourier form, no Berry–Esseen, no saddlepoint approximation and no consistency theorem for the bootstrap. Nothing has landed for Edgeworth expansions (Layer 4), the jackknife, subsampling and empirical likelihood (Layer 7), or the studentized bootstrap (Layer 8).

### Named results

- **Čencov's theorem**: a family of bilinear forms on the probability simplices that is continuous in the base point and invariant under all congruent embeddings is, on tangent vectors, one constant multiple of the Fisher–Rao metric in every dimension ([`exists_eq_smul_fisherRao_of_invariant`](https://taucetiproject.org/docs/TauCeti/Statistics/InformationGeometry/Chentsov.html#TauCeti.exists_eq_smul_fisherRao_of_invariant)).
- **Pólya's theorem**: when the limit law on ℝ has a continuous distribution function, weak convergence along a countably generated filter is the same as convergence in the Kolmogorov distance ([`tendsto_kolmogorovDist_iff_tendsto`](https://taucetiproject.org/docs/TauCeti/Probability/Cdf/Polya.html#MeasureTheory.ProbabilityMeasure.tendsto_kolmogorovDist_iff_tendsto)).
- **Atoms under Cramér's condition** (Hall, Theorem 2.3): on a nonzero real inner product space, a law satisfying Cramér's condition has, for some `ε > 0`, sample means whose largest atom is at most `exp (-ε n)` ([`exists_pos_iSup_measureReal_pi_mean_eq_le`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/CharacteristicFunction/Cramer/Atoms.html#MeasureTheory.Measure.SatisfiesCramerCondition.exists_pos_iSup_measureReal_pi_mean_eq_le)). The same bound holds for the mass the sum puts on any affine hyperplane.
- **Inconsistency of the bootstrap of the maximum** (Shao–Tu, Example 3.9): for every sample and every normalization, the bootstrap law of the rescaled maximum is at Kolmogorov distance at least `(1 - (1 - 1/n)ᵐ)/2` from any law whose distribution function is continuous at `0` ([`le_kolmogorovDist_bootstrapLaw_max`](https://taucetiproject.org/docs/TauCeti/Statistics/Resampling/Bootstrap/Max.html#TauCeti.le_kolmogorovDist_bootstrapLaw_max)). With `m = n` this is at least `(1 - e⁻¹)/2`.
- **The Kolmogorov form of conditional convergence in law**: for random laws on ℝ and a limit with continuous distribution function, convergence in outer probability in the bounded Lipschitz distance is the same as in the Kolmogorov distance ([`tendstoInLawInProbability_iff_kolmogorovDist`](https://taucetiproject.org/docs/TauCeti/Probability/RandomLaw/KolmogorovDist.html#TauCeti.tendstoInLawInProbability_iff_kolmogorovDist)).

### Notable definitions and infrastructure

- **The Fourier–Stieltjes transform** ([`fourierStieltjes`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Stieltjes.html#TauCeti.fourierStieltjes)), with the Hermite rule `Heₖ φ ↦ (it)ᵏ exp (-t²/2)`. This is what lets signed Edgeworth densities enter the smoothing inequality.
- **The smoothing lemma with the Pólya law**: the real-variable half of Esseen's inequality, with the constant `24/π` ([`abs_le_of_abs_integral_polyaMeasure_le`](https://taucetiproject.org/docs/TauCeti/Probability/Cdf/Smoothing.html#TauCeti.Probability.abs_le_of_abs_integral_polyaMeasure_le)).
- **The resampling kernel** ([`bootstrapKernel`](https://taucetiproject.org/docs/TauCeti/Statistics/Resampling/Bootstrap/Basic.html#TauCeti.bootstrapKernel)), a Markov kernel with its index form. It is identified as the [conditional law of the resample given the data](https://taucetiproject.org/docs/TauCeti/Statistics/Resampling/Bootstrap/Basic.html#TauCeti.condDistrib_snd_fst_bootstrap), a random law in the sense of Layer 1.

### Roadmap coverage

**Layer 1 is done.** **Partial layers:**
- **Layer 2**: 2.1 is done. Of 2.2, only the real-variable smoothing lemma is in, and nothing from 2.3 has landed.
- **Layer 3**: 3.1 is done, including the [characterization of lattice laws](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/CharacteristicFunction/Lattice/Law.html#MeasureTheory.Measure.isLatticeLaw_iff_exists_norm_charFun_eq_one). Of 3.2, the definition, the absolutely continuous component and the atom bound are in. Still missing are the stated corollaries that Cramér's condition excludes lattice laws and singular covariance, and the moment curve.
- **Layer 5**: 5.1, the [tilting identity](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Tilted/SampleMean.html#MeasureTheory.Measure.map_sampleMean_eq_tilted), is done. The saddlepoint density of 5.2 is not.
- **Layer 6**: 6.1 is done. Of 6.5, the atom, the limit `1 - e⁻¹` and the inconsistency theorem are in, but the `m`-out-of-`n` bootstrap is not. Nothing from 6.2–6.4 has landed.
- **Layer 9**: 9.1 and 9.2 are done. The [Amari–Chentsov tensor](https://taucetiproject.org/docs/TauCeti/Statistics/InformationGeometry/Simplex.html#TauCeti.amariChentsov) is defined and invariant, but its uniqueness (9.3) is not proved.

**Untouched:** Layers 4, 7 and 8. The tree index shows no cumulants of a law, Edgeworth polynomials, jackknife variance or subsampling.

## The frontier

- **Esseen's smoothing inequality (2.2)**: what remains is the signed corollary of the inversion theorem [`eq_withDensity_charFunDensity`](https://taucetiproject.org/docs/TauCeti/Analysis/Bochner/CharFun/Inversion.html#MeasureTheory.Measure.eq_withDensity_charFunDensity), and then the bound on the smoothed difference by `π⁻¹ ∫_{-T}^{T} |charFun P - ĝ|/|t|`. The Fourier–Stieltjes transform and the Pólya smoothing lemma are already available.
- **Berry–Esseen and its sharpness (2.3)**: this is blocked only on 2.2. The jump bound that the sharpness statement needs is already in.
- **Bootstrap consistency for the mean (6.2)**: the kernel, its conditional-law identification and the Kolmogorov form of conditional convergence are in place. It also needs Lindeberg–Feller from MathematicalStatisticsAsymptotic.
- **The rest of Cramér's condition (3.2)**: the moment curve `(W, …, W^d)`, plus the corollaries excluding lattice laws and singular covariance. The hyperplane bound already shows that no affine hyperplane carries such a probability law.
- **The Amari–Chentsov tensor (9.3)**: what is missing is that invariant trilinear forms on the standard representation are one-dimensional for `m ≥ 3`, the trilinear analogue of the permutation lemma used for 9.2.
