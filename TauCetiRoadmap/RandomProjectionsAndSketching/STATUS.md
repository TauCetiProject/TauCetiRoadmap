<!--tauceti-status:v1 {"roadmap":"RandomProjectionsAndSketching","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"sparse sign law and IsJLEntryLaw (2.1), sign_jl_tail (2.2), jl_finite_set with failure probability n^(−β) for all three laws (2.3)","state":"untouched"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"43645946926b1ecd9ea4b3f5319e341dbe7437cfcbaa9719fc5420052d734362","roadmap":"RandomProjectionsAndSketching","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: RandomProjectionsAndSketching

This file documents the status of the RandomProjectionsAndSketching roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Four of the five layers are complete: Gaussian projections up to the embedding of a finite set, trace estimators with Hutchinson's identities and the Gaussian tail bound, CountSketch with its mean and variance, and subspace embeddings with sketch-and-solve. Sign and sparse sign projections (Layer 2) have not begun.

### Named results

- **The Johnson–Lindenstrauss lemma** — for `N` points of `ℝ^d`, `ε > 0` and `k ≥ 4 log N / (ε²/2 − ε³/3)`, some `k × d` matrix keeps every squared distance within the factor `[1 − ε, 1 + ε]` (Dasgupta–Gupta, Theorem 2.1; [`exists_jl_embedding`](https://taucetiproject.org/docs/TauCeti/Probability/RandomProjection/FiniteSet.html#TauCeti.Probability.exists_jl_embedding)).
- **The distributional Johnson–Lindenstrauss lemma for Gaussian matrices** — for a `k × d` matrix with independent standard Gaussian entries, `‖Rx‖²/k` differs from `‖x‖²` by more than `ε‖x‖²` with probability at most `2 exp(−k(ε²/2 − ε³/3)/2)` ([`gaussian_jl_tail`](https://taucetiproject.org/docs/TauCeti/Probability/RandomProjection/Gaussian.html#TauCeti.Probability.gaussian_jl_tail)).
- **The Gaussian trace estimator** — for positive semidefinite `A` and `k` independent standard Gaussian probes, the average of the `zᵢᵀAzᵢ` differs from `tr A` by more than `ε tr A` with probability at most `2 exp(−k(ε²/2 − ε³/3)/2)` (compare Avron–Toledo, Theorem 10; [`gaussian_trace_estimator_tail`](https://taucetiproject.org/docs/TauCeti/Probability/RandomProjection/TraceEstimator.html#TauCeti.Probability.gaussian_trace_estimator_tail)).
- **Sketch-and-solve** — if `S` is an `ε`-subspace embedding, `ε < 1`, of the span of the columns of `A` and of `b`, any minimiser of `‖S(Ax − b)‖²` over `C` has `‖Ax − b‖²` within the factor `(1 + ε)/(1 − ε)` of its least value on `C` (Woodruff, Theorem 21; [`sketch_and_solve`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SubspaceEmbedding.html#Matrix.IsSubspaceEmbedding.sketch_and_solve)).
- **The mean and variance of the squared CountSketch norm** — `E‖Sx‖² = ‖x‖²` under pairwise independent signs, and `Var ‖Sx‖² = (2/k)(‖x‖⁴ − ∑ⱼ xⱼ⁴)` under pairwise independent uniform buckets and 4-wise independent signs (Woodruff, Theorem 14; [`integral_countSketch`](https://taucetiproject.org/docs/TauCeti/Probability/RandomProjectionsAndSketching/CountSketch.html#TauCeti.Probability.integral_countSketch), [`variance_countSketch`](https://taucetiproject.org/docs/TauCeti/Probability/RandomProjectionsAndSketching/CountSketch.html#TauCeti.Probability.variance_countSketch)).

### Notable definitions and infrastructure

- **Gaussian projections are Gaussian** — the coordinates of `Rx` are independent with law `N(0, ‖x‖²)`, which turns every Gaussian-sketch question into a chi-squared tail ([`hasLaw_mulVec_pi_gaussianReal`](https://taucetiproject.org/docs/TauCeti/Probability/RandomProjection/Gaussian.html#TauCeti.Probability.hasLaw_mulVec_pi_gaussianReal)).
- **Chi-squared tails under a dominated moment generating function** — the Johnson–Lindenstrauss tails hold for any variable whose moment generating function is at most that of `τ` times a `χ²ₖ` variable. The trace estimator uses this, and the upper tail of the sign-matrix lemma should be able to as well ([`measureReal_one_add_mul_ge_le_exp_of_mgf_le`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/ChiSquared/Tail.html#TauCeti.Probability.measureReal_one_add_mul_ge_le_exp_of_mgf_le)).
- **The union bound for a sketch of a finite set** — stated for an arbitrary random `k × d` matrix, so it is ready for the finite-set lemma for sign and sparse sign matrices ([`measureReal_exists_jl_deviation_le`](https://taucetiproject.org/docs/TauCeti/Probability/RandomProjection/FiniteSet.html#TauCeti.Probability.measureReal_exists_jl_deviation_le)).

### Roadmap coverage

Layers 1, 3, 4 and 5 are done. Layer 1 has the chi-squared tails, the distributional lemma and the finite-set embedding. Layer 3 has Hutchinson's [mean](https://taucetiproject.org/docs/TauCeti/Probability/RandomProjectionsAndSketching/Hutchinson.html#TauCeti.Probability.integral_hutchinson) and [variance](https://taucetiproject.org/docs/TauCeti/Probability/RandomProjections/Hutchinson.html#ProbabilityTheory.iIndepFun.variance_dotProduct_mulVec_rademacherMeasure) (3.1) and the Gaussian tail bound (3.2). Layer 4 has the CountSketch matrix, its hypotheses and both moment identities. Layer 5 has [`IsSubspaceEmbedding`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SubspaceEmbedding.html#Matrix.IsSubspaceEmbedding) (5.1) and sketch-and-solve (5.2). Layer 2 is untouched: the index holds no sparse sign law, no `IsJLEntryLaw`, no `sign_jl_tail` and no `jl_finite_set`. The Gaussian finite-set statement with failure probability `n^(−β)`, which 2.3 covers along with the other two laws, is also absent; only the existence form is proved.

## The frontier

- **The sparse sign law (2.1)** — define `sparseSignMeasure` (mass `1/6` at `±√3`, `2/3` at `0`) and `IsJLEntryLaw`, and prove the moments: mean `0`, variance `1`, fourth moment `3`, and even moments `3^(m−1)`.
- **The distributional lemma for sign and sparse sign matrices (2.2)** — for random signs, the comparison `E Q^(2m) ≤ (2m − 1)!!` is Khintchine's inequality with the Gaussian constant, which is already proved ([`integral_norm_sum_smul_pow_le_doubleFactorial_mul`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Rademacher/Khintchine.html#TauCeti.Probability.integral_norm_sum_smul_pow_le_doubleFactorial_mul)). The sparse sign case needs its own comparison, which depends on 2.1. Both cases then need the exponential series bound `E exp(hQ²) ≤ (1 − 2h)^(−1/2)` and the separate lower-tail estimate `E exp(−hQ²) ≤ 1 − h + 3h²/2`.
- **Finite sets for all three laws (2.3)** — once 2.2 is in place, this should follow from the existing union bound with the `n^(−β)` failure probability. The Gaussian case could be done now from Layer 1.
