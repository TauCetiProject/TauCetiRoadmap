<!--tauceti-status:v1 {"roadmap":"IncompressibleFluids","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac","ts":"2026-12-26T16:54:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the s = 1 Check of §3.3 (the product estimate as the Leibniz rule with Hölder's inequality)","state":"partial"},{"id":"Layer 4","remaining":"joint space–time smoothness on (0, ∞) × ℝ² in §4.3; smoothing into every H^σ with the decay bound is proved","state":"partial"},{"id":"Layer 5","remaining":"C([0,T]; H^{1/2}) ∩ L²(H^{3/2}) regularity of Fujita–Kato solutions (§5.2); smoothing for t \u003e 0 (§5.3)","state":"partial"},{"id":"Layer 6","remaining":"Hˢ continuation criterion (§6.3); Beale–Kato–Majda (§6.4); global planar Hˢ theory and agreement with Yudovich solutions (§6.5)","state":"partial"}],"readme_sha":"aae80b2e5381dc5431692b72d4380d2551d2c064d4a77fbe5eb48d27fb6c8ae2","roadmap":"IncompressibleFluids","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac"}-->
# Status: IncompressibleFluids

This file documents the status of the IncompressibleFluids roadmap up until `7e5df54` (2026-12-26T16:54:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The linear theory of Layers 1 and 2 is complete. For Navier–Stokes, most of Layers 4 and 5 is in place: Leray's existence theorem, Prodi–Serrin uniqueness, the Kato and Fujita–Kato theorems, Leray's blow-up rate, and the two-dimensional uniqueness, persistence and smoothing theory are all proved. For Euler, Yudovich's theorem and Kato's local well-posedness in `Hˢ` are proved, and Kato's solutions are now genuine Euler `Hˢ` solutions. Three pieces have not been proved: the `Hˢ` continuation criterion, the Beale–Kato–Majda criterion and the global planar `Hˢ` theory.

### Named results

- **Kato's local well-posedness in `Hˢ`.** For `s > d/2 + 1`, every real solenoidal datum has an [`Hˢ` solution](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/NavierStokesHsSolution/Existence.html#TauCeti.exists_isNavierStokesHsSolution) on a time interval that does not depend on `ν ≥ 0`, with the Riccati bound. At `ν = 0` it is an [Euler `Hˢ` solution](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/NavierStokesHsSolution/Euler.html#TauCeti.exists_isEulerHsSolution). The solution is unique and depends continuously on the data, and as `ν → 0` it [converges to the Euler solution](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/NavierStokesHsSolution/Existence.html#TauCeti.exists_tendstoUniformlyOn_inclusion_of_isNavierStokesHsSolution) in every `Hʳ` with `r < s` (TauCeti#56887).
- **Yudovich's theorem.** Every planar initial vorticity in `L¹ ∩ L^∞` has a Yudovich solution of the Euler equations [for all time](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/Yudovich/Existence.html#Orientation.exists_forall_isYudovichSolution), and that solution is [unique](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/Yudovich/Uniqueness.html#Orientation.IsYudovichSolution.ae_eq).
- **Leray's existence theorem.** In dimensions two and three, every `u₀ ∈ L²_σ` with a force in `L²(L²)` has a Leray–Hopf solution [for all time](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/LerayExistence.html#TauCeti.exists_forall_isLerayHopfSolution) that satisfies the strong energy inequality.
- **The Prodi–Serrin theorem.** For `d ≤ 4`, a weak solution in `L^q(L^r)` with `2/q + d/r = 1` [coincides with every Leray–Hopf solution](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/WeakStrongUniqueness.html#TauCeti.IsLerayHopfSolution.ae_eq_of_memLp) with the same data.
- **The Kato and Fujita–Kato theorems.** Mild solutions exist locally for critical data: for [`u₀ ∈ L^d`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/MildSolution/Kato.html#TauCeti.exists_isNavierStokesMildSolution) in every dimension, and for [`u₀ ∈ H^{1/2}`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/MildSolution/FujitaKato.html#TauCeti.exists_memLp_four_isNavierStokesMildSolutionAE) in dimension three. They exist globally for small data and are unique.

### Notable definitions and infrastructure

- [Strong solutions](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/StrongSolution.html#TauCeti.IsNavierStokesStrongSolution) link the three Navier–Stokes solution theories. Fujita–Kato solutions with `H¹` data are strong, and so are planar weak solutions from every positive time.
- The [`Hˢ` energy](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/BesselPotential/Energy/Basic.html#TauCeti.besselEnergy) of a real `L²` field is finite exactly on `Hˢ` and is lower semicontinuous. It carries the planar persistence and smoothing theorems.
- The [Fourier-truncated Navier–Stokes equations](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/Truncated/Solution.html#TauCeti.IsTruncatedNavierStokesSolution) have solutions with `Hˢ` bounds that are uniform in the cutoff and in `ν`, and these solutions converge to every small-data `Hˢ` solution. The scheme gives Kato's theorem, and it also gives the [`Hˢ` energy estimate along any `Hˢ` solution](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/NavierStokesHsSolution/EnergyEstimate.html#TauCeti.exists_norm_le_mul_exp_integral_of_isNavierStokesHsSolution).

### Roadmap coverage

- **Layers 1 and 2** are done.
- **Layer 3** is done except one Check of §3.3: no proof was found that at `s = 1` the product estimate is the Leibniz rule with Hölder's inequality.
- **Layer 4:** §4.1, §4.2 and §4.4 (for `d ≤ 4`) are done. §4.3 covers `L²` data: planar weak solutions [lie in every `H^σ`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/Planar/Smoothing.html#TauCeti.IsNavierStokesWeakSolution.besselEnergy_ne_top_of_finrank_eq_two) at positive times, with the decay bound. Smoothness jointly in time and space on `(0, ∞) × ℝ²` remains.
- **Layer 5:** §5.1 and §5.4 are done. §5.3 has agreement with Leray–Hopf solutions and, in the plane, the fact that weak solutions are mild. Two things are missing. §5.2 lacks the `C([0, T]; H^{1/2}) ∩ L²(H^{3/2})` regularity, since only boundedness in `H^{1/2}` is proved. §5.3 lacks smoothing for `t > 0`.
- **Layer 6:** §6.1 and §6.2 are done. §6.3 is done except the continuation criterion. §6.4 has only the logarithmic gradient estimate. §6.5 has all of Yudovich's theorem, but neither the global `Hˢ` theory nor the agreement with Yudovich solutions.

## The frontier

- **The `Hˢ` continuation criterion** (§6.3): show that the solution extends past `T'` when `∫₀^{T'}‖∇u‖_∞ < ∞`. Its inputs are in place: local existence with an explicit time, uniqueness, and the energy estimate along solutions.
- **The Beale–Kato–Majda criterion** (§6.4): show that blow-up forces `∫₀^{T*}‖Ω‖_∞ = ∞`, and prove the double-exponential bound. The [logarithmic gradient estimate](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/LogGradientEstimate.html#TauCeti.exists_lpNorm_weakFDeriv_top_le_one_add_posLog) is proved. The criterion needs the continuation criterion first.
- **Global planar Euler theory** (§6.5): global `Hˢ` solutions for `s > 2`, and their agreement with the Yudovich solution. This follows §6.4, using the conservation of `‖ω‖_∞`, which is already proved for Euler `Hˢ` solutions.
- **Fujita–Kato regularity and smoothing** (§5.2, §5.3): continuity into `H^{1/2}`, the `L²(H^{3/2})` bound, and `u(t) ∈ Hˢ` for every `s` when `t > 0`. Strong continuity of `e^{tΔ}ℙ div` on `W^{1,p}` is now available toward the first of these.
- **Remaining Checks** (§3.3, §4.3): the `s = 1` Leibniz case of the product estimate, and joint space–time smoothness of planar solutions.
