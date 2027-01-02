<!--tauceti-status:v1 {"roadmap":"PlanarQuasiconformalMaps","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189","ts":"2026-12-28T18:21:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"modulus monotonicity and subadditivity, parallel/serial rules, conformal invariance, the annulus modulus, quadrilaterals, ring domains and Grötzsch","state":"partial"},{"id":"Layer 2","remaining":"needs IsQuasiconformalOn from TeichmullerGeometry, absent from the tree","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"ea743d3da2e285d62641e88c594009c0fce06a4b4e69f91122b9b81bfaae4e9d","roadmap":"PlanarQuasiconformalMaps","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189"}-->
# Status: PlanarQuasiconformalMaps

This file documents the status of the PlanarQuasiconformalMaps roadmap up until `1473730` (2026-12-28T18:21:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is partial. The conformal modulus of a path family is defined, and the length–area bound and the modulus of a rectangle are proved. The rest of the modulus calculus, the annulus, quadrilaterals and ring domains are still open. Layers 2 to 7 have not begun: they wait on a definition of quasiconformal maps that the tree does not yet hold.

### Named results

- **The modulus of a rectangle** — the paths joining the vertical sides of `(0, a) × (0, b)` through it have modulus `b/a`, and those joining the horizontal sides have modulus `a/b`. This is the first of the roadmap's two model computations ([`pathModulus_joiningPaths_rectangle_vertical`](https://taucetiproject.org/docs/TauCeti/Analysis/Quasiconformal/Modulus/Rectangle.html#TauCeti.pathModulus_joiningPaths_rectangle_vertical), [`pathModulus_joiningPaths_rectangle_horizontal`](https://taucetiproject.org/docs/TauCeti/Analysis/Quasiconformal/Modulus/Rectangle.html#TauCeti.pathModulus_joiningPaths_rectangle_horizontal)).
- **The length–area bound** — if every path of a family lies in `E` and has length at least `L > 0`, the modulus is at most `area(E)/L²` ([`pathModulus_le_volume_div_sq`](https://taucetiproject.org/docs/TauCeti/Analysis/Quasiconformal/Modulus/Basic.html#TauCeti.pathModulus_le_volume_div_sq)). For joining families it reads: end sets at distance at least `L` give modulus at most `area(closure D)/L²` ([`pathModulus_joiningPaths_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Quasiconformal/Modulus/Basic.html#TauCeti.pathModulus_joiningPaths_le)).
- **The Cauchy–Schwarz inequality for line integrals** — `(∫_γ ρ ds)² ≤ length(γ) · ∫_γ ρ² ds`. It supplies the lower bound in modulus computations ([`sq_lineIntegral_le_mul_lineIntegral_sq`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/CurveIntegral/ArcLength.html#TauCeti.sq_lineIntegral_le_mul_lineIntegral_sq)).
- **Non-rectifiable paths are invisible to the modulus** — removing the paths of infinite length does not change the modulus ([`pathModulus_setOf_arcLength_ne_top`](https://taucetiproject.org/docs/TauCeti/Analysis/Quasiconformal/Modulus/Basic.html#TauCeti.pathModulus_setOf_arcLength_ne_top)). A family containing a path of length zero has modulus `∞` ([`pathModulus_eq_top_of_arcLength_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/Quasiconformal/Modulus/Basic.html#TauCeti.pathModulus_eq_top_of_arcLength_eq_zero)).

### Notable definitions and infrastructure

- **The line integral of a density** — `∫_γ ρ ds` against the [arc-length measure](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/CurveIntegral/ArcLength.html#TauCeti.arcLengthMeasure) of a path on `[0, 1]`, set to `∞` on paths of infinite length so that they impose no admissibility condition. Along straight segments it reduces to an ordinary integral in the arc-length parameter ([`lineIntegral`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/CurveIntegral/ArcLength.html#TauCeti.lineIntegral)).
- **The modulus of a path family** — the infimum of `∫ ρ² dA` over admissible Borel densities ([`pathModulus`](https://taucetiproject.org/docs/TauCeti/Analysis/Quasiconformal/Modulus/Basic.html#TauCeti.pathModulus)), with lower bounds characterized by [`le_pathModulus_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Quasiconformal/Modulus/Basic.html#TauCeti.le_pathModulus_iff).
- **Joining families** — the paths joining `α` to `β` through `D` ([`joiningPaths`](https://taucetiproject.org/docs/TauCeti/Analysis/Quasiconformal/Modulus/Basic.html#TauCeti.joiningPaths)). These families are monotone in all three sets and carried to image families by maps continuous on `closure D`. All of §1.2 and §1.3 is phrased in terms of them.

### Roadmap coverage

Layer 1 is partial. From §1.1, the definitions, the length–area bound, the irrelevance of non-rectifiable paths and the infinite modulus of a family with a constant path are proved. The tree index holds no declarations for `M(∅) = 0`, monotonicity or countable subadditivity of `pathModulus`, minorization, the parallel and serial rules, or conformal invariance. From §1.2, the rectangle is done. The annulus (`pathModulus_joiningPaths_annulus` is absent), quadrilaterals and reciprocity are not. Nothing from §1.3 is present. Layers 2 to 7 are untouched: the index has nothing under the `Planar`, `Sphere` or `VectorField` homes, and no `IsQuasiconformalOn` or `SolvesBeltramiOn`.

## The frontier

- **The modulus as an outer measure on path families** — `M(∅) = 0`, monotonicity under inclusion, countable subadditivity and minorization. None is stated yet, though each should follow from `pathModulus_le` and the existing line-integral calculus.
- **The annulus modulus** — `2π / log(R/r)` for the paths joining the boundary circles of `r < |z| < R`, and `log(R/r)/(2π)` for the closed paths winding once. The rectangle supplies the pattern. The extremal density is `1/(|z| log(R/r))`, and the lower bound needs the Cauchy–Schwarz argument along radial segments, integrated in polar coordinates.
- **Parallel and serial rules** — additivity of moduli for families carried by disjoint Borel sets, and superadditivity of extremal length in series. Grötzsch's inequality in §1.3 is the serial rule applied to ring domains, so it waits on these.
- **Conformal invariance and quadrilaterals** — `M(h ∘ Γ) = M(Γ)` for conformal `h` and for `z ↦ h(z̄)`. Combined with the rectangle, this gives `M(Q) = a/b` for a quadrilateral through its canonical conformal map.
- **The starting definition for Layers 2 to 7** — the README takes `IsQuasiconformalOn` and `SolvesBeltramiOn` from TeichmullerGeometry. Neither is in the tree index, so the analytic layers stay blocked until that supplier lands.
