<!--tauceti-status:v1 {"roadmap":"IncompressibleFluids","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052","ts":"2026-12-28T05:27:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the s = 1 Check of §3.3 (the product estimate as the Leibniz rule with Hölder's inequality)","state":"partial"},{"id":"Layer 4","remaining":"§4.5 Reynolds numbers and their invariance under changes of units; joint space–time smoothness on (0, ∞) × ℝ² in §4.3","state":"partial"},{"id":"Layer 5","remaining":"C([0,T]; H^{1/2}) ∩ L²(H^{3/2}) regularity of Fujita–Kato solutions (§5.2); smoothing for t \u003e 0 (§5.3)","state":"partial"},{"id":"Layer 6","remaining":"Hˢ continuation criterion (§6.3); Beale–Kato–Majda (§6.4); global planar Hˢ theory and agreement with Yudovich solutions (§6.5)","state":"partial"}],"readme_sha":"1bb1ea2b58073f0f9be4e727c29aecb67dcd7c2d3146ce59ea4ed32b9f5ff467","roadmap":"IncompressibleFluids","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052"}-->
# Status: IncompressibleFluids

This file documents the status of the IncompressibleFluids roadmap up until `889d196` (2026-12-28T05:27:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The linear theory of Layers 1 and 2 is complete. For Navier–Stokes, most of Layers 4 and 5 is in place: Leray's existence theorem, Prodi–Serrin uniqueness, the Kato and Fujita–Kato theorems, Leray's blow-up rate, and the two-dimensional uniqueness, persistence and smoothing theory are all proved. For Euler, Yudovich's theorem and Kato's local well-posedness in `Hˢ` are proved. Four pieces have not been proved: the `Hˢ` continuation criterion, the Beale–Kato–Majda criterion, the global planar `Hˢ` theory, and the new §4.5 on Reynolds numbers.

### Named results

- **Kato's local well-posedness in `Hˢ`.** For `s > d/2 + 1`, every real solenoidal datum has an [`Hˢ` solution](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/NavierStokesHsSolution/Existence.html#TauCeti.exists_isNavierStokesHsSolution) on a time interval that does not depend on `ν ≥ 0`. At `ν = 0` it is an [Euler `Hˢ` solution](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/NavierStokesHsSolution/Euler.html#TauCeti.exists_isEulerHsSolution). The solution is unique and depends continuously on the data, and as `ν → 0` it [converges to the Euler solution](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/NavierStokesHsSolution/Existence.html#TauCeti.exists_tendstoUniformlyOn_inclusion_of_isNavierStokesHsSolution) in every `Hʳ` with `r < s`.
- **Yudovich's theorem.** Every planar initial vorticity in `L¹ ∩ L^∞` has a Yudovich solution of the Euler equations [for all time](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/Yudovich/Existence.html#Orientation.exists_forall_isYudovichSolution), and that solution is [unique](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/Yudovich/Uniqueness.html#Orientation.IsYudovichSolution.ae_eq).
- **Leray's existence theorem.** In dimensions two and three, every `u₀ ∈ L²_σ` with a force in `L²(L²)` has a Leray–Hopf solution [for all time](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/LerayExistence.html#TauCeti.exists_forall_isLerayHopfSolution) that satisfies the strong energy inequality.
- **The Prodi–Serrin theorem.** For `d ≤ 4`, a weak solution in `L^q(L^r)` with `2/q + d/r = 1` [coincides with every Leray–Hopf solution](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/WeakStrongUniqueness.html#TauCeti.IsLerayHopfSolution.ae_eq_of_memLp) with the same data.
- **The Kato and Fujita–Kato theorems.** Mild solutions exist locally for critical data: for [`u₀ ∈ L^d`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/MildSolution/Kato.html#TauCeti.exists_isNavierStokesMildSolution) in every dimension, and for [`u₀ ∈ H^{1/2}`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/MildSolution/FujitaKato.html#TauCeti.exists_memLp_four_isNavierStokesMildSolutionAE) in dimension three. Both exist globally for small data and are unique.

### Notable definitions and infrastructure

- [Strong solutions](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/StrongSolution.html#TauCeti.IsNavierStokesStrongSolution) link the three Navier–Stokes solution theories. Fujita–Kato solutions with `H¹` data are strong, and so are planar weak solutions from every positive time.
- The [Fourier-truncated Navier–Stokes equations](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/Truncated/Solution.html#TauCeti.IsTruncatedNavierStokesSolution) have solutions with `Hˢ` bounds that are uniform in the cutoff and in `ν`. This scheme gives Kato's theorem, and it also gives the [`Hˢ` energy estimate along any `Hˢ` solution](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/NavierStokesHsSolution/EnergyEstimate.html#TauCeti.exists_norm_le_mul_exp_integral_of_isNavierStokesHsSolution), which is the main input to the continuation criterion.

### Roadmap coverage

- **Layers 1 and 2** are done.
- **Layer 3** is done except one Check of §3.3: no proof was found that at `s = 1` the product estimate is the Leibniz rule with Hölder's inequality.
- **Layer 4:** §4.1, §4.2 and §4.4 (for `d ≤ 4`) are done. §4.3 covers `L²` data: planar weak solutions [lie in every `H^σ`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/Planar/Smoothing.html#TauCeti.IsNavierStokesWeakSolution.besselEnergy_ne_top_of_finrank_eq_two) at positive times, with the decay bound. Smoothness jointly in time and space on `(0, ∞) × ℝ²` remains. The new §4.5 on Reynolds numbers has not begun: no Reynolds number and no invariance of classical solutions under changes of units is in the tree.
- **Layer 5:** §5.1 and §5.4 are done. §5.3 has agreement with Leray–Hopf solutions and, in the plane, the fact that weak solutions are mild. Two things are missing. §5.2 lacks the `C([0, T]; H^{1/2}) ∩ L²(H^{3/2})` regularity, since only boundedness in `H^{1/2}` is proved. §5.3 lacks smoothing for `t > 0`.
- **Layer 6:** §6.1 and §6.2 are done. §6.3 is done except the continuation criterion. §6.4 has only the logarithmic gradient estimate. §6.5 has all of Yudovich's theorem, but neither the global `Hˢ` theory nor the agreement with Yudovich solutions.

## The frontier

- **The `Hˢ` continuation criterion** (§6.3): show that the solution extends past `T'` when `∫₀^{T'}‖∇u‖_∞ < ∞`. Its inputs are in place: local existence with an explicit time, uniqueness, and the energy estimate along solutions.
- **The Beale–Kato–Majda criterion** (§6.4): show that blow-up forces `∫₀^{T*}‖Ω‖_∞ = ∞`, and prove the double-exponential bound. The [logarithmic gradient estimate](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/LogGradientEstimate.html#TauCeti.exists_lpNorm_weakFDeriv_top_le_one_add_posLog) is proved. The criterion needs the continuation criterion first.
- **Global planar Euler theory** (§6.5): prove global `Hˢ` solutions for `s > 2` and their agreement with the Yudovich solution. This comes after §6.4 and uses the conservation of `‖ω‖_∞`, which is already proved for Euler `Hˢ` solutions.
- **Reynolds numbers** (§4.5): define `Re = UL/ν` and `Re_Γ = Γ/ν`, prove that classical solutions transform correctly under changes of units of length and time, and check the Lamb–Oseen values. This is self-contained and uses only the Conventions and §4.3.
- **Fujita–Kato regularity and smoothing** (§5.2, §5.3): continuity into `H^{1/2}`, the `L²(H^{3/2})` bound, and `u(t) ∈ Hˢ` for every `s` when `t > 0`.
