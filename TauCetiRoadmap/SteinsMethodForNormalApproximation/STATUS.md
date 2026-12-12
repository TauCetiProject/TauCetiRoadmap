<!--tauceti-status:v1 {"roadmap":"SteinsMethodForNormalApproximation","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1","ts":"2026-12-10T22:04:01Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Daly's bound |f_h^(k+2)| \u003c= b - a for k \u003e= 1 (2.2); only the k = 0 second-derivative case is proved","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"080e7c9ad7013617eff8b768bf55a543a45b1c65823fa117d98e48da8387fd4c","roadmap":"SteinsMethodForNormalApproximation","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1"}-->
# Status: SteinsMethodForNormalApproximation

This file documents the status of the SteinsMethodForNormalApproximation roadmap up until `fd6b18a` (2026-12-10T22:04:01Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap's summit is reached. Both W₁ bounds for sums, under independence and under dependency neighbourhoods, are proved, along with the Stein-class bound on W₁ and Stein's characterization of N(0, 1) beneath them. The one open item is Daly's bound for smooth test functions, which is proved only for the second derivative, the case k = 0.

### Named results

- **Normal approximation of independent sums in W₁**: for independent, centred X₁, …, Xₙ with finite third moments and ∑ E Xᵢ² = 1, the law of ∑ Xᵢ is within 2 ∑ E Xᵢ² E|Xᵢ| + ∑ E|Xᵢ|³ of N(0, 1) ([`wassersteinEDist_map_sum_le`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Stein/IndependentSum.html#TauCeti.Probability.wassersteinEDist_map_sum_le)). This is at most 3 ∑ E|Xᵢ|³ ([`wassersteinEDist_map_sum_le_three_mul`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Stein/IndependentSum.html#TauCeti.Probability.wassersteinEDist_map_sum_le_three_mul)).
- **Normal approximation under dependency neighbourhoods**: consider centred variables with fourth moments, each independent of the variables outside its neighbourhood Nᵢ, with σ² = Var ∑ Xᵢ > 0. The law of σ⁻¹ ∑ Xᵢ is within σ⁻³ ∑ᵢ E[|Xᵢ| (∑_{j ∈ Nᵢ} Xⱼ)²] + √(2/π) σ⁻² √Var(∑ᵢ Xᵢ ∑_{j ∈ Nᵢ} Xⱼ) of N(0, 1) ([`wassersteinEDist_map_sum_le_of_dependencyNeighbourhoods`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Stein/LocalDependence.html#TauCeti.Probability.wassersteinEDist_map_sum_le_of_dependencyNeighbourhoods)).
- **The Wasserstein distance through the Stein class**: for every probability measure μ on ℝ, W₁(μ, N(0, 1)) is at most the supremum of |∫ (f′ − x f) dμ| over the Stein class. No moment hypothesis is needed, because both sides are infinite without a first moment ([`wassersteinEDist_le_iSup_steinClass`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Stein/Wasserstein.html#TauCeti.Probability.wassersteinEDist_le_iSup_steinClass)).
- **The Lipschitz bounds on the Stein solution**: a K-Lipschitz test function h has |f_h| ≤ K (`abs_steinSolution_le`) and |f_h′| ≤ √(2/π) K ([`abs_deriv_steinSolution_le`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Stein/Derivative.html#TauCeti.Probability.abs_deriv_steinSolution_le)). Its derivative f_h′ is 2K-Lipschitz ([`lipschitzWith_deriv_steinSolution`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Stein/SecondDerivative.html#TauCeti.Probability.lipschitzWith_deriv_steinSolution)).
- **Stein's characterization of the standard normal law**: a probability measure μ on ℝ is N(0, 1) exactly when ∫ (f′(x) − x f(x)) dμ(x) = 0 for every compactly supported C¹ function f ([`eq_gaussianReal_iff_integral_stein`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Stein/Characterization.html#TauCeti.Probability.eq_gaussianReal_iff_integral_stein)).

### Notable definitions and infrastructure

- **The Stein solution** f_h(w) = e^{w²/2} ∫_{t ≤ w} (h(t) − ∫ h dγ) e^{−t²/2} dt ([`steinSolution`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Stein/Solution.html#TauCeti.Probability.steinSolution)) is the object every bound is about. Its two-sided increment representations, its reflection identity and the shift by linear test functions are the tools the Lipschitz bounds are built from.
- **The Stein class** ([`steinClass`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Stein/Wasserstein.html#TauCeti.Probability.steinClass)) is the set of differentiable f with |f| ≤ 1, |f′| ≤ √(2/π) and f′ 2-Lipschitz. It contains f_h for every 1-Lipschitz h. Its Taylor remainder bound |f(y) − f(x) − (y − x) f′(x)| ≤ (y − x)² is what both theorems on sums use. Neither this class nor Ross's contains the other.
- **The derivative envelope** ([`steinDerivativeEnvelope`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Stein/Derivative.html#TauCeti.Probability.steinDerivativeEnvelope)) is the exact pointwise supremum of |f_h′| over 1-Lipschitz h. Writing it as a Gaussian average shows that it [decreases on [0, ∞)](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Stein/Derivative.html#TauCeti.Probability.antitoneOn_steinDerivativeEnvelope), which makes the √(2/π) constant sharp.

### Roadmap coverage

Layers 1, 3 and 4 are done. Layer 1 has the Stein equation with uniqueness up to multiples of e^{w²/2}, and the characterization stated as an equivalence. Layer 3 has the Stein class and the W₁ bound. Layer 4 has the independent-sum bound in both its two-term and its 3 ∑ E|Xᵢ|³ forms, and the dependency-neighbourhood bound. Ross's further bound through the largest neighbourhood size is outside the roadmap's scope. Layer 2 is done for Lipschitz test functions (2.1). Of the smooth-test-function bound (2.2), only k = 0 is proved: |f_h″| ≤ b − a when a ≤ h′ ≤ b ([`abs_iteratedDeriv_two_steinSolution_le`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Stein/SecondDerivative.html#TauCeti.Probability.abs_iteratedDeriv_two_steinSolution_le)).

## The frontier

- **Daly's bound for higher derivatives (2.2, k ≥ 1)**: what remains is to show that if h^(k+1) takes values in [a, b], then |f_h^(k+2)| ≤ b − a.
  - Differentiating the Stein equation shows that f_h is k + 2 times differentiable.
  - The general case reduces to a nonnegative h^(k+1) by subtracting a x^(k+1)/(k+1)!, whose Stein solution is a polynomial of degree k. Today only the linear case of this reduction is available ([`steinSolution_sub_mul_id`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Stein/Solution.html#TauCeti.Probability.steinSolution_sub_mul_id)).
  - The last step is Daly's weight lemmas. The k = 0 case is in place, and nothing else in the roadmap depends on this bound.
