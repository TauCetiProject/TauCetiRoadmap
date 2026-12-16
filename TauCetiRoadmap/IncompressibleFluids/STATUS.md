<!--tauceti-status:v1 {"roadmap":"IncompressibleFluids","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760","ts":"2026-12-14T02:32:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the s = 1 Check of §3.3 (the product estimate as the Leibniz rule with Hölder's inequality)","state":"partial"},{"id":"Layer 4","remaining":"planar smoothing for L² data with ‖∇u(t)‖₂² ≤ ‖u₀‖₂²/(2νt) (§4.3)","state":"partial"},{"id":"Layer 5","remaining":"C([0,T]; H^{1/2}) ∩ L²(H^{3/2}) regularity of Fujita–Kato solutions (§5.2); smoothing for t \u003e 0 (§5.3)","state":"partial"},{"id":"Layer 6","remaining":"Hˢ local existence (§6.3); Beale–Kato–Majda (§6.4); global planar Hˢ theory and agreement with Yudovich solutions (§6.5)","state":"partial"}],"readme_sha":"aae80b2e5381dc5431692b72d4380d2551d2c064d4a77fbe5eb48d27fb6c8ae2","roadmap":"IncompressibleFluids","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760"}-->
# Status: IncompressibleFluids

This file documents the status of the IncompressibleFluids roadmap up until `2255146` (2026-12-14T02:32:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The linear theory of Layers 1 and 2 is complete, and the Navier–Stokes theory of Layers 4 and 5 is largely in place: Leray's existence theorem, Prodi–Serrin weak–strong uniqueness, the Kato and Fujita–Kato theorems, Leray's blow-up rate, eventual regularity and planar persistence of `Hˢ` regularity are all proved. For Euler, Yudovich's theorem is complete, but there is no `Hˢ` existence theory yet, and the Beale–Kato–Majda criterion has not begun.

### Named results

- **Leray's existence theorem** — in dimensions two and three, every `u₀ ∈ L²_σ` with a force in `L²(L²)` has a Leray–Hopf solution [for all time](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/LerayExistence.html#TauCeti.exists_forall_isLerayHopfSolution) that satisfies the strong energy inequality.
- **The Prodi–Serrin theorem** — for `d ≤ 4`, a weak solution in `L^q(L^r)` with `2/q + d/r = 1` [coincides with every Leray–Hopf solution](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/WeakStrongUniqueness.html#TauCeti.IsLerayHopfSolution.ae_eq_of_memLp) with the same data.
- **The Kato and Fujita–Kato theorems** — mild solutions for critical data, [`u₀ ∈ L^d`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/MildSolution/Kato.html#TauCeti.exists_isNavierStokesMildSolution) in every dimension and [`u₀ ∈ H^{1/2}`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/MildSolution/FujitaKato.html#TauCeti.exists_memLp_four_isNavierStokesMildSolutionAE) in three, exist locally, exist globally for small data, are unique, and depend locally Lipschitz on the datum.
- **Leray's blow-up rate and eventual regularity** — in three dimensions a strong solution that blows up at `T*` has `‖∇u(t)‖₂` [at least of order `(T* − t)^{−1/4}`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/BlowUpRate.html#TauCeti.exists_mul_rpow_le_sqrt_gradientForm), and a Leray–Hopf solution with the strong energy inequality is [strong after a finite time](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/EventualRegularity.html#TauCeti.exists_mem_Ioo_forall_isNavierStokesStrongSolution).
- **Yudovich's theorem** — every planar initial vorticity in `L¹ ∩ L^∞` has a Yudovich solution of the Euler equations [for all time](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/Yudovich/Existence.html#Orientation.exists_forall_isYudovichSolution), and it is [unique](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/Yudovich/Uniqueness.html#Orientation.IsYudovichSolution.ae_eq) (TauCeti#55468), through uniqueness for the continuity equation with a log-Lipschitz field.

### Notable definitions and infrastructure

- [`IsNavierStokesStrongSolution`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/StrongSolution.html#TauCeti.IsNavierStokesStrongSolution), weak solutions with `∇u ∈ L^∞(L²)` and `Δu ∈ L²(L²)`, links the three solution theories: Fujita–Kato solutions with `H¹` data are strong, planar weak solutions with `H¹` data are strong, and strong solutions fall under weak–strong uniqueness.
- The [`Hˢ` energy](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/BesselPotential/Energy/Basic.html#TauCeti.besselEnergy) of a real `L²` field, finite exactly on `Hˢ` and lower semicontinuous, lets `Hˢ` bounds pass to limits of weak solutions; it carries the planar persistence theorem.
- The [Fourier-truncated Navier–Stokes equations](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/Truncated/Solution.html#TauCeti.IsTruncatedNavierStokesSolution) have [solutions with `Hˢ` bounds uniform in the cutoff and in `ν`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/Truncated/Solution.html#TauCeti.exists_isTruncatedNavierStokesSolution), the approximation scheme for Kato's local existence in `Hˢ`.

### Roadmap coverage

- **Layers 1 and 2** are done. The pieces earlier reports named as missing are in the index: `ℙ` is [unbounded on `L¹`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/LerayProjection/Unbounded.html#TauCeti.not_exists_eLpNorm_lerayProjection_one_le) and on `L^∞`, `ℙ(φe)` [decays like `‖x‖^{−d}`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/LerayProjection/Decay.html#TauCeti.norm_lerayProjection_smul_const_le), and Duhamel's formula for the linear Stokes system [includes the `div F` force](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/MildSolution/LinearStokes.html#TauCeti.IsLinearStokesSolution.inner_eq_stokesSemigroup_add_setIntegral_oseenConvolutionL).
- **Layer 3** is done except one Check of §3.3: the failure of the algebra property of `Hˢ(ℝ)` and the `J²` commutator identity are proved, but the `s = 1` Check was not found.
- **Layer 4:** §4.1, §4.2 and §4.4 (for `d ≤ 4`) are done. §4.3 now has the weak vorticity equation and the enstrophy identity, and lacks only smoothing for `L²` data with the bound `‖∇u(t)‖₂² ≤ ‖u₀‖₂²/(2νt)`.
- **Layer 5:** §5.1 and §5.4 are done, the planar persistence of `Hˢ` regularity stated for data in `H¹_σ`. §5.2 lacks the `C([0, T]; H^{1/2}) ∩ L²(H^{3/2})` regularity, only boundedness in `H^{1/2}` being proved; §5.3 lacks smoothing for `t > 0`.
- **Layer 6:** §6.2 is done, including the [`Lᵖ` bound of `∇u` by the vorticity](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/BiotSavart/Gradient.html#TauCeti.exists_eLpNorm_weakFDeriv_le_eLpNorm_sub_adjoint) and the far field. §6.3 has uniqueness, `L²` stability and the inviscid rate, but no existence. §6.4 has not begun. §6.5 has all of Yudovich's theorem, with the Hölder-continuous flow, but not the global `Hˢ` theory or agreement.

## The frontier

- **Kato's local existence in `Hˢ`** (§6.3): pass the truncated solutions to the limit, then prove continuity of the data-to-solution map, the continuation criterion and convergence of the inviscid limit in `H^{s'}`. Most of what remains in Layer 6 waits on this.
- **The Beale–Kato–Majda criterion** (§6.4): the [logarithmic gradient estimate](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/LogGradientEstimate.html#TauCeti.exists_lpNorm_weakFDeriv_top_le_one_add_posLog) is in place; the criterion and its double-exponential bound need §6.3.
- **Global planar Euler theory** (§6.5): global `Hˢ` solutions for `s > 2` and their agreement with the Yudovich solution, both after §6.3.
- **Fujita–Kato regularity and smoothing** (§5.2, §5.3): continuity into `H^{1/2}`, the `L²(H^{3/2})` bound, and `u(t) ∈ Hˢ` for every `s` when `t > 0`.
- **Planar smoothing** (§4.3): smoothness on `(0, ∞) × ℝ²` for `u₀ ∈ L²_σ` with the decay bound; the enstrophy identity and decay for `H¹` data are already proved.
