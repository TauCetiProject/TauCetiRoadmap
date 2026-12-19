<!--tauceti-status:v1 {"roadmap":"SteinsMethodForNormalApproximation","to_sha":"8e0c5c98c373868ba8b1426b4bba29228d2af29d","ts":"2026-12-17T08:57:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"080e7c9ad7013617eff8b768bf55a543a45b1c65823fa117d98e48da8387fd4c","roadmap":"SteinsMethodForNormalApproximation","to_sha":"8e0c5c98c373868ba8b1426b4bba29228d2af29d"}-->
# Status: SteinsMethodForNormalApproximation

This file documents the status of the SteinsMethodForNormalApproximation roadmap up until `8e0c5c9` (2026-12-17T08:57:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap is complete. Every layer is proved: Stein's characterization of N(0, 1), the bounds on the Stein solution for Lipschitz and for smooth test functions, the Stein-class bound on W₁, and both W₁ bounds for sums.

### Named results

- **Normal approximation of independent sums in W₁**: if X₁, …, Xₙ are independent and centred, with finite third moments and ∑ E Xᵢ² = 1, then the law of ∑ Xᵢ is within 2 ∑ E Xᵢ² E|Xᵢ| + ∑ E|Xᵢ|³ of N(0, 1) ([`wassersteinEDist_map_sum_le`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Stein/IndependentSum.html#TauCeti.Probability.wassersteinEDist_map_sum_le)). This is at most 3 ∑ E|Xᵢ|³ ([`wassersteinEDist_map_sum_le_three_mul`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Stein/IndependentSum.html#TauCeti.Probability.wassersteinEDist_map_sum_le_three_mul)).
- **Normal approximation under dependency neighbourhoods**: the hypotheses are centred variables with fourth moments, each independent of the variables outside its neighbourhood, and σ² = Var ∑ Xᵢ > 0. Under them, the law of σ⁻¹ ∑ Xᵢ is within Ross's two intermediate terms of N(0, 1) ([`wassersteinEDist_map_sum_le_of_dependencyNeighbourhoods`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Stein/LocalDependence.html#TauCeti.Probability.wassersteinEDist_map_sum_le_of_dependencyNeighbourhoods)).
- **The Wasserstein distance through the Stein class**: for every probability measure μ on ℝ, with no moment hypothesis, W₁(μ, N(0, 1)) is at most the supremum of |∫ (f′ − x f) dμ| over the Stein class ([`wassersteinEDist_le_iSup_steinClass`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Stein/Wasserstein.html#TauCeti.Probability.wassersteinEDist_le_iSup_steinClass)).
- **Daly's bound on the higher derivatives of the Stein solution**: if h, …, h^(k) are differentiable and h^(k+1) takes values in [a, b], then |f_h^(k+2)| ≤ b − a, for every k ([`abs_iteratedDeriv_steinSolution_le`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Stein/HigherDerivative.html#TauCeti.Probability.abs_iteratedDeriv_steinSolution_le)). The Lipschitz bounds sit beside it: a K-Lipschitz h has [|f_h| ≤ K](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Stein/Bounds.html#TauCeti.Probability.abs_steinSolution_le), |f_h′| ≤ √(2/π) K and f_h′ 2K-Lipschitz.
- **Stein's characterization of the standard normal law**: a probability measure μ on ℝ is N(0, 1) exactly when ∫ (f′(x) − x f(x)) dμ(x) = 0 for every compactly supported C¹ function f ([`eq_gaussianReal_iff_integral_stein`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Stein/Characterization.html#TauCeti.Probability.eq_gaussianReal_iff_integral_stein)).

### Notable definitions and infrastructure

- **The Stein solution** f_h(w) = e^{w²/2} ∫_{t ≤ w} (h(t) − ∫ h dγ) e^{−t²/2} dt ([`steinSolution`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Stein/Solution.html#TauCeti.Probability.steinSolution)) is the object every bound is about. Every result above starts from two facts. The solutions of the Stein equation are exactly f_h plus multiples of e^{w²/2}. Differentiating the equation gives [f_h^(n+2) = w f_h^(n+1) + (n + 1) f_h^(n) + h^(n+1)](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Stein/HigherDerivative.html#TauCeti.Probability.hasDerivAt_iteratedDeriv_succ_steinSolution).
- **The Stein class** ([`steinClass`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Stein/Wasserstein.html#TauCeti.Probability.steinClass)) is the set of differentiable f with |f| ≤ 1, |f′| ≤ √(2/π) and f′ 2-Lipschitz. It contains f_h for every 1-Lipschitz h. Its Taylor remainder bound |f(y) − f(x) − (y − x) f′(x)| ≤ (y − x)² is what both theorems on sums use.
- **The derivative envelope** ([`steinDerivativeEnvelope`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Stein/Derivative.html#TauCeti.Probability.steinDerivativeEnvelope)) is the exact pointwise supremum of |f_h′| over 1-Lipschitz h. Because it decreases on [0, ∞), the constant √(2/π) is sharp.

### Roadmap coverage

All four layers are done. Layer 1 has the Stein equation, with uniqueness up to multiples of e^{w²/2}, and the characterization as an equivalence. Layer 2 has the three Lipschitz bounds (2.1). It also has Daly's bound (2.2) for all k, which was the last open item. Layer 3 has the Stein class and the W₁ bound. Several of the README's checks are now theorems, among them W₁ from a Gaussian to the unit mass at its mean and the infinite distance to a Cauchy law. Layer 4 has the independent-sum bound in both its two-term and its 3 ∑ E|Xᵢ|³ forms, and the dependency-neighbourhood bound.

## The frontier

- **Nothing remains within the roadmap's targets.** Every milestone the README names is in the tree.
- **Ross's bound through the largest neighbourhood size**: the README places it outside scope, because it needs symmetric neighbourhoods. The tree has only the two-term dependency-neighbourhood bound. It is the natural next statement for sums with local dependence.
- **Other distances**: the README leaves the Kolmogorov and total-variation distances out of scope. Even so, the tree already holds Stein-class bounds for [the Kolmogorov distance](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Stein/Classes.html#TauCeti.Probability.kolmogorovDist_le_iSup_kolSteinClass) and [the total-variation distance](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Stein/Classes.html#TauCeti.Probability.tvDist_le_iSup_tvSteinClass) to a centred normal law, so W₁ results for sums could be paired with them.
