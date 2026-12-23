<!--tauceti-status:v1 {"roadmap":"LogSobolevForMarkovChains","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2","ts":"2026-12-23T00:09:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the redrawing chain's constant c(π_min) for a positive law, c(π_min)γ ≤ α (2.2), and the lazy cube example","state":"partial"},{"id":"Layer 3","remaining":"assemble Gross's theorem (3.2) from the proved derivative bounds, then the mixing bound (3.3)","state":"partial"}],"readme_sha":"f0afec4511f399587e83f43a60cd4c0792010a574d3d4b18f4f8b9a973e29489","roadmap":"LogSobolevForMarkovChains","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2"}-->
# Status: LogSobolevForMarkovChains

This file documents the status of the LogSobolevForMarkovChains roadmap up until `5bfb6b7` (2026-12-23T00:09:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done. Layer 2 is done except for the redrawing chain on more than two points (2.2) and the cube example. In Layer 3, the semigroup facts of 3.1 are proved and so is the differential inequality at the core of Gross's theorem, but the theorem itself (3.2) and the mixing bound (3.3) have not landed.

### Named results

- **Tensorization of the logarithmic Sobolev constant**: for the weighted coordinate chain under a product of laws, none of them a point mass, `α = min_i w_i α_i` ([`logSobolevConstant_coordinateKernel`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Product/LogSobolev.html#ProbabilityTheory.Kernel.logSobolevConstant_coordinateKernel)). The same holds for the spectral gap ([`spectralGap_coordinateKernel`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Product/SpectralGap.html#ProbabilityTheory.Kernel.spectralGap_coordinateKernel)).
- **The logarithmic Sobolev constant on two points**: for every kernel and every probability measure on `Bool`, `α = (π₀ κ(false, true) + π₁ κ(true, false))/(2π₀π₁) · c(π₀)` ([`logSobolevConstant_bool`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/LogSobolev/TwoPoint.html#ProbabilityTheory.Kernel.logSobolevConstant_bool)).
- **Comparison with the spectral gap**: `2α ≤ γ` for every kernel and every probability measure ([`two_mul_logSobolevConstant_le_spectralGap`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/LogSobolev/Basic.html#ProbabilityTheory.Kernel.two_mul_logSobolevConstant_le_spectralGap)).
- **The Stroock–Varopoulos inequality**: for `g ≥ 0` and `q ≥ 1`, `4(q − 1)/q² · E(g^{q/2}) ≤ E(g, g^{q−1})`, for every kernel and measure ([`mul_dirichletForm_rpow_div_two_le_dirichletBilinForm`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/DirichletForm.html#ProbabilityTheory.Kernel.mul_dirichletForm_rpow_div_two_le_dirichletBilinForm)).
- **The hypercontractive differential inequality**: for a reversible Markov kernel and `c ≤ α`, the norm `‖g‖_{q}` has nonpositive derivative along the generator when `q′ = 4c(q − 1)` ([`exists_hasDerivAt_lpNorm_ofReal_nonpos`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/LogSobolev/Hypercontractivity.html#ProbabilityTheory.Kernel.IsReversible.exists_hasDerivAt_lpNorm_ofReal_nonpos)). This is the forward half of Gross's theorem in differential form.

### Notable definitions and infrastructure

- **The logarithmic Sobolev constant** ([`logSobolevConstant`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/LogSobolev/Basic.html#ProbabilityTheory.Kernel.logSobolevConstant)): the infimum of `E(f)/Ent(f²)`, with the junk value `0` where no `f` has nonzero entropy. Every statement of the roadmap is phrased through it.
- **The two-point constant** ([`twoPointConstant`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/LogSobolev/TwoPoint.html#Real.twoPointConstant)): `c(p) = (1 − 2p)/log((1 − p)/p)`, with the value `1/2` at `1/2`. Its symmetry, continuity, monotonicity and bounds are proved, and so is its identification with a logarithmic mean. It is the constant the redrawing chain and `c(π_min) γ ≤ α` are stated with.
- **The heat semigroup** ([`heatSemigroup`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/HeatSemigroup.html#ProbabilityTheory.Kernel.heatSemigroup)): `H_t = exp(t(P − 1))`, with the semigroup law, the backward equation, uniformization, positivity, stochasticity, reversibility and the energy identity `d/dt ‖H_t f‖₂² = −2E(H_t f)`. Everything in continuous time rests on it.

### Roadmap coverage

Layer 1 is done: entropy with its basic facts, the constant, and `2α ≤ γ`. Layer 2 is partial. 2.1 is done, including the two-point redrawing chain's inequality `c(π(false)) Ent(f²) ≤ Var(f)` ([`twoPointConstant_mul_entropy_sq_le_variance`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/LogSobolev/TwoPoint.html#MeasureTheory.Measure.twoPointConstant_mul_entropy_sq_le_variance)). 2.3 is done apart from its Check, the lazy walk on the `n`-cube. In 2.2, the redrawing chain's Dirichlet form is known to equal the variance ([`dirichletForm_const_kernel`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/DirichletForm.html#ProbabilityTheory.Kernel.dirichletForm_const_kernel)), but neither `logSobolevConstant_const` nor `c(π_min) γ ≤ α` appears in the tree. Layer 3 is partial. 3.1 is done; the existing `lpNorm`, with a finite-sum formula and monotonicity in the exponent, plays the role of the roadmap's `weightedLpNorm`. For 3.2, the derivative of `‖H_t f‖_{q(t)}` is computed, including its form at `q = 2` that the converse direction needs, and it is shown nonpositive when `c ≤ α`. The equivalence itself is not stated. 3.3 has not begun.

## The frontier

- **Gross's theorem (3.2)**: integrate the nonpositive derivative into `‖H_t f‖_{q(t)} ≤ ‖f‖₂` for `f ≥ 0`. Then pass to smaller `q` with [`lpNorm_le_lpNorm_of_exponent_le`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/LpSeminorm/LpNorm.html#MeasureTheory.lpNorm_le_lpNorm_of_exponent_le) and to general `f` with [`abs_heatSemigroup_mulVec_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/HeatSemigroup.html#ProbabilityTheory.Kernel.abs_heatSemigroup_mulVec_le). The converse follows from the derivative at `t = 0` and [`hasDerivAt_lpNorm_ofReal_of_eq_two`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/LogSobolev/Hypercontractivity.html#ProbabilityTheory.Kernel.IsReversible.hasDerivAt_lpNorm_ofReal_of_eq_two). Every ingredient is in the tree; what remains is assembly, together with the case `c ≤ 0`.
- **The cube example (2.3)**: write the lazy walk on the `n`-cube as a coordinate kernel with weights `1/n` and read off `α = 1/(2n)` and `γ = 1/n`. The two-point formula now gives `α = 1/2` for the uniform two-point redrawing chain. Its spectral gap `γ = 1` is not stated in the tree.
- **The redrawing chain (2.2)**: prove `α = c(π_min)` for a positive law on any finite set. The sources leave the reduction to two points to the literature, so this is the least routine target left.
- **Comparison from below (2.2)**: `c(π_min) γ ≤ α`, which follows from the previous item and the Poincaré inequality.
- **The mixing bound (3.3)**: the total-variation bound at time `log log(1/π(x))/(4α) + c/γ`. It needs 3.2 and the variance decay `Var(H_u g) ≤ e^{−2γu} Var(g)`. The tree has the energy identity, but that decay is not stated.
