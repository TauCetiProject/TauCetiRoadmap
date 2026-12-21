<!--tauceti-status:v1 {"roadmap":"HolderMapsBetweenManifolds","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"global composition bound and continuity of composition (1.1 items 2-3), quantitative inverse bound (1.3 item 2)","state":"partial"},{"id":"Layer 2","remaining":"tangent map (2.4); comparisons of 2.2 with HeegaardFloer and PseudodifferentialOperators","state":"partial"},{"id":"Layer 3","remaining":"uniform estimates in exponential charts (3.4) and the non-smooth HolderDiff element Check","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"compact inclusion for finite-dim values, real-index scale, converse of 5.2, pullback (5.3), smoothing (5.4)","state":"partial"}],"readme_sha":"25e3bc0b53235f6569c1f0f1a07b061b352456b5debfbd6e794f80fe63fa4b83","roadmap":"HolderMapsBetweenManifolds","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: HolderMapsBetweenManifolds

This file documents the status of the HolderMapsBetweenManifolds roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** On manifolds with corners, the following are in place: the `C^{k,α}` class with its composition theorem, Hölder diffeomorphisms with both inverse function theorems, and the group `Diff^{k,α}(M)`. On a compact manifold the finite-atlas Hölder space is also in place, as a Banach space that does not depend on the atlas, together with its inclusions and convergence in lower exponents. Partial: the tangent map, the global Euclidean composition and inverse estimates, the exponential-chart estimates, and most of Layer 5. Layer 4's topologies have not begun.

### Named results

- **Composition of `C^{k,α}` maps**: for `k ≥ 1` and `α ≤ 1`, the composite of two `C^{k,α}` maps between manifolds is `C^{k,α}` ([`ContMDiffHolder.comp`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/ContMDiff/Holder/Comp/PositiveOrder.html#TauCeti.ContMDiffHolder.comp)). At order zero the exponents multiply, and this is sharp.
- **Hölder regularity of the inverse**: for `1 ≤ k` and `α ≤ 1`, the inverse of a `C^k` diffeomorphism that is `C^{k,α}` is again `C^{k,α}`, with boundary and corners allowed ([`Diffeomorph.contMDiffHolder_symm`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Diffeomorph/Holder.html#Diffeomorph.contMDiffHolder_symm)).
- **The local inverse function theorem in `C^{k,α}`**: a map that is `C^{k,α}` near an interior point where its differential is invertible is a local `C^{k,α}` diffeomorphism there ([`exists_partialDiffeomorph_contMDiffHolderOn_symm`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/LocalDiffeomorph/Holder.html#TauCeti.exists_partialDiffeomorph_contMDiffHolderOn_symm)). The global version for bijections of boundaryless manifolds is also proved.
- **The group `Diff^{k,α}(M)`**: the `C^k` diffeomorphisms that are `C^{k,α}` form a subgroup, and no separate condition on the inverse is needed ([`mem_holderDiff_iff_contMDiffHolder`](https://taucetiproject.org/docs/TauCeti/Geometry/Diffeomorphism/Holder.html#TauCeti.mem_holderDiff_iff_contMDiffHolder)).
- **Convergence in lower Hölder exponents**: on a compact manifold and for `β < α`, a family bounded in `C^{k,α}(M, F)` converges in `C^{k,β}` exactly when it converges in `C^k` ([`tendsto_inclusionL_iff_tendsto_finiteAtlasSeminorm`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/ContMDiffMap/Chart/Holder/Inclusion.html#TauCeti.CompactChartAtlas.CkHolderSpace.tendsto_inclusionL_iff_tendsto_finiteAtlasSeminorm)).

### Notable definitions and infrastructure

- **The `C^{k,α}` class** ([`ContMDiffHolderAt`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/ContMDiff/Holder.html#TauCeti.ContMDiffHolderAt)) tests a Hölder bound on relative balls in the preferred extended charts, so it sees boundary and corner points. It can be tested equally in any pair of `C^{k+1}` charts ([`contMDiffHolderAt_iff_of_mem_maximalAtlas`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/ContMDiff/Holder/MaximalAtlas.html#TauCeti.contMDiffHolderAt_iff_of_mem_maximalAtlas)).
- **Hölder diffeomorphisms** ([`HolderDiffeomorph`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Diffeomorph/Holder.html#TauCeti.HolderDiffeomorph)) are the `C^{1+α}` diffeomorphisms that smooth dynamics consumes.
- **The Banach space `C^{k,α}(M, F)`** of a compact chart atlas is complete ([`instCompleteSpace`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/ContMDiffMap/Chart/Holder/Basic.html#TauCeti.CompactChartAtlas.CkHolderSpace.instCompleteSpace)). Two atlases give the same space with equivalent norms ([`atlasEquiv`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/ContMDiffMap/Chart/Holder/Atlas.html#TauCeti.CompactChartAtlas.CkHolderSpace.atlasEquiv)), and its elements are exactly the `C^{k,α}` maps. It is the carrier for Layer 5 and for item 3 of §4.1.

### Roadmap coverage

- **Layer 1 is partial.** Done: the local chain rule of §1.1, §1.2 in the compact-manifold form that Layers 4 and 5 use, and §1.3 item 1. Missing: the global composition bound and continuity of composition (§1.1 items 2–3), and the quantitative inverse bound (§1.3 item 2). Precomposition is bounded only on whole spaces, by a `C^{k+1,α}` map ([`compOfFDerivL`](https://taucetiproject.org/docs/TauCeti/Analysis/Holder/Precomposition.html#TauCeti.CkHolderSpace.compOfFDerivL)).
- **Layer 2 is partial.** §§2.1, 2.3 and 2.5 are done. §2.2 is done except for the comparisons with HeegaardFloer and PseudodifferentialOperators: chart independence, completeness and atlas-independent norms are all established. The tangent map (§2.4) is untouched.
- **Layer 3 is done except for §3.4.** Its exponential-chart estimates and its non-smooth-element Check are missing.
- **Layer 4 is untouched.**
- **Layer 5 is partial.**
  - §5.1: the continuous inclusions `C^{k,α} → C^{k,β}`, `C^{k+1,α} → C^{k,β}` and `C^{k,α} → C^k` are done. Compactness for finite-dimensional values, the strictness of `C^{k+1} ⊂ C^{k,1}` and the real-index scale are not.
  - §5.2: one direction is done, a continuous inclusion of the Riemannian Hölder space into `C^{0,α}` on boundaryless manifolds ([`ofHolderSpaceL`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/ContMDiffMap/Chart/Holder/Riemannian.html#TauCeti.CompactChartAtlas.CkHolderSpace.ofHolderSpaceL)).
  - Pullback (§5.3) and smoothing (§5.4) are missing. Of §5.4's Checks, the smoothing-rate and `ℓ²` ones have landed.

## The frontier

- **Compact inclusions (§5.1 item 1)**: show that `C^{k,α}_A(M, F) → C^{k,β}_A(M, F)` is compact for finite-dimensional `F`. §1.2's convergence result is now in place, so what remains is Arzelà–Ascoli on the pieces.
- **The tangent map (§2.4)**: show that the tangent map of a `C^{k,α}` map is `C^{k-1,α}`. §2.1 and the Hölder Leibniz estimates are the ingredients.
- **Composition estimates and the quantitative inverse bound (§1.1 items 2–3, §1.3 item 2)**: the de la Llave–Obaya bound and continuity theorems on convex sets, and the inverse bound. These are the analytic core of §4.1 items 4–5, §4.4 and pullback (§5.3).
- **Layer 4**: the `C^{k,α}` topology on maps and its comparison with the norm topology now have the atlas-independent Banach space to compare against. The group topology waits on the previous bullet.
- **The rest of Layer 5 and §3.4**: the converse of §5.2, the real-index scale, smoothing operators `S_ε`, and the exponential-chart estimates. The last needs SmoothBundlesConnections B6.0's uniform normal radius.
