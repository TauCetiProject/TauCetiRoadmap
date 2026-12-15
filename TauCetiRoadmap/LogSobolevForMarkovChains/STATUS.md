<!--tauceti-status:v1 {"roadmap":"LogSobolevForMarkovChains","to_sha":"a1cd4412025a85f6b77e5ab9b98e126f199a10c2","ts":"2026-12-14T21:30:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the two-point constant c(p) and its formula on Bool (2.1), the redrawing chain and c(π_min)γ ≤ α (2.2), the lazy cube example","state":"partial"},{"id":"Layer 3","remaining":"the heat semigroup and weighted L^q norms, Gross's theorem, the mixing bound","state":"untouched"}],"readme_sha":"f0afec4511f399587e83f43a60cd4c0792010a574d3d4b18f4f8b9a973e29489","roadmap":"LogSobolevForMarkovChains","to_sha":"a1cd4412025a85f6b77e5ab9b98e126f199a10c2"}-->
# Status: LogSobolevForMarkovChains

This file documents the status of the LogSobolevForMarkovChains roadmap up until `a1cd441` (2026-12-14T21:30:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: the logarithmic Sobolev constant is defined and bounded by half the spectral gap. In Layer 2, tensorization (2.3) is proved for both `α` and `γ`. The cube example, the two-point constant and the redrawing chain are still missing. Layer 3 (the heat semigroup, Gross's theorem and the mixing bound) has not begun.

### Named results

- **Tensorization of the logarithmic Sobolev constant**: if no factor law is a point mass, the weighted coordinate chain under the product law has constant `α = min_i w_i α_i` ([`logSobolevConstant_coordinateKernel`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Product/LogSobolev.html#ProbabilityTheory.Kernel.logSobolevConstant_coordinateKernel)). This rests on the fixed-constant equivalence [`forall_mul_entropy_sq_le_dirichletForm_coordinateKernel_iff`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Product/LogSobolev.html#ProbabilityTheory.Kernel.forall_mul_entropy_sq_le_dirichletForm_coordinateKernel_iff).
- **Tensorization of the spectral gap**: under the same hypothesis, `γ = min_i w_i γ_i` for the coordinate chain ([`spectralGap_coordinateKernel`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Product/SpectralGap.html#ProbabilityTheory.Kernel.spectralGap_coordinateKernel)).
- **Comparison with the spectral gap**: twice the logarithmic Sobolev constant is at most the spectral gap, `2α ≤ γ` ([`two_mul_logSobolevConstant_le_spectralGap`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/LogSobolev/Basic.html#ProbabilityTheory.Kernel.two_mul_logSobolevConstant_le_spectralGap)).
- **The Efron–Stein inequality**: on a finite product of probability spaces, the variance of a square-integrable function is at most the sum of its averaged coordinate variances ([`variance_pi_le_sum_integral_variance`](https://taucetiproject.org/docs/TauCeti/Probability/Concentration/EfronStein.html#TauCeti.Probability.variance_pi_le_sum_integral_variance)). This is the subadditivity of variance behind the spectral-gap half of 2.3.

### Notable definitions and infrastructure

- **The logarithmic Sobolev constant** ([`logSobolevConstant`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/LogSobolev/Basic.html#ProbabilityTheory.Kernel.logSobolevConstant)): the infimum of `E(f)/Ent(f²)` over functions of nonzero squared entropy. Its API covers the inequality at the constant, restriction to positive functions, the junk values on point masses and one-point spaces, and halving under the lazy chain. Every later statement is phrased through it.
- **The coordinate kernel** ([`coordinateKernel`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Product/CoordinateKernel.html#ProbabilityTheory.Kernel.coordinateKernel)): the product chain of 2.3, which updates coordinate `i` at rate `w i`. Its Dirichlet form splits as a weighted sum of averaged coordinate forms, so it is the object every product statement is about.
- **The second-order expansion of entropy** ([`tendsto_entropy_sq_affine_div_sq`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Entropy/Finite/Perturbation.html#MeasureTheory.Measure.tendsto_entropy_sq_affine_div_sq)): `Ent((1 + t f)²)/t² → 2 Var f`. This is the linearization that relates entropy bounds to variance bounds.

### Roadmap coverage

Layer 1 is done. Tau Ceti's measure entropy is the `Ent_π(g)` of 1.1, and it comes with nonnegativity, its equality case and the identification with Kullback–Leibler divergence. The Dirichlet form has the required basic facts. The constant and `2α ≤ γ` (1.2) are proved. Layer 2 is partial. 2.3 is done apart from its Check, the lazy walk on the `n`-cube with `α = 1/(2n)` and `γ = 1/n`, which has not landed. Neither the two-point constant `c(p)` with its formula on `Bool` (2.1) nor the redrawing chain's constant `c(π_min)` and the bound `c(π_min) γ ≤ α` (2.2) appears in the tree. The redrawing chain's Dirichlet form is already shown to equal the variance ([`dirichletForm_const_kernel`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/DirichletForm.html#ProbabilityTheory.Kernel.dirichletForm_const_kernel)). Layer 3 is untouched: there is no heat semigroup, no weighted `L^q` norm, no hypercontractivity statement and no mixing bound.

## The frontier

- **The two-point constant**: define `c(p)`, prove its symmetry, continuity and monotonicity, and prove `logSobolevConstant_bool` for every kernel on `Bool` (2.1). The two-point Dirichlet form and variance are explicit, so the work is the one-variable optimisation.
- **The redrawing chain**: prove `α = c(π_min)` for a positive law (2.2), then `c(π_min) γ ≤ α` from it and the existing Poincaré inequality. This depends on 2.1 and on a reduction to two points that the cited sources leave to the literature.
- **The cube example**: write the lazy walk on the `n`-cube as a coordinate kernel with weights `1/n` and read off `α = 1/(2n)` and `γ = 1/n` from tensorization. The only missing input is the uniform two-point redrawing chain's `α = 1/2` and `γ = 1`.
- **The heat semigroup and `L^q` norms**: define `H_t = exp(t(P − I))` and `‖f‖_q`, and prove the semigroup, positivity and self-adjointness facts of 3.1. This is the entry to Layer 3 and does not depend on Layer 2.
- **Gross's theorem and the mixing bound**: the equivalence between `c ≤ α` and hypercontractivity (3.2), then the total-variation bound at time `log log(1/π(x))/(4α) + c/γ` (3.3). Both need 3.1.
