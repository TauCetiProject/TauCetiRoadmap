<!--tauceti-status:v1 {"roadmap":"CerfTheory","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"existence of an excellent triad function (§1.1); relative triads with excellent functions open and dense (§1.2); cornered triads, stacking and cutting (§1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"d0b5394a9d00942341d933c0ad81432bbbf678bdf27dc09278699d43f47ed0cf","roadmap":"CerfTheory","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: CerfTheory

This file documents the status of the CerfTheory roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is under way. §1.1 for absolute triads is complete except for the existence of an excellent triad function. Relative and cornered triads (§1.2, §1.3) have not been started. None of the three main theorems has begun: Cerf's one-parameter theorem, the handle-move theorem and `π₀ Diff⁺(S³) = 0`. Layers 2 to 6 are untouched.

### Named results

- **Openness of the triad function space** — on a compact manifold whose boundary is V₀ ∪ V₁, the triad functions form an open set among the smooth functions equal to `0` on V₀ and `1` on V₁ ([`isOpen_setOf_isTriadFunction`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Triad/Openness.html#TauCeti.isOpen_setOf_isTriadFunction)).
- **Convexity of the triad function space** — when the boundary is V₀ ∪ V₁, a convex combination of two triad functions is again one. At the boundary this rests on a common inward vector on which such functions have positive derivative ([`convex_setOf_isTriadFunction`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Triad/Basic.html#TauCeti.convex_setOf_isTriadFunction), [`exists_forall_isLocalMin_mvfderiv_pos`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/CriticalPoints.html#TauCeti.exists_forall_isLocalMin_mvfderiv_pos)).
- **Joining triad functions by a path** — any two triad functions are joined by a jointly smooth path of triad functions that is flat for `t ≤ 0` and `t ≥ 1`, the path convention every later layer uses ([`IsTriadFunction.exists_path`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Triad/Basic.html#TauCeti.IsTriadFunction.exists_path)).
- **Critical values characterise triad functions** — a smooth function equal to `0` on V₀ and `1` on V₁ is a triad function exactly when all of its critical values lie strictly between `0` and `1` ([`isTriadFunction_iff_mapsTo_criticalPoints_Ioo`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Triad/Basic.html#TauCeti.isTriadFunction_iff_mapsTo_criticalPoints_Ioo)).
- **Finiteness of critical points** — on a compact manifold, an excellent `C¹` function with no critical point on the boundary has finitely many critical points. The critical set of a triad function is compact and lies in the interior ([`IsExcellent.finite_criticalPoints`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Triad/Basic.html#TauCeti.IsExcellent.finite_criticalPoints), [`isCompact_criticalPoints`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Triad/Basic.html#TauCeti.IsTriadFunction.isCompact_criticalPoints)).

### Notable definitions and infrastructure

- **Triad functions** ([`IsTriadFunction`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Triad/Basic.html#TauCeti.IsTriadFunction)) — smooth functions with values in `[0, 1]` that are `0` exactly on V₀ and `1` exactly on V₁, with no critical point on the boundary. Every path and every generic perturbation in the roadmap lives in this function space.
- **Excellent functions** ([`IsExcellent`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Triad/Basic.html#TauCeti.IsExcellent)) — Morse on the interior and injective on the critical set. These are the generic points of the one-parameter theorem and the source of ordered handle decompositions.
- **The vanishing locus of the differential in the weak Whitney topology** — for `C^n` maps with `n ≥ 1`, the set of pairs (map, point) where the differential vanishes is closed ([`isClosed_setOf_mfderiv_eq_zero`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/ContMDiffMap/Chart/Vanishing.html#TauCeti.isClosed_setOf_mfderiv_eq_zero)). This is the tool for openness arguments about critical points, and §1.2 will need it again.

### Roadmap coverage

Layer 1 is partial. §1.1 has the closed and compact critical set, openness, convexity, joining by paths and finiteness. It lacks only the existence of an excellent triad function. §1.2 (relative triads, frozen regions, excellent functions open and dense, uniform interior) and §1.3 (cornered triads, stacking, collar normalization, cutting) have not been started. Layers 2 to 6 are untouched: the tree index has no birth–death points on manifolds, generic paths, gradient-like fields on triads, handle moves, level-preserving diffeomorphisms or proof of Cerf's theorem under this roadmap. Tau Ceti has a model birth–death potential and Euclidean Morse–Smale theory elsewhere, and nothing in this roadmap uses them yet.

## The frontier

- **Existence of an excellent triad function** (§1.1) — take a Morse function on the triad from GeometricTopology §1.3.1's existence statement, then separate critical values by small bump perturbations near individual critical points. This closes §1.1.
- **Relative triads, with excellent functions open and dense** (§1.2) — define the space with a frozen region `U` and reference function `f₀`, then prove `isOpen_and_dense_excellent_rel`. Openness can reuse the critical-value argument and Tau Ceti's `isOpen_setOf_isMorseOn`. Density can use [`exists_isMorseOn_hasCompactSupport_sub_compl`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Generic/Relative.html#ContMDiffMap.exists_isMorseOn_hasCompactSupport_sub_compl) followed by bump perturbations. Every perturbation in Layers 2 and 3 depends on this.
- **Uniform interior for paths** (§1.2) — one compact set, away from the boundary and the frozen region, that contains every critical point of every function along a path. All later perturbations of paths are supported there.
- **Birth–death points** (§2.1) — define `IsBirthDeathPoint`, prove chart independence and the cubic normal form, and prove the reduced-function trichotomy. This is the entry point to Cerf's one-parameter theorem.
- **Cornered triads and stacking** (§1.3) — needs DifferentialGeometry §5.5b's face structures. Collar normalization and cutting need GeometricTopology §1.3.1's regular bands.
