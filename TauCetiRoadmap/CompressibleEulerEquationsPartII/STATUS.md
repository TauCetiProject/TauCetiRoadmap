<!--tauceti-status:v1 {"roadmap":"CompressibleEulerEquationsPartII","to_sha":"938c60721c6ee6634b29adb1984d9e623ac4fb29","ts":"2026-12-06T22:09:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"reflection below t₀ (§1.1), existence/uniqueness of outgoing acoustical functions (§1.2), acoustical coordinates (§1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"7e9bf348f162d071419eff008257c758a206097d443786ee409be25661da4019","roadmap":"CompressibleEulerEquationsPartII","to_sha":"938c60721c6ee6634b29adb1984d9e623ac4fb29"}-->
# Status: CompressibleEulerEquationsPartII

This file documents the status of the CompressibleEulerEquationsPartII roadmap up until `938c607` (2026-12-06T22:09:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work so far is all in Layer 1. Acoustical functions are defined, and the propagation equation for `κ` is proved in general and for polytropic gases. Acoustical functions are not yet constructed: there is no extension below the initial slice, no existence or uniqueness theorem, and no acoustical coordinates. Layers 2–4 (characteristic boundaries, characteristic data, rarefaction waves) have not begun.

### Named results

- **The propagation equation for κ** ([`IsAcousticalFunction.transport_kappa`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/AcousticalFunction.html#TauCeti.CompressibleEuler.IsAcousticalFunction.transport_kappa)) — for an acoustical function `u`, the derivative of `κ = 1/|∇u|` along the generator `L = B − cT̂` is `T̂·T(v) − T(c)`. Any sound-cone field works, and only pointwise `C²` regularity of `u` at an interior point is required.
- **The polytropic propagation equation** ([`IsAcousticalFunction.transport_kappa_polytropic`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/AcousticalFunction.html#TauCeti.CompressibleEuler.IsAcousticalFunction.transport_kappa_polytropic)) — along a classical solution with `P = kρ^γ`, the general identity becomes the Luo–Yu form, in which the derivative of `κ` is expressed through `Tc` and the derivative of the velocity along `L`. It is proved for every `γ ≠ 1` rather than only `γ > 1`, and does not assume irrotationality.
- **The momentum equation in enthalpy form** ([`IsSolution.inner_fderivWithin_velocity_polytropic`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/Solution.html#TauCeti.CompressibleEuler.EquationOfState.IsSolution.inner_fderivWithin_velocity_polytropic)) — for a polytropic gas, `Bv = −∇h` with enthalpy `h = c²/(γ − 1)`. This is the bridge between the two forms of the `κ` equation.
- **Plane sound fronts** ([`isAcousticalFunction_const`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/AcousticalFunction.html#TauCeti.CompressibleEuler.isAcousticalFunction_const)) — for a constant state `(c₀, v₀)` and a unit vector `e`, `u = (⟨v₀, e⟩ + c₀)(t − t₀) − ⟨e, x⟩` is an acoustical function. This is the roadmap's constant-state Check.

### Notable definitions and infrastructure

- **Acoustical functions** ([`IsAcousticalFunction`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/AcousticalFunction.html#TauCeti.CompressibleEuler.IsAcousticalFunction)) are `C¹` functions with nonzero spatial gradient satisfying `∂ₜu + v·∇u = c|∇u|`, so their differential is future null. The rest of the roadmap is phrased in terms of them: domains of dependence `{u < 0}`, characteristic boundaries `{u = 0}`, and centered foliations. The fact that [L is tangent to the level sets](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/AcousticalFunction.html#TauCeti.CompressibleEuler.IsAcousticalFunction.fderivWithin_apply_generator_eq_zero) is the first piece of the frame.
- **Slice-gradient calculus** on `ℝ × E`: derivatives of the spatial gradient field and of [its norm](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Gradient/Prod.html#TauCeti.hasFDerivAt_norm_gradient_slice_right). These are what make it possible to differentiate `κ` and `T̂`.

### Roadmap coverage

Layer 1 is partial. Within §1.3, the propagation identity and its polytropic form are done, but the acoustical coordinates `(t, u, ϑ)` and the metric in those coordinates are not. Nothing from §1.1 (the reflected field below the initial slice) or from §1.2 (existence, uniqueness and the slab statements for outgoing acoustical functions) has landed, apart from the definition and the constant-state example. Layers 2, 3 and 4 are untouched.

## The frontier

- **Eikonal description of the domain of dependence (§2.3)** — the roadmap states this for any `C²` acoustical function on a slab with bounded `c` and `|v|`: the domain of dependence is `{u < 0}` and its characteristic boundary is `{u = 0}`. This needs only the definition that has landed, together with domains of dependence from CompressibleEulerEquations §3.3. It is not blocked by the existence theorem.
- **Uniqueness on slabs (`IsAcousticalFunction.eqOn_slab`, §1.2)** — two `C²` acoustical functions on a slab with the same initial values agree. The argument runs the integral curves of `L` back to the initial slice, so it also avoids the existence theorem.
- **The reflected acoustical field (§1.1)** — Vandermonde reflection of a `C^k` solution below `t₀`, together with the open neighbourhood `D̂`. This is self-contained real analysis, and Layer 2's comparison with horizons depends on it.
- **Existence of outgoing acoustical functions (§1.2, `exists_isAcousticalFunction_slab`)** — the method of characteristics along null geodesics. It depends on the geodesic flow from SemiRiemannianFoundations §§3.2–3.3 and on §1.1.
- **Acoustical coordinates (§1.3)** — `(t, u, ϑ)` with `L = ∂ₜ` and the null-frame form of the metric. This waits on the existence theorem.
