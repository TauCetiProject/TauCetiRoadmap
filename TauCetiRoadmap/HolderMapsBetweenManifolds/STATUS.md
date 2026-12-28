<!--tauceti-status:v1 {"roadmap":"HolderMapsBetweenManifolds","to_sha":"a95df791fb4503b05fe4d06415952ec2dc2634cf","ts":"2026-12-25T13:38:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"global composition bound and continuity of composition (1.1 items 2-3), quantitative inverse bound (1.3 item 2)","state":"partial"},{"id":"Layer 2","remaining":"comparisons of 2.2 with HeegaardFloer 2.3 and PseudodifferentialOperators 5.4","state":"partial"},{"id":"Layer 3","remaining":"uniform estimates in exponential charts (3.4) and the non-smooth HolderDiff element Check","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"non-surjectivity of C^{k+1} -\u003e C^{k,1} (5.1 item 2), pullback (5.3), smoothing operators (5.4)","state":"partial"}],"readme_sha":"25e3bc0b53235f6569c1f0f1a07b061b352456b5debfbd6e794f80fe63fa4b83","roadmap":"HolderMapsBetweenManifolds","to_sha":"a95df791fb4503b05fe4d06415952ec2dc2634cf"}-->
# Status: HolderMapsBetweenManifolds

This file documents the status of the HolderMapsBetweenManifolds roadmap up until `a95df79` (2026-12-25T13:38:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2 is done apart from §2.2's comparisons with other roadmaps' spaces: the `C^{k,α}` class on manifolds with corners, its chart independence, composition, tangent maps and the atlas-independent Banach spaces. Layer 3 is done apart from the exponential-chart estimates. Layer 5 now has its inclusions, compactness, the real-index scale and the Riemannian description. Partial: the global Euclidean composition and inverse estimates, plus Layer 5's pullback and smoothing. Layer 4's topologies have not begun.

### Named results

- **Composition of `C^{k,α}` maps**: for `k ≥ 1` and `α ≤ 1`, the composite of two `C^{k,α}` maps between manifolds is `C^{k,α}` ([`ContMDiffHolder.comp`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/ContMDiff/Holder/Comp/PositiveOrder.html#TauCeti.ContMDiffHolder.comp)). At order zero the exponents multiply, and this is sharp.
- **Hölder regularity of the inverse**: the inverse of a `C^k` diffeomorphism that is `C^{k,α}` is again `C^{k,α}`, with boundary and corners allowed ([`Diffeomorph.contMDiffHolder_symm`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Diffeomorph/Holder.html#Diffeomorph.contMDiffHolder_symm)). As a result, the group `Diff^{k,α}(M)` is cut out by one condition ([`mem_holderDiff_iff_contMDiffHolder`](https://taucetiproject.org/docs/TauCeti/Geometry/Diffeomorphism/Holder.html#TauCeti.mem_holderDiff_iff_contMDiffHolder)).
- **The tangent map theorem**: for `1 ≤ k` and `α ≤ 1`, the tangent map of a `C^{k,α}` map is `C^{k-1,α}` in the tangent bundle charts ([`ContMDiffHolder.contMDiffHolder_tangentMap`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/ContMDiff/Holder/TangentMap.html#TauCeti.ContMDiffHolder.contMDiffHolder_tangentMap)).
- **Compactness of the Hölder inclusions**: on a compact manifold with finite-dimensional values, `C^{k,α}(M, F) → C^{k',β}(M, F)` is a compact operator whenever `k' ≤ k` and `k' + β < k + α` ([`isCompactOperator_inclusionOrderL`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/ContMDiffMap/Chart/Holder/Compact.html#TauCeti.CompactChartAtlas.CkHolderSpace.isCompactOperator_inclusionOrderL)). The `ℓ²` example shows that finite-dimensional values are needed.
- **The Riemannian description of `C^{0,α}`**: on a compact `C¹` manifold with a continuous Riemannian metric, the atlas space `C^{0,α}(M, F)` and the Hölder space of the Riemannian distance have the same elements and equivalent norms ([`holderSpaceEquiv`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/ContMDiffMap/Chart/Holder/Riemannian.html#TauCeti.CompactChartAtlas.CkHolderSpace.holderSpaceEquiv)).

### Notable definitions and infrastructure

- **The `C^{k,α}` class** ([`ContMDiffHolderAt`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/ContMDiff/Holder.html#TauCeti.ContMDiffHolderAt)) tests a Hölder bound on relative balls in the preferred extended charts, so it sees boundary and corner points. It can also be tested in any pair of `C^{k+1}` charts ([`contMDiffHolderAt_iff_of_mem_maximalAtlas`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/ContMDiff/Holder/MaximalAtlas.html#TauCeti.contMDiffHolderAt_iff_of_mem_maximalAtlas)).
- **The Banach space `C^{k,α}(M, F)`** of a compact chart atlas is complete ([`instCompleteSpace`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/ContMDiffMap/Chart/Holder/Basic.html#TauCeti.CompactChartAtlas.CkHolderSpace.instCompleteSpace)). Two atlases give it equivalent norms ([`atlasEquiv`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/ContMDiffMap/Chart/Holder/Atlas.html#TauCeti.CompactChartAtlas.CkHolderSpace.atlasEquiv)). This is the carrier for Layer 5 and for §4.1 item 3.
- **The real-index scale** [`CrHolderSpace`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/ContMDiffMap/Chart/Holder/RealIndex.html#TauCeti.CompactChartAtlas.CrHolderSpace) defines `C^r(M, F)` for real `r ≥ 0` as `C^{⌊r⌋, r−⌊r⌋}`, and at integer `r` it is `C^r` itself. This is the scale in which statements with `C^β(M)` test functions can be written.

### Roadmap coverage

- **Layer 1 is partial.** Done: the local chain rule of §1.1, §1.2 in its compact-manifold form, and §1.3 item 1. Missing: the global composition bound and continuity of composition (§1.1 items 2–3), and the quantitative inverse bound (§1.3 item 2).
- **Layer 2 is partial, but only because of §2.2's comparisons.** §§2.1, 2.3, 2.4 and 2.5 are done. The comparisons of §2.2 with the spaces of HeegaardFloer §2.3 and PseudodifferentialOperators §5.4 are not in the tree.
- **Layer 3 is done except for §3.4.** The exponential-chart estimates are missing, and so is the Check for a non-smooth element of `Diff^{1,α}`.
- **Layer 4 is untouched.**
- **Layer 5 is partial.** §5.1 is done except that nobody has shown `C^{k+1} → C^{k,1}` is not onto. §5.2 is done. Pullback (§5.3) and smoothing (§5.4) are missing, although §5.4's smoothing-rate and `ℓ²` Checks have landed.

## The frontier

- **Strictness of `C^{k+1} ⊂ C^{k,1}` (§5.1 item 2)**: the inclusion is already continuous. What remains is the cusp function `ℓ(z − z₀)^k |ℓ(z − z₀)| v` in one chart, which is not in `C^{k+1}`. The circle example `x|x|` is the one-dimensional model.
- **Composition estimates and the quantitative inverse bound (§1.1 items 2–3, §1.3 item 2)**: these are the de la Llave–Obaya bound and continuity theorems on convex sets, and the inverse bound. They are the analytic core of §4.1 items 4–5, §4.4 and §5.3.
- **Pullback (§5.3)**: show that `u ↦ u ∘ f` is a continuous linear map between atlas spaces. This waits on §1.1 item 2 for its operator-norm bound.
- **Layer 4**: the `C^{k,α}` topology on maps. Its comparison with the norm topology (§4.1 item 3) has the atlas-independent Banach space to compare against. The group topology of §4.4 waits on the composition and inverse estimates.
- **Smoothing (§5.4) and exponential charts (§3.4)**: smoothing needs the operators `S_ε`. For §3.4, the README depends on SmoothBundlesConnections B6.0's uniform normal radius.
