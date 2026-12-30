<!--tauceti-status:v1 {"roadmap":"QuasiregularMaps","to_sha":"d89d081dfa4866acdec50b435b954df4ebe3b944","ts":"2026-12-27T20:23:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"comparison with quasiconformal maps (2.10); J_f in L1_loc restated for quasiregular maps (2.4)","state":"partial"},{"id":"Layer 3","remaining":"the projection example of 3.3 between manifolds","state":"partial"},{"id":"Layer 4","remaining":"change of metric for maps (4.1): the comparison bound and conformal invariance of the distortions","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"piecewise C1 maps locally Lipschitz (6.3), simplicial maps quasiregular (6.4); the fold check of 6.2","state":"partial"},{"id":"Layer 7","remaining":"flat manifolds (7.6), torus coverings (7.7); orientations of X/G are exactly the two descended ones (7.5)","state":"partial"}],"readme_sha":"fa61c2da10ae8d2da3fa928d2071c060bb0e4378619a4d72fcf93fdf11da2a29","roadmap":"QuasiregularMaps","to_sha":"d89d081dfa4866acdec50b435b954df4ebe3b944"}-->
# Status: QuasiregularMaps

This file documents the status of the QuasiregularMaps roadmap up until `d89d081` (2026-12-27T20:23:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 5 are done. Layers 2 and 3 are done apart from one comparison and one example, and Layer 4 is done except the change of metric for maps. Layer 6 now has its simplicial maps but not their Lipschitz regularity or quasiregularity. Layer 7 lacks the flat and torus examples of ellipticity.

### Named results

- **Quasiregularity of `C¹` maps**: a `C¹` map between oriented Riemannian `n`-manifolds is `K`-quasiregular exactly when `‖df_x‖ⁿ ≤ K J(df_x)` at every point ([`ContMDiff.isKQuasiregularMap_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Quasiregular/ContMDiff.html#ContMDiff.isKQuasiregularMap_iff)). Maps that are locally Lipschitz in charts satisfy the same test almost everywhere ([`ContMDiffHolder.isKQuasiregularMap_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Quasiregular/Lipschitz.html#TauCeti.ContMDiffHolder.isKQuasiregularMap_iff)).
- **The Martio–Rickman–Väisälä comparison for maps**: for a quasiregular map, `K_I ≤ K_O^{n−1}` and `K_O ≤ K_I^{n−1}` ([`IsQuasiregularMap.innerDistortion_le_outerDistortion_pow`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Quasiregular/InnerDistortion.html#TauCeti.IsQuasiregularMap.innerDistortion_le_outerDistortion_pow)), so the four distortions define the same class.
- **`ACL^p` maps and the classical definition**: for `p ≥ 1`, a continuous map of an open `Ω ⊆ ℝⁿ` is `ACL^p` exactly when it has a weak derivative in `L^p` on compact subsets ([`isACLpOn_iff_exists_hasWeakFDerivOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/ACL/OfWeakDeriv.html#TauCeti.isACLpOn_iff_exists_hasWeakFDerivOn)). Hence `K`-quasiregularity agrees with the `ACLⁿ` definition of Martio, Rickman and Väisälä ([`isQuasiregularOn_iff_isACLpOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Quasiregular/ACL.html#TauCeti.isQuasiregularOn_iff_isACLpOn)), and their dilatations equal the manifold distortions.
- **Invariance of quasiregular ellipticity**: ellipticity does not depend on the orientation. On compact manifolds it does not depend on the continuous metric either ([`isQuasiregularlyElliptic_withMetric_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Quasiregular/Elliptic/Transfer.html#TauCeti.isQuasiregularlyElliptic_withMetric_iff)), and it passes along orientation-preserving `C¹` local diffeomorphisms.
- **Positivity of the Jacobian of simplicial maps**: an orientation-preserving simplicial map of `C¹`-triangulated oriented manifolds has positive Jacobian on every closed top simplex, boundary included ([`orientedJacobian_mfderivWithin_pos`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/SmoothTriangulation/SimplicialMap/Orientation.html#TauCeti.IsOrientationPreservingSimplicialMap.orientedJacobian_mfderivWithin_pos)). Such maps are automatically non-degenerate ([`isNondegenerate`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/SmoothTriangulation/SimplicialMap/Orientation.html#TauCeti.IsOrientationPreservingSimplicialMap.isNondegenerate)).

### Notable definitions and infrastructure

- **Quasiregular maps between manifolds** ([`TauCeti.IsKQuasiregularMap`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Quasiregular/Basic.html#TauCeti.IsKQuasiregularMap)): continuous Sobolev maps with `‖Df‖ⁿ ≤ K J_f`. They restrict to open sets, are local on open covers, and compose with `C¹` quasiregular maps on either side.
- **Rademacher's theorem on manifolds** ([`ContMDiffHolder.ae_mdifferentiableAt`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Lipschitz/Rademacher.html#TauCeti.ContMDiffHolder.ae_mdifferentiableAt)): maps that are locally Lipschitz in charts are differentiable almost everywhere and Sobolev for every exponent. This is how simplicial maps are meant to become quasiregular.
- **Simplicial maps of triangulated manifolds** ([`TauCeti.simplicialManifoldMap`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/SmoothTriangulation/SimplicialMap/Basic.html#TauCeti.simplicialManifoldMap)): the map `κ₂ ∘ |s| ∘ κ₁⁻¹`. On each closed top simplex it is as smooth as the triangulations, and between manifolds of equal dimension its derivative is invertible up to the boundary exactly when `s` separates that simplex's vertices.

### Roadmap coverage

- **Done.** Layers 1 and 5.
- **Layer 2** is done except the comparison with quasiconformal maps in §2.10. The local integrability of `J_f` from §2.4 is in the tree only for Sobolev maps with `p ≥ n` ([`IsSobolevMap.integrableOn_orientedJacobianAlong`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/Map/Jacobian.html#TauCeti.IsSobolevMap.integrableOn_orientedJacobianAlong)) and is not restated for quasiregular maps.
- **Layer 3** is done except §3.3, whose projection example exists only in Euclidean form.
- **Layer 4** has §4.2–§4.4. The change of metric of §4.1 appears only for ellipticity, not for maps.
- **Layer 6** has §6.1 and §6.2, apart from the fold check of §6.2. §6.3 and §6.4 are not begun.
- **Layer 7** has §7.1–§7.4 and nearly all of §7.5. The descended orientation is the unique one making the projection orientation preserving. The statement that the orientations of a connected orbit space are exactly it and its negative was not found. Flat manifolds (§7.6) and torus coverings (§7.7) are missing.

## The frontier

- **Piecewise `C¹` maps are locally Lipschitz (§6.3)**: continuity by pasting, chart-wise Lipschitz bounds on each simplex, and gluing along segments. Local finiteness, null lower skeleta and the local bi-Lipschitz property of §6.1 are in place, as is the Lipschitz criterion of §2.8.
- **Simplicial maps are quasiregular (§6.4)**: `max(1, K_p)`-quasiregularity, with `K_O` and `K_I` as suprema over open top simplices, and finiteness of `K_p` for compact sources. This needs §6.3; the positivity and continuity of the Jacobian on closed top simplices are done.
- **Change of metric for maps (§4.1)**: the bound `K'_O(f) ≤ (bβ/(aα))ⁿ K_O(f)`, independence of the metrics for compact source and target, and conformal invariance of the distortions.
- **Elliptic examples (§7.6, §7.7)**: flat manifolds and closed manifolds branched-covered by tori. These need the conformal part of §4.1 and §6.4. So far `ℝⁿ` is the only manifold known to be elliptic.
- **Loose ends**: the quasiconformal comparison of §2.10, the projection example of §3.3 between manifolds, `J_f ∈ L¹_loc` for quasiregular maps, the `±o_X/Γ` description in §7.5, and the fold check of §6.2.
