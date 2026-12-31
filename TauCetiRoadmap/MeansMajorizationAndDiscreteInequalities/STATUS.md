<!--tauceti-status:v1 {"roadmap":"MeansMajorizationAndDiscreteInequalities","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the strict case of Jensen-Steffensen","state":"partial"},{"id":"Layer 3","remaining":"the equality case of reverse Minkowski","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"Muirhead's equality case; Schur-convexity of separable sums exactly for convex g (5.1)","state":"partial"},{"id":"Layer 6","state":"done"}],"readme_sha":"a8399d10afafebd7f1bc6458fb29bedbe5b61229d31e89f60653fedf0eab08c6","roadmap":"MeansMajorizationAndDiscreteInequalities","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: MeansMajorizationAndDiscreteInequalities

This file documents the status of the MeansMajorizationAndDiscreteInequalities roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1, 4 and 6 are done: the theory of means, majorization through Hardy–Littlewood–Pólya, Karamata, Tomić–Weyl and T-transforms, and the convex order together with its identification with majorization. Layers 2, 3 and 5 each lack one equality case, and Layer 5 also lacks the separable-function form of Schur-convexity. Nothing in the roadmap is untouched.

### Named results

- **The Hardy–Littlewood–Pólya theorem**: `x` is majorized by `y` exactly when `x = D y` for a doubly stochastic `D` ([`majorizes_iff_exists_doublyStochastic`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/HardyLittlewoodPolya.html#TauCeti.majorizes_iff_exists_doublyStochastic)). Rado's convex-hull form comes with it.
- **Karamata's inequality and its converse**: majorization is exactly the order tested by `∑ φ(xᵢ)` for convex `φ`, with equality only at rearrangements when `φ` is strictly convex ([`majorizes_iff_forall_convexOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/HardyLittlewoodPolya.html#TauCeti.majorizes_iff_forall_convexOn)).
- **The Schur–Ostrowski criterion**: on a convex permutation-invariant set, a differentiable `φ` is Schur-convex exactly when it is symmetric and `(x i − x j)(∂ᵢφ − ∂ⱼφ) ≥ 0` ([`schurConvexOn_iff_fderivWithin`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Majorization/SchurConvex.html#TauCeti.schurConvexOn_iff_fderivWithin)). The roadmap's form on `Iⁿ` is [`schurConvexOn_iff_fderiv`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Majorization/SchurConvex.html#TauCeti.schurConvexOn_iff_fderiv).
- **Muirhead's theorem with its converse**: for real exponents, `α ≺ β` exactly when the symmetric sum for `α` is at most the one for `β` at every positive `x` ([`majorizes_iff_forall_muirheadSum_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Muirhead.html#TauCeti.majorizes_iff_forall_muirheadSum_le)).
- **Majorization as the convex order of empirical laws**: `x ≺ y` exactly when the uniform law on the entries of `x` is below that of `y` in the convex order ([`majorizes_iff_convexOrderLE`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/Empirical.html#TauCeti.majorizes_iff_convexOrderLE)). On the line, that order is characterised by [the stop-loss transform](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/Convex.html#TauCeti.convexOrderLE_iff_stopLoss).

### Notable definitions and infrastructure

- **Majorization by largest subset sums** ([`Majorizes`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/BigOperators/Majorization.html#TauCeti.Majorizes)) needs no order on the index type. Its stop-loss form for weak majorization is the discrete model of the convex order.
- **Closure under Robin Hood transfers** ([`Majorizes.mem_of_forall_robinHood_mem`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/BigOperators/Majorization/RobinHood.html#TauCeti.Majorizes.mem_of_forall_robinHood_mem)): a set closed under transfers from a larger coordinate to a smaller one contains every vector majorized by one of its members. Its counted form gives the T-transform bounds.
- **The convex order** ([`ConvexOrderLE`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticOrder/Convex.html#TauCeti.ConvexOrderLE)) is a partial order on laws with a mean, and its least element is the Dirac mass at the mean.

### Roadmap coverage

**Layers 1, 4 and 6 are done.** Layer 1 closed with [the theorem that homogeneous quasi-arithmetic means are power means](https://taucetiproject.org/docs/TauCeti/Analysis/MeanInequalities/QuasiArithmetic/Homogeneous.html#TauCeti.exists_powerMean_eq_of_homogeneous), and with the converse identification of power means as quasi-arithmetic. Layer 4 closed with the T-transform decomposition. The README's form, at most `n − 1` T-transforms applied to `y`, is false in general, and [a counterexample](https://taucetiproject.org/docs/TauCeti/Examples/Analysis/Convex/TTransform.html#TauCeti.Examples.TTransform.not_exists_list_isTTransform_one_seven_seven_one) shows it. What is proved instead is the bound `n − 1` [after a rearrangement](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Majorization/TTransform.html#TauCeti.majorizes_iff_exists_perm_list_isTTransform) or for similarly ordered vectors, and the bound `2(n − 1)` in general. Layer 6 closed with 6.2.

**Layers 2, 3 and 5 are partial.** Layer 2 has Jensen's equality case, Jensen–Steffensen, Kantorovich, and Hermite–Hadamard with both of its equality cases. It lacks only the strict case of Jensen–Steffensen. Layer 3 now has [Grüss's inequality](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Covariance/Gruss.html#TauCeti.abs_integral_mul_sub_le) with its sharpness, and lacks only the equality case of reverse Minkowski. Layer 5 has all of 5.1 except the separable-function target, as well as Muirhead, Schur's inequality and the entropy results. It lacks that target and Muirhead's equality case.

## The frontier

- **Strict Jensen–Steffensen**: for strictly convex `φ` with `0 < W_k < 1` for `1 ≤ k < n`, show that equality forces `x` to be constant. Only [the inequality](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/JensenSteffensen.html#ConvexOn.jensen_steffensen) and its monotone variant are stated.
- **Separable Schur-convex functions**: show that `x ↦ ∑ g (x i)` is Schur-convex on `Iⁿ` exactly when `g` is convex on `I`. This is Karamata and its converse restated through `SchurConvexOn`, so every ingredient is in place.
- **Muirhead's equality case**: for `α ≺ β` with `α` not a rearrangement of `β`, show that equality at some `x > 0` holds exactly when all `x i` are equal. Only the inequality and its converse are stated.
- **Equality in reverse Minkowski**: for finite nonzero integrals, show that equality holds exactly when `f` and `g` are proportional almost everywhere. Only [the inequality](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/ReverseMinkowski.html#TauCeti.lintegral_rpow_add_rpow_le) and its reverse Hölder step exist.
