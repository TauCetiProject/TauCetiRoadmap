<!--tauceti-status:v1 {"roadmap":"RandomProjectionsAndSketching","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760","ts":"2026-12-14T02:32:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"sparse sign law and IsJLEntryLaw (2.1), sign_jl_tail (2.2), jl_finite_set for all three laws (2.3)","state":"untouched"},{"id":"Layer 3","remaining":"3.2: tail bound for the Gaussian trace estimator of a positive semidefinite matrix","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"IsSubspaceEmbedding (5.1) and the sketch-and-solve inequality (5.2)","state":"untouched"}],"readme_sha":"43645946926b1ecd9ea4b3f5319e341dbe7437cfcbaa9719fc5420052d734362","roadmap":"RandomProjectionsAndSketching","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760"}-->
# Status: RandomProjectionsAndSketching

This file documents the status of the RandomProjectionsAndSketching roadmap up until `2255146` (2026-12-14T02:32:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two layers are now complete: the Gaussian Johnson–Lindenstrauss layer, up to the embedding of a finite set, and CountSketch, with its mean and variance. Trace estimation has Hutchinson's identities but not the Gaussian tail bound. Sign and sparse sign matrices, and subspace embeddings with sketch-and-solve, have not begun.

### Named results

- **The Johnson–Lindenstrauss lemma** — for `N` points of `ℝ^d`, `ε > 0` and `k ≥ 4 log N / (ε²/2 − ε³/3)`, some `k × d` matrix keeps every squared distance within the factor `[1 − ε, 1 + ε]` (Dasgupta–Gupta, Theorem 2.1; [`exists_jl_embedding`](https://taucetiproject.org/docs/TauCeti/Probability/RandomProjection/FiniteSet.html#TauCeti.Probability.exists_jl_embedding)).
- **The distributional Johnson–Lindenstrauss lemma for Gaussian matrices** — for a `k × d` matrix with independent standard Gaussian entries, `‖Rx‖²/k` differs from `‖x‖²` by more than `ε‖x‖²` with probability at most `2 exp(−k(ε²/2 − ε³/3)/2)`. It rests on chi-squared tails in the rate-function form of Dasgupta and Gupta ([`gaussian_jl_tail`](https://taucetiproject.org/docs/TauCeti/Probability/RandomProjection/Gaussian.html#TauCeti.Probability.gaussian_jl_tail), [`chiSquared_tail_upper_rate`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/ChiSquared/Tail.html#TauCeti.Probability.chiSquared_tail_upper_rate)).
- **The mean and variance of the squared CountSketch norm** — `E‖Sx‖² = ‖x‖²` under pairwise independent signs, and `Var ‖Sx‖² = (2/k)(‖x‖⁴ − ∑ⱼ xⱼ⁴)` under pairwise independent uniform buckets and 4-wise independent signs (Woodruff, Theorem 14; [`integral_countSketch`](https://taucetiproject.org/docs/TauCeti/Probability/RandomProjectionsAndSketching/CountSketch.html#TauCeti.Probability.integral_countSketch), [`variance_countSketch`](https://taucetiproject.org/docs/TauCeti/Probability/RandomProjectionsAndSketching/CountSketch.html#TauCeti.Probability.variance_countSketch)).
- **Unbiasedness of Hutchinson's estimator** — if the coordinates of `z` are pairwise independent random signs, `E[zᵀAz] = tr A` ([`integral_hutchinson`](https://taucetiproject.org/docs/TauCeti/Probability/RandomProjectionsAndSketching/Hutchinson.html#TauCeti.Probability.integral_hutchinson)).
- **The variance of Hutchinson's estimator** — for symmetric `A` and independent random signs, `zᵀAz` has variance `2(‖A‖_F² − ∑ᵢ Aᵢᵢ²)` (Avron–Toledo, Lemma 1; [`iIndepFun.variance_dotProduct_mulVec_rademacherMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/RandomProjections/Hutchinson.html#ProbabilityTheory.iIndepFun.variance_dotProduct_mulVec_rademacherMeasure)).

### Notable definitions and infrastructure

- **Gaussian projections are Gaussian** — the coordinates of `Rx` are independent with law `N(0, ‖x‖²)`, so `‖Rx‖²` is `‖x‖²` times a chi-squared variable. This reduces every Gaussian-sketch question to chi-squared tails ([`hasLaw_mulVec_pi_gaussianReal`](https://taucetiproject.org/docs/TauCeti/Probability/RandomProjection/Gaussian.html#TauCeti.Probability.hasLaw_mulVec_pi_gaussianReal)).
- **The union bound for a sketch of a finite set** — stated for a random `k × d` matrix rather than a Gaussian one, so it is ready for the finite-set lemma for sign and sparse sign matrices ([`measureReal_exists_jl_deviation_le`](https://taucetiproject.org/docs/TauCeti/Probability/RandomProjection/FiniteSet.html#TauCeti.Probability.measureReal_exists_jl_deviation_le)).
- **Moments of `m`-wise independent signs** — the CountSketch hypotheses on signs and buckets come with a moment rule: a product of at most `m` signs has mean one when every index occurs an even number of times, and zero otherwise. This is what the variance computation runs on ([`HasKWiseIndepSigns.integral_multiset_prod`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Rademacher/Basic.html#TauCeti.Probability.HasKWiseIndepSigns.integral_multiset_prod)).

### Roadmap coverage

Layer 1 (Gaussian projections) and Layer 4 (CountSketch) are done: chi-squared tails, the distributional lemma and the finite-set embedding in the first, and the matrix, its hypotheses and both moment identities in the second. Layer 3 (trace estimators) is partial. Hutchinson's identities of 3.1 are complete, with the mean in a stronger form that needs only pairwise independence, but the Gaussian tail bound of 3.2 is absent. Layer 2 (sign and sparse sign projections) and Layer 5 (subspace embeddings and sketch-and-solve) are untouched: the index holds no sparse sign law, `IsJLEntryLaw`, `sign_jl_tail`, `jl_finite_set`, `IsSubspaceEmbedding` or sketch-and-solve inequality.

## The frontier

- **Sketch-and-solve (Layer 5)** — define `IsSubspaceEmbedding` and prove the `(1 + ε)/(1 − ε)` residual inequality. The argument is a chain of three inequalities and depends on no other layer.
- **The Gaussian trace estimator tail (3.2)** — for positive semidefinite `A`, bound the moment generating function of `zᵀAz` by that of `tr A` times a `χ²₁` variable, then reuse the computations of 1.1 and 1.2. The exact moment generating function of a Gaussian quadratic form is already available ([`mgf_inner_toEuclideanLin_stdGaussian`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/QuadraticForm/Basic.html#TauCeti.Probability.mgf_inner_toEuclideanLin_stdGaussian)).
- **The sparse sign law (2.1)** — define `sparseSignMeasure` and `IsJLEntryLaw`, and compute the even moments `3^(m−1)`.
- **The distributional lemma for sign and sparse sign matrices (2.2)** — for random signs, the comparison `E Q^(2m) ≤ (2m − 1)!!` is Khintchine's inequality with the Gaussian constant, which is already proved ([`integral_norm_sum_smul_pow_le_doubleFactorial_mul`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Rademacher/Khintchine.html#TauCeti.Probability.integral_norm_sum_smul_pow_le_doubleFactorial_mul)). The sparse sign case still needs its own moment comparison. Both cases then need the exponential series bound and the lower-tail estimate.
- **Finite sets for all three laws (2.3)** — once 2.2 is in place, this should follow from the existing union bound, using the `n^(−β)` failure probability.
