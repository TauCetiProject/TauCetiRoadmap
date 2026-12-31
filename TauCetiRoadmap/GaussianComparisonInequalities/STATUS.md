<!--tauceti-status:v1 {"roadmap":"GaussianComparisonInequalities","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"the Gaussian-width bound 5.2 and the smallest-singular-value bound 5.3; 5.1 and the chi-mean monotonicity needed for 5.3 are proved","state":"partial"}],"readme_sha":"2d6021b908b021e5520b0c63346470fe23cbff917feff01c51ba4933a541d38f","roadmap":"GaussianComparisonInequalities","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: GaussianComparisonInequalities

This file documents the status of the GaussianComparisonInequalities roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Four of the five layers are done: Gaussian interpolation, Slepian's lemma with the Sudakov–Fernique inequality, Gordon's min–max comparison, and Sudakov's minoration. Layer 5 is partial. The operator-norm bound for Gaussian matrices is proved, but the Gaussian-width bound and the smallest-singular-value bound are not.

### Named results

- **Gordon's inequality** — for two centred Gaussian families arranged in rows, with equal variances, where the first has smaller increments within rows and larger ones across rows, the first is less likely to have `minᵤ maxₜ X(u, t) ≥ τ` for every real `τ`. The same comparison holds for the expected min–max ([`gordon`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Gordon.html#TauCeti.Probability.gordon), [`gordon_integral`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Gordon.html#TauCeti.Probability.gordon_integral)).
- **The operator norm of a Gaussian matrix** — an `m × n` matrix with independent standard Gaussian entries has `E‖G‖ ≤ √m + √n`. It is also proved in the [sharper form](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrices/Ginibre/OperatorNorm.html#TauCeti.Probability.integral_l2_opNorm_toMatrix_le_integral_norm_add_integral_norm) `E‖G‖ ≤ aₘ + aₙ` ([`integral_l2_opNorm_toMatrix_le`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrices/Ginibre/OperatorNorm.html#TauCeti.Probability.integral_l2_opNorm_toMatrix_le)).
- **The Sudakov–Fernique inequality** — if the increments of `N(0, S)` are at most those of `N(0, T)`, its expected maximum is at most that of `N(0, T)`, with no hypothesis on the variances ([`Matrix.PosSemidef.sudakov_fernique`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/SudakovFernique.html#Matrix.PosSemidef.sudakov_fernique)).
- **Slepian's lemma** — under equal variances, dominated increments mean that, for every real `τ`, the first vector is less likely to have a coordinate reaching `τ` ([`slepian`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Slepian.html#TauCeti.Probability.slepian)).
- **Sudakov's minoration** — a centred Gaussian vector whose increments are all at least `ε²` has expected maximum at least `c ε √(log n)`, for an absolute constant `c` ([`Matrix.PosSemidef.sudakov_minoration`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/SudakovMinoration.html#Matrix.PosSemidef.sudakov_minoration)).

### Notable definitions and infrastructure

- **The Gaussian comparison principle.** If `∑ᵢⱼ (S − T)ᵢⱼ ∂ᵢ∂ⱼ f ≥ 0` everywhere, then `∫ f dN(0, T) ≤ ∫ f dN(0, S)`. Every comparison inequality of the roadmap runs through it. It is derived from the Gaussian interpolation formula and allows singular covariances ([`integral_le_integral_multivariateGaussian_of_sum_nonneg`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Interpolation.html#TauCeti.Probability.integral_le_integral_multivariateGaussian_of_sum_nonneg)).
- **Smoothed tail and min–max events.** Products of smooth cutoffs approximate the indicator of `max ≥ τ` and of `minᵤ maxₜ ≥ τ`, and their integrals [converge to the measure of the min–max event](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/SmoothTransition/Product.html#MeasureTheory.Measure.tendsto_integral_prod_one_sub_prod_smoothTransition). Sign lemmas check that these cutoffs satisfy the hypothesis of the comparison principle. This machinery turns comparisons of smooth expectations into Slepian's and Gordon's tail inequalities.
- **The chi-mean gap.** The gap `√k − aₖ` between the square root of the dimension and the mean length of a standard Gaussian vector [does not increase for `k ≥ 1`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Chi/Gaussian.html#TauCeti.Probability.sqrt_finrank_sub_sqrt_finrank_le_integral_norm_stdGaussian_sub). The proof uses a sharpened Gautschi bound on `Γ(x + 1)/Γ(x + 1/2)`. This is the step that turns `aₘ − aₙ` into `√m − √n` in 5.3, and the roadmap's sources do not supply it.

### Roadmap coverage

Layers 1 through 4 are done: the interpolation formula and comparison principle (1.1, 1.2), Slepian's lemma and Sudakov–Fernique (2.1, 2.2), Gordon's inequality in tail and expectation form (3.1, 3.2), and Sudakov's minoration (4.1). Layer 5 is partial. The reshaping [`toMatrix`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/RowMajor.html#EuclideanSpace.toMatrix) and the operator-norm bound 5.1 are done. A search of the tree finds no Gaussian-width lower bound on `E inf_{u ∈ K} ‖G u‖` (5.2) and no smallest-singular-value bound (5.3). The monotonicity lemma that 5.3 needs is proved.

## The frontier

- **Gordon's bound on a subset of the sphere (5.2)** — prove `aₘ − w(K) ≤ E inf_{u ∈ K} ‖G u‖` for nonempty `K ⊆ Sⁿ⁻¹`. Its prerequisites are in the tree: Gordon's inequality for expectations, `toMatrix`, and a Gaussian width [`Set.gaussianWidth`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Width.html#Set.gaussianWidth). What remains is the comparison of `⟨g, u⟩ + ⟨h, v⟩` with `⟨G u, v⟩ + γ` on finite sets, and the passage from finite sets to `K` and the sphere. The operator-norm proof's `η`-net route may serve for the second.
- **The smallest singular value `E s_min ≥ √m − √n` (5.3)** — blocked only on 5.2. The chi-mean monotonicity is proved, and the tree identifies the [width of a subspace's unit sphere](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Width.html#Submodule.gaussianWidth_inter_sphere) with a mean Gaussian norm, which gives `w(Sⁿ⁻¹) = aₙ`. With 5.2 in hand, what remains is a short deduction, plus the case `m < n`.
