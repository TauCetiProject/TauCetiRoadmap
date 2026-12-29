<!--tauceti-status:v1 {"roadmap":"CoulombAndRieszGases","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.1: log kernel for d\u003e1, interactions, L^p continuity, means, general Laplacian, superharmonicity; §1.4 beyond the extension identity; §§1.2–1.3, 1.5–1.7","state":"partial"},{"id":"Layer 2","state":"untouched"}],"readme_sha":"7460979746b2f2c0d6fa142a7d32e5846c4b3006c8a82c7f7a0cdbb7e7d03ba9","roadmap":"CoulombAndRieszGases","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: CoulombAndRieszGases

This file documents the status of the CoulombAndRieszGases roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 has its kernel, a real-valued potential, and these kernel theorems: the lower bounds, local integrability, conditional strict positive definiteness for `−2 < s < 0`, the Coulomb identity `−Δg = |S^{d−1}|δ₀`, and the Caffarelli–Silvestre identity for kernels and finite measures. Interactions and energies have not begun, and neither has any macroscopic problem from the equilibrium measure onward. Layer 2 is untouched.

### Named results

- **The Coulomb identity**: for `s = d − 2` the [kernel satisfies `−Δg = |S^{d−1}|δ₀`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RieszGasKernel/Coulomb.html#TauCeti.laplacian_gasKernel) against compactly supported `C²` tests. Hence [`−Δh^μ = |S^{d−1}|μ`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RieszGasKernel/Coulomb.html#TauCeti.laplacian_gasPotential) for every compactly supported finite measure.
- **The Caffarelli–Silvestre identity**: for `d − 2 < s`, the extension of `g` to `ℝ^d × ℝ` satisfies [`−div(|y|^γ∇G) = c_{d,s}δ₀`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RieszGasKernel/Extension.html#TauCeti.div_weight_grad_gasKernel). For a finite measure whose potential converges absolutely almost everywhere, its extended potential satisfies [`−div(|y|^γ∇h^μ) = c_{d,s}μ ⊗ δ₀`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RieszGasKernel/Measure.html#TauCeti.div_weight_grad_gasKernelExtensionPotential). The [boundary flux](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RieszGasKernel/BoundaryFlux.html#TauCeti.tendsto_integral_boundaryFlux_gasKernelExtensionPotential) from each half-space is half of the source. This is the first milestone of §1.4.
- **Conditional strict positive definiteness for `−2 < s < 0`**: for finite measures `μ, ν` of equal mass with moments of order `−s`, in any dimension, `∬ g(x − y) d(μ − ν)^{⊗2}` is [nonnegative](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RieszGasKernel/Basic.html#TauCeti.integral_gasKernel_sub_nonneg) and [vanishes only when `μ = ν`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RieszGasKernel/Basic.html#TauCeti.integral_gasKernel_sub_eq_zero_iff). The proof is Gaussian subordination, with no restriction on supports.
- **Local integrability**: for `s < d`, both the [kernel](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RieszGasKernel/Potential/Basic.html#TauCeti.locallyIntegrable_toReal_gasKernel) (logarithmic case included) and the [potential of any finite measure](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RieszGasKernel/Potential/Basic.html#TauCeti.locallyIntegrable_gasKernelPotential) are locally integrable.
- **The kernel lower bounds**: [`κ_s(g(x) + g(y)) ≤ g(x − y)`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RieszGasKernel/Basic.html#TauCeti.kappa_mul_gasKernel_add_le_gasKernel_sub) for `s < 0`, and [`min(g(x), g(y)) − log 2 ≤ g(x − y)`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RieszGasKernel/Basic.html#TauCeti.min_gasKernel_sub_log_two_le) for `s = 0` ([S, Remark 2.3]).

### Notable definitions and infrastructure

- **The Riesz–Coulomb gas kernel** [`gasKernel`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RieszGasKernel/Basic.html#TauCeti.gasKernel) is `|x|^{−s}/s`, or `−log|x|` when `s = 0`, with `g(0) = +∞` for `s ≥ 0`. It comes with the confinement constant [`κ_s`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RieszGasKernel/Basic.html#TauCeti.gasKernel.kappa) of (A2). One convention covers the whole family.
- **Real potentials**: [`gasKernelPotential`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RieszGasKernel/Potential/Basic.html#TauCeti.gasKernelPotential) and its extension [`gasKernelExtensionPotential`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RieszGasKernel/Potential/Extension.html#TauCeti.gasKernelExtensionPotential) integrate the real representative of `g` (zero at the pole) against a measure. The Coulomb and extension identities for measures are stated with them. The README's extended-real `gasPotential`, with its truncation convention, does not exist yet.
- **Gaussian kernel energies in every dimension**: [`∬ e^{−c|x−y|²} d(μ − ν)^{⊗2}`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Kernel/GaussianEnergy.html#TauCeti.integral_norm_charFun_sub_sq_stdGaussian) is a Gaussian average of `|φ_μ − φ_ν|²`. This is the engine of positive definiteness, and the template for the logarithmic case.

### Roadmap coverage

**Layer 1** is partial. In §1.1, the lower bounds, local integrability of `g` and `h^μ`, positive definiteness for `s < 0` and the Coulomb kernel are proved, and scaling holds for the real potential. A search of the documentation finds nothing for the rest of §1.1 (`s = 0` beyond the line, interactions, `L^p` continuity, annulus and spatial means, the general Laplacian, superharmonicity, the maximum principle).

In §1.4 the extension identity is proved for kernels and finite measures. The fractional Laplacian, the Fourier form and the electric energy are not proved. Some Fourier-side tools exist: the [Riesz derivative](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszDerivative/Basic.html#SchwartzMap.rieszDeriv) and dyadic frequency cutoffs. §1.2, §1.3 and §§1.5–1.7 have not begun: there is no `gasEnergy`, `IsGasEquilibrium` or `thermalEnergy`.

**Layer 2** is untouched, with no `gasHamiltonian` or `gasMeasure`. Its Tau Ceti suppliers are in place: Γ-convergence ([`TendstoGamma`](https://taucetiproject.org/docs/TauCeti/Topology/Semicontinuity/GammaConvergence.html#TauCeti.TendstoGamma)), [`HasLDP`](https://taucetiproject.org/docs/TauCeti/Probability/LargeDeviations/Basic.html#TauCeti.Probability.HasLDP) and the finite de Finetti bound.

## The frontier

- **The logarithmic kernel in every dimension**: conditional strict positive definiteness of `−log|x − y|` on `ℝ^d`, via Frullani's formula. It would combine the dimension-free Gaussian energy identity with the existing [one-dimensional Gaussian superposition of the logarithmic energy](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Kernel/Logarithmic.html#MeasureTheory.two_mul_integral_log_abs_sub_sub_sub).
- **Interactions and the energy functional**: this needs four things.
  - The exponent ranges and the extended-real `gasPotential`.
  - `gasMutualInteraction` and `gasInteractionDiff`.
  - The energy `E` on `P_s(ℝ^d)`.
  - Positive definiteness restated as `gasInteractionDiff_nonneg` for `−2 < s < d`; the case `s > 0` is supplied by RieszPotentialTheory.
- **The fractional Laplacian and Fourier form (§1.4)**: `∫ g(−Δ)^{(d−s)/2}φ = κ_{d,s}φ(0)` and `∬ g dμ dμ = C_{d,s}∫|μ̂|²|ξ|^{s−d}`. Then comes the electric energy, which needs the extension identity, now proved, plus Green's formula with the weight `|y|^γ`.
- **The rest of §1.1's potential analysis**: continuity of `h^μ` for `L^p` densities, the Laplacian of `g_s` for `s < d − 2`, spatial means, superharmonicity and the maximum principle. The last two draw on CapacityAndFinePotentialTheory.
- **The equilibrium measure (§1.2)**: existence, uniqueness and the Frostman characterization for `−2 < s < d`. It waits on the energy functional and on the full range of positive definiteness.
