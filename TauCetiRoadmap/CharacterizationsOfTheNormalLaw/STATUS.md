<!--tauceti-status:v1 {"roadmap":"CharacterizationsOfTheNormalLaw","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5","ts":"2026-12-26T00:27:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the Darmois–Skitovich theorem (§4.1) and the Kac–Bernstein theorem (§4.2)","state":"untouched"},{"id":"Layer 5","state":"done"}],"readme_sha":"10c7a661831500912bddbc13b31a0dcbef7a92c76172d5397c7fbd509674eb03","roadmap":"CharacterizationsOfTheNormalLaw","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5"}-->
# Status: CharacterizationsOfTheNormalLaw

This file documents the status of the CharacterizationsOfTheNormalLaw roadmap up until `f5dcd9f` (2026-12-26T00:27:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Four of the five layers are done: Cramér's decomposition theorem, the analytic layer through Marcinkiewicz's theorem, Pólya's and the Herschel–Maxwell theorems, and the independent-statistics layer (the sample-mean characterization and Lukacs' gamma characterization). Layer 4 is untouched. It contains the Darmois–Skitovich and Kac–Bernstein theorems on independent linear forms.

### Named results

- **Cramér's decomposition theorem**: for independent real random variables, the sum is normal if and only if both summands are. No moment or nondegeneracy hypothesis is needed ([`IndepFun.hasGaussianLaw_add_iff`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Decomposition.html#ProbabilityTheory.IndepFun.hasGaussianLaw_add_iff)).
- **Marcinkiewicz's theorem**: a law on `ℝ` whose characteristic function equals `exp Q` near `0`, for some complex polynomial `Q`, is normal. In particular `Q` has degree at most two ([`isGaussian_of_charFun_eventuallyEq_cexp_eval`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Marcinkiewicz.html#TauCeti.isGaussian_of_charFun_eventuallyEq_cexp_eval)).
- **The Herschel–Maxwell theorem**: let a random vector in Euclidean space of dimension at least two have independent coordinates. Its law is invariant under every linear isometry exactly when the coordinates are centered normal with a common variance ([`iIndepFun.map_linearIsometryEquiv_comp_eq_iff`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/HerschelMaxwell.html#ProbabilityTheory.iIndepFun.map_linearIsometryEquiv_comp_eq_iff)).
- **Independence of the sample mean and the sum of squared deviations**: for at least two i.i.d. observations, this independence forces the common law to be normal ([`hasGaussianLaw_of_indepFun_sampleMean_sumSq`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/SampleMeanIndependence.html#TauCeti.hasGaussianLaw_of_indepFun_sampleMean_sumSq)).
- **Lukacs' characterization of the gamma law**: for independent, almost surely positive `X` and `Y` with `X` not almost surely constant, `X/(X + Y)` is independent of `X + Y` exactly when `X` and `Y` are gamma laws with a common rate ([`indepFun_div_add_add_iff`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gamma/Lukacs.html#TauCeti.Probability.indepFun_div_add_add_iff)).

### Notable definitions and infrastructure

- **Exponential moments from an analytic characteristic function.** Suppose a characteristic function agrees near `0` with a function holomorphic on a disc of radius `R`. Then `e^{a|x|}` is integrable for every `a < R` ([`integrable_exp_mul_abs_of_charFun_eventuallyEq`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/CharacteristicFunction/Analytic.html#TauCeti.integrable_exp_mul_abs_of_charFun_eventuallyEq)), and the function is `∫ e^{izx} dμ` on the disc. This lets one pass from a local identity for `φ` to an entire function, which Marcinkiewicz's theorem needs and which the Darmois–Skitovich argument will need again.
- **The ridge inequality bounds the degree.** If a complex polynomial satisfies `Re P(z) ≤ Re P(Re z)` for all large `z`, then it has degree at most two ([`Polynomial.natDegree_le_two_of_eventually_re_eval_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Polynomial/ComplexGrowth.html#Polynomial.natDegree_le_two_of_eventually_re_eval_le)). It is stated as a fact about polynomials, with no probability in it.
- **Zero-free moment generating functions.** Suppose a variable has a square-exponential moment and its complex moment generating function has no zeros. Then that function is the exponential of a quadratic ([`exists_complexMGF_eq_cexp_eval_of_integrable_exp_mul_sq`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/ComplexMGF.html#TauCeti.exists_complexMGF_eq_cexp_eval_of_integrable_exp_mul_sq)). This is the analytic core of Cramér's theorem.

### Roadmap coverage

Layers 1, 2, 3 and 5 are done. In Layer 2, §2.1 is the tail recursion ([`memLp_of_tail_le_mul`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Tail/Recursion.html#TauCeti.memLp_of_tail_le_mul)) and §2.2 is even moments from a `C^(2k)` characteristic function. §2.3 is proved under a weaker hypothesis than the README's: agreement near `0` instead of on all of `(−R, R)`. It also comes with the README's Laplace-law sharpness check. §2.4 is Marcinkiewicz. Layer 3 holds Pólya's theorem and Herschel–Maxwell, the latter for any finite index type with at least two elements rather than only `Fin n`. Layer 4 is untouched. The tree index has no Darmois–Skitovich or Kac–Bernstein theorem, and no tail estimate for `maxᵢ |Xᵢ|` under independent linear forms.

## The frontier

- **The Darmois–Skitovich theorem (§4.1).** All of its prerequisites are now proved: Cramér, the tail recursion and Marcinkiewicz. What remains is its own argument. Step 1 is the tail bound `N(Cx) ≤ N(x)(P(|M| ≥ nKx) + n²N(x))` for `maxᵢ |Xᵢ|`, which feeds §2.1. Step 2 merges equal coefficients and applies the operator `∂_t ∂_s ∏_{j≠k}(∂_s − bⱼ∂_t)` to the log-characteristic-function identity, which shows each `Qₖ` is a polynomial near `0`.
- **The Kac–Bernstein theorem, backward direction (§4.2).** This does not depend on §4.1. Independent normals with equal variances are jointly normal, the sum and difference have covariance `Var X₁ − Var X₂ = 0`, and Mathlib's Gaussian independence criterion finishes.
- **The Kac–Bernstein theorem, forward direction (§4.2).** This is §4.1 for two variables with coefficients `(1, 1)` and `(1, −1)`, plus the covariance computation that equates the variances. It is blocked on §4.1.
