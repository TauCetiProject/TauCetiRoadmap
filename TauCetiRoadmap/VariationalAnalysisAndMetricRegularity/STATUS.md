<!--tauceti-status:v1 {"roadmap":"VariationalAnalysisAndMetricRegularity","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30","ts":"2026-12-09T14:54:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"subsequence extraction in second-countable spaces (1.2) and the nearest-point characterization for closed convex sets (1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"3.2 smooth and convex cases, 3.3 regular-equality and scaling targets, 3.4 chain and max rules, 3.5 Clarke's gradient formula","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"27708b67ca62c1e9941140591a1f4a71e891b53cc20cc3c2a5f4da3565b33bd4","roadmap":"VariationalAnalysisAndMetricRegularity","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30"}-->
# Status: VariationalAnalysisAndMetricRegularity

This file documents the status of the VariationalAnalysisAndMetricRegularity roadmap up until `03c4c88` (2026-12-09T14:54:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of the five layers have begun. Most of Painlevé–Kuratowski set convergence (Layer 1) is in place. Clarke's generalized gradient (Layer 3) now has its foundations and the core calculus of Fermat's rule, the sum rule and Lebourg's mean value theorem, but not the smooth and convex cases, the chain and max rules, or the gradient formula. Epi-convergence, metric regularity and limiting normals (Layers 2, 4 and 5) have not begun.

### Named results

- **Lebourg's mean value theorem** — for f Lipschitz on an open set containing the segment [x, y], some z in the open segment carries a generalized gradient ζ with f(y) − f(x) = ζ(y − x) ([`exists_mem_clarkeSubdiff_eq_sub`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Clarke/Calculus.html#TauCeti.exists_mem_clarkeSubdiff_eq_sub)). A [variant](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Clarke/Calculus.html#TauCeti.exists_mem_clarkeSubdiff_eq_sub_of_continuousOn) needs only continuity on the closed segment and Lipschitz behaviour near each point of the open one.
- **Clarke's sum rule** — for f and g Lipschitz near x, every generalized gradient of f + g is a sum of one for f and one for g ([`clarkeSubdiff_add_subset`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Clarke/Calculus.html#TauCeti.clarkeSubdiff_add_subset)). Only the inclusion is proved; equality for regular functions is not.
- **Fermat's rule** — at a local minimum, maximum or extremum, 0 is a generalized gradient ([`IsLocalExtr.zero_mem_clarkeSubdiff`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Clarke/Calculus.html#IsLocalExtr.zero_mem_clarkeSubdiff)).
- **Clarke's Proposition 10.5** — for f Lipschitz of rank K near x, the generalized gradient is nonempty, convex, weak-star compact and inside the ball of radius K, with the generalized directional derivative as its support function ([`clarkeSubdiff_spec`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Clarke/Basic.html#TauCeti.clarkeSubdiff_spec)). It builds on Proposition 10.2, that this derivative is finite, sublinear and Lipschitz in the direction ([`clarkeDirDeriv_spec`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Clarke/Basic.html#TauCeti.clarkeDirDeriv_spec)).
- **The distance-function criterion** — in a proper metric space, sets converge to a closed set in the Kuratowski sense exactly when their distance functions converge pointwise to its distance function ([`isKuratowskiLimit_iff_tendsto_infEDist`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/SetConvergence.html#TauCeti.isKuratowskiLimit_iff_tendsto_infEDist)).

### Notable definitions and infrastructure

- **Outer and inner limits** ([`outerLimit`](https://taucetiproject.org/docs/TauCeti/Topology/Sets/OuterInnerLimit.html#TauCeti.outerLimit), [`innerLimit`](https://taucetiproject.org/docs/TauCeti/Topology/Sets/OuterInnerLimit.html#TauCeti.innerLimit)) — they are defined through neighbourhoods along an arbitrary filter, so the same definitions can serve the epigraph and graph limits of Layers 2 and 5. In first-countable spaces they agree with Rockafellar–Wets' sequential definitions.
- **Clarke's directional derivative and gradient** ([`clarkeDirDeriv`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Clarke/Basic.html#TauCeti.clarkeDirDeriv), [`clarkeSubdiff`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Clarke/Basic.html#TauCeti.clarkeSubdiff)) — the derivative is an `EReal`-valued upper limit over nearby base points and small positive steps. Every calculus rule so far reduces to estimating this upper limit along sub-filters, and the remaining rules can reuse the same technique.
- **Hahn–Banach for sublinear functions** ([one vector](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Cone/Extension.html#TauCeti.exists_linearMap_le_sublinear_apply_eq), [splitting](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Cone/Extension.html#TauCeti.exists_linearMap_le_sublinear_add_eq)) — a linear minorant can be chosen to touch a sublinear function at a prescribed vector, and a minorant of a sum of two sublinear functions splits as a sum of minorants. Support-function comparisons, such as the sum rule and any future chain rule, rest on these.

### Roadmap coverage

**Layer 1 is partial.** 1.1 is done, including the prose target that a limit is closed and unique. 1.3 is done except the nearest-point characterization for closed convex sets. Its done part includes the distance-function criterion, the Pompeiu–Hausdorff criterion (assuming the sets eventually lie in a fixed compact set) and convexity of limits. The subsequence extraction of 1.2 is not in the material reviewed.

**Layer 3 is partial.** 3.1 is complete. The three headline targets of 3.3 (Fermat, sum, Lebourg) are proved. 3.3's prose targets, equality in the sum rule for regular functions and the scaling rule for c·f, are not. Sections 3.2, 3.4 and 3.5 have not started.

**Layers 2, 4 and 5 are untouched.**

## The frontier

- **Smooth and convex functions (3.2)** — a Fréchet derivative is a generalized gradient, and a strict derivative is the only one. The convex case identifies Clarke's gradient with the convex subdifferential and needs ConvexAnalysisAndDuality 3.1–3.2. Regularity and the equality case of the sum rule depend on this section.
- **Chain and max rules (3.4)** — the chain rule for a strictly differentiable inner map, with equality when its derivative is surjective, needs a Banach space and the open mapping theorem. The max rule for finitely many strictly differentiable functions needs 3.2.
- **Subsequence extraction and nearest points (1.2, 1.3)** — 1.2 is a diagonal argument over a countable basis, and 2.1 needs it for compactness. The nearest-point characterization needs uniqueness of nearest points in closed convex sets.
- **Epi-convergence (2.1–2.2)** — define it as Kuratowski convergence of epigraphs and identify it with Tau Ceti's sequential Γ-convergence. The monotone-sequence results should follow from the monotone set limits already proved.
- **Metric regularity (Layer 4)** — independent of the work so far, it can start in parallel from Tau Ceti's Ekeland principle and Mathlib's Graves theorem.
