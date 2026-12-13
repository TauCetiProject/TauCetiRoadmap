<!--tauceti-status:v1 {"roadmap":"RandomProjectionsAndSketching","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.3: existence of a Johnson–Lindenstrauss embedding of a finite set (exists_jl_embedding)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"3.2: tail bound for the Gaussian trace estimator of a positive semidefinite matrix","state":"partial"},{"id":"Layer 4","remaining":"4.2: mean and variance of the squared CountSketch norm","state":"partial"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"43645946926b1ecd9ea4b3f5319e341dbe7437cfcbaa9719fc5420052d734362","roadmap":"RandomProjectionsAndSketching","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: RandomProjectionsAndSketching

This file documents the status of the RandomProjectionsAndSketching roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Gaussian half of the Johnson–Lindenstrauss story is proved in distributional form, and only the finite-set embedding is missing from Layer 1. Hutchinson's mean and variance identities are complete, but the Gaussian trace tail bound is not. CountSketch has its definitions but none of its moment theorems. Sign and sparse sign matrices, and subspace embeddings with sketch-and-solve, have not begun.

### Named results

- **The distributional Johnson–Lindenstrauss lemma for Gaussian matrices** — for a `k × d` matrix with independent standard Gaussian entries and any `x`, `‖Rx‖²/k` differs from `‖x‖²` by more than `ε‖x‖²` with probability at most `2 exp(−k(ε²/2 − ε³/3)/2)` ([`gaussian_jl_tail`](https://taucetiproject.org/docs/TauCeti/Probability/RandomProjection/Gaussian.html#TauCeti.Probability.gaussian_jl_tail)).
- **Chi-squared tails in rate-function form** — for `Z` chi-squared with `k` degrees of freedom, `P(Z ≥ βk)` for `β ≥ 1` and `P(Z ≤ βk)` for `β ≤ 1` are at most `exp(−k(β − 1 − log β)/2)`, the optimised Chernoff bound of Dasgupta and Gupta ([`chiSquared_tail_upper_rate`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/ChiSquared/Tail.html#TauCeti.Probability.chiSquared_tail_upper_rate), [`chiSquared_tail_lower_rate`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/ChiSquared/Tail.html#TauCeti.Probability.chiSquared_tail_lower_rate)).
- **Unbiasedness of Hutchinson's estimator** — if the coordinates of `z` are pairwise independent random signs, `E[zᵀAz] = tr A` ([`integral_hutchinson`](https://taucetiproject.org/docs/TauCeti/Probability/RandomProjectionsAndSketching/Hutchinson.html#TauCeti.Probability.integral_hutchinson)).
- **The variance of Hutchinson's estimator** — for symmetric `A` and independent random signs, `zᵀAz` has variance twice the sum of the squared off-diagonal entries, that is `2(‖A‖_F² − ∑ᵢ Aᵢᵢ²)` (Avron–Toledo, Lemma 1; [`iIndepFun.variance_dotProduct_mulVec_rademacherMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/RandomProjections/Hutchinson.html#ProbabilityTheory.iIndepFun.variance_dotProduct_mulVec_rademacherMeasure)).

### Notable definitions and infrastructure

- **Gaussian projections are Gaussian** — the coordinates of `Rx` are independent with law `N(0, ‖x‖²)`, so `‖Rx‖²` is `‖x‖²` times a chi-squared variable. This reduces every Gaussian-sketch question to chi-squared tails, and the trace estimator tail bound will rely on the same reduction ([`hasLaw_mulVec_pi_gaussianReal`](https://taucetiproject.org/docs/TauCeti/Probability/RandomProjection/Gaussian.html#TauCeti.Probability.hasLaw_mulVec_pi_gaussianReal), [`hasLaw_mulVec_dotProduct_self`](https://taucetiproject.org/docs/TauCeti/Probability/RandomProjection/Gaussian.html#TauCeti.Probability.hasLaw_mulVec_dotProduct_self)).
- **The CountSketch matrix** — the `k × d` matrix whose column `j` holds the sign `σ j` in bucket row `h j`, together with the formula for each output coordinate as a signed bucket sum ([`countSketchMatrix`](https://taucetiproject.org/docs/TauCeti/Probability/RandomProjectionsAndSketching/CountSketch.html#TauCeti.Probability.countSketchMatrix)).
- **Hash-function hypotheses** — `m`-wise independent Rademacher signs and pairwise independent uniform buckets, stated as properties rather than constructed families. They are exactly what the CountSketch mean and variance identities need ([`HasKWiseIndepSigns`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Rademacher/Basic.html#TauCeti.Probability.HasKWiseIndepSigns), [`HasPairwiseUniformBuckets`](https://taucetiproject.org/docs/TauCeti/Probability/RandomProjectionsAndSketching/CountSketch.html#TauCeti.Probability.HasPairwiseUniformBuckets)).

### Roadmap coverage

Layer 1 (Gaussian projections) is done through 1.2. Both the chi-squared tails of 1.1 and the distributional lemma of 1.2 are proved, but the existence of an embedding of a finite set (1.3) is not. Layer 3 (trace estimators) has 3.1 complete, with the mean in a slightly stronger form that needs only pairwise independence, while the Gaussian tail bound of 3.2 is absent. Layer 4 (CountSketch) has 4.1 complete, with the matrix and both hypotheses, but neither moment identity of 4.2 has landed. Layer 2 (sign and sparse sign projections) and Layer 5 (subspace embeddings and sketch-and-solve) are untouched.

## The frontier

- **Embedding a finite set (1.3)** — `exists_jl_embedding` needs only a union bound over pairs on top of the Gaussian distributional lemma, plus the trivial zero-matrix case for `ε ≥ 1`.
- **CountSketch mean and variance (4.2)** — `E‖Sx‖² = ‖x‖²` under pairwise independent signs and `Var ‖Sx‖² = (2/k)(‖x‖⁴ − ∑ⱼ xⱼ⁴)` under 4-wise independent signs. The matrix, the hypotheses and the collision probability of two distinct columns are already in place.
- **Sketch-and-solve (Layer 5)** — define `IsSubspaceEmbedding` and prove the `(1 + ε)/(1 − ε)` residual inequality. The argument is elementary and depends on no other layer.
- **The Gaussian trace estimator tail (3.2)** — for positive semidefinite `A`, compare the moment generating function of `zᵀAz` with that of `tr A` times a `χ²₁` variable through the eigenvalues, then reuse the chi-squared computation and logarithm estimates of Layer 1.
- **Sign and sparse sign matrices (Layer 2)** — define the sparse sign law and `IsJLEntryLaw`, compare even moments with Gaussian ones to get `sign_jl_tail`, and then prove the finite-set lemma `jl_finite_set` for all three laws.
