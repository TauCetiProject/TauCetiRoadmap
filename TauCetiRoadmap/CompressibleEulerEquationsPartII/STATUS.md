<!--tauceti-status:v1 {"roadmap":"CompressibleEulerEquationsPartII","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"causal-past comparison in D̂ (§1.1); general null-geodesic construction of acoustical functions with Cᵏ regularity (§1.2); acoustical coordinates (§1.3)","state":"partial"},{"id":"Layer 2","remaining":"comparison with horizons (§2.1); null generators of the characteristic boundary (§2.2); {u = 0} as a Cᵏ null hypersurface ruled by γ_y (§2.3)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"done"}],"readme_sha":"7e9bf348f162d071419eff008257c758a206097d443786ee409be25661da4019","roadmap":"CompressibleEulerEquationsPartII","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: CompressibleEulerEquationsPartII

This file documents the status of the CompressibleEulerEquationsPartII roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 4 is done: centered rarefaction waves are defined, §4.1's properties are proved, and the plane wave is one. Layers 1 and 2 are partial. On a slab, acoustical functions exist for a short time, are unique, and describe the domain of dependence. Acoustical coordinates and the horizon theory of §§2.1–2.2 are missing. Layer 3 has not begun.

### Named results

- **The plane wave is a centered rarefaction family** ([`isCenteredRarefaction_planeRarefaction`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/CenteredRarefaction/Plane.html#TauCeti.CompressibleEuler.isCenteredRarefaction_planeRarefaction)) — for `P = kρ^γ`, `γ > 1`, and a constant right state, the self-similar wave on its wedge satisfies all four conditions of Luo–Yu's Definition 2.13 for every `N`. Here `u′ = σ − x¹/t` and `κ′ = t`.
- **Existence of acoustical functions on a slab** ([`exists_isAcousticalFunction_slab`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/Acoustical/Function/Existence.html#TauCeti.CompressibleEuler.exists_isAcousticalFunction_slab)) — take a `C²` field with bounded first and second derivatives, and a `C²` datum `u₀` with bounded derivatives and `|∇u₀| ≥ δ > 0`. Then there is a `C²` acoustical function with these initial values on some slab `[t₀, t₀ + τ)`.
- **Uniqueness and comparison on a slab** ([`IsAcousticalFunction.eqOn_slab`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/Acoustical/Function/Basic.html#TauCeti.CompressibleEuler.IsAcousticalFunction.eqOn_slab)) — if `c` and `|v|` are bounded on compact time intervals, two `C²` acoustical functions with the same initial values agree. If one is below the other initially, it [stays below](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/Acoustical/Function/Basic.html#TauCeti.CompressibleEuler.IsAcousticalFunction.le_of_mem_slab).
- **The eikonal description of the domain of dependence** ([`futureDomainOfDependence_eq_setOf_neg`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/DomainOfDependence/Basic.html#TauCeti.CompressibleEuler.futureDomainOfDependence_eq_setOf_neg)) — for a `C²` acoustical function `u` on a slab, the domain of dependence of `{u(t₀, ·) < 0}` is `{u < 0}`. Its [characteristic boundary](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/DomainOfDependence/Basic.html#TauCeti.CompressibleEuler.characteristicBoundary_setOf_neg) is the front `{u = 0}`.
- **The propagation equation for κ** ([`IsAcousticalFunction.transport_kappa`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/Acoustical/Function/Basic.html#TauCeti.CompressibleEuler.IsAcousticalFunction.transport_kappa)) — along the generator `L = B − cT̂`, `Lκ = T̂·T(v) − T(c)`. A [Luo–Yu form](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/Acoustical/Function/Basic.html#TauCeti.CompressibleEuler.IsAcousticalFunction.transport_kappa_polytropic) for polytropic gases is proved for every `γ ≠ 1`.

### Notable definitions and infrastructure

- **Centered rarefaction waves** ([`IsCenteredRarefaction`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/CenteredRarefaction/Basic.html#TauCeti.CompressibleEuler.IsCenteredRarefaction)) are periodic in the angular variables. Conditions 1–3 form a separate [rarefaction foliation](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/CenteredRarefaction/Basic.html#TauCeti.CompressibleEuler.IsRarefactionFoliation), so the [normalisation](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/CenteredRarefaction/Symmetry.html#TauCeti.CompressibleEuler.IsRarefactionFoliation.exists_isCenteredRarefaction_reparam) `u ↦ ∫₀ᵘ a` can turn a foliation into a centered family.
- **Acoustical functions** ([`IsAcousticalFunction`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/Acoustical/Function/Basic.html#TauCeti.CompressibleEuler.IsAcousticalFunction)) are `C¹` functions with nonzero spatial gradient that satisfy `∂ₜu + v·∇u = c|∇u|`. They [never decrease along causal curves](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/DomainOfDependence/Basic.html#TauCeti.CompressibleEuler.IsCausalCurve.monotoneOn). This drives the domain-of-dependence statement and the ordering of fronts.
- **Reflection of the acoustical field** ([`exists_open_acoustical_extension`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/Reflection.html#TauCeti.CompressibleEuler.EquationOfState.exists_open_acoustical_extension)) extends the field of a `Cᵏ` state across `t₀` to an open set, using the order-`k` [time reflection](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Trace/Reflection/TimeSlice.html#TauCeti.HalfSpaceExtension.timeReflection). It is the `D̂` of §1.1.

### Roadmap coverage

Layer 4 is done: every milestone of §4.1 (ordering of fronts, invariances, normalisation, the constant-state check) and of §4.2 is proved. Layer 1 is partial:
- §1.1 lacks the comparison of causal pasts in `D` and `D̂`.
- §1.2 has its slab statements, but not the general construction `u(Ψ(t, y)) = u₀(y)` along null geodesics, with `Cᵏ` regularity and the `γ_y` as null generators.
- §1.3 has the propagation identity in both forms, but no acoustical coordinates.

Layer 2 is also partial. §2.3's domain-of-dependence statement is proved in the form the README specifies, and the characteristic boundary is identified as `{u = 0}`. That this front is a `Cᵏ` null hypersurface ruled by the `γ_y` is not shown. The tree has no horizons, no `futureDomainOfDependence_inter_eq_interior` (§2.1) and no null generators (§2.2). Layer 3 is untouched: no inner equations, characteristic data or Goursat problem turned up.

## The frontier

- **Acoustical coordinates (§1.3)** — extend `ϑ` by `Lϑ = 0` from data with `T(ϑ₀) = 0`, and prove that `(t, u, ϑ)` are coordinates in which the metric takes its Luo–Yu form. Acoustical functions on slabs now exist, so the setting is available.
- **Comparison with horizons (§2.1)** — prove `D = interior Ď` for regular `S`, and identify `frontier D` with the relative horizon. No relative horizons or push-up appear in the tree index, so this waits on LorentzianGeometry §7.7.
- **Null generators of the characteristic boundary (§2.2)** — show that every boundary point lies on a null geodesic from `{t₀} × frontier S`. This depends on §2.1.
- **Outgoing acoustical functions along null geodesics (§1.2)** — the general construction on `Ψ(Ω′)` with `Cᵏ` regularity, together with the identification of its null generators. Beyond the `C²` slab theorem, it needs the geodesic flow of SemiRiemannianFoundations §§3.2–3.3.
- **Causal pasts across the reflection (§1.1)** — show that past causal curves in `D̂` ending in `D` stay in `D` while `t ≥ t₀`. This needs the reflected acoustical metric as a time-oriented Lorentzian field.
