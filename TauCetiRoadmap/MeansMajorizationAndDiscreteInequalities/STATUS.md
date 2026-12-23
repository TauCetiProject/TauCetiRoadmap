<!--tauceti-status:v1 {"roadmap":"MeansMajorizationAndDiscreteInequalities","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the theorem that homogeneous quasi-arithmetic means are power means","state":"partial"},{"id":"Layer 2","remaining":"the strict case of Jensen-Steffensen and the Hermite-Hadamard equality cases","state":"partial"},{"id":"Layer 3","remaining":"Gruss and the equality case of reverse Minkowski","state":"partial"},{"id":"Layer 4","remaining":"the T-transform decomposition of majorization (4.2)","state":"partial"},{"id":"Layer 5","remaining":"Schur-convexity and the Schur-Ostrowski criterion (5.1); Muirhead's equality case","state":"partial"},{"id":"Layer 6","remaining":"majorization as convex order of empirical laws (6.2)","state":"partial"}],"readme_sha":"a8399d10afafebd7f1bc6458fb29bedbe5b61229d31e89f60653fedf0eab08c6","roadmap":"MeansMajorizationAndDiscreteInequalities","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: MeansMajorizationAndDiscreteInequalities

This file documents the status of the MeansMajorizationAndDiscreteInequalities roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The majorization core is proved: Hardy–Littlewood–Pólya, Karamata with its converse, Tomić–Weyl, and the doubly stochastic contraction. On top of it sit Muirhead's theorem, the entropy results and the convex order through the stop-loss transform. Each of the six layers is still partial, with one or two targets left in each. The largest of these are Schur-convexity with the Schur–Ostrowski criterion, the T-transform decomposition, and the bridge from majorization to the convex order of empirical laws.

### Named results

- **The Hardy–Littlewood–Pólya theorem**: `x` is majorized by `y` exactly when `x = D y` for a doubly stochastic `D` ([`majorizes_iff_exists_doublyStochastic`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/HardyLittlewoodPolya.html#TauCeti.majorizes_iff_exists_doublyStochastic)). Rado's convex-hull form comes with it.
- **Karamata's inequality and its converse**: majorization is exactly the order tested by `∑ φ(xᵢ)` for convex `φ`, with equality only at rearrangements when `φ` is strictly convex ([`majorizes_iff_forall_convexOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/HardyLittlewoodPolya.html#TauCeti.majorizes_iff_forall_convexOn)).
- **The Tomić–Weyl theorem**: weak majorization is exactly the order tested by increasing convex functions ([`weaklyMajorizes_iff_forall_monotone_convexOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/WeakMajorization.html#TauCeti.weaklyMajorizes_iff_forall_monotone_convexOn)). For nonnegative vectors it is also equivalent to being a doubly substochastic image.
- **Muirhead's theorem with its converse**: for real exponents, `α ≺ β` exactly when the symmetric sum for `α` is at most the one for `β` at every positive `x` ([`majorizes_iff_forall_muirheadSum_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Muirhead.html#TauCeti.majorizes_iff_forall_muirheadSum_le)).
- **The stop-loss characterisation of the convex order**: two laws on `ℝ` are in the convex order exactly when their means agree and `∫ (x − t)⁺` is ordered at every `t` ([`convexOrderLE_iff_stopLoss`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/Convex.html#TauCeti.convexOrderLE_iff_stopLoss)).

### Notable definitions and infrastructure

- **Majorization by largest subset sums** ([`Majorizes`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/BigOperators/Majorization.html#TauCeti.Majorizes)) needs no order on the index type. Its stop-loss form for weak majorization is the discrete model of the convex order.
- **The convex order** ([`ConvexOrderLE`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/Convex.html#TauCeti.ConvexOrderLE)) is a partial order on laws with a mean, and its least element is the Dirac mass at the mean. The strong form shows that integrability under the larger law alone is enough, so the definition's two-sided integrability costs nothing.
- **The weighted power mean** ([`powerMean`](https://taucetiproject.org/docs/TauCeti/Analysis/MeanInequalities/PowerMean.html#TauCeti.powerMean)) is continuous in the exponent through the geometric mean. It is the intended target of the homogeneity theorem.

### Roadmap coverage

All six layers are partial.

- **Layer 1** lacks only the theorem that homogeneous quasi-arithmetic means are power means.
- **Layer 2** has Jensen's equality case ([`ConvexOn.map_integral_eq_integral_comp_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Integral.html#ConvexOn.map_integral_eq_integral_comp_iff)), Jensen–Steffensen, Hermite–Hadamard and Kantorovich. It lacks the strict case of Jensen–Steffensen and the Hermite–Hadamard equality cases.
- **Layer 3** has the equality cases of Hölder and Minkowski, in `lintegral` and signed forms ([`lintegral_mul_eq_iff`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/HolderEquality.html#TauCeti.lintegral_mul_eq_iff)). It lacks Grüss and the equality case of reverse Minkowski.
- **Layer 4** lacks only the T-transform decomposition in 4.2. The doubly stochastic contraction of permutation-invariant seminorms (4.5) is proved ([`Seminorm.apply_mulVec_le_of_mem_doublyStochastic`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Majorization/Seminorm.html#Seminorm.apply_mulVec_le_of_mem_doublyStochastic)), and so is its consequence for `ℓᵖ` norms.
- **Layer 5** has Muirhead (5.2), Schur's inequality (5.3) and all of 5.4: Schur-concavity of entropy with its equality case, the maximum, mixing and the minimum ([`entropy_le_log_card`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Majorization/Entropy.html#TauCeti.entropy_le_log_card)). Section 5.1 has not begun. Muirhead's equality case is not stated.
- **Layer 6** has the convex order with all its 6.1 targets, and the log-sum inequality with its equality case (6.3). It lacks 6.2.

## The frontier

- **Majorization as convex order of empirical laws (6.2)**: this needs only `majorizes_iff_convexOrderLE`. Every ingredient is in place: Karamata's converse, the convex order, and [`integral_empiricalFiniteMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/Process/EmpiricalMeasure.html#TauCeti.Probability.integral_empiricalFiniteMeasure), which turns the integrals into averages.
- **T-transforms**: show that `x ≺ y` exactly when `x` comes from `y` by at most `card ι − 1` T-transforms. A T-transform predicate already exists ([`IsTTransform`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Majorization.html#TauCeti.IsTTransform)), together with closure of symmetric convex sets under it. The decomposition itself is not stated.
- **Schur-convexity and Schur–Ostrowski (5.1)**: neither `SchurConvexOn` nor the derivative criterion exists. The criterion's sufficiency direction needs the T-transform decomposition.
- **The homogeneity theorem**: prove that a homogeneous quasi-arithmetic mean on `(0, ∞)` is a power mean, by the functional equation that comes from the existing equivalence theorem for generators.
- **The remaining equality cases**: these are the strict case of Jensen–Steffensen, the two Hermite–Hadamard equality cases, the equality case of reverse Minkowski, and Muirhead's equality case. Grüss's inequality is also still open.
