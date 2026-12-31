<!--tauceti-status:v1 {"roadmap":"CoulombAndRieszGases","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c","ts":"2026-12-30T13:39:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.1: log kernel for d\u003e1, full-range gasInteractionDiff_nonneg, L^p continuity, means, superharmonicity; §1.4 fractional Laplacian, Fourier form; §§1.2–1.3, 1.5–1.7","state":"partial"},{"id":"Layer 2","remaining":"partition-function bounds, Γ-convergence, both LDPs, law of large numbers, propagation of chaos, Ginibre gas; §§2.3–2.4","state":"partial"}],"readme_sha":"6f4c1a9aa16bbe5fbf9834dcb4e8f37ad92f8e7e98568978721837550e8889ef","roadmap":"CoulombAndRieszGases","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c"}-->
# Status: CoulombAndRieszGases

This file documents the status of the CoulombAndRieszGases roadmap up until `addc90d` (2026-12-30T13:39:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 now has its kernel, both potentials and the interactions. The proved kernel theorems are the lower bounds, local integrability, conditional strict positive definiteness for `−2 < s < 0`, the Coulomb identity and the Caffarelli–Silvestre identity. The energy functional and every macroscopic problem from the equilibrium measure onward have not begun. Layer 2 has its Hamiltonian and Gibbs measure, with exchangeability and the identification with the β-ensembles, but none of its asymptotic theorems.

### Named results

- **The Coulomb identity**: for `s = d − 2` the [kernel satisfies `−Δg = |S^{d−1}|δ₀`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RieszGasKernel/Coulomb.html#TauCeti.laplacian_gasKernel) against compactly supported `C²` tests. Hence [`−Δh^μ = |S^{d−1}|μ`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RieszGasKernel/Coulomb.html#TauCeti.laplacian_gasPotential) for every compactly supported finite measure.
- **The Caffarelli–Silvestre identity**: for `d − 2 < s`, the extension of `g` to `ℝ^d × ℝ` satisfies [`−div(|y|^γ∇G) = c_{d,s}δ₀`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RieszGasKernel/Extension.html#TauCeti.div_weight_grad_gasKernel). The extended potential of a finite measure whose potential converges absolutely almost everywhere [satisfies `−div(|y|^γ∇h^μ) = c_{d,s}μ ⊗ δ₀`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RieszGasKernel/Measure.html#TauCeti.div_weight_grad_gasKernelExtensionPotential).
- **Conditional strict positive definiteness for `−2 < s < 0`**: in any dimension, for finite measures of equal mass with moments of order `−s`, `∬ g d(μ − ν)^{⊗2}` is nonnegative and [vanishes only when `μ = ν`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RieszGasKernel/Basic.html#TauCeti.integral_gasKernel_sub_eq_zero_iff). The proof is by Gaussian subordination, and supports may be unbounded. It is also [stated for `gasInteractionDiff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RieszGasKernel/Interaction.html#TauCeti.gasInteractionDiff_nonneg_of_neg).
- **Agreement with the β-ensembles**: in dimension one at `s = 0`, the [Gibbs measure with potential `V` is the beta-gas measure for `2V`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gas/Basic.html#TauCeti.gasMeasure_eq_betaGasMeasure), with the same partition function, whenever that partition function is positive.
- **Exchangeability**: the [Gibbs measure is invariant under every permutation](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gas/Basic.html#TauCeti.gasMeasure_map_perm) of the particles.

### Notable definitions and infrastructure

- **The Riesz–Coulomb gas kernel** [`gasKernel`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RieszGasKernel/Basic.html#TauCeti.gasKernel) is `|x|^{−s}/s`, or `−log|x|` when `s = 0`, with `g(0) = +∞` for `s ≥ 0`. One convention covers the whole family.
- **Truncated potentials and interactions**: the extended-real [`gasPotential`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RieszGasKernel/Potential/Basic.html#TauCeti.gasPotential), [`gasMutualInteraction`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RieszGasKernel/Interaction.html#TauCeti.gasMutualInteraction) and [`gasInteractionDiff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RieszGasKernel/Interaction.html#TauCeti.gasInteractionDiff) are all defined by truncation from below, as in the README's Conventions. Together with the moment class [`HasGasMoment`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RieszGasKernel/Interaction.html#TauCeti.HasGasMoment), they are the vocabulary in which the energy `E` and the equilibrium problem will be stated.
- **The Gibbs measure** [`gasMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gas/Basic.html#TauCeti.gasMeasure), built from [`gasHamiltonian`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gas/Basic.html#TauCeti.gasHamiltonian) and the partition function. It is a probability measure exactly when the partition function is nonzero and finite.

### Roadmap coverage

**Layer 1** is partial.

- **§1.1, proved**: the lower bounds, local integrability of `g` and `h^μ`, scaling ([`gasPotential_smul`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RieszGasKernel/Potential/Basic.html#TauCeti.gasPotential_smul)), positive definiteness for `s < 0`, and the Coulomb kernel.
- **§1.1, not found by a search of the index**:
  - positive definiteness for `s = 0` beyond the line, and the general `gasInteractionDiff_nonneg`;
  - continuity of `h^μ` for `L^p` densities;
  - annulus and spatial means;
  - the general Laplacian of `g_s`;
  - superharmonicity and the maximum principle.
- **§1.4**: the extension identity is proved for kernels and measures. Only the constant `κ_{d,s}` exists for the fractional Laplacian; the identity itself, the Fourier form and the electric energy do not.
- **§1.2, §1.3 and §§1.5–1.7** have not begun. There is no `gasEnergy`, `IsGasEquilibrium` or `thermalEnergy`.

**Layer 2** is partial. In §2.2, exchangeability and the agreement with the β-ensembles are proved. Nothing else in Layer 2 appears in the index:

- the partition-function bounds;
- Γ-convergence and equicoercivity;
- both large deviation principles;
- the law of large numbers;
- propagation of chaos;
- the Ginibre gas;
- §2.3 and §2.4.

## The frontier

- **The logarithmic kernel in every dimension**: prove conditional strict positive definiteness of `−log|x − y|` on `ℝ^d`. The [Gaussian scale representation](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RieszGasKernel/Gaussian.html#TauCeti.RieszGasKernel.gaussianConstant_smul_integral_gasKernel_smul) now covers `s = 0`. What remains is to combine it with the dimension-free [Gaussian energy identity](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Kernel/GaussianEnergy.html#TauCeti.integral_norm_charFun_sub_sq_stdGaussian) under the logarithmic moments of `HasGasMoment`. The existing result is [only on the line](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Kernel/Logarithmic.html#MeasureTheory.two_mul_integral_log_abs_sub_sub_sub).
- **Positive definiteness on the whole range**: state `gasInteractionDiff_nonneg` for `−2 < s < d`. This needs the case `s = 0` above and the case `s > 0` from RieszPotentialTheory, rescaled by `s⁻¹`.
- **The energy functional and the equilibrium measure (§1.2)**: define `gasEnergy` on `P_s` from the interactions now in place, then prove coercivity, existence and uniqueness, and the Frostman characterization. Uniqueness waits on the full range of positive definiteness.
- **The partition function (§2.2)**: prove `Z_{N,β} < ∞` under (A4) and the Jensen lower bound on `log Z_{N,β}`. These are the first steps toward the large deviation principle now that the Gibbs measure exists.
- **The fractional Laplacian and Fourier form (§1.4)**: prove `∫ g(−Δ)^{(d−s)/2}φ = κ_{d,s}φ(0)`, for which [the constant](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RieszGasKernel/FractionalConstant.html#TauCeti.gasKernelFractionalConstant) is now defined, and `∬ g dμ dμ = C_{d,s}∫|μ̂|²|ξ|^{s−d}`. The electric energy comes after these.
