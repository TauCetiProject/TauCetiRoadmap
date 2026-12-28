<!--tauceti-status:v1 {"roadmap":"NonlinearSchrodingerEquations","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"mass, energies, H¹ characterisation, Gaussian checks (§1.1); restarting, gluing, maximal solutions (§1.2); profile and scattering notions (§1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"chain rule for ∇g(u) and explicit T^{1−dα/4} factor (§3.1); homogeneous Sobolev embedding, energy continuity on H¹ (§3.2); §3.3; §3.4","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"the energy bounds of §8.1 and the small-data theorem of §8.2; only the sech standing-wave profile of §8.2's check exists","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"},{"id":"Layer 13","state":"untouched"}],"readme_sha":"d0b0cce1604eb0a20aad9729e2eda1858a5bc8eb897455a5bf10a4430bb47567","roadmap":"NonlinearSchrodingerEquations","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: NonlinearSchrodingerEquations

This file documents the status of the NonlinearSchrodingerEquations roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap now has its notion of solution and Duhamel's formula for it, so Layer 1 is past its main obstacle, but it is still partial. Layer 3 has the pointwise, spatial and dual-Strichartz estimates for the nonlinearity and Gagliardo–Nirenberg in every dimension. None of the local theories, conservation laws, blow-up, scattering or the extensions of Layers 11–13 has begun.

### Named results

- **Duhamel's formula up to the mass-critical power**: for `dα ≤ 4`, a curve is a solution exactly when it satisfies `u(t) = S(t)u(0) − i∫_0^t S(t − s)g(u(s)) ds` on every shorter closed interval, with its nonlinearity in the Strichartz space dual to `(q, α + 2)` ([`isNLSSolution_iff_exists_duhamel_of_mul_le_four`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Schrodinger/Semilinear/Duhamel.html#TauCeti.isNLSSolution_iff_exists_duhamel_of_mul_le_four)). A [general version](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Schrodinger/Semilinear/Duhamel.html#TauCeti.isNLSSolution_iff_duhamel) allows forcing in the dual of any admissible pair.
- **The free solutions are the free evolutions**: for `(d − 2)α ≤ 4`, a solution of `i∂ₜu + Δu = 0` on `[0, T)` is exactly `S(t)u(0)` ([`isNLSSolution_zero_left_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Schrodinger/Semilinear/Solution.html#TauCeti.isNLSSolution_zero_left_iff)). This is §1.2's acceptance check.
- **The Gagliardo–Nirenberg inequality on the line**: `‖u‖_p ≤ ‖u‖₂^{1/2+1/p}‖u′‖₂^{1/2−1/p}` for `2 ≤ p ≤ ∞`, with constant `1` ([`eLpNorm_le_eLpNorm_rpow_mul_eLpNorm_rpow`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/GagliardoNirenberg/Line.html#TauCeti.HasWeakLineDerivOn.eLpNorm_le_eLpNorm_rpow_mul_eLpNorm_rpow)). With the versions for dimension two and for dimension three and higher, §3.2's inequality holds in every dimension.
- **The Lipschitz estimate for the power nonlinearity in dual Lebesgue spaces**: `‖g(u) − g(v)‖_{r′}` is bounded by `‖u − v‖_r` times a factor in `‖u‖_r` and `‖v‖_r`, for `r = α + 2` ([`eLpNorm_powerNonlinearity_sub_le_dual`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Semilinear/PowerNonlinearity/Estimates.html#TauCeti.Semilinear.eLpNorm_powerNonlinearity_sub_le_dual)). It now has a [space-time counterpart](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Schrodinger/Semilinear/Forcing.html#TauCeti.NLS.eNorm_sub_le_of_ae_eq_powerNonlinearity) for forcings in the dual Strichartz space.
- **The modulation shift of the momentum**: multiplying `f ∈ H¹` by `e^{2πi⟨v, x⟩}` adds `2π‖f‖₂² v` to its momentum ([`momentum_eq_add_smul_of_ae_eq_fourierChar_smul`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Schrodinger/Observables.html#MeasureTheory.Lp.momentum_eq_add_smul_of_ae_eq_fourierChar_smul)), Layer 1's check on the Fourier-side momentum.

### Notable definitions and infrastructure

- **Solutions** [`IsNLSSolution`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Schrodinger/Semilinear/Solution.html#TauCeti.IsNLSSolution) are continuous `L²` curves in `L^q_loc L^{α+2}` that satisfy the weak formulation against Schwartz functions. The [Strichartz exponent](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Schrodinger/Semilinear/Solution.html#TauCeti.NLS.strichartzExponent) `q = 4(α + 2)/(dα)` comes with its scaling relation and admissibility range. Every theorem of Layers 2 and 4–10 is stated about this class.
- **The power nonlinearity** [`powerNonlinearity`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Semilinear/PowerNonlinearity/Basic.html#TauCeti.Semilinear.powerNonlinearity) `μ|z|^{p−1}z`, shared with the semilinear wave equation, is `C¹` and satisfies `Im(g(z) z̄) = 0`. For `dα ≤ 4` it [maps the solution class into the dual Strichartz space](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Schrodinger/Semilinear/Forcing.html#TauCeti.NLS.exists_ae_eq_powerNonlinearity).
- **The momentum and variance**, [`momentum`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Schrodinger/Observables.html#MeasureTheory.Lp.momentum) and [`variance`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Schrodinger/Observables.html#MeasureTheory.Lp.variance), are defined on all of `L²`. The momentum is the quantity of Layers 2 and 7, and the variance is the quantity of Glassey's argument in Layer 9.

### Roadmap coverage

Layer 1 is partial:
- **§1.1** has the nonlinearity, momentum and variance, but the mass, kinetic energy, potential term and energy are not defined for this equation. The `H¹` characterisation of finite kinetic energy and the Gaussian checks are also missing.
- **§1.2** has the solution class, the Duhamel equivalence and its checks, but not restarting, gluing or maximal solutions.
- **§1.3**, the profile and scattering notions, was not found.

Layer 3 is partial:
- **§3.1** has everything except the chain rule for `∇g(u)`. The time factor `T^{1−dα/4}` is also not visible in the new space-time estimate's documentation.
- **§3.2** has Gagliardo–Nirenberg, but not the homogeneous Sobolev embedding or the continuity of the potential term on `H¹`.
- **§3.3** and **§3.4** have not landed.

Layer 8 is partial only nominally. The one-dimensional [sech profile](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Schrodinger/Semilinear/SechProfile.html#TauCeti.NLS.sechProfile) of §8.2's check is there, with [its stationary equation](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Schrodinger/Semilinear/SechProfile.html#TauCeti.NLS.hasDerivAt_deriv_sechProfile) and [its mass](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Schrodinger/Semilinear/SechProfile.html#TauCeti.NLS.integral_sechProfile_sq), but neither theorem of the layer is.

Layers 2, 4–7 and 9–13 are untouched.

## The frontier

- **Restarting, gluing and maximal solutions (§1.2)**: what remains is to restart a solution at `t₀`, glue two solutions, and define the maximal solution and the blow-up alternative. These close Layer 1's solution theory.
- **Tsutsumi's theorem (§4.1)**: for `dα < 4`, global well-posedness in `L²` by contraction on Duhamel's formula. The equivalence and the dual-Strichartz forcing are in place. The contraction still needs §3.1's time factor `T^{1−dα/4}`, either as an explicit bound or read off the new difference estimate.
- **Mass conservation (§3.4)**: Ozawa's argument from the integral equation. Duhamel's formula and the gauge identity `Im(g(u)ū) = 0` are in place, but the mass `M` is not yet defined as a named quantity.
- **The rest of §1.1**: define the mass, the kinetic energy, the potential term and the energy, prove that finite kinetic energy means `H¹`, and compute the Gaussian values.
- **Symmetries of solutions (§2.1–§2.2)**: scaling, translation, phase and the Galilean transformation acting on the solution class, which can now be stated.
