<!--tauceti-status:v1 {"roadmap":"ChernoffBoundsForBoundedSums","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175","ts":"2026-12-15T13:40:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"state 2.1 for HasPoissonUpperMGF with the δ²/(2+δ) and δ²/3 exponents; the far tail 2^(-R) beyond the binomial case","state":"partial"},{"id":"Layer 3","remaining":"state 3.1 for HasPoissonLowerMGF; the quadratic tail exp(-δ²m/2) for every δ ≥ 0","state":"partial"},{"id":"Layer 4","remaining":"Hoeffding's klBin tails for independent sums and under the Panconesi–Srinivasan condition","state":"untouched"},{"id":"Layer 5","remaining":"Hoeffding's convex comparison of sampling without and with replacement, then the Poisson moment bounds for the sample sum","state":"untouched"},{"id":"Layer 6","remaining":"the set-balancing bound via the sub-Gaussian linear-form tail and a union bound over rows","state":"untouched"}],"readme_sha":"b5a6f6aeb1a7d5e7888ec192ed101c0752353526b431e2d9c494a91e92b73d4f","roadmap":"ChernoffBoundsForBoundedSums","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175"}-->
# Status: ChernoffBoundsForBoundedSums

This file documents the status of the ChernoffBoundsForBoundedSums roadmap up until `414a5ac` (2026-12-15T13:40:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done. Both sources of Poisson moment bounds that do not involve sampling are in the tree: independent sums and the Panconesi–Srinivasan condition. The tail layers are partial, because only the exact Chernoff forms exist, stated under a bare moment-generating-function hypothesis. The relative-entropy form, sampling without replacement and set balancing have not begun.

### Named results

- **The moment bound for independent bounded sums** — for independent `[0, 1]`-valued `Xᵢ` with means `pᵢ`, `E exp(tS) ≤ ∏ (1 + pᵢ(eᵗ − 1))` for every real `t`, so the sum is dominated by a Poisson law with mean `∑ pᵢ`; [`iIndepFun.mgf_sum_le_prod_of_mem_Icc`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Poisson/MGF.html#ProbabilityTheory.iIndepFun.mgf_sum_le_prod_of_mem_Icc).
- **The Panconesi–Srinivasan bound** — the same product bound for `t ≥ 0` without independence, assuming only `E ∏_{i ∈ T} Xᵢ ≤ ∏_{i ∈ T} qᵢ` for every index set `T`; it is proved under any finite measure; [`mgf_sum_le_prod_of_cylinder`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Poisson/MGF.html#TauCeti.Probability.mgf_sum_le_prod_of_cylinder).
- **The exact Chernoff tails** — if the moment generating function is at most `exp(m(eˢ − 1))` on the relevant half-line, then the [upper tail](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Poisson/Chernoff.html#TauCeti.Probability.measureReal_ge_le_rpow_mul_exp_of_mgf_le) (for `0 ≤ m ≤ t`) and the [lower tail](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Poisson/Chernoff.html#TauCeti.Probability.measureReal_le_le_rpow_mul_exp_of_mgf_le) (for `0 ≤ t ≤ m`) are bounded in the `(m/t)^t e^{t−m}` form. These are the first bounds of 2.1 and 3.1 after the substitution `t = (1 ± δ)m`. They were in the tree before this roadmap's first work.

### Notable definitions and infrastructure

- **The Poisson moment predicates** [`HasPoissonUpperMGF`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Poisson/MGF.html#TauCeti.Probability.HasPoissonUpperMGF) and [`HasPoissonLowerMGF`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Poisson/MGF.html#TauCeti.Probability.HasPoissonLowerMGF) carry the integrability of `exp(tS)` together with the bound. They also have the monotonicity in `m` and the consequence `μ(Ω) ≤ 1` that the Conventions call for. Every later tail bound is meant to consume them, whatever the source of the bound.
- **The one-variable Bernoulli comparison** [`mgf_le_one_add_integral_mul_of_mem_Icc`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Bounded.html#TauCeti.Probability.mgf_le_one_add_integral_mul_of_mem_Icc) gives `E exp(tX) ≤ 1 + (E X)(eᵗ − 1)` under any measure of mass at most `1`. It is the convexity step that Layer 1 rests on.

### Roadmap coverage

Layer 1 is done: 1.1 and 1.2 are in the tree under the roadmap's own names. Layers 2 and 3 are partial. Their exact forms exist, but under a raw hypothesis on the moment generating function rather than the predicates. No simplified exponent was found in the tree index: not `exp(−δ²m/(2 + δ))`, `exp(−δ²m/3)` or `exp(−δ²m/2)`. The far tail `2^(−R)` exists only for binomial laws ([`binomial_real_Ici_le_half_pow`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Binomial/Chernoff.html#TauCeti.Probability.binomial_real_Ici_le_half_pow)). Layers 4, 5 and 6 are untouched. The index holds no tail bound in terms of `klBin`, no comparison of convex means with and without replacement, and no set-balancing bound.

## The frontier

- **The multiplicative tails for the predicates (2.1, 3.1)** — restate the existing exact tails for `HasPoissonUpperMGF` and `HasPoissonLowerMGF`, including the cases `m < 0` and `δ = 1`. Then derive `exp(−δ²m/(2 + δ))` and the `δ ≤ 1` form `exp(−δ²m/3)` from `log(1 + δ) ≥ 2δ/(2 + δ)`.
- **The quadratic lower tail (3.2)** — `P(S ≤ (1 − δ)m) ≤ exp(−δ²m/2)` for every `δ ≥ 0`. This needs 3.1 and the inequality `(1 − δ)log(1 − δ) ≥ −δ + δ²/2`; for `δ > 1` it needs the argument that the probability is zero.
- **The far upper tail (2.2)** — `P(S ≥ R) ≤ 2^(−R)` for `R ≥ 6m` under the upper predicate. It follows from 2.1; only the binomial case exists so far.
- **Hoeffding's relative-entropy bound (4.1, 4.2)** — both inputs, Layer 1 and Tau Ceti's `klBin`, are now in place. What remains is the weighted arithmetic–geometric mean step and the case split at the boundary values of `p` and `q`.
- **Hoeffding's comparison theorem (5.1)** — this has the most new mathematics left in the roadmap: the coupling of uniform injective maps with uniform maps, and Jensen's inequality. 5.2 then follows from 5.1 and 1.1.
