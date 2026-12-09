<!--tauceti-status:v1 {"roadmap":"SteinsMethodForNormalApproximation","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"envelope maximal at 0 (giving |f_h'| \u003c= sqrt(2/pi) K), |f_h| \u003c= K, 2K-Lipschitz f_h', and the smooth-test-function bound 2.2","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"080e7c9ad7013617eff8b768bf55a543a45b1c65823fa117d98e48da8387fd4c","roadmap":"SteinsMethodForNormalApproximation","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: SteinsMethodForNormalApproximation

This file documents the status of the SteinsMethodForNormalApproximation roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the Stein equation and Stein's characterization of N(0, 1), is done. Layer 2 is partial: the first-derivative bound for Lipschitz test functions holds pointwise against an exact envelope, but not yet as the uniform √(2/π) K bound, and nothing else in the layer has landed. Layers 3 (the W₁ bound through the Stein class) and 4 (sums) have not begun.

### Named results

- **Stein's characterization of the standard normal law** — a probability measure μ on ℝ is N(0, 1) if and only if ∫ (f′(x) − x f(x)) dμ(x) = 0 for every compactly supported C¹ function f ([`eq_gaussianReal_iff_integral_stein`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Stein/Characterization.html#TauCeti.Probability.eq_gaussianReal_iff_integral_stein)).
- **The solutions of the Stein equation** — for continuous h integrable against the standard normal law, g solves g′(w) = w g(w) + h(w) − ∫ h dγ at every point exactly when g is the Stein solution plus a multiple of e^{w²/2} ([`forall_hasDerivAt_iff_eq_steinSolution_add`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Stein/Solution.html#TauCeti.Probability.forall_hasDerivAt_iff_eq_steinSolution_add)).
- **The sharp pointwise derivative bound** — a K-Lipschitz test function has |f_h′(w)| at most K times an explicit Gaussian envelope ([`abs_deriv_steinSolution_le_envelope`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Stein/Derivative.html#TauCeti.Probability.abs_deriv_steinSolution_le_envelope)), and the distance to w attains it at w ([`abs_deriv_steinSolution_abs_sub`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Stein/Derivative.html#TauCeti.Probability.abs_deriv_steinSolution_abs_sub)).

### Notable definitions and infrastructure

- **The Stein solution** f_h(w) = e^{w²/2} ∫_{t ≤ w} (h(t) − ∫ h dγ) e^{−t²/2} dt ([`steinSolution`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Stein/Solution.html#TauCeti.Probability.steinSolution)) is the object every later layer bounds. It comes with C¹ regularity, linearity in h, the reflection identity, and the integral over (w, ∞) and the two-sided "increment" forms that the Lipschitz bounds start from.
- **Compact support of the Stein solution** when h has compact support and Gaussian mean zero ([`hasCompactSupport_steinSolution`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Stein/Solution.html#TauCeti.Probability.hasCompactSupport_steinSolution)) is what makes f_h an admissible test function in the converse half of the characterization.
- **The derivative envelope** ([`steinDerivativeEnvelope`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Stein/Derivative.html#TauCeti.Probability.steinDerivativeEnvelope)) is the exact pointwise supremum of |f_h′| over 1-Lipschitz h. It is even and nonnegative, and its value at zero is E|Z| = √(2/π) ([`steinDerivativeEnvelope_zero`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Stein/Derivative.html#TauCeti.Probability.steinDerivativeEnvelope_zero)).

### Roadmap coverage

Layer 1 is done: the Stein solution and its equation (1.1, including uniqueness up to multiples of e^{w²/2}) and the characterization (1.2), stated as the equivalence the README asks for. Layer 2 is partial. Of 2.1, only the derivative bound has landed, and only in its pointwise envelope form. The bound |f_h| ≤ K and the 2K-Lipschitz bound on f_h′ are absent, and 2.2 (smooth test functions, Daly's bound on f_h^(k+2)) is untouched. Layers 3 and 4 are untouched.

## The frontier

- **The uniform derivative bound |f_h′| ≤ √(2/π) K** — what remains is to show that the envelope is largest at zero, for example by showing it decreases on [0, ∞). Its evenness and its value at zero are already proved.
- **The bound |f_h| ≤ K and the 2K-Lipschitz bound on f_h′** — the rest of 2.1. The README's route needs the two Mills-ratio bounds, which it takes from SpecialFunctionsEiLiErfIncompleteGamma 12.2 (`millsRatio_bounds`), together with the reflection identity, which is already in place. The two-sided increment representations of f_h and f_h′ that landed are the natural starting point.
- **The Stein class and the bound on W₁ (Layer 3)** — define the class and bound W₁(μ, γ) by the supremum of |∫ (f′ − x f) dμ| over it. This is blocked on all three bounds of 2.1, and the duality comes from Tau Ceti's `wassersteinEDist_one_eq_iSup`.
- **Smooth test functions (2.2)** — Daly's |f_h^(k+2)| ≤ b − a has not been started. It needs only Layer 1, so it could proceed in parallel with the rest of 2.1.
- **Sums of independent and locally dependent variables (Layer 4)** — the third-moment bound and the dependency-neighbourhood bound, both waiting on Layer 3.
