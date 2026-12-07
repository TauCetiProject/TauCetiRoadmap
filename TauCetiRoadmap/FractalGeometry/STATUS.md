<!--tauceti-status:v1 {"roadmap":"FractalGeometry","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.5 self-similar measures: existence via the coding map, uniqueness, and mass one on the attractor","state":"partial"},{"id":"Layer 2","remaining":"log formula and counting-scheme invariance, harmonic set of 2.3, upper union equality, Hölder and Lipschitz images, closures","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"5f45ce009bf0a720c04250464745a803be0abdcccac73709b120ccab0b027cf3","roadmap":"FractalGeometry","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: FractalGeometry

This file documents the status of the FractalGeometry roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The set-theoretic theory of iterated function systems is in place: attractors exist and are unique, the Hutchinson operator converges to them, and the coding map is constructed. Self-similar measures are missing. Box-counting dimensions are defined and compared with the Hausdorff dimension, but most of their calculus is still missing. Lower bounds from measures, self-similar dimension theory, and the named sets and products have not begun.

### Named results

- **Hutchinson's theorem (attractors)** — a finite nonempty family of contractions of a nonempty complete metric space has exactly one attractor, and the iterates of the union-of-images operator converge to it from every nonempty compact set ([`IFS.existsUnique_isAttractor`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/IteratedFunctionSystem/Hutchinson.html#TauCeti.IFS.existsUnique_isAttractor), [`IFS.tendsto_hutchinson_iterate`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/IteratedFunctionSystem/Hutchinson.html#TauCeti.IFS.tendsto_hutchinson_iterate)).
- **The collage estimate** — a nonempty compact set lies within `d_H(A, S A) / (1 − r)` of the attractor, where `r` is the largest ratio. This gives a computable error bound ([`IFS.IsAttractor.hausdorffDist_le_hausdorffDist_hutchinson_div`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/IteratedFunctionSystem/Hutchinson.html#TauCeti.IFS.IsAttractor.hausdorffDist_le_hausdorffDist_hutchinson_div)).
- **The coding map** — there is exactly one continuous map from index sequences to the space satisfying `π ω = F (ω 0) (π (σ ω))`, and its range is the attractor ([`IFS.existsUnique_isCodingMap`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/IteratedFunctionSystem/CodingMap.html#TauCeti.IFS.existsUnique_isCodingMap), [`IFS.IsCodingMap.range_eq`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/IteratedFunctionSystem/CodingMap.html#TauCeti.IFS.IsCodingMap.range_eq)).
- **Injectivity of the coding map** — the coding map is injective exactly when the first-level images of the attractor are pairwise disjoint and each map is injective on the attractor ([`IFS.IsCodingMap.injective_iff`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/IteratedFunctionSystem/CodingMap.html#TauCeti.IFS.IsCodingMap.injective_iff)).
- **Hausdorff dimension against box-counting dimension** — in every extended metric space the Hausdorff dimension of a set is at most its lower box-counting dimension ([`dimH_le_lowerBoxDim`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/BoxCountingDimension.html#TauCeti.dimH_le_lowerBoxDim)).

### Notable definitions and infrastructure

- **Iterated function systems with prescribed ratios** ([`IFS`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/IteratedFunctionSystem/Basic.html#TauCeti.IFS)) treat the ratio as data rather than as the Lipschitz constant, as the roadmap requires for the equation `Σ rᵢ^s = 1` of Layer 4.
- **Upper and lower box-counting dimensions** ([`upperBoxDim`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/BoxCountingDimension.html#TauCeti.upperBoxDim), [`lowerBoxDim`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/BoxCountingDimension.html#TauCeti.lowerBoxDim)) are defined directly from covering numbers. Each comes with an iff characterisation, so an upper bound reduces to a covering-number estimate, as the Layer 4 bound `upperBoxDim K ≤ s` will need.
- **A coding map from an attractor alone** ([`IFS.IsAttractor.exists_isCodingMap`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/IteratedFunctionSystem/CodingMap.html#TauCeti.IFS.IsAttractor.exists_isCodingMap)) needs no completeness, because it restricts the system to its compact attractor. This is what the README's "uniqueness without completeness" for self-similar measures depends on.

### Roadmap coverage

Layer 1 is partial. Sections 1.1–1.4 are done, and uniqueness is proved among nonempty bounded invariant sets, slightly more than the closed bounded sets the README asks for. Section 1.5, self-similar measures (existence, uniqueness and mass one on the attractor), is untouched. Layer 2 is partial. The definitions, the comparison of 2.2, monotonicity, the lower-union inequality and the values on finite and non-totally-bounded sets are proved. The logarithmic formula, the invariance under other counting schemes, the harmonic-sequence example of 2.3, and the upper-union equality, Hölder and Lipschitz images and closures of 2.4 are not. Layers 3, 4 and 5 are untouched.

## The frontier

- **Self-similar measures (1.5)** — existence as the image of the product measure under the coding map, uniqueness among all Borel probability measures, and mass one on the attractor. The coding map and its limit formula, which the planned route uses, are now in place.
- **Box-counting calculus (2.1, 2.4)** — `upperBoxDim (A ∪ B) = max`, the Hölder image bound `upperBoxDim (f '' A) ≤ upperBoxDim A / r`, closure invariance, the logarithmic limit formula and independence from the counting scheme.
- **Upper bounds without separation (4.2)** — `upperBoxDim K ≤ s` and `μH[s] K ≤ (diam K)^s` for an attractor. This needs only Layer 1, Layer 2 and the similarity dimension of 4.1, so it is reachable before any of Layer 3.
- **The mass distribution principle (3.1)** — the ball form `μ E ≤ C · μH[s] E`, which every lower bound in Layers 4 and 5 uses. It does not depend on Layers 1 or 2.
- **The harmonic-sequence example (2.3)** — the set `{0} ∪ {1/n}` has box-counting dimension `1/2`, which shows that the inequality of 2.2 can be strict and that box-counting dimension is not countably stable.
