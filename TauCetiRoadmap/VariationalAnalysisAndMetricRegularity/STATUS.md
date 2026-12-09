<!--tauceti-status:v1 {"roadmap":"VariationalAnalysisAndMetricRegularity","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"subsequence extraction in second-countable spaces (1.2) and the nearest-point characterization for closed convex sets (1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"3.2-3.5: smooth and convex cases, Fermat's rule, sum rule, Lebourg's theorem, chain and max rules, Clarke's gradient formula","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"ae8a3a75573594eef766ba39eddf7603c763ee547fef6ed0fb703d4a2a7bed14","roadmap":"VariationalAnalysisAndMetricRegularity","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: VariationalAnalysisAndMetricRegularity

This file documents the status of the VariationalAnalysisAndMetricRegularity roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of the five layers have begun. Most of the basic theory of Painlevé–Kuratowski set convergence (Layer 1) is in place, and Clarke's generalized gradient (Layer 3) has its definitions and foundational properties but no calculus rules yet. Epi-convergence, metric regularity and limiting normals (Layers 2, 4 and 5) have not begun.

### Named results

- **Clarke's Proposition 10.2** — let f be Lipschitz of rank K near x. Then the generalized directional derivative f°(x; ·) is real-valued, bounded by K‖v‖, positively homogeneous, subadditive and K-Lipschitz. It also satisfies (−f)°(x; v) = f°(x; −v) and is upper semicontinuous jointly in the point and the direction ([`clarkeDirDeriv_spec`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Clarke/Basic.html#TauCeti.clarkeDirDeriv_spec)).
- **Clarke's Proposition 10.5** — for such f, the generalized gradient is nonempty, convex, weak-star compact and contained in the ball of radius K. Its support function is f°(x; ·) ([`clarkeSubdiff_spec`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Clarke/Basic.html#TauCeti.clarkeSubdiff_spec)).
- **Closedness of the generalized gradient's graph** — the graph is closed in the norm topology. Weak-star limits of generalized gradients at points converging to x are generalized gradients at x, and this holds for every function ([norm](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Clarke/Basic.html#TauCeti.isClosed_setOf_mem_clarkeSubdiff), [weak-star](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Clarke/Basic.html#TauCeti.isClosed_setOf_toStrongDual_mem_clarkeSubdiff)).
- **The distance-function criterion** — in a proper metric space, sets converge to a closed set in the Kuratowski sense exactly when the distance from every point to them converges to its distance to the limit ([`isKuratowskiLimit_iff_tendsto_infEDist`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/SetConvergence.html#TauCeti.isKuratowskiLimit_iff_tendsto_infEDist)).
- **The Pompeiu–Hausdorff criterion** — when the sets eventually lie in a fixed compact set, Kuratowski convergence to a closed set is convergence in Hausdorff distance ([`isKuratowskiLimit_iff_tendsto_hausdorffEDist`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/SetConvergence.html#TauCeti.isKuratowskiLimit_iff_tendsto_hausdorffEDist)). Without that hypothesis, Hausdorff convergence still gives a [Kuratowski limit](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/SetConvergence.html#TauCeti.isKuratowskiLimit_of_tendsto_hausdorffEDist).

### Notable definitions and infrastructure

- **Outer and inner limits** ([`outerLimit`](https://taucetiproject.org/docs/TauCeti/Topology/Sets/OuterInnerLimit.html#TauCeti.outerLimit), [`innerLimit`](https://taucetiproject.org/docs/TauCeti/Topology/Sets/OuterInnerLimit.html#TauCeti.innerLimit)) — these are defined through neighbourhoods along an arbitrary filter, so the same definitions will serve the epigraph and graph limits of Layers 2 and 5. Their sequential descriptions recover Rockafellar–Wets' definitions in first-countable spaces. The project's convergence predicate, `IsKuratowskiLimit`, plays the role the README gives to `TendstoPK`.
- **Clarke's directional derivative and gradient** ([`clarkeDirDeriv`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Clarke/Basic.html#TauCeti.clarkeDirDeriv), [`clarkeSubdiff`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Clarke/Basic.html#TauCeti.clarkeSubdiff)) — the derivative is an `EReal`-valued upper limit over the filter of nearby points and small positive steps. Lemmas showing that shearing and rescaling preserve that filter make the estimates of the calculus rules routine.
- **Hahn–Banach at one vector** ([`exists_linearMap_le_sublinear_apply_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Cone/Extension.html#TauCeti.exists_linearMap_le_sublinear_apply_eq)) — given a sublinear function, some linear minorant of it agrees with it at any prescribed vector. Support-function arguments, such as comparing gradients in the sum rule, depend on this.

### Roadmap coverage

**Layer 1 is partial.**
- 1.1 is done. This includes the prose target that a limit equals both the outer and inner limits, so it is closed and unique.
- 1.3 is done except the nearest-point characterization. The distance-function headline, the Pompeiu–Hausdorff statement and the convexity of inner limits and of limits are all proved. The Pompeiu–Hausdorff statement assumes the sets eventually lie in a compact set, which covers the README's bounded case in a proper space.
- The extraction of convergent subsequences (1.2) is not in the material reviewed here.
- The monotone-sequence example is proved.

**Layer 3 is partial.** 3.1 is complete, including the closed-graph prose target. Sections 3.2–3.5 have not started: smooth and convex functions, Fermat, sum and Lebourg, chain and max rules, and the gradient formula.

**Layers 2, 4 and 5 are untouched.**

## The frontier

- **Fermat's rule, the sum rule and Lebourg's theorem (3.3)** — all three now follow from 3.1. Fermat restricts the filter of quotients, and the sum rule compares support functions of weak-star compact convex sets. Lebourg's theorem applies Fermat's rule to a function of one variable.
- **Smooth and convex functions in Clarke's theory (3.2)** — show that a Fréchet derivative is a generalized gradient, and that a strict derivative is the only one. The convex case also needs the directional derivative and max formula of ConvexAnalysisAndDuality 3.1–3.2.
- **Subsequence extraction and nearest points (1.2, 1.3)** — 1.2 is a diagonal argument over a countable basis. Epi-convergence needs it for compactness in 2.1. The nearest-point characterization needs uniqueness of nearest points in closed convex sets.
- **Epi-convergence (2.1–2.2)** — define it as Kuratowski convergence of epigraphs and identify it with Tau Ceti's sequential Γ-convergence. The monotone-sequence results of 2.2 should follow from the monotone set limits already proved.
- **Metric regularity (Layer 4)** — this layer does not depend on the work so far. It needs Tau Ceti's Ekeland principle and Mathlib's Graves theorem, so it can start in parallel.
