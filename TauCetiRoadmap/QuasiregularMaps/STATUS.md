<!--tauceti-status:v1 {"roadmap":"QuasiregularMaps","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the manifold-level definition and outer distortion (2.1-2.8), agreement of 2.9 with 2.1, the planar Beltrami theorem of 2.10","state":"partial"},{"id":"Layer 3","remaining":"inner, maximal and Hilbert-Schmidt distortion of maps between manifolds; only the Euclidean form of 3.2 and the projection example exist","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"the second half of 5.3: MRV's outer, inner and maximal dilatations equal K_O, K_I, K of maps (needs 2.2 and 3.1)","state":"partial"},{"id":"Layer 6","remaining":"simplicial maps of triangulated manifolds (6.2), piecewise C1 maps locally Lipschitz (6.3), simplicial maps quasiregular (6.4)","state":"partial"},{"id":"Layer 7","remaining":"quasiregular ellipticity and its invariances; pullback, negation and orientability criterion for orbit-space orientations; flat manifolds and torus covers","state":"partial"}],"readme_sha":"48bb053e2b4326db18cea937249982effb05966d31621d2f9e37d1c99e901ac5","roadmap":"QuasiregularMaps","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: QuasiregularMaps

This file documents the status of the QuasiregularMaps roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Euclidean part of the roadmap is done. All of Layer 1 is proved, including every property of the Hilbert–Schmidt distortion, and so is every theorem stated in `Suggested.lean`: both directions of §5.2 and the Martio–Rickman–Väisälä agreement of §5.3. There are still no quasiregular maps between manifolds, because the Sobolev class of SobolevMapsBetweenManifolds has not been supplied. Layer 4 has not begun, and Layers 2, 3, 5, 6 and 7 are partial.

### Named results

- **`ACL^p` maps are the continuous Sobolev maps** — for `p ≥ 1`, a continuous map of an open `Ω ⊆ ℝⁿ` into a finite-dimensional space is `ACL^p` exactly when it has a weak derivative in `L^p` on compact subsets. That weak derivative is almost everywhere the derivative along coordinate lines ([`isACLpOn_iff_exists_hasWeakFDerivOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/ACL/OfWeakDeriv.html#TauCeti.isACLpOn_iff_exists_hasWeakFDerivOn)).
- **Agreement with Martio–Rickman–Väisälä** — a map of a Euclidean domain is `K`-quasiregular exactly when `1 ≤ K`, it is `ACLⁿ`, and its formal derivative satisfies `‖f′‖ⁿ ≤ K det f′` almost everywhere. This is the classical definition ([`isQuasiregularOn_iff_isACLpOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Quasiregular/ACL.html#TauCeti.isQuasiregularOn_iff_isACLpOn)).
- **The Martio–Rickman–Väisälä comparison, linear form** — for a linear map with positive Jacobian, the inner distortion is at most the `(n−1)`-st power of the outer, and vice versa. Both equality cases are characterised by singular values ([`Orientation.ofReal_innerDistortion_le_outerDistortion_pow`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearDistortion/Comparison.html#Orientation.ofReal_innerDistortion_le_outerDistortion_pow)).
- **The comparison for Euclidean quasiregular maps, sharp** — a `K`-quasiregular map satisfies `det Du ≤ K^{n−1} ℓ(Du)ⁿ` almost everywhere, and there is a converse ([`IsQuasiregularOn.det_le_pow_mul_minimalStretch_pow`](https://taucetiproject.org/docs/TauCeti/Analysis/Quasiregular/InnerOuter.html#TauCeti.IsQuasiregularOn.det_le_pow_mul_minimalStretch_pow)). The radial stretches attain the bound.
- **The sharp Hilbert–Schmidt constant** — `q_S ≤ q_O ≤ n^{n/2} q_S`. No smaller constant works ([`Orientation.exists_mul_hilbertSchmidtDistortion_lt_outerDistortion`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearDistortion/HilbertSchmidt/Sharp.html#Orientation.exists_mul_hilbertSchmidtDistortion_lt_outerDistortion)), yet for positive Jacobian and `n ≥ 2` the bound is never attained ([`Orientation.outerDistortion_lt_mul_hilbertSchmidtDistortion`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearDistortion/HilbertSchmidt.html#Orientation.outerDistortion_lt_mul_hilbertSchmidtDistortion)).

### Notable definitions and infrastructure

- **Minimal stretch** ([`LinearMap.minimalStretch`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/SingularValues/Least.html#LinearMap.minimalStretch)) — the least singular value, which is the minimum of `|Av|` over unit vectors. Every statement about inner distortion is phrased through it.
- **Euclidean quasiregularity** ([`TauCeti.IsQuasiregularOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Quasiregular/Euclidean.html#TauCeti.IsQuasiregularOn)) — continuity, a weak derivative with locally integrable `‖Du‖ⁿ`, and `‖Du‖ⁿ ≤ K det Du`. Every Euclidean theorem here is stated with it, as is the `C¹` Beltrami criterion.
- **`ACL` and `ACL^p` maps** ([`TauCeti.IsACLpOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/ACL/Basic.html#TauCeti.IsACLpOn)) — with the formal derivative and almost-everywhere Fubini lemmas on coordinate boxes. These made both directions of §5.2 possible.

### Roadmap coverage

Layer 1 is done. Layer 5 is done except for the second half of §5.3: identifying the dilatations of Martio, Rickman and Väisälä with the distortions `K_O`, `K_I` and `K` of maps, which needs the manifold-level §2.2 and §3.1. Layers 2, 3, 6 and 7 are partial:

- **Layer 2** has only the Euclidean definition and checks of §2.9, and a `C¹` sufficient Beltrami condition ([`TauCeti.isQuasiregularOn_of_forall_norm_conjWirtingerDeriv_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Quasiregular/Beltrami.html#TauCeti.isQuasiregularOn_of_forall_norm_conjWirtingerDeriv_le)).
- **Layer 3** has only the Euclidean form of §3.2 and the projection example of §3.3.
- **Layer 6** has all of §6.1 on smooth triangulations, but nothing on simplicial maps.
- **Layer 7** has the descended orientation of an orbit space ([`TauCeti.Manifold.Orientation.quotient`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Orientation/Quotient.html#TauCeti.Manifold.Orientation.quotient)), with its uniqueness ([`TauCeti.Manifold.Orientation.eq_quotient_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Orientation/Quotient.html#TauCeti.Manifold.Orientation.eq_quotient_iff)).

Layer 4 is untouched.

## The frontier

- **Orbit-space orientations (§7.5)** — the construction and uniqueness are done. The remaining statements are:
  - the pullback of the descended orientation is `o_X`;
  - negation commutes with descent;
  - the converse;
  - for connected `X`, orientability exactly when the action preserves orientation.

  These were not found in the tree. They need no supplier.
- **Simplicial maps (§6.2–§6.4)** — non-degenerate, orientation-preserving simplicial maps between triangulated manifolds, their local Lipschitz property in charts, and their quasiregularity. §6.3 and §6.4 also need the manifold-level class of §2.2, §2.7 and §2.8.
- **The planar theorem (§2.10)** — the Beltrami criterion as an iff for weakly differentiable maps, and the formula `K_O = (1 + k₀)/(1 − k₀)`. Only the `C¹` sufficient direction exists. The formula needs §2.2, and the comparison with quasiconformal maps needs TeichmullerGeometry §7.4.
- **Quasiregular maps between manifolds (§2.1–§2.8, the rest of Layer 3, Layer 4, the rest of §5.3)** — the definition, and the outer, inner and Hilbert–Schmidt distortions of maps and their invariance. All of this is blocked on the Sobolev class, the weak differential and the oriented Jacobian of SobolevMapsBetweenManifolds.
- **Quasiregularly elliptic manifolds (§7.1–§7.4, §7.6, §7.7)** — the definition, its independence of metric and orientation, and the flat-manifold and torus examples. These need Layers 4 and 6.
