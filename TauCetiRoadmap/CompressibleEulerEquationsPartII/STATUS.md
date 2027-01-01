<!--tauceti-status:v1 {"roadmap":"CompressibleEulerEquationsPartII","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"general Cᵏ construction of acoustical functions along null geodesics (§1.2); construction of angular coordinates ϑ by Lϑ = 0 from ϑ₀ (§1.3)","state":"partial"},{"id":"Layer 2","remaining":"comparison with horizons, D = interior Ď (§2.1); null generators of the characteristic boundary (§2.2)","state":"partial"},{"id":"Layer 3","remaining":"Riccati and transport equations (§3.1); compatibility of order m and traces (§3.2); developments, local existence, Goursat problem (§§3.3–3.5)","state":"partial"},{"id":"Layer 4","state":"done"}],"readme_sha":"7e9bf348f162d071419eff008257c758a206097d443786ee409be25661da4019","roadmap":"CompressibleEulerEquationsPartII","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: CompressibleEulerEquationsPartII

This file documents the status of the CompressibleEulerEquationsPartII roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 4 is done. Layers 1 and 2 are partial: acoustical functions exist on slabs, and they carry coordinates and describe the domain of dependence. The general null-geodesic construction, the construction of angular coordinates and the horizon theory of §§2.1–2.2 are missing. Layer 3 has begun with its inner equations and characteristic data sets, but nothing from developments onward exists yet.

### Named results

- **The inner equation on sound-null hypersurfaces** ([`IsSolution.innerExpression_characteristicHypersurface`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/Characteristic/Hypersurface.html#TauCeti.CompressibleEuler.EquationOfState.IsSolution.innerExpression_characteristicHypersurface)) — a classical solution satisfies `ℓ·ℰ = 0` on every hypersurface whose differential is future null for its metric. The expression [involves only tangential derivatives](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/Characteristic/InnerExpression.html#TauCeti.CompressibleEuler.EquationOfState.innerExpression_congr) and is [the solvability condition](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/Characteristic/InnerExpression.html#TauCeti.CompressibleEuler.EquationOfState.innerExpression_eq_zero_iff) for the transverse derivative. Both Euler systems are covered.
- **The acoustical metric in acoustical coordinates** ([`IsAngularCoordinate.acousticalForm_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/Acoustical/Function/Coordinates.html#TauCeti.CompressibleEuler.IsAngularCoordinate.acousticalForm_eq)) — `g = −μ(dt ⊗ du + du ⊗ dt) + κ² du ⊗ du + h_AB(dϑᴬ + Ξᴬdu) ⊗ (dϑᴮ + Ξᴮdu)`. Here `(t, u, ϑ)` are [local coordinates](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/Acoustical/Function/Coordinates.html#TauCeti.CompressibleEuler.exists_openPartialHomeomorph_acousticalCoordinates) with `L = ∂ₜ` and `T = ∂ᵤ − ΞᴬX_A`.
- **Existence and uniqueness of acoustical functions on a slab** ([`exists_isAcousticalFunction_slab`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/Acoustical/Function/Existence.html#TauCeti.CompressibleEuler.exists_isAcousticalFunction_slab)) — take a `C²` field and a datum with bounded derivatives and `|∇u₀| ≥ δ > 0`. Then a `C²` acoustical function exists for a short time, and it is [unique](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/Acoustical/Function/Basic.html#TauCeti.CompressibleEuler.IsAcousticalFunction.eqOn_slab) when `c` and `|v|` are bounded.
- **The eikonal description of the domain of dependence** ([`futureDomainOfDependence_eq_setOf_neg`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/DomainOfDependence/Basic.html#TauCeti.CompressibleEuler.futureDomainOfDependence_eq_setOf_neg)) — on a slab, the domain of dependence of `{u(t₀, ·) < 0}` is `{u < 0}`. Its [characteristic boundary](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/DomainOfDependence/Basic.html#TauCeti.CompressibleEuler.characteristicBoundary_setOf_neg) is the front `{u = 0}`.
- **The plane wave is a centered rarefaction family** ([`isCenteredRarefaction_planeRarefaction`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/CenteredRarefaction/Plane.html#TauCeti.CompressibleEuler.isCenteredRarefaction_planeRarefaction)) — for `P = kρ^γ`, `γ > 1`, the self-similar wave satisfies Luo–Yu's Definition 2.13 for every `N`, with `κ′ = t`.

### Notable definitions and infrastructure

- **Characteristic data sets** ([`IsCharacteristicData`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/Characteristic/Data.html#TauCeti.CompressibleEuler.EquationOfState.IsCharacteristicData)) package the README's five conditions, with compatibility of order 1, on an edge, a hypersurface and a wedge. The README's examples are proved, including that condition 5 cannot be dropped. Developments and the Goursat problem will be stated for them.
- **Acoustical functions as optical functions** ([`IsAcousticalFunction.isOpticalFunctionOn`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/Acoustical/Function/Optical.html#TauCeti.CompressibleEuler.IsAcousticalFunction.isOpticalFunctionOn)) connect the fluid-side definition to the [acoustical metric](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Lorentzian/Acoustical/Euclidean.html#TauCeti.Manifold.euclideanAcousticalMetric), a time-oriented Lorentzian metric. This makes level sets [null hypersurfaces](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/Acoustical/Function/Optical.html#TauCeti.CompressibleEuler.IsAcousticalFunction.isNullHypersurface_level) whose generators are null pregeodesics.
- **Centered rarefaction waves** ([`IsCenteredRarefaction`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/CenteredRarefaction/Basic.html#TauCeti.CompressibleEuler.IsCenteredRarefaction)), after Luo–Yu's Definition 2.13.

### Roadmap coverage

- **Layer 4** is done.
- **Layer 1** is partial.
  - §1.1 has the reflection and the acoustical metric as a time-oriented Lorentzian field. The causal-past comparison is proved in general form: [cutting a domain at the initial time cuts each causal past](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/CausalPast.html#TauCeti.CompressibleEuler.causalPast_inter_Ici_prod), though not for `D̂` by name.
  - §1.2 has the slab theorems, the frame identities and the generators as null pregeodesics. It lacks the general construction `u(Ψ(t, y)) = u₀(y)` along null geodesics with `Cᵏ` regularity.
  - §1.3 has the coordinates, the metric in them and both forms of the propagation equation for `κ`. It does not construct `ϑ` from `ϑ₀` by `Lϑ = 0`.
- **Layer 2** is partial.
  - §2.3 is done in the form the README asks for: `{u < 0}` is the domain of dependence, and `{u = 0}` is its boundary, a null hypersurface ruled by integral curves of `L`.
  - The tree index has no horizon comparison (§2.1) and no null generators of a general characteristic boundary (§2.2).
- **Layer 3** is partial.
  - §3.1 is done except for the Riccati equation for the `r`-component and the transport equations for higher transverse derivatives.
  - §3.2 lacks compatibility of order `m`, smooth compatibility and the statement on traces of developments.
  - §§3.3–3.5 are untouched.

## The frontier

- **Transport along the generators (§3.1)** — derive the Riccati equation for the `r`-component of `∂_φU` and the linear transport equations for higher transverse derivatives.
- **Higher compatibility (§3.2)** — define compatibility of order `m` through formal `m`-jets. The order-1 version and the [Cauchy jet](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/CauchyJet.html#TauCeti.CompressibleEuler.EquationOfState.eq_cauchyJet_iff) exist. Also prove that traces of slab developments on their characteristic boundary are characteristic data.
- **Developments of characteristic data (§3.3)** — the causal theory on wedge domains, uniqueness on lenses with a null face, and maximal developments.
- **Angular coordinates from initial data (§1.3)** — extend `ϑ₀` with `T(ϑ₀) = 0` by `Lϑ = 0`, and show that it satisfies the [angular-coordinate predicate](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompressibleEuler/Acoustical/Function/Coordinates.html#TauCeti.CompressibleEuler.IsAngularCoordinate) with `Ξ = 0` on `Σ_{t₀}`.
- **Horizons and null generators (§§2.1–2.2)** — prove `D = interior Ď` and rule the characteristic boundary by null geodesics from the edge. No relative horizons or push-up appear in the tree index, so this waits on LorentzianGeometry §7.7.
