<!--tauceti-status:v1 {"roadmap":"QuasiregularMaps","to_sha":"017645e1e702a05c75900a92601120c608b8fde3","ts":"2026-12-26T21:52:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"comparison with quasiconformal maps (2.10); J_f in L1_loc restated for quasiregular maps (2.4)","state":"partial"},{"id":"Layer 3","remaining":"the projection example of 3.3 between manifolds","state":"partial"},{"id":"Layer 4","remaining":"change of metric for maps (4.1): the comparison bound and conformal invariance of the distortions","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"simplicial maps of triangulated manifolds (6.2), piecewise C1 maps locally Lipschitz (6.3), simplicial maps quasiregular (6.4)","state":"partial"},{"id":"Layer 7","remaining":"flat manifolds (7.6), torus coverings (7.7); orientations of X/G are exactly the two descended ones (7.5)","state":"partial"}],"readme_sha":"f0df60258a67af2b0d81891c713a01ce0377dc9fb78613c9b257aafc00fcfada","roadmap":"QuasiregularMaps","to_sha":"017645e1e702a05c75900a92601120c608b8fde3"}-->
# Status: QuasiregularMaps

This file documents the status of the QuasiregularMaps roadmap up until `017645e` (2026-12-26T21:52:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 5 are done. Layers 2 and 3 are done apart from one comparison and one example. Layer 4 is done except the change of metric for maps. In Layer 6 the simplicial maps, and in Layer 7 the flat and torus examples of ellipticity, have not begun.

### Named results

- **Quasiregularity of `C¹` maps**: a `C¹` map between oriented Riemannian `n`-manifolds is `K`-quasiregular exactly when `‖df_x‖ⁿ ≤ K J(df_x)` at every point, and its distortions are the suprema of the pointwise ones ([`ContMDiff.isKQuasiregularMap_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Quasiregular/ContMDiff.html#ContMDiff.isKQuasiregularMap_iff)). A map locally Lipschitz in charts satisfies the same test almost everywhere ([`ContMDiffHolder.isKQuasiregularMap_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Quasiregular/Lipschitz.html#TauCeti.ContMDiffHolder.isKQuasiregularMap_iff)).
- **The Martio–Rickman–Väisälä comparison for maps**: for a quasiregular map, `K_I ≤ K_O^{n−1}` and `K_O ≤ K_I^{n−1}` ([`IsQuasiregularMap.innerDistortion_le_outerDistortion_pow`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Quasiregular/InnerDistortion.html#TauCeti.IsQuasiregularMap.innerDistortion_le_outerDistortion_pow)). So finite outer, inner, maximal and Hilbert–Schmidt distortion all define the same class.
- **`ACL^p` maps are the continuous Sobolev maps**: for `p ≥ 1`, a continuous map of an open `Ω ⊆ ℝⁿ` is `ACL^p` exactly when it has a weak derivative in `L^p` on compact subsets ([`isACLpOn_iff_exists_hasWeakFDerivOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/ACL/OfWeakDeriv.html#TauCeti.isACLpOn_iff_exists_hasWeakFDerivOn)).
- **Agreement with Martio–Rickman–Väisälä**: on a Euclidean domain, `K`-quasiregularity is the classical condition that the map is `ACLⁿ` with `‖f′‖ⁿ ≤ K det f′` almost everywhere ([`isQuasiregularOn_iff_isACLpOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Quasiregular/ACL.html#TauCeti.isQuasiregularOn_iff_isACLpOn)). Their outer, inner and maximal dilatations are characterised the same way ([`maximalDilatationOn_le_ofReal_iff_isACLpOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Quasiregular/Dilatation/ACL.html#TauCeti.maximalDilatationOn_le_ofReal_iff_isACLpOn)) and equal the manifold distortions on open submanifolds ([`maximalDistortion_opens`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Quasiregular/Euclidean/Dilatation.html#TauCeti.Manifold.Orientation.maximalDistortion_opens)).
- **Invariance of quasiregular ellipticity**: ellipticity does not depend on the orientation, and on compact manifolds it does not depend on the continuous metric either ([`isQuasiregularlyElliptic_withMetric_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Quasiregular/Elliptic/Transfer.html#TauCeti.isQuasiregularlyElliptic_withMetric_iff)). It passes along orientation-preserving `C¹` local diffeomorphisms, with the constants multiplying ([`IsKQuasiregularlyElliptic.of_isLocalDiffeomorph`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Quasiregular/Elliptic/Transfer.html#TauCeti.IsKQuasiregularlyElliptic.of_isLocalDiffeomorph)).

### Notable definitions and infrastructure

- **Quasiregular maps between manifolds** ([`TauCeti.IsKQuasiregularMap`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Quasiregular/Basic.html#TauCeti.IsKQuasiregularMap)): continuous Sobolev maps with `‖Df‖ⁿ ≤ K J_f` for the signed Jacobian. They now restrict to open sets, are local on open covers, and compose with `C¹` quasiregular maps on either side.
- **Rademacher's theorem on manifolds** ([`ContMDiffHolder.ae_mdifferentiableAt`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Lipschitz/Rademacher.html#TauCeti.ContMDiffHolder.ae_mdifferentiableAt)): maps that are locally Lipschitz in charts are differentiable almost everywhere, also for models with boundary or corners. They are also Sobolev for every exponent. This is the route by which simplicial maps are meant to become quasiregular.
- **Quasiregularly elliptic manifolds** ([`TauCeti.IsKQuasiregularlyElliptic`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Quasiregular/Elliptic.html#TauCeti.IsKQuasiregularlyElliptic)): manifolds that receive a non-constant `K`-quasiregular map from `ℝⁿ`. This is the object Layer 7 studies.

### Roadmap coverage

- **Done.** Layers 1 and 5.
- **Layer 2** is done except the comparison with quasiconformal maps in §2.10. The local integrability of `J_f` in §2.4 is in the tree only as the Sobolev supplier's statement for `W^{1,p}` maps with `p ≥ n` ([`IsSobolevMap.integrableOn_orientedJacobianAlong`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/Map/Jacobian.html#TauCeti.IsSobolevMap.integrableOn_orientedJacobianAlong)). It is not restated for quasiregular maps. Locality is proved between boundaryless manifolds.
- **Layer 3** is done except §3.3, whose projection example exists only in Euclidean form.
- **Layer 4** has orientations (§4.2), precomposition (§4.3) and postcomposition (§4.4). The change of metric of §4.1 has no statement for maps, neither the comparison bound nor conformal invariance. It appears only at the level of ellipticity.
- **Layer 6** has §6.1 but none of §6.2–§6.4.
- **Layer 7** has §7.1–§7.4 and §7.5, except the explicit statement that the orientations of an orbit space are exactly the two descended ones. Flat manifolds (§7.6) and torus coverings (§7.7) are missing.

## The frontier

- **Change of metric for maps (§4.1)**: the bound `K'_O(f) ≤ (bβ/(aα))ⁿ K_O(f)`, the independence of the metrics for compact source and target, and the invariance of every distortion under conformal changes. The identity between two metric copies ([`WithMetric.diffeomorphWithMetric`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/WithMetric/Basic.html#TauCeti.WithMetric.diffeomorphWithMetric)) and the composition laws are in place.
- **Simplicial maps (§6.2–§6.4)**: simplicial maps between triangulated manifolds, the proof that piecewise `C¹` maps are locally Lipschitz, and their quasiregularity. The locally Lipschitz criterion of §2.8 that this was waiting for is now proved.
- **Elliptic examples (§7.6, §7.7)**: conformal maps and flat manifolds, and closed manifolds branched-covered by tori. Transfer along local diffeomorphisms is available. These still need the conformal part of §4.1 and Layer 6. So far `ℝⁿ` is the only manifold known to be elliptic.
- **Quasiconformal comparison (§2.10)**: relate planar quasiregular homeomorphisms to the quasiconformal maps that the README takes from TeichmullerGeometry §7.4.
- **Loose ends**: the projection example of §3.3 between manifolds, `J_f ∈ L¹_loc` stated for quasiregular maps, and the description of the orientations of an orbit space as `±o_X/Γ` in §7.5.
