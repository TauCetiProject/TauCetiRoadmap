<!--tauceti-status:v1 {"roadmap":"CoulombAndRieszGases","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.1 beyond the lower bounds and s\u003c0 positive definiteness (log kernel for d\u003e1, interactions, energy, Laplacians); §1.4 beyond the kernel extension identity; §§1.2–1.3, 1.5–1.7","state":"partial"},{"id":"Layer 2","state":"untouched"}],"readme_sha":"7460979746b2f2c0d6fa142a7d32e5846c4b3006c8a82c7f7a0cdbb7e7d03ba9","roadmap":"CoulombAndRieszGases","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: CoulombAndRieszGases

This file documents the status of the CoulombAndRieszGases roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 has its kernel and three of the kernel theorems: the pointwise lower bounds, conditional strict positive definiteness for `−2 < s < 0` in every dimension, and the Caffarelli–Silvestre identity for the kernel itself. Interactions, energies and every macroscopic problem from the equilibrium measure onward have not begun. Layer 2 is untouched.

### Named results

- **Conditional strict positive definiteness for `−2 < s < 0`**: for finite measures `μ, ν` of equal mass with moments of order `−s`, on a space of any dimension, `∬ g(x − y) d(μ − ν)^{⊗2}` is [nonnegative](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RieszGasKernel/Basic.html#TauCeti.integral_gasKernel_sub_nonneg) and [vanishes only when `μ = ν`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RieszGasKernel/Basic.html#TauCeti.integral_gasKernel_sub_eq_zero_iff). This is the §1.1 milestone for `s < 0` under its proposed names, proved by Gaussian subordination with no restriction on the supports.
- **The Caffarelli–Silvestre identity for the gas kernel**: for `d − 2 < s`, the extension of `g` to `ℝ^d × ℝ` satisfies [`−div(|y|^γ∇G) = c_{d,s}δ₀`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RieszGasKernel/Extension.html#TauCeti.div_weight_grad_gasKernel) against compactly supported `C¹` test functions, and each half-space carries half of the mass. This is the first milestone of the electric formulation (§1.4).
- **The kernel lower bounds**: for `s < 0`, [`κ_s(g(x) + g(y)) ≤ g(x − y)`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RieszGasKernel/Basic.html#TauCeti.kappa_mul_gasKernel_add_le_gasKernel_sub), and for `s = 0`, [`min(g(x), g(y)) − log 2 ≤ g(x − y)`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RieszGasKernel/Basic.html#TauCeti.min_gasKernel_sub_log_two_le) ([S, Remark 2.3]). These will make the symmetrized kernel `g(x − y) + V(x) + V(y)` bounded below.

### Notable definitions and infrastructure

- **The Riesz–Coulomb gas kernel** [`gasKernel`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RieszGasKernel/Basic.html#TauCeti.gasKernel), `|x|^{−s}/s` for `s ≠ 0` and `−log|x|` for `s = 0`, with `g(0) = +∞` for `s ≥ 0`. It comes with the confinement constant [`κ_s = max(1, 2^{−s−1})`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RieszGasKernel/Basic.html#TauCeti.gasKernel.kappa) of hypothesis (A2). The one convention covers the whole family, logarithmic case included.
- **The kernel extension and its flux constant**: [`gasKernelExtension`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RieszGasKernel/Extension.html#TauCeti.gasKernelExtension) evaluates `g` at the radius of `ℝ^{d+1}`, and [`gasKernelExtensionConstant`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RieszGasKernel/Extension.html#TauCeti.gasKernelExtensionConstant) is `c_{d,s}`, positive throughout the range and equal to `2π` for the planar logarithmic potential. They are the setting for the electric energy and the fractional Laplacian of §1.4.
- **Gaussian kernel energies in every dimension**: [`∬ e^{−c|x−y|²} d(μ − ν)^{⊗2}`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Kernel/GaussianEnergy.html#TauCeti.integral_norm_charFun_sub_sq_stdGaussian) is a Gaussian average of `|φ_μ − φ_ν|²`. With the superposition of `|x − y|^α` over Gaussians this proves the positive definiteness above. It is also the template the logarithmic case needs.

The one-dimensional log gas in the random-matrix normalization exists elsewhere in Tau Ceti. It includes [existence and uniqueness of its logarithmic equilibrium measure](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/BetaGas/EquilibriumUniqueness.html#TauCeti.Probability.existsUnique_isMinOn_logarithmicEnergy) and positive definiteness of `−log|x − y|` on `ℝ`. The README assigns that material to RandomMatrices, and it does not discharge milestones here, which are stated in `ℝ^d`.

### Roadmap coverage

**Layer 1** is partial. In §1.1 the lower bounds and the case `s < 0` of positive definiteness are proved. A search of the documentation finds nothing for the rest of §1.1: the case `s = 0` in dimension above one, `gasMutualInteraction`, `gasInteractionDiff` and its nonnegativity, local integrability, scaling, annulus means, the Coulomb and kernel Laplacians, spatial means, superharmonicity and the maximum principle. In §1.4 only the kernel form of the extension identity is proved. §1.2, §1.3 and §§1.5–1.7 have not begun: there is no `gasEnergy`, `IsGasEquilibrium` or `thermalEnergy`. **Layer 2** is untouched, with no `gasHamiltonian` or `gasMeasure`. Its Tau Ceti suppliers are in place: Γ-convergence ([`TendstoGamma`](https://taucetiproject.org/docs/TauCeti/Topology/Semicontinuity/GammaConvergence.html#TauCeti.TendstoGamma)), [`HasLDP`](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/Basic.html#TauCeti.Probability.HasLDP) and the finite de Finetti bound.

## The frontier

- **The logarithmic kernel in every dimension**: conditional strict positive definiteness of `−log|x − y|` on `ℝ^d` through Frullani's formula. It would combine the new dimension-free Gaussian energy identity with the existing [one-dimensional Gaussian superposition of the logarithmic energy](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Kernel/Logarithmic.html#MeasureTheory.two_mul_integral_log_abs_sub_sub_sub).
- **Interactions and the energy functional**: define the exponent ranges, `gasMutualInteraction`, `gasInteractionDiff` and the energy `E` by truncation from below on `P_s(ℝ^d)`, and restate positive definiteness as `gasInteractionDiff_nonneg` for `−2 < s < d`. The case `s > 0` is supplied by RieszPotentialTheory.
- **Extension identity for potentials**: pass from the kernel to `−div(|y|^γ∇h^μ) = c_{d,s}μ ⊗ δ₀` for finite `μ` with `h^μ ∈ L¹_loc`. This needs the local integrability of `g` and the potential `h^μ`, which do not exist yet.
- **The rest of §1.1's kernel analysis**: local integrability, continuity of potentials with `L^p` densities, and the Coulomb identity `−Δg = |S^{d−1}|δ₀`. Superharmonicity and the maximum principle draw on CapacityAndFinePotentialTheory.
- **The equilibrium measure (§1.2)**: existence, uniqueness and the Frostman characterization for `−2 < s < d`. It waits on the energy functional and on the full range of positive definiteness.
