<!--tauceti-status:v1 {"roadmap":"QuasiregularMaps","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"restriction and locality (2.5), C1 maps (2.7), locally Lipschitz maps (2.8), local integrability of J_f (2.4), quasiconformal comparison of 2.10","state":"partial"},{"id":"Layer 3","remaining":"restriction and C1 formulas for K_I (3.1); the projection example of 3.3 between manifolds","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"second half of 5.3: MRV's outer, inner and maximal dilatations equal K_O, K_I, K","state":"partial"},{"id":"Layer 6","remaining":"simplicial maps of triangulated manifolds (6.2), piecewise C1 maps locally Lipschitz (6.3), simplicial maps quasiregular (6.4)","state":"partial"},{"id":"Layer 7","remaining":"independence of orientation and metric, transfer (7.2-7.4), flat manifolds (7.6), torus coverings (7.7); orientations of X/G are exactly the two descended ones","state":"partial"}],"readme_sha":"f0df60258a67af2b0d81891c713a01ce0377dc9fb78613c9b257aafc00fcfada","roadmap":"QuasiregularMaps","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: QuasiregularMaps

This file documents the status of the QuasiregularMaps roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 and the Euclidean theorems of Layer 5 are done. Quasiregular maps between manifolds now exist, with all four distortions and the sharp Martio–Rickman–Väisälä comparison, so the core of Layers 2 and 3 is done. Restriction, the `C¹` and Lipschitz descriptions, simplicial maps and the elliptic examples are still open, and Layer 4 (invariance) has not begun.

### Named results

- **The Martio–Rickman–Väisälä comparison for maps** — for a quasiregular map between oriented Riemannian `n`-manifolds, `K_I ≤ K_O^{n−1}` and `K_O ≤ K_I^{n−1}` ([`IsQuasiregularMap.innerDistortion_le_outerDistortion_pow`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Quasiregular/InnerDistortion.html#TauCeti.IsQuasiregularMap.innerDistortion_le_outerDistortion_pow), [`IsQuasiregularMap.outerDistortion_le_innerDistortion_pow`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Quasiregular/InnerDistortion.html#TauCeti.IsQuasiregularMap.outerDistortion_le_innerDistortion_pow)). So finite outer distortion and finite maximal distortion define the same class.
- **The Hilbert–Schmidt characterisation** — a map is quasiregular exactly when its Hilbert–Schmidt distortion is finite ([`isQuasiregularMap_iff_hilbertSchmidtDistortion_lt_top`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Quasiregular/HilbertSchmidtDistortion.html#TauCeti.isQuasiregularMap_iff_hilbertSchmidtDistortion_lt_top)). This follows from `K_S ≤ K_O ≤ n^{n/2} K_S`, and the linear constant `n^{n/2}` is optimal ([`Orientation.exists_mul_hilbertSchmidtDistortion_lt_outerDistortion`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearDistortion/HilbertSchmidt/Sharp.html#Orientation.exists_mul_hilbertSchmidtDistortion_lt_outerDistortion)).
- **`ACL^p` maps are the continuous Sobolev maps** — for `p ≥ 1`, a continuous map of an open `Ω ⊆ ℝⁿ` is `ACL^p` exactly when it has a weak derivative in `L^p` on compact subsets ([`isACLpOn_iff_exists_hasWeakFDerivOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/ACL/OfWeakDeriv.html#TauCeti.isACLpOn_iff_exists_hasWeakFDerivOn)).
- **Agreement with Martio–Rickman–Väisälä** — on a Euclidean domain, `K`-quasiregularity is the classical condition: the map is `ACLⁿ` and `‖f′‖ⁿ ≤ K det f′` almost everywhere ([`isQuasiregularOn_iff_isACLpOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Quasiregular/ACL.html#TauCeti.isQuasiregularOn_iff_isACLpOn)). Euclidean quasiregularity is itself the manifold notion on an open submanifold ([`isKQuasiregularMap_opens_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Quasiregular/Euclidean.html#TauCeti.isKQuasiregularMap_opens_iff)).
- **The Beltrami criterion** — a weakly differentiable planar map is `K`-quasiregular exactly when `|f_z̄| ≤ k |f_z|` almost everywhere, where `k = (K−1)/(K+1)` ([`isQuasiregularOn_iff_ae_norm_conjCoeff_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Quasiregular/Beltrami.html#TauCeti.isQuasiregularOn_iff_ae_norm_conjCoeff_le)). The least such `K` is `(1 + k₀)/(1 − k₀)`.

### Notable definitions and infrastructure

- **Quasiregular maps between manifolds** ([`TauCeti.IsKQuasiregularMap`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Quasiregular/Basic.html#TauCeti.IsKQuasiregularMap)) — a continuous Sobolev map with `‖Df‖ⁿ ≤ K J_f` for the signed Jacobian. Its outer distortion is the least admissible constant ([`TauCeti.isLeast_setOf_isKQuasiregularMap`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Quasiregular/OuterDistortion.html#TauCeti.isLeast_setOf_isKQuasiregularMap)).
- **Distortion of a map from a pointwise quotient** ([`TauCeti.Manifold.weakMFDerivDistortion`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Quasiregular/OuterDistortion.html#TauCeti.Manifold.weakMFDerivDistortion)) — the essential supremum of a pointwise quantity of the weak differential, which any weak differential computes. The outer, inner and Hilbert–Schmidt distortions are all built from it.
- **Quasiregularly elliptic manifolds** ([`TauCeti.IsKQuasiregularlyElliptic`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Quasiregular/Elliptic.html#TauCeti.IsKQuasiregularlyElliptic)) — manifolds that receive a non-constant `K`-quasiregular map from `ℝⁿ`. This is the object Layer 7 and the planned later parts study.

### Roadmap coverage

Layer 1 is done. Layer 4 is untouched. The other layers are partial:

- **Layer 2** has §2.1–§2.3, §2.6 and §2.9, and §2.4 except the local integrability of `J_f`. §2.10 lacks only the comparison with quasiconformal maps. Restriction and locality (§2.5), `C¹` maps (§2.7) and locally Lipschitz maps (§2.8) are missing.
- **Layer 3** has §3.2 and §3.4 for maps. §3.1 lacks the restriction and `C¹` formulas, and §3.3 exists only in Euclidean form.
- **Layer 5** lacks only the second half of §5.3: the dilatations of Martio, Rickman and Väisälä are `K_O`, `K_I` and `K`.
- **Layer 6** has all of §6.1 but none of §6.2–§6.4.
- **Layer 7** has the definitions of §7.1. It also has §7.5, except the explicit statement that the orientations of the orbit space are exactly `±o_X/Γ`.

## The frontier

- **Dilatations of Martio–Rickman–Väisälä (§5.3, second half)** — identify their outer, inner and maximal dilatations with `K_O`, `K_I` and `K`. Every ingredient is now in the tree: the classical agreement, the Euclidean–manifold agreement and the three distortions.
- **Restriction, locality, `C¹` and Lipschitz maps (§2.5, §2.7, §2.8)** — these would also complete §3.1. They need SobolevMapsBetweenManifolds §4.4–§4.5 and Rademacher's theorem in charts.
- **Invariance (Layer 4)** — the effect of changing the metric or the orientation, and composition with `C¹` factors. These need the chain rules of SobolevMapsBetweenManifolds §4.6 and its norm comparison §5.3.
- **Simplicial maps (§6.2–§6.4)** — non-degenerate, orientation-preserving simplicial maps between triangulated manifolds, and their quasiregularity. They need §2.7 and §2.8.
- **Elliptic examples (§7.2–§7.4, §7.6, §7.7)** — independence of orientation and metric, transfer along local diffeomorphisms, flat manifolds and torus coverings. They need Layer 4, §2.7 and Layer 6. Only `ℝⁿ` is known to be elliptic so far.
