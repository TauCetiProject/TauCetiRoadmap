<!--tauceti-status:v1 {"roadmap":"IncompressibleFluids","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189","ts":"2026-12-28T18:21:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the s = 1 Check of §3.3 (the product estimate as the Leibniz rule with Hölder's inequality)","state":"partial"},{"id":"Layer 4","remaining":"§4.5 Reynolds numbers and their invariance under changes of units; joint space–time smoothness on (0, ∞) × ℝ² in §4.3","state":"partial"},{"id":"Layer 5","remaining":"C([0,T]; H^{1/2}) ∩ L²(H^{3/2}) regularity of Fujita–Kato solutions (§5.2); smoothing for t \u003e 0 (§5.3)","state":"partial"},{"id":"Layer 6","remaining":"Hˢ continuation criterion (§6.3); Beale–Kato–Majda (§6.4); global planar Hˢ theory and agreement with Yudovich solutions (§6.5)","state":"partial"}],"readme_sha":"e447de960d2dbfb11041772507779150942083c1af630a88bf1d47421777c73b","roadmap":"IncompressibleFluids","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189"}-->
# Status: IncompressibleFluids

This file documents the status of the IncompressibleFluids roadmap up until `1473730` (2026-12-28T18:21:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The linear theory of Layers 1 and 2 is complete. For Navier–Stokes, most of Layers 3 to 5 is in place, including Leray's existence theorem, Prodi–Serrin uniqueness, the Kato and Fujita–Kato theorems and the two-dimensional theory. For Euler, Yudovich's theorem and Kato's local well-posedness in `Hˢ` are proved. Four pieces have not begun: the `Hˢ` continuation criterion, the Beale–Kato–Majda criterion, the global planar `Hˢ` theory, and §4.5 on Reynolds numbers. Smaller gaps remain in Layers 3 to 5.

### Named results

- **Kato's local well-posedness in `Hˢ`.** For `s > d/2 + 1`, every real solenoidal datum has an [`Hˢ` solution](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/NavierStokesHsSolution/Existence.html#TauCeti.exists_isNavierStokesHsSolution) on a time interval that does not depend on `ν ≥ 0`. At `ν = 0` it is an [Euler `Hˢ` solution](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/NavierStokesHsSolution/Euler.html#TauCeti.exists_isEulerHsSolution). It is unique, depends continuously on the data and, as `ν → 0`, [converges to the Euler solution](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/NavierStokesHsSolution/Existence.html#TauCeti.exists_tendstoUniformlyOn_inclusion_of_isNavierStokesHsSolution) in every `Hʳ` with `r < s`.
- **Yudovich's theorem.** Every planar initial vorticity in `L¹ ∩ L^∞` has a Yudovich solution of the Euler equations [for all time](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/Yudovich/Existence.html#Orientation.exists_forall_isYudovichSolution), and that solution is [unique](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/Yudovich/Uniqueness.html#Orientation.IsYudovichSolution.ae_eq).
- **Leray's existence theorem.** In dimensions two and three, every `u₀ ∈ L²_σ` with a force in `L²(L²)` has a Leray–Hopf solution [for all time](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/LerayExistence.html#TauCeti.exists_forall_isLerayHopfSolution) that satisfies the strong energy inequality.
- **The Prodi–Serrin theorem.** For `d ≤ 4`, a weak solution in `L^q(L^r)` with `2/q + d/r = 1` [coincides with every Leray–Hopf solution](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/WeakStrongUniqueness.html#TauCeti.IsLerayHopfSolution.ae_eq_of_memLp) with the same data.
- **The Kato and Fujita–Kato theorems.** Mild solutions exist locally for critical data: for [`u₀ ∈ L^d`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/MildSolution/Kato.html#TauCeti.exists_isNavierStokesMildSolution) in every dimension, and for [`u₀ ∈ H^{1/2}`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/MildSolution/FujitaKato.html#TauCeti.exists_memLp_four_isNavierStokesMildSolutionAE) in dimension three. Both exist globally for small data and are unique.

### Notable definitions and infrastructure

- [Strong solutions](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/StrongSolution.html#TauCeti.IsNavierStokesStrongSolution) link the three Navier–Stokes solution theories: Fujita–Kato solutions with `H¹` data are strong, as are planar weak solutions at positive times.
- The [Fourier-truncated Navier–Stokes equations](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/Truncated/Solution.html#TauCeti.IsTruncatedNavierStokesSolution) have solutions with `Hˢ` bounds that are uniform in the cutoff and in `ν`. It gives Kato's theorem and the [`Hˢ` energy estimate along any `Hˢ` solution](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/NavierStokesHsSolution/EnergyEstimate.html#TauCeti.exists_norm_le_mul_exp_integral_of_isNavierStokesHsSolution), which is the main input to the continuation criterion.
- The convective term `B(u, v) = ℙ(u·∇)v` on `H¹_σ` obeys [`‖B(u, v)‖ ≤ ‖u‖₄‖v‖₄`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/Convective/Form.html#TauCeti.SolenoidalW1p.norm_convectiveFormL_apply_apply_le) and its time-integrated form. These give the explicit quadratic bounds of §3.2 and the time integrability of the nonlinearity along weak solutions.

### Roadmap coverage

- **Layers 1 and 2** are done.
- **Layer 3** is done except the Check of §3.3 that at `s = 1` the product estimate is the Leibniz rule with Hölder's inequality.
- **Layer 4:** §4.1, §4.2 and §4.4 (for `d ≤ 4`) are done. §4.3 covers `L²` data: planar weak solutions [lie in every `H^σ`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/Planar/Smoothing.html#TauCeti.IsNavierStokesWeakSolution.besselEnergy_ne_top_of_finrank_eq_two) at positive times, with the decay bound. Smoothness jointly in time and space on `(0, ∞) × ℝ²` remains. §4.5 on Reynolds numbers has not begun: the tree has no Reynolds number and no change-of-units invariance.
- **Layer 5:** §5.1 and §5.4 are done. In §5.2, Fujita–Kato solutions are only shown to be bounded in `H^{1/2}`. Their continuity into `H^{1/2}` and their `L²(H^{3/2})` bound remain. §5.3 has agreement with Leray–Hopf solutions and, in the plane, the fact that weak solutions are mild, but not smoothing for `t > 0`.
- **Layer 6:** §6.1 and §6.2 are done. §6.3 is done except the continuation criterion. §6.4 has only the logarithmic gradient estimate. §6.5 has Yudovich's theorem but not the global `Hˢ` theory or its agreement with Yudovich solutions.

## The frontier

- **The `Hˢ` continuation criterion** (§6.3): show that the solution extends past `T'` when `∫₀^{T'}‖∇u‖_∞ < ∞`. Its inputs are in place: local existence with explicit time, uniqueness, and the energy estimate.
- **The Beale–Kato–Majda criterion** (§6.4): show that blow-up forces `∫₀^{T*}‖Ω‖_∞ = ∞`, and prove the double-exponential bound. The [logarithmic gradient estimate](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/LogGradientEstimate.html#TauCeti.exists_lpNorm_weakFDeriv_top_le_one_add_posLog) is proved, but the criterion needs the continuation criterion first.
- **Global planar Euler theory** (§6.5): prove global `Hˢ` solutions for `s > 2` and their agreement with the Yudovich solution. This follows §6.4 and uses the conservation of `‖ω‖_∞`, already proved for Euler `Hˢ` solutions.
- **Reynolds numbers** (§4.5): define `Re = UL/ν` and `Re_Γ = Γ/ν`, prove that classical solutions transform correctly under changes of units of length and time, and check the Lamb–Oseen values. It needs only the Conventions and §4.3.
- **Fujita–Kato regularity and smoothing** (§5.2, §5.3): continuity into `H^{1/2}`, the `L²(H^{3/2})` bound, and `u(t) ∈ Hˢ` for every `s` when `t > 0`.
