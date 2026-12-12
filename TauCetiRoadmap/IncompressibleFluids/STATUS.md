<!--tauceti-status:v1 {"roadmap":"IncompressibleFluids","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"unboundedness of ℙ on L¹ and L^∞, and the decay Check of §1.3","state":"partial"},{"id":"Layer 2","remaining":"the div F term of Duhamel's formula for the linear Stokes system (§2.3)","state":"partial"},{"id":"Layer 3","remaining":"the three Checks of §3.3","state":"partial"},{"id":"Layer 4","remaining":"the planar vorticity equation and smoothing with its decay bound (§4.3)","state":"partial"},{"id":"Layer 5","remaining":"C([0,T]; H^{1/2}) ∩ L²(H^{3/2}) regularity (§5.2); smoothing for t \u003e 0 (§5.3); planar Hˢ persistence (§5.4)","state":"partial"},{"id":"Layer 6","remaining":"Hˢ local existence (§6.3); Beale–Kato–Majda (§6.4); Yudovich uniqueness and global planar Hˢ theory (§6.5); §6.2 gradient bound","state":"partial"}],"readme_sha":"aae80b2e5381dc5431692b72d4380d2551d2c064d4a77fbe5eb48d27fb6c8ae2","roadmap":"IncompressibleFluids","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: IncompressibleFluids

This file documents the status of the IncompressibleFluids roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Navier–Stokes theory of Layers 4 and 5 is now largely in place: Leray's existence theorem, Prodi–Serrin weak–strong uniqueness, the Kato and Fujita–Kato theorems, Leray's blow-up rate and eventual regularity are all proved. The linear Layers 1–3 lack only a few targets. Euler has uniqueness, conservation laws and Yudovich existence, but no `Hˢ` existence theory, and the Beale–Kato–Majda criterion has not begun.

### Named results

- **Leray's existence theorem** — in dimensions two and three, every `u₀ ∈ L²_σ` with a force in `L²(L²)` has a Leray–Hopf solution [for all time](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/LerayExistence.html#TauCeti.exists_forall_isLerayHopfSolution), built from Leray's mollified system and satisfying the strong energy inequality.
- **The Prodi–Serrin theorem** — for `d ≤ 4`, a weak solution in `L^q(L^r)` with `2/q + d/r = 1` [coincides with every Leray–Hopf solution](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/WeakStrongUniqueness.html#TauCeti.IsLerayHopfSolution.ae_eq_of_memLp) with the same data, with the [stability estimate](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/WeakStrongUniqueness.html#TauCeti.exists_ae_norm_sub_sq_le_mul_exp_of_memLp).
- **The Kato and Fujita–Kato theorems** — mild solutions for critical data, [`u₀ ∈ L^d`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/MildSolution/Kato.html#TauCeti.exists_isNavierStokesMildSolution) in every dimension and [`u₀ ∈ H^{1/2}`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/MildSolution/FujitaKato.html#TauCeti.exists_memLp_four_isNavierStokesMildSolutionAE) in three, exist locally and globally for small data, and are unique; the Fujita–Kato solution [agrees with every Leray–Hopf solution](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/MildSolution/LerayHopf.html#TauCeti.IsNavierStokesMildSolutionAE.ae_eq_of_isLerayHopfSolution) with the same datum.
- **Leray's blow-up rate and eventual regularity** — in three dimensions a strong solution that blows up at `T*` has `‖∇u(t)‖₂` [at least of order `(T* − t)^{−1/4}`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/BlowUpRate.html#TauCeti.exists_mul_rpow_le_sqrt_gradientForm), and a Leray–Hopf solution with the strong energy inequality is [strong after a finite time](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/EventualRegularity.html#TauCeti.exists_mem_Ioo_forall_isNavierStokesStrongSolution).
- **Yudovich's existence theorem** — every planar initial vorticity in `L¹ ∩ L^∞` has a [Yudovich solution](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/Yudovich/Existence.html#Orientation.exists_isYudovichSolution) of the Euler equations on any time interval; uniqueness is not yet proved.

### Notable definitions and infrastructure

- [`IsNavierStokesStrongSolution`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/StrongSolution.html#TauCeti.IsNavierStokesStrongSolution), weak solutions with `∇u ∈ L^∞(L²)` and `Δu ∈ L²(L²)`, links the three solution theories: Fujita–Kato solutions with `H¹` data are strong, planar weak solutions with `H¹` data are strong, and strong solutions fall under weak–strong uniqueness.
- [`IsNavierStokesHsSolution`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/NavierStokesHsSolution.html#TauCeti.IsNavierStokesHsSolution), for `ν ≥ 0`, carries the uniqueness, `L²` stability and inviscid-limit rate of §6.3, so the viscous and inviscid cases share one proof.
- The [Fourier-truncated Navier–Stokes equations](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/Truncated/Solution.html#TauCeti.IsTruncatedNavierStokesSolution) have [solutions with `Hˢ` bounds uniform in the cutoff and in `ν`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Incompressible/Truncated/Solution.html#TauCeti.exists_isTruncatedNavierStokesSolution), the approximation scheme for Kato's local existence in `Hˢ`.

### Roadmap coverage

- **Layers 1–3** are partial, each lacking one small piece: the unboundedness of `ℙ` on `L¹` and `L^∞` with its decay Check (§1.3), the `div F` term of Duhamel's formula for the linear Stokes system (§2.3), and the three Checks of §3.3.
- **Layer 4:** §4.1, §4.2 and §4.4 are done, the last for `d ≤ 4`. §4.3 has uniqueness, stability, the energy equality and strong solutions for `H¹` data, and lacks the vorticity equation and smoothing with its decay bound.
- **Layer 5:** §5.1 is done. §5.2 has both theorems, Lipschitz dependence, strong solutions for `H¹` data (global for small `‖u₀‖₂‖∇u₀‖₂`) and a continuation criterion for strong solutions. It lacks the `C([0, T]; H^{1/2}) ∩ L²(H^{3/2})` regularity; only boundedness in `H^{1/2}` is proved. §5.3 has agreement with Leray–Hopf solutions and the planar case, but not smoothing. §5.4 has Leray's bound and eventual regularity, but not planar persistence of `Hˢ` regularity.
- **Layer 6:** §6.1 is nearly done and §6.2 lacks `‖∇u‖_p ≤ C‖Ω‖_p` and the far field. §6.3 has uniqueness, `L²` stability and the inviscid rate, but no existence. §6.4 has not begun. §6.5 has the log-Lipschitz flow and Yudovich existence, but not uniqueness, the global `Hˢ` theory or agreement.

## The frontier

- **Kato's local existence in `Hˢ`** (§6.3): pass the truncated solutions to the limit, then prove continuity of the data-to-solution map, the continuation criterion and convergence of the inviscid limit in `H^{s'}`. §6.4 and the global planar theory of §6.5 wait on this.
- **Yudovich uniqueness** (§6.5): the stability estimate for Biot–Savart velocities under displaced flows and Osgood's lemma are in place. The uniqueness argument itself remains.
- **Fujita–Kato regularity and smoothing** (§5.2, §5.3): continuity into `H^{1/2}`, the `L²(H^{3/2})` bound, and `u(t) ∈ Hˢ` for every `s` when `t > 0`.
- **The planar vorticity theory** (§4.3, §5.4): the vorticity equation with its energy identity, smoothing with `‖∇u(t)‖₂² ≤ ‖u₀‖₂²/(2νt)`, and persistence of `Hˢ` regularity for all time.
- **The remaining linear targets** (§1.3, §2.3, §3.3): the unboundedness of `ℙ` on `L¹` and `L^∞`, the `div F` Duhamel term, and the §3.3 Checks.
