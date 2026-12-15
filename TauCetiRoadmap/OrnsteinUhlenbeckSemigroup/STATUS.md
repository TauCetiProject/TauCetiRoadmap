<!--tauceti-status:v1 {"roadmap":"OrnsteinUhlenbeckSemigroup","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93","ts":"2026-12-14T05:33:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Mehler's formula: the multi-index Hermite series for Mehler's kernel (1.2)","state":"partial"},{"id":"Layer 2","remaining":"backward equation and L P_t = P_t L (2.1), Dirichlet form (2.2), gradient commutation (2.3)","state":"partial"},{"id":"Layer 3","remaining":"variance and entropy decay, Nelson's hypercontractivity and its sharpness","state":"untouched"}],"readme_sha":"25c2025da7839f42ec64e889010eb70f8484e02e4c85e644d36fa880bc7a551e","roadmap":"OrnsteinUhlenbeckSemigroup","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93"}-->
# Status: OrnsteinUhlenbeckSemigroup

This file documents the status of the OrnsteinUhlenbeckSemigroup roadmap up until `b38e00e` (2026-12-14T05:33:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done except for Mehler's Hermite series. That covers the kernels, the semigroup law, Mehler's kernel as a Gaussian density, and reversibility with its consequences. Layer 2 is partial: the generator and the Hermite eigenfunctions are proved, but the backward equation, the Dirichlet form and the gradient commutation have not landed. Layer 3 (the decay estimates and Nelson's hypercontractivity) has not begun.

### Named results

- **Reversibility of the Ornstein–Uhlenbeck kernel** — for t ≥ 0 the kernel satisfies detailed balance with respect to the standard Gaussian ([`isReversible_ouKernel`](https://taucetiproject.org/docs/TauCeti/Probability/OrnsteinUhlenbeck/Mehler.html#TauCeti.Probability.isReversible_ouKernel)). It follows that P_t is [symmetric on L² of the Gaussian](https://taucetiproject.org/docs/TauCeti/Probability/OrnsteinUhlenbeck/Mehler.html#TauCeti.Probability.integral_mul_ouSemigroup_comm) and [carries a law h·γ to (P_t h)·γ](https://taucetiproject.org/docs/TauCeti/Probability/OrnsteinUhlenbeck/Mehler.html#TauCeti.Probability.withDensity_bind_ouKernel).
- **Mehler's density** — for t > 0 the kernel at x is the standard Gaussian weighted by Mehler's explicit kernel ([`ouKernel_apply_eq_withDensity`](https://taucetiproject.org/docs/TauCeti/Probability/OrnsteinUhlenbeck/Mehler.html#TauCeti.Probability.ouKernel_apply_eq_withDensity)).
- **Hermite eigenfunctions of the semigroup** — for t ≥ 0, P_t H_α = e^(−|α|t) H_α for every multi-index α ([`ouSemigroup_hermiteProd`](https://taucetiproject.org/docs/TauCeti/Probability/OrnsteinUhlenbeck/Hermite.html#TauCeti.Probability.ouSemigroup_hermiteProd)). The generator has the matching eigenvalue: L H_α = −|α| H_α ([`ouGenerator_hermiteProd`](https://taucetiproject.org/docs/TauCeti/Probability/OrnsteinUhlenbeck/Hermite.html#TauCeti.Probability.ouGenerator_hermiteProd)).
- **The semigroup law** — running the kernel for time t and then for time s is running it for time s + t ([`ouKernel_comp`](https://taucetiproject.org/docs/TauCeti/Probability/OrnsteinUhlenbeck/Basic.html#TauCeti.Probability.ouKernel_comp)). Mehler's integral form writes P_t f(x) as the Gaussian mean of f(e^(−t)x + √(1 − e^(−2t))z) ([`ouSemigroup_eq_integral_stdGaussian`](https://taucetiproject.org/docs/TauCeti/Probability/OrnsteinUhlenbeck/Basic.html#TauCeti.Probability.ouSemigroup_eq_integral_stdGaussian)).
- **The L^p contraction** — for t ≥ 0 the semigroup contracts L^p of the Gaussian for every 1 ≤ p ≤ ∞ ([`eLpNorm_ouSemigroup_le_eLpNorm`](https://taucetiproject.org/docs/TauCeti/Probability/OrnsteinUhlenbeck/Basic.html#TauCeti.Probability.eLpNorm_ouSemigroup_le_eLpNorm)). This is the q = p case of Nelson's theorem, not hypercontractivity.

### Notable definitions and infrastructure

- **Mehler's kernel** ([`mehlerKernel`](https://taucetiproject.org/docs/TauCeti/Probability/OrnsteinUhlenbeck/Mehler.html#TauCeti.Probability.mehlerKernel)) is defined by its closed Gaussian formula and is positive, continuous and symmetric. Its symmetry is what makes reversibility a Tonelli argument. It is also the object the missing Hermite series must sum to.
- **Reversible kernels in general**: a kernel with a symmetric density with respect to π [satisfies detailed balance](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/Invariance.html#ProbabilityTheory.Kernel.isReversible_of_ae_eq_withDensity), and such a kernel is [symmetric on L²(π)](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/Invariance.html#ProbabilityTheory.Kernel.IsReversible.integral_mul_integral_comm). Neither fact depends on the Gaussian setting.
- **The Gaussian average of a rotated Hermite polynomial**: if c² + s² = 1, the mean of Heₙ(ca + sZ) is cⁿ Heₙ(a) ([`integral_aeval_hermite_mul_add_mul_gaussianReal`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Hermite/Rotation.html#TauCeti.integral_aeval_hermite_mul_add_mul_gaussianReal)). This gave the semigroup eigenfunctions directly, without going through the backward equation as the roadmap planned.

### Roadmap coverage

**Layer 1 is partial:** 1.1 and 1.3 are done, and so is the density half of 1.2. Only Mehler's formula is missing, the absolutely convergent sum over multi-indices of e^(−|α|t) H_α(x) H_α(y)/α! (searched for; not found). **Layer 2 is partial:** 2.4 is done and the generator of 2.1 is defined. Still missing are the backward equation and the commutation L P_t = P_t L (2.1), the Dirichlet form (2.2) and the gradient commutation (2.3). **Layer 3 is untouched:** nothing realising the variance decay, entropy decay, Nelson's theorem or its sharpness appears in the tree.

## The frontier

- **Mehler's formula** — prove that the multi-index Hermite series converges absolutely to Mehler's kernel. The route is the one-dimensional case (DLMF 18.18.28) followed by the product over coordinates. Both the kernel and the Hermite products now exist.
- **Decay of variance** — the spectral route now has everything from this roadmap that it needs: reversibility (1.3) and P_t H_α = e^(−|α|t) H_α (2.4). What remains is to transport Tau Ceti's Hermite basis of L² of the product Gaussian to E and apply Parseval's identity.
- **The backward equation and the commutation of L with P_t** — show d/dt P_t f = P_t(Lf) and L P_t f = P_t L f for C² functions whose second derivative grows polynomially. This needs Gaussian integration by parts from RandomMatrices 2.5 or MathematicalStatisticsFoundations 4.4.
- **The Dirichlet form and the gradient commutation** — prove ∫ f·Lg dγ = −∫ ⟪∇f, ∇g⟫ dγ and ∇P_t f = e^(−t) P_t ∇f on the polynomial-growth classes.
- **Entropy decay and Nelson's hypercontractivity** — both need the backward equation and the Dirichlet form, plus the Gaussian logarithmic Sobolev inequality from RandomMatrices 2.2. The sharpness of Nelson's exponent depends only on 1.1 and could be done now.
