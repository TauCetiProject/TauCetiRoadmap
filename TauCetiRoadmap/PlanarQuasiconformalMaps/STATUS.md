<!--tauceti-status:v1 {"roadmap":"PlanarQuasiconformalMaps","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"modulus monotonicity and subadditivity, parallel/serial rules, conformal invariance, rectangle and annulus moduli, quadrilaterals, ring domains and Grötzsch","state":"partial"},{"id":"Layer 2","remaining":"needs IsQuasiconformalOn from TeichmullerGeometry, absent from the tree","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"1b082b94d7c35babdef6efb9a0426e613e86dc0aa6eb6706600337c057a33d5f","roadmap":"PlanarQuasiconformalMaps","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: PlanarQuasiconformalMaps

This file documents the status of the PlanarQuasiconformalMaps roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 has begun. The conformal modulus of a path family is defined over a general line integral along paths, and the length–area bound and the behaviour on degenerate paths are proved. The rest of the modulus calculus, the model computations, ring domains and every later layer (regularity, the sphere, pullbacks, the linearized equation, gluing, boundary values) have not begun.

### Named results

- **The length–area bound** — if every path of a family has its image in a set `E` and length at least `L > 0`, the family has modulus at most `area(E)/L²`. This is the roadmap's basic upper estimate for moduli ([`pathModulus_le_volume_div_sq`](https://taucetiproject.org/docs/TauCeti/Analysis/Quasiconformal/Modulus/Basic.html#TauCeti.pathModulus_le_volume_div_sq)).
- **Non-rectifiable paths are invisible to the modulus** — removing the paths of infinite length does not change the modulus of a family ([`pathModulus_setOf_arcLength_ne_top`](https://taucetiproject.org/docs/TauCeti/Analysis/Quasiconformal/Modulus/Basic.html#TauCeti.pathModulus_setOf_arcLength_ne_top)).
- **Degenerate paths force infinite modulus** — a family containing a path of length zero, such as a constant path, admits no admissible density and so has modulus `∞` ([`pathModulus_eq_top_of_arcLength_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/Quasiconformal/Modulus/Basic.html#TauCeti.pathModulus_eq_top_of_arcLength_eq_zero)).

### Notable definitions and infrastructure

- **The arc-length measure of a path** — the Stieltjes measure of the length function of a path on `[0, 1]`, finite and of total mass the length. It is what turns `∫_γ ρ ds` into an ordinary Lebesgue integral ([`arcLengthMeasure`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/CurveIntegral/ArcLength.html#TauCeti.arcLengthMeasure)).
- **The line integral of a density** — `∫_γ ρ ds` for `ρ : E → [0, ∞]`, set to `∞` on a path of infinite length so that such a path imposes no admissibility condition. It already has monotonicity, additivity and scaling in the density, and depends only on the trace ([`lineIntegral`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/CurveIntegral/ArcLength.html#TauCeti.lineIntegral)).
- **The modulus of a path family** — the infimum of `∫ ρ² dA` over admissible Borel densities, for families of paths on `[0, 1]` in `ℂ` ([`pathModulus`](https://taucetiproject.org/docs/TauCeti/Analysis/Quasiconformal/Modulus/Basic.html#TauCeti.pathModulus)). Lower bounds for it are characterized by [`le_pathModulus_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Quasiconformal/Modulus/Basic.html#TauCeti.le_pathModulus_iff).

### Roadmap coverage

Layer 1 is partial. Of §1.1, the definitions, the length–area bound, the irrelevance of non-rectifiable paths and the infinite modulus of a family with a constant path are proved. The tree index has no declarations for the rest of §1.1: `M(∅) = 0`, monotonicity, countable subadditivity, minorization, the parallel and serial rules, and conformal invariance. Nothing from §1.2 (the rectangle and annulus moduli, quadrilaterals, reciprocity) or §1.3 (ring domains, Grötzsch's inequality, the extremal rings) appears in the index. Layers 2 to 7 are untouched. The index has nothing under the roadmap's `Planar`, `Sphere` or `VectorField` homes, and no Stoilow factorization, removability or Beurling–Ahlfors results.

## The frontier

- **The modulus as an outer measure on path families** — `M(∅) = 0`, monotonicity under inclusion and countable subadditivity, together with minorization. All of these follow directly from `pathModulus_le` and the line-integral calculus already in place.
- **Parallel and serial rules** — the additivity of moduli for families carried by disjoint Borel sets, and the superadditivity of extremal length for families in series. Grötzsch's inequality in §1.3 is the serial rule applied to ring domains, so it waits on this.
- **Conformal invariance of the modulus** — `M(h ∘ Γ) = M(Γ)` for conformal `h`, and for `z ↦ h(z̄)`. This needs the change of arc length under a holomorphic map and the change-of-variables formula for `∫ ρ² dA`.
- **The rectangle and annulus moduli** — `b/a` for the paths joining the vertical sides of `(0, a) × (0, b)`, and `2π / log(R/r)` for the paths joining the boundary circles of an annulus (the README's `pathModulus_joiningPaths_annulus`). The family `joiningPaths` itself is not yet defined.
- **The starting definition for Layers 2 to 7** — the README takes the definition of a quasiconformal map by the Beltrami equation (`IsQuasiconformalOn`, `SolvesBeltramiOn`) from TeichmullerGeometry. The tree index holds no such declarations, so the analytic layers are blocked until that supplier lands.
