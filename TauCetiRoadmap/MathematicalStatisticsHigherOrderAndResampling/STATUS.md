<!--tauceti-status:v1 {"roadmap":"MathematicalStatisticsHigherOrderAndResampling","to_sha":"c3634970602cfda496efbee292a0eebe0784534c","ts":"2026-12-15T19:26:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Esseen's smoothing inequality in characteristic-function form (2.2); Berry–Esseen, its i.i.d. form and sharpness (2.3)","state":"partial"},{"id":"Layer 3","remaining":"Cramér's condition: nonlattice and nonsingular-covariance consequences, the moment curve, the exponential atom bound (3.2)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"the saddlepoint density and the saddlepoint approximation with relative error O(1/n) (5.2)","state":"partial"},{"id":"Layer 6","remaining":"consistency for the mean and the empirical process, the bootstrap delta method and its failure, the sample maximum (6.2–6.5)","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"uniqueness of the invariant trilinear form: the Amari–Chentsov tensor (9.3)","state":"partial"}],"readme_sha":"13c8d02e8935264612de859678b0e2e1c97c2dbda8dabeab261ec6b6c219b883","roadmap":"MathematicalStatisticsHigherOrderAndResampling","to_sha":"c3634970602cfda496efbee292a0eebe0784534c"}-->
# Status: MathematicalStatisticsHigherOrderAndResampling

This file documents the status of the MathematicalStatisticsHigherOrderAndResampling roadmap up until `c363497` (2026-12-15T19:26:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (distances and conditional laws) is done. Čencov's theorem for invariant bilinear forms is proved, which leaves only the trilinear case open in Layer 9. Layers 2, 3, 5 and 6 each have their first subsection in place but none of their limit theorems: no smoothing inequality in Fourier form, no Berry–Esseen, no saddlepoint approximation and no bootstrap consistency. Nothing has landed for Edgeworth expansions (Layer 4), the jackknife, subsampling and empirical likelihood (Layer 7), or the studentized bootstrap (Layer 8).

### Named results

- **Čencov's theorem**: a family of bilinear forms on the probability simplices that is continuous in the base point and invariant under all congruent embeddings is, on tangent vectors, one constant multiple of the Fisher–Rao metric in every dimension ([`exists_eq_smul_fisherRao_of_invariant`](https://taucetiproject.org/docs/TauCeti/Statistics/InformationGeometry/Chentsov.html#TauCeti.exists_eq_smul_fisherRao_of_invariant)). The constant is positive for metrics ([`exists_pos_eq_smul_fisherRao_of_invariant_metric`](https://taucetiproject.org/docs/TauCeti/Statistics/InformationGeometry/Chentsov.html#TauCeti.exists_pos_eq_smul_fisherRao_of_invariant_metric)).
- **Pólya's theorem**: when the limit law on ℝ has a continuous distribution function, weak convergence along a countably generated filter is the same as convergence in the Kolmogorov distance ([`tendsto_kolmogorovDist_iff_tendsto`](https://taucetiproject.org/docs/TauCeti/Probability/Cdf/Polya.html#MeasureTheory.ProbabilityMeasure.tendsto_kolmogorovDist_iff_tendsto)).
- **The Kolmogorov form of conditional convergence in law**: for random laws on ℝ and a limit with continuous distribution function, convergence in outer probability in the bounded Lipschitz distance is the same as in the Kolmogorov distance ([`tendstoInLawInProbability_iff_kolmogorovDist`](https://taucetiproject.org/docs/TauCeti/Probability/RandomLaw/KolmogorovDist.html#TauCeti.tendstoInLawInProbability_iff_kolmogorovDist)). The same holds outer almost surely ([`tendstoInLawAlmostSurely_iff_ae_tendsto_kolmogorovDist`](https://taucetiproject.org/docs/TauCeti/Probability/RandomLaw/KolmogorovDist.html#TauCeti.tendstoInLawAlmostSurely_iff_ae_tendsto_kolmogorovDist)).
- **The characterization of lattice laws**: a law on ℝ is lattice exactly when its characteristic function has modulus one at some nonzero frequency ([`isLatticeLaw_iff_exists_norm_charFun_eq_one`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/CharacteristicFunction/Lattice/Law.html#MeasureTheory.Measure.isLatticeLaw_iff_exists_norm_charFun_eq_one)). For a nonlattice law this gives a bound `c < 1` on every band `δ ≤ |t| ≤ T` ([`exists_lt_one_norm_charFun_le_of_not_isLatticeLaw`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/CharacteristicFunction/Lattice/Law.html#MeasureTheory.Measure.exists_lt_one_norm_charFun_le_of_not_isLatticeLaw)).
- **The tilting identity for a sample mean**: the law of the sample mean under `Pⁿ` is the factor `exp (n (K(s) - s y))` times its law under the tilted law ([`map_sampleMean_eq_tilted`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Tilted/SampleMean.html#MeasureTheory.Measure.map_sampleMean_eq_tilted)).

### Notable definitions and infrastructure

- **The Fourier–Stieltjes transform** of an integrable function ([`fourierStieltjes`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Stieltjes.html#TauCeti.fourierStieltjes)). It comes with the Hermite rule `Heₖ φ ↦ (it)ᵏ exp (-t²/2)` ([`fourierStieltjes_hermite_mul_gaussianPDFReal`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Hermite/FourierStieltjes.html#TauCeti.fourierStieltjes_hermite_mul_gaussianPDFReal)), which is what lets signed Edgeworth densities enter the smoothing inequality.
- **The smoothing lemma with the Pólya law**: this is the real-variable half of Esseen's inequality, with the constant `24/π` ([`abs_le_of_abs_integral_polyaMeasure_le`](https://taucetiproject.org/docs/TauCeti/Probability/Cdf/Smoothing.html#TauCeti.Probability.abs_le_of_abs_integral_polyaMeasure_le)).
- **The resampling kernel** ([`bootstrapKernel`](https://taucetiproject.org/docs/TauCeti/Statistics/Resampling/Bootstrap.html#TauCeti.bootstrapKernel)), a Markov kernel with its index form. The bootstrap law is shown to be the conditional law of the resample given the data ([`condDistrib_snd_fst_bootstrap`](https://taucetiproject.org/docs/TauCeti/Statistics/Resampling/Bootstrap.html#TauCeti.condDistrib_snd_fst_bootstrap)), a random law in the sense of Layer 1.

### Roadmap coverage

**Layer 1 is done.** This corrects the earlier reports, which listed parts of it as open. All of the following are in the tree: the [bound by half the total variation](https://taucetiproject.org/docs/TauCeti/Probability/Cdf/KolmogorovDist.html#ProbabilityTheory.kolmogorovDist_le_tvDist_div_two), the rational supremum and measurability, [invariance under increasing homeomorphisms](https://taucetiproject.org/docs/TauCeti/Probability/Cdf/KolmogorovDist.html#ProbabilityTheory.kolmogorovDist_map_orderIso), the [jump bound](https://taucetiproject.org/docs/TauCeti/Probability/Cdf/KolmogorovDist.html#ProbabilityTheory.measureReal_singleton_div_two_le_kolmogorovDist), the [bounded Lipschitz distance](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/BoundedLipschitzDist.html#MeasureTheory.boundedLipschitzDist) with its [uniform modulus](https://taucetiproject.org/docs/TauCeti/Probability/Cdf/BoundedLipschitzDist.html#ProbabilityTheory.exists_pos_forall_kolmogorovDist_lt_boundedLipschitzDist_lt), and both modes of conditional convergence.

**Partial layers:**
- **Layer 2**: 2.1 is done. Of 2.2, only the real-variable smoothing lemma is in. Nothing from 2.3 has landed.
- **Layer 3**: 3.1 is done. Of 3.2, the definition and the absolutely continuous component are in. Missing are its consequences (nonlattice, nonsingular covariance), the moment curve and the atom bound.
- **Layer 5**: 5.1 is done, but the saddlepoint density of 5.2 is not.
- **Layer 6**: 6.1 is done, but 6.2–6.5 are not.
- **Layer 9**: 9.1 and 9.2 are done, but 9.3 is not.

**Untouched:** Layers 4, 7 and 8. The tree has no cumulants of a law, Edgeworth polynomials, jackknife variance or subsampling.

## The frontier

- **Esseen's smoothing inequality (2.2)**: the Fourier–Stieltjes transform and the Pólya smoothing lemma are both available. What remains is the signed corollary of the inversion theorem [`eq_withDensity_charFunDensity`](https://taucetiproject.org/docs/TauCeti/Analysis/Bochner/CharFun/Inversion.html#MeasureTheory.Measure.eq_withDensity_charFunDensity) and the bound of the smoothed difference by `π⁻¹ ∫_{-T}^{T} |charFun P - ĝ|/|t|`.
- **Berry–Esseen and its sharpness (2.3)**: this is blocked only on 2.2. The jump bound that the sharpness statement needs is already in.
- **The Amari–Chentsov tensor (9.3)**: the splitting embeddings and the density of rational points carry over from 9.2. The missing step is that invariant trilinear forms on the standard representation are one-dimensional for `m ≥ 3`, with the analogue for trilinear forms of the permutation lemma used for 9.2.
- **The rest of Cramér's condition (3.2)**: the proof that it excludes lattice laws, the moment curve `(W, …, W^d)`, and the exponentially small atoms of the sample mean.
- **Bootstrap consistency for the mean (6.2)**: the kernel, its identification as a conditional law and the Kolmogorov form of conditional convergence are all in place. The consistency theorem itself is the next target.
