<!--tauceti-status:v1 {"roadmap":"CerfTheory","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"openness of the triad function space, existence of an excellent triad function, relative triads (§1.2) and cornered triads with stacking (§1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"4ecc03cc1973a0ac79f296a87dc5d3ea3ba3c71cfd613ba7c17617ea0427e196","roadmap":"CerfTheory","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: CerfTheory

This file documents the status of the CerfTheory roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work has started at the bottom of Layer 1, which now has the triad function and excellent function definitions and most of §1.1 for absolute triads. None of the three main theorems has been started: Cerf's one-parameter theorem, the handle-move theorem and `π₀ Diff⁺(S³) = 0`. Layers 2 to 6 are untouched.

### Named results

- **Convexity of the triad function space** — when the boundary is exactly V₀ ∪ V₁, a convex combination of two triad functions is again a triad function, so the triad functions form a convex set ([`convex_setOf_isTriadFunction`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Triad.html#TauCeti.convex_setOf_isTriadFunction)). At a boundary point the key input is a common inward vector on which every function with a local minimum and no critical point there has positive derivative ([`exists_forall_isLocalMin_mvfderiv_pos`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/CriticalPoints.html#TauCeti.exists_forall_isLocalMin_mvfderiv_pos)).
- **Joining triad functions by a path** — any two triad functions are joined by a jointly smooth path of triad functions that is flat for `t ≤ 0` and `t ≥ 1`, in the path convention every later layer uses ([`IsTriadFunction.exists_path`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Triad.html#TauCeti.IsTriadFunction.exists_path)).
- **Finiteness of critical points** — on a compact manifold, an excellent `C¹` function with no critical point on the boundary has only finitely many critical points ([`IsExcellent.finite_criticalPoints`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Triad.html#TauCeti.IsExcellent.finite_criticalPoints)). The critical set of a triad function is compact and lies in the interior ([`isCompact_criticalPoints`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Triad.html#TauCeti.IsTriadFunction.isCompact_criticalPoints)).

### Notable definitions and infrastructure

- **Triad functions** ([`IsTriadFunction`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Triad.html#TauCeti.IsTriadFunction)) — smooth functions with values in `[0, 1]`, equal to `0` exactly on V₀ and `1` exactly on V₁, with no critical point on the boundary. This is the function space on which every path and every generic perturbation in the roadmap lives.
- **Excellent functions** ([`IsExcellent`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Triad.html#TauCeti.IsExcellent)) — Morse on the interior and injective on the critical set. These are the "generic" points of the one-parameter theorem and the source of ordered handle decompositions. The interval `[a, b]` with its affine function is the first worked example ([`isExcellent_Icc`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Triad.html#TauCeti.isExcellent_Icc)).

### Roadmap coverage

Layer 1 is partial. §1.1 has the closed and compact critical set, convexity, joining by paths and finiteness. It still lacks openness of the triad function space and the existence of an excellent triad function. §1.2 (relative triads, frozen regions, excellent functions open and dense, uniform interior) and §1.3 (cornered triads, stacking, cutting, collar normalization) have not been started. Nothing under this roadmap has landed for Layers 2 to 6: birth–death points, generic paths and the one-parameter theorem, gradient-like fields and the handle-move theorem, level-preserving diffeomorphisms and twists of the three-ball, the function lemma and Cerf's theorem, and handles of index three and four.

## The frontier

- **Openness of the triad function space** (§1.1) — show that the triad functions are open among functions equal to `0` on V₀ and `1` on V₁, using the positivity of the inward derivative near V₀ and V₁. This finishes the analytic part of §1.1.
- **Existence of an excellent triad function** (§1.1) — take it from GeometricTopology §1.3.1's existence of Morse functions on triads, then separate critical values with bump perturbations.
- **Relative triads and excellent functions open and dense** (§1.2) — extend the definitions to a frozen region `U` with reference function `f₀`. Then prove density and openness of excellent functions inside that space, building on GaugeQuiltFieldTheory §3.1's absolute statement and Tau Ceti's Morse openness and continuation lemmas. Every perturbation in Layers 2 and 3 depends on this.
- **Birth–death points** (§2.1) — define `IsBirthDeathPoint`, prove chart independence and the cubic normal form, and prove the reduced-function trichotomy. This is the entry point to Cerf's one-parameter theorem.
- **Cornered triads and stacking** (§1.3) — cornered triads need DifferentialGeometry §5.5b's face structures. Collar normalization and cutting need GeometricTopology §1.3.1's regular bands.
