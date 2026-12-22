<!--tauceti-status:v1 {"roadmap":"OrnsteinUhlenbeckSemigroup","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Mehler's formula over multi-indices (1.2): the product of the one-variable series, identified with mehlerKernel","state":"partial"},{"id":"Layer 2","remaining":"the commutation L (P_t f) = P_t (L f) of 2.1","state":"partial"},{"id":"Layer 3","remaining":"decay of variance (3.1), decay of entropy (3.2) and Nelson's hypercontractivity (3.3)","state":"partial"}],"readme_sha":"25c2025da7839f42ec64e889010eb70f8484e02e4c85e644d36fa880bc7a551e","roadmap":"OrnsteinUhlenbeckSemigroup","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: OrnsteinUhlenbeckSemigroup

This file documents the status of the OrnsteinUhlenbeckSemigroup roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done except that Mehler's formula is proved only in one variable, not yet as the multi-index series for Mehler's kernel. Layer 2 is done except for the commutation L P_t = P_t L. Of Layer 3 only the sharpness of Nelson's exponent is proved; the decay of variance, the decay of entropy and Nelson's hypercontractivity have not begun.

### Named results

- **Reversibility of the Ornstein–Uhlenbeck kernel** — for t ≥ 0 the kernel satisfies detailed balance with respect to the standard Gaussian γ, so P_t is symmetric on L²(γ) and γ is invariant ([`isReversible_ouKernel`](https://taucetiproject.org/docs/TauCeti/Probability/OrnsteinUhlenbeck/Mehler.html#TauCeti.Probability.isReversible_ouKernel)).
- **Mehler's formula in one variable** — for real x, y and complex ρ with |ρ| < 1, the series of Heₙ(x)Heₙ(y)ρⁿ/n! converges absolutely to (1 − ρ²)^(−1/2) exp(−(ρ²x² − 2ρxy + ρ²y²)/(2(1 − ρ²))) ([`hasSum_aeval_hermite_mul_aeval_hermite_mul_pow_div_factorial_of_norm_lt_one`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hermite/Mehler.html#TauCeti.hasSum_aeval_hermite_mul_aeval_hermite_mul_pow_div_factorial_of_norm_lt_one)).
- **The backward equation** — for a C² function whose second derivative grows polynomially, t ↦ P_t f(x) has derivative P_t(Lf)(x) on [0, ∞), as a right derivative at 0 ([`hasDerivWithinAt_ouSemigroup`](https://taucetiproject.org/docs/TauCeti/Probability/OrnsteinUhlenbeck/BackwardEquation.html#TauCeti.Probability.hasDerivWithinAt_ouSemigroup)).
- **Hermite eigenfunctions** — P_t H_α = e^(−|α|t) H_α for t ≥ 0 ([`ouSemigroup_hermiteProd`](https://taucetiproject.org/docs/TauCeti/Probability/OrnsteinUhlenbeck/Hermite.html#TauCeti.Probability.ouSemigroup_hermiteProd)), with L H_α = −|α| H_α for the generator ([`ouGenerator_hermiteProd`](https://taucetiproject.org/docs/TauCeti/Probability/OrnsteinUhlenbeck/Hermite.html#TauCeti.Probability.ouGenerator_hermiteProd)).
- **Sharpness of Nelson's exponent** — in positive dimension, if p ≥ 1 and e^(2t)(p − 1) < q − 1, no constant bounds ‖P_t f‖_q by ‖f‖_p, for every real t ([`exists_eLpNorm_ouSemigroup_gt`](https://taucetiproject.org/docs/TauCeti/Probability/OrnsteinUhlenbeck/Sharpness.html#TauCeti.Probability.exists_eLpNorm_ouSemigroup_gt)).

### Notable definitions and infrastructure

- **Mehler's kernel** ([`mehlerKernel`](https://taucetiproject.org/docs/TauCeti/Probability/OrnsteinUhlenbeck/Mehler.html#TauCeti.Probability.mehlerKernel)) is defined by its closed Gaussian formula. It is positive, continuous and symmetric, and for t > 0 it is [the density of the kernel with respect to γ](https://taucetiproject.org/docs/TauCeti/Probability/OrnsteinUhlenbeck/Mehler.html#TauCeti.Probability.ouKernel_apply_eq_withDensity). Its symmetry gives reversibility, and it is what the multi-index Mehler series must sum to.
- **The Dirichlet form** ([`integral_mul_ouGenerator`](https://taucetiproject.org/docs/TauCeti/Probability/OrnsteinUhlenbeck/DirichletForm.html#TauCeti.Probability.integral_mul_ouGenerator)) identifies ∫ f·Lg dγ with −∫ ⟪∇f, ∇g⟫ dγ on the polynomial-growth classes, so L is symmetric and nonpositive. Together with the backward equation, this is the input the entropy and hypercontractivity arguments of Layer 3 differentiate along.
- **The gradient commutes with the semigroup** ([`gradient_ouSemigroup`](https://taucetiproject.org/docs/TauCeti/Probability/OrnsteinUhlenbeck/Gradient.html#TauCeti.Probability.gradient_ouSemigroup)): ∇(P_t f)(x) = e^(−t) ∫ ∇f d(ouKernel t x) for every real t, by differentiating under a kernel integral with polynomial bounds.

### Roadmap coverage

**Layer 1 is partial.** The kernels, the semigroup law, the L^p contraction (1.1), Mehler's density (the first half of 1.2) and reversibility with its consequences (1.3) are done. Of Mehler's formula, only the one-variable series is proved; the sum over multi-indices identified with `mehlerKernel` was searched for and not found. **Layer 2 is partial.** 2.2, 2.3 and 2.4 are done, and so is the backward equation of 2.1. The commutation L(P_t f) = P_t(Lf) of 2.1 was searched for and not found. **Layer 3 is partial.** The sharpness statement 3.4 is done. Nothing realising the decay of variance (3.1), the decay of entropy (3.2) or Nelson's inequality (3.3) appears in the tree.

## The frontier

- **Mehler's formula over multi-indices** — what remains is to multiply the one-variable series over the d coordinates and identify the absolutely convergent sum of e^(−|α|t) H_α(x) H_α(y)/α! with `mehlerKernel`. Both factors are already in place.
- **The commutation L P_t = P_t L** — this is the remaining half of 2.1. The gradient commutation supplies the first derivatives. Still needed are the second-derivative analogue Δ(P_t f) = e^(−2t) P_t Δf and an integration by parts identifying P_t⟪·, ∇f⟫.
- **Decay of variance** — the spectral route has reversibility, the Hermite eigenfunctions and Tau Ceti's [multivariate Gaussian Hermite basis](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Hermite/Pi/Basis.html#TauCeti.gaussianHermitePiBasis); the basis must still be transported to E before Parseval's identity applies. The second route, through the backward equation and the Dirichlet form, can use the [Poincaré inequality for the standard Gaussian](https://taucetiproject.org/docs/TauCeti/Probability/Concentration/Poincare/Gaussian/Basic.html#TauCeti.Probability.poincareInequality_stdGaussian), which is in the tree.
- **Decay of entropy and Nelson's hypercontractivity** — the backward equation and the Dirichlet form are now proved, and [the Gaussian logarithmic Sobolev inequality](https://taucetiproject.org/docs/TauCeti/Probability/Concentration/Poincare/Gaussian/LogSobolev/Multivariate.html#TauCeti.Probability.logSobolevInequality_stdGaussian) for the standard Gaussian is in the tree. What remains is the differential inequality for smooth densities bounded between two positive constants, followed by the approximation and Fatou arguments that remove those assumptions. The roadmap counts the limit argument as part of the target.
