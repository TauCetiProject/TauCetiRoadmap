<!--tauceti-status:v1 {"roadmap":"CompressibleEulerEquationsPartII","to_sha":"a1cd4412025a85f6b77e5ab9b98e126f199a10c2","ts":"2026-12-14T21:30:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"causal-past comparison in D̂ (§1.1); existence and uniqueness of outgoing acoustical functions (§1.2); acoustical coordinates (§1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"centered null foliations (§4.1) and the proof that the plane wave is a family of centered rarefaction waves","state":"partial"}],"readme_sha":"7e9bf348f162d071419eff008257c758a206097d443786ee409be25661da4019","roadmap":"CompressibleEulerEquationsPartII","to_sha":"a1cd4412025a85f6b77e5ab9b98e126f199a10c2"}-->
# Status: CompressibleEulerEquationsPartII

This file documents the status of the CompressibleEulerEquationsPartII roadmap up until `a1cd441` (2026-12-14T21:30:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 4 are partial. In Layer 1 the acoustical field can now be reflected below the initial slice, and the propagation equation for `κ` is proved. Acoustical functions are still not constructed: there is no existence or uniqueness theorem and there are no acoustical coordinates. Layer 4 has its plane-symmetric centered rarefaction wave as a classical solution, but not the general notion of a centered rarefaction wave. Layers 2 and 3, on characteristic boundaries and characteristic data, have not begun.

### Named results

- **The plane-symmetric centered rarefaction wave** — for a polytropic gas with `γ > 1` and `0 < u* < λ_r + 2w_r`, the self-similar wave connected to a constant right state is [a classical solution on its wedge](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/PlaneRarefaction.html#TauCeti.CompressibleEuler.EquationOfState.isSolution_planeRarefaction) `(λ_r − u*)t ≤ ⟨ν, x⟩ ≤ λ_r t`. It is stated in any unit direction `ν` rather than only along `x¹`.
- **Reflection of the acoustical field** — the acoustical field of an admissible `Cᵏ` state on a relatively open part of the future half-space [extends across `t₀`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/Reflection.html#TauCeti.CompressibleEuler.EquationOfState.exists_open_acoustical_extension) to an open set of spacetime, the counterpart of §1.1's `D̂`.
- **The propagation equation for κ** ([`IsAcousticalFunction.transport_kappa`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/AcousticalFunction.html#TauCeti.CompressibleEuler.IsAcousticalFunction.transport_kappa)) — along the generator `L = B − cT̂` of an acoustical function, `Lκ = T̂·T(v) − T(c)`. Only pointwise `C²` regularity at an interior point is needed.
- **The polytropic propagation equation** ([`IsAcousticalFunction.transport_kappa_polytropic`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/AcousticalFunction.html#TauCeti.CompressibleEuler.IsAcousticalFunction.transport_kappa_polytropic)) — the Luo–Yu form of the same identity along a solution with `P = kρ^γ`. It is proved for every `γ ≠ 1` and goes through [the momentum equation in enthalpy form](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/Solution.html#TauCeti.CompressibleEuler.EquationOfState.IsSolution.inner_fderivWithin_velocity_polytropic).
- **Plane sound fronts** ([`isAcousticalFunction_const`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/AcousticalFunction.html#TauCeti.CompressibleEuler.isAcousticalFunction_const)) — for a constant state, linear functions of the right slope are acoustical functions. This is the constant-state check.

### Notable definitions and infrastructure

- **Acoustical functions** ([`IsAcousticalFunction`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/AcousticalFunction.html#TauCeti.CompressibleEuler.IsAcousticalFunction)) are the `C¹` functions with nonzero spatial gradient and `∂ₜu + v·∇u = c|∇u|`. Every later layer uses them.
- **Time reflection** ([`timeReflection`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Trace/Reflection/TimeSlice.html#TauCeti.HalfSpaceExtension.timeReflection)) is the order-`k` Vandermonde reflection across a time slice. It [preserves `Cⁿ` regularity](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Trace/Reflection/TimeSlice.html#ContDiffOn.timeReflection) for `n ≤ k`, and with [`Cⁿ` regularity of the acoustical form](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/ContDiff/Bilinear/Acoustical.html#ContDiffOn.acousticalForm) this is what lets the reflected field carry a `Cᵏ` acoustical metric below `t₀`.
- **The plane wave's explicit formulas** ([`planeRarefaction`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/PlaneRarefaction.html#TauCeti.CompressibleEuler.planeRarefaction)) express density, velocity `(ξ − c)ν` and constant entropy through the similarity variable `ξ = ⟨ν, x⟩/t`. They make the wave a concrete test case for §4.1.

### Roadmap coverage

Layer 1 is partial. §1.1 is done apart from the comparison of causal pasts in `D` and `D̂`: the reflection and the open extension of the acoustical field are in place, and positivity of the first component survives reflection on an open set with the same future part. In §1.2 only the definition and the constant-state example exist. §1.3 has the propagation identity in both forms but not acoustical coordinates or the metric written in them. Layers 2 and 3 are untouched; no search of the tree turned up characteristic boundaries, horizons or characteristic data for Euler solutions. Layer 4 is partial: §4.2's classical-solution statement and its checks are proved. Centered null foliations (§4.1) are not defined, so the statement that the plane wave is a family of centered rarefaction waves, with `u′ = λ_r − ⟨ν, x⟩/t` and `κ′ = t`, is still open.

## The frontier

- **Centered null foliations (§4.1)** — define a family of centered rarefaction waves (Luo–Yu 2025b, Definition 2.13), then show the plane wave is one, with `κ′ = t`. The plane wave itself is ready. The general invariance statements of §4.1 depend on §1.2's conventions.
- **Uniqueness on slabs (§1.2, `IsAcousticalFunction.eqOn_slab`)** — two `C²` acoustical functions on a slab with the same initial values agree. The argument follows integral curves of `L` and does not need the existence theorem.
- **Causal pasts across the reflection (§1.1)** — the last piece of §1.1: in `D̂`, past causal curves ending in `D` stay in `D` while `t ≥ t₀`. This needs the acoustical metric on `D̂` as a time-oriented Lorentzian metric.
- **Existence of outgoing acoustical functions (§1.2)** — the method of characteristics along null geodesics of the reflected metric. It depends on the geodesic flow from SemiRiemannianFoundations, and acoustical coordinates (§1.3) wait on it.
- **Eikonal description of the domain of dependence (§2.3)** — `{u < 0}` is the domain of dependence and `{u = 0}` its characteristic boundary. No domain of dependence for Euler solutions turns up in the tree index, so this waits on CompressibleEulerEquations §3.3.
